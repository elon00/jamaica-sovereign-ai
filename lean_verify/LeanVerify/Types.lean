-- Grounded in jamaica-sovereign-ai (scripts/rea_inspector.py, scripts/rsi_engine.py, src/conway_consensus.py, src/pqc_layer.py)
namespace LeanVerify
def jamaica_sovereign_aiQuotaCap : Nat := 10000
def jamaica_sovereign_aiEpochUnit : Nat := 100000
inductive JamaicaSovereignAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
