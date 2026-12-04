import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_hyperperpsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_hyperperpsMint qmoosa_hyperperpsInit 2 (2 * qmoosa_hyperperpsUnitCostWei)).isSome = true := by decide
example : qmoosa_hyperperpsMint { qmoosa_hyperperpsInit with locked := 2 } 1 qmoosa_hyperperpsUnitCostWei = none := by decide
example : qmoosa_hyperperpsAcceptOwner qmoosa_hyperperpsInit 0 = none := by decide
end LeanVerify
