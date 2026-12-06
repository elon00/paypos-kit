-- Grounded in paypos-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def paypos_kitUnitCostWei : Nat := 100000
def paypos_kitMaxCap : Nat := 10000
def paypos_kitDecimals : Nat := 18
inductive PayposKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
