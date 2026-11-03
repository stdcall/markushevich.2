#import "main-defs.typ": ed-note, eq, idx, point, source
#import "statements.typ": named-statement, numbered-lemma, proof, properties
#import "bibliography-style.typ": bib-description
#import "diagrams/05-04b-mergelyan-geometry.typ": mergelyan-kernel-geometry

#source(109, printed: 105)
#point() <pt:mergelyan-polynomial-approximation> С. Н. Мергеляну в 1951 г.
удалось доказать наиболее общую теорему о равномерном приближении функций
комплексного переменного многочленами, содержащую результаты М. А. Лаврентьева и
М. В. Келдыша как частные случаи.

#named-statement("Теорема С. Н. Мергеляна")[
  Пусть $E$ — ограниченное замкнутое множество, дополнение $G$ к которому
  относительно комплексной плоскости связно, и $f(z)$ — функция, непрерывная на
  $E$ и локально аналитическая на множестве $O$ всех внутренних точек $E$. Тогда
  для любого $epsilon > 0$ существует полином $P(z)$ такой, что всюду на $E$:
  $ abs(f(z) - P(z)) < epsilon. $
] <thm:mergelyan-polynomial-approximation>
#idx("Мергеляна теорема", target: <thm:mergelyan-polynomial-approximation>)

Очевидно, что в случае, когда множество $O$ пустое и $E$ связно, мы получаем
теорему Лаврентьева, а в случае, когда $O$ связно ($O$ есть область) и $E$
совпадает с $overline(O)$, — теорему Келдыша.

Доказательству мы предпошлем три леммы#footnote[
  Помимо статьи #bib-description("Mergelyan1952"), гл. I, стр. 32–55, мы
  пользуемся также изложением, содержащимся в книге #bib-description(
    "Walsh1961",
  ) (стр. 436–440).
]:

#numbered-lemma[
  Пусть область $d$, ограниченная жордановой кривой $gamma$, содержится в круге
  $abs(z) < 4 delta$ и имеет диаметр, больший $delta$ $(0 < delta < 1)$.
  Обозначим через
  $z = lambda(w) = a w + b + a_1 w^(-1) + a_2 w^(-2) + dots$
  функцию, конформно отображающую область $abs(w) > 4 delta$ на внешность
  $gamma$ так, что $lambda(infinity) = infinity$, и пусть $w = mu(z)$ — обратная
  функция. Тогда выполняются следующие соотношения:
  #properties(
    numbering: "a)",
    [$abs(z) < abs(mu(z))$ во внешности $gamma$;
      <prop:mergelyan-exterior-radius>],
    [$1/16 < abs(a) < 1$; <prop:mergelyan-leading-coefficient>],
    [$abs(b) < 8 delta$; <prop:mergelyan-exterior-constant>],
    [$abs(1/(z - b) - 1/(a mu(z))) < (A delta^2)/abs(z)^3$, при
      $abs(z) > 10 delta$; <prop:mergelyan-cauchy-kernel-bound>],
  )
  здесь $A$ — абсолютная константа.
] <lem:mergelyan-exterior-map-bounds>

