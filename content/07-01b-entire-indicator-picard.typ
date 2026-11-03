#import "main-defs.typ": (
  defined-term, eq, idx, page-ref, point, source, symbolic-eq, variant-eq,
)
#import "statements.typ": numbered-lemma, numbered-theorem, theorem
#import "diagrams/07-01b-indicator-roses.typ": growth-indicators

#point() <pt:entire-growth-indicator>
#source(260)
Для более детального изучения поведения целых функций вводят характеристику их
роста по каждому из лучей, выходящих из начала координат. Пусть $f(z)$ — целая
функция конечного порядка $rho>0$ и конечного типа $sigma$. Тогда для каждого
луча, наклоненного к положительной части действительной оси под углом $theta$,
#source(261)
рассматриваем величину

#eq[$
  h(theta)=limits(overline(lim))_(r->infinity)
  frac(ln abs(f(r e^(i theta))), r^rho).
$] <eq:entire-growth-indicator>

Эта функция является однозначной и периодической с периодом $2pi$. Она
называется #defined-term[#metadata(none)<def:growth-indicator>индикатрисой роста
  функции] $f(z)$.
#idx("Индикатриса", "роста функции", target: <def:growth-indicator>)
В силу соотношения

$ limits(overline(lim))_(r->infinity) frac(ln M(r), r^rho)=sigma<infinity $

имеем:

$ h(theta)<=sigma, $

т. е. $h(theta)$ ограничена сверху.

#theorem[
  Если $theta_1$ и $theta_2$ удовлетворяют условиям

  $ 0<theta_2-theta_1<min lr((pi/rho, 2pi)), $

  и если $a$ и $b$ — конечные числа такие, что $h(theta_1)<=a$ и
  $h(theta_2)<=b$, то во всем интервале $(theta_1,theta_2)$ выполняется
  неравенство

  #eq[$ h(theta)<=A cos(theta rho)+B sin(theta rho), $]
  <eq:indicator-trigonometric-majorant>

  где $A$ и $B$ определяются системой уравнений

  #eq[$
    cases(
      A cos(theta_1 rho)+B sin(theta_1 rho)=a,
      A cos(theta_2 rho)+B sin(theta_2 rho)=b
    ).
  $] <eq:indicator-majorant-endpoints>

  Кроме того, для любого $epsilon>0$ имеем:

  #eq[$
    ln abs(f(r e^(i theta)))
    <(A cos(theta rho)+B sin(theta rho)+epsilon)r^rho
  $] <eq:indicator-uniform-sector-bound>

  при

  $ theta_1<=theta<=theta_2 quad "и" quad r>R(epsilon). $
] <thm:indicator-trigonometric-convexity>

*Доказательство.* Пусть $eta$ — произвольное положительное число. Определим
$alpha=alpha(eta)$ и $beta=beta(eta)$ из уравнений

#variant-eq([@eq:indicator-majorant-endpoints])[$
  cases(
    alpha cos(theta_1 rho)+beta sin(theta_1 rho)=a+eta,
    alpha cos(theta_2 rho)+beta sin(theta_2 rho)=b+eta
  ).
$] <eq:indicator-shifted-endpoints>

Это возможно, так как определитель системы $sin((theta_2-theta_1)rho)!=0$.
Очевидно,

$ lim_(eta->0) alpha(eta)=A quad "и" quad lim_(eta->0) beta(eta)=B. $

Введем вспомогательную функцию

$ F_eta (z)=f(z) exp[-(alpha-i beta)z^rho]. $

#source(262)
Она является однозначной (если положить
$z^rho=(r e^(i theta))^rho=r^rho (cos(theta rho)+i sin(theta rho))$) и
аналитической в угловой области $g:0<r<infinity$, $theta_1<theta<theta_2$, и
удовлетворяет в этой области при $r>R_1 (eta)$ неравенству

#eq[$
  abs(F_eta lr((r e^(i theta))))
  =abs(f(z)) exp[-(alpha cos(theta rho)+beta sin(theta rho))r^rho] \
  <exp[(sigma+1)r^rho-(alpha cos(theta rho)+beta sin(theta rho))r^rho] \
  <exp(K r^rho),
$] <eq:indicator-auxiliary-growth>

где $K=K(eta)$. Кроме того,

$
  abs(F_eta lr((r e^(i theta_1))))
  <exp[(a+eta)r^rho-(alpha cos(theta_1 rho)+beta sin(theta_1 rho))r^rho]=1,
  \
  abs(F_eta lr((r e^(i theta_2))))
  <exp[(b+eta)r^rho-(alpha cos(theta_2 rho)+beta sin(theta_2 rho))r^rho]=1
$

при $r>R_2 (eta)$, т. е. модуль $abs(F_eta lr((z)))$ ограничен на сторонах угла
$g$:

#eq[$
  abs(F_eta lr((r e^(i theta_1))))<C,
  quad abs(F_eta lr((r e^(i theta_2))))<C quad (0<r<infinity),
$] <eq:indicator-auxiliary-side-bounds>

где $C=C(eta)$.

Из @eq:indicator-auxiliary-growth и @eq:indicator-auxiliary-side-bounds следует,
что к $F_eta (z)$ в области $g$, представляющей собой угол, раствор которого
$theta_2-theta_1<pi/rho$, можно приложить теорему Фрагмена—Линделёфа. Получим:

$ abs(F_eta lr((z)))<=C_eta, quad z in overline(g), $

откуда

