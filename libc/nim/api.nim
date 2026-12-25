import futhark

# Автоматически генерирует libc/nim/api_bindings.nim из libc/api.h:
# все функции API доступны в Nim без ручного объявления каждой из них.
importc:
  outputPath "libc/nim/api_bindings.nim"
  compilerArg "-ffreestanding"
  path "../"
  "api.h"
