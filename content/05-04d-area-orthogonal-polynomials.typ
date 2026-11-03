#import "main-defs.typ": aroot, eq, idx, point, source
#import "statements.typ": lemma, proof, theorem
#import "diagrams/05-04d-caratheodory-domains.typ": (
  caratheodory-spiral, non-caratheodory-domains,
)

#source(129, printed: 125)
#point() <pt:area-polynomial-approximation> Здесь и до конца главы мы будем
заниматься рядами многочленов, ортогональных по площади области. Пусть $G$ —
ограниченная односвязная область, обладающая тем свойством, что ее граница
совпадает с границей области $G_infinity$, т. е. той из смежных с $overline(G)$
областей, которая содержит точку $infinity$. Такого рода области называются
*областями Каратеодори*#idx(
  "Каратеодори",
  "область",
  target: <pt:area-polynomial-approximation>,
)#idx("Область", "Каратеодори", target: <pt:area-polynomial-approximation>). К
ним относятся все области, ограниченные кривыми Жордана, но не только они одни.
На рисунке @fig:caratheodory-spiral представлена область Каратеодори, граница
#source(130, printed: 126)которой делит плоскость на три различные области. На
рисунке @fig:non-caratheodory-domains изображены две области, не являющиеся
областями Каратеодори.

#figure(caratheodory-spiral(), caption: []) <fig:caratheodory-spiral>
#figure(non-caratheodory-domains(), caption: []) <fig:non-caratheodory-domains>

Характеристическим свойством областей Каратеодори является то, что каждая из них
может быть представлена в виде ядра убывающей сходящейся последовательности
односвязных областей $\{G_n\}$:
$
  overline(G) subset G_(n+1) subset overline(G_(n+1)) subset G_n
  quad (n=1,2,dots).
$
Построение такой последовательности во всем совпадает с построением, описанным в
п. @pt:jordan-domain-polynomial-approximation для случая, когда $G$ ограничена
жордановой кривой. Но, вместо того чтобы утверждать, что ни одна точка, внешняя
для $G$, не принадлежит ядру последовательности $\{G_n\}$, мы можем теперь
сказать только, что ни одна из точек области $G_infinity$ не может принадлежать
этому ядру.

Чтобы получить ядро, совпадающее с областью $G$, необходимо указывать, что речь
идет о ядре относительно какой-либо точки $z_0 in G$. Так как $G$ содержит $z_0$
и принадлежит всем $G_n$, то $G$ содержится в соответствующем ядре. Чтобы
доказать, что $G$ совпадает с ядром, достаточно обнаружить, что ни одна из
граничных точек области $G$ не может принадлежать ядру. Но в самом деле, каждая
такая точка является граничной и для $G_infinity$ (по определению области
Каратеодори) и, следовательно, содержит в любой окрестности точки из
$G_infinity$. А так как последние не могут принадлежать ядру, то и граничные
точки области $G$ не принадлежат ядру. Итак, существование требуемой
последовательности доказано. Читатель без труда докажет, что каждая область $G$,
для которой существует подобная последовательность, есть область Каратеодори.
Впрочем этим фактом мы не будем пользоваться.

#lemma[
  Пусть $G$ — область Каратеодори и $\{G_n\}$ — убывающая последовательность
  ограниченных односвязных областей, #source(131, printed: 127)сходящаяся к $G$,
  как к ядру. Тогда для последовательности функций $\{f_n lr((z))\}$, конформно
  отображающих $G_n$ на круг $abs(w)<1$ и удовлетворяющих условиям:
  $f_n lr((z_0))=0$, $f'_n lr((z_0))>0$ $(z_0 in G)$, и для любого целого
  неотрицательного числа $k$ выполняется соотношение
  $
    lim_(n -> infinity) integral.double_G
    abs([f_n lr((z))]^k f'_n lr((z))-[f(z)]^k f' lr((z)))^2 dif x dif y=0,
  $
  где $f(z)$ конформно отображает область $G$ на тот же круг и удовлетворяет
  аналогичным условиям: $f(z_0)=0$, $f' lr((z_0))>0$.
] <lem:area-conformal-map-convergence>

