-- Grounded in zkpot (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkpotUnitCostWei : Nat := 100000
def zkpotMaxCap : Nat := 10000
def zkpotDecimals : Nat := 18
inductive ZkpotErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
