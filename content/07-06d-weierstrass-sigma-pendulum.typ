#import "main-defs.typ": aroot, defined-term, ed-note, eq, idx
#import "main-defs.typ": point, source, variant-eq
#import "statements.typ": numbered-theorem
#import "bibliography-style.typ": bib-description
#import "diagrams/07-06d-spherical-pendulum.typ": pendulum-coordinates
#import "diagrams/07-06d-pendulum-trajectory.typ": pendulum-trajectory

#source(375)
#point() <pt:weierstrass-zeta-sigma-functions>
Если сравнивать двояко-периодические функции с просто-периодическими, то в
качестве аналога функции $℘(z)$, имеющей двойной полюс в каждом из периодов
$Omega=2 m omega_1+2 n omega_3$ с главной частью $1/(z-Omega)^2$, можно назвать
функцию $csc^2 z$, также имеющую двойной полюс в каждом из своих периодов
$omega=n pi$ с главной частью $1/(z-omega)^2$. Среди тригонометрических функций
имеются и более простые, чем $csc^2 z$, тесно связанные с этой функцией, а
именно $op("ctg") z$, с простыми полюсами в каждом из периодов $omega$ и
соответствующими главными частями $1/(z-omega)$, и $sin z$, с простыми нулями в
каждом из периодов. Что касается связей этих функций
#source(376)
с $csc^2 z$, то, оставляя в стороне алгебраические связи, очевидно, имеем:
$
  (op("ctg") z)'=-csc^2 z quad "и" quad
  (op("Ln") sin z)'=op("ctg") z.
$
Среди эллиптических функций не может существовать ни функций с простыми полюсами
в периодах (и не имеющих никаких других полюсов), ни целых функций. Однако,
отбрасывая требования эллиптичности, можно построить функции, которые будут
связаны с $℘(z)$ совершенно так же, как $op("ctg") z$ и $sin z$ связаны с
$csc^2 z$. К определению и анализу таких аналогов $op("ctg") z$ и $sin z$,
играющих важную роль во всех выкладках с эллиптическими функциями, мы и перейдем
сейчас.

Аналогом $op("ctg") z$ служит функция $zeta(z)$ (#defined-term[#metadata(
    none,
  )<def:weierstrass-zeta-function>дзета-функция Вейерштрасса]#footnote[Ее не
  следует смешивать с другой дзета-функцией, играющей важную роль в теории чисел
  и определяемой посредством ряда Дирихле: $zeta(z)=sum_1^infinity 1/n^z$ (ряд
  сходится в полуплоскости $op("Re") z>1$). Последнюю функцию ввел в науку
  Эйлер; однако, по традиции, эта функция обычно называется
  #defined-term[#metadata(none)<def:riemann-zeta-function>дзета-функцией
    Римана].
  #idx("Дзета-функция", "Римана", target: <def:riemann-zeta-function>)
  #idx("Римана дзета-функция", target: <def:riemann-zeta-function>)
]), определяемая следующими условиями: #eq[$
  [zeta(z)]'=-℘(z) quad "и" quad
  lim_(z->0) lr([zeta(z)-1/z])=0.
$] <eq:weierstrass-zeta-normalization>
#idx("Вейерштрасса", "дзета-функция", target: <def:weierstrass-zeta-function>)
#idx("Дзета-функция", "Вейерштрасса", target: <def:weierstrass-zeta-function>)
Эту функцию можно представить в следующем виде:
$ zeta(z)-1/z=-integral_0^z lr([℘(z)-1/z^2]) dif z, $
где интегрирование ведется вдоль любой спрямляемой кривой, не проходящей через
точки $Omega!=0$. Подставляя вместо $℘(z)$ ее разложение на простейшие дроби и
почленно интегрируя, получим:
$
  zeta(z)-1/z=-integral_0^z sum'
  lr([1/(z-Omega)^2-1/Omega^2]) dif z
  \ =sum' lr([1/(z-Omega)+1/Omega+z/Omega^2]),
$
т. е. #eq[$
  zeta(z)=1/z+sum' lr([1/(z-Omega)+1/Omega+z/Omega^2]).
$] <eq:weierstrass-zeta-series>
Функция $zeta(z)$ является мероморфной с простыми полюсами в точках $z=Omega$ и
соответствующими главными частями $1/(z-Omega)$.

Легко видеть, что $zeta(z)$ — нечетная функция. В самом деле,
$
  [zeta(z)+zeta(-z)]'
  =zeta' lr((z))-zeta' lr((-z))=-℘(z)+℘(-z)=0
$
#source(377)
и, следовательно,
$ zeta(z)+zeta(-z) equiv C, $
или
$ lr([zeta(z)-1/z])+lr([zeta(-z)+1/z]) equiv C. $
При $z->0$ в левой части получим $0$; следовательно, $C=0$ и #eq[$
  zeta(-z)=-zeta(z).
$] <eq:weierstrass-zeta-oddness>
Заметим далее, что
$
  [zeta(z+2 omega_j)-zeta(z)]'
  =zeta' lr((z+2 omega_j))-zeta' lr((z))
  \ =℘(z)-℘(z+2 omega_j)=0,
$
поэтому #eq[$
  zeta(z+2 omega_j)-zeta(z) equiv 2 eta_j quad (j=1,2,3),
$] <eq:weierstrass-zeta-quasiperiods>
т. е. функция $zeta(z)$ изменяется на аддитивное постоянное $2 eta_j$, когда $z$
изменяется на $2 omega_j$. Между величинами $2 omega_j$ и $2 eta_j$ существуют
весьма простые соотношения. Чтобы вывести их, будем интегрировать функцию
$zeta(z)$ вдоль контура $gamma$ параллелограмма с вершинами
$-omega_2,omega_1-omega_3,omega_2,-omega_1+omega_3$. Так как внутри этого
параллелограмма $zeta(z)$ имеет единственный полюс $z=0$ с вычетом, равным $1$,
то
$ integral_gamma zeta(z) dif z=2 pi i. $

