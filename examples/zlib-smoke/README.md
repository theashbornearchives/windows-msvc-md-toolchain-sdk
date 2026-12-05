# Direct-link SDK smoke example (zlib)

This minimal example illustrates consuming the existing installed SDK artifacts with MSVC rather than rebuilding zlib. The original ZIP contains include/zlib.h and lib/zlibstatic.lib. This example has been statically checked against that inventory but has not been compiled or executed on Windows in the repository preparation environment.

Open an x64 Native Tools Command Prompt for Visual Studio 2022. From this example directory, set SDK_ROOT to the actual extracted SDK directory (the directory containing include and lib), then run:

```bat
set "SDK_ROOT=D:\PortableSDK\SDK"
cl /nologo /W4 /MD /O2 /TC main.c /I"%SDK_ROOT%\include" /link /LIBPATH:"%SDK_ROOT%\lib" zlibstatic.lib /OUT:zlib-smoke.exe
zlib-smoke.exe
dumpbin /DEPENDENTS zlib-smoke.exe
```

The program prints the header version and version returned by the linked library. Compare the results; the observed header version in the original archive is 1.3.1. Use the supported Visual C++ runtime and a compatible compiler and Windows SDK.

This example is not a claim of full SDK-wide runtime or dependency closure. See [compatibility guidance](../../docs/COMPATIBILITY.md) before using other components.
