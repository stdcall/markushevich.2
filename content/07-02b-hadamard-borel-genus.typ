#import "main-defs.typ": defined-term, eq, idx, page-ref, point, source
#import "statements.typ": named-statement, proof

#point() <pt:hadamard-factorization>
#source(286)
В этом пункте мы займемся дальнейшим исследованием функций конечного порядка.
Основной целью будет доказательство следующего предложения:

#named-statement("Теорема Адамара", [
  Если формулы @eq:entire-canonical-factorization или
  @eq:entire-genus-zero-factorization изображают целую функцию конечного порядка
  $rho$, то входящая в них функция $g(z)$ является многочленом степени не выше,
  чем $lr([rho])$.
]) <thm:hadamard-factorization>
#idx("Адамара теорема", target: <thm:hadamard-factorization>)

#proof[
  Положим $p_k lr((z))=z/alpha_k+dots.c+
  z^kappa.alt/(kappa.alt alpha_k^kappa.alt)$, если $kappa.alt>=1$, и
  $p_k lr((z))=0$, если $kappa.alt=0$, и для произвольного $R>1$ перепишем
  формулы @eq:entire-canonical-factorization или
  @eq:entire-genus-zero-factorization в следующем виде:

  $
    f(z)=z^lambda product_1^(nu(R)) lr((1-z/alpha_k))
    lr(
      [e^(g(z)+sum_1^(nu(R)) p_k lr((z)))
        product_(nu(R)+1)^infinity lr((1-z/alpha_k))e^(p_k lr((z)))]
    ),
  $

  где $nu(R)$ обозначает наибольший из номеров тех чисел $alpha_k$, модули
  которых не превосходят $R$, так что $abs(alpha_k)<=R$, если $k<=nu(R)$ и
  $abs(alpha_(nu(R)+1))>R$. Обозначим для краткости выражение, заключенное в
  квадратных скобках, через $g_R lr((z))$. Тогда для $abs(z)=2R$ будем иметь:

  $
    M(2R)>=abs(f(z))>=(2R)^lambda product_1^(nu(R)) lr((2R/R-1))
    abs(g_R lr((z)))>=abs(g_R lr((z))),
  $

  откуда

  $ max_(abs(z)=2R) abs(g_R lr((z)))<=M(2R). $

  Так как $g_R lr((z))$ является аналитической (целой) функцией, то в силу
  принципа максимума модуля в круге $abs(z)<R$ будем иметь:

  #eq[$ abs(g_R lr((z)))<=M(2R). $] <eq:hadamard-tail-modulus-bound>

  Функцию $g_R lr((z))$ в круге $abs(z)<R$ можно представить в виде

  $ g_R lr((z))=e^(h_R lr((z))), $

  где

  $
    h_R lr((z))=g(z)+sum_1^(nu(R)) p_k lr((z))+
    sum_(nu(R)+1)^infinity lr([ln lr((1-z/alpha_k))+p_k lr((z))])
  $

  — функция, аналитическая в этом круге.

  #source(287)
  Заметим, что ряд
  $sum_(nu(R)+1)^infinity lr([ln lr((1-z/alpha_k))+p_k lr((z))])$
  равномерно сходится в круге $abs(z)<R$, так как модули его членов при
  достаточно больших $n>N(R)$ не превосходят членов сходящегося ряда
  $sum_1^infinity (2R^(kappa.alt+1))/abs(alpha_k)^(kappa.alt+1)$
  (см. стр. #page-ref[@eq:canonical-product-log-tail-bound]).

  Из неравенства @eq:hadamard-tail-modulus-bound вытекает, что

  $ op("Re") lr([h_R lr((z))])<ln M(2R) quad "при" quad abs(z)<R, $

  и, следовательно, в силу леммы @lem:real-part-coefficient-bound п.
  @pt:picard-finite-order тейлоровские коэффициенты функции $h_R lr((z))$
  удовлетворяют неравенствам

  $
    abs(c_n)=abs((h_R^(lr((n))) lr((0)))/(n!))<=
    2(ln M(2R)-alpha_0)/R^n quad (n=1,2,dots.c),
  $

  где

  $ alpha_0=op("Re") c_0=op("Re") lr([h_R lr((0))]). $

  Но числа $c_n$ можно получить, складывая коэффициенты при $z^n$ в тейлоровских
  разложениях отдельных слагаемых, составляющих $h_R lr((z))$ (см. т. I, п.
  @pt:power-series-expansion-methods гл. @ch:integrals-power-series[третьей]).
  Беря $n>rho>=tau>=kappa.alt$ и замечая, что $p_k lr((z))$ — многочлены степени
  $kappa.alt$, получаем:

  $
    c_n=frac(g^(lr((n))) lr((0)), n!)-sum_(k=nu(R)+1)^infinity 1/(n alpha_k^n).
  $

  Следовательно, при $n>rho$ имеем:

  $
    abs(frac(g^(lr((n))) lr((0)), n!))<=abs(c_n)+
    sum_(k=nu(R)+1)^infinity 1/abs(alpha_k)^n \
    <=2(ln M(2R)-alpha_0)/R^n+sum_(nu(R)+1)^infinity 1/abs(alpha_k)^n.
  $

  Устремляя здесь $R$ к $infinity$ (при фиксированном $n$), найдем, что правая
  часть неравенства стремится к нулю. В самом деле, для $rho+epsilon<n$ и
  достаточно больших $R$ имеем:

  $ M(2R)<e^((2R)^(rho+epsilon)), $

  т. е. $ln M(2R)<(2R)^(rho+epsilon)$ и, следовательно,

  $ lim_(R->infinity) (2(ln M(2R)-alpha_0))/R^n=0. $

  Кроме того, ряд $sum_1^infinity 1/alpha_k^n$ сходится (так как $n$ больше чем
  показатель сходимости $tau$) и, следовательно,
  $lim_(R->infinity) sum_(nu(R)+1)^infinity 1/alpha_k^n=0$.

  #source(288)
  Окончательно получаем, что $frac(g^(lr((n))) lr((0)), n!)=0$, если $n>rho$,
  откуда и следует, что $g(z)$ есть многочлен степени не выше $lr([rho])$.
  Теорема Адамара доказана.
]