С другой стороны, тот же интеграл можно представить в виде суммы двух разностей
интегралов, распространенных на пары противоположных сторон параллелограмма:
$
  lr(
    [integral_0^1 zeta(-omega_1-omega_3+2 t omega_1) 2 omega_1 dif t
      -integral_0^1 zeta(-omega_1+omega_3+2 t omega_1) 2 omega_1 dif t]
  )
  \ +lr(
    [integral_0^1 zeta(omega_1-omega_3+2 t omega_3) 2 omega_3 dif t
      -integral_0^1 zeta(-omega_1-omega_3+2 t omega_3) 2 omega_3 dif t]
  ).
$
Это в силу @eq:weierstrass-zeta-quasiperiods можно представить в виде
$ -4 omega_1 eta_3+4 omega_3 eta_1, $
откуда #eq[$
  2 omega_3 eta_1-2 omega_1 eta_3=pi i.
$] <eq:legendre-relation>
Замечая, что $2 omega_2=2 omega_1+2 omega_3$ и
$
  2 eta_2=zeta(z+2 omega_2)-zeta(z)
  \ =[zeta(z+2 omega_1+2 omega_3)-zeta(z+2 omega_3)]
  +[zeta(z+2 omega_3)-zeta(z)]=2 eta_1+2 eta_3,
$
#source(378)
получаем из @eq:legendre-relation следующие соотношения: #variant-eq(
  [@eq:legendre-relation],
)[$
  2 omega_1 eta_2-2 omega_2 eta_1=-pi i, quad
  2 omega_2 eta_3-2 omega_3 eta_2=-pi i.
$] <eq:legendre-cyclic-relations>
Равенства @eq:legendre-relation и @eq:legendre-cyclic-relations называются
#defined-term[#metadata(none)<def:legendre-relations>соотношениями Лежандра].
#idx("Лежандра соотношения", target: <def:legendre-relations>)

Построим теперь функцию, являющуюся аналогом $sin z$. Эта функция, обозначаемая
через $sigma(z)$ (#defined-term[#metadata(
    none,
  )<def:weierstrass-sigma-function>сигма-функция]), определяется следующим
образом: #eq[$
  frac(dif op("Ln") sigma(z), dif z)
  =frac(sigma' lr((z)), sigma(z))=zeta(z) quad "и" quad
  lim_(z->0) frac(sigma(z), z)=1.
$] <eq:weierstrass-sigma-normalization>
#idx("Сигма-функция", target: <def:weierstrass-sigma-function>)
Для нее имеем:
$
  op("Ln") frac(sigma(z), z)
  =integral_0^z lr([zeta(z)-1/z]) dif z
  \ =sum' lr([op("Ln") lr((1-z/Omega))+z/Omega+z^2/(2 Omega^2)]),
$
откуда #eq[$
  sigma(z)=z exp lr({integral_0^z lr([zeta(z)-1/z]) dif z})
  \ =z product' lr((1-z/Omega)) e^(z/Omega+z^2/(2 Omega^2)).
$] <eq:weierstrass-sigma-product>
Мы получили бесконечное произведение, распространенное на все $Omega!=0$. Из
этого представления видно, что $sigma(z)$ — целая функция с простыми нулями в
точках $Omega=2 n omega_1+2 m omega_3$. Порядок ее равен $2$, так как показатель
сходимости последовательности ее нулей равен $2$ (см. п.
@pt:weierstrass-elliptic-function).

Заметим, что
$
  sigma(-z)=-z exp lr({integral_0^(-z) lr([zeta(z)-1/z]) dif z})
  \ =-z exp lr({integral_0^z lr([zeta(z)-1/z]) dif z})
$
(мы воспользовались здесь тем, что $zeta(z)$ — нечетная функция); поэтому #eq[$
  sigma(-z)=-sigma(z),
$] <eq:weierstrass-sigma-oddness>
т. е. $sigma(z)$ — нечетная функция.

Из формул @eq:weierstrass-sigma-normalization и
@eq:weierstrass-zeta-quasiperiods выводим:
$
  frac(sigma' lr((z+2 omega_j)), sigma(z+2 omega_j))
  -frac(sigma' lr((z)), sigma(z))=2 eta_j quad (j=1,2,3),
$
откуда, интегрируя:
$ op("Ln") frac(sigma(z+2 omega_j), sigma(z))=2 eta_j z+c_j, $
или
$ sigma(z+2 omega_j)=sigma(z)e^(2 eta_j z+c_j). $
#source(379)
Положим здесь $z=-omega_j$ и воспользуемся нечетностью функции $sigma(z)$;
получим:
$ -1=e^(-2 eta_j omega_j+c_j). $
Следовательно, #eq[$
  sigma(z+2 omega_j)=-sigma(z)e^(2 eta_j lr((z+omega_j))) quad (j=1,2,3).
$] <eq:weierstrass-sigma-quasiperiods>
Таким образом, функция $sigma(z)$ приобретает показательный множитель
$exp[pi i+2 eta_j lr((z+omega_j))]$, когда $z$ изменяется на $2 omega_j$.

#point() <pt:elliptic-sigma-zeta-representations>
С помощью сигма- и дзета-функций можно представить в конечном виде любую
эллиптическую функцию. Мы будем рассматривать здесь эллиптические функции с
основными периодами $2 omega_1$ и $2 omega_3$ и функции $zeta(z)$ и $sigma(z)$,
построенные, отправляясь от этих основных периодов.

#numbered-theorem[
  Пусть $f(z)$ — эллиптическая функция порядка $n$, а $alpha_1,...,alpha_n$ и
  $beta_1,...,beta_n$ соответственно — ее нули и полюсы (выписанные сообразно с
  их кратностью), принадлежащие основному параллелограмму периодов. Тогда #eq[$
    f(z)=C frac(
      sigma(z-alpha_1)...sigma(z-alpha_n),
      sigma(z-beta_1)...sigma(z-beta'_n)
    ),
  $] <eq:elliptic-sigma-quotient>
  где $C$ — постоянная и
  $beta'_n=(alpha_1+...+alpha_n)-(beta_1+...+beta_(n-1))$.
] <thm:elliptic-sigma-quotient>

