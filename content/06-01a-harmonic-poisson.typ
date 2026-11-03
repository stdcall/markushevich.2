#import "main-defs.typ": (
  defined-term, eq, idx, item-number, point, source, variant-eq,
)
#import "statements.typ": named-statement, properties, theorem

#heading(level: 1)[
  Гармонические и субгармонические функции. Гидромеханический смысл
  аналитических функций. Функции ограниченного вида
] <ch:harmonic-hydromechanics>

#heading(level: 2)[
  Гармонические функции. Задача Дирихле и функция Грина для односвязной области
] <sec:harmonic-dirichlet-green>

#point() <pt:harmonic-conjugates>
#source(147)
Пусть $f(z)=phi(x, y)+i psi(x, y)$ — функция, аналитическая в некоторой области.
Так как она дифференцируема в этой области, то $phi(x, y)$ и $psi(x, y)$ — также
дифференцируемые в той же области функции двух действительных переменных,
удовлетворяющие дифференциальным уравнениям Даламбера—Эйлера
$
  (partial phi)/(partial x)=(partial psi)/(partial y), quad
  (partial phi)/(partial y)=-(partial psi)/(partial x).
$
Производная $(dif f)/(dif z)$ аналитической функции является аналитической
функцией, которую можно представить в виде
$
  (dif f)/(dif z)=(partial phi)/(partial x)-i (partial phi)/(partial y)
  =(partial psi)/(partial y)+i (partial psi)/(partial x).
$
Следовательно, $(partial phi)/(partial x)$, $(partial phi)/(partial y)$ и
$(partial psi)/(partial y)$, $(partial psi)/(partial x)$ — также
дифференцируемые в области функции двух действительных переменных,
удовлетворяющие уравнениям Даламбера—Эйлера. Записывая для пары функций
$(partial phi)/(partial x)$, $-(partial phi)/(partial y)$ первое уравнение
Даламбера—Эйлера, а для другой пары $(partial psi)/(partial y)$,
$(partial psi)/(partial x)$ — второе, найдем:
$
  (partial lr(((partial phi)/(partial x))))/(partial x)
  =(partial lr((-(partial phi)/(partial y))))/(partial y)
  quad "и" quad
  (partial lr(((partial psi)/(partial y))))/(partial y)
  =-(partial lr(((partial psi)/(partial x))))/(partial x),
$
откуда
$
  (partial^2 phi)/(partial x^2)+(partial^2 phi)/(partial y^2)=0, quad
  (partial^2 psi)/(partial x^2)+(partial^2 psi)/(partial y^2)=0.
$
Заметим, что все производные второго порядка от функций $phi(x, y)$ и
$psi(x, y)$ непрерывны в области. Это следует из того, что вторая производная
$(dif^2 f(z))/(dif z^2)$ аналитической функции $f(z)$ сама является
#source(148)
аналитической функцией и может быть представлена в одном из следующих видов:
$
  (dif^2 f(z))/(dif z^2)
  =(partial^2 phi)/(partial x^2)+i (partial^2 psi)/(partial x^2)
  =-(partial^2 phi)/(partial y^2)-i (partial^2 psi)/(partial y^2)
  =(partial^2 psi)/(partial x partial y)
  -i (partial^2 phi)/(partial x partial y).
$

Дифференциальное уравнение с частными производными второго порядка
$ (partial^2 u)/(partial x^2)+(partial^2 u)/(partial y^2)=0 $
называется #defined-term[#metadata(none)<def:laplace-equation>_уравнением_]
_Лапласа_, а функции, обладающие непрерывными частными производными первого и
второго порядков в некоторой области и являющиеся его решениями, называются
#defined-term[#metadata(none)<def:harmonic-function>_гармоническими_] в этой
области функциями.
#idx("Лапласа уравнение", target: <def:laplace-equation>)
#idx("Гармонические функции", target: <def:harmonic-function>)
#idx("Функция", "гармоническая", target: <def:harmonic-function>)

Две гармонические в области функции, связанные уравнениями Даламбера—Эйлера,
называются
#defined-term[#metadata(none)<def:conjugate-harmonic-functions>_сопряженными_]
_гармоническими_ функциями. Пользуясь этими терминами, мы можем утверждать, что
_действительная и мнимая части функции, аналитической в некоторой области,
являются сопряженными гармоническими функциями в этой области_.
#idx(
  "Гармонические функции",
  "сопряженные",
  target: <def:conjugate-harmonic-functions>,
)
#idx(
  "Сопряженные гармонические функции",
  target: <def:conjugate-harmonic-functions>,
)
#idx(
  "Функция",
  "гармоническая",
  "сопряженная",
  target: <def:conjugate-harmonic-functions>,
)

Предположим, что $phi(x, y)$ и $psi(x, y)$ — две какие-либо сопряженные
гармонические в области $G$ функции. Из того, что они удовлетворяют уравнениям
Даламбера—Эйлера, а также из дифференцируемости функций $phi(x, y)$ и
$psi(x, y)$ в области, следует дифференцируемость функции комплексного
переменного $f(z)=phi(x, y)+i psi(x, y)$ в этой области, а следовательно, и ее
аналитичность. Сопоставляя два найденных результата, приходим к теореме:

