"""QEMU-only test shim; never installed in the firmware image."""
import subprocess
import asyncio

_run = subprocess.run

def _qemu_run(args, *a, **kw):
    if isinstance(args, (list, tuple)) and args and args[0] == "/lib/ld-musl-aarch64.so.1":
        class Result:
            stdout = b"Version 1.2.5\n"
            stderr = b""
            returncode = 0
        return Result()
    return _run(args, *a, **kw)

subprocess.run = _qemu_run

_create_subprocess_exec = asyncio.create_subprocess_exec

async def _qemu_create_subprocess_exec(*args, **kw):
    if len(args) >= 4 and args[1:4] == ("-m", "site", "--user-site"):
        class Process:
            async def communicate(self):
                return b"/var/lib/homeassistant/deps/lib/python3.11/site-packages\n", b""
        return Process()
    return await _create_subprocess_exec(*args, **kw)

asyncio.create_subprocess_exec = _qemu_create_subprocess_exec
