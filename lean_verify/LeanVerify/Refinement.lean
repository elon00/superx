import LeanVerify.Correctness
namespace LeanVerify
def superxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (superxMint superxInit 2 (2 * superxUnitCostWei)).isSome = true := by decide
example : superxMint { superxInit with locked := 2 } 1 superxUnitCostWei = none := by decide
example : superxAcceptOwner superxInit 0 = none := by decide
end LeanVerify
