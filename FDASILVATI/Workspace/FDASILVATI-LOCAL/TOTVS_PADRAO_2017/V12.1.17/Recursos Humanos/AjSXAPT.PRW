#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma    ³AjSXAPT    ºAutor    ³Inovação - RH       º Data ³  29/06/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.       ³ Fonte responsávels pelos ajustas na versão p12.               º±±
±±º            ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³ DATA      ³ Chamado     ³  MOTIVO DA ALTERACAO                ³±±
±±ºGabriel A.  ³11/07/2016 ³TVKL10       ³Ajuste no valid do campo REP_CC.     ³±±
±±³            ³           ³             ³                                     ³±±
±±³            ³           ³             ³                                     ³±±
±±³Oswaldo L   ³27-04-17   ³DRHPONTP300  ³Entre os dias 24-04-17 e 26-04-17    ³±±
±±³            ³           ³             ³baixamos os fontes do TFS das pastas ³±±
±±³            ³           ³             ³MAIN, 12.1.14 e 12.1.16. Conforme    ³±±
±±³            ³           ³             ³solicitado fizemos merge delas,depois³±±
±±³            ³           ³             ³removemos alteracoes em SX           ³±±
±±ºIsabel N.   ³ 25/07/2017³DRHPONTP-360 ³Ajuste/Limpeza do fonte para 12.1.17.³±±
±±³Willian U.  ³31/07/2017 ³DRHPONTP-1111³Ajustes dos inicializadores padrões  ³±±
±±³            ³           ³             ³do browse das tabelas RE0, REA e RES ³±±
±±³            ³           ³             ³para não gerar erro na tela de       ³±±
±±³            ³           ³             ³consulta genérica.                   ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍ±±ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Main function APTLoad()

	Local lRet      := .T.
	Local aSX3Dados := {}

	lRet := fChkConv12()
	If !lRet
		Return
	Endif
	
	dbSelectArea("SX3")
	SX3->( dbSetOrder(2))

	//Verifica o conteúdo dos inicializadores padrões do browser da tabela RE0
	If SX3->( dbSeek("RE0_RZSCFO") )
   		If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'RE0_RZSCFO'}, { { 'X3_INIBRW', '',  } } } )
   		EndIf
	EndIf

	If SX3->( dbSeek("RE0_RAZSOC") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'RE0_RAZSOC'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	If SX3->( dbSeek("RE0_PRDESC") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'RE0_PRDESC'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	//Verifica o conteúdo dos inicializadores padrões do browser da tabela REA
	If SX3->( dbSeek("REA_TPDESC") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'REA_TPDESC'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	If SX3->( dbSeek("REA_PRENOM") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'REA_PRENOM'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	If SX3->( dbSeek("REA_ADRDAN") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'REA_ADRDAN'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	If SX3->( dbSeek("REA_OABRDA") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'REA_OABRDA'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	If SX3->( dbSeek("REA_ADRTEN") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'REA_ADRTEN'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	If SX3->( dbSeek("REA_OABRTE") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'REA_OABRTE'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	//Verifica o conteúdo dos inicializadores padrões do browser da tabela RES
	If SX3->( dbSeek("RES_TPDESC") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'RES_TPDESC'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	If SX3->( dbSeek("RES_PERINO") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'RES_PERINO'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	//Verifica o conteúdo dos inicializadores padrões do browser da tabela RE4
	If SX3->( dbSeek("RE4_ADVNOM") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'RE4_ADVNOM'}, { { 'X3_INIBRW', 'fDesc("RD0",RE4->RE4_CODADV,"RD0_NOME")',  } } } )
	   	EndIf
	EndIf
	
	If SX3->( dbSeek("RE4_OAB") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'RE4_OAB'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	If SX3->( dbSeek("RE4_ESCNOM") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'RE4_ESCNOM'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	//Verifica o conteúdo dos inicializadores padrões do browser da tabela RE9
	If SX3->( dbSeek("RE9_TESNOM") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'RE9_TESNOM'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	//Verifica o conteúdo dos inicializadores padrões do browser da tabela REH
	If SX3->( dbSeek("REH_TPDESC") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'REH_TPDESC'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	If SX3->( dbSeek("REH_PERINO") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'REH_PERINO'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	If SX3->( dbSeek("REH_ASSNOM") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'REH_ASSNOM'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	If SX3->( dbSeek("REH_RESDES") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'REH_RESDES'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	//Verifica o conteúdo dos inicializadores padrões do browser da tabela REL
	If SX3->( dbSeek("REL_TPDESC") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'REL_TPDESC'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	//Verifica o conteúdo dos inicializadores padrões do browser da tabela REM
	If SX3->( dbSeek("REM_TPDESC") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'REM_TPDESC'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	If SX3->( dbSeek("REM_RECURS") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'REM_RECURS'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	If SX3->( dbSeek("REM_CNTRAZ") )
	   	If Alltrim(SX3->X3_INIBRW) <> ''
			aAdd( aSX3Dados, { { 'REM_CNTRAZ'}, { { 'X3_INIBRW', '',  } } } )
	   	EndIf
	EndIf
	
	EngSX3117( aSX3Dados )

Return (.T.)

