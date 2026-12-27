# For part 3: a guard

A plan protects you only if somebody reads it. A guard works even on a day when nobody does.

The guard is a small block with the name `prevent_destroy`. With it, OpenTofu refuses every plan that would destroy this one thing.

## An example from another service

A school keeps its photos in an album. The file of the album looked like this:

```
resource "terraform_data" "album" {
  input = { title = var.title }
}
```

With the guard, it looks like this:

```
resource "terraform_data" "album" {
  input = { title = var.title }

  lifecycle {
    prevent_destroy = true
  }
}
```

The new block stands inside the curly brackets of the `resource`, after its last line.

## Where yours goes

Each part of the service has its own file in the folder `parts`. Put the guard into the file of the thing that must not be lost.

## What the guard cannot do

It is a line in a file, and somebody can take it out. If somebody deletes the whole `resource`, the guard goes with it. So people still read the plan.
