import LeanVerify.Invariants
namespace LeanVerify
theorem linkz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : linkzMint st amt val = none := by
  simp [linkzMint, hLock]

theorem linkz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * linkzUnitCostWei) : linkzMint st amt val = none := by
  unfold linkzMint
  simp [Nat.not_le_of_lt hUnder]

theorem linkz_zero_owner_rejected (st : ContractState) :
    linkzAcceptOwner st 0 = none := by
  simp [linkzAcceptOwner]
end LeanVerify
