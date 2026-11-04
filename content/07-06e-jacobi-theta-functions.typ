#import "main-defs.typ": (
  defined-term, eq, idx, point, source, symbolic-eq, variant-eq,
)
#import "statements.typ": properties
#import "diagrams/07-06e-jacobi-parallelograms.typ": (
  jacobi-period-parallelograms,
)
#import "diagrams/07-06e-jacobi-real-functions.typ": jacobi-real-graphs

#source(391)
#point() <pt:jacobi-elliptic-functions>
В этом пункте мы займемся построением #defined-term[эллиптических функций Якоби]
с помощью ассоциированных сигма-функций (п. @pt:weierstrass-addition-formulas).
#idx("Якоби", "эллиптические функции", target: <pt:jacobi-elliptic-functions>)

Из формулы @eq:associated-sigma-functions и свойств функции $sigma(z)$ следует,
что $sigma_j lr((z))$ $(j=1,2,3)$ суть целые функции с простыми нулями в точках
$ 2 n omega_1+2 m omega_3-omega_j quad (j=1,2,3). $
Эти нули сведены в следующую табличку:

#table(
  columns: (auto, auto, auto),
  align: center,
  table.header([$sigma_1 lr((z))$], [$sigma_2 lr((z))$], [$sigma_3 lr((z))$]),
  [$(2 n-1)omega_1+2 m omega_3$],
  [$(2 n-1)omega_1+(2 m-1)omega_3$],
  [$2 n omega_1+(2 m-1)omega_3$],
) <tab:associated-sigma-zero-lattice>

Очевидно,
$
  sigma_j lr((-z))=e^(eta_j z)frac(sigma(-z+omega_j), sigma(omega_j))
  =frac(e^(-eta_j z), sigma(omega_j))[-e^(2 eta_j z)sigma(z-omega_j)],
$
откуда в силу @eq:weierstrass-sigma-quasiperiods
$
  sigma_j lr((-z))=e^(-eta_j z)frac(sigma(z+omega_j), sigma(omega_j))
  =sigma_j lr((z)),
$
т. е. все $sigma_j lr((z))$ $(j=1,2,3)$ суть четные функции от $z$. Заметим, что
$sigma_j lr((0))=1$ $(j=1,2,3)$. Далее, с помощью
@eq:weierstrass-sigma-quasiperiods получаем следующие формулы, выражающие
характер изменения $sigma_j lr((z))$ при замене $z$ на $z+2 omega_k$:
$
  sigma_j lr((z+2 omega_k))
  =exp[-eta_j lr((z+2 omega_k))]frac(sigma(z+omega_j+2 omega_k), sigma(omega_j))
  \ =-exp[-eta_j lr((z+2 omega_k))+2 eta_k lr((z+omega_j+omega_k))]
  frac(sigma(z+omega_j), sigma(omega_j))
  \ =-exp[2 eta_k lr((z+omega_k))+2 eta_k omega_j-2 omega_k eta_j]
  sigma_j lr((z)).
$

#source(392)
Если здесь $j!=k$, то по формулам @eq:legendre-relation или
@eq:legendre-cyclic-relations
$ 2 eta_k omega_j-2 omega_k eta_j=plus.minus pi i $
и, следовательно, #eq[$
  sigma_j lr((z+2 omega_k))=e^(2 eta_k lr((z+omega_k)))sigma_j lr((z));
$] <eq:associated-sigma-distinct-half-period>
если же $j=k$, то получаем: #eq[$
  sigma_j lr((z+2 omega_j))=-e^(2 eta_j lr((z+omega_j)))sigma_j lr((z)).
$] <eq:associated-sigma-own-half-period>

Рассмотрим следующие отношения сигма-функций: #eq[$
  lambda(z)=frac(sigma(z), sigma_3 lr((z))),quad
  lambda_1 lr((z))=frac(sigma_1 lr((z)), sigma_3 lr((z))),quad
  lambda_2 lr((z))=frac(sigma_2 lr((z)), sigma_3 lr((z))).
