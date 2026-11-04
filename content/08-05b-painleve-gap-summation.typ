#import "main-defs.typ": (
  defined-term, ed-note, eq, idx, petit, point, source, variant-eq,
)
#import "bibliography-style.typ": bib-description
#import "statements.typ": numbered-lemma
#import "diagrams/08-05b-painleve-domains.typ": (
  painleve-inverted-domain, painleve-logarithmic-domains, painleve-notch-domain,
)

#source(499)
#petit[
  #point() <pt:painleve-polynomial-approximation> Построим в явном виде
  последовательность многочленов $lr({p_n lr((w))})$, сходящуюся к $(1-w)^(-1)$
  в области $G$, граница которой есть полупрямая $w=eta>=1$, и дадим оценку
  приближения, которое доставляют эти многочлены. При этом мы будем следовать
  #idx("Пенлеве метод", target: <pt:painleve-polynomial-approximation>)
  методу, предложенному П. Пенлеве#footnote[См. статью (note) П. Пенлеве в
    приложении к книге: #bib-description("Borel1928"), стр. 101–148.].

  #figure(painleve-logarithmic-domains(), kind: image, caption: [])
  <fig:painleve-logarithmic-strip-domains>

  Пусть $alpha>0$ — параметр, который в дальнейшем будет принимать сколь угодно
  малые значения. Положим $gamma=exp(-alpha^(-1))$, $beta=1-gamma$ и рассмотрим
  отображение #eq[$
    t=phi(tau)=-alpha ln(1-beta tau) quad (phi(0)=0)
  $] <eq:painleve-logarithmic-strip-map>
  полуплоскости $D: op("Re") tau<beta^(-1)$ на полосу
  $Delta: abs(op("Im") t)<pi alpha/2$
  (рис.~@fig:painleve-logarithmic-strip-domains); заметим, что $phi(1)=1$.

  Область $D$ содержит замкнутый круг $abs(tau)<=rho=1+gamma/2$, так как
  $1+gamma>rho$. Отображение @eq:painleve-logarithmic-strip-map преобразует этот
  круг в замкнутую область $g_alpha$, принадлежащую $Delta$ и содержащую внутри
  себя отрезок действительной оси $0<=t<=1$. Очевидно, что для всех точек
  $g_alpha$ выполняются неравенства:
  $
    -alpha ln(1+beta rho)<=op("Re") t<=-alpha ln(1-beta rho).
  $
  Но $-alpha ln(1-beta rho)
  =-alpha ln lr([gamma (1+gamma)/2])
  =1+alpha ln 2-alpha ln(1+gamma)<1+alpha ln 2$ и
  $-alpha ln(1+beta rho)>-alpha ln 2$ (так как $beta rho<1$). Отсюда следует,
  что область $g_alpha$ содержится в прямоугольнике $d_alpha$:
  $
    -alpha ln 2<op("Re") t<1+alpha ln 2, quad abs(op("Im") t)<pi alpha/2,
  $
  который при $alpha->0$ стягивается к отрезку $0<=t<=1$.

  #source(500)
  Пусть теперь $f(t)$ — функция, аналитическая и ограниченная по модулю в
  $g_alpha$: $abs(f(t))<=M$. Полагая $t=phi(tau)$, получаем функцию
  $f phi(tau)$, аналитическую и ограниченную по модулю той же константой в круге
  $abs(tau)<=rho$. Для нее имеем разложение #eq[$
    f phi(tau)=sum_(q=0)^infinity A_q lr((f)) tau^q,
  $] <eq:painleve-composed-taylor-series>
  откуда #variant-eq([@eq:painleve-composed-taylor-series])[$
    f(1)=f phi(1)=sum_(q=0)^infinity A_q lr((f)).
  $] <eq:painleve-composed-taylor-series-coefficients>
  При этом #eq[$
    abs(f(1)-sum_(q=0)^nu A_q lr((f)))
    <=sum_(q=nu+1)^infinity abs(A_q lr((f)))
    <=M sum_(q=nu+1)^infinity frac(1, rho^q)
    \ =M frac(rho^(-nu), rho-1)
    =2M gamma^(-1) lr((1+gamma/2))^(-nu).
  $] <eq:painleve-logarithmic-taylor-transform>
  Для вычисления $A_q lr((f))$ заметим, что
  $
    f(t)=sum_(k=0)^infinity frac(1, k!) f^((k)) lr((0)) t^k
  $
  в окрестности точки $t=0$ и, следовательно:
  $
    f phi(tau)=f(0)+sum_(k=1)^infinity frac(1, k!) f^((k)) lr((0))
    alpha^k lr([-ln(1-beta tau)])^k.
  $
  Положим:
  $
    (-1)^k lr([ln(1-beta tau)])^k
    =beta^k tau^k k! lr(
      [
        frac(E_k^((k)), k!)+frac(E_(k+1)^((k)), (k+1)!) beta tau
        +frac(E_(k+2)^((k)), (k+2)!) beta^2 tau^2+dots
      ]
    ),
  $
  где $E_(k+j)^((k))$ — числовые коэффициенты, не зависящие ни от $f(t)$, ни от
  $alpha$. Подставляя в разложение для $f phi(tau)$, получим степенной ряд:
  $
    f phi(tau)=f(0)+sum_(q=1)^infinity frac((beta tau)^q, q!) lr(
      [
        E_q^((q)) alpha^q f^((q)) lr((0))
        +E_q^((q-1)) alpha^(q-1) f^((q-1)) lr((0))+dots
        +E_q^((1)) alpha f' lr((0))
      ]
    ).
  $
  Сравнивая с @eq:painleve-composed-taylor-series, находим: #eq[$
    A_0 lr((f))=f(0), quad
    A_q lr((f))=frac(beta^q, q!) sum_(j=1)^q E_q^((j)) alpha^j
    f^((j)) lr((0)) quad (q>=1).
  $] <eq:painleve-polynomial-approximants>
  Чтобы найти $E_q^((j))$, положим $f(t)=e^t$; тогда
  $
    f phi(tau)=exp[-alpha ln(1-beta tau)]=(1-beta tau)^(-alpha)
    \ =sum_(q=0)^infinity frac((beta tau)^q, q!)
    alpha(alpha+1)dots(alpha+q-1).
  $
  Следовательно,
  $
    A_q lr((e^t))=frac(beta^q, q!)alpha(alpha+1)dots(alpha+q-1);
  $
  #source(501)
  так как в данном случае $f^((j)) lr((0))=1$, то формула
  @eq:painleve-polynomial-approximants дает:
  $
    A_q lr((e^t))=frac(beta^q, q!)sum_(j=1)^q E_q^((j)) alpha^j.
  $
  Из сравнения двух выражений для $A_q lr((e^t))$ вытекает, что числа
  $E_q^((j))$ являются коэффициентами при $alpha^j$ в разложении многочлена
  $alpha(alpha+1)dots(alpha+q-1)$. Это позволяет записывать $A_q lr((f))$ в
  общем случае в виде следующего _символического произведения_: #variant-eq(
    [@eq:painleve-polynomial-approximants],
  )[$
    A_q lr((f))=frac(beta^q, q!)alpha f'
    (alpha f'+1)(alpha f'+2)dots(alpha f'+q-1), quad q>=1.
  $] <eq:painleve-symbolic-differential-product>

  Применим полученные сведения к приближению функции $(1-w)^(-1)$. Построим
  сначала для каждого $n>=1$ область $G_n$
  (рис.~@fig:painleve-tangent-notch-domain); размеры ее зависят от выбора числа
  $H_n>4pi$. Мы произведем этот выбор несколько позже. Заметим, что числа $H_n$
  будут, возрастая, стремиться к бесконечности так, что $lr({G_n})$ образует
  последовательность вложенных областей, сходящуюся к области $G$ —
  прямолинейной звезде функции $(1-w)^(-1)$. Пусть $w_0$ — любая точка $G_n$.
  Тогда $f(t)=(1-t w_0)^(-1)$ будет функцией, аналитической во всех точках
  отрезка $0<=t<=1$, причем $f(1)=(1-w_0)^(-1)$.

  #figure(painleve-notch-domain(), kind: image, caption: [])
  <fig:painleve-tangent-notch-domain>
  #figure(painleve-inverted-domain(), kind: image, caption: [])
  <fig:painleve-inverted-notch-domain>

  Чтобы оценить максимум модуля $f(t)$ в некоторой области $g_alpha$ (см.
  рис.~@fig:painleve-logarithmic-strip-domains), содержащей этот отрезок, и
  затем воспользоваться неравенством @eq:painleve-logarithmic-taylor-transform,
  подвергнем область $G_n$ преобразованию: $t=1/w$. Тогда получим область $B_n$,
  изображенную на рис.~@fig:painleve-inverted-notch-domain. Обозначим ее границу
  через $b_n$; подобно границе области $G_n$ она состоит из двух дуг окружностей
  и двух прямолинейных отрезков. Так как полюс $t_0=w_0^(-1)$ функции
  $f(t)=(1-t w_0)^(-1)$ принадлежит $B_n$, то для применения оценки
  @eq:painleve-logarithmic-taylor-transform к $f(t)$ достаточно потребовать,
  чтобы замкнутая область $g_alpha$, содержащая отрезок $[0,1]$, находилась
  внутри контура $b_n$. В свою очередь это условие будет выполнено, если
  прямоугольник $d_alpha$: $-alpha ln 2<op("Re") t<1+alpha ln 2$,
  $abs(op("Im") t)<alpha pi/2$ будет лежать внутри $b_n$. Рассмотрим наибольший
  прямоугольник со сторонами, параллельными осям координат, вписанный в $b_n$
  (см. рис.~@fig:painleve-inverted-notch-domain).

  #source(502)
  Очевидно, что высота его равна удвоенной ординате точки $cal(T)$ — образа
  точки $w=H_n e^(-i theta_n)$ при отображении $t=w^(-1)$. Поэтому половина
  высоты прямоугольника равна $H_n^(-1) sin theta_n=2pi H_n^(-2)$ (см.
  рис.~@fig:painleve-tangent-notch-domain). Далее, абсолютная величина абсциссы
  точки $S$ совпадает с абсциссой точки $cal(T)$, т.~е. равна
  $H_n^(-1) cos theta_n=H_n^(-1) sqrt(1-4pi^2 H_n^(-2))
  >frac(sqrt(3), 2)H_n^(-1)>frac(1, 2)H_n^(-1)>2pi H_n^(-2)$
  ($H_n>4pi$). Наконец, абсцисса $U$ превосходит $O Q$, где $Q$ — центр
  окружности, на которой лежит $U$. Так как
  $
    O Q=O V sec theta_n=sec^2 theta_n=(1-4pi^2 H_n^(-2))^(-1)
    >1+4pi^2 H_n^(-2),
  $
  то абсцисса точки $U$ превосходит $1+2pi H_n^(-2)$. Положим, #eq[$
    alpha_nu=2H_nu^(-2);
  $] <eq:painleve-domain-radius-parameters>
  тогда для любого $nu>=n$ прямоугольник $d_(alpha_nu)$ будет лежать внутри
  только что рассмотренного, причем расстояние между их границами будет не
  меньше, чем $pi H_n^(-2)$. Отсюда следует, что соответствующая область
  $g_(alpha_nu)$ будет лежать внутри контура $b_n$ при всех $nu>=n$, причем
  расстояние между $g_(alpha_nu)$ и $b_n$ будет больше $pi H_n^(-2)$.

  Оценим теперь $abs(f(t))=abs((1-w_0 t)^(-1))$, $w_0 in G_n$,
  $t in g_(alpha_nu)$, $nu>=n$; заметим, что $abs(t)<2$. Если $abs(w_0)<1/3$, то
  $
    frac(1, abs(1-w_0 t))<=frac(1, 1-abs(w_0)abs(t))<3<pi^(-1)H_n^2;
  $
  если же $abs(w_0)>=1/3$, то $abs(t_0)=abs(w_0^(-1))<=3$, и так как
  $t_0=w_0^(-1) in B_n$, то
  $
    frac(1, abs(1-w_0 t))=frac(abs(t_0), abs(t_0-t))
    <frac(3, pi)H_n^2<H_n^2.
  $
  Итак, #eq[$
    abs(f(t))=abs((1-w_0 t)^(-1))<H_n^2, quad
    w_0 in G_n, quad t in g_(alpha_nu), quad nu>=n.
  $] <eq:painleve-cauchy-polynomial-error>
  Применим оценку @eq:painleve-logarithmic-taylor-transform к функции
  $f(t)=(1-t w)^(-1)$ ($w in G_n$, $t in g_(alpha_nu)$, $nu>=n$). В данном
  случае $f^((j)) lr((0))=j!w^j$, поэтому $A_q lr((f))$, определяемые формулами
  @eq:painleve-polynomial-approximants, являются многочленами степени $q$
  относительно $w$. Именно:
  $
    A_0 lr((f))=1; quad A_q lr((f))=frac(beta_nu^q, q!)
    sum_(j=1)^q E_q^((j)) alpha_nu^((j)) j!w^j,
  $
  где #eq[$
    alpha_nu=2H_nu^(-2), quad
    beta_nu=1-exp(-alpha^(-1))=1-exp lr((-frac(1, 2)H_nu^2)).
  $] <eq:painleve-rational-polynomial-approximants>
  Положим: #eq[$
    p_0 lr((w))=1, quad p_nu lr((w))=1+sum_(q=1)^nu A_q lr((f))
    \ =1+sum_(j=1)^nu j!alpha_nu^j w^j
    sum_(q=1)^nu E_q^((j))frac(beta_nu^q, q!).
  $] <eq:painleve-polynomial-taylor-coefficients>

  #source(503)
  Формула @eq:painleve-logarithmic-taylor-transform дает для $f(1)=(1-w)^(-1)$ в
  каждой точке $w in overline(G)_n$ при $nu>=n$:
  $
    abs((1-w)^(-1)-p_nu lr((w)))
    <2M gamma_nu^(-1) lr((1+gamma_nu/2))^(-nu).
  $
  Здесь $gamma_nu=exp lr((-frac(1, 2)H_nu^2))$ и в силу
  @eq:painleve-cauchy-polynomial-error можно положить $M=H_n^2$. Представим
  $2H_n^2 gamma_nu^(-1) lr((1+gamma_nu/2))^(-nu)$ в виде
  $
    exp lr({frac(1, 2)H_nu^2-nu ln lr((1+gamma_nu/2))+2ln H_n+ln 2}).
  $
  Чтобы эта величина стремилась к $0$ при $nu->infinity$, очевидно, необходимо
  обеспечить стремление к $-infinity$ разности
  $
    frac(1, 2)H_nu^2-frac(1, 2)nu gamma_nu
    =-frac(1, 2)lr([nu exp lr((-frac(1, 2)H_nu^2))-H_nu^2]),
  $
  а для этого в свою очередь достаточно наложить следующее условие на $H_nu$:
  #eq[$
    2H_nu^2 exp lr((frac(1, 2)H_nu^2))<=nu
  $] <eq:painleve-slow-radius-sequence>
  при всех достаточно больших $nu$ (можно, например, взять $H_nu=c sqrt(ln nu)$,
  где $0<c<sqrt(2)$).

  Мы будем предполагать в дальнейшем, что условие
  @eq:painleve-slow-radius-sequence выполнено. Тогда
  $
    nu exp lr((-frac(1, 2)H_nu^2))-H_nu^2
    >=frac(1, 2)nu exp lr((-frac(1, 2)H_nu^2))
  $
  и, следовательно, для любого $epsilon>0$ ($epsilon<1$): #eq[$
    abs((1-w)^(-1)-p_nu lr((w)))
    <exp lr({-frac(1-epsilon, 4)nu exp lr((-frac(1, 2)H_nu^2))})
  $] <eq:painleve-polynomial-exponential-error>
  для всех $w in overline(G)_n$ и $nu>=n>n(epsilon)$.

  При $nu=n$ из @eq:painleve-polynomial-exponential-error следует, что формула
  #eq[$
    (1-w)^(-1)=lim_(n->infinity)p_n lr((w))
    \ =lim_(n->infinity)lr(
      {1+sum_(j=1)^n j!alpha_n^j w^j
        sum_(q=1)^n E_q^((j))frac(beta_n^q, q!)}
    )
  $] <eq:painleve-polynomial-star-limit>
  справедлива для всех $w in G$, причем сходимость последовательности
  $lr({p_n lr((w))})$ является равномерной внутри $G$. Поэтому в разложении
  @eq:runge-cauchy-kernel-polynomials предыдущего пункта можно полагать
  $P_0 lr((w))=p_0 lr((w))=1$, $P_n lr((w))=p_n lr((w))-p_(n-1) lr((w))$ при
  $n>=1$.
]

