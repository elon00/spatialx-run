-- Grounded in spatialx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spatialx_runUnitCostWei : Nat := 100000
def spatialx_runMaxCap : Nat := 10000
def spatialx_runDecimals : Nat := 18
inductive SpatialxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
