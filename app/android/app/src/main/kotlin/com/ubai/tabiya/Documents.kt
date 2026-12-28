package com.ubai.tabiya

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.provider.DocumentsContract
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileNotFoundException
import java.io.InputStream
import java.nio.ByteBuffer
import kotlin.concurrent.thread

/** The phone's dialogs for keeping and choosing a file. The other side is `lib/phone/documents.dart`. */
class Documents(private val activity: Activity) : MethodChannel.MethodCallHandler {
    /** [mark] is the number that says whose database a file is. Only choosing needs it. */
    private class Task(val path: String, val mark: Int, val result: MethodChannel.Result)

    private var task: Task? = null

    /** The file of a dialog that was open when Android ended the app. Nobody waits for the answer any more. */
    private var orphan: String? = null

    /** Android may end the app while a dialog of another app covers it, and start it again afterwards. */
    fun remember(state: Bundle) = state.putString(KEPT, task?.path ?: orphan)

    fun recall(state: Bundle?) {
        orphan = state?.getString(KEPT)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        val (task, intent, request) = when (call.method) {
            "keep" -> {
                val path = call.arguments as String
                val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).putExtra(Intent.EXTRA_TITLE, File(path).name)
                Triple(Task(path, 0, result), intent, KEEP)
            }
            "choose" -> {
                val task = Task(call.argument<String>("folder")!!, call.argument<Number>("mark")!!.toInt(), result)
                Triple(task, Intent(Intent.ACTION_OPEN_DOCUMENT), CHOOSE)
            }
            else -> return result.notImplemented()
        }
        // The app that keeps the file may not know what it is, so any file can be chosen.
        intent.addCategory(Intent.CATEGORY_OPENABLE).type =
            if (request == KEEP) "application/octet-stream" else "*/*"
        this.task?.result?.success(null)
        this.task = task
        try {
            @Suppress("DEPRECATION")
            activity.startActivityForResult(intent, request)
        } catch (error: ActivityNotFoundException) {
            this.task = null
            result.error("none", "No app for files", null)
        }
    }

    /** What came out of the dialog. False when it was another one. */
    fun finished(request: Int, answer: Int, data: Intent?): Boolean {
        if (request != KEEP && request != CHOOSE) return false
        val uri = data?.data
        val task = task ?: return true.also { if (request == KEEP && answer == Activity.RESULT_OK) adopt(uri) }
        this.task = null
        if (answer != Activity.RESULT_OK || uri == null) {
            task.result.success(null)
            return true
        }
        // The place may be slow, such as a card or another app's storage.
        thread {
            val done: () -> Unit = try {
                val value: Any = if (request == KEEP) keep(task.path, uri) else choose(uri, task)
                ({ task.result.success(value) })
            } catch (error: NoDatabase) {
                ({ task.result.error("other", null, null) })
            } catch (error: Exception) {
                ({ task.result.error("failed", error.javaClass.simpleName, null) })
            }
            Handler(Looper.getMainLooper()).post(done)
        }
        return true
    }

    /**
     * Fills the place that was picked before Android ended the app. The phone made an empty file there,
     * which must not be taken for a copy.
     */
    private fun adopt(uri: Uri?) {
        val path = orphan
        orphan = null
        if (uri == null) return
        thread {
            runCatching { keep(path ?: "", uri) }
            path?.let { File(it).delete() }
        }
    }

    private fun keep(path: String, uri: Uri): Boolean {
        try {
            val out = activity.contentResolver.openOutputStream(uri, "wt") ?: throw FileNotFoundException()
            out.use { File(path).inputStream().use { file -> file.copyTo(it) } }
        } catch (error: Exception) {
            // Half a copy is worse than none.
            runCatching { DocumentsContract.deleteDocument(activity.contentResolver, uri) }
            throw error
        }
        return true
    }

    private fun choose(uri: Uri, task: Task): String {
        val source = activity.contentResolver.openInputStream(uri) ?: throw FileNotFoundException()
        val copy = File(task.path, "chosen.db")
        source.use {
            // A film or the database of another app, chosen by mistake, must not fill the phone.
            val start = it.readStart(100)
            if (!start.copyOf(HEADER.size).contentEquals(HEADER)) throw NoDatabase()
            if (ByteBuffer.wrap(start).getInt(68) != task.mark) throw NoDatabase()
            copy.outputStream().use { file ->
                file.write(start)
                it.copyTo(file)
            }
        }
        return copy.path
    }

    private fun InputStream.readStart(size: Int): ByteArray {
        val start = ByteArray(size)
        var read = 0
        while (read < size) {
            val n = read(start, read, size - read)
            if (n < 0) break
            read += n
        }
        return start
    }

    private class NoDatabase : Exception()

    private companion object {
        const val KEEP = 4201
        const val CHOOSE = 4202
        const val KEPT = "tabiya.kept"

        /** How every SQLite file begins. */
        val HEADER = "SQLite format 3\u0000".toByteArray()
    }
}
