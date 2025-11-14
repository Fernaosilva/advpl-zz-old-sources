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

Static cRotina		:= "UpdLo167"
Static nTamDiv		:= 125

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ UpdLo167  บAutor  ณVendas Clientes       บ Data ณ  29/08/2016 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para ajuste de Dicionarios.                             บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLOJA                                                       บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function UpdLo167()

	Local lRet      := .T.
	Local aArq      := {}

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

	Processa({|| ProcAtua( @aArq )},cRotina,STR0002,.F.) //"Processando ajustes..."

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

Static Function ProcAtua( aArq )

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
	Local nInd 	:= 0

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
		
		IncProc("AJUSTES NO SX1: ")
		cLOG += FSAtuSX1()
		
		IncProc(STR0058) // "Ajustando o SX2"
		cLOG += ProcAjSX2()
		
		IncProc(STR0018)  //"Ajustando o SX3"
		cLOG += ProcAjSX3( @aArq )
		
		IncProc(STR0057) //"AJUSTES NO SIX: "
		cLOG += UpdSIX()
		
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

	aEstru	:= {	"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG",;
				"X2_DELET","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO"}

	dbSelectArea("SX2")
	SX2->(DbSetOrder(1))	
	SX2->(dbSeek("SL1"))
	cPath := SX2->X2_PATH
	cEmp  := Substr(SX2->X2_ARQUIVO,4,5) 

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria็ใo de tabelas ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aAdd(aSX2,{	"MH5"		 					,; // X2_CHAVE
				""			 					,; // X2_PATH
				"MH5"+cEmp						,; // X2_ARQUIVO
				"Movimento Documento Eletr๔nico",; // X2_NOME //"Tํtulos Recebidos/Enviados"
				""								,; // X2_NOMESPA
				""								,; // X2_NOMEENG
				0								,; // X2_DELET
				"E"								,; // X2_MODO
				"E"								,; // X2_MODOUN
				"E"								,; // X2_MODOEMP
				"N"								,; // X2_TTS
				""								,; // X2_ROTINA
				"S"								,; // X2_PYME
				"MH5_FILIAL+DtoS(MH5_DTMOV)+MH5_PDV+MH5_SERIE+MH5_TIPDOC"}) // "X2_UNICO"

				

	ProcRegua(Len(aSX2))
	
	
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
Local aHelpPor  := {}
Local aHelpEng  := {}
Local aHelpSpa  := {}  
Local cOrdem	:= "00"
Local lAppend 	:= .T.

aEstru := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"  }


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Obtendo valores para USADO e RESERV           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX3->( dbSetOrder(2) )
SX3->( dbSeek( "A1_COD" ) )
cUsadoKey	:= SX3->X3_USADO
cReservKey	:= SX3->X3_RESERV

SX3->( dbSeek( "A1_NOME" ) )
cUsadoObr	:= SX3->X3_USADO
cReservObr	:= SX3->X3_RESERV

SX3->( dbSeek( "A1_INSCRM" ) )
cUsadoOpc	:= SX3->X3_USADO
cReservOpc	:= SX3->X3_RESERV

SX3->( dbSeek( "A1_FILIAL" ) )
cUsadoNao	:= SX3->X3_USADO
cReservNao	:= SX3->X3_RESERV


DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("MH5"))
While SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MH5"
    cOrdem  := SX3->X3_ORDEM
    SX3->(DbSkip())
End  

cOrdem  := Soma1(cOrdem)

//
// Campos Tabela MH5
//
aAdd( aSX3, { ;
    'MH5'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'MH5_FILIAL'                                                         		, ; //X3_CAMPO
    'C'                                                                     	, ; //X3_TIPO
    FWGETTAMFILIAL	                                                       		, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    "Filial"	                                                             	, ; //X3_TITULO
    "Filial" 		                                                          	, ; //X3_TITSPA 
    "Filial"		                                                           	, ; //X3_TITENG
    "Filial"                					                                , ; //X3_DESCRIC
    "Filial"        					                                        , ; //X3_DESCSPA
    "Filial"					                                                , ; //X3_DESCENG
    ''     	                                                                	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	cUsadoNao  																	, ;	//X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    cReservNao 			                                                		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    'S'	                                                                     	, ; //X3_PROPRI
    'S'                                                                     	, ; //X3_BROWSE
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
    ''                                                                      	} ) //X3_PYME

