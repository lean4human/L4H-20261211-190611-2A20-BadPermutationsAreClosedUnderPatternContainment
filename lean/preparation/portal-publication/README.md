# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is badness of permutations inherited under pattern containment?

## Original statement

    For every pair of sizes $k$ and $n$ and all permutations $\pi\in S_k$ and $w\in S_n$, if $\pi$ is bad and $w$ contains $\pi$ as a pattern, must $w$ be bad?

## Source or original work

    Kian C. Shah. A counterexample to the conjecture on single-chain Newton polytopes of Postnikov–Stanley polynomials. Preprint, 2026. Section Five, Conclusion, Open Problems and Perspectives, Open Problem One, printed page twelve.

## Definitions and assumptions

    Use one-line notation for permutations. An upward cover of a permutation $v$ in the strong Bruhat order swaps positions $a<b$ with $v(a)<v(b)$ such that there is no position $a<c<b$ with $v(a)<v(c)<v(b)$. Write $u\le w$ when there is a saturated chain of these covers from $u$ to $w$, with the empty chain allowed when $u=w$.
    
    For $u\le w$ in $S_m$, label a cover swapping positions $a<b$ by $x_a+x_{a+1}+\cdots+x_{b-1}$ in the variables $x_1,\ldots,x_{m-1}$. The weight $m_C$ of a saturated chain $C$ is the product of its labels. The Postnikov–Stanley polynomial is
    $$D_u^w=\frac{1}{r!}\sum_C m_C,$$
    where the sum runs over the saturated chains from $u$ to $w$ and $r=\ell(w)-\ell(u)$, with $\ell$ the inversion count. Its support, the set of exponent vectors of its monomials, is the union of the supports of the chain weights. The polynomial has a single-chain Newton polytope if some chain weight has that full support. A comparable pair $u\le w$ is bad if this property fails. A permutation $w$ in $S_m$ is bad if there exists $u\in S_m$ such that $u\le w$ is a bad pair.
    
    A permutation $w\in S_n$ contains $\pi\in S_k$ as a pattern if there are positions $1\le i_1<\cdots<i_k\le n$ such that, for all $a,b\in\{1,\ldots,k\}$,
    $$w(i_a)<w(i_b)\quad\Longleftrightarrow\quad\pi(a)<\pi(b).$$
