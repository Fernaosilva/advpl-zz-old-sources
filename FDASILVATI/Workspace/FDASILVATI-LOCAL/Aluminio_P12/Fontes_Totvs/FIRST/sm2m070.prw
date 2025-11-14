#INCLUDE "SM2M070.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"

#DEFINE VALMERC	 		1	// Valor total do mercadoria
#DEFINE VALDESC			2	// Valor total do desconto
#DEFINE FRETE   		3	// Valor total do Frete
#DEFINE VALDESP 		4	// Valor total da despesa
#DEFINE TOTF1			5	// Total de Despesas Folder 1
#DEFINE TOTPED			6	// Total do Pedido
#DEFINE TOTF3			7	// Total utilizado no Folder 3
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2M070  ³ Autor ³ Julio Cesar           ³ Data ³ 22-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutencao dos Remitos de Entrada                ³±±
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
Function SM2M070()

LOCAL cNomeDoc  := FieldDIC( "D1_REMITO",SD_FTITLE,"SD1")+STR0037  //" de Entrada"   


PRIVATE aRotina 	:={	{ STR0001,		"AxPesqui"	,1},; //"Pesquisar"
			   			{ STR0002,		"M2M070Dlg"	,2},; //"Visualizar"
						{ STR0003,		"M2M070Dlg"	,3},; //"Incluir"
						{ STR0004,		"M2M070Dlg"	,4},; //"Alterar"
						{ STR0005,		"M2M070Dlg"	,5},; //"Excluir"
						{ STR0006,		"M2M070Legen",6} } //"Legenda"
					
dbSelectArea("SF1")
dbSetOrder(3)
mBrowse("SF1",cNomeDoc,aRotina,'M2M070Filt','M2M070Filt',,,M2M070Legen()) //cNomeDoc+" de Entrada"

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2M070Dlg³ Autor ³ Edson Maricate         ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de Inclusao/Alteracao/Visualizacao/Exclusao        ³±±
±±³          ³dos Remitos de Entrada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2M070Dlg(ExpC1,ExpN1,ExpN2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±³			 ³ ExpN1 = Numero do registro 								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M070Dlg(cAlias,nReg,nOpc)

Local oDlg
Local nRecSF1
Local aObj[02]

Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aRecSD1	:= {}
Local oWnd		:= GetMainWnd()
Local lOk		:= .F.
Local l070Visual:= .F.
Local l070Inclui:= .F.
Local l070Altera:= .F.
Local l070Deleta:= .F.
Local lContinua := .T.
Local a070Var	:= {0,0,0,0,0,0,0,0}
Local aButtons	:= {}
Local aCposEnc  := {"F1_TIPO","F1_FORMUL"} 
Local aCposGet  := {"D1_NFORI","D1_SERIORI","D1_ITEMORI","D1_BASIMP1","D1_VALIMP1",;
					"D1_BASIMP2","D1_VALIMP2","D1_BASIMP3","D1_VALIMP3",;
					"D1_BASIMP3","D1_VALIMP3","D1_BASIMP4","D1_VALIMP4",;
					"D1_BASIMP5","D1_VALIMP5","D1_BASIMP6","D1_VALIMP6",;
					"D1_BASIMP7","D1_VALIMP7","D1_BASIMP8","D1_VALIMP8",;
					"D1_BASIMP9","D1_VALIMP9","D1_VALDESC","D1_REMITO","D1_SERIREM",;
					"D1_ITEMREM","D1_QTDCLAS"}
Local nx,ny
Local cNomeDoc  := FieldDIC( "D1_REMITO",SD_FTITLE,"SD1")+STR0037  //" de Entrada"   

PRIVATE oGetDados
PRIVATE aDupl		:= {}
PRIVATE cMoedaCor	:= "1"
PRIVATE cCondicao	
PRIVATE bDoRefresh		:= {|| Nil } 								// Efetua o Refresh da Tela de Dados Financeiros
PRIVATE bFolderRefresh	:= {|| (M2M070RObj(aObj))}				    // Efetua o Refresh do Folder
PRIVATE bGDRefresh		:= {|| (oGetDados:oBrowse:Refresh()) }		// Efetua o Refresh da GetDados
PRIVATE bRefresh		:= {|| (M2M070Rfsh(@a070Var)),(Eval(bFolderRefresh)),Eval(bDoRefresh)}	//Efetua o Refresh da NF
PRIVATE bListRefresh	:= {|| (Eval(bRefresh),Eval(bGdRefresh))}	// Carrega os valores da Funcao fiscal e executa o Refresh
PRIVATE nItemRem        := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclusao)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case aRotina[nOpc][3] == 2
		l070Visual := .T.
	Case aRotina[nOpc][3] == 3
		l070Inclui	:= .T.
		aadd(aButtons,{"PEDIDO",{|| M2M070SelPC(oGetDados) },STR0015}) //"Selecionar Pedido de Compra..."
	Case aRotina[nOpc][3] == 4
		l070Altera	:= .T.
	Case aRotina[nOpc][3] == 5
		l070Deleta	:= .T.
		l070Visual	:= .T.
