#import "main-defs.typ": defined-term, eq, idx, point, source

= Целые и мероморфные функции <ch:entire-meromorphic-functions>

== Рост целой функции. Порядок и тип <sec:entire-growth-order-type>

#source(247)
#point() <pt:entire-growth-order-type>
Целая функция по определению — однозначная аналитическая во всей плоскости
функция. Она представляется всюду сходящимся степенным рядом

#eq[$ f(z)=a_0+a_1 z+dots.c+a_n z^n+dots.c, $] <eq:entire-taylor-series>

где в силу формулы Коши—Адамара

#eq[$ lim_(n->infinity) root(n, abs(a_n))=0. $]
<eq:entire-taylor-root-limit>

В бесконечно удаленной точке целая функция может быть правильной, тогда $f(z)$
обращается в постоянную, может иметь полюс некоторого порядка $k>=1$ — тогда
$f(z)$ обращается в многочлен степени $k$ и, наконец, может иметь существенно
особую точку. В последнем случае она называется целой трансцендентной функцией.
Примерами целых трансцендентных функций являются показательная функция $e^z$,
тригонометрические функции $sin z$ и $cos z$ и др.

Мы будем здесь заниматься преимущественно целыми трансцендентными функциями.
Важнейшей характеристикой таких функций служит
#defined-term[#metadata(none)<def:entire-maximum-modulus>максимум модуля]
#idx("Максимум модуля целой функции", target: <def:entire-maximum-modulus>)

$ M(r)=max_(abs(z)=r) abs(f(z)). $

Это — возрастающая функция от $r$, удовлетворяющая в силу теоремы Лиувилля
условию

#eq[$ lim_(r->infinity) M(r)=infinity. $] <eq:entire-maximum-divergence>

Легко видеть, что $M(r)$ (для целой трансцендентной функции) растет быстрее, чем
степень $r$ с любым фиксированным показателем.

Более того, справедливо соотношение

#eq[$ lim_(r->infinity) (ln M(r))/(ln r)=infinity. $]
<eq:entire-superpolynomial-growth>

#source(248)
В самом деле, если допустить, что

$ limits(underline(lim))_(r->infinity) (ln M(r))/(ln r)=mu<infinity, $

то тогда для любого конечного $mu'>mu$ найдется такая последовательность
$lr({r_n})$, сходящаяся к бесконечности, что для каждого $r_n$ будет выполняться
неравенство

$ ln M(r_n)<mu' ln r_n, quad "или" quad M(r_n)<r_n^(mu'). $

Поэтому для коэффициентов ряда @eq:entire-taylor-series получаем в силу
неравенств Коши

$ abs(a_k)<=M(r_n)/r_n^k<r_n^(mu'-k). $

Так как $r_n$ можно взять здесь сколь угодно большим, то отсюда следует, что все
коэффициенты ряда Тейлора, для которых $k>mu'>mu$, равны нулю и, следовательно,
$f(z)$ есть многочлен степени не выше, чем $[mu]$ ($[mu]$ — целая часть $mu$).

Из доказанного следует, что степенная функция $r^mu$ непосредственно непригодна
для оценки роста целой трансцендентной функции. Поэтому прибегают к наиболее
простой из быстро растущих функций, а именно, к показательной.

Если существует положительное число $mu$ такое, что при всех достаточно больших
$r$ выполняется неравенство

#eq[$ M(r)<e^(r^mu), $] <eq:entire-finite-order-bound>

то целая функция $f(z)$ называется функцией #defined-term[#metadata(
    none,
  )<def:finite-order-entire-function>конечного порядка]#idx(
  "Конечного порядка функция",
  target: <def:finite-order-entire-function>,
)#idx(
  "Функция",
  "конечного порядка",
  target: <def:finite-order-entire-function>,
). В противном случае, т.~е. если для любого $mu>0$ существуют сколь угодно
большие значения $r$, для которых $M(r)$ превосходит $e^(r^mu)$, целая функция
называется функцией #defined-term[#metadata(
    none,
  )<def:infinite-order-entire-function>бесконечного порядка]#idx(
  "Бесконечного порядка функция",
  target: <def:infinite-order-entire-function>,
)#idx(
  "Функция",
  "бесконечного порядка",
  target: <def:infinite-order-entire-function>,
).

Простейшим примером функции конечного порядка может служить $e^z$, функции
бесконечного порядка — $e^(e^z)$.

Остановимся на функциях конечного порядка. Рассмотрим нижнюю грань тех значений
$mu$, для которых неравенство @eq:entire-finite-order-bound может иметь место,
начиная с достаточно больших $r>r(mu)$.

