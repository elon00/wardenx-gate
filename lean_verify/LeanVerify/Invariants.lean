import LeanVerify.Transitions
namespace LeanVerify
def wardenx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wardenx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
