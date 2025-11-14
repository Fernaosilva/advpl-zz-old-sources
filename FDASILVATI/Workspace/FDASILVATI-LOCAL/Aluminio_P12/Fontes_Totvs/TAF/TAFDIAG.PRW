#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFDIAG.CH"

#DEFINE _CRLF	Chr(13) + Chr(10)

//------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TAFDIAG 

Realiza diagnóstico no TAF

@Author  Anderson Costa
@Since   22/07/2015
@Version 1.0  

@Return ( Nil )

/*/  
//--------------------------------------------------------------------------------------------------
Function TAFDIAG()

// Monta interface para exibição dos dados
MontaTela()

Return()

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MontaTela 

Monta a tela de exibição do diagnóstico realizado

@Author  Anderson Costa
@Since   22/07/2015
@Version 1.0  

@Return ( Nil )

/*/  
//--------------------------------------------------------------------------------------------------
Static Function MontaTela()

Local aDados	:= ExecDiag() // Obtém dados do diagnóstico
Local oDlg		:=	Nil
Local oLayer	:=	Nil
Local aSize	:=	FWGetDialogSize( oMainWnd )

oDlg := MsDialog():New( aSize[1], aSize[2], aSize[3], aSize[4], "",,,, nOr( WS_VISIBLE, WS_POPUP ),,,,, .T.,,,, .F. )

oLayer := FWLayer():New()

oLayer:Init( oDlg, .T. )

oLayer:AddLine( "LINE01", 60 )
oLayer:AddCollumn( "BOX01", 100,, "LINE01" )
oLayer:AddWindow( "BOX01", "PANEL01", STR0001, 100, .F.,,, "LINE01" ) //"Diagnóstico do Ambiente"
FPanel01( oLayer:GetWinPanel( "BOX01", "PANEL01", "LINE01" ), aDados ) //Contrução do painel - Ambiente

oLayer:AddLine( "LINE02", 40 )
oLayer:AddCollumn( "BOX02", 100,, "LINE02" )
oLayer:AddWindow( "BOX02", "PANEL02", STR0002, 100, .F.,,, "LINE02" ) //"Diagnóstico do Sistema"
FPanel02( oLayer:GetWinPanel( "BOX02", "PANEL02", "LINE02" ), aDados ) //Contrução do painel - Sistem

oDlg:Activate()
	
Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FPanel01

Painel de diagnóstico - DbAccess

@Param		oPanel	->	Janela para criação de interface

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FPanel01( oPanel, aDados )

Local oChave := TFont():New('Courier new',,-16,,.F.)
Local oValor := TFont():New('Courier new',,-16,,.T.)
Local oObs := TFont():New('Courier new',,-16,,.T.)
Local nCor := 0
Local cStatus := ""
Local cObs := ""

Local oBtExpTxt := Nil
Local oBtDbAccess := Nil
Local oBtBinario := Nil
Local oBtMemoMega := Nil
Local oBtLIB := Nil

