# workflows-sandbox

Throwaway caller for checking changes to `tehw0lf/workflows` in real pipeline runs. It calls `@main`.

| Workflow | Run | Expected |
|---|---|---|
| `images.yml` | pull request | the Docker scan runs `docker_pre` and builds both images; nothing is published |
| `images.yml` | push to `main` | tag `v0.1.0`; both images pushed; post-publish verification runs; summary lists the images and the lint result |
| `no-artifact.yml` | pull request | the artifact check job passes and the Docker scan steps are skipped |
| `no-artifact.yml` | push to `main` | tag `missing-v0.1.0`; the Docker job reports `nothing-published`; verification is skipped; summary does not show "Verified" |
| `audit.yml` | manual, on branch `audit-base` | the scan fails on `minimist` 1.2.5; a fix pull request lists `minimist` 1.2.5 to 1.2.8 |

Not covered: a failing artifact download, and publishing to npm, crates.io, Maven Central or the add-on stores.
