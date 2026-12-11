# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lenard duality at every order for generalized Camassa–Holm peakons

## Original statement

    Consider the generalized Camassa–Holm peakon phase space with momenta and relative positions $q_{ij}=q_i-q_j$. Write $H_r=h^{(r)}/r$ for the normalized Hamiltonian of degree $r$ defined below. Do the two Poisson brackets satisfy the following Lenard identities for every $N\ge 1$, every phase-space point in every collision-free chamber, every $m\ge 1$, and all $1\le i,j,k\le N$?
    
    $$
    \{H_{m+1},p_k\}_{(1)}=\{H_m,p_k\}_{(2)},\qquad
    \{H_{m+1},q_{ij}\}_{(1)}=\{H_m,q_{ij}\}_{(2)}.
    $$
    
    Avan, Frappat and Ragoucy checked the first three orders and conjectured this relation at arbitrary order.

## Source or original work

    Jean Avan, Luc Frappat and Eric Ragoucy, Quadratic Poisson brackets for the Camassa–Holm peakons, Journal of Physics A: Mathematical and Theoretical 59 (2026), 245202. DOI 10.1088/1751-8121/ae7683. arXiv:2512.11066v3. Section 5.4, PDF page 16, the Lenard duality conjecture in equation (5.27), following the three checks in equation (5.26).

## Definitions and assumptions

    Take real positions $q_a$ with $q_a\ne q_b$ for $a\ne b$ and real momenta $p_a$. Use the nondegenerate deformation parameters $\nu\ne 0$ and $\gamma\ne\pm 2$ (the formulas are also read with complex parameter values). The relative positions obey $q_{ab}=q_a-q_b$ and the sign is zero at zero. Derivatives are taken within each smooth chamber.
    
    In the authors’ matrix notation,
    
    $$
    \begin{aligned}
    s_{ab}&=\operatorname{sgn}(q_{ab}),&
    d_{ab}&=\frac{\nu q_{ab}}{2},\\
    A_{ab}&=\sqrt{p_ap_b}\sinh d_{ab},&
    T_{ab}&=\sqrt{p_ap_b}\cosh d_{ab},&
    S_{ab}&=s_{ab}A_{ab},\\
    h^{(r)}&=r\,\operatorname{tr}\!\left[\left(T+\frac{\gamma}{2}A\right)(S+A)^{r-1}\right] && (r\ge 1).
    \end{aligned}
    $$
    
    The trace expansion uses one momentum from each visit to an index in a cyclic product. This gives the polynomial form below, which agrees with the displayed square-root form on positive momenta and defines the Hamiltonians at all real momenta.
    
    $$
    R_{ab}=p_b\left(\cosh d_{ab}+\tfrac{\gamma}{2}\sinh d_{ab}\right),\qquad
    B_{ab}=p_b(1+s_{ab})\sinh d_{ab},\qquad
    H_r=\operatorname{tr}(RB^{r-1}).
    $$
    
    The first bracket is the restriction of the canonical bracket to functions of the momenta and position differences.
    
    $$
    \{q_a,p_b\}_{(1)}=\delta_{ab},\qquad
    \{q_a,q_b\}_{(1)}=\{p_a,p_b\}_{(1)}=0.
    $$
    
    For the quadratic bracket, let
    
    $$
    \begin{aligned}
    Q_{ab}&=(\gamma-2)e^{\nu|q_{ab}|}-(\gamma+2)e^{-\nu|q_{ab}|}+4,\\
    \mathcal S_{ab}&=(\gamma-2)e^{\nu|q_{ab}|}+(\gamma+2)e^{-\nu|q_{ab}|}.
    \end{aligned}
    $$
    
    Its coordinate brackets are
    
    $$
    \begin{aligned}
    \{p_a,p_k\}_{(2)}&=\frac{\nu}{4}s_{ak}p_ap_k(Q_{ak}-4),\\
    \{q_{ab},p_k\}_{(2)}&=-\frac{p_k}{4}(\mathcal S_{ak}-\mathcal S_{bk}),\\
    \{q_{ab},q_{ij}\}_{(2)}
    &=-\frac{1}{4\nu}(s_{ai}Q_{ai}-s_{bi}Q_{bi}-s_{aj}Q_{aj}+s_{bj}Q_{bj}).
    \end{aligned}
    $$
    
    Both brackets act on these smooth functions by the chain rule and skew symmetry. For the second bracket the independent position coordinates can be taken to be $q_{a1}$ with $a\ne 1$.
