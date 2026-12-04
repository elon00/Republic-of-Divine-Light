import LeanVerify.Security
namespace LeanVerify
theorem republic_of_divine_light_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : republic_of_divine_lightMint st amt val = some st') :
    st'.totalSupply <= republic_of_divine_lightMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold republic_of_divine_lightMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem republic_of_divine_light_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : republic_of_divine_lightMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold republic_of_divine_lightMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
