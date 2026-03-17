// analyzer.c
#include <stdio.h>
#include <pthread.h>
#include <unistd.h>
#include <sys/types.h>

void* thread_func(void* arg) {
    printf("Thread running (TID)\n");
    return NULL;
}

int main() {
    pid_t pid;
    pthread_t t;

    printf("=== Process ===\n");
    pid = fork();

    if(pid == 0) {
        printf("Child Process ID: %d\n", getpid());
    } else {
        printf("Parent Process ID: %d\n", getpid());
    }

    sleep(1);

    printf("\n=== Thread ===\n");
    pthread_create(&t, NULL, thread_func, NULL);
    pthread_join(t, NULL);

    return 0;
}
