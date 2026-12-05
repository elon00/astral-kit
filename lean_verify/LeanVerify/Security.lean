import LeanVerify.Invariants
namespace LeanVerify
theorem astral_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : astral_kitMint st amt val = none := by
  simp [astral_kitMint, hLock]

theorem astral_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * astral_kitUnitCostWei) : astral_kitMint st amt val = none := by
  unfold astral_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem astral_kit_zero_owner_rejected (st : ContractState) :
    astral_kitAcceptOwner st 0 = none := by
  simp [astral_kitAcceptOwner]
end LeanVerify
