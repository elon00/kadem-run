import LeanVerify.Transitions
namespace LeanVerify
def kadem_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kadem_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
