# Lean proofs for Manuscripts by T

The supplement contains 34 audited declarations in one module per manuscript.
The scope below gives the exact claims checked. Other arguments in the papers use written proofs.
The coverage manifest binds each module to the SHA-256 digests of the PDF and LaTeX file in this collection.

## Replay

Use Python 3.11 or newer and Lean 4.19.0, commit 6caaee842e94.
Only the libraries bundled with Lean are required. The included toolchain file pins this version for Elan.

Run from this directory with Elan installed, or pass the path to the pinned Lean binary.

```sh
python3 verify.py "$(elan which lean)"
```

Add `--papers ..` when this directory is in the manuscript collection.
After extracting the ZIP elsewhere, pass the location of the collection with that option.
The replay matches every mapped theorem and rejects extra axioms or stale manuscript and proof hashes.
The allowed Lean axioms are `propext`, `Classical.choice`, `Quot.sound`.

[Coverage manifest](coverage.json) · [Verification receipt](receipt.json) · [Pinned Lean release](https://github.com/leanprover/lean4/releases/tag/v4.19.0)

## Paper-to-proof map

### Adaptive Repair Scheduling with a Protected Appeal Deadline

Lean source · [AdaptiveRepair.lean](AdaptiveRepair.lean)

- **Optimal use of completed-job evidence** (PDF p. 3). Attainment and the upper bound for combining optimal continuations after an observed duration, for a fixed admissible first job. The full scheduling recursion and reserve model use written proofs. `attained_branch_max`.

### Minimax Allocation of Limited Human Review Across Protected Groups

Lean source · [ProtectedReviewAllocation.lean](ProtectedReviewAllocation.lean)

- **An exact continuous allocation** (PDF p. 2). Budget and floor preservation in a two-coordinate rounding move, endpoint attainment, and preservation of expected counts. The minimax sampling and full rounding arguments use written proofs. `pair_swap_feasible`, `swap_expectation`.

### Minimax Audit Allocation for Paired Forecast Evaluation

Lean source · [ForecastAuditAllocation.lean](ForecastAuditAllocation.lean)

- **Allocating audits for a fixed paired comparison** (PDF p. 2). Two-point residual-moment difference used in the worst-probability calculation. The clipped square-root allocation and minimax arguments use written proofs. `residual_variance_difference`.
- **Paired evaluation with a hard slot limit** (PDF p. 3). One-slot gain and its diminishing denominator in the discrete audit design, after clearing denominators. `scaled_one_slot_gain`, `marginal_denominator_monotone`.

### Reversible Containment When Agent Intent Is Unidentified

Lean source · [ReversibleContainment.lean](ReversibleContainment.lean)

- **When a reversible hold improves the decision** (PDF p. 2). The support-line obstruction and the equalizer weights for both hold mixtures. The complete loss optimization and total-variation extension use written proofs. `above_support_cannot_improve`, `restriction_hold_equalizes`, `release_hold_equalizes`.

### Sequential Harm Audits Under Selective Reporting

Lean source · [SelectiveHarmAudits.lean](SelectiveHarmAudits.lean)

- **A sharp conditional reporting bound** (PDF p. 2). Denominator-cleared admitted-harm comparison and the sign of the one-step conditional factor excess. The stochastic stopping argument uses a written proof. `admitted_fraction_bound`, `conditional_factor_excess`.

### Minimum Revalidation Across Uncertain Dependency Histories

Lean source · [MinimumRevalidation.lean](MinimumRevalidation.lean)

- **When the union is an exact recovery model** (PDF p. 2). Both directions of the union-exactness criterion for eligible path sets, including the complement witness when the criterion fails. Graph construction and optimization use written proofs. `union_cut_exact`.

### Quorum Intersection and Fenced Cutover for Agent Tools

Lean source · [QuorumCutover.lean](QuorumCutover.lean)

- **Exact thresholds** (PDF p. 2). Exact algebraic reduction and clamped-median minimization of the joint/joint overlap objective. Realization by actual signer sets and effect-sink claims use written proofs. `rewrite_objective`, `clamped_median_minimizes`.

### Recovery Certificates Under Bounded Provenance Omissions

Lean source · [RecoveryOmissions.lean](RecoveryOmissions.lean)

- **The minimum omission that opens a path** (PDF p. 2). A budgeted omission exposes a path exactly when some candidate path fits the budget, for any monotone size applied to its set of missing edges or labels. Search algorithms and hardness use written proofs. `hidden_path_iff`.

### Revocation Latency for Disconnected Agent Tools

Lean source · [RevocationLatency.lean](RevocationLatency.lean)

- **Expiry under bounded clock drift** (PDF p. 2). Exact interval propagation and the necessary and sufficient latest-commit cutoff on a common integer time scale. The continuous rate model and late-attestation handling use written proofs. `propagate_intersect_iff`, `latest_commit_iff`.

### Transferable Exposure Escrow Under Ambiguous Agent Effects

Lean source · [ExposureEscrow.lean](ExposureEscrow.lean)

- **Two protocols with one accounting rule** (PDF p. 2). Ledger conservation for arbitrary traces of the specified aggregate moves, and the physical cap given sink-side backing. At-most-once execution and durable identity remain protocol assumptions. `conservation`, `physical_cap`.

### Causal Benefit and Policy Risk Under Optional Assistance

Lean source · [CausalBenefit.lean](CausalBenefit.lean)

- **A positive mean can conceal individual harm** (PDF p. 4). Necessity and sufficiency of the joint benefit/harm region, including an explicit common-success cell on a common rational scale. Identification of the marginal intervals uses written proofs. `sharp_coupling_region`.

### Certifying Cumulative Harm Across Training Checkpoints

Lean source · [CumulativeHarm.lean](CumulativeHarm.lean)

- **Linking checkpoints on a turning path** (PDF p. 4). Path inequalities, negative-cycle infeasibility, and the two directed bounds on harm change. Smooth interpolation and sharp attainability of the continuous model use written proofs. `path_bound`, `negative_cycle_refutes`, `two_path_bounds`.

### Consent Guarantees for Multi-Step Assistance

Lean source · [ConsentGuarantees.lean](ConsentGuarantees.lean)

- **Permission across a sequence of effects** (PDF p. 2). The viability recursion is equivalent to the existence of an observation-contingent plan that obeys permissions and hands off within the horizon. The proposition's assertion that a randomized policy under a pathwise guarantee can use only viable first actions uses a written proof. The antichain algorithm uses written proofs. `deadline_plan_iff`.

### Matched Preference Labels Under Source Failures

Lean source · [MatchedPreferences.lean](MatchedPreferences.lean)

- **A shared fault budget for anchor sources** (PDF p. 2). Surviving root labels admit a common component orientation exactly when no two surviving endorsements disagree, including two statements from one root. Signed graph balance and the minimum vertex-cover count use written proofs. `compatible_anchors_iff`.

### Paired Audits for Joint Failures Under Changing Incentives

Lean source · [PairedJointAudits.lean](PairedJointAudits.lean)

- **A minimax check for missed failures** (PDF p. 2). Double counting for weighted sampling policies gives the minimax upper bound from a constant hit count per sample. The uniform-policy count is exact. The binomial counts of disjoint subsets use written proofs. `swap_sums`, `minimax_upper`, `uniform_hits`.

### Robust Consultation for Option-Preserving Assistance

Lean source · [RobustConsultation.lean](RobustConsultation.lean)

- **When consultation reliability is uncertain** (PDF p. 2). Exact rectangle minimization via clamping both coordinates to the neutral midpoint, on a common integer payoff scale. The randomized game interpretation uses a written proof. `rectangle_minimum`.
- **A limit on how often to ask** (PDF p. 3). Denominator-cleared single-scenario quota inequality in the target-rate formula. The global supremum and dynamic hard-quota recursion use written proofs. `quota_bound`.

### Separating Consequence and Tone in Preference Feedback

Lean source · [ConsequenceTone.lean](ConsequenceTone.lean)

- **What two paired comparisons can establish** (PDF p. 2). Both directions of the sharp interaction interval for a normalized four-cell table, with an explicit construction on a doubled integer rating scale. `sharp_factorial_interval`.

### Subgroup Safety Certification After Checkpoint Selection

Lean source · [SubgroupSelection.lean](SubgroupSelection.lean)

- **When the maximum channel weight is rare** (PDF p. 2). The pointwise hinge majorant and its exactness for threshold allocations away from partial boundary mass. Integration, tight fractional allocation and tree leakage use written proofs. `threshold_majorant`, `threshold_tight_at_extremes`.

### When Abstention Fails to Transfer Across an Ethical Benchmark Shift

Lean source · [AbstentionTransfer.lean](AbstentionTransfer.lean)

- **Using target coverage before labels arrive** (PDF p. 2). Exact equivalence between the three projected total-variation constraints and the accepted-error mass interval at fixed coverage. Coverage optimization and lifting back to a joint distribution use written proofs. `fixed_coverage_interval`.