// Botão para exportação em arquivo texto
oBtExpTxt := TButton():New( 002, 500, STR0003,oPanel,{||ExpDiagTxt(aDados)}, 40,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Exportar" 

// Totvs Application Server (Binário)
TSay():New( 005, 010, { || STR0004 }, oPanel,,oChave,,,, .T.,    ,, 110, 010 ) //"Totvs Application Server: "
If aDados[1]
	TSay():New( 005, 100, { || STR0005 }, oPanel,,oValor,,,, .T.,CLR_GREEN,, 150, 010 ) //"ATUALIZADO"
Else
	TSay():New( 005, 100, { || STR0006 }, oPanel,,oValor,,,, .T.,CLR_RED,, 150, 010 ) //"DESATUALIZADO"

	@015,280 SAY oBtBinario PROMPT "<u>" + STR0007 + "</u>" SIZE 150,010 OF oPanel HTML PIXEL //"Entenda mais sobre o Totvs Application Server"
	oBtBinario:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-TotvsApplicationServer","","",1) }
EndIf
TSay():New( 005, 280, { || "Build: " + GetBuild() }        , oPanel,,oObs  ,,,, .T.,    ,, 150, 010 )

// Totvs DbAccess (TopConnect)
TSay():New( 025, 010, { || STR0008 }, oPanel,,oChave,,,, .T.,    ,, 110, 010 ) //"Totvs DbAccess: "
If aDados[2]	
	if "ORACLE" $ Upper(TcGetDB())
		TSay():New( 025, 100, { || STR0031 }, oPanel,,oValor,,,, .T.,CLR_BLACK,, 150, 010 ) //"Verificar Manualmente"
		@035,280 SAY oBtDBAccess PROMPT "<u>"+ STR0009 +"</u>" SIZE 150,010 OF oPanel HTML PIXEL //"Entenda mais sobre o Totvs DbAccess"
		oBtDBAccess:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-TotvsDbAccess","","",1) }
	else
		TSay():New( 025, 100, { || STR0005 }, oPanel,,oValor,,,, .T.,CLR_GREEN,, 150, 010 ) //"ATUALIZADO"
	endif
Else
	TSay():New( 025, 100, { || STR0006 }, oPanel,,oValor,,,, .T.,CLR_RED,, 150, 010 ) //"DESATUALIZADO"

	@035,280 SAY oBtDBAccess PROMPT "<u>"+ STR0009 +"</u>" SIZE 150,010 OF oPanel HTML PIXEL //"Entenda mais sobre o Totvs DbAccess"
	oBtDBAccess:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-TotvsDbAccess","","",1) }
EndIf
TSay():New( 025, 280, { || STR0010 + TCGetBuild() }        , oPanel,,oObs  ,,,, .T.,    ,, 150, 010 ) //"Build: "

// LIB
TSay():New( 050, 010, { || STR0011 }, oPanel,,oChave,,,, .T.,    ,, 110, 010 ) //"LIB: "
If aDados[3]
	TSay():New( 050, 100, { || STR0005 }, oPanel,,oValor,,,, .T.,CLR_GREEN,, 150, 010 ) //"ATUALIZADO"
Else
	TSay():New( 050, 100, { || STR0006 }, oPanel,,oValor,,,, .T.,CLR_RED,, 150, 010 ) //"DESATUALIZADO"

	@050,280 SAY oBtLIB PROMPT "<u>"+ STR0012 +"</u>" SIZE 150,010 OF oPanel HTML PIXEL //"Entenda mais sobre a LIB"
	oBtLIB:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-LIB","","",1) }
EndIf

// Chave TopMemoMega no .INI
TSay():New( 70, 010, { || STR0013 }, oPanel,,oChave,,,, .T.,    ,, 110, 010 ) //"TopMemoMega: "
If aDados[4]
	TSay():New( 70, 100, { || STR0017 }, oPanel,,oValor,,,, .T.,CLR_GREEN,, 150, 010 ) //"HABILITADO"
Else
	TSay():New( 70, 100, { || STR0018 }, oPanel,,oValor,,,, .T.,CLR_RED,, 150, 010 ) //"DESABILITADO"

	@70,280 SAY oBtMemoMega PROMPT "<u>"+ STR0014 +"</u>" SIZE 150,010 OF oPanel HTML PIXEL //"Entenda mais sobre o TopMemoMega"
	oBtMemoMega:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-TopMemoMega","","",1) }
EndIf

// Auto Recno
TSay():New( 90, 010, { || STR0015 }, oPanel,,oChave,,,, .T.,    ,, 110, 010 ) //"Auto Recno: "
If Empty(aDados[5])
	TSay():New( 90, 100, { || STR0017 }, oPanel,,oValor,,,, .T.,CLR_GREEN,, 150, 010 ) //"HABILITADO"
Else
	TSay():New( 90, 100, { || STR0018 }, oPanel,,oValor,,,, .T.,CLR_RED,, 150, 010 ) //"DESABILITADO"

	@90,280 SAY oBtAutoRec PROMPT "<u>"+ STR0016 +"</u>" SIZE 150,010 OF oPanel HTML PIXEL //"Entenda mais sobre o Auto Recno"
	oBtAutoRec:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-AutoRecno","","",1) }
EndIf

// CLOB
TSay():New( 110, 010, { || STR0019 }, oPanel,,oChave,,,, .T.,    ,, 110, 010 ) // "CLOB: "
TSay():New( 110, 100, { || STR0031 }, oPanel,,oValor,,,, .T.,CLR_BLACK,, 150, 010 ) // "Verificar manualmente"

@110,280 SAY oBtCLOB PROMPT "<u>"+"Entenda mais sobre o CLOB"+"</u>" SIZE 150,010 OF oPanel HTML PIXEL
oBtCLOB:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-CLOB","","",1) }
/*
TSay():New( 110, 010, { || "CLOB: " }, oPanel,,oChave,,,, .T.,    ,, 110, 010 )
If aDados[6]
	TSay():New( 110, 100, { || "HABILITADO" }       , oPanel,,oValor,,,, .T.,CLR_GREEN,, 150, 010 )
Else
	TSay():New( 110, 100, { || "DESABILITADO" }       , oPanel,,oValor,,,, .T.,CLR_RED,, 150, 010 )

	@110,280 SAY oBtCLOB PROMPT "<u>"+"Entenda mais sobre o CLOB"+"</u>" SIZE 150,010 OF oPanel HTML PIXEL
	oBtCLOB:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-CLOB","","",1) }
EndIf
*/

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FPanel02

Painel de diagnóstico - Sistema

@Param		oPanel	->	Janela para criação de interface

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FPanel02( oPanel, aDados )

Local oChave := TFont():New('Courier new',,-16,,.F.)
Local oValor := TFont():New('Courier new',,-16,,.T.)
Local oObs := TFont():New('Courier new',,-16,,.T.)
Local nCor := 0
Local cStatus := ""
Local cObs := ""

Local oBtDic := Nil
Local oBtRPO := Nil
Local oBtLayout := Nil
Local oBtAutoCont := Nil
Local oBtAutoRec := Nil
Local oBtCLOB := Nil
Local oBtECF := Nil

// Dicionário
TSay():New( 005, 010, { || STR0020 }, oPanel,,oChave,,,, .T.,    ,, 110, 010 ) // "Dicionário: "
TSay():New( 005, 103, { || aDados[7] }, oPanel,,oValor,,,, .T.,CLR_BLACK,, 150, 010 )

@005,280 SAY oBtDic PROMPT "<u>"+ STR0021 +"</u>" SIZE 150,010 OF oPanel HTML PIXEL // "Entenda mais sobre o Dicionário"
oBtDic:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-Dicionário","","",1) }

// RPO
TSay():New( 025, 010, { || STR0022 }, oPanel,,oChave,,,, .T.,    ,, 110, 010 ) // "RPO: "
TSay():New( 025, 103, { || 'Release ' + GetRpoRelease() }, oPanel,,oValor,,,, .T.,CLR_BLACK,, 150, 010 )

@025,280 SAY oBtRPO PROMPT "<u>"+"Entenda mais sobre o RPO"+"</u>" SIZE 150,010 OF oPanel HTML PIXEL
oBtRPO:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-RPO","","",1) }

/*
// Layout Integração
TSay():New( 045, 010, { || STR0023 }, oPanel,,oChave,,,, .T.,    ,, 110, 010 ) // "layout.def: "
If aDados[9,1] == 0
	TSay():New( 045, 100, { || STR0005 }, oPanel,,oValor,,,, .T.,CLR_GREEN,, 150, 010 ) // "ATUALIZADO"
Else
	If aDados[9,1] == 1
		TSay():New( 045, 100, { || STR0006 }, oPanel,,oValor,,,, .T.,CLR_RED,, 150, 010 ) // "DESATUALIZADO"
	ElseIf aDados[9,1] == 2
		TSay():New( 045, 100, { || STR0024 }, oPanel,,oValor,,,, .T.,CLR_RED,, 150, 010 ) // "EDITADO"
	Else
		TSay():New( 045, 100, { || STR0038 }, oPanel,,oValor,,,, .T.,CLR_RED,, 150, 010 ) // "NÃO ENCONTRADO"
	EndIf

	@055,280 SAY oBtLayout PROMPT "<u>"+ STR0025 +"</u>" SIZE 150,010 OF oPanel HTML PIXEL // "Entenda mais sobre o layout.def"
	oBtLayout:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-layout.def","","",1) }
EndIf
If aDados[9,1] <> 3
	TSay():New( 045, 280, { || STR0026 + aDados[9,2] + " " + aDados[9,3]}, oPanel,,oObs  ,,,, .T.,    ,, 250, 010 ) // "Arquivo encontrado com data de "
EndIf
*/

// autocontidas.taf
TSay():New( 45, 010, { || "Autocontidas:" }, oPanel,,oChave,,,, .T.,    ,, 150, 010 ) // "autocontidas.taf: "
If aDados[10]
	TSay():New( 45, 103, { || STR0005 }, oPanel,,oValor,,,, .T.,CLR_GREEN,, 150, 010 ) // "ATUALIZADO"
Else
	TSay():New( 45, 103, { || STR0006 }, oPanel,,oValor,,,, .T.,CLR_RED,, 150, 010 ) // "DESATUALIZADO"

	@45,280 SAY oBtAutoCont PROMPT "<u>"+ STR0028 +"</u>" SIZE 150,010 OF oPanel HTML PIXEL // "Entenda mais sobre o autocontidas.taf"
	oBtAutoCont:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-autocontidas.taf","","",1) }
EndIf

// Status ECF
TSay():New( 65, 010, { || "Status ECF: " + DiagVldECF(aDados) }, oPanel,,oValor,,,, .T.,    ,, 500, 010 )
@75,280 SAY oBtECF PROMPT "<u>"+ 'Passo-a-passo para a correta atualização do ECF(clique aqui)' +"</u>" SIZE 150,010 OF oPanel HTML PIXEL
oBtECF:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=187533241","","",1) }

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} VldBinario

