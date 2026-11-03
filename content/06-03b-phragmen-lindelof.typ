#import "main-defs.typ": eq, idx, point, source
#import "statements.typ": named-statement, numbered-theorem, properties

#point() <pt:phragmen-lindelof>
#source(210)
Теорема @thm:generalized-subharmonic-maximum
п.~@pt:harmonic-mean-value-characterization в том частном случае, когда
$h(z)=abs(f(z))$, где $f(z)$ — функция, аналитическая в области $G$,
$u(z) equiv C$, и на $Gamma$ находится лишь одна исключительная точка
$zeta=zeta_0$, гласит:

_Если для каждой граничной точки $zeta!=zeta_0$ области $G$ выполняется
соотношение_
#eq[$ op(overline("lim"), limits: #true)_(z->zeta) abs(f(z))<=C, $]
<eq:phragmen-boundary-limit>
_а в точке $zeta_0$_
#eq[$ op(overline("lim"), limits: #true)_(z->zeta_0) abs(f(z))<infinity, $]
<eq:phragmen-exceptional-limit>
_то $abs(f(z))<=C$ во всех точках $G$, причем равенство $abs(f lr((z_0)))=C$
$(z_0 in G)$ возможно только тогда, когда $f(z) equiv op("const")$._

Это предложение поддается существенному уточнению, если известен характер
границы области $G$ в окрестности точки $zeta_0$. Пусть в точке $zeta_0$ граница
области $G$ образует угол раствора $alpha pi$ $(0<=alpha<=2)$; тогда от условия
@eq:phragmen-exceptional-limit можно отказаться, предполагая, однако, что
возможный рост $abs(f(z))$ при стремлении $z$ к $zeta_0$ не слишком велик. Мы
приведем здесь соответствующие предложения, считая для определенности, что точка
$zeta_0=infinity$ и что сама область $G$ имеет вид угла раствора $alpha pi$
$(0<=alpha<=2)$ или вид полосы (случай угла с нулевым раствором).

#named-statement("Теорема Фрагмена—Линделёфа")[
  Пусть $G$ есть угол раствора $alpha pi$ $(0<alpha<=2)$ и $f(z)$ — функция,
  аналитическая в области $G$ и удовлетворяющая условиям:

  #properties(
    [
      для каждой конечной точки $zeta$, граничной для области $G$, #eq[$
        op(overline("lim"), limits: #true)_(z->zeta) abs(f(z))<=C (<infinity);
      $] <eq:phragmen-sector-boundary-limit>
    ],
    [
      #eq[$
        rho=op(underline("lim"), limits: #true)_(r->infinity)
        (ln ln M(r))/(ln r)<1/alpha,
      $] <eq:phragmen-growth-order>
      где
      $ M(r)=max lr([e,sup_(abs(z)=r) abs(f(z))]) quad (z in G). $
    ],
  )

  Тогда
  $ abs(f(z))<=C $
  в области $G$, причем знак равенства во внутренней точке этой области возможен
  только в случае, когда $f(z) equiv op("const")$.
] <thm:phragmen-lindelof-order>
#idx("Линделефа—Фрагмена теорема", target: <thm:phragmen-lindelof-order>)
#idx("Фрагмена—Линделёфа теорема", target: <thm:phragmen-lindelof-order>)

#source(211)
Условие @eq:phragmen-growth-order налагает определенное ограничение на возможный
рост $abs(f(z))$ при $z->infinity$; а именно, для каждого $rho_1$,
$rho<rho_1<1/alpha$, должна существовать последовательность $\{R_n\}$ такая, что
$R_n<R_(n+1)$, $lim_(n->infinity) R_n=infinity$ и #eq[$
  abs(f(z))<exp(abs(z)^(rho_1)) quad "при" abs(z)=R_n, quad n=1,2,dots.
$] <eq:phragmen-subsequence-order>
Обратно из @eq:phragmen-subsequence-order следует @eq:phragmen-growth-order.

Для доказательства теоремы допустим, что вершина угла $G$ находится в начале
координат, а биссектриса угла совпадает с положительной частью действительной
оси. Этим мы не ограничим общности доказательства, так как общий случай сводится
к указанному посредством целого линейного преобразования (сдвиг и поворот), не
нарушающего условий теоремы.

