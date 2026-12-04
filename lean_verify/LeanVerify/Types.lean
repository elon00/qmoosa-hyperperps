-- Grounded in qmoosa-hyperperps (contracts/SomniaPerpVault.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def qmoosa_hyperperpsUnitCostWei : Nat := 100000
def qmoosa_hyperperpsMaxCap : Nat := 10000
def qmoosa_hyperperpsDecimals : Nat := 9
inductive QmoosaHyperperpsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
