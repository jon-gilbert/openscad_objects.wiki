# Side-by-side Example: a bowling ball

Produce a parametric OpenSCAD module that creates a bowling ball, both with and without `openscad_objects` in use. 


## Basic Overview

Let's build a basic American ten-pin bowling ball. In this example, we'll ignore the inner and outer cores of the ball (which can be very complex on their own) and focus entirely on its external aspects: a sphere with some holes. We're also going to completely ignore the ball's center of mass, its pin, and whether its core is asymmetrical or not.

Balls can be various sizes, within a range: 8.500 inches (21.59 cm) through 8.595 inches (21.83 cm). There's a maximum circumference defined also, 27 inches (0.69 m), which you wouldn't maybe think is necessary, but it's defined nonetheless[^1].

The holes have specific depths, and diameters, based on the person's grip and finger measurements. The layout depends on how the ball is meant to be held, either a conventional grip or a fingertip grip.[^2] Maybe the ball is meant to have a only two-finger grip, maybe the ball doesn't use any holes at all; all of that is allowed.

That's a moderate amount of variation for a single module: the ball's diameter; the finger measurements; the thumb measurements; two holes or three holes, or no holes.


## Vanilla Ball

This'll build up a basic bowling ball. We'll work in millimeters, and use BOSL2 primitives (like `cyl()` and `sphere()`), because I want to easily chamfer the holes.

Assembling our vanilla version relies on BOSL2's Attachments[^3], but it could easily not require it (though, you have to do all the math to reposition the elements yourself, and you'll have to use the built-in `difference()` module[^4] instead of BOSL2's child hierarchy `diff()` module[^5]). 

Start with:
```openscad
include <BOSL2/std.scad>
$fa = 2;
```
This loads in the BOSL2 libraries we'll need, and then it sets OpenSCAD's minimum angle to `2`, so that our model looks more like a ball and less like a geodesic weather dome.

### The Sphere

We need a ball to start with, and that ball has to have some constraints, because those constraints exist in the above specification.

```openscad
module bowling_ball_sphere(ball_diam=215.9, anchor=CENTER, spin=0, orient=UP) {
    assert(ball_diam >= 215.9 && ball_diam <= 218.3, "Balls must be between 215.9 and 218.3 mm in diameter");
    assert(ball_diam * PI <= 685.81, "Balls must have a circumference no greater than 685.81 mm");
    attachable(anchor, spin, orient, d=ball_diam) {
        sphere(d=ball_diam, anchor=CENTER);
        children();
    }
}
```


### Thumb Hole

Make a thumb-hole. Because we're relying on BOSL2 for attachments, we only need the dimensions of the hole itself, not the sphere.

```openscad
module thumb_hole(thumb_diam, thumb_depth) {
    cyl(d=thumb_diam, h=thumb_depth, chamfer2=thumb_diam * 0.15 * -1);
}
```


### Finger Holes

Make a finger hole. Just one though, because they need to be positioned individually.

```openscad
module finger_hole(finger_diam, finger_depth) {
    cyl(d=finger_diam, h=finger_depth, chamfer2=thumb_diam * 0.15 * -1, anchor=CENTER);
}
```

![both the thumb and finger holes](images/bb_thumb_and_finger_holes.png)

### Vanilla All Together

Slap all the modules above together, declaring the depths and diameters needed:

```openscad
ball_diam = 217.9;
thumb_diam = 35;
thumb_depth = 40;
finger_diam = 30;
finger_depth = 40;
diff()
    bowling_ball_sphere(ball_diam) {
        attach(TOP, BOTTOM, overlap=thumb_depth)
            tag("remove")
                thumb_hole(thumb_diam, thumb_depth);
        rot([0,90,15])
            attach(TOP, BOTTOM, overlap=finger_depth)
                tag("remove")
                    finger_hole(finger_diam, finger_depth);
        rot([0,90,-15])
            attach(TOP, BOTTOM, overlap=finger_depth)
                tag("remove")
                    finger_hole(finger_diam, finger_depth);
    }
```

