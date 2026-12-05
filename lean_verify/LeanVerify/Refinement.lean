import LeanVerify.Correctness
namespace LeanVerify
def astral_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (astral_kitMint astral_kitInit 2 (2 * astral_kitUnitCostWei)).isSome = true := by decide
example : astral_kitMint { astral_kitInit with locked := 2 } 1 astral_kitUnitCostWei = none := by decide
example : astral_kitAcceptOwner astral_kitInit 0 = none := by decide
end LeanVerify
