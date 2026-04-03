# mpl-styles

Personal matplotlib style sheets, synced across machines.

## Installation

```bash
git clone git@github.com:YOUR_USERNAME/mpl-styles.git ~/.mpl-styles
cd ~/.mpl-styles
./install.sh
```

This creates symlinks in matplotlib's `stylelib` directory, so styles are available globally.

## Usage

```python
import matplotlib.pyplot as plt

plt.style.use('custom')  # or whatever you named your style

# Combine with other styles
plt.style.use(['custom', 'dark_background'])
```

## Updating

```bash
cd ~/.mpl-styles
git pull
```

No re-installation needed — the symlinks point to the repo files.

## Adding a new style

1. Add your `.mplstyle` file to `styles/`
2. Commit and push
3. Run `./install.sh` to create the new symlink (existing symlinks are preserved)

## Uninstalling

```bash
./uninstall.sh
```

## Files

```
mpl-styles/
├── styles/
│   └── custom.mplstyle    # your style sheets
├── install.sh             # symlinks styles to matplotlib config
├── uninstall.sh           # removes symlinks
└── README.md
```

## Checking matplotlib config location

```python
import matplotlib
print(matplotlib.get_configdir())
```