_Для того чтобы функция $f(z)$ была аналитической в области, необходимо и
достаточно, чтобы ее действительная и мнимая части были сопряженными
гармоническими функциями в этой области._ <thm:analytic-harmonic-conjugates>

Поясним примерами связь между аналитическими и гармоническими функциями.
#properties(
  [
    Функция $f(z)=e^z=e^x lr((cos y+i sin y))$ является аналитической во всей
    плоскости. Поэтому ее действительная и мнимая части $phi(x, y)=e^x cos y$ и
    $psi(x, y)=e^x sin y$ являются гармоническими во всей плоскости. Читатель
    легко проверит вычислением, что эти функции удовлетворяют уравнению Лапласа.
    <prop:harmonic-exponential-example>
  ],
  [
    Функция $op("Ln") z=ln abs(z)+i op("Arg") z$ является многозначной
    аналитической функцией в области, границей которой служит начало координат.
    Следовательно, $ln abs(z)$ и $op("Arg") z$ — гармонические в этой области
    функции (первая однозначная, вторая многозначная). Первую из них можно
    переписать в виде $ln sqrt(x^2+y^2)$; для второй в области, границей которой
    служит полупрямая $y=0$, $x<=0$,
    #source(149)
    имеем бесконечное множество однозначных гармонических ветвей: $arg z+2 k pi$
    $(k=0,plus.minus 1,plus.minus 2,...)$.

    Более общий пример получим, рассматривая аналитическую функцию
    $op("Ln") (z-z_1)/(z-z_2)$, где $z_1$ и $z_2$ — две различные точки
    комплексной плоскости. Так как
    $
      op("Ln") (z-z_1)/(z-z_2)
      =ln abs((z-z_1)/(z-z_2))+i op("Arg") (z-z_1)/(z-z_2),
    $
    то мы получаем две гармонические функции: однозначную
    $ln abs((z-z_1)/(z-z_2))$ и многозначную $op("Arg") (z-z_1)/(z-z_2)$. Каждая
    из них является гармонической в области, получающейся путем исключения из
    плоскости двух точек $z_1$ и $z_2$. Они имеют простой геометрический смысл:
    первая представляет логарифм отношения расстояний точки $z$ до двух
    фиксированных точек $z_1$ и $z_2$, вторая — величину угла, под которым
    отрезок $[z_1,z_2]$ виден из точки $z$.
    <prop:harmonic-logarithm-example>
  ],
  [
    Пусть $f(z)$ — однозначная аналитическая в некотором кольце $r<abs(z-a)<R$
    функция. Тогда в этом кольце имеет место лорановское разложение
    $f(z)=sum_(-infinity)^(+infinity) A_n (z-a)^n$, и мы получим две
    гармонические в кольце функции, отделяя действительную и мнимую части ряда
    Лорана. Полагая $A_n=rho_n e^(i alpha_n)$ и $z-a=r e^(i phi)$, будем иметь:
    $
      f(z)=sum_(-infinity)^(+infinity) rho_n r^n e^(i(n phi+alpha_n))
      =sum_(-infinity)^(+infinity) rho_n r^n
      [cos(n phi+alpha_n)+i sin(n phi+alpha_n)],
    $
    откуда
    $
      op("Re")[f(z)]=sum_(-infinity)^(+infinity)
      rho_n r^n cos(n phi+alpha_n)
    $
    и
    $
      op("Im")[f(z)]=sum_(-infinity)^(+infinity)
      rho_n r^n sin(n phi+alpha_n).
    $
    Мы получили выражения этих гармонических относительно декартовых координат
    $x$ и $y$ функций через полярные координаты $r$ и $phi$. Если отсюда перейти
    к декартовым координатам, то каждый член ряда с $n>=0$ примет более сложный
    вид (а именно, представится в виде некоторого однородного многочлена
    относительно $x-op("Re") a$ и $y-op("Im") a$ — #defined-term[#metadata(
        none,
      )<def:harmonic-polynomials>_гармонического_] _многочлена степени $n$_).
    <prop:harmonic-laurent-example>
    #idx(
      "Гармонический многочлен степени n",
      target: <def:harmonic-polynomials>,
    )
    #idx(
      "Многочлен гармонический степени n",
      target: <def:harmonic-polynomials>,
    )
  ],
  [
    В дальнейшем важную роль играют действительная и мнимая части функции
    $f(z)=(rho e^(i alpha)+(z-z_0))/(rho e^(i alpha)-(z-z_0))$, аналитической в
    круге $abs(z-z_0)<rho$. Полагая $z=z_0+r e^(i theta)$ и обозначая
    действительную и мнимую части
    #source(150)
    функции $f(z)$ через $u(r,theta)$ и $v(r,theta)$, получим:
    $
      u(r,theta)+i v(r,theta)
      =(rho e^(i alpha)+r e^(i theta))/(rho e^(i alpha)-r e^(i theta)) \
      =((rho e^(i alpha)+r e^(i theta))
      (rho e^(-i alpha)-r e^(-i theta)))/
      ((rho e^(i alpha)-r e^(i theta))
      (rho e^(-i alpha)-r e^(-i theta))) \
      =(rho^2-r^2+i 2r rho sin(theta-alpha))/
      (rho^2+r^2-2r rho cos(theta-alpha)),
    $
    откуда
    $
      u(r,theta)=(rho^2-r^2)/(rho^2+r^2-2r rho cos(theta-alpha)), \
      v(r,theta)=(2r rho sin(theta-alpha))/
      (rho^2+r^2-2r rho cos(theta-alpha)).
    $
    Мы получили две однозначные функции, гармонически сопряженные в круге
    $abs(z-z_0)<rho$. Знаменатель дробей, которыми они изображаются, равный
    $(rho e^(i alpha)-r e^(i theta))
    (rho e^(-i alpha)-r e^(-i theta))=abs(rho e^(i alpha)-r e^(i theta))^2
    =abs(rho e^(i alpha)-(z-z_0))^2$, представляет квадрат расстояния между
    точкой $z$ и точкой $rho e^(i alpha)+z_0$, лежащей на окружности
    $abs(z-z_0)=rho$.
    <prop:poisson-kernel-example>
  ],
)

