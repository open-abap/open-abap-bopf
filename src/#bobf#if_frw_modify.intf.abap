INTERFACE /bobf/if_frw_modify PUBLIC.

  DATA mv_process_immediately_allowed TYPE boole_d READ-ONLY.

  METHODS create
    IMPORTING
      iv_node            TYPE /bobf/obm_node_key
      iv_key             TYPE /bobf/conf_key OPTIONAL
      iv_node_cat        TYPE simple OPTIONAL
      is_data            TYPE REF TO data OPTIONAL
      it_changed_fields  TYPE /bobf/t_frw_name OPTIONAL
      iv_assoc_key       TYPE /bobf/obm_assoc_key OPTIONAL
      iv_source_node_key TYPE /bobf/obm_node_key OPTIONAL
      iv_source_key      TYPE /bobf/conf_key OPTIONAL
      iv_root_key        TYPE /bobf/conf_key OPTIONAL
    EXPORTING
      ev_key             TYPE /bobf/conf_key.

  METHODS delete
    IMPORTING
      iv_node     TYPE /bobf/obm_node_key
      iv_key      TYPE /bobf/conf_key OPTIONAL
      it_key      TYPE /bobf/t_frw_key OPTIONAL
      iv_root_key TYPE /bobf/conf_key OPTIONAL.

  METHODS do_action
    IMPORTING
      iv_act_key              TYPE /bobf/act_key
      it_key                  TYPE /bobf/t_frw_key
      is_parameters           TYPE REF TO data OPTIONAL
    EXPORTING
      eo_message              TYPE REF TO /bobf/if_frw_message
      et_failed_key           TYPE /bobf/t_frw_key
      ev_static_action_failed TYPE abap_bool
      eo_change               TYPE REF TO object
      et_data                 TYPE INDEX TABLE.

  METHODS do_modify
    IMPORTING
      it_modification TYPE ANY TABLE.

  METHODS end_modify
    IMPORTING
      iv_process_immediately TYPE boole_d OPTIONAL
    EXPORTING
      eo_message             TYPE REF TO /bobf/if_frw_message
      eo_change              TYPE REF TO object.

  METHODS notify_change
    IMPORTING
      iv_node_key    TYPE /bobf/obm_node_key
      iv_key         TYPE /bobf/conf_key OPTIONAL
      it_key         TYPE /bobf/t_frw_key OPTIONAL
      iv_change_mode TYPE simple OPTIONAL.

  METHODS notify_association_change
    IMPORTING
      iv_node_key  TYPE /bobf/obm_node_key
      iv_key       TYPE /bobf/conf_key OPTIONAL
      it_key       TYPE /bobf/t_frw_key OPTIONAL
      iv_assoc_key TYPE /bobf/obm_assoc_key OPTIONAL.

  METHODS notify_property_change
    IMPORTING
      iv_node_key               TYPE /bobf/obm_node_key
      iv_key                    TYPE /bobf/conf_key OPTIONAL
      it_key                    TYPE /bobf/t_frw_key OPTIONAL
      iv_node_changed           TYPE boole_d DEFAULT abap_false
      iv_node_attribute_changed TYPE boole_d DEFAULT abap_false
      iv_association_changed    TYPE boole_d DEFAULT abap_false
      iv_action_changed         TYPE boole_d DEFAULT abap_false.

  METHODS update
    IMPORTING
      iv_node           TYPE /bobf/obm_node_key
      iv_key            TYPE /bobf/conf_key
      iv_root_key       TYPE /bobf/conf_key OPTIONAL
      is_data           TYPE REF TO data
      it_changed_fields TYPE /bobf/t_frw_name OPTIONAL.

ENDINTERFACE.
