# harfbuzz pre_build.cmake — COCA framework integration
# Executed before add_subdirectory(harfbuzz) to lock in a deterministic,
# fully-self-contained build profile.

# -- Optional dependency policy --------------------------------------------
# Disable every host-side auto-detection so the build only consumes what
# COCA explicitly federates.  freetype is a peer COCA framework; harfbuzz's
# upstream CMakeLists already does ``if(TARGET freetype) ... HB_HAVE_FREETYPE``
# so the linkage wires itself up automatically when both frameworks are in
# the same workspace.  Everything else is disabled to keep cross-platform
# matrix builds reproducible.
set(HB_HAVE_FREETYPE   ON  CACHE BOOL "" FORCE)
set(HB_HAVE_GLIB       OFF CACHE BOOL "" FORCE)
set(HB_HAVE_ICU        OFF CACHE BOOL "" FORCE)
set(HB_HAVE_GRAPHITE2  OFF CACHE BOOL "" FORCE)
set(HB_HAVE_CAIRO      OFF CACHE BOOL "" FORCE)
set(HB_HAVE_GOBJECT    OFF CACHE BOOL "" FORCE)
set(HB_HAVE_CORETEXT   OFF CACHE BOOL "" FORCE)
set(HB_HAVE_DIRECTWRITE OFF CACHE BOOL "" FORCE)
set(HB_HAVE_GDI        OFF CACHE BOOL "" FORCE)
set(HB_HAVE_UNISCRIBE  OFF CACHE BOOL "" FORCE)
set(HB_HAVE_INTROSPECTION OFF CACHE BOOL "" FORCE)

# -- Modular build toggles -------------------------------------------------
# Upstream HarfBuzz 14.x split the previously monolithic library into
# raster / vector / gpu sub-libraries.  Keep them on (default) so consumers
# see the full surface; disable subset because it is large and not needed
# by the smoke tests we ship.
set(HB_BUILD_SUBSET   OFF CACHE BOOL "" FORCE)
set(HB_BUILD_RASTER   ON  CACHE BOOL "" FORCE)
set(HB_BUILD_VECTOR   ON  CACHE BOOL "" FORCE)
set(HB_BUILD_GPU      OFF CACHE BOOL "" FORCE)
set(HB_BUILD_UTILS    OFF CACHE BOOL "" FORCE)

# Suppress the upstream "Meson is preferred" warning so the build log is
# focused on real diagnostics.
set(HB_CHECK          OFF CACHE BOOL "" FORCE)
set(HB_BUILD_TESTS    OFF CACHE BOOL "" FORCE)

# Skip upstream installation rules; COCA places artefacts itself.
set(SKIP_INSTALL_ALL  ON  CACHE BOOL "" FORCE)
