# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A double-logarithmic power bound for divisor sums on infinitely many practical numbers

## Original statement

    Does there exist a real constant $c\ge1$ such that $h(m)<(\log\log m)^c$ for infinitely many practical integers $m$?

## Source or original work

    Paul Erdős, Some of my Favourite Problems in Number Theory, Combinatorics, and Geometry, Resenhas 2(2), 165–186, 1995. Printed page 172, item 13, the conjecture on infinitely many practical numbers.

## Definitions and assumptions

    For a positive integer $m$, call it practical if every integer $t$ with $1 \le t < m$ is a sum of distinct positive divisors of $m$. For practical $m$, let $h(m)$ be the least nonnegative integer $k$ such that every such $t$ has a representation with at most $k$ summands. The summands may depend on $t$. Logarithms are natural.

## Source attribution

Authors: Paul Erdős

Location: Printed page 172, item 13, the conjecture on infinitely many practical numbers

Wouter van Doorn and GPT-6 Astra Pro prove a constant times the square of the double logarithm on an unbounded family. The first claim was posted by Liam Price. Vose’s earlier result concerns a weaker bound on a constructed sequence.

Previous manuscript commit: `3c652c9472923887686da36200a4460a11ce8eaf`

## 中文题名

无穷多个实用数的互异因子和项数的双对数幂上界

## 中文题面

是否存在实常数 $c\ge1$，使无穷多个实用数 $m$ 满足 $h(m)<(\log\log m)^c$？

## 中文假设

正整数 $m$ 若满足每个 $1 \le t < m$ 的整数 $t$ 都可表示为 $m$ 的互异正因子之和，就称为实用数。对实用数 $m$，令 $h(m)$ 为使每个这样的 $t$ 都有至多 $k$ 项表示的最小非负整数 $k$。各个 $t$ 可以选用不同的因子。 对数取自然对数。

## 中文来源说明

Paul Erdős, Some of my Favourite Problems in Number Theory, Combinatorics, and Geometry, Resenhas 2(2), 165–186, 1995。印刷页 172，第 13 项，无穷多个实用数的双对数幂猜想。

## Mathematical value

Tracks a uniform bound for the hardest sum in each member of an unbounded family of practical numbers.

## 中文价值说明

核验一族无界实用数中每个数最难表示的目标整数所需的项数。
