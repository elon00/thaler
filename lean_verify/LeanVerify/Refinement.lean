import LeanVerify.Correctness
namespace LeanVerify
def thalerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (thalerMint thalerInit 2 (2 * thalerUnitCostWei)).isSome = true := by decide
example : thalerMint { thalerInit with locked := 2 } 1 thalerUnitCostWei = none := by decide
example : thalerAcceptOwner thalerInit 0 = none := by decide
end LeanVerify
