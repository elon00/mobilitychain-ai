-- Grounded in mobilitychain-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def mobilitychain_aiQuotaCap : Nat := 10000
def mobilitychain_aiEpochUnit : Nat := 100000
inductive MobilitychainAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