![A basic bowling ball, rendered in OpenSCAD](images/bb.png)
*(A basic bowling ball, rendered in OpenSCAD.)*

#### Full listing

<details>
<summary>Click here to expand or collapse the full listing of the vanilla bowling ball.</summary>

```openscad
include <BOSL2/std.scad>
$fa = 2; 



module bowling_ball_sphere(ball_diam=218.3, anchor=CENTER, spin=0, orient=UP) {
    assert(ball_diam >= 215.9 && ball_diam <= 218.3, "Balls must be between 215.9 and 218.3 mm in diameter");
    assert(ball_diam * PI <= 685.81, "Balls must have a circumference no greater than 685.81 mm");
    attachable(anchor, spin, orient, d=ball_diam) {
        sphere(d=ball_diam, anchor=CENTER);
        children();
    }
}

module thumb_hole(thumb_diam, thumb_depth) {
    cyl(d=thumb_diam, h=thumb_depth, chamfer2=thumb_diam * 0.15 * -1);
}

module finger_hole(finger_diam, finger_depth) {
    cyl(d=finger_diam, h=finger_depth, chamfer2=thumb_diam * 0.15 * -1, anchor=CENTER);
}

ball_diam = 217.9;
thumb_diam = 35;
thumb_depth = 40;
finger_diam = 30;
finger_depth = 40;
diff()
    bowling_ball_sphere(ball_diam) {
        attach(TOP, BOTTOM, overlap=thumb_depth)
            tag("remove")
                thumb_hole(thumb_diam, thumb_depth);
        rot([0,90,15])
            attach(TOP, BOTTOM, overlap=finger_depth)
                tag("remove")
                    finger_hole(finger_diam, finger_depth);
        rot([0,90,-15])
            attach(TOP, BOTTOM, overlap=finger_depth)
                tag("remove")
                    finger_hole(finger_diam, finger_depth);
    }
```
</details>

## Objectified Bowling Ball

Now that there's a basic bowling ball, let's apply `openscad_objects` to it. 

### Starting

To start with, let's 
```openscad
include <BOSL2/std.scad>
include <object_common_functions.scad>
$fa = 2;

Ball_attrs = [
    "diam=i=215.9",
    "thumb_diam=i",
    "thumb_depth=i",
    "finger_diam=i",
    "finger_depth=i",
    ];

function BowlingBall(vlist=[], mutate=[]) = Object("BowlingBall", Ball_attrs, vlist, mutate);

function bb_diam(obj, d=undef, nv=undef)         = obj_accessor(obj, "diam", d, nv);
function bb_thumb_diam(obj, d=undef, nv=undef)   = obj_accessor(obj, "thumb_diam", d, nv);
function bb_thumb_depth(obj, d=undef, nv=undef)  = obj_accessor(obj, "thumb_depth", d, nv);
function bb_finger_diam(obj, d=undef, nv=undef)  = obj_accessor(obj, "finger_diam", d, nv);
function bb_finger_depth(obj, d=undef, nv=undef) = obj_accessor(obj, "finger_depth", d, nv);

bb = BowlingBall([
    "diam", 217.9, 
    "thumb_diam", 35, 
    "thumb_depth", 40, 
    "finger_diam", 30, 
    "finger_depth", 40
    ]);
```

This all does a few things:
* It creates a list of attributes, `Ball_attrs`, that has five attributes in it. Those attributes are roughly what we were using in the vanilla version. The attributes all have a datatype - in this case, `i` for integer. One attribute has a default value assigned to it: `diam`'s default is `215.9`. 
* It creates a function called `BowlingBall()`. This is a thinly renamed wrapper around another function called `Object()`, which has the `Ball_attrs` list, as well as a `vlist` and a `mutate` argument provided t it.
* It creates five accessor functions, one for each attribute. These are thinly renamed wrappers around `obj_accessor()`: you can see the only difference between them is the addition of the attribute name as an argument to `obj_accessor()`.
* And finally, the above calls `BowlingBall()` with some values for each attribute, and stores the result into a variable list called `bb`. 

