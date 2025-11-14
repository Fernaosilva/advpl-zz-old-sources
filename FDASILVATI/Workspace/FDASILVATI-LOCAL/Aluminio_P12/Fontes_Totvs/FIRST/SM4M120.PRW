#include "Protheus.ch"
#include "sm4m120.ch"
#include "SDIC.ch" 
#include "ISAMQry.ch"
#DEFINE MAXGETDAD 99999
#DEFINE MAXSAVERESULT 99999
Static aUltResult

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM4M120  ³ Autor ³ Daniel A. M. Moreira  ³ Data ³ 11/06/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Manutencao da Tabela de Preco                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM4M120                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ First                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM4M120()

Private aRotina := MenuDef()

cCadastro := OemToAnsi(STR0006)	//"Manutencao da Tabela de Precos"

//Abre o Video de Treinamento da rotina
If FindFunction("WizVideo")
	M4M120Video(.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Endereca para a funcao MBrowse                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("DA0")
dbSetOrder(1)

mBrowse("DA0",cCadastro,aRotina,,,,,M4M120Leg())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a Integridade da Rotina                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("DA0")
dbSetOrder(1)
dbClearFilter()

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} M4M120Video()
Faz chamada ao youtube abrindo o vídeo de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Rafael Machado
@since 24/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4M120Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0085, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/HGVLPQJWrOA"},;
			{"SHARE","http://www.youtube.com/watch?v=HGVLPQJWrOA"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    M4M120Tab ³ Autor ³ Daniel A.M. Moreira   ³ Data ³ 11/06/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Manutencao da Tabela de Preco                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M4M120Tab()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do Arquivo                                       ³±±
±±³          ³ExpN2: Numero do Registro                                     ³±±
±±³          ³ExpN3: Opcao do aRotina                                       ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M120Tab(cAlias,nReg,nOpc,lConsulta)

Local oDlg
Local lOk		:= .F.
Local lContinua	:= .T.
Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aPosObj	:= {}
Local aButtons := {}
Local oWnd		:= GetMainWnd()
Local nRecSC0	:= 0
Local aRecSC1	:= {}
Local l010Visual:= .F.
Local l010Inclui:= .F.
Local l010Altera:= .F.
Local l010GerTab:= .F.
Local l010CopTab:= .F.
Local l010Deleta:= .F.
Local lPerg     := .F.
Local lGeraCont := .T.
Local nAntNum   := 0
Local nPosTab   := RetPosCpo("DA0","DA0_CODTAB")
Local nCount    := 0
Local aPerg := {;
{"M4M120","01","Produto inicial?","Produto inicial?","Produto inicial?","mv_ch1","C",15,0,1,"G","FM4M120P01()","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
{"M4M120","02","Produto final?"  ,"Produto final?"  ,"Produto final?"  ,"mv_ch2","C",15,0,1,"G","FM4M120P02()","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
{"M4M120","03","Grupo inicial?"  ,"Grupo  inicial?" ,"Grupo inicial?"  ,"mv_ch3","C",04,0,1,"G","FM4M120P03()","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SBM"},;
{"M4M120","04","Grupo  final?"   ,"Grupo final?"    ,"Grupo final?"    ,"mv_ch4","C",04,0,1,"G","FM4M120P04()","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SBM"}}
Local nUsado    := 0
Local nAcols    := 0                  


PRIVATE oGetDados
PRIVATE aHeader := {}
PRIVATE aCols   := {}
//PRIVATE l010Inclui:= .F.

CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa os parametros da rotina                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis de parametrizacao de lancamentos    ³
//³                                                      ³
//³ MV_PAR01 Produto inicial?                            ³
//³ MV_PAR02 Produto final  ?                            ³
//³ MV_PAR03 Grupo inicial  ?                            ³
//³ MV_PAR04 Grupo final    ?                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclusao)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case nOpc == 2 //aRotina[nOpc][3]
		l010Visual := .T.    			
	Case nOpc == 3 //aRotina[nOpc][3]
		l010Inclui	:= .T.
	Case nOpc == 4 //aRotina[nOpc][3]
		l010Altera	:= .T.
	Case nOpc == 5 //aRotina[nOpc][3]
		l010Deleta	:= .T.
		l010Visual	:= .T.
	Case nOpc == 6 //aRotina[nOpc][3]
		l010Inclui	:= .T.
		l010CopTab	:= .T.		
		nOpc:=3
	Case nOpc == 7 //Gerar aRotina[nOpc][3]
		l010Inclui	:= .T.		
		l010GerTab  := .T.
		nOpc:=3
EndCase

If ( l010Altera .Or. l010Deleta ) .And. DA0->DA0_CODTAB $ "001|002|003"
	HELP(2,"NAOALTERA",STR0087+DA0->DA0_CODTAB,STR0088)
	lContinua := .F.
EndIf

If l010GerTab
	If Pergunte("M4M120",.T.)
		lPerg := .T.
	Else
		lContinua := .F.
	EndIf
EndIf

If lContinua
	
	Aadd(aButtons,{ "BUSCA"  ,{|| M120Busca() } ,STR0053 ,STR0053}) //"Busca" ## "Busca"
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o calculo automatico de dimensoes de objetos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MsAdvSize(,.F.)
	aObjects := {}
	AAdd( aObjects, { 80, 60, .T., .f.} )
	AAdd( aObjects, { 90, 93, .T., .T. } )
	
	aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj	:= MsObjSize( aInfo, aObjects )
	
	DEFINE MSDIALOG oDlg TITLE "Tabela de Preço" From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL
	
	oDlg:lMaximized := .F.	
	
	oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"DA0",nOpc)
	oGetDados := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],"DA1",IF(l010CopTab, 4, nOpc),,,Iif(!l010CopTab,"M4M120LOk()","M4M120TCok()"),,"+DA1_ITEM",,,,,,,)
	
	If l010Inclui .or. l010CopTab
		nAntNum := GetSXeNum("DA0","DA0_CODTAB")
	EndIf

	If !l010Inclui .or. l010CopTab
		If (l010Altera.Or.l010Deleta) .And. SoftLock("DA0")
			nRecSC0 := DA0->(RecNo())
		EndIf
		MsUnLock()
		If l010CopTab
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Permite a edição do campo DA0_CODTAB na cópia ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oMsmGet:aEntryCtrls[nPosTab]:bWHEN := { || .T. }
			oMsmGet:Refresh()
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta vetor aCols e trava os registros do SC1 na Alteracao/Exclusao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		bCondic := { || !Eof() .And. DA0->DA0_CODTAB == DA1->DA1_CODTAB .And. xFilial("DA1") == DA1->DA1_FILIAL }
		aRecSC1	:= BuildAcols("DA1",3,DA0->DA0_CODTAB,oGetDados:aHeader,bCondic,(l010Altera.Or.l010Deleta))

		If Empty(aRecSC1)
			nUsado := Len(oGetDados:aHeader)
			Aadd(aRecSC1,Array(nUsado+1))
			nAcols := Len(aRecSC1) 
			For nCount := 1 To nUsado
				aRecSC1[nAcols,nCount] := FieldDic(oGetDados:aHeader[nCount,2],SD_FINITPAD,cAlias)
			Next
			aRecSC1[nAcols,nUsado+1] := .F.
			oGetDados:aCols := aRecSC1
		EndIf	
		
	EndIf
	
	If l010GerTab .And. lPerg
		lGeraCont := M4M120For()
	EndIf
	
	Do Case
	Case l010CopTab
		oDlg:CCaption:=oDlg:CCaption + " - " + STR0012 //Tabela de Preço - Copiar
	Case l010GerTab
		oDlg:CCaption:=oDlg:CCaption + " - " + STR0013 //Tabela de Preço - Gerar
	Case nOpc == 2
		oDlg:CCaption:=oDlg:CCaption + " - " + STR0002 //Tabela de Preço - Visualizar
	Case nOpc == 3
		oDlg:CCaption:=oDlg:CCaption + " - " + STR0003 //Tabela de Preço - Incluir
	Case nOpc == 4
		oDlg:CCaption:=oDlg:CCaption + " - " + STR0004 //Tabela de Preço - Alterar
	Case nOpc == 5
		oDlg:CCaption:=oDlg:CCaption + " - " + STR0005 //Tabela de Preço - Excluir
	EndCase
	
	If l010CopTab
		If DA0->DA0_CODTAB $ "001|002|003"
			HELP(2,"NAOCOPIA",STR0087+DA0->DA0_CODTAB,STR0088)
			lContinua := .F.
		Else
			If MsgYesNo(STR0064,STR0065)
				AtuPrcTab()
			EndIf
		Endif
	EndIf
	
	If lContinua .and. ((l010GerTab .And. lGeraCont) .Or. !l010GerTab)
		ACTIVATE MSDIALOG oDlg ON INIT ( EnchoiceBar(oDlg,{||lOk:=.T.,Iif(oMsmGet:ChkRequired().And.oGetDados:TudoOk() ,oDlg:End(),lOk := .F.)},{||oDlg:End()},,aButtons ) ,oMsmGet:oBox:Align := CONTROL_ALIGN_TOP ,oGetDados:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT )
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina de Gravacao da Tabela de preco                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk .And. (l010Inclui .Or. l010Deleta .Or. l010Altera)

	Begin Transaction
		If M4M120Grv(nOpc,1,"",If(!l010CopTab,aRecSC1,{}))
			// Excuta a integração de Produtos com o Mobilidade(UMov.me PDV) 
			If (Empty(DA0_MSEXP) .And. DA0_IPDV == "1" .And. DA0_IPDVATV == "1")
			   
				Sm010Integra("DA0", {DA0->(RecNo())}, GetMV("MV_UMOVMAN"))
			EndIf	

			// Incrementa somente se fort inclusão.
			If l010Inclui .Or. l010CopTab
				If __lSX8 .And. nAntNum == M->DA0_CODTAB
					ConfirmSx8()
				Else
					RollBackSx8()
				EndIf
			EndIf
		EndIf	
	End Transaction