$] <eq:jacobi-lambda-quotients>
Все эти функции являются мероморфными с одними и теми же простыми полюсами в
точках $2 n omega_1+(2 m-1)omega_3$. Нули их сведены в следующую табличку:

#table(
  columns: (auto, auto, auto),
  align: center,
  table.header([$lambda(z)$], [$lambda_1 lr((z))$], [$lambda_2 lr((z))$]),
  [$2 n omega_1+2 m omega_3$],
  [$(2 n-1)omega_1+2 m omega_3$],
  [$(2 n-1)omega_1+(2 m-1)omega_3$],
) <tab:jacobi-lambda-zeros>

Все они являются простыми. Функция $lambda(z)$ нечетная, а функции
$lambda_1 lr((z))$ и $lambda_2 lr((z))$ четные, причем
$
  lambda(0)=0,quad
  lambda' lr((0))=lim_(z->0)frac(sigma(z), z)frac(1, sigma_3 lr((z)))=1,
  quad lambda_1 lr((0))=lambda_2 lr((0))=1.
$
В силу формул @eq:weierstrass-sigma-quasiperiods,
@eq:associated-sigma-distinct-half-period и @eq:associated-sigma-own-half-period
имеем:
$
  lambda(z+2 omega_1)
  =frac(
    -exp[2 eta_1(z+omega_1)]sigma(z),
    exp[2 eta_1(z+omega_1)]sigma_3 lr((z))
  )=-lambda(z),
  \ lambda(z+2 omega_3)
  =frac(
    -exp[2 eta_3(z+omega_3)]sigma(z),
    -exp[2 eta_3(z+omega_3)]sigma_3 lr((z))
  )=lambda(z).
$
Аналогично найдем:
$
  lambda_1 lr((z+2 omega_1))=-lambda_1 lr((z)),quad
  lambda_1 lr((z+2 omega_2))=lambda_1 lr((z)),
  \ lambda_2 lr((z+2 omega_1))=lambda_2 lr((z)),quad
  lambda_2 lr((z+2 omega_3))=-lambda_2 lr((z)).
$
Отсюда следует, что наши функции являются двояко-периодическими, а
следовательно, эллиптическими с парами периодов $4 omega_1$ и $2 omega_3$ для
$lambda(z)$, $4 omega_1$ и $2 omega_2$ для $lambda_1 lr((z))$, $2 omega_1$ и
$4 omega_3$ для $lambda_2 lr((z))$.

Легко видеть, что эти пары периодов являются основными для соответствующих
функций. Проверим это для $lambda(z)$. Если $lambda(z+Omega)=lambda(z)$ и $z$
есть полюс функции $lambda(z)$: $z=2 n omega_1+(2 m-1)omega_3$,
#source(393)
то $z+Omega$ также должно быть полюсом и, следовательно,
$ z+Omega=2 n' omega_1+(2 m'-1)omega_3, $
откуда
$ Omega=2 mu omega_1+2 nu omega_3, $
где $mu$ и $nu$ — целые числа. В случае, когда $mu$ — четное число, $Omega$
является целочисленной линейной комбинацией периодов $4 omega_1$ и $2 omega_3$.
Допуская, что $mu$ — нечетное: $mu=2 mu'+1$, получаем:
$ Omega-4 mu' omega_1-2 nu omega_3=2 omega_1, $
т. е. $2 omega_1$ должно быть периодом функции $lambda(z)$. Но это противоречит
тому, что $lambda(z+2 omega_1)=-lambda(z)$. Итак, любой период $Omega$ функции
$lambda(z)$ есть целочисленная линейная комбинация периодов $4 omega_1$ и
$2 omega_3$, т. е. последние суть основные периоды функции $lambda(z)$.

На рисунке @fig:jacobi-fundamental-parallelograms изображены основные
параллелограммы периодов для $lambda(z)$, $lambda_1 lr((z))$ и
$lambda_2 lr((z))$, причем кружками отмечены нули, а крестиками — полюсы
соответствующих функций.

