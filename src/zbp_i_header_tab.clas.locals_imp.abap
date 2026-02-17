CLASS lhc_zi_header_tab DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR gateheader RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR gateheader RESULT result.

    METHODS calculatenonkeyfields FOR DETERMINE ON MODIFY
      IMPORTING keys FOR gateheader~calculatenonkeyfields.

    METHODS validate_invoice FOR VALIDATE ON SAVE
      IMPORTING keys FOR gateheader~validate_invoice. " FOR gateheader RESULT result.



ENDCLASS.

CLASS lsc_zi_header_tab DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS adjust_numbers REDEFINITION.

*    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lhc_zi_header_tab IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.
  """""""""""""""""""""""""""for error""""""""""""""""""""""""""""
  METHOD validate_invoice.

    READ ENTITIES OF zi_header_tab IN LOCAL MODE
        ENTITY gateheader
          ALL FIELDS
          WITH CORRESPONDING #( keys )
          RESULT DATA(lt_gateheader).

    LOOP AT lt_gateheader INTO DATA(ls_gateheader).

      SELECT SINGLE gate_entry_no,
                    invoice_no
        FROM zsd_header_tab
        WHERE invoice_no = @ls_gateheader-invoiceno
        INTO @DATA(ls_invoice_det).

      IF sy-subrc = 0 AND ls_invoice_det-gate_entry_no IS NOT INITIAL.
        APPEND VALUE #( %key = ls_gateheader-%key
                        %msg = new_message_with_text(
                                  severity = if_abap_behv_message=>severity-error
                                  text     = |Invoice No. { ls_gateheader-invoiceno } already used| ) )
          TO reported-gateheader.

        APPEND VALUE #( %key = ls_gateheader-%key ) TO failed-gateheader.
*        APPEND VALUE #( %key = ls_gateheader-%key ) TO result.
      ENDIF.

    ENDLOOP.
  ENDMETHOD.
  """""""""""""""""""""""""""for error""""""""""""""""""""""""""""

  METHOD calculatenonkeyfields.


    DATA: lt_reported TYPE RESPONSE FOR REPORTED zi_header_tab,
          lt_failed   TYPE RESPONSE FOR FAILED zi_header_tab.

    READ ENTITIES OF zi_header_tab IN LOCAL MODE
          ENTITY  gateheader
            FIELDS ( gateentryno  ) WITH CORRESPONDING #( keys )
            RESULT DATA(lt_entities).
    MODIFY ENTITIES OF zi_header_tab IN LOCAL MODE
    ENTITY gateheader
    UPDATE FIELDS ( gateentryno )
    WITH VALUE #( FOR ls_entity IN lt_entities
                ( %key = ls_entity-%key
                  gateentryno = ls_entity-gateentryno

                  ) )
REPORTED lt_reported
FAILED lt_failed.


  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_header_tab IMPLEMENTATION.

  METHOD adjust_numbers.
    DATA: nr_number  TYPE cl_numberrange_runtime=>nr_number,
          l_nr_range TYPE cl_numberrange_runtime=>nr_interval.

    DATA : ls_db     TYPE zsd_item_tab,
           lt_header TYPE zsd_header_tab.

    LOOP AT mapped-gateheader ASSIGNING FIELD-SYMBOL(<fs_mapped>).
      IF <fs_mapped>-gateentryno IS INITIAL.

        READ ENTITIES OF zi_header_tab IN LOCAL MODE
        ENTITY gateheader
        ALL FIELDS
        WITH CORRESPONDING #( mapped-gateheader )
        RESULT DATA(lt_outwardgateheader).

        READ TABLE lt_outwardgateheader INTO DATA(ls_outwardgateheader) INDEX 1.


        IF ls_outwardgateheader-plant = '1001'.
          l_nr_range = '01'.
        ELSEIF ls_outwardgateheader-plant = '1002'.
          l_nr_range = '02'.
        ELSEIF ls_outwardgateheader-plant = '1003'.
          l_nr_range = '03'.
        ELSEIF  ls_outwardgateheader-plant = '2102'.
          l_nr_range = '04'.
        ELSEIF ls_outwardgateheader-plant = '2103'.
          l_nr_range = '05'.
        ELSEIF  ls_outwardgateheader-plant = '2104'.
          l_nr_range = '06'.
        ELSEIF  ls_outwardgateheader-plant = '2105'.
          l_nr_range = '07'.
        ELSEIF  ls_outwardgateheader-plant = '2106'.
          l_nr_range = '08'.
        ELSEIF  ls_outwardgateheader-plant = '2201'.
          l_nr_range = '09'.
        ELSEIF  ls_outwardgateheader-plant = '2202'.
          l_nr_range = '10'.
        ELSEIF  ls_outwardgateheader-plant = '2203'.
          l_nr_range = '11'.
        ELSEIF  ls_outwardgateheader-plant = '3001'.
          l_nr_range = '12'.
        ENDIF.

        TRY.
            cl_numberrange_runtime=>number_get(
              EXPORTING
                nr_range_nr = l_nr_range
                object      = 'ZMM_OGE_NR'
              IMPORTING
                number      = nr_number
            ).

            SHIFT nr_number LEFT DELETING LEADING '0'.

            <fs_mapped>-gateentryno  = 'OT' && nr_number.

            IF <fs_mapped>-gateentryno IS INITIAL.
              APPEND VALUE #( %key = <fs_mapped>-%key
                              %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                            text = 'Cannot assign unique GateEntryId' ) )
                     TO reported-gateheader.
            ENDIF.

          CATCH cx_number_ranges INTO DATA(lx_nr).
            APPEND VALUE #( %key = <fs_mapped>-%key
                            %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                          text = lx_nr->get_text( ) ) )
                   TO reported-gateheader.
        ENDTRY.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

*  METHOD cleanup_finalize.
*  ENDMETHOD.

ENDCLASS.