Доказательство. Из того, что $sigma(z)$ имеет простые нули во всех точках
$Omega=2 n omega_1+2 m omega_3$, вытекает, что $sigma(z-c)$ имеет по одному
простому нулю в каждом параллелограмме периодов, а именно, в точке $c$ основного
параллелограмма и во всех точках, конгруентных с ней. Отсюда следует, что
$
  phi(z)=frac(
    sigma(z-alpha_1)...sigma(z-alpha_n),
    sigma(z-beta_1)...sigma(z-beta'_n)
  )
$
есть мероморфная функция, имеющая в каждом параллелограмме периодов функции
$f(z)$ по $n$ нулей и $n$ полюсов, конгруентных с нулями и полюсами функции
$f(z)$ из основного параллелограмма. Заметим, что
$beta'_n-beta_n=(alpha_1+...+alpha_n)-(beta_1+...+beta_n)$ является одним из
периодов функции $f(z)$ в силу теоремы @thm:elliptic-value-sum-congruence п.
@pt:elliptic-basic-properties и, следовательно, $beta'_n$ конгруентно с
$beta_n$. Отсюда следует, что нули и полюсы функции $phi(z)$ совпадают с нулями
и полюсами функции $f(z)$ в каждом параллелограмме периодов.

Убедимся теперь в том, что $phi(z)$ есть двояко-периодическая, а следовательно,
и эллиптическая функция. В самом деле, по формулам
@eq:weierstrass-sigma-quasiperiods
$
  phi(z+2 omega_j)=exp lr(
    {2 eta_j lr(
        [(z-alpha_1+omega_j)+...
          +(z-alpha_n+omega_j)
          \ -(z-beta_1+omega_j)-...-(z-beta'_n+omega_j)]
      )}
  ) phi(z)
  \ =exp lr(
    {2 eta_j[(beta_1+...+beta'_n)
        -(alpha_1+...+alpha_n)]}
  ) phi(z)=phi(z)
  quad (j=1,2,3).
$
#source(380)
Следовательно, частное $f(z):phi(z)$ является эллиптической функцией без нулей и
полюсов, т. е. константой $C$. Формула @eq:elliptic-sigma-quotient доказана.

Из доказательства теоремы следует, что точки $alpha_1,...,alpha_n$ и
$beta_1,...,beta'_n$ можно заменить любыми другими конгруентными точками, лишь
бы выполнялись соотношения равенства между суммой рассматриваемых нулей и суммой
полюсов.

#numbered-theorem[
  Пусть $f(z)$ — эллиптическая функция, полюсами которой в основном
  параллелограмме периодов являются точки $b_1,...,b_r$ с кратностями
  $kappa.alt_1,...,kappa.alt_r$ и соответствующими главными частями:
  $
    g_k lr((z))=frac(A_1^((k)), z-b_k)+...
    +frac(A_(kappa.alt_k)^((k)), (z-b_k)^(kappa.alt_k)).
  $
  Тогда #eq[$
    f(z)=C+sum_(k=1)^r lr(
      {A_1^((k))zeta(z-b_k)
        -frac(A_2^((k)), 1!)zeta' lr((z-b_k))
        \ +frac(A_3^((k)), 2!)zeta'' lr((z-b_k))-...
        +(-1)^(kappa.alt_k-1)
        frac(A_(kappa.alt_k)^((k)), (kappa.alt_k-1)!)
        zeta^((kappa.alt_k-1)) lr((z-b_k))}
    ),
  $] <eq:elliptic-zeta-principal-parts>
  где $C$ — постоянная.
] <thm:elliptic-zeta-principal-parts>

Заметим, что $zeta' lr((z-b_k))=-℘(z-b_k)$ и вообще
$zeta^((j)) lr((z-b_k))=-℘^((j-1)) lr((z-b_k))$.

Доказательство. Очевидно, $zeta(z-b)$ имеет простые полюсы во всех точках
$b+Omega$ с главными частями $1/(z-(b+Omega))$, а $zeta^((j)) lr((z-b))$ имеет
$(j+1)$-кратные полюсы во всех точках $b+Omega$ с главными частями
$(-1)^j frac(j!, [z-(b+Omega)]^(j+1))$. Поэтому сумма в правой части формулы
@eq:elliptic-zeta-principal-parts представляет мероморфную функцию $phi(z)$, для
которой полюсы, их кратности и главные части совпадают с полюсами, кратностями и
главными частями функции $f(z)$. Покажем, что $phi(z)$ — эллиптическая функция с
периодами $2 omega_1$ и $2 omega_3$. В самом деле, в силу формулы
@eq:weierstrass-zeta-quasiperiods имеем:
$
  phi(z+2 omega_j)-phi(z)
  =sum_(k=1)^r A_1^((k))[zeta(z+2 omega_j-b_k)-zeta(z-b_k)]
  \ =2 eta_j dot sum_(k=1)^r A_1^((k)).
$
Но $sum_(k=1)^r A_1^((k))$ есть сумма вычетов эллиптической функции $f(z)$
относительно всех ее полюсов, принадлежащих основному параллелограмму
#source(381)
периодов. Поэтому $sum_(k=1)^r A_1^k=0$ (теорема @thm:elliptic-residue-sum п.
@pt:elliptic-basic-properties) и, следовательно,
$ phi(z+2 omega_j)-phi(z)=0 quad (j=1,2,3), $
т. е. $phi(z)$ — эллиптическая функция. Итак $f(z)-phi(z)$ есть эллиптическая
функция, не имеющая полюсов, т. е.
$ f(z)-phi(z) equiv C, $
чем и заканчивается доказательство формулы @eq:elliptic-zeta-principal-parts.

Если проводить аналогию с теорией рациональных функций, то функцию $sigma(z)$
можно сравнить с $z$, а функцию $zeta(z)$ — с $1/z$. Тогда теореме
@thm:elliptic-sigma-quotient этого пункта будет точно соответствовать теорема о
возможности представить рациональную функцию порядка $n$ с конечными нулями
$alpha_k$ и полюсами $beta_k$ $(k=1,2,...,n)$ в виде отношения двух многочленов,
разложенных на линейные множители:
$ f(z)=C frac((z-alpha_1)...(z-alpha_n), (z-beta_1)...(z-beta_n)), $
а теореме @thm:elliptic-zeta-principal-parts — разложение рациональной функции
на простейшие дроби:
$
  f(z)=C+sum_1^r lr(
    [frac(A_1^((k)), z-b_k)
      +frac(A_2^((k)), (z-b_k)^2)+...
      +frac(A_(kappa.alt_k)^((k)), (z-b_k)^(kappa.alt_k))]
  ).
$

Предлагаем читателю построить аналогичные представления для тригонометрических
функций, где вместо $sigma(z)$ следует взять $sin z$, вместо $zeta(z)$ взять
$op("ctg") z$ и, наконец, вместо параллелограмма периодов — полосу периодов. При
этом нули и полюсы тригонометрической функции нужно брать принадлежащими
какой-либо полосе периодов, например $-pi<=x<pi$.

В виде приложения теорем этого пункта рассмотрим задачу вычисления
эллиптического интеграла
$ integral R(t,sqrt(4 t^3-g_2 t-g_3)) dif t, $
где $R(t,tau)$ — рациональная функция и $Delta=g_2^3-27 g_3^2!=0$. Для того
чтобы иметь право ссылаться на результаты п. @pt:elliptic-integral-inversion об
обращении эллиптических интегралов, мы предположим еще, что числа $g_2$ и $g_3$
действительны, что и представляет наиболее важный для приложений случай. В силу
п. @pt:elliptic-integral-inversion существует эллиптическая функция $℘(z)$,
удовлетворяющая уравнению
$ [℘' lr((z))]^2=4 ℘^3(z)-g_2 ℘(z)-g_3. $
#source(382)
Полагая $t$ под знаком интеграла равным $℘(z)$, мы можем заменить
$sqrt(4 t^3-g_2 t-g_3)$ через $℘' lr((z))$ и, следовательно, получим интеграл
$ integral R[℘(z),℘' lr((z))] ℘' lr((z)) dif z. $

Но $R[℘(z),℘' lr((z))] ℘' lr((z))=f(z)$ есть некоторая эллиптическая функция.
Выражая ее по формуле @eq:elliptic-zeta-principal-parts и интегрируя, получим:
$
  integral f(z) dif z=C_0+C z+sum_(k=1)^r lr(
    {
      A_1^((k))integral zeta(z-b_k) dif z
      -frac(A_2^((k)), 1!)zeta(z-b_k)+...
      \ +(-1)^(kappa.alt_k-1)
      frac(A_(kappa.alt_k)^((k)), (kappa.alt_k-1)!)
      zeta^((kappa.alt_k-2)) lr((z-b_k))}
  ).
$
Для вычисления интегралов $integral zeta(z-b_k) dif z$ заменяем $zeta(z-b_k)$
через $frac(dif, dif z) op("Ln") sigma(z-b_k)$. Окончательно находим:
$
  integral f(z) dif z=C_0+C z+sum_(k=1)^r lr(
    {
      A_1^((k))op("Ln") sigma(z-b_k)
      -frac(A_2^((k)), 1!)zeta(z-b_k)+...
      \ +(-1)^(kappa.alt_k-1)
      frac(A_(kappa.alt_k)^((k)), (kappa.alt_k-1)!)
      zeta^((kappa.alt_k-2)) lr((z-b_k))}
  ).
$
Это и есть результат интегрирования, к которому, чтобы вернуться к
первоначальному переменному, следует присоединить еще соотношение
$
  t=℘(z) quad "или" quad
  z=integral_infinity^t frac(dif tau, sqrt(4 tau^3-g_2 tau-g_3)).
$

#point() <pt:weierstrass-addition-formulas>
Из теорем предыдущего пункта можно вывести многочисленные тождества теории
эллиптических функций. Укажем лишь важнейшие из них.

Пусть $frak(z)$ — комплексное число, не являющееся периодом для $℘(z)$.
Рассмотрим разность:
$ f(z)=℘(z)-℘(frak(z)). $
Это — эллиптическая функция второго порядка. Ее нулями являются точки
$frak(z),-frak(z)$ и все точки, конгруентные с указанными. Если
$frak(z)-(-frak(z))=2 frak(z)$ не есть период (т. е. если $frak(z)$ не есть
полупериод), то $frak(z)$ и $-frak(z)$ не конгруентны между собой и,
следовательно, любой нуль функции $f(z)$ конгруентен с $frak(z)$ или $-frak(z)$.
Если же $2 frak(z)$ есть период, то $frak(z)$ есть полупериод, не являющийся
периодом. Отсюда
#source(383)
следует, что $℘' lr((frak(z)))=0$, т. е. $frak(z)$ есть двойной нуль функции
$f(z)$ и снова каждый нуль функции $f(z)$ конгруентен с $frak(z)$ и $-frak(z)$.
Замечая, что $f(z)$ имеет двойной полюс в начале координат, воспользуемся
теоремой @thm:elliptic-sigma-quotient п.
@pt:elliptic-sigma-zeta-representations. Положим $alpha_1=frak(z)$,
$alpha_2=-frak(z)$, $beta_1=0$, $beta'_2=0$. Очевидно, условие
$beta'_2=(alpha_1+alpha_2)-beta_1$ здесь выполнено. Будем иметь:
$
  ℘(z)-℘(frak(z))=C frac(sigma(z-frak(z))sigma(z+frak(z)), sigma^2(z)),
$
откуда, умножая на $z^2$ и переходя к пределу при $z->0$:
$
  1=C frac(
    sigma(-frak(z))sigma(frak(z)),
    lr([lim_(z->0) frac(sigma(z), z)])^2
  )=-C sigma^2(frak(z)),
$
т. е.
$ C=-frac(1, sigma^2(frak(z))). $
Итак, #eq[$
  ℘(z)-℘(frak(z))
  =-frac(sigma(z-frak(z))sigma(z+frak(z)), sigma^2(z)sigma^2(frak(z))).
$] <eq:weierstrass-difference-sigma>
Положим здесь $frak(z)=omega_j$; тогда $℘(frak(z))=e_j$ и в силу формулы
@eq:weierstrass-sigma-quasiperiods
$ sigma(z+omega_j)=-sigma(z-omega_j)e^(2 eta_j z), $
откуда
$ sigma(z-omega_j)=-sigma(z+omega_j)e^(-2 eta_j z) $
и, следовательно,
$ ℘(z)-e_j=e^(-2 eta_j z)frac(sigma^2(z+omega_j), sigma^2(z)sigma^2(omega_j)). $
Извлекая из обеих частей квадратный корень, найдем #eq[$
  sqrt(℘(z)-e_j)=e^(-eta_j z)frac(sigma(z+omega_j), sigma(z)sigma(omega_j)).
$] <eq:weierstrass-half-period-square-root>
Мы выбрали здесь одну из двух ветвей квадратного корня, а именно ту, которая
представляется правой частью формулы @eq:weierstrass-half-period-square-root.

Введем обозначения #eq[$
  e^(-eta_j z)frac(sigma(z+omega_j), sigma(omega_j))
  =sigma_j lr((z)) quad (j=1,2,3).
$] <eq:associated-sigma-functions>
Функции $sigma_j lr((z))$, очевидно, являются целыми; они называются
#defined-term[#metadata(none)<def:associated-sigma-functions>ассоциированными
  $sigma$-функциями]. С их помощью формулы
@eq:weierstrass-half-period-square-root запишутся в виде #eq[$
  sqrt(℘(z)-e_j)=frac(sigma_j lr((z)), sigma(z))
$] <eq:weierstrass-square-root-sigma>
#source(384)
и, следовательно,
$
  [℘' lr((z))]^2=4[℘(z)-e_1][℘(z)-e_2][℘(z)-e_3]
  \ =4 frac(sigma_1^2 lr((z))sigma_2^2 lr((z))sigma_3^2 lr((z)), sigma^6(z)),
$
откуда
$
  ℘' lr((z))=plus.minus 2
  frac(sigma_1 lr((z))dot sigma_2 lr((z))dot sigma_3 lr((z)), sigma^3(z)).
$
Чтобы выбрать здесь верный знак, умножим обе части на $z^3$ и перейдем к пределу
при $z->0$. Тогда из того, что $z^3 ℘' lr((z))->-2$, $frac(sigma(z), z)->1$, и,
наконец, $sigma_j lr((0))=1$ (в силу определения), найдем, что в последней
формуле нужно взять знак минус. Итак, #eq[$
  ℘' lr((z))=-2
  frac(sigma_1 lr((z))sigma_2 lr((z))sigma_3 lr((z)), sigma^3(z)).
$] <eq:weierstrass-derivative-sigma>
Вернемся к формуле @eq:weierstrass-difference-sigma. Беря от обеих частей
логарифмическую производную по $z$, найдем: #variant-eq(
  [@eq:weierstrass-difference-sigma],
)[$
  frac(℘' lr((z)), ℘(z)-℘(frak(z)))
  =zeta(z+frak(z))+zeta(z-frak(z))-2 zeta(z),
$] <eq:weierstrass-difference-log-derivative>
или, меняя ролями $z$ и $frak(z)$: #variant-eq(
  [@eq:weierstrass-difference-sigma],
  primes: 2,
)[$
  frac(℘' lr((frak(z))), ℘(frak(z))-℘(z))
  =zeta(z+frak(z))-zeta(z-frak(z))-2 zeta(frak(z)).
$] <eq:weierstrass-difference-swapped-derivative>
Складывая и деля на $2$, получаем: #eq[$
  1/2 frac(℘' lr((z))-℘' lr((frak(z))), ℘(z)-℘(frak(z)))
  =zeta(z+frak(z))-zeta(z)-zeta(frak(z)).
$] <eq:weierstrass-zeta-addition>
Дифференцируя обе части равенства @eq:weierstrass-zeta-addition по $z$, получим:
$
  1/2 frac(℘'' lr((z)), ℘(z)-℘(frak(z)))
  -1/2 frac(
    ℘' lr((z))[℘' lr((z))-℘' lr((frak(z)))],
    [℘(z)-℘(frak(z))]^2
  )
  \ =-℘(z+frak(z))+℘(z).