Каждую ли гармоническую в области функцию $phi(x, y)$ можно рассматривать как
действительную (или мнимую) часть некоторой аналитической в области функции?
Ответить на этот вопрос утвердительно — это значит найти по функции $phi(x, y)$
другую гармоническую в области функцию $psi(x, y)$, сопряженную с первой, т.~е.
решить уравнения:
$
  (partial phi)/(partial x)=(partial psi)/(partial y), quad
  (partial phi)/(partial y)=-(partial psi)/(partial x)
$
относительно функции $psi(x, y)$. Перепишем эти уравнения следующим образом:
$(partial psi)/(partial x)=P(x,y)$, $(partial psi)/(partial y)=Q(x,y)$, где
$P(x,y)=-(partial phi)/(partial y)$ и $Q(x,y)=(partial phi)/(partial x)$ —
заданные дифференцируемые (и, следовательно, непрерывные) в области функции.
Уравнение Лапласа
$ (partial^2 phi)/(partial x^2)+(partial^2 phi)/(partial y^2)=0, $
которому удовлетворяет функция $phi(x, y)$, можно переписать в виде
$ (partial Q)/(partial x)=(partial P)/(partial y). $
Так как $(partial Q)/(partial x)$ и $(partial P)/(partial y)$ непрерывные
функции (как производные второго порядка гармонической функции $phi(x, y)$), то
выражение $P(x,y) dif x+Q(x,y) dif y$ является полным дифференциалом
криволинейного интеграла
$ integral_((x_0,y_0))^((x,y)) P(x,y) dif x+Q(x,y) dif y, $
#source(151)
взятого по любой кривой, соединяющей точки $(x_0,y_0)$ и $(x,y)$ внутри заданной
области, и представляющего собой функцию от $x$ и $y$. Обозначая эту функцию
через $psi_0 lr((x,y))$, будем иметь:
$ dif psi_0 lr((x,y))=P(x,y) dif x+Q(x,y) dif y, $
т.~е. $psi_0 lr((x,y))$ обладает непрерывными частными производными:
$(partial psi_0)/(partial x)=P(x,y)$, $(partial psi_0)/(partial y)=Q(x,y)$.
Сравнивая эти уравнения с уравнениями $(partial psi)/(partial x)=P(x,y)$,
$(partial psi)/(partial y)=Q(x,y)$, предложенными для разрешения, находим общее
выражение для функций $psi(x, y)$ в виде
$
  psi(x, y)=psi_0 lr((x,y))+C
  =integral_((x_0,y_0))^((x,y))
  -(partial phi)/(partial y) dif x+(partial phi)/(partial x) dif y+C.
$

Легко видеть, что эта функция является гармонической, сопряженной с $phi(x, y)$.
В самом деле, действительная и мнимая части функции комплексного переменного
$f(z)=phi(x, y)+i psi(x, y)$ обладают непрерывными частными производными первого
порядка, связанными соотношениями:
$
  (partial psi)/(partial x)=P(x,y)=-(partial phi)/(partial y), quad
  (partial psi)/(partial y)=Q(x,y)=(partial phi)/(partial x).
$
Поэтому $f(z)$ — функция, дифференцируемая и, следовательно, аналитическая в
области. Отсюда и вытекает, что функции $phi(x, y)$ и $psi(x, y)$ — сопряженные
гармонические.

Итак, _по заданной гармонической в области функции $phi(x, y)$ можно найти
бесконечное множество аналитических в области функций, действительной частью
которых является $phi(x, y)$. Все эти функции содержатся в формуле_
$
  f(z)=phi(x, y)+i psi(x, y)
  =phi(x, y)+i integral_((x_0,y_0))^((x,y))
  -(partial phi)/(partial y) dif x+(partial phi)/(partial x) dif y+i C
$
и отличаются между собой, таким образом, на чисто мнимую постоянную $i C$.

Заметим, что если данная область является односвязной, то интеграл
$
  integral_((x_0,y_0))^((x,y))
  -(partial phi)/(partial y) dif x+(partial phi)/(partial x) dif y,
