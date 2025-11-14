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

Static cRotina		:= "UpdLo161"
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

User Function UpdLo161()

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
	cMens += STR0005 + CRLF //"novas funcionalidades do SIGALOJA/FRT/FIN."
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
	Local aRetMDEBand:= {}
	Local aRetMDERede:= {}
	Local nInd 	:= 0
	Local lR11_8	:= .F.	//Verifica se eh Release 11.8 ou superior
	Local lContinua := .T.
	Local cTipoRPO 	:= ""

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
		
		cTipoRPO := UPPER( AllTrim( GetSrvProfString("RpoDb", "XXX") ) )
		
		lR11_8 := .T. //GetRpoRelease() >= "R8" //Verifica se eh Release 11.8 ou superior
		
		If !lR11_8
			MsgAlert("ษ recomendada a implementa็ใo relacionada a este update somente a partir da versใo 11.80.")
		ElseIf !AliasIndic("MDE")
			MsgStop("A implementa็ใo relacionada a este update somente pode ser executado caso exista a tabela MDE.")
			lContinua := .F.
		ElseIf !AliasIndic("MEN")
			MsgStop("A implementa็ใo relacionada a este update somente pode ser executado caso exista a tabela MEN.")
			lContinua := .F.
		EndIf
		
		If !lContinua
			Return .f.
		EndIf
		
		IncProc(STR0057) //"AJUSTES NO SIX: "
		cLOG += UpdSIX()
		
		IncProc(STR0220) //"AJUSTES NO SXB: "
		cLOG += FSAtuSXB()
		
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
		
		If cTipoRPO <> "DBF" .And. cTipoRPO <> "CTREE" //Somente faz a carga na tabela MDE no ambiente da Retaguarda.
			DbSelectArea("MDE")    
			MDE->(DbSeek(xFilial("MDE")))
			If MDE->(Eof()) .And. FindFunction("LJIncMDE")
				//Caso a tabela esteja vazia, faz a Carga inicial dos Codigos de Retorno do SiTEF referente as Bandeiras 
				aRetMDEBand := LJIncMDE()
				
				If Len(aRetMDEBand) > 0
					cLOG += Replicate("-",nTamDiv) + CRLF
					For nInd:=1 To Len(aRetMDEBand)
						cLOG += aRetMDEBand[nInd] + CRLF
					Next nInd
				EndIf
	   		EndIf
	            
			//Inclui na tabela MDE os codigos de retorno das Redes Autorizadoras do SiTEF
			If FindFunction("LjAjustMDE")
				aRetMDERede := LjAjustMDE()
				
				If Len(aRetMDERede) > 0
					cLOG += Replicate("-",nTamDiv) + CRLF
					For nInd:=1 To Len(aRetMDERede)
						cLOG += aRetMDERede[nInd] + CRLF
					Next nInd
				EndIf
			EndIf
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
Local aHelpPor  := {}
Local aHelpEng  := {}
Local aHelpSpa  := {}  
Local cOrdem	:= ""
Local lAppend 	:= .T.

aEstru := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"  }

DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("SAE"))
While SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SAE"
    cOrdem  := SX3->X3_ORDEM
    SX3->(DbSkip())
End  
cOrdem  := Soma1(cOrdem)

//
// Campos Tabela SAE
//
aAdd( aSX3, { ;
    'SAE'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'AE_REDEAUT'                                                         		, ; //X3_CAMPO
    'C'                                                                     	, ; //X3_TIPO
    3                                                                      		, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    "Rede Autoriz"                                                             	, ; //X3_TITULO
    "Rede Autoriz"                                                           	, ; //X3_TITSPA 
    "Rede Autoriz"                                                           	, ; //X3_TITENG
    "Codigo Rede Autorizadora"                                                  , ; //X3_DESCRIC
    "Codigo Rede Autorizadora"                                                  , ; //X3_DESCSPA
    "Codigo Rede Autorizadora"                                                  , ; //X3_DESCENG
    '@!'                                                                     	, ; //X3_PICTURE
    'Vazio() .Or. Lj070VldRD()'      											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                		, ; //X3_USADO
    ''                                                                      	, ; //X3_RELACAO
    'MDERED'                                                                   	, ; //X3_F3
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
    ''                                                                      	} ) //X3_PYME


