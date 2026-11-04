#import "main-defs.typ": defined-term, ed-note, eq, idx, page-ref, point, source
#import "statements.typ": named-statement
#import "bibliography-style.typ": bib-description

#let nevanlinna-example-counter = counter("nevanlinna-characteristic-examples")
#let nevanlinna-example(
  body,
  target: none,
  numbered: true,
  ending: ")",
  bold: true,
) = {
  nevanlinna-example-counter.step()
  context {
    let n = nevanlinna-example-counter.get().first()
    [#metadata((
      kind: "property-target",
      target: target,
      number: n,
      pattern: "1" + ending,
    ))<property-target>]
    let title = [#if numbered { [#str(n)#ending ] }#body]
    if bold { strong(title) } else { title }
  }
}

#source(410)
== Характеристическая функция $T(rho)$ <sec:meromorphic-characteristic>

#point() <pt:meromorphic-jensen-counting>
Применим формулу Пуассона—Иенсена п.~@pt:poisson-jensen-formula
гл.~@ch:harmonic-hydromechanics к изучению функций, мероморфных в круге
$K: abs(z)<R$, где $R<infinity$ (конечный круг) или $R=infinity$ (конечная
плоскость). Пусть $f(z)$ — #defined-term[#metadata(
    none,
  )<def:nevanlinna-nonconstant-assumption>непостоянная функция], мероморфная в
круге $K$; $a_1,a_2,dots$ — ее нули и $b_1,b_2,dots$ — ее полюсы, расположенные
в порядке неубывающих модулей, причем точки $a_j$ и $b_k$ отличны от $z=0$ и
каждая из них выписывается столько раз, какова кратность нуля или полюса. Пусть,
далее, младший член лорановского разложения функции $f(z)$ в окрестности $z=0$
есть $c_lambda z^lambda$, так что $lim_(z->0) frac(f(z), z^lambda)=c_lambda!=0$.
Тогда в силу формулы @eq:poisson-jensen-meromorphic-multiplicities
гл.~@ch:harmonic-hydromechanics имеем при $r=abs(z)<rho$ для любого $rho$,
$0<rho<R$:
$
  1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha)))
  frac(rho^2-r^2, rho^2+r^2-2rho r cos(alpha-theta)) dif alpha= \
  =ln abs(frac(f(r e^(i theta)), r^lambda))+lambda ln rho
  -sum_1^(n(rho)) ln frac(rho abs(z-a_k), abs(rho^2-overline(a)_k z)) \
  +sum_1^(p(rho)) ln frac(rho abs(z-b_k), abs(rho^2-overline(b)_k z)),
$
где $n(rho)$ и $p(rho)$ — соответственно количество точек $a_j$ и $b_k$, лежащих
в круге $abs(z)<rho$ (с учетом кратности этих точек). Полагая в этой формуле
$r=0$, найдем:
$
  1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha))) dif alpha
  =ln abs(c_lambda)+lambda ln rho
  +sum_1^(n(rho)) ln frac(rho, abs(a_k))
  -sum_1^(p(rho)) ln frac(rho, abs(b_k)).
$
По формуле @eq:jensen-integrated-zero-count гл.~@ch:harmonic-hydromechanics
сумму $sum_1^(n(rho)) ln frac(rho, abs(a_k))$ можно представить в виде интеграла
$
  sum_1^(n(rho)) ln frac(rho, abs(a_k))=integral_0^rho frac(n(t), t) dif t;
$
аналогично
$
  sum_1^(p(rho)) ln frac(rho, abs(b_k))=integral_0^rho frac(p(t), t) dif t.
$

#source(411)
Следовательно, #eq[$
  1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha))) dif alpha \
  =ln abs(c_lambda)+lambda ln rho
  +integral_0^rho frac(n(t), t) dif t-integral_0^rho frac(p(t), t) dif t.
$] <eq:meromorphic-jensen-integrated-counting>
Заметим еще, что формула @eq:meromorphic-jensen-integrated-counting остается в
силе, если под $n(t)$ и $p(t)$ понимать соответственно количество нулей и
полюсов не в открытом круге $abs(z)<t$, а в замкнутом круге: $abs(z)<=t$ (ср.
стр.~#page-ref[@def:poisson-jensen-closed-circle-counting]).

Придадим формуле @eq:meromorphic-jensen-integrated-counting более симметричный
вид. С этой целью введем функцию
$ n(t,f)=n(t,infinity), $
представляющую число полюсов $f(z)$ (с учетом их кратности) в круге $abs(z)<=t$;
при этом $n(0,infinity)$ означает кратность возможного полюса в точке $z=0$.
Тогда для любого $A!=infinity$
$ n lr((t,frac(1, f-A)))=n(t,A) $ <def:meromorphic-a-point-count>
даст число полюсов функции $frac(1, f(z)-A)$, т.~е. число $A$-точек $f(z)$ в том
же круге $abs(z)<=t$. В частности, $n(t,0)$ означает число нулей $f(z)$ в круге
$abs(z)<=t$, а $n(0,0)$ означает кратность возможного нуля в точке $z=0$.

С помощью введенных обозначений получим:
$ n(t)=n(t,0)-n(0,0), quad p(t)=n(t,infinity)-n(0,infinity) $
и
$ lambda(0)=n(0,0)-n(0,infinity). $
Последнее следует из того, что если $lambda>0$, то $n(0,infinity)=0$ и
$lambda=n(0,0)$; если $lambda<0$, то $n(0,0)=0$ и $lambda=-n(0,infinity)$;
наконец, если $lambda=0$, то $n(0,0)=n(0,infinity)=0$. Представим еще
$ln abs(f(rho e^(i alpha)))$ в виде:
$
  ln abs(f(rho e^(i alpha)))
  =ln^+ abs(f(rho e^(i alpha)))-ln^- abs(f(rho e^(i alpha))) \
  =ln^+ abs(f(rho e^(i alpha)))-ln^+ frac(1, abs(f(rho e^(i alpha))))
$
(см. п.~@pt:bounded-type-functions гл.~@ch:harmonic-hydromechanics). Тогда
формула @eq:meromorphic-jensen-integrated-counting примет вид: #eq[$
  1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha
  +integral_0^rho frac(n(t,infinity)-n(0,infinity), t) dif t
  +n(0,infinity)ln rho= \
  =1/(2pi) integral_0^(2pi) ln^+ frac(1, abs(f(rho e^(i alpha)))) dif alpha
  +integral_0^rho frac(n(t,0)-n(0,0), t) dif t \
  +n(0,0)ln rho+ln abs(c_lambda).
$] <eq:meromorphic-jensen-symmetric-counting>