В качестве приложения этой теоремы выведем вновь разложение $sin z$ в
бесконечное произведение. Мы знаем, что все нули $sin z$ суть простые.
Располагая их в порядке неубывающих модулей, будем иметь:

$ 0,-pi,pi,-2pi,2pi,dots.c,-k pi,k pi,dots.c $

Очевидно, показатель сходимости последовательности этих нулей $tau=1$, причем
ряд $1/pi+1/pi+dots.c+1/(k pi)+1/(k pi)+dots.c$ расходится, тогда как ряд
$1/pi^2+1/pi^2+dots.c+1/(k^2 pi^2)+1/(k^2 pi^2)+dots.c$ сходится. Поэтому число
$kappa.alt$ здесь равно 1 и разложение $sin z$ в бесконечное произведение имеет
вид

$
  sin z=e^(g(z)) z product_1^infinity
  lr(
    {lr([lr((1-z/(k pi)))e^(z/(k pi))])
      lr([lr((1+z/(k pi)))e^(-z/(k pi))])}
  ) \
  =e^(g(z)) z product_1^infinity lr((1-z^2/(k^2 pi^2))).
$

Так как порядок $sin z$ есть 1, то по теореме Адамара $g(z)$ есть многочлен
степени не выше первой:

$ g(z)=A_0+A_1 z. $

Для определения коэффициентов $A_0$ и $A_1$ проще всего заметить, что
$e^(g(z))=(sin z)/(z product_1^infinity lr((1-z^2/(k^2 pi^2))))$ есть четная
функция. Поэтому $e^(A_0+A_1 z) equiv e^(A_0-A_1 z)$, откуда
$e^(2A_1 z) equiv 1$ и, следовательно, $A_1=0$. Далее, переходя к пределу при
$z$, стремящемся к нулю, получим $e^(A_0)=1$ (т. е. $A_0=0$ или вообще
$A_0=2m pi i$, где $m$ — целое число). Итак, $e^(g(z)) equiv 1$ и

