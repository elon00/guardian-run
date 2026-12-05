import LeanVerify.Invariants
namespace LeanVerify
theorem guardian_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : guardian_runMint st amt val = none := by
  simp [guardian_runMint, hLock]

theorem guardian_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * guardian_runUnitCostWei) : guardian_runMint st amt val = none := by
  unfold guardian_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem guardian_run_zero_owner_rejected (st : ContractState) :
    guardian_runAcceptOwner st 0 = none := by
  simp [guardian_runAcceptOwner]
end LeanVerify
