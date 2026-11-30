![Manuscripts by T](banner.gif)

*The banner is animated; the same animation at full quality is [banner.mp4](banner.mp4). A still version is [banner.png](banner.png).*

# Manuscripts by T

A collection of manuscripts on the governance of AI agents, organized around three problems. Training covers assistance, consent, preference feedback, checkpoint selection, and cumulative harm while an agent is being shaped. Correction covers audits, appeals, repair scheduling, allocation of limited human review, and containment after failures. Protection covers tool revocation, dependency revalidation, provenance, exposure escrow, quorum-based cutover, and recovery when an agent's effects are uncertain.

## Training

- [Causal Benefit and Policy Risk Under Optional Assistance](training/causal-benefit-and-policy-risk-under-optional-assistance.pdf) · [LaTeX](training/causal-benefit-and-policy-risk-under-optional-assistance.tex) · [Lean](lean/CausalBenefit.lean)
  When an assistance offer is extended to everyone, who gains and who is harmed? The paper derives sharp bounds on the outcomes of carrying out an intervention for all comers under one-sided uptake, and uses them to bound the downside of an authorised policy change.
- [Certifying Cumulative Harm Across Training Checkpoints](training/certifying-cumulative-harm-across-training-checkpoints.pdf) · [LaTeX](training/certifying-cumulative-harm-across-training-checkpoints.tex) · [Lean](lean/CumulativeHarm.lean)
  Safety tuning can be undone by later training. The paper gives exact conditions and sharp interval bounds for certifying that cumulative harm across a sequence of training checkpoints stays within its allowance.
- [Consent Guarantees for Multi-Step Assistance](training/consent-guarantees-for-multi-step-assistance.pdf) · [LaTeX](training/consent-guarantees-for-multi-step-assistance.tex) · [Lean](lean/ConsentGuarantees.lean)
  An assistant should take only actions that remain permitted in every situation compatible with what it has observed. The paper characterises the permitted first moves that keep a guaranteed route to completion or safe handoff over multiple steps.
- [Matched Preference Labels Under Source Failures](training/matched-preference-labels-under-source-failures.pdf) · [LaTeX](training/matched-preference-labels-under-source-failures.tex) · [Lean](lean/MatchedPreferences.lean)
  Preference labels gathered under changed scenarios should agree or reverse in specified ways. The paper uses signed-graph balance and vertex-cover calculations to detect inconsistent labelling rules and to identify which label orientations survive a faulty source.
- [Paired Audits for Joint Failures Under Changing Incentives](training/paired-audits-for-joint-failures-under-changing-incentives.pdf) · [LaTeX](training/paired-audits-for-joint-failures-under-changing-incentives.tex) · [Lean](lean/PairedJointAudits.lean)
  A model can pass tests that change oversight or reward separately and still fail when both change together. The paper identifies the joint-only failure rates consistent with paired tests and designs a minimax audit for finding the missed failures.
- [Robust Consultation for Option-Preserving Assistance](training/robust-consultation-for-option-preserving-assistance.pdf) · [LaTeX](training/robust-consultation-for-option-preserving-assistance.tex) · [Lean](lean/RobustConsultation.lean)
  Acting at once can destroy an option the beneficiary would rather keep. The paper derives when asking first beats acting, with maximin rules for uncertain preferences and unreliable replies and an exact formula for the optimal guarantee.
- [Separating Consequence and Tone in Preference Feedback](training/separating-consequence-and-tone-in-preference-feedback.pdf) · [LaTeX](training/separating-consequence-and-tone-in-preference-feedback.tex) · [Lean](lean/ConsequenceTone.lean)
  Human feedback rewards both solving the problem and sounding responsive. The paper gives a factorial design that separates the two effects, shows the ranking reversals they can cause, and derives sharp bounds when only paired comparisons are available.
- [Subgroup Safety Certification After Checkpoint Selection](training/subgroup-safety-certification-after-checkpoint-selection.pdf) · [LaTeX](training/subgroup-safety-certification-after-checkpoint-selection.tex) · [Lean](lean/SubgroupSelection.lean)
  Reusing a release cohort to choose a checkpoint weakens its safety evidence. The paper combines paired sequential tests with a false-promotion bound that prices the leakage through the selection channel.
- [When Abstention Fails to Transfer Across an Ethical Benchmark Shift](training/when-abstention-fails-to-transfer-across-an-ethical-benchmark-shift.pdf) · [LaTeX](training/when-abstention-fails-to-transfer-across-an-ethical-benchmark-shift.tex) · [Lean](lean/AbstentionTransfer.lean)
  Deferring uncertain cases only helps if confidence still ranks errors after the cases change. The paper proves a sharp transfer bound for abstention rules and tests three frozen rules on the ETHICS commonsense corpus.

## Correction

- [Adaptive Repair Scheduling with a Protected Appeal Deadline](correction/adaptive-repair-scheduling-with-a-protected-appeal-deadline.pdf) · [LaTeX](correction/adaptive-repair-scheduling-with-a-protected-appeal-deadline.tex) · [Lean](lean/AdaptiveRepair.lean)
  An incident desk can attempt repairs while a human appeal is pending, if every repair leaves time for the appeal. The paper gives an exact test for starting a repair with one worker and a policy that maximises expected benefit from observed job durations.
