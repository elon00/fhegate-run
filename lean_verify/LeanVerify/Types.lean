-- Grounded in fhegate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fhegate_runUnitCostWei : Nat := 100000
def fhegate_runMaxCap : Nat := 10000
def fhegate_runDecimals : Nat := 18
inductive FhegateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
