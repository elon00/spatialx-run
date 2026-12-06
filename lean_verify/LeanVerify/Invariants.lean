import LeanVerify.Transitions
namespace LeanVerify
def spatialx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spatialx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
