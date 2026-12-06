import LeanVerify.Security
namespace LeanVerify
theorem tensorx_lens_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : tensorx_lensMint st amt val = some st') :
    st'.totalSupply <= tensorx_lensMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold tensorx_lensMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem tensorx_lens_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : tensorx_lensMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold tensorx_lensMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
