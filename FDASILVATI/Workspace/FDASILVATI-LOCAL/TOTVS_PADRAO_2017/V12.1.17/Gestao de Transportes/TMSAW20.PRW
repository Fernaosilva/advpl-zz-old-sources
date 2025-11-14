#include "PROTHEUS.ch"

Static lTMSItCt := Iif(FindFunction("TmsUniNeg"),TmsUniNeg(),.F.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSAW20  ³ Autor ³ Nava                  ³ Data ³18.01.2001  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao dos ajustes da proposta comercial                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW20()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Comentario³ Estrutura do Array de Folders                                ³±±
±±³          ³ [1] -> Tipo "N" , Numero do Folder                           ³±±
±±³          ³ [2] -> Tipo "C" , Titulo do Folder                         	 ³±±
±±³          ³ [3] -> Tipo "A" , aColsRecno ( Recno() de cada aCols )       ³±±
±±³          ³ [4] -> Tipo "A  , aHeader   da GetDados do Folder       		 ³±±
±±³          ³ [5] -> Tipo "A" , aCols     da GetDados do Folder            ³±±
±±³          ³ [6] -> Tipo "C" , cLinhaOk  da GetDados do Folder            ³±±
±±³          ³ [7] -> Tipo "C" , cTudoOk   da GetDados do Folder            ³±±
±±³          ³ [8] -> Tipo "O" , oGetDados deste Folder                     ³±±
±±³          ³ [9] -> Tipo "A" , Campos que podem ser alterados             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW20(cAlias,nReg,nOpcx,lIniVar,lBrowse,aVisual)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea	   := GetArea()
Local cTopW20  := 'xFilial("DWI")'+'+"'+DW7->DW7_FILORI+DW7->DW7_NUMPRO+'"'
Local cBotW20  := 'xFilial("DWI")'+'+"'+DW7->DW7_FILORI+DW7->DW7_NUMPRO+'"'
Local aSavaFol := Iif( Type("aFolder") !="U",aClone(aFolder),	NIL)
Default nOpcx    := 0

If ValType(lIniVar) != "L"
	lIniVar := .T.
EndIf	

If ValType(lBrowse) != "L"
	lBrowse := .T.
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva as variaveis utilizadas na GetDados Anterior.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                               
SaveInter()

//-- Variaveis para filtro do BROWSE
Private cFiltro    := ''
Private bFiltraBrw := {}        
Private aIndex     := {}

Private cCadastro := "Ajustes da Proposta"
Private aRotina	:= MenuDef()
Private aFolder   := {}         

Default aVisual   := {}

If lBrowse
	cFiltro := "DWI_FILIAL == '" + xFilial("DWI")  + "' .And. "
	cFiltro += "DWI_FILORI == '" + DW7->DW7_FILORI + "' .And. "
	cFiltro += "DWI_NUMPRO == '" + DW7->DW7_NUMPRO + "'"

	CursorWait()
	bFiltraBrw := {|| FilBrowse("DWI",@aIndex,@cFiltro) }
	Eval(bFiltraBrw)
	CursorArrow()

	mBrowse( 6, 1, 22, 75, "DWI" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura os dados de entrada                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	EndFilBrw("DWI",aIndex)
	RestArea( aArea )
Else
	TMSAW20Mnt(cAlias,nReg,nOpcx,lIniVar,aVisual)
EndIf	

If !Empty(aSavaFol)
	aFolder := aClone(aSavaFol)
EndIf

RestInter()

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAW20Mnt ³ Autor ³ Nava               ³ Data ³ 18/01/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Manutencao do Ajuste da Proposta                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSAW20Mnt( ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Alias                                               ³±±
±±³          ³ExpC2 - Registro                                            ³±±
±±³          ³ExpC3 - Opcao Selecionada                                   ³±±
±±³          ³ExpL1 - Controla se as Variaveis utilizadas pelo Ajuste deve³±±
±±³          ³        rao ser inicializadas...                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSAW20                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSAW20Mnt(cAlias,nReg,nOpcx,lIniVar,aVisual)

Local aArea     := GetArea()
Local aInfo     := {}
Local aPosObj   := {}
Local aObjects  := {}
Local aSize     := MsAdvSize()
Local nOpcA     := nOpcx

Local aTitles   := {}
Local aPages    := {}
Local nGd1      := 0
Local nGd2      := 0
Local nGd3      := 0
Local nGd4      := 0
Local nLoop     := 0
Local oDlg , oEnchoice, aGetOld, aTelOld
Local lRet , lTudoOk  , nI 
Local lAjuFol   := .T.

//-- Componente Frete Peso Internacional
Local cCompFPI  := Padr(GetMv('MV_COMPFPI',,''),Len(DT3->DT3_CODPAS))
Local nPFrtPes  := 0
Local nPValAte  := 0
Local	nPFatPes  := 0
Local nPItCols  := 0 
Local nPValor   := 0
Local nPValAju  := 0
Local	nPInterv  := 0
Local	nPPerAju  := 0
Local nPeso     := 0
Local nPesoAnt  := 0               

Private nFolder := 1
Private nOpcao  := nOpcx
Private aGets   := {}
Private aTela   := {}
Private aHeader := {}
Private aCols   := {}
Private oFolder
Private aHeaderDWK    := {}
Private aDadosComp    := {}
Private aEst          := {}
Private nGravouUF     := 0
Private cProdOri      := CriaVar('DWI_CODPRO',.F.)
Private aColsDW2      := {}
Private aColsDWK      := IIf(Type("aColsDWK")=="U",{},aColsDWK)  

Default aVisual := {}

//-- Proposta digitada
If ValType(lIniVar) != "L"
	lIniVar := .T.
EndIf	

If lIniVar
	nOpcx := aRotina[nOpcx,4]
EndIf	

If nOpcx <> 2 
	//-- Controle da Proposta por mais de um usuario
	If !SoftLock("DW7")
		Return .F.	
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as posicoes da Getdados a partir do folder    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aObjects := { {  100, 60, .T., .T. },;
					{ 100, 100, .T., .T. } }

aInfo		:= { aSize[1], aSize[2], aSize[3], aSize[4], 5, 5 }

aPosObj	:= MsObjSize( aInfo, aObjects, .T. )

nGd1 := 2
nGd2 := 2
nGd3 := aPosObj[2,3]-aPosObj[2,1]-15
nGd4 := aPosObj[2,4]-aPosObj[2,2]-4

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Enchoice ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lIniVar
	DbSelectArea("SX3")
	DbSetOrder(1)
	MsSeek("DWI")
	While ( !Eof() .And. (SX3->X3_ARQUIVO == "DWI") )
		If	x3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
			//-- Campos do Internacional
			If DW7->DW7_TIPTRA != '4' .And. AllTrim(SX3->X3_CAMPO) $ 'DWI_PESO.DWI_PESOM3.DWI_METRO3.DWI_TRTIME'    
				dbSkip()
				Loop
			EndIf           
			Aadd(aVisual, SX3->X3_CAMPO)
			If	( SX3->X3_CONTEXT == "V"  .Or. Inclui )
				M->&(SX3->X3_CAMPO) := CriaVar(SX3->X3_CAMPO)
			Else
				M->&(SX3->X3_CAMPO) := DWI->(FieldGet(FieldPos(SX3->X3_CAMPO)))
			EndIf
		EndIf
		dbSelectArea("SX3")
		dbSkip()
	EndDo
EndIf      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Folder   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMSAW20Fol( nOpcx )

If Len(aFolder) == 0
   Help("",1,"TMSA01103") //Tabela Mae Nao Encontrada !!!
	Return(.F.)
EndIf

If !lIniVar .And. DW7->DW7_TIPTRA == '4' .And. !Empty(cCompFPI) 
	If (nPFrtPes := Ascan(aFolder, { | e | e[1] == cCompFPI })) > 0
		nPeso     := Max(M->DWI_PESO,M->DWI_PESOM3)
		aHeader   := AClone(aFolder[nPFrtPes][4])
		aCols     := AClone(aFolder[nPFrtPes][5])
		nPValAte  := GdFieldPos('DWJ_VALATE')
		nPFatPes  := GdFieldPos('DWJ_FATPES')
		nPValor   := GdFieldPos('DWJ_VALOR' )
		nPValAju  := GdFieldPos('DWJ_VALAJU')
		nPInterv  := GdFieldPos('DWJ_INTERV')
		nPPerAju  := GdFieldPos('DWJ_PERAJU')
		AEval(aCols, { | e | e[Len(aHeader)+1] := .T. })
		nPesoAnt  := aCols[1][nPValAte] 
		nPItCols  := 0
		For nI := 2 To Len(aCols)
			If nPeso >= nPesoAnt .And. nPeso <= aCols[nI,nPValAte]
				nPItCols := nI
				Exit
			EndIf
			nPesoAnt := aCols[nI,nPValAte]			
		Next nI
		If nPItCols > 0
			aCols[nPItCols,nPValAte] := nPeso
			aCols[nPItCols,nPFatPes] := nPeso
			If aCols[nPItCols,nPInterv] > 0
				aCols[nPItCols,nPValAju] := (nPeso * (aCols[nPItCols,nPValor] / aCols[nPItCols,nPInterv]))
				aCols[nPItCols,nPInterv] := 0
				aCols[nPItCols,nPPerAju] := (aCols[nPItCols,nPValAju] / aCols[nPItCols,nPValor]) * 100
			EndIf					
			aCols[nPItCols,Len(aHeader)+1] := .F.
			aFolder[nPFrtPes][5] := AClone(aCols)
			lAjuFol := .F.
		EndIf
	EndIf
EndIf						
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona Titles e Pages ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aeval( aFolder, { | aFolderLine | 	Aadd( aTitles, aFolderLine[2] ), Aadd( aPages,  "AHEADER" ) } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem da Tela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],00 To aSize[6],aSize[5] OF oMainWnd PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha Enchoice ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Len(aVisual) > 0
	oEnchoice := MsMGet():New( cAlias ,nReg, nOpcA, , , ,aVisual ,aPosObj[1],, 3,,,,,, .T. )
Else
	oEnchoice := MsMGet():New( cAlias ,nReg, nOpcA, , , , ,aPosObj[1],, 3,,,,,, .T. )
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha Folders  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oFolder := TFolder():New( aPosObj[2,1],aPosObj[2,2],aTitles,aPages, oDlg,,,,.T.,.F.,;
aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1])


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as GetDados na Ordem INVERSA de Apresentacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nLoop := Len( aFolder ) To 1 Step - 1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o campo "Item" da GetDados                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFolder := aFolder[nLoop][1]
	aHeader := aClone( aFolder[nLoop][4] )                 
	aEval(aFolder[nLoop][5], {|x| IIf( Empty(x[GdFieldPos('DWJ_ITEM')]), x[GdFieldPos('DWJ_ITEM')]:= StrZero(1, Len(DWJ->DWJ_ITEM)), .T.) })
	aCols   := aClone( aFolder[nLoop][5] )
	
	//  (              nT, nL, nB, nR, nOpc, cLinhaOk, cTudoOk, cIniCpos,lDeleta, aAlter, nFreeze,lEmpty,nMax,cFieldOk,cSuperDel,aTeclas,cDelOk,oWnd)
	aFolder[nLoop][8] := MSGetDados():New(	nGd1,nGd2,nGd3,nGd4,nOpcA,;
	aFolder[nLoop][6],aFolder[nLoop][7],"+DWJ_ITEM",nOpcA<>2,aFolder[nLoop][9],,,,,,,    ,;
	oFolder:aDialogs[nLoop]	)
	
	If lAjuFol
		Aeval( aCols, { |x|  IIf(nOpcx<>5, ;
		TMAW20AjuFol(aFolder[nLoop][8],nOpcx,cFolder) , .T.) } )
	EndIf		
	
	aFolder[nLoop][5] := aClone(aCols)
	aFolder[nLoop][8]:oBrowse:Refresh(.T.)
	If nLoop == 1
		aFolder[nLoop][8]:oBrowse:lDisablePaint := .F.
	Else
		aFolder[nLoop][8]:oBrowse:lDisablePaint := .T.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acerta OBRIGAT da MsGetDados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	TMSObgGetDados( aFolder[nLoop][8] )
	
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita o Trocador de Folder³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oFolder:bSetOption:={|nAtu| TMSA011Chg( nAtu, oFolder:nOption ) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama Localizador de Folder Ativo ³
//³ Desenha a EnchoiceBar             ³
//³ Ativa Obrigat da Enchoice         ³
//³ Ativa Obrigat das GetDados        ³
//³ Ativa Dialog  Principal           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ACTIVATE MSDIALOG oDlg ON INIT ( TMSAW20Loc( nOpcx, oFolder),;
											TMSAW20Bar( oDlg, { ||	lTudoOk := ( 	nOpcx != 2 .AND. ;
											Obrigatorio(aGets,aTela) .And.;
											TMSAW20Ok(oFolder:nOption) ), ;
											IIf( lTudoOk, oDlg:End(), Nil ) },;
											{|| oDlg:End() }, nOpcx ))
	
If ( lTudoOk )
		
	Begin Transaction
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a Gravacao            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CursorWait()
	TMSAW20Grv( nOpcx )
	CursorArrow()
	If ( __lSX8 )
		ConfirmSX8()
	EndIf
	EvalTrigger()
	
	End Transaction
		
Else  
	If ( __lSX8 )
		RollBackSX8()
	EndIf
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a integridade dos dados                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsUnLockAll()

//-- Desabilita as Teclas
TMAW20DesTec()

RestArea(aArea)
	
Return NIL
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAW20Grv ³ Autor ³ Nava               ³ Data ³ 18/01/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gravacao da Enchoice e das GetDados dos Folders             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW20Grv( nOpcx, cMasterAlias, cSlaveAlias,  ;           ³±±
±±³          ³             nSlaveOrder, cSlaveSeek, bSlaveFor,;           ³±±
±±³          ³             bSlaveWhile, bMasterRec, bSlaveRec  )          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1        - Opcao do aRotina                             ³±±
±±³          ³ExpC1        - Alias da Enchoice ( Pai )                    ³±±
±±³          ³ExpC2        - Alias da GetDados ( Filhos )                 ³±±
±±³          ³ExpN2        - Ordem para Pesquisa dos Filhos               ³±±
±±³          ³ExpC3        - Chave para Pesquisa dos Filhos               ³±±
±±³          ³ExpB1        - 'For' para Pesquisa dos Filhos               ³±±
±±³          ³ExpB2        - 'While' para Pesquisa dos Filhos             ³±±
±±³          ³ExpB3        - Gravacao de campos adicionais no Master      ³±±
±±³          ³ExpC4        - Gravacao de campos adicionais no Slave       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA011                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Comentario³- Efetua a gravacao de TUDO, Enchoice e Todas as GetDados   ³±±
±±³          ³- O campo cbSlaveRec eh uma String porem em FORMATO de      ³±±
±±³          ³  codeblock, porque o ultimo parametro eh o nome do campo   ³±±
±±³          ³  que vai armazenar o Numero do Folder.                     ³±±
±±³          ³  Exemplo : cbSlaveRec := "{ || DWJ->DWJ_CODPAS := '"       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function TMSAW20Grv(nOpcx, cMasterAlias, cSlaveAlias, nSlaveOrder, ;
cSlaveSeek, bSlaveFor, bSlaveWhile, bMasterRec, cbSlaveRec  )

Local aArea      	 := GetArea()
Local aAreaDWI     := DWI->(GetArea())
Local lRetorno   	 := .T.
Local nPosDesPas   := Ascan(aHeaderDWK, {|x| AllTrim(x[2]) == 'DWK_DESPAS'})
Local nPosCalPas   := Ascan(aHeaderDWK, {|x| AllTrim(x[2]) == 'DWK_CALPAS'})
Local nPosAplAju   := Ascan(aHeaderDWK, {|x| Alltrim(x[2]) == "DWK_APLAJU"})   
Local nPosValMin   := Ascan(aHeaderDWK, {|x| AllTrim(x[2]) == 'DWK_VLRMIN'})
Local nPosValExc   := Ascan(aHeaderDWK, {|x| AllTrim(x[2]) == 'DWK_VLREXC'})
Local nPosPerMin   := Ascan(aHeaderDWK, {|x| AllTrim(x[2]) == 'DWK_PERMIN'})
Local nPosPerExc   := Ascan(aHeaderDWK, {|x| AllTrim(x[2]) == 'DWK_PERAJU'})
Local nPos         := 0

Local nValor 		 := 0
Local nPercMin     := 0
Local nPercExc     := 0
Local nValMin      := 0
Local nValExc      := 0
Local aMsgErr      := {}
Local nSeek, nAt, nTipAju, nPerc
Local cDesc, cCdrOri, cCdrDes
Local aNoEmptyFields
Local ny,nx,nI
Local nLoop
Local cSeek          := ''
Local cPenden        := ''

Local cSeekDWK       := ""
Local cSeekDWJ       := ""

Default cMasterAlias :=	"DWI"
Default cSlaveAlias	:=	"DWJ"
Default nSlaveOrder	:=	Iif(lTMSItCt,2,1)
Default cSlaveSeek	:=	Iif(lTMSItCt,xFilial('DWJ') + M->DWI_FILORI + M->DWI_NUMPRO + M->DWI_CDRORI + M->DWI_CDRDES + M->DWI_CODPRO + M->DWI_CNEGCT + M->DWI_SERVIC ,;
									 xFilial('DWJ') + M->DWI_FILORI + M->DWI_NUMPRO + M->DWI_CDRORI + M->DWI_CDRDES + M->DWI_CODPRO + M->DWI_SERVIC)
Default bSlaveFor    := { || .T. }
Default bSlaveWhile	 := Iif(lTMSItCt,{|| DWJ->DWJ_FILIAL + DWJ->DWJ_FILORI + DWJ->DWJ_NUMPRO + DWJ->DWJ_CDRORI + DWJ->DWJ_CDRDES + DWJ->DWJ_CODPRO + DWJ->DWJ_CNEGCT + DWJ->DWJ_SERVIC} , ;
									 {|| DWJ->DWJ_FILIAL + DWJ->DWJ_FILORI + DWJ->DWJ_NUMPRO + DWJ->DWJ_CDRORI + DWJ->DWJ_CDRDES + DWJ->DWJ_CODPRO + DWJ->DWJ_SERVIC})
Default bMasterRec   := { || NIL }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos a serem gravados alem do ACOLS ( Slave )  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Default cbSlaveRec   := Iif(lTMSItCt, ;
									 "{ || " + ;
									 "DWJ->DWJ_FILORI := M->DWI_FILORI, " + ;
									 "DWJ->DWJ_NUMPRO := M->DWI_NUMPRO, DWJ->DWJ_CDRORI := M->DWI_CDRORI, " + ;
									 "DWJ->DWJ_CDRDES := M->DWI_CDRDES, " + ;
									 "DWJ->DWJ_CODPRO := M->DWI_CODPRO, " + ;
									 "DWJ->DWJ_CNEGCT := M->DWI_CNEGCT, " + ;
									 "DWJ->DWJ_SERVIC := M->DWI_SERVIC, " + ;
									 "DWJ->DWJ_CODPAS := '" ;
									 , ;
									 "{ || " + ;
									 "DWJ->DWJ_FILORI := M->DWI_FILORI, " + ;
									 "DWJ->DWJ_NUMPRO := M->DWI_NUMPRO, DWJ->DWJ_CDRORI := M->DWI_CDRORI, " + ;
									 "DWJ->DWJ_CDRDES := M->DWI_CDRDES, " + ;
									 "DWJ->DWJ_CODPRO := M->DWI_CODPRO, " + ;
									 "DWJ->DWJ_SERVIC := M->DWI_SERVIC, " + ;
									 "DWJ->DWJ_CODPAS := '")
									
If nOpcx <> 5 // Deleta
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao da Enchoice ( Master )³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock( cMasterAlias, nOpcx== 3 .Or. nOpcx==6)
	
	Aeval( DbStruct(), { |	aFieldName, nI | ;
									Iif((DW7->DW7_TIPTRA != '4' .And. aFieldName[1] $ 'DWI_PESO.DWI_PESOM3.DWI_METRO3.DWI_TRTIME'),;
									'',FieldPut( nI, ;
									Iif( 	'FILIAL' $ aFieldName[1],;
											xFilial( cMasterAlias ),;
           								M->&( aFieldName[1] ) ) ) )   } )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao Adicional da Enchoice se houver ( Master )³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Eval( bMasterRec )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do Complemento do Ajuste de Frete                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to Len(aColsDWK)

		DT3->(dbSetOrder(2))
		DT3->(MsSeek( xFilial( "DT3" ) + AllTrim(aColsDWK[nX][nPosDesPas]) ) )					    					
		cFolder := DT3->DT3_CODPAS
		 
		If !aColsDWK[nX][Len(aColsDWK[nX])] // Nao grava o Item se estiver deletado		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ So grava DVO se o campo DWK_CALPAS (Calcula Pasta) for igual a "Sim"  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aColsDWK[nX][nPosCalPas] == '1'

				//-- Faz a Copia do Complemento do Ajuste Principal para as Regioes Destino dos Estados Escolhidos
				If nGravouUF <> 0
					DTK->( DbSetOrder(1) )
					DTK->( MsSeek( xFilial("DTK") + M->DWI_TABFRE + M->DWI_TIPTAB + M->DWI_CDRORI + M->DWI_CDRDES + M->DWI_CODPRO + cFolder ) )
					nValMin := DTK->DTK_VALMIN
	            nValExc := DTK->DTK_VALOR
					nTipAju := aColsDWK[nX][nPosAplAju]					
					If nTipAju == '1' //se aplica ajuste por valor
						If Empty(nValMin) .And. Empty(nValExc)          
	     				   cCdrOri := M->DWI_CDRORI
	     				   cCdrDes := M->DWI_CDRDES
							If TmsTabela( aMsgErr, M->DWI_TABFRE,  M->DWI_TIPTAB, , @cCdrOri, @cCdrDes , , , M->DWI_CODPRO, M->DWI_SERVIC, M->DWI_TABTAR, DT3->DT3_TAXA, cFolder, DT3->DT3_PSQTXA, , , , , , , Iif(lTMSItCt,M->DWI_CNEGCT,"") )
								DTK->( MsSeek( xFilial("DTK") + M->DWI_TABFRE + M->DWI_TIPTAB + cCdrOri + cCdrDes + M->DWI_CODPRO + cFolder ) )
								nValMin := DTK->DTK_VALMIN
				            nValExc := DTK->DTK_VALOR
	                  EndIf
						EndIf
	               					
						nPercMin := (aColsDWK[nX][nPosValMin]/nValMin) * 100 //-- Calcular o Percentual Minimo
						nPercExc := (aColsDWK[nX][nPosValExc]/nValExc) * 100 //-- Calcular o Percentual Excedente
						aColsDWK[nX][nPosPerMin] := nPercMin
						aColsDWK[nX][nPosPerExc] := nPercExc
					EndIf                
				EndIf

				cSeekDWK := Iif(lTMSItCt,xFilial("DWK")+M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_CNEGCT+M->DWI_SERVIC+cFolder, ;
										 xFilial("DWK")+M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_SERVIC+cFolder)

				DWK->(dbSetOrder(Iif(lTMSItCt,2,1)))
				If DWK->(MsSeek(cSeekDWK))
					RecLock("DWK",.F.)
				Else
					RecLock("DWK",.T.)
				EndIf
				For nY:= 1 to Len(aHeaderDWK)
					If aHeaderDWK[nY][10] # "V"
						DWK->(FieldPut(FieldPos(Trim(aHeaderDWK[nY][2])),aColsDWK[nX][nY]))
					EndIf
				Next nY
				DWK->DWK_FILIAL := xFilial("DWK")
				DWK->DWK_FILORI := M->DWI_FILORI
				DWK->DWK_NUMPRO := M->DWI_NUMPRO
				DWK->DWK_CDRORI := M->DWI_CDRORI
				DWK->DWK_CDRDES := M->DWI_CDRDES
				DWK->DWK_CODPAS := Posicione( "DT3", 2, xFilial("DT3")+aColsDWK[nX,nPosDesPas], "DT3_CODPAS" )
				If lTMSItCt
					DWK->DWK_CNEGCT := M->DWI_CNEGCT
				EndIf
				DWK->DWK_SERVIC := M->DWI_SERVIC
				DWK->DWK_CODPRO := M->DWI_CODPRO
				MsUnLock()
			EndIf
		ElseIf nOpcx == 4 //Se for alteracao e a Linha do aCols estiver deletada
			cSeekDWK := Iif(lTMSItCt,xFilial("DWK")+M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_CNEGCT+M->DWI_SERVIC+cFolder, ;
									 xFilial("DWK")+M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_SERVIC+cFolder)

			DWK->(dbSetOrder(Iif(lTMSItCt,2,1)))
 			If DWK->(MsSeek(cSeekDWK))
				RecLock("DWK",.F.)
				dbDelete()
				MsUnLock()
			EndIf			
		EndIf	
	Next nX
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿              
	//³Gravacao das Getdados ( Slave )³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nLoop := 1 TO Len( aFolder )
		cFolder := aFolder[nLoop][1]
		aHeader := aFolder[nLoop][4]
		aCols   := aFolder[nLoop][5]
		bRecFields := &(cbSlaveRec + cFolder + "' }")
		aNoEmptyFields := {'DWJ_VALATE'}
		n := 1
		If nGravouUF <> 0  // Vai Fazer a Copia dos Ajustes para a Regiao Destino dos Estados Escolhidos
			//-- Verificar o Tipo do Ajuste Aplicado
			cDesc   := aFolder[nLoop][2]
			nAt     := AT("&", cDesc)
			cDesc	  := Substr(cDesc,1,nAt-1)+Substr(cDesc,nAt+1)
			nSeek   := Ascan( aColsDWK, {|x| AllTrim(x[nPosDesPas]) == AllTrim(cDesc) })
			If nSeek > 0
				nTipAju := aColsDWK[nSeek][nPosAplAju]
			EndIf
		EndIf
		
		For nX := 1 to Len(aCols)
			If !aCols[nX][Len(aCols[nX])]
				//-- Nas copias do Ajuste Principal para as Regioes Destino dos Estados Escolhidos,
				//-- Se o Ajuste do Componente for aplicado por VALOR, o Percentual do Ajuste devera ser Calculado ...
				//-- Para Tanto, pegar o Valor do Componente Informado no Ajuste Principal e Dividir pelo
				//-- Valor do Componente Informado na Tabela Mae ...                  
				cCdrOri := M->DWI_CDRORI
				cCdrDes := M->DWI_CDRDES												
				If nGravouUF <> 0 .And. nTipAju == '1' // Se Aplica Ajuste por 'Valor'										
					//-- Posiciona na Tabela Mae, para verificar se foi informada Tabela de Tarifa
					DT0->(dbSetOrder(1))
					DT0->( MsSeek(cChave:=xFilial('DT0')+M->DWI_TABFRE+M->DWI_TIPTAB+M->DWI_CDRORI+M->DWI_CDRDES+cProdOri ))
					
					//-- Se existir o Item Gravado no DT1, pega o Valor do campo D1_VALOR, caso contrario,
					//-- verifica se existe Tarifacao, e pega o Valor do campo DG_VALOR.
					nValor := 0
					DT1->(dbSetOrder(1))
					If DT1->(MsSeek(xFilial("DT1") + M->DWI_TABFRE + M->DWI_TIPTAB +M->DWI_CDRORI + ;
						M->DWI_CDRDES+cProdOri+cFolder+aCols[nX][1]))
						nValor := DT1->DT1_VALOR
					Else
						DTG->(dbSetOrder(1))
						DTG->(MsSeek(xFilial("DTG") + M->DWI_TABFRE + M->DWI_TIPTAB+ DT0->DT0_TABTAR+cFolder+aCols[nX][1]))
						nValor := DTG->DTG_VALOR
					EndIf
					
					If Empty(nValor)           
						DT3->(dbSetOrder(1))
						DT3->(MsSeek( xFilial( "DT3" ) + cFolder ) )
                  cTabTar := DT0->DT0_TABTAR 
			     		If TmsTabela( aMsgErr, M->DWI_TABFRE,  M->DWI_TIPTAB, , @cCdrOri, @cCdrDes , , , M->DWI_CODPRO, M->DWI_SERVIC, @cTabTar, DT3->DT3_TAXA, cFolder, DT3->DT3_PSQTXA, , , , , , , Iif(lTMSItCt,M->DWI_CNEGCT,"") )
							dbSelectArea('DT1')
							dbSetOrder(1)
							If DT1->(MsSeek(xFilial("DT1") + M->DWI_TABFRE + M->DWI_TIPTAB + cCdrOri + ;
								cCdrDes+cProdOri+cFolder+aCols[nX][1]))				
								nValor  :=  DT1->DT1_VALOR								
							Else               
								dbSelectArea('DTG')							
								dbSetOrder(1)
								DTG->(MsSeek(xFilial("DTG") + M->DWI_TABFRE + M->DWI_TIPTAB+ cTabTar+cFolder+aCols[nX][1]))								
								nValor  :=  DTG->DTG_VALOR																								
                     EndIf							                     
						EndIf	                     					
						If Empty(nValor)
							Loop
						EndIf		
					EndIf
               					
					nPerc := (GdFieldGet('DWJ_VALAJU',nX)/nValor) * 100 // Calcula o Percentual
					GdFieldPut('DWJ_PERAJU',nPerc,nX)

				EndIf

				cSeekDWJ := Iif(lTMSItCt,xFilial("DWJ")+M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_CNEGCT+M->DWI_SERVIC+cFolder+aCols[nX][1], ;
										 xFilial("DWJ")+M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_SERVIC+cFolder+aCols[nX][1])
				
				DWJ->(dbSetOrder(Iif(lTMSItCt,2,1)))
				If DWJ->(MsSeek(cSeekDWJ))
					RecLock("DWJ",.F.)
				Else
					RecLock("DWJ",.T.)
				EndIf
				For nY:= 1 to Len(aHeader)
					If aHeader[nY][10] # "V"
						DWJ->(FieldPut(FieldPos(Trim(aHeader[nY][2])),aCols[nX][nY]))
					EndIf
				Next nY
				
				DWJ->DWJ_FILIAL := xFilial("DWJ")
				Eval( bRecFields )
 				nSeek:= Ascan(aDadosComp,{|x| x[1] == DWJ->DWJ_CODPAS } )
				//-- Ajuste da Tabela Principal
				If nSeek > 0 .And. nGravouUF == 0
					DWJ->DWJ_RGOTAB := aDadosComp[nSeek][2][1] // Regiao Origem da Tabela Mae
					DWJ->DWJ_RGDTAB := aDadosComp[nSeek][2][2] // Regiao Destino da Tabela Mae					
					DWJ->DWJ_PRDTAB := aDadosComp[nSeek][2][3] // Produto da Tabela Mae
		
				//-- Copia do Ajuste Principal para as Regioes Destino dos Estados Escolhidos
				ElseIf nGravouUF <> 0                                               
					DWJ->DWJ_RGOTAB := cCdrOri  // Regiao Origem da Tabela Mae				
					DWJ->DWJ_RGDTAB := cCdrDes  // Regiao Destino da Tabela Mae
					DWJ->DWJ_PRDTAB := cProdOri // Produto da Tabela Mae
				EndIf
				MsUnLock()
				
			ElseIf nOpcx == 4 //-- Se For Alteracao e a Linha estiver deletada
				cSeekDWJ := Iif(lTMSItCt,xFilial("DWJ")+M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_CNEGCT+M->DWI_SERVIC+cFolder+aCols[nX][1], ;
										 xFilial("DWJ")+M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_SERVIC+cFolder+aCols[nX][1])
				
				DWJ->(dbSetOrder(Iif(lTMSItCt,2,1)))
				If DWJ->(MsSeek(xFilial("DWJ")+M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+;
					M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_SERVIC+cFolder+aCols[nX][1]))
					RecLock("DWJ",.F.)
					dbDelete()
					MsUnLock()
				EndIf
			EndIf
		Next nX
		
	Next nLoop
	
	//-- Atualiza proposta com status pendente
	cPenden := E_MsMM(DW7->DW7_CODPEN,80)
	cPenden := "Manutenção realizada na proposta" + CRLF
	RecLock("DW7",.F.)
	DW7->DW7_STATUS := "1" //-- Pendente
	MsUnLock()
	MSMM( &( "DW7_CODPEN" ), TamSx3( "DW7_PENDEN" )[ 1 ],, cPenden, 1,,, 'DW7', "DW7_CODPEN" )
	
ELSE
	
	RecLock( cMasterAlias, .F.)
	DbDelete()
	MsUnLock()
	
	( cSlaveAlias )->( DbSetOrder( nSlaveOrder ) )
	( cSlaveAlias )->( MsSeek( cSlaveSeek	) )
	( cSlaveAlias )->( DbEval( { ||	RecLock( cSlaveAlias, .F. ), DbDelete(), MsUnlock() },bSlaveFor, ;
							{ || 	!Eof() .AND. Eval( bSlaveWhile ) = cSlaveSeeK } ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Excluir o Complemento do Ajuste de Frete                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSeekDWK := Iif(lTMSItCt,xFilial("DWK")+M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_CNEGCT+M->DWI_SERVIC, ;
							 xFilial("DWK")+M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_SERVIC)

	DWK->(dbSetOrder(Iif(lTMSItCt,2,1)))
	If DWK->( MsSeek( xFilial( "DWK" )+M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_SERVIC ) )
		DWK->( DbEval( { ||	RecLock( "DWK", .F. ), DbDelete(), MsUnlock() },, ;
					{ || DWK_FILIAL+DWK_FILORI+DWK_NUMPRO+DWK_CDRORI+DWK_CDRDES+DWK_CODPRO+Iif(lTMSItCt,DWK_CNEGCT,"")+DWK_SERVIC == ;
					cSeekDWK } ) )		
	EndIf
	
EndIf

MsUnLockAll()
RestArea( aArea )
RestArea(aAreaDWI)

Return NIL
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAW20Ok  ³ Autor ³ Nava               ³ Data ³ 18/01/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida Tudo antes da Gravacao                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSAW20Ok(ExpN1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1  - Folder Atual                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSAW20                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Comentario³Valida Folder a Folder comecando pelo atual                 ³±±
±±³          ³Checa se existe PELO MENOS UM Folder preenchido             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSAW20Ok( nSourceFolder )
Local lReturn    := .F.
Local aSavHead   := aClone(aHeader)
Local aSavCols   := aClone(aCols)
Local aSavFold   := {}
Local nSavN      := n
Local nLoop      := 0
Local lEmpty     := .F.
Local lOk        := .F.
Local nSavFolder := nFolder

aFolder[oFolder:nOption][5] := Aclone(aCols)
aSavFold := aClone(aFolder)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe algum campo obrigatorio em Branco ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aeval( aFolder[nSourceFolder][8]:aPosCol, { |aPosCol| 	If ( !lEmpty .AND. ;
															Empty( aCols[1][aPosCol[2]] ), ;
															lEmpty := .T.	, NIL ) } )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se estah vazio e nao sofreu modificacao deleta³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lEmpty .AND. ! aFolder[nSourceFolder][8]:lChgField
	aCols[1][Len(aHeader)+1] := .T.
EndIf

lEmpty := .T.

If  aFolder[nSourceFolder][8]:TudoOk()
	
	aFolder := AClone(aSavFold)
	aFolder[nSourceFolder][4] 	:= aClone( aHeader )
	aFolder[nSourceFolder][5] 	:= aClone( aCols )
	n := Max(aFolder[nSourceFolder][8]:oBrowse:nAt,1)
	
	lEmpty  := Iif( lEmpty, Ascan( aCols, { |e| e[Len(e)] == .F. } ) = 0, lEmpty )
	
	lReturn := .T.
	
	For nLoop := 1 TO Len( aFolder )
		
		If nLoop == nSourceFolder
			Loop
		EndIf
		aHeader := aClone( aFolder[nLoop][4] )
		aCols   := aClone( aFolder[nLoop][5] )
		n       := Max(aFolder[nLoop][8]:oBrowse:nAt,1)
		nFolder := nLoop
		lOK     :=.F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe algum campo obrigatorio em Branco ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aeval( aFolder[nLoop][8]:aPosCol, { |aPosCol| 	If ( Empty( aCols[1][aPosCol[2]] ), ;
														lOK := .T.	, NIL ) } )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se esta vazio e nao sofreu modificacao deleta ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lOK .AND. ! aFolder[nLoop][8]:lChgField
			aCols[1][Len(aHeader)+1] := .T.
		EndIf
		
		lOK := .F.
		
		If ( aFolder[nLoop][8]:TudoOk() )
			aFolder := AClone(aSavFold)
			lEmpty  := Iif( lEmpty, Ascan( aCols, { |e| e[Len(e)] == .F. }  ) = 0, lEmpty )
		Else
			aFolder := AClone(aSavFold)
			lReturn := .F.
			Exit
		EndIf
		
	Next nLoop
	
EndIf

If lReturn .AND. lEmpty
	Help(" ",1,"TMSA01006") //"Todas as 'Pastas' estao vazias !!"
	lReturn := .F.
EndIf

aFolder := AClone(aSavFold)
aHeader := aClone(aSavHead)
aCols   := aClone(aSavCols)
N       := nSavN
nFolder := nSavFolder

Return( lReturn )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAW20Bar ³ Autor ³ Nava               ³ Data ³ 18/01/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Enchoice bar especifica                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSAW20Bar(ExpO1,ExpB1,ExpB2,ExpN1)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpB1  - Dialog do Window                                   ³±±
±±³          ³ExpB2  - Evento Ok                                          ³±±
±±³          ³ExpB3  - Evento Cancel                                      ³±±
±±³          ³ExpN1  - Opcao da Mbrowse                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Objeto EnchoiceBar                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSAW20                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function TMSAW20Bar( oDlg, bOk, bCancel, nOpcx )

Local aButtons 	:= {}
Local bSavKeyF4	:= SetKey(VK_F4,Nil)
Local bSavKeyF5 	:= SetKey(VK_F5,Nil)
Local bSavKeyF6 	:= SetKey(VK_F6,Nil)
Local bSavKeyF7 	:= SetKey(VK_F7,Nil)
Local bSavKeyF8 	:= SetKey(VK_F8,Nil)
Local bSavKeyF9 	:= SetKey(VK_F9,Nil)
Local bSavKeyF10 	:= SetKey(VK_F10,Nil)
Local nCntFor     := 0
Local aSomaButtons := {}

//-- Nao mostra os Botoes da Enchoice na Exclusao
If nOpcx <> 5                                                                       
	bSavKeyF4   := SetKey( VK_F4 , { || TMSA011Obs() } )
	Aadd(aButtons,	{'PLNPROP',{|| TMSA011Obs() }, 'Observacoes do Componente'  + " - <F4>" })	
	
	bSavKeyF5   := SetKey( VK_F5 , { || TMSAW20Min(nOpcx) } )
	Aadd( aButtons, { "PRECO", { || TMSAW20Min( nOpcx ) }, "Complemento do Ajuste de Frete" + " - <F5>"} )
	If nOpcao <> 3
		Aadd(aButtons  , {'BMPORD',  {|| TMAW20Vis()}   , 'Tabela de Frete - <F9> '})
	EndIf      
EndIf

Return ( EnchoiceBar( oDlg, bOK, bCancel,, aButtons ) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAW20Loc ³ Autor ³ Nava               ³ Data ³ 18/01/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Localizador de Folder Preenchido                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSA011Loc(ExpN1,ExpO1,ExpL1)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1  - Dialog do Window                                   ³±±
±±³          ³ExpO1  - Objeto Folder                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Comentario³  - Na Inclusao deleta TODOS os folders menos o 1           ³±±
±±³          ³  - Caso contrario Localiza o primeiro folder preenchido    ³±±
±±³          ³  - Se o Folder 1 nao estiver preenchido :                  ³±±
±±³          ³  - Deleta o Folder 1      							      		  ³±±
±±³          ³  - Forca Troca do Folder para o Primeiro Preenchido        ³±±
±±³          ³  - Troca Folder dentro do objeto Folder      			     ³±±
±±³          ³  - Refresh para refletir a mudanca no Objeto Folder        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function TMSAW20Loc( nOpcx, oFolder)

Local nI
Local nJ
Local nFirstFolderOk := 0
Local lEmpty

For nI := 1 TO Len( aFolder )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Candidato a delecao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If Len( aFolder[nI][5] ) == 1
		lEmpty := .F.
		
		For nJ := 1 TO Len( aFolder[nI][8]:aPosCol ) // Valida Obrigat
			If !lEmpty .AND. Empty( aFolder[nI][5][1][aFolder[nI][8]:aPosCol[nJ, 2]] )
				lEmpty := .T.
				Exit
			EndIf
		Next nJ
		
		If lEmpty
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Deleta porque a FillGetDados colocou para Inclusao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			aFolder[nI][5][1][Len( aFolder[nI][4] ) + 1] := .T.
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se nao eh o Folder 1 e ainda nao Localizou nenhum ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
		ElseIf nFirstFolderOk == 0
			nFirstFolderOk := nI
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se tem mais de uma linha e nao eh o Folder 1 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	ElseIf nFirstFolderOk == 0
		nFirstFolderOk := nI
	EndIf
	
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita apenas o 1o.  Folder    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Aeval( aFolder, { |aFold| 	aFold[8]:oBrowse:lDisablePaint := .F. } )

aFolder[1][8]:oBrowse:lDisablePaint := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Primeiro Folder Preenchido nao eh o 1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nFirstFolderOk > 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o Folder 1 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aCols[1][Len(aHeader)+ 1] := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Forca Troca do Folder para o primeiro preenchido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	TMSA011Chg( nFirstFolderOk, 1 )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Troca o Folder no Objeto Folder ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	oFolder:nOption := nFirstFolderOk
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dah um Refresh para efetivar a mudanca ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	oFolder:Refresh()
	
Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Padrao - Folder 1 estah preenchido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aFolder[1][8]:oBrowse:Refresh(.T.)
	
EndIf

Return NIL
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAW20Fol ³ Autor ³ Nava               ³ Data ³ 18/01/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega todos os Folder no aFolder                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSAW20Fol(nOpcx)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1      - Opcao Selecionada                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function TMSAW20Fol(nOpcx)

Local nPosValor,nSeek,nPosValAju,nPosPerAju
Local aBacCols,aHTmp,aArea,aBacNoFields,aAlter
Local cChave,cCampo,cCdrOri,cCdrDes,cCdrOTab,cCdrDTab,cCodPro,cDescComp  
Local cTabTar    := ''
Local nPosCalPas := Ascan(aHeaderDWK, {|x| Alltrim(x[2]) == "DWK_CALPAS"})
Local nPosDesPas := Ascan(aHeaderDWK, {|x| Alltrim(x[2]) == "DWK_DESPAS"})
Local cSeekDVE  := ''
Local aRegiao   := {}
Local aAreaDT0  := DT0->(GetArea())
Local aAreaDWJ  := DWJ->(GetArea())
Local aAreaDT1  := DT1->(GetArea())
Local lTaxa     := .F.
Local cSeekKey  := xFilial("DWJ")+M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+Iif(lTMSItCt,M->DWI_CNEGCT,"")+M->DWI_SERVIC
Local aNoFields := {"DWJ_FILORI","DWJ_NUMPRO","DWJ_CDRORI","DWJ_CDRDES","DWJ_CODPAS"}
Local cLinhaOk  := "TMSAW20LinOk"
Local cTudoOk   := "TMSAW20LinOk"
Local aMsgErr   := {}
Local lAchou    := .F.
Local nAster    := 0
Local cSeekDWK  := ""
Local nCntFor
Local cSeekDWJ  := ""

aDadosComp := {}

aAlter  := {"DWJ_VALATE","DWJ_VALOR","DWJ_FATPES","DWJ_INTERV", "DWJ_VALAJU", "DWJ_PERAJU"}
aFolder := {}

DVE->( DbSetOrder( 1 ) )
DVE->( MsSeek( cSeekDVE := xFilial("DVE") + M->DWI_TABFRE + M->DWI_TIPTAB ) )

Do While DVE->( !Eof() .And. DVE_FILIAL + DVE_TABFRE + DVE_TIPTAB == cSeekDVE )
	
	aHeader := {}
	aCols   := {}
	cCdrOTab:=''
	cCdrDTab:=''
	aBacNoFields := Aclone(aNoFields)
	
	DT3->(dbSetOrder(1))
	DT3->(MsSeek( xFilial( "DT3" ) + DVE->DVE_CODPAS ) )
	
	If DT3->DT3_FAIXA <> StrZero(1, Len(DT3->DT3_TIPFAI))
		AAdd(aBacNoFields,'DWJ_FATPES')
	EndIf                     

   cDescComp := AllTrim(DT3->DT3_DESCRI)
	
	// Monta aHeader (DWJ)
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DWJ"))
	While SX3->( !Eof() .And. SX3->X3_ARQUIVO=="DWJ" )
		If ( X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
			If Ascan( aBacNoFields, Alltrim( SX3->X3_CAMPO ) ) <> 0
				SX3->(dbSkip())
				Loop
			EndIf
			Aadd(aHeader,{ AllTrim(SX3->X3_TITULO),;
			SX3->X3_CAMPO,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_ARQUIVO,;
			SX3->X3_CONTEXT } )
		EndIf
		SX3->(DbSkip())
	EndDo                                                                    
	
	//-- Se for Inclusao ou Alteracao de Ajuste procura a Tabela Mae (DT0) para carregar o aCols
	//-- do Ajuste com os Itens da Tabela Mae (DT1)
	
	//-- Se for Exclusao, o acols sera montado somente com os Itens gravados no DWJ
   //-- da Origem / Destino Informados ( Nao Chama a funcao TMSTabela() )
	
	//-- Se for Visualizacao, o acols sera montado com os Itens gravados no DWJ.
   //-- Se Nao Encontrar os valores para a Origem/Destino informados, chama a TMSTabela().	 	
				
	//-- Se for Alteracao, o acols ja' esta' montado com os da Tabela Mae (DT1 ou DTG).
	//-- Sendo assim, procurar na Tabela de Ajuste (DWJ) o Item do aCols e atualizar os
	//-- valores de acordo com o que foi gravado no DWJ. Se Nao Encontrar os valores para
	//-- a Origem/Destino informados, chama a TMSTabela().		
	
	If nOpcx == 3
		DT0->(dbSetOrder(1))
		DT1->(dbSetOrder(1))
		DTG->(dbSetOrder(1))
		cChave  := M->DWI_TABFRE+M->DWI_TIPTAB+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO
		DT0->(MsSeek(xFilial("DT0")+cChave))
		
		cTabTar := DT0->DT0_TABTAR
		 		
		//-- Se Nao Encontrou o Componente na Tabela Mae, procura nas Regioes Superiores.
		//-- Isto porque, existem componentes que, ao inves, de serem Cadastrados para todas
		//-- as Regioes, sao cadastrados apenas para a "Regiao Pai".Sao chamadas de Taxas Estaduais.
		lTaxa   := .F.  
		nAster  := 0
      cCdrOri := M->DWI_CDRORI
      cCdrDes := M->DWI_CDRDES
      cCodPro := M->DWI_CODPRO		
		If !DTG->(MsSeek(xFilial("DTG")+M->DWI_TABFRE+M->DWI_TIPTAB+cTabTar+DVE->DVE_CODPAS)) .And. ;
			!DT1->(MsSeek(xFilial("DT1")+cChave+DVE->DVE_CODPAS))
			If TmsTabela( aMsgErr, M->DWI_TABFRE, M->DWI_TIPTAB,, @cCdrOri, @cCdrDes , , , @cCodPro, M->DWI_SERVIC, @cTabTar, DT3->DT3_TAXA, DVE->DVE_CODPAS, DT3->DT3_PSQTXA, , , , , , , Iif(lTMSItCt,M->DWI_CNEGCT,"") )
			   lTaxa    := .T.
			   nAster   := 1
				cSeekKey :=	M->DWI_TABFRE+M->DWI_TIPTAB+cCdrOri+cCdrDes+cCodPro
				AADD(aDadosComp, {DVE->DVE_CODPAS, {cCdrOri, cCdrDes, cCodPro} })
			EndIf
			If !Empty( aMsgErr )
				TmsMsgErr( aMsgErr )
				DVE->( dbSkip() )
				Loop
			EndIf
		Else                                                                                		
			cSeekKey := cChave 
  			AADD(aDadosComp, {DVE->DVE_CODPAS, {M->DWI_CDRORI, M->DWI_CDRDES, M->DWI_CODPRO} })
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega o aCols do Ajuste com os Itens da Tabela Mae (DT1)                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DT1->(dbSetOrder(1))
		If DT1->(MsSeek(xFilial("DT1")+cSeekKey+DVE->DVE_CODPAS))
			aHTmp   	 	   := Aclone(aHeader)
			aCols          := {}
			nPosValor      := Ascan(aHeader, {|x| AllTrim(x[2]) == 'DWJ_VALOR' })
			nPosValAju     := Ascan(aHeader, {|x| AllTrim(x[2]) == 'DWJ_VALAJU'})
			nPosPerAju     := Ascan(aHeader, {|x| Alltrim(x[2]) == "DWJ_PERAJU"})
			While !DT1->(Eof()) .And. DT1->(DT1_FILIAL+DT1_TABFRE+DT1_TIPTAB+DT1_CDRORI+DT1_CDRDES+DT1_CODPRO+DT1_CODPAS) == xFilial("DT1")+cSeekKey+DVE->DVE_CODPAS
				Aadd(aCols,Array(Len(aHTmp)+1))
				For nCntFor := 1 To Len(aHTmp)
					cCampo := StrTran(aHTmp[nCntFor,2],"DWJ",PrefixoCpo("DT1"))
					If DT1->(FieldPos(cCampo))> 0
						aHTmp[nCntFor,2] := cCampo
						If	aHTmp[nCntFor,10] != "V"
							aCols[Len(aCols),nCntFor]:= DT1->(FieldGet(FieldPos(aHTmp[nCntFor,2])))
						Else
							aCols[Len(aCols),nCntFor]:= CriaVar(aHTmp[nCntFor,2])
						EndIf
					Else                                           
						aCols[Len(aCols),nCntFor]   := CriaVar(aHTmp[nCntFor,2])
					EndIf
				Next nCntFor
				If nPosValor > 0
					aCols[Len(aCols)][nPosValor]   := DT1->DT1_VALOR
				EndIf
				If nPosPerAju > 0
					aCols[Len(aCols)][nPosPerAju]  := IIf( Empty( aCols[Len(aCols)][nPosPerAju]) , 100, aCols[Len(aCols)][nPosPerAju] )
				EndIf
				If nPosValAju > 0
					aCols[Len(aCols)][nPosValAju]  := ( DT1->DT1_VALOR * aCols[Len(aCols)][nPosPerAju] ) / 100
				EndIf
				aCols[Len(aCols),Len(aHTmp)+1]    := .F.
				DT1->(dbSkip())
			EndDo  
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se nao encontrou o Item na Tab. Mae (DT1),procura na Tabela de Tarifas (DTG) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nSeek := AsCan(aCols, {|x| !x[Len(x)]  .And. !Empty(x[GdFieldPos('DWJ_VALATE')]) })
		If nSeek == 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se o campo Tabela de Tarifa estiver preenchido, carregar o acols com os     ³
			//³ componentes da Tabela de Tarifa (DTG).                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DTG->(dbSetOrder(1))
			If !Empty(cTabTar) .And. DTG->(MsSeek(xFilial("DTG")+M->DWI_TABFRE+M->DWI_TIPTAB+cTabTar+DT3->DT3_CODPAS))
				aHTmp      := AClone(aHeader)
				aArea      := GetArea()
				aCols      := {}
				nPosValor  := Ascan(aHeader, {|x| AllTrim(x[2]) == 'DWJ_VALOR' })
				nPosValAju := Ascan(aHeader, {|x| AllTrim(x[2]) == 'DWJ_VALAJU'})
				nPosPerAju := Ascan(aHeader, {|x| Alltrim(x[2]) == "DWJ_PERAJU"})
				dbSelectArea("DTG")
				Do While !Eof() .And. DTG_FILIAL+DTG_TABFRE+DTG_TIPTAB+DTG_TABTAR+DTG_CODPAS == xFilial("DTG")+M->DWI_TABFRE+M->DWI_TIPTAB+cTabTar+DT3->DT3_CODPAS
					Aadd(aCols,Array(Len(aHTmp)+1))
					For nCntFor := 1 To Len(aHTmp)
						cCampo := StrTran(aHTmp[nCntFor,2],"DWJ",PrefixoCpo("DTG"))
						If DTG->(FieldPos(cCampo))> 0
							aHTmp[nCntFor,2] := cCampo
							If	aHTmp[nCntFor,10] != "V"
								aCols[Len(aCols),nCntFor]:= FieldGet(FieldPos(aHTmp[nCntFor,2]))
							Else
								aCols[Len(aCols),nCntFor]:= CriaVar(aHTmp[nCntFor,2])
							EndIf
						Else
							aCols[Len(aCols),nCntFor]   := CriaVar(aHTmp[nCntFor,2])
						EndIf
					Next nCntFor
					If nPosValor > 0
						aCols[Len(aCols)][nPosValor]   := DTG->DTG_VALOR
					EndIf
					If nPosPerAju > 0
						aCols[Len(aCols)][nPosPerAju]  := IIf( Empty( aCols[Len(aCols)][nPosPerAju]) , 100, aCols[Len(aCols)][nPosPerAju] )
					EndIf
					If nPosValAju > 0
						aCols[Len(aCols)][nPosValAju]  := ( DTG->DTG_VALOR * aCols[Len(aCols)][nPosPerAju] ) / 100
					EndIf
					aCols[Len(aCols),Len(aHTmp)+1]    := .F.
					DTG->(dbSkip())
				EndDo
				RestArea(aArea)
			Else
				DVE->(dbSkip()) //-- Nao mostrar na Tela componentes vazios 
				Loop	
			EndIf
		EndIf
		//-- Monta o Array aFolder, adicionando o aCols e o aHeader
		TMAW20AddFol(@aFolder, aHeader, aCols, aAlter, cDescComp, cCdrOri, cCdrDes, cCdrOTab, cCdrDTab, cCodPro, nOpcx, nAster)				
	Else
		dbSelectArea("DWJ")
		DWJ->(dbSetOrder(Iif(lTMSItCt,2,1)))
		lAchou := .F.   
		lTaxa  := .F.
		nAster := 0
		If lTMSItCt
			cSeek  := M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_CNEGCT+M->DWI_SERVIC+DT3->DT3_CODPAS
		Else
			cSeek  := M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_SERVIC+DT3->DT3_CODPAS
		EndIf	
		If DWJ->(MsSeek(xFilial('DWJ')+cSeek)) 
		   cCdrOTab := DWJ->DWJ_RGOTAB
		   cCdrDTab := DWJ->DWJ_RGDTAB
			lAchou   := .T.
		EndIf
	   cCdrOri := M->DWI_CDRORI
	   cCdrDes := M->DWI_CDRDES
	   cCodPro := M->DWI_CODPRO
		//-- Na Visualizacao/Alteracao, se nao encontrar o componente cadastrado para a regiao origem e destino,
		//-- procura nas Regioes Superiores.
		If !lAchou .And. nOpcx <> 5
			If TmsTabela( aMsgErr, M->DWI_TABFRE, M->DWI_TIPTAB, , @cCdrOri, @cCdrDes , , , @cCodPro, M->DWI_SERVIC,  , DT3->DT3_TAXA, DVE->DVE_CODPAS, DT3->DT3_PSQTXA, , , , , , , Iif(lTMSItCt,M->DWI_CNEGCT,"") )
				If lTMSItCt
					cSeek :=	M->DWI_FILORI+M->DWI_NUMPRO+cCdrOri+cCdrDes+M->DWI_CODPRO+M->DWI_CNEGCT+M->DWI_SERVIC+DT3->DT3_CODPAS
				Else
					cSeek :=	M->DWI_FILORI+M->DWI_NUMPRO+cCdrOri+cCdrDes+M->DWI_CODPRO+M->DWI_SERVIC+DT3->DT3_CODPAS
				EndIf
					
			   lTaxa := .T.
		 		If DWJ->(MsSeek(xFilial("DWJ")+cSeek))
				   cCdrOTab := DWJ->DWJ_RGOTAB
				   cCdrDTab := DWJ->DWJ_RGDTAB
				   lAchou   := .T.  
	 			   //-- Coloca no Folder 1 asterisco, caracterizando que o componente e' originario de outra regiao				   
               nAster   := 1
	            //-- Na Visualizacao so' traz na tela os componentes gravados no Ajuste (DWJ); Porem, se nao encontrou  
					//-- ajuste para o componente, verifica se o campo 'Pesq. Tabela' (DT3_PSQTAB) esta igual a 'Sim',
					//-- e carrega o acols deste componente com os dados da Tabela Mae.  
					Aadd(aDadosComp, {DVE->DVE_CODPAS, {cCdrOri, cCdrDes, cCodPro} })
            ElseIf nOpcx == 2
            	If DT3->DT3_PSQTAB == StrZero(1, Len(DT3->DT3_PSQTAB )) .And. DT0->(MsSeek(xFilial("DT0")+cSeek))
					   lAchou := .T.  
		 			   //-- Coloca no Folder 1 asterisco, caracterizando que o componente e' originario de outra regiao
      	         nAster := 1
      	      EndIf  
            EndIf
			EndIf		
		EndIf   
		
		
		If lAchou
			If lTMSItCt
				cSeekDWJ:= "DWJ->(DWJ_FILIAL+DWJ_FILORI+DWJ_NUMPRO+DWJ_CDRORI+DWJ_CDRDES+DWJ_CODPRO+DWJ_CNEGCT+DWJ_SERVIC+DWJ_CODPAS)"
			Else
				cSeekDWJ:= "DWJ->(DWJ_FILIAL+DWJ_FILORI+DWJ_NUMPRO+DWJ_CDRORI+DWJ_CDRDES+DWJ_CODPRO+DWJ_SERVIC+DWJ_CODPAS)"
			EndIf	
			
			While DWJ->(!Eof()) .And. xFilial('DWJ')+cSeek == &cSeekDWJ 
								
				//-- Posiciona no DT0 de acordo com a Regiao Origem / Destino da Tabela Mae (DWJ_RGOTAB/DWJ_RGDTAB), 
				//-- para pegar a Tabela de Tarifa.
				DT0->(dbSetOrder(1))
				DT0->(MsSeek(xFilial("DT0")+ M->DWI_TABFRE + M->DWI_TIPTAB + DWJ->DWJ_RGOTAB + DWJ->DWJ_RGDTAB) )

				dbSelectArea("DWJ")
				Aadd(aCols,Array(Len(aHeader)+1))
				For nCntFor := 1 To Len(aHeader)
					If	aHeader[nCntFor,10] != "V"
						aCols[Len(aCols),nCntFor]:=FieldGet(FieldPos(aHeader[nCntFor,2]))
					Else
						aCols[Len(aCols),nCntFor]:=CriaVar(aHeader[nCntFor,2])
					EndIf
				Next nCntFor
				//-- O campo DWJ_VALOR (Valor) e' virtual. Portanto, e' necessario procurar
				//-- seu valor na Tabela DT1/DTG
				nValor := 0          
				DTG->(dbSetOrder(1))					
				DT1->(dbSetOrder(1))
				If DT1->(MsSeek(xFilial("DT1")+M->DWI_TABFRE+M->DWI_TIPTAB+DWJ->DWJ_RGOTAB+DWJ->DWJ_RGDTAB+DWJ->DWJ_PRDTAB+;
					DVE->DVE_CODPAS+GdFieldGet('DWJ_ITEM',Len(aCols)) ))
					nValor := DT1->DT1_VALOR
				ElseIf DTG->(MsSeek(xFilial("DTG") + M->DWI_TABFRE + M->DWI_TIPTAB+DT0->DT0_TABTAR+DVE->DVE_CODPAS+GdFieldGet('DWJ_ITEM',Len(aCols)) ))
					nValor := DTG->DTG_VALOR
				EndIf
				If GDFieldPos("DWJ_VALOR") > 0
					GdFieldPut("DWJ_VALOR", nValor , Len(aCols))
				EndIf
				If GDFieldPos("DWJ_PERAJU") > 0
				  	GdFieldPut("DWJ_PERAJU", IIf( Empty(GdFieldGet('DWJ_PERAJU', Len(aCols))) , 100, GdFieldGet('DWJ_PERAJU', Len(aCols) )), Len(aCols))
				EndIf
				If GDFieldPos("DWJ_VALAJU") > 0
					GdFieldPut("DWJ_VALAJU", ( nValor * GdFieldGet("DWJ_PERAJU",Len(aCols)) ) / 100, Len(aCols) )
				EndIf
				aCols[Len(aCols),Len(aHeader)+1]:=.F.
				DWJ->(dbSkip())
			EndDo
			TMAW20AddFol(@aFolder, aHeader, aCols, aAlter, cDescComp, cCdrOri, cCdrDes, cCdrOTab, cCdrDTab, cCodPro, nOpcx, nAster)				
		EndIf
	EndIf
	
	aBacNoFields := AClone(aNoFields)
	
	DVE->( dbSkip() )
	
EndDo

RestArea(aAreaDT0)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAW20LinO³ Autor ³ Nava               ³ Data ³ 18/01/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida Linha da Getdados                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSAW20LinOk()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Comentario³ Verifica se a Getdados possui INTERVALO de frete jah       ³±±
±±³          ³ existente em outra linha, ou seja, se houve ENTRELACAMENTO ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSAW20LinOk()

Local lReturn     := .T.
Local nPosValAte	:= Ascan( aHeader, { |aField| aField[2] = "DWJ_VALATE" } )
Local nPosFatPes	:= Ascan( aHeader, { |aField| aField[2] = "DWJ_FATPES" } )
Local nValAte		:= aCols[n][nPosValAte]
Local nValPes   	:= Iif(nPosFatPes > 0, aCols[n][nPosFatPes], 0)

If !GDdeleted(n) .And. (lReturn:=MaCheckCols(aHeader,aCols,n))
	Do Case
		Case  n = 1 // Valida da primeira linha p/ baixo 
			lReturn := Ascan( aCols, { |aLine| ! aLine[ Len( aLine ) ]	.AND. ;
						(nValAte >= aLine[nPosValAte]	.Or.;
						IIf(nPosFatPes >0, nValPes >= aLine[nPosFatPes],.F.) )}, 2 ) = 0			
		Case  n = Len( aCols ) // Valida da ultima linha p/ cima
			lReturn := Ascan( aCols, { |aLine| ! aLine[ Len( aLine ) ]	.AND. ;
			(nValAte <= aLine[nPosValAte]	.Or.;
			IIf(nPosFatPes >0, nValPes <= aLine[nPosFatPes],.F.) )   }, 1, Len( Acols ) - 1 ) = 0			
		OTHER	
			//-- Valida Acima e Abaixo 
	
			lReturn := Ascan( aCols, { |aLine| ! aLine[ Len( aLine ) ]	.AND. ;
									(nValAte <= aLine[nPosValAte] .Or. ;
									IIf(nPosFatPes >0, nValPes <= aLine[nPosFatPes],.F.) ) } , 1, n - 1 ) = 0
			
			lReturn := lReturn .AND. ;
							Ascan( aCols, { |aLine| ! aLine[ Len( aLine ) ] .AND. ;
							(nValAte >= aLine[nPosValAte] .Or.;
							IIf(nPosFatPes >0, nValPes >= aLine[nPosFatPes],.F.) )	}, n + 1 ) = 0
	EndCase

	If !lReturn
		HELP(" ",1,"TMSA01007") //"Campo Ate'/Fator Peso Invalido ou ja existente"
	EndIf

	If lReturn .And. !GDdeleted(n)
		If nPosFatPes >0 .And. GDFieldGet('DWJ_FATPES',n) < GDFieldGet('DWJ_VALATE',n)
		   Help("", 1,"TMSA01008")  //"O Fator de Peso Nao pode ser menor do que o Peso ..."
		   lReturn := .F.
		EndIf
	EndIf

EndIf

Return lReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAW20Min ³ Autor ³ Nava               ³ Data ³ 18/01/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Complemento do Ajuste de Frete                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSAW20Min(ExpN1,ExpL1)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Opcao Selecionada                                   ³±±
±±³          ³ExpL1 - Valida se devera mostrar a Enchoice. Esta Enchoice  ³±±
±±³          ³      so estara disponivel na 1a. Tela de Inclusao do Ajuste³±±
±±³          ³      para que o usuario informe os Dados da Tabela Mae.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSAW20                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function TMSAW20Min( nOpcx )
Local aArea 		:= GetArea()
Local aAreaDWI    := DWI->(GetArea())
Local aAlter      := {}
Local cSeekDVE    := ''
Local aOldaHeader	:= Aclone( aHeader )
Local aOldaCols	:= Aclone( aCols )
Local IncOld      := Inclui
Local lRet        := .T.
Local nSeek       := 0
Local aNoFields	:= { "DWK_FILORI", "DWK_NUMPRO", "DWK_CDRORI", "DWK_CDRDES", "DWK_CODPAS" }
Local aYesFields  := {}
Local nUsado      := 0
Local nOpc        := 0
Local nCntFor     := 0
Local nSavN       := Iif(Type('n')=="U",1,n)
Local oDlg, oGetD, oEnchoice				   			
Local lNoFields, lYesFields                    
Local nI              
Local cCdrOri, cCdrDes, cCdrOTab, cCdrDTab
Local nx

Private cFolder

AAdd(aAlter,'DWK_APLAJU')
AAdd(aAlter,'DWK_EXCMIN')
AAdd(aAlter,'DWK_VLRMIN')
AAdd(aAlter,'DWK_PERMIN')
AAdd(aAlter,'DWK_VLREXC')
AAdd(aAlter,'DWK_PERAJU')
AAdd(aAlter,'DWK_INTERV') 

aHeader	:= {}
aCols		:= {}

lNoFields	:= .T.
lYesFields	:= .F.

If nOpcx <> 3
	AAdd(aNoFields,'DWK_APLAJU')
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array aHeader para a GetDados()                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SX3->( DbSetOrder( 1 ) )
SX3->( DbSeek("DWK") )
If Len(aHeaderDWK) == 0
	SX3->( DbEval( {||	++nUsado, ;
	AADD(	aHeader, {	;
	Rtrim( X3Titulo()), ;
	Rtrim( X3_CAMPO ),;
	X3_PICTURE, ;
	X3_TAMANHO, ;
	X3_DECIMAL, ;
	X3_VALID, 	;
	X3_USADO,	;
	X3_TIPO, 	;
	X3_ARQUIVO,	;
	X3_CONTEXT  ;
	} ) },;
	{ || 	( lYesFields .AND. Ascan( aYesFields, Rtrim( X3_CAMPO ) ) > 0 ) .OR. ;
	( X3USO(X3_USADO) .AND. cNivel >= X3_NIVEL .AND. ;
	( !lNoFields .OR. Ascan( aNoFields, Rtrim( X3_CAMPO ) ) = 0 ) ) },;
	{ || 	! Eof() .AND. X3_ARQUIVO == "DWK" } )	)
Else
	aHeader := Aclone(aHeaderDWK)
EndIf



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array aCols para a GetDados()                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DWK->(DbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona PRIMEIRO aCols do DVO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aColsDWK)==0
	If nOpcx <> 3 .And. Len(aFolder) > 0
		For nI := 1 To Len( aFolder )                            
			cFolder  := aFolder[nI][1]	 // Componente	
			cCdrOri  := aFolder[nI][10] // Regiao Origem do Componente
			cCdrDes  := aFolder[nI][11] // Regiao Destino do Componente
			cCdrOTab := aFolder[nI][12] // Regiao Origem da Tabela Mae 
			cCdrDTab := aFolder[nI][13] // Regiao Destino da Tabela Mae 		
			cProduto := aFolder[nI][14] // Produto		
			If DWK->( MsSeek( xFilial( "DWK" )+ M->DWI_FILORI + M->DWI_NUMPRO + cCdrOri + cCdrDes + cProduto + Iif(lTMSItCt,M->DWI_CNEGCT,"") + M->DWI_SERVIC + cFolder) )
				Aadd(aCols,Array(Len(aHeader)+1))
				For nCntFor := 1 To Len(aHeader)
					If	aHeader[nCntFor,10] != "V"
						aCols[Len(aCols),nCntFor]:=DWK->(FieldGet(FieldPos(aHeader[nCntFor,2])))
					Else
						aCols[Len(aCols),nCntFor]:=CriaVar(aHeader[nCntFor,2])
					EndIf
				Next nCntFor				
				DTK->(dbSetOrder(1))
				DTK->(MsSeek(xFilial("DTK")+M->DWI_TABFRE+M->DWI_TIPTAB+cCdrOTab+cCdrDTab+M->DWI_CODPRO+cFolder))			
		      aCols[Len(aCols),GdFieldPos('DWK_VALOR')]  := DTK->DTK_VALOR
		      aCols[Len(aCols),GdFieldPos('DWK_VALMIN')] := DTK->DTK_VALMIN
				aCols[Len(aCols),GdFieldPos('DWK_VLRMIN')] := (DWK->DWK_PERMIN * aCols[Len(aCols),GdFieldPos('DWK_VALMIN')]) / 100		
				aCols[Len(aCols),GdFieldPos('DWK_VLREXC')] := (DWK->DWK_PERAJU * aCols[Len(aCols),GdFieldPos('DWK_VALOR')]) / 100										
				//-- Se nao encontrou item no DVO, traz na tela o item desmarcado 				
				aCols[Len(aCols),Len(aHeader)+1]   := .F.						      														
			ElseIf nOpcx <> 2	
				Aadd( aCols, Array( nUsado + 1 ) )
				Aeval( aHeader, {|aCampo, nI|	aCols[Len(aCols),nI] := CriaVar(aHeader[nI,2],.T.) } )				
				DTK->(dbSetOrder(1))
				DTK->(MsSeek(xFilial("DTK")+M->DWI_TABFRE+M->DWI_TIPTAB+cCdrOTab+cCdrDTab+M->DWI_CODPRO+cFolder))			
		      aCols[Len(aCols),GdFieldPos('DWK_VALOR')]  := DTK->DTK_VALOR
		      aCols[Len(aCols),GdFieldPos('DWK_VALMIN')] := DTK->DTK_VALMIN
				aCols[Len(aCols),GdFieldPos('DWK_VLRMIN')] := (DWK->DWK_PERMIN * aCols[Len(aCols),GdFieldPos('DWK_VALMIN')]) / 100		
				aCols[Len(aCols),GdFieldPos('DWK_VLREXC')] := (DWK->DWK_PERAJU * aCols[Len(aCols),GdFieldPos('DWK_VALOR')]) / 100														
				//-- Se nao encontrou item no DVO, traz na tela o item deletado 
				aCols[Len(aCols),Len(aHeader)+1]   := .T.	
			EndIf
		Next nI		
		
      //-- Salva o aCols
		aColsDWK := AClone(aCols)        
		                  
		//-- Desmarca todos os itens do aCols
		aEval(aCols, {|x| x[Len(x)] := .F. }) 
		
	Else                   	
	
		Inclui := .T.
		
		DVE->( DbSetOrder( 1 ) )
		DVE->( MsSeek( cSeekDVE := xFilial("DVE") + M->DWI_TABFRE + M->DWI_TIPTAB ) )
		
		Do While DVE->( !Eof() .And. DVE_FILIAL + DVE_TABFRE + DVE_TIPTAB == cSeekDVE )
			
			DT3->(dbSetOrder(1))
			DT3->(MsSeek( xFilial( "DT3" ) + DVE->DVE_CODPAS ))
			cFolder := DVE->DVE_CODPAS 
			Aadd( aCols, Array( nUsado + 1 ) )
			Aeval( aHeader, {|aCampo, nI|	aCols[Len(aCols),nI] := CriaVar(aHeader[nI,2],.T.) } )
			aCols[Len(aCols),nUsado+1]:=.F.
			Aeval( aCols, {|x, nI| IIf(Empty(aCols[nI,GdFieldPos('DWK_DESPAS')]),aCols[nI,GdFieldPos('DWK_DESPAS')]:=DT3->DT3_DESCRI,.T.),;
			       aCols[nI,GdFieldPos('DWK_VALMIN')]:=Posicione("DTK",1,xFilial("DTK")+M->DWI_TABFRE+M->DWI_TIPTAB+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+cFolder,"DTK_VALMIN"),;
  			       aCols[nI,GdFieldPos('DWK_VALOR')] :=Posicione("DTK",1,xFilial("DTK")+M->DWI_TABFRE+M->DWI_TIPTAB+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+cFolder,"DTK_VALOR") })
  			       
			DVE->(dbSkip())			
		EndDo                                                                            
		
		//-- Salva o aCols
		aColsDWK := AClone(aCols)            
		
		//-- Deleta os Itens do aCols Auxiliar		
		aEval(aColsDWK, {|x| x[Len(x)] := .T. }) 
				
	EndIf                    
		
Else                        

	aCols := AClone(aColsDWK)		
	If nOpcx == 3 
	   For nI := 1 To Len(aFolder)
			cFolder  := aFolder[nI][1]	 // Componente	
			cCdrOri  := aFolder[nI][10] // Regiao Origem 
			cCdrDes  := aFolder[nI][11] // Regiao Destino 
			cProduto := aFolder[nI][14] // Produto		
	   	aCols[nI,GdFieldPos('DWK_VALMIN')]:=Posicione("DTK",1,xFilial("DTK")+M->DWI_TABFRE+M->DWI_TIPTAB+cCdrOri+cCdrDes+cProduto+cFolder,"DTK_VALMIN")
			aCols[nI,GdFieldPos('DWK_VALOR')] :=Posicione("DTK",1,xFilial("DTK")+M->DWI_TABFRE+M->DWI_TIPTAB+cCdrOri+cCdrDes+cProduto+cFolder,"DTK_VALOR")	   
			aCols[nI][Len(aCols[nI])] := .F. 
		Next 			
	Else
		Aeval( aCols, {|x| x[Len(x)] := .F. }) // Os Itens do aCols	nao poderao estar deletados 
	EndIf	       
	
EndIf

If Len(aCols) > 0 
	n:=1
	DEFINE MSDIALOG oDlg TITLE "Complemento do Ajuste de Frete" From 9,0 To 27.5,80 OF oMainWnd //"Valores Minimos
	
		oGetD := MSGetDados():New(15,3,138,314,nOpcao,'AllwaysTrue()','AllwaysTrue()',,IIf(nOpcx<>2,.T.,NIL),aAlter,,,Len(aFolder),,,,"TMAW20DelDWK" )
		   
	   TMSAW20AjuMin(aColsDWK, aCols)	   
		                   
	   oGetD:Refresh(.T.)        	                 		
		
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpc :=1, oDlg:End()},{||oDlg:End()}) CENTERED
Else
	MsgInfo("Nao foi informado Complemento para este Ajuste ...","ATENCAO") 		
EndIf
	
aHeaderDWK := AClone(aHeader)

If nOpc == 1
	aColsDWK := AClone(aCols)	                              
	For nX:=1 To Len(aCols)
	   If aCols[nX][1] == '2' 
		   nSeek := Ascan(aColsDWK, {|x| x[3] == aCols[nX][3] }) // Descricao do Componente
		   If nSeek > 0 
				aDel(aColsDWK, nSeek)
				aSize(aColsDWK,Len(aColsDWK)-1)
			EndIf	
	   EndIf			
	Next	
	
EndIf

If nOpcx == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso nao confirme a Tela ou tenha marcado todos os campos de "Calcula Pasta" igual a "Nao",³
	//³ retorna .F., para nao mostrar a Tela de Complemento no AJUSTE                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSeek := IIf(GdFieldPos('DWK_CALPAS') > 0, Ascan(aCols, {|x| x[GdFieldPos('DWK_CALPAS')] == '1' }), 1)
	
	If  nOpc == 0 .Or. nSeek == 0
		lRet := .F.
	EndIf
EndIf

Inclui  := IncOld
aHeader := aClone( aOldaHeader )
aCols   := aClone( aOldaCols )
n       := nSavN

RestArea( aArea )
RestArea( aAreaDWI )

//-- Desabilita as Teclas
TMAW20DesTec()

Return lRet
	                                  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAW20AjuM³ Autor ³ Patricia A. Salomao³ Data ³ 19/02/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Os Itens do aCols do DWK aparecerao deletados na 1a. chamada³±±
±±³          ³do 'Botao de Complemento do Ajuste'.Nas outras chamadas,    ³±±
±±³          ³estes itens poderao estar deletados ou nao.Esta funcao serve³±±
±±³          ³para auxiliar a GetDados a mostrar os itens deletados.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSAW20AjuMin(ExpA1,ExpA2)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 - aCols Auxiliar do DWK                               ³±±
±±³          ³ExpA2 - aCols                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Funcao TMSA011Min()                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/	                  
Function  TMSAW20AjuMin(aColsDWK, aCols)	 
Local nX
                                    
// Se o Item do aCols Auxiliar estiver deletado, deleta este item tambem no aCols 
// Isto tem que ser feito, para que a GetDados mostre os itens deletados na Tela
For nX := 1 To Len(aColsDWK)                                          
   If aColsDWK[nX][Len(aColsDWK[nX])]
		aCols[nX][Len(aCols[nX])] := .T.  
	EndIf	
Next

Return .T. 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMAW20DelDWK ³ Autor ³Patricia A. Salomao ³ Data ³ 24/03/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Nao permite desmarcar o componente no Complemento se o mesmo ³±±
±±³          ³ nao estiver no Folder da Tabela de Frete                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMAW20DelDWK(ExpA1,ExpN1,ExpC1)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSAW20                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMAW20DelDWK() 
Local nPosDesPas := Ascan(aHeader, {|x| AllTrim(x[2]) == 'DWK_DESPAS'})
Local cFolder    := Posicione( "DT3", 2, xFilial("DT3")+aCols[n,nPosDesPas], "DT3_CODPAS" )
Local nSeek      := 0

nSeek := Ascan(aFolder, {|x| x[1] == cFolder } )            
//-- O componente nao podera ser desmarcado se nao estiver no Folder  da Tabela 
If nSeek == 0 
	Return .F. 
EndIf 

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAW20Vld ³ Autor ³Patricia A. Salomao ³ Data ³ 09/04/2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a Validacao de alguns Campos                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSAW20Vld()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSAW20                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSAW20Vld()

Local lRet    := .T.
Local cCampo  := ReadVar()
Local cCliGen := ""
Local aArea   := GetArea()
Local nSeek   := 0
Local cFaixa  := ""

If cCampo == "M->DWJ_VALATE"
	//-- Realizar a Validacao, somente se o Valor da Faixa Informada for diferente de "999999999.99".
	cFaixa := AllTrim(Str(Int(M->DWJ_VALATE)))
	If cFaixa <> Replicate('9',Len(cFaixa))
		nSeek := Ascan(aFolder[oFolder:nOption][5], {|x| M->DWJ_VALATE <= x[2] })
		If nSeek <> n
			Help("",1,"TMSA01101",,AllTrim(Str(nSeek)),2,1)
			lRet := .F.
		EndIf
	EndIf
ElseIf cCampo == "M->DW2_VALATE"
	//-- Realizar a Validacao, somente se o Valor da Faixa Informada for diferente de "999999999.99".
	cFaixa := AllTrim(Str(Int(M->DW2_VALATE)))
	If cFaixa <> Replicate('9',Len(cFaixa))
		nSeek := Ascan(aCols, {|x| M->DW2_VALATE <= x[2] })
		If nSeek <> n
			Help("",1,"TMSA01101",,AllTrim(Str(nSeek)),2,1)
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAW20Vali³ Autor ³ Nava               ³ Data ³ 18/01/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida Coluna da Getdados                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSAW20Valid()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Comentario³Verifica se a Getdados possui INTERVALO de frete jah        ³±±
±±³          ³ existente em outra linha, ou seja, se houve ENTRELACAMENTO ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSAW20Valid()

Local lReturn 		:= .T.
Local nPosValor	:= Ascan( aHeader, { |aField| AllTrim(aField[2]) = "DWJ_VALOR" } )
Local nPosValAju	:= Ascan( aHeader, { |aField| AllTrim(aField[2]) = "DWJ_VALAJU" } )
Local nPosPerAju	:= Ascan( aHeader, { |aField| AllTrim(aField[2]) = "DWJ_PERAJU" } )
Local cReadVar  	:= ReadVar()

Do Case

	Case aCols[n][Len( aHeader ) + 1] // deletado
		lReturn := .T.
		
	Case cReadVar = "M->DWJ_VALAJU"
		aCols[n][nPosPerAju]	:= (  M->DWJ_VALAJU / aCols[n][nPosValor] ) * 100
		
	Case cReadVar = "M->DWJ_PERAJU" .AND. M->DWJ_PERAJU <= 0
		lReturn := .F.
		
	Case cReadVar = "M->DWJ_PERAJU"
		aCols[n][nPosValAju]	:= aCols[n][nPosValor] * M->DWJ_PERAJU / 100		
		
EndCase

Return lReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMAW20AjuFol ³ Autor ³Patricia A. Salomao ³ Data ³ 15/04/2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Altera as propriedades do Folder                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMAW20AjuFol(ExpA1,ExpN1,ExpC1)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 - Objeto Getdados do Folder                             ³±±
±±³          ³ExpN1 - Opcao Selecionada                                     ³±±
±±³          ³ExpC1 - Folder                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSAW20                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMAW20AjuFol(aFolder,nOpcao,cFolder)
Local nY    := 0
Local cSeek := ""

// Se for Inclusao ou Alteracao de Ajuste

DWJ->(dbSetOrder(Iif(lTMSItCt,2,1)))  
aFolder:oBrowse:bAdd := { || .f. }       // Nao Permite a inclusao de Linhas
For nY:=1 To Len(aCols)
	
	If lTMSItCt
		cSeek:= M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_CNEGCT+M->DWI_SERVIC+cFolder+aCols[nY][1]
	Else
		cSeek:= M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_SERVIC+cFolder+aCols[nY][1]
	EndIf

	If IIf(nOpcao <> 4, nY < Len(aCols), .T.) .And. !DWJ->(MsSeek(xFilial("DWJ")+cSeek))
		aCols[nY][Len(aHeader)+1] := .T. // Traz todos os elementos deletados, com excecao do ultimo
	EndIf
Next

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAW20Whe ³ Autor ³Patricia A. Salomao ³ Data ³ 25/05/2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao de Campo (X3_WHEN)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSAW20Whe()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSAW20                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSAW20Whe(cCampo)
Local   lRet   := .T.
Default cCampo := ReadVar()

If cCampo $ 'M->DWJ_VALOR.M->DW2_VALOR'
	lRet := .F.  // Se for Ajuste nao Deixar Alterar o campo
ElseIf cCampo $ 'M->DWK_CALPAS'
	lRet := (nOpcao == 3)   // So deixa alterar estes campos se for Inclusao de Ajuste
ElseIf cCampo $ 'M->DWK_VLRMIN.M->DWK_PERMIN'
	lRet := !Empty(GdFieldGet('DWK_VALMIN',n) )
ElseIf cCampo $ 'M->DWK_VLREXC.M->DWK_PERAJU'
	lRet := !Empty(GdFieldGet('DWK_VALOR',n) )		
ElseIf cCampo $ 'M->DWI_CDRORI.M->DWI_CDRDES.M->DWI_PESOM3.M->DWI_METRO3.M->DWI_TRTIME'
	If Type('__lDigDWI') == 'U'
		lRet := .F.
	Else
		lRet := __lDigDWI
	EndIf				
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMAW20AddF³ Autor ³Patricia A. Salomao    ³ Data ³07.02.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta o array aFolder                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMAW20AddFol()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 - Array de Folders                                    ³±±
±±³          ³ExpA2 - aHeader                                             ³±±
±±³          ³ExpA3 - aCols                                               ³±±
±±³          ³ExpA4 - Array Contendo os campos que poderao ser alterados  ³±±
±±³          ³ExpC1 - Descricao do Componente                             ³±±
±±³          ³ExpC2 - Regiao Origem do Componente                         ³±±
±±³          ³ExpC3 - Regiao Destino do Componente                        ³±±
±±³          ³ExpC4 - Regiao Origem da Tabela Mae                         ³±±
±±³          ³ExpC5 - Regiao Destino da Tabela Mae                        ³±±
±±³          ³ExpC6 - Produto                                             ³±±
±±³          ³ExpN1 - No. de Astericos para mostrar no Folder             ³±±
±±³          ³ExpN2 - Opcao Selecionada                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMAW20AddFol(aFolder, aHeader, aCols,  aAlter, cDescComp, cCdrOri, cCdrDes, cCdrOTab, cCdrDTab, cProduto, nOpcx, nAster)

Local nPosValAte
Local cFolderName
Local nAtalho := 1
Local aRetBox := {}
Local cAster  := ' '

Default cCdrOTab := ''
Default cCdrDTab := ''
Default nAster   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Significado da descricao do Folder contendo :                                                       ³      
//³ "  " - Componente cadastrado na Regiao Origem / Destino informados (Nao utilizou a funcao TMSTabela)³
//³ "*"  - Componente originario de outra regiao (Utilizou a funcao TMSTabela)                          ³
//³ "**" - Componente originario de outra regiao, nao cobrado neste ajuste (Utilizou a funcao TMSTabela)³
//³       Os 2 Asteriscos sao mostrados somente na opcao de ALTERACAO para destacar os componentes que  ³
//³       sao originarios de outras regioes e que NAO estao sendo cobrados no ajuste                    ³                
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                                        
If !Empty(nAster)
	cAster :=  ' * '
EndIf	
	                   
Aadd( aFolder, {DT3->DT3_CODPAS, ;
					 cDescComp + cAster, ;
					 {}, ;
					 aClone( aHeader ), ;
					 aClone( aCols ), ;
					 "TMSAW20LinOk", ;
					 "TMSAW20LinOk", ;
					 NIL, ;
					 aAlter,;
					 cCdrOri,;
					 cCdrDes,;
					 cCdrOTab,;
					 cCdrDTab,;
 					 cProduto } )
					
//-- Define letra de atalho para acessar o folder
If	!Empty( DT3->DT3_ATALHO )
	nAtalho := At( DT3->DT3_ATALHO, UPPER(aFolder[ Len(aFolder), 2 ]) )
	If Empty( nAtalho )
		nAtalho := 1
	EndIf
EndIf

aFolder[ Len(aFolder), 2 ] := Stuff( aFolder[ Len(aFolder), 2 ], nAtalho, 0, '&' )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Troca do aHeader refletindo o nome da Pasta do Folder³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nPosValAte	:= Ascan( aFolder[Len(aFolder)][4], { |aField| aField[2] = "DWJ_VALATE" } )
           
If !Empty(DT3->DT3_FAIXA) .And. Len(DT3->DT3_FAIXA) == 2
	cFolderName := TMSValField('DT3->DT3_TIPFAI',.F.)
Else
	//-- Esse array contem as descricoes existentes no ComboBox do campo DT3_FAIXA
	aRetBox     := RetSx3Box( Posicione('SX3', 2, 'DT3_FAIXA', 'X3CBox()' ),,, Len(DT3->DT3_FAIXA) )

	cFolderName := AllTrim( aRetBox[ Ascan( aRetBox, { |x| x[ 2 ] == DT3->DT3_FAIXA} ), 3 ])		   
EndIf 
   
aFolder[Len(aFolder)][4][nPosValAte][1] := Posicione("SX3", 2, "DWJ_VALATE", "X3Titulo()" ) + Space( 10 ) + "(" +  cFolderName + ")" //"Ate"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMAW20Vis ³ Autor ³ Nava                  ³ Data ³18/01/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chama a tela de visualizacao da tabela de frete             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMAW20Vis()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMAW20Vis()

TmsVisTbFre(M->DWI_TABFRE,M->DWI_TIPTAB,StrZero(0,Len(DVC->DVC_SEQTAB)),M->DWI_CDRORI,M->DWI_CDRDES,M->DWI_SERVIC,M->DWI_CODPRO,,,Iif(lTMSItCt,M->DWI_CNEGCT,"") )

//-- Desabilita as Teclas
TMAW20DesTec()

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMAW20ValD³ Autor ³Patricia A. Salomao    ³ Data ³12.02.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Preenche os campos de Valor / Percentual de Ajuste          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMAW20ValDWK()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMAW20ValDWK()
Local nPerAju := 0
Local nValAju := 0
Local cCampo  := ReadVar()

If cCampo $  "M->DWK_VLRMIN"                                
   nPerAju :=  ( M->DWK_VLRMIN / GdFieldGet('DWK_VALMIN',n) ) * 100
	GdFieldPut('DWK_PERMIN', nPerAju, n)
		
ElseIf cCampo $ "M->DWK_PERMIN" 
   nValAju := ( M->DWK_PERMIN * GdFieldGet('DWK_VALMIN',n) ) / 100		
	GdFieldPut('DWK_VLRMIN', nValAju, n) 				
		
ElseIf cCampo $ "M->DWK_VLREXC" 
	nPerAju :=  ( M->DWK_VLREXC / GdFieldGet('DWK_VALOR',n) ) * 100
	GdFieldPut('DWK_PERAJU', nPerAju, n)		

ElseIf cCampo $ "M->DWK_PERAJU" 
   nValAju := ( M->DWK_PERAJU * GdFieldGet('DWK_VALOR',n) )  / 100		
	GdFieldPut('DWK_VLREXC', nValAju, n) 				
		
EndIf 

Return ( .T. )                                                        
           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMAW20DesT³ Autor ³Patricia A. Salomao    ³ Data ³26.02.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Desabilita as Teclas                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMAW20DesTec()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMAW20DesTec()

Set Key VK_F4 To
Set Key VK_F5 To			
Set Key VK_F6 To			
Set Key VK_F7 To			
Set Key VK_F8 To			
Set Key VK_F9 To			

Return .T. 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSW20Ini ³ Autor ³ Nava                 ³ Data ³ 18/01/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializa campos                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSW20Ini(ExpC1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Campo                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW20                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSW20Ini(cCampo)

Local cRet     := ''
Local cCod     := ''
Local cLoja    := ''
Local aAreaDW7 := DW7->(GetArea())
Local aAreaDWI := DWI->(GetArea())

If !Inclui
	If cCampo $ "DWI_TABFRE,DWI_TIPTAB"
		DW7->(dbSetOrder(1))
		If DW7->(MsSeek(xFilial("DW7")+DWI->DWI_FILORI+DWI->DWI_NUMPRO))
			cRet := &("DW7->DW7"+Substr(cCampo,4))
		EndIf
	ElseIf cCampo == "DWI_NOMCLI"
		DW7->(dbSetOrder(1))
		If DW7->(MsSeek(xFilial("DW7")+DWI->DWI_FILORI+DWI->DWI_NUMPRO))
			If !Empty(DW7->DW7_CODCLI) .And. !Empty(DW7->DW7_LOJCLI)
				cRet := Posicione("SA1",1,xFilial("SA1")+DW7->DW7_CODCLI+DW7->DW7_LOJCLI,"A1_NOME")
			Else
				cCod  := Left(DW7->DW7_NUMPRO+Space(Len(SUS->US_COD )),Len(SUS->US_COD ))
				cLoja := Left(DW7->DW7_FILORI+Space(Len(SUS->US_LOJA)),Len(SUS->US_LOJA))
				cRet  := Posicione("SUS",1,xFilial("SUS")+cCod+cLoja,"US_NOME")
			EndIf
		EndIf
	EndIf
EndIf

RestArea( aAreaDW7 )
RestArea( aAreaDWI )

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMAW20VlDWK³ Autor ³Telso Carneiro         ³ Data ³14.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Preenche os campos de Valor / Percentual de Ajuste          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMAW20VlDWK()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMAW20VlDWK()

Local nPerAju := 0
Local nValAju := 0
Local cCampo  := ReadVar()

If cCampo $  "M->DWK_VLRMIN"                                
   nPerAju :=  ( M->DWK_VLRMIN / GdFieldGet('DWK_VALMIN',n) ) * 100
	GdFieldPut('DWK_PERMIN', nPerAju, n)
		
ElseIf cCampo $ "M->DWK_PERMIN" 
   nValAju := ( M->DWK_PERMIN * GdFieldGet('DWK_VALMIN',n) ) / 100		
	GdFieldPut('DWK_VLRMIN', nValAju, n) 				
		
ElseIf cCampo $ "M->DWK_VLREXC" 
	nPerAju :=  ( M->DWK_VLREXC / GdFieldGet('DWK_VALOR',n) ) * 100
	GdFieldPut('DWK_PERAJU', nPerAju, n)		

ElseIf cCampo $ "M->DWK_PERAJU" 
   nValAju := ( M->DWK_PERAJU * GdFieldGet('DWK_VALOR',n) )  / 100		
	GdFieldPut('DWK_VLREXC', nValAju, n) 				
		
EndIf 

Return ( .T. )                                                        


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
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
     
Private aRotina	:= {}

If	DW7->DW7_STATUS == StrZero(3,Len(DW7->DW7_STATUS)) //-- Aprovada // Nao pode alterar proposta
	aRotina	:= {	{ OemToAnsi("Pesquisar") ,"TmsXPesqui", 0, 1 ,0,.F.},;
						{ OemToAnsi("Visualizar"),"TMSAW20Mnt", 0, 2 ,0,NIL}}
Else
	aRotina	:= {	{ OemToAnsi("Pesquisar") ,"TmsXPesqui", 0, 1 ,0,.F.},;
						{ OemToAnsi("Visualizar"),"TMSAW20Mnt", 0, 2 ,0,NIL},;
						{ OemToAnsi("Alterar")   ,"TMSAW20Mnt", 0, 4 ,0,NIL},;
						{ OemToAnsi("Excluir")   ,"TMSAW20Mnt", 0, 5 ,0,NIL} }
EndIf

If ExistBlock("TMW20MNU")
	ExecBlock("TMW20MNU",.F.,.F.)
EndIf

Return(aRotina)

