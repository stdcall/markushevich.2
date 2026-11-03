#import "/content/book-style.typ": book-style
#import "/content/main-defs.typ": defined-term, point
#import "/content/statements.typ": numbered-lemma, numbered-theorem, theorem
#show: book-style
#counter(heading).update((5, 3, 1))
#point(statement: true) <pt:direct-lemma>
#numbered-lemma[Первое утверждение.] <lem:direct-first>
#numbered-lemma[Второе утверждение.] <lem:direct-second>
#point(statement: true) <pt:direct-theorem>
#theorem[Утверждение без собственного номера.] <thm:direct-unnumbered>
#point(statement: true) <pt:direct-numbered-theorem>
#numbered-theorem[Утверждение с номером.] <thm:direct-numbered>
#point() <pt:ordinary-after-statements> Обычный текст. #numbered-lemma[Обычная
  последующая лемма.] <lem:ordinary-after-text>
#defined-term[#metadata(none)<def:native-term>Определение] относится к этому
пункту. Ссылки: @pt:direct-lemma; @lem:direct-first; @lem:direct-second;
@pt:direct-theorem; @pt:direct-numbered-theorem; @def:native-term.
#pagebreak()
#block(width: 145pt)[Слова перед определением #defined-term[#metadata(
      none,
    )<def:wrapped-term>Определяемое] продолжение.]
Ссылка на термин: @def:wrapped-term.
