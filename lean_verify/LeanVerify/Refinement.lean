import LeanVerify.Correctness
namespace LeanVerify
def enigmaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (enigmaxMint enigmaxInit 2 (2 * enigmaxUnitCostWei)).isSome = true := by decide
example : enigmaxMint { enigmaxInit with locked := 2 } 1 enigmaxUnitCostWei = none := by decide
example : enigmaxAcceptOwner enigmaxInit 0 = none := by decide
end LeanVerify
