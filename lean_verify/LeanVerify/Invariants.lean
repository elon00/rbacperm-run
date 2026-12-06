import LeanVerify.Transitions
namespace LeanVerify
def rbacperm_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rbacperm_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
