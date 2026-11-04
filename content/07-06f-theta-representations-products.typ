#import "main-defs.typ": (
  defined-term, eq, idx, page-ref, point, source, variant-eq,
)

#point() <pt:elliptic-theta-representations>
#source(401)
Обратимся к представлению эллиптических функций $℘(z)$, $op("sn") u$,
$op("cn") u$ и $op("dn") u$ через тета-функции. Формулы
@eq:weierstrass-square-root-sigma, @eq:sigma-theta-one и
@eq:associated-sigma-theta дают: #eq[$
  sqrt(℘(z)-e_j)
  =frac(theta.alt'_1 lr((0)), 2 omega_1 theta.alt_(j+1) lr((0)))
  frac(theta.alt_(j+1) lr((v)), theta.alt_1 lr((v)))
  quad (j=1,2,3),
$] <eq:weierstrass-root-theta-quotients>
где $v=z/(2 omega_1)$. В частности, при $z=omega_1$ и $j=3$ получаем:
$
  sqrt(e_1-e_3)
  =frac(theta.alt'_1 lr((0)), 2 omega_1 theta.alt_4 lr((0)))
  frac(theta.alt_4 lr((1/2)), theta.alt_1 lr((1/2)))
  =frac(theta.alt'_1 lr((0)), 2 omega_1 theta.alt_4 lr((0)))
  frac(theta.alt_3 lr((0)), theta.alt_2 lr((0)));
$
аналогично при $z=omega_2$ и $j=3$ будем иметь:
$
  sqrt(e_2-e_3)
  =frac(theta.alt'_1 lr((0)), 2 omega_1 theta.alt_4 lr((0)))
  frac(theta.alt_4 lr((1/2+tau/2)), theta.alt_1 lr((1/2+tau/2)))
  =frac(theta.alt'_1 lr((0)), 2 omega_1 theta.alt_4 lr((0)))
  frac(theta.alt_2 lr((0)), theta.alt_3 lr((0))).
$
Следовательно, #eq[$
  k=sqrt(frac(e_2-e_3, e_1-e_3))
  =lr([frac(theta.alt_2 lr((0)), theta.alt_3 lr((0)))])^2.
$] <eq:jacobi-modulus-theta-constants>
Из формул @eq:jacobi-sigma-quotients, @eq:sigma-theta-one и
@eq:associated-sigma-theta находим следующие выражения для эллиптических функций
Якоби $op("sn") u$, $op("cn") u$ и $op("dn") u$
$(u=sqrt(e_1-e_3)z=2 omega_1 sqrt(e_1-e_3)v=2 K v)$: #eq[$
  op("sn") u=sqrt(e_1-e_3)
  frac(2 omega_1 theta.alt_4 lr((0)), theta.alt'_1 lr((0)))
  frac(theta.alt_1 lr((v)), theta.alt_4 lr((v)))
  =frac(theta.alt_3 lr((0)), theta.alt_2 lr((0)))
  frac(theta.alt_1 lr((v)), theta.alt_4 lr((v))),
  \ op("cn") u=frac(theta.alt_4 lr((0)), theta.alt_2 lr((0)))
  frac(theta.alt_2 lr((v)), theta.alt_4 lr((v))),
  quad op("dn") u=frac(theta.alt_4 lr((0)), theta.alt_3 lr((0)))
  frac(theta.alt_3 lr((v)), theta.alt_4 lr((v))).
$] <eq:jacobi-theta-quotients>

#source(402)
Из формулы @eq:jacobi-modulus-theta-constants следует, что
$frac(theta.alt_3 lr((0)), theta.alt_2 lr((0)))$ является одним из значений
$1/sqrt(k)$. Фиксируем это значение: #eq[$
  1/sqrt(k)=frac(theta.alt_3 lr((0)), theta.alt_2 lr((0))).
$] <eq:jacobi-modulus-square-root-choice>
Далее, полагая
$ k'^2=1-k^2=frac(e_1-e_2, e_1-e_3), $
получим из формулы @eq:weierstrass-root-theta-quotients #eq[$
  k'=sqrt(frac(e_1-e_2, e_1-e_3))
  =lr([frac(theta.alt_4 lr((0)), theta.alt_3 lr((0)))])^2.
$] <eq:jacobi-complementary-modulus>

Это число называется #defined-term[#metadata(
    none,
  )<def:jacobi-complementary-modulus>дополнительным модулем] эллиптических