#proof[
  Заметим, что $lambda(w)/w = a + b/w + a_1/w^2 + dots$ — функция, аналитическая
  в области $abs(w) > 4 delta$, правильная в точке #source(
    110,
    printed: 106,
  )$w = infinity$, где ее значение равно $a$. Кроме того, она непрерывна на
  окружности $abs(w) = 4 delta$ (теорема @thm:inverse-map-boundary-continuity п.
  @pt:boundary-correspondence-continuity) и принимает здесь значения, по модулю
  меньшие 1 ($lambda(w) in gamma$, если $abs(w) = 4 delta$). Применяя к ней
  принцип максимума модуля, получим:
  $
    abs(lambda(w))/abs(w) < 1, "если" 4 delta < abs(w),
    "т. е." abs(z) < abs(mu(z)) "во внешности" gamma;
  $
  кроме того, $abs(a) < 1$.

  Чтобы оценить $abs(a)$ снизу, заметим, что $d$ должна содержать пару точек
  $z_1$ и $z_2$ такую, что $abs(z_1 - z_2) = delta$. Посредством сдвига и
  поворота плоскости $z$ одну из них можно перевести в точку $z = 0$, а другую —
  в точку $z = delta$. При этом, конечно, коэффициенты $z = lambda(w)$
  изменятся, но модуль коэффициента $a$ сохранится. Применим далее
  вспомогательное преобразование: $t = (4 a delta)/z$. В результате $gamma$
  перейдет в жорданову кривую $Gamma$, внешность $gamma$ — во внутренность
  $Delta$ кривой $Gamma$, причем точка $t = 4 a$ — образ точки $z = delta$, не
  будет принадлежать $overline(Delta)$. Выполним еще преобразование
  $s = (4 delta)/w$; тогда область $abs(w) > 4 delta$ перейдет в единичный круг:
  $abs(s) < 1$. Так как функция
  $
    t = (4 a delta)/z = (4 a delta)/(lambda((4 delta)/s))
    = s + b_2 s^2 + dots
  $
  конформно отображает единичный круг на внутренность кривой $Gamma$, то по
  теореме @thm:koebe-quarter-disk п. @pt:area-and-distortion-theorems этой главы
  $4 abs(a) > 1/4$, т. е. $abs(a) > 1/16$. Итак, соотношения
  @prop:mergelyan-exterior-radius и @prop:mergelyan-leading-coefficient
  доказаны. Чтобы доказать @prop:mergelyan-exterior-constant, заметим, что для
  функции
  $ lambda(w) - a w = b + a_1 w^(-1) + dots, $
  правильной в точке $w = infinity$, удовлетворяется неравенство
  $
    abs(lambda(w) - a w) < abs(lambda(w)) + abs(w) < 8 delta
    quad "при" abs(w) = 4 delta.
  $
  В силу принципа максимума модуля имеем:
  $ abs(lambda(w) - a w) < 8 delta quad "при" abs(w) > 4 delta. $

  Используя неравенства Коши для коэффициентов степенного ряда (с этой целью
  можно заменить $w^(-1)$ через $s$), получим:
  $ abs(b) < 8 delta $
  (т. е. соотношение @prop:mergelyan-exterior-constant) и далее:
  $ abs(a_n) <= 8 delta dot 4^n delta^n quad (n = 1, 2, dots). $

  #source(111, printed: 107)
  Отсюда
  $
    abs(lambda(w) - a w - b)
    < (8 delta)/abs(w) sum_1^infinity (4 delta)^n/(8 delta)^(n - 1)
    = (64 delta^2)/abs(w) quad "при" abs(w) > 8 delta.
  $
  Полагая здесь $z = lambda(w)$, $w = mu(z)$ и замечая, что по доказанному
  $abs(z) < abs(mu(z))$, получаем:
  $ abs(z - a mu(z) - b) < (64 delta^2)/abs(z), $
  и, следовательно:
  $
    abs(1/(z - b) - 1/(a mu(z)))
    <= abs(z - a mu(z) - b)
    /(abs(a) abs(mu(z)) abs(z) (1 - abs(b)/abs(z)))
    < (A delta^2)/abs(z)^3 quad "при" abs(z) > 10 delta,
  $
  где $A$ — абсолютная константа.
]

#numbered-lemma[
  Пусть $R_delta$ — подмножество точек $E$, расстояние которых до $G$ (т. е. до
  $Gamma = E without O$) не превышает $delta$. Для каждой точки
  $zeta_0 in R_delta$ существует окрестность $U_0: abs(zeta - zeta_0) < rho_0$ и
  многочлен $Pi_0 lr((z))$ такие, что
  #properties(
    numbering: "a)",
    [$abs(Pi_0 lr((z - zeta))) < B/delta$, $abs(zeta - zeta_0) <= rho_0$,
      $z in E$;
      <prop:mergelyan-local-polynomial-bound>],
    [$abs(Pi_0 lr((z - zeta)) - 1/(zeta - z))
      < (C delta^2)/abs(zeta - z)^3$, $abs(zeta - zeta_0) <= rho_0$,
      $abs(z - zeta) > 10 delta$, $z in E$.
      <prop:mergelyan-local-kernel-error>],
  )
] <lem:mergelyan-polynomial-cauchy-kernel>

