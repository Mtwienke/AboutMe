# CV source

[`cv.typ`](cv.typ) is the editable source for the [public English CV](cv.pdf). Update the source and export a new PDF from the repository root with [Typst](https://typst.app/open-source/):

```sh
typst compile --pdf-standard ua-1 cv/cv.typ cv/cv.pdf
```

Before publishing, check the layout and links, and confirm that the PDF text copies in reading order. Keep private contact details and application-specific variants outside the public source.
