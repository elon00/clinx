import LeanVerify.Correctness
namespace LeanVerify
def clinxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (clinxMint clinxInit 2 (2 * clinxUnitCostWei)).isSome = true := by decide
example : clinxMint { clinxInit with locked := 2 } 1 clinxUnitCostWei = none := by decide
example : clinxAcceptOwner clinxInit 0 = none := by decide
end LeanVerify
