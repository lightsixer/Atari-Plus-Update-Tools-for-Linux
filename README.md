# Atari+ Firmware Update Tools for Linux

This is the public binary releases repository for the custom Atari+ firmware update tools for Linux and x86-64.  These tools allow users of these operating systems to update their Atari+ game consoles with the latest firmware.  This software is designed to install identical firmware to that provided by the available Windows update tools without requiring a Windows computer.  The software will also backup and restore any user save data (High Score Cart, SaveKey) during the update procedure.  These save data features will still need to be re-enabled after the update.

**Other Versions:**

[Atari+ Firmware Update Tool for macOS](https://github.com/lightsixer/Atari-Plus-Update-Tools-for-macOS)

[Atari+ Firmware Custom Update Tool for Windows](https://github.com/lightsixer/Atari-Plus-Update-Tools-for-Windows)

You can read this software's license terms [HERE](https://github.com/lightsixer/Atari-Plus-Update-Tools-for-Linux?tab=License-1-ov-file)

**DISCLAIMER:** *This software is considered beta and is experimental.  While effort has been made to ensure the software is reasonably correct, robust and responsive, it may still contain bugs or may not be fully hardened for all unanticipated issues and failures.  You assume some risk using this software to update your Atari+ console, including potential data loss or an inoperable console device.*

The Linux build of the Atari+ Update Tools is distributed as either a standalone AppImage executable for running on your Linux desktop, or as a Debian-based custom Live USB .ISO image which can be written to a thumb drive and booted from most x86-64 hardware.  The AppImage build comes in three flavors, one each for the Atari 2600+, Atari 7800+ and the Atari 2600+ Pac-Man Edition.  The Live USB image includes all three of these variants and a simple menu to select the appropriate one for your device.

## Table of Contents
* [Jump to AppImage Notes](#appimage-releases-for-desktop-linux-distros)
* [Jump to Live USB ISO Notes](#live-usb)
* [Jump to 2600+ Update Instructions](#updating-the-atari-2600)
* [Jump to 7800+ Update Instructions](#updating-the-atari-7800)
* [Jump to 2600+ Pac-Man Edition Update Instructions](#updating-the-atari-2600-pac-man-edition)

## AppImage releases for desktop Linux distros ##

For most Linux users the tool is distributed as a set of AppImage packaged executables.  These are simple to use and require no installation.  The application has minimal dependencies, requiring only GTK 3.0, libusb and fuse3 (for AppImage support).  Generally you should **NOT** need to install these packages, as they are included by default in the majority of current distros.  

These packages have been tested to launch and run on recent versions of Fedora, Debian and Ubuntu.  They should run successfully on any reasonably current popular distro releases, but your experience may vary.

### One-time udev rule setup for Linux: ###

In Linux you will need to setup udev rules to enable user space access to the specific USB devices found in Atari+ consoles.  This is so that you do not need to run the installer with elevated privileges (which is not recommended or supported).  The release artifacts include a file called *linux_udev_setup.zip* which needs to be extracted on your local system.  The zip archive contains a rules file and a simple install script.  You will need sudo access to your system and will need to run the script or execute the same commands to install the udev rule.  With these commands you won't need to reboot for the new rules to take effect.

```
unzip linux_udev_setup.zip

cd udev_setup

chmod +x udev_install.sh

./udev_install.sh
```

The intent of this script is to install a rules file under */etc/udev/rules.d/* and activate it.  You only need to perform this step once and it will continue to be effective for future runs or releases of the software.  The script is known to work on Fedora and Ubuntu-based systems.  It should work on other distros as well, but you may need to tweak for your specific distro.

### Installing and Running the AppImage ###

AppImage is a portable software distribution format for Linux.  There is no installation required.  Simply download the .AppImage bundle, mark it as executable, and run it.  Download the latest version of the tool for your specific console (2600+, 7800+, 2600+ Pac-Man Edition) from the releases page.

The file must be marked as executable.  Often you can right-click in your distro's Files app and change the executable status by a checkbox in the properties window.  You can also run a simple command like so:

*(Example - change the file name to match your download .AppImage)*

`chmod +x Atari_7800+_Update_Tool_2.0.1.6-r1-x86_64.AppImage`

Then just run the .AppImage file from its download directory like any other command or application.


## Performing firmware updates with the Atari+ Update Tool for Linux ##

Similar to the Windows procedure, the firmware update process on Linux occurs in two steps: updating the cartridge Dumper, and updating the Emulator.  You will need to power the device on and off during this process using specific button or switch combinations.  

You will need a good USB cable to successfully perform the firmware update of your Atari+ console.  Some cables are better than others, and some cables may work for one part of the process but not the other.  Good quality braided shielded USB cables are available inexpensively from multiple sources.

**NOTE:** *The update tool software uses USB hotplug detection and will let you know when it sees your device via messages, UI color changes, and enabling the Update button.  If you are following the correct procedure but the software is not seeing your device, suspect the USB cable and try a different one.*

**NOTE:** *This software only performs firmware updates in a fixed sequence (Dumper, then Emulator/System).  However, prior to updating the Dumper firmware you may follow the procedure described below to connect the emulator System in order to test detection with your USB cable.  The messages view will indicate if the System device is visible and detected, but you still won't be able to update the System firmware until you perform the Dumper update first.  In some cases even though the device is detected the update may still subsequently fail with some cables if they are not suitable.*

Connect your Atari+ console to your computer via USB, ensuring the USB cable is fully inserted at both ends for good contact.  Run the executable .AppImage appropriate for your device and follow the procedure for your specific console version.

---

### Updating the Atari 2600+ ###

You will see a screen instructing you how to connect the Dumper for updating.

![Connect Dumper Screen](img/screen-2600-01.jpg)

**Make sure the TV Type switch is set to B&W.**  Hold down the *Select* switch and flip the *Power* switch on.  Continue holding the *Select* switch (for about 3-5 seconds) until the UI detects the Dumper device.  You will see updated messages and the Notification bar will turn green.  The Update button will also now be enabled.  You can now release the *Select* switch.  If the software does not detect your console, check the USB connection, cable, or ensure you followed the previous udev setup process for Linux.

![Console Dumper Connect](img/console-2600-01.jpg)

Connection success:

![Dumper Connected Screen](img/screen-2600-02.jpg)

To update the Dumper, click the green Update button.  The process only takes a few seconds and you should see visible progress via the green progress bar.  Upon successful Dumper update a popup will instruct you to Power off the console.  Turn off your console now.

![Dumper Success - Power Off Console](img/screen-2600-03.jpg)

The Notification bar will turn Yellow and the Update button will again be disabled.  Similar to the initial screen for updating the Dumper, you will now see a screen instructing you how to connect the main System for updating the Emulator.

![Connect System Screen](img/screen-2600-04.jpg)

**Now change the TV Type switch to Color.**  Hold down the *Reset* switch and flip the *Power* switch on.  Continue holding the *Reset* switch (for about 3-5 seconds) until the UI detects the System device.  You will see updated messages and the Notification bar will turn green.  The Update button will again be enabled.  You can now release the *Reset* switch.  If the software does not detect your console, check the USB cable or try a different one.  

![Console System Connect](img/console-2600-02.jpg)

Connection success:

![System Connected Screen](img/screen-2600-05.jpg)

To update the System, click the green Update button.  The process will take a minute or two, and you will see activity output in the messages view and progress via the green progress bar.  Upon successful System update the Notification bar will turn green with a success message.  At this point the firmware upgrade is complete.  You may power off and disconnect the device.

![System Success Screen](img/screen-2600-06.jpg)

The Update button becomes a blue "Update Again" button.  Generally you may now simply exit the program, by Ctrl-X, Ctrl-Q, or using whatever window close decoration is provided by your desktop environment.  The application is designed to actively prevent you from closing it during critical firmware write operations, but should be responsive to exit signals otherwise.

The "Update Again" button may also appear if the update procedure fails for some reason, and you should see error text in the messages view and a red Notification bar indicating a failure.

---

### Updating the Atari 7800+ ###

You will see a screen instructing you how to connect the Dumper for updating.

![Connect Dumper Screen](img/screen-7800-01.jpg)

Hold down the *Select* button and press the *Power* button.  Continue holding the *Select* button (for about 3-5 seconds) until the UI detects the Dumper device.  You will see updated messages and the Notification bar will turn green.  The Update button will also now be enabled.  You can now release the *Select* button.  If the software does not detect your console, check the USB connection, cable, or ensure you followed the previous udev setup process for Linux.

![Console Dumper Connect](img/console-7800-01.jpg)

Connection success:

![Dumper Connected Screen](img/screen-7800-02.jpg)

To update the Dumper, click the green Update button.  The process only takes a few seconds and you should see visible progress via the green progress bar.  Upon successful Dumper update a popup will instruct you to Power off the console.  Turn off your console now.

![Dumper Success - Power Off Console](img/screen-7800-03.jpg)

The Notification bar will turn Yellow and the Update button will again be disabled.  Similar to the initial screen for updating the Dumper, you will now see a screen instructing you how to connect the main System for updating the Emulator.

![Connect System Screen](img/screen-7800-04.jpg)

Hold down the *Reset* button and press the *Power* button.  Continue holding the *Reset* button (for about 3-5 seconds) until the UI detects the System device.  You will see updated messages and the Notification bar will turn green.  The Update button will again be enabled.  You can now release the *Reset* button.  If the software does not detect your console, check the USB cable or try a different one.  

![Console System Connect](img/console-7800-02.jpg)

Connection success:

![System Connected Screen](img/screen-7800-05.jpg)

To update the System, click the green Update button.  The process will take a minute or two, and you will see activity output in the messages view and progress via the green progress bar.  Upon successful System update the Notification bar will turn green with a success message.  At this point the firmware upgrade is complete.  You may power off and disconnect the device.

![System Success Screen](img/screen-7800-06.jpg)

The Update button becomes a blue "Update Again" button.  Generally you may now simply exit the program, by Ctrl-X, Ctrl-Q, or using whatever window close decoration is provided by your desktop environment.  The application is designed to actively prevent you from closing it during critical firmware write operations, but should be responsive to exit signals otherwise.

The "Update Again" button may also appear if the update procedure fails for some reason, and you should see error text in the messages view and a red Notification bar indicating a failure.

---

### Updating the Atari 2600+ Pac-Man Edition ###

You will see a screen instructing you how to connect the Dumper for updating.

![Connect Dumper Screen](img/screen-PME-01.jpg)

**Make sure the TV Type switch is set to B&W.**  Hold down the *Select* switch and flip the *Power* switch on.  Continue holding the *Select* switch (for about 3-5 seconds) until the UI detects the Dumper device.  You will see updated messages and the Notification bar will turn green.  The Update button will also now be enabled.  You can now release the *Select* switch.  If the software does not detect your console, check the USB connection, cable, or ensure you followed the previous udev setup process for Linux.

![Console Dumper Connect](img/console-PME-01.jpg)

Connection success:

![Dumper Connected Screen](img/screen-PME-02.jpg)

To update the Dumper, click the green Update button.  The process only takes a few seconds and you should see visible progress via the green progress bar.  Upon successful Dumper update a popup will instruct you to Power off the console.  Turn off your console now.

![Dumper Success - Power Off Console](img/screen-PME-03.jpg)

The Notification bar will turn Yellow and the Update button will again be disabled.  Similar to the initial screen for updating the Dumper, you will now see a screen instructing you how to connect the main System for updating the Emulator.

![Connect System Screen](img/screen-PME-04.jpg)

**Now change the TV Type switch to Color.**  Hold down the *Reset* switch and flip the *Power* switch on.  Continue holding the *Reset* switch (for about 3-5 seconds) until the UI detects the System device.  You will see updated messages and the Notification bar will turn green.  The Update button will again be enabled.  You can now release the *Reset* switch.  If the software does not detect your console, check the USB cable or try a different one.  

![Console System Connect](img/console-PME-02.jpg)

Connection success:

![System Connected Screen](img/screen-PME-05.jpg)

To update the System, click the green Update button.  The process will take a minute or two, and you will see activity output in the messages view and progress via the green progress bar.  Upon successful System update the Notification bar will turn green with a success message.  At this point the firmware upgrade is complete.  You may power off and disconnect the device.

![System Success Screen](img/screen-PME-06.jpg)

The Update button becomes a blue "Update Again" button.  Generally you may now simply exit the program, by Ctrl-X, Ctrl-Q, or using whatever window close decoration is provided by your desktop environment.  The application is designed to actively prevent you from closing it during critical firmware write operations, but should be responsive to exit signals otherwise.

The "Update Again" button may also appear if the update procedure fails for some reason, and you should see error text in the messages view and a red Notification bar indicating a failure.

---

## Live USB ##

As an alternative to using the AppImage, you can get the Linux update tools bundle as an all-in-one bootable Live USB image.  This image can be written to a cheap USB thumb drive and booted from most x86-64 hardware, including older Intel Mac hardware.  You will need to determine how to access the boot menu of your specific computer, which often involves tapping a key like Esc, F9 or F12 (or the Option key on Intel Macs) while the computer is initially powering on.

**WARNING:**  *Newer laptops that run Windows 11 frequently come with SecureBoot enabled.  It is not recommended to disable SecureBoot, but you may have to modify a setting in your UEFI BIOS to enable the Microsoft 3rd Party CA in order to allow the Live USB image to boot (consult the help and documentation for your specific machine).  The Live USB image is UEFI compatible and has a valid signature.  However on some machines altering these settings MAY force you to provide a BitLocker 48-digit recovery key to get back into Windows.  You will need a phone or separate computer to access your recover key from Microsoft.  More info at the following link*

[Find your BitLocker recovery key](https://support.microsoft.com/en-us/windows/security/encryption/find-your-bitlocker-recovery-key)

*It may be more prudent to gather your recovery key from the local system BEFORE making any BIOS configuration changes, such as with the following commands:*

**Cmd:**
`manage-bde -protectors -get C:`

**PowerShell:**
`(Get-BitLockerVolume -MountPoint "C:").KeyProtector | Where-Object {$_.KeyProtectorType -eq 'RecoveryPassword'} | Select-Object -ExpandProperty RecoveryPassword`

If you want to ensure the key is saved safely in the cloud before changing BIOS settings:
- Open the Start menu and type Manage BitLocker.
- Click Back up your recovery key.
- Choose Save to your Microsoft account or Save to a file (on a USB drive).

### Creating a Live USB ###

You can download the Live USB .iso image from the Releases page to make a fully bootable thumb drive that contains all of these tools already bundled, for use on almost any x86-64 hardware that can boot from USB.

You will need a small USB thumb drive and a free software tool to write the .ISO image to the drive.  A USB 3.0 drive is recommended.  It doesn't need to be particularly large, but at this point a 32GB device is considered small if purchasing new.  

**WARNING:** *Please be aware that all data on the thumb drive will be lost by writing the Live USB image to it.*

Please consult the following link for recommended software and instructions to write the image to your thumb drive:

[balena Etcher](https://etcher.balena.io/)

If you are familiar with this procedure you may of course use the image writing tool of your choice.


### Using the Live USB ###

The Live USB is a custom Debian-based build of a live system designed for booting from a USB thumb drive.  It has hybrid BIOS/EUFI and SecureBoot support, and comes pre-bundled with all versions of the Atari+ Update Tool.  This makes it an alternative option for both Windows and Linux users on PC x86-64 hardware without having to install anything to your local system.

The available tools work the same way as described in [Performing Atari+ Firmware Updates](https://github.com/lightsixer/Atari-Plus-Update-Tools-for-Linux/blob/main/README.md#performing-firmware-updates-with-the-atari-update-tool-for-linux)

When you successfully boot from the Live USB system you will see a custom GRUB bootloader screen with the Atari logo.  The full Live USB desktop should boot within a few seconds.

![Live USB Bootloader](img/live-01.jpg)

Once booted the desktop is a stripped down experience featuring a simple launch menu.  Select the type of console your are trying to update.

![Live USB Menu](img/live-02.jpg)

Your selection will launch one of the Linux builds of the Atari+ Firmware Update Tool.  This is the same software and follows the same procedure as described above.  

![Live USB Tool](img/live-03.jpg)

**NOTE:** *Unless the app is busy updating firmware, you can always exit a version of the tool and return to the selection menu by using key combos Ctrl-X or Ctrl-Q*


---

*Images and text Copyright &copy; 2026 by lightsixer.*

*Atari&reg; and the Atari logo are trademarks of Atari Interactive, Inc.*

*Pac-Man&reg; and the Pac-Man logo are trademarks of Bandai Namco Entertainment Inc.*

*All other trademarks are the property of their respective owners.*