Valida versão do Binário (AppServer)

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function VldBinario()

Local lRet := .F.

// Versão binário - AppServer
lRet := Substr(Trim(GetBuild()),1,12) >= "7.00.131227A"

Return(lRet)

//---------------------------------------------------------------------
/*/{Protheus.doc} VldTopConn

Valida versão do DbAccess (TopConnect)

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function VldTopConn()

Local lRet := .F.

// Versão Build DbAccess
lRet :=  Trim(TCGetBuild()) >= "20141119"

Return(lRet)

//---------------------------------------------------------------------
/*/{Protheus.doc} VldLIB

Valida a LIB

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function VldLIB()

Local lRet := .F.

// Verifica data de um fonte da LIB que foi alterado no release 12.1.005
lRet := DToS(GetAPOInfo("PROTHEUSFUNCTIONMVC.PRX")[4]) >= '20150424'

Return(lRet)

//---------------------------------------------------------------------
/*/{Protheus.doc} VldMemoMega

Valida a chave TopMemoMega no .INI

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function VldMemoMega()

Local lRet := .F.

// Chave TopMemoMega no .INI
lRet := GetSrvProfString("TOPMEMOMEGA","") == "1"

Return(lRet)

//---------------------------------------------------------------------
/*/{Protheus.doc} VldAutoRec

