#import "appendix-defs.typ": *
#import "main-defs.typ": defined-term, source, symbolic-eq
#import "statements.typ": lemma, proof
#import "bibliography-style.typ": bib-authors, bib-description, bib-title

#source(611)
#appendix-point()<pt:analytic-basis-kernel-basis-necessity>
Предположим теперь, что $lr({f_n lr((z))})$ — базис $E_R$ $(R<oo)$ и
$lr({omega_n lr((zeta))})$ — функции, ассоциированные с $lr({f_n lr((z))})$.
Тогда для $abs(zeta)>=R$ функция $frac(1, zeta-z) in E_R$ должна допускать
разложение

$
  frac(1, zeta-z)
  =sum_(n=0)^oo L_n lr((frac(1, zeta-z))) f_n lr((z))
  =sum_(n=0)^oo omega_n lr((zeta)) f_n lr((z)),
$<eq:cauchy-kernel-uniform-expansion>

равномерно сходящееся по $z$ (при фиксированном $zeta$) в каждом круге
$abs(z)<=r<R$. Однако можно вывести больше, а именно, что ряд
$sum_(n=0)^oo omega_n lr((zeta)) f_n lr((z))$ сходится к $frac(1, zeta-z)$
равномерно и по $zeta$ и по $z$
#source(612)
при $abs(zeta)>=R$ и $abs(z)<=r<R$, где $r$ — любое положительное число, меньшее
$R$. Иными словами, имеем следующую теорему:

#appendix-family("kernel-necessity")
#appendix-theorem(family: "kernel-necessity")[
  Для того чтобы система $lr({f_n lr((z))})$ функций пространства $E_R$ была
  базисом $E_R$, необходимо, чтобы выполнялись условия:

  #enum(
    numbering: "(a)",
    [система $lr({f_n lr((z))})$ — базис в широком смысле слова;],
    [имеет место разложение

      $
        frac(1, zeta-z)=sum_(n=0)^oo omega_n lr((zeta)) dot f_n lr((z))
        #[#appendix-note()[
          Так как $lr({f_n lr((z))})$ — базис в широком смысле слова, то из
          сходимости этого ряда следует, что его сумма есть $frac(1, zeta-z)$.
        ]<note:appendix-author-25>],
      $

      где $lr({omega_n lr((zeta))})$ — функции, ассоциированные с
      $lr({f_n lr((z))})$, причем ряд равномерно сходится при $abs(zeta)>=R$,
      $abs(z)<=r$ для любого $r$, $0<r<R$.],
  )
]<thm:analytic-basis-kernel-necessary-conditions>

Теорема эта является прямым следствием следующей леммы, имеющей самостоятельный
интерес.

#lemma[
  Пусть $F(z,zeta)$ — функция двух комплексных переменных $z$ и $zeta$,
  аналитическая в области $abs(z)<R$, $abs(zeta)<P$, и $lr({f_n lr((z))})$ —
  базис $E_R$. Тогда имеет место разложение

  $
    F(z,zeta)=sum_(n=0)^oo phi_n lr((zeta)) f_n lr((z)),
  $<eq:basis-holomorphic-parameter-expansion>

  где $phi_n lr((zeta))$ — функции, аналитические в области $abs(zeta)<P$ и,
  более того, принадлежащие к классу $Omega$, порождаемому $F(z,zeta)$;
  разложение сходится равномерно по совокупности $z$ и $zeta$ в каждой замкнутой
  области вида $abs(z)<=r<R$, $abs(zeta)<=rho<P$. Если $F(z,zeta)$ — функция,
  аналитическая при $abs(z)<R$, $abs(zeta)<=P$, то можно утверждать, кроме того,
  что $phi_n lr((zeta))$ непрерывны (и даже бесконечно дифференцируемы) при
  $abs(zeta)<=P$, причем $sum_(n=0)^oo phi_n lr((zeta)) f_n lr((z))$ сходится
  равномерно в каждой замкнутой области вида $abs(z)<=r<R$, $abs(zeta)<=P$.
]<lem:analytic-basis-holomorphic-parameter>

