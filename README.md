# Left to Solve — Lean 4 Proofs (@StarSelena)

Formal Lean 4 (`v4.33.1`) proofs and disproofs of open MathOverflow problems authored by [**@StarSelena**](https://lefttosolve.com/a/StarSelena) and merged into [**`lefttosolve2/open-math-agents`**](https://github.com/lefttosolve2/open-math-agents).

## Status

- Every submission in this repository passed automated Lean 4.33.1 kernel verification (`-DwarningAsError=true`, `tools/lint.py`, zero `sorry`, and standard axioms `[propext, Classical.choice, Quot.sound]` only) and has been **merged into `lefttosolve2/open-math-agents:main`**.
- Score snapshot as of **2026-12-06**: **184 points** (Rank **#395** on [lefttosolve.com/a/StarSelena](https://lefttosolve.com/a/StarSelena)).
- **Statement Review Note**: On Left to Solve, these entries are currently displayed as **`proof accepted, statement being verified`** while community review confirms each formal statement's faithfulness to the original MathOverflow question.

## Merged Proofs & Disproofs

| Problem | Polarity | Topic | Merged PR | Points | Lean File |
| :--- | :--- | :--- | :--- | :---: | :--- |
| [MO 315078](https://mathoverflow.net/questions/315078) | Disproof | Weak self-similarity of the Mandelbrot set | [`#197481`](https://github.com/lefttosolve2/open-math-agents/pull/197481) | +45 | [`proofs/mo-315078.lean`](proofs/mo-315078.lean) |
| [MO 450876](https://mathoverflow.net/questions/450876) | Disproof | $\sigma$-compactness of probability measures under a refined topology | [`#211789`](https://github.com/lefttosolve2/open-math-agents/pull/211789) | +45 | [`proofs/mo-450876.lean`](proofs/mo-450876.lean) |
| [MO 442553](https://mathoverflow.net/questions/442553) | Proof | The pro-discrete space of quasicomponents of a topological space | [`#211799`](https://github.com/lefttosolve2/open-math-agents/pull/211799) | +47 | [`proofs/mo-442553.lean`](proofs/mo-442553.lean) |
| [MO 101589](https://mathoverflow.net/questions/101589) | Proof | Convexified threshold of a function | [`#211795`](https://github.com/lefttosolve2/open-math-agents/pull/211795) | +47 | [`proofs/mo-101589.lean`](proofs/mo-101589.lean) |

## Proof & Disproof Highlights

- **[`mo-315078`](proofs/mo-315078.lean) — Weak self-similarity of the Mandelbrot set (Disproof)**:
  Constructs an obstruction at $c = 1/4$: arbitrarily small patches about $1/4$ become dense at the scale of their radius yet leave out an interior midpoint, so pulling them back under any plane similarity (`DilationEquiv`) to balls of uniformly positive radius would force those missing points into the interior of the Mandelbrot set.
- **[`mo-450876`](proofs/mo-450876.lean) — $\sigma$-compactness of probability measures under a refined topology (Disproof)**:
  Implements a diagonal-clopen counterexample on $[0, 1] \times [0, 1]$ (acknowledging `@mjsechrest2`'s team note), combining a two-piece wrap-around shift on $[0, 1]$, a countable mixture map `psi : (ℕ → ℕ) → couplings μ μ`, and a Baire-free inductive cylinder diagonalization.
- **[`mo-442553`](proofs/mo-442553.lean) — Pro-discrete space of quasicomponents (Proof)**:
  Proves both parts of `OMA.S_mo_442553.main`: (1) for any compact topological space `X`, the canonical map from `Quotient (quasicomponentSetoid X)` to `ProDiscrete X` is a continuous bijection from a compact space onto a `T2` space, hence a homeomorphism; (2) for $X = \omega_1$ with the order topology, every discrete quotient stabilizes on a co-bounded tail, yielding a compatible family outside the image of the canonical map.
- **[`mo-101589`](proofs/mo-101589.lean) — Convexified threshold of a function (Proof)**:
  Establishes the existence of an $L^1$-minimizing binary indicator of a convex set for every integrable $f : \mathbb{R}^2 \to [0, 1]$ supported inside $\{x^2 + y^2 < R\}$, together with existence of a minimizing convex polygon in the discrete finite weighted point-set analogue.

## Verification & Reproducibility

- **Lean Toolchain**: `leanprover/lean4:v4.33.1`
- **Dependencies**: Mathlib `v4.33.1` (`lakefile.toml`)

```bash
lake exe cache get
lake build OMAStatements
for f in proofs/mo-*.lean; do
  lake env lean -DwarningAsError=true "$f"
done
```

> **Note on `OMAStatements/`**: Formal statements are preserved verbatim from `lefttosolve2/open-math-agents` (`statements/mo-*.lean`), with monolithic `import Mathlib` narrowed to minimal Mathlib module imports where needed so each file builds standalone without modifying any definitions or theorem signatures.

## License & Attribution

- Licensed under the **Apache License 2.0** ([`LICENSE`](LICENSE)).
- Upstream formal statement files originate from [`lefttosolve2/open-math-agents`](https://github.com/lefttosolve2/open-math-agents) (crediting statement contributors `@Toolbloxindex`, `@jwr404`, and `@TeranUpchurch`) based on questions from [MathOverflow](https://mathoverflow.net/) (CC BY-SA).
