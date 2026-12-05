-- Grounded in kadem-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kadem_runUnitCostWei : Nat := 100000
def kadem_runMaxCap : Nat := 10000
def kadem_runDecimals : Nat := 18
inductive KademRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
