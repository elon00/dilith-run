-- Grounded in dilith-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dilith_runUnitCostWei : Nat := 100000
def dilith_runMaxCap : Nat := 10000
def dilith_runDecimals : Nat := 18
inductive DilithRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
