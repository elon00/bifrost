import LeanVerify.Correctness
namespace LeanVerify
def bifrostInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bifrostMint bifrostInit 2 (2 * bifrostUnitCostWei)).isSome = true := by decide
example : bifrostMint { bifrostInit with locked := 2 } 1 bifrostUnitCostWei = none := by decide
example : bifrostAcceptOwner bifrostInit 0 = none := by decide
end LeanVerify