#source(412)
Последнее соотношение обнаруживает своеобразное равновесие между значениями
мероморфной функции, большими единицы по модулю и меньшими единицы по модулю. В
самом деле, в левую часть входят интегралы, зависящие от значений функции,
больших единицы по модулю, и от количества полюсов в круге $abs(z)<=t$, а в
правую часть (если не считать константы $ln abs(c_lambda)$) — интегралы,
зависящие от значений функции, меньших единицы по модулю, и от количества ее
нулей в том же круге.

#point() <pt:nevanlinna-first-fundamental-theorem>
Применим формулу @eq:meromorphic-jensen-symmetric-counting к функции $f(z)-A$,
где $A$ — произвольное конечное число. Замечая, что эта функция имеет те же
самые полюсы и с теми же кратностями, что и $f(z)$, найдем, что для нее
распределение полюсов характеризуется прежней функцией $n(t,infinity)$, а
распределение нулей — функцией $n(t,A)$. Поэтому
$
  1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))-A) dif alpha
  +integral_0^rho frac(n(t,infinity)-n(0,infinity), t) dif t
  +n(0,infinity)ln rho= \
  =1/(2pi) integral_0^(2pi) ln^+ frac(1, abs(f(rho e^(i alpha))-A)) dif alpha
  +integral_0^rho frac(n(t,A)-n(0,A), t) dif t \
  +n(0,A)ln rho+ln abs(c(A)),
$
где $c(A)$ — коэффициент младшего (отличного от нуля) члена в лорановском
разложении функции $f(z)-A$ в окрестности точки $z=0$. Заметив, что
$
  ln^+ abs(f(rho e^(i alpha))-A)<=ln^+ (abs(f)+abs(A)) \
  <=ln 2+ln^+ abs(f(rho e^(i alpha)))+ln^+ abs(A)
$ <eq:nevanlinna-shift-log-bound>
и
$
  ln^+ abs(f(rho e^(i alpha)))=ln^+ abs(A+(f-A)) \
  <=ln 2+ln^+ abs(f(rho e^(i alpha))-A)+ln^+ abs(A),
$
получаем:
$
  ln^+ abs(f(rho e^(i alpha))-A)
  =ln^+ abs(f(rho e^(i alpha)))+theta_1 lr((ln^+ abs(A)+ln 2)),
$
где $-1<=theta_1<=1$. Поэтому #eq[$
  1/(2pi) integral_0^(2pi) ln^+ frac(1, abs(f(rho e^(i alpha))-A)) dif alpha
  +integral_0^rho frac(n(t,A)-n(0,A), t) dif t+n(0,A)ln rho= \
  =1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha
  +integral_0^rho frac(n(t,infinity)-n(0,infinity), t) dif t \
  +n(0,infinity)ln rho+phi_A lr((rho)),
$] <eq:nevanlinna-shifted-jensen-identity>
где
$ abs(phi_A lr((rho)))<=ln^+ abs(A)+ln 2+abs(ln abs(c(A))). $

#source(413)
Выясним смысл соотношения @eq:nevanlinna-shifted-jensen-identity. Предварительно
введем дальнейшие обозначения, а именно положим: #eq[$
  1/(2pi) integral_0^(2pi) ln^+ frac(1, abs(f(rho e^(i alpha))-A)) dif alpha
  =m(rho,A), \
  integral_0^rho frac(n(t,A)-n(0,A), t) dif t+n(0,A)ln rho=N(rho,A).
$] <eq:nevanlinna-finite-proximity-counting>
Та и другая суть функции $rho$, зависящие, кроме того, от комплексного числа
$A$; первая из них неотрицательна, а вторая неотрицательна при $rho>=1$.
#metadata(none)<prop:nevanlinna-counting-sign>На величину $m(rho,A)$ влияют лишь
те значения $f(rho e^(i alpha))$, которые удовлетворяют условию
$ abs(f(rho e^(i alpha))-A)<1, $
и притом влияют тем сильнее (в смысле увеличения $m(rho,A)$), чем ближе значения
$f(rho e^(i alpha))$ подходят к $A$ и чем больше угловая мера тех дуг окружности
$abs(z)=rho$, на которых $f(rho e^(i alpha))$ мало отличается от $A$. Иными
словами, величина $m(rho,A)$ некоторым специальным образом оценивает степень
_приближения в среднем функции_ $f(z)$ _к числу_ $A$ на окружности $abs(z)=rho$.

На величину $N(rho,A)$ влияет непосредственно лишь распределение точек, в
которых $f(z)$ _точно обращается_ в $A$, а именно, количество $n(t,A)$ $A$-точек
$f(z)$ в круге $abs(z)<=t$, рассматриваемое как функция $t$.

Вторая из формул @eq:nevanlinna-finite-proximity-counting показывает, что
$N(rho,A)$ возрастает (не убывает) вместе с $rho$ (при фиксированном $A$). Более
того, из этой же формулы выводим, что
$ frac(d N(rho,A), d ln rho)=n(rho,A)-n(0,A)+n(0,A)=n(rho,A) $
для каждого $rho$ такого, что на окружности $abs(z)=rho$ не лежит ни одной
$A$-точки функции $f(z)$ (если на окружности $abs(z)=rho_0$ лежат $A$-точки
функции $f(z)$, то $n(rho,A)$ испытывает разрыв первого рода в точке
$rho=rho_0$). Так как $n(rho,A)$ — неубывающая функция $rho$, то отсюда следует,
что $N(rho,A)$ есть _выпуклая функция_ $ln rho$.

