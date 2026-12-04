import LeanVerify.Correctness
namespace LeanVerify
def rubleInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rubleMint rubleInit 2 (2 * rubleUnitCostWei)).isSome = true := by decide
example : rubleMint { rubleInit with locked := 2 } 1 rubleUnitCostWei = none := by decide
example : rubleAcceptOwner rubleInit 0 = none := by decide
end LeanVerify
