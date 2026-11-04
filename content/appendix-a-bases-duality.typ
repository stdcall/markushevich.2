#import "appendix-defs.typ": *
#import "main-defs.typ": defined-term, idx, source
#import "statements.typ": proof, properties
#import "bibliography-style.typ": bib-description, bib-mention, bib-title
#import "bibliography-data.typ": bibliography-data

#source(578)
#appendix-start()[
  О базисе в пространстве аналитических функций
]<app:analytic-function-bases>
#bib-mention("Markushevich1945Basis")
#context {
  let article = bibliography-data.at("Markushevich1945Basis")
  align(center, [
    (#article.journaltitle, т.~#article.volume.split("(").first(),
    №~#article.number, #article.year)
  ])
}
#idx(
  "Базис",
  "в пространстве аналитических функций",
  target: <app:analytic-function-bases>,
)
#idx(
  "Пространство",
  "аналитических функций",
  "базис",
  target: <app:analytic-function-bases>,
)

#appendix-section()<sec:appendix-basis-foundations>

#appendix-point()<pt:appendix-analytic-function-space>
Рассмотрим множество всех однозначных функций комплексного переменного $z$,
аналитических в круге $abs(z)<R$ $(0<R<=oo)$. Если $lr({r_n})$ — какая-либо
монотонно возрастающая последовательность положительных чисел, удовлетворяющая
условию $lim_(n->oo) r_n=R$, то, определяя
#defined-term[#metadata(none)<def:appendix-analytic-function-space>норму]
аналитической функции $f(z)$ посредством соотношения
#idx(
  "Норма",
  "соответствующая равномерной сходимости внутри области",
  target: <def:appendix-analytic-function-space>,
)

$
  norm(f(z))=sum_(n=1)^oo frac(1, 2^n)
  frac(max_(abs(z)<=r_n) abs(f(z)), 1+max_(abs(z)<=r_n) abs(f(z))),
$

мы сможем рассматривать это множество как линейное пространство $E_R$ типа
$F$#appendix-note()[
  Основные определения и факты функционального анализа даны в книге S. Banach’а
  (#bib-description("Banach1932")).
]<note:appendix-author-1>. Сходимость в этом пространстве, в соответствии с
принятой нормой, определяется как равномерная сходимость последовательности
аналитических функций на каждом компакте круга $abs(z)<R$. Пространство это,
очевидно, не будет пространством Банаха. Известно#appendix-note()[
  #bib-description("Urysohn1924HolomorphicClasses").
]<note:appendix-author-2>, что ни при каком определении нормы мы не сможем
прийти здесь к пространству Банаха, если сходимость принимать в указанном
смысле.

#appendix-point()<pt:appendix-continuous-dual>
Линейный функционал, определенный на $E_R$, можно всегда представить в виде

#appendix-eq($ L(f)=sum_(n=0)^oo l_n frac(f^((n)) lr((0)), n !) $)
<eq:appendix-dual-functional-series>

где $limsup_(n->oo) root(n, abs(l_n))=l<R$. В самом деле, если последнее условие
выполнено, то ряд @eq:appendix-dual-functional-series сходится для любой
$f(z) in E_R$ (так как
#source(579)
$limsup_(n->oo) root(n, abs(frac(f^((n)) lr((0)), n !)))<=frac(1, R)$); поэтому
его сумма определяет функционал на $E_R$, очевидно, аддитивный. Далее, если
$l<r<R$, то

$
  sum_(n=0)^oo abs(l_n frac(f^((n)) lr((0)), n !))
  <=max_(abs(z)<=r) abs(f(z)) sum_(n=0)^oo frac(abs(l_n), r^n)
$

и, следовательно,

$ abs(L(f))<=max_(abs(z)<=r) abs(f(z)) sum_(n=0)^oo frac(abs(l_n), r^n). $
<eq:appendix-functional-continuity-bound>

Отсюда заключаем, что #metadata(none)
<prop:appendix-dual-coefficient-characterization>
$L(f)->0$ при $f(z)->theta$ ($theta$ — нуль пространства $E_R$, т. е. функция,
тождественно равная нулю). Итак, $L(f)$ — линейный функционал. Обратно, если
$L(f)$ — какой-либо линейный функционал на $E_R$, то, полагая $L(z^n)=l_n$,
имеем

$
  L(f)=L lr((sum_(n=0)^oo frac(f^((n)) lr((0)), n !) z^n))
  =sum_(n=0)^oo l_n frac(f^((n)) lr((0)), n !).
$

Если допустить, что #metadata(none)<eq:appendix-dual-coefficient-necessity>
$limsup_(n->oo) root(n, abs(l_n))>=R$, то тогда существует бесконечная
подпоследовательность отличных от нуля чисел $l_(n_j)$ из $lr({l_n})$, для
которых $lim_(j->oo) root(n_j, abs(l_(n_j)))>=R$. Функция
$F(z)=sum_(j=0)^oo frac(z^(n_j), l_(n_j))$ принадлежит $E_R$, и поэтому ряд
$sum_(j=0)^oo frac(1, l_(n_j)) l_(n_j)$ должен сходиться, что, очевидно,
невозможно. Следовательно, $limsup_(n->oo) root(n, abs(l_n))<R$.

В силу доказанного условия функция

#appendix-eq($ omega(zeta)=sum_(n=0)^oo frac(l_n, zeta^(n+1)) $)
<eq:appendix-dual-associated-kernel>

является аналитической в бесконечно удаленной точке, причем $omega(oo)=0$.
Поэтому $L(f)$ можно представить также в виде#appendix-note()[
  Ср. #bib-description("Fantappie1930AnalyticFunctionals").
]<note:appendix-author-3>

