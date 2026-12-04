-- Grounded in superx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def superxUnitCostWei : Nat := 1
def superxMaxCap : Nat := 10000
def superxDecimals : Nat := 9
inductive SuperxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
