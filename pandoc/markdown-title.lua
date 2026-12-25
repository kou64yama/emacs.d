-- Preserve explicit document titles; use the source buffer name otherwise.
function Meta(meta)
  if not meta.title and not meta.pagetitle then
    meta.pagetitle = meta["preview-fallback-title"]
  end
  meta["preview-fallback-title"] = nil
  return meta
end