#proof[
  Из элементарного неравенства
  $
    abs(sum_1^m a_k)^2 <= m sum_1^m abs(a_k)^2 #footnote[
      Оно получается из неравенства
      $abs(sum_1^m a_k b_k)^2 <= sum_1^m abs(a_k)^2 sum_1^m abs(b_k)^2$
      при $b_1=dots=b_m=1$.
    ]
  $
  следует при $m=2$, что #eq[$
    abs([f_n lr((z))]^k f'_n lr((z))-[f(z)]^k dot f' lr((z)))^2 \
    <= 2 abs(f_n lr((z)))^(2k) abs(f'_n lr((z))-f' lr((z)))^2 \
    +2 abs(f' lr((z)))^2 abs([f_n lr((z))]^k-[f(z)]^k)^2 \
    <= 2 abs(f'_n lr((z))-f' lr((z)))^2
    +2k^2 abs(f' lr((z)))^2 abs(f_n lr((z))-f(z))^2,
  $] <eq:area-conformal-map-difference-estimate>
  где мы пользуемся еще тем, что $abs(f(z))<1$ и $abs(f_n lr((z)))<1$.

  Обозначим через $gamma_r$ круговой образ $f^(-1) lr((abs(w)=r))$; каково бы ни
  было замкнутое множество $F subset G$, оно будет содержаться внутри $gamma_r$,
  если только $r$ достаточно близко к единице. Пусть $epsilon$ — произвольное
  положительное число. Выберем $r_0$ и $rho_0$ $(<r_0)$ так, чтобы
  $pi-pi rho_0^2$ было меньше $epsilon^2$. Наконец, пользуясь равномерной
  сходимостью последовательностей $\{f_n lr((z))\}$ и $\{f'_n lr((z))\}$ внутри
  $G$ к функциям $f(z)$ и $f' lr((z))$ соответственно (в силу теоремы
  Каратеодори), выберем $N_0 lr((epsilon))$ так, чтобы при $n>N_0$ на
  $gamma_(r_0)$ (и, следовательно, внутри $gamma_(r_0)$) выполнялись
  неравенства:
  $
    abs(f_n lr((z))-f(z))<r_0-rho_0 quad "и"
    abs(f'_n lr((z))-f' lr((z)))<epsilon.
  $
  Тогда будем иметь:
  $
    integral.double_G abs(f'_n lr((z))-f' lr((z)))^2 dif x dif y \
    =integral.double_(g_(r_0)) abs(f'_n lr((z))-f' lr((z)))^2 dif x dif y
    +integral.double_(G without g_(r_0))
    abs(f'_n lr((z))-f' lr((z)))^2 dif x dif y \
    <=epsilon^2 "пл" g_(r_0)
    +2 integral.double_(G without g_(r_0)) abs(f'_n lr((z)))^2 dif x dif y
    +2 integral.double_(G without g_(r_0)) abs(f' lr((z)))^2 dif x dif y.
  $

  #source(132, printed: 128)
  Интеграл $integral.double_(G without g_(r_0)) abs(f' lr((z)))^2 dif x dif y$
  представляет площадь образа той части области $G$, которая лежит вне
  $gamma_(r_0)$, т. е. площадь кругового кольца $r_0<abs(w)<1$, равную
  $pi-pi r_0^2$; по предположению она меньше, чем $epsilon^2$. Интеграл
  $integral.double_(G without g_(r_0)) abs(f'_n lr((z)))^2 dif x dif y$
  представляет площадь образа той же части, но при отображении $w=f_n lr((z))$.
  Так как на $gamma_(r_0)$ выполнено неравенство
  $abs(f_n lr((z))-f(z))<r_0-rho_0$, то этот образ содержится между единичной
  окружностью и окружностью $abs(w)=rho_0$; поэтому площадь образа меньше, чем
  $pi-pi rho_0^2$, т. е. меньше $epsilon^2$. Замечая еще, что $"пл" g_(r_0)<S$,
  получаем: #eq[$
    integral.double_G abs(f'_n lr((z))-f' lr((z)))^2 dif x dif y
    <epsilon^2(S+4).
  $] <eq:area-conformal-derivative-bound>

  Обратимся к интегралу
  $integral.double_G abs(f' lr((z)))^2 abs(f_n lr((z))-f(z))^2 dif x dif y$;
  имеем: #eq[$
    integral.double_G abs(f' lr((z)))^2 abs(f_n lr((z))-f(z))^2 dif x dif y \
    =integral.double_(g_(r_0))
    abs(f' lr((z)))^2 abs(f_n lr((z))-f(z))^2 dif x dif y \
    +integral.double_(G without g_(r_0))
    abs(f' lr((z)))^2 dot abs(f_n lr((z))-f(z))^2 dif x dif y \
    <=epsilon^2 integral.double_(g_(r_0)) abs(f' lr((z)))^2 dif x dif y
    +4 integral.double_(G without g_(r_0)) abs(f' lr((z)))^2 dif x dif y
    <pi epsilon^2+4epsilon^2=(pi+4)epsilon^2.
  $] <eq:area-conformal-mixed-bound>
  Из неравенств @eq:area-conformal-map-difference-estimate,
  @eq:area-conformal-derivative-bound, @eq:area-conformal-mixed-bound заключаем,
  что
  $
    integral.double_G
    abs([f_n lr((z))]^k f'_n lr((z))-[f(z)]^k f' lr((z)))^2 dif x dif y \
    <=2 integral.double_G abs(f'_n lr((z))-f' lr((z)))^2 dif x dif y
    +2k^2 integral.double_G
    abs(f' lr((z)))^2 abs(f_n lr((z))-f(z))^2 dif x dif y \
    <epsilon^2 [2S+8+2k^2(pi+4)] quad "при" n>N_0 lr((epsilon)).
  $
  Так как $epsilon$ здесь произвольно мало, то
  $
    lim_(n -> infinity) integral.double_G
    abs([f_n lr((z))]^k f'_n lr((z))-[f(z)]^k f' lr((z)))^2 dif x dif y=0,
  $
  что и требовалось доказать.
]

#source(133, printed: 129)
#theorem[
  Пусть $G$ — область Каратеодори и $F(z)$ — функция, аналитическая в области
  $G$ и удовлетворяющая условию
  $
    integral.double_G abs(F(z))^2 dif x dif y<infinity #footnote[
      Интеграл понимается как несобственный.
    ].
  $
  Тогда для любого $epsilon>0$ существует многочлен $Pi(z)$ такой, что
  $ integral.double_G abs(F(z)-Pi(z))^2 dif x dif y<epsilon^2. $
] <thm:area-polynomial-density>

#proof[
  Заменяя $z$ в функции $F(z)$ через $f^(-1) lr((w))$, получим функцию
  $F^ast lr((w))$, для которой будет выполнено условие
  $
    integral.double_(abs(w)<1)
    abs(F^ast lr((w)) f^(-1 prime) lr((w)))^2 dif u dif v
    =integral.double_G abs(F(z))^2 dif x dif y=C<infinity.
  $
  Пусть
  $ phi(w)=F^ast lr((w)) f^(-1 prime) lr((w))=sum_0^infinity a_n w^n; $
  тогда
  $
    integral.double_(abs(w)<=r<1) abs(phi(w))^2 dif u dif v
    =integral_0^(2pi) integral_0^r
    abs(sum_0^infinity a_n w^n)^2 r dif r dif theta \
    =integral_0^r dif r lr(
      [integral_0^(2pi)
        sum_0^infinity sum_0^infinity a_n overline(a_m)
        r^(n+m+1) e^(i(n-m)theta) dif theta]
    ) \
    =2pi integral_0^r sum_0^infinity abs(a_k)^2 r^(2k+1) dif r
    =pi sum_0^infinity abs(a_k)^2 r^(2k+2)/(k+1)<=C.
  $
  Отсюда следует, что $pi sum_0^N abs(a_k)^2 r^(2k+2)/(k+1)<=C$ при любом $N$ и
  $r<1$, поэтому $pi sum_0^N abs(a_k)^2/(k+1)<=C$, и далее
  $pi sum_0^infinity abs(a_k)^2/(k+1)<=C$, т. е. ряд
  $sum_0^infinity a_k^2/(k+1)$ сходится.

  Рассмотрим интеграл
  $
    integral.double_(abs(w)<=r<1)
    abs(phi(w)-sum_0^N a_k w^k)^2 dif u dif v \
    =integral.double_(abs(w)<=r<1)
    abs(sum_(N+1)^infinity a_k w^k)^2 dif u dif v
    =pi sum_(N+1)^infinity abs(a_k)^2 r^(2k+2)/(k+1)
    <=pi sum_(N+1)^infinity abs(a_k)^2/(k+1).
  $
  #source(134, printed: 130)
  Переходя здесь к пределу при $r -> 1$, получим:
  $
    integral.double_(abs(w)<1)
    abs(phi(w)-sum_0^N a_k w^k)^2 dif u dif v
    <=pi sum_(N+1)^infinity abs(a_k)^2/(k+1)
  $
  и, наконец,
  $
    lim_(N -> infinity) integral.double_(abs(w)<1)
    abs(phi(w)-sum_0^N a_k w^k)^2 dif u dif v=0.
  $

  Возвращаясь к первоначальному переменному посредством преобразования $w=f(z)$,
  найдем:
  $
    integral.double_(abs(w)<1)
    abs(phi(w)-sum_0^N a_k w^k)^2 dif u dif v \
    =integral.double_G abs(F(z)/(f' lr((z)))-sum_0^N a_k [f(z)]^k)^2
    abs(f' lr((z)))^2 dif x dif y \
    =integral.double_G
    abs(F(z)-sum_0^N a_k [f(z)]^k f' lr((z)))^2 dif x dif y,
  $
  и, следовательно,
  $
    lim_(N -> infinity) integral.double_G
    abs(F(z)-sum_0^N a_k [f(z)]^k f' lr((z)))^2 dif x dif y=0.
  $

  Теперь, опираясь на лемму и на теорему Рунге, покажем, что функции
  $sum_0^N a_n [f(z)]^n f' lr((z))$ можно заменить здесь многочленами.

  Пусть $epsilon$ — произвольное положительное число. Фиксируем $N_0=N(epsilon)$
  так, чтобы выполнялось неравенство
  $
    integral.double_G abs(F(z)-sum_0^(N_0) a_k [f(z)]^k f' lr((z)))^2 dif x dif
    y
    <epsilon^2/16.
  $

  Далее, замечая, что
  $
    integral.double_G abs(
      sum_0^(N_0) a_k [f(z)]^k f' lr((z))
      -sum_0^(N_0) a_k [f_n lr((z))]^k f'_n lr((z))
    )^2 dif x dif y \
    <=(N_0+1) sum_0^(N_0) abs(a_k)^2 integral.double_G
    abs([f(z)]^k f' lr((z))-[f_n lr((z))]^k f'_n lr((z)))^2 dif x dif y,
  $
  #source(135, printed: 131)
  выберем, опираясь на лемму, $n=n_0 lr((epsilon))$, так, чтобы правая часть
  неравенства была меньше $epsilon^2/16$. Тогда будем иметь: #eq[$
    integral.double_G
    abs(F(z)-sum_0^(N_0) a_k [f_(n_0) lr((z))]^k f'_(n_0) lr((z)))^2
    dif x dif y \
    <=2 integral.double_G
    abs(F(z)-sum_0^(N_0) a_k [f(z)]^k f' lr((z)))^2 dif x dif y \
    +2 integral.double_G abs(
      sum_0^(N_0) a_k [f(z)]^k f' lr((z))
      -sum_0^(N_0) a_k [f_(n_0) lr((z))]^k f'_(n_0) lr((z))
    )^2 dif x dif y
    <epsilon^2/4.
  $] <eq:area-density-map-approximation>

  Применяя к функции $sum_0^(N_0) a_k [f_(n_0) lr((z))]^k f'_(n_0) lr((z))$,
  аналитической в односвязной области $G_(n_0)$, и к множеству
  $overline(G) subset G_(n_0)$ теорему Рунге, найдем многочлен $Pi(z)$ такой,
  что
  $
    abs(sum_0^(N_0) a_k [f_(n_0) lr((z))]^k f'_(n_0) lr((z))-Pi(z))^2
    <epsilon^2/(4S), quad z in overline(G),
  $
  где $S$ обозначает площадь области $G$. Тогда получим: #eq[$
    integral.double_G
    abs(sum_0^(N_0) a_k [f_(n_0) lr((z))]^k f'_(n_0) lr((z))-Pi(z))^2
    dif x dif y<epsilon^2/4.
  $] <eq:area-density-polynomial-approximation>
  и, наконец, сопоставляя @eq:area-density-map-approximation и
  @eq:area-density-polynomial-approximation:
  $ integral.double_G abs(F(z)-Pi(z))^2 dif x dif y<epsilon^2, $
  что и требовалось показать.
]

Области Каратеодори не являются самыми общими областями, на которые
распространяется доказанная теорема. Она остается в силе для всех областей,
которые в известном смысле, допускающем вполне точные количественные
характеристики, близки к областям Каратеодори.

Исследования этих вопросов, потребовавшие привлечения тонких средств анализа и
теории функций, принадлежат М. В. Келдышу, А. Л. Шагиняну и М. М. Джрбашяну. Мы
отсылаем читателя к оригинальным работам этих ученых.

#metadata(none) <def:area-square-integrable>
Обозначим для краткости совокупность всех функций $\{F(z)\}$, аналитических в
области Каратеодори $G$ и удовлетворяющих #source(136, printed: 132)условию
$ integral.double_G abs(F(z))^2 dif x dif y<infinity, $
(функции *с интегрируемым квадратом модуля*#idx(
  "Функции",
  "с интегрируемым квадратом модуля",
  target: <def:area-square-integrable>,
)) через $H'_2$. По доказанной теореме, для каждой функции $F(z) in H'_2$
существует последовательность многочленов $Pi_n lr((z))$, удовлетворяющая
условию
$
  lim_(n -> infinity) integral.double_G
  abs(F(z)-Pi_n lr((z)))^2 dif x dif y=0,
$
т. е. #metadata(none) <def:area-mean-convergence>*сходящаяся к $F$ в
среднем*#idx("Сходимость в среднем", target: <def:area-mean-convergence>) (по
площади области). Покажем, что для аналитических функций комплексного
переменного из сходимости в среднем вытекает равномерная сходимость внутри
области. В самом деле, пусть $z_0 in G$ и $rho_0$ — расстояние этой точки до
границы области $G$; тогда круг $k:abs(z-z_0)<rho_0$ принадлежит области $G$.
Если $\{F_n lr((z))\}$ — последовательность аналитических функций, сходящаяся в
среднем к $F(z)$ и
$ integral.double_G abs(F(z)-F_n lr((z)))^2 dif x dif y=epsilon_n^2, $
то, тем более,
$ integral.double_k abs(F(z)-F_n lr((z)))^2 dif x dif y<=epsilon_n^2. $
Разложим $F(z)-F_n lr((z))$ в ряд Тейлора по степеням $z-z_0$:
$ F(z)-F_n lr((z))=sum_0^infinity a_k (z-z_0)^k. $
В силу выкладки, проведенной в начале доказательства теоремы этого пункта,
имеем:
$
  pi sum_0^infinity abs(a_k)^2 rho_0^(2k+2)/(k+1)
  <=integral.double_k abs(F(z)-F_n lr((z)))^2 dif x dif y<=epsilon_n^2,
$
откуда
$ pi rho_0^2 abs(a_0)^2<=epsilon_n^2. $
Но $a_0=F(z_0)-F_n lr((z_0))$, следовательно,
$ abs(F(z_0)-F_n lr((z_0)))^2<=epsilon_n^2/(pi rho_0^2). $
Этим неравенством и устанавливается равномерная сходимость $\{F_n lr((z))\}$ к
$F(z)$ внутри области $G$.

#source(137, printed: 133)
Обратное предложение неверно: из равномерной сходимости некоторой
последовательности аналитических функций внутри данной области отнюдь еще не
следует сходимость в среднем. Так, например, последовательность
$\{sqrt(n+1) z^n\}$ равномерно сходится к нулю внутри единичного круга, тогда
как
$ integral.double_(abs(z)<1) abs(sqrt(n+1) z^n)^2 dif x dif y=pi $
при любом $n$, т. е. последовательность не сходится в среднем к нулю (а
следовательно, вообще не может сходиться в среднем, так как мы видели, что
предел в среднем, если он существует, должен совпадать с пределом в смысле
равномерной сходимости).

#point() <pt:area-orthogonal-polynomials> Построим последовательность
многочленов $\{P_n lr((z))\}$, степеней $n$, ортогональных и нормированных по
площади области $G$#idx(
  "Ортогональные и нормированные по площади многочлены",
  target: <pt:area-orthogonal-polynomials>,
), т. е. удовлетворяющих условиям
$ integral.double_G P_n lr((z)) overline(P_m lr((z))) dif x dif y=delta_(n m), $
где $delta_(n m)=0$, если $n != m$ и $delta_(n n)=1$ $(n,m=0,1,2,dots)$.

Потребуем еще для определенности, чтобы коэффициент при старшей степени $z$ в
выражении $P_n lr((z))$ был действительным положительным числом. Тогда
многочлены будут определены единственным образом. А именно, для $P_0 lr((z))$
получим: $P_0 lr((z))=1/sqrt(S)$, где $S$ — площадь области $G$. Пусть
многочлены $P_0 lr((z)),P_1 lr((z)),dots,P_n lr((z))$ уже построены, причем
степень многочлена $P_j lr((z))$ совпадает с $j$ $(j=0,dots,n)$. Тогда любой
многочлен $p(z)$ степени $n+1$ с положительным коэффициентом $mu$ при $z^(n+1)$
может быть записан в виде
$ p(z)=mu z^(n+1)+lambda_n P_n lr((z))+dots+lambda_0 P_0 lr((z)). $
Отсюда получаем:
$
  integral.double_G p(z) overline(P_m lr((z))) dif x dif y
  =mu integral.double_G z^(n+1) overline(P_m lr((z))) dif x dif y+lambda_m,
$
и, следовательно, условия
$lambda_m=-mu integral.double_G z^(n+1) overline(P_m lr((z))) dif x dif y
=-mu c_m$ $(m=0,dots,n)$ необходимы и достаточны для того, чтобы было
$integral.double_G p(z) overline(P_m lr((z))) dif x dif y=0$
$(m=0,dots,n)$.

При этих условиях $p(z)$ приобретает вид
$p(z)=mu[z^(n+1)-c_n P_n lr((z))-dots-c_0 P_0 lr((z))]=mu q(z)$, где
$q(z) != 0$, причем коэффициенты многочлена $q(z)$ не зависят от $mu$.

#source(138, printed: 134)
Имеем:
$
  integral.double_G abs(p(z))^2 dif x dif y
  =mu^2 integral.double_G abs(q(z))^2 dif x dif y != 0,
$
и, следовательно, существует одно и только одно значение $mu$ (действительное и
положительное), для которого
$ integral.double_G abs(p(z))^2 dif x dif y=1. $

Из этих рассуждений вытекает, что если ортогональные и нормированные многочлены
$P_0 lr((z)),dots,P_n lr((z))$ уже построены, то существует один и только один
(при условии положительности старшего коэффициента) многочлен $P_(n+1) lr((z))$,
составляющий с ними ортогональную и нормированную систему. Таким образом,
существование и единственность требуемой системы многочленов установлены.

Замечая, что любой многочлен $Pi_n lr((z))$ степени не выше $n$ может быть
представлен в виде
$ Pi_n lr((z))=c_0 P_0 lr((z))+dots+c_n P_n lr((z)), $
будем подбирать коэффициенты $c_j$ $(j=0,dots,n)$ так, чтобы интеграл
$ integral.double_G abs(F(z)-Pi_n lr((z)))^2 dif x dif y, $
где $F(z) in H'_2$, имел наименьшее возможное значение. Простая выкладка
приводит к следующему результату:
$
  integral.double_G abs(F(z)-Pi_n lr((z)))^2 dif x dif y \
  =integral.double_G [F(z)-sum_0^n c_j P_j lr((z))]
  dot [overline(F(z))-sum_0^n overline(c_j) overline(P_j lr((z)))] dif x dif y \
  =integral.double_G abs(F(z))^2 dif x dif y
  -sum_0^n c_j integral.double_G overline(F(z)) P_j lr((z)) dif x dif y \
  -sum_0^n overline(c_j) integral.double_G
  F(z) overline(P_j lr((z))) dif x dif y+sum_0^n abs(c_j)^2.
$

#metadata(none) <def:area-fourier-coefficients>
Обозначим $integral.double_G F(z) overline(P_j lr((z))) dif x dif y$ через $a_j$
$(j=0,1,2,dots)$ и будем называть эти числа *коэффициентами Фурье функции
$F(z)$*#idx("Фурье", "коэффициенты", target: <def:area-fourier-coefficients>),
относительно системы $\{P_n lr((z))\}$. Тогда последнее соотношение #source(
  139,
  printed: 135,
)перепишется так:
$
  integral.double_G abs(F(z)-Pi_n lr((z)))^2 dif x dif y \
  =integral.double_G abs(F(z))^2 dif x dif y
  -sum_0^n c_j overline(a_j)-sum_0^n overline(c_j) a_j
  +sum_0^n c_j overline(c_j) \
  =integral.double_G abs(F(z))^2 dif x dif y
  -sum_0^n abs(a_j)^2+sum_0^n abs(c_j-a_j)^2>=0.
$

Отсюда следует, что искомое наименьшее значение достигается только при $c_j=a_j$
$(j=0,dots,n)$ и равно
$ integral.double_G abs(F(z))^2 dif x dif y-sum_0^n abs(a_j)^2>=0. $
Итак, #eq[$
  integral.double_G abs(F(z)-Pi_n lr((z)))^2 dif x dif y
  >=integral.double_G abs(F(z)-sum_0^n a_j P_j lr((z)))^2 dif x dif y \
  =integral.double_G abs(F(z))^2 dif x dif y-sum_0^n abs(a_j)^2>=0,
$] <eq:area-fourier-least-squares>
где $a_j$ — коэффициенты Фурье функции $F(z)$.

В силу теоремы предыдущего пункта, для функции $F(z)$ существует
последовательность многочленов $\{Pi_n lr((z))\}$ такая, что
$
  lim_(n -> infinity) integral.double_G
  abs(F(z)-Pi_n lr((z)))^2 dif x dif y=0.
$
В силу неравенства @eq:area-fourier-least-squares, тем же свойством обладает
последовательность многочленов $\{sum_0^n a_j P_j lr((z))\}$. Иными словами, эта
последовательность сходится в среднем к $F(z)$:
#eq[$
  lim_(n -> infinity) integral.double_G
  abs(F(z)-sum_0^n a_j P_j lr((z)))^2 dif x dif y=0.
$]
<eq:area-fourier-mean-convergence>
Отсюда, по предыдущему пункту, заключаем, что та же последовательность
равномерно сходится к $F(z)$ внутри $G$, т. е. для #source(
  140,
  printed: 136,
)любой функции $F(z) in H'_2$ справедливо разложение:
#eq[$
  F(z)=sum_0^infinity a_n P_n lr((z)), quad
  a_n=integral.double_G F(z) overline(P_n lr((z))) dif x dif y.
$]
<eq:area-fourier-expansion>
Оно называется *разложением Фурье функции $F(z)$*#idx(
  "Фурье",
  "разложение",
  target: <eq:area-fourier-expansion>,
) (по ортогональным по площади многочленам $\{P_n lr((z))\}$).

Сравнивая @eq:area-fourier-mean-convergence и @eq:area-fourier-least-squares,
получаем:
$
  lim_(n -> infinity) [integral.double_G abs(F(z))^2 dif x dif y
    -sum_0^n abs(a_j)^2]=0,
$
т. е. ряд $sum_0^infinity abs(a_n)^2$ сходится, причем
#eq[$ sum_0^infinity abs(a_n)^2=integral.double_G abs(F(z))^2 dif x dif y. $]
<eq:area-parseval-identity>
Это соотношение представляет *равенство Парсеваля*#idx(
  "Парсеваля равенство",
  target: <eq:area-parseval-identity>,
) для рассматриваемых разложений.

Убедимся в том, что a priori написанный ряд #eq[$
  sum_0^infinity alpha_n P_n lr((z)),
$] <eq:area-fourier-series>
для которого выполнено условие
#eq[$ sum_0^infinity abs(alpha_n)^2<infinity, $]
<eq:area-square-summable-coefficients>
представляет ряд Фурье некоторой функции $Phi(z) in H'_2$. В самом деле, по п.
@pt:area-polynomial-approximation, из того что
$
  integral.double_G abs(sum_(n+1)^(n+p) alpha_k P_k lr((z)))^2 dif x dif y
  =sum_(n+1)^(n+p) abs(alpha_k)^2,
