#INCLUDE "Protheus.ch"
#INCLUDE "UpdLoj90.ch"

#DEFINE X3_USADO_EMUSO      "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO   "€€€€€€€€€€€€€€€" 
#DEFINE X3_USADO_OBRIGATO   "€€€€€€€€€€€€€€ฐ"
#DEFINE X3_NAOOBRIGAT       "ม€" 
#DEFINE X3_RESER            "þภ"
#DEFINE X3_RESEROBRIG       "€"  
#DEFINE X3_RESER_NUMERICO   "๘ว" 
#DEFINE X3_RES	            "€€"

Static cRotina		:= "UpdLo165"
Static nTamDiv		:= 125

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ UpdLo165  บAutor  ณVendas Clientes       บ Data ณ  08/06/2016 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para ajuste de dicionario de dados                      บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLOJA                                                       บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UpdLo165()

	Local lRet      := .T.
	Local aArq      := {}
	Local lSIX		:= .F.

	Private oMainWnd

	//Desligar refresh no lock do TOP
	#IFDEF TOP
		TCInternal(5,'*OFF')
	#ENDIF

	Set Deleted On
	//Interface para viabilizar o emprego da barra de progressao e da funcao Aviso

	DEFINE WINDOW oMainWnd FROM 0,0 TO 01,1 TITLE OemToAnsi(STR0001) //"Ajustes de dicionแrio"

	ACTIVATE WINDOW oMainWnd ICONIZED ON INIT (lRet := PergProc(),oMainWnd:End())

	If 	!lRet
		Return NIL
	EndIf

	Processa({|| ProcAtua( @aArq, @lSIX )},cRotina,STR0002,.F.) //"Processando ajustes..."

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPergProc   บAutor  ณVendas Clientes       บ Data ณ  26/12/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                               บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PergProc()

	Local lRet      := .T.
	Local cMens     := ""

	cMens := STR0003 + CRLF //"Aten็ใo!"
	cMens += STR0004 + CRLF //"Esta rotina irแ atualizar os dicionแrios de dados para a utiliza็ใo de "
	cMens += STR0229 + CRLF //"novas funcionalidades."
	cMens += STR0006 + CRLF //"Importante : "
	cMens += STR0007        //"1. Nใo devem existir usuแrios utilizando o sistema durante a "
	cMens += STR0008 + CRLF //"atualiza็ใo!"
	cMens += STR0009 + CRLF //"2. อndices customizados que estejam em conflito com ํndices que "
	cMens += STR0010 + CRLF //"serใo criados, se possuirem nickname serใo deslocados, caso "
	cMens += STR0011 //"contrแrio serใo sobreescritos."

	If Aviso(STR0001 ,cMens,{STR0013,STR0014},3) <> 1 //"Ajustes de dicionแrio"###"Confirmar"###"Cancelar"
		Return !lRet
	EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAtua   บAutor  ณVendas Clientes       บ Data ณ  26/12/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes                          บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAtua( aArq, lSIX )

	Local lRet      	:= .T.
	Local aEmp      	:= ConectaSM0()
	Local nI        	:= 0
	Local nX        	:= 0
	Local cLOG      	:= ""
	Local cLOGArq   	:= ""
	Local cTipoArq  	:= STR0015 //"Arquivos Texto (*.TXT) |*.txt|"
	Local oTela	    	:= nil
	Local oMemo     	:= nil
	Local oFont     	:= nil
	Local aAreaSM0 		:= Nil
	Local cAlias		:= "TRB"    
	Local aCampos 		:= {}
	Local cArqTrab 		:= "" 
	Local aCamposBrw	:= {}
	Local oDlg 			:= nil
	Local oEtq01 		:= nil
	Local oMarca 		:= nil
	Local cMarca 		:= ""
	Local cArqTrab02	:= ""
	Local lInverte 		:= .F.
	Local nOpca 		:= 0
	Local aRetMDEBand	:= {}
	Local aRetMDERede	:= {}
	Local nInd 			:= 0

	Private nEtapas	:= 7

	If Len(aEmp) == 0
		Return Nil
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณTela de selecao de empresas  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aAreaSM0 := SM0->(GetArea())
	aEmp := Array(0)
	SM0->(dbGoTop())
	RpcSetType(3)
	RpcSetEnv(SM0->M0_CODIGO,SM0->M0_CODFIL)
	RpcClearEnv()	
	OpenSm0Excl()
	FechaArqT(cAlias)
	cMarca := "2e"
	//Estrutura do arquivo
	aAdd(aCampos,{"SEL","C",2,0})
	aAdd(aCampos,{"CODIGO","C",Len(SM0->M0_CODIGO),0})
	aAdd(aCampos,{"FILIAL","C",Len(SM0->M0_CODFIL),0})
	aAdd(aCampos,{"NOME","C",Len(SM0->M0_NOME),0})
	//Campos para o browse
	aAdd(aCamposBrw,{"SEL",,"",""})
	aAdd(aCamposBrw,{"CODIGO",,STR0134,"@!"})//"C๓digo"
	aAdd(aCamposBrw,{"FILIAL",,STR0135,"@!"}) //"Filial"
	aAdd(aCamposBrw,{"NOME",,STR0136,"@!"})//"Empresa"
	//Montando e indexando o arquivo temporario
	cArqTrab := CriaTrab(aCampos,.T.)
	dbUseArea(.T.,,cArqTrab,cAlias,Nil,.F.)
	cArqTrab := CriaTrab(Nil,.F.)       
	
	IndRegua(cAlias,cArqTrab,"CODIGO+FILIAL",,.F.,"",STR0137) //"Processando"
	Do While !SM0->(Eof())  
	
		If aScan(aEmp,{|x| x == SM0->M0_CODIGO}) == 0
		
			RecLock(cAlias,.T.)
			(cAlias)->SEL 		:= Space(Len((cAlias)->SEL))
			(cAlias)->CODIGO 	:= SM0->M0_CODIGO
			(cAlias)->FILIAL 	:= SM0->M0_CODFIL
			(cAlias)->NOME 		:= SM0->M0_NOME
			aAdd(aEmp,SM0->M0_CODIGO)
			MsUnlock(cAlias)    
			
		Endif    
		
		SM0->(dbSkip())   
		
	EndDo   
	aEmp := Array(0)
	(cAlias)->(dbGoTop())       
	RestArea(aAreaSM0)            

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMontando a tela para selecao de empresas.  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oDlg := tDialog():New(200,200,500,600,STR0138,,,,,CLR_WHITE,CLR_WHITE,,,.T.)   // "Empresas"
		oEtq01 := tSay():New(003,003,{||STR0139},oDlg,,,,,,.T.,CLR_BLACK,CLR_WHITE,200,20) // "Selecione as empresas desejadas :"
		oMarca := MsSelect():New(cAlias,"SEL",,aCamposBrw,@lInverte,@cMarca,{13,03,135,198})
		oMarca:oBrowse:lCanAllmark := .T.
		oMarca:oBrowse:lHasMark = .T.
		oMarca:bAval := {||	InverteSel(cAlias,1,cMarca),oMarca:oBrowse:Refresh(.T.)}
		oMarca:oBrowse:bAllMark := {|| InverteSel(cAlias,2,cMarca),oMarca:oBrowse:Refresh(.T.)}
		oMarca:oBrowse:Align := CONTROL_ALIGN_NONE
		Define SButton From 138,003 Type 1 Enable Of oDlg Action (nOpca := 1, oDlg:End())
		Define SButton From 138,033 Type 2 Enable Of oDlg Action (nOpca := 2, oDlg:End())
	oDlg:Activate(,,,.T.,Nil)    
	
	If nOpca # 1
		MsgAlert(STR0140)   //"Opera็ใo cancelada!"
		FechaArqT(cAlias)
		Return Nil
	Endif 
	
	(cAlias)->(dbGoTop())
	Do While !(cAlias)->(Eof())
		If IsMark("SEL",cMarca)  
		
			aCampos := Array(0)
			For nI := 2 to FCount()
				aAdd(aCampos,(cAlias)->(FieldGet(ni)))
			Next ni         
			aAdd(aCampos,.F.)
			aAdd(aEmp,aCampos) 
			
		Endif
		(cAlias)->(dbSkip())
	EndDo  
	             
	FechaArqT(cAlias)
	
	If Len(aEmp) == 0
		MsgAlert(STR0140)  //"Opera็ใo cancelada!"
		Return Nil
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณProcessamento dos ajustes  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ProcRegua(1)

	IncProc(STR0016) //"Processando ajustes (iniciando)"

	//Avaliar os ambientes
	For nI := 1 to Len(aEmp)
		RpcSetType(3)
		RpcSetEnv(aEmp[nI][1],aEmp[nI][2])
		RpcClearEnv()	
		OpenSm0Excl()	
	Next nI

	//Processar as empresas e filiais
	For nI := 1 to Len(aEmp)
		RpcSetType(3)
		RpcSetEnv(aEmp[nI][1],aEmp[nI][2])
		ProcRegua(nEtapas)
		
		IncProc(STR0018)  //"Ajustando o SX3"
		cLOG += ProcAjSX3( @aArq )

		//Atualizar as estruturas consolidadas
		If Len(aArq) <> 0

			__SetX31Mode(.F.)
			
			For nX := 1 To Len(aArq)
				IncProc(STR0019 + aArq[nX] + "]") //"Atualizando estruturas [" ### "]"
				If Select(aArq[nX]) > 0
					
					dbSelectArea(aArq[nX])
					dbCloseArea()
					
				EndIf
				
				X31UpdTable(aArq[nX])
			
				If __GetX31Error()
					
					Alert(__GetX31Trace())
					Aviso(STR0003, STR0020 + aArq[nX] + "." + STR0021,{ STR0022 },2) //"Aten็ใo!"###"Ocorreu um erro desconhecido durante a atualiza็ใo da tabela "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
					cLOG += STR0023 + aArq[nX] + CRLF //"Ocorreu um erro durante a atualizacao da estrutura da tabela : " ###

				EndIf
				
			Next nX
		EndIf


		aArq := {}
		IncProc("Ajustando o SIX")  //"Ajustando o SIX"
		cLOG += ProcAjSIX( @aArq, @lSIX )

		//Recriando indices das tabelas atualizadas
		If Len(aArq) <> 0 .AND. lSIX

			__SetX31Mode(.F.)

			For nX := 1 To Len(aArq)
				IncProc( STR0019 + aArq[nX] + "]") //"Atualizando estruturas ["###"]"

				If Select(aArq[nX]) > 0
					dbSelectArea(aArq[nX])
					(aArq[nX])->(dbCloseArea())
				EndIf

				X31UpdTable(aArq[nX])
				
				If __GetX31Error()
				
					Alert(__GetX31Trace())
					Aviso(STR0003, STR0020 + aArq[nX] + "." + STR0021,{ STR0022 },2) //"Aten็ใo!"###"Ocorreu um erro desconhecido durante a atualiza็ใo da tabela "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
					cLOG += STR0023 + aArq[nX] + CRLF //"Ocorreu um erro durante a atualizacao da estrutura da tabela : " ###
				
				EndIf			
			Next nX	
			
		EndIf
		
		RpcClearEnv()
		OpenSm0Excl()
		
	Next nI

	RpcSetEnv(aEmp[1][1],aEmp[1][2],,,,,{"SL1"})

	cLOG := STR0024 + CRLF + IIF(Empty(cLOG),Replicate("-",nTamDiv) + CRLF + STR0025,cLOG) //"LOG DA ATUALIZAวรO: "###"NENHUM AJUSTE EFETUADO"

	DEFINE FONT oFont NAME "Mono AS" SIZE 5,12

	DEFINE MSDIALOG oTela TITLE STR0026 FROM 3,0 to 500,658 PIXEL //"Ajustes concluํdos"

	@05,05 GET oMemo VAR cLOG MEMO SIZE 320,230 OF oTela PIXEL

	oMemo:bRClicked := {||AllwaysTrue()}
	oMemo:oFont := oFont

	DEFINE SBUTTON  FROM 237,300 TYPE 1 ACTION oTela:End() ENABLE OF oTela PIXEL

	DEFINE SBUTTON  FROM 237,265 TYPE 13 ACTION (cArqLOG := cGetFile(cTipoArq,""),IIF(Empty(cArqLOG),.T.,MemoWrite(cArqLOG,cLOG))) ENABLE OF oTela PIXEL

	ACTIVATE MSDIALOG oTela CENTER

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณConectaSM0 บAutor  ณVendas Clientes       บ Data ณ  12/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para conectar em modo exclusivo o SIGAMAT.EMP           บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ConectaSM0()

	Local aRet          := {}
	Local cArq          := "SIGAMAT.EMP"
	Local cArqInd       := "SIGAMAT.IND"
	Local nCont         := 0
	Local lOk           := .F.
	Local lFWLoadSM0    := FindFunction("FWLoadSM0")
	Local lFWCodFilSM0  := FindFunction("FWCodFil")
		
	Static nTentativas	:= 10
	Static nIntervalo	:= 100

	While nCont <= nTentativas                                  	
		
		dbUseArea(.T.,/*dbSetDriver()*/,cArq,"SM0",.F.,.F.)

		If Select("SM0") <> 0
			
			SM0->(dbSetIndex(cArqInd))
			SM0->(dbGoTop())
			lOk := .T.
			Exit
			
		EndIf
		
		nCont++
		Sleep(nIntervalo)
	EndDo

	If !lOk
		
		MsgAlert(STR0040 + CRLF + STR0041,cRotina) //"O arquivo de empresas nใo pode ser aberta em modo exclusivo!"###"Processo de atualiza็ใo cancelado!"
		Break
		
	EndIf

	If lFWLoadSM0

		aRet := FWLoadSM0()
	Else

		While !SM0->(Eof())
			
			aAdd(aRet,{SM0->M0_CODIGO,IIF(lFWCodFilSM0,FWCodFil(),SM0->M0_CODFIL),"","","",SM0->M0_NOME,SM0->M0_FILIAL})
			SM0->(dbSkip())
			
		EndDo

	EndIf

	SM0->(dbGoTop())

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAjSX3  บAutor  ณVendas Clientes       บ Data ณ  13/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes no SX3                   บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAjSX3( aArq )
Local cRet      := ""
Local aSX3      := {}
Local aEstru    := {}
Local nI        := 0
Local nX        := 0
Local nTmX3Campo:= Len(SX3->X3_CAMPO)
Local aHelpPor  := {}
Local aHelpEng  := {}
Local aHelpSpa  := {}
Local cOrdem	:= ""
Local lAppend 	:= .T.


