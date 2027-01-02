# NX4832K035 – TGIF 3.5" Nextion screen for Pi-Star

The TGIF Network screen package for the 3.5" Nextion display (NX4832K035) on a
Pi-Star hotspot. It works on **Pi-Star 3, 4 and 5**. The package installs in
`/home/pi-star/TGIFSpot`.

## Pi-Star 5: change three settings first

Pi-Star 5 is beta software; install on it at your own risk. Pi-Star 3/4 need
none of these. On the dashboard:

1. **Updates tab:** turn off **Daily Updates** (the first setting at the top).
2. **Admin → Security → SSH:** set it to **Keys or Password**, or your SSH
   password is refused.
3. **Admin → Expert Editor → MMDVM-Display → MMDVM-Display.ini:** in the
   `[Nextion]` section change `Speed=9600` to `Speed=115200`, save, and restart
   the hotspot. At 9600 the screen shows only *Pi-Star MCP* in MyID.

## Install or update (one line)

1. Log in to the hotspot with SSH (PuTTY, or on the dashboard:
   Configuration → Expert → SSH Access).
2. Paste this **one line** and press Enter:

```
wget -O /tmp/tgif-install.sh https://raw.githubusercontent.com/TGIF-Network/Scripts/main/tgif-install.sh && sudo sh /tmp/tgif-install.sh
```

3. Answer the questions. At the end it asks **Load it now? (y/n)**. Answer `y`
   to load the new screen. The hotspot restarts by itself when it is done.

The same line installs on a new hotspot and brings an old one up to date,
including one that still has the older EA7KDO screen.

### What the installer does

1. Brings `/home/pi-star/Scripts` up to the newest Scripts release. Changes you
   made to those scripts by hand are put aside (`git stash`), not lost.
2. **Pi-Star 5 only:** asks **Install the NetLock gateway now? (y/n)**. It's
   optional, and the default is `n`. With it, the DMR network you're on shows on
   the screen's top line.
3. **Pi-Star 5 only:** installs WB3IHY's screen support.
4. Installs WB3IHY's screen loader and tests the screen, changing nothing.
5. Installs the newest screen package in `/home/pi-star/TGIFSpot`. Your
   profiles, passwords and colours are kept.
6. Asks **Load it now? (y/n)** and loads the new screen.

It stops at the first step that fails and says why.

### Other screens

Add the model at the end of the same line:

| Screen | Add to the end of the line |
|--------|----------------------------|
| 7" NX8048P070 | `NX8048P070` |
| 7" NX8048K070 | `NX8048K070` |
| 2.4" NX3224K024 (Pi-Star 3/4 only) | `NX3224K024` |

For example:

```
wget -O /tmp/tgif-install.sh https://raw.githubusercontent.com/TGIF-Network/Scripts/main/tgif-install.sh && sudo sh /tmp/tgif-install.sh NX8048P070
```

## Later updates from the screen

Once installed, update from the screen's **Flash** page:

1. Press **Upgrade** (Git Copy). It downloads the newest release into
   `/home/pi-star/TGIFSpot`.
2. Press **Flash** to load it onto the screen.

The release you have is shown on the Flash page (from `TGIFSpot/tag.txt`).

## Coming from the old screen: re-type your profiles

After moving from an older 3.5" screen, re-type the **password and port** in
each of your six profiles on the Profile page. The password field was made one
character longer to fit the TGIF Prime password, which made the port field one
character shorter.

## Files

| Where | What |
|-------|------|
| `/home/pi-star/TGIFSpot` | The screen package: scripts, settings and the `.tft` |
| `/home/pi-star/TGIFSpot.prev` | The package before the last update |
| `/home/pi-star/TGIFSpot/profiles` | Your profiles and passwords (never published or overwritten) |
| `/home/pi-star/Scripts` | TGIF tools, including `gitcopy.sh` and `update.sh` ([TGIF-Network/Scripts](https://github.com/TGIF-Network/Scripts)) |
| `/home/pi-star/gc.log` | Log of the last Upgrade |
| `/tmp/flash5.log` | Log of the last screen load (until the next restart) |

## Help

Post on the TGIF forum at <https://tgifnetwork.createaforum.com>.

VE3RD, with the screen loader and Pi-Star 5 support by WB3IHY. Based on the
original screen by EA7KDO.
