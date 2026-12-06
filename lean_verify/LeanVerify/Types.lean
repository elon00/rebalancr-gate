-- Grounded in rebalancr-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rebalancr_gateUnitCostWei : Nat := 100000
def rebalancr_gateMaxCap : Nat := 10000
def rebalancr_gateDecimals : Nat := 18
inductive RebalancrGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
