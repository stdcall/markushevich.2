#import "main-defs.typ": (
  defined-term, ed-note, eq, item-number, point, source, variant-eq,
)

#source(427)
#point() <pt:meromorphic-characteristic-properties>
В этом пункте мы изучим общие свойства характеристической функции $T(rho)$.
Установим прежде всего, что $T(rho)$, подобно логарифму максимума модуля
$M(rho)$ аналитической функции, является неубывающей и выпуклой функцией от
$ln rho$ (ср. теорему о трех кругах, п.~@pt:three-circles-two-constants
гл.~@ch:harmonic-hydromechanics). При доказательстве будем исходить из того
факта, что функция $N(rho,infinity)$ обладает требуемыми свойствами (см.
п.~@pt:nevanlinna-first-fundamental-theorem), и постараемся выразить $T(rho)$
через $N(rho,infinity)$. Допустим сначала, что $f(0)!=infinity$; применяя
формулу @eq:meromorphic-jensen-integrated-counting к функции
$f(z)-e^(i theta.alt)$, где $theta.alt$ — фиксированное действительное число и
первоначально $e^(i theta.alt)!=f(0)$, найдем: #eq[$
  1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha))-e^(i theta.alt))
  dif alpha \
  =ln abs(f(0)-e^(i theta.alt))+N(rho,e^(i theta.alt))-N(rho,infinity)
$] <eq:nevanlinna-unit-value-jensen>
или, умножая обе части на $1/(2pi) dif theta.alt$ и интегрируя от $0$ до $2pi$
(возможное единственное исключительное значение $theta.alt$ понимается в обычном
предельном смысле): #eq[$
  1/(2pi) integral_0^(2pi) lr(
    [
      1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha))-e^(i theta.alt))
      dif theta.alt
    ]
  ) dif alpha= \
  =1/(2pi) integral_0^(2pi) ln abs(f(0)-e^(i theta.alt)) dif theta.alt
  +1/(2pi) integral_0^(2pi) N(rho,e^(i theta.alt)) dif theta.alt
  -N(rho,infinity).
$] <eq:nevanlinna-unit-value-double-mean>

Рассмотрим интеграл
$ 1/(2pi) integral_0^(2pi) ln abs(w-e^(i theta.alt)) dif theta.alt, $
где $w$ — фиксированное число. Если $0<abs(w)<1$, то тогда по общей формуле
@eq:meromorphic-jensen-integrated-counting, примененной к аналитической функции
$zeta-w$, имеем:
$
  1/(2pi) integral_0^(2pi) ln abs(w-e^(i theta.alt)) dif theta.alt
  =ln abs(w)-ln abs(w)=0;
$
при $w=0$ интегранд равен нулю непосредственно, а при $abs(w)=1$ то же равенство
получается предельным переходом. Если же $abs(w)>1$, то функция $ln abs(w-zeta)$
является гармонической в круге $abs(zeta)<=1$, откуда
$
  1/(2pi) integral_0^(2pi) ln abs(w-e^(i theta.alt)) dif theta.alt=ln abs(w).
$

#source(428)
Итак, во всех случаях
$
  1/(2pi) integral_0^(2pi) ln abs(w-e^(i theta.alt)) dif theta.alt=ln^+ abs(w).
$ <eq:unit-circle-logarithmic-mean>

Поэтому формула @eq:nevanlinna-unit-value-double-mean принимает следующий вид:
$
  1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha
  =ln^+ abs(f(0)) \
  +1/(2pi) integral_0^(2pi) N(rho,e^(i theta.alt)) dif theta.alt
  -N(rho,infinity),
$ <eq:nevanlinna-averaged-positive-log>
или #eq[$
  T(rho)=m(rho,infinity)+N(rho,infinity) \
  =ln^+ abs(f(0))+1/(2pi) integral_0^(2pi) N(rho,e^(i theta.alt)) dif theta.alt.
$] <eq:nevanlinna-circle-average-characteristic>

В случае, когда $f(0)=infinity$, мы вместо исходной формулы
@eq:nevanlinna-unit-value-jensen имели бы:
$
  1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha))-e^(i theta.alt))
  dif alpha \
  =ln abs(c_lambda)+N(rho,e^(i theta.alt))-N(rho,infinity),
