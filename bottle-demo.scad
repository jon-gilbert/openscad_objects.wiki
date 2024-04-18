include <BOSL2/std.scad>
include <BOSL2/beziers.scad>
include <BOSL2/rounding.scad>
include <object_common_functions.scad>

$fa=12;

// Defaults: Bordeaux Style, Model #CWA-018, 750 ML, Antique Green
BAttrs = [
    "total_height=i=322",

    // the head aspects: this sits above the bottle's neck.
    "head_height=i=18",  // derivable (from total_height - sum(neck_height, shoulder_height, body_height))
    "head_diam=i=27.2",
    "head_rounding=i=2.5",
    "head_top_height=i=6",
    "head_id=i=18.5",
    "head_collar_height=i=10",
    "head_collar_diam=i=29.2",
    "head_collar_rounding=i=0.5",
    "head_bottom_height=i=2",
    "head_bottom_diam=i=27.5",

    // the neck aspeects: the neck sits between the head and the bottle's shoulder
    // `neck_top_diam` is the same as `head_bottom_diam`. 
    "neck_height=i",  // no default for #CWA-018 // derivable (from total_height - sum(shoulder_height, head_height, body_height))
    "neck_bottom_diam=i=31.5",

    // the bottle's shoulder: it's that annoying curvy part between the neck and the body
    // `shoulder_top_diam` is the same as `neck_bottom_diam`
    "shoulder_height=i=45",  // derivable (from total_height - sum(neck_height, head_height, body_height))
    "shoulder_bottom_diam=i=73.15",

    // the bottle's body: it's everything below the shoulder
    "body_height=i=175", // derivable (from total_height - sum(neck_height, head_height, shoulder_height))
    "body_top_diam=i=73",
    "body_bottom_diam=i=73",
    "body_bottom_rounding=i=5",

    // the punt, or that curved divot in the base of the body:
    "punt_height=i=22",
    "punt_indent_diam=i=40",

    ];
    
function Bottle(vlist=[], mutate=[]) = Object("Bottle", BAttrs, vlist=vlist, mutate=mutate);

function total_height(o, default=undef, nv=undef) = obj_accessor(o, "total_height", default=default, nv=nv);

function head_height(o, default=undef, nv=undef) = derivable_from(o, "head_height", ["total_height"], ["neck_height", "shoulder_height", "body_height"], default=default, nv=nv);
function head_diam(o, default=undef, nv=undef) = obj_accessor(o, "head_diam", default=default, nv=nv);
function head_rounding(o, default=undef, nv=undef) = obj_accessor(o, "head_rounding", default=default, nv=nv);
function head_top_height(o, default=undef, nv=undef) = obj_accessor(o, "head_top_height", default=default, nv=nv);
function head_id(o, default=undef, nv=undef) = obj_accessor(o, "head_id", default=default, nv=nv);
function head_collar_height(o, default=undef, nv=undef) = obj_accessor(o, "head_collar_height", default=default, nv=nv);
function head_collar_diam(o, default=undef, nv=undef) = obj_accessor(o, "head_collar_diam", default=default, nv=nv);
function head_collar_rounding(o, default=undef, nv=undef) = obj_accessor(o, "head_collar_rounding", default=default, nv=nv);
function head_bottom_height(o, default=undef, nv=undef) = obj_accessor(o, "head_bottom_height", default=default, nv=nv);
function head_bottom_diam(o, default=undef, nv=undef) = obj_accessor(o, "head_bottom_diam", default=default, nv=nv);

function neck_top_diam(o, default=undef) = head_bottom_diam(o, default=default);
function neck_height(o, default=undef, nv=undef) = derivable_from(o, "neck_height", ["total_height"], ["head_height", "shoulder_height", "body_height"], default=default, nv=nv);
function neck_bottom_diam(o, default=undef, nv=undef) = obj_accessor(o, "neck_bottom_diam", default=default, nv=nv);

function shoulder_top_diam(o, default=undef) = neck_bottom_diam(o, default=default);
function shoulder_height(o, default=undef, nv=undef) = derivable_from(o, "shoulder_height", ["total_height"], ["head_height", "neck_height", "body_height"], default=default, nv=nv);
function shoulder_bottom_diam(o, default=undef, nv=undef) = obj_accessor(o, "shoulder_bottom_diam", default=default, nv=nv);