Valida se as tabelas possuem Auto Recno controlado pelo SGBD

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return	cRet - String com as tabelas sem auto recno

/*/
//---------------------------------------------------------------------
Static Function VldAutoRec()

Local cRet := ""

If Substr(Tcinternal(28,"TAFST1"),2,1) == "N"
	cRet := "TAFST1"
EndIf

If Substr(Tcinternal(28,"TAFST2"),2,1) == "N"
	cRet += Iif(!Empty(cRet),", TAFST2","TAFST2")
EndIf

If Substr(Tcinternal(28,"TAFECF_" + cEmpAnt),2,1) == "N"
	cRet += Iif(!Empty(cRet),", TAFECF_" + cEmpAnt,"TAFECF_" + cEmpAnt)
EndIf

If Substr(Tcinternal(28,"TAFSPED_" + cEmpAnt),2,1) == "N"
	cRet += Iif(!Empty(cRet),", TAFSPED_" + cEmpAnt,"TAFSPED_" + cEmpAnt)
EndIf

If Substr(Tcinternal(28,"TAFGERCTL"),2,1) == "N"
	cRet += Iif(!Empty(cRet),", TAFGERCTL","TAFGERCTL")
EndIf

//If Substr(Tcinternal(28,RetSQLName("C01")),2,1) == "N"
//	cRet += Iif(!Empty(cRet),", " + RetSQLName("C01"),RetSQLName("C01"))
//EndIf

Return(cRet)

//---------------------------------------------------------------------
/*/{Protheus.doc} VldCLOB

