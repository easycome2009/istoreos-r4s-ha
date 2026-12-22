"""Exercise the init script with simulated sysfs and partition tools."""

import os
from pathlib import Path
import subprocess
import tempfile
import unittest


SCRIPT = Path(__file__).resolve().parents[1] / "package/ha-native/files/resize-r4s-userdata.init"


class GrowTests(unittest.TestCase):
    def run_grow(self, *, current=4194304, total=122138624, model=True,
                 later=False, partx_ok=True, fs="ext4"):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            sysfs = root / "sys"
            (sysfs / "mmcblk1p3").mkdir(parents=True)
            (sysfs / "mmcblk1/queue").mkdir(parents=True)
            (sysfs / "mmcblk1p3/start").write_text("1312768\n")
            (sysfs / "mmcblk1p3/size").write_text(f"{current}\n")
            (sysfs / "mmcblk1/size").write_text(f"{total}\n")
            (sysfs / "mmcblk1/queue/logical_block_size").write_text("512\n")
            compat = root / "compatible"
            compat.write_bytes(b"friendlyarm,nanopi-r4s\0" if model else b"other,board\0")
            mounts = root / "mounts"
            mounts.write_text(f"/dev/mmcblk1p3 /overlay {fs} rw 0 0\n")
            script = SCRIPT.read_text().replace("/proc/device-tree/compatible", str(compat))
            script = script.replace("/proc/mounts", str(mounts))
            script = script.replace("/sys/class/block/", str(sysfs) + "/")
            script_path = root / "init.sh"
            script_path.write_text(script)
            bindir = root / "bin"
            bindir.mkdir()
            mocks = {
                "blkid": f"#!/bin/sh\necho {fs}\n",
                "sfdisk": "#!/bin/sh\n"
                    "echo sfdisk:$* >> \"$TEST_LOG\"\n"
                    "if [ \"$1\" = -d ]; then\n"
                    "  echo 'label: dos'\n"
                    + ("  echo '/dev/mmcblk1p4 : start=20000000, size=100000, type=83'\n" if later else "")
                    + "fi\n",
                "partx": "#!/bin/sh\necho partx:$* >> \"$TEST_LOG\"\nexit " + ("0\n" if partx_ok else "1\n"),
                "resize2fs": "#!/bin/sh\necho resize2fs:$* >> \"$TEST_LOG\"\n",
                "logger": "#!/bin/sh\nexit 0\n",
            }
            for name, content in mocks.items():
                path = bindir / name
                path.write_text(content)
                path.chmod(0o755)
            log = root / "calls"
            env = {**os.environ, "PATH": f"{bindir}:/usr/bin:/bin", "TEST_LOG": str(log)}
            subprocess.run(["sh", "-c", '. "$1"; start', "test", str(script_path)],
                           env=env, check=True, capture_output=True, text=True)
            return log.read_text().splitlines() if log.exists() else []

    def test_grows_expected_partition_then_filesystem(self):
        calls = self.run_grow()
        self.assertTrue(any("--no-act" in c for c in calls))
        self.assertTrue(any(c.startswith("sfdisk:--no-reread -N 3") for c in calls))
        self.assertTrue(any(c.startswith("partx:") for c in calls))
        self.assertTrue(any(c.startswith("resize2fs:") for c in calls))

    def test_later_partition_prevents_writes(self):
        calls = self.run_grow(later=True)
        self.assertFalse(any("--no-reread" in c or c.startswith("resize2fs:") for c in calls))

    def test_small_card_prevents_writes(self):
        self.assertEqual(self.run_grow(total=6000000), [])

    def test_other_board_and_filesystem_are_ignored(self):
        self.assertEqual(self.run_grow(model=False), [])
        self.assertEqual(self.run_grow(fs="tmpfs"), [])

    def test_failed_kernel_refresh_does_not_resize_filesystem(self):
        calls = self.run_grow(partx_ok=False)
        self.assertTrue(any(c.startswith("partx:") for c in calls))
        self.assertFalse(any(c.startswith("resize2fs:") for c in calls))

    def test_already_expanded_only_resizes_filesystem(self):
        calls = self.run_grow(current=16777216)
        self.assertEqual(calls, ["resize2fs:/dev/mmcblk1p3"])


if __name__ == "__main__":
    unittest.main()
