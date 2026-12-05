import LeanVerify.Security
namespace LeanVerify
theorem krypton_run_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : krypton_runMint st amt val = some st') :
    st'.totalSupply <= krypton_runMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold krypton_runMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem krypton_run_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : krypton_runMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold krypton_runMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
