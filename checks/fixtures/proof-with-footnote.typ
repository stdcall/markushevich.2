#import "/content/book-style.typ": book-style
#import "/content/statements.typ": proof
#show: book-style
#set page(width: 280pt, height: 320pt, margin: 15pt, header: none, footer: none)
#for clearance in (100pt, 145pt, 190pt) {
  pagebreak(weak: true)
  [Начало страницы.]
  v(clearance)
  proof[
    Рассмотрим ограниченную аналитическую функцию. Полученное частное также
    ограничено#footnote[
      Если $0<abs(z)<=r<1$, то по принципу максимума модуля:
      $ abs(phi(z))<=1/r^k [max_(abs(z)=r) abs(f(z))+abs(c)]<=(M+abs(c))/r^k. $
      Здесь $M=sup abs(f(z))$. Переходя к пределу при $r -> 1$, получим:
      $ abs(phi(z))<=M+abs(c). $
    ] и имеет ненулевое значение в начале координат.

    #for _ in range(18) [
      Дальнейшее доказательство занимает несколько строк и свободно продолжается
      на следующих страницах.
    ]
  ]
}
