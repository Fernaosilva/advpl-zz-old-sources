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

Static cRotina		:= "UpdLoj90"
Static nTamDiv		:= 125

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdLoja90  บAutor  ณVendas Clientes       บ Data ณ  26/12/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para ajuste de SX6                                      บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLOJA e SigaFRT                                             บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function UpdLoj90()

	Local lRet      := .T.
	Local aArq      := {}
	Local aAjUnico  := {}
	Local lSIX      := .F.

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

	Processa({|| ProcAtua( @aArq, @aAjUnico, ,@lSIX )},cRotina,STR0002,.F.) //"Processando ajustes..."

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
	cMens += STR0005 + CRLF //"novas funcionalidades do SIGALOJA/FRT/FIN."
	cMens += STR0006 + CRLF //"Importante : "
	cMens += STR0007        //"1. Nใo devem existir usuแrios utilizando o sistema durante a "
	cMens += STR0008 + CRLF //"atualiza็ใo!"
	cMens += STR0009 + CRLF //"2. อndices customizados que estejam em conflito com ํndices que "
	cMens += STR0010 + CRLF //"serใo criados, se possuirem nickname serใo deslocados, caso "
	cMens += STR0011 //"contrแrio serใo sobreescritos."

	If Aviso(STR0012,cMens,{STR0013,STR0014},3) <> 1 //"Ajustes de dicionแrio-SIGALOJA/FRT/FIN"###"Confirmar"###"Cancelar"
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

