#import "main-defs.typ": defined-term, eq, idx, point, source, variant-eq
#import "statements.typ": theorem

== Формула Пуассона—Иенсена <sec:poisson-jensen-formula>

#point() <pt:poisson-jensen-formula>
#source(218)
Мы выведем здесь формулу, представляющую распространение формулы
@eq:poisson-harmonic-integral на случай функции, обладающей логарифмическими
полюсами. Пусть $u(z)=u(r,theta)$ — однозначная функция, гармоническая в круге
$r<R<=infinity$, за исключением, быть может, логарифмических полюсов. Обозначим
логарифмические полюсы, отличные от нуля, через
$zeta_1,zeta_2,dots,zeta_n,dots$, располагая их в порядке неубывающих модулей, и
пусть $mu_j ln abs(z-zeta_j)$ — главная часть, соответствующая $zeta_j$ (см.
п.~@pt:harmonic-isolated-singularities). Введем еще главную часть
$mu_0 ln abs(z)$, соответствующую точке $z=0$, полагая $mu_0=0$ в случае, когда
эта точка, на самом деле, не является логарифмическим полюсом для $u(z)$.

Рассмотрим дробно-линейную функцию
$ l_zeta (z)=rho^2 frac(z-zeta, rho^2-overline(zeta)z), $
где $abs(zeta)<rho<R$. Как известно (т.~I, п.~@pt:mobius-disk-examples
гл.~@ch:differentiability-elementary[второй]) эта функция конформно отображает
круг $abs(z)<=rho$ сам на себя так, что точка $zeta$ переходит в центр круга.

Так как $l_zeta (z)$ — функция, аналитическая в круге $abs(z)<rho^2/abs(zeta)$,
имеет в этом круге единственный простой нуль в точке $z=zeta$ и модуль ее равен
$rho$ во всех точках окружности $abs(z)=rho$, то
$u_zeta (z)=ln [1/rho abs(l_zeta (z))]$ есть функция, гармоническая при
$abs(z)<rho^2/abs(zeta)$, $z!=zeta$, имеющая логарифмический полюс в точке
$z=zeta$ с главной частью $ln abs(z-zeta)$ и обращающаяся в нуль на окружности
$abs(z)=rho$. Если точки $0,zeta_1,dots,zeta_(nu(rho))$ из числа логарифмических
полюсов функции $u(z)$ лежат внутри этой окружности, а остальные — вне ее, то
функция
$
  v(z)=u(z)-sum_(k=0)^(nu(rho)) mu_k u_(zeta_k)(z)
  =u(z)-sum_(k=0)^(nu(rho)) mu_k
  ln abs(frac(rho(z-zeta_k), rho^2-overline(zeta)_k z))
$
является гармонической во всех точках некоторого круга, радиуса большего, чем
$rho$ (можно взять минимум чисел $R$, $abs(zeta_(nu(rho)+1))$ и
$rho^2/abs(zeta_(nu(rho)))$, пропуская ограничения, отвечающие отсутствующим
ненулевым полюсам), причем на окружности $abs(z)=rho$ она совпадает с функцией
$u(z)$. Поэтому для всех $abs(z)=r<rho$ имеем:
$
  v(r,theta)=1/(2pi) integral_0^(2pi) v(rho,alpha)
  frac(rho^2-r^2, r^2+rho^2-2r rho cos(theta-alpha)) dif alpha,
$
#source(219)
или #eq[$
  1/(2pi) integral_0^(2pi) u(rho,alpha)
  frac(rho^2-r^2, r^2+rho^2-2r rho cos(theta-alpha)) dif alpha= \
  =u(r,theta)-sum_0^(nu(rho)) mu_k
  ln abs(frac(rho(z-zeta_k), rho^2-overline(zeta)_k z)).
$] <eq:poisson-jensen-formula>
Это и есть искомая формула. Она называется
#defined-term[#metadata(none)<def:poisson-jensen-formula>_формулой_]
_Пуассона—Иенсена_. В случае, когда логарифмические полюсы отсутствуют, мы
должны положить здесь все числа $mu_j$ $(j=0,1,dots,nu(rho))$, равными нулю;
тогда эта формула перейдет в формулу Пуассона @eq:poisson-harmonic-integral,
обобщением которой она и является.
#idx("Иенсена—Пуассона формула", target: <def:poisson-jensen-formula>)
#idx("Пуассона—Иенсена формула", target: <def:poisson-jensen-formula>)

Применим формулу @eq:poisson-jensen-formula к частному случаю, когда
$u(r,theta)$ имеет вид
$ u(r,theta)=ln abs(f(r e^(i theta))), $
где $f(r e^(i theta))=f(z)$ есть функция, однозначная и аналитическая в круге
$abs(z)<R$, за исключением, быть может, полюсов. Пусть $a_1,a_2,dots$ —
различные между собой нули $f(z)$, расположенные в порядке неубывающих модулей,
и $alpha_1,alpha_2,dots$ — кратности этих нулей; точно так же пусть
$b_1,b_2,dots$ — различные полюсы $f(z)$, также расположенные в порядке
неубывающих модулей, и $beta_1,beta_2,dots$ — их кратности.

