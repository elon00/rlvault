import LeanVerify.Correctness
namespace LeanVerify
def rlvaultInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rlvaultMint rlvaultInit 2 (2 * rlvaultUnitCostWei)).isSome = true := by decide
example : rlvaultMint { rlvaultInit with locked := 2 } 1 rlvaultUnitCostWei = none := by decide
example : rlvaultAcceptOwner rlvaultInit 0 = none := by decide
end LeanVerify