Заметим, что $m(rho,A)$ не только не является выпуклой, но, вообще говоря, не
является и неубывающей функцией. Так, например, в случае, когда $f(z)$ есть
многочлен степени не ниже первой, функция $m(rho,0)$ отлична от нуля
(положительна) для каждого $rho$, равного модулю какого-либо нуля функции, и
обращается в нуль для всех $rho$, начиная с некоторого, достаточно большого
значения $rho$ (такого, что $abs(f(rho e^(i alpha)))>=1$,
$0<=alpha<=2pi$). <eq:nevanlinna-polynomial-proximity-vanishes>

Обращаясь к функциям, входящим в правую часть
@eq:nevanlinna-shifted-jensen-identity, обнаруживаем, что они во всем аналогичны
$m(rho,A)$ и $N(rho,A)$
#source(414)
с тем лишь различием, что здесь вместо конечного $A$ фигурирует $infinity$. А
именно, на величину интеграла
$ 1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha $
при данном $rho$ влияют лишь значения модуля $abs(f(rho e^(i alpha)))$, большие
чем единица, и притом влияют тем сильнее, чем больше $abs(f(rho e^(i alpha)))$
(чем «ближе» $f(z)$ подходит к $infinity$) и чем больше угловая мера тех дуг
окружности $abs(z)=rho$, на которых модуль $abs(f(rho e^(i alpha)))$ очень
велик. Точно так же на величину
$
  integral_0^rho frac(n(t,infinity)-n(0,infinity), t) dif t
  +n(0,infinity)ln rho
$
влияет непосредственно лишь распределение полюсов функции $f(z)$, а именно,
количество полюсов $n(t,infinity)$ в круге $abs(z)<=t$, рассматриваемое как
функция $t$. Все сказанное оправдывает введение следующих обозначений: #eq[$
  1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif
  alpha=m(rho,infinity),
  \
  integral_0^rho frac(n(t,infinity)-n(0,infinity), t) dif t
  +n(0,infinity)ln rho=N(rho,infinity).
$] <eq:nevanlinna-infinity-proximity-counting>
Функция $N(rho,infinity)$ возрастает (не убывает) вместе с $rho$ и является
выпуклой от $ln rho$; функция $m(rho,infinity)$, вообще говоря, не только не
выпуклая, но не является и неубывающей.

С помощью введенных обозначений формула @eq:nevanlinna-shifted-jensen-identity
перепишется так:
$ m(rho,A)+N(rho,A)=m(rho,infinity)+N(rho,infinity)+phi_A lr((rho)). $
Положим еще #eq[$
  m(rho,infinity)+N(rho,infinity)=T(rho);
$] <eq:nevanlinna-characteristic-definition>
тогда #eq[$
  m(rho,A)+N(rho,A)=T(rho)+phi_A lr((rho));
$] <eq:nevanlinna-first-fundamental-identity>
эта формула справедлива и при $A=infinity$ (тогда она переходит в формулу
@eq:nevanlinna-characteristic-definition). Мы получили следующее предложение:

#named-statement("Первая основная теорема теории мероморфных функций")[
  Для каждой функции $f(z)$, мероморфной в круге $abs(z)<R<=infinity$,
  существует функция $T(rho)$, определенная в интервале $0<rho<R$, такая, что
  для любого комплексного числа $A$ (конечного или бесконечного) сумма
  $m(rho,A)+N(rho,A)$ (величина которой зависит от того, в какой мере значения
  функции $f(z)$
  #source(415)
  приближаются к $A$ в среднем, а также от того, насколько часто $f(z)$
  обращается в $A$) отличается от $T(rho)$ на ограниченную функцию
  $phi_A lr((rho))$
  $(abs(phi_A lr((rho)))<=ln^+ abs(A)+ln 2+abs(ln abs(c(A)))$, если
  $A!=infinity$, и $phi_infinity lr((rho))=0$, если $A=infinity$).
] <thm:first-fundamental-meromorphic>
#idx(
  "Мероморфная функция",
  "первая основная теорема",
  target: <thm:first-fundamental-meromorphic>,
)

Функция $T(rho)$ называется #defined-term[#metadata(
    none,
  )<def:meromorphic-characteristic-function>характеристической функцией] для
мероморфной функции $f(z)$.
#idx(
  "Мероморфная функция",
  "характеристическая функция",
  target: <def:meromorphic-characteristic-function>,
)
#idx(
  "Характеристическая функция",
  "мероморфной функции",
  target: <def:meromorphic-characteristic-function>,
)

Эту теорему можно рассматривать как предельно широкое обобщение того факта,
согласно которому простейшие мероморфные функции — рациональные — принимают
любое комплексное значение $A$ в одном и том же числе точек, равном порядку
функции (см. т.~I, п.~@pt:rational-functions
гл.~@ch:differentiability-elementary).

Итак, сумма $m(rho,A)+N(rho,A)$ не зависит от величины $A$ (с точностью до
ограниченной функции $phi_A lr((rho))$). Далее эта теорема позволяет утверждать
(в том случае, когда характеристическая функция бесконечно растет при $rho$,
стремящемся к $R$), что если для некоторого значения $A$ количество $A$-точек
функции $f(z)$ сравнительно мало и, следовательно, значения функции $N(rho,A)$
сравнительно невелики, то значения функции $m(rho,A)$ должны быть сравнительно
велики, т.~е. функция $f(z)$ хорошо приближается к $A$ в среднем. Справедливо
также и обратное. Итак, недостаток в количестве $A$-точек покрывается хорошим
приближением функции $f(z)$ к числу $A$ в среднем, а плохое приближение к $A$ в
среднем возмещается увеличенным количеством $A$-точек. В этом и заключаются
смысл и значение первой основной теоремы теории мероморфных функций.

Эту теорему существенно дополняет более глубокая и трудная вторая основная
теорема теории мероморфных функций#footnote[Вторую основную теорему мы не
  включаем в наш курс. См. монографию #bib-description("Nevanlinna1941"), а
  также книгу #bib-description("Hayman1966").], из которой, в частности,
следует, что для преобладающего большинства значений $A$ функция $m(rho,A)$
исчезающе мала по сравнению с характеристической функцией $T(rho)$. Поэтому
основная доля в сумме $m(rho,A)+N(rho,A)$ приходится на функцию $N(rho,A)$.
Чтобы придать этому утверждению точный смысл, назовем значение $A$
#defined-term[#metadata(none)<def:nevanlinna-deficient-value>дефектным] или
_исключительным_ (в смысле Р.~Неванлинна) для данной мероморфной функции $f(z)$,
если для него
$
  op(underline("lim"), limits: #true)_(rho->R) frac(
    m(rho,A),
    T(rho)
  )=delta(A)>0.
