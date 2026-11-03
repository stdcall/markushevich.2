#import "main-defs.typ": defined-term, eq, idx, point, source, variant-eq
#import "statements.typ": named-statement, proof, theorem

#heading(level: 2)[
  Разложение в бесконечное произведение. Связь между ростом целой функции и ее
  нулями
] <sec:weierstrass-products-zeros>

#source(276)
#point() <pt:weierstrass-entire-products>
Целая трансцендентная функция $f(z)$ может не иметь ни одного нуля, либо иметь
их только конечное число, либо обладать бесконечным множеством нулей. В первом
случае она представляется в виде
$ f(z) = e^(g(z)), $
во втором случае — в виде
$
  f(z) = (z-z_1)^(k_1) dots.c (z-z_m)^(k_m) e^(g(z)),
$ <eq:weierstrass-finite-zero-factorization>
где $g(z)$ — также целая функция, $z_1, dots.c, z_m$ — различные между собой
нули $f(z)$ и $k_1, dots.c, k_m$ — кратности этих нулей.

Рассмотрим целую функцию $f(z)$, обладающую бесконечным множеством нулей. Пусть
$z=0$ является $lambda$-кратным нулем функции, причем в случае, когда $f(0)!=0$,
будем считать $lambda=0$. Так как $f(z)$ в каждом круге $abs(z)<R<infinity$
имеет только конечное число нулей, то все их можно перенумеровать в порядке
неубывающих модулей. Мы это и сделаем, повторяя каждый нуль столько раз, какова
его кратность. Получим последовательность чисел #eq[$
  underbrace(0\, dots.c\, 0, lambda), alpha_1, alpha_2, dots.c, alpha_n,
  dots.c,
$] <eq:weierstrass-zero-sequence>
где $abs(alpha_n)<=abs(alpha_(n+1))$ и $lim_(n->infinity) abs(alpha_n)
=infinity$.

Докажем следующую теорему.

#named-statement("Теорема Вейерштрасса", [
  Какова бы ни была сходящаяся к бесконечности последовательность не убывающих
  по модулю комплексных чисел @eq:weierstrass-zero-sequence, всегда существует
  целая функция $f(z)$, нули которой совпадают с числами этой
  последовательности.
]) <thm:weierstrass-prescribed-zeros>
#idx("Вейерштрасса", "теорема", target: <thm:weierstrass-prescribed-zeros>)

