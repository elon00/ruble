import LeanVerify.Invariants
namespace LeanVerify
theorem ruble_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rubleMint st amt val = none := by
  simp [rubleMint, hLock]

theorem ruble_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rubleUnitCostWei) : rubleMint st amt val = none := by
  unfold rubleMint
  simp [Nat.not_le_of_lt hUnder]

theorem ruble_zero_owner_rejected (st : ContractState) :
    rubleAcceptOwner st 0 = none := by
  simp [rubleAcceptOwner]
end LeanVerify