$
вытекает
$
  abs(sum_(n+1)^(n+p) alpha_k P_k lr((z_0)))^2
  <=(sum_(n+1)^(n+p) abs(alpha_k)^2)/(pi rho_0^2),
$
где $rho_0$ — расстояние точки $z_0$ до границы области $G$, и так как ряд
@eq:area-square-summable-coefficients сходится, то и ряд @eq:area-fourier-series
равномерно сходится внутри области $G$, и, следовательно, сумма его есть
некоторая аналитическая функция $Phi(z)$. Пусть $overline(g)$ — замкнутая
область, содержащаяся #source(141, printed: 137)в области $G$. В силу
равномерной сходимости ряда @eq:area-fourier-series, имеем:
$
  integral.double_g abs(Phi(z))^2 dif x dif y
  =lim_(n -> infinity) integral.double_g
  abs(sum_0^n alpha_k P_k lr((z)))^2 dif x dif y.
$
Но
$
  integral.double_g abs(sum_0^n alpha_k P_k lr((z)))^2 dif x dif y
  <=integral.double_G abs(sum_0^n alpha_k P_k lr((z)))^2 dif x dif y
  =sum_0^n abs(alpha_k)^2<=sum_0^infinity abs(alpha_k)^2,
$
поэтому
$
  integral.double_g abs(Phi(z))^2 dif x dif y
  <=sum_0^infinity abs(alpha_k)^2<infinity,