SX3->(DbSeek("SL4"))
While SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL4"
    cOrdem  := SX3->X3_ORDEM
    SX3->(DbSkip())
End  
cOrdem  := Soma1(cOrdem)

//
// Campos Tabela SL4
//
aAdd( aSX3, { ;
    'SL4'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'L4_BANDEIR'                                                         		, ; //X3_CAMPO
    'C'                                                                     	, ; //X3_TIPO
    5                                                                      		, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    "Bandeira"	                                                             	, ; //X3_TITULO
    "Bandeira" 		                                                          	, ; //X3_TITSPA 
    "Bandeira"		                                                           	, ; //X3_TITENG
    "Codigo da Bandeira"                		                                , ; //X3_DESCRIC
    "Codigo da Bandeira"        		                                        , ; //X3_DESCSPA
    "Codigo da Bandeira"		                                                , ; //X3_DESCENG
    '@!'                                                                     	, ; //X3_PICTURE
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
    ''                                                                      	} ) //X3_PYME

cOrdem  := Soma1(cOrdem)
aAdd( aSX3, { ;
    'SL4'                                                                   	, ; //X3_ARQUIVO
    cOrdem                                                                   	, ; //X3_ORDEM
    'L4_REDEAUT'                                                         		, ; //X3_CAMPO
    'C'                                                                     	, ; //X3_TIPO
    5                                                                      		, ; //X3_TAMANHO
    0                                                                       	, ; //X3_DECIMAL
    "Rede Autoriz"                                                             	, ; //X3_TITULO
    "Rede Autoriz"                                                           	, ; //X3_TITSPA 
    "Rede Autoriz"                                                           	, ; //X3_TITENG
    "Codigo Rede Autorizadora"                                                  , ; //X3_DESCRIC
    "Codigo Rede Autorizadora"                                                  , ; //X3_DESCSPA
    "Codigo Rede Autorizadora"                                                  , ; //X3_DESCENG
    '@!'                                                                     	, ; //X3_PICTURE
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
    ''                                                                      	} ) //X3_PYME