#figure(jacobi-period-parallelograms(), caption: [], kind: image)
<fig:jacobi-fundamental-parallelograms>

Мы видим, что все эти функции суть эллиптические функции второго порядка, как и
функция $℘(z)$. Их существенное отличие от последней состоит в том, что оба
полюса каждой из функций $lambda(z)$, $lambda_1 lr((z))$ и $lambda_2 lr((z))$ —
простые, тогда как $℘(z)$ обладает в параллелограмме периодов одним двукратным
полюсом.

Функции $lambda(z)$, $lambda_1 lr((z))$ и $lambda_2 lr((z))$ лишь несущественно
отличаются от классических эллиптических функций Якоби. Чтобы прийти к ним,
рассмотрим комплексное число $sqrt(e_1-e_3)$ $(e_j=℘(omega_j))$. Фиксируя
какое-либо значение квадратного корня (например,
$sqrt(e_1-e_3)=frac(sigma_3 lr((omega_1)), sigma(omega_1))$, см. формулу
@eq:weierstrass-square-root-sigma), введем следующие обозначения: #eq[$
  sqrt(e_1-e_3) dot z=u,quad sqrt(e_1-e_3) dot omega_1=K,
  \ sqrt(e_1-e_3) dot omega_3=i K',
$] <eq:jacobi-argument-normalization>

#source(394)
и положим: #eq[$
  op("sn") u=sqrt(e_1-e_3)lambda(z)
  =sqrt(e_1-e_3)frac(
    sigma(frac(u, sqrt(e_1-e_3))),
    sigma_3 lr((frac(u, sqrt(e_1-e_3))))
  ),
  \ op("cn") u=lambda_1 lr((z))
  =frac(
    sigma_1 lr((frac(u, sqrt(e_1-e_3)))),
    sigma_3 lr((frac(u, sqrt(e_1-e_3))))
  ),
  \ op("dn") u=lambda_2 lr((z))
  =frac(
    sigma_2 lr((frac(u, sqrt(e_1-e_3)))),
    sigma_3 lr((frac(u, sqrt(e_1-e_3))))
  ).
$] <eq:jacobi-sigma-quotients>
Эти функции и являются #defined-term[функциями Якоби]. Их названия читаются по
буквам (например, «эс эн у»). Все их свойства немедленно вытекают из свойств
функций $lambda(z)$, $lambda_1 lr((z))$, $lambda_2 lr((z))$.

На рисунке @fig:jacobi-real-functions представлены графики функций Якоби при
$z=x$ действительном (при этом $K$ и $K'$ предполагаются также действительными).

#figure(jacobi-real-graphs(), caption: [], kind: image)
<fig:jacobi-real-functions>

Перечислим простейшие свойства функций Якоби:
#properties(
  [#metadata(none)<prop:jacobi-sn-properties>$op("sn") u$ — эллиптическая
    функция второго порядка с основными периодами $4 K$ и $2 i K'$, простыми
    полюсами $2 n K+(2 m-1)i K'$ и простыми нулями $2 n K+2 m i K'$. Это —
    функция нечетная, причем $op("sn") 0=0$ и $op("sn")' 0=1$.],
  [#metadata(none)<prop:jacobi-cn-properties>$op("cn") u$ — эллиптическая
    функция второго порядка с основными периодами $4 K$ и $2 K+2 i K'$, простыми
    полюсами $2 n K+(2 m-1)i K'$ и простыми нулями $(2 n-1)K+2 m i K'$. Это —
    функция четная, причем $op("cn") 0=1$.],
  [#metadata(none)<prop:jacobi-dn-properties>$op("dn") u$ — эллиптическая
    функция второго порядка с основными периодами $2 K$ и $4 i K'$, простыми
    полюсами $2 n K+(2 m-1)i K'$ и простыми нулями $(2 n-1)K+(2 m-1)i K'$. Это —
    функция четная, причем $op("dn") 0=1$.],
)
Сравнивая формулы @eq:jacobi-sigma-quotients и
@eq:weierstrass-square-root-sigma, находим следующие выражения для функций Якоби
через функцию Вейерштрасса
#source(395)
$℘(z)$ $(z=u/sqrt(e_1-e_3))$: #variant-eq([@eq:jacobi-sigma-quotients])[$
  op("sn") u=frac(sqrt(e_1-e_3), sqrt(℘(z)-e_3)),
  \ op("cn") u=frac(sqrt(℘(z)-e_1), sqrt(℘(z)-e_3)),quad
  op("dn") u=frac(sqrt(℘(z)-e_2), sqrt(℘(z)-e_3)).
$] <eq:jacobi-weierstrass-quotients>
Отсюда сразу вытекают следующие алгебраические соотношения между функциями
Якоби: #eq[$
  op("sn")^2 u+op("cn")^2 u=1,quad
  k^2 op("sn")^2 u+op("dn")^2 u=1,