#proof[
  Для доказательства построим последовательность целых функций #eq[$
    g_n lr((z)) = z^lambda product_1^n lr((1-z/alpha_k)) e^(P_k lr((z))),
  $] <eq:weierstrass-truncated-products>
  #source(277)
  где $P_k lr((z))$ — некоторые многочлены, и докажем, что эта
  последовательность при соответствующем выборе многочленов $P_k lr((z))$
  равномерно сходится в каждом круге $abs(z)<R$ конечного радиуса к функции
  $f(z)$, удовлетворяющей всем условиям теоремы. Заметим, что самый выбор
  функций $g_n lr((z))$ вполне естествен. Очевидно, что $g_n lr((z))$ имеет
  своими нулями числа
  $ 0, dots.c, 0, alpha_1, dots.c, alpha_n, $
  т. е. первые члены последовательности @eq:weierstrass-zero-sequence. При этом
  каждое из указанных чисел берется столько раз, сколько оно встречается в
  заданной последовательности. Следовательно, $g_n lr((z))$ обладает, вообще
  говоря, кратными нулями с заданными кратностями. Что касается множителей типа
  $e^(P_k lr((z)))$, то они, не прибавляя новых нулей, будут служить лишь для
  того, чтобы обеспечить равномерную сходимость последовательности
  @eq:weierstrass-truncated-products.

  Переходя к построению многочленов $P_k lr((z))$, фиксируем произвольный круг
  $abs(z)<R$, и пусть $N(R)+1$ обозначает номер, начиная с которого, все точки
  $alpha_n$ лежат вне круга радиуса, в два раза большего: #eq[$
    abs(alpha_n)>2R quad "при" n>N(R).
  $] <eq:weierstrass-tail-zero-bound>
  Представим $g_n lr((z))$ в виде
  $
    g_n lr((z)) = g_(N(R)) lr((z)) product_(N(R)+1)^n
    lr((1-z/alpha_k)) e^(P_k lr((z))) \
    = g_(N(R)) lr((z)) exp lr(
      {sum_(N(R)+1)^n
        lr([op("Ln") lr((1-z/alpha_k))+P_k lr((z))])}
    ).
  $
  Если $abs(z)<R$, то в силу @eq:weierstrass-tail-zero-bound
  $abs(z/alpha_k)<1/2$ при $k>N(R)$. Следовательно, $op("Ln") lr((1-z/alpha_k))$
  можно разложить в степенной ряд
  $
    op("Ln") lr((1-z/alpha_k)) = ln lr((1-z/alpha_k))+2m pi i \
    = 2m pi i-z/alpha_k-z^2/(2alpha_k^2)-dots.c-z^k/(k alpha_k^k)-dots.c
  $
  Так как $op("Ln") lr((1-z/alpha_k))$ находится под знаком показательной
  функции, то, не влияя на результат, можно положить здесь $m=0$, т. е. взять
  главные значения логарифмов.

  Многочлен $P_k lr((z))$ мы выберем так, чтобы он отличался только знаком от
  суммы первых $k$ членов степенного ряда для $op("Ln") lr((1-z/alpha_k))$, т.
  е. положим:
  $
    P_k lr((z)) = z/alpha_k+z^2/(2alpha_k^2)+dots.c+z^k/(k alpha_k^k)
    quad (k=1,2,3,dots.c).
  $
  #source(278)
  Тогда будем иметь:
  $
    ln lr((1-z/alpha_k))+P_k lr((z)) =
    -z^(k+1)/((k+1)alpha_k^(k+1))-dots.c,
  $
  откуда
  $
    abs(ln lr((1-z/alpha_k))+P_k lr((z))) \
    <= 1/(k+1) abs(z/alpha_k)^(k+1)+1/(k+2) abs(z/alpha_k)^(k+2)+dots.c \
    < 1/2^(k+1)+1/2^(k+2)+dots.c=1/2^k.
  $
  Итак, при сделанном выборе многочленов $P_k lr((z))$ ряд
  $
    sum_(N(R)+1)^infinity lr([ln lr((1-z/alpha_k))+P_k lr((z))])
  $
  равномерно сходится в круге $abs(z)<R$ и, следовательно, представляет в нем
  аналитическую функцию $phi_R lr((z))$. Поэтому последовательность
  $
    g_n lr((z)) = g_(N(R)) lr((z)) exp lr(
      {sum_(N(R)+1)^n
        lr([ln lr((1-z/alpha_k))+P_k lr((z))])}
    )
  $
  также равномерно сходится внутри круга $abs(z)<R$ (мы пользуемся здесь
  непрерывностью показательной функции) и, следовательно, представляет в нем
  аналитическую функцию $f(z)=g_(N(R)) lr((z)) times exp lr([phi_R lr((z))])$.
  Из того, что радиус круга $R$ в этом рассуждении был произвольным, вытекает,
  что последовательность $lr({g_n lr((z))})$ при сделанном выборе многочленов
  $lr({P_k lr((z))})$ равномерно сходится внутри любого круга с центром в начале
  координат и, следовательно, $f(z)=lim_(n->infinity)
  g_n lr((z))$ является аналитической во всей плоскости, т. е. целой функцией. В
  каждом круге $abs(z)<R$ она имеет вид
  $f(z)=g_(N(R)) lr((z)) dot exp lr([phi_R lr((z))])$, и так как
  $exp lr([phi_R lr((z))])$ не обращается в нуль в этом круге, то $f(z)$ имеет
  нули, общие с $g_(N(R)) lr((z))$.

  #metadata(none)<def:weierstrass-truncated-product-zeros>
  Но нули функции $g_(N(R)) lr((z))$ суть все точки последовательности
  @eq:weierstrass-zero-sequence, которые лежат в круге $abs(z)<=2R$.
  Следовательно, внутри круга $abs(z)<R$ нулями функции $f(z)$ являются все
  точки последовательности @eq:weierstrass-zero-sequence, попадающие в этот
  круг, и только эти точки.

  Из сказанного вытекает, что построенная функция $f(z)$ удовлетворяет всем
  условиям теоремы. Теорема доказана.
]

