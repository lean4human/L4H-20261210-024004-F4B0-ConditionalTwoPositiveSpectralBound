# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Trace bound conjecture for conditionally 2-positive maps

## Original statement

    For every integer $d\ge 1$ and every complex-linear endomorphism $L$ of $M_d(\mathbb C)$, suppose $L$ is conditionally $2$-positive. Must the superoperator trace $\operatorname{tr}(L)$ be real and satisfy the following inequality?
    
    $$
    \operatorname{tr}(L)\le d\min_{\lambda\in\sigma(L)}\operatorname{Re}(\lambda)
    +(d^2-d)\max_{\lambda\in\sigma(L)}\operatorname{Re}(\lambda)
    $$

## Source or original work

    Frederik vom Ende, Dariusz Chruściński, Gen Kimura, and Paolo Muratore-Ginanneschi, “Universal Bound on the Eigenvalues of 2-Positive Trace-Preserving Maps”, arXiv:2506.02145v1 (2025). §3 (Outlook), p. 11 (PDF p. 11), Eq. (10) and the following definition of conditional 2-positivity.

## Definitions and assumptions

    Conditional $2$-positivity means that for every real $t\ge 0$, the amplification $\mathrm{id}_{M_2(\mathbb C)}\otimes e^{tL}$ takes positive semidefinite matrices in $M_2(\mathbb C)\otimes M_d(\mathbb C)$ to positive semidefinite matrices. The exponential is that of the linear endomorphism, defined using composition. Conditional $2$-positivity is the sole hypothesis on $L$. Here $\operatorname{tr}(L)$ is the trace of $L$ on the $d^2$-dimensional complex vector space, and $\sigma(L)$ is the set of its complex eigenvalues.

## Source attribution

Authors: Frederik vom Ende, Dariusz Chruściński, Gen Kimura, Paolo Muratore-Ginanneschi

Location: arXiv:2506.02145v1, §3 (Outlook), p. 11 (PDF p. 11), Eq. (10) and the following definition of conditional 2-positivity.

The four authors pose Eq. (10) for conditionally 2-positive maps. Theorems 1 and 2 of the same version prove the bounds under trace preservation for 2-positive maps and generators of 2-positive dynamics, respectively. TrureTuring proves the full Eq. (10) assertion, including reality of the superoperator trace, in D5.S3.Quantum.QuantumChannels.ConditionalTwoPositiveSpectralBound.result at revision 60e05b8f00446405fcf3d4251896a4c004852ef7.

Previous manuscript commit: `c55ce9b85178819c179c2cd941267017fb041e4d`

## 中文题面

任取整数 $d\ge 1$ 及 $M_d(\mathbb C)$ 上的复线性自映射 $L$。若 $L$ 是条件 $2$-正的，其超算子迹 $\operatorname{tr}(L)$ 是否必为实数并满足下式？

$$
\operatorname{tr}(L)\le d\min_{\lambda\in\sigma(L)}\operatorname{Re}(\lambda)
+(d^2-d)\max_{\lambda\in\sigma(L)}\operatorname{Re}(\lambda).
$$
