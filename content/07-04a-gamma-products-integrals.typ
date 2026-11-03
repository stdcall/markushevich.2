#import "main-defs.typ": defined-term, eq, idx, point, source, variant-eq
#import "bibliography-style.typ": bib-description
#import "diagrams/07-04a-gamma-reliefs.typ": (
  gamma-relief, reciprocal-gamma-relief,
)
#import "diagrams/07-04a-hankel-contour.typ": hankel-contour

== Гамма-функция <sec:gamma-function>

#source(307)
#point() <pt:gamma-function-product>
#defined-term[#metadata(none)<def:gamma-function>Гамма-функция] $Gamma(z)$
является наиболее простой и наиболее важной из бесконечного множества
мероморфных функций, посредством которых понятие факториала $n!$
распространяется на случай произвольных комплексных $z$. В силу исторических
причин эта функция, введенная в науку Эйлером, определяется так, что значение
$n!$ получается при $z=n+1$, то есть $Gamma(n+1)=n!$. Следовательно, характерное
для факториала соотношение
$ n dot (n-1)! = n! $
записывается для гамма-функции так:
$ n Gamma(n)=Gamma(n+1). $
#idx("Гамма-функция", target: <def:gamma-function>)

#source(308)
Кроме того, для $Gamma(1)$ мы должны иметь:
$ Gamma(1)=0! = 1. $
Займемся построением этой функции, потребовав прежде всего, чтобы она
удовлетворяла соотношению
$ z Gamma(z)=Gamma(z+1) $
при всех комплексных $z$. Итак, мы будем отправляться в определении
гамма-функции от функционального уравнения #eq[$
  z f(z)=f(z+1), quad f(1)=1.
$] <eq:gamma-functional-equation>

Однако это условие еще недостаточно для полного определения функции. В самом
деле, если $f_0(z)$ — какая-либо мероморфная функция, для которой
$ z f_0(z)=f_0(z+1), quad f_0(1)=1, $
то для отношения $phi(z)=frac(f(z), f_0 lr((z)))$ получаем:
$ phi(z)=phi(z+1), quad phi(1)=1 $
т.~е. $phi(z)$ — мероморфная функция с периодом 1, обращающаяся в 1 при $z=1$.

Беря такую функцию произвольно, мы представим любую из функций $f(z)$,
удовлетворяющих @eq:gamma-functional-equation, в виде
$ f(z)=phi(z) f_0(z). $

Применим соотношение @eq:gamma-functional-equation к значениям
$z,z+1,dots.c,z+n-1$ ($n$ — натуральное число) и перемножим полученные
равенства; найдем: #eq[$
  z(z+1) dots.c (z+n-1)f(z)=f(z+n).
$] <eq:gamma-recurrence-product>
Отсюда при $z=1$ получим: #eq[$ f(n+1)=n!, $] <eq:gamma-factorial-values>
т.~е. в точках $z=2,3,dots.c,n+1,dots.c$ значения $f(z)$ совпадают со значениями
факториалов: $1!,2!,dots.c,n!,dots.c$ (это верно и для $z=1$, так как
$f(1)=1=0!$). Заставляя $z$ в соотношении @eq:gamma-recurrence-product
стремиться к $-(n-1)=-m$ ($m=0,1,2,dots.c$), получим: #eq[$
  lim_(z -> -m)(z+m)f(z)=f(1)/((-1)^m m!)=((-1)^m)/(m!).
$] <eq:gamma-pole-residues>
Следовательно, $f(z)$ должна иметь простые полюсы во всех точках $z=-m$
($m=0,1,2,dots.c$) с вычетами, равными $(-1)^m/(m!)$.

#source(309)
Подчиним $f(z)$ дополнительному условию #eq[$
  f(z) "не имеет полюсов, отличных от" z=-m
  \ (m=0,1,2,dots.c), "и не имеет нулей"
