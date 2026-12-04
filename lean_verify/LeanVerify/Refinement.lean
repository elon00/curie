import LeanVerify.Correctness
namespace LeanVerify
def curieInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (curieMint curieInit 2 (2 * curieUnitCostWei)).isSome = true := by decide
example : curieMint { curieInit with locked := 2 } 1 curieUnitCostWei = none := by decide
example : curieAcceptOwner curieInit 0 = none := by decide
end LeanVerify