EndCase

If l070Deleta .Or. l070Altera
   SD1->(DbSetOrder(1))      
   If SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO))
      If SD1->D1_QTDCLAS > 0
         HELP(2,"REMCLAS",STR0039+cNomeDoc+STR0040) //"O(A) "###" nao pode ser alterado(a) ou excluido(a) porque ja foi faturado(a)."
         lContinua  := .F.
      EndIf
   EndIf
EndIf

If lContinua
	cCondicao := IIf(l070Inclui,SF1->(CriaVar("SF1","F1_COND")),SF1->F1_COND)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o calculo automatico de dimensoes de objetos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MsAdvSize(,.F.)
	aObjects := {}
	AAdd( aObjects, { 100, 45, .T., .f.} )
	AAdd( aObjects, { 90, 93, .T., .T. } )
	AAdd( aObjects, { 0,    75, .T., .F. } )
	
	aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj	:= MsObjSize( aInfo, aObjects )
	
	aPosGet := MsObjGetPos(aSize[3]-aSize[1],310,;
	{{5,70,160,205,295},;
	{6,34,200,215},;
	{6,34,80,113,160,175},;
	{6,34,245,268,260},;
	{11,50,150,190},;
	{273,130,190,293,205}})
	
	DEFINE MSDIALOG oDlg TITLE STR0014 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL  //cNomeDoc+" de Entrada"
	
	oDlg:lMaximized := .F.	
		
	oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"SF1",nOpc,aCposEnc)
	
	oGetDados := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],"SD1",nOpc,,aCposGet,,"M2M070TudoOK","+D1_ITEM",,,,,,,'M2M070Del')
	oGetDados:oBrowse:bGotFocus	:= {||M2M070CabOk(oMsmGet,l070Visual) }
	oGetDados:cFieldOk := "M2M070AtuCFO(oGetDados)"
	
	oFolder := TFolder():New(aPosObj[3,1],aPosObj[3,2],{STR0007},{},oDlg,,,, .T., .F.,aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1],) //"Totais"###"
	For nX := 1 to Len(oFolder:aDialogs)
		DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[nX]
	Next nX
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder dos Totalizadores                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder:aDialogs[1]:oFont := oDlg:oFont
	@ 06,aPosGet[1,1] SAY STR0008 Of oFolder:aDialogs[1] PIXEL SIZE 55 ,9  //"Valor da Mercadoria"
	@ 05,aPosGet[1,2] MSGET aObj[1] VAR a070Var[VALMERC] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
	@ 51,aPosGet[1,1] SAY STR0009 Of oFolder:aDialogs[1] PIXEL SIZE 58 ,9 //"Total "
	@ 49,aPosGet[1,2] MSGET aObj[2] VAR a070Var[TOTPED]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
	@ 43,3 TO 46,aPosGet[1,5] LABEL '' OF oFolder:aDialogs[1] PIXEL
	
	If !l070Inclui
		If (l070Altera.Or.l070Deleta) .And. SoftLock("SF1")
			nRecSF1 := SF1->(RecNo())
		EndIf
		M070DelF1(nRecSF1,)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta vetor aCols e trava os registros do SC8 na Alteracao/Exclusao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		bCondic := { || !Eof() .And. SD1->D1_FILIAL == xFilial("SD1") .And. SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO == SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO }
		aRecSD1	:= BuildAcols("SD1",1,SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO,oGetDados:aHeader,bCondic,(l070Altera.Or.l070Deleta))
		M2M070CabOk(oMsmGet,l070Visual)
		Eval(bListRefresh)
	EndIf
	
	M->F1_TIPO  := "4"
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(oMsmGet:ChkRequired().And.oGetDados:TudoOk(),(lOk:=.T.,oDlg:End()),lOk:=.F.) },{||oDlg:End()},,aButtons)
	
	If lOk .And. (!l070Visual .Or. l070Deleta)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa a gravacao atraves nas funcoes MATXFIS         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Begin Transaction
		   M2M070Grv(nRecSF1,aRecSD1,l070Deleta,oGetDados:aCols,oGetDados:aHeader,a070Var)
		End Transaction
	EndIf
