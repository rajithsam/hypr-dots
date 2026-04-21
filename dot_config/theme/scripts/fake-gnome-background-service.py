#!/usr/bin/env python3
import dbus
import dbus.service
from dbus.mainloop.glib import DBusGMainLoop
from gi.repository import GLib
import subprocess
from urllib.parse import unquote

# This script fakes the GNOME background service to allow Nautilus and Loupe 
# to "Set as Background" without errors.

class BackgroundService(dbus.service.Object):
    def __init__(self):
        try:
            bus_name = dbus.service.BusName('org.gnome.SettingsDaemon.Background', bus=dbus.SessionBus())
            dbus.service.Object.__init__(self, bus_name, '/org/gnome/SettingsDaemon/Background')
            print("Successfully registered org.gnome.SettingsDaemon.Background")
        except dbus.exceptions.DBusException as e:
            print(f"Could not register service: {e}")
            exit(1)

    @dbus.service.method('org.gnome.SettingsDaemon.Background', in_signature='s')
    def SetWallpaper(self, uri):
        path = unquote(uri.replace('file://', ''))
        print(f"Setting wallpaper to: {path}")
        
        # Trigger awww
        subprocess.run(["awww", "img", path, "--transition-type", "grow", "--transition-fps", "60", "--transition-duration", "1"])
        
        # Update GSettings to keep state
        subprocess.run(["gsettings", "set", "org.gnome.desktop.background", "picture-uri", uri])
        subprocess.run(["gsettings", "set", "org.gnome.desktop.background", "picture-uri-dark", uri])

def main():
    DBusGMainLoop(set_as_default=True)
    service = BackgroundService()
    loop = GLib.MainLoop()
    loop.run()

if __name__ == '__main__':
    main()
