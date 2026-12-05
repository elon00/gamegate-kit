import LeanVerify.Correctness
namespace LeanVerify
def gamegate_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gamegate_kitMint gamegate_kitInit 2 (2 * gamegate_kitUnitCostWei)).isSome = true := by decide
example : gamegate_kitMint { gamegate_kitInit with locked := 2 } 1 gamegate_kitUnitCostWei = none := by decide
example : gamegate_kitAcceptOwner gamegate_kitInit 0 = none := by decide
end LeanVerify
