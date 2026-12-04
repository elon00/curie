import LeanVerify.Transitions
namespace LeanVerify
def curieSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= curieMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
