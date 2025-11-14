#INCLUDE "MNTA095.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"

#DEFINE _nVERSAO 11 //Versao do fonte

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTA095  ³ Autor ³ Paulo Pego            ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Estrutura de Familia de bens                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA095                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNTA095()

Local nORDER, nRECNO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Guarda conteudo e declara variaveis padroes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aOldMenu := If(Type("asMenu") == "A",ACLONE(asMenu),{})
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

//Variaveis de TRB
Local cARQTEMP //Variavel que indica o arquivo de trabalho
Local aIndSTC     := fRetIndex( 1 )//Retorna os indices do TRB
Private cAliasSTC := GetNextAlias()//Seleciona novo alias para o TRB
Private aDBFSTC   := {} //Define os campos do TRB
Private aVETINR   := {} //Vetor utilizado na funcao NGCRIATRB

Private cPrograma := "MNTA095"
Private aGETS     := {}
Private cCadastro := OemToAnsi(STR0001) //"Estrutura PadrÆo"
Private aRotina   := MenuDef()
Private lTpModAlt := .f. //identifica que já havia bem padrao cadastrado antes de integrar com o frota e na alteração do registro chega a chave antiga 

Private lGFrota   := NGVERUTFR()
Private lStatus   := NGCADICBASE('T9_STATUS','A','ST9',.f.)
Private lSequeSTC := NGCADICBASE( "TC_SEQUEN","A","STC",.F. ) //Verifica se existe o campo TC_SEQUEN no dicionário ou base dados.

Private aFIELD := {}
Private aDBF := {}
Private aOrdStruct := {}

M->TC_TIPOEST := "F"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva area de trabalho.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOODALIAS := Alias()
nORDER    := IndexOrd()
nRECNO    := Recno()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do mBrowse                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("STC")
If(lGFrota,dbSetOrder(05),dbSetOrder(01))

//Define os campos que irao aparecer no mBrowse, como se utilizado um Alias de TRB, deve-se definir o tipo, tamanho, decimal e picture tambem
aAdd(aFIELD,{ STR0049 , "TC_FILIAL" , "C" , If( FindFunction( "FwSizeFilial" ) , FwSizeFilial() , 2 ) , 0 , "@!" }) //"Filial"
aAdd(aFIELD,{ STR0007 , "TC_CODBEM" , "C" , 16                                                         , 0 , "@!" }) //"Familia"
aAdd(aFIELD,{ STR0008 , "TC_NOME"   , "C" , 40                                                         , 0 , "@!" }) //"Nome"

If lGFrota//Caso tiver ambiente frota, adiciona tipo modelo ao browse
	aAdd( aFIELD , { STR0047 , "TC_TIPMOD"  , "C" , 10 , 0 , "@!" })//"Tipo Modelo"
	aAdd( aFIELD , { STR0008 , "TQR_DESMOD" , "C" , 20 , 0 , "@!" })//"Nome"
EndIf

//Monta o DBF do TRB
aDBFSTC   := { ;
				{ "TC_FILIAL" , "C" , If( FindFunction( "FwSizeFilial" ) , FwSizeFilial() , 2 ) , 0 } , ;
				{ "TC_CODBEM" , "C" , 16                                                         , 0 } , ;
				{ "TC_NOME"   , "C" , 40                                                         , 0 } ;
			  }
If lGFrota//Caso tiver ambiente frota, adiciona os campos de tipo modelo no DBF
	aAdd( aDBFSTC , { "TC_TIPMOD"  , "C" , 10 , 0 } )
	aAdd( aDBFSTC , { "TQR_DESMOD" , "C" , 20 , 0 } )
EndIf

//Monta arquivo de trabalho			
cARQTEMP  := NGCRIATRB( aDBFSTC , aIndSTC , cAliasSTC )
MNT95MTTRB()//Chama funcao para alimentar o TRB

//Posiciona no TRB para abrir o Browse
dbSelectArea( cAliasSTC )
dbSeek( xFilial( "STC" ) )
MBROWSE( 6 , 1 , 22 , 75 , ( cAliasSTC ) , aFIELD )//Passa o aFields para definir os campos que irao aparecer no Browse

NGDELETRB( cAliasSTC , cARQTEMP )//Deleta o TRB criado

Set Key VK_F9 To
DbselectArea("STC")
DbsetOrder(1)
Set Filter To
DbsetOrder(1)
Dbseek(xFILIAL('STC')) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
asMenu  := ACLONE(aOldMenu)
NGRETURNPRM(aNGBEGINPRM)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NG095PROCES ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Processamento de Estrutura                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA095, MNTA090                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NG095PROCES(cALIAS,nRECNO,nOPC)
Local nREC, lRET, cSequen, I := 0
Local nIndexTRB //Variavel que guarda o indice do TRB
Local aSUB := {OemToAnsi(STR0010),; //"Pesquisa"
               OemToAnsi(STR0011),; //"Visualiza‡Æo"
               OemToAnsi(STR0012),; //"InclusÆo"
               OemToAnsi(STR0013),; //"Altera‡Æo"
               OemToAnsi(STR0014)}  //"ExclusÆo"

Local cOldFiltro := STC->(dbFilter())
dbSelectArea("STC")
Set Filter To STC->TC_FILIAL = xFilial('STC') .And. TC_TIPOEST = 'F'

If IsInCallStack("MNTA095")
	If lGFrota
		dbSetOrder(05)
		dbSeek(xFilial("STC")+(cALIAS)->TC_CODBEM+(cALIAS)->TC_TIPMOD)
	Else
		dbSetOrder(01)
		dbSeek(xFilial("STC")+(cALIAS)->TC_CODBEM)
	EndIf
EndIf

Private oTREE, cCOMP, nFECHA := 0, lTRB := .F.
Private cFIRST := STC->TC_CODBEM, cSEQ := STC->TC_SEQRELA
Private cALI, cRET, nNIVEL
Private nINIC := STC->(Recno())
Private cPAI   := STC->TC_CODBEM
Private nOPCAO := nOPC
Private bCARGO,bcSEQ
Private oDLG95,oMenu
Private oBtn1, oBtn3, oBtn4, oBtn5, oBtn6, oBtn7
Private cNextSeq

Private oDesMod, cDesMod
Private oDESC, cDESC := Space(40)
Private cNGTIPMOD := If(lGFrota,STC->TC_TIPMOD," ")
Private aNewSeq   := {} //armazena todas as novas sequencias a serem utilizadas na rotina

If Type("lGFrota") <> "U"
	Private lGFrota := NGVERUTFR()
EndIf
   
bCARGO := {|| SUBSTR(oTREE:GETCARGO(),1,16)}
bcSEQ  := {|| SUBSTR(oTREE:GETCARGO(),17,5)}
cSEQ   := Space(Len(stc->tc_seqrela))

cTITULO := STR0015+aSUB[nOPC] //"Cadastro de Estrutura Padrao "

If lGFrota
	dbSelectArea("TQR")
	dbSetOrder(1)
	If dbSeek(xFilial("TQR")+cNGTIPMOD) .And. (nOPC!= 3)
		cDesMod := TQR->TQR_DESMOD
	EndIf
EndIf

dbSelectArea("ST6")
dbSetOrder(1)
If dbSeek(xFilial("ST6") + RTrim( cFIRST ) ) .And. (nOPC!= 3)
	cDESC := ST6->T6_NOME
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Arquivo de Trabalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("STC")
aDBF := STC->(DbStruct())
cARQ195  := CriaTrab(aDBF)                               
cIdx1095 := Left(cARQ195,7)+"A"
cIdx2095 := Left(cARQ195,7)+"B"  
cIdx3095 := Left(cARQ195,7)+"C"
cIdx4095 := Left(cARQ195,7)+"D"
cIdx5095 := Left(cARQ195,7)+"E"
cIdx6095 := Left(cARQ195,7)+"F"

dbUseArea(.T.,,cARQ195,"PAD",.F.,.F.)
IndRegua("PAD",cIdx1095,"TC_CODBEM+TC_COMPONE+TC_LOCALIZ",,,STR0044) //"Selecionando Registros..."
IndRegua("PAD",cIdx2095,"TC_COMPONE+TC_CODBEM+TC_SEQRELA",,,STR0044) //"Selecionando Registros..." 
IndRegua("PAD",cIdx3095,"TC_COMPONE+TC_SEQRELA",,,STR0044) //"Selecionando Registros..."  
IndRegua("PAD",cIdx4095,"TC_COMPONE+TC_LOCALIZ",,,STR0044) //"Selecionando Registros..."
IndRegua("PAD",cIdx5095,"TC_SEQRELA",,,STR0044) //"Selecionando Registros..."
IndRegua("PAD",cIdx6095,"TC_SEQSUP+TC_SEQRELA",,,STR0044) //"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cIdx1095 + OrdBagExt())
dbSetIndex(cIdx2095 + OrdBagExt())  
dbSetIndex(cIdx3095 + OrdBagExt())
dbSetIndex(cIdx4095 + OrdBagExt())
dbSetIndex(cIdx5095 + OrdBagExt())
dbSetIndex(cIdx6095 + OrdBagExt())

If nOPC == 3
   lTRB      := .F.
   cFIRST    := Space(16)
   cPAI      := Space(Len(ST6->T6_CODFAMI))
   cNGTIPMOD := Space(10)
Else
	dbSelectArea("STC")
	If lGFrota
		dbSetOrder(5)
		dbSeek(xFilial("STC")+cPAI+cNGTIPMOD)
		While !Eof() .And. STC->TC_FILIAL == xFilial("STC") .And.;
			STC->TC_CODBEM == cPAI .AND. STC->TC_TIPMOD == cNGTIPMOD
			
			
			If Empty(STC->TC_SEQSUP)
				aArea  := STC->(GetArea())
				cBEMP  := STC->TC_CODBEM
				cCOMP  := STC->TC_COMPONE
				nNIVEL := STC->TC_SEQRELA
				lTRB   := .T.
				cKey   := STC->TC_CODBEM + STC->TC_COMPONE + STC->TC_SEQRELA
				
				dbSelectArea("PAD")
				dbSetOrder(01)
				If !PAD->(dbSeek(cKey))
					dbSelectArea("PAD")
					RecLock("PAD",.T.)
					For i := 1 To Fcount()
						cFIEL1   := "PAD->" + STC->(FIELDNAME(i))
						cFIEL2   := "STC->" + STC->(FIELDNAME(i))
						&cFIEL1. := &cFIEL2.
					Next i
					MsunLock("PAD")
					
					cSequen := STC->TC_SEQRELA
					dbSelectArea("STC")
					dbSetOrder(7)
					If dbSeek(xFilial('STC')+cSequen)
						NGMARTRB095(cSequen)
	            EndIf
	         EndIf
				RestArea(aArea)
			EndIf
			
			STC->(dbSkip())
		End
	Else
		dbsetOrder(1)
		dbseek(xFilial("STC")+cPAI)
		While !Eof() .And. STC->TC_FILIAL == xFILIAL("STC") .And.;
			STC->TC_CODBEM == cPAI
			
			aArea  := STC->(GetArea())
			cBEMP  := STC->TC_CODBEM
			cCOMP  := STC->TC_COMPONE
			nNIVEL := STC->TC_SEQRELA
			lTRB   := .T.
			cKey   := STC->TC_CODBEM + STC->TC_COMPONE + STC->TC_SEQRELA
			
			dbSelectArea("PAD")
			dbSetOrder(01)
			If !PAD->(Dbseek(cKey))
				dbSelectArea("PAD")
				RecLock("PAD",.T.)
				For i := 1 To Fcount()
					cFIEL1   := "PAD->" + STC->(FIELDNAME(i))
					cFIEL2   := "STC->" + STC->(FIELDNAME(i))
					&cFIEL1. := &cFIEL2.
				Next i
				MsunLock("PAD")
				
				cSequen := STC->TC_SEQRELA
				
				If lSequeSTC //Verifica se existe o campo TC_SEQUEN no dicionário ou base dados.
					PAD->TC_SEQUEN := STC->TC_SEQUEN
					Mnt090AdFi( STC->TC_CODBEM,STC->TC_COMPONE,STC->TC_SEQUEN ) //Adiciona filhos no array para controle da árvore ordenada
				EndIf
				
				dbSelectArea("STC")
				dbSetOrder(7)
				If dbSeek(xFilial('STC')+cSequen)
					NGMARTRB095(cSequen)
				EndIf
			EndIf
			RestArea(aArea)
			dbSkip()
		End
	EndIf
