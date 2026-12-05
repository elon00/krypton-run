-- Grounded in krypton-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def krypton_runUnitCostWei : Nat := 100000
def krypton_runMaxCap : Nat := 10000
def krypton_runDecimals : Nat := 18
inductive KryptonRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
