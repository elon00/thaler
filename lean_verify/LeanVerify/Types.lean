-- Grounded in thaler (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def thalerUnitCostWei : Nat := 1
def thalerMaxCap : Nat := 10000
def thalerDecimals : Nat := 9
inductive ThalerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