EndIf

lRET  := .F.
cLOC1 := " "
cLOC2 := " "
cLOC3 := " "
lTREE := .F.

ST6->(dbSeek(xFilial("ST6")))
DEFINE FONT NgFont NAME "Courier New" SIZE 6, 0

DEFINE MSDIALOG oDLG95 FROM  06,6 To 339,537 TITLE cTITULO PIXEL
	
	bCLICK := {|| CLICH95() }
	bMOVE := {|| MNT095MOVE(EVAL(bCARGO),EVAL(bcSEQ))}
	lOPT := (nOPC == 3)
	lOPTMod := (nOPC == 3)
	If Empty(cNGTIPMOD) .And. (nOPC == 4)
		lOPTMod := .t.	
		lTpModAlt := .t.
	EndIf
	
	@ 09,008 SAY OemToAnsi(STR0016) SIZE 37,7 OF oDLG95 PIXEL //"Codigo:"
	lTemTPM := .F.
	If lGFrota         
		lTemTPM := .T.
		@ 07,035 MSGET cPAI  SIZE 48, 08 OF oDLG95 PIXEL When (lopt) VALID ChkPai(cPai) Picture "@!" F3 "ST6" HASBUTTON
		@ 07,100 MSGET oDESC VAR cDESC SIZE 160,08 OF oDLG95 PIXEL When .F.
		@ 25,008 SAY OemToAnsi(STR0045) SIZE 37,7 OF oDLG95 PIXEL  //Modelo:
		@ 23,035 MSGET cNGTIPMOD  SIZE 48, 08 OF oDLG95 PIXEL When (loptMod) VALID ChkMod(cNGTIPMOD) .and. CHKPAI95(cPAI) Picture "@!" F3 "TQR" HASBUTTON
		@ 23,100 MSGET oDesMod VAR cDesMod SIZE 160,08 OF oDLG95 PIXEL When .F.
	Else
		@ 07,035 MSGET cPAI  SIZE 48, 08 OF oDLG95 PIXEL When (lopt) VALID ChkPai(cPai) .And. CHKPAI95(cPAI) F3 "ST6" HASBUTTON
		@ 07,100 MSGET oDESC VAR cDESC SIZE 160,08 OF oDLG95 PIXEL When .F.
	EndIf
	
	@ 155,02 SAY OLOC951 VAR cLOC1 SIZE 048, 08 OF oDLG95 PIXEL
	@ 155,36 SAY oLOC952 VAR cLOC2 SIZE 048, 08 OF oDLG95 PIXEL
	@ 155,90 SAY oLOC953 VAR cLOC3 SIZE 348, 08 OF oDLG95 PIXEL
	
	If STR(nOPC,1) $ "2"
		oBtn1 := sButton():New(137, 138, 15, {||NGINFILH095(2)}, oDlg95, .F., Nil, Nil)  //visualizar
		oBtn6 := sButton():New(137, 196, 01, {||lRET := .T.,oDLG95:END()}, oDlg95, .T., Nil, Nil)  //ok
	ElseIf STR(nOPC,1) $ "3/4"
		oBtn3 := sButton():New(137, 109, 04, {||NGINFILH095(3)}, oDlg95, (nOpc == 4), Nil, Nil)  //incluir
		oBtn4 := sButton():New(137, 138, 11, {||NGINFILH095(4)}, oDlg95, .F., Nil, Nil)  //editar
		oBtn5 := sButton():New(137, 167, 03, {||NGINFILH095(5)}, oDlg95, .F., Nil, Nil)  //excluir
		oBtn6 := sButton():New(137, 196, 01, {||If(CHKPAD95(cPAI),EVAL({|| lRET := .T.,oDLG95:END()}), lRET := .F.)}, oDlg95, .T., Nil, Nil)  //ok
	ElseIf nOPC == 5
		oBtn6 := sButton():New(137, 196, 01, {||lRET := .T.,oDLG95:END()}, oDlg95, .T., Nil, Nil)  //ok
	EndIf
	
	oBtn7 := sButton():New(137, 225, 02, {||oDLG95:END()}, oDlg95, .T., Nil, Nil)  //cancelar
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza a montagem da estrutura oTree                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GENTREE95()
	
	If IsInCallStack("MNTA095")
		NGPOPUP(asMenu,@oMenu)
		oDlg95:bRClicked:= { |o,x,y| oMenu:Activate(x,y,oDlg95)}
	EndIf

If lGFrota       
	ACTIVATE MSDIALOG oDLG95 VALID NaoVazio(cNGTIPMOD) .And. !fTreeVazia() CENTERED
Else
	ACTIVATE MSDIALOG oDLG95 VALID NaoVazio(cPAI) .And. !fTreeVazia() CENTERED
EndIf

If STR(nOPC,1) $ "5"
	dbSelectArea("PAD")
	dbGoTop()
	While PAD->(!Eof())
		RecLock("PAD",.F.)
		dbDelete()
		MsUnLock("PAD")
		PAD->(dbSkip())
	EndDo
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza arquivo STC com alteracoes realizadas na rotina    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRET
	NGATUES95()
EndIf

dbSelectArea("PAD")
Use
FErase(cARQ195  + GetDbExtension())
FErase(cIdx1095 + OrdBagExt())
FErase(cIdx2095 + OrdBagExt())
FErase(cIdx3095 + OrdBagExt())
FErase(cIdx4095 + OrdBagExt())
FErase(cIdx5095 + OrdBagExt())
FErase(cIdx6095 + OrdBagExt())

DbselectArea("STC")
Set Filter To &(cOldFiltro)
If IsInCallStack("MNTA095")
	If(lGFrota,dbSetOrder(05),dbSetOrder(01))
	If nOPC == 5
	   dbSeek(xFilial("STC"))
	Else
	   dbGoTo(nINIC)
	Endif
	
	nIndexTRB := fPesqIndex()//Salva o indice atual do TRB
	//Caso chamado via MNTA095, chama funcao para refazer os itens do Browse, pois podem ter sido alterados
	MNT95MTTRB( If( nIndexTRB == 1 , ;
				STC->TC_FILIAL + STC->TC_CODBEM + If( lGFrota , STC->TC_TIPMOD , "" ) , ;
				STC->TC_FILIAL + If( lGFrota , STC->TC_TIPMOD , "" ) + STC->TC_CODBEM ) , ;
				nIndexTRB )
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GENTREE95   ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³CRIA O OBJETO oTREE QUE GERENCIA OS NIVEIS                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA095                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GENTREE95()

Local oMenu
Local cDESC	:= Space(40)
Local aItens	:= {}
Local nI		:= 0

lTRB := .F.

If lTREE
	oTREE:END()
	lTREE := .F.
EndIf

oTREE := dbTree():New(045,012,132,252,oDLG95,{|| MNT095MOVE(EVAL(bCARGO),EVAL(bcSEQ))},,.T.)

NGPOPUP(asMenu,@oMenu)
oTree:bRClicked:= { |o,x,y| oMenu:Activate(x-390,y-450,oTree)}

dbSelectArea("ST6")
dbSetOrder(01)
If dbSeek(xFILIAL("ST6")+ RTrim( cFIRST) ) .And. !Empty(cFIRST)
	cDESC := ST6->T6_NOME
EndIf

dbSelectArea("PAD")
dbSetOrder(1)
lTRB := dbSeek(cFIRST)
cSEQ := PAD->TC_SEQRELA
cLOC := PAD->TC_LOCALIZ

If lTRB
	cPRODESC := cFIRST+' - '+cDESC
	DBADDTREE oTREE PROMPT cPRODESC OPENED RESOURCE "FOLDER5", "FOLDER6" CARGO cFIRST+cSEQ+cLOC
	
	If lSequeSTC //Verifica se existe o campo TC_SEQUEN no dicionário ou base dados.
	
		While !EoF() .And. Alltrim(PAD->TC_CODBEM) == Alltrim(cFIRST)
		
			nREC		:= RECNO()
	      	cCOMP		:= PAD->TC_COMPONE
	      	cITEM		:= IF(ST6->(dbSeek(xFILIAL("ST6") + RTrim( cCOMP ) )),ST6->T6_NOME," ")
	      	cSEQ		:= PAD->TC_SEQRELA
	      	cLOC		:= PAD->TC_LOCALIZ
	      	cPRODESC	:= If(!Empty(cLOC),cCOMP+' - '+Alltrim(cITEM)+' - '+cLOC,cCOMP+' - '+cITEM)

			aAdd( aItens,{ cCOMP,cITEM,cSEQ,cLOC } )
			
			Dbgoto(nREC)
	      	Dbskip()
	      	
		End While
		
		// Ordena itens antes de exibir na árvore
		aItens := aSort( aItens,,,{ |x,y| x[3] < y[3] } )
		
		For nI := 1 To Len( aItens )

			cCOMP := aItens[nI][1] //Componente
			cITEM := aItens[nI][2] //Item
			cSEQ  := aItens[nI][3] //Sequência
			cLOC  := aItens[nI][4] //Localização
			
			Dbselectarea( "PAD" )
			dbSetOrder( 06 )
			If dbSeek( cSEQ )
		  		NGMARTRE095( cCOMP,cSEQ,cLOC )
			Else
				cPRODESC := If(!Empty(cLOC),cCOMP+' - '+Alltrim(cITEM)+' - '+cLOC,cCOMP+' - '+cITEM)
				
			   	DBADDITEM oTREE PROMPT cPRODESC RESOURCE "FOLDER5" CARGO cCOMP+cSEQ+cLOC
			EndIf

		Next nI
	
	Else
	
		While PAD->(!Eof()) .And. Alltrim(PAD->TC_CODBEM) == Alltrim(cFIRST)
			aArea    := PAD->(GetArea())
			cCOMP    := PAD->TC_COMPONE
			cITEM    := IF(ST6->(dbSeek(xFILIAL("ST6")+ RTrim( cCOMP ) )),ST6->T6_NOME," ")
			cSEQ     := PAD->TC_SEQRELA
			cLOC     := PAD->TC_LOCALIZ
			cPRODESC := If(!Empty(cLOC),cCOMP+' - '+Alltrim(cITEM)+' - '+cLOC,cCOMP+' - '+cITEM)
			dbSelectArea("PAD")
			dbSetOrder(06)
			If dbSeek(cSEQ)
				NGMARTRE095(cCOMP,cSEQ,cLOC)
			Else
				DBADDITEM oTREE PROMPT cPRODESC RESOURCE "FOLDER5" CARGO cCOMP+cSEQ+cLOC
			EndIf
			PAD->(RestARea(aArea))
			PAD->(dbSkip())
		End While
	
	EndIf
	
	DBENDTREE oTREE	
