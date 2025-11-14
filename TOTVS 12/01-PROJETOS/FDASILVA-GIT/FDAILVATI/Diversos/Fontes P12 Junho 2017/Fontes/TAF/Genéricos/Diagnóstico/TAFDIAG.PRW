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

Local oChave	:=	TFont():New( "Courier new",, -16,, .F. )
Local oValor	:=	TFont():New( "Courier new",, -16,, .T. )
Local oObs		:=	TFont():New( "Courier new",, -16,, .T. )
Local nCor		:=	0
Local cStatus	:=	""
Local cObs		:=	""

Local oBtExpTxt	:=	Nil
Local oBtDbAccess	:=	Nil
Local oBtBinario	:=	Nil
Local oBtMemoMega	:=	Nil
Local oBtLIB		:=	Nil
Local oBtSGBD		:=	Nil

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

// USA TOP?
TSay():New( 130, 010, { || "TAF com SGBD: " }, oPanel,, oChave,,,, .T.,,, 110, 010 )
If aDados[11]
	TSay():New( 130, 100, { || "HABILITADO" }, oPanel,, oValor,,,, .T., CLR_GREEN,, 150, 010 )
Else
	TSay():New( 130, 100, { || "DESABILITADO" }, oPanel,, oValor,,,, .T., CLR_RED,, 150, 010 )

	@130,280 SAY oBtSGBD PROMPT "<u>" + "Entenda mais sobre o TAF com SGBD" + "</u>" SIZE 150,010 OF oPanel HTML PIXEL
	oBtSGBD:bLClicked := { || ShellExecute( "open", "http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-CLOB", "", "", 1 ) }
EndIf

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
Local oBtECF  := Nil
Local oBtURL  := Nil

// Dicionário
TSay():New( 005, 010, { || "Marca TAF -> Dic: " }, oPanel,,oChave,,,, .T.,    ,, 110, 010 ) // "Dicionário: "
TSay():New( 005, 103, { || aDados[7] }, oPanel,,oValor,,,, .T.,CLR_BLACK,, 150, 010 )

@005,280 SAY oBtDic PROMPT "<u>"+ STR0021 +"</u>" SIZE 150,010 OF oPanel HTML PIXEL // "Entenda mais sobre o Dicionário"
oBtDic:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-Dicionário","","",1) }

// RPO
TSay():New( 025, 010, { || "Marca TAF -> " + STR0022 }, oPanel,,oChave,,,, .T.,    ,, 110, 010 ) // "RPO: "
TSay():New( 025, 103, { || aDados[8] }, oPanel,,oValor,,,, .T.,CLR_BLACK,, 150, 010 )

@025,280 SAY oBtRPO PROMPT "<u>"+"Entenda mais sobre o RPO"+"</u>" SIZE 150,010 OF oPanel HTML PIXEL
oBtRPO:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-RPO","","",1) }

/*
// Layout Integração
TSay():New( 045, 010, { || STR0023 }, oPanel,,oChave,,,, .T.,    ,, 110, 010 ) // "layout.def: "
If aDados[9,1] == 0
	TSay():New( 045, 103, { || STR0005 }, oPanel,,oValor,,,, .T.,CLR_GREEN,, 150, 010 ) // "ATUALIZADO"
Else
	If aDados[9,1] == 1
		TSay():New( 045, 103, { || STR0006 }, oPanel,,oValor,,,, .T.,CLR_RED,, 150, 010 ) // "DESATUALIZADO"
	ElseIf aDados[9,1] == 2
		TSay():New( 045, 103, { || STR0024 }, oPanel,,oValor,,,, .T.,CLR_RED,, 150, 010 ) // "EDITADO"
	Else
		TSay():New( 045, 103, { || STR0038 }, oPanel,,oValor,,,, .T.,CLR_RED,, 150, 010 ) // "NÃO ENCONTRADO"
	EndIf

	@055,280 SAY oBtLayout PROMPT "<u>"+ STR0025 +"</u>" SIZE 150,010 OF oPanel HTML PIXEL // "Entenda mais sobre o layout.def"
	oBtLayout:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-layout.def","","",1) }
EndIf
If aDados[9,1] <> 3
	TSay():New( 045, 280, { || STR0026 + aDados[9,2] + " " + aDados[9,3]}, oPanel,,oObs  ,,,, .T.,    ,, 250, 010 ) // "Arquivo encontrado com data de "
EndIf
*/

