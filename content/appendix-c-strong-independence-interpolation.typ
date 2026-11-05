#import "appendix-defs.typ": *
#import "main-defs.typ": defined-term, source, variant-eq
#import "statements.typ": proof
#import "bibliography-style.typ": bib-authors, bib-title

#source(602)
#appendix-section(
  reset-equations: true,
)<sec:analytic-basis-independence-interpolation>

#appendix-point()<pt:basis-coefficient-matrices>
Пусть $lr({f_n lr((z))})$ — система функций, принадлежащих $E_R$:

#appendix-eq(
  $
    lr({f_n lr((z))=sum_(j=0)^oo a_n^((j)) z^j})
    quad (n=0,1,2,dots).
  $,
)<eq:basis-system-taylor-coefficients>

#source(603)
Если $lr({f_n lr((z))})$ — полная система, то выполняются соотношения

#appendix-eq(
  $
    z^j=lim_(n->oo) [alpha_(n,0)^((j)) f_0 lr((z))+dots
      +alpha_(n,n)^((j)) f_n lr((z))]
    quad (j=0,1,2,dots).
  $,
)<eq:basis-monomial-approximants>

При этом согласно @pt:appendix-coefficient-null-condition раздела
@sec:appendix-basis-foundations (см. сноску
#appendix-note-ref[@note:appendix-author-5]) можно предполагать, что
последовательности $lr({alpha_(n,k)^((j))})$ сходятся:

#appendix-eq(
  $
    lim_(n->oo) alpha_(n,k)^((j))=alpha_k^((j))
    quad (k,j=0,1,2,dots).
  $,
)<eq:basis-limiting-coefficient-rows>

Подставляя @eq:basis-system-taylor-coefficients в соотношения
@eq:basis-monomial-approximants, получаем

#appendix-eq(
  $
    lim_(n->oo) [alpha_(n,0)^((j)) a_0^((k))+dots
      +alpha_(n,n)^((j)) a_n^((k))]=delta_(j k)
    quad (j,k=0,1,2,dots),
  $,
)<eq:basis-left-inverse-limit>

где $delta_(j k)=0$ при $j!=k$ и $delta_(j j)=1$. В частности, если вместо
соотношений @eq:basis-monomial-approximants выполняются разложения в ряды

#variant-eq[@eq:basis-monomial-approximants][$
  z^j=sum_(n=0)^oo alpha_n^((j)) f_n lr((z))
  quad (j=0,1,2,dots),
$]<eq:basis-monomial-series>

то

#variant-eq[@eq:basis-left-inverse-limit][$
  sum_(n=0)^oo alpha_n^((j)) a_n^((k))=delta_(j k)
  quad (j,k=0,1,2,dots).
$]<eq:basis-left-inverse-series>

#appendix-point(statement: true)<pt:basis-matrix-independence-criterion>
#appendix-family("strong-independence", cases: true)
#appendix-theorem(family: "strong-independence")[
  Для того чтобы система функций @eq:basis-system-taylor-coefficients, полная в
  пространстве $E_R$, была у. л. н. системой, необходимо и достаточно, чтобы, по
  крайней мере, одна система чисел $lr({alpha_k^((j))})$, определяемых
  соотношениями @eq:basis-monomial-approximants и
  @eq:basis-limiting-coefficient-rows, удовлетворяла условиям:

  #appendix-eq(
    $
      limits(overline(lim))_(j->oo) root(j, abs(alpha_k^((j))))=rho_k<R
      quad (k=0,1,2,dots),
    $,
  )<eq:basis-row-moment-growth>

  #appendix-eq(
    $
      sum_(j=0)^oo a_n^((j)) alpha_m^((j))=delta_(n m)
      quad (n,m=0,1,2,dots).
    $,
  )<eq:basis-right-inverse-identity>
]<thm:basis-matrix-independence>

