#import "/content/book-style.typ": book-style
#import "/content/appendix-defs.typ": *
#show: book-style
#set page(
  width: 280pt,
  height: 320pt,
  margin: 15pt,
  footer: none,
)

#appendix-start()[Сноски отдельной статьи]<app:note-placement>
#appendix-section()<sec:note-placement>
#for (index, clearance) in (80pt, 130pt, 180pt).enumerate() {
  pagebreak(weak: true)
  [Начало страницы.]
  v(clearance)
  [Рассмотрим утверждение#appendix-note[
      Источник содержит подробное доказательство. #emph[Заглавие] сохраняет
      начертание. #for _ in range(4) [
        Библиографическое описание и точные страницы занимают несколько строк.
      ]
    ]:]
  appendix-eq($ a+b=c $)
  appendix-theorem()[
    Пусть функция непрерывна в замкнутом круге. Положим модуль
    непрерывности#appendix-note[
      Пояснение набрано прямым шрифтом.
      $ omega(delta)=sup_(abs(z-z')<=delta) abs(f(z)-f(z')). $
      Последующее пояснение остаётся на странице своего знака.
    ] равным $omega(delta)$. #for _ in range(12) [
      Утверждение свободно продолжается на следующих страницах.
    ]
  ]
}
