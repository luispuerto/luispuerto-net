# [Luis Puerto](https://luispuerto.net) Source Code

[![Netlify Status](https://api.netlify.com/api/v1/badges/e747c978-bb75-4e89-baaa-d7e709185b5b/deploy-status)](https://app.netlify.com/sites/mystifying-haibt-8d1e50/deploys)
[![Hugo](https://img.shields.io/badge/hugo-0.170-ff4088.svg?logo=hugo)][Hugo]
[![Blowfish](https://img.shields.io/badge/theme-Blowfish%20v3.11-0ea5e9.svg)][Blowfish]
[![Font Awesome](https://img.shields.io/badge/icons-Font%20Awesome%207-538dd7.svg?logo=fontawesome)][FontAwesome]
[![GitHub](https://img.shields.io/github/license/luispuerto/luispuerto-net?label=code%20license&logo=open-source-initiative&color=#3DA639)][LICENSE]
[![License: CC BY-NC-SA 4.0](https://img.shields.io/badge/content%20license-CC%20BY--NC--SA%204.0-lightgrey?logo=creative-commons)][LICENSE4CONTENT]

[![blog feed](https://img.shields.io/badge/feed-blog-yellow?style=social&logo=rss)][feed]
[![Bluesky](https://img.shields.io/badge/bluesky-follow-1185fe?style=social&logo=bluesky)][bluesky]
[![Mastodon](https://img.shields.io/badge/mastodon-follow-6364ff?style=social&logo=mastodon)][mastodon]
[![linkedin](https://img.shields.io/badge/linkedin-connect-blue?style=social&logo=linkedin)][linkedin]

This is the source code of my personal site [luispuerto.net][]. It's built with [Hugo][] and deployed on [Netlify][]. I use the [Blowfish][] theme from [Nuno Coração][nunocoracao] as a base and I've added some changes from my _own vintage_. Please feel free to fork my work, I would be really happy to see that it helps others to build their sites too.

<sub>**NB**: Until November 2026 the site was built with [Jekyll][] and the [Minimal Mistakes][mmistakes-template] theme. The migration kept every old URL working (see [URL compatibility](#url-compatibility)). I've also archived **my work** in this repo previous to October 27, 2018 [here][site-back]. You can know more about the reasons **why** I've done that in this [blog post](https://luispuerto.net/blog/2018/11/05/cutting-down-the-size-of-your-repo/).</sub>

**Table of Contents**

- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Running the site locally](#running-the-site-locally)
  - [Building and deploying](#building-and-deploying)
  - [Updating the theme and icons](#updating-the-theme-and-icons)
- [Writing](#writing)
  - [New posts](#new-posts)
  - [Images, galleries and video](#images-galleries-and-video)
  - [Code blocks and the terminal window](#code-blocks-and-the-terminal-window)
  - [Font Awesome icons](#font-awesome-icons)
  - [Notes, emoji and other formatting](#notes-emoji-and-other-formatting)
- [How the site is put together](#how-the-site-is-put-together)
  - [Project structure](#project-structure)
  - [Customisations on top of Blowfish](#customisations-on-top-of-blowfish)
  - [URL compatibility](#url-compatibility)
  - [Migration from Jekyll](#migration-from-jekyll)
- [Built With](#built-with)
- [Issues](#issues)
- [Contributing](#contributing)
- [Versioning](#versioning)
- [Authors](#authors)
- [License](#license)
- [Acknowledgments](#acknowledgments)

## Getting Started

You can get a copy of this repo running the following in your terminal:

```shell
git clone https://github.com/luispuerto/luispuerto-net.git
cd luispuerto-net
```

### Prerequisites

The theme and the icons are [Hugo Modules][HugoModules], so besides Hugo you need Go and Git:

- [Hugo][] **0.167 – 0.170** (the range Blowfish v3.11 supports).
- [Go][] (any recent version; `go.mod` asks for 1.27).
- [Git][].

On macOS with [Homebrew][]:

```shell
brew install hugo go git
```

Check the [Hugo installation docs][HugoInstall] for other systems.

### Running the site locally

```shell
hugo server        # http://localhost:1313, reloads on every change
hugo server -D     # also show drafts
```

The first run downloads the modules (Blowfish and Font Awesome) into Hugo's cache, so it can take a minute.

### Building and deploying

```shell
hugo --gc --minify   # builds the site into public/
```

The site is deployed by [Netlify][] on every push. The build command and the Hugo/Go versions live in [`netlify.toml`][netlify.toml], and the redirects in [`static/_redirects`][redirects]. Deploy previews and branch deploys use their own URL as `baseURL`.

### Updating the theme and icons

```shell
hugo mod get -u                                   # update all modules
hugo mod get github.com/nunocoracao/blowfish/v3@latest   # or @vX.Y.Z to pin a version
hugo mod tidy
```

After updating Blowfish, check the overrides listed in [Customisations](#customisations-on-top-of-blowfish): they are copies of theme files and won't pick up upstream changes on their own. Also make sure the Hugo version in `netlify.toml` is still in the range the new Blowfish supports.

## Writing

### New posts

Posts live in `content/blog/` and are created from the [`archetypes/blog.md`][archetype] template:

```shell
# a folder ("page bundle") with the post and its images; recommended
hugo new content blog/2026-11-27-my-new-post/index.md

# or a single file; images then go to static/assets/images/blog/2026/
hugo new content blog/2026-11-27-my-new-post.md
```

- The title and the slug come from the filename. Slugs are always lowercase.
- The URL is `/blog/YYYY/MM/DD/<slug>/`, built from `date` and `slug`.
- New posts are drafts (`draft: true`). Preview them with `hugo server -D` and set `draft: false` to publish.
- In a page bundle, an image named `feature.jpg` (or `feature*.*`) becomes the banner automatically. Otherwise set `featureimage:` (path relative to `assets/`, e.g. `assets/images/blog/2026/photo.jpg`) and, optionally, `featureimagecaption:`.
- `categories:` and `tags:` feed the [archive][luis-archives] automatically.
- `showTableOfContents: true` adds a table of contents in the sidebar.
- Blog posts get related posts and share buttons automatically (set with `cascade` in [`content/blog/_index.md`][blog-index]).

The archetype ends with a cheat sheet in an HTML comment. It doesn't show on the page, but it ends up in the HTML source, so delete it before publishing.

### Images, galleries and video

```markdown
{{< figure src="photo.jpg" alt="Description" caption="Markdown *works* here" >}}
{{< figure src="photo.jpg" alt="…" figureClass="align-left" style="width: 40%" >}}

{{< gallery >}}
  <img src="a.jpg" class="grid-w33" alt="…" />
  <img src="b.jpg" class="grid-w33" alt="…" />
  <img src="c.jpg" class="grid-w33" alt="…" />
{{< /gallery >}}

{{< youtube VIDEO_ID >}}
{{< vimeo VIDEO_ID >}}
```

- `src` can be a file in the page bundle (`photo.jpg`), a path in the asset pipeline (`assets/images/blog/2018/photo.jpg`, without the leading slash) or an external URL.
- `figureClass` accepts `align-left`, `align-right` and `align-center` (from the old Minimal Mistakes site). `style` is an extra parameter added to Blowfish's `figure` shortcode for things like widths.
- Images under `static/assets/images/` are served at their old URLs **and** mounted into Hugo's asset pipeline, so `figure` and the banners get resized, responsive versions.

### Code blocks and the terminal window

All code blocks are black and highlighted with the GitHub Dark palette (in light and dark mode) whenever the block names its language:

````markdown
```r
library(sf)
```
````

Shell languages (`shell`, `sh`, `bash`, `zsh`, `fish`, `console`, `shell-session`, `powershell`, `terminal`) are drawn as a macOS-style **terminal window** with the three dots in the title bar. The title defaults to "Terminal" and can be set per block:

````markdown
```shell {title="~/projects/blog"}
hugo server -D
```
````

Other languages also accept `{title="…"}`, which adds a plain title bar. The copy button appears on hover. The colours were generated with `hugo gen chromastyles --style=github-dark`; to try another palette, regenerate them and replace that block at the end of [`assets/css/custom.css`][custom.css]. Inline `code` is grey so it doesn't look like a link.

### Font Awesome icons

The whole [Font Awesome Free][FontAwesome] SVG set (≈2,900 icons) is imported as a Hugo module and mounted under `assets/icons/fa/`. Use the icons with Blowfish's `icon` shortcode in Markdown or the `icon.html` partial in templates:

```markdown
{{< icon "fa/brands/github" >}}  {{< icon "fa/solid/house" >}}  {{< icon "fa/regular/copyright" >}}
```

```go-html-template
{{ partial "icon.html" "fa/brands/orcid" }}
```

- The path is `fa/<style>/<name>`, with `<style>` one of `brands`, `solid` or `regular`, and `<name>` the icon name on [fontawesome.com/search][FASearch] **without** the `fa-` prefix (Font Awesome 7 renamed a few icons, e.g. `rss-square` is now `square-rss`).
- Only the icons you use end up in the pages, inlined as SVG. No CSS, webfont or JavaScript from Font Awesome is loaded.
- Icons take the colour and size of the surrounding text (`fill="currentColor"`, `1em`).
- A wrong name stops the build with an error in Markdown; in templates the icon is simply left out.
- Blowfish's own icons (without the `fa/` prefix, e.g. `{{< icon "github" >}}`) keep working.
- The module is configured in [`config/_default/module.toml`][module.toml] and pinned in `go.mod`; update it with `hugo mod get -u github.com/FortAwesome/Font-Awesome`.

The footer, the contact page and the follow links use these icons.

### Notes, emoji and other formatting

```markdown
{{< alert >}}Heads up!{{< /alert >}}

**Note:** a paragraph that should stand out.
{.notice--warning}
```

- `{.notice--warning}`, `{.notice--danger}`, `{.notice--info}` and `{.notice--success}` style the paragraph or list just above them, like the old Minimal Mistakes notices.
- Block attributes go on the line after the block: `{.text-center .x-large}`, `{.align-right}`, `{style="…"}`. Sizes available: `.large`, `.x-large`, `.xx-large`, `.gigantic`, `.small`.
- Emoji shortcodes work: `:evergreen_tree:`, `:finland:`, `:switzerland:`.
- Footnotes: `text[^1]` … `[^1]: The note.`
- Raw HTML is allowed in Markdown.

## How the site is put together

### Project structure

```text
.
├── archetypes/blog.md            # template for new posts
├── assets/css/
│   ├── custom.css                # all custom styles (loaded by Blowfish)
│   └── schemes/crimson.css       # red colour scheme
├── config/_default/              # Hugo + Blowfish configuration
│   ├── hugo.toml                 #   URLs, taxonomies, feed, pagination
│   ├── languages.en.toml         #   author, bio and profile links
│   ├── markup.toml               #   Goldmark + syntax highlighting
│   ├── menus.en.toml             #   top menu
│   ├── module.toml               #   Blowfish + Font Awesome modules, mounts
│   └── params.toml               #   Blowfish options, footer links
├── content/
│   ├── _index.md                 # landing page
│   ├── blog/                     # posts (_index.md: banner, cascade)
│   └── aboutme.md, resume.md, contact.md, archive.md, license.md
├── data/moviequotes.json         # quotes for the 404 page
├── layouts/                      # overrides of Blowfish templates
├── static/
│   ├── _redirects                # Netlify redirects
│   ├── assets/images, assets/docs   # images and documents (old URLs)
│   └── fonts/                    # self-hosted Mr Dafoe and Nunito Sans
├── tools/jekyll2hugo.rb          # one-off Jekyll → Hugo converter
├── go.mod, go.sum                # module versions
└── netlify.toml                  # Netlify build settings
```

### Customisations on top of Blowfish

- **Landing page.** Blowfish's `landing` layout with my splash photo framed on the face, my name in *Mr Dafoe*, the hashtags and three cards (About me, Résumé, Blog) the same width as the recent posts.
- **Colours.** A custom `crimson` scheme ([`assets/css/schemes/crimson.css`][crimson]): warm greys with red links and accents.
- **Fonts.** *Avenir Next* when installed (Apple devices), *Nunito Sans* otherwise; my name in the landing and the top bar uses *Mr Dafoe*. Both web fonts are self-hosted in `static/fonts/`, so nothing is loaded from Google.
- **Layout.** Text column 80 characters wide on posts and pages; top bar with bigger, bold menu items; smaller gap under the fixed top bar.
- **Archive.** [`/archive/`][luis-archives] rebuilt like the old one: years and months with counts, categories and tags (by size, alphabetically and as a cloud) and an accordion with all posts by year. Generated from the posts by the [`archive` shortcode][archive-sc].
- **Footer.** Modelled on the old one: a *Follow* row with icons, then © with the OSI and Creative Commons icons, Tags, Categories, Source Code and *Powered by*. The follow links and the source-code URL are in the `[footer]` section of [`params.toml`][params.toml].
- **Share buttons.** Colourful, centred under the text, plain links with no third-party scripts (Bluesky, Mastodon, LinkedIn, Reddit, WhatsApp, Email).
- **404 page.** Full-page misty forest photo, a bigger "404" and a random quote from [`data/moviequotes.json`][moviequotes]; add your own with `line`, `source` and `"lang": "en"`.
- **Code blocks.** Black, highlighted, with the terminal window for shells (see [above](#code-blocks-and-the-terminal-window)).
- **No comments.** Disqus was removed; to add a comment system, create `layouts/partials/comments.html` and set `showComments = true`.
- **Search.** Blowfish's built-in search (Fuse.js on `index.json`) replaces Algolia.

Theme files I override (copied from **Blowfish v3.11**; re-check them when updating the theme):

| File | Why |
| --- | --- |
| `layouts/404.html` | background photo, credit, `moviequotes` data |
| `layouts/partials/footer.html` | old-style footer |
| `layouts/partials/sharing-links.html` | colourful, centred share buttons |
| `layouts/shortcodes/figure.html` | extra `style` parameter |
| `layouts/_default/_markup/render-codeblock.html` | terminal window for shell blocks |
| `layouts/shortcodes/archive.html` | *new*, archive page building blocks |

### URL compatibility

The migration kept the Jekyll URLs:

- Posts: `/blog/YYYY/MM/DD/<slug>/` (two old mixed-case slugs are now lowercase).
- Tags and categories: `/archive/tags/<tag>/` and `/archive/categories/<category>/`.
- Feed: `/feed.xml`. Images and documents: `/assets/…`.
- Redirects in [`static/_redirects`][redirects]: old pagination `/blog/pageN/` → `/blog/page/N/`, old year/month archives `/archive/YYYY/…` → `/archive/#posts-YYYY`, and the `resume.`, `pdf-resume.` and `webmail.` subdomains.

### Migration from Jekyll

[`tools/jekyll2hugo.rb`][converter] converted the Jekyll posts and pages: it maps the front matter to Hugo/Blowfish, turns `{% include figure|video|gallery %}` into shortcodes, and converts kramdown attributes (`{: .class}`) into Goldmark attributes or inline HTML. It was a one-off, but it's kept for reference:

```shell
ruby tools/jekyll2hugo.rb ../luispuerto-net-jekyll .
```

## Built With

- [Hugo][] - The static site generator that builds the site.
- [Blowfish][] - The Hugo theme I'm using, imported as a Hugo module.
- [Font Awesome Free][FontAwesome] - Icons, imported as a Hugo module (SVG only).
- [Netlify][] - Where the site is built and hosted, including redirects.
- [Google Fonts][GoogleFonts] - Source of the self-hosted *Mr Dafoe* and *Nunito Sans* fonts.
- [Unsplash][] - Some of the photos (404 page, blog banner, contact page).

You can see the licenses of all of them in [LICENSE4VENDORS][].

## Issues

Please submit any on [issues][], but please read first the [CONTRIBUTING.md][] file.

## Contributing

[![Contributor Covenant](https://img.shields.io/badge/Contributor%20Covenant-v1.4%20adopted-ff69b4.svg)](CODE_OF_CONDUCT.md)

Please read [CONTRIBUTING.md][] for details about how to contribute and the process of submitting a pull request to this repo. Note that we have subscribed to the Contributor Covenant as our code of conduct while participating in this community. Please read [CODE_OF_CONDUCT.md][] if you don't know about it.

I'm more than happy to accept contributions to the code and even more to the content, like for example if you encounter a typo, or you are a native English speaker and something you're reading isn't quite right. Even more if you think there is a mistake somewhere.

Please contribute.

## Versioning

I don't use any versioning system for the site itself, and I don't know if it's appropriate for a project like a blog. The theme and the icons are versioned with [SemVer][] and pinned in `go.mod`. You can check the available versions of this repo in its [tags][repo-tags].

## Authors

- **Luis Puerto** - _Maintainer and author of the site and the blog that it hosts_ - [@luispuerto][luispuerto-gh]
- **Nuno Coração** - _Creator of the Blowfish theme_ - [@nunocoracao][nunocoracao-gh]
- **Michael Rose** - _Creator of Minimal Mistakes, the theme of the previous version of the site_ - [@mmistakes][mmistakes-gh]

See also the list of [contributors][] who participated in this project, and the [Blowfish contributors][blowfish-contri].

## License

The code of this project is licensed under the MIT License; see the [LICENSE][] file for details. The content of the website is licensed under a Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International license; see the [LICENSE4CONTENT][] file for details.

The site uses third-party software, icons, fonts and photos with their own licenses; you can see them in the [LICENSE4VENDORS][] file.

## Acknowledgments

I would like to specially acknowledge Nuno Coração's work on Blowfish, and all the [contributors to Blowfish][blowfish-contri]. And Michael Rose and the [contributors to Minimal Mistakes][mmistakes-contri], whose template carried this site for years.


[Hugo]: https://gohugo.io
[HugoInstall]: https://gohugo.io/installation/
[HugoModules]: https://gohugo.io/hugo-modules/
[Go]: https://go.dev/dl/
[Git]: https://git-scm.com
[Homebrew]: https://brew.sh
[Blowfish]: https://blowfish.page
[nunocoracao]: https://github.com/nunocoracao
[nunocoracao-gh]: https://github.com/nunocoracao
[blowfish-contri]: https://github.com/nunocoracao/blowfish/graphs/contributors
[FontAwesome]: https://fontawesome.com
[FASearch]: https://fontawesome.com/search?ic=free
[GoogleFonts]: https://fonts.google.com
[Unsplash]: https://unsplash.com
[Jekyll]: https://jekyllrb.com
[Netlify]: https://netlify.com
[LICENSE]: LICENSE
[LICENSE4CONTENT]: LICENSE4CONTENT.md
[LICENSE4VENDORS]: LICENSE4VENDORS.md
[CONTRIBUTING.md]: CONTRIBUTING.md
[CODE_OF_CONDUCT.md]: CODE_OF_CONDUCT.md
[feed]: https://luispuerto.net/feed.xml
[bluesky]: https://bsky.app/profile/luispuerto.net
[mastodon]: https://mastodon.social/@lpuerto
[linkedin]: https://www.linkedin.com/in/lpuerto
[luispuerto.net]: https://luispuerto.net
[luis-archives]: https://luispuerto.net/archive/
[mmistakes-template]: https://mmistakes.github.io/minimal-mistakes/
[mmistakes-gh]: https://github.com/mmistakes
[mmistakes-contri]: https://github.com/mmistakes/minimal-mistakes/graphs/contributors
[site-back]: https://github.com/luispuerto/luispuerto-net.back
[netlify.toml]: netlify.toml
[redirects]: static/_redirects
[archetype]: archetypes/blog.md
[blog-index]: content/blog/_index.md
[custom.css]: assets/css/custom.css
[crimson]: assets/css/schemes/crimson.css
[module.toml]: config/_default/module.toml
[params.toml]: config/_default/params.toml
[moviequotes]: data/moviequotes.json
[archive-sc]: layouts/shortcodes/archive.html
[converter]: tools/jekyll2hugo.rb
[issues]: https://github.com/luispuerto/luispuerto-net/issues
[SemVer]: https://semver.org/
[repo-tags]: https://github.com/luispuerto/luispuerto-net/tags
[luispuerto-gh]: https://github.com/luispuerto
[contributors]: https://github.com/luispuerto/luispuerto-net/graphs/contributors
