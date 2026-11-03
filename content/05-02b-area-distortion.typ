#import "main-defs.typ": ed-note, eq, idx, point, source, variant-eq
#import "statements.typ": lemma, numbered-theorem, proof
#import "bibliography-style.typ": bib-description

#point() <pt:area-and-distortion-theorems>
#source(47)
В этом пункте мы изучим некоторые общие свойства однолистных функций.

#numbered-theorem(name: [Теорема площадей])[
  Пусть
  $
    F(zeta)=zeta+alpha_0+alpha_1 zeta^(-1)+alpha_2 zeta^(-2)
    +dots+alpha_n zeta^(-n)+dots
  $
  — функция однолистная вне единичного круга. Тогда #eq[$
    sum_1^infinity n abs(alpha_n)^2<=1.
  $] <eq:exterior-area-coefficients>
] <thm:exterior-area-theorem>
#idx("Площадей теорема", target: <thm:exterior-area-theorem>)

#proof[
  Функция $w=F(zeta)$ отображает окружность $abs(zeta)=rho>1$ на замкнутую
  жорданову кривую $gamma_rho$,
  #source(48)
  ограничивающую область с площадью $sigma_rho$; при этом однократному обходу
  окружности в положительном направлении соответствует однократный обход кривой
  $gamma_rho$ также в положительном направлении. Для площади $sigma_rho$
  получаем выражение (сравните выкладки в п.~@pt:conformal-equivalence-annuli):
  $
    sigma_rho=1/2 integral_(abs(zeta)=rho) (u dif v-v dif u)
    =1/2 integral_0^(2pi) op("Im")
    [overline(F(rho e^(i theta))) (partial F(rho e^(i theta)))/(partial theta)]
    dif theta= \
    =1/2 integral_0^(2pi) op("Im")
    {[rho e^(-i theta)+overline(alpha)_0+overline(alpha)_1 rho^(-1)e^(i theta)
        +overline(alpha)_2 rho^(-2)e^(2i theta)+dots] times \
      times i[rho e^(i theta)-alpha_1 rho^(-1)e^(-i theta)
        -2alpha_2 rho^(-2)e^(-2i theta)-dots]} dif theta= \
    =op("Im"){(2pi i)/2 (rho^2-abs(alpha_1)^2rho^(-2)
        -2abs(alpha_2)^2rho^(-4)-dots-n abs(alpha_n)^2rho^(-2n)-dots)}= \
    =pi(rho^2-sum_1^infinity n abs(alpha_n)^2rho^(-2n))>0.
  $
  Отсюда следует, что
  $ sum_1^infinity n abs(alpha_n)^2rho^(-2n)<rho^2 $
  при любом $rho>1$. Так как $sum_1^N n abs(alpha_n)^2rho^(-2n)<rho^2$, то,
  переходя к пределу при $rho->1$, получаем: $sum_1^N n abs(alpha_n)^2<=1$ и,
  наконец, при $N->infinity$:
  $ sum_1^infinity n abs(alpha_n)^2<=1. $
]

#numbered-theorem[
  Пусть
  $ f(z)=z+a_2 z^2+dots+a_n z^n+dots $
  — функция однолистная в единичном круге. Тогда #eq[$
    abs(a_2)<=2,
  $] <eq:second-univalent-coefficient>
  причем равенство достигается только в случае функции
  $ f(z)=z/(1-z e^(i alpha))^2=z+2e^(i alpha)z^2+3e^(2i alpha)z^3+dots, $
  конформно отображающей единичный круг на область, граница которой есть
  прямолинейный луч, представляющий продолжение вектора $-1/4 e^(-i alpha)$ от
  конца этого вектора до бесконечности.
] <thm:second-univalent-coefficient>

