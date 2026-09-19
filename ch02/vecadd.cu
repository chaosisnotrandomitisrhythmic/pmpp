// PMPP ch. 2: vector addition, written from scratch.
// Fill in every TODO. Run on a GPU with:
//   nvcc vecadd.cu -o vecadd && ./vecadd

#include <cuda.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>

// ---- Part 2 (device side): the kernel -------------------------------
// TODO line 1: which keyword makes this a kernel?
__global__ void vecAddKernel(float* A, float* B, float* C, int n) {
    // TODO: compute this thread's global index i
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    // TODO: guard, then add
}

// ---- The stub: host code that drives the GPU -------------------------
void vecAdd(float* A_h, float* B_h, float* C_h, int n) {
    int size = n * sizeof(float);
    float* A_d;
    float* B_d;
    float* C_d;

    // Part 1: allocate A_d, B_d, C_d on the device
    // TODO

    // Part 1: copy A_h and B_h to the device
    // TODO

    // Part 2: launch the kernel, 256 threads per block
    // TODO

    // Part 3: copy C_d back into C_h
    // TODO

    // Part 3: free the device memory
    // TODO
}

// ---- Plumbing: build inputs, run, check -----------------------------
int main() {
    int n = 1000003;  // deliberately not a multiple of 256
    float* A = (float*)malloc(n * sizeof(float));
    float* B = (float*)malloc(n * sizeof(float));
    float* C = (float*)malloc(n * sizeof(float));
    for (int i = 0; i < n; i++) {
        A[i] = i;
        B[i] = 2.0f * i;
    }

    vecAdd(A, B, C, n);

    int wrong = 0;
    for (int i = 0; i < n; i++) {
        if (fabs(C[i] - 3.0f * i) > 1e-3f * (1 + i)) wrong++;
    }
    printf("n = %d, wrong = %d -> %s\n", n, wrong, wrong ? "FAIL" : "OK");

    free(A);
    free(B);
    free(C);
    return wrong != 0;
}
