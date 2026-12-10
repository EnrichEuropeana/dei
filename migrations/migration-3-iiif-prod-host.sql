-- Change of the production IIIF server host: rhus-209.man.poznan.pl -> iiif.man.poznan.pl
-- Run ONLY on the production database after backup and verification on a copy.
-- Only the host name is replaced; schemes, paths and JSON escaping are preserved.

UPDATE record
SET iiif_manifest = REPLACE(iiif_manifest, 'rhus-209.man.poznan.pl', 'iiif.man.poznan.pl')
WHERE iiif_manifest LIKE '%rhus-209.man.poznan.pl%';

UPDATE iiifmapping
SET iiif_resource_url = REPLACE(iiif_resource_url, 'rhus-209.man.poznan.pl', 'iiif.man.poznan.pl')
WHERE iiif_resource_url LIKE '%rhus-209.man.poznan.pl%';

UPDATE transcription
SET transcription_content = REPLACE(transcription_content, 'rhus-209.man.poznan.pl', 'iiif.man.poznan.pl')
WHERE transcription_content LIKE '%rhus-209.man.poznan.pl%';