SX3->(dbSetOrder(2))
If SX3->(DbSeek("MDE_TIPO"))
	cOrdem  := SX3->X3_ORDEM
	cBOX	:= AllTrim(SX3->X3_CBOX)
	cBOXSPA	:= AllTrim(SX3->X3_CBOXSPA)
	cBOXENG	:= AllTrim(SX3->X3_CBOXENG)
	cTITULO := SX3->X3_TITULO
	cTITSPA := SX3->X3_TITSPA
	cTITENG := SX3->X3_TITENG
	cDESCRIC:= SX3->X3_DESCRIC
	cDESCSPA:= SX3->X3_DESCSPA
	cDESCENG:= SX3->X3_DESCENG
	
	//Adiciona a opcao "RD=Rede" no campo ComboBox
	If !("RD=" $ cBOX) //Verifica se ja existe a opcao para nao adicionar mais de uma vez.
		cBOX 	:= cBOX 	+ ";RD=Rede"
		cBOXSPA := cBOXSPA 	+ ";RD=Rede"
		cBOXENG := cBOXENG 	+ ";RD=Rede"
		
		//Altera o Titulo do Campo
		cTITULO := "Tipo"
		cTITSPA := "Tipo"
		cTITENG := "Type"
		cDESCRIC:= "Tipo"
		cDESCSPA:= "Tipo"
		cDESCENG:= "Type"
	EndIf
	
	//
	// Campos Tabela MDE
	//
	aAdd( aSX3, { ;
	    SX3->X3_ARQUIVO                                                            	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    SX3->X3_CAMPO                                                        		, ; //X3_CAMPO
	    SX3->X3_TIPO                                                               	, ; //X3_TIPO
	    SX3->X3_TAMANHO                                                        		, ; //X3_TAMANHO
	    SX3->X3_DECIMAL                                                            	, ; //X3_DECIMAL
	    cTITULO                                                             		, ; //X3_TITULO
	    cTITSPA                                                           			, ; //X3_TITSPA 
	    cTITENG                                                           			, ; //X3_TITENG
	    cDESCRIC			    	                                           	 	, ; //X3_DESCRIC
	    cDESCSPA				                                               	 	, ; //X3_DESCSPA
	    cDESCENG 			                                                		, ; //X3_DESCENG
	    SX3->X3_PICTURE                                                             , ; //X3_PICTURE
	    SX3->X3_VALID															  	, ; //X3_VALID
		SX3->X3_USADO																, ; //X3_USADO
	    SX3->X3_RELACAO                                                            	, ; //X3_RELACAO
	    SX3->X3_F3                                                                	, ; //X3_F3
	    SX3->X3_NIVEL                                                              	, ; //X3_NIVEL
	    SX3->X3_RESERV		                                                		, ; //X3_RESERV
	    SX3->X3_CHECK                                                             	, ; //X3_CHECK
	    SX3->X3_TRIGGER                                                            	, ; //X3_TRIGGER
	    SX3->X3_PROPRI                                                             	, ; //X3_PROPRI
	    SX3->X3_BROWSE                                                            	, ; //X3_BROWSE
	    SX3->X3_VISUAL                                                            	, ; //X3_VISUAL
	    SX3->X3_CONTEXT                                                            	, ; //X3_CONTEXT
	    SX3->X3_OBRIGAT                                                            	, ; //X3_OBRIGAT
	    SX3->X3_VLDUSER                                                            	, ; //X3_VLDUSER
	    cBOX                		                                               	, ; //X3_CBOX
	    cBOXSPA     		                                                       	, ; //X3_CBOXSPA
	    cBOXENG		                                                            	, ; //X3_CBOXENG
	    SX3->X3_PICTVAR                                                            	, ; //X3_PICTVAR
	    SX3->X3_WHEN                                                               	, ; //X3_WHEN
	    SX3->X3_INIBRW                                                             	, ; //X3_INIBRW
	    SX3->X3_GRPSXG                                                             	, ; //X3_GRPSXG
	    SX3->X3_FOLDER                                                             	, ; //X3_FOLDER
	    SX3->X3_PYME                                                               	} ) //X3_PYME
EndIf


SX3->(dbSetOrder(2))
If SX3->(DbSeek("AE_ADMCART"))
	cOrdem  := SX3->X3_ORDEM
	cTITULO := AllTrim(SX3->X3_TITULO)
	cTITSPA := AllTrim(SX3->X3_TITSPA)
	cTITENG := AllTrim(SX3->X3_TITENG)
	cDESCRIC:= AllTrim(SX3->X3_DESCRIC)
	cDESCSPA:= AllTrim(SX3->X3_DESCSPA)
	cDESCENG:= AllTrim(SX3->X3_DESCENG)
	
	//Altera a descricao do campo AE_ADMCART
	If cTITULO == "Cod. SITEF" //Verifica como estah a descricao do campo, para saber se precisa alterar
		//Altera o Titulo do Campo
		cTITULO := "Bandeira"
		cTITSPA := "Bandeira"
		cTITENG := "Bandeira"
		cDESCRIC:= "Cod. Bandeira SITEF"
		cDESCSPA:= "Cod. Bandeira SITEF"
		cDESCENG:= "Cod. Bandeira SITEF"
	EndIf
	
	//
	// Campos Tabela MDE
	//
	aAdd( aSX3, { ;
	    SX3->X3_ARQUIVO                                                            	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    SX3->X3_CAMPO                                                        		, ; //X3_CAMPO
	    SX3->X3_TIPO                                                               	, ; //X3_TIPO
	    SX3->X3_TAMANHO                                                        		, ; //X3_TAMANHO
	    SX3->X3_DECIMAL                                                            	, ; //X3_DECIMAL
	    cTITULO                                                             		, ; //X3_TITULO
	    cTITSPA                                                           			, ; //X3_TITSPA 
	    cTITENG                                                           			, ; //X3_TITENG
	    cDESCRIC			    	                                           	 	, ; //X3_DESCRIC
	    cDESCSPA				                                               	 	, ; //X3_DESCSPA
	    cDESCENG 			                                                		, ; //X3_DESCENG
	    SX3->X3_PICTURE                                                             , ; //X3_PICTURE
	    SX3->X3_VALID															  	, ; //X3_VALID
		SX3->X3_USADO																, ; //X3_USADO
	    SX3->X3_RELACAO                                                            	, ; //X3_RELACAO
	    SX3->X3_F3                                                                	, ; //X3_F3
	    SX3->X3_NIVEL                                                              	, ; //X3_NIVEL
	    SX3->X3_RESERV		                                                		, ; //X3_RESERV
	    SX3->X3_CHECK                                                             	, ; //X3_CHECK
	    SX3->X3_TRIGGER                                                            	, ; //X3_TRIGGER
	    SX3->X3_PROPRI                                                             	, ; //X3_PROPRI
	    SX3->X3_BROWSE                                                            	, ; //X3_BROWSE
	    SX3->X3_VISUAL                                                            	, ; //X3_VISUAL
	    SX3->X3_CONTEXT                                                            	, ; //X3_CONTEXT
	    SX3->X3_OBRIGAT                                                            	, ; //X3_OBRIGAT
	    SX3->X3_VLDUSER                                                            	, ; //X3_VLDUSER
	    SX3->X3_CBOX           		                                               	, ; //X3_CBOX
	    SX3->X3_CBOXSPA  	                                                       	, ; //X3_CBOXSPA
	    SX3->X3_CBOXENG                                                            	, ; //X3_CBOXENG
	    SX3->X3_PICTVAR                                                            	, ; //X3_PICTVAR
	    SX3->X3_WHEN                                                               	, ; //X3_WHEN
	    SX3->X3_INIBRW                                                             	, ; //X3_INIBRW
	    SX3->X3_GRPSXG                                                             	, ; //X3_GRPSXG
	    SX3->X3_FOLDER                                                             	, ; //X3_FOLDER
	    SX3->X3_PYME                                                               	} ) //X3_PYME