#eq[$
  ln abs(f(r e^(i theta)))
  <=ln C_eta+(alpha cos(theta rho)+beta sin(theta rho))r^rho,
  \
  r e^(i theta) in overline(g).
$] <eq:indicator-log-majorant>

Фиксируем для заданного $epsilon>0$ столь малое число $eta=eta(epsilon)>0$,
чтобы выполнялись неравенства

$ abs(alpha(eta)-A)<epsilon/3 quad "и" quad abs(beta(eta)-B)<epsilon/3, $

а затем найдем такое $R(epsilon)$, чтобы при $r>R(epsilon)$ выполнялось
неравенство

$ abs(frac(ln C_eta, r^rho))<epsilon/3. $

Тогда при $theta_1<=theta<=theta_2$ и $r>R(epsilon)$ будем иметь на основании
неравенства @eq:indicator-log-majorant:

$ ln abs(f(r e^(i theta)))<(A cos(theta rho)+B sin(theta rho)+epsilon)r^rho, $

т. е. соотношение @eq:indicator-uniform-sector-bound. Из него вытекает далее,
что

$
  h(theta)=limits(overline(lim))_(r->infinity)
  frac(ln abs(f(r e^(i theta))), r^rho)
  <=A cos(theta rho)+B sin(theta rho)+epsilon
$

или вследствие произвольной малости $epsilon$:

$ h(theta)<=A cos(theta rho)+B sin(theta rho) quad (theta_1<=theta<=theta_2). $

#source(263)
Теорема доказана.

Определяя $A$ и $B$ из уравнений @eq:indicator-majorant-endpoints и подставляя
найденные значения в неравенство @eq:indicator-trigonometric-majorant, получаем:

#eq[$
  h(theta)<=a frac(sin[(theta_2-theta)rho], sin[(theta_2-theta_1)rho])
  +b frac(sin[(theta-theta_1)rho], sin[(theta_2-theta_1)rho])
  \
  (theta_1<=theta<=theta_2).
$] <eq:indicator-sine-interpolation>

В частности, на биссектрисе угла $g$

$ theta_2-theta=theta-theta_1=(theta_2-theta_1)/2 $

имеем:

#variant-eq([@eq:indicator-sine-interpolation])[$
  h lr(((theta_1+theta_2)/2))
  <=frac(1, cos((theta_2-theta_1)/2 rho)) (a+b)/2.
$] <eq:indicator-bisector-bound>

Покажем, что _индикатриса $h(theta)$ имеет конечное значение для любого
$theta$_:

#eq[$ h(theta)>-infinity. $] <eq:indicator-finiteness>

Допустим противное, и пусть $h(theta_0)=-infinity$. Фиксируем какое-либо
натуральное $m>rho$ и применим неравенство @eq:indicator-bisector-bound к
биссектрисе угла: $theta_0<theta<theta_0+pi/m$. Получим:

$ h lr((theta_0+pi/(2m)))<=frac(1, cos((pi rho)/(2m))) (a+b)/2, $

где $a$ и $b$ — любые конечные числа, удовлетворяющие условиям

#metadata(none) <eq:indicator-propagation-endpoint>
$ a>=h(theta_0)=-infinity quad "и" quad b>=h lr((theta_0+pi/m)). $

Фиксируя $b$, перейдем в найденном неравенстве к пределу при $a->-infinity$.
Получим: $h lr((theta_0+pi/(2m)))=-infinity$. Повторяя то же рассуждение,
найдем, что вообще

$ h lr((theta_0+k pi/(2m)))=-infinity, quad k=0,1,dots,4m-1. $

В силу определения индикатрисы $h(theta)$ функция $f(z)$ должна быть ограничена
на каждом из лучей: $theta=theta_0+k pi/(2m)$ $(k=0,1,dots,4m-1)$, откуда
вытекает, что она и вообще ограничена, т. е. $f(z) equiv "const"$ (два соседних
луча составляют угол $pi/(2m)<pi/rho$). Мы получили противоречие с тем, что
$f(z)$ — целая функция порядка $rho>0$. Итак, соотношение
@eq:indicator-finiteness доказано. Из него следует, что в основной теореме этого
пункта можно всегда полагать:

$ a=h(theta_1), quad b=h(theta_2). $

#source(264)
Тогда неравенство @eq:indicator-sine-interpolation приобретает следующий вид:

#eq[$
  h(theta)<=frac(sin[(theta_2-theta)rho], sin[(theta_2-theta_1)rho])h(theta_1)
  +frac(sin[(theta-theta_1)rho], sin[(theta_2-theta_1)rho])h(theta_2).
$] <eq:indicator-trigonometric-convexity>

Из него вытекает важное следствие:

_Индикатриса роста целой функции конечного порядка является всюду непрерывной
функцией._

В самом деле, фиксируя произвольное $theta_0$, положим в соотношении
@eq:indicator-trigonometric-convexity $theta_1=theta_0$ и перейдем к пределу при
$theta->theta_0$. Получим:

$ limits(overline(lim))_(theta->theta_0, theta>theta_0) h(theta)<=h(theta_0). $

Полагая в @eq:indicator-trigonometric-convexity $theta_2=theta_0$ и переходя к
пределу при $theta->theta_0$, найдем:

$ limits(overline(lim))_(theta->theta_0, theta<theta_0) h(theta)<=h(theta_0). $

Итак,

#eq[$ limits(overline(lim))_(theta->theta_0) h(theta)<=h(theta_0). $]
<eq:indicator-upper-semicontinuity>