$
будучи интегралом от полного дифференциала, представляет однозначную функцию в
этой области. Поэтому и аналитическая функция $f(z)$, построенная по заданной
действительной части $phi(x, y)$,
#source(152)
является однозначной функцией в области $G$. Если же область $G$ многосвязна, то
указанный интеграл, вообще говоря, может принимать различные значения для
различных путей интегрирования, соединяющих точки $(x_0,y_0)$ и $(x,y)$
(одинаковые значения будут получаться для путей, принадлежащих одной и той же
односвязной подобласти области $G$). Поэтому и аналитическая функция $f(z)$,
построенная по заданной однозначной действительной части $phi(x, y)$, будет,
вообще говоря, многозначной. Но ее производная $f' lr((z))$, имеющая вид
$f' lr((z))=(partial phi)/(partial x)-i (partial phi)/(partial y)$, необходимо
однозначна, откуда следует, что различные однозначные ветви функции $f(z)$,
которые можно получить в произвольной односвязной подобласти области $G$,
обладают одной и той же производной и, следовательно, отличаются друг от друга
лишь на постоянные слагаемые.

#point() <pt:poisson-schwarz-formulas>
Пользуясь связью гармонических функций с аналитическими, можно вывести основные
свойства гармонических функций из уже известных свойств аналитических функций.

Пусть $u(x,y)$ — однозначная функция, гармоническая в некотором круге $K$:
$abs(z-z_0)<R$. Тогда, по п. @pt:harmonic-conjugates, в круге $K$ существует
однозначная гармоническая функция $v(x,y)$, сопряженная с $u(x,y)$. Образуем
соответствующую аналитическую функцию $f(z)=u(x,y)+i v(x,y)$ и разложим ее в ряд
по степеням $z-z_0$. Получим: #eq[$
  f(z)=sum_0^infinity (alpha_n+i beta_n)(z-z_0)^n,
$] <eq:harmonic-analytic-power-expansion>
где $alpha_n$ и $beta_n$ — действительные числа. Введем полярные координаты $r$
и $theta$ с полюсом в точке $z_0$, так что $z=z_0+r e^(i theta)$, и будем
употреблять для $u(x,y)$ и $v(x,y)$ обозначения $u(r,theta)$ и $v(r,theta)$ в
качестве равнозначащих с $u(x,y)$ и $v(x,y)$. Отделяя в
@eq:harmonic-analytic-power-expansion действительные и мнимые части, получим
ряды: #eq[$
  u(r,theta)=alpha_0+sum_1^infinity
  (alpha_n cos n theta-beta_n sin n theta)r^n,
$] <eq:harmonic-real-fourier-power-series>
#eq[$
  v(r,theta)=beta_0+sum_1^infinity
  (beta_n cos n theta+alpha_n sin n theta)r^n,
$] <eq:harmonic-conjugate-fourier-power-series>
равномерно сходящиеся внутри $K$.

Таким образом, _каждая функция $u(r,theta)$, гармоническая внутри круга
$abs(z-z_0)<R$, допускает в нем разложение вида
@eq:harmonic-real-fourier-power-series, равномерно сходящееся внутри этого
круга_. Коэффициентами ряда являются действительные числа $alpha_n$ и $-beta_n$.
Так как степенной ряд @eq:harmonic-analytic-power-expansion сходится в данном
круге и, быть может, имеет радиус сходимости больший чем $R$, то числа эти
должны
#source(153)
удовлетворять неравенству:
$
  R<=1/(limits(overline(lim))_(n->infinity)
  root(n, abs(alpha_n+i beta_n))).
$
#defined-term[#metadata(none)<def:harmonic-power-series-characterization>Легко]
видеть, что если $alpha_n$ и $beta_n$ — a priori заданные числа, удовлетворяющие
последнему неравенству, то ряд @eq:harmonic-real-fourier-power-series определяет
функцию, гармоническую внутри круга $K$. Чтобы убедиться в этом, достаточно
заметить, что при выполнении указанного неравенства степенной ряд
@eq:harmonic-analytic-power-expansion сходится в круге $K$ и, следовательно,
представляет в нем аналитическую функцию, действительная часть которой и
изображается данным рядом @eq:harmonic-real-fourier-power-series. Итак, _наличие
разложения вида @eq:harmonic-real-fourier-power-series или
@eq:harmonic-conjugate-fourier-power-series с соответствующим неравенством,
наложенным на коэффициенты ряда, является характеристическим признаком функций
гармонических внутри данного круга_. Этим замечанием мы воспользуемся в п.
@pt:trigonometric-polynomial-approximation.

Применим разложения @eq:harmonic-real-fourier-power-series и
@eq:harmonic-conjugate-fourier-power-series к гармоническим функциям примера~
#item-number[@prop:poisson-kernel-example] п. @pt:harmonic-conjugates. Так как
для $f(z)=(rho e^(i alpha)+(z-z_0))/(rho e^(i alpha)-(z-z_0))$ разложение в
круге $abs(z-z_0)<rho$ имеет следующий вид:
$
  (rho e^(i alpha)+(z-z_0))/(rho e^(i alpha)-(z-z_0))
  =-1+(2rho e^(i alpha))/(rho e^(i alpha)-(z-z_0)) \
  =-1+2 lr(
    [1+(z-z_0)/(rho e^(i alpha))
      +(z-z_0)^2/(rho^2 e^(2i alpha))+...]
  )
  =1+2sum_1^infinity (z-z_0)^n/rho^n e^(-i n alpha),