#proof[
  Допустим, что система $lr({f_n lr((z))})$ — у. л. н. система. Тогда существует
  система линейных функционалов $lr({L_n})$, биортогональная с
  $lr({f_n lr((z))})$. Поэтому

  $
    alpha_k^((j))=lim_(n->oo) alpha_(n,k)^((j))
    =lim_(n->oo) L_k [alpha_(n,0)^((j)) f_0 lr((z))+dots
      +alpha_(n,n)^((j)) f_n lr((z))]=L_k lr((z^j))
  $

  и, следовательно, в силу @pt:appendix-continuous-dual раздела
  @sec:appendix-basis-foundations
  $limits(overline(lim))_(j->oo) root(j, abs(alpha_k^((j))))<R$
  $(k=0,1,2,dots)$. Итак, условие @eq:basis-row-moment-growth есть следствие из
  у. л. н. системы. Но, далее, в случае у. л. н.

  $
    L_k [f_m lr((z))]=lim_(n->oo) L_k [sum_(j=0)^n a_m^((j)) z^j]
    =lim_(n->oo) sum_(j=0)^n a_m^((j)) L_k lr((z^j))=delta_(k m),
  $

  и так как $L_k lr((z^j))=alpha_k^((j))$, то отсюда и следуют соотношения
  @eq:basis-right-inverse-identity.
  #source(604)
  Докажем теперь достаточность условий @eq:basis-row-moment-growth и
  @eq:basis-right-inverse-identity для у. л. н. системы
  @eq:basis-system-taylor-coefficients. Пусть $f(z)=sum_(j=0)^oo a_j z^j$ —
  произвольный элемент $E_R$
  $(limits(overline(lim))_(j->oo) root(j, abs(a_j))<=frac(1, R))$. Определим
  функционалы $lr({L_n})$, полагая

  $
    L_n lr((f))=sum_(j=0)^oo a_j alpha_n^((j))
    quad (n=0,1,2,dots).
  $

  В силу условий @eq:basis-row-moment-growth $L_n lr((f))$ являются линейными
  функционалами на $E_R$ (@pt:appendix-continuous-dual,
  @sec:appendix-basis-foundations). Остается заметить, что в силу условий
  @eq:basis-right-inverse-identity

  $
    L_k [f_n lr((z))]=sum_(j=0)^oo a_n^((j)) alpha_k^((j))=delta_(n k).
  $

  Отсюда в силу @pt:appendix-biorthogonal-coordinates раздела
  @sec:appendix-basis-foundations следует, что $lr({f_n lr((z))})$ — у. л. н.
  система.
]

#appendix-point()<pt:basis-triangular-polynomial-criterion>
Для полноты исследования мы должны еще убедиться, что условия
@eq:basis-row-moment-growth и @eq:basis-right-inverse-identity, взятые в
отдельности, не будут достаточными для у. л. н. системы $lr({f_n lr((z))})$.
Заметим сначала, что условие @eq:basis-right-inverse-identity всегда
выполняется, если $f_n lr((z))$ — полином степени $n$ (точно!), причем
коэффициенты $alpha_k^((j))$ определяются путем последовательного решения
уравнений @eq:basis-system-taylor-coefficients относительно $z^j$. В самом деле,
если

$
  f_n lr((z))=sum_(j=0)^n a_n^((j)) z^j
  quad (n=0,1,2,dots; a_n^((n))!=0)
$

и

$ z^j=sum_(k=0)^j alpha_k^((j)) f_k lr((z)), $

то имеем тождество

$
  f_n lr((z))=sum_(j=0)^n sum_(k=0)^j a_n^((j)) alpha_k^((j))
  f_k lr((z))=sum_(k=0)^n f_k lr((z)) sum_(j=k)^n
  a_n^((j)) alpha_k^((j)),
$

откуда в силу линейной независимости $lr({f_n lr((z))})$, вытекающей из нашей
гипотезы:

$
  sum_(j=k)^n a_n^((j)) alpha_k^((j))
  =sum_(j=0)^oo a_n^((j)) alpha_k^((j))=delta_(n k),
$

т. е. получаем условия @eq:basis-right-inverse-identity, хотя условия
@eq:basis-row-moment-growth могут быть и не выполнены. Отметим, в частности,
вытекающую отсюда теорему:

#appendix-theorem(family: "strong-independence")[
  Для того чтобы система полиномов
  $f_n lr((z))=sum_(j=0)^n a_n^((j)) z^j$
  $(n=0,1,2,dots; a_n^((n))!=0)$ была у. л. н. системой в $E_R$, необходимо и
  достаточно, чтобы коэффициенты $lr({alpha_k^((j))})$,
  #source(605)
  определяемые из соотношений $z^j=sum_(k=0)^j alpha_k^((j)) f_k lr((z))$,
  удовлетворяли условиям:

  $
    limits(overline(lim))_(j->oo) root(j, abs(alpha_k^((j))))=rho_k<R
    quad (k=0,1,2,dots).
  $
]<thm:basis-triangular-polynomial-independence>

