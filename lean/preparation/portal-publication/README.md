# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Trace bound conjecture for conditionally 2-positive maps

## Original statement

    For every integer $d\ge 1$ and every complex-linear endomorphism $L$ of $M_d(\mathbb C)$, suppose $L$ is conditionally $2$-positive. Must the superoperator trace $\operatorname{tr}(L)$ be real and satisfy
    
    $$
    \operatorname{tr}(L)\le d\min_{\lambda\in\sigma(L)}\operatorname{Re}(\lambda)
    +(d^2-d)\max_{\lambda\in\sigma(L)}\operatorname{Re}(\lambda).
    $$

## Source or original work

    Frederik vom Ende, Dariusz Chruściński, Gen Kimura, and Paolo Muratore-Ginanneschi, “Universal Bound on the Eigenvalues of 2-Positive Trace-Preserving Maps”, arXiv:2506.02145v1 (2025). §3 (Outlook), p. 11 (PDF p. 11), Eq. (10) and the following definition of conditional 2-positivity.

## Definitions and assumptions

    Conditional $2$-positivity means that for every real $t\ge 0$, the amplification $\mathrm{id}_{M_2(\mathbb C)}\otimes e^{tL}$ takes positive semidefinite matrices in $M_2(\mathbb C)\otimes M_d(\mathbb C)$ to positive semidefinite matrices. The exponential is that of the linear endomorphism, defined using composition. Conditional $2$-positivity is the sole hypothesis on $L$. Here $\operatorname{tr}(L)$ is the trace of $L$ on the $d^2$-dimensional complex vector space, and $\sigma(L)$ is the set of its complex eigenvalues.