$
<eq:poisson-geometric-expansion>
то #eq[$
  op("Re")[f(z)]=(rho^2-r^2)/(rho^2+r^2-2r rho cos(theta-alpha)) \
  =1+2sum_1^infinity lr((r/rho))^n cos n(theta-alpha),
$] <eq:poisson-kernel-fourier-series>
#eq[$
  op("Im")[f(z)]=(2r rho sin(theta-alpha))/
  (rho^2+r^2-2r rho cos(theta-alpha)) \
  =2sum_1^infinity lr((r/rho))^n sin n(theta-alpha),
$] <eq:conjugate-poisson-kernel-fourier-series>
причем оба ряда равномерно сходятся внутри круга $abs(z-z_0)<rho$.

Возвращаясь к рядам @eq:harmonic-real-fourier-power-series и
@eq:harmonic-conjugate-fourier-power-series, перепишем первый из них, заменив
$r$ через произвольное $rho$ $(rho<R)$ и $theta$ — через $alpha$, затем умножим
обе части на $cos m alpha$ и проинтегрируем (при фиксированном $rho$) по $alpha$
в пределах от $0$ до $2pi$. Получим:
$
  integral_0^(2pi) u(rho,alpha) cos m alpha dif alpha
  =alpha_m rho^m integral_0^(2pi) cos^2 m alpha dif alpha,
$
#source(154)
откуда #eq[$
  alpha_0=1/(2pi) integral_0^(2pi) u(rho,alpha) dif alpha, \
  alpha_m=1/(pi rho^m) integral_0^(2pi) u(rho,alpha) cos m alpha dif alpha
  quad (m>=1).
$] <eq:harmonic-cosine-coefficients>
Аналогично, умножая на $sin m alpha$ и интегрируя в тех же пределах, найдем:
#eq[$
  -beta_m=1/(pi rho^m) integral_0^(2pi) u(rho,alpha) sin m alpha dif alpha
  quad (m>=1).
$] <eq:harmonic-sine-coefficients>
Подставляя найденные выражения для $alpha_n$ и $beta_n$ в ряды
@eq:harmonic-real-fourier-power-series и
@eq:harmonic-conjugate-fourier-power-series, будем иметь:
$
  u(r,theta)=1/(2pi) integral_0^(2pi) u(rho,alpha) dif alpha
  +sum_1^infinity 1/pi integral_0^(2pi)
  u(rho,alpha) cos m(theta-alpha) dif alpha lr((r/rho))^m,
$
$
  v(r,theta)=beta_0+sum_1^infinity 1/pi integral_0^(2pi)
  u(rho,alpha) sin m(theta-alpha) dif alpha lr((r/rho))^m.
$
Пусть $rho$ удовлетворяет условию $r<rho<R$. Очевидно, последние формулы могут
быть получены из формул @eq:poisson-kernel-fourier-series и
@eq:conjugate-poisson-kernel-fourier-series путем умножения на
$1/(2pi) u(rho,alpha)$ и почленного интегрирования по $alpha$ в пределах от $0$
до $2pi$ (при фиксированных $r$ и $rho$). Все эти операции законны в силу
равномерной сходимости рядов @eq:poisson-kernel-fourier-series и
@eq:conjugate-poisson-kernel-fourier-series внутри круга $abs(z-z_0)<rho$.

Итак, получаем: #eq[$
  u(r,theta)=1/(2pi) integral_0^(2pi) u(rho,alpha)
  lr([1+2sum_1^infinity lr((r/rho))^n cos n(theta-alpha)]) dif alpha \
  =1/(2pi) integral_0^(2pi) u(rho,alpha)
  (rho^2-r^2)/(rho^2+r^2-2r rho cos(theta-alpha)) dif alpha,
$] <eq:poisson-harmonic-integral>
#eq[$
  v(r,theta)=beta_0+1/(2pi) integral_0^(2pi) u(rho,alpha)
  lr([2sum_1^infinity lr((r/rho))^n sin n(theta-alpha)]) dif alpha \
  =beta_0+1/(2pi) integral_0^(2pi) u(rho,alpha)
  (2r rho sin(theta-alpha))/(rho^2+r^2-2r rho cos(theta-alpha)) dif alpha.
$] <eq:poisson-conjugate-integral>
Мы нашли для функции $u(r,theta)$ и сопряженной с ней функции $v(r,theta)$
интегральные представления через значения $u(rho,theta)$ в точках окружности
$abs(z-z_0)=rho<R$.

#source(155)
Различие вида интегралов в формулах @eq:poisson-harmonic-integral и
@eq:poisson-conjugate-integral объясняется тем, что во второй из них
гармоническая функция $v(r,theta)$ выражается не через свои собственные значения
на окружности $abs(z-z_0)=rho$, а через значения сопряженной с ней функции.
Однако формула @eq:poisson-harmonic-integral, установленная для любой
гармонической в данном круге функции, справедлива также и для $v(x,y)$. Поэтому
для $v(r,theta)$ имеем формулу, аналогичную формуле для $u(r,theta)$: #eq[$
  v(r,theta)=1/(2pi) integral_0^(2pi) v(rho,alpha)
  (rho^2-r^2)/(rho^2+r^2-2r rho cos(theta-alpha)) dif alpha.
