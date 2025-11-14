#INCLUDE "SM2M080.CH"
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
±±³Fun‡…o    ³ SM2M080  ³ Autor ³ Julio Cesar           ³ Data ³ 06-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao dos Remitos de Devolucao de Entrada    ³±±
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
Function SM2M080()

LOCAL cNomeDoc := FieldDic("D2_REMITO",SD_FTITLE,"SD2")

PRIVATE aRelImp		:= MaFisRelImp("MT100",{"SF2","SD2"})

PRIVATE aRotina 	:={	{ STR0001,		"AxPesqui"	,1},; //"Pesquisar"
			   			{ STR0002,		"M2M080Dlg"	,2},; //"Visualizar"
						{ STR0003,		"M2M080Dlg"	,3},; //"Incluir"
						{ STR0005,		"M2M080Dlg"	,5},; //"Excluir"
						{ STR0006,		"M2M080Legen",6} } //"Legenda"

dbSelectArea("SF2")
dbSetOrder(3)
mBrowse("SF2",STR0017+cNomeDoc,aRotina,'M2M080Filt','M2M080Filt',,,M2M080Legen()) //"Devolucao de Remito"

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2M080Dlg³ Autor ³ Julio Cesar            ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de Inclusao/Alteracao/Visualizacao/Exclusao        ³±±
±±³          ³das Notas Fiscais de Entrada                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2M080Dlg(ExpC1,ExpN1,ExpN2)								  ³±±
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
Function M2M080Dlg(cAlias,nReg,nOpc)

Local oDlg
Local nRecSF2
Local aObj[02]

Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aRecSD2	:= {}
Local oWnd		:= GetMainWnd()
Local lOk		:= .F.
Local l080Visual:= .F.
Local l080Inclui:= .F.
Local l080Altera:= .F.
Local l080Deleta:= .F.
Local a080Var	:= {0,0,0,0,0,0,0,0}
Local aButtons	:= {}
Local aCposEnc  := {"F2_TIPO","F2_FORMUL","F2_VEND1","F2_VEND2","F2_COMIS1","F2_COMIS2"} 
Local aCposGet  := {"D2_NFORI","D2_SERIORI","D2_ITEMORI","D2_BASIMP1","D2_VALIMP1",;
					"D2_BASIMP2","D2_VALIMP2","D2_BASIMP3","D2_VALIMP3",;
					"D2_BASIMP3","D2_VALIMP3","D2_BASIMP4","D2_VALIMP4",;
					"D2_BASIMP5","D2_VALIMP5","D2_BASIMP6","D2_VALIMP6",;
					"D2_BASIMP7","D2_VALIMP7","D2_BASIMP8","D2_VALIMP8",;
					"D2_BASIMP9","D2_VALIMP9","D2_VALDESC","D2_NUMPED",;
					"D2_ITEMPC"}
Local nx,ny
Local cNomeDoc  := FieldDic("D2_REMITO",SD_FTITLE,"SD2")

PRIVATE oGetDados
PRIVATE aDupl		:= {}
PRIVATE cMoedaCor	:= "1"
PRIVATE cCondicao	
PRIVATE bDoRefresh		:= {|| Nil } 								// Efetua o Refresh da Tela de Dados Financeiros
PRIVATE bFolderRefresh	:= {|| (M2M080RObj(aObj))}				// Efetua o Refresh do Folder
PRIVATE bGDRefresh		:= {|| (oGetDados:oBrowse:Refresh()) }		// Efetua o Refresh da GetDados
PRIVATE bRefresh		:= {|| (M2M080Rfsh(@a080Var)),(Eval(bFolderRefresh)),Eval(bDoRefresh)}	//Efetua o Refresh da NF
PRIVATE bListRefresh	:= {|| (Eval(bRefresh)),(Eval(bGdRefresh))}	// Carrega os valores da Funcao fiscal e executa o Refresh

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclusao)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case nOpc == 2
		l080Visual := .T.
	Case nOpc == 3
		l080Inclui	:= .T.
		Aadd(aButtons,{"PEDIDO",{|| M2M080SelRm(oGetDados) },STR0015+cNomeDoc+STR0014}) //"Selecionar o Remito de Entrada..."		
	Case nOpc == 5        
		l080Visual	:= .T.	
		l080Deleta	:= .T.
EndCase

