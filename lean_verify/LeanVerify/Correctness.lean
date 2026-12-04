import LeanVerify.Security
namespace LeanVerify
theorem freed_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : freedMint st amt val = some st') :
    st'.totalSupply <= freedMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold freedMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem freed_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : freedMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold freedMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
