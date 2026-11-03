#import "main-defs.typ": defined-term, eq, idx, point, source, variant-eq

#source(320)
#point() <pt:gamma-asymptotics-stirling>
Исследуем здесь асимптотическое поведение гамма-функции. Предварительно нам
понадобится элементарное соотношение между суммами и интегралами, представляющее
частный случай формулы суммирования Эйлера.

Пусть $f(t)$ — функция, определенная и непрерывная при $t>=0$ вместе со своей
первой производной. Тогда для любого натурального числа $k$ имеем:

$
  f(k)-integral_(k-1)^k f(t) dif t
  =f(k)-integral_(k-1)^k f(t) dif lr((t-k+1/2))
  \ =f(k)-frac(f(k)+f(k-1), 2)
  +integral_(k-1)^k f' lr((t)) lr((t-k+1/2)) dif t.
$

Пусть $[t]$ есть целая часть $t$, а $t-[t]={t}$ — дробная часть $t$; тогда для
$k>t>=k-1$ имеем: $k=[t]+1$ и $t-k+1/2={t}-1/2$. Очевидно, что ${t}-1/2$ есть
периодическая функция с периодом, равным единице, непрерывная при всех $t$, не
равных целому числу, и удовлетворяющая неравенству
$ -1/2<={t}-1/2<1/2. $

Заменяя $(t-k+1/2)$ под знаком интеграла через ${t}-1/2$ (значения этих двух
функций различны только при $t=k$; такое различие не влияет на величину
интеграла), получим:
$
  f(k)-integral_(k-1)^k f(t) dif t
  =frac(f(k)-f(k-1), 2)
  +integral_(k-1)^k f' lr((t)) lr([{t}-1/2]) dif t.
$

Складывая полученные равенства для $k=1,2,dots.c,n$, найдем:
$
  sum_1^n f(k)-integral_0^n f(t) dif t
  =frac(f(n)-f(0), 2)+integral_0^n f' lr((t)) lr([{t}-1/2]) dif t,
$
или #eq[$
  sum_0^n f(k)-integral_0^n f(t) dif t
  \ =frac(f(0)+f(n), 2)+integral_0^n f' lr((t)) lr([{t}-1/2]) dif t.
$] <eq:euler-summation-first-order>

#source(321)
Это и есть нужное нам равенство.

Воспользуемся теперь формулой Эйлера @eq:gamma-euler-limit
$
  Gamma(z)=lim_(n->infinity) frac(n! n^z, z(z+1)dots.c(z+n)),
$
где $n^z=exp(z ln n)$; получим:
$
  ln frac(1, Gamma(z))=lim_(n->infinity) lr(
    [
      sum_(k=0)^n (ln(z+k)-ln(1+k))-(z-1)ln n+2 pi i m_n
    ]
  ),
$
где $m_n$ — некоторые целые числа.

Считая точку $z$ фиксированной и не лежащей на отрицательной полуоси (включая в
нее и начало координат), применим формулу @eq:euler-summation-first-order к
функции $ln(z+t)$; найдем:
$
  sum_0^n ln(z+k)-integral_0^n ln(z+t) dif t
  =frac(ln z+ln(z+n), 2)+integral_0^n frac({t}-1/2, z+t) dif t
$
или (замечая, что $integral_0^n ln(z+t) dif t
=(z+n)ln(z+n)-z ln z-n$)
$
  sum_0^n ln(z+k)=(z+n+1/2)ln(z+n)-(z-1/2)ln z-n
  \ +integral_0^n frac({t}-1/2, z+t) dif t.
$

Положим здесь $z=1$ и полученное равенство вычтем почленно из данного равенства,
найдем:
$
  sum_0^n (ln(z+k)-ln(1+k))=(z+n+1/2)ln(z+n)
  \ -(n+3/2)ln(1+n)-(z-1/2)ln z
  +integral_0^n frac({t}-1/2, z+t) dif t
  -integral_0^n frac({t}-1/2, 1+t) dif t.
$

Следовательно, #eq[$
  ln frac(1, Gamma(z))=lim_(n->infinity) lr(
    [
      (z+n+1/2)ln(z+n)
      \ -(n+3/2)ln(1+n)
      \ -(z-1/2)ln z-(z-1)ln n+I_n lr((z))-I_n lr((1))+2 pi i m_n
    ]
  ),
$] <eq:gamma-log-euler-summation>
где
$ I_n lr((z))=integral_0^n frac({t}-1/2, z+t) dif t. $

