#INCLUDE "SM2M060.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
            
#DEFINE VALMERC	 		1	// Valor total do mercadoria
#DEFINE VALDESC			2	// Valor total do desconto
#DEFINE FRETE   			3	// Valor total do Frete
#DEFINE VALDESP 			4	// Valor total da despesa
#DEFINE TOTF1				5	// Total de Despesas Folder 1
#DEFINE TOTPED			6	// Total do Pedido
#DEFINE TOTF3				7	// Total utilizado no Folder 3
#DEFINE TOTTAX				8	// Total dos impostos incidente no total da NF
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm2m060  ³ Autor ³ Julio Cesar           ³ Data ³ 22-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Nota de Credito - Devolucao - NCP                ³±±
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
Function sm2m060()

PRIVATE aRelImp		:= MaFisRelImp("MT100",{"SF2","SD2"})
PRIVATE aRotina 	:={	{ STR0001 ,		"AxPesqui"	,1},; //"Pesquisar"
			   			{ STR0002,		"m2060Dlg"	,2},;  //"Visualizar"
						{ STR0003,		"m2060Dlg"	,3},;  //"Incluir"
						{ STR0005,		"m2060Dlg"	,5},;  //"Excluir"
						{ STR0006,		"m2060Legen",6} }  //"Legenda"


dbSelectArea("SF2")
dbSetOrder(3)
mBrowse("SF2",STR0007,aRotina,'M2M060Filt','M2M060Filt',,,m2060Legen()) //"Nota de Credito do Fornecedor"

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³m2060Dlg³ Autor ³ Julio Cesar             ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de Inclusao/Alteracao/Visualizacao/Exclusao        ³±±
±±³          ³de Notas de Credito do Fornecedor(NCP)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³m2060Inc(ExpC1,ExpN1,ExpN2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±³			 ³ ExpN1 = Numero do registro 								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³sm2m060    												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function m2060Dlg(cAlias,nReg,nOpc)

Local oDlg
Local nRecSF2
Local aObj[11]

Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aRecSD2	:= {}
Local aRecSE2	:= {}
Local oWnd		:= GetMainWnd()
Local lOk		:= .F.
Local lContinua	:= .T.
Local l060Visual:= .F.
Local l060Inclui:= .F.
Local l060Altera:= .F.
Local l060Deleta:= .F.
Local A060Var	:= {0,0,0,0,0,0,0,0,0}
Local aButtons	:= {}
Local aCposEnc  := {"F2_TIPO","F2_FORMUL","F2_VEND1","F2_VEND2","F2_COMIS1","F2_COMIS2"}   
Local aCposGet  := {"D2_NUMPED","D2_ITEMPV","D2_QTDCLAS",;
					"D2_REMITO","D2_SERIREM","D2_ITEMREM"}
Local nx,ny

PRIVATE oGetDados
PRIVATE aDupl		:= {}
PRIVATE cMoedaCor	:= "1"
PRIVATE cCondicao	
PRIVATE bDoRefresh		:= {|| Nil } 								// Efetua o Refresh da Tela de Dados Financeiros
PRIVATE bFolderRefresh	:= {|| (A060FRefresh(aObj))}				// Efetua o Refresh do Folder
PRIVATE bGDRefresh		:= {|| (oGetDados:oBrowse:Refresh()) }		// Efetua o Refresh da GetDados
PRIVATE bRefresh		:= {|| (A060Refresh(@A060Var)),(Eval(bFolderRefresh)),Eval(bDoRefresh)}	//Efetua o Refresh da NF
PRIVATE bListRefresh	:= {|| (MaFisToCols(oGetDados:aHeader,oGetDados:aCols,,"MT100")),Eval(bRefresh),Eval(bGdRefresh)}	// Carrega os valores da Funcao fiscal e executa o Refresh

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclusao)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case nOpc == 2
		l060Visual := .T.
	Case nOpc == 3
		l060Inclui	:= .T.    
		aadd(aButtons,{"RECALC",{|| M2M060Orig(oGetDados) },STR0044}) //"Selecionar o Documento Origem para Devolucao"
	Case nOpc == 4
		l060Altera	:= .T.
	Case nOpc == 5
		l060Deleta	:= .T.
		l060Visual	:= .T.
EndCase

cCondicao := IIf(l060Inclui,SF2->(CriaVar("SF2","F2_COND")),SF2->F2_COND)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o calculo automatico de dimensoes de objetos     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize(,.F.)
aObjects := {}
AAdd( aObjects, { 110, 50, .T., .f.} )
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

If l060Deleta .Or. l060Altera
	lContinua := M2M060DelF2(SF2->(RecNo()),aRecSE2)
Else
	M2M060DelF2(SF2->(RecNo()),aRecSE2,.F.)
EndIf

