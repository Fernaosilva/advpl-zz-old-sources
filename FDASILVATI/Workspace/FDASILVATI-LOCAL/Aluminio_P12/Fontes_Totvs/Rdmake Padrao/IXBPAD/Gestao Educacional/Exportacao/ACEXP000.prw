#include "tbiconn.ch"
#Include "Protheus.ch"
#INCLUDE "apwizard.ch"
#Include "FILEIO.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณ			                                                              ณฑฑ
ฑฑณ Exportacao de dados do GE (Gestao Educacional) para o CLASSIS Net (RM)ณฑฑ
ฑฑณ			                                                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑณ			                                                              ณฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณ AcGEExport ณ Autor ณ Alberto Deviciente  ณ Data ณ 23/10/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณRotina de Exportacao de dados para arquivo TXT              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ AcGEExport()                                  			  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ 															  ณฑฑ
ฑฑณ          ณ 															  ณฑฑ
ฑฑณ          ณ 															  ณฑฑ
ฑฑณ          ณ        													  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function AcGEExport()
Local cMsg := ""  

cArqEmp := "SigaMAT.Emp"
__cInterNet := Nil

Private aArqUpd	 := {}
Private oMainWnd

Set Dele On

cMsg += "Este programa tem como objetivo exportar dados de tabelas do Gestใo Educacional "
cMsg += "para arquivo em formato TXT"+CHR(13)+CHR(10)
cMsg += "Esta rotina deve ser processada em modo exclusivo! "
cMsg += "Fa็a um backup dos dicionแrios e base de dados antes do processamento!" 

oMainWnd := MSDIALOG():Create()
oMainWnd:cName := "oMainWnd"
oMainWnd:cCaption := "Rotina de Exportacao de dados do Gestใo Educacional para arquivo TXT"
oMainWnd:nLeft := 0
oMainWnd:nTop := 0
oMainWnd:nWidth := 540
oMainWnd:nHeight := 250
oMainWnd:lShowHint := .F.
oMainWnd:lCentered := .T.
oMainWnd:bInit := {|| if( Aviso( "Aten็ใo", cMsg, {"Cancelar", "Prosseguir"}, 2 ) == 2 , (AcExp000(), oMainWnd:End()), ( MsgAlert( "Opera็ao cancelada!" ), oMainWnd:End() ) ) }


oMainWnd:Activate()
                                
                                
Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AcExp000 บAutor  ณ Alberto Deviciente บ Data ณ  23/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina principal de Exportacao de dados para TXT           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ Monta a tela de Wizard para selecionar quais dados serao   บฑฑ
ฑฑบ          ณ exportados.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/ 
Static Function AcExp000()
Local lOpen     	:= .F.//Retorna se conseguiu acesso exclusivo a base de dados    
Local nPos 			:= 0

Private lMSSQL	  	:= .F.
Private lOracle		:= .F.
Private aRecnoSM0 	:= {}
Private aEmps		:= {}
Private aEmpsFils	:= {}

