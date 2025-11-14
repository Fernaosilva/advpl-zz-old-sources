// ######################################################################################
// Projeto: TOTVS Report
// Modulo : Model
// Fonte  : modConnector- Modelo Conector
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"
#include "defConnector.ch"
#include "rptconnect.ch"

// ======================================================================================
// Definicao do model CONNECTOR - Conector
// ======================================================================================

register model CONNECTOR
  with dao CONNECTOR

  add field ID    label STR0002	//###"Identificador"
    autoinc
  
  add field TYPE  label STR0003	//###"Tipo conector"
    required
    value list
//      add option CON_MSIGA_SX     text "Microsiga - SX"
//      add option CON_MSIGA_DIRETO text "Microsiga - Direto"
//      add option CON_DBACCESS     text "DBAccess"
//      add option CON_FILE_SYSTEM  text "Arquivo"
      add option CON_UDF          text STR0004	//###"Função de Usuário (via RPC)"
      add option CON_WEB_SERVICE  text STR0005	//###"Serviço WEB"
//      add option CON_TOTVS_REPORT text "TOTVS Report"
  
  add field NAME  label STR0006	//###"Nome"
    required
  
  add field DESCR label STR0007	//###"Descrição"
    required

  add field PROTOCOL label STR0008	//###"Protocolo"
    value list
      add option DBA_PROTOCOL_TCP_IP  text "TCP/IP"
      add option DBA_PROTOCOL_APPC    text "APPC"
      add option DBA_PROTOCOL_BRIDGE  text "Bridge"
      add option DBA_PROTOCOL_NPIPE   text "Named pipe"
  
  add field SGDB    label STR0009 	//###"S.G.B.D."
    value list
      add option DBA_SGDB_MSSQL       text "MS-SQL Server"
      add option DBA_SGDB_ORACLE      text "Oracle"
      add option DBA_SGDB_SYBASE      text "Sybase"
      add option DBA_SGDB_INFORMIX    text "Informix"
      add option DBA_SGDB_DB2         text "DB2"
      add option DBA_SGDB_POSTGRES    text "Postgres"
  
  add field SERVER  label STR0010	//###"Servidor[:porta]"
  
  add field ALIAS   label STR0011	//###"Apelido"
  
  add field USERNAME label STR0012	//###"Usuário (Autenticação)"
   	
  add field PASSWORD label STR0013	//###"Senha (Autenticação)"

  add field SIGA_ENV label STR0014	//###"Ambiente"
  
  add field EMP	  	label STR0015	//###"Empresa"
  
  add field FIL  	 label STR0051	//###"Filial"
  
  add field PATH     label STR0016	//###"Caminho"
                 
  add field UDF_CAT  label STR0017	//###"Para catálogo"
  
  add field UDF_STR  label STR0018	//###"Para estrutura"
  
  add field UDF_DATA label STR0019	//###"Para dados"

  add field WS_CLIENT label STR0020	//###"Serviço cliente"
  
  add field WS_CAT    label STR0021	//###"Para catálogo"
  
  add field WS_STR    label STR0018	//###"Para estrutura"
  
  add field WS_DATA   label STR0019	//###"Para dados"

  add field RESUMO    label STR0024	//###"Resumo"
    calc expression calcRESUMO()
  
  add field APPSCLIENT 	label STR0025	//###"Aplicações externas cadastradas"
    value list
      add option ""  	text ""            
      add option "SGI"  text STR0026	//###"Sistema de Gestão de Indicadores (Protheus)"
      add option "DW" 	text STR0027	//###"Data Warehouse (Protheus)"

  add filter "001" title STR0028 expression TYPE == CON_MSIGA_SX		//###"Somente 'Microsiga - SX'"
  add filter "002" title STR0029 expression TYPE == CON_MSIGA_DIRETO	//###"Somente 'Microsiga - Direto'"
  add filter "003" title STR0030 expression TYPE == CON_DBACCESS		//###"Somente 'DBAccess'"
  add filter "004" title STR0031 expression TYPE == CON_FILE_SYSTEM		//###"Somente 'Arquivo'"
  add filter "005" title STR0032 expression TYPE == CON_UDF				//###"Somente 'Função de Usuário'"
  add filter "006" title STR0033 expression TYPE == CON_WEB_SERVICE		//###"Somente 'Serviço WEB'"

  group rule when { |o| o:getValue("TYPE") == CON_MSIGA_SX }
    add required SERVER
    add required SIGA_ENV
    add required EMP
    add required FIL
    
  group rule when { |o| o:getValue("TYPE") == CON_MSIGA_DIRETO }
    add required SERVER
    add required SIGA_ENV
    add required EMP
    add required FIL
    add required PATH
    
  group rule when { |o| o:getValue("TYPE") == CON_DBACCESS }
    add required PROTOCOL
    add required SGDB
    add required SERVER
    add required ALIAS

  group rule when { |o| o:getValue("TYPE") == CON_FILE_SYSTEM }
    add required PATH

  group rule when { |o| o:getValue("TYPE") == CON_UDF }
    add required SERVER
    add required SIGA_ENV
    add required EMP
    add required FIL
    add required UDF_CAT
    add required UDF_STR
    add required UDF_DATA

  group rule when { |o| o:getValue("TYPE") == CON_WEB_SERVICE }
    //add required SERVER
    add required WS_CLIENT
    add required WS_CAT
    add required WS_STR
    add required WS_DATA

end model

