import LeanVerify.Transitions
namespace LeanVerify
def jamaica_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= jamaica_sovereign_aiQuotaCap
end LeanVerify
