# TidyDeps for Scoop

[TidyDeps](https://tidydeps.com) finds the build folders, package caches and old installers
your projects left behind on every drive, and clears them safely.

```powershell
scoop bucket add tidydeps https://github.com/rohit-ludbe/scoop-tidydeps
scoop install tidydeps/tidydeps
```

This installs the app (Start menu: **TidyDeps**) and the `tidydeps` command. Update with
`scoop update tidydeps`.

Files come from `https://tidydeps.com/downloads/` and are checked against the SHA-256 published
with each release. The manifest updates itself from tidydeps.com every few hours.

Other ways to install, for Windows, macOS and Linux: <https://tidydeps.com/download>
