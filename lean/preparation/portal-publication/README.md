# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wilf classes for rotation avoidance of length-four patterns (Eğecioğlu–Gaiser–Yin, Open Question 6.1)

## Original statement

    Let $S_n$ be the set of permutations of $\{1,\ldots,n\}$ in one-line notation. The $i$th rotation of $p=(p_1,\ldots,p_n)$ is
    $$
    p^{(i)}=(p_i,\ldots,p_n,p_1,\ldots,p_{i-1}),
    \qquad 1\le i\le n.
    $$
    A permutation avoids a pattern $q\in S_4$ if it has no four-term subsequence with the same relative order as $q$. Let $S_n^{(k)}(q)$ consist of the permutations in $S_n$ for which all of $p^{(1)},\ldots,p^{(k)}$ avoid $q$. Write $a(n,k;q)=|S_n^{(k)}(q)|$.
    
    For fixed $k$, two patterns are Wilf-equivalent if their counts agree for every $n\ge k$. Are there exactly eight Wilf classes for every $k\ge4$? In terms of the complement $(q^c)_i=5-q_i$ and the reverse $(q^r)_i=q_{5-i}$, the target is the following equivalence for every $k\ge4$ and every $q,s\in S_4$.
    $$
    \bigl(\forall n\ge k,\ a(n,k;q)=a(n,k;s)\bigr)
    \quad\Longleftrightarrow\quad
    s\in\{q,q^c,q^r,(q^r)^c\}.
    $$

## Source or original work

    Ömer Eğecioğlu, Collier Gaiser and Mei Yin, Pattern avoidance in permutations and their rotations, arXiv:2607.20750v1 (22 July 2026), DOI 10.48550/arXiv.2607.20750. Section 6, Open Question 6.1, p. 18, immediately after Table 1.

## Definitions and assumptions

    $n$ and $k$ are integers with $n\ge k\ge4$. Each pattern is a permutation of $\{1,2,3,4\}$.
