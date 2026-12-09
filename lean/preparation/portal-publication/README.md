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
