# Manav Mehta · vanam.dev

`manav@vanam.dev:~$ whoami`

**Technical Manager — IT & Infrastructure** · Mumbai, India

I lead data center, telecom, and enterprise IT operations. My work spans networking, cloud platforms, security baselines, and automation. I care about the day-to-day work that makes systems reliable: clear runbooks, capacity planning, and changes teams can reproduce.

Away from production, I experiment with self-hosting and build tools I want to use.

Got something interesting, or an infrastructure problem worth untangling? [Reach out](https://vanam.dev/contact).

[![vanam.dev](https://img.shields.io/badge/vanam.dev-203149?style=flat-square)](https://vanam.dev)
[![Selected work](https://img.shields.io/badge/selected_work-203149?style=flat-square)](https://vanam.dev/projects)
[![Blog](https://img.shields.io/badge/blog-203149?style=flat-square)](https://vanam.dev/blog)
[![Contact](https://img.shields.io/badge/contact-203149?style=flat-square)](https://vanam.dev/contact)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-203149?style=flat-square)](https://www.linkedin.com/in/vanam-san/)

![Animated network map: packets flow from the internet through edge, firewall, and core to app, database, and lab servers](assets/network.svg)

## `~/projects`

![Terminal loop showing Manav’s focus, uptime, and writing](assets/terminal.svg)

**Ops**
![Microsoft 365](https://img.shields.io/badge/Microsoft_365-203149?style=flat-square)
![Entra ID](https://img.shields.io/badge/Entra_ID-203149?style=flat-square)
![Intune](https://img.shields.io/badge/Intune-203149?style=flat-square)
![Linux](https://img.shields.io/badge/Linux-203149?style=flat-square&logo=linux&logoColor=6ee7b7)
![Debian](https://img.shields.io/badge/Debian-203149?style=flat-square&logo=debian&logoColor=6ee7b7)
![Docker](https://img.shields.io/badge/Docker-203149?style=flat-square&logo=docker&logoColor=6ee7b7)
![Networking (IT/OT)](https://img.shields.io/badge/Networking_%28IT%2FOT%29-203149?style=flat-square)
![ITIL v4](https://img.shields.io/badge/ITIL_v4-203149?style=flat-square)

**Builds**
![Go](https://img.shields.io/badge/Go-203149?style=flat-square&logo=go&logoColor=6ee7b7)
![Wails](https://img.shields.io/badge/Wails-203149?style=flat-square&logo=wails&logoColor=6ee7b7)
![Vue](https://img.shields.io/badge/Vue-203149?style=flat-square&logo=vuedotjs&logoColor=6ee7b7)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-203149?style=flat-square&logo=tailwindcss&logoColor=6ee7b7)
![TypeScript](https://img.shields.io/badge/TypeScript-203149?style=flat-square&logo=typescript&logoColor=6ee7b7)
![SQLite](https://img.shields.io/badge/SQLite-203149?style=flat-square&logo=sqlite&logoColor=6ee7b7)
![Typst](https://img.shields.io/badge/Typst-203149?style=flat-square&logo=typst&logoColor=6ee7b7)
![Astro](https://img.shields.io/badge/Astro-203149?style=flat-square&logo=astro&logoColor=6ee7b7)

{{range recentRepos 4 -}}
- [{{.Name}}]({{.URL}}){{with .Description}} — {{.}}{{end}}
{{end}}
## `~/writing`

**Technē Musings** covers infrastructure ownership, reliability, and lessons from working in IT.

{{range rss "https://vanam.dev/rss.xml" 5 -}}
- [{{.Title}}]({{.URL}})
{{end}}
[All posts →](https://vanam.dev/blog) · [RSS](https://vanam.dev/rss.xml)

## `~/activity`

[![Public repositories](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fapi.github.com%2Fusers%2Fvanam-san&query=%24.public_repos&style=flat-square&logo=github&logoColor=6ee7b7&label=public%20repos&labelColor=203149&color=2a4060)](https://github.com/vanam-san?tab=repositories)
[![Followers](https://img.shields.io/github/followers/vanam-san?style=flat-square&logo=github&logoColor=6ee7b7&label=followers&labelColor=203149&color=2a4060)](https://github.com/vanam-san?tab=followers)
[![vanam.dev status](https://img.shields.io/website?url=https%3A%2F%2Fvanam.dev&style=flat-square&logo=astro&logoColor=6ee7b7&label=vanam.dev&up_message=online&down_message=offline&labelColor=203149&color=2a4060)](https://vanam.dev)
[![Public gists](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fapi.github.com%2Fusers%2Fvanam-san&query=%24.public_gists&style=flat-square&logo=github&logoColor=6ee7b7&label=gists&labelColor=203149&color=2a4060)](https://gist.github.com/vanam-san)

<details>
<summary>Latest releases</summary>

{{range recentReleases 3 -}}
- [{{.Name}} {{.LastRelease.TagName}}]({{.LastRelease.URL}})
{{end}}
</details>

<details>
<summary>Recent pull requests</summary>

{{range recentPullRequests 3 -}}
- [{{.Title}}]({{.URL}}) on [{{.Repo.Name}}]({{.Repo.URL}})
{{end}}
</details>
