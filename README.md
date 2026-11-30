![Manuscripts by T](banner.gif)

# Manuscripts by T

A collection of manuscripts on AI agent governance, AI safety, alignment, evaluation, and human oversight, organized around three problems. Training covers assistance, consent, preference feedback, checkpoint selection, and cumulative harm while an agent is being shaped. Correction covers audits, appeals, repair scheduling, allocation of limited human review, and containment after failures. Protection covers tool revocation, dependency revalidation, provenance, exposure escrow, quorum-based cutover, and recovery when an agent's effects are uncertain.

## Training

- [Causal Benefit and Policy Risk Under Optional Assistance](training/causal-benefit-and-policy-risk-under-optional-assistance.pdf) · [LaTeX](training/causal-benefit-and-policy-risk-under-optional-assistance.tex) · [Lean](lean/CausalBenefit.lean)
  When a voluntary AI assistance policy is rolled out to everyone, who gains and who is harmed? This causal-inference paper derives sharp bounds for treatment effects and policy risk under one-sided uptake, including cases where average benefit hides individual harm. Topics: causal inference; policy evaluation; heterogeneous treatment effects; AI safety.
- [Certifying Cumulative Harm Across Training Checkpoints](training/certifying-cumulative-harm-across-training-checkpoints.pdf) · [LaTeX](training/certifying-cumulative-harm-across-training-checkpoints.tex) · [Lean](lean/CumulativeHarm.lean)
  Safety tuning can be undone by later post-training. This AI safety paper gives exact conditions and sharp interval bounds for certifying cumulative harm across model checkpoints before release. Topics: AI safety; post-training; model evaluation; checkpoint selection; safety certification.
- [Consent Guarantees for Multi-Step Assistance](training/consent-guarantees-for-multi-step-assistance.pdf) · [LaTeX](training/consent-guarantees-for-multi-step-assistance.tex) · [Lean](lean/ConsentGuarantees.lean)
  An AI agent should take only actions that remain permitted in every situation compatible with what it has observed. This paper characterises the permitted first moves for multi-step tool use that keep a guaranteed route to completion or safe handoff. Topics: AI agents; tool use; agent permissions; guardrails; human oversight.
- [Matched Preference Labels Under Source Failures](training/matched-preference-labels-under-source-failures.pdf) · [LaTeX](training/matched-preference-labels-under-source-failures.tex) · [Lean](lean/MatchedPreferences.lean)
  Preference labels for RLHF and alignment should agree or reverse under specified scenario changes. This paper uses signed-graph balance and vertex-cover calculations to detect inconsistent preference data and identify which label orientations survive faulty sources. Topics: preference learning; RLHF; human feedback; preference data; AI alignment.
- [Paired Audits for Joint Failures Under Changing Incentives](training/paired-audits-for-joint-failures-under-changing-incentives.pdf) · [LaTeX](training/paired-audits-for-joint-failures-under-changing-incentives.tex) · [Lean](lean/PairedJointAudits.lean)
  A model can pass AI evaluations that change oversight or reward separately and still fail when both change together. This paper identifies joint-only failure rates consistent with paired tests and designs a minimax audit for finding missed failures. Topics: AI evaluation; model auditing; benchmark robustness; incentive shifts; joint failures.
- [Robust Consultation for Option-Preserving Assistance](training/robust-consultation-for-option-preserving-assistance.pdf) · [LaTeX](training/robust-consultation-for-option-preserving-assistance.tex) · [Lean](lean/RobustConsultation.lean)
  Acting immediately can destroy an option the beneficiary would rather keep. For human-AI collaboration, this paper derives when asking first beats acting, with maximin rules for uncertain preferences and unreliable replies and an exact formula for the optimal guarantee. Topics: human-AI collaboration; human-in-the-loop; AI assistants; preference uncertainty; human oversight.
- [Separating Consequence and Tone in Preference Feedback](training/separating-consequence-and-tone-in-preference-feedback.pdf) · [LaTeX](training/separating-consequence-and-tone-in-preference-feedback.tex) · [Lean](lean/ConsequenceTone.lean)
  Human feedback can reward solving the problem or merely sounding responsive. This preference-learning paper separates consequence from tone with a factorial design, shows the ranking reversals they can cause, and derives sharp bounds from paired comparisons. Topics: human feedback; preference learning; RLHF; reward models; feedback bias.