cOrdem  := Soma1(cOrdem)
aAdd( aSX3, { ;
    'MH5'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'MH5_DTMOV'                                                         		, ; //X3_CAMPO
    'D'                                                                     	, ; //X3_TIPO
    8				                                                       		, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    "Data Movto."                                                           	, ; //X3_TITULO
    "Data Movto."	                                                        	, ; //X3_TITSPA 
    "Data Movto."                                                           	, ; //X3_TITENG
    "Data do Movto."           					                                , ; //X3_DESCRIC
    "Data do Movto."   					                                        , ; //X3_DESCSPA
    "Data do Movto."			                                                , ; //X3_DESCENG
    ''     	                                                                	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	cUsadoKey  																	, ;	//X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    cReservKey 			                                                		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    'S'	                                                                     	, ; //X3_PROPRI
    'S'                                                                     	, ; //X3_BROWSE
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
    ''                                                                      	} ) //X3_PYME
    
cOrdem  := Soma1(cOrdem)
aAdd( aSX3, { ;
    'MH5'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'MH5_PDV'	                                                         		, ; //X3_CAMPO
    'C'                                                                     	, ; //X3_TIPO
    TamSX3("LG_PDV")[1]                                                    		, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    "N๚mero PDV"                	                                           	, ; //X3_TITULO
    "N๚mero PDV"	    	                                                   	, ; //X3_TITSPA 
    "N๚mero PDV"            	                                              	, ; //X3_TITENG
    "N๚mero do PDV"           					                                , ; //X3_DESCRIC
    "N๚mero do PDV"   					                                        , ; //X3_DESCSPA
    "N๚mero do PDV"				                                                , ; //X3_DESCENG
    ''     	                                                                	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	cUsadoKey  																	, ;	//X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    cReservKey 			                                                		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    'S'	                                                                     	, ; //X3_PROPRI
    'S'                                                                     	, ; //X3_BROWSE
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
    ''                                                                      	} ) //X3_PYME


cOrdem  := Soma1(cOrdem)
aAdd( aSX3, { ;
    'MH5'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'MH5_SERIE'	                                                         		, ; //X3_CAMPO
    'C'                                                                     	, ; //X3_TIPO
    TamSX3("LG_SERIE")[1]                                                  		, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    "S้rie"                	                                           			, ; //X3_TITULO
    "S้rie"	    	                                               			   	, ; //X3_TITSPA 
    "S้rie"            	                                           			   	, ; //X3_TITENG
    "S้rie"           					                    			        , ; //X3_DESCRIC
    "S้rie"   					                  			                    , ; //X3_DESCSPA
    "S้rie"		   					                                            , ; //X3_DESCENG
    ''     	                                                                	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	cUsadoKey  																	, ;	//X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    cReservKey 			                                                		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    'S'	                                                                     	, ; //X3_PROPRI
    'S'                                                                     	, ; //X3_BROWSE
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
    ''                                                                      	} ) //X3_PYME


