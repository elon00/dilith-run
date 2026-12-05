import LeanVerify.Invariants
namespace LeanVerify
theorem dilith_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dilith_runMint st amt val = none := by
  simp [dilith_runMint, hLock]

theorem dilith_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dilith_runUnitCostWei) : dilith_runMint st amt val = none := by
  unfold dilith_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem dilith_run_zero_owner_rejected (st : ContractState) :
    dilith_runAcceptOwner st 0 = none := by
  simp [dilith_runAcceptOwner]
end LeanVerify