$] <eq:jacobi-algebraic-identities>
где #eq[$
  k=sqrt(frac(e_2-e_3, e_1-e_3))
$] <eq:jacobi-modulus>
— число, называемое #defined-term[модулем функций Якоби].

Из первой формулы @eq:jacobi-weierstrass-quotients получаем:
$ ℘(z)=e_3+frac(e_1-e_3, op("sn")^2 u), $
откуда
$ ℘' lr((z))=-frac(2(e_1-e_3)^(3/2)(op("sn") u)', op("sn")^3 u). $
С другой стороны, из формулы @eq:weierstrass-derivative-sigma следует:
$
  ℘' lr((z))=-2 frac(sigma_1 lr((z))sigma_2 lr((z))sigma_3 lr((z)), sigma^3(z))
  \ =-2 frac(sigma_1 lr((z)), sigma_3 lr((z)))
  frac(sigma_2 lr((z)), sigma_3 lr((z)))
  :lr([frac(sigma(z), sigma_3 lr((z)))])^3
  \ =-2 op("cn") u op("dn") u:frac(op("sn")^3 u, (e_1-e_3)^(3/2))
  =-frac(2(e_1-e_3)^(3/2)op("cn") u op("dn") u, op("sn")^3 u).
$
Сравнивая два выражения для $℘' lr((z))$, находим: #eq[$
  (op("sn") u)'=op("cn") u op("dn") u.
$] <eq:jacobi-sn-derivative>
Дифференцируя соотношения @eq:jacobi-algebraic-identities и используя формулу
@eq:jacobi-sn-derivative, получаем формулы для производных от $op("cn") u$ и
$op("dn") u$: #eq[$
  (op("cn") u)'=-op("sn") u op("dn") u,quad
  (op("dn") u)'=-k^2 op("sn") u op("cn") u.
$] <eq:jacobi-cn-dn-derivatives>
С помощью соотношений @eq:jacobi-algebraic-identities равенство
@eq:jacobi-sn-derivative может быть представлено в виде
$ (op("sn") u)'=sqrt((1-op("sn")^2 u)(1-k^2 op("sn")^2 u)), $
где следует выбирать значение корня, равное 1 при $u=0$. Отсюда заключаем, что
#eq[$
  u=integral_0^(op("sn") u)frac(dif t, sqrt((1-t^2)(1-k^2 t^2))),
$] <eq:jacobi-elliptic-integral-inverse>
#source(396)
т. е. функция $op("sn") u$ является обратной по отношению к эллиптическому
интегралу первого рода в нормальной форме Лежандра.

#point() <pt:jacobi-theta-functions>
Для числовых расчетов, в которых фигурируют эллиптические функции, важно иметь
такие аналитические их выражения, которые обладали бы быстрой сходимостью. Этому
условию отнюдь не удовлетворяют ни разложения на простейшие дроби функций $℘(z)$
и $zeta(z)$, ни разложение в бесконечное произведение функции $sigma(z)$, т. е.
аналитический аппарат, посредством которого мы выражали различные эллиптические
функции.

