# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Baek–Won–Kim question on binary attainment of the Brun–Devetak–Hsieh entanglement-assisted quantum Singleton bound

## Original statement

    Does there exist an integer $n\ge 6$ for which a binary linear entanglement-assisted stabilizer code $[\![n,2,n-3;n-6]\!]_2$ exists? Equivalently, can such a code with $k=\sigma=2$ attain equality in the Brun–Devetak–Hsieh entanglement-assisted quantum Singleton bound?

## Source or original work

    Baek, Won and Kim ask about binary attainment in §5, p. 10 of arXiv:2611.32126v1. Section 2, pp. 2–3, defines the code and its exact distance. Proposition 17 in Appendix B.4, p. 18, establishes the inequality for two logical qubits and Singleton defect two over the binary and ternary fields.

## Definitions and assumptions

    The parameters $n,k,d,c$ count the sender's qubits, logical qubits, exact distance, and shared entangled pairs, respectively. Here $\sigma=n-k-d+1$, and equality means $2(d-1)=n-k+c$. In the symplectic model let $U=C^{\perp_s}$ be the dual of the sender's binary stabilizer subspace $C$, and let $H=U\cap U^{\perp_s}$. The specified parameters require $\dim_{\mathbb F_2}U=8$, $\dim_{\mathbb F_2}H=4$, and exact minimum symplectic weight $n-3$ on $U\setminus H$. Symplectic weight counts the nonzero coordinate pairs. Degenerate codes are allowed, so words in $H$ have no weight restriction.