#proof[
  Не ограничивая общности, положим $zeta_0 = 0$. Построим круг
  $K: abs(z) < 4 delta$; его пересечение с дополнением к $E$ — областью $G$,
  является непустым множеством. Пусть $z_1$ одна из его точек, такая, что
  $abs(z_1) = 2 delta$. Обозначим через $g$ ту из связных компонент $K inter G$,
  которая содержит $z_1$; тогда в области $g$ существует точка $z_2$ такая, что
  $abs(z_2) = 3 delta$. Соединим $z_1$ и $z_2$ внутри $g$ жордановой дугой $l$ и
  пусть $gamma$ замкнутая жорданова кривая, принадлежащая $g$ и содержащая
  внутри $l$ (рис. @fig:mergelyan-local-kernel-geometry). К ее внутренности $d$
  мы и будем применять лемму @lem:mergelyan-exterior-map-bounds.

  #figure(mergelyan-kernel-geometry(), caption: [])
  <fig:mergelyan-local-kernel-geometry>

  Выберем в $G$ путь от $gamma$ к внешности достаточно большого круга и
  положительное $rho_0$ столь малым, чтобы $2 rho_0$ не превосходило расстояния
  между $E$ и $overline(d)$ (т. е. между $E$ и $gamma$), а замкнутое
  $rho_0$-утолщение $E$ не пересекало этого пути.#ed-note[
    Одного удаления $d$ от $E$ недостаточно: утолщение $E$ может замкнуть узкий
    проход в дополнении и отделить $d$ от бесконечности.
  ] Тогда множество $E_0$ всех точек плоскости, расстояние которых до $E$ не
  превосходит $rho_0$, будет ограниченным замкнутым множеством, содержащим $E$ и
  расположенным во внешности кривой $gamma$. В силу определения любой сдвиг
  множества #source(112, printed: 108)$E$ на вектор $c$, $abs(c) < rho_0$, не
  выводит за пределы множества $E_0$.

  Так как $w = mu(z)$ отображает внешность $gamma$ на область $abs(w) > 4 delta$
  и $abs(a) > 1/16$, то в точках $E_0$ выполняется неравенство
  #eq[$ abs(1/(a mu(z))) < min(4/delta, 16/abs(z)). $]
  <eq:mergelyan-exterior-reciprocal-bound>

  По выбору $rho_0$ множество $overline(d)$ лежит в неограниченной компоненте
  дополнения $E_0$. Функция $1/(a mu(z))$ аналитична на $E_0$ и во всех
  остальных ограниченных компонентах его дополнения. Поэтому ее можно, в силу
  известного следствия из теоремы Рунге (т. I, гл. @ch:series-residues-inverse,
  п. @pt:runge-approximation), как угодно хорошо приблизить многочленом. Пусть
  $Q_0 lr((z))$ — многочлен такой, что во всех точках $E_0$ выполняется
  неравенство #eq[$
    abs(1/(a mu(z)) - Q_0 lr((z)))
    < min(4/delta, 16/abs(z), (A delta^2)/abs(z)^3),
  $] <eq:mergelyan-runge-approximant>
  где $A$ — константа из соотношения @prop:mergelyan-cauchy-kernel-bound леммы
  @lem:mergelyan-exterior-map-bounds. Тогда, в силу
  @prop:mergelyan-cauchy-kernel-bound и неравенств
  @eq:mergelyan-exterior-reciprocal-bound, @eq:mergelyan-runge-approximant,
  будем иметь: #eq[$
    abs(Q_0 lr((z))) <= min(8/delta, 32/abs(z)), quad z in E_0,
  $] <eq:mergelyan-approximant-bound>
  #eq[$
    abs(1/(z - b) - Q_0 lr((z))) < (2 A delta^2)/abs(z)^3,
    quad z in E_0 "и" abs(z) > 10 delta.
  $] <eq:mergelyan-reciprocal-error>
  Воспользуемся далее тождеством #eq[$
    1/z = 1/(z - b) - b/(z - b)^2 + b^2/(z (z - b)^2).
  $] <eq:mergelyan-kernel-identity>
  Так как $abs(b) < 8 delta$ (соотношение @prop:mergelyan-exterior-constant
  леммы @lem:mergelyan-exterior-map-bounds), то при $abs(z) > 10 delta$
  $ abs(b^2/(z (z - b)^2)) < (A_1 delta^2)/abs(z)^3. $

  В силу @eq:mergelyan-approximant-bound и @eq:mergelyan-reciprocal-error для
  $z in E_0$ и $abs(z) > 10 delta$:
  $
    abs(b/(z - b)^2 - b [Q_0 lr((z))]^2)
    < 8 delta (1/abs(z - b) + abs(Q_0 lr((z))))
    abs(1/(z - b) - Q_0 lr((z)))
    < (A_2 delta^2)/abs(z)^3.
  $
  Поэтому для $z in E_0$ и $abs(z) > 10 delta$ (в силу
  @eq:mergelyan-kernel-identity):
  $
    abs(1/z - {Q_0 lr((z)) - b [Q_0 lr((z))]^2})
    \ <= abs(1/(z - b) - Q_0 lr((z)))
    \ + abs(b/(z - b)^2 - b [Q_0 lr((z))]^2)
    \ + abs(b^2/(z (z - b)^2)) < (C delta^2)/abs(z)^3.
  $
  Положим, наконец, $Pi_0 lr((z)) = b [Q_0 lr((z))]^2 - Q_0 lr((z))$, тогда
  $ abs(Pi_0 lr((z))) < B/delta, quad z in E_0 $
  #source(113, printed: 109)и
  $
    abs(Pi_0 lr((z)) + 1/z) < (C delta^2)/abs(z)^3,
    quad z in E_0 "и" abs(z) > 10 delta,
  $
  или, вспоминая, что точка $zeta_0$ играла роль начала координат, заменяя $z$
  через $z - zeta$ и ограничивая значения $zeta$ окрестностью $U_0$: #eq[$
    abs(Pi_0 lr((z - zeta))) < B/delta,
    quad z in E, abs(zeta - zeta_0) <= rho_0,
  $] <eq:mergelyan-local-polynomial-bound>
  #eq[$
    abs(Pi_0 lr((z - zeta)) - 1/(zeta - z))
    < (C delta^2)/abs(z - zeta)^3,
    \ z in E, abs(z - zeta) > 10 delta,
    abs(zeta - zeta_0) <= rho_0.
  $] <eq:mergelyan-local-kernel-error>
  Лемма @lem:mergelyan-polynomial-cauchy-kernel доказана.
]

