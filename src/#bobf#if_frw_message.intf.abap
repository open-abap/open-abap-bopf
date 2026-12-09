INTERFACE /bobf/if_frw_message PUBLIC.

  METHODS add
    IMPORTING
      io_message TYPE REF TO /bobf/if_frw_message.

  METHODS add_cm
    IMPORTING
      io_message TYPE REF TO object OPTIONAL
      it_message TYPE ANY TABLE OPTIONAL
    PREFERRED PARAMETER io_message.

  METHODS add_cm_with_new_location
    IMPORTING
      io_message                  TYPE REF TO object
      iv_new_bopf_location        TYPE /bobf/conf_key OPTIONAL
      is_new_origin_location      TYPE any OPTIONAL
      it_new_environment_location TYPE ANY TABLE OPTIONAL
      iv_new_lifetime             TYPE simple OPTIONAL
      iv_new_symptom              TYPE simple OPTIONAL
      iv_new_severity             TYPE simple OPTIONAL.

  METHODS add_exception
    IMPORTING
      io_exception TYPE REF TO cx_root
      iv_node      TYPE /bobf/obm_node_key OPTIONAL
      iv_key       TYPE /bobf/conf_key OPTIONAL
      iv_attribute TYPE simple OPTIONAL.

  METHODS add_message
    IMPORTING
      is_msg       TYPE symsg
      iv_node      TYPE /bobf/obm_node_key OPTIONAL
      iv_key       TYPE /bobf/conf_key OPTIONAL
      iv_attribute TYPE string OPTIONAL
      iv_lifetime  TYPE simple OPTIONAL.

  METHODS check
    IMPORTING
      iv_consistency_messages  TYPE boole_d DEFAULT abap_true
      iv_action_messages       TYPE boole_d DEFAULT abap_true
    RETURNING
      VALUE(ev_error_messages) TYPE boole_d.

  METHODS get
    EXPORTING
      et_message TYPE ANY TABLE.

  METHODS get_messages
    IMPORTING
      iv_severity             TYPE simple OPTIONAL
      iv_consistency_messages TYPE boole_d DEFAULT abap_true
      iv_action_messages      TYPE boole_d DEFAULT abap_true
    EXPORTING
      et_message              TYPE ANY TABLE.

ENDINTERFACE.
