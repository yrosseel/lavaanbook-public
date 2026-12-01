# The lavaan book

This repository contains the source files of *The lavaan book* by Yves
Rosseel, a book about the internals and the usage of the R package
[lavaan](https://lavaan.org) for structural equation modeling.

The rendered book can be read online; see <https://lavaan.org> for the
link.

## License

The online version of the book is licensed under the
[Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International
License](https://creativecommons.org/licenses/by-nc-sa/4.0/) (CC BY-NC-SA
4.0).

## Rendering

The book is written in [Quarto](https://quarto.org). To render it to
HTML:

```bash
quarto render --to html
```

The R code in the chapters is executed during rendering, with the
development version of lavaan. The rendered book lands in `_book/`.

## Feedback

Errors and suggestions can be reported as an issue in this repository.
