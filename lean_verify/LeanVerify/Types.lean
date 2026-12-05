-- Grounded in astral-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def astral_kitUnitCostWei : Nat := 100000
def astral_kitMaxCap : Nat := 10000
def astral_kitDecimals : Nat := 18
inductive AstralKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