$
Снова поменяем ролями $z$ и $frak(z)$:
$
  1/2 frac(℘'' lr((frak(z))), ℘(frak(z))-℘(z))
  -1/2 frac(
    ℘' lr((frak(z)))[℘' lr((frak(z)))-℘' lr((z))],
    [℘(frak(z))-℘(z)]^2
  )
  \ =-℘(z+frak(z))+℘(frak(z)),
$
и сложим почленно найденные равенства #variant-eq(
  [@eq:weierstrass-zeta-addition],
)[$
  1/2 frac(℘'' lr((z))-℘'' lr((frak(z))), ℘(z)-℘(frak(z)))
  -1/2 frac([℘' lr((z))-℘' lr((frak(z)))]^2, [℘(z)-℘(frak(z))]^2)
  \ =-2 ℘(z+frak(z))+℘(z)+℘(frak(z)).
$] <eq:weierstrass-zeta-addition-derivative>
Заметим, наконец, что из уравнения
$ [℘' lr((z))]^2=4 ℘^3(z)-g_2 ℘(z)-g_3 $
вытекает, что
$ 2 ℘' lr((z))℘'' lr((z))=12 ℘^2(z)℘' lr((z))-g_2 ℘' lr((z)), $
#source(385)
или
$ ℘'' lr((z))=6 ℘^2(z)-1/2 g_2. $
Поэтому
$
  1/2 frac(℘'' lr((z))-℘'' lr((frak(z))), ℘(z)-℘(frak(z)))
  =1/2 frac(6[℘^2(z)-℘^2(frak(z))], ℘(z)-℘(frak(z)))
  \ =3[℘(z)+℘(frak(z))]
$
и, следовательно, соотношение @eq:weierstrass-zeta-addition-derivative может
быть представлено в виде #eq[$
  ℘(z+frak(z))+℘(z)+℘(frak(z))
  =1/4 lr([frac(℘' lr((z))-℘' lr((frak(z))), ℘(z)-℘(frak(z)))])^2.
$] <eq:weierstrass-addition-theorem>
Это — одна из форм
#defined-term[#metadata(none)<thm:weierstrass-addition>теоремы сложения]
для эллиптической функции $℘(z)$. В самом деле, формула
@eq:weierstrass-addition-theorem дает алгебраическое соотношение между
$℘(z+frak(z)),℘(z)$ и $℘(frak(z))$, если еще воспользоваться двумя уравнениями:
$
  [℘' lr((z))]^2=4 ℘^3(z)-g_2 ℘(z)-g_3,
  \ [℘' lr((frak(z)))]^2=4 ℘^3(frak(z))-g_2 ℘(frak(z))-g_3.
$

#point() <pt:spherical-pendulum>
В виде простейшего примера приложений функций Вейерштрасса рассмотрим задачу о
#defined-term[сферическом маятнике]. Так называется материальная точка,
движущаяся без трения по поверхности сферы.

#figure(pendulum-coordinates(), caption: [], kind: image)
<fig:spherical-pendulum-coordinates>

Выберем цилиндрическую систему координат, как указано на рисунке
@fig:spherical-pendulum-coordinates. Тогда уравнение сферы запишется так: #eq[$
  rho^2+u^2=l^2,
$] <eq:spherical-pendulum-constraint>
где $l$ — радиус сферы. Так как наш маятник находится под действием силы тяжести
$-m g$ и нормальной реакции сферы, то теорема живых сил, приложенная к маятнику,
дает:
$ frac(m V^2, 2)-frac(m V_0^2, 2)=-m g(u-u_0), $
или #eq[$ V^2=-2 g u+h, $] <eq:spherical-pendulum-energy>
где $h$ — постоянная.

Далее, так как силы, действующие на маятник, лежат всегда в одной плоскости с
осью $u$, то можно еще воспользоваться теоремой площадей, утверждающей, что
секториальная скорость движения проекции маятника на плоскость $u=0$
относительно
#source(386)
начала координат остается постоянной: #eq[$
  rho^2 frac(dif phi, dif t)=C.
$] <eq:spherical-pendulum-area-integral>
#metadata(none)<def:spherical-pendulum-nonzero-area>
В дальнейшем предполагается $C!=0$; случай $C=0$ соответствует движению в
вертикальной плоскости.

