-- Grounded in hybridx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hybridx_runUnitCostWei : Nat := 100000
def hybridx_runMaxCap : Nat := 10000
def hybridx_runDecimals : Nat := 18
inductive HybridxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
