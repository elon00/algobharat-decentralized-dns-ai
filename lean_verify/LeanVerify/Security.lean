import LeanVerify.Invariants
namespace LeanVerify
theorem algobharat_decentralized_dns_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : algobharat_decentralized_dns_aiMint st amt val = none := by
  simp [algobharat_decentralized_dns_aiMint, hLock]

theorem algobharat_decentralized_dns_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * algobharat_decentralized_dns_aiUnitCostWei) : algobharat_decentralized_dns_aiMint st amt val = none := by
  unfold algobharat_decentralized_dns_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem algobharat_decentralized_dns_ai_zero_owner_rejected (st : ContractState) :
    algobharat_decentralized_dns_aiAcceptOwner st 0 = none := by
  simp [algobharat_decentralized_dns_aiAcceptOwner]
end LeanVerify
