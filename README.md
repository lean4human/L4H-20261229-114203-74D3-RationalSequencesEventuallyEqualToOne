# Rational sequences that eventually equal one

## Original statement

Let $S=\{x\in\mathbb Q^{\mathbb N}:\exists n\in\mathbb N,\ \forall i\ge n,\ x_i=1\}$. Then $|S|=\aleph_0$. For every $n\in\mathbb N$ and every $w\in\mathbb Q^n$ there is an $x\in S$ with $x_i=w_i$ for all $i<n$. For any $x\in S$, replacing its entry at any one index by any rational number gives another member of $S$. The constant sequence with value $2$ is absent from $S$.

## Source or original work

C. M. Hong, Zenodo preprint on Russell’s extension of Cantor’s theorem to rational sequences, version 1.0 (2026), Section 2, A countable alternative, p. 2.

## Definitions and assumptions

Indices start at zero. The threshold for the constant tail may depend on $x$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Russell’s Extension of Cantor’s Theorem Fails for Rational Sequences

https://zenodo.org/records/25729880/files/Russell%27s_Extension_of_Cantor%27s_Theorem_Fails_for_%E2%84%9A%5E%E2%84%95.pdf

Paper 6b339806b92476912f36744e / 5 / root

SHA-256: d83700f16a00faed3d119250ffe82f7e47d987e6e263157647fd20e4d1374ecf

Section 2, A countable alternative, p. 2

Counting the finite words at all stages gives a countable set. One can even admit infinite sequences and retain that answer. Take
$$S=\{x\in\mathbb Q^{\mathbb N}:x_i=1\text{ for all sufficiently large }i\}.$$
Each member is specified by a finite word followed by ones. Every finite word occurs as a prefix, and varying any one coordinate freely leaves the sequence in $S$. The constant sequence $2$ is absent.
