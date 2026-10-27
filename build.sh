#!/bin/sh
if [ "$1" = "debug" ]; then
  clang -g -std=c23 -march=native -O0 -Wall -Wextra -Wpedantic -flto=thin -o live-notify live-notify.c -lcurl -lsystemd
  clang -g -std=c23 -march=native -O0 -Wall -Wextra -Wpedantic -flto=thin -o setup-config setup-config.c
  clang -g -std=c23 -march=native -O0 -Wall -Wextra -Wpedantic -flto=thin -o apply-config apply-config.c
elif [ "$1" = "asan" ]; then
  clang -g -std=c23 -march=native -O3 -fsanitize=address -Wall -Wextra -Wpedantic -flto=thin -o live-notify live-notify.c -lcurl -lsystemd
  clang -g -std=c23 -march=native -O3 -fsanitize=address -Wall -Wextra -Wpedantic -flto=thin -o setup-config setup-config.c
  clang -g -std=c23 -march=native -O3 -fsanitize=address -Wall -Wextra -Wpedantic -flto=thin -o apply-config apply-config.c
else
  clang -std=c23 -march=native -O3 -Wall -Wextra -Wpedantic -flto=thin -o live-notify live-notify.c -lcurl -lsystemd
  clang -std=c23 -march=native -O3 -Wall -Wextra -Wpedantic -flto=thin -o setup-config setup-config.c
  clang -std=c23 -march=native -O3 -Wall -Wextra -Wpedantic -flto=thin -o apply-config apply-config.c
fi
