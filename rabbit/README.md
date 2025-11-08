# vendor/rabbit

# Vendor Rabbit

This repository contains the **Rabbit vendor layer** for AOSP/AAOS builds.  
It provides:
- A custom **Launcher** (`Launcher-rabbit`)
- A **SystemUI overlay** (`SystemUIOverlay`)
- Vendor-specific configs (privapp permissions, sysconfig, overlays)

---

## Repository Structure

vendor/rabbit/

build/

common.mk # Vendor hook for products

proprietary/etc/permissions/ # Priv-app allowlists

proprietary/etc/sysconfig/ # Sysconfig XMLs

overlays/SystemUIOverlay/ # RRO for SystemUI

package/app/launcher/ # Custom launcher (source or prebuilt)


---

## Hook into Your Working Product

Edit the product makefile that defines:

```make
PRODUCT_NAME := sdk_car_x86_64

This file is typically located at:

device/generic/car/sdk_car_x86_64.mk

Add the following line near the end:

# Pull in Rabbit vendor content (apps, overlays, XMLs)
include vendor/rabbit/build/common.mk


Syncing with Repo (Team Setup)

To make sure everyone gets this vendor automatically during repo sync, add a local manifest entry.

Create .repo/local_manifests/rabbit.xml:

<manifest>
  <remote name="github"
          fetch="https://github.com/polestar/" />

  <project path="vendor/rabbit"
           name="conx-polestar-vendor"
           remote="github"
           revision="main" />
</manifest>


Then run:

repo sync vendor/rabbit -j8


This will clone the repo into vendor/rabbit for every developer and CI build.


Build Instructions

# Setup build environment
source build/envsetup.sh

# Lunch the AAOS emulator target with Rabbit vendor
lunch sdk_car_x86_64-trunk_staging-userdebug

# Build only the vendor image
m vendorimage -j"$(nproc)"


Run on Emulator

Start the emulator (first run should wipe data):

emulator -wipe-data


Verify Vendor Contents

On a running system:

# Verify launcher is in /vendor/priv-app
adb shell ls /vendor/priv-app | grep -i Launcher || true

# Verify package is installed
adb shell pm list packages | grep com.polestar.launcher

# Verify overlay is applied
adb shell cmd overlay list | grep SystemUIOverlay


If multiple launchers exist, set Rabbit as the default HOME:

adb shell cmd role add-role-holder android.app.role.HOME com.polestar.launcher


Notes

Keep PRODUCT_SOONG_NAMESPACES += vendor/rabbit in build/common.mk so Soong discovers modules.

All Rabbit modules are tagged with vendor: true so they land on /vendor.

Use privileged: true for system-level apps (like the launcher).

