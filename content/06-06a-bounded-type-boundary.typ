#import "main-defs.typ": defined-term, eq, idx, petit, point, source, variant-eq
#import "statements.typ": named-statement
#import "bibliography-style.typ": bib-description
#import "diagrams/06-06a-boundary-approach.typ": (
  angular-square, disk-to-half-plane,
)

== Граничные свойства функций ограниченного вида <sec:bounded-type-boundary>

#petit[
  #point() <pt:fatou-boundary-values>
  #source(239)
  В этом параграфе мы рассмотрим граничные свойства функций ограниченного вида в
  круге $abs(z)<R$, т. е. свойства, связанные с поведением функции $f(z)$, при
  условии, что $z$ приближается к точкам окружности $Gamma_R:abs(z)=R$.

  Пусть сначала $f(z)$ — функция, аналитическая в круге $K_R:abs(z)<R$ и
  ограниченная по модулю: $abs(f(z))<=M$.

  Используя формулу Пуассона @eq:poisson-harmonic-integral, найдем: #metadata(
    none,
  ) <eq:fatou-poisson-integral>
  $
    f(r e^(i theta))-f(0)=1/(2pi) integral_0^(2pi)
    [f(rho e^(i alpha))-f(0)]
    frac(rho^2-r^2, rho^2-2r rho cos(alpha-theta)+r^2) dif alpha,
    quad r<rho<R.
  $
  Интегрируя по частям и замечая, что
  $integral_0^(2pi) [f(rho e^(i alpha))-f(0)] dif alpha=0$, получим:
  $
    f(r e^(i theta))-f(0)=1/(2pi) integral_0^(2pi)
    lr({integral_0^alpha [f(rho e^(i t))-f(0)] dif t})
    frac(
      2r rho(rho^2-r^2) sin(alpha-theta),
      [rho^2-2r rho cos(alpha-theta)+r^2]^2
    ) dif alpha.
  $
  Положим: #eq[$
    integral_0^alpha [f(rho e^(i t))-f(0)] dif t=F_rho (alpha);
  $] <eq:fatou-primitive>
  тогда #eq[$
    f(r e^(i theta))=f(0)+1/(2pi) integral_0^(2pi) F_rho (alpha)
    frac(
      2r rho(rho^2-r^2) sin(alpha-theta),
      [rho^2-2r rho cos(alpha-theta)+r^2]^2
    ) dif alpha.
  $] <eq:fatou-integrated-kernel>
  Очевидно, что ядро последнего интеграла есть производная ядра Пуассона по
  параметру $alpha$, взятая с обратным знаком. Заметим, что семейство функций
  ${F_rho (alpha)}$, $0<rho<R$, в наших условиях равностепенно непрерывно:
  $
    abs(F_rho (alpha_2)-F_rho (alpha_1))
    =abs(integral_(alpha_1)^(alpha_2) [f(rho e^(i t))-f(0)] dif t)
    <=2M abs(alpha_2-alpha_1);
  $
  #source(240)
  кроме того, оно удовлетворяет условиям: #eq[$
    F_rho (0)=F_rho (2pi)=0.
  $] <eq:fatou-primitive-endpoints>
  Следовательно, существует последовательность ${rho_n}$, $rho_n<rho_(n+1)$,
  $rho_n->R$, такая, что ${F_(rho_n) (alpha)}$ равномерно сходится на сегменте
  $[0,2pi]$ к функции $F(alpha)$, удовлетворяющей условиям: #eq[$
    abs(F(alpha_2)-F(alpha_1))<=2M abs(alpha_2-alpha_1),
    quad F(0)=F(2pi)=0.
  $] <eq:fatou-lipschitz-bound>
  Очевидно, что $F(alpha)$ можно продолжить на всю числовую ось как непрерывную
  периодическую функцию с периодом $2pi$.

  Переходя к пределу в формуле @eq:fatou-integrated-kernel (по
  последовательности ${rho_n}$), получим: #eq[$
    f(r e^(i theta))=f(0)+1/(2pi) integral_0^(2pi) F(alpha)
    frac(
      2R r(R^2-r^2) sin(alpha-theta),
      [R^2-2R r cos(alpha-theta)+r^2]^2
    ) dif alpha.
  $] <eq:fatou-limit-integral>
  Мы воспользуемся этой формулой для изучения _#defined-term[#metadata(
      none,
    )<def:radial-boundary-value>радиальных]
  граничных значений_ функции $f(z)$, т. е. значений
  #idx(
    "Граничные значения функции",
    "радиальные",
    target: <def:radial-boundary-value>,
  )
  $ lim_(r->R) f(r e^(i theta)). $
  Докажем, что $lim_(r->R) f(r e^(i theta))$ существует для каждого $theta_0$,
  для которого $F(theta)$ имеет производную $F'(theta_0)=A$ $(!=infinity)$. Не
  ограничивая общности, можно считать $theta_0=0$, так как к этому приводит
  поворот: $z=zeta e^(i theta_0)$.

  Применим формулу @eq:fatou-integrated-kernel при $rho=R$ к функции
  $f(r e^(i theta))=A/R r e^(i theta)$; замечая, что в этом случае
  $F_R (alpha)=A integral_0^alpha e^(i t) dif t=frac(A, i)(e^(i alpha)-1)$,
  найдем: #variant-eq([@eq:fatou-limit-integral])[$
    A/R r e^(i theta)=1/(2pi) integral_0^(2pi) frac(A, i)(e^(i alpha)-1)
    frac(
      2R r(R^2-r^2) sin(alpha-theta),
      [R^2-2R r cos(alpha-theta)+r^2]^2
    ) dif alpha.
  $] <eq:fatou-linear-model>
  Вычитая @eq:fatou-linear-model из @eq:fatou-limit-integral почленно, будем
  иметь: #eq[$
    f(r e^(i theta))=f(0)+frac(A r e^(i theta), R) \
    +1/(2pi) integral_0^(2pi) F_0 (alpha)
    frac(
      2R r(R^2-r^2) sin(alpha-theta),
      [R^2-2R r cos(alpha-theta)+r^2]^2
    ) dif alpha,
  $] <eq:fatou-subtracted-linear-model>
  где $F_0 (alpha)=F(alpha)-frac(A, i)(e^(i alpha)-1)$ удовлетворяет условиям:
  #eq[$
    F_0 (0)=F_0 (2pi)=0 quad "и" quad F'_0 (0)=0.
  $] <eq:fatou-flat-remainder>
  Положим $theta=0$ и, пользуясь периодичностью $F_0 (alpha)$, перепишем
  @eq:fatou-subtracted-linear-model в виде: #eq[$
    f(r)=f(0)+A r/R+1/(2pi) integral_(-pi)^pi F_0 (alpha)
    frac(
      2R r(R^2-r^2) sin alpha,
      [R^2-2R r cos alpha+r^2]^2
    ) dif alpha.
  $] <eq:fatou-radial-remainder>

  #source(241)
  В силу @eq:fatou-flat-remainder для любого $epsilon>0$ существует такое
  $delta>0$, что #defined-term[#metadata(
      none,
    )<eq:fatou-local-remainder-bound>$abs(F_0 (alpha))<epsilon abs(alpha)$] при
  $abs(alpha)<delta$. Разобьем интеграл в правой части формулы
  @eq:fatou-radial-remainder на три слагаемых:
  $1/(2pi) integral_(-pi)^(-delta)$, $1/(2pi) integral_(-delta)^delta$,
  $1/(2pi) integral_delta^pi$. Очевидно, что первое и третье из них стремятся к
  нулю, когда $r->R$. Что касается второго, то его (используя интегрирование по
  частям) можно оценить следующим образом:
  $
    abs(1/(2pi) integral_(-delta)^delta) \
    <=epsilon/(2pi) integral_(-delta)^delta alpha
    frac(
      2R r(R^2-r^2) sin alpha,
      [R^2-2R r cos alpha+r^2]^2
    ) dif alpha \
    =-epsilon/pi frac(delta(R^2-r^2), R^2-2R r cos delta+r^2)
    +epsilon/(2pi) integral_(-delta)^delta
    frac(R^2-r^2, R^2-2R r cos alpha+r^2) dif alpha \
    <epsilon/(2pi) integral_(-pi)^pi
    frac(R^2-r^2, R^2-2R r cos alpha+r^2) dif alpha=epsilon.
  $
  Вследствие произвольной малости $epsilon$ заключаем из формулы
  @eq:fatou-radial-remainder: #eq[$
    lim_(r->R) f(r)=f(0)+A,
  $] <eq:fatou-radial-limit>
  что и требовалось доказать.

  Остается заметить, что функция $F(alpha)$ удовлетворяет условию Липшица
  @eq:fatou-lipschitz-bound на отрезке $[0,2pi]$ и, следовательно, имеет
  конечную производную почти всюду на этом отрезке (см., например,
  #bib-description("Natanson1957", with-note: true), гл. IX).

  Итак, мы доказали следующую #defined-term[#metadata(
      none,
    )<thm:fatou-boundary-values>теорему] Фату: _функция $f(z)$, аналитическая и
  ограниченная по модулю в круге $abs(z)<R$ $(<+infinity)$, имеет радиальные
  граничные значения почти всюду на окружности $abs(z)=R$._
  #idx("Фату теорема", target: <thm:fatou-boundary-values>)

  Иными словами, множество точек этой окружности, в которых радиальные граничные
  значения не существуют, можно заключить внутрь системы дуг (конечной или
  бесконечной, счетной) со сколь угодно малой суммой длин.

  Обозначим $lim_(r->R) f(r e^(i theta))=f(R e^(i theta))$; тогда по формуле
  @eq:fatou-radial-limit
  $ A=F'(theta)=f(R e^(i theta))-f(0) $
  почти всюду на сегменте $[0,2pi]$.

  Поэтому для функции $F(alpha)$ (абсолютно непрерывной, в силу
  @eq:fatou-lipschitz-bound) получаем представление
  $ F(alpha)=integral_0^alpha [f(R e^(i t))-f(0)] dif t. $
  Подставляя в формулу @eq:fatou-limit-integral и интегрируя по частям, найдем:
  #eq[$
    f(r e^(i theta))=f(0)+1/(2pi) integral_0^(2pi)
    [f(R e^(i alpha))-f(0)]
    frac(R^2-r^2, R^2-2R r cos(alpha-theta)+r^2) dif alpha \
    =1/(2pi) integral_0^(2pi) f(R e^(i alpha))
    frac(R^2-r^2, R^2-2R r cos(alpha-theta)+r^2) dif alpha.
  $] <eq:fatou-poisson-boundary-values>
  Следовательно, аналитическая, ограниченная по модулю функция
  $f(r e^(i theta))$ выражается через свои радиальные граничные значения
  интегралом Пуассона (интеграл #source(242)следует здесь понимать в смысле
  интеграла Лебега). Этот результат был также отмечен П. Фату. Впоследствии (Ф.
  Рисс) он был распространен на класс $H_1$, определяемый как класс
  аналитических функций $f(z)$, для которых
  $
    1/(2pi) integral_0^(2pi) abs(f(r e^(i alpha))) dif alpha
    <=C(f)<+infinity, quad 0<r<R.
  $
  Можно показать, что класс $H_1$ содержится как правильная часть в классе всех
  функций ограниченного вида.

  #point() <pt:angular-boundary-values>
  Теорему Фату можно дополнить, доказав, что _для ограниченной по модулю
  аналитической функции $f(z)$ существуют почти всюду на $Gamma_R:abs(z)=R$ не
  только радиальные, но и
  #defined-term[#metadata(none)<def:angular-boundary-value>угловые]
  граничные значения._
  #idx(
    "Граничные значения функции",
    "угловые",
    target: <def:angular-boundary-value>,
  )
  Точнее говоря, мы докажем, что если из точки $R e^(i theta_0)$, в которой
  ограниченная функция $f(z)$ имеет радиальное граничное значение $A$, провести
  две любые хорды окружности $Gamma_R$, то в криволинейном треугольнике $Delta$
  (рис.~@fig:angular-disk-half-plane, а), ограниченном этими хордами и
  соответствующей дугой $Gamma_R$, выполняется соотношение:
  $ lim_(z->R e^(i theta_0), z in Delta) f(z)=A. $

  #figure(disk-to-half-plane(), supplement: [Рис.], caption: [])
  <fig:angular-disk-half-plane>

  Произведем конформное отображение круга $abs(z)<R$ на верхнюю полуплоскость
  так, чтобы $Gamma_R$ перешла в действительную ось, точка $R e^(i theta_0)$ — в
  начало координат, а диаметрально противоположная точка — в бесконечно
  удаленную точку. Тогда диаметр окружности $Gamma_R$, проходящий через
  $R e^(i theta_0)$, перейдет в мнимую полуось, а область $Delta$ — в некоторую
  область $tilde(Delta)$, изображенную на рис.~@fig:angular-disk-half-plane, б).
  Очевидно, что наше утверждение будет вытекать из следующей теоремы:

  _#defined-term[#metadata(none)<thm:angular-half-plane-boundary>Пусть]
  $f(z)$ — функция, аналитическая и ограниченная по модулю $(abs(f(z))<=M)$ в
  верхней полуплоскости. Если существует $lim_(y->0) f(i y)=A$, то в любом угле
  $D$, образованном двумя лучами верхней полуплоскости, выходящими из точки
  $z=0$, существует предел:_
  $ lim_(z->0, z in D) f(z)=A. $

  *Доказательство.* Не ограничивая общности, можно считать $A=0$ (достаточно
  заменить $f(z)$ через $f(z)-A$). Докажем теорему сначала в частном случае,
  когда угол $D$ ограничен биссектрисами первой и второй координатных #source(
    243,
  )четвертей. Пусть $epsilon$ — какое-либо положительное число. Выберем
  $2delta>0$ так, чтобы выполнялось условие: $abs(f(i y))<epsilon$, если
  $0<y<2delta$. Для любой внутренней точки $z_0=x_0+i y_0$ треугольника $P O Q$
  (рис.~@fig:angular-square) квадрат $T_(z_0):abs(x-x_0)<=abs(x_0)$,
  $abs(y-y_0)<=abs(x_0)$ будет, очевидно, принадлежать верхней полуплоскости,
  причем одна из его сторон будет лежать на отрезке $O S$ мнимой оси. Это
  означает, что на стороне $C F$ квадрата $abs(f(z))<epsilon$, а на каждой из
  трех остальных — меньше $M$.

  #figure(
    angular-square(),
    supplement: [Рис.],
    caption: [],
  ) <fig:angular-square>

  Подвергнем теперь плоскость $z$ последовательным преобразованиям поворота на
  угол $pi/2$ в положительном направлении вокруг точки $z_0$. В результате
  $f(z)$ будет последовательно переходить в функции $f_1 (z)$, $f_2 (z)$,
  $f_3 (z)$, $f_4 (z)=f(z)$, $dots$ Все они будут аналитическими в $T_(z_0)$
  функциями, причем на каждой из сторон $T_(z_0)$ модуль одной из них будет
  меньше $epsilon$ и модули остальных меньше, чем $M$. Образуем произведение:
  $F(z)=f_1 (z) dot f_2 (z) dot f_3 (z) dot f_4 (z)$; так как
  $f_j (z_0)=f(z_0)$, $j=1,2,3,4$, то по принципу максимума модуля
  $abs(F(z_0))=abs(f(z_0))^4<=M^3 dot epsilon$, т. е.
  $abs(f(z_0))<=M^(3/4) dot epsilon^(1/4)$. Эта оценка выполняется равномерно в
  каждой внутренней точке треугольника $P O Q$; поэтому, в силу непрерывности
  $f(z)$, она будет распространяться и на все точки контура (кроме быть может
  точки $O$). Итак, $abs(f(z))<=M^(3/4) epsilon^(1/4)$, если
  $z in overline(P O Q)$ $(z!=0)$; отсюда и следует, что $lim f(z)=0$, когда $z$
  стремится к $0$, оставаясь внутри или на сторонах угла $P O Q$. В частности,
  $lim f(z)=0$, когда $z$ стремится к $0$ по лучам $Q O$ или $P O$.

  Рассмотренный частный случай можно, очевидно, формулировать в следующем виде:
  если $f(z)$, аналитическая и ограниченная по модулю в некотором угле с
  вершиной в точке $z=0$, стремится к $0$, когда $z->0$, оставаясь на
  биссектрисе угла, то эта функция имеет тот же предел $0$, когда $z->0$,
  оставаясь в угле вдвое меньшего раствора с той же биссектрисой. В самом деле,
  конформно отображая данный угол на верхнюю полуплоскость (точка $z=0$ остается
  при этом неподвижной), сведем этот случай к только что рассмотренному. Но
  тогда, из того, что $lim f(z)=0$ на лучах $O Q$ и $O P$, выводим, что
  $lim f(z)=0$, когда $z->0$, оставаясь внутри и на сторонах угла $P' O Q'$,
  образованного биссектрисами углов $Q O X$ и $P O X'$, далее — внутри и на
  сторонах угла $P'' O Q''$, образованного биссектрисами углов $Q' O X$ и
  $P' O X'$, и т. д. Этим и заканчивается доказательство теоремы.

  #point() <pt:riesz-boundary-uniqueness>
  Докажем теперь следующую теорему единственности для граничных значений
  ограниченной аналитической функции:

  #named-statement("Теорема братьев Рисс", [
    Если радиальные граничные значения функции $f(z)$, аналитической и
    ограниченного вида в $K_R:abs(z)<R$, обращаются в нуль на множестве $E_R$
    точек окружности $Gamma_R:abs(z)=R$, имеющем положительную меру, то
    $f(z)equiv 0$.
  ]) <thm:riesz-boundary-uniqueness>
  #idx(
    "Единственности теорема",
    "для радиальных граничных значений",
    target: <thm:riesz-boundary-uniqueness>,
  )

  Будем доказывать теорему от противного. Пусть $f(z)equiv.not 0$; предположим
  еще, что $f(0)!=0$ (если $f(z)$ имеет $k$-кратный нуль в точке $z=0$, то
  вместо $f(z)$ можно рассмотреть $f(z)/z^k$). Обозначим через $cal(E)$
  множество всех точек $alpha$ #source(244)на сегменте $[0,2pi]$,
  соответствующих точкам $R e^(i alpha) in E_R$; очевидно, что
  $op("mes") cal(E)>0$ $(R op("mes") cal(E)=op("mes") E_R)$. Так как по условию
  теоремы:
  $ lim_(alpha in cal(E), rho->R) f(rho e^(i alpha))=0, $
  то, по теореме Д. Ф. Егорова (см. #bib-description(
    "Natanson1957",
    with-note: true,
  ), гл. четвертая, § 3), существует замкнутое множество
  $cal(E)' subset cal(E)$, имеющее также положительную меру, на котором
  семейство функций от $alpha$: ${f(rho e^(i alpha))}$ равномерно стремится к
  $0$, когда $rho->R$. На таком множестве $cal(E)'$ семейство
  ${ln^+ 1/abs(f(rho e^(i alpha)))}$ будет равномерно стремиться к $infinity$.
  Поэтому
  $
    1/(2pi) integral_0^(2pi) ln^- abs(f(rho e^(i alpha))) dif alpha
    =1/(2pi) integral_0^(2pi) ln^+ 1/abs(f(rho e^(i alpha))) dif alpha
    >=1/(2pi) integral_(cal(E)') ln^+ 1/abs(f(rho e^(i alpha))) dif alpha
  $
  также стремится к $infinity$ при $rho->R$. Но мы видели в
  п.~@pt:bounded-type-functions, что из условия
  $
    op(overline("lim"), limits: #true)_(rho->R) 1/(2pi) integral_0^(2pi)
    ln^+ abs(f(rho e^(i alpha))) dif alpha<+infinity,
  $
  характеризующего функции ограниченного вида, следует, что
  $
    op(overline("lim"), limits: #true)_(rho->R) 1/(2pi) integral_0^(2pi)
    ln^- abs(f(rho e^(i alpha))) dif alpha<+infinity.
  $
  Из полученного противоречия вытекает справедливость доказываемой теоремы
  единственности.

  Теорема эта впервые была доказана братьями М. и Ф. Рисс в 1916 г.
  (опубликована в 1918 г.). Независимо от них наиболее общие граничные теоремы
  единственности были получены Н. Н. Лузиным и И. И. Приваловым (опубликованы в
  1919 г.). Заметим, что если на $f(z)$ не налагать никаких ограничений, то из
  обращения ее радиальных граничных значений на множестве точек окружности,
  имеющем положительную меру, не следует еще, что сама функция тождественно
  равна нулю.

  #point() <pt:meromorphic-bounded-type>
  Основные теоремы этого параграфа непосредственно распространяются на более
  общий класс функций, за которым сохраняется название класса функций
  ограниченного вида (Р. Неванлинна). А именно, назовем функцию $f(z)$,
  аналитическую в круге $abs(z)<R$, за исключением быть может полюсов,
  #defined-term[#metadata(
      none,
    )<def:meromorphic-bounded-type-function>функцией] ограниченного вида, если
  ее можно представить в виде частного двух ограниченных по модулю аналитических
  функций:
  #idx(
    "Ограниченного вида функция",
    target: <def:meromorphic-bounded-type-function>,
  )
  #idx(
    "Функция",
    "ограниченного вида",
    target: <def:meromorphic-bounded-type-function>,
  )
  #eq[$ f(z)=g(z)/h(z). $] <eq:meromorphic-bounded-type-quotient>
  Пусть ${b_k}$ — последовательность всех полюсов $f(z)$ в круге $K_R:abs(z)<R$,
  причем каждый полюс повторяется в этой последовательности столько раз, какова
  его кратность. Так как последовательность ${b_k}$ должна содержаться в
  последовательности нулей функции $h(z)$ — функции ограниченной по модулю,
  #source(245)то #eq[$
    sum_(k=1)^infinity (R-abs(b_k))<+infinity
  $] <eq:bounded-type-pole-condition>
  (см. п.~@pt:bounded-type-functions). Мы получили первое необходимое условие,
  которому удовлетворяет каждая функция ограниченного вида. Очевидно, что оно
  тривиальным образом выполняется для каждой функции, имеющей лишь конечное
  число полюсов в $K_R$ и, в частности, совсем их не имеющей.

  Далее из @eq:meromorphic-bounded-type-quotient получаем:
  $
    ln abs(f(z))=ln abs(g(z))+ln 1/abs(h(z))
    <=ln^+ abs(g(z))+ln^- abs(h(z)),
  $
  откуда
  $
    1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha
    <=1/(2pi) integral_0^(2pi) ln^+ abs(g(rho e^(i alpha))) dif alpha
    +1/(2pi) integral_0^(2pi) ln^- abs(h(rho e^(i alpha))) dif alpha.
  $
  Так как $g(z) in N$ и $h(z) in N$, то отсюда следует
  (см.~@pt:bounded-type-functions), что #eq[$
    op(overline("lim"), limits: #true)_(rho->R) 1/(2pi) integral_0^(2pi)
    ln^+ abs(f(rho e^(i alpha))) dif alpha<+infinity.
  $] <eq:meromorphic-bounded-type-log-mean>
  Это второе необходимое условие, которому должна удовлетворять каждая функция
  ограниченного вида. Покажем, что совокупность этих условий достаточна для
  того, чтобы функция $f(z)$ была функцией ограниченного вида, т. е. допускала
  представление вида @eq:meromorphic-bounded-type-quotient.

  В силу условия @eq:bounded-type-pole-condition можно построить ограниченную по
  модулю функцию $h_1 (z)$ (произведение Бляшке), которая будет иметь все точки
  последовательности ${b_k}$ и только эти точки своими нулями
  (п.~@pt:jensen-zero-distribution); поскольку $abs(h_1 (z))<=1$, имеем: #eq[$
    1/(2pi) integral_0^(2pi) ln^+ abs(h_1 (rho e^(i alpha))) dif alpha=0,
    quad 0<rho<R.
  $] <eq:blaschke-pole-factor-log-mean>
  Положим теперь #eq[$
    f(z) dot h_1 (z)=g_1 (z).
  $] <eq:meromorphic-pole-cancellation>
  По построению $g_1 (z)$ — функция, аналитическая в круге $K_R$; кроме того:
  $ ln^+ abs(g_1 (z))<=ln^+ abs(f(z))+ln^+ abs(h_1 (z)) $
  (см.~@pt:bounded-type-functions) и, следовательно, в силу
  @eq:meromorphic-bounded-type-log-mean и @eq:blaschke-pole-factor-log-mean:
  #eq[$
    lim_(rho->R) 1/(2pi) integral_0^(2pi)
    ln^+ abs(g_1 (rho e^(i alpha))) dif alpha<+infinity.
  $] <eq:cancelled-numerator-bounded-type>
  Отсюда вытекает, что $g_1 (z) in N$, т. е. (см.~@pt:nevanlinna-quotient) #eq[$
    g_1 (z)=frac(g(z), h_2 (z)),
  $] <eq:cancelled-numerator-quotient>
  #source(246)
  где $g(z)$ и $h_2 (z)$ — функции, аналитические и ограниченные по модулю в
  $K_R$. Полагая $h_1 (z) dot h_2 (z)=h(z)$, получаем окончательно из формул
  @eq:meromorphic-pole-cancellation и @eq:cancelled-numerator-quotient:
  $ f(z)=g(z)/h(z), $
  где $g(z)$ и $h(z)$ — функции, аналитические и ограниченные по модулю в $K_R$.

  Будем обозначать общий класс функций ограниченного вида, определенный в этом
  пункте, буквой $A$. Класс $N$, рассмотренный в §~@sec:bounded-type-functions,
  является правильной частью $A$: $N subset A$. Очевидно, что $N$ можно
  охарактеризовать как подкласс $A$, объединяющий все аналитические функции, не
  имеющие полюсов в круге $K_R$.

  Пусть $f(z) in A$, причем $f(z)equiv.not 0$; тогда
  $ f(z)=g(z)/h(z), $
  где $g(z)$ и $h(z)$ — функции, аналитические и ограниченные по модулю в $K_R$,
  причем $g(z)equiv.not 0$ и $h(z)equiv.not 0$. По теореме Фату $g(z)$ и $h(z)$
  имеют угловые граничные значения почти всюду на окружности $Gamma_R:abs(z)=R$.
  По теореме братьев Рисс эти значения почти всюду отличны от нуля. Отсюда
  вытекает, что _$f(z) in A$, $f(z)equiv.not 0$, имеет почти всюду на $Gamma_R$
  угловые граничные значения, не равные нулю._
]
