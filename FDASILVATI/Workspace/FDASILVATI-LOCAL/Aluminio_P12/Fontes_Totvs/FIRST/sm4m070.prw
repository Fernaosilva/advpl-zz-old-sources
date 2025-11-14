#INCLUDE "SM4M070.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"

#DEFINE VALMERC	 		1	// Valor total do mercadoria
#DEFINE VALDESC			2	// Valor total do desconto
#DEFINE FRETE   		3	// Valor total do Frete
#DEFINE VALDESP 		4	// Valor total da despesa
#DEFINE TOTF2			5	// Total de Despesas Folder 1
#DEFINE TOTPED			6	// Total do Pedido
#DEFINE TOTF3			7	// Total utilizado no Folder 3
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM4M070  ³ Autor ³ Julio Cesar           ³ Data ³ 12-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutencao de Devolucao dos Remitos de Saida     ³±±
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
Function SM4M070()

LOCAL cNomeDoc  := STR0039+FieldDIC("D1_REMITO",SD_FTITLE,"SD1")+STR0037  //"Devolucao de "+cNomeDoc+" de Saida"   

PRIVATE aRelImp		:= MaFisRelImp("MT100",{"SF1","SD1"})

PRIVATE aRotina 	:={	{ STR0001,		"AxPesqui"	,1},; //"Pesquisar"
			   			{ STR0002,		"M4M070Dlg"	,2},; //"Visualizar"
						{ STR0003,		"M4M070Dlg"	,3},; //"Incluir"
						{ STR0005,		"M4M070Dlg"	,5},; //"Excluir"
						{ STR0006,		"M4M070Legen",6} } //"Legenda"
					
dbSelectArea("SF1")
dbSetOrder(3)
mBrowse("SF1",cNomeDoc,aRotina,'M070Filt','M070Filt',,,M4M070Legen()) //"Devolucao de "+cNomeDoc+" de Saida"

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M4M070Dlg³ Autor ³ Julio Cesar            ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de Inclusao/Alteracao/Visualizacao/Exclusao        ³±±
±±³          ³dos Remitos de Saida                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M4M070Dlg(ExpC1,ExpN1,ExpN2)								  ³±±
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
Function M4M070Dlg(cAlias,nReg,nOpc)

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
Local l070Deleta:= .F.
Local lContinua	:= .T.
Local a070Var	:= {0,0,0,0,0,0,0,0}
Local aCposEnc  := {"F1_TIPO","F1_FORMUL"} 
Local aCposGet  := {"D1_NFORI","D1_SERIORI","D1_ITEMORI","D1_BASIMP1","D1_VALIMP1",;
					"D1_BASIMP2","D1_VALIMP2","D1_BASIMP3","D1_VALIMP3",;
					"D1_BASIMP3","D1_VALIMP3","D1_BASIMP4","D1_VALIMP4",;
					"D1_BASIMP5","D1_VALIMP5","D1_BASIMP6","D1_VALIMP6",;
					"D1_BASIMP7","D1_VALIMP7","D1_BASIMP8","D1_VALIMP8",;
					"D1_BASIMP9","D1_VALIMP9","D1_VALDESC","D1_QTDCLAS",;
					"D1_NUMPED","D1_ITEMPV"}
Local aButtons	:= {}					
Local nx,ny
Local cNomeDoc  := STR0039+FieldDIC("D1_REMITO",SD_FTITLE,"SD1")+STR0037  //"Devolucao de "+cNomeDoc+" de Saida"   
Local cNomeDev  := FieldDIC("D1_REMITO",SD_FTITLE,"SD1")+STR0037           //cNomeDoc+" de Saida"   

