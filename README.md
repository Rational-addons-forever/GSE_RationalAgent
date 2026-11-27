# GSE_RationalAgent

A GSE sequence pack for Shield Slam, Revenge and Shield Block on WoW Forever.

Targets WoW Forever interface 16001.

## Install

1. Download the addon ZIP from the [latest release](https://github.com/Rational-addons-forever/GSE_RationalAgent/releases/latest).
2. Extract the addon folder into `Interface/AddOns` in your Forever client.
3. Enable the addon in the AddOns list and reload the UI.

The ZIP contains ready-to-install folders. GitHub's automatic source archive
also includes repository documentation; copy only the addon folders from it.

## Dependencies and use

Requires **GSE** and **GSE_Utils**. On a warrior, the addon registers the
`RA_Shield` sequence through GSE's addon-pack API.
After login, wait a few seconds out of combat, open `/gse` and drag `RA_Shield`
to your action bar.

Repeated presses attempt Shield Slam, Revenge and Shield Block in order.
Each press advances even when the spell fails. The sequence does not select
spells based on rage or cooldowns. GSE executes the sequence.
Subsequent reloads preserve edits made in GSE's sequence editor.