#numbered-lemma[
  Пусть функция $f(z)$, удовлетворяющая условиям теоремы Мергеляна, продолжена
  как непрерывная функция на всю комплексную плоскость. Пусть $abs(z) < R_0$
  $(R_0 > 1)$ — круг, содержащий $E$, и $omega(delta)$ — модуль непрерывности
  $f(z)$ в круге $abs(z) < 2 R_0$#footnote[
    Модулем непрерывности $omega(delta)$ функции $f(z)$ на некотором множестве
    $F$ называется
    $
      omega(delta) = sup_(z', z'' in F, abs(z' - z'') <= delta)
      abs(f(z') - f(z'')).
    $
    Очевидно, что $omega(delta) -> 0$ при $delta -> 0$ в том и только в том
    случае, когда $f(z)$ равномерно непрерывна на $F$.
  ]. Положим при $0 < delta < 1$:
  $
    K(r) = cases(
      (1 - r/delta) 3/(pi delta^2) "," & quad 0 < r <= delta ";",
      0 "," & quad r > delta ";",
    );
  $
  $
    Phi_delta lr((z)) = integral.double_(abs(zeta) < 2 R_0)
    f(zeta) K_delta lr((abs(zeta - z))) dif xi dif eta,
    quad zeta = xi + i eta, quad z = x + i y.
  $
  Тогда выполняются соотношения:
  #properties(
    numbering: "a)",
    [$Phi_delta lr((z)) = f(z)$ во всех точках $O_delta = E without R_delta$, т.
      е. во всех точках $E$, отстоящих от $overline(G)$ более чем на
      $delta$; <prop:mergelyan-smoothing-reproduction>],
    [$abs(Phi_delta lr((z)) - f(z)) <= omega(delta)$, $z in E$;
      <prop:mergelyan-smoothing-approximation>],
    [$abs((partial Phi_delta)/(partial overline(z)))
      <= (2 omega(delta))/delta$, $abs(z) < R_0$.
      <prop:mergelyan-smoothing-derivative>],
  )
] <lem:mergelyan-smoothing>