$
и так как $overline(g)$ — любая замкнутая область, содержащаяся в области $G$,
то интеграл $integral.double_G abs(Phi(z))^2 dif x dif y$ существует (сходится),
т. е. $Phi(z) in H'_2$. При этом
$ integral.double_G abs(Phi(z))^2 dif x dif y<=sum_0^infinity abs(alpha_k)^2. $

Применив установленный результат к ряду
$sum_(n+1)^infinity alpha_k P_k lr((z))=Phi(z)-sum_0^n alpha_k P_k lr((z))$,
найдем:
$
  integral.double_G abs(Phi(z)-sum_0^n alpha_k P_k lr((z)))^2 dif x dif y
  <=sum_(n+1)^infinity abs(alpha_k)^2.
$
Поэтому при $n>=m$, где $m$ — произвольное целое неотрицательное число:
$
  abs(integral.double_G Phi(z) overline(P_m lr((z))) dif x dif y-alpha_m)^2 \
  =abs(
    integral.double_G [Phi(z)-sum_0^n alpha_k P_k lr((z))]
    overline(P_m lr((z))) dif x dif y
  )^2 \
  <=integral.double_G abs(Phi(z)-sum_0^n alpha_k P_k lr((z)))^2 dif x dif y
  integral.double_G abs(overline(P_m lr((z))))^2 dif x dif y
  <=sum_(n+1)^infinity abs(alpha_k)^2,
