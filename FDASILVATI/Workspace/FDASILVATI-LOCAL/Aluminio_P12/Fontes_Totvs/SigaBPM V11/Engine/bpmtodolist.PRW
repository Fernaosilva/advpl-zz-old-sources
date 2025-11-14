#include "protheus.ch"

Function BPMToDoMail( aParams )
	local n
	local nPos
	local nQtd
	local cURL
	local cMailBox
	local cQuery
	local cQAlias
	local cPosto := nil
	local cProcList := ""
	local cBody
	local cSubject := "Business Process Management - Notificação de Pendências"
	local aProcList := {}
	local aPosto := {}

	default aParams := { "99", "01" }
	
	if len( aParams ) > 2
		aProcList := WFTokenChar( aParams[3] )
	endIf
	
	WFPrepEnv( aParams[1], aParams[2] )

	cQuery := " SELECT * FROM " + RetSqlName("IPA")
	cQuery += " WHERE "
	cQuery += " EXISTS " 
	cQuery += " (SELECT * FROM " + RetSqlName("IPK")
	cQuery += " WHERE IPA_ID = IPK_ID " 
	cQuery += " AND IPK_STATUS = 'N' " 
	cQuery += " AND IPK_FILIAL = '" + xFilial("IPK") + "'"
	cQuery += " AND D_E_L_E_T_ = '') "	
	cQuery +="  AND IPA_FILIAL = '" + xFilial("IPA") + "'"
	cQuery += " AND IPA_DATAF = ''"
	cQuery += " AND IPA_HORAF = ''"
	cQuery += " AND IPA_POSTO <> ''"
	cQuery += " AND D_E_L_E_T_ = ''"
	
	if len( aProcList ) > 0
		
		for n := 1 to len( aProcList )
		
			if !empty( cProcList )
				cProcList += ", "
			endIf
			
			cProcList += "'" + aProcList[ n ] + "'"
		next

		if len( aProcList ) > 1		
			cQuery += " and IPA_PROC in (" + cProcList + ")"
		else
			cQuery += " and IPA_PROC = '" + cProcList + "'"
		endIf
		
	endIf
	
	cQuery += " order by IPA_POSTO"
	cQuery := ChangeQuery( cQuery )
		
	cQAlias := GetNextAlias()
	dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cQAlias, .F., .T. )
	
	dbSelectArea( cQAlias )
	
	while !( eof() )
			
		if ( nPos := AScan( aPosto, { |x| if( len( aPosto ) > 0, x[1] == IPA_POSTO, .f. ) } ) ) > 0
			aPosto[ nPos,2 ]++
		else
			AAdd( aPosto, { IPA_POSTO, 1 } )
		endIf
		
		dbSkip()
	endDo
	
	for n := 1 to len( aPosto )

		If PswSeek( aPosto[ n,1 ] )
	     	cMailBox := WFGetMV( "MV_WFMLBOX", "" )
	     	cURL := allTrim( WFGetMV( "MV_WFBRWSR", "http://127.0.0.1/" ) )
	     	cURL := if ( empty( cURL ), "http://127.0.0.1/", strTran( cURL, "\", "/" ) )
	     	cURL += if ( right( cURL, 1 ) == "/", "", "/" )
	     	cURL := if ( left( lower( cURL ), 7 ) == "http://", "", "http://" ) + cURL
	     	cURL += "sigabpm.apw?todolist="
	     	cURL += aPosto[ n,1 ]
			cURL += "&proclist="
			cURL += cProcList	     	
			
			cBody := '<html>' + CRLF
			cBody += '<head>' + CRLF
			cBody += '  <title>Business Process Management - '
			cBody += "Notificação"
			cBody += '</title>' + CRLF
			cBody += '  <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">'
			cBody += '</head>' + CRLF
			cBody += '<body bgcolor="#FFFFFF" bgproperties="fixed" >' + CRLF
			cBody += '  <form name="formlink">' + CRLF
			cBody += '  <p>&nbsp;</p>' + CRLF
			cBody += '  <p>&nbsp;</p>' + CRLF
			cBody += '  <p>'
			cBody += "Caro(a)"
			cBody += ' ' + PswRet()[1][4] + '</p>'
			cBody += '<p>'
			cBody += "Você possui"
			cBody += ' ' + strZero( aPosto[ n,2 ], 3 ) + ' '
			cBody += "tarefas pendentes de processos. Pressione"
			cBody += ' <a href=' + cURL
			cBody += ' title="'
			cBody += "aqui"
			cBody += '">'
			cBody += "aqui"
			cBody += '</a> '
			cBody += "para acessá-las"
			cBody += '</form>
			cBody += '</body>
			cBody += '</html>
							
			WFNewMsg( cMailBox, allTrim( PswRet()[1][14] ), , , cSubject, cBody )			
			WFSendMail( { cEmpAnt, cFilAnt } )
			
		endIf
		
	next

return


function BPMToDoUser()
	local cQuery
	local cQAlias
	local cURL
	local cActivity
	local nItem := 0
	local cProcID := ""
	local cTable := ""
	local aProcList := WFTokenChar( HttpGet->BPMProcList )

	if !empty( HttpGet->BPMUserID )
     	cURL := allTrim( WFGetMV( "MV_WFBRWSR", "http://127.0.0.1/" ) )
     	cURL := if ( empty( cURL ), "http://127.0.0.1/", strTran( cURL, "\", "/" ) )
     	cURL += if ( right( cURL, 1 ) == "/", "", "/" )
     	cURL := if ( left( lower( cURL ), 7 ) == "http://", "", "http://" ) + cURL
     	cURL += "sigabpm.apw?activity="

		dbSelectArea( "IP4" )
		dbSetOrder( 1 ) 
		
		cQuery := " SELECT * FROM " + RetSqlName("IPA")
		cQuery += " WHERE "
		cQuery += " EXISTS " 
		cQuery += " (SELECT * FROM " + RetSqlName("IPK")
		cQuery += " WHERE IPA_ID = IPK_ID " 
   		cQuery += " AND IPK_STATUS = 'N' " 
  		cQuery += " AND IPK_FILIAL = '" + xFilial("IPK") + "'"
  		cQuery += " AND D_E_L_E_T_ = '') "	
		cQuery +="  AND IPA_FILIAL = '" + xFilial("IPA") + "'"
		cQuery += " and IPA_POSTO = '" + HttpGet->BPMUserID + "'"
		cQuery += " and IPA_DATAF = ''"
		cQuery += " and IPA_HORAF = ''"
			
		if len( aProcList ) > 0
			cQuery += " and IPA_PROC = '" + cProcModel + "'"
			cQuery += " IN = '" + cProcModel + "'"
		endIf

		cQuery += " and D_E_L_E_T_ = ''"
		cQuery += " order by IPA_PROC, IPA_DATAI, IPA_HORAI"
		cQuery := ChangeQuery( cQuery )
			
		cQAlias := GetNextAlias()
		dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cQAlias, .F., .T. )
		TCSetField( cQAlias, "IPA_DATAI", "D", 8, 0 )
		TCSetField( cQAlias, "IPA_DATAF", "D", 8, 0 )
		
		dbSelectArea( cQAlias )
		
		while !( eof() )
		
			if !( cProcID == IPA_PROC )
				nItem := 1
			
				if !empty( cProcID )
					cTable += '      </table>' + CRLF
					cTable += '    </td>' + CRLF
					cTable += '  </tr>' + CRLF
					cTable += '</table>' + CRLF
				endIf
			
				cProcID := IPA_PROC
				cTable := '<table width="100%" border="0" cellspacing="0" cellpadding="0">'
				cTable += '  <tr>'
				cTable += '    <td>'
				
				if IP4->( dbSeek( xFilial( "IP4" ) + cProcID ) )
					cTable += IP4->IP4_NOME + '</td>' + CRLF
				else
					cTable += "Processo não encontrado"
					cTable += " (" + cProcID + ") " + '</td>' + CRLF
				endIf
				
				cTable += '  </tr>' + CRLF
				cTable += '  <tr>' + CRLF
  				cTable += '    <td>' + CRLF
  				cTable += '      <table class="body_table_rows" width="100%" border="1" align="center" cellpadding="0" cellspacing="0" bordercolor="#999999">' + CRLF
  				cTable += '        <tr nowrap class="body_table_title">' + CRLF
  				cTable += '          <td width="26">' + "Item" + '</td>' + CRLF
  				cTable += '          <td width="100">' + "Emissão" + '</td>' + CRLF
  				cTable += '          <td width="100">' + "Hora" + '</td>' + CRLF
  				cTable += '          <td width="475">' + "Documento" + '</td>' + CRLF
  				cTable += '        </tr>' + CRLF
			endIf
			
	     	cActivity := IPA_PROC
	     	cActivity += IPA_VRPROC
	     	cActivity += IPA_ATIVID
	     	cActivity += IPA_ID
	     	cActivity += IPA_SEQ
	     	cActivity += HttpGet->BPMUserID
	     	
			cTable += '        <tr onMouseOver="bgColor=' + "'#999999'" + '" onMouseOut="bgColor=' + "''" + '" onClick="document.location.href=' + "'" + cURL + cActivity + "'" + '">' + CRLF
			cTable += '          <td>' + StrZero( nItem,3 ) + '</td>' + CRLF
			cTable += '          <td>' + DtoC( IPA_DATAI ) + '</td>' + CRLF
			cTable += '          <td>' + IPA_HORAI + '</td>' + CRLF
			cTable += '          <td>' + if( empty( IPA_KEY ), '&nbsp;', alltrim( IPA_KEY ) ) + '</td>' + CRLF
			cTable += '        </tr>' + CRLF
			
			nItem++
			dbSkip()
		endDo
		
		if empty( cProcID ) 
			cTable += '<div align="center">'
			cTable += "Não há tarefas no momento."
			cTable += '</div>'
		else
			cTable += '      </table>' + CRLF
			cTable += '    </td>' + CRLF
			cTable += '  </tr>' + CRLF
			cTable += '</table>' + CRLF
		endIf

	endIf

return cTable