#proof[
  В силу определения $K(r)$ имеем в каждой точке $z in O_delta$:
  $
    Phi_delta lr((z)) = integral_0^(2 pi) integral_0^delta
    (1 - r/delta) dot 3/(pi delta^2) dot f(z + r e^(i theta))
    r dif r dif theta, quad "где" zeta = z + r e^(i theta).
  $ <eq:mergelyan-smoothing-polar-integral>
  #source(114, printed: 110)
  Перепишем эту формулу в виде:
  $
    Phi_delta lr((z)) = 3/(pi delta^2) integral_0^delta
    [integral_0^(2 pi) f(z + r e^(i theta)) dif theta]
    (r - r^2/delta) dif r.
  $
  В силу локальной аналитичности $f(z)$ на $O_delta$ имеем:
  $ integral_0^(2 pi) f(z + r e^(i theta)) dif theta = 2 pi f(z) $
  <eq:mergelyan-smoothing-mean-value>
  (свойство среднего арифметического). Поэтому
  #eq[$ Phi_delta lr((z)) = f(z). $]
  <eq:mergelyan-smoothing-reproduces>

  Применим, в частности, формулу @eq:mergelyan-smoothing-reproduces к случаю
  $ f(z) equiv 1; $
  получим: #eq[$
    integral.double_(abs(zeta) < 2 R_0) K(abs(zeta - z)) dif xi dif eta = 1.
  $] <eq:mergelyan-kernel-normalization>
  Отсюда: #eq[$
    abs(f(z) - Phi_delta lr((z)))
    = abs(
      integral.double_(abs(zeta) < 2 R_0)
      [f(z) - f(zeta)] K(abs(zeta - z)) dif xi dif eta
    )
    \ <= omega(delta) dot integral.double_(abs(zeta) < 2 R_0)
    K(abs(zeta - z)) dif xi dif eta = omega(delta).
  $] <eq:mergelyan-smoothing-error>
  Далее, из @eq:mergelyan-kernel-normalization следует, что
  $
    integral.double_(abs(zeta) < 2 R_0) K'_x lr((abs(zeta - z))) dif xi dif eta
    = integral.double_(abs(zeta) < 2 R_0)
    K'_y lr((abs(zeta - z))) dif xi dif eta = 0
  $
  и, следовательно:
  $
    (partial Phi_delta lr((z)))/(partial overline(z))
    = 1/2 ((partial Phi_delta)/(partial x)
      + i (partial Phi_delta)/(partial y))
    \ = 1/2 integral.double_(abs(zeta) < 2 R_0)
    f(zeta) [K'_x lr((abs(zeta - z))) + i K'_y lr((abs(zeta - z)))]
    dif xi dif eta
    \ = 1/2 integral.double_(abs(zeta) < 2 R_0)
    [f(zeta) - f(z)]
    [K'_x lr((abs(zeta - z))) + i K'_y lr((abs(zeta - z)))]
    dif xi dif eta.
  $
  #source(115, printed: 111)
  Поэтому #eq[$
    abs((partial Phi_delta lr((z)))/(partial overline(z)))
    \ <= 1/2 integral.double_(abs(zeta) < 2 R_0)
    abs(f(zeta) - f(z))
    [abs(K'_x lr((abs(zeta - z)))) + abs(K'_y lr((abs(zeta - z))))]
    dif xi dif eta
    \ <= omega(delta)/2 integral_0^(2 pi) integral_0^delta
    [abs(K'_x lr((r))) + abs(K'_y lr((r)))] r dif r dif theta
    \ = (3 omega(delta))/(2 pi delta^3) integral_0^(2 pi) integral_0^delta
    (abs(cos theta) + abs(sin theta)) r dif r dif theta
    \ = (6 omega(delta))/(pi delta) <= (2 omega(delta))/delta.
  $] <eq:mergelyan-smoothing-derivative-bound>
  Лемма @lem:mergelyan-smoothing доказана.
]

