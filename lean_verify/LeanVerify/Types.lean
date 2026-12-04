-- Grounded in ruble (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rubleUnitCostWei : Nat := 1
def rubleMaxCap : Nat := 10000
def rubleDecimals : Nat := 9
inductive RubleErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
