import LeanVerify.Invariants
namespace LeanVerify
theorem kadem_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kadem_runMint st amt val = none := by
  simp [kadem_runMint, hLock]

theorem kadem_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kadem_runUnitCostWei) : kadem_runMint st amt val = none := by
  unfold kadem_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem kadem_run_zero_owner_rejected (st : ContractState) :
    kadem_runAcceptOwner st 0 = none := by
  simp [kadem_runAcceptOwner]
end LeanVerify