$
  L(f)=frac(1, 2 pi i) integral_(l<abs(zeta)=rho<R)
  omega(zeta) f(zeta) dif zeta.
$



#appendix-point()<pt:appendix-basis-expansion-problem>
С точки зрения общих проблем теории приближения и разложения функций в ряды
пространство $E_R$ представляет особый
#source(580)
интерес. Интерес этот вполне оправдан, с одной стороны, той ролью, которую
аналитические функции играют в анализе, а с другой стороны, — весьма общим
характером пространства $E_R$, не укладывающегося в рамки банаховских
пространств. Мы займемся в этой статье проблемой базиса в $E_R$, т. е.
отысканием условий, которые нужно наложить на последовательность функций
$lr({f_n lr((z))})$ для того, чтобы всякую функцию $f(z)$, $f(z) in E_R$, можно
было представить в виде ряда

$ f(z)=sum_(n=0)^oo c_n f_n lr((z)) $

и притом единственным образом. Проблему эту удобно исследовать, расщепив ее на
ряд отдельных проблем, расположенных в порядке подчинения. К этому мы и
переходим, заметив, что более общий случай — исследование рассматриваемых здесь
проблем для пространства функций, аналитических в произвольной односвязной
области, — сводится к рассматриваемому здесь посредством конформного отображения
области на круг.

#appendix-point()<pt:appendix-complete-function-systems>
Пусть $lr({f_n lr((z))})$ — какая-нибудь последовательность функций $E_R$. Мы
назовем ее
#defined-term[#metadata(none)<def:appendix-complete-analytic-system>полной]
#appendix-note()[
  #bib-mention("Banach1932")
  В цитированной книге S. Banach’а в этом смысле употребляются термины:
  фундаментальная или замкнутая последовательность.
]<note:appendix-author-4>, если замкнутая линейная оболочка $lr({f_n lr((z))})$
совпадает с $E_R$, т. е. если каждая функция $f(z)$, $f(z) in E_R$, может быть
представлена в виде предела последовательности полиномов относительно
$lr({f_n lr((z))})$ (полиномами мы называем линейные агрегаты вида
$c_0 f_0 lr((z))+dots+c_n f_n lr((z))$).

#appendix-point()<pt:appendix-coefficient-null-condition>
Если $lr({f_n lr((z))})$ — полная последовательность (мы будем говорить иногда:
полная система), то каждая функция $f(z)$, $f(z) in E_R$, представляется в виде

#appendix-eq(
  $
    f(z)=lim_(n->oo) p_n lr((z))
    =lim_(n->oo) lr((c_0^((n)) f_0 lr((z))+dots+c_n^((n)) f_n lr((z)))).
  $,
)
<eq:appendix-polynomial-approximation>

Столбцы коэффициентов $lr({c_k^((n))})$ ($k=0,1,2,dots$, $c_k^((n))=0$ при
$n<k$), вообще говоря, расходятся. Правда, нетрудно показать, что
последовательность $lr({p_n lr((z))})$ можно всегда выбрать так, что
$lim_(n->oo) c_k^((n))$ будут существовать для всех $k$; но пределы эти будут
вообще зависеть от выбора $lr({p_n lr((z))})$. Для того чтобы они не зависели от
$lr({p_n lr((z))})$, необходимо и достаточно, чтобы всегда из
соотношений#appendix-note()[
  Мы ссылаемся здесь на первую главу нашей работы #bib-title(
    "Markushevich1944ApproximationThesis",
  ). Настоящая статья представляет изложение существенной части второй главы
  этой работы.
]<note:appendix-author-5>

#appendix-eq(
  $
    cases(
      reverse: #true,
      lim_(n->oo) p_n lr((z))=lim_(n->oo)
      lr((c_0^((n)) f_0 lr((z))+dots+c_n^((n)) f_n lr((z))))=0,
      "следовало" quad lim_(n->oo) c_k^((n))=0
      quad (k=0,1,2,dots).
    )
  $,
) <eq:appendix-coefficient-null-condition>


#source(581)
Очевидно, что функции $lr({f_n lr((z))})$, удовлетворяющие последнему условию,
линейно независимы и, более того, не допускают нетривиальных разложений нуля.
Однако линейно независимая система функций, не допускающая нетривиальных
разложений нуля, может и не удовлетворять условию
@eq:appendix-coefficient-null-condition, как показывает пример системы
$1,1+z,dots,1+z^n,dots$ в пространстве $E_1$ (здесь
$lim_(n->oo) p_n lr((z))=lim_(n->oo) lr((f_0 lr((z))-f_n lr((z))))=theta$). Эти
замечания оправдывают следующие определение и термин #appendix-note()[
  #bib-description("Markushevich1943BroadBasis")\; #bib-description(
    "Markushevich1944Menshov",
  ). С несколько иной точки зрения и только для гильбертова пространства у. л.
  н. системы под именем минимальных систем рассматривались ранее С. С. Левиным
  (#bib-description("Lewin1930MeanConvergence")).
]<note:appendix-author-6>. Система функций $lr({f_n lr((z))})$ называется
#defined-term[#metadata(none)<def:appendix-strengthened-linear-independence>
  усиленно линейно независимой]
в $E_R$ (коротко: у. л. н. система), если для нее выполняется условие
@eq:appendix-coefficient-null-condition, т. е. если из сходимости
последовательности полиномов относительно $lr({f_n lr((z))})$ к нулю следует
сходимость к нулю каждого из столбцов матрицы коэффициентов этих полиномов. Это
определение не предполагает полноты $lr({f_n lr((z))})$; однако мы будем здесь
прилагать его только к полным системам.
#idx(
  "Усиленная линейная независимость",
  target: <def:appendix-strengthened-linear-independence>,
)

