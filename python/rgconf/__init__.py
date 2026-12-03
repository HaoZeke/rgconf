# Copyright 2023--present rgconf developers
"""Python bindings for rgconf.

The import prefers the PyO3 extension, the same layout rgmin and rgsaddle use
for ``_core``. A ctypes fallback talks to ``librgconf_c_abi`` when the
extension has not been installed yet.
"""

from __future__ import annotations

import ctypes
import json
import os
from pathlib import Path

__all__ = ["resolve_ini", "resolve_ini_fields", "resolve_lineb_ini_fields", "abi_version"]


def _load_c_abi():
    candidates = []
    env = os.environ.get("RGCONF_C_ABI")
    if env:
        candidates.append(Path(env))
    root = Path(__file__).resolve().parents[2]
    candidates.append(root / "target" / "debug" / "librgconf_c_abi.so")
    candidates.append(root / "target" / "release" / "librgconf_c_abi.so")
    for path in candidates:
        if path.is_file():
            return ctypes.CDLL(str(path))
    return None


def abi_version() -> int:
    try:
        from rgconf._core import abi_version as native
    except ImportError:
        pass
    else:
        return native()
    lib = _load_c_abi()
    if lib is None:
        raise RuntimeError("neither rgconf._core nor librgconf_c_abi is available")
    lib.rgconf_abi_version.restype = ctypes.c_uint32
    return int(lib.rgconf_abi_version())


def resolve_ini(profile: str, text: str, path: str = "stdin.ini") -> str:
    return _resolve("resolve_ini", profile, text, path)


def resolve_ini_fields(profile: str, text: str, path: str = "stdin.ini") -> dict:
    """Return the validated configuration, keyed by canonical parameter name.

    Scalars retain their numeric, boolean or text types. Lists become Python
    lists and unset fields are None. Profile defaults are included.
    """
    return json.loads(_resolve("resolve_ini_fields_json", profile, text, path))


def resolve_lineb_ini_fields(profile: str, text: str, path: str = "stdin.ini") -> dict:
    """Return typed LI search fields from a host INI, including profile defaults."""
    return json.loads(_resolve("resolve_lineb_ini_fields_json", profile, text, path))


def _resolve(function, profile, text, path):
    try:
        from rgconf import _core
    except ImportError:
        pass
    else:
        return getattr(_core, function)(profile, text, path)
    lib = _load_c_abi()
    if lib is None:
        raise RuntimeError("neither rgconf._core nor librgconf_c_abi is available")
    native = getattr(lib, "rgconf_" + function)
    native.argtypes = [
        ctypes.c_char_p,
        ctypes.c_char_p,
        ctypes.c_char_p,
        ctypes.POINTER(ctypes.c_char_p),
    ]
    native.restype = ctypes.c_int
    lib.rgconf_free.argtypes = [ctypes.c_char_p]
    out = ctypes.c_char_p()
    code = native(
        profile.encode(),
        text.encode(),
        path.encode(),
        ctypes.byref(out),
    )
    if code != 0:
        lib.rgconf_last_error.restype = ctypes.c_char_p
        err = lib.rgconf_last_error()
        message = err.decode() if err else "resolve failed"
        raise RuntimeError(message)
    try:
        return out.value.decode() if out.value is not None else ""
    finally:
        if out:
            lib.rgconf_free(out)
