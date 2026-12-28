package com.ubai.tabiya

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.provider.DocumentsContract
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileNotFoundException
import java.io.InputStream
import kotlin.concurrent.thread

/** The phone's dialogs for keeping and choosing a file. The other side is `lib/phone/documents.dart`. */
class Documents(private val activity: Activity) : MethodChannel.MethodCallHandler {
    private class Task(val path: String, val result: MethodChannel.Result)

    private var task: Task? = null

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        val path = call.arguments as? String
        val (intent, request) = when (call.method) {
            "keep" -> Intent(Intent.ACTION_CREATE_DOCUMENT).putExtra(Intent.EXTRA_TITLE, File(path!!).name) to KEEP
            "choose" -> Intent(Intent.ACTION_OPEN_DOCUMENT) to CHOOSE
            else -> return result.notImplemented()
        }
        // The app that keeps the file may not know what it is, so any file can be chosen.
        intent.addCategory(Intent.CATEGORY_OPENABLE).type =
            if (request == KEEP) "application/octet-stream" else "*/*"
        task?.result?.success(null)
        task = Task(path!!, result)
        try {
            @Suppress("DEPRECATION")
            activity.startActivityForResult(intent, request)
        } catch (error: ActivityNotFoundException) {
            task = null
            result.error("none", "No app for files", null)
        }
    }

    /** What came out of the dialog. False when it was another one. */
    fun finished(request: Int, answer: Int, data: Intent?): Boolean {
        if (request != KEEP && request != CHOOSE) return false
        val task = task ?: return true
        this.task = null
        val uri = data?.data
        if (answer != Activity.RESULT_OK || uri == null) {
            task.result.success(null)
            return true
        }
        // The place may be slow, such as a card or another app's storage.
        thread {
            val done: () -> Unit = try {
                val value: Any = if (request == KEEP) keep(task.path, uri) else choose(uri, task.path)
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

    private fun choose(uri: Uri, folder: String): String {
        val source = activity.contentResolver.openInputStream(uri) ?: throw FileNotFoundException()
        val copy = File(folder, "chosen.db")
        source.use {
            // A film chosen by mistake must not fill the phone.
            val start = it.readStart(HEADER.size)
            if (!start.contentEquals(HEADER)) throw NoDatabase()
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

        /** How every SQLite file begins. */
        val HEADER = "SQLite format 3\u0000".toByteArray()
    }
}
