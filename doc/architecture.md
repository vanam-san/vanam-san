# Architecture

This repository is the GitHub profile README for `vanam-san`. `templates/README.tpl` is the source of truth. A scheduled GitHub Actions workflow keeps the rendered `README.md` current.

```mermaid
flowchart LR
  subgraph repo["vanam-san/vanam-san (master)"]
    tpl["templates/README.tpl"]
    readme["README.md"]
    svgs["assets/terminal.svg<br/>assets/network.svg"]
    scribe[".github/workflows/scribe.yml<br/>every 3 h, on template push"]
  end

  subgraph sources["Data sources"]
    rss["vanam.dev/rss.xml"]
    gql["GitHub GraphQL API<br/>recentRepos, recentReleases,<br/>recentPullRequests"]
  end

  badges["shields.io badges<br/>static, GitHub REST, Actions status"]
  typing["readme-typing-svg.demolab.com"]
  profile["github.com/vanam-san<br/>profile page"]

  tpl --> scribe
  rss --> scribe
  gql -- "SCRIBE_TOKEN" --> scribe
  scribe -- "git-auto-commit" --> readme
  readme --> profile
  svgs --> profile
  badges -- "loaded on view" --> profile
  typing -- "loaded on view" --> profile
```

## Components

- **Template (`templates/README.tpl`)**: static profile copy, badges, and markscribe expressions for blog posts, recent repositories, releases, and pull requests.
- **README workflow (`scribe.yml`)**: runs `muesli/readme-scribe` with the `SCRIBE_TOKEN` secret, writes `README.md`, and commits changes with `stefanzweifel/git-auto-commit-action`.
- **Animations (`assets/terminal.svg`, `assets/network.svg`)**: standalone SVGs. The terminal loop uses CSS animation. The network map uses SMIL `animateMotion` for packets and CSS for status lights. Both respect `prefers-reduced-motion`.
- **Badges**: shields.io static badges for links and stack, a dynamic JSON badge for the public repository count from the GitHub REST API, and a workflow status badge for `scribe.yml`.
- **Typing banner**: `readme-typing-svg.demolab.com`, loaded by the viewer's browser through GitHub's image proxy.