EndIf

oTREE:REFRESH()
oTREE:TREESEEK(cFIRST)
oDLG95:REFRESH()

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGMARTRE095 ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca Itens filhos na estrutura - Funcao Recursiva         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGMARTRE095(cPAI,cNIV,cLOCAL)
Local aArea

dbSelectArea("ST6")
dbSetOrder(1)
dbSeek(xFilial("ST6")+ RTrim( cPAI ) )
cDESCPAI := SubStr(ST6->T6_NOME,1,40)
cPRODESC := If(!Empty(cLOCAL),cPAI+' - '+Alltrim(cDESCPAI)+' - '+cLOCAL,cPAI+' - '+cDESCPAI)

DBADDTREE oTREE PROMPT cPRODESC OPENED RESOURCE "FOLDER5", "FOLDER6" CARGO cPAI+cNIV+cLOCAL
	
	dbSelectArea("PAD")
	While !PAD->(Eof()) .And. PAD->TC_SEQSUP == cNIV //PAD->TC_CODBEM == cPAI
		aArea := PAD->(GetArea())
		cCOMP := PAD->TC_COMPONE
		cITEM := IF(ST6->(dbSeek(xFilial("ST6") + RTrim( cCOMP ) )),ST6->T6_NOME, " " )
		cSEQ  := PAD->TC_SEQRELA
		cLOC  := PAD->TC_LOCALIZ
		dbSelectArea("PAD")
		If dbSeek(PAD->TC_SEQRELA)
			NGMARTRE095(cCOMP,cSEQ,cLOC)
		Else
			cPRODESC := If(!Empty(cLOC),cCOMP+' - '+Alltrim(cITEM)+ ' - '+cLOC,cCOMP+' - '+cITEM)
			DBADDITEM oTREE PROMPT cPRODESC RESOURCE "FOLDER5" CARGO cCOMP+cSEQ+cLOC
		EndIf
		dbSelectArea("PAD")
		RestArea(aArea)
		dbSkip()
	End

DBENDTREE oTREE
oTREE:REFRESH()
oTREE:SETFOCUS()
oDLG95:REFRESH()
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGMARTRB095 ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclui no arquivo de trabalho os itens filhos              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGMARTRB095(cNivPai)
Local nREC2,cFIEL1,cFIEL2,i := 0
Local cSequen, aArea

dbSelectArea("STC")
dbSetOrder(7)
While !Eof() .And. STC->TC_FILIAL == xFILIAL("STC") .And. STC->TC_SEQSUP == cNivPai
	
   aArea  := STC->(GetArea())
   cCOMP  := STC->TC_COMPONE
   nNIVEL := STC->TC_SEQRELA
	cKey   := STC->TC_CODBEM + STC->TC_COMPONE + STC->TC_SEQRELA
	dbSelectArea("PAD")
	dbSetOrder(01)
	If !PAD->(Dbseek(cKey))
		RecLock("PAD",.T.)
		For i := 1 To Fcount()
			cFIEL1   := "PAD->" + STC->(FIELDNAME(i))
			cFIEL2   := "STC->" + STC->(FIELDNAME(i))
			&cFIEL1. := &cFIEL2.
		Next i
		
		If lSequeSTC //Verifica se existe o campo TC_SEQUEN no dicionário ou base dados.
			PAD->TC_SEQUEN := STC->TC_SEQUEN
			Mnt090AdFi( STC->TC_CODBEM,STC->TC_COMPONE,STC->TC_SEQUEN ) //Adiciona filhos no array para controle da árvore ordenada.
		EndIf
		MsunLock("PAD")

      	cSequen := STC->TC_SEQRELA
		dbSelectArea("STC")
		dbSetOrder(7)
		If dbSeek(xFilial('STC')+cSequen)
			NGMARTRB095(cSequen)
		EndIf
	EndIf
	RestArea(aArea)
	dbSkip()
End
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CHKPAI95    ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validaca codigo do pai ao digitar codigo pai/tipo modelo    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cPai - codigo informado para o pai                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA095                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CHKPAI95(cPai)
	
	Local aAreaSTC := STC->(GetArea())
	Local lFOUND := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste codigo valido                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ST6->(dbSeek(xFilial("ST6") + RTrim( cPai ) ))
		HELP(" ",1,"CODNEXIST")
		Return .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste se o bem esta cadastrado em outra estrutura como pai   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPai := cPai+Space( TAMSX3("TC_CODBEM")[1]-TAMSX3("T6_CODFAMI")[1] )
	
	dbSelectArea("STC")
	If lGFrota
		dbSetOrder(5)
		dbSeek(xFilial("STC")+cPai+cNGTIPMOD)
		While !Eof() .And. STC->TC_FILIAL == xFilial("STC") .And. STC->TC_CODBEM == cPai .And. STC->TC_TIPMOD == cNGTIPMOD
			lFOUND := STC->TC_TIPOEST = 'F' .And. Empty(STC->TC_SEQSUP)
			If lFOUND
				Exit
			EndIf
			STC->(dbSkip())
		EndDo
	Else
		dbSetOrder(1)
		dbSeek(xFilial("STC")+cPai)
		While !Eof() .And. STC->TC_FILIAL == xFilial("STC") .And. STC->TC_CODBEM == cPai
			lFOUND := STC->TC_TIPOEST = 'F' .And. Empty(STC->TC_SEQSUP)
			If lFOUND
				Exit
			EndIf
			STC->(dbSkip())
		EndDo
	EndIf
	
	dbSelectArea("PAD")
	dbSetOrder(1)
	If lFOUND
		HELP(" ",1,"A090JAEPAI")
		Return .F.
	EndIf
	
	cDESC := ST6->T6_NOME
	oDESC:REFRESH()
	
	If !lTpModAlt .Or. !lTemTPM 
		cFIRST   := cPAI
		cPRODESC := cPAI+' - '+cDESC
		DBADDTREE oTREE PROMPT cPRODESC OPENED RESOURCE "FOLDER5", "FOLDER6" CARGO cPAI+Space(TAMSX3("TC_LOCALIZ")[1]+TAMSX3("TC_SEQRELA")[1])
		DBENDTREE oTREE
		
		oTREE:REFRESH() 
		oTREE:SETFOCUS()
		lOPT := .F.      
		lOPTMod := .F.
	EndIf
	
	RestArea(aAreaSTC)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGINFILH095 ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Operacoes basicas da estrutura (incluir, alterar, etc.)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.nOPC - operacao a ser executada (2,3,4 ou 5)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MNTA095                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGINFILH095(nOPC)

Local oDLG952, oMenu, lRET := .F.
Local cITEM, cPROD, cCOD, nPOS, cCODIGO
Local aSUB := {OemToAnsi(STR0010) ,; //"Pesquisa"
               OemToAnsi(STR0011) ,; //"Visualiza‡Æo"
               OemToAnsi(STR0012) ,; //"InclusÆo"
               OemToAnsi(STR0013) ,; //"Altera‡Æo"
               OemToAnsi(STR0014) }  //"ExclusÆo"
Local cWhen := NGSEEKDIC("SX3","TC_MANUATI",2,"X3_WHEN")
Private cLOCA
Private aCONTADO := {"S","N"}, aCOMPONE := {"S","N"}, aOBRIGAT := {"S","N"}
Private nVALUE, nMANUT, nOBRIG
Private dNGDATAEP

cCODIGO  := SubStr(oTREE:GetCargo(),1,16)

If STR(nOPC,1) $ "2/4/5" .And. cCODIGO == cPAI
	Return .T.
ElseIf nOPC == 3
	cITEM     := Space(Len(ST6->T6_CODFAMI))
	cPROD     := Space(40)
	cLOCA     := Space(6)
	cOLDLOCA  := Space(6)
	cNOMLOCA  := Space(40)
	cCONTADO  := Space(3)
	dNGDATAEP := DDataBase
	nVALUE    := 1
	nOBRIG    := 1
	nMANUT    := 1
Else
	cCOD      := EVAL(bCARGO)
	cSEQ      := EVAL(bcSEQ)
	cITEM     := cCOD
	cPROD     := NGSEEK("ST6", RTrim( cITEM ) ,1,"T6_NOME")
	dNGDATAEP := PAD->TC_DATAINI
	cLOCA     := PAD->TC_LOCALIZ
	cOLDLOCA  := PAD->TC_LOCALIZ
	cCONTADO  := PAD->TC_CONTADO
	nVALUE    := IF(PAD->TC_CONTADO =="S",1,2)
	nOBRIG    := IF(PAD->TC_OBRIGAT =="S",1,2)
	nMANUT    := IF(PAD->TC_MANUATI =="S",1,2)
	
	TPS->(dbSeek(xFILIAL("TPS")+cLOCA))
	cNOMLOCA := TPS->TPS_NOME
	dbSetOrder(1)
EndIf

cTITULO := STR0017+aSUB[nOPC]+STR0018 //"Estrutura PadrÆo - "###" Componente"
DEFINE MSDIALOG oDLG952 FROM  06,6 To 299,537 TITLE OEMTOANSI(cTITULO) PIXEL
	
	@ 06,05 To 036, 262 LABEL "" OF oDLG952  PIXEL
	@ 12,10 SAY OEMTOANSI(IF(M->TC_TIPOEST == "B",STR0019,STR0020)) SIZE 37,7 OF oDLG952 PIXEL //"Bem:"###"Familia:"
	@ 39,05 To 115,262 LABEL "" OF oDLG952  PIXEL
	
		@ 20,10 MSGET cITEM SIZE 42,10 OF oDLG952 PIXEL F3 "ST6" VALID CHKFILHO95(cITEM,@cPROD) PICTURE "@!" WHEN (STR(nOPC,1) $ "3") HASBUTTON
	@ 12,87 SAY OEMTOANSI(STR0021) SIZE 37,7 OF oDLG952 PIXEL //"Descri‡Æo:"
	@ 20,87 MSGET oPROD var cPROD SIZE 120,10 OF oDLG952 PIXEL WHEN .F.
	
	@ 47,10 SAY OEMTOANSI(STR0022) SIZE 34, 7 OF oDLG952 PIXEL //"Localiza‡Æo:"
	@ 56,10 MSGET cLOCA SIZE 30,10 OF oDLG952 PIXEL VALID CHKLOCA95(cLOCA,nOPC,cOLDLOCA,cITEM) PICTURE "@!" WHEN (STR(nOPC,1) $ "3") F3 "TPS" HASBUTTON
	@ 56,87 GET oNOMLOCA VAR cNOMLOCA SIZE 120, 10 OF oDLG952 PIXEL WHEN .F.
	
	@ 82,10 SAY STR0023 SIZE 22,7 OF oDLG952 PIXEL //"Data..:"
	@ 91,10 MSGET dNGDATAEP SIZE 50,10 OF oDLG952 PIXEL VALID !Empty(dNGDATAEP) WHEN (STR(nOPC,1) $ "3/4") HASBUTTON
	
	@ 82,87 To 110,120 LABEL STR0024 OF oDLG952  PIXEL //"Contador"
	@ 89,92 RADIO oRAD VAR nVALUE ITEMS STR0025, STR0026 WHEN (STR(nOPC,1) $ "3/4") 3D SIZE 20,10 PIXEL //"&Sim"###"&Nao"
	
	If M->TC_TIPOEST == "F"
		@ 82,134 To 110,167 LABEL STR0027 OF oDLG952 PIXEL //"Obrigatorio"
		@ 89,138 RADIO oRAD VAR nOBRIG ITEMS STR0025,STR0026 WHEN (STR(nOPC,1) $ "3/4") 3D SIZE 20,10 PIXEL //"&Sim"###"&Nao"
		
		@ 82,181 To 110,214 LABEL STR0028 OF oDLG952  PIXEL //"Bem Ativo"
		@ 89,186 RADIO oRAD VAR nMANUT ITEMS STR0025, STR0026 WHEN (STR(nOPC,1) $ "3/4") 3D SIZE 20,10 PIXEL //"&Sim"###"&Nao"
		oRAD:bWhen := {|| (STR(nOPC,1) $ "3/4") .And. If(Empty(cWhen),.T.,&cWhen)}
	EndIf
	
	If STR(nOPC,1) $ "3/4"
	   DEFINE SBUTTON FROM 122,200 TYPE 1 ENABLE OF oDLG952 ACTION (lRet := fChkComp(cITEM,cLOCA),If(lRet,oDLG952:END(),Nil))
	ElseIf nOPC == 5
	   DEFINE SBUTTON FROM 122,200 TYPE 1 ENABLE OF oDLG952 ACTION (lRET := .T.,oDLG952:END())
	Endif
	
	DEFINE SBUTTON FROM 122,230 TYPE 2 ENABLE OF oDLG952 ACTION (lRET := .F.,oDLG952:END())
	NGPOPUP(asMenu,@oMenu)
	oDlg952:bRClicked:= { |o,x,y| oMenu:Activate(x,y,oDlg952)}
	
