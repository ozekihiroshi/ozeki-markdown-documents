#!/usr/bin/env bash
# Run only in an isolated test site. wp() and both ZIP mounts are supplied by the caller.
set -euo pipefail
slug=ozeki-markdown-documents
wp plugin install /tmp/previous.zip --activate
test "$(wp plugin get "$slug" --field=version)" = 0.1.3
id=$(wp post create --post_type=ozmd_document --post_title='Upgrade fixture' --post_status=publish --porcelain)
[[ "$id" =~ ^[1-9][0-9]*$ ]]
wp eval "(new OzekiMarkdownDocuments\\Content\\MarkdownSource())->store($id, '# Upgrade-014 日本語' . PHP_EOL . '100% %20 \\ test');"
snapshot() {
    wp eval "\$id=$id;"'
        $source = get_post_meta($id, "_ozmd_source", true);
        $render = do_shortcode("[ozeki_markdown_document id=".$id."]");
        if (!str_contains($source, "Upgrade-014") || !str_contains($render, "Upgrade-014")) {
            throw new RuntimeException("Upgrade document missing");
        }
        echo hash("sha256", $source);
    '
}
original=$(snapshot)
test "${#original}" = 64
cache=$(wp post meta get "$id" _ozmd_render_hash)
test "${#cache}" = 64
wp plugin install /tmp/ozeki-markdown-documents.zip --force
wp plugin is-active "$slug"
test "$(snapshot)" = "$original"
updated=$(wp post meta get "$id" _ozmd_render_hash)
test "${#updated}" = 64
test "$updated" != "$cache"
echo upgrade_source_and_cache_verified