#appendix-point()<pt:basis-moment-growth-insufficient>
Покажем теперь, что одни лишь условия @eq:basis-row-moment-growth недостаточны
для у. л. н. независимости функций $lr({f_n lr((z))})$, если эти функции не
являются полиномами, степени которых строго совпадают с индексом $n$. Наше
утверждение останется в силе даже и тогда, когда мы будем предполагать, что
$lr({f_n lr((z))})$ — система линейно независимых функций, не допускающая
нетривиальных разложений нуля. Соответствующий пример (для пространства $E_1$)
получаем, полагая

$
  f_n lr((z))=lr((frac(1+z, 1-z)))^n
  quad (n=0,1,2,dots).
$<eq:basis-cayley-power-system>

Что эта система является полной, вытекает из того, что, полагая
$zeta=frac(1+z, 1-z)$, мы приходим к системе $lr({zeta^n})$ $(n=0,1,2,dots)$,
являющейся полной в преобразованной области $op("Re") zeta>0$. Линейная
независимость системы $lr({f_n lr((z))})$ и отсутствие нетривиальных разложений
нуля очевидны. Однако, рассматривая рациональные функции вида
$frac(zeta^p, (1+zeta)^q)$ и аппроксимируя их соответствующим образом полиномами
относительно $zeta$ внутри области $op("Re") zeta> -1$, убеждаемся, что
существует последовательность полиномов, сходящаяся к нулю внутри области
$op("Re") zeta>0$, с коэффициентами при фиксированной и притом младшей в них
$p$-й степени $zeta$, равными 1. Отсюда, возвращаясь к $z$ посредством
$zeta=frac(1+z, 1-z)$, заключаем, что каждая функция $f_n lr((z))$ принадлежит к
замкнутой линейной оболочке всех следующих за ней функций.

Можно легко показать, что в таком случае соотношениям
@eq:basis-monomial-approximants и @eq:basis-limiting-coefficient-rows можно
удовлетворить совершенно произвольными числами $alpha_n^((j))$, в частности,
такими, что будут выполнены условия @eq:basis-row-moment-growth. Итак,
существует система $lr({f_n lr((z))})$ линейно независимых функций, не
допускающая нетривиальных разложений нуля, удовлетворяющая условиям
@eq:basis-row-moment-growth и все же не являющаяся у. л. н. системой.

Заметим, что из указанного здесь свойства системы функций
$lr({lr((frac(1+z, 1-z)))^n})$ вытекает (см. сноску
#appendix-note-ref[@note:appendix-author-5]) существование универсального ряда
вида #metadata(none)<eq:basis-universal-cayley-series>
$sum_(n=0)^oo A_n lr((frac(1+z, 1-z)))^n$ для функций, аналитических в единичном
круге,
#source(606)
или, что то же самое, существование универсального степенного ряда вида
$sum_(n=0)^oo A_n zeta^n$ для функций, аналитических в полуплоскости
$op("Re") zeta>0$.

#appendix-point()<pt:basis-newton-interpolation>
Пусть $lr({f_n lr((z))})$ — система аналитических функций, полная в пространстве
$E_R$ функций, аналитических в области $abs(z)<R$. Предположим, что она есть у.
л. н. система. Тогда существует биортогональная к ней система линейных
функционалов $lr({L_n})$. Если последняя обладает свойством единственности
относительно всего $E_R$, то $lr({f_n lr((z))})$ представляет базис в широком
смысле для $E_R$. Наконец, если ряд $sum_(n=0)^oo L_n lr((f)) dot f_n lr((z))$
сходится для любой функции $f(z) in E_R$, то $lr({f_n lr((z))})$ есть базис
$E_R$ (в узком смысле) (см. @pt:appendix-narrow-basis-conditions раздела
@sec:appendix-basis-foundations).

#heading(level: 4, numbering: none, outlined: false)[
  Примеры. Интерполяция (линейная схема).
]
Пусть $c_1,c_2,dots$ — последовательность точек комплексной плоскости.
Рассмотрим последовательность полиномов #defined-term[#metadata(
    none,
  )<def:basis-newton-polynomials>$P_0=1$], $P_n lr((z))=(z-c_1) dots.c (z-c_n)$
