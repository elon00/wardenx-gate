import LeanVerify.Invariants
namespace LeanVerify
theorem wardenx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wardenx_gateMint st amt val = none := by
  simp [wardenx_gateMint, hLock]

theorem wardenx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wardenx_gateUnitCostWei) : wardenx_gateMint st amt val = none := by
  unfold wardenx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem wardenx_gate_zero_owner_rejected (st : ContractState) :
    wardenx_gateAcceptOwner st 0 = none := by
  simp [wardenx_gateAcceptOwner]
end LeanVerify
