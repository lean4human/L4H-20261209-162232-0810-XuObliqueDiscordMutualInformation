# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Xu’s oblique-discord conjecture on mutual information

## Original statement

    Does every normalized oblique operation on subsystem $A$ weakly decrease the mutual information of a finite-dimensional bipartite quantum state $\rho^{AB}$? Xu’s conjecture is
    $$
    I(\rho^{AB})\ge I(\Phi_A(\rho^{AB}))
    $$
    
    The quantifiers range over all finite local dimensions, all normalized bases and their duals on $A$, and all density states on $A\otimes B$.
    
    Here $I(\sigma)=S(\operatorname{tr}_B\sigma)+S(\operatorname{tr}_A\sigma)-S(\sigma)$ and $S(\sigma)=-\operatorname{tr}(\sigma\log_2\sigma)$, with zero eigenvalues contributing zero. For $K_i=|v_i\rangle\langle w_i|\otimes I_B$, the operation of Eq. (13) is
    $$
    \Phi_A(\rho^{AB})=
    \frac{\sum_i K_i\rho^{AB}K_i^\dagger}
         {\operatorname{tr}_B\!\left[\sum_i(\langle w_i|\otimes I_B)\rho^{AB}(|w_i\rangle\otimes I_B)\right]}
    $$

## Source or original work

    Jianwei Xu, Oblique discord, arXiv:1506.00404v1 (1 June 2015). §III, p. 3, Conjecture (22) immediately after Definition 4 and Eq. (21). The operation and its normalization are defined by Eq. (13) on p. 2. The first paragraph of §II and the text following Eq. (3), pp. 1–2, give the dimensions and entropy convention. §V, p. 3, repeats the conjecture as its second question.

## Definitions and assumptions

    The two local Hilbert spaces are finite-dimensional and complex. The input is positive semidefinite with trace one. The $v_i$ form a basis of unit vectors on $A$, and the $w_i$ are its dual basis, so $\langle v_i,w_j\rangle=\delta_{ij}$. The basis may be nonorthogonal. The denominator is the scalar trace over $B$ in Eq. (13). Lean quantifies over inputs with positive denominator and uses natural logarithms, which scale both sides of Eq. (22) by the same positive factor $\log 2$.

## Source attribution

Authors: Jianwei Xu

Location: §III, p. 3, Conjecture (22) immediately after Definition 4 and Eq. (21). The operation and its normalization are defined by Eq. (13) on p. 2. The first paragraph of §II and the text following Eq. (3), pp. 1–2, give the dimensions and entropy convention. §V, p. 3, repeats the conjecture as its second question.

Jianwei Xu posed Conjecture (22) in arXiv:1506.00404v1. TrureTuring’s fixed Lean declaration D5.S3.Quantum.Information.ObliqueDiscordMutualInformationRefutation.result at 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5 refutes the universal inequality with a two-qubit counterexample.

Previous manuscript commit: `c02460adf6ebd7dd337335a19bfb51958a0c978f`

## 中文题面

对任意有限维双体量子态 $\rho^{AB}$，在子系统 $A$ 上施加归一化斜基操作后，互信息是否总是不增？徐建伟的猜想是
$$
I(\rho^{AB})\ge I(\Phi_A(\rho^{AB}))
$$

量词遍及所有有限的局部维数、$A$ 上的所有归一化基及其对偶基、以及 $A\otimes B$ 上的所有密度态。

这里 $I(\sigma)=S(\operatorname{tr}_B\sigma)+S(\operatorname{tr}_A\sigma)-S(\sigma)$，且 $S(\sigma)=-\operatorname{tr}(\sigma\log_2\sigma)$，零特征值对熵的贡献为零。记 $K_i=|v_i\rangle\langle w_i|\otimes I_B$，原文式 (13) 的操作为
$$
\Phi_A(\rho^{AB})=
\frac{\sum_i K_i\rho^{AB}K_i^\dagger}
     {\operatorname{tr}_B\!\left[\sum_i(\langle w_i|\otimes I_B)\rho^{AB}(|w_i\rangle\otimes I_B)\right]}
$$
