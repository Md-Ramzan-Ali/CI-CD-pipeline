#include<stdio.h>
#include<assert.h>
extern int pal(int num);

void test_all(){
    assert(pal(121)==1);
    assert(pal(123)==-1);
    assert(pal(252)==1);
}

int main(){
    test_all();
    return 0;
}