Обратимся теперь к доказательству теоремы Мергеляна. Первый шаг доказательства
состоит в продолжении $f(z)$ с сохранением непрерывности на всю
плоскость#footnote[
  См., например, #bib-description("Aleksandrov1948"), стр. 284–287.
] и приближении ее посредством функции $Phi_delta lr((z))$ леммы
@lem:mergelyan-smoothing.

Преимущество $Phi_delta lr((z))$ перед $f(z)$ в том, что это функция с
непрерывными частными производными первого порядка, формальная производная
которой оценивается по формуле @eq:mergelyan-smoothing-derivative-bound. При
этом $Phi_delta lr((z))$ совпадает с $f(z)$ на множестве $O_delta$, где $f(z)$
локально аналитическая. Таким образом, задача сведена к приближению многочленами
функции $Phi_delta lr((z))$. Следующий шаг будет заключаться в представлении
$Phi_delta lr((z))$ формулой, обобщающей интегральную формулу Коши на случай
неаналитических функций (т. I, гл. @ch:integrals-power-series, п.
@pt:generalized-cauchy-formula). Напомним, что формула эта была выведена для
области $Delta$, ограниченной конечным числом жордановых кусочно-гладких кривых
$Gamma$ (внешний контур), $gamma_1, dots, gamma_n$ (внутренние контуры), и для
функции $F(z)$, непрерывной с непрерывными частными производными первого порядка
в $overline(Delta)$. Она имеет следующий вид: #eq[$
  F(z) = 1/(2 pi i) integral_Gamma (F(zeta) dif zeta)/(zeta - z)
  - sum_1^n 1/(2 pi i) integral_(gamma_j)
  (F(zeta) dif zeta)/(zeta - z)
  \ - 1/pi integral.double_Delta (partial F)/(partial overline(zeta))
  dot 1/(zeta - z) dif xi dif eta, quad z in Delta.
$] <eq:mergelyan-cauchy-green>

Ясно, что эта формула сводит задачу о приближении $F(z)$ многочленами к
соответствующей задаче для ядра Коши: $1/(zeta - z)$. Здесь-то нам и понадобится
лемма @lem:mergelyan-polynomial-cauchy-kernel. Но сначала нужно построить
целесообразным способом область $Delta$. Заметим, что для справедливости формулы
@eq:mergelyan-cauchy-green вовсе не существенна связность $Delta$. Формула
остается верной и в том случае, когда $Delta$ представляет объединение
нескольких областей, попарно не имеющих общих точек.