Эта нижняя грань называется
#defined-term[#metadata(none)<def:entire-function-order>порядком]
#idx("Порядок целой функции", target: <def:entire-function-order>)
#idx("Целая функция", "порядок", target: <def:entire-function-order>)
(подразумевается — порядком роста) целой функции и обозначается через $rho$.

Итак,

$ rho=inf mu>=0. $

Для функций бесконечного порядка полагают $rho=infinity$. В силу определения для
любого $epsilon>0$ неравенство вида

#eq[$ M(r)<e^(r^(rho+epsilon)) $] <eq:entire-order-upper-bound>

#source(249)
должно выполняться при $r>R(epsilon)$; с другой стороны, существуют сколь угодно
большие значения $r$: $r_1,r_2,dots.c,r_n,dots.c$, удовлетворяющие неравенству

#eq[$ M(r_n)>e^(r_n^(rho-epsilon)). $] <eq:entire-order-lower-sequence>

Из неравенств @eq:entire-order-upper-bound и @eq:entire-order-lower-sequence
следует, что

$ (ln ln M(r))/(ln r)<rho+epsilon quad "при" quad r>R(epsilon) $

и

$ (ln ln M(r_n))/(ln r_n)>rho-epsilon $

для сколь угодно больших $r_n$. Поэтому

#eq[$ rho=limits(overline(lim))_(r->infinity) (ln ln M(r))/(ln r). $]
<eq:entire-order-logarithmic>

Эта формула может служить для определения порядка целой функции.

Если $f(z)$ имеет конечный порядок $rho$ и существует положительное число $K$
такое, что

#eq[$ M(r)<e^(K r^rho), $] <eq:entire-finite-type-bound>

то говорят, что $f(z)$ есть функция #defined-term[#metadata(
    none,
  )<def:finite-type-entire-function>конечного типа]#idx(
  "Конечного типа функция",
  target: <def:finite-type-entire-function>,
)#idx("Функция", "конечного типа", target: <def:finite-type-entire-function>). В
противном случае, т.~е. если для любого $K>0$ существуют сколь угодно большие
значения $r$, для которых $M(r)$ превосходит $e^(K r^rho)$, целая функция
порядка $rho$ называется функцией
#defined-term[#metadata(none)<def:infinite-type-entire-function>бесконечного]
(или максимального) типа#idx(
  "Бесконечного типа функция",
  target: <def:infinite-type-entire-function>,
)#idx(
  "Функция",
  "бесконечного типа",
  target: <def:infinite-type-entire-function>,
)#idx(
  "Максимального типа функция",
  target: <def:infinite-type-entire-function>,
)#idx(
  "Функции",
  "максимального типа",
  target: <def:infinite-type-entire-function>,
).

Остановимся на функциях конечного типа. Нижняя грань тех значений $K$, для
которых неравенство @eq:entire-finite-type-bound выполняется при достаточно
больших $r$, называется типом целой функции и обозначается через $sigma$. Итак,

$ sigma=inf K>=0. $

Среди функций конечного типа различают функции #defined-term[#metadata(
    none,
  )<def:normal-type-entire-function>нормального типа]#idx(
  "Нормального типа функция",
  target: <def:normal-type-entire-function>,
)
#idx("Функция", "нормального типа", target: <def:normal-type-entire-function>)
($sigma>0$) и функции #defined-term[#metadata(
    none,
  )<def:minimal-type-entire-function>минимального типа]#idx(
  "Минимального типа функция",
  target: <def:minimal-type-entire-function>,
)
#idx("Функция", "минимального типа", target: <def:minimal-type-entire-function>)
($sigma=0$).

Для функций максимального типа полагают $sigma=infinity$. В силу определения для
любого $epsilon>0$ неравенство вида

#eq[$ M(r)<e^((sigma+epsilon) r^rho) $] <eq:entire-type-upper-bound>

должно выполняться при $r>R(epsilon)$; с другой стороны, существуют сколь угодно
большие значения $r$: $r_1,r_2,dots.c,r_n,dots.c$, удовлетворяющие неравенству

#eq[$ M(r_n)>e^((sigma-epsilon) r_n^rho). $]
<eq:entire-type-lower-sequence>

#source(250)
Из неравенств @eq:entire-type-upper-bound и @eq:entire-type-lower-sequence
следует, что

$ (ln M(r))/r^rho<sigma+epsilon quad "при" quad r>R(epsilon) $

и $(ln M(r_n))/r_n^rho>sigma-epsilon$ для сколь угодно больших $r_n$. Поэтому

