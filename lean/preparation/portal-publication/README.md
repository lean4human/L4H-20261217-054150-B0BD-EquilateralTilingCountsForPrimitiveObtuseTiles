# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zhang’s exact tile-count conjecture for equilateral triangles and tiles with a 120-degree angle

## Original statement

    Let $a,b,c$ be the side lengths of any tile satisfying the assumptions below. Define
    $$M=3\left\lceil\frac{c^2-a-b}{ab}\right\rceil.$$
    Zhang conjectured that for every nonnegative integer $N$, an equilateral triangle of some positive side length can be tiled by exactly $N$ congruent copies of this tile if and only if there is a positive integer $m$ with $m\ge M$ and $N=abm^2$.
    
    In Section 3, equiconstructibility is defined for the side length $S$ of an equilateral triangle. The area ratio gives $S^2=abN$, so $S=abm$ when $N=abm^2$. Theorem 4 gives the sufficient direction. Conjecture 2 asks for the equivalence, and its following example uses this same equilateral interpretation. This statement uses the scope of Section 3.1 on pages 5 and 6.
    
    Paliy’s later construction gives a counterexample to the necessary direction. For $(a,b,c)=(3,5,7)$, the bound is $M=3\lceil 41/15\rceil=9$, but the equilateral triangle of side $S=60$ has a tiling by $N=240=15\cdot4^2$ copies. The count uniquely forces the positive multiplier $m=4$.

## Source or original work

    Yan X Zhang, Tiling Triangles with a 120-Degree Angle, arXiv:2512.22696v4, 4 April 2026. Section 3.1, Conjecture 2, p. 6, in Section 3, Equilateral Triangles. The equiconstructible side definition, area formula and Theorem 4 are on p. 5, and the example immediately after Conjecture 2 is on p. 6. The angle convention and primitive integral scaling are in Section 2.1, p. 3.

## Definitions and assumptions

    The tile is a non-equilateral, nondegenerate triangle with positive pairwise coprime integer side lengths $a,b,c$. Write $\alpha,\beta,\gamma$ for the angles opposite $a,b,c$, respectively. The angle $\gamma$ is $2\pi/3$, equivalently $c^2=a^2+b^2+ab$, so $a$ and $b$ are the adjacent sides. The tile has incommensurable angles, meaning that at least one of $\alpha/\pi$ and $\beta/\pi$ is irrational. In the counterexample the side lengths are pairwise coprime, the cosine relation holds, and $\cos\alpha=13/14$. A rational cosine at a rational multiple of $\pi$ is one of $0,\pm 1/2,\pm 1$, so the tile meets the angle hypothesis.
    
    All triangles are nondegenerate closed triangles in the Euclidean plane $\mathbb{R}^2$. The outer triangle is equilateral. The tile is non-equilateral, so the tiling is non-reptile. The $N$ tiles have pairwise disjoint interiors and their union equals the entire closed outer triangle. The side-length multiset of each tile is $\{a,b,c\}$. Reflections are allowed and two adjacent tiles may share only part of an edge.