#appendix-point()<pt:appendix-biorthogonal-coordinates>
Если $lr({f_n lr((z))})$ — полная у. л. н. система и $f(z)$ — какая-либо функция
$E_R$, то из @eq:appendix-polynomial-approximation следует, что существуют
пределы

#appendix-eq(
  $
    lim_(n->oo) c_k^((n))=c_k=L_k lr((f))
    quad (k=0,1,2,dots).
  $,
) <eq:appendix-biorthogonal-coefficient-limits>

$L_k lr((f))$ представляют аддитивные и в силу свойства у. л. н.
@eq:appendix-coefficient-null-condition непрерывные на $E_R$, т. е. линейные,
функционалы. Очевидно, что

#appendix-eq(
  $
    L_k lr((f_m))=delta_(k m)
    quad (k=0,1,2,dots; m=0,1,2,dots),
  $,
)
<eq:appendix-biorthogonality>

где $delta_(k m)=0$ при $k!=m$ и $delta_(k k)=1$, т. е. $lr({f_n})$ и
$lr({L_n})$ образуют биортогональную систему. Обратно, если полная система
функций $lr({f_n lr((z))})$ допускает биортогональную с ней систему линейных
функционалов, то она, очевидно, есть у. л. н. система. Итак, существование
системы линейных функционалов $lr({L_n})$, биортогональной с полной системой
$lr({f_n lr((z))})$, является критерием у. л. н. системы $lr({f_n lr((z))})$.

Укажем еще один, легко проверяемый критерий у. л. н. системы. Для у. л. н.
системы $lr({f_n lr((z))})$ необходимо и достаточно, чтобы для любого $n_0$
расстояние $f_(n_0) lr((z))$ до замкнутой линейной оболочки множества
$f_0 lr((z)),dots,f_(n_0-1) lr((z)),f_(n_0+1) lr((z)),dots$ было отлично от
нуля.

#appendix-point()<pt:appendix-associated-functions>
Пусть $lr({f_n lr((z))})$ — полная у. л. н. система и $lr({L_n})$ — система
линейных функционалов, биортогональная с $lr({f_n lr((z))})$ (она определяется
по $lr({f_n lr((z))})$ единственным образом).
#source(582)
Если

#appendix-eq(
  $
    L_n lr((f))=sum_(j=0)^oo l_j^((n)) frac(f^((j)) lr((0)), j !)
    quad (limsup_(j->oo) root(j, abs(l_j^((n))))=l^((n))<R),
  $,
)
<eq:appendix-biorthogonal-functional-series>

то функции

$
  omega_n lr((zeta))=sum_(j=0)^oo frac(l_j^((n)), zeta^(j+1))
  quad (abs(zeta)>l^((n)))
$

назовем #defined-term[#metadata(none)
  <def:appendix-associated-biorthogonal-functions>ассоциированными] с
$lr({f_n lr((z))})$. В случае, когда $R<oo$, $omega_n lr((zeta))$ можно
определить посредством соотношений

#appendix-eq(
  $
    omega_n lr((zeta))=L_n lr((frac(1, zeta-z)))
    quad (abs(zeta)>=R).
  $,
) <eq:appendix-associated-resolvent>

#appendix-point()<pt:appendix-formal-expansion-uniqueness>
В случае полной у. л. н. системы $lr({f_n lr((z))})$ с каждой функцией
$f(z) in E_R$ ассоциируется ее разложение по функциям $lr({f_n lr((z))})$:

#appendix-eq($ f(z) tilde sum_(n=0)^oo L_n lr((f)) dot f_n lr((z)). $)
<eq:appendix-formal-basis-expansion>

Если какой-либо ряд вида $sum_(n=0)^oo c_n f_n lr((z))$ сходится к $f(z)$ или
хотя бы обладает подпоследовательностью частичных сумм, сходящейся к $f(z)$, то
в силу у. л. н. $lr({f_n lr((z))})$

$ c_n=L_n lr((f)) quad (n=0,1,2,dots). $

Но если, обратно, нам известно, что ряд @eq:appendix-formal-basis-expansion
сходится к некоторой функции $F(z)$ (или обладает подпоследовательностью
частичных сумм, сходящейся к $F(z)$), то мы, вообще говоря, не можем утверждать,
что $F(z)=f(z)$. В этом можно убедиться на примере системы
$1,1+z,1+z+z^2,dots,1+z+dots+z^n,dots$ в пространстве $E_1$. Она, очевидно,
полна; ее у. л. н. вытекает из существования биортогональной с ней системы
линейных функционалов

$
  L_n lr((f))=frac(f^((n)) lr((0)), n !)
  -frac(f^((n+1)) lr((0)), (n+1) !).
$
<eq:appendix-partial-sum-biorthogonals>

Однако здесь функция $f(z)=frac(1, 1-z) in E_1$ обладает разложением, все
коэффициенты которого суть нули
($L_k lr((f))=lim_(n->oo) L_k lr((1+dots+z^n))=lim_(n->oo) L_k lr((f_n))=0$) и
которое, следовательно, сходится к $F(z)=theta!=f(z)$.

Мы будем говорить, что последовательность линейных функционалов $lr({L_n})$,
определенных на $E_R$, обладает
#defined-term[#metadata(none)<def:appendix-functional-uniqueness>свойством]
#source(583)
единственности, если из соотношений

#appendix-eq(
  $
    cases(
      reverse: #true,
      L_n lr((f))=0 quad (n=0,1,2,dots) "," quad f(z) in E_R,
      "следует" quad f(z)=theta.
    )
  $,
) <eq:appendix-functional-uniqueness>