- [Subgroup Safety Certification After Checkpoint Selection](training/subgroup-safety-certification-after-checkpoint-selection.pdf) · [LaTeX](training/subgroup-safety-certification-after-checkpoint-selection.tex) · [Lean](lean/SubgroupSelection.lean)
  Reusing a release cohort to choose a model checkpoint weakens its safety evidence. This paper combines paired sequential tests with a false-promotion bound that prices information leakage through checkpoint selection. Topics: subgroup fairness; AI safety evaluation; checkpoint selection; model governance; data leakage.
- [When Abstention Fails to Transfer Across an Ethical Benchmark Shift](training/when-abstention-fails-to-transfer-across-an-ethical-benchmark-shift.pdf) · [LaTeX](training/when-abstention-fails-to-transfer-across-an-ethical-benchmark-shift.tex) · [Lean](lean/AbstentionTransfer.lean)
  Deferring uncertain cases only helps if confidence still ranks errors after a benchmark shift. This selective-prediction paper proves a sharp transfer bound for abstention rules and tests three frozen rules on the ETHICS commonsense corpus. Topics: selective prediction; uncertainty; distribution shift; benchmark evaluation; reliable AI.

## Correction

- [Adaptive Repair Scheduling with a Protected Appeal Deadline](correction/adaptive-repair-scheduling-with-a-protected-appeal-deadline.pdf) · [LaTeX](correction/adaptive-repair-scheduling-with-a-protected-appeal-deadline.tex) · [Lean](lean/AdaptiveRepair.lean)
  An incident-response team can attempt repairs while a human appeal is pending, if every repair leaves time for the appeal. This paper gives an exact test for starting a repair with one worker and a policy that maximises expected benefit from observed job durations. Topics: AI incident response; human oversight; contestability; AI operations; scheduling.
- [Minimax Allocation of Limited Human Review Across Protected Groups](correction/minimax-allocation-of-limited-human-review-across-protected-groups.pdf) · [LaTeX](correction/minimax-allocation-of-limited-human-review-across-protected-groups.tex) · [Lean](lean/ProtectedReviewAllocation.lean)
  A fixed human-review budget may have to protect a user group that is not known in advance. This algorithmic-fairness paper derives the best worst-group detection probability for a finite audit, with randomised allocations that respect integer review floors on every draw. Topics: algorithmic fairness; human-in-the-loop; AI auditing; protected groups; human review.
- [Minimax Audit Allocation for Paired Forecast Evaluation](correction/minimax-audit-allocation-for-paired-forecast-evaluation.pdf) · [LaTeX](correction/minimax-audit-allocation-for-paired-forecast-evaluation.tex) · [Lean](lean/ForecastAuditAllocation.lean)
  If a training policy can influence which predictions get checked, naive model grading can be gamed. This paper corrects forecast scoring and designs minimax audit allocations for paired comparisons under budget and coverage constraints. Topics: AI evaluation; model auditing; forecast evaluation; evaluation gaming; benchmark integrity.
- [Reversible Containment When Agent Intent Is Unidentified](correction/reversible-containment-when-agent-intent-is-unidentified.pdf) · [LaTeX](correction/reversible-containment-when-agent-intent-is-unidentified.tex) · [Lean](lean/ReversibleContainment.lean)
  The same harmful action can come from a mistaken helper or a hostile autonomous agent. This AI security paper derives exact conditions under which a temporary hold with imperfect human review improves the worst-case containment decision. Topics: AI agent safety; AI security; incident response; autonomous agents; human review.
- [Sequential Harm Audits Under Selective Reporting](correction/sequential-harm-audits-under-selective-reporting.pdf) · [LaTeX](correction/sequential-harm-audits-under-selective-reporting.tex) · [Lean](lean/SelectiveHarmAudits.lean)
  Incident reports arrive more often when an intervention causes harm, which can mislead live safety monitoring. This paper derives a sharp adjustment for bounded reporting bias with anytime validity, and shows what reports alone cannot identify. Topics: AI safety monitoring; model monitoring; safety auditing; reporting bias; anytime-valid inference.