ACTIVATE MSDIALOG oDLG952 CENTERED

If nOPC == 2
   Return .T.
ElseIf lRET .And. (STR(nOPC,1) $ "3/4" )
	cSEQ := EVAL(bcSEQ)
	
	If nOPC == 3
		NGSEGTREE095(cITEM+Space(TAMSX3("TC_CODBEM")[1]-TAMSX3("T6_CODFAMI")[1]),Nil,cLOCA,cSEQ,nOPC)
		
		If lSequeSTC //Verifica se existe o campo TC_SEQUEN no dicionário ou base dados.
      		Mnt090AdFi( PAD->TC_CODBEM,PAD->TC_COMPONE,PAD->TC_SEQUEN ) //Adiciona filhos no array para controle da árvore ordenada.
		EndIf
		
	ElseIf nOPC == 4
		RecLock("PAD",.F.)
		cSEQ := EVAL(bcSEQ)
		cCOD := SUBSTR(cITEM + Space(16),1,16)
		PAD->TC_LOCALIZ := cLOCA
		PAD->TC_DATAINI := dNGDATAEP
		PAD->TC_CONTADO := aCONTADO[nVALUE]
		PAD->TC_MANUATI := aCOMPONE[nMANUT]
		PAD->TC_OBRIGAT := aOBRIGAT[nOBRIG]
		MsUnLock("PAD")
	EndIf
	oTREE:REFRESH()
	oTREE:SETFOCUS()
	
ElseIf lRET .And. (STR(nOPC,1) $ "5")
	NGSEGTREE095(PAD->TC_COMPONE,PAD->TC_SEQRELA,Nil,Nil,nOPC)
	
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fChkComp    ³ Autor ³Felipe Nathan Welter ³ Data ³ 18/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a inclusao/alteracao de um componente na estrutura   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA095                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fChkComp(cITEM,cLOCA)
	Local lRet := .T.
	Local aArea := PAD->(GetArea())
	Local cCODIGO := SubStr(oTREE:GetCargo(),1,16)
	Local cSEQUEN := SubStr(oTREE:GetCargo(),17,5)
	
	//nao permite a inclusao de dois componentes com mesmo codigo e localizacao no mesmo nivel, com mesmo pai
	dbSelectArea("PAD")
	dbSetOrder(01)
	cITEM += Space( TAMSX3("TC_CODBEM")[1]-TAMSX3("T6_CODFAMI")[1] )	
	dbSeek(cCODIGO+cITEM+cLOCA)
	While cCODIGO == PAD->TC_CODBEM .And. cITEM == PAD->TC_COMPONE .And. cLOCA == PAD->TC_LOCALIZ
		If PAD->TC_SEQSUP == cSEQUEN
			MsgInfo(STR0046,OemToAnsi(STR0031))  //"Já existe componente com mesma família e localização neste nível."##"ATEN€ÇO"
			lRet := .F.
			Exit
		EndIf
		PAD->(dbSkip())
	EndDo
	PAD->(RestArea(aArea))
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CHKFILHO95  ³ Autor ³ Paulo Pego          ³ Data ³ 28/10/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a digitacao do codigo da familia (componente)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CHKFILHO95(cITEM, cPROD)
	Local cKey := cITEM+Space(Len(STC->TC_CODBEM)-Len(cITEM))
	Local cPAISU := SubStr(oTREE:GetCargo(),1,16)
	
	If !ST6->(dbSeek(xFilial('ST6') + RTrim( cITEM ) ))
		Help(" ",1, "CODNEXIST")
		Return .F.
	EndIf
	
	If cKey = Substr(cFIRST,1,Len(STC->TC_CODBEM)) .Or. cKey = cPAISU
		Help(" ",1,"A090CODPAI")
		Return .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Consiste se o bem esta cadastrado em outra estrutura           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("STC")
	dbSetOrder(3)
	If dbSeek(xFilial('STC')+cKey)
		While !Eof() .And. STC->TC_FILIAL = xFilial('STC') .And. STC->TC_CODBEM = cKey
			If STC->TC_TIPOEST == "B"
				Help(" ",1,"A090NODES2",,cKey,2,26)
				dbSetOrder(1)
				Return .F.
			EndIf
			dbSkip()
		End
	EndIf
	
	dbsetOrder(1)
	cPROD := ST6->T6_NOME
	oPROD:Refresh()
	
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CHKLOCA95   ³ Autor ³ Paulo Pego          ³ Data ³ 28/10/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida localizacao informada e preenche descricao           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA095                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CHKLOCA95(cLOCA,nOPC,cOLDLOCA,cVITEM1)
	Local lRETOR := .T.
	cNomLoca := Space(40)
	If !Empty(cLoca)
		If !TPS->(Dbseek(xFilial("TPS")+cLOCA))
			HELP(" ",1, "REGNOIS")
			lRETOR := .F.
		Else
			dbSelectArea("PAD")
			dbSetOrder(4)
			If dbSeek(cVITEM1+cLOCA)
				Help(" ",1, "LOCALJAEXI")
				lRETOR := .F.
			Else
				cNOMLOCA := TPS->TPS_NOME
			EndIf
		EndIf
	EndIf
	oNOMLOCA:Refresh()
Return lRETOR

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGATUES95   ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o arquivo de Estrutura (STC) basedo no arquivo de  ³±±
±±³          ³no arquivo de Trabalho (PAD)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA095                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGATUES95()

Local lFirst  := .t., OldSeq
Local lFound  := .F.
Local nX

Set Delete Off //considera registros deletados

//refaz todas as sequencias utilizadas na rotina
//para que nao haja inconsistencia de base
For nX := 1 To Len(aNewSeq)
	cNextSeq := fNextSeq(If(nX==1,Nil,cNextSeq))
	aNewSeq[nX,2] := cNextSeq
Next aNewSeq

dbSelectArea("PAD")
dbGoTop()

While !Eof()
	If !Deleted()
		Set Delete On
		dbSelectArea("STC")
		
		lFound := .F.
		
		//Procura se registro ja existe na STC
		If lGFrota
			dbSetOrder(5)
			dbSeek(xFilial('STC') + PAD->TC_CODBEM + PAD->TC_TIPMOD + PAD->TC_COMPONE)
			While !Eof() .And. STC->TC_FILIAL  == xFilial('STC') .And.;
					STC->TC_CODBEM  == PAD->TC_CODBEM .And.;
					STC->TC_TIPMOD  == PAD->TC_TIPMOD .and.;
					STC->TC_COMPONE == PAD->TC_COMPONE
			
				If !Deleted()
					If M->TC_TIPOEST == "B"
						lFound := .T.
						Exit
					Else
						If PAD->TC_LOCALIZ == STC->TC_LOCALIZ .And. PAD->TC_SEQRELA == STC->TC_SEQRELA
							lFound := .T.
							Exit
						EndIf
					EndIf
				EndIf
				
            dbSkip()
			EndDo
      Else
			dbSetOrder(1)
			dbSeek(xFilial('STC') + PAD->TC_CODBEM + PAD->TC_COMPONE)
			While !Eof() .And. stc->tc_filial  == xFilial('STC') .And.;
					STC->TC_CODBEM == PAD->TC_CODBEM .And.;
            	STC->TC_COMPONE == PAD->TC_COMPONE
            	
				If !Deleted()
					If M->TC_TIPOEST == "B"
						lFound := .T.
						Exit
					Else
						If PAD->TC_LOCALIZ == STC->TC_LOCALIZ .And. PAD->TC_SEQRELA == STC->TC_SEQRELA
							lFound := .T.
							Exit
						EndIf
					EndIf
				EndIf
				
            dbSkip()
			EndDo
		EndIf
		
		//Inclui/altera registro na STC conforme PAD
		If !lFound
			RecLock("STC",.T.)
			Replace TC_FILIAL  with xFilial('STC')
			Replace TC_TIPOEST with M->TC_TIPOEST
			Replace TC_CODBEM  with PAD->TC_CODBEM
			Replace TC_COMPONE with PAD->TC_COMPONE
			
			If lGFrota
				Replace TC_TIPMOD with PAD->TC_TIPMOD
			EndIf
			
			If lSequeSTC //Verifica se existe o campo TC_SEQUEN no dicionário ou base dados.
				Mnt090AdFi( PAD->TC_CODBEM,PAD->TC_COMPONE ) //Adiciona filhos no array para controle da árvore ordenada.
				STC->TC_SEQUEN := Mnt090RtSq( STC->TC_CODBEM,STC->TC_COMPONE ) //Função que retorna o sequencial do componente na estrutura.
			EndIf
			
			nX := aSCan(aNewSeq,{|x| x[1] == PAD->TC_SEQRELA})
			Replace TC_SEQRELA with If(nX>0,aNewSeq[nX,2],PAD->TC_SEQRELA)
			nX := aSCan(aNewSeq,{|x| x[1] == PAD->TC_SEQSUP})
			Replace TC_SEQSUP with If(nX>0,aNewSeq[nX,2],PAD->TC_SEQSUP)
			
		Else
			RecLock("STC",.F.)
		EndIf
		
		If lGFrota  
			If Empty(TC_TIPMOD)               
				If !Empty(cNGTIPMOD)
					Replace TC_TIPMOD with cNGTIPMOD
				EndIf  
			EndIf    
		EndIf
		
      Replace TC_LOCALIZ with PAD->TC_LOCALIZ
      Replace TC_DATAINI with PAD->TC_DATAINI
      Replace TC_CONTADO with PAD->TC_CONTADO
      Replace TC_MANUATI with PAD->TC_MANUATI
      Replace TC_OBRIGAT with PAD->TC_OBRIGAT
      MsunLock("STC")
      
      If lFirst
         nINIC := Recno()
         lFirst := .F.
      Endif
      
	Else
		
		Set Delete On
		dbSelectArea("STC")
		
		If lGFrota
			dbSetOrder(5)
			dbSeek(xFilial('STC') + PAD->TC_CODBEM + PAD->TC_TIPMOD + PAD->TC_COMPONE)
			
			While !Eof() .And. STC->TC_FILIAL  == xFilial('STC') .And.;
					STC->TC_CODBEM  == PAD->TC_CODBEM .And.;
					STC->TC_TIPMOD  == PAD->TC_TIPMOD .and.;
					STC->TC_COMPONE == PAD->TC_COMPONE
					
				If !Deleted() .And. STC->TC_LOCALIZ == PAD->TC_LOCALIZ .And. PAD->TC_SEQRELA == STC->TC_SEQRELA
					RecLock("STC",.F.)
					dbDelete()
					MsunLock("STC")
				EndIf
				dbSkip()
			EndDo
		Else
			dbsetOrder(1)
			dbSeek(xFilial('STC') + PAD->TC_CODBEM + PAD->TC_COMPONE)
			
			While !Eof() .And. STC->TC_FILIAL  == xFilial('STC') .And.;
					STC->TC_CODBEM  == PAD->TC_CODBEM .And.;
					STC->TC_COMPONE == PAD->TC_COMPONE
					
				If !Deleted() .And. STC->TC_LOCALIZ == PAD->TC_LOCALIZ .And. PAD->TC_SEQRELA == STC->TC_SEQRELA
					RecLock("STC",.F.)
					dbDelete()
					MsunLock("STC")
				EndIf
				dbSkip()
			EndDo
		EndIf
		
	EndIf
	
	Set Delete Off
	dbSelectArea("PAD")
	dbSkip()