Положим теперь в @eq:indicator-trigonometric-convexity $theta=theta_0$ и
перейдем к пределу один раз при $theta_1->theta_0$, а другой раз при
$theta_2->theta_0$. Получим:

$
  h(theta_0)<=limits(underline(lim))_(theta_1->theta_0, theta_1<theta_0)
  h(theta_1);
  quad h(theta_0)<=limits(underline(lim))_(theta_2->theta_0, theta_2>theta_0)
  h(theta_2),
$

т. е.

#eq[$ limits(underline(lim))_(theta->theta_0) h(theta)>=h(theta_0). $]
<eq:indicator-lower-semicontinuity>

Сопоставляя @eq:indicator-upper-semicontinuity и
@eq:indicator-lower-semicontinuity, находим:

$
  limits(overline(lim))_(theta->theta_0)h(theta)
  =limits(underline(lim))_(theta->theta_0)h(theta)=h(theta_0),
$

что и требовалось доказать.

Покажем далее, что _если $rho>=1/2$, то не может существовать двух значений
$theta'$ и $theta''$ таких, что_

$ theta''-theta'=pi/rho, $

_причем_

$ h(theta')<0 quad "и" quad h(theta'')<0. $

Допустим, что такие значения существуют. Тогда, полагая в
@eq:indicator-bisector-bound:

$
  theta_1=theta'+epsilon, quad theta_2=theta''-epsilon,
  \
  a=h(theta'+epsilon), quad b=h(theta''-epsilon)
  \
  quad lr((0<epsilon<(theta''-theta')/2))
$

#source(265)
будем иметь:

$
  h lr(((theta'+theta'')/2))
  <=frac(
    h(theta'+epsilon)+h(theta''-epsilon),
    2 cos[((theta''-theta')/2-epsilon)rho]
  )
  =frac(h(theta'+epsilon)+h(theta''-epsilon), 2 sin(epsilon rho)).
$

При $epsilon->0$ правая часть в силу сделанных предположений и доказанной
непрерывности функции $h(theta)$ должна стремиться к $-infinity$, что
невозможно. Отсюда и следует наше утверждение. В частности, при $rho=1/2$ не
существует ни одного значения $theta$, для которого $h(theta)<0$.

Заметим, что при $0<rho<1/2$ также не может существовать ни одного значения
$theta$, для которого $h(theta)<0$. В самом деле, вдоль соответствующего луча
функция $f(z)$ должна быть ограниченной, что для функций порядка меньше $1/2$,
не равных тождественно постоянной, невозможно (см. предыдущий пункт). Итак, для
функции порядка не выше $1/2$ индикатриса роста неотрицательна: $h(theta)>=0$.

Пусть теперь $rho>1/2$ и $theta_0$ — значение $theta$, для которого
$h(theta_0)<0$. Так как для некоторых значений $theta$ должно быть:
$h(theta)>=0$, то существует интервал #defined-term[#metadata(
    none,
  )<def:indicator-negative-interval>$(theta',theta'')$], содержащий $theta_0$, в
котором $h(theta)<0$ и на концах которого $h(theta')=h(theta'')=0$. Очевидно,
что $0<theta''-theta'<=pi/rho$; в самом деле, если допустить, что
$theta''-theta'>pi/rho$, то тогда можно указать значения $theta_1$ и $theta_2$
из интервала $(theta',theta'')$, для которых $theta_2-theta_1=pi/rho$. Но
$h(theta_1)<0$ и $h(theta_2)<0$, и мы приходим, таким образом, к противоречию с
установленным выше свойством индикатрисы роста.

Предположим для определенности, что $theta'$ — ближайший к $theta_0$ из двух
концов интервала $(theta',theta'')$; тогда $0<theta_0-theta'=delta<=pi/(2rho)$.
Воспользуемся формулой @eq:indicator-trigonometric-convexity, заменив в ней
$theta_1$ на $theta'-delta+epsilon$ и $theta_2$ на
$theta'+delta-epsilon=theta_0-epsilon$, где $0<epsilon<delta$. (Эта формула
применима к данному случаю, так как

$ (theta'+delta-epsilon)-(theta'-delta+epsilon)=2delta-2epsilon<pi/rho. ")" $

Получим:

$
  h(theta')=0<=frac(1, cos[(delta-epsilon)rho])
  frac(h(theta'-delta+epsilon)+h(theta'+delta-epsilon), 2),
$

откуда

$ h(theta'-delta+epsilon)>=-h(theta'+delta-epsilon). $

#source(266)
Так как это соотношение справедливо при любом $epsilon>0$, то в силу
непрерывности $h(theta)$ оно справедливо и в пределе при $epsilon->0$. Поэтому

$ h(theta'-delta)>=-h(theta'+delta)=-h(theta_0). $

Но $h(theta'-delta)<=sigma$, где $sigma$ — тип функции $f(z)$; следовательно,

$ h(theta_0)>=-sigma. $

Итак, при $rho>1/2$ имеем:

#eq[$ sigma>=h(theta)>=-sigma. $] <eq:indicator-two-sided-type-bound>

Это неравенство при $rho<=1/2$, как мы видели, заменяется более сильным:

#variant-eq([@eq:indicator-two-sided-type-bound])[$ sigma>=h(theta)>=0. $]
<eq:indicator-small-order-bound>

Заметим, что для функций минимального типа из того и другого неравенства
получается

$ h(theta) equiv 0. $

Покажем, наконец, что во всех случаях

#eq[$ max h(theta)=sigma. $] <eq:indicator-maximum-is-type>

В самом деле, если допустить, что $max h(theta)=sigma_1<sigma$, то в основной
теореме этого пункта можно положить $a=b=sigma_1$, после чего неравенство
@eq:indicator-uniform-sector-bound, в котором мы заменим $A$ и $B$ их значениями
из уравнений @eq:indicator-majorant-endpoints, принимает вид

$
  ln abs(f(r e^(i theta)))
  <lr(
    {frac(
        cos[((theta_2+theta_1)/2-theta)rho],
        cos((theta_2-theta_1)/2 rho)
      )sigma_1+epsilon}
  )r^rho
$

при $theta_1<=theta<=theta_2$ и $r>R(epsilon)$. Положим
$(theta_2+theta_1)/2=theta_0$ и $(theta_2-theta_1)/2=delta$; тогда будем иметь
на сегменте $[theta_0-delta,theta_0+delta]$:

$
  ln abs(f(r e^(i theta)))
  <lr([frac(cos((theta_0-theta)rho), cos(delta rho))sigma_1+epsilon])r^rho
$

при $r>R(epsilon)$.

Выражение в квадратных скобках стремится к пределу $sigma_1$ при $delta->0$ и
$epsilon->0$ (равномерно относительно $theta_0$ и $theta$) и, следовательно, при
достаточно малых $delta=delta_0$ и $epsilon=epsilon_0$ может быть сделано меньше
чем $sigma_2$, где $sigma_1<sigma_2<sigma$. Итак,

#eq[$
  ln abs(f(r e^(i theta)))<sigma_2 r^rho \
  "при" quad theta_0-delta_0<=theta<=theta_0+delta_0
  quad "и" quad r>R_0=R_0 (theta_0).
$] <eq:indicator-uniform-local-type-bound>

#source(267)
Очевидно, $delta_0$ можно взять равным $pi/(2m)$, где $m$ — достаточно большое
натуральное число. Тогда во всех углах

#metadata(none) <eq:indicator-finite-sector-cover>
$ k pi/m<=theta<=(k+1)pi/m quad (k=0,dots,2m-1) $

неравенство @eq:indicator-uniform-local-type-bound будет выполняться при
достаточно больших $r$, откуда следует, что

#metadata(none) <eq:indicator-global-growth-bound>
$ ln abs(f(r e^(i theta)))<sigma_2 r^rho quad "при" quad r>R $

и

#metadata(none) <eq:indicator-type-from-global-bound>
$ sigma=limits(overline(lim))_(r->infinity)frac(ln M(r), r^rho)<=sigma_2, $

что невозможно.

График индикатрисы роста целой функции в полярных координатах $r$ и $theta$:

$ r=h(theta) $

называют #defined-term[#metadata(none)<def:polar-growth-indicatrix>индикатрисой]
этой функции.
#idx("Индикатриса", "функции", target: <def:polar-growth-indicatrix>)

#figure(growth-indicators(), kind: image, caption: [])
<fig:entire-growth-indicators>

Читатель легко убедится в том, что индикатрисы роста $h(theta)$ для функций

$
  1) quad e^(a z), quad "где" quad a=alpha e^(i phi),
  quad 2) quad sin z, quad 3) quad cos z, quad 4) quad e^(z^n)
$

($n$ натуральное) таковы:

$
  1) quad alpha cos(theta+phi), quad 2) quad "и" quad 3) quad abs(sin theta),
  quad 4) quad cos(n theta).
$

Соответствующие кривые (1) — дважды пробегаемая окружность, построенная на
отрезке, соединяющем точки $O$ и $overline(a)$, как на диаметре; 2) и 3) — две
соприкасающиеся в начале координат окружности с центрами на мнимой оси и
диаметрами, равными 1; 4)
#defined-term[#metadata(none)<def:indicator-rose-petal-count>$2n$-лепестковый]
венчик при четном $n$ и $n$-лепестковый при нечетном $n$) представлены на
рисунке @fig:entire-growth-indicators.

#point() <pt:picard-finite-order>
#source(268)
В качестве примера закономерностей, которые можно доказать для целых функций,
исходя из изучения их роста, приведем несколько простых предложений,
устанавливающих для случая функций конечного порядка так называемую малую
теорему Пикара.

#numbered-theorem[
  Если целая функция $f(z)$ не принимает некоторого значения $A$ $(!=infinity)$
  ни в одной точке плоскости, то $f(z)$ имеет вид

  #eq[$ f(z)=A+e^(g(z)), $] <eq:entire-omitted-value-exponential>

  где $g(z)$ — целая функция.
] <thm:entire-omitted-value-exponential>

*Доказательство.* Так как функция $f(z)-A$ не обращается в нуль, то
$(f'(z))/(f(z)-A)=h(z)$ является всюду аналитической, т. е. целой функцией. Но

$ (f'(z))/(f(z)-A)=dif/(dif z)op("Ln")[f(z)-A], $

следовательно,

$ lr([op("Ln")[f(z)-A]])_0^z=integral_0^z h(z)dif z, $

откуда

$ f(z)-A=exp lr({integral_0^z h(z)dif z+ln[f(0)-A]})=e^(g(z)), $

где

$ g(z)=integral_0^z h(z)dif z+ln[f(0)-A] $

есть также некоторая целая функция.

Докажем далее леммы, имеющие также и самостоятельное значение.

#numbered-lemma[
  Если действительная часть $u(r,theta.alt)$ функции
  $f(z)=sum_0^infinity a_n z^n$, аналитической в некоторой окрестности
  $abs(z)<R<infinity$ начала координат, удовлетворяет при всех $rho$, $0<rho<R$,
  неравенству вида

  #eq[$ u(rho,theta.alt)<=U $] <eq:real-part-upper-bound>

  ($u(rho,theta.alt)$ берется здесь не по абсолютной величине, так что, в
  частности, $U$ может быть отрицательным числом), то коэффициенты степенного
  ряда удовлетворяют неравенствам:

  #eq[$ abs(a_m)<=frac(2(U-alpha_0), R^m), quad m=1,2,dots, $]
  <eq:real-part-coefficient-bound>

  #source(269)
  где

  $ alpha_0=op("Re")(a_0)=1/(2pi) integral_0^(2pi)u(r,theta.alt)dif theta.alt. $
] <lem:real-part-coefficient-bound>

*Доказательство.* Пусть $f(z)=u(r,theta.alt)+i v(r,theta.alt)$; тогда для
функции $U-f(z)=U-u(r,theta.alt)-i v(r,theta.alt)$ тейлоровское разложение будет
иметь вид $U-a_0-sum_1^infinity a_m z^m$. Следовательно, числа
$-a_m=alpha_m+i beta_m$ при $m>=1$ можно представить в следующей форме (см.
@eq:harmonic-cosine-coefficients и @eq:harmonic-sine-coefficients гл.
@ch:harmonic-hydromechanics[шестой], в которых $u(rho,alpha)$ следует заменить
через $U-u(rho,alpha)$):

$ -a_m=1/(pi rho^m) integral_0^(2pi)[U-u(rho,alpha)]e^(-i m alpha)dif alpha, $

откуда

$
  abs(a_m)<=1/(pi rho^m)integral_0^(2pi)[U-u(rho,alpha)]dif alpha
  =frac(2U, rho^m)-1/(pi rho^m)integral_0^(2pi)u(rho,alpha)dif alpha.
$

Но

$
  1/(pi rho^m)integral_0^(2pi)u(rho,alpha)dif alpha
  =2/rho^m 1/(2pi)integral_0^(2pi)u(rho,alpha)dif alpha
  =frac(2u(0), rho^m)=frac(2alpha_0, rho^m);
$

отсюда получаем:

$ abs(a_m)<=frac(2(U-alpha_0), rho^m) quad (m=1,2,dots) $

для любого $rho<R$. Переходя здесь к пределу при $rho->R$, приходим к
неравенствам @eq:real-part-coefficient-bound.

#numbered-lemma[
  Если действительная часть $u(r,theta.alt)$ целой функции $f(z)$ удовлетворяет
  при всех значениях $r$, начиная с некоторого $r_0$, неравенству вида

  #eq[$ u(r,theta.alt)<=r^mu quad (r>r_0), $] <eq:real-part-polynomial-growth>

  где $mu>0$, то $f(z)$ есть многочлен степени не выше чем $[mu]$.
] <lem:real-part-polynomial-growth>

*Доказательство.* В силу принципа максимума для гармонических функций при всех
$rho<r$ имеем: $u(rho,theta.alt)<=r^mu$; поэтому по лемме
@lem:real-part-coefficient-bound

$ abs(a_m)<=2 frac(r^mu-alpha_0, r^m). $

Если $n>=[mu]+1$, то, заставляя $r$ неограниченно возрастать, получаем отсюда,
что

$ a_([mu]+1)=a_([mu]+2)=dots=0 $

#source(270)
и, следовательно,

$ f(z)=a_0+a_1 z+dots.c+a_([mu]) z^([mu]), $

что и требовалось доказать.

#numbered-theorem[
  Если целая функция $f(z)$, не принимающая некоторого значения $A$
  $(!=infinity)$ ни в одной точке плоскости, обладает конечным порядком $rho$,
  то $rho$ необходимо является целым числом и $f(z)$ имеет вид:

  $ f(z)=A+e^(P(z)), $

  где $P(z)$ — многочлен степени $rho$.
] <thm:finite-order-omitted-value>

*Доказательство.* В силу теоремы @thm:entire-omitted-value-exponential $f(z)$
может быть записана в форме

$ f(z)=A+e^(g(z)), $

где $g(z)$ — целая функция. Но для любого $epsilon>0$ и $r>R(epsilon)$
выполняется неравенство:

$ abs(f(z))<e^(r^(rho+epsilon/2)), $

откуда

$ abs(e^(g(z)))<abs(A)+e^(r^(rho+epsilon/2)). $

Выбирая $R'(epsilon)>=R(epsilon)$ так, чтобы при $r>R'(epsilon)$ было

$ abs(A)+e^(r^(rho+epsilon/2))<e^(r^(rho+epsilon)), $

и замечая, что $abs(e^(g(z)))=e^(op("Re")[g(z)])$, получаем:

$ e^(op("Re")[g(z)])<e^(r^(rho+epsilon)) quad "при" quad r>R'(epsilon). $

Следовательно, при тех же значениях $r$

$ op("Re")[g(z)]<r^(rho+epsilon), $

откуда по лемме @lem:real-part-polynomial-growth $g(z)$ есть многочлен $P(z)$
степени не выше, чем $[rho+epsilon]$.

С другой стороны, очевидно, если $f(z)$ есть функция порядка $rho$, то и
$f(z)-A=e^(P(z))$ есть функция того же порядка, и так как порядок функции
$e^(P(z))$, как мы видели в начале п. @pt:entire-sector-growth, совпадает со
степенью $n$ многочлена $P(z)$, то $rho=n$ есть целое число и $P(z)$ есть
многочлен степени $rho$. Этим и заканчивается доказательство.

#numbered-theorem[
  Если целая функция $f(z)$ принимает значение $A$ $(!=infinity)$ в конечном
  числе точек $z_1,dots,z_m$ с кратностями
  #source(271)
  $k_1,k_2,dots,k_m$, то $f(z)$ имеет вид

  $ f(z)=A+(z-z_1)^(k_1)dots.c(z-z_m)^(k_m)e^(g(z)), $

  где $g(z)$ — целая функция.
] <thm:finite-a-points-exponential-factor>

В самом деле, функция $frac(f(z)-A, (z-z_1)^(k_1)dots.c(z-z_m)^(k_m))$ является
в силу условия теоремы целой, не обращающейся в нуль ни в одной точке плоскости.
Отсюда по теореме @thm:entire-omitted-value-exponential следует, что она имеет
вид $e^(g(z))$, где $g(z)$ — целая функция.

Итак,

$ frac(f(z)-A, (z-z_1)^(k_1)dots.c(z-z_m)^(k_m))=e^(g(z)), $

откуда

$ f(z)=A+(z-z_1)^(k_1)dots.c(z-z_m)^(k_m)e^(g(z)). $

#numbered-theorem[
  Если относительно целой функции $f(z)$, удовлетворяющей условию предыдущей
  теоремы, известно, что она обладает конечным порядком $rho$, то $rho$ должно
  быть целым числом и функция $f(z)$ имеет вид

  $ f(z)=A+(z-z_1)^(k_1)dots.c(z-z_m)^(k_m)e^(P(z)), $

  где $P(z)$ — многочлен степени $rho$.
] <thm:finite-a-points-polynomial-factor>

В самом деле, в силу теоремы @thm:finite-a-points-exponential-factor $f(z)$
имеет вид

$ f(z)=A+(z-z_1)^(k_1)dots.c(z-z_m)^(k_m)e^(g(z)), $

где $g(z)$ — целая функция. Так как

#metadata(none) <eq:finite-a-points-quotient-bound>
$
  abs(e^(g(z)))=e^(op("Re")[g(z)])
  <=frac(abs(f(z))+abs(A), abs(z-z_1)^(k_1)dots.c abs(z-z_m)^(k_m))
  <abs(f(z))+abs(A),
$

при условии, что $abs(z-z_1)>1,dots,abs(z-z_m)>1$ и далее при всех достаточно
больших $r$: $abs(f(z))+abs(A)<e^(r^(rho+epsilon))$, то

$ op("Re")[g(z)]<r^(rho+epsilon), $

откуда по лемме @lem:real-part-polynomial-growth следует, что $g(z)$ есть
многочлен $P(z)$ степени не выше, чем $rho$.

С другой стороны, очевидно, что если $f(z)$ есть функция порядка $rho$, то и

$ frac(f(z)-A, (z-z_1)^(k_1)dots.c(z-z_m)^(k_m))=e^(P(z)) $

есть функция того же порядка. В самом деле, мы обнаружили, что

#metadata(none) <eq:finite-a-points-exponential-bound>
$
  abs(e^(P(z)))=abs(e^(g(z)))<e^(r^(rho+epsilon))
  quad "при" quad r>R(epsilon),
$

#source(272)
и следовательно, порядок $e^(P(z))$ не выше $rho$. Но он не может быть ниже
$rho$, так как в противном случае мы имели бы для некоторого положительного
$alpha$, что

$ abs(e^(P(z)))<e^(r^(rho-2alpha)) quad "при" quad r>R'(alpha) $

и, следовательно,

#metadata(none) <eq:polynomial-factor-order-comparison>
$
  abs(f(z))<abs(A)+e^(r^(rho-2alpha))(r+abs(z_1))^(k_1)
  dots.c(r+abs(z_m))^(k_m)
$

при $r>R'(alpha)$.

Очевидно, что отношение величины, стоящей в правой части неравенства, к
$e^(r^(rho-alpha))$ стремится к нулю при $r->infinity$. Поэтому при
$r>R''(alpha)>R'(alpha)$ мы должны иметь:

$ abs(f(z))<e^(r^(rho-alpha)), $

что несовместимо с условием теоремы, в силу которого порядок функции $f(z)$ есть
$rho$.

Итак, порядок функции $e^(P(z))$ также равен $rho$ и, следовательно, $rho$ есть
целое число, совпадающее со степенью многочлена $P(z)$. Теорема
@thm:finite-a-points-polynomial-factor доказана.

#numbered-theorem[
  Для целой трансцендентной функции $f$ конечного порядка $rho$ множество ее
  $A$-точек бесконечно, каково бы ни было $A$. Исключение возможно лишь в том
  случае, когда $rho$ есть целое положительное число и $f(z)$ имеет вид

  #eq[$ f(z)=A_0+p(z)e^(P(z)), $] <eq:picard-exceptional-value-form>

  где $p(z)$ и $P(z)$ — многочлены. В этом случае для $A=A_0$ и только для этого
  единственного значения получаем конечное множество $A$-точек (совпадающих с
  нулями многочлена $p(z)$).
] <thm:picard-finite-order>

Иными словами: _для целой функции конечного порядка не может существовать более
одного исключительного значения $A=A_0$, для которого множество $A$-точек
функции было бы конечным_.

Заметим, что требование конечности порядка $rho$ в этой теореме вызывается лишь
избранным нами элементарным методом доказательства. На самом деле,
#defined-term[#metadata(none)<def:picard-infinite-order-remark>утверждение о
  единственности исключительного значения], известное под именем малой теоремы