$
#idx("Дефектное значение", target: <def:nevanlinna-deficient-value>)
#idx("Значение дефектное", target: <def:nevanlinna-deficient-value>)
#idx("Исключительное значение", target: <def:nevanlinna-deficient-value>)
Из соотношения @eq:nevanlinna-first-fundamental-identity следует #eq[$
  delta(A)=1-op(overline("lim"), limits: #true)_(rho->R) frac(
    N(rho,A),
    T(rho)
  )<=1
$] <eq:nevanlinna-defect-counting-ratio>
#source(416)
(в предположении, что $T(rho)->infinity$ при $rho->R$). Поэтому число
$delta(A)$, называемое #defined-term[#metadata(
    none,
  )<def:nevanlinna-value-defect>дефектом значения] $A$, показывает, сколько
недостает до единицы в отношении $frac(N(rho,A), T(rho))$ (в пределе при $rho$,
стремящемся к $R$).
#idx("Дефект значения", target: <def:nevanlinna-value-defect>)

Из упомянутой второй основной теоремы вытекает, что для любой функции
$f(z) equiv.not "const"$, мероморфной в конечной плоскости (как мы покажем в
п.~@pt:meromorphic-characteristic-properties, для нее $T(rho)->infinity$ при
$rho->infinity$), а также для функции, мероморфной в конечном круге
$("при условии" op(overline("lim"), limits: #true)_(rho->R)
frac(ln frac(1, R-rho), T(rho))=0$, которое не всегда выполняется$)$, множество
всех исключительных значений является, во-первых, не более чем счетным, а
во-вторых, сумма дефектов всех этих значений не превосходит двух: #eq[$
  sum delta(A)<=2
$] <eq:nevanlinna-defect-relation>
(#emph[соотношение дефектов]).
#idx("Соотношение дефектов", target: <eq:nevanlinna-defect-relation>)
Отсюда следует, что значений с максимальным возможным дефектом, равным единице,
может существовать не более чем два. Так как такие значения полностью
характеризуются условием
$ lim_(rho->R) frac(N(rho,A), T(rho))=0 $
(как это следует из формулы @eq:nevanlinna-defect-counting-ratio), то можно
утверждать, что _существует не более чем два значения_ $A$, _для которых
функция_ $N(rho,A)$ _исчезающе мала по сравнению с_ $T(rho)$. В этом утверждении
как частный случай содержится теорема Пикара для мероморфных функций. Мы получим
ее другим путем в конце гл.~@ch:riemann-surfaces.

#point() <pt:nevanlinna-characteristic-examples>
Иллюстрируем сказанное в п.~@pt:nevanlinna-first-fundamental-theorem несколькими
примерами:

#nevanlinna-example(
  target: <prop:nevanlinna-rational-example>,
  numbered: false,
)[
  #metadata(none)<prop:nevanlinna-rational-example>Рациональная функция.
]
Пусть $f(z)=frac(P(z), Q(z))$, где $P(z)$ — многочлен степени $p$, а $Q(z)$ —
многочлен степени $q$, причем $P(z)$ и $Q(z)$ не имеют общих нулей. Тогда $f(z)$
есть рациональная функция порядка $r=max(p, q)$. Допустим для определенности,
что $p>q$; тогда $r=p$. Для всех достаточно больших значений $rho$ имеем:
$ f(z)=a z^(p-q)[1+epsilon(z)], $
где $a$ есть отношение коэффициентов старших членов многочленов $P(z)$ и $Q(z)$,
$epsilon(z)$ — рациональная функция, стремящаяся
#source(417)
к нулю при $z->infinity$. Поэтому
$
  ln abs(f(rho e^(i alpha)))=(p-q)ln rho+O(1)
  #footnote[
    $O(1)$ обозначает ограниченную величину. Вообще пишут, что
    $phi(rho)=O[psi(rho)]$, если $phi(rho)$ и $psi(rho)$ определены для всех
    достаточно больших $rho$, причем $abs(phi(rho))<C abs(psi(rho))$, где
    $C<infinity$ — некоторое постоянное. Аналогично $o(1)$ обозначает величину,
    стремящуюся к нулю. Вообще пишут, что $phi(rho)=o[psi(rho)]$, если
    $lim_(rho->infinity) frac(phi(rho), psi(rho))=0$.
  ]
$ <eq:nevanlinna-rational-log-asymptotic>
и, следовательно,
$
  m(rho,infinity)=1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif
  alpha
  =(p-q)ln rho+O(1).
$

