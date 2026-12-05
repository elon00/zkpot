import LeanVerify.Correctness
namespace LeanVerify
def zkpotInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkpotMint zkpotInit 2 (2 * zkpotUnitCostWei)).isSome = true := by decide
example : zkpotMint { zkpotInit with locked := 2 } 1 zkpotUnitCostWei = none := by decide
example : zkpotAcceptOwner zkpotInit 0 = none := by decide
end LeanVerify
