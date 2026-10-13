"""Bar dynamics -- Logistic Map"""

# %%
import numpy as np
import matplotlib.pyplot as plt

# %%
days = 60
t = np.arange(days)
ba0 = .2

# %%
def bar_dynamics(initial: float, r: float, days = days):
    """
    Simulates the bar dynamics over a given number of days using the logistic map.

    Parameters
    ----------
    initial : float
        Initial occupancy of the bar (between 0 and 1).
    r : float
        Growth rate parameter.
    days : int, optional
        Number of days to simulate (default is the global `days` variable).

    Returns
    -------
    np.ndarray
        Array of bar occupancy over time.
    """
    ba = np.zeros(days)
    ba[0] = initial
    for t in range(1, days):
        ba[t] = r * ba[t-1] * (1 - ba[t-1])
    return ba

# %%
ba_stable = bar_dynamics(ba0, 2.5)
ba_chaotic = bar_dynamics(ba0, 3.7)
ba_cycles = bar_dynamics(ba0, 3.2)

# %%
plt.figure(figsize=(10, 6))
plt.plot(t, ba_stable, label="Stable (r=2.5)")
plt.plot(t, ba_chaotic, label="Chaotic (r=3.7)")
plt.plot(t, ba_cycles, label="Cycles (r=3.2)")
plt.xlabel("Days")
plt.ylabel("Bar Occupancy")
plt.title("Bar Dynamics")
plt.legend(fancybox=True)
plt.show()

# %%
