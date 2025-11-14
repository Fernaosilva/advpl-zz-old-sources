#INCLUDE "PLSA298.ch"
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA298 ³ Autor ³ Sandro Hoffman Lopes ³ Data ³ 12.12.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Relacionamento entre NF's Entrada x Guias de   ³±±
±±³          ³ Internacao.                                                ³±±
±±³          ³ O objetivo deste relacionamento eh utilizar o valor da NF  ³±±
±±³          ³ para valorizar o custo do usuario e cobrar do mesmo (quan- ³±±
±±³          ³ do for o caso) o valor pago pelo material de alto custo.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Protheus 8.11                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA298

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define o cabecalho da tela de atualizacoes                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aRotina := {	{ STRPL01 , 'AxPesqui' , 0 , K_Pesquisar  },; //'Pesquisar'
							{ STRPL02 , 'PL298MOV' , 0 , K_Visualizar },; //'Visualizar'
							{ STRPL03 , 'PL298MOV' , 0 , K_Incluir    },; //'Incluir'
							{ STRPL04 , 'PL298MOV' , 0 , K_Alterar    },; //'Alterar'
							{ STRPL05 , 'PL298MOV' , 0 , K_Excluir    } } //'Excluir'
	
	Private cCadastro := STR0001 //"Cadastro de NF's Entrada x Guias de Internação"
	
	AjustaSX3()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	B19->(dbSetOrder(1))
	B19->(dbGoTop())
	B19->(mBrowse(06,01,22,75,"B19"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL298MOV ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 12.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Movimentacao do Cadastro de Relacionamento NF Entr x Guias ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL298MOV(cAlias,nReg,nOpc)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Variaveis...                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local I__f     := 0
	Local nOpca	   := 0
	Local oDlg
	Local cChave   := ""
	Local nRecNo   := 0
	Local aPosObj  := {}
	Local aObjects := {}
	Local aSize    := {}
	Local aInfo    := {}
	Local nInd     := 0
	Local n	  	 := 0	
	Local aColsNew := {}
	Local aColsOld := {}
	
	Private oEnchoice
	Private oGetDados
	Private aTELA[0][0]
	Private aGETS[0]
	Private aHeader
	Private aCols
	Private aVetTrab := {}
	Private aChave   := {}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta aCols e aHeader...                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                        
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para apresentar campos de usuario ou não      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock( "PLS298GET" )  
		If ExecBlock( "PLS298GET", .F., .F., { }, .F. )    
			Store Header "B19" To aHeader For AllTrim(SX3->X3_CAMPO) $ "B19_ITEM,B19_COD,B19_DESC,B19_GUIA,B19_NOMUSR"	  
		Else
			Store Header "B19" To aHeader For AllTrim(SX3->X3_CAMPO) $ "B19_ITEM,B19_COD,B19_DESC,B19_GUIA,B19_NOMUSR"			
		EndIf
	Else
		Store Header "B19" To aHeader For AllTrim(SX3->X3_CAMPO) $ "B19_ITEM,B19_COD,B19_DESC,B19_GUIA,B19_NOMUSR"
	EndIf
	
	If nOpc == K_Incluir
		Copy "B19" To Memory Blank
		Store COLS Blank "B19" To aCols From aHeader
	Else
		Copy "B19" To Memory
		cChave := B19->(B19_FILIAL+B19_DOC+B19_SERIE+B19_FORNEC+B19_LOJA)
		nRecNo := B19->(RecNo())
	
		B19->(dbSetOrder(1))
		If B19->(MsSeek(cChave))
			Store COLS "B19" To aCols From aHeader VETTRAB aVetTrab While B19->(B19_FILIAL+B19_DOC+B19_SERIE+B19_FORNEC+B19_LOJA) == cChave
		Else
			Store COLS Blank "B19" To aCols From aHeader
		EndIf
		
		B19->(dbGoTo(nRecNo))
		If ALTERA
			PL298VLDNF("2")
		EndIf
		aColsOld := aClone(aCols)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Dialogo...                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize    := MsAdvSize()
	aObjects := {}       
	AAdd( aObjects, { 1, 1, .T., .T., .F. } )
	AAdd( aObjects, { 1, 1, .T., .T., .F. } )
	
	aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	
	Define MsDialog oDlg Title cCadastro From aSize[7],0 To aSize[6],aSize[5] Of GetWndDefault() Pixel
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Enchoice...                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Zero()     
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para apresentar campos de usuario ou não      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock( "PLS298ENC" )   
		aArea = GetArea()
		If ExecBlock( "PLS298ENC", .F., .F., { }, .F. )
			oEnchoice := MsMGet():New(cAlias,nReg,nOpc,,,,{"B19_FORNEC","B19_LOJA","B19_DOC","B19_SERIE"},aPosObj[1],,,,,,oDlg,,,.F.)
		Else
			oEnchoice := MsMGet():New(cAlias,nReg,nOpc,,,,{"B19_FORNEC","B19_LOJA","B19_DOC","B19_SERIE","NOUSER"},aPosObj[1],,,,,,oDlg,,,.F.)
		EndIf	 
		RestArea(aArea)
	Else      
		oEnchoice := MsMGet():New(cAlias,nReg,nOpc,,,,{"B19_FORNEC","B19_LOJA","B19_DOC","B19_SERIE"},aPosObj[1],,,,,,oDlg,,,.F.)
	EndIf   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta GetDados...                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGetDados := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"PL298TDOK","PL298TDOK",,.F.,,,,,,,,"PL298DEL",oDlg)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativa o Dialogo...                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Activate MsDialog oDlg On Init Eval({ || EnchoiceBar(oDlg,{|| nOpca := 1,IIf(Obrigatorio(aGets,aTela).And.oGetDados:TudoOK(),oDlg:End(),nOpca:=2),IIf(nOpca==1,oDlg:End(),.F.) },{||oDlg:End()},.F.,{})  })
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Rotina de gravacao dos dados...                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpca == K_OK
		aChave := { {"B19_DOC",M->B19_DOC},{"B19_SERIE",M->B19_SERIE},{"B19_FORNEC",M->B19_FORNEC},{"B19_LOJA",M->B19_LOJA} }
		If INCLUI .Or. ALTERA
			aVetTrab:={}
			For nInd := 1 To Len(aCols)
				If ! Empty(aCols[nInd, aScan(aHeader, { |x| AllTrim(x[2]) == "B19_GUIA" })])
					aAdd(aColsNew, aClone(aCols[nInd]))
				Else
					If ALTERA
						For n := 1 To Len(aColsOld) 
							B19->(dbSetOrder(2))
							If B19->(MsSeek(xFilial("B19")+aColsOld[n, aScan(aHeader, { |x| AllTrim(x[2]) == "B19_GUIA" })]))
								RecLock("B19", .F.)
								B19->(DbDelete())
								B19->(MsUnlock())
							EndIf
						Next n 
						B19->(dbSetOrder(1))
						nOpc:= 3
					EndIf
				EndIf
			Next nInd                  
			aCols := aClone(aColsNew)
		EndIf
		PlUptCols("B19",aCols,aHeader,aVetTrab,nOpc,aChave)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fim da Rotina...                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL298VLGUI ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 12.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida a Guia de Internacao informada                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL298VLGUI()

	Local lRet := .T.
	Local nInd := 0
	
	If ! Empty(M->B19_GUIA)
	
		lRet := ExistCpo("BD6",M->B19_GUIA) 
		
		If lRet
	
			aCols[n, aScan(aHeader, {|x|AllTrim(x[2]) == "B19_NOMUSR"})] := Posicione("BD6", 1, xFilial("BD6")+M->B19_GUIA, "BD6_NOMUSR")
			For nInd := 1 To Len(aCols)
				If nInd <> n
					If aCols[nInd, aScan(aHeader, { |x| AllTrim(x[2]) == "B19_GUIA" })] == M->B19_GUIA
						Help("",1,"JAGRAVADO",,STR0002 + ; //"Guia já informada para este fornecedor/nota fiscal no item "
								aCols[nInd, aScan(aHeader, { |x| AllTrim(x[2]) == "B19_ITEM" })],3,0)
						lRet := .F.
						Exit
					EndIf
				EndIf
			Next nInd
			
			If lRet
				B19->(dbSetOrder(2))
				If B19->(MsSeek(xFilial("B19")+M->B19_GUIA))
					If B19->(B19_FORNEC+B19_LOJA+B19_DOC+B19_SERIE) <> M->(B19_FORNEC+B19_LOJA+B19_DOC+B19_SERIE)
						Help("",1,"JAGRAVADO",,STR0003 + CRLF + ; //"Guia já associada a outro Fornecedor/Nota Fiscal:"
									B19->B19_FORNEC + " " + B19->B19_LOJA + " " + B19->B19_DOC + " " + B19->B19_SERIE + " " + B19->B19_ITEM,3,0)
						lRet := .F.
					EndIf
				EndIf
			EndIf
		
		EndIf
		
	Else
	
		aCols[n, aScan(aHeader, {|x|AllTrim(x[2]) == "B19_NOMUSR"})] := ""
		
	EndIf
	
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL298TDOK  ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 12.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida o Fornecedor/Loja e o Documento/Serie apos o usuario  ³±±
±±³          ³ clicar no botao "OK"                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL298TDOK()

	Local lRet := .T.

	SA2->(dbSetOrder(1))
	If ! SA2->(MsSeek(xFilial("SA2")+M->B19_FORNEC+M->B19_LOJA))
		Help("",1,"REGNOIS",,STR0004,4,0) //"Fornecedor/Loja inválido!"
		lRet := .F.
	Else
		lRet := PL298VLDNF("2",.F., STR0005) //"Documento/Série Inválido para o Fornecedor/Loja informado!"
	EndIf         
	
	If lRet .And. INCLUI
		lRet := ExistChav("B19", M->(B19_DOC+B19_SERIE+B19_FORNEC+B19_LOJA))
	EndIf

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL298VLDNF ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 12.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida a Nota Fiscal/Serie informada e atualiza browse.      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL298VLDNF(cCpo, lAtual, cMensag)
	Local I__f := 0
	Local nInd
	Local lRet
	Local aNewCols        
	Local nPItem
	Local nPCod
	Local nPDesc
	Local nPNomU
	Local nQtdeNf 	:= 0
	Local nQtdeGuia	:= 0
	LOCAL i := 0
	Default cCpo    	:= "2"
	Default lAtual  	:= .T.         
	Default cMensag 	:= ""

	SF1->(DbSetOrder(1))
	If SF1->(MsSeek(xFilial("SF1")+M->B19_DOC+M->B19_SERIE+M->B19_FORNEC+M->B19_LOJA))
		lRet := .T.

		nPItem := aScan(aHeader, {|x|AllTrim(x[2]) == "B19_ITEM"})
		nPCod  := aScan(aHeader, {|x|AllTrim(x[2]) == "B19_COD"})
		nPDesc := aScan(aHeader, {|x|AllTrim(x[2]) == "B19_DESC"})
		nPNomU := aScan(aHeader, {|x|AllTrim(x[2]) == "B19_NOMUSR"})
		nPGuia := aScan(aHeader, {|x|AllTrim(x[2]) == "B19_GUIA"})

		If lAtual
			SD1->(DbSetOrder(1))
			SD1->(MsSeek(xFilial("SD1")+SF1->(F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)))
			nInd  := 0
			If INCLUI
				aCols := {}
			EndIf
			Do While SD1->(!Eof()) .And. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA) == xFilial("SD1")+SF1->(F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)
				If aScan(aCols, { |x| x[nPItem]+x[nPCod] == SD1->(D1_ITEM+D1_COD) }) == 0
					Store COLS Blank "B19" TO aNewCols FROM aHeader
					aAdd(aCols, aClone(aNewCols[1]))
					nInd := Len(aCols)
					aCols[nInd, nPItem] := SD1->D1_ITEM
					aCols[nInd, nPCod]  := SD1->D1_COD
					aCols[nInd, nPDesc] := Posicione("SB1", 1, xFilial("SB1")+SD1->D1_COD, "B1_DESC")
					aCols[nInd, nPNomU] := ""

				EndIf
				nQtdeNf+= SD1->D1_QUANT // quantidade das notas de entrada
				SD1->(DbSkip())
			EndDo
		Else
			Store COLS Blank "B19" TO aNewCols FROM aHeader
			SD1->(DbSetOrder(1))
			SD1->(MsSeek(xFilial("SD1")+SF1->(F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)))
			Do While SD1->(!Eof()) .And. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA) == xFilial("SD1")+SF1->(F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)
				aAdd(aCols, aClone(aNewCols[1]))
				nInd := Len(aCols)
				aCols[nInd, nPItem] := SD1->D1_ITEM
				aCols[nInd, nPCod]  := SD1->D1_COD
				aCols[nInd, nPDesc] := Posicione("SB1", 1, xFilial("SB1")+SD1->D1_COD, "B1_DESC")
				aCols[nInd, nPNomU] := ""
				nQtdeNf+= SD1->D1_QUANT // quantidade das notas de entrada
				SD1->(DbSkip())
			EndDo
			
		EndIf
		
		// Validando as Quantidades das Notas com as Guias, pois há clientes que tem uma nota com quantidades superior a 1 para atender a varios usuario
		// Exemplo: Uma nota fiscal contendo 10 DIUS para atender varios ususarios
		
		For i:=1 to Len(aCols)
			If !Empty(aCols[i,nPGuia])
				If BD6->(DbSeek(xfilial("BD6")+aCols[i,nPGuia]))
					nQtdeGuia+= BD6->BD6_QTDPRO // quantidade das GUIAS
				Endif
			Endif	
		Next i
		
		If nQtdeGuia > nQtdeNf .and. nQtdeNf <> 0 
			PL298DEL()
			MsgStop(STR0022) //"Não é possivel gravar devido a quantidade na Nota Fiscal ser menor que a quantidade de guias para atender. Exclua as Guias em excesso para gravar."
			lRet := .F.
		Endif
		
	Else
		If lAtual
			Store COLS Blank "B19" TO aCols FROM aHeader
		EndIf
		If cCpo == "1"
			lRet := .T.
		Else
			Help("",1,"REGNOIS",,cMensag,4, 0)
			lRet := .F.
		EndIf
	EndIf         
	               
	If lAtual .And. ValType(oGetDados) == "O"
		oGetDados:Refresh()
	EndIf
	
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLPESQGUIA ³ Autor ³ Sandro Hoffman Lopes ³ Data ³ 12.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa generica de pesquisa de guias                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLPESQGUIA()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define variaveis...                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local cChave     := Space(100)
	Local oDlgPesGui                       
	Local oTipoPes
	Local oSayGui
	Local nOpca      := 0
	Local aBrowGui   := {}
	Local aVetPad    := { { "ENABLE", "","","","","","",CtoD(""), 0 } }
	Local oBrowGui
	Local bRefresh   := { || If(!Empty(cChave),PLPQGUIA(AllTrim(cChave),Subs(cTipoPes,1,1),lChkChk,aBrowGui,aVetPad,oBrowGui),.T.), If( Empty(aBrowGui[1,2]) .And. !Empty(cChave),.F.,.T. )  }
	Local cValid     := "{|| Eval(bRefresh) }"
	Local bOK        := { || If(!Empty(cChave),(nLin := oBrowGui:nAt, nOpca := 1,oDlgPesGui:End()),Help("",1,"PLSMCON")) }
	Local bCanc      := { || nOpca := 3,oDlgPesGui:End() }
	Local oGetChave
	Local aTipoPes   := {}
	Local nOrdem     := 1
	Local cTipoPes   := ""
	Local oChkChk
	Local lChkChk    := .F.
	Local nLin       := 1
	Local aButtons 	 := {} 
	
	aBrowGui := aClone(aVetPad)
	If ExistBlock("PLSBUTDV")							
		aButtons := ExecBlock("PLSBUTDV",.F.,.F.)		
	EndIf												
	
	aTipoPes := { STR0006, STR0007, STR0008, STR0009 } //"1-Nome do Usuário"###"2-Matrícula do Usuário"###"3-Matrícula Antiga"###"4-Nr. da Autorização de Internação"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define dialogo...                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Define MsDialog oDlgPesGui Title STR0010 From 008.2,000 To 025,ndColFin Of GetWndDefault() //"Pesquisa de Guias"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta objeto que recebera o a chave de pesquisa  ...                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGetChave := TGet():New(020,103,{ | U | If( PCOUNT() == 0, cChave, cChave := U ) },oDlgPesGui,210,008 ,"@!S30",&cValid,Nil,Nil,Nil,Nil,Nil,.T.,Nil,.F.,Nil,.F.,Nil,Nil,.F.,Nil,Nil,cChave)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Browse...                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oBrowGui := TcBrowse():New( 043, 008, 378, 075,,,, oDlgPesGui,,,,,,,,,,,, .F.,, .T.,, .F., )
	
	oBrowGui:AddColumn(TcColumn():New("",Nil,;
	         Nil,Nil,Nil,Nil,055,.T.,.F.,Nil,Nil,Nil,.T.,Nil))
	         oBrowGui:ACOLUMNS[1]:BDATA     := { || aBrowGui[oBrowGui:nAt,1] }
	
	oBrowGui:AddColumn(TcColumn():New(STR0011,Nil,; //"Matrícula"
	         Nil,Nil,Nil,Nil,055,.F.,.F.,Nil,Nil,Nil,.F.,Nil))
	         oBrowGui:ACOLUMNS[2]:BDATA     := { || aBrowGui[oBrowGui:nAt,2] }
	
	oBrowGui:AddColumn(TcColumn():New(STR0012,Nil,; //"Matricula Antiga"
	         Nil,Nil,Nil,Nil,055,.F.,.F.,Nil,Nil,Nil,.F.,Nil))
	         oBrowGui:ACOLUMNS[3]:BDATA     := { || aBrowGui[oBrowGui:nAt,3] }
	
	oBrowGui:AddColumn(TcColumn():New(STR0013,Nil,; //"Nome do Usuário"
	         Nil,Nil,Nil,Nil,090,.F.,.F.,Nil,Nil,Nil,.F.,Nil))
	         oBrowGui:ACOLUMNS[4]:BDATA     := { || aBrowGui[oBrowGui:nAt,4] }
	
	oBrowGui:AddColumn(TcColumn():New(STR0014,Nil,; //"Nr Autorização"
	         Nil,Nil,Nil,Nil,070,.F.,.F.,Nil,Nil,Nil,.F.,Nil))     
	         oBrowGui:ACOLUMNS[5]:BDATA     := { || aBrowGui[oBrowGui:nAt,5] } 
	
	oBrowGui:AddColumn(TcColumn():New(STR0021,Nil,; //"Tipo de Guia"
	         Nil,Nil,Nil,Nil,070,.F.,.F.,Nil,Nil,Nil,.F.,Nil))     
	         oBrowGui:ACOLUMNS[6]:BDATA     := { || aBrowGui[oBrowGui:nAt,6] }	         
	
	oBrowGui:AddColumn(TcColumn():New(STR0015,Nil,; //"Procedimento"
	         Nil,Nil,Nil,Nil,040,.F.,.F.,Nil,Nil,Nil,.F.,Nil))     
	         oBrowGui:ACOLUMNS[7]:BDATA     := { || aBrowGui[oBrowGui:nAt,7] }
	
	oBrowGui:AddColumn(TcColumn():New(STR0016,Nil,; //"Descrição"
	         Nil,Nil,Nil,Nil,120,.F.,.F.,Nil,Nil,Nil,.F.,Nil))     
	         oBrowGui:ACOLUMNS[8]:BDATA     := { || aBrowGui[oBrowGui:nAt,8] }
	
	oBrowGui:AddColumn(TcColumn():New(STR0017,Nil,; //"Data Proced"
	         Nil,Nil,Nil,Nil,040,.F.,.F.,Nil,Nil,Nil,.F.,Nil))     
	         oBrowGui:ACOLUMNS[9]:BDATA     := { || aBrowGui[oBrowGui:nAt,9] }
	
	@ 020,008 COMBOBOX oTipoPes  Var cTipoPes ITEMS aTipoPes SIZE 090,010 OF oDlgPesGui PIXEL COLOR CLR_HBLUE
	@ 020,319 CHECKBOX oChkChk   Var lChkChk PROMPT STR0018 PIXEL SIZE 080, 010 OF oDlgPesGui //"Pesquisar Palavra Chave"
	
	oBrowGui:SetArray(aBrowGui)
	oBrowGui:bLDblClick := bOK
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativa o Dialogo...                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                     
	Activate MsDialog oDlgPesGui On Init Eval({ || EnChoiceBar(oDlgPesGui,bOK,bCanc,.F.,aButtons) }) 
	
	If nOpca == K_OK
	   If !Empty(aBrowGui[nLin,2])
	      BD6->(dbGoTo(aBrowGui[nLin,10]))
	   EndIf
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da Funcao...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(nOpca==K_OK)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLPQGUIA   ³ Autor ³ Sandro Hoffman Lopes ³ Data ³ 12.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa as guias na base de dados                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLPQGUIA(cChave,cTipoPes,lChkChk,aBrowGui,aVetPad,oBrowGui)

	Local aArea     := GetArea()
	Local cSQL      := ""
	Local cRetBA1
	Local cRetBD6
	Local cRetBE4
	Local cStrFil
	Local cAltCus
	Local aPL298GUI := {}
	
	If '"' $ cChave .Or. ;
	   "'" $ cChave
	   Aviso( STR0019, STR0020, { "Ok" }, 2 )
	   Return(.F.)
	EndIf   
	
	cRetBD6 := RetSQLName("BD6")
	cRetBE4 := RetSQLName("BE4")
	cRetBA1 := RetSQLName("BA1")                                                 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpa resultado...                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aBrowGui := {}
   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de Entrada para permitir a alteração da busca de guias.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock('PL298GUI')
		  aPL298GUI := ExecBlock('PL298GUI',.F.,.F.,{cChave,cTipoPes,lChkChk,aBrowGui})  
		  If ValType(aPL298GUI) =='A'
		  	aBrowGui := aClone(aPL298GUI)
		  EndIf	
	Else
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Efetua busca...                                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		cSQL := "SELECT BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, "
		cSQL += "       BD6_MATANT, "
		cSQL += "       BD6_NOMUSR, "
		cSQL += "       BD6_CODOPE, BD6_ANOINT, BD6_MESINT, BD6_NUMINT,BD6_TIPGUI,BE4_GUIINT, "
		cSQL += "       BD6_CODPAD, BD6_CODPRO, BD6_DESPRO, BD6_DATPRO, BD6.R_E_C_N_O_ AS RECBD6 "
		cSQL += "  FROM " + cRetBD6 + " BD6 "
		If cTipoPes == "1" // Nome do Usuario
			cSQL += ", " + cRetBE4 + " BE4 "
			cSQL += " WHERE "
			cSQL += "BE4_FILIAL = '"+xFilial("BE4")+"' AND "
			If lChkChk
				cSQL += "BE4_NOMUSR LIKE '%" + AllTrim(cChave) + "%' AND "
			Else
				cSQL += "BE4_NOMUSR LIKE '" + AllTrim(cChave) + "%' AND "
			EndIf
			cSQL += "BE4.D_E_L_E_T_ = ' ' AND "
			cSQL += "BD6_FILIAL = BE4_FILIAL AND "
			cSQL += "BD6_CODOPE = BE4_CODOPE AND "
			cSQL += "BD6_CODLDP = BE4_CODLDP AND "
			cSQL += "BD6_CODPEG = BE4_CODPEG AND "
			cSQL += "BD6_NUMERO = BE4_NUMERO AND "
			cSQL += "BD6_ORIMOV = BE4_ORIMOV AND "
		   //	cSQL += "BD6_SEQPF  = '  '       AND "
			cSQL += "BD6_TIPGUI  IN ('03','05') AND "
			cSQL += "BD6_FASE   IN ('1','2') AND "

			cSQL += "BD6.D_E_L_E_T_ = ' '"
			If FindFunction("PLSRESTOP")
				cStrFil := PLSRESTOP("U")   // retorna string com filtro para restricao do operador
				If !Empty(cStrFil)
					cSQL += " AND " + cStrFil
				EndIf
			EndIf
			cSQL += " ORDER BY BD6_FILIAL,BD6_NOMUSR "
		ElseIf cTipoPes == "2" // Matricula do Usuario    
			cSQL += ", " + cRetBE4 + " BE4 "
			cSQL += " WHERE "
			cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
			cSQL += "BE4_FILIAL = '"+xFilial("BE4")+"' AND "
			cSQL += "BE4.D_E_L_E_T_ = ' ' AND "
			cSQL += "BD6_FILIAL = BE4_FILIAL AND "
			cSQL += "BD6_CODOPE = BE4_CODOPE AND "
			cSQL += "BD6_CODLDP = BE4_CODLDP AND "
			cSQL += "BD6_CODPEG = BE4_CODPEG AND "
			cSQL += "BD6_NUMERO = BE4_NUMERO AND "
			cSQL += "BD6_ORIMOV = BE4_ORIMOV AND "
		   
			If lChkChk
				cSQL += "BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG LIKE '%" + AllTrim(cChave) + "%' AND "
			Else
				cSQL += "BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG LIKE '" + AllTrim(cChave) + "%' AND "
			EndIf
		   //	cSQL += "BD6_SEQPF  = '  '       AND "
			cSQL += "BD6_FASE   IN ('1','2') AND "
			cSQL += "BD6_TIPGUI  IN ('03','05') AND "
			cSQL += "BD6.D_E_L_E_T_ = ' '"
			If FindFunction("PLSRESTOP")
				cStrFil := PLSRESTOP("U")   // retorna string com filtro para restricao do operador
				If !Empty(cStrFil)
					cSQL += " AND " + cStrFil
				EndIf
			EndIf
			cSQL += " ORDER BY BD6_FILIAL,BD6_OPEUSR,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG "
		ElseIf cTipoPes == "3" // Matricula Antiga
			cSQL += ", " + cRetBA1 + " BA1 "      
			cSQL += ", " + cRetBE4 + " BE4 "
			cSQL += " WHERE "
			cSQL += "BE4_FILIAL = '"+xFilial("BE4")+"' AND "
			cSQL += "BE4.D_E_L_E_T_ = ' ' AND "
			cSQL += "BD6_FILIAL = BE4_FILIAL AND "
			cSQL += "BD6_CODOPE = BE4_CODOPE AND "
			cSQL += "BD6_CODLDP = BE4_CODLDP AND "
			cSQL += "BD6_CODPEG = BE4_CODPEG AND "
			cSQL += "BD6_NUMERO = BE4_NUMERO AND "
			cSQL += "BD6_ORIMOV = BE4_ORIMOV AND "
		   
			cSQL += "BA1_FILIAL = '"+xFilial("BA1")+"' AND "
			If lChkChk
				cSQL += "BA1_MATANT LIKE '%" + AllTrim(cChave) + "%' AND "
			Else
				cSQL += "BA1_MATANT LIKE '" + AllTrim(cChave) + "%' AND "
			EndIf
			cSQL += "BA1.D_E_L_E_T_ = ' ' AND "
			cSQL += "BD6_FILIAL = BA1_FILIAL AND "
			cSQL += "BD6_OPEUSR = BA1_CODINT AND "
			cSQL += "BD6_CODEMP = BA1_CODEMP AND "
			cSQL += "BD6_MATRIC = BA1_MATRIC AND "
			cSQL += "BD6_TIPREG = BA1_TIPREG AND "
			cSQL += "BD6_DIGITO = BA1_DIGITO AND "
			//cSQL += "BD6_SEQPF  = '  '       AND "
			cSQL += "BD6_FASE   IN ('1','2') AND "
			cSQL += "BD6_TIPGUI  IN ('03','05') AND "
			cSQL += "BD6.D_E_L_E_T_ = ' '"
			If FindFunction("PLSRESTOP")
				cStrFil := PLSRESTOP("U")   // retorna string com filtro para restricao do operador
				If !Empty(cStrFil)
					cSQL += " AND " + cStrFil
				EndIf
			EndIf
			cSQL += " ORDER BY BD6_FILIAL,BD6_OPEUSR,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG,BD6_DIGITO"
		ElseIf cTipoPes == "4" // Numero da Autorizacao de Internacao
			cSQL += ", " + cRetBE4 + " BE4 "
			cSQL += " WHERE "
			cSQL += "BE4_FILIAL = '"+xFilial("BE4")+"' AND "
			If lChkChk
				cSQL += "BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT LIKE '%" + AllTrim(cChave) + "%' AND "
			Else
				cSQL += "BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT LIKE '" + AllTrim(cChave) + "%' AND "
			EndIf
			cSQL += "BE4.D_E_L_E_T_ = ' ' AND "
			cSQL += "BD6_FILIAL = BE4_FILIAL AND "
			cSQL += "BD6_CODOPE = BE4_CODOPE AND "
			cSQL += "BD6_CODLDP = BE4_CODLDP AND "
			cSQL += "BD6_CODPEG = BE4_CODPEG AND "
			cSQL += "BD6_NUMERO = BE4_NUMERO AND "
			cSQL += "BD6_ORIMOV = BE4_ORIMOV AND "
			//cSQL += "BD6_SEQPF  = '  '       AND "
			cSQL += "BD6_FASE   IN ('1','2') AND "
			cSQL += "BD6_TIPGUI  IN ('03','05') AND "
			cSQL += "BD6.D_E_L_E_T_ = ' '"
			If FindFunction("PLSRESTOP")
				cStrFil := PLSRESTOP("U")   // retorna string com filtro para restricao do operador
				If !Empty(cStrFil)
					cSQL += " AND " + cStrFil
				EndIf
			EndIf
			cSQL += " ORDER BY BD6_FILIAL,BD6_NOMUSR "
		EndIf   
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada para customização da query de pesquisa                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If ExistBlock("PL298PESBD")
		   cSQL := ExecBlock("PL298PESBD",.F.,.F.,{cSQL})
		Endif

		
		PLSQuery(cSQL,"TrbPes")
		
		TrbPes->(DbGoTop())
		Do While ! TrbPes->(Eof())
			BR8->(dbSetOrder(1))
			If BR8->(MsSeek(xFilial("BR8")+TrbPes->(BD6_CODPAD+BD6_CODPRO)))
				cAltCus := BR8->BR8_ALTCUS
			Else
				cAltCus := ""
			EndIf
			If cAltCus == "1"    
			
				If TrbPes->BD6_TIPGUI='05'.and. !Empty(TrbPes->BE4_GUIINT)
				    BE4->(DbSeek(xFilial('BE4')+TrbPes->BE4_GUIINT))
					cNumAut:=BE4->BE4_CODOPE+"."+BE4->BE4_ANOINT+"."+BE4->BE4_MESINT+"."+BE4->BE4_NUMINT			
				Else
					cNumAut:=TrbPes->BD6_CODOPE+"."+TrbPes->BD6_ANOINT+"."+TrbPes->BD6_MESINT+"."+TrbPes->BD6_NUMINT
				Endif
			
			    TrbPes->(aAdd(aBrowGui, {  "ENABLE",;
											TrbPes->BD6_OPEUSR+"."+TrbPes->BD6_CODEMP+"."+TrbPes->BD6_MATRIC+"."+TrbPes->BD6_TIPREG+"-"+TrbPes->BD6_DIGITO,;
											TrbPes->BD6_MATANT,;
											TrbPes->BD6_NOMUSR,;
											cNumAut,;
											If(TrbPes->BD6_TIPGUI=='03',"Solicitação de Internação","Resumo de internação"),;
											TrbPes->BD6_CODPRO,;
											TrbPes->BD6_DESPRO,;
											TrbPes->BD6_DATPRO,; 
											TrbPes->RECBD6 }))
			EndIf
			TrbPes->(DbSkip())
		EndDo
		      
		TrbPes->(DbCloseArea()) 
	
	EndIf 
	
	RestArea(aArea)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Testa resultado da pesquisa...                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aBrowGui) == 0
		aBrowGui := aClone(aVetPad)   
	EndIf       
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza browse...                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oBrowGui:nAt := 1 // Configuro nAt para um 1 pois estava ocorrendo erro de "array out of bound" qdo se fazia
	                  // uma pesquisa mais abrangante e depois uma nova pesquisa menos abrangente
	                  // Exemplo:
	                  // 1a. Pesquisa: "A" - Tecle <END> para ir ao final e retorne ate a primeira linha do browse
	                  // (via seta para cima ou clique na primeira linha)
	                  // 2a. Pesquisa: "AV" - Ocorria o erro
	oBrowGui:SetArray(aBrowGui)
	oBrowGui:Refresh() 
	oBrowGui:SetFocus()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX3 ºAutor  ³Darcio Sporl        º Data ³  06/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta o arquivo SX3.                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX3()
