import LeanVerify.Invariants
namespace LeanVerify
theorem spatialx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spatialx_runMint st amt val = none := by
  simp [spatialx_runMint, hLock]

theorem spatialx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spatialx_runUnitCostWei) : spatialx_runMint st amt val = none := by
  unfold spatialx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem spatialx_run_zero_owner_rejected (st : ContractState) :
    spatialx_runAcceptOwner st 0 = none := by
  simp [spatialx_runAcceptOwner]
end LeanVerify