If lContinua
	DEFINE MSDIALOG oDlg TITLE STR0007 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL //"Nota de Credito do Fornecedor"
	
	oDlg:lMaximized := .F.	
		
	oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"SF2",nOpc,aCposEnc)
	
	oGetDados := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],"SD2",nOpc,,aCposGet,,,"+D2_ITEM",,,,,,,'M2M060Del')
	oGetDados:oBrowse:bGotFocus	:= {||A060CabOk(oMsmGet,l060Visual) }
	
	oFolder := TFolder():New(aPosObj[3,1],aPosObj[3,2],{STR0011,STR0012,STR0013,STR0014 },{},oDlg,,,, .T., .F.,aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1],)  //"Totais"###"Descontos/Frete/Despesas"###"Impostos"###"Titulos a Receber"
	For nX := 1 to Len(oFolder:aDialogs)
		DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[nX]
	Next nX			
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder dos Totalizadores                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder:aDialogs[1]:oFont := oDlg:oFont
	@ 06,aPosGet[1,1] SAY STR0015 Of oFolder:aDialogs[1] PIXEL SIZE 55 ,9  //"Valor das Mercadorias"
	@ 05,aPosGet[1,2] MSGET aObj[1] VAR A060Var[VALMERC] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
	@ 06,aPosGet[1,3] SAY STR0016 Of oFolder:aDialogs[1] PIXEL SIZE 49 ,9 //"Descontos (-)"
	@ 05,aPosGet[1,4] MSGET aObj[2] VAR A060Var[VALDESC]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9			
	@ 20,aPosGet[1,1] SAY STR0017 Of oFolder:aDialogs[1] PIXEL SIZE 45 ,9  //"Valor do Frete (+)"
	@ 19,aPosGet[1,2] MSGET aObj[3] VAR A060Var[FRETE]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
	@ 20,aPosGet[1,3] SAY STR0018 Of oFolder:aDialogs[1] PIXEL SIZE 50 ,9 //"Despesas (+)"
	@ 19,aPosGet[1,4] MSGET aObj[4] VAR A060Var[VALDESP]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F.  SIZE 80 ,9
	@ 34,aPosGet[1,3] SAY STR0019 Of oFolder:aDialogs[1] PIXEL SIZE 50 ,9 //"Impostos (+)"
	@ 33,aPosGet[1,4] MSGET aObj[11] VAR A060Var[TOTTAX]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F.  SIZE 80 ,9
	@ 51,aPosGet[1,3] SAY STR0020 Of oFolder:aDialogs[1] PIXEL SIZE 58 ,9 //"Total Nota Credito"
	@ 49,aPosGet[1,4] MSGET aObj[5] VAR A060Var[TOTPED]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
	@ 43,3 TO 46,aPosGet[1,5] LABEL '' OF oFolder:aDialogs[1] PIXEL
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder das Despesas acessorias e descontos                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder:aDialogs[2]:oFont := oDlg:oFont
	@ 09,aPosGet[5,1] SAY STR0021 Of oFolder:aDialogs[2] PIXEL SIZE 48 ,9 //"Valor do Desc."
	@ 08,aPosGet[5,2] MSGET aObj[6] VAR A060Var[VALDESC]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL When !l060Visual  VALID A010VFold("NF_DESCONTO",A060Var[VALDESC],,oGetDados) SIZE 80,9
	@ 09,aPosGet[5,3] SAY STR0022 Of oFolder:aDialogs[2] PIXEL SIZE 35 ,9  //"Valor do Frete"
	@ 08,aPosGet[5,4] MSGET aObj[7] VAR A060Var[FRETE]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN !l060Visual VALID A010VFold("NF_FRETE",A060Var[FRETE],,oGetDados) SIZE 80,9
	@ 26,aPosGet[5,3] SAY STR0023 Of oFolder:aDialogs[2] PIXEL SIZE 42 ,9 //"Despesas"
	@ 25,aPosGet[5,4] MSGET aObj[8] VAR A060Var[VALDESP] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN !l060Visual VALID A010VFold("NF_DESPESA",A060Var[VALDESP],,oGetDados) SIZE 80,9
	@ 38,11 TO 40 ,aPosGet[6,1] LABEL '' OF oFolder:aDialogs[2] PIXEL
	@ 48,aPosGet[6,2] SAY STR0024 Of oFolder:aDialogs[2] PIXEL SIZE 60 ,9 //"Total ( Frete+Despesas)"
	@ 47,aPosGet[6,3] MSGET A060Var[TOTF3] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN .F. SIZE 80,9
	
	If !l060Inclui
		If (l060Altera.Or.l060Deleta) .And. SoftLock("SF2")
			nRecSF2 := SF2->(RecNo())
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta vetor aCols e trava os registros do SD2 na Alteracao/Exclusao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		bCondic := { || !Eof() .And. SD2->D2_FILIAL == xFilial("SD2") .And. SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO == SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO }
		aRecSD2	:= BuildAcols("SD2",1,SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO,oGetDados:aHeader,bCondic,(l060Altera.Or.l060Deleta))
		A060CabOk(oMsmGet,l060Visual)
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
			A060Refresh(@A060Var)
		Next	
	EndIf
	
	aObj[9] := MaFisRodape(1,oFolder:aDialogs[3],,{5,4,( aPosObj[1,4]-aPosObj[1,2] )-10,53},bListRefresh,l060Visual)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder do Financeiro                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder:aDialogs[4]:oFont := oDlg:oFont	
	aObj[10] := A060Financ(@cCondicao,oFolder:aDialogs[4],l060Visual,aRecSE2,( aPosObj[3,4]-aPosObj[3,2] ) - 101)

    M->F2_TIPO  := "2"	
    
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(lContinua.And.oMsmGet:ChkRequired().And.oGetDados:TudoOk().And.M2M060TudOk(),(lOk:=.T.,oDlg:End()),lOk:=.F.) },{||oDlg:End()},,aButtons)
EndIf
	
If lOk .And. (!l060Visual .Or. l060Deleta)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa a gravacao atraves nas funcoes MATXFIS         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MaFisWrite(1)
	Begin Transaction
		m2m060Grv(nRecSF2,aRecSD2,l060Deleta,oGetDados:aCols,oGetDados:aHeader,aRecSE2)
	End Transaction
EndIf
                             
MaFisEnd()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A060FRefre³ Autor ³ Julio Cesar           ³ Data ³ 10.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa o refresh nos objetos do array.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Array contendo os Objetos                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A060FRefresh(aObj)
Local nx

For nx := 1 to Len(aObj)
	aObj[nx]:Refresh()
Next

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A060Refresh³ Autor ³ Julio Cesar          ³ Data ³ 01.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa o Refresh do Folder.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A060Refresh(A060Var)

Local aArea	:= GetArea()

A060Var[VALMERC]:= MaFisRet(,"NF_VALMERC")
A060Var[VALDESC]:= MaFisRet(,"NF_DESCONTO")
A060Var[FRETE]	:= MaFisRet(,"NF_FRETE")
A060Var[TOTPED]	:= MaFisRet(,"NF_TOTAL")
A060Var[VALDESP]:= MaFisRet(,"NF_DESPESA")
A060Var[TOTF1]	:= A060Var[VALDESP]
A060Var[TOTF3]	:= A060Var[FRETE]+A060Var[VALDESP]
A060Var[TOTTAX] := MaFisRet(,"NF_TOTTAX")

