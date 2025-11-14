#INCLUDE "sm1A090.ch"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1A090  ³ Autor ³ Paulo Carnelossi      ³ Data ³ 05-09-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao Cadastro de Exercicios                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1A090()
Private aRotina 	:= menudef()

mBrowse("SEB",STR0011,aRotina,,,,,) //"Cadastro de Exercicios"

Return

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{ STR0001,		"AxPesqui"	,1}) //"Pesquisar"
Aadd(aRotina,{ STR0002,		"A090Dlg"	,2}) //"Visualizar"
Aadd(aRotina,{ STR0003,		"A090Dlg"	,3}) //"Incluir"
Aadd(aRotina,{ STR0004,		"A090Dlg"	,4}) //"Alterar"
Aadd(aRotina,{ STR0005,		"A090Dlg"	,5}) //"Excluir"
Aadd(aRotina,{ STR0026,		"AxPrint"   ,6}) //"Imprimir"
 
return aRotina

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A090Dlg   ³ Autor ³ Paulo Carnelossi  	³ Data ³ 05/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para Incl/Alt/Excl/Vis do Cad. Exercicios         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A090Dlg(ExpC1,ExpN1,ExpN2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±³			 ³ ExpN1 = Numero do registro 								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM1A090   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A090Dlg(cAlias,nReg,nOpc)
Local oDlg
Local lOk		:= .F.
Local lContinua	:= .T.
Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aPosObj	:= {}
Local oWnd		:= GetMainWnd()
Local nRecSEB	:= 0
Local aRecSEC	:= {}
Local l090Visual:= .F.
Local l090Inclui:= .F.
Local l090Altera:= .F.
Local l090Deleta:= .F.

PRIVATE oGetDados

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclusao)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case aRotina[nOpc][3] == 2
		l090Visual := .T.
	Case aRotina[nOpc][3] == 3
		l090Inclui	:= .T.
	Case aRotina[nOpc][3] == 4
		l090Altera	:= .T.
	Case aRotina[nOpc][3] == 5
		l090Deleta	:= .T.
		l090Visual	:= .T.
EndCase


If l090Deleta .And. !SmCanDel(.T.,{	{"SEE",1,.T.} },SEB->EB_CODIGO, "SEB")
	lContinua := .F.
EndIf

If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o calculo automatico de dimensoes de objetos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MsAdvSize(,.F.)
	aObjects := {}
	AAdd( aObjects, { 100, 30, .T., .T. } )
	AAdd( aObjects, { 100, 110, .T., .T. } )
	
	aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj	:= MsObjSize( aInfo, aObjects, .T. )
	
	DEFINE MSDIALOG oDlg TITLE STR0007 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL //"Solicitação de Compras"
	
	oDlg:lMaximized := .F.	
		
	oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"SEB",nOpc)
	
	oGetDados := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],"SEC",nOpc,,,,"M1A090TudoOK","+EC_ITEM",,,,,,,"M1A090DelOk")
	
	If !l090Inclui
		If (l090Altera.Or.l090Deleta) .And. SoftLock("SEB")
			nRecSEB := SEB->(RecNo())
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta vetor aCols e trava os registros do SEC na Alteracao/Exclusao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		bCondic := { || !Eof() .And. SEC->EC_FILIAL == xFilial("SEC") .And.	SEB->EB_CODIGO == SEC->EC_CODIGO }
		aRecSEC	:= BuildAcols("SEC",1,SEB->EB_CODIGO,oGetDados:aHeader,bCondic,(l090Altera.Or.l090Deleta))
	EndIf
	
	ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||lOk:=.T.,Iif(oMsmGet:ChkRequired().And.oGetDados:TudoOk() ,oDlg:End(),lOk := .F.)},{||oDlg:End()}) ,oMsmGet:oBox:Align := CONTROL_ALIGN_TOP,oGetDados:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT )
EndIf
	
If lOk .And. (l090Inclui .Or. l090Deleta .Or. l090Altera)
	Begin Transaction
		M1A090Grv(nRecSEB,aRecSEC,l090Deleta,oGetDados:aCols,oGetDados:aHeader)
	End Transaction
EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M1A090Grv ³ Autor ³Paulo Carnelossi       ³ Data ³ 05-09-02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua a Gravacao do Cadastro de Exercicio                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1A090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M1A090Grv(nRecSEB,aRecSEC,lDeleta,aCols,aHeader)

Local nx
Local bCampo 	:= {|n| FieldName(n) }
Local lAltera	:= (nRecSEB!=0)
Local nY		:= 0