cOrdem  := Soma1(cOrdem)
aAdd( aSX3, { ;
    'MH5'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'MH5_TIPDOC'	                                                       		, ; //X3_CAMPO
    'C'                                                                     	, ; //X3_TIPO
    1					                                                  		, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    "Tipo Docto."                	                          	    			, ; //X3_TITULO
    "Tipo Docto."	    	                                  				   	, ; //X3_TITSPA 
    "Tipo Docto."            	                               				   	, ; //X3_TITENG
    "Tipo de Docto."           				                   			        , ; //X3_DESCRIC
    "Tipo de Docto."   					           			                    , ; //X3_DESCSPA
    "Tipo de Docto."		   					                                , ; //X3_DESCENG
    ''     	                                                                	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	cUsadoKey  																	, ;	//X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    cReservKey 			                                                		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    'S'	                                                                     	, ; //X3_PROPRI
    'S'                                                                     	, ; //X3_BROWSE
    'A'                                                                     	, ; //X3_VISUAL
    'R'                                                                     	, ; //X3_CONTEXT
    ''                                                                      	, ; //X3_OBRIGAT
    ''                                                                      	, ; //X3_VLDUSER
    '1=NFC-e; 2=SAT'                                                           	, ; //X3_CBOX
    '1=NFC-e; 2=SAT'                                                           	, ; //X3_CBOXSPA
    '1=NFC-e; 2=SAT'                                                         	, ; //X3_CBOXENG
    ''                                                                      	, ; //X3_PICTVAR
    ''                                                                      	, ; //X3_WHEN
    ''                                                                      	, ; //X3_INIBRW
    ''                                                                      	, ; //X3_GRPSXG
    ''                                                                      	, ; //X3_FOLDER
    ''                                                                      	} ) //X3_PYME

   
cOrdem  := Soma1(cOrdem)
aAdd( aSX3, { ;
    'MH5'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'MH5_DTGER'	      	                                                 		, ; //X3_CAMPO
    'D'                                                                     	, ; //X3_TIPO
    8					                                                  		, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    "Data Gera็ao"                	    	                          			, ; //X3_TITULO
    "Data Gera็ao"	    	        	                          			   	, ; //X3_TITSPA 
    "Data Gera็ใo"            		                               			   	, ; //X3_TITENG
    "Data da Gera็ao"           			                   			        , ; //X3_DESCRIC
    "Data da Gera็ao"   				           			                    , ; //X3_DESCSPA
    "Data da Gera็ao"		   					                                , ; //X3_DESCENG
    ''     	                                                                	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	cUsadoObr  																	, ;	//X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    cReservObr 			                                                		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    'S'	                                                                     	, ; //X3_PROPRI
    'S'                                                                     	, ; //X3_BROWSE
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
    ''                                                                      	} ) //X3_PYME
    

cOrdem  := Soma1(cOrdem)
aAdd( aSX3, { ;
    'MH5'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'MH5_TOTPRT'      	                                                 		, ; //X3_CAMPO
    'N'                                                                     	, ; //X3_TIPO
    16					                                                  		, ; //X3_TAMANHO
    2                                                                       	, ; //X3_DECIMAL
    "Tot.Protheus"      	              	                          			, ; //X3_TITULO
    "Tot.Protheus"		    	       	                          			   	, ; //X3_TITSPA 
    "Tot.Protheus" 	        	   	                               			   	, ; //X3_TITENG
    "Vlr. Total Protheus"      				                   			        , ; //X3_DESCRIC
    "Vlr. Total Protheus"   			           			                    , ; //X3_DESCSPA
    "Vlr. Total Protheus"	   					                                , ; //X3_DESCENG
    '@E 99,999,999,999.99'                                                     	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	cUsadoObr  																	, ;	//X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    cReservObr 			                                                		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    'S'	                                                                     	, ; //X3_PROPRI
    'S'                                                                     	, ; //X3_BROWSE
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
    ''                                                                      	} ) //X3_PYME


