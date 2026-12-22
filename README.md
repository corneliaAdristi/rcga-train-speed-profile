# Energy-Efficient Train Speed Profile Optimization with a Real Coded Genetic Algorithm

MATLAB implementation of a Real Coded Genetic Algorithm (RCGA) that searches for the electric train speed profile with the lowest traction energy between two stations, subject to the scheduled travel time and the acceleration, deceleration and speed limits of the train.

This is the code of my bachelor thesis *Implementasi Real Coded Genetic Algorithm dalam Optimasi Profil Kecepatan Kereta Listrik* (Implementation of a Real Coded Genetic Algorithm in Optimizing Electric Train Speed Profiles), Department of Electrical Engineering, Universitas Indonesia, 2023. Advisor: Dr. Abdul Halim, M.Eng.

![Optimized speed profile](results/final_run/run1_velocity_profile_smoothed.png)

## How it works

A candidate solution is a vector of 120 velocities (m/s), one per second of the 120 s scheduled trip. The GA evolves a population of such vectors:

1. **Initialization**: random velocity profiles, uniformly drawn between 0 and an upper envelope built from the maximum acceleration, maximum speed and maximum deceleration of the train (`declare_ub.m`). The first and last values are fixed at 0 so every profile starts and ends at a station.
2. **Evaluation**: each profile is fed to a time based single train motion model (`EnergyCalc.m`). From the acceleration between consecutive steps the model decides whether the train is accelerating or cruising (traction energy), coasting (no energy) or braking (braking effort counted as consumed energy), using the Davis running resistance `A + B·v + C·v²`.
3. **Selection**: roulette wheel on `exp(-beta · cost / mean cost)`.
4. **Crossover**: uniform arithmetic crossover on a continuous domain, `alpha ~ U(-gamma, 1 + gamma)` per gene.
5. **Mutation**: Gaussian, each gene mutated with probability `mu` and step size `sigma`.
6. **Elimination**: parents and children are merged, sorted by cost and truncated back to the population size.

The flow repeats until the maximum number of iterations. The best profile is also reported after a 5 point moving average.

### Train and track parameters (Tokyo Metro Chiyoda Line, Yoyogi-Uehara to Yoyogi-Koen)

| Parameter | Value |
|---|---|
| Tare mass | 236.3 t |
| Rotary allowance | 0.1 |
| Davis A, B, C | 1.8 kN, 0.05 kN/(m/s), 2.35e-5 kN/(m/s)² |
| Maximum speed | 25 m/s |
| Maximum acceleration | 0.92 m/s² |
| Maximum deceleration | 1 m/s² |
| Scheduled time, distance | 120 s, 1100 m |

### GA parameters (final combination)

| Parameter | Value |
|---|---|
| Population | 3000 |
| Maximum iterations | 5000 |
| beta (selection pressure) | 1 |
| gamma (crossover step size) | 0.01 |
| mu (mutation rate) | 0.07 |
| sigma (mutation step size) | 0.01 |

## Repository layout

```
src/        cleaned up code, run this one (see "Changes from the thesis code")
original/   the exact code used for the thesis, kept for reference
scripts/    optional plotting helper (needs the Statistics Toolbox)
results/    figures and solution data produced for the thesis
```

`src/`:

| File | Role |
|---|---|
| `main.m` | entry point: problem setup, GA parameters, plots, saves `Solution.xlsx` |
| `RunGA.m` | the genetic algorithm loop |
| `EnergyCalc.m` | cost function: traction energy, travel time and distance of a profile |
| `Resistance.m` | Davis running resistance and coasting deceleration |
| `TrainParameter.m`, `TimeParameter.m` | train, track and schedule parameters |
| `declare_ub.m` | upper bound envelope of the velocity at each time step |
| `UniformCrossover.m`, `Mutate.m`, `RouletteWheelSelection.m`, `SortPopulation.m` | GA operators |
| `MovingAverage.m` | 5 point moving average used to smooth the best profile |

## Running

MATLAB R2019a or newer. No toolboxes are required for `src/`.

```matlab
cd src
main
```

`main.m` prints the travel time, distance, average speed and energy of the best profile, opens three figures (convergence, raw profile, smoothed profile) and writes the two profiles to `Solution.xlsx`. With the final parameters (population 3000, 5000 iterations) a run takes a while; lower `params.nPop` and `params.MaxIt` in `main.m` for a quick test.

## Results from the thesis

Five runs with the same parameters (population 1000, 1000 iterations, gamma 0.1, mu 0.07, sigma 0.1), thesis Table 4-3:

| Run | Time (s) | Distance (m) | Mean speed (m/s) | Energy (kJ) |
|---|---|---|---|---|
| 1 | 120 | 1134.53 | 9.45 | 43505.26 |
| 2 | 120 | 1132.07 | 9.43 | 46725.78 |
| 3 | 120 | 1129.16 | 9.41 | 43689.22 |
| 4 | 120 | 1115.26 | 9.29 | 44330.26 |
| 5 | 120 | 1124.38 | 9.37 | 42676.01 |

Parameter sweeps (one parameter changed at a time, the rest as above):

| Parameter | Values tested | Energy (kJ) | Observation |
|---|---|---|---|
| Travel time | 60, 100, 120 s | 30765, 39827, 44177 | 60 s cannot reach 1100 m within the limits, 120 s is the most stable |
| Population | 30, 300, 1000, 3000 | 105619, 47463, 43757, 39908 | larger population, lower energy, slower iterations |
| Max iterations | 5, 50, 500, 1000, 5000 | 674845, 56082, 43451, 43757, 41980 | more iterations, lower energy |
| Mutation rate mu | 0.01, 0.07, 0.5, 0.7, 1 | 42444, 43586, 48028, 50802, 54279 | high mu disturbs convergence |
| Mutation step sigma | 0.01, 0.1, 0.5, 1 | 40565, 50567, 125881, 215021 | small steps are best |
| Crossover step gamma | 0.01, 0.1, 0.5, 1 | 51993, 52550, 23641, 299 | gamma above 0.1 breaks the profile (distance 461 m and 9 m) |

Final combination (population 3000, 5000 iterations, gamma 0.01, mu 0.07, sigma 0.01), thesis Table 4-10:

| Run | Distance (m) | Mean speed (m/s) | Energy (kJ) | Energy after smoothing (kJ) |
|---|---|---|---|---|
| 1 | 1139.80 | 9.50 | 41330.04 | 41480.35 |
| 2 | 1141.03 | 9.51 | 42619.40 | 43321.70 |
| 3 | 1138.69 | 9.49 | 41989.28 | 42884.87 |

The resulting profile accelerates at the maximum rate to about 12 m/s, cruises, and brakes to a stop at 120 s. All figures of these runs are in `results/final_run/` and `results/parameter_sweep/`, the raw solution vectors in `results/data/`.

## Changes from the thesis code

`original/` is the code exactly as used for the thesis (the figures above were produced with it). `src/` is the same algorithm with these fixes, so its energy values differ slightly from the tables above:

* **Operating mode boundaries in `EnergyCalc.m`.** The original switched to the braking branch at `a < 0`, so a deceleration milder than the coasting deceleration produced a negative energy increment. The modes are now split at `a = -a_coast` (traction above, braking below, coasting within a small tolerance), which is the model described in the thesis. On the three final thesis solutions this raises the energy by about 3% without changing the profile. The function now also returns the travel time and distance.
* `declare_ub.m` uses `a·Δt` for the velocity increment (the original used `a/Δt`, identical only because Δt = 1 s).
* No toolbox dependencies: `unifrnd` replaced by `rand`, `smooth` replaced by `MovingAverage.m` (same moving average rule).
* Track gradient made an explicit parameter (`theta` in `TrainParameter.m`, zero for this section) instead of a hard coded zero.
* `main.m` reports time, distance and energy of the best profile; unused test function `Sphere.m` removed; `cdf.m` moved to `scripts/plot_velocity_cdf.m`.

## References

* M. Kalami Heris, *Practical Genetic Algorithms in Python and MATLAB*, video tutorial, Yarpiz, 2020. The GA skeleton in this repository is adapted from that tutorial code.
* K. Keskin and A. Karamancioglu, "Energy-efficient train operation using nature-inspired algorithms," *Journal of Advanced Transportation*, 2017. [doi:10.1155/2017/6173795](https://doi.org/10.1155/2017/6173795)
* H. Niu, T. Hou and Y. Chen, "Research on energy-saving operation of high-speed trains based on improved genetic algorithm," *Journal of Applied Science and Engineering*, 26(5), 2023. [doi:10.6180/jase.202305_26(5).0009](https://doi.org/10.6180/jase.202305_26(5).0009)
* P. Havaei and M. A. Sandidzadeh, "Multi-objective train speed profile determination for automatic train operation with conscious search," *Engineering Applications of Artificial Intelligence*, 119, 2023. [doi:10.1016/j.engappai.2022.105756](https://doi.org/10.1016/j.engappai.2022.105756)
* A. Amrani, A. Ben Hamida, T. Liu and O. Langlois, Transport Research Arena (TRA), 2018. [hal-01767006](https://hal.science/hal-01767006)
* Full thesis: C. Adristi, *Implementasi Real Coded Genetic Algorithm dalam Optimasi Profil Kecepatan Kereta Listrik*, Universitas Indonesia, 2023.

## License

MIT, see `LICENSE`. The Yarpiz derived files keep their attribution.
