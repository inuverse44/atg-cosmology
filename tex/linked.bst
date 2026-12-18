% Number entries in citation order. Link titles to the DOI or official URL.
ENTRY { author title journal volume number pages year publisher howpublished
        note doi url eprint archiveprefix } {} {}
INTEGERS { i n }
FUNCTION {authors}
{ author num.names$ 'n :=
  #1 'i :=
  { i n #1 + < }
  { i #1 >
      { i n = { " and " } { ", " } if$ write$ }
      'skip$ if$
    author i "{ff~}{vv~}{ll}{, jj}" format.name$ write$
    i #1 + 'i :=
  } while$
}
FUNCTION {destination}
{ doi empty$ { url empty$ { "" } { url } if$ }
             { "https://doi.org/" doi * } if$
}
FUNCTION {entry}
{ "\bibitem{" cite$ * "}" * write$ newline$
  authors ". " write$
  destination empty$
    { "Missing DOI or URL for " cite$ * warning$ title write$ }
    { "\href{" destination * "}{" * title * "}" * write$ } if$
  ". " write$
  journal empty$ 'skip$
    { "\emph{" journal * "}, " * write$
      volume empty$ 'skip$ { volume write$ } if$
      number empty$ 'skip$ { "(" number * ")" * write$ } if$
      pages empty$ 'skip$ { ":" pages * write$ } if$
      ", " write$ } if$
  publisher empty$ 'skip$ { publisher ", " * write$ } if$
  howpublished empty$ 'skip$ { howpublished ", " * write$ } if$
  year ". " * write$
  note empty$ 'skip$ { note ". " * write$ } if$
  doi empty$ 'skip$
    { "\href{" destination * "}{doi:\nolinkurl{" * doi * "}}. " * write$ } if$
  archiveprefix empty$ 'skip$
    { archiveprefix "arXiv" =
      { "\href{https://arxiv.org/abs/" eprint * "}{arXiv:" * eprint * "}." * write$ }
      'skip$ if$ } if$
  newline$ newline$
}
FUNCTION {article} { entry }
FUNCTION {book} { entry }
FUNCTION {misc} { entry }
FUNCTION {default.type} { entry }
READ
FUNCTION {begin.bib} { "\begin{thebibliography}{99}" write$ newline$ }
FUNCTION {end.bib} { "\end{thebibliography}" write$ newline$ }
EXECUTE {begin.bib}
ITERATE {call.type$}
EXECUTE {end.bib}
