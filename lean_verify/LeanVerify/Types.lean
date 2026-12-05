-- Grounded in omnigate-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def omnigate_lensUnitCostWei : Nat := 100000
def omnigate_lensMaxCap : Nat := 10000
def omnigate_lensDecimals : Nat := 18
inductive OmnigateLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
