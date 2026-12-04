import LeanVerify.Invariants
namespace LeanVerify
theorem clinx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : clinxMint st amt val = none := by
  simp [clinxMint, hLock]

theorem clinx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * clinxUnitCostWei) : clinxMint st amt val = none := by
  unfold clinxMint
  simp [Nat.not_le_of_lt hUnder]

theorem clinx_zero_owner_rejected (st : ContractState) :
    clinxAcceptOwner st 0 = none := by
  simp [clinxAcceptOwner]
end LeanVerify
