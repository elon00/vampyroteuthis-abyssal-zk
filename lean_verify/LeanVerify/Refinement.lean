import LeanVerify.Correctness
namespace LeanVerify
def vampyroteuthis_abyssal_zkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vampyroteuthis_abyssal_zkMint vampyroteuthis_abyssal_zkInit 2 (2 * vampyroteuthis_abyssal_zkUnitCostWei)).isSome = true := by decide
example : vampyroteuthis_abyssal_zkMint { vampyroteuthis_abyssal_zkInit with locked := 2 } 1 vampyroteuthis_abyssal_zkUnitCostWei = none := by decide
example : vampyroteuthis_abyssal_zkAcceptOwner vampyroteuthis_abyssal_zkInit 0 = none := by decide
end LeanVerify
