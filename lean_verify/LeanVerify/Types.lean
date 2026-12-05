-- Grounded in algofeed-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def algofeed_lensUnitCostWei : Nat := 100000
def algofeed_lensMaxCap : Nat := 10000
def algofeed_lensDecimals : Nat := 18
inductive AlgofeedLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
