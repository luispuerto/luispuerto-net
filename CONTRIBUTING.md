# Contributing

When contributing to this repository, please first discuss the change you wish to make via [issue][issues], email, or any other method with the owners of this repository before making a change.

Please note we have a [code of conduct][], please follow it in all your interactions with the project.

## Pull Request Process

There could be two kinds of pull request, for the code or for the content.

### Code

1. Make sure the site builds without errors or warnings: `hugo --gc --minify`.
2. Keep theme changes as overrides in `layouts/` or `assets/css/custom.css` instead of patching the Blowfish module, and say in a comment at the top of an override which Blowfish version it was copied from.
3. Update the [README.md][readme] if you change how something works (config, shortcodes, icons, deployment…).
4. You may merge the Pull Request once you have the sign-off of another developer, or if you do not have permission to do that, you may request the reviewer to merge it for you.

### Content

1. Preview your post with `hugo server -D` and check that images, code blocks and links look right.
2. Please verify that there are no broken links in your post or corrections to a post, or any other content. You can use a link checker such as [lychee][] (`lychee public/`) or [`htmltest`][htmltest] on the built site.
3. If you fix a typo or a mistake, thank you! Small corrections are always welcome.

[issues]: https://github.com/luispuerto/luispuerto.net/issues
[code of conduct]: CODE_OF_CONDUCT.md
[readme]: README.md
[lychee]: https://github.com/lycheeverse/lychee
[htmltest]: https://github.com/wjdp/htmltest
