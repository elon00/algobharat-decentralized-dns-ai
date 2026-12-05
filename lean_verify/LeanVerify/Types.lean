-- Grounded in algobharat-decentralized-dns-ai (contracts/ABDNSProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def algobharat_decentralized_dns_aiUnitCostWei : Nat := 100000
def algobharat_decentralized_dns_aiMaxCap : Nat := 10000
def algobharat_decentralized_dns_aiDecimals : Nat := 9
inductive AlgobharatDecentralizedDnsAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