#eq[$ sigma=limits(overline(lim))_(r->infinity) (ln M(r))/r^rho. $]
<eq:entire-type-logarithmic>

Эта формула может служить для определения типа целой функции.

Очевидно, $e^z$ — целая функция порядка $rho=1$ и типа $sigma=1$. Для
$sin z=(e^(i z)-e^(-i z))/(2i)$ имеем:

$ abs(op("sh") y)<=abs(sin z)<=sqrt(op("sh")^2 y+sin^2 x)<=op("ch") y. $

Поэтому

$
  (e^r-1)/2<op("sh") r<=M(r)=max_(abs(z)=r) abs(sin z)
  <=op("ch") r=(e^r+e^(-r))/2<(e^r+1)/2,
$

откуда $rho=1$ и $sigma=1$. Те же значения $rho$ и $sigma$ получаем для $cos z$.

#point() <pt:entire-order-type-coefficients>
Выразим порядок и тип целой функции через коэффициенты степенного ряда
@eq:entire-taylor-series. Допустим, что $f(z)$ — функция конечного порядка.
Тогда имеем при $r>R=R(K,mu)$:

#eq[$ M(r)<e^(K r^mu), $] <eq:entire-coefficient-growth-bound>

где $mu>rho$, а для функции положительного порядка $rho$ и конечного типа
$sigma$: $mu=rho$ и $K>sigma$. Следовательно, в силу неравенств Коши для
коэффициентов степенного ряда

$ abs(a_n)<=M(r)/r^n<e^(K r^mu)/r^n quad "при" quad r>R. $

Функция $e^(K r^mu)/r^n$, как показывает простая выкладка, с приравниванием нулю
логарифмической производной, имеет минимум при $r=(n/(mu K))^(1/mu)$; минимум
этот равен $(e mu K/n)^(n/mu)$. Выбирая $N=N(K,mu)$ так, чтобы
$(n/(mu K))^(1/mu)$ превышало $R(K,mu)$ при $n>N$, получим:

#eq[$ abs(a_n)<(e mu K/n)^(n/mu) quad "при" quad n>N. $]
<eq:entire-coefficient-estimate>

#source(251)
Итак, неравенства @eq:entire-coefficient-estimate являются следствием
неравенства @eq:entire-coefficient-growth-bound. Замечая, что для целой функции
$root(n, abs(a_n))->0$ при $n->infinity$ и, следовательно,
$ln frac(1, root(n, abs(a_n)))->+infinity$, получаем сначала из
@eq:entire-coefficient-estimate

#eq[$
  mu>(ln n)/(ln frac(1, root(n, abs(a_n))))
  +(ln frac(1, e mu K))/(ln frac(1, root(n, abs(a_n))))
$]
<eq:entire-coefficient-log-bound>

и далее:

$
  mu>=limits(overline(lim))_(n->infinity)
  (ln n)/(ln frac(1, root(n, abs(a_n)))).
$

Так как в качестве $mu$ можно брать любое число, превосходящее $rho$, то отсюда
вытекает:

#eq[$
  rho>=limits(overline(lim))_(n->infinity)
  (ln n)/(ln frac(1, root(n, abs(a_n)))).
$]
<eq:entire-coefficient-order-lower-bound>

Итак, для функций конечного порядка $rho$ величина

#eq[$
  limits(overline(lim))_(n->infinity)
  (ln n)/(ln frac(1, root(n, abs(a_n))))=alpha
$]
<eq:entire-coefficient-order-limsup>

является также конечной и не превосходит $rho$.

Допустим далее, что $f(z)$ — функция положительного порядка $rho$ и конечного
типа $sigma$. Тогда в неравенстве @eq:entire-coefficient-growth-bound можно
положить $mu=rho$ и в качестве $K$ брать любое число, большее чем $sigma$. При
этих значениях $mu$ и $K$ получаем из @eq:entire-coefficient-estimate

$ n^(1/rho) root(n, abs(a_n))<(e rho K)^(1/rho), $

откуда

$
  limits(overline(lim))_(n->infinity) n^(1/rho) root(n, abs(a_n))
  <=(e rho K)^(1/rho).
$

Так как в правой части вместо $K$ может быть любое число, большее чем $sigma$,
получаем:

#eq[$
  (e rho sigma)^(1/rho)>=limits(overline(lim))_(n->infinity)
  n^(1/rho) root(n, abs(a_n)).
$] <eq:entire-coefficient-type-lower-bound>

