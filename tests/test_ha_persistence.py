"""Exercise first startup and subsequent edits using an isolated overlay."""

from pathlib import Path
import subprocess
import tempfile
import unittest


SCRIPT = Path(__file__).resolve().parents[1] / "package/ha-native/files/hass-native"


class PersistenceTests(unittest.TestCase):
    def test_seed_once_and_keep_user_changes(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "etc").mkdir()
            (root / "etc/configuration.yaml").write_text("default\n")
            source = root / "share/custom_components/example"
            source.mkdir(parents=True)
            (source / "manifest.json").write_text("bundled\n")
            mounts = root / "mounts"
            mounts.write_text("/dev/mmcblk1p3 /overlay ext4 rw 0 0\n")
            content = SCRIPT.read_text().replace("/etc/homeassistant", str(root / "etc"))
            content = content.replace("/overlay/homeassistant", str(root / "overlay/homeassistant"))
            content = content.replace("/var/log/homeassistant-startup.log", str(root / "startup.log"))
            content = content.replace("/usr/share/homeassistant/custom_components", str(root / "share/custom_components"))
            content = content.replace("/proc/mounts", str(mounts)).replace("/usr/bin/python3", "/bin/true")
            script = root / "hass-native"
            script.write_text(content)
            subprocess.run(["sh", str(script)], check=True)
            target = root / "overlay/homeassistant/custom_components/example/manifest.json"
            self.assertEqual(target.read_text(), "bundled\n")
            self.assertFalse(target.parent.parent.is_symlink())
            target.write_text("user change\n")
            subprocess.run(["sh", str(script)], check=True)
            self.assertEqual(target.read_text(), "user change\n")


if __name__ == "__main__":
    unittest.main()