EndIf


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

//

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
Local aSXI 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"INDICE",	"ORDEM", 	"CHAVE", 	"DESCRICAO",;  			//Estrutura do SXA
					"DESCSPA",	"DESCENG",	"PROPRI",	"F3",;
					"NICKNAME", "SHOWPESQ"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens
Local nCols																		//Colunas

DbSelectArea("SIX")
DbSetOrder(1)

If !SIX->(DbSeek("MDE3"))
	AAdd(aSXI,{	"MDE",; 											//INDICE
				"3",;												//ORDEM 
				"MDE_FILIAL+MDE_TIPO+MDE_CODSIT",;					//CHAVE
				"Tipo + Cod. SITEF",;								//DESCRICAO
				"Tipo + Cod. SITEF",;								//DESCSPA
				"Tipo + Cod. SITEF",;								//DESCENG
				"S",;  												//PROPRI
				"",;												//F3
				"",;												//NICKNAME
				"S"})												//SHOWPESQ
EndIf

dbSelectArea("SIX")
dbSetOrder(1)
nItens := Len(aSXI)
For nCount := 1 To nItens  
	If !dbSeek(aSXI[nCount][1] + aSXI[nCount][2])
		RecLock("SIX",.T.)
		For nCols:=1 To Len(aSXI[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSXI[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
		cRet += STR0055  + aSXI[nCount][1] + aSXI[nCount][2] + CRLF //"- Inclusใo do ํndice: "
	EndIf
Next nCount

If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0057 + CRLF + cRet //"AJUSTES NO SIX: "
EndIf

Return cRet

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Fun็ใo de processamento da grava็ใo do SXB - Consultas Padrao

@author TOTVS Protheus
@since  10/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB()
Local cRet 		:= ""
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local lAppend 	:= .F.

aEstrut := { "XB_ALIAS"  , "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , "XB_DESCRI" , "XB_DESCSPA", "XB_DESCENG", ;
             "XB_WCONTEM", "XB_CONTEM" }


//
// Consulta MDERED
//
aAdd( aSXB, { ;
	"MDERED"																, ; //XB_ALIAS
	"1"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	"DB"																	, ; //XB_COLUNA
	"Rede SITEF"															, ; //XB_DESCRI
	"Rede SITEF"															, ; //XB_DESCSPA
	"Rede SITEF"															, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	"MDE"																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	"MDERED"																, ; //XB_ALIAS
	"2"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	"01"																	, ; //XB_COLUNA
	"C๓digo"																, ; //XB_DESCRI
	"C๓digo"																, ; //XB_DESCSPA
	"C๓digo"																, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	""																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	"MDERED"																, ; //XB_ALIAS
	"2"																		, ; //XB_TIPO
	"02"																	, ; //XB_SEQ
	"02"																	, ; //XB_COLUNA
	"Descricao"	 															, ; //XB_DESCRI
	"Descripcion"															, ; //XB_DESCSPA
	"Description"															, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	""																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	"MDERED"																, ; //XB_ALIAS
	"4"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	"01"																	, ; //XB_COLUNA
	"C๓digo"																, ; //XB_DESCRI
	"Codigo"																, ; //XB_DESCSPA
	"Code"																	, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	"MDE_CODIGO"															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	"MDERED"																, ; //XB_ALIAS
	"4"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	"02"																	, ; //XB_COLUNA
	"Cod. SITEF"															, ; //XB_DESCRI
	"Cod. SITEF"															, ; //XB_DESCSPA
	"SITEF Cd."																, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	"MDE_CODSIT"															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	"MDERED"																, ; //XB_ALIAS
	"4"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	"03"																	, ; //XB_COLUNA
	"Descricao"																, ; //XB_DESCRI
	"Descripcion"															, ; //XB_DESCSPA
	"Description"															, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	"MDE_DESC"																} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	"MDERED"																, ; //XB_ALIAS
	"4"																		, ; //XB_TIPO
	"02"																	, ; //XB_SEQ
	"01"																	, ; //XB_COLUNA
	"Codigo"																, ; //XB_DESCRI
	"Codigo"																, ; //XB_DESCSPA
	"Codigo"																, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	"MDE_CODIGO"															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	"MDERED"																, ; //XB_ALIAS
	"4"																		, ; //XB_TIPO
	"02"																	, ; //XB_SEQ
	"02"																	, ; //XB_COLUNA
	"Cod. SITEF"															, ; //XB_DESCRI
	"Cod. SITEF"															, ; //XB_DESCSPA
	"SITEF Cd."																, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	"MDE_CODSIT"															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	"MDERED"																, ; //XB_ALIAS
	"4"																		, ; //XB_TIPO
	"02"																	, ; //XB_SEQ
	"03"																	, ; //XB_COLUNA
	"Descricao"														 		, ; //XB_DESCRI
	"Descripcion"															, ; //XB_DESCSPA
	"Description"															, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	"MDE_DESC"														  		} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	"MDERED"																, ; //XB_ALIAS
	"5"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	""																		, ; //XB_COLUNA
	""																		, ; //XB_DESCRI
	""																		, ; //XB_DESCSPA
	""																		, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	"MDE_CODIGO"															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	"MDERED"																, ; //XB_ALIAS
	"6"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	""																		, ; //XB_COLUNA
	""																		, ; //XB_DESCRI
	""																		, ; //XB_DESCSPA
	""																		, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	'MDE->MDE_TIPO == "RD"'													} ) //XB_CONTEM


//Ajuste na Consulta Padrao MDE
aAdd( aSXB, { ;
	"MDE"																	, ; //XB_ALIAS
	"2"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	"01"																	, ; //XB_COLUNA
	"C๓digo"																, ; //XB_DESCRI
	"C๓digo"																, ; //XB_DESCSPA
	"C๓digo"																, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	""																		} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	"MDE"																	, ; //XB_ALIAS
	"2"																		, ; //XB_TIPO
	"02"																	, ; //XB_SEQ
	"02"																	, ; //XB_COLUNA
	"Descricao"	 															, ; //XB_DESCRI
	"Descripcion"															, ; //XB_DESCSPA
	"Description"															, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	""																		} ) //XB_CONTEM
	
