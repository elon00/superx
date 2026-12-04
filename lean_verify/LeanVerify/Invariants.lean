import LeanVerify.Transitions
namespace LeanVerify
def superxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= superxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