$ sin z=z product_1^infinity lr((1-z^2/(k^2 pi^2))). $

Это и есть нужный результат.

#point() <pt:entire-function-genus>
Выше мы установили, что для каждой целой функции $f(z)$ конечного порядка $rho$
показатель сходимости последовательности ее нулей $tau$ не превышает $rho$ и что
если $kappa.alt$ — наибольшее
#source(289)
целое число, для которого ряд $sum_1^infinity 1/abs(alpha_n)^kappa.alt$
расходится, то $f(z)$ можно представить в виде

$ f(z)=e^(p(z)) z^lambda product_1^infinity lr((1-z/alpha_k))e^(p_k lr((z))), $

где $p(z)$ — многочлен степени не выше $lr([rho])$, а $p_k lr((z))$ — многочлены
степени $kappa.alt$, а именно:
$p_k lr((z))=z/alpha_k+dots.c+z^kappa.alt/(kappa.alt alpha_k^kappa.alt)$
<eq:hadamard-correction-polynomial>, если $kappa.alt>=1$, и
$p_k lr((z)) equiv 0$, если $kappa.alt=0$.

Теперь мы докажем предложение, которое является до некоторой степени обратным по
отношению к предыдущему.

#named-statement("Теорема Бореля", [
  Пусть целая функция $f(z)$ имеет разложение

  #eq[$
    f(z)=e^(p(z)) z^mu product_1^infinity lr((1-z/alpha_k))e^(p_k lr((z))),
  $] <eq:borel-canonical-factorization>

  где показатель сходимости последовательности нулей $lr({alpha_k})$ есть
  конечное число $tau$, $p_k lr((z))$ — многочлены, имеющие то же определение,
  что и ранее, и, наконец, $p(z)$ есть многочлен степени $n$. При этих условиях
  $f(z)$ есть функция конечного порядка $rho$, причем $rho$ совпадает с
  наибольшим из чисел $tau$ и $n$:

  $ rho=max(tau, n). $

  Далее, в случае, когда $tau<n$, или же в случае, когда ряд
  $sum_1^infinity 1/abs(alpha_k)^tau$ сходится, $f(z)$ является функцией
  конечного типа.
]) <thm:borel-order-factorization>
#idx("Бореля", "теорема", target: <thm:borel-order-factorization>)