EndIf

Return(nOpc)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M120For ³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 12/06/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de geracao de tabela a partit do cadastro de produtos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Oms010Tab()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do Arquivo                                       ³±±
±±³          ³ExpN2: Numero do Registro                                     ³±±
±±³          ³ExpN3: Opcao do aRotina                                       ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M120For(cAlias,nReg,nOpc)

Local aHeader   := oGetDados:aHeader
Local aCols     := oGetDados:aCols
Local cAliasSB1 := "SB1"      
Local cCondicao := ""
Local cArqInd   := ""
Local lQuery    := .F.
Local lRet      := .T.
Local nIndex    := 0
Local nUsado    := Len(oGetDados:aHeader)
Local cItem     := Repl("0",Len(DA1->DA1_ITEM))
Local nX        := 0
Local aHeaderSS := ArrSetHead("DA1", {"DA1_CODPRO", "DA1_DESCRI", "DA1_PRCVEN"} )
Local aRegs     := {}
Local nI        := 0

M->DA0_CODTAB := GetSX8Num("DA0","DA0_CODTAB")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Array aCols.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SB1")
dbSetOrder(1)

aRegs := XSELECT #(SB1->B1_CODPROD), #(SB1->B1_DESCRI), #(B1_PRV1) FROM;
        (TAB SB1 WHERE B1_FILIAL == ?xFilial("SB1")? .And. B1_CODPROD >= ?mv_par01? .And.;
        B1_CODPROD <= ?mv_par02? .And. B1_CODGRP >= ?mv_par03? .And. B1_CODGRP <= ?mv_par04?)

aRegs := ShowSet(aRegs, aHeaderSS, "Produtos e Valores de Venda", 1, {3})

If Len(aRegs) > 0
	lRet := .T.
	For nI := 1 To Len(aRegs)
		
		If cItem <> "0000"
	   		Aadd(aCols,Array(nUsado+1))
	 	EndIf
		cItem := Soma1(cItem,Len(DA1->DA1_ITEM))
		
		For nX := 1 To nUsado
			
			Do Case           
				Case Alltrim(aHeader[nX][2]) == "DA1_ITEM"
					aCOLS[Len(aCols)][nX] := cItem
				Case Alltrim(aHeader[nX][2]) == "DA1_CODPRO"
					aCOLS[Len(aCols)][nX] := aRegs[nI][1]
				Case Alltrim(aHeader[nX][2]) == "DA1_DESCRI"
					aCOLS[Len(aCols)][nX] := aRegs[nI][2]
				Case Alltrim(aHeader[nX][2]) == "DA1_PRCBAS"
					aCOLS[Len(aCols)][nX] := aRegs[nI][3]											
				Case Alltrim(aHeader[nX][2]) == "DA1_PRCVEN"
					aCOLS[Len(aCols)][nX] := aRegs[nI][3]				
				OtherWise				
					aCOLS[Len(aCols)][nX] := CriaVar("DA1",aHeader[nX,2])
			EndCase									
						
		Next nX
		aCols[Len(aCols)][nUsado+1] := .F.
	
	Next nI
	
	If Empty(aCols)
		Aadd(aCols,Array(nUsado+1))
		For nX := 1 To nUsado
			If AllTrim(aHeader[nX,2]) == "DA1_ITEM"
				aCOLS[Len(aCols)][nX] := StrZero(1,Len(DA1->DA1_ITEM))
			Else
				aCOLS[Len(aCols)][nX] := CriaVar("DA1",aHeader[nX,2])
			EndIf
		Next nX
		aCols[Len(aCols)][nUsado+1] := .F.
	EndIf
	
	If lQuery
		dbSelectArea(cAliasSB1)
		dbCloseArea()
		dbselectArea("DA0")
	Else
		dbSelectArea("SB1")
		dbClearFilter()
		RetIndex("SB1")
		Ferase(cArqInd+OrdBagExt())
		dbselectArea("DA0")		
	EndIf		
	
	oGetDados:aCols := aCols
Else
	lRet := .F.
EndIf

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M120Grv ³ Autor ³ Daniel A.M. Moreira   ³ Data ³ 12/06/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Gravacao da Tabela de Preco                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M4M120Grv                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Opcao da Gravacao sendo:                               ³±±
±±³          ³       [1] Inclusao                                           ³±±
±±³          ³       [2] Alteracao                                          ³±±
±±³          ³       [3] Exclusao                                           ³±±
±±³          ³ExpN2: Tipo de Gravacao sendo:                                ³±±
±±³          ³       [1] Tabela                                             ³±±
±±³          ³       [2] Produto                                            ³±±
±±³          ³ExpC3: Codigo do Produto para gravacao por produto            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M4M120Grv(nOpcao,nTipo,cProduto,aRecno)

Local aArea      := GetArea()
Local aCols      := oGetDados:aCols
Local aHeader    := oGetDados:aHeader
Local aTabDel    := {}
Local aRegNo     := {}
Local aMemoDA0   := {}
Local aMemoDA1   := {}
Local lGravou    := .F.
Local lTravou    := .T.   
Local nX         := 0
Local nY         := 0
Local nCntfor    := 0
Local nUsado     := Len(oGetDados:aHeader)
Local nPosTabela := Ascan(aHeader,{|x| Alltrim(x[2]) == "DA1_CODTAB"})
Local nPItem     := Ascan(aHeader,{|x| Alltrim(x[2]) == "DA1_ITEM"})
Local nLoop      := 0
Local bCampo     := {|nCPO| Field(nCPO) }
Local cItem      := Repl("0",Len(DA1->DA1_ITEM))
Local lReferencia:= .F. 
Local cProdRef   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa buffer                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aUltResult := Nil   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena o aCols pela ordem de itens³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipo == 1
	aSort(aCols,,,{|x,y|x[1] <= y[1]})
EndIf

