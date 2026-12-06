import LeanVerify.Invariants
namespace LeanVerify
theorem rbacperm_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rbacperm_runMint st amt val = none := by
  simp [rbacperm_runMint, hLock]

theorem rbacperm_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rbacperm_runUnitCostWei) : rbacperm_runMint st amt val = none := by
  unfold rbacperm_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem rbacperm_run_zero_owner_rejected (st : ContractState) :
    rbacperm_runAcceptOwner st 0 = none := by
  simp [rbacperm_runAcceptOwner]
end LeanVerify
