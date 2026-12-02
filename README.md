# paleopal

![paleopal — learn · teach · reproduce](myapp/www/logo_tagline.png)

A point-and-click web app for reproducible paleobiology analyses. Assemble a
workflow step by step — import occurrence data, clean and summarize it, and
build figures — and **paleopal** writes the equivalent, reproducible R script
for you to download.

Built on the [shinypal](https://github.com/willgearty/shinypal) framework and
served in the browser with [shinylive](https://posit-dev.github.io/r-shinylive/),
so there is nothing to install.

**Try it:** <https://williamgearty.com/paleopal/>

## Hosting the shinylive build

The site must be served with these response headers:

```
Cross-Origin-Opener-Policy: same-origin
Cross-Origin-Embedder-Policy: require-corp
```

palaeoverse loads h3jsr, which starts a V8 JavaScript context. Under webR, V8
only works on a cross-origin isolated page; without the headers, adding a
Paleobiology Tools step fails. GitHub Pages can't set custom headers, so the
live site gets them from Cloudflare.
