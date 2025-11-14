#INCLUDE "PROTHEUS.CH"
#INCLUDE "BIXDEFS.CH"   
#INCLUDE "BIXLOG.CH"
#INCLUDE "SHELL.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogRpt
Rotina que cria um relatório do log de extração.

@Param lDialog - Booleano que identifica se deve abrir a tela de configuração de envio de e-mail.
@Return String - Retorna uma cadeia de caracteres que contem o caminho do relatório gerado.
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXLogRpt( lDialog )
	Local aAreaProcess	:= HVY->( GetArea() )
	Local cPath			:= "\BIEXTRACTOR\REPORTS\"
	Local cReport 		:= CriaTrab(NIL, .F.) + ".HTML"
	Local oHtmFile		:= Nil
	Local cClass		:= ""

	Default lDialog		:= .F.

	//-------------------------------------------------------------------
	// Inicia o Objeto de manipulação de arquivos.
	//-------------------------------------------------------------------
	oHtmFile := TBIFileIO():New( cPath + cReport )

	//-------------------------------------------------------------------
	// Cria o arquivo HTML.
	//-------------------------------------------------------------------
	If ( oHtmFile:lCreate( FO_READWRITE + FO_EXCLUSIVE, .T. ) )
		//-------------------------------------------------------------------
		// Montagem do cabeçalho e do corpo do relatório.
		//-------------------------------------------------------------------
		oHtmFile:nWriteLN("<html>")
		oHtmFile:nWriteLN("	<head>")
		oHtmFile:nWriteLN("		<title>"+ STR0052 +"</title>") // "Relatório do Log de Extração"
		oHtmFile:nWriteLN("		<meta content='text/html; charset=iso-8859-1' http-equiv='Content-Type'>")
		oHtmFile:nWriteLN("		<style type='text/css'>")
		oHtmFile:nWriteLN("		.tabela {")
		oHtmFile:nWriteLN("			color: #000000;")
		oHtmFile:nWriteLN("			padding: 0px;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.tabela tr td {")
		oHtmFile:nWriteLN("			border:1px solid #6B6B6B;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.cabecalho_2 {")
		oHtmFile:nWriteLN("			color: #000000;")
		oHtmFile:nWriteLN("			font-family: Verdana;")
		oHtmFile:nWriteLN("			font-size: 10px;")
		oHtmFile:nWriteLN("			background-color: #7BA0CA;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("			margin: 3px;")
		oHtmFile:nWriteLN("			padding: 3px;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.texto3 {")
		oHtmFile:nWriteLN("			color: #333333;")
		oHtmFile:nWriteLN("			font-family: Verdana;")
		oHtmFile:nWriteLN("			font-size: 10px;")
		oHtmFile:nWriteLN("			background-color: #FFFFFF;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("			margin: 3px;")
		oHtmFile:nWriteLN("			padding: 3px;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.textoExec {")
		oHtmFile:nWriteLN("			color: #333333;")
		oHtmFile:nWriteLN("			font-family: Verdana;")
		oHtmFile:nWriteLN("			font-size: 10px;")
		oHtmFile:nWriteLN("			background-color: #FFFF6F;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("			margin: 3px;")
		oHtmFile:nWriteLN("			padding: 3px;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.titulo{")
		oHtmFile:nWriteLN("			font-family: Verdana, Arial, Helvetica, sans-serif;")
		oHtmFile:nWriteLN("			font-size: 16px;")
		oHtmFile:nWriteLN("			font-weight: bold;")
		oHtmFile:nWriteLN("			color: #406496;")
		oHtmFile:nWriteLN("			margin: 0px;")
		oHtmFile:nWriteLN("			padding: 0px;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.texto {")
		oHtmFile:nWriteLN("			color: #666666;")
		oHtmFile:nWriteLN("			font-family: Verdana;")
		oHtmFile:nWriteLN("			font-size: 10px;")
		oHtmFile:nWriteLN("			background-color: #FFFFFF;")
		oHtmFile:nWriteLN("			margin: 0px;")
		oHtmFile:nWriteLN("			padding: 0px;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.textoAviso {")
		oHtmFile:nWriteLN("			color: #333333;")
		oHtmFile:nWriteLN("			font-family: Verdana;")
		oHtmFile:nWriteLN("			font-size: 10px;")
		oHtmFile:nWriteLN("			background-color: #B5F9B7;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("			margin: 3px;")
		oHtmFile:nWriteLN("			padding: 3px;")
		oHtmFile:nWriteLN("		}")	
		oHtmFile:nWriteLN("		.textoErro { ")
		oHtmFile:nWriteLN("			color: #333333; ")
		oHtmFile:nWriteLN("			font-family: Verdana; ")
		oHtmFile:nWriteLN("			font-size: 10px; ")
		oHtmFile:nWriteLN("			background-color: #FF8282; ")
		oHtmFile:nWriteLN("			border-collapse: collapse; ")
		oHtmFile:nWriteLN("			margin: 3px; ")
		oHtmFile:nWriteLN("			padding: 3px; ")
		oHtmFile:nWriteLN("		} ")
		oHtmFile:nWriteLN("		.textoAtu {")
		oHtmFile:nWriteLN("			color: #333333;")
		oHtmFile:nWriteLN("			font-family: Verdana;")
		oHtmFile:nWriteLN("			font-size: 10px;")
		oHtmFile:nWriteLN("			background-color: #A7F3F8;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("			margin: 3px;")
		oHtmFile:nWriteLN("			padding: 3px;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.textoCancel {")
		oHtmFile:nWriteLN("			color: #333333;")
		oHtmFile:nWriteLN("			font-family: Verdana;")
		oHtmFile:nWriteLN("			font-size: 10px;")
		oHtmFile:nWriteLN("			background-color: #CFCFCF;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("			margin: 3px;")
		oHtmFile:nWriteLN("			padding: 3px;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		</style>")
		oHtmFile:nWriteLN("	</head>")
		oHtmFile:nWriteLN("	<body leftmargin='0' topmargin='0' marginwidth='0' marginheight='0'>")
		oHtmFile:nWriteLN("		<table style='margin-left:1%' width='99%' border='0' cellpadding='0' cellspacing='0' class='tabela'>")
		oHtmFile:nWriteLN("			<tr>")
		oHtmFile:nWriteLN("				<td width='80%' class='titulo'>")
		oHtmFile:nWriteLN("					<div align='center'>")
		oHtmFile:nWriteLN("						"+ STR0052 ) // Relatório do Log de Extração
		oHtmFile:nWriteLN("					</div>")
		oHtmFile:nWriteLN("				</td>")
		oHtmFile:nWriteLN("				<td width='20%' class='texto'>")
		oHtmFile:nWriteLN("					<div align='right'>")
		oHtmFile:nWriteLN("						"+ STR0007 + ": " + HVY->HVY_EMPFIL + "<br />")
		oHtmFile:nWriteLN("						"+ STR0011 + ": " + BIXDifTime( HVY->HVY_STARTD, HVY->HVY_STARTH, HVY->HVY_FINISD,  HVY->HVY_FINISH ) + "<br />")
		oHtmFile:nWriteLN("						"+ STR0009 + ": " + DToC( HVY->HVY_STARTD ) + " " + HVY->HVY_STARTH + "<br />")
		oHtmFile:nWriteLN("						"+ STR0010 + ": " + DToC( HVY->HVY_FINISD ) + " " + HVY->HVY_FINISH +" <br />")
		
		If !Empty( HVY->HVY_PROFIL )
			oHtmFile:nWriteLN("					"+ STR0008 + ": " + HVY->HVY_PROFIL +" <br />")
		EndIf
		
		oHtmFile:nWriteLN("					</div>")
		oHtmFile:nWriteLN("				</td>")
		oHtmFile:nWriteLN("			</tr>")
		oHtmFile:nWriteLN("		</table>")
		oHtmFile:nWriteLN("		<br />")
		oHtmFile:nWriteLN("		<table style='margin-left:1%' width='99%' border='0' cellpadding='0' cellspacing='0' class='tabela'>")
		oHtmFile:nWriteLN("			<tr class='cabecalho_2'>") 
		oHtmFile:nWriteLN("				<td width='14.5%' align='center'><Strong> " + STR0054 + " 	</Strong></td>") // "Status"
		oHtmFile:nWriteLN("				<td width='11.0%' align='center'><strong> " + STR0012 + " </Strong></td>") // "Área"
		oHtmFile:nWriteLN("				<td width='23.5%' align='center'><strong> " + STR0013 + " </Strong></td>") // "Entidade"
		oHtmFile:nWriteLN("				<td width='06.0%' align='center'><strong> " + STR0011 + " </Strong></td>") // "Tempo"
		oHtmFile:nWriteLN("				<td width='06.0%' align='center'><strong> " + STR0015 + " </Strong></td>") // "Registros"
		oHtmFile:nWriteLN("				<td width='15.0%' align='center'><strong> " + STR0014 + " </Strong></td>") // "Período"
		oHtmFile:nWriteLN("				<td width='12.0%' align='center'><strong> Início </Strong></td>")
		oHtmFile:nWriteLN("				<td width='12.0%' align='center'><strong> Final </Strong></td>")
		oHtmFile:nWriteLN("			</tr>")
		
		//-------------------------------------------------------------------
		// Recebe a tabela com as entidades que são ligadas ao processo.
		//-------------------------------------------------------------------
		If ( HVZ->( DBSeek( HVY->HVY_ID ) ) )
			While ( ! HVZ->( Eof() ) .And. HVZ->HVZ_ID == HVY->HVY_ID )
				//-------------------------------------------------------------------
				// Verifica o Status da entidade.
				//-------------------------------------------------------------------
				Do Case
					Case HVZ->HVZ_STATUS == 1
						cClass := " class='textoExec' "
						cDescr := STR0004 //"Executando"
					Case HVZ->HVZ_STATUS == 3				
						cClass := " class='texto3' "
						cDescr := STR0006 //"Finalizado"
					Case HVZ->HVZ_STATUS == 5
						cClass := " class='textoAtu' "
						cDescr := STR0042 //"Atualizado anteriormente"
					Case HVZ->HVZ_STATUS == 2
						cClass := " class='textoErro' "
						cDescr := STR0005 //"Finalizado com erro"
					Case HVZ->HVZ_STATUS == 4
						cClass := " class='textoCancel' "
						cDescr := STR0040 //"Cancelado"
				EndCase
	
				oHtmFile:nWriteLN("			<tr>")
				oHtmFile:nWriteLN("				<td " + cClass + " align='center'>"	+ cDescr +"</td>")
				oHtmFile:nWriteLN("				<td " + cClass + " align='center'>" 	+ BIXGetEntName( HVZ->HVZ_AREA ) + "</td>")			
				oHtmFile:nWriteLN("				<td " + cClass + " align='left'>")
				oHtmFile:nWriteLN(					HVZ->HVZ_ENTITY + " - " + BIXGetEntName( HVZ->HVZ_ENTITY ))
				oHtmFile:nWriteLN("				</td>")
				oHtmFile:nWriteLN("				<td " + cClass + " align='center'>" 	+ BIXDifTime( HVZ->HVZ_STARTD, HVZ->HVZ_STARTH, HVZ->HVZ_FINISD,  HVZ->HVZ_FINISH ) + "</td>")
				oHtmFile:nWriteLN("				<td " + cClass + " align='center'>"	+ cBIStr( HVZ->HVZ_RECORD ) + "</td>")
				oHtmFile:nWriteLN("				<td " + cClass + " align='center'>" 	+ cBIStr( HVZ->HVZ_PERIOF ) + " - " + cBIStr( HVZ->HVZ_PERIOT ) + "</td>")
				oHtmFile:nWriteLN("				<td " + cClass + " align='center'>" 	+ DToC( HVZ->HVZ_STARTD ) + " " + HVZ->HVZ_STARTH + "</td>")
				oHtmFile:nWriteLN("				<td " + cClass + " align='center'>" 	+ DToC( HVZ->HVZ_FINISD ) + " " + HVZ->HVZ_FINISH + "</td>")
				oHtmFile:nWriteLN("			</tr>")
				
				//------------------------------------------------------------------------------
				// Caso exista algum conteúdo para a entidade, o conteúdo é colocado na tela.
				//------------------------------------------------------------------------------
				If ( HVZ->HVZ_STATUS == 2 )
					oHtmFile:nWriteLN("			<tr>")				
					oHtmFile:nWriteLN("				<td " + cClass + " colspan='8' align='justify'>" + StrTran(HVZ->HVZ_MEMO, chr(10), "<br/>") + "</td>")
					oHtmFile:nWriteLN("			</tr>")
				ElseIf ( !Empty(HVZ->HVZ_MEMO) )
					oHtmFile:nWriteLN("			<tr>")	 			
					oHtmFile:nWriteLN("				<td colspan='8' align='justify' class='texto'>" + StrTran(HVZ->HVZ_MEMO, chr(10), "<br/>") + "</td>")
					oHtmFile:nWriteLN("			</tr>")
				EndIf		
				
				HVZ->( DBSkip() )
			EndDo
		EndIf
	
		oHtmFile:nWriteLN("		</table>")
		oHtmFile:nWriteLN("	</body>	")
		oHtmFile:nWriteLN("</html>")
		
		//-------------------------------------------------------------------
		// Fecha o arquivo e restaura a área.
		//-------------------------------------------------------------------
		oHtmFile:lClose()
	
		//-------------------------------------------------------------------
		// Chama a 'tela' de envio de e-mail e se deve mostrar o relatório no browser.
		//-------------------------------------------------------------------
		If ( lDialog )
			BIXLogSendReport( cPath, cReport )
			//-------------------------------------------------------------------
			// Remove o arquivo de relatório do LOG.
			//-------------------------------------------------------------------
			FErase(cPath + cReport)
		EndIf
	Else
		BIXSysOut( "BIXLOGRPT", STR0051, EXT_ST_ERROR ) // "Erro na criação do arquivo HTML"
	EndIf
	
	RestArea( aAreaProcess )
Return cPath + cReport

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogSendReport
Rotina que envia o relatório criado por e-mail e pergunta se o usuário 
deseja abrir o relatório pelo browser de internet.

@Param cPath String recebe o caminho + nome do arquivo para ser enviado por e-mail.
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Static Function BIXLogSendReport( cPath, cReport )
	Local oDialog 	:= Nil
	Local oMail		:= Nil
	Local aPosition	:= FWGetDialogSize( oMainWnd )
	Local cMail		:= Space( 255 )
	Local cSubject	:= ""
	Local cBody		:= ""
	Local lMail		:= .F.
	Local lSave		:= .F.
	Local lBrowser	:= .F.
	Local bOK  		:= {|| lSave := .T., oDialog:End() }
	Local bCancel	:= {|| oDialog:End() }

	Default cReport	:= ""
	Default cPath	:= ""

	//-------------------------------------------------------------------
	// Monta a tela de configuração. 
	//------------------------------------------------------------------- 
	DEFINE MSDIALOG oDialog TITLE STR0056 FROM 050, 150 TO 300,1000 PIXEL // "Relatório Gerado com sucesso"
    	@ 000, 000 MSPANEL oPanel OF oDialog SIZE 000,000 
		oPanel:Align := CONTROL_ALIGN_ALLCLIENT
		
		//-------------------------------------------------------------------
		// Campo 'Enviar arquivo HTML gerado por e-mail?'.
		//-------------------------------------------------------------------	
		@ 15,20 CHECKBOX lMail PROMPT STR0057 PIXEL SIZE 400,10 OF oPanel // "Enviar arquivo HTML gerado por e-mail ? "	
		
		//-------------------------------------------------------------------
		// Descrição do 'Enviar arquivo HTML gerado por e-mail?'.
		//-------------------------------------------------------------------
		@ 35,20 SAY STR0058 OF oPanel PIXEL // "Quem deve receber e-mail com o relatório gerado anexo ?"
		
		//-------------------------------------------------------------------
		// Campo 'Enviar arquivo HTML gerado por e-mail?'.
		//-------------------------------------------------------------------
		@ 45,20 MSGET oMail VAR cMail SIZE 400,10 OF oPanel PIXEL PICTURE "@"
		
		//-------------------------------------------------------------------
		// Campo 'Abrir arquivo HTML gerado no browser após confirmação?'.
		//-------------------------------------------------------------------	
		@ 65,20 CHECKBOX lBrowser PROMPT STR0059 PIXEL SIZE 400,10 OF oPanel // "Abrir arquivo HTML gerado no browser após confirmação? " 
	ACTIVATE MSDIALOG oDialog CENTERED ON INIT EnchoiceBar( oDialog, bOK, bCancel, .F., { },,,.F.,.F.,.F.,.T., .F. )
	
	//-------------------------------------------------------------------
	// Identifica se deve efetuar o envio e a abertura do arquivo.
	//-------------------------------------------------------------------	
	If ( lSave )
		//-------------------------------------------------------------------
		// Verifica se deve ser enviado por e-mail.
		//-------------------------------------------------------------------
		If ( lMail )
			//-------------------------------------------------------------------
			// Efetua o controle do envio por e-mail.
			//-------------------------------------------------------------------
			BIXLogManMail( 0, cMail, cPath + cReport )
		EndIf
		
		//-------------------------------------------------------------------
		// Verifica se deve ser aberto o browser.
		//-------------------------------------------------------------------
	  	If ( lBrowser )
		  	If ( CpyS2T ( cPath + cReport, GetTempPath(.T.), .T. ) )
		  		If ! ( GetRemoteType() == 5 )
			  		ShellExecute("OPEN", cBIFixPath( GetTempPath(.T.), "\") + cReport ,"" ,"" ,SW_SHOWMAXIMIZED )
		  		Else		
		  			MsgInfo(STR0067, STR0053) // "Relatório não disponível para visualização no SmartCliente HTML." ### "Aviso" 
		  		EndIf
		  	EndIf
	  	EndIf 
	EndIf
Return