#import "/content/book-style.typ": book-style
#import "/content/statements.typ": numbered-lemma
#show: book-style
#set page(width: 280pt, height: 320pt, margin: 15pt, header: none, footer: none)
#for clearance in (80pt, 130pt, 180pt) {
  pagebreak(weak: true)
  [Начало страницы.]
  v(clearance)
  [Рассмотрим три леммы#footnote[
      Источник содержит подробное доказательство. #emph[Заглавие] сохраняет своё
      начертание. #for _ in range(4) [
        Библиографическое описание и точные страницы занимают несколько строк.
      ]
    ]:]
  numbered-lemma[
    Пусть функция непрерывна в замкнутом круге. Положим модуль
    непрерывности#footnote[
      Пояснение набрано прямым шрифтом.
      $ omega(delta)=sup_(abs(z-z')<=delta) abs(f(z)-f(z')). $
      Последующее пояснение остаётся на странице своего знака.
    ] равным $omega(delta)$. #for _ in range(12) [
      Утверждение свободно продолжается на следующих страницах.
    ]
  ]
}