#source(116, printed: 112)
Чтобы получить открытое множество, к которому мы применим формулу
@eq:mergelyan-cauchy-green, обратимся к лемме
@lem:mergelyan-polynomial-cauchy-kernel. Там, для каждой точки
$zeta_0 in R_delta = E without O_delta$ была построена некоторая окрестность
$U_0: abs(zeta - zeta_0) < rho_0$, фигурирующая в утверждениях леммы. Уменьшим
эти окрестности так, чтобы их замыкания лежали в круге $abs(z) < R_0$. Выберем
конечную систему таких окрестностей $U_j: abs(z - z_j) < rho_j$,
$j = 1, 2, dots, m$, покрывающих все множество $E without O_delta$, и образуем
замкнутое множество $E union overline(U)_1 union dots union overline(U)_m$.
Очевидно, что оно является замыканием некоторого открытого множества $D_delta$,
содержащего $E$; его граница $L_delta$ образована конечным числом дуг
окружностей. К множеству $D_delta$ и функции $Phi_delta lr((z))$ мы и применим
формулу @eq:mergelyan-cauchy-green. При этом сумму всех интегралов типа Коши в
правой части формулы условно запишем в виде одного, распространенного на
$L_delta$. Получим:
$
  Phi_delta lr((z))
  = 1/(2 pi i) integral_(L_delta) (Phi_delta lr((zeta)) dif zeta)/(zeta - z)
  - 1/pi integral.double_(D_delta)
  (partial Phi_delta lr((zeta)))/(partial overline(zeta))
  dot 1/(zeta - z) dif xi dif eta.
$
Заметим теперь, что в точках $O_delta$ $Phi_delta lr((zeta)) = f(zeta)$ есть
функция аналитическая и, следовательно, в этих точках формальная производная
$(partial Phi_delta lr((zeta)))/(partial overline(zeta))$ обращается в нуль (т.
I, гл. @ch:differentiability-elementary, п. @pt:dalambert-euler-conditions).
Поэтому
$
  Phi_delta lr((z))
  = 1/(2 pi i) integral_(L_delta) (Phi_delta lr((zeta)) dif zeta)/(zeta - z)
  - 1/pi integral.double_(D_delta without O_delta)
  (partial Phi_delta lr((zeta)))/(partial overline(zeta))
  dot 1/(zeta - z) dif xi dif eta.
$
Сумма интегралов типа Коши
$I_1 lr((z)) = 1/(2 pi i) integral_(L_delta)
(Phi_delta lr((zeta)) dif zeta)/(zeta - z)$
является функцией, локально аналитической на ограниченном замкнутом множестве
$E$, дополнение к которому связно. Если $omega(delta) = 0$, то $f$ постоянна на
связном круге $abs(z) < 2 R_0$, и постоянный полином дает точное приближение на
$E$. Далее будем считать $omega(delta) > 0$. Следовательно, существует многочлен
$P_1 lr((z))$ такой, что
#eq[$ abs(I_1 lr((z)) - P_1 lr((z))) < omega(delta), quad z in E. $]
<eq:mergelyan-boundary-integral-approximation>

Для приближения многочленом интеграла
$
  I_2 lr((z)) = -1/pi integral.double_(D_delta without O_delta)
  (partial Phi)/(partial overline(zeta))
  dot 1/(zeta - z) dif xi dif eta
$ <eq:mergelyan-integral-decomposition>
используем лемму @lem:mergelyan-polynomial-cauchy-kernel. По построению
множество $D_delta without O_delta$ содержится в $union_(j=1)^m U_j$. Каждой
окрестности $U_j: abs(zeta - zeta_j) < rho_j$ соответствует по лемме
@lem:mergelyan-polynomial-cauchy-kernel свой многочлен $Pi_j lr((z))$,
удовлетворяющий условиям @prop:mergelyan-local-polynomial-bound и
@prop:mergelyan-local-kernel-error этой леммы. Очевидно, что для точки
$zeta in D_delta without O_delta$, принадлежащей нескольким окрестностям
$U_(j_1), dots, U_(j_k)$, можно в соотношениях
@prop:mergelyan-local-polynomial-bound и @prop:mergelyan-local-kernel-error
пользоваться любым из многочленов $Pi_(j_1) lr((z)), dots, Pi_(j_k) lr((z))$.
Чтобы сделать выбор однозначным, отнесем точке $zeta$ многочлен #source(
  117,
  printed: 113,
)с наименьшим номером $j(zeta)$ и обозначим его через $Pi_zeta lr((z))$. Итак,
$
  Pi_zeta lr((z)) = Pi_(j(zeta)) lr((z)) "и"
  Pi_zeta lr((z - zeta)) = sum_(n=0)^N 1/(n!)
  Pi_(j(zeta))^((n)) lr((-zeta)) z^n = sum_(n=0)^N C_n lr((zeta)) z^n.