command getConnector(anIDConnector)
  local oRet, cType
  local nPort := 0, cServer := ""
  
  if !empty(anIDConnector)                             
    if !::getByPk( { anIDConnector } )
    	//TODO:Notificar erro
    endif
  endif

  cType := ::getValue("TYPE")
  if cType == CON_MSIGA_SX
  elseif cType == CON_MSIGA_DIRETO
  elseif cType == CON_DBACCESS
    biExtPort(::getValue("SERVER"), @cServer, @nPort)
    oRet := TDBTopConn():TDBTopConn(::getValue("PROTOCOL"), cServer, nPort, ::getValue("SGDB"), ::getValue("ALIAS"))
  elseif cType == CON_FILE_SYSTEM
  elseif cType == CON_UDF
    oRet := TDBUDFConn():TDBUDFConn(::getValue("SERVER"), ::getValue("SIGA_ENV"), ::getValue("EMP"), ::getValue("FIL"), ::getValue("USERNAME"), ::getValue("PASSWORD"), ::getValue("UDF_CAT"), ::getValue("UDF_STR"), ::getValue("UDF_DATA"))
  elseif cType == CON_WEB_SERVICE
    oRet := TDBWSConn():TDBWSConn(::getValue("USERNAME"), ::getValue("PASSWORD"), ::getValue("WS_CLIENT"), ::getValue("WS_CAT"), ::getValue("WS_STR"), ::getValue("WS_DATA"))
  elseif cType == CON_TOTVS_REPORT
  endif

end command return (oRet)

command getList(aLstTypes)
	Local aList := {}
	Local cLstTypes := cBIConcat("", aLstTypes)
	
	::goFirst()
	while !::eof()
		::updFromDAO()
		If empty(cLstTypes) .OR. ::getValue("TYPE") $ cLstTypes
			aAdd(aList, { ::getValue("ID"), ::getValue("TYPE"), ::getValue("NAME"), ::getValue("DESCR")})
		End If
		::goNext()
	enddo
        
end command return (aList)

command calcRESUMO(f)
  local cAux, cRet := ""
  local bPrep := { |x| ::getField(x):getLabel() + ": " + ::getValue(x) + CRLF }
  local bPrepMask := { |x, nLen| ::getField(x):getLabel() + ": " + replicate("*", nLen) + CRLF }
  
  cRet += eval(bPrep, "NAME")
  cRet += eval(bPrep, "DESCR")
  cRet += CRLF
  cAux := ::getValue("TYPE")
  cRet += ::getField("TYPE"):getLabel() + ": "

  if cAux == CON_MSIGA_SX
    cRet += STR0034						//###"Microsiga - SX"
    cRet += CRLF
    cRet += eval(bPrep, "SERVER")
    cRet += eval(bPrep, "SIGA_ENV")
    cRet += eval(bPrep, "EMP")
    cRet += eval(bPrep, "FIL")

  elseif cAux == CON_MSIGA_DIRETO
    cRet += STR0035						//###"Microsiga - Direto"
    cRet += CRLF
    cRet += eval(bPrep, "SERVER")
    cRet += eval(bPrep, "SIGA_ENV")
    cRet += eval(bPrep, "EMP")
    cRet += eval(bPrep, "FIL")
    cRet += eval(bPrep, "PATH")

  elseif cAux == CON_DBACCESS
    cRet += "DBAccess"
    cRet += CRLF
    cAux := self:getValue("PROTOCOL")
    cRet += self:getField("PROTOCOL"):getLabel() + ": "
    if cAux == DBA_PROTOCOL_TCP_IP
      cRet += "TCP/IP"
    elseif cAux == DBA_PROTOCOL_APPC
      cRet += "APPC"
    elseif cAux == DBA_PROTOCOL_BRIDGE
      cRet += "Bridge"
    elseif cAux == DBA_PROTOCOL_NPIPE
      cRet += "Named pipe"
    else
      cRet += STR0036			//###"(não determinado)"
    endif
    cRet += CRLF
    cRet += eval(bPrep, "SGDB")
    cRet += eval(bPrep, "SERVER")
    cRet += eval(bPrep, "ALIAS")

  elseif cAux == CON_FILE_SYSTEM
    cRet += STR0037				//###"Arquivo"
    cRet += CRLF
    cRet += eval(bPrep, "PATH")
    
  elseif cAux == CON_UDF
    cRet += STR0038				//###"Função de Usuário"
    cRet += CRLF
    cRet += eval(bPrep, "SERVER")
    cRet += eval(bPrep, "SIGA_ENV")
    cRet += eval(bPrep, "EMP")
    cRet += eval(bPrep, "FIL")
    cRet += eval(bPrep, "USERNAME")
    cRet += eval(bPrepMask, "PASSWORD", 15)
    cRet += eval(bPrep, "UDF_CAT")
    cRet += eval(bPrep, "UDF_STR")
    cRet += eval(bPrep, "UDF_DATA")

  elseif cAux == CON_WEB_SERVICE
    cRet += STR0039				//###"Serviço WEB"
    cRet += CRLF
    //cRet += eval(bPrep, "SERVER")
    cRet += eval(bPrep, "WS_CLIENT")
    cRet += eval(bPrep, "WS_CAT")
    cRet += eval(bPrep, "WS_STR")
    cRet += eval(bPrep, "WS_DATA")

  elseif cAux == CON_TOTVS_REPORT
    cRet += "TOTVS Report"
    cRet += CRLF
  else
    cRet += STR0036		 		//###"(não determinado)"
    cRet += CRLF
  endif
  cRet += CRLF

end command return (cRet)

end model