Отдельно мы рассмотрим точку $z=0$, приписав ей кратность $lambda$. В случае,
когда эта точка есть нуль $f(z)$, мы положим $lambda$ равным кратности этого
нуля; в случае, когда $z=0$ есть полюс, положим $lambda$ равной взятой с
обратным знаком кратности полюса; наконец, если $z=0$ не есть ни нуль, ни полюс,
положим $lambda=0$. Легко видеть, что $ln abs(f(z))$ есть функция, однозначная и
гармоническая в круге $abs(z)<R$, за исключением логарифмических полюсов:
$0,a_1,a_2,dots,b_1,b_2,dots$, с соответствующими им главными частями:
$
  lambda ln abs(z),quad alpha_1 ln abs(z-a_1),quad
  alpha_2 ln abs(z-a_2),quad dots, \
  -beta_1 ln abs(z-b_1),quad -beta_2 ln abs(z-b_2),quad dots
$
Если $n'(rho)$ обозначает число различных нулей $f(z)$, лежащих в круге
$abs(z)<rho$, а $p'(rho)$ — число различных полюсов, лежащих в том же круге,
причем точка $z=0$ в расчет не принимается, то
#source(220)
по формуле @eq:poisson-jensen-formula получаем: #eq[$
  1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha)))
  frac(rho^2-r^2, rho^2+r^2-2r rho cos(alpha-theta)) dif alpha= \
  =ln abs(frac(f(r e^(i theta)), r^lambda))+lambda ln rho
  -sum_1^(n'(rho)) alpha_k ln frac(rho abs(z-a_k), abs(rho^2-overline(a)_k z)) \
  +sum_1^(p'(rho)) beta_k ln frac(rho abs(z-b_k), abs(rho^2-overline(b)_k z)).
$] <eq:poisson-jensen-meromorphic>
Это — важнейший частный случай формулы @eq:poisson-jensen-formula; именно, эту
формулу обычно и называют формулой Пуассона—Иенсена.

Если условиться в списке нулей и полюсов $f(z)$ (не совпадающих с центром
круга), каждый из них повторять столько раз, какова его кратность, обозначая их
по-прежнему буквами $a$ и $b$ с соответствующими индексами, и через $n(rho)$ и
$p(rho)$ обозначать, соответственно, числа нулей и полюсов $f(z)$ в круге
$abs(z)<rho$, с учетом кратностей этих точек, то формула
@eq:poisson-jensen-meromorphic может быть записана в виде: #variant-eq(
  [@eq:poisson-jensen-meromorphic],
)[$
  1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha)))
  frac(rho^2-r^2, rho^2+r^2-2r rho cos(alpha-theta)) dif alpha= \
  =ln abs(frac(f(r e^(i theta)), r^lambda))+lambda ln rho
  -sum_1^(n(rho)) ln frac(rho abs(z-a_k), abs(rho^2-overline(a)_k z)) \
  +sum_1^(p(rho)) ln frac(rho abs(z-b_k), abs(rho^2-overline(b)_k z)).
$] <eq:poisson-jensen-meromorphic-multiplicities>
Слагаемые, соответствующие кратным нулям или полюсам, в правой части формулы
повторяются столько раз, какова кратность нуля или полюса.

В случае, когда $f(z)$ не имеет полюсов в круге $abs(z)<R$, мы можем считать все
числа $beta_k$ в формуле @eq:poisson-jensen-meromorphic равными нулю, а $lambda$
— неотрицательным. Тогда получим: #eq[$
  1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha)))
  frac(rho^2-r^2, rho^2+r^2-2r rho cos(alpha-theta)) dif alpha= \
  =ln abs(frac(f(r e^(i theta)), r^lambda))+lambda ln rho
  -sum_1^(n'(rho)) alpha_k ln frac(rho abs(z-a_k), abs(rho^2-overline(a)_k z)),
$] <eq:poisson-jensen-analytic>
или в обозначениях, принятых для формулы
@eq:poisson-jensen-meromorphic-multiplicities: #variant-eq(
  [@eq:poisson-jensen-analytic],
)[$
  1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha)))
  frac(rho^2-r^2, rho^2+r^2-2r rho cos(alpha-theta)) dif alpha= \
  =ln abs(frac(f(r e^(i theta)), r^lambda))+lambda ln rho
  -sum_1^(n(rho)) ln frac(rho abs(z-a_k), abs(rho^2-overline(a)_k z)).
$] <eq:poisson-jensen-analytic-multiplicities>