$
где $c_lambda$ — коэффициент при младшем члене лорановского разложения $f(z)$ в
окрестности точки $z=0$. Поэтому формула
@eq:nevanlinna-circle-average-characteristic заменяется в этом случае формулой
#variant-eq([@eq:nevanlinna-circle-average-characteristic])[$
  T(rho)=ln abs(c_lambda)
  +1/(2pi) integral_0^(2pi) N(rho,e^(i theta.alt)) dif theta.alt.
$] <eq:nevanlinna-pole-origin-circle-average>

В том и другом случаях мы видим, что свойства неубывания и выпуклости функции
$T(rho)$, рассматриваемой как функция от $ln rho$, вытекают из соответствующих
свойств функции $N(rho,e^(i theta.alt))$. А именно,
$
  T(rho')-T(rho)=1/(2pi) integral_0^(2pi)
  lr([N(rho',e^(i theta.alt))-N(rho,e^(i theta.alt))]) dif theta.alt>=0
$ <eq:characteristic-monotonicity>
при $rho'>rho$ и, понимая здесь производные по $ln rho$ как правые,
$
  frac(dif T(rho), dif ln rho)
  =1/(2pi) integral_0^(2pi) frac(dif N(rho,e^(i theta.alt)), dif ln rho)
  dif theta.alt \
  =1/(2pi) integral_0^(2pi) n(rho,e^(i theta.alt)) dif theta.alt
$ <eq:characteristic-logarithmic-derivative>
есть неубывающая функция от $ln rho$.

Заметим, что в случае, когда $f(z)$ есть функция, мероморфная во всей конечной
плоскости $(R=infinity)$, причем $f(z) equiv.not "const"$, $T(rho)$ необходимо
стремится к бесконечности при $rho$, стремящемся к бесконечности. В самом деле,
если обозначить $f(0)$ через $A$, то будем
#source(429)
иметь в силу основной теоремы
$ m(rho,A)+N(rho,A)=T(rho)+O(1), $
откуда
$
  N(rho,A)=integral_0^rho frac(n(t,A)-n(0,A), t) dif t+n(0,A)ln rho
  <=T(rho)+O(1);
$
но, с другой стороны,
$ N(rho,A)>=n(0,A)ln rho>=ln rho. $
Поэтому
$ ln rho<=T(rho)+O(1), $
откуда и следует, что
$ lim_(rho->infinity) T(rho)=infinity $
и, более того, что
$
  op(underline("lim"), limits: #true)_(rho->infinity) frac(T(rho), ln rho)>=1.
$ <eq:characteristic-logarithmic-lower-growth>

В случае функций, мероморфных в конечном круге $(R<infinity)$, нет никаких
оснований утверждать, что характеристическая функция $T(rho)$ стремится к
бесконечности, когда $rho$ стремится к $R$. Рассмотрим, в частности, случай
функций, не имеющих полюсов в круге $abs(z)<R$; тогда для них
$
  N(rho,infinity)=0 quad "и" quad
  T(rho)=m(rho,infinity)
  =1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha.
$

Мы видели в п.~@pt:nevanlinna-quotient гл.~@ch:harmonic-hydromechanics, что
условие ограниченности последней функции при $rho$, стремящемся к $R$,
эквивалентно гипотезе о том, что $f(z)$ может быть представлена в круге
$abs(z)<R$ в виде частного двух ограниченных по модулю аналитических функций.
Фактически этот результат был распространен в п.~@pt:meromorphic-bounded-type
той же главы на мероморфные функции. А именно, там было доказано, что
совокупность двух условий:
$
  sum_(k=1)^infinity lr((R-abs(b_k)))<+infinity quad "и" quad
  op(overline("lim"), limits: #true)_(rho->R)
  1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha<+infinity,
$
где ${b_k}$ — последовательность полюсов функции $f(z)$, лежащих в круге
$abs(z)<R$, эквивалентна тому, что $f(z)$ представима в том же
#source(430)
круге в виде частного двух аналитических и ограниченных по модулю функций.

Убедимся, что эти условия выражают ограниченность $T(rho)$. В самом деле, из
сказанного в п.~@pt:jensen-zero-distribution гл.~@ch:harmonic-hydromechanics
вытекает, что сходимость ряда $sum_(k=1)^infinity lr((R-abs(b_k)))$ эквивалентна
сходимости бесконечного произведения $product_(k=1)^infinity frac(R, abs(b_k))$,
что в свою очередь равносильно ограниченности
$
  ln product_(k=1)^(p(rho)) frac(rho, abs(b_k))
  =sum_1^(p(rho)) ln frac(rho, abs(b_k)) quad "при" rho->R.
$
Но
$
  sum_1^(p(rho)) ln frac(rho, abs(b_k))=integral_0^rho frac(p(t), t) dif t
  =integral_0^rho frac(n(t,infinity)-n(0,infinity), t) dif t
$
(см. п.~@pt:meromorphic-jensen-counting); в конечном счете, условия,
определяющие класс мероморфных функций ограниченного вида в круге $abs(z)<R$,
равносильны ограниченности двух величин:
$
  N(rho)=integral_0^rho frac(n(t,infinity)-n(0,infinity), t) dif t
  +n(0,infinity)ln rho quad "и" quad m(rho,infinity),
$
т. е. ограниченности характеристической функции $T(rho)$. #metadata(
  none,
)<def:bounded-characteristic-equivalence>Итак, класс мероморфных функций
ограниченного вида совпадает с классом функций, имеющих ограниченную
характеристику.

#point() <pt:meromorphic-growth-order>
Рассмотрим случай целой трансцендентной функции $f(z)$ и выясним для нее связь
между максимумом модуля $M(rho)$ и характеристической функцией $T(rho)$. Так как
здесь $N(rho,infinity)=0$, то
$
  T(rho)=m(rho,infinity)
  =1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha
  <=ln^+ M(rho).
$
Но $ln M(rho)$ стремится к $infinity$ вместе с $rho$; поэтому
$ ln^+ M(rho)=ln M(rho), $
начиная с некоторого $rho$, и мы имеем:
$ T(rho)<=ln M(rho). $

#source(431)
С другой стороны, по формуле Пуассона—Иенсена
$
  ln abs(f(r e^(i theta)))
  =1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha)))
  frac(rho^2-r^2, rho^2+r^2-2r rho cos(alpha-theta)) dif alpha \
  -lambda ln frac(rho, r)
  -sum_1^(n(rho)) ln abs(frac(rho^2-overline(a)_k z, rho(z-a_k))) \
  <=1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha)))
  frac(rho^2-r^2, rho^2+r^2-2r rho cos(alpha-theta)) dif alpha \
  <=1/(2pi) integral_0^(2pi) ln^+ abs(f(rho e^(i alpha)))
  frac(rho^2-r^2, rho^2+r^2-2r rho cos(alpha-theta)) dif alpha \
  <=frac(rho+r, rho-r)m(rho,infinity)<=frac(rho+r, rho-r)T(rho);
