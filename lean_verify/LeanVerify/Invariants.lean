import LeanVerify.Transitions
namespace LeanVerify
def vampyroteuthis_abyssal_zkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vampyroteuthis_abyssal_zkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