EndIf

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2M070Grv³ Autor ³ Julio Cesar            ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao do Remito de Entrada                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2M070Grv(nRecSF1,aRecSD1,lDeleta,aCols,aHeader,a070Var)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M070Grv(nRecSF1,aRecSD1,lDeleta,aCols,aHeader,a070Var)
Local lRet      := .F.
Local nx
Local ny
Local bCampo 	:= {|n| FieldName(n) }
Local lAltera	:= (nRecSF1!=Nil)
Local aPedido	:= {}            

If !lDeleta
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a gravacao do cabecalho do Remito - SF1      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF1")
	If lAltera
		dbGoto(nRecSF1)
		RecLock("SF1",.F.)
	Else
		RecLock("SF1",.T.)
	EndIf
	For nx := 1 TO FCount()
		FieldPut(nx,M->&(EVAL(bCampo,nx)))
	Next nx
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a gravacao dos campos referentes ao imposto   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SF1->F1_DTDIGIT := dDataBase()
	SF1->F1_TIPO    := "4" 
	SF1->F1_VALMERC := a070Var[VALMERC]	
	SF1->F1_VALBRUT := a070Var[TOTPED]
	SF1->F1_ESPECIE := "REM"	
	If cPaisLoc == "ARG"
	   	SF1->F1_SERIE := "R"	
	EndIf	
	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1")+SF1->F1_PESSOA))
	SF1->F1_EST     := SA1->A1_EST
	SF1->F1_FILIAL  := xFilial("SF1")
	MsUnlock()
	For nx := 1 to Len(aCols)
		If !aCols[nx][Len(aCols[nx])]
			dbSelectArea("SD1")
			If nx <= Len(aRecSD1)
				dbGoto(aRecSD1[nx])
				RecLock("SD1",.F.)
				lRet := M2M070AvalNF(2,"SD1") .Or. lRet
			Else
				RecLock("SD1",.T.)
			EndIf    
			For nY := 1 To Len(aHeader)
				If ( aHeader[nY][10] != "V" )
					FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY])
				EndIf
			Next nY
			SD1->D1_DOC		:= SF1->F1_DOC
			SD1->D1_PESSOA	:= SF1->F1_PESSOA
			SD1->D1_SERIE	:= SF1->F1_SERIE
			SD1->D1_TIPO	:= SF1->F1_TIPO
			SD1->D1_EMISSAO	:= SF1->F1_EMISSAO          
			SD1->D1_DTDIGIT := dDataBase() 
			SD1->D1_FILIAL  := xFilial("SD1")
			If !Empty(SD1->D1_NUMPED)
				AADD(aPedido,SD1->D1_NUMPED)
			EndIf			
			lRet := M2M070AvalNF(1,"SD1") .Or. lRet
			MsUnlock()
		Else
			If nx <= Len(aRecSD1)
			    dbSelectArea("SD1")			
				dbGoto(aRecSD1[nx])
				RecLock("SD1",.F.,.T.)
				If !Empty(SD1->D1_NUMPED)
					AADD(aPedido,SD1->D1_NUMPED)
				EndIf				
				lRet := M2M070AvalNF(2,"SD1") .Or. lRet
				lRet := M2M070AvalNF(3,"SD1") .Or. lRet
				dbDelete()
				MsUnlock()
			EndIf
		EndIf
	Next
Else
	dbSelectArea("SF1")
	dbGoto(nRecSF1)
	RecLock("SF1",.F.,.T.)
	dbDelete()
	MsUnlock()
	dbSelectArea("SD1")
	For nx := 1 to Len(aRecSD1)
		dbGoto(aRecSD1[nx])
		If !Empty(SD1->D1_NUMPED)
			AADD(aPedido,SD1->D1_NUMPED)
		EndIf		
		RecLock("SD1",.F.,.T.)
		lRet := M2M070AvalNF(2,"SD1") .Or. lRet
		lRet := M2M070AvalNF(3,"SD1") .Or. lRet
		dbDelete()
		MsUnlock()
	Next nx
