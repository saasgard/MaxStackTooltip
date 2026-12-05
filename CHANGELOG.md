# Changelog

## 1.2.1 - 2026-12-05

### Changed
- Loads on the Midnight 12.2.0 PTR (Interface 120200).

## 1.2 - 2026-12-04

### Changed
- Updated for Midnight patch 12.0.7 (Interface 120107).

## 1.1 - 2026-10-31

### Changed
- The "Max Stack" line is now white instead of light blue, so it matches the rest of the tooltip.
- Max stack size now comes from `C_Item.GetItemMaxStackSizeByID` instead of `GetItemInfo`.

### Fixed
- Fixed a possible Lua error when a tooltip had no item ID or item link.

### Removed
- Removed the fallback to the global `GetItemInfo`.

## 1.0

- Initial release: shows the max stack size in item tooltips.
