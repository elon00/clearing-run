-- Grounded in clearing-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def clearing_runUnitCostWei : Nat := 100000
def clearing_runMaxCap : Nat := 10000
def clearing_runDecimals : Nat := 18
inductive ClearingRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
