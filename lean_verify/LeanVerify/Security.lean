import LeanVerify.Invariants
namespace LeanVerify
theorem rebalancr_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rebalancr_gateMint st amt val = none := by
  simp [rebalancr_gateMint, hLock]

theorem rebalancr_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rebalancr_gateUnitCostWei) : rebalancr_gateMint st amt val = none := by
  unfold rebalancr_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem rebalancr_gate_zero_owner_rejected (st : ContractState) :
    rebalancr_gateAcceptOwner st 0 = none := by
  simp [rebalancr_gateAcceptOwner]
end LeanVerify