$ <eq:entire-poisson-jensen-growth-bound>
поэтому
$ ln M(r)<=frac(rho+r, rho-r)T(rho). $
Итак, #eq[$
  T(r)<=ln M(r)<=frac(rho+r, rho-r)T(rho),
$] <eq:characteristic-maximum-modulus-comparison>
откуда
$ ln T(r)<=ln ln M(r)<=ln frac(rho+r, rho-r)+ln T(rho). $
Следовательно, полагая $rho=2r$, найдем:
$
  op(overline("lim"), limits: #true)_(r->infinity) frac(ln T(r), ln r)
  <=op(overline("lim"), limits: #true)_(r->infinity) frac(ln ln M(r), ln r) \
  <=op(overline("lim"), limits: #true)_(r->infinity) frac(ln T(2r), ln r)
  =op(overline("lim"), limits: #true)_(r->infinity) frac(ln T(2r), ln(2r)),
$
т. е.
$
  op(overline("lim"), limits: #true)_(r->infinity) frac(ln ln M(r), ln r)
  =op(overline("lim"), limits: #true)_(r->infinity) frac(ln T(r), ln r).
$
Вспоминая определение порядка роста целой функции
(п.~@pt:entire-growth-order-type), мы видим, что в этом определении можно
пользоваться характеристической функцией $T(r)$ вместо максимума модуля $M(r)$,
заменяя $ln M(r)$ через $T(r)$.

Обратимся теперь к функции $f(z)$, мероморфной в конечной плоскости и притом
нецелой. Здесь функция $M(r)=max_(abs(z)=r) abs(f(z))$ не может непосредственно
играть такую роль, какую она играет в теории целых функций. В самом деле, $M(r)$
уже не является неубывающей функцией, так как обращаясь в бесконечность при
каждом $r=r_0$, совпадающем с модулем какого-либо полюса функции $f(z)$, она
имеет конечные значения при всех $r$, достаточно близких к $r_0$ и отличных от
$r_0$. Вместе с тем она перестает совпадать с максимумом модуля в замкнутом
круге: $max_(abs(z)<=r) abs(f(z))$.

#source(432)
Естественной заменой максимума модуля для произвольной мероморфной функции
является характеристическая функция $T(r)$, которая, как мы видели в
п.~@pt:meromorphic-characteristic-properties, есть неубывающая и выпуклая
функция от $ln r$. С ее помощью можно распространить понятие порядка роста на
произвольные мероморфные функции, полагая по определению, что
#defined-term[#metadata(none)<def:meromorphic-growth-order>порядок роста]
функции есть
$op(overline("lim"), limits: #true)_(r->infinity) frac(ln T(r), ln r)$.

В виде иллюстрации определим порядок роста функции $op("tg") z$. Как известно,
эта функция не обращается ни в $i$, ни в $-i$ (т.~I,
п.~@pt:trigonometric-rational-functions гл.~@ch:differentiability-elementary).
Поэтому для нее $N(rho,i)=0$ и, следовательно, для вычисления $T(rho)$ имеем (в
силу основной теоремы п.~@pt:nevanlinna-first-fundamental-theorem):
$
  T(rho)=m(rho,i)+O(1)
  =1/(2pi) integral_0^(2pi) ln^+ frac(1, abs(op("tg") lr((rho e^(i alpha)))-i))
  dif alpha+O(1).
$
Но, полагая $z=x+i y$ и $A=frac(1, abs(op("tg") z-i))=abs(1+exp(-2i z))/2$, при
$y>=0$ получаем $A<=exp(2y)$. При $y>=frac(ln 2, 2)$ имеем также
$ A>=frac(exp(2y)-1, 2)>=frac(exp(2y), 4), $
а при $0<=y<frac(ln 2, 2)$ используем $ln^+ A>=0$. Поэтому во всей верхней
полуплоскости#ed-note[
  При $z=pi/2+i y$, $y->+0$, из тождества для $A$ получаем $A=(exp(2y)-1)/2->0$
  и $ln A->-infinity$. Поэтому обычный логарифм не имеет здесь равномерной
  нижней границы.
]
$ 0<=2y-ln^+ A<=ln 4. $ <eq:tangent-proximity-log-bound>
В нижней полуплоскости $A<=1$ и $ln^+ A=0$. Следовательно, на сегменте
$[pi,2pi]$:
$ ln^+ frac(1, abs(op("tg") lr((rho e^(i alpha)))-i))=0. $
В интервале $0<alpha<pi$ имеем, равномерно также у его концов,
$
  ln^+ frac(1, abs(op("tg") lr((rho e^(i alpha)))-i))=2rho sin alpha+O(1)
$
и, следовательно,
$
  T(rho)=1/(2pi) integral_0^pi 2rho sin alpha dif alpha+O(1)
  =2/pi rho+O(1).
$ <eq:tangent-characteristic-asymptotic>
Отсюда, наконец, вытекает, что порядок роста функции $op("tg") z$ равен
$
  op(overline("lim"), limits: #true)_(rho->infinity)
  frac(ln lr([2/pi rho+O(1)]), ln rho)=1.
$

#source(433)
Итак, $op("tg") z$ есть мероморфная функция первого порядка.

Вычислим еще порядок мероморфной функции $℘(z)$. Так как для нее
$T(rho)=frac(pi rho^2, D)+O(rho)$, где $D$ — площадь основного параллелограмма
периодов (см. пример #item-number[@prop:nevanlinna-weierstrass-example]
п.~@pt:nevanlinna-characteristic-examples), то
$
  op(overline("lim"), limits: #true)_(rho->infinity) frac(ln T(rho), ln rho)=2,
$ <eq:weierstrass-characteristic-order>
т. е. эллиптическая функция $℘(z)$ есть функция второго порядка.

#point() <pt:finite-order-meromorphic-factorization>
В заключение этого параграфа выведем общую формулу для представления мероморфных
функций конечного порядка.

Будем исходить из формулы Пуассона—Иенсена
$
  1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha)))
  frac(rho^2-r^2, rho^2+r^2-2r rho cos(alpha-theta)) dif alpha= \
  =ln abs(frac(f(r e^(i theta)), r^lambda))+lambda ln rho
  -sum_1^(n(rho)) ln frac(rho abs(z-a_k), abs(rho^2-overline(a)_k z)) \
  +sum_1^(p(rho)) ln frac(rho abs(z-b_k), abs(rho^2-overline(b)_k z)).
$

Очевидно, что гармоническая функция, фигурирующая в левой части равенства, есть
действительная часть аналитической функции от $z=r e^(i theta)$:
$
  1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha)))
  frac(rho e^(i alpha)+z, rho e^(i alpha)-z) dif alpha
$
(см. формулу @eq:schwarz-integral-formula гл.~@ch:harmonic-hydromechanics), а
гармоническая функция в правой части равенства представляет действительную часть
следующей аналитической функции:
$
  op("Ln") frac(f(z), z^lambda)+lambda ln rho
  -sum_1^(n(rho)) op("Ln") frac(rho(z-a_k), rho^2-overline(a)_k z) \
  +sum_1^(p(rho)) op("Ln") frac(rho(z-b_k), rho^2-overline(b)_k z);
$
поэтому #eq[$
  1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha)))
  frac(rho e^(i alpha)+z, rho e^(i alpha)-z) dif alpha \
  =C i+op("Ln") frac(f(z), z^lambda)+lambda ln rho
  -sum_1^(n(rho)) op("Ln") frac(rho(z-a_k), rho^2-overline(a)_k z) \
  +sum_1^(p(rho)) op("Ln") frac(rho(z-b_k), rho^2-overline(b)_k z).
