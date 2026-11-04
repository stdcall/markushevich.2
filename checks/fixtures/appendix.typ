#import "../../content/book-style.typ": book-style
#import "../../content/main-defs.typ": ed-note, eq, point
#import "../../content/statements.typ": properties
#import "../../content/appendix-defs.typ": *
#show: book-style

= Контроль главы
== Контроль параграфа
#point() <pt:fixture-main>
Короткое введение и исходная формула. #eq($ x=0 $) <eq:fixture-main>

#appendix-start()[Контроль отдельной статьи]<app:fixture-article>
#appendix-section()<sec:fixture-first>
#appendix-point()<pt:fixture-first>
Первый абзац с авторской сноской#appendix-note()[
  Первая авторская сноска отдельной статьи.
]<note:fixture-first> и продолжением строки.

#appendix-eq($ a_1=1 $) <eq:fixture-first>

#appendix-point()<pt:fixture-second>
Второй пункт и редакционное замечание#ed-note[Пояснение к условию].
#appendix-eq($ a_2=2 $) <eq:fixture-second>

#properties(numbering: "α)", [Первое условие. <prop:fixture-alpha>], [Второе
  условие. <prop:fixture-beta>])

#pagebreak()
#appendix-section()<sec:fixture-second>
#appendix-point()<pt:fixture-third>
Первый пункт второго раздела со второй авторской сноской#appendix-note()[Вторая
  авторская сноска после переноса страницы.]<note:fixture-second>.

#appendix-eq($ a_3=3 $) <eq:fixture-third>

#appendix-theorem(name: [проверка серии])[
  Утверждение с третьей авторской сноской#appendix-note()[
    Третья авторская сноска внутри утверждения.
  ]<note:fixture-third> сохраняет номер и размещение сноски.
]<thm:fixture-article>

Ссылки: @eq:fixture-main, @eq:fixture-first, @eq:fixture-second,
@eq:fixture-third; @pt:fixture-first, @pt:fixture-second, @pt:fixture-third;
@sec:fixture-first, @sec:fixture-second; @thm:fixture-article;
@prop:fixture-alpha, @prop:fixture-beta; @note:fixture-first,
@note:fixture-second и @note:fixture-third.
