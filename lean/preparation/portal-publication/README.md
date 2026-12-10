# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s OEIS A299285 conjecture in the tea slab model

## Original statement

    Let $G$ be the undirected graph on $\mathbb{Z}^3$ defined as follows. Vertices in the same layer $k$ are joined when the difference of their first two coordinates is one of $\pm(1,0)$, $\pm(0,1)$ or $\pm(1,-1)$. From layer $k$ to layer $k+1$, the allowed shifts in the first two coordinates are $\{(0,0),(1,0),(0,1)\}$ if $k\equiv 0\pmod 4$, $\{(0,0),(-1,0),(0,-1)\}$ if $k\equiv 2\pmod 4$, and $\{(0,0)\}$ if $k$ is odd. These rules specify all edges.
    
    Let $a(n)$ count the vertices at graph distance exactly $n$ from $(0,0,0)$. Prove that for every positive integer $n$, $$8a(n)=63n^2+c_{n\bmod 4},\qquad (c_0,c_1,c_2,c_3)=(16,17,12,17).$$

## Source or original work

    N. J. A. Sloane, The On-Line Encyclopedia of Integer Sequences, A299285, “Coordination sequence for ‘tea’ 3D uniform tiling” (bibkey barker2018a299285). FORMULA records Colin Barker’s proposed generating function and recurrence (11 February 2018), Stefano Spezia’s conditional closed form (8 June 2024), and Sloane’s conjecture note (12 June 2024).

## Definitions and assumptions

    The claim concerns the specified slab graph. Its identification with the edge graph of the geometric tea tiling named in OEIS A299285 lies outside the scope of this graph-counting claim.
