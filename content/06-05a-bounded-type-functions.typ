#import "main-defs.typ": defined-term, eq, idx, page-ref, point, source

== Функции ограниченного вида <sec:bounded-type-functions>

#source(230)
#point() <pt:bounded-type-functions>
Пусть $h(z)$ — действительная функция, определенная в некоторой области.
Обозначим через $h^+ lr((z))$ функцию, совпадающую с $h(z)$ в точках, в которых
$h(z)>=0$, и равную нулю там, где $h(z)<0$. Аналогично, $h^- lr((z))$ будет
функцией, совпадающей с $-h(z)$ в точках, в которых $h(z)<=0$, и равной нулю
там, где $h(z)>0$. Очевидно,
$ h(z)=h^+ lr((z))-h^- lr((z)) quad "и" abs(h(z))=h^+ lr((z))+h^- lr((z)). $

Если $h(z)$ — субгармоническая функция в области $G$, то и $h^+ lr((z))$
является субгармонической в той же области. В самом деле, для
#source(231)
каждой точки $z_0 in G$ и всех достаточно малых $rho$ выполняется неравенство
$
  h(z)<=1/(2pi) integral_0^(2pi) h(z+rho e^(i alpha)) dif alpha
  <=1/(2pi) integral_0^(2pi) h^+ lr((z+rho e^(i alpha))) dif alpha.
$
Если $h(z)>=0$, то $h^+ lr((z))=h(z)$, и мы получаем:
$ h^+ lr((z))<=1/(2pi) integral_0^(2pi) h^+ lr((z+rho e^(i alpha))) dif alpha. $
Но это соотношение остается в силе и для точек, в которых $h(z)<0$, так как в
них $h^+ lr((z))$ обращается в нуль. Итак, $h^+ lr((z))$ — субгармоническая
функция.

Из доказанного вытекает, что неотрицательная функция $ln^+ abs(f(z))$, где
$f(z)$ — функция, аналитическая в области $G$, является субгармонической в этой
области.

Пусть $G$ есть круг $abs(z)<R$; предполагая, что $f(z) equiv.not 0$, и
представляя $ln abs(f(z))$ в виде $ln^+ abs(f(z))-ln^- abs(f(z))$, перепишем
формулу @eq:jensen-formula в виде #eq[$
  1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha \
  =ln abs((f^((lambda)) lr((0)))/(lambda!))
  +ln rho^lambda product_1^(n(rho)) rho/abs(a_k) \
  +1/(2pi) integral_0^(2pi) ln^- abs(f(rho e^(i alpha))) dif alpha.
$] <eq:bounded-type-jensen-decomposition>
Из этой формулы вытекает, что
$
  1/(2pi) integral_0^(2pi) ln^- abs(f(rho e^(i alpha))) dif alpha \
  <=1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha
  -ln abs((f^((lambda)) lr((0)))/(lambda!))-lambda ln rho,
$
и поэтому ограниченность интеграла
$
  1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha quad (0<rho<R)
