-- Grounded in bifrost (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bifrostUnitCostWei : Nat := 100000
def bifrostMaxCap : Nat := 10000
def bifrostDecimals : Nat := 18
inductive BifrostErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
