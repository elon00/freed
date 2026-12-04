import LeanVerify.Invariants
namespace LeanVerify
theorem freed_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : freedMint st amt val = none := by
  simp [freedMint, hLock]

theorem freed_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * freedUnitCostWei) : freedMint st amt val = none := by
  unfold freedMint
  simp [Nat.not_le_of_lt hUnder]

theorem freed_zero_owner_rejected (st : ContractState) :
    freedAcceptOwner st 0 = none := by
  simp [freedAcceptOwner]
end LeanVerify