$] <eq:poisson-jensen-analytic-log-lift>
#metadata(none)<def:meromorphic-canonical-rank>Обозначим через $q$ наименьшее
целое число, для которого выполняется равенство
$ lim_(rho->infinity) frac(T(rho), rho^(q+1))=0 quad (0<=q<infinity). $

#source(434)
Такое число существует в силу того, что $f(z)$, по предположению, есть функция
конечного порядка $mu$. Очевидно, $q=lr([mu])$, если $mu$ не есть целое число, и
$q=mu$ или $q=mu-1$ в случае, когда $mu$ есть целое число. Дифференцируя формулу
@eq:poisson-jensen-analytic-log-lift почленно $q+1$ раз, получим: #eq[$
  frac(dif^(q+1) op("Ln") f(z), dif z^(q+1))
  =lambda frac((-1)^q q!, z^(q+1))
  +sum_1^(n(rho)) frac((-1)^q q!, (z-a_k)^(q+1)) \
  +sum_1^(n(rho)) frac(q! overline(a)_k^(q+1), (rho^2-overline(a)_k z)^(q+1))
  -sum_1^(p(rho)) frac((-1)^q q!, (z-b_k)^(q+1)) \
  -sum_1^(p(rho)) frac(q! overline(b)_k^(q+1), (rho^2-overline(b)_k z)^(q+1)) \
  +frac((q+1)!, 2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha)))
  frac(2rho e^(i alpha), (rho e^(i alpha)-z)^(q+2)) dif alpha.