Однако быстро сходящиеся представления эллиптических функций все же существуют.
К ним в случае функций Якоби можно прийти, заменяя частные сигма-функций
частными некоторых периодических целых функций.

Рассмотрим вновь формулы @eq:weierstrass-sigma-quasiperiods: #eq[$
  sigma(z+2 omega_j)=-sigma(z)e^(2 eta_j lr((z+omega_j))).
$] <eq:theta-sigma-quasiperiods>
Легко указать элементарную целую функцию, которая при замене $z$ на
$z+2 omega_1$ приобретала бы такой же множитель, как и функция $sigma(z)$. В
самом деле, пусть $f(z)=exp(alpha z^2+beta z)$, где $alpha$ и $beta$ —
коэффициенты, подлежащие определению. Имеем:
$
  f(z+2 omega_j)=exp(alpha z^2+beta z)
  exp[4 alpha omega_j lr((z+omega_j))+2 beta omega_j].
$
Чтобы при $j=1$ получить нужный множитель, положим:
$ alpha=frac(eta_1, 2 omega_1) quad "и" quad beta=-frac(pi i, 2 omega_1). $
Тогда для функции
$
  phi(z)=frac(sigma(z), exp(frac(eta_1, 2 omega_1)z^2-frac(pi i, 2 omega_1)z))
  \ =sigma(z)exp(-frac(eta_1, 2 omega_1)z^2+frac(pi i, 2 omega_1)z)
$
будем иметь:
$
  phi(z+2 omega_1)=phi(z),
  \ phi(z+2 omega_3)=-phi(z)exp lr(
    [frac(2 eta_3 omega_1-2 eta_1 omega_3, omega_1)(z+omega_3)
      +frac(pi i omega_3, omega_1)]
  )
  \ =-phi(z)exp(-frac(pi i, omega_1)z)
$
(мы воспользовались формулой @eq:legendre-relation).

Положим $z/(2 omega_1)=v$ и $e^(pi i v)=s$; тогда будем иметь: #eq[$
  phi(z+2 omega_1)=phi(z),quad phi(z+2 omega_3)=-phi(z)s^(-2).
$] <eq:theta-periodic-sigma-factor>
Построенная нами функция отличается от $sigma(z)$ лишь не имеющим нулей
множителем $exp(-frac(eta_1, 2 omega_1)z^2+frac(pi i, 2 omega_1)z)$ и имеет
перед $sigma(z)$ преимущество периодичности.

#source(397)
Найдем разложение периодической функции $phi(z)$ в ряд по степеням
$e^(frac(2 pi i z, 2 omega_1))=e^(2 pi i v)=s^2$ (см.
@eq:periodic-exponential-fourier-series, где
$zeta=frac(2 pi z, omega)=frac(2 pi z, 2 omega_1)$):
$ phi(z)=sum_(-infinity)^infinity alpha_k s^(2 k); $
этот ряд сходится абсолютно и равномерно на любом замкнутом множестве, не
содержащем точек $s=0$ и $s=infinity$. Заменим здесь $z$ на $z+2 omega_3$ и
заметим, что при этом $v$ перейдет в $v+omega_3/omega_1=v+tau$, а $s^2$ — в
$s^2 e^(2 pi i tau)=s^2 q^2$. Получим:
$ phi(z+2 omega_3)=sum_(-infinity)^infinity alpha_k q^(2 k)s^(2 k), $
откуда в силу @eq:theta-periodic-sigma-factor
$
  sum_(-infinity)^infinity alpha_k q^(2 k)s^(2 k)
  =-s^(-2)sum_(-infinity)^infinity alpha_m s^(2 m).
$
Так как разложение в ряд Лорана обладает свойством единственности, то отсюда
следует, что
$ alpha_k q^(2 k)=-alpha_(k+1), $
или
$
  (-1)^(k+1)alpha_(k+1)q^(-(k+1/2)^2)
  =(-1)^k alpha_k q^(-(k-1/2)^2)
  quad (k=0,plus.minus 1,plus.minus 2,dots.c).
