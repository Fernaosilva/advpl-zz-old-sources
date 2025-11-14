#INCLUDE "MNTA090.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "DBTREE.CH"
#Include "FWADAPTEREAI.CH" // Integração via Mensagem Única

#DEFINE _POS_PAI_ 1
#DEFINE _POS_FIL_ 2
#DEFINE _POS_SEQ_ 3

Static aNGFilTemp := {} // variavel para armazenamento de filtro da funcao NGFilTemp

#DEFINE _nVERSAO 41 //Versao do fonte
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTA090  ³ Autor ³ Paulo Pego            ³ Data ³ 28/08/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Estrutura de Bem                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNTA090(_cBem, _nOpc)
Local nRECNO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 			    	        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

Default _nOpc := 4

Private oBrowseT

Private lGFrota := MNTA090FR()
Private aRotina := MenuDef(lGFrota)
Private aGETS :={}, aTrocaF3 := {}                           // array
Private lCorret,lALTURA1,lALTURA2,lALTURA3,lMENU,lSH1 := .F. // logica
Private cCODFAM,cPrograma := "MNTA090",cModelo               // caracter
Private nOpcai,nOpcae                                        // numerica
Private aArrFilter :=  {}

Private cCADASTRO := OEMTOANSI(STR0001) //"Estruturas"
Private oMenu

// Declaracao obrigatoria.. usada no dicion rio e fun‡oes que sao chamadas
Private cBEMRET := Space(Len(stj->tj_codbem))

Private lStatus := NGCADICBASE('TQY_STATUS','A','TQY',.F.)
Private cStatus := If(lStatus,Space(Len(ST9->T9_STATUS)),Space(2))

//Alias da TRB para montagem do browse
Private cAliasSTC := GetNextAlias()
Private aDBFSTC   := STC->(DbStruct())
Private aIndSTC   := {}

aAdd(aDBFSTC,{"TC_NOME","C",40,0})
dbSelectArea("SIX")
dbSetOrder(1)
If dbSeek("STC")
	While !Eof() .And. SIX->INDICE == "STC"

		aAdd(aIndSTC,SIX->CHAVE)

		dbSelectArea("SIX")
		dbSkip()
	End
EndIf

Private aVETINR   := {}
Private cARQTEMP  := NGCRIATRB(aDBFSTC,aIndSTC,cAliasSTC)
Private lSequeSTC := NGCADICBASE( "TC_SEQUEN","A","STC", .F. ) //Verifica se existe o campo TC_SEQUEN no dicionário ou base dados.

Private aFIELD := {}

Store .T. To lCorret,lMENU
Store 0 To nOpcai,nOpcae

M->TC_TIPOEST := "B"
Dbselectarea("SX3")
Dbsetorder(2)
lALTURA1 := If(Dbseek("TC_ALTURA"),.T.,.F.)
lALTURA2 := IF(Dbseek("TZ_ALTENT"),.T.,.F.)
lALTURA3 := If(Dbseek("TZ_ALTSAI"),.T.,.F.)
Dbsetorder(1)

Dbselectarea("STC")
nRECNO := RECNO()
Dbsetorder(1)

fLoadFiltro()
dbselectarea(cAliasSTC)
dbseek(xFILIAL('STC'))



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFIELD := {	{ STR0007 , "TC_CODBEM" , "C" , 16 , 0 , "@!" },;	//"Bem"
			{ STR0008 , "TC_NOME"   , "C" , 40 , 0 , "@!" }}  //"Nome"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura Area de trabalho.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _cBem <> Nil
	If STC->(Dbseek(xFilial("STC")+_cBem))
		NG090PROCES('STC',STC->(Recno()), _nOpc,, _cBem)
	Else
		MsgInfo( STR0109, STR0037 )//"Este bem não possui estrutura." ##ATENÇÂO
	EndIf
	Dbselectarea("STC")
	Dbsetorder(1)
	Return NIL
EndIf

MBROWSE(6,1,22,75,(cAliasSTC),aFIELD)

Dbselectarea("STC")
Dbsetorder(1)
NGDELETRB(cAliasSTC,cARQTEMP)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK) 							 	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fLoadFiltro ³ Autor ³ Felipe Nathan Welter³ Data ³ 08/04/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que carrega vetor com itens para aplicar no filtro   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA090 (relacionada a NG090FILTRA)                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fLoadFiltro()
	Local cQrySTC := ""
	Local aArea   := STC->(GetArea())

	dbSelectArea(cAliasSTC)
	ZAP
	#IFDEF TOP
	 	cQrySTC := " SELECT STC.TC_FILIAL,STC.TC_CODBEM,ST9.T9_NOME AS TC_NOME FROM "+RetSqlName("STC")+" STC "
	 	cQrySTC += " JOIN "+RetSqlName("ST9")+" ST9 ON ST9.T9_CODBEM = STC.TC_CODBEM "
	 	If NGSX2MODO("ST9") == NGSX2MODO("STC")
	 		cQrySTC += " AND ST9.T9_FILIAL = STC.TC_FILIAL "
	 	Else
	 		cQrySTC += " AND ST9.T9_FILIAL = "+ValToSql(xFilial("ST9")) + " "
	 	Endif
	 	cQrySTC += " WHERE STC.TC_TIPOEST = 'B' AND "
	 	cQrySTC += "  STC.TC_FILIAL = "+ValToSql(xFilial("STC")) + " "
	 	cQrySTC += "  AND STC.TC_CODBEM NOT IN ( SELECT STC.TC_COMPONE FROM " + RetSQLName( "STC" ) + " )"
	 	cQrySTC += "  AND STC.D_E_L_E_T_ <> '*' "
	 	cQrySTC += "  GROUP BY STC.TC_FILIAL,STC.TC_CODBEM,ST9.T9_NOME "
		SqlToTRB(cQrySTC,aDBFSTC,cAliasSTC)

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

				RecLock( cAliasSTC,.F. )
				DbDelete()
				MsUnLock( cAliasSTC )

			EndIf

			DbSelectArea( cAliasSTC )
			DbSkip()

		End While

	#ELSE
		dbSelectArea("STC")
		Set Filter To STC->TC_FILIAL = xFilial('STC') .And. TC_TIPOEST = 'B'
		dbGoTop()
		While !Eof()
			If (cAliasSTC)->(!dbSeek(STC->TC_FILIAL+STC->TC_CODBEM))
				RecLock(cAliasSTC,.T.)
				(cAliasSTC)->TC_FILIAL := STC->TC_FILIAL
				(cAliasSTC)->TC_CODBEM := STC->TC_CODBEM
				(cAliasSTC)->TC_NOME   := NGSEEK("ST9",STC->TC_CODBEM,1,"ST9->T9_NOME",STC->TC_FILIAL)
				(cAliasSTC)->(MsUnLock())
			EndIf
			RestArea(aArea1)
			STC->(dbSkip())
		EndDo
	#ENDIF

	dbSelectArea("STC")
	Set Filter To
	STC->(RestArea(aArea))
Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NG090FILTRA ³ Autor ³ Felipe Nathan Welter³ Data ³ 08/04/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Filtro para apresentacao dos pais das estruturas            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA090 (dependente de fLoadFiltro())                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NG090FILTRA()
	Local aArea := GetArea()
	Local lOk
	lOk := UniqueKey({'TC_FILIAL','TC_CODBEM'},'STC') .And.;
			STC->TC_FILIAL = xFilial('STC') .And. TC_TIPOEST = 'B' .And.;
			(aSCan(aArrFilter,{|x| x == STC->TC_CODBEM}) > 0)
			//a alternativa de utilizar um vetor (fLoadFiltro) eh devido a impossibilidade
			//de se fazer uma busca dentro da propria STC dentro do filtro
			//por causa de um problema que ocorre no browse com duplicidades de registro
	RestArea(aArea)
Return lOk
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NG090PESQUI ³ Autor ³ Elisangela Costa    ³ Data ³ 19/05/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz pesquisa                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NG090PESQUI()

Local oDlgPesq, oOrdem, oChave, oBtOk, oBtCan, oBtPar
Local cOrdem
Local cChave := Space(255)
Local cAlias := "STC"
Local nOrdem := 1
Local nOpca
Local aOrdens :={}

//Pega Indice da tabela indicada.
dbSelectArea("SIX")
dbSetOrder(1)
dbSeek(cAlias)
While !Eof() .AND. SIX->INDICE == cAlias
	aAdd(aOrdens,Alltrim(SIX->DESCRICAO))
	dbSelectArea("SIX")
	dbSkip()
End
//Monta tela de pesquisa
Define MsDialog oDlgPesq Title STR0010 From 00,00 To 100,500 PIXEL //"Pesquisa"

	@ 005, 005 ComboBox oOrdem Var cOrdem Items aOrdens Size 210,08 PIXEL OF oDlgPesq ON CHANGE nOrdem := oOrdem:nAt
	@ 020, 005 MsGet oChave Var cChave Size 210,08 of oDlgPesq PIXEL

	Define sButton oBtOk  from 05,218 Type 1 Action (nOpcA := 1, oDlgPesq:End()) Enable of oDlgPesq PIXEL
	Define sButton oBtCan from 20,218 Type 2 Action (nOpcA := 0, oDlgPesq:End()) Enable of oDlgPesq PIXEL
	Define sButton oBtPar from 35,218 Type 5 When .F. of oDlgPesq pixel

Activate MsDialog oDlgPesq Center

//Se confirma verifica a existencia da chave na tabela
If nOpca == 1
	dbSelectArea(cAlias)//STC
	dbSetOrder(nOrdem)
	If dbSeek(Alltrim(cChave))
		DbSelectArea(cAliasSTC)//TRB
		dbGoTop()
		//Posiciona na tabela temporaria
		DbSeek((cAliasSTC) -> (TC_FILIAL + (STC->TC_CODBEM)))
	EndIf
	If !Found()
		Help(" ",1,"PESQ01")
	EndIf
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³n090Processa³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Processamento de Estrutura                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NG090PROCES(cALIAS,nRECNO,nOPC, oObjPai, _cBem)
Local nREC,lRET,i
Local aSUB := {OEMTOANSI(STR0010),; //"Pesquisa"
               OEMTOANSI(STR0011),; //"Visualiza‡Æo"
               OEMTOANSI(STR0012),; //"InclusÆo"
               OEMTOANSI(STR0013),; //"Altera‡Æo"
               OEMTOANSI(STR0014)}  //"ExclusÆo"
Local cGERAPREV := AllTrim(GETMv("MV_NGGERPR"))
Local oMenu
Local nSizeCod := If((TAMSX3("B1_COD")[1]) < 1,15,(TAMSX3("B1_COD")[1]))
Local lObjPai := ( ValType(oObjPai) == "O" )
Local aTRBPE03, aTRBIND := {}
Local nInd

Default _cBem := ""

Private aOrdStruct := {}

Private oTREE,ODLG, oLOC1, oLOC2, oLOC3 //objeto
Private cFIRST := ""
Private nINIC
Private bFAMI    := {|x| ST9->(Dbseek(xFILIAL('ST9') + x)), ST9->T9_CODFAMI}
Private cPAI
Private nOPCAO   := nOPC
Private nCONTE1,nCONTE2,nPOSCONT,nPOSCONT2,nOLDCONT2,nOLDCONT,nFECHA
Private dDATA1,dDATA2,dULTACOM,dOLDACOM,dDTIMPL                          //datas
Private cHORALE1,cHORALE2                                                //horas
Private TIPOACOM2,lTRB,lTREE                                             //logicos
Private cBEM2,cLOC1,cLOC2,cLOC3,cCCUSTO,cCCTRAB,cCALEND,cPROD,cNOMLOCA,;
        cCOMP,cALI,cRET,cSEQ                                             //strings
Private aULTPECASR := {}, aVETINR := {}
Private lEstPecR := .T.
Private AHEADER  := {}
Private cPRODESC := ""
Private lCatBem  := NGCADICBASE('T9_CATBEM','A','ST9',.F.)

Private oBtni

Store .F. To TIPOACOM2,lTRB

dbSelectArea("STC")
dbSetOrder(1)
If !Empty( _cBem ) //Caso chamdo pelo click da direita posiciona de acordo com o bem selecionado.
	dbSeek( xFilial( "STC" ) + _cBem )
Else
	dbSeek((cAliasSTC)->(TC_FILIAL+TC_CODBEM))
EndIf
cPAI   := STC->TC_CODBEM
cFIRST := STC->TC_CODBEM
nINIC  := RECNO()

If nOPC == 4 .OR. nOPC == 5
	If !NGOSREFORM( STC->TC_CODBEM ) .Or. !f090ValMr( STC->TC_CODBEM )
		Return .F.
	Endif
EndIf

Store 0 To nCONTE1,nCONTE2,nFECHA
Store 0 TO nPOSCONT,nPOSCONT2,nOLDCONT2,nCONTE2,nOLDCONT
Store Ctod("  /  /  ") To dDATA1,dDATA2,dULTACOM,dOLDACOM
Store '  :  ' To cHORALE1,cHORALE2
cSeq := Space(Len(stc->tc_seqrela))
M->TC_COMPONE := Space(Len(STC->TC_COMPONE))
M->TC_LOCALIZ := Space(Len(STC->TC_LOCALIZ))

cALI    := "ST9"
cRET    := "ST9->T9_NOME"
cTITULO := STR0015 + aSUB[nOPC] //"Cadastro de Estrutura de Bens "
cDESC   := SPACE(40)

Dbselectarea("ST9")
Dbsetorder(1)
If Dbseek(xFILIAL('ST9')+cFIRST) .And. (nOPC!= 3)
   cDESC   := ST9->T9_NOME
   dDTIMPL := ST9->T9_DTCOMPR
