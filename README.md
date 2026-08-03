# OrangeFox Recovery Device Tree

* **Device:** ZTE Nubia Z60 Ultra LV (`NX721J/cerro`)
* **Based Firmware:** MyOS14.5.20MR2_LV

## Working
- [x] Display
- [x] Touchscreen
- [x] Decryption
- [x] ADB / FastbootD / Sideload
- [x] MTP / OTG Storage
- [x] Backup / Restore
- [x] Format Data
- [x] Slot Switch
- [x] Haptics and Vibration
- [x] Flashlight

## How To Build

#### 1. Clone & Sync Source
```
mkdir -p ~/android/OrangeFox14
cd ~/android/OrangeFox14
git clone https://gitlab.com/OrangeFox/sync.git
cd sync
./orangefox_sync.sh --branch 14.1 --path ~/android/fox_14.1
```

#### 2. Clone Device-Tree

```
mkdir -p ~/android/fox_14.1/device/nubia
cd ~/android/fox_14.1/device/nubia
git clone https://github.com/delvoryx/android_device_nubia_cerro-recovery -b fox_14.1 cerro
```

#### 3. Build

```
cd ~/android/fox_14.1
source build/envsetup.sh
lunch twrp_cerro-ap2a-eng
mka adbd recoveryimage
```