$
#source(142, printed: 138)
и так как левая часть не зависит от $n$, а правая стремится к нулю при
$n -> infinity$, то $alpha_m=integral.double_G
Phi(z) overline(P_m lr((z))) dif x dif y$ $(m=0,1,2,dots)$, откуда и следует,
что ряд @eq:area-fourier-series есть ряд Фурье функции $Phi(z) in H'_2$.

Из доказанного следует полнота пространства $H'_2$. Именно, покажем, что если
последовательность $\{F_n lr((z))\} subset H'_2$ удовлетворяет критерию Коши:
для каждого $epsilon>0$
$integral.double_G abs(F_m lr((z))-F_n lr((z)))^2 dif x dif y<epsilon^2$ при
$m>N(epsilon)$ и $n>N(epsilon)$, то она сходится в среднем к некоторой функции
$F(z) in H'_2$.

Положим:
$ F_n lr((z))=sum_0^infinity a_k^((n)) P_k lr((z)); $
тогда
$
  integral.double_G abs(F_m lr((z))-F_n lr((z)))^2 dif x dif y
  =sum_0^infinity abs(a_k^((m))-a_k^((n)))^2<epsilon^2
$
при $m>N(epsilon)$ и $n>N(epsilon)$.

Следовательно,
$
  abs(a_k^((m))-a_k^((n)))<epsilon, quad "при" m>N(epsilon),n>N(epsilon)
  "и" k "фиксированном."