cCondicao := IIf(l080Inclui,SF2->(CriaVar("SF2","F2_COND")),SF2->F2_COND)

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

DEFINE MSDIALOG oDlg TITLE STR0017+cNomeDoc From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL  //"Remito de Entrada"
	
oDlg:lMaximized := .F.	

oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"SF2",nOpc,aCposEnc)

oGetDados := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],"SD2",nOpc,,aCposGet,,"M2M080TudoOK","+D2_ITEM",,,,,,,'M2M080Del')
oGetDados:oBrowse:bGotFocus	:= {||M2M080CabOk(oMsmGet,l080Visual) }
			
oFolder := TFolder():New(aPosObj[3,1],aPosObj[3,2],{STR0007},{},oDlg,,,, .T., .F.,aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1],) //"Totais"###"
For nX := 1 to Len(oFolder:aDialogs)
	DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[nX]
Next nX			
                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder dos Totalizadores                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder:aDialogs[1]:oFont := oDlg:oFont
@ 06,aPosGet[1,1] SAY STR0008 Of oFolder:aDialogs[1] PIXEL SIZE 55 ,9  //"Valor da Mercadoria"
@ 05,aPosGet[1,2] MSGET aObj[1] VAR a080Var[VALMERC] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
@ 51,aPosGet[1,1] SAY STR0009+cNomeDoc Of oFolder:aDialogs[1] PIXEL SIZE 58 ,9 //"Total Remito"
@ 49,aPosGet[1,2] MSGET aObj[2] VAR a080Var[TOTPED]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
@ 43,3 TO 46,aPosGet[1,5] LABEL '' OF oFolder:aDialogs[1] PIXEL

If !l080Inclui
	If (l080Altera.Or.l080Deleta) .And. SoftLock("SF2")
		nRecSF2 := SF2->(RecNo())
	EndIf
	M080DelF2(nRecSF2,)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta vetor aCols e trava os registros do SC8 na Alteracao/Exclusao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	bCondic := { || !Eof() .And. SD2->D2_FILIAL == xFilial("SD2") .And. SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO == SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO }
	aRecSD2	:= BuildAcols("SD2",1,SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO,oGetDados:aHeader,bCondic,(l080Altera.Or.l080Deleta))
	M2M080CabOk(oMsmGet,l080Visual)
	For nx := 1 to Len(aRecSD2)
		SD2->(dbGoto(aRecSD2[nx]))
		MaFisIniLoad(nx)
		For ny := 1 To Len(aRelImp)
			If aRelImp[ny][1]=="SD2"
				MaFisLoad(aRelImp[ny][3],SD2->(FieldGet(FieldPos(aRelImp[ny][2]))),nx)
			EndIf
		Next ny
		MaFisEndLoad(nx,2)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa o Refresh nos valores de impostos.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M2M050Rfsh(@a080Var)
	Next	
EndIf
M->F2_TIPO  := "5"
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(oMsmGet:ChkRequired().And.oGetDados:TudoOk(),(lOk:=.T.,oDlg:End()),lOk:=.F.) },{||oDlg:End()},,aButtons) 

If lOk .and. (!l080Visual .or. l080Deleta)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa a gravacao atraves nas funcoes MATXFIS         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Begin Transaction
		M2M080Grv(nRecSF2,aRecSD2,l080Deleta,oGetDados:aCols,oGetDados:aHeader,a080Var)
	End Transaction
EndIf
       
MaFisEnd()

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2M080Grv³ Autor ³ Julio Cesar            ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao da Nota Fiscal de Entrada                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2040Grv(nRecSF2,aRecSD2,lDeleta)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M080Grv(nRecSF2,aRecSD2,lDeleta,aCols,aHeader,a080Var)
Local lRet      := .F.
Local nx
Local ny
Local bCampo 	:= {|n| FieldName(n) }
Local lAltera	:= (nRecSF2!=Nil)

