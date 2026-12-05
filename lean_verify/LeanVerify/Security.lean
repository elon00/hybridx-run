import LeanVerify.Invariants
namespace LeanVerify
theorem hybridx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hybridx_runMint st amt val = none := by
  simp [hybridx_runMint, hLock]

theorem hybridx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hybridx_runUnitCostWei) : hybridx_runMint st amt val = none := by
  unfold hybridx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem hybridx_run_zero_owner_rejected (st : ContractState) :
    hybridx_runAcceptOwner st 0 = none := by
  simp [hybridx_runAcceptOwner]
end LeanVerify