$(n=1,2,dots)$ — интерполяционных полиномов с точками интерполяции $lr({c_n})$.
Очевидно, что система $lr({P_n lr((z))})$ полна в любом круге $abs(z)<R$. Однако
для у. л. н. системы $lr({P_n lr((z))})$ нужно наложить на $lr({c_n})$
дополнительные условия. Именно, для того чтобы система $lr({P_n lr((z))})$ была
у. л. н. системой в круге $abs(z)<R$, необходимо и достаточно, чтобы выполнялись
условия

$ abs(c_n)<R quad (n=1,2,dots). $

Для доказательства рассмотрим тождества

$
  z^n=sum_(j=0)^n P_j lr((z)) frac(1, 2 pi i)
  integral_(abs(zeta)=rho_j>max[abs(c_1),dots,abs(c_(j+1))])
  frac(zeta^n dif zeta, P_(j+1) lr((zeta)))
  quad (n=0,1,2,dots).
$<eq:basis-newton-monomial-expansion>

Из них выводим, что необходимое и достаточное условие у. л. н. полиномов
$lr({P_j lr((z))})$ заключается в следующем (см.
@thm:basis-triangular-polynomial-independence этого раздела):

$
  limits(overline(lim))_(n->oo) root(
    n, abs(
      frac(1, 2 pi i)
      integral_(abs(zeta)=rho_j) frac(
        zeta^n dif zeta,
        P_(j+1) lr((zeta))
      )
    )
  )<R quad (j=0,1,2,dots).
$<eq:basis-newton-moment-growth>

Но это условие удовлетворяется тогда и только тогда, когда $abs(c_n)<R$
$(n=1,2,dots)$. В самом деле, пусть $abs(c_n)<R$ $(n=1,2,dots)$; тогда при
фиксированном $j$ имеем, обозначая $max(abs(c_1), dots, abs(c_(j+1)))=r<R$,

$
  abs(
    frac(1, 2 pi i) integral_(abs(zeta)=rho>r)
    frac(zeta^n dif zeta, P_(j+1) lr((zeta)))
  )
  =abs(sum_(a!=0) frac(A, a^alpha) binom(n, alpha) a^n)
  <K n^(j+1) r^n,
$

#source(607)
откуда

$
  limits(overline(lim))_(n->oo) root(
    n, abs(
      frac(1, 2 pi i)
      integral_(abs(zeta)=rho) frac(
        zeta^n dif zeta,
        P_(j+1) lr((zeta))
      )
    )
  )<=r<R quad (j=0,1,2,dots),
$

т. е. система $lr({P_n lr((z))})$ есть у. л. н. система в круге $abs(z)<R$.
Допустим теперь, что условие $abs(c_n)<R$ не выполнено для всех $n$, и пусть
$c_(j+1)$ — число с наименьшим индексом, удовлетворяющее неравенству
$abs(c_(j+1))>=R$. Тогда

$
  frac(1, P_(j+1) lr((zeta)))=frac(A_0, zeta-c_(j+1))
  +sum_(a!=c_(j+1)) frac(A, (zeta-a)^(alpha+1)) quad (A_0!=0),
$<eq:basis-newton-first-exterior-pole>

$
  abs(
    frac(1, 2 pi i) integral_(abs(zeta)=rho>abs(c_(j+1)))
    frac(zeta^n dif zeta, P_(j+1) lr((zeta)))
  )
  =abs(
    A_0 c_(j+1)^n
    +sum_(a!=0, a!=c_(j+1)) frac(A, a^alpha) binom(n, alpha) a^n
  )
  \ =abs(A_0) dot abs(c_(j+1))^n
  abs(
    1+sum_(a!=0, a!=c_(j+1)) frac(A, A_0 a^alpha)
    binom(n, alpha) lr((frac(a, c_(j+1))))^n
  ),
$

откуда

$
  lim_(n->oo) root(
    n, abs(
      frac(1, 2 pi i)
      integral_(abs(zeta)=rho) frac(
        zeta^n dif zeta,
        P_(j+1) lr((zeta))
      )
    )
  )=abs(c_(j+1))>=R,
$

