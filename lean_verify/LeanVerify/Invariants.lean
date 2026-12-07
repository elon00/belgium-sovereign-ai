import LeanVerify.Transitions
namespace LeanVerify
def belgium_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= belgium_sovereign_aiQuotaCap
end LeanVerify