#source(252)
Итак, для функции конечного положительного порядка $rho$ и конечного типа
$sigma$ величина

#eq[$
  limits(overline(lim))_(n->infinity)
  n^(1/rho) root(n, abs(a_n))=beta
$] <eq:entire-coefficient-type-limsup>

является также конечной и не превосходит $(e rho sigma)^(1/rho)$.

Мы покажем сейчас, что знаки неравенства в соотношениях
@eq:entire-coefficient-order-lower-bound и
@eq:entire-coefficient-type-lower-bound фактически не имеют места, так что
всегда

$ alpha=rho, $

а при $rho>0$ также

$ beta=(e rho sigma)^(1/rho). $

Предположим, не делая никаких допущений о функции $f(z)$, что для некоторых $mu$
и $K$ выполняются неравенства @eq:entire-coefficient-estimate. Тогда

$ root(n, abs(a_n))<(e mu K/n)^(1/mu) quad (n>N), $

откуда следует, что $lim_(n->infinity) root(n, abs(a_n))=0$, т.~е. $f(z)$ —
целая функция. В силу того же неравенства имеем для любого $r>0$ и $n>N$:

$ root(n, abs(a_n) r^n)<(e mu K/n)^(1/mu) r. $

Правая часть этого неравенства при $n>[2^mu e mu K r^mu]=n(r)$ имеет значение
меньшее, чем $1/2$. Выбирая число $R=R(mu,K)>1$ столь большим, чтобы при $r>R$
выполнялось неравенство $n(r)=[2^mu e mu K r^mu]>N=N(K,mu)$, мы можем
утверждать, что для всех таких значений $r$ и для $n>n(r)$ будут выполняться
неравенства:

$ root(n, abs(a_n) r^n)<1/2, quad "т. е." quad abs(a_n) r^n<1/2^n. $

Пользуясь этим, оценим сверху $M(r)$. Имеем:

$
  M(r)=max_(abs(z)=r) abs(f(z))=max_(abs(z)=r) abs(sum_0^infinity a_n z^n)
  <=sum_0^infinity abs(a_n) r^n
  \ =sum_0^(n(r)) abs(a_n) r^n+sum_(n(r)+1)^infinity abs(a_n) r^n
$

и, следовательно, при $r>R$

$
  M(r)<sum_0^(n(r)) abs(a_n) r^n+sum_(n(r)+1)^infinity 1/2^n
  <sum_0^(n(r)) abs(a_n) r^n+1.
$

#source(253)
Но

$
  sum_0^(n(r)) abs(a_n) r^n
  =sum_0^N abs(a_n) r^n+sum_(N+1)^(n(r)) abs(a_n) r^n
  \ <r^N sum_0^N abs(a_n)+[n(r)-N]
  max_(n=N+1,dots.c,n(r)) abs(a_n) r^n;
$

так как $max_(N+1<=n<=n(r)) abs(a_n) r^n<=max_(N+1<=n) abs(a_n) r^n$, то,
опираясь на неравенство @eq:entire-coefficient-estimate, справедливое при
$n>=N+1$, получаем:

$
  max_(N+1<=n<=n(r)) abs(a_n) r^n
  <=max_(N+1<=n) (e mu K/n)^(n/mu) r^n
  <=max_(1<=n) (e mu K/n)^(n/mu) r^n.
$

Легко находим, что $max_(1<=n) (e mu K/n)^(n/mu) r^n$ достигается при
$n=mu K r^mu$ и равен $e^(K r^mu)$; следовательно,

$ max_(N+1<=n<=n(r)) abs(a_n) r^n<e^(K r^mu), $

и так как $1<e^(K r^mu)$, то

$
  M(r)<r^N sum_0^N abs(a_n)+[n(r)+1-N]e^(K r^mu)
  \ <r^N sum_0^N abs(a_n)+(2^mu e mu K r^mu+1-N)e^(K r^mu)
  \ =e^(K r^mu) lr(
    (2^mu e mu K r^mu+1-N
      +r^N e^(-K r^mu) sum_0^N abs(a_n))
  ).
$

Очевидно, что для любого $epsilon>0$ выражение в скобках будет меньше чем
$e^(epsilon r^mu)$ при $r$ достаточно большом. Итак,

#eq[$ M(r)<e^((K+epsilon)r^mu) quad "при" quad r>R' lr((epsilon))>R. $]
<eq:entire-coefficient-growth-converse>

Мы нашли, что из неравенств для коэффициентов @eq:entire-coefficient-estimate
вытекает как следствие неравенство @eq:entire-coefficient-growth-converse для
максимума модуля функции.

