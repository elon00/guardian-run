-- Grounded in guardian-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def guardian_runUnitCostWei : Nat := 100000
def guardian_runMaxCap : Nat := 10000
def guardian_runDecimals : Nat := 18
inductive GuardianRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