Построим вспомогательную функцию
#eq[$ F_epsilon lr((z))=f(z) exp(-epsilon z^(rho_2)), $]
<eq:phragmen-exponential-barrier>
где $rho_1<rho_2<1/alpha$ и $z^(rho_2)$ обозначает ту однозначную и
аналитическую в области $G$ ветвь функции $z^(rho_2)=exp(rho_2 op("Ln") z)$,
которая принимает положительные значения при действительном положительном $z$,
т.~е.
$ z^(rho_2)=exp(rho_2 ln z). $

Рассмотрим сектор $g_(R_n)$, отсекаемый от угла $G$ кругом $abs(z)<R_n$. В
каждой точке $zeta$, принадлежащей его прямолинейным сторонам, будем иметь в
силу @eq:phragmen-exponential-barrier и @eq:phragmen-sector-boundary-limit:
$
  op(overline("lim"), limits: #true)_(z->zeta) abs(F_epsilon lr((z)))
  <=C lim_(z->zeta) abs(exp(-epsilon z^(rho_2)))
  =C lim_(z->zeta) exp(-epsilon r^(rho_2) cos rho_2 theta)<=C,
$
где $z=r e^(i theta)$ (в области $G$ имеем:
$abs(rho_2 theta)<(alpha pi)/(2alpha)=pi/2$, откуда $cos rho_2 theta>0$).

Кроме того, на дуге $abs(z)=R_n$, составляющей часть границы сектора $g_(R_n)$,
имеем, в силу @eq:phragmen-exponential-barrier и @eq:phragmen-subsequence-order:
$
  abs(F_epsilon lr((z)))<=exp(R_n^(rho_1)-epsilon R_n^(rho_2) cos rho_2 theta)
  <=exp lr([R_n^(rho_1)-epsilon R_n^(rho_2) cos lr((rho_2 (alpha pi)/2))]).
$

Так как $cos lr((rho_2 (alpha pi)/2))>0$ и $rho_1<rho_2$, то правая часть
последнего неравенства стремится к нулю, когда $R_n$ стремится к бесконечности.
Выберем $R_n$ столь большим, чтобы правая часть сделалась
#source(212)
меньше $C$ и, кроме того, чтобы произвольно фиксированная точка $z_0 in G$
очутилась внутри $g_(R_n)$. Тогда во всех без исключения граничных точках
сектора $g_(R_n)$ будем иметь:
$ op(overline("lim"), limits: #true)_(z->zeta) abs(F_epsilon lr((z)))<=C, $
откуда, по теореме @thm:generalized-subharmonic-maximum пункта
@pt:harmonic-mean-value-characterization:
$ abs(F_epsilon lr((z_0)))<=C, $
причем равенство возможно только, если $F_epsilon lr((z_0)) equiv op("const")$.
Заменяя функцию $F_epsilon lr((z_0))$ ее выражением и устремляя параметр
$epsilon$ к нулю, найдем:
$
  lim_(epsilon->0) abs(f lr((z_0)) exp(-epsilon z_0^(rho_2)))
  =abs(f lr((z_0)))<=C,
$
что и требовалось доказать.

Остается заметить, что в случае равенства
$ abs(f lr((z_0)))=C, $
мы получаем, что модуль аналитической функции достигает своего максимума
(верхней грани) во внутренней точке области $G$, откуда
$ f(z) equiv op("const"). $

Предыдущая теорема допускает дальнейшее уточнение, а именно, условие
@eq:phragmen-growth-order в ней можно заменить условием: #eq[$
  op(underline("lim"), limits: #true)_(r->infinity) (ln M(r))/(r^(1/alpha))<=0,
$] <eq:phragmen-minimal-type>
которое, в свою очередь, эквивалентно следующему: для любого $epsilon>0$
существует последовательность $\{R_n\}$ $(R_n=R_n lr((epsilon)))$ такая, что
$R_n<R_(n+1)$, $lim_(n->infinity) R_n=infinity$ и #eq[$
  abs(f(z))<exp(epsilon abs(z)^(1/alpha)) quad "при" abs(z)=R_n,
  quad n=1,2,3,dots.
$] <eq:phragmen-minimal-type-subsequence>
Если выполнено условие @eq:phragmen-subsequence-order, то выполнено и условие
@eq:phragmen-minimal-type-subsequence, ибо для $rho_1<1/alpha$ и любого
фиксированного $epsilon>0$ имеем при всех достаточно больших значениях $abs(z)$:
$ exp abs(z)^(rho_1)<exp(epsilon abs(z)^(1/alpha)). $
Обратное, вообще говоря, неверно, как показывает пример функции
$f(z)=exp (z^2)/(1+lr([ln z])^2)$, рассматриваемой в области $abs(arg z)<pi/4$.

#source(213)
Следовательно, условию @eq:phragmen-minimal-type-subsequence удовлетворяет более
широкий класс функций, чем условию @eq:phragmen-subsequence-order.

Пусть условия @eq:phragmen-boundary-limit и @eq:phragmen-minimal-type выполнены;
покажем, что функция $f(z)$ во всех точках биссектрисы угла $G$, т.~е. при всех
$z=x$ действительных и положительных, удовлетворяет неравенству #eq[$
  abs(f(x))<=C.
$] <eq:phragmen-bisector-bound>
Тогда доказанную выше теорему можно будет применить к $f(z)$ в каждом из двух
углов, на которые действительная ось делит угол $G$. Раствор такого угла есть
$(pi alpha)/2$, и, следовательно, для применимости указанной теоремы нужно,
чтобы для всех $rho_1$, меньших чем $2/alpha$ и достаточно близких к $2/alpha$,
выполнялись неравенства вида @eq:phragmen-subsequence-order. В силу неравенств
@eq:phragmen-minimal-type-subsequence это действительно будет иметь место при
всех $rho_1>1/alpha$.

