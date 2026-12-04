import LeanVerify.Invariants
namespace LeanVerify
theorem republic_of_divine_light_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : republic_of_divine_lightMint st amt val = none := by
  simp [republic_of_divine_lightMint, hLock]

theorem republic_of_divine_light_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * republic_of_divine_lightUnitCostWei) : republic_of_divine_lightMint st amt val = none := by
  unfold republic_of_divine_lightMint
  simp [Nat.not_le_of_lt hUnder]

theorem republic_of_divine_light_zero_owner_rejected (st : ContractState) :
    republic_of_divine_lightAcceptOwner st 0 = none := by
  simp [republic_of_divine_lightAcceptOwner]
end LeanVerify
