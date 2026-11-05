#import "appendix-defs.typ": *
#import "main-defs.typ": defined-term, ed-note, source
#import "statements.typ": properties
#import "bibliography-style.typ": bib-description, bib-mention

#source(591)
#appendix-section()<sec:analytic-basis-completeness-applications>

#appendix-point()<pt:basis-product-kernel-applications>
Займемся приложениями результатов раздела @sec:appendix-kernel-duality к
проблемам полноты и единственности#appendix-note()[
  #bib-mention("Markushevich1943Completeness")
  Эти предложения были частично указаны в заметке, упомянутой в сноске
  #appendix-note-ref[@note:appendix-author-11].
]<note:appendix-author-12>. Будем исходить из произвольной полной (по $z$)
функции $F(z,zeta)$, аналитической при $abs(z)<R$, $abs(zeta)<P$. Согласно
теореме @thm:appendix-duality-principle достаточно взять произвольную систему
линейных функционалов $lr({Lambda_n})$, обладающих свойством относительной
единственности на $Omega$ или a fortiori на каком-либо множестве $Omega'$,
$Omega subset Omega' subset E_P$, чтобы получить систему функций

$ lr({f_n lr((z))=limits(Lambda_n)_zeta [F(z,zeta)]}), $

полную в $E_R$.

Особенно простой случай получим, полагая

$ F(z,zeta)=f(z zeta), $

где $f(z)=sum_(n=0)^oo c_n z^n$ — функция, аналитическая в области $abs(z)<R'$,
$R'>=R$ и такая, что $c_n!=0$ $(n=0,1,2,dots)$. Тогда #metadata(
  none,
)<def:basis-product-kernel>

$ F(z,zeta)=sum_(n=0)^oo c_n z^n zeta^n $

— функция, аналитическая при $abs(z)<R$ и $abs(zeta)<P$, где $P=frac(R', R)>=1$
при $R'<oo$ и $P=oo$ при $R'=oo$. Ее полнота в $E_R$ следует из того, что
система

$
  lr(
    {frac(1, c_n n !) [frac(
          partial^n F(z,zeta), partial
          zeta^n
        )]_(zeta=0)=z^n}
  )
$

полна в $E_R$.

В п. @pt:appendix-coefficient-multiplier-ranges отмечено, что #metadata(
  none,
)<def:basis-growth-class-image>класс $Omega$ (состоящий из всех функций вида
$limits(L)_z [f(z zeta)]$, где $limits(L)_z$ — линейный функционал в
пространстве $E_R$) содержится в множестве функций, аналитических в замкнутом
круге $abs(z)<=P=frac(R', R)$ $(R'>=R)$, когда $R'<oo$, и содержится в множестве
всех целых функций класса ниже $[rho,sigma R^rho]$ в случае, когда $R'=oo$ и
$f(z)$ — функция класса не выше $[rho,sigma]$.

#source(592)
Поэтому, желая получить полные системы вида

$ lr({limits(Lambda_n)_zeta [f(z zeta)]=sum_(j=0)^oo a_j^((n)) c_j z^j}) $
<eq:basis-dilate-general-series>

достаточно брать в качестве $lr({Lambda_n})$ линейные функционалы, обладающие
свойством единственности относительно функций, аналитических при $abs(z)<=P$,
соответственно относительно целых функций класса ниже $[rho,sigma R^rho]$, и во
всяком случае достаточно, чтобы $lr({Lambda_n})$ обладали свойством
единственности относительно функций, аналитических при $abs(z)<=1$.

#appendix-point()<pt:basis-evaluation-functionals>
Функционалы $Lambda_n lr((phi))=phi(zeta_n)$. Пусть сначала множество точек
$lr({zeta_n})$, лежащих в круге $abs(zeta)<P$, имеет хотя бы одну предельную
точку в этом круге. Тогда система $lr({Lambda_n})$ обладает свойством
единственности по отношению ко всему пространству $E_P$ и, следовательно, по
отношению к любому его подмножеству $Omega$. Отсюда получаем теорему:

#appendix-family("evaluation-dilates", cases: true)
#appendix-theorem(family: "evaluation-dilates")[
  Если $F(z,zeta)$ $(abs(z)<R,abs(zeta)<P)$ полная по $z$, то система функций
  $lr({F(z,zeta_n)})$ является полной в $E_R$ для любой последовательности точек
  $lr({zeta_n})$ в области $abs(zeta)<P$, имеющих хотя бы одну предельную точку
  в этой области.
]<thm:basis-evaluation-kernel-completeness>

Полагая $F(z,zeta)=f(z zeta)$, получаем теорему:

#appendix-theorem(family: "evaluation-dilates")[
  Пусть $f(z)=sum_(n=0)^oo c_n z^n$ — функция, аналитическая в области
  $abs(z)<R'$ $(R'>=R)$, и пусть все ее тейлоровские коэффициенты отличны от
  нуля. Тогда система функций $lr({f(z zeta_n)=sum_(j=0)^oo c_j (z zeta_n)^j})$
  для любого множества точек $lr({zeta_n})$, удовлетворяющих
  $abs(zeta_n)<=P=frac(R', R)$ при $R'<oo$ и не имеющих этого ограничения при
  $R'=oo$, и имеющих хотя бы одну предельную точку в замкнутом круге
  $abs(zeta)<=1$, полна в круге $abs(z)<R$.
]<thm:basis-dilates-accumulation>