Valida o CLOB

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return	.F. - Habilitado
			.T. - Desabilitado

/*/
//---------------------------------------------------------------------
Static Function VldCLOB()

Local lRet := .F.

Return(lRet)

//---------------------------------------------------------------------
/*/{Protheus.doc} VldDicion

Valida o Dicionário

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function VldDicion()

Local cRet := ''

//Versão 12, verifico se existem tabelas e campos para saber qual a versão de release que o cliente está
If Substr(GetRpoRelease(),1,2) == '12'
	if AliasIndic( 'CHA' )   
		if AliasIndic( 'T07' ) .And. TAFColumnPos( 'C1E_RPPS' )
			if AliasIndic( 'T18' ) .And. AliasIndic( 'T19' ) 
				cRet := STR0042 //Release 12.1.007
			else
				cRet := STR0041 //Release 12.1.006
			endif
		else
			cRet := STR0040 //Release 12.1.005
		endif
	else
		cRet := STR0039 //Release anterior a 12.1.005
	endif
Else
	if AliasIndic( 'CHA' )  
		if AliasIndic( 'T07' ) .And. TAFColumnPos( 'C1E_RPPS' )
			if AliasIndic( 'T18' ) .And. AliasIndic( 'T19' ) 
				cRet := STR0043 //Release 11.80.14
			else
				cRet := STR0044 //Release 11.80.13
			endif
		else
			cRet := STR0045 //Release 11.80.12
		endif
	else
		cRet := STR0046 //Release anterior a 11.80.14
	endif
EndIf 

Return(cRet)

//---------------------------------------------------------------------
/*/{Protheus.doc} VldRPO

Valida o RPO

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function VldRPO()

Local lRet := .F.

If Substr(GetRpoRelease(),1,2) == '12'
	// Na 12, utiliza a função que obtem a versão do RPO
	lRet := GetRpoRelease() == '12.1.007'
Else
	// Na 11, verifica se existe um fonte que foi criado no release corrente 
	lRet := Len(GetAPOInfo("TAFIntegraeSocial.PRW")) > 0
EndIf 

Return(lRet)

//---------------------------------------------------------------------
/*/{Protheus.doc} VldLayout

Valida o layout.def

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return	0 - Atualizado
			1 - Desatualizado
			2 - Editado
			3 - Não encontrado

