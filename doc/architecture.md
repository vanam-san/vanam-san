# Architecture

This repository is the GitHub profile README for `vanam-san`. `templates/README.tpl` is the source of truth. A scheduled GitHub Actions workflow keeps the rendered `README.md` current.

```mermaid
flowchart LR
  subgraph repo["vanam-san/vanam-san (master)"]
    tpl["templates/README.tpl"]
    readme["README.md"]
    svgs["assets/terminal.svg<br/>assets/network.svg"]
    scribe[".github/workflows/scribe.yml<br/>06:00 and 18:00 UTC, on template push"]
  end

  subgraph sources["Data sources"]
    rss["vanam.dev/rss.xml"]
    gql["GitHub GraphQL API<br/>recentRepos, recentReleases,<br/>recentPullRequests"]
  end

  badges["shields.io badges<br/>static, GitHub, website status"]
  profile["github.com/vanam-san<br/>profile page"]

  tpl --> scribe
  rss --> scribe
  gql -- "SCRIBE_TOKEN" --> scribe
  scribe -- "git-auto-commit" --> readme
  readme --> profile
  svgs --> profile
  badges -- "loaded on view" --> profile
```

## Components

- **Template (`templates/README.tpl`)**: static profile copy, a contact call to action, link and stack badges, and markscribe expressions for blog posts, recent repositories, releases, and pull requests. Repository names are shown in full `owner/repo` form.
- **README workflow (`scribe.yml`)**: runs `muesli/readme-scribe` (pinned to a commit SHA) with the `SCRIBE_TOKEN` secret, writes `README.md`, and commits changes with `stefanzweifel/git-auto-commit-action`.
- **Animations (`assets/terminal.svg`, `assets/network.svg`)**: standalone SVGs with a 1px border. The network map sits under the bio. The terminal loop uses CSS animation. The network map uses SMIL `animateMotion` for packets and CSS for status lights. Both respect `prefers-reduced-motion`.
- **Badges**: shields.io static badges for links and for the Ops and Builds stack rows; dynamic JSON badges for the public repository and gist counts from the GitHub REST API; a GitHub followers badge; and a website-status badge that checks vanam.dev.
