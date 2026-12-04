import LeanVerify.Invariants
namespace LeanVerify
theorem enigmax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : enigmaxMint st amt val = none := by
  simp [enigmaxMint, hLock]

theorem enigmax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * enigmaxUnitCostWei) : enigmaxMint st amt val = none := by
  unfold enigmaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem enigmax_zero_owner_rejected (st : ContractState) :
    enigmaxAcceptOwner st 0 = none := by
  simp [enigmaxAcceptOwner]
end LeanVerify
