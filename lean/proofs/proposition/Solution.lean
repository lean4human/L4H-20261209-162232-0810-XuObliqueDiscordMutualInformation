-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Information.ObliqueDiscordMutualInformationRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro conjecture
  refine D5.S3.Quantum.Information.ObliqueDiscordMutualInformationRefutation.result ?_
  intro nA nB basis state positiveTrace
  exact conjecture nA nB basis.v basis.w basis.normalized basis.dual state positiveTrace
