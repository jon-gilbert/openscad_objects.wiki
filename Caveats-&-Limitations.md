# Limitations of OpenSCAD Objects
If you're used to working with object-oriented programming in a reasonably modern language, the general   
idea of objects is probably already natural to you, and you're already looking at all this and thinking, 
"but wait, what about private encapsulated object data , or polymorphism, or inheritance, or class-specific 
methods, or, or, or?"  

Some of these things just aren't possible in OpenSCAD; calling functions by reference isn't a thing and there's 
really only one namespace into which we can put things, so making modules and functions "private" is a non-starter. 
OpenSCAD is declarative, and changing variable values after assignment isn't a thing, so we lose out on things like 
easily inherited classes. I imagine one could produce a whole laundry list of "things that one might expect to 
be present in both functional and declarative programming languages but aren't in OpenSCAD for Reasons", and that's OK. 

## So... why?
This library wasn't built to meet all those needs. It really only had a few things in mind:
1. **making spec'ing arguments for modules easier:** I stopped wanting to care about endless module arguments about the time I got to 4, and really annoyed after about 6. Passing arguments into modules via a list made a lot of sense, especially when the models were getting reused again and again. 
2. **making ordering of arguments a non-issue:** honestly once you get to about 5 arguments to a module, ordering is a pain. OpenSCAD has named arguments you can specify in any order, but again, if you're looking at lots and lots of arguments to a module, that's still a lot of typing. 
3. **passing around collections of arguments to other modules and functions:** as it turns out, some models I'm working with really like to build around other models: a wheel that has an axle will want to know how big an opening to carve for that axle; rather than extract the value and provide it to the `pulley()` module, just give the `pulley()` module the axle object and let it figure out what it needs. 
4. **validating data types for use:** because after the first time I referenced a string value thinking it was an integer, I felt there was enough ambiguity to reliably avoid. 