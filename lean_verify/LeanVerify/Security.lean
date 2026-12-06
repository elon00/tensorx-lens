import LeanVerify.Invariants
namespace LeanVerify
theorem tensorx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tensorx_lensMint st amt val = none := by
  simp [tensorx_lensMint, hLock]

theorem tensorx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tensorx_lensUnitCostWei) : tensorx_lensMint st amt val = none := by
  unfold tensorx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem tensorx_lens_zero_owner_rejected (st : ContractState) :
    tensorx_lensAcceptOwner st 0 = none := by
  simp [tensorx_lensAcceptOwner]
end LeanVerify