Функция, полученная при доказательстве теоремы Вейерштрасса, имеет вид предела
произведения
$
  f(z)=lim_(n->infinity) z^lambda product_1^n lr((1-z/alpha_k))
  exp lr((z/alpha_k+dots.c+z^k/(k alpha_k^k))).
$
#source(279)
Последнее выражение записывают обычно, опуская знак предела и употребляя символ
бесконечного произведения $product_1^infinity$:
$
  f(z)=z^lambda product_1^infinity lr((1-z/alpha_k))
  exp lr((z/alpha_k+dots.c+z^k/(k alpha_k^k))).
$

#point() <pt:entire-zero-convergence-exponent>
С помощью теоремы Вейерштрасса легко доказывается следующее предложение:

#theorem[
  Каждая целая функция $f(z)$ с нулями
  $ 0, dots.c, 0, alpha_1, alpha_2, dots.c, alpha_n, dots.c $
  может быть представлена в виде #eq[$
    f(z)=e^(g(z)) z^lambda product_1^infinity lr((1-z/alpha_k))
    exp lr((z/alpha_k+dots.c+z^k/(k alpha_k^k))),
  $] <eq:entire-weierstrass-factorization>
  где $g(z)$ — некоторая целая функция.
] <thm:weierstrass-entire-factorization>

В самом деле, образуем по теореме Вейерштрасса целую функцию
$
  phi(z)=z^lambda product_1^infinity lr((1-z/alpha_k))
  exp lr((z/alpha_k+dots.c+z^k/(k alpha_k^k))),
$
имеющую нулями все нули функции $f(z)$ и только их. Тогда частное $f(z)/phi(z)$
представит целую функцию, не имеющую нулей. По теореме
@thm:entire-omitted-value-exponential п. @pt:picard-finite-order она должна
иметь вид
$ f(z)/phi(z)=e^(g(z)), $
где $g(z)$ — целая функция, откуда и следует формула
@eq:entire-weierstrass-factorization.

Общая формула @eq:entire-weierstrass-factorization значительно упрощается для
целых функций конечного порядка. Чтобы получить нужное упрощение, изучим сначала
соотношение между нулями и ростом целой функции, справедливое для любых целых
трансцендентных функций. Это соотношение вытекает из неравенства Иенсена (п.
@pt:poisson-jensen-formula гл. @ch:harmonic-hydromechanics).

Запишем его в виде:
$
  integral_0^R (n(r) dif r)/r <=
  ln frac(M(R), abs(f_((0))^((lambda)) \/ lambda!) R^lambda)
$
(см. формулу @eq:jensen-integrated-inequality гл. @ch:harmonic-hydromechanics).
Здесь $n(r)$ обозначает количество нулей функции $f(z)$ (исключая точку $z=0$),
лежащих
#source(280)
в замкнутом круге $abs(z)<=r$. Беря произвольное $theta$, $0<theta<1$, получим:
$
  integral_0^R (n(r) dif r)/r >= integral_(theta R)^R (n(r) dif r)/r >=
  n(theta R) integral_(theta R)^R (dif r)/r = ln frac(1, theta) n(theta R).