$] <eq:gamma-zero-free-pole-condition>
Если некоторая функция $f_0(z)$ удовлетворяет двум условиям
@eq:gamma-functional-equation и @eq:gamma-zero-free-pole-condition, то функция
$(op("tg")(i+2 pi z))/(op("tg") i) f_0(z)$, например, удовлетворяет
@eq:gamma-functional-equation, но не удовлетворяет
@eq:gamma-zero-free-pole-condition, так как она имеет бесконечное множество
мнимых нулей и полюсов. Однако наряду с $f_0(z)$ тем же условиям
@eq:gamma-functional-equation и @eq:gamma-zero-free-pole-condition удовлетворяет
каждая функция вида $phi(z) f_0(z)$, где $phi(z)$ — целая функция с периодом 1,
обращающаяся в 1 в точке $z=1$ и не имеющая нигде нулей.

Итак, известный произвол в построении гамма-функции еще остается и после
введения условия @eq:gamma-zero-free-pole-condition. Пользуясь этим условием, мы
можем утверждать, однако, что функция #eq[$
  F(z)=1/f(z)
$] <eq:gamma-reciprocal-definition>
является целой с простыми нулями в точках $z=-m$ ($m=0,1,2,dots.c$), причем
других нулей, кроме указанных, она не имеет.

Поэтому ее можно представить в следующем виде: #eq[$
  F(z)=e^(g(z)) z product_1^infinity lr((1+z/m)) e^(-z/m),
$] <eq:gamma-reciprocal-general-product>
где $g(z)$ — целая функция (при выборе множителей $e^(-z/m)$, обеспечивающих
сходимость произведения, мы пользуемся тем, что ряд $sum_1^infinity 1/m^2$
сходится). Следовательно, каждая мероморфная функция $f(z)$, удовлетворяющая
условиям @eq:gamma-functional-equation и @eq:gamma-zero-free-pole-condition,
должна иметь вид: #eq[$
  f(z)=e^(-g(z)) 1/(z product_1^infinity lr((1+z/m)) e^(-z/m)).
$] <eq:gamma-general-product>

Очевидно, она удовлетворяет условию @eq:gamma-zero-free-pole-condition при любом
выборе целой функции $g(z)$. Чтобы исследовать условие
@eq:gamma-functional-equation, #source(310)представим формулу
@eq:gamma-general-product в виде #eq[$
  f(z)=lim_(n -> infinity)
  e^(-g(z))/(z product_1^n lr((1+z/m)) e^(-z/m))
  \ =lim_(n -> infinity)
  (n! exp lr([-g(z)+sum_1^n z/m]))/(z(z+1) dots.c (z+n)).
$] <eq:gamma-general-euler-limit>
Полагая для краткости
$
  (n! exp lr([-g(z)+sum_1^n z/m]))/(z(z+1) dots.c (z+n))=f_n lr((z)),
$
получим:
$
  (z f(z))/(f(z+1))=lim_(n -> infinity)(z f_n lr((z)))/(f_n lr((z+1)))
  \ =lim_(n -> infinity)(z+n+1)
  exp lr([-g(z)+g(z+1)-sum_1^n 1/m])=
  \ =lim_(n -> infinity)lr((1+(z+1)/n))
  exp lr([-g(z)+g(z+1)-lr((sum_1^n 1/m-ln n))])=
  \ =exp lr({-g(z)+g(z+1)-C})
$
Здесь $C$ обозначает известную
#defined-term[#metadata(none)<def:euler-mascheroni-constant>постоянную Эйлера]
$
  C=lim_(n -> infinity)lr((sum_1^n 1/m-ln n))=0,5772 dots.c
  #footnote[См. #bib-description("Fikhtengolts1966b"), п.367.].
$
#idx("Эйлера", "постоянная", target: <def:euler-mascheroni-constant>)

Итак, мы удовлетворим функциональному уравнению @eq:gamma-functional-equation,
если подчиним целую функцию $g(z)$ условию
$ g(z+1)-g(z)=C+2 k pi i quad (k "— целое число"). $
Кроме того, условие $f(1)=1$ дает:
$
  1=lim_(n -> infinity)f_n lr((1))
  =lim_(n -> infinity)
  (exp lr([-g(1)+sum_1^n 1/m-ln n]))/(1+1/n)
  =exp(-g(1)+C),
$ <eq:gamma-normalization-limit>

#source(311)
#figure(gamma-relief(), caption: [], kind: image) <fig:gamma-modulus-relief>