$
Отсюда вытекает существование пределов коэффициентов:
$ lim_(m -> infinity) a_k^((m))=a_k, quad k=0,1,2,dots $

Пусть $Q$ — любое натуральное число. Тогда из неравенства
$
  sum_(k=0)^Q abs(a_k^((m))-a_k^((n)))^2
  <=sum_(k=0)^infinity abs(a_k^((m))-a_k^((n)))^2
$
выводим:
$ sum_(k=0)^Q abs(a_k^((m))-a_k^((n)))^2<epsilon^2, $
или, переходя к пределу при $m -> infinity$:
$ sum_(k=0)^Q abs(a_k-a_k^((n)))^2<=epsilon^2 quad "при" n>N(epsilon). $
Отсюда следует, во-первых, что
$
  sum_(k=1)^Q abs(a_k)^2<=sum_(k=0)^Q
  (abs(a_k^((n)))+abs(a_k-a_k^((n))))^2
  <=2sum_0^infinity abs(a_k^((n)))^2+2epsilon^2,
$

#source(143, printed: 139)
т. е. ряд $sum_0^infinity abs(a_k)^2$ сходится, и, во-вторых, что
$ sum_(k=0)^infinity abs(a_k-a_k^((n)))^2<=epsilon^2 quad "при" n>N(epsilon). $
Следовательно, $sum_0^infinity a_k P_k lr((z))=F(z) in H'_2$ и
последовательность $\{F_n lr((z))\}$ сходится к $F(z)$ в среднем. Полнота
пространства $H'_2$ доказана.