Пусть теперь коэффициенты степенного ряда @eq:entire-taylor-series таковы, что
величина $alpha$ @eq:entire-coefficient-order-limsup имеет конечное значение.
Тогда для любого $mu>alpha$ имеем при $n>n(mu)$:

$ (ln n)/(ln frac(1, root(n, abs(a_n))))<mu, $

#source(254)
или

$ abs(a_n)<(1/n)^(n/mu). $

Мы получили неравенство типа @eq:entire-coefficient-estimate, в котором
$e mu K=1$, т.~е. $K=1/(e mu)$. Следовательно, по доказанному максимум модуля
функции $f(z)$ удовлетворяет при $r>R' lr((epsilon))$ неравенству

$ M(r)<e^((1/(e mu)+epsilon)r^mu). $

Отсюда следует, что порядок $rho$ функции $f(z)$ не превосходит $mu$, и так как
$mu$ представляет любое число, большее $alpha$, то

$ rho<=alpha. $

В соединении с ранее полученным соотношением $rho>=alpha$ (см.
@eq:entire-coefficient-order-lower-bound) это дает:

#eq[$
  rho=alpha=limits(overline(lim))_(n->infinity)
  (ln n)/(ln frac(1, root(n, abs(a_n)))).
$] <eq:entire-order-coefficients>

Мы получили выражение для порядка целой функции через коэффициенты степенного
ряда. Мы обнаружили, в частности, что если одно из чисел $alpha$ и $rho$
конечно, то и другое также конечно; отсюда следует, что в случае, когда одно из
них бесконечно, другое также должно быть бесконечным. Иными словами, соотношение
@eq:entire-order-coefficients справедливо также и для функций бесконечного
порядка.

Допустим теперь, что для коэффициентов степенного ряда величина $alpha$ конечна
и положительна (и, следовательно, $f(z)$ имеет конечный положительный порядок
$rho=alpha$), а также конечна величина $beta$
@eq:entire-coefficient-type-limsup. Представляя $beta$ в виде
$(e rho sigma')^(1/rho)$, т.~е. полагая $sigma'=beta^rho/(e rho)$, будем иметь
для любого $K>sigma'$ при $n>n(K)$:

$ n^(1/rho) root(n, abs(a_n))<(e rho K)^(1/rho), $

или

$ abs(a_n)<(e rho K/n)^(n/rho). $

Это — неравенство типа @eq:entire-coefficient-estimate при $mu=rho$; по
доказанному отсюда следует для $M(r)$ неравенство вида
@eq:entire-coefficient-growth-converse

$ M(r)<e^((K+epsilon)r^rho), quad r>R' lr((epsilon)). $

#source(255)
Так как порядок функции $f(z)$ есть $rho$, то из последнего неравенства
вытекает, что тип $sigma$ функции $f(z)$ конечен и удовлетворяет соотношению

$ sigma<=K, $

или, замечая, что $K$ есть любое число, большее чем $sigma'$:

$ sigma<=sigma'=beta^rho/(e rho), $

т.~е.

$ (sigma e rho)^(1/rho)<=beta. $

Выше (формула @eq:entire-coefficient-type-lower-bound) было доказано, что
$(sigma e rho)^(1/rho)>=beta$, следовательно,

#eq[$
  (sigma e rho)^(1/rho)=beta=limits(overline(lim))_(n->infinity)
  n^(1/rho) root(n, abs(a_n)).
$] <eq:entire-type-coefficients>

Мы получили выражение для типа целой функции через коэффициенты степенного ряда
(и через ее порядок $rho$, который, в свою очередь, выражается через
коэффициенты).

Из изложенного выше следует, что формула @eq:entire-type-coefficients
справедлива также и для функций конечного положительного порядка, но
бесконечного (максимального) типа.

Заметим, что если для целой функции $f(z)$ допустить только, что конечной
является величина

#eq[$
  limits(overline(lim))_(n->infinity)
  n^(1/mu) root(n, abs(a_n))=beta,
$] <eq:entire-general-coefficient-growth>

где $mu$ — некоторое положительное число, относительно которого не
предполагается, что это порядок функции, как не предполагается и того, что
$f(z)$ есть функция конечного порядка, то отсюда будет следовать, что либо
$f(z)$ есть функция порядка $mu$ и типа $beta^mu/(e mu)$, либо $f(z)$ — функция
порядка ниже $mu$.

В самом деле, из сделанного предположения вытекает, что для любого $beta'>beta$
при $n>N'$ выполняется неравенство

