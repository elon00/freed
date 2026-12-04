import LeanVerify.Transitions
namespace LeanVerify
def freedSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= freedMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
