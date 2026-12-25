"""Exercise first startup and subsequent edits using an isolated overlay."""

from pathlib import Path
import subprocess
import tempfile
import unittest
import re


SCRIPT = Path(__file__).resolve().parents[1] / "package/ha-native/files/hass-native"
ROOT = SCRIPT.parents[3]


class PersistenceTests(unittest.TestCase):
    def test_first_boot_runs_after_overlay_is_ready(self):
        files = [
            ROOT / "package/base-files/files/etc/init.d/done",
            ROOT / "package/ha-native/files/resize-r4s-userdata.init",
            ROOT / "package/ha-native/files/ha-swapfile.init",
            ROOT / "package/ha-native/files/homeassistant.init",
        ]
        priorities = [int(re.search(r"^START=(\d+)$", path.read_text(), re.M).group(1)) for path in files]
        self.assertEqual(priorities, sorted(set(priorities)))
        boot = (ROOT / "target/linux/rockchip/image/r4s-ha.bootscript").read_text()
        self.assertIn("fstools_overlay_fstype=ext4", boot)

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