Отсюда следует, что угол $phi$ является монотонной функцией времени $t$.
Уравнения @eq:spherical-pendulum-constraint, @eq:spherical-pendulum-energy и
@eq:spherical-pendulum-area-integral определяют координаты $u,rho$ и $phi$
движущейся точки как функции времени. Покажем, что эти координаты выражаются с
помощью функций $℘,zeta$ и $sigma$.

Определим сначала $u$, для чего исключим $rho$ и $phi$ из наших уравнений.

Имеем:
$ rho=aroot(2, l^2-u^2),quad frac(dif phi, dif t)=C/rho^2 $
и
$
  V^2=frac(dif s^2, dif t^2)
  =lr((frac(dif rho, dif t)))^2
  +rho^2 lr((frac(dif phi, dif t)))^2
  +lr((frac(dif u, dif t)))^2.
$
Следовательно, из @eq:spherical-pendulum-energy получаем:
$ frac(u^2 u'^2, l^2-u^2)+frac(C^2, l^2-u^2)+u'^2=-2 g u+h, $
где положено $frac(dif u, dif t)=u'$. Отсюда следует: #eq[$
  l^2 u'^2=(h-2 g u)(l^2-u^2)-C^2=q(u),
$] <eq:spherical-pendulum-cubic>
где $q(u)$ — многочлен третьей степени.

