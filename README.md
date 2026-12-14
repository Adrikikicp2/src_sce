## Portal 2: Actual Community Edition - Source tree

Building instructions (currently only Windows is supported):
1. Install Visual Studio 2026 (with C++ desktop development workload)
2. Clone this repository and run `build_vpc.bat` 

   Make sure you have Git LFS installed and enabled, as library files are stored in LFS.
3. Recompile the SWIG .i files using `recompile_swig.bat`
4. Run VPC via `build_portal2_win64.bat`.
5. Open the `portal2_win64.slnx` (or `portal2.slnx` if you chose to run `build_portal2.bat`) solution in Visual Studio.
6. Build the solution (Release is recommended for performance).
7. Make sure you have cloned the 