Пикара, справедливо для целых функций любого, конечного или бесконечного,
порядка.

Переходя к доказательству, замечаем, что если функция $f(z)$ имеет для
некоторого $A=A_0$ $(!=infinity)$ лишь конечное множество $A$-точек:
$z_1,dots,z_m$ с кратностями $k_1,dots,k_m$, то $rho$, по теореме
@thm:finite-a-points-polynomial-factor, должно являться целым числом и $f(z)$
имеет вид

#eq[$ f(z)=A_0+(z-z_1)^(k_1)dots.c(z-z_m)^(k_m)e^(P(z)), $]
<eq:picard-first-exceptional-value>

#source(273)
где степень многочлена $P(z)$ равна $rho>0$. Итак, в случае, когда порядок $rho$
не есть целое положительное число, множество $A$-точек целой функции бесконечно
для любого $A$ $(!=infinity)$.

Нам остается показать, что в случае, когда $rho$ есть целое положительное число
и $f(z)$ имеет специальный вид @eq:picard-first-exceptional-value, не существует
числа $B_0$, отличного от $A_0$ ($B_0!=infinity$), для которого множество
$A$-точек также было бы конечным.

Доказывая теорему от противного, предположим, что множество $A$-точек функции
$f(z)$ является конечным также для некоторого $B_0!=A_0$. Тогда по теореме
@thm:finite-a-points-polynomial-factor $f(z)$ должна иметь вид