Итак, все сводится к доказательству неравенства @eq:phragmen-bisector-bound в
точках $x>0$.

Фиксируем $x>0$, далее $epsilon>0$ и соответствующую последовательность
$\{R_n\}$, для которой выполняются неравенства
@eq:phragmen-minimal-type-subsequence.

Рассмотрим сектор $g_(R_n)$: $abs(arg z)<(alpha pi)/2$, $abs(z)<R_n$; при всех
достаточно больших $n$ точка $x$ лежит внутри сектора. При этом на дуге
$Lambda_n$ окружности, входящей в границу сектора, выполняется неравенство
$ abs(f(z))<exp(epsilon R_n^(1/alpha)), $
а в каждой точке $zeta$ прямолинейных сторон сектора — неравенство
$ op(overline("lim"), limits: #true)_(z->zeta) abs(f(z))<=C. $

Желая воспользоваться для оценки $abs(f(x))$ неравенством
@eq:two-constants-center-estimate (@thm:two-constants[теорема о двух
  константах]), отобразим конформно сектор $g_(R_n)$ на единичный круг так,
чтобы точка $x$ перешла в центр круга. Выполним сначала отображения:
#properties(
  [
    $ z_1=i lr((z/R_n))^(1/alpha)=f_1 lr((z)); $
    #metadata(none) <eq:phragmen-sector-maps>
  ],
  [
    $ z_2=lr(((1+z_1)/(1-z_1)))^2=f_2 lr((z_1)). $
    #metadata(none) <prop:phragmen-second-map>
  ],
)
Первое из них отображает $g_(R_n)$ на верхний полукруг единичного круга, причем
дуга $Lambda_n$ переходит в полуокружность, а точка $x$ — в точку
$i lr((x/R_n))^(1/alpha)$. Второе отображает полученный полукруг
#source(214)
на верхнюю полуплоскость, причем образом полуокружности оказывается
отрицательная полуось, а точка $i lr((x/R_n))^(1/alpha)$ переходит в точку
$xi_n=lr([(1+i lr((x/R_n))^(1/alpha))/(1-i lr((x/R_n))^(1/alpha))])^2$.
Выполним, наконец, отображение
#properties(after: [@prop:phragmen-second-map], [
  $ z_3=(z_2-xi_n)/(z_2-overline(xi)_n)=f_3 lr((z_2)), $
])
в результате которого получим единичный круг; при этом отрицательная полуось
перейдет в дугу $Sigma_n$ с начальной точкой $1$ и конечной точкой
$xi_n/overline(xi)_n$ (обход единичной окружности совершается в положительном
направлении). Отображение $z_3=f_3 f_2 f_1 lr((z))$ и будет искомым. В
результате функция $f(z)$ преобразуется в функцию
$f^* lr((z_3))=f f_1^(-1) f_2^(-1) f_3^(-1) lr((z_3))$, которая в начале
координат имеет значение, равное $f(x)$, в точках дуги $Sigma_n$, являющейся
образом дуги $Lambda_n$, удовлетворяет неравенству
$abs(f^* lr((z_3)))<exp(epsilon R_n^(1/alpha))$ и, наконец, в точках $zeta$ дуги
$sigma_n$, дополнительной к дуге $Sigma_n$, — неравенству
$op(overline("lim"), limits: #true)_(z_3->zeta) abs(f^* lr((z_3)))<=C$.

Следовательно, по неравенству @eq:two-constants-center-estimate имеем:
$
  abs(f^* lr((0)))=abs(f(x))<=C^(alpha_n/pi) exp(
    beta_n/pi epsilon
    R_n^(1/alpha)
  ),
$
где $2alpha_n$ и $2beta_n$ обозначают углы, под которыми дуги $sigma_n$ и
$Sigma_n$ соответственно видны из центра круга ($0<alpha_n$, $0<beta_n$,
$alpha_n+beta_n=pi$).

Так как
$lim_(n->infinity) xi_n=lim_(n->infinity)
lr([(1+i lr((x/R_n))^(1/alpha))/(1-i lr((x/R_n))^(1/alpha))])^2=1$
и, следовательно, $lim_(n->infinity) arg xi_n=0$, то при всех достаточно больших
значениях $n$, имеем:
$
  arg xi_n=4arg lr([1+i lr((x/R_n))^(1/alpha)])
  =4op("arctg") lr((x/R_n))^(1/alpha)
$
и
$
  arg (xi_n/overline(xi)_n)=2arg xi_n
  =8op("arctg") lr((x/R_n))^(1/alpha)>0.
$

#source(215)
Из того, что точка $1$ является началом, а $xi_n/overline(xi)_n$ — концом дуги
$Sigma_n$, следует, что угол $2beta_n=8op("arctg") lr((x/R_n))^(1/alpha)$, т.~е.
$beta_n=4op("arctg") lr((x/R_n))^(1/alpha)$ и
$alpha_n=pi-4op("arctg") lr((x/R_n))^(1/alpha)$. Поэтому
$
  abs(f(x))<=exp lr(
    [4/pi epsilon R_n^(1/alpha)
      op("arctg") lr((x/R_n))^(1/alpha)]
  )
  C^(1-4/pi op("arctg") lr((x/R_n))^(1/alpha))
$
или, переходя к пределу при $n->infinity$,
$ abs(f(x))<=exp lr((4/pi epsilon x^(1/alpha))) C, $
откуда, наконец, в силу произвольности $epsilon>0$ заключаем, что
$ abs(f(x))<=C. $
Соотношение @eq:phragmen-bisector-bound доказано, а вместе с тем доказано, как
мы заметили выше, что
$ abs(f(z))<=C, quad z in G. $

Итак, справедлива следующая теорема (охватывающая предыдущую теорему
Фрагмена—Линделёфа): #numbered-theorem[
  Пусть $G$ — угол раствора $alpha pi$ $(0<alpha<=2)$ и $f(z)$ — функция,
  аналитическая в этой области и удовлетворяющая условиям:

  #properties(
    [
      для каждой конечной точки $zeta$, граничной для области $G$,
      $ op(overline("lim"), limits: #true)_(z->zeta) abs(f(z))<=C; $
    ],
    [
      $
        op(underline("lim"), limits: #true)_(r->infinity) (ln
        M(r))/(r^(1/alpha))<=0.
      $
      #metadata(none) <prop:phragmen-sharp-growth>
    ],
  )

  Тогда
  $ abs(f(z))<=C $
  в области $G$, причем из того, что $abs(f lr((z_0)))=C$, $z_0 in G$, вытекает,
  что $f(z) equiv op("const")$.
] <thm:phragmen-lindelof-sector>