$] <eq:meromorphic-log-high-derivative>

Рассмотрим функции:
$
  S_rho lr((z))=q! sum_1^(n(rho))
  frac(overline(a)_k^(q+1), (rho^2-overline(a)_k z)^(q+1)) \
  -q! sum_1^(p(rho)) frac(overline(b)_k^(q+1), (rho^2-overline(b)_k z)^(q+1))
$ <eq:meromorphic-reflected-log-sum>
и
$
  I_rho lr((z))=frac((q+1)!, 2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha)))
  frac(2rho e^(i alpha), (rho e^(i alpha)-z)^(q+2)) dif alpha
$ <eq:meromorphic-boundary-log-integral>
и покажем, что они стремятся к нулю, когда $rho$ стремится к бесконечности и
притом равномерно относительно $z$, $abs(z)<=r<infinity$. В самом деле, если
$abs(z)<=r<rho$, то
$
  abs(frac(overline(a)_k, rho^2-overline(a)_k z))
  <=frac(abs(a_k), rho^2-abs(a_k)r)<=frac(1, rho-r),
$ <eq:meromorphic-reflected-term-bound>
так как $abs(a_k)<=rho$. Следовательно,
$
  abs(sum_1^(n(rho)) frac(overline(a)_k^(q+1), (rho^2-overline(a)_k z)^(q+1)))
  <=frac(n(rho,0), (rho-r)^(q+1)) \
  =frac(n(rho,0), rho^(q+1)) dot lr((1-r/rho))^(-q-1);