The `bb` at the end is a list, and has a bunch of stuff in it. If you just echoed it, you'd see embedded lists within it, and the values you stored like below; it's not something made to be very readable:

```openscad
ECHO: [["BowlingBall", ["diam", "i", 215.9], ["thumb_diam", "i", undef], ["thumb_depth", "i", undef], ["finger_diam", "i", undef], ["finger_depth", "i", undef]], 217.9, 35, 40, 30, 40]
```

`openscad_objects` comes with a debugging function named `obj_debug_obj()`[^6] that gives you a more human-readable version for inspecting these lists:

```openscad
echo(obj_debug_obj(bb));
```

...which yields:

```openscad
ECHO: "0: _toc_: BowlingBall
1: diam (i: 215.9): 217.9
2: thumb_diam (i: undef): 35
3: thumb_depth (i: undef): 40
4: finger_diam (i: undef): 30
5: finger_depth (i: undef): 40"
```

**This opaque-esque list `bb` is our Object: it contains all the values that make up a single bowling ball, values that go together as an atomic, indivdual unit.** You can pass it around to modules and functions and all the values go together, you can clone the Object into a new ball, and you can modify the values and create wholly new balls.

### The Sphere

In order to get those values out of object and into the model, some relatively simple module changes to our vanilla bowling ball need to be made.

An object-ified `bowling_ball_sphere()` module looks a lot like the vanilla one:

```openscad
module bowling_ball_sphere(bb, anchor=CENTER, spin=0, orient=UP) {
    assert(bb_diam(bb) >= 215.9 && bb_diam(bb) <= 218.3, "Balls must be between 215.9 and 218.3 mm in diameter");
    assert(bb_diam(bb) * PI <= 685.81, "Balls must have a circumference no greater than 685.81 mm");
    attachable(anchor, spin, orient, d=bb_diam(bb)) {
        sphere(d=bb_diam(bb), anchor=CENTER);
        children();
    }
}
```

The biggest difference is, we're passing the whole BowlingBall Object to the module, not just the diameter value. `bowling_ball_sphere()` has to extract, via the diameter *accessor*, the value for the diameter. It calls `bb_diam()` to get that value from the `bb` Object, which is uses as an argument. `bb_diam()` looks at the `bb` Object, and returns the value for the `diam` attribute. In this case, it returns `217.9`, since that was the value that got set above. If there hadn't been a value set, `bb_diam()` would have returned its default of `215.9`.


### Thumb and Finger Modules 

Like the sphere module, the thumb and finger modules have their argument listings shortened to just a single BowlingBall Object. The modules pick and choose which values they need from that Object.

```openscad
module thumb_hole(bb) {
    cyl(d=bb_thumb_diam(bb), h=bb_thumb_depth(bb), chamfer2=bb_thumb_diam(bb) * 0.15 * -1);
}

module finger_hole(bb) {
    cyl(d=bb_finger_diam(bb), h=bb_finger_depth(bb), chamfer2=bb_thumb_diam(bb) * 0.15 * -1, anchor=CENTER);
}
```

### All Together

When we get down to the assembly of all the modules, no additional declaration of thumb diameters or ball diameters is needed, because a BowlingBall Object was already created into `bb` above. 

```openscad
diff()
    bowling_ball_sphere(bb) {
        attach(TOP, BOTTOM, overlap=bb_thumb_depth(bb))
            tag("remove")
                thumb_hole(bb);
        rot([0,90,15])
            attach(TOP, BOTTOM, overlap=bb_finger_depth(bb))
                tag("remove")
                    finger_hole(bb);
        rot([0,90,-15])
            attach(TOP, BOTTOM, overlap=bb_finger_depth(bb))
                tag("remove")
                    finger_hole(bb);
    }
```

![A basic bowling ball, but objectified, rendered in OpenSCAD](images/bb_objectified.png)
*(A basic bowling ball, but objectified, rendered in OpenSCAD. Looks preeeety much the same as the vanilla version, above.)*

