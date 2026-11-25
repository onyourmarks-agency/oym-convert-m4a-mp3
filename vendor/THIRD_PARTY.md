# Bundled third-party software

## FFmpeg 9.1 (static macOS builds)

| File             | Architecture          | Size   | SHA-256 |
|------------------|-----------------------|--------|---------|
| `ffmpeg-arm64`   | Apple Silicon (arm64) | 64 MB  | `bc18dd239c4e699e080f0d92d3707004a160da54e12f8d4946e4145080143d40` |
| `ffmpeg-x86_64`  | Intel (x86_64)        | 91 MB  | `1d6e304464619a50c36dfc9a6a2f08bc124cef7f7901fa66158b9d5df1da9be2` |

- Built by Martin Riedl, downloaded 2026-11-25 from https://ffmpeg.martin-riedl.de
  - arm64: `download/macos/arm64/1795207104_9.1/ffmpeg.zip` (sha256 `1f66e9a6…61ae1`)
  - x86_64: `download/macos/amd64/1795212433_9.1/ffmpeg.zip` (sha256 `35b3d82c…51f1e`)
- Configured with `--enable-gpl --enable-version3 --enable-libmp3lame`, so the binaries are
  licensed under the **GNU GPL v3**. FFmpeg source: https://ffmpeg.org/download.html.
  Build scripts: https://github.com/martinr92/ffmpeg-build-script-macos
- Includes LAME (MP3 encoder), licensed under the LGPL: https://lame.sourceforge.io

These binaries are redistributed unmodified for internal use at On Your Marks.