#source(221)
Формула @eq:poisson-jensen-formula (и ее частные случаи) была выведена в
предположении, что ни один из логарифмических полюсов функции $u(z)$ не лежит на
окружности $abs(z)=rho$. Но она остается верной и в том случае, когда это
предположение не выполнено. Пусть $zeta_(nu(rho)+1),dots,zeta_(nu(rho)+n)$ —
логарифмические полюсы, лежащие на окружности $abs(z)=rho$. Тогда гармоническая
функция
$ u(z)-sum_(k=nu(rho)+1)^(nu(rho)+n) mu_k ln abs(z-zeta_k) $
не имеет логарифмических полюсов в некотором замкнутом круговом кольце
$rho_1<=abs(z)<=rho_2$, содержащем эту окружность; кроме того, все ее полюсы и
их главные части внутри окружности $abs(z)=rho$ совпадают с полюсами и главными
частями $u(z)$ внутри той же окружности. Поэтому по формуле
@eq:poisson-jensen-formula: #eq[$
  1/(2pi) integral_0^(2pi)
  [u(rho,alpha)-sum_(nu(rho)+1)^(nu(rho)+n)
    mu_k ln abs(rho e^(i alpha)-zeta_k)]
  frac(rho^2-r^2, rho^2+r^2-2r rho cos(alpha-theta)) dif alpha= \
  =u(r,theta)-sum_(nu(rho)+1)^(nu(rho)+n)
  mu_k ln abs(r e^(i theta)-zeta_k)
  -sum_0^(nu(rho)) mu_k ln abs(frac(rho(z-zeta_k), rho^2-overline(zeta)_k z)).
$] <eq:poisson-jensen-boundary-poles>
Рассмотрим отдельно интеграл вида
$
  I_(zeta_0)=1/(2pi) integral_0^(2pi) ln abs(rho e^(i alpha)-zeta_0)
  frac(rho^2-r^2, rho^2+r^2-2r rho cos(alpha-theta)) dif alpha \
  quad (abs(zeta_0)=rho, r<rho).
$
Такой интеграл, понимаемый как несобственный, сходится. В самом деле, для
$zeta_0=rho e^(i alpha_0)$ имеем:
$
  abs(rho e^(i alpha)-rho e^(i alpha_0))
  =2rho sin frac(abs(alpha-alpha_0), 2)>=2/pi rho abs(alpha-alpha_0),
  quad "если" quad abs(alpha-alpha_0)<=pi;
$
поэтому при $abs(rho e^(i alpha)-rho e^(i alpha_0))<1$ имеем:
$
  abs(ln abs(rho e^(i alpha)-zeta_0))
  <=abs(ln (2/pi rho abs(alpha-alpha_0))),
$
откуда и следует сходимость интеграла.

Положим, $zeta=(rho+delta)e^(i alpha_0)$, где $1>delta>0$; тогда будем иметь:
$
  I_zeta=1/(2pi) integral_0^(2pi) ln abs(rho e^(i alpha)-zeta)
  frac(rho^2-r^2, rho^2+r^2-2r rho cos(alpha-theta)) dif alpha \
  =ln abs(r e^(i theta)-zeta) quad (r<rho),
$
так как функция $ln abs(z-zeta)$ является гармонической при $abs(z)<rho+delta$.
Покажем, что #eq[$
  I_(zeta_0)=lim_(delta->0) I_zeta=lim_(delta->0) ln abs(r e^(i theta)-zeta)
  =ln abs(r e^(i theta)-zeta_0).
$] <eq:poisson-jensen-boundary-log-limit>

#source(222)
С этой целью рассмотрим разность
$
  d=I_zeta-I_(zeta_0)= \
  =1/(2pi) integral_(alpha_0-pi)^(alpha_0+pi)
  ln abs(frac(rho e^(i alpha)-zeta, rho e^(i alpha)-zeta_0))
  frac(rho^2-r^2, rho^2+r^2-2r rho cos(alpha-theta)) dif alpha,
  quad (r<rho)
$
(при замене пределов интеграла мы воспользовались периодичностью подинтегральной
функции).

Заметим неравенство: $abs(rho e^(i alpha)-zeta)>abs(rho e^(i alpha)-zeta_0)$.
Оно очевидно, если $rho e^(i alpha)=zeta_0$; если же $rho e^(i alpha)!=zeta_0$,
то точки $rho e^(i alpha)$, $zeta_0=rho e^(i alpha_0)$ и
$zeta=(rho+delta)e^(i alpha_0)$ являются вершинами треугольника, в котором угол
при вершине $zeta_0$ тупой (предлагаем читателю сделать чертеж), откуда и
вытекает требуемое неравенство. Поэтому
$
  0<ln abs(frac(rho e^(i alpha)-zeta, rho e^(i alpha)-zeta_0))
  =ln abs(1+frac(zeta_0-zeta, rho e^(i alpha)-zeta_0))
  <=ln (1+abs(frac(zeta_0-zeta, rho e^(i alpha)-zeta_0)))= \
  =ln (1+frac(delta, 2rho sin frac(abs(alpha-alpha_0), 2)))
  <=ln (1+frac(pi delta, 2rho abs(alpha-alpha_0))).