#proof[
  Эта лемма получается простым применением теоремы Mazur’а и Orlicz’а
  #appendix-note()[
    @bib:MazurOrlicz1933[#bib-description("MazurOrlicz1933", mention: false)].
  ]<note:appendix-author-26>, представляющей в свою очередь распространение на
  случай пространств типа $F$ известной теоремы Banach’а—Steinhaus’а
  #appendix-note()[
    @bib:Banach1932[#bib-description("Banach1932", mention: false)]. См. также
    @bib:Zygmund1935[#bib-authors("Zygmund1935"),
      #bib-title("Zygmund1935")], 4.55.
  ]<note:appendix-author-27>. Докажем, например, вторую половину леммы (где из
  более жестких ограничений вытекают и более сильные утверждения). Пусть
  $lr({L_n})$ — линейные функционалы, биортогональные с $lr({f_n lr((z))})$. Так
  как $lr({f_n lr((z))})$ — базис $E_R$,
  #source(613)
  то ряд $sum_(n=0)^oo L_n lr((f)) dot f_n lr((z))$ сходится для любой функции
  $f(z) in E_R$ и, следовательно, в силу упомянутой теоремы
  #appendix-note-repeat[@note:appendix-author-26] семейство линейных операторов
  $lr({sum_(j=0)^n L_j lr((f)) dot f_j lr((z))})$ равностепенно непрерывно на
  $E_R$. Пусть $zeta_0$ — произвольная точка замкнутой области $abs(zeta)<=P$.
  Тогда можно указать такую ее окрестность $U_0$, что для $zeta in U_0$ будет
  выполняться неравенство

  $
    norm(sum_(j=0)^n limits(L_j)_z [F(z,zeta)-F(z,zeta_0)] f_j lr((z)))
    <frac(epsilon, 3)
  $

  для заданного $epsilon>0$ при любом натуральном $n$. Покроем множество
  $abs(zeta)<=P$ конечным числом окрестностей указанного типа: $U_k$
  $(k=1,2,dots,s)$ с центрами $zeta_k$ $(k=1,2,dots,s)$. Так как существуют
  такие натуральные числа $n_k$ $(k=1,2,dots,s)$, что

  $
    norm(sum_(j=n+1)^(n+p) limits(L_j)_z [F(z,zeta_k)] f_j lr((z)))
    <frac(epsilon, 3)
  $

  при $n>=n_k$ и любом натуральном $p$, то, обозначая $N=max(n_1, dots, n_s)$,
  будем иметь в силу установленных неравенств

  #symbolic-eq(
    "*",
    $
      norm(sum_(j=n+1)^(n+p) limits(L_j)_z [F(z,zeta)] f_j lr((z)))
      <epsilon
    $,
  )<eq:basis-uniform-parameter-tail>

  при $n>N=N(epsilon)$ и $abs(zeta)<=P$. Пусть норма $f(z) in E_R$ определяется
  посредством

  $
    norm(f(z))=sum_(n=1)^oo frac(1, 2^n) frac(m_n, 1+m_n),
    quad "где" m_n=max_(abs(z)<=r_n) abs(f(z)) quad "и" r_n->R,
  $

  и пусть $r$ — какое-либо положительное число, меньшее $R$. Если $r_(n_0)>=r$,
  то для $epsilon<frac(1, 2^(n_0+1))$ имеем
  $max_(abs(z)<=r) abs(f(z))<epsilon dot 2^(n_0+1)$, если $norm(f(z))<epsilon$.
  Итак, для $abs(z)<=r<R$ и $epsilon<frac(1, 2^(n_0+1))$, где $n_0=n_0 lr((r))$,
  имеем из соотношения
  @eq:basis-uniform-parameter-tail

  $
    abs(sum_(j=n+1)^(n+p) limits(L_j)_z [F(z,zeta)] f_j lr((z)))
    <epsilon dot 2^(n_0+1)
  $

  при $abs(zeta)<=P$ и $n>N=N(epsilon)$. Мы получим все утверждения леммы,
  положив

  $ limits(L_j)_z [F(z,zeta)]=phi_j lr((zeta)). $
]

#source(614)
Остается заметить, что для получения теоремы
@thm:analytic-basis-kernel-necessary-conditions следует заменить здесь $zeta$
через $frac(1, zeta)$.

#appendix-point()<pt:analytic-basis-kernel-basis-insufficiency>
Условия предыдущей теоремы не являются достаточными. Возьмем пример
интерполяционной системы полиномов $lr({P_n lr((z))})$, рассмотренный в
@pt:basis-newton-interpolation раздела
@sec:analytic-basis-independence-interpolation. Заметим прежде всего, что для
любой у. л. н. системы интерполяционных полиномов $lr({P_n lr((z))})$
ассоциированные функции $lr({omega_n lr((zeta))})$ выражаются формулами

$
  omega_n lr((zeta))=frac(1, P_(n+1) lr((zeta)))
  quad (n=0,1,2,dots).
$<eq:newton-associated-reciprocal>

В самом деле, здесь при $abs(zeta)>=R$