$
Поэтому
$ (-1)^k alpha_k q^(-(k-1/2)^2)=C, $
где $C$ — некоторое постоянное, откуда
$ alpha_k=C(-1)^k q^((k-1/2)^2) $
и, следовательно,
$
  phi(z)=C sum_(-infinity)^infinity (-1)^k q^((k-1/2)^2)s^(2 k)
  \ =C sum_(-infinity)^infinity (-1)^k q^((k-1/2)^2)e^(2 pi i k v)
  \ =C e^(pi i v)sum_(-infinity)^infinity
  (-1)^k q^((k-1/2)^2)e^((2 k-1)pi i v).
$

#source(398)
Функция $i sum_(-infinity)^infinity (-1)^k q^((k-1/2)^2)e^((2 k-1)pi i v)$
представляет одну из #defined-term[#metadata(
    none,
  )<def:jacobi-theta-functions>тета-функций Якоби]\; она обозначается через
$theta.alt_1 lr((v))$. Итак, #eq[$
  theta.alt_1 lr((v))
  =i sum_(-infinity)^infinity (-1)^k q^((k-1/2)^2)e^((2 k-1)pi i v)
  \ =2 sum_0^infinity (-1)^m q^((m+1/2)^2)sin((2 m+1)pi v).
$] <eq:jacobi-theta-one-series>
#idx("Тета-функции Якоби", target: <def:jacobi-theta-functions>)
#idx("Якоби", "тета-функции", target: <def:jacobi-theta-functions>)
Следовательно,
$
  phi(z)=sigma(z)exp(-frac(eta_1, 2 omega_1)z^2+frac(pi i, 2 omega_1)z)
  =-C i exp(frac(pi i z, 2 omega_1))theta.alt_1 lr((v))
$
и
$ sigma(z)=-C i exp(frac(eta_1 z^2, 2 omega_1))theta.alt_1 lr((v)). $
Чтобы определить здесь значение постоянной $C$, разделим обе части на
$z=2 omega_1 v$ и перейдем к пределу при $z->0$. Получим:
$
  1=-C i lim frac(theta.alt_1 lr((v)), 2 omega_1 v)
  =-frac(C i, 2 omega_1)theta.alt'_1 lr((0)),