// autocontidas.taf
TSay():New( 45, 010, { || "Autocontidas" }, oPanel,,oChave,,,, .T.,    ,, 100, 010 ) // "autocontidas.taf: "
If aDados[10]
	TSay():New( 45, 103, { || STR0005 }, oPanel,,oValor,,,, .T.,CLR_GREEN,, 150, 010 ) // "ATUALIZADO"
Else
	TSay():New( 45, 103, { || STR0006 }, oPanel,,oValor,,,, .T.,CLR_RED,, 150, 010 ) // "DESATUALIZADO"

	@45,280 SAY oBtAutoCont PROMPT "<u>"+ STR0028 +"</u>" SIZE 150,010 OF oPanel HTML PIXEL // "Entenda mais sobre o autocontidas.taf"
	oBtAutoCont:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-autocontidas.taf","","",1) }
EndIf

// Status ECF
TSay():New( 65, 010, { || "Status ECF: " }, oPanel,,oValor,,,, .T.,    ,, 100, 010 )
If aDados[12]
	TSay():New( 65, 103, { || STR0005 }, oPanel,,oValor,,,, .T.,CLR_GREEN,, 150, 010 ) // "ATUALIZADO"
Else
	TSay():New( 65, 103, { || STR0006 }, oPanel,,oValor,,,, .T.,CLR_RED,, 150, 010 ) // "DESATUALIZADO"
EndIf

@65,280 SAY oBtECF PROMPT "<u>"+ 'Passo-a-passo para a correta atualização do ECF(clique aqui)' +"</u>" SIZE 150,010 OF oPanel HTML PIXEL
oBtECF:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/pages/viewpage.action?pageId=187533241","","",1) }

// Retorno do Web Service
TSay():New( 085, 010, { || "Web Service: " }, oPanel,,oChave,,,, .T.,    ,, 110, 010 ) 

If !Empty(AllTrim(aDados[13]))
	@85,103 SAY oBtURL PROMPT "<b><u><h3><font  color='#000092'>"+ aDados[13] + "</font></h3></u></b>" SIZE 150,010 OF oPanel HTML PIXEL
	oBtURL:bLClicked := {|| ShellExecute("open",aDados[13],"","",1) }
Else
	TSay():New( 085, 103, { || 'Web Service não configurado' }, oPanel,,oValor,,,, .T.,CLR_BLACK,, 150, 010 )
EndIf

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

Local cData	as character

cData	:=	""

If FindFunction( "__FWLibVersion" ) //Disponével somente a partir da label 20151008
	cData := __FWLibVersion()
Else
	//Verifica data de um fonte da LIB que foi alterado na release 12.1.005
	cData := DToS( GetAPOInfo( "PROTHEUSFUNCTIONMVC.PRX" )[4] )
EndIf

Return( cData >= "20150424" )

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
	if tafAlsInDic( 'CHA' ) //tabela criada no release 12.1.5   
		if tafAlsInDic( 'T07' ) .And. TAFColumnPos( 'C1E_RPPS' ) //tabela criada no release 12.1.6
			if tafAlsInDic( 'T18' ) .And. tafAlsInDic( 'T19' ) //tabela criada no release 12.1.7
				if tafAlsInDic( "LEF" ) //tabela criada no release 12.1.14
					if tafAlsInDic( "CWV" ) //tabela criada no release 12.1.16
						if tafAlsInDic( "T70" ) //tabela criada no release 12.1.17
							cRet := "Release 12.1.017" //Release 12.1.017
						else
							cRet := "Release 12.1.016" //Release 12.1.016
						endif	
					else
						cRet := "Release 12.1.014" //Release 12.1.014
					endif
				else
					cRet := STR0042 //Release 12.1.007
				endif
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
	
	/*// Na 12, utiliza a função que obtem a versão do RPO
	lRet := GetRpoRelease() == '12.1.007'*/
	
	if len( getApoInfo("TAFXECF.PRW") ) > 0 //fonte criado no release 12.1.5   
		if len( getApoInfo("TAFA389.PRW") ) > 0 //fonte criado no release 12.1.6
			if len( getApoInfo("TAFXGIRJ.PRW") ) > 0 //fonte criado no release 12.1.7
				if len( getApoInfo("TAFXDAPI.PRW") ) > 0 //fonte criado no release 12.1.14
					if len( getApoInfo("TAFA444.PRW") ) > 0 //fonte criado no release 12.1.16
						if len( getApoInfo("TAFA473.PRW") ) > 0 //fonte criado no release 12.1.17
							cRet := "Release 12.1.017" //Release 12.1.017
						else
							cRet := "Release 12.1.016" //Release 12.1.016
						endif
					else
						cRet := "Release 12.1.014" //Release 12.1.014
					endif
				else
					cRet := STR0042 //Release 12.1.007
				endif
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
	cRet	:= GetRpoRelease()
	// Na 11, verifica se existe um fonte que foi criado no release corrente 
	//lRet := Len(GetAPOInfo("TAFIntegraeSocial.PRW")) > 0
