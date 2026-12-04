-- Grounded in rlvault (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rlvaultUnitCostWei : Nat := 100000
def rlvaultMaxCap : Nat := 10000
def rlvaultDecimals : Nat := 18
inductive RlvaultErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