#eq[$ f(z)=B_0+(z-zeta_1)^(l_1)dots.c(z-zeta_n)^(l_n)e^(Q(z)), $]
<eq:picard-second-exceptional-value>

где $Q(z)$ — также многочлен степени $rho$. Из
@eq:picard-first-exceptional-value и @eq:picard-second-exceptional-value
получаем тождество

#eq[$
  p(z)e^(P(z))-q(z)e^(Q(z))=C,
$] <eq:picard-polynomial-exponential-identity>

где $p(z)=(z-z_1)^(k_1)dots.c(z-z_m)^(k_m)$,
$q(z)=(z-zeta_1)^(l_1)dots.c(z-zeta_n)^(l_n)$ и $C=B_0-A_0!=0$.

В начале п. @pt:entire-sector-growth мы установили, что для функции $e^(P(z))$
вся плоскость разбивается на $2rho$ равных углов раствора $pi/rho$ с общей
вершиной в точке $z=0$: $g_0,dots,g_(2rho-1)$, таких, что внутри углов с четными
номерами $e^(P(z))$ стремится к $infinity$, а внутри углов с нечетными номерами
— к 0. Аналогичные углы того же раствора $pi/rho$ и с той же вершиной $z=0$:
$f_0,dots,f_(2rho-1)$, существуют и для функции $e^(Q(z))$. Каково бы ни было
относительное расположение углов $g_j$ и $f_j$, всегда можно утверждать, что
угол $g_1$, например, будет либо иметь общие внутренние точки с одним из углов
$f_j$, обладающим четным индексом, либо целиком совпадать с некоторым углом
$f_j$, обладающим нечетным индексом.

