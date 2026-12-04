-- Grounded in clinx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def clinxUnitCostWei : Nat := 1
def clinxMaxCap : Nat := 10000
def clinxDecimals : Nat := 9
inductive ClinxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
