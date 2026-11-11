# Boot keyboards that leave Fn-lock to Linux (ASUS laptops and keyboards, Apple
# and Apple-style keyboards such as the Lofree Flow84) with media keys on the
# top row; Fn gives F1-F12. Set up already, by Omarchy or an administrator, it
# stays as it is. Apple Silicon is left alone: the omarchy-mac package owns its
# keyboard mode. So are T2 Macs (Apple 106b:1801/1802): their internal keyboard
# has a Touch Bar, not an F-row, and hid_apple's default mode (3, which resolves
# to 4 there) is the one that keeps Fn+arrows and Fn+Backspace; media keys
# first would take those away. Setup's last step builds the boot image, so none
# is built here.
modprobe_dir="${OMARCHY_MODPROBE_DIR:-/etc/modprobe.d}"
fn_option='^[[:space:]]*options[[:space:]]+(hid_apple[[:space:]].*fnmode|(hid_asus|asus_wmi)[[:space:]].*fnlock_default)='
if ! omarchy-hw-aarch64-apple && ! omarchy-hw-pci 106b:1801 106b:1802 &&
  ! grep -qsE "$fn_option" "$modprobe_dir"/*.conf; then
  omarchy-device-keyboard-toprow mediakeys --no-rebuild
fi
