# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    García Fernández–Paletta–Retore’s depth conjecture for more than three inhomogeneity types

## Original statement

    For every open chain length $N$ and every $4\le n_\theta\le N$, consider the circuits for one period $M=t(\kappa)$ with exactly $n_\theta$ distinct inhomogeneity types. Is the minimum depth over the admissible placements equal to $2n_\theta-2$? Equivalently, can some placement be scheduled in $2n_\theta-2$ layers, and does every admissible placement require at least that many layers?

## Source or original work

    Miguel García Fernández, Chiara Paletta, and Ana L. Retore. Open-boundary integrable quantum circuits with different geometries. arXiv:2607.02093v1, 2 July 2026. §3.3.3, printed and PDF p. 32, the words “Beyond nθ = 3” and the first bullet.

## Definitions and assumptions

    The $n_\theta$ types include $\kappa$ and $-\kappa$, and each type must appear at least once. The last site has $\theta_N=\kappa$ or $\theta_N=-\kappa$, as in the transfer-matrix products of Lemmas 1 and 2 and the endpoint convention of §3.3.1. The minimum ranges over placements and multiplicities at fixed $N$ and $n_\theta$.
    
    In time order, first run $\widetilde K_N^L$ if $\theta_N=\kappa$. Run the gates $\check R_{j,j+1}(\theta_j,-\kappa)$ in decreasing order of $j$ for $1\le j<N$ with $\theta_j\ne-\kappa$, then $K_1^R$, then $\check R_{j,j+1}(\kappa,\theta_j)$ in increasing order of $j$ for $1\le j<N$ with $\theta_j\ne\kappa$. Run $\widetilde K_N^L$ last if $\theta_N=-\kappa$. Regularity removes equal-argument bulk factors up to scalars.
    
    The boundary gates act on single sites $N$ and $1$, and the bulk gates act on adjacent pairs. Gates with disjoint supports may share a layer. Gates that share a site preserve their order in distinct layers. Depth counts these fundamental gate layers before any grouping into effective boundary gates.
