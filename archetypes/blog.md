---
title: "{{ replace .File.ContentBaseName "-" " " | strings.TrimLeft "0123456789 " | title }}"
#subtitle: ""                   # optional; shown under the title (any page but the home)
date: {{ .Date }}
#lastmod: {{ .Date }}           # uncomment when you update the post
slug: "{{ .File.ContentBaseName | strings.TrimLeft "0123456789-" | lower }}"
draft: true
#summary: ""                    # optional; shown in lists and social cards (default: first paragraph)
categories: []                   # e.g. [Technology, RStats, GIS, Forestry, Personal]
tags: []                         # e.g. [macOS, homebrew, how-to]
featureimage: ""                 # banner; leave empty if the bundle has a feature.jpg
featureimagecaption: ""          # Markdown allowed, e.g. "Photo by X on [Unsplash](https://unsplash.com/...)"
showTableOfContents: false
---

Write the post here.

<!--
================================================================================
CHEAT SHEET (delete this block before publishing; it is an HTML comment, so it
does not show on the page, but it ends up in the page source)

New post (folder with its images next to it, recommended):
  hugo new content blog/YYYY-MM-DD-my-post/index.md
  → put feature.jpg in the folder and it becomes the banner automatically
New post (single file, images in static/assets/images/blog/YYYY/):
  hugo new content blog/YYYY-MM-DD-my-post.md
Preview drafts:  hugo server -D        Publish: set draft: false

URL: /blog/YYYY/MM/DD/<slug>/ (from date + slug)

Images
  {{</* figure src="photo.jpg" alt="..." caption="Markdown *works* here" */>}}
  {{</* figure src="photo.jpg" alt="..." figureClass="align-left" style="width: 40%" */>}}
     (figureClass: align-left | align-right | align-center)
  {{</* gallery */>}}
    <img src="a.jpg" class="grid-w33" alt="..." />
    <img src="b.jpg" class="grid-w33" alt="..." />
    <img src="c.jpg" class="grid-w33" alt="..." />
  {{</* /gallery */>}}

Video
  {{</* youtube VIDEO_ID */>}}      {{</* vimeo VIDEO_ID */>}}

Code (black, highlighted; shell languages get a terminal window)
  ```shell {title="~/projects"}
  brew install hugo
  ```
  ```r
  library(sf)
  ```

Notes / warnings
  {{</* alert */>}}Heads up!{{</* /alert */>}}
  or after a paragraph:  {.notice--warning}  {.notice--danger}  {.notice--info}

Icons (Font Awesome Free)
  {{</* icon "fa/brands/github" */>}}  {{</* icon "fa/solid/house" */>}}  {{</* icon "fa/regular/copyright" */>}}

Emoji: :evergreen_tree: :finland: :switzerland:     Footnotes: text[^1]  …  [^1]: The note.
Block attributes go on the line after the block: {.text-center .x-large}
================================================================================
-->