$] <eq:poisson-conjugate-boundary-values>

Интеграл, стоящий в правой части формулы @eq:poisson-harmonic-integral или
@eq:poisson-conjugate-boundary-values, называется #defined-term[#metadata(
    none,
  )<def:poisson-integral>_интегралом_] _Пуассона_ соответствующей функции
$u(rho,alpha)$ или $v(rho,alpha)$, а гармоническая функция
$
  (rho^2-r^2)/(rho^2+r^2-2r rho cos(theta-alpha))
  =op("Re") lr(
    [(rho e^(i alpha)+(z-z_0))/
      (rho e^(i alpha)-(z-z_0))]
  )
$
— #defined-term[#metadata(none)<def:poisson-kernel>_ядром_] _интеграла
Пуассона_.
#idx("Интеграл Пуассона", target: <def:poisson-integral>)
#idx("Пуассона", "интеграл", target: <def:poisson-integral>)
#idx("Интеграл Пуассона", "ядро", target: <def:poisson-kernel>)
#idx("Ядро", "интеграла Пуассона", target: <def:poisson-kernel>)

Полагая в формуле @eq:poisson-harmonic-integral $u(r,theta) equiv 1$, получаем:
#eq[$
  1=1/(2pi) integral_0^(2pi)
  (rho^2-r^2)/(rho^2+r^2-2r rho cos(theta-alpha)) dif alpha,
$] <eq:poisson-kernel-normalization>
— формулу, которой мы воспользуемся в дальнейшем.

Вообще, если $phi(alpha)$ — действительная функция, определенная и непрерывная
на сегменте $[0,2pi]$, то мы будем называть интегралом Пуассона выражение вида
#eq[$
  1/(2pi) integral_0^(2pi) phi(alpha)
  (rho^2-r^2)/(rho^2+r^2-2r rho cos(theta-alpha)) dif alpha,
$] <eq:poisson-integral>
не требуя, чтобы функция $phi(alpha)$ совпадала со значениями некоторой
гармонической функции $u(rho,alpha)$. В пункте
@pt:trigonometric-polynomial-approximation мы покажем, что @eq:poisson-integral
представляет гармоническую функцию в круге $abs(z-z_0)<rho$, которая, если
$phi(0)=phi(2pi)$, при приближении точки $(r,theta)$ к какой-либо точке
$(rho,alpha)$ стремится к пределу, равному $phi(alpha)$.

Интеграл Пуассона аналогичен интегралу Коши, распространенному на окружность, и
может быть получен некоторыми преобразованиями из последнего интеграла. С этой
целью рассмотрим, наряду с формулой Коши: #eq[$
  f(z)=1/(2pi i) integral_(abs(zeta-z_0)=rho)
  (f(zeta))/(zeta-z) dif zeta,
$] <eq:poisson-cauchy-integral>
#source(156)
где точка $z$ лежит внутри окружности $abs(zeta-z_0)=rho$, интеграл Коши,
полученный путем замены $z$ точкой
$z^ast=z_0+rho^2/(overline(z)-overline(z_0))$, симметричной с $z$ относительно
окружности $abs(zeta-z_0)=rho$. Так как точка $z^ast$ лежит вне последней
окружности, то этот интеграл должен равняться нулю: #variant-eq(
  [@eq:poisson-cauchy-integral],
)[$
  0=1/(2pi i) integral_(abs(zeta-z_0)=rho)
  (f(zeta))/(zeta-z^ast) dif zeta.
$] <eq:poisson-reflected-cauchy-integral>
Вычтем почленно @eq:poisson-reflected-cauchy-integral из
@eq:poisson-cauchy-integral и преобразуем результат, воспользовавшись тем, что
$ zeta-z=zeta-z_0-(z-z_0)=rho e^(i alpha)-r e^(i theta), $
$
  zeta-z^ast=zeta-z_0-(z^ast-z_0)
  =rho e^(i alpha)-rho^2/r e^(i theta)
$
и $dif zeta=i rho e^(i alpha) dif alpha$. Найдем #eq[$
  f(z)=1/(2pi i) integral_(abs(zeta-z_0)=rho)
  f(zeta) lr((1/(zeta-z)-1/(zeta-z^ast))) dif zeta \
  =1/(2pi) integral_0^(2pi) f(zeta)
  lr(
    [rho/(rho-r e^(i(theta-alpha)))
      +(r e^(i(alpha-theta)))/(rho-r e^(i(alpha-theta)))]
  ) dif alpha \
  =1/(2pi) integral_0^(2pi) f(zeta)
  (rho^2-r^2)/(rho^2+r^2-2r rho cos(alpha-theta)) dif alpha.
$] <eq:poisson-analytic-integral>
Мы получили интегральную формулу Пуассона для аналитической функции $f(z)$.

Заменяя здесь $f(z)$ на $u(r,theta)+i v(r,theta)$, а $f(zeta)$ — на
$u(rho,alpha)+i v(rho,alpha)$ и отделяя действительные и мнимые части, вновь
получим формулы @eq:poisson-harmonic-integral и
@eq:poisson-conjugate-boundary-values.