function body_top_diam(o, default=undef, nv=undef) = obj_accessor(o, "body_top_diam", default=default, nv=nv);
function body_height(o, default=undef, nv=undef) = derivable_from(o, "body_height", ["total_height"], ["head_height", "neck_height", "shoulder_height"], default=default, nv=nv);
function body_bottom_diam(o, default=undef, nv=undef) = obj_accessor(o, "body_bottom_diam", default=default, nv=nv);
function body_bottom_rounding(o, default=undef, nv=undef) = obj_accessor(o, "body_bottom_rounding", default=default, nv=nv);

function punt_height(o, default=undef, nv=undef) = obj_accessor(o, "punt_height", default=default, nv=nv);
function punt_indent_diam(o, default=undef, nv=undef) = _first([obj_accessor(o, "punt_indent_diam", default=default, nv=nv), body_bottom_diam(o) * 0.1 ]);



function derivable_from(o, attr, md_names=[], sd_names=[], default=undef, nv=undef) = 
    let(
        md = sum_obj_attrs(o, md_names),
        sd = sum_obj_attrs(o, sd_names),
        accessor_val = obj_accessor_get(o, attr, default=default), 
        obj_or_val = (_defined(nv))
            ? obj_accessor(o, attr, default=default, nv=nv)
            : (_defined(accessor_val))
                ? accessor_val
                : md - sd
    )
    obj_or_val;

function sum_obj_attrs(o, attr_names) = 
    let(
        vals = obj_get_values_by_attrs(o, attr_names),
        vals_ = [for (val=vals) (val == undef) ? 0 : val],
    )
    sum(concat(vals_, [0]));

function obj_get_values_by_attrs(o, attr_names) = [for (name=attr_names) obj_accessor_get(o, name)];




// --------

// bezier path -> path -> offset_stroke -> region -> rotate_sweep

function bottle_bezpath(b) = 
    flatten([
        bez_begin([0, punt_height(b)], [punt_indent_diam(b)/8, 0]),  // 0    
        bez_tang([punt_indent_diam(b)/4, punt_height(b)/2], [0, -punt_height(b)/4]),  // 1
        bez_tang([punt_indent_diam(b)/2, 0], [punt_indent_diam(b)/5, 0]),  // 2
        bez_tang([body_bottom_diam(b)/2, body_bottom_rounding(b)], [0, body_bottom_rounding(b)]),   // 3
        bez_tang([body_top_diam(b)/2, body_height(b)], [0, shoulder_height(b)/2]),   // 4
        bez_tang([shoulder_top_diam(b)/2, shoulder_height(b) + body_height(b)], [0, shoulder_height(b)/2]),  // 5
        bez_tang([neck_top_diam(b)/2,  neck_height(b) + shoulder_height(b) + body_height(b)], [0, -0.1], [0, 0.1]),  // 6
        bez_joint([head_diam(b)/2, head_bottom_height(b) + neck_height(b) + shoulder_height(b) + body_height(b)], [0, -1], [1, 0]),  // 7
        bez_joint([head_collar_diam(b)/2, head_bottom_height(b) + neck_height(b) + shoulder_height(b) + body_height(b)], [-1, 0], [0, 1]),  // 8
        bez_joint([head_collar_diam(b)/2, head_collar_height(b) + head_bottom_height(b) + neck_height(b) + shoulder_height(b) + body_height(b)], [0, -1], [-1, 0]),  // 9
        bez_joint([head_diam(b)/2, head_collar_height(b) + head_bottom_height(b) + neck_height(b) + shoulder_height(b) + body_height(b)], [-0.01, 0], [0, 1]),  // 10
        bez_end([head_diam(b)/2, head_top_height(b) + head_collar_height(b) + head_bottom_height(b) + neck_height(b) + shoulder_height(b) + body_height(b)], [0, -1])  // 11
    ]);


bp = bottle_bezpath(Bottle()); 
debug_bezier(bp, 0.2); 


// --------

module bottle(b, anchor=CENTER, spin=0, orient=UP) {
    vnf = rotate_sweep(bezpath_curve(bezpath_close_to_axis(bottle_bezpath(b), "Y")));
    attachable(anchor, spin, orient, vnf=vnf) {
        vnf_polyhedron(vnf);
        children();
    }
}

back_half(s=400)
    bottle(Bottle());