#proof[
  Теорема Бореля позволяет оценивать сверху модуль целой функции
  @eq:borel-canonical-factorization. Чтобы получить нужный результат, оценим
  сначала модуль каждого члена произведения. Полагая $z/alpha_k=zeta$,
  представим $lr((1-z/alpha_k))e^(p_k lr((z)))$ в виде

  $
    phi(zeta)=(1-zeta) exp lr((zeta+zeta^2/2+dots.c+zeta^kappa.alt/kappa.alt)).
  $

  Для $abs(zeta)<=1/2$ имеем:

  $
    abs(phi(zeta))<=
    abs(exp lr([ln(1-zeta)+zeta+dots.c+zeta^kappa.alt/kappa.alt])) \
    =abs(
      exp lr(
        [-zeta^(kappa.alt+1)/(kappa.alt+1)
          -zeta^(kappa.alt+2)/(kappa.alt+2)-dots.c]
      )
    ) \
    <=exp lr([abs(zeta)^(kappa.alt+1)(1+1/2+1/2^2+dots.c)])
    =e^(2abs(zeta)^(kappa.alt+1))<=e^(2abs(zeta)^(lambda')),
  $

  #source(290)
  где $lambda'$ — произвольное число, не большее чем $kappa.alt+1$. Если
  $abs(zeta)>1/2$, то

  $
    abs(phi(zeta))<=
    (1+abs(zeta)) exp lr((abs(zeta)+dots.c+abs(zeta)^kappa.alt)) \
    <=(1+abs(zeta)) exp lr(
      [abs(zeta)^kappa.alt
        (1+1/abs(zeta)+dots.c+1/abs(zeta)^(kappa.alt-1))]
    ) \
    <=(1+abs(zeta)) exp lr(
      [abs(zeta)^kappa.alt
        (1+2+dots.c+2^(kappa.alt-1))]
    ) \
    <exp lr([abs(2zeta)^kappa.alt+ln(1+abs(zeta))])
    <=exp lr([C_0 abs(2zeta)^(lambda'')]),
  $

  где $lambda''$ — положительное число, не меньшее чем $kappa.alt$ и
  $C_0=C_0 lr((lambda''))>1$. Отсюда следует, что при каждом $zeta$ и для любого
  $lambda>0$, такого, что $kappa.alt<=lambda<=kappa.alt+1$, имеем

  #eq[$
    abs((1-zeta)e^(zeta+dots.c+zeta^kappa.alt/kappa.alt))
    <=exp lr([C abs(zeta)^lambda]),
  $]
  <eq:canonical-factor-growth-bound>

  где $C=2^lambda C_0 lr((lambda))$.

  Выберем $lambda$ так, чтобы ряд $sum_1^infinity 1/abs(alpha_k)^lambda$
  сходился. Если ряд $sum_1^infinity 1/abs(alpha_k)^tau$ сходится, то
  $kappa.alt<tau<=kappa.alt+1$, и мы положим $lambda=tau$; если же этот ряд
  расходится, то $kappa.alt<=tau<kappa.alt+1$ и $lambda$ можно положить равным
  $tau+epsilon$, где $0<epsilon<kappa.alt+1-tau$.

  Заменяя в неравенстве @eq:canonical-factor-growth-bound $zeta$ на $z/alpha_k$,
  получим для этого значения $lambda$ и для любых $z$ и $k$ следующее
  неравенство:

  $
    abs(
      lr((1-z/alpha_k))
      exp lr([z/alpha_k+dots.c+z^kappa.alt/(kappa.alt alpha_k^kappa.alt)])
    )
    <=exp lr([C abs(z)^lambda/abs(alpha_k)^lambda]).
  $ <eq:borel-substituted-factor-bound>

  Заметим еще, что если $p(z)=A_0+dots.c+A_n z^n$ и $n>=1$, то для любого
  $epsilon>0$

  $
    abs(z^mu e^(p(z)))<=abs(z)^mu exp lr([abs(A_0)+dots.c+abs(A_n)abs(z)^n])
    <exp lr([(abs(A_n)+epsilon)abs(z)^n])
  $

  при $abs(z)>r(epsilon)$. При $n=0$ множитель $abs(z)^mu$ можно учесть
  увеличением постоянной $C$ в следующей оценке, так как $lambda>0$ и
  $sum_1^infinity 1/abs(alpha_k)^lambda>0$.

  Следовательно,

  #eq[$
    abs(f(z))<exp lr(
      [(abs(A_n)+epsilon)abs(z)^n+
        C sum_1^infinity 1/abs(alpha_k)^lambda abs(z)^lambda]
    )
    \
    quad "при" quad abs(z)>r(epsilon).
  $] <eq:borel-product-growth-bound>

  Отсюда вытекает, что $f(z)$ есть функция конечного порядка, причем

  $ rho<=max(n, lambda). $

  #source(291)
  Но $lambda$ либо равно $tau$, либо может быть взято сколь угодно близким к
  $tau$. Поэтому

  $ rho<=max(n, tau). $

  С другой стороны, для функции конечного порядка должно быть (по теореме
  Адамара)

  $ tau<=rho quad "и" quad n<=lr([rho])<=rho; $

  поэтому

  $ rho=max(n, tau). $

  Заметим, наконец, что в случае, когда $n>tau$, и, следовательно, $rho=n$, мы
  можем взять $tau<lambda<n$ и по неравенству @eq:borel-product-growth-bound
  будем иметь при всех достаточно больших значениях $abs(z)$:

  $ abs(f(z))<exp(C_1 abs(z)^rho), $

  откуда вытекает, что тип функции $f(z)$ конечен.

  Если же $n<=tau$, но ряд $sum_1^infinity 1/abs(alpha_k)^tau$ сходится, то
  можно положить в неравенстве @eq:borel-product-growth-bound $lambda=tau$, и
  снова будем иметь:

  $ abs(f(z))<exp(C_2 abs(z)^rho). $

  Таким образом, тип $f(z)$ будет конечным также и в случае, когда $n<=tau$ и
  ряд $sum_1^infinity 1/abs(alpha_k)^tau$ сходится.
]

