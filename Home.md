# openscad_objects: Object-like handling within OpenSCAD

This library was made to address a set number of issues within OpenSCAD:

1. **passing around collections of arguments to other modules and functions.** As it turns out, some models I'm working with really like to build around other models: a wheel that has an axle will want to know how big an opening to carve for that axle; rather than extract the value and provide it to that wheel module, just give the wheel module the axle object and let it figure out what it needs.
2. **validating data types for use.** Because after the first time I referenced a string value thinking it was an integer, I felt there was enough ambiguity to reliably avoid.
3. **making spec'ing arguments for modules easier.** I stopped wanting to care about endless module arguments about the time I got to 4, and really annoyed after about 6. Passing arguments into modules via a list made a lot of sense, especially when the models were getting reused again and again.
4. **making ordering of arguments a non-issue.** honestly once you get to about 5 arguments to a module, ordering is a pain. OpenSCAD has named arguments you can specify in any order, but again, if you're looking at lots and lots of arguments to a module, that's still a lot of typing. Setting the arguments that describe a particular shape _once_, and then reusing those arguments, is a game-saver.
5. **providing default values when none are set.** You can do that within the module you're working on, but you can't do that with someone else's module. Setting a default within your own object ensures that whatever you've got will be reliably used. 

## Howto
See [HOWTO](HOWTO) for a quick, high-level guide on implementing Objects into your OpenSCAD module

## Reference Documentation
All of the object functions are documented within [object_common_functions.scad](object_common_functions.scad), with indexing at [AlphaIndex](AlphaIndex) & [TOC](TOC).

## Caveats
As limitations are documented, you'll find them under [Caveats & Limitations](Caveats-&-Limitations).