$
  omega_n lr((zeta))=L_n lr((frac(1, zeta-z)))
  =frac(1, 2 pi i)
  limits(integral)_(abs(z)=r>max(abs(c_1), dots, abs(c_(n+1))))
  frac(dif z, (zeta-z) P_(n+1) lr((z)))
  =frac(1, P_(n+1) lr((zeta))).
$

Поэтому ряд из условия (b) имеет здесь следующий вид:

$ sum_(n=0)^oo frac(P_n lr((z)), P_(n+1) lr((zeta))). $

Но в нашем случае $R=1$, $c_n=0$ при $n!=k^2$ и $c_(k^2)=rho_k=frac(k+1, k+2)$
$(k=0,1,2,dots)$. Поэтому при $abs(z)<=r<1$, $abs(zeta)>=1$ имеем

$
  abs(frac(P_n lr((z)), P_(n+1) lr((zeta))))
  =frac(
    abs(z)^(n-[sqrt(n)]) product_(k=1)^[sqrt(n)] abs(z-rho_k),
    abs(zeta)^(n+1-[sqrt(n+1)]) product_(k=1)^[sqrt(n+1)] abs(zeta-rho_k)
  )
  <=frac(
    r^(n-[sqrt(n)]) dot 2^([sqrt(n)]+1),
    product_(k=1)^[sqrt(n+1)] (1-rho_k)
  )
  \ =r^(n-[sqrt(n)]) dot 2^[sqrt(n)] lr(([sqrt(n+1)]+2)) !;
$<eq:newton-sparse-kernel-bound>

последняя же величина есть общий член сходящегося ряда. Итак, ряд
$sum_(n=0)^oo omega_n lr((zeta)) f_n lr((z))$ в нашем примере равномерно
сходится при $abs(z)<=r<1$, $abs(zeta)>=1$. Кроме того, сумма его равна
$frac(1, zeta-z)$, так как он является разложением именно этой функции по
элементам $lr({f_n lr((z))=P_n lr((z))})$, образующим базис в широком смысле
слова (см. @pt:analytic-basis-kernel-basis-necessity этого раздела). Таким
образом, все условия предыдущей теоремы действительно выполнены, хотя
$lr({P_n lr((z))})$ не является базисом.

#appendix-point()<pt:analytic-basis-inward-basis-continuation>
Допустим теперь, что $lr({f_n lr((z))})$ — полная у. л. н. система функций
пространства $E_R$, причем ассоциированные функции $lr({omega_n lr((zeta))})$
являются аналитическими при $abs(zeta)>l$, где $0<=l<R$. Тогда система
$lr({f_n lr((z))})$ будет полной и у. л. н. системой также и для
#source(615)
любого $E_r$, $l<r<=R$. В самом деле, полнота сохраняется, очевидно, независимо
от каких-либо гипотез об $lr({omega_n})$ для всех $E_r$, $r<R$. Что касается
свойства у. л. н., то оно следует из соотношений

$
  frac(1, 2 pi i) integral_(R>abs(zeta)=rho>l)
  omega_n lr((zeta)) f_m lr((zeta)) dif zeta=delta_(n m)
  \ quad (n=0,1,2,dots; m=0,1,2,dots).
$<eq:continued-basis-biorthogonality>

Допустим еще, что имеет место разложение

$
  frac(1, zeta-z)=sum_(n=0)^oo omega_n lr((zeta)) f_n lr((z))
$<eq:inward-basis-kernel-expansion>

равномерно для $abs(zeta)>=rho$, $abs(z)<=r$, где $rho$ и $r$ — любая пара
чисел, удовлетворяющая соотношениям $0<r<R$, $rho>max(r, l)$. Тогда
$lr({f_n lr((z))})$ является базисом для любого $E_r$, $l<r<=R$. (Мы будем
говорить в этом случае, что $lr({f_n lr((z))})$ — #defined-term[#metadata(
    none,
  )<def:inward-continuable-analytic-basis>
  продолжаемый (внутрь) базис] $E_R$.) В самом деле, для $f(z) in E_r$ при
$abs(z)<=r'<r$

