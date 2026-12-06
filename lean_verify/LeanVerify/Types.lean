-- Grounded in shramiktrust-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def shramiktrust_aiQuotaCap : Nat := 10000
def shramiktrust_aiEpochUnit : Nat := 100000
inductive ShramiktrustAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