и система $lr({P_n lr((z))})$ не может быть у. л. н. системой в круге
$abs(z)<R$. Считая условия $abs(c_n)<R$ $(n=1,2,dots)$ выполненными, мы можем
записать линейные функционалы $lr({L_n})$, биортогональные с полиномами
$lr({P_n lr((z))})$, в виде

$
  L_n lr((f))=frac(1, 2 pi i)
  integral_(R>abs(zeta)=rho>max[abs(c_1),dots,abs(c_(n+1))])
  frac(f(zeta) dif zeta, P_(n+1) lr((zeta))).
$<eq:basis-newton-functionals>

Вообще говоря, $lr({L_n})$ не обладают свойством единственности относительно
всего пространства $E_R$, т. е. полная и у. л. н. система полиномов
$lr({P_n lr((z))})$ не образует базиса $E_R$ (в широком смысле). Покажем, что,
для того чтобы система $lr({P_n lr((z))})$ составляла базис $E_R$ (в широком
смысле), необходимо и достаточно, чтобы при выполнении предыдущих условий хотя
бы одна предельная точка $lr({c_n})$ принадлежала кругу $abs(z)<R$. В самом
деле, пусть

$ L_n lr((f))=0 quad (n=0,1,2,dots). $

Так как $L_0 lr((f))=frac(1, 2 pi i) integral frac(
  f(zeta) dif zeta,
  zeta-c_1
)=f(c_1)$, то из $L_0 lr((f))=0$ следует, что $frac(f(z), P_1 lr((z)))$ —
аналитическая функция в круге $abs(z)<R$. Пусть уже
#source(608)
доказано, что $frac(f(z), P_n lr((z)))=phi_n lr((z))$ — аналитическая функция в
круге $abs(z)<R$; тогда из

$
  L_n lr((f))=frac(1, 2 pi i) integral
  frac(f(zeta) dif zeta, P_(n+1) lr((zeta)))
  =frac(1, 2 pi i) integral
  frac(f(zeta) dif zeta, P_n lr((zeta)) (zeta-c_(n+1)))=0
$<eq:basis-newton-divisibility>

следует, что $phi_n lr((c_(n+1)))=0$, т. е. что $frac(f(z), P_(n+1) lr((z)))$ —
аналитическая функция в круге $abs(z)<R$. Иными словами, уравнения
$L_n lr((f))=0$ $(n=0,1,2,dots)$ означают, что $c_1,c_2,dots$ — нули функции
$f(z)$ (каждый с кратностью, равной его кратности в последовательности
$lr({c_n})$). Поэтому $f(z) equiv 0$, если последовательность $lr({c_n})$ имеет
хотя бы одну предельную точку внутри круга $abs(z)<R$; если же такая предельная
точка не существует, то всегда можно построить аналитическую функцию
$f(z) equiv.not 0$, удовлетворяющую условиям $L_n lr((f))=0$ $(n=0,1,2,dots)$.

#metadata(none)<thm:basis-newton-broad-criterion>
Итак, система $lr({P_n lr((z))})$ представляет базис в широком смысле слова
тогда и только тогда, когда все точки $lr({c_n})$ принадлежат кругу $abs(z)<R$,
причем, по крайней мере, одна предельная точка последовательности также
принадлежит этому кругу. Однако при выполнении всех этих условий система
$lr({P_n lr((z))})$ может и не быть базисом, т. е. ряды
$sum_(n=0)^oo L_n lr((f)) dot P_n lr((z))$ могут и не быть сходящимися. Так,
например, если #metadata(none)<eq:basis-newton-shifted-taylor-example>
$c_n=alpha$ $(n=1,2,dots)$, $0<alpha<R$, то
$L_n lr((f))=frac(f^((n)) lr((alpha)), n !)$ и для $f(z)=frac(1, R-z)$ получаем
ряд $sum_(n=0)^oo frac((z-alpha)^n, (R-alpha)^(n+1))$, не только не сходящийся
вне круга $abs(z-alpha)<abs(R-alpha)$, но и не обладающий вне этого круга ни
одной сходящейся подпоследовательностью частных сумм. Базис мы получаем при
$c_n=0$ $(n=1,2,dots)$, когда $P_n lr((z))=z^n$ и интерполяционный ряд

$
  sum_(n=0)^oo frac(1, 2 pi i) integral
  frac(f(zeta) dif zeta, P_(n+1) lr((zeta))) dot P_n lr((z)).
