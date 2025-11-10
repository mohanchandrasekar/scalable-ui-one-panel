# CarLauncherNoCardsRRO

Runtime Resource Overlay (RRO) for **com.android.car.carlauncher** that:
- Removes Home cards (Media, etc.) by overriding `config_homeCardModuleClasses` to empty.
- Removes the embedded Maps TaskView by overlaying `layout/car_launcher.xml` **without** `@id/maps_card`.

## Add to product
```
PRODUCT_PACKAGES += CarLauncherNoCardsRRO
```

## Build & push
```
m CarLauncherNoCardsRRO
adb root && adb remount && adb sync
```

## Enable (user usually 10 on AAOS)
```
adb shell cmd overlay enable --user 10 vendor.rabbit.carlauncher.nocards.rro
adb shell pm clear com.android.car.carlauncher
```

## Verify
- CarLauncher shows no media card or maps pane.
- Combine with your **SystemUI OnePanel** overlay for a true single-pane experience.