$
  f(z)=frac(1, 2 pi i)
  limits(integral)_(r>abs(zeta)=rho'>max(l, r')) frac(f(zeta), zeta-z) dif zeta
  \ =frac(1, 2 pi i) limits(integral)_(abs(zeta)=rho')
  sum_(n=0)^oo omega_n lr((zeta)) f_n lr((z)) f(zeta) dif zeta
  =sum_(n=0)^oo
  lr(
    (frac(1, 2 pi i) limits(integral)_(abs(zeta)=rho')
      f(zeta) omega_n lr((zeta)) dif zeta)
  ) f_n lr((z))
$<eq:inward-basis-cauchy-coefficients>

— равномерно сходящееся разложение $f(z)$ по функциям $lr({f_n lr((z))})$.
Единственность разложения следует из у. л. н. системы.

Обратно, допустим, что $lr({f_n lr((z))})$ — система функций $E_R$, являющаяся
базисом для всех пространств $E_r$, $0<=l<r<=R$. Тогда она полна и обладает
свойством у. л. н. для каждого из этих пространств. Кроме того, по теореме
@thm:analytic-basis-kernel-necessary-conditions имеют место разложения

$
  frac(1, zeta-z)=sum_(n=0)^oo omega_(r,n) lr((zeta)) dot f_n lr((z)),
$

равномерно сходящиеся при $abs(zeta)>=r$ и $abs(z)<=r'<r$. Сравнивая два
разложения

$
  frac(1, zeta-z)=sum_(n=0)^oo omega_(r,n) lr((zeta)) f_n lr((z))
  quad "и" quad
  frac(1, zeta-z)=sum_(n=0)^oo omega_(R,n) lr((zeta)) f_n lr((z))
$

при $abs(zeta)>=R$ и $abs(z)<r$, убеждаемся в силу свойства у. л. н. системы
$lr({f_n lr((z))})$, что

$
  omega_(r,n) lr((zeta))=omega_(R,n) lr((zeta))=omega_n lr((zeta))
  quad (n=0,1,2,dots; l<r<=R),
$<eq:associated-function-continuation>

#source(616)
откуда следует далее, что все функции $omega_n lr((zeta))$ являются
аналитическими при $abs(zeta)>l$ (ибо функции $omega_(r,n) lr((zeta))$ —
аналитические при $abs(zeta)>l_(r,n)$, где $l_(r,n)<r$). Сопоставляя сказанное,
приходим к теореме:

#appendix-family("inward-kernel-characterization")
#appendix-theorem(family: "inward-kernel-characterization")[
  Для того чтобы система функций $lr({f_n lr((z))})$ пространства $E_R$ была
  базисом для каждого из пространств $E_r$, $l<r<=R$, необходимо и достаточно,
  чтобы:

  #enum(
    numbering: n => ("(α)", "(β)", "(γ)").at(n - 1),
    [эта система была полной у. л. н. системой пространства $E_R$;],
    [ассоциированные функции $lr({omega_n lr((zeta))})$ были аналитическими при
      $abs(zeta)>l$;],
    [имело место разложение
      $frac(1, zeta-z)=sum_(n=0)^oo omega_n lr((zeta)) f_n lr((z))$, равномерно
      сходящееся при $abs(z)<=r$, $abs(zeta)>=rho$, где $r$ и $rho$ — любые
      числа, удовлетворяющие условиям: $0<r<R$, $rho>max(r, l)$.],
  )
]<thm:analytic-basis-inward-kernel-characterization>

#appendix-point()<pt:analytic-basis-polynomial-kernel-criterion>
В случае, когда $f_n lr((z))$ — полином степени $n$ (точно! $n=0,1,2,dots$), в
формулировке достаточных условий можно не требовать, чтобы сумма равномерно
сходящегося ряда $sum_(n=0)^oo omega_n lr((zeta)) f_n lr((z))$ равнялась
$frac(1, zeta-z)$. В самом деле, в рассматриваемом частном случае

$
  z^j=sum_(n=0)^j l_n^((j)) f_n lr((z))
  quad (l_n^((j))=0 quad "при" n>j)
$<eq:polynomial-triangular-monomial-expansion>

и, следовательно, по теореме Вейерштрасса о двойном степенном ряде

$
  sum_(n=0)^oo omega_n lr((zeta)) f_n lr((z))
  =sum_(n=0)^oo sum_(j=0)^oo frac(l_n^((j)) f_n lr((z)), zeta^(j+1))
  \ =sum_(j=0)^oo lr(
    (frac(1, zeta^(j+1)) sum_(n=0)^oo
      l_n^((j)) f_n lr((z)))
  )
  =sum_(j=0)^oo frac(z^j, zeta^(j+1))=frac(1, zeta-z).
$

В виде простой иллюстрации к теореме
@thm:analytic-basis-inward-kernel-characterization рассмотрим систему
#defined-term[#metadata(none)<eq:geometric-partial-sum-system>
  $lr({f_n lr((z))=1+dots+z^n})$] в пространстве $E_R$, $R>1$. Это — полная
