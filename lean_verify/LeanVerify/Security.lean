import LeanVerify.Invariants
namespace LeanVerify
theorem algofeed_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : algofeed_lensMint st amt val = none := by
  simp [algofeed_lensMint, hLock]

theorem algofeed_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * algofeed_lensUnitCostWei) : algofeed_lensMint st amt val = none := by
  unfold algofeed_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem algofeed_lens_zero_owner_rejected (st : ContractState) :
    algofeed_lensAcceptOwner st 0 = none := by
  simp [algofeed_lensAcceptOwner]
end LeanVerify
