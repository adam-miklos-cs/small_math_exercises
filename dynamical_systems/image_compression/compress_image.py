# %%
from matplotlib.image import imread
from matplotlib import pyplot as plt
import numpy as np

plt.rcParams["figure.figsize"] = (16, 8)

A = imread("dog.jpg")

# Convert A to grayscale compressing the color channels by averaging them
X = np.mean(A, -1)

img = plt.imshow(X, cmap="gray")
plt.axis("off")
plt.savefig("dog_gray.jpg")
# %%
U, S, VH = np.linalg.svd(X, full_matrices=False)
S = np.diag(S)

fig_index = 0
for r in (5, 20, 100):
    Xapprox = U[:, :r] @ S[:r, :r] @ VH[:r, :]

    plt.figure(fig_index)
    img = plt.imshow(Xapprox, cmap="gray")
    plt.axis("off")
    plt.title(f"Rank {r} approximation")
    plt.savefig(f"dog_gray_rank_{r}.jpg")

    fig_index += 1
