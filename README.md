With these changes I am able to successfully build the example derivation.

```bash
nix build -L .#example
```

The only problem is that the Elm compiler doesn't recognize the `"dwayne/elm-tpp-example": "1.0.0"` dependency without the help of `elm2nix`.

Maybe I can setup the development environment to make the Elm compiler use an Elm cache of my bidding.

Yes! By setting `ELM_HOME` to the right cache I'm able to use the Elm compiler in the development environment.

I still have a transitive dependencies problem though. I have to know what my third-party packages depend upon by reading their `elm.json` files and installing those dependencies in my application one by one. For e.g. I was the one who manually installed `dwayne/elm-integer`. And, I have to install the one that meets the constraints across all third-party packages that uses it.