$
Далее,
$
  frac(rho^2-r^2, rho^2+r^2-2r rho cos(alpha-theta))<=frac(rho+r, rho-r),
$
следовательно,
$
  0<d<frac(rho+r, rho-r) 1/(2pi) integral_(alpha_0-pi)^(alpha_0+pi)
  ln (1+frac(pi delta, 2rho abs(alpha-alpha_0))) dif alpha \
  =1/pi frac(rho+r, rho-r) integral_0^pi ln (1+frac(pi delta, 2rho alpha))
  dif alpha.
$
Пусть $epsilon>0$; тогда можно подобрать число $sigma$, $0<sigma<pi$, так, чтобы
было:
$
  1/pi frac(rho+r, rho-r) integral_0^sigma
  ln (1+frac(pi delta, 2rho alpha)) dif alpha
  <1/pi frac(rho+r, rho-r) integral_0^sigma
  ln (1+frac(pi, 2rho alpha)) dif alpha<epsilon/2;
$
далее, при фиксированном $sigma$ имеем:
$
  1/pi frac(rho+r, rho-r) integral_sigma^pi
  ln (1+frac(pi delta, 2rho alpha)) dif alpha
  <1/pi frac(rho+r, rho-r) integral_sigma^pi frac(
    pi delta dif alpha, 2rho
    alpha
  )
  <delta/(2rho sigma) frac(rho+r, rho-r)<epsilon/2,
$
если $delta$ достаточно мало: $delta<delta_0(epsilon)$.

Итак,
$ 0<d<epsilon quad "при" quad delta<delta_0(epsilon), $
откуда и следует соотношение @eq:poisson-jensen-boundary-log-limit.

#source(223)
Так как $abs(zeta_k)=rho$ $(k=nu(rho)+1,dots,nu(rho)+n)$, то, в силу
@eq:poisson-jensen-boundary-log-limit:
$
  1/(2pi) integral_0^(2pi) sum_(nu(rho)+1)^(nu(rho)+n)
  mu_k ln abs(rho e^(i alpha)-zeta_k)
  frac(rho^2-r^2, rho^2+r^2-2r rho cos(alpha-theta)) dif alpha= \
  =sum_(nu(rho)+1)^(nu(rho)+n) mu_k ln abs(r e^(i theta)-zeta_k);
$
поэтому равенство @eq:poisson-jensen-boundary-poles принимает вид
$
  1/(2pi) integral_0^(2pi) u(rho,alpha)
  frac(rho^2-r^2, rho^2+r^2-2r rho cos(alpha-theta)) dif alpha \
  =u(r,theta)-sum_0^(nu(rho)) mu_k
  ln abs(frac(rho(z-zeta_k), rho^2-overline(zeta)_k z)).
$
Мы доказали, следовательно, что формула @eq:poisson-jensen-formula справедлива и
тогда, когда на окружности $abs(z)=rho$ лежат логарифмические полюсы функции
$u(r,theta)$. Заметим, что для каждого из них
$
  ln abs(frac(rho(z-zeta_k), rho^2-overline(zeta)_k z))
  =ln abs(frac(rho, overline(zeta)_k) dot frac(z-zeta_k, zeta_k-z))=0 \
  quad (abs(zeta_k)=rho, k=nu(rho)+1,dots,nu(rho)+n).
$
#metadata(none)<def:poisson-jensen-closed-circle-counting>Поэтому в правой части
полученного соотношения суммирование можно распространять также и на
логарифмические полюсы, лежащие на окружности $abs(z)=rho$. Иными словами, в
общей формуле @eq:poisson-jensen-formula функцию $nu(rho)$ можно, с одинаковым
правом, истолковывать как дающую количество логарифмических полюсов в открытом
круге $abs(z)<rho$ или в замкнутом круге $abs(z)<=rho$. Очевидно, аналогичные
заключения справедливы и для всех частных случаев формулы
@eq:poisson-jensen-formula.

Займемся формулой @eq:poisson-jensen-analytic-multiplicities; полагая в ней
$z=0$ (т.~е. $r=0$) и замечая, что
$
  frac(f(z), z^lambda)=frac(f^((lambda))(0), lambda!)
  +frac(f^((lambda+1))(0), (lambda+1)!)z+dots,
$
получим:
$
  1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha))) dif alpha
  =ln abs(frac(f^((lambda))(0), lambda!))+lambda ln rho
  -sum_1^(n(rho)) ln frac(abs(a_k), rho),