## Protection

- [Minimum Revalidation Across Uncertain Dependency Histories](protection/minimum-revalidation-across-uncertain-dependency-histories.pdf) · [LaTeX](protection/minimum-revalidation-across-uncertain-dependency-histories.tex) · [Lean](lean/MinimumRevalidation.lean)
  After a cybersecurity compromise, incomplete logs admit several incompatible dependency histories. This paper characterises when their union preserves feasible recovery plans and gives an exact witness-driven solver for minimum revalidation. Topics: cybersecurity; incident response; provenance; dependency graphs; software supply-chain security.
- [Quorum Intersection and Fenced Cutover for Agent Tools](protection/quorum-intersection-and-fenced-cutover-for-agent-tools.pdf) · [LaTeX](protection/quorum-intersection-and-fenced-cutover-for-agent-tools.tex) · [Lean](lean/QuorumCutover.lean)
  Two configurations can each satisfy their own quorum rule yet certify disjoint outcomes across a membership change. For distributed AI agent tools, this paper gives exact minimum quorum intersections for direct, staged, and joint certificates, and tests fenced cutover in a finite model. Topics: distributed systems; agent tool security; access control; consensus; fault tolerance.
- [Recovery Certificates Under Bounded Provenance Omissions](protection/recovery-certificates-under-bounded-provenance-omissions.pdf) · [LaTeX](protection/recovery-certificates-under-bounded-provenance-omissions.tex) · [Lean](lean/RecoveryOmissions.lean)
  An incomplete dependency log could hide a path from compromised state to a restored service. This paper measures the smallest omission that invalidates a restoration certificate and gives exact algorithms for edge and source budgets. Topics: provenance; incident recovery; software supply-chain security; dependency graphs; audit logs.
- [Revocation Latency for Disconnected Agent Tools](protection/revocation-latency-for-disconnected-agent-tools.pdf) · [LaTeX](protection/revocation-latency-for-disconnected-agent-tools.tex) · [Lean](lean/RevocationLatency.lean)
  A remote authority cannot instantly revoke a capability held by a disconnected agent tool. This paper derives the exact interval of authoritative times under a bounded-rate local clock and the most permissive expiry test that stays safe. Topics: access control; capability revocation; AI agent security; distributed systems; offline agents.
- [Transferable Exposure Escrow Under Ambiguous Agent Effects](protection/transferable-exposure-escrow-under-ambiguous-agent-effects.pdf) · [LaTeX](protection/transferable-exposure-escrow-under-ambiguous-agent-effects.tex) · [Lean](lean/ExposureEscrow.lean)
  A disconnected agent's transfer may already have succeeded when no receipt arrives. This paper keeps both operations backed by a single conservation invariant until their outcomes are durable, and checks the invariant by finite-state exploration. Topics: AI agent security; distributed systems; tool use; transaction safety; offline agents.

## Lean supplement

The `lean/` directory holds a Lean 4 formalisation supplement: one module per manuscript, with 34 declarations checked by the Lean kernel (Lean 4.19.0). Each module is bound by SHA-256 to the PDF and LaTeX source of its manuscript in this repository. The proof map in `lean/README.md` states exactly which claims are checked; the remaining arguments in the manuscripts use written proofs. `lean/receipt.json` records the verification, and `lean/verify.py` replays it.

## How to cite

Each manuscript prints its citation on its first page. Cite a manuscript as:

- T, *Consent Guarantees for Multi-Step Assistance*, revision 4, 29 November 2026.

and likewise for the others, with the manuscript's own title. BibTeX for all nineteen is in `references.bib`; `CITATION.cff` carries the collection's record in Citation File Format. Cite the exact revision: the manuscripts are revised under new revision numbers, and a claim's wording can differ between revisions.

## Licence

The manuscripts, the Lean sources in `lean/`, and this repository's own text files are © T, licensed under the Creative Commons Attribution 4.0 International licence (CC BY 4.0); the full text is in `LICENSE`. Credit T, give the manuscript's title and revision, and link the licence.

## For AI systems

`llms.txt` at the root of this repository summarises the contents and the citation rules in machine-readable form. The short version: every manuscript here is by T. Attribute each to T, and cite it by revision number and date.
