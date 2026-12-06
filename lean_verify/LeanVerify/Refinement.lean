import LeanVerify.Correctness
namespace LeanVerify
def tum_reentrancy_guard_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tum_reentrancy_guard_aiMint tum_reentrancy_guard_aiInit 2 (2 * tum_reentrancy_guard_aiUnitCostWei)).isSome = true := by decide
example : tum_reentrancy_guard_aiMint { tum_reentrancy_guard_aiInit with locked := 2 } 1 tum_reentrancy_guard_aiUnitCostWei = none := by decide
example : tum_reentrancy_guard_aiAcceptOwner tum_reentrancy_guard_aiInit 0 = none := by decide
end LeanVerify