$
или #eq[$
  1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha))) dif alpha
  =ln abs(frac(f^((lambda))(0), lambda!))
  +ln [rho^lambda product_1^(n(rho)) frac(rho, abs(a_k))].
$] <eq:jensen-formula>

#source(224)
Очевидно, правая часть формулы возрастает при возрастании $rho$, так как
возрастает каждый множитель произведения $rho/abs(a_k)>1$, а для некоторых
значений $rho=rho_0$, а именно, тех, для которых на окружности $abs(z)=rho_0$
лежат нули функции $f(z)$, увеличивается и количество множителей под знаком
произведения. Поэтому возрастает и левая часть произведения, и мы получаем, что
_среднее значение логарифма модуля аналитической функции есть неубывающая
функция радиуса окружности, по которой берется среднее_.

Из формулы @eq:jensen-formula заключаем, обозначая
$max_(0<=alpha<=2pi) abs(f(rho e^(i alpha)))$ через $M(rho)$, что
$
  ln abs(frac(f^((lambda))(0), lambda!))
  +ln [rho^lambda product_1^(n(rho)) frac(rho, abs(a_k))]<=ln M(rho),
$
откуда #eq[$
  frac(rho^(n(rho)), abs(a_1) dots abs(a_(n(rho))))
  <=frac(M(rho), abs(frac(f^((lambda))(0), lambda!))rho^lambda).
$] <eq:jensen-inequality>
Это неравенство, связывающее нули аналитической функции, лежащие в круге
$abs(z)<=rho$, и максимум модуля функции на окружности $abs(z)=rho$, называется
#defined-term[#metadata(none)<def:jensen-inequality>_неравенством_] _Иенсена_.
#idx("Иенсена неравенство", target: <def:jensen-inequality>)

Неравенство это можно переписать в иной форме. А именно, напишем тождество
$
  frac(rho^(n(rho)), abs(a_1) dots abs(a_(n(rho))))
  =frac(abs(a_2), abs(a_1)) frac(abs(a_3)^2, abs(a_2)^2) dots
  frac(abs(a_(n(rho)))^(n(rho)-1), abs(a_(n(rho)-1))^(n(rho)-1))
  frac(rho^(n(rho)), abs(a_(n(rho)))^(n(rho))).
$
Логарифмируя обе части, получим:
$
  ln [frac(rho^(n(rho)), abs(a_1) dots abs(a_(n(rho))))]= \
  =ln abs(a_2/a_1)+2ln abs(a_3/a_2)+dots
  +(n(rho)-1)ln abs(frac(a_(n(rho)), a_(n(rho)-1)))
  +n(rho)ln abs(frac(rho, a_(n(rho))))= \
  =integral_(abs(a_1))^(abs(a_2)) (dif r)/r
  +integral_(abs(a_2))^(abs(a_3)) (2dif r)/r+dots
  +integral_(abs(a_(n(rho)-1)))^(abs(a_(n(rho)))) frac((n(rho)-1)dif r, r)
  +integral_(abs(a_(n(rho))))^rho frac(n(rho)dif r, r).
$
Замечая, что числовой множитель $k$ в числителе дроби под знаком интеграла в
пределах от $abs(a_k)$ до $abs(a_(k+1))$ совпадает со значением функции $n(r)$,
сохраняющей это значение во всем полуинтервале
#source(225)
$abs(a_k)<=r<abs(a_(k+1))$, получаем равенство:
$
  ln [frac(rho^(n(rho)), abs(a_1) dots abs(a_(n(rho))))]= \
  =integral_(abs(a_1))^(abs(a_2)) frac(n(r)dif r, r)
  +integral_(abs(a_2))^(abs(a_3)) frac(n(r)dif r, r)+dots \
  +integral_(abs(a_(n(rho)-1)))^(abs(a_(n(rho)))) frac(n(r)dif r, r)
  +integral_(abs(a_(n(rho))))^rho frac(n(r)dif r, r)= \
  =integral_(abs(a_1))^rho frac(n(r)dif r, r).
$
Так как $n(r)=0$ при $r<abs(a_1)$, — не забудем, что мы условились не учитывать
нуля в начале координат при подсчете количества нулей в круге $abs(z)<=r$, — то
в последнем интеграле можно положить нижний предел равным $0$. Получаем
окончательно: #eq[$
  sum_1^(n(rho)) ln frac(rho, abs(a_k))
  =ln [frac(rho^(n(rho)), abs(a_1) dots abs(a_(n(rho))))]
  =integral_0^rho frac(n(r)dif r, r),
$] <eq:jensen-integrated-zero-count>
и, следовательно, неравенство Иенсена примет вид #eq[$
  integral_0^rho frac(n(r)dif r, r)
  <=ln frac(M(rho), abs(frac(f^((lambda))(0), lambda!))rho^lambda).