#source(312)
откуда
$ g(1)=C+2 l pi i quad (l "— целое число"). $
Простейшей из целых функций, удовлетворяющих найденным условиям, является целая
линейная функция
$ g_0(z)=C z. $
Мы завершим определение гамма-функции, если произведем именно этот наиболее
простой выбор функции $g(z)$. Обозначая

#figure(reciprocal-gamma-relief(), caption: [], kind: image)
<fig:reciprocal-gamma-modulus-relief>

гамма-функцию через $Gamma(z)$, будем иметь по формуле
@eq:gamma-general-product: #variant-eq(
  [@eq:gamma-general-euler-limit],
  primes: 1,
)[$
  Gamma(z)=e^(-C z) 1/(z product_1^infinity lr((1+z/m)) e^(-z/m)).
$] <eq:gamma-weierstrass-product>
Для целой функции $1/Gamma(z)$ получим: #eq[$
  1/Gamma(z)=e^(C z) z product_1^infinity lr((1+z/m)) e^(-z/m).
$] <eq:reciprocal-gamma-weierstrass-product>

#source(313)
Так как здесь показатель $tau$ сходимости последовательности нулей равен 1 и
степень многочлена $C z$ также равна 1, то по
@thm:borel-order-factorization[теореме] п.~@pt:entire-function-genus порядок
этой функции равен 1.

Наглядное представление о поведении функций $Gamma(z)$ и $1/Gamma(z)$ дают
рельефы этих функций, изображенные на рисунках @fig:gamma-modulus-relief и
@fig:reciprocal-gamma-modulus-relief#footnote[Рисунки заимствованы из
  #bib-description("JahnkeEmdeUndated").]. Из формулы
@eq:reciprocal-gamma-weierstrass-product следует важное соотношение, связывающее
$Gamma(z)$ и $sin pi z$: #eq[$
  1/(Gamma(z) Gamma(-z))=-z^2 product_1^infinity lr((1-z^2/m^2))
  \ =-z/pi dot lr([pi z product_1^infinity lr((1-(pi^2 z^2)/(m^2 pi^2)))])
  \ =-(z sin pi z)/pi,
$] <eq:gamma-opposite-argument-product>
или
$ 1/(Gamma(z)lr([-z Gamma(-z)]))=(sin pi z)/pi. $
Но по формуле @eq:gamma-functional-equation $-z Gamma(-z)=Gamma(1-z)$, поэтому
$ 1/(Gamma(z) Gamma(1-z))=(sin pi z)/pi, $
или #variant-eq([@eq:gamma-opposite-argument-product], primes: 1)[$
  Gamma(z) Gamma(1-z)=pi/(sin pi z).
$] <eq:gamma-reflection-formula>
Отсюда, в частности, получаем:
$ lr([Gamma(1/2)])^2=pi, $
и так как по формуле @eq:gamma-weierstrass-product $Gamma(1/2)>0$, то #eq[$
  Gamma(1/2)=sqrt(pi).
$] <eq:gamma-half-value>
Формула @eq:gamma-general-euler-limit при $g(z)=C z$ дает следующее
представление для гамма-функции:
$
  Gamma(z)=lim_(n -> infinity)
  (n! exp lr({lr((sum_1^n 1/m-C))z}))/(z(z+1) dots.c (z+n))
  \ =lim_(n -> infinity)
  (n! exp lr({lr([lr((sum_1^n 1/m-ln n-C))+ln n])z}))
  /(z(z+1) dots.c (z+n))
$
и так как $lim_(n -> infinity)lr((sum_1^n 1/m-ln n-C))=0$, а $exp(z ln n)=n^z$,
то #eq[$
  Gamma(z)=lim_(n -> infinity)(n! n^z)/(z(z+1) dots.c (z+n)).
$] <eq:gamma-euler-limit>

#source(314)
Эта формула была получена впервые Эйлером и поэтому должна называться его именем
(в учебниках она обычно фигурирует под именем Гаусса).
#idx("Гаусса формула", target: <eq:gamma-euler-limit>)
#idx("Эйлера", "формула", target: <eq:gamma-euler-limit>)

#point() <pt:gamma-integral-representations>
В этом пункте мы дадим важнейшие интегральные представления для гамма-функции.
Прежде всего докажем, что при $op("Re") z>0$ имеет место формула
#eq[$ Gamma(z)=integral_0^infinity e^(-t) t^(z-1) dif t, $]
<eq:gamma-euler-integral>
где интегрирование производится вдоль положительной части действительной оси.
Эта формула также принадлежит Эйлеру (эйлеров интеграл второго рода).
#idx("Эйлеров интеграл", target: <eq:gamma-euler-integral>)

