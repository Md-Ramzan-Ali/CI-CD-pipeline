#include<stdio.h>
int pal(int num){
    int temp,rem,sum=0;
    temp=num;
    while(num!=0){
        rem = num%10;
        sum=sum*10+rem;
        num=num/10;
    }
    if(temp==sum){
        return 1;
    }
    else{
        return -1;
    }

}