$
но
$
  n(rho,0)=n(rho,0) integral_rho^(e rho) frac(dif t, t)
  <=integral_rho^(e rho) frac(n(t,0), t) dif t \
  <=N(e rho,0)<T(e rho)+O(1);
$
поэтому
$
  frac(n(rho,0), rho^(q+1))
  <frac(e^(q+1) T(e rho), (e rho)^(q+1))+frac(O(1), rho^(q+1))->0
  quad "при" rho->infinity.
$

#source(435)
Итак,
$
  lim_(rho->infinity) sum_1^(n(rho))
  frac(overline(a)_k^(q+1), (rho^2-overline(a)_k z)^(q+1))=0;
$
аналогично доказывается, что
$
  lim_(rho->infinity) sum_1^(p(rho))
  frac(overline(b)_k^(q+1), (rho^2-overline(b)_k z)^(q+1))=0.
$
Следовательно,
$ lim_(rho->infinity) S_rho lr((z))=0. $
Оценим теперь модуль интеграла $I_rho lr((z))$:
$
  abs(I_rho lr((z)))
  <=frac((q+1)! rho, pi(rho-r)^(q+2))
  integral_0^(2pi) abs(ln abs(f(rho e^(i alpha)))) dif alpha= \
  =frac((q+1)! rho, pi(rho-r)^(q+2)) lr(
    [
      integral_0^(2pi) ln^+ abs(f(rho e^(i alpha))) dif alpha \
      +integral_0^(2pi) ln^+ frac(1, abs(f(rho e^(i alpha)))) dif alpha
    ]
  ) \
  =frac(2(q+1)!, (1-r/rho)^(q+2))
  frac(m(rho,infinity)+m(rho,0), rho^(q+1)) \
  <=frac(2(q+1)!, (1-r/rho)^(q+2)) frac(2T(rho)+O(1), rho^(q+1))->0
  quad "при" rho->infinity.
$ <eq:meromorphic-boundary-integral-vanishing>

Поэтому из формулы @eq:meromorphic-log-high-derivative вытекает следующее
соотношение: #eq[$
  frac(dif^(q+1) ln f(z), dif z^(q+1))
  =(-1)^(q+1) q! lim_(rho->infinity) lr(
    [
      sum_1^(p(rho)) frac(1, (z-b_k)^(q+1))-frac(lambda, z^(q+1)) \
      -sum_1^(n(rho)) frac(1, (z-a_k)^(q+1))
    ]
  ),
$] <eq:meromorphic-log-principal-parts-limit>
причем сходимость равномерна в каждом круге $abs(z)<=r<infinity$.

Отсюда, интегрируя под знаком предела $q+1$ раз, получим: #eq[$
  ln f(z)=lambda ln z+sum_0^q c_j z^j \
  +lim_(rho->infinity) lr(
    {
      sum_1^(n(rho)) lr(
        [
          ln lr((1-z/a_k))+z/a_k+dots+1/q lr((z/a_k))^q
        ]
      ) \
      -sum_1^(p(rho)) lr(
        [
          ln lr((1-z/b_k))+z/b_k+dots+1/q lr((z/b_k))^q
        ]
      )
    }
  )+2m pi i,
