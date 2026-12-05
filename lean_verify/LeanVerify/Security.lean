import LeanVerify.Invariants
namespace LeanVerify
theorem zkpot_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkpotMint st amt val = none := by
  simp [zkpotMint, hLock]

theorem zkpot_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkpotUnitCostWei) : zkpotMint st amt val = none := by
  unfold zkpotMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkpot_zero_owner_rejected (st : ContractState) :
    zkpotAcceptOwner st 0 = none := by
  simp [zkpotAcceptOwner]
end LeanVerify
