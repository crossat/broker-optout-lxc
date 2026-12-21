# Broker opt-out LXC

A personal [Proxmox VE Helper Scripts](https://community-scripts.org/scripts) style installer for [f*ck_data_brokers](https://databrokers.dev/). Its [source code](https://github.com/gary23w/f-ck_data_brokers) is available on GitHub.

It is **not** in the official catalog. The container is created by the [community-scripts engine](https://github.com/community-scripts/core). This repo only supplies the two app scripts.

The install does **not** ask who you are, and it does **not** send any letters.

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

## Configure

There is no config file to write by hand. Open the container console and run:

```bash
fdb
```

The first time, choose **Set up or edit your details**. Run `fdb setup` later to change them. That is the only place your identity is stored.

You enter:

- **Name.** This is the signature on every letter.
- **Email.** The mailbox you will send from and check for replies.
- **Other emails brokers may already have.** Optional. Separate them with commas. These are for lookup, not for sending.
- **Whether this mailbox is new and only for these requests.** Optional. Useful with Hide My Email or another alias.
- **City, region, and country.** All optional. Leave them blank if you want.
- **Jurisdiction.** This picks which privacy law the letters quote (California, EU, UK, and so on).

The tool never asks for a street address, birthday, phone number, or photo ID, and it never puts those in a letter.

### Where it is saved

`fdb` sets `FDB_HOME=/var/lib/fdb` and then runs the program. Always use `fdb`. If you run `fuck-data-brokers` directly, it ignores that folder and writes to `/root/.fuck_data_brokers` instead.

| Path | What it holds |
| --- | --- |
| `/var/lib/fdb/state.json` | Your profile, the broker list, and every request |
| `/var/lib/fdb/outbox/` | Letters written but not yet marked sent |

Nothing is uploaded. Delete `/var/lib/fdb` and the history is gone, so back that folder up. `update` reinstalls the program and does not touch it.

## Send letters

Write the next 20 without giving the tool a password:

```bash
fdb letters
```

That builds a `send.html` page. Open it in a browser, send each letter from your own mail app, then tell the tool they went out:

```bash
fdb sent all
```

### Let the container send them

`fdb send` uses your own mailbox. It knows Gmail, Outlook, Yahoo, and iCloud. Turn on two-step sign-in and create an **app password** in that account. The tool asks for the app password when you send. It uses it for that run and does **not** save it in `state.json`.

For a schedule, keep the password in a root-only file, not in this repo and not in `/var/lib/fdb`:

```bash
install -m 600 /dev/null /etc/fdb.env
printf '%s\n' 'FDB_SMTP_PASS=your-app-password' > /etc/fdb.env
```

Then:

```bash
set -a
. /etc/fdb.env
set +a
fdb auto --send
```

`auto --send` refreshes the broker list, writes the next batch, sends it, and checks the inbox. It does not write to a broker it has already contacted.

Do one manual batch with `fdb letters` before you leave `auto --send` running.

## A second person

One folder is one person. Do not share `/var/lib/fdb`. Give the other person their own folder and send from their mailbox:

```bash
FDB_HOME=/var/lib/fdb-alex fdb setup
```

## Update

Inside the container:

```bash
update
```

That installs the latest `fuck-data-brokers` package. Your profile and request history stay in `/var/lib/fdb`.

## What is in this repo

| File | Runs where | What it does |
| --- | --- | --- |
| `ct/broker-optout.sh` | Proxmox host | Creates the container and defines `update` |
| `install/broker-optout-install.sh` | Inside the new container | Installs Python, the package, and the `fdb` command |
