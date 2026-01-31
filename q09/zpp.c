#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {
    int i;
    pid_t pid, child_pid;

    printf("Parent PID: %d\n", getpid());

    /* Create multiple child processes */
    for (i = 0; i < 3; i++) {
        pid = fork();

        if (pid < 0) {
            perror("fork failed");
            exit(1);
        }

        if (pid == 0) {
            /* Child process */
            printf("Child PID: %d started\n", getpid());
            sleep(2);   // Simulate some work
            printf("Child PID: %d exiting\n", getpid());
            exit(0);
        }
    }

    /* Parent cleans up child processes */
    for (i = 0; i < 3; i++) {
        child_pid = wait(NULL);   // Reap a child
        printf("Parent cleaned up child PID: %d\n", child_pid);
    }

    printf("All child processes cleaned. No zombies.\n");
    return 0;
}