#import "/content/book-style.typ": book-style
#show: book-style
#set page(
  width: 280pt,
  height: 400pt,
  margin: 15pt,
  numbering: none,
  header: none,
  footer: none,
)
Начало страницы.
#v(80pt)
Из равенства
$ a+b=c, $
#metadata("tail-start") <tail-start>
где величины определены следующим образом.
#for _ in range(14) [
  Продолжение длинного абзаца с обычным переносом строк и страниц.
]
В конце этого рассуждения дана авторская ссылка#footnote[
  Текст авторской сноски.
], относящаяся к последнему утверждению.