cOrdem  := Soma1(cOrdem)
aAdd( aSX3, { ;
    'MH5'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'MH5_TOTTRM'      	                                                 		, ; //X3_CAMPO
    'N'                                                                     	, ; //X3_TIPO
    16					                                                  		, ; //X3_TAMANHO
    2                                                                       	, ; //X3_DECIMAL
    "Tot.Transmit"                    	                          				, ; //X3_TITULO
    "Tot.Transmit"	    	       	                          		  		   	, ; //X3_TITSPA 
    "Tot.Transmit"            	                               	  			   	, ; //X3_TITENG
    "Vlr. Total Transmitido"   				                   			        , ; //X3_DESCRIC
    "Vlr. Total Transmitido"   			           			                    , ; //X3_DESCSPA
    "Vlr. Total Transmitido"   					                                , ; //X3_DESCENG
    '@E 99,999,999,999.99'                                                     	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	cUsadoObr  																	, ;	//X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    cReservObr 			                                                		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    'S'	                                                                     	, ; //X3_PROPRI
    'S'                                                                     	, ; //X3_BROWSE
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
    ''                                                                      	} ) //X3_PYME


cOrdem  := Soma1(cOrdem)
aAdd( aSX3, { ;
    'MH5'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'MH5_TOTDIF'      	                                                 		, ; //X3_CAMPO
    'N'                                                                     	, ; //X3_TIPO
    16					                                                  		, ; //X3_TAMANHO
    2                                                                       	, ; //X3_DECIMAL
    "Tot.Diferenc"      	              	                          			, ; //X3_TITULO
    "Tot.Diferenc"		    	       	                          			   	, ; //X3_TITSPA 
    "Tot.Diferenc"	            	                               			   	, ; //X3_TITENG
    "Vlr. Total Diferenca"   				                   			        , ; //X3_DESCRIC
    "Vlr. Total Diferenca"   			           			                    , ; //X3_DESCSPA
    "Vlr. Total Diferenca"   					                                , ; //X3_DESCENG
    '@E 99,999,999,999.99'                                                     	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	cUsadoObr  																	, ;	//X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    cReservObr 			                                                		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    'S'	                                                                     	, ; //X3_PROPRI
    'S'                                                                     	, ; //X3_BROWSE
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
    ''                                                                      	} ) //X3_PYME
    
    
cOrdem  := Soma1(cOrdem)
aAdd( aSX3, { ;
    'MH5'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'MH5_VCANPT'      	                                                 		, ; //X3_CAMPO
    'N'                                                                     	, ; //X3_TIPO
    16					                                                  		, ; //X3_TAMANHO
    2                                                                       	, ; //X3_DECIMAL
    "Can.Protheus"      	              	                          			, ; //X3_TITULO
    "Can.Protheus"		    	       	                          			   	, ; //X3_TITSPA 
    "Can.Protheus"	            	                               			   	, ; //X3_TITENG
    "Vlr. Canc. Protheus"   				                   			        , ; //X3_DESCRIC
    "Vlr. Canc. Protheus"   			           			                    , ; //X3_DESCSPA
    "Vlr. Canc. Protheus"   					                                , ; //X3_DESCENG
    '@E 99,999,999,999.99'                                                     	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	cUsadoObr  																	, ;	//X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    cReservObr 			                                                		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    'S'	                                                                     	, ; //X3_PROPRI
    'S'                                                                     	, ; //X3_BROWSE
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
    ''                                                                      	} ) //X3_PYME
    
cOrdem  := Soma1(cOrdem)
aAdd( aSX3, { ;
    'MH5'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'MH5_VCANTR'      	                                                 		, ; //X3_CAMPO
    'N'                                                                     	, ; //X3_TIPO
    16					                                                  		, ; //X3_TAMANHO
    2                                                                       	, ; //X3_DECIMAL
    "Can.Transmit"      	              	                          			, ; //X3_TITULO
    "Can.Transmit"		    	       	                          			   	, ; //X3_TITSPA 
    "Can.Transmit"	            	                               			   	, ; //X3_TITENG
    "Vlr. Cancel. Transmitido" 				                   			        , ; //X3_DESCRIC
    "Vlr. Cancel. Transmitido" 			           			                    , ; //X3_DESCSPA
    "Vlr. Cancel. Transmitido" 					                                , ; //X3_DESCENG
    '@E 99,999,999,999.99'                                                     	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	cUsadoObr  																	, ;	//X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    cReservObr 			                                                		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    'S'	                                                                     	, ; //X3_PROPRI
    'S'                                                                     	, ; //X3_BROWSE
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
    ''                                                                      	} ) //X3_PYME
    
