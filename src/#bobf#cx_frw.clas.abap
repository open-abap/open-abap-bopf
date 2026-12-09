CLASS /bobf/cx_frw DEFINITION PUBLIC INHERITING FROM cx_static_check CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_t100_message.

    DATA mo_message TYPE REF TO /bobf/if_frw_message.
    DATA mt_attribute TYPE /bobf/t_frw_name.
    DATA mv_application_information TYPE string.
    DATA mv_key TYPE /bobf/conf_key.
    DATA mv_node TYPE /bobf/obm_node_key.

ENDCLASS.

CLASS /bobf/cx_frw IMPLEMENTATION.

ENDCLASS.