#source(322)
Перепишем группу членов в квадратных скобках, содержащую логарифмы, зависящие от
$n$, в следующем виде:
$
  (z-1)[ln(z+n)-ln n]+(n+3/2)[ln(z+n)-ln(1+n)]
  \ =(z-1)integral_n^(z+n) frac(dif z, z)
  +(n+3/2)integral_(1+n)^(z+n) frac(dif z, z)
  \ =(z-1)integral_1^(1+z) frac(dif zeta, zeta+n-1)
  +integral_1^z frac((n+3/2)dif zeta, zeta+n),
$
где интегрирование можно вести, например, вдоль отрезков прямых. Отсюда
вытекает, что вся эта группа стремится к пределу $(z-1)$ при $n->infinity$.

Преобразуем, далее, выражение для $I_n lr((z))$.

С этой целью заметим, что
$
  integral_(k-1)^k ({t}-1/2) dif t
  =integral_(k-1)^k (t-k+1/2) dif t=0,
$
и, следовательно,
$
  phi(t)=integral_0^t ({t}-1/2) dif t
  =integral_([t])^t ({t}-1/2) dif t
  \ =integral_0^({t}) (tau-1/2) dif tau=1/2 {t}({t}-1).
$
Поэтому $phi(t)$ есть непрерывная периодическая функция с периодом, равным
единице, принимающая действительные значения, удовлетворяющие неравенству:
$ -1/8<=phi(t)<=0. $

Интегрируя $integral_0^n frac({t}-1/2, z+t) dif t$ по частям, получим:
$
  I_n lr((z))=lr(frac(phi(t), z+t)|)_0^n
  +integral_0^n frac(phi(t) dif t, (z+t)^2)
  =integral_0^n frac(phi(t) dif t, (z+t)^2),
$
откуда следует, что
$
  lim_(n->infinity) I_n lr((z))=integral_0^infinity frac(phi(t) dif t, (z+t)^2).
$

#source(323)
Учитывая сказанное, можем переписать формулу @eq:gamma-log-euler-summation в
виде #eq[$
  ln frac(1, Gamma(z))=(z-1)-(z-1/2)ln z
  \ +integral_0^infinity frac(phi(t) dif t, (z+t)^2)
  -integral_0^infinity frac(phi(t) dif t, (1+t)^2)+2 pi i m(z),
$] <eq:gamma-log-periodic-remainder>
где $m(z)$ — целое число.

Убедимся сначала в том, что если $g_delta: x<delta, abs(y)<delta$ есть
фиксированная полуполоса ширины $2 delta$, содержащая отрицательную часть
действительной оси, то для всех точек $z$, не принадлежащих $g_delta$, имеем:
#eq[$
  abs(integral_0^infinity frac(phi(t) dif t, (z+t)^2))
  <=C' lr((delta))<infinity.
$] <eq:gamma-periodic-remainder-bound>

В самом деле,
$
  abs(integral_0^infinity frac(phi(t) dif t, (z+t)^2))
  <=1/8 integral_0^infinity frac(dif t, abs(z+t)^2)
  =1/8 integral_0^infinity frac(dif t, (x+t)^2+y^2).
$
Если $x<delta$ и $abs(y)>=delta$, то последний интеграл, равный
$frac(1, 8 abs(y))(pi/2-op("arctg") frac(x, abs(y)))$, будет меньше чем
$pi/(8 delta)$; если же $x>=delta$, то
$
  1/8 integral_0^infinity frac(dif t, (x+t)^2+y^2)
  <=1/8 integral_0^infinity frac(dif t, (x+t)^2)
  =1/(8 x)<=1/(8 delta).
$

Итак, наше соотношение доказано и притом для $C' lr((delta))=pi/(8 delta)$.
Отсюда следует, что #variant-eq([@eq:gamma-log-periodic-remainder], primes: 1)[$
  ln frac(1, abs(Gamma(z)))=op("Re") lr([ln frac(1, Gamma(z))])
  \ =x-1-(x-1/2)ln abs(z)+y arg z+C(z),
$] <eq:gamma-log-modulus-half-strip>
где $abs(C(z))<pi/(8 delta)+1/8$ <eq:gamma-log-modulus-remainder-bound>, если
$z in.not g_delta$.

Этой формулой можно пользоваться, в частности, вдоль любого фиксированного луча
$arg z=alpha$, где $0<=abs(alpha)<pi$ (при $abs(z)$ достаточно больших). Поэтому
вдоль такого луча имеем:
$
  lim_(abs(z)->infinity) frac(ln frac(1, abs(Gamma(z))), abs(z)ln abs(z))
  =-cos alpha;