Do Case
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizacao por Tabela                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case nTipo == 1 .And. (nOpcao == 3 .Or. nOpcao == 4)

	For nX := 1 To Len(aCols)

		Begin Transaction
		
		If nX == 1
	
			dbSelectArea("DA0")
			dbSetOrder(1)
			If MsSeek(xFilial("DA0")+M->DA0_CODTAB)
				RecLock("DA0",.F.)
			Else
				RecLock("DA0",.T.)
			EndIf
			For nCntFor := 1 TO FCount()
				FieldPut(nCntFor,M->&(EVAL(bCampo,nCntFor)))
			Next nCntFor

			DA0->DA0_FILIAL := xFilial("DA0")
			
			MsUnLock()
		Endif		
		
		lTravou := .F.
		If nX <= Len(aRecNo)		
			dbSelectArea("DA1")
			dbGoto(aRecNo[nX])
			RecLock("DA1")
			lTravou := .T.
		EndIf
			
		If ( !aCols[nX][nUsado+1] )
			If !lTravou 
				RecLock("DA1",.T.)			
			EndIf
			For nY := 1 to Len(aHeader)
				If aHeader[nY][10] <> "V"
					DA1->(FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY]))
				EndIf
			Next nY
			cItem := Soma1(cItem,Len(DA1->DA1_ITEM))
			DA1->DA1_FILIAL := xFilial("DA1")
			DA1->DA1_CODTAB := DA0->DA0_CODTAB
			DA1->DA1_ITEM   := cItem
			DA1->DA1_INDLOT := StrZero(DA1->DA1_QTDLOT,18,2)
						
			MsUnLock()                   
					
			lGravou := .T.
		Else
			If lTravou        
				RecLock("DA1")
				DA1->(dbDelete())				
			EndIf
		EndIf
		MsUnLock()
		
		End Transaction 
		
	Next nX
	
	If !lGravou
		dbSelectArea("DA0")
		dbSetOrder(1)
		If MsSeek(xFilial("DA0")+M->DA0_CODTAB)
			RecLock("DA0")
			dbDelete()
			MsUnLock()
		EndIf
	EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exclusao por Tabela                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case  nTipo == 1 .And. nOpcao == 5

	If M4M120Del(M->DA0_CODTAB)
		Begin Transaction
	
			dbSelectArea("DA1")
			dbSetOrder(1)
			MsSeek(xFilial("DA1")+M->DA0_CODTAB)
			While ( !Eof() .And. xFilial("DA1") == DA1->DA1_FILIAL .And. M->DA0_CODTAB == DA1->DA1_CODTAB )
				
				RecLock("DA1")
					dbDelete()
				MsUnLock()
			
				dbSelectArea("DA1")
				dbSkip()
			EndDo
		
			dbSelectArea("DA0")
			dbSetOrder(1)
			If MsSeek(xFilial("DA0")+M->DA0_CODTAB)
				RecLock("DA0",.F.)
					dbDelete()
				MsUnLock()
			EndIf
		End Transaction
	EndIf
EndCase

Return(lGravou)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M120Calc³ Autor ³ Daniel A.M. Moreira   ³ Data ³ 12/06/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de calculo do fator de acrescimo/descrescimo           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Oms010Calc()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M120Calc()
Local oModel    := FWModelActive()
Local lRet

If ValType(oModel) == "O" .And. oModel:GetId() == "SM4M120MVC"
	lRet := newCalc(oModel)
Else
	lRet := oldCalc()
EndIf

Return lRet

Static Function newCalc(oModel)
Local aArea     := GetArea()
Local cCampo    := ReadVar()
Local nRetorno  := 0
Local PrecoOri := 0
Local oModDA1   := oModel:GetModel("DA1DETAIL")
Local PosPreco  := oModDA1:GetValue("DA1_PRCVEN")
Local PosProd   := oModDA1:GetValue("DA1_CODPRO")
Local PMoeda    := oModDA1:GetValue("DA1_MOEDA") 
Local PPrcTab   := oModDA1:GetValue("DA1_PRCBAS")
Local PVlrDes   := oModDA1:GetValue("DA1_VLRDES")
Local PPerDes   := oModDA1:GetValue("DA1_PERDES")

Do Case
Case cCampo == "M->DA1_VLRDES"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametro que indica qual sera a moeda do preco base na tabela de precos³
	//³                             1-Moeda 1 (DEFAULT)                        ³		
	//³                             2-Moeda da linha de itens da tabela        ³				
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PrecoOri := PPrcTab

	If ( ( PrecoOri - M->DA1_VLRDES ) > 0 )
		oModDA1:LoadValue("DA1_PRCVEN", NoRound(PrecoOri - M->DA1_VLRDES ))
		oModDA1:LoadValue("DA1_PERDES", NoRound((PosPreco/PrecoOri),4))		
		nRetorno := M->DA1_VLRDES
	Else	
		nRetorno := 0
	EndIf
		
Case cCampo =="M->DA1_PERDES"
         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametro que indica qual sera a moeda do preco base na tabela de precos³
	//³                             1-Moeda 1 (DEFAULT)                        ³		
	//³                             2-Moeda da linha de itens da tabela        ³				
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PrecoOri := PPrcTab
				
	If ( PrecoOri > 0 )
		oModDA1:LoadValue("DA1_PRCVEN", NoRound(PrecoOri * If(M->DA1_PERDES == 0,1,M->DA1_PERDES),PosPreco))
		nRetorno := M->DA1_PERDES
	Else
		nRetorno := 0
	EndIf
	oModDA1:LoadValue("DA1_VLRDES", 0)
		
Case cCampo =="M->DA1_MOEDA"
	oModDA1:LoadValue("DA1_PRCVEN", 0)
	oModDA1:LoadValue("DA1_VLRDES", 0)
	oModDA1:LoadValue("DA1_PERDES", 0)
EndCase


Return .T.

Static Function oldCalc()
Local aArea     := GetArea()
Local cCampo    := ReadVar()
Local nRetorno  := 0
Local nPrecoOri := 0
Local nPosPreco := Ascan(oGetDados:aHeader,{|x| Alltrim(x[2])=="DA1_PRCVEN"})
Local nPosProd  := Ascan(oGetDados:aHeader,{|x| Alltrim(x[2])=="DA1_CODPRO"})
Local nPMoeda   := Ascan(oGetDados:aHeader,{|x| Alltrim(x[2])=="DA1_MOEDA"})
Local nPPrcTab  := Ascan(oGetDados:aHeader,{|x| Alltrim(x[2])=="DA1_PRCBAS"})
Local nPVlrDes  := Ascan(oGetDados:aHeader,{|x| Alltrim(x[2])=="DA1_VLRDES"})
Local nPPerDes  := Ascan(oGetDados:aHeader,{|x| Alltrim(x[2])=="DA1_PERDES"})

Do Case
Case cCampo == "M->DA1_VLRDES"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametro que indica qual sera a moeda do preco base na tabela de precos³
	//³                             1-Moeda 1 (DEFAULT)                        ³		
	//³                             2-Moeda da linha de itens da tabela        ³				
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPrecoOri := aCols[n,nPPrcTab]

	If ( ( nPrecoOri - M->DA1_VLRDES ) > 0 )
		aCols[n][nPosPreco] := NoRound(nPrecoOri - M->DA1_VLRDES )
		aCols[n][nPPerDes]  := NoRound((aCols[n][nPosPreco]/nPrecoOri),4)		
		nRetorno := M->DA1_VLRDES
	Else	
		nRetorno := 0
	EndIf
		
Case cCampo =="M->DA1_PERDES"
         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametro que indica qual sera a moeda do preco base na tabela de precos³
	//³                             1-Moeda 1 (DEFAULT)                        ³		
	//³                             2-Moeda da linha de itens da tabela        ³				
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPrecoOri := aCols[n,nPPrcTab]
				
	If ( nPrecoOri > 0 )
		aCols[n][nPosPreco] := NoRound(nPrecoOri * If(M->DA1_PERDES == 0,1,M->DA1_PERDES),aHeader[nPosPreco][5])
		nRetorno := M->DA1_PERDES
	Else
		nRetorno := 0
	EndIf
	If nPVlrDes<>0
		aCols[n][nPVlrDes]   := 0
	EndIf
		
Case cCampo =="M->DA1_MOEDA"
	aCols[n,nPosPreco] := 0
	aCols[n,nPVlrDes ] := 0
	aCols[n,nPPerDes ] := 0
EndCase

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M120LOk ³ Autor ³ Daniel A.M. Moreira   ³ Data ³ 12/06/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Validacao da linha Ok                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M4M120LOk()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M120LOk()