cOrdem  := Soma1(cOrdem)
aAdd( aSX3, { ;
    'MH5'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'MH5_QCANTR'      	                                                 		, ; //X3_CAMPO
    'N'                                                                     	, ; //X3_TIPO
    16					                                                  		, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    "Qtd.Can.Tran"      	              	                          			, ; //X3_TITULO
    "Qtd.Can.Tran"		    	       	                          			   	, ; //X3_TITSPA 
    "Qtd.Can.Tran"	            	                               			   	, ; //X3_TITENG
    "Qtd. Cancel. Transmitido" 				                   			        , ; //X3_DESCRIC
    "Qtd. Cancel. Transmitido" 			           			                    , ; //X3_DESCSPA
    "Qtd. Cancel. Transmitido" 					                                , ; //X3_DESCENG
    '9999999999'		                                                    	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	cUsadoObr  																	, ;	//X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    cReservObr 			                                                		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    'S'	                                                                     	, ; //X3_PROPRI
    'S'                                                                     	, ; //X3_BROWSE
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
    ''                                                                      	} ) //X3_PYME
    
cOrdem  := Soma1(cOrdem)
aAdd( aSX3, { ;
    'MH5'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'MH5_QINUTR'      	                                                 		, ; //X3_CAMPO
    'N'                                                                     	, ; //X3_TIPO
    16					                                                  		, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    "Qtd.Inu.Tran"      	              	                          			, ; //X3_TITULO
    "Qtd.Inu.Tran"		    	       	                          			   	, ; //X3_TITSPA 
    "Qtd.Inu.Tran"	            	                               			   	, ; //X3_TITENG
    "Qtd. Inuti. Transmitida" 				                   			        , ; //X3_DESCRIC
    "Qtd. Inuti. Transmitida" 			           			                    , ; //X3_DESCSPA
    "Qtd. Inuti. Transmitida" 					                                , ; //X3_DESCENG
    '9999999999'		                                                     	, ; //X3_PICTURE
    ''                                                                      	, ; //X3_VALID
	cUsadoObr  																	, ;	//X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    ''                                                                      	, ; //X3_F3
    0                                                                       	, ; //X3_NIVEL
    cReservObr 			                                                		, ; //X3_RESERV
    ''                                                                      	, ; //X3_CHECK
    ''                                                                      	, ; //X3_TRIGGER
    'S'	                                                                     	, ; //X3_PROPRI
    'S'                                                                     	, ; //X3_BROWSE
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
    ''                                                                      	} ) //X3_PYME
    
        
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
			lAppend := .T.
			cRet += STR0051 + aSX3[nI][3] + CRLF //"- Inclusใo do campo : "
		Else
			aSX3[nI,2] := SX3->X3_ORDEM
			lAppend := .F.
			cRet += "- " + STR0219 + ": " + aSX3[nI][3] + CRLF //"- "###"Ajuste no campo"###": "
		EndIf
		
		If aScan(aArq,{|x| AllTrim(x) == AllTrim(aSX3[nI,1])}) == 0
			aAdd(aArq,aSX3[nI,1])
		EndIf
		
		RecLock("SX3",lAppend)
		For nX := 1 To Len(aSX3[nI])
			
			If SX3->(FieldPos(aEstru[nX])) > 0
				FieldPut(FieldPos(aEstru[nX]),aSX3[nI,nX])
			EndIf
		
		Next nX
		dbCommit()
		MsUnLock()
		
	EndIf
	
Next nI

If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0052 + CRLF + cRet //"AJUSTES NO SX3 : "
EndIf

