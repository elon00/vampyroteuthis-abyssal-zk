-- Grounded in vampyroteuthis-abyssal-zk (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def vampyroteuthis_abyssal_zkUnitCostWei : Nat := 100000
def vampyroteuthis_abyssal_zkMaxCap : Nat := 10000
def vampyroteuthis_abyssal_zkDecimals : Nat := 18
inductive VampyroteuthisAbyssalZkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