$] <eq:jensen-integrated-inequality>
В такой форме видно, что неравенство Иенсена выражает связь между возрастанием
количества $n(rho)$ нулей функции в круге радиуса $rho$ и возрастанием максимума
модуля функции $M(rho)$, причем рост $n(rho)$ в среднем ограничивается ростом
$M(rho)$.

#point() <pt:jensen-zero-distribution>
Возвращаясь к соотношению @eq:jensen-formula, рассмотрим его в применении к
функциям, аналитическим в круге конечного радиуса: $abs(z)<R<infinity$. Из того,
что среднее значение логарифма модуля аналитической функции $f(z) equiv.not 0$
является неубывающей функцией радиуса той окружности, по которой берется
среднее, следует, что всегда существует конечный или бесконечный предел
$ lim_(rho->R) 1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha))) dif alpha. $
Изучим свойства функций, удовлетворяющих условию #eq[$
  lim_(rho->R) 1/(2pi) integral_0^(2pi) ln abs(f(rho e^(i alpha))) dif alpha
  <infinity.
$] <eq:jensen-bounded-logarithmic-mean>

#source(226)
Условие это выполняется, например, в случае, когда функция $f(z)$ ограничена по
модулю в круге $abs(z)<R$:
$ abs(f(z))<=M<infinity; $
в этом случае предел @eq:jensen-bounded-logarithmic-mean не превосходит $ln M$.
Однако условие @eq:jensen-bounded-logarithmic-mean может удовлетворяться и для
весьма многих неограниченных функций. Фактически
@eq:jensen-bounded-logarithmic-mean является условием, наложенным на одни только
нули функции, а именно, из формулы @eq:jensen-formula вытекает, что указанное
условие эквивалентно условию ограниченности сверху
$ln product_1^(n(rho)) frac(rho, abs(a_k))$ или (в силу того, что
$rho/abs(a_k)>=1$ и, следовательно,
$ln product_1^(n(rho)) frac(rho, abs(a_k))>=0$) — ограниченности самих
произведений $product_1^(n(rho)) frac(rho, abs(a_k))$. Но последнее может иметь
место в двух случаях. Во-первых, когда общее число $n$ нулей функции $f(z)$ в
круге $abs(z)<R$ конечно и, следовательно,
$
  product_1^(n(rho)) frac(rho, abs(a_k))<=product_1^n frac(R, abs(a_k)).
$ <eq:jensen-finite-zero-product-bound>
Во-вторых, когда множество нулей функции $f(z)$ является бесконечным, но
произведение $product_1^infinity frac(R, abs(a_k))$ сходится. В самом деле, из
сходимости этого произведения следует, что
$
  product_1^(n(rho)) frac(rho, abs(a_k))<=product_1^(n(rho)) frac(R, abs(a_k))
  <product_1^infinity frac(R, abs(a_k))=C<infinity
$
для всех $rho<R$. Обратно: если
$ product_1^(n(rho)) frac(rho, abs(a_k))<C $
для всех $rho<R$, то для произвольного натурального $n$ будем иметь, при
$n(rho)>n$ ($n(rho)->infinity$, если $rho->R$):
$
  product_1^n frac(rho, abs(a_k))<=product_1^(n(rho)) frac(rho, abs(a_k))<C,
$
#source(227)
откуда
$
  product_1^n frac(rho, abs(a_k))<C,quad "и при" quad rho->R:
  product_1^n frac(R, abs(a_k))<=C.
$
Так как последнее соотношение справедливо при любом $n$, то из него следует
сходимость бесконечного произведения $product_1^infinity frac(R, abs(a_k))$.

Итак, условие @eq:jensen-bounded-logarithmic-mean означает либо конечность числа
множителей в произведении $product frac(R, abs(a_k))$, распространенном на все
нули функции $f(z)$, лежащие в круге $abs(z)<R$, либо сходимость этого
произведения в случае, когда оно бесконечно.

Рассматривая конечное произведение как частный случай сходящегося произведения
(подобно тому, как конечная сумма есть частный случай сходящегося ряда),
получаем:

_Условие @eq:jensen-bounded-logarithmic-mean выполняется тогда и только тогда,
когда произведение $product frac(R, abs(a_k))$, распространенное на все нули
функции $f(z)$, лежащие в круге $abs(z)<R$, сходится._

Наконец, условие сходимости произведения можно заменить условием сходимости
ряда. Представим $R/abs(a_k)$ в виде $R/abs(a_k)=1+(R-abs(a_k))/abs(a_k)$;
очевидно (см. т.~I, п.~@pt:infinite-products
гл.~@ch:integrals-power-series[третьей]), произведение
$product frac(R, abs(a_k))$ сходится тогда и только тогда, когда сходится ряд
$sum frac(R-abs(a_k), abs(a_k))$. Но если последний не есть конечная сумма, то
$abs(a_k)->R$ при $k->infinity$, и, следовательно $R/2<abs(a_k)$, начиная с
некоторого номера. Тогда имеем:
$
  1/R (R-abs(a_k))<frac(R-abs(a_k), abs(a_k))<2/R (R-abs(a_k)).
