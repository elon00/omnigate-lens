import LeanVerify.Invariants
namespace LeanVerify
theorem omnigate_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : omnigate_lensMint st amt val = none := by
  simp [omnigate_lensMint, hLock]

theorem omnigate_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * omnigate_lensUnitCostWei) : omnigate_lensMint st amt val = none := by
  unfold omnigate_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem omnigate_lens_zero_owner_rejected (st : ContractState) :
    omnigate_lensAcceptOwner st 0 = none := by
  simp [omnigate_lensAcceptOwner]
end LeanVerify
