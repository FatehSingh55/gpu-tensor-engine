#include <cstdio>
#include <cuda_runtime.h>

int main() {
    int deviceCount = 0;
    cudaGetDeviceCount(&deviceCount);

    if (deviceCount == 0) {
        printf("No NVIDIA GPU found!\n");
        return 1;
    }

    cudaDeviceProp prop;
    cudaGetDeviceProperties(&prop, 0);

    printf("GPU Name: %s\n", prop.name);
    printf("Compute Capability: %d.%d\n", prop.major, prop.minor);
    printf("GPU VRAM: %d MB\n", (int)(prop.totalGlobalMem / (1024 * 1024)));
    printf("GPU SM Count: %d\n", prop.multiProcessorCount);
    printf("Shared Memory per Block: %d KB\n", (int)(prop.sharedMemPerBlock / 1024));

    return 0;
}