Рассмотрим интеграл
#eq[$ F(z)=integral_0^infinity e^(-t) t^(z-1) dif t, $]
<eq:gamma-euler-integral-auxiliary>
где $t^(z-1)$ обозначает $exp[(z-1)ln t]$. Вследствие того, что
$ abs(e^(-t)t^(z-1))=e^(-t) dot t^(x-1), $
интеграл этот абсолютно сходится для каждого $z$, принадлежащего области
$D:x=op("Re")z>0$. При этом функция $integral_0^infinity e^(-t)t^(x-1) dif t$
равномерно ограничена внутри области $D$, т.~е. на каждом ограниченном и
замкнутом множестве точек этой области. Отсюда и из того, что $e^(-t)t^(z-1)$
является целой функцией от $z$ при каждом $t$, $0<t<infinity$, заключаем по
п.~@pt:vitali-convergence-theorem гл.~@ch:series-residues-inverse (т.~I), что
$F(z)$ есть аналитическая функция в полуплоскости $D$. Прежде чем доказывать
равенство @eq:gamma-euler-integral, докажем вспомогательное соотношение #eq[$
  Gamma(z)=lim_(n -> infinity)
  integral_0^n lr((1-t/n))^n t^(z-1) dif t.
$] <eq:gamma-finite-euler-integral-limit>
Производя замену переменной интеграции $t=n tau$ в интеграле
$ F_n lr((z))=integral_0^n lr((1-t/n))^n t^(z-1) dif t, $
получим:
$ F_n lr((z))=n^z integral_0^1 (1-tau)^n tau^(z-1) dif tau $
#source(315)или после $n$-кратного интегрирования по частям:
$
  F_n lr((z))=(n! n^z)/(z(z+1) dots.c (z+n-1))
  integral_0^1 tau^(z+n-1) dif tau
  =(n! n^z)/(z(z+1) dots.c (z+n)).
$
Но отсюда вытекает, что формула @eq:gamma-finite-euler-integral-limit совпадает
с формулой @eq:gamma-euler-limit (при $op("Re")z>0$) и, следовательно,
справедлива. Теперь остается доказать, что
$ F(z)=lim_(n -> infinity)F_n lr((z)), quad z in D $
или что #eq[$
  lim_(n -> infinity)
  integral_0^n lr([e^(-t)-lr((1-t/n))^n]) t^(z-1) dif t=0,
  quad z in D
$] <eq:gamma-euler-integral-error-limit>
(так как $F(z)=lim_(n -> infinity)integral_0^n e^(-t)t^(z-1) dif t$).

Замечая, что при $abs(t)<n$:
$ 1+t/n<=e^(t/n)<=1/(1-t/n), $
получим:
$ lr((1+t/n))^n<=e^t quad "и" quad lr((1-t/n))^n<=e^(-t); $
следовательно,
$
  0<=e^(-t)-lr((1-t/n))^n
  =e^(-t)lr([1-e^t lr((1-t/n))^n])
  <=e^(-t)lr([1-lr((1-t^2/n^2))^n])=
  \ =e^(-t)t^2/n^2
  lr([1+lr((1-t^2/n^2))+dots.c+lr((1-t^2/n^2))^(n-1)])
  <=(t^2 e^(-t))/n.
$
Поэтому
$
  abs(integral_0^n lr([e^(-t)-lr((1-t/n))^n]) t^(z-1) dif t)
  <1/n integral_0^n e^(-t)t^(x+1) dif t
  <1/n integral_0^infinity e^(-t)t^(x+1) dif t,
$
откуда и вытекает @eq:gamma-euler-integral-error-limit. Итак, соотношение
@eq:gamma-euler-integral доказано.

Представим формулу @eq:gamma-euler-integral в следующем виде: #eq[$
  Gamma(z)=integral_0^1 e^(-t)t^(z-1) dif t
  +integral_1^infinity e^(-t)t^(z-1) dif t, quad op("Re")z>0.
$] <eq:gamma-euler-integral-split>

