# Notice

Blood Browser Desktop is built on the Blood engine from
<https://github.com/context-dot-dev/blood-browser>, used under the MIT
License (see `LICENSE`, copyright Context.dev and Blood Browser
contributors). The engine packages (`pkg/app`, `pkg/engine`, `pkg/dom`,
`pkg/css`, `pkg/html`, `pkg/layout`, `pkg/paint`, `pkg/raster`, `pkg/net`,
`pkg/jsjit`, and the rest of the upstream `pkg/` tree, plus `docs/`,
`tests/`, `bench/` and `tools/`) are upstream work, included unchanged
except for workspace membership.

The desktop shell in `pkg/desktop` (`model.blood`, `features.blood`,
`store.blood`, `engine.blood`, `app.blood`, `features_tests.blood`) is new
code written for this repository, also under the MIT License.

Fonts and other third-party files keep their own terms; see `THIRD-PARTY.md`.
Blood itself is from <https://github.com/anomalyco/blood> (`blood` 0.0.21
toolchain pinned by `workspace.blood`).
