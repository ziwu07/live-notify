#!/bin/sh
if [ "$1" = "debug" ]; then
  clang -g -std=c23 -march=native $CFLAGS $LDFLAGS -O0 -Wall -Wextra -Wpedantic -flto=thin -o live-notify live-notify.c -lcurl -lsystemd
  clang -g -std=c23 -march=native $CFLAGS $LDFLAGS -O0 -Wall -Wextra -Wpedantic -flto=thin -o live-notify-config-setup live-notify-config-setup.c
  clang -g -std=c23 -march=native $CFLAGS $LDFLAGS -O0 -Wall -Wextra -Wpedantic -flto=thin -o live-notify-config-apply live-notify-config-apply.c
elif [ "$1" = "asan" ]; then
  clang -g -std=c23 -march=native -O3 $CFLAGS $LDFLAGS -fsanitize=address -Wall -Wextra -Wpedantic -flto=thin -o live-notify live-notify.c -lcurl -lsystemd
  clang -g -std=c23 -march=native -O3 $CFLAGS $LDFLAGS -fsanitize=address -Wall -Wextra -Wpedantic -flto=thin -o live-notify-config-setup live-notify-config-setup.c
  clang -g -std=c23 -march=native -O3 $CFLAGS $LDFLAGS -fsanitize=address -Wall -Wextra -Wpedantic -flto=thin -o live-notify-config-apply live-notify-config-apply.c
else
  clang -std=c23 -march=native -O3 $CFLAGS $LDFLAGS -Wall -Wextra -Wpedantic -flto=thin -o live-notify live-notify.c -lcurl -lsystemd
  clang -std=c23 -march=native -O3 $CFLAGS $LDFLAGS -Wall -Wextra -Wpedantic -flto=thin -o live-notify-config-setup live-notify-config-setup.c
  clang -std=c23 -march=native -O3 $CFLAGS $LDFLAGS -Wall -Wextra -Wpedantic -flto=thin -o live-notify-config-apply live-notify-config-apply.c
fi