End

Set Delete On
lRefresh := .T.

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CHKPAD95    ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consiste a estrutura padrao com a estrutura de bens         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CHKPAD95(cPai)
Local lRet := .t., nRec, lFound := .t.,I := 0
Local cCOMPn, nNIVEL
Local cOldFiltro

Private bFami := {|x| ST9->(Dbseek(xFilial('ST9') + x)), st9->t9_codfami}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Arquivo de Trabalho que ira gerar o relatorio de erro         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDBF := {}
Aadd(aDBF, {"PAI"   , "C", 30, 0})
Aadd(aDBF, {"LOCA"  , "C", 30, 0})
Aadd(aDBF, {"DESC"  , "C", 70, 0})

cArq295 := CriaTrab(aDBF)
Use (cArq295) NEW Exclusive Alias REL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Arquivo de Trabalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// OBS: FOI INCLUIDO OS CAMPOS TC_OK,TC_CCUSTO,TC_CENTRAB,CALENDA NO
// ARQUIVO TEMPORARIO PORQUE E USADO NA CHAMADA DA FUNCAO NGMAKTRB090
// QUE ESTµ NO MNTA090.PRW. NAO RETIRAR OS CAMPOS ACIMA

nTam := Len(stc->tc_codbem)
aDBF := STC->(DbStruct())

Aadd(aDBF,{"TC_FAMBEM"  , "C", nTam, 0})
Aadd(aDBF,{"TC_FAMCOMP" , "C", nTam, 0})
Aadd(aDBF,{"TC_LOCBEM"  , "C", 06  , 0})
Aadd(aDBF,{"TC_OK"      , "C", 01  , 0})
Aadd(aDBF,{"TC_CCUSTO"  , "C", Len(SI3->I3_CUSTO), 0})
Aadd(aDBF,{"TC_CENTRAB" , "C", 06  , 0})
Aadd(aDBF,{"TC_CALENDA" , "C", 03  , 0})
AaDD(aDBF,{"TC_CONTAD1" , "N", 09  , 0})
AaDD(aDBF,{"TC_CONTAD2" , "N", 09  , 0})
Aadd(aDBF,{"TC_COMPNOV" , "C", 01  , 0})
Aadd(aDBF,{"TC_HORAIMP" , "C", 05  , 0})
Aadd(aDBF,{"TC_HORASAI" , "C", 05  , 0})
Aadd(aDBF,{"TC_CONT1AT" , "N", 09  , 0})
Aadd(aDBF,{"TC_CONT2AT" , "N", 09  , 0})

cArq395 := CriaTrab(aDBF)
dbUseArea(.T.,,cArq395,"TRBSTC",.f.)  
cI95TRBSTC := CriaTrab(Nil, .F.)
            
IndRegua("TRBSTC",cI95TRBSTC,"TC_FAMBEM+TC_FAMCOMP",,,STR0044) //"Selecionando Registros..."
            