If !lDeleta
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a gravacao do cabecalho Remito Dev. - SF2    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF2")
	If lAltera
		dbGoto(nRecSF2)
		RecLock("SF2",.F.)
	Else
		RecLock("SF2",.T.)
	EndIf
	For nx := 1 TO FCount()
		FieldPut(nx,M->&(EVAL(bCampo,nx)))
	Next nx
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a gravacao dos campos referentes ao imposto   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SF2->F2_DTDIGIT := dDataBase()	
	SF2->F2_TIPO    := "5"
	SF2->F2_ESPECIE := "RDV" 
	SF2->F2_VALMERC := a080Var[VALMERC]	
	SF2->F2_VALBRUT := a080Var[TOTPED]
	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1")+SF2->F2_PESSOA))
	SF2->F2_EST     := SA1->A1_EST
	SF2->F2_FILIAL  := xFilial("SF2")
	MsUnlock()
	For nx := 1 to Len(aCols)
		If !aCols[nx][Len(aCols[nx])]
			dbSelectArea("SD2")
			If nx <= Len(aRecSD2)
				dbGoto(aRecSD2[nx])
				RecLock("SD2",.F.)
				lRet := M2M080AvalNF(1,"SD2") .Or. lRet
			Else
				RecLock("SD2",.T.)
			EndIf    
			For nY := 1 To Len(aHeader)
				If ( aHeader[nY][10] != "V" )
					FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY])
				EndIf
			Next nY
			SD2->D2_DOC		:= SF2->F2_DOC
			SD2->D2_PESSOA	:= SF2->F2_PESSOA
			SD2->D2_SERIE	:= SF2->F2_SERIE
			SD2->D2_TIPO	:= SF2->F2_TIPO
			SD2->D2_EMISSAO	:= SF2->F2_EMISSAO			
			SD2->D2_DTDIGIT := dDataBase()
			SD2->D2_FILIAL  := xFilial("SD2")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua a gravacao dos campos referentes aos impostos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lRet := M2M080AvalNF(2,"SD2") .Or. lRet
			MsUnlock()
		Else
			If nx <= Len(aRecSD2)
				dbGoto(aRecSD2[nx])
				RecLock("SD2",.F.,.T.)
				lRet := M2M080AvalNF(1,"SD2") .Or. lRet
				lRet := M2M080AvalNF(3,"SD2") .Or. lRet
				dbDelete()
				MsUnlock()
			EndIf
		EndIf
	Next
Else
	dbSelectArea("SF2")
	dbGoto(nRecSF2)
	RecLock("SF2",.F.,.T.)
	dbDelete()
	MsUnlock()
	dbSelectArea("SD2")
	For nx := 1 to Len(aRecSD2)
		dbGoto(aRecSD2[nx])
		RecLock("SD2",.F.,.T.)
		lRet := M2M080AvalNF(1,"SD2") .Or. lRet
		lRet := M2M080AvalNF(3,"SD2") .Or. lRet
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
±±³Fun‡„o	 ³M2M080AvalNF³ Autor ³ Julio Cesar         ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao dos arquivos atualizados pela gravacao   ³±±
±±³          ³da Nota Fiscal de Entrada                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2M080AvalNF(nOpcx,cAlias)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpcx : Opcao - 1 Inclusao , 2 Estorno, 3 Exclusao          ³±±
±±³          ³cAlias: Alias do Arquivo de Notas Fiscais                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M2M080AvalNF(nOpcx,cAlias)
Local lRet     := .T.
Local aArea	   := GetArea()
Local nQtdeDev   := 0    

SF4->(dbSetOrder(1))
SF4->(dbSeek(xFilial("SF4")+(cAlias)->D2_TES))

