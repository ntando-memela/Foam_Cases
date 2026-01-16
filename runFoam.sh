#!/bin/bash
#### #! and #SBATCH lines are NOT comments!
#SBATCH --job-name=simpleFoam
#SBATCH --output=res.txt
#SBATCH --time=00:30:00
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=16
#SBATCH --cpus-per-task=1
# The next line "sources" a script that sets up the OpenFOAM environment
#  In this case, OpenFOAM is installed in a subdirectory of the user ccrosby
#  Obviously use the path to where you have it installed
. /home/charles/OpenFOAM/OpenFOAM-v2412/etc/bashrc
#### These next statements build an appropriate decomposeParDict file 
#### based on the requested nunber of nodes
echo "FoamFile" > system/decomposeParDict
echo "{"  >> system/decomposeParDict
echo "  version             2.0;" >> system/decomposeParDict
echo "  format            ascii;" >> system/decomposeParDict
echo "  class        dictionary;" >> system/decomposeParDict
echo "  object decomposeParDict;" >> system/decomposeParDict
echo "}"  >> system/decomposeParDict
echo "numberOfSubdomains " $SLURM_NTASKS ";" >> system/decomposeParDict
echo "method scotch;" >> system/decomposeParDict
#### End of decomposeParDict file 
decomposePar -force > decompose.out
mpirun -np $SLURM_NTASKS --bind-to core simpleFoam -parallel > foam.out