$
Коэффициенты $C_n lr((zeta))$ являются кусочно-непрерывными (и даже
кусочно-аналитическими) на $D_delta without O_delta$.

Определим многочлен
$
  P_2 lr((z)) = -1/pi integral.double_(D_delta without O_delta)
  (partial Phi_delta)/(partial overline(zeta))
  Pi_zeta lr((z - zeta)) dif xi dif eta.
$
На множестве $E$ имеем, в силу соотношения @prop:mergelyan-smoothing-derivative
леммы @lem:mergelyan-smoothing:
$
  abs(I_2 lr((z)) - P_2 lr((z)))
  \ = abs(
    1/pi integral.double_(D_delta without O_delta)
    [Pi_zeta lr((z - zeta)) - 1/(zeta - z)]
    (partial Phi_delta)/(partial overline(zeta)) dif xi dif eta
  )
  \ <= (2 omega(delta))/(pi delta)
  integral.double_(D_delta without O_delta)
  abs(Pi_zeta lr((z - zeta)) - 1/(zeta - z)) dif xi dif eta.
$ <eq:mergelyan-second-integral-error>
В части $M_1$ множества $D_delta without O_delta$, принадлежащей кругу
$K: abs(zeta - z) <= 10 delta$, пользуемся для
$Pi_zeta lr((z - zeta)) = Pi_(j(zeta)) lr((z - zeta))$ оценкой
@prop:mergelyan-local-polynomial-bound леммы
@lem:mergelyan-polynomial-cauchy-kernel. Получим:
$
  (2 omega(delta))/(pi delta) integral.double_(M_1)
  abs(Pi_zeta lr((z - zeta)) - 1/(zeta - z)) dif xi dif eta
  \ < (2 omega(delta))/(pi delta)
  [B/delta pi (10 delta)^2 + 2 pi dot 10 delta] = B_1 omega(delta).
$
В части $M_2$ множества $D_delta without O_delta$, лежащей вне круга $K$,
пользуемся оценкой @prop:mergelyan-local-kernel-error той же леммы. Получим:
$
  (2 omega(delta))/(pi delta) integral.double_(M_2)
  abs(Pi_zeta lr((z - zeta)) - 1/(zeta - z)) dif xi dif eta
  \ <= (2 C)/pi delta omega(delta)
  integral.double_(M_2) 1/abs(zeta - z)^3 dif xi dif eta
  \ < (2 C)/pi delta omega(delta) integral_0^(2 pi) integral_(10 delta)^infinity
  1/r^2 dif r dif theta < C_1 omega(delta).
$
Итак, на множестве $E$: #eq[$
  abs(I_2 lr((z)) - P_2 lr((z))) < (B_1 + C_1) omega(delta).
$] <eq:mergelyan-area-integral-approximation>

Полагая $P_1 lr((z)) + P_2 lr((z)) = P(z)$ и сопоставляя соотношения
@eq:mergelyan-smoothing-error, @eq:mergelyan-boundary-integral-approximation и
@eq:mergelyan-area-integral-approximation, получим: #eq[$
  abs(f(z) - P(z)) < (B_1 + C_1 + 2) omega(delta)
  = A_0 omega(delta), quad z in E,
$] <eq:mergelyan-final-approximation>
где $A_0$ — абсолютная константа. Остается подобрать $delta$ столь малым, чтобы
$A_0 omega(delta)$ сделать меньше заданного $epsilon$.