Do Case
	Case nOpcx==1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os saldos em estoque                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF4->F4_ESTOQUE == "1" .and. SMSeekSB2((cAlias)->D2_CODPROD,(cAlias)->D2_LOCAL,(cAlias)->D2_FILIAL,(cAlias)->D2_LOTE,(cAlias)->D2_DTVALID,(cAlias)->D2_DTFABRI)
			RecLock("SB2",.F.)
			SB2->B2_QATU += (cAlias)->D2_QUANT
			MsUnlock()
			lRet := .T.
		EndIf        				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Baixa o Remito de Compras                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty((cAlias)->D2_REMITO) 
			aAreaSD2 := (cAlias)->(GetArea())
			dbSelectArea("SD1")
			dbSetOrder(1)
			If dbSeek(xFilial("SD1")+(cAlias)->D2_REMITO+(cAlias)->D2_SERIREM+;
			          (cAlias)->D2_PESSOA+"4"+(cAlias)->D2_ITEMREM)			   
			   RecLock("SD1",.F.)
			   D1_QTDDEV -= (cAlias)->D2_QUANT  //Atualiza quantidade devolvida no remito de entrada original
			   MsUnLock()			                   	
			EndIf                   
			(cAlias)->(RestArea(aAreaSD2))			
		EndIf
	Case nOpcx == 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os saldos em estoque                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF4->F4_ESTOQUE == "1" .and. SMSeekSB2((cAlias)->D2_CODPROD,(cAlias)->D2_LOCAL,(cAlias)->D2_FILIAL,(cAlias)->D2_LOTE,(cAlias)->D2_DTVALID,(cAlias)->D2_DTFABRI)
			RecLock("SB2",.F.)
			SB2->B2_QATU -= (cAlias)->D2_QUANT
			MsUnlock()
			nQtdeDev := (cAlias)->D2_QUANT
			lRet := .T.
		EndIf             
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza a qtde devolvida do Remito de Compras       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                        
		If !Empty((cAlias)->D2_REMITO) 
			aAreaSD2 := (cAlias)->(GetArea())
			dbSelectArea("SD1")
			dbSetOrder(1)
			If dbSeek(xFilial("SD1")+(cAlias)->D2_REMITO+(cAlias)->D2_SERIREM+;
			          (cAlias)->D2_PESSOA+"4"+(cAlias)->D2_ITEMREM)			   
			   RecLock("SD1",.F.)				  
			   SD1->D1_QTDDEV+= nQtdeDev				  
			   MsUnLock()			      			                   	
			EndIf   
			(cAlias)->(RestArea(aAreaSD2))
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
±±³Fun‡…o    ³M2M080RObj³ Autor ³ Edson Maricate        ³ Data ³20.02.2002³±±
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
Function M2M080RObj(aObj)
Local nx

For nx := 1 to Len(aObj)
	aObj[nx]:Refresh()
Next

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M080Rfsh³ Autor ³ Edson Maricate        ³ Data ³21.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o conteudo dos Gets do Folder.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function M2M080Rfsh(a080Var)

Local aArea	  := GetArea()
Local nTotImp := 0  
Local nI      := 0

If 	(AllTrim(SubStr(ReadVar(),4,10)) <> "D2_TES") .and.;
	(AllTrim(SubStr(ReadVar(),4,10)) <> "D2_CFOP")
		
	a080Var[VALMERC]:= MaFisRet(,"NF_VALMERC")
	For nI := 1 To 9
		nTotImp += MaFisRet(,"NF_VALIV"+AllTrim(Str(nI)))	              
	Next	
	a080Var[TOTPED]	:= MaFisRet(,"NF_TOTAL")
	a080Var[TOTPED]	-= nTotImp
EndIf

