-- Grounded in wardenx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wardenx_gateUnitCostWei : Nat := 100000
def wardenx_gateMaxCap : Nat := 10000
def wardenx_gateDecimals : Nat := 18
inductive WardenxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