$<eq:basis-newton-interpolation-series>

Допустим, что интерполяционные точки $lr({c_n})$ удовлетворяют условию
$abs(c_n)<=r<R$, т. е. все точки вместе с предельными точками этой
последовательности лежат внутри круга $abs(z)<R$. По предыдущему
$lr({P_n lr((z))})$ представляет тогда базис в широком смысле для $E_R$. Чтобы
прийти к условиям, при которых $lr({P_n lr((z))})$ есть базис $E_R$, остается
потребовать сходимости интерполяционного ряда
$sum_(n=0)^oo L_n lr((f)) dot P_n lr((z))$ для любой функции $f(z) in E_R$. Из
общих
#source(609)
теорем теории интерполяции следует#appendix-note()[
  @bib:Walsh1935[#bib-authors("Walsh1935", surnames: true),
    #bib-title("Walsh1935", short: true)], §§ 7.2; 7.3.
]<note:appendix-author-24>, что при $R<oo$ это будет тогда и только тогда, когда
#defined-term[#metadata(
    none,
  )<eq:basis-newton-root-criterion>$lim_(n->oo) root(n, P_n lr((z)))=z$]
равномерно на всяком ограниченном замкнутом множестве, внешнем к окружности
$abs(z)=r$, причем, поскольку речь идет о достаточных условиях, можно
ограничиться требованием

$ lim_(n->oo) root(n, abs(P_n lr((z))))=abs(z) quad "при" abs(z)>r $

(без гипотезы о равномерности). В частности, достаточно предполагать, что
$c_n->0$ при $n->oo$ или что точки $lr({c_n})$ равномерно распределены на
окружности $abs(z)=r<R$, т. е. так, что число точек $c_1,c_2,dots,c_n$,
попадающих на какую-либо дугу $0<=alpha<=theta<=beta<=2 pi$ этой окружности,
асимптотически равно
$frac(beta-alpha, 2 pi)n$#appendix-note-repeat[@note:appendix-author-24]. Мы
считаем вероятным, что система $lr({P_n lr((z))})$ не может быть базисом в
$E_R$, если условие $abs(c_n)<=r<R$ не выполнено (хотя бы условие
$lim_(n->oo) root(n, P_n lr((z)))=z$ и выполнялось).

Пусть, в частности, $R=1$, $c_n=0$ при $n!=k^2$ и $c_(k^2)=rho_k=frac(k+1, k+2)$
$(k=0,1,2,dots)$. Тогда #metadata(none)<eq:basis-newton-sparse-polynomials>
$P_n lr((z))=z^(n-[sqrt(n)]) product_(k=1)^[sqrt(n)] (z-rho_k)$
$(n>0)$
и, следовательно,

$
  root(n, abs(P_n lr((z))))=abs(z)^(1-frac([sqrt(n)], n))
  lr(
    {lr((product_(k=1)^[sqrt(n)] abs(z-rho_k)))^(frac(
        1,
        [sqrt(n)]
      ))}
  )^frac([sqrt(n)], n)->abs(z)
$

при $n->oo$ и $z!=0,1,rho_k$ $(k=0,1,2,dots)$, причем сходимость равномерна на
каждом ограниченном замкнутом множестве, не содержащем указанных точек.
Рассмотрим разложение $frac(1, P_(n+1) lr((z)))$ на простейшие дроби:

$
  frac(1, P_(n+1) lr((z)))
  =frac(p_(n-[sqrt(n+1)]) lr((z)), z^(n+1-[sqrt(n+1)]))
  +sum_(k=1)^[sqrt(n+1)]
  frac(B_k, rho_k^(n+1-[sqrt(n+1)]) (z-rho_k)),
$<eq:basis-newton-sparse-partial-fractions>

где $B_k=product_(j=1, j!=k)^[sqrt(n+1)] (rho_k-rho_j)^(-1)$, и, следовательно,
$abs(B_k)<C_1 n^sqrt(n)$. Полагая
#source(610)
$abs(z)=frac(1, 3)$, будем иметь