Это определение не требует, чтобы система $lr({L_n})$ была биортогональной с
какой бы то ни было системой функций $lr({f_n lr((z))})$.

#appendix-point()<pt:appendix-broad-basis-classes>
#defined-term[#metadata(none)<def:appendix-completeness-discussion>Полную]
у. л. н. систему $lr({f_n lr((z))})$, для которой соответствующая
(биортогональная с $lr({f_n lr((z))})$) последовательность линейных функционалов
обладает свойством единственности, мы называем
#defined-term[#metadata(none)<def:appendix-broad-analytic-basis>базисом]
в широком смысле пространства $E_R$ #appendix-note()[
  #bib-mention("Markushevich1943BroadBasis")
  См. первую из упомянутых в сноске #appendix-note-ref[@note:appendix-author-6]
  заметок.
]<note:appendix-author-7>. В этом случае ряд @eq:appendix-formal-basis-expansion
не может сходиться к функции $F(z)$, отличной от $f(z)$, как не может и обладать
подпоследовательностью частичных сумм, сходящейся к $F(z)!=f(z)$.
#idx(
  "Базис",
  "в широком смысле слова",
  target: <def:appendix-broad-analytic-basis>,
)
#idx(
  "Полнота системы аналитических функций",
  target: <def:appendix-completeness-discussion>,
)
Таким образом, в случае базиса в широком смысле слова разложение
@eq:appendix-formal-basis-expansion может либо сходиться, либо обладать
подпоследовательностью частичных сумм, сходящейся к $f(z)$, либо, наконец, не
иметь ни одной сходящейся подпоследовательности частичных сумм. Соответственно
этому функции пространства $E_R$ разбиваются на три класса: $A$, $B$ и $C$ (в
порядке перечисления). Первый из них никогда не пуст (ибо в него входят,
например, все полиномы относительно $lr({f_n lr((z))})$). Что класс $C$ может
быть непустым, видно из примера системы $lr({lr((z-alpha))^n})$ ($alpha!=0$,
$abs(alpha)<1$) в пространстве $E_1$. Эта система представляет базис в широком
смысле слова (здесь линейные функционалы, биортогональные с
$lr({lr((z-alpha))^n})$, имеют вид $L_n lr((f))=frac(f^((n)) lr((alpha)), n !)$;
они, очевидно, обладают свойством единственности). В класс $C$ в этом примере
при $0<alpha<1$ входит функция #metadata(
  none,
)<ex:appendix-broad-basis-divergent-expansion>

$
  frac(1, 1-z) tilde frac(1, 1-alpha)+frac(1, (1-alpha)^2)(z-alpha)+dots
  +frac(1, (1-alpha)^(n+1))(z-alpha)^n+dots
$

В самом деле, никакая подпоследовательность частичных сумм ее разложения не
может сходиться вне круга

$ abs(z-alpha)<abs(1-alpha) $

(в этом убеждает простая выкладка). Можно показать, что всегда каждая функция
класса $C$ представляется в виде суммы двух функций класса $B$ (представление,
конечно, не единственное) #appendix-note()[
  #bib-mention("Markushevich1944Menshov")
  См. вторую из упомянутых в сноске #appendix-note-ref[@note:appendix-author-6]
  заметок, а также заметку автора #bib-description(
    "Markushevich1944BestApproximation",
  ).
]<note:appendix-author-8>. Таким образом, класс $B$ не может быть пустым, если
класс $C$ не пуст. Было бы интересно убедиться в справедливости обратного.

#appendix-point()<pt:appendix-narrow-basis-conditions>
В случае, когда классы $B$ и $C$ пусты, т. е. когда разложение
@eq:appendix-formal-basis-expansion по элементам базиса в широком смысле слова
сходится для любой функции пространства $E_R$, базис в широком смысле
#source(584)
превращается в #defined-term[#metadata(none)
  <def:appendix-narrow-analytic-basis>базис] в узком смысле слова, т. е. просто
в базис (см. выше @pt:appendix-basis-expansion-problem). Иными словами,
последовательность функций $lr({f_n lr((z))})$, удовлетворяющая условиям:
#idx(
  "Базис",
  "в узком смысле слова",
  target: <def:appendix-narrow-analytic-basis>,
)

#properties(
  numbering: "(α)",
  [#metadata(none)<prop:appendix-basis-condition-alpha>
    $lr({f_n lr((z))})$ — полная система (в $E_R$);],
  [#metadata(none)<prop:appendix-basis-condition-beta>
    $lr({f_n lr((z))})$ — у. л. н. система;],
  [#metadata(none)<prop:appendix-basis-condition-gamma>
    — последовательность линейных функционалов $lr({L_n})$, биортогональная с
    $lr({f_n lr((z))})$ (она существует в силу
    @prop:appendix-basis-condition-beta), обладает свойством единственности;],
  [#metadata(none)<prop:appendix-basis-condition-delta>
    для каждой функции $f(z) in E_R$ ее разложение по функциям
    $lr({f_n lr((z))})$ сходится;],
)

— является базисом $E_R$.

Справедливо и обратное: если система $lr({f_n lr((z))})$ есть базис $E_R$, то
все условия
@prop:appendix-basis-condition-alpha–@prop:appendix-basis-condition-delta
выполнены.