//Inclui o HELP dos campos
FSAtuHlp()

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdSIX       บAutor  ณVendas Clientes  บ Data ณ  23/02/2016 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria os indices no dicionario de dados.                     บฑฑ
ฑฑบ          |                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Protheus 10                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function UpdSIX()
Local cRet 		:= ""
Local aSIX 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"INDICE",	"ORDEM", 	"CHAVE", 	"DESCRICAO",;  			//Estrutura do SXA
					"DESCSPA",	"DESCENG",	"PROPRI",	"F3",;
					"NICKNAME", "SHOWPESQ"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens
Local nCols																		//Colunas

DbSelectArea("SIX")
DbSetOrder(1)

AAdd(aSIX,{	"MH5",; 														//INDICE
			"1",;															//ORDEM 
			"MH5_FILIAL+DtoS(MH5_DTMOV)+MH5_PDV+MH5_SERIE+MH5_TIPDOC",;	//CHAVE
			"Data Movto. + Numero PDV + Serie + Tipo de Docto.",;			//DESCRICAO
			"Data Movto. + Numero PDV + Serie + Tipo de Docto.",;			//DESCSPA
			"Data Movto. + Numero PDV + Serie + Tipo de Docto.",;			//DESCENG
			"S",;  															//PROPRI
			"",;															//F3
			"",;															//NICKNAME
			"S"})															//SHOWPESQ
			
AAdd(aSIX,{	"MH5",; 														//INDICE
			"2",;															//ORDEM 
			"MH5_FILIAL+MH5_PDV+DtoS(MH5_DTMOV)+MH5_SERIE",;				//CHAVE
			"Numero PDV + Data Movto. + Serie",;							//DESCRICAO
			"Numero PDV + Data Movto. + Serie",;							//DESCSPA
			"Numero PDV + Data Movto. + Serie",;							//DESCENG
			"S",;  															//PROPRI
			"",;															//F3
			"",;															//NICKNAME
			"S"})															//SHOWPESQ
			
AAdd(aSIX,{	"MH5",; 														//INDICE
			"3",;															//ORDEM 
			"MH5_FILIAL+MH5_SERIE+DtoS(MH5_DTMOV)",;						//CHAVE
			"Serie + Data Movto.",;											//DESCRICAO
			"Serie + Data Movto.",;											//DESCSPA
			"Serie + Data Movto.",;											//DESCENG
			"S",;  															//PROPRI
			"",;															//F3
			"",;															//NICKNAME
			"S"})															//SHOWPESQ
			
AAdd(aSIX,{	"MH5",; 														//INDICE
			"4",;															//ORDEM 
			"MH5_FILIAL+MH5_PDV+MH5_SERIE",;								//CHAVE
			"Numero PDV + Serie",;											//DESCRICAO
			"Numero PDV + Serie",;											//DESCSPA
			"Numero PDV + Serie",;											//DESCENG
			"S",;  															//PROPRI
			"",;															//F3
			"",;															//NICKNAME
			"S"})															//SHOWPESQ
			
AAdd(aSIX,{	"MH5",; 														//INDICE
			"5",;															//ORDEM 
			"MH5_FILIAL+MH5_TIPDOC+DtoS(MH5_DTMOV)",;						//CHAVE
			"Tipo de Docto. + Data Movto.",;								//DESCRICAO
			"Tipo de Docto. + Data Movto.",;								//DESCSPA
			"Tipo de Docto. + Data Movto.",;								//DESCENG
			"S",;  															//PROPRI
			"",;															//F3
			"",;															//NICKNAME
			"S"})															//SHOWPESQ


