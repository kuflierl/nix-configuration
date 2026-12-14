final: prev: {
  # Qt 6.12.1 strips the password from URLs in network error messages, which the connector test
  # of syncthingtray 2.1.7 still expects. Drop this once nixpkgs ships syncthingtray 2.1.10 or
  # carries this patch; the patch then no longer applies.
  syncthingtray = prev.syncthingtray.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [
      (final.fetchpatch {
        url = "https://github.com/Martchus/syncthingtray/commit/2f650614eb200c196fda939785416ed6c38301a0.patch";
        hash = "sha256-AmnojjdLSRlCjXV2BXXHCYYxpLl4dvqQaFFysO04kXg=";
      })
    ];
  });
}