/*/
//---------------------------------------------------------------------
Static Function VldLayout()

// http://tdn.totvs.com/pages/viewpage.action?pageId=23889341
// Cria um array multidimensional com as informações sobre uma pasta no sistema operacional e os seus arquivos.
//Directory("C:\\TOTVS\\Ambientes\\P12\\protheus_data\\system\\layout.def")[1,3] //Data arquivo
//Directory("C:\\TOTVS\\Ambientes\\P12\\protheus_data\\system\\layout.def")[1,4] //Hora arquivo

Local nRet := 0
Local cDataVld := "20151020"	// Data válida
Local cHoraVld := "1556"			// Hora válida
Local cDataArq := ""				// Data do arquivo no ambiente (utilizada na validação)
Local cHoraArq := ""				// Hora do arquivo no ambiente (utilizada na validação)
Local cDataRet := ""				// Data do arquivo no ambiente (utilizada para exibição)
Local cHoraRet := ""				// Hora do arquivo no ambiente (utilizada para exibição)
Local aLayout	:= {}
Local cBarra	:= if( isSrvUnix() , '/' , '\' )
Local cStartP	:= GetSrvProfString( "Startpath" , "" )

if subStr( cStartP , len( cStartP ) - 1 ) <> cBarra
	aLayout	:=	directory( cStartP + cBarra + "LAYOUT.DEF" )
else
	aLayout	:=	directory( cStartP + "LAYOUT.DEF" )
endif

If Len(aLayout) > 0

	cDataArq := DtoS(aLayout[1,3])	// Data do arquivo no ambiente
	cHoraArq := aLayout[1,4]			// Hora do arquivo no ambiente
	
	cDataRet := DtoS(aLayout[1,3])		// Data do arquivo no ambiente
	cHoraRet := aLayout[1,4]	// Hora do arquivo no ambiente
	
	cDataRet := Substr(cDataRet,7,2) + "/" + Substr(cDataRet,5,2) + "/" + Substr(cDataRet,1,4)
	cHoraArq := Substr(cHoraArq,1,2) + Substr(cHoraArq,4,2)
	
	// Verifica se a data do arquivo é igual a data válida
	If cDataArq == cDataVld
		// Verifica se a hora do arquivo é igual a hora válida
		If cHoraArq == cHoraVld
			nRet := 0
		Else
			// Verifica se a hora do arquivo é anterior à hora válida
			If cHoraArq < cHoraVld
				nRet := 1
			Else
				// Se a hora do arquivo é posterior à hora válida, o arquivo foi editado
				nRet := 2
			EndIf
		EndIf	
	Else
		// Verifica se a data do arquivo é anterior à data válida
		If cDataArq < cDataVld
			nRet := 1
		Else
			// Se a data do arquivo é posterior à data válida, o arquivo foi editado
			nRet := 2
		EndIf
	EndIf
Else
	// Arquivo layout.def não encontrado
	nRet := 3
EndIf

Return({nRet,cDataRet,cHoraRet})

//---------------------------------------------------------------------
/*/{Protheus.doc} VldAutoCon

Valida a autocontida

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return	.F. - Desatualizado
			.T. - Atualizado

/*/
//---------------------------------------------------------------------
Static Function VldAutoCon()

Local lRet := .F.
Local nVerAtu := GetNewPar( "MV_VAUTCONT" , 1000 ) // Parâmetro que indica qual a versão atual das autocontidas na base do cliente
Local nVerBase := FTafVAutoC() 

lRet := ( nVerAtu >=  nVerBase )

Return(lRet)

//---------------------------------------------------------------------
/*/{Protheus.doc} ExpDiagTxt

Exporta diagnóstico para arquivo texto

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