$
  M_0=max_(abs(z)=frac(1, 3)) abs(p_(n-[sqrt(n+1)]) lr((z)))
  <=frac(1, product_(j=1)^[sqrt(n+1)] lr((rho_j-frac(1, 3))))
  \ +sum_(k=1)^[sqrt(n+1)]
  frac(
    B_k lr((frac(1, 3)))^(n+1-[sqrt(n+1)]),
    rho_k^(n+1-[sqrt(n+1)]) lr((rho_k-frac(1, 3)))
  )
  <4^([sqrt(n+1)]+1)+C_2 n^sqrt(n)<C_3 n^sqrt(n).
$

Поэтому для коэффициентов $a_j^((n-[sqrt(n+1)]))$ полинома
$p_(n-[sqrt(n+1)]) lr((z))$ получаем оценки:

$
  abs(a_j^((n-[sqrt(n+1)])))
  <=frac(M_0, lr((frac(1, 3)))^j)<C_4 dot 4^(n-sqrt(n)).
$

Следовательно,

$
  abs(L_n lr((f)))
  =abs(
    frac(1, 2 pi i) integral_(rho<abs(z)=r<1)
    frac(f(z) dif z, P_(n+1) lr((z)))
  )
  \ =abs(
    sum_(j=0)^(n-[sqrt(n+1)]) a_j^((n-[sqrt(n+1)]))
    frac(f^((n-[sqrt(n+1)]-j)) lr((0)), (n-[sqrt(n+1)]-j) !)
    +sum_(k=1)^[sqrt(n+1)]
    frac(B_k f(rho_k), rho_k^(n+1-[sqrt(n+1)]))
  )
  \ >=abs(
    sum_(k=1)^[sqrt(n+1)]
    frac(B_k f(rho_k), rho_k^(n+1-[sqrt(n+1)]))
  )
  -C_4 dot 4^(n-sqrt(n)) sum_(j=0)^(n-[sqrt(n+1)])
  abs(frac(f^((n-[sqrt(n+1)]-j)) lr((0)), (n-[sqrt(n+1)]-j) !))
  \ >=abs(
    sum_(k=1)^[sqrt(n+1)]
    frac(B_k f(rho_k), rho_k^(n+1-[sqrt(n+1)]))
  )
  -C_4 dot 4^(n-sqrt(n)) dot M_f
  frac(4^(n+1-[sqrt(n+1)])-1, 3)
  \ >=abs(
    sum_(k=1)^[sqrt(n+1)]
    frac(B_k f(rho_k), rho_k^(n+1-[sqrt(n+1)]))
  )
  -C_5 M_f dot 16^(n+1-sqrt(n+1)),
$<eq:basis-newton-sparse-error-bound>

#source(611)
где $M_f=max_(abs(z)=frac(1, 4)) abs(f(z))$. Определим теперь последовательно
числа $gamma_0=1,gamma_1,gamma_2,dots$ так, чтобы

$
  sum_(k=1)^m frac(B_k gamma_k, rho_k^(m^2-m))=m^(m^2)
  quad (m=1,2,3,dots).
$<eq:basis-newton-sparse-value-prescription>

Можно построить функцию $f(z)$, однозначную и аналитическую в единичном круге,
удовлетворяющую условиям $f(rho_k)=gamma_k$ $(k=0,1,2,dots)$. (Достаточно
построить сначала функцию $phi(z)$ с простыми нулями в точках $rho_k$, а потом
по ее главным частям $frac(gamma_k, phi' lr((rho_k)) (z-rho_k))$ — мероморфную в
единичном круге функцию $psi(z)$ и, наконец, положить

$ f(z)=phi(z) dot psi(z).) $

Тогда

$ abs(L_(m^2-1) lr((f)))>m^(m^2)-C_5 M_f 16^(m^2-m), $

откуда, наконец,

$ root(m^2-1, abs(L_(m^2-1) lr((f))))->oo quad "при" m->oo. $
<eq:basis-newton-sparse-growth>

Но это означает, что ряд $sum_(n=0)^oo L_n lr((f)) dot P_n lr((z))$ не может
сходиться в точках, отличных от 0, $rho_k$ и, быть может, 1. Итак,
$lr({P_n lr((z))})$, будучи базисом в широком смысле, не является базисом, хотя
здесь условие $lim_(n->oo) root(n, abs(P_n lr((z))))=abs(z)$ (и даже
$lim_(n->oo) root(n, P_n lr((z)))=z$) выполняется равномерно на каждом
ограниченном замкнутом множестве, не содержащем точек 0, $rho_k$, 1.
