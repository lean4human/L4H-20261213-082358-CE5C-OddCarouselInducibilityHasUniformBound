# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sikora and Kuc’s question on a uniform bound for odd carousel inducibility

## Original statement

    Is $I(R_{2k+1})=O(4^{-k})$ as $k\to\infty$? Equivalently, is there an absolute constant $C>0$ such that
    $$I(R_{2k+1})\le C\,4^{-k}\qquad\text{for every integer }k\ge 1?$$

## Source or original work

    Sikora and Kuc, A parity identity for tournaments and the inducibility of carousels, first arXiv version, Question Nine dot Two, part a, second sentence, page fourteen.

## Definitions and assumptions

    A tournament is an orientation of a complete graph. For $k\ge 1$, the carousel $R_{2k+1}$ has vertex set $\mathbb{Z}/(2k+1)\mathbb{Z}$ and arcs $x\to x+j$ for $1\le j\le k$.
    
    For a tournament $H$ on $\ell$ vertices and a tournament $T$ on $n\ge\ell$ vertices, put
    $$p(H;T)=\frac{\#\{S\subseteq V(T): |S|=\ell,\ T[S]\cong H\}}{\binom{n}{\ell}},\qquad
    I(H)=\lim_{n\to\infty}\max_{|V(T)|=n}p(H;T).$$
    The induced subtournament $T[S]$ has all arcs of $T$ between vertices of $S$. The maximum in the definition of $I(H)$ is over all tournaments of order $n$, and the limit is taken with $H$ fixed.
