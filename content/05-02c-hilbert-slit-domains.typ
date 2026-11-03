#import "main-defs.typ": eq, idx, point, source, variant-eq
#import "statements.typ": named-statement, numbered-lemma, proof
#import "bibliography-style.typ": bib-description

#source(62, printed: 58)
#point() <pt:hilbert-slit-domain-theorem> Здесь мы докажем теорему Гильберта о
возможности конформного отображения любой многосвязной области на каноническую
область, получаемую из плоскости путем исключения прямолинейных отрезков,
параллельных действительной оси и, быть может, отдельных точек#footnote[
  Для изучения теории конформных отображений многосвязных областей отсылаем
  читателя к статье: #bib-description("Keldysh1939") и монографии:
  #bib-description("Goluzin1966") (гл.~V и VI).
].

#numbered-lemma[
  Пусть $G$ — произвольная область, содержащая окрестность $U_R$: $abs(z)>R$
  бесконечно удаленной точки. Рассмотрим семейство $Sigma$ всех функций
  аналитических и однолистных в $G without infinity$ и имеющих в $U_R$
  разложение вида:
  #eq[$ f(z)=z+a_1/z+a_2/z^2+dots $]
  <eq:normalized-exterior-expansion>
  Тогда: а) семейство $\{f(z)-z\}$, $f(z) in Sigma$, компактно в области $G$ и
  б) множество коэффициентов $\{a_1\}$ ограничено.
] <lem:normalized-exterior-family>