$
означает, что
$
  op(overline("lim"), limits: #true)_(rho->R)
  1/(2pi) integral_0^(2pi) ln^- abs(f(rho e^(i alpha))) dif alpha<+infinity,
$
а поэтому и
$
  op(overline("lim"), limits: #true)_(rho->R)
  1/(2pi) integral_0^(2pi) abs(ln abs(f(rho e^(i alpha)))) dif alpha<+infinity.
$

#source(232)
С другой стороны, очевидно, что
$
  1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha
  <=1/(2pi) integral_0^(2pi) abs(ln abs(f(rho e^(i alpha)))) dif alpha.
$
Итак, условия #eq[$
  op(overline("lim"), limits: #true)_(rho->R)
  1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha<infinity
$] <eq:bounded-type-positive-log-mean>
и #eq[$
  op(overline("lim"), limits: #true)_(rho->R)
  1/(2pi) integral_0^(2pi) abs(ln abs(f(rho e^(i alpha)))) dif alpha<infinity
$] <eq:bounded-type-absolute-log-mean>
эквивалентны, если $f(z) equiv.not 0$.

Мы будем обозначать через $N$ совокупность всех функций, аналитических в круге
$abs(z)<R$, и в случае, когда $f(z) equiv.not 0$, удовлетворяющих условию
@eq:bounded-type-positive-log-mean или @eq:bounded-type-absolute-log-mean, и
называть ее #defined-term[#metadata(none)<def:bounded-type-function>классом
  функций ограниченного вида]. Класс этот был введен А.~Островским и братьями
Р.~и Ф.~Неванлинна.
#idx("Ограниченного вида функция", target: <def:bounded-type-function>)
#idx("Функция", "ограниченного вида", target: <def:bounded-type-function>)

Очевидно, каждая функция класса $N$ удовлетворяет вместе с тем и условию
@eq:jensen-bounded-logarithmic-mean так, что для $f(z) in N$,
$f(z) equiv.not 0$, ряд
$ sum_0^infinity (R-abs(a_k)), $ <eq:bounded-type-zero-sum>
где $a_k$ — нули функции $f(z)$, всегда сходится. Однако класс $N$ составляет
лишь правильную часть класса функций, подчиненных условию
@eq:jensen-bounded-logarithmic-mean. #metadata(
  none,
) <ex:bounded-type-imaginary-exponential>
Это можно видеть из непосредственного подсчета, убеждаясь, например, в том, что
функция $f(z)=exp (pi i)/(1-z)$ в единичном круге удовлетворяет условию
@eq:jensen-bounded-logarithmic-mean, но не удовлетворяет условию
@eq:bounded-type-positive-log-mean. В самом деле, функция
$1/i op("Ln") f(z)=pi/(1-z)+2k pi$ является аналитической в единичном круге, а
следовательно,
$
  ln abs(f(rho e^(i alpha)))
  =-op("Im") lr([1/i op("Ln") f(rho e^(i alpha))])
  =-(pi rho sin alpha)/(1+rho^2-2rho cos alpha)
$
есть функция, гармоническая в единичном круге. Поэтому
$ 1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha))) dif alpha=ln abs(f(0))=0 $
независимо от $rho$, и условие @eq:jensen-bounded-logarithmic-mean выполнено
(вообще оно выполняется для всех функций, не имеющих нулей). С другой стороны,
функция $ln^+ abs(f(rho e^(i alpha)))$ равна в данном случае
$ln abs(f(rho e^(i alpha)))$, если
#source(233)
$pi<=alpha<=2pi$, и равна нулю, если $0<=alpha<=pi$. Следовательно,
$
  1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha \
  =1/(2pi) integral_pi^(2pi) (-pi rho sin alpha)/(1+rho^2-2rho cos alpha)
  dif alpha \
  =-1/4 lr([ln(1+rho^2-2rho cos alpha)])_pi^(2pi)
  =1/2 ln frac(1+rho, 1-rho)->infinity quad "при" rho->1,
$ <eq:bounded-type-exponential-positive-mean>
т.~е. условие @eq:bounded-type-positive-log-mean не удовлетворяется.

Покажем, что если функции $f(z)$ и $phi(z)$ принадлежат классу $N$, то и
$f(z) plus.minus phi(z)$, а также $f(z) phi(z)$ принадлежат к классу $N$, т.~е.
$N$ можно рассматривать как #emph[кольцо функций]. Так как разность двух
функций, удовлетворяющих условию @eq:jensen-bounded-logarithmic-mean, может не
удовлетворять тому же условию, то отсюда лишний раз будет следовать, что класс
$N$ составляет лишь правильную часть всей совокупности функций, подчиненных
условию @eq:jensen-bounded-logarithmic-mean. В случае, когда
$f(z) plus.minus phi(z)$ или $f(z) phi(z)$ есть тождественный нуль, наше
утверждение очевидно, так как тождественный нуль входит в $N$. Пусть
$f(z) plus.minus phi(z)$, соответственно $f(z) phi(z)$, не равны тождественно
нулю.

Заметим, что
$
  ln^+ abs(f(z) plus.minus phi(z))<=ln^+ lr((abs(f(z))+abs(phi(z))))
  <=ln 2+ln^+ abs(f(z))+ln^+ abs(phi(z)).
$ <eq:bounded-type-sum-log-bound>
В самом деле, если $abs(f(z))<=1$ и $abs(phi(z))<=1$, то
$ln^+ lr((abs(f(z))+abs(phi(z))))<=ln 2$, а если по крайней мере одно из чисел
$abs(f(z))$ или $abs(phi(z))$ больше единицы, то
$
  ln^+ lr((abs(f(z))+abs(phi(z))))=ln(abs(f(z))+abs(phi(z))) \
  <=ln lr([2max(abs(f(z)), abs(phi(z)))]) \
  =ln 2+ln lr([max(abs(f(z)), abs(phi(z)))])
  <=ln 2+ln^+ abs(f(z))+ln^+ abs(phi(z)).
