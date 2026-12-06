import LeanVerify.Security
namespace LeanVerify
theorem vampyroteuthis_abyssal_zk_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : vampyroteuthis_abyssal_zkMint st amt val = some st') :
    st'.totalSupply <= vampyroteuthis_abyssal_zkMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold vampyroteuthis_abyssal_zkMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem vampyroteuthis_abyssal_zk_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : vampyroteuthis_abyssal_zkMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold vampyroteuthis_abyssal_zkMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