Static Function ProcAtua( aArq, aAjUnico, lSIX )

	Local lRet      := .T.
	Local aEmp      := ConectaSM0()
	Local nI        := 0
	Local nX        := 0
	Local cLOG      := ""
	Local cLOGArq   := ""
	Local cTipoArq  := STR0015 //"Arquivos Texto (*.TXT) |*.txt|"
	Local oTela	    := nil
	Local oMemo     := nil
	Local oFont     := nil
	Local aAreaSM0 := Nil
	Local cAlias			:= "TRB"    
	Local aCampos := {}
	Local cArqTrab := "" 
	Local aCamposBrw := {}
	Local oDlg := nil
	Local oEtq01 := nil
	Local oMarca := nil
	Local cMarca := ""
	Local cArqTrab02		:= ""
	Local lInverte := .F.
	Local nOpca := 0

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

		IncProc(STR0017) //"Ajustando o SX6"
		cLOG += ProcAjSX6()
		
		IncProc(STR0058) // "Ajustando o SX2"
		cLog += ProcAjSX2( @aAjUnico )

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
				
				//Caso o arquivo tenha sofrido alteracoes em sua chave unica, executar os procedimentos abaixo para atualizar o indice UNQ
				If aScan(aAjUnico,{|x| AllTrim(x) == AllTrim(aArq[nX])}) <> 0
					
					TcRefresh(aArq[nX])
					dbSelectArea(aArq[nX])
					(aArq[nX])->(dbSetOrder(1))
					(aArq[nX])->(dbCloseArea())
					dbSelectArea(aArq[nX])
					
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
ฑฑบPrograma  ณProcAjSX6  บAutor  ณVendas Clientes       บ Data ณ  26/12/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes no SX6                   บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAjSX6()

	Local cRet      := ""
	Local aSX6      := {}
	Local aEstru    := {}
	Local cFil      := Space(RetTamCmp("033","L1_FILIAL"))
	Local nI        := 0
	Local nX        := 0

	aEstru := {	"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1",;
				"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD",;
				"X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

	aAdd(aSX6,{	cFil			,; // X6_FIL
				"MV_JURTIPO"	,; // X6_VAR
				"C"			,; // X6_TIPO
				STR0027		,; // X6_DESCRIC :: "Os juros dos titulos a receber poderao ser: (L)oja"
				STR0027		,; // X6_DSCSPA
				STR0027		,; // X6_DSCENG
				STR0028	    ,; // X6_DESC1 :: " = Calculo Sigaloja (S)imples, somente (C)omposto "
				STR0028		,; // X6_DSCSPA1
				STR0028		,; // X6_DSCENG1
				STR0029		,; // X6_DESC2 :: "ou (M)isto Simples ate 30 dias e post Composto."
				STR0029		,; // X6_DSCSPA2
				STR0029		,; // X6_DSCENG2
				"M"			,; // X6_CONTEUD
				"M"			,; // X6_CONTSPA
				"M"			,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"		}	) // X6_PYME

	aAdd(aSX6,{	cFil			,; // X6_FIL
				"MV_LJJUFIN"	,; // X6_VAR
				"L"			,; // X6_TIPO
				STR0030		,; // X6_DESCRIC :: "Realiza o cแlculo de juros, seguindo a regra do "
				STR0030		,; // X6_DSCSPA
				STR0030		,; // X6_DSCENG
				STR0031		,; // X6_DESC1 :: "financeiro"
				STR0031		,; // X6_DSCSPA1
				STR0031		,; // X6_DSCENG1
				""			,; // X6_DESC2
				""			,; // X6_DSCSPA2
				""			,; // X6_DSCENG2
				".F."		,; // X6_CONTEUD
				".F."		,; // X6_CONTSPA
				".F."		,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"		}	) // X6_PYME

	aAdd(aSX6,{	cFil			,; // X6_FIL
				"MV_LJINTFS"	,; // X6_VAR
				"L"			,; // X6_TIPO
				STR0032		,; // X6_DESCRIC :: "Indica existe integra็ใo com Financial  Service"
				STR0032		,; // X6_DSCSPA
				STR0032		,; // X6_DSCENG
				""			,; // X6_DESC1
				""			,; // X6_DSCSPA1
				""			,; // X6_DSCENG1
				""			,; // X6_DESC2
				""			,; // X6_DSCSPA2
				""			,; // X6_DSCENG2
				".F."		,; // X6_CONTEUD
				".F."		,; // X6_CONTSPA
				".F."		,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"		}	)  // X6_PYME
				
	aAdd(aSX6,{	cFil			,; // X6_FIL
				"MV_LJUSRFS"	,; // X6_VAR
				"C"			,; // X6_TIPO
				STR0033		,; // X6_DESCRIC :: "Nome do usuแrio utilizado para efeturar logon no " 
				STR0033		,; // X6_DSCSPA
				STR0033		,; // X6_DSCENG
				STR0034		,; // X6_DESC1 :: "Financial Services atrav้s do Microsiga"
				STR0034		,; // X6_DSCSPA1
				STR0034		,; // X6_DSCENG1
				""			,; // X6_DESC2
				""			,; // X6_DSCSPA2
				""			,; // X6_DSCENG2
				""			,; // X6_CONTEUD
				""			,; // X6_CONTSPA
				""			,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"		}	)  // X6_PYME
				
	aAdd(aSX6,{	cFil			,; // X6_FIL
				"MV_LJPSWFS"	,; // X6_VAR
				"C"			,; // X6_TIPO
				STR0035		,; // X6_DESCRIC :: "Senha utilizada para efeturar logon no Financial " 
				STR0035		,; // X6_DSCSPA
				STR0035		,; // X6_DSCENG
				STR0036		,; // X6_DESC1 :: "Services atrav้s do Microsiga"
				STR0036		,; // X6_DSCSPA1
				STR0036		,; // X6_DSCENG1
				""			,; // X6_DESC2
				""			,; // X6_DSCSPA2
				""			,; // X6_DSCENG2
				""			,; // X6_CONTEUD
				""			,; // X6_CONTSPA
				""			,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"		}	)  // X6_PYME

	aAdd(aSX6,{	cFil			,; // X6_FIL
				"MV_LJTCPFS"	,; // X6_VAR
				"C"			,; // X6_TIPO
				STR0062		,; // X6_DESCRIC :: "Informe os tipos de titulos enviados para o"
				STR0062		,; // X6_DSCSPA
				STR0062		,; // X6_DSCENG
				STR0063		,; // X6_DESC1 :: "sistema CAP, separando-os por virgula."
				STR0063		,; // X6_DSCSPA1
				STR0063		,; // X6_DSCENG1
				""			,; // X6_DESC2
				""			,; // X6_DSCSPA2
				""			,; // X6_DSCENG2
				"CH,BO"		,; // X6_CONTEUD
				"CH,BO"		,; // X6_CONTSPA
				"CH,BO"		,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"		}	) // X6_PYME

	aAdd(aSX6,{	cFil			,; // X6_FIL
				"MV_LJIFSCO"	,; // X6_VAR
				"C"			,; // X6_TIPO
				STR0064		,; // X6_DESCRIC :: "C๓digo da corpora็ใo cadastro no CAP"
				STR0064		,; // X6_DSCSPA
				STR0064		,; // X6_DSCENG
				""			,; // X6_DESC1 
				""			,; // X6_DSCSPA1
				""			,; // X6_DSCENG1
				""			,; // X6_DESC2
				""			,; // X6_DSCSPA2
				""			,; // X6_DSCENG2
				"01"			,; // X6_CONTEUD
				"01"			,; // X6_CONTSPA
				"01"			,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"		}	) // X6_PYME

	aAdd(aSX6,{	cFil			,; // X6_FIL
				"MV_LJIFSRE"	,; // X6_VAR
				"C"			,; // X6_TIPO
				STR0068		,; // X6_DESCRIC :: "C๓digo da regional cadastrada no CAP"
				STR0068		,; // X6_DSCSPA
				STR0068		,; // X6_DSCENG
				""			,; // X6_DESC1  
				""			,; // X6_DSCSPA1
				""			,; // X6_DSCENG1
				""			,; // X6_DESC2 
				""			,; // X6_DSCSPA2
				""			,; // X6_DSCENG2
				"01"			,; // X6_CONTEUD
				"01"			,; // X6_CONTSPA
				"01"			,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"		}	) // X6_PYME

	aAdd(aSX6,{	cFil			,; // X6_FIL
				"MV_LJIFSEM"	,; // X6_VAR
				"C"			,; // X6_TIPO
				STR0037		,; // X6_DESCRIC :: "C๓digo da Empresa cadastrada no CAP"
				STR0037		,; // X6_DSCSPA
				STR0037		,; // X6_DSCENG
				""			,; // X6_DESC1
				""			,; // X6_DSCSPA1
				""			,; // X6_DSCENG1
				""			,; // X6_DESC2
				""			,; // X6_DSCSPA2
				""			,; // X6_DSCENG2
				"01"			,; // X6_CONTEUD
				"01"			,; // X6_CONTSPA
				"01"			,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"		}	)  // X6_PYME

	aAdd(aSX6,{	cFil			,; // X6_FIL
				"MV_LJSTFS"	,; // X6_VAR
				"C"			,; // X6_TIPO
				STR0065		,; // X6_DESCRIC :: "Informe as situacoes dos titulos que devem ser "
				STR0065		,; // X6_DSCSPA
				STR0065		,; // X6_DSCENG
				STR0066		,; // X6_DESC1 :: "enviadas para o sistema CAP, separando-as por" 
				STR0066		,; // X6_DSCSPA1
				STR0066		,; // X6_DSCENG1
				STR0067		,; // X6_DESC2 :: "virgula."
				STR0067		,; // X6_DSCSPA2
				STR0067		,; // X6_DSCENG2
				"0,1,2,3,4,5,6,F,G,H"	,; // X6_CONTEUD
				"0,1,2,3,4,5,6,F,G,H"	,; // X6_CONTSPA
				"0,1,2,3,4,5,6,F,G,H"	,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"		}	) // X6_PYME

	aAdd(aSX6,{	cFil			,; // X6_FIL
				"MV_LJPARFA"	,; // X6_VAR
				"L"			,; // X6_TIPO
				STR0129		,; // X6_DESCRIC :: "Indica se o sequenciamento das parcelas nos"
				STR0129		,; // X6_DSCSPA
				STR0129		,; // X6_DSCENG
				STR0130		,; // X6_DESC1 :: "titulos seguira o padrao do Faturamento."
				STR0130		,; // X6_DSCSPA1
				STR0130		,; // X6_DSCENG1
				""		,; // X6_DESC2 :: 
				""		,; // X6_DSCSPA2
				""		,; // X6_DSCENG2
				".F."	,; // X6_CONTEUD
				".F."	,; // X6_CONTSPA
				".F."	,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"		}	) // X6_PYME


	aAdd(aSX6,{	cFil			,; // X6_FIL
				"MV_LJIFSJU"	,; // X6_VAR
				"C"			,; // X6_TIPO
				STR0131		,; // X6_DESCRIC :: "Informa o calculo de juros dos titulos a receber"
				STR0131		,; // X6_DSCSPA
				STR0131		,; // X6_DSCENG
				STR0132		,; // X6_DESC1 :: "utilizados pelo Financial que sera utilizado para"
				STR0132		,; // X6_DSCSPA1
				STR0132		,; // X6_DSCENG1
				STR0133		,; // X6_DESC2 :: "comparacao com o conteudo do parametro MV_JURTIPO."
				STR0133		,; // X6_DSCSPA2
				STR0133		,; // X6_DSCENG2
				""	,; // X6_CONTEUD
				""	,; // X6_CONTSPA
				""	,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"		}	) // X6_PYME

	aAdd(aSX6,{	cFil			,; // X6_FIL
				"MV_LJMICAP"	,; // X6_VAR
				"N"			,; // X6_TIPO
				STR0155		,; // X6_DESCRIC :: "Indica o valor minimo que o titulo deve ter para"
				STR0155		,; // X6_DSCSPA
				STR0155		,; // X6_DSCENG
				STR0156     ,; // X6_DESC1 :: "que seja enviado para cobranca no CAP." 
				STR0156		,; // X6_DSCSPA1
				STR0156		,; // X6_DSCENG1
				""		,; // X6_DESC2 :: "comparacao com o conteudo do parametro MV_JURTIPO."
				""		,; // X6_DSCSPA2
				""		,; // X6_DSCENG2
				"0"	,; // X6_CONTEUD
				""	,; // X6_CONTSPA
				""	,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"		}	) // X6_PYME
				
	ProcRegua(Len(aSX6))
	
	dbSelectArea("SX6")
	
	SX6->(dbSetOrder(1))
	
	For nI := 1 to Len(aSX6)
	
		IncProc()
		
		If !SX6->(dbSeek(aSX6[nI][1] + aSX6[nI][2])) 
			
			cRet += STR0038 + aSX6[nI][2] + CRLF //"- Inclusใo do parโmetro : "
			RecLock("SX6",.T.)
			
			For nX := 1 to Len(aEstru)
			
				SX6->&(aEstru[nX]) := aSX6[nI][nX]
			Next nX
			
			dbCommit()
			MsUnlock()
			
		EndIf
		
	Next nI
	
	If !Empty(cRet)
		
		cRet := Replicate("-",nTamDiv) + CRLF + STR0039 + CRLF + cRet //"AJUSTES NO SX6 : "
		
	EndIf

Return cRet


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
ฑฑบPrograma  ณRetTamCmp  บAutor  ณVendas Clientes       บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para retornar o tamanho padrao de um determinado campo  บฑฑ
ฑฑบ          ณpesquisando o seu tamanho na tabela de grupo de campos.        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function RetTamCmp(cGrupo,cCampo,nTamPad)

	Local aAreaSXG		:= SXG->(GetArea())
	Local nTam			:= 0

	Default nTamPad	:= TamSX3(cCampo)[1]

	If Empty(cGrupo) .OR. Empty(cCampo) .OR. Empty(nTamPad)

		Return nTam
	EndIf

	dbSelectArea("SXG")

	SXG->(dbSetOrder(1))

	If SXG->(dbSeek(cGrupo))

		If SXG->XG_SIZE < nTamPad

			nTam := nTamPad
		Else
		
			nTam := SXG->XG_SIZE
		EndIf
	Else

		nTam := nTamPad
	EndIf

	RestArea(aAreaSXG)

Return nTam        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAjSX2  บAutor  ณVendas Clientes       บ Data ณ  10/02/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes no SX2                   บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAjSX2()

	Local cRet      := ""
	Local aEstru    := {}
	Local aSX2      := {}
	Local cPath     := ""
	Local nI        := 0
	Local nX        := 0
	Local cAlias    := ""
	Local cEmp      := ""
	Local aModSE1   := {}   

	aEstru	:= {	"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG",;
				"X2_DELET","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO"}

	dbSelectArea("SX2")
	SX2->(dbSetOrder(1))

	// Identifica o Modo de Compartilhamento da tabela SE1 para criar como parโmetro a MEQ
	aModSE1 := GetAdvFVal( "SX2", { "X2_MODO", "X2_MODOUN", "X2_MODOEMP" }, "SE1", 1, { "E", "E", "E" } )

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria็ใo de tabelas ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aAdd(aSX2,{	"MEQ"			,; // X2_CHAVE
				""				,; // X2_PATH
				"ME1"+cEmpAnt			,; // X2_ARQUIVO
				STR0126	,; // X2_NOME //"Tํtulos Recebidos/Enviados"
				""				,; // X2_NOMESPA
				""				,; // X2_NOMEENG
				0				,; // X2_DELET
				aModSE1[1]		,; // X2_MODO
				aModSE1[2]		,; // X2_MODOUN
				aModSE1[3]		,; // X2_MODOEMP
				"N"				,; // X2_TTS
				""				,; // X2_ROTINA
				"S"				,; // X2_PYME
				"MEQ_FILIAL+MEQ_PREFIX+MEQ_NUM+MEQ_PARCEL+MEQ_TIPO+MEQ_SEQTIT+DtoS(MEQ_DTINC)"}) 	   // "X2_UNICO"

				

	ProcRegua(Len(aSX2))

	SX2->(dbSeek("SL1"))
	cPath := SX2->X2_PATH
	cEmp  := Substr(SX2->X2_ARQUIVO,4,5)

	For nI := 1 To Len(aSX2)
		IncProc()

		If !Empty(aSX2[nI][1])
			
			If !SX2->(dbSeek(aSX2[nI,1]))
				
				If !aSX2[nI,1] $ cAlias
					cAlias += aSX2[nI,1] + "/"
				EndIf
				
				cRet += STR0059 + aSX2[nI][1] + CRLF // "- Inclusใo da tabela : " 
				RecLock("SX2",.T.)
				
				For nX := 1 To Len(aSX2[nI])
					
					If FieldPos(aEstru[nX]) > 0
						
						FieldPut(FieldPos(aEstru[nX]),aSX2[nI,nX])
					EndIf
					
				Next nX
				
				SX2->X2_PATH    := cPath
				SX2->X2_ARQUIVO := aSX2[nI,1] + cEmp
				dbCommit()
				MsUnLock()
			Else
				
				//Caso a chave unica seja diferente, editar.
				If !( PadR(AllTrim(SX2->X2_UNICO),250) == PadR(AllTrim(aTail(aSX2[nI])),250) )
					aAdd(aAjUnico,aSX2[nI][1])
					cRet += STR0060 + aSX2[nI][1] + CRLF // "- Ajuste da chave ๚nica : " 
					RecLock("SX2",.F.)
					SX2->X2_UNICO := aTail(aSX2[nI])
					MsUnlock()
				EndIf		
				
			EndIf
			
		EndIf
		
	Next nI

	If !Empty(cRet)
		cRet := Replicate("-",nTamDiv) + CRLF + STR0061 + CRLF + cRet // "AJUSTES NO SX2 : "
	EndIf

Return cRet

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
	Local cAlias    := ""
	Local cSeq      := ""
	Local aHelpPor  := {}
	Local aHelpEng  := {}
	Local aHelpSpa  := {}  
	Local nTamFil   := RetTamCmp("033","E1_FILIAL")

	aEstru := {	"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA",;
				"X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO",;
				"X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT",;
				"X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME","X3_CHKSQL" }
		

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSL1 - Orcamento  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aAdd(aSX3,{	"SL1"			,; // X3_ARQUIVO 
				"01"				,; // X3_ORDEM
				"L1_USRST"		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				006				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0109		,; // X3_TITULO :: "Usr Analise"
				STR0109		,; // X3_TITSPA
				STR0109		,; // X3_TITENG
				STR0042			,; // X3_DESCRIC :: "Usr Alt Status Analise"
				STR0042			,; // X3_DESCSPA 
				STR0042			,; // X3_DESCENG
				""  				,; // X3_PICTURE
				"Vazio() .Or. UsrExist(M-> L1_USRST)"	,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				""				,; // X3_CBOX
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}	 ) // X3_CHKSQL

	aAdd(aSX3,{	"SL1"			,; // X3_ARQUIVO
				"01"				,; // X3_ORDEM
				"L1_DTST"			,; // X3_CAMPO
				"D"				,; // X3_TIPO
				008				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0110		,; // X3_TITULO :: "Dt Analise"
				STR0110		,; // X3_TITSPA
				STR0110		,; // X3_TITENG
				STR0043			,;  // X3_DESCRIC :: "Data Alt Status Analise"
				STR0043			,; // X3_DESCSPA
				STR0043			,; // X3_DESCENG
				""  				,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				""				,; // X3_CBOX
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""		} 		)  // X3_CHKSQL

	aAdd(aSX3,{	"SL1"			,; // X3_ARQUIVO
				"01"				,; // X3_ORDEM
				"L1_HRST"			,; // X3_CAMPO
				"C"				,; // X3_TIPO
				006				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0111		,; // X3_TITULO :: "Hr Analise"
				STR0111		,; // X3_TITSPA
				STR0111		,; // X3_TITENG
				STR0044			,; // X3_DESCRIC :: "Hora Alt Status Analise"
				STR0044			,; // X3_DESCSPA
				STR0044			,; // X3_DESCENG
				"@R 99:99:99"		,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				""				,; // X3_CBOX
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""	  }		    )  // X3_CHKSQL

	aAdd(aSX3,{	"SL1"			,; // X3_ARQUIVO
				"01"				,; // X3_ORDEM
				"L1_IFSANST"		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				001				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0112	,; // X3_TITULO :: "Stat Analise"
				STR0112	,; // X3_TITSPA
				STR0112	,; // X3_TITENG
				STR0045			,; // X3_DESCRIC :: "Status Analise Credito" 
				STR0045			,; // X3_DESCSPA
				STR0045			,; // X3_DESCENG
				""  				,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				STR0160 			,; // X3_CBOX :: "1=Aprovado;0=Negado;2=Mesa de Cr้dito;9=Sem anแlise de cr้dito/Offline"      
				STR0160 			,; // X3_CBOXSPA
				STR0160 			,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL

	aAdd(aSX3,{	"SL1"			,; // X3_ARQUIVO
				"01"				,; // X3_ORDEM
				"L1_IFSCDM1"		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				006				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0113			,; // X3_TITULO :: "Cod Mens 1" 
				STR0113			,; // X3_TITSPA
				STR0113			,; // X3_TITENG
				STR0114			,; // X3_DESCRIC :: "Codigo da Mensagem do FS"  
				STR0114			,; // X3_DESCSPA
				STR0114			,; // X3_DESCENG
				""  				,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_NAOUSADO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 			,; // X3_CBOX :: 
				""			,; // X3_CBOXSPA
				""			,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL


	aAdd(aSX3,{	"SL1"			,; // X3_ARQUIVO
				"01"				,; // X3_ORDEM
				"L1_IFSCDM2"		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				006				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0117	,; // X3_TITULO :: "Cod Mens 2" 
				STR0117	,; // X3_TITSPA
				STR0117	,; // X3_TITENG
				STR0118			,; // X3_DESCRIC :: "Codigo da Mensagem do FS"  
				STR0118			,; // X3_DESCSPA
				STR0118			,; // X3_DESCENG
				""  		,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_NAOUSADO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 			,; // X3_CBOX :: 
				""			,; // X3_CBOXSPA
				""			,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL


	aAdd(aSX3,{	"SL1"			,; // X3_ARQUIVO
				"01"				,; // X3_ORDEM
				"L1_IFSMSG1"		,; // X3_CAMPO
				"M"				,; // X3_TIPO
				255				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0115	,; // X3_TITULO :: "Mensagem 1" 
				STR0115	,; // X3_TITSPA
				STR0115	,; // X3_TITENG
				STR0116			,; // X3_DESCRIC :: "Mensagem de Retorno do FS"  
				STR0116			,; // X3_DESCSPA
				STR0116			,; // X3_DESCENG
				""  				,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_NAOUSADO 	,; // X3_USADO
				"IF(!INCLUI,MSMM(SL1->L1_IFSCDM1, 255),'')"	,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"V"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 			,; // X3_CBOX :: 
				""			,; // X3_CBOXSPA
				""			,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL

	aAdd(aSX3,{	"SL1"			,; // X3_ARQUIVO
				"01"			,; // X3_ORDEM
				"L1_IFSMSG2"	,; // X3_CAMPO
				"M"				,; // X3_TIPO
				255				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0119			,; // X3_TITULO :: "Msg Analise" 
				STR0119			,; // X3_TITSPA
				STR0119			,; // X3_TITENG
				STR0120			,; // X3_DESCRIC :: "Msg Analise Crd Financial"  
				STR0120			,; // X3_DESCSPA
				STR0120			,; // X3_DESCENG
				"@!"  				,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				"IF(!INCLUI,MSMM(SL1->L1_IFSCDM2, 255),'')"	,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"V"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 			,; // X3_CBOX :: 
				""			,; // X3_CBOXSPA
				""			,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSLQ - Orcamento  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aAdd(aSX3,{	"SLQ"			,; // X3_ARQUIVO 
				"01"				,; // X3_ORDEM
				"LQ_USRST"		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				006				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0109		,; // X3_TITULO :: "Usr Analise"
				STR0109		,; // X3_TITSPA
				STR0109		,; // X3_TITENG
				STR0042			,; // X3_DESCRIC :: "Usr Alt Status Analise"
				STR0042			,; // X3_DESCSPA 
				STR0042			,; // X3_DESCENG
				""  				,; // X3_PICTURE
				"Vazio() .Or. UsrExist(M-> LQ_USRST)"	,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				""				,; // X3_CBOX
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}	 ) // X3_CHKSQL

	aAdd(aSX3,{	"SLQ"			,; // X3_ARQUIVO
				"01"				,; // X3_ORDEM
				"LQ_DTST"			,; // X3_CAMPO
				"D"				,; // X3_TIPO
				008				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0110		,; // X3_TITULO :: "Dt Analise"
				STR0110		,; // X3_TITSPA
				STR0110		,; // X3_TITENG
				STR0043			,;  // X3_DESCRIC :: "Data Alt Status Analise"
				STR0043			,; // X3_DESCSPA
				STR0043			,; // X3_DESCENG
				""  				,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				""				,; // X3_CBOX
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""		} 		)  // X3_CHKSQL

	aAdd(aSX3,{	"SLQ"			,; // X3_ARQUIVO
				"01"				,; // X3_ORDEM
				"LQ_HRST"			,; // X3_CAMPO
				"C"				,; // X3_TIPO
				006				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0111		,; // X3_TITULO :: "Hr Analise"
				STR0111		,; // X3_TITSPA
				STR0111		,; // X3_TITENG
				STR0044			,; // X3_DESCRIC :: "Hora Alt Status Analise"
				STR0044			,; // X3_DESCSPA
				STR0044			,; // X3_DESCENG
				"@R 99:99:99"		,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				""				,; // X3_CBOX
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""	  }		    )  // X3_CHKSQL

	aAdd(aSX3,{	"SLQ"			,; // X3_ARQUIVO
				"01"				,; // X3_ORDEM
				"LQ_IFSANST"		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				001				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0112	,; // X3_TITULO :: "Stat Analise"
				STR0112	,; // X3_TITSPA
				STR0112	,; // X3_TITENG
				STR0045			,; // X3_DESCRIC :: "Status Analise Credito" 
				STR0045			,; // X3_DESCSPA
				STR0045			,; // X3_DESCENG
				""  				,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				STR0160 			,; // X3_CBOX //" "1=Aprovado;0=Negado;2=Mesa de Cr้dito;9=Sem anแlise de cr้dito/Offline" 
				STR0160				,; // X3_CBOXSPA
				STR0160 			,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL

	aAdd(aSX3,{	"SLQ"			,; // X3_ARQUIVO
				"01"				,; // X3_ORDEM
				"LQ_IFSCDM1"		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				006				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0113	,; // X3_TITULO :: "Cod Mens 1" 
				STR0113	,; // X3_TITSPA
				STR0113	,; // X3_TITENG
				STR0114			,; // X3_DESCRIC :: "Codigo da Mensagem do FS"  
				STR0114			,; // X3_DESCSPA
				STR0114			,; // X3_DESCENG
				""  				,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_NAOUSADO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 			,; // X3_CBOX :: 
				""			,; // X3_CBOXSPA
				""			,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL


	aAdd(aSX3,{	"SLQ"			,; // X3_ARQUIVO
				"01"				,; // X3_ORDEM
				"LQ_IFSCDM2"		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				006				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0117	,; // X3_TITULO :: "Cod Mens 2" 
				STR0117	,; // X3_TITSPA
				STR0117	,; // X3_TITENG
				STR0118			,; // X3_DESCRIC :: "Codigo da Mensagem do FS"  
				STR0118			,; // X3_DESCSPA
				STR0118			,; // X3_DESCENG
				""  		,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_NAOUSADO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 			,; // X3_CBOX :: 
				""			,; // X3_CBOXSPA
				""			,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL


	aAdd(aSX3,{	"SLQ"			,; // X3_ARQUIVO
				"01"				,; // X3_ORDEM
				"LQ_IFSMSG1"		,; // X3_CAMPO
				"M"				,; // X3_TIPO
				255				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0115	,; // X3_TITULO :: "Mensagem 1" 
				STR0115	,; // X3_TITSPA
				STR0115	,; // X3_TITENG
				STR0116			,; // X3_DESCRIC :: "Mensagem de Retorno do FS"  
				STR0116			,; // X3_DESCSPA
				STR0116			,; // X3_DESCENG
				""  				,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_NAOUSADO 	,; // X3_USADO
				"IF(!INCLUI,MSMM(SL1->L1_IFSCDM1, 255),'')"	,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"V"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 			,; // X3_CBOX :: 
				""			,; // X3_CBOXSPA
				""			,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL

	aAdd(aSX3,{	"SLQ"			,; // X3_ARQUIVO
				"01"				,; // X3_ORDEM
				"LQ_IFSMSG2"		,; // X3_CAMPO
				"M"				,; // X3_TIPO
				255				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0119	,; // X3_TITULO :: "Msg Analise" 
				STR0119	,; // X3_TITSPA
				STR0119	,; // X3_TITENG
				STR0120			,; // X3_DESCRIC :: "Msg Analise Crd Financial"  
				STR0120			,; // X3_DESCSPA
				STR0120			,; // X3_DESCENG
				""  				,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				"IF(!INCLUI,MSMM(SL1->L1_IFSCDM2, 255),'')"	,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"V"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 			,; // X3_CBOX :: 
				""			,; // X3_CBOXSPA
				""			,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMEQ - Tํtulos Recebidos/Enviados  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aAdd(aSX3,{	"MEQ"			,; // X3_ARQUIVO
				"01"				,; // X3_ORDEM
				"MEQ_FILIAL"		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				nTamFil			,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0069			,; // X3_TITULO :: "Filial"
				STR0069			,; // X3_TITSPA
				STR0069			,; // X3_TITENG
				STR0070			,; // X3_DESCRIC :: "Filial do Sistema" 
				STR0070			,; // X3_DESCSPA
				STR0070			,; // X3_DESCENG
				"@!" 			,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_NAOUSADO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 				,; // X3_CBOX 
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				"033"			,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL
				
	aAdd(aSX3,{	"MEQ"			,; // X3_ARQUIVO
				"02"				,; // X3_ORDEM
				"MEQ_PREFIX"		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				003				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0071		,; // X3_TITULO :: "Prefixo"	
				STR0071			,; // X3_TITSPA
				STR0071			,; // X3_TITENG
				STR0072		,; // X3_DESCRIC :: "Prefixo do Tํtulo"
				STR0072		,; // X3_DESCSPA
				STR0072		,; // X3_DESCENG
				"@!"  				,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 				,; // X3_CBOX 
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL
				
	aAdd(aSX3,{	"MEQ"			,; // X3_ARQUIVO
				"03"				,; // X3_ORDEM
				"MEQ_NUM"			,; // X3_CAMPO
				"C"				,; // X3_TIPO
				009				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0073		,; // X3_TITULO :: "No. Titulo"
				STR0073		,; // X3_TITSPA
				STR0073		,; // X3_TITENG
				STR0074			,; // X3_DESCRIC :: "N๚mero do Tํtulo" 
				STR0074			,; // X3_DESCSPA
				STR0074			,; // X3_DESCENG
				"@!" 			,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 				,; // X3_CBOX 
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				"018"			,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL
				
	aAdd(aSX3,{	"MEQ"			,; // X3_ARQUIVO
				"04"				,; // X3_ORDEM
				"MEQ_PARCEL"			,; // X3_CAMPO
				"C"				,; // X3_TIPO
				001				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0075		,; // X3_TITULO :: "Par Titulo"
				STR0075		,; // X3_TITSPA
				STR0075		,; // X3_TITENG
				STR0076		,; // X3_DESCRIC :: "Parcela do Tํtulo" 
				STR0076		,; // X3_DESCSPA
				STR0076		,; // X3_DESCENG
				"@!" 			,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 				,; // X3_CBOX 
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				"011"			,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL			
				
	aAdd(aSX3,{	"MEQ"			,; // X3_ARQUIVO
				"05"				,; // X3_ORDEM
				"MEQ_TIPO"		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				003				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0077		,; // X3_TITULO :: "Tipo Titulo"
				STR0077		,; // X3_TITSPA
				STR0077		,; // X3_TITENG
				STR0078		,; // X3_DESCRIC  :: "Tipo do Tํtulo" 
				STR0078		,; // X3_DESCSPA
				STR0078		,; // X3_DESCENG
				"@!" 			,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 				,; // X3_CBOX 
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""			,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL				
				
	aAdd(aSX3,{	"MEQ"			,; // X3_ARQUIVO
				"06"				,; // X3_ORDEM
				"MEQ_SEQTIT"		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				012				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0079		,; // X3_TITULO :: "Sequencia" 
				STR0079		,; // X3_TITSPA
				STR0079		,; // X3_TITENG
				STR0080		,; // X3_DESCRIC :: "Sequencia do Tํtulo"
				STR0080		,; // X3_DESCSPA
				STR0080		,; // X3_DESCENG
				"@!" 			,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 				,; // X3_CBOX 
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL	


	aAdd(aSX3,{	"MEQ"			,; // X3_ARQUIVO
				"07"				,; // X3_ORDEM
				"MEQ_DTINC"		,; // X3_CAMPO
				"D"				,; // X3_TIPO
				008				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0081		,; // X3_TITULO :: "Dt Inclusao"
				STR0081		,; // X3_TITSPA
				STR0081		,; // X3_TITENG
				STR0082		,; // X3_DESCRIC :: "Data da Inclusใo" 
				STR0082		,; // X3_DESCSPA
				STR0082,; // X3_DESCENG
				"" 			,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 				,; // X3_CBOX 
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL

	aAdd(aSX3,{	"MEQ"			,; // X3_ARQUIVO
				"08"				,; // X3_ORDEM
				"MEQ_OPERAC"		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				001				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0083		,; // X3_TITULO :: Opera็ใo
				STR0083		,; // X3_TITSPA
				STR0083		,; // X3_TITENG
				STR0083		,; // X3_DESCRIC :: Opera็ใo
				STR0083		,; // X3_DESCSPA
				STR0083		,; // X3_DESCENG
				"@!" 			,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				STR0084 				,; // X3_CBOX :: "1=Enviar Tํtulo CAP; 2=Receber Tํtulo CAP; 3=Cancelar Recebimento CAP"
				STR0084				,; // X3_CBOXSPA
				STR0084				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL

	aAdd(aSX3,{	"MEQ"			,; // X3_ARQUIVO
				"09"				,; // X3_ORDEM
				"MEQ_HRINC"		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				006				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0085		,; // X3_TITULO :: "Hr Inclusao"
				STR0085		,; // X3_TITSPA
				STR0085		,; // X3_TITENG
				STR0085		,; // X3_DESCRIC :: "Hora Inclusใo"
				STR0085		,; // X3_DESCSPA
				STR0085		,; // X3_DESCENG
				"@R 99:99:99" 		,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 				,; // X3_CBOX 
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL
				
	aAdd(aSX3,{	"MEQ"			,; // X3_ARQUIVO
				"10"				,; // X3_ORDEM
				"MEQ_DTENV"		,; // X3_CAMPO
				"D"				,; // X3_TIPO
				008				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0086		,; // X3_TITULO :: "Data Envio"
				STR0086		,; // X3_TITSPA
				STR0086		,; // X3_TITENG
				STR0087		,; // X3_DESCRIC :: "Data do Envio" 
				STR0087		,; // X3_DESCSPA
				STR0087		,; // X3_DESCENG
				""		 		,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 				,; // X3_CBOX 
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL
				
	aAdd(aSX3, {"MEQ"			,; // X3_ARQUIVO
				"11"				,; // X3_ORDEM
				"MEQ_SEQ   "		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				002				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0088		,; // X3_TITULO :: "Seq Mov Tit"
				STR0088		,; // X3_TITSPA
				STR0088		,; // X3_TITENG
				STR0089		,; // X3_DESCRIC :: "Sequ๊ncia Mov. do Tํtulo" 
				STR0089		,; // X3_DESCSPA
				STR0089		,; // X3_DESCENG
				"@R 99"		 		,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 				,; // X3_CBOX 
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL

	aAdd(aSX3,{	"MEQ"			,; // X3_ARQUIVO
				"12"				,; // X3_ORDEM
				"MEQ_TIPODO"		,; // X3_CAMPO
				"C"				,; // X3_TIPO
				002				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0090		,; // X3_TITULO :: "Tipo Mov Tit"
				STR0090		,; // X3_TITSPA
				STR0090		,; // X3_TITENG
				STR0091		,; // X3_DESCRIC :: "Tipo Movimenta็ใo Tํtulo"
				STR0091		,; // X3_DESCSPA
				STR0091		,; // X3_DESCENG
				"@!"		 		,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 				,; // X3_CBOX 
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL

	aAdd(aSX3,{	"MEQ"			,; // X3_ARQUIVO
				"13"				,; // X3_ORDEM
				"MEQ_SALDO"		,; // X3_CAMPO
				"N"				,; // X3_TIPO
				016				,; // X3_TAMANHO
				02				,; // X3_DECIMAL
				STR0092		,; // X3_TITULO :: "Saldo"
				STR0092		,; // X3_TITSPA
				STR0092		,; // X3_TITENG
				STR0093		,; // X3_DESCRIC :: "Saldo do Tํtulo"
				STR0093		,; // X3_DESCSPA
				STR0093		,; // X3_DESCENG
				"@E 9,999,999,999,999.99" ,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER_NUMERICO	,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 				,; // X3_CBOX 
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL

	aAdd(aSX3,{	"MEQ"			,; // X3_ARQUIVO
				"14"				,; // X3_ORDEM
				"MEQ_DTUTPR"		,; // X3_CAMPO
				"D"				,; // X3_TIPO
				008				,; // X3_TAMANHO
				00				,; // X3_DECIMAL
				STR0094		,; // X3_TITULO :: "Ultm Envio"
				STR0094		,; // X3_TITSPA
				STR0094		,; // X3_TITENG
				STR0095		,; // X3_DESCRIC :: "Data Ultimo Envio ao CAP"
				STR0095		,; // X3_DESCSPA
				STR0095		,; // X3_DESCENG
				"" ,; // X3_PICTURE
				""				,; // X3_VALID
				X3_USADO_EMUSO 	,; // X3_USADO
				""				,; // X3_RELACAO
				""				,; // X3_F3
				1				,; // X3_NIVEL
				X3_RESER			,; // X3_RESERV
				""				,; // X3_CHECK
				""				,; // X3_TRIGGER
				"S"				,; // X3_PROPRI
				"N"				,; // X3_BROWSE
				"V"				,; // X3_VISUAL
				"R"				,; // X3_CONTEXT
				""				,; // X3_OBRIGAT
				""				,; // X3_VLDUSER
				"" 				,; // X3_CBOX 
				""				,; // X3_CBOXSPA
				""				,; // X3_CBOXENG
				""				,; // X3_PICTVAR
				""				,; // X3_WHEN
				""				,; // X3_INIBRW
				""				,; // X3_GRPSXG
				""				,; // X3_FOLDER
				"S"				,; // X3_PYME
				""			}    ) // X3_CHKSQL



				
	//Help de campos
	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0047 ) // "C๓digo do usuแrio que realizou manualmente a altera็ใo do status do or็amento enviado para a mesa de cr้dito."
	PutHelp("PL1_USRST"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
	PutHelp("PLQ_USRST"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0048 ) // "Data da altera็ใo manual da altera็ใo do status do or็amento enviado para a mesa de cr้dito."
	PutHelp("PL1_DTST"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
	PutHelp("PLQ_DTST"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0049 ) // "Hora da altera็ใo manual da altera็ใo do status do or็amento enviado para a mesa de cr้dito."
	PutHelp("PL1_HRST"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
	PutHelp("PLQ_HRST"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0050 ) // "Status do Or็amento enviado para anแlise de Cr้dito."
	PutHelp("PL1_IFSANST"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
	PutHelp("PLQ_IFSANST"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0096 ) // "Informar o Prefixo do tํtulo a ser enviado para o CAP."
	PutHelp("PMEQ_PREFIX"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0097 ) // "Informar o n๚mero do tํtulo a ser enviado para o CAP."
	PutHelp("PMEQ_NUM"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0098 ) // "Informar o n๚mero da parcela a ser enviada para o CAP."
	PutHelp("PMEQ_PARCEL"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0099 ) // "Informar o tipo do tํtulo a ser enviado para o CAP.""
	PutHelp("PMEQ_TIPO"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0100 ) // "Informar o n๚mero da sequ๊ncia da opera็ใo."
	PutHelp("PMEQ_SEQTIT"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0101 ) // "Informar a data de inclusใo do registro."
	PutHelp("PMEQ_DTINC"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0102 ) // "Informar a opera็ใo a ser realizado no Job de Integra็ใo."
	PutHelp("PMEQ_OPERAC"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0103 ) // "Informar a Hora de inclusใo do registro."
	PutHelp("PMEQ_HRINC"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0104 ) // "Informar a data de envio do registro para integra็ใo FS/CAP."
	PutHelp("PMEQ_DTENV"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0105 ) // "Informa a sequ๊ncia da baixa/estorno do tํtulo (E5_SEQ)."
	PutHelp("PMEQ_SEQ"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0106 ) // "Informa o tipo da movimenta็ใo do tํtulo (E5_TIPODOC)."
	PutHelp("PMEQ_TIPODO"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0107 ) // "Informa o saldo do tํtulo enviado para o CAP. Utilizado como um dos crit้ios de sele็ใo dos tํtulos a serem enviadas as baixas/estornos."
	PutHelp("PMEQ_SALDO"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0108 ) // "Informa a data da baixa do ultimo registro enviado ao CAP. Utilizado como um dos crit้ios de sele็ใo dos tํtulos a serem enviadas as baixas/estornos."
	PutHelp("PMEQ_DTUTPR"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0121 ) // "Cont้m o c๓digo para o campo MEMO L1_IFSMSG1 e LQ_IFSMSG1"
	PutHelp("PL1_IFSCDM1"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
	PutHelp("PLQ_IFSCDM1"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0122 ) // "Cont้m o c๓digo para o campo MEMO L1_IFSMSG2 e LQ_IFSMSG2"
	PutHelp("PL1_IFSCDM2"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
	PutHelp("PLQ_IFSCDM2"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0123 ) // "Grava a mensagem do analista de cr้dito sobre a avalia็ใo realizada."
	PutHelp("PL1_IFSMSG1"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
	PutHelp("PLQ_IFSMSG1"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0124 ) // "Grava a mensagem amigแvel do analista de cr้dito para informa็ใo ao cliente."
	PutHelp("PL1_IFSMSG2"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
	PutHelp("PLQ_IFSMSG2"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp( STR0125 ) // "Filial do sistema, deve ter a mesma caracterํstica da SE1"
	PutHelp("PMEQ_FILIAL"	,aHelpPor,aHelpEng,aHelpSpa,.T.)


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
			
			If !SX3->(dbSeek(aSX3[nI,3]))
				
				cRet += STR0051 + aSX3[nI][3] + CRLF //"- Inclusใo do campo : "
				cAliasAtu	:= ""
				
				If !aSX3[nI,1] $ cAlias .AND. aScan(aArq,{|x| AllTrim(x) == AllTrim(aSX3[nI,1])}) == 0
					
					cAlias += aSX3[nI,1] + "/"
					aAdd(aArq,aSX3[nI,1])
				EndIf
				
				cSeq := ProxSX3(aSX3[nI][1],aSX3[nI][3])	//Sequencia da ordem
				RecLock("SX3",.T.)
				
				For nX := 1 To Len(aSX3[nI])
					
					If nX == 2	//Ordem
						
						FieldPut(FieldPos(aEstru[nX]),cSeq)
					
					Elseif SX3->(FieldPos(aEstru[nX])) > 0
						
						FieldPut(FieldPos(aEstru[nX]),aSX3[nI,nX])
					EndIf
				
				Next nX
				
				dbCommit()
				MsUnLock()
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

	//ฺฤฤฤฤฤฟ
	//ณMA8  ณ
	//ภฤฤฤฤฤู
	// INDICE, ORDEM, CHAVE, DESCRICAO, DESCSPA, DESCENG, PROPRI, F3, NICKNAME, SHOWPESQ
	aAdd(aSIX,{	"MA8"										,; // INDICE
				"4"											,; // ORDEM
				"MA8_FILIAL+MA8_TIPO+MA8_CODCLI+MA8_LOJA"			,; // CHAVE
				STR0053										,; // DESCRICAO ::  "St Emprego + Cliente + Loja"
				STR0053										,; // DESCSPA
				STR0053										,; // DESCENG
				"S"											,; // PROPRI
				""											,; // F3
				""											,; // NICKNAME
				"N"	}		) 								   // SHOWPESQ

	//ฺฤฤฤฤฤฟ
	//ณMEQ  ณ
	//ภฤฤฤฤฤู
	// INDICE, ORDEM, CHAVE, DESCRICAO, DESCSPA, DESCENG, PROPRI, F3, NICKNAME, SHOWPESQ
	aAdd(aSIX,{	"MEQ"										,; // INDICE
				"1"											,; // ORDEM
				"MEQ_FILIAL+MEQ_PREFIX+MEQ_NUM+MEQ_PARCEL+MEQ_TIPO+MEQ_SEQTIT+DtoS(MEQ_DTINC)"			,; // CHAVE
				STR0127		,; // DESCRICAO //"Prefixo + Numero + Parcela + Tipo + Sequencia + Dt Inclusao"
				STR0127		,; // DESCSPA "Prefixo + Numero + Parcela + Tipo + Sequencia + Dt Inclusao"
				STR0127		,; // DESCENG "Prefixo + Numero + Parcela + Tipo + Sequencia + Dt Inclusao"
				"S"											,; // PROPRI
				""											,; // F3
				""											,; // NICKNAME
				"S"	}		) 								   // SHOWPESQ 

	aAdd(aSIX,{	"MEQ"										,; // INDICE
				"2"											,; // ORDEM
				"MEQ_FILIAL+MEQ_PREFIX+MEQ_NUM+MEQ_PARCEL+MEQ_TIPO+MEQ_OPERAC+MEQ_SEQ+MEQ_TIPODO"		,; // CHAVE
				STR0128		,; // DESCRICAO"Prefixo + Numero + Parcela + Tipo + Operacao + Seq Tit + Tipo Mov"
				STR0128		,; // DESCSPA "Prefixo + Numero + Parcela + Tipo + Operacao + Seq Tit + Tipo Mov"
				STR0128		,; // DESCENG "Prefixo + Numero + Parcela + Tipo + Operacao + Seq Tit + Tipo Mov"
				"S"											,; // PROPRI
				""											,; // F3
				""											,; // NICKNAME
				"S"	}		) 								   // SHOWPESQ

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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ ProxSX3  ณ Autor ณ                       ณ Data ณ 23/05/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Retorna a pr๓xima ordem disponivel no SX3 para o ALIAS     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProxSX3(cAlias,cCpo)
	Local aArea         := GetArea()
	Local aAreaSX3      := SX3->(GetArea())
	Local nOrdem        := 0
	Local nPosOrdem     := 0

	Static aOrdem       := {}

	Default cCpo        := ""

	If !Empty(cCpo)

		SX3->(DbSetOrder(2))

		If SX3->(MsSeek(cCpo))

			nOrdem := Val(RetAsc(SX3->X3_ORDEM,3,.F.))
		EndIf
		
	EndIf

	If Empty(cCpo) .OR. nOrdem == 0

		If (nPosOrdem := aScan(aOrdem, {|aLinha| aLinha[1] == cAlias})) == 0
		
			SX3->(dbSetOrder(1))
			SX3->(MsSeek(cAlias))
			
			While !SX3->(Eof()) .AND. SX3->X3_ARQUIVO == cAlias
				
				nOrdem++
				SX3->(dbSkip())
			EndDo
			
			nOrdem++
			aAdd(aOrdem,{cAlias,nOrdem})
		Else
		
			aOrdem[nPosOrdem][2]++
			nOrdem := aOrdem[nPosOrdem][2]
		EndIf
		
	EndIf

	RestArea(aAreaSX3)
	RestArea(aArea)

Return RetAsc(Str(nOrdem),2,.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetProxInd บAutor  ณVendas Clientes       บ Data ณ  10/02/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para retornar o proximo indice (ordem) disponivel em    บฑฑ
ฑฑบ          ณuma determinada tabela.                                        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function RetProxInd(cAlias)

	Local aArea     := SIX->(GetArea())
	Local cOrdem    := "1"
	Local aOrdEx    := {}	//Array contendo as ordens existentes
	Local nTam      := 0

	If Empty(cAlias)
		Return cOrdem
	EndIf

	dbSelectArea("SIX")

	SIX->(dbSetOrder(1))
	SIX->(dbSeek(cAlias))
	nTam := Len(SIX->ORDEM)

	While !SIX->(Eof()) .AND. AllTrim(SIX->INDICE) == AllTrim(cAlias)

		aAdd(aOrdEx,SIX->ORDEM)
		SIX->(dbSkip())
	EndDo

	If Len(aOrdEx) <> 0

		aSort(aOrdEx,,,{|x,y| x < y}) //Ordem crescente
		cOrdem := Soma1(aTail(aOrdEx),nTam)
	EndIf

	RestArea(aArea)

Return cOrdem    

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

//