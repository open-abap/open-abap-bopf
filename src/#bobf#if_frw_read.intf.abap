INTERFACE /bobf/if_frw_read PUBLIC.

  METHODS convert_altern_key
    IMPORTING
      iv_node_key          TYPE /bobf/obm_node_key
      iv_altkey_key        TYPE simple
      iv_target_altkey_key TYPE simple OPTIONAL
      it_key               TYPE INDEX TABLE OPTIONAL
      iv_before_image      TYPE boole_d DEFAULT abap_false
      iv_invalidate_cache  TYPE boole_d DEFAULT abap_false
    EXPORTING
      et_result            TYPE ANY TABLE
      et_key               TYPE INDEX TABLE.

  METHODS get_root_key
    IMPORTING
      iv_node         TYPE /bobf/obm_node_key
      it_key          TYPE /bobf/t_frw_key
      iv_before_image TYPE boole_d DEFAULT abap_false
    EXPORTING
      et_target_key   TYPE /bobf/t_frw_key
      et_key_link     TYPE ANY TABLE
      et_failed_key   TYPE /bobf/t_frw_key.

  METHODS retrieve
    IMPORTING
      iv_node                 TYPE /bobf/obm_node_key
      it_key                  TYPE /bobf/t_frw_key
      iv_before_image         TYPE boole_d DEFAULT abap_false
      iv_fill_data            TYPE boole_d DEFAULT abap_true
      it_requested_attributes TYPE /bobf/t_frw_name OPTIONAL
    EXPORTING
      eo_message              TYPE REF TO /bobf/if_frw_message
      et_data                 TYPE INDEX TABLE
      et_failed_key           TYPE /bobf/t_frw_key
      et_node_cat             TYPE ANY TABLE.

  METHODS retrieve_by_association
    IMPORTING
      iv_node                 TYPE /bobf/obm_node_key
      it_key                  TYPE /bobf/t_frw_key
      iv_association          TYPE /bobf/obm_assoc_key
      is_parameters           TYPE REF TO data OPTIONAL
      it_filtered_attributes  TYPE /bobf/t_frw_name OPTIONAL
      iv_fill_data            TYPE boole_d DEFAULT abap_false
      iv_before_image         TYPE boole_d DEFAULT abap_false
      it_requested_attributes TYPE /bobf/t_frw_name OPTIONAL
    EXPORTING
      eo_message              TYPE REF TO /bobf/if_frw_message
      et_data                 TYPE INDEX TABLE
      et_key_link             TYPE ANY TABLE
      et_target_key           TYPE /bobf/t_frw_key
      et_failed_key           TYPE /bobf/t_frw_key.

  METHODS compare
    IMPORTING
      iv_node_key        TYPE /bobf/obm_node_key
      it_key             TYPE /bobf/t_frw_key
      iv_fill_attributes TYPE boole_d DEFAULT abap_false
      iv_scope           TYPE simple OPTIONAL
    EXPORTING
      eo_change          TYPE REF TO object.

ENDINTERFACE.
