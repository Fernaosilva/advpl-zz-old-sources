// ######################################################################################
// Projeto: TOTVS Report
// Modulo : View
// Fonte  : vConnector - Definição de views para conectores
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"
#include "defConnector.ch"
#include "rptconnect.ch"

// ======================================================================================
// Definicao da visão CONNECTOR - Conectores
// ======================================================================================

register view CONNECTOR

  presentation grid type dialog
    title STR0001 		//###"Conectores"
    center screen
    dimension 600, 400

    add presentation pnlGrid
      align client

  end presentation

  presentation pnlGrid automap noshow
     add browser 
    //TODO: implementar seleção de coluna (show/hide talvez)
  end presentation    

  presentation wizard type dialog automap no show
    title STR0041			//###"Nova conexão"
    center screen
    dimension 600, 400

    add wizard
      with introduction STR0042	//###"Neste processo, você será auxiliado na definição de uma nova conexão."
      with thanks
      with steps 5
      
      pages 
        
        add page 
          caption STR0043			//###"Tipo de conexão"
          description page STR0044	//###"Selecione um conector"

          show TYPE
        end page


        add page
          caption STR0045			//###"Identificação"
          description page STR0046	//###"Informe os dados solicitados"

          show NAME
          show DESCR
        end page  
                  
        
        add page when selPage(CON_UDF)
          caption STR0045			//###"Identificação"
          description page STR0046	//###"Informe os dados solicitados"

          show APPSCLIENT
        end page  
        

        add page when selPage(CON_MSIGA_SX)
          caption STR0034				//###"Microsiga - SX"
          description page STR0047	//###"Informe parametros de acesso"
               
          show SERVER#SERVER_SX
          show SIGA_ENV#SIGA_ENV_SX
          show EMP#EMP_SX
          show FIL#FIL_SX

//          add button
//            caption STR0048			//###"Testar"
//            on click doTestConn()
        end page
             

        add page when selPage(CON_MSIGA_DIRETO)
          caption STR0035				//###"Microsiga - Direto"
          description page STR0047	//###"Informe parametros de acesso"
               
          show SERVER#SERVER_DIRETO
          show SIGA_ENV#SIGA_ENV_DIRETO
          show EMP#EMP_DIRETO
          show FIL#FIL_DIRETO
          show PATH#PATH_DIRETO

//          add button
//            caption STR0048			//###"Testar"
//            on click doTestConn()
        end page
               

        add page when selPage(CON_DBACCESS)
          caption "DBAccess"
          description page STR0047	//###"Informe parametros de acesso"
               
          show SERVER#SERVER_DBA
          show ALIAS#ALIAS_DBA
          show PROTOCOL#PROTOCOL_DBA
          show SGDB#SGDB_DBA
          
//          add button
//            caption STR0048			//###"Testar"
//            on click doTestConn()
        end page
                
  
        add page when selPage(CON_FILE_SYSTEM)
          caption STR0037				//###"Arquivo"
          description page STR0047	//###"Informe parametros de acesso"

          show SERVER#SERVER_FS
          show SIGA_ENV#SIGA_ENV_FS
          show EMP#EMP_FS
          show FIL#FIL_FS
          show PATH#PATH_FS

//          add button
//            caption STR0048			//###"Testar"
//            on click doTestConn()
        end page
               

        add page when selPage(CON_UDF)
          caption STR0004				//###"Função do Usuário (via RPC)"
          description page STR0047	//###"Informe parametros de acesso"

          show SERVER#SERVER_UDF
          show SIGA_ENV#SIGA_ENV_UDF
          show EMP#EMP_UDF
          show FIL#FIL_UDF
          show USERNAME#USERNAME_UDF
          show PASSWORD#PASSWORD_UDF
            password
          show UDF_CAT#UDF_CAT_UDF
          show UDF_STR#UDF_STR_UDF
          show UDF_DATA#UDF_DATA_UDF

//          add button
//            caption STR0048			//###"Testar"
//            on click doTestConn()
        end page
              

        add page when selPage(CON_WEB_SERVICE)
          caption STR0005				//###"Serviço WEB"
          description page STR0047	//###"Informe parametros de acesso"

          show WS_CLIENT
          show WS_CAT#WS_CAT_WSC
          show WS_STR#WS_STR_WSC
          show WS_DATA#WS_DATA_WSC
          show USERNAME#USERNAME_WSC
          show PASSWORD#PASSWORD_WSC
            password
//          add button
//            caption STR0048			//###"Testar"
//            on click doTestConn()
        end page
                

        add complete page execute doExecute()
          caption STR0049				//###"Confirmação dos dados"
          description page STR0050	//###"Verifique as informações fornecidas"
          layout free 
         
          show resumo  
            read only
            multi line
            top 40
            left 10
            right 10
            height 188
            add style "bi-rpt-resumo"

        end page

      end pages

    end wizard
  
  end presentation

  presentation form type dialog
    title STR0040			//###"Conector"
    center screen
    dimension 650, 600
    
    add presentation pnlForm
      align client

  end presentation

  presentation pnlForm type crud automap no show
    dimension 600, 480
    layout free                               
    
    on activate changeType(event)
    
    //TODO: Corrigir CRUD para botoes nao ficarem hardcoded            
    add panel
      top 5
      bottom 40
      left 5
      right 5
      
      add group name geral
        layout default
        caption STR0023	//###"Geral"
        dimension 0, 0.4
        align top

        show ID
        show TYPE
          on change changeType(event)    
          
        show NAME
        show DESCR
      end group
  
      add group name MSigaSX
        layout default
        align client
        caption STR0034	//###"Microsiga - SX"

        show SERVER#SERVER_SX
        show SIGA_ENV#SIGA_ENV_SX
        show EMP#EMP_SX
        show FIL#FIL_SX
      end group

      add group name MSigaDireto
        layout default
        align client
        caption STR0035	//###"Microsiga - Direto"