В доказательстве здесь нуждается лишь свойство
@prop:appendix-basis-condition-beta. Для пространства типа Банаха
#bib-mention("Banach1932")
соответствующее рассуждение можно найти в книге S. Banach’а
#appendix-note-ref[@note:appendix-author-1] (стр. 111). Это же рассуждение можно
перенести и на пространства типа $F$, если при этом опираться на некоторые
свойства этих пространств, отмеченные S. Mazur’ом и W.
Orlicz’ем#appendix-note()[
  #bib-description("MazurOrlicz1933"). Всё доказательство проведено в первой
  главе работы, упомянутой в сноске #appendix-note-ref[@note:appendix-author-5].
  #bib-mention("Markushevich1944ApproximationThesis")
]<note:appendix-author-9>.

Итак, система $lr({f_n lr((z))})$ является базисом $E_R$ тогда и только тогда,
когда выполнены условия @prop:appendix-basis-condition-alpha,
@prop:appendix-basis-condition-beta, @prop:appendix-basis-condition-gamma и
@prop:appendix-basis-condition-delta этого пункта. Отметим, что выполнение лишь
первых трех условий @prop:appendix-basis-condition-alpha,
@prop:appendix-basis-condition-beta и @prop:appendix-basis-condition-gamma
означает, что $lr({f_n lr((z))})$ есть базис в широком смысле слова.

В соответствии с условиями
@prop:appendix-basis-condition-alpha–@prop:appendix-basis-condition-delta
проблема базиса распадается на следующие проблемы:

#properties(
  numbering: "(a)",
  [#metadata(none)<prop:appendix-basis-problem-a>
    проблема полноты для системы функций $lr({f_n lr((z))})$;],
  [#metadata(none)<prop:appendix-basis-problem-b>
    проблема у. л. н. для системы $lr({f_n})$;],
  [#metadata(none)<prop:appendix-basis-problem-c>
    проблема единственности для системы линейных функционалов $lr({L_n})$;],
  [#metadata(none)<prop:appendix-basis-problem-d>
    проблема сходимости для рядов $sum_(n=0)^oo L_n lr((f)) dot f_n lr((z))$
    (здесь $lr({f_n lr((z))})$ представляет базис в широком смысле слова).],
)

Мы и переходим теперь к исследованию этих четырех проблем, начиная с
центральных, тесно связанных между собой проблем @prop:appendix-basis-problem-a
и @prop:appendix-basis-problem-c.

#appendix-section()<sec:appendix-kernel-duality>

#appendix-point()<pt:appendix-generated-function-kernels>
Мы начнем с установления понятий, представляющих обобщение классического
преобразования Бореля, применяемого в теории аналитических функций.

#source(585)
Пусть $F(z,zeta)$ — функция двух комплексных переменных, аналитическая по
каждому из них соответственно в кругах

$ abs(z)<R quad "и" quad abs(zeta)<P quad (0<R<=oo,0<P<=oo) $

и, следовательно, аналитическая по совокупности двух переменных $z,zeta$ в
четырехмерной области: $abs(z)<R$, $abs(zeta)<P$. Будем обозначать через
$limits(L)_z$ и $limits(Lambda)_zeta$ всевозможные линейные функционалы,
определенные соответственно в пространствах $E_R$ и $E_P$. Множества функций

$
  lr({limits(Lambda)_zeta [F(z,zeta)]=f(z)}) quad "и" quad
  lr({limits(L)_z [F(z,zeta)]=phi(zeta)})
$

представляют подмножества $O$ и $Omega$ пространств $E_R$ и $E_P$:

$ O subset E_R, quad Omega subset E_P. $

Мы будем называть эти множества
#defined-term[#metadata(none)<def:appendix-generated-function-sets>порожденными]
функцией $F(z,zeta)$ (сопряженными относительно $F(z,zeta)$).

В виде примера положим $F(z,zeta)=e^(z zeta)$ $(R=P=oo)$. Тогда пространства
$E_R$ и $E_P$ идентичны и, кроме того, совпадают и $O$ и $Omega$ (в силу
симметрии $F(z,zeta)$). Произвольный линейный функционал в $E_oo$ имеет вид

$
  L(f)=sum_(n=0)^oo a_n frac(f^((n)) lr((0)), n !)
  quad (limsup_(n->oo) root(n, abs(a_n))=a<oo)
$

(см. @pt:appendix-continuous-dual); поэтому функции, порожденные $F(z,zeta)$,
имеют здесь вид

#appendix-eq(
  $
    phi(zeta)=limits(L)_z [e^(z zeta)]
    =sum_(n=0)^oo frac(a_n, n !) zeta^n
    =frac(1, 2 pi i) integral_(abs(z)=r>a)
    e^(z zeta) sum_(n=0)^oo frac(a_n, z^(n+1)) dif z,
  $,
)
<eq:appendix-borel-kernel-transform>
#idx("Бореля", "преобразование", target: <eq:appendix-borel-kernel-transform>)

т. е. представляют результат преобразования Бореля, примененного к функции
$sum_(n=0)^oo frac(a_n, z^(n+1))$, аналитической в бесконечно удаленной точке.
Из условия $limsup_(n->oo) root(n, abs(a_n))=a<oo$ следует, что $phi(zeta)$ —
целая функция экспоненциального типа (т. е. функция либо порядка, меньшего
единицы, либо порядка, равного единице, и конечного типа). Обратно, всякая
функция экспоненциального типа может быть представлена в виде
$limits(L)_z [e^(z zeta)]$. Итак, в этом примере множество $Omega=O$ есть
совокупность всех целых функций экспоненциального типа.

