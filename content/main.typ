#set document(
  title: "Теория аналитических функций. Том II. Дальнейшее построение теории",
  author: "А. И. Маркушевич",
  date: none,
)
#import "frontmatter/cover.typ": cover
#import "frontmatter/title.typ": title-page
#import "book-style.typ": book-style
#cover(volume: 2)
#counter(page).update(1)
#title-page()
#show: book-style
#include "external-targets.typ"
#counter(page).update(3)
#heading(level: 1, numbering: none, outlined: false)[Оглавление]
#outline(title: none, depth: 2)
#page(footer: none)[#include "00-preface.typ"]
#page(footer: none, header: none)[#metadata((kind: "intentional-blank"))]
#counter(heading).update((4,))
#include "05-01a-analytic-mappings.typ"
#include "05-01b-univalence-criteria.typ"
#include "05-02a-riemann-hilbert.typ"
#include "05-02b-area-distortion.typ"
#include "05-02c-hilbert-slit-domains.typ"
#include "05-03a-accessible-boundary.typ"
#include "05-03b-prime-end-correspondence.typ"
#include "05-04a-polynomial-approximation.typ"
#include "05-04b-mergelyan-theorem.typ"
#include "05-04c-faber-bernstein.typ"
#include "05-04d-area-orthogonal-polynomials.typ"
#include "06-01a-harmonic-poisson.typ"
#include "06-01b-harmonic-dirichlet-green.typ"
#include "06-02a-hydrodynamic-potentials.typ"
#include "06-02b-joukowski-lift.typ"
#include "06-03a-subharmonic-maximum.typ"
#include "06-03b-phragmen-lindelof.typ"
#include "06-04a-poisson-jensen-blaschke.typ"
#include "06-05a-bounded-type-functions.typ"
#include "06-06a-bounded-type-boundary.typ"
#include "07-01a-entire-growth-order.typ"
#include "07-01b-entire-indicator-picard.typ"
#include "07-02a-weierstrass-products-zeros.typ"
#include "07-02b-hadamard-borel-genus.typ"
#include "07-03a-meromorphic-partial-fractions.typ"
#include "07-04a-gamma-products-integrals.typ"
#include "07-04b-gamma-asymptotics-stirling.typ"
#include "07-05a-periodic-functions.typ"
#include "07-06a-elliptic-basic-properties.typ"
#include "07-06b-weierstrass-p-function.typ"
#include "07-06c-elliptic-inversion.typ"
#include "07-06d-weierstrass-sigma-pendulum.typ"
#include "07-06e-jacobi-theta-functions.typ"
#include "07-06f-theta-representations-products.typ"
#include "07-07a-nevanlinna-characteristic-defects.typ"
#include "07-07b-meromorphic-growth-factorization.typ"
#include "08-01a-abstract-riemann-surfaces.typ"
#include "08-02a-triangulation-internal-mappings.typ"
#include "08-03a-proper-riemann-surfaces.typ"
#include "08-04a-analytic-continuation-image.typ"
#include "08-05a-continuation-monodromy-star.typ"
#include "08-05b-painleve-gap-summation.typ"
#include "08-05c-analytic-image-riemann-structure.typ"
#include "08-06a-singularities-branch-boundary.typ"
#include "08-06b-algebraic-functions.typ"
#include "08-07a-reflection-schwarz-christoffel.typ"
#include "08-07b-schwarz-christoffel-infinite-polygons.typ"
#include "08-08a-modular-picard-julia.typ"
#include "appendix-a-bases-duality.typ"
#include "appendix-b-completeness-applications.typ"
#include "appendix-c-strong-independence-interpolation.typ"
#include "appendix-d-kernel-bases-duality-faber.typ"
#include "80-bibliography.typ"
#include "90-index.typ"