#source(316)
Заменяя в первом из интегралов правой части функцию $e^(-t)$ ее разложением в
степенной ряд и интегрируя почленно, получим: #eq[$
  phi(z)=integral_0^1 e^(-t)t^(z-1) dif t
  =sum_0^infinity ((-1)^n)/(n!) integral_0^1 t^(n+z-1) dif t
  \ =sum_0^infinity ((-1)^n)/(n!(n+z)).
$] <eq:gamma-pole-part-integral-series>
Мы установили эту формулу при $op("Re")z>0$. Но получившийся ряд сходится
абсолютно и равномерно в каждой ограниченной области, исключая из нее точки
$0,-1,-2,dots.c$. Поэтому он представляет функцию $phi(z)$, однозначную и
аналитическую во всей конечной плоскости, исключая точки $0,-1,-2,dots.c$, в
которых $phi(z)$ имеет простые полюсы. Следовательно, $phi(z)$ — мероморфная
функция. Очевидно, вычет $phi(z)$ относительно полюса $-m$ есть $(-1)^m/(m!)$,
т.~е. совпадает с вычетом $Gamma(z)$ относительно того же полюса. Следовательно,
разность $Gamma(z)-phi(z)$ есть целая функция. Из формулы
@eq:gamma-euler-integral-split вытекает, что в области $D$ эта разность
представляется интегралом $integral_1^infinity e^(-t)t^(z-1) dif t$. Но этот
интеграл, как легко видеть, абсолютно сходится при любом $z$ и представляет
целую функцию во всей конечной плоскости. Итак, при любом $z$ имеем: #eq[$
  Gamma(z)=sum_0^infinity ((-1)^n)/(n!(z+n))
  +integral_1^infinity e^(-t)t^(z-1) dif t.
$] <eq:gamma-partial-fraction-expansion>

Переход от формулы @eq:gamma-euler-integral-split к формуле
@eq:gamma-partial-fraction-expansion основан на замене интегрального выражения
мероморфной функции $phi(z)$, сходящегося только в полуплоскости $D$, ее
разложением на простейшие дроби, сходящимся во всей плоскости. Очевидно, формула
@eq:gamma-partial-fraction-expansion _представляет разложение на простейшие
дроби функции_ $Gamma(z)$.

Выведем еще одно интегральное представление для $Gamma(z)$. Обозначим через $G$
область, границей которой является отрицательная часть действительной оси
(включая в нее точку $z=0$), и рассмотрим интеграл
#eq[$ psi_n lr((z))=integral_(gamma_n^((epsilon))) e^t t^(-z) dif t, $]
<eq:reciprocal-gamma-finite-hankel-integral>
#metadata(none)<def:hankel-path>
где контур $gamma_n$ состоит из отрезка отрицательной полуоси $-n<=t<=-epsilon$
($epsilon>0$), из окружности $abs(t)=epsilon$, пробегаемой против часовой
стрелки, и, наконец, из того же отрезка отрицательной оси, пробегаемого в
направлении от точки $t=-epsilon$ к точке $t=-n$.

#source(317)
Мы отличаем при этом отрезок $-n<=t<=-epsilon$, когда он встречается в первый
раз, от того же отрезка, встречающегося второй раз, рассматривая его то как
нижний, то как верхний край разреза вдоль отрицательной полуоси. Определяя
функцию $t^(-z)$ в области $G$ по формуле $t^(-z)=exp(-z ln t)$, мы полагаем в
точках нижнего края разреза $t^(-z)=exp(-z ln abs(t)+i pi z)$, а в точках
верхнего края разреза $t^(-z)=exp(-z ln abs(t)-i pi z)$.

При этих условиях формула @eq:reciprocal-gamma-finite-hankel-integral определяет
функцию, однозначную и аналитическую во всей конечной плоскости, т.~е. целую.
Очевидно, последовательность $lr({psi_n lr((z))})$ равномерно сходится в каждой
ограниченной области плоскости, так как при $abs(z)<R$ имеем:
$
  abs(psi_(n+p) lr((z))-psi_n lr((z)))<=
  lr(
    | mat(
      delim: #none, align: #left,
      display(integral_(-(n+p))^(-n) exp(t-z ln abs(t)+i pi z) dif t);
      display(-integral_(-(n+p))^(-n) exp(t-z ln abs(t)-i pi z) dif t)
    ) |
  )
  \ <=2 integral_(-(n+p))^(-n) exp(t-x ln abs(t)+pi abs(y)) dif t=
  \ =2 integral_n^(n+p) e^(-t)t^(-x)e^(pi abs(y)) dif t
  \ <2 e^(pi R) integral_n^(n+p) e^(-t)t^R dif t,