RestArea(aArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A060CabOk ³ Autor ³ Julio Cesar           ³ Data ³ 10.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa  as validacoes da Enchoice                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Objeto a ser verificado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A060CabOk(oMsmGet,lVisual)
Local cTipo
Local lRet 	:= .T.

//Valoriza os campos obrigatorios para que nao ocorra erro na 
//validacao da enchoice.
M->F2_TIPO := "2"

If !oMsmGet:ChkRequired()
	lRet := .F.
	oMsmGet:oBox:SetFocus()
Else
	cTipo := "D"
	If !MaFisFound("NF")
		MaFisIni(M->F2_PESSOA,"F",cTipo,Nil,aRelImp,,!lVisual)
		If cPaisLoc != "BRA"
		   MaFisAlt("NF_MOEDA",M->F2_MOEDA)
		   MaFisAlt("NF_TXMOEDA",M->F2_TXMOEDA)		   
		   MaFisAlt("NF_ESPECIE","NCP")		   		   		   
		EndIf   						
	EndIf
EndIf 

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A060VFold ³ Autor ³ Julio Cesar           ³ Data ³20.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exucuta o calculo de valores para campos Totalizadores.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Referencia ( vide MATXFIS)                         ³±±
±±³          ³ ExpC2 = Valor da Referencia                                ³±±
±±³          ³ ExpL3 = .T./.F.- Executa o Refresh do folder               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A060VFold(cReferencia,xValor,lRefre)
Local aArea	:= GetArea()


If lRefre==Nil
	lRefre := .T.
EndIf

If MaFisFound("NF") .And. !(MaFisRet(,cReferencia)==xValor)
	MaFisAlt(cReferencia,xValor)
	MaFisToCols(oGetDados:aHeader,oGetDados:aCols,,"MT100")
	If lRefre
		Eval(bRefresh)
		Eval(bGDRefresh)
	EndIf
EndIf

RestArea(aArea)
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A060Financ³ Rev   ³ Julio Cesar           ³ Data ³06.02.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de tratamento do folder financeiro                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Condicao de Pagamento                                 ³±±
±±³          ³ExpO2: Objeto da Janela principal                            ³±±
±±³          ³ExpL3: Indica se o folder eh "somente visualizacao"          ³±±
±±³          ³ExpA4: Array com registros do SE2 quando for visualizacao    ³±±
±±³          ³ExpN5: Indica a posicao X de referencia p/ criacao da Janela ³±±
±±³          ³ExpL6: Indica que a rotina de inclusao automatica deve exibir³±±
±±³          ³       a Tela ao termino do preenchimento                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo exibir/controlar o folder finan³±±
±±³          ³ceiro.                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A060Financ(cCondicao,oDlg,lVisual,aRecSE2,nPosX,lWhenGet)

Local aTemp		:= {{"","","",CTOD("  /  /  "),0}}
Local cNatureza	:= ""
Local cMoeda    := ""
Local cDescri 	:= ""
Local nx        := 0
Local nBaseDup  := 0
Local dDatCont	:= dDataBase()
Local lDoVisual	:= !lVisual
Local oList
Local oMoeda
Local oNatu
Local oDescri
Local oCond  
Local cCombo1
Local aAuxCombo1:= {"1","2"}
Local aCombo1	:= {"1=Corrente","2=Alternativa"} 

bDoRefresh	:= {||  A060Dupl(MaFisRet(,"NF_BASEDUP"),Val(cMoedaCor),M->F2_EMISSAO,cCondicao,@aTemp,oList,@oNatu,@oDescri,@oCond,@oMoeda,@cNatureza)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array com as duplicatas qdo. for visual      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVisual
	dbSelectArea("SE6")
	dbSetOrder(1)
	If dbSeek(xFilial("SE6")+cCondicao)
		cDescri := SE6->E6_DESCRI
	EndIf
	dbSelectArea("SE2")
	If !Empty(aRecSE2)
		dbGoto(aRecSE2[1])
		aTemp := {}
		cNatureza	:= E2_CODCAT
		cMoedaCor	:= E2_MOEDA
		For nX	:= 1 To Len(aRecSE2)
			dbGoto(aRecSE2[nX])
			If (E2_TIPO == "7")
				aAdd(aTemp,{E2_NUM,E2_SERIE,E2_PARCELA,E2_VENCTO,E2_VALOR})
			EndIf
		Next nX		
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para alterar valor da Duplicata     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MaFisFound("NF")
		cNatureza := ""
		lDoVisual := .T.
		dbSelectArea("SE6")
		dbSetOrder(1)
		If dbSeek(xFilial("SE6")+cCondicao)
			cDescri := SE6->E6_DESCRI
		Else
			cDescri := CriaVar("SE6","E6_DESCRI")
		EndIf
	EndIf
EndIf

@ 05,04  SAY STR0025 Of oDlg PIXEL SIZE 39 ,9  //"Condicao"
@ 04,31  MSGET oCond VAR cCondicao  PICTURE "@!" F3 "SE6";
	When A060Cond(@cCondicao,oDescri,@cDescri) .And. lDoVisual .And.MaFisFound("NF") ;
	Valid Vazio().Or.(A060Cond(cCondicao,@oDescri,@cDescri) .And. Eval(bDoRefresh));
	OF oDlg PIXEL SIZE 22 ,9
@ 19,04  SAY STR0026 Of oDlg PIXEL SIZE 19 ,9   //"Descr."
@ 18,31  MSGET oDescri VAR cDescri  PICTURE "@!" When .F. OF oDlg PIXEL SIZE 54 ,9	

@ 33,04  SAY STR0027 Of oDlg PIXEL SIZE 41 ,9  //"Categoria"
@ 33,31  MSGET oNatu VAR cNatureza  PICTURE "@!" When lDoVisual F3 "SED" VALID Vazio(cNatureza).Or.(ExistCpo('SED',cNatureza).And.A060VFold("NF_NATUREZA",cNatureza)) OF oDlg PIXEL SIZE 54,9

oList := TWBrowse():New( 4,95,nPosX,54,,{STR0029,STR0030,STR0031,STR0032,STR0033},{35,35,20,35,60},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,, )  //"Numero"###"Serie"###"Parc."###"Vencto"###"Valor"
oList:SetArray(aTemp)
oList:bLDblClick := {||A060EditDupl(oList,aTemp)}
oList:bLine := {|| A060Line(oList,aTemp) }
oList:lAutoEdit	:= !lVisual

Return oList

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A060Dupl  ³ Rev   ³ Julio Cesar           ³ Data ³07.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de tratamento do folder financeiro                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Valor Base das duplicatas                             ³±±
±±³          ³ExpN2: Moeda em que se encontra a Duplicata                  ³±±
±±³          ³ExpD3: Data a ser considerada para o calculo das duplicatas  ³±±
±±³          ³ExpC4: Condicao de pagamento para tratamento das duplicatas  ³±±
±±³          ³ExpA5: Array com as duplicatas a serem demonstradas          ³±±
±±³          ³ExpO6: Objeto do ListBox da lista de duplicata               ³±±
±±³          ³ExpO7: Objeto do Get da Natureza                             ³±±
±±³          ³ExpO8: Objeto do Get da Descricao                            ³±±
±±³          ³ExpO9: Objeto do Get da Condicao de Pagamento                ³±±
±±³          ³ExpOA: Objeto do Get da Moeda                                ³±±
±±³          ³ExpCB: Codigo da Natureza                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo exibir/controlar o folder finan³±±
±±³          ³ceiro.                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A060Dupl(nBaseDup,nMoeda,dConvert,cCondicao,aRet,oList,oNatu,oDescri,oCond,oMoeda,cNatureza)

Local aVenc		:= {}
Local a103Cnd2  := {}
Local nX		:= 0
Local nValor	:= 0
Local nValIpi	:= 0
Local nValSol	:= 0
Local nTotDup 	:= 0
Local cParcela	:= ""

DEFAULT cNatureza := ""

If !Empty(cCondicao) .And. nBaseDup> 0
	nValor:= 	xMoeda(nBaseDup,1,nMoeda,dConvert)
	nValIpi := 	xMoeda(MaFisRet(,"NF_VALIPI"),1,nMoeda,dConvert)
	nValSol	:= 	xMoeda(MaFisRet(,"NF_VALSOL"),1,nMoeda,dConvert)
	aVenc	:= 	Condicao(nValor,cCondicao,nValIpi,M->F2_EMISSAO,nValSol)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se condicao de pagamento e' valida          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aVenc)==0
		aVenc:={{Ctod("  /  /  "),0}}
	EndIf	
	cParcela:= IIF(Len(aVenc)>1,"01","  ")
	aRet := {}
	For nX := 1 To Len(aVenc)
		If nX == Len(aVenc)
			aADD(aRet,{M->F2_DOC,M->F2_SERIE,cParcela,aVenc[nX][1],NoRound(nValor-nTotDup,2)})
		Else
			aADD(aRet,{M->F2_DOC,M->F2_SERIE,cParcela,aVenc[nX][1],aVenc[nX][2]})
			nTotDup += aVenc[nx][2]
		EndIf
		cParcela := IIF(cParcela=="  ","01",SmParcela(cParcela))
	Next nX
Else
	aRet := {{"      ","   "," ",CTOD("  /  /  "),0}}
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array utilizado na geracao das duplicatas    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDupl	:= aClone(aRet)

oNatu:Refresh()
oDescri:Refresh()
oCond:Refresh()
oList:SetArray(aRet)
oList:bLine := {|| A060Line(oList,aRet) }
oList:Refresh()

Return aRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A060Cond  ³ Rev   ³ Julio Cesar           ³ Data ³07.02.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de tratamento do folder financeiro                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Condicao de Pagamento                                 ³±±
±±³          ³ExpO2: Objeto da descricao de pagamento                      ³±±
±±³          ³ExpC3: Descricao da condicao de pagamento                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo exibir/controlar o folder finan³±±
±±³          ³ceiro.                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A060Cond(cCondicao,oDescri,cDescri)
Local lRet := Empty(cCondicao).Or.SE6->(dbSeek(xFilial("SE6")+cCondicao))
If lRet
	cDescri	:= SE6->E6_DESCRI
	oDescri:Refresh()
Else
	cDescri	:= ""
	oDescri:Refresh()
EndIf
Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A060EditDupl³ Autor ³ Julio Cesar         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ermite a edicao doa valores das duplicatas                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A060EditDupl(oList,aTemp)
Local dVenctoAnt	:= aTemp[oList:nAT][4]
Local dVencto		:= dVenctoAnt
Local nValorAnt		:= aTemp[oList:nAT][5]
Local nValor		:= nValorAnt

MaFisEditCell(@dVencto,oList,'',4,'A060VldDupl(1)')

MaFisEditCell(@nValor,oList,"E@ 99,999,999,999.99",5,'A060VldDupl(2)')

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array utilizado na geracao das duplicatas    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDupl	:= aClone(aTemp)


Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A060VldDupl³ Autor ³ Julio Cesar          ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida os dados digitados pelo usuario na Duplicata         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A060VldDupl(nCpo)
Local lRet	:= .T.

Do Case
Case nCpo == 1
	If M->CELL < M->F2_EMISSAO
//		HELP("   ",1,"A100DATADU")
		lRet := .F.
	EndIf
Case nCpo == 2
	If !Positivo()
		lRet := .F.
	EndIf
EndCase


Return lRet


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A060Line³ Autor ³  Julio Cesar            ³ Data ³05.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a linha de Dados da DoContabil.                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A060Line(oList,aTemp)
Local aRet:= {aTemp[oList:nAt][1],;
	aTemp[oList:nAt][2],;
	aTemp[oList:nAt][3],;
	aTemp[oList:nAt][4],;
	TransForm(aTemp[oList:nAt][5],"@E 99,999,999,999.99") }


Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A060Combo³Autor³ Julio Cesar              ³ Data ³06.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o Combo Box e inicializa a variavel correspondente.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1	: Variavel a ser atualizada                           ³±±
±±³          ³ExpA2	: Array contendo as opcoes do Combo                   ³±±
±±³          ³ExpC3	: Opcao selecionada no Combo                          ³±±
±±³          ³ExpA4	: Array contendo as referencias das opcoes do combo   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A060Combo(cVariavel,aCombo,cCombo,aReferencia)

Local nPos	:= aScan(aCombo,cCombo)

If nPos > 0
	cVariavel	:= aReferencia[nPos]
EndIf


Return (nPos>0)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³m2060Legen  ³ Autor ³ Julio Cesar         ³ Data ³20-02-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2060Legen(nReg)
Local uRetorno := .T.
Local aLegenda := {{"BR_VERMELHO", STR0034}}	//"NF.Devolucao"   
					
If nReg = Nil
	uRetorno := {}                                            
	Aadd(uRetorno, { {||SF2->F2_TIPO=="2"}	, aLegenda[1][1]})
Else
	BrwLegenda(STR0007, STR0006, aLegenda) //"Nota de Credito do Fornecedor"###"Legenda"
Endif

Return uRetorno

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A060Tipo³ Autor ³ Julio Cesar             ³ Data ³20.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao do Tipo da Nota Fiscal de Saida                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A060Tipo()
Local ny
Local cTipo

cTipo := "D"

If MaFisFound("NF") .And. cTipo<> MafisRet(,"NF_TIPONF")
	cCondicao	:= 	SF2->(CriaVar("SF2","F2_COND"))
	oGetDados:aCols 		:= {}
	dbSelectArea("SD2")
	aadd(oGetDados:aCols,Array(Len(oGetDados:aHeader)+1))
	For ny := 1 to Len(oGetDados:aHeader)
		If Trim(oGetDados:aHeader[ny][2]) == "D2_ITEM"
			oGetDados:aCols[1][ny] 	:= "01"
		Else
			oGetDados:aCols[1][ny] := CriaVar("SD2",oGetDados:aHeader[ny][2])
		EndIf
		oGetDados:aCols[1][Len(oGetDados:aHeader)+1] := .F.
	Next ny
	MaFisAlt("NF_CLIFOR","F")
	MaFisAlt("NF_TIPONF",cTipo)
	MaFisClear()
	Eval(bGDRefresh)
	Eval(bRefresh)
EndIf

Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³m2m060Grv³ Autor ³ Julio Cesar            ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao da Nota Fiscal de Saida                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³m2060Grv(nRecSF1,aRecSD2,lDeleta)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function m2m060Grv(nRecSF2,aRecSD2,lDeleta,aCols,aHeader,aRecSE2)
Local lRet      := .F.
Local nx
Local ny
Local bCampo 	:= {|n| FieldName(n) }
Local lAltera	:= (nRecSF2!=Nil)

If !lDeleta
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a gravacao do cabecalho da Nota Fiscal - SF1 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF2")
	If lAltera
		dbGoto(nRecSF2)
		RecLock("SF2",.F.)
		m2m060AtuSE2(2,aRecSE2)
	Else
		RecLock("SF2",.T.)
	EndIf
	For nx := 1 TO FCount()
		FieldPut(nx,M->&(EVAL(bCampo,nx)))
	Next nx                 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a gravacao dos campos que caracterizam uma devolucao   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	SF2->F2_DTDIGIT := dDataBase()	
	SF2->F2_TIPO    := "2"
	SF2->F2_ESPECIE := "NCP"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a gravacao dos campos referentes ao imposto   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SF2->F2_COND	:= cCondicao
	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1")+SF2->F2_PESSOA))
	SF2->F2_EST     := SA1->A1_EST
	SF2->F2_FILIAL  := xFilial("SF2")
	MaFisWrite(2,"SF2",Nil)
	MsUnlock()
	m2m060AtuSE2(1,aRecSE2)
	For nx := 1 to Len(aCols)
		If !aCols[nx][Len(aCols[nx])]
			dbSelectArea("SD2")
			If nx <= Len(aRecSD2)
				dbGoto(aRecSD2[nx])
				RecLock("SD2",.F.)
				lRet := m2m060AvalNF(2,"SD2") .Or. lRet
			Else
				RecLock("SD2",.T.)
			EndIf    
			For nY := 1 To Len(aHeader)
				If ( aHeader[nY][10] != "V" ) .And. FieldPos(aHeader[nY][2]) > 0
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
			MaFisWrite(2,"SD2",nx)
			lRet := m2m060AvalNF(1,"SD2") .Or. lRet
			MsUnlock()
		Else
			If nx <= Len(aRecSD2)
				dbGoto(aRecSD2[nx])
				RecLock("SD2",.F.,.T.)
				lRet := m2m060AvalNF(2,"SD2") .Or. lRet
				lRet := m2m060AvalNF(3,"SD2") .Or. lRet
				dbDelete()
				MsUnlock()
			EndIf
		EndIf
	Next
Else
	m2m060AtuSE2(2,aRecSE2)
	dbSelectArea("SF2")
	dbGoto(nRecSF2)
	RecLock("SF2",.F.,.T.)
	dbDelete()
	MsUnlock()
	dbSelectArea("SD2")
	For nx := 1 to Len(aRecSD2)
		dbGoto(aRecSD2[nx])
		RecLock("SD2",.F.,.T.)
		lRet := m2m060AvalNF(2,"SD2") .Or. lRet
		lRet := m2m060AvalNF(3,"SD2") .Or. lRet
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
±±³Fun‡„o	 ³m2m060AvalNF³ Autor ³ Julio Cesar         ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao dos arquivos atualizados pela gravacao   ³±±
±±³          ³da Nota Fiscal de Saida                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³m2m060AvalNF(nOpcx,cAlias)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpcx : Opcao - 1 Inclusao , 2 Estorno, 3 Exclusao          ³±±
±±³          ³cAlias: Alias do Arquivo de Notas Fiscais                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function m2m060AvalNF(nOpcx,cAlias)
Local lRet     := .F.
Local aArea	   := GetArea()

SF4->(dbSetOrder(1))
SF4->(dbSeek(xFilial("SF4")+(cAlias)->D2_TES))

Do Case
	Case nOpcx==1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os saldos em estoque                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF4->F4_ESTOQUE == "1" .and. SMSeekSB2((cAlias)->D2_CODPROD,(cAlias)->D2_LOCAL,(cAlias)->D2_FILIAL,(cAlias)->D2_LOTE,(cAlias)->D2_DTVALID,(cAlias)->D2_DTFABRI)
			RecLock("SB2",.F.)
			SB2->B2_QATU -= (cAlias)->D2_QUANT
			MsUnlock()
			lRet := .T.
		EndIf         
		If !Empty((cAlias)->D2_NFORI) 
			dbSelectArea("SD1")
			dbSetOrder(1)
			If dbSeek(xFilial("SD1")+(cAlias)->D2_NFORI+(cAlias)->D2_SERIORI+(cAlias)->D2_PESSOA+;
			           "1"+(cAlias)->D2_ITEMORI)

				RecLock("SD1",.F.)
				D1_QTDDEV += (cAlias)->D2_QUANT
				MsUnLock()
			EndIf
			dbSelectArea("SD2")
		EndIf
	Case nOpcx == 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os saldos em estoque                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF4->F4_ESTOQUE == "1" .and. SMSeekSB2((cAlias)->D2_CODPROD,(cAlias)->D2_LOCAL,(cAlias)->D2_FILIAL,(cAlias)->D2_LOTE,(cAlias)->D2_DTVALID,(cAlias)->D2_DTFABRI)
			RecLock("SB2",.F.)
			SB2->B2_QATU += (cAlias)->D2_QUANT
			MsUnlock()
			lRet := .T.
		EndIf
		If !Empty((cAlias)->D2_NFORI) 
			dbSelectArea("SD1")
			dbSetOrder(1)
			If dbSeek(xFilial("SD1")+(cAlias)->D2_NFORI+(cAlias)->D2_SERIORI+(cAlias)->D2_PESSOA+;
			           "1"+(cAlias)->D2_ITEMORI)
			           
				RecLock("SD1",.F.)
				D1_QTDDEV -= (cAlias)->D2_QUANT
				MsUnLock()
			EndIf
			dbSelectArea("SD2")
		EndIf
	Case nOpcx == 3
		// Nil
EndCase
	
RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³m2m060AtuSE2³ Autor ³ Julio Cesar         ³ Data ³11.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de integracao com o modulo financeiro                 ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Codigo de operacao                                    ³±±
±±³          ³       [1] Inclusao de Titulos                               ³±±
±±³          ³       [2] Exclusao de Titulos                               ³±±
±±³          ³ExpA2: Array com os recnos dos titulos financeiros. Utilizado³±±
±±³          ³       somente na exclusao                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo efetuar a integracao entre o   ³±±
±±³          ³documento de entrada e os titulos financeiros.               ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M2M060AtuSE2(nOpc,aRecSE2)

Local aArea     := GetArea()
Local nX        := 0
Local cNomePes  := ""
   
SA1->(DbSetOrder(1))
If SA1->(DbSeek(xFilial("SA1")+SF2->F2_PESSOA))
   cNomePes  := SA1->A1_NOME
EndIf

cMoedaCor  := SF2->F2_MOEDA

If nOpc == 1
	For nx := 1 to Len(aDupl)
		If aDupl[nx][5] > 0
			dbSelectArea("SE2")
			RecLock("SE2",.T.)
			SE2->E2_SERIE		:= SF2->F2_SERIE
			SE2->E2_NUM			:= SF2->F2_DOC
			SE2->E2_TIPO		:= "7"
			SE2->E2_EMISSAO	:= SF2->F2_EMISSAO 
			SE2->E2_DTDIGIT	:= dDatabase()
			SE2->E2_PESSOA		:= SF2->F2_PESSOA
			SE2->E2_NOME 		:= cNomePes
			SE2->E2_MOEDA		:= cMoedaCor
			SE2->E2_PARCELA	:= aDupl[nx][3]
			SE2->E2_VENCTO		:= aDupl[nx][4]
			SE2->E2_VENCORI		:= SE2->E2_VENCTO
			SE2->E2_VENCREA	:= DataValida(aDupl[nx][4], POSICIONE("SA1",1,SF2->F2_PESSOA,"A1_VENCIM"))
			SE2->E2_VALOR		:= aDupl[nx][5]
			SE2->E2_SALDO		:= aDupl[nx][5]
			SE2->E2_VLCRUZ		:= xMoeda(SE2->E2_VALOR,Val(SE2->E2_MOEDA),1,SE2->E2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
			SE2->E2_FILIAL		:= xFilial("SE2")
			SE2->E2_FILORIG	:= IIf(Empty(SF2->F2_FILIAL),cFilAnt,SF2->F2_FILIAL)
			SE2->E2_FLUXO		:= "1" //"Sim"
			MsUnlock()
		EndIf
	Next nx
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estorno dos titulos a pagar                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFAULT aRecSE2 := {}
	For nX := 1 To Len(aRecSE2)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorno dos titulos financeiros                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SE2")
		dbGoto(aRecSE2[nX])	
		RecLock('SE2',.F.)
		dbDelete()
	Next nX
EndIf
RestArea(aArea)
Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M2M060DelF2³ Autor ³ Julio Cesar          ³ Data ³11.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de validacao da exclusao de uma nota fiscal de Saida  ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero do Registro do SF2.                       (OPC)³±±
±±³          ³ExpA2: Array com os pedidos de venda gerados a partir da nota³±±
±±³          ³       fiscal de Saida                                  (OPC)³±±
±±³          ³ExpA3: Array com os titulos financeiro gerados          (OPC)³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica se a nota pode ser excluida                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo validar a exclusao de uma Nota ³±±
±±³          ³fiscal de Saida/Documento de Saida.                          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M060DelF2(nRecSF2,aRecSE2,lHelp)

Local lRetorno	:= .T.
Local lRet		:= .T.
Private cFilSE2 := ""

DEFAULT lHelp	:= .T.
           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa os parametros da Rotina                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT aRecSE2 := {}
If nRecSF2 <> Nil
	dbSelectArea("SF2")
	dbGoto(nRecSF2)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se as duplicatas podem ser excluidas - SE2          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRetorno
	dbSelectArea("SE2")
	dbSetOrder(2)
	dbSeek(xFilial("SE2")+SF2->F2_PESSOA+SF2->F2_DOC)
	cFilSE2 := xFilial("SE2")
	While SE2->E2_FILIAL == cFilSE2 .And. ( !Eof() .And. lRetorno .And.;
		   	SF2->F2_PESSOA == E2_PESSOA .And.;
			SF2->F2_DOC    == E2_NUM )
			
		If ((E2_TIPO == "7") .and. (E2_SERIE == SF2->F2_SERIE))
			If E2_SALDO != E2_VALOR
				If lHelp
					HELP(2,"TITBX",STR0036,STR0037) //"Este documento nao podera ser excluido pois os titulos financeiros a receber gerados por este documento ja foram baixados."###"Verifique os titulos gerados no contas a Receber."
					lRetorno := .F.
				EndIf
				lRet := .F.
			EndIf
			aadd(aRecSE2,SE2->(RecNo()) )
		EndIf
		dbSkip()
	EndDo
EndIf

Return lRetorno .And. lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M060TudOk³ Autor ³ Edson Maricate       ³ Data ³20-02-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se todos os dados da NF estao preenchidos correta- ³±±
±±³          ³mente.                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M060TudOk()

Local lRet := .T.
Local nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a condicao de pagamento.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MaFisRet(,"NF_BASEDUP") > 0 .And. Empty(cCondicao)
	HELP(2,"CONDPAG",STR0038,STR0039) //"Condicao de pagamento invalida."###"Verifique a condicao de pagamento informada na pasta de Duplicatas."
	oFolder:nOption := 4   
	lRet := .F.
EndIf

If lRet
	lRet  := .F.
	nX    := 1
	While !lRet .And. nX <= len(oGetDados:aCols)
		If !oGetDados:aCols[nX][Len(oGetDados:aCols[nX])]
			lRet  := .T.
		EndIf
		nX++
	End
	If !lRet
		HELP(2,"NOITENS",STR0061,STR0062)	 //"Não é possível gravar uma nota de crédito sem itens."###"Selecione pelo menos um produto para efetuar a transação."
	EndIf
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M060Filt³ Autor ³ Julio Cesar           ³ Data ³ 04-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o filtro da mBrowse para exibir somente NCP.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallErp                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M060Filt()

Return "2"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M2M060Orig³ Autor ³ Julio Cesar           ³ Data ³07.03.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Interface de visualizacao dos documentos de entrada para     ³±±
±±³          ³devolucao de mercadorias                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo da Pessoa                                      ³±±
±±³          ³ExpC2: Codigo do Produto                                     ³±±
±±³          ³ExpC3: Local a ser considerado                               ³±±
±±³          ³ExpN4: Numero do Recno do SD1/SD2                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M060Orig(oGetDados)

Local nSavQual
Local aList		:= {}
Local aAuxRec	:= {}
Local aArea     := GetArea()
Local nOpca		:= 0
Local cProduto	:= oGetDados:aCols[oGetDados:nAT][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D2_CODPROD"})]
Local nPosNFDev	:= aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D2_NFORI"})
Local nPosSerDev:= aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D2_SERIORI"})
Local nPosItDev	:= aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D2_ITEMORI"})
Local nPosQt	:= aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D2_QUANT"})
Local cMoeda    := "1"
Local cTESDev   := ""
Local cCFOPDev  := ""
Local nPrecoUnit:= 0
Local nTaxa     := 0
Local nTotal    := 0
Local nX		:= 0

Private aHeader := oGetDados:aHeader
Private aCols   := oGetDados:aCols
Private n       := oGetDados:nAT
Private cFilSD1 := ""

If MaFisFound("NF")
	dbSelectArea("SF1")
	dbSetOrder(4)
	If dbSeek(xFilial("SF1")+"1"+M->F2_PESSOA)		
		dbSelectArea("SD1")
		If Empty(cProduto)
			dbSetOrder(4)           
			cSeek := SF1->F1_TIPO+SF1->F1_PESSOA
			dbSeek(xFilial("SD1")+cSeek)
		Else
			dbSetOrder(5)
			cSeek := SF1->F1_TIPO+cProduto+SF1->F1_PESSOA 
			dbSeek(xFilial("SD1")+cSeek)
		EndIf
				        
		If !Eof()
			If Empty(cProduto)
				cCond := "D1_TIPO+D1_PESSOA"
			Else
				cCond := "D1_TIPO+D1_CODPROD+D1_PESSOA"
			EndIf
	        
			cFilSD1 := xFilial("SD1")
			While SD1->D1_FILIAL == cFilSD1 .And. !Eof() .And. cSeek == &(cCond)
				nSalNF	:= SD1->D1_QUANT-SD1->D1_QTDDEV
				For nX := 1 to Len(oGetDados:aCols)
					If 	nX <> n											  .And.;			   
					   	oGetDados:aCols[nx][nPosNFDev]  == SD1->D1_DOC   .And.;
						oGetDados:aCols[nx][nPosSerDev]== SD1->D1_SERIE  .And.;
						oGetDados:aCols[nx][nPosItDev] == SD1->D1_ITEM
						
						nSalNF -= oGetDados:aCols[nx][nPosQt]
					EndIf
				Next
				If nSalNF > 0
					aAdd(aList,{D1_DOC,D1_SERIE,D1_ITEM,D1_CODPROD,D1_EMISSAO,TransForm(nSalNF,PesqPict("SD1","D1_QUANT")),Transform(D1_PRCUNI,PesqPict("SD1","D1_PRCUNI"))})
					aAdd(aAuxRec,SD1->(RecNo()))
				EndIf
				dbSkip()
			End
			
			If !Empty(aList)
				DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0045 PIXEL  //"Selecione o Documento de Entrada"
				
				aCab := {STR0046,STR0030,STR0047,STR0048,STR0049,STR0050,STR0051} //"Documento"###"Serie"###"Item"###"Produto"###"Emissao"###"Quantidade"###"Vlr.Unitario"
				
				oQual := TWBrowse():New( 29,3,245,82,,aCab,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
				oQual:SetArray(aList)
				oQual:bLine := { || aList[oQual:nAT] }
				
				If !Empty(cProduto)
					@ 15  ,4   SAY STR0048 Of oDlg PIXEL SIZE 47 ,9 //"Produto"
					@ 14  ,30  MSGET cProduto PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
				Else
					@ 15  ,4   SAY STR0045 Of oDlg PIXEL SIZE 120 ,9  //"Selecione o Documento de Entrada"
				EndIf
				ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nSavQual:=oQual:nAT,nOpca:=1,oDlg:End()},{||oDlg:End()})
			Else
				HELP(2,"NAODEV",STR0053,STR0054) //"Nao existem documentos de saida para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
			EndIf
			
			If nOpca <> 0
				dbSelectArea("SD1")
				dbGoto(aAuxRec[nSavQual])
				//Busca a moeda e taxa no cabecalho da NF original
				SF1->(DbSetOrder(3))
				If SF1->(DbSeek(xFilial("SF1")+SD1->D1_TIPO+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA))
	               cMoeda  := Str(Max(Val(SF1->F1_MOEDA),1))
	               IIf(SF1->F1_TXMOEDA > 0,nTaxa := SF1->F1_TXMOEDA,nTaxa := 0)	   			
				EndIf
	            SF4->(DbSetOrder(1))
	            If SF4->(DbSeek(xFilial("SF4")+SD1->D1_TES))	
	               cTESDev  := SF4->F4_TESDV
	               If !Empty(cTESDev)
	                  If SF4->(DbSeek(xFilial("SF4")+cTESDev))	
	                     cCFOPDev  := SF4->F4_CF
	                  EndIf
	               EndIf
	            EndIf
				
		        nPrecoUnit  := xMoeda(SD1->D1_PRCUNI,Val(cMoeda),Val(M->F2_MOEDA),M->F2_EMISSAO,,IIf(nTaxa>0,nTaxa,0))				
		        nTotal      := xMoeda(SD1->D1_TOTAL,Val(cMoeda),Val(M->F2_MOEDA),M->F2_EMISSAO,,IIf(nTaxa>0,nTaxa,0))						        		        
				MaFisIniLoad(n)		        
				oGetDados:aCols[n][aScan(aHeader,{|x|AllTrim(x[2])=="D2_CODPROD"}) ]:= SD1->D1_CODPROD
				MaFisLoad("IT_PRODUTO",SD1->D1_CODPROD,n)				
				oGetDados:aCols[n][aScan(aHeader,{|x|AllTrim(x[2])=="D2_CODUM"}) ]  := SD1->D1_CODUM
				oGetDados:aCols[n][aScan(aHeader,{|x|AllTrim(x[2])=="D2_LOCAL"}) ]  := SD1->D1_LOCAL
				oGetDados:aCols[n][aScan(aHeader,{|x|AllTrim(x[2])=="D2_PRCUNI"}) ] := nPrecoUnit   
				MaFisLoad("IT_PRCUNI",nPrecoUnit,n)							
				oGetDados:aCols[n][aScan(aHeader,{|x|AllTrim(x[2])=="D2_QUANT"}) ]  := SD1->D1_QUANT
				oGetDados:aCols[n][aScan(aHeader,{|x|AllTrim(x[2])=="D2_TOTAL"}) ]  := nTotal				
				MaFisLoad("IT_VALMERC",nTotal,n)			                                             					            				
				oGetDados:aCols[n][aScan(aHeader,{|x|AllTrim(x[2])=="D2_TES"}) ]    := cTESDev
				MaFisLoad("IT_TES",cTESDev,n)				
				oGetDados:aCols[n][aScan(aHeader,{|x|AllTrim(x[2])=="D2_CFOP"}) ]   := cCFOPDev
				MaFisLoad("IT_CF",cCFOPDev,n)								
				oGetDados:aCols[n][aScan(aHeader,{|x|AllTrim(x[2])=="D2_NFORI"}) ]  := SD1->D1_DOC
				oGetDados:aCols[n][aScan(aHeader,{|x|AllTrim(x[2])=="D2_SERIORI"}) ]:= SD1->D1_SERIE
				oGetDados:aCols[n][aScan(aHeader,{|x|AllTrim(x[2])=="D2_ITEMORI"}) ]:= SD1->D1_ITEM	            	            
				MaFisEndLoad(n)				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a Funcao Fiscal                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaColsToFis(aHeader,oGetDados:aCols,n,"MT100",.F.)
				MaFisAlt("IT_RECORI",aAuxRec[nSavQual],n)
				Eval(bListRefresh)
			EndIf	
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M060Del ³ Autor ³ Fernando Machima      ³ Data ³11.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica a delecao da linha                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Objeto a ser verificado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M060Del(o)

LOCAL nLin  := oGetDados:nAT
LOCAL lRet  := .F.

If DelLinOK("D2")
   MaFisDel(nLin,oGetDados:aCols[nLin][Len(oGetDados:aCols[nLin])])
   Eval(bRefresh)
   lRet  := .T.
EndIf
   
Return (lRet)