#appendix-point()<pt:appendix-coefficient-multiplier-ranges>
Рассмотрим более общий пример, где $F(z,zeta)=f(z zeta)$ и
$f(z)=sum_(n=0)^oo c_n z^n$ — функция, аналитическая в области $abs(z)<R'$. Мы
#source(586)
можем рассматривать $F(z,zeta)$ как функцию, аналитическую в области $abs(z)<R$,
$abs(zeta)<P$, где $R<=R'$ и $P=frac(R', R)$ при $R'<oo$ и $P=oo$ при $R'=oo$.
Тогда для линейного функционала $L(f)$, определенного в $E_R$, имеем

$
  L(f)=sum_(n=0)^oo a_n frac(f^((n)) lr((0)), n !)
  quad (limsup_(n->oo) root(n, abs(a_n))=a<R).
$

Поэтому множество $Omega$ состоит здесь из функций вида

$
  phi(zeta)=limits(L)_z [F(z,zeta)]
  =limits(L)_z [sum_(n=0)^oo c_n z^n zeta^n]
  =sum_(n=0)^oo a_n c_n zeta^n.
$

Пусть сначала $R'<oo$; тогда все эти функции являются аналитическими в замкнутом
круге $abs(zeta)<=P=frac(R', R)$ (так как
$limsup_(n->oo) root(n, abs(a_n c_n))<=frac(a, R')<frac(R, R')=frac(1, P)$) и во
всяком случае являются аналитическими в замкнутом единичном круге (ибо $R<=R'$).
Обратное, вообще говоря, неверно. Легко указать условия, необходимые и
достаточные для того, чтобы множество $Omega$ в точности совпадало с
совокупностью функций, аналитических в замкнутом круге $abs(z)<=P=frac(R', R)$.
#metadata(none)<prop:appendix-finite-multiplier-range>
Такими условиями являются: (a) $c_n!=0$ $(0,1,2,dots)$, (b) существует
$lim_(n->oo) root(n, abs(c_n))$ $(=frac(1, R'))$.

Пусть теперь $R'=oo$, т. е. $f(z)$ — целая функция. Предположим, что класс
$f(z)$ не выше $[rho,sigma]$#appendix-note()[
  Мы говорим вслед за В. Л. Гончаровым, что
  #defined-term[#metadata(none)<def:appendix-entire-function-class>класс]
  целой функции $f(z)$ не выше (соответственно ниже) $[rho,sigma]$, если либо
  порядок $f(z)$ меньше $rho$, либо равен $rho$, но тогда тип не больше
  (соответственно меньше) $sigma$.
]<note:appendix-author-10>. Тогда для целой функции

$
  phi(zeta)=limits(L)_z [F(z,zeta)]
  =sum_(n=0)^oo a_n c_n zeta^n
  =frac(1, 2 pi i) integral_(abs(z)=r>a)
  f(z zeta) sum_(n=0)^oo frac(a_n, z^(n+1)) dif z
  \
  (a=limsup_(n->oo) root(n, abs(a_n))<R)
$
<eq:appendix-entire-multiplier-integral>

имеем

$ abs(phi(zeta))<C(r,epsilon) e^((sigma+epsilon) r^rho abs(zeta)^rho), $

откуда класс $phi(zeta)$ ниже $[rho,sigma R^rho]$. Итак, в рассматриваемом
случае функции класса $Omega$ суть целые функции класса ниже
$[rho,sigma R^rho]$. #metadata(none)<prop:appendix-entire-multiplier-range>
Обратное, вообще говоря, неверно. Легко указать условия, необходимые и
достаточные для того, чтобы множество $Omega$ совпадало с совокупностью всех
целых функций класса ниже $[rho,sigma R^rho]$. Такими
#source(587)
условиями являются: (a′) $c_n!=0$ $(n=0,1,2,dots)$, (b′) существует
$lim_(n->oo) n^(1/rho) root(n, abs(c_n))=(e rho sigma)^(1/rho)$.

#appendix-point()<pt:appendix-relative-completeness-uniqueness>
После этих примеров введем следующие определения (для удобства дальнейшего
изложения мы формулируем одно из них в терминах $O$, другое в терминах $Omega$).

Последовательность функций $lr({f_n lr((z))})$, принадлежащих $O$, т. е. таких,
что $f_n lr((z))=limits(Lambda_n)_zeta [F(z,zeta)]$, называется
#defined-term[#metadata(none)<def:appendix-relative-complete-system>
  относительно полной]
(в $O$), если $O$ содержится в замкнутой линейной оболочке $lr({f_n lr((z))})$.

О последовательности линейных функционалов $lr({Lambda_n})$ пространства $E_P$
мы будем говорить, что она обладает свойством
#defined-term[#metadata(none)<def:appendix-relative-uniqueness>
  относительной единственности]
(на $Omega$), если из того, что $phi(zeta) in Omega$ и $Lambda_n lr((phi))=0$
$(n=0,1,2,dots)$, следует, что $phi(zeta)=theta$.

#appendix-point(statement: true)<pt:appendix-duality-principle>
#appendix-family("duality")
#appendix-theorem(family: "duality", name: [принцип двойственности])[
  Система функций $lr({f_n lr((z))=limits(Lambda_n)_zeta [F(z,zeta)]})$ является
  относительно полной (в $O$) тогда и только тогда, когда система функционалов
  $lr({Lambda_n})$, порождающая ее из функций $F(z,zeta)$, обладает свойством
  относительной единственности (на $Omega$) #appendix-note()[
    В менее общем виде теорема эта опубликована нами в заметке #bib-description(
      "Markushevich1943Completeness",
    ).
  ]<note:appendix-author-11>.
]<thm:appendix-duality-principle>
#idx(
  "Двойственности принцип в задачах полноты и единственности",
  target: <thm:appendix-duality-principle>,
)

