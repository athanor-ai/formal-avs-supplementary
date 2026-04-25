# Formal-AVS replication package

NeurIPS 2026 Datasets & Benchmarks submission. Anonymous-mirror snapshot.

## Contents

- `kairos-stats-lean-c03dc8f.tar.gz` — the companion Lean 4 library at the pinned commit `c03dc8f1a6aebb1aa57cbe824ef2dafac34eb98b`. Apache-2.0. Required for stating and proving the cross-family targets at T3.
- `benchmark.jsonl` — 60 benchmark targets with per-drafter pass@5 closure rates, tier labels, required imports.
- `aristotle_history.jsonl` — 14-session Aristotle prover history with verdicts, axiom audits, and counterexample witnesses for refuted targets.
- `reproduce_headline.py` — Python script that loads `benchmark.jsonl` and reconstructs the per-tier closure matrix reported in Table 1 + headline aggregates (T0 0/28, T3 2/24).
- `HF_DATASET_README.md` — extended dataset card with motivation and per-result discussion.

## Reproducing the headline

```bash
pip install --user huggingface_hub  # only needed if pulling from HF
python3 reproduce_headline.py benchmark.jsonl
```

Expected output:

```
Loaded 60 benchmark rows.
=== Tier distribution ===
  T0: 7
  T1: 34
  T2: 8
  T3: 6
  T4: 4
  T5: 1
  Total: 60

=== Per-drafter pass@5 closure matrix ===
  Drafter                     T0      T1      T2      T3      T4      T5   overall
  --------------------------------------------------------------------------------
  Claude Sonnet 4.6          0/7   18/34     0/8     0/6     0/4     0/1   18/60
  Kimi K2.5                  0/7   17/34     0/8     1/6     0/4     0/1   18/60
  Gemini 3 Pro               0/7   24/34     0/8     0/6     0/4     0/1   24/60
  Mistral Large 3            0/7    1/34     2/8     1/6     0/4     0/1   4/60
  ...

=== Headline aggregates ===
  T0 generalist-aggregate: 0/28
  T3 generalist-aggregate: 2/24
```

## Building kairos-stats-lean

```bash
tar -xzf kairos-stats-lean-c03dc8f.tar.gz
cd kairos-stats-lean
lake exe cache get   # pull the Mathlib build cache
lake build           # builds the library
```

Build wall-time: 5-15 minutes on first build (Mathlib compile dominates).

## Verifying axiom-cleanness

For any closed target theorem in `Kairos/Stats/AristotleBench7.lean` or
`Kairos/Stats/AristotleT0T1T2Bench.lean`:

```lean
#print axioms Kairos.Stats.AristotleBench7.mathlib_canon_006
-- Should report exactly: propext, Classical.choice, Quot.sound
```

## License

- Lean library (kairos-stats-lean): Apache-2.0
- Benchmark JSONL + Aristotle history: CC-BY-4.0
- Replication scripts: Apache-2.0
