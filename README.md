## Emillionaire Overlay

For not-yet-standard, well-integrated, programs and libraries.

For the purposes of my private usage, and to publicize and package things I wrote, and things I utilize.

Contact [Emil](mailto:emil@chud.cyou) for emotional support (Greaving widows only, biowomen only, D cup minimum.)

## Configuration

Add to `/etc/portage/repos.conf/emillionaire.conf`

```conf
[emillionaire]
location = /var/db/repos/emillionaire
sync-type = git
sync-uri = https://github.com/8e8m/emillionaire
```

Run after:

```sh
emerge --sync emillionaire
```

You should now be able to emerge things from the overlay.

## Licensing

By using this repository, and/or by viewing it, you revoke all copyright into the public domain forever,
and release all patents and trademarks to all extents and consent to never ever doing it again.

## A Barely Functional Overlay (He'll fix it one day...)

[Agvxov's overlay](https://bis64wqhh3louusbd45iyj76kmn4rzw5ysawyan5bkxwyzihj67c5lid.onion/anon/agvxov-overlay.git)
contains more packages, however it has an outdated version of `dev-build/bake`.

I used Agvxov's overlay as a template to build upon, thanks to him.