Endif
Dbselectarea("STC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define as colunas (Niveis) da estrutura                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//AHEADER := {}
aCOLTAM := {}
For I := 1 TO 50
   Aadd(aCOLTAM,16)
Next
//Aadd(AHEADER, "")
//Aadd(AHEADER, "")
//Aadd(AHEADER, "")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Arquivo de Trabalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTAM := Len(STC->TC_CODBEM)
aDBF := STC->(DbStruct())
Aadd(aDBF,{"TC_FAMBEM" ,"C",nTAM,0})
Aadd(aDBF,{"TC_FAMCOMP","C",nTAM,0})
Aadd(aDBF,{"TC_LOCBEM" ,"C",06  , 0})  //localizaao do bem (pai)
Aadd(aDBF,{"TC_OK"     ,"C",01  ,0})
Aadd(aDBF,{"TC_CCUSTO" ,"C",Len(SI3->I3_CUSTO),0})
Aadd(aDBF,{"TC_CENTRAB","C",06  ,0})
Aadd(aDBF,{"TC_CALENDA","C",03  ,0})
Aadd(aDBF,{"TC_CONTAD1","N",09  ,0})
Aadd(aDBF,{"TC_CONTAD2","N",09  ,0})
Aadd(aDBF,{"TC_COMPNOV","C",01  ,0})
Aadd(aDBF,{"TC_HORAIMP","C",05  ,0})
Aadd(aDBF,{"TC_HORASAI","C",05  ,0})
Aadd(aDBF,{"TC_CONT1AT","N",09  ,0})
Aadd(aDBF,{"TC_CONT2AT","N",09  ,0})
If lStatus
	Aadd(aDBF,{"TC_STATUS","C",02,0})
Endif

aTRBIND := {"TC_CODBEM+TC_COMPONE+TC_SEQRELA",; //INDICES
			"TC_COMPONE+TC_CODBEM+TC_SEQRELA",;
			"TC_FAMBEM +TC_FAMCOMP"}

cARQ := NGCRIATRB(aDBF,aTRBIND,"TRBSTC")

// ARQUIVO AUXILIAR DE COMPAR€AO PARA GERAR O HISTORICO
cARQ2 := CriaTrab(aDBF)
dbUseArea(.T.,,cARQ2,"TRB2",.F.)
cInd90TRB2 := CriaTrab(Nil, .F.)

IndRegua("TRB2",cInd90TRB2,"TC_CODBEM+TC_COMPONE",,,STR0085) //"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cInd90TRB2 + OrdBagExt())

aDBFRTPY := {{"CODBEM"  ,"C",16, 0 },;
             {"COMPONE" ,"C",16, 0 },;
             {"TIPOEST" ,"C",1 , 0 },;
             {"CODINSU" ,"C",nSizeCod },;
             {"DESCPEC" ,"C",20, 0 },;
             {"DATAULT" ,"D",08, 0 },;
             {"HORAULT" ,"C",05, 0 }}

vINDRTPY  := {"CODBEM+COMPONE"}
cARQTRTPY := NGCRIATRB(aDBFRTPY,vINDRTPY,"TRBTPY")

lOPT2     := (nOPC != 2)
If nOPC == 3
   lTRB   := .F.
   cFIRST := SPACE(16)
   cPAI   := SPACE(16)
Else
   lDTPAI := .F.
   Dbselectarea("TPE")
   Dbsetorder(1)
   If Dbseek(xFILIAL("TPE")+cPai)
      cHORALE2  := Time()
      Store TPE->TPE_POSCON To nPOSCONT2,nOLDCONT2,nCONTE2
      Store TPE->TPE_DTULTA To dDATA1,dDATA2
      Store .T.             To lDTPAI,TIPOACOM2
   Endif
   ST9->(Dbseek(xFILIAL('ST9')+cPAI))
   cCODFAM  := ST9->T9_CODFAMI

   If lGFrota
      cModelo := ST9->T9_TIPMOD
   Endif

   cCCUSTO  := ST9->T9_CCUSTO
   cCCTRAB  := ST9->T9_CENTRAB
   cCALEND  := ST9->T9_CALENDA
   lOPT2    := ((ST9->T9_TEMCONT != "N") .And. (nOPC != 2))
   //cHORALE1 := If((ST9->T9_TEMCONT != "N"),Time(),cHORALE1)

   Store ST9->T9_DTULTAC To dULTACOM,dOLDACOM
   Store ST9->T9_POSCONT To nPOSCONT,nOLDCONT //,nCONTE1

   Dbselectarea("STC")
   Dbseek(xFILIAL('STC')+cPAI)
   While !Eof() .And.  STC->TC_FILIAL == xFILIAL('STC') .And.;
      STC->TC_CODBEM == cPAI

      If !lDTPAI
         Store STC->TC_DATAINI To dDATA1,dDATA2
         lDTPAI := .T.
      Endif

      nREC   := RECNO()
      cCOMP  := STC->TC_COMPONE
      lTRB   := .T.
      TRB2->(DbAppend())
      For i := 1 TO FCOUNT()
         TRB2->(FieldPut(i,STC->(FIELDGET(i))))
      Next i
      TRBSTC->(DbAppend())
      For i := 1 TO FCOUNT()
         TRBSTC->(FieldPut(i, STC->(FIELDGET(i)) ))
      Next i

      TRBSTC->TC_FAMBEM	:= EVAL(bFAMI, STC->TC_CODBEM)
      TRBSTC->TC_FAMCOMP	:= EVAL(bFAMI, STC->TC_COMPONE)
      TRBSTC->TC_LOCBEM	:= ""
      TRBSTC->TC_OK		:= "N"
      TRBSTC->TC_COMPNOV	:= "N"

      Dbselectarea("ST9")
      Dbsetorder(01)
      If Dbseek(xFILIAL("ST9")+cCOMP)
         TRBSTC->TC_CONT1AT := ST9->T9_POSCONT
         If lStatus .AND. cPrograma == "MNTA090"
            TRBSTC->TC_STATUS := ST9->T9_STATUS
         Endif
      EndIf

      Dbselectarea("TPE")
      Dbsetorder(01)
      If Dbseek(xFILIAL("TPE")+cCOMP)
         TRBSTC->TC_CONT2AT := TPE->TPE_POSCON
      EndIf

      // BUSCA O VALOR DOS CONTADORES NO HISTORICO
      Dbselectarea("STZ")
      Dbsetorder(1)
      If Dbseek(xFILIAL('STZ')+cCOMP)
         While !Eof() .And. STZ->TZ_FILIAL = Xfilial('STZ') .And. STZ->TZ_CODBEM == cCOMP
            If STZ->TZ_TIPOMOV = 'E'
               TRBSTC->TC_CONTAD1 := STZ->TZ_POSCONT
               TRBSTC->TC_CONTAD2 := STZ->TZ_POSCON2
               TRBSTC->TC_HORAIMP := STZ->TZ_HORAENT
               Exit
            Endif
            Dbselectarea("STZ")
            Dbskip()
         End
      Endif
      //Buscar o Valor de hora da ultima movimetação do bem Pai
      
      Dbselectarea("STZ")
      Dbsetorder(3)
      If Dbseek(xFILIAL('STZ')+STC->TC_CODBEM)
         While !Eof() .And. STZ->TZ_FILIAL = Xfilial('STZ') .And. STZ->TZ_BEMPAI == STC->TC_CODBEM
            
            cHORALE1 := STZ->TZ_HORACO1
            
            Dbselectarea("STZ")
            Dbskip()
         End
      Endif

		If lSequeSTC //Verifica se existe o campo TC_SEQUEN no dicionário ou base dados.
			TRBSTC->TC_SEQUEN := STC->TC_SEQUEN
      		Mnt090AdFi( STC->TC_CODBEM,STC->TC_COMPONE,STC->TC_SEQUEN )
      	EndIf

      Dbselectarea("STC")
      cLoc := TRBSTC->TC_LOCALIZ
      If Dbseek(xFILIAL('STC')+cCOMP)
         NGMAKTRB090(cCOMP,cLoc)
      Endif

      Dbgoto(nREC)
      Dbskip()
   End
Endif

Store " " To cBEM2,cLOC1,cLOC2,cLOC3
Store .F. To lRET,lTREE

If lObjPai
	NGGENTRE090(oObjPai)
Else

	ST9->(Dbseek(xFILIAL('ST9')))
	DEFINE FONT NgFont NAME "Courier New" SIZE 6, 0
	DEFINE MSDIALOG ODLG FROM  03.5,6 TO 370,580 TITLE cTITULO COLOR CLR_BLACK,CLR_WHITE PIXEL
	lOPT := (nOPC == 3)

	@ 09,008 SAY OEMTOANSI(STR0016) SIZE 37,7 OF ODLG PIXEL COLOR CLR_HBLUE //"Codigo:"
	@ 07,037 MSGET cPAI  SIZE 100, 08 OF ODLG PIXEL Picture '@!' WHEN (lOpt);
	         VALID NGCHKPAI090(cPAI) .And. CHKSEGCON(cPAI) F3 "ST9" HASBUTTON

	@ 07,140 MSGET oDESC VAR SubStr(cDESC,1,32) SIZE 145,08 OF ODLG PIXEL WHEN .F.

	@ 24,008 SAY OEMTOANSI(STR0017) SIZE 37,7 OF ODLG PIXEL //"Contador.:"
	@ 22,037 MSGET nPOSCONT SIZE 48, 08 OF ODLG PIXEL PICTURE "@E 999,999,999";
	         WHEN lOPT2 VALID Positivo(nPOSCONT) .And. Naovazio(nPOSCONT) .And.;
	         CHKPOSLIM(cPAI,nPOSCONT,1)

	@ 24,100 SAY OEMTOANSI(STR0018) SIZE 37,7 OF ODLG PIXEL //"Data Leitura.:"
	@ 22,135 MSGET dULTACOM SIZE 48, 08 OF ODLG PIXEL WHEN lOPT2 VALID (dULTACOM >= dOLDACOM) .And. CHKCONT() HASBUTTON

	@ 24,200 SAY OEMTOANSI(STR0057) SIZE 37,7 OF ODLG PIXEL //"Hora Leitura"
	@ 22,235 MSGET cHORALE1 SIZE 10, 08 OF ODLG PIXEL Picture "99:99" WHEN lOPT2;
	         VALID NGVALHORA(cHORALE1,.T.) .And.;
	         NGCHKHISTO(cPAI,dULTACOM,nPOSCONT,cHORALE1,1,,.T.);
	         .And. NGVALIVARD(cPAI,nPOSCONT,dULTACOM,cHORALE1,1,.T.)

	@ 39,008 SAY OEMTOANSI(STR0023) SIZE 37,7 OF ODLG PIXEL
	@ 37,037 MSGET nPOSCONT2 SIZE 48, 08 OF ODLG PIXEL PICTURE "@E 999,999,999";
	         WHEN TIPOACOM2 .And. lOPT2 VALID Positivo(nPOSCONT2) .And. Naovazio(nPOSCONT2);
	        .And. CHKPOSLIM(cPAI,nPOSCONT2,2)

	@ 39,100 SAY OEMTOANSI(STR0018) SIZE 37,7 OF ODLG PIXEL //"Data Leitura.:"
	@ 37,135 MSGET If(TIPOACOM2,dDATA1,CTOD("  /  /  ")) SIZE 48, 08 OF ODLG PIXEL WHEN TIPOACOM2 .And. lOPT2;
	         VALID (dDATA1 >= dDATA2) .And. CHKVARIACAO() HASBUTTON

	@ 39,200 SAY OEMTOANSI(STR0057) SIZE 37,7 OF ODLG PIXEL //"Hora Leitura"
	@ 37,235 MSGET cHORALE2 SIZE 10, 08 OF ODLG PIXEL Picture "99:99" WHEN TIPOACOM2 .And. lOPT2;
	         VALID NGVALHORA(cHORALE2,.T.).And.;
	         NGCHKHISTO(cPAI,dDATA1,nPOSCONT2,cHORALE2,2,,.T.) .And.;
	         NGVALIVARD(cPAI,nPOSCONT2,dDATA1,cHORALE2,2,.T.)

	@ 172,02 SAY oLOC1 VAR cLOC1 SIZE 048, 08 OF ODLG PIXEL
	@ 172,36 SAY oLOC2 VAR cLOC2 SIZE 048, 08 OF ODLG PIXEL
	@ 172,70 SAY oLOC3 VAR cLOC3 SIZE 348, 08 OF ODLG PIXEL


	@ 155,70 BUTTON STR0087 SIZE 55,11 PIXEL ACTION MNT090ETPR()//"Estrutura Peças Rep."

	If STR(nOPC,1) $ "2"
	   DEFINE SBUTTON FROM 155, 157 TYPE 11 DISABLE OF ODLG
	   DEFINE SBUTTON FROM 155, 215 TYPE 1  ENABLE OF ODLG ACTION (lRET := .T.,ODLG:END())
	Endif
	If STR(nOPC,1) $ "3/4"
	   oBtni := sButton():New(155, 128, 04, {||NGINCFIL090(3)}, ODLG, (nOpc == 4), Nil, Nil)  //incluir
	   DEFINE SBUTTON FROM 155, 157 TYPE 11 DISABLE OF ODLG
	   DEFINE SBUTTON FROM 155, 186 TYPE 03 DISABLE OF ODLG
	Endif
	If STR(nOPC,1) $ "3/4"
	   DEFINE SBUTTON FROM 155, 215 TYPE 1 ENABLE OF ODLG ACTION If(NGPADR090(cPAI),EVAL({|| lRet := .T.,ODLG:END()}), lRET := .F.)
	Endif

	If nOPC == 5
	   DEFINE SBUTTON FROM 155, 215 TYPE 1 ENABLE OF ODLG ACTION If(!MNT090PNEU(cPAI),(lRET := .T.,ODLG:END()),.F.)

	Endif

	NGGENTRE090()
	NGPOPUP(aSMenu,@oMenu)
	oDlg:bRClicked:= { |o,x,y| oMenu:Activate(x,y,oDlg)}
	DEFINE SBUTTON FROM 155, 244 TYPE 2 ENABLE OF ODLG ACTION ODLG:END()

	ACTIVATE MSDIALOG ODLG VALID !fTreeVazia() CENTERED

	If STR(nOPC,1) $ "5" .And. lRET
	   Dbselectarea("TRBSTC")
	   Dbgotop()
	   While !Eof()
	      DbDelete()
	      Dbskip()
	   End
	   //SEGUNDO CONTADOR
	   Dbselectarea("TPE")
	   TIPOACOM2 := If(Dbseek(xFILIAL("TPE")+ cPAI),.T.,.F.)
	Endif

	If lRET .And. nOPC <> 2
	NGATUES090(cPAI,nOPC)
		If nOPC == 5
	   		f090DelMr( cPAI )
		EndIf
	EndIf

	If STR(nOPC,1) $ "3/4/5" //.And. lRET
		fLoadFiltro()
		If STR(nOPC,1) == "3"
			dbSelectArea(cAliasSTC)
			dbSetOrder(1)
			dbSeek(xFilial("STC")+cPAI)
		Elseif STR(nOPC,1) == "4"
			dbSelectArea(cAliasSTC)
			dbSetOrder(1)
			If !dbSeek(xFilial("STC")+cPAI)
				dbSelectArea("STC")
				dbGoTop()
				dbSelectArea(cAliasSTC)
				dbGoTop()
			Endif
		Else
			dbSelectArea("STC")
			dbGoTop()
			dbSelectArea(cAliasSTC)
			dbGoTop()
		Endif
	EndIf
EndIf

Dbselectarea("TRBSTC")
NGDELETRB("TRBSTC",cARQ)

Dbselectarea("TRB2")
USE
FErase(cARQ2 + GetDbExtension())
FErase(cInd90TRB2 + OrdBagExt())

//Deleta o arquivo temporario fisicamente
NGDELETRB("TRBTPY",cARQTRTPY)

If !lObjPai
	//GERA O.S AUTOMATICA POR CONTADOR
	DbSelectArea("ST9")
	cFilBem := ST9->T9_FILIAL
	If lGFrota
	   DbSetOrder(16)
	   If DbSeek(cPai)
	      cFilBem := ST9->T9_FILIAL
	   Else
	      cFilBem := " "
	   EndIf
	Endif
	DbsetOrder(1)

	If lRET
	   If cGERAPREV $ "SC" .And. (!Empty(nPOSCONT) .Or. !Empty(nPOSCONT2))
	      If NGCONFOSAUT(cGERAPREV)
	         NGGEROSAUT(cPAI,If(!Empty(nPOSCONT),nPOSCONT,nPOSCONT2),cFilBem)
	      EndIf
	   EndIf
	EndIf
	Dbselectarea("STC")
	If nOPC == 5
	   Dbseek(xFILIAL('STC'))
	Else
	   Dbgoto(nINIC)
	Endif
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGGENTRE090 ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³CRIA O OBJETO oTREE QUE GERENCIA OS NIVEIS                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGGENTRE090(oObjPai)
Local cDESC := SPACE(40), cDESC2
Local lObjPai := ( ValType(oObjPai) == "O" )

Local aItensOrdem := {}
Local aItens      := {}
Local nI          := 0
lTRB := .F.

If lTREE
   oTREE:END()
   lTREE := .F.
Endif

If (NGCADICBASE("TQC_PROGRA","D","TQC",.F.) .And. NGCADICBASE("TQD_PROGRA","D","TQD",.F.))
	asMenu := NGRIGHTCLICK("MNTA090")
Else
	asMenu := {{STR0056,"MNT90OSCOR()"},;               //"O.S.Corretiva"
	            {STR0029,"NGC090(TRBSTC->TC_COMPONE)"}}   //"Consulta de O.S"
EndIf

oTREE  := DbTree():NEW(055,012,150,272,If(!lObjPai,ODLG,oObjPai),If(!lObjPai,{|| NGMOVE090(oTREE:GETCARGO())},Nil),,.T.)
If lObjPai
	oTREE:Align := CONTROL_ALIGN_ALLCLIENT
EndIf
lTREE  := .T.

Dbselectarea("ST9")
Dbsetorder(1)
cDESC := If(Dbseek(xFILIAL('ST9')+cFIRST) .And. !Empty(cFIRST),ST9->T9_NOME,cDESC)

Dbselectarea("TRBSTC")
Dbsetorder(1)

lTRB := Dbseek(cFIRST)

If lTRB
   cDESC2   := cFIRST+REPLICATE(" ",25-Len(RTRIM(cFIRST)))
   cPRODESC := cDESC2 + ' - ' + cDESC
   DBADDTREE oTREE PROMPT cPRODESC OPENED RESOURCE "FOLDER5", "FOLDER6" CARGO cFIRST

	If lSequeSTC //Verifica se existe o campo TC_SEQUEN no dicionário ou base dados.

		While !EoF() .And. Alltrim(TRBSTC->TC_CODBEM) == Alltrim(cFIRST)

			nREC  := RECNO()
	      	cCOMP := TRBSTC->TC_COMPONE
	      	cITEM := If(ST9->(Dbseek(xFILIAL('ST9')+cCOMP)),ST9->T9_NOME," ")

			aAdd( aItens,{ cCOMP,cITEM,TRBSTC->TC_SEQUEN } )

			Dbgoto(nREC)
	      	Dbskip()

		End While

		// Ordena itens antes de exibir na árvore
		aItens := aSort( aItens,,,{ |x,y| x[3] < y[3] } )

		For nI := 1 To Len( aItens )

			cCOMP := aItens[nI][1]
			cITEM := aItens[nI][2]

			Dbselectarea("TRBSTC")
			If Dbseek(cCOMP)
		  		NGMAKTRE090(cCOMP, cITEM)
			Else
			  	cDESC2   := cCOMP+REPLICATE(" ",25-Len(RTRIM(cCOMP)))
			   	cPRODESC := cDESC2 + ' - ' + cITEM

			   	DBADDITEM oTREE PROMPT cPRODESC RESOURCE "FOLDER5" CARGO cCOMP

			Endif

		Next nI

	Else

		While !Eof() .And. Alltrim(TRBSTC->TC_CODBEM) == Alltrim(cFIRST)

	      nREC  := RECNO()
	      cCOMP := TRBSTC->TC_COMPONE
	      cITEM := If(ST9->(Dbseek(xFILIAL('ST9')+cCOMP)),ST9->T9_NOME," ")
	      Dbselectarea("TRBSTC")
		  If Dbseek(cCOMP)
		  	NGMAKTRE090(cCOMP, cITEM	)
		  Else
		  	cDESC2   := cCOMP+REPLICATE(" ",25-Len(RTRIM(cCOMP)))
		   	cPRODESC := cDESC2+' - '+cITEM
	   		DBADDITEM oTREE PROMPT cPRODESC RESOURCE "FOLDER5" CARGO cCOMP
		  Endif
	      Dbgoto(nREC)
	      Dbskip()
	   End
	EndIf

   DBENDTREE oTREE
Endif
oTREE:REFRESH()
oTREE:TREESEEK(cFIRST)
If !lObjPai
	ODLG:REFRESH()
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGMAKTRE090 ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca Itens filhos na estrutura - Funcao Recursiva         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGMAKTRE090(cPAI,cDESCPAI)
Local nREC,cDESC2

Local aItens      := {}
Local nI          := 0

cDESCPAI := If(ST9->(Dbseek(xFILIAL('ST9')+cPAI)),ST9->T9_NOME," ")
cDESC2   := cPAI+REPLICATE(" ",25-Len(RTRIM(cPAI)))
cPRODESC := cDESC2+' - '+cDESCPAI
DBADDTREE oTREE PROMPT cPRODESC OPENED RESOURCE "FOLDER5", "FOLDER6" CARGO cPAI

If lSequeSTC //Verifica se existe o campo TC_SEQUEN no dicionário ou base dados.

	While TRBSTC->TC_CODBEM == cPAI .And. !TRBSTC->( Eof() )
		nREC  := RECNO()
	   	cCOMP := TRBSTC->TC_COMPONE
	   	cITEM := If(ST9->(Dbseek(xFILIAL('ST9')+cCOMP)),ST9->T9_NOME," ")

		aAdd( aItens,{ TRBSTC->TC_COMPONE,cITEM,TRBSTC->TC_SEQUEN } )

		Dbgoto(nREC)
	   	Dbskip()
	End While

	aItens := aSort( aItens,,,{ |x,y| x[3] < y[3] } )

	For nI := 1 To Len( aItens )

		cCOMP := aItens[nI][1]
	   	cITEM := aItens[nI][2]

		If Dbseek(cCOMP)
	    	NGMAKTRE090(cCOMP)
		Else
			cDESC2   := cCOMP+REPLICATE(" ",25-Len(RTRIM(cCOMP)))
	      	cPRODESC := cDESC2+' - '+cITEM
			DBADDITEM oTREE PROMPT cPRODESC RESOURCE "FOLDER5" CARGO cCOMP

		EndIf

	Next nI

Else

	While TRBSTC->TC_CODBEM == cPAI .And. !TRBSTC->(Eof())
	   nREC  := RECNO()
	   cCOMP := TRBSTC->TC_COMPONE
	   cITEM := If(ST9->(Dbseek(xFILIAL('ST9')+cCOMP)),ST9->T9_NOME," ")
	   Dbselectarea("TRBSTC")
	   If Dbseek(cCOMP)
	      NGMAKTRE090(cCOMP)
	   Else
	      	cDESC2   := cCOMP+REPLICATE(" ",25-Len(RTRIM(cCOMP)))
	      	cPRODESC := cDESC2+' - '+cITEM
      		DBADDITEM oTREE PROMPT cPRODESC RESOURCE "FOLDER5" CARGO cCOMP
	   Endif
	   Dbgoto(nREC)
	   Dbskip()
	End

EndIf

DBENDTREE oTREE
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGMAKTRB090 ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclui no arquivo de trabalho os itens filhos              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGMAKTRB090(cPAI,cLocPai)
Local nREC,ng1

DbSelectArea( "STC" )
While !Eof() .And. STC->TC_FILIAL == xFILIAL('STC') .And.;
   STC->TC_CODBEM == cPAI

   nREC  := RECNO()
   cCOMP := STC->TC_COMPONE
   TRBSTC->(DbAppend())
   For ng1 := 1 TO FCOUNT()
      TRBSTC->(FieldPut(ng1,STC->(FIELDGET(ng1))))
   Next ng1
   TRBSTC->TC_FAMBEM  := EVAL(bFAMI, STC->TC_CODBEM)
   TRBSTC->TC_FAMCOMP := EVAL(bFAMI, STC->TC_COMPONE)
   TRBSTC->TC_LOCBEM  := cLocPai
   TRBSTC->TC_OK      := "N"
   TRBSTC->TC_COMPNOV := "N"

   // CENTRO DE CUSTO,TRABALHO E CALENDARIO DO COMPONENTE
   Dbselectarea("ST9")
   If Dbseek(xFILIAL('ST9')+STC->TC_COMPONE)
      TRBSTC->TC_CCUSTO  := ST9->T9_CCUSTO
      TRBSTC->TC_CENTRAB := ST9->T9_CENTRAB
      TRBSTC->TC_CALENDA := ST9->T9_CALENDA
      TRBSTC->TC_CONT1AT := ST9->T9_POSCONT
      If lStatus .AND. cPrograma == "MNTA090"
         TRBSTC->TC_STATUS := ST9->T9_STATUS
      Endif
   Endif

   Dbselectarea("TPE")
   Dbsetorder(01)
   If Dbseek(xFILIAL("TPE")+cCOMP)
      TRBSTC->TC_CONT2AT := TPE->TPE_POSCON
   EndIf

   // BUSCA O VALOR DOS CONTADORES NO HISTORICO
   Dbselectarea("STZ")
   Dbsetorder(1)
   If Dbseek(xFILIAL('STZ')+cCOMP)
      While !Eof() .And. STZ->TZ_FILIAL = Xfilial('STZ') .And. STZ->TZ_CODBEM == cCOMP
         If STZ->TZ_TIPOMOV = 'E'
            TRBSTC->TC_CONTAD1 := STZ->TZ_POSCONT
            TRBSTC->TC_CONTAD2 := STZ->TZ_POSCON2
            TRBSTC->TC_HORAIMP := STZ->TZ_HORAENT
            Exit
         Endif
         Dbselectarea("STZ")
         Dbskip()
      End
   Endif

	If lSequeSTC
		TRBSTC->TC_SEQUEN := STC->TC_SEQUEN
   		Mnt090AdFi( STC->TC_CODBEM,STC->TC_COMPONE,STC->TC_SEQUEN )
   	EndIf

	MsUnlock()

   Dbselectarea("STC")
   cLoc := TRBSTC->TC_LOCALIZ
   If Dbseek(xFILIAL('STC')+cCOMP)
      NGMAKTRB090(cCOMP,cLoc)
   Endif
   Dbgoto(nREC)
   Dbskip()
End
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGCHKPAI090 ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consiste se o bem esta cadastro em outra estrutura como pai³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGCHKPAI090(cPAI)
Local cDESC2

If !ST9->(Dbseek(xFILIAL('ST9')+cPAI))
   HELP(" ",1,"CODNEXIST")
   Return .F.
Endif
If ST9->T9_SITBEM == 'I'
   HELP(" ",1,"BEMINATIV")
   Return .F.
EndIf
If ST9->T9_SITBEM == 'T'
   Help(" ",1,"BEMTRANSF",,STR0100,3,1) //"Bem informado foi TRANSFERIDO, portanto não pode fazer parte da estrutura."
	Return .F.
EndIf

Dbselectarea("STC")
lFOUND := Dbseek(xFILIAL('STC')+cPAI)
Dbselectarea("TRBSTC")
If lFOUND
   HELP(" ",1,"A090JAEPAI")
   Return .F.
Endif

lOPT2 := If(ST9->T9_TEMCONT = "N",.F.,.T.)

Dbselectarea("TPE")
Dbsetorder(1)
If Dbseek(xFILIAL("TPE")+cPAI)
   TIPOACOM2 := .T.
Endif

Store ST9->T9_DTULTAC To dULTACOM,dOLDACOM
Store ST9->T9_POSCONT To nOLDCONT,nPOSCONT
Store TPE->TPE_DTULTA To dDATA1,dDATA2

nPOSCONT2 := TPE->TPE_POSCON
cDESC     := ST9->T9_NOME
cFIRST    := cPAI

oDESC:REFRESH()

cDESC2   := cPAI+REPLICATE(" ",25-Len(RTRIM(cPAI)))
cPRODESC := cDESC2+' - '+cDESC
DBADDTREE oTREE PROMPT cPRODESC OPENED RESOURCE "FOLDER5", "FOLDER6" CARGO cPAI
DBENDTREE oTREE
oTREE:REFRESH()
oTREE:SETFOCUS()
lOPT := .F.

cCODFAM := ST9->T9_CODFAMI
If lGFrota
   cModelo := ST9->T9_TIPMOD
Endif

cCCUSTO := ST9->T9_CCUSTO
cCCTRAB := ST9->T9_CENTRAB
cCALEND := ST9->T9_CALENDA

oBtni:Enable()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGINCFIL090 ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclusao dos elementos da estrutura                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGINCFIL090(nOPC)
Local cITEM,dDATA,cCOD,cLOCA,nVALUE,cDESC2,ng2,xy
Local oMenu
Local aSUB := {OEMTOANSI(STR0010),; //"Pesquisa"
               OEMTOANSI(STR0011),; //"Visualiza‡Æo"
               OEMTOANSI(STR0012),; //"InclusÆo"
               OEMTOANSI(STR0013),; //"Altera‡Æo"
               OEMTOANSI(STR0014)}  //"ExclusÆo"

Local lCOMPNOVO := .F.
Private oDLG2,oCOD,lRET := .F.
Private aTELA[0][0],aGETS[0],aHEADER[0],CONTINUA,nUSADO:=0
Private LECOMPONE,LELOCALIZ,LECCUSTO,LECENTRAB,LECALENDA,LEDATAINI,; //logicas
        LECONTEUM,LECONTEDO,LEHORASAI,l090DS,l090HS,l090DTVAL,l090HI
Private aCONTADO,aCOMPONE,aOBRIGAT,cHORSAIDA := '  :  ',dDATASAI,cHORAUX
Private cLOCALINI
Private M->t9_CATBEM := Space(1)
Private lFrota :=  GetNewPar('MV_NGMNTFR','N') == 'S' // Variavel utilizada na construção da tela de inclusão de Status através do F3.

bCAMPO := {|nCPO| Field(nCPO)}
M->TC_COMPONE := Space(Len(stc->tc_compone))
M->TC_LOCALIZ := Space(Len(stc->tc_localiz))
M->TC_CCUSTO  := Space(Len(si3->i3_custo))
M->TC_CENTRAB := Space(Len(shb->hb_cod))
M->TC_CALENDA := Space(Len(sh7->h7_codigo))
M->TC_DATAINI := dDATABASE
M->H7_DESCRI  := Space(40)
M->HB_NOME    := Space(40)
M->I3_DESC    := Space(40)
If lStatus
   cStatus := Space(Len(cStatus))
Endif

vOPCAO        := nOPC
cCOD          := oTREE:GETCARGO()

Store {"S","N"} To aCONTADO,aCOMPONE,aOBRIGAT
Store Space(40) To cPROD,cNOMLOCA
Store .T. To LECOMPONE,LELOCALIZ,LECCUSTO,LECENTRAB,LECALENDA,LEDATAINI,;
             LECONTEUM,LECONTEDO, LESTATUS
Store .F. To l090DS,l090HS,l090DTVAL,l090HI
nCONTE2 := 0


LEHORASAI := .F.
If STR(nOPC,1) $ "2/4/5" .And. cCOD == cPAI
   Return .T.
Endif
If nOPC == 3
   For ng2 := 1 TO FCount()
      M->&(EVAL(bCampo,ng2)) := &(EVAL(bCampo,ng2))
      If ValType(M->&(EVAL(bCampo,ng2))) == "C"
         M->&(EVAL(bCampo,ng2)) := SPACE(Len(M->&(EVAL(bCampo,ng2))))
      Elseif ValType(M->&(EVAL(bCampo,ng2))) == "N"
         M->&(EVAL(bCampo,ng2)) := 0
      Elseif ValType(M->&(EVAL(bCampo,ng2))) == "D"
         M->&(EVAL(bCampo,ng2)) := cTod("  /  /  ")
      Elseif ValType(M->&(EVAL(bCampo,ng2))) == "L"
         M->&(EVAL(bCampo,ng2)) := .F.
      Endif
   Next ng2
   M->TC_DATAINI := DDATABASE
   M->TC_CCUSTO  := cCCUSTO
   M->TC_CENTRAB := cCCTRAB
   M->TC_CALENDA := cCALEND
   M->I3_DESC    := NGSEEK('SI3',M->TC_CCUSTO,1,'I3_DESC')
   M->HB_NOME    := NGSEEK('SHB',M->TC_CENTRAB,1,'HB_NOME')
   M->H7_DESCRI  := NGSEEK('SH7',M->TC_CALENDA,1,'H7_DESCRI')
   lREFRESH := .T.
   lCOMPNOVO := .T.
Else
   Dbselectarea("TRBSTC")
   Dbsetorder(2)
   Dbseek(cCOD)
   LECOMPONE := .F.
   If nOPC = 5  // DELETA COMPONENTE DA ESTRUTURA
      Store .F. To LECOMPONE,LELOCALIZ,LECCUSTO,LECENTRAB,LECALENDA,;
                   LEDATAINI,LECONTEUM,LECONTEDO

		If lGFrota
			dbSelectArea("TQS")
			dbSetOrder(01)
			If dbSeek(xFilial("ST9")+TRBSTC->TC_COMPONE)
		      MsgInfo(STR0097+chr(13)+STR0095+" "+STR0092+chr(13)+STR0098,STR0063) //"Nao e permitido excluir um bem de categoria pneu na estrutura."###" da Rotina de O.S. Corretiva."
		      Return .F.
		   Endif
		   Dbselectarea("TRBSTC")
		Endif

      Dbselectarea("STZ")
      Dbsetorder(1)
      If Dbseek(xFILIAL('STZ')+trbstc->tc_compone+"E")
         LEHORASAI := .T.
      Endif

   Elseif nOPC = 2   // BOTAO DA DIREITA CLICADO ( VISUALIZACAO )
      Store .F. To LELOCALIZ,LECCUSTO,LECENTRAB,LECALENDA,LEDATAINI,;
                   LECONTEUM,LECONTEDO
   Endif

   cLOCALINI     := trbstc->tc_localiz //Localizacao inicial do bem
   cHORSAIDA     := trbstc->tc_horaimp
   M->TC_COMPONE := trbstc->tc_compone
   M->TC_LOCALIZ := trbstc->tc_localiz
   M->TC_CCUSTO  := trbstc->tc_ccusto
   M->TC_CENTRAB := trbstc->tc_centrab
   M->TC_CALENDA := trbstc->tc_calenda
   nCONTE1       := trbstc->tc_contad1
   nCONTE2       := trbstc->tc_contad2
   M->TC_DATAINI := trbstc->tc_dataini
   If lStatus .AND. cPrograma == "MNTA090"
      cStatus := trbstc->tc_Status
   Endif

   If !Empty(M->TC_COMPONE) .And. ST9->(Dbseek(xFILIAL('ST9')+M->TC_COMPONE))
      cPROD := ST9->T9_NOME
   Endif
   If !Empty(M->TC_LOCALIZ) .And. TPS->(Dbseek(xFILIAL("TPS")+M->TC_LOCALIZ))
      cNOMLOCA := TPS->TPS_NOME
   Endif
   If ST9->(FOUND())
      M->TC_CCUSTO  := ST9->T9_CCUSTO
      M->TC_CENTRAB := ST9->T9_CENTRAB
      M->TC_CALENDA := ST9->T9_CALENDA
      M->I3_DESC    := NGSEEK('SI3',M->TC_CCUSTO,1,'I3_DESC')
      M->HB_NOME    := NGSEEK('SHB',M->TC_CENTRAB,1,'HB_NOME')
      M->H7_DESCRI  := NGSEEK('SH7',M->TC_CALENDA,1,'H7_DESCRI')
		If lCatBem
	      M->t9_CATBEM  := If(lStatus,ST9->T9_CATBEM,Space(1))
	      If ST9->T9_CATBEM == '3'
	          LELOCALIZ := .F.
		      If lStatus
		      	LESTATUS  := .F.
		      EndIf
	      EndIf
	 	EndIf
   Endif

   LECONTEUM := If(st9->t9_temcont = "S",.T.,.F.)
   LECONTEDO := If(st9->t9_temcont = "S" .And.;
                  TPE->(Dbseek(xFILIAL('TPE')+M->TC_COMPONE)),.T.,.F.)

   lREFRESH := .T.
   Dbsetorder(1)
   lCOMPNOVO := If(TRBSTC->TC_COMPNOV == "S", .T.,.F.)
Endif


cTITULO := STR0019+aSUB[nOPC]+STR0020 //"Estrutura - "###"Componente"
DEFINE MSDIALOG oDLG2 FROM 18,20 TO 33.5,120 TITLE OEMTOANSI(cTITULO) COLOR CLR_BLACK,CLR_WHITE
@ 05,008 SAY OEMTOANSI(STR0009) SIZE 47,07 OF oDLG2 PIXEL COLOR CLR_HBLUE //"Componente"
@ 05,045 MSGET M->TC_COMPONE SIZE 100,07 OF oDLG2 PIXEL PICTURE '@!' F3 "ST9";
   VALID EXISTCPO("ST9",M->TC_COMPONE) .And. CHKFILHO(M->TC_COMPONE) .And.;
   MOSCENCALE() WHEN LECOMPONE HASBUTTON

@ 05,145 MSGET SubStr(cPROD,1,34) SIZE 150,07 OF oDLG2 PIXEL PICTURE '@!' WHEN .F.

@ 18,008 SAY OEMTOANSI(STR0022) SIZE 47,07 OF oDLG2 PIXEL //"Localizacao"
@ 18,045 MSGET M->TC_LOCALIZ SIZE 40,07 OF oDLG2 PIXEL PICTURE '@!' F3 "TPS";
   VALID NG090CHK1() .And. CHKLOCA(M->TC_LOCALIZ,M->TC_COMPONE) WHEN LELOCALIZ HASBUTTON


@ 18,145 MSGET cNOMLOCA SIZE 120,07 OF oDLG2 PIXEL PICTURE '@!' WHEN .F.

@ 30,008 SAY OEMTOANSI(STR0040) SIZE 47,07 OF oDLG2 PIXEL COLOR CLR_HBLUE //Centro Custo
@ 30,045 MSGET M->TC_CCUSTO SIZE 100,07 OF oDLG2 PIXEL PICTURE '@!' F3 "SI3";
   VALID Existcpo("SI3",M->TC_CCUSTO) .And. NG090CHK2() WHEN .F. HASBUTTON

@ 30,145 MSGET M->I3_DESC SIZE 120,07 OF oDLG2 PIXEL PICTURE '@!' WHEN .F.

@ 43,008 SAY OEMTOANSI(STR0042) SIZE 47,07 OF oDLG2 PIXEL //"C.Trabalho"
@ 43,045 MSGET M->TC_CENTRAB SIZE 40,07 OF oDLG2 PIXEL PICTURE '@!' F3 "SHB";
   VALID NG090CHK3() WHEN .F. HASBUTTON

@ 43,145 MSGET M->HB_NOME SIZE 120,07 OF oDLG2 PIXEL PICTURE '@!' WHEN .F.

@ 56,008 SAY OEMTOANSI(STR0044) SIZE 47,07 OF oDLG2 PIXEL COLOR CLR_HBLUE //"Calendario"
@ 56,045 MSGET M->TC_CALENDA SIZE 25,07 OF oDLG2 PIXEL PICTURE '@!' F3 "SH7";
   VALID Existcpo("SH7",M->TC_CALENDA) .And. NG090CHK4() WHEN LECALENDA HASBUTTON

@ 56,145 MSGET M->H7_DESCRI SIZE 120,07 OF oDLG2 PIXEL PICTURE '@!' WHEN .F.

If nOPC = 5
   LEDATAINI := .T.
   LECONTEUM := If(lOPT2    ,.T.,.F.)
   LECONTEDO := If(TIPOACOM2,.T.,.F.)
   dDATASAI  := M->TC_DATAINI
   cHORAUX   := cHORSAIDA
   If LEHORASAI
      @ 69,008 SAY OEMTOANSI(STR0054) SIZE 48,08 OF oDLG2 PIXEL //"Data Saida
      @ 69,100 SAY OEMTOANSI(STR0059) SIZE 35,08 OF oDLG2 PIXEL //"Hora Saida
      @ 69,045 MSGET M->TC_DATAINI SIZE 45,08 OF oDLG2 PIXEL VALID MNTA090DS() HASBUTTON
      @ 69,145 MSGET cHORSAIDA SIZE 10,08 OF oDLG2 PIXEL Picture "99:99";
                VALID MNTA090HS()
   Else
      @ 69,008 SAY OEMTOANSI(STR0046) SIZE 47,07 OF oDLG2 PIXEL //"Data Implant"
      @ 69,100 SAY OEMTOANSI(STR0060) SIZE 35,08 OF oDLG2 PIXEL //"Hora Implant
      @ 69,045 MSGET M->TC_DATAINI SIZE 45,08 OF oDLG2 PIXEL When .F. HASBUTTON
      @ 69,145 MSGET cHORSAIDA SIZE 10,08 OF oDLG2 PIXEL Picture "99:99" When .F.
      Store .F. To LECONTEUM,LECONTEDO
   Endif
Else
   @ 69,008 SAY OEMTOANSI(STR0046) SIZE 47,07 OF oDLG2 PIXEL //"Data Implant"
   @ 69,100 SAY OEMTOANSI(STR0060) SIZE 35,08 OF oDLG2 PIXEL //"Hora Implant
   @ 69,045 MSGET M->TC_DATAINI SIZE 45,08 OF oDLG2 PIXEL VALID NG90DTVAL() When lCOMPNOVO HASBUTTON
   @ 69,145 MSGET cHORSAIDA SIZE 10,08 OF oDLG2 PIXEL Picture "99:99";
            VALID MNTA090HI() When lCOMPNOVO
Endif

@ 69,180 SAY OEMTOANSI(STR0047) SIZE 47,07 OF oDLG2 PIXEL //"Contador 1"
@ 69,215 MSGET nCONTE1 SIZE 40,07 OF oDLG2 PIXEL PICTURE "@E 999,999,999";
         WHEN If(lOPT2 .And. LECONTEUM .And. lCOMPNOVO,.T.,.F.)

@ 82,008 SAY OEMTOANSI(STR0023) SIZE 47,07 OF oDLG2 PIXEL  //"Contador 2"
@ 82,045 MSGET nCONTE2 SIZE 40,07 OF oDLG2 PIXEL PICTURE "@E 999,999,999";
         WHEN If(lOPT2 .And. LECONTEDO .And. lCOMPNOVO,.T.,.F.)

If lStatus
   @ 82,100 SAY OEMTOANSI(STR0093) SIZE 30,07 OF oDLG2 PIXEL  //"Status"
   @ 82,145 MSGET cStatus SIZE 5,07 OF oDLG2 PIXEL PICTURE "@!";
         Valid MNTA090STA(cStatus) F3 "TQYFIL" WHEN LESTATUS .And. (vOPCAO = 3 .Or. vOPCAO = 4 .Or. vOPCAO = 5) HASBUTTON
Endif


If STR(nOPC,1) $ "3/4"
   DEFINE SBUTTON FROM 93,198 TYPE 1 ENABLE OF oDlg2 ACTION MNTA090IM(nOPC,nCONTE1,nCONTE2,cHORSAIDA,LECONTEUM,;
                                                                      LECONTEDO,lCOMPNOVO,lOPT2)
ElseIf STR(nOPC,1) = "5"
   DEFINE SBUTTON FROM 93,198 TYPE 1 ENABLE OF oDlg2 ACTION MNTA090DC()
Endif

DEFINE SBUTTON FROM 93,169 TYPE 15 ENABLE OF oDlg2 ACTION (NGVIEWE090())
DEFINE SBUTTON FROM 93,227 TYPE 2  ENABLE OF oDLG2 ACTION (lRET := .F.,oDLG2:END())

NGPOPUP(aSMenu,@oMenu)
oDlg2:bRClicked:= { |o,x,y| oMenu:Activate(x,y,oDlg2)}

ACTIVATE MSDIALOG oDLG2

If nOPC == 2
   Return .T.
Endif
If lRET .And. (STR(nOPC,1) $ "3/4")
   If nOPC == 3

      M->TC_CODBEM := oTREE:GETCARGO()
      If Empty(M->TC_CODBEM)
         M->TC_CODBEM := oTREE:GETCARGO()
      Endif
      aAreaTRB := TRBSTC->(GetArea())
      Dbselectarea("TRBSTC")
      dbSetOrder( 02 )
      cLocBem := ''
      If dbSeek(M->TC_CODBEM)
      	cLocBem := TRBSTC->TC_LOCALIZ
	  EndIf
	  RestArea(aAreaTRB)

      TRBSTC->(dbAppend())
      TRBSTC->TC_TIPOEST := 'B'
      TRBSTC->TC_CODBEM  := M->TC_CODBEM
      TRBSTC->TC_COMPONE := M->TC_COMPONE
      TRBSTC->TC_SEQRELA := cSEQ
      TRBSTC->TC_FAMBEM  := EVAL(bFAMI, TRBSTC->TC_CODBEM)
      TRBSTC->TC_FAMCOMP := EVAL(bFAMI, M->TC_COMPONE)
      TRBSTC->TC_LOCBEM  := cLocBem
      TRBSTC->TC_OK      := "N"
      TRBSTC->TC_COMPNOV := "S"
      TRBSTC->TC_CONTAD1 := nCONTE1
      TRBSTC->TC_CONTAD2 := nCONTE2
      TRBSTC->TC_CONT1AT := nCONTE1
      TRBSTC->TC_CONT2AT := nCONTE2

      If lStatus .AND. cPrograma == "MNTA090"
         trbstc->tc_Status := cStatus
      Endif

		If lSequeSTC .And. lCOMPNOVO
      		Mnt090AdFi( M->TC_CODBEM,M->TC_COMPONE )
		EndIf

      NGSEGTRE90(TRBSTC->TC_COMPONE)

      dbSelectArea("TRBTPY")
      TRBTPY->(DbAppend())
      TRBTPY->CODBEM  := TRBSTC->TC_CODBEM
      TRBTPY->COMPONE := TRBSTC->TC_COMPONE
      TRBTPY->TIPOEST := "B"

      //Busca as pecas de reposicao do componente
      aULTPECASR := NGPEUTIL(TRBSTC->TC_COMPONE)

      For xy := 1 To Len(aULTPECASR)
          dbSelectArea("TRBTPY")
          TRBTPY->(DbAppend())
          TRBTPY->CODBEM  := TRBSTC->TC_COMPONE
          TRBTPY->COMPONE := TRBSTC->TC_COMPONE
          TRBTPY->TIPOEST := "P"
          TRBTPY->CODINSU := aULTPECASR[xy][1]
          TRBTPY->DESCPEC := NGSEEK("SB1",aULTPECASR[xy][1],1,'SubStr(B1_DESC,1,20)')
          TRBTPY->DATAULT := aULTPECASR[xy][2]
          TRBTPY->HORAULT := aULTPECASR[xy][3]
      Next xy
   Else
      cSEQ := Space(Len(stc->tc_seqrela))
      cCOD := M->TC_COMPONE
      Dbselectarea("TRBSTC")
      dbSetOrder(01)
      dbSeek(cCOD)
      While TRBSTC->TC_CODBEM == cCOD
      	RecLock("TRBSTC",.F.)
      	TRBSTC->TC_LOCBEM := M->TC_LOCALIZ
      	MsUnLock("TRBSTC")
      	TRBSTC->(dbSkip())
      EndDo
      dbSetOrder(2)
      dbSeek(cCOD)
   Endif
   Dbselectarea("TRBSTC")
   TRBSTC->TC_LOCALIZ := M->TC_LOCALIZ
   TRBSTC->TC_DATAINI := M->TC_DATAINI
   TRBSTC->TC_CCUSTO  := M->TC_CCUSTO
   TRBSTC->TC_CENTRAB := M->TC_CENTRAB
   TRBSTC->TC_CALENDA := M->TC_CALENDA
   TRBSTC->TC_HORAIMP := cHORSAIDA
   TRBSTC->TC_CONTAD1 := nCONTE1
   TRBSTC->TC_CONTAD2 := nCONTE2
	If lStatus .AND. cPrograma == "MNTA090"
      trbstc->tc_Status := cStatus
   Endif

   MsUnLock( "TRBSTC" )
   Dbselectarea("STC")
   cLoc := TRBSTC->TC_LOCALIZ
   If Dbseek(xFILIAL('STC')+TRBSTC->TC_COMPONE)
      NGMAKTRB090(TRBSTC->TC_COMPONE,cLoc)
   Endif
Elseif lRET .And. (STR(nOPC,1) $ "5")
   oTREE:DELITEM()
   oTREE:REFRESH()
   Dbselectarea("TRBSTC")
   RecLock("TRBSTC",.F.)
   TRBSTC->TC_CCUSTO  := M->TC_CCUSTO
   TRBSTC->TC_CENTRAB := M->TC_CENTRAB
   TRBSTC->TC_CALENDA := M->TC_CALENDA
   TRBSTC->TC_DATAINI := M->TC_DATAINI
   TRBSTC->TC_CONTAD1 := nCONTE1
   TRBSTC->TC_CONTAD2 := nCONTE2
   TRBSTC->TC_HORASAI := cHORSAIDA
   If lStatus .AND. cPrograma == "MNTA090"
      trbstc->tc_Status := cStatus
   Endif

   MSUNLOCK()
   TRBSTC->(DBDELETE())
Endif
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CHKFILHO    ³ Autor ³                     ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consiste se o bem FILHO esta cadastro em outra estrutura   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CHKFILHO(cITEM)  // ESTA FUNCAO NAO PODERµ SER RENOMIADA PORQUE E CHAMADA DO SX3
Local lFOUND   := .F., cPAI
Local lCatBem  := NGCADICBASE('T9_CATBEM','A','ST9',.F.)
cPAI := oTREE:GETCARGO()
LECONTEDO := .F.

If Empty(cPAI)
   cPAI := oTREE:GETCARGO()
Endif

cPAI := Alltrim(cPAI)
ST9->(Dbseek(xFILIAL('ST9')+cPAI))
If !ST9->(Dbseek(xFILIAL('ST9')+cITEM))
   HELP(" ",1,"CODNEXIST")
   Return .F.
Endif
If ST9->T9_SITBEM == 'I'
   HELP(" ",1,"BEMINATIV")
   Return .F.
Endif
If ST9->T9_SITBEM == 'T'
   Help(" ",1,"BEMTRANSF",,STR0100,3,1) //"Bem informado foi TRANSFERIDO, portanto não pode fazer parte da estrutura."
	Return .F.
EndIf

If lGFrota
   If NGIFDBSEEK("TQS",cITEM,1,.F.)
      MsgInfo(STR0094+chr(13)+STR0095+" "+STR0092+" da Rotina de"+chr(13)+"Ordem de Serviço Corretiva.",STR0063)
      Return .F.
   Endif
Endif

dDTIMPL := ST9->T9_DTCOMPR
M->T9_CATBEM := If(lCatBem,ST9->T9_CATBEM,Space(1))

Dbselectarea("TRBSTC")
Dbsetorder(2)
lFOUND := Dbseek(cITEM)
Dbsetorder(1)
If Dbseek(cITEM) .OR. (cPAI == Alltrim(cITEM))
   HELP(" ",1,"A090CODPAI")
   Return .F.
Endif

If !lFOUND
   Dbselectarea("STC")
   Dbsetorder(3)
   lFOUND := Dbseek(xFILIAL('STC')+cITEM)
   Dbsetorder(1)
Endif

If !lFOUND
   Dbselectarea("TRBSTC")
   Dbgotop()
   While !Eof()
      If TRBSTC->TC_CODBEM == cITEM
         lFOUND := .T.
         nCONTE1 := TRBSTC->TC_CONTAD1
         nCONTE2 := TRBSTC->TC_CONTAD2
         Exit
      Endif
      Dbskip()
   End
   xx := cPAI
   Dbselectarea("STC")
   Dbsetorder(2)
   While .T.
      If Dbseek(xFILIAL('STC')+xx)
         If STC->TC_CODBEM == cITEM
            lFOUND := .T.
            Exit
         Endif
      Else
         Exit
      Endif
      If XX == STC->TC_COMPONE
         Exit
      Endif
      xx := STC->TC_COMPONE
   End
   Dbsetorder(1)
Endif

If lFOUND
   HELP(" ",1,"A090NODES2",,cITEM,2,26)
   Return .F.
Endif

Dbselectarea("TRBSTC")
cPROD := ST9->T9_NOME

LECONTEUM := If(st9->t9_temcont = "S",.T.,.F.)
LECONTEDO := If(st9->t9_temcont = "S" .And.;
                TPE->(Dbseek(xFILIAL('TPE')+M->TC_COMPONE)),.T.,.F.)

nCONTE1  := st9->t9_poscont
nCONTE2  := If(TPE->(Dbseek(xFILIAL("TPE")+M->TC_COMPONE)),TPE->TPE_POSCON,0)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CHKLOCA     ³ Autor ³                     ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistˆncia da localizacao                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CHKLOCA(cLOCA,cComp)

If Empty(cLOCA)
   cNOMLOCA := SPACE(40)
   Return .T.
Endif

dbSelectArea("ST9")
dbSetOrder(1)
If dbSeek(xFilial("ST9")+cComp)

	dbSelectArea("ST6")
	dbSetOrder(1)
	If dbSeek(xFilial("ST6")+ST9->T9_CODFAMI)

		If ST6->T6_PERLOCA == "2"

			If !TPS->(Dbseek(xFILIAL("TPS")+cLOCA))
			   HELP(" ",1,"REGNOIS")
			   Return .F.
			   lMENU := .F.
			Endif

			TRBSTC->(Dbgotop())
			While !TRBSTC->(Eof())
			   If Alltrim(cLOCA) == Alltrim(TRBSTC->TC_LOCALIZ)
     			   HELP(" ",1,"LOCALJAEXI")
				   Return .F.
			   Endif
			   TRBSTC->(Dbskip())
			End
		EndIf
	EndIf
EndIf

cNOMLOCA := TPS->TPS_NOME

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGATUES090  ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o arquivo de Estrutura (STC) baseado no arquivo de ³±±
±±³          ³           de Trabalho (TRBSTC)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGATUES090(cPAI,nOPC)
Local lFIRST := .T., OLDSEQ, ze, yg, gg, mm, iy, xE := 0,i
Local aVETPAIDIF := {}
Local cCenTraba  := ""
nDIF  := 0
nDIF2 := 0

DbSelectArea("STC")
Set Filter To
Set Filter To STC->TC_FILIAL = xFilial("STC") .And. STC->TC_TIPOEST == "F"

DbSelectArea("ST9")
DbSetOrder(01)
Dbseek(xfilial("ST9")+cPAI)

cCODFAM09 := ST9->T9_CODFAMI+Space(Len(ST9->T9_CODBEM)-Len(ST9->T9_CODFAMI))
aESTFAM09 := NGCOMPEST(cCODFAM09,"F",.T.,.F.,.T.,Nil,Nil,ST9->T9_TIPMOD)

DbSelectArea("STC")
Set Filter To STC->TC_FILIAL = xFilial("STC") .And. STC->TC_TIPOEST == "B"

DbSelectArea("TRBSTC")
aDBF  := DbStruct()

cArq3 := CriaTrab(aDBF)
dbUseArea(.T.,,cArq3,"TRBXC",.F.)
cIndTRBXC := CriaTrab(Nil, .F.)

IndRegua("TRBXC",cIndTRBXC,"TC_COMPONE+TC_CODBEM",,,STR0085) //"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cIndTRBXC + OrdBagExt())

SET DELETE OFF
DbSelectArea("TRBSTC")
DbSetOrder(01)
nREGSTC := Recno()
DbGotop()
While !Eof()

   DbSelectArea("TRBXC")
   DbAppend()
   For iy := 1 To TRBSTC->(FCount())
      x := "TRBSTC->"+FieldName(iy)
      y := "TRBXC->"+FieldName(iy)
      Replace &y. with &x.
   Next iy

   DbSelectArea("TRBSTC")
   DbSkip()
End
DbGoto(nREGSTC)
SET DELETE ON

Dbselectarea("STC")
Set Filter To
Dbsetorder(1)

Dbselectarea("ST9")
Dbsetorder(1)

If Dbseek(xFILIAL("ST9")+cPAI)
   If ST9->T9_TEMCONT <> "N"

      If nPOSCONT > 0
         NGTRETCON(cPAI,dULTACOM,nPOSCONT,cHORALE1,1,,.T.)
      Endif
      Dbselectarea("TPE")
      Dbsetorder(1)
      If Dbseek(xFILIAL("TPE")+cPAI)
         If nPOSCONT2 > 0
            NGTRETCON(cPAI,dDATA1,nPOSCONT2,cHORALE2,2,,.F.)
         Endif
      Endif
   Endif
Endif

Dbselectarea("ST9")
Dbseek(xFILIAL('ST9')+cPAI)
nCONTPAI := ST9->T9_POSCONT

//SEGUNDO CONTADOR
Dbselectarea("TPE")
Dbseek(xFILIAL("TPE")+cPAI)
nCONTPAI2 := TPE->TPE_POSCON
dUTLPAI   := TPE->TPE_DTULTA
SET DELETE OFF
aCOMPNOVO := {}
aBEMTCONT := {}
Dbselectarea("TRBSTC")
DbSetOrder(1)
Dbgotop()

While !Eof()
   OLDSEQ := TRBSTC->TC_SEQRELA

   If DELETED()
      SET DELETE ON
      If TRBSTC->TC_COMPNOV = 'N'

         cBEMPESTC := TRBSTC->TC_CODBEM+TRBSTC->TC_COMPONE
         // Deleta o pai/filho
         // BLOCO NOVO

         MNTA090ASTZ(TRBSTC->TC_COMPONE,nOPC)

         Dbselectarea("ST9")
         dbSetOrder(1)
         If Dbseek(xFILIAL('ST9')+TRBSTC->TC_COMPONE)
            RecLock("ST9",.F.)
            ST9->T9_ESTRUTU := "N"
				If lStatus .AND. cPrograma == "MNTA090"
					st9->t9_Status := TRBSTC->TC_STATUS
				Endif
            MsUnLock("ST9")
         Endif

         //Procura o bem pai do componente
         cVBEMPAI := NGTBEMPTE(TRBSTC->TC_COMPONE,"TRBXC")
         nCONT1  := TRBSTC->TC_CONTAD1
         nCONT2  := TRBSTC->TC_CONTAD2

         lREPAS090 := .T.
         dbSelectArea("ST9")
         dbSetOrder(01)
         If dbseek(xFILIAL("ST9")+TRBSTC->TC_COMPONE)

            //Verifica pela estrutura padrao se o contador do bem pai deve repassado para o comp.
            //na nova localizacao
            If Len(aESTFAM09) > 0
               cCODF09 := ST9->T9_CODFAMI+Space(Len(ST9->T9_CODBEM)-Len(ST9->T9_CODFAMI))
               nPOSF09 := aSCAN(aESTFAM09,{|x| x[1]+x[2] = cCODF09+TRBSTC->TC_LOCALIZ})
               If nPOSF09 > 0 .And. aESTFAM09[nPOSF09,3] = "N"
                  lREPAS090 := .F.
               EndIf
            EndIf

            //Carrrega o contador do pai do componente
            If ST9->T9_TEMCONT = "S"

               aCONTACUM := NGACUMEHIS(TRBSTC->TC_COMPONE,STZ->TZ_DATASAI,STZ->TZ_HORASAI,1,"E")
               nCONT1 := aCONTACUM[1]
               dbselectarea("TPE")
               dbsetorder(01)
               If dbseek(xFILIAL("TPE")+TRBSTC->TC_COMPONE)
                  aCONTACUM2 := NGACUMEHIS(TRBSTC->TC_COMPONE,STZ->TZ_DATASAI,STZ->TZ_HORASAI,2,"E")
                  nCONT2 := aCONTACUM2[1]
               EndIf

            ElseIf ST9->T9_TEMCONT = "P" .Or. ST9->T9_TEMCONT = "I"

               If lREPAS090
                  If !Empty(cVBEMPAI)
                     aCONTACUM  := NGACUMEHIS(cVBEMPAI,STZ->TZ_DATASAI,STZ->TZ_HORASAI,1,"E")
                     nCONT1 := aCONTACUM[1]
                     dbselectarea("TPE")
                     dbsetorder(01)
                     If dbseek(xFILIAL("TPE")+TRBSTC->TC_COMPONE)
                        aCONTACUM2 := NGACUMEHIS(cVBEMPAI,STZ->TZ_DATASAI,STZ->TZ_HORASAI,2,"E")
                        nCONT2 := aCONTACUM2[1]
                     EndIf
                  EndIf
               Else
                  aCONTACUM  := NGACUMEHIS(TRBSTC->TC_COMPONE,STZ->TZ_DATASAI,STZ->TZ_HORASAI,1,"E")
                  nCONT1 := aCONTACUM[1]
                  dbselectarea("TPE")
                  dbsetorder(01)
                  If dbseek(xFILIAL("TPE")+TRBSTC->TC_COMPONE)
                     aCONTACUM2 := NGACUMEHIS(TRBSTC->TC_COMPONE,STZ->TZ_DATASAI,STZ->TZ_HORASAI,2,"E")
                     nCONT2 := aCONTACUM2[1]
                  EndIf
               EndIf
            EndIf
         EndIf

         dbSelectArea("STZ")
         RecLock("STZ",.F.)
         STZ->TZ_CONTSAI := nCONT1
         STZ->TZ_CONTSA2 := nCONT2
         MsUnLock("STZ")

         Dbselectarea("STC")
         Dbsetorder(1)
         If Dbseek(xFILIAL('STC')+cBEMPESTC)
            RecLock("STC",.F.)
            DbDelete()
            MsUnLock()
         Endif
      Endif

		If lFIRST
         nINIC  := RECNO()
         lFIRST := .F.
      Endif

   Else
      SET DELETE ON

      //Procura o bem pai do componente
      cVBEMPAI  := NGTBEMPTE(TRBSTC->TC_COMPONE,"TRBXC")
		lBPAIDIF1 := .F.
		lBPAIDIF2 := .F.
		Dbselectarea("ST9")
		If Dbseek(xFILIAL('ST9')+TRBSTC->TC_COMPONE)
			RecLock("ST9",.F.)
			ST9->T9_ESTRUTU := "S"
			If lStatus .AND. cPrograma == "MNTA090"
				st9->t9_Status := TRBSTC->TC_STATUS
			Endif
			MsUnlock("ST9")
			nOLDCONT  := ST9->T9_POSCONT
			nOLDDAT   := ST9->T9_DTULTAC
			nACUMUL1  := ST9->T9_CONTACU
			nVIRADA1  := ST9->T9_VIRADAS

         If ST9->T9_TEMCONT <> "N" .And. TRBSTC->TC_COMPNOV = "S"

            If ST9->T9_TEMCONT == "S" .And. TRBSTC->TC_CONTAD1 > 0
               NGTRETCON(TRBSTC->TC_COMPONE,TRBSTC->TC_DATAINI,TRBSTC->TC_CONTAD1,TRBSTC->TC_HORAIMP,1,,.T.)
            Else

               //Verifica pela estrutura padrao se o contador do bem pai deve repassado para o comp.
               lREPAS090 := .T.
               If Len(aESTFAM09) > 0
               cCODF09 := ST9->T9_CODFAMI+Space(Len(ST9->T9_CODBEM)-Len(ST9->T9_CODFAMI))
               nPOSF09 := aSCAN(aESTFAM09,{|x| x[1]+x[2] = cCODF09+TRBSTC->TC_LOCALIZ})
               If nPOSF09 > 0 .And. aESTFAM09[nPOSF09,3] = "N"
                  lREPAS090 := .F.
                  EndIf
               EndIf

               nPOSCPAI1 := 0
               If cVBEMPAI == cPAI
                  If lREPAS090
                     If !Empty(cVBEMPAI)

	                     aCONTACUM := NGACUMEHIS(cVBEMPAI,TRBSTC->TC_DATAINI,TRBSTC->TC_HORAIMP,1,"E")
	                     nPOSCPAI1 := aCONTACUM[1]

	                     If nPOSCPAI1 > 0
	                        TRBSTC->TC_CONTAD1 := nPOSCPAI1
	                     EndIf

	                     If nPOSCPAI1 > 0
	                        //Inclui registro de entrada na estrutura para componente controlado por Pai da estrutura
	                        //ou Imediato
	                        NGINREGEST(TRBSTC->TC_COMPONE,TRBSTC->TC_DATAINI,TRBSTC->TC_HORAIMP,1,nPOSCPAI1,nACUMUL1,nVIRADA1)
	                        //Repassa o contador para o pai se for difernte que a entrada da estrutura.
	                        NGINREGEST(TRBSTC->TC_CODBEM,TRBSTC->TC_DATAINI,TRBSTC->TC_HORAIMP,1,nPOSCPAI1,nACUMUL1,nVIRADA1)
	                     EndIf
                     EndIf
                  EndIf
               ElseIf lREPAS090
                  lBPAIDIF1 := .T.
               EndIf
            EndIf
         EndIf
      EndIf
      Dbselectarea("STC")
      Dbsetorder(1)
      If !Dbseek(xFILIAL('STC')+TRBSTC->TC_CODBEM+TRBSTC->TC_COMPONE)
         RecLock("STC",.T.)
         STC->TC_FILIAL  := xFILIAL('STC')
         STC->TC_TIPOEST := TRBSTC->TC_TIPOEST
         STC->TC_CODBEM  := TRBSTC->TC_CODBEM
         STC->TC_COMPONE := TRBSTC->TC_COMPONE
      Else
         RecLock("STC",.F.)
      Endif
      STC->TC_LOCALIZ := TRBSTC->TC_LOCALIZ
      STC->TC_DATAINI := TRBSTC->TC_DATAINI
      STC->TC_CONTADO := TRBSTC->TC_CONTADO
      STC->TC_MANUATI := TRBSTC->TC_MANUATI
      STC->TC_OBRIGAT := TRBSTC->TC_OBRIGAT

	  If lSequeSTC
	     STC->TC_SEQUEN := Mnt090RtSq( TRBSTC->TC_CODBEM,TRBSTC->TC_COMPONE )
      EndIf

      If NGCADICBASE("TC_TIPMOD","D","STC",.F.)
         Dbselectarea("ST9")
         Dbsetorder(16)
         If Dbseek(STC->TC_CODBEM)
            STC->TC_TIPMOD := ST9->T9_TIPMOD
         EndIf
      EndIf

      If lALTURA1
         STC->TC_ALTURA := TRBSTC->TC_ALTURA
      Endif
      MsUnlock('STC')

      Dbselectarea("STZ")
      Dbsetorder(1)
      If Dbseek(xFILIAL("STZ")+TRBSTC->TC_COMPONE+'E')
         If STZ->TZ_DATAMOV <> TRBSTC->TC_DATAINI
            RecLock("STZ",.F.)
            STZ->TZ_DATAMOV := TRBSTC->TC_DATAINI
            STZ->(MsUnlock())
         Endif
      Endif

      //SEGUNDO CONTADOR
	  Dbselectarea("ST9")
	  Dbsetorder(1)
	  If Dbseek(xFILIAL('ST9')+TRBSTC->TC_COMPONE)
		Dbselectarea("TPE")
		Dbsetorder(1)
		If Dbseek(xFILIAL("TPE")+TRBSTC->TC_COMPONE)
			nOLDCONT2 := TPE->TPE_POSCON
			nDATA2    := TPE->TPE_DTULTA
			nACUMUL2  := TPE->TPE_CONTAC
			nVIRADA2  := TPE->TPE_VIRADA

			If ST9->T9_CODBEM = TRBSTC->TC_COMPONE .And. ST9->T9_TEMCONT <> "N" .And. TRBSTC->TC_COMPNOV = "S"

				If ST9->T9_TEMCONT == "S" .And. TRBSTC->TC_CONTAD2 > 0
					NGTRETCON(TRBSTC->TC_COMPONE,TRBSTC->TC_DATAINI,TRBSTC->TC_CONTAD2,TRBSTC->TC_HORAIMP,2,,.T.)
				Else
					//Verifica pela estrutura padrao se o contador do bem pai deve repassado para o comp.
					lREPAS090 := .T.
					If Len(aESTFAM09) > 0
						cCODF09 := ST9->T9_CODFAMI+Space(Len(ST9->T9_CODBEM)-Len(ST9->T9_CODFAMI))
						nPOSF09 := aSCAN(aESTFAM09,{|x| x[1]+x[2] = cCODF09+TRBSTC->TC_LOCALIZ})
						If nPOSF09 > 0 .And. aESTFAM09[nPOSF09,3] = "N"
							lREPAS090 := .F.
						EndIf
					EndIf

					nPOSCPAI2 := 0
					If cVBEMPAI == cPAI
						If lREPAS090
							If !Empty(cVBEMPAI)

								aCONTACUM2 := NGACUMEHIS(cVBEMPAI,TRBSTC->TC_DATAINI,TRBSTC->TC_HORAIMP,2,"E")
								nPOSCPAI2 := aCONTACUM2[1]

								If nPOSCPAI2 > 0
									TRBSTC->TC_CONTAD2 := nPOSCPAI2
								EndIf

								If nPOSCPAI2 > 0
									//Inclui registro de entrada na estrutura para componente controlado por Pai da estrutura
									//ou Imediato
									NGINREGEST(TRBSTC->TC_COMPONE,TRBSTC->TC_DATAINI,TRBSTC->TC_HORAIMP,2,nPOSCPAI2,nACUMUL2,nVIRADA2)
								EndIf
							EndIf
						EndIf
					ElseIf lREPAS090
						lBPAIDIF2 := .T.
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

      nRecSTZ := 0
      Dbselectarea("STZ")
      Dbsetorder(1)
      If !Dbseek(xFILIAL("STZ")+TRBSTC->TC_COMPONE+'E')
         MNTA090NSTZ(TRBSTC->TC_DATAINI,TRBSTC->TC_CONTAD1,;
                     TRBSTC->TC_CONTAD2)
         nRecSTZ := Recno()
      Else
         If STZ->TZ_LOCALIZ != TRBSTC->TC_LOCALIZ

            nCONT1  := TRBSTC->TC_CONTAD1
            nCONT2  := TRBSTC->TC_CONTAD2
            nCONTS1 := TRBSTC->TC_CONTAD1
            nCONTS2 := TRBSTC->TC_CONTAD2

            lREPAS090 := .T.
            Dbselectarea("ST9")
            Dbsetorder(01)
            If Dbseek(xFILIAL("ST9")+TRBSTC->TC_COMPONE)

               //Verifica pela estrutura padrao se o contador do bem pai deve repassado para o comp.
               //na nova localizacao
               If Len(aESTFAM09) > 0
                  cCODF09 := ST9->T9_CODFAMI+Space(Len(ST9->T9_CODBEM)-Len(ST9->T9_CODFAMI))
                  nPOSF09 := aSCAN(aESTFAM09,{|x| x[1]+x[2] = cCODF09+TRBSTC->TC_LOCALIZ})
                  If nPOSF09 > 0 .And. aESTFAM09[nPOSF09,3] = "N"
                     lREPAS090 := .F.
                  EndIf
               EndIf

               //Carrrega o contador do pai do componente
               If ST9->T9_TEMCONT = "S"

                  aCONTACUM := NGACUMEHIS(TRBSTC->TC_COMPONE,TRBSTC->TC_DATAINI,TRBSTC->TC_HORAIMP,1,"E")
                  nCONT1 :=  aCONTACUM[1]

                  Dbselectarea("TPE")
                  Dbsetorder(01)
                  If Dbseek(xFILIAL("TPE")+TRBSTC->TC_COMPONE)
                     aCONTACUM2 := NGACUMEHIS(TRBSTC->TC_COMPONE,TRBSTC->TC_DATAINI,TRBSTC->TC_HORAIMP,2,"E")
                     nCONT2 := aCONTACUM2[1]
                  EndIf

               ElseIf ST9->T9_TEMCONT = "P" .Or. ST9->T9_TEMCONT = "I"

                  If lREPAS090

                     If !Empty(cVBEMPAI)

                        aCONTACUM := NGACUMEHIS(cVBEMPAI,TRBSTC->TC_DATAINI,TRBSTC->TC_HORAIMP,1,"E")
                        nCONT1 :=  aCONTACUM[1]

                        Dbselectarea("TPE")
                        Dbsetorder(01)
                        If Dbseek(xFILIAL("TPE")+TRBSTC->TC_COMPONE)
                           aCONTACUM2 := NGACUMEHIS(cVBEMPAI,TRBSTC->TC_DATAINI,TRBSTC->TC_HORAIMP,2,"E")
                           nCONT2 := aCONTACUM2[2]
                        EndIf

                     EndIf
                  Else
                     aCONTACUM := NGACUMEHIS(TRBSTC->TC_COMPONE,TRBSTC->TC_DATAINI,TRBSTC->TC_HORAIMP,1,"E")
                     nCONT1 :=  aCONTACUM[1]

                     Dbselectarea("TPE")
                     Dbsetorder(01)
                     If Dbseek(xFILIAL("TPE")+TRBSTC->TC_COMPONE)
                        aCONTACUM2 := NGACUMEHIS(TRBSTC->TC_COMPONE,TRBSTC->TC_DATAINI,TRBSTC->TC_HORAIMP,2,"E")
                        nCONT2 := aCONTACUM2[2]
                     EndIf
                  EndIf

                  lREPASL090 := .T.
                  //Verifica pela estrutura padrao se o contador do bem pai deve repassado para o comp.
                  //na localizacao anterior
                  If Len(aESTFAM09) > 0
                     cCODF09 := ST9->T9_CODFAMI+Space(Len(ST9->T9_CODBEM)-Len(ST9->T9_CODFAMI))
                     nPOSF09 := aSCAN(aESTFAM09,{|x| x[1]+x[2] = cCODF09+STZ->TZ_LOCALIZ})
                     If nPOSF09 > 0 .And. aESTFAM09[nPOSF09,3] = "N"
                        lREPASL090 := .F.
                     EndIf
                  EndIf

                  If lREPASL090
                     nCONTS1 := nCONT1
                     nCONTS2 := nCONT2
                  EndIf

               EndIf
            EndIf

            //Faz a saida o componente na localizacao
            DbSelectArea("STZ")
            RecLock("STZ",.F.)
            STZ->TZ_TIPOMOV := 'S'
            STZ->TZ_DATASAI := TRBSTC->TC_DATAINI
            STZ->TZ_CONTSAI := nCONTS1
            STZ->TZ_CONTSA2 := nCONTS2
            STZ->TZ_HORASAI := TRBSTC->TC_HORAIMP

            If lALTURA3
               ST9->(Dbseek(xFILIAL('ST9')+TRBSTC->TC_COMPONE))
               STZ->TZ_ALTSAI := TRBSTC->TC_ALTURA
               STZ->TZ_POSSAI := ST9->T9_POSCONT
            Endif
            MsUnLock('STZ')

            DbSelectArea("ST9")
            nREGST9 := Recno()

            //Grava o registro de entrada do componente na outra localizacao
            MNTA090NSTZ(TRBSTC->TC_DATAINI,nCONT1,nCONT2,"TL")

            DbSelectArea("ST9")
            DbGoto(nREGST9)

            //Grava registro de entrada na estrutura no historico do bem
            If ST9->T9_TEMCONT = "S"

               aCONTACUM := NGACUMEHIS(TRBSTC->TC_COMPONE,dDATABASE,TRBSTC->TC_HORAIMP,1,"E")
               nCONT1   := aCONTACUM[1]

               NGTRETCON(TRBSTC->TC_COMPONE,STZ->TZ_DATAMOV,nCONT1,STZ->TZ_HORAENT,1,,.T.)

               Dbselectarea("TPE")
               Dbsetorder(01)
               If Dbseek(xFILIAL("TPE")+TRBSTC->TC_COMPONE)

                  aCONTACUM2 := NGACUMEHIS(TRBSTC->TC_COMPONE,STZ->TZ_DATAMOV,STZ->TZ_HORAENT,2,"E")
                  nCONT2   := aCONTACUM2[1]

                  NGTRETCON(TRBSTC->TC_COMPONE,STZ->TZ_DATAMOV,nCONT2,,STZ->TZ_HORAENT,2,,.T.)
               EndIf

            ElseIf ST9->T9_TEMCONT = "P" .Or. ST9->T9_TEMCONT = "I"
               If lREPAS090
                  aCONTACUM := NGACUMEHIS(cVBEMPAI,STZ->TZ_DATAMOV,STZ->TZ_HORAENT,1,"E")
                  nCONT1   := aCONTACUM[1]

                  If nCONT1 > 0
                     //Inclui registro de entrada na estrutura para componente controlado por Pai da estrutura
                     //ou Imediato
                     NGINREGEST(TRBSTC->TC_COMPONE,STZ->TZ_DATAMOV,STZ->TZ_HORAENT,1,nCONT1,nACUMUL1,nVIRADA1)
                  EndIf

                  Dbselectarea("TPE")
                  Dbsetorder(01)
                  If Dbseek(xFILIAL("TPE")+TRBSTC->TC_COMPONE)

                     aCONTACUM2 := NGACUMEHIS(cVBEMPAI,STZ->TZ_DATAMOV,STZ->TZ_HORAENT,2,"E")
                     nCONT2   := aCONTACUM[1]

                     If nCONT2 > 0
                        //Inclui registro de entrada na estrutura para componente controlado por Pai da estrutura
                        //ou Imediato
                        NGINREGEST(TRBSTC->TC_COMPONE,dDATABASE,TRBSTC->TC_HORAIMP,2,nCONT2,nACUMUL2,nVIRADA2)
                     EndIf
                  EndIf
               EndIf
            EndIf
         Endif
      Endif

      Dbselectarea("ST9")
      Dbsetorder(1)
      If Dbseek(xFILIAL("ST9")+TRBSTC->TC_COMPONE)
         If ST9->T9_TEMCONT = "S"
            If Ascan(aBEMTCONT,{|x| (x[1]) == TRBSTC->TC_CODBEM}) = 0
               Aadd(aBEMTCONT,{TRBSTC->TC_COMPONE,TRBSTC->TC_DATAINI,;
                               TRBSTC->TC_HORAIMP,TRBSTC->TC_CONTAD1,;
                               TRBSTC->TC_CONTAD2})
            Endif
         Endif
      Endif

      If TRBSTC->TC_COMPNOV = 'S'
         Aadd(aCOMPNOVO,{TRBSTC->TC_COMPONE,TRBSTC->TC_DATAINI})
         Dbselectarea("ST9")
         Dbsetorder(1)
         If Dbseek(xFILIAL("ST9")+TRBSTC->TC_COMPONE)
            If ST9->T9_TEMCONT = "S"

               If TRBSTC->TC_DATAINI > st9->t9_dtultac .Or.;
                  (TRBSTC->TC_DATAINI = st9->t9_dtultac .And.;
                  TRBSTC->TC_CONTAD1 > st9->t9_poscont)

                  RecLock("ST9",.F.)
                  ST9->T9_POSCONT := TRBSTC->TC_CONTAD1
                  ST9->T9_DTULTAC := TRBSTC->TC_DATAINI
                  MsUnlock("ST9")
               Endif
            Endif
         Endif
         If ST9->T9_TEMCONT = "S"
            Dbselectarea("TPE")
            Dbsetorder(1)
            If Dbseek(xFILIAL("TPE")+TRBSTC->TC_COMPONE)
               If TRBSTC->TC_DATAINI > tpe->tpe_dtulta .Or.;
                  (TRBSTC->TC_DATAINI = tpe->tpe_dtulta .And.;
                  TRBSTC->TC_CONTAD2 > tpe->tpe_poscon)

                  RecLock("TPE",.F.)
                  TPE->TPE_POSCON := TRBSTC->TC_CONTAD2
                  TPE->TPE_DTULTA := TRBSTC->TC_DATAINI
                  MsUnlock("TPE")
               Endif
            Endif
         Endif
      Endif

	// ALTERA OS CENTROS DE (CUSTO E TRABALHO) E CALENDARIO
	nRecTPN		:= 0
	cCusto		:= ""
	cCenTrab	:= ""
	cCalenda	:= ""

	dbselectarea("ST9")
	dbsetorder(1)
	If dbSeek(xFilial("ST9")+cPai)
		cCusto		:= ST9->T9_CCUSTO
		cCenTrab	:= ST9->T9_CENTRAB
		cCalenda	:= ST9->T9_CALENDA
	EndIf

	Dbselectarea("ST9")
	Dbsetorder(1)
	If Dbseek(xFILIAL("ST9")+TRBSTC->TC_COMPONE)
		RecLock("ST9",.F.)
		If (ST9->T9_CCUSTO <> If(Empty(cCusto),TRBSTC->TC_CCUSTO,cCusto) .Or. ST9->T9_CENTRAB <> If(Empty(cCenTrab),TRBSTC->TC_CENTRAB,cCenTrab));
			.And. !Empty(TRBSTC->TC_CCUSTO) .And. ST9->T9_MOVIBEM == 'S'

			ST9->T9_CCUSTO	:= If(Empty(cCusto),TRBSTC->TC_CCUSTO,cCusto)
			cCenCusto := cCusto //centro de custo;
			cCenTraba := cCenTrab //centro de trabalho;

			//Atualiza o centro de custo no ativo fixo
			If !NGATUATF( ST9->T9_CODIMOB,ST9->T9_CCUSTO ) //Se não foi atualizado o Centro de Custo do bem via SIGAATF
				RecLock( "ST9",.F. )
				ST9->T9_CCUSTO := If( Empty(cCenCusto),TRBSTC->TC_CCUSTO,cCenCusto )
				MsUnLock( "ST9" )
			EndIf

            Dbselectarea("TPN")
            Dbsetorder(1)
            RecLock("TPN",.T.)
            TPN->TPN_FILIAL := xFILIAL("TPN")
            TPN->TPN_CODBEM := TRBSTC->TC_COMPONE
            TPN->TPN_DTINIC := dDATABASE
            TPN->TPN_HRINIC := Time() //"08:00"
            TPN->TPN_CCUSTO := TRBSTC->TC_CCUSTO
            TPN->TPN_CTRAB  := TRBSTC->TC_CENTRAB
            TPN->TPN_UTILIZ := "U"
            TPN->TPN_POSCON := TRBSTC->TC_CONTAD1
            TPN->TPN_POSCO2 := TRBSTC->TC_CONTAD2
            MsUnLock("TPN")
            nRecTPN := Recno()
         Endif

         If ST9->T9_CENTRAB <> If(Empty(cCenTraba),TRBSTC->TC_CENTRAB,cCenTraba) //.And. !Empty(TRBSTC->TC_CENTRAB)
            ST9->T9_CENTRAB := If(Empty(cCenTraba),TRBSTC->TC_CENTRAB,cCenTraba)
         Endif
         If ST9->T9_CALENDA <> If(Empty(cCalenda),TRBSTC->TC_CALENDA,cCalenda) .And. !Empty(TRBSTC->TC_CALENDA)
            ST9->T9_CALENDA := If(Empty(cCalenda),TRBSTC->TC_CALENDA,cCalenda)
         Endif

         MsUnLock("ST9")
         	//----------------------------------------------------
			// Integração via mensagem única do cadastro de Bem
			//----------------------------------------------------
			If FindFunction("MN080INTMB") .And. MN080INTMB(ST9->T9_CODFAMI)

				DbSelectArea( "ST9" )

				// Define array private que será usado dentro da integração
				aParamMensUn    := Array( 4 )
				aParamMensUn[1] := Recno() // Indica numero do registro
				aParamMensUn[2] := 4       // Indica tipo de operação que esta invocando a mensagem unica
				aParamMensUn[3] := .F.     // Indica que se deve recuperar dados da memória
				aParamMensUn[4] := 1       // Indica se deve inativar o bem (1 ativo,2 - inativo)

				lMuEquip := .F.
				bBlock := { || FWIntegDef( "MNTA080",EAI_MESSAGE_BUSINESS,TRANS_SEND,Nil ) }

				If Type( "oMainWnd" ) == "O"
					MsgRun( "Aguarde integração com backoffice...","Equipment",bBlock )
				Else
					Eval( bBlock )
				EndIf

			EndIf

         //Funcao de integracao com o PIMS atraves do EAI
         If SuperGetMV("MV_PIMSINT",.F.,.F.) .And. FindFunction("NGIntPIMS") .And. nRecTPN > 0
            NGIntPIMS("TPN",nRecTPN,3)
         EndIf

      Endif

      dbselectarea("TRBSTC")
      If lBPAIDIF1
         Aadd(aVETPAIDIF,{cVBEMPAI,TRBSTC->TC_COMPONE,TRBSTC->TC_DATAINI,TRBSTC->TC_HORAIMP,;
                          nPOSCPAI1,nACUMUL1,nVIRADA1,1,Recno(),nRecTPN,nRecSTZ})
      EndIf

      If lBPAIDIF2
         Aadd(aVETPAIDIF,{cVBEMPAI,TRBSTC->TC_COMPONE,TRBSTC->TC_DATAINI,TRBSTC->TC_HORAIMP,;
                          nPOSCPAI2,nACUMUL2,nVIRADA2,2,Recno(),nRecTPN,nRecSTZ})
      EndIf

   Endif

   Dbselectarea("TRBSTC")
   SET DELETE OFF
   Dbskip()
End

//Processa e atualiza os contadores do componentes imediatos
Dbselectarea("TRBSTC")
For i := 1 TO Len(aVETPAIDIF)

	 aCONTACUM := NGACUMEHIS(aVETPAIDIF[i][1],aVETPAIDIF[i][3],aVETPAIDIF[i][4],aVETPAIDIF[i][8],"E")
	 nPOSCPAI  := aCONTACUM[1]

	 If nPOSCPAI > 0
	    //Inclui registro de entrada na estrutura para componente controlado pai Imediato
	    NGINREGEST(aVETPAIDIF[i][2],aVETPAIDIF[i][3],aVETPAIDIF[i][4],1,nPOSCPAI,aVETPAIDIF[i][6],;
	               aVETPAIDIF[i][7])
	    //Atualiza STZ com contador de entrada
       If aVETPAIDIF[i][11] >  0
	       dbSelectArea("STZ")
	       dbGoto(aVETPAIDIF[i][11])
          RecLock("STZ",.F.)
          If aVETPAIDIF[i][8] == 1
	          STZ->TZ_POSCONT :=  nPOSCPAI
	       ElseIf aVETPAIDIF[i][8] == 2
             STZ->TZ_POSCON2 :=  nPOSCPAI
          EndIf
          STZ->(MsUnLock())
       EndIf

	    //Atualiza TPN com contador de entrada
       If aVETPAIDIF[i][10] >  0
	       dbSelectArea("TPN")
	       dbGoto(aVETPAIDIF[i][10])
          RecLock("TPN",.F.)
          If aVETPAIDIF[i][8] == 1
	          TPN->TPN_POSCON :=  nPOSCPAI
	       ElseIf aVETPAIDIF[i][8] == 2
             TPN->TPN_POSCO2 :=  nPOSCPAI
          EndIf
          TPN->(MsUnLock())

          //Funcao de integracao com o PIMS atraves do EAI
          If SuperGetMV("MV_PIMSINT",.F.,.F.) .And. FindFunction("NGIntPIMS")
          	NGIntPIMS("TPN",TPN->(RecNo()),4)
          EndIf

       EndIf
    EndIf
Next i

SET DELETE ON
lREFRESH := .T.

/*
If Len(aCOMPNOVO) > 0
   aCOMPSTZ := NGCOMPPCONT(cPAI,dULTACOM,cHORALE1)
   If Len(aCOMPSTZ) > 0
      For yg := 1 To Len(aCOMPNOVO)
         nPOSCX := Ascan(aCOMPSTZ,{|x| (x[1]) == aCOMPNOVO[yg,1]})
         If nPOSCX > 0
            nPOSC := Ascan(aCOMPNOVO,{|x| (x[1]) == aCOMPSTZ[nPOSCX,1]})
            If nPOSC > 0
               vESTCOMPO := NGCOMPEST(aCOMPNOVO[yg,1],"B",.T.,.F.,.F.)
               For xE := 1 To Len(vESTCOMPO)
                  Dbselectarea("ST9")
                  Dbsetorder(1)
                  If Dbseek(xFILIAL("ST9")+vESTCOMPO[xE])
                     If aCOMPNOVO[nPOSC,2] > st9->t9_dtultac .Or.;
                       (aCOMPNOVO[nPOSC,2] = st9->t9_dtultac .And.;
                        nPOSCONT > st9->t9_poscont)
                        RecLock("ST9",.F.)
                        ST9->T9_POSCONT := nPOSCONT
                        ST9->T9_DTULTAC := aCOMPNOVO[nPOSC,2]
                        MsUnlock("ST9")
                     Endif
                  Endif

                  Dbselectarea("TPE")
                  Dbsetorder(1)
                  If Dbseek(xFILIAL("TPE")+vESTCOMPO[xE])
                     If aCOMPNOVO[nPOSC,2] > tpe->tpe_dtulta .Or.;
                        (aCOMPNOVO[nPOSC,2] = tpe->tpe_dtulta .And.;
                        nPOSCONT > tpe->tpe_poscon)
                        RecLock("TPE",.F.)
                        TPE->TPE_POSCON := nPOSCONT2
                        TPE->TPE_DTULTA := aCOMPNOVO[nPOSC,2]
                        MsUnlock("TPE")
                     Endif
                  Endif
               Next xE
            Endif
         Endif
      Next yg
   Endif
Endif

If Len(aBEMTCONT) > 0
   For gg := 1 To Len(aBEMTCONT)
      aCOMPSTZ := {}
      aCOMPSTZ := NGCOMPPCONT(aBEMTCONT[gg,1],aBEMTCONT[gg,2],aBEMTCONT[gg,3])
      For mm := 1 To Len(aCOMPSTZ)
         Dbselectarea("ST9")
         Dbsetorder(1)
         If Dbseek(xFILIAL("ST9")+aCOMPSTZ[mm,1])
            If aBEMTCONT[gg,2] > st9->t9_dtultac .Or.;
               (aBEMTCONT[gg,2] = st9->t9_dtultac .And.;
               aBEMTCONT[gg,4] > st9->t9_poscont)
               RecLock("ST9",.F.)
               ST9->T9_POSCONT := aBEMTCONT[gg,4]
               ST9->T9_DTULTAC := aBEMTCONT[gg,2]
               MsUnlock("ST9")
            Endif
         Endif

         Dbselectarea("TPE")
         Dbsetorder(1)
         If Dbseek(xFILIAL("TPE")+aCOMPSTZ[mm,1])
            If aBEMTCONT[gg,2] > tpe->tpe_dtulta .Or.;
               (aBEMTCONT[gg,2] = tpe->tpe_dtulta .And.;
               aBEMTCONT[gg,5] > tpe->tpe_poscon)
               RecLock("TPE",.F.)
               TPE->TPE_POSCON := aBEMTCONT[gg,5]
               TPE->TPE_DTULTA := aBEMTCONT[gg,2]
               MsUnlock("TPE")
            Endif
         Endif
      Next mm
   Next gg
Endif
*/
Dbselectarea("STC")
Set Filter To

DbSelectArea("TRBXC")
Use
FErase(cArq3 + GetDbExtension())
FErase(cIndTRBXC + OrdBagExt())

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA090ASTZ ³ Autor ³In cio Luiz Kolling  ³ Data ³13/08/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza a movimenta‡Æo da estrutura ( STZ )                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MNTA090ASTZ(vBEMSTZ,nOPCV)
Dbselectarea("STZ")
Dbsetorder(1)
If Dbseek(xFILIAL("STZ")+vBEMSTZ+'E')
   RecLock("STZ",.F.)
   STZ->TZ_TIPOMOV := 'S'
   STZ->TZ_DATASAI := If(nOPCV <> 5,TRBSTC->TC_DATAINI,dDataBase)
   STZ->TZ_CONTSAI := TRBSTC->TC_CONTAD1
   STZ->TZ_CONTSA2 := TRBSTC->TC_CONTAD2
   STZ->TZ_HORASAI := If(nOPCV <> 5,TRBSTC->TC_HORASAI,SubStr(Time(),1,5))
   MsUnLock("STZ")
Endif
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA090NSTZ ³ Autor ³In cio Luiz Kolling  ³ Data ³13/08/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera nova movimenta‡Æo da estrutura ( STZ )                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MNTA090NSTZ(dVDTMOV,nCONT1STZ,nCONT2STZ,cTROLOC)
cTEMCOMP := NGSEEK("ST9",TRBSTC->TC_COMPONE,1,"T9_TEMCONT")
cTEMCPAI := NGSEEK("ST9",TRBSTC->TC_CODBEM,1,"T9_TEMCONT")

//Verifica se existe uma saida no mesmo minuto
Dbselectarea("STZ")
dbSetOrder(2) ////TZ_CODBEM+DTOS(TZ_DATAMOV)+TZ_TIPOMOV+TZ_HORAENT
dbSeek(xFilial("STZ") + TRBSTC->TC_COMPONE + DtoS(dVDTMOV) +  "S" + SubStr(Time(),1,5))
While !Eof() .And. xFilial("STZ") == STZ->TZ_FILIAL .And. TRBSTC->TC_COMPONE == STZ->TZ_CODBEM .And. ;
			   DtoS(STZ->TZ_DATAMOV) == DtoS(dVDTMOV) .And.  STZ->TZ_TIPOMOV == "S" .And. STZ->TZ_HORAENT == SubStr(Time(),1,5)
	Sleep(5000)
End

//Verifica se existe uma entrada no mesmo minuto
Dbselectarea("STZ")
dbSetOrder(2) ////TZ_CODBEM+DTOS(TZ_DATAMOV)+TZ_TIPOMOV+TZ_HORAENT
dbSeek(xFilial("STZ") + TRBSTC->TC_COMPONE + DtoS(dVDTMOV) +  "E" + SubStr(Time(),1,5))
While !Eof() .And. xFilial("STZ") == STZ->TZ_FILIAL .And. TRBSTC->TC_COMPONE == STZ->TZ_CODBEM .And. ;
			   DtoS(STZ->TZ_DATAMOV) == DtoS(dVDTMOV) .And.  STZ->TZ_TIPOMOV == "E" .And. STZ->TZ_HORAENT == SubStr(Time(),1,5)
	Sleep(5000)
End

Dbselectarea("STZ")
RecLock("STZ",.T.)
STZ->TZ_FILIAL  := xFILIAL("STZ")
STZ->TZ_CODBEM  := TRBSTC->TC_COMPONE
STZ->TZ_BEMPAI  := TRBSTC->TC_CODBEM
STZ->TZ_LOCALIZ := TRBSTC->TC_LOCALIZ
STZ->TZ_DATAMOV := dVDTMOV
STZ->TZ_POSCONT := nCONT1STZ
STZ->TZ_TIPOMOV := "E"
STZ->TZ_POSCON2 := nCONT2STZ
//Verificar se o bem tem 1º contador
If cTEMCOMP <> "N"
	STZ->TZ_HORACO1 := If(nPOSCONT > 0,cHORALE1,STZ->TZ_HORACO1)
EndIf
//Verificar se o bem tem 2º contador
If NGIFDBSEEK('TPE',TRBSTC->TC_COMPONE,1)
	STZ->TZ_HORACO2 := If(nPOSCONT2 > 0,cHORALE2,STZ->TZ_HORACO2)
EndIf
STZ->TZ_HORAENT := TRBSTC->TC_HORAIMP
STZ->TZ_TEMCONT := cTEMCOMP
STZ->TZ_TEMCPAI := cTEMCPAI
If lALTURA2
   STZ->TZ_ALTENT := TRBSTC->TC_ALTURA
   STZ->TZ_POSENT := ST9->T9_POSCONT
Endif

//Entrada do componente na nova localizacao
If cTROLOC <> Nil .And. cTROLOC = "TL"
   STZ->TZ_HORAENT := MTOH(HTOM(SubStr(TRBSTC->TC_HORAIMP,1,5))+1)
   If STZ->TZ_HORAENT = "24:00"
      STZ->TZ_HORAENT := "00:00"
   EndIf
   If STZ->TZ_HORAENT = "00:00"
      STZ->TZ_DATAMOV := dVDTMOV + 1
      Dbselectarea("STC")
      Dbsetorder(1)
      If Dbseek(xFILIAL("STC")+TRBSTC->TC_CODBEM+TRBSTC->TC_COMPONE)
         RecLock("STC",.F.)
         STC->TC_DATAINI := STZ->TZ_DATAMOV
         MsUnLock("STC")
      EndIf
   EndIf
EndIf

DbSelectArea("STZ")
MsUnLock('STZ')
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGPADR090  ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consiste a estrutura com a estrutura padrao                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGPADR090(cPAI)
Local cFAMI,lRET := .F., aRET := {}, lTESTCON := .F.,cModelo

Dbselectarea("TRBSTC")
lTESTCON := If(Reccount() > 0,.T.,.F.)

ST9->(Dbseek(xFILIAL('ST9')+cPAI))

If st9->t9_temcont = 'S' .And. lTESTCON
   If !Positivo(nPOSCONT) .Or. !Naovazio(nPOSCONT) .Or. !CHKPOSLIM(cPAI,nPOSCONT,1);
      .Or. !NGVALHORA(cHORALE1,.T.)
      Return .F.
   Endif
   If !NGCHKHISTO(cPAI,dULTACOM,nPOSCONT,cHORALE1,1,,.T.)
      Return .F.
   Endif
   If !NGVALIVARD(cPAI,nPOSCONT,dULTACOM,cHORALE1,1,.T.)
      Return .F.
   Endif
Endif
If TIPOACOM2
   If !Positivo(nPOSCONT2) .Or. !Naovazio(nPOSCONT2) .Or. !CHKPOSLIM(cPAI,nPOSCONT2,2);
      .Or. !NGVALHORA(cHORALE2,.T.)
      Return .F.
   Endif
   If !NGCHKHISTO(cPAI,dDATA1,nPOSCONT2,cHORALE2,2,,.T.)
      Return .F.
   Endif
   If !NGVALIVARD(cPAI,nPOSCONT2,dDATA1,cHORALE2,2,.T.)
      Return .F.
   Endif
Endif

cFami := ST9->T9_CODFAMI+Space(16-Len(ST9->T9_CODFAMI))

If lGFrota
   cModelo := ST9->T9_TIPMOD
Endif

Dbselectarea("STC")
Dbsetorder(1)
Set Filter To STC->TC_FILIAL = xFilial("STC") .And. STC->TC_TIPOEST == "F"
dbseek(xFILIAL('STC'))

If lGFrota
   DbSetOrder(5)
   Dbseek(xFILIAL('STC')+cFAMI+cModelo)
Else
   DbSetOrder(1)
   Dbseek(xFILIAL('STC')+cFAMI)
Endif

If !Found()
	dbselectarea("STC")
	Set Filter To
   	Return .T.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Arquivo de Estrutura Padrao                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDBF  := STC->(DbStruct())
Aadd(aDBF,{"TC_OK"     ,"C",01  ,0})

cARQ1 := CriaTrab(aDBF)
dbUseArea(.T.,,cARQ1,"FAM",.F.)
cInd90FAM := CriaTrab(Nil, .F.)

IndRegua("FAM",cInd90FAM,"TC_CODBEM+TC_COMPONE+TC_LOCALIZ",,,STR0085) //"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cInd90FAM + OrdBagExt())

Dbselectarea("STC")

If lGFrota
   DbSelectArea(5)
   Dbseek(xFILIAL('STC')+cFAMI+cModelo)
   NGMAKEF090(cFAMI,cModelo)
Else
   DbSelectArea(1)
   Dbseek(xFILIAL('STC')+cFAMI)
   NGMAKEF090(cFAMI)
Endif

Dbselectarea("FAM")
Dbgotop()
lRET := NGCHFAM090(FAM->TC_CODBEM,FAM->TC_COMPONE)

Dbselectarea("FAM")
USE
FErase(cARQ1 + GetDbExtension())
FErase(cInd90FAM + OrdBagExt())

Dbselectarea("STC")
Set Filter To
Return lRET

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGMAKEF090  ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ CRIA ARRAY MULTIDIMECIONAL COM A ESTRUTURA PADRAO          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGMAKEF090(cPAI,cModelo)
Local nREC, ng3

DbSelectArea("STC")

If lGFrota
   While !Eof() .And. Alltrim(STC->TC_CODBEM) == Alltrim(cPAI) .And.;
      STC->TC_FILIAL == xFILIAL('STC') .and.;
      STC->TC_TIPMOD == cModelo

      nREC  := RECNO()
      cCOMP := STC->TC_COMPONE
      Dbselectarea("FAM")
      If !Dbseek(stc->tc_codbem+stc->tc_compone+stc->tc_localiz)
         FAM->(DbAppend())
         For ng3 := 1 TO 10
            FAM->(FieldPut(ng3, STC->(FIELDGET(ng3)) ))
         Next ng3
         MsUnlock()
      Endif

      Dbselectarea("STC")
      If Dbseek(xFILIAL('STC')+cCOMP)
         NGMAKEF090(cCOMP)
      Endif

      Dbgoto(nREC)
      Dbskip()
   End
Else
   While !Eof() .And. Alltrim(STC->TC_CODBEM) == Alltrim(cPAI) .And.;
      STC->TC_FILIAL == xFILIAL('STC')
      nREC  := RECNO()
      cCOMP := STC->TC_COMPONE
      Dbselectarea("FAM")
      If !Dbseek(stc->tc_codbem+stc->tc_compone+stc->tc_localiz)
         FAM->(DbAppend())
         For ng3 := 1 TO 10
            FAM->(FieldPut(ng3, STC->(FIELDGET(ng3)) ))
         Next ng3
         MsUnlock()
      Endif

      Dbselectarea("STC")
      If Dbseek(xFILIAL('STC')+cCOMP)
         NGMAKEF090(cCOMP)
      Endif

      Dbgoto(nREC)
      Dbskip()
   End
Endif
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGCHFAM090  ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ CRIA ARRAY MULTIDIMECIONAL COM A ESTRUTURA PADRAO          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGCHFAM090(cPai,cFilho)
Local lRet:=.T.,lFound:=.T.

Dbselectarea("TRBSTC")
Dbsetorder(3)
Dbselectarea("FAM")
DbGotop()
While !Eof()

    lFound := .T.
    Dbselectarea("TRBSTC")
    If !Dbseek(FAM->TC_CODBEM+FAM->TC_COMPONE)
	   lFound := .F.
    Else
      If !Empty(FAM->TC_LOCALIZ)
         lFound := .F.
         While !Eof() .And. Alltrim(TRBSTC->TC_FAMBEM) == Alltrim(FAM->TC_CODBEM) .And.;
            Alltrim(TRBSTC->TC_FAMCOMP) == Alltrim(FAM->TC_COMPONE)

            If FAM->TC_OK  <> "S"
               If TRBSTC->TC_LOCALIZ == FAM->TC_LOCALIZ
                  lFound := .T.
                  FAM->TC_OK := 'S'
                  Exit
               Endif
            Endif
            TRBSTC->(Dbskip())
         End
      Endif
    Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Checagem da localizacao na Estrutura Padrao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

    If !lFound
      If FAM->TC_OBRIGAT == "S"
         If ST6->(Dbseek(xFilial('ST6')+ RTrim( FAM->TC_COMPONE ) ))
            If TPS->(Dbseek(xFILIAL("TPS")+FAM->TC_LOCALIZ))
               cError := STR0082 + CHR(10)+CHR(10); //"Nao foi informado componente obrigatorio para: "
                         + STR0083 + Alltrim(FAM->TC_COMPONE)+" - "+Alltrim(ST6->T6_NOME) + CHR(10);//" Familia........: "
                         + STR0084 + Alltrim(FAM->TC_LOCALIZ)+" - "+Alltrim(TPS->TPS_NOME)  //" Localizacao: "
            Else
               cError := STR0082  + CHR(10)+CHR(10); //"Nao foi informado componente obrigatorio para: "
                         +STR0083 + Alltrim(FAM->TC_COMPONE)+" - "+Alltrim(ST6->T6_NOME) //" Familia........: "
            EndIf

         Else
            cError := " "
         Endif
         Help(" ",1,"FORAPADRA",,cError,5,1)
         lRet := .F.
         Exit
      Endif
    Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Checagem do contador na Estrutura Padrao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If !Empty(TRBSTC->TC_COMPONE)
       Dbselectarea("ST9")
       Dbsetorder(1)
       Dbseek(xFilial('ST9')+TRBSTC->TC_COMPONE)
       If FAM->TC_CONTADO == "S"
          If ST9->T9_TEMCONT == 'N'
             cError := Alltrim(ST9->T9_CODBEM) + "-" + Alltrim(ST9->T9_NOME)
             Help(" ",1,"CONTAPADRA",,cError,5,1)
             lRet := .F.
             Exit
          Endif
       EndIf
    Endif

    Dbselectarea("FAM")
    Dbskip()
End
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGVIEWE090  ³ Autor ³ Paulo Pego          ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Visualiza a estrutura Padrao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGVIEWE090()
Local cFamEst := cCodFam+Space(16-Len(cCodFam))
M->TC_TIPOEST := "F"

dbSelectArea("STC")

If lGFrota
	dbSetOrder(5)
	Set Filter To STC->TC_FILIAL = xFilial("STC") .And. STC->TC_TIPOEST == "F"
	lOk := Dbseek(xFILIAL('STC')+cFamEst+cModelo)
Else
	dbSetOrder(1)
	Set Filter To STC->TC_FILIAL = xFilial("STC") .And. STC->TC_TIPOEST == "F"
	lOk := Dbseek(xFILIAL('STC')+cFamEst)
Endif

If lOk
	// ESTA FUN€ÇO ESTµ NO MNTA095.PRW
	NG095PROCES("STC",1,2)
Else
	MsgInfo(STR0101,STR0037) //"Não há estrutura padrão cadastrada para o componente selecionado."##ATENCAO
EndIf

M->TC_TIPOEST := "B"
Dbselectarea("STC")
Set Filter To
Dbsetorder(1)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MOSCENCALE  ³ Autor ³                     ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mostra os nomes dos centro e calendario                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MOSCENCALE() // ESTA FUNCAO NAO PODERµ SER RENOMIADA PORQUE E CHAMADA DO SX3
Local ARQ := Alias(), cBEMOSCEN := If(VOPCAO = 5,TRBSTC->TC_COMPONE,cFIRST)
Dbselectarea("ST9")
If Dbseek(xFILIAL('ST9')+M->TC_COMPONE)
	If ST9->T9_MOVIBEM == "N"
		M->TC_CCUSTO  := ST9->T9_CCUSTO
		M->TC_CENTRAB := ST9->T9_CENTRAB
		M->TC_CALENDA := ST9->T9_CALENDA
		M->TC_DCUSTO  := NGSEEK('SI3',M->TC_CCUSTO ,1,"Substr(I3_DESC,1,20)")
		M->TC_DTRAB   := NGSEEK('SHB',M->TC_CENTRAB,1,"Substr(HB_NOME,1,20)")
		M->TC_DCUSTO  := NGSEEK('SI3',M->TC_CCUSTO ,1,"Substr(I3_DESC,1,20)")
		M->TC_NOMCALE := NGSEEK('SH7',M->TC_CALENDA,1,"Substr(H7_DESCRI,1,20)")
	Else
		dbSelectArea("ST9")
		dbsetOrder(1)
		If dbSeek(xFilial("ST9")+cBEMOSCEN)
			M->TC_CCUSTO  := ST9->T9_CCUSTO
			M->TC_CENTRAB := ST9->T9_CENTRAB
			M->TC_CALENDA := ST9->T9_CALENDA
			M->TC_DCUSTO  := NGSEEK('SI3',M->TC_CCUSTO ,1,"Substr(I3_DESC,1,20)")
			M->TC_DTRAB   := NGSEEK('SHB',M->TC_CENTRAB,1,"Substr(HB_NOME,1,20)")
			M->TC_DCUSTO  := NGSEEK('SI3',M->TC_CCUSTO ,1,"Substr(I3_DESC,1,20)")
			M->TC_NOMCALE := NGSEEK('SH7',M->TC_CALENDA,1,"Substr(H7_DESCRI,1,20)")
		EndIf
	EndIf
Endif
lREFRESH := .T.
Dbselectarea(ARQ)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGMOVE090   ³ Autor ³ Deivys Joenck       ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Navega‡Æo nos elementos da estrutura ( localiza‡Æo )        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGMOVE090(cCOD)

Local oMenu

TRBSTC->(Dbsetorder(2))

If cCOD == cPAI
   oTREE:BRCLICKED := {||}
   oTree:blDblClick := { || MNT090VILB(cCOD)}

   If STR(nOPCAO,1) $ "2"
      DEFINE SBUTTON FROM 155,157 TYPE 11 DISABLE OF ODLG
   Endif
   If STR(nOPCAO,1) $ "3/4"
      DEFINE SBUTTON FROM 155,157 TYPE 11 DISABLE OF ODLG
      DEFINE SBUTTON FROM 155,186 TYPE 03 DISABLE OF ODLG
   Endif
Else
   NGPOPUP(aSMenu,@oMenu)
   oTree:bRClicked:= { |o,x,y| oMenu:Activate(x-350,y-350,oDlg)}
   oTree:blDblClick := { || MNT090VILB(cCOD)}

   If STR(nOPCAO,1) $ "2"
      DEFINE SBUTTON FROM 155,157 TYPE 11 ENABLE OF ODLG ACTION NGINCFIL090(2)
   Endif
   If STR(nOPCAO,1) $ "3/4"
      DEFINE SBUTTON FROM 155,157 TYPE 11 ENABLE OF ODLG ACTION NGINCFIL090(4)
      DEFINE SBUTTON FROM 155,186 TYPE 03 ENABLE OF ODLG ACTION NGINCFIL090(5)
   Endif
Endif

Store " " To cBEM2,cLOC1,cLOC2,cLOC3

If TRBSTC->(Dbseek(cCOD))     // .And. oLbx:Cargo:nLevel > 1
   ST9->(Dbseek(xFILIAL('ST9')+TRBSTC->TC_COMPONE))
   If !Empty(TRBSTC->TC_LOCALIZ)
      If TPS->(Dbseek(xFILIAL("TPS")+TRBSTC->TC_LOCALIZ))
         cLOC1 := STR0022
         cLOC2 := TRBSTC->TC_LOCALIZ
         cLOC3 := Alltrim(TPS->TPS_NOME)
         cBEM2 := TRBSTC->TC_COMPONE
      Endif
   Endif
Endif

oLOC1:Refresh()
oLOC2:Refresh()
oLOC3:Refresh()

TRBSTC->(Dbsetorder(1))
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CHKCONT     ³ Autor ³                     ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CHKCONT()
If dOLDACOM < dULTACOM
   If !CHKPOSLIM(cPAI,nPOSCONT,1)
      Return .F.
   Endif
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CHKVARIACAO ³ Autor ³                     ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CHKVARIACAO()
If DDATA1 > dDATA2
   If !CHKPOSLIM(cPAI,nPOSCONT2,2)
      Return .F.
   Endif
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CHKSEGCON   ³ Autor ³                     ³ Data ³ 28/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CHKSEGCON(cPAI)
Dbselectarea("TPE")
Dbsetorder(1)
TIPOACOM2 := If(Dbseek(xFILIAL("TPE")+cPAI),.T.,.F.)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGC090    ³ Autor ³ Thiago Olis Machado   ³ Data ³ 05/04/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta um browse com as ordens de Manutencao do Bem         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Mnta090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGC090(cBEM2)
Local OLDDETALHE,cCONDICAO
Private cORDEM
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva a integridade dos dados                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCADASTRO := OEMTOANSI(STR0031) //"Ordem de Servico"
OLDDETALHE := aCLONE(aROTINA)
aROTINA    := {{STR0002,"AXPesqui" , 0, 1},;   //"Pesquisar"
               {STR0003,"NGCAD01" , 0, 2},;   //"Visual."
               {STR0030,"MNT090TAR", 0, 3, 0}} //"Tarefas"

Dbselectarea("STJ")
Dbsetorder(2)

cKEY   := "B"+cBEM2
bWHILE := {|| !Eof() .And. STJ->TJ_TIPOOS = "B" .AND. STJ->TJ_CODBEM  == cBEM2}
bFOR   := {|| TJ_FILIAL  == xFILIAL("STJ") }
cORDEM := STJ->TJ_ORDEM

NGCONSULTA("TRBJ",cKEY,bWHILE,bFOR,aROTINA,{})
Dbselectarea("STJ")
Dbsetorder(1)

aROTINA := aCLONE(OLDDETALHE)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT090TAR ³ Autor ³ Thiago Olis Machado   ³ Data ³ 05/04/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta um browse com as ordens de Manutencao do Bem         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Mnta090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT090TAR()
Dbselectarea("STJ")
If Empty(STJ->TJ_ORDEM)
   Return NIL
Endif
cORDEM := STJ->TJ_ORDEM
OLDROT := aCLONE(aROTINA)
cKEY   := cORDEM

Private aROTINA := {{STR0002,"AXPESQUI", 0, 1},; //"Pesquisar"
                    {STR0003,"NGCAD01", 0, 2}} //"Visualizar"

aPOS1     := {15,1,95,315}
cCADASTRO := OEMTOANSI(STR0030) //"Tarefas"

Dbselectarea("STL")
Dbsetorder(01)
Dbseek(xFILIAL("STL")+cORDEM)

bWHILE := {|| !Eof() .And. STL->TL_ORDEM == cORDEM}
bFOR   := {|| STL->TL_FILIAL  == xFILIAL("STL") .And. STL->TL_ORDEM == cORDEM}

NGCONSULTA("TRB9",cORDEM,bWHILE,bFOR,aROTINA,{})
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGOSREFORM³ Autor ³In cio Luiz Kolling    ³ Data ³31/07/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se Ha ordem de reforma para a estrutura (Bem Pai ) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Mnta090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGOSREFORM(cCODBEM)
Local lOSREFOR := .T.
Local aArea:= GetArea()

Dbselectarea("STJ")
Dbsetorder(14)
If Dbseek(xFILIAL("STJ")+cCODBEM+'P'+'N')
   lOSREFOR := .F.
Else
   cBEMAUX := SPACE(Len(ST9->T9_CODBEM))
   cBEMAUX := NGBEMPAI(cCODBEM)
   If !Empty(cBEMAUX)
      Dbselectarea("STJ")
      Dbsetorder(14)
      If Dbseek(xFILIAL("STJ")+cBEMAUX+'P'+'N')
         lOSREFOR := .F.
      Endif
   Endif
Endif

If !lOSREFOR
   Dbselectarea("ST9")
   Dbsetorder(1)
   Dbseek(xFILIAL("ST9")+STJ->TJ_BEMPAI)
   MSGINFO(STR0033+chr(13)+chr(13);        // "A Estrutura Nao Podera Ser Alterada ou Excluida Porque"
          +STR0034+chr(13)+chr(13);        // "Existe Ordem de Reforma Pendentes..."
          +STR0035+Alltrim(STJ->TJ_BEMPAI)+" - "+SUBSTR(ST9->T9_NOME,1,30)+chr(13)+chr(13); // "Bem Pai Da Ordem  -> "
          +STR0036+STJ->TJ_ORDEPAI,STR0037)  // "Ordem Reforma Pai -> "###"ATENCAO"
Endif
//Dbselectarea(cALISOLD)
//Dbsetorder(nINDIOLD)
RestArea(aArea)
Return lOSREFOR

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGSEGTRE90  ³ Autor ³ Deivys Joenck       ³ Data ³ 21/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca Itens filhos na estrutura - Funcao Recursiva         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGSEGTRE90(cCOMPONE)
Local nREC2,cCARGO

cDESC2 := cCOMPONE+REPLICATE(" ",25-Len(RTRIM(cCOMPONE)))
Dbselectarea("ST9")
Dbsetorder(1)
If Dbseek(xFILIAL("ST9")+cCOMPONE)
   cPRODESC := cDESC2+' - '+SUBSTR(ST9->T9_NOME,1,40)
Endif

cCARGO := cCOMPONE
oTREE:ADDITEM(cPRODESC,cCARGO,"FOLDER5","FOLDER6",,, 2)
oTREE:TREESEEK(cCARGO)
Dbselectarea("STC")
Dbsetorder( If( lSequeSTC,8,1 ) )
Dbseek(xFILIAL("STC")+cCOMPONE)
	While !Eof() .And. STC->TC_FILIAL == xFILIAL("STC") .And.;
	   STC->TC_CODBEM == cCOMPONE

	   nREC2 := RECNO()
	   cCOMP := STC->TC_COMPONE
	   cITEM := If(ST9->(Dbseek(xFILIAL("ST9")+cCOMP)),ST9->T9_NOME, " " )
	   Dbselectarea("STC")
	   Dbsetorder( If( lSequeSTC,8,1 ) )
	   If Dbseek(xFILIAL("STC")+cCOMP)
	      NGSEGTRE90(cCOMP)
	      oTREE:TREESEEK(cCARGO)
	   Else
	      cCARGO   := cCOMP
	      cCOMP    := cCOMP+REPLICATE(" ",25-Len(RTRIM(cCOMP)))
	      cPRODESC := cCOMP+' - '+cITEM
	      oTREE:ADDITEM(cPRODESC,cCARGO,"FOLDER5","FOLDER6",,, 2)
	   Endif
	   Dbselectarea("STC")
	   Dbgoto(nREC2)
	   Dbskip()
	End
DBENDTREE oTREE
oTREE:REFRESH()
oTREE:SETFOCUS()
ODLG:REFRESH()
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NG090CHK1 ³ Autor ³Deivys Joenck          ³ Data ³30/01/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NG090CHK1()
If !Empty(M->TC_LOCALIZ)
   cNOMLOCA := NGSEEK('TPS',M->TC_LOCALIZ,1,'TPS_NOME')
   If Empty(cNOMLOCA)
      HELP(" ",1,"REGNOIS")
      Return .F.
   Endif
Endif
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NG090CHK2 ³ Autor ³Deivys Joenck          ³ Data ³30/01/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NG090CHK2()
M->I3_DESC := NGSEEK('SI3',M->TC_CCUSTO,1,'I3_DESC')
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NG090CHK3 ³ Autor ³Deivys Joenck          ³ Data ³30/01/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NG090CHK3()
If !Empty(M->TC_CENTRAB)
   M->HB_NOME := NGSEEK('SHB',M->TC_CENTRAB,1,'HB_NOME')
   If Empty(M->HB_NOME)
      HELP(" ",1,"REGNOIS")
      Return .F.
   Endif
   If !CHKCENTRAB(M->TC_CENTRAB,M->TC_CCUSTO)
      Return .F.
   Endif
Endif
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NG090CHK4 ³ Autor ³Deivys Joenck          ³ Data ³30/01/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NG090CHK4()
M->H7_DESCRI := NGSEEK('SH7',M->TC_CALENDA,1,'H7_DESCRI')
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NG90DTVAL ³ Autor ³Deivys Joenck          ³ Data ³30/01/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NG90DTVAL()
l090DTVAL := .F.
If M->TC_DATAINI < dDTIMPL
   MSGINFO(STR0049+chr(13)+chr(13);
          +STR0061+Dtoc(M->TC_DATAINI)+chr(13); //"Data Informada.: "
          +STR0062+Dtoc(dDTIMPL),STR0063) //"Data Aquisicao.: "###"NAO CONFORMIDADE"
   Return .F.
Endif
If M->TC_DATAINI < dDATABASE
   If !MSGYESNO(STR0048+chr(13)+chr(13);
               +STR0061+Dtoc(M->TC_DATAINI)+chr(13); //"Data Informada.: "
               +STR0064+Dtoc(dDataBase)+chr(13)+chr(13); //"Data Atual.........: "
               +STR0065,STR0037) //"Confirma (Sim/Nao)"
      Return .F.
   Endif
Endif
If M->TC_DATAINI > dDATABASE
   MsgInfo(STR0066+chr(13); //"Data de implantacao devera ser menor ou igual"
          +STR0067+chr(13)+chr(13); //"a data atual.."
          +STR0061+Dtoc(M->TC_DATAINI)+chr(13); //"Data Informada.: "
          +STR0064+Dtoc(dDataBase),STR0063) //"Data Atual.........: "###"NAO CONFORMIDADE"
   Return .F.
Endif
l090DTVAL := .T.
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA090DS ³ Autor ³In cio Luiz Kolling    ³ Data ³24/09/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia da data de saida do componente                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA090DS()
Local cMENSA1 := Space(10)
l090DS := .F.
If !Naovazio(M->TC_DATAINI)
   Return .F.
Endif
If M->TC_DATAINI < dDATASAI
   cMENSA1 := STR0068+chr(13); //"Data de saida devera ser maior ou igual"
             +STR0069+chr(13)+chr(13); //"a data de implantacao."
             +STR0070+Dtoc(M->TC_DATAINI)+chr(13); //"Data Informada..........: "
             +STR0071+Dtoc(dDATASAI) //"Data da Implantacao.: "
Endif
If Empty(cMENSA1)
   If M->TC_DATAINI > dDataBase
      cMENSA1 := STR0072+chr(13); //"Data de saida devera ser menor ou igual"
                +STR0067+chr(13)+chr(13); //"a data atual.."
                +STR0061+Dtoc(M->TC_DATAINI)+chr(13); //"Data Informada.: "
                +STR0064+Dtoc(dDataBase) //"Data Atual.........: "
   Endif
Endif

If !Empty(cMENSA1)
   MsgInfo(cMENSA1,STR0063) //"NAO CONFORMIDADE"
   Return .F.
Endif
l090DS := .T.
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA090HS ³ Autor ³In cio Luiz Kolling    ³ Data ³24/09/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia da hora de saida do componente                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA090HS()
Local cMENSA1 := Space(10)
l090HS := .F.
If !NGVALHORA(cHORSAIDA,.T.)
   Return .F.
Endif
If M->TC_DATAINI = dDATASAI
   If cHORSAIDA <= cHORAUX
      cMENSA1 := STR0073+chr(13); //"A hora de saida devera ser maior do que"
                +STR0074+chr(13)+chr(13); //"a hora de implantacao."
                +STR0075+ cHORSAIDA+chr(13); //"Hora informada..........: "
                +STR0076+ cHORAUX //"Hora da implantacao.: "
   Endif
Endif

If Empty(cMENSA1)
   If M->TC_DATAINI = dDataBase
      If cHORSAIDA > Substr(TIME(),1,5)
         cMENSA1 := STR0077+chr(13); //"A hora de saida devera ser menor do que"
                   +STR0078+chr(13)+chr(13); //"a hora atual."
                   +STR0079+ cHORSAIDA+chr(13); //"Hora informada.: "
                   +STR0080+ Substr(time(),1,5) //"Hora atual.........: "
      Endif
   Endif
Endif

If !Empty(cMENSA1)
   MsgInfo(cMENSA1,STR0063) //"NAO CONFORMIDADE"
   Return .F.
Endif
l090HS := .T.
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA090DC ³ Autor ³In cio Luiz Kolling    ³ Data ³24/09/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia final da saida do componente                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
 Function MNTA090DC()

	If LEHORASAI

		If !l090DS
			If !MNTA090DS()
				Return .F.
			Endif
		Endif

		If !l090HS
			If !MNTA090HS()
				Return .F.
			Endif
		Endif

		//Consiste a movimentacao do componente valida
		If !NGCONSTZ(M->TC_COMPONE,M->TC_DATAINI,cHORSAIDA, ,M->TC_LOCALIZ)
			Return .F.
		EndIf

		//--inicio--SS 028257 //
		If !NGLANCON(M->TC_COMPONE,M->TC_DATAINI,cHORSAIDA,CPAI)
			Return .F.
		EndIf
		//---fim----SS 028257 //

	Endif
	lRET := .T.
	oDLG2:END()

 Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA090HI ³ Autor ³In cio Luiz Kolling    ³ Data ³24/09/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia da hora da implantacao do componente           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA090HI()
l090HI := .F.
If !NGVALHORA(cHORSAIDA,.T.)
   Return .F.
Endif
If M->TC_DATAINI = dDataBase
   If cHORSAIDA > Substr(TIME(),1,5)
      MsgInfo(STR0081+chr(13); //"A hora da implantacao devera ser menor do que"
             +STR0078+chr(13)+chr(13); //"a hora atual."
             +STR0079+ cHORSAIDA+chr(13); //"Hora informada.: "
             +STR0080+ Substr(time(),1,5),STR0063) //"Hora atual.........: "###"NAO CONFORMIDADE"
      Return .F.
   Endif
Endif
l090HI := .T.
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA090IM ³ Autor ³In cio Luiz Kolling    ³ Data ³24/09/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia final da implantacao do componente             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA090IM(cOPCCADAS,nCONTE1,nCONTE2,cHORSAIDA,LECONTEUM,LECONTEDO,lCOMPNOVO)

Local cHORAENL,dDTENTLO

If !l090DTVAL
   If !NG90DTVAL()
      Return .F.
   Endif
Endif
If !l090HI
   If !MNTA090HI()
      Return .F.
   Endif
Endif

If cOPCCADAS = 3 .Or. cOPCCADAS = 4 //Consiste a movimentacao do componente valida
   If !NGCONSTZ(M->TC_COMPONE,M->TC_DATAINI,cHORSAIDA,"E",M->TC_LOCALIZ)
      Return .F.
   EndIf
Else
   //Verifica se houve troca de localizacao
   If cLOCALINI <> M->TC_LOCALIZ

      //Consiste a Saida da localizacao inicial
      If !NGCONSTZ(M->TC_COMPONE,M->TC_DATAINI,cHORSAIDA, ,cLOCALINI)
         Return .F.
      EndIf

      //Consiste a entrada na localizacao final
      cHORAENL := MTOH(HTOM(SubStr(cHORSAIDA,1,5))+1)  //Hora da entrada para o comp que trocou de localizacao
      If cHORAENL = "24:00"
         cHORAENL := "00:00"
      EndIf
      dDTENTLO := If(Alltrim(cHORAENL) = "00:00",M->TC_DATAINI+1,M->TC_DATAINI) //Data da entrada para o comp que trocou de localizacao

      If !NGCONSTZ(M->TC_COMPONE,dDTENTLO,cHORAENL,"E",M->TC_LOCALIZ)
         Return .F.
      EndIf

   EndIf

EndIf

//Valida contador 1 do bem que tem contador proprio
If lCOMPNOVO .And. lOPT2

   //Valida contador 1
   If LECONTEUM
      If nCONTE1 > 0
         If !MNT90VCON(cPAI,M->TC_COMPONE,M->TC_DATAINI,nCONTE1,cHORSAIDA,1)
            Return .F.
         EndIf
      Else
         MsgInfo(STR0090,STR0037)//"Informe um contador 1 valido para o componente." # ATENCAO
         Return .F.
      EndIf
   EndIf

   //Valida contador 2
   If LECONTEDO
      If nCONTE2 > 0
         If !MNT90VCON(cPAI,M->TC_COMPONE,M->TC_DATAINI,nCONTE2,cHORSAIDA,2)
            Return .F.
         EndIf
      Else
         MsgInfo(STR0091,STR0037) //"Informe um contador 2 valido para o componente." # ATENCAO
         Return .F.
      EndIf
   EndIf

EndIf

If ExistBlock("MNTA0901")
	If !ExecBlock("MNTA0901",.F.,.F.)
		Return .F.
	EndIf
EndIf

lRET := .T.
oDLG2:END()
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGTBEMPTE ³ Autor ³Elisangela Costa       ³ Data ³06/09/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica e retorna o codigo do bem pai de determinado comp. ³±±
±±³          ³da estrutura (Componente cont. pelo Pai da Estrutura ou     ³±±
±±³          ³imediato                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVBEM    - C¢digo do bem                      - Obrigatorio ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³cBEMRET  - Codigo do bem pai do componente da estrutura de  ³±±
±±³          ³           bens.                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGTBEMPTE(cVBEM,TRBXY)
Local ccalias := Alias(),nvordem := INDEXORD(),cVBEMAU := cVBEM

TIPOACOM  := .F.
TIPOACOM2 := .F.
cBEMRET   := " "

cARCAMP090 := TRBXY+"->TC_CODBEM"

DbSelectArea("ST9")
DbSetOrder(01)
If DbSeek(xFilial("ST9")+cVBEMAU)

   cTIPOCON := ST9->T9_TEMCONT
   DbSelectArea(TRBXY)
   If DbSeek(cVBEMAU)
      If ST9->T9_TEMCONT = "P"
         While .T.
            If DbSeek(cVBEMAU)
               cVBEMAU :=  &(cARCAMP090)
            Else
               Exit
            EndIf
         End
         If !Empty(cVBEMAU)
            DbSelectArea("ST9")
            DbSetOrder(01)
            If DbSeek(xFilial("ST9")+cVBEMAU)
               If ST9->T9_TEMCONT = "S"
                  cBEMRET := NGTBEMCON(cVBEMAU)
               EndIf
            EndIf
         EndIf
      ElseIf ST9->T9_TEMCONT = "I"
         While .T.
            DbSelectArea("ST9")
            DbSetOrder(01)
            If DbSeek(xFilial("ST9")+cVBEMAU)
               If ST9->T9_TEMCONT = "S"
                  cBEMRET := NGTBEMCON(cVBEMAU)
                  If cTIPOCON = "I"
                     Exit
                  EndIf
               EndIf
            EndIf

            DbSelectArea(TRBXY)
            If DbSeek(cVBEMAU)
               cVBEMAU := &(cARCAMP090)
            Else
               DbSelectArea("ST9")
               DbSetOrder(01)
               If DbSeek(xFilial("ST9")+cVBEMAU)
                  If ST9->T9_TEMCONT = "S"
                     cBEMRET := NGTBEMCON(cVBEMAU)
                  EndIf
               Else
                  TIPOACOM  := .F.
                  TIPOACOM2 := .F.
                  cBEMRET   := Space(Len(cVBEM))
               EndIf
               Exit
            EndIf
         End
      EndIf
   EndIf
EndIf
DbSelectArea(ccalias)
DbSetOrder(nvordem)

Return cBEMRET

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGRETCPAI ³ Autor ³Elisangela Costa       ³ Data ³20/10/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o contador do bem pai para o componente             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVBEMPAI  - C¢digo do Bem Pai                  - Obrigatorio³±±
±±³          ³nTIPOCONT - Tipo do Contador                   - Obrigatorio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³nPOSCPAI - Contador do bem pai para componentes controlados ³±±
±±³          ³           pelo pai da estrutura e pai imediato             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGRETCPAI(cVBEMPAI,nTIPOCONT)

Local vARQHIS := If(nTIPOCONT = 1,{'ST9','st9->t9_poscont','TRBXC->TC_CONT1AT'},;
                                   {'TPE','tpe->tpe_poscon','TRBXC->TC_CONT2AT'})

nPOSCPAI := 0
If cVBEMPAI = cPAI
   If nTIPOCONT = 1
      nPOSCPAI := nCONTPAI
   Else
      nPOSCPAI := nCONTPAI2
   EndIf
Else
   DbSelectArea("TRBXC")
   If DbSeek(cVBEMPAI)

      nPOSCPAI := &(vARQHIS[3])
      DbSelectArea(vARQHIS[1])
      nREGCONT := Recno()

      DbSelectArea(vARQHIS[1])
      DbSetOrder(01)
      If DbSeek(xFilial(vARQHIS[1])+cVBEMPAI)
         If &(vARQHIS[2]) > nPOSCPAI
            nPOSCPAI := &(vARQHIS[2])
         EndIf
      EndIf
      DbSelectArea(vARQHIS[1])
      DbGoto(nREGCONT)

   EndIf
EndIf

Return nPOSCPAI

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT090VILB³ Autor ³Elisangela Costa       ³ Data ³18/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a chamada da tela do cadastro do bem no duplo click     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCODBEM090 - Codigo do comp. da estrutura selec.-obrigatorio³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT090VILB(cCODBEM090)

	Local aOldMenu1	:= ACLONE(asMenu)

	Private lCopia	:= .F. //Na rotina Estrutura de Bens, não contém a opção 'cópia'.
	Private lContEs	:= NGCADICBASE("TQZ_PRODUT","D","TQZ",.F.) //Indica que controla hist. do estoque dos pneus

	asMenu := {}
	DbSelectArea( "ST9" )
	DbSetOrder( 01 )
	DbSeek( xFilial( "ST9" )+cCODBEM090 )
	NG080FOLD( "ST9",Recno(),2 )

	asMenu := ACLONE( aOldMenu1 )

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³29/11/2006³±±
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
±±³          ³      1 - Pesquisa e Posiciona em um Banco de Dados         ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef(lGFrota)
Local lPyme   := Iif(Type("__lPyme") <> "U",__lPyme,.F.)
Local aROTINA := {{STR0002,"NG090PESQUI", 0 , 1},;    //"Pesquisar"
                  {STR0003,"NG090PROCES", 0 , 2},;    //"Visualizar"
                  {STR0004,"NG090PROCES", 0 , 3},;    //"Incluir"
                  {STR0005,"NG090PROCES", 0 , 4, 0},; //"Alterar"
                  {STR0006,"NG090PROCES", 0 , 4, 3},;  //"Excluir"
                  {STR0103,"MNT090FIL(cAliasSTC,aFIELD)", 0 , 3, 0}}//Filtro -> Alias e array de campos da TRB

Default lGFrota := If(Select("SX2") > 0, MNTA090FR(),.F.)

If !lPyme
   AAdd( aRotina, {STR0058, "NG090DOCUM", 0, 4 } )  //"Conhecimento"
EndIf

If lGFrota
   Aadd (aRotina,{STR0092,"NG090RODAD",0,6,0}) //"Rodados
Endif

Return(aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³NG090RODAD³ Autor ³ Felipe Nathan Welter  ³ Data ³ 04/05/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada da consulta de rodados                              ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Parametros³cBem - Codigo do bem pai da estrutura                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NG090RODAD()
	Local aArea := GetArea()
	dbSelectArea("STC")
	dbSeek((cAliasSTC)->(TC_FILIAL+TC_CODBEM))
	MNTC820(STC->TC_CODBEM,2)
	dbSelectArea("STC")
	RestArea(aArea)
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MNT090ETPR³ Autor ³ Elisangela Costa      ³ Data ³27/07/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a estrutura com as pecas de reposicao dos componentes ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT090ETPR()

Local xy, nRECTRBTC, cCOMP
Private oTREE090,ODLG090 //objeto

//Carrega o arquivo temporario com as pecas de reposicao
If lEstPecR
   lEstPecR := .F.

   //Busca as pecas de reposicao do bem pai
   aULTPECASR := NGPEUTIL(cPAI)

   For xy := 1 To Len(aULTPECASR)
       dbSelectArea("TRBTPY")
       TRBTPY->(DbAppend())
       TRBTPY->CODBEM  := cPAI
       TRBTPY->COMPONE := cPAI
       TRBTPY->TIPOEST := "P"
       TRBTPY->CODINSU := aULTPECASR[xy][1]
       TRBTPY->DESCPEC := NGSEEK("SB1",aULTPECASR[xy][1],1,'SubStr(B1_DESC,1,20)')
       TRBTPY->DATAULT := aULTPECASR[xy][2]
       TRBTPY->HORAULT := aULTPECASR[xy][3]
   Next xy

   dbSelectArea("TRBSTC")
   dbSetOrder(1)
   dbSeek(cPAI)
   While !Eof() .And. TRBSTC->TC_CODBEM == cPAI

      If TRBSTC->TC_COMPNOV == "S"
         dbSelectArea("TRBSTC")
         dbSkip()
         Loop
      EndIf

      nRECTRBTC := Recno()
      cCOMP  := TRBSTC->TC_COMPONE

      dbSelectArea("TRBTPY")
      TRBTPY->(DbAppend())
      TRBTPY->CODBEM  := TRBSTC->TC_CODBEM
      TRBTPY->COMPONE := cCOMP
      TRBTPY->TIPOEST := "B"

      //Busca as pecas de reposicao do bem pai
      aULTPECASR := NGPEUTIL(cCOMP)

      For xy := 1 To Len(aULTPECASR)
          dbSelectArea("TRBTPY")
          TRBTPY->(DbAppend())
          TRBTPY->CODBEM  := cCOMP
          TRBTPY->COMPONE := cCOMP
          TRBTPY->TIPOEST := "P"
          TRBTPY->CODINSU := aULTPECASR[xy][1]
          TRBTPY->DESCPEC := NGSEEK("SB1",aULTPECASR[xy][1],1,'SubStr(B1_DESC,1,20)')
          TRBTPY->DATAULT := aULTPECASR[xy][2]
          TRBTPY->HORAULT := aULTPECASR[xy][3]
      Next xy

      dbSelectArea("TRBSTC")
      If dbSeek(cCOMP)
         NG090PRTRE(cCOMP)
      EndIf

      dbSelectArea("TRBSTC")
      dbgoto(nRECTRBTC)
      dbskip()
   End
EndIf

Define FONT NgFont NAME "Courier New" Size 6, 0
Define MsDialog ODLG090 From  03.5,6 To 390,567 Title STR0088 COLOR CLR_BLACK,CLR_WHITE Pixel //"Peças de reposição dos bens da estrutura"

@ 170,160 BITMAP oBmp1 Resource "FOLDER7" Size 10,10 Pixel Of ODLG090 NOBORDER When .F.
@ 173,172 Say OemToAnsi(STR0089) Size 60,7 Of ODLG090 Pixel //"Peça de Reposição"
Define sButton From 170,240 Type 1 Enable Of ODLG090 Action ODLG090:End()
Activate MsDialog ODLG090 Centered On Init NGCARTRE090()

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³NG090PRTRE³ Autor ³ Elisangela Costa      ³ Data ³27/07/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava no temporario as pecas de reposicao dos componente    ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Parametros³cCODBEMPR  - Codigo do componente                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NG090PRTRE(cCODBEMPR)

Local nREC, xy
While !Eof() .And. TRBSTC->TC_CODBEM == cCODBEMPR

   If TRBSTC->TC_COMPNOV == "S"
      dbSelectArea("TRBSTC")
      dbSkip()
      Loop
   EndIf

   nREC  := Recno()
   cCOMP := TRBSTC->TC_COMPONE

   dbSelectArea("TRBTPY")
   TRBTPY->(DbAppend())
   TRBTPY->CODBEM  := TRBSTC->TC_CODBEM
   TRBTPY->COMPONE := cCOMP
   TRBTPY->TIPOEST := "B"

   //Busca as pecas de reposicao do componente
   aULTPECASR := NGPEUTIL(cCOMP)

   For xy := 1 To Len(aULTPECASR)
       dbSelectArea("TRBTPY")
       TRBTPY->(DbAppend())
       TRBTPY->CODBEM  := cCOMP
       TRBTPY->COMPONE := cCOMP
       TRBTPY->TIPOEST := "P"
       TRBTPY->CODINSU := aULTPECASR[xy][1]
       TRBTPY->DESCPEC := NGSEEK("SB1",aULTPECASR[xy][1],1,'SubStr(B1_DESC,1,20)')
       TRBTPY->DATAULT := aULTPECASR[xy][2]
       TRBTPY->HORAULT := aULTPECASR[xy][3]
   Next xy

   dbSelectArea("TRBSTC")
   If dbSeek(cCOMP)
      NG090PRTRE(cCOMP)
   Endif

   dbSelectArea("TRBSTC")
   dbGoto(nREC)
   dbskip()
End

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGCARTRE090 ³ Autor ³ Elisagela Costa     ³ Data ³ 27/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega a estrutura com os componentes e pecas de reposicao ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGCARTRE090()
Local cDESC := Space(40), cDESC2

oTREE090 := DbTree():NEW(012,012,155,272,ODLG090,,,.T.)

dbSelectArea("ST9")
dbSetOrder(1)
cDESC := If(dbSeek(xFILIAL("ST9")+cFIRST) .And. !Empty(cFIRST),ST9->T9_NOME,cDESC)

dbSelectArea("TRBTPY")
lTRB := dbSeek(cFIRST)

If lTRB
   cDESC2   := cFIRST+Replicate(" ",25-Len(RTrim(cFIRST)))
   cPRODESC := cDESC2+' - '+cDESC
   DBADDTREE oTREE090 PROMPT cPRODESC OPENED Resource "FOLDER5", "FOLDER6" CARGO cFIRST

   dbSelectArea("TRBTPY")
   If dbSeek(cFIRST+cFIRST)
      While !Eof() .And. TRBTPY->CODBEM == cFIRST .And. TRBTPY->COMPONE == cFIRST

         cDESC2   := TRBTPY->CODINSU+Replicate(" ",25-Len(RTrim(TRBTPY->CODINSU)))
         cPRODESC := cDESC2+'   - '+TRBTPY->DESCPEC+"  "+DtoC(TRBTPY->DATAULT)+"  "+TRBTPY->HORAULT
         DbAddItem oTREE090 Prompt cPRODESC Resource "FOLDER7" Cargo "-"+TRBTPY->CODINSU

         dbSelectArea("TRBTPY")
         dbSkip()
      End
   EndIf

   dbSelectArea("TRBTPY")
   dbSeek(cFIRST)
   While !Eof() .And. TRBTPY->CODBEM == cFIRST

      If TRBTPY->COMPONE == cFIRST .Or. TRBTPY->TIPOEST == "P"
         dbSelectArea("TRBTPY")
         dbSkip()
         Loop
      EndIf

      nREC  := Recno()
      cCOMP := TRBTPY->COMPONE
      cITEM := If(ST9->(dbSeek(xFILIAL("ST9")+cCOMP)),ST9->T9_NOME," ")
      dbSelectArea("TRBTPY")
      If dbSeek(cCOMP)
         NGMAKPECR(cCOMP)
      Else
         cDESC2   := cCOMP+Replicate(" ",25-Len(RTrim(cCOMP)))
         cPRODESC := cDESC2+' - '+cITEM
         DBADDITEM oTREE090 PROMPT cPRODESC Resource "FOLDER5" CARGO cCOMP
      EndIf
      dbSelectArea("TRBTPY")
      dbGoto(nREC)
      dbSkip()
   End
   DBENDTREE oTREE090
Endif

oTREE090:REFRESH()
oTREE090:TREESEEK(cFIRST)
oTREE090:REFRESH()

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGMAKPECR   ³ Autor ³ Elisagela Costa     ³ Data ³ 27/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega os demais filhos da estrutura com pecas de reposicao³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGMAKPECR(cPAI)
Local nREC,cDESC2

cDESCPAI := If(ST9->(dbSeek(xFILIAL('ST9')+cPAI)),ST9->T9_NOME," ")
cDESC2   := cPAI+Replicate(" ",25-Len(RTrim(cPAI)))
cPRODESC := cDESC2+' - '+cDESCPAI
DBADDTREE oTREE090 PROMPT cPRODESC OPENED Resource "FOLDER5", "FOLDER6" CARGO cPAI

dbSelectArea("TRBTPY")
nREC := Recno()

dbSelectArea("TRBTPY")
dbSeek(cPAI+cPAI)
While !Eof() .And. TRBTPY->CODBEM == cPAI .And. TRBTPY->COMPONE == cPAI

   cDESC2   := TRBTPY->CODINSU+Replicate(" ",25-Len(RTrim(TRBTPY->CODINSU)))
   cPRODESC := cDESC2+'   - '+TRBTPY->DESCPEC+"  "+DtoC(TRBTPY->DATAULT)+"  "+TRBTPY->HORAULT
   DbAddItem oTREE090 Prompt cPRODESC Resource "FOLDER7" Cargo "-"+TRBTPY->CODINSU

   dbSelectArea("TRBTPY")
   dbSkip()
End
dbSelectArea("TRBTPY")
dbGoto(nREC)

dbSelectArea("TRBTPY")
While TRBTPY->CODBEM == cPAI .And. !TRBTPY->(Eof())

   If TRBTPY->TIPOEST == "P" .Or. TRBTPY->COMPONE == cPAI
      dbSelectArea("TRBTPY")
      dbSkip()
      Loop
   EndIf

   nREC  := Recno()
   cCOMP := TRBTPY->COMPONE
   cITEM := If(ST9->(dbSeek(xFILIAL('ST9')+cCOMP)),ST9->T9_NOME," ")

   dbSelectArea("TRBTPY")
   If dbSeek(cCOMP)
      NGMAKPECR(cCOMP)
   Else
      dbSelectArea("TRBTPY")
      cDESC2   := cCOMP+Replicate(" ",25-Len(RTrim(cCOMP)))
      cPRODESC := cDESC2+' - '+cITEM
      DBADDITEM oTREE090 PROMPT cPRODESC Resource "FOLDER5" CARGO cCOMP
   Endif
   dbSelectArea("TRBTPY")
   dbGoto(nREC)
   dbSkip()
End
DBENDTREE oTREE090

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT90VCON ³ Autor ³Elisangela Costa       ³ Data ³28/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a validacao de contador para componentes com contador   ³±±
±±³          ³proprio                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cPAI - Codigo do bem pai da estrutura.         -obrigatorio ³±±
±±³          ³cCOMPON - Codigo do componente da estrutura.   -obrigatorio |±±
±±³          ³dDATAIN - Data de entrada/Saida na estutura.   -obrigatorio ³±±
±±³          ³nCONTAD - Contador entrada/saida na estrutura. -obrigatorio ³±±
±±³          ³cHORALE - Hora de entrada/saida na estrutura.  -obrigatorio ³±±
±±³          ³cTIPOCONT - Tipo de contador 1-Contador 1  e 2-Contador 2   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT90VCON(cPAI,cCOMPON,dDATAIN,nCONTAD,cHORALE,cTIPOCONT)

If !CHKPOSLIM(cCOMPON,nCONTAD,cTIPOCONT)
   Return .F.
EndIf

If !NGCHKHISTO(cCOMPON,dDATAIN,nCONTAD,cHORALE,cTIPOCONT,,.T.)
   Return .F.
EndIf

If !NGVALIVARD(cCOMPON,nCONTAD,dDATAIN,cHORALE,cTIPOCONT,.T.)
   Return .F.
EndIf

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT90OSCOR  ³ Autor ³ Elisagela Costa     ³ Data ³ 29/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chama a rotina para inclusao de os corretiva                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT90OSCOR()

Local aHEADEROLD := aCLONE(aHEADER)
Local aSMENOLD   := aCLONE(aSMENU)
Private lMultEmp := If(GetNewPar("MV_NGMULEM","N") == "S",.T.,.F.)
Private cCCGen   := NGRETPARSX6('MV_NGCCGEN')
Private TIPOACOM, TIPOACOM2

NG420INC('STJ',1,3,TRBSTC->TC_COMPONE)

aHEADER := aCLONE(aHEADEROLD)
aSMENU  := aCLONE(aSMENOLD)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA090FR ³ Autor ³In cio Luiz Kolling    ³ Data ³14/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se usa frota                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNTA090FR()
Local lRetS := .T. ,vRetS := {}

cParFr := NGRETPARSX6('MV_NGMNTFR')
lRetS  := If(cParFr = Nil .Or. Empty(cParFr) .Or. cParFr = 'N',.F.,.T.)

If lRetS
   cParFr := NGRETPARSX6('MV_NGPNEUS')
   lRetS  := If(cParFr = Nil .Or. cParFr = 'N',.F.,.T.)
Endif

If lRetS
   vRetS := NGCADICBASE('T9_TIPMOD','A','ST9')
   lRetS := If(!vRetS[1],.F.,.T.)
Endif
If lRetS
   vRetS := NGCADICBASE('TC_TIPMOD','A','STC')
   lRetS := If(!vRetS[1],.F.,.T.)
Endif

If lRetS
   lRetS := If(NGRETORDEM("STC","TC_FILIAL+TC_CODBEM+TC_TIPMOD+TC_COMPONE+TC_TIPOEST+TC_LOCALIZ+TC_SEQRELA",.T.) = 0,.F.,.T.)
Endif
If lRetS
   lRetS := If(NGRETORDEM("ST9","T9_CODBEM+T9_SITBEM",.T.) = 0,.F.,.T.)
Endif
Return lRetS

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA090STA³ Autor ³In cio Luiz Kolling    ³ Data ³29/09/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica o status do bem                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNTA090STA(cVsTa)
Local aArea := GetArea(), lRet := .T.

If Empty(cVsTa)
	Return .T.
EndIf

If !ExistCpo("TQY",cVsTa)
   Return .F.
EndIf
If !Empty(NGSEEK("TQY",cVsTa,1,"TQY_CATBEM"))
   If NGSEEK("TQY",cVsTa,1,"TQY_CATBEM") <> M->T9_CATBEM
      MsgInfo(STR0096,STR0063)
      lRet := .F.
   Endif
Endif
RestArea(aArea)
RetuRn lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT090PNEU³ Autor ³Vitor Emanuel Batista  ³ Data ³16/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se existem algum pneu na estrutura                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MNT090PNEU(cPAI)

If lGFrota
	dbSelectArea("STC")
	dbSeek(xFilial('STC')+cPAI)
	While !Eof() .And.  STC->TC_FILIAL == xFilial('STC') .And.;
						STC->TC_CODBEM == cPAI

		dbSelectArea("TQS")
		dbSetOrder(1)
		If dbSeek(xFilial("TQS")+STC->TC_COMPONE)
			MsgStop(STR0099,STR0063) // "Existem Bem da Categoria Pneus aplicados na Estrutura, para excluir esta estrutura deverá retirar o Bem ( Pneu ) atraves da Rotina OS Corretiva. "
			Return .T.
		EndIf

		dbSelectArea("STC")
		dbSkip()
	EndDo
EndIf

Return .F.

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
   	MsgStop(STR0102)//"Não foi adicionado nenhum componente à estrutura."
   EndIf

Return lTreeVazia
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NG090DOCUMºAutor  ³Jackson Machado     º Data ³  23/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Posiciona e chama o MsDocument                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ 	                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NG090DOCUM(cAlias,nRec,nOpc)
dbSelectArea("STC")
dbSetOrder(1)
dbSeek((cAliasSTC)->(TC_FILIAL+TC_CODBEM))

MsDocument('STC',STC->(RecNo()),nOpc)

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} Mnt090AdFi
Adiciona filhos no array para controle da árvore ordenada

@param String cPai: indica pai do componente na árvore
@param String cFilho: indica filho(componente)
@param Integer nSequencial: indica sequencia do componente
@author Elynton Fellipe Bazzo
@since 13/08/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Function Mnt090AdFi( cPai,cFilho,nSequencial )

	Local aStructSel := {}
	Local nI         := 0
	Local nNext      := 1

	Default nSequencial := 0

	If aScan( aOrdStruct,{ |x| ( AllTrim( x[_POS_PAI_] ) + AllTrim( x[_POS_FIL_] ) ) ==;
		( AllTrim( cPai ) + AllTrim( cFilho ) ) } ) == 0

		If aScan( aOrdStruct,{ |x| AllTrim( x[_POS_PAI_] ) == AllTrim( cPai ) } ) != 0

			For nI := 1 To Len( aOrdStruct )
				If AllTrim( aOrdStruct[nI][_POS_PAI_] ) == AllTrim( cPai )
					aAdd( aStructSel,aOrdStruct[nI] )
				EndIf
			Next nI

			aStructSel := aSort( aStructSel,,,{ |x,y| x[_POS_SEQ_] < y[_POS_SEQ_] } )

			nNext := ( aStructSel[Len( aStructSel )][_POS_SEQ_] + 1 )

			If nSequencial == 0
				aAdd( aOrdStruct,{ cPai,cFilho,nNext } )
			Else
				aAdd( aOrdStruct,{ cPai,cFilho,nSequencial } )
			EndIf

		Else
			If nSequencial == 0
				aAdd( aOrdStruct,{ cPai,cFilho,nNext } )
			Else
				aAdd( aOrdStruct,{ cPai,cFilho,nSequencial } )
			EndIf
		EndIf

	EndIf

Return Nil
//---------------------------------------------------------------------
/*/{Protheus.doc} Mnt090RtSq
Retorna sequencial do componente na estrutura

@param String cPai: indica pai do componente na árvore
@param String cFilho: indica filho(componente)
@author Elynton Fellipe Bazzo
@since 13/08/2014
@version MP11
@return Integer Sequencia do componente
/*/
//---------------------------------------------------------------------
Function Mnt090RtSq( cPai,cFilho )

	Local nPos := aScan( aOrdStruct,{ |x| AllTrim( x[_POS_PAI_] ) + AllTrim( x[_POS_FIL_] ) == AllTrim( cPai ) + AllTrim( cFilho ) } )

Return aOrdStruct[nPos][_POS_SEQ_]


//---------------------------------------------------------------------
/*/{Protheus.doc} NGFILTEMP
Cria Opcao de filtro para tabelas temporarias
	- cAlias - Alias da tabela temporaria
	- aCampos - Array contendo as informacoes dos campos da tabela

@return Nil

@sample
NGFILTEMP(cAlias,aCampos)

@author Guilherme Benkendorf
@since 16/01/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function MNT090FIL(cAlias,aCampos)

Local aAux		:= {}
Local cFiltroBrw:= ""
Local nPosAlias	:= 0
Local oMBrowse   := GetObjBrow()
Private aIndAlias := {}

Default cAlias 	:= Alias()

aAux 		:= fNGAltAr(aCampos)//Altera array da tabela temporaria para funcao da BuildExpr

nPosAlias	:= aScan( aNGFilTemp, {|x| x[1] == cAlias })
If nPosAlias > 0
	cFiltroBrw := aNGFilTemp[nPosAlias][2]
EndIf


cFiltroBrw	:= BuildExpr(/*cAlias*/ ,/*oWnd*/,/*cFilter*/cFiltroBrw,.F., {|| &("cAlias->( DBGoTop() )")  } ,/*oDlg*/,/*aUsado*/,;
						/*cDesc*/,/*nRow*/,/*nCol*/, aAux,/*lVisibleTopFilter*/,/*lExpBtn*/,/*cTopFilter*/)

If nPosAlias == 0
	aAdd(aNGFilTemp,{cAlias,cFiltroBrw})
Else
	aNGFilTemp[nPosAlias][2] := cFiltroBrw
EndIf

//Filtra com a condicao escolhida
dbSelectArea(cAlias)

Set Filter to
Set Filter to &(cFiltroBrw)
dbGoTop()

//oMBrowse := MBROWSE(6,1,22,75,(cAliasSTC),aFIELD)

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fNGAltAr
Cria novo array alterando array dos campos da tabela
temporaria, para poder utilizar na BuildExpr

	- aCampos - Array contendo as informacoes dos campos da tabela

@return Nil

@sample
NGFILTEMP(aCampos)

@author Guilherme Benkendorf
@since 16/01/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fNGAltAr(aCampos)
	Local nX
	Local aAux := {}
        /*Formato do array:
        // X3_CAMPO,X3Titulo(),If(!x3Uso(X3_USADO),.F.,.T.),X3_ORDEM,X3_TAMANHO,Trim(X3_PICTURE),X3_TIPO,X3_DECIMAL*/
	For nX := 1 to Len(aCampos)
		aAdd(aAux,{aCampos[nX][2],aCampos[nX][1],.T.,nX,aCampos[nX][4],aCampos[nX][6],aCampos[nX][3],0})
	Next nX

Return aAux

//---------------------------------------------------------------------
/*/{Protheus.doc} f090ValMr
Valida deleção da estrutura quando bem possui material rodante.

@param cBem - Codigo do bem
@return Lógico
@sample f090ValMr( STC->TC_CODBEM )
@author Bruno Lobo de Souza
@since 22/09/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function f090ValMr( cBem )

	Local lRet := .T.
	Local cMsg := ""

	If NGCADICBASE( "TV5_CODBEM", "A", "TV5", .F. )
		dbSelectArea( "TV5" )
		dbSetOrder( 1 )
		If dbSeek( xFilial( "TV5" ) + cBem )
			cMsg += STR0110 + CRLF + STR0111
			dbSelectArea( "TV9" )
			dbSetOrder( 1 )
			If dbSeek ( xFilial( "TV9" ) + cBem )
				cMsg += CRLF + STR0112
			EndIf
			dbSelectArea( "TVH" )
			dbSetOrder( 1 )
			If dbSeek ( xFilial( "TVH" ) + NGSEEK( "ST9", cBem, 1, "T9_CODFAMI" ) )
				cMsg += CRLF + STR0113
			EndIf
			cMsg += CRLF + STR0114
		EndIf
		If !Empty( cMsg )
			lRet := MsgYesNo( cMsg, STR0037 )
		EndIf
	EndIf

Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} f090DelMr
Deleta o Material Rodante e seus relacionamentos

@param cBem - Codigo do bem
@return Lógico
@sample f090DelMr( STC->TC_CODBEM )
@author Bruno Lobo de Souza
@since 22/09/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function f090DelMr( cBem )

	//Deleta TV5 - Especific. Material Rodante
	dbSelectArea( "TV5" )
	dbSetOrder( 1 )
	If dbSeek( xFilial( "TV5" ) + cBem )
		RecLock( "TV5", .F. )
		dbDelete()
		MsUnlock( "TV5" )
	EndIf

	//Deleta TV9 - Medições Material Rodante
	dbSelectArea( "TV9" )
	dbSetOrder( 1 )
	If dbSeek ( xFilial( "TV9" ) + cBem )
		RecLock( "TV9", .F. )
		dbDelete()
		MsUnlock( "TV9" )
	EndIf

	//Deleta TVH - Material Rodante - Bem Padrão
	dbSelectArea( "TVH" )
	dbSetOrder( 1 )
	If dbSeek ( xFilial( "TVH" ) + NGSEEK( "ST9", cBem, 1, "T9_CODFAMI" ) )
		RecLock( "TVH", .F. )
		dbDelete()
		MsUnlock( "TVH" )
	EndIf
Return