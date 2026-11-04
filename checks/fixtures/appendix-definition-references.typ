#import "/content/book-style.typ": book-style
#import "/content/main-defs.typ": defined-term
#import "/content/appendix-defs.typ": *
#show: book-style
#appendix-start()[Контекст определений]<app:definitions>
#appendix-section()<sec:definition-first>
#appendix-point()<pt:definition-first>
#defined-term[#metadata(none)<def:fixture-first>Первый термин] относится к I.1.

#appendix-section()<sec:definition-second>
#appendix-point()<pt:definition-one>
Первый пункт второго раздела.

#appendix-point()<pt:definition-two>
Второй пункт содержит сноску#appendix-note()[
  #defined-term[#metadata(none)<def:fixture-note>Термин в сноске] относится к
  пункту, в котором стоит знак сноски.
]<note:definition>.

#appendix-point()<pt:definition-three>
#defined-term[#metadata(none)<def:fixture-third>Третий термин] определён здесь.

$ a=1. $ <eq:fixture-unnumbered>

Ссылки: @def:fixture-first; @def:fixture-third; @def:fixture-note;
@eq:fixture-unnumbered[тождество].
