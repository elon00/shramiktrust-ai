import LeanVerify.Transitions
namespace LeanVerify
def shramiktrust_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= shramiktrust_aiQuotaCap
end LeanVerify