$ n^(1/mu) root(n, abs(a_n))<beta' $

или

$ abs(a_n)<(beta'^mu/n)^(n/mu). $

#source(256)
Это — неравенство типа @eq:entire-coefficient-estimate при $e mu K=beta'^mu$; из
него для $M(r)$ вытекает неравенство типа
@eq:entire-coefficient-growth-converse

$ M(r)<exp lr([lr((beta'^mu/(e mu)+epsilon))r^mu]) $

и, следовательно, порядок $rho$ функции $f(z)$ не выше $mu$. Если он равен $mu$,
то из соотношения @eq:entire-general-coefficient-growth следует, как выше было
показано, что тип $sigma$ функции $f(z)$ есть $beta^mu/(e mu)$.

Простейшими из целых трансцендентных функций являются функции
#defined-term[#metadata(
    none,
  )<def:exponential-type-entire-function>экспоненциального типа]#idx(
  "Экспоненциального типа функция",
  target: <def:exponential-type-entire-function>,
)#idx(
  "Функция",
  "экспоненциального типа",
  target: <def:exponential-type-entire-function>,
). Так называются функции первого порядка и конечного типа, а также функции
порядка ниже первого. Из сделанного только что замечания следует, что функции
экспоненциального типа вполне определяются требованием

$ limits(overline(lim))_(n->infinity) n root(n, abs(a_n))=beta<infinity. $

А именно соответствующие функции будут либо первого порядка и типа
$sigma=beta/e$, либо порядка ниже первого.

С помощью формул @eq:entire-order-coefficients и @eq:entire-type-coefficients
легко привести пример целой функции произвольного порядка $rho$ и типа $sigma$.
Так, полагая $a_n=(e rho sigma/n)^(n/rho)$ $(n>=1)$, где $rho>0$ и $sigma>0$,
получаем следующий пример целой функции порядка $rho$ и типа $sigma$:

$ f(z)=sum_1^infinity (e rho sigma/n)^(n/rho) z^n. $

Для функции нулевого порядка, как это следует из формулы
@eq:entire-order-coefficients, должно выполняться условие

$ lim_(n->infinity) (ln n)/(ln frac(1, root(n, abs(a_n))))=0. $

Отсюда вытекает, что достаточно принять

$ abs(a_n)=1/n^(n/epsilon_n), $

где $epsilon_n$ — произвольная последовательность положительных чисел,
сходящаяся к нулю. Например, функцией нулевого порядка будет

#source(257)
любая функция вида

$ f(z)=sum_(n=1)^infinity z^n/n^(n^(1+delta)) quad (delta>0). $

Наконец, чтобы получить пример функции бесконечного порядка, достаточно
подчинить числа $abs(a_n)$ условию

$ lim_(n->infinity) (ln n)/(ln frac(1, root(n, abs(a_n))))=infinity, $

т.~е. принять

$ abs(a_n)=1/n^(alpha_n dot n), $

где $alpha_n$ — последовательность положительных чисел, сходящаяся к нулю,
однако не слишком быстро (так, чтобы выполнялось необходимое условие

$
  lim_(n->infinity) root(n, abs(a_n))
  =lim_(n->infinity) frac(1, n^(alpha_n))=0,
$

т.~е. чтобы $lim_(n->infinity) alpha_n ln n=infinity$). Например, можно положить
$alpha_n=frac(1, (ln n)^(1-delta))$ $(0<delta<1)$. Тогда получим функцию

$ f(z)=sum_1^infinity z^n/(exp lr([n lr((ln n))^delta])). $
<ex:entire-infinite-order-series>

#point() <pt:entire-sector-growth>
Функция $M(r)$, определяя рост целой функции $f(z)$ во всей плоскости, не дает
никаких сведений о том, как функция будет вести себя в той или иной
неограниченной области, в частности в некотором угле с вершиной в начале
координат.

Рассмотрим, например, показательную функцию $e^z$ $(rho=1,sigma=1)$. Так как
$abs(e^z)=e^x=e^(r cos theta.alt)$, то в каждом угле вида
$-pi/2+epsilon<theta.alt<pi/2-epsilon$ $(epsilon>0)$ модуль функции
удовлетворяет условию
$e^r>=abs(e^z)>e^(r sin epsilon)$
<eq:entire-exponential-right-sector>
и, следовательно, стремится к бесконечности при $r->infinity$. В углах вида
$pi/2+epsilon<theta.alt<(3pi)/2-epsilon$ $(epsilon>0)$ имеем:
$abs(e^z)<e^(-r sin epsilon)$, и следовательно, $e^z$ стремится к нулю при
$r->infinity$. Итак, в этом примере существует два угла, каждый раствора $pi$
(правая и левая полуплоскости) таких, что в углах, лежащих вместе со сторонами
внутри одного из них, функция стремится к $infinity$, а внутри другого — к 0.

#source(258)
Аналогичный пример более общего характера представляет функция $f(z)=e^(P(z))$,
где $P(z)$ — многочлен степени $n$:

$ P(z)=a_0+a_1 z+dots.c+a_n z^n quad (a_n!=0,n>=1). $

Полагая $a_k=sigma_k e^(i alpha_k)$ и $z=r e^(i theta.alt)$, получаем:

$
  abs(f(z))=abs(exp lr([sum_0^n sigma_k r^k e^(i(alpha_k+k theta.alt))]))
  \ =exp lr([sum_0^n sigma_k r^k cos(alpha_k+k theta.alt)])
  \ =exp lr(
    {sigma_n r^n lr(
        [cos(alpha_n+n theta.alt)
          +sum_0^(n-1) (sigma_k cos(alpha_k+k theta.alt))/(sigma_n r^(n-k))]
      )}
  ).
$

Сумма $sum_0^(n-1) (sigma_k cos(alpha_k+k theta.alt))/(sigma_n r^(n-k))$
стремится к нулю при $r->infinity$; следовательно, величина внутри квадратных
скобок для любого $epsilon>0$ будет при достаточно больших значениях $r$
$(r>R(epsilon))$ меньше чем $1+epsilon$. Поэтому
$abs(f(z))<e^((1+epsilon)sigma_n r^n)$, если $r>R(epsilon)$.

С другой стороны, полагая $theta.alt=-alpha_n/n$, получим
$cos(alpha_n+n theta.alt)=1$ и, следовательно, при тех же значениях $r$ величина
в квадратной скобке будет больше чем $1-epsilon$. Поэтому

$
  abs(f lr((r e^(-i alpha_n/n))))>e^((1-epsilon)sigma_n r^n),
  quad "если" quad r>R(epsilon).
$

Из сопоставления этих неравенств заключаем, что

$ e^((1-epsilon)sigma_n r^n)<M(r)<e^((1+epsilon)sigma_n r^n), $

если $r>R(epsilon)$ и, следовательно, $f(z)$ есть функция целого порядка $n$ и
типа $sigma_n$.

Разделим плоскость на $2n$ равных углов: $g_0,g_1,dots.c,g_(2n-1)$ с общей
вершиной в начале координат, выбирая в качестве $g_j$ угол
$-alpha_n/n+(2j-1)pi/(2n)<theta.alt< -alpha_n/n+(2j+1)pi/(2n)$
$(j=0,1,dots.c,2n-1)$, и возьмем внутри $g_j$ угол $gamma_j$ меньшего раствора:

$
  -alpha_n/n+(2j-1)pi/(2n)+epsilon/n<theta.alt
  < -alpha_n/n+(2j+1)pi/(2n)-epsilon/n,
$

где $0<epsilon<pi/2$. Тогда для точек угла $gamma_j$ будем иметь:

$ j pi-pi/2+epsilon<alpha_n+n theta.alt<j pi+pi/2-epsilon $

и, следовательно,

$ abs(cos(alpha_n+n theta.alt))>sin epsilon, $

#source(259)
причем, если $j$ — четное, то $cos(alpha_n+n theta.alt)>sin epsilon$, а если $j$
— нечетное, то

$ cos(alpha_n+n theta.alt)< -sin epsilon. $

Представим $abs(f(z))$ для $z in g_j$ в виде

$
  abs(f(z))=exp lr(
    {sigma_n cos(alpha_n+n theta.alt)r^n lr(
        [1
          +sum_0^(n-1) (sigma_k cos(alpha_k+k theta.alt))
          /(sigma_n cos(alpha_n+n theta.alt)r^(n-k))]
      )}
  ).
$

Величина
$abs(
  sum_0^(n-1) (sigma_k cos(alpha_k+k theta.alt))
  /(sigma_n cos(alpha_n+n theta.alt)r^(n-k))
)
<=frac(1, sin epsilon) sum_0^(n-1) sigma_k/(sigma_n r^(n-k))$
<eq:entire-sector-remainder-estimate>
может быть сделана меньше, чем $epsilon$ при $r>R(epsilon)$. Следовательно, для
$j$ четного и $r>R(epsilon)$ будем иметь:

$
  #[#metadata(none)<def:exponential-sector-growth-estimates>]
  abs(f(z))>exp lr([sigma_n sin epsilon r^n lr((1-epsilon))]),
$

т.~е. $f(z)$ стремится к $infinity$ внутри углов $gamma_j$ с четными индексами.
Для $j$ нечетного и $r>R(epsilon)$ имеем:

$ abs(f(z))<exp lr([-sigma_n sin epsilon r^n lr((1-epsilon))]), $

т.~е. $f(z)$ стремится к 0 внутри углов $gamma_j$ с нечетными индексами.

Мы видим, что для функции $e^(P(z))$ существует $2n$ равных углов $g_j$ раствора
$pi/n$ каждый $(j=0,1,dots.c,2n-1)$ с общей вершиной в начале координат таких,
что в углах, лежащих вместе со сторонами внутри $g_j$, функция стремится к
$infinity$, если $j$ — четное число, и к 0, если $j$ — нечетное число.

Ценные сведения о поведении целой функции конечного порядка внутри угла, если
известно ее поведение на сторонах этого угла, дает теорема Фрагмена—Линделёфа
(п.~@pt:phragmen-lindelof гл.~@ch:harmonic-hydromechanics). Применительно к
целым функциям из нее вытекает следующее предложение.

#emph[#metadata(none)<thm:entire-sector-phragmen-lindelof>Если $f(z)$ — целая
  функция порядка не выше $rho$, ограниченная по модулю на сторонах некоторого
  угла $g$ раствора $pi alpha$ с вершиной в начале координат:

  $ abs(f(z))<=C italic("на сторонах угла") g, $

  и если $alpha<1/rho$, то модуль $abs(f(z))$ ограничен той же постоянной $C$ и
  внутри угла.]