#### Full Listing
<details>
<summary>Click here to expand or collapse the full listing of our objectified bowling ball.</summary>

```openscad
include <BOSL2/std.scad>
include <object_common_functions.scad>
$fa = 2; 

Ball_attrs = [
    "diam=i=215.9",
    "thumb_diam=i",
    "thumb_depth=i",
    "finger_diam=i",
    "finger_depth=i",
    ];

function BowlingBall(vattrs=[], mutate=[]) = Object("BowlingBall", Ball_attrs, vattrs, mutate);
function bb_diam(obj, d=undef, nv=undef)         = obj_accessor(obj, "diam", d, nv);
function bb_thumb_diam(obj, d=undef, nv=undef)   = obj_accessor(obj, "thumb_diam", d, nv);
function bb_thumb_depth(obj, d=undef, nv=undef)  = obj_accessor(obj, "thumb_depth", d, nv);
function bb_finger_diam(obj, d=undef, nv=undef)  = obj_accessor(obj, "finger_diam", d, nv);
function bb_finger_depth(obj, d=undef, nv=undef) = obj_accessor(obj, "finger_depth", d, nv);

bb = BowlingBall(["diam", 217.9, "thumb_diam", 35, "thumb_depth", 40, "finger_diam", 30, "finger_depth", 40]);

echo(bb);

echo(obj_debug_obj(bb));



module bowling_ball_sphere(bb, anchor=CENTER, spin=0, orient=UP) {
    assert(bb_diam(bb) >= 215.9 && bb_diam(bb) <= 218.3, "Balls must be between 215.9 and 218.3 mm in diameter");
    assert(bb_diam(bb) * PI <= 685.81, "Balls must have a circumference no greater than 685.81 mm");
    attachable(anchor, spin, orient, d=bb_diam(bb)) {
        sphere(d=bb_diam(bb), anchor=CENTER);
        children();
    }
}

module thumb_hole(bb) {
    cyl(d=bb_thumb_diam(bb), h=bb_thumb_depth(bb), chamfer2=bb_thumb_diam(bb) * 0.15 * -1);
}

module finger_hole(bb) {
    cyl(d=bb_finger_diam(bb), h=bb_finger_depth(bb), chamfer2=bb_thumb_diam(bb) * 0.15 * -1, anchor=CENTER);
}

diff()
    bowling_ball_sphere(bb) {
        attach(TOP, BOTTOM, overlap=bb_thumb_depth(bb))
            tag("remove")
                thumb_hole(bb);
        rot([0,90,15])
            attach(TOP, BOTTOM, overlap=bb_finger_depth(bb))
                tag("remove")
                    finger_hole(bb);
        rot([0,90,-15])
            attach(TOP, BOTTOM, overlap=bb_finger_depth(bb))
                tag("remove")
                    finger_hole(bb);
    }
```

</details>

#### Just the differences

Sometimes it's best illustrated to show the diffs of the changes, so they're here also.
<details>
<summary>Click here to expand or collapse the difference between the two versions of our bowling balls.</summary>