PRIVATE oGetDados
PRIVATE aDupl		:= {}
PRIVATE cMoedaCor	:= "1"
PRIVATE cCondicao	
PRIVATE bDoRefresh		:= {|| Nil } 								// Efetua o Refresh da Tela de Dados Financeiros
PRIVATE bFolderRefresh	:= {|| (M4M070RObj(aObj))}				    // Efetua o Refresh do Folder
PRIVATE bGDRefresh		:= {|| (oGetDados:oBrowse:Refresh()) }		// Efetua o Refresh da GetDados
PRIVATE bRefresh		:= {|| (M4M070Rfsh(@a070Var)),(Eval(bFolderRefresh)),Eval(bDoRefresh)}	//Efetua o Refresh da NF
PRIVATE bListRefresh	:= {|| (Eval(bRefresh)),(Eval(bGdRefresh))}	// Carrega os valores da Funcao fiscal e executa o Refresh

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclusao)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case nOpc == 2
		l070Visual := .T.
	Case nOpc == 3
		l070Inclui	:= .T.
		Aadd(aButtons,{"PEDIDO",{|| M4M070SelRm(oGetDados) },STR0040+cNomeDev}) //"Selecionar "+cNomeDoc+" de Saida"   
	Case nOpc == 5
		l070Deleta	:= .T.
		l070Visual	:= .T.
EndCase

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

DEFINE MSDIALOG oDlg TITLE cNomeDoc From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL  //"Devolucao de "+cNomeDoc+" de Saida"
	
oDlg:lMaximized := .F.	

oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"SF1",nOpc,aCposEnc)

oGetDados := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],"SD1",nOpc,,aCposGet,,"M4M070TudoOK","+D1_ITEM",,,,,,,'M4M070Del')
oGetDados:oBrowse:bGotFocus	:= {||M4M070CabOk(oMsmGet,l070Visual) }
			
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
	If (l070Deleta) .And. SoftLock("SF1")
		nRecSF1 := SF1->(RecNo())
	EndIf
	M070DelF1(nRecSF1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta vetor aCols e trava os registros do SC6 na Alteracao/Exclusao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	bCondic := { || !Eof() .And. SD1->D1_FILIAL == xFilial("SD1") .And. SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO == SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO}
	aRecSD1	:= BuildAcols("SD1",1,SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO,oGetDados:aHeader,bCondic,(l070Deleta))
	M4M070CabOk(oMsmGet,l070Visual)
	For nx := 1 to Len(aRecSD1)
		SD1->(dbGoto(aRecSD1[nx]))
		MaFisIniLoad(nx)
		For ny := 1 To Len(aRelImp)
			If aRelImp[ny][1]=="SD1"
				MaFisLoad(aRelImp[ny][3],SD1->(FieldGet(FieldPos(aRelImp[ny][2]))),nx)
			EndIf
		Next ny
		MaFisEndLoad(nx,2)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa o Refresh nos valores de impostos.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M4M070Rfsh(@a070Var)
	Next	
EndIf
M->F1_TIPO  := "5"
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(oMsmGet:ChkRequired().And.oGetDados:TudoOk(),(lOk:=.T.,oDlg:End()),lOk:=.F.) },{||oDlg:End()},,aButtons) 

If lOk .And. (!l070Visual .Or. l070Deleta)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa a gravacao atraves nas funcoes MATXFIS         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Begin Transaction
		M4M070Grv(nRecSF1,aRecSD1,l070Deleta,oGetDados:aCols,oGetDados:aHeader,a070Var)
	End Transaction
EndIf
       
MaFisEnd()

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M4M070Grv³ Autor ³ Julio Cesar            ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao do Remito de Saida                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M4M070Grv(nRecSF1,aRecSD1,lDeleta,aCols,aHeader,a070Var)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M070Grv(nRecSF1,aRecSD1,lDeleta,aCols,aHeader,a070Var)
Local lRet      := .F.
Local nx
Local ny
Local bCampo 	:= {|n| FieldName(n) }
Local lAltera	:= (nRecSF1!=Nil)
Local cNumPed   := ""