$
или
$ -C i=frac(2 omega_1, theta.alt'_1 lr((0))). $
Следовательно, #eq[$
  sigma(z)=2 omega_1 exp(frac(eta_1, 2 omega_1)z^2)
  frac(theta.alt_1 lr((v)), theta.alt'_1 lr((0)))
$] <eq:sigma-theta-one>
— формула, позволяющая вывести все свойства функции $theta.alt_1 lr((v))$ из
соответствующих свойств функции $sigma(z)$.

Отсюда или непосредственно из @eq:jacobi-theta-one-series заключаем, что
$theta.alt_1 lr((v))$ — целая нечетная функция с периодом 2. Так как
$q=e^(pi i tau)$ и $op("Im") tau=op("Im")(omega_3/omega_1)>0$, то $abs(q)<1$, и,
следовательно, разложение @eq:jacobi-theta-one-series, каждый член которого
содержит множитель $q^((k-1/2)^2)$, обладает чрезвычайно быстрой сходимостью. В
наличии подобного разложения и состоит решающее преимущество тета-функций Якоби
перед сигма-функциями Вейерштрасса.

Так как все нули функции $sigma(z)$ простые и имеют вид
$z=2 n omega_1+2 m omega_3$, то из формулы @eq:sigma-theta-one заключаем, что
все нули функции $theta.alt_1 lr((v))$ — также простые и содержатся в формуле
$
  v=n+m tau quad (tau=omega_3/omega_1; quad m,n=0,plus.minus 1,plus.minus
    2,dots.c).
$

#source(399)
Подобно тому как функция $theta.alt_1 lr((v))$ связана с функцией $sigma(z)$,
три другие тета-функции Якоби связаны с функциями $sigma_j lr((z))$ $(j=1,2,3)$.
Имеем, с помощью формулы @eq:sigma-theta-one:
$
  sigma_j lr((z))=e^(-eta_j z)frac(sigma(z+omega_j), sigma(omega_j))
  \ =frac(2 omega_1, sigma(omega_j)theta.alt'_1 lr((0)))
  exp lr(
    (frac(eta_1, 2 omega_1)z^2
      +frac(2 eta_1 omega_j-2 omega_1 eta_j, 2 omega_1)z
      +frac(eta_1 omega_j^2, 2 omega_1))
  )theta.alt_1 lr((v+frac(omega_j, 2 omega_1))),
$
откуда
$
  sigma_1 lr((z))=C_1 e^(frac(eta_1, 2 omega_1)z^2)
  theta.alt_1 lr((v+1/2)),
  \ sigma_2 lr((z))=C_2 e^(frac(eta_1, 2 omega_1)z^2)
  dot e^(pi i v)theta.alt_1 lr((v+1/2+tau/2)),
  \ sigma_3 lr((z))=C_3 e^(frac(eta_1, 2 omega_1)z^2)
  e^(pi i v)theta.alt_1 lr((v+tau/2)).
$
Из разложения @eq:jacobi-theta-one-series выводим: #eq[$
  theta.alt_1 lr((v+1/2))
  =sum_(-infinity)^infinity q^((k-1/2)^2)e^((2 k-1)pi i v),
  \ theta.alt_1 lr((v+1/2+tau/2))
  =sum_(-infinity)^infinity q^((k-1/2)^2)e^((2 k-1)pi i v)
  e^((2 k-1)pi i tau/2)
  \ =q^(-1/4)e^(-pi i v)sum_(-infinity)^infinity q^(k^2)e^(2 k pi i v),
  \ theta.alt_1 lr((v+tau/2))
  =i sum_(-infinity)^infinity (-1)^k q^((k-1/2)^2)e^((2 k-1)pi i v)
  e^((2 k-1)pi i tau/2)
  \ =i q^(-1/4)e^(-pi i v)
  sum_(-infinity)^infinity (-1)^k q^(k^2)e^(2 k pi i v).
$] <eq:jacobi-theta-one-half-shifts-series>

Положим #eq[$
  theta.alt_2 lr((v))
  =sum_(-infinity)^infinity q^((k-1/2)^2)e^((2 k-1)pi i v)
  =2 sum_0^infinity q^((m+1/2)^2)cos((2 m+1)pi v),
  \ theta.alt_3 lr((v))=sum_(-infinity)^infinity q^(k^2)e^(2 k pi i v)
  =1+2 sum_1^infinity q^(m^2)cos(2 m pi v),
  \ theta.alt_4 lr((v))
  =sum_(-infinity)^infinity (-1)^k q^(k^2)e^(2 k pi i v)
  =1+2 sum_1^infinity (-1)^m q^(m^2)cos(2 m pi v).
$] <eq:jacobi-even-theta-series>

#source(400)
Это — остальные три тета-функции Якоби. Из сравнения формул
@eq:jacobi-theta-one-half-shifts-series и @eq:jacobi-even-theta-series вытекает,
что #eq[$
  theta.alt_1 lr((v+1/2))=theta.alt_2 lr((v)),
  \ theta.alt_1 lr((v+1/2+tau/2))
  =q^(-1/4)e^(-pi i v)theta.alt_3 lr((v)),
  \ theta.alt_1 lr((v+tau/2))=i q^(-1/4)e^(-pi i v)theta.alt_4 lr((v)).
$] <eq:jacobi-theta-one-half-shifts>
Поэтому для функций $sigma_j lr((z))$ находим следующие выражения:
$
  sigma_1 lr((z))=C_1 e^(frac(eta_1, 2 omega_1)z^2)theta.alt_2 lr((v)),
  \ sigma_2 lr((z))=C'_2 e^(frac(eta_1, 2 omega_1)z^2)theta.alt_3 lr((v)),
  \ sigma_3 lr((z))=C'_3 e^(frac(eta_1, 2 omega_1)z^2)theta.alt_4 lr((v)).
