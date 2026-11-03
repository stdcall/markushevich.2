#import "/content/book-style.typ": book-style
#import "/content/main-defs.typ": item-number
#import "/content/statements.typ": properties
#show: book-style
#let first = int(sys.inputs.at("start", default: "4"))

Обычная ссылка @prop:first; только номер #item-number[@prop:first].
Следующий пример #item-number[@prop:second]. См.
#item-number[@prop:first[первый пример]].

#pagebreak()
#properties(start: first, [Первый пример. <prop:first>])

#pagebreak()
#properties(after: [@prop:first], [Второй пример. <prop:second>])
