// Open Strategy Games | print palette
#let pine = rgb("#133b36")
#let rust = rgb("#a33822")
#let paper = rgb("#f3f5ef")
#let serif = ("Lora", "Libertinus Serif")
#let sans = ("Montserrat", "DejaVu Sans")
#let mono = ("DejaVu Sans Mono", "Liberation Mono")
// ============================================
// 0. QUARTO COMPATIBILITY DEFINITIONS
// ============================================
#let horizontalrule = {
  v(1em)
  line(start: (25%, 0%), end: (75%, 0%), stroke: 0.5pt + gray)
  v(1em)
}

// FontAwesome icon stubs (Quarto references these in callout blocks)
#let fa-info() = "ℹ"
#let fa-info-circle() = "ℹ"
#let fa-lightbulb() = "💡"
#let fa-exclamation-triangle() = "⚠"
#let fa-exclamation-circle() = "❗"
#let fa-fire() = "🔥"
#let fa-ban() = "🚫"
#let fa-check-circle() = "✓"
#let fa-times-circle() = "✗"

// Quarto callout block
#let callout(
  body: [],
  title: none,
  background_color: rgb("#dae6fb"),
  icon_color: rgb("#0758E5"),
  icon: none,
  body_background_color: white,
) = block(
  breakable: true,
  width: 100%,
  fill: body_background_color,
  stroke: (left: 2pt + rust),
  inset: (left: 12pt, right: 10pt, top: 8pt, bottom: 8pt),
  above: 1em,
  below: 1em,
)[
  #if title != none {
    block(below: 4pt)[
      #text(weight: "bold", font: sans, fill: pine)[
        #if icon != none [#icon #h(3pt)]
        #title
      ]
    ]
  }
  #body
]

// Pandoc syntax-highlighted code block wrapper
#let Skylighting(lines) = block(
  fill: paper,
  width: 100%,
  inset: (x: 8pt, y: 6pt),
  radius: 2pt,
  breakable: true,
)[
  #set text(font: mono, size: 0.9em)
  #lines.join(linebreak())
]

// Pandoc syntax highlighting tokens
#let NormalTok(content) = content
#let AlertTok(content) = text(fill: rgb("#cd3c14"))[#content]
#let AnnotationTok(content) = text(fill: rgb("#60a0b0"), style: "italic")[#content]
#let AttributeTok(content) = text(fill: rgb("#7d9029"))[#content]
#let BaseNTok(content) = text(fill: rgb("#40a070"))[#content]
#let BuiltInTok(content) = content
#let CharTok(content) = text(fill: rgb("#4070a0"))[#content]
#let CommentTok(content) = text(fill: rgb("#60a0b0"), style: "italic")[#content]
#let CommentVarTok(content) = text(fill: rgb("#60a0b0"), weight: "bold", style: "italic")[#content]
#let ConstantTok(content) = text(fill: rgb("#880000"))[#content]
#let ControlFlowTok(content) = text(fill: rgb("#007020"), weight: "bold")[#content]
#let DataTypeTok(content) = text(fill: rgb("#902000"))[#content]
#let DecValTok(content) = text(fill: rgb("#40a070"))[#content]
#let DocumentationTok(content) = text(fill: rgb("#ba2121"), style: "italic")[#content]
#let ErrorTok(content) = text(fill: rgb("#ff0000"), weight: "bold")[#content]
#let ExtensionTok(content) = content
#let FloatTok(content) = text(fill: rgb("#40a070"))[#content]
#let FunctionTok(content) = text(fill: rgb("#06287e"))[#content]
#let ImportTok(content) = content
#let InformationTok(content) = text(fill: rgb("#60a0b0"), weight: "bold", style: "italic")[#content]
#let KeywordTok(content) = text(fill: rgb("#007020"), weight: "bold")[#content]
#let OperatorTok(content) = text(fill: rgb("#666666"))[#content]
#let OtherTok(content) = text(fill: rgb("#007020"))[#content]
#let PreprocessorTok(content) = text(fill: rgb("#bc7a00"))[#content]
#let RegionMarkerTok(content) = text(fill: rgb("#4444ff"), weight: "bold")[#content]
#let SpecialCharTok(content) = text(fill: rgb("#4070a0"))[#content]
#let SpecialStringTok(content) = text(fill: rgb("#4070a0"))[#content]
#let StringTok(content) = text(fill: rgb("#4070a0"))[#content]
#let VariableTok(content) = text(fill: rgb("#19177c"))[#content]
#let VerbatimStringTok(content) = text(fill: rgb("#4070a0"))[#content]
#let WarningTok(content) = text(fill: rgb("#60a0b0"), weight: "bold", style: "italic")[#content]

