---
title: "Moving to Hugo"
date: 2026-11-29T21:16:28+01:00
#lastmod: 2026-11-29T21:16:28+01:00           # uncomment when you update the post
slug: "moving-to-hugo"
draft: true
#summary: ""                    # optional; shown in lists and social cards (default: first paragraph)
categories: [Technology]                   # e.g. [Technology, RStats, GIS, Forestry, Personal]
tags: [hugo, technology]                         # e.g. [macOS, homebrew, how-to]
featureimage: assets/images/blog/2026/jekyll-to-hugo.jpg
featureimagecaption: ""
showTableOfContents: false
---

I wanted for quite some time to move my blog from [Jekyll] 🧪 to [Hugo] ⚡️, and finally, I decided to take the plunge. I feared the process for long, and part of that was that I wanted to have a site more or less with the same look and feel as my previous setup. I couldn't find a template that had more or less the same design, so I never pursued the migration seriously until now. 

Recently I found the [Blowfish] 🐟 theme for Hugo, which closely matched the design I had before, and even added new things that looked quite cool. The discovery gave me a new hope that the migration could be successful and visually satisfying. So I decided to finally start the migration process with the help of Claude 🤖.

The process using Claude Code was quite smooth and efficient. Claude provided performed most of the heavy lifting and already in the first iteration I had a working and quite polished version of my blog in Hugo. After that I just needed to do some iterations to refine the layout and ensure everything matched my desired design.

Now I can enjoy the benefits of Hugo's speed and flexibility while maintaining the familiar design I had with Jekyll. The build time in Netlify is significantly faster compared to my previous Jekyll setup. It went from almost 1 minute to just 10 seconds, and in my computer from around 30 seconds to less than a second. 



The migration process, aided by Claude, has made it possible for me to have a modern, efficient, and visually consistent blog without the usual headaches associated with such transitions.



As a template in Hugo I decided to use [Blowfish]. It provided a clean and modern design that closely matched the look and feel of my previous Jekyll setup, making the transition smoother and visually consistent. The theme's flexibility allowed me to customize various aspects of the layout, typography, and color scheme to better align with my personal preferences and the overall aesthetic of my blog.

I love it! ❤️

I 

[Hugo]: https://gohugo.io/
[Jekyll]: https://jekyllrb.com/
[Blowfish]: https://themes.gohugo.io/themes/blowfish/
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
