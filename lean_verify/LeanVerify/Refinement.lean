import LeanVerify.Correctness
namespace LeanVerify
def paypos_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (paypos_kitMint paypos_kitInit 2 (2 * paypos_kitUnitCostWei)).isSome = true := by decide
example : paypos_kitMint { paypos_kitInit with locked := 2 } 1 paypos_kitUnitCostWei = none := by decide
example : paypos_kitAcceptOwner paypos_kitInit 0 = none := by decide
end LeanVerify