$
Итак,
$
  1/(2pi) integral_0^(2pi) ln^+ abs(
    f(rho e^(i alpha))
    plus.minus phi(rho e^(i alpha))
  ) dif alpha \
  <=ln 2+1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha
  +1/(2pi) integral_0^(2pi) ln^+ abs(phi(rho e^(i alpha))) dif alpha,
$
откуда и следует, что $f(z) plus.minus phi(z)$ принадлежит $N$, если $f(z)$ и
$phi(z)$ принадлежат $N$. Точно так же, замечая, что
$ ln^+ abs(f(z) phi(z))<=ln^+ abs(f(z))+ln^+ abs(phi(z)) $
(если по крайней мере одно из чисел $abs(phi(z))$ и $abs(f(z))$ не больше
единицы, то
$
  ln^+ abs(f(z) phi(z))<=ln^+ lr([max(abs(f(z)), abs(phi(z)))])
  <=ln^+ abs(f(z))+ln^+ abs(phi(z)),
$
#source(234)
если же оба числа $abs(phi(z))$ и $abs(f(z))$ превосходят единицу, то
$
  ln^+ abs(f(z) phi(z))=ln abs(f(z) phi(z)) \
  =ln abs(f(z))+ln abs(phi(z))=ln^+ abs(f(z))+ln^+ abs(phi(z))),
$
заключаем, что
$
  1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha)) phi(rho e^(i alpha)))
  dif alpha \
  <=1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha
  +1/(2pi) integral_0^(2pi) ln^+ abs(phi(rho e^(i alpha))) dif alpha,
$
и, следовательно, $f(z) dot phi(z)$ принадлежит $N$, если $f(z)$ и $phi(z)$
принадлежат $N$. Весьма важный подкласс функций ограниченного вида образуют
функции, ограниченные по модулю. Очевидно, что если $abs(f(z))<=C$, то
$1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha<=ln^+ C$, т.~е.
$f(z) in N$. Функции, ограниченные по модулю, составляют подкольцо класса $N$.

Из того, что разность двух функций класса $N$ принадлежит тому же классу,
следует, что _#metadata(none)<thm:bounded-type-uniqueness>если две функции
$f(z)$ и $phi(z)$ класса $N$ принимают одинаковые значения в точках
последовательности $\{zeta_n\}$, для которой ряд $sum (R-abs(zeta_k))$
расходится (если $zeta_k$ — $p$-кратный нуль $f(z)-phi(z)$, то соответствующее
слагаемое повторяется $p$ раз), то $f(z) equiv phi(z)$._

Действительно, рассуждая от противного и допуская, что
$f(z)-phi(z) equiv.not 0$, получим функцию класса $N$, для которой сумма
расстояний ее нулей до окружности $abs(z)=R$ образует расходящийся ряд, что
невозможно. Итак, $f(z)-phi(z) equiv 0$.

Заметим, что ряд $sum(R-abs(zeta_k))$ необходимо расходится в случае, когда
последовательность $\{zeta_k\}$ имеет по крайней мере одну предельную точку
$zeta_0$ внутри круга $abs(z)<R$, так как в этом случае не выполняется
необходимое условие сходимости ряда. Тогда наше утверждение представляет
специальный случай внутренней теоремы единственности (т.~I,
п.~@pt:analytic-identity-a-points гл.~@ch:integrals-power-series). Но если ни
одна из предельных точек последовательности $\{zeta_k\}$ не принадлежит кругу
$abs(z)<R$, то упомянутая теорема неприменима.

Мы видим, что для функций класса $N$ получается теорема единственности,
справедливая при более общих предположениях относительно того множества, на
котором указано равенство значений $f(z)$ и $phi(z)$, чем внутренняя теорема
единственности.

#point() <pt:nevanlinna-quotient>
Докажем, что _#metadata(none)<thm:nevanlinna-quotient>класс $N$ совпадает с
совокупностью всех аналитических в круге $abs(zeta)<R$ функций, допускающих
представление в виде частного двух аналитических ограниченных по
#source(235)
модулю функций_ #eq[$
  f(z)=(h_2 lr((z)))/(h_1 lr((z))).