aEstru := { "X3_ARQUIVO"	, "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL"	, ;
             "X3_TITULO"	, "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG"	, ;
             "X3_PICTURE"	, "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  	, ;
             "X3_RESERV"	, "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" 	, ;
             "X3_CONTEXT"	, "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG"	, ;
             "X3_PICTVAR"	, "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"		, ;
             "X3_POSLGT" 	}

DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLX"))
While SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLX"
    cOrdem  := SX3->X3_ORDEM
    SX3->(DbSkip())
End  
cOrdem  := Soma1(cOrdem)

//
// Campos Tabela SLX
//
aAdd( aSX3, { ;
    'SLX'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'LX_MODDOC'                                                         		, ; //X3_CAMPO
    'C'                                                                     	, ; //X3_TIPO
    2                                                                      		, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    "Modelo Doc."                                                             	, ; //X3_TITULO
    "Modelo Doc."	                                                          	, ; //X3_TITSPA 
    "Modelo Doc."	                                                           	, ; //X3_TITENG
    "Modelo Documento Fiscal"              		                                , ; //X3_DESCRIC
    "Modelo Documento Fiscal"      		                                        , ; //X3_DESCSPA
    "Modelo Documento Fiscal"	                                                , ; //X3_DESCENG
    '' 	                                                                    	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    ''	                                                                     	, ; //X3_PROPRI
    'N'                                                                     	, ; //X3_BROWSE
    'A'                                                                     	, ; //X3_VISUAL
    'R'                                                                     	, ; //X3_CONTEXT
    ''                                                                      	, ; //X3_OBRIGAT
    ''                                                                      	, ; //X3_VLDUSER
    ''                                                                      	, ; //X3_CBOX
    ''                                                                      	, ; //X3_CBOXSPA
    ''                                                                      	, ; //X3_CBOXENG
    ''                                                                      	, ; //X3_PICTVAR
    ''                                                                      	, ; //X3_WHEN
    ''                                                                      	, ; //X3_INIBRW
    ''                                                                      	, ; //X3_GRPSXG
    ''                                                                      	, ; //X3_FOLDER
	''                                                                      	, ; //X3_PYME
    '1'                                                                      	} ) //X3_POSLGT

SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("LX_MODDOC",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos (SX1)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('Codigo do Modelo do Documento Fiscal.')
PutSX1Help("PLX_MODDOC",aHelpPor,aHelpEng,aHelpSpa)

//
// LX_SITUA
//
aAdd( aSX3, { ;
    'SLX'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'LX_SITUA'                                                         			, ; //X3_CAMPO
    'C'                                                                     	, ; //X3_TIPO
    2                                                                      		, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    "Situacao"                                                             		, ; //X3_TITULO
    "Situacao"	                                                          		, ; //X3_TITSPA 
    "Situacao"	                                                           		, ; //X3_TITENG
    "Situa็ใo do Registro"              		                                , ; //X3_DESCRIC
    "Situa็ใo do Registro"      		                                        , ; //X3_DESCSPA
    "Situa็ใo do Registro"	                                                	, ; //X3_DESCENG
    '@!'                                                                    	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    ''	                                                                     	, ; //X3_PROPRI
    'N'                                                                     	, ; //X3_BROWSE
    'A'                                                                     	, ; //X3_VISUAL
    'R'                                                                     	, ; //X3_CONTEXT
    ''                                                                      	, ; //X3_OBRIGAT
    ''                                                                      	, ; //X3_VLDUSER
    ''                                                                      	, ; //X3_CBOX
    ''                                                                      	, ; //X3_CBOXSPA
    ''                                                                      	, ; //X3_CBOXENG
    ''                                                                      	, ; //X3_PICTVAR
    ''                                                                      	, ; //X3_WHEN
    ''                                                                      	, ; //X3_INIBRW
    ''                                                                      	, ; //X3_GRPSXG
    ''                                                                      	, ; //X3_FOLDER
    ''                                                                      	, ; //X3_PYME
    '1'                                                                      	} ) //X3_POSLGT

SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("LX_SITUA",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos (SX1)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('Situa็ใo do registro')
PutSX1Help("PLX_SITUA",aHelpPor,aHelpEng,aHelpSpa)


//
// LX_MOTIVO
//
aAdd( aSX3, { ;
    'SLX'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                 	, ; //X3_ORDEM
    'LX_MOTIVO'                                                     			, ; //X3_CAMPO
    'C'                                                                     	, ; //X3_TIPO
    150                                                                  		, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    "Motivo"                                                             		, ; //X3_TITULO
    "Motivo"	                                                          		, ; //X3_TITSPA 
    "Motivo"	                                                           		, ; //X3_TITENG
    "Motivo da Rejei็ใo"	             		                                , ; //X3_DESCRIC
    "Motivo da Rejei็ใo" 			                                        , ; //X3_DESCSPA
    "Motivo da Rejei็ใo"	                                                	, ; //X3_DESCENG
    '@!'                                                                    	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    Chr(254) + Chr(192)                                                 		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    ''	                                                                     	, ; //X3_PROPRI
    'N'                                                                     	, ; //X3_BROWSE
    'A'                                                                     	, ; //X3_VISUAL
    'R'                                                                     	, ; //X3_CONTEXT
    ''                                                                      	, ; //X3_OBRIGAT
    ''                                                                      	, ; //X3_VLDUSER
    ''                                                                      	, ; //X3_CBOX
    ''                                                                      	, ; //X3_CBOXSPA
    ''                                                                      	, ; //X3_CBOXENG
    ''                                                                      	, ; //X3_PICTVAR
    ''                                                                      	, ; //X3_WHEN
    ''                                                                      	, ; //X3_INIBRW
    ''                                                                      	, ; //X3_GRPSXG
    ''                                                                      	, ; //X3_FOLDER
    ''                                                                      	, ; //X3_PYME
    '1'                                                                      	} ) //X3_POSLGT

SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("LX_MOTIVO",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos (SX1)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('Motivo da rejei็ใo')
PutSX1Help("PLX_MOTIVO",aHelpPor,aHelpEng,aHelpSpa)




//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcessamento dos campos no SX3   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua(Len(aSX3))
dbSelectArea("SX3")
SX3->(dbSetOrder(2))

For nI := 1 To Len(aSX3)
	
	IncProc()
	
	If !Empty(aSX3[nI][1])
		
		SX3->(dbSetOrder(2))
		
		If !SX3->(DbSeek( PadR(aSX3[nI,3], nTmX3Campo) ))
			lAppend := .T.
			cRet += STR0051 + aSX3[nI][3] + CRLF //"- Inclusใo do campo : "
		Else
			lAppend := .F.
		EndIf

		If aScan(aArq,{|x| AllTrim(x) == AllTrim(aSX3[nI,1])}) == 0
			aAdd(aArq,aSX3[nI,1])
		EndIf
		
		If lAppend
			RecLock("SX3",.T.)

			For nX := 1 To Len(aSX3[nI])
				If SX3->(FieldPos(aEstru[nX])) > 0
					FieldPut(FieldPos(aEstru[nX]),aSX3[nI,nX])
				EndIf
			Next nX

			SX3->( dbCommit() )
			SX3->( MsUnLock() )
		EndIf
	EndIf
	
Next nI

If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0052 + CRLF + cRet //"AJUSTES NO SX3 : "
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFormataHelpบAutor  ณVendas Clientes       บ Data ณ  13/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para formatar uma string em uma array respeitando       บฑฑ
ฑฑบ          ณum tamanho maximo para visualizacao de help de campo           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FormataHelp(cTexto,nLimite)

	Local aRet      := {}
	Local nI        := 0
	Local nTam      := 0
	Local nCont     := 1
	Local nPos      := 0
	Local cVogais   := "AEIOUมษอำฺยสฮิÛภศฬาูรีฤหฯึÜ"
	Local cConsoa   := "BCDFGHJKLMNPQRSTVXWYZวั"
	Local cPontua   := "(){}[]:.,;"
	Local cNum      := "0123456789"
	Local cEspaco   := " " + Chr(13) + Chr(10)
	Local lPontua   := .F.
	Local lUltVog   := .F.
	Local lEncVoc   := .F.
	Local lEncCon   := .F.
	Local lTritongo := .F.
	Local lEspaco   := .F.
	Local lConEsp   := .F.
	Local lPalDuas  := .F.
	Local lPalTres  := .F. 
	Local nLinMax	:= 40 //Limite maximo
	

	Default cTexto 	:= ""
	Default nLimite	:= 35

	If Empty(cTexto)
		Return aRet
	EndIf

	cTexto	:= AllTrim(cTexto)
	nTam 	:= Len(cTexto)
	aRet	:= Array(1)
	nPos	:= Len(aRet)

	If nTam > nLimite
		
		aRet[nPos] := ""
		
		For nI := 1 to nTam 
			
			If nI > 1
				
				lPontua := Upper(Substr(cTexto,nI,1)) $ (cPontua + cNum)
				lUltVog	:= Upper(Right(aRet[nPos],1)) $ cVogais
				lEncVoc	:= Upper(Substr(cTexto,nI,1)) $ cVogais .AND. lUltVog
				lEncCon	:= Upper(Substr(cTexto,nI,1)) $ cConsoa .AND. Upper(Substr(cTexto,nI + 1,1)) $ cConsoa
				
				If lEncCon
					
					If Upper(Substr(cTexto,nI + 2,1)) $ "LR"
						
						lTritongo := .T.
					Else
						
						lTritongo := .F.
					EndIf
				Else
				
					lTritongo := .F.
				EndIf
				
				lEspaco	:= Upper(Substr(cTexto,nI,1)) $ cEspaco
				lConEsp	:= Upper(Substr(cTexto,nI,1)) $ cConsoa .AND. Upper(Substr(cTexto,nI + 1,1)) $ cEspaco 
				
				//Palavra duas letras, que nao deve ser quebrada
				If nI > 2
					
					lPalDuas := Upper(Substr(cTexto,nI - 2,1)) $ cEspaco .AND. Upper(Substr(cTexto,nI,1)) $ (cConsoa + cVogais) .AND. ;
								Upper(Substr(cTexto,nI + 2,1)) $ (cEspaco + cPontua)
				Else
					
					lPalDuas := .F.
				EndIf			
				
				//Palavra tres letras, que nao deve ser quebrada
				If !lPalDuas .AND. nI > 2
					
					lPalTres := Upper(Substr(cTexto,nI - 2,1)) $ cEspaco .AND. Upper(Substr(cTexto,nI,1)) $ (cConsoa + cVogais) .AND. ;
								Upper(Substr(cTexto,nI + 1,1)) $ (cConsoa + cVogais) .AND. Upper(Substr(cTexto,nI + 2,1)) $ (cEspaco + cPontua)
				Else
				
					lPalTres := .F.
				EndIf
				
				If nCont > nLimite .AND. ((!lPontua .AND. lUltVog .AND. !lEncVoc .AND. (!lEncCon .OR. lTritongo) .AND. !lConEsp .AND. ;
											!lPalDuas .AND. !lPalTres) .OR. (lEspaco))
					nCont := 0
					
					//Se nao for o ultimo caracter
					If nI < nTam
					
						//Se o caracter processado for uma consoante ou vogal e nao for um tritongo inserir o separador
						If Upper(Substr(cTexto,nI,1)) $ (cVogais + cConsoa)
						
							If lTritongo
							
								aRet[nPos] += Substr(cTexto,nI,1) + "-"
							Else
							
								aRet[nPos] += "-"
							EndIf
							
						EndIf
						
					EndIf
					
					aAdd(aRet,"")
					nPos := Len(aRet)
					
				Else
				
					//Negar o tritongo, pois nao havera necessidade de quebra e a letra precisa ser adicionada
					lTritongo := .F.
				EndIf
				
			EndIf
			
			If !lTritongo
			
				//Se for o ๚ltimo caractere trunca de qualquer maneira				
				If Len(aRet[nPos]) == nLinMax .AND. !lEspaco //nao pode adicionar mais nada trunca
					nCont := 0
					aAdd(aRet,"")
					nPos := Len(aRet)				
				EndIf
				aRet[nPos] += Substr(cTexto,nI,1)
			EndIf
			nCont++
			
		Next nI
		
		For nI := 1 to Len(aRet)
			
			aRet[nI] := LTrim(aRet[nI])
		Next nI	
	Else
		
		aRet[nPos] := cTexto
	EndIf

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณInverteSel บAutor  ณVendas Clientes       บ Data ณ  14/02/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para inversao de selecao.                               บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function InverteSel(cAlias,nOpc,cMarca)

Local nPosREG			:= (cAlias)->(Recno())

Do Case
	Case nOpc == 1
		RecLock(cAlias,.F.) 
		If !IsMark("SEL",cMarca)
			(cAlias)->SEL := cMarca	
		Else
			(cAlias)->SEL := Space(Len((cAlias)->SEL))
		Endif
		MsUnlock(cAlias)
	Otherwise
		(cAlias)->(dbGoTop())
		Do While !(cAlias)->(Eof())
			RecLock(cAlias,.F.)
			If !IsMark("SEL",cMarca)
				(cAlias)->SEL := cMarca
			Else 
				(cAlias)->SEL := Space(Len((cAlias)->SEL))
			Endif          
			MsUnlock(cAlias)
			(cAlias)->(dbSkip())
		Enddo
		(cAlias)->(dbGoTo(nPosREG))
EndCase

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAjSIX  บAutor  ณVendas Clientes       บ Data ณ  13/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes no SX3                   บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAjSIX( aArq, lSIX )

	Local cRet      := ""
	Local aSIX      := {}
	Local aEstru    := {}
	Local nI        := 0
	Local nX        := 0
	Local lNovo     := .T.
	Local cAlias    := ""
	Local nPos      := 0
	Local cArq      := ""

	aEstru := {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

	//
	// SLX
	//	
	aAdd(aSIX,{	"SLX"										,; // INDICE
				"3"											,; // ORDEM
				"LX_FILIAL+LX_SITUA"						,; // CHAVE
				"Situa็ใo"									,; // DESCRICAO
				"Situa็ใo"									,; // DESCSPA
				"Situa็ใo"									,; // DESCENG
				"S"											,; // PROPRI
				""											,; // F3
				""											,; // NICKNAME
				"N"											}) // SHOWPESQ

	ProcRegua(Len(aSIX))
	dbSelectArea("SIX")
	SIX->(dbSetOrder(1))

	For nI := 1 To Len(aSIX)
		
		IncProc()
		
		If !Empty(aSIX[nI,1])
			
			If !SIX->(dbSeek(aSIX[nI,1] + aSIX[nI,2]))
				
				lNovo := .T.
			Else
				
				//Verificar se a ordem do indice jah esta sendo utilizado pelo usuario e se o mesmo possui um nickname. Caso possua, empurrar o indice para a ultima posicao
				If !Empty(SIX->NICKNAME) .AND. SIX->PROPRI <> "S"
					
					nPos := RetProxInd(aSIX[nI,1])
					cRet += STR0054 + AllTrim(SIX->NICKNAME) + ") : " + SIX->ORDEM + " -> " + nPos + CRLF  //"- Alteracao de posi็ใo do ํndice ("
					
					RecLock("SIX",.F.)
						SIX->ORDEM := nPos
					dbCommit()
					MsUnlock()
					
					lNovo := .T.
				Else
					
					lNovo := .F.
				EndIf
				
			EndIf
			
			//Caso seja um novo indice e/ou a chave de indice esteja diferente
			If lNovo .OR. !( Upper(AllTrim(SIX->CHAVE)) == Upper(Alltrim(aSIX[nI,3])) )
				
				lSIX := .T.
				cRet += IIF(lNovo, STR0055, STR0056) + aSIX[nI][1] + " (" + aSIX[nI][2] + ") " + aSIX[nI][3] + CRLF //"- Inclusใo do ํndice : "###"- Altera็ใo do ํndice : "
				
				If !aSIX[nI,1] $ cAlias .AND. aScan(aArq,{|x| AllTrim(x) == AllTrim(aSIX[nI][1])}) == 0
					
					cAlias += aSIX[nI,1] + "/"
					aAdd(aArq,aSIX[nI,1])
				EndIf
				
				RecLock("SIX",lNovo)
				
				For nX := 1 To Len(aEstru)
					
					If (nPos := SIX->(FieldPos(aEstru[nX]))) <> 0
						
						SIX->(FieldPut(nPos,aSIX[nI][nX]))
					EndIf
				Next nX

				dbCommit()
				MsUnLock()
			
			EndIf
		
		EndIf

	Next nI

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณApagando os indices atualizados para recria-los posteriormente.  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cAlias := ""

	For nI := 1 To Len(aArq)

		If SX2->(dbSeek(aArq[nI])) .AND. !aArq[nI] $ cAlias
			
			cAlias	+=	aArq[nI] + "/"
			cArq := AllTrim(SX2->X2_PATH) + AllTrim(SX2->X2_ARQUIVO)
			
			If Select(aArq[nI]) > 0
				(aArq[nI])->(dbCloseArea())
			EndIf
			
			ChkFile(aArq[nI],.T.)
			dbSelectArea(aArq[nI])
			//Dropar os indices
			X31IndErase(aArq[nI], cArq, __cRDD)
			(aArq[nI])->(dbCloseArea())
			
		EndIf
		
	Next nI

	If !Empty(cRet)
		
		cRet := Replicate("-",nTamDiv) + CRLF + STR0057 + CRLF + cRet  // "AJUSTES NO SIX : "
	EndIf

Return cRet