#source(49)
#proof[
  Рассмотрим функцию
  $ phi(z)=(f(z^2))/z^2=1+a_2 z^2+a_3 z^4+dots+a_n z^(2n-2)+dots $
  Она является однозначной и аналитической в единичном круге и не обращается в
  нем в нуль. В самом деле, $phi(0)=1 != 0$, а если $z != 0$, то
  $phi(z)=(f(z^2))/z^2$, и так как $f(z^2) != 0$ при $z != 0$ (в силу
  однолистности), то и $phi(z) != 0$ при $z != 0$. Поэтому двузначная функция
  $psi(z)=sqrt((f(z^2))/z^2)$ имеет две однозначные аналитические ветви в
  единичном круге. Мы выберем ту из них, которая обращается в единицу при $z=0$.
  Тогда будем иметь:
  $
    psi(z)=[1+(a_2 z^2+dots)]^(1/2)= \
    =1+1/2(a_2 z^2+dots)-1/8(a_2 z^2+dots)^2+dots
    =1+a_2/2 z^2+dots
  $
  — разложение, которое, в силу аналитичности функции $psi(z)$, должно сходиться
  в единичном круге.

  Заметим, что $psi(z)$ является четной функцией.

  Образуем, далее, нечетную функцию #eq[$
    chi(z)=z+a_2/2 z^3+dots=z psi(z)
    =z sqrt((f(z^2))/z^2)=sqrt(f(z^2))
  $] <eq:odd-univalent-square-root>
  и убедимся в том, что она является однолистной в единичном круге.
  Действительно, если $chi(z_1)=chi(z_2)$, то $f(z_1^2)=f(z_2^2)$, т.~е.
  $z_1=plus.minus z_2$. Но если $z_1=-z_2 != 0$, то $chi(z_1)=-chi(z_2)$, и,
  следовательно, равенство $chi(z_1)=chi(z_2)$ невозможно (функция $chi(z)$
  обращается в нуль вместе с $f(z^2)$, т.~е. только при $z=0$). Итак, мы должны
  иметь $z_1=z_2$, откуда и следует, что $chi(z)$ — однолистная функция.

  Заменим, наконец, $z$ на $1/zeta$ и $chi(z)=chi(1/zeta)$ — на
  $F(zeta)=1/(chi(1/zeta))$. Так как мы пользуемся при этом только
  дробно-линейными преобразованиями (однолистными), то функция $F(zeta)$ будет
  также однолистной во внешности единичного круга (если $abs(z)<1$, то
  $abs(zeta)>1$). Для нее находим следующее разложение:
  $
    F(zeta)=1/(1/zeta+a_2/2 1/zeta^3+dots)
    =zeta 1/(1+a_2/2 1/zeta^2+dots)= \
    =zeta(1-a_2/2 1/zeta^2+dots)=zeta-a_2/2 zeta^(-1)-dots
  $
  #source(50)
  Следовательно, по теореме~@thm:exterior-area-theorem:
  $ abs(a_2/2)^2+dots<=1 $
  и, наконец,
  $ abs(a_2)<=2. $

  Если в этом соотношении имеет место равенство
  $ abs(a_2)=2, quad "т.е." quad a_2=2e^(i alpha), $
  то все коэффициенты в разложении $F(zeta)$, начиная с коэффициента при
  $zeta^(-2)$, должны обращаться в нуль. Следовательно,
  $ F(zeta)=zeta-e^(i alpha)zeta^(-1), $
  откуда
  $
    chi(z)=chi(1/zeta)=1/(F(zeta))=1/(zeta-e^(i alpha)zeta^(-1))
    =z/(1-e^(i alpha)z^2),
  $
  $ f(z^2)=[chi(z)]^2=z^2/(1-e^(i alpha)z^2)^2 $
  и, наконец,
  $ f(z)=z/(1-e^(i alpha)z)^2. $
]

Для этой функции тейлоровское разложение таково:
$
  f(z)=z+2e^(i alpha)z^2+3e^(2i alpha)z^3+dots
  +n e^((n-1)i alpha)z^n+dots
$
Характер отображения, получаемого посредством этой функции, проще всего
усмотреть, выполняя последовательно простейшие отображения:
$
  z_1=-e^(i alpha)z, quad z_2=1/2(z_1+1/z_1), quad
  z_3=-2e^(i alpha)(z_2+1), quad w=1/z_3=f(z).
$

#numbered-theorem[
  Область $G$ плоскости $w$, на которую однолистная функция
  $ f(z)=z+a_2 z^2+dots+a_n z^n+dots $
  отображает единичный круг, всегда содержит круг с центром в начале координат и
  радиусом, равным $1/4$.
] <thm:koebe-quarter-disk>

#proof[
  Пусть $w_0$ — произвольная граничная точка области $G$. Тогда функция
  $ phi(z)=(f(z))/(1-1/w_0 f(z)) $
  #source(51)
  будет также однолистной в единичном круге. Она имеет следующее разложение:
  $
    phi(z)=(z+a_2 z^2+dots)/(1-1/w_0 z-a_2/w_0 z^2-dots)
    =z+(a_2+1/w_0)z^2+dots
  $
  По теореме~@thm:second-univalent-coefficient, мы должны иметь:
  $ abs(a_2+1/w_0)<=2; $
  поэтому
  $ abs(1/w_0)<=2+abs(a_2)<=4 quad "и" quad abs(w_0)>=1/4. $

  Итак, в круге $abs(w)<1/4$ не лежит ни одной граничной точки области $G$. Так
  как центр этого круга $(w=0)$ лежит в области $G$, то и весь круг содержится в
  области $G$.
]

В случае функции $w=z/(1-e^(i alpha)z)^2$ точка $-1/4 e^(-i alpha)$ является
граничной для соответствующей области $G$. Следовательно, число $1/4$ в условии
теоремы~@thm:koebe-quarter-disk нельзя заменить большим числом.