#proof[
  Если $f(z) in Sigma$, то
  $
    f^ast lr((zeta))=1/R f(R zeta)
    =zeta+a_1/(R^2 zeta)+a_2/(R^3 zeta^2)+dots
  $
  #source(63, printed: 59)
  однолистна вне единичного круга. Применяя к ней
  @thm:exterior-area-theorem[теорему площадей]
  (п.~@pt:area-and-distortion-theorems), найдем #eq[$
    sum_(n=1)^infinity (n abs(a_n)^2)/R^(2n+2)<=1
    quad "или" quad sum_(n=1)^infinity (n abs(a_n)^2)/R^(2n)<=R^2.
  $] <eq:normalized-exterior-area-bound>
  Поэтому #eq[$ abs(a_1)<=R^2. $] <eq:normalized-exterior-first-coefficient>
  Далее, на окружности $abs(z)=R'>R$: #variant-eq(
    [@eq:normalized-exterior-first-coefficient],
    primes: 1,
  )[$
    abs(f(z)-z)<=sum_(n=1)^infinity abs(a_n)/R'^n
    <=sqrt(
      sum_(n=1)^infinity (n abs(a_n)^2)/R^(2n)
      dot sum_(n=1)^infinity R^(2n)/(n R'^(2n))
    )<
    \ <R dot sqrt(sum_(n=1)^infinity R^(2n)/R'^(2n))
    =R^2/sqrt(R'^2-R^2)=R''
  $] <eq:normalized-exterior-tail-bound>
  (мы воспользовались известным неравенством Буняковского—Шварца и
  неравенством~@eq:normalized-exterior-area-bound). Отсюда
  #eq[$ abs(f(z))<R'+R''=R''', quad abs(z)=R'. $]
  <eq:normalized-exterior-circle-bound>

  Так как $w=f(z) in Sigma$ однолистна в $U_R$ и точку $z=infinity$ она
  преобразует в $w=infinity$, то окружность $abs(z)=R'$ переходит в замкнутую
  жорданову кривую $Gamma_(R')$, внешность которой целиком содержится в
  $f(U_R)$. Поэтому, в силу~@eq:normalized-exterior-circle-bound, окружность
  $abs(w)=R'''$ принадлежит $f(U_R)$ и значения, принимаемые $f(z)$ в
  пересечении круга $V_(R')$: $abs(z)<R'$ с областью $G$, не могут принадлежать
  области $abs(w)>R'''$. Иными словами, семейство $\{f(z)\}$ (а, следовательно,
  и $\{f(z)-z\}$) равномерно ограничено в каждой области $V_(R') inter G$.
  Из~@eq:normalized-exterior-tail-bound следует также, что семейство
  $\{f(z)-z\}$ равномерно ограничено и внутри каждой области $U_(R')$, $R'>R$.
  Поэтому по @thm:montel-compactness[теореме Монтеля] семейство $\{f(z)-z\}$
  компактно в области $G$. Лемма доказана.
]

Из доказанного следует, что из любой последовательности
$\{f_n lr((z))\} subset Sigma$ можно извлечь подпоследовательность
$\{f_(n_k) lr((z))\}$, такую, что $\{f_(n_k) lr((z))-z\}$ равномерно сходится
внутри $U_R$ и $\{f_(n_k) lr((z))\}$ равномерно сходится на каждом ограниченном
замкнутом множестве точек области $G$. По теореме Гурвица предельная функция
$ phi(z)=lim_(n_k -> infinity) f_(n_k) lr((z)) $
однолистна в области $G$. Кроме того, в $U_R$ она имеет разложение вида:
$ phi(z)=z+alpha_1/z+alpha_2/z^2+dots $
Следовательно, $phi(z) in Sigma$.

#source(64, printed: 60)
#numbered-lemma[
  Если функция $f(z)$ однолистна во внешности отрезка $[-lambda,lambda]$
  ($lambda>0$) и в окрестности $z=infinity$ имеет разложение вида:
  $ f(z)=z+b_0+b_1/z+b_2/z^2+dots, $
  то $op("Re") b_1<=0$; равенство здесь достигается только в случае, когда
  $f(z)=z+b_0$.
] <lem:slit-map-first-coefficient>

#proof[
  Не ограничивая общности, можно считать, что $lambda=2$ (к этому случаю мы
  придем, заменяя $z$ через $lambda/2 z^ast$ и $f(z)$ через
  $2/lambda f(lambda/2 z^ast)=f^ast lr((z^ast))$).

  Положим $z=zeta+1/zeta$; тогда функция
  $ psi(zeta)=f(zeta+1/zeta)=zeta+b_0+(1+b_1)/zeta+c_2/zeta^2+dots $
  будет аналитической и однолистной вне единичного круга. Применяя к ней
  @thm:exterior-area-theorem[теорему площадей], получим:
  #eq[$ abs(1+b_1)^2+sum_2^infinity n abs(c_n)^2<=1. $]
  <eq:slit-map-area-bound>
  Отсюда
  #eq[$ abs(1+b_1)^2<=1, quad abs(1+b_1)<=1, $]
  <eq:slit-map-coefficient-disk>
  $ abs(op("Re") (1+b_1))<=1, quad op("Re") b_1<=0. $

  Если $op("Re") b_1=0$, то $b_1=beta i$, $abs(1+b_1)=sqrt(1+beta^2)$ и, в
  силу~@eq:slit-map-coefficient-disk, $beta=0$, т.~е. $b_1=0$. Поэтому
  из~@eq:slit-map-area-bound следует:
  $ c_2=c_3=dots=0, $
  откуда
  $ f(zeta+1/zeta)=zeta+1/zeta+b_0 quad "и" quad f(z)=z+b_0. $
]

#named-statement("Теорема Гильберта")[
  Для каждой области $G$, содержащей точку $z=infinity$, существует конформное
  отображение $w=phi(z)$ на каноническую область $D$, все граничные континуумы
  которой, не вырождающиеся в точку, являются прямолинейными отрезками,
  параллельными действительной оси. При этом в окрестности $z=infinity$ функция
  $phi(z)$ имеет разложение вида:
  $ phi(z)=z+alpha_1/z+alpha_2/z^2+dots. $
] <thm:hilbert-slit-domain>
#idx("Гильберта теорема", target: <thm:hilbert-slit-domain>)

#proof[
  Рассмотрим семейство $Sigma$ всех функций $f(z)$, однолистных в области $G$ и
  имеющих в окрестности $U_R$:
  #source(65, printed: 61)
  $abs(z)>R$ точки $z=infinity$ разложения вида:
  $ f(z)=z+a_1/z+a_2/z^2+dots. $
  В силу леммы~@lem:normalized-exterior-family семейство $\{f(z)\}$ компактно;
  кроме того, множество $\{a_1\}$ ограничено; положим
  $ sup_(f in Sigma) op("Re") a_1=alpha. $

  Рассуждая совершенно так же, как и при доказательстве теоремы Римана
  (п.~@pt:riemann-mapping-theorem), найдем последовательность функций
  $\{f_n lr((z))\} subset Sigma$, которая будет сходиться к функции
  $phi(z) in Sigma$ равномерно на каждом ограниченном замкнутом множестве точек
  области $G$, причем ее разложение в окрестности точки $z=infinity$ будет иметь
  вид:
  #eq[$ w=phi(z)=z+alpha_1/z+alpha_2/z^2+dots, $]
  <eq:hilbert-extremal-expansion>
  где #eq[$ op("Re") alpha_1=alpha. $] <eq:hilbert-extremal-coefficient>

  Покажем, что область $D=phi(G)$ расширенной плоскости $w$ удовлетворяет
  условиям теоремы. Допустим противное, и пусть один из невырожденных граничных
  континуумов $delta$ области $D$ отличен от прямолинейного отрезка,
  параллельного действительной оси. Рассмотрим односвязную область $Delta$,
  являющуюся компонентой дополнения $delta$ относительно расширенной плоскости и
  содержащую $D$. Посредством $w_1=w^(-1)$ преобразуем сначала $Delta$ в область
  $Delta_1$, причем $w=infinity$ перейдет в $w_1=0$, затем, по теореме Римана,
  преобразуем $Delta_1$ в единичный круг $abs(t)<1$ посредством
  $w_1=beta_1 t+beta_2 t^2+dots$ ($beta_1>0$) и, наконец, посредством
  $zeta=beta_1^(-1) lr((t+t^(-1)))$ или
  $t=2beta_1^(-1) lr([zeta+sqrt(zeta^2-4beta_1^(-2))])^(-1)$
  отобразим единичный круг на внешность отрезка $[-2beta_1^(-1),2beta_1^(-1)]$
  действительной оси. В результате получим преобразование $Delta$ на внешность
  последнего отрезка, причем $w=infinity$ переходит в $zeta=infinity$.
  Преобразование это имеет вид: #eq[$
    w=w_1^(-1)=lr((beta_1 t+beta_2 t^2+dots))^(-1)
    =1/(beta_1 t)+c_0+c_1 t+dots
    \ dots=zeta+b_0+b_1 zeta^(-1)+b_2 zeta^(-2)+dots=psi(zeta),
  $] <eq:hilbert-boundary-inverse-map>
  где, в силу леммы~@lem:slit-map-first-coefficient: #eq[$
    op("Re") b_1<0.
  $] <eq:hilbert-strict-coefficient>

  Действительно, допуская, что $op("Re") b_1=0$, мы, в силу этой леммы, имели
  бы: $w=zeta+b_0$, т.~е. континуум $delta$, вопреки предположению, являлся бы
  прямолинейным отрезком, параллельным
  #source(66, printed: 62)
  действительной оси. Но из~@eq:hilbert-boundary-inverse-map получаем:
  $ zeta=psi^(-1) lr((w))=w-b_0-b_1/w+dots, $
  поэтому, в силу~@eq:hilbert-extremal-expansion: #eq[$
    zeta=F(z)=psi^(-1) lr([phi(z)])+b_0
    =z+(alpha_1-b_1)/z+dots
  $] <eq:hilbert-improved-map>

  Очевидно, что функция $F(z) in Sigma$. Но для нее, в силу
  @eq:hilbert-extremal-coefficient и~@eq:hilbert-strict-coefficient:
  $ op("Re") (alpha_1-b_1)=alpha-op("Re") b_1>alpha, $
  что противоречит определению числа $alpha$ как верхней грани. Из этого
  противоречия и следует справедливость теоремы Гильберта.
]