If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	dbGotop()
	aAdd(aEmps, "-- Todas")
	While !Eof()
  		If Ascan(aRecnoSM0,{ |x| x[2] == SM0->M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			aAdd(aRecnoSM0,{Recno(),SM0->M0_CODIGO})
			aAdd(aEmps, SM0->M0_CODIGO+" - "+AllTrim(SM0->M0_NOME))
			aAdd(aEmpsFils,{SM0->M0_CODIGO})
			aAdd(aEmpsFils[len(aEmpsFils)],{{Recno(),SM0->M0_CODIGO,SM0->M0_CODFIL}})
		Else
			nPos := Ascan(aEmpsFils,{ |x| x[1] == SM0->M0_CODIGO })
			aAdd(aEmpsFils[nPos,2],{Recno(),SM0->M0_CODIGO,SM0->M0_CODFIL})
		EndIf
		dbSkip()
	EndDo			
	
	If lOpen
		SM0->(dbGoto(aRecnoSM0[1,1]))
//		SetTheme("Flat",.T.)
//		PtSetTheme("Flat")
		RpcSetType(2) 
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		lMsFinalAuto := .F.


		//Seta as variaveis para identificar o Banco de Dados Utilizado
		lMSSQL	:= "MSSQL"$Upper(TCGetDB())
		lOracle	:= "ORACLE"$Upper(TCGetDB())
		
		AcExpWiz()
		
	    RpcClearEnv()
	endif 
endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณMyOpenSM0Exณ Autor ณ Alberto Deviciente   ณ Data ณ23/10/08  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Efetua a abertura do SM0 exclusivo                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MyOpenSM0Ex() 

Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 To 20  
	dbUseArea( .T.,, "sigamat.emp", "SM0", .F., .F. ) 	
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("sigamat.ind") 
		Exit	
	EndIf
	//Sleep( 500 ) 
Next nLoop

If !lOpen
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
EndIf

Return(lOpen)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AcExpWiz บAutor  ณ Alberto Deviciente บ Data ณ  23/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta a Tela do Wizard                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/ 
Static Function AcExpWiz()
Local cTxtPnl := "O assistente irแ auxiliแ-lo no processo de exporta็ใo de arquivos .TXT"
Local oCmbEmp
Local oCmbTpCur
Local oDirArqv
Local oGrp1
Local oBtnSelDir

Private oWizard
Private cCmbEmp
Private cCmbTpCur
Private cDirArqv 	:= Space(500)
Private cDirAux 	:= "" 
Private cDirLog		:= ""
Private oListTabEx
Private aTabsExpo 	:= {}

Private nMeter3	 	:= 0
Private oReguaTot
Private oReguaProc
Private nReguaTot	 := 0
Private oSay1
Private oSay2
Private oMemo
Private oMMProcess
Private oMMProcTot
Private oNoMarked  	:= LoadBitmap( GetResources(),'LBNO')
Private oMarked	  	:= LoadBitmap( GetResources(),'LBOK')
Private oFont 		:= TFont():New( "Arial Black"/*<cName>*/, /*<nWidth>*/, -10/*<nHeight>*/, /*<.from.>*/, .F./*[<.bold.>]*/, /*<nEscapement>*/, , /*<nWeight>*/, /*[<.italic.>]*/, /*[<.underline.>]*/,,,,,, /*[<oDevice>]*/ )
Private oFont1 		:= TFont():New( "Tahoma"/*<cName>*/, /*<nWidth>*/, -10/*<nHeight>*/, /*<.from.>*/, .T./*[<.bold.>]*/, /*<nEscapement>*/, , /*<nWeight>*/, /*[<.italic.>]*/, /*[<.underline.>]*/,,,,,, /*[<oDevice>]*/ )
Private cCxText 	:= ""
Private cMMProcess 	:= ""
Private cMMProcTot 	:= ""

//Adiciona no array, as tabelas que podem ser selecionadas para geracao do TXT
//::Rotinas da Karen
aAdd(aTabsExpo, {.F., "SCURSO"				, "U_AcExp001(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SCURSO.TXT', cDirLog+'SCURSO_LOG.LOG')"								, cDirAux+"SCURSO.TXT"				, cDirLog+"SCURSO_LOG.LOG"				} )
aAdd(aTabsExpo, {.F., "SHABILITACAO"		, "U_AcExp002(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SHABILITACAO.TXT', cDirLog+'SHABILITACAO_LOG.LOG')"					, cDirAux+"SHABILITACAO.TXT"		, cDirLog+"SHABILITACAO_LOG.LOG"		} )
aAdd(aTabsExpo, {.F., "SDISCIPLINA"			, "U_AcExp003(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SDISCIPLINA.TXT', cDirLog+'SDISCIPLINA_LOG.LOG')"						, cDirAux+"SDISCIPLINA.TXT"			, cDirLog+"SDISCIPLINA_LOG.LOG"			} )
aAdd(aTabsExpo, {.F., "SDISCIPLINAHIST"		, "U_AcExp004(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SDISCIPLINAHIST.TXT', cDirLog+'SDISCPLINAHIST_LOG.LOG')"				, cDirAux+"SDISCIPLINAHIST.TXT"		, cDirLog+"SDISCIPLINAHIST_LOG.LOG"		} )
aAdd(aTabsExpo, {.F., "SPLETIVO"			, "U_AcExp005(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SPLETIVO.TXT', cDirLog+'SPLETIVO_LOG.LOG')"							, cDirAux+"SPLETIVO.TXT"			, cDirLog+"SPLETIVO_LOG.LOG"			} )
aAdd(aTabsExpo, {.F., "STURMADISC"			, "U_AcExp017(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'STURMADISC.TXT', cDirLog+'STURMADISC_LOG.LOG')"						, cDirAux+"STURMADISC.TXT"			, cDirLog+"STURMADISC_LOG.LOG"			} )
aAdd(aTabsExpo, {.F., "SPROFESSORTURMA"		, "U_AcExp018(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SPROFESSORTURMA.TXT', cDirLog+'SPROFESSORTURMA_LOG.LOG')"				, cDirAux+"SPROFESSORTURMA.TXT"		, cDirLog+"SPROFESSORTURMA_LOG.LOG"		} )
aAdd(aTabsExpo, {.F., "SHORARIOTURMA"		, "U_AcExp019(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SHORARIOTURMA.TXT', cDirLog+'SHORARIOTURMA_LOG.LOG')"					, cDirAux+"SHORARIOTURMA.TXT"		, cDirLog+"SHORARIOTURMA_LOG.LOG"		} )
aAdd(aTabsExpo, {.F., "SHORARIOPROFESSOR"	, "U_AcExp020(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SHORARIOPROFESSOR.TXT', cDirLog+'SHORARIOPROFESSOR_LOG.LOG')"			, cDirAux+"SHORARIOPROFESSOR.TXT"	, cDirLog+"SHORARIOPROFESSOR_LOG.LOG"	} )
aAdd(aTabsExpo, {.F., "SETAPAS"				, "U_AcExp021(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SETAPAS.TXT', cDirLog+'SETAPAS_LOG.LOG')"								, cDirAux+"SETAPAS.TXT"				, cDirLog+"SETAPAS_LOG.LOG"				} )
aAdd(aTabsExpo, {.F., "SPROVAS"				, "U_AcExp022(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SPROVAS.TXT', cDirLog+'SPROVAS_LOG.LOG')"								, cDirAux+"SPROVAS.TXT"				, cDirLog+"SPROVAS_LOG.LOG"				} )
aAdd(aTabsExpo, {.F., "SHORARIO"			, "U_AcExp023(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SHORARIO.TXT', cDirLog+'SHORARIO_LOG.LOG')"							, cDirAux+"SHORARIO.TXT"			, cDirLog+"SHORARIO_LOG.LOG"			} )
aAdd(aTabsExpo, {.F., "SNOTAETAPA"         , "U_AcExp024(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SNOTAETAPA.TXT', cDirLog+'SNOTAETAPA_LOG.LOG')"                       , cDirAux+"SNOTAETAPA.TXT"          , cDirLog+"SNOTAETAPA_LOG.LOG"         	} )
aAdd(aTabsExpo, {.F., "SNOTAS"             , "U_AcExp026(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SNOTAS.TXT', cDirLog+'SNOTAS_LOG.LOG')"                               , cDirAux+"SNOTAS.TXT"              , cDirLog+"SNOTAS_LOG.LOG"             	} )
//::Rotinas do Analistinha
aAdd(aTabsExpo, {.F., "SMODETAPAPLETIVO"   , "U_AcExp015(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SMODETAPAPLETIVO.TXT', cDirLog+'SMODETAPAPLETIVO_LOG.LOG')"	 		, cDirAux+"SMODETAPAPLETIVO.TXT"	, cDirLog+"SMODETAPAPLETIVO_LOG.LOG"	} )
aAdd(aTabsExpo, {.F., "SPROFESSOR"			, "U_AcExp006(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SPROFESSOR.TXT', cDirLog+'SPROFESSOR_LOG.LOG')"						, cDirAux+"SPROFESSOR.TXT"			, cDirLog+"SPROFESSOR_LOG.LOG"			} )
aAdd(aTabsExpo, {.F., "PPESSOA"   			, "U_AcExp007(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'PPESSOA.TXT', cDirLog+'PPESSOA_LOG.LOG')"								, cDirAux+"PPESSOA.TXT"				, cDirLog+"PPESSOA_LOG.LOG"				} )
aAdd(aTabsExpo, {.F., "SPESSOA"         	, "U_AcExp008(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SPESSOA.TXT', cDirLog+'SPESSOA_LOG.LOG')"								, cDirAux+"SPESSOA.TXT"				, cDirLog+"SPESSOA_LOG.LOG"				} )
aAdd(aTabsExpo, {.F., "SALUNO"       		, "U_AcExp025(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SALUNO.TXT', cDirLog+'SALUNO_LOG.LOG')"								, cDirAux+"SALUNO.TXT"				, cDirLog+"SALUNO_LOG.LOG"				} )
aAdd(aTabsExpo, {.F., "STURNO"           	, "U_AcExp009(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'STURNO.TXT', cDirLog+'STURNO_LOG.LOG')"								, cDirAux+"STURNO.TXT"				, cDirLog+"STURNO_LOG.LOG"				} )
aAdd(aTabsExpo, {.F., "STURMA"             , "U_AcExp016(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'STURMA.TXT', cDirLog+'STURMA_LOG.LOG')"								, cDirAux+"STURMA.TXT"				, cDirLog+"STURMA_LOG.LOG"				} )
aAdd(aTabsExpo, {.F., "SPARCPLANO"         , "U_AcExp033(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SPARCPLANO.TXT', cDirLog+'SPARCPLANO_LOG.LOG')"						, cDirAux+"SPARCPLANO.TXT"			, cDirLog+"SPARCPLANO_LOG.LOG"			} )
aAdd(aTabsExpo, {.F., "SHABMODELOPGTO"     , "U_AcExp034(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SHABMODELOPGTO.TXT', cDirLog+'SHABMODELOPGTO_LOG.LOG')"				, cDirAux+"SHABMODELOPGTO.TXT"		, cDirLog+"SHABMODELOPGTO_LOG.LOG"		} )
aAdd(aTabsExpo, {.F., "SCONTRATO"          , "U_AcExp035(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SCONTRATO.TXT', cDirLog+'SCONTRATO_LOG.LOG')"							, cDirAux+"SCONTRATO.TXT"			, cDirLog+"SCONTRATO_LOG.LOG"			} )
aAdd(aTabsExpo, {.F., "SPARCELA"           , "U_AcExp036(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SPARCELA.TXT', cDirLog+'SPARCELA_LOG.LOG')"							, cDirAux+"SPARCELA.TXT"			, cDirLog+"SPARCELA_LOG.LOG"			} )
aAdd(aTabsExpo, {.F., "SBOLSAALUNO"        , "U_AcExp037(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SBOLSAALUNO.TXT', cDirLog+'SBOLSAALUNO_LOG.LOG')"						, cDirAux+"SBOLSAALUNO.TXT"			, cDirLog+"SBOLSAALUNO_LOG.LOG"			} )
//aAdd(aTabsExpo, {.F., "SBOLSALAN"          , "U_AcExp038(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SBOLSALAN.TXT', cDirLog+'SBOLSALAN_LOG.LOG')"							, cDirAux+"SBOLSALAN.TXT"			, cDirLog+"SBOLSALAN_LOG.LOG"			} )
//aAdd(aTabsExpo, {.F., "SLAN"        	    , "U_AcExp039(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SLAN.TXT', cDirLog+'SLAN_LOG.LOG')"							  		, cDirAux+"SLAN.TXT"				, cDirLog+"SLAN_LOG.LOG"				} )
//::Rotinas do dabas
aAdd(aTabsExpo, {.F., "SPLETIVO"		   	, "U_AcExp005(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SPLETIVO.TXT', cDirLog+'SPLETIVO_LOG.LOG')"							, cDirAux+"SPLETIVO.TXT"			, cDirLog+"SPLETIVO_LOG.LOG"			} )
aAdd(aTabsExpo, {.F., "SHABILITACAOFILIAL"	, "U_AcExp010(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SHABILITACAOFILIAL.TXT', cDirLog+'SHABILITACAOFILIAL_LOG.LOG')"		, cDirAux+"SHABILITACAOFILIAL.TXT"	, cDirLog+"SHABILITACAOFILIAL_LOG.LOG"	} )
aAdd(aTabsExpo, {.F., "SGRADE"			  	, "U_AcExp011(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SGRADE.TXT', cDirLog+'SGRADE_LOG.LOG')"								, cDirAux+"SGRADE.TXT"				, cDirLog+"SGRADE_LOG.LOG"				} )
aAdd(aTabsExpo, {.F., "SPERIODO"  			, "U_AcExp012(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SPERIODO.TXT', cDirLog+'SPERIODO_LOG.LOG')"							, cDirAux+"SPERIODO.TXT"			, cDirLog+"SPERIODO_LOG.LOG"			} )
aAdd(aTabsExpo, {.F., "SDISCGRADE"			, "U_AcExp013(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SDISCGRADE.TXT', cDirLog+'SDISCGRADE_LOG.LOG')"						, cDirAux+"SDISCGRADE.TXT"			, cDirLog+"SDISCGRADE_LOG.LOG"			} )
aAdd(aTabsExpo, {.F., "SOPTATIVAS"			, "U_AcExp014(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SOPTATIVAS.TXT', cDirLog+'SOPTATIVAS_LOG.LOG')"						, cDirAux+"SOPTATIVAS.TXT"			, cDirLog+"SOPTATIVAS_LOG.LOG"			} )
aAdd(aTabsExpo, {.F., "SHABILITACAOALUNO"	, "U_AcExp027(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SHABILITACAOALUNO.TXT', cDirLog+'SHABILITACAOALUNO_LOG.LOG')"			, cDirAux+"SHABILITACAOALUNO.TXT"	, cDirLog+"SHABILITACAOALUNO_LOG.LOG"	} )
aAdd(aTabsExpo, {.F., "SMATRICULA"			, "U_AcExp028(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SMATRICULA.TXT', cDirLog+'SMATRICULA_LOG.LOG')"						, cDirAux+"SMATRICULA.TXT"			, cDirLog+"SMATRICULA_LOG.LOG"			} )
aAdd(aTabsExpo, {.F., "SMATRICPL"			, "U_AcExp029(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SMATRICPL.TXT', cDirLog+'SMATRICPL_LOG.LOG')"							, cDirAux+"SMATRICPL.TXT"			, cDirLog+"SMATRICPL_LOG.LOG"			} )
aAdd(aTabsExpo, {.F., "SHISTDISCFACEXT"		, "U_AcExp030(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SHISTDISCFACEXT.TXT', cDirLog+'SHISTDISCFACEXT_LOG.LOG')"				, cDirAux+"SHISTDISCFACEXT.TXT"		, cDirLog+"SHISTDISCFACEXT_LOG.LOG"		} )
aAdd(aTabsExpo, {.F., "SSERVICO"			, "U_AcExp031(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SSERVICO.TXT', cDirLog+'SSERVICO_LOG.LOG')"							, cDirAux+"SSERVICO.TXT"			, cDirLog+"SSERVICO_LOG.LOG"			} )
aAdd(aTabsExpo, {.F., "SBOLSA"				, "U_AcExp032(SM0->M0_CODIGO, SM0->M0_CODFIL, cCmbTpCur, cDirAux+'SBOLSA.TXT', cDirLog+'SBOLSA_LOG.LOG')"								, cDirAux+"SBOLSA.TXT"				, cDirLog+"SBOLSA_LOG.LOG"				} )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPrimeiro painelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard := APWizard():New( "Rotina de Exporta็ใo de Dados"/*<chTitle>*/, ""/*<chMsg>*/, "Exporta็ใo de Arquivos TXT"/*<cTitle>*/, cTxtPnl/*<cText>*/, {||  .T.}/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/,,,/*<.lNoFirst.>*/ )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSegundo painel ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard:NewPanel( "Parโmetros iniciais"/*<chTitle>*/, "Passo 01 - Informe os parโmetros iniciais, e clique em <Avan็ar>"/*<chMsg>*/,{ ||.T.}/*<bBack>*/, {|| AExpVlPn1()}/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ )
	
	//"Empresa/Coligada:"
	TSay():New( 07/*<nRow>*/, 007/*<nCol>*/, {|| "Empresa/Coligada:" }/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 60/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	
	//Combo - "Empresa/Coligada"
	oCmbEmp:= TCOMBOBOX():Create(oWizard:oMPanel[2])
	oCmbEmp:cName := "oCmbEmp"
	oCmbEmp:nLeft := 14
	oCmbEmp:nTop := 29
	oCmbEmp:nWidth := 250
	oCmbEmp:nHeight := 21
	oCmbEmp:lShowHint := .F.
	oCmbEmp:lReadOnly := .F.
	oCmbEmp:Align := 0
	oCmbEmp:cVariable := "cCmbEmp"
	oCmbEmp:bSetGet := {|u| If(PCount()>0,cCmbEmp:=u,cCmbEmp) }
	oCmbEmp:lVisibleControl := .T.
	oCmbEmp:aItems := aEmps
	
	
	//"Tipo de Curso:"
	TSay():New( 40/*<nRow>*/, 007/*<nCol>*/, {|| "Tipo de Curso:" }/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 40/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	
	//Combo - "Tipo de Curso"
	oCmbTpCur:= TCOMBOBOX():Create(oWizard:oMPanel[2])
	oCmbTpCur:cName := "oCmbTpCur"
	oCmbTpCur:nLeft := 14
	oCmbTpCur:nTop := 95
	oCmbTpCur:nWidth := 100
	oCmbTpCur:nHeight := 21
	oCmbTpCur:lShowHint := .F.
	oCmbTpCur:lReadOnly := .F.
	oCmbTpCur:Align := 0
	oCmbTpCur:cVariable := "cCmbTpCur"
	oCmbTpCur:bSetGet := {|u| If(PCount()>0,cCmbTpCur:=u,cCmbTpCur) }
	oCmbTpCur:lVisibleControl := .T.
	oCmbTpCur:aItems := {"1=Superior", "2=Nํvel Bแsico"}

	//"Informe o diret๓rio onde os arquivos serใo gerados"
	TSay():New( 78/*<nRow>*/, 007/*<nCol>*/, {|| "Informe o diret๓rio onde os arquivos serใo gerados:" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 150/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

	//Campo - "Informe o diret๓rio onde os arquivos serใo gerados"
	oDirArqv := TGET():Create(oWizard:oMPanel[2])
	oDirArqv:cName := "oDirArqv"
	oDirArqv:nLeft := 14
	oDirArqv:nTop :=170
	oDirArqv:nWidth := 400
	oDirArqv:nHeight := 21
	oDirArqv:lShowHint := .F.
	oDirArqv:lReadOnly := .F.
	oDirArqv:Align := 0
	oDirArqv:cVariable := "cDirArqv"
	oDirArqv:bSetGet := {|u| If(PCount()>0,cDirArqv:=u,cDirArqv) }
	oDirArqv:lVisibleControl := .T.
	oDirArqv:lPassword := .F.
	oDirArqv:lHasButton := .F.
	oDirArqv:PICTURE := "@!"
	oDirArqv:bWhen := {|| .F.}
	
	//Botao - Legenda
	oBtnSelDir := TButton():Create(oWizard:oMPanel[2])
	oBtnSelDir:cName := "oBtnSelDir"
	oBtnSelDir:cCaption := "Selecionar..."
	oBtnSelDir:nLeft := 450
	oBtnSelDir:nTop  := 170
	oBtnSelDir:nHeight := 22
	oBtnSelDir:nWidth := 70
	oBtnSelDir:lShowHint := .F.
	oBtnSelDir:lReadOnly := .F.
	oBtnSelDir:Align := 0
	oBtnSelDir:bAction := {|| AExpSelDir() } 

    
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTerceiro painelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard:NewPanel( "Sele็ใo das tabelas"/*<chTitle>*/, "Passo 02 - Selecione as tabelas a serem consideradas, e clique em <Avan็ar> para iniciar o processamento"/*<chMsg>*/, { || .T.}/*<bBack>*/, {|| AExpVlPn2()}/*<bNext>*/, {|| .F.}/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ )

    //------- Tabelas -------------------------------------
	oGrp1 := TGROUP():Create(oWizard:oMPanel[3])
	oGrp1:cName := "oGrp1"
	oGrp1:cCaption := " Tabelas "
	oGrp1:nLeft := 0
	oGrp1:nTop := 0
	oGrp1:nWidth := oWizard:oMPanel[3]:nClientWidth - 4
	oGrp1:nHeight := 275
	oGrp1:lShowHint := .F.
	oGrp1:lReadOnly := .F.
	oGrp1:Align := 0
	oGrp1:lVisibleControl := .T.


	//"Selecione as tabelas a serem consideradas:"
	TSay():New( 08/*<nRow>*/, 007/*<nCol>*/, {||  "Selecione as tabelas a serem consideradas:" }	/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 200/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
    
    //ListBox - Tabelas
    oListTabEx := TWBrowse():New( 15, 7, oWizard:oMPanel[3]:nClientHeight-3, oWizard:oMPanel[3]:nClientWidth-460, {|| }, {"", "Tabela"}, {}, oWizard:oMPanel[3],,,,,,,,,,,,,,.T.,,,,,)
    oListTabEx:bHeaderClick := {|x,y| if(y==1, AcExpMkAll(),nil) }
    
	oListTabEx:SetArray( aTabsExpo )
	oListTabEx:bLine := {||	{ if(aTabsExpo[oListTabEx:nAt,1], oMarked, oNoMarked),;		//Flag de marcacao
								aTabsExpo[oListTabEx:nAt,2]} }							//Tabela

    oListTabEx:blDblClick := { || AcExpMark() }


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuarto painel  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard:NewPanel( "Processamento"/*<chTitle>*/, "Passo 03 - Execu็ใo do Processamento."/*<chMsg>*/, { || .F.}/*<bBack>*/, /*<bNext>*/, /*<bFinish>*/, /*<.lPanel.>*/, {|| AcExpProc(), AcExpCtrl()}/*<bExecute>*/ )
				
				@ 00,02 GET oMemo  VAR cCxText MEMO SIZE 283,80 OF oWizard:oMPanel[4] PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:LREADONLY := .T.
//				oMemo:oFont:=oFont

				@ 89,65 GET oMMProcess  VAR cMMProcess MEMO SIZE 220,10 OF oWizard:oMPanel[4] PIXEL
				oMMProcess:LREADONLY := .T.
				
				@ 116,65 GET oMMProcTot  VAR cMMProcTot MEMO SIZE 220,10 OF oWizard:oMPanel[4] PIXEL
				oMMProcess:LREADONLY := .T.

oWizard:Activate( .T./*<.lCenter.>*/,/*<bValid>*/, /*<bInit>*/, /*<bWhen>*/ )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcExpProc บAutor  ณ Alberto Deviciente บ Data ณ 27/Out/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta o processamento de geracao de arquivos TXT.         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AcExpProc()
Local nQtdEmp 	:= 0
Local nQtdProc 	:= 0
Local nCurrTot
Local nPos 		:= 0
Local nX		:= 0
Local nY		:= 0
Local nFil 		:= 0
Local cCxTextAnt:= ""
Local cSucess  	:= ""
Local aSucess 	:= {}
Local nProcess  := 0
Local lProsseg  := .T.
Local cArqAux   := ""
Local cEmpresa 	:= ""
Local nQtdFil 	:= 0

nQtdEmp := if(SubStr(cCmbEmp,1,2)=="--",(len(aEmps)-1),1)
if SubStr(cCmbEmp,1,2) == "--" //Se foi selecionado todas as empresas
	aEval( aEmpsFils, { |x| nQtdFil += len(x[2]) } )
else
	nPos := Ascan(aEmpsFils,{ |x| x[1] == SubStr(cCmbEmp,1,2)})
	nQtdFil := len(aEmpsFils[nPos,2])
endif
aEval( aTabsExpo, { |x| nQtdProc += iif( x[1] , 1, 0 ) } )

//Cria as r้guas de processamento
//Regua do Processamento Total
oReguaTot:= tMeter():New(127,001,{|u|if(Pcount()>0,nReguaTot:=u,nReguaTot)},(nQtdProc*nQtdFil),oWizard:oMPanel[4],285,10,   ,.T.)
oReguaProc:= tMeter():New(100,001,{|u|if(Pcount()>0,nMeter3:=u,nMeter3)},1,oWizard:oMPanel[4],285,10,   ,.T.)

//Inicia a r้gua Total
oReguaTot:Set(0)

oSay1:= TSay():New( 92/*<nRow>*/, 002/*<nCol>*/, {|| "Exportando Tabela:" } /*<{cText}>*/, oWizard:oMPanel[4]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, ((oWizard:ODLG:NCLIENTWIDTH/2)-30)/*<nWidth>*/, 8/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
oSay2:= TSay():New( 120/*<nRow>*/, 002/*<nCol>*/, {|| "Processamento Total:" } /*<{cText}>*/, oWizard:oMPanel[4]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, ((oWizard:ODLG:NCLIENTWIDTH/2)-30)/*<nWidth>*/, 8/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

// pega valor corrente da r้gua
//nCurrTot:= Eval(oReguaTot:bSetGet)

cCxText := ""
oMemo:Refresh()

nCurrTot := 0

for nX:=1 to nQtdEmp //Laco de execucao por empresa
	
	if SubStr(cCmbEmp,1,2) <> "--" //Apenas uma empresa foi selecionada
		cEmpresa := SubStr(cCmbEmp,1,2)
	else
		cEmpresa := SubStr(aEmps[nX+1],1,2)
	endif
	
	nPos := Ascan(aEmpsFils,{ |x| x[1] == cEmpresa})
	
	lProsseg := .T.
	
	//Compoe o nome do diretorio da empresa em questao
	cDirAux := alltrim(cDirArqv)
	cDirAux := cDirAux+"coligada_"+alltrim(str(val(cEmpresa)))+"\"
	cDirLog := cDirAux+"LOGS\"
	
	//Cria o diretorio para a empresa em questao caso ainda nao exista
	if !lIsDir( alltrim(cDirAux) )
		if MakeDir( alltrim(cDirAux) ) <> 0 //Se ocorreu erro ao tentar criar o diretorio
			MsgStop("Ocorreu erro ao tentar criar o diret๓rio: "+alltrim(cDirAux))
			lProsseg := .F.
		endif
	endif
	
	//Cria o diretorio de LOGS para a empresa em questao caso ainda nao exista
	if lProsseg .and. !lIsDir( alltrim(cDirLog) )
		if MakeDir( alltrim(cDirLog) ) <> 0 //Se ocorreu erro ao tentar criar o diretorio
			MsgStop("Ocorreu erro ao tentar criar o diret๓rio: "+alltrim(cDirLog))
			lProsseg := .F.
		endif
	endif
	
	if lProsseg
	
		for nFil:=1 to len(aEmpsFils[nPos,2]) //Laco por Filial
			SM0->(dbGoto(aEmpsFils[nPos,2,nFil,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			lMsFinalAuto := .F.
	
			cCxText += "Inํcio - Processamento Empresa: "+SM0->M0_CODIGO+" / Filial: "+SM0->M0_CODFIL+" - "+DToC(Date())+" - "+Time() +CHR(13)+CHR(10)
			oMemo:Refresh()
		
			cMMProcTot := "Processando empresa: "+SM0->M0_CODIGO+" / Filial: "+SM0->M0_CODFIL
			oMMProcTot:Refresh()
			
			nProcess := 0
			
			//Laco para execucao das tabelas selecionadas
			for nY:=1 to nQtdProc
				nProcess++
				while nProcess <= len(aTabsExpo) .and. !aTabsExpo[nProcess][1]
					nProcess++
				end
				
				//Na execucao da primeira filial da empresa em questao, exclui o arquivo TXT e o arquivo de LOG da Tabela em questao caso ja exista
				if nFil == 1
					//Exclui o arquivo TXT da Tabela em questao
					cArqAux := cDirAux+aTabsExpo[nProcess][4]
					if File(cArqAux)
						if FERASE(cArqAux) == -1
							MsgStop("Ocorreu uma Falha ao tentar excluir o arquivo ("+cArqAux+"). Error:"+str(ferror(),4))
							lProsseg := .F.
						endif
					endif
					
					//Exclui o arquivo de LOG da Tabela em questao
					cArqAux := cDirLog+aTabsExpo[nProcess][5]
					if File(cArqAux)
						if FERASE(cArqAux) == -1
							MsgStop("Ocorreu uma Falha ao tentar excluir o arquivo ("+cArqAux+"). Error:"+str(ferror(),4))
							lProsseg := .F.
						endif
					endif
				endif		


				cCxTextAnt := cCxText
				
				if lProsseg
					cCxText += " >> Exporta็ใo da Tabela ["+Alltrim(aTabsExpo[nProcess][2])+"] - "+DToC(Date())+" - "+Time()+" - Em execu็ใo..."
					oMemo:Refresh()
					
					aSucess := {}
					//Executa a funcao da Tabela selecionada para a filial e empresa em questao
					aSucess := {&(aTabsExpo[nProcess][3])}
					
					if ValType(aSucess[1]) == "L"
						cSucess := if(aSucess[1], "0", "-1") //"0"=Executado com Sucesso; "-1"=Ocorreu alguma nao conformidade
					else
						cSucess := aSucess[1]
					endif
				endif
				
				cCxText := cCxTextAnt
				
				if !lProsseg
					cCxText += " >> Exporta็ใo da Tabela ["+Alltrim(aTabsExpo[nProcess][2])+"] - [* Interrompido *] - "+DToC(Date())+" - "+Time() +CHR(13)+CHR(10)
				elseif cSucess == "-1" //Ocorreu alguma nao conformidade, verificar arquivo de LOG
					cCxText += " >> Exporta็ใo da Tabela ["+Alltrim(aTabsExpo[nProcess][2])+"] - [* Nใo conformidade encontrada *] - "+DToC(Date())+" - "+Time() +CHR(13)+CHR(10)
				elseif cSucess == "1" //Neste caso o arquivo TXT ja foi gerado para alguma filial anterior da empresa em questao
					cCxText += " >> Exporta็ใo da Tabela ["+Alltrim(aTabsExpo[nProcess][2])+"] - [* Jแ processado na primeira filial desta empresa *] - "+DToC(Date())+" - "+Time() +CHR(13)+CHR(10)
				else
					cCxText += " >> Exporta็ใo da Tabela ["+Alltrim(aTabsExpo[nProcess][2])+"] - [Executado com sucesso] - "+DToC(Date())+" - "+Time() +CHR(13)+CHR(10)
				endif
				
				oMemo:Refresh()
				
				nCurrTot+=1
				oReguaTot:Set(nCurrTot)
							
			next nY
			
			cCxText += "Fim - Processamento Empresa: "+cEmpresa+" / Filial: "+SM0->M0_CODFIL+" - "+DToC(Date())+" - "+Time() + CHR(13)+CHR(10)+CHR(13)+CHR(10)
			oMemo:Refresh()
			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf
		next nFil
		
	endif
	
next nX

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAExpVlPn1 บAutor  ณ Alberto Deviciente บ Data ณ 28/Out/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida se o diretorio foi informado pelo usuario.          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AExpVlPn1()
Local lRet := .T.

if empty(cDirArqv)
	MsgStop("O diret๓rio onde os arquivos serใo gerados deve ser informado.")
	lRet := .F.
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAExpVlPn2 บAutor  ณ Alberto Deviciente บ Data ณ 28/Out/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida informacao do painel 2 antes de proseguir.          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AExpVlPn2()
Local lRet		:= .T.
Local nCount 	:= 0

aEval( aTabsExpo, { |x| nCount += iif( x[1] , 1, 0 ) } )

if nCount == 0 
	lRet := .F.
	MsgStop("Pelo menos uma tabela deve ser selecionada.")
endif

//Verifica se o diretorio ja existe
if lRet
	if lIsDir( alltrim(cDirArqv) )
		if !MsgYesNo("Ao reprocessar, os arquivos jแ existentes das tabelas selecionadas serใo apagados e regerados. Deseja continuar?")
			lRet := .F.
		endif
	else
		//Cria diretorio
		if MakeDir( alltrim(cDirArqv) ) <> 0 //Se ocorreu erro ao tentar criar o diretorio
			MsgStop("Ocorreu erro ao tentar criar o diret๓rio: "+alltrim(cDirArqv))
			lRet := .F.
		endif
	endif
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcExpCtrl บAutor  ณ Alberto Deviciente บ Data ณ 28/Out/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtiva ou desativa objetos na tela.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AcExpCtrl()
oSay1:LVISIBLECONTROL := .F.
oSay2:LVISIBLECONTROL := .F.
oReguaTot:LVISIBLECONTROL:=.F.
oReguaProc:LVISIBLECONTROL:=.F.
oMMProcess:LVISIBLECONTROL := .F.
oMMProcTot:LVISIBLECONTROL := .F.
oWizard:OBACK:LVISIBLE:=.F.
oWizard:OCANCEL:LVISIBLECONTROL:=.F.

TSay():New( 085/*<nRow>*/, 007/*<nCol>*/, {|| "Processamento finalizado." }	/*<{cText}>*/, oWizard:oMPanel[4]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, 200/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
TSay():New( 115/*<nRow>*/, 007/*<nCol>*/, {|| "Os arquivos TXT e/ou arquivos de LOG foram gerados no diret๓rio: " }	/*<{cText}>*/, oWizard:oMPanel[4]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED/*<nClrText>*/, /*<nClrBack>*/, 300/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
TSay():New( 123/*<nRow>*/, 007/*<nCol>*/, {|| alltrim(cDirArqv) }	/*<{cText}>*/, oWizard:oMPanel[4]/*[<oWnd>]*/, /*[<cPict>]*/, oFont1/*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 300/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcExpMark บAutor  ณ Alberto Deviciente บ Data ณ 28/Out/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a marcacao da Tabela selecionada.                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AcExpMark()

if !empty(aTabsExpo[oListTabEx:nAt,2])
	aTabsExpo[oListTabEx:nAt,1] := !aTabsExpo[oListTabEx:nAt,1]
	oListTabEx:Refresh()
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcExpMkAllบAutor  ณ Alberto Deviciente บ Data ณ 28/Out/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a marcacao de todos os processsos.                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AcExpMkAll()
Local nCont := 0

aEval( aTabsExpo, { |x| nCont += iif( x[1] , 1, 0 ) } )

if nCont == len(aTabsExpo)
	aEval( aTabsExpo, {|x| x[1] := .F.} )
else
	aEval( aTabsExpo, {|x| x[1] := .T.} )
endif

oListTabEx:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAExpGrArq บAutor  ณAlberto Deviciente  บ Data ณ 07/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera arquivo de Log para informar se alguma coisa nao       บฑฑ
ฑฑบ          ณfuncionou corretamente no processamento.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ AExpGrArq ( ExpC1, ExpC2 )                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Path e nome do arquivo para gerar o log             บฑฑ
ฑฑบ          ณExpC2 - Texto a ser gravado no arquivo de log.              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function AExpGrArq(cArquivo, cTexto)
Local nHdl 		:= 0

If !File(cArquivo)
	//Se nao encontrou o arquivo, cria
	nHdl := FCreate(cArquivo)
Else
	//Encontrou o arquivo
	nHdl := FOpen(cArquivo, FO_READWRITE)
Endif
FSeek(nHdl,0,FS_END)
cTexto += Chr(13)+Chr(10)
FWrite(nHdl, cTexto, Len(cTexto))
FClose(nHdl)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAExpSelDirบAutor  ณ Alberto Deviciente บ Data ณ 11/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Abre tela para selecionar o diretorio onde os arquivos     บฑฑ
ฑฑบ          ณserao gerados.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AExpSelDir()
Local lRet := .T.
Local cDiretorio := ""

cDiretorio := cGetFile(,,,,.F.,GETF_LOCALHARD+128)
cDirArqv := alltrim(cDiretorio)
if !empty(cDirArqv)
	cDirArqv := alltrim(cDirArqv)+"_migracao_\"
endif

Return lRet