dbClearIndex()
dbSetIndex(cI95TRBSTC + OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Coloca para o ambiente de processamento no STC para estrutura de BEM  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbselectArea("ST9")
DbsetOrder(4)

M->TC_TIPOEST := "B"

DbselectArea("STC")
nRECAMPO := Fcount()
DbsetOrder(1)
cOldFiltro := STC->(dbFilter())
Set Filter To STC->TC_FILIAL = xFilial("STC") .And. STC->TC_TIPOEST == "B"
dbSeek(xFilial('STC'))

DbselectArea("PAD")
nRecPAD := Recno()
Dbgotop()

DbselectArea("ST9")
Dbseek(xFilial('ST9') + Trim(cPai))

While !Eof() .And. st9->t9_filial == xFilial('ST9') .And. ;
   Alltrim(st9->t9_codfami) == Alltrim(cPAI)

	If lGFrota
		If st9->t9_tipmod != cNGTIPMOD
		   ST9->(DbsetOrder(4))
	      ST9->(Dbskip())
	      Loop
		EndIf
	EndIf

   cCODBEM := st9->t9_codbem
   cNOMBEM := st9->t9_nome
   nST9    := ST9->(Recno())

   ST9->(DbsetOrder(1))

   If !STC->( Dbseek(xFilial('STC') + cCODBEM) )
	   ST9->(DbsetOrder(4))
      ST9->(Dbskip())
      Loop
   Endif

   While !Eof() .And. stc->tc_filial == xFilial('STC') .And. ;
      Trim(stc->tc_codbem) == Trim(cCODBEM)

      nRec   := STC->(Recno())
      cCOMP  := stc->tc_compone
      nNIVEL := stc->tc_seqrela
      DbselectArea("TRBSTC")
      trbstc->(DbAppend())
      For i := 1 To nRECAMPO
         trbstc->(FieldPut(i, STC->(FIELDGET(i)) ))
      Next i
      trbstc->tc_fambem  := Eval(bFAMI, stc->tc_codbem)
      trbstc->tc_famcomp := Eval(bFAMI, stc->tc_compone)
      trbstc->tc_locbem  := ''

      DbselectArea("STC")
      cLoc := TRBSTC->TC_LOCALIZ
      If Dbseek(xFilial('STC') + cCOMP )
         NGMAKTRB090(cCOMP,cLoc)
      Endif

      Dbgoto(nRec)
      Dbskip()
   End

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se a estrutura do bem atende a estrutura padrao ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   PAD->(Dbgotop())
   While !pad->(Eof())
      lFound := .t.
      DbselectArea("TRBSTC")
      If !Dbseek(pad->tc_codbem + pad->tc_compone )
         lFound := .f.
      Else
         If !Empty(PAD->tc_localiz)
            lFound :=  .f.
            While !Eof() .And. Alltrim(trbstc->tc_fambem) == Alltrim(pad->tc_codbem)  .And.;
               Alltrim(trbstc->tc_famcomp) == Alltrim(pad->tc_compone)

               If trbstc->tc_localiz == pad->tc_localiz
               
	               //busca localizacao do pai na estrutura padrao
	               cLocP1 := ""
	               aAreaPAD := PAD->(GetArea())
	               If !Empty(PAD->TC_SEQSUP)
		               PAD->(dbSetOrder(05))
		               If PAD->(dbSeek(PAD->TC_SEQSUP))
								cLocP1 := PAD->TC_LOCALIZ
							EndIf
						EndIf
						PAD->(RestArea(aAreaPAD))
						
						If AllTrim(cLocP1) = AllTrim(TRBSTC->TC_LOCBEM)
							lFound := .t.
	                  Exit
               	EndIf
               Endif
               trbstc->(Dbskip())
            End
         Endif
      Endif

      If !lFound
         If pad->tc_obrigat == "S"
            REL->(DbAppend())
            REL->PAI  := TRIM(cCODBEM) + " " + cNOMBEM
            REL->LOCA := TRIM(PAD->TC_LOCALIZ)+" "+IF(TPS->(Dbseek(xFILIAL("TPS")+PAD->TC_LOCALIZ)),TPS->TPS_NOME,Space(10))
            REL->DESC := STR0039 //"POSICAO OBRIGATORIA NA ESTRUTURA PADRAO NAO EXISTE NA ESTRUTURA DO BEM"
         Endif
      Endif

      ST9->( Dbseek(xFilial('ST9') + trbstc->tc_compone) )
      If pad->tc_contado == "S" .And. pad->tc_obrigat == "S"
         If ST9->T9_TEMCONT == 'N'
            REL->(DbAppend()) 
            REL->PAI  := TRIM(cCODBEM) + " " + cNOMBEM
            REL->LOCA := TRIM(PAD->TC_LOCALIZ)+" "+IF(TPS->(Dbseek(xFILIAL("TPS")+PAD->TC_LOCALIZ)),TPS->TPS_NOME,Space(10))
            REL->DESC := STR0029 //"BEM CONTROLADO POR CONTADOR NAO EXISTENTE NA ESTRUTURA DO BEM"
         Endif
      Endif

      If (trbstc->tc_fambem + trbstc->tc_famcomp) == (pad->tc_codbem + pad->tc_compone)
         trbstc->(dBDelete())
      Endif
      DbselectArea("PAD")
      Dbskip()
   End

   DbselectArea("TRBSTC")
   ZAP

   ST9->(DbsetOrder(4))
   ST9->(Dbgoto(nST9))
   st9->(Dbskip())
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VERIFICA SE EXISTE ERROR E GERA O RELATORIO        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := .t.
REL->(Dbgotop())
If !REL->(Eof())
   If MSGYESNO(STR0030, OEMTOANSI(STR0031)) //"Existe(m) erro(s) de consistencia na estrutura. Deseja imprimir ?"###"ATEN€ÇO"
      NG095LERROS()
   Endif
   lRet := .f.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna ao ambiente original                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbselectArea("ST9")
DbsetOrder(1)

M->TC_TIPOEST := "F"

DbselectArea("STC")
DbsetOrder(1)
Set Filter To &(cOldFiltro)
Dbseek(xFilial('STC'))

DbselectArea("REL")
Use
FErase(cARQ295 + GetDbExtension())

DbselectArea("TRBSTC")
Use 
FErase(cARQ395 + GetDbExtension())
FErase(cI95TRBSTC + OrdBagExt())

DbselectArea("PAD")
Dbgoto(nRecPAD)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NG095LERROS ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function NG095LERROS()
Local cString    := "ST9"
Local cDesc1     := STR0032 //"Listagem de error ocorrido na estrutura "
Local cDesc2     := ""
Local cDesc3     := ""
Local wnrel      := "MNTA095"

Private aReturn  := { STR0033, 1,STR0034, 1, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private nLastKey := 0
Private Tamanho  := "M"
Private cPERG    := " "
Private NOMEPROG := "MNTA095"
Private Titulo   := STR0035 //"LISTAGEM DE ERROR NA ESTRUTURA"
Private CABEC1,CABEC2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,"")
If nLastKey = 27
   Set Filter To
   Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
   Set Filter To
   Return
Endif

RptStatus({|lEnd| R095Imp(@lEnd,wnRel,titulo,tamanho)},titulo)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³R095IMP     ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R095Imp(lEnd,wnRel,titulo,tamanho)
Local cRodaTxt   := ""
Local nCntImpr   := 0
Private li       := 80,cPerg := "XXXXX"
Private nomeprog := "MNTA095"
Private Cabec1, cABEC2
m_pag  := 1
nTipo  := IIF(aReturn[4]==1,15,18)

CABEC1 := STR0036 //"BEM                            POSICAO                        PROBLEMA"

DbselectArea("REL")
Dbgotop()
SetRegua(LastRec())

While !REL->(Eof())
   IncRegua()

   If Li > 58
      Cabec(titulo,Cabec1,cPerg,nomeprog,tamanho,nTipo)
   EndIf

   NGSOMALI(58)
   @li,000 Psay REL->PAI
   @li,031 Psay REL->LOCA
   @li,062 Psay REL->DESC

   REL->(Dbskip())
End

Roda(nCntImpr,cRodaTxt,Tamanho)

Set Filter To

Set device to Screen

If aReturn[5] = 1
   Set Printer To
   dbCommitAll()
   OurSpool(wnrel)
Endif
MS_FLUSH()
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CLICH95     ³ Autor ³ Paulo Pego          ³ Data ³ 28/10/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA095                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CLICH95()
NGINFILH095(2)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT095MOVE  ³ Autor ³ Paulo Pego          ³ Data ³ 28/10/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina chamada ao trocar o foco do item da estrutura        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA095                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT095MOVE(cCOD,cSEQU)

Local cKey := SUBSTR(oTREE:GETCARGO(),17,TAMSX3("TC_SEQRELA")[1])

If cCOD == cPAI
	If STR(nOPCAO,1) $ "2"
		oBtn1:Disable()  //visualizar
	ElseIf STR(nOPCAO,1) $ "3/4"
		oBtn4:Disable()  //editar
		oBtn5:Disable()  //excluir
	EndIf
Else
	If STR(nOPCAO,1) $ "2"
		oBtn1:Enable()  //visualizar
	ElseIf STR(nOPCAO,1) $ "3/4"
		oBtn4:Enable()  //editar
		oBtn5:Enable()  //excluir
	EndIf
EndIf

cLOC1  := Space(12)
cLOC2  := Space(17)
cLOC3  := Space(40)

dbSelectArea("PAD")
dbSetOrder(5)
If dbSeek(cKey)
	ST6->(dbSeek(xFilial("ST6") + RTrim( PAD->TC_COMPONE ) ))
	If !Empty(PAD->TC_LOCALIZ)
		If TPS->(dbSeek(xFILIAL("TPS")+PAD->TC_LOCALIZ))
			cLOC1 := STR0038 //"Localizacao"
			cLOC2 := PAD->TC_LOCALIZ
			cLOC3 := Alltrim(TPS->TPS_NOME)
		EndIf
	EndIf
EndIf

OLOC951:Refresh()
oLOC952:Refresh()
oLOC953:Refresh()

dbSelectArea("PAD")
dbSetOrder(1)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGSEGTREE095³ Autor ³ Deivys Joenck       ³ Data ³ 21/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Busca itens filhos na estrutura - funcao recursiva que in-  ³±±
±±³          ³clui ou exclui os filhos da arvore e do arquivo temporario  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cCOMPONE - codigo do componente a ser pai                 ³±±
±±³          ³2.cSEQ - sequencia do componente                            ³±±
±±³          ³3.cLOCAL - localizacao do componente                        ³±±
±±³          ³4.cSEQSUP - sequencia superior do componente na estrutura   ³±±
±±³          ³5.nOPC - operacao 3=inclusao;5=exclusao                     ³±±
±±³          ³6.cSEQSTC - sequencia superior da estrutura STC             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Exemplo   ³NGSEGTREE095(cCOMP,Nil,cLOCA,cSEQ,3)                        ³±±
±±³          ³NGSEGTREE095(cCOMP,cSEQ1,Nil,Nil,5)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA095                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGSEGTREE095(cCOMPONE,cSEQ,cLOCAL,cSEQSUP,nOPC,cSEQSTC)
	
	Local aArea, aArea2, cCARGO
	Local cOldCARGO := oTREE:GetCargo()
	Local lBemFilho := .F.
	Local cDESCPAI, cPRODESC  //para adicao do item na TREE
	Local cCOMP, cSEQ1, cITEM, cLOCA  //para componentes (filhos) do item
	
	If nOPC == 3
		
		cSEQ := fNextSeq(@cNextSeq)
		
		//Grava item na tabela PAD
		RecLock("PAD",.T.)
		PAD->TC_FILIAL  := xFilial("STC")
		PAD->TC_TIPOEST := M->TC_TIPOEST
		PAD->TC_CODBEM  := EVAL(bCARGO)
		PAD->TC_COMPONE := cCOMPONE
		PAD->TC_LOCALIZ := cLOCAL
		PAD->TC_DATAINI := dNGDATAEP
		PAD->TC_CONTADO := aCONTADO[nVALUE]
		PAD->TC_OBRIGAT := aOBRIGAT[nOBRIG]
		PAD->TC_MANUATI := aCOMPONE[nMANUT]
		PAD->TC_SEQRELA := cSEQ
		If oTREE:Nivel() > 1
			PAD->TC_SEQSUP  := cSEQSUP
		EndIf
		If lGFrota
			PAD->TC_TIPMOD := cNGTIPMOD
		EndIf
		MsUnLock("PAD")
		
		//Adiciona item na arvore (oTREE)
		dbSelectArea("ST6")
		dbSetOrder(1)
		If dbSeek(xFilial("ST6") + RTrim( cCOMPONE ) )
			cDESCPAI := SubStr(ST6->T6_NOME,1,40)
			cPRODESC := If(!Empty(cLOCAL),cCOMPONE+' - '+Alltrim(cDESCPAI)+' - '+cLOCAL,cCOMPONE+' - '+cDESCPAI)
		EndIf
		cCARGO := cCOMPONE+cSEQ+cLOCAL
		oTREE:ADDITEM(cPRODESC,cCARGO,"FOLDER5","FOLDER6",,,2)
		oTREE:TREESEEK(cCARGO)
		
		cOldCARGO := oTREE:GetCargo()
		cSEQSUP   := cSEQ
		
		//Quando nao há sequencia superior, considera todos os itens cujo CODBEM seja igual ao codigo do parametro,
		//já quando passa sequencia superior, faz busca somente pelos itens da estrutura selecionada
		If Empty(cSEQSTC)
			
			dbSelectArea( "STC" )
			dbsetorder( If( lSequeSTC,8,1 ) )
			If dbSeek(xFilial("STC")+cCOMPONE)
				While !Eof() .And. STC->TC_FILIAL == xFilial("STC") .And. STC->TC_CODBEM == cCOMPONE
					
					aArea := STC->(GetArea())
					cCOMP := STC->TC_COMPONE
					cSEQ1 := STC->TC_SEQRELA
					cITEM := IF(ST6->(dbSeek(xFilial("ST6") + RTrim( cCOMP ) )),ST6->T6_NOME," ")
					cLOCA := STC->TC_LOCALIZ
					
					//se for pai de estrutura, adiciona subestrutura (considera que funcao e' recursiva)
					//nao pegando itens no meio de outras estruturas. No nivel 1 considera todos conforme TC_CODBEM
					If (ProcName(1) != "NGSEGTREE095" .And. Empty(STC->TC_SEQSUP)) .Or.;
						 ProcName(1) == "NGSEGTREE095"
						
						dbSelectArea( "STC" )
						dbsetorder( If( lSequeSTC,8,1 ) )
						If dbSeek(xFilial("STC")+cCOMP)
							//componente (filho) possui mais niveis abaixo
							NGSEGTREE095(cCOMP,Nil,cLOCA,cSEQ,nOPC,cSEQ1)
							oTREE:TREESEEK(cOldCARGO)
						Else
							//adiciona componente na arvore
							STC->(RestArea(aArea))
							
							cSEQ := fNextSeq(@cNextSeq)
							
							cCARGO := cCOMP+cSEQ+STC->TC_LOCALIZ
							cPRODESC := If(!Empty(cLOCA),cCOMP+' - '+Alltrim(cITEM)+' - '+cLOCA,cCOMP+' - '+cITEM)
							oTREE:ADDITEM(cPRODESC,cCARGO,"FOLDER5","FOLDER6",,,2)
							oTREE:TREESEEK(cCARGO)
						
							RecLock("PAD",.T.)
							PAD->TC_FILIAL  := xFilial("STC")
							PAD->TC_TIPOEST := M->TC_TIPOEST
							PAD->TC_CODBEM  := STC->TC_CODBEM
							PAD->TC_COMPONE := STC->TC_COMPONE
							PAD->TC_SEQRELA := cSEQ
							PAD->TC_SEQSUP  := cSEQSUP
							PAD->TC_LOCALIZ := STC->TC_LOCALIZ
							PAD->TC_DATAINI := dNGDATAEP
							PAD->TC_CONTADO := STC->TC_CONTADO
							PAD->TC_OBRIGAT := STC->TC_OBRIGAT
							PAD->TC_MANUATI := STC->TC_MANUATI
							If lGFrota
								PAD->TC_TIPMOD := cNGTIPMOD
							EndIf
							MsUnLock("PAD")
							oTREE:TREESEEK(cOldCARGO)
						EndIf
					EndIf
					
					dbSelectArea("STC")
					STC->(RestArea(aArea))
					dbSkip()
				End
			EndIf
			
		Else	
			dbSelectArea( "STC" )
			Dbsetorder( If( lSequeSTC,8,7 ) ) 
			If !lSequeSTC
				lBemFilho := dbSeek( xFilial( "STC" )+cSEQSTC )
			Else
				lBemFilho := dbSeek( xFilial( "STC" )+cCOMPONE )
			EndIf
			If lBemFilho
			
				While !Eof() .And. STC->TC_FILIAL == xFilial("STC") .And. STC->TC_SEQSUP == cSEQSTC
					
					aArea := STC->(GetArea())
					cCOMP := STC->TC_COMPONE
					cSEQ1 := STC->TC_SEQRELA
					cITEM := IF(ST6->(dbSeek(xFilial("ST6") + RTrim( cCOMP ) )),ST6->T6_NOME," ")
					cLOCA := STC->TC_LOCALIZ
					
					//se for pai de estrutura, adiciona subestrutura (considera que funcao e' recursiva)
					//nao pegando itens no meio de outras estruturas. No nivel 1 considera todos conforme TC_CODBEM
					If (ProcName(1) != "NGSEGTREE095" .And. Empty(STC->TC_SEQSUP)) .Or.;
						 ProcName(1) == "NGSEGTREE095"
						
						dbSelectArea( "STC" )
						Dbsetorder( If( lSequeSTC,8,7 ) ) 
						If !lSequeSTC
							lBemFilho := dbSeek( xFilial( "STC" )+cSEQ1 )
						Else
							lBemFilho := dbSeek( xFilial( "STC" )+cCOMPONE )
						EndIf
						If lBemFilho
							//componente (filho) possui mais niveis abaixo
							NGSEGTREE095(cCOMP,Nil,cLOCA,cSEQ,nOPC,cSEQ1)
							oTREE:TREESEEK(cOldCARGO)
						Else
							//adiciona componente na arvore
							STC->(RestArea(aArea))
							
							cSEQ := fNextSeq(@cNextSeq)
							
							cCARGO := cCOMP+cSEQ+STC->TC_LOCALIZ
							cPRODESC := If(!Empty(cLOCA),cCOMP+' - '+Alltrim(cITEM)+' - '+cLOCA,cCOMP+' - '+cITEM)
							oTREE:ADDITEM(cPRODESC,cCARGO,"FOLDER5","FOLDER6",,,2)
							oTREE:TREESEEK(cCARGO)
						
							RecLock("PAD",.T.)
							PAD->TC_FILIAL  := xFilial("STC")
							PAD->TC_TIPOEST := M->TC_TIPOEST
							PAD->TC_CODBEM  := STC->TC_CODBEM
							PAD->TC_COMPONE := STC->TC_COMPONE
							PAD->TC_SEQRELA := cSEQ
							PAD->TC_SEQSUP  := cSEQSUP
							PAD->TC_LOCALIZ := STC->TC_LOCALIZ
							PAD->TC_DATAINI := dNGDATAEP
							PAD->TC_CONTADO := STC->TC_CONTADO
							PAD->TC_OBRIGAT := STC->TC_OBRIGAT
							PAD->TC_MANUATI := STC->TC_MANUATI
							If lGFrota
								PAD->TC_TIPMOD := cNGTIPMOD
							EndIf
							MsUnLock("PAD")
							oTREE:TREESEEK(cOldCARGO)
						EndIf
					EndIf
					
					dbSelectArea("STC")
					STC->(RestArea(aArea))
					dbSkip()
				End
			EndIf
		EndIf
		
	ElseIf nOPC == 5
		
		//busca pelo item
		dbSelectArea("PAD")
		dbSetOrder(05)
		dbSeek(cSEQ)
		cCARGO := PAD->TC_COMPONE + PAD->TC_SEQRELA + PAD->TC_LOCALIZ
		aArea := PAD->(GetArea())
		
		//busca pelos filhos do item
		dbSelectArea("PAD")
		dbSetOrder(06)
		dbSeek(cSEQ)
		While PAD->(!Eof()) .And. PAD->TC_SEQSUP == cSEQ
			
			aArea2 := PAD->(GetArea())
			cCOMP := PAD->TC_COMPONE
			cSEQ1 := PAD->TC_SEQRELA
			cSEQ2 := PAD->TC_SEQSUP
			cITEM := IF(ST6->(Dbseek(xFILIAL("ST6") + RTrim( cCOMP ) )),ST6->T6_NOME," ")
			cLOCA := PAD->TC_LOCALIZ
			
			dbSelectArea("PAD")
			dbSetOrder(06)
		   If dbSeek(cSEQ2)
		   	//recursivamente, acessa itens filhos
				NGSEGTREE095(cCOMP,cSEQ1,Nil,Nil,nOPC)
			EndIf
			
			PAD->(RestArea(aArea2))
			PAD->(dbSkip())
		EndDo
		
		//exclui item
		PAD->(RestArea(aArea))
		RecLock("PAD",.F.)
		dbDelete()
		MsUnLock("PAD")
		
		//deleta item da arvore
		oTREE:TREESEEK(cCARGO)
		oTREE:DELITEM()
		oTREE:REFRESH()
		
	EndIf
	
	DBENDTREE oTREE
	oTREE:REFRESH()
	oTREE:SETFOCUS()
	oDLG95:REFRESH()
	MNT095MOVE(EVAL(bCARGO),EVAL(bcSEQ)) //atualiza botoes na tela
	
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ChkMod    ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao do codigo do tipo modelo                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA095                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ChkMod(cNGTIPMOD)

	Local aArea := GetArea()
	dbSelectArea("TQR")
	dbSetOrder(1)
	If !DbSeek(xFilial("TQR")+cNGTIPMOD)	
	   HELP(" ",1, "REGNOIS")
	   Return .f.
	EndIf        
	   
	cDesMod := TQR->TQR_DESMOD
	oDesMod:Refresh()

	oBtn3:Enable()
	
	RestArea(aArea) 
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ChkPai    ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao do codigo do bem pai                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA095                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ChkPai(cPai)
	Local aArea := GetArea()
	
	dbSelectArea("ST6")
	dbSetOrder(01)
	If !ST6->(Dbseek(xFilial("ST6") + RTrim( cPai )))
		HELP(" ",1,"CODNEXIST")
		Return .F.
	EndIf
	
	cDESC := ST6->T6_NOME
	oDESC:REFRESH()
	
	If !lGFrota
		oBtn3:Enable()  
	EndIf
	
	RestArea(aArea)
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef  ³ Autor ³ Rafael Diogo Richter  ³ Data ³02/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Utilizacao de Menu Funcional.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMNT                                                    ³±±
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
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()

Local nTipPesq := If( "10" $ cVersao , 6 , 1 )//Quando versao 10, altera o tipo do MenuDef para 6 pois da problema com tipo 1 ( P.O.G. )

Local aRotina := { { STR0002 , "MNT095PESQ"  , 0 , nTipPesq    } , ;    //"Pesquisar"
                   { STR0003 , "NG095PROCES" , 0 , 2            } , ;    //"Visualizar"
                   { STR0004 , "NG095PROCES" , 0 , 3            } , ;    //"Incluir"
                   { STR0005 , "NG095PROCES" , 0 , 4        , 0 } , ; //"Alterar"
                   { STR0006 , "NG095PROCES" , 0 , 5        , 3 } } //"Excluir"
                  
Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fNextSeq  ³ Autor ³ Felipe Nathan Welter  ³ Data ³ 16/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a proxima sequencia disponivel p/ estrutura padrao. ³±±
±±³          ³Deve ser chamada sempre antes de criar uma nova sequencia.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA095                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fNextSeq(cSeq)
	
	Local cQuery := ""
	Local cAliasQry := GetNextAlias()
	
	If Empty(cSeq)
		cQuery += "SELECT MAX(STC.TC_SEQRELA) AS SEQRELA FROM "
		cQuery += RetSQLName("STC")+" STC "
		cQuery += " WHERE "
		cQuery += " STC.TC_TIPOEST = 'F'"
		cQuery += " AND STC.TC_FILIAL = "+ValToSQL(xFilial("STC"))
		cQuery += " AND STC.D_E_L_E_T_ <> '*' "
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
		cSeq := If(!Empty((cAliasQry)->SEQRELA),(cAliasQry)->SEQRELA,Replicate('0',TAMSX3("TC_SEQRELA")[1]))
		(cAliasQry)->(dbCloseArea())
	EndIf
	
	cSeq := If(FindFunction("Soma1Old"),Soma1Old(cSeq),Soma1(cSeq))
	aAdd(aNewSeq,{cSeq,Nil})
	
Return cSeq

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fTreeVaziaºAutor  ³Robson Pereira      º Data ³  20/01/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a tree possui elementos.                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ 	                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fTreeVazia()
	Local lTreeVazia := .F.
	
	If oTree:Total() < 2 
   		lTreeVazia := .T.
   		MsgStop(STR0048)//"Não foi adicionado nenhum componente à estrutura." 
 	EndIf

Return lTreeVazia
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT95MTTRB
Alimenta o TRB utilizado no mBrowse
Uso MNTA095

@return

@sample
MNT95MTTRB()

@param cSeek - Indica se deve ou nao realiza busca no TRB apos monta-lo
	   nIndex - Indica qual sera o indice de pesquisa
 
@author Jackson Machado
@since 05/12/2012
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MNT95MTTRB( cSeek , nIndex )
    
	Local cQrySTC  := ""//Variavel que salva a query a se executada
	Local lGFrota  := NGVERUTFR()//Valida se eh frota
	Local aArea    := STC->( GetArea() )//Salva area da STC
	Local lST6     := .T.//Variavel de controle da existencia da ST6
	Local lTQR     := .T.//Variavel de controle da existencia da TQR
	
	Default cSeek  := ""
	Default nIndex := 1
	
	//Garante que TRB estara vazio
	dbSelectArea( cAliasSTC )
	ZAP
	
	//Caso ambiente for TOP executa query, caso nao busca os registros manualmente (CODEBASE)
	#IFDEF TOP
	
	    //Variaveis utilizadas apenas para nao exibir mensagem de Warning
		lST6 := .T.
		lTQR := .T.
		
		//------------------------------------------------------------------------------------
		// Caso ambiente TOP, executa um query para selecionar todos os registros da STC
		// que seja do tipo de estrutura padrão (Família). Utiliza o agrupamento GROUP BY
		// para trazer um valor unico para cada estrutura.
		//------------------------------------------------------------------------------------
	 	cQrySTC := " SELECT STC.TC_FILIAL, STC.TC_CODBEM, ST6.T6_NOME AS TC_NOME"
	 	If lGFrota//Se tiver ambiente frota, traz o tipo modelo tambem
	 		cQrySTC += ", STC.TC_TIPMOD AS TC_TIPMOD, TQR.TQR_DESMOD AS TQR_DESMOD"
	 	EndIf
	 	cQrySTC += " FROM " + RetSqlName( "STC" ) + " STC "
	 	cQrySTC += " JOIN " + RetSqlName( "ST6" ) + " ST6 ON ST6.T6_CODFAMI = STC.TC_CODBEM "
	 	cQrySTC += "  AND ST6.D_E_L_E_T_ <> '*' "
	 	If NGSX2MODO("ST6") == NGSX2MODO("STC")//Se filiais iguais utiliza a comparacao de filiais no JOIN
	 		cQrySTC += " AND ST6.T6_FILIAL = STC.TC_FILIAL "
	 	Else
	 		cQrySTC += " AND ST6.T6_FILIAL = " + ValToSql( xFilial( "ST6" ) ) + " "
	 	Endif
	 	If lGFrota//Se tiver ambiente frota, faz JOIN com a tabela de tipo modelo
			cQrySTC += " JOIN " + RetSqlName( "TQR" ) + " TQR ON TQR.TQR_TIPMOD = STC.TC_TIPMOD "
			cQrySTC += "  AND TQR.D_E_L_E_T_ <> '*' "
			If NGSX2MODO("TQR") == NGSX2MODO("STC")//Se filiais iguais utiliza a comparacao de filiais no JOIN
		 		cQrySTC += " AND TQR.TQR_FILIAL = STC.TC_FILIAL "
		 	Else
		 		cQrySTC += " AND TQR.TQR_FILIAL = " + ValToSql( xFilial( "TQR" ) ) + " "
		 	Endif
		EndIf
	 	cQrySTC += " WHERE STC.TC_TIPOEST = 'F' AND "//Traz apenas registros que sejam de estrutura padrao
	 	cQrySTC += "  STC.TC_FILIAL = " + ValToSql( xFilial( "STC" ) ) + " "
	 	cQrySTC += "  AND STC.TC_CODBEM NOT IN ( SELECT STC.TC_COMPONE FROM " + RetSQLName( "STC" ) + " )"
	 	cQrySTC += "  AND STC.TC_SEQSUP = '' AND STC.D_E_L_E_T_ <> '*' "
	 	cQrySTC += "  GROUP BY STC.TC_FILIAL, STC.TC_CODBEM, ST6.T6_NOME"//Agrupa para trazer um registro unico por estrutura
	 	If lGFrota //Se tiver ambiente frota, GROUP BY necessita dos dois campos inclusos (TIPMOD e DESMOD)
	 		cQrySTC += ",STC.TC_TIPMOD, TQR.TQR_DESMOD "
	 	EndIf
	 	
		SqlToTRB( cQrySTC , aDBFSTC , cAliasSTC ) //Monta o TRB de acordo com o DBF e o retorno da query 
		
		//----------------------------------------------------------
		// Não mostra estrutura no browse caso ela também seja PARTE de outra estrutura
		//----------------------------------------------------------
		DbSelectArea( cAliasSTC )
		DbGoTop()
		While !EoF()

			DbSelectArea( "STC" )
			DbSetOrder( 03 ) // TC_FILIAL+TC_COMPONE+TC_CODBEM
			If DbSeek( xFilial( "STC" ) + ( cAliasSTC )->TC_CODBEM )

				DbSelectArea( cAliasSTC )
				
				If !Empty( STC->TC_SEQSUP )
					RecLock( cAliasSTC,.F. )
					DbDelete()
					MsUnLock( cAliasSTC )
				EndIf

			EndIf

			DbSelectArea( cAliasSTC )
			DbSkip()

		End While
		
	#ELSE 
	
		//------------------------------------------------------------------------------------
		// Caso seja CODEBASE seleciona a STC e filtra os registros para que tragam somente
		// aqueles de estrutura padrao. Realiza uma busca por todos os registros e verifica
		// se este ja foi incluido no TRB, caso nao, adiciona.
		//------------------------------------------------------------------------------------
		dbSelectArea("STC")
		Set Filter To STC->TC_FILIAL = xFilial( "STC" ) .And. STC->TC_TIPOEST = "F"
		dbGoTop()
		While STC->( !Eof() )
		    
			//Controla se o registro eh valido
			lST6 := .T.
			lTQR := .T. 
			
			//Caso ST6 nao exista, nao grava
			dbSelectArea( "ST6" )
			dbSetOrder( 1 )
			If !dbSeek( xFilial( "ST6" ) + RTrim( STC->TC_CODBEM ) )
				lST6 := .F.
			EndIf
			
			//Caso tenha integracao com frota, valida se TQR existe, caso nao exista, nao grava
			If lGFrota
				dbSelectArea( "TQR" )
				dbSetOrder( 1 )
				If !dbSeek( xFilial( "TQR" ) + STC->TC_TIPMOD  )
					lST6 := .F.
				EndIf
			EndIf
			
			//Caso na exista no TRB e a ST6 e TQR estejam corretas, grava
			If ( cAliasSTC )->( !dbSeek( STC->TC_FILIAL + STC->TC_CODBEM ) )  .AND. lST6 .AND. lTQR
				RecLock( cAliasSTC , .T. )
				( cAliasSTC )->TC_FILIAL  := STC->TC_FILIAL
				( cAliasSTC )->TC_CODBEM  := STC->TC_CODBEM
				( cAliasSTC )->TC_NOME    := ST6->T6_NOME
				If lGFrota
					( cAliasSTC )->TC_TIPMOD  := STC->TC_TIPMOD
					( cAliasSTC )->TQR_DESMOD := TQR->TQR_DESMOD
				EndIf
				( cAliasSTC )->( MsUnLock() )
			EndIf
			
			STC->( dbSkip() )
			
		EndDo
		
	#ENDIF
	
	//Caso variavel de Seek seja passada, posiciona no registro
	If !Empty( cSeek )
		dbSelectArea( cAliasSTC )
		dbSetOrder( nIndex )
		dbSeek( cSeek )
	EndIf
	
	//Reposiciona corretamente na STC
	dbSelectArea( "STC" )
	Set Filter To 
	STC->( RestArea( aArea ) )
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT095PESQ
Monta Dialog de Janela para Pesquisa
Uso MNTA095

@return

@sample
MNT095PESQ( "TRB" , 1 , 1 )
 
@param  cAlias - Alias de Trabalho
		nRec   - Recno posicionado
		nOpcx  - Opção do MenuDef

@author Jackson Machado
@since 05/12/2012
@version 1.0
/*/
//---------------------------------------------------------------------
Function MNT095PESQ( cAlias , nRec , nOpcx )

	//Declaracao de variavies
	Local oDialog, oCbx, cOrd, oGet
	Local nOrd     := 1
	Local nIndex   := fPesqIndex()
	Local cCampo   := Space(40)
	Local lMenuDef := ( ProcName( 1 ) == "MBRBLIND" ) .Or. RunInMenuDef()//Define se foi chamado pelo MenuDef
	Local aOrd     := {}
	
	If ( cAlias )->( Eof() )//Caso esteja em final de arquivo, valida.
		If lMenuDef //Se for chamado via Menu Funcional exibe outra mensagem
			Help(" ",1,"ARQVAZIO")
		Else
			Help(" ",1,"A000FI")
		EndIf
		Return
	EndIf
	
	aOrd := fRetIndex( 2 ) //Seleciona o array descritivo dos indices
	cOrd := aOrd[ nIndex ]
	nOrd := nIndex
	
	//Monta a dialog
	DEFINE MSDIALOG oDialog FROM 00,00 TO 80,490 PIXEL TITLE OemToAnsi(STR0010)//"Pesquisa"
	
		//Monta o ComboBox com os indices
		oCbx := TComboBox():New( 05 , 05 , {|u| If(PCount() > 0, cOrd := u, cOrd)} , aOrd , 206 , 36 , oDialog , , ,;
					 {|| nOrd := oCbx:nAt} , , , .T. , , , , {|| .T. } , , , , , "cOrd" )
		
		//Monta o get que ira receber o valor de pesquisa			 
		oGet := TGet():New( 22 , 05 , {|u| If(PCount() > 0, cCampo := u, cCampo)} , oDialog , 206 , 10 , "" , {|| .T. } , , , ,;
					 .T. , , .T. , , .T. , , .F. , .F. , , .F. , .F. , , cCampo , , , , .T. )		
		
		// Define os botoes
		// Caso confirme a tela, chama funcao para pesquisa, se retorar verdadeiro, fecha a tela
		SButton():New( 05 , 215 , 1 , {|| If(fPosiciona( cAlias , oCbx , cOrd , oGet , cCampo , nOrd ),oDialog:End(),) },;
				 oDialog , .T. , /*cMsg*/ , /*bWhen*/ )
		// Caso cancele, apenas fecha a tela
		SButton():New( 20 , 215 , 2 , {|| oDialog:End() },;
				 oDialog , .T. , /*cMsg*/ , /*bWhen*/ )
	
	ACTIVATE MSDIALOG oDialog CENTERED

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fPosiciona
Posiciona no registro selecionado
Uso MNTA095