$
т. е.
$
  exp[(-cos alpha+epsilon)abs(z)ln abs(z)]>frac(1, abs(Gamma(z)))
  >exp[(-cos alpha-epsilon)abs(z)ln abs(z)]
$

#source(324)
для всех $abs(z)$ достаточно больших. Отсюда вытекает, что _целая функция
$1/Gamma(z)$, порядок которой, как мы знаем, равен 1, обладает максимальным
типом_ $(sigma=infinity)$, т. е. для нее не существует таких положительных
постоянных $C$ и $K$, чтобы неравенство
$ frac(1, abs(Gamma(z)))<C e^(K abs(z)) $
выполнялось для всех $z$.

Выведем оценку для модуля $1/Gamma(z)$, годную для всех $z$ с достаточно большим
модулем. Фиксируя число $delta>0$, найдем по формуле
@eq:gamma-log-modulus-half-strip, что в любой точке $z=rho e^(i alpha)$, лежащей
вне полуполосы $g_delta$: #eq[$
  ln frac(1, abs(Gamma(rho e^(i alpha))))
  =phi_rho lr((alpha))+1/2 ln rho+C(rho e^(i alpha))-1,
$] <eq:gamma-polar-log-modulus>
где
$ phi_rho lr((alpha))=-rho(ln rho-1)cos alpha+rho alpha sin alpha. $

Оценим $max_([-pi,+pi]) phi_rho lr((alpha))$; при этом будем считать $rho$
достаточно большим (во всяком случае $rho>e^pi$). Замечая, что
$phi_rho lr((alpha))$ — четная функция, рассмотрим ее поведение на сегменте
$[0,pi]$. Имеем: $phi'_rho lr((alpha))=rho(ln rho sin alpha+alpha cos alpha)$ и
$phi_rho lr((pi))=-phi_rho lr((0))=rho(ln rho-1)$; так как
$phi'_rho lr((pi))<0$, то $max_([-pi,pi]) phi_rho lr((alpha))
=max_([0,pi]) phi_rho lr((alpha))$ достигается в некоторой точке
$alpha_rho in(0, pi)$. Легко видеть, что $alpha_rho$ является единственным в
интервале $(0,pi)$ корнем уравнения
$
  ln rho sin alpha_rho+alpha_rho cos alpha_rho=0,
  quad "или" quad tg alpha_rho=-frac(alpha_rho, ln rho).
$

Положим $alpha_rho=pi-beta_rho$, тогда
$ tg beta_rho=frac(pi-beta_rho, ln rho), $
откуда $0<beta_rho<frac(pi, ln rho)$, т. е.
$beta_rho=frac(pi theta.alt_rho, ln rho)$, где $0<theta.alt_rho<1$. Из уравнения
для $beta_rho$ вытекает, что $lim_(rho->infinity) ln rho tg beta_rho=pi$;
поэтому $lim_(rho->infinity) ln rho dot beta_rho=pi$, т. е.
$lim_(rho->infinity) theta.alt_rho=1$. Следовательно, для любого $epsilon>0$
$2 theta.alt_rho>2-epsilon$, если $rho$ достаточно велико. Заметим еще, что
$
  cos beta_rho=lr([1+frac((pi-beta_rho)^2, (ln rho)^2)])^(-1/2)
  =lr([1+frac(pi^2, (ln rho)^2)(1-frac(theta.alt_rho, ln rho))^2])^(-1/2)
  \ =1-1/2 frac(pi^2, (ln rho)^2)
  +frac(pi^2 theta.alt_rho, (ln rho)^3)+dots.c
$
Поэтому
$
  max_([-pi,pi]) phi_rho lr((alpha))=phi_rho lr((pi-beta_rho))
  \ =rho ln rho cos beta_rho lr(
    [
      1-frac(1, ln rho)+frac(pi^2, (ln rho)^2)(1-beta_rho/pi)^2
    ]
  )
$

#source(325)
$
  =rho ln rho lr(
    [
      1-1/2 frac(pi^2, (ln rho)^2)
      +frac(pi^2 theta.alt_rho, (ln rho)^3)+dots.c
    ]
  ) lr(
    [
      1-frac(1, ln rho)
      \ +frac(pi^2, (ln rho)^2)
      -frac(2 pi^2 theta.alt_rho, (ln rho)^3)+dots.c
    ]
  )
  \ =rho ln rho lr(
    [
      1-frac(1, ln rho)+frac(pi^2, 2(ln rho)^2)
      -frac(pi^2(2 theta.alt_rho-1), 2(ln rho)^3)+dots.c
    ]
  )
  \ <rho ln rho lr(
    [
      1-frac(1, ln rho)+frac(pi^2, 2(ln rho)^2)
      -frac(pi^2(1-epsilon), 2(ln rho)^3)
    ]
  )
