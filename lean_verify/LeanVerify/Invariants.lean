import LeanVerify.Transitions
namespace LeanVerify
def iraq_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= iraq_sovereign_aiQuotaCap
end LeanVerify
