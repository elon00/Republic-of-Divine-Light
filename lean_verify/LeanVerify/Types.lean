-- Grounded in Republic-of-Divine-Light (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/audit-crypto.mjs)
namespace LeanVerify
def republic_of_divine_lightUnitCostWei : Nat := 100000
def republic_of_divine_lightMaxCap : Nat := 10000
def republic_of_divine_lightDecimals : Nat := 18
inductive RepublicOfDivineLightErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