EndIf

If lRet
	SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndIf

StatusPC(aPedido)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2M070AvalNF³ Autor ³ Julio Cesar         ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao dos arquivos atualizados pela gravacao   ³±±
±±³          ³do Remito de Entrada                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2M070AvalNF(nOpcx,cAlias)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpcx : Opcao - 1 Inclusao , 2 Estorno, 3 Exclusao          ³±±
±±³          ³cAlias: Alias do Arquivo de Remito                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M2M070AvalNF(nOpcx,cAlias)
Local lRet     := .F.
Local aArea	   := GetArea()
Local cMsExp

SF4->(dbSetOrder(1))
SF4->(dbSeek(xFilial("SF4")+(cAlias)->D1_TES))

Do Case
	Case nOpcx==1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os saldos em estoque                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF4->F4_ESTOQUE == "1" .and. SMSeekSB2((cAlias)->D1_CODPROD,(cAlias)->D1_LOCAL,(cAlias)->D1_FILIAL,(cAlias)->D1_LOTE,(cAlias)->D1_DTVALID,(cAlias)->D1_DTFABRI)
			RecLock("SB2",.F.)
			SB2->B2_QATU += (cAlias)->D1_QUANT
			MsUnlock()
			lRet := .T.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Baixa o Pedido de Compras                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SC8")
		dbSetOrder(1)
		If dbSeek(xFilial("SC8")+(cAlias)->D1_NUMPED+(cAlias)->D1_ITEMPC)
			nQuantPC := MIN(SC8->C8_QUANT-SC8->C8_QUJE,(cAlias)->D1_QUANT)
			RecLock("SC8",.F.)
			SC8->C8_QUJE += nQuantPC
			MsUnlock()
			SD1->D1_QTDPC := nQuantPC
			If SF4->F4_ESTOQUE == "1" .and. SMSeekSB2(SC8->C8_CODPROD,SC8->C8_LOCAL)
				cMsExp := SB2->B2_MSEXP
				RecLock("SB2",.F.)
				SB2->B2_SALPC -= nQuantPC
				SB2->B2_MSEXP := cMsExp
				MsUnlock()
			EndIf
		EndIf
	Case nOpcx == 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os saldos em estoque                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF4->F4_ESTOQUE == "1" .and. SMSeekSB2((cAlias)->D1_CODPROD,(cAlias)->D1_LOCAL,(cAlias)->D1_FILIAL,(cAlias)->D1_LOTE,(cAlias)->D1_DTVALID,(cAlias)->D1_DTFABRI)
			RecLock("SB2",.F.)
			SB2->B2_QATU -= (cAlias)->D1_QUANT
			MsUnlock()
			lRet := .T.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorna o Pedido de Compras                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SC8")
		dbSetOrder(1)
		If dbSeek(xFilial("SC8")+(cAlias)->D1_NUMPED+(cAlias)->D1_ITEMPC)
			RecLock("SC8",.F.)
			SC8->C8_QUJE -= (cAlias)->D1_QTDPC
			MsUnlock()
			If SF4->F4_ESTOQUE == "1" .and. SMSeekSB2(SC8->C8_CODPROD,SC8->C8_LOCAL)
				cMsExp := SB2->B2_MSEXP
				RecLock("SB2",.F.)
				SB2->B2_SALPC += (cAlias)->D1_QTDPC
				SB2->B2_MSEXP := cMsExp
				MsUnlock()
			EndIf
			SD1->D1_QTDPC := 0
		EndIf
	Case nOpcx == 3
		//Nil
EndCase
	
RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M070RObj³ Autor ³ Edson Maricate        ³ Data ³20.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o refresh nos objetos do array.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 = Array contendo os Objetos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M070RObj(aObj)
Local nx

For nx := 1 to Len(aObj)
	aObj[nx]:Refresh()
Next

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M070Rfsh³ Autor ³ Julio Cesar           ³ Data ³21.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o conteudo dos Gets do Folder.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function M2M070Rfsh(a070Var)

Local nValTot   := 0  
Local nPosDel   := Len(oGetDados:aHeader)+1                           
Local nPosTotal := aScan(oGetDados:aHeader,{|x| Trim(x[2])== "D1_TOTAL"}) 
Local aCols     := oGetDados:aCols