Здесь содержится следующая теорема А. О. Гельфонда#appendix-note()[
  #bib-description("Gelfond1938AnalyticSystems").
]<note:appendix-author-13>:

Если $f(z)$ является аналитической в начале координат и все её тейлоровские
коэффициенты отличны от нуля, а последовательность точек $lr({zeta_n})$ имеет
бесконечно много различных значений и $lim_(n->oo) zeta_n=0$, то в каждом круге
конечного радиуса достаточно поздняя часть системы
$f(zeta_0 z),f(zeta_1 z),dots,f(zeta_n z),dots$ полна.
#ed-note[
  Для общего ядра значения параметра должны принадлежать его области
  определения. Если задан лишь росток функции $f$ в нуле, утверждение о полноте
  в каждом конечном круге относится к достаточно поздней части системы, как и в
  приведённом доказательстве.
]

В самом деле, фиксируем $r$, $0<r<oo$. Если $f(z)$ аналитическая в круге
$abs(z)<a$, то $f(frac(a, r) z)$ — функция, аналитическая в круге $abs(z)<r$, и
так как точки $lr({zeta_n frac(r, a)})$, начиная с некоторого номера, лежат в
круге $abs(zeta)<1$ и имеют в нем предельную точку, то по теореме
@thm:basis-dilates-accumulation система
$lr({f(zeta_n frac(r, a) dot frac(a, r) z)=f(zeta_n z)})$ полна в круге
$abs(z)<r$, что и требовалось.

#source(593)
Остановимся еще на случае, когда $f(z)$ — целая функция конечного порядка класса
не выше $[rho,sigma]$. Тогда функции $phi(zeta) in Omega$ суть целые функции
класса ниже $[rho,sigma R^rho]$. Поэтому нули $lr({zeta_n})$ функции $phi(zeta)$
в случае, когда $phi(zeta)!=0$, если они имеют единственную предельную точку на
бесконечности и перечислены по неубыванию модуля, должны удовлетворять условию
$limsup_(n->oo) frac(ln n, ln abs(zeta_n))<rho$, если порядок $phi(zeta)$ меньше
$rho$, и условию $limsup_(n->oo) frac(n, abs(zeta_n)^rho)<=rho sigma R^rho e$,
если ее порядок равен $rho$.
#ed-note[
  Верхние пределы, содержащие номер нуля, требуют перечисления различных узлов
  по неубыванию модуля в случае единственной предельной точки на бесконечности.
  Произвольная перестановка меняет такие пределы; случай конечной предельной
  точки рассматривается отдельно.
]
Отсюда имеем следующую теорему:

#appendix-theorem(family: "evaluation-dilates")[
  Если $f(z)=sum_(n=0)^oo c_n z^n$, $c_n!=0$ $(n=0,1,2,dots)$ — целая функция
  класса не выше $[rho,sigma]$ $(0<rho<oo,0<sigma<oo)$, то система
  $lr({f(z zeta_n)})$ полна в круге радиуса $R$, если $lr({zeta_n})$ —
  последовательность различных между собой комплексных чисел, имеющих
  единственную предельную точку на бесконечности, перечисленных по неубыванию
  модуля и удовлетворяющих условиям:

  $ "(a)" quad limsup_(n->oo) frac(ln n, ln abs(zeta_n))>rho $

  или

  $
    "(b)" quad limsup_(n->oo) frac(ln n, ln abs(zeta_n))=rho
    quad "и" quad limsup_(n->oo) frac(n, abs(zeta_n)^rho)>rho sigma R^rho e.
  $
  <eq:basis-zero-density-criterion>
]<thm:basis-dilate-density-completeness>

Теорему @thm:basis-dilate-density-completeness можно сопоставить со следующей
теоремой А. О. Гельфонда#appendix-note()[
  #bib-mention("Gelfond1938AnalyticSystems")
  См. работу, цитированную в сноске
  #appendix-note-ref[@note:appendix-author-13].
]<note:appendix-author-14>.

Если $lr({zeta_n})$ — комплексные числа, имеющие единственную предельную точку в
$oo$, и если существуют пределы

$
  lim_(n->oo) frac(ln n, ln abs(zeta_n))=mu,
  quad lim_(n->oo) frac(n, abs(zeta_n)^mu)=nu,
$

то для целой функции $f(z)$ порядка $rho$ и типа $sigma$ с тейлоровскими
коэффициентами, отличными от нуля, система $lr({f(z zeta_n)})$ будет полна в
круге $abs(z)<R$ при условии

$
  mu>rho quad "или" quad mu=rho quad "и" quad
  nu>frac(
    rho sigma dot 2^(rho-1) R^rho,
    integral_0^1 frac(dif x, 2-x^(1/rho))
  ).
$
<eq:basis-gelfond-density-comparison>