```diff
1a2
> include <object_common_functions.scad>
3a5,24
> Ball_attrs = [
>     "diam=i=215.9",
>     "thumb_diam=i",
>     "thumb_depth=i",
>     "finger_diam=i",
>     "finger_depth=i",
>     ];
> 
> function BowlingBall(vattrs=[], mutate=[]) = Object("BowlingBall", Ball_attrs, vattrs, mutate);
> function bb_diam(obj, d=undef, nv=undef)         = obj_accessor(obj, "diam", d, nv);
> function bb_thumb_diam(obj, d=undef, nv=undef)   = obj_accessor(obj, "thumb_diam", d, nv);
> function bb_thumb_depth(obj, d=undef, nv=undef)  = obj_accessor(obj, "thumb_depth", d, nv);
> function bb_finger_diam(obj, d=undef, nv=undef)  = obj_accessor(obj, "finger_diam", d, nv);
> function bb_finger_depth(obj, d=undef, nv=undef) = obj_accessor(obj, "finger_depth", d, nv);
> 
> bb = BowlingBall(["diam", 217.9, "thumb_diam", 35, "thumb_depth", 40, "finger_diam", 30, "finger_depth", 40]);
> 
> echo(bb);
> 
> echo(obj_debug_obj(bb));
6,10c27,32
< module bowling_ball_sphere(ball_diam=218.3, anchor=CENTER, spin=0, orient=UP) {
<     assert(ball_diam >= 215.9 && ball_diam <= 218.3, "Balls must be between 215.9 and 218.3 mm in diameter");
<     assert(ball_diam * PI <= 685.81, "Balls must have a circumference no greater than 685.81 mm");
<     attachable(anchor, spin, orient, d=ball_diam) {
<         sphere(d=ball_diam, anchor=CENTER);
---
> 
> module bowling_ball_sphere(bb, anchor=CENTER, spin=0, orient=UP) {
>     assert(bb_diam(bb) >= 215.9 && bb_diam(bb) <= 218.3, "Balls must be between 215.9 and 218.3 mm in diameter");
>     assert(bb_diam(bb) * PI <= 685.81, "Balls must have a circumference no greater than 685.81 mm");
>     attachable(anchor, spin, orient, d=bb_diam(bb)) {
>         sphere(d=bb_diam(bb), anchor=CENTER);
15,16c37,38
< module thumb_hole(thumb_diam, thumb_depth) {
<     cyl(d=thumb_diam, h=thumb_depth, chamfer2=thumb_diam * 0.15 * -1);
---
> module thumb_hole(bb) {
>     cyl(d=bb_thumb_diam(bb), h=bb_thumb_depth(bb), chamfer2=bb_thumb_diam(bb) * 0.15 * -1);
19,20c41,42
< module finger_hole(finger_diam, finger_depth) {
<     cyl(d=finger_diam, h=finger_depth, chamfer2=thumb_diam * 0.15 * -1, anchor=CENTER);
---
> module finger_hole(bb) {
>     cyl(d=bb_finger_diam(bb), h=bb_finger_depth(bb), chamfer2=bb_thumb_diam(bb) * 0.15 * -1, anchor=CENTER);
23,27d44
< ball_diam = 217.9;
< thumb_diam = 35;
< thumb_depth = 40;
< finger_diam = 30;
< finger_depth = 40;
29,30c46,47
<     bowling_ball_sphere(ball_diam) {
<         attach(TOP, BOTTOM, overlap=thumb_depth)
---
>     bowling_ball_sphere(bb) {
>         attach(TOP, BOTTOM, overlap=bb_thumb_depth(bb))
32c49
<                 thumb_hole(thumb_diam, thumb_depth);
---
>                 thumb_hole(bb);
34c51
<             attach(TOP, BOTTOM, overlap=finger_depth)
---
>             attach(TOP, BOTTOM, overlap=bb_finger_depth(bb))
36c53
<                     finger_hole(finger_diam, finger_depth);
---
>                     finger_hole(bb);
38c55
<             attach(TOP, BOTTOM, overlap=finger_depth)
---
>             attach(TOP, BOTTOM, overlap=bb_finger_depth(bb))
40c57
<                     finger_hole(finger_diam, finger_depth);
---
>                     finger_hole(bb);
```

</details>

[^1]: https://en.wikipedia.org/wiki/Bowling_ball#Specifications

[^2]: https://en.wikipedia.org/wiki/Bowling_ball#Layout_and_grip

[^3]: https://github.com/BelfrySCAD/BOSL2/wiki/Tutorial-Attachments

[^4]: https://en.wikibooks.org/wiki/OpenSCAD_User_Manual/CSG_Modelling#difference

[^5]: https://github.com/BelfrySCAD/BOSL2/wiki/Tutorial-Attachments#diffremove-keep

[^5]: https://github.com/jon-gilbert/openscad_objects/wiki/object_common_functions.scad#function-obj_debug_obj