/*/
//---------------------------------------------------------------------
Static Function ExpDiagTxt(aDados)

Local cTexto		:= ""
Local nHandle		:= 0
Local cFile		:= ""
Local cFileTxt	:= ""
Local cStartPath	:= GetSrvProfString( "StartPath" , "" )

cTexto := "-------------------------------------------" 
cTexto += _CRLF
cTexto += STR0029 // "- TAF - DIAGNÓSTICO DE AMBIENTE E SISTEMA -" 
cTexto += _CRLF
cTexto += "-------------------------------------------" 
cTexto += _CRLF + _CRLF

// Totvs Application Server (Binário)
If aDados[1]
	cTexto += STR0004 + STR0005 + " - " + STR0010 + GetBuild() // "Totvs Application Server:" ## "ATUALIZADO" ## "Build: " 
Else
	cTexto += STR0004 + STR0006 + " - " + STR0010 + GetBuild()  // "Totvs Application Server:" ## "DESATUALIZADO" ## "Build: "
EndIf

cTexto += _CRLF + _CRLF

// Totvs DbAccess (TopConnect)
If aDados[2]
	cTexto += STR0008 + STR0005 + " - " + STR0010 + TCGetBuild() // "Totvs DbAccess: " ## "ATUALIZADO" ## "Build: "
Else
	cTexto += STR0008 + STR0006 + " - " + STR0010 + TCGetBuild() // "Totvs DbAccess: " ## "DESATUALIZADO" ## "Build: "
EndIf

cTexto += _CRLF + _CRLF

// LIB
If aDados[3]
	cTexto += STR0011 + STR0005 // "LIB: " ## "ATUALIZADO"
Else
	cTexto += STR0011 + STR0006 // "LIB: " ## "DESATUALIZADO"
EndIf

cTexto += _CRLF + _CRLF

// Chave TopMemoMega no .INI
If aDados[4]
	cTexto += STR0013 + STR0017 // "TopMemoMega: " ## "HABILITADO"
Else
	cTexto += STR0013 + STR0018 // "TopMemoMega: " ## "DESABILITADO"
EndIf

cTexto += _CRLF + _CRLF

// Auto Recno
If Empty(aDados[5])
	cTexto += STR0015 + STR0017 // "Auto Recno: " ## "HABILITADO"
Else
	cTexto += STR0015 + STR0018 + " - " + STR0030 + aDados[5] // "Auto Recno: " ## "DESABILITADO" ## "Tabelas: "
EndIf

cTexto += _CRLF + _CRLF

// CLOB
cTexto += STR0019 + STR0031 // "CLOB: " ## "Verificar manualmente"
/*
If aDados[6]
	cTexto += "CLOB: HABILITADO"
Else
	cTexto += "CLOB: DESABILITADO"
EndIf
*/

cTexto += _CRLF + _CRLF

// Dicionário
/*If aDados[7]
	cTexto += STR0020 + STR0005 // "Dicionário: " ## "ATUALIZADO"
Else
	cTexto += STR0020 + STR0006 // "Dicionário: " ## "DESATUALIZADO"
EndIf*/

cTexto += STR0020 + aDados[7] // "Dicionário: " ##

cTexto += _CRLF + _CRLF

// RPO
If aDados[8]
	cTexto += STR0022 + STR0005 // "RPO: " ## "ATUALIZADO"
Else
	cTexto += STR0022 + STR0006 // "RPO: " ## "DESATUALIZADO"
EndIf

cTexto += _CRLF + _CRLF

/*// layout.def
If aDados[9,1] == 0
	cTexto += STR0023 + STR0005 // "layout.def: " ## "ATUALIZADO"
Else
	If aDados[9,1] == 1
		cTexto += STR0023 + STR0006 // "layout.def: " ## "DESATUALIZADO"
	ElseIf aDados[9,1] == 2
		cTexto += STR0023 + STR0024 // "layout.def: " ## "EDITADO"
	Else
		cTexto += STR0023 + STR0038 // "layout.def: " ## "EDITADO"
	EndIf
EndIf
If aDados[9,1] <> 3
	cTexto += " - " + STR0026 + aDados[9,2] + " " + aDados[9,3] // "Arquivo disponível com data de "
EndIf

cTexto += _CRLF + _CRLF
*/
// autocontidas.taf
If aDados[10]
	cTexto += STR0027 + STR0005 // "autocontidas.taf:" ## "ATUALIZADO"
Else
	cTexto += STR0027 + STR0006 // "autocontidas.taf:" ## "DESATUALIZADO"