EndIf 

Return(cRet)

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
Local aDate         := {}                // Array que armazenara as datas
Local aTime         := {}                // Array que armazenara as horas  
Local nRet          := 3
Local cDataArq := ""				// Data do arquivo no ambiente (utilizada na validação)
Local cHoraArq := ""				// Hora do arquivo no ambiente (utilizada na validação)

GetFuncArray( "taflayout", , , , @aDate, @aTime )

If len(aDate) > 0
    cDataArq := cValToChar(aDate[1])
    cHoraArq := cValToChar(aTime[1])
    nRet := 0
EndIf

Return({nRet,cDataArq,cHoraArq})

//---------------------------------------------------------------------
/*/{Protheus.doc} VldAutoCon

Valida o layout.def

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return	.F. - Desatualizado
			.T. - Atualizado

/*/
//---------------------------------------------------------------------
Static Function VldAutoCon( nVerAtu )

Local nVerBase	as numeric
Local lRet			as logical

Default nVerAtu	:=	GetNewPar( "MV_VAUTCONT", 1000 ) //Parâmetro que indica qual a versão atual das autocontidas na base do cliente

nVerBase	:=	FTafVAutoC()
lRet		:=	( nVerAtu >= nVerBase )

Return( lRet )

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

// TAF com SGBD
If aDados[11]
	cTexto += "TAF com SGBD: " + STR0017 //"HABILITADO"
Else
	cTexto += "TAF com SGBD: " + STR0018 //"DESABILITADO"
EndIf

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
//If aDados[8]
cTexto += STR0022 + aDados[8] // "RPO: " ## "Release X"
//Else
//	cTexto += STR0022 + STR0006 // "RPO: " ## "DESATUALIZADO"
//EndIf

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
If aDados[12]
	cTexto += "ECF 2017: " + STR0005 // "ECF 2017: " ## "ATUALIZADO"
Else
	cTexto += "ECF 2017: " + STR0006 // "ECF 2017: " ## "DESATUALIZADO"
EndIf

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
			[11] - TAF no SGBD

