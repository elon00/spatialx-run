import LeanVerify.Correctness
namespace LeanVerify
def spatialx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spatialx_runMint spatialx_runInit 2 (2 * spatialx_runUnitCostWei)).isSome = true := by decide
example : spatialx_runMint { spatialx_runInit with locked := 2 } 1 spatialx_runUnitCostWei = none := by decide
example : spatialx_runAcceptOwner spatialx_runInit 0 = none := by decide
end LeanVerify
