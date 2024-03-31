# LibFile: object\_common\_functions.scad

Functions for creating and accessing object-like lists.

**Note:** throughout this LibFile, we refer to things as Objects.
I *wish* they were real, blessed, official capital-O Objects,
and they're not. See [this project's HOWTO wiki](https://github.com/jon-gilbert/openscad_objects/wiki/HOWTO)
for a quick-start, minimum number of steps to get this into your OpenSCAD modules.

To use, add the following lines to the beginning of your file:

    include <object_common_functions.scad>

## File Contents

1. [Section: Object Functions](#section-object-functions)
    1. [Subsection: Base Object Functions](#subsection-base-object-functions)
    2. [Subsection: Object Table-of-Contents Functions](#subsection-object-table-of-contents-functions)
    3. [Subsection: Object Base Accessors](#subsection-object-base-accessors)
    4. [Subsection: Managing Lists of Objects](#subsection-managing-lists-of-objects)
    5. [Subsection: Object Attribute Data Types](#subsection-object-attribute-data-types)
    
    - [`Object()`](#function-object) – Create a generic Object
    - [`obj_is_obj()`](#function-obj_is_obj) – Test to see if a given value could be an Object
    - [`obj_is_valid()`](#function-obj_is_valid) – Deeply test an Object to ensure its data types are consistent
    - [`obj_debug_obj()`](#function-obj_debug_obj) – Given an Object, return a single string that describes the Object
    - [`obj_build_toc()`](#function-obj_build_toc) – Construct a TOC
    - [`obj_toc()`](#function-obj_toc) – Get an Object's TOC
    - [`obj_toc_get_type()`](#function-obj_toc_get_type) – Get an Object's type from its TOC
    - [`obj_toc_get_attributes()`](#function-obj_toc_get_attributes) – Get the list of attributes
    - [`obj_toc_get_attr_names()`](#function-obj_toc_get_attr_names) – Get the list of attribute names
    - [`obj_toc_get_attr_types()`](#function-obj_toc_get_attr_types) – Get the list of attribute types
    - [`obj_toc_get_attr_defaults()`](#function-obj_toc_get_attr_defaults) – Get the list of attribute default values
    - [`obj_toc_attr_len()`](#function-obj_toc_attr_len) – Get the number of attributes in an Object
    - [`obj_toc_get_attr_type_by_name()`](#function-obj_toc_get_attr_type_by_name) – Get a data type for a particular attribute by name
    - [`obj_toc_get_attr_type_by_id()`](#function-obj_toc_get_attr_type_by_id) – Get a data type for a particular attribute by ID
    - [`obj_toc_get_attr_default_by_name()`](#function-obj_toc_get_attr_default_by_name) – Get an attribute's default value by name
    - [`obj_toc_get_attr_default_by_id()`](#function-obj_toc_get_attr_default_by_id) – Get an attribute's default value by ID
    - [`obj_toc_attr_id_by_name()`](#function-obj_toc_attr_id_by_name) – Translate an attribute's name into an ID
    - [`obj_toc_attr_name_by_id()`](#function-obj_toc_attr_name_by_id) – Translate an attribute's ID into a name
    - [`attr_arglist_to_vlist()`](#function-attr_arglist_to_vlist) – Convert a single list of arguments into a vlist
    - [`attr_type_default_from_string_or_pairs()`](#function-attr_type_default_from_string_or_pairs) – Create an identifying tuple of attribute info
    - [`obj_get_values()`](#function-obj_get_values) – Get a list of all the values in the Object
    - [`obj_get_values_by_attrs()`](#function-obj_get_values_by_attrs) – Get a list of values from the Object in arbitrary order
    - [`obj_has_value()`](#function-obj_has_value) – Test to see if an Object has any data in it
    - [`obj_has()`](#function-obj_has) – Test to see if an Object has a particular attribute
    - [`obj_accessor()`](#function-obj_accessor) – Generic read/write attribute accessor
    - [`obj_accessor_get()`](#function-obj_accessor_get) – Generic read-only attribute accessor
    - [`obj_accessor_set()`](#function-obj_accessor_set) – Generic write-only attribute accessor
    - [`obj_accessor_unset()`](#function-obj_accessor_unset) – Generic attribute deleter
    - [`obj_select()`](#function-obj_select) – Select Objects from a list based on their position in that list
    - [`obj_select_by_attr_defined()`](#function-obj_select_by_attr_defined) – Select Objects from a list if they have a particular attribute defined
    - [`obj_select_by_attr_value()`](#function-obj_select_by_attr_value) – Select Objects from a list based on the value of a specified attribute
    - [`obj_sort_by_attribute()`](#function-obj_sort_by_attribute) – Sort a list of Objects based on a specified attribute
    - [`obj_select_values_from_obj_list()`](#function-obj_select_values_from_obj_list) – Get a list of values for one attribute out of a list of Objects
    - [`obj_regroup_list_by_attr()`](#function-obj_regroup_list_by_attr) – Group a list of Objects based on a specified attribute
    - [`obj_select_by_attrs_values()`](#function-obj_select_by_attrs_values) – Select Objects from a list based on one or more sets of attribute-value pairs
    - [`obj_list_debug_obj()`](#function-obj_list_debug_obj) – Run `obj_debug_obj()` against a list of Objects
    - [`ATTRIBUTE_DATA_TYPES`](#constant-attribute_data_types) – Known data types
    - [`obj_type_is_valid()`](#function-obj_type_is_valid) – Test to see if a given data type is valid
    - [`obj_type_check_value()`](#function-obj_type_check_value) – Test if a specified attribute matches its data type

2. [Section: Support Functions](#section-support-functions)
    - [`_defined()`](#function-_defined) – Good all-purpose "is this variable defined?" function
    - [`_first()`](#function-_first) – Return the first "defined" value in a list
    - [`_defined_len()`](#function-_defined_len) – Return the number of defined elements in a list


## Section: Object Functions



## Subsection: Base Object Functions

These functions assist the creating and usage of object-like lists: "Objects".

Objects have two basic parts: a list of attributes, their types, and default
values; and, a list attributes with their set values. The functions in this
section deal with the overall Object's creation and validity.

### Function: Object()

**Synopsis:** Create a generic Object

**Usage:** 

- object_list = Object("ObjectName", Obj_attributes, vlist);
- object_list = Object("ObjectName", Obj_attributes, vlist, mutate=object_list);

**Description:** 

Creates a list of values from either `vlist` or `mutate` arguments with the same indexing as
`obj_attrs`. This resulting list can be treated as a loose "object".
`vlist` listing is a variable list of `[attribute, value]` lists.
Attribute pairs can be in any order. Attribute pairs may not be repeated.
Unspecified attributes will be set to `undef`.
`Object()` returns a new list that should be treated as an opaque object.

Optionally, an existing, similar object can be provided via the `mutate` argument: that
existing list will be used as the original set of object attribute values, and any
new values provided in `vlist` will take precedence.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj_name`           | The "name" of the object (think "classname"), for example: `Axle`. No default.
`obj_attrs`          | The list of known attributes and their type for this object, eg: `["length=i", "style=s", "optional_attr=[]"]`. No default.

<abbr title="These args must be used by name, ie: name=value">By&nbsp;Name</abbr> | What it does
-------------------- | ------------
`vlist`              | Variable list of attributes and values: `[ ["length", 10], ["style", "none"] ]`; **or,** a list of running attribute value pairing: `["length", 10, "style", "none"]`.  No default.
`mutate`             | An existing Object of a similar `obj_name` type on which to pre-set values. Default: `[]`

**Example 1:** empty object creation:

    include <object_common_functions.scad>
    Axle_attributes = ["diameter=i", "length=i"];
    function Axle(vlist=[], mutate=[]) = Object("Axle", Axle_attributes, vlist, mutate);
    echo(Axle());
    // emits: ECHO: "[["Axle", ["diameter", "i"], ["length", "i"]], undef, undef]

<br clear="all" /><br/>

**Example 2:** pre-populating object attributes at creation:

    include <object_common_functions.scad>
    Axle_attributes = ["diameter=i", "length=i"];
    function Axle(vlist=[], mutate=[]) = Object("Axle", Axle_attributes, vlist, mutate);
    axle = Axle([["diameter", 10], ["length", 30]]);
    // axle == [["Axle", ["diameter", "i"], ["length", "i"]], 10, 30];

<br clear="all" /><br/>

**Example 3:** pre-populating again, but with a simpler `vlist`:

    include <object_common_functions.scad>
    Axle_attributes = ["diameter=i", "length=i"];
    function Axle(vlist=[], mutate=[]) = Object("Axle", Axle_attributes, vlist, mutate);
    axle2 = Axle(["diameter", 6]);
    // axle2 == [["Axle", ["diameter", "i"], ["length", "i"]], 6, undef];

<br clear="all" /><br/>

**Example 4:** showing how mutation works:

    include <object_common_functions.scad>
    Axle_attributes = ["diameter=i", "length=i"];
    function Axle(vlist=[], mutate=[]) = Object("Axle", Axle_attributes, vlist, mutate);
    axle = Axle([["diameter", 10], ["length", 30]]);
    // axle == [["Axle", ["diameter", "i"], ["length", "i"]], 10, 30];
    axle2 = Axle([["length", 40]], mutate=axle);
    // axle2 == [["Axle", ["diameter", "i"], ["length", "i"]], 10, 40];

<br clear="all" /><br/>

---

### Function: obj\_is\_obj()

**Synopsis:** Test to see if a given value could be an Object

**Description:** 

Given a thing, returns true if that thing can be considered an Object, of any type.

To be considered an Object, a thing must: be a list; have a zeroth element defined;
have a length that is the same length as its zeroth element; and, whose sub-list
elements under its zeroth element have the same depth and count.

If the thing matches those requirements, `obj_is_obj()` returns `true`; otherwise, it will return `false`.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list (potentially). No default.


It is not an error to test for an object and have it return `false`.

---

### Function: obj\_is\_valid()

**Synopsis:** Deeply test an Object to ensure its data types are consistent

**Description:** 

Given an object, returns `true` if the object is "valid", and `false` otherwise. "Valid" in this
context means the object is an object (as per `obj_is_obj()`); and, has at least one attribute element; whose
attributes all have a valid type assigned; and, whose attributes with values all match their specified types.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.


It is not an error to test for an object and have it return `false`.

---

### Function: obj\_debug\_obj()

**Synopsis:** Given an Object, return a single string that describes the Object

**Usage:** 

- obj_debug_obj(obj);
- obj_debug_obj(obj, <show_defaults=true>, <sub_defaults=false>);

**Description:** 

Given an object, return a string of debug layout information
of the object. Nested objects within the object will also
be expanded with a visual indent.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.

<abbr title="These args must be used by name, ie: name=value">By&nbsp;Name</abbr> | What it does
-------------------- | ------------
`show_defaults`      | If enabled, then TOC-provided defaults will be shown alongside the attribute data types. Default: `true`
`sub_defaults`       | If enabled, then TOC-provided defaults will be shown as the attribute's value, if the value is not set. Default: `false`


`obj_debug_obj()` does not output this debugging information anywhere: it's up
to the caller to do this.

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle([["diameter", 10]]);
    echo(obj_debug_obj(axle));
    // yields:
    //   ECHO: "0: _toc_: ["Axle", "diameter", "length"]
    //   1: diameter: 10 (i)
    //   2: length: undef (i)"

<br clear="all" /><br/>

---

## Subsection: Object Table-of-Contents Functions

These are functions specific to interacting with an Object's Table-of-Contents (TOC).

The TOC is a list of attributes that belong to the object, the attribute's data types,
and their default values. The TOC is the first element in the Object;
and, it must be the same length as the Object. The attributes listed in the
TOC must be ordered the same as the attribute values in the Object.

For example, if you had an Axle Object with two attributes ("length" and "diameter"),
the TOC would have three elements within it: the Object type, and a default value and
data type for both of the attributes.
```openscad
object = [
   // this first element is the TOC:
   [
      ["Axle"],
      ["length", "i", 10],
      ["diameter", "i", 10]
      ],
   // this is the value of the 'length' attribute:
   undef,
   // this is the value of the 'diameter' attribute:
   undef
   ];
```
There are two attributes listed in the above example TOC, and there are two
attribute values in the Object. In this above example, the attributes are currently
unset, but they'll always be present.

In general the functions in this section aren't really functions you'd need in your
day-to-day modeling.

### Function: obj\_build\_toc()

**Synopsis:** Construct a TOC

**Description:** 

Given an object name, an attribute-type set, and optionally an existing object to mutate from,
construct a table-of-contents (TOC) and return it.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj_name`           | The "name" of the object (think "classname"), for example: `Axle`. No default.
`obj_attrs`          | The list of known attributes and their type for this object, eg: `["length=i", "style=s", "optional_attr=[]"]`. No default.
`mutate`             | An existing Object of a similar `obj_name` type on which to pre-set values. No default.

---

### Function: obj\_toc()

**Synopsis:** Get an Object's TOC

**Usage:** 

- toc = obj_toc(obj);

**Description:** 

Given an object, return that object's TOC.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.

---

### Function: obj\_toc\_get\_type()

**Synopsis:** Get an Object's type from its TOC

**Usage:** 

- obj_toc_get_type(obj);

**Description:** 

Given an object, return its "type" from its TOC. If there is no TOC, an error is raised.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle([["diameter", 10]]);
    type = obj_toc_get_type(axle);
    // type == "Axle"

<br clear="all" /><br/>

---

### Function: obj\_toc\_get\_attributes()

**Synopsis:** Get the list of attributes

**Usage:** 

- obj_toc_get_attributes(obj);

**Description:** 

Given an object, return its list of attributes. This may differ from the list of
attributes in the object's TOC, because of the TOC itself.

`obj_toc_get_attributes()` returns the TOC index as an attribute pair
of a literal "TOC", and an attribute type of `o`; should look like `["_toc_", "o"]`.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle([]);
    attrs = obj_toc_get_attributes(axle);
    // attrs == [["_toc_", "o"], ["diameter", "i"], ["length", "i"]];

<br clear="all" /><br/>

---

### Function: obj\_toc\_get\_attr\_names()

**Synopsis:** Get the list of attribute names

**Usage:** 

- obj_toc_get_attr_names(obj);

**Description:** 

Given an object, return its list of attribute names.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.

**Todo:** 

- honestly I'm not wild about the TOC being returned in the list of attributes.

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle([]);
    names = obj_toc_get_attr_names(axle);
    // names == ["_toc_", "diameter", "length"];

<br clear="all" /><br/>

---

### Function: obj\_toc\_get\_attr\_types()

**Synopsis:** Get the list of attribute types

**Usage:** 

- obj_toc_get_attr_types(obj);

**Description:** 

Given an object, return its list of attribute types. Types are
returned in the same order and index as their corresponding attributes.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.

**Todo:** 

- honestly I'm not even really sure *when* you'd use this.

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle([]);
    names = obj_toc_get_attr_types(axle);
    // names == ["o", "i", "i"];

<br clear="all" /><br/>

---

### Function: obj\_toc\_get\_attr\_defaults()

**Synopsis:** Get the list of attribute default values

**Usage:** 

- obj_toc_get_attr_defaults(obj);

**Description:** 

Given an object, return its list of attribute default values. Default values are
returned in the same order and index as their corresponding attribute names.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.

**Todo:** 

- confirm, clarify example

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle([]);
    values = obj_toc_get_attr_defaults(axle);
    // values == [20, 10];

<br clear="all" /><br/>

---

### Function: obj\_toc\_attr\_len()

**Synopsis:** Get the number of attributes in an Object

**Usage:** 

- length = obj_toc_attr_len(obj);

**Description:** 

Given an object, return the number of attributes defined for that object.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.

**Todo:** 

- I'm not super wild about the TOC being considered in this length

---

### Function: obj\_toc\_get\_attr\_type\_by\_name()

**Synopsis:** Get a data type for a particular attribute by name

**Usage:** 

- type = obj_toc_get_attr_type_by_name(obj, name);

**Description:** 

Given an object and an attribute name, return the attribute data type
expected for that attribute.
Valid data types are listed in `ATTRIBUTE_DATA_TYPES`.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.
`name`               | The attribute name for whose data type you want. No default.

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle();
    type = obj_toc_get_attr_type_by_name(axle, "diameter");
    // type == "i"

<br clear="all" /><br/>

---

### Function: obj\_toc\_get\_attr\_type\_by\_id()

**Synopsis:** Get a data type for a particular attribute by ID

**Usage:** 

- type = obj_toc_get_attr_type_by_id(obj, id);

**Description:** 

Given an object and an attribute id, return the attribute data type
expected for that attribute.
Valid data types are listed in `ATTRIBUTE_DATA_TYPES`.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.
`id`                 | The attribute id for whose data type you want. No default.

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle();
    type = obj_toc_get_attr_type_by_id(axle, 1);
    // type == "i"

<br clear="all" /><br/>

---

### Function: obj\_toc\_get\_attr\_default\_by\_name()

**Synopsis:** Get an attribute's default value by name

**Usage:** 

- default_value = obj_toc_get_attr_default_by_name(obj, name);

**Description:** 

Given an object and an attribute name, return the attribute's default value
expected for that attribute.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.
`name`               | The attribute name for whose default value you want. No default.

**Todo:** 

- confirm, clarify example

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle([]);
    def = obj_toc_get_attr_default_by_name(axle, "style");
    // def == "axle"

<br clear="all" /><br/>

---

### Function: obj\_toc\_get\_attr\_default\_by\_id()

**Synopsis:** Get an attribute's default value by ID

**Usage:** 

- default_value = obj_toc_get_attr_default_by_id(obj, id);

**Description:** 

Given an object and an attribute id, return the attribute's default value
expected for that attribute.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.
`id`                 | The attribute id for whose default value you want. No default.

**Todo:** 

- confirm, clarify example

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle([]);
    def = obj_toc_get_attr_default_by_id(axle, 4);
    // def == "axle"

<br clear="all" /><br/>

---

### Function: obj\_toc\_attr\_id\_by\_name()

**Synopsis:** Translate an attribute's name into an ID

**Usage:** 

- obj_addr_id_by_name(object, name);

**Description:** 

Tranlate function to convert attribute names to list index in the object's attribute TOC.
Given an object with a valid TOC and a `name` argument, looks up the `name` within the TOC
and returns the expected index of the attribute within the object list.

If `name` is not found within the TOC, or if no TOC is found at index `0`, an error is thrown.

Functionally the opposite of `obj_toc_attr_id_by_name()`.

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle([["diameter", 10], ["length", 30]]);
    // axle == [["Axle", ["diameter", "i"], ["length", "i"]], 10, 30];
    id = obj_toc_attr_id_by_name(axle, "diameter");
    // id == 1

<br clear="all" /><br/>

**Example 2:** 

    include <object_common_functions.scad>
    axle = Axle([]);
    // axle == [["Axle", ["diameter", "i"], ["length", "i"]], undef, undef];
    id = obj_toc_attr_id_by_name(axle, "not-found");
    // error is thrown

<br clear="all" /><br/>

---

### Function: obj\_toc\_attr\_name\_by\_id()

**Synopsis:** Translate an attribute's ID into a name

**Usage:** 

- obj_toc_attr_name_by_id(object, id);

**Description:** 

Translate function to convert attribute IDs (indexed positions within the object list) to the object
attribute's name within the object's TOC. Given an object with a valid TOCC and an `id` argument,
returns the name at that `id` list index from the object's TOC.

If `id` is not found within the TOC, or if no TOC is found at index `0`, an error is thrown.

Functionally the opposite of `obj_toc_attr_id_by_name()`.

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle([["diameter", 10], ["length", 30]]);
    // axle == [["Axle", "diameter", "length"], 10, 30];
    name = obj_toc_attr_name_by_id(axle, 1);
    // name == "diameter"

<br clear="all" /><br/>

**Example 2:** 

    include <object_common_functions.scad>
    axle = Axle([]);
    // axle == [["Axle", "diameter", "length"], undef, undef];
    name = obj_toc_attr_name_by_id(axle, 3);
    // error is thrown

<br clear="all" /><br/>

---

### Function: attr\_arglist\_to\_vlist()

**Synopsis:** Convert a single list of arguments into a vlist

**Usage:** 

- vlist = attr_arglist_to_vlist(flattened_arglist);
- [["length", 10], ["height", 10]] = attr_arglist_to_vlist(["length", 10, "height", 10, "wall", undef]);

**Description:** 

When you have an existing object and want named module arguments to
take precedence with a mutation, attr_arglist_to_vlist() simplifies that
process. Pass the arguments and their values as a flat list, and
attr_arglist_to_vlist() will return a vlist suitable for a new object.

**Example 1:** 

    include <object_common_functions.scad>
    module axle(axle, length=undef, height=undef) {
       vlist = attr_arglist_to_vlist(["length", length, "height", height]);
       //  for arguments that have a value, returns `[[attr, val]]`.
       localized_axle = Axle(vlist, mutate=axle);
       // localized_axle now has all the values of `axle`, except
       // for arguments to this module that are defined.
    }

<br clear="all" /><br/>

---

### Function: attr\_type\_default\_from\_string\_or\_pairs()

**Synopsis:** Create an identifying tuple of attribute info

**Description:** 

Given either a list-pair of `[attribute, type, default]`, or a string of `attribute=type=default`,
return a tuple list-pair of `[attribute, type, default]`. `attribute` should be an attribute name
for an object list under construction. If `type` is gleanable, it should be one of
types listed in `ATTRIBUTE_DATA_TYPES`. If `type` is not gleanable, it will be set to `undef`.
If a `default` is provided, it must match the `type` gleaned.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`tuple`              | Either a string or list pair from which to construct the pairing.


Tuples of type `u` ("undefined") cannot have default values apart from `undef` specified.

Tuples of type `l` ("list") or `o` ("object") can have a default value set at object creation,
however they must be defined as a list-pair and not as a string.

**Todo:** 

- no real format or bounds checking is done on `tuple`, perhaps we should.

---

### Function: obj\_get\_values()

**Synopsis:** Get a list of all the values in the Object

**Usage:** 

- obj_get_values(obj);

**Description:** 

Given an object, return the values of the attributes listed in its
TOC, as a list. This is functionally the same as doing `[for (i=[1:len(obj[0])-1]) obj[i]]`.
Values are returned in the order in which they're stored in the object.

`obj_get_values()` does not return the object's TOC, so `len(object) > len(obj_get_values(object))`.

`obj_get_values()` does not return values via the built-in accessor `obj_accessor()`, and no
value defaults or type checking is done on the values before they're returned.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle([["diameter", 5], ["length", 10]]);
    values = obj_get_values(axle);
    // values == [5, 10];

<br clear="all" /><br/>

---

### Function: obj\_get\_values\_by\_attrs()

**Synopsis:** Get a list of values from the Object in arbitrary order

**Usage:** 

- values = obj_get_values_by_attrs(obj, names);

**Description:** 

Given an object `obj` and a list of attribute names `names`, return the values for those
attributes as a list `values`. Values are returned in the order in which they are
specified in `names`.
If the attributes have no value set, and there is a list of optional defaults `defaults`,
returns the value at the same position as the attribute appears in `names`.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.
`names`              | A list of attribute names. No default.

<abbr title="These args must be used by name, ie: name=value">By&nbsp;Name</abbr> | What it does
-------------------- | ------------
`defaults`           | A list of default values that positionally map to the attributes in `names`. No default.


It is not an error to specify an attribute name multiple times. A `defaults` list that
isn't as long as a `names` list will be padded to be the same length with `undef` elements; however, a
`defaults` list that is *longer* than a `names` list will have its extraneous elements
ignored.

There is no type comparison for the `defaults` list given to `obj_get_values_by_attrs()`
against the attributes in `obj`.

**Example 1:** 

    include <object_common_functions.scad>
    Axle_attributes = ["diameter=i", "length=i"];
    function Axle(vlist=[], mutate=[]) = Object("Axle", Axle_attributes, vlist, mutate);
    axle = Axle([["diameter", 5], ["length", 10]]);
    values = obj_get_values_by_attrs(axle, ["length", "diameter"]);
    // values == [10, 5]

<br clear="all" /><br/>

**Example 2:** only one attribute is specified in `names`, and only one value is returned in `values`:

    include <object_common_functions.scad>
    Axle_attributes = ["diameter=i", "length=i"];
    function Axle(vlist=[], mutate=[]) = Object("Axle", Axle_attributes, vlist, mutate);
    axle = Axle([["diameter", 5], ["length", 10]]);
    values = obj_get_values_by_attrs(axle, ["length"]);
    // values == [10]

<br clear="all" /><br/>

**Example 3:** with no values set in the object, no value is returned for the attributes:

    include <object_common_functions.scad>
    Axle_attributes = ["diameter=i=5", "length=i=20"];
    function Axle(vlist=[], mutate=[]) = Object("Axle", Axle_attributes, vlist, mutate);
    axle = Axle();
    values = obj_get_values_by_attrs(axle, ["length", "diameter"]);
    // values == [undef, undef]

<br clear="all" /><br/>

**Example 4:** with no value set in the object for "length", the value from `defaults` is returned instead:

    include <object_common_functions.scad>
    Axle_attributes = ["diameter=i=5", "length=i=20"];
    function Axle(vlist=[], mutate=[]) = Object("Axle", Axle_attributes, vlist, mutate);
    axle = Axle(["diameter", 3);
    values = obj_get_values_by_attrs(axle, ["length", "diameter"], defaults=[12, 12]);
    // values == [12, 3]

<br clear="all" /><br/>

---

### Function: obj\_has\_value()

**Synopsis:** Test to see if an Object has any data in it

**Usage:** 

- obj_has_value(obj);

**Description:** 

Given an object, return `true` if any one of its attributes are defined. If no attributes
have a value defined, `obj_has_value()` returns `false`.

Note: `obj_has_value()` does not evaluate the values of an object using any accessors, there is no
conditional evaluation of the values done: objects that provide accessors with defaults
won't use those accessors here, and unset attribute values will be considered undefined.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle([]);
    retr = obj_has_value(axle);
    // retr is `false`

<br clear="all" /><br/>

**Example 2:** 

    include <object_common_functions.scad>
    axle = Axle([["length", 20]]);
    retr = obj_has_value(axle);
    // retr is `true`

<br clear="all" /><br/>

---

### Function: obj\_has()

**Synopsis:** Test to see if an Object has a particular attribute

**Usage:** 

- bool = obj_has(obj, name);

**Description:** 

Given an object `obj` and an accessor name `name`, return `true` if the object "can" access
that name, or `false` otherwise. An object need not have a specified value for the given name,
only the ability to access and refer to it; in other words, if the `name` exists in the Object's
TOC, then `obj_has()` will return true.

Essentially, this is a thinly wrapped `obj_toc_get_attr_names()`.

This might seem similar way to perl5's `can()` or python's `callable()`, but this is inaccurate:
`obj_has()` cannot test if the object is able to execute or call the given `name`; it can only
tell if the object has the given `name` as an attribute. The perl5 `exists()` or python `hasattr()`
functions would be more analagous to `obj_has()`.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.
`name`               | A string that may exist as an attribute for the Object. No default.

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle([["diameter", 10], ["length", 30]]);
    b = obj_has(axle, "diameter");
    // b == true

<br clear="all" /><br/>

**Example 2:** 

    include <object_common_functions.scad>
    axle = Axle([["diameter", 10], ["length", 30]]);
    b = obj_has(axle, "radius");
    // b == false

<br clear="all" /><br/>

---

## Subsection: Object Base Accessors

These are the Object attribute accessors; functions that "get" and "set" the
attribute values in the Object.

"Getting" an attribute's value from Object is pretty easy: take the attribute
name, look it up in the TOC to get its index, and use that index to get the
entry from the Object. If there's no value within the Object and a
default is available, return that instead. Works pretty much like every
other OO model out there, easy-peasy.
```openscad
   axle = Object("Axle", [["diameter", "i"], ["length", "i"]],
                         [["diameter", 10],  ["length", undef]]);
   echo( obj_accessor_get(axle, "diameter") );
   // ECHO: 10
```

"Setting" an attribute's value is a little more interesting, because OpenSCAD
doesn't let you change a variable after it's been declared: in other languages,
the data for a class or object is mutatable and liable to change, but in
OpenSCAD you can't do that. So: instead of returning the new value, or
a "you changed this value" success flag, setting an attribute's value returns
_an entirely new Object_. The new Object has the newly-set attribute value,
and the original Object is unmodified.
```openscad
   axle = Object("Axle", [["diameter", "i"], ["length", "i"]],
                         [["diameter", 10],  ["length", undef]]);
   echo( obj_accessor_get(axle, "length") );
   // ECHO: undef
   axle2 = obj_accessor_set(axle, "length", nv=30);
   echo( obj_accessor_get(axle2, "length") );
   // ECHO: 30
```

There's one mutatable accessor, `obj_accessor()`, that
can both `get` and `set` values by attribute name. There are also
two get- and set-specific accessors: `obj_accessor_get()` returns attributes in a
read-only manner; and, `obj_accessor_set()` returns a modifed object list after
setting the attribute to a new value. And, there is `obj_accessor_unset()`, to
set a named attribute explicitly to `undef` (essentially, a delete).

### Function: obj\_accessor()

**Synopsis:** Generic read/write attribute accessor

**Usage:** 

- obj_accessor(obj, name, <default=undef>, <nv=undef>);

**Usage:** to retrieve an attribute's value from an object:

- value = obj_accessor(obj, name);
- value = obj_accessor(obj, name, <default=undef>);

**Usage:** to set an attribute's value into an object:

- new_object = obj_accessor(obj, name, nv=new_value);

**Description:** 

Basic accessor for object attributes. Given an object `obj` and an attribute name `name`, operates on that attribute.
The operation depends on what other options are passed. Calls to `obj_accessor()` with an `nv` (new-value) option
defined will create a new object based on `obj` with the new value set for `name`, and then will return that
new object (a "set" operation).

Calls to `obj_accessor()` without the `nv` option will look the current value of `name` up in the object and
return it (a "get" operation). "Get" operations can provide a `default` option, for when values aren't set.
The precedence order for "gets" is: `object-stored-value || default-option || object-toc-stored-default || undef`:
if the value of `name` in the object is not defined, the value of the `default` option passed to `obj_accessor()`
will be returned; if there is no `default` option provided, the object's TOC default will be returned; if there is no TOC default
for the object, `undef` will be returned.


**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.
`name`               | The attribute name to access. The name must be present in `obj`'s TOC. No default.

<abbr title="These args must be used by name, ie: name=value">By&nbsp;Name</abbr> | What it does
-------------------- | ------------
`default`            | If provided, and if there is no existing value for `name` in the object `obj`, returns the value of `default` instead.
`nv`                 | If provided, `obj_accessor()` will update the value of the `name` attribute and return a new Object list. *The existing Object list is unmodified.*
`_consider_toc_default_values` | If enabled, TOC-stored defaults will be returned according to the mechanics above. If disabled with `false`, the TOC default for a given attribute will not be considered as a viable return value. Default: `true`


It's not an error to provide both `default` and `nv` in the same request, but doing so will yield a warning
nonetheless. If they're both present, `obj_accessor()` will act on the new value in `nv` and return a new object
list, and will neither evaluate nor set the value from `default`.

It's not an error to provide a `nv` argument that is `undef`; however, if you're unknowningly passing `undef` with `nv`
expecting it to clear the attribute in that object, or because you thought it was set to a value, `obj_accessor()`
won't know what you meant to do and will act as if you wanted to "get" the value for that attribute. To explicitly
clear an object's attribute, use `obj_accessor_unset()`. To explicitly set an attribute to a new value, use
`obj_accessor_set()` (which will error out if `nv` is not defined).

**Todo:** 

- when getting an attribute without a value and a default is provided, do a type check on the default value before returning

**Example 1:** direct "get" call to `obj_accessor()`:

    include <object_common_functions.scad>
    axle = Axle(["length", 30]);
    length = obj_accessor(axle, "length");
    // length == 30
    diameter = obj_accessor(axle, "diameter", default=10);
    // diameter == 10
    // (diameter is unset in the `axle` object, so the default of 10 is returned instead)

<br clear="all" /><br/>

**Example 2:** direct "set" calls to `obj_accessor()`:

    include <object_common_functions.scad>
    axle = Axle(["length", 30]);
    new_axle = obj_accessor(axle, "length", nv=6);
    // new_axle's `length` value is now 6.
    // axle's `length` value is still 30.

<br clear="all" /><br/>

**Example 3:** gotcha when providing `undef` as a new-value:

    include <object_common_functions.scad>
    axle = Axle([["diameter", 10], ["length", 30]]);
    new_axle = obj_accessor(axle, "length", nv=undef);
    // new_axle == 6, because obj_accessor() didn't see a value for `nv`, and instead of changing "length", its value was returned

<br clear="all" /><br/>

**Example 4:** providing a class-specific "glue" accessor:

    include <object_common_functions.scad>
    function axle_acc(axle, name, default=undef, nv=undef) = obj_accesor(axle, name, default, nv);
    // ..
    axle = Axle([["diameter", 10], ["length", 30]]);
    dia = axle_acc(axle, "diameter");
    // dia == 10

<br clear="all" /><br/>

**Example 5:** providing a class- and attribute-specific "glue" accessor:

    include <object_common_functions.scad>
    function axle_diameter(axle, default=undef, nv=undef) = obj_accessor(axle, "diameter", default=default, nv=nv);
    // ...
    axle = Axle([["diameter", 10], ["length", 30]]);
    diameter = axle_diameter(axle);
    // diameter == 10
    new_axle = axle_diameter(axle, nv=9);
    // new_axle == [9, 30]

<br clear="all" /><br/>

---

### Function: obj\_accessor\_get()

**Synopsis:** Generic read-only attribute accessor

**Usage:** 

- value = obj_accessor_get(obj, name, <default=undef>);

**Description:** 

Basic "get" accessor for Objects. Given an object `obj` and attribute name `name`, `obj_accessor_get()` will look the current
value of `name` up in the object and return it (a "get" operation).

`obj_accessor_get()` is a simplified wrap around `obj_accessor()`, and the mechanics on how values are returned
are the same. "Get" operations can provide a `default` option, for when values aren't set.
The precedence order for "gets" is: `object-stored-value || default-option || object-toc-stored-default || undef`:
if the value of `name` in the object is not defined, the value of the `default` option passed to `obj_accessor_get()`
will be returned; if there is no `default` option provided, the object's TOC default will be returned; if there is no TOC default
for the object, `undef` will be returned.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.
`name`               | The attribute name to access. The name must be present in `obj`'s TOC.

<abbr title="These args must be used by name, ie: name=value">By&nbsp;Name</abbr> | What it does
-------------------- | ------------
`default`            | If provided, and if there is no existing value for `name` in the object `obj`, returns the value of `default` instead.
`_consider_toc_default_values` | If enabled, TOC-stored defaults will be returned according to the mechanics above. If disabled with `false`, the TOC default for a given attribute will not be considered as a viable return value. Default: `true`


Note that `obj_accessor_get()` will accept a `nv` option, to make writing accessor glue easier, but
that `nv` option won't be evaluated or used.

**Example 1:** direct calls to `obj_accessor_get()`:

    include <object_common_functions.scad>
    length = obj_accessor_get(axle, "length");

<br clear="all" /><br/>

**Example 2:** passing `nv` yields no change:

    include <object_common_functions.scad>
    retr = obj_accessor_get(axle, "length", nv=25);
    // retr == 30 (or, whatever the Axle's `length` previously was; the `nv` option is ignored)

<br clear="all" /><br/>

**Example 3:** providing a class- and attribute-specific "glue" read-only accessor:

    include <object_common_functions.scad>
    function get_axle_length(axle, default=undef) = obj_accesor_get(axle, "length", default=default);
    // ..
    axle = Axle([["diameter", 10], ["length", 30]]);
    length = get_axle_length(axle);
    // length == 30

<br clear="all" /><br/>

---

### Function: obj\_accessor\_set()

**Synopsis:** Generic write-only attribute accessor

**Usage:** 

- new_obj = obj_accessor_set(obj, name, nv);

**Description:** 

Basic "set" accessor for Objects. Given an object `obj`, an attribute name `name`, and a new value `nv` for that
attribute, `obj_accessor_set()` will return a new Object list with the updated value for that attribute.
**The existing Object list is unmodified,** and a wholly new Object with the new value is returned instead.

It is an error to call `obj_accessor_set()` without a new value (`nv`) passed. If the value of the attribute `name`
needs to be removed, use `obj_accessor_unset()` instead.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.
`name`               | The attribute name to access. The name must be present in `obj`'s TOC.
`nv`                 | If provided, `obj_accessor_set()` will update the value of the `name` attribute and return a new Object list. *The existing Object list is unmodified.*


Note that `obj_accessor_set()` will accept a `default` option, to make writing accessor
glue easier, but it won't be evaluated or used.

**Example 1:** direct call to `obj_accessor_set()`

    include <object_common_functions.scad>
    new_axle = obj_accessor_set(axle, "length", nv=20);
    // new_axle's `length` attribute is now 20

<br clear="all" /><br/>

**Example 2:** providing a class- and attribute-specific "glue" write-only accessor:

    include <object_common_functions.scad>
    function set_axle_length(axle, nv) = obj_accessor_set(axle, "length", nv);
    // ..
    axle = Axle([["diameter", 10], ["length", 30]]);
    new_axle = set_axle_length(axle, 40);
    // new_axle == [["Axle", "diameter", "length"], 10, 40];

<br clear="all" /><br/>

**Example 3:** gotchas when setting undefined values with `obj_accessor()`:

    include <object_common_functions.scad>
    // Setting no value in `nv` will *not* do what you want!
    function set_axle_length(axle, nv=undef) = obj_accessor(axle, "length", nv);
    axle = Axle([["diameter", 10], ["length", 30]]);
    new_axle = set_axle_length(axle);
    // new_axle == 30  //<--- This is the `length` value, NOT a new object.
    // Because the `nv` option wasn't provided, the call arrived into `obj_accessor()` as `undef`, and
    // was treated as a "get".

<br clear="all" /><br/>

---

### Function: obj\_accessor\_unset()

**Synopsis:** Generic attribute deleter

**Usage:** 

- new_obj = obj_accessor_unset(obj, name);

**Description:** 

Basic "delete" accessor for Objects. A new Object will be returned
with the un-set attribute value. **The existing Object list is unmodified,** and a
wholly new Object list with the unset value is returned instead.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.
`name`               | The attribute name to access. The name must be present in `obj`'s TOC.

**Example 1:** 

    include <object_common_functions.scad>
    axle = Axle([["diameter", 10], ["length", 30]]);
    new_axle = obj_accessor_unset(axle, "length");
    // new_axle == [["Axle", "diameter", "length"], 10, undef];

<br clear="all" /><br/>

---

## Subsection: Managing Lists of Objects

These are functions to help manage lists or collections of Objects. In most cases,
standard list manipulation functions work fine, but when you need to select or act
on a subset of Objects based on their attribute values, turn here.

### Function: obj\_select()

**Synopsis:** Select Objects from a list based on their position in that list

**Usage:** 

- list = obj_select(obj_list, idxs);

**Description:** 

Given a list of objects `obj_list` and a list of element indexes `idxs`, returns the
objects in `obj_list` identified by their index position `idx`.

The Objects need not be all of the same object type.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj_list`           | A list of Objects
`idxs`               | A list of positional index integers


It's probably a really bad idea to give a list of `idxs` that doesn't match the
length of `obj_list`.

**Todo:** 

- turns out this is just a very thinly wrapped select(). Is there a reason to keep this?

---

### Function: obj\_select\_by\_attr\_defined()

**Synopsis:** Select Objects from a list if they have a particular attribute defined

**Usage:** 

- list = obj_select_by_attr_defined(obj_list, attr);

**Description:** 

Given a list of Objects `obj_list` and an attribute name `attr`, return a list of
all the Objects in `obj_list` that have the attribute `attr` defined.
The Objects are returned in the order they appear in `obj_list`.
The returned `list` of Objects may not be the same length as `obj_list`. The returned
list `list` may have no elements in it.

The list of Objects need not be all of the same type.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj_list`           | A list of Objects
`attr`               | An attribute name

---

### Function: obj\_select\_by\_attr\_value()

**Synopsis:** Select Objects from a list based on the value of a specified attribute

**Usage:** 

- list = obj_select_by_attr_value(obj_list, attr, value);

**Description:** 

Given an list of Objects `obj_list`, an attribute name `attr`, and a comparison value `value`, return
a list of all Objects in `obj_list` whose value for `attr` matches `value`.
The Objects are returned in the order they appear in `obj_list`.

The Objects in `obj_list` need not be all of the same type.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj_list`           | A list of Objects
`attr`               | An attribute name
`value`              | A comparison value

---

### Function: obj\_sort\_by\_attribute()

**Synopsis:** Sort a list of Objects based on a specified attribute

**Usage:** 

- list = obj_sort_by_attribute(obj_list, attr);

**Description:** 

Given a list of Objects `obj_list` and an attribute name `attr`, sort the list
of objects by the value of their attribute `attr` and return that list.

Objects listed in `obj_list` need not be all of the same type.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj_list`           | A list of Objects
`attr`               | An attribute name

---

### Function: obj\_select\_values\_from\_obj\_list()

**Synopsis:** Get a list of values for one attribute out of a list of Objects

**Usage:** 

- list = obj_select_values_from_obj_list(obj_list, attr);
- list = obj_select_values_from_obj_list(obj_list, attr, <default=undef>);

**Description:** 

Given a list of Objects `obj_list` and an attribute name `attr`, return
a list of all the values of `attr` in the Objects in `obj_list`. The
values are returned in the order they appear in `obj_list`.

The Objects in `obj_list` need not be all the same type.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj_list`           | A list of Objects
`attr`               | An attribute name

<abbr title="These args must be used by name, ie: name=value">By&nbsp;Name</abbr> | What it does
-------------------- | ------------
`default`            | A value to be used as a default for Objects that do not have their attribute `attr` set. Default: `undef`

---

### Function: obj\_regroup\_list\_by\_attr()

**Synopsis:** Group a list of Objects based on a specified attribute

**Usage:** 

- list = obj_regroup_list_by_attr(obj_list, attr);

**Description:** 

Given a list of Objects `obj_list` and an attribute name `attr`,
return a list of groups of the Objects in `obj_list` grouped
by defined and unique values of `attr`.

The groupings of Objects are returned in no particular order.

Objects listed in `obj_list` need not be all of the same type.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj_list`           | A list of Objects
`attr`               | An attribute name


If an Object within `obj_list` has the attribute `attr` but
it is neither defined nor has a default value, it will not
be grouped. Grouping Objects with an `undef` value for the
attribute is something that'd be *nice*; however, the
functions `obj_regroup_list_by_attr()` depends on do not
today support selecting Objects on an undefined attribute.

---

### Function: obj\_select\_by\_attrs\_values()

**Synopsis:** Select Objects from a list based on one or more sets of attribute-value pairs

**Usage:** 

- list = obj_select_by_attrs_values(obj_list, arglist);

**Description:** 

Given a list of Objects `obj_list` and a list of selectors `arglist`,
recursively examine `obj_list` to select items that match each selector, and
return those elements as `list`. The elements in `list` are returned in
the order they appear in `obj_list`.

For `obj_select_by_attrs_values()`, the `arglist` list of selectors is a collection of `[attr, value]`
lists that are used to exclude items from `obj_list`. `attr` is the object attribute
to examine, and `value` is the value that it must match in order to be returned.
In brief, `obj_select_by_attrs_values()` is calling `obj_select_by_attr_value()`
for each pairing in `arglist` against the same `obj_list` over and over, ideally
reducing the number of elements in `obj_list` to get the desired set. *(You could
probably achieve the same by getting the results of `obj_select_by_attr_value()`
for each selector, and then calculating the intersection of all those results;
however, `obj_select_by_attrs_values()` is probably going to be faster, since
`obj_list` is likely to be shortened for each recurively-examined selector.)*

The Objects in `obj_list` need not be all the same type, however they all
need to support the `arglist` selectors.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj_list`           | A list of Objects
`arglist`            | A list of `[attr, value]` lists, where: `attr` is an attribute name; and, `value` is a comparison value

---

### Function: obj\_list\_debug\_obj()

**Synopsis:** Run `obj_debug_obj()` against a list of Objects

**Usage:** 

- list = obj_list_debug_obj(obj_list);

**Description:** 

Given a list of Objects `obj_list`, run `obj_debug_obj()` on each
Object, and return their output as a list.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj_list`           | A list of Objects

---

## Subsection: Object Attribute Data Types



### Constant: ATTRIBUTE\_DATA\_TYPES

**Synopsis:** Known data types

**Description:** 

A list of known attribute data types. "Types" in this context are
single-character symbols that indicate what the attribute is
meant to hold.

**Attributes:** 

Attribute Name | What It Represents
-------------- | ------------------
`s`                  | literal strings. Example: `"a string"`. *(Note: Strings are always assigned with quotes and we show that here, but the quotes are not part of the string.)*
`i`                  | integers. Example: `1`
`b`                  | booleans. Example: `true`
`l`                  | lists. There is no restriction on list length or content. Example: `[1, 2, "abc"]`
`u`                  | undefined. Example: `undef`
`o`                  | objects. Objects in this context lists that are expected to have a valid TOC as their first element. Example: `[["Object", ["attribute", "b"]], undef]`

---

### Function: obj\_type\_is\_valid()

**Synopsis:** Test to see if a given data type is valid

**Usage:** 

- obj_type_is_valid(type);

**Description:** 

Given a type, returns `true` if the type is found within ATTRIBUTE_DATA_TYPES, or false otherwise.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`type`               | the type of data to check. No default.

---

### Function: obj\_type\_check\_value()

**Synopsis:** Test if a specified attribute matches its data type

**Usage:** 

- obj_type_check_value(obj, name, value);

**Description:** 

Given a valid object, an attribute `name`, and a `value`, check to see if the
value is the same data type as the attribute's type for that Object. If the
provided value matches, `obj_type_check_value()` returns true.
Returns false otherwise.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`obj`                | An Object list. No default.
`name`               | An attribute name that exists within `obj`. No default.
`value`              | A value to compare against `name`'s data type. No default.

**Todo:** 

- figure out if we care about enforcing object types (eg, `["attr-name", "o:Axle"]`)

---

## Section: Support Functions

These are pulled directly from the 507 Project. To keep warnings down,
they're prefixed with an underscore (`_`), but otherwise are direct copies.

The remainder of the functions that this LibFile relies on are present in
BOSL2, all from the set of functions that make managing lists in OpenSCAD easier. They are:
`flatten()`, `in_list()`, `list_insert()`, `list_pad()`, `list_set()`, `list_shape()`, and `list_to_matrix()`.

### Function: \_defined()

**Synopsis:** Good all-purpose "is this variable defined?" function

**Usage:** 

- _defined(value);

**Description:** 

Given a variable, return true if the variable is defined.
This doesn't differenate `true` vs `false` - `false` is still defined.
`_defined()` tests to see if a string value is something other than `undef`,
or a list value is something other than `[]` (an empty list).
*Mnem: this tests if the var has a value.*

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`value`              | The thing to test definition.

**Example 1:** 

    include <object_common_functions.scad>
    _defined(undef);  // Returns: false
    _defined(1);      // Returns: true
    _defined(0);      // Returns: true
    _defined(-1);     // Returns: true
    _defined("a");    // Returns: true
    _defined([]);     // Returns: false
    _defined(true);   // Returns: true
    _defined(false);  // Returns: true

<br clear="all" /><br/>

---

### Function: \_first()

**Synopsis:** Return the first "defined" value in a list

**See Also:** [\_defined()](#function-_defined)

**Usage:** 

- _first(list);

**Description:** 

Given a list of values, returns the first defined (as per `_defined()`) in the list.
Because we're using `_defined()` to test each value in the list,
`false` is a valid candidate for return.

If there's no suitable element that can be returned, `_first()` returns undef.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`list`               | The list from which to examine for the first defined item. `list` can be comprised of any variable type that is testable by `_defined()`.

**Example 1:** 

    include <object_common_functions.scad>
    _first([undef, "a"]);       // Returns: "a"
    _first([0, 1]);             // Returns: 0         (because 0 is defined)
    _first([false, 1]);         // Returns: false     (because false is defined)
    _first([[]], "a"]);         // Returns: "a"       (because an empty list is undefined)
    _first([undef, [[]]);       // Returns: undef     (because there is no valid, defined element)

<br clear="all" /><br/>

---

### Function: \_defined\_len()

**Synopsis:** Return the number of defined elements in a list

**See Also:** [\_defined()](#function-_defined)

**Usage:** 

- _defined_len(list);

**Description:** 

Given a list of values, returns the number of defined elements in that
list. If there are no elements, or if all elements are undefined, returns `0`.

**Arguments:** 

<abbr title="These args can be used by position or by name.">By&nbsp;Position</abbr> | What it does
-------------------- | ------------
`list`               | A list of items to count. `list` can be comprised of any variable type that is testable by `_defined()`.

**Example 1:** 

    include <object_common_functions.scad>
    _defined_len([0, 1, 2]);         // Returns: 3
    _defined_len([undef, 1, 2]);     // Returns: 2

<br clear="all" /><br/>

---

