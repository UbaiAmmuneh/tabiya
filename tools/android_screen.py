"""Uses an Android app like a person: reads what a screen reader finds and taps on it."""
import re, subprocess, sys, time
import xml.etree.ElementTree as ET


class Phone:
    def __init__(self, adb, device):
        self.command = [adb, '-s', device]

    def run(self, *args):
        return subprocess.run([*self.command, *args], capture_output=True, timeout=60).stdout

    def screen(self):
        """Everything a screen reader would find: (text, bounds)."""
        out = self.run('exec-out', 'uiautomator', 'dump', '/dev/tty').decode(errors='replace')
        end = out.find('</hierarchy>')
        if end < 0: return []
        found = []
        for node in ET.fromstring(out[out.index('<hierarchy'):end + 12]).iter('node'):
            text = node.get('content-desc') or node.get('text')
            if text: found.append((text, [int(n) for n in re.findall(r'\d+', node.get('bounds'))]))
        return found

    def wait_for(self, pattern, seconds=25):
        end = time.monotonic() + seconds
        while True:
            seen = self.screen()
            for text, box in seen:
                if re.search(pattern, text): return text, box
            if time.monotonic() > end:
                sys.exit(f'FAIL: never saw "{pattern}". On the screen: {[t[:60] for t, _ in seen]}')
            time.sleep(0.3)

    def touch(self, x, y): self.run('shell', 'input', 'tap', str(int(x)), str(int(y)))

    def tap(self, pattern):
        _, (a, b, c, d) = self.wait_for(pattern)
        self.touch((a + c) / 2, (b + d) / 2)
        time.sleep(0.8)

    def picture(self, path): open(path, 'wb').write(self.run('exec-out', 'screencap', '-p'))

    def skip_first_run(self):
        """Skips the questions a new learner gets."""
        for question in ('How much chess', 'What do you want', 'How long do you want', 'Three openings'):
            self.wait_for(question)
            self.tap('^Skip$')
        self.tap('^Start without the test$')
        self.wait_for('Start with one line')
