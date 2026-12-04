import LeanVerify.Invariants
namespace LeanVerify
theorem flatx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flatxMint st amt val = none := by
  simp [flatxMint, hLock]

theorem flatx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flatxUnitCostWei) : flatxMint st amt val = none := by
  unfold flatxMint
  simp [Nat.not_le_of_lt hUnder]

theorem flatx_zero_owner_rejected (st : ContractState) :
    flatxAcceptOwner st 0 = none := by
  simp [flatxAcceptOwner]
end LeanVerify