#petit[
  #point() <pt:universal-gap-summation> В этом пункте мы дадим решение задачи об
  аналитическом продолжении функции в ее звезде, отличное от изложенного в
  п.~@pt:straight-star-continuation. Именно, докажем следующую *теорему*:
  #metadata(none)<thm:universal-gap-star-summation>
  _какова бы ни была возрастающая последовательность натуральных чисел
  $lr({m_nu})$, удовлетворяющая условию $frac(m_(nu+1), m_nu)->+infinity$, для
  нее можно найти последовательность действительных чисел $lr({theta_k})$ такую,
  что для каждой функции $f(z)$, аналитической в некоторой точке $z_0$, имеет
  место разложение:_ #eq[$
    f(z)=lim_(nu->infinity)lr(
      {
        sum_(k=0)^(m_(2nu-1)) frac(f^((k)) lr((z_0)), k!)(z-z_0)^k
        \ +sum_(k=m_(2nu-1)+1)^(m_(2nu))
        theta_k frac(f^((k)) lr((z_0)), k!)(z-z_0)^k
      }
    ),
  $] <eq:universal-gap-star-expansion>
  _равномерно сходящееся внутри всей звезды $S_(e_0)$ функции $f(z)$._

  #source(504)
  Здесь важно подчеркнуть, что последовательности $lr({m_nu})$ и $lr({theta_k})$
  не зависят от функции $f(z)$. Доказательство этой теоремы сведется к разбиению
  степенного ряда $sum_(k=0)^infinity w^k$ на сумму двух степенных рядов:
  $sum_(k=0)^infinity theta_k w^k$ и $sum_(k=0)^infinity lr((1-theta_k))w^k$,
  каждый из которых обладает подпоследовательностью частичных сумм, равномерно
  сходящейся в области $G$, границей которой является полупрямая $w=u>=1$.

  Вообще степенной ряд $sum_(k=0)^infinity a_k lr((w-w_0))^k$ с конечным
  радиусом сходимости $R$ называется
  #idx("Ряд сверхсходящийся", target: <def:overconvergent-power-series>)
  #defined-term[#metadata(
      none,
    )<def:overconvergent-power-series>сверхсходящимся], если существует
  подпоследовательность его частичных сумм
  $lr({sum_(k=0)^(n_nu)a_k lr((w-w_0))^k})$, равномерно сходящаяся внутри
  какой-либо области, содержащей круг $abs(w-w_0)<R$ в качестве правильной
  части. Легко видеть, что сам ряд $sum_(k=0)^infinity w^k$ не обладает
  свойством сверхсходимости. В самом деле, никакая подпоследовательность его
  частичных сумм $sum_(k=0)^(n_nu)w^k=frac(1-w^(n_nu+1), 1-w)$ не может
  сходиться в точках, лежащих вне единичного круга. Отсюда следует, что если
  $
    sum_(k=0)^infinity w^k=sum_(k=0)^infinity theta_k w^k
    +sum_(k=0)^infinity lr((1-theta_k))w^k
  $
  и оба ряда в правой части являются сверхсходящимися, то необходимо должны
  выполняться условия: #eq[$
    limsup_(k->infinity) root(k, abs(theta_k))
    =limsup_(k->infinity) root(k, abs(1-theta_k))=1.
  $] <eq:gap-multiplier-unit-radius-condition>
  Действительно, $limsup_(k->infinity)root(k, abs(theta_k))<=1$ и
  $limsup_(k->infinity)root(k, abs(1-theta_k))<=1$; если допустить, например,
  что $limsup_(k->infinity)root(k, abs(theta_k))<1$, то радиус сходимости ряда
  $sum_(k=0)^infinity theta_k w^k$ будет больше $1$. Так как ряд
  $sum_(k=0)^infinity lr((1-theta_k))w^k$, по предположению, сверхсходится, то
  существует возрастающая последовательность натуральных чисел $lr({n_nu})$
  такая, что последовательность $lr({sum_(k=0)^(n_nu) lr((1-theta_k))w^k})$
  равномерно сходится в некоторой окрестности точки $w_0$, $abs(w_0)=1$. Но ряд
  $sum_(k=0)^infinity theta_k w^k$ равномерно сходится в некоторой окрестности
  любой точки единичной окружности; поэтому
  #source(505)
  последовательность
  $
    lr(
      {sum_(k=0)^(n_nu)w^k=sum_(k=0)^(n_nu)theta_k w^k
        +sum_(k=0)^(n_nu) lr((1-theta_k))w^k}
    )
  $
  будет также равномерно сходиться в окрестности точки единичной окружности,
  что, как мы видели, невозможно.

  Для дальнейшего целесообразно рассматривать множество всех функций,
  аналитических в области $G$, как
  #idx(
    "Векторное топологическое пространство",
    target: <def:analytic-functions-compact-convergence-space>,
  )
  #idx(
    "Пространство",
    "векторное топологическое",
    target: <def:analytic-functions-compact-convergence-space>,
  )
  #defined-term[#metadata(
      none,
    )<def:analytic-functions-compact-convergence-space>
    векторное] топологическое пространство (полное). Его можно метризовать так,
  чтобы сходимость по норме была эквивалентна равномерной сходимости внутри $G$.
  Для этого достаточно положить:
  #idx(
    "Норма",
    "соответствующая равномерной сходимости внутри области",
    target: <eq:analytic-functions-compact-convergence-fnorm>,
  )
  #eq[$
    norm(f)=sum_(k=1)^infinity frac(1, 2^k)frac(M_k, 1+M_k),
  $] <eq:analytic-functions-compact-convergence-fnorm>
  где $M_k=max_(Gamma_k)abs(f(w))$, $Gamma_k$ — граница области $G_k$, а
  $lr({G_k})$ — области, построенные в п.~@pt:painleve-polynomial-approximation.

  Очевидно, что $norm(g+h)<=norm(g)+norm(h)$; в самом деле, если
  $m_k=max abs(g)$ и $mu_k=max abs(h)$, то
  $
    frac(m_k+mu_k, 1+m_k+mu_k)
    <=frac(m_k, 1+m_k)+frac(mu_k, 1+mu_k).
  $
  Далее, из @eq:analytic-functions-compact-convergence-fnorm имеем при любом
  $k>=1$: #eq[$
    frac(1, 2^k)frac(M_k, 1+M_k)<=norm(f)<=M_k+frac(1, 2^k).
  $] <eq:rapid-polynomial-degree-sequence>
  Если последовательность функций $lr({f_n lr((w))})$ сходится к нулю равномерно
  внутри $G$, то при любом $k>=1$ имеем:
  $M_k^((n))=max_(Gamma_k)abs(f_n lr((w)))->0$ и, следовательно, $norm(f_n)->0$.
  Обратно: из условия $norm(f_n)->0$ следует, что
  $2^(-k)frac(M_k^((n)), 1+M_k^((n)))->0$ при любом $k>=1$, т.~е.
  $lr({f_n lr((w))})$ сходится к нулю равномерно внутри $G$.

  Докажем теперь две леммы.

  #numbered-lemma[
    Пусть положительные числа $Delta_n$ удовлетворяют условиям: #eq[$
      Delta_n>=2ln H_n.
    $] <eq:slow-lemma-decay-sequence>
    Тогда каждое соотношение #eq[$
      norm(f)<exp(-n Delta_n)=delta_n
    $] <eq:lemma-polynomial-jet-and-degree>
    влечет за собой неравенство #eq[$
      norm(sum_(k=0)^n frac(f^((k)) lr((0)), k!)w^k)
      <2^(n+1)exp lr((-frac(1, 3)n Delta_n))+2^(-n)=o(1).
    $] <eq:lemma-polynomial-jet-definition>
  ] <lem:polynomial-small-jet-fnorm>
  Для постоянной функции утверждение очевидно; далее считаем функцию
  непостоянной. В самом деле: #eq[$
    norm(sum_(k=0)^n frac(f^((k)) lr((0)), k!)w^k)
    <max_(overline(G)_n) abs(sum_(k=0)^n frac(f^((k)) lr((0)), k!)w^k)
    +2^(-n)=mu_n+2^(-n).
  $] <eq:lemma-polynomial-jet-decay>

  #source(506)
  Так как круг $abs(w)<1-2pi H_n^(-1)$ принадлежит $overline(G)_n$, то
  $
    abs(frac(f^((k)) lr((0)), k!))<M_n lr((1-2pi H_n^(-1)))^(-k),
  $
  где $M_n=max_(overline(G)_n)abs(f(w))$; кроме того, $abs(w)<=H_n$, если
  $w in overline(G)_n$. Поэтому
  $
    mu_n<M_n sum_(k=0)^n H_n^k lr((1-2pi H_n^(-1)))^(-k)
    <M_n lr((n+1))H_n^n lr((1-2pi H_n^(-1)))^(-n)
    \ =M_n exp lr({n ln H_n+ln(n+1)-n ln(1-2pi H_n^(-1))}).
  $
  В показателе главным членом является, очевидно, $n ln H_n$. В силу
  @eq:slow-lemma-decay-sequence
  $
    n ln H_n<=frac(1, 2)n Delta_n.
  $
  Следовательно, #eq[$
    mu_n<M_n exp lr((frac(2, 3)n Delta_n))
  $] <eq:lemma-polynomial-fnorm-decay>
  при всех $n$ достаточно больших.

  Чтобы оценить $M_n$, заметим сначала, что в силу
  @eq:rapid-polynomial-degree-sequence
  $
    frac(M_n, 1+M_n)<2^n norm(f).
  $
  Из условия @eq:lemma-polynomial-jet-and-degree следует, что
  $2^n norm(f)<2^n delta_n=o(1)$; поэтому при всех $n$ достаточно больших
  $2^n norm(f)<2^(-1)$, откуда
  $
    M_n<frac(2^n norm(f), 1-2^n norm(f))
    <2^(n+1)norm(f)<2^(n+1)exp(-n Delta_n).
  $
  Теперь неравенство @eq:lemma-polynomial-fnorm-decay дает:
  $
    mu_n<2^(n+1)exp lr((-frac(1, 3)n Delta_n))
  $
  и, наконец, в силу @eq:lemma-polynomial-jet-decay
  $
    norm(sum_(k=0)^n frac(f^((k)) lr((0)), k!)w^k)
    <2^(n+1)exp lr((-frac(1, 3)n Delta_n))+2^(-n)=o(1).
  $
  Лемма~@lem:polynomial-small-jet-fnorm доказана.

  Пусть $lr({lambda_n})$ — последовательность положительных чисел такая, что
  разности $lambda_(n+1)-lambda_n$ стремятся к $+infinity$. Можно положить,
  например, $lambda_n=n ln(n+1)$; тогда $lambda_(n+1)-lambda_n approx ln n$.
  Вообще же эти разности могут иметь сколь угодно медленный рост. Фиксируя такую
  последовательность, положим: #eq[$
    m_n=lr([e^(lambda_n)]), quad
    N_n=m_n lr([Delta_(m_n)])^2, quad pi_n lr((w))=p_(m_n) lr((w)).
  $] <eq:gap-approximation-slow-radii>
  Здесь $Delta_nu$ — числа, фигурирующие в
  лемме~@lem:polynomial-small-jet-fnorm, $p_nu lr((w))$ — многочлены,
  определенные формулами @eq:painleve-polynomial-taylor-coefficients. Заметим,
  что в силу определения $pi_n lr((w))$ есть многочлен степени $m_n$.

  Выберем $H_nu$ возрастающими и достаточно медленно стремящимися к
  бесконечности и положим $Delta_nu=3ln H_nu$. Такой выбор можно сделать
  одновременно с условием @eq:painleve-slow-radius-sequence и приведенными ниже
  условиями @eq:gap-approximation-decay-choice и
  @eq:gap-approximation-degree-sequence, требуя последние лишь при всех
  достаточно больших $n$. Действительно, для
  $d_n=lambda_(n+1)-lambda_n->infinity$ числа $b_n=inf_(j>=n)d_j$ не убывают и
  стремятся к бесконечности. Если $r(j)=max lr({n:m_n<=j})$, то на достаточно
  далеком хвосте можно взять
  $
    H_j=lr((2-frac(1, j+1)))max lr((H_0, b_(r(j)-1)^(1/4))),
    quad H_0>4pi,
  $
  а конечное начало выбрать возрастающим. Тогда $H_(m_(n+1))^2=o(d_n)$,
  $Delta_(m_n)=O(ln d_n)$, $H_j^2=O(sqrt(ln j))$, и все три требуемых условия
  выполняются. Кроме того, $delta_nu=exp(-nu Delta_nu)$ не возрастают
  #ed-note[Одних поточечных ограничений на $Delta_n$ недостаточно для
    монотонности $delta_n$. Выбор вспомогательных последовательностей нужен лишь
    на достаточно далеком хвосте; конечное число начальных членов не влияет на
    последующие утверждения о сходимости.].

  Подчиним числа $lr({Delta_nu})$ еще следующему условию: #eq[$
    Delta_(m_n)<exp lr({frac(1, 3)(lambda_(n+1)-lambda_n)}).
  $] <eq:gap-approximation-decay-choice>

  #source(507)
  В силу @eq:slow-lemma-decay-sequence это налагает ограничения на возможный
  рост чисел $H_(m_n)$, определяющих размеры областей $G_(m_n)$. Эти числа мы
  подчиним дальнейшим ограничениям: #eq[$
    H_(m_(n+1))^2<frac(2, 3)(lambda_(n+1)-lambda_n).
  $] <eq:gap-approximation-degree-sequence>

  #numbered-lemma[
    Многочлены последовательности $lr({pi_n lr((w))=p_(m_n) lr((w))})$
    удовлетворяют при всех достаточно больших $n$ неравенствам: #eq[$
      norm((1-w)^(-1)-pi_(n+1) lr((w)))
      <2^(-n-1)exp(-m_n Delta_(m_n)).
    $] <eq:gap-approximation-fnorm-error>
  ] <lem:gap-subsequence-rational-approximation>
  Заметим, что из условий $lambda_(n+1)-lambda_n->+infinity$ и
  @eq:gap-approximation-slow-radii следует, что #eq[$
    n=o(lambda_n)=o(m_n).
  $] <eq:gap-degree-intermediate-sequence>
  Далее, в силу @eq:gap-approximation-slow-radii и
  @eq:gap-approximation-decay-choice:
  $
    frac(m_(n+1), N_n)=frac(m_(n+1), m_n lr([Delta_(m_n)])^2)
    approx frac(exp(lambda_(n+1)-lambda_n), Delta_(m_n)^2)
    >exp lr({frac(1, 3)(lambda_(n+1)-lambda_n)}).
  $
  Следовательно, для всех достаточно больших $n$ #eq[$
    m_(n+1)>N_n quad "и" quad H_(N_n)<H_(m_(n+1)).
  $] <eq:gap-degree-asymptotic-bound>
  Оценим норму $norm((1-w)^(-1)-pi_(n+1) lr((w)))$, пользуясь неравенствами
  @eq:rapid-polynomial-degree-sequence и
  @eq:painleve-polynomial-exponential-error (в последнем мы заменим $nu$ через
  $m_(n+1)$ и $n$ через $N_n$):
  $
    norm((1-w)^(-1)-pi_(n+1) lr((w)))
    =norm((1-w)^(-1)-p_(m_(n+1)) lr((w)))
    \ <max_(Gamma_(N_n))abs((1-w)^(-1)-p_(m_(n+1)) lr((w)))+2^(-N_n)
    \ <lr(
      {exp lr(
          {-frac(1-epsilon, 4)m_(n+1)
            e^(-frac(1, 2)H_(m_(n+1))^2)}
        )}
    )+exp(-N_n ln 2).
  $
  В силу @eq:gap-approximation-slow-radii и
  @eq:gap-approximation-degree-sequence
  $
    m_(n+1)e^(-frac(1, 2)H_(m_(n+1))^2)
    >lr([e^(lambda_(n+1))])e^(-frac(1, 3)(lambda_(n+1)-lambda_n))
    \ >(1-epsilon')exp lr((frac(2, 3)lambda_(n+1)+frac(1, 3)lambda_n)).
  $
  Поэтому #eq[$
    norm((1-w)^(-1)-pi_(n+1) lr((w)))
    \ <exp lr(
      {-frac(1-epsilon'', 4)
        e^(frac(2, 3)lambda_(n+1)+frac(1, 3)lambda_n)}
    )+exp(-N_n ln 2).
  $] <eq:gap-approximation-error-logarithm>
  Чтобы вывести из @eq:gap-approximation-error-logarithm неравенство
  @eq:gap-approximation-fnorm-error, перепишем последнее в виде:
  $
    norm((1-w)^(-1)-pi_(n+1) lr((w)))
    <exp lr({-(m_n Delta_(m_n)+(n+1)ln 2)}).
  $
  Теперь достаточно доказать, что отношение абсолютной величины последнего
  показателя к абсолютным величинам каждого из показателей в правой части
  @eq:gap-approximation-error-logarithm есть величина бесконечно малая (при
  $n->infinity$). В самом деле, в силу @eq:gap-approximation-slow-radii,
  @eq:gap-approximation-decay-choice и
  @eq:gap-degree-intermediate-sequence
  $
    frac(
      m_n Delta_(m_n)+(n+1)ln 2,
      exp(frac(2, 3)lambda_(n+1)+frac(1, 3)lambda_n)
    )
    \ <lr(
      {e^(lambda_n)e^(frac(1, 3)(lambda_(n+1)-lambda_n))
        +(n+1)ln 2}
    )e^(-frac(2, 3)lambda_(n+1)-frac(1, 3)lambda_n)
    \ =e^(-frac(1, 3)(lambda_(n+1)-lambda_n))
    +(n+1)ln 2 e^(-frac(2, 3)lambda_(n+1)-frac(1, 3)lambda_n)
    ->0 quad "при" n->infinity.
  $

  #source(508)
  Аналогично в силу @eq:gap-approximation-slow-radii и
  @eq:gap-degree-intermediate-sequence
  $
    frac(m_n Delta_(m_n)+(n+1)ln 2, N_n)
    approx frac(m_n Delta_(m_n)+(n+1)ln 2, m_n Delta_(m_n)^2)
    \ =frac(1, Delta_(m_n))+frac((n+1)ln 2, m_n Delta_(m_n)^2)
    ->0 quad "при" n->infinity.
  $
  Лемма~@lem:gap-subsequence-rational-approximation доказана.

  Теперь можно перейти к доказательству основной теоремы этого пункта.
  Рассмотрим два ряда многочленов: #eq[$
    sum_(j=1)^infinity lr({pi_(2j) lr((w))-pi_(2j-1) lr((w))})
    quad "и" quad
    sum_(j=1)^infinity lr({pi_(2j-1) lr((w))-pi_(2j-2) lr((w))}),
  $] <eq:gap-polynomial-even-odd-decomposition>
  причем положим $pi_0 lr((w))=0$. По
  лемме~@lem:gap-subsequence-rational-approximation имеем: #eq[$
    norm(pi_(n+1) lr((w))-pi_n lr((w)))
    <2^(-n-1)exp(-m_n Delta_(m_n))
    \ +2^(-n)exp(-m_(n-1)Delta_(m_(n-1)))
    <2^(-n+1)exp(-m_(n-1)Delta_(m_(n-1)))
    =2^(-n+1)delta_(m_(n-1)).
  $] <eq:gap-even-odd-convergent-series>
  Отсюда вытекает, что ряды @eq:gap-polynomial-even-odd-decomposition сходятся
  по норме и, следовательно, представляют функции, аналитические в этой области.
  В частности, эти функции будут аналитическими в единичном круге.

  Положим: #eq[$
    sum_(j=1)^infinity lr({pi_(2j) lr((w))-pi_(2j-1) lr((w))})=phi(w),
    \ sum_(j=1)^infinity lr({pi_(2j-1) lr((w))-pi_(2j-2) lr((w))})=psi(w).
  $] <eq:gap-polynomial-jet-agreement>
  Замечая, что #eq[$
    phi(w)+psi(w)=sum_(k=1)^infinity lr({pi_k lr((w))-pi_(k-1) lr((w))})
    \ =lim_(k->infinity)pi_k lr((w))=(1-w)^(-1),
  $] <eq:gap-complementary-real-multipliers>
  будем иметь в единичном круге: #eq[$
    phi(w)=sum_(k=0)^infinity theta_k w^k, quad
    psi(w)=sum_(k=0)^infinity lr((1-theta_k))w^k,
  $] <eq:gap-polynomial-piece-coefficients>
  где #eq[$
    theta_k=frac(1, k!)phi^((k)) lr((0))
    =sum_(j=1)^infinity frac(1, k!)
    lr({pi_(2j)^((k)) lr((0))-pi_(2j-1)^((k)) lr((0))}),
  $] <eq:gap-multiplier-subsequence-definition>
  и при $k>=1$ по формулам @eq:painleve-polynomial-taylor-coefficients, где
  нужно положить $nu=m_nu=lr([e^(lambda_nu)])$: #eq[$
    frac(1, k!)pi_nu^((k)) lr((0))
    =k!alpha_(m_nu)^k sum_(q=1)^(m_nu)
    E_q^((k))frac(beta_(m_nu)^q, q!).
  $] <eq:gap-subsequence-polynomial-coefficients>
  При $k=0$ имеем $pi_nu lr((0))=1$ ($nu>=1$), поэтому $theta_0=0$. Из формул
  @eq:gap-multiplier-subsequence-definition и
  @eq:gap-subsequence-polynomial-coefficients следует, что все числа $theta_n$
  являются действительными.

  #source(509)
  Убедимся с помощью леммы~@lem:polynomial-small-jet-fnorm в том, что
  последовательности #eq[$
    lr({sum_(k=0)^(m_(2n))theta_k w^k}) quad "и" quad
    lr({sum_(k=0)^(m_(2n-1)) lr((1-theta_k))w^k})
  $] <eq:gap-even-odd-difference-decay>
  равномерно сходятся внутри $G$ и, следовательно, оба ряда
  @eq:gap-polynomial-piece-coefficients являются сверхсходящимися. Отсюда по
  замечанию, сделанному в начале этого пункта, будет вытекать, что #eq[$
    limsup_(k->infinity)root(k, abs(theta_k))
    =limsup_(k->infinity)root(k, abs(1-theta_k))=1.
  $] <eq:gap-multiplier-complement-unit-radius>
  Установим сверхсходимость ряда $sum_(k=0)^infinity theta_k w^k$. Положим #eq[$
    sum_(j=1)^nu lr({pi_(2j) lr((w))-pi_(2j-1) lr((w))})=Pi_nu lr((w));
  $] <eq:gap-multiplier-tail-polynomial>
  очевидно, $Pi_nu lr((w))$ — многочлен степени $m_(2nu)$. В силу определения
  $phi(w)$ и неравенств @eq:gap-even-odd-convergent-series имеем: #eq[$
    norm(phi(w)-Pi_nu lr((w)))
    <=sum_(j=nu+1)^infinity norm(pi_(2j) lr((w))-pi_(2j-1) lr((w)))
    \ <sum_(j=nu+1)^infinity 2^(-2j+2)delta_(m_(2j-2))
    <delta_(m_(2nu))sum_(j=nu+1)^infinity 2^(-2j+2)<delta_(m_(2nu)).
  $] <eq:gap-multiplier-tail-decay>
  По лемме~@lem:polynomial-small-jet-fnorm отсюда следует, что
  $
    norm(
      sum_(k=0)^(m_(2nu))frac(1, k!)
      lr({phi^((k)) lr((0))-Pi_nu^((k)) lr((0))})w^k
    )
    ->0 quad "при" nu->infinity,
  $
  т.~е. что последовательность многочленов
  $
    lr(
      {sum_(k=0)^(m_(2nu))frac(1, k!)phi^((k)) lr((0))w^k
        -sum_(k=0)^(m_(2nu))frac(1, k!)Pi_nu^((k)) lr((0))w^k}
    )
  $
  равномерно сходится к $0$ внутри $G$.

  Но
  $
    sum_(k=0)^(m_(2nu))frac(1, k!)phi^((k)) lr((0))w^k
    =sum_(k=0)^(m_(2nu))theta_k w^k,
    \ "а" quad sum_(k=0)^(m_(2nu))frac(1, k!)Pi_nu^((k)) lr((0))w^k
    =Pi_nu lr((w))
  $
  (напоминаем, что $Pi_nu lr((w))$ — многочлен степени $m_(2nu)$). Так как, в
  силу определения $Pi_nu lr((w))$, последовательность $lr({Pi_nu lr((w))})$
  сходится к $phi(w)$ равномерно внутри $G$, то и последовательность
  $lr({sum_(k=0)^(m_(2nu))frac(1, k!)phi^((k)) lr((0))w^k})$ должна сходиться к
  $phi(w)$ равномерно внутри $G$.

  #source(510)
  Итак #eq[$
    lim_(nu->infinity)sum_(k=0)^(m_(2nu))theta_k w^k=phi(w).
  $] <eq:gap-geometric-subsequence-reconstruction>
  Аналогично получим: #eq[$
    lim_(nu->infinity)sum_(k=0)^(m_(2nu-1)) lr((1-theta_k))w^k=psi(w).
  $] <eq:gap-cauchy-kernel-transfer>
  В результате мы доказали, что имеет место формула #eq[$
    (1-w)^(-1)=lim_(nu->infinity)lr(
      {
        sum_(k=0)^(m_(2nu))theta_k w^k
        +sum_(k=0)^(m_(2nu-1)) lr((1-theta_k))w^k
      }
    )
    \ =lim_(nu->infinity)lr(
      {
        sum_(k=0)^(m_(2nu-1))w^k
        +sum_(k=m_(2nu-1)+1)^(m_(2nu))theta_k w^k
      }
    ),
  $] <eq:gap-cauchy-complement-transfer>
  причем сходимость здесь равномерна внутри области $G$.

  От этого разложения переход к разложению произвольной аналитической функции
  $f(z)$ в ее прямолинейной звезде $S_(e_0)$ совершается совершенно так же, как
  это делалось в п.~@pt:straight-star-continuation, при переходе от
  @eq:runge-cauchy-kernel-polynomials к @eq:mittag-leffler-star-expansion.
  Получаем окончательно: #eq[$
    f(z)=lim_(nu->infinity)lr(
      {
        sum_(k=0)^(m_(2nu-1))frac(f^((k)) lr((z_0)), k!)(z-z_0)^k
        \ +sum_(k=m_(2nu-1)+1)^(m_(2nu))
        theta_k frac(f^((k)) lr((z_0)), k!)(z-z_0)^k
      }
    ),
  $] <eq:universal-gap-final-star-expansion>
  причем сходимость является равномерной внутри $S_(e_0)$.

  Напомним, что здесь
  $
    m_n=lr([e^(lambda_n)]),
  $
  где $lr({lambda_n})$ — произвольная последовательность положительных чисел,
  подчиненная единственному условию:
  $
    lambda_(n+1)-lambda_n->+infinity.
  $
  Мы могли бы, конечно, исходить из любой возрастающей последовательности
  натуральных чисел $lr({m_n})$, подчиненной единственному условию:
  $
    frac(m_(n+1), m_n)->infinity;
  $
  в самом деле, достаточно положить
  $
    lambda_n=ln m_n.
  $
  Основная теорема этого пункта полностью доказана.

  Опираясь на общие свойства сверхсходящихся степенных рядов, можно утверждать,
  что любая последовательность $lr({m_n})$, удовлетворяющая условиям теоремы
  этого пункта, должна также удовлетворять условию
  $
    limsup_(n->infinity)frac(m_(n+1), m_n)>1.
  $

  #source(511)
  Весьма правдоподобно, что для нее должно удовлетворяться и более сильное
  условие:
  $
    limsup_(n->infinity)frac(m_(n+1), m_n)=infinity
  $
  и, в частности, что никакая геометрическая прогрессия $lr({p^n})$ не может
  быть принята в качестве последовательности $lr({m_n})$.
]