//Ajuste na Consulta Padrao MDE
aAdd( aSXB, { ;
	"MDE"																	, ; //XB_ALIAS
	"4"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	"02"																	, ; //XB_COLUNA
	"Cod. SITEF"															, ; //XB_DESCRI
	"Cod. SITEF"															, ; //XB_DESCSPA
	"SITEF Cd."																, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	"MDE_CODSIT"															} ) //XB_CONTEM

aAdd( aSXB, { ;
	"MDE"																	, ; //XB_ALIAS
	"4"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	"03"																	, ; //XB_COLUNA
	"Descricao"																, ; //XB_DESCRI
	"Descripcion"															, ; //XB_DESCSPA
	"Description"															, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	"MDE_DESC"																} ) //XB_CONTEM
	

aAdd( aSXB, { ;
	"MDE"																	, ; //XB_ALIAS
	"4"																		, ; //XB_TIPO
	"02"																	, ; //XB_SEQ
	"01"																	, ; //XB_COLUNA
	"Codigo"																, ; //XB_DESCRI
	"Codigo"																, ; //XB_DESCSPA
	"Codigo"																, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	"MDE_CODIGO"															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	"MDE"																	, ; //XB_ALIAS
	"4"																		, ; //XB_TIPO
	"02"																	, ; //XB_SEQ
	"02"																	, ; //XB_COLUNA
	"Cod. SITEF"															, ; //XB_DESCRI
	"Cod. SITEF"															, ; //XB_DESCSPA
	"SITEF Cd."																, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	"MDE_CODSIT"															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	"MDE"																	, ; //XB_ALIAS
	"4"																		, ; //XB_TIPO
	"02"																	, ; //XB_SEQ
	"03"																	, ; //XB_COLUNA
	"Descricao"														 		, ; //XB_DESCRI
	"Descripcion"															, ; //XB_DESCSPA
	"Description"															, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	"MDE_DESC"														  		} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	"MDE"																	, ; //XB_ALIAS
	"6"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	""																		, ; //XB_COLUNA
	""																		, ; //XB_DESCRI
	""																		, ; //XB_DESCSPA
	""																		, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	"MDE->MDE_TIPO == AllTrim(M->AE_TIPO)"									} ) //XB_CONTEM

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )
			lAppend := .T.
		Else
			lAppend := .F.
		EndIf
		
		RecLock( "SXB", lAppend )
		For nJ := 1 To Len( aSXB[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		
		If !( SXB->XB_ALIAS $ cAlias )
			cAlias += SXB->XB_ALIAS + "/"
			If lAppend
				cRet += "- " + STR0221 + ": "  + SXB->XB_ALIAS + CRLF //"- "###"Inclusใo da consulta padrao"###" : "
			Else
				cRet += "- " + "Altera็ใo da consulta padrao" + ": "  + SXB->XB_ALIAS + CRLF //"- "###"Altera็ใo da consulta padrao"###" : "
			EndIf
		EndIf
		
	EndIf

Next nI

If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0220 + CRLF + cRet //"AJUSTES NO SXB: "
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

//
// Help Tabela SAE
//
aHlpPor := FormataHelp("Informar o c๓digo correspondente a Rede Autorizadora da transa็ใo TEF retornada pelo SITEF.")
PutHelp( "PAE_REDEAUT", aHlpPor, {}, {}, .T. )

//
// Help Tabela SL4
//
aHlpPor := FormataHelp("C๓digo da Bandeira relacionada a transa็ใo TEF.")
PutHelp( "PL4_BANDEIR", aHlpPor, {}, {}, .T. )

aHlpPor := FormataHelp("C๓digo da Rede que autorizou a transa็ใo TEF.")
PutHelp( "PL4_REDEAUT", aHlpPor, {}, {}, .T. )


//
// Help Tabela MDE
//
aHlpPor := FormataHelp("Descri็ใo relacionada ao c๓digo de retorno do SITEF, conforme manual da Software Express.")
PutHelp( "PMDE_DESC", aHlpPor, {}, {}, .T. )


aHlpPor := FormataHelp(PadR("Tipo de retorno:",40) + Chr(13) +  "Tipos relacionados ao retorno de Bandeiras: CC=Cartใo de Cr้dito ou CD=Cartใo de D้bito." + " / Tipo relacionado ao retorno de Redes: RD=Rede.")
PutHelp( "PMDE_TIPO", aHlpPor, {}, {}, .T. )

Return