import LeanVerify.Security
namespace LeanVerify
theorem rlvault_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : rlvaultMint st amt val = some st') :
    st'.totalSupply <= rlvaultMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold rlvaultMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem rlvault_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : rlvaultMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold rlvaultMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
