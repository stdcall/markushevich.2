#import "/content/book-style.typ": book-style
#import "/content/main-defs.typ": point
#import "/content/statements.typ": numbered-lemma, numbered-theorem
#show: book-style
#counter(heading).update((5, 2, 4))
#point() <pt:first-lemma-series> Первый пункт. #numbered-lemma[Первое
  утверждение.] <lem:first>
#numbered-theorem[Отдельная серия теорем.] <thm:first>
#numbered-lemma(name: [основная])[Второе утверждение.] <lem:second>
#point() <pt:next-lemma-series> Следующий пункт. #numbered-lemma[Новая серия
  лемм.] <lem:reset>
Ссылки: @lem:first, @lem:second, @lem:reset.
