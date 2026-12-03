#include <stdio.h>
#include <math.h>
#include <sys/mman.h>
#include <fcntl.h>
#include <unistd.h>

void main(){ 
    int f = open("day3.txt",0);
    int n = sqrt(lseek(f,0,2));
    char *d = mmap(0,n*n+n-1,1,2,f,0);
    close(f);
    f=0;
    for(int i=0,j=0;i<n;j=(j+1)%n,i+=j?0:1){
        if(d[i*(n+1)+j]=='.')continue;
        for(int k=j+1,r=i+k-j;r<n&&k<n;k++,r++){
            if(!(d[i*(n+1)+k]-'#'|d[r*(n+1)+j]-'#'|d[r*(n+1)+k]-'#'))f++;
        }
    }
    printf("%d",f);
}