# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Commutation of Pronko’s Dyck-Class Operator with the Periodic Fredkin Hamiltonian

## Original statement

    For every even chain length $N\ge 4$, does the Dyck-class operator $\Xi$ commute with the periodic Fredkin Hamiltonian $H$? That is, does $[\Xi,H]=0$ on $(\mathbb C^2)^{\otimes N}$?

## Source or original work

    Andrei G. Pronko, Symmetries of the periodic Fredkin chain, arXiv:2507.18291v2 (30 September 2025). §4.1, pp. 9–10, the first displayed relation after (4.1). The Hamiltonian is defined in §2.1, (2.2)–(2.3), and the Dyck classes in §2.2. The author reports numerical checks and singles out this commutation relation as needing proof. The lower bound on chain length gives three distinct sites in each density, so four is the least even length.

## Definitions and assumptions

    The sites are indexed modulo $N$. Write $n_j^\uparrow,n_j^\downarrow$ for the projections onto spin up and down at site $j$, and $P_{j,j+1}$ for the operator that swaps the two indicated sites. Let $\Pi_{j,j+1}=(I-P_{j,j+1})/2$ and set
    $$H=\sum_{j=1}^N\bigl(n_j^\uparrow\Pi_{j+1,j+2}+\Pi_{j,j+1}n_{j+2}^\downarrow\bigr).$$
    
    A spin word gives a path with steps $+1$ for $\uparrow$ and $-1$ for $\downarrow$. The word lies in $C_{a,b}(N)$ if the path starting at height $a$ stays nonnegative, touches height zero, and ends at height $b$. Define
    $$\Xi=\sum_{k=0}^{N/2}(-1)^k\sum_{w\in C_{k,k}(N)}\prod_{j=1}^N n_j^{w_j}.$$
    
    The $S^z=0$ eigenspace of $S^z=\frac12\sum_j\sigma_j^z$ is spanned by words with equal numbers of up and down spins. On a word in $C_{k,k}(N)$, $\Xi$ acts by $(-1)^k$. On every other $S^z$ eigenspace $\Xi$ acts by zero.