В первом случае, т. е. когда $g_1$ имеет общие внутренние точки с некоторым
углом $f_(2s)$, существует угол $gamma$ с вершиной в начале координат, который
вместе со своими сторонами лежит как внутри $g_1$, так и внутри $f_(2s)$. Но
тогда для некоторого $epsilon$, $0<epsilon<pi/2$, в точках угла $gamma$
выполняются следующие неравенства (см. стр.
#page-ref[@def:exponential-sector-growth-estimates]):

$ abs(e^(P(z)))<exp[-sigma_rho sin epsilon dot r^rho (1-epsilon)] $

($sigma_rho$ — модуль коэффициента при $z^rho$ в многочлене $P(z)$),

$ abs(e^(Q(z)))>exp[tau_rho sin epsilon dot r^rho (1-epsilon)] $

($tau_rho$ — модуль коэффициента при $z^rho$ в многочлене $Q(z)$).

#source(274)
Поэтому в точках угла $gamma$ модуль левой части равенства
@eq:picard-polynomial-exponential-identity удовлетворяет неравенству

#metadata(none) <eq:picard-distinct-sectors-lower-bound>
$
  abs(p(z)e^(P(z))-q(z)e^(Q(z)))
  \
  >(r-abs(zeta_1))^(l_1)dots.c(r-abs(zeta_n))^(l_n)
  exp[tau_rho sin epsilon r^rho (1-epsilon)]
  \
  -(r+abs(z_1))^(k_1)dots.c(r+abs(z_m))^(k_m)
  exp[-sigma_rho sin epsilon r^rho (1-epsilon)]
$

и так как уменьшаемое в правой части стремится к $infinity$ при $r->infinity$, а
вычитаемое стремится к нулю, то и вся левая часть равенства
@eq:picard-polynomial-exponential-identity должна стремиться к $infinity$ в
точках угла $gamma$, что представляет очевидное противоречие с постоянством этой
величины ($=C$).

Остается рассмотреть случай, когда $g_1$ совпадает с некоторым углом $f_(2s-1)$
с нечетным индексом. Тогда в угле $gamma$ с вершиной в начале координат, лежащем
вместе со своими сторонами внутри $g_1=f_(2s-1)$, будем иметь для некоторого
$epsilon$, $0<epsilon<pi/2$, в силу неравенств, установленных на стр.
#page-ref[@def:exponential-sector-growth-estimates]:

#metadata(none) <eq:picard-common-decay-sector-bounds>
$
  abs(e^(P(z)))<exp[-sigma_rho sin epsilon r^rho (1-epsilon)],
  quad abs(e^(Q(z)))<exp[-tau_rho sin epsilon r^rho (1-epsilon)].
$

Следовательно, для модуля левой части @eq:picard-polynomial-exponential-identity
получаем следующую оценку:

$
  abs(p(z)e^(P(z))-q(z)e^(Q(z)))
  \
  <(r+abs(z_1))^(k_1)dots.c(r+abs(z_m))^(k_m)
  exp[-sigma_rho sin epsilon dot r^rho (1-epsilon)]
  \
  +(r+abs(zeta_1))^(l_1)dots.c(r+abs(zeta_n))^(l_n)
  exp[-tau_rho sin epsilon dot r^rho (1-epsilon)].
$

Здесь правая часть стремится к 0 при $r->infinity$; следовательно, и левая часть
должна стремиться к 0 при $r->infinity$, что противоречит постоянству этой не
равной нулю величины.

Из полученного противоречия и вытекает справедливость теоремы
@thm:picard-finite-order#footnote[
  Д. А. Райков указал мне другое простое доказательство того факта, что
  соотношение вида @eq:picard-polynomial-exponential-identity

  $ p(z)exp P(z)-q(z)exp Q(z) equiv C!=0 $

  невозможно в случае, когда хотя бы один из многочленов $P(z)$ и $Q(z)$ не есть
  тождественное постоянное. Допуская, что это тождество имеет место,
  продифференцируем его; получим:

  #symbolic-eq("*")[$
    [p'(z)+p(z)P'(z)]exp P(z)-[q'(z)+q(z)Q'(z)]exp Q(z) equiv 0.
  $] <eq:raikov-differentiated-identity>

  Если предположить, что

  $ q'(z)+q(z)Q'(z) equiv 0 quad ("и" quad p'(z)+p(z)P'(z) equiv 0), $

  #source(275)
  то отсюда будет следовать, что $q(z) equiv "const"$ ($p(z) equiv "const"$),
  так как в противном случае многочлен $Q'(z)=-(q'(z))/(q(z))$ имел бы полюсы во
  всех нулях $q(z)$, что невозможно; поэтому и $Q(z) equiv "const"$
  ($P(z) equiv "const"$). Но это противоречит условиям относительно $P(z)$ и
  $Q(z)$.

  Возвращаясь к соотношению @eq:raikov-differentiated-identity, заключаем из
  него, что

  $ exp[Q(z)-P(z)]=frac(p'(z)+p(z)P'(z), q'(z)+q(z)Q'(z)); $

  следовательно, рациональная функция, стоящая в правой части, не имеет ни
  полюсов, ни нулей в конечной плоскости, т. е. равна постоянной. Поэтому
  $Q(z)-P(z) equiv "const"$, и соотношение
  @eq:picard-polynomial-exponential-identity дает:

  $ p(z)-C'q(z) equiv C exp[-P(z)], $

  откуда $P(z) equiv "const"$, и мы снова приходим к противоречию с нашими
  предположениями относительно $P(z)$ и $Q(z)$.
].

