-- Grounded in curie (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def curieUnitCostWei : Nat := 1
def curieMaxCap : Nat := 10000
def curieDecimals : Nat := 9
inductive CurieErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
