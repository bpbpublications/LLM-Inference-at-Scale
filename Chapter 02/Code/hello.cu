#include <stdio.h>
#include <cuda_runtime.h>

__global__ void helloFromGPU() {
    printf("Hello World from GPU! thread=%d\n", (int)threadIdx.x);
}

int main() {
    printf("Hello World from CPU!\n");

    helloFromGPU<<<1, 4>>>();

    // Needed to flush kernel printf output and surface runtime errors
    cudaDeviceSynchronize();

    return 0;
}