$ <eq:entire-jensen-truncated-zero-integral>
Поэтому
$
  n(theta R)<1/(ln frac(1, theta)) dot
  ln frac(M(R), abs(f_((0))^((lambda)) \/ lambda!) R^lambda).
$
Перепишем это неравенство в виде
$
  n(theta R)/(ln M(R)) < 1/(ln frac(1, theta))-
  (ln lr([abs(f_((0))^((lambda)) \/ lambda!) R^lambda]))/
  (ln frac(1, theta) ln M(R)),
$
что законно при всех достаточно больших $R$. Заставляя $R$ неограниченно
возрастать и замечая, что
$ lim_(R->infinity) (ln R)/(ln M(R))=0 $
(см. @eq:entire-superpolynomial-growth), получим: #eq[$
  limits(overline(lim))_(R->infinity) n(theta R)/(ln M(R)) <=
  1/(ln frac(1, theta)).
$] <eq:entire-zero-count-growth>

Итак, количество $n(theta R)$ нулей целой трансцендентной функции в замкнутом
круге $abs(z)<=theta R$, где $0<theta<1$, асимптотически (т. е. в пределе) не
превосходит определенной, зависящей только от $theta$, доли $ln M(R)$.

Пусть, в частности, $f(z)$ — функция конечного порядка. Тогда существуют
положительные числа $K$ и $mu$ такие, что
$ ln M(R)<K R^mu $
при всех достаточно больших $R$; поэтому из неравенства
@eq:entire-zero-count-growth заключаем, что
$
  limits(overline(lim))_(R->infinity) n(theta R)/(K R^mu) <=
  1/(ln frac(1, theta)),
$
или, заменяя $theta R$ через $R$:
$
  limits(overline(lim))_(R->infinity) n(R)/R^mu <=
  K/(theta^mu ln frac(1, theta)).
$
#source(281)
Здесь $theta$ — произвольное число из интервала $(0,1)$; воспользуемся этим
произволом так, чтобы правая часть неравенства получила наименьшее значение.
Найдем, что она достигает минимума, равного $K e mu$ при $theta=e^(-1/mu)$,
поэтому #variant-eq([@eq:entire-zero-count-growth], [$
  limits(overline(lim))_(R->infinity) n(R)/R^mu <= K e mu.
$]) <eq:entire-zero-count-finite-order>

Если порядок функции равен $rho$, то мы можем здесь положить $mu=rho+epsilon$ и
$K=1$ для любого $epsilon>0$; получим:
$
  limits(overline(lim))_(R->infinity) n(R)/R^(rho+epsilon) <=
  e(rho+epsilon).
$
Допуская, что $rho>0$ и функция $f(z)$ имеет кроме того конечный тип $sigma$,
положим в соотношении @eq:entire-zero-count-finite-order $mu=rho$ и
$K=sigma+epsilon$; тогда будем иметь:
$
  limits(overline(lim))_(R->infinity) n(R)/R^rho <= (sigma+epsilon)e rho,
  quad "т. е." quad
  limits(overline(lim))_(R->infinity) n(R)/R^rho <= sigma e rho.
$
Пусть функция $f(z)$ имеет бесконечное множество нулей (только этот случай и
представляет интерес; в противном случае найденные неравенства тривиальны).
Положим $abs(alpha_n)=R$, тогда будем иметь: $n<=n(R)$, и следовательно, наши
неравенства могут только усилиться, если заменить в них $n(R)$ через $n$ и
$abs(alpha_n)$ — через $R$. Итак, для функции конечного порядка справедливы
следующие соотношения:
$
  limits(overline(lim))_(n->infinity) n/abs(alpha_n)^mu <= K e mu
$
и, далее, #variant-eq(
  [@eq:entire-zero-count-growth],
  [$
    limits(overline(lim))_(n->infinity) n/abs(alpha_n)^(rho+epsilon) <=
    e(rho+epsilon) quad (rho>=0), \
    limits(overline(lim))_(n->infinity) n/abs(alpha_n)^rho <= sigma e rho
    quad (rho>0, sigma>=0),
  $],
  primes: 2,
) <eq:entire-ordered-zero-bounds>
где $epsilon$ — любое положительное число.