RestArea(aArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M080CabOk³ Autor ³ Julio Cesar          ³ Data ³ 10.12.99 ³±±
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
Function M2M080CabOk(oMsmGet,lVisual)
Local cTipo
Local lRet 	:= .T.
          
//Eh informado o tipo para que nao de erro na validacao do cabecalho.                       
M->F2_TIPO := "5"

If !oMsmGet:ChkRequired()
	lRet := .F.
	oMsmGet:oBox:SetFocus()
Else
	cTipo := " "
	If !MaFisFound("NF")
		MaFisIni(M->F2_PESSOA,"F",cTipo,Nil,aRelImp,,!lVisual)
	EndIf
EndIf 

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M080SelRm³ Autor ³ Julio Cesar           ³ Data ³08.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tela de importacao de Pedidos de Compra por Item.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M2M080SelRm()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M080SelRm(oGetDados)

Local cSeek
Local n				:= oGetDados:nAT
Local nOpca 		:= 0
Local aArea			:= GetArea()
Local aAreaSD2		:= SD2->(GetArea())
Local aAreaSF2		:= SF2->(GetArea())
Local nFreeQt		:= 0
Local aArrSldo		:= {}
Local aArrayF4		:= {}
Local nPosPRD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D2_CODPROD" })
Local nPosREM		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D2_REMITO" })
Local nPosSER		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D2_SERIREM" })
Local nPosITM		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D2_ITEMREM" })
Local nPosQTD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D2_QUANT" })
Local cVar			:= oGetDados:aCols[n][nPosPrd]
Local nSavQual
Local aCab, aNew, nAuxNew
Local lRet103Vpc    := .T.
Local cNomeDoc      := FieldDic("D2_REMITO",SD_FTITLE,"SD2")
Local nAuxCNT 		:= 0

Local oQual
Local oDlg

Private cFilSD1     := ""

If MaFisFound('NF')
	dbSelectArea("SF1")  //Busca no remito de entrada original
	dbSetOrder(4)
	If dbSeek(xFilial("SF1")+"4"+M->F2_PESSOA)
		If Empty(cVar)
			dbSelectArea("SD1")
			dbSetOrder(4)
			cSeek := SF1->F1_TIPO+SF1->F1_PESSOA
			dbSeek(xFilial("SD1")+cSeek)
		Else
			dbSelectArea("SD1")
			dbSetOrder(5)
			cSeek := SF1->F1_TIPO+cVar+SF1->F1_PESSOA
			dbSeek(xFilial("SD1")+cSeek)
		EndIf

		If !Eof()
			If Empty(cVar)
				cCond := "D1_TIPO+D1_PESSOA"
			Else
				cCond := "D1_TIPO+D1_CODPROD+D1_PESSOA"
			EndIf
            
			cFilSD1 := xFilial("SD1")
			While SD1->D1_FILIAL == cFilSD1 .And. !Eof() .And. cSeek == &(cCond)
				SF1->(dbSetOrder(1))
				SF1->(dbSeek(xFilial("SF1")+SD1->D1_DOC))
				nFreeQT := 0
				For nAuxCNT := 1 To Len( oGetDados:aCols )
					If (nAuxCNT # n) .And. ;
							(oGetDados:aCols[ nAuxCNT,nPosPRD ] == D1_CODPROD) .And. ;
							(oGetDados:aCols[ nAuxCNT,nPosREM ] == D1_DOC)     .And. ; 
							(oGetDados:aCols[ nAuxCNT,nPosSER ] == D1_SERIE)   .And. ;
							(oGetDados:aCols[ nAuxCNT,nPosITM ] == D1_ITEM)    .And. ; 
							!ATail( oGetDados:aCols[ nAuxCNT ] )
						
						nFreeQT += oGetDados:aCols[ nAuxCNT,nPosQTD ]
					EndIf
				Next    
				     
			    If ((nFreeQT := (D1_QUANT-(nFreeQT+D1_QTDDEV))) > 0) .and. (D1_QTDCLAS == 0)
			    	SB1->(dbSetOrder(1))
			    	SB1->(dbSeek(xFilial("SB1")+SD1->D1_CODPROD))
				    AAdd( aArrayF4,{	SD1->D1_DOC,;
					    				SD1->D1_ITEM,;
									    TransForm(nFreeQT,PesqPict("SD1","D1_QUANT")),;
									    Substr(SD1->D1_CODPROD,1,15),;
									    Substr(SB1->B1_DESCRI,1,20),;
									    TransForm(SD1->D1_PRCUNI,PesqPict("SD1","D1_PRCUNI")) ,;
									    DTOC(SF1->F1_EMISSAO),;
									    SD1->D1_LOCAL})
					    AAdd( aArrSldo,{nFreeQT,RecNo()} )
			    EndIf
				dbSkip()
			End

			If !Empty(aArrayF4)
				DEFINE MSDIALOG oDlg FROM 30,20 TO 265,521 TITLE STR0016+cNomeDoc PIXEL //"Selecione o "+cNomeDoc

				aCab := {cNomeDoc,STR0018,STR0019,STR0020,STR0021,STR0022,STR0023,STR0024} //"Remito"###"Item"###"Saldo"###"Produto"###"Descricao"###"Valor Unit."###"Emissao"###"Armazem"

				oQual := TWBrowse():New( 29,3,245,82,,aCab,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
				oQual:SetArray(aArrayF4)
				oQual:bLine := { || aArrayF4[oQual:nAT] }

				If !Empty(cVar)
					@ 15  ,4   SAY STR0020 Of oDlg PIXEL SIZE 47 ,9	 //"Produto"
					@ 14  ,33  MSGET cVar PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
				Else  
					@ 15  ,4   SAY STR0016+cNomeDoc+STR0014 Of oDlg PIXEL SIZE 120 ,9  //Selecione o Remito de Entrada...
				EndIf

				ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nSavQual:=oQual:nAT,nOpca:=1,oDlg:End()},{||oDlg:End()})

				If nOpca == 1
					dbSelectArea("SD1")
					dbGoto(aArrSldo[nSavQual][2])
					M080SD1ToaCols(aArrSldo[nSavQual][2],oGetDados:nAT,aArrSldo[nSavQual][1],,oGetDados)
				EndIf
				Eval(bListRefresh)
				Eval(bDoRefresh)
			Else
				HELP(2,"SCANPED",STR0025+cNomeDoc+STR0026,"") //"Nao existe Remito para este Fornecedor/Produto"
			EndIf
		Else
			HELP(2,"SCANPED",STR0025+cNomeDoc+STR0026,"") //"Nao existe Remito para este Fornecedor/Produto"
		EndIf
	Else
		HELP(2,"SCANPED",STR0025+cNomeDoc+STR0026,"") //"Nao existe Remito para este Fornecedor/Produto"
	EndIf
Else
	HELP(2,"CABOK",STR0027,STR0028) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
EndIf

RestArea(aAreaSD2)
RestArea(aAreaSF2)
RestArea(aArea) 

Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M080SD1ToaCols³ Autor ³ Julio Cesar       ³ Data ³14.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega os dados do Pedido no item especificado.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Void M080SD1TooGetDados:aCols(ExpN1,ExpC1)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Numero do registro do SD1                           ³±±
±±³          ³ExpN2 : Item do Remito                                      ³±±
±±³          ³ExpN3 : Saldo do Remito                                     ³±±
±±³          ³ExpC4 : Item a ser carregado no oGetDados:aCols ( D1_ITEM ) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M080SD1ToaCols(nRecSD1,nItem,nSalRem,cItem,oGetDados)

Local aArea		:= GetArea()
Local aAreaSD2	:= SD2->(GetArea())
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
		If Trim(oGetDados:aHeader[ny][2]) == "D2_ITEM"
			oGetDados:aCols[Len(oGetDados:aCols)][ny] 	:= IIF(cItem<>Nil,cItem,"01")
		ElseIf ( oGetDados:aHeader[ny][10] <> "V")
			oGetDados:aCols[Len(oGetDados:aCols)][ny] := CriaVar("SD2",oGetDados:aHeader[ny][2])
		EndIf
		oGetDados:aCols[Len(oGetDados:aCols)][Len(oGetDados:aHeader)+1] := .F.
	Next ny
	nItem := Len(oGetDados:aCols)
EndIf

dbSelectArea("SD1")
dbGoto(nRecSD1)

dbSelectArea("SF1")
dbSetOrder(3)
dbSeek(xFilial("SF1")+SD1->D1_TIPO+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA)

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+SD1->D1_CODPROD)

