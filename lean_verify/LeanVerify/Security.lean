import LeanVerify.Invariants
namespace LeanVerify
theorem vampyroteuthis_abyssal_zk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vampyroteuthis_abyssal_zkMint st amt val = none := by
  simp [vampyroteuthis_abyssal_zkMint, hLock]

theorem vampyroteuthis_abyssal_zk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vampyroteuthis_abyssal_zkUnitCostWei) : vampyroteuthis_abyssal_zkMint st amt val = none := by
  unfold vampyroteuthis_abyssal_zkMint
  simp [Nat.not_le_of_lt hUnder]

theorem vampyroteuthis_abyssal_zk_zero_owner_rejected (st : ContractState) :
    vampyroteuthis_abyssal_zkAcceptOwner st 0 = none := by
  simp [vampyroteuthis_abyssal_zkAcceptOwner]
end LeanVerify
