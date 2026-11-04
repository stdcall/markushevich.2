#import "../../content/book-style.typ": book-style
#import "../../content/appendix-defs.typ": *
#import "../../content/main-defs.typ": ed-note, variant-eq
#show: book-style

#appendix-start()[Семейства теорем отдельной статьи]<app:family-fixture>
#appendix-section()<sec:family-first>
#if sys.inputs.at("appendix-insert-family", default: "false") == "true" {
  appendix-family("inserted")
  [#appendix-theorem(family: "inserted")[Вставка
    семейства.]<thm:family-inserted>]
}
#appendix-point(statement: true)<pt:family-first>
#appendix-family("duality")
#appendix-theorem(family: "duality")[
  Первый пункт начинается теоремой с авторской
  сноской#appendix-note()[Единственное тело первой сноски.]<note:family-first>.
]<thm:family-duality>
#appendix-eq($x=1$)<eq:family-old-first>
#appendix-eq($x=2$)<eq:family-old-second>

#appendix-section()<sec:family-second>
#appendix-point(statement: true)<pt:family-evaluation>
#appendix-family("evaluation", cases: true)
#if sys.inputs.at("appendix-insert-case", default: "false") == "true" {
  [#appendix-theorem(family: "evaluation")[Вставка
    случая.]<thm:family-extra-case>]
}
#appendix-theorem(family: "evaluation")[Случай
  один.]<thm:family-evaluation-first>
#appendix-theorem(family: "evaluation")[Случай
  два.]<thm:family-evaluation-second>
#appendix-theorem(family: "evaluation")[Случай
  три.]<thm:family-evaluation-third>
#appendix-theorem(family: "evaluation")[Случай
  четыре.]<thm:family-evaluation-fourth>

#appendix-section()<sec:family-third>
#appendix-point()<pt:family-derivatives>
#appendix-family("fixed-derivatives", cases: true)
#appendix-theorem(family: "fixed-derivatives")[Случай
  один.]<thm:family-fixed-first>
#appendix-theorem(family: "fixed-derivatives")[Случай
  два.]<thm:family-fixed-second>
#appendix-family("moving-derivatives", cases: true)
#appendix-theorem(family: "moving-derivatives")[Случай
  один.]<thm:family-moving-first>
#appendix-theorem(family: "moving-derivatives")[Случай
  два.]<thm:family-moving-second>
#appendix-theorem(family: "moving-derivatives")[Случай
  три.]<thm:family-moving-third>
#appendix-family("primitives", cases: true)
#appendix-theorem(family: "primitives")[Случай
  один.]<thm:family-primitive-first>
#appendix-theorem(family: "primitives")[Случай
  два.]<thm:family-primitive-second>
Вторая авторская сноска#appendix-note()[Второе тело.]<note:family-second> и
редакционная#ed-note[Редакторская серия отдельна.].

#appendix-section(reset-equations: true)<sec:family-fourth>
#appendix-point()<pt:family-strong>
#appendix-family("strong-independence", cases: true)
#appendix-theorem(family: "strong-independence")[Случай
  один.]<thm:family-strong-first>
#appendix-theorem(family: "strong-independence")[Случай
  два.]<thm:family-strong-second>
#appendix-eq($y=1$)<eq:family-new-first>
#appendix-eq($y=2$)<eq:family-new-second>
#variant-eq[@eq:family-new-second][$y=2+0$]<eq:family-new-prime>
#appendix-eq($y=3$)<eq:family-new-third>
Третья сноска#appendix-note()[Третье единственное тело.]<note:family-third> с
повторным вызовом#appendix-note-repeat[@note:family-third].

#pagebreak()
Повторный вызов на другой странице#appendix-note-repeat[@note:family-third] и
ещё один#appendix-note-repeat[@note:family-third]. В повествовании:
сноска~#appendix-note-ref[@note:family-first], затем
сноска~#appendix-note-ref[@note:family-third]. Следующая
новая#appendix-note()[Четвёртое тело.]<note:family-fourth> сохраняет свою серию.

#appendix-family("cauchy-kernel")
#appendix-theorem(family: "cauchy-kernel")[Одна теорема.]<thm:family-kernel>
#appendix-family("inward-basis")
#appendix-theorem(family: "inward-basis")[Одна теорема.]<thm:family-inward>
#appendix-family("dual-uniqueness")
#appendix-theorem(family: "dual-uniqueness")[Одна теорема.]<thm:family-unique>
#appendix-family("faber")
#appendix-theorem(family: "faber")[Одна теорема.]<thm:family-faber>

Ссылки: @thm:family-duality; @thm:family-evaluation-first;
@thm:family-evaluation-fourth; @thm:family-fixed-first;
@thm:family-strong-second; @thm:family-kernel; @thm:family-inward;
@thm:family-unique; @thm:family-faber; @eq:family-new-prime;
@eq:family-new-third.