По сравнению с нашей теоремой здесь наложены условия существования пределов
$frac(ln n, ln abs(zeta_n))$ и $frac(n, abs(zeta_n)^mu)$. Кроме того, в одном из
неравенств множитель $e$ заменен через
$frac(2^(rho-1), integral_0^1 frac(dif x, 2-x^(1/rho)))$. Этот
#source(594)
множитель при больших $rho$ $(rho>1+frac(1, ln 2))$ дает худшую оценку, чем
наша, и лучшую при малых $rho$ $(rho<frac(1, ln 2))$. Относительно точности
теоремы @thm:basis-dilate-density-completeness можно сделать следующие
замечания. Пусть для $f(z)=sum_(n=0)^oo c_n z^n$ целой функции класса
$[rho,sigma]$ удовлетворяются условия п.
@pt:appendix-coefficient-multiplier-ranges:

$ "(a′)" quad c_n!=0 quad (n=0,1,2,dots); $

$
  "(b′)" quad "существует" quad
  lim_(n->oo) n^(1/rho) root(n, abs(c_n))=(e rho sigma)^(1/rho).
$
<eq:basis-regular-coefficient-limit>

Пусть далее $lr({zeta_n})$ — какая-либо последовательность различных комплексных
чисел, имеющих единственную предельную точку на бесконечности и перечисленных по
неубыванию модуля; обозначим $limsup_(n->oo) frac(ln n, ln abs(zeta_n))=mu$.
Если $mu>rho$, то в силу теоремы @thm:basis-dilate-density-completeness система
$lr({f(zeta_n z)})$ полна в любом круге. Если $mu<rho$, то мы можем построить
целую функцию $phi_0 lr((zeta))!=0$ порядка $mu$, имеющую нулями точки
$lr({zeta_n})$. Так как она входит во множество $Omega$, порождаемое
$F(z,zeta)=f(z zeta)$ $(abs(z)<R,abs(zeta)<oo)$, то система функционалов
$lr({Lambda_n lr((phi))=phi(zeta_n)})$ не обладает свойством относительной
единственности на $Omega$, а следовательно, система функций $lr({f(zeta_n z)})$
не является полной ни в каком круге $abs(z)<R$. Наконец, если $mu=rho$, то,
полагая $limsup_(n->oo) frac(n, abs(zeta_n)^rho)=nu$, выводим из нашей теоремы,
что система $lr({f(zeta_n z)})$ полна в круге
$abs(z)<(frac(nu, rho sigma e))^(1/rho)$; однако нет никаких оснований
утверждать, что она не будет полной в большем круге.

В частности, для теории рядов Дирихле $sum_(n=0)^oo a_n e^(lambda_n z)$
представляет интерес вопрос об условиях полноты системы $lr({e^(lambda_n z)})$ в
любом круге (т. е. во всей плоскости). Из теорем этого раздела следует, что
полнота имеет место в каждом из следующих случаев:

#properties(
  numbering: "(a)",
  [множество $lr({lambda_n})$ имеет хотя бы одну конечную предельную точку;],
  [единственная предельная точка $lr({lambda_n})$ есть $oo$, различные
    $lambda_n$ перечислены по неубыванию модуля и
    $limsup_(n->oo) frac(ln n, ln abs(lambda_n))>1$;],
  [при том же перечислении $limsup_(n->oo) frac(ln n, ln abs(lambda_n))=1$ и
    $limsup_(n->oo) frac(n, abs(lambda_n))=oo$.],
)

Очевидно, что в дискретном случае все эти условия заключаются в одном:

$ limsup_(n->oo) frac(n, abs(lambda_n))=oo. $
<eq:basis-dirichlet-infinite-density>

#source(595)
Если $limsup_(n->oo) frac(ln n, ln abs(lambda_n))<1$, то можно построить целую
функцию порядка меньшего единицы, не равную тождественно нулю, с нулями в точках
$lambda_n$. Поэтому функционалы $lr({Lambda_n})$ не обладают здесь свойством
единственности по отношению к классу $Omega$, порождаемому функцией
$e^(z zeta)$; следовательно, и система функций $lr({e^(z lambda_n)})$ не
является полной во всей плоскости. Если же условия (a), (b) или (c) выполнены,
то они останутся в силе и после отбрасывания любого конечного числа из
показателей $lr({lambda_n})$. Поэтому функции
$e^(lambda_0 z),dots,e^(lambda_n z)$ принадлежат здесь замкнутой линейной
оболочке функций $e^(lambda_(n+1) z),e^(lambda_(n+2) z),dots$; отсюда следует, в
частности#appendix-note-repeat[@note:appendix-author-5], что при выполнении
одного из условий (a), (b) или (c) существует универсальный ряд Дирихле
$sum_(n=0)^oo a_n e^(lambda_n z)$ для целых функций (или для функций,
аналитических в фиксированной полуплоскости).

Наконец, мы отметим обобщение еще одной теоремы А. О. Гельфонда
#appendix-note-repeat[@note:appendix-author-13], относящейся к случаю, где точки
$lr({zeta_n})$ представляют натуральные числа. Для этого мы будем опираться на
следующий частный случай обобщения теоремы Carlson’а #appendix-note()[
  #bib-description("Carlson1914TaylorSeries"), p. 58.
]<note:appendix-author-15>, принадлежащий F. и R. Nevanlinna#appendix-note()[
  #bib-description("NevanlinnaNevanlinna1922").
]<note:appendix-author-16>.