#proof[
  Пусть система функций $lr({f_n lr((z))})$, $f_n lr((z)) in O$, относительно
  полна. Фиксируя какое-либо $zeta_0$, $abs(zeta_0)<P$, заметим, что
  $F(z,zeta_0) in O$. Следовательно, существует последовательность полиномов
  относительно $lr({f_n lr((z))})$, сходящаяся к $F(z,zeta_0)$, т. е.

  $ F(z,zeta_0)=sum_(n=0)^oo P [f_n lr((z))]. $

  Пусть теперь $phi(zeta)=limits(L)_z [F(z,zeta)] in Omega$ и
  $Lambda_n lr((phi))=0$ $(n=0,1,2,dots)$, где $lr({Lambda_n})$ — система
  линейных функционалов, порождающая $lr({f_n lr((z))})$. Тогда

  $
    phi(zeta_0)=limits(L)_z [F(z,zeta_0)]
    =sum_(n=0)^oo P lr({limits(L)_z [limits(Lambda_n)_zeta lr((F(z,zeta)))]}) =
    \
    =sum_(n=0)^oo P lr({limits(Lambda_n)_zeta [limits(L)_z lr((F(z,zeta)))]})
    =sum_(n=0)^oo P lr({limits(Lambda_n)_zeta [phi(zeta)]})=0
  $

  (перестановочность $limits(L)_z$ и $limits(Lambda_n)_zeta$ легко установить).
  Вследствие произвольности $zeta_0$ заключаем, что $phi(zeta)=0$. Итак, система
  функционалов $lr({Lambda_n})$ обладает свойством относительной единственности.

  #source(588)
  Чтобы доказать вторую часть теоремы, предположим, что $lr({Lambda_n})$
  обладает свойством относительной единственности, но система функций
  $lr({f_n lr((z))=limits(Lambda_n)_zeta [F(z,zeta)]})$ не является относительно
  полной. Тогда существуют функция $f(z)=limits(Lambda)_zeta [F(z,zeta)] in O$ и
  число $r$, $0<r<R$, такие, что

  $
    inf frac(1, 2 pi) integral_0^(2 pi)
    abs(f(r e^(i theta))-Pi [f_n lr((r e^(i theta)))])^2 dif theta>0
  $

  (здесь $Pi [f_n lr((r e^(i theta)))]$ — полином относительно
  $lr({f_n lr((r e^(i theta)))})$). В самом деле, для аналитических функций из
  сходимости в среднем (в смысле $L_2$) на некоторой окружности $abs(z)=r$
  следует равномерная сходимость в каждом концентрическом круге меньшего
  радиуса. Ортогонализируя функции $lr({f_n lr((r e^(i theta)))})$ в интервале
  $(0,2 pi)$, получим последовательность полиномов
  $lr({P_j [f_n lr((r e^(i theta)))]})$; ряд Фурье функции $f(r e^(i theta))$,
  расположенный по этим полиномам, сходится в среднем к некоторой функции
  $tilde(f)(theta)$ с интегрируемым квадратом модуля в интервале $(0,2 pi)$:

  $ tilde(f)(theta)=sum_(j=0)^oo a_j P_j [f_n lr((r e^(i theta)))], $

  $
    a_j=frac(1, 2 pi) integral_0^(2 pi)
    f(r e^(i theta)) dot overline(P_j [f_n lr((r e^(i theta)))]) dif theta
  $

  (сходимость — в смысле сходимости в среднем). В силу гипотезы

  $
    frac(1, 2 pi) integral_0^(2 pi)
    abs(f(r e^(i theta))-tilde(f)(theta))^2 dif theta>0.
  $
  <eq:appendix-duality-positive-residual>

  С другой стороны, коэффициенты Фурье (относительно системы
  $lr({P_j [f_n lr((r e^(i theta)))]})$) для функции
  $f(r e^(i theta))-tilde(f)(theta)$ равны нулю:

  $
    frac(1, 2 pi) integral_0^(2 pi)
    [f(r e^(i theta))-tilde(f)(theta)] dot
    overline(P_j [f_n lr((r e^(i theta)))]) dif theta=0,
  $

  откуда последовательно получаем

  $
    frac(1, 2 pi) integral_0^(2 pi)
    overline([f(r e^(i theta))-tilde(f)(theta)]) dot
    P_j [f_n lr((r e^(i theta)))] dif theta=0 quad (j=0,1,dots), \
    frac(1, 2 pi) integral_0^(2 pi)
    overline([f(r e^(i theta))-tilde(f)(theta)]) dot
    f_n lr((r e^(i theta))) dif theta=0, \
    frac(1, 2 pi) integral_0^(2 pi)
    overline([f(r e^(i theta))-tilde(f)(theta)]) dot
    limits(Lambda_n)_zeta [F(r e^(i theta),zeta)] dif theta=0
  $

  #source(589)
  и

  $
    limits(Lambda_n)_zeta lr(
      {frac(1, 2 pi) integral_0^(2 pi)
        overline([f(r e^(i theta))-tilde(f)(theta)]) dot
        F(r e^(i theta),zeta) dif theta}
    )=0 quad (n=0,1,2,dots).
  $

  Но функция, находящаяся в фигурных скобках, принадлежит $Omega$. Поэтому в
  силу того, что система $lr({Lambda_n})$ обладает свойством единственности
  (относительным):

  $
    frac(1, 2 pi) integral_0^(2 pi)
    overline([f(r e^(i theta))-tilde(f)(theta)]) dot
    F(r e^(i theta),zeta) dif theta=0.
  $

  Для завершения доказательства заметим, что

  $
    f(r e^(i theta))-tilde(f)(theta)
    =lim_(n->oo) lr(
      {f(r e^(i theta))
        -sum_(j=0)^n a_j P_j [f_n lr((r e^(i theta)))]}
    ) = \
    =lim_(n->oo) lr(
      {limits(Lambda)_zeta [F(r e^(i theta),zeta)]
        -sum_(j=0)^n a_j P_j [limits(Lambda_n)_zeta lr(
            (F(r e^(i
                theta),zeta))
          )]}
    ) = \
    =lim_(n->oo) limits(tilde(Lambda)_n)_zeta [F(r e^(i theta),zeta)],
  $

  где $lr({tilde(Lambda)_n})$ — последовательность линейных функционалов и
  сходимость понимается в смысле сходимости в среднем.

  Переходя к пределу в соотношении

  $
    limits(tilde(Lambda)_n)_zeta lr(
      {frac(1, 2 pi) integral_0^(2 pi)
        overline([f(r e^(i theta))-tilde(f)(theta)]) dot
        F(r e^(i theta),zeta) dif theta}
    ) = \
    =frac(1, 2 pi) integral_0^(2 pi)
    overline([f(r e^(i theta))-tilde(f)(theta)]) dot
    limits(tilde(Lambda)_n)_zeta [F(r e^(i theta),zeta)] dif theta=0,
  $

  получаем окончательно

  $
    frac(1, 2 pi) integral_0^(2 pi)
    abs(f(r e^(i theta))-tilde(f)(theta))^2 dif theta=0,
  $

  что противоречит допущению. Итак, теорема доказана в полном объеме.
]

