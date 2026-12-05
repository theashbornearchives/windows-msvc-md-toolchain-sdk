#include <stdio.h>
#include <zlib.h>

int main(void)
{
    printf("zlib headers: %s\n", ZLIB_VERSION);
    printf("zlib linked:  %s\n", zlibVersion());
    return 0;
}