Полученное предложение в известном смысле не поддается дальнейшему уточнению. А
именно, условие @prop:phragmen-sharp-growth здесь нельзя
#source(216)
заменить таким, где
$ op(underline("lim"), limits: #true)_(r->infinity) (ln M(r))/(r^(1/alpha))>0, $
если мы хотим, чтобы теорема оставалась в силе.

В этом убеждает пример функции
$ f(z)=exp(gamma z^(1/alpha)) quad (gamma>0). $
На сторонах угла $abs(arg z)<(alpha pi)/2$ она удовлетворяет условиям:
$
  abs(f lr((r e^(plus.minus (i alpha pi)/2))))
  =exp lr((gamma r^(1/alpha) cos pi/2))=1
$
и, однако, стремится к бесконечности по каждому лучу
$ arg z=theta, quad abs(theta)<(alpha pi)/2. $
Для нее, очевидно, имеем:
$
  M(r)=exp(gamma r^(1/alpha)) quad "и"
  lim_(r->infinity) (ln M(r))/(r^(1/alpha))=gamma>0.
$

Предложения, аналогичные теореме @thm:phragmen-lindelof-sector, можно получать и
для других областей, например для полосы (угол нулевого раствора).
#numbered-theorem[
  Пусть $D$ есть полоса шириной $h pi$:
  $ -(h pi)/2<y<(h pi)/2, $
  и $f(z)$ — функция, аналитическая в области $D$ и удовлетворяющая условиям:

  #properties(
    [
      для каждой конечной точки $zeta$, лежащей на границе $D$,
      $ op(overline("lim"), limits: #true)_(z->zeta) abs(f(z))<=C (<infinity) $
      и, кроме того,
      $ op(overline("lim"), limits: #true)_(x->-infinity) abs(f(x+i y))<=C; $
    ],
    [
      $
        op(underline("lim"), limits: #true)_(x->+infinity)
        (ln mu(x))/(exp x/h)<=0,
      $
      где $mu(x)=max[1,sup abs(f(x+i y))]$, $-(h pi)/2<y<(h pi)/2$.
    ],
  )

  #source(217)
  Тогда в области $D$ имеет место неравенство
  $ abs(f(z))<=C, $
  причем равенство в точке $z_0 in D$ возможно лишь при условии, что
  $f(z) equiv op("const")$.
] <thm:phragmen-lindelof-strip>

Теорема эта сводится к предыдущей посредством конформного отображения
$ z'=exp z/h, $
преобразующего полосу $D$ в правую полуплоскость $G$ (угол раствора $pi$) так,
что левый конец полосы $(x=-infinity)$ переходит в точку $z'=0$, а правый ее
конец $(x=+infinity)$ — в точку $z'=infinity$; при этом отрезки прямых
$x=op("const")$ преобразуются в полуокружности, с центром в точке $z'=0$.
Положим,
$ f(h ln z')=F(z'); $
в силу условий теоремы эта функция является аналитической в области $G$ и в
каждой конечной точке $zeta'$ границы удовлетворяет неравенству
$ op(overline("lim"), limits: #true)_(z'->zeta') abs(F(z'))<=C. $
Кроме того, для $r'=abs(z')$ и $x=op("Re") z$, связанных соотношением
$r'=exp x/h$, имеем:
$ M(r')=sup_(abs(z')=r') abs(F(z'))=sup_(op("Re") z=x) abs(f(z))<=mu(x), $
<eq:strip-radial-maximum>
откуда
$ (ln M(r'))/r'<=(ln mu(x))/(exp x/h), $
и, следовательно,
$
  op(underline("lim"), limits: #true)_(r'->infinity) (ln M(r'))/r'
  <=op(underline("lim"), limits: #true)_(x->+infinity)
  (ln mu(x))/(exp x/h)<=0.
$
Прилагая к $F(z')$ в области $G$ теорему @thm:phragmen-lindelof-sector (при
$alpha=1$), найдем, что
$ abs(F(z'))<=C, quad z' in G, $
или, наконец,
$ abs(f(z))<=C, quad z in D, $
что и требовалось доказать.