$] <eq:meromorphic-canonical-log-factorization>
#source(436)
где #metadata(none)<def:meromorphic-canonical-log-coefficients>коэффициенты
$j! c_j$ $(j=0,dots,q)$ представляют значения
$frac(dif^j ln lr([f(z)z^(-lambda)]), dif z^j)$ в точке $z=0$ и $m=m_z$ — целое
число. Мы пришли к следующей теореме: _#metadata(none)
<thm:meromorphic-finite-order-factorization>каждая функция, мероморфная в
конечной плоскости и удовлетворяющая условию
$ lim_(rho->infinity) frac(T(rho), rho^(q+1))=0 quad (q" — целое число"), $
выражается по формуле_ @eq:meromorphic-canonical-log-factorization _или по
следующей формуле:_ #eq[$
  f(z)=z^lambda exp lr((sum_0^q c_j z^j)) \
  times lim_(rho->infinity) frac(
    product_1^(n(rho)) lr((1-z/a_k))
    exp lr([z/a_k+dots+1/q lr((z/a_k))^q]),
    product_1^(p(rho)) lr((1-z/b_k))
    exp lr([z/b_k+dots+1/q lr((z/b_k))^q])
  ).
$] <eq:meromorphic-canonical-balanced-product>

Если ряды $sum_1^infinity frac(1, abs(a_k)^(q+1))$ и
$sum_1^infinity frac(1, abs(b_k)^(q+1))$ сходятся, то тогда бесконечные
произведения
$
  product_1^infinity lr((1-z/a_k))
  exp lr([z/a_k+dots+1/q lr((z/a_k))^q])
$
и
$
  product_1^infinity lr((1-z/b_k))
  exp lr([z/b_k+dots+1/q lr((z/b_k))^q])
$
сходятся абсолютно и равномерно в каждом круге конечного радиуса. В этом случае
формулу @eq:meromorphic-canonical-balanced-product можно заменить следующей:
#eq[$
  f(z)=z^lambda exp lr((sum_0^q c_j z^j)) \
  times frac(
    product_1^infinity lr((1-z/a_k))
    exp lr([z/a_k+dots+1/q lr((z/a_k))^q]),
    product_1^infinity lr((1-z/b_k))
    exp lr([z/b_k+dots+1/q lr((z/b_k))^q])
  ).
$] <eq:meromorphic-canonical-quotient>

Так, например, для $op("tg") z$ характеристическая функция имеет вид
#source(437)
$T(rho)=frac(2rho, pi)+O(1)$ и, следовательно, $q=1$. Так как нули $op("tg") z$
суть точки $j pi$ $(j=0,plus.minus 1,plus.minus 2,dots)$, а полюсы —
$(2j+1)pi/2$ $(j=0,plus.minus 1,plus.minus 2,dots)$, то ряды
$sum_1^infinity frac(1, abs(a_k)^2)$ и $sum_1^infinity frac(1, abs(b_k)^2)$
сходятся, и формула @eq:meromorphic-canonical-quotient принимает вид:
$
  op("tg") z=z e^(c_0+c_1 z) frac(
    product'_(-infinity)^infinity lr((1-z/(j pi))) e^(z/(j pi)),
    product_(-infinity)^(+infinity) lr((1-z/((2j+1)pi/2))) e^(z/((2j+1)pi/2))
  ) \
  =z e^(c_0+c_1 z) frac(
    product_1^infinity lr((1-z^2/(j^2 pi^2))),
    product_0^infinity lr([1-frac(4z^2, (2j+1)^2 pi^2)])
  ).
$ <eq:tangent-balanced-product>
Так как $op("tg") z:z$ есть функция четная, то коэффициент $c_1$ должен
равняться нулю. Из соотношения $lim_(z->0) frac(op("tg") z, z)=1$ выводим далее,
что $c_0=0$ (или $2m pi i$, где $m$ — целое); следовательно,
$
  op("tg") z=z dot frac(
    product_1^infinity lr((1-z^2/(j^2 pi^2))),
    product_0^infinity lr([1-frac(4z^2, (2j+1)^2 pi^2)])
  ).
