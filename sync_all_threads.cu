#include <stdio.h>
#include <cuda_runtime.h>

__device__ int count = 0;

__device__ void barrier(int totalThreads)
{
    atomicAdd(&count, 1);

    while (count < totalThreads){}
    
    __syncthreads();
}

__global__ void kernel()
{
    int tid = threadIdx.x;
    printf("Thread %d reached barrier\n", tid);
    barrier(blockDim.x);
    printf("Thread %d passed barrier\n", tid);
}

int main()
{
    int threads = 8;
    kernel<<<2, threads>>>();
    cudaDeviceSynchronize();
    return 0;
}