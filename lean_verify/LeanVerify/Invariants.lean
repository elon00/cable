import LeanVerify.Transitions
namespace LeanVerify
def cableSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cableMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
