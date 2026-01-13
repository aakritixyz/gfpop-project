# GFPOP Project

## Overview
This project contains implementations and test scripts for **GFPOP (Graph-Constrained Functional Pruning Optimal Partitioning)** in R and C++. The code includes the core GFPOP algorithm, auxiliary edge handling (`edge.h` and `edge.cpp`), and other utilities like `omega.cpp`.

GFPOP is used for **detecting changepoints in time series data** under graph constraints. This repo also contains test cases and example usage in R.

---

## Files

- `omega.cpp` — Core C++ implementation for GFPOP.  
- `edge.h` & `edge.cpp` — Edge class and related logic.  
- `backup_test.R` — R script with sample data and GFPOP usage examples.  
- `README.md` — Project description and instructions.  

---

## Usage

1. Clone or download the repo.
2. Use R to source the `backup_test.R` script to test GFPOP on example data.
3. Modify `omega.cpp` or edge files as needed for further experimentation.
4. Optionally, compile C++ files if integrating with larger projects.

---

## Author

**Aakriti Kushwaha**  
GitHub: [aakritixyz](https://github.com/aakritixyz)

---

## Notes

- This is a learning and experimentation project for understanding GFPOP and changepoint detection.
- Contributions and improvements are welcome.
