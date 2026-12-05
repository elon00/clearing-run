import LeanVerify.Invariants
namespace LeanVerify
theorem clearing_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : clearing_runMint st amt val = none := by
  simp [clearing_runMint, hLock]

theorem clearing_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * clearing_runUnitCostWei) : clearing_runMint st amt val = none := by
  unfold clearing_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem clearing_run_zero_owner_rejected (st : ContractState) :
    clearing_runAcceptOwner st 0 = none := by
  simp [clearing_runAcceptOwner]
end LeanVerify
