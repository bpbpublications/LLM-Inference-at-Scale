#include <stdio.h>
#include <stdlib.h>
#include <cuda_runtime.h>

__global__ void matmul_naive(const float* A, const float* B, float* C,
                             int M, int N, int K) {
    // A: MxK, B: KxN, C: MxN (row-major)
    int row = blockIdx.y * blockDim.y + threadIdx.y;
    int col = blockIdx.x * blockDim.x + threadIdx.x;

    if (row < M && col < N) {
        float sum = 0.0f;
        for (int k = 0; k < K; ++k) {
            sum += A[row * K + k] * B[k * N + col];
            printf("%6.1f", sum);
        }
        C[row * N + col] = sum;
    }
}

int main() {
    const int M = 2, K = 3, N = 2;     // Small sizes for "hello world"
    const int sizeA = M*K;
    const int sizeB = K*N;
    const int sizeC = M*N;

    float h_A[sizeA] = { 1,2,3,
                         4,5,6 };     // 2x3
    float h_B[sizeB] = { 7, 8,
                         9,10,
                        11,12 };      // 3x2
    float h_C[sizeC] = {0};

    float *d_A, *d_B, *d_C;
    cudaMalloc(&d_A, sizeA * sizeof(float));
    cudaMalloc(&d_B, sizeB * sizeof(float));
    cudaMalloc(&d_C, sizeC * sizeof(float));

    cudaMemcpy(d_A, h_A, sizeA * sizeof(float), cudaMemcpyHostToDevice);
    cudaMemcpy(d_B, h_B, sizeB * sizeof(float), cudaMemcpyHostToDevice);

    dim3 threads(16, 16);
    dim3 blocks((N + threads.x - 1) / threads.x,
                (M + threads.y - 1) / threads.y);

    matmul_naive<<<blocks, threads>>>(d_A, d_B, d_C, M, N, K);
    cudaDeviceSynchronize();

    cudaMemcpy(h_C, d_C, sizeC * sizeof(float), cudaMemcpyDeviceToHost);

    printf("A (2x3):\n");
    for (int r=0;r<M;++r){ for(int c=0;c<K;++c) printf("%6.1f ", h_A[r*K+c]); printf("\n"); }

    printf("B (3x2):\n");
    for (int r=0;r<K;++r){ for(int c=0;c<N;++c) printf("%6.1f ", h_B[r*N+c]); printf("\n"); }

    printf("C = A*B (2x2):\n");
    for (int r=0;r<M;++r){ for(int c=0;c<N;++c) printf("%6.1f ", h_C[r*N+c]); printf("\n"); }

    cudaFree(d_A); cudaFree(d_B); cudaFree(d_C);
    return 0;
}




