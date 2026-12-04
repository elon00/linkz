-- Grounded in linkz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def linkzUnitCostWei : Nat := 1
def linkzMaxCap : Nat := 10000
def linkzDecimals : Nat := 9
inductive LinkzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
