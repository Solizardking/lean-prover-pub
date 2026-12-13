/-! Small Solana accounting proof examples over mathematical naturals.
These statements do not model instruction authorization or fixed-width overflow. -/
namespace LeanProverPub

/-- A modeled lamport transfer preserves the sum of both balances. -/
theorem transfer_conserves_lamports (source destination amount : Nat)
    (funded : amount ≤ source) :
    (source - amount) + (destination + amount) = source + destination := by
  omega

/-- The send leaves the stated fee reserve if both costs were budgeted. -/
theorem transfer_preserves_fee_reserve (source amount fee : Nat)
    (funded : amount + fee ≤ source) : fee ≤ source - amount := by
  omega

/-- Integer fee rounding never charges more than the amount when bps is bounded. -/
theorem fee_le_amount (amount bps : Nat) (bound : bps ≤ 10000) :
    amount * bps / 10000 ≤ amount := by
  have capped : amount * bps ≤ amount * 10000 := Nat.mul_le_mul_left amount bound
  have divLe : amount * bps / 10000 ≤ amount * 10000 / 10000 := Nat.div_le_div_right capped
  simpa using divLe

end LeanProverPub