Если $u_0$ $(-l<u_0<l)$ — координата маятника в начальный момент, то мы должны
иметь, очевидно, $q(u_0)>=0$ (так как скорость
$u'=plus.minus frac(sqrt(q(u)), l)$ есть действительное число).

Замечая, что $q(+infinity)=+infinity$, $q(l)=-C^2<0$, $q(u_0)>=0$,
$q(-l)=-C^2<0$, $q(-infinity)=-infinity$, заключаем, что все нули $u_1,u_2,u_3$
многочлена третьей степени $q(u)$ действительны. Если $q(u_0)>0$, то они лежат
по одному на интервалах $(l,+infinity)$, $(u_0,l)$ и $(-l,u_0)$. Обозначим их в
следующем порядке: #eq[$
  -l<u_3<u_0<u_2<l<u_1.
$] <eq:spherical-pendulum-root-order>
Если $q(u_0)=0$, то интервал $(l,+infinity)$ по-прежнему будет содержать один
нуль $u_1$, так как общее число нулей в нем нечетное, а интервал
$(-infinity,-l)$ не будет содержать ни одного нуля (так как общее число нулей в
нем четное). Следовательно, два нуля должны содержаться в одном из
полуинтервалов $(-l,u_0]$ или $[u_0,l)$, и мы получаем прежнее их расположение с
тем лишь различием, что между $u_0$ и $u_3$ или между $u_0$ и $u_2$ появляется
знак равенства. В частности, возможен случай, когда
$ u_2=u_3=u_0. $
#source(387)
Тогда $q(u)=2 g(u-u_1)(u-u_0)^2$, и, как легко видеть, уравнение
@eq:spherical-pendulum-cubic интегрируется в элементарных функциях. Разбор этого
частного случая мы опускаем#footnote[См. этот случай, например, в книге:
  #bib-description("Suslov1944", with-note: true), стр. 204–207.]. Итак, мы
считаем в дальнейшем, что все корни уравнения $q(u)=0$ — простые.