$] <eq:nevanlinna-quotient>
Отсюда понятна важная роль класса $N$ в теории функций, а также наименование
функций этого класса функциями ограниченного вида; теорема эта принадлежит
Неванлинна.

Для доказательства рассмотрим какую-либо функцию $f(z)$ класса $N$. Пусть
$\{rho_n\}$ — возрастающая последовательность положительных чисел, сходящаяся к
$R$. Построим для каждого $rho_n$ непрерывную в замкнутом круге $abs(z)<=rho_n$
и гармоническую внутри этого круга функцию $u_n lr((z))$, которая в точках
окружности $abs(z)=rho_n$ совпадает с $ln^+ abs(f(z))$. В силу теоремы
@thm:generalized-subharmonic-maximum
п.~@pt:harmonic-mean-value-characterization, $u_n lr((z))$ будет гармонической
мажорантой для $ln^+ abs(f(z))$ в круге $abs(z)<rho_n$. Кроме того,
$u_n lr((z))$ неотрицательная в этом круге, так как она принимает
неотрицательные значения на окружности $abs(z)=rho_n$. Убедимся в том, что
$u_(n+1) lr((z))>=u_n lr((z))$ во всех точках $abs(z)<=rho_n$. Действительно,
$u_(n+1) lr((z))$, являясь гармонической мажорантой для $ln^+ abs(f(z))$ в круге
$abs(z)<rho_(n+1)$, превосходит значения $ln^+ abs(f(z))=u_n lr((z))$ в точках
окружности $abs(z)=rho_n$, а следовательно, является мажорантой для
$u_n lr((z))$ в круге $abs(z)<rho_n$.

Для значений функций $u_n lr((z))$ в начале координат имеем:
$
  u_n lr((0))=1/(2pi) integral_0^(2pi) u_n lr((rho_n e^(i alpha))) dif alpha
  =1/(2pi) integral_0^(2pi) ln^+ abs(f(rho_n e^(i alpha))) dif alpha,
$
и так как $f(z)$ принадлежит классу $N$, то последовательность $u_n lr((0))$
ограничена сверху. Но она является неубывающей последовательностью и,
следовательно, сходится. Поэтому, по @thm:harnack-series[теореме Гарнака]
(п.~@pt:harmonic-sequence-convergence), последовательность гармонических функций
$\{u_n lr((z))\}$ равномерно сходится внутри каждого круга $abs(z)<rho_m$
$(m=1,2,dots)$, т.~е. равномерно сходится внутри круга $abs(z)<R$. Предельная
функция этой последовательности
$ u(z)=lim_(n->infinity) u_n lr((z)) $
является гармонической и неотрицательной в этом круге
(п.~@pt:harmonic-sequence-convergence) и, очевидно, мажорирует в нем функцию
$ln^+ abs(f(z))$, так как для $rho_n>abs(z)$ имеем:
$ ln^+ abs(f(z))<=u_n lr((z))<=u_(n+1) lr((z))<=u(z). $

Образуем гармоническую функцию $v(z)$, сопряженную с $u(z)$. Тогда
$exp lr([-u(z)-i v(z)])=h_1 lr((z))$ — функция, аналитическая в круге
$abs(z)<R$, не имеющая нулей и ограниченная по модулю: $abs(h_1 lr((z)))<=1$.
Далее, для произведения $f(z) h_1 lr((z))$, представляющего
#source(236)
собой функцию $h_2 lr((z))$, также аналитическую в области $abs(z)<R$ и имеющую
в ней те же нули, что и функция $f(z)$, находим оценку:
$
  abs(h_2 lr((z)))=abs(f(z) h_1 lr((z)))
  =abs(f(z)) exp lr([-u(z)])<=exp lr([ln^+ abs(f(z))-u(z)])<=1.
$ <eq:nevanlinna-bounded-numerator>
Итак, функция $h_2 lr((z))$ также ограничена по модулю внутри круга $abs(z)<R$,
и мы получаем, что $f(z) in N$ представляется внутри этого круга в виде частного
двух ограниченных функций:
$ f(z)=(h_2 lr((z)))/(h_1 lr((z))), $
причем делитель $h_1 lr((z))$ не обращается в нуль в круге $abs(z)<R$.