Local aArea		:= GetArea()
Local aAreaSX3	:= SX3->(GetArea())

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("B19_DOC")
	If Empty(SX3->X3_GRPSXG) .OR. SX3->X3_GRPSXG <> '018'
		SX3->(RecLock("SX3", .F.))
			SX3->X3_GRPSXG := '018'
		SX3->(MsUnLock())
	EndIf
EndIf

RestArea(aArea)
RestArea(aAreaSX3)
Return


/*/{Protheus.doc} FoundAut
Informa se a guia enviada nas transacoes TISS Online foi encontrada
@author nayland
@since 19/04/2017
@version undefined
@param 
/*/

Function PL298DEL()

Local i := 0
Local aColsBkp:={}
Local nPGuia := aScan(aHeader, {|x|AllTrim(x[2]) == "B19_GUIA"})

For i:=1 to Len(aCols)
	If Len(aCols) > 1 // somente quando tiver masi de um item
		If  i <> oGetDados:oBrowse:nat .and. !Empty(aCols[i,nPGuia]) 
			aadd(aColsBkp,aCols[i])
		Endif
	Endif	
Next i

If Len(aCols) > 1
	aCols:={}
	aCols:= aClone(aColsBkp)
Endif
	
If Len(aCols) = 0
	PL298VLDNF(nil, .T.,nil)
Endif


oGetDados:Refresh()

Return