Из формул @eq:poisson-harmonic-integral и @eq:poisson-conjugate-integral легко
выводится важная формула, выражающая аналитическую функцию $f(z)$ через значения
ее действительной части на окружности. А именно, умножая
@eq:poisson-conjugate-integral на $i$ и складывая с
@eq:poisson-harmonic-integral, получаем:
$
  f(z)=i beta_0+1/(2pi) integral_0^(2pi) u(rho,alpha)
  lr(
    [(rho^2-r^2)/(rho^2+r^2-2r rho cos(theta-alpha)) \
      +i (2r rho sin(theta-alpha))/(rho^2+r^2-2r rho cos(theta-alpha))]
  )
  dif alpha.
$
#source(157)
Но выражение в квадратных скобках представляет собой аналитическую функцию от
$z$:
$ (rho e^(i alpha)+(z-z_0))/(rho e^(i alpha)-(z-z_0)). $
Поэтому #eq[$
  f(z)=i beta_0+1/(2pi) integral_0^(2pi) u(rho,alpha)
  (rho e^(i alpha)+(z-z_0))/(rho e^(i alpha)-(z-z_0)) dif alpha.
$] <eq:schwarz-integral-formula>
Здесь $i beta_0$ — чисто мнимая постоянная, представляющая мнимую часть значения
$f(z_0)$; эта постоянная, конечно, не может быть определена по действительной
части функции $f(z)$. Формула @eq:schwarz-integral-formula называется _формулой
Шварца_.
#idx("Шварца формула", target: <eq:schwarz-integral-formula>)

Из формулы @eq:poisson-harmonic-integral получаем при $r=0$, т.~е. для центра
круга $K$:
$ u(x_0,y_0)=1/(2pi) integral_0^(2pi) u(rho,alpha) dif alpha, $
где $u(rho,alpha)$, как условлено, обозначает значения функции $u(x,y)$ в точках
окружности $abs(z-z_0)=rho$ с центром в $z_0=x_0+i y_0$. При более подробной
записи будем иметь: #eq[$
  u(x_0,y_0)=1/(2pi) integral_0^(2pi)
  u(x_0+rho cos alpha,y_0+rho sin alpha) dif alpha.
$] <eq:harmonic-mean-value>
Итак, _значение гармонической функции в центре круга равно среднему
арифметическому ее значений на окружности с центром в этой точке_. Мы докажем в
п. @pt:harmonic-mean-value-characterization, что последнее свойство является
характеристическим свойством гармонических функций. Точнее говоря, справедливо
следующее предложение:

_Пусть $u(x,y)$ — действительная функция, однозначная и непрерывная в области
$G$. Если для каждой точки $z_0=x_0+i y_0 in G$ существует окрестность
$abs(z-z_0)<delta(z_0)$, в которой $u(x_0,y_0)$ равна среднему арифметическому
своих значений по любой окружности $abs(z-z_0)=rho$, $0<rho<delta(z_0)$, то
$u(x,y)$ является гармонической функцией в области
$G$._ <thm:harmonic-local-mean-characterization>

#point() <pt:harmonic-isolated-singularities>
Рассмотрим изолированные особые точки однозначной гармонической функции. Пусть
$z_0$ — такая точка; не уменьшая общности, положим $z_0=0$ (к этому случаю
всегда можно перейти посредством замены $z=z'+z_0$). Пусть $u(x,y)=u(r,theta)$ —
однозначная гармоническая функция в области $0<abs(z)<rho$. Обозначая через
$v(x,y)$ сопряженную с ней функцию, построим аналитическую функцию $f(z)=u+i v$.
Она будет, вообще говоря, многозначной
#source(158)
(вследствие многозначности $v(x,y)$). Но производная
$f' lr((z))=(partial u)/(partial x)-i (partial u)/(partial y)$
является, очевидно, однозначной аналитической функцией и, следовательно,
допускает разложение в ряд Лорана:
$f' lr((z))=sum_(-infinity)^(+infinity) A_n z^n$
<eq:harmonic-laurent-derivative>, откуда
$
  f(z)=A+A_(-1) op("Ln") z
  +sum_(-infinity)^(+infinity) (A_n z^(n+1))/(n+1)
  quad (n!=-1)
$
и, следовательно,
$
  u(r,theta)=op("Re")[f(z)] \
  =alpha+alpha_(-1) ln r-beta_(-1) theta \
  +sum_(-infinity)^(+infinity)
  lr([alpha_n/(n+1) cos(n+1)theta-beta_n/(n+1) sin(n+1)theta])r^(n+1),
$
где $n!=-1$.

Эта функция не может быть однозначной функцией точки, если $beta_(-1)!=0$;
поэтому $beta_(-1)=0$, и, изменяя обозначения для коэффициентов и индекса
суммирования, получаем окончательно: #eq[$
  u(r,theta)=a ln r+sum_(-infinity)^(+infinity)
  (a_n cos n theta+b_n sin n theta)r^n,
$] <eq:harmonic-isolated-laurent-expansion>
т.~е. $u(r,theta)$ является действительной частью аналитической функции
$
  a op("Ln") z+sum_(-infinity)^(+infinity)(a_n-i b_n)z^n
  =a op("Ln") z+phi(z)
$
($a$ — действительное число).

