This repository accompanies the paper

> Tobias Boege and Liam Solus: *Real birational implicitization for statistical models*, [`math.ST/2410.23102`](https://arxiv.org/abs/2410.23102).

We provide the sources and measurements for our comparison of vanishing ideal computation algorithms for Gaussian Bayesian networks.

Three Macaulay2 programs are included:

* `random-graphs.m2` to generate random graphs on a given number of vertices with a fixed edge probability.
* `elimination.m2` computes the vanishing ideal of a given graph using `gaussianVanishingIdeal` from the `GraphicalModels` package.
* `saturation.m2` uses birational implicitization instead.

First, some random graphs are generated and stored in text files (also included in this repository). The script `run.sh` then runs both vanishing ideal algorithm on each graph with a timeout of 10 minutes. The running time is recorded, or the string "timeout" if it did not finish in under 10 minutes.

All timings were measured on my laptop:

* 13th Gen Intel(R) Core(TM) i7-1365U with 32 GiB of RAM.
* Macaulay2 v1.22.