Local aArea     := GetArea()
Local lRetorno  := .T.
Local aHeader   := oGetDados:aHeader
Local aCols     := oGetDados:aCols
Local nPosProd  := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_CODPRO"})
Local nPosGrupo := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_GRUPO"})
Local nPosFaixa := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_QTDLOT"})
Local nPosPrcVen:= aScan(aHeader,{|x| AllTrim(x[2])=="DA1_PRCVEN"})
Local nPosTab   := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_CODTAB"})
Local nPosUF    := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_ESTADO"})
Local nPosTpOpe := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_TPOPER"})
Local nPosDtVig := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_DATVIG"})
Local nPosRefGr := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_REFGRD"})
Local nPosReg   := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_REGIAO"})
Local nUsado    := Len(aHeader)
Local nX        := 0
Local n         := oGetDados:nAt
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os campos obrigatorios                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !aCols[n][nUsado+1]
	Do Case
	Case nPosFaixa == 0 .Or. nPosPrcVen == 0
		lRetorno := .F.
		Help(" ",1,"OBRIGAT",,RetTitle("DA1_CODPRO")+","+RetTitle("DA1_QTDLOT")+","+RetTitle("DA1_PRCVEN"),4)
	Case nPosUF > 0 .And. nPosReg > 0
		If !Empty(aCols[n][nPosUF]) .And. !Empty(aCols[n][nPosReg])
			lRetorno := .F.
			Help(" ",1,"VALID","Deve ser informado Estado ou Região!",RetTitle("DA1_CODPRO")+","+RetTitle("DA1_QTDLOT")+","+RetTitle("DA1_PRCVEN"),4)		
		EndIf
	Case (nPosProd > 0 .And. Empty(aCols[n][nPosProd]))
		If nPosRefGr >0 
			If Empty(aCols[n][nPosRefGr]) 
				If nPosGrupo == 0
					lRetorno := .F.
					Help(" ",1,"OBRIGAT",,RetTitle("DA1_CODPRO"),4)
				ElseIf Empty(aCols[n][nPosGrupo])
					lRetorno := .F.
					Help(" ",1,"OBRIGAT",,RetTitle("DA1_CODPRO")+","+RetTitle("DA1_GRUPO"),4)
				EndIf
			Endif
		Else
			If nPosGrupo == 0
				lRetorno := .F.
				Help(" ",1,"OBRIGAT",,RetTitle("DA1_CODPRO"),4)
			ElseIf Empty(aCols[n][nPosGrupo])
				lRetorno := .F.
				Help(" ",1,"OBRIGAT",,RetTitle("DA1_CODPRO")+","+RetTitle("DA1_GRUPO"),4)
			EndIf
	Endif
	Case Empty(aCols[n][nPosFaixa])
		lRetorno := .F.
		Help(" ",1,"OBRIGAT",,RetTitle("DA1_QTDLOT"),4)
	Case nPosTab > 0
		If Empty(aCols[n][nPosTab])
			lRetorno := .F.
			Help(" ",1,"OBRIGAT",,RetTitle("DA1_CODTAB"),4)
		Endif
	EndCase
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se nao ha valores duplicados                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno
		If nPosTab == 0
			For nX := 1 To Len(aCols)
				If nX <> N .And. !aCols[nX][nUsado+1]		
					If (nPosProd == 0 .Or. (aCols[nX][nPosProd] == aCols[N][nPosProd] .And. !Empty(aCols[N][nPosProd]))) .And.;
							aCols[nX][nPosFaixa] == aCols[N][nPosFaixa] .And.;
							IIf(nPosUf<>0,aCols[nX][nPosUf] == aCols[N][nPosUf],.F.)
						lRetorno := .F.
						Help(" ",1,"JAGRAVADO")
					EndIf
				EndIf
			Next nX
		Else
			For nX := 1 To Len(aCols)
				If nX <> N .And. !aCols[nX][nUsado+1]		
					If ( nPosProd==0 .Or. aCols[nX][nPosProd] == aCols[N][nPosProd]) .And.;
							aCols[nX][nPosFaixa] == aCols[N][nPosFaixa] .And.;
							aCols[nX][nPosTab] == aCols[N][nPosTab] .And.;
							IIf(nPosUf<>0,aCols[nX][nPosUf] == aCols[N][nPosUf],.F.)
						lRetorno := .F.
						Help(" ",1,"JAGRAVADO")
					EndIf
				EndIf
			Next nX	
		EndIf
	EndIf
EndIf


RestArea(aArea)
Return(lRetorno)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M120TCOk³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 12/06/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Validacao da confirmacao da copia da tabela         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Oms010Tok())                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M120TCok()

