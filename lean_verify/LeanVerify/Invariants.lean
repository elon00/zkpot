import LeanVerify.Transitions
namespace LeanVerify
def zkpotSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkpotMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