$
Положим здесь $z=0$ (и, следовательно, $v=0$). Получим:
$
  1=C_1 theta.alt_2 lr((0)),quad 1=C'_2 theta.alt_3 lr((0)),
  quad 1=C'_3 theta.alt_4 lr((0)),
$
поэтому #eq[$
  sigma_j lr((z))=exp(frac(eta_1, 2 omega_1)z^2)
  frac(theta.alt_(j+1) lr((v)), theta.alt_(j+1) lr((0)))
  quad (j=1,2,3).
$] <eq:associated-sigma-theta>

Из разложений @eq:jacobi-theta-one-series и @eq:jacobi-even-theta-series легко
вывести формулы, аналогичные @eq:jacobi-theta-one-half-shifts, выражающие
изменения $theta.alt_j lr((v))$ $(j=1,2,3,4)$ при замене $v$ на $v+1/2$,
$v+tau/2$, $v+1/2+tau/2$, $v+1$, $v+tau$, $v+1+tau$. Предоставляя выкладки
читателю, мы сведем их результаты в следующую табличку:

#symbolic-eq("*")[
  #table(
    columns: (auto, auto, auto, auto, auto, auto, auto),
    align: center,
    table.header(
      [$v$],
      [$v+1/2$],
      [$v+tau/2$],
      [$v+1/2+tau/2$],
      [$v+1$],
      [$v+tau$],
      [$v+1+tau$],
    ),
    [$theta.alt_1$],
    [$theta.alt_2$],
    [$i M theta.alt_4$],
    [$M theta.alt_3$],
    [$-theta.alt_1$],
    [$-N theta.alt_1$],
    [$N theta.alt_1$],

    [$theta.alt_2$],
    [$-theta.alt_1$],
    [$M theta.alt_3$],
    [$-i M theta.alt_4$],
    [$-theta.alt_2$],
    [$N theta.alt_2$],
    [$-N theta.alt_2$],

    [$theta.alt_3$],
    [$theta.alt_4$],
    [$M theta.alt_2$],
    [$i M theta.alt_1$],
    [$theta.alt_3$],
    [$N theta.alt_3$],
    [$N theta.alt_3$],

    [$theta.alt_4$],
    [$theta.alt_3$],
    [$i M theta.alt_1$],
    [$M theta.alt_2$],
    [$theta.alt_4$],
    [$-N theta.alt_4$],
    [$-N theta.alt_4$],
  )
] <eq:jacobi-theta-shifts>

Здесь положено: $M=q^(-1/4)e^(-pi i v)$, $N=q^(-1)e^(-2 pi i v)$.

Сведем еще в одну табличку нули этих функций. Из формулы
@eq:jacobi-theta-one-half-shifts следует, что $theta.alt_2 lr((v))$,
$theta.alt_3 lr((v))$ и $theta.alt_4 lr((v))$ имеют простые нули, получающиеся
из нулей функции $theta.alt_1 lr((v))$ путем вычитания $1/2$,
#source(401)
$1/2+tau/2$ и $tau/2$ соответственно. Поэтому приходим к следующей табличке:

#table(
  columns: (auto, auto, auto, auto),
  align: center,
  table.header(
    [$theta.alt_1 lr((v))$],
    [$theta.alt_2 lr((v))$],
    [$theta.alt_3 lr((v))$],
    [$theta.alt_4 lr((v))$],
  ),
  [$n+m tau$], [$n-1/2+m tau$], [$(n-1/2)+(m-1/2)tau$], [$n+(m-1/2)tau$],
) <tab:jacobi-theta-zeros>

Отметим, что функции $theta.alt_2 lr((v))$, $theta.alt_3 lr((v))$ и
$theta.alt_4 lr((v))$ — четные, как это следует из формул
@eq:jacobi-even-theta-series.
