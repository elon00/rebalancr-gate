import LeanVerify.Correctness
namespace LeanVerify
def rebalancr_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rebalancr_gateMint rebalancr_gateInit 2 (2 * rebalancr_gateUnitCostWei)).isSome = true := by decide
example : rebalancr_gateMint { rebalancr_gateInit with locked := 2 } 1 rebalancr_gateUnitCostWei = none := by decide
example : rebalancr_gateAcceptOwner rebalancr_gateInit 0 = none := by decide
end LeanVerify