If SD1->(!Eof())
	cMoeda    := Str(Max(Val(SF1->F1_MOEDA),1))
	IIf(SF1->F1_TXMOEDA > 0,nTaxa := SF1->F1_TXMOEDA,nTaxa := 0)	   
	MaFisIniLoad(nItem)
	SF4->(DbSetOrder(1))
	If SF4->(DbSeek(xFilial("SF4")+SD1->D1_TES))	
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
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D2_CODPROD"
				oGetDados:aCols[nItem,nCntFor] := SD1->D1_CODPROD
				MaFisLoad("IT_PRODUTO",SD1->D1_CODPROD,nItem)
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D2_CODUM"
				oGetDados:aCols[nItem,nCntFor] := SD1->D1_CODUM
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D2_QUANT"
				oGetDados:aCols[nItem,nCntFor] := nSalRem
				MaFisLoad("IT_QUANT",nSalRem,nItem)			
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D2_PRCUNI"
		        nPrecoUnit  := xMoeda(SD1->D1_PRCUNI,Val(cMoeda),Val(M->F2_MOEDA),M->F2_EMISSAO,,IIf(nTaxa>0,nTaxa,0))					
				oGetDados:aCols[nItem,nCntFor] := nPrecoUnit
				MaFisLoad("IT_PRCUNI",nPrecoUnit,nItem)			
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D2_TOTAL"
		        nPrecoTot  := xMoeda(SD1->D1_TOTAL,Val(cMoeda),Val(M->F2_MOEDA),M->F2_EMISSAO,,IIf(nTaxa>0,nTaxa,0))					
				oGetDados:aCols[nItem,nCntFor] := nPrecoTot
				MaFisLoad("IT_VALMERC",nPrecoTot,nItem)							
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D2_LOCAL"
				oGetDados:aCols[nItem,nCntFor] := SD1->D1_LOCAL
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D2_UM"
				oGetDados:aCols[nItem,nCntFor] := SD1->D1_UM
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D2_DESCRI"
				oGetDados:aCols[nItem,nCntFor] := SD1->D1_DESCRI 
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D2_REMITO"
				oGetDados:aCols[nItem,nCntFor] := SD1->D1_DOC
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D2_ITEMREM"
				oGetDados:aCols[nItem,nCntFor] := SD1->D1_ITEM
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D2_SERIREM"
				oGetDados:aCols[nItem,nCntFor] := SD1->D1_SERIE			
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D2_TES"
				oGetDados:aCols[nItem,nCntFor] := cTESDev							
			Case Trim(oGetDados:aHeader[nCntFor,2]) == "D2_CFOP"
				oGetDados:aCols[nItem,nCntFor] := cCFOPDev
		EndCase
	Next
	MaFisEndLoad(nItem)
