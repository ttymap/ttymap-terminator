# ttymap-terminator

The line between day and night for [ttymap](https://github.com/Kohei-Wada/ttymap),
with ☀ where the sun is overhead and ☾ at the opposite point.

Open the palette with `:` and run **Toggle terminator**. It is off until
you do. The line follows the sun as the minutes pass, and the world's clock
when a plugin sets it.

It has no key of its own. To toggle it with one, bind a key to its id,
`terminator`, in your `init.lua`:

```lua
ttymap.keymap.set("terminator", "t")
```

![The terminator over the Atlantic](assets/terminator.png)

## Install

ttymap fetches this plugin by default, at the tag it names, so there is
nothing to do; ttymap 0.13.0 and earlier ship their own copy. It needs
ttymap 0.16.0 or later (`ttymap-version`).

To turn it off, declare it disabled in your `init.lua`:

```lua
require("ttymap.pack").setup({
    { "ttymap/ttymap-terminator", enabled = false },
})
```

## License

Dual-licensed under either of

- Apache License, Version 2.0 ([LICENSE-APACHE](LICENSE-APACHE) or <http://www.apache.org/licenses/LICENSE-2.0>)
- MIT license ([LICENSE-MIT](LICENSE-MIT) or <https://opensource.org/licenses/MIT>)

at your option.
