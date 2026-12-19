CLASS /bobf/cl_lib_a_superclass DEFINITION PUBLIC CREATE PUBLIC.

  PUBLIC SECTION.

    INTERFACES /bobf/if_frw_action.

ENDCLASS.

CLASS /bobf/cl_lib_a_superclass IMPLEMENTATION.

  METHOD /bobf/if_frw_action~execute.
    ASSERT 1 = 'todo'.
  ENDMETHOD.

  METHOD /bobf/if_frw_action~prepare.
    ASSERT 1 = 'todo'.
  ENDMETHOD.

  METHOD /bobf/if_frw_action~retrieve_default_param.
    ASSERT 1 = 'todo'.
  ENDMETHOD.

ENDCLASS.