Пусть #metadata(none)<thm:carlson-nevanlinna-sector-uniqueness> $phi(zeta)$ —
целая функция класса не выше $[rho,sigma]$, и пусть различные точки
$lr({zeta_n})$, такие, что $liminf_(n->oo) frac(n, abs(zeta_n)^rho)=nu>0$, лежат
в угле раствора $2 alpha$, $0<=alpha<min(frac(pi, 2), frac(pi, 2 rho))$ с
вершиной в начале координат. Тогда из того, что $sigma<pi nu cos(rho alpha)$,
следует, что функция $phi(zeta)$, обращающаяся в нуль в точках $lr({zeta_n})$,
есть тождественный нуль.

Пользуясь @thm:carlson-nevanlinna-sector-uniqueness[этой теоремой], немедленно
получаем следующий результат.

#appendix-theorem(family: "evaluation-dilates")[
  Если $f(z)$ — целая функция класса не выше $[rho,sigma]$ и если $lr({zeta_n})$
  — какая-либо последовательность различных комплексных чисел, расположенных в
  угле с вершиной в начале координат и с раствором $2 alpha$,
  $0<=alpha<min(frac(pi, 2), frac(pi, 2 rho))$, то последовательность функций
  $lr({f(z zeta_n)})$ полна в круге $abs(z)<R$, если

  $
    liminf_(n->oo) frac(n, abs(zeta_n)^rho)>
    frac(sigma R^rho, pi cos(rho alpha)).
  $
]<thm:basis-sector-dilate-completeness>

#source(596)
В частности, при $rho=1$ и $zeta_n=n$ $(alpha=0)$ получаем теорему А. О.
Гельфонда#appendix-note-repeat[@note:appendix-author-13]:

Если $f(z)$ — целая функция первого порядка, типа $sigma$, то система
$lr({f(n z)})$ полна в круге $abs(z)<R$ при $sigma<frac(pi, R)$.

#appendix-point()<pt:basis-fixed-derivative-functionals>
Функционалы $Lambda_n lr((phi))=frac(1, n !) phi^((n)) lr((zeta_0))$. Пусть
сначала точка $zeta_0$ принадлежит кругу $abs(zeta)<P$. Тогда система
$lr({Lambda_n})$ обладает свойством единственности по отношению ко всему
пространству $E_P$ функций, аналитических при $abs(zeta)<P$. Поэтому получаем
теорему:

#appendix-family("fixed-derivatives", cases: true)
#appendix-theorem(family: "fixed-derivatives")[
  Если $F(z,zeta)$ $(abs(z)<R,abs(zeta)<P)$ — аналитическая функция, полная по
  $z$, то система функций
  $lr({frac(1, n !) [frac(partial^n F(z,zeta), partial zeta^n)]_(zeta=zeta_0)})$
  является полной в $E_R$ для всякой точки $zeta=zeta_0$, внутренней в кругу
  $abs(zeta)<P$.
]<thm:basis-fixed-derivative-kernel>

Полагая $F(z,zeta)=f(z zeta)$ и $zeta_0=1$, получаем теорему:

#appendix-theorem(family: "fixed-derivatives")[
  Пусть $f(z)$ — функция, аналитическая в области $abs(z)<R'$, $R'>=R$, и пусть
  все ее тейлоровские коэффициенты отличны от нуля. Тогда система
  $lr({z^n f^((n)) lr((z))})$ полна в круге $abs(z)<R$.
]<thm:basis-weighted-derivatives>

Эта теорема была установлена иным путем И. И. Ибрагимовым#appendix-note()[
  #bib-description("Ibragimov1939AnalyticSystems").
]<note:appendix-author-17>.

Рассмотрим здесь еще функционалы вида:

$
  limits(Lambda'_n)_zeta lr((phi))=
  c_0 frac(phi^((n+p)) lr((0)), (n+p)!)
  +c_1 frac(phi^((n+p-1)) lr((0)), (n+p-1)!)+dots
  +c_p frac(phi^((n)) lr((0)), n !),
$
<eq:basis-finite-coefficient-recurrence>

где $p$ — натуральное число и все нули многочлена $c_0+c_1 z+dots+c_p z^p$ не
превосходят по модулю $1$. Легко видеть, что функционалы $lr({Lambda'_n})$
обладают свойством единственности по отношению к функциям, аналитическим в
замкнутом единичном круге. В самом деле, из
$limits(Lambda'_n)_zeta lr((phi))=0$, $n=0,1,2,dots$, следует, очевидно, что
$phi(zeta)=frac(d_0+dots+d_(p-1) zeta^(p-1), c_0+dots+c_p zeta^p)$ — функция,
которая в связи с гипотезой относительно $c_0+dots+c_p zeta^p$ может быть
аналитической в замкнутом единичном круге, только будучи тождественно равной
нулю. Отсюда получаем, что для всякой функции $f(z)$, аналитической в круге
$abs(z)<R$, с тейлоровскими коэффициентами, отличными от нуля, система $lr(
  {frac(c_0, (n+p)!) z^(n+p) f^((n+p)) lr((z))+dots
    +frac(c_p z^n, n !) f^((n)) lr((z))}
)$ является полной в круге $abs(z)<R$. Точно так же свойством единственности
#source(597)
в замкнутом единичном круге обладает и система функционалов

$
  limits(Lambda''_n)_zeta lr((phi))=
  frac(phi^((n+1)) lr((0)), (n+1)!)-alpha_n frac(phi^((n)) lr((0)), n !),
$
<eq:basis-variable-coefficient-recurrence>

где $limsup_(n->oo) root(n, abs(alpha_0 dots alpha_(n-1)))>=1$. Отсюда, подобно
предыдущему, вытекает при тех же предположениях относительно $f(z)$, что система

$
  lr(
    {frac(z^(n+1), (n+1)!) f^((n+1)) lr((z))
      -alpha_n frac(z^n, n !) f^((n)) lr((z))}
  )
$

полна в круге $abs(z)<R$.

#appendix-point()<pt:basis-moving-derivative-functionals>
Функционалы $limits(Lambda_n)_zeta lr((phi))=
frac(1, n !) phi^((n)) lr((zeta_n))$. В силу известного результата В. Л.
Гончарова#appendix-note()[
  #bib-description("Gontcharoff1930DerivativesThesis").
]<note:appendix-author-18> эта система функционалов обладает свойством
единственности во всем пространстве $E_P$, если точки $lr({zeta_n})$ лежат в
круге $abs(zeta)<P$, сходятся к точке $zeta_0$ внутри этого круга и если, кроме
того,

$ sum_(n=0)^oo abs(zeta_(n+1)-zeta_n)<oo. $
<eq:basis-moving-nodes-variation>

Поэтому получаем теорему:

#appendix-family("moving-derivatives", cases: true)
#appendix-theorem(family: "moving-derivatives")[
  Если $F(z,zeta)$ $(abs(z)<R,abs(zeta)<P)$ — аналитическая функция, полная по
  $z$, то система функций
  $lr({[frac(partial^n F(z,zeta), partial zeta^n)]_(zeta=zeta_n)})$
  является полной в $E_R$, если $lr({zeta_n})$ лежит в круге $abs(zeta)<P$ и
  сходится к точке $zeta_0$, $abs(zeta_0)<P$, и если, кроме того,
  $sum_(n=0)^oo abs(zeta_(n+1)-zeta_n)<oo$.
]<thm:basis-moving-derivative-kernel>

При $F(z,zeta)=f(z zeta)$, опираясь на указания п.
@pt:basis-product-kernel-applications, мы можем утверждать, что справедлива

#appendix-theorem(family: "moving-derivatives")[
  Если $f(z)$ — функция, аналитическая в круге $abs(z)<R'$ $(R'>=R)$, и если все
  тейлоровские коэффициенты $f(z)$ отличны от нуля, то система функций
  $lr({z^n f^((n)) lr((z zeta_n))})$ полна в круге $abs(z)<R$ для всякой
  последовательности $lr({zeta_n})$, удовлетворяющей
  $abs(zeta_n)<=P=frac(R', R)$ при $R'<oo$, сходящейся к $zeta_0$,
  $abs(zeta_0)<=1$, так что $sum_(n=0)^oo abs(zeta_(n+1)-zeta_n)<oo$.
]<thm:basis-moving-weighted-derivatives>

Предполагая, что $f(z)$ — целая функция класса не выше $[1,sigma]$, мы можем
утверждать, что соответствующие функции $phi(zeta)$, $phi(zeta) in Omega$,
являются целыми класса ниже $[1,sigma R]$.

Известно#appendix-note()[
  #bib-description("Whittaker1935Interpolatory"). J. M. Whittaker’у, а также
  Takenaka и Kakeya (работы 1931–32 гг.) принадлежит лишь улучшение константы с
  $frac(1, 2)$ до $ln 2$ в теореме, установленной в Thèse В. Л. Гончарова.
]<note:appendix-author-19>, что если целая функция $phi(zeta)$ класса ниже
$[1,ln 2]$ удовлетворяет условиям $phi^((n)) lr((zeta_n))=0$ $(n=0,1,2,dots)$
при $abs(zeta_n)<=1$, то
$phi(zeta)=0$
#source(598)
(результат этот, не будучи окончательным, не может быть, однако, улучшен
качественно, ибо $cos(frac(pi, 4)(z+1))$ — функция класса $[1,frac(pi, 4)]$, для
которой каждая из производных имеет нуль на единичной окружности). Поэтому
система линейных функционалов
$lr({limits(Lambda_n)_zeta lr((phi))=phi^((n)) lr((zeta_n))})$,
$abs(zeta_n)<=1$, обладает свойством единственности относительно $Omega$,
порожденного $F(z,zeta)=f(z zeta)$, если только $R<frac(ln 2, sigma)$. Отсюда
получается

#appendix-theorem(family: "moving-derivatives")[
  Если $f(z)=sum_(n=0)^oo c_n z^n$ — целая функция класса не выше $[1,sigma]$
  $(0<sigma<oo)$ с тейлоровскими коэффициентами, отличными от нуля, то система
  функций $lr({z^n f^((n)) lr((z zeta_n)),abs(zeta_n)<=1})$ полна в круге
  $abs(z)<frac(ln 2, sigma)$. (Константа $ln 2$ не может быть заменена здесь
  константой, не меньшей $frac(pi, 4)$.)
]<thm:basis-bounded-nodes-derivatives>

В частном случае, при $f(z)=e^z$ получаем отсюда теорему Ибрагимова
#appendix-note-repeat[@note:appendix-author-17] о полноте системы функций

$ lr({z^n e^(z zeta_n)}), quad abs(zeta_n)<=1, $