$
откуда и вытекает равномерная сходимость этой последовательности. Поэтому
$lim_(n -> infinity)psi_n lr((z))=psi(z)$ есть целая функция, представляемая
несобственным интегралом
#eq[$ psi(z)=integral_(gamma^((epsilon))) e^t t^(-z) dif t, $]
<eq:reciprocal-gamma-hankel-auxiliary>
где $gamma^((epsilon))$ состоит из полупрямой $-infinity<t<=-epsilon$,
окружности $abs(t)=epsilon$ и еще раз той же полупрямой, пробегаемой в обратном
направлении.

Убедимся в том, что $psi(z)$ не зависит от $epsilon$; в самом деле, разность
интегралов @eq:reciprocal-gamma-hankel-auxiliary, взятых вдоль
$gamma^((epsilon))$ и $gamma^((eta))$ ($epsilon>eta>0$), выражается интегралом
$integral e^t t^(-z) dif t$, взятым вдоль замкнутого контура, состоящего из двух
окружностей $abs(t)=epsilon$ и $abs(t)=eta$ и дважды пробегаемого отрезка
$-epsilon<=t<=-eta$, соединяющего их точки. В силу интегральной теоремы Коши
этот интеграл равен нулю (достаточно представить интеграл в виде суммы двух
интегралов, взятых вдоль полуколец, на которые рассматриваемый контур делится
положительной частью действительной оси, и затем приложить теорему к каждому
полукольцу в отдельности). Отсюда следует, что интеграл
@eq:reciprocal-gamma-hankel-auxiliary не зависит от $epsilon$.

#source(318)
#metadata(none)<def:hankel-small-circle-estimate>
Пусть теперь $x<1$ и $t=epsilon e^(i phi)$, где $epsilon<1$; заставим $epsilon$
стремиться к нулю. Так как
$abs(e^t t^(-z))=exp lr((epsilon cos phi+x ln 1/epsilon+phi y))
<epsilon^(-x)e^(1+pi abs(y))$, то
$
  abs(integral_(abs(t)=epsilon) e^t t^(-z) dif t)
  <2 pi epsilon^(1-x)e^(1+pi abs(y))->0 quad "при" epsilon->0.
$
Следовательно, $psi(z)$ при $op("Re")z<1$ можно представить в виде
$ psi(z)=integral_(gamma^((0))) e^t t^(-z) dif t, $
где $gamma^((0))$ есть отрицательная часть действительной оси, пробегаемая
дважды во взаимно противоположных направлениях. Точнее говоря,
$
  psi(z)=integral_(-infinity)^0 exp(t-z ln abs(t)+z pi i) dif t
  -integral_(-infinity)^0 exp(t-z ln abs(t)-z pi i) dif t=
  \ =e^(z pi i)integral_0^infinity e^(-t)t^(-z) dif t
  -e^(-z pi i)integral_0^infinity e^(-t)t^(-z) dif t
  \ =(e^(z pi i)-e^(-z pi i))
  integral_0^infinity e^(-t)t^((1-z)-1) dif t.
$
Так как при $op("Re")z<1$ имеем: $op("Re")(1-z)>0$, то по формуле
@eq:gamma-euler-integral интеграл $integral_0^infinity e^(-t)t^((1-z)-1) dif t$
равен $Gamma(1-z)$.

Следовательно,
$ psi(z)=2 i sin pi z Gamma(1-z); $
по формуле @eq:gamma-reflection-formula это соотношение можно переписать в виде
$ 1/Gamma(z)=psi(z)/(2 pi i). $