If !lDeleta
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a gravacao do cabecalho do Pedido - SEB      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SEB")
	If lAltera
		dbGoto(nRecSEB)
		RecLock("SEB",.F.)
	Else
		RecLock("SEB",.T.)
	EndIf
	For nx := 1 TO FCount()
		FieldPut(nx,M->&(EVAL(bCampo,nx)))
	Next nx 
	SEB->EB_FILIAL := xFilial("SEB")
	MsUnlock()
	For nx := 1 to Len(aCols)
		dbSelectArea("SEC")
		If !aCols[nx][Len(aCols[nx])]
			If nx <= Len(aRecSEC)
				dbGoto(aRecSEC[nx])
				RecLock("SEC",.F.)
			Else
				RecLock("SEC",.T.)
			EndIf    
			For nY := 1 To Len(aHeader)
				If ( aHeader[nY][10] != "V" )
					FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY])
				EndIf
			Next nY  
			SEC->EC_FILIAL := xFilial("SEC")
			SEC->EC_CODIGO	:= SEB->EB_CODIGO

			MsUnlock()
		Else
			If nx <= Len(aRecSEC)
				dbGoto(aRecSEC[nx])
				RecLock("SEC",.F.,.T.)
				dbDelete()
				MsUnlock()
			EndIf
		EndIf
	Next
Else
	dbSelectArea("SEB")
	dbGoto(nRecSEB)
	RecLock("SEB",.F.,.T.)
	dbDelete()
	MsUnlock()
	dbSelectArea("SEC")
	For nx := 1 to Len(aRecSEC)
		dbGoto(aRecSEC[nx])
		RecLock("SEC",.F.,.T.)
		dbDelete()
		MsUnlock()
	Next nx
EndIf

Return( .T. )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AvDtIni      ³ Autor ³ Paulo Carnelossi       ³ Data ³05-09-02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a data digitada no Cadastro de Exercicios               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1A090                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AvDtIni()
Local lRet	:= .T.
Local dIni, dFim, dFimAnt
Local nLinAcols, nPosIni, nPosFim, nLinAnt

nLinAcols   := n  // Linha Posicionada em Acols da oGetDados
nLinAnt     := n
nPosIni     :=aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="EC_INICIO"})
nPosFim     :=aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="EC_FINAL"})

dIni    := M->EC_INICIO//oGetDados:aCols[nLinAcols][nPosAcols] 
dFim    := oGetDados:aCols[nLinAcols][nPosFim] 

//atribuir data final anterior a que esta sendo digitada
If nLinAcols > 1
   While nLinAnt > 0
      nLinAnt-- //verifica se linha nao esta excluida
      If nLinAnt == 0 .OR. ! oGetDados:aCols[nLinAnt][Len(oGetDados:aCols[nLinAnt])]
         Exit
      EndIf   
   End
   If nLinAnt > 0
   	  dFimAnt := oGetDados:aCols[nLinAnt][nPosFim] 
   EndIf
EndIf

If dFim < dIni
   oGetDados:aCols[nLinAcols][nPosFim] := CtoD("")
EndIf   

If dFimAnt!=NIL .And. dIni <= dFimAnt
	HELP(2,"DTINVAL1",STR0016,STR0017) 
	lRet := .F.
EndIf

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AvDtFim      ³ Autor ³ Paulo Carnelossi       ³ Data ³05-09-02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a data digitada no Cadastro de Exercicios               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1A090                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AvDtFim()
Local lRet	:= .T.
Local dIni, dFim
Local nLinAcols, nPosIni, nPosFim

nLinAcols   := n  // Linha Posicionada em Acols da oGetDados
nPosIni     :=aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="EC_INICIO"})
nPosFim     :=aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="EC_FINAL"})

dIni    := oGetDados:aCols[nLinAcols][nPosIni] 
dFim    := M->EC_FINAL //oGetDados:aCols[nLinAcols][nPosFim] 

If dFim < dIni            //.And. If(dFimAnt!=NIL,dIni < dFimAnt, .T.)
	HELP(2,"DTINVAL2",STR0018,STR0019) //"A quantidade informada nao podera ser menor que a quantidade ja entregue da solicitacao de compras"###"Verifique a quantidade informada e a quantidade ja entregue."
	lRet := .F.
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1A090DelOk³ Autor ³ Paulo Carnelossi     ³ Data ³05-09-02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida se item pode ou nao ser removido                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1A090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M1A090DelOk()
Local lRet	:= .T.   

