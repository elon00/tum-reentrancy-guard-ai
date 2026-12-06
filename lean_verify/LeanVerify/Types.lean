-- Grounded in tum-reentrancy-guard-ai (contracts/TUMGUARDProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def tum_reentrancy_guard_aiUnitCostWei : Nat := 100000
def tum_reentrancy_guard_aiMaxCap : Nat := 10000
def tum_reentrancy_guard_aiDecimals : Nat := 9
inductive TumReentrancyGuardAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
