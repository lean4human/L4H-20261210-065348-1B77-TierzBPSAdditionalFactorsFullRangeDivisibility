# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Divisibility of the BPS polynomial in Tierz’s Conjecture 1

## Original statement

    For every matrix size $N\ge 1$ and every odd integer $p$ with $5\le p\le 2N-1$, does the full BPS generating polynomial satisfy
    $$
    (1+x)^N \mid Z_{\mathrm{BPS}}^{(p,N)}(x)
    \qquad\text{in }\mathbb Z[x]?
    $$

## Source or original work

    Miguel Tierz, BPS spectra of $\operatorname{Tr}[\Psi^p]$ matrix models for odd $p$, arXiv:2604.27164v2 (25 August 2026). Section 5, p. 24, Conjecture 1 (Additional factors), Eq. (58). See also the opening paragraph of Section 6.3 on p. 29.

## Definitions and assumptions

    Let $W=\operatorname{Mat}_N(\mathbb C)$ with matrix units $E_{ij}$, and let $V_R=\Lambda^R W$ be the sector of fermion number $R$ in the full exterior algebra $\Lambda^\bullet W$. Take $V_R=0$ outside $0\le R\le N^2$. Let $\Psi_{ij}=\iota(E_{ij})$, where $\iota$ is the degree-one inclusion. The supercharge $Q_p=\operatorname{Tr}(\Psi^p)$ uses the exterior product in its matrix power and acts by left exterior multiplication. Write $Q_R\colon V_R\to V_{R+p}$ for this action in degree $R$.
    
    Since $p$ is odd, $Q_p^2=0$. The degree-$R$ BPS multiplicity is $h_R=\dim_{\mathbb C}(\ker Q_R/\operatorname{im} Q_{R-p})$, and
    $$
    Z_{\mathrm{BPS}}^{(p,N)}(x)=\sum_{R=0}^{N^2}h_R x^R.
    $$
    The Lean target defines the BPS polynomial using the sector ranks and Theorem 3, Eq. (63).
    $$
    R_{p,N}(x)=\sum_{R=0}^{N^2}\operatorname{rank}_{\mathbb C}(Q_R)x^R,\qquad
    Z_{\mathrm{BPS}}^{(p,N)}(x)=(1+x)^{N^2}-(1+x^p)R_{p,N}(x).
    $$

## Source attribution

Authors: Miguel Tierz

Location: arXiv:2604.27164v2. Section 5, p. 24, Conjecture 1, Eq. (58), and Section 6.3, p. 29, opening paragraph.

Miguel Tierz proves divisibility by $(1+x)^2$ for all $N\ge 2$ and odd $p\ge 3$, and by $(1+x)^3$ when $N$ is odd, in Corollary 3. Theorem 3 gives the rank-polynomial identity and an equivalent criterion for Eq. (58).

Previous manuscript commit: `8b0f94d4fee0d9eadad4537ca4fc683c3b52e813`

## 中文题面

对每个矩阵阶数 $N\ge 1$ 和每个满足 $5\le p\le 2N-1$ 的奇数 $p$，完整 BPS 生成多项式在 $\mathbb Z[x]$ 中是否满足
$$
(1+x)^N \mid Z_{\mathrm{BPS}}^{(p,N)}(x)?
$$
