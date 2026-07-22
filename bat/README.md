# Zinc for bat

Three themes: **Zinc Night**, **Zinc Noon** and **Zinc Midnight**, on the same
tokens as the editor ports.

```sh
cp *.tmTheme "$(bat --config-dir)/themes/"
bat cache --build
```

Then per invocation with `bat --theme "Zinc Night"`, or permanently with
`--theme="Zinc Night"` in `$(bat --config-dir)/config`.
