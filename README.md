# Hidden Current

A flight through the neon skyline ends in a rooftop garden. Cherry blossoms hang over a pond where three signs cast their reflections.

![Hidden Current on Omarchy with a rooftop koi pond under cherry blossoms, theme notes in Omawrite, source in Neovim and a frame from the intro in mpv](preview.png)

## Install the theme

The standard theme includes the palette, a [1536 × 1024 wallpaper](backgrounds/1-hidden-current.png) and a [short film](backgrounds/intros/1-hidden-current.mp4). Back up any existing `hidden-current` theme before installing. Turn on background intros in Omarchy to see the film when switching themes.

```bash
omarchy theme install https://github.com/nismerf/omarchy-hidden-current-theme
```

## Show agent activity

The horns on the left glow violet. The hammer on the right lights up amber. The eye over the waterfall shines teal. Watch the reflections and the drifting petals.

[See all three signals lit together](activity.png). To try the optional signals, download the [complete edition](https://github.com/nismerf/omarchy-hidden-current-theme/releases/latest/download/hidden-current-complete.tar.gz) and unpack it somewhere permanent. A full Git clone also works. The registry installs the base theme separately.

Use Omarchy Shell with OWE, Quickshell, jq and util-linux. Review the scripts, select Hidden Current and run the following from the extracted folder. The first command installs the plugin once. The rest simulate three overlapping jobs.

```bash
bash enable-signals.sh
bash current-run violet sleep 24 &
bash current-run amber sleep 16 &
bash current-run teal sleep 8 &
wait
```

To show real activity, put the wrapper in front of the command your agent runs. For example, from a project with a test target, use `bash /path/to/current-run teal make test`. Replace the path with the output of `realpath ./current-run` from the extracted folder. Only wrapped jobs light the signals. [See the agent hook guide](HOOKS.md) for task runners and shared slots across themes.

Signals wait for `1-hidden-current.png` to settle. If they stay dark, check `omarchy-shell shell selectedBackground` and `owe status`. To disable them, run `omarchy-plugin-disable nismerf.hidden-current`.

## Behind the lights

[![Familiar. What if a conversation from weeks ago changed the artwork on your desktop today?](.github/familiar.png)](https://github.com/nismerf/omarchy-hidden-current-theme/issues/1)

It did. Watch the teal eye above the waterfall. We once talked about how easily a quiet desktop can be mistaken for a successful build. When we brought that conversation back up with **Familiar**, we changed the last word in the demo from *Finished* to *Idle*. The light tells you the reviewer stopped. You still need the verdict.

We already use Familiar, our privately developed AI companion, on our own Omarchy desktops. We're exploring when it should bring an old lesson into a new project on its own.

[Watch the garden lights (18-second MP4)](https://github.com/nismerf/omarchy-hidden-current-theme/releases/download/v1.0.0/hidden-current-signals.mp4) · Three sample jobs run through the optional hooks. You can try them without Familiar.

**Maybe it’s time you had a Familiar of your own.** [What would you want it to remember?](https://github.com/nismerf/omarchy-hidden-current-theme/issues/1)

## Optional screensaver

**Koi pond** follows six varieties of koi beneath the surface. It needs a working Qt Quick 3D renderer, Quickshell and matching Qt 6 Quick 3D modules (on Arch, `qt6-quick3d`). Select Hidden Current first. To preview from the complete edition, run the following and press a key to exit.

```bash
quickshell -n -p "$PWD/screensaver/Pond.qml"
```

For automatic playback, review `enable-saver.sh` and `screensaver/launcher`, then run `bash enable-saver.sh` once. This installs a shared launcher for Copper Sounding and Hidden Current. It requires `$HOME/.local/bin` ahead of the stock Omarchy launcher in your PATH. Check with `command -v omarchy-launch-screensaver` in a new terminal.

The installer leaves a different launcher or existing saver folder alone. If you have a custom launcher, use the preview command directly. Other themes use the stock launcher. The screensaver is decorative. Keep your usual screen lock enabled.

To disable automatic playback for both themes, remove only the link created by the installer.

```bash
link="$HOME/.local/bin/omarchy-launch-screensaver"
if [ "$(readlink "$link")" = "$HOME/.local/share/nismerf-savers/launcher" ]; then
  unlink "$link"
fi
```

## Credits

The [MIT license](LICENSE) covers the code, palette and documentation. See [artwork terms](LICENSE-ART.md) for the visuals.

The city flyover uses [Concrete Wall 003](https://polyhaven.com/a/concrete_wall_003) by Dimitrios Savva and Rico Cilliers, CC0.