Из теорем Адамара и Бореля следует, что _наличие разложения вида_

$
  f(z)=e^(p(z)) z^lambda product_1^infinity lr((1-z/alpha_k))
  exp lr((z/alpha_k+dots.c+z^kappa.alt/(kappa.alt alpha_k^kappa.alt))),
$

_где $p(z)$ — многочлен степени $n$ и $kappa.alt$ — наибольшее целое число, для
которого ряд $sum_1^infinity 1/abs(alpha_k)^kappa.alt$ расходится, вполне
характеризует целые функции конечного порядка._

Очевидно, что если одна и та же функция $f(z)$ допускает еще одно разложение
того же вида

$
  f(z)=e^(q(z)) z^mu product_1^infinity lr((1-z/beta_k))
  exp lr((z/beta_k+dots.c+z^nu/(nu beta_k^nu))),
$

#source(292)
где $nu$ — наибольшее целое число, для которого ряд
$sum_1^infinity 1/abs(beta_k)^nu$ расходится, то числа $beta_k$ должны совпадать
с соответствующими числами $alpha_k$ (при надлежащем изменении порядка нумерации
нулей с одинаковыми модулями), $nu$ должно совпадать с $kappa.alt$ и, наконец,
многочлен $q(z)$ может отличаться от $p(z)$ только на слагаемое вида $2m pi i$
($m$ — целое число).

В некоторых исследованиях по теории целых функций играет роль наибольшее из двух
целых чисел: $n$ и $kappa.alt$. Это число обозначается буквой $p$ и называется
#defined-term[#metadata(none)<def:entire-function-genus>родом целой функции]
#idx("Род целой функции", target: <def:entire-function-genus>)
#idx("Целая функция", "род", target: <def:entire-function-genus>)

$ p=max(n, kappa.alt). $

Из того, что $rho=max(n, tau)$ и $tau>=kappa.alt$, следует, что $rho>=p$. Но
$tau<=kappa.alt+1$ и, следовательно, $rho<=max(n, kappa.alt)+1=p+1$. Таким
образом,

$ p<=rho<=p+1 $

и, следовательно, выполняется одно из двух соотношений:

$ p=lr([rho]) quad "или" quad p=lr([rho])-1. $

Читатель легко докажет, что последнее соотношение имеет место тогда и только
тогда, когда $n<tau$, $tau$ есть целое число и ряд
$sum_1^infinity 1/abs(alpha_k)^tau$ сходится.

В виде примера укажем две функции:

$
  sin z=z product_1^infinity lr((1-z^2/(k^2 pi^2))) quad "и" quad
  f(z)=product_1^infinity lr({1-z/(k lr([ln(k+1)])^2)}).
$

Для первой из них $n=0$, $tau=kappa.alt=1$ и, следовательно,

$ rho=max(n, tau)=1 quad "и" quad p=max(n, kappa.alt)=1=rho. $

Для второй $n=0$, $tau=1$, $kappa.alt=0$ и, следовательно, $rho=1$ и $p=0$.

Итак, функции могут иметь один и тот же порядок ($rho=1$) и разный род (здесь
$p=1$ и $p=0$).

Заметим, что функции нулевого рода вполне характеризуются наличием разложения
вида

$ f(z)=C z^lambda product_1^infinity lr((1-z/alpha_k)), $

где ряд $sum_1^infinity 1/abs(alpha_k)$ <eq:genus-zero-zero-condition> сходится.

#source(293)
Из теорем Адамара и Бореля вытекает важная закономерность, относящаяся к
$A$-точкам целой функции.

Пусть $f(z)$ — функция конечного порядка $rho$, причем $rho$ не есть целое
число. Тогда $f(z)-A$ для любого комплексного $A$ также является функцией
порядка $rho$. Следовательно, справедливы разложения вида

