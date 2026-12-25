"""Size of each entry in a folder, counting hard links once. Read-only.

alone: freed by deleting only that entry. Links from outside the folder are detected through the link count.
"""
import os
import stat
import sys
from collections import Counter

if len(sys.argv) != 2 or not os.path.isdir(sys.argv[1]):
    sys.exit('usage: sizes.py FOLDER')
sys.stdout.reconfigure(encoding='utf-8')


def is_link(entry):
    """True for symlinks and Windows junctions. DirEntry.is_junction needs Python 3.12."""
    tag = getattr(entry.stat(follow_symlinks=False), 'st_reparse_tag', 0)
    return entry.is_symlink() or tag == getattr(stat, 'IO_REPARSE_TAG_MOUNT_POINT', -1)


def files(entry):
    """Every file below an entry, without following links or junctions."""
    if is_link(entry):
        return
    if entry.is_file():
        yield entry.path
        return
    with os.scandir(entry.path) as children:
        for child in children:
            yield from files(child)


rows, unread = [], 0
with os.scandir(sys.argv[1]) as entries:
    for entry in entries:
        seen, sizes, links, count = Counter(), {}, {}, 0
        try:
            for path in files(entry):
                info = os.stat(path)
                key = (info.st_dev, info.st_ino)
                seen[key] += 1
                sizes[key], links[key] = info.st_size, info.st_nlink
                count += 1
        except OSError as exc:
            unread += 1
            print(f'incomplete: {entry.name}: {exc}', file=sys.stderr)
        alone = sum(size for key, size in sizes.items() if links[key] <= seen[key])
        note = ' (link)' if is_link(entry) else ''
        rows.append((alone, sum(sizes.values()), count, entry.name + note, sizes))

everything = {}
for row in rows:
    everything.update(row[4])
print(f'{"alone MB":>10} {"on disk MB":>11} {"files":>7}  name')
for alone, disk, count, name, _ in sorted(rows, key=lambda row: (-row[0], row[3])):
    print(f'{alone/1e6:10.1f} {disk/1e6:11.1f} {count:7}  {name}')
print(f'{"":10} {sum(everything.values())/1e6:11.1f}  total, each file counted once')
sys.exit(bool(unread))