If !lDeleta
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a gravacao do cabecalho do Remito Dev. - SF1 ³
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
	SF1->F1_FILAIL  := xFilial("SF1")
	SF1->F1_DTDIGIT := dDataBase()	
	SF1->F1_TIPO    := "5" 
	SF1->F1_VALMERC := a070Var[VALMERC]	
	SF1->F1_VALBRUT := a070Var[TOTPED]
	SF1->F1_ESPECIE := "RDV"	
	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1")+SF1->F1_PESSOA))
	SF1->F1_EST     := SA1->A1_EST
	MsUnlock()
	For nx := 1 to Len(aCols)
		If !aCols[nx][Len(aCols[nx])]
			dbSelectArea("SD1")
			If nx <= Len(aRecSD1)
				dbGoto(aRecSD1[nx])
				RecLock("SD1",.F.)
				lRet := M4M070AvalNF(2,"SD1") .Or. lRet
			Else
				RecLock("SD1",.T.)
			EndIf    
			For nY := 1 To Len(aHeader)
				If ( aHeader[nY][10] != "V" )
					FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY])
				EndIf
			Next nY    
			SD1->D1_FILAIL  := xFilial("SD1")
			SD1->D1_DOC		:= SF1->F1_DOC
			SD1->D1_PESSOA	:= SF1->F1_PESSOA
			SD1->D1_SERIE	:= SF1->F1_SERIE
			SD1->D1_TIPO	:= SF1->F1_TIPO
			SD1->D1_EMISSAO	:= SF1->F1_EMISSAO
			SD1->D1_DTDIGIT	:= dDatabase()
			lRet := M4M070AvalNF(1,"SD1") .or. lRet
			MsUnlock()
		Else
			If nx <= Len(aRecSD1)
				dbGoto(aRecSD1[nx])
				RecLock("SD1",.F.,.T.)
				lRet := M4M070AvalNF(2,"SD1") .Or. lRet
				lRet := M4M070AvalNF(3,"SD1") .Or. lRet
				dbDelete()
				MsUnlock()
			EndIf
		EndIf
	Next
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua o estorno do Pedido de Vendas                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SD1")
	dbGoto(aRecSD1[1])	
	dbSelectArea("SF1")
	dbGoto(nRecSF1)
	RecLock("SF1",.F.,.T.)
	dbDelete()
	MsUnlock()
	dbSelectArea("SD1")
	For nx := 1 to Len(aRecSD1)
		dbGoto(aRecSD1[nx])
		RecLock("SD1",.F.,.T.)
		lRet := M4M070AvalNF(2,"SD1") .Or. lRet
		lRet := M4M070AvalNF(3,"SD1") .Or. lRet
		dbDelete()
		MsUnlock()
	Next nx
EndIf

If lRet
	SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndIf
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M4M070AvalNF³ Autor ³ Julio Cesar         ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao dos arquivos atualizados pela gravacao   ³±±
±±³          ³da Devolucao do Remito de Saida                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M4M070AvalNF(nOpcx,cAlias)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpcx : Opcao - 1 Inclusao , 2 Estorno, 3 Exclusao          ³±±
±±³          ³cAlias: Alias do Arquivo de Notas Fiscais                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4M070AvalNF(nOpcx,cAlias)
Local lRet     := .F.
Local aArea    := GetArea()
Local aAreaSD1 := {}

SF4->(dbSetOrder(1))
SF4->(dbSeek(xFilial("SF4")+(cAlias)->D1_TES))

Do Case
	Case nOpcx==1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os saldos em estoque                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF4->F4_ESTOQUE == "1" .and. SMSeekSB2((cAlias)->D1_CODPROD,(cAlias)->D1_LOCAL,(cAlias)->D1_FILIAL,(cAlias)->D1_LOTE,(cAlias)->D1_DTVALID,(cAlias)->D1_DTFABRI)
			RecLock("SB2",.F.)
			SB2->B2_QATU  += (cAlias)->D1_QUANT
			MsUnlock()
			lRet := .T.
		EndIf
		If !Empty((cAlias)->D1_REMITO) 
			aAreaSD1 := (cAlias)->(GetArea())
            DbSelectArea("SD2")
            DbSetOrder(1)
			If dbSeek(xFilial("SD2")+(cAlias)->D1_REMITO+(cAlias)->D1_SERIREM+;
			          (cAlias)->D1_PESSOA+"4"+(cAlias)->D1_ITEMREM)			                   	
			   RecLock("SD2",.F.)			
			   SD2->D2_QTDDEV += (cAlias)->D1_QUANT			
			   MsUnLock()			
			EndIf                   
			(cAlias)->(RestArea(aAreaSD1))			
		EndIf		
	Case nOpcx == 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os saldos em estoque                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF4->F4_ESTOQUE == "1" .and. SMSeekSB2((cAlias)->D1_CODPROD,(cAlias)->D1_LOCAL,(cAlias)->D1_FILIAL,(cAlias)->D1_LOTE,(cAlias)->D1_DTVALID,(cAlias)->D1_DTFABRI)
			RecLock("SB2",.F.)
			SB2->B2_QATU  -= (cAlias)->D1_QUANT 
			MsUnlock()
			lRet := .T.
		EndIf
		If !Empty((cAlias)->D1_REMITO) 
			aAreaSD1 := (cAlias)->(GetArea())
            DbSelectArea("SD2")
            DbSetOrder(1)
			If dbSeek(xFilial("SD2")+(cAlias)->D1_REMITO+(cAlias)->D1_SERIREM+;
			          (cAlias)->D1_PESSOA+"4"+(cAlias)->D1_ITEMREM)
			   RecLock("SD2",.F.)			
			   SD2->D2_QTDDEV -= (cAlias)->D1_QUANT			
			   MsUnLock()			
			EndIf                   
			(cAlias)->(RestArea(aAreaSD1))			
		EndIf				
	Case nOpcx == 3
		// Nil