Из теоремы @thm:phragmen-lindelof-sector п.~@pt:phragmen-lindelof главы
@ch:harmonic-hydromechanics следует, что для функции порядка $rho$ и
минимального типа сформулированное предложение справедливо и тогда, когда
$alpha=1/rho$. В самом деле, условие

$ lim_(r->infinity) (ln M(r))/(r^(1/alpha))=0, $

#source(260)
выражающее, что порядок $f(z)$ либо меньше $1/alpha$, либо равен $1/alpha$, но
тогда тип $f(z)$ равен нулю (см. формулу @eq:entire-type-logarithmic), является
частным случаем условия @prop:phragmen-sharp-growth теоремы
@thm:phragmen-lindelof-sector п.~@pt:phragmen-lindelof главы
@ch:harmonic-hydromechanics.

Из теоремы Фрагмена—Линделёфа следует, что если из начала координат проведена
система лучей, делящая плоскость на углы раствора не большего $pi/rho$ каждый
$(rho>=1/2)$, то по крайней мере на одном из этих лучей целая трансцендентная
функция $f(z)$ порядка ниже $rho$ должна быть неограниченной по модулю. Допуская
противное, мы по доказанной теореме нашли бы, что функция ограничена в каждом из
углов между соседними лучами и, следовательно, ограничена по модулю во всей
плоскости, что невозможно, если $f(z)!=op("const")$.

