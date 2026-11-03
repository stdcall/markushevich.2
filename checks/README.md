# Limited formal checks

`lean-proofs.json` binds each declaration to the corresponding semantic
passage labels and records its notation, hypotheses and limits.

`Kernel.lean` checks three steps of V §2.3. A compact set whose points
have neighbourhoods contained in all sufficiently late domains has a
common inclusion threshold. After the limiting composition is known to
be the identity, the two image equalities follow from the established
inclusions and injectivity.

These are limited topological and set-theoretic steps. The analytic
arguments and the complete Carathéodory theorem are not formalized.
The checker verifies the pinned toolchain and mathlib revision, all
expected declarations, and their axiom dependencies. Only `propext`,
`Classical.choice` and `Quot.sound` are permitted.

With the pinned compiled mathlib checkout available, run:

```sh
python scripts/check_lean.py --mathlib "$LEAN_MATHLIB"
```

If mathlib is a dependency of another Lake project, select that project
with `--lake-root` or `LEAN_LAKE_ROOT`. No dependencies are installed or
built by this command.