@return Logico - Retorna verdadeiro caso posicione no registro e falso caso nao posicione

@sample
MNT095PESQ( "TRB" , oObj , "1" , oObj2 , "VEILEV" , 1 )
 
@param  cAlias - Alias de Trabalho
		oCbx   - Objeto do ComboBox
		cOrd   - Valor do Objeto do ComboBox
		oGet   - Objeto do TGet
		cCampo - Valor do Objeto do TGet
		nOrd   - Ordem a ser posicionada na tabela

@author Jackson Machado
@since 05/12/2012
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fPosiciona( cAlias , oCbx , cOrd , oGet , cCampo , nOrd )

	Local lRet := .T.//Declara variavel de controle de retorno
	
	dbSelectArea( cAlias )//Posiciona no alias
	dbSetOrder( nOrd )//Posiciona no indice selecionado
	If !dbSeek( AllTrim( cCampo ) )//Realiza a pesquisa de acordo com o valor do GET
		//Caso nao encontre, mostra a mensagem
		ShowHelpDlg( STR0050 , { STR0051 } , 1 , ;//"Atenção"###"Nenhuma resultado foi encontrado."
								{ STR0052 } , 1 )//"Realize uma nova pesquisa."
		oGet:SetFocus()//Seta o foco no Get para realizacao de nova pesquisa
		lRet := .F.	//Altera variavel do controle de retorno para retornar falso					
	EndIf

Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} fRetIndex
Retorna os indices utilizados
Uso MNTA095