aEval(aCols,{|x,y| If(!aCols[y][nPosDel],nValTot+=aCols[y][nPosTotal],nValTot+=0)})
a070Var[VALMERC]:= nValTot
a070Var[TOTPED]	:= nValTot

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M070CabOk³ Autor ³ Julio Cesar          ³ Data ³ 10.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa  as validacoes da Enchoice                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Objeto a ser verificado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M070CabOk(oMsmGet,lVisual)
Local lRet 	:= .T.
          
//Eh informado o tipo para que nao de erro na validacao do cabecalho.                       
M->F1_TIPO := "4"

If !oMsmGet:ChkRequired()
	lRet := .F.
	oMsmGet:oBox:SetFocus()
EndIf 

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M070SelPC ³ Autor ³ Julio Cesar           ³ Data ³08.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tela de importacao de Pedidos de Compra por Item.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M2M070SelPC(oGetDados)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M070SelPC(oGetDados)

Local cSeek
Local n				:= oGetDados:nAT
Local nOpca 		:= 0
Local aArea			:= GetArea()
Local aAreaSC8		:= SC8->(GetArea())
Local aAreaSC7		:= SC7->(GetArea())
Local nFreeQt		:= 0
Local aArrSldo		:= {}
Local aArrayF4		:= {}
Local aRegSC8       := {"",""}
Local nPosPRD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_CODPROD" })
Local nPosPDD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_NUMPED" })
Local nPosITM		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_ITEMPC" })
Local nPosQTD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_QUANT" })
Local cVar			:= oGetDados:aCols[n][nPosPrd]
Local nSavQual
Local aCab, aNew, nAuxNew
Local lRet103Vpc    := .T.
Local lSaldo        := .F.
Local cNomeDoc      := FieldDIC( "D1_REMITO",SD_FTITLE,"SD1")+STR0037  //" de Entrada"   
Local nAuxCNT 		:= 0

Local oQual
Local oDlg          

Private cFilSC8     := ""

dbSelectArea("SC7")
dbSetOrder(3)
cSeek := M->F1_PESSOA
If dbSeek(xFilial("SC7")+cSeek)
   dbSelectArea("SC8")
   dbSetOrder(2)
   cSeek := SC7->C7_PESSOA
   dbSeek(xFilial("SC8")+cSeek)
	
   If !Eof()
	  cCond := "C8_PESSOA"		
	  AAdd( aArrSldo,{})    	  
	  cFilSC8 := xFilial("SC8")
	  While SC8->C8_FILIAL == cFilSC8 .And. !Eof() .And. cSeek == &(cCond)
	     SC7->(dbSetOrder(1))
		 SC7->(dbSeek(xFilial("SC7")+SC8->C8_NUMPED))
		 nFreeQT := 0
		 For nAuxCNT := 1 To Len( oGetDados:aCols )
		    If (oGetDados:aCols[ nAuxCNT,nPosPRD ] == C8_CODPROD) .And. ;
			   (oGetDados:aCols[ nAuxCNT,nPosPDD ] == C8_NUMPED) .And. ;
			   (oGetDados:aCols[ nAuxCNT,nPosITM ] == C8_ITEM) .And. ;
			   !ATail( oGetDados:aCols[ nAuxCNT ] )
			   nFreeQT += oGetDados:aCols[ nAuxCNT,nPosQTD ]
			EndIf
	     Next nAuxCNT
	     If ((nFreeQT := (C8_QUANT-C8_QUJE-nFreeQT)) > 0)
   			SA1->(dbSetOrder(1))
			SA1->(dbSeek(xFilial("SA1")+SC7->C7_PESSOA)) 	     
			    	
			AAdd( aArrSldo[Len(aArrSldo)],{nFreeQT,RecNo()} )
			lSaldo := .T.
	     EndIf	
	     aRegSC8[1] := SC8->C8_PESSOA
		 aRegSC8[2] := SC8->C8_NUMPED
		 dbSkip()
		 If (aRegSC8[1]+aRegSC8[2] <> SC8->C8_PESSOA+SC8->C8_NUMPED) .And. lSaldo					
		    SC7->(dbSetOrder(3))
			SC7->(dbSeek(xFilial("SC7")+aRegSC8[1]+aRegSC8[2]))
            AAdd( aArrayF4,{	SC7->C7_NUMPED,;
			                    SC7->C7_PESSOA,;
								SA1->A1_NOME,;
								Dtoc(SC7->C7_EMISSAO)})
			AAdd( aArrSldo,{})								    									
			lSaldo := .F.
	     EndIf						 
	  End
		
	  If !Empty(aArrayF4)
	        DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0016 PIXEL //"Selecione o Pedido de Compras"
			aCab := {STR0044,STR0045,STR0046,STR0047}  //"Num. Pedido"###"Fornecedor"###"Nome"###"Dt. Emissao"
			oQual := TWBrowse():New( 29,3,245,82,,aCab,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
			oQual:SetArray(aArrayF4)
			oQual:bLine := { || aArrayF4[oQual:nAT] }
			
			@ 15  ,4   SAY STR0016 Of oDlg PIXEL SIZE 120 ,9  //'Selecione o Pedido de Compra'
			
			ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nSavQual:=oQual:nAT,nOpca:=1,oDlg:End()},{||oDlg:End()})
			
			If nOpca == 1			
				dbSelectArea("SC8")
				//"Geracao de itens do(a) "+cNomeDoc###"Aguarde! Gerando itens do(a) "+cNomeDoc
                Processa({|lEnd| M070SC8ToaCols(aArrSldo,nSavQual)},STR0048+cNomeDoc,STR0049+cNomeDoc)																	 //"Geracao de itens do(a) "###"Aguarde! Gerando itens do(a) "
			EndIf
			Eval(bListRefresh)
			Eval(bDoRefresh)
	  Else
			HELP(2,"SCANPED",STR0026,STR0050) //"Nao existem pedidos em aberto para este Fornecedor/Produto" //"Verifique os dados do cabecalho"
	  EndIf
   Else
		HELP(2,"SCANPED",STR0026,STR0050) //"Nao existem pedidos em aberto para este Fornecedor/Produto" //"Verifique os dados do cabecalho"
   EndIf
