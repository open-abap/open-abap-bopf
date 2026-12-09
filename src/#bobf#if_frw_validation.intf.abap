INTERFACE /bobf/if_frw_validation PUBLIC.

  METHODS check_delta
    IMPORTING
      is_ctx  TYPE /bobf/s_frw_ctx_val
      io_read TYPE REF TO /bobf/if_frw_read
    CHANGING
      ct_key  TYPE /bobf/t_frw_key
    RAISING
      /bobf/cx_frw.

  METHODS check
    IMPORTING
      is_ctx  TYPE /bobf/s_frw_ctx_val
      io_read TYPE REF TO /bobf/if_frw_read
    CHANGING
      ct_key  TYPE /bobf/t_frw_key
    RAISING
      /bobf/cx_frw.

  METHODS execute
    IMPORTING
      is_ctx        TYPE /bobf/s_frw_ctx_val
      it_key        TYPE /bobf/t_frw_key
      io_read       TYPE REF TO /bobf/if_frw_read
    EXPORTING
      eo_message    TYPE REF TO /bobf/if_frw_message
      et_failed_key TYPE /bobf/t_frw_key
    RAISING
      /bobf/cx_frw.

ENDINTERFACE.
