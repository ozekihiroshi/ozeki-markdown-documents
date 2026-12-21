# Ozeki Markdown Documents 0.1.4

Published on December 22, 2026 (JST) from Git commit `e58d33cb3afa615e6ab15447a0edf9de0e207f6e`.
WordPress.org SVN trunk r3882566 was copied to tags/0.1.4 in r3882568.

[Download the official ZIP](https://downloads.wordpress.org/plugin/ozeki-markdown-documents.0.1.4.zip)

| Archive | SHA-256 |
| --- | --- |
| WordPress.org | `2967a744d8ac6146dd6776356d22e25a216f72f1f67ea8ac3fdb97ee65ad7e1c` |
| Local candidate | `9e9f8c129d953b5e11d85bf2682a7c7062b32884d404100bdf7c7ca9830eb5ad` |

The directory API returned 0.1.4. All 519 file paths and contents matched the candidate byte for byte. A clean build with Composer 2.7.1 also matched. The compatibility workflow artifact differs in five Composer-generated files and was not distributed.

On dm, an isolated WordPress 7.2 and PHP 8.3 installation upgraded from the official 0.1.3 ZIP to the official 0.1.4 ZIP using WP-CLI. The plugin stayed active. The Markdown source hash remained unchanged, the shortcode rendered the test document and the render cache hash changed. Test containers and the network were removed.

[CI](https://github.com/ozekihiroshi/ozeki-markdown-documents/actions/runs/50828675001), [16 compatibility combinations](https://github.com/ozekihiroshi/ozeki-markdown-documents/actions/runs/50828674853) and [Plugin Check](https://github.com/ozekihiroshi/ozeki-markdown-documents/actions/runs/50828674905) passed. The 300,000-line test took 2.82 to 3.57 seconds across PHP 8.1 to 8.4. See [pre-release tests](../0.1.4-local/README.md).
