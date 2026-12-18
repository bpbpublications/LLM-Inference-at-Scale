#include <stdio.h>
#include <cuda_runtime.h>

#define CUDA_CHECK(call) \
    do { \
        cudaError_t err = call; \
        if (err != cudaSuccess) { \
            fprintf(stderr, "CUDA error at %s:%d: %s\n", \
                    __FILE__, __LINE__, cudaGetErrorString(err)); \
            exit(EXIT_FAILURE); \
        } \
    } while(0)

__global__ void helloFromGPU() {
    printf("Hello World from GPU! thread=%d\n", (int)threadIdx.x);
}

int main() {
    printf("=== CUDA Hello World Diagnostic ===\n");
    
    // Query device
    int deviceCount;
    CUDA_CHECK(cudaGetDeviceCount(&deviceCount));
    printf("Found %d CUDA device(s)\n", deviceCount);
    
    if (deviceCount == 0) {
        printf("No CUDA devices found!\n");
        return 1;
    }
    
    // Get device properties
    cudaDeviceProp prop;
    CUDA_CHECK(cudaGetDeviceProperties(&prop, 0));
    printf("Using device: %s\n", prop.name);
    printf("Compute capability: %d.%d\n", prop.major, prop.minor);
    
    if (prop.major < 2) {
        printf("ERROR: printf requires compute capability >= 2.0\n");
        return 1;
    }
    
    // Check and increase printf buffer
    size_t bufferSize;
    CUDA_CHECK(cudaDeviceGetLimit(&bufferSize, cudaLimitPrintfFifoSize));
    printf("Current printf buffer: %zu bytes\n", bufferSize);
    
    size_t newSize = 1048576 * 10; // 10 MB
    CUDA_CHECK(cudaDeviceSetLimit(cudaLimitPrintfFifoSize, newSize));
    printf("Set printf buffer to: %zu bytes\n", newSize);
    
    printf("\n--- Starting kernel ---\n");
    printf("Hello World from CPU!\n");
    fflush(stdout);
    
    // Launch kernel
    helloFromGPU<<<1, 4>>>();
    
    // Check launch
    CUDA_CHECK(cudaGetLastError());
    
    // Synchronize
    printf("Waiting for GPU...\n");
    fflush(stdout);
    CUDA_CHECK(cudaDeviceSynchronize());
    
    printf("--- Kernel completed ---\n");
    fflush(stdout);
    
    return 0;
}


