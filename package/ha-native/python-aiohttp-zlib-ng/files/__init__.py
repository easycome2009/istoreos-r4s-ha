"""aiohttp zlib-ng adapter with a standard-library fallback for R4S."""

__version__ = "0.3.1-r4s"

import importlib
import zlib as zlib_original

import aiohttp

try:
    from isal import isal_zlib as best_zlib  # type: ignore
except ImportError:
    try:
        from zlib_ng import zlib_ng as best_zlib  # type: ignore
    except ImportError:
        best_zlib = zlib_original

TARGETS = (
    "compression_utils",
    "http_writer",
    "http_websocket",
    "http_parser",
    "multipart",
    "web_response",
)


def enable_zlib_ng() -> None:
    """Use the fastest available zlib implementation, or stdlib zlib."""
    for location in TARGETS:
        try:
            importlib.import_module(f"aiohttp.{location}")
        except ImportError:
            continue
        if module := getattr(aiohttp, location, None):
            module.zlib = best_zlib


def disable_zlib_ng() -> None:
    """Restore the standard-library zlib implementation."""
    for location in TARGETS:
        if module := getattr(aiohttp, location, None):
            module.zlib = zlib_original
