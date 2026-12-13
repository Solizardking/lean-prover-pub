# Lean Prover Public

A standalone Lean 4 proof-checking starter for Solana builders. It contains three
kernel-checkable examples: modeled lamport conservation, fee reserves, and a bound
on rounded basis-point fees. It has no model, server, RPC calls, wallet integration,
or dependency on the private prover.

Run `lake build` with the version in `lean-toolchain`. Import `LeanProverPub`
from a consumer project. These are mathematical examples over natural numbers,
not claims about deployed programs, overflow behavior, or real transactions.

## Optional model

[SolanaOS Lean Prover 7B GGUF](https://huggingface.co/SolanaOS/lean-prover-7b-GGUF) is available separately for drafting Lean proofs. The examples here build without model weights or network access. Treat model output as a candidate: Lean, not the model, checks the proof.

MIT licensed.