функций Якоби.
#idx(
  "Дополнительный модуль функции Якоби",
  target: <def:jacobi-complementary-modulus>,
)

Следовательно, $frac(theta.alt_4 lr((0)), theta.alt_3 lr((0)))$ является одним
из значений $sqrt(k')$. Фиксируем это значение: #eq[$
  sqrt(k')=frac(theta.alt_4 lr((0)), theta.alt_3 lr((0))).
$] <eq:jacobi-complementary-square-root-choice>
Замечая, что
$ frac(theta.alt_4 lr((0)), theta.alt_2 lr((0)))=sqrt(k'/k), $
перепишем формулы @eq:jacobi-theta-quotients в виде #eq[$
  op("sn") u=1/sqrt(k)
  frac(theta.alt_1 lr((v)), theta.alt_4 lr((v))),
  \ op("cn") u=sqrt(k'/k)
  frac(theta.alt_2 lr((v)), theta.alt_4 lr((v))),
  quad op("dn") u=sqrt(k')
  frac(theta.alt_3 lr((v)), theta.alt_4 lr((v))).
$] <eq:jacobi-normalized-theta-quotients>

Чтобы пользоваться последними формулами при заданных периодах $2 omega_1$ и
$2 omega_3$ функции $℘(z)$, поступаем следующим образом. Вычисляем
$tau=omega_3/omega_1$ и $q=e^(pi i tau)$, по формулам
@eq:jacobi-even-theta-series находим
$
  theta.alt_2 lr((0))=2 sum_0^infinity q^((m+1/2)^2),
  \ theta.alt_3 lr((0))=1+2 sum_1^infinity q^(m^2)
  \ "и" quad theta.alt_4 lr((0))=1+2 sum_1^infinity lr((-1))^m q^(m^2)
$
и по формулам @eq:jacobi-modulus-square-root-choice и
@eq:jacobi-complementary-square-root-choice вычисляем $1/sqrt(k)$ и $sqrt(k')$.
#metadata(none)<def:jacobi-theta-argument-rescaling>Для перехода от $u$ к
$v=u/(2 K)$ нужно еще знать величину $K=omega_1 sqrt(e_1-e_3)
=frac(
  theta.alt'_1 lr((0)) dot theta.alt_3 lr((0)),
  2 theta.alt_4 lr((0)) theta.alt_2 lr((0))
)$, т.~е. в дополнение к найденным выше еще величину
$
  theta.alt'_1 lr((0))
  =2 sum_0^infinity lr((-1))^m lr((2 m+1))pi q^((m+1/2)^2).
$

#source(403)
Из сказанного вытекает, что для определения функций $op("sn") u$, $op("cn") u$ и
$op("dn") u$ значения периодов $2 omega_1$ и $2 omega_3$ не играют роли.
Существенно лишь значение их отношения $tau$ или величины $q$.

Выкладки со значениями тета-функций и их производных при $v=0$ упрощаются, если
пользоваться соотношением #eq[$
  theta.alt'_1 lr((0))
  =pi theta.alt_2 lr((0)) theta.alt_3 lr((0)) theta.alt_4 lr((0)).
$] <eq:jacobi-theta-derivative-identity>

Для его доказательства перепишем @eq:weierstrass-root-theta-quotients в виде
$
  sqrt(℘(2 omega_1 v)-e_j)=1/(2 omega_1)
  frac(
    1+frac(theta.alt''_(j+1) lr((0)), theta.alt_(j+1) lr((0)))v^2/2+dots,
    v+frac(theta.alt'''_1 lr((0)), theta.alt'_1 lr((0)))v^3/6+dots
  )
  \ =1/(2 omega_1 v)lr(
    {1+
      lr(
        [frac(theta.alt''_(j+1) lr((0)), theta.alt_(j+1) lr((0)))
          -1/3 frac(theta.alt'''_1 lr((0)), theta.alt'_1 lr((0)))]
      )v^2/2+dots}
  )
$
(мы пользуемся четностью функции $theta.alt_(j+1) lr((v))$ $(j=1,2,3)$ и
нечетностью функции $theta.alt_1 lr((v))$). Отсюда
$
  ℘(2 omega_1 v)=1/(4 omega_1^2 v^2)
  +lr(
    [frac(
        theta.alt''_(j+1) lr((0)),
        4 omega_1^2 theta.alt_(j+1) lr((0))
      )
      -1/(3 dot 4 omega_1^2)
      frac(theta.alt'''_1 lr((0)), theta.alt'_1 lr((0)))+e_j]
  )+dots,
$
и так как лорановское разложение для $℘(2 omega_1 v)$ в окрестности начала
координат не содержит свободного члена, то #eq[$
  e_j=1/(4 omega_1^2)
  lr(
    [1/3 frac(theta.alt'''_1 lr((0)), theta.alt'_1 lr((0)))
      -frac(theta.alt''_(j+1) lr((0)), theta.alt_(j+1) lr((0)))]
  )
  quad (j=1,2,3).
$] <eq:weierstrass-half-period-values-theta-derivatives>

Отсюда получаем:
$
  e_1+e_2+e_3=1/(4 omega_1^2)
  lr(
    [frac(theta.alt'''_1 lr((0)), theta.alt'_1 lr((0)))
      -sum_(j=1)^3 frac(
        theta.alt''_(j+1) lr((0)),
        theta.alt_(j+1) lr((0))
      )]
  )=0,
$
т.~е. #eq[$
  frac(theta.alt'''_1 lr((0)), theta.alt'_1 lr((0)))
  =sum_(j=1)^3 frac(theta.alt''_(j+1) lr((0)), theta.alt_(j+1) lr((0))).
$] <eq:jacobi-theta-log-derivative-identity>

Обращаясь к разложениям @eq:jacobi-theta-one-series и
@eq:jacobi-even-theta-series, будем рассматривать $theta.alt_1 lr((v))$,
$theta.alt_2 lr((v))$, $theta.alt_3 lr((v))$ и $theta.alt_4 lr((v))$ как функции
двух переменных: $tau$ (через посредство $q=e^(pi i tau)$) и $v$. Как функции
$v$ они являются целыми. Если же $v$ фиксировано и $tau$ рассматривается как
комплексное переменное, изменяющееся в верхней полуплоскости $(op("Im") tau>0)$,
то упомянутые ряды будут равномерно сходиться при $op("Im") tau>=epsilon>0$,
т.~е. при $abs(q)=exp[-pi op("Im") tau]<=e^(-pi epsilon)<1$ для любого
$epsilon>0$, откуда следует, что они представляют аналитические функции от $tau$
при $op("Im") tau>0$ и что ряды эти можно #source(404) почленно дифференцировать
по $tau$. Из @eq:jacobi-theta-one-series найдем
$
  frac(partial^2 theta.alt_1 lr((v)), partial v^2)
  =-i sum_(-infinity)^(+infinity)(-1)^k lr((2 k-1))^2 pi^2
  q^((k-1/2)^2)e^((2 k-1)pi i v)
$
и
$
  frac(partial theta.alt_1 lr((v)), partial tau)
  =-sum_(-infinity)^(+infinity)(-1)^k lr((k-1/2))^2 pi
  q^((k-1/2)^2)e^((2 k-1)pi i v).
$
Следовательно,
$
  frac(partial^2 theta.alt_1 lr((v)), partial v^2)
  =4 pi i frac(partial theta.alt_1 lr((v)), partial tau).
$

Легко проверить совершенно аналогично, что этому уравнению с частными
производными удовлетворяет каждая из тета-функций. Итак, #eq[$
  frac(partial^2 theta.alt_j lr((v)), partial v^2)
  =4 pi i frac(partial theta.alt_j lr((v)), partial tau)
  quad (j=1,2,3,4).
$] <eq:jacobi-theta-heat-equation>
Отсюда #variant-eq([@eq:jacobi-theta-heat-equation])[$
  frac(partial^3 theta.alt_j lr((v)), partial v^3)
  =4 pi i frac(partial^2 theta.alt_j lr((v)), partial tau partial v)
  =4 pi i frac(partial^2 theta.alt_j lr((v)), partial v partial tau).
$] <eq:jacobi-theta-heat-equation-differentiated>

(Законность перестановки порядка дифференцирования легко проверить
непосредственно.)

Полагая в уравнениях @eq:jacobi-theta-heat-equation и
@eq:jacobi-theta-heat-equation-differentiated $v=0$, получим:
$
  theta.alt''_j lr((0))=4 pi i
  frac(partial theta.alt_j lr((0)), partial tau),
  quad theta.alt'''_j lr((0))=4 pi i
  frac(partial theta.alt'_j lr((0)), partial tau).
$
Поэтому соотношение @eq:jacobi-theta-log-derivative-identity принимает вид
$
  frac(frac(partial theta.alt'_1 lr((0)), partial tau), theta.alt'_1 lr((0)))
  =sum_(j=1)^3
  frac(
    frac(partial theta.alt_(j+1) lr((0)), partial tau),
    theta.alt_(j+1) lr((0))
  ),
$
откуда
$
  theta.alt'_1 lr((0))
  =C theta.alt_2 lr((0)) theta.alt_3 lr((0)) theta.alt_4 lr((0)).
$

Остается определить постоянное $C$. Имеем:
$
  theta.alt'_1 lr((0))=2 pi q^(1/4)(1-3 q^2+dots),
  quad theta.alt_2 lr((0))=2 q^(1/4)(1+q^2+dots),
  \ theta.alt_3 lr((0))=1+2 q+dots,
  quad theta.alt_4 lr((0))=1-2 q+dots,
$
или, подставляя в найденное выше соотношение:
$ pi(1-3 q^2+dots)=C(1+q^2+dots)(1+2 q+dots)(1-2 q+dots). $

#source(405)
Из того, что это тождество связывает суммы степенных рядов относительно $q$,
сходящихся при $abs(q)<1$, вытекает, что свободные члены слева и справа должны
быть равны и, следовательно, $C=pi$. Равенство
@eq:jacobi-theta-derivative-identity полностью доказано: с его помощью
соотношения @eq:weierstrass-root-theta-quotients могут быть заменены следующими:
$
  sqrt(℘(z)-e_1)=pi
  frac(theta.alt_3 lr((0)) theta.alt_4 lr((0)), 2 omega_1)
  frac(theta.alt_2 lr((v)), theta.alt_1 lr((v))),
  \ sqrt(℘(z)-e_2)=pi
  frac(theta.alt_2 lr((0)) theta.alt_4 lr((0)), 2 omega_1)
  frac(theta.alt_3 lr((v)), theta.alt_1 lr((v))),
  \ sqrt(℘(z)-e_3)=pi
  frac(theta.alt_2 lr((0)) theta.alt_3 lr((0)), 2 omega_1)
  frac(theta.alt_4 lr((v)), theta.alt_1 lr((v))).
$

Далее, для $sqrt(e_k-e_j)$ получаем: #eq[$
  sqrt(e_1-e_3)=pi frac([theta.alt_3 lr((0))]^2, 2 omega_1),
  quad sqrt(e_2-e_3)=pi frac([theta.alt_2 lr((0))]^2, 2 omega_1),
  \ sqrt(e_1-e_2)=pi frac([theta.alt_4 lr((0))]^2, 2 omega_1).
$] <eq:weierstrass-root-differences-theta-constants>

Наконец, для $K=omega_1 sqrt(e_1-e_3)$ и $i K'=omega_3 sqrt(e_1-e_3)$ находим:
#eq[$
  K=pi frac([theta.alt_3 lr((0))]^2, 2),
  quad i K'=pi tau frac([theta.alt_3 lr((0))]^2, 2).
$] <eq:jacobi-quarter-period-theta-constants>

#point() <pt:theta-infinite-products>
В заключение мы должны еще вывести формулы, дающие разложения тета-функций в
бесконечные произведения, и применить их к представлению $℘(z)$ и $zeta(z)$ в
виде быстро сходящихся рядов простейших дробей. Разумеется, разложение
тета-функций в бесконечные произведения можно легко получить из известного
разложения в произведение функции $sigma(z)$. Здесь нас будут интересовать,
однако, такие разложения, в которых тета-функции рассматриваются как функции от
$t=s^2=e^(2 pi i v)
=e^(pi i frac(z, omega_1))$.

#metadata(
  none,
)<def:theta-three-exponential-argument>Начнем с $theta.alt_3 lr((v))$. Эта целая
функция с периодом $1$ является однозначной и аналитической функцией от
$t=e^(2 pi i v)$ $(0<abs(t)<infinity)$:
$ theta.alt_3 lr((v))=sum_(-infinity)^infinity b_n t^n. $

Так как в качестве функции от $v$ она имеет простые нули $v=n-1/2+(m-1/2)tau$,
то, рассматриваемая как функция $t$, она имеет простые нули:
$
  t=e^(2 pi i v)=-e^((2 m-1)pi i tau)=-q^(2 m-1)
  quad (m=0,plus.minus 1,plus.minus 2,dots).
$
Рассмотрим сначала нули $-q^(-1)$, $-q^(-3)$, $-q^(-5)$, $dots$

Легко видеть, что функция $psi(t)=product_1^infinity lr((1+q^(2 m-1)t))$
является целой и обладает указанными нулями. В самом деле, абсолютная и
равномерная сходимость этого произведения на любом ограниченном #source(406)
множестве точек плоскости следует из того, что ряд
$sum_1^infinity abs(q)^(2 m-1)$ сходится $(abs(q)<1)$.

Переходя к нулям $-q$, $-q^3$, $-q^5$, $dots$, найдем, что функция
$ chi(t)=product_1^infinity lr((1+q^(2 m-1)t^(-1))), $
представляемая произведением, абсолютно и равномерно сходящимся на любом
замкнутом множестве, не содержащем точки $t=0$, является аналитической всюду,
кроме начала координат, и обладает простыми нулями в указанных только что
точках. Следовательно, функция
$
  psi(t)chi(t)=product_1^infinity lr((1+q^(2 m-1)t))
  product_1^infinity lr((1+q^(2 m-1)t^(-1)))
$
является аналитической при $0<abs(t)<infinity$ и обладает теми же нулями, что и
функция $theta.alt_3 lr((v))$ (в плоскости $t$).

Возвращаясь к переменному $v$ посредством замены $t=e^(2 pi i v)$, получим
функцию
$
  nu(v)=psi(e^(2 pi i v))chi(e^(2 pi i v))
  =product_1^infinity lr((1+q^(2 m-1)e^(2 pi i v)))
  product_1^infinity lr((1+q^(2 m-1)e^(-2 pi i v))),
$
целую (относительно $v$), периодическую с периодом $1$ и обладающую теми же
нулями, что и $theta.alt_3 lr((v))$.

Отсюда следует, что $frac(theta.alt_3 lr((v)), nu(v))$ — целая функция с
периодом $1$.

Замечая, что
$
  nu(v+tau)=product_1^infinity lr((1+q^(2 m+1)e^(2 pi i v)))
  product_1^infinity lr((1+q^(2 m-3)e^(-2 pi i v)))
  \ =frac(1+q^(-1)e^(-2 pi i v), 1+q e^(2 pi i v))nu(v)
  =q^(-1)e^(-2 pi i v)nu(v)=N nu(v),
$
заключаем, что $nu(v)$ при замене $v$ на $v+tau$ приобретает такой же множитель,
как и $theta.alt_3 lr((v))$. Поэтому $frac(theta.alt_3 lr((v)), nu(v))$ есть
эллиптическая функция с периодами $1$ и $tau$ и, следовательно, константа, так
как она #source(407) является целой. Итак, #metadata(
  none,
)<def:theta-three-product-auxiliary>
$
  theta.alt_3 lr((v))=C nu(v)
  =C product_1^infinity lr(
    [(1+q^(2 m-1)e^(2 pi i v))
      (1+q^(2 m-1)e^(-2 pi i v))]
  ),
$
где $C$ — постоянная.

Пользуясь третьей строкой таблицы @eq:jacobi-theta-shifts на стр.
#page-ref[@eq:jacobi-theta-shifts], находим:
$
  theta.alt_4 lr((v))=theta.alt_3 lr((v+1/2))
  =C product_1^infinity lr(
    [(1-q^(2 m-1)e^(2 pi i v))
      (1-q^(2 m-1)e^(-2 pi i v))]
  ),
$
$
  theta.alt_2 lr((v))=1/M theta.alt_3 lr((v+tau/2))
  =C q^(1/4)e^(pi i v)
  product_1^infinity lr(
    [(1+q^(2 m)e^(2 pi i v))
      (1+q^(2 m-2)e^(-2 pi i v))]
  ),
$
$
  theta.alt_1 lr((v))=-i/M theta.alt_3 lr((v+1/2+tau/2))
  \ =-C i q^(1/4)e^(pi i v)
  product_1^infinity lr(
    [(1-q^(2 m)e^(2 pi i v))
      (1-q^(2 m-2)e^(-2 pi i v))]
  ).
$

Перепишем полученные формулы в следующем виде: #eq[$
  theta.alt_1 lr((v))=-C i q^(1/4)(e^(pi i v)-e^(-pi i v))
  product_1^infinity lr(
    [(1-q^(2 m)e^(2 pi i v))
      (1-q^(2 m)e^(-2 pi i v))]
  )
  \ =2 C q^(1/4)sin(pi v)
  product_1^infinity lr((1-2 q^(2 m)cos(2 pi v)+q^(4 m))),
  \ theta.alt_2 lr((v))=C q^(1/4)(e^(pi i v)+e^(-pi i v))
  product_1^infinity lr(
    [(1+q^(2 m)e^(2 pi i v))
      (1+q^(2 m)e^(-2 pi i v))]
  )
  \ =2 C q^(1/4)cos(pi v)
  product_1^infinity lr((1+2 q^(2 m)cos(2 pi v)+q^(4 m))),
  \ theta.alt_3 lr((v))=C
  product_1^infinity lr(
    [(1+q^(2 m-1)e^(2 pi i v))
      (1+q^(2 m-1)e^(-2 pi i v))]
  )
  \ =C product_1^infinity lr((1+2 q^(2 m-1)cos(2 pi v)+q^(4 m-2))),
  \ theta.alt_4 lr((v))=C
  product_1^infinity lr(
    [(1-q^(2 m-1)e^(2 pi i v))
      (1-q^(2 m-1)e^(-2 pi i v))]
  )
  \ =C product_1^infinity lr((1-2 q^(2 m-1)cos(2 pi v)+q^(4 m-2))).
$] <eq:jacobi-theta-infinite-products>

Это и суть нужные формулы. Чтобы определить здесь $C$, воспользуемся
соотношением @eq:jacobi-theta-derivative-identity.

#source(408)
Имеем:
$
  theta.alt'_1 lr((0))=lim_(v->0)frac(theta.alt_1 lr((v)), v)
  =2 C pi q^(1/4)product_1^infinity lr((1-q^(2 m)))^2,
  \ theta.alt_2 lr((0))=2 C q^(1/4)product_1^infinity lr((1+q^(2 m)))^2,
  quad theta.alt_3 lr((0))=C product_1^infinity lr((1+q^(2 m-1)))^2,
  \ theta.alt_4 lr((0))=C product_1^infinity lr((1-q^(2 m-1)))^2.
$

Следовательно,
$
  product_1^infinity lr((1-q^(2 m)))^2
  =C^2 product_1^infinity lr((1+q^(2 m)))^2
  \ times product_1^infinity lr((1+q^(2 m-1)))^2
  product_1^infinity lr((1-q^(2 m-1)))^2.
$

Рассмотрим произведение $product_1^infinity lr((1-q^n))^2$. В силу его
абсолютной сходимости $(abs(q)<1)$ оно может быть представлено в виде
$
  product_1^infinity lr((1-q^n))^2
  =product_1^infinity lr((1-q^(2 m)))^2 product_1^infinity lr((1-q^(2 m-1)))^2
  \ =product_1^infinity lr((1-q^m))^2 product_1^infinity lr((1+q^m))^2
  product_1^infinity lr((1-q^(2 m-1)))^2,
$
откуда, заменяя в первых произведениях правой части $m$ через $n$ и сокращая:
$
  1=product_1^infinity lr((1+q^n))^2 product_1^infinity lr((1-q^(2 m-1)))^2
  \ =product_1^infinity lr((1+q^(2 m)))^2
  product_1^infinity lr((1+q^(2 m-1)))^2
  product_1^infinity lr((1-q^(2 m-1)))^2.
$

Отсюда следует, что
$ product_1^infinity lr((1-q^(2 m)))^2=C^2 $
и
$ C=plus.minus product_1^infinity lr((1-q^(2 m))). $

$C$ есть функция $tau$ (или $q$), аналитическая в верхней полуплоскости. Если
$q=e^(pi i tau)$ — действительное положительное число (что будет при $tau$ чисто
мнимом), то $C$ — действительное число. Из формулы для $theta.alt_3 lr((0))$
следует, что #metadata(none)<def:theta-product-constant-sign>
$ theta.alt_3 lr((0))=C product_1^infinity lr((1+q^(2 m-1)))^2, $
т.~е. в выражении для $C$ нужно взять знак $+$.

#source(409)
Итак, #eq[$
  C=product_1^infinity lr((1-q^(2 m))).
$] <eq:jacobi-theta-product-constant>

Чтобы применить найденные формулы к представлению функций $sigma(z)$, $zeta(z)$
и $℘(z)$, будем исходить из формулы @eq:sigma-theta-one. Получим
$(z=2 omega_1 v)$:
$
  sigma(z)=C_1 exp[2 omega_1 eta_1 v^2]sin(pi v)
  product_1^infinity lr((1-q^(2 m)e^(2 pi i v)))(1-q^(2 m)e^(-2 pi i v)).
$

Чтобы определить $C_1$, разделим обе части на $z$ и перейдем к пределу при
$z->0$. Получим: #metadata(none)<def:sigma-product-normalization>
$
  1=frac(C_1 pi, 2 omega_1)product_1^infinity lr((1-q^(2 m)))^2
  =frac(C_1 C^2 pi, 2 omega_1),
$
откуда
$ C_1=frac(2 omega_1, pi C^2). $

Следовательно, #eq[$
  sigma(z)=frac(2 omega_1, pi C^2)exp(2 omega_1 eta_1 v^2)sin(pi v)
  \ times product_1^infinity lr(
    [(1-q^(2 m)e^(2 pi i v))
      (1-q^(2 m)e^(-2 pi i v))]
  ).
$] <eq:weierstrass-sigma-theta-product>

Беря от обеих частей логарифмическую производную по $z$, найдем:
$
  zeta(z)=frac(sigma'(z), sigma(z))
  =frac(4 omega_1 eta_1 v, 2 omega_1)+pi/(2 omega_1)cot(pi v)
  \ +sum_1^infinity frac(2 pi i, 2 omega_1)
  lr(
    [frac(q^(2 m)e^(-2 pi i v), 1-q^(2 m)e^(-2 pi i v))
      -frac(q^(2 m)e^(2 pi i v), 1-q^(2 m)e^(2 pi i v))]
  ),
$
или #eq[$
  zeta(z)=2 eta_1 v+pi/(2 omega_1)
  lr(
    [cot(pi v)+i sum_1^infinity
      lr(
        (mat(
            delim: #none, align: #left,
            frac(2 q^(2 m)e^(-2 pi i v), 1-q^(2 m)e^(-2 pi i v));
            -frac(2 q^(2 m)e^(2 pi i v), 1-q^(2 m)e^(2 pi i v))
          ))
      )]
  ).
$] <eq:weierstrass-zeta-nome-series>

Дифференцируя это равенство по $z$ и меняя знаки, получим: #eq[$
  ℘(z)=-eta_1/omega_1+(pi/(2 omega_1))^2 csc^2(pi v)
  \ -pi^2/omega_1^2 sum_1^infinity
  lr(
    [frac(q^(2 m)e^(-2 pi i v), (1-q^(2 m)e^(-2 pi i v))^2)
      +frac(q^(2 m)e^(2 pi i v), (1-q^(2 m)e^(2 pi i v))^2)]
  ).
$] <eq:weierstrass-p-nome-series>

#source(410)
Полученные разложения обладают вполне удовлетворительной сходимостью (благодаря
множителям $q^(2 m)$). Поэтому при всех численных выкладках с вейерштрассовыми
функциями их следует предпочесть тем представлениям, которыми мы пользовались
при первоначальном определении этих функций.