В этом случае $q(u)$ остается неотрицательным на сегменте $[u_3,u_2]$,
содержащем значение $u_0$, и меняет знак при переходе $u$ через границу этого
сегмента. Отсюда следует, что во все время движения координата $u$ должна
удовлетворять неравенствам #eq[$
  -l<u_3<=u<=u_2<l,
$] <eq:spherical-pendulum-physical-band>
т. е. маятник все время остается в пределах некоторого шарового пояса.

Возвращаясь к уравнению @eq:spherical-pendulum-cubic, произведем в нем замену
вида
$ u=a v+b, $
где $a!=0$ и $b$ — некоторые действительные коэффициенты. Получим:
$ a^2 l^2 v'^2=q(a v+b) quad "или" quad v'^2=1/(a^2 l^2)q(a v+b). $
Выберем $a$ и $b$ так, чтобы многочлен $1/(a^2 l^2)q(a v+b)$ принял вид
$ 4 v^3-g_2 v-g_3. $
Для этого достаточно приравнять старший коэффициент многочлена четырем, а
коэффициент при $v^2$ положить равным нулю. Тогда получим: #eq[$
  a=frac(2 l^2, g),quad b=h/(6 g).
$] <eq:spherical-pendulum-affine-substitution>
После этого уравнение @eq:spherical-pendulum-cubic запишется в виде: #eq[$
  v'^2=4 v^3-g_2 v-g_3.
$] <eq:spherical-pendulum-weierstrass-equation>
Нулями многочлена $4 v^3-g_2 v-g_3$ являются числа
$ e_j=frac(u_j-b, a) quad (j=1,2,3), $
причем $e_1>e_2>e_3$, так как $u_1>u_2>u_3$ и $a>0$. Сегменту $u_3<=u<=u_2$
теперь соответствует сегмент $e_3<=v<=e_2$.

Отсюда вытекает, что дискриминант
$ Delta=g_2^3-27 g_3^2>0, $
и, следовательно (п. @pt:elliptic-integral-inversion), существует эллиптическая
функция $℘(tau)$ с основными периодами: одним действительным $2 alpha$ и одним
чисто
#source(388)
мнимым $2 i beta$, удовлетворяющая уравнению #eq[$
  [℘' lr((tau))]^2=4[℘(tau)]^3-g_2 ℘(tau)-g_3.
$] <eq:spherical-pendulum-weierstrass-function>
Периоды $2 alpha$ и $2 i beta$ вычисляются по формулам
@eq:rectangular-elliptic-inversion-periods:
$
  alpha=integral_(e_1)^(+infinity)
  frac(dif lambda, sqrt(4 lambda^3-g_2 lambda-g_3)),
  \ beta=integral_(-infinity)^(e_3)
  frac(dif lambda, sqrt(-(4 lambda^3-g_2 lambda-g_3))).
$
Если $tau=sigma+i beta$, то, как мы видели в п.
@pt:weierstrass-elliptic-function, $℘(tau)=℘(sigma+i beta)$ является функцией от
$sigma$ с периодом $2 alpha$, дифференцируемой и возрастающей от $e_3$ до $e_2$
на сегменте $[0,alpha]$ и убывающей от $e_2$ до $e_3$ на сегменте
$[alpha,2 alpha]$. Те же значения $℘(tau)$ принимает и на любой прямой
$tau=sigma+(2 k+1)i beta$ $(k=0,plus.minus 1,...)$. Произведем в уравнении
@eq:spherical-pendulum-weierstrass-equation еще одну замену неизвестной функции
$v$:
$ v=℘(sigma+i beta). $
Получим:
$
  lr((frac(dif ℘(sigma+i beta), dif sigma)))^2
  lr((frac(dif sigma, dif t)))^2
  \ =4[℘(sigma+i beta)]^3-g_2 ℘(sigma+i beta)-g_3,
$
откуда
$ lr((frac(dif sigma, dif t)))^2=1, $
т. е.
$ sigma=plus.minus(t-t_0), $
где $plus.minus t_0$ — постоянное интегрирования и, следовательно,
$ v=℘[plus.minus(t-t_0)+i beta]. $
В силу того, что
$ ℘(-sigma+i beta)=℘(sigma-i beta)=℘(sigma+i beta), $
выбор знака в полученном результате безразличен. Мы положим
$ v=℘[(t-t_0)+i beta] $
так, что при $t=t_0$ $℘(i beta)=e_3=min v$. Будем отсчитывать время $t$ от этого
момента; тогда получим:
$ v=℘(t+i beta) $
и #eq[$
  u=a v+b=frac(2 l^2, g)℘(t+i beta)+h/(6 g).
$] <eq:spherical-pendulum-height>
Итак, мы решили уравнение @eq:spherical-pendulum-cubic. Так как $l^2 u'^2-q(u)$
есть мероморфная функция от $u$, обращающаяся в нуль для всех $0<=t<infinity$,
т. е. для всех $u$ на сегменте $u_3<=u<=u_2$, то в силу теоремы единственности
для аналитических функций она тождественно
#source(389)
равна нулю. Следовательно, для любого комплексного $tau$ имеем: #variant-eq(
  [@eq:spherical-pendulum-cubic],
)[$
  l^2 u'^2-q(u)=a^2 l^2 ℘'^2 lr((tau))-q[a ℘(tau)+b]=0.
$] <eq:spherical-pendulum-cubic-identity>
Этим замечанием мы воспользуемся ниже.

Мы нашли, что $u$ является периодической функцией от $t$ с периодом $2 alpha$,
выражаемой через значения эллиптической функции $℘$; она принимает минимальное
значение $u_3$ в моменты времени $t=0,2 alpha,4 alpha,...$ и максимальное $u_2$
— в моменты $t=alpha,3 alpha,5 alpha,...$

Положим $tau=t+i beta$. Переходя к вычислению угла $phi=phi(t)$, представим
$dif phi$ в виде
$
  dif phi=frac(C dif t, l^2-u^2)
  =frac(C dif t, 2 l)lr((-1/(u-l)+1/(u+l))).
