# QC - what the next test batch must try

The owner (4 December 2026): no QEMU run for every step - finish a group of tasks, then test it all in one batch. Each
release adds here what it changed and how to see it; the batch takes the list from the top, writes the result next to
each line, and the lines that pass are moved to test/qemu/RESULTS.md.

## Security (v3.3.23 - )

- [ ] **v3.3.22 - a program of the store with a wrong SHA-256 is not started** - a debug build only (never committed):
  Keeper's `start` hands the kernel a sum with one letter changed; expected "[keeper] a program of the store whose SHA-256
  is not the one kept with it: not started" and Explorer "was not started".
- [ ] **v3.3.23 - the Sentinel fails closed**: (a) with the list object `sentinel` dropped from the cabinet (a test build
  only), a program the build signed asks for power (Desk2 -> switch off) - refused, said in the log; (b) the normal image:
  nothing changed - power, the extension's services and closing programs work for the desk and the system's programs.
- [ ] **v3.3.23 - who is refused is said**: a program of the store (Storetry from the store) asks to close another
  program (`kill`) - the log: "[shield] ... refused - @storetry".
- [ ] **v3.3.23 - the keeper's refusals said**: Storetry from the store asks for a step back - the log "[keeper] refused
  @storetry: undo".
- [ ] **v3.3.23 - secrets compared in even time**: `key make` / `key open` with the right and a wrong PIN, Auth with the
  right and a wrong passphrase, the vault opened at the start - all as before (right: opens; wrong: refused).