В качестве примера рассмотрим функцию $e^(P(z))$, где $P(z)$ — многочлен степени
$n$. Здесь $rho=n$, и если мы проведем систему лучей, делящую плоскость на углы
раствора, меньшего $pi/n$, то по крайней мере по одному лучу этой системы
попадет внутрь каждого из углов $g_j$ с четными номерами, в которых $e^(P(z))$
стремится к бесконечности при $z->infinity$.

Для функции $f(z)!=op("const")$ порядка $rho<1/2$ или порядка $rho=1/2$ и
минимального типа заключаем на основании предыдущего, что она должна быть
неограниченной на каждом луче, выходящем из начала координат. Для функций
порядка $1/2$ и типа $sigma>0$ это утверждение уже не имеет места, как
показывает пример функции $f(z)=sin(sigma sqrt(z))/sqrt(z)$, стремящейся к нулю
при $z$ стремящемся к бесконечности по положительной части действительной оси.

Вообще, теорема Фрагмена—Линделёфа перестает быть справедливой, если для углов
раствора $pi/rho$ рассматривать функции порядка, равного $rho$ (не минимального
типа). Так, в случае, когда $f(z)=sin z$, где $rho=1$, функция ограничена на
всей действительной оси, которую можно рассматривать как стороны каждого из двух
углов раствора $pi/rho=pi$, а именно, верхней и нижней полуплоскости. Однако
модуль $abs(sin z)$ не является ограниченным ни в верхней, ни в нижней
полуплоскости.