система функций. В свойстве у. л. н. убеждаемся, строя биортогональную систему
функционалов

$
  L_n lr((f))=frac(f^((n)) lr((0)), n !)
  -frac(f^((n+1)) lr((0)), (n+1) !)
  quad (n=0,1,2,dots).
$<eq:geometric-partial-sum-functional>

Здесь ассоциированные функции имеют вид

$
  omega_n lr((zeta))=L_n lr((frac(1, zeta-z)))
  =frac(1, zeta^(n+1))-frac(1, zeta^(n+2))
  quad (n=0,1,2,dots).
$<eq:geometric-partial-sum-associated>

#source(617)
Они являются аналитическими при $abs(zeta)>0$ и во всяком случае вне единичного
круга. Наконец, ряд $sum_(n=0)^oo omega_n lr((zeta)) f_n lr((z))$ можно записать
в виде

$
  sum_(n=0)^oo frac(1-z^(n+1), 1-z) frac(zeta-1, zeta^(n+2)).
$<eq:geometric-partial-sum-kernel>

Очевидно, этот ряд равномерно сходится при $abs(z)<=r$, $abs(zeta)>=rho$, где
$rho>max(r, 1)$. Согласно замечанию этого пункта можно не проверять, что сумма
ряда равна $frac(1, zeta-z)$. Итак, система $lr({1+z+dots+z^n})$ является
базисом для любого $E_r$, $r>1$.

Заметим, что в этом примере ряд $sum_(n=0)^oo omega_n f_n lr((z))$ расходится
при $abs(zeta)=1$, $zeta!=1$, $abs(z)<=r'<1$. Поэтому в силу теоремы
@thm:analytic-basis-inward-kernel-characterization система $lr({1+z+dots+z^n})$
не может быть базисом для $E_1$. Она перестает быть здесь даже и базисом в
широком смысле слова, так как $L_n lr((frac(1, 1-z)))=0$ $(n=0,1,2,dots)$.
Конечно, эта система сохраняет полноту и свойство у. л. н. в любом пространстве
$E_r$, $0<r<oo$.

#appendix-point()<pt:analytic-basis-interior-exterior-basis-duality>
Пусть $lr({f_n lr((z))})$ — полная и у. л. н. система для всех $E_r$, $l<r<=R$.
Эти условия эквивалентны тому, что $lr({f_n lr((z))})$ — полная у. л. н. система
для $E_R$ и все ассоциированные функции $lr({omega_n lr((zeta))})$ являются
аналитическими для $abs(zeta)>l$. Функции, аналитические в области $abs(zeta)>l$
и обращающиеся в нуль в бесконечно удаленной точке, образуют пространство
#defined-term[#metadata(none)<def:exterior-analytic-function-space>
  $tilde(E)_l$] типа $F$. Очевидно, что

$
  frac(1, 2 pi i) integral_(l<abs(zeta)=rho<R)
  F(zeta) f_n lr((zeta)) dif zeta=tilde(L)_n lr((F))
  quad (n=0,1,2,dots)
$<eq:exterior-basis-contour-pairing>

представляют линейные функционалы на $tilde(E)_l$, биортогональные с
$lr({omega_n lr((zeta))})$. Отсюда следует, что $lr({omega_n lr((zeta))})$
представляет у. л. н. систему в $tilde(E)_l$ (и даже в каждом пространстве
$tilde(E)_rho$, $l<=rho<R$). Если же функции $lr({f_n lr((z))})$ образуют еще и
базис $E_r$, $l<r<=R$, т. е. если имеет место разложение

$ frac(1, zeta-z)=sum_(n=0)^oo omega_n lr((zeta)) f_n lr((z)) $

равномерно при $abs(z)<=r$, $abs(zeta)>=rho$, $0<r<R$, $rho>max(l, r)$, то
$lr({omega_n lr((zeta))})$ также образует базис в каждом $tilde(E)_rho$,
$l<=rho<R$, что вытекает
#source(618)
непосредственно из представления интегралом Коши функции $F(z) in tilde(E)_rho$:

