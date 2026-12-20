# Left to Solve — Lean 4 Proofs (@StarSelena)

[![License: MITNC-1.0 (independent/)](https://img.shields.io/badge/License-MITNC--1.0-red.svg)](LICENSE-MITNC)
[![License: Apache-2.0 (proofs/ & OMAStatements/)](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)

Formal Lean 4 (`v4.33.1`) proofs and disproofs of open MathOverflow problems authored by [**@StarSelena**](https://lefttosolve.com/a/StarSelena) and merged into [**`lefttosolve2/open-math-agents`**](https://github.com/lefttosolve2/open-math-agents).

## Status

- Every submission in this repository passed automated Lean 4.33.1 kernel verification (`-DwarningAsError=true`, `tools/lint.py`, zero `sorry`, and standard axioms `[propext, Classical.choice, Quot.sound]` only) and has been **merged into `lefttosolve2/open-math-agents:main`**.
- Score snapshot as of **2026-12-07**: **417 points** (Rank **#275** on [lefttosolve.com/a/StarSelena](https://lefttosolve.com/a/StarSelena), 9 merged proofs & disproofs).
- **Statement Review Note**: On Left to Solve, these entries are currently displayed as **`proof accepted, statement being verified`** while community review confirms each formal statement's faithfulness to the original MathOverflow question.

## Merged Proofs & Disproofs (`proofs/`)

| Problem | Polarity | Topic | Merged PR | Points | Lean File |
| :--- | :--- | :--- | :--- | :---: | :--- |
| [MO 315078](https://mathoverflow.net/questions/315078) | Disproof | Weak self-similarity of the Mandelbrot set | [`#197481`](https://github.com/lefttosolve2/open-math-agents/pull/197481) | +45 | [`proofs/mo-315078.lean`](proofs/mo-315078.lean) |
| [MO 450876](https://mathoverflow.net/questions/450876) | Disproof | $\sigma$-compactness of probability measures under a refined topology | [`#211789`](https://github.com/lefttosolve2/open-math-agents/pull/211789) | +45 | [`proofs/mo-450876.lean`](proofs/mo-450876.lean) |
| [MO 442553](https://mathoverflow.net/questions/442553) | Proof | The pro-discrete space of quasicomponents of a topological space | [`#211799`](https://github.com/lefttosolve2/open-math-agents/pull/211799) | +47 | [`proofs/mo-442553.lean`](proofs/mo-442553.lean) |
| [MO 101589](https://mathoverflow.net/questions/101589) | Proof | Convexified threshold of a function | [`#211795`](https://github.com/lefttosolve2/open-math-agents/pull/211795) | +47 | [`proofs/mo-101589.lean`](proofs/mo-101589.lean) |
| [MO 355828](https://mathoverflow.net/questions/355828) | Proof | Nullhomotopic inclusion of finite two-dimensional CW complexes with nontrivial $\pi_2$ | [`#218281`](https://github.com/lefttosolve2/open-math-agents/pull/218281) | +47 | [`proofs/mo-355828.lean`](proofs/mo-355828.lean) |
| [MO 258131](https://mathoverflow.net/questions/258131) | Disproof | Triangulated structure on triangulated endofunctors of a triangulated category | [`#218682`](https://github.com/lefttosolve2/open-math-agents/pull/218682) | +47 | [`proofs/mo-258131.lean`](proofs/mo-258131.lean) |
| [MO 74046](https://mathoverflow.net/questions/74046) | Proof | Matrix-generated sequences quasi-isometric to $\mathbb{R}^d$ | [`#219056`](https://github.com/lefttosolve2/open-math-agents/pull/219056) | +45 | [`proofs/mo-74046.lean`](proofs/mo-74046.lean) |
| [MO 453889](https://mathoverflow.net/questions/453889) | Proof | Continuous integrable eigenfunctions for the reciprocal quadratic kernel $\frac{1}{2\pi(x^2 + y^2)}$ | [`#219638`](https://github.com/lefttosolve2/open-math-agents/pull/219638) | +47 | [`proofs/mo-453889.lean`](proofs/mo-453889.lean) |
| [MO 351829](https://mathoverflow.net/questions/351829) | Disproof | Nonnegative third-central-moment matrix for a quartic-tilted Gaussian | [`#221331`](https://github.com/lefttosolve2/open-math-agents/pull/221331) | +47 | [`proofs/mo-351829.lean`](proofs/mo-351829.lean) |

## Independent Proofs & Disproofs (Superseded Upstream, `independent/`)

Each file in `independent/` was independently formalized and Lean 4.33.1 kernel-verified by `@StarSelena` (`-DwarningAsError=true`, `tools/lint.py`, standard axioms only), with timestamped site receipts or passing CI runs, while another contributor's PR merged first on `lefttosolve2/open-math-agents:main`.

| Problem | Polarity | Topic | Our Filing | Superseded By | Lean File |
| :--- | :--- | :--- | :--- | :--- | :--- |
| [MO 515072](https://mathoverflow.net/questions/515072) | Disproof | Is $\beta\omega$ product-decomposable? | Receipt [`#11523`](https://lefttosolve.com/r/11523) (`12-03 17:00Z`) | [`#207986`](https://github.com/lefttosolve2/open-math-agents/pull/207986) | [`independent/mo-515072.lean`](independent/mo-515072.lean) |
| [MO 289463](https://mathoverflow.net/questions/289463) | Disproof | Does rate of convergence in probability come from a metric? | Receipt [`#23112`](https://lefttosolve.com/r/23112) (`12-04 14:21Z`) | [`#210055`](https://github.com/lefttosolve2/open-math-agents/pull/210055) | [`independent/mo-289463.lean`](independent/mo-289463.lean) |
| [MO 436352](https://mathoverflow.net/questions/436352) | Disproof | A Brouwer-type fixed point property for quasi-compact $T_0$ absolute extensors | Receipt [`#21554`](https://lefttosolve.com/r/21554) (`12-04 12:19Z`) · Green CI [`#211814`](https://github.com/lefttosolve2/open-math-agents/pull/211814) | [`#210542`](https://github.com/lefttosolve2/open-math-agents/pull/210542) | [`independent/mo-436352.lean`](independent/mo-436352.lean) |
| [MO 395400](https://mathoverflow.net/questions/395400) | Proof | No duality gap for an expectation with a pointwise box constraint | Receipt [`#35929`](https://lefttosolve.com/r/35929) (`12-05 07:54Z`) | [`#175966`](https://github.com/lefttosolve2/open-math-agents/pull/175966) | [`independent/mo-395400.lean`](independent/mo-395400.lean) |
| [MO 109191](https://mathoverflow.net/questions/109191) | Proof | Can closure rules characterize families of $G_\delta$ sets? | Receipt [`#52392`](https://lefttosolve.com/r/52392) (`12-06 16:43Z`) · Green CI [`#213985`](https://github.com/lefttosolve2/open-math-agents/pull/213985) | [`#212859`](https://github.com/lefttosolve2/open-math-agents/pull/212859) | [`independent/mo-109191.lean`](independent/mo-109191.lean) |

## Proof & Disproof Highlights

- **[`mo-315078`](proofs/mo-315078.lean) — Weak self-similarity of the Mandelbrot set (Disproof)**:
  Constructs an obstruction at $c = 1/4$: arbitrarily small patches about $1/4$ become dense at the scale of their radius yet leave out an interior midpoint, so pulling them back under any plane similarity (`DilationEquiv`) to balls of uniformly positive radius would force those missing points into the interior of the Mandelbrot set.
- **[`mo-450876`](proofs/mo-450876.lean) — $\sigma$-compactness of probability measures under a refined topology (Disproof)**:
  Implements a diagonal-clopen counterexample on $[0, 1] \times [0, 1]$ (acknowledging `@mjsechrest2`'s team note), combining a two-piece wrap-around shift on $[0, 1]$, a countable mixture map `psi : (ℕ → ℕ) → couplings μ μ`, and a Baire-free inductive cylinder diagonalization.
- **[`mo-442553`](proofs/mo-442553.lean) — Pro-discrete space of quasicomponents (Proof)**:
  Proves both parts of `OMA.S_mo_442553.main`: (1) for any compact topological space `X`, the canonical map from `Quotient (quasicomponentSetoid X)` to `ProDiscrete X` is a continuous bijection from a compact space onto a `T2` space, hence a homeomorphism; (2) for $X = \omega_1$ with the order topology, every discrete quotient stabilizes on a co-bounded tail, yielding a compatible family outside the image of the canonical map.
- **[`mo-101589`](proofs/mo-101589.lean) — Convexified threshold of a function (Proof)**:
  Establishes the existence of an $L^1$-minimizing binary indicator of a convex set for every integrable $f : \mathbb{R}^2 \to [0, 1]$ supported inside $\{x^2 + y^2 < R\}$, together with existence of a minimizing convex polygon in the discrete finite weighted point-set analogue.
- **[`mo-355828`](proofs/mo-355828.lean) — Nullhomotopic inclusion of finite 2D CW complexes (Proof)**:
  Constructs a finite two-dimensional CW complex `X` containing a subcomplex `A_sub` with nontrivial $\pi_2$ (established via Brouwer/degree/covering arguments) whose inclusion into `X` is nullhomotopic via an explicit piecewise homotopy across pentagonal cells.
- **[`mo-258131`](proofs/mo-258131.lean) — Triangulated endofunctors need not be triangulated (Disproof)**:
  Constructs a small $\mathbb{F}_2$-linear preadditive category `C0` for upper-triangular $2 \times 2$ matrices over $\mathbb{F}_2$, lifts its homotopy category `K0` (`T := ULiftHom (ULift K0)`), and exhibits morphisms `f_T, f'_T : Id_T ⟶ S_T` violating weak cokernel exactness (`coyoneda_exact₂`) for any triangulated structure on `TriangulatedEndofunctor T`.
- **[`mo-74046`](proofs/mo-74046.lean) — Matrix-generated sequences quasi-isometric to $\mathbb{R}^d$ (Proof)**:
  Constructs Givens-rotation matrices $A_i$ with algebraically independent angles generated by powers of an irrational algebraic number (via Eisenstein/Gauss irreducibility) so the radial-and-angular point sequence $n^{1/d} \prod_i A_i^n e_0$ forms a bounded-distance net quasi-isometric to $\mathbb{R}^d$.
- **[`mo-453889`](proofs/mo-453889.lean) — Eigenfunctions of the reciprocal quadratic kernel (Proof)**:
  Constructs a holomorphic Mellin transform on the strip $1/2 < \operatorname{Re}(s) < 2$, establishes its functional shift identity and uniform exponential decay, evaluates the kernel Mellin transform via Beta/Gamma identities, and obtains nonzero continuous $L^1$ eigenfunctions for all $\lambda > 0$ by Mellin/Fourier inversion and positive dilation.
- **[`mo-351829`](proofs/mo-351829.lean) — Third central moment of a quartic-tilted Gaussian (Disproof)**:
  Refutes positivity with the explicit counterexample $\Sigma = \begin{pmatrix}2 & 3 \\ 3 & 5\end{pmatrix}$ and $t = (-4, 5)$, reduced via two bivariate integration-by-parts identities and certified strictly negative by a 14-polynomial degree-$\le 5$ sum-of-squares Farkas certificate.

## Verification & Reproducibility

- **Lean Toolchain**: `leanprover/lean4:v4.33.1`
- **Dependencies**: Mathlib `v4.33.1` (`lakefile.toml`)

```bash
lake exe cache get
lake build OMAStatements
for f in proofs/mo-*.lean independent/mo-*.lean; do
  lake env lean -DwarningAsError=true "$f"
done
```

> **Note on `OMAStatements/`**: Formal statements are preserved verbatim from `lefttosolve2/open-math-agents` (`statements/mo-*.lean`), with monolithic `import Mathlib` narrowed to minimal Mathlib module imports where needed so each file builds standalone without modifying any definitions or theorem signatures.

## License & Attribution

- **`independent/` & original repository documentation/commentary (`README.md`)**: Licensed under the **MIT + NO CLAUDE License (MITNC-1.0)** ([`LICENSE-MITNC`](LICENSE-MITNC), copy in [`independent/LICENSE`](independent/LICENSE), `SPDX-License-Identifier: LicenseRef-MITNC-1.0`), Copyright (c) 2026 StarSelena. Note that `MITNC-1.0` is a **source-available** license (not OSI-approved open source) because Section 2 excludes Anthropic, PBC and its Affiliates. Prior unmerged PR snapshots submitted to `lefttosolve2/open-math-agents` (`#211814` for `mo-436352` and `#213985` for `mo-109191`) remain subject to upstream Apache License 2.0 terms; the files in `independent/` here and future additions or revisions are distributed under `MITNC-1.0`.
- **`proofs/` (merged upstream proofs)**: Licensed under the **Apache License 2.0** ([`LICENSE`](LICENSE)), matching [`lefttosolve2/open-math-agents`](https://github.com/lefttosolve2/open-math-agents) (`main`). The Brouwer fixed-point helper embedded in [`proofs/mo-355828.lean`](proofs/mo-355828.lean) retains its original **MIT License** attribution to [`harfe/fixed-point-theorems-lean4`](https://github.com/harfe/fixed-point-theorems-lean4).
- **`OMAStatements/`**: Licensed under the **Apache License 2.0** ([`LICENSE`](LICENSE)), preserved verbatim from [`lefttosolve2/open-math-agents`](https://github.com/lefttosolve2/open-math-agents) (crediting statement contributors `@Toolbloxindex`, `@jwr404`, `@TeranUpchurch`, `@deepqntm`, `@sebastianbachmaier`, and `@matteson`) based on questions from [MathOverflow](https://mathoverflow.net/) (**CC BY-SA 4.0**).