Последняя формула доказана нами только для $op("Re")z<1$; но так как обе функции
$1/Gamma(z)$ и $psi(z)/(2 pi i)$ являются целыми, это равенство должно иметь
место во всей конечной плоскости. Заменяя $psi(z)$ интегральным представлением
@eq:reciprocal-gamma-hankel-auxiliary, также справедливым при всех значениях
$z$, найдем:
#eq[$ 1/Gamma(z)=1/(2 pi i)integral_(gamma^((epsilon))) e^t t^(-z) dif t. $]
<eq:reciprocal-gamma-hankel-integral>
Заменяя здесь $z$ через $1-z$ и пользуясь формулой @eq:gamma-reflection-formula,
получим: #eq[$
  Gamma(z)=1/(2 i sin pi z)integral_(gamma^((epsilon))) e^t t^(z-1) dif t.
$] <eq:gamma-hankel-integral>

#source(319)
#metadata(none)<def:tilted-hankel-path>
Заметим, что для любого $alpha$, $pi/2<alpha<pi$, контур $gamma^((epsilon))$
можно заменить контуром $gamma^((epsilon))lr((alpha))$, состоящим из
прямолинейного луча $arg t=-alpha$, $abs(t)>=epsilon$, дуги окружности
$abs(t)=epsilon$, определяемой условием $abs(arg t)<=alpha$, и из симметричного
с первым относительно действительной оси прямолинейного луча $arg t=alpha$,
$abs(t)>=epsilon$.

#figure(
  hankel-contour(),
  caption: [],
  kind: image,
) <fig:hankel-contour-deformation>

Проверим это для формулы @eq:reciprocal-gamma-hankel-integral. Интеграл
$1/(2 pi i)integral e^t t^(-z) dif t$, взятый вдоль каждого из двух замкнутых
контуров $Gamma'_R$ и $Gamma''_R$, имеющих вид криволинейных прямоугольников
(рис.~@fig:hankel-contour-deformation), равен нулю. С другой стороны интегралы
$1/(2 pi i)integral e^t t^(-z) dif t$, взятые вдоль каждой из двух дуг $C'_R$ и
$C''_R$ окружности $abs(t)=R$, входящих в состав $Gamma'_R$ и $Gamma''_R$,
стремятся к нулю при $R->infinity$, так как на этих дугах имеем:
$
  abs(e^t t^(-z))=exp(R cos theta-x ln R+y theta)
  \ <=exp[-R cos(pi-alpha)-x ln R+2 pi abs(y)].
$
Переходя к пределу при $R->infinity$ в соотношениях
$
  1/(2 pi i)integral_(Gamma'_R) e^t t^(-z) dif t=0
  quad "и" quad
  1/(2 pi i)integral_(Gamma''_R) e^t t^(-z) dif t=0,
$
получаем, что интеграл $1/(2 pi i)integral e^t t^(-z) dif t$, взятый вдоль пути,
состоящего из нижнего края разреза $-infinity<t<=-epsilon$ и из дуги окружности
$abs(t)=epsilon$, определяемой неравенством $-pi<=arg t<=-alpha$, равен
интегралу от той же функции, взятому вдоль луча $arg t=-alpha$,
$abs(t)>=epsilon$. #metadata(none)<def:hankel-upper-bank-deformation>
Аналогичное обстоятельство имеет место для пути, состоящего из верхнего края
разреза $-infinity<=t<=-epsilon$ и из дуги окружности $abs(t)=epsilon$,
$pi>=arg t>=alpha$ и луча $arg t=alpha$, $abs(t)>=epsilon$. Отсюда следует, что
$
  1/(2 pi i)integral_(gamma^((epsilon))) e^t t^(-z) dif t
  =1/(2 pi i)integral_(gamma^((epsilon))lr((alpha))) e^t t^(-z) dif t
$
при всех $z$, т.~е. #variant-eq(
  [@eq:reciprocal-gamma-hankel-integral],
  primes: 1,
)[$
  1/Gamma(z)=1/(2 pi i)
  integral_(gamma^((epsilon))lr((alpha))) e^t t^(-z) dif t.
$] <eq:reciprocal-gamma-tilted-hankel-integral>

#source(320)
Аналогично #variant-eq([@eq:gamma-hankel-integral], primes: 1)[$
  Gamma(z)=1/(2 i sin pi z)
  integral_(gamma^((epsilon))lr((alpha))) e^t t^(z-1) dif t.
$] <eq:gamma-tilted-hankel-integral>
