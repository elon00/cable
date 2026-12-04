import LeanVerify.Invariants
namespace LeanVerify
theorem cable_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cableMint st amt val = none := by
  simp [cableMint, hLock]

theorem cable_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cableUnitCostWei) : cableMint st amt val = none := by
  unfold cableMint
  simp [Nat.not_le_of_lt hUnder]

theorem cable_zero_owner_rejected (st : ContractState) :
    cableAcceptOwner st 0 = none := by
  simp [cableAcceptOwner]
end LeanVerify
