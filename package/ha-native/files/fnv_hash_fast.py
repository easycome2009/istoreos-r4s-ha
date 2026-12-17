"""Small pure-Python fallback for Home Assistant's fnv_hash_fast module."""

def fnv1a_32(value: str | bytes) -> int:
    if isinstance(value, str):
        value = value.encode()
    result = 2166136261
    for byte in value:
        result = ((result ^ byte) * 16777619) & 0xFFFFFFFF
    return result
