#INCLUDE "MNTA735.ch"
#INCLUDE "PROTHEUS.CH"

#DEFINE _nVERSAO 19 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTA735  ³ Autor ³ Vitor Emanuel Batista ³ Data ³11/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Geracao de Check List                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Manutencao de Ativos                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA735()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Guarda conteudo e declara variaveis padroes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

Private aRotina   := MenuDef()
Private cCADASTRO := STR0001//"Check List"
Private aCHKDEL   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta dicionario de dados     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//AjustaX3()
/*Alterações realizadas pela função Ajusta SX3 foram repassadas para o MNTUTIL*/

aCHOICE := {}
aVARNAO := {}

aGETNAO := { { "TTG_CHECK"  , "M->TTF_CHECK"  }}

cGETWHILE := "TTG_FILIAL == xFilial('TTG') .And. TTG->TTG_CHECK == M->TTF_CHECK"
cGETMAKE  := "TTF->TTF_CHECK"
cGETKEY   := "M->TTF_CHECK + M->TTG_ETAPA"
cGETALIAS := "TTG"
cTUDOOK   := "AllwaysTrue()"
cLINOK    := "AllwaysTrue()"


dbSelectArea("TTF")
mBrowse(6,1,22,75,"TTF")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna conteudo de variaveis padroes       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT735INC ³ Autor ³ Vitor Emanuel Batista ³ Data ³11/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclusao de Check List                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA735                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT735INC()
Local xP
Local oDlg, oPanel, oEnchoice, oMenu
Local nCnt
Local aNaoTTF
Local aNaoTTG := {"TTG_CHECK","TTG_EVENTO","TTG_NOMETA","TTG_NUMERO","TTG_SERVIC","TTG_CRITIC","TTG_ETAPA"}
Local cSeqFam

//Variaveis de Largura/Altura da Janela
Local aSize := MsAdvSize(,.f.,430)
Local aObjects := {}

Aadd(aObjects,{100,100,.t.,.t.})
Aadd(aObjects,{100,100,.t.,.t.})

aInfo := {aSize[1],aSize[2],aSize[3],aSize[4],0,0}
aPosObj := MsObjSize(aInfo, aObjects,.t.)

Private lSeqFam := NGCADICBASE("TTD_SEQFAM","A","TTD",.F.) .And. NGRETORDEM("SIX","TTE_FILIAL+TTE_CODFAM+TTE_TIPMOD+TTE_SEQFAM+TTE_ETAPA",.T.) != 0
Private oGet := Nil
Private nOk, nETAPA, nDESCR, nCRITI, nUsado,nOldUsado

Private lPlaca    := NGCADICBASE('T9_PLACA','D','ST9',.F.)
Private aVETINR   := {}
Private lInverte  := .F.
Private nOpca     := 0
Private nOrd      := If(lSeqFam,3,1)
Private nRecnoTTD := 0

If !NGVERUTFR()
	aNaoTTF := {"TTF_PLACA"}
EndIf

Private aCHOICE := NGCAMPNSX3("TTF",aNaoTTF)

RegToMemory("TTF",.T.)
If PswSeek(If(Len(RetCodUsr()) > 15,cUsername,Substr(cUsuario,7,15)))
    cRamal := PswRet(1) [1][20]
	M->TTF_RAMAL := If(Empty(cRamal),M->TTF_RAMAL,cRamal)
EndIf

cSeqFam := If(lSeqFam,M->TTF_SEQFAM,"")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Private cCheck    := M->TTF_CHECK := GETSXENUM('TTF','TTF_CHECK')
Private cCadastro := STR0001+ " -> "+M->TTF_CHECK //"Check List "
Private aTELA[0][0],aGETS[0]

Store  0  to M->TTF_POSCON, M->TTF_POSCO2, nOpc
Store dDataBase to M->TTF_DATA
Store Time()    to M->TTF_HORA
Store .F.       to lCONT1,lCONT2


nUsado	:= 0
nItens	:= 0
aHeader	:= {}
aHeader2 := CABECGETD("TTG",aNaoTTG)
aCols		:= {}
nOpcx		:= 3

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("TTD_TIPMOD")
nUsado:=nUsado+1
AADD(aHeader,{ STR0038,x3_campo,"@!",3,0,"",x3_usado,"C",x3_arquivo,x3_context} ) //"Problema"

dbSeek("TTE_NOMETA")
nUsado:=nUsado+1
AADD(aHeader,{ STR0002,x3_campo,x3_picture,6,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,"V"} )//"Etapa"

dbSeek("TTE_NOMETA")
nUsado:=nUsado+1
AADD(aHeader,{ STR0003,x3_campo,x3_picture,50,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,"V"} )//"Descrição"