/*/
//---------------------------------------------------------------------
Static Function ExecDiag()

Local aDiag	as array

aDiag	:=	{}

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

// 11 - Valida se o TAF está configurado para acessar o TOP
aAdd( aDiag, TAFDGTop() )

// 12 - Status ECF
aAdd(aDiag, VldDicECF())

// 13 - Web Service
aAdd(aDiag, VldWS())

Return( aDiag )

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFVldStart

Retorna status de atualização das autocontidas para todos os Grupos de Empresas.

@Return	Array
			[1] - Status por Grupo de Empresas
			[2] - Status Geral, se uma estiver incorreta, retorna .F.

@Author	Gustavo G. Rueda
@Since		12/08/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TAFVldAC()

Local nX	as numeric
Local aSM0	as array
Local aEmp	as array
Local lRet	as logical
Local lSXs	as logical

nX		:=	0
aSM0	:=	FWLoadSM0()
aEmp	:=	{}
lRet	:=	.T.
lSXs	:=	.F.

For nX := 1 to Len( aSM0 )
	lSXs := .F.

	If aSM0[nX,SM0_USEROK] .and. ( ValType( aSM0[nX,SM0_EMPOK] ) == "U" .or. aSM0[nX,SM0_EMPOK] )
		If aScan( aEmp, { |aX| aX[1] == aSM0[nX,SM0_GRPEMP] } ) == 0
			If aSM0[nX,SM0_GRPEMP] == cEmpAnt
				aAdd( aEmp, { aSM0[nX,SM0_GRPEMP], VldAutoCon() } )
				lSXs := .T.
			Else
				OpenSxs( ,,,, aSM0[nX,SM0_GRPEMP], "SX6TAF", "SX6",, .F.,, .T., .F. )
				If Select( "SX6TAF" ) > 0 .and. MsSeek( Space( Len( X6_FIL ) ) + "MV_VAUTCONT" )
					aAdd( aEmp, { aSM0[nX,SM0_GRPEMP], VldAutoCon( Val( X6_CONTEUDO ) ) } )
					SX6TAF->( DBCloseArea() )
					lSXs := .T.
				EndIf
			EndIf

			If lSXs .and. !aEmp[ Len( aEmp ), 2]
				lRet := .F.
			EndIf
		EndIf
	EndIf
Next nX

Return{ aEmp, lRet }

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFDGTop

Função que valida se o TAF está sendo executado em TOP ou não.

@Return	lRet	-	.T. para ambiente em TOP, .F. para não

@Author	Gustavo G. Rueda
@Since		12/08/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function TAFDGTop()

Local cDataBase	as	character
Local cIniFile	as	character
Local aItens1		as	array
Local lOK			as	logical

cDataBase	:=	""
cIniFile	:=	GetAdv97()
aItens1	:=	{}
lOk			:=	.F.

aAdd( aItens1, "MSSQL" )
aAdd( aItens1, "MSSQL7" )
aAdd( aItens1, "ORACLE" )
aAdd( aItens1, "DB2" )
aAdd( aItens1, "INFORMIX" )
aAdd( aItens1, "SYBASE" )
aAdd( aItens1, "POSTGRES" )
aAdd( aItens1, "MYSQL" )
aAdd( aItens1, "OPENEDGE" )

//+--------------------------------------------------------------------+
//|Busca as configurações de: Server, DataBase e Alias do TOP utilizado|
//|na Retaguarda. Considera tanto a chave prefixada com "TOP" como     |
//|também prefixada com "DB", pois ambos podem ser utilizados.         |
//+--------------------------------------------------------------------+
//1o. Busca na Seção [DBAccess]
cDataBase := GetPvProfString( "DBAccess", "DataBase", "ERROR", cIniFile )

//2o. Busca na Seção [TopConnect]
cDataBase := GetPvProfString( "TopConnect", "DataBase", cDataBase, cIniFile )

//3o. Busca na Seção do ENVIRONMENT considerando a chave prefixada com "DB"
cDataBase := GetSrvProfString( "DBDataBase", cDataBase )

//4o. Busca na Seção do ENVIRONMENT considerando a chave prefixada com "Top"
cDataBase := GetSrvProfString( "TopDataBase", cDataBase )

If aScan( aItens1, { |aX| aX == Upper(cDataBase) } ) > 0
	lOk := .T.
EndIf

Return( lOk )

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFVldStart

Função que publica da ExecDiag

@Return	Array	-	Resultado da função ExecDiag()
			[1]		-	Totvs Application Server
			[2]		-	Totvs DBAccess ( TopConnect )
			[3]		-	LIB
			[4]		-	Chave TopMemoMega no .INI
			[5]		-	Auto Recno
			[6]		-	CLOB
			[7]		-	Dicionário
			[8]		-	RPO
			[9]		-	Layout.def
			[10]	-	autocontidas.taf
			[11]	-	TAF no SGBD

@Author	Gustavo G. Rueda
@Since		12/08/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TAFVldStart()
Return( ExecDiag() )

//---------------------------------------------------------------------
/*/{Protheus.doc} VldDICECF

Valida o Dicionário para o ECF 2017

@Author	Ronaldo Tapia
@Since		06/07/2017
@Version	1.0
/*/
//---------------------------------------------------------------------
Function VldDICECF()

Local	lVldECF2017 := TAFAlsInDic("T67")//Validação para a garantia do pacote de 2017
Local	lRet		:=	.T.

If !lVldECF2017 .And. Len(GetAPOInfo("TAFA471.PRW")) == 0
	lRet :=	.F.
EndIf

Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} VldWS

Valida se o WebService foi criado

@Author	Fabio V Santana
@Since		12/07/2017
@Version	1.0
/*/
//---------------------------------------------------------------------
Function VldWS()

local	cString	as	char
local 	cPorta		as	char
local  cSocket   	as	char
local 	cURL		as	char
local 	cURI		as	char
local	cIniFile	as	char
local 	cIp			as	char

cString	:=	''
cPorta		:=	''
cSocket	:=	''
cURL 		:= ''
cURI 		:= ''
cIniFile	:=	getAdv97()
cIp			:=	getServerIP()

cSocket := getPvProfString( 'HTTPV11' , 'SOCKETS' , '' , cIniFile )

If !Empty(AllTrim(cSocket))
	cPorta :=	getPvProfString( cSocket , 'Port' , '' , cIniFile )
	cURI	:= 	getPvProfString( cSocket , 'URIs' , '' , cIniFile )
	
	If !Empty(AllTrim(cURI))	
		cURL	:= getPvProfString(cURI	, 'URL' , '', cIniFile )
	EndIf

	cString := 'http://' + cIp + ':' + cPorta + cURL
EndIf

Return cString