$
  f(z)=e^(g(z)) z^lambda product_1^infinity lr((1-z/alpha_k))
  exp lr((z/alpha_k+dots.c+z^kappa.alt/(kappa.alt alpha_k^kappa.alt))),
$

$
  f(z)-A=e^(gamma(z)) z^mu product_1^infinity lr((1-z/beta_k))
  exp lr((z/beta_k+dots.c+z^nu/(nu beta_k^nu))),
$

где

$ underbrace(0\,dots.c\,0, lambda),alpha_1,alpha_2,dots.c $

— нули функции $f(z)$, а

$ underbrace(0\,dots.c\,0, mu),beta_1,beta_2,dots.c $

— нули функции $f(z)-A$.

Пусть $n$ и $m$ — степени многочленов $g(z)$ и $gamma(z)$, а $tau$ и $tau_A$ —
показатели сходимости последовательностей $lr({alpha_k})$ и $lr({beta_k})$. Так
как порядки функций $f(z)$ и $f(z)-A$ одинаковы, то по теореме Бореля мы должны
иметь:

$ rho=max(n, tau)=max(m, tau_A). $

Но в нашем случае $rho$ не есть целое число, поэтому $rho!=n$ и $rho!=m$ и,
следовательно,

$ rho=tau=tau_A. $

Итак, _для целой функции $f(z)$ дробного порядка показатели сходимости
последовательностей $A$-точек этой функции не зависят от $A$ и совпадают с
порядком функции $rho$._

Это предложение существенно дополняет то, что дает малая теорема Пикара (см. п.
@pt:picard-finite-order настоящей главы). В самом деле, из последней следует
только, что уравнение

$ f(z)-A=0 $

#defined-term[#metadata(none)<def:picard-convergence-explanation>имеет]
бесконечное множество корней при любом $A$. Теперь мы можем утверждать, что все
эти показатели имеют одно и то же значение, совпадающее с $rho$.

#source(294)
Рассмотрим в качестве примера $A$-точки функции $(sin sqrt(z))/sqrt(z)$, порядок
которой равен $1/2$. В силу доказанного можно утверждать, что для любого $A$
показатель сходимости последовательности ее $A$-точек также равен $1/2$. Пусть,
в частности, $A=0$. Тогда $A$-точками будут корни уравнения
$(sin sqrt(z))/sqrt(z)=0$, т. е. члены последовательности
$pi^2,(2pi)^2,(3pi)^2,dots.c$ Очевидно, показатель сходимости есть $1/2$.

Для функций целого порядка возможно исключительное значение $A=A_0$, для
которого показатель сходимости последовательности $A$-точек меньше чем $rho$.
Таким исключительным значением (называемым #defined-term[#metadata(
    none,
  )<def:borel-exceptional-value>борелевским]) является, например, значение
$A_0$, принимаемое функцией лишь в конечном числе точек
(#defined-term[#metadata(none)<def:picard-exceptional-value>пикаровское
  исключительное значение]), так как для соответствующих $A_0$-точек следует
считать, что $tau_(A_0)=0$. Примером может служить функция $e^z$, не принимающая
значения 0, или функция $p(z)e^(P(z))$ (где $p(z)$ и $P(z)$ — многочлены),
принимающая значение 0 в конечном числе точек, равном степени многочлена $p(z)$.
Но борелевское исключительное значение может и не быть пикаровским, т. е. может
приниматься функцией в бесконечном множестве точек. Примером может служить
функция второго порядка $e^(z^2) sin z$, нули которой совпадают с нулями $sin z$
и, следовательно, обладают показателем сходимости, равным единице. Здесь 0
является борелевским исключительным значением, не будучи пикаровским
исключительным значением. Можно доказать, что двух борелевских исключительных
значений не может существовать, так что и для функции целого порядка всегда
выполняется равенство $tau_A=rho$, за исключением, быть может, одного значения
$A=A_0$, для которого имеет место неравенство $tau_(A_0)<rho$.