Else
   HELP(2,"SCANPED",STR0026,STR0050) //"Nao existem pedidos em aberto para este Fornecedor/Produto" //"Verifique os dados do cabecalho"   
EndIf

RestArea(aAreaSC8)
RestArea(aAreaSC7)
RestArea(aArea)

Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M070SC8ToaCols³ Autor ³ Edson Maricate    ³ Data ³14.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega os dados do Pedido no item especificado.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M070SC8ToaCols(ExpA1,ExpN1)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M070SC8ToaCols(aArrSldo,nSavQual)

Local aArea		:= GetArea()
Local aAreaSC8	:= SC8->(GetArea())
Local aAreaSF4	:= SF4->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local cMoeda    := "1"
Local cItem     := ""
Local nPrecoUnit:= 0
Local nPrecoTot := 0
Local nTaxa     := 0
Local aHeader   := oGetDados:aHeader
Local nI
Local nY
Local nRecSC8
Local nSalPed
Local nTam      := Len(oGetDados:aHeader)+1
Local nPosPed	:= aScan(oGetDados:aHeader,{|x| Trim(x[2]) == "D1_NUMPED" })

ProcRegua(Len(aArrSldo[nSavQual]))										
For nI := 1 To Len(aArrSldo[nSavQual])
	IncProc()
	nRecSC8  := aArrSldo[nSavQual][nI][2]
	dbGoto(nRecSC8)
	nItemRem++
	nSalPed  := aArrSldo[nSavQual][nI][1]
	cItem := StrZero(nItemRem,2)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Verifica a existencia do item                        ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If nItemRem > Len(oGetDados:aCols)
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Faz a montagem de uma linha em branco no oGetDados:aCols.              ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   Aadd(oGetDados:aCols,Array(nTam))
	   For nY := 1 to nTam-1
		  If Trim(oGetDados:aHeader[ny][2]) == "D1_ITEM"
			 oGetDados:aCols[Len(oGetDados:aCols)][ny] 	:= IIF(cItem<>Nil,cItem,"01")
		  ElseIf ( oGetDados:aHeader[ny][10] <> "V")
			 oGetDados:aCols[Len(oGetDados:aCols)][ny] := CriaVar("SD1",oGetDados:aHeader[ny][2])
		  EndIf
		  oGetDados:aCols[Len(oGetDados:aCols)][nTam] := .F.
	   Next ny
	   nItemRem := Len(oGetDados:aCols)
	ElseIf nItemRem == Len(oGetDados:aCols)	//Prever quando linha do aCols esta deletada
	   If oGetDados:aCols[Len(oGetDados:aCols)][nTam]        
	      oGetDados:aCols[Len(oGetDados:aCols)][nTam] := .F.
	   EndIf
	EndIf	

    dbSelectArea("SC8")
    dbGoto(nRecSC8)

    dbSelectArea("SC7")
    dbSetOrder(1)
    dbSeek(xFilial("SC7")+SC8->C8_NUMPED)

    dbSelectArea("SB1")
    dbSetOrder(1)
    dbSeek(xFilial("SB1")+SC8->C8_CODPROD)

    If SC8->(!Eof())
	   cCondicao := SC7->C7_COND
	   cMoeda    := Str(Max(Val(SC7->C7_MOEDA),1))
	   IIf(SC7->C7_TXMOEDA > 0,nTaxa := SC7->C7_TXMOEDA,nTaxa := 0)	   

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Atualiza os demais campos do Remito                      ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_CODPROD"})
	   oGetDados:aCols[nItemRem,nCntFor] := SC8->C8_CODPROD

	   nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_CODUM"})
	   oGetDados:aCols[nItemRem,nCntFor] := SC8->C8_CODUM
                                                             
	   nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_NUMPED"})
	   oGetDados:aCols[nItemRem,nCntFor] := SC8->C8_NUMPED

	   nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_QUANT"})
	   oGetDados:aCols[nItemRem,nCntFor] := nSalPed
                                                             
	   nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_PRCUNI"})
       nPrecoUnit  := xMoeda(SC8->C8_PRCUNI,Val(cMoeda),Val(M->F1_MOEDA),M->F1_EMISSAO,,IIf(nTaxa>0,nTaxa,0))		
	   oGetDados:aCols[nItemRem,nCntFor] := nPrecoUnit

	   nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_TOTAL"})
	   nPrecoTot  := xMoeda(SC8->C8_TOTAL,Val(cMoeda),Val(M->F1_MOEDA),M->F1_EMISSAO,,IIf(nTaxa>0,nTaxa,0))		   		
	   oGetDados:aCols[nItemRem,nCntFor] := nPrecoTot
                                                             
	   nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_ITEMPC"})
	   oGetDados:aCols[nItemRem,nCntFor] := SC8->C8_ITEM

	   nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_LOCAL"})
	   oGetDados:aCols[nItemRem,nCntFor] := SC8->C8_LOCAL
                                                             
	   nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_CODUM"})
	   oGetDados:aCols[nItemRem,nCntFor] := SC8->C8_CODUM
    EndIf
