
 > [[Home]] ▸ [[Tutorials]] ▸ **itsdb Tutorial**

The [delphin.itsdb](Itsdb) module allows you to work with [incr tsdb()]
profiles without having to worry about the details. Some things it takes
care of for you include:

- character escaping
- schema interpretation from the `relations` file
- decompressing gzipped table files

It also has some extra features:

- making skeletons
- filtering a profile
- applying transformations to a profile
