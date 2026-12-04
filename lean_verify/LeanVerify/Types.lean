-- Grounded in freed (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def freedUnitCostWei : Nat := 1
def freedMaxCap : Nat := 10000
def freedDecimals : Nat := 9
inductive FreedErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
