import LeanVerify.Correctness
namespace LeanVerify
def republic_of_divine_lightInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (republic_of_divine_lightMint republic_of_divine_lightInit 2 (2 * republic_of_divine_lightUnitCostWei)).isSome = true := by decide
example : republic_of_divine_lightMint { republic_of_divine_lightInit with locked := 2 } 1 republic_of_divine_lightUnitCostWei = none := by decide
example : republic_of_divine_lightAcceptOwner republic_of_divine_lightInit 0 = none := by decide
end LeanVerify