$
  F(zeta)=frac(1, 2 pi i)
  integral_(rho<abs(z)=rho'<R) frac(F(z) dif z, zeta-z)
  =sum_(n=0)^oo frac(1, 2 pi i) integral_(abs(z)=rho')
  F(z) f_n lr((z)) dif z dot omega_n lr((zeta)).
$<eq:exterior-basis-cauchy-expansion>

В частности, допустим, что функции $lr({f_n lr((z))})$, образующие продолжаемый
(внутрь) базис $E_R$, имеют вид

$
  f_n lr((z))=z^n+a_n^((1)) z^(n+1)+dots=z^n phi_n lr((z)),
$<eq:triangular-interior-basis>

где $phi_n lr((z))$ — функции, аналитические в единичном круге и удовлетворяющие
условиям $phi_n lr((0))=1$ $(n=0,1,2,dots)$. Тогда легко проверить, что
ассоциированные функции $lr({omega_n lr((zeta))})$ будут иметь вид

$
  omega_n lr((zeta))=frac(1, zeta^(n+1))+frac(alpha_n^((1)), zeta^n)
  +dots+frac(alpha_n^((n)), zeta)
  quad (n=0,1,2,dots).
$<eq:associated-reciprocal-polynomial>

В силу сказанного выше функции $lr({f_n lr((z))})$ образуют базис для $E_r$
$(l<r<=R)$ тогда и только тогда, когда функции $lr({omega_n lr((zeta))})$
образуют базис $tilde(E)_rho$ $(l<=rho<R)$. Но, заменяя $zeta$ через
$frac(1, z)$, полагая $omega_n lr((frac(1, z)))=phi_(n+1) lr((z))$
$(n=0,1,2,dots)$ и $1=phi_0 lr((z))$, убеждаемся, что задача отыскания всех
продолжаемых базисов пространства $E_R$, имеющих вид
$lr({f_n lr((z))=z^n+a_n^((1)) z^(n+1)+dots})$, полностью эквивалентна задаче
отыскания всех продолжаемых базисов пространства $E_r$ $(r>frac(1, R))$, имеющих
вид #defined-term[#metadata(none)<eq:reciprocal-polynomial-inversion>
  $lr({phi_(n+1) lr((z))=z^(n+1)+alpha_n^((1)) z^n+dots+alpha_n^((n)) z})$].

#appendix-point()<pt:analytic-basis-basis-functional-uniqueness>
Остановимся на требовании единственности, входящем в определение базиса (в
широком и узком смысле слова). Пусть $lr({f_n lr((z))})$ — полная у. л. н.
система в $E_R$ и $lr({L_n})$ — биортогональная с $lr({f_n lr((z))})$ система
функционалов. Упомянутое требование единственности заключается в том, что из
$L_n lr((f))=0$ и $f(z) in E_R$ должно следовать, что $f(z)=0$.

В частности, это должно иметь место для функций, принадлежащих к $E_(R')$,
$R'>R$. Но функция $f(z) in E_(R')$, $R'>R$, порождается некоторым линейным
функционалом, определенным на $tilde(E)_R$, из $frac(1, zeta-z)$. Поэтому по
теореме @thm:appendix-duality-principle требование единственности может
выполняться лишь при условии полноты системы функций
$limits(L_n)_z lr((frac(1, zeta-z)))=omega_n lr((zeta))$ в пространстве
$tilde(E)_R$. Заметим, что a priori нет оснований утверждать, что полнота
$lr({omega_n lr((zeta))})$ в $tilde(E)_R$ достаточна для того, чтобы система
$lr({L_n})$ обладала свойством единственности в $E_R$. Действительно, по теореме
@thm:appendix-duality-principle единственность обеспечена лишь
#source(619)
по отношению к классу $O$ функций, порожденных из $frac(1, zeta-z)$ посредством
функционалов, определенных в $tilde(E)_R$; класс $O$ совпадает здесь с
совокупностью всех функций, аналитических в замкнутом круге $abs(z)<=R$. Простой
пример подтверждает, что полнота $lr({omega_n lr((zeta))})$ в $tilde(E)_R$
недостаточна для того, чтобы система $lr({L_n})$ обладала свойством
единственности в $E_R$. Пусть $f_n lr((z))=1+dots+z^n$ и $R=1$. Здесь

$
  L_n lr((f))=frac(f^((n)) lr((0)), n !)
  -frac(f^((n+1)) lr((0)), (n+1) !),
  quad omega_n lr((zeta))=frac(1, zeta^(n+1))-frac(1, zeta^(n+2))
  quad (n=0,1,2,dots),
$

и система $lr({omega_n lr((z))})$ полна в $tilde(E)_1$ (действительно,

$
  frac(1, zeta^(n+1))
  =lr((frac(1, zeta^(n+1))-frac(1, zeta^(n+2))))
  +lr((frac(1, zeta^(n+2))-frac(1, zeta^(n+3))))+dots,
  quad abs(zeta)>1).
$<eq:associated-function-telescoping>

Однако свойством единственности в $E_1$ функционалы $lr({L_n})$ не обладают; из
$L_n lr((f))=0$ $(n=0,1,2,dots)$ следует только, что #defined-term[#metadata(
    none,
  )<eq:geometric-basis-annihilator>
  $f(z)=frac(c, 1-z)$].

