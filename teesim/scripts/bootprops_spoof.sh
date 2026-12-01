#!/system/bin/sh
# Bootloader & Verified Boot Props — Native ROM integration (tanpa module)
RP="/system_ext/bin/resetprop"
[ -x "$RP" ] || exit 1

MODE="${1:-early}"
SLOT="$("$RP" ro.boot.slot_suffix 2>/dev/null || true)"

set_if_diff() {
    _cur="$("$RP" "$1" 2>/dev/null)"
    [ -z "$_cur" ] || [ "$_cur" = "$2" ] || "$RP" -n "$1" "$2"
}

set_force() {
    _cur="$("$RP" "$1" 2>/dev/null)"
    [ "$_cur" = "$2" ] || "$RP" -n "$1" "$2"
}

del_if_exist() {
    [ -n "$("$RP" "$1" 2>/dev/null)" ] && "$RP" --delete "$1"
}

if [ "$MODE" = "early" ]; then
    set_force ro.boot.verifiedbootstate green
    set_force vendor.boot.verifiedbootstate green
    set_force ro.boot.vbmeta.device_state locked
    set_force vendor.boot.vbmeta.device_state locked
    set_force ro.boot.flash.locked 1
    set_force ro.secureboot.lockstate locked
    set_force ro.boot.veritymode enforcing
    set_if_diff vendor.boot.veritymode enforcing
    set_if_diff ro.boot.veritymode.managed yes

    set_force ro.boot.vbmeta.hash_alg sha256
    set_force ro.boot.vbmeta.avb_version 1.0
    set_force ro.boot.vbmeta.invalidate_on_error yes
    for blk in "/dev/block/by-name/vbmeta${SLOT}" /dev/block/by-name/vbmeta /dev/block/by-name/vbmeta_a /dev/block/bootdevice/by-name/vbmeta; do
        if [ -e "$blk" ]; then
            VSIZE=$(blockdev --getsize64 "$blk" 2>/dev/null)
            [ -n "$VSIZE" ] && set_force ro.boot.vbmeta.size "$VSIZE"
            break
        fi
    done

    set_force ro.crypto.state encrypted
    set_force ro.debuggable 0
    set_force ro.force.debuggable 0
    set_force ro.secure 1
    set_force ro.adb.secure 1
    set_force ro.boot.selinux enforcing
    del_if_exist ro.build.selinux
    del_if_exist ro.boot.verifiedbooterror
    del_if_exist ro.boot.verifyerrorpart

    for P in ro.boot.mode ro.bootmode ro.boot.bootmode vendor.boot.mode vendor.boot.bootmode; do
        case "$("$RP" "$P" 2>/dev/null)" in
            *recovery*) "$RP" -n "$P" unknown ;;
        esac
    done

    for P in $("$RP" 2>/dev/null | grep -oE 'ro\.[a-zA-Z0-9._-]*build\.tags'); do
        set_if_diff "$P" release-keys
    done
    for P in $("$RP" 2>/dev/null | grep -oE 'ro\.[a-zA-Z0-9._-]*build\.type'); do
        set_if_diff "$P" user
    done

    "$RP" -n -p persist.log.tag.TEESimulator S 2>/dev/null

elif [ "$MODE" = "late" ]; then
    set_force ro.boot.verifiedbootstate green
    set_force vendor.boot.verifiedbootstate green
    set_force ro.boot.vbmeta.device_state locked
    set_force vendor.boot.vbmeta.device_state locked
    set_force ro.boot.flash.locked 1
    set_force ro.secureboot.lockstate locked
    set_force ro.boot.veritymode enforcing
    set_if_diff vendor.boot.veritymode enforcing
    set_if_diff sys.oem_unlock_allowed 0
    set_if_diff service.adb.root 0
    set_force ro.debuggable 0
    set_force ro.secure 1
    set_force ro.adb.secure 1

    DIG=$("$RP" ro.boot.vbmeta.digest 2>/dev/null | tr 'A-F' 'a-f' | tr -d ' \t\r\n')
    case "$DIG" in
        ''|*[!0-9a-f]*|0000000000000000000000000000000000000000000000000000000000000000)
            for blk in "/dev/block/by-name/vbmeta${SLOT}" /dev/block/by-name/vbmeta /dev/block/by-name/vbmeta_a /dev/block/bootdevice/by-name/vbmeta; do
                if [ -e "$blk" ]; then
                    CALC=$(dd if="$blk" bs=4096 count=16 2>/dev/null | sha256sum 2>/dev/null | cut -d' ' -f1 | tr -d ' \t\r\n')
                    [ "${#CALC}" -eq 64 ] && "$RP" -n ro.boot.vbmeta.digest "$CALC"
                    break
                fi
            done
            ;;
    esac
fi

exit 0