//  visible .f.

        show SERVER#SERVER_DIR
        show SIGA_ENV#SIGA_ENV_DIR
        show EMP#EMP_DIR
        show FIL#FIL_DIR
      end group

      add group name DBAccess
        layout default
        align client
        caption "DBAccess"

        show SERVER#SERVER_DBA
        show PROTOCOL
        show SGDB
        show ALIAS
      end group
  
      add group name Arquivo
        layout default
        align client
        caption STR0037	//###"Arquivo"

        show SERVER#SERVER_FS
        show SIGA_ENV#SIGA_ENV_FS
        show EMP#EMP_FS
        show FIL#FIL_FS
        show PATH

      end group

      add group name UDF
        layout default
        align client
        caption STR0004	//###"Função do Usuário (via RPC)"
//    visible .f.

        show SERVER#SERVER_UDF
        show SIGA_ENV#SIGA_ENV_UDF
        show EMP#EMP_UDF
        show FIL#FIL_UDF
        show USERNAME#USERNAME_UDF
        show PASSWORD#PASSWORD_UDF
          password

        show UDF_CAT
        show UDF_STR
        show UDF_DATA
      end group

      add group name WebService
        layout default
        align client
        caption STR0039	//###"Serviço WEB"
//  visible .f.

        show WS_CLIENT
        show WS_CAT 
        show WS_STR
        show WS_DATA
      end group

      add group name TotvsReport
        layout default
        align client
        caption "Totvs Report"
//  visible .f.
      end group
    end panel
          
  end presentation

  presentation lookup type lookup
    title STR0022	//###"Busca - Conector"
    full screen 
    center screen
    dimension 650, 600

    add presentation pnlGrid
      align client

  end presentation

  command changeType(oEvent)
    local oWidMap := ::getPresentation():getWidMap()
    local cValue := oWidMap:getWidget("TYPE"):getValue()

    oWidMap:getWidget("MSigaSX"):setVisible(cValue == CON_MSIGA_SX)
    oWidMap:getWidget("MSigaDireto"):setVisible(cValue == CON_MSIGA_DIRETO)
    oWidMap:getWidget("DBAccess"):setVisible(cValue == CON_DBACCESS)
    oWidMap:getWidget("Arquivo"):setVisible(cValue == CON_FILE_SYSTEM)
    oWidMap:getWidget("UDF"):setVisible(cValue == CON_UDF)
    oWidMap:getWidget("WebService"):setVisible(cValue == CON_WEB_SERVICE)
    oWidMap:getWidget("TotvsReport"):setVisible(cValue == CON_TOTVS_REPORT)

    oWidMap:getWidget("MSigaSX"):refresh()
    oWidMap:getWidget("MSigaDireto"):refresh()
    oWidMap:getWidget("DBAccess"):refresh()
    oWidMap:getWidget("Arquivo"):refresh()
    oWidMap:getWidget("UDF"):refresh()
    oWidMap:getWidget("WebService"):refresh()
    oWidMap:getWidget("TotvsReport"):refresh()
  end command

  command doExecute()

    presentation:dispatch(EV_SAVE_DATA)

  end command
  
  command selPage(acTipo)

    Local cAppl := ::getPresentation():getValue("APPSCLIENT")
    Local cType := ::getPresentation():getValue("TYPE")
    Local lRet := cType == acTipo
    Local cEntryPoint

    // TODO: - mudar essas opções para uma tabela (MVC) e implementar
    // o conceito de aplicações externas se registrando no connector
    If cAppl == "SGI"
    	cEntryPoint := "getKpiDashboardServices"
    ElseIf cAppl == "DW"
    	cEntryPoint := "getDwDashboardServices"
    EndIf
    
    If cType == CON_UDF
      ::getPresentation():setValue("UDF_CAT_UDF", cEntryPoint)
      ::getPresentation():setValue("UDF_STR_UDF", cEntryPoint)
      ::getPresentation():setValue("UDF_DATA_UDF", cEntryPoint)
    ElseIf cType == CON_WEB_SERVICE
      ::getPresentation():setValue("WS_CAT_WSC", cEntryPoint)
      ::getPresentation():setValue("WS_STR_WSC", cEntryPoint)
      ::getPresentation():setValue("WS_DATA_WSC", cEntryPoint)
    EndIf


  end command return (lRet)
     
  command doTestConn()
    local cRet := ""
    
    presentation:dispatch(EV_UPD_MODEL) 

    call doTestConn() of ::getController()
    
  end command return (cRet)
  
end view