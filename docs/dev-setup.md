# Dev setup

Pinned toolchain for this workspace: **Blood 0.0.23** (prebuilt Linux x86_64 build from
<https://github.com/anomalyco/blood>) and **clang-19** (Ubuntu 24.04: `19.1.1-1ubuntu1~24.04.2`).

Tested on Ubuntu 24.04 x86_64, headless (no display server, no Vulkan/wgpu, no Wayland/XCB dev headers).

## Host packages

```sh
sudo apt-get update
sudo apt-get install -y clang-19
```

`clang-19` is the C compiler Blood drives to build `pkg/ui`'s C host sources. Nothing else is
needed for the headless smoke test — `pkg/ui` guards its Linux window/GPU sources with
`__has_include`, so no Vulkan/wgpu and no Wayland/XCB/xkbcommon/FreeType/HarfBuzz/Fontconfig
`-dev` packages are required. (A *real* Linux window would need all of those; Android and
macOS desktop builds are not built on this host.)

## Blood compiler (into `$HOME/.blood`)

```sh
curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh
sh install.sh --version 0.0.23
```

The installer verifies the SHA-256 of `blood-0.0.23-linux-x86_64.tar.gz` against the release's
`SHA256SUMS.txt` and lays out:

```text
~/.blood/default -> toolchains/v0.0.23
~/.blood/bin/blood
~/.blood/bin/blood-dev
~/.blood/toolchains/v0.0.23/{blood, std-store/}
```

No `PATH` export is needed: `scripts/blood` runs `$HOME/.blood/bin/blood` when present and falls
back to `blood` on `PATH`:

```sh
scripts/blood --version    # blood 0.0.23 (#304e45c1, store vintage #ce5d0f30)
```

## Verify the toolchain

```sh
bash scripts/check-toolchain.sh
```

It fails if `blood` or `clang-19` is missing, prints both versions, then runs the headless UI
smoke test (`blood test -k smoke`) in `shell/smoke_tests.blood`:

```blood
test "smoke: headless ui renders text" {
    let sh = ui.Window.headless(ui.tokens.Theme.Dark)
    let w = ui.Scene.open<Msg>(64, 320.0, 160.0)
    ...
}
```

The test drives `ui.Window.headless` with `ui.OutlineText` — no display, no window is ever opened —
and asserts that a frame was produced, the text node got a non-empty layout rect, and the
framebuffer holds paint runs. Passing it proves `pkg/ui` (including its C sources) compiles and
runs its headless path on this host.

## Workspace

`workspace.blood` members:

| Member | package.blood | Deps |
|---|---|---|
| `core` | `caps: []` | — (pure session logic) |
| `sound` | `caps: [.Fs]` | `audio` (`.Blood`, `caps: [.Fs]`) |
| `platform` | `caps: []` | — (plain interfaces) |
| `shell` | `caps: []` | `ui` (`.Blood`, `allow_ffi: true`, `allow_callbacks: ["blood_ui_live_relayout_cb"]`), `ui.tokens` |
| `desktop` | `caps: []` | `ui` (with the same `allow_ffi`/`allow_callbacks`), `ui.app` (`allow_ffi: true`) |
| `android` | `caps: []` | `ui.android` (`allow_ffi: true`) |

`package.lock` is committed and pins every `.Blood` dependency to `refs/tags/v0.0.23`
(commit `f3fc22cb0beab5bef698feaf274a7d472deb61af`). Regenerate it after changing a manifest:

```sh
scripts/blood pkg lock
scripts/blood check
scripts/blood test
```

### Known limitation: `jni`

`android` does not list the std-store `jni` package: Blood 0.0.23 refuses `pkg/jni` as an external
`.Blood` dependency. Every wrapper in `pkg/jni` declares `needs { std.Unsafe }`, and the compiler
rejects `std.Unsafe` in any package that lives under `.blood/pkgs` (`54 definition(s) refused`,
`Code.ServiceWiring`, `compiler/check/provide/policy.blood:provide_unsafe_pkg_ok`). `blood check`
passes again once `jni` is out of the manifests. Add it back when the compiler allows it (or when
the JNI host code is written against a local `ffi` package).

The Android host recipe in `pkg/ui/android/README.md` uses `ui.android` only; it does not depend on
`jni`.

### Other states

- `scripts/blood check` — whole workspace, must print `ok: check`.
- `scripts/blood test` — runs every workspace test.
- Build outputs (`dist/`, `build/`, `*.so`, …) are ignored by `.gitignore`; Blood's own cache lives
  in `~/.cache/blood`.
