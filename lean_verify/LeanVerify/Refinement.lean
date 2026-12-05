import LeanVerify.Correctness
namespace LeanVerify
def hybridx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hybridx_runMint hybridx_runInit 2 (2 * hybridx_runUnitCostWei)).isSome = true := by decide
example : hybridx_runMint { hybridx_runInit with locked := 2 } 1 hybridx_runUnitCostWei = none := by decide
example : hybridx_runAcceptOwner hybridx_runInit 0 = none := by decide
end LeanVerify