Local lRet  := .T.
Local aArea := GetArea()
Local aAreaDA0 := DA0->(GetArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para validacao da confirmacao da tabela de preco       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DA0->(dbSetOrder(1))
If DA0->(MsSeek(xFilial("DA0")+M->DA0_CODTAB))
	lRet := .F.
	Help(" ",1,"JAGRAVADO")
Endif	

RestArea(aAreaDA0)
RestArea(aArea)

Return(lRet)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SmTabPrVen ³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 16.06.09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para trazer preco de venda de acordo com a qtde      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Numerico (Preco de Venda)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Tabela de Preco                                      ³±±
±±³          ³ExpC2: Codigo do Produto                                    ³±±
±±³          ³ExpN3: Quantidade                                           ³±±
±±³          ³ExpC4: Cliente                                              ³±±
±±³          ³ExpC5: Loja                                                 ³±±
±±³          ³ExpN6: Moeda a ser retornada                                ³±±
±±³          ³ExpN7: Tipo                                                 ³±±
±±³          ³       1 = Preco (Default)                                  ³±±
±±³          ³       2 = Fator de acrescimo ou desconto                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SmTabPrVen(cTabPreco,cProduto,nQtde,cCliente,nMoeda,dDataVld,nTipo,lExec,lAtuEstado,lPadrao)
Static cMvEstado
Static cMvNorte

Local aAreas     := GetAreas({"SB1","SA1"})
Local aStruDA1  := {}
Local cTpOper   := ""
Local cQuery    := ""
Local cAliasDA1 := "DA1" 
Local nPrcVen   := 0
Local nResult   := 0
Local nMoedaTab := 1
Local nScan     := 0
Local nY        := 0
Local nTamProd  := Len(SB1->B1_CODPROD)
Local nFator    := 0
Local lUltResult:= .T.
Local lQuery    := .F.
Local nProcessa := 0
Local lGradeReal:= .F.
Local lPrcDA1   := .F.
Local cProdRef  := cProduto 
Local lSeekDa1  := .F. 
Local lEstPrc	  := .F. //Guarda se já foi encontrado um preço no Estado em que está sendo procurado
Local cTabPad   := ""

DEFAULT nMoeda    := 1
DEFAULT aUltResult:= {}                                                    
DEFAULT dDataVld  := dDataBase
DEFAULT nTipo     := 1
DEFAULT lExec     := .T.
DEFAULT lAtuEstado:= .F.
DEFAULT lPadrao    := .F.

SA1->(DbSeek(xFilial("SA1")+cCliente))

nScan := aScan(aUltResult,{|x| x[1] == cTabPreco .And.;
	x[2] == cProduto .And.;
	x[3] == nQtde .And.;
	x[4] == cCliente .And.;
	x[5] == nMoeda .And.;
	x[6] == cFilAnt})

	
// Tratamento para manter o valor unitario digitado pelo usuario
If "AB8_QUANT" $ (ReadVar()) .Or. "AB8_CODSER" $ (ReadVar())
	If !(Type("M->AB8_VUNIT") == "U") .And. M->AB8_VUNIT > 0
		Return M->AB8_VUNIT
	EndIf
EndIf

If nScan == 0
  
	dbSelectarea("DA1")
	dbSetOrder(1)

	lSeekDA1:= PesqDA1(cTabPreco,cProduto)
	
	If (cTabPreco=="001" .OR. cTabPreco=="002" .OR. cTabPreco=="003")//SubStr(cTabPreco,3,1)$'123'
		SB1->(dbSetOrder(1))
		If SB1->(MsSeek(xFilial("SB1")+cProduto))
			nPrcVen := SB1->&("B1_PRV"+SubStr(cTabPreco,3,1))
		EndIf
	ElseIf lSeekDA1
		nProcessa := 1		
	Else
		SB1->(dbSetOrder(1))
		If SB1->(MsSeek(xFilial("SB1")+cProduto))
			cGrupo := SB1->B1_CODGRP
			If !Empty(cGrupo)
				dbSelectarea("DA1")
				dbSetOrder(4)
				If MsSeek(xFilial("DA1")+ cTabPreco + cGrupo)
					nProcessa := 2
				EndIf
			EndIF
		Endif
	EndIf
							
	If nProcessa > 0
	
		If nQtde == 0 .And. Empty(cCliente)
			nPrcVen   := (cAliasDA1)->DA1_PRCVEN
			nMoedaTab := (cAliasDA1)->DA1_MOEDA
			nFator    := (cAliasDA1)->DA1_PERDES
			
			lPrcDA1   := .T.
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Busco o preco e analiso a qtde de acordo com a faixa³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea(cAliasDA1)
			While (cAliasDA1)->(!Eof()) .And. (cAliasDA1)->DA1_FILIAL == xFilial("DA1") .And.;
								(cAliasDA1)->DA1_CODTAB == cTabPreco .And.;
								If(nProcessa==1,Left((cAliasDA1)->DA1_CODPRO,nTamProd)== cProduto .Or. (cAliasDA1)->DA1_CODPRO==cProduto,(cAliasDA1)->DA1_GRUPO==cGrupo)

				If nQtde <= (cAliasDA1)->DA1_QTDLOT

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Análise sem Estado e Região                                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Empty((cAliasDA1)->DA1_ESTADO) .And. Empty((cAliasDA1)->DA1_REGIAO)
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica a vigencia do item                                   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						
						nQtdLote := (cAliasDA1)->DA1_QTDLOT
						
						While (cAliasDA1)->(!Eof()) .And. (cAliasDA1)->DA1_FILIAL == xFilial("DA1") .And.;
															(cAliasDA1)->DA1_CODTAB == cTabPreco .And.;
															If(nProcessa==1,Left((cAliasDA1)->DA1_CODPRO,nTamProd)== cProduto .Or. (cAliasDA1)->DA1_CODPRO==cProduto,(cAliasDA1)->DA1_GRUPO==cGrupo) .And.;
															(cAliasDA1)->DA1_QTDLOT == nQtdLote .And.;
															(cAliasDA1)->DA1_DATVIG <= dDataVld
															
							If nQtde <= (cAliasDA1)->DA1_QTDLOT .And.;
								((!Empty((cAliasDA1)->DA1_ESTADO) .And. ( SA1->A1_EST == (cAliasDA1)->DA1_ESTADO )).Or.(Empty((cAliasDA1)->DA1_ESTADO))) .And. ;
								((!Empty((cAliasDA1)->DA1_REGIAO) .And. ( SA1->A1_REGIAO == (cAliasDA1)->DA1_REGIAO )).Or.(Empty((cAliasDA1)->DA1_REGIAO)))
								
								nPrcVen   := (cAliasDA1)->DA1_PRCVEN
								nMoedaTab := (cAliasDA1)->DA1_MOEDA 
								nFator    := (cAliasDA1)->DA1_PERDES
								
								lPrcDA1   := .T.
							EndIf
											
							dbSelectArea(cAliasDA1)
							dbSkip()
						Enddo
						If lPrcDA1
							Exit
						Endif

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Análise por Estado                                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ElseIf !Empty((cAliasDA1)->DA1_ESTADO) .And. ( SA1->A1_EST == (cAliasDA1)->DA1_ESTADO )
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica a vigencia do item                                   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						
						nQtdLote := (cAliasDA1)->DA1_QTDLOT
						
						While (cAliasDA1)->(!Eof()) .And. (cAliasDA1)->DA1_FILIAL == xFilial("DA1") .And.;
																(cAliasDA1)->DA1_CODTAB == cTabPreco .And.;
																If(nProcessa==1,Left((cAliasDA1)->DA1_CODPRO,nTamProd)== cProduto .Or. (cAliasDA1)->DA1_CODPRO==cProduto,(cAliasDA1)->DA1_GRUPO==cGrupo) .And.;
																(cAliasDA1)->DA1_QTDLOT == nQtdLote .And.;																
																(cAliasDA1)->DA1_DATVIG <= dDataVld 
							If nQtde <= (cAliasDA1)->DA1_QTDLOT .And.;
								((!Empty((cAliasDA1)->DA1_ESTADO) .And. ( SA1->A1_EST == (cAliasDA1)->DA1_ESTADO )).Or.(Empty((cAliasDA1)->DA1_ESTADO) .And. !lEstPrc ))

	
								nPrcVen   := (cAliasDA1)->DA1_PRCVEN
								nMoedaTab := (cAliasDA1)->DA1_MOEDA
								nFator    := (cAliasDA1)->DA1_PERDES
	
								lPrcDA1   := .T.
								
								If(!Empty((cAliasDA1)->DA1_ESTADO))   
									//------------------------------------------------------------------------------------------------     
									//A partir do momento que encontrar um preço especificamente do Estado procurado, não aceita mais
									//Preços com Estado em branco.                                                                    
									//------------------------------------------------------------------------------------------------
									lEstPrc:= .T.
								EndIf
								
							Endif									
								
							dbSelectArea(cAliasDA1)
							dbSkip()
						Enddo
						If lPrcDA1
							Exit
						Endif	 

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Análise por Região                                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ElseIf !Empty((cAliasDA1)->DA1_REGIAO) .And. ( SA1->A1_REGIAO == (cAliasDA1)->DA1_REGIAO )
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica a vigencia do item                                   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						
						nQtdLote := (cAliasDA1)->DA1_QTDLOT
						
						While (cAliasDA1)->(!Eof()) .And. (cAliasDA1)->DA1_FILIAL == xFilial("DA1") .And.;
																(cAliasDA1)->DA1_CODTAB == cTabPreco .And.;
																If(nProcessa==1,Left((cAliasDA1)->DA1_CODPRO,nTamProd)== cProduto .Or. (cAliasDA1)->DA1_CODPRO==cProduto,(cAliasDA1)->DA1_GRUPO==cGrupo) .And.;
																(cAliasDA1)->DA1_QTDLOT == nQtdLote .And.;																
																(cAliasDA1)->DA1_DATVIG <= dDataVld 
							If nQtde <= (cAliasDA1)->DA1_QTDLOT .And. ;
								((!Empty((cAliasDA1)->DA1_REGIAO) .And. ( SA1->A1_REGIAO == (cAliasDA1)->DA1_REGIAO )).Or.(Empty((cAliasDA1)->DA1_REGIAO)))
	
								nPrcVen   := (cAliasDA1)->DA1_PRCVEN
								nMoedaTab := (cAliasDA1)->DA1_MOEDA
								nFator    := (cAliasDA1)->DA1_PERDES
	
								lPrcDA1   := .T.
								
							Endif									
								
							dbSelectArea(cAliasDA1)
							dbSkip()
						Enddo
						If lPrcDA1
							Exit
						Endif	 
						
					EndIf															
				EndIf						
				dbSelectArea(cAliasDA1)
				dbSkip()
			Enddo	     
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o tipo for para trazer preco converte para a moeda    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	nFator := Iif( nFator == 0, 1, nFator )	
	nResult	:= nPrcVen
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Guarda os ultimos resultados                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUltResult
		aadd(aUltResult,{cTabPreco,cProduto,nQtde,cCliente,nMoeda,cFilAnt,nResult,nFator})
		If Len(aUltResult) > MAXSAVERESULT
			aUltResult := aDel(aUltResult,1)
			aUltResult := aSize(aUltResult,MAXSAVERESULT)
		EndIf
	EndIf
Else
	nResult := aUltResult[nScan][7]
EndIf

If lQuery
	dbSelectArea(cAliasDA1)
	dbCloseArea()
	dbSelectArea("DA1")
EndIf

RestAreas(aAreas)

//se a tabela de preço não possuir valor para o produto executa novamente a função
cTabPad := GetMv("MV_PRCPAD")
If nResult == 0 .And. !lPadrao .And. !Empty(cTabPad) .And. Posicione("DA0",1,cTabPad,"DA0_DATATE") >= dDataBase() .And. cTabPad != cTabPreco
	nResult := SmTabPrVen(cTabPad,cProduto,nQtde,cCliente,nMoeda,dDataVld,nTipo,lExec,lAtuEstado,.T.)
EndIf

Return(nResult)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SmVldTabPrc³ Autor ³Daniel A.M.Moreira     ³ Data ³12.06.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da tabela de precos                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Tabela valida                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Tabela de Preco                                      ³±±
±±³          ³ExpC2: Condicao de Pagamento                                ³±±
±±³          ³ExpN3: Help                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SmVldTabPrc(cCodTab,cCondPag,dDataVld)
Local lValido := .T.
Local aArea
Local oModel

If !(cCodtab $ "001,002,003")
	aArea   := GetArea()
	lValido := .T.                                
	oModel  := FwModelActive()
	If FunName() == "SM4M030" .Or. oModel:cID == "SM4M030"  //Documento de Saída
		Default cCondPag := oModel:GetValue("SF2FINANC", "FIN_COND")
	Else
		Default cCondPag := oModel:GetValue("SC5FINANC", "FIN_COND")
	EndIf
	
	Default dDataVld := dDataBase
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica a vigencia e condicao de pagamento da tabela de precos         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("DA0")
	dbSetOrder(1)
	If MsSeek(xFilial("DA0")+cCodTab)
		If !(dDataVld >= DA0->DA0_DATDE .And. dDataVld <= DA0->DA0_DATATE) .Or. DA0->DA0_ATIVO == "2"			
			Help(2,"TABELAINV","Tabela Inválida","Verifique a data de vigência ou se a mesma está ativa")
			lValido := .F.
		Else
			/*If !Empty(cCondPag) .And. !Empty(DA0->DA0_CONDPG) .And. cCondPag <> DA0->DA0_CONDPG
				Help(2,"TABELAINV","Condição de pagamento inválida","Verifique se a condição de pagamento é válida para esta tabela de preço")
				lValido := .F.
			EndIf*/
		EndIf
	EndIf
	RestArea(aArea)
EndIf

Return(lValido)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M4M120Leg  ³ Autor ³Daniel A. M. Moreira   ³ Data ³12.06.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Legenda das tabelas                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M120Leg(cAlias, nReg, nOpc, nTipo)

Local uRetorno := .T.
Local aLegenda := { { "BR_VERMELHO"  , OemToAnsi( STR0016 ) },; 
					{ "BR_VERDE"    , OemToAnsi( STR0017) }}
					
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as cores da MBrowse                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If nReg = Nil
	uRetorno := {}
	Aadd(uRetorno, { {||(Dtos(DA0_DATATE) < Dtos(dDataBase) .And. !Empty(Dtos(DA0_DATATE))) .Or. DA0_ATIVO =='2'}  		, aLegenda[1][1]})
	Aadd(uRetorno, { {||(Dtos(DA0_DATATE) >= Dtos(dDataBase) .Or. Empty(Dtos(DA0_DATATE))) .And. DA0_ATIVO =='1'}		, aLegenda[2][1]})
Else
	BrwLegenda(cCadastro, OemToAnsi( "Status" ), aLegenda) //"Somente faturada e nao acertada"
Endif

uRetorno := SmSubTitle(uRetorno, aLegenda, nTipo)

Return uRetorno



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M4M120Del  ³ Autor ³Daniel A.M. Moreira    ³ Data ³12.06.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se a tabela de precos pode ser excluida            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T. (pode ser excluida) ou .F. (nao pode                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : Codigo da tabela                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M120Del(cCodTab)
Local lRet := .T.

cAlias    := "SC5"
cArqInd   := CriaTrab(,.F.)    		
    		
cCondicao := 'C5_FILIAL == "'+xFilial("SC5")+'" .And.'
cCondicao += 'C5_TABELA = "'+cCodTab+'"'
    		
IndRegua(cAlias,cArqInd,SC5->(IndexKey()),,cCondicao)

nIndex := RetIndex("SC5")		
#IFNDEF TOP		
	dbSetIndex(cArqInd+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)   
dbGotop()

If (cAlias)->(!Eof())
	lRet := .F.
	Help(2,"TABPRE",STR0080,STR0081)
EndIf

If lRet
	cAlias    := "SF2"
	cArqInd   := CriaTrab(,.F.)    		
	    		
	cCondicao := 'F2_FILIAL == "'+xFilial("SF2")+'" .And.'
	cCondicao += 'F2_TABELA = "'+cCodTab+'"'
	    		
	IndRegua(cAlias,cArqInd,SF2->(IndexKey()),,cCondicao)
	
	nIndex := RetIndex("SF2")		
	#IFNDEF TOP		
		dbSetIndex(cArqInd+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndex+1)   
	dbGotop()
	
	If (cAlias)->(!Eof())
		lRet := .F.
		Help(2,"TABPRE",STR0080,STR0082)
	EndIf
EndIf	

Return(lRet)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Daniel A.M.Moreira    ³ Data ³12/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³    1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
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
     
Private aRotina := {{ OemToAnsi(STR0001),"AxPesqui"		,1},;  //"Pesquisar"
					{ OemToAnsi(STR0002),"M4M120Tab"	,2},;  //"Visualizar"
					{ OemToAnsi(STR0003),"M4M120Tab"	,3},;  //"Incluir"
					{ OemToAnsi(STR0004),"M4M120Tab"	,4},;  //"Alterar"
					{ OemToAnsi(STR0005),"M4M120Tab"	,5},;  //"Excluir"
					{ OemToAnsi(STR0012),"M4M120Tab"	,6},;  //"Copiar"
					{ OemToAnsi(STR0013),"M4M120Tab"	,7},;  //"Gerar"	
					{ OemToAnsi(STR0052),"M4M120Prc"	,4},;  //"Alt.tab.preços"		
					{ OemtoAnsi(STR0015),"M4M120Leg"	,8} }  //"Legenda"

If FindFunction("WizVideo")
	aAdd(aRotina, { OemToAnsi(STR0086),"M4M120Video(.T.)" ,3})	//"Vídeo de Treinamento"
EndIf
						
Return(aRotina)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PesqDA1  ºAutor  ³Daniel A.M. Moreira º Data ³  12/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao genérica para pesquisa no arquivo DA1(tabela de pre-)º±±
±±º          ³co, que deve considerar codigo do produto ou Referencia de  º±±
±±º          ³grade                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 - Codigo da Tabela de preço                          º±±
±±º          ³ ExpC2 - Codigo do Produto                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PesqDA1(cTabela,cProduto)

Local lRet        := .F.

cProduto:= Pad(cProduto,Len(DA1->DA1_CODPRO))
dbSelectarea("DA1")
dbSetOrder(1)
If MsSeek(xFilial("DA1")+cTabela+cProduto,.F.)		
	lRet := .T.
Endif
Return(lRet)


Function FM4M120P01
Return ( Vazio() .Or. (ExistCpo('SB1') .And. FValProAti(Mv_Par01)) )

Function FM4M120P02
Return ( Vazio() .Or. UPPER(Mv_Par02) == Replicate('Z',15) .Or. (ExistCpo('SB1') .And. Mv_Par02 >= Mv_Par01 .And. FValProAti(Mv_Par02)) )

Function FM4M120P03
Return ( Vazio() .Or. ExistCpo('SBM') )

Function FM4M120P04
Return ( Vazio() .Or. UPPER(Mv_Par04) == Replicate('Z',4) .Or. (ExistCpo('SBM') .And. Mv_Par04 >= Mv_Par03) )

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M120Val
@author Raphael Augustos Ferreira
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------

Function M4M120Prc()

Local oDlg
Local oCombo                  
Local cLine
Local cPerg := "TAB120"
Local lContinua  	//:= .T.
Local aPerg
Private oMainWnd 	:= GetMainWnd()
Private cProdInic 
Private cProdFina 
Private cGrupInic 
Private cGrupFina 
Private nAltePrec 
Private nTipoAlte 
Private nFormAlte 
Private nValoAlte 

aPerg := {;
{cPerg,"01",STR0035,STR0035,STR0035,"mv_ch1","C",15,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},; // "Produto Final      ?"
{cPerg,"02",STR0037,STR0037,STR0037,"mv_ch2","C",15,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},; // "Produto Final      ?"
{cPerg,"03",STR0038,STR0038,STR0038,"mv_ch3","C",04,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","SBM"},; // "Grupo Inicial      ?"
{cPerg,"04",STR0039,STR0039,STR0039,"mv_ch4","C",04,0,0,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","SBM"},; // "Grupo Final        ?" 
{cPerg,"05",STR0040,STR0040,STR0040,"mv_ch5","C",03,0,0,"G","","MV_PAR05","","","","","","","","","","","","","","","","","","","","","","","","","DA0"},; // "Tabela de Preço    ?"
{cPerg,"06",STR0041,STR0041,STR0041,"mv_ch6","N",01,0,1,"C","","mv_par06",STR0045,STR0045,STR0045,"","",STR0046,STR0046,STR0046,"","","","","","","","","","","","","","","","",""},; // "Tipo de Alteração  ?"
{cPerg,"07",STR0042,STR0042,STR0042,"mv_ch7","N",01,0,1,"C","","MV_PAR07",STR0047,STR0047,STR0047,"","",STR0048,STR0048,STR0048,"","","","","","","","","","","","","","","","",""},; // "Forma de Alteração ?"
{cPerg,"08",STR0043,STR0043,STR0043,"mv_ch8","N",15,2,0,"G","","MV_PAR08","","","","","","","","","","","","","","","","","","","","","","","","",""},; // "Numerário          ?"
{cPerg,"09",STR0044,STR0044,STR0044,"mv_ch9","N",01,0,1,"C","","MV_PAR09",STR0049,STR0049,STR0049,"","",STR0050,STR0050,STR0050,"","",STR0051,STR0051,STR0051,"","","","","","","","","","","",""}} // "Tipo de Calculo    ?"


CreateSX1(aPerg)

Pergunte(aPerg[1,1],.F.) 

DEFINE MSDIALOG oDlg FROM 107,99  TO 300,520 TITLE STR0023 Of oMainWnd PIXEL //"Alteração dos Preços de Venda"
   DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD

   @ 0,0 BITMAP oBmp RESNAME "LOGIN" Of oDlg SIZE 040,200 NOBORDER When .F. PIXEL

   @ 8 ,53 SAY "" of oDlg SIZE 80,9 PIXEL FONT oBold //""
   @ 15, 50 TO 17,230 Label '' Of oDlg PIXEL
   @ 20, 53 SAY STR0024 SIZE 160,200 Of oDlg PIXEL //"Esta rotina tem o objetivo alterar o preço dos itens da tabela de preço selecionada"

   @ 56,155 BUTTON STR0025 SIZE 35 ,10   FONT oDlg:oFont ACTION (lContinua := M4M120Val(),Iif(lContinua,oDlg:End(),Nil))  OF oDlg PIXEL  //"Confirma"
   @ 56,117 BUTTON STR0026 SIZE 35 ,10   FONT oDlg:oFont ACTION (lContinua := .F.,oDlg:End())  OF oDlg PIXEL  //"Cancela"
   @ 56,079 BUTTON STR0027 SIZE 35 ,10   FONT oDlg:oFont ACTION (Pergunte(aPerg[1,1],.T.))  OF oDlg PIXEL     //"Parâmetros"
	
ACTIVATE MSDIALOG oDlg CENTERED

If lContinua 
   Processa({|lEnd| M4M120Proc()})
EndIf

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} M4M120Val
@author Raphael Augustos Ferreira
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------

Function M4M120Val()

Local lRetorno := .T.

cProdInic := Mv_Par01
cProdFina := Mv_Par02
cGrupInic := Mv_Par03
cGrupFina := Mv_Par04
nAltePrec := Mv_Par05
nTipoAlte := Mv_Par06
nFormAlte := Mv_Par07
nValoAlte := Mv_Par08

If cProdInic > cProdFina
 	HELP(2,"PRCALT1",STR0028,STR0029) //"Produtos Invalidos","Produto Final deve ser igual ou maior que o Inicial."
 	lRetorno := .F.
EndIf

If cGrupInic > cGrupFina
  	HELP(2,"PRCALT2",STR0030,STR0031) //"Grupos Invalidos","Grupo Final deve ser igual ou maior que o Inicial."
 	lRetorno := .F.
EndIf

If nFormAlte == 1 .And. nTipoAlte == 2 .And. nValoAlte > 100
  	HELP(2,"PRCALT3",STR0032,STR0033) //"Relações Inválidas","Não se pode reduzir o valor de um produto mais que 100%"
 	lRetorno := .F.
EndIf

Return(lRetorno)


//-------------------------------------------------------------------
/*/{Protheus.doc} M4M120Val
@author Raphael Augustos Ferreira
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------

Function M4M120Proc()
Local aAreaAuxi := GetArea()
Local nSinal    := IIf(nTipoAlte == 1,1,-1)
Local nValor    := 0
Local cValoAlte := cValtoChar(nValoAlte)
Local cUltPrc   := ""
Local cOperator := Iif (MV_PAR06 ==1,"+","-")
Local oLogger   := Logger():New(STR0071)
Local nPrePad   := 0
Local cChave    := ""

DbSelectArea("DA1")
DbSetOrder(1)
dbSelectArea("SB1")
dbSetOrder(1)
ProcRegua(RecCount())

DbGoTop()
If !Empty(cProdInic)
	dbSeek(xFilial("SB1")+cProdInic)
EndIf

While SB1->(!Eof()) .And. xFilial("SB1") == SB1->B1_Filial .And.SB1->B1_CodProd >= cProdInic .And. SB1->B1_CodProd <= cProdFina 

	IncProc("Processando")

	If SB1->B1_CodGrp < cGrupInic .Or.;
		SB1->B1_CodGrp > cGrupFina
		SB1->(dbSkip())
		Loop
	EndIf	
	// Se o tipo de calculo for igual a Ult. Preço de compra não atualiza se o preço for menor ou igual a zero.
	If (MV_PAR09 == 1 .Or. MV_PAR09 == 2) .And. SB1->B1_UPRC <= 0
		If SB1->B1_UPRC <= 0
			oLogger:Put(STR0072,STR0073+Alltrim(SB1->B1_CODPROD)+STR0074)
		EndIf
		SB1->(dbSkip())
		Loop
	EndIf
	
	cUltPrc := cValtoChar(SB1->B1_UPRC)
	
	If MV_PAR05 $ "001/002/003"
		If MV_PAR05 == "001"
			If SB1->B1_PRV1 <= 0
				oLogger:Put(STR0072,STR0073+Alltrim(SB1->B1_CODPROD)+STR0075)
				SB1->(dbSkip())
				Loop
			EndIf
			nPrePad := cValToChar(SB1->B1_PRV1)
		ElseIf MV_PAR05 == "002"
			If SB1->B1_PRV2 <= 0
				oLogger:Put(STR0072,STR0073+Alltrim(SB1->B1_CODPROD)+STR0076)
				SB1->(dbSkip())
				Loop
			EndIf
			nPrePad := cValToChar(SB1->B1_PRV2)
		Else
			If SB1->B1_PRV3 <= 0
				oLogger:Put(STR0072,STR0073+Alltrim(SB1->B1_CODPROD)+STR0077)
				SB1->(dbSkip())
				Loop
			EndIf
			nPrePad := cValToChar(SB1->B1_PRV3)
		EndIf
		
		
		Do Case
			Case MV_PAR09 ==1 //Ultimo Preço de compra nao importa se é acréscimo ou decréscimo.
					nValor := SB1->B1_UPRC  
			Case MV_PAR09 ==2 // Ult.Preço de compra + Numerario (Valor|Percentual)
				If MV_PAR07 == 1 
					nValor := &(cUltPrc+ "*(1"+ cOperator+ cValoAlte + "/100)") 
				ElseIf MV_PAR07 == 2 
					nValor := &(cUltPrc + cOperator + cValoAlte) 
				EndIf
			Case MV_PAR09 ==3 // Preço da Tabela + Numerario (Valor|Percentual)
				If MV_PAR07 == 1 
					nValor := &(nPrePad+ "*(1"+ cOperator+ cValoAlte + "/100)") 
				ElseIf MV_PAR07 == 2 
					nValor := &(nPrePad + cOperator + cValoAlte)
				EndIf
		EndCase		
		If !(nValor < 0) 
			RecLock("SB1",.F.)
			&("SB1->B1_PRV" + SubStr(MV_PAR05,3,4)) := nValor
			SB1->(MsUnLock())
			oLogger:Put(STR0078,STR0073+Alltrim(SB1->B1_CODPROD)+STR0079)
		EndIf	
	ElseIf DA1->(DbSeek(xFilial("DA1")+MV_PAR05+SB1->B1_CODPROD))
		cChave := xFilial("DA1")+MV_PAR05+SB1->B1_CODPROD
		While DA1->(!EOF()) .And. cChave == xFilial("DA1")+DA1->(DA1_CODTAB+DA1_CODPROD)
			Do Case
				Case MV_PAR09 ==1 //Ultimo Preço de compra nao importa se é acréscimo ou decréscimo.
						nValor := SB1->B1_UPRC  
				Case MV_PAR09 ==2 // Ult.Preço de compra + Numerario (Valor|Percentual)
					If MV_PAR07 == 1 
						nValor := &(cUltPrc+ "*(1"+ cOperator+ cValoAlte + "/100)") 
					ElseIf MV_PAR07 == 2 
						nValor := &(cUltPrc + cOperator + cValoAlte) 
					EndIf
				Case MV_PAR09 == 3  // Tabela de preço e Numerario
					If MV_PAR07 == 1 
						nValor := &(cValtoChar(DA1->DA1_PRCVEN) +"*(1"+ cOperator + cValoAlte + "/100)")
					ElseIf MV_PAR07 == 2 
						nValor := &(cValtoChar(DA1->DA1_PRCVEN) + cOperator + cValoAlte)
					EndIf			
			EndCase		
			If !(nValor < 0)
				RecLock("DA1",.F.)
				DA1->DA1_PRCBAS := nValor
				DA1->DA1_PRCVEN := nValor	
				DA1->(MsUnLock())
				oLogger:Put(STR0078,STR0073+Alltrim(SB1->B1_CODPROD)+Iif(!Empty(DA1->DA1_ESTADO),STR0083+DA1->DA1_ESTADO,"")+;
				             Iif(DA1->DA1_QTDLOT != 999999.99,STR0084+cValToChar(DA1->DA1_QTDLOT),"")+STR0079)
			EndIf
			DA1->(dbSkip())
		EndDo
	EndIf
	
    nValor := 0
	SB1->(dbSkip())
EndDo
oLogger:Show()
RestArea(aAreaAuxi)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M120Busca

Faz a montagem da tela de buscas 

@author Guilherme Spadaccia
@since 15/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M120Busca()
Local cF3        := "SB1"
Local cCodProd   := Space(15)
Local cDescProd  := Space(100)
Local lCont      := .T.
Local lBusca     := .T.
Local oDlg

While lCont
	DEFINE MSDIALOG oDlg FROM  94,1 TO 275,460 TITLE STR0054 PIXEL //"Busca por Produto"
	
	@ 10,17 Say OemToAnsi(STR0062) SIZE 180,30 OF oDlg PIXEL
	
	@ 30,17 Say OemToAnsi(STR0055) SIZE 150,15 OF oDlg PIXEL
	@ 30,50 MSGET cCodProd Picture "@!" When .T. OF oDlg HASBUTTON F3 cF3 VALID Iif(!Empty(cCodProd),ExistCpo("SB1",cCodProd,1),.T.) PIXEL SIZE 75,9
	
	@ 50,17 Say OemToAnsi(STR0056) SIZE 150,15 OF oDlg PIXEL
	@ 50,50 MSGET cDescProd Picture "@!" When .T. OF oDlg PIXEL SIZE 175,9
	
	@ 75,117 BUTTON STR0057 SIZE 45 ,10 FONT oDlg:oFont ACTION (oDlg:End()) OF oDlg PIXEL //"Incluir"
	@ 75,180 BUTTON STR0058 SIZE 45 ,10 FONT oDlg:oFont ACTION (oDlg:End(), lCont := .F., lBusca := .F.) OF oDlg PIXEL //"Cancelar"
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	If lBusca
		BuscaPro(cCodProd, cDescProd)
	EndIf
End

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BuscaPro(cCodProd, cDescProd)

Faz a busca do produto na GetDados pelo código do produto ou descrição

@param cCodProd, String, código do produto
@param cDescProd, String, descrição do produto

@author Guilherme Spadaccia
@since 15/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function BuscaPro(cCodProd, cDescProd)
Local nPos       := 0
Local nI         := 0

Default cCodProd   := ""
Default cDescProd  := ""

If !Empty(cCodProd) .And. !Empty(cDescProd)
	Alert(STR0063)
Else
	If !Empty(cCodProd)
		//busca pelo código do produto
		nPos := aScan(oGetDados:aCols,{|x|x[2] == cCodProd})
	ElseIf !Empty(cDescProd)
		//busca pela descrição ou parte da descrição do produto
		//inicia a busca no proximo registro do atualmente posicionado
		For nI := oGetDados:nAt+1 To Len(oGetDados:aCols)
			If Alltrim(cDescProd) $ UPPER(Alltrim(oGetDados:aCols[nI][3]))
				nPos := nI
				Exit
			EndIf
		Next nI
		//caso após o posicionado nao encontre nenhum registro procura nos antecessores
		If nPos == 0
			For nI := 1 To oGetDados:nAt+1
				If Alltrim(cDescProd) $ UPPER(Alltrim(oGetDados:aCols[nI][3]))
					nPos := nI
					Exit
				EndIf
			Next nI
		EndIf
	EndIf
	
	//se algum registro foi encontrado posicione a GetDados e executa um refresh na tela
	If nPos > 0
		oGetDados:GoTo(nPos)
		oGetDados:Refresh()
	Else
		Help(2,STR0059,STR0060,STR0061)
	EndIf
EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuPrcTab

Tela para atualização dos valores da tabela de preco durante a cópia.

@author Guilherme Spadaccia
@since 15/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuPrcTab()
Local nPorc      := 0
Local nI         := 0
Local lAtu       := .T.

DEFINE MSDIALOG oDlg FROM  94,1 TO 280,400 TITLE OemToAnsi(STR0065) PIXEL //"Atualização dos Valores"

@ 10,17 Say OemToAnsi(STR0067) SIZE 180,120 OF oDlg PIXEL

@ 45,17 Say OemToAnsi(STR0066) SIZE 150,15 OF oDlg PIXEL
@ 45,80 MSGET nPorc Picture "@E 9999.99" When .T. OF oDlg HASBUTTON VALID VldReaj(nPorc) PIXEL SIZE 35,9

@ 75,77 BUTTON STR0068 SIZE 45 ,10 FONT oDlg:oFont ACTION (oDlg:End()) OF oDlg PIXEL //"Atualizar"
@ 75,140 BUTTON STR0026 SIZE 45 ,10 FONT oDlg:oFont ACTION (lAtu := .T., oDlg:End()) OF oDlg PIXEL //"Cancelar"

ACTIVATE MSDIALOG oDlg CENTERED

If lAtu .And. !Empty(nPorc)
	nPorc := nPorc / 100 + 1
	For nI := 1 To Len(oGetDados:aCols)
		oGetDados:aCols[nI][5] *= nPorc
	Next nI
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} VldReaj

Valida o percentual de reajuste

@Param nPorc, numérico, percentual de reajuste

@author Guilherme Spadaccia
@since 15/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VldReaj(nPorc)
Local lRet       := .T.

If nPorc < -100
	lRet := .F.
	Help(2,"Valor Invalido",STR0069,STR0070)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SmUpdComis

Atualiza campo "Comissão" de todos os produtos cuja comissão está zerada

@Param nComiss, numérico, percentual de comissão
@author Mateus Boiani
@since 23/09/2015
@version 1.0
/*/
//-------------------------------------------------------------------

Function SmUpdComis(nComiss)
Local aProds    := oGetDados:aCols
Local nX
Local lChange	  := .F.

For nX := 1 to Len(aProds)
	If Len(aProds[nX]) >= 12 .AND. EMPTY(aProds[nX][12])
		aProds[nX][12] := nComiss
		lChange := .T.
	EndIf
Next

If lChange
	oGetDados:Refresh() 
EndIf

Return .T.