dbSelectArea("SIX")
dbSetOrder(1)
nItens := Len(aSIX)
For nCount := 1 To nItens  
	If !dbSeek(aSIX[nCount][1] + aSIX[nCount][2])
		RecLock("SIX",.T.)
		For nCols:=1 To Len(aSIX[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSIX[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
		cRet += STR0055  + aSIX[nCount][1] + aSIX[nCount][2] + CRLF //"- Inclusใo do ํndice: "
	EndIf
Next nCount

If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0057 + CRLF + cRet //"AJUSTES NO SIX: "
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlp บ Autor ณ TOTVS Protheus     บ Data ณ  23/02/2016 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Campos    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuHlp()
Local aHlpPor   := {}

aHlpPor := FormataHelp("Data do movimento ao qual se refere os valores.")
PutHelp( "PMH5_DTMOV", aHlpPor, {}, {}, .T. )

aHlpPor := FormataHelp("N๚mero do PDV ao qual se refere a movimenta็ใo.")
PutHelp( "PMH5_PDV", aHlpPor, {}, {}, .T. )

aHlpPor := FormataHelp("S้rie ao qual se refere a movimenta็ใo.")
PutHelp( "PMH5_SERIE", aHlpPor, {}, {}, .T. )

aHlpPor := FormataHelp("Tipo de documento eletr๔nico ao qual se refere a movimenta็ใo.")
PutHelp( "PMH5_TIPDOC", aHlpPor, {}, {}, .T. )

aHlpPor := FormataHelp("Data da grava็ใo da movimenta็ใo.")
PutHelp( "PMH5_DTGER", aHlpPor, {}, {}, .T. )

aHlpPor := FormataHelp("Valor total de movimenta็ใo no Protheus.")
PutHelp( "PMH5_TOTPRT", aHlpPor, {}, {}, .T. )

aHlpPor := FormataHelp("Valor total de movimenta็ใo transmitida.")
PutHelp( "PMH5_TOTTRM", aHlpPor, {}, {}, .T. )

aHlpPor := FormataHelp("Valor total da diferen็a de valores Protheus x Transmissใo.")
PutHelp( "PMH5_TOTDIF", aHlpPor, {}, {}, .T. )

aHlpPor := FormataHelp("Valor total de cancelamentos no Protheus.")
PutHelp( "PMH5_VCANPT", aHlpPor, {}, {}, .T. )

aHlpPor := FormataHelp("Valor total de cancelamentos transmitidos.")
PutHelp( "PMH5_VCANTR", aHlpPor, {}, {}, .T. )

aHlpPor := FormataHelp("Quantidade de cancelamentos transmitidos.")
PutHelp( "PMH5_QCANTR", aHlpPor, {}, {}, .T. )

aHlpPor := FormataHelp("Quantidade de inutilizacoes transmitidas.")
PutHelp( "PMH5_QINUTR", aHlpPor, {}, {}, .T. )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX1 บ Autor ณ TOTVS Protheus     บ Data ณ  23/02/2016 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Campos    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX1()
Local cPerg		:= "LOJA783" // Nome do Pergunte
Local cRet 		:= ""

PutSx1(cPerg,"01","Data De:","Data De:","Data De:","mv_ch1","D",8,0,0,"G","NaoVazio()","","","S","mv_par01","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"02","Data Ate:","Data Ate:","Data Ate:","mv_ch2","D",8,0,0,"G","NaoVazio()","","","S","mv_par02","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"03","Filial De?","Filial De?","Filial De?","mv_ch3","C",Len(cFilAnt),0,0,"G","NaoVazio() .And. ExistCpo('SM0', cEmpAnt+MV_PAR03, 1)","XM0","","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"04","Filial At้?","Filial At้?","Filial At้?","mv_ch4","C",Len(cFilAnt),0,0,"G","NaoVazio() .And. ExistCpo('SM0', cEmpAnt+MV_PAR04, 1)","XM0","","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"05","PDV De","PDV De","PDV De","mv_ch5","C",TamSX3("LG_PDV")[1],0,0,"G","","","","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"06","PDV At้","PDV At้","PDV At้","mv_ch6","C",TamSX3("LG_PDV")[1],0,0,"G","NaoVazio()","","","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","")


cRet := "- " + "Pergunte" + ": "  + cPerg + CRLF

If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + "AJUSTES NO SX1: " + CRLF + cRet
EndIf

Return cRet