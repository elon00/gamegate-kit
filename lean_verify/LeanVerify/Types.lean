-- Grounded in gamegate-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gamegate_kitUnitCostWei : Nat := 100000
def gamegate_kitMaxCap : Nat := 10000
def gamegate_kitDecimals : Nat := 18
inductive GamegateKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
