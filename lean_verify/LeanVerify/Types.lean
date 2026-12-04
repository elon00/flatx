-- Grounded in flatx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def flatxUnitCostWei : Nat := 1
def flatxMaxCap : Nat := 10000
def flatxDecimals : Nat := 9
inductive FlatxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