$
при всех $rho$ достаточно больших. Следовательно,
$
  ln frac(1, abs(Gamma(rho e^(i alpha))))
  <rho ln frac(rho, e)+frac(pi^2 rho, 2 ln rho)
  -frac(pi^2 rho(1-epsilon_0), 2(ln rho)^2),
$
т. е. #eq[$
  frac(1, abs(Gamma(rho e^(i alpha))))
  <lr((rho/e))^rho exp lr(
    [
      pi^2/2 frac(rho, ln rho)-frac(pi^2 rho(1-epsilon_0), 2(ln rho)^2)
    ]
  ),
$] <eq:reciprocal-gamma-global-growth-bound>
где $epsilon_0=2 epsilon$, причем $z in.not g_delta$ и $rho$ достаточно велико.

#metadata(none)<def:gamma-reflection-half-strip>Пусть теперь
$z=rho e^(i alpha) in g_delta$, причем $x=rho cos alpha< -delta$; тогда
$rho abs(sin alpha)<delta$ и $-z=rho e^(i(alpha plus.minus pi)) in.not g_delta$.
Воспользуемся формулой @eq:gamma-opposite-argument-product; из нее следует:
$
  ln frac(1, abs(Gamma(rho e^(i alpha))))
  =ln frac(1, pi)+ln rho+ln abs(sin(pi rho e^(i alpha)))
  -ln frac(1, abs(Gamma(rho e^(i(alpha plus.minus pi))))),
$
или, заменяя $ln frac(1, abs(Gamma(rho e^(i(alpha plus.minus pi)))))$ по формуле
@eq:gamma-polar-log-modulus:
$
  ln frac(1, abs(Gamma(rho e^(i alpha))))
  =ln frac(1, pi)+1/2 ln rho+ln abs(sin(pi rho e^(i alpha)))
  \ -phi_rho lr((alpha plus.minus pi))-C(rho e^(i(alpha plus.minus pi)))+1.
$
Из проведенного выше анализа ясно, что
$
  min_([-pi,pi]) phi_rho lr((alpha))=-rho(ln rho-1),
  quad "т. е." quad -phi_rho lr((alpha plus.minus pi))<=rho(ln rho-1).
$
Замечая еще, что в данном случае
$
  abs(sin(pi rho e^(i alpha)))<=op("ch")(pi rho abs(sin alpha))
  <op("ch") pi delta,
$
получаем:
$
  ln frac(1, abs(Gamma(rho e^(i alpha))))
  <rho(ln rho-1)+1/2 ln rho+C_2(delta)
$
для $z in g_delta$ и всех $rho=abs(z)$ достаточно больших. Иными словами, в
полуполосе $g_delta$ верна оценка:
$
  frac(1, abs(Gamma(rho e^(i alpha))))<C_3(delta)sqrt(rho)lr((rho/e))^rho.
$
Отсюда вытекает, что оценка @eq:reciprocal-gamma-global-growth-bound применима и
в области $g_delta$, т. е. неравенством @eq:reciprocal-gamma-global-growth-bound
можно пользоваться во всех точках плоскости без всяких ограничений, если только
$abs(z)=rho$ достаточно велико.

#source(326)
Вернемся к формуле @eq:gamma-log-periodic-remainder. Пусть $epsilon$ —
положительное число, меньшее чем $pi$; обозначим через $D_epsilon$ область
$abs(arg z)<pi-epsilon$; в этой области #eq[$
  lim_(z->infinity) integral_0^infinity frac(phi(t) dif t, (z+t)^2)=0.
$] <eq:gamma-sector-remainder-limit>

В самом деле, для сколь угодно большого $Delta>0$ можно указать такое
$R(Delta,epsilon)$, что точка $z$, принадлежащая $D_epsilon$ и лежащая вне круга
$abs(z)<R(Delta,epsilon)$, будет вместе с тем лежать и вне полуполосы $g_Delta$
(это утверждение непосредственно следует из того, что часть $g_Delta$,
находящаяся в $D_epsilon$, представляет ограниченное множество). Отсюда вытекает
по предыдущему, что
$
  abs(integral_0^infinity frac(phi(t) dif t, (z+t)^2))<pi/(8 Delta),
