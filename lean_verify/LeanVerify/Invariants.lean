import LeanVerify.Transitions
namespace LeanVerify
def mobilitychain_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= mobilitychain_aiQuotaCap
end LeanVerify