Если $rho$ превосходит наибольший из модулей $rho'$ нулей многочлена $Q(z)$, то
число $n(rho,infinity)$ полюсов функции $f(z)$ сохраняет постоянное значение,
равное $q$. Поэтому для $N(rho,infinity)$ получаем:
$
  N(rho,infinity)=integral_0^rho frac(n(t,infinity)-n(0,infinity), t) dif t
  +n(0,infinity)ln rho= \
  =integral_0^(rho') frac(n(t,infinity)-n(0,infinity), t) dif t
  +integral_(rho')^rho frac(q dif t, t) \
  -integral_(rho')^rho frac(n(0,infinity)dif t, t)+n(0,infinity)ln rho= \
  =q ln rho+lr(
    [integral_0^(rho') frac(n(t,infinity)-n(0,infinity), t) dif t
      +(n(0,infinity)-q)ln rho']
  ) \
  =q ln rho+O(1);
$
следовательно,
$ T(rho)=m(rho,infinity)+N(rho,infinity)=p ln rho+O(1). $
Отсюда вытекает, что
$
  delta(infinity)=op(underline("lim"), limits: #true)_(rho->infinity)
  frac(m(rho,infinity), T(rho))=1-q/p>0,
$
т.~е. $infinity$ является исключительным значением (в смысле Р.~Неванлинна) для
рациональной функции $f(z)$ при $p>q$. Убедимся в том, что это — единственное
исключительное значение. Пусть $A!=infinity$; из того, что
$ lim_(z->infinity) frac(1, f(z)-A)=0, $
вытекает, что
$ ln^+ frac(1, abs(f(rho e^(i alpha))-A))=0 $
#source(418)
при всех достаточно больших значениях $rho$ и, следовательно,
$
  m(rho,A)=1/(2pi) integral_0^(2pi) ln^+ frac(1, abs(f(rho e^(i alpha))-A))
  dif alpha=0
$
(для достаточно больших $rho$).

Итак, $delta(A)=0$, если $A!=infinity$, т.~е. конечные значения $A$ не являются
исключительными для $f(z)$.

Мы предоставляем читателю убедиться в том, что при $p=q$ единственным
исключительным значением для $f(z)$ является отношение $a$ коэффициентов старших
членов многочленов $P(z)$ и $Q(z)$, а при $p<q$ исключительное значение равно
нулю. В каждом из этих случаев для характеристической функции получаем:
$ T(rho)=r ln rho+O(1), $
так что для любой рациональной функции
$ T(rho)=O(ln rho). $

#nevanlinna-example(target: <prop:nevanlinna-exponential-example>)[
  #metadata(none)<prop:nevanlinna-exponential-example>Показательная функция.
]
Эта функция не обращается ни в нуль, ни в бесконечность. Поэтому для нее
$ N(rho,infinity)=N(rho,0)=0, $
т.~е. оба значения $0$ и $infinity$ являются исключительными с максимальной
величиной дефекта, равной единице. Вычислим характеристическую функцию $T(rho)$
и убедимся в том, что показательная функция не имеет больше ни одного значения с
положительным дефектом. Замечая, что
$ ln abs(exp(rho e^(i alpha)))=rho cos alpha $
— величина положительная в правой полуплоскости и отрицательная в левой
полуплоскости, найдем:
$
  m(rho,infinity)=1/(2pi) integral_0^(2pi) ln^+ abs(exp(rho e^(i alpha))) dif
  alpha
  =rho/(2pi) integral_(-pi/2)^(pi/2) cos alpha dif alpha=rho/pi
$
и аналогично
$ m(rho,0)=rho/pi. $
Следовательно,
$ T(rho)=m(rho,infinity)+N(rho,infinity)=rho/pi. $

#source(419)
Если $A!=0$ и $A!=infinity$, то
$ N(rho,A)=integral_0^rho frac(n(t,A)-n(0,A), t) dif t+n(0,A)ln rho. $
Но $A$-точки функции $e^z$ — это значения $op("Ln") A=ln abs(A)+i(arg A+2k pi)$;
они располагаются на прямой $op("Re") z=ln abs(A)$ на расстояниях, равных $2pi$,
одна от другой. #metadata(none)<eq:nevanlinna-exponential-a-points>Так как
окружность $abs(z)=t$ отсекает от этой прямой отрезок длины
$2sqrt(t^2-(ln abs(A))^2)$, то число $A$-точек, попадающих в круг $abs(z)<=t$,
оценивается следующим образом:
$
  n(t,A)~frac(2sqrt(t^2-(ln abs(A))^2), 2pi)~t/pi
$ <eq:nevanlinna-exponential-a-point-count>
и, следовательно,
$
  N(rho,A)~integral_1^rho frac(1/pi t-n(0,A), t) dif t+n(0,A)ln rho
  ~1/pi rho=T(rho).
$
Отсюда для величины дефекта числа $A$ $(A!=0, A!=infinity)$ получим
$
  delta(A)=1-op(overline("lim"), limits: #true)_(rho->infinity)
  frac(N(rho,A), T(rho))=0.
$

#nevanlinna-example(
  target: <prop:nevanlinna-generalized-exponential-example>,
  bold: false,
)[#metadata(none)<prop:nevanlinna-generalized-exponential-example>]
В случае рациональной функции мы обнаружили только одно исключительное значение.
Этим исключительным значением являлся $lim_(z->infinity) f(z)$. Показательная
функция при $z->infinity$ равномерно стремится к $infinity$ в угле
$abs(arg z)<pi/2-epsilon$ $(epsilon>0)$ и к нулю в вертикальном с ним
угле. <eq:nevanlinna-exponential-uniform-sector>
В соответствии с этим здесь два исключительных значения: $0$ и $infinity$. Пусть
теперь $n$ — любое натуральное число $>=2$. Разделим плоскость лучами,
выходящими из начала координат, на $2n$ равных углов: $d_1,d_2,dots,d_(2n)$,
начиная с угла $d_1: abs(arg z)<=pi/(2n)$. Мы убедимся здесь в том, что при
$z->infinity$ целая функция $g_n lr((z))=integral_0^z exp(-z^n) dif z$ стремится
к $infinity$ в углах $d_(2j)$ $(j=1,dots,n)$, а в каждом из углов $d_(2j+1)$
$(j=0,1,dots,n-1)$ — к конечному пределу $A_j=I e^((2pi i j)/n)$, где
$I=integral_0^infinity e^(-t^n) dif t$ $(t>0)$. #metadata(
  none,
)<eq:nevanlinna-generalized-exponential-definition>Такое поведение функции
$g_n lr((z))$ влечет за собой как следствие то, что она имеет $n+1$
исключительных значений:
$ infinity,A_0,A_1,dots,A_(n-1). $

#source(420)
Заметим сначала, что
$
  rho integral_0^(pi/2) exp(-rho^n cos theta) dif theta
  =rho integral_0^(pi/2) exp(-rho^n sin theta) dif theta< \
  <rho integral_0^(pi/2) exp(-2/pi rho^n theta) dif theta
  <pi/2 rho^(1-n)->0
$
при $rho->infinity$.

Применим интегральную теорему Коши к функции $exp(-zeta^n)$ и контуру
какого-либо сектора круга $abs(z)<=rho$, принадлежащего $d_(2j+1)$, причем один
из радиусов, ограничивающих сектор, направим по биссектрисе угла $d_(2j+1)$,
составляющей угол $(2pi j)/n$ с положительным направлением действительной оси, а
другой — к точке $z=rho exp[ i lr(((2pi j)/n+alpha)) ]$, $abs(alpha)<=pi/(2n)$.
Получим:
$
  g_n lr((z))-e^((2pi i j)/n) integral_0^rho e^(-t^n) dif t
  =integral_(rho e^((2pi i j)/n))^z e^(-zeta^n) dif zeta,
$
откуда
$
  abs(g_n lr((z))-e^((2pi i j)/n) integral_0^rho e^(-t^n) dif t)
  <=abs(
    integral_((2pi j)/n)^((2pi j)/n+alpha)
    exp(-rho^n cos n theta) rho dif theta
  )= \
  =rho/n abs(integral_0^(alpha n) exp(-rho^n cos theta) dif theta) \
  <=rho/n integral_0^(pi/2) exp(-rho^n cos theta) dif theta
  <pi/2 rho^(1-n).
$ <eq:nevanlinna-generalized-exponential-arc-bound>
Так как $lim_(rho->infinity) e^((2pi i j)/n) integral_0^rho e^(-t^n) dif t=A_j$,
то отсюда следует, во-первых, что $g_n lr((z))$ при $z->infinity$ равномерно
стремится к пределу $A_j$ в $d_(2j+1)$, а во-вторых, что для любого луча $L$,
выходящего из точки $z=0$
#source(421)
и принадлежащего $overline(d)_(2j+1)$:
$ integral_L exp(-zeta^n) dif zeta=A_j. $

Для оценки $m(rho,A_j)$ снизу понадобится асимптотическая оценка
$abs(g_n lr((z))-A_j)$. Проводя луч $L$ через точку
$z=rho exp lr((((2pi j i)/n+alpha i)))$, $abs(alpha)<=pi/(2n)$, найдем:
$
  g_n lr((z))-A_j=g_n lr((z))-integral_L exp(-zeta^n) dif zeta= \
  =-integral_z^infinity exp(-zeta^n) dif zeta
  =1/n integral_z^infinity zeta^(-n+1) dif exp(-zeta^n)= \
  =-1/n z^(-n+1) exp(-z^n)
  -frac(n-1, n^2) integral_z^infinity zeta^(-2n+1) dif exp(-zeta^n)= \
  =-1/n z^(-n+1) exp(-z^n)+frac(n-1, n^2) z^(-2n+1) exp(-z^n) \
  -frac((n-1)(2n-1), n^2) integral_z^infinity zeta^(-2n) exp(-zeta^n) dif zeta.
$
Так как $abs(z^(-n+1) exp(-z^n))=rho^(-n+1) exp(-rho^n cos n alpha)$ и
$
  abs(integral_z^infinity zeta^(-2n) exp(-zeta^n) dif zeta) \
  <=integral_rho^infinity t^(-2n) exp(-t^n cos n alpha) dif t \
  <=1/(2n-1) rho^(-2n+1) exp(-rho^n cos n alpha),
$
то
$
  g_n lr((z))-A_j=-1/n z^(-n+1) exp(-z^n)[1+o(1)], quad z in d_(2j+1)
$ <eq:nevanlinna-generalized-exponential-decay-tail>
(мы могли бы заменить $o(1)$ более точной оценкой, $O(rho^(-n))$, но такая
точность не нужна для дальнейшего).

Следовательно:
$
  ln frac(1, abs(g_n lr((z))-A_j))
  =rho^n cos n alpha+ln {n rho^(n-1)[1+o(1)]}= \
  =rho^n lr([cos n alpha+o(1)]), quad z in d_(2j+1),
$
#source(422)
откуда
$
  m(rho,A_j)=1/(2pi) integral_0^(2pi) ln^+ frac(1, abs(g_n lr((z))-A_j))
  dif alpha>= \
  >=1/(2pi) integral_((2pi j)/n-pi/(2n))^((2pi j)/n+pi/(2n))
  ln^+ frac(1, abs(g_n lr((z))-A_j)) dif alpha \
  =1/(2pi n) integral_(-pi/2)^(pi/2) rho^n cos theta dif theta+o(rho^n)
  =1/(pi n) rho^n lr([1+o(1)]).
$

Вычислим, наконец, $T(rho)=m(rho,infinity)$ (так как $N(rho,infinity)=0$); для
этого оценим $g_n lr((z))$ в углах $d_(2j)$ $(j=1,2,dots,n)$. Заметим, что
биссектриса угла $d_(2j)$ составляет с положительным направлением действительной
оси угол $((2j-1)pi)/n$. Поэтому каждая точка $z in overline(d)_(2j)$, $z!=0$,
характеризуется представлением: $z=rho exp[((2j-1)pi i)/n+alpha i]$, где
$abs(alpha)<=pi/(2n)$. #metadata(
  none,
)<eq:nevanlinna-generalized-exponential-growth-polar>Значение функции
$g_n lr((z))$ в этой точке можно посредством двукратного интегрирования по
частям записать в виде:
$
  g_n lr((z))=integral_0^z exp(-zeta^n) dif zeta
  =integral_1^z exp(-zeta^n) dif zeta+O(1)= \
  =-1/n z^(-n+1) exp(-z^n)+frac(n-1, n^2) z^(-2n+1) exp(-z^n) \
  +frac((n-1)(2n-1), n^2) integral_1^z zeta^(-2n) exp(-zeta^n) dif zeta+O(1).
$ <eq:nevanlinna-generalized-exponential-growth-ibp>
Но если $z=rho exp[((2j-1)pi i)/n+alpha i]$, причем $abs(alpha)<pi/(2n)$
фиксировано, то
$ abs(z^(-n+1) exp(-z^n))=rho^(-n+1) exp(rho^n cos n alpha), $
$
  abs(integral_1^z zeta^(-2n) exp(-zeta^n) dif zeta)
  <=integral_1^rho t^(-2n) exp(t^n cos n alpha) dif t+O(1)
$
и
$
  integral_1^rho t^(-2n) exp(t^n cos n alpha) dif t
  =o[rho^(-n+1) exp(rho^n cos n alpha)] quad (n>=2).
$ <eq:nevanlinna-generalized-exponential-radial-remainder>
Добавленное $O(1)$ учитывает соединяющую дугу единичной окружности от точки $1$
до начала радиального участка пути; ее вклад ограничен равномерно по углу.

#source(423)
В последнем соотношении убеждаемся, применяя правило Лопиталя к дроби:
$
  frac(
    integral_1^rho t^(-2n) exp(t^n cos n alpha) dif t,
    rho^(-n+1) exp(rho^n cos n alpha)
  ).
$
Следовательно, в каждом из углов $d_(2j)$ $(j=1,dots,n)$ справедлива оценка:
$ g_n lr((z))=-1/n z^(-n+1) exp(-z^n)[1+o(1)]; $
здесь асимптотика равномерна на замкнутых подсекторах, лежащих внутри
$d_(2j)$.#ed-note[
  Согласно @eq:nevanlinna-generalized-exponential-arc-bound[оценке дуги], на
  каждой граничной полупрямой $g_n lr((z))$ стремится к одному из ненулевых
  $A_j$, тогда как модуль указанного главного члена равен $rho^(1-n)/n$ и при
  $n>=2$ стремится к нулю.
] Поэтому при $z=rho exp[((2j-1)pi i)/n+alpha i] in d_(2j)$:
$
  ln abs(g_n lr((z)))
  =rho^n cos n alpha+ln {1/n rho^(-n+1)[1+o(1)]}
  =rho^n lr([cos n alpha+o(1)]).
$
Кроме того, как было обнаружено выше, в каждом из углов $d_(2j+1)$:
$ ln abs(g_n lr((z)))=ln abs(A_j)+o(1)=O(1). $
Для перехода к среднему заметим, что радиальное интегральное представление при
$rho>=1$ дает
$
  abs(g_n lr((rho e^(i theta))))
  <=rho exp[rho^n max(-cos n theta, 0)], \
  0<=rho^(-n) ln^+ abs(g_n lr((rho e^(i theta))))
  <=max(-cos n theta, 0)+frac(ln rho, rho^n).
$
Сначала интегрируем по замкнутым угловым промежуткам, отделенным от конечного
числа граничных лучей: на них полученные асимптотики равномерны. Вклад опущенных
малых угловых окрестностей этих лучей в нормированное среднее сколь угодно мал
по последней оценке. Затем устремляем их длину к нулю; предельное среднее равно
$1/(2pi) integral_0^(2pi) max(-cos n theta, 0) dif theta=1/pi$. Отсюда выводим,
что
$
  m(rho,infinity)=1/(2pi) integral_0^(2pi) ln^+ abs(g_n lr((z))) dif alpha= \
  =sum_(j=1)^n 1/(2pi)
  integral_(((2j-1)pi)/n-pi/(2n))^(((2j-1)pi)/n+pi/(2n))
  ln^+ abs(g_n lr((z))) dif alpha+O(1)= \
  =sum_(j=1)^n frac(rho^n, 2pi n)
  lr([integral_(-pi/2)^(pi/2) cos theta dif theta+o(1)])+O(1)
  =rho^n/pi [1+o(1)].
$ <eq:nevanlinna-generalized-exponential-characteristic>
Наконец,
$
  delta(A_j)=op(underline("lim"), limits: #true)_(rho->infinity)
  frac(m(rho,A_j), T(rho)) \
  =op(underline("lim"), limits: #true)_(rho->infinity)
  frac(m(rho,A_j), m(rho,infinity)) \
  >=lim_(rho->infinity) frac(
    1/(pi n) rho^n lr([1+o(1)]), 1/pi rho^n
    lr([1+o(1)])
  )=1/n;
$
кроме того,
$
  delta(infinity)=op(underline("lim"), limits: #true)_(rho->infinity)
  frac(m(rho,infinity), T(rho))=1.
$

Итак, мы обнаружили, что все значения: $infinity,A_0,dots,A_(n-1)$, имеют
положительные дефекты. Из того, что сумма вычисленных дефектов:
$ sum_(j=0)^(n-1) delta(A_j)+delta(infinity)>=2, $
#source(424)
а в силу соотношения дефектов эта сумма не может превосходить $2$, вытекает, что
$
  delta(A_j)=1/n, quad j=0,1,dots,n-1.
$ <eq:nevanlinna-generalized-exponential-defects>

#nevanlinna-example(
  target: <prop:nevanlinna-weierstrass-example>,
  ending: ".)",
)[
  #metadata(none)<prop:nevanlinna-weierstrass-example>Функция $℘(z)$.
]
Эта функция интересна для нас тем, что она совсем не имеет исключительных
значений.

Начнем с вычисления $N(rho,infinity)$. Так как в каждом параллелограмме периодов
функция $℘(z)$ имеет один двойной полюс, то сосчитаем прежде всего количество
параллелограммов, целиком лежащих в замкнутом круге $abs(z)<=rho$, — пусть их
будет $nu(rho)$, а затем — количество параллелограммов $mu(rho)$, из которых
каждый имеет по крайней мере одну точку, общую с замкнутым кругом $abs(z)<=rho$.
Очевидно, что
$ 2nu(rho)<=n(rho,infinity)<=2mu(rho). $
Обозначая площадь каждого параллелограмма периодов буквой $D$, а длину
наибольшей из диагоналей буквой $d$, будем иметь:
$
  pi rho^2>nu(rho)D>pi(rho-d)^2, quad [mu(rho)-nu(rho)]D< \
  <pi(rho+d)^2-pi(rho-d)^2=4pi rho d.
$
В самом деле, $nu(rho)$ параллелограммов, лежащих в круге $abs(z)<=rho$,
полностью покрывают круг $abs(z)<=rho-d$, а $mu(rho)-nu(rho)$ параллелограммов,
имеющих общие точки с окружностью $abs(z)=rho$, содержатся в круговом кольце
$rho-d<=abs(z)<=rho+d$ (мы считаем, что $rho>d$). Поэтому
$ frac(pi rho^2, D)>nu(rho)>pi/D (rho-d)^2, $
$ mu(rho)<nu(rho)+frac(4pi rho d, D)<frac(pi rho^2, D)+frac(4pi rho d, D) $
и, следовательно,
$
  frac(2pi rho^2, D)-frac(4pi d rho, D)+frac(2pi d^2, D)<n(rho,infinity) \
  <frac(2pi rho^2, D)+frac(8pi rho d, D),
$
т.~е.
$
  n(rho,infinity)=frac(2pi rho^2, D)+O(rho).
$ <eq:nevanlinna-weierstrass-pole-count>
Следовательно, для $N(rho,infinity)$ получаем (заметим, что $n(0,infinity)=2$):
$
  N(rho,infinity)=integral_0^rho frac(n(t,infinity)-2, t) dif t+2ln rho \
  =integral_1^rho frac(n(t,infinity)dif t, t)+O(1)=frac(pi rho^2, D)+O(rho).
$

#source(425)
Обратимся к вычислению
$
  m(rho,infinity)=1/(2pi) integral_0^(2pi) ln^+ abs(℘(rho e^(i alpha))) dif
  alpha
$
и покажем, что $m(rho,infinity)=O(1)$. С этой целью покроем всю плоскость такими
параллелограммами периодов, чтобы полюсы функции $℘(z)$ совпадали с центрами
этих параллелограммов.

Пусть $Delta_0$ — один из этих параллелограммов и $z_0$ — его центр: так как
функция $℘(z)$ имеет в $Delta_0$ единственный двойной полюс в $z_0$, то для
$℘(z)$ получаем неравенство
$ abs(℘(z))<frac(C^2, abs(z-z_0)^2), $
справедливое во всех точках параллелограмма $Delta_0$. При этом $C$ остается
одним и тем же для любого параллелограмма $Delta$ при условии, что $z_0$
обозначает центр этого параллелограмма $Delta$ (здесь мы опираемся на то, что
$℘(z)$ — двояко-периодическая функция). Рассмотрим теперь все параллелограммы,
имеющие общие точки с окружностью $abs(z)=rho$, и пусть
$sigma_1,dots,sigma_2,dots,sigma_(kappa.alt(rho))$ — дуги, на которые окружность
рассекается этими параллелограммами. Количество таких параллелограммов по
предыдущему есть
$
  kappa.alt(rho)=mu(rho)-nu(rho)
  <frac(pi(rho+d)^2-pi(rho-d)^2, D)=frac(4pi rho d, D).
$
Если дуга $sigma_j$ принадлежит параллелограмму $Delta_j$ и $z_j$ — центр
параллелограмма, то
$
  1/(2pi) integral_(sigma_j) ln^+ abs(℘(rho e^(i alpha))) dif alpha
  <1/(2pi) integral_(sigma_j) ln^+ frac(C^2, abs(rho e^(i alpha)-z_j)^2) dif
  alpha \
  <=1/(2pi) integral_0^(2pi) ln^+ frac(C^2, abs(rho e^(i alpha)-z_j)^2) dif
  alpha.
$
Чтобы оценить последний интеграл, рассмотрим дугу $Sigma_j$, которую круг
$abs(z-z_j)<=C$ отсекает от окружности $abs(z)=rho$, и пусть $2gamma_j$ —
соответствующий ей центральный угол при точке $z=0$. Очевидно, что $gamma_j$ —
острый угол при $rho$ достаточно большом, так как $abs(z_j)/rho->1$ при
$rho->infinity$ (не забудем, что $z_j$ — центр параллелограмма периодов,
имеющего общие точки с окружностью $abs(z)=rho$). Поэтому из
#source(426)
неравенства $sin gamma_j<=C/rho$ заключаем, что $gamma_j=O(1/rho)$. Далее имеем:
$
  I_j=1/(2pi) integral_0^(2pi) ln^+ frac(C^2, abs(rho e^(i alpha)-z_j)^2) dif
  alpha
  =1/(2pi) integral_(Sigma_j) ln frac(C^2, abs(rho e^(i alpha)-z_j)^2) dif alpha
  \
  =1/(2pi) integral_(Sigma_j)
  ln frac(C^2, rho^2+r_j^2-2rho r_j cos(alpha-theta_j)) dif alpha,
$
где $z_j=r_j e^(i theta_j)$. Интегрируя по частям, найдем:
$
  I_j=1/(2pi) integral_(Sigma_j)
  frac(
    2rho r_j sin(alpha-theta_j)(alpha-theta_j),
    rho^2+r_j^2-2rho r_j cos(alpha-theta_j)
  ) dif alpha \
  =1/pi integral_0^(gamma_j)
  frac(2rho r_j sin alpha dot alpha, (rho-r_j)^2+4rho r_j sin^2 (alpha/2)) dif
  alpha,
$
откуда
$
  I_j<=1/(2pi) integral_0^(gamma_j)
  frac(alpha^2, 4/pi^2 dot alpha^2/4) dif alpha=frac(pi gamma_j, 2)
$ <eq:nevanlinna-weierstrass-cell-arc-estimate>
и, следовательно,
$ I_j=O(1/rho). $
Поэтому
$
  m(rho,infinity)=sum_1^(kappa.alt(rho)) 1/(2pi) integral_(sigma_j)
  ln^+ abs(℘(rho e^(i alpha))) dif alpha
  =O lr((frac(kappa.alt(rho), rho)))=O(1).
$
Итак, для характеристической функции $T(rho)$ находим:
$
  T(rho)=m(rho,infinity)+N(rho,infinity)=frac(pi rho^2, D)+O(rho).
$ <eq:nevanlinna-weierstrass-characteristic>
Если теперь $A$ — произвольное конечное значение, то оценка функции $N(rho,A)$
будет во всем аналогична проведенной выше оценке функции $N(rho,infinity)$. В
самом деле, каждый параллелограмм периодов содержит по два нуля функции $℘(z)-A$
и, следовательно,
$ n(rho,A)=frac(2pi rho^2, D)+O(rho), $
откуда
$ N(rho,A)=frac(pi rho^2, D)+O(rho). $
Для $m(rho,A)$ получаем в силу @thm:first-fundamental-meromorphic[первой
  основной теоремы]:
$ m(rho,A)=T(rho)-N(rho,A)+O(1)=O(rho). $

#source(427)
Итак, для любого значения $A$, конечного или бесконечного,
$
  lim_(rho->infinity) frac(m(rho,A), T(rho))=0,
$ <eq:nevanlinna-weierstrass-no-defects>
т.~е. ни одно значение не является исключительным для функции $℘(z)$.