Если точка $z=0$ является особой точкой для $u(r,theta)$, то она должна быть
особой и для $a op("Ln") z+phi(z)$; поэтому либо $phi(z)$ имеет особую точку в
начале координат (полюс или существенно особую точку), либо $phi(z)$ правильна в
этой точке, и тогда необходимо $a!=0$. Разберем эти случаи:
#properties(
  [
    $z=0$ — особая точка функции $phi(z)$, т.~е. по крайней мере один из
    коэффициентов $a_(-1)$, $b_(-1)$, $...$, $a_(-n)$, $b_(-n)$, $...$ отличен
    от нуля. Допустим, для определенности, что $a_(-m)!=0$ $(m>=1)$, и докажем,
    что $u(x,y)$ принимает все действительные значения в любой окрестности
    $abs(z)<epsilon$ начала координат. Так как действительная функция $u(x,y)$
    непрерывна при $0<abs(z)<epsilon$ и, следовательно, не может перейти от
    одного значения к другому, не пройдя при этом через все промежуточные, то
    достаточно показать, что $u(x,y)$ принимает положительные и отрицательные
    значения, сколь угодно
    #source(159)
    большие по абсолютной величине. Допустим, что это утверждение неверно; тогда
    $u(r,theta)$ не принимает, например, сколь угодно больших положительных
    значений, т.~е. ограничена сверху:
    $ u(x,y)<C $
    (если она ограничена снизу, то рассматриваем функцию $-u(x,y)$). Тогда,
    умножая обе части формулы @eq:harmonic-isolated-laurent-expansion на
    $cos m theta$ и интегрируя в пределах от $0$ до $2pi$, найдем: #eq[$
      integral_0^(2pi) u(r,theta) cos m theta dif theta
      =pi(a_m r^m+a_(-m) r^(-m)).
    $] <eq:harmonic-circular-cosine-coefficient>
    Кроме того, из @eq:harmonic-isolated-laurent-expansion получаем: #eq[$
      integral_0^(2pi) u(r,theta) dif theta=2pi(a_0+a ln r),
    $] <eq:harmonic-circular-mean-annulus>
    и, следовательно,
    $
      pi lr([2(a_0+a ln r) plus.minus (a_m r^m+a_(-m) r^(-m))]) \
      =integral_0^(2pi) u(r,theta)(1 plus.minus cos m theta) dif theta
      <2pi C.
    $
    Выберем здесь знак $plus.minus$ так, чтобы $plus.minus a_(-m)=abs(a_(-m))$;
    тогда будем иметь:
    $ (abs(a_(-m))r^(-m)+2a ln r)+2a_0 plus.minus a_m r^m<2C $
    при всех $r$, $0<r<epsilon$, что, очевидно, невозможно, так как
    $abs(a_(-m))r^(-m)+2a ln r->+infinity$, если $r->0$.
    <prop:harmonic-nonlogarithmic-singularity>
  ],
  [
    $z=0$ — правильная точка функции $phi(z)$. В этом случае разложение функции
    $u(r,theta)$ имеет вид #eq[$
      u(r,theta)=a ln r+sum_0^infinity
      (a_n cos n theta+b_n sin n theta)r^n,
    $] <eq:harmonic-logarithmic-pole-expansion>
    так что разность $u(r,theta)-a ln r$ является функцией, гармонической в
    окрестности точки $z=0$ (включая эту точку). Из последнего разложения
    следует, что $u(r,theta)->infinity$ при $r->0$, а именно, к $+infinity$,
    если $a<0$, и к $-infinity$, если $a>0$. Точка $z=0$ называется в этом
    случае
    #defined-term[#metadata(none)<def:harmonic-logarithmic-pole>логарифмическим]
    полюсом гармонической функции, а член $a ln r$ — главной частью функции
    $u(r,theta)$ в окрестности логарифмического полюса.
    <prop:harmonic-logarithmic-singularity>
  ],
)

Результаты проведенного здесь исследования можно выразить следующим
предложением.

#theorem[
  Однозначная гармоническая функция $u(x,y)=u(r,theta)$ при стремлении
  $z=r e^(i theta)$ к изолированной особой точке
  #source(160)
  $z=0$ либо стремится к бесконечности определенного знака, и тогда допускает
  разложение вида
  $
    u(r,theta)=a ln r+sum_0^infinity
    (a_n cos n theta+b_n sin n theta)r^n, quad (a!=0),
  $
  либо принимает все действительные значения в любой окрестности этой точки и
  тогда имеет вид
  $
    u(r,theta)=a ln r+sum_(-infinity)^(+infinity)
    (a_n cos n theta+b_n sin n theta)r^n,
  $
  где по крайней мере один из коэффициентов $a_(-1)$, $b_(-1)$, $...$, $a_(-n)$,
  $b_(-n)$, $...$ отличен от нуля.
] <thm:harmonic-isolated-singularity-dichotomy>

#named-statement("Следствие")[
  Если однозначная функция $u(r,theta)$, гармоническая в области $0<r<rho$,
  ограничена по абсолютной величине в некоторой окрестности точки $z=0$, то эта
  функция допускает разложение вида
  $ u(r,theta)=sum_0^infinity lr((a_n cos n theta+b_n sin n theta))r^n, $
  т.~е. $z=0$ не является особой точкой $u(r,theta)$.
] <cor:bounded-harmonic-removable-singularity>