в круге $abs(z)<ln 2$.

#appendix-point()<pt:basis-repeated-integral-functionals>
Функционалы
$limits(Lambda_n)_zeta lr((phi))=integral_0^(zeta_0) (n) phi(z) dif z
=phi^((-n)) lr((zeta_0)) =frac(1, (n-1)!) integral_0^(zeta_0)
phi(z)(zeta_0-z)^(n-1) dif z quad (n>0).$ <eq:basis-repeated-integral-identity>
Если $Lambda_n lr((phi))=0$ и $zeta_0!=0$ принадлежит области аналитичности
$phi(zeta)$, то $phi(zeta)=0$. Проще всего убедиться в этом, замечая, что из
$Lambda_n lr((phi))=0$ $(n=1,2,dots)$ следует, что
$integral_0^(zeta_0) phi(z) z^n dif z=0$ $(n=0,1,2,dots)$. Отсюда, интегрируя
вдоль прямолинейного луча и рассматривая действительную и мнимую части
$phi(rho e^(i theta))$ как функции $rho$: $u(rho)$ и $v(rho)$, находим

$
  integral_0^(abs(zeta_0)) [u(rho)]^2 dif rho=0, quad
  integral_0^(abs(zeta_0)) [v(rho)]^2 dif rho=0 quad (n=0,1,2,dots).
$
<eq:basis-real-moment-vanishing>

Отсюда $u(rho)=v(rho)=0$, т. е. $phi(zeta)=0$ вдоль прямолинейного отрезка и,
следовательно, $phi(zeta)=0$. Поэтому приходим к теореме:

#source(599)
#appendix-family("repeated-integrals", cases: true)
#appendix-theorem(family: "repeated-integrals")[
  Если $F(z,zeta)$ $(abs(z)<R,abs(zeta)<P)$ — аналитическая функция, полная по
  $z$, то система

  $
    lr(
      {integral_0^(zeta_0) (n) F(z,zeta) dif zeta
        =frac(1, (n-1)!) integral_0^(zeta_0)
        F(z,zeta)(zeta_0-zeta)^(n-1) dif zeta}
    ) quad (n=1,2,dots)
  $

  полна в круге $abs(z)<R$ для всякого $0<abs(zeta_0)<P$.
]<thm:basis-iterated-integral-kernel>

В частности, беря $F(z,zeta)=f(zeta z)$ и $zeta_0=1$, получаем теорему:

#appendix-theorem(family: "repeated-integrals")[
  Если $f(z)=sum_(n=0)^oo c_n z^n$ — функция, аналитическая при $abs(z)<R'$,
  $R'>=R$, с тейлоровскими коэффициентами, отличными от нуля, то система

  $
    lr(
      {z^(-n) integral_0^z (n) f(zeta) dif zeta
        =frac(z^(-n), (n-1)!) integral_0^z f(zeta)(z-zeta)^(n-1) dif zeta}
    )
    quad (n=1,2,dots)
  $

  полна в $E_R$.
]<thm:basis-normalized-primitives>

#appendix-point()<pt:basis-perturbation-completeness>
Теорема @thm:appendix-duality-principle сама по себе не решает еще ни проблемы
полноты, ни проблемы единственности. Ее роль заключается в том, что она
позволяет, так сказать, автоматически переходить от теоремы полноты к теоремам
единственности и обратно. Что касается собственно теорем полноты, то здесь
оказываются полезными теоремы, указывающие критерии, при выполнении которых
системы, в известном смысле близкие к полным, являются также полными. Не
останавливаясь на общих теоремах, мы воспользуемся следующим специальным
результатом Boas’а#appendix-note()[
  #bib-description("Boas1940GeneralExpansion").
  #bib-mention("Markushevich1943BroadBasis")
  #bib-mention("Markushevich1944ApproximationThesis")
  См. также #appendix-note-ref[@note:appendix-author-6] (первая из двух заметок)
  и #appendix-note-ref[@note:appendix-author-5].
]<note:appendix-author-20>:

Если #metadata(none)<thm:boas-majorant-completeness>
функции $lr({h_n lr((z))})$ $(h_n lr((0))=0)$ принадлежат классу
$H_2$#appendix-note()[
  Функция $f(z)$, аналитическая при $abs(z)<R$, принадлежит, по определению,
  классу #defined-term[#metadata(none)
    <def:basis-hardy-square-class>$H_2$] тогда и только тогда, когда
  $sup_(0<r<R) [frac(1, 2 pi) integral_0^(2 pi)
    abs(f(r e^(i theta)))^2 dif theta]<oo$.
]<note:appendix-author-21> в круге $abs(z)<R$ и допускают мажоранту (в смысле
Пуанкаре) того же класса $h(z)$ $(h(0)=0)$, удовлетворяющую, кроме того, условию
$abs(h(z))<1$, $abs(z)<R$, то система функций $lr({z^n [1+h_n lr((z))]})$ полна
в $E_R$.

Рассмотрим, следуя Boas’у#appendix-note()[
  #bib-mention("Boas1940GeneralExpansion")
  Заметка, цитированная в сноске #appendix-note-ref[@note:appendix-author-20]
  (пример (a)), и, кроме того, #bib-description("Boas1940UnivalentDerivatives")
  (пример (b)).
]<note:appendix-author-22> два примера приложения этой теоремы:

(a) Пусть $h_n lr((z))=e^(z zeta_n)-1$, где $abs(zeta_n)<=1$. Тогда
$h_n lr((z)) ≪ h(z)=e^z-1$, и так как $h(ln 2)=1$, то система
$lr({z^n e^(z zeta_n)})$ полна в круге $abs(z)<ln 2$ (ср. Ибрагимов
#appendix-note-repeat[@note:appendix-author-17]).

#source(600)
(b) Пусть

$
  h_n lr((z))=frac(e^(z zeta'_n)-e^(z zeta''_n), z(zeta'_n-zeta''_n))-1
  quad (zeta'_n!=zeta''_n,abs(zeta'_n)<=1,abs(zeta''_n)<=1);
$

тогда

$
  h_n lr((z))=sum_(j=2)^oo
  frac(z^(j-1) [(zeta'_n)^j-(zeta''_n)^j], j !(zeta'_n-zeta''_n))
  ≪ sum_(j=2)^oo frac(z^(j-1), (j-1)!)=e^z-1
$
<eq:basis-exponential-divided-difference>

и, следовательно, система
$lr({z^(n-1) frac(e^(z zeta'_n)-e^(z zeta''_n), zeta'_n-zeta''_n)})$
полна в круге $abs(z)<ln 2$.

#appendix-point()<pt:basis-derivative-uniqueness>
Из п. @pt:basis-perturbation-completeness с помощью теоремы
@thm:appendix-duality-principle вытекают соответствующие теоремы единственности.

Именно, беря $F(z,zeta)=e^(z zeta)$, $abs(z)<R$, $abs(zeta)<oo$, замечаем, что
$z^n e^(z zeta_n)=limits(Lambda_n)_zeta (e^(z zeta))$, где
$limits(Lambda_n)_zeta lr((phi))=phi^((n)) lr((zeta_n))$, и так как по п.
@pt:basis-perturbation-completeness система $lr({z^n e^(z zeta_n)})$ полна в
круге $abs(z)<R=ln 2$, то система функционалов $lr({limits(Lambda_n)_zeta})$
обладает свойством единственности по отношению к множеству $Omega$,
образованному здесь всеми целыми функциями класса ниже $[1,ln 2]$ (см. п.
@pt:appendix-coefficient-multiplier-ranges). Итак, если для целой функции
$phi(zeta)$ класса ниже $[1,ln 2]$ имеем $phi^((n)) lr((zeta_n))=0$, где
$abs(zeta_n)<=1$, то $phi(zeta)=0$ (ср. п.
@pt:basis-moving-derivative-functionals).

Точно так же, замечая, что
$z^(n-1) frac(e^(z zeta'_n)-e^(z zeta''_n), zeta'_n-zeta''_n)
=limits(tilde(Lambda)_n)_zeta (e^(z zeta))$, где #metadata(
  none,
)<def:basis-divided-derivative-functionals>

$
  limits(tilde(Lambda)_n)_zeta lr((phi))=
  frac(phi^((n-1)) lr((zeta'_n))-phi^((n-1)) lr((zeta''_n)), zeta'_n-zeta''_n)
  quad (n=0,1,2,dots)
$

и $phi^((-1)) lr((zeta))=integral_0^zeta phi(zeta) dif zeta$, заключаем, что и
система функционалов $lr({limits(tilde(Lambda)_n)_zeta})$ обладает свойством
единственности по отношению к множеству целых функций класса ниже $[1,ln 2]$.
Это предложение может быть формулировано также следующим
образом#appendix-note()[
  #bib-mention("Boas1940UnivalentDerivatives")
  Вторая из заметок, упомянутых в сноске
  #appendix-note-ref[@note:appendix-author-22].
]<note:appendix-author-23>:

Всякая #metadata(none)<thm:boas-univalent-derivative-subsequence>
целая трансцендентная функция класса ниже $[1,ln 2]$ обладает
подпоследовательностью производных, однолистных в единичном круге.

В самом деле, допуская противное, мы должны заключить, что, начиная с некоторого
$n$, $n>=N-1$, выполняются соотношения вида $limits(tilde(Lambda)_n)_zeta=0$
(при соответствующем выборе пар точек $zeta'_n$, $zeta''_n$,
#source(601)
$abs(zeta'_n)<=1$, $abs(zeta''_n)<=1$). Но $phi^((N)) lr((zeta))$ — целая
функция класса ниже $[1,ln 2]$, если $phi(zeta)$ — целая функция класса ниже
$[1,ln 2]$. Отсюда $phi^((N)) lr((zeta))=0$ и $phi(zeta)$ есть полином вопреки
предположению. Заметим, что константа $ln 2$ в последней теореме не может быть
заменена константой, превышающей $frac(pi, 2)$, ибо производные функции
$sin((frac(pi, 2)+epsilon) z)$, $epsilon>0$, принадлежащей классу
$[1,frac(pi, 2)+epsilon]$, не являются однолистными в единичном круге.

#appendix-point()<pt:basis-coefficient-transmutation>
Из теорем единственности предыдущего пункта можно с помощью теоремы
@thm:appendix-duality-principle получить теоремы полноты более общие, чем
теоремы п. @pt:basis-perturbation-completeness (одна из таких более общих теорем
приведена в п. @pt:basis-moving-derivative-functionals). Обобщенные теоремы
полноты с помощью все той же теоремы @thm:appendix-duality-principle дадут в
свою очередь обобщение теорем единственности п. @pt:basis-derivative-uniqueness.
Мы предпочтем, однако, провести охарактеризованные здесь рассуждения в более
общем виде. Пусть $h_n lr((z))=sum_(j=1)^oo h_j^((n)) z^j$ — целые функции
класса ниже $[1,oo]$, допускающие мажоранту $h(z)=sum_(j=1)^oo h_j z^j$ (не
обязательно целую), и пусть $abs(h(z))<1$ при $abs(z)<R$. Тогда по
@thm:boas-majorant-completeness[теореме] п. @pt:basis-perturbation-completeness
система
$lr({z^n+z^n h_n lr((z))=z^n+sum_(j=1)^oo h_j^((n)) z^(n+j)})$
полна в круге $abs(z)<R$. Рассмотрим выражения

$
  limits(Lambda^((n)))_zeta lr((phi))=phi^((n)) lr((0))
  +sum_(j=1)^oo h_j^((n)) phi^((n+j)) lr((0)).
$
<eq:basis-generalized-derivative-functionals>

Записывая $limits(Lambda^((n)))_zeta lr((phi))$ в виде
$limits(Lambda^((n)))_zeta lr((phi))=sum_(j=0)^oo
frac(eta_j^((n)) phi^((j)) lr((0)), j !)$ и замечая, что при $j>n$
$root(j, abs(eta_j^((n))))=root(j, abs(h_(j-n)^((n))) dot j !)<c_n$ в силу того,
что $j root(j, abs(h_j^((n))))<c'_n$ (а это в свою очередь обозначает, что
$h_n lr((z))$ принадлежит к классу ниже $[1,oo]$), заключаем, что
$limits(Lambda^((n)))_zeta lr((phi))$ являются линейными функционалами в
пространстве целых функций. Но

$
  z^n+sum_(j=1)^oo h_j^((n)) z^(n+j)=limits(Lambda^((n)))_zeta (e^(z zeta))
  quad (n=0,1,2,dots)
$

и в силу полноты этой системы функций в круге $abs(z)<R$ заключаем, что система
функционалов

$
  lr(
    {limits(Lambda^((n)))_zeta lr((phi))=phi^((n)) lr((0))
      +sum_(j=1)^oo h_j^((n)) phi^((n+j)) lr((0))}
  )
$

обладает свойством единственности по отношению к множеству всех целых функций
класса ниже $[1,R]$. Пусть теперь $f(z)$ — произвольная целая функция класса не
выше $[1,sigma]$, все
#source(602)
тейлоровские коэффициенты которой отличны от нуля. Тогда, полагая
$F(z,zeta)=f(z zeta)$, $abs(z)<frac(R, sigma)$, $abs(zeta)<oo$, мы можем
утверждать, что все функции, принадлежащие соответствующему $Omega$, суть целые
функции класса ниже $[1,R]$. Следовательно, функционалы
$limits(Lambda^((n)))_zeta lr((phi))$ обладают свойством единственности по
отношению к $Omega$, откуда вытекает, что система функций

$
  lr(
    {limits(Lambda^((n)))_zeta [f(z zeta)]=z^n f^((n)) lr((0))
      +sum_(j=1)^oo h_j^((n)) f^((n+j)) lr((0)) z^(n+j)}
  )
$

полна в круге $abs(z)<frac(R, sigma)$. Очевидно, что даже в частном случае,
когда $sigma=1$, эта система будет более общей, чем система

$ z^n+sum_(j=1)^oo h_j^((n)) z^(n+j) $

и вообще не должна рассматриваться как «близкая» к $lr({z^n})$. Но система
функций $lr({limits(Lambda^((n)))_zeta [f(z zeta)]})$ порождается функцией
$e^(z zeta)$ посредством функционалов

$
  lr(
    {limits(tilde(Lambda)^((n)))_zeta lr((phi))=
      f^((n)) lr((0)) phi^((n)) lr((0))
      +sum_(j=1)^oo h_j^((n)) phi^((n+j)) lr((0)) f^((n+j)) lr((0))}
  ).
$
<eq:basis-transmuted-derivative-functionals>

Из установленной нами полноты системы функций при $abs(z)<frac(R, sigma)$
вытекает, что система функционалов
$lr({limits(tilde(Lambda)^((n)))_zeta lr((phi))})$ обладает свойством
единственности по отношению ко всем целым функциям класса ниже
$[1,frac(R, sigma)]$. Снова — это более сильная теорема единственности, чем
установленная выше для функционалов $lr({limits(Lambda^((n)))_zeta lr((phi))})$.

Заметим, что дальнейшее применение тех же рассуждений не даст ничего нового. В
самом деле, считая для определенности, что $f(z)$ — функция класса $[1,1]$
$(sigma=1)$, мы перешли от коэффициентов вида $f^((n)) lr((0))$ в выражениях для
полученных нами систем функций и функционалов к коэффициентам вида
$[f^((n)) lr((0))]^2$, $[f^((n)) lr((0))]^3,dots$ Но последние в свою очередь
можно рассматривать как значения производных в начале координат некоторых
функций того же класса $[1,1]$.