В виде иллюстрации к последней теореме определим число корней уравнения
#defined-term[#metadata(none)<eq:sine-linear-equation>$sin z-A z=0$] для
произвольного $A!=infinity$.

Если $A=0$, то получаем уравнение $sin z=0$, имеющее бесчисленное множество
корней: $z=k pi$ $(k=0,plus.minus 1,plus.minus 2,dots)$.

При любом комплексном $A!=0$ замечаем, что множество ненулевых корней нашего
уравнения совпадает со множеством ненулевых $A$-точек целой функции #metadata(
  none,
) <eq:sine-over-argument-series>
$g(z)=(sin z)/z=1-z^2/(3!)+z^4/(5!)+dots.c$. Легко видеть, что это — целая
функция порядка $rho=1$; так как ее порядок есть целое число, то не исключена
возможность, что для некоторого $A=A_0!=0$ множество $A$-точек функции $g(z)$ и,
следовательно, множество корней уравнения $sin z-A z=0$ будет конечным.

Для выяснения вопроса до конца введем целую функцию

$ h(zeta)=frac(sin sqrt(zeta), sqrt(zeta))=1-zeta/(3!)+zeta^2/(5!)+dots.c, $

порядок которой равен $1/2$ (что легко проверить, выражая $sin sqrt(zeta)$ через
показательную функцию или пользуясь формулой, выражающей порядок $rho$ целой
функции через коэффициенты степенного ряда).

Полагая $z=sqrt(zeta)$, перепишем уравнение $sin z-A z=0$ в виде

$ frac(sin sqrt(zeta), sqrt(zeta))=A. $

Очевидно, каждому корню $zeta!=0$ этого уравнения будут соответствовать два
различных корня первого уравнения. Поэтому множество корней первого уравнения
будет бесконечным, если бесконечно множество корней второго. Но корни второго
уравнения
#source(276)
суть $A$-точки целой функции $frac(sin sqrt(zeta), sqrt(zeta))$ дробного порядка
$rho=1/2$. В силу доказанной теоремы множество их бесконечно.

Окончательно получаем, что уравнение

$ sin z-A z=0 $

имеет бесконечное множество корней при любом $A$ $(!=infinity)$.
