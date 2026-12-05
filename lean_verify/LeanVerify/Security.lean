import LeanVerify.Invariants
namespace LeanVerify
theorem thaler_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : thalerMint st amt val = none := by
  simp [thalerMint, hLock]

theorem thaler_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * thalerUnitCostWei) : thalerMint st amt val = none := by
  unfold thalerMint
  simp [Nat.not_le_of_lt hUnder]

theorem thaler_zero_owner_rejected (st : ContractState) :
    thalerAcceptOwner st 0 = none := by
  simp [thalerAcceptOwner]
end LeanVerify