Применим полученные результаты к построению ряда Фурье для производной
$f' lr((z))$ от функции $f(z)$, конформно отображающей область $G$ на единичный
круг $(f(z_0)=0$, $f' lr((z_0))>0)$.

Очевидно, что $f' lr((z)) in H'_2$, так как
$integral.double_G abs(f' lr((z)))^2 dif x dif y=pi$. Докажем, что для любой
функции $F(z) in H'_2$, удовлетворяющей условию $F(z_0) != 0$, выполняется
соотношение #eq[$
  integral.double_G abs(F(z)/F(z_0))^2 dif x dif y
  >=integral.double_G abs((f' lr((z)))/(f' lr((z_0))))^2 dif x dif y
  =pi/abs(f' lr((z_0)))^2,
$] <eq:area-map-extremal-norm>
причем знак равенства имеет место только в том случае, когда
$F(z)/F(z_0)=(f' lr((z)))/(f' lr((z_0)))$.

В самом деле,
$
  integral.double_G abs(F(z)/F(z_0))^2 dif x dif y
  =integral.double_(abs(w)<1)
  abs(F[f^(-1) lr((w))]/F(z_0))^2
  abs(f^(-1 prime) lr((w)))^2 dif u dif v;
$
положим: $phi(w)=F[f^(-1) lr((w))]/F(z_0) f^(-1 prime) lr((w))
=sum_0^infinity a_n w^n$; тогда найдем (см. выкладку в п.
@pt:area-polynomial-approximation):
#eq[$
  integral.double_G abs(F(z)/F(z_0))^2 dif x dif y
  >=pi sum_0^infinity abs(a_n)^2/(n+1)>=pi abs(a_0)^2.
$]
<eq:area-map-extremal-coefficients>
Но $a_0=phi(0)=F[f^(-1) lr((0))]/F(z_0) f^(-1 prime) lr((0))=1/(f' lr((z_0)))$
(так как $f^(-1) lr((0))=z_0$), поэтому
$ integral.double_G abs(F(z)/F(z_0))^2 dif x dif y>=pi/abs(f' lr((z_0)))^2. $
Знак равенства здесь предполагает равенство в
@eq:area-map-extremal-coefficients, т. е. равенство
$ pi abs(a_0)^2=pi sum_0^infinity abs(a_n)^2/(n+1), $
#source(144, printed: 140)
откуда $a_1=a_2=dots=0$ и $phi(w)=a_0=1/(f' lr((z_0)))$, т. е.
$F[f^(-1) lr((w))]/F(z_0)=1/(f^(-1 prime) lr((w)) dot f' lr((z_0)))$, и,
наконец, $F(z)/F(z_0)=(f' lr((z)))/(f' lr((z_0)))$, что и требовалось доказать.

Рассмотрим многочлен
$K_n lr((z,z_0))=sum_0^n P_k lr((z)) overline(P_k lr((z_0)))$. Очевидно,
$ K_n lr((z_0,z_0))=sum_0^n abs(P_k lr((z_0)))^2 != 0 $
<eq:area-kernel-diagonal>
(так как $P_0 lr((z_0)) != 0$) и, следовательно, в силу
@eq:area-map-extremal-norm:
$
  integral.double_G abs((K_n lr((z,z_0)))/(K_n lr((z_0,z_0))))^2 dif x dif y
  =(sum_0^n abs(overline(P_k lr((z_0))))^2)
  /((sum_0^n abs(P_k lr((z_0)))^2)^2) \
  =1/(sum_0^n abs(P_k lr((z_0)))^2)>=pi/abs(f' lr((z_0)))^2.
$

Так как найденное неравенство имеет место при любом $n$, то ряд
$sum_0^infinity abs(P_k lr((z_0)))^2$ сходится, причем
$ 1/(sum_0^infinity abs(P_k lr((z_0)))^2)>=pi/abs(f' lr((z_0)))^2. $

Из сходимости ряда $sum_0^infinity abs(overline(P_k lr((z_0))))^2$ следует, что
$sum_0^infinity overline(P_k lr((z_0))) P_k lr((z))$ является рядом Фурье
некоторой функции $K(z,z_0) in H'_2$. Для нее
$integral.double_G abs(K(z,z_0))^2 dif x dif y
=sum_0^infinity abs(P_k lr((z_0)))^2$, откуда
#eq[$
  integral.double_G abs(K(z,z_0)/K(z_0,z_0))^2 dif x dif y
  =1/(sum_0^infinity abs(P_k lr((z_0)))^2)>=pi/abs(f' lr((z_0)))^2.
$]
<eq:area-kernel-extremal-lower-bound>

Пусть $sum_0^infinity c_k P_k lr((z))$ — ряд Фурье для $f' lr((z))$. Тогда
$
  pi/abs(f' lr((z_0)))^2=integral.double_G abs((f' lr((z)))/(f' lr((z_0))))^2
  dif x dif y
  =(sum_0^infinity abs(c_k)^2)/(abs(sum_0^infinity c_k P_k lr((z_0)))^2),
$
#source(145, printed: 141)
и так как $abs(sum_0^infinity c_k P_k lr((z_0)))^2
<=sum_0^infinity abs(c_k)^2 dot sum_0^infinity abs(P_k lr((z_0)))^2$, то
#eq[$
  pi/abs(f' lr((z_0)))^2
  =(sum_0^infinity abs(c_k)^2)/(abs(sum_0^infinity c_k P_k lr((z_0)))^2)
  >=1/(sum_0^infinity abs(P_k lr((z_0)))^2).
$]
<eq:area-kernel-extremal-upper-bound>

Сравнивая @eq:area-kernel-extremal-lower-bound и
@eq:area-kernel-extremal-upper-bound, заключаем, что
$pi/abs(f' lr((z_0)))^2=1/(sum_0^infinity abs(P_k lr((z_0)))^2)$, т. е.
#eq[$ f' lr((z_0))=#aroot(2, $pi sum_0^infinity abs(P_k lr((z_0)))^2$), $]
<eq:area-map-positive-derivative>
и далее, что для функции $F(z)=K(z,z_0)$ в соотношении
@eq:area-map-extremal-norm достигается равенство.

Поэтому $K(z,z_0)/K(z_0,z_0)=(f' lr((z)))/(f' lr((z_0)))$, т. е.
#eq[$
  f' lr((z))=(f' lr((z_0)))/K(z_0,z_0) K(z,z_0) \
  =sqrt(pi/(sum_0^infinity abs(P_k lr((z_0)))^2))
  sum_0^infinity overline(P_k lr((z_0))) P_k lr((z)).
$]
<eq:area-map-derivative-series>
Это и есть искомая формула, позволяющая находить $f' lr((z))$, а следовательно,
и функцию $f(z)$, конформно отображающую данную область на круг. Разложение
последней функции в равномерно сходящийся ряд многочленов (однако
неортогональных) получаем в виде #eq[$
  f(z)=integral_(z_0)^z f' lr((z)) dif z \
  =sqrt(pi/(sum_0^infinity abs(P_k lr((z_0)))^2))
  sum_0^infinity overline(P_k lr((z_0)))
  integral_(z_0)^z P_k lr((z)) dif z.
$] <eq:area-map-polynomial-series>

Для функции $f(z)/(f' lr((z_0)))$ производная в точке $z_0$ равна 1, поэтому
$w=f(z)/(f' lr((z_0)))$ конформно отображает область $G$ на круг, радиус
которого $R_(z_0)=1/(f' lr((z_0)))$ есть конформный радиус области относительно
#source(
  146,
  printed: 142,
)точки $z_0$ (см. п. @pt:riemann-mapping-theorem). Из формулы
@eq:area-map-positive-derivative получаем:
#eq[$ R_(z_0)=1/sqrt(pi sum_0^infinity abs(P_k lr((z_0)))^2). $]
<eq:area-conformal-radius-series>

В заключение заметим, что для случая области, ограниченной замкнутой жордановой
спрямляемой кривой $Gamma$, можно строить многочлены $\{p_n lr((z))\}$,
ортогональные и нормированные на контуре:
$ integral_Gamma p_n lr((z)) dot overline(p_m lr((z))) abs(dif z)=delta_(n m), $
<eq:contour-orthonormality>
и изучать разложения в ряды по этим многочленам. Соответствующая теория была
развита в трудах В. И. Смирнова, М. В. Келдыша, М. А. Лаврентьева и П. П.
Коровкина.
