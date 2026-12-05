import LeanVerify.Correctness
namespace LeanVerify
def algobharat_decentralized_dns_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (algobharat_decentralized_dns_aiMint algobharat_decentralized_dns_aiInit 2 (2 * algobharat_decentralized_dns_aiUnitCostWei)).isSome = true := by decide
example : algobharat_decentralized_dns_aiMint { algobharat_decentralized_dns_aiInit with locked := 2 } 1 algobharat_decentralized_dns_aiUnitCostWei = none := by decide
example : algobharat_decentralized_dns_aiAcceptOwner algobharat_decentralized_dns_aiInit 0 = none := by decide
end LeanVerify