#numbered-theorem(name: [«Теорема об искажении»])[
  Если функция
  $ f(z)=z+a_2 z^2+dots+a_n z^n+dots $
  однолистна в единичном круге, то растяжение $abs(f'(z))$ («искажение») при
  отображении $w=f(z)$ удовлетворяет в каждой точке $z$, $abs(z)<1$,
  неравенствам #eq[$
    (1-abs(z))/(1+abs(z))^3<=abs(f'(z))
    <=(1+abs(z))/(1-abs(z))^3.
  $] <eq:univalent-distortion>
  Знаки равенства в этих соотношениях достигаются в точках $z != 0$ только для
  функции $f(z)=z/(1-e^(i alpha)z)^2$.
] <thm:univalent-distortion>

#proof[
  Пусть $z=r e^(i theta)$ — произвольная точка единичного круга. Выполним
  отображение единичного круга $abs(zeta)<1$ самого на себя так, чтобы эта точка
  перешла в начало координат. Получим:
  $
    zeta'=(zeta-z)/(zeta overline(z)-1) quad "или" quad
    zeta=(zeta'-z)/(zeta' overline(z)-1).
  $
  При этом преобразовании функция $f(zeta)$ перейдет в функцию
  $ phi(zeta')=f((zeta'-z)/(zeta' overline(z)-1)), $
  #source(52)
  также однолистную в единичном круге $abs(zeta')<1$. Имеем:
  $ phi(0)=f(z), quad phi'(0)=-f'(z)(1-abs(z)^2), $
  $ phi''(0)=f''(z)(1-abs(z)^2)^2-2overline(z)f'(z)(1-abs(z)^2), dots, $
  откуда
  $
    phi(zeta')=f(z)-f'(z)(1-abs(z)^2)zeta'+ \
    +1/2[f''(z)(1-abs(z)^2)^2-2overline(z)f'(z)(1-abs(z)^2)]zeta'^2+dots,
  $
  или
  $
    psi(zeta')=(phi(zeta')-f(z))/(-f'(z)(1-abs(z)^2))
    =zeta'-1/2[(f''(z))/(f'(z))(1-abs(z)^2)-2overline(z)]zeta'^2+dots
  $

  Применяя к однолистной функции $psi(zeta')$
  теорему~@thm:second-univalent-coefficient, получим:
  #eq[$ 1/2 abs((f''(z))/(f'(z))(1-abs(z)^2)-2overline(z))<=2, $]
  <eq:univalent-local-second-coefficient>
  или #variant-eq([@eq:univalent-local-second-coefficient])[$
    abs(z (f''(z))/(f'(z))-(2r^2)/(1-r^2))<=(4r)/(1-r^2).
  $] <eq:univalent-pre-schwarzian-disk>
  Отсюда
  $
    -(4r)/(1-r^2)<=op("Re")[z (f''(z))/(f'(z))-(2r^2)/(1-r^2)]
    <=(4r)/(1-r^2),
  $
  $
    -(4r)/(1-r^2)<=op("Im")[z (f''(z))/(f'(z))-(2r^2)/(1-r^2)]
    <=(4r)/(1-r^2).
  $
  Замечая, что
  $
    z (f''(z))/(f'(z))=z (dif op("Ln") f'(z))/(dif z)
    =r[(partial ln abs(f'(z)))/(partial r)
      +i (partial op("Arg") f'(z))/(partial r)]
  $
  (см. т.~I, формула~@eq:derivative-polar-radial
  @ch:differentiability-elementary[второй] гл.), находим:
  $
    -(4r)/(1-r^2)<=r (partial ln abs(f'(z)))/(partial r)-(2r^2)/(1-r^2)
    <=(4r)/(1-r^2),
  $
  $ -(4r)/(1-r^2)<=r (partial op("Arg") f'(z))/(partial r)<=(4r)/(1-r^2), $
  т.~е. #eq[$
    (2r-4)/(1-r^2)<=(partial ln abs(f'(z)))/(partial r)
    <=(2r+4)/(1-r^2)
  $] <eq:univalent-logarithmic-radial-bound>
  и
  #eq[$ -4/(1-r^2)<=(partial op("Arg") f'(z))/(partial r)<=4/(1-r^2). $]
  <eq:univalent-argument-radial-bound>

  #source(53)
  Интегрирование соотношений~@eq:univalent-logarithmic-radial-bound по $r$ от
  $0$ до $r=abs(z)$ дает:
  $ ln (1-r)/(1+r)^3<=ln abs(f'(z))<=ln (1+r)/(1-r)^3, $
  или #eq[$
    (1-abs(z))/(1+abs(z))^3<=abs(f'(z))
    <=(1+abs(z))/(1-abs(z))^3.
  $] <eq:univalent-distortion-derived>

  Это и есть нужный результат.

  Знак равенства в правой или в левой части при каком-либо значении $z != 0$
  предполагает знак равенства в соответствующей части соотношений
  @eq:univalent-logarithmic-radial-bound для всех точек прямолинейного отрезка,
  соединяющего $0$ и $z$. Поэтому знак равенства в соответствующих точках должен
  иметь место и для соотношения @eq:univalent-local-second-coefficient. Полагая
  здесь $z=0$ и замечая, что $f'(0)=1$, найдем:
  $ abs(a_2)=1/2 abs(f''(0))=2, $
  откуда, по теореме~@thm:second-univalent-coefficient, следует, что
  $f(z)=z/(1-e^(i alpha)z)^2$.

  Для этой функции знаки равенства в соотношениях
  @eq:univalent-distortion-derived действительно достигаются. А именно:
  $ f'(z)=(1+e^(i alpha)z)/(1-e^(i alpha)z)^3, $
  и при $z=abs(z)e^(-i alpha)$ имеем:
  $ f'(z)=(1+abs(z))/(1-abs(z))^3, $
  а при $z=-abs(z)e^(-i alpha)$ имеем:
  $ f'(z)=(1-abs(z))/(1+abs(z))^3. $
]

Неравенства~@eq:univalent-argument-radial-bound, полученные при доказательстве,
позволяют оценить $op("Arg") f'(z)$, т.~е. угол, на который поворачиваются
касательные к кривым в результате отображения $w=f(z)$.

Интегрируя почленно соотношения~@eq:univalent-argument-radial-bound от $0$ до
$r=abs(z)$ и замечая, что $f'(0)=1$, найдем:
#eq[$ abs(op("Arg") f'(z))<=2ln (1+abs(z))/(1-abs(z)). $]
<eq:univalent-rotation-elementary>

Здесь $op("Arg") f'(z)$ обозначает ту ветвь многозначной функции в единичном
круге, которая обращается в нуль в точке $z=0$. Оценка эта — не наилучшая из
возможных. В окончательной форме оценка $op("Arg") f'(z)$ была получена иными,
более сложными средствами
#source(54)
Г.~М.~Голузиным. Она выражается следующими неравенствами: #eq[$
  abs(op("Arg") f'(z))<=cases(
    4arcsin abs(z) & "при" abs(z)<=1/sqrt(2),
    pi+ln (abs(z)^2)/(1-abs(z)^2) & "при" 1/sqrt(2)<=abs(z)<1.
  )
$] <eq:goluzin-rotation-bound>

#metadata(none) <thm:rotation-theorem>
Эти неравенства составляют содержание _теоремы вращения_ в теории однолистных
функций. Они являются точными в том смысле, что существуют однолистные функции
(отличные от $z/(1-e^(i alpha)z)^2$), для которых $abs(op("Arg") f'(z))$
принимает значения, сколь угодно близкие к значениям правых частей
соотношений~@eq:goluzin-rotation-bound в наперед заданной точке единичного
круга.
#idx("Вращения теоремы", target: <thm:rotation-theorem>)

Вернемся к полученным выше неравенствам~@eq:univalent-logarithmic-radial-bound с
тем, чтобы вывести из первого из них простое геометрическое свойство конформных
отображений. Замечая, что
$
  r (partial ln abs(f'(z)))/(partial r)=(partial op("Arg") f'(z))/(partial
  theta)
  =op("Re")[z (dif op("Ln") f'(z))/(dif z)]=op("Re")[z (f''(z))/(f'(z))]
$
(см. т.~I, формулы~@eq:derivative-polar-radial и~@eq:derivative-polar-angular
главы~@ch:differentiability-elementary[второй]), получаем из
@eq:univalent-logarithmic-radial-bound:
#eq[$ (partial op("Arg") f'(z))/(partial theta)>=(2r^2-4r)/(1-r^2). $]
<eq:univalent-argument-angular-bound>

Пусть $Gamma: w=f(r e^(i theta))$, $0<=theta<=2pi$, есть образ окружности
$gamma: abs(z)=r$ при отображении $w=f(z)$. Так как касательная к $gamma$ в
точке $z=r e^(i theta)$ наклонена к действительной оси под углом $theta+pi/2$,
то касательная к $Gamma$ в соответствующей точке $f(r e^(i theta))$ наклонена к
действительной оси под углом $phi=theta+pi/2+op("Arg") f'(r e^(i theta))$ и знак
производной $(partial phi)/(partial theta)=1+
(partial op("Arg") f'(r e^(i theta)))/(partial theta)$ определяет характер
изменения угла наклона касательной к $Gamma$ в точке $f(r e^(i theta))$,
описывающей $Gamma$ в положительном направлении (при возрастающем $theta$). В
частности, соотношение $(partial phi)/(partial theta)>0$, выполняющееся в
некотором интервале $theta'<theta<theta''$, означает, что соответствующая дуга
$Gamma$ обращена вогнутостью к точке $w=0$ (т.~е. выпукла со стороны внешности
$Gamma$), а соотношение $(partial phi)/(partial theta)<0$, — что эта дуга
обращена выпуклостью к точке $w=0$ (т.~е. вогнута извне). Но сведения о знаке
производной $(partial phi)/(partial theta)=1+
(partial op("Arg") f'(r e^(i theta)))/(partial theta)$ можно извлечь из
неравенства~@eq:univalent-argument-angular-bound. А
#source(55)
именно, находим:
$
  (partial phi)/(partial theta)>=(r^2-4r+1)/(1-r^2)
  =((r-2+sqrt(3))(r-2-sqrt(3)))/(1-r^2).
$
Отсюда вытекает, что $(partial phi)/(partial theta)>0$ при всех
$theta in [0,2pi]$, если $r<2-sqrt(3)="0,2679" dots (r>0)$, т.~е. что
_образ $Gamma$ каждой из окружностей $abs(z)=r<2-sqrt(3)$ есть выпуклая кривая
при любом конформном отображении вида_
$ f(z)=z+a_2 z^2+dots+a_n z^n+dots $
Для функции $f(z)=z/(1-e^(i alpha)z)^2$ имеем:
$ z (f''(z))/(f'(z))=(2(e^(i alpha)z)^2+4e^(i alpha)z)/(1-(e^(i alpha)z)^2); $
при $z=-r e^(-i alpha)$ это выражение принимает действительные значения
$(2r^2-4r)/(1-r^2)$, откуда следует, что
$
  (partial phi)/(partial theta)=1+(partial op("Arg") f'(z))/(partial theta)
  =1+op("Re")[z (f''(z))/(f'(z))]=(r^2-4r+1)/(1-r^2)= \
  =((r-2+sqrt(3))(r-2-sqrt(3)))/(1-r^2).
$
Очевидно, эти значения $(partial phi)/(partial theta)$ отрицательны, если
$r>2-sqrt(3) (r<1)$, т.~е. образы окружностей $abs(z)=r>2-sqrt(3) (r<1)$ при
отображении $w=z/(1-e^(i alpha)z)^2$ уже не являются выпуклыми кривыми.

#numbered-theorem[
  Функция
  $ f(z)=z+a_2 z^2+dots+a_n z^n+dots, $
  однолистная в единичном круге, удовлетворяет неравенствам:
  #eq[$ abs(z)/(1+abs(z))^2<=abs(f(z))<=abs(z)/(1-abs(z))^2. $]
  <eq:univalent-growth>
  Знаки равенства в этих соотношениях могут достигаться при $z != 0$ только для
  функции
  $ f(z)=z/(1-e^(i alpha)z)^2. $
] <thm:univalent-growth>

#proof[
  Интегрируя вдоль радиуса, соединяющего точки $0$ и $z$, обе части неравенства
  $ abs(f'(z))<=(1+abs(z))/(1-abs(z))^3, $
  #source(56)
  установленного в теореме~@thm:univalent-distortion, найдем:
  $
    abs(f(z))=abs(integral_0^z f'(z) dif z)
    <=integral_0^(abs(z)) abs(f'(z)) dif abs(z) \
    <=integral_0^(abs(z)) (1+abs(z))/(1-abs(z))^3 dif abs(z)
    =abs(z)/(1-abs(z))^2.
  $
  Это — второе из требуемых неравенств.

  Чтобы получить первое из этих неравенств, рассмотрим образ $Gamma$ окружности
  $abs(z)=r$ при отображении $w=f(z)$. $Gamma$ является замкнутой жордановой
  кривой плоскости $w$, заключающей внутри начало координат. Если $R>0$ есть
  расстояние от точки $w=0$ до кривой $Gamma$, то на $Gamma$ должна быть по
  крайней мере одна точка $w_1=f(z_1) (abs(z_1)=r)$ такая, что $abs(f(z_1))=R$.
  Отрезок $Delta$ прямой, соединяющий точки $0$ и $f(z_1)$, принадлежит образу
  единичного круга при отображении $w=f(z)$; поэтому прообраз $delta$ этого
  отрезка принадлежит единичному кругу. Имеем при $abs(z)=r$ (применяя первое из
  неравенств, установленных в теореме~@thm:univalent-distortion):
  $
    abs(f(z))>=R=abs(f(z_1))= \
    =integral_Delta abs(dif w)=integral_delta abs(f'(z))abs(dif z)
    =integral_delta abs(f'(z))abs((dif z)/(dif abs(z)))dif abs(z)>= \
    >=integral_0^(abs(z)) abs(f'(z))dif abs(z)
    >=integral_0^(abs(z)) (1-abs(z))/(1+abs(z))^3 dif abs(z)
    =abs(z)/(1+abs(z))^2.
  $

  Неравенства~@eq:univalent-growth доказаны. Очевидно, равенство в них может
  достигаться для некоторого $z != 0$ только тогда, когда оно имеет место в
  соответствующем неравенстве~@eq:univalent-distortion предыдущей теоремы.

  В этом случае, как мы знаем, $f(z)=z/(1-e^(i alpha)z)^2$.
]

#numbered-theorem[
  Площадь области $G$, на которую функция
  $ w=f(z)=z+a_2 z^2+dots+a_n z^n+dots $
  отображает единичный круг, имеет величину
  #eq[$ S=pi[1+2abs(a_2)^2+dots+n abs(a_n)^2+dots]>=pi. $]
  <eq:univalent-image-area>
  Она обращается в $pi$ только тогда, когда $f(z)=z$.
] <thm:univalent-image-area>

#proof[
  Пусть $Gamma_r$ есть образ окружности $abs(z)=r (<1)$; при рассматриваемом
  отображении $Gamma_r$ является замкнутой жордановой кривой, внутренность
  которой $G_r$ принадлежит области $G$. Поэтому, обозначая площадь области
  $G_r$ через $S_r$, имеем: $S_r<=S$.

  Убедимся в том, что любое ограниченное замкнутое множество $F subset G$ будет
  принадлежать $G_r$ при $r>r(F)$, т.~е. что области $G_r$
  #source(57)
  аппроксимируют $G$ изнутри. Пусть $brace(r_n)$ — последовательность
  возрастающих значений радиусов, сходящаяся к $1$. Допустим, вопреки
  утверждению, что для каждого $n$ существует точка $w_n in F$, не принадлежащая
  $G_(r_n)$. Последовательность $brace(w_n)$ обладает предельной точкой $w_0$,
  принадлежащей $F$ и, следовательно, содержащейся в области $G$. Ее прообраз
  $z_0$ лежит в единичном круге, и вместе с некоторой своей окрестностью $U_0$
  принадлежит всем кругам $abs(z)<r_n$ при $n>N$. Поэтому $f(U_0)$ принадлежит
  всем областям $G_(r_n)$ при $n>N$. Но точка $w_0$ содержится в $f(U_0)$ вместе
  с некоторой своей окрестностью, а в последней должны находиться точки $w_n$ со
  сколь угодно высокими номерами. Отсюда вытекает, что существуют точки $w_n$,
  принадлежащие соответствующим областям $G_(r_n)$, что противоречит определению
  этих точек. Из найденного противоречия следует, что множество $F$ лежит в
  одной из областей $G_(r_(n_0))$ (и во всех следующих за ней). Если мы (как это
  обычно делается) определим площадь $S$ области $G$ (внутреннюю) как верхнюю
  грань сумм площадей квадратов, содержащихся в области $G$ вместе со своими
  контурами и принадлежащих произвольно мелким разбиениям плоскости на квадраты,
  то из доказанного свойства области $G_r$ будет следовать, что
  $ lim S_r>=S. $
  В самом деле, для любого конечного множества упомянутых квадратов одного и
  того же разбиения можно найти такое число $r_0<1$, что при $r>r_0$ области
  $G_r$ будут содержать внутри эти квадраты.

  Сопоставляя неравенства, найденные для $S$, получаем:
  $ S=lim_(r -> 1-) S_r. $

  Но для площадей $S_r$ имеем выражения:
  $
    S_r=integral integral_(abs(z)<=r)
    mat(
      delim: "|", (partial u)/(partial x) ",", (partial u)/(partial y);
      (partial v)/(partial x) ",", (partial v)/(partial y)
    ) dif x dif y
    =integral integral_(abs(z)<=r) abs(f'(z))^2 r dif r dif theta
  $
  (так как, в силу уравнений Даламбера — Эйлера,
  $
    (partial u)/(partial x) (partial v)/(partial y)
    -(partial u)/(partial y) (partial v)/(partial x)
    =((partial u)/(partial x))^2+((partial v)/(partial x))^2=abs(f'(z))^2).
  $
  Заменив $f'(z)$ разложением в ряд
  $ f'(z)=f'(r e^(i theta))=1+sum_(k=2)^infinity k a_k r^(k-1)e^(i(k-1)theta), $
  #source(58)
  найдем
  $
    S_r=integral_0^r integral_0^(2pi)
    [1+sum_(k=2)^infinity k a_k r^(k-1)e^(i(k-1)theta)] times \
    times [1+sum_(k=2)^infinity k overline(a)_k r^(k-1)e^(-i(k-1)theta)]
    r dif r dif theta= \
    =integral_0^r 2pi [r+sum_(k=2)^infinity k^2 abs(a_k)^2 r^(2k-1)]dif r
    =pi[r^2+sum_(k=2)^infinity k abs(a_k)^2 r^(2k)].
  $
  Убедимся, наконец, в том, что
  $ lim_(r -> 1) S_r=pi[1+sum_(k=2)^infinity k abs(a_k)^2]. $

  Это утверждение следует из @thm:abel-boundary-limit[второй теоремы Абеля]
  (т.~I, п.~@pt:power-series-boundary-convergence
  гл.~@ch:integrals-power-series[третьей]), примененной к степенному ряду:
  $ pi[z^2+2abs(a_2)^2z^4+dots+n abs(a_n)^2z^(2n)+dots], $
  если предположить, что этот ряд сходится при $z=1$. Если же он расходится,
  т.~е. если $pi[1+sum_(k=2)^infinity k abs(a_k)^2]=infinity$, то для сколь
  угодно большого $A>0$ имеем: $pi[1+sum_(k=2)^n k abs(a_k)^2]>A$ при $n>N(A)$;
  поэтому и $pi[r^2+sum_(k=2)^n k abs(a_k)^2r^(2k)]>A$ при фиксированном $n$ и
  всех $r$, достаточно близких к $1$. Отсюда вытекает, что
  $ S_r=pi[r^2+sum_(k=2)^infinity k abs(a_k)^2r^(2k)]>A $
  при всех $r$, достаточно близких к $1$, т.~е. $lim_(r -> 1) S_r=infinity$.

  Следовательно, во всех случаях конечная или бесконечная площади области $G$
  выражаются формулой
  $ S=pi(1+2abs(a_2)^2+dots+n abs(a_n)^2+dots)>=pi. $
  В случае равенства
  $ S=pi $
  мы должны иметь:
  $ a_2=dots=a_n=dots=0, $
  т.~е.
  $ f(z)=z. $
]

#source(59)
Итак, _при конформных отображениях круга $abs(z)<1$ посредством функции_
$ f(z)=z+a_2 z^2+dots+a_n z^n+dots $
_во всех случаях получаем область с большей чем у круга площадью; исключение
составляет лишь единственный случай тождественного отображения_. Разумеется,
этот результат немедленно распространяется на конформные отображения круга с
любым центром и радиусом, при условии, что производная отображения в центре
круга равна единице.

Пусть $G$ — произвольная односвязная область конечной плоскости с границей,
содержащей более одной точки, и $z=phi(w)$ — функция, конформно отображающая $G$
на круг $K$ с центром в начале координат так, что при этом $phi(w_0)=0$ и
$phi'(w_0)=1 (w_0 in G)$; радиус $K$, равный $R_(w_0)$, есть конформный радиус
области $G$ относительно точки $w_0$ (п.~@def:conformal-radius). Обозначим через
$d_(w_0)$ расстояние от точки $w_0$ до границы области $G$. Площадь образа круга
$abs(w-w_0)<d_(w_0)$, с одной стороны, должна быть не меньше, чем площадь
$pi d_(w_0)^2$ этого круга, а с другой — не больше, чем площадь $pi R_(w_0)^2$
всего круга $K$. Поэтому
$ R_(w_0)>=d_(w_0). $
Применяя к рассматриваемому отображению теорему~@thm:koebe-quarter-disk, в
условии которой следует единичный круг заменить кругом $abs(z)<R_(w_0)$ и точку
$w=0$ — точкой $w_0$, найдем, что область $G$ содержит круг с центром $w_0$
радиуса $(R_(w_0))/4$. Поэтому
$ d_(w_0)>=(R_(w_0))/4. $
Итак, конформный радиус $R_(w_0)$ связан с расстоянием $d_(w_0)$ неравенствами
$ 4d_(w_0)>=R_(w_0)>=d_(w_0). $
В частности, $R_(w_0)$ стремится к нулю, если $d_(w_0)$ стремится к нулю.

#lemma[
  Если $f(z)=z+a_2 z^2+dots+a_n z^n+dots$ — функция, однолистная в единичном
  круге, то #eq[$
    1/(2pi) integral_0^(2pi) abs(f(r e^(i theta)))dif theta
    <=r/(1-r) quad "при" r<1.
  $] <eq:univalent-integral-mean>
] <lem:univalent-integral-mean>

#proof[
  Введем нечетную однолистную функцию $chi(z)$, использованную при
  доказательстве теоремы~@thm:second-univalent-coefficient:
  $ chi(z)=sqrt(f(z^2))=z+b_3 z^3+b_5 z^5+dots $
  #source(60)
  Эта функция конформно отображает каждый круг $abs(z)<=r<1$ на область $D_r$ с
  площадью
  $ Sigma_r=pi[r^2+3abs(b_3)^2r^6+5abs(b_5)^2r^10+dots] $
  (см. доказательство предыдущей теоремы).

  Обозначим $max_(abs(z)<=r) abs(chi(z))$ через $mu(r)$. Тогда будем иметь:
  $ pi[mu(r)]^2>=Sigma_r=pi[r^2+3abs(b_3)^2r^6+5abs(b_5)^2r^10+dots]. $
  Но
  $
    [mu(r)]^2=max_(abs(z)<=r) abs(chi(z))^2=max_(abs(z)<=r) abs(f(z^2))
    =max_(abs(z)<=r^2) abs(f(z))<=r^2/(1-r^2)^2
  $
  (по теореме~@thm:univalent-growth). Поэтому
  $ pi[r^2+3abs(b_3)^2r^6+5abs(b_5)^2r^10+dots]<=(pi r^2)/(1-r^2)^2, $
  откуда
  $ r+3abs(b_3)^2r^5+5abs(b_5)^2r^9+dots<=r/(1-r^2)^2 $
  или, интегрируя от $0$ до $r<1$:
  $ r^2+abs(b_3)^2r^6+abs(b_5)^2r^10+dots<=r^2/(1-r^2). $
  Левая часть этого соотношения равна интегралу
  $ 1/(2pi) integral_0^(2pi) abs(chi(r e^(i theta)))^2 dif theta $
  (см. т.~I, п.~@pt:power-series-fourier
  гл.~@ch:integrals-power-series[третьей]). Имеем:
  $
    1/(2pi) integral_0^(2pi) abs(chi(r e^(i theta)))^2 dif theta
    =1/(2pi) integral_0^(2pi) abs(f(r^2 e^(2i theta)))dif theta.
  $
  Заменяя в последнем интеграле $2theta$ на $theta'$, получим:
  $
    1/(2pi) integral_0^(2pi) abs(f(r^2 e^(2i theta)))dif theta
    =1/(4pi) integral_0^(4pi) abs(f(r^2 e^(i theta')))dif theta'.
  $
  Но, в силу периодичности $f(r^2 e^(i theta'))$, рассматриваемой как функция от
  $theta'$
  $
    integral_(2pi)^(4pi) abs(f(r^2 e^(i theta')))dif theta'
    =integral_0^(2pi) abs(f(r^2 e^(i theta')))dif theta'.
  $
  #source(61)
  Отсюда
  $
    1/(2pi) integral_0^(2pi) abs(chi(r e^(i theta)))^2 dif theta
    =1/(2pi) integral_0^(2pi) abs(f(r^2 e^(i theta')))dif theta'.
  $
  Итак,
  $
    1/(2pi) integral_0^(2pi) abs(f(r^2 e^(i theta')))dif theta'
    <=r^2/(1-r^2).
  $
  Наконец, заменяя $r^2$ на $r'$, будем иметь:
  $
    1/(2pi) integral_0^(2pi) abs(f(r' e^(i theta')))dif theta'
    <=r'/(1-r'), quad 0<r'<1,
  $
  что и требовалось доказать.
]

#numbered-theorem[
  Если
  $ f(z)=z+a_2 z^2+dots+a_n z^n+dots $
  — функция, однолистная в единичном круге, то для любого $n$ имеем неравенство
  $ abs(a_n)<e n. $
] <thm:univalent-linear-coefficient-bound>

#proof[
  Имеем:
  $ a_n=1/(2pi i) integral_(abs(z)=r) (f(z)dif z)/z^(n+1) quad (r<1). $
  Отсюда, в силу леммы:
  $
    abs(a_n)<=1/r^n 1/(2pi) integral_0^(2pi) abs(f(r e^(i theta)))dif theta
    <=1/r^n r/(1-r)=1/r^(n-1) 1/(1-r).
  $
  Полагая здесь $r=1-1/n$, получим:
  $ abs(a_n)<=1/(1-1/n)^(n-1) n=(1+1/(n-1))^(n-1)dot n<e n, $
  что и требовалось доказать.
]

Этот результат далеко не является окончательным. Для коэффициентов $abs(a_3)$ и
$abs(a_4)$ может быть получена оценка, уже не допускающая улучшений:
$ abs(a_3)<=3, quad abs(a_4)<=4. $
Для остальных коэффициентов наилучшая из известных до сих пор оценок получена
И.~М.~Милиным, а именно:
$ abs(a_n)<"1,243" n. $

#source(62)
#metadata(none) <def:bieberbach-conjecture>
Существует гипотеза (Л.~Бибербах)#ed-note[
  Гипотеза доказана Л.~де Бранжем; доказательство опубликовано в 1985~г.
  См.~@bib:deBranges1985.
], что при всех $n$ справедливы неравенства
$ abs(a_n)<=n. $
#idx("Бибербаха гипотеза", target: <def:bieberbach-conjecture>)
Если это верно, то среди однолистных функций вида $f(z)=z+a_2 z^2+dots$
наибольшими по модулю коэффициентами обладает функция
$
  z/(1-e^(i alpha)z)^2=z+2e^(i alpha)z^2+3e^(2i alpha)z^3+dots
  +n e^((n-1)i alpha)z^n+dots
$
В.~Хейман доказал, что для каждой однолистной функции $f(z)$, отличной от
вышеприведенной, существует $lim_(n -> infinity) abs(a_n)/n=alpha_f<1$. Поэтому
для каждой такой функции и при всех $n$ достаточно больших выполняются
неравенства:
$ abs(a_n)<=n quad (n>N_f). $
Для дальнейшего изучения теории однолистных функций см. #bib-description(
  "Goluzin1966",
)\; #bib-description("Jenkins1962") и #bib-description("Hayman1958").