#appendix-point()<pt:appendix-full-analytic-kernels>
Изложенную теорему мы будем применять в дальнейшем преимущественно как критерий
полноты. Особенно важен случай, когда замкнутая линейная оболочка $O$ есть все
пространство $E_R$. Тогда система функций $lr({f_n lr((z))})$, относительно
полная (в $O$), является полной во всем пространстве $E_R$. Назовем функцию
$F(z,zeta)$
#defined-term[#metadata(none)<def:appendix-full-analytic-kernel>полной]
(по $z$), если замкнутая линейная оболочка $O$ есть все
#source(590)
пространство $E_R$ (простые примеры убеждают, что функция, полная по $z$, может
не быть полной по $zeta$). Иными словами, функция $F(z,zeta)$ называется полной
(по $z$), если существует такая последовательность линейных функционалов
$lr({Lambda_n})$, что последовательность функций
$lr({f_n lr((z))=limits(Lambda_n)_zeta [F(z,zeta)]})$ полна в $E_R$, т. е.
замкнутая линейная оболочка $lr({f_n lr((z))})$ совпадает с $E_R$. Из теоремы
@thm:appendix-duality-principle следует, что $F(z,zeta)$ является полной тогда и
только тогда, когда каждая система функционалов $lr({Lambda_n})$, обладающая
свойством относительной единственности (на $Omega$), порождает систему функций
$lr({f_n lr((z))})$, полную в $E_R$. В частности, $F(z,zeta)$ полна тогда и
только тогда, когда последовательность
$lr({[frac(partial^n F(z,zeta), partial zeta^n)]_(zeta=0)})$
полна в $E_R$.

В виде примера рассмотрим $F(z,zeta)=f(z+zeta)$, где $f(z)$ — какая-либо целая
функция. Так как системы функционалов $Lambda_n lr((phi))=phi(zeta_n)$ (где
множество $lr({zeta_n})$ имеет, по крайней мере, одну конечную предельную точку)
и $tilde(Lambda)_n lr((phi))=phi^((n)) lr((zeta_0))$ обладают свойством
единственности по отношению к совокупности всех целых функций (содержащей в себе
$Omega$), то для полноты функции $F(z,zeta)$ необходимо и достаточно, чтобы
любая из систем функций $lr({f(z+zeta_n)})$, $lr({f^((n)) lr((z))})$ была полной
в $E_oo$. Отсюда, в частности, следует, что $lr({f(z+zeta_n)})$ и
$lr({f^((n)) lr((z))})$ одновременно являются полными или неполными (в $E_oo$).

#appendix-point()<pt:appendix-universal-kernel-construction>
Имея какую-либо полную функцию $F(z,zeta)$, мы можем породить из нее с помощью
произвольных последовательностей линейных функционалов, обладающих свойством
относительной единственности на $Omega$, в частности, посредством системы
функционалов, обладающих свойством единственности на всем пространстве $E_P$,
бесчисленное множество систем функций, полных в $E_R$. При таком методе
получения полных систем можно получить любую, a priori заданную систему (выбирая
соответствующим образом функцию $F(z,zeta)$ и систему функционалов
$lr({Lambda_n})$). В самом деле, если $lr({f_n lr((z))})$ — совершенно
произвольная (не обязательно полная) система функций, аналитических при
$abs(z)<R$, то, беря какую-либо возрастающую последовательность положительных
чисел $lr({r_n})$, сходящуюся к $R$, и обозначая
$max_(abs(z)<=r_n) abs(f_n lr((z)))=m_n$, полагаем

$ F(z,zeta)=sum_(n=0)^oo frac(f_n lr((z)), (1+m_n) n !) zeta^n. $

$F(z,zeta)$ — функция, аналитическая при $abs(z)<R$, $abs(zeta)<oo$ (при каждом
фиксированном $z$, $abs(z)<R$, $F(z,zeta)$, рассматриваемая как
#source(591)
функция $zeta$, является целой класса не выше $[1,1]$). При этом

$
  f_n lr((z))=(1+m_n) [frac(partial^n F(z,zeta), partial zeta^n)]_(zeta=0)
  =limits(Lambda_n)_zeta [F(z,zeta)] quad (n=0,1,2,dots).
$
