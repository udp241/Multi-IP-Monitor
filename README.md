# Multi-IP Monitor

Live ICMP ping and TCP port monitor for an IP range in the Windows and Linux console. Give it a subnet or range and watch hosts go up and down in real time.

## Usage

```
cidr [range] [-p port] [-i seconds] [-t ms] [-a]
```

| Option | Description | Default |
|---|---|---|
| `range` | `192.168.1.0/24`, `10.0.0.1-10.0.0.50`, `10.0.0.1-50`, or a single IP | asks for one |
| `-p <port>` | TCP connect check on this port instead of ICMP ping | ping |
| `-i <sec>` | Seconds between checks per host | `4` |
| `-t <ms>` | Timeout per check | `1000` |
| `-a` | Only show hosts that are up | off |

Run it with no arguments and it prompts for the range and port. Press ESC or `q` to quit.

```
cidr 192.168.1.0/24
cidr 10.0.0.0/24 -p 22
cidr 10.0.0.1-50 -a -i 2
```

```
  [*] Rhino's Multi-IP Monitor v2.1 [*]
  192.168.1.0/24  |  254 hosts  |  ICMP ping  |  every 4s  |  ESC to quit
  Online: 6   Offline: 248   00:01:12

  [ONLINE]  192.168.1.1        <1ms    [OFFLINE] 192.168.1.65       ----
  [OFFLINE] 192.168.1.2        ----    [OFFLINE] 192.168.1.66       ----
  [ONLINE]  192.168.1.3         4ms    [ONLINE]  192.168.1.67        2ms
  ...
```

Latency shows green under 50 ms, yellow under 150 ms, orange above that.

## Notes

v2.0 combined ICMP and TCP into one binary (`-p <port>` for TCP), switched to an in-place alternate screen buffer so it doesn't flicker, and replaced thread-per-IP with a 256-worker pool so a full /20 (4094 hosts) works fine.

ICMP status ignores "host unreachable" replies from routers and reads RTT directly from the reply. ESC is read from the console window only, `/31` and `/32` work, and columns resize to fit the terminal width.

## Build

`make` on Linux, `mingw32-make` on Windows. Or by hand:

Linux:
```
gcc cidr.c -o cidr -O2 -s -pthread
```

MinGW:
```
windres cidr.rc -O coff -o cidr.res
gcc cidr.c cidr.res -o cidr.exe -O2 -s -static -liphlpapi -lws2_32
```

Visual Studio (x64 Native Tools Command Prompt):
```
rc cidr.rc
cl /O2 cidr.c cidr.res /Fe:cidr.exe
```

CMake:
```
cmake -B build
cmake --build build --config Release
```

If Linux won't let a normal user open an ICMP socket, run it with `sudo` or grant it once with `sudo setcap cap_net_raw+ep cidr`. TCP mode (`-p`) never needs it.

In a VirtualBox VM, use a bridged adapter for large ranges since NAT mode is slow with pings and mixes up replies.

Only monitor networks you own or are allowed to test.

Discord: https://discord.gg/icmp
Telegram: https://t.me/ncahq