Next nI

oGetDados:aAlter := {"D1_PRCUNI","D1_TES","D1_CFOP"}
oGetDados:Refresh()
oGetDados:oBrowse:bDelete := { || M070DelGet(oGetDados:aCols[oGetDados:nAT,nPosPed])}

RestArea(aAreaSB1)
RestArea(aAreaSF4)
RestArea(aAreaSC8)
RestArea(aArea)

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M070Legen³ Autor ³ Julio Cesar          ³ Data ³08-03-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria uma janela contendo a legenda da mBrowse ou retorna a  ³±±
±±³          ³para o BROWSE                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M070Legen(nReg)

Local uRetorno := .T.                                   
Local cNomeDoc     := FieldDIC( "D1_REMITO",SD_FTITLE,"SD1")+STR0037  //" de Entrada"   
Local aLegenda := {	{"BR_PRETO"	   , cNomeDoc}} //" de Entrada"

If nReg = Nil
	uRetorno := {}
	Aadd(uRetorno, { {||SF1->F1_TIPO=="4"}	, aLegenda[1][1]})
Else
	BrwLegenda(cNomeDoc, STR0006, aLegenda) //cNomeDoc+" de Entrada"###"Legenda"
Endif

Return uRetorno

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M070DelF1 ³ Autor ³ Julio Cesar           ³ Data ³11.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de validacao da exclusao de um remito de entrada      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero do Registro do SF1.                       (OPC)³±±
±±³          ³ExpA2: Array com os pedidos de venda gerados a partir da nota³±±
±±³          ³       fiscal de entrada.                               (OPC)³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica se a nota pode ser excluida                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo validar a exclusao de uma Nota ³±±
±±³          ³fiscal de entrada/Documento de entrada.                      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M070DelF1(nRecSF1,aRecSC5)

Local lRetorno := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa os parametros da Rotina                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT aRecSC5 := {}
If nRecSF1 <> Nil
	dbSelectArea("SF1")
	dbGoto(nRecSF1)
EndIf

