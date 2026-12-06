import LeanVerify.Transitions
namespace LeanVerify
def rebalancr_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rebalancr_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
