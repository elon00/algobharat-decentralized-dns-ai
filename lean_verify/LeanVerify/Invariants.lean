import LeanVerify.Transitions
namespace LeanVerify
def algobharat_decentralized_dns_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= algobharat_decentralized_dns_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