EndCase


RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M070RObj³ Autor ³ Julio Cesar           ³ Data ³20.02.2002³±±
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
Function M4M070RObj(aObj)
Local nx

For nx := 1 to Len(aObj)
	aObj[nx]:Refresh()
Next

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M070Rfsh³ Autor ³ Julio Cesar           ³ Data ³21.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o conteudo dos Gets do Folder.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function M4M070Rfsh(a070Var)

Local aArea	  := GetArea()
Local nTotImp := 0  
Local nI      := 0

If 	(AllTrim(SubStr(ReadVar(),4,10)) <> "D1_TES") .and.;
	(AllTrim(SubStr(ReadVar(),4,10)) <> "D1_CFOP")
		
	a070Var[VALMERC]:= MaFisRet(,"NF_VALMERC")
	For nI := 1 To 9
		nTotImp += MaFisRet(,"NF_VALIV"+AllTrim(Str(nI)))	              
	Next	
	a070Var[TOTPED]	:= MaFisRet(,"NF_TOTAL")
	a070Var[TOTPED]	-= nTotImp
EndIf

RestArea(aArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M070CabOk³ Autor ³ Julio Cesar          ³ Data ³ 10.12.99 ³±±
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
Function M4M070CabOk(oMsmGet,lVisual)
Local cTipo
Local lRet 	:= .T.
          
//Eh informado o tipo para que nao de erro na validacao do cabecalho.                       
M->F1_TIPO := "5"

If !oMsmGet:ChkRequired()
	lRet := .F.
	oMsmGet:oBox:SetFocus()
Else
	cTipo := " "
	If !MaFisFound("NF")
		MaFisIni(M->F1_PESSOA,"C",cTipo,Nil,aRelImp,,!lVisual)
	EndIf
EndIf 

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M070Legen³ Autor ³ Julio Cesar          ³ Data ³20-02-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria uma janela contendo a legenda da mBrowse ou retorna a  ³±±
±±³          ³para o BROWSE                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M070Legen(nReg)
Local uRetorno := .T.                                   
Local cNomeDoc     := STR0039+FieldDic("D1_REMITO",SD_FTITLE,"SD1")+STR0037 //"Devolucao de "+cNomeDoc+" de Saida"
Local aLegenda := {	{"BR_AMARELO",cNomeDoc}}                           

If nReg = Nil
	uRetorno := {}
	Aadd(uRetorno, { {||SF1->F1_TIPO=="5"}	, aLegenda[1][1]})
Else
	BrwLegenda(cNomeDoc, STR0006, aLegenda) //cNomeDoc###"Legenda"
Endif

Return uRetorno

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M070DelF1 ³ Autor ³ Julio Cesar           ³ Data ³11.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de validacao da exclusao de um remito de Saida        ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero do Registro do SF1.                       (OPC)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica se a nota pode ser excluida                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo validar a exclusao de uma Nota ³±±
±±³          ³fiscal de Saida/Documento de Saida.                          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M070DelF1(nRecSF1)

Local lRetorno := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa os parametros da Rotina                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nRecSF1 <> Nil
	dbSelectArea("SF1")
	dbGoto(nRecSF1)
EndIf

Return lRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M070Filt  ³ Autor ³ Julio Cesar           ³ Data ³ 04-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o filtro da mBrowse para exibir somente as devolucoes ³±±
±±³          ³de remito.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M070Filt()

Return "5"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M070SelRm³ Autor ³ Fernando Machima      ³ Data ³12.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tela de selecao de Remitos de Saida Origem                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M4M070SelRm()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M070SelRm(oGetDados)

Local cSeek
Local n				:= oGetDados:nAT
Local nOpca 		:= 0
Local aArea			:= GetArea()
Local aAreaSD1		:= SD1->(GetArea())
Local aAreaSF1		:= SF1->(GetArea())
Local nFreeQt		:= 0
Local aArrSldo		:= {}
Local aArrayF4		:= {}
Local nPosPRD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_CODPROD" })
Local nPosREM		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_REMITO" })
Local nPosSER		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_SERIREM" })
Local nPosITM		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_ITEMREM" })
Local nPosQTD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_QUANT" })
Local cVar			:= oGetDados:aCols[n][nPosPrd]
Local nSavQual
Local aCab, aNew, nAuxNew
Local lRet103Vpc    := .T.
Local cNomeDoc      := FieldDic("D1_REMITO",SD_FTITLE,"SD1")+STR0037  //cNomeDoc+" de saida"         
Local nAuxCNT 		:= 0

Local oQual
Local oDlg

If MaFisFound('NF')
	dbSelectArea("SF2")
	dbSetOrder(4)
	If dbSeek(xFilial("SF2")+"4"+M->F1_PESSOA)
		If Empty(cVar)
			dbSelectArea("SD2")
			dbSetOrder(5)
			cSeek := SF2->F2_TIPO+SF2->F2_PESSOA
			dbSeek(xFilial("SD2")+cSeek)
		Else
			dbSelectArea("SD2")
			dbSetOrder(6)
			cSeek := SF2->F2_TIPO+cVar+SF2->F2_PESSOA
			dbSeek(xFilial("SD2")+cSeek)
		EndIf

		If !Eof()
			If Empty(cVar)
				cCond := "D2_TIPO+D2_PESSOA"
			Else
				cCond := "D2_TIPO+D2_CODPROD+D2_PESSOA"
			EndIf

			While !Eof() .And. cSeek == &(cCond) .And. SF2->F2_FILIAL == xFilial("SF2")
				SF2->(dbSetOrder(1))
				SF2->(dbSeek(xFilial("SF2")+SD2->D2_DOC))
				nFreeQT := 0
				For nAuxCNT := 1 To Len( oGetDados:aCols )
					If (nAuxCNT # n) .And. ;
							(oGetDados:aCols[ nAuxCNT,nPosPRD ] == D2_CODPROD) .And. ;
							(oGetDados:aCols[ nAuxCNT,nPosREM ] == D2_DOC)     .And. ; 
							(oGetDados:aCols[ nAuxCNT,nPosSER ] == D2_SERIE)   .And. ;
							(oGetDados:aCols[ nAuxCNT,nPosITM ] == D2_ITEM)    .And. ; 
							!ATail( oGetDados:aCols[ nAuxCNT ] )
						
						nFreeQT += oGetDados:aCols[ nAuxCNT,nPosQTD ]
					EndIf
				Next    
				     
			    If ((nFreeQT := (D2_QUANT-(nFreeQT+D2_QTDDEV))) > 0) .and. (D2_QTDCLAS == 0)
			    	SB1->(dbSetOrder(1))
			    	SB1->(dbSeek(xFilial("SB1")+SD2->D2_CODPROD))
				    AAdd( aArrayF4,{	SD2->D2_DOC,;
					    				SD2->D2_ITEM,;
									    TransForm(nFreeQT,PesqPict("SD2","D2_QUANT")),;
									    Substr(SD2->D2_CODPROD,1,15),;
									    Substr(SB1->B1_DESCRI,1,20),;
									    TransForm(SD2->D2_PRCUNI,PesqPict("SD2","D2_PRCUNI")) ,;
									    DTOC(SF2->F2_EMISSAO),;
									    SD2->D2_LOCAL})
					    AAdd( aArrSldo,{nFreeQT,RecNo()} )
			    EndIf
				dbSkip()
			End

			If !Empty(aArrayF4)
				DEFINE MSDIALOG oDlg FROM 30,20 TO 265,521 TITLE STR0040+cNomeDoc PIXEL //"Selecionar "+cNomeDoc

				aCab := {cNomeDoc,STR0018,STR0019,STR0021,STR0022,STR0023,STR0024,STR0025} //"Remito"###"Item"###"Saldo"###"Produto"###"Descricao"###"Valor Unit."###"Emissao"###"Armazem"

				oQual := TWBrowse():New( 29,3,245,82,,aCab,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
				oQual:SetArray(aArrayF4)
				oQual:bLine := { || aArrayF4[oQual:nAT] }

				If !Empty(cVar)
					@ 15  ,4   SAY STR0021 Of oDlg PIXEL SIZE 47 ,9	 //"Produto"
					@ 14  ,33  MSGET cVar PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
				Else  
					@ 15  ,4   SAY STR0040+cNomeDoc Of oDlg PIXEL SIZE 120 ,9  //"Selecionar "+cNomeDoc
				EndIf

				ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nSavQual:=oQual:nAT,nOpca:=1,oDlg:End()},{||oDlg:End()})

				If nOpca == 1
					dbSelectArea("SD2")
					dbGoto(aArrSldo[nSavQual][2])
					M070SD1ToaCols(aArrSldo[nSavQual][2],oGetDados:nAT,aArrSldo[nSavQual][1],,oGetDados)
				EndIf
				Eval(bListRefresh)
				Eval(bDoRefresh)
			Else
				HELP(2,"SCANREM",STR0041+cNomeDoc+STR0042,STR0044) //"Nao existem "+cNomeDoc+" em aberto para este Cliente/Produto"###"Verifique se os dados foram preenchidos corretamente"			
			EndIf
		Else
			HELP(2,"SCANREM",STR0041+cNomeDoc+STR0043,STR0044) //"Nao existem "+cNomeDoc+"para este Cliente/Produto"###"Verifique se os dados foram preenchidos corretamente"			              
		EndIf
	Else
		HELP(2,"SCANREM",STR0041+cNomeDoc+STR0043,STR0044) //"Nao existem "+cNomeDoc+"para este Cliente/Produto"###"Verifique se os dados foram preenchidos corretamente"			
	EndIf
Else
	HELP(2,"CABOK",STR0027,STR0028) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
EndIf

RestArea(aAreaSD1)
RestArea(aAreaSF1)
RestArea(aArea) 

Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M070SD1ToaCols³ Autor ³ Fernando Machima  ³ Data ³12.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega os dados do Remito Saida Origem no item especificado³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M070SD1ToaCols(nRecSD2,nItem,nSalRem,cItem,oGetDados)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Numero do registro do SD2                           ³±±
±±³          ³ExpN2 : Item do Remito                                      ³±±
±±³          ³ExpN3 : Saldo do Remito                                     ³±±
±±³          ³ExpC4 : Item a ser carregado no oGetDados:aCols ( D2_ITEM ) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M070SD1ToaCols(nRecSD2,nItem,nSalRem,cItem,oGetDados)

Local aArea		:= GetArea()
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSF4	:= SF4->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local cMoeda    := "1"
Local cTESDev   := ""
Local cCFOPDev  := ""
Local nPrecoUnit:= 0
Local nPrecoTot := 0
Local nTaxa     := 0
Local nY		:= 0
Local nCntFor 	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia do item                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nItem == Nil .Or. nItem > Len(oGetDados:aCols)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a montagem de uma linha em branco no oGetDados:aCols.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(oGetDados:aCols,Array(Len(oGetDados:aHeader)+1))
	For ny := 1 to Len(oGetDados:aHeader)
		If Trim(oGetDados:aHeader[ny][2]) == "D1_ITEM"
			oGetDados:aCols[Len(oGetDados:aCols)][ny] 	:= IIF(cItem<>Nil,cItem,"01")
		ElseIf ( oGetDados:aHeader[ny][10] <> "V")
			oGetDados:aCols[Len(oGetDados:aCols)][ny] := CriaVar("SD1",oGetDados:aHeader[ny][2])
		EndIf
		oGetDados:aCols[Len(oGetDados:aCols)][Len(oGetDados:aHeader)+1] := .F.
	Next ny
	nItem := Len(oGetDados:aCols)
EndIf

dbSelectArea("SD2")
dbGoto(nRecSD2)

dbSelectArea("SF2")
dbSetOrder(3)
dbSeek(xFilial("SF2")+SD2->D2_TIPO+SD2->D2_DOC+SD2->D2_SERIE)

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+SD2->D2_CODPROD)

