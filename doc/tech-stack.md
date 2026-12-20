# Technology stack and dependencies

The repository has no package manifests or lockfiles. Its dependencies are GitHub Actions and hosted image services. Versions below come from `.github/workflows/scribe.yml` and `.github/dependabot.yml`.

## Content formats

| Item | Source |
| --- | --- |
| GitHub-flavoured Markdown with inline HTML (`<details>`) | `README.md`, `templates/README.tpl` |
| Go `text/template` syntax with markscribe functions | `templates/README.tpl` |
| SVG with CSS and SMIL animation | `assets/terminal.svg`, `assets/network.svg` |

## GitHub Actions

| Action | Declared version | Pinning | Used in |
| --- | --- | --- | --- |
| `actions/checkout` | `v4` | Major tag | `scribe.yml` |
| `muesli/readme-scribe` | `d2f6ab32d6b9f5b59941fe782d6c7e6499a37fe4` (`master`, 2021-06-22) | Commit SHA | `scribe.yml` |
| `stefanzweifel/git-auto-commit-action` | `v7` | Major tag | `scribe.yml` |

Only `muesli/readme-scribe` is pinned to a commit SHA; the other actions use major tags. The pin covers the action definition only: it runs the `fribbledom/markscribe` Docker image without a tag or digest, so the image itself is unpinned. That image's template engine lacks some helpers listed in the markscribe README (for example `contains`). Dependabot (`.github/dependabot.yml`) checks the `github-actions` ecosystem daily and prefixes its commits with `ci`.

## Secrets

| Secret | Purpose |
| --- | --- |
| `SCRIBE_TOKEN` | Personal token for the GitHub GraphQL queries in markscribe. Needs `read:user`, `repo:status`, and `public_repo`. |
| `GITHUB_TOKEN` | Built-in token used to commit `README.md`. |

## Hosted services (not version-pinned)

| Service | Used for |
| --- | --- |
| `img.shields.io` | Link, stack, public-repository, gist, followers, and website-status badges |
| `api.github.com` | Public repository and gist counts read by the shields.io dynamic badges (unauthenticated) |
| `vanam.dev/rss.xml` | Blog post feed |
| `vanam.dev` | Checked by the shields.io website-status badge |