dbSeek("TTG_CRITIC")
nUsado:=nUsado+1
Aadd(aHeader,{ TRIM(x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context})

nOldUsado := nUsado
nOk    := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TTD_TIPMOD" })
nETAPA := aSCAN(aHEADER, {|x| X[1] == STR0002 })  //"Etapa"
nDESCR := aSCAN(aHEADER, {|x| X[1] == STR0003 }) //"Descrição"
nCRITI := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TTG_CRITIC" })

For nCnt := 1 to Len(aHeader2)
	aAdd( aHeader, aClone(aHeader2[nCnt]) )
Next nCnt

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para modificar propriedades do aHeader      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("MNTA7357")
	ExecBlock("MNTA7357",.F.,.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Check-List em branco                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({ |lEnd| MNT735LIST(M->TTF_CODFAM,M->TTF_TIPMOD,cSeqFam) }, STR0004) //"Aguarde ..Processanto Etapas"

lRefresh := .t.

Define MsDialog oDlg Title cCadastro From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd Pixel
	oDlg:lEscClose := .F.

	oPanel := TPanel():New(0,0,,oDlg,,,,,,0,0,.t.,.t.)
		oPanel:Align := CONTROL_ALIGN_ALLCLIENT

		oEnchoice := Msmget():New('TTF', TTF->(Recno()), 3,,,,aCHOICE,aPosObj[1],,3,,,,oPanel)
		  oEnchoice:oBox:Align := CONTROL_ALIGN_TOP

	oGet := MsGetDados():New(0,0,0,0,3,"MNT735LINOK()","MNT735LINOK()","",.T.,,,.T.,nItens,,,,,oPanel)
		oGet:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	If Len(aSMenu)   > 0
		NGPOPUP(aSMenu,@oMenu,oPanel)
		//oDlg:bRClicked   := { |o,x,y| oMenu:Activate(x,y,oDlg)}
		oPanel:bRClicked := { |o,x,y| oMenu:Activate(x,y,oPanel)}
	EndIf

Activate MsDialog oDlg On Init EnchoiceBar(oDlg,{||nOpca:=1,If(Obrigatorio(aGets,aTela) .And. MNT735TUDOK(),oDlg:End(),nOpca:=0)},{|| nOpca:=2,oDlg:End()},,)

If nOpca == 1
	MNT735GRAV()
Else
	RollbackSx8()
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT735LIST³ Autor ³ Vitor Emanuel Batista ³ Data ³11/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta detalhes do Check List                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA735                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MNT735LIST(cCODFAM,cTIPMOD,cSeqFam)
Local cKeyTTE   := cCODFAM+cTIPMOD
Local cWhileTTE := "TTE->TTE_FILIAL + TTE->TTE_CODFAM + TTE->TTE_TIPMOD"
Local nY

nUsado := nOldUsado
nItens := 0
aCols  := {}

Default cSeqFam := ""

cKeyTTE   += If(lSeqFam,cSeqFam,"")
cWhileTTE += If(lSeqFam," + TTE->TTE_SEQFAM","")

dbSelectArea("TTE")
dbSetOrder(nOrd)
If dbSeek(xFilial("TTE") + cKeyTTE)
	While !Eof() .And. &(cWhileTTE) == xFilial('TTE') + cKeyTTE
		//Filtra para preencher o aCOLS apenas com os registros da sequência da família, ou se o campo (TTF_SEQFAM) estiver
		// vazio traz todas as etapas cadastradas para a família e modelo do bem selecionado
		If ( ( M->TTF_SEQFAM == "   " ) .Or. ( M->TTF_SEQFAM == TTE->TTE_SEQFAM ) )
			aAdd(aCOLS,Array(nUsado:= Len(aHeader)+1))
			nCnt := Len(aCols)
			aCols[nCnt][nOk] := Space(1)
			aCols[nCnt][nETAPA] := TTE->TTE_ETAPA
			aCols[nCnt][nDESCR] := NGSEEK("TPA",TTE->TTE_ETAPA,1,"Subst(TPA->TPA_DESCRI,1,40)")
			aCOLS[nCnt][nCRITI] := ''
			If Len(aHeader)> 4
				For nY := 5 to Len(aHeader)
		   		If aHeader[nY][8] == "N"
		   	 		aCols[nCnt][nY] := 0
		   	 	Else
		   	 		aCols[nCnt][nY] := Space(aHeader[nY][4])
		   	 	EndIf
				Next
			EndIf
			aCOLS[nCnt][ len(aCOLS[nCnt]) ] := .F.
		EndIf
		nItens++
		dbSelectArea("TTE")
		dbSkip()
	End
Else
	aAdd(aCols,Array(nUsado := Len(aHeader)+1))
	nCnt := Len(aCols)
	aCols[nCnt][nOk] := Space(1)
	aCols[nCnt][nETAPA] := ''
	aCols[nCnt][nDESCR] := ''
	aCOLS[nCnt][nCRITI] := ''
	If Len(aHeader)> 4
		For nY := 5 to Len(aHeader)
	   	If aHeader[nY][8] == "N"
	   		aCols[nCnt][nY] := 0
	   	Else
	   		aCols[nCnt][nY] := Space(aHeader[nY][4])
	   	EndIf
		Next
	EndIf
	aCOLS[nCnt][ len(aCOLS[nCnt]) ] := .F.
	nItens++
EndIf

If Type("oGet") == "O"
	oGet:oBrowse:Refresh()
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT735GRAV³ Autor ³ Vitor Emanuel Batista ³ Data ³13/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava dados nas tabelas TTF e TTG                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA735                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MNT735GRAV()
Local x, y, j, nOS, nSS, nETA
Local cETAPA, cCRITI, cEvento, cServico
Local aOS := {}
Local aSS := {}
Local cSeek := ""
Local cGERAPREV := AllTrim(GETMv("MV_NGGERPR"))
Private lBloqTMS := .F. //UTILIZADO EM PONTO DE ENTRADA (MNTA7358)
Private cMVOBS  := GetMV("MV_NGOBCHK")
Private lRETCON1, lRETCON2
Private lSeqFam := NGCADICBASE("TTD_SEQFAM","A","TTD",.F.) .And. NGRETORDEM("SIX","TTE_FILIAL+TTE_CODFAM+TTE_TIPMOD+TTE_SEQFAM+TTE_ETAPA",.T.) != 0

Store .F. to lRETCON1, lRETCON2
Store " " to cETAPA, cCRITI

cSeek := IIF(lSeqFam,M->TTF_CODFAM+M->TTF_TIPMOD+M->TTF_SEQFAM,M->TTF_CODFAM+M->TTF_TIPMOD)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Coloca o Ponteiro do Mouse em Estado de Espera               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorWait()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Confirmando a Numeracao Automatica                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ConfirmSX8()

dbSelectArea("TTF")
RecLock("TTF",.T.)
For x := 1 To FCount()
	y := "M->" + FieldName(x)
	FieldPut(x, &y.)
Next ny
TTF->TTF_FILIAL := xFilial("TTF")
TTF->TTF_POSCON := If(lCONT1,M->TTF_POSCON,0)
TTF->TTF_POSCO2 := If(lCONT2,M->TTF_POSCO2,0)
MsUnLock("TTF")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para adicionar dados na tabela TTF          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("MNTA7351")
	ExecBlock("MNTA7351",.F.,.F.)
EndIf

For x := 1 to Len(aCols)
	If !Empty(aCols[x][nOk]) .And. !aCols[x][Len(aCols[x])]
		cETAPA 		:= aCols[x][nETAPA]
		cCRITI 		:= aCols[x][nCRITI]
 		cEvento 	:= ""
      	cServico	:= ""
//     	cSeek += If(lSeqFam,M->TTF_SEQFAM,"")
		dbSelectArea("TTE")
		dbSetOrder(nOrd)
		dbSeek(xFilial("TTE") + cSeek + cETAPA)

		If cCRITI == 'A'  //CRITICIDADE ALTA
			cEvento := TTE->TTE_ALTA

			If TTE->TTE_ALTA == 'O' //GERA O.S
				cServico := TTE->TTE_SERVIC
			EndIf

		ElseIf cCRITI == 'M' //CRITICIDADE MEDIA
			cEvento := TTE->TTE_MEDIA

			If TTE->TTE_MEDIA == 'O' //GERA O.S
				cServico := TTE->TTE_SERVIC
			EndIf

		ElseIf cCRITI == 'B'//CRITICIDADE BAIXA
			cEvento := TTE->TTE_BAIXA

			If TTE->TTE_BAIXA == 'O' //GERA O.S
				cServico := TTE->TTE_SERVIC
			EndIf

		EndIf

		TTG->(dbSetOrder(1))
		RecLock("TTG",.T.)
		For j:=1 to FCount()
			If "_FILIAL"$Upper(FieldName(j))
				FieldPut(j, xFilial("TTG"))
			ElseIf "_CHECK"$Upper(FieldName(j))
				FieldPut(j, M->TTF_CHECK)
			ElseIf "_ETAPA"$Upper(FieldName(j))
				FieldPut(j, cETAPA)
			ElseIf "_CRITIC"$Upper(FieldName(j))
				FieldPut(j, cCRITI)
			ElseIf "_EVENTO"$Upper(FieldName(j))
				FieldPut(j, cEvento)
			ElseIf "_SERVIC"$Upper(FieldName(j))
				FieldPut(j, cServico)
			ElseIf (nPos := aScan(aHeader, {|x| Trim(Upper(x[2])) == Trim(Upper(FieldName(j))) }) ) > 0
				FieldPut(j, aCols[x][nPos])
			Endif
		Next j

		MsUnLock("TTG")

	EndIf
Next

TTG->(dbSeek(xFilial("TTG")+M->TTF_CHECK))
While !Eof() .And. xFilial("TTG") == TTG->TTG_FILIAL .And. TTG->TTG_CHECK == M->TTF_CHECK

	If TTG->TTG_EVENTO == 'S' //Gerar S.S
		aAdd(aSS,{TTG->TTG_ETAPA,TTG->TTG_CRITIC})
	ElseIf TTG->TTG_EVENTO == 'O' //Gerar O.S
		If (nPos := aSCAN(aOS, {|x| x[1] == TTG->TTG_SERVICO }) ) > 0
			aAdd(aOS[nPos],TTG->TTG_ETAPA)
		Else
			aAdd(aOS,{TTG->TTG_SERVICO,TTG->TTG_ETAPA})
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para adicionar dados na tabela TTG          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("MNTA7352")
		ExecBlock("MNTA7352",.F.,.F.)
	EndIf
	TTG->(dbSkip())
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para realizar gravações em outras tabelas   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("MNTA7358")
	ExecBlock("MNTA7358",.F.,.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera Ordem de Servico Corretiva                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({ |lEnd| MNTA735OS(aOS) }, STR0039 ) //"Aguarde ..Gerando Ordem de Serviço Corretiva.."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera Solicitacao de Servico                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({ |lEnd| MNTA735SS(aSS) }, STR0040 ) //"Aguarde ..Gerando Ordem de Serviço Corretiva.."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza contadores                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCONT1 .And. !Empty(M->TTF_POSCON)
	NGTRETCON(M->TTF_CODBEM,M->TTF_DATA,M->TTF_POSCON,M->TTF_HORA,1,,.T.)
	//GERAR O.S AUTOMATICA POR CONTADOR
	If (cGERAPREV = "S" .Or. cGERAPREV = "C")
		If NGCONFOSAUT(cGERAPREV)
			NGGEROSAUT(M->TTF_CODBEM,M->TTF_POSCON)
		EndIf
	EndIf
EndIf

If lCONT2 .And. !Empty(M->TTF_POSCO2)
	NGTRETCON(M->TTF_CODBEM,M->TTF_DATA,M->TTF_POSCO2,M->TTF_HORA,2,,.T.)
	//GERAR O.S AUTOMATICA POR CONTADOR
	If (cGERAPREV = "S" .Or. cGERAPREV = "C")
		If NGCONFOSAUT(cGERAPREV)
			NGGEROSAUT(M->TTF_CODBEM,M->TTF_POSCO2)
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura o Estado do Cursor                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorArrow()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA735OS ³ Autor ³ Vitor Emanuel Batista ³ Data ³13/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera Ordem de Servico Corretiva                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA735                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MNTA735OS(aOS)
Local cMEMOSTJ
Local nOS, x
Local cSerefor  := Alltrim(GETMV("MV_NGSEREF"))
Local cSercons  := Alltrim(GETMV("MV_NGSECON"))

ProcRegua(Len(aOS))
For nOS := 1 to Len(aOS)
	IncProc()

	If Alltrim(aOS[nOS][1]) <> Alltrim(cSerefor) .and. Alltrim(aOS[nOS][1]) <> Alltrim(cSercons)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera Ordem de Servico Corretiva                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRetorno := NGGERAOS('C',dDataBase,M->TTF_CODBEM,aOS[nOS][1],,'N','N','N')
		If aRetorno[1][1] == 'N'
			MsgStop(aRetorno[1][2],STR0020)
		Else
	        dbSelectArea("STJ")
	        dbSetOrder(1)
			dbSeek(xFilial("STJ")+aRetorno[1][3]+'000000')
			RecLock("STJ",.F.)
			cMEMOSTJ := STR0017+M->TTF_CHECK+"." //"Ordem de Serviço aberta pelo Check List Nº"

			If cMVOBS $ '1/3'
				If !Empty(M->TTF_OBS)
					cMEMOSTJ += Chr(13)+Chr(10)+Chr(13)+Chr(10)
					cMEMOSTJ += STR0041 +Chr(13)+Chr(10)+ M->TTF_OBS //"Observações do Check-List: "
				EndIf
			EndIf

			If lCONT1 .And. !Empty(M->TTF_POSCON)
				STJ->TJ_HORACO1 := M->TTF_HORA
				STJ->TJ_POSCONT := M->TTF_POSCON
			EndIf

			If lCONT2 .And. !Empty(M->TTF_POSCO2)
				STJ->TJ_HORACO2 := M->TTF_HORA
				STJ->TJ_POSCON2 := M->TTF_POSCO2
			EndIf

			If NGCADICBASE("TJ_MMSYP","A","STJ",.F.)
				  MsMM(,80,,cMEMOSTJ,1,,,"STJ","TJ_MMSYP")
			Else
				  STJ->TJ_OBSERVA := cMEMOSTJ
			EndIf
		        MsUnlock("STJ")

			For x := 2 to Len(aOS[nOS])
				TTG->(dbSeek(xFilial("TTG")+M->TTF_CHECK+aOS[nOS][x]))
				RecLock("TTG",.F.)
				TTG->TTG_NUMERO := aRetorno[1][3]
				MsUnLock("TTG")

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava Etapas Relacionada a Ordem de Servico                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    	RecLock("STQ",.T.)
				STQ->TQ_FILIAL  := xFilial("STQ")
				STQ->TQ_ORDEM   := aRetorno[1][3]
				STQ->TQ_PLANO   := '000000'
				STQ->TQ_TAREFA  := '0'
				STQ->TQ_ETAPA   := aOS[nOS][x]
		    	MsUnLock("STQ")

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ponto de entrada para adicionar dados nas tabelas STQ        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("MNTA7353")
					ExecBlock("MNTA7353",.F.,.F.)
				EndIf
			Next
		EndIf
	Else
		MsgStop(STR0044)
	EndIf
Next

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA735SS ³ Autor ³ Vitor Emanuel Batista ³ Data ³13/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera Solicitacao de Servico                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA735                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MNTA735SS(aSS)
Local cMEMOTQB,cMEMOPROB, cCodSS
Local x

ProcRegua(Len(aSS))
If Len(aSS) > 0
	MNT280CPO(1,3)
	MNT280REG(3,,a280Memos)

	cMEMOPROB := STR0042//'Problema(s):'
	For x := 1 to Len(aSS)
		IncProc()
		dbSelectArea("TTG")
		dbSetOrder(1)
		dbSeek(xFilial("TTG")+M->TTF_CHECK+aSS[x][1])
		RecLock("TTG",.F.)
		TTG->TTG_NUMERO := M->TQB_SOLICI
		MsUnLock("TTG")
		cMEMOPROB += Chr(13)+Chr(10) + aSS[x][1] + " - " + AllTrim(NGSEEK("TPA",aSS[x][1],1,"Subst(TPA->TPA_DESCRI,1,40)")) + Space(1)
		cMEMOPROB += "(" + NGRETSX3BOX("TTG_CRITIC",aSS[x][2]) + ")"
	Next x

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera Solicitacao de Servico                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M->TQB_CODBEM  := M->TTF_CODBEM
	M->TQB_TIPOSS  := "B"
	M->TQB_CCUSTO  := NGSEEK("ST9",M->TTF_CODBEM,1,"T9_CCUSTO")
	M->TQB_LOCALI  := NGSEEK("ST9",M->TTF_CODBEM,1,"T9_LOCAL")
	M->TQB_CENTRA  := NGSEEK("ST9",M->TTF_CODBEM,1,"T9_CENTRAB")
	M->TQB_DTABER  := dDataBase
	M->TQB_HOABER  := Time()
	M->TQB_SOLUCA  := "A"
	M->TQB_USUARI  := cUsername
	M->TQB_CDSOLI  := RetCodUsr()
	M->TQB_RAMAL   := M->TTF_RAMAL

	cMEMOTQB := STR0018+M->TTF_CHECK+"." +Chr(13)+Chr(10)+Chr(13)+Chr(10) //"Solicitação de Serviço aberta pelo Check List Nº"
	cMEMOTQB += cMEMOPROB

	If cMVOBS $ "2/3" .and. !Empty(M->TTF_OBS)
		cMEMOTQB += Chr(13)+Chr(10)+Chr(13)+Chr(10)
		cMEMOTQB += STR0041 +Chr(13)+Chr(10)+ M->TTF_OBS //"Observações do Check-List: "
	EndIf

	M->TQB_DESCSS  := cMEMOTQB

	cCodSS := MNT280GRV(1, 3, , a280Memos)

	dbSelectArea("TQB")
	dbSetOrder(1)
	dbSeek(xFilial("TQB")+cCodSS)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para adicionar dados na tabela TQB          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("MNTA7354")
		ExecBlock("MNTA7354",.F.,.F.)
	EndIf
EndIf

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT735BEM ³ Autor ³ Vitor Emanuel Batista ³ Data ³11/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida campo Frota                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA735                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MNT735BEM(cCODBEM)

Local cSeqFam := If(lSeqFam, M->TTF_SEQFAM, "")

M->TTF_CODBEM := cCODBEM

/*
If Empty(M->TTF_CODBEM)
	If(lPlaca,M->TTF_PLACA   := Space(nPLACA),)
	M->TTF_CODFAM := Space(nCODFAM)
	M->TTF_TIPMOD := Space(nTIPMOD)

	M->TTF_NOMBEM 	:= Space(Len(TTF->TTF_NOMBEM))
	M->TTF_NOMFAM 	:= Space(Len(TTF->TTF_NOMFAM))
	M->TTF_DESMOD 	:= Space(Len(TTF->TTF_DESMOD))
	M->TTF_POSCON	:= 0
	M->TTF_POSCO2 	:= 0
	lCONT1   		:= .F.
	lCONT2   		:= .F.

	If lSeqFam
		M->TTF_SEQFAM := Space(Len(TTF->TTF_SEQFAM))
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Check-List em branco                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MNT735LIST(M->TTF_CODFAM,M->TTF_TIPMOD,cSeqFam)

	Return .T.
EndIf
*/

DbSelectArea("ST9")
DbSetOrder(1)
If !DbSeek(xFilial("ST9")+M->TTF_CODBEM)
	Help(" ",1,"REGNOIS")
	Return .F.
EndIf

DbSelectArea("TPE")
DbSetOrder(1)

lCONT2 := DbSeek(xFilial("TPE")+M->TTF_CODBEM)
lCONT1   := ST9->T9_TEMCONT == 'S'

M->TTF_CODFAM := ST9->T9_CODFAMI
M->TTF_TIPMOD := ST9->T9_TIPMOD
M->TTF_NOMBEM := NGSEEK("ST9",M->TTF_CODBEM,1,"SubStr(ST9->T9_NOME, 1, 20)")
M->TTF_NOMFAM := NGSEEK("ST6",M->TTF_CODFAM,1,"SubStr(ST6->T6_NOME, 1, 30)")
M->TTF_DESMOD := NGSEEK("TQR",M->TTF_TIPMOD,1,"SubStr(TQR->TQR_DESMOD, 1, 40)")

M->TTF_POSCON := 0
M->TTF_POSCO2 := 0

If lPlaca

	M->TTF_PLACA   := ST9->T9_PLACA

EndIf

If lSeqFam

	M->TTF_SEQFAM := Space(Len(TTF->TTF_SEQFAM))

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Check-List para preenchimento                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MNT735LIST(M->TTF_CODFAM,M->TTF_TIPMOD,cSeqFam)

lRefresh := .t.
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT735FUNC³ Autor ³ Vitor Emanuel Batista ³ Data ³11/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida campo Executante                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA735                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT735FUNC()

If Empty(M->TTF_CODFUN)

	M->TTF_NOMFUN := Space(Len(M->TTF_NOMFUN))
	Return .T.

EndIf

If !ExistCpo('ST1',M->TTF_CODFUN)
	Help(" ",1,"REGNOIS")
	Return .F.
EndIf

M->TTF_NOMFUN := NGSEEK("ST1",M->TTF_CODFUN,1,"SubStr(ST1->T1_NOME,1,35)")

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT735PLA ³ Autor ³ Vitor Emanuel Batista ³ Data ³11/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida campo Placa                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA735                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT735PLA()

If Empty(M->TTF_PLACA)
	Return .T.
EndIf

dbSelectArea("ST9")
dbSetOrder(14)
If !dbSeek(M->TTF_PLACA)
	MsgStop(STR0022,STR0020) //"Placa não Encontrada."
	Return .F.
EndIf

M->TTF_CODBEM  := ST9->T9_CODBEM
If !MNT735BEM(M->TTF_CODBEM)
	Return .F.
EndIf

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT735OK  ³ Autor ³Vitor Emanuel Batista  ³ Data ³12/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca uma etapa do check list                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA735                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT735OK()

If INCLUI .And. cPrograma == 'MNTA735'
	If !Empty(aCols[n][nETAPA])
		If !Empty(aCols[n][nOK])
			aCols[n][nCRITI] := ''
			aCols[n][nOK]    := ''
		Else
			aCols[n][nOK]    := Space(10)+'X'
		Endif
	EndIf
	lRefresh := .t.
	Return .f.
Endif

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT735LINOK³Autor ³Vitor Emanuel Batista  ³ Data ³12/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida linha                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA735                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT735LINOK()

	Local lOS      := .F.
	Local lSS      := .F.
	Local lER      := .F.
	Local cKeyTTE  := If(lSeqFam,M->TTF_CODFAM+M->TTF_TIPMOD+M->TTF_SEQFAM+aCols[n][nETAPA],M->TTF_CODFAM+M->TTF_TIPMOD+aCols[n][nETAPA])

	If !Empty(aCols[n][nCRITI])
		aCols[n][nOk] := Space(10)+'X'
	EndIf

	If nRecnoTTD > 0

		dbSelectArea("TTD")
		dbgoTo(nRecnoTTD)
		cKeyTTE   := If(lSeqFam,TTD->TTD_CODFAM+TTD->TTD_TIPMOD+TTD->TTD_SEQFAM+aCols[n][nETAPA],TTD->TTD_CODFAM+TTD->TTD_TIPMOD+aCols[n][nETAPA])

	EndIf

	If !Empty(aCols[n][nOk])
		If Empty(aCols[n][nCRITI])
			MsgStop(STR0023,STR0020) //"Não foi informada a criticidade da Etapa"
			Return .F.
		EndIf

		dbSelectArea("TTE")
		dbSetOrder(nOrd)
		dbSeek(xFilial("TTE")+cKeyTTE)
		If aCols[n][nCRITI] == 'A'
			lOS := If(TTE->TTE_ALTA == 'O',.T.,.F.)
			lSS := If(TTE->TTE_ALTA == 'S',.T.,.F.)
			lER := If(Empty(TTE->TTE_ALTA),.T.,.F.)
		ElseIf aCols[n][nCRITI] == 'M'
			lOS := If(TTE->TTE_MEDIA == 'O',.T.,.F.)
			lSS := If(TTE->TTE_MEDIA == 'S',.T.,.F.)
			lER := If(Empty(TTE->TTE_MEDIA),.T.,.F.)
		ElseIf aCols[n][nCRITI] == 'B'
			lOS := If(TTE->TTE_BAIXA == 'O',.T.,.F.)
			lSS := If(TTE->TTE_BAIXA == 'S',.T.,.F.)
			lER := If(Empty(TTE->TTE_BAIXA),.T.,.F.)
		EndIf

		If lER
			MsgStop(STR0043,STR0037) //"Não existe nenhum Evento para a criticidade informada!"
			aCols[n][nCRITI] := ''
			aCols[n][nOk]    := ''
			oGet:oBrowse:Refresh()
			Return .F.
		EndIf

		If lOS
			If !NGOSABRVEN(M->TTF_CODBEM,TTE->TTE_SERVIC,.T.,.T.,.T.) .Or. ;
			   !NGMNTOSCO('B',M->TTF_CODBEM,TTE->TTE_SERVIC,M->TTF_DATA,'Val(STJ->TJ_PLANO) = 0')
				aCols[n][nCRITI] := ''
				aCols[n][nOk]    := ''
				oGet:oBrowse:Refresh()
				Return .F.
			Endif
		EndIf

		If lSS
			If Empty(M->TTF_RAMAL) .And. X3OBRIGAT("TQB_RAMAL")
				MsgAlert(STR0024,STR0020) //"Deverá ser preenchido o Ramal, quando existir criticidade que Gere SS"
				aCols[n][nCRITI] := ''
				aCols[n][nOk]    := ''
				oGet:oBrowse:Refresh()
				Return .F.
			EndIf
		EndIf

	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para validar a linha em questao             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("MNTA7355")
		Return ExecBlock("MNTA7355",.F.,.F.)
	EndIf

 Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT735TUDOK³Autor ³Vitor Emanuel Batista  ³ Data ³12/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se todos os dados estao OK para inclusao          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA735                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT735TUDOK()

If Empty(M->TTF_CODBEM)
	MsgAlert(STR0027,STR0020) //"Informe o Bem"
	Return .F.
EndIf

dbSelectArea("TTE")
dbSetOrder(nOrd)
If !dbSeek(xFilial("TTE")+M->TTF_CODFAM+TTD->TTD_TIPMOD)
   	MsgAlert(STR0028,STR0020) //"Não existe Check List Padrão da Família e Modelo informado"
	Return .F.
EndIf

If Empty(M->TTF_CODFUN)
	MsgAlert(STR0025,STR0020) //"Informe o Executante"
	Return .F.
EndIf

If lCONT1 .And. !Empty(M->TTF_POSCON)
   If !NGCHKHISTO(M->TTF_CODBEM,M->TTF_DATA,M->TTF_POSCON,M->TTF_HORA,1,,.t.)
      Return .F.
   Endif
   If !NGVALIVARD(M->TTF_CODBEM,M->TTF_POSCON,M->TTF_DATA,M->TTF_HORA,1,.t.)
      Return .F.
   Endif
Endif
If lCONT2 .And. !Empty(M->TTF_POSCO2)
   If !NGCHKHISTO(M->TTF_CODBEM,M->TTF_DATA,M->TTF_POSCO2,M->TTF_HORA,2,,.t.)
      Return .F.
   Endif
   If !NGVALIVARD(M->TTF_CODBEM,M->TTF_POSCO2,M->TTF_DATA,M->TTF_HORA,2,.t.)
      Return .F.
   Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para validar os dados na tela               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("MNTA7356")
	Return ExecBlock("MNTA7356",.F.,.F.)
EndIf

Return MNT735LINOK()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT735DEL  ³Autor ³Vitor Emanuel Batista  ³ Data ³27/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Deleta Check-List                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA735                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT735DEL(cAlias,nRecno,nOpcx)
Local lDel := .T.
Local aOldRotina := aCLONE(aROTINA)
Private nOK := 1
aROTINA := {{STR0029  ,"AxPesqui"  , 0, 1},;    //"Pesquisar"
  			{STR0030  ,"NGCAD02"   , 0, 2},;    //"Visualizar"
			{STR0031  ,"NGCAD02"   , 0, 3},;    //"Incluir"
			{STR0032  ,"NGCAD02"   , 0, 4},;	//"Alterar"
			{STR0033  ,"NGCAD02"   , 0, 5, 3}}  //"Excluir"

bNGGRAVA := {|| MNT735CKDEL()}
NGCAD02(cAlias,nRecno,5)

aROTINA := aCLONE(aOldRotina)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT735CKDEL³Autor ³Vitor Emanuel Batista  ³ Data ³06/01/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se existe SS ou OS para o check-list selecionado  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA735                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT735CKDEL()
Local lDel := .T.

dbSelectArea("TTG")
dbSetOrder(1)
dbSeek(xFilial("TTG")+TTF->TTF_CHECK)
While !Eof() .And. xFilial("TTG") == TTG->TTG_FILIAL .And. TTG->TTG_CHECK == TTF->TTF_CHECK

	If TTG->TTG_EVENTO == 'O'
		dbSelectArea("STJ")
		dbSetOrder(1)
		If dbSeek(xFilial("STJ")+TTG->TTG_NUMERO)
			If STJ->TJ_SITUACA <> "C"
				lDel := .F.
				Exit
			EndIf
		EndIf
	ElseIf TTG->TTG_EVENTO == 'S'
		dbSelectArea("TQB")
		dbSetOrder(1)
		If dbSeek(xFilial("TQB")+TTG->TTG_NUMERO)
			If TQB->TQB_SOLUCA <> "C"
				lDel := .F.
				Exit
			EndIf
		EndIf
	EndIf

	dbSelectArea("TTG")
	dbSkip()
End

If !lDel
	MsgStop(STR0034,STR0020) //"Existem O.S e/ou S.S gerados para este Check-List"
Else
	//Exclui o lancamento de contador relacionado ao bem do Contador 1
	If !Empty(TTF->TTF_HORA) .And. TTF->TTF_POSCON > 0
		MNT470EXCO(TTF->TTF_CODBEM,TTF->TTF_DATA,TTF->TTF_HORA,1)
	EndIf

	//Exclui o lancamento de contador relacionado ao bem do Contador 2
	If !Empty(TTF->TTF_HORA) .And. TTF->TTF_POSCO2 > 0
		MNT470EXCO(TTF->TTF_CODBEM,TTF->TTF_DATA,TTF->TTF_HORA,2)
	EndIf
EndIf

Return lDel

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT735RAMAL³Autor ³Vitor Emanuel Batista  ³ Data ³06/01/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se ramal devera ser informado                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA735                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT735RAMAL()
Local x
Local lSS := .F.

If Empty(M->TTF_RAMAL) .And. X3OBRIGAT("TQB_RAMAL")
	For x := 1 to Len(aCols)
		If !Empty(aCols[x][nOk])
			dbSelectArea("TTE")
			dbSetOrder(nOrd)
			dbSeek(xFilial("TTE")+M->TTF_CODFAM+M->TTF_TIPMOD+aCols[x][nETAPA])
			If aCols[x][nCRITI] == 'A'
				lSS := If(TTE->TTE_ALTA == 'S',.T.,.F.)
			ElseIf aCols[x][nCRITI] == 'M'
				lSS := If(TTE->TTE_MEDIA == 'S',.T.,.F.)
			ElseIf aCols[x][nCRITI] == 'B'
				lSS := If(TTE->TTE_BAIXA == 'S',.T.,.F.)
			EndIf

			If lSS
				MsgAlert(STR0024,STR0020) //"Deverá ser preenchido o Ramal, quando existir criticidade que Gere SS"
				Return .F.
			EndIf
		EndIf
	Next
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Vitor Emanuel Batista ³ Data ³10/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()

Local aRotina := {	{STR0029 ,"AxPesqui"  , 0, 1},;   //"Pesquisar"
		 					{STR0030 ,"NGCAD02"   , 0, 2},;   //"Visualizar"
							{STR0031 ,"MNT735INC" , 0, 3},;   //"Incluir"
							{STR0033 ,"MNT735DEL" , 0, 5, 3}} //"Excluir"
Return(aRotina)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaX3  ³Autor ³Vitor Emanuel Batista  ³ Data ³19/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta dicionario                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA735                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/*
Static Function AjustaX3()

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("TTF_CHECK")
	If SX3->X3_VISUAL <> "V"
		RecLock("SX3",.f.)
		SX3->X3_VISUAL := 'V'
		MsUnLock("SX3")
	EndIf
EndIf

If dbSeek("TTF_CODBEM")
	If AllTrim(SX3->X3_VALID) <>  'MNT735BEM(M->TTF_CODBEM)'
		RecLock("SX3",.f.)
		SX3->X3_VALID :=  'MNT735BEM(M->TTF_CODBEM)'
		MsUnLock("SX3")
	EndIf
	If SX3->X3_ORDEM <> "03"
		NGALTCONTEU("SX3","TTF_CODBEM",2,"X3_ORDEM","03")
		NGALTCONTEU("SX3","TTF_NOMBEM",2,"X3_ORDEM","04")
		NGALTCONTEU("SX3","TTF_PLACA ",2,"X3_ORDEM","05")
		NGALTCONTEU("SX3","TTF_CODFAM",2,"X3_ORDEM","06")
		NGALTCONTEU("SX3","TTF_NOMFAM",2,"X3_ORDEM","07")
		NGALTCONTEU("SX3","TTF_TIPMOD",2,"X3_ORDEM","08")
		NGALTCONTEU("SX3","TTF_DESMOD",2,"X3_ORDEM","09")
		NGALTCONTEU("SX3","TTF_CODFUN",2,"X3_ORDEM","10")
		NGALTCONTEU("SX3","TTF_NOMFUN",2,"X3_ORDEM","11")
	EndIf
EndIf
If dbSeek("TTF_PLACA") .And. AllTrim(SX3->X3_VALID) <>  'MNT735PLA(M->TTF_PLACA)'
	RecLock("SX3",.f.)
	SX3->X3_VALID := 'MNT735PLA(M->TTF_PLACA)'
	MsUnLock("SX3")
EndIf

If dbSeek("TTF_TIPMOD")
	If AllTrim(SX3->X3_VALID) <>  'If(Empty(M->TTF_TIPMOD),.T.,ExistCpo("TQR",M->TTF_TIPMOD)) .And. MNT735MOD(M->TTF_TIPMOD)'
		RecLock("SX3",.f.)
		SX3->X3_VALID := 'If(Empty(M->TTF_TIPMOD),.T.,ExistCpo("TQR",M->TTF_TIPMOD)) .And. MNT735MOD(M->TTF_TIPMOD)'
		MsUnLock("SX3")
	EndIf
	If SX3->X3_VISUAL <> "V"
		RecLock("SX3",.f.)
		SX3->X3_VISUAL := 'V'
		MsUnLock("SX3")
	EndIf
EndIf

If dbSeek("TTF_CODFAM")
	If SX3->X3_VISUAL <> "V"
		RecLock("SX3",.f.)
		SX3->X3_VISUAL := 'V'
		MsUnLock("SX3")
	EndIf
EndIf

If dbSeek("TTF_CODFUN") .And. AllTrim(SX3->X3_VALID) <>  'MNT735FUNC(M->TTF_CODFUN)'
	RecLock("SX3",.f.)
	SX3->X3_VALID := 'MNT735FUNC(M->TTF_CODFUN)'
	MsUnLock("SX3")
EndIf

If dbSeek("TTF_DATA") .And. AllTrim(SX3->X3_VALID) <>  'NaoVazio(M->TTF_DATA) .And. NGCPDIAATU(M->TTF_DATA,"<=",.t.,.t.,.t.)'
	RecLock("SX3",.f.)
	SX3->X3_VALID := 'NaoVazio(M->TTF_DATA) .And. NGCPDIAATU(M->TTF_DATA,"<=",.t.,.t.,.t.)'
	MsUnLock("SX3")
EndIf
If dbSeek("TTF_HORA") .And. AllTrim(SX3->X3_VALID) <>  'NaoVazio(M->TTF_HORA) .And. NGVALHORA(M->TTF_HORA,.T.)'
	RecLock("SX3",.f.)
	SX3->X3_VALID := 'NaoVazio(M->TTF_HORA) .And. NGVALHORA(M->TTF_HORA,.T.)'
	MsUnLock("SX3")
EndIf

If dbSeek("TTF_RAMAL") .And. AllTrim(SX3->X3_VALID) <>  'MNT735RAMAL()'
	RecLock("SX3",.f.)
	SX3->X3_VALID := 'MNT735RAMAL()'
	MsUnLock("SX3")
EndIf

If dbSeek("TTF_POSCON") .And. AllTrim(SX3->X3_VALID) <>  'If(M->TTF_POSCON > 0,CHKPOSLIM(M->TTF_CODBEM,M->TTF_POSCON,1),.T.) .And. Positivo(M->TTF_POSCON)'
	RecLock("SX3",.f.)
	SX3->X3_VALID := 'If(M->TTF_POSCON > 0,CHKPOSLIM(M->TTF_CODBEM,M->TTF_POSCON,1),.T.) .And. Positivo(M->TTF_POSCON)'
	SX3->X3_WHEN  := 'lCONT1'
	MsUnLock("SX3")
EndIf
If dbSeek("TTF_POSCO2") .And. AllTrim(SX3->X3_VALID) <>  'If(M->TTF_POSCO2 > 0,CHKPOSLIM(M->TTF_CODBEM,M->TTF_POSCO2,2),.T.) .And. Positivo(M->TTF_POSCO2)'
	RecLock("SX3",.f.)
	SX3->X3_VALID := 'If(M->TTF_POSCO2 > 0,CHKPOSLIM(M->TTF_CODBEM,M->TTF_POSCO2,2),.T.) .And. Positivo(M->TTF_POSCO2)'
	SX3->X3_WHEN  := 'lCONT2'
	MsUnLock("SX3")
EndIf

Return
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³MNT735SEQ ºAutor  ³Bruno Souza         º Data ³  27/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar campo sequencia.                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MNTA735.                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT735SEQ()

Local lRet := .T.
Local cSeqFam := If(lSeqFam,M->TTF_SEQFAM,"")

//Alterado de M->TTF_TIPMOD para TTD->TTD_TIPMOD para que traga os registros quando o modelo não for preenchido
If (!Empty(M->TTF_CODFAM) .And. !Empty(M->TTF_TIPMOD) .And. !Empty(M->TTF_SEQFAM) .And. ;
		!EXISTCPO('TTD',M->TTF_CODFAM+TTD->TTD_TIPMOD+M->TTF_SEQFAM,1))
	lRet := .F.
EndIf

If !Empty(M->TTF_SEQFAM)
	nRecnoTTD := TTD->(RECNO())
Else
	nRecnoTTD := 0
EndIf

MNT735LIST(M->TTF_CODFAM,TTD->TTD_TIPMOD,cSeqFam)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³VLDTTFSEQ ºAutor  ³Bruno Souza         º Data ³  27/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validar campo sequencia.                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MNTA735.                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT735FSEQ()
Return (TTD->TTD_CODFAM == M->TTF_CODFAM .And. TTD->TTD_TIPMOD == M->TTF_TIPMOD) .Or.;
		(TTD->TTD_CODFAM == M->TTF_CODFAM .And. Empty(TTD->TTD_TIPMOD))