EndIf

RestArea(aAreaSB1)
RestArea(aAreaSF4)
RestArea(aAreaSD2)
RestArea(aArea)

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M080Legen³ Autor ³ Julio Cesar          ³ Data ³20-02-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria uma janela contendo a legenda da mBrowse ou retorna a  ³±±
±±³          ³para o BROWSE                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M080Legen(nReg)                         

Local uRetorno := .T.
Local cNomeDocDev  := FieldDIC( "D2_REMITO",SD_FTITLE,"SD2") //" de Devolucao de Entrada"   
Local aLegenda := {	{"BR_AMARELO"  , cNomeDocDev}}  //"Remito de Devolucao de Entrada"

If nReg = Nil
	uRetorno := {}
	Aadd(uRetorno, { {||SF2->F2_TIPO=="5"}	, aLegenda[1][1]})
Else
	BrwLegenda(cNomeDocDev+STR0010,STR0006,aLegenda) //"Remito de Devolucao de Entrada"###"Legenda"
Endif

Return uRetorno

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaCanDelF2³ Autor ³ Edson Maricate        ³ Data ³11.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de validacao da exclusao de uma nota fiscal de entrada³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero do Registro do SF2.                       (OPC)³±±
±±³          ³ExpA2: Array com os pedidos de venda gerados a partir da nota³±±
±±³          ³       fiscal de entrada.                               (OPC)³±±
±±³          ³ExpA3: Array com os titulos financeiro gerados          (OPC)³±±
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
Function M080DelF2(nRecSF2,aRecSC5)

Local lRetorno := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa os parametros da Rotina                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT aRecSC5 := {}
If nRecSF2 <> Nil
	dbSelectArea("SF2")
	dbGoto(nRecSF2)
EndIf

Return lRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M080Filt³ Autor ³ Julio Cesar           ³ Data ³ 08-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o filtro da mBrowse para exibir somente a devolucao   ³±±
±±³          ³de remitos.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M080                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M080Filt()

Return "5"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M080Del ³ Autor ³ Fernando Machima      ³ Data ³11.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica a delecao da linha                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Objeto a ser verificado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2M080                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M080Del(o)

LOCAL nLin  := oGetDados:nAT
LOCAL lRet  := .F.

If DelLinOK("D2")
   MaFisDel(nLin,oGetDados:aCols[nLin][Len(oGetDados:aCols[nLin])])
   Eval(bRefresh)
   lRet  := .T.
EndIf

Return (lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M080Tud³ Autor ³ Fernando Machima       ³ Data ³11-06-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida se existe algum item nao deletado no aCols           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M080                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M080TudoOK()

Local lRet      := .F.
Local nX        := 1
Local cNomeDoc  := FieldDIC("D2_REMITO",SD_FTITLE,"SD2")

While !lRet .And. nX <= len(oGetDados:aCols)       
   If !oGetDados:aCols[nX][Len(oGetDados:aCols[nX])] 
      lRet  := .T.
   EndIf
   nX++
End
If !lRet
   HELP(2,"NOITENS",STR0032+cNomeDoc+STR0010+STR0033,STR0034)	 //"Não é possível gravar um(a) "###" de Devolucao de Entrada"###" sem itens."###"Selecione pelo menos um produto para efetuar a transacao."
EndIf
	
Return (lRet)
