import LeanVerify.Invariants
namespace LeanVerify
theorem tum_reentrancy_guard_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_reentrancy_guard_aiMint st amt val = none := by
  simp [tum_reentrancy_guard_aiMint, hLock]

theorem tum_reentrancy_guard_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_reentrancy_guard_aiUnitCostWei) : tum_reentrancy_guard_aiMint st amt val = none := by
  unfold tum_reentrancy_guard_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_reentrancy_guard_ai_zero_owner_rejected (st : ContractState) :
    tum_reentrancy_guard_aiAcceptOwner st 0 = none := by
  simp [tum_reentrancy_guard_aiAcceptOwner]
end LeanVerify