$
Отсюда видно, что сходимость ряда $sum frac(R-abs(a_k), abs(a_k))$ эквивалентна
сходимости ряда $sum (R-abs(a_k))$, представляющего, очевидно, сумму расстояний
нулей $a_k$ функции $f(z)$ до окружности $abs(z)=R$. Итак, мы получили следующее
предложение:

_Условие @eq:jensen-bounded-logarithmic-mean выполняется тогда и только тогда,
когда сумма расстояний нулей функции $f(z)$ до окружности $abs(z)=R$ образует
сходящийся ряд, т.~е._ #eq[$
  sum (R-abs(a_k))<infinity
$] <eq:blaschke-zero-condition>
#source(228)
(в частности, когда $f(z)$ имеет лишь конечное число нулей в круге $abs(z)<R$).

Не следует забывать, что все изложенное выведено в предположении, что
$f(z) equiv.not 0$. Поэтому, если известно, что условие
@eq:jensen-bounded-logarithmic-mean выполнено для функции $f(z)$, но эта функция
обращается в нуль в некоторой последовательности точек $\{zeta_k\}$, для которой
ряд $sum (R-abs(zeta_k))$ расходится, то отсюда должно следовать, что
$f(z) equiv 0$. В самом деле, допуская противное, мы пришли бы к заключению, что
сходится ряд @eq:blaschke-zero-condition и потому должен сходиться и ряд
$sum (R-abs(zeta_k))$, составленный из части членов ряда
@eq:blaschke-zero-condition, что, однако, противоречит условию.

Можно ли на основании этого замечания утверждать, что для функций,
удовлетворяющих условию @eq:blaschke-zero-condition, имеет место следующая
теорема единственности:

Две функции $f(z)$ и $phi(z)$, аналитические в круге $abs(z)<R$ и
удовлетворяющие условию @eq:jensen-bounded-logarithmic-mean, совпадают между
собой во всем круге $abs(z)<R$, если их значения совпадают в точках некоторой
последовательности $\{zeta_k\}$, для которой ряд $sum (R-abs(zeta_k))$
расходится?

Такая теорема, действительно, была бы справедлива, если бы и разность
$f(z)-phi(z)$ всегда удовлетворяла условию вида
@eq:jensen-bounded-logarithmic-mean. Простой пример показывает, однако, что
формулированное выше предложение неверно. Поэтому неверна и только что
сформулированная теорема единственности.

Рассмотрим, в самом деле, функции $f(z)=exp frac(pi i, 1-z)$ и
$phi(z)=exp frac(pi i, z-1)$, очевидно, аналитические в единичном круге и не
имеющие в нем нулей. Вследствие отсутствия нулей, для каждой из них должно
выполняться условие вида @eq:jensen-bounded-logarithmic-mean. Однако их разность
$ f(z)-phi(z)=2i sin frac(pi, 1-z), $ <eq:nonclosed-zero-class-difference>
также аналитическая в единичном круге и обращающаяся в нуль в точках $z_k=1-1/k$
$(k=1,2,dots)$, для которых ряд $sum_1^infinity [1-(1-1/k)]$, т.~е.
$sum_1^infinity 1/k$ расходится, не есть тождественный нуль. Отсюда следует, что
для этой разности условие @eq:jensen-bounded-logarithmic-mean не может
выполняться. В пункте @pt:bounded-type-functions мы еще вернемся к затронутому
здесь вопросу и выделим такой весьма широкий класс $N$ функций, удовлетворяющих
условию @eq:jensen-bounded-logarithmic-mean, для которого разность двух функций
класса $N$ принадлежит тому же классу.

Теорема, доказанная выше, утверждает, что для функции, удовлетворяющей условию
@eq:jensen-bounded-logarithmic-mean, ряд @eq:blaschke-zero-condition сходится.
Однако
#source(229)
она оставляет открытым вопрос о том, можно ли рассматривать любую
последовательность $\{zeta_k\}$, удовлетворяющую условию
@eq:blaschke-zero-condition, как совокупность всех, принадлежащих кругу
$abs(z)<R$, нулей, некоторой функции $f(z)$, подчиненной условию
@eq:jensen-bounded-logarithmic-mean. Покажем, что этот вопрос решается
утвердительно; а именно, справедливо следующее предложение:

#theorem[
  Для любого целого неотрицательного числа $lambda$ и для любой
  последовательности точек $\{zeta_k\}$ такой, что
  $abs(zeta_k)<=abs(zeta_(k+1))$ и ряд $sum_1^infinity (R-abs(zeta_k))$
  сходится, существует функция $b(z)$, аналитическая в круге $abs(z)<R$, модуль
  которой не превосходит $1$ в этом круге и совокупность нулей совпадает с
  точками #eq[$
    underbrace(0\,dots\,0, lambda) zeta_1,zeta_2,dots,zeta_n,dots
  $] <eq:blaschke-prescribed-zero-sequence>
] <thm:blaschke-prescribed-zeros>

Отделив конечное число нулевых точек $zeta_k$ и увеличив на это число $lambda$,
можно считать все $zeta_k$ ненулевыми. Для доказательства образуем произведение:
#eq[$
  b_n (z)=(z/R)^lambda product_1^n frac(R abs(zeta_k), zeta_k)
  frac(zeta_k-z, R^2-overline(zeta)_k z).
$] <eq:blaschke-partial-product>
Очевидно, что $b_n (z)$ имеет нули в точках
$underbrace(0\,dots\,0, lambda),zeta_1,dots,zeta_n$ и только в этих точках.
Кроме того, она является непрерывной при $abs(z)<=R$, аналитической в круге
$abs(z)<R$ и модуль ее обращается в единицу при $abs(z)=R$. Следовательно, во
внутренних точках круга удовлетворяется неравенство
$ abs(b_n (z))<1. $
Заметим, что произведение @eq:blaschke-partial-product является частичным
произведением для бесконечного произведения #eq[$
  (z/R)^lambda product_1^infinity frac(R abs(zeta_k), zeta_k)
  frac(zeta_k-z, R^2-overline(zeta)_k z),
$] <eq:blaschke-product>
общий член которого можно представить в виде
$
  1-frac(R zeta_k+z abs(zeta_k), zeta_k (R^2-overline(zeta)_k z))
  (R-abs(zeta_k))=1+lambda_k (R-abs(zeta_k)).
$
Очевидно, для $abs(z)<=r<R$ выполняется неравенство
$
  abs(lambda_k)=abs(
    frac(
      R zeta_k+z abs(zeta_k), zeta_k (R^2-overline(zeta)_k
        z)
    )
  )
  <=frac(R abs(zeta_k)+r abs(zeta_k), abs(zeta_k)(R^2-abs(zeta_k)r))
  <frac(R+r, R^2-R r)=frac(R+r, R(R-r)),
$
и так как по условию ряд $sum (R-abs(zeta_k))$ сходится, то сходится и ряд
$sum abs(lambda_k (R-abs(zeta_k)))$.

#source(230)
Отсюда вытекает, что бесконечное произведение @eq:blaschke-product абсолютно
сходится (т.~I п.~@pt:infinite-products гл.~@ch:integrals-power-series[третьей])
и представляет в круге $abs(z)<R$ аналитическую функцию $b(z)$, нули которой
совпадают с заданными точками:
$ underbrace(0\,dots\,0, lambda),zeta_1,dots,zeta_n,dots $
Остается заметить, что
$ b(z)=lim_(n->infinity) b_n (z) $
и, следовательно,
$ abs(b(z))<=1. $
Итак, требуемая функция построена. Она называется #defined-term[#metadata(
    none,
  )<def:blaschke-function>_функцией_] _Бляшке_ (или _произведением Бляшке_),
соответствующей данной последовательности нулей.
#idx("Бляшке", "произведение", target: <def:blaschke-function>)
#idx("Бляшке", "функция", target: <def:blaschke-function>)
#idx("Функция", "Бляшке", target: <def:blaschke-function>)

Рассматривая произвольную функцию $f(z) equiv.not 0$, удовлетворяющую условию
@eq:jensen-bounded-logarithmic-mean, и составляя для ее нулей соответствующую
функцию Бляшке $b(z)$, найдем, что функция $g(z)=f(z)/b(z)$ является
аналитической в круге $abs(z)<R$ и не имеет в нем нулей.

Итак, для каждой функции $f(z) equiv.not 0$, удовлетворяющей условию
@eq:jensen-bounded-logarithmic-mean, получаем следующее представление: #eq[$
  f(z)=b(z)g(z)=g(z)(z/R)^lambda product_1^infinity
  frac(R abs(zeta_k), zeta_k) frac(zeta_k-z, R^2-overline(zeta)_k z),
$] <eq:blaschke-zero-factorization>
где функция $g(z)$ не имеет нулей внутри круга $abs(z)<R$, а у функции $b(z)$
все нули — общие с $f(z)$ и по модулю она не превосходит единицы в круге
$abs(z)<R$. Формула @eq:blaschke-zero-factorization для функций, удовлетворяющих
условию @eq:jensen-bounded-logarithmic-mean, играет такую же роль, как и
разложение многочленов на линейные множители.
