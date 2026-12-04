import LeanVerify.Invariants
namespace LeanVerify
theorem curie_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : curieMint st amt val = none := by
  simp [curieMint, hLock]

theorem curie_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * curieUnitCostWei) : curieMint st amt val = none := by
  unfold curieMint
  simp [Nat.not_le_of_lt hUnder]

theorem curie_zero_owner_rejected (st : ContractState) :
    curieAcceptOwner st 0 = none := by
  simp [curieAcceptOwner]
end LeanVerify