Из первого из соотношений @eq:entire-ordered-zero-bounds имеем:
$ 1/abs(alpha_n)^(rho+epsilon) < (e(rho+2epsilon))/n $
или
$
  1/abs(alpha_n)^(rho+2epsilon) <
  lr([e(rho+2epsilon)])^((rho+2epsilon)/(rho+epsilon))
  1/n^((rho+2epsilon)/(rho+epsilon))
$
при всех достаточно больших $n$.
#source(282)
Следовательно, ряд
#eq[$ sum_1^infinity 1/abs(alpha_n)^lambda $]
<eq:entire-zero-reciprocal-series>
сходится при $lambda>=rho+2epsilon$, т. е. (в силу произвольной малости
$epsilon$) сходится при $lambda>rho$.

Пусть вообще $lr({zeta_n})$ — произвольная, сходящаяся к бесконечности,
последовательность отличных от нуля и не убывающих по модулю комплексных чисел.
Рассмотрим ряд
#eq[$ sum_1^infinity 1/abs(zeta_n)^lambda, $]
<eq:sequence-reciprocal-series>
где $lambda$ — неотрицательное число.

Если этот ряд сходится при некотором $lambda_0>0$, то, очевидно, он будет
сходиться и при всех больших значениях $lambda$ (так как числа $1/abs(zeta_n)$
меньше единицы, начиная с некоторого из них). Рассмотрим нижнюю грань тех
значений $lambda$, для которых ряд сходится. Эта нижняя грань, представляющая
неотрицательное число, называется #defined-term[#metadata(
    none,
  )<def:sequence-convergence-exponent>показателем сходимости последовательности]
$lr({zeta_n})$ и обозначается $tau$:
#idx(
  "Показатель сходимости последовательности",
  target: <def:sequence-convergence-exponent>,
)
$
  tau=inf lambda quad lr((sum_1^infinity 1/abs(zeta_n)^lambda<infinity)).
$ <eq:sequence-convergence-exponent-infimum>

Если ряд @eq:sequence-reciprocal-series расходится при любом $lambda>0$, то
полагают $tau=infinity$ и говорят, что показатель сходимости последовательности
$lr({zeta_n})$ равен бесконечности.

Легко проверить, что для последовательности $lr({e^n})$ показатель сходимости
равен нулю, для последовательности $lr({n^(1/tau)})$ он имеет значение $tau$, а
для последовательности $lr({ln (n+1)})$ показатель сходимости равен
бесконечности.

Покажем, что во всех случаях показатель сходимости может быть вычислен по
формуле #eq[$
  tau=limits(overline(lim))_(n->infinity) (ln n)/(ln abs(zeta_n)).
$] <eq:sequence-convergence-exponent>
Пусть $limits(overline(lim))_(n->infinity) (ln n)/(ln abs(zeta_n))
=alpha!=infinity$; тогда
$ (ln n)/(ln abs(zeta_n))<alpha+epsilon quad "при" n>n(epsilon), $
#source(283)
откуда $1/abs(zeta_n)<n^(-1/(alpha+epsilon))$ и, следовательно, ряд
$sum_1^infinity 1/abs(zeta_n)^lambda$ сходится при $lambda>alpha+epsilon$. В
силу произвольной малости $epsilon$ он сходится при любом $lambda>alpha$,
поэтому $tau<=alpha$.