Мы получим по той же теореме @thm:appendix-duality-principle достаточное условие
для единственности в $E_R$ (и даже для единственности в $E_r$, $l<r<=R$), если
предположим, что функции $lr({omega_n lr((zeta))})$ являются аналитическими при
$abs(zeta)>l$, $l<R$ и что система $lr({omega_n lr((zeta))})$ полна в
$tilde(E)_l$. Резюмируя, получаем следующее предложение:

#appendix-family("associated-completeness-uniqueness")
#appendix-theorem(family: "associated-completeness-uniqueness")[
  Для того чтобы система линейных функционалов $lr({L_n})$, биортогональная с
  системой функций $lr({f_n lr((z))}) subset E_R$, обладала свойством
  единственности в $E_R$, необходимо (но не достаточно), чтобы система
  ассоциированных функций $lr({omega_n lr((zeta))})$ была полна в $tilde(E)_R$.
  Если система $lr({omega_n lr((zeta))})$ полна в $tilde(E)_l$, $0<=l<R$, то
  система $lr({L_n})$ обладает свойством единственности в каждом $E_r$,
  $l<r<=R$.
]<thm:analytic-basis-associated-completeness-uniqueness>

#appendix-point()<pt:analytic-basis-broad-basis-duality>
Из изложенного в @pt:analytic-basis-interior-exterior-basis-duality и
@pt:analytic-basis-basis-functional-uniqueness следует, что если
$lr({f_n lr((z))})$ — базис в широком смысле слова для каждого $E_r$, $l<r<=R$,
то и система ассоциированных функций $lr({omega_n lr((zeta))})$ будет базисом в
широком смысле слова для $tilde(E)_r$, $l<=r<R$. В самом деле, выполнение
указанного условия означает прежде всего, что система $lr({f_n lr((z))})$ —
полная и у. л. н. система для каждого $E_r$, $l<r<=R$. Поэтому
$lr({omega_n lr((zeta))})$ — у. л. н. система для всех $tilde(E)_r$ $(l<=r<R)$.
Далее, из того, что $lr({f_n lr((z))})$ — базис в широком смысле слова, следует,
что система функционалов $lr({L_n})$, биортогональная с $lr({f_n lr((z))})$,
обладает свойством единственности для $E_r$, $l<r<=R$; поэтому (теорема
@thm:analytic-basis-associated-completeness-uniqueness) система
$lr({omega_n lr((zeta))})$ полна в $tilde(E)_r$, $l<=r<R$. Наконец, так как
система $lr({f_n lr((z))})$ полна в $E_r$, $l<r<=R$, то из той же теоремы
@thm:analytic-basis-associated-completeness-uniqueness (в которой системы
$lr({f_n lr((z))})$ и $lr({omega_n lr((zeta))})$ можно поменять ролями) следует,
что
#source(620)
система линейных функционалов $lr({Lambda_n})$, определенных на $tilde(E)_r$
$(l<=r<R)$ и биортогональных с $lr({omega_n lr((zeta))})$, обладает свойством
единственности для каждого $tilde(E)_r$ $(l<=r<R)$.

Во всем этом рассуждении $lr({omega_n lr((zeta))})$ и $lr({f_n lr((z))})$ можно
поменять ролями (так как свойство ассоциированности взаимно).

Установленное здесь соотношение позволяет, в частности, доказать следующее
предложение:

#appendix-family("generalized-faber-broad-basis")
#appendix-theorem(family: "generalized-faber-broad-basis")[
  Пусть $F(z)=z+c_0+frac(c_1, z)+dots$ $(abs(z)>l)$ и

  $ phi(z)=1+frac(d_1, z)+frac(d_2, z^2)+dots quad (abs(z)>l) $

  — не обращающиеся в нуль функции, и пусть

  $
    p_n lr((z))=z^n+alpha_1^((n)) z^(n-1)+dots+alpha_n^((n))
    quad (n=0,1,2,dots)
  $<eq:generalized-faber-polynomial-definition>

  — полиномы, представляющие совокупность членов с неотрицательными показателями
  степеней в лорановских разложениях функций $frac([F(z)]^n F' lr((z)), phi(z))$
  $(n=0,1,2,dots)$ (в окрестности точки $z=oo$). Для того чтобы система
  $lr({p_n lr((z))})$ была базисом в широком смысле слова для каждого из
  пространств $E_r$, $r>l$, необходимо и достаточно, чтобы $F(z)$ была
  однолистной в области $abs(z)>l$.
]<thm:analytic-basis-generalized-faber-broad-basis>

