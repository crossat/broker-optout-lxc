# Broker opt-out LXC

A personal [Proxmox VE Helper Scripts](https://community-scripts.org/scripts) style installer for [fuck-data-brokers](https://github.com/gary23w/f-ck_data_brokers).

It is **not** in the official catalog. The container is created by the [community-scripts engine](https://github.com/community-scripts/core). This repo only supplies the two app scripts.

The install does **not** ask for your name, email, or mail password, and it does **not** send any letters.

## Install

On the Proxmox VE host, as root:

```bash
COMMUNITY_SCRIPTS_URL=https://raw.githubusercontent.com/crossat/broker-optout-lxc/main \
  bash -c "$(curl -fsSL https://raw.githubusercontent.com/crossat/broker-optout-lxc/main/ct/broker-optout.sh)"
```

Default container: Debian 13, 1 core, 512 MB RAM, 4 GB disk, unprivileged.

Skip the menu:

```bash
mode=default \
COMMUNITY_SCRIPTS_URL=https://raw.githubusercontent.com/crossat/broker-optout-lxc/main \
  bash -c "$(curl -fsSL https://raw.githubusercontent.com/crossat/broker-optout-lxc/main/ct/broker-optout.sh)"
```

## After it finishes

Open the container console and run:

```bash
fdb
```

That asks for your name, email, and jurisdiction. State is stored in `/var/lib/fdb`.

Write the first batch and send it yourself before turning on SMTP:

```bash
fdb letters
```

## Update

Inside the container:

```bash
update
```

That reinstalls the latest `fuck-data-brokers` package. It does not touch `/var/lib/fdb`.

## Layout

| File | Runs where | What it does |
| --- | --- | --- |
| `ct/broker-optout.sh` | Proxmox host | Declares the container and the update function |
| `install/broker-optout-install.sh` | Inside the new container | Installs Python, the package, and the `fdb` command |