Return lRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M070Filt³ Autor ³ Julio Cesar           ³ Data ³ 08-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o filtro da mBrowse para exibir os remitos.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M070                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M070Filt()

Return "4"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M070AtuCFO³ Autor ³ Julio Cesar           ³ Data ³ 10-04-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Pesquisa o CFO corresponde ao TES informado e atualiza o aCols. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M070                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M070AtuCFO(oGetDados)

Local aCols     := oGetDados:aCols
Local aHeader   := oGetDados:aHeader
Local nPosCFO   := aScan(aHeader,{|x| Trim(x[2])=="D1_CFOP"})
Local n         := oGetDados:nAT
Local aAreaSF4  := {}
Local nPosQuant := aScan(aHeader,{|x| Trim(x[2])=="D1_QUANT"})
Local nPosPrcUni:= aScan(aHeader,{|x| Trim(x[2])=="D1_PRCUNI"})
Local nPosTotal := aScan(aHeader,{|x| Trim(x[2])=="D1_TOTAL"})
Local cVar      := SubStr(ReadVar(),4,10)
Local nDecs     := MsDecimais(Str(Max(Val(M->F1_MOEDA),1),1))

If  cVar == "D1_TES"
	If !Empty(M->D1_TES)
		aAreaSF4 := SF4->(GetArea("SF4"))
		SF4->(dbSetOrder(1))
		SF4->(dbSeek(xFilial("SF4")+M->D1_TES))
		aCols[n][nPosCFO] := SF4->F4_CF
		SF4->(RestArea(aAreaSF4))
	EndIf 
	Eval(bGDRefresh)	
ElseIf cVar $ "D1_QUANT|D1_PRCUNI"
   If cVar == "D1_QUANT"
      aCols[n][nPosQuant]  := &(ReadVar())
   Else      
      aCols[n][nPosPrcUni]  := &(ReadVar())
   EndIf   
   aCols[n][nPosTotal] := NoRound(aCols[n][nPosQuant] * aCols[n][nPosPrcUni],nDecs)
   Eval(bRefresh)                                           
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M070Del ³ Autor ³ Fernando Machima      ³ Data ³11.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica a delecao da linha                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Objeto a ser verificado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2M070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M070Del(o)

LOCAL nLin  := oGetDados:nAT

MaFisDel(nLin,oGetDados:aCols[nLin][Len(oGetDados:aCols[nLin])])
Eval(bRefresh)

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M070Tud³ Autor ³ Fernando Machima       ³ Data ³11-06-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida se existe algum item nao deletado no aCols           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M070                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M070TudoOK()

Local lRet      := .F.
Local nX        := 1
Local cNomeDoc  := FieldDIC("D1_REMITO",SD_FTITLE,"SD1")

While !lRet .And. nX <= len(oGetDados:aCols)       
   If !oGetDados:aCols[nX][Len(oGetDados:aCols[nX])] 
      lRet  := .T.
   EndIf
   nX++
End
If !lRet
   HELP(2,"NOITENS",STR0041+cNomeDoc+STR0042,STR0043)	 //"Não é possível gravar um(a) "###" sem itens."###"Selecione pelo menos um produto para efetuar a transacao."
EndIf
	
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M070DelGet³ Autor ³ Fernando Machima      ³ Data ³ 22-06-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Altera a rotina padrao de delecao das linhas do aCols         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M070DelGet(cNumPed)

Local nI      := 0
Local aHeader := oGetDados:aHeader
Local nPosNum := aScan(aHeader,{|x| Trim(x[2]) == "D1_NUMPED" })
Local nPosProd:= aScan(aHeader,{|x| Trim(x[2]) == "D1_CODPROD" })
Local nLin    := oGetDados:nAT

For nI := 1 To Len(oGetDados:aCols)
	If oGetDados:aCols[nI,nPosNum] == cNumPed .And. !Empty(oGetDados:aCols[nI,nPosNum])
	   oGetDados:aCols[nI,Len(aHeader)+1] := !oGetDados:aCols[nI,Len(aHeader)+1]	   
       MaFisDel(nI,oGetDados:aCols[nI][Len(oGetDados:aCols[nI])])
	EndIf
Next nI

If Empty(oGetDados:aCols[nLin,nPosProd])
   oGetDados:aCols[nLin,Len(aHeader)+1] := !oGetDados:aCols[nLin,Len(aHeader)+1]
EndIf

Eval(bRefresh)       
oGetDados:oBrowse:Refresh()
		
Return Nil
