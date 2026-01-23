With these changes I am able to successfully build the example derivation.

```bash
nix build -L .#example
```

The only problem is that the Elm compiler doesn't recognize the `"dwayne/elm-tpp-example": "1.0.0"` dependency without the help of `elm2nix`.

Maybe I can setup the development environment to make the Elm compiler use an Elm cache of my bidding.
