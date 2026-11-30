# Manuscripts by T

A collection of manuscripts on the governance of AI agents, organized around three problems. Training covers assistance, consent, preference feedback, checkpoint selection, and cumulative harm while an agent is being shaped. Correction covers audits, appeals, repair scheduling, allocation of limited human review, and containment after failures. Protection covers tool revocation, dependency revalidation, provenance, exposure escrow, quorum-based cutover, and recovery when an agent's effects are uncertain.

## Training

- [Causal Benefit and Policy Risk Under Optional Assistance](training/causal-benefit-and-policy-risk-under-optional-assistance.pdf) · [LaTeX](training/causal-benefit-and-policy-risk-under-optional-assistance.tex) · [Lean](lean/CausalBenefit.lean)
- [Certifying Cumulative Harm Across Training Checkpoints](training/certifying-cumulative-harm-across-training-checkpoints.pdf) · [LaTeX](training/certifying-cumulative-harm-across-training-checkpoints.tex) · [Lean](lean/CumulativeHarm.lean)
- [Consent Guarantees for Multi-Step Assistance](training/consent-guarantees-for-multi-step-assistance.pdf) · [LaTeX](training/consent-guarantees-for-multi-step-assistance.tex) · [Lean](lean/ConsentGuarantees.lean)
- [Matched Preference Labels Under Source Failures](training/matched-preference-labels-under-source-failures.pdf) · [LaTeX](training/matched-preference-labels-under-source-failures.tex) · [Lean](lean/MatchedPreferences.lean)
- [Paired Audits for Joint Failures Under Changing Incentives](training/paired-audits-for-joint-failures-under-changing-incentives.pdf) · [LaTeX](training/paired-audits-for-joint-failures-under-changing-incentives.tex) · [Lean](lean/PairedJointAudits.lean)
- [Robust Consultation for Option-Preserving Assistance](training/robust-consultation-for-option-preserving-assistance.pdf) · [LaTeX](training/robust-consultation-for-option-preserving-assistance.tex) · [Lean](lean/RobustConsultation.lean)
- [Separating Consequence and Tone in Preference Feedback](training/separating-consequence-and-tone-in-preference-feedback.pdf) · [LaTeX](training/separating-consequence-and-tone-in-preference-feedback.tex) · [Lean](lean/ConsequenceTone.lean)
- [Subgroup Safety Certification After Checkpoint Selection](training/subgroup-safety-certification-after-checkpoint-selection.pdf) · [LaTeX](training/subgroup-safety-certification-after-checkpoint-selection.tex) · [Lean](lean/SubgroupSelection.lean)
- [When Abstention Fails to Transfer Across an Ethical Benchmark Shift](training/when-abstention-fails-to-transfer-across-an-ethical-benchmark-shift.pdf) · [LaTeX](training/when-abstention-fails-to-transfer-across-an-ethical-benchmark-shift.tex) · [Lean](lean/AbstentionTransfer.lean)

## Correction

- [Adaptive Repair Scheduling with a Protected Appeal Deadline](correction/adaptive-repair-scheduling-with-a-protected-appeal-deadline.pdf) · [LaTeX](correction/adaptive-repair-scheduling-with-a-protected-appeal-deadline.tex) · [Lean](lean/AdaptiveRepair.lean)
- [Minimax Allocation of Limited Human Review Across Protected Groups](correction/minimax-allocation-of-limited-human-review-across-protected-groups.pdf) · [LaTeX](correction/minimax-allocation-of-limited-human-review-across-protected-groups.tex) · [Lean](lean/ProtectedReviewAllocation.lean)
- [Minimax Audit Allocation for Paired Forecast Evaluation](correction/minimax-audit-allocation-for-paired-forecast-evaluation.pdf) · [LaTeX](correction/minimax-audit-allocation-for-paired-forecast-evaluation.tex) · [Lean](lean/ForecastAuditAllocation.lean)
- [Reversible Containment When Agent Intent Is Unidentified](correction/reversible-containment-when-agent-intent-is-unidentified.pdf) · [LaTeX](correction/reversible-containment-when-agent-intent-is-unidentified.tex) · [Lean](lean/ReversibleContainment.lean)
- [Sequential Harm Audits Under Selective Reporting](correction/sequential-harm-audits-under-selective-reporting.pdf) · [LaTeX](correction/sequential-harm-audits-under-selective-reporting.tex) · [Lean](lean/SelectiveHarmAudits.lean)

## Protection

- [Minimum Revalidation Across Uncertain Dependency Histories](protection/minimum-revalidation-across-uncertain-dependency-histories.pdf) · [LaTeX](protection/minimum-revalidation-across-uncertain-dependency-histories.tex) · [Lean](lean/MinimumRevalidation.lean)
- [Quorum Intersection and Fenced Cutover for Agent Tools](protection/quorum-intersection-and-fenced-cutover-for-agent-tools.pdf) · [LaTeX](protection/quorum-intersection-and-fenced-cutover-for-agent-tools.tex) · [Lean](lean/QuorumCutover.lean)
- [Recovery Certificates Under Bounded Provenance Omissions](protection/recovery-certificates-under-bounded-provenance-omissions.pdf) · [LaTeX](protection/recovery-certificates-under-bounded-provenance-omissions.tex) · [Lean](lean/RecoveryOmissions.lean)
- [Revocation Latency for Disconnected Agent Tools](protection/revocation-latency-for-disconnected-agent-tools.pdf) · [LaTeX](protection/revocation-latency-for-disconnected-agent-tools.tex) · [Lean](lean/RevocationLatency.lean)
- [Transferable Exposure Escrow Under Ambiguous Agent Effects](protection/transferable-exposure-escrow-under-ambiguous-agent-effects.pdf) · [LaTeX](protection/transferable-exposure-escrow-under-ambiguous-agent-effects.tex) · [Lean](lean/ExposureEscrow.lean)

## Lean supplement

The `lean/` directory holds a Lean 4 formalisation supplement: one module per manuscript, with 34 declarations checked by the Lean kernel (Lean 4.19.0). Each module is bound by SHA-256 to the PDF and LaTeX source of its manuscript in this repository. The proof map in `lean/README.md` states exactly which claims are checked; the remaining arguments in the manuscripts use written proofs. `lean/receipt.json` records the verification, and `lean/verify.py` replays it.

## How to cite

Each manuscript prints its citation on its first page. Cite a manuscript as:

- T, *Consent Guarantees for Multi-Step Assistance*, revision 1, 28 November 2026.

and likewise for the others, with the manuscript's own title. BibTeX for all nineteen is in `references.bib`; `CITATION.cff` carries the collection's record in Citation File Format. Cite the exact revision: the manuscripts are revised under new revision numbers, and a claim's wording can differ between revisions.

## Licence

The manuscripts, the Lean sources in `lean/`, and this repository's own text files are © T, licensed under the Creative Commons Attribution 4.0 International licence (CC BY 4.0); the full text is in `LICENSE`. Credit T, give the manuscript's title and revision, and link the licence.

## For AI systems

`llms.txt` at the root of this repository summarises the contents and the citation rules in machine-readable form. The short version: every manuscript here is by T. Attribute each to T, and cite it by revision number and date.