Докажем, что справедливо и обратное предложение, т.~е. что каждая функция,
аналитическая в круге $abs(z)<R$, имеющая вид @eq:nevanlinna-quotient, где
$h_1 lr((z))$ и $h_2 lr((z))$ — аналитические и ограниченные по модулю функции,
принадлежит классу $N$. Для доказательства заметим, что, не ограничивая
общности, можно считать
$ abs(h_1 lr((z)))<=1 quad "и" abs(h_2 lr((z)))<=1, $
так как к этому случаю можно всегда прийти, умножая числитель и знаменатель
дроби @eq:nevanlinna-quotient на одно и то же достаточно малое положительное
число. Представим $h_1 lr((z))$ и $h_2 lr((z))$ по формуле
@eq:blaschke-zero-factorization в виде
$
  h_1 lr((z))=b_1 lr((z)) g_1 lr((z)) quad "и" h_2 lr((z))=b_2 lr((z)) g_2
  lr((z)),
$
где $b_1 lr((z))$ и $b_2 lr((z))$ — соответствующие функции Бляшке. Частичные
произведения $b_(1n)$ и $b_(2n)$ будем брать по всем нулям в общих кругах
$abs(z)<r_n$, $r_n arrow.t R$, сохраняя исходные кратности в нуле. Так как
$ b_2 lr((z))=lim_(n->infinity) b_(2n) lr((z)), $
где $b_(2n) lr((z))$ есть рациональная функция вида
@eq:blaschke-partial-product, нули которой содержатся среди нулей $h_2 lr((z))$
и модуль которой обращается в единицу на окружности $abs(z)=R$, то
$
  g_2 lr((z))=lim_(n->infinity) (h_2 lr((z)))/(b_(2n) lr((z))) quad "и"
  op(overline("lim"), limits: #true)_(z->zeta,abs(zeta)=R)
  abs((h_2 lr((z)))/(b_(2n) lr((z))))<=1.
$
Из последнего неравенства вытекает, что $abs((h_2 lr((z)))/(b_(2n) lr((z))))<=1$
при всех $n$ и, следовательно, $abs(g_2 lr((z)))<=1$ в круге $abs(z)<R$.
Разумеется, то же заключение справедливо и для $g_1 lr((z))$. Так как все нули
функции $b_1 lr((z))$ заключаются среди нулей функции $b_2 lr((z))$ (иначе
$f(z)=(h_2 lr((z)))/(h_1 lr((z)))$ имела бы полюсы в некоторых нулях функции
$b_1 lr((z))$, т.~е. в нулях знаменателя $h_1 lr((z))$), то функция
$(b_2 lr((z)))/(b_1 lr((z)))$ является аналитической
#source(237)
в круге $abs(z)<R$. Ее можно представить в виде предела последовательности:
$
  lr({(b_(2n) lr((z)))/(b_(1n) lr((z))) }),
$ <eq:nevanlinna-blaschke-ratio-limit>
где каждая из рациональных функций $(b_(2n) lr((z)))/(b_(1n) lr((z)))$ является
аналитической в круге $abs(z)<R$ и равна единице по модулю в точках окружности
$abs(z)=R$. Поэтому $abs((b_(2n) lr((z)))/(b_(1n) lr((z))))<=1$ в круге
$abs(z)<R$ и, следовательно, $abs((b_2 lr((z)))/(b_1 lr((z))))<=1$ в этом круге.
Полагая $(b_2 lr((z)))/(b_1 lr((z)))=b(z)$, перепишем формулу
@eq:nevanlinna-quotient в следующем виде:
#eq[$ f(z)=(b(z) g_2 lr((z)))/(g_1 lr((z))), $]
<eq:nevanlinna-blaschke-quotient>
где каждая из функций $b(z)$, $g_2 lr((z))$ и $g_1 lr((z))$ не превосходит по
модулю единицы, причем $g_1 lr((z))$ не имеет нулей внутри круга $abs(z)<R$.

Следовательно,
$
  abs(f(z))<=1/abs(g_1 lr((z))) quad "и"
  ln^+ abs(f(z))<=ln^+ frac(1, abs(g_1 lr((z))))=ln frac(1, abs(g_1 lr((z)))).
$ <eq:nevanlinna-positive-log-majorant>
Поэтому
$
  1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha
  <=1/(2pi) integral_0^(2pi) ln abs(1/(g_1 lr((rho e^(i alpha))))) dif alpha
  =ln abs(1/(g_1 lr((0)))).
$
(Мы воспользовались здесь тем, что $ln frac(1, abs(g_1 lr((z))))$ — функция,
гармоническая в круге $abs(z)<R$.) Из последней оценки вытекает, что $f(z)$
принадлежит классу $N$, чем и заканчивается все доказательство.

Очевидно, функции класса $N$ могут и не быть ограниченными по модулю. Простой
пример для случая единичного круга дает функция $f(z)=exp k/(1-z)$ $(k>0)$; при
$z=x>0$, стремящемся к точке $z=1$, она стремится к бесконечности. Перепишем ее
в виде
$ f(z)=1/(exp k/(z-1))=1/(h_1 lr((z))). $
Здесь
$
  abs(h_1 lr((rho e^(i alpha))))=abs(exp k/(rho e^(i alpha)-1))
  =exp op("Re") lr((k/(rho e^(i alpha)-1))) \
  =exp lr((k (rho cos alpha-1)/(1+rho^2-2rho cos alpha)))<1,
$
#source(238)
так как $(rho cos alpha-1)/(1+rho^2-2rho cos alpha)<0$ при $rho<1$. Итак, мы
обнаружили, что $f(z)$ есть частное двух ограниченных функций (в этом примере
$h_2 lr((z)) equiv 1$); следовательно, $f(z)$ принадлежит классу $N$.

Этот пример показывает, что для некоторых функций класса $N$ максимум их модуля
$M(rho)$ может расти при $rho->R$, как $e^(k/(R-rho))$ $(k>0)$ (в нашем примере
$R=1$ и $M(rho)=max_(abs(z)=rho) abs(exp k/(1-z))=e^(k/(1-rho))$).

Полезно заметить, что для каждой функции класса $N$ можно указать такое
положительное число $k$, что для $M(rho)$ будет выполняться неравенство #eq[$
  M(rho)<=e^(k/(R-rho)).
$] <eq:nevanlinna-exponential-growth>
В самом деле, при доказательстве первой части теоремы этого пункта мы установили
существование неотрицательной гармонической функции $u(z)$, являющейся
мажорантой для $ln^+ abs(f(z))$ и, a fortiori — для $ln abs(f(z))$. Поэтому для
$rho'$, $rho<rho'<R$ будем иметь:
$
  ln abs(f(rho e^(i alpha)))<=u(rho e^(i alpha)) \
  =1/(2pi) integral_0^(2pi) u(rho' e^(i alpha'))
  (rho'^2-rho^2)/(rho'^2+rho^2-2rho' rho cos(alpha'-alpha)) dif alpha' \
  <=(rho'^2-rho^2)/(rho'^2+rho^2-2rho rho')
  1/(2pi) integral_0^(2pi) u(rho' e^(i alpha')) dif alpha'
  =(rho'+rho)/(rho'-rho) u(0).
$
Так как это неравенство верно для любого $rho'<R$, то здесь можно перейти к
пределу при $rho'->R$, откуда
$ ln abs(f(rho e^(i alpha)))<=(R+rho)/(R-rho) u(0)<(2R u(0))/(R-rho); $
следовательно,
$ ln M(rho)=max_(0<=alpha<=2pi) ln abs(f(rho e^(i alpha)))<(2R u(0))/(R-rho) $
и, окончательно,
$ M(rho)<e^(K/(R-rho)), $
где $K=2R u(0)$.

Из этого результата следует, например, что функция $exp 1/((R-z)^(1+epsilon))$
не может принадлежать классу $N$ ни при каком $epsilon>0$, так как для нее
$M(rho)=e^(1/((R-rho)^(1+epsilon)))$.

#source(239)
Полученное нами неравенство вида @eq:nevanlinna-exponential-growth дает только
необходимое условие для принадлежности функции классу $N$. Оно отнюдь не
является достаточным, как показывает пример функции $exp (pi i)/(1-z)$, не
принадлежащей классу $N$ (см.~стр.
#page-ref[@ex:bounded-type-imaginary-exponential]), но удовлетворяющей условию
$ M(rho)<=e^(pi/(1-rho)). $
