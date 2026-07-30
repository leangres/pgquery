import Lake
open Lake DSL

-- Minimal Lake workspace pinning the toolchain this module type-checks under.
-- Dep-free: Query/Generated.lean imports nothing, and Query/Top.lean imports only
-- Pg.Catalog.Tables, which arrives as a compiled olean from @pgcatalog rather than
-- as a Lake package. Do not add a `require` here.
package «pgquery» where
