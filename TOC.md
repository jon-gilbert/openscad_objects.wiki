# Table of Contents

## List of Files

**Miscellaneous:** 

- [object\_common\_functions.scad](#1-object_common_functionsscad) ([docs](object_common_functions.scad))
Functions for creating and accessing object-like lists.

## 1. [object\_common\_functions.scad](object_common_functions.scad)

Functions for creating and accessing object-like lists.  
- [Object Functions](object_common_functions.scad#section-object-functions)  
    - [Object Table-of-Contents Functions](object_common_functions.scad#subsection-object-table-of-contents-functions)
    - [Object Base Accessors](object_common_functions.scad#subsection-object-base-accessors)
    - [Managing Lists of Objects](object_common_functions.scad#subsection-managing-lists-of-objects)
    - [Object Attribute Data Types](object_common_functions.scad#subsection-object-attribute-data-types)

    - [`Object()`](object_common_functions.scad#function-object) Func
    - [`obj_is_obj()`](object_common_functions.scad#function-obj_is_obj) Func
    - [`obj_is_valid()`](object_common_functions.scad#function-obj_is_valid) Func
    - [`obj_debug_obj()`](object_common_functions.scad#function-obj_debug_obj) Func
    - [`obj_build_toc()`](object_common_functions.scad#function-obj_build_toc) Func
    - [`obj_toc()`](object_common_functions.scad#function-obj_toc) Func
    - [`obj_toc_get_type()`](object_common_functions.scad#function-obj_toc_get_type) Func
    - [`obj_toc_get_attributes()`](object_common_functions.scad#function-obj_toc_get_attributes) Func
    - [`obj_toc_get_attr_names()`](object_common_functions.scad#function-obj_toc_get_attr_names) Func
    - [`obj_toc_get_attr_types()`](object_common_functions.scad#function-obj_toc_get_attr_types) Func
    - [`obj_toc_get_attr_defaults()`](object_common_functions.scad#function-obj_toc_get_attr_defaults) Func
    - [`obj_toc_attr_len()`](object_common_functions.scad#function-obj_toc_attr_len) Func
    - [`obj_toc_get_attr_type_by_name()`](object_common_functions.scad#function-obj_toc_get_attr_type_by_name) Func
    - [`obj_toc_get_attr_type_by_id()`](object_common_functions.scad#function-obj_toc_get_attr_type_by_id) Func
    - [`obj_toc_get_attr_default_by_name()`](object_common_functions.scad#function-obj_toc_get_attr_default_by_name) Func
    - [`obj_toc_get_attr_default_by_id()`](object_common_functions.scad#function-obj_toc_get_attr_default_by_id) Func
    - [`obj_toc_attr_id_by_name()`](object_common_functions.scad#function-obj_toc_attr_id_by_name) Func
    - [`obj_toc_attr_name_by_id()`](object_common_functions.scad#function-obj_toc_attr_name_by_id) Func
    - [`attr_arglist_to_vlist()`](object_common_functions.scad#function-attr_arglist_to_vlist) Func
    - [`attr_type_default_from_string_or_pairs()`](object_common_functions.scad#function-attr_type_default_from_string_or_pairs) Func
    - [`obj_get_values()`](object_common_functions.scad#function-obj_get_values) Func
    - [`obj_has_value()`](object_common_functions.scad#function-obj_has_value) Func
    - [`obj_has()`](object_common_functions.scad#function-obj_has) Func
    - [`obj_accessor()`](object_common_functions.scad#function-obj_accessor) Func
    - [`obj_accessor_get()`](object_common_functions.scad#function-obj_accessor_get) Func
    - [`obj_accessor_set()`](object_common_functions.scad#function-obj_accessor_set) Func
    - [`obj_accessor_unset()`](object_common_functions.scad#function-obj_accessor_unset) Func
    - [`obj_select()`](object_common_functions.scad#function-obj_select) Func
    - [`obj_select_by_attr_defined()`](object_common_functions.scad#function-obj_select_by_attr_defined) Func
    - [`obj_select_by_attr_value()`](object_common_functions.scad#function-obj_select_by_attr_value) Func
    - [`obj_sort_by_attribute()`](object_common_functions.scad#function-obj_sort_by_attribute) Func
    - [`obj_select_values_from_obj_list()`](object_common_functions.scad#function-obj_select_values_from_obj_list) Func
    - [`obj_regroup_list_by_attr()`](object_common_functions.scad#function-obj_regroup_list_by_attr) Func
    - [`obj_select_by_attrs_values()`](object_common_functions.scad#function-obj_select_by_attrs_values) Func
    - [`obj_list_debug_obj()`](object_common_functions.scad#function-obj_list_debug_obj) Func
    - [`ATTRIBUTE_DATA_TYPES`](object_common_functions.scad#constant-attribute_data_types) Const
    - [`obj_type_is_valid()`](object_common_functions.scad#function-obj_type_is_valid) Func
    - [`obj_type_check_value()`](object_common_functions.scad#function-obj_type_check_value) Func
    
- [Support Functions](object_common_functions.scad#section-support-functions)  
    - [`_defined()`](object_common_functions.scad#function-_defined) Func
    - [`_first()`](object_common_functions.scad#function-_first) Func
    - [`_defined_len()`](object_common_functions.scad#function-_defined_len) Func
    