If SD2->(!Eof())
	cMoeda    := Str(Max(Val(SF2->F2_MOEDA),1))
	IIf(SF2->F2_TXMOEDA > 0,nTaxa := SF2->F2_TXMOEDA,nTaxa := 0)	   
	MaFisIniLoad(nItem)
	SF4->(DbSetOrder(1))
	If SF4->(DbSeek(xFilial("SF4")+SD2->D2_TES))	
	   cTESDev  := SF4->F4_TESDV
	   If !Empty(cTESDev)
	      If SF4->(DbSeek(xFilial("SF4")+cTESDev))	
	         cCFOPDev  := SF4->F4_CF
	      EndIf
	   EndIf
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os demais campos do Pedido                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCntFor := 1 To Len(oGetDados:aHeader)
		Do Case
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_CODPROD"
				oGetDados:aCols[nItem,nCntFor] := SD2->D2_CODPROD
				MaFisLoad("IT_PRODUTO",SD2->D2_CODPROD,nItem)
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_CODUM"
				oGetDados:aCols[nItem,nCntFor] := SD2->D2_CODUM
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_QUANT"
				oGetDados:aCols[nItem,nCntFor] := nSalRem
				MaFisLoad("IT_QUANT",nSalRem,nItem)			
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_PRCUNI"
		        nPrecoUnit  := xMoeda(SD2->D2_PRCUNI,Val(cMoeda),Val(M->F1_MOEDA),M->F1_EMISSAO,,IIf(nTaxa>0,nTaxa,0))								
				oGetDados:aCols[nItem,nCntFor] := nPrecoUnit
				MaFisLoad("IT_PRCUNI",nPrecoUnit,nItem)			
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_TOTAL"
		        nPrecoTot  := xMoeda(SD2->D2_TOTAL,Val(cMoeda),Val(M->F1_MOEDA),M->F1_EMISSAO,,IIf(nTaxa>0,nTaxa,0))					
				oGetDados:aCols[nItem,nCntFor] := nPrecoTot
				MaFisLoad("IT_VALMERC",nPrecoTot,nItem)											
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_LOCAL"
				oGetDados:aCols[nItem,nCntFor] := SD2->D2_LOCAL
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_UM"
				oGetDados:aCols[nItem,nCntFor] := SD2->D2_UM
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_DESCRI"
				oGetDados:aCols[nItem,nCntFor] := SD2->D2_DESCRI 
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_REMITO"
				oGetDados:aCols[nItem,nCntFor] := SD2->D2_DOC
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_ITEMREM"
				oGetDados:aCols[nItem,nCntFor] := SD2->D2_ITEM
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_SERIREM"
				oGetDados:aCols[nItem,nCntFor] := SD2->D2_SERIE			
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_TES"
				oGetDados:aCols[nItem,nCntFor] := cTESDev							
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_CFOP"
				oGetDados:aCols[nItem,nCntFor] := cCFOPDev				
		EndCase
	Next
	MaFisEndLoad(nItem)
EndIf

RestArea(aAreaSB1)
RestArea(aAreaSF4)
RestArea(aAreaSD1)
RestArea(aArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M070Del ³ Autor ³ Fernando Machima      ³ Data ³11.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica a delecao da linha                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Objeto a ser verificado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4M070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M070Del(o)

LOCAL nLin  := oGetDados:nAT
LOCAL lRet  := .F.

If DelLinOK("D1")
   MaFisDel(nLin,oGetDados:aCols[nLin][Len(oGetDados:aCols[nLin])])
   Eval(bRefresh)
   lRet  := .T.
EndIf
   
Return (lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M070Tud³ Autor ³ Fernando Machima       ³ Data ³11-06-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida se existe algum item nao deletado no aCols           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM4M070                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M070TudoOK()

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
   HELP(2,"NOITENS",STR0045+cNomeDoc+STR0048+STR0046,STR0047)	 //"Não é possível gravar um(a) "###" de Devolução de Saída "###" sem itens."###"Selecione pelo menos um produto para efetuar a transacao."
EndIf
	
Return (lRet)