If Str(oGetDados:nMode,1) $ "3;4"  //somente inclusao/alteracao
   // somente se item nao excluido
   If !oGetDados:aCols[oGetDados:nAT][Len(oGetDados:aCols[oGetDados:nAT])] 
      //Pesquisa para verificar se existe cadastro por exercicio para este codigo/item
      If SEF->(dBSeek(xFilial("SEF")+M->EB_CODIGO+oGetDados:aCols[oGetDados:nAT][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="EC_ITEM"})]))
	     HELP(2,"NAODEL",STR0024,STR0025) //"Este item nao podera ser deletado."###"Verifique o item selecionado."
	     lRet := .F.
      EndIf
   EndIf
EndIf   

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M100TudoO³ Autor ³ Paulo Carnelossi     ³ Data ³05-09-02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida se existe algum item nao deletado no aCols           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1A090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M1A090TudoOK()

Local lRet  := .F.
Local nX    := 1
Local dIni, dFim, dAux
Local nPosIni, nPosFim

//consiste se existe itens
While !lRet .And. nX <= len(oGetDados:aCols)       
   If !oGetDados:aCols[nX][Len(oGetDados:aCols[nX])] 
      lRet  := .T.
   EndIf
   nX++
End

If !lRet
   HELP(2,"NOITENS",STR0022,STR0023)	 //"Não é possível gravar uma solicitação sem itens."###"Selecione pelo menos um produto para efetuar a solicitação."      
EndIf

//consiste se datas iniciais e finais estao OK
If lRet
   nX := 1
   nPosIni     :=aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="EC_INICIO"})
   nPosFim     :=aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="EC_FINAL"})
   //primeira linha nao excluida
   While lRet .And. nX <= len(oGetDados:aCols)
		If !oGetDados:aCols[nX][Len(oGetDados:aCols[nX])] 
           dIni    := oGetDados:aCols[nX][nPosIni] 
           dFim    := oGetDados:aCols[nX][nPosFim]
           Exit 
        EndIf
        nX++
   End    
   //comparar com proxima linha
   While lRet .And. nX <= len(oGetDados:aCols)
       nX++
	   If nX <= len(oGetDados:aCols) .And. !oGetDados:aCols[nX][Len(oGetDados:aCols[nX])] 
	      
	      If dIni <= dFim
	         If oGetDados:aCols[nX][nPosIni] <= oGetDados:aCols[nX][nPosFim] 
	            If oGetDados:aCols[nX][nPosIni] <= dFim
	               lRet := .F.
	               Exit
	            EndIf      
	         Else
	            lRet := .F.
	            Exit
	         EndIf
	      Else
	         lRet := .F.
             Exit
	      EndIf

	   EndIf
	   
  	   nX++
   End
   
   If ! lRet
      HELP(2,"DTINVAL3",STR0020,STR0021)	
   EndIf
   
EndIf   

Return (lRet)


Function M1A090Pop_Exerc()
Local cFil
Local nAno := Year(dDataBase()), cAnoExerc
Local nX, nY
Local aMes := {"JAN", "FEV", "MAR", "ABR", "MAI", "JUN", "JUL", "AGO", "SET", "OUT", "NOV", "DEZ" }

If SmModCent(xFilial(), "1")
	cFil := xFilial("SEB")
Else
	cFil := cFilAnt
EndIf

If !SmVerOE() .Or. SmModCent(xFilial(), "1")
	For nX := 1 TO 10
	   cAnoExerc := StrZero(nAno,4)
	
		dbSelectArea("SEB")
		dbSetOrder(1)
		If !dbSeek(cFil+cAnoExerc)
		   RecLock("SEB",.T.)
		   SEB->EB_FILIAL := cFil
		   SEB->EB_CODIGO := cAnoExerc
		   SEB->EB_DESCRI := "ORCAMENTO "+cAnoExerc + " MENSAL"
			MsUnlock()
			For nY := 1 to 12
				dbSelectArea("SEC")
				RecLock("SEC",.T.)
				SEC->EC_FILIAL := xFilial("SEC")
				SEC->EC_CODIGO	:= SEB->EB_CODIGO
				SEC->EC_ITEM	:= StrZero(nY,2)
				SEC->EC_DESCRI	:= aMes[nY]+"/"+SEB->EB_CODIGO
				SEC->EC_INICIO	:= CtoD("01/"+StrZero(nY,2)+"/"+Subs(SEB->EB_CODIGO,3,2))
				SEC->EC_FINAL	:= LastDay(SEC->EC_INICIO)
				MsUnlock()
			Next	
	   EndIf
	   nAno++
	Next	
EndIf

Return