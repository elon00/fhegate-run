import LeanVerify.Invariants
namespace LeanVerify
theorem fhegate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fhegate_runMint st amt val = none := by
  simp [fhegate_runMint, hLock]

theorem fhegate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fhegate_runUnitCostWei) : fhegate_runMint st amt val = none := by
  unfold fhegate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem fhegate_run_zero_owner_rejected (st : ContractState) :
    fhegate_runAcceptOwner st 0 = none := by
  simp [fhegate_runAcceptOwner]
end LeanVerify
