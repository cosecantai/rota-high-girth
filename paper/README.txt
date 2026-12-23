Ancillary files for the paper

    "Exact rainbow basis decompositions in high-girth matroids"
    Private working paper, 22 December 2026

The repository contains the paper, formal proofs in Lean 4 with Mathlib,
and finite checks.

The examples in Section 6 illustrate the hypotheses and are outside the
formal proof of the two theorems.

FILES

  paper/rota_high_girth.pdf, paper/rota_high_girth.tex
      The paper and its LaTeX source.

  README.md
      The statements, a guide to the formal proofs and the build instructions.

  RotaHighGirth.lean, RotaHighGirth/, lakefile.toml, lean-toolchain, lake-manifest.json
      The Lean development.

  RotaHighGirth/Paths.lean          Alternating paths in Section 2.
  RotaHighGirth/Far.lean            Corollary 2.4 on nearby hyperplanes.
  RotaHighGirth/Count.lean          Three-column inequality in Section 3.
  RotaHighGirth/Pencil.lean         Theorem 1.1 on bounded multiplicity.
  RotaHighGirth/Light.lean          Both forms of Theorem 1.2.

  Audit.lean, scripts/verify.py, scripts/Replay.lean
      Statement checks, axiom checks and kernel replay.

  scripts/checks.py
      Finite diagnostics using only the Python standard library.

  VERIFICATION.md, REVIEW.md, NOVELTY.md
      Verification record, internal proof review and comparison with prior work.

HOW TO REPRODUCE

  Install elan, Git and Python 3.10 or later. From the directory containing
  lakefile.toml, run

    lake exe cache get
    lake build
    lake env lean Audit.lean

  Audit.lean includes the following checks.

    #print axioms RotaHighGirth.boundedGrid
    #print axioms RotaHighGirth.spreadGrid
    #print axioms RotaHighGirth.concentration
    #print axioms RotaHighGirth.farCorollary

  The only reported axioms are propext, Classical.choice and Quot.sound.
  To run the build, audit and kernel replay together, run

    python3 scripts/verify.py

  To run the separate finite diagnostics, run

    python3 scripts/checks.py

  To rebuild the paper with TeX Live and latexmk, run

    cd paper
    latexmk -pdf -halt-on-error rota_high_girth.tex