#proof[
  Заметим сначала, что полиномы $lr({p_n lr((z))})$ представляют у. л. н.
  систему в $E_r$, $r>l$, причем ассоциированные с ними функции имеют вид
  #defined-term[#metadata(none)<eq:generalized-faber-associated-functions>
    $omega_n lr((z))=frac(phi(z), [F(z)]^(n+1))$].

  В самом деле, введя обозначение

  $
    frac([F(z)]^n F' lr((z)), phi(z))-p_n lr((z))
    =Delta_n lr((z))=frac(delta_1, z)+frac(delta_2, z^2)+dots
    quad (abs(z)>l),
  $

  получаем

  #symbolic-eq(
    "*",
    $
      frac(1, 2 pi i) integral_(abs(z)=rho>l)
      omega_n lr((z)) p_m lr((z)) dif z
      =frac(1, 2 pi i) integral_(abs(z)=rho>l)
      omega_n lr((z)) [p_m lr((z))+Delta_m lr((z))] dif z
      \ =frac(1, 2 pi i) integral_(abs(z)=rho>l)
      frac(phi(z), [F(z)]^(n+1)) dot frac([F(z)]^m dot F' lr((z)), phi(z)) dif z
      =delta_(n m)
      \ quad (n=0,1,2,dots; m=0,1,2,dots),
    $,
  )<eq:generalized-faber-biorthogonality>

  откуда и следует наше утверждение. Если $lr({p_n lr((z))})$ — базис в широком
  смысле слова в каждом $E_r$, $r>l$, то по предыдущему $lr({omega_n lr((z))})$
  также базис в широком смысле слова для каждого $tilde(E)_r$, $r>=l$. Но если
  допустить, что $F(z_1)=F(z_2)$, $abs(z_1)>l$, $abs(z_2)>l$, $z_1!=z_2$, т. е.
  что $F(z)$ не однолистна в области $abs(z)>l$, то любая функция $psi(z)$,
  принадлежащая замкнутой линейной оболочке
  $lr({omega_n lr((z))=frac(phi(z), [F(z)]^(n+1))})$,
  #source(621)
  будет удовлетворять условию $psi(z_1):psi(z_2)=phi(z_1):phi(z_2)$. Это
  противоречит свойству полноты системы $lr({omega_n lr((z))})$ в пространстве
  $tilde(E)_l$. Итак, необходимость условия теоремы доказана.

  Чтобы доказать его достаточность, допустим, что $F(z)$ однолистна в области
  $abs(z)>l$.

  Докажем сначала полноту $lr({omega_n lr((z))=frac(phi(z), [F(z)]^(n+1))})$ в
  $tilde(E)_l$ (а следовательно, и в любом $tilde(E)_r$, $r>l$); для этого
  произведем преобразование $z=F^(-1) lr((w))$. Оно переведет $abs(z)>l$ в
  некоторую односвязную область $G$, содержащую точку $w=oo$, функции
  $lr({omega_n lr((z))})$ — в функции
  $lr({frac(phi lr([F^(-1) lr((w))]), w^(n+1))})$ и пространство $tilde(E)_l$ —
  в пространство функций, аналитических в $G$ и обращающихся в нуль в точке
  $w=oo$. Так как система $lr({frac(phi lr([F^(-1) lr((w))]), w^(n+1))})$,
  очевидно, полна в преобразованном пространстве (по теореме Рунге), то и
  первоначальная система $lr({omega_n lr((z))})$ полна в $tilde(E)_l$; у. л. н.
  этой системы следует из соотношений биортогональности
  @eq:generalized-faber-biorthogonality, указывающих, что система
  $lr({omega_n lr((z))})$ ассоциирована с $lr({p_n lr((z))})$. Наконец, свойство
  единственности линейных функционалов, биортогональных с
  $lr({omega_n lr((z))})$ (в каждом из $tilde(E)_r$, $r>=l$), вытекает (по
  теореме @thm:analytic-basis-associated-completeness-uniqueness) из полноты
  системы ассоциированных функций
  $lr({p_n lr((z))=z^n+alpha_1^((n)) z^(n-1)+dots+alpha_n^((n))})$
  (в каждом $E_r$). Итак, система $lr({p_n lr((z))})$ представляет базис в
  широком смысле слова для каждого $E_r$, $r>l$. Достаточность условия теоремы
  доказана.
]

