-- Grounded in enigmax (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def enigmaxUnitCostWei : Nat := 1
def enigmaxMaxCap : Nat := 10000
def enigmaxDecimals : Nat := 9
inductive EnigmaxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
