#import "../../content/book-style.typ": book-style
#import "../../content/appendix-defs.typ": *
#show: book-style

#appendix-start()[Контроль пунктов с утверждениями]<app:statement-fixture>
#appendix-section()<sec:statement-fixture>
#appendix-point(statement: true)<pt:appendix-first-statement>
#appendix-theorem()[
  Утверждение без сноски начинает первый пункт.
]<thm:appendix-without-note>

#appendix-point()<pt:appendix-ordinary>
Обычный второй пункт сохраняет собственный номер.

#appendix-point(statement: true)<pt:appendix-note-statement>
#appendix-theorem()[
  Утверждение с авторской сноской#appendix-note()[
    Пояснение к утверждению остаётся на странице своего знака.
  ]<note:appendix-statement> начинает третий пункт.
]<thm:appendix-with-note>

Ссылки: @pt:appendix-first-statement, @pt:appendix-ordinary,
@pt:appendix-note-statement; @thm:appendix-without-note,
@thm:appendix-with-note.
