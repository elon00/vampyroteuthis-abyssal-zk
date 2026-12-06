import LeanVerify.State
namespace LeanVerify
def vampyroteuthis_abyssal_zkMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * vampyroteuthis_abyssal_zkUnitCostWei then none
  else if st.totalSupply + amount > vampyroteuthis_abyssal_zkMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def vampyroteuthis_abyssal_zkAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