EndIf
cTexto += _CRLF + _CRLF 

//Validação do ECF
cTexto += DiagVldECF(aDados)


//Tratamento para Linux onde a barra eh invertida
If GetRemoteType() == 2
	If !Empty( cStartPath ) .and. ( SubStr( cStartPath, Len( cStartPath ), 1 ) <> "/" )
		cStartPath +=	"/"
	EndIf
Else
	If !Empty(cStartPath) .and. ( SubStr( cStartPath, Len( cStartPath ), 1 ) <> "\" )
		cStartPath +=	"\"
	EndIf
EndIf

cFile    := AllTrim("TAF_Diagnostico_" + DToS(dDataBase) + "_" + StrTran(Time(),":","")) + ".txt"
cFileTxt := cStartPath + cFile

nHandle := MsFCreate(cFileTxt)

If nHandle < 0
	Aviso(STR0032,STR0033 + cFile + "." + STR0034 + cValToChar( FError() ),{STR0035},3) // "Geração de Arquivo Texto" ## "Não foi possível criar o arquivo: " ## "Erro: " ## "Ok"
Else
	WrtStrTxt(nHandle,cTexto)
	Aviso(STR0032,STR0036 + cFile + " " + STR0037 + cStartPath + ".",{STR0035},3) // "Geração de Arquivo Texto" ## "Arquivo: " ## "gerado com sucesso no Diretório: " ## "Ok"
EndIf

FClose(nHandle)

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} ExecDiag

Executa diagnóstico e retorna as informações em um array

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return	aDiag
			[1] - Totvs Application Server
			[2] - Totvs DbAccess (TopConnect)
			[3] - LIB
			[4] - Chave TopMemoMega no .INI
			[5] - Auto Recno
			[6] - CLOB
			[7] - Dicionário
			[8] - RPO
			[9] - layout.def
			[10] - autocontidas.taf

/*/
//---------------------------------------------------------------------
Static Function ExecDiag()

Local aDiag := {}

// 1 - Totvs Application Server (Binário)
aAdd(aDiag, VldBinario())

// 2 - Totvs DbAccess (TopConnect)
aAdd(aDiag, VldTopConn())

// 3 - LIB
aAdd(aDiag, VldLIB())

// 4 - Chave TopMemoMega no .INI
aAdd(aDiag, VldMemoMega())

// 5 - Auto Recno ativo 
aAdd(aDiag, VldAutoRec())

// 6 - CLOB ativo
aAdd(aDiag, VldCLOB())

// 7 - Dicionário
aAdd(aDiag, VldDicion())

// 8 - RPO
aAdd(aDiag, VldRPO())

// 9 - Layout.def
aAdd(aDiag, VldLayout())

// 10 - Autocontidas.taf
aAdd(aDiag, VldAutoCon())

// 11 - Status ECF
aAdd(aDiag, VldDicECF())

Return (aDiag)

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFVldPreReq

Função utilizada para retornar se o ambiente atende aos pré-requisitos do sistema

@Author	Luccas Curcio
@Since		22/06/2016
@Version	1.0

@Return	.T. se ambiente atende pré-requisitos
		.F. se ambiente não atende pré-requisitos

/*/
//---------------------------------------------------------------------
function TAFVldPreReq()

return VldBinario() .and. VldTopConn() .and. VldMemoMega()

//---------------------------------------------------------------------
/*/{Protheus.doc} DiagVldECF

Função para retornar as validações do ECF

@Author	Gustavo G. Rueda
@Since		06/07/2017
@Version	1.0
/*/
//---------------------------------------------------------------------

Static Function DiagVldECF(aDados)

Local	cTexto	:=	'TAF Implantado?(' + aDados[11,1] + '), ECF Atualizado?(' 
cTexto	+=	Iif( aDados[11,2]=='S' .And. VldRPOECF(), 'S', 'N' )
cTexto += '), UPDTAF executado?(' + aDados[11,3] + ')'

Return cTexto