$
если $z in D_epsilon$ и $abs(z)>R(Delta,epsilon)$; следовательно, соотношение
@eq:gamma-sector-remainder-limit справедливо.

Вычислим, наконец, постоянное
$integral_0^infinity frac(phi(t) dif t, (1+t)^2)=c_0$. С этой целью заметим, что
по формуле @eq:gamma-opposite-argument-product
$ frac(1, Gamma(z)Gamma(-z))=-frac(z sin pi z, pi), $
откуда для $z=i y$ получаем:
$ frac(1, Gamma(i y)Gamma(-i y))=frac(y op("sh") pi y, pi). $
Но $Gamma(-i y)=overline(Gamma(i y))$ (в силу того, что $Gamma(z)$ принимает
действительные значения при $z$ действительных, как это следует, например, из
формулы @eq:gamma-weierstrass-product); поэтому полученное соотношение
записывается так:
$ frac(1, abs(Gamma(i y))^2)=frac(y op("sh") pi y, pi). $
Полагая $z=i y$, $y>0$, в формуле @eq:gamma-log-periodic-remainder и отделяя в
ней действительные части, получим:
$
  1/2 ln frac(1, abs(Gamma(i y))^2)=1/2 ln lr((frac(y op("sh") pi y, pi)))
  \ =-1+1/2 ln y+pi/2 y
  +op("Re") lr([integral_0^infinity frac(phi(t) dif t, (i y+t)^2)])-c_0,
$

#source(327)
или
$
  1/2 ln frac(e^(pi y)-e^(-pi y), e^(pi y))
  =-1+1/2 ln(2 pi)
  +op("Re") lr([integral_0^infinity frac(phi(t) dif t, (i y+t)^2)])-c_0.
$
Переходя к пределу при $y->infinity$ и замечая, что по показанному выше
$
  lim_(y->infinity)
  op("Re") lr([integral_0^infinity frac(phi(t) dif t, (i y+t)^2)])=0,
$
найдем:
$ c_0=1/2 ln(2 pi)-1. $

Окончательно формула @eq:gamma-log-periodic-remainder принимает вид #eq[$
  ln frac(1, Gamma(z))=-(z-1/2)ln z+z-1/2 ln(2 pi)
  \ +integral_0^infinity frac(phi(t) dif t, (z+t)^2)+2 pi i m(z).
$] <eq:stirling-logarithmic-formula>

Эта формула называется #defined-term[#metadata(
    none,
  )<def:stirling-formula>формулой Стирлинга].
#idx("Стирлинга формула", target: <def:stirling-formula>)
Ее можно переписать в виде #variant-eq(
  [@eq:stirling-logarithmic-formula],
  primes: 1,
)[$
  Gamma(z)=z^(z-1/2)sqrt(2 pi)
  exp lr([-z-integral_0^infinity frac(phi(t) dif t, (z+t)^2)]).
$] <eq:stirling-exact-remainder-formula>
Так как в каждой области вида $D_epsilon$ интеграл, стоящий в квадратных
скобках, стремится к нулю, то
$
  lim_(z->infinity) frac(Gamma(z), z^(z-1/2)sqrt(2 pi) dot e^(-z))=1,
  quad z in D_epsilon,
$
или, употребляя знак асимптотического равенства: #variant-eq(
  [@eq:stirling-logarithmic-formula],
  primes: 2,
)[$
  Gamma(z) tilde sqrt(2 pi) z^(z-1/2)e^(-z), quad z in D_epsilon.
$] <eq:stirling-sector-asymptotic>

Обычно именно последнюю формулу и разумеют под именем формулы Стирлинга.
Значение ее заключается в том, что она дает асимптотическое выражение для
$Gamma(z)$ через конечную комбинацию элементарных функций. В частности, при
$z=n+1$ ($n$ — натуральное) имеем $Gamma(n+1)=n!$ и, следовательно,
$ n! tilde sqrt(2 pi)(n+1)^(n+1/2)e^(-n-1), $

#source(328)
откуда, замечая, что $(n+1)^(n+1/2)=n^(n+1/2)(1+1/n)^n dot lr((1+1/n))^(1/2)
tilde e n^(n+1/2)$, получаем асимптотическое выражение для факториала
#variant-eq([@eq:stirling-logarithmic-formula], primes: 3)[$
  n! tilde sqrt(2 pi n)lr((n/e))^n.
$] <eq:stirling-factorial-asymptotic>