$
Заметим, что функция $u=a ℘(tau)+b$ принимает значения $plus.minus l$ при
$ ℘(tau)=frac(plus.minus l-b, a). $
Но
$
  frac(l-b, a)>frac(u_2-b, a)=e_2 quad "и" quad frac(-l-b, a)<frac(
    u_3-b,
    a
  )=e_3.
$
Следовательно (см. п. @pt:weierstrass-elliptic-function), значение $tau$,
удовлетворяющее условию
$ u=a ℘(tau)+b=l, $
можно представить в виде
$ tau=alpha+i gamma, $
а значение $tau$, удовлетворяющее условию
$ u=a ℘(tau)+b=-l, $
в виде
$ tau=i delta, $
где $gamma$ и $delta$ — действительные числа.

Итак,
$
  u-l=a[℘(tau)-℘(alpha+i gamma)],quad
  u+l=a[℘(tau)-℘(i delta)]
$
и #eq[$
  dif phi=frac(C dif t, 2 a l)
  lr([-1/(℘(tau)-℘(alpha+i gamma))+1/(℘(tau)-℘(i delta))]).
$] <eq:spherical-pendulum-azimuth-differential>
Чтобы исключить здесь постоянную $C$, заметим, что в силу
@eq:spherical-pendulum-cubic-identity и @eq:spherical-pendulum-cubic
$ a^2 l^2 [℘' lr((alpha+i gamma))]^2=q(l)=-C^2 $
#source(390)
и
$ a^2 l^2 [℘' lr((i delta))]^2=q(-l)=-C^2. $
Отсюда
$ [℘' lr((alpha+i gamma))]^2=[℘' lr((i delta))]^2=-C^2/(a^2 l^2). $
Так как #metadata(none)<eq:spherical-pendulum-affine-preimages>
$ ℘(alpha+i gamma)=℘(-alpha-i gamma)=℘(alpha-i gamma)=frac(l-b, a) $
и
$ ℘(i delta)=℘(-i delta)=frac(-l-b, a), $
а
$ ℘' lr((alpha+i gamma))=-℘' lr((-alpha-i gamma))=-℘' lr((alpha-i gamma)) $
и
$ ℘' lr((i delta))=-℘' lr((-i delta)), $
то мы можем выбрать значения для $gamma$ и $delta$ таким образом, чтобы
выполнились равенства
$ ℘' lr((alpha+i gamma))=℘' lr((i delta))=frac(i C, a l) $
наряду с $℘(alpha+i gamma)=frac(l-b, a)$ и $℘(i delta)=frac(-l-b, a)$. Тогда
уравнение @eq:spherical-pendulum-azimuth-differential запишется в виде
$
  2 i frac(dif phi, dif t)
  =frac(℘' lr((i delta)), ℘(tau)-℘(i delta))
  -frac(℘' lr((alpha+i gamma)), ℘(tau)-℘(alpha+i gamma))
$
или в силу формулы @eq:weierstrass-difference-log-derivative
$
  2 i frac(dif phi, dif t)
  =-zeta(i delta+tau)-zeta(i delta-tau)+2 zeta(i delta)
  \ +zeta(alpha+i gamma+tau)+zeta(alpha+i gamma-tau)-2 zeta(alpha+i gamma),
$
откуда
$
  2 i phi=op("Ln") A-op("Ln") sigma(tau+i delta)
  +op("Ln") sigma(tau-i delta)+2 zeta(i delta)tau
  \ +op("Ln") sigma(tau+alpha+i gamma)
  -op("Ln") sigma(tau-alpha-i gamma)-2 zeta(alpha+i gamma)tau
$
и, следовательно,
$
  e^(2 i phi)=A
  frac(
    sigma(tau+alpha+i gamma)sigma(tau-i delta),
    sigma(tau-alpha-i gamma)sigma(tau+i delta)
  )
  \ dot exp lr({2[zeta(i delta)-zeta(alpha+i gamma)]tau}).
$
Обозначим #metadata(none)<def:spherical-pendulum-azimuth-factor>
$
  F(s)=exp lr({2[zeta(i delta)-zeta(alpha+i gamma)]s})
  \ dot frac(
    sigma(s+alpha+i gamma)sigma(s-i delta),
    sigma(s-alpha-i gamma)sigma(s+i delta)
  ).
$
Тогда $e^(2 i phi)=A F(tau)$. При $t=0$ получаем: $e^(2 i phi_0)=A F(i beta)$;
поэтому#ed-note[
  Напечатанное выражение дает нулевую начальную угловую скорость, что
  противоречит @eq:spherical-pendulum-area-integral при $C!=0$. Вывод через
  сигма-функции с сохранением мнимого полупериода см. у Уиттекера
  @bib:Whittaker1917, §~55(ii).
] #eq[$
  e^(2 i(phi-phi_0))=frac(F(t+i beta), F(i beta)).
$] <eq:spherical-pendulum-azimuth>

#source(391)
Формулы @eq:spherical-pendulum-height и @eq:spherical-pendulum-azimuth полностью
решают задачу о движении сферического маятника. Из формулы
@eq:weierstrass-sigma-quasiperiods следует, что когда $t$ изменяется на величину
периода $2 alpha$, правая часть формулы @eq:spherical-pendulum-azimuth
приобретает множитель вида #metadata(
  none,
)<eq:spherical-pendulum-azimuth-multiplier>
$
  exp 2 lr(
    {2 alpha[zeta(i delta)-zeta(alpha+i gamma)]
      +2 eta_1 lr((alpha+i gamma-i delta))}
  )
$
и, следовательно, угол $phi$ изменяется на постоянную величину. На рисунке
@fig:spherical-pendulum-trajectory представлена траектория сферического
маятника.#ed-note[
  Показан вычисленный пример при $l=g=1$, $h=47/50$, $C^2=3663/5000$; изображена
  видимая часть траектории за $-T/2<=t<=3 T$, где $T$ — период вертикального
  движения. Наклон линии зрения к горизонтали $2 degree$.
]

#figure(pendulum-trajectory(), caption: [], kind: image)
<fig:spherical-pendulum-trajectory>
