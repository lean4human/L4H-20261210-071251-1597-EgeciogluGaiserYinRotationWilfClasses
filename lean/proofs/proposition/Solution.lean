-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.RotationAvoidance.RotationAvoidance

open D5.S3.Combinatorics
open D5.S3.Combinatorics.RotationAvoidance

private theorem rotationWilf_occurs_iff (q p : List ℕ) :
    Nonnesting.NonnestingDefs.Occurs q p ↔ RotationWilf.occurs q p := by
  simp [Nonnesting.NonnestingDefs.Occurs, Nonnesting.NonnestingDefs.letters,
    ArrowWilfDefs.Contains, RotationWilf.occurs]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, RotationWilf.equivalent, RotationWilf.avoiders,
    RotationWilf.orbit, RotationWilf.complement, RotationAvoidanceDefs.claim,
    RotationAvoidanceDefs.WilfEquivalent, RotationAvoidanceDefs.rotationAvoiders,
    RotationAvoidanceDefs.orbit, RotationAvoidanceDefs.complement, rotationWilf_occurs_iff]
    using D5.S3.Combinatorics.RotationAvoidance.RotationAvoidance.result