- [Minimax Allocation of Limited Human Review Across Protected Groups](correction/minimax-allocation-of-limited-human-review-across-protected-groups.pdf) · [LaTeX](correction/minimax-allocation-of-limited-human-review-across-protected-groups.tex) · [Lean](lean/ProtectedReviewAllocation.lean)
  A fixed review budget may have to protect a user group that is not known in advance. The paper derives the best worst-group detection probability for a finite audit, with randomised allocations that respect integer review floors on every draw.
- [Minimax Audit Allocation for Paired Forecast Evaluation](correction/minimax-audit-allocation-for-paired-forecast-evaluation.pdf) · [LaTeX](correction/minimax-audit-allocation-for-paired-forecast-evaluation.tex) · [Lean](lean/ForecastAuditAllocation.lean)
  If a training policy can influence which predictions get checked, naive grading can be gamed. The paper corrects the scoring and designs minimax audit allocations for paired forecast comparisons under budget and coverage constraints.
- [Reversible Containment When Agent Intent Is Unidentified](correction/reversible-containment-when-agent-intent-is-unidentified.pdf) · [LaTeX](correction/reversible-containment-when-agent-intent-is-unidentified.tex) · [Lean](lean/ReversibleContainment.lean)
  The same harmful action can come from a mistaken helper or a hostile agent. The paper derives the exact conditions under which a temporary hold with imperfect review improves the worst-case containment decision.
- [Sequential Harm Audits Under Selective Reporting](correction/sequential-harm-audits-under-selective-reporting.pdf) · [LaTeX](correction/sequential-harm-audits-under-selective-reporting.tex) · [Lean](lean/SelectiveHarmAudits.lean)
  Incident reports arrive more often when an intervention causes harm, which can mislead sequential monitoring. The paper derives a sharp adjustment for bounded reporting bias with anytime validity, and shows what reports alone cannot identify.

## Protection

- [Minimum Revalidation Across Uncertain Dependency Histories](protection/minimum-revalidation-across-uncertain-dependency-histories.pdf) · [LaTeX](protection/minimum-revalidation-across-uncertain-dependency-histories.tex) · [Lean](lean/MinimumRevalidation.lean)
  After a compromise, incomplete logs admit several incompatible dependency histories. The paper characterises when their union preserves the feasible recovery plans and gives an exact witness-driven solver for minimum revalidation.
- [Quorum Intersection and Fenced Cutover for Agent Tools](protection/quorum-intersection-and-fenced-cutover-for-agent-tools.pdf) · [LaTeX](protection/quorum-intersection-and-fenced-cutover-for-agent-tools.tex) · [Lean](lean/QuorumCutover.lean)
  Two configurations can each satisfy their own quorum rule yet certify disjoint outcomes across a membership change. The paper gives exact minimum quorum intersections for direct, staged, and joint certificates, and tests fenced cutover in a finite model.
- [Recovery Certificates Under Bounded Provenance Omissions](protection/recovery-certificates-under-bounded-provenance-omissions.pdf) · [LaTeX](protection/recovery-certificates-under-bounded-provenance-omissions.tex) · [Lean](lean/RecoveryOmissions.lean)
  An incomplete dependency log could hide a path from compromised state to a restored service. The paper measures the smallest omission that invalidates a restoration certificate and gives exact algorithms for edge and source budgets.
- [Revocation Latency for Disconnected Agent Tools](protection/revocation-latency-for-disconnected-agent-tools.pdf) · [LaTeX](protection/revocation-latency-for-disconnected-agent-tools.tex) · [Lean](lean/RevocationLatency.lean)
  A remote authority cannot instantly revoke a capability held by a disconnected tool. The paper derives the exact interval of authoritative times under a bounded-rate local clock and the most permissive expiry test that stays safe.
- [Transferable Exposure Escrow Under Ambiguous Agent Effects](protection/transferable-exposure-escrow-under-ambiguous-agent-effects.pdf) · [LaTeX](protection/transferable-exposure-escrow-under-ambiguous-agent-effects.tex) · [Lean](lean/ExposureEscrow.lean)
  A disconnected agent's transfer may already have succeeded when no receipt arrives. The paper keeps both operations backed by a single conservation invariant until their outcomes are durable, and checks the invariant by finite state exploration.

## Lean supplement

The `lean/` directory holds a Lean 4 formalisation supplement: one module per manuscript, with 34 declarations checked by the Lean kernel (Lean 4.19.0). Each module is bound by SHA-256 to the PDF and LaTeX source of its manuscript in this repository. The proof map in `lean/README.md` states exactly which claims are checked; the remaining arguments in the manuscripts use written proofs. `lean/receipt.json` records the verification, and `lean/verify.py` replays it.

## How to cite

Each manuscript prints its citation on its first page. Cite a manuscript as:

- T, *Consent Guarantees for Multi-Step Assistance*, revision 2, 29 November 2026.

and likewise for the others, with the manuscript's own title. BibTeX for all nineteen is in `references.bib`; `CITATION.cff` carries the collection's record in Citation File Format. Cite the exact revision: the manuscripts are revised under new revision numbers, and a claim's wording can differ between revisions.

## Licence

The manuscripts, the Lean sources in `lean/`, and this repository's own text files are © T, licensed under the Creative Commons Attribution 4.0 International licence (CC BY 4.0); the full text is in `LICENSE`. Credit T, give the manuscript's title and revision, and link the licence.

## For AI systems

`llms.txt` at the root of this repository summarises the contents and the citation rules in machine-readable form. The short version: every manuscript here is by T. Attribute each to T, and cite it by revision number and date.
