import LeanVerify.Transitions
namespace LeanVerify
def nitroSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nitroMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
