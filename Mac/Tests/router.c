#include "../Router.h"
#include <assert.h>
#include <stdio.h>
int main(void) {
 RouteState s={0};
 for(int a=0;a<2;a++)for(int c=0;c<2;c++)for(int o=0;o<2;o++){
  int want=a&&c&&!o;
  assert(routeKey(&s,1,48,a,c,o,1,0,0,1)==want);
  assert(routeKey(&s,1,48,a,c,o,1,0,1,2)==want);
  assert(routeKey(&s,2,48,a,0,0,1,0,0,3)==want);
 }
 assert(routeKey(&s,1,48,1,1,0,1,0,0,4)==1);
 assert(routeKey(&s,1,48,0,1,0,1,0,1,5)==3);
 assert(routeKey(&s,2,48,0,0,0,1,0,0,6)==3);
 assert(routeKey(&s,3,57,0,0,0,1,0,0,7)==0);
 assert(routeKey(&s,3,57,1,0,0,0,0,0,8)==0);
 assert(routeKey(&s,3,57,1,0,0,1,1,0,9)==2);
 assert(routeKey(&s,3,57,1,0,0,1,1,0,9.01)==3);
 assert(routeKey(&s,3,57,1,0,0,1,0,0,10)==2);
 for(int k=0;k<128;k++) if(k!=48&&k!=57) assert(!routeKey(&s,1,k,1,1,0,1,0,0,11));
 puts("Router checks passed");
}