В частности, из того, что $alpha$ — конечное число, вытекает, что и $tau$ —
конечное число. Предположим теперь, что $tau$ конечно, и выведем отсюда, что
$alpha$ также конечно и не превосходит $tau$. В самом деле, ряд
$sum_1^infinity 1/abs(zeta_n)^(tau+epsilon)$ должен сходиться при любом
$epsilon>0$. Так как его члены не возрастают, то отсюда следует, что
$
  lim_(n->infinity) n/abs(zeta_n)^(tau+epsilon)=0
  #footnote[
    Пусть, в самом деле, ряд $sum_1^infinity gamma_n$, где
    $gamma_n>=gamma_(n+1)>0 (n=1,2,dots.c)$ сходится. Тогда для любого
    $epsilon>0$ должно существовать такое $N(epsilon)$, что при $m>N(epsilon)$ и
    любом натуральном $p$ выполняется неравенство
    $ gamma_(m+1)+dots.c+gamma_(m+p)<epsilon/2. $
    Полагая здесь $p=m$ и замечая, что
    $gamma_(m+1)+dots.c+gamma_(2m)>=m gamma_(2m)$, получаем
    $2m gamma_(2m)<epsilon$ при $m>N(epsilon)$; точно так же для $p=m+1$ найдем:
    $gamma_(m+1)+dots.c+gamma_(2m+1)>=(m+1)gamma_(2m+1)>
    lr((m+1/2)) gamma_(2m+1)$, откуда $(2m+1)gamma_(2m+1)<epsilon$ при
    $m>N(epsilon)$. Следовательно,
    $ lim_(n->infinity) n gamma_n=0. $
  ].
$
Поэтому для всех достаточно больших значений $n$ будем иметь:
$ (ln n)/(ln abs(zeta_n))<=tau+epsilon, $
откуда при $n->infinity$ находим:
$
  alpha=limits(overline(lim))_(n->infinity) (ln n)/(ln abs(zeta_n)) <=
  tau+epsilon.
$
Так как здесь $epsilon$ произвольно мало, то $alpha<=tau$. Сравнивая с
неравенством, найденным выше, получаем:
$
  tau=alpha=limits(overline(lim))_(n->infinity) (ln n)/(ln abs(zeta_n)),
$
что и требовалось доказать.

Мы видели, что величины $tau$ и $alpha$ являются конечными одновременно,
следовательно, они и в бесконечность обращаются
#source(284)
одновременно. Поэтому установленное соотношение справедливо и для бесконечных
значений $tau$ и $alpha$.

Вернемся к нулям целой функции. Мы нашли, что ряд
@eq:entire-zero-reciprocal-series будет сходиться при всех $lambda>rho$. Отсюда
следует, что _показатель сходимости $tau$ последовательности нулей целой функции
порядка $rho$ конечен и не превосходит $rho$_: #eq[$
  tau<=rho.
$] <eq:entire-zero-exponent-order>

Этот результат принадлежит Адамару. Обозначим через $kappa.alt$ наибольшее целое
число, для которого ряд @eq:entire-zero-reciprocal-series расходится. Так как
$tau$ есть показатель сходимости последовательности $lr({alpha_k})$, то
$kappa.alt<=tau$ и, следовательно, $kappa.alt<=lr([tau])<=lr([rho])$. В силу
определения числа $kappa.alt$ ряд @eq:entire-zero-reciprocal-series должен
сходиться при $lambda=kappa.alt+1$:
$ sum_1^infinity 1/abs(alpha_k)^(kappa.alt+1)<infinity $
и расходиться при $lambda=kappa.alt$:
$ sum_1^infinity 1/abs(alpha_k)^kappa.alt=infinity. $

Определим многочлены $p_k lr((z))$, полагая их тождественно равными нулю в
случае, когда $kappa.alt=0$, и равными
$
  p_k lr((z))=z/alpha_k+z^2/(2alpha_k^2)+dots.c+
  z^kappa.alt/(kappa.alt alpha_k^kappa.alt)
$
в случае, когда $kappa.alt>=1$, и покажем, что произведение
$
  z^lambda product_1^infinity lr((1-z/alpha_k))e^(p_k lr((z))) =
  z^lambda product_1^infinity lr([1+v_k lr((z))])
$
представляет целую функцию, нули которой совпадают с нулями функции $f(z)$. С
этой целью возьмем произвольный круг $abs(z)<R$, и пусть $abs(alpha_k)>2R$ при
$k>N(R)$. Тогда имеем $abs(z/alpha_k)<1/2$ и
$
  abs(ln lr([1+v_k lr((z))])) = abs(ln lr((1-z/alpha_k))+p_k lr((z))) \
  = abs(-sum_1^infinity z^n/(n alpha_k^n)+sum_1^kappa.alt z^n/(n alpha_k^n)) \
  =
  abs(
    -z^(kappa.alt+1)/alpha_k^(kappa.alt+1)
    sum_(p=1)^infinity z^(p-1)/((kappa.alt+p)alpha_k^(p-1))
  ) \
  < R^(kappa.alt+1)/abs(alpha_k)^(kappa.alt+1)
  sum_(p=1)^infinity 1/2^(p-1) =
  (2R^(kappa.alt+1))/abs(alpha_k)^(kappa.alt+1).
$ <eq:canonical-product-log-tail-bound>
#source(285)
Но ряд $sum_1^infinity 1/abs(alpha_k)^(kappa.alt+1)$ сходится; поэтому ряд
$sum_(N(R)+1)^infinity abs(ln lr([1+v_k lr((z))]))$ абсолютно и равномерно
сходится в круге $abs(z)<R$. Это означает (см. т. I, п. @pt:infinite-products
гл. третьей), что бесконечное произведение
$product_(N(R)+1)^infinity lr([1+v_k lr((z))])$ абсолютно сходится в указанном
круге и представляет в нем аналитическую, не обращающуюся в нуль функцию
$phi_R lr((z))$. Окончательно получаем, что произведение
$z^lambda product_1^infinity lr((1-z/alpha_k))e^(p_k lr((z)))$ абсолютно
сходится в круге $abs(z)<R$ и представляет в нем аналитическую функцию
$ phi(z)=z^lambda product_1^infinity lr((1-z/alpha_k))e^(p_k lr((z))), $
которая обращается в нуль в тех и только в тех точках этого круга, в которых
обращается в нуль функция $f(z)$ (нули обеих функций имеют соответственно равные
кратности). Из того, что $phi(z)$ имеет указанные свойства в любом круге
$abs(z)<R$, следует, что $phi(z)$ — целая функция, нули которой совпадают с
нулями функции $f(z)$.

Составляя частное $f(z)/phi(z)$ и замечая, что оно представляет целую функцию,
не имеющую нулей, заключаем отсюда, что
$ f(z)/phi(z)=e^(g(z)), $
где $g(z)$ — целая функция, или окончательно: #eq[$
  f(z)=e^(g(z)) z^lambda product_1^infinity lr((1-z/alpha_k))
  e^(z/alpha_k+dots.c+z^kappa.alt/(kappa.alt alpha_k^kappa.alt)).
$] <eq:entire-canonical-factorization>

Такова формула, справедливая для любой целой функции конечного порядка $rho$. Ее
преимущество перед общей формулой @eq:entire-weierstrass-factorization
заключается в том, что степени многочленов, фигурирующих в показателе каждого
множителя, не возрастают бесконечно вместе с $k$, но сохраняют одно и то же
значение $#[#metadata(none)<def:canonical-product-genus>]
kappa.alt<=lr([tau])<=lr([rho])$. В частном случае, когда $kappa.alt=0$ (это
будет наверное так, если $rho<1$, или если $rho>=1$, но $tau<1$ или, наконец,
если $tau=1$ и ряд $sum_1^infinity 1/abs(alpha_k)$ сходится), многочлены
$p_k lr((z))$ можно полагать равными
#source(286)
нулю. Тогда формула @eq:entire-canonical-factorization приобретает особенно
простой вид #eq[$
  f(z)=e^(g(z)) z^lambda product_1^infinity lr((1-z/alpha_k)).
$] <eq:entire-genus-zero-factorization>
