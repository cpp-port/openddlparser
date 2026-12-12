# OpenDDL Parser external build

The formula builds [OpenDDL Parser 0.5.2](https://github.com/kimkulling/openddl-parser/releases/tag/v0.5.2).
CMake verifies the archive against the pinned SHA-256 before extraction.
The build uses the upstream shared target and disables tests and demos.

Run `cmake --preset windows-debug` and `cmake --build --preset windows-debug`
from a Visual Studio developer prompt with CMake and Ninja. Use
`windows-release` for Release. The `xp-debug` and `xp-release` presets use
32-bit MinGW targeting MSVCRT. Set `OPENDDLPARSER_JOBS` to limit nested Ninja jobs.

The `openddlparser_build` target stages the DLL, import library, public
`include/openddlparser/` headers, and the MSVC Debug linker PDB.
CMake consumers can link `openddlparser::openddlparser`.
The previous source and Visual Studio project are in `_collection`.
