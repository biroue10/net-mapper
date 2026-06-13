# net-mapper

A Bash script that scans the local network, lists all connected devices, and detects changes between runs. Built as part of my [syseng-journey](https://github.com/biroue10/syseng-journey) — a hands-on path from Service Desk to Junior Systems Administrator.

---

## What It Does

- Scans the local network using `nmap`
- Filters output to keep only IP addresses
- Compares each run against the previous one
- Reports new devices (`>`) and missing devices (`<`)

---

## Usage

```bash
git clone https://github.com/biroue10/net-mapper.git
cd net-mapper
chmod +x net-mapper.sh
./net-mapper.sh
```

> Edit `PLAGE` in the script to match your network range.

---

## Sample Output

**First run — no previous scan to compare:**
```
=============================
  COMPARAISON
=============================

=============================
  scanning en cours
=============================
Nmap scan report for 192.168.11.1
Nmap scan report for 192.168.11.103
```

**Second run — new device detected:**
```
=============================
  COMPARAISON
=============================

=============================
  scanning en cours
=============================
Nmap scan report for 192.168.11.1
Nmap scan report for 192.168.11.101
Nmap scan report for 192.168.11.103
1a2
> Nmap scan report for 192.168.11.101
```

`>` = new device appeared · `<` = device disappeared

---

## Requirements

```bash
sudo dnf install nmap -y
```

---

## Roadmap

- [ ] Hostname resolution next to IP
- [ ] Email alert on new device detection
- [ ] Cron scheduling — run every hour
- [ ] Timestamped change log

---

## Part of

[biroue10/syseng-journey](https://github.com/biroue10/syseng-journey) — documenting my path from Service Desk Analyst to Junior Systems Administrator.

Blog post: [Net-Mapper — Detect Every Device on Your Network](https://biroue10.github.io/posts/net-mapper/)
