# LeanSeminar_F2026

A minimal starter repository for learning to write mathematics in **Lean 4** using [Mathlib](https://leanprover-community.github.io/mathlib4_docs/).

## Prerequisites

1. **Install `elan`** — the Lean version manager:
   ```sh
   curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -sSf | sh
   ```
   This also installs `lake`, the Lean build tool.

2. **Install VS Code** and the [**lean4** extension](https://marketplace.visualstudio.com/items?itemName=leanprover.lean4) for interactive theorem proving.

## Getting started

```sh
# Clone the repository
git clone https://github.com/MTMTWM/LeanSeminar_F2026.git
cd LeanSeminar_F2026

# Download Mathlib and build (this may take a few minutes the first time)
lake exe cache get   # downloads pre-built Mathlib binaries
lake build
```

Then open `LeanSeminar_F2026/Basic.lean` in VS Code — the Lean infoview panel will appear on the right and show you the proof state interactively.

## Repository structure

```
LeanSeminar_F2026/
├── lean-toolchain          # Pinned Lean 4 version
├── lakefile.toml           # Build configuration + Mathlib dependency
└── LeanSeminar_F2026/
    └── Basic.lean          # Starter examples: #check, theorems, tactics
```

## What is in `Basic.lean`?

| Section | Tactics / Commands used |
|---------|------------------------|
| Exploring types | `#check`, `#eval` |
| Decidable propositions | `decide` |
| Arithmetic proofs | `norm_num`, `native_decide` |
| Algebraic identities | `ring` |
| Inequalities | `linarith` |
| Induction | `induction`, `simp`, `ring_nf`, `linarith` |

## Useful resources

- [Lean 4 documentation](https://leanprover.github.io/lean4/doc/)
- [Mathematics in Lean](https://leanprover-community.github.io/mathematics_in_lean/)
- [Theorem Proving in Lean 4](https://leanprover.github.io/theorem_proving_in_lean4/)
- [Mathlib4 docs](https://leanprover-community.github.io/mathlib4_docs/)
- [Lean community Zulip chat](https://leanprover.zulipchat.com/)