@return Array - Retorna o indice utilizado de acordo com a necessidade

@sample
fRetIndex( 1 )
 
@param  nType - Indica o tipo de retorno
				1 - Indice para utilizacao
				2 - Descricao dos indices
				Caso nao seja definido retorna ambos

@author Jackson Machado
@since 05/12/2012
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fRetIndex( nType )
	
	//Declaracao de variavies
	Local lGFrota    := NGVERUTFR()
	Local nIndex     := 0 //Variavel de For
	Local aDesc      := {}//Array com as descricoes dos indices
	Local aIndex     := {}//Array com os indices
	Local aReturn    := {}//Array bidimencional contendo o array de descricoes e o array de indices
	Local aIndices   := { { "TC_FILIAL + TC_CODBEM" , STR0049+" + "+STR0007 } }//Indices utilizados###"Filial"###"Família"
	
	Default nType := 0//Declara o tipo como 0 para retornar o aReturn completo
	
	If lGFrota//Caso tiver ambiente frota, altera o indice para considerar tipo modelo
		aIndices := { ;
						{ "TC_FILIAL + TC_CODBEM + TC_TIPMOD" , STR0049+" + "+STR0007+" + "+STR0047 } , ;//###"Filial"###"Família"###"Tipo Modelo"
						{ "TC_FILIAL + TC_TIPMOD + TC_CODBEM" , STR0049+" + "+STR0047+" + "+STR0007 } ;//###"Filial"###"Tipo Modelo"###"Família"
					}
	EndIf
	
	For nIndex := 1 To Len( aIndices )//Percorre o array de indices, adicionando os arrays secundarios
		aAdd( aIndex , aIndices[ nIndex , 1 ] )//Adiciona os valores dos indices no array de indices
		aAdd( aDesc  , aIndices[ nIndex , 2 ] )//Adiciona as descricoes dos indices no array de indices
	Next nIndex
	
	aReturn := { aIndex , aDesc }//Adiciona no array de retorno o array de valores dos indices e de descricoes dos indices
	aReturn := If( nType <> 0 , aClone( aReturn[ nType ] ) , aClone( aReturn ) )//Caso tipo diferente de 0, retorna de acordo com a tipo informado
	
Return aReturn
//---------------------------------------------------------------------
/*/{Protheus.doc} fPesqIndex
Pesquisa o indice selecionado
Uso MNTA095

@return Numerico - Retorna o valor do indice selecionado

@sample
fPesqIndex()

@author Jackson Machado
@since 05/12/2012
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fPesqIndex()
	
	Local nIndex    := 1
	Local cIndexTRB := ( cAliasSTC )->( IndexKey() ) //Verifica qual o indice no exato momento no TRB
	Local aIndexTRB := fRetIndex( 1 )//Retorna todos os indices disponíveis no TRB
	
	//Realiza adequacao de espacos entre o indice
	cIndexTRB := StrTran(cIndexTRB,"+"," + ")
	
	//Verifica se o indice esta nos indices de criacao
	nIndex    := aScan( aIndexTRB , { |x| AllTrim( x ) == AllTrim( cIndexTRB ) } )
	
	//Caso nao localize o indice solicitado
	If nIndex == 0
		ShowHelpDlg( STR0050 , { STR0053 } , 1 , ;//"Atenção"###"Índice não encontrado."
								{ STR0054 } , 1 )//"Contate o administrador do sistema."
		nIndex := 1
	Endif

Return nIndex