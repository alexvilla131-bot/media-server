# Nuvio evaluation

Nuvio is not required for the core stack and no Nuvio backend is configured.

Jellyfin remains the authoritative media server. A Nuvio build must be tested
separately for each target platform:

- LG webOS;
- Android;
- Windows.

For each build, verify:

1. server discovery or manual Jellyfin URL;
2. authentication;
3. library and watch-state visibility;
4. direct playback;
5. subtitles and audio track selection;
6. H.264/HEVC/AV1 compatibility;
7. remote access behavior;
8. whether Jellyfin still controls metadata and media paths.

No backend is installed unless an official, stable build demonstrates a concrete
capability absent from the Jellyfin clients already used.
