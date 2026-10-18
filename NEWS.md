# ggsegAal 3.0.0.9000

- Cerebellar atlases now use `midline` rather than `vermis` for the eight
  vermal regions, so they satisfy the ggseg.formats hemisphere contract and
  are selectable with `hemi == "midline"`.
- Atlas builds assert `ggseg.formats::assert_ggseg_atlas()` before the data
  is written.
- CI resolves ggsegverse dependencies from r-universe.

# ggsegAal 1.0.0

- Initial release with `aal` atlas as a unified `ggseg_atlas` object
  for the ggseg 2.0 ecosystem.
