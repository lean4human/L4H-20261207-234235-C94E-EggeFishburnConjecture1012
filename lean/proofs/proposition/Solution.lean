-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Combinatorics.Fishburn.FishburnTenTwelve

open D5.S3.Combinatorics.Fishburn

private theorem occurs_iff (pattern word : List ℕ) :
    EggeFishburnTenTwelve.occurs pattern word ↔
      D5.S3.Combinatorics.Nonnesting.NonnestingDefs.Occurs pattern word := by
  simp [EggeFishburnTenTwelve.occurs,
    D5.S3.Combinatorics.Nonnesting.NonnestingDefs.Occurs,
    D5.S3.Combinatorics.Nonnesting.NonnestingDefs.letters,
    D5.S3.Combinatorics.ArrowWilfDefs.Contains]

private theorem fishburnAvoiders_eq (n : ℕ) (patterns : List (List ℕ)) :
    EggeFishburnTenTwelve.fishburnAvoiders n patterns = FishburnDefs.avoiders n patterns := by
  ext word
  change (_ ∧ EggeFishburnTenTwelve.isFishburn word ∧ _) ↔
    (_ ∧ FishburnDefs.IsFishburn word ∧ _)
  simp only [EggeFishburnTenTwelve.isFishburn, FishburnDefs.IsFishburn, occurs_iff]

private theorem classicalAvoiders_eq (n : ℕ) (patterns : List (List ℕ)) :
    EggeFishburnTenTwelve.classicalAvoiders n patterns =
      FishburnClassicalDefs.classicalAvoiders n patterns := by
  ext word
  change (word.Perm (List.range' 1 n) ∧
      ∀ pattern ∈ patterns, ¬ EggeFishburnTenTwelve.occurs pattern word) ↔
    (word.Perm (List.range' 1 n) ∧
      ∀ pattern ∈ patterns,
        ¬ D5.S3.Combinatorics.Nonnesting.NonnestingDefs.Occurs pattern word)
  simp only [occurs_iff]

private theorem claim_eq : wishpool_target_prop = FishburnClassicalDefs.claim1012 := by
  unfold wishpool_target_prop FishburnClassicalDefs.claim1012
  simp only [fishburnAvoiders_eq, classicalAvoiders_eq]

theorem wishpool_solution : wishpool_target_prop :=
  claim_eq.symm ▸ FishburnTenTwelve.result
