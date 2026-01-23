This approach doesn't work. Why?

I get the following error:

```txt
-- TROUBLE VERIFYING DEPENDENCIES ------------------------------------- elm.json

I could not connect to https://package.elm-lang.org to get the latest list of
packages, and I was unable to verify your dependencies with the information I
have cached locally.

Are you able to connect to the internet? These dependencies may work once you
get access to the registry!

Note: If you changed your dependencies by hand, try to change them back! It is
much more reliable to add dependencies with elm install.
```

I think it's because the `dwayne/elm-integer` package which `dwayne/elm-tpp-example` depends on isn't available in the cache.