// ============================================
// 6 × 9 in. Keep running matter outside the text area.
#let book = [$title$]
#set page(width: 6in, height: 9in, binding: left,
  margin: (inside: 54pt, outside: 44pt, top: 57pt, bottom: 56pt))
#set text(font: serif, size: 10.5pt, fill: rgb("#202c29"), lang: "en")
#set par(leading: 0.62em, spacing: 0.8em, justify: false)
#show link: set text(fill: rgb("#096259"))
#let label-text(body) = text(font: sans, size: 8pt, weight: 600,
  tracking: 0.09em, fill: rust, upper(body))

// Cover
#grid(columns: (1fr, auto), align: horizon,
  label-text[Open Strategy Games],
  $if(cover-logo)$image("$cover-logo$", width: 34pt)$else$[]$endif$
)
#v(8pt)
#line(length: 100%, stroke: 1.5pt + pine)
#v(1fr)
#block(width: 100%)[
  #set par(leading: 0.35em)
  #text(font: serif, weight: 600, size: 32pt, fill: pine, hyphenate: false, book)
  $if(subtitle)$
  #v(12pt)
  #text(font: sans, size: 13pt, fill: pine)[$subtitle$]
  $endif$
]
#v(1.4fr)
#line(length: 36pt, stroke: 3pt + rust)
#v(7pt)
#text(size: 13pt, weight: 600)[$for(author)$$author$$sep$, $endfor$]
#v(4pt)
#label-text[Version $version$] #h(1fr) $if(license)$#label-text[CC BY-SA 4.0]$endif$

// Mirror the folio at the outside edge.
#let folio(style) = context {
  let num = text(font: sans, weight: 700, fill: rust, size: 10pt, counter(page).display(style))
  let name = text(font: sans, size: 8pt, fill: pine, book)
  set par(leading: 2pt)
  line(length: 100%, stroke: 0.5pt + pine)
  v(5pt)
  if calc.odd(here().page()) [#name #h(1fr) #num] else [#num #h(1fr) #name]
}
$if(toc)$
#set page(numbering: "i", footer: folio("i"))
#counter(page).update(1)
#label-text[Open Strategy Games]
#v(6pt)
#text(size: 24pt, weight: 600, fill: pine)[Contents]
#v(14pt)
#show outline: set text(size: 10pt)
#show outline.entry.where(level: 1): set text(weight: 600, fill: pine)
#outline(title: none, depth: $toc-depth$)
$endif$

#pagebreak(to: "odd")
#set page(numbering: "1", footer: folio("1"))
#counter(page).update(1)
#set par(justify: true)
#show heading: set text(font: sans, weight: 600, fill: pine, hyphenate: false)
#show heading: set par(justify: false, leading: 0.36em)
#show heading: set block(above: 1.35em, below: 0.65em, sticky: true)
#show heading.where(level: 1): set text(font: serif, size: 22pt, weight: 600)
#show heading.where(level: 2): set text(font: serif, size: 16pt, weight: 600)
#show heading.where(level: 3): set text(size: 11pt, fill: rust)
#show heading.where(level: 4): set text(size: 10pt)
#set list(indent: 3pt, body-indent: 6pt, marker: text(fill: rust)[•])
#show table: it => {
  let dense = type(it.columns) == array and it.columns.len() >= 5
  set text(font: sans, size: if dense { 7.5pt } else { 8.5pt }, hyphenate: true)
  set table(inset: (x: 2pt, y: 4pt)) if dense
  it
}
#show table: set par(justify: false, leading: 0.45em)
#set table(inset: (x: 4pt, y: 5pt), stroke: none,
  fill: (x, y) => if y == 0 { pine } else if calc.odd(y) { paper })
#show table.cell.where(y: 0): set text(weight: 700, fill: white)
#show raw: set text(font: mono, size: 0.85em, fill: pine)
// Preserve indentation and hard breaks, allow long log entries to wrap.
#show raw.where(block: true): it => block(width: 100%, breakable: true,
  fill: paper, stroke: (left: 1.5pt + pine), inset: (x: 8pt, y: 7pt))[
  #set par(justify: false, leading: 0.45em, hanging-indent: 1.2em)
  #set text(font: mono, size: 8pt, fill: pine, hyphenate: false, ligatures: false)
  #it.text.split("\n").map(row => row.replace(regex("^ +"), m => "\u{a0}" * m.text.len())).join(linebreak())
]
$body$