$ <eq:tangent-canonical-product>

Конечно, эту формулу легко получить, исходя из известного разложения $sin z$ в
бесконечное произведение.

Если $f(z)$ есть целая функция порядка $mu$, то тогда по предыдущему пункту
будем иметь для этой функции
$
  op(overline("lim"), limits: #true)_(rho->infinity) frac(ln T(rho), ln rho)=mu.
$
Отсюда следует, что к функции $f(z)$ можно применить соотношение
@eq:meromorphic-canonical-balanced-product, полагая в нем $q=lr([mu])$ или
$q=lr([mu])-1$ (так, чтобы выполнялось соотношение
$lim_(rho->infinity) frac(T(rho), rho^(q+1))=0$) и заменяя произведение,
#source(438)
стоящее в знаменателе, единицей. Тогда получим:
$
  f(z)=z^lambda exp lr((sum_0^q c_j z^j))
  product_1^infinity lr((1-z/a_k))
  exp lr([z/a_k+dots+1/q lr((z/a_k))^q]).
$ <eq:entire-canonical-product-recovered>
Мы нашли разложение целой функции конечного порядка в бесконечное произведение —
результат, полученный в §~@sec:weierstrass-products-zeros этой главы иным путем.

В заключение применим формулу @eq:meromorphic-canonical-quotient для
доказательства следующей теоремы:

_#metadata(none)<thm:rational-characteristic-criterion>Для того чтобы функция
$f(z)$, мероморфная в конечной плоскости, была рациональной, необходимо и
достаточно, чтобы выполнялось соотношение_ #eq[$
  op(underline("lim"), limits: #true)_(rho->infinity) frac(T(rho), ln rho)
  =r<infinity.
$] <eq:rational-characteristic-log-growth-criterion>

Необходимость этого соотношения вытекает из того, что для рациональной функции
$T(rho)=O(ln rho)$ (см. пример
#item-number[@prop:nevanlinna-rational-example]
п.~@pt:nevanlinna-characteristic-examples). Для доказательства достаточности
заметим, что в силу условия @eq:rational-characteristic-log-growth-criterion для
любого значения $A$, конечного или бесконечного, имеем:
$
  op(underline("lim"), limits: #true)_(rho->infinity) frac(N(rho,A), ln rho)
  <=op(underline("lim"), limits: #true)_(rho->infinity) frac(T(rho), ln rho)
  =r<infinity.
$
Но для любого $rho_0>1$ имеем также
$
  N(rho,A)=integral_0^rho frac(n(t,A)-n(0,A), t) dif t+n(0,A)ln rho \
  >=integral_1^rho frac(n(t,A)-n(0,A), t) dif t+n(0,A)ln rho \
  >=integral_(rho_0)^rho frac(n(t,A), t) dif t
  >=n(rho_0,A)ln rho lr((1-frac(ln rho_0, ln rho))).
$ <eq:meromorphic-counting-log-lower-bound>
Следовательно,
$
  n(rho_0,A)<=op(underline("lim"), limits: #true)_(rho->infinity)
  frac(N(rho,A), ln rho)<=r,
$
т. е. количество $A$-точек функции $f(z)$ в любом круге не превосходит $r$.
Поэтому, в частности, не превосходят $r$ и количество нулей $n_0$ и количество
полюсов $p_0$ во всей конечной плоскости. Пользуясь этим, а также и тем, что в
формуле @eq:meromorphic-canonical-balanced-product мы можем
#source(439)
положить в данном случае $q=0$, находим из нее:
$
  f(z)=z^lambda exp c_0 dot frac(
    product_1^(n_0) lr((1-z/a_k)),
    product_1^(p_0) lr((1-z/b_k))
  ),
$ <eq:rational-finite-zero-pole-quotient>
т. е. $f(z)$ — рациональная функция степени не выше $r$.

Доказанную теорему можно, очевидно, формулировать следующим образом:

_#metadata(none)<thm:meromorphic-transcendental-growth>Для каждой
трансцендентной, мероморфной в конечной плоскости функции $f(z)$ выполняется
соотношение_
$ lim_(rho->infinity) frac(T(rho), ln rho)=infinity. $
<eq:transcendental-characteristic-superlogarithmic>
