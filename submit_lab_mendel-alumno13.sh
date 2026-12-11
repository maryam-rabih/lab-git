#!/bin/bash
#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno13/Computacion/lab-git
#SBATCH --ntasks=4


#Recortar los cuatro ficheros FASTQ en paralelo

for fichero in *.fastq
do
   ./file-cut.sh "$fichero" &
done

wait

