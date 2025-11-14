#INCLUDE "SM3M080.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "ISAMQry.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SM3M080  ³ Autor ³ Wanderley Goncalves   ³ Data ³ 05/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Transferencia entre almoxarifados / localizacoes           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            |        |      |                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM3M080(lManutCall,nCallOpcx)

Local aArea		:= GetArea()
Local bBlock	:= Nil
Local lRetWeb	:= .T.

PRIVATE aRotina := menudef() 

Default lManutCall := .F.

DbSelectArea("SD3")
DbSetOrder(4)

If nCallOpcx <> Nil
	bBlock := &( "{ |a,b,c,d,e| " + aRotina[ nCallOpcx,2 ] + "(a,b,c,d,e) }" )
	lRetWeb := Eval( bBlock, Alias(), STR0008)
Else
	mBrowse("SD3",STR0005,aRotina) //"Transferencia"
EndIf

RestArea( aArea )
                                                                                  
Return( lRetWeb )

//==============================================================================
Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{ STR0001,"AxPesqui"  , 1})	//"Pesquisar"
Aadd(aRotina,{ STR0002,"M080Visual", 2})	//"Visualizar"
Aadd(aRotina,{ STR0003,"M080Inclui", 3})	//"Incluir"
Aadd(aRotina,{ STR0004,"M080Estorn", 5})	//"Estornar"
Aadd(aRotina,{ STR0030,"M080CQ", 3})		//"Liberar CQ"

return aRotina

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M080Visual³ Autor ³ Wanderley Goncalves   ³ Data ³ 06/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de visualizacao de uma transferencia              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M080Visual(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M080Visual(cAlias,nReg,nOpcx)

Local oDlg, oBtn
Local cCodOrig
Local cLocOrig
Local cDocto
Local cObsLib:= ""
Local cUmOrig,  cDescOrig := ""
Local nQuant := 0
Local dDtValid
Local aArea := GetArea()
Local cLote	:= ""

DbSelectArea("SD3")
//verificar se movimentacao e transferencia
If SD3->D3_CF =="RE4" .Or. SD3->D3_CF == "DE4"
	cDocto := SD3->D3_DOC
	DbSetOrder(4)
	DbSeek(xFilial("SD3")+cDocto)
	cCodOrig 	:= D3_CODPROD
	cLocOrig 	:= D3_LOCAL
	cUmOrig		:= D3_CODUM
	cDescOrig 	:= D3_DESCRI
	nQuant 		:= D3_QUANT
	dDtValid  	:= D3_EMISSAO	
	cObsLib		:= D3_OBSTXT
	cLote		:= D3_LOTE
	DbSkip()
	cLocDest	:= D3_LOCAL
	
	DEFINE MSDIALOG oDlg FROM  135,300 TO 530,610 TITLE OemToAnsi(STR0002) PIXEL	//"Visualizar"
	DEFINE SBUTTON oBtn FROM 800,800 TYPE 5 ENABLE OF oDlg
		
	@ 010,007 TO 180,150 OF oDlg  PIXEL
	@ 022,017 SAY OemtoAnsi(STR0009)	SIZE 24,7 	OF oDlg PIXEL //"Produto"
	@ 021,045 MSGET cCodOrig WHEN .F. 	Picture FieldDic("D3_CODPROD",SD_FPICTURE,"SD3") ;
				Valid M080DPrd(cCodOrig,@cdescOrig,@cUmOrig) ;
				SIZE 68,09 OF oDlg PIXEL 
	@ 037,017 SAY cDescOrig				SIZE 130,6 	OF oDlg PIXEL //cDescOrig
	@ 052,017 SAY OemToAnsi(STR0010)	SIZE 52,13 	OF oDlg PIXEL //"Unid.Medida"
	@ 052,052 SAY cUmOrig  				SIZE 12,09	OF oDlg PIXEL
	@ 052,065 SAY "Lote: " 				SIZE 12,09	OF oDlg PIXEL
	@ 052,078 SAY cLote					SIZE 30,09	OF oDlg PIXEL
		
	@ 065,015 TO 087,139 LABEL OemToAnsi(STR0007)	OF oDlg PIXEL //"Origem"
	@ 072,040 SAY OemToAnsi(STR0011)	SIZE 35,13	OF oDlg PIXEL //"Armazem"
	@ 072,085 MSGET cLocOrig WHEN .F. 	SIZE 12,09 	OF oDlg PIXEL Valid Empty(cLocOrig).Or. M080DArmOrig(cLocOrig,cDescArm,cCodOrig,@cLote)
	
	@ 092,015 TO 113,139 LABEL OemToAnsi(STR0008)	OF oDlg  PIXEL	//"Destino"
	@ 098,040 SAY OemToAnsi(STR0011)	SIZE 35,13	OF oDlg PIXEL //"Armazem"
	@ 098,085 MSGET cLocDest WHEN .F. 	SIZE 12,09 	OF oDlg PIXEL Valid Empty(cLocDest) .Or. M080DArmDest(cLocDest,cDescArm)
		
	@ 119,017 SAY OemToAnsi(STR0012)	SIZE 30,16 	OF oDlg PIXEL //"Quantidade"
	@ 118,068 MSGET nQuant 	WHEN .F. Picture FieldDic("D3_QUANT",SD_FPICTURE,"SD3");
		SIZE 43,09	OF oDlg PIXEL Valid Positivo(nQuant) .And. M080VQtdLot(cCodOrig,cLocOrig,cLote,nQuant)  
	@ 133,017 SAY OemToAnsi(STR0014) 	SIZE 29,7 	OF oDlg PIXEL //"Documento"
	@ 132,068 MSGET cDocto WHEN .F. 	SIZE 43,09 	OF oDlg PIXEL Valid M080VlDc(cDocto)
	@ 147,017 SAY OemToAnsi(STR0013) 	SIZE 30,7 	OF oDlg PIXEL //"Dt.Emissao"
	@ 147,068 MSGET dDtValid WHEN .F. 	SIZE 43,09 	OF oDlg PIXEL Valid ValDataEst("SD3", dDtValid, "")
	
	@ 162,017 SAY OemToAnsi("Observação:") 	SIZE 30,7 	OF oDlg PIXEL //"Observação"
	@ 162,068 MSGET cObsLib WHEN .F.  Picture FieldDic("D3_OBSTXT",SD_FPICTURE,"SD3");
	SIZE 73,09 OF oDlg PIXEL
	
	@ 185,041 BUTTON STR0026 SIZE 35 ,11  FONT oDlg:oFont ACTION (nOpcA:=0, oDlg:End() ) OF oDlg PIXEL  //'OK'
	@ 185,081 BUTTON STR0027 SIZE 35 ,11  FONT oDlg:oFont ACTION (oDlg:End() ) OF oDlg PIXEL  //'Cancelar'
	
	ACTIVATE MSDIALOG oDlg CENTERED

Else
	
	Help(2,"A240NAOTRF",STR0024,STR0025) //"Movimentações normais devem ser visualizadas na tela Internos."###"Vá até a rotina de Internos para visualização."
	Return
	
EndIf

RestArea( aArea )

Return( NIL )          
               
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M080CQ    ³ Autor ³ Adalton Martins Gomes ³ Data ³17/09/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Liberação de Controle de Qualidade             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M080CQ(ExpC1,ExpN1,ExpN2)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M080CQ(cAlias,nReg,nOpcx)

Local oDlg, oBtn,oMemo
Local nOpca
Local cCodOrig := Space(TamSX3("B1_CODPROD")[1])
Local cLocOrig := "CQ"
Local cLocDest := Space(TamSx3("B1_LOCAL")[1])
Local cDocto := CriaVar("SD3","D3_DOC")
Local cUmOrig ,cDescOrig := "" 
Local cDescArm := ""
Local nQuant := 0
Local dDtValid := dDataBase()
Local cObsLib:=CriaVar("SD3","D3_OBSTXT")               
Local cLote := ""

While .T.
	nOpca:=0
	DEFINE MSDIALOG oDlg FROM  135,300 TO 530,610 TITLE OemToAnsi("Liberar CQ") PIXEL	//"Liberar CQ" Adalton
	DEFINE SBUTTON oBtn FROM 800,800 TYPE 5 ENABLE OF oDlg
	@ 010,007 TO 180,150 OF oDlg  PIXEL
	@ 022,017 SAY OemtoAnsi(STR0009)	SIZE 24,7 	OF oDlg PIXEL //"Produto"
	@ 021,045 MSGET oCodOrig VAR cCodOrig Picture FieldDic("D3_CODPROD",SD_FPICTURE,"SD3") ;
				Valid M080DPrd(cCodOrig,@cdescOrig,@cUmOrig) .And. FValProAti(cCodOrig) .And. M080DArmOrig("CQ",cDescArm,cCodOrig,@cLote) ;
				SIZE 68,09 OF oDlg PIXEL 
	
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SB1", cCodOrig, oCodOrig)
	
	@ 037,017 SAY cDescOrig				SIZE 130,6 	OF oDlg PIXEL //cDescOrig
	@ 052,017 SAY OemToAnsi(STR0010)	SIZE 52,13 	OF oDlg PIXEL //"Unid.Medida"
	@ 052,052 SAY cUmOrig  				SIZE 12,09	OF oDlg PIXEL
	@ 052,065 SAY "Lote: " 				SIZE 12,09	OF oDlg PIXEL
	@ 052,078 SAY cLote					SIZE 30,09	OF oDlg PIXEL


	@ 065,015 TO 087,139 LABEL OemToAnsi(STR0007)	OF oDlg PIXEL //"Origem"
	@ 072,040 SAY OemToAnsi(STR0011)	SIZE 35,13	OF oDlg PIXEL //"Armazem"
	@ 072,085 SAY OemToAnsi("CQ")	SIZE 35,13	OF oDlg PIXEL //"CQ"
	
//	@ 072,085 MSGET cLocOrig F3 "SAG"   SIZE 12,09 	OF oDlg PIXEL Valid !Empty(cLocOrig) .and. M080DArmOrig(cLocOrig,cDescArm).and.(cLocOrig!="CQ")
	
	@ 092,015 TO 113,139 LABEL OemToAnsi(STR0008)	OF oDlg  PIXEL	//"Destino"
	@ 098,040 SAY OemToAnsi(STR0011)	SIZE 35,13	OF oDlg PIXEL //"Armazem"
	@ 098,085 MSGET oLocDest VAR cLocDest SIZE 12,09 	OF oDlg PIXEL Valid !Empty(cLocDest) .and. M080DArmDest(cLocDest,cDescArm).and.(ValidCQ(cLocOrig,cLocDest,1)) .And. VldLocal(cLocDest)
	
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SAG", cLocDest, oLocDest)
	
	@ 119,017 SAY OemToAnsi(STR0012)	SIZE 30,16 	OF oDlg PIXEL //"Quantidade"
	@ 118,068 MSGET nQuant 	Picture FieldDic("D3_QUANT",SD_FPICTURE,"SD3") ;
	SIZE 43,09	OF oDlg PIXEL Valid !Vazio(nQuant) .And. VSaldoCQ(cCodOrig,nQuant,cLote) .And. Positivo(nQuant) .And. M080VQtdLot(cCodOrig,cLocOrig,cLote,nQuant)  
	
	@ 133,017 SAY OemToAnsi(STR0014) 	SIZE 29,7 	OF oDlg PIXEL //"Documento"
	@ 132,068 MSGET cDocto 		    	SIZE 43,09 	OF oDlg PIXEL Valid M080VlDc(cDocto)
	@ 147,017 SAY OemToAnsi(STR0013) 	SIZE 30,7 	OF oDlg PIXEL //"Dt.Emissao"
	@ 147,068 MSGET dDtValid 			SIZE 43,09 	OF oDlg PIXEL Valid ValDataEst("SD3", dDtValid, "")
	
	@ 162,017 SAY OemToAnsi("Observação:") 	SIZE 30,7 	OF oDlg PIXEL //"Observação"
	@ 162,068 MSGET cObsLib Picture FieldDic("D3_OBSTXT",SD_FPICTURE,"SD3");
	SIZE 73,09 OF oDlg PIXEL
	
	@ 185,041 BUTTON STR0026 SIZE 35 ,11  FONT oDlg:oFont ACTION (nOpcA:=1,oDlg:End()) OF oDlg PIXEL  //'OK'
	@ 185,081 BUTTON STR0027 SIZE 35 ,11  FONT oDlg:oFont ACTION (nOpcA:=0,oDlg:End()) OF oDlg PIXEL  //'Cancelar'
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	IF nOpcA == 0
		Exit
	ENDIF
	
	If Empty(cCodOrig)
		Help(2,"M080PRODVAZIO",STR0028) //"O codigo do produto não pode estar vazio."
		Loop
	ElseIf Empty(cLocOrig) .Or. Empty(cLocDest)
		Help(2,"ARMVAZIO",STR0023) //"O armazem de origem ou destino não pode estar vazio."
		Loop
	ElseIf cLocOrig == cLocDest
		Help(2,"M080IGUAL",STR0015) //"A origem da transferência näo pode ser igual ao destino."
		Loop
	ElseIf Empty(cDocto)
		Help(2,"M080DOCVazio",STR0029) //"O Código de documento não pode estar vazio."
		Loop
	ElseIf !ValDataEst("SD3", dDtValid, "")   // valida data da transferencia
		Loop
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se a Qtde estiver em branco ele deve dar uma mensagem  ³
	//³ de que este registro nao sera' gravado.                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nQuant == 0
		Help(2,"M080NAOGR",;
		STR0016)//"O campo de Quantidade Movimentada nåo foi preenchido, portanto o registro nåo foi gravado."
		Loop
	Endif
	
	a080Grava(cCodOrig,cLocOrig,nQuant,cDocto,dDtValid,cUmOrig,cDescOrig,cLocDest,cObsLib,cLote)
	Exit
	
EndDo

Return( NIL )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValidICQ  ³ Autor ³ Adalton Martins Gomes ³ Data ³03/10/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida a inclusão no campo de armazem oritem e exibe alert ³±±
±±³          ³ se o Usuario tentar Liberar CQ na rotina de inclusão       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³  ValidICQ(ExpC1,ExpC1,ExpN3)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Texto do Armazem de Origem                         ³±±
±±³          ³ ExpC2 = Texto do Armazem de Destino 					      ³±±
±±³          ³ ExpN3 = Opção de Rotina : 1-Libera CQ;2-Inclusão           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValidCQ(cLocOrig,cLocDest,nOpc)
Local lValid:=.T.
                        

Do Case
	Case nOpc = 1
		lValid:=IIF(UPPER(cLocDest)!="CQ",IIF(cLocDest==cLocOrig,.F.,.T.),.F.) // Validação de Liberação de CQ
	Case nOpc = 2	
		lValid:=IIF(UPPER(cLocOrig)!="CQ",IIF(cLocDest==cLocOrig,.F.,.T.),.F.) // Validação de Inclusão
	Case nOpc = 3
		lValid:=IIF(cLocDest==cLocOrig,.F.,.T.)
EndCase

If !lValid
	If (cLocOrig!=cLocDest)
		Help(2,"ValidCQ",STR0031,STR0032) //"Não é Possivel Liberar CQ nesta Rotina."###"Por Favor, utilize a rotina LIBERAR CQ"
	Else
		Help(2,"ValidCQ",STR0033) //"O Armazem de Origem não pode ser o de Destino"
	EndIf
EndIf
Return(lValid)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VSaldoCQ  ³ Autor ³ Adalton Martins Gomes ³ Data ³03/10/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o saldo para Liberação do CQ 						  ³±±
±±³          ³ Somente saldo positivo								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³  ValidICQ(ExpC1,ExpC1,ExpN3)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Texto do Armazem de Origem                         ³±±
±±³          ³ ExpC2 = Texto do Armazem de Destino 					      ³±±
±±³          ³ ExpN3 = Opção de Rotina : 1-Libera CQ;2-Inclusão           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VSaldoCQ(cCodPro,nQuant,cLote)
Local lValid	:=	.T.
Local _aArea	:=	Getarea()

DbSelectArea("SB2")
DbSetOrder(1)

If DbSeek(xFilial("SB2")+cCodPro+"CQ"+cLote)
   IF SB2->B2_QATU==0
	 	lValid:=.F.
	 	Help(2,"VSaldoCQ",STR0034,STR0035)
	ElseIf SB2->B2_QATU<nQuant
	 	lValid:=.F.
		Help(2,"VSaldoCQ",STR0036,STR0037+STR0038+Str(SB2->B2_QATU))
		//Alert(STR0036+chr(10)+chr(13);//"Não é Possivel Liberar CQ."
		//+STR0037+chr(10)+chr(13);//"Motivo: Saldo Insuficiente para Esta Operação."
		//+STR0038+Str(SB2->B2_QATU))//"Saldo Atual do Produto: "
   EndIf
Else
	lValid:=.F.
	Help(2,"VSaldoCQ",STR0039,STR0040)	
EndIf

RestArea(_aArea)
Return(lValid)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M080Inclui³ Autor ³ Wanderley Goncalves   ³ Data ³14/02/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de inclusao de transferencias                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M080Inclui(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M080Inclui(cAlias,nReg,nOpcx)
Local oDadosWeb	:= SmRestContent()
Local lRetWeb	:= .F. 

If Empty( oDadosWeb) .And. GetMv("MV_TRNSMLT")
	M080IncMult(cAlias,nReg,nOpcx)
Else
	lRetWeb := inclui(cAlias,nReg,nOpcx,oDadosWeb)
EndIf

Return ( lRetWeb )

//==============================================================================
Static Function inclui(cAlias,nReg,nOpcx,oDadosWeb)
Local oDlg, oBtn
Local nOpca
Local cCodOrig   := Space(TamSx3("B1_CODPROD")[1])
Local cLocOrig   := Space(TamSx3("B1_LOCAL")[1])
Local cLocDest   := Space(TamSx3("B1_LOCAL")[1])
Local cDocto     := Space(TamSx3("D3_DOC")[1])
Local cUmOrig    := "" 
Local cDescOrig  := "" 
Local cDescArm   := ""
Local nQuant     := 0
Local dDtValid   := dDataBase()
Local cObsLib    := Space(TamSx3("D3_OBSTXT")[1])	
Local lRetWeb	 :=	.F.
Private cLote    := Space(TamSx3("B2_LOTE")[1])

Default oDadosWeb := Nil 

dbSelectArea("SB2")  
dbSetOrder(1)
RegToMemory("SB2",.F.)

If Empty( oDadosWeb ) // Verifica se a transferência vem da WEB e não monta tela
	While .T.
		nOpca:=0	
		DEFINE MSDIALOG oDlg FROM  135,300 TO 530,610 TITLE OemToAnsi(STR0003) PIXEL	//"Incluir"
		DEFINE SBUTTON oBtn FROM 800,800 TYPE 5 ENABLE OF oDlg
		@ 010,007 TO 180,150 OF oDlg  PIXEL
		@ 022,017 SAY OemtoAnsi(STR0009)	SIZE 24,7 	OF oDlg PIXEL //"Produto"
		@ 021,045 MSGET oCodOrg VAR cCodOrig Picture FieldDic("D3_CODPROD",SD_FPICTURE,"SD3") ;
					Valid M080DPrd(cCodOrig,@cDescOrig,@cUmOrig) .And. FValProAti(cCodOrig) .And. FValEstNe(nQuant,cCodOrig,cLocOrig,cLote);
					SIZE 68,09 OF oDlg PIXEL 
		
		// --------------------------------------------------------------
		// Cria a consulta padrão para o objeto
		// --------------------------------------------------------------
		FstLookUp("SB1", cCodOrig, oCodOrg)
	
		@ 037,017 SAY cDescOrig				SIZE 130,6 	OF oDlg PIXEL //cDescOrig
		@ 052,017 SAY OemToAnsi(STR0010)	SIZE 52,13 	OF oDlg PIXEL //"Unid.Medida"
		@ 052,052 SAY cUmOrig  				SIZE 12,09	OF oDlg PIXEL//62
		@ 052,065 SAY "Lote: " 				SIZE 12,09	OF oDlg PIXEL
		@ 052,078 SAY cLote					SIZE 30,09	OF oDlg PIXEL
		                   
		@ 065,015 TO 087,139 LABEL OemToAnsi(STR0007)	OF oDlg PIXEL //"Origem"
		@ 072,040 SAY OemToAnsi(STR0011)	SIZE 35,13	OF oDlg PIXEL //"Armazem"
		@ 072,085 MSGET oLocOrig VAR cLocOrig SIZE 12,09 	OF oDlg PICTURE "@!" PIXEL Valid Empty(cLocOrig) .Or. (M080DArmOrig(cLocOrig,cDescArm,cCodOrig,@cLote).and.(ValidCQ(cLocOrig,cLocDest,2)) .And. FValEstNe(nQuant,cCodOrig,cLocOrig,cLote) .And. VldLocal(cLocOrig))
		
		// --------------------------------------------------------------
		// Cria a consulta padrão para o objeto
		// --------------------------------------------------------------
		FstLookUp("SAG", cLocOrig, oLocOrig)
		
		@ 092,015 TO 113,139 LABEL OemToAnsi(STR0008)	OF oDlg PIXEL //"Destino"
		@ 098,040 SAY OemToAnsi(STR0011)	SIZE 35,13	OF oDlg PIXEL //"Armazem"
		@ 098,085 MSGET oLocDest VAR cLocDest SIZE 12,09 	OF oDlg PICTURE "@!" PIXEL Valid Empty(cLocDest) .Or. (M080DArmDest(cLocDest,cDescArm).And.ValidCQ(cLocOrig,cLocDest,3) .And. VldLocal(cLocDest))
	
		// --------------------------------------------------------------
		// Cria a consulta padrão para o objeto
		// --------------------------------------------------------------
		FstLookUp("SAG", cLocDest, oLocDest)
		
		@ 119,017 SAY OemToAnsi(STR0012)	SIZE 30,16 	OF oDlg PIXEL //"Quantidade"
		@ 118,068 MSGET nQuant 	Picture FieldDic("D3_QUANT",SD_FPICTURE,"SD3");
			SIZE 43,09	OF oDlg PIXEL Valid Positivo(nQuant) .And. FValEstNe(nQuant,cCodOrig,cLocOrig,cLote).And. M080VQtdLot(cCodOrig,cLocOrig,cLote,nQuant) 
		@ 133,017 SAY OemToAnsi(STR0014) 	SIZE 29,7 	OF oDlg PIXEL //"Documento"
		@ 132,068 MSGET cDocto 		    	SIZE 43,09 	OF oDlg PICTURE "@!" PIXEL Valid M080VlDc(cDocto)
		@ 147,017 SAY OemToAnsi(STR0013) 	SIZE 30,7 	OF oDlg PIXEL //"Dt.Emissao"
		@ 147,068 MSGET dDtValid 			SIZE 43,09 	OF oDlg PIXEL Valid ValDataEst("SD3", dDtValid, "")
		
		@ 162,017 SAY OemToAnsi("Observação:") 	SIZE 30,7 	OF oDlg PIXEL //"Observação"
		@ 162,068 MSGET cObsLib Picture FieldDic("D3_OBSTXT",SD_FPICTURE,"SD3");
		SIZE 73,09 OF oDlg PIXEL
		
		@ 185,041 BUTTON STR0026 SIZE 35 ,11  FONT oDlg:oFont ACTION (nOpcA:=1,oDlg:End()) OF oDlg PIXEL  //'OK'
		@ 185,081 BUTTON STR0027 SIZE 35 ,11  FONT oDlg:oFont ACTION (nOpcA:=0,oDlg:End()) OF oDlg PIXEL  //'Cancelar'
		
		ACTIVATE MSDIALOG oDlg CENTERED

		IF nOpcA == 0
			return(nil)
		ENDIF
		
		If Empty(cCodOrig)
			Help(2,"M080PRODVAZIO",STR0028) //"O codigo do produto não pode estar vazio."
			Loop
		ElseIf Empty(cLocOrig) .Or. Empty(cLocDest)
			Help(2,"ARMVAZIO",STR0023) //"O armazem de origem ou destino não pode estar vazio."
			Loop
		ElseIf cLocOrig == cLocDest
			Help(2,"M080IGUAL",STR0015) //"A origem da transferência näo pode ser igual ao destino."
			Loop
		ElseIf Empty(cDocto)
			Help(2,"M080DOCVazio",STR0029) //"O Código de documento não pode estar vazio."
			Loop
		ElseIf !ValDataEst("SD3", dDtValid, "")   // valida data da transferencia
			Loop
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se a Qtde estiver em branco ele deve dar uma mensagem  ³
		//³ de que este registro nao sera' gravado.                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nQuant == 0
			Help(2,"M080NAOGR",;
			STR0016)//"O campo de Quantidade Movimentada nåo foi preenchido, portanto o registro nåo foi gravado."
			Loop
		Endif    
		
		If !M080VQtdLot(cCodOrig,cLocOrig,cLote,nQuant)
			Loop
		EndIf
		
		a080Grava(cCodOrig,cLocOrig,nQuant,cDocto,dDtValid,cUmOrig,cDescOrig,cLocDest,cObsLib,cLote)
		Exit
	EndDo
Else
	lRetWeb := SM3WSTransf( oDadosWeb )
EndIf

Return( lRetWeb )


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FValEstNe ³ Autor ³WILSON JORGE TEDOKON   ³ Data ³15/07/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida saldo negativo considerando empenho de OP           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FValEstNe(ExpN1,ExpC2,ExpC3,ExpC4)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Quantidade                                         ³±±
±±³          ³ ExpC2 = Codigo Produto                                     ³±±
±±³          ³ ExpC3 = Local                                              ³±±
±±³          ³ ExpC4 = Lote                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FValEstNe(nQuant,cCodOrig,cLocOrig,cLote)
Local aArea      := GetArea()
Local aAreaSB2   := SB2->( GetArea() )
Local lRet       := .T.

Default cLote    := CriaVar("SB2","B2_LOTE")
Default cCodOrig := ""
Default cLocOrig := ""
Default nQuant	 := 0

dbSelectArea("SB2")
dbSetOrder(1)

If dbSeek(xFilial("SB2")+cCodOrig+cLocOrig+cLote)
	If SB2->(!Eof()) .And. ( SB2->B2_QATU <= 0  .or. SB2->(B2_QATU-B2_SALOPS) < nQuant)
		If SmUseLote(cCodOrig) $ "L/F"
			SmHelp(2,"CTRLLOTE",STR0045,STR0046) // "Este produto possue controle de lote!" #### ""O seu saldo não pode ser negativo. Caso o saldo ainda esteja positivo, verifique se não há quantidade empenhada em Ordem de Produção.""
			lRet       := .F.
		EndIf
		
		If lRet .and. GetMv("MV_ESTNEG")=="2"    
			SmHelp(2,"ESTNEG",STR0041,STR0042)
			lRet       := .F.
		EndIf
	EndIf
EndIf

RestArea( aAreaSB2 )
RestArea( aArea )
Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M080Estorn³ Autor ³ Wanderley Goncalves   ³ Data ³ 13/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de estorno de transferencias                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M080Estorn(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M080Estorn(cAlias,nReg,nOpcx)
Local nI := 0
Local cSeqNum
Local oDlg, oBtn
Local nOpca
Local nRecno
Local nOrder
Local cCodOrig
Local cLocOrig   
Local cObsLib
Local cDocto
Local cUmOrig, cDescOrig := ""
Local nQuant := 0
Local dDtValid
Local aArea := GetArea()
Local cLote		:= ""
Local dVldLote	:= StoD("")
Local dFabrica	:= StoD("")
Local oDadosWeb	:= SmRestContent()
Local lRetWeb	:= .F.

DbSelectArea("SD3")

// Verifico se registro já teve estorno
If SD3->D3_ESTORNO == "1" // Sim
	Help(2,"M080JAEST",STR0020) //"Esta transferência já foi estornada anteriormente"
Else
	If !(SD3->D3_CF $ "RE4|DE4")
		Help(2,"M080TIPOIN",STR0022) //"Não é possível realizar a transferência, pois não é uma requisição de transferência entre armazéns."
	ElseIf FValProAti(SD3->D3_CODPROD)
		cDocto := SD3->D3_DOC

		DbSetOrder(4)
		DbSeek(xFilial("SD3")+cDocto)
	
		cCodOrig 	:= D3_CODPROD
		cLocDest	:= D3_LOCAL
		cUmOrig		:= D3_CODUM
		cDescOrig 	:= D3_DESCRI
		nQuant 		:= D3_QUANT
		dDtValid  	:= D3_EMISSAO
		cLote		:= D3_LOTE                  
		dVldLote	:= D3_DTVALID
		dFabrica	:= D3_DTFABRI 
		cObsLib		:= D3_OBSTXT
		nRecno 		:= recno()

		//esta validacao deve ficar neste local pois deve carregar a data primeiro (dDtValid)
		If ValDataEst("SD3", dDtValid, "")
			
			DbSkip()
			cLocOrig 	:= D3_LOCAL
			
			If Empty( oDadosWeb ) // Verifica se vem da interface web e não monta tela
				DEFINE MSDIALOG oDlg FROM  135,300 TO 530,610 TITLE OemToAnsi(STR0004) PIXEL	//"Estornar"
				DEFINE SBUTTON oBtn FROM 800,800 TYPE 5 ENABLE OF oDlg
					
				@ 010,007 TO 180,150 OF oDlg  PIXEL
				@ 022,017 SAY OemtoAnsi(STR0009)	SIZE 24,7 	OF oDlg PIXEL //"Produto"
				@ 021,045 MSGET cCodOrig WHEN .F. 	Picture FieldDic("D3_CODPROD",SD_FPICTURE,"SD3") ;
					Valid M080DPrd(cCodOrig,@cdescOrig,@cUmOrig) ;
					SIZE 68,09 OF oDlg PIXEL 
				@ 037,017 SAY cDescOrig				SIZE 130,6 	OF oDlg PIXEL //cDescOrig
				@ 052,017 SAY OemToAnsi(STR0010)	SIZE 52,13 	OF oDlg PIXEL //"Unid.Medida"
				@ 052,052 SAY cUmOrig  				SIZE 12,09	OF oDlg PIXEL        
				@ 052,065 SAY "Lote: " 				SIZE 12,09	OF oDlg PIXEL
				@ 052,078 SAY cLote					SIZE 30,09	OF oDlg PIXEL
					
				@ 065,015 TO 087,139 LABEL OemToAnsi(STR0007)	OF oDlg PIXEL //"Origem"
				@ 072,040 SAY OemToAnsi(STR0011)	SIZE 35,13	OF oDlg PIXEL //"Armazem"
				@ 072,085 MSGET cLocOrig WHEN .F. 	SIZE 12,09 	OF oDlg PIXEL Valid !Empty(cLocOrig).and. M080DArmOrig(cLocOrig,cDescArm,cCodOrig,@cLote) .And. VldLocal(cLocOrig)
				
				@ 092,015 TO 113,139 LABEL OemToAnsi(STR0008)	OF oDlg  PIXEL	//"Destino"
				@ 098,040 SAY OemToAnsi(STR0011)	SIZE 35,13	OF oDlg PIXEL //"Armazem"
				@ 098,085 MSGET cLocDest WHEN .F. 	SIZE 12,09 	OF oDlg PIXEL Valid !Empty(cLocDest).and. M080DArmDest(cLocDest,cDescArm) .And. VldLocal(cLocDest)
					
				@ 119,017 SAY OemToAnsi(STR0012)	SIZE 30,16 	OF oDlg PIXEL //"Quantidade"
				@ 118,068 MSGET nQuant 	WHEN .F. Picture FieldDic("D3_QUANT",SD_FPICTURE,"SD3");
					SIZE 43,09	OF oDlg PIXEL Valid Positivo(nQuant).And. M080VQtdLot(cCodOrig,cLocOrig,cLotOri,nQuant) 
				@ 133,017 SAY OemToAnsi(STR0014) 	SIZE 29,7 	OF oDlg PIXEL //"Documento"
				@ 132,068 MSGET cDocto WHEN .F. 	SIZE 43,09 	OF oDlg PIXEL Valid M080VlDc(cDocto)
				@ 147,017 SAY OemToAnsi(STR0013) 	SIZE 30,7 	OF oDlg PIXEL //"Dt.Emissao"
				@ 147,068 MSGET dDtValid WHEN .F. 	SIZE 43,09 	OF oDlg PIXEL Valid ValDataEst("SD3", dDtValid, "")
				
				@ 162,017 SAY OemToAnsi("Observação:") 	SIZE 30,7 	OF oDlg PIXEL //"Observação"
				@ 162,068 MSGET cObsLib WHEN .F.  Picture FieldDic("D3_OBSTXT",SD_FPICTURE,"SD3");
				SIZE 73,09 OF oDlg PIXEL
				
				@ 185,041 BUTTON STR0026 SIZE 35 ,11  FONT oDlg:oFont ACTION ( nOpca:=If(SM3080OK(),1,0),oDlg:End() ) OF oDlg PIXEL  //'OK'
				@ 185,081 BUTTON STR0027 SIZE 35 ,11  FONT oDlg:oFont ACTION (nOpcA:=0,oDlg:End()) OF oDlg PIXEL  //'Cancelar'
				
				ACTIVATE MSDIALOG oDlg CENTERED
			Else
				nOpca := 1
			EndIf
			
			If nOpca == 1
				
				//-----------------------------------------
				// Executa validações quando vem da WEB
				//-----------------------------------------
				If ! Empty( oDadosWeb )
					If M3080VldEst( cCodOrig, @cDescOrig, @cUmOrig, cLocOrig, @cLote, cLocDest, nQuant, dDtValid, cDocto )
						Return ( .F. )
					EndIf 
				EndIf	
				
				Begin Transaction
					// Criar Flag de Reg já Estornado no Reg Origem da Transferencia (Origem)
					DbSelectArea("SD3")
					DbSetOrder(4)
					DbSeek(xFilial("SD3")+cDocto)
					
					RecLock("SD3",.F.)					
					SD3->D3_ESTORNO	:= "1"					
					MsUnlock()
					
					// Avançar para o prox. Reg de Transferencia (Destino)
					DbSkip()     
					RecLock("SD3",.F.)					
					SD3->D3_ESTORNO	:= "1"					
					MsUnlock()

					For nI := 1 to 2
						RecLock("SD3",.T.)
						SD3->D3_CODTM	:= IIf(nI == 1,"999","499")
						SD3->D3_CODPROD	:= cCodOrig
						SD3->D3_DESCRI 	:= cDescOrig
						SD3->D3_LOCAL 	:= IIf(nI ==1, cLocOrig, cLocDest)
						SD3->D3_CODUM	:= cUmOrig
						SD3->D3_EMISSAO	:= dDtValid
						SD3->D3_QUANT	:= nQuant
						SD3->D3_DOC		:= cDocto
						SD3->D3_ESTORNO	:= "1"
						SD3->D3_NUMSEQ	:= IIf(nI == 1,cSeqNum,(cSeqNum:=ProxNum()))
						SD3->D3_CF		:= IIf(nI == 1, "RE4", "DE4")
						SD3->D3_FILIAL	:= xFilial("SD3")
						SD3->D3_OBSTXT 	:= cObsLib
						SD3->D3_LOTE	:= cLote
						SD3->D3_DTVALID	:= dVldLote
						SD3->D3_DTFABRI	:= dFabrica
						MsUnlock()
					Next nI
					
					DbSetOrder(nOrder)
					dbGoto(nRecno)
				
					AtuSb2(cCodOrig,cLocOrig,nQuant,"-",cLote,dVldLote,dFabrica)  // Estorna do armazem Origem
					AtuSb2(cCodOrig,cLocDest,nQuant,"+",cLote,dVldLote,dFabrica)  // Estorna do armazem Destino
					
					//---------------------------------
					// Tratamento para retorno da WEB
					//---------------------------------
					If Empty( oDadosWeb ) 
						Help(2,"M080Estorn",STR0021) //"Estorno de transferência realizada com sucesso!"
					Else
						lRetWeb := .T.
						SmRestResponse('{"message" : "Estorno de transferência efetuado com sucesso!"}', .T.)
					EndIf	
				End Transaction
			EndIf
		EndIf
	Endif	
EndIf

RestArea( aArea )

Return( lRetWeb )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³SM3080OK  ³ Autor ³Wanderley Goncalves    ³ Data ³ 04/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Confirmacao antes de executar o estorno.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M080                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function SM3080OK()
Return MsgYesNo(STR0017,STR0018) //"Confirma o estorno da transferˆncia?"###"Aten‡„o"


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A080Grava     ³ Wanderley goncalves Junior³ Data ³ 13/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processamento da inclusao                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC01: Codigo do Produto                                   ³±±
±±³          ³ExpC02: Codigo do Armazem Origem                            ³±±
±±³          ³ExpC03: Quantidade                                          ³±±
±±³          ³ExpC04: Codigo do Documento                                 ³±±
±±³          ³ExpC05: Data de Emissao                                     ³±±
±±³          ³ExpC06: Codigo da unidade de medida                         ³±±
±±³          ³ExpC07: Descricao do Produto                                ³±±
±±³          ³ExpC08: Codigo do Armazem Destino                           ³±±
±±³          ³ExpC09: Codigo do Lote                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M080                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A080Grava(cCodOrig,cLocOrig,nQuant,cDocto,dDtValid,cUmOrig,cDescOrig,cLocDest,cObsLib,cLote)

Local nI := 0
Local cSeqNum
Local aArea     := GetArea()
Local aAreaSB1  := SB1->(GetArea())
Local dValidade := StoD("")
Local dFabrica	:= StoD("")

Default cLote := CriaVar("SB2","B2_LOTE")

If !Empty(cLote)
	dValidade := SmDataLot({"",cCodOrig,cLote,cLocOrig})
	dFabrica  := SmDataLot({"",cCodOrig,cLote,cLocOrig},2)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ GERA MOV. INTERNOS ATRAVES DO SD3                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Begin Transaction

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+cCodOrig)

For nI := 1 to 2
	RecLock("SD3",.T.)
	Replace D3_CODTM 		With If(nI == 1,"999","499"),;
			D3_CODPROD 		With cCodOrig,;
			D3_DESCRI 		With cDescOrig,;
			D3_LOCAL 		With If(nI ==1, cLocOrig, cLocDest),;
			D3_CODUM		With cUmOrig,;
			D3_EMISSAO 		With dDtValid,;
			D3_QUANT 		With nQuant,;
			D3_DOC 			With cDocto,;
			D3_ESTORNO 		With "2",;
			SD3->D3_NUMSEQ	With If(nI == 1,(cSeqNum:=ProxNum()),cSeqNum) ,;
			D3_CF			With If(nI == 1, "RE4", "DE4")
			SD3->D3_FILIAL := xFilial("SD3")
			SD3->D3_OBSTXT := cObsLib
			SD3->D3_LOTE	:= cLote
			SD3->D3_DTVALID	:= dValidade 
			SD3->D3_DTFABRI	:= dFabrica
	MsUnlock()
Next nI

AtuSb2(cCodOrig,cLocOrig,nQuant,"-",cLote,dValidade,dFabrica) // Retira do armazem Origem
AtuSb2(cCodOrig,cLocDest,nQuant,"+",cLote,dValidade,dFabrica) // Soma do armazem destino

End Transaction

restArea( aAreaSB1 )
restArea( aArea )

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M080DPrd      ³ Wanderley goncalves Junior³ Data ³ 14/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida produto e retorna descricao do Produto              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC01: Codigo do Produto                                   ³±±
±±³Retorno   ³ExpC02: Retorno da descricao do produto                     ³±±
±±³          ³ExpC03: Retorno do codigo da unidade de medida              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M080                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M080DPrd(cCodOrig,cdescOrig,cUmOrig)

Local lReturn 	:= .T.
Local aArea 	:= getArea()

If ! Empty( cCodOrig )

	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+cCodOrig)
	If !eof()
		cDescOrig := B1_DESCRI
		cUmOrig := B1_CODUM
	Else
		lReturn := .F.
	EndIf

EndIf

restArea(aArea)

Return( lReturn )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M080VlDc      ³ Wanderley goncalves Junior³ Data ³ 15/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se documento já existe				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC01: Codigo do Documento                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M080                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M080VlDc(cDocto)

Local nRecno
Local nOrder
Local lRet       := .T.
Local aArea      := getArea()

If ! Empty( cDocto )

	DbSelectArea("SD3")
	nRecno := recno()
	nOrder := IndexOrd()
	
	DbSetOrder(4)
	If DbSeek(xFilial("SD3")+cDocto)
		Help(2,"M080VlDc",;
		STR0019) //"Código de documento já cadastrado. Não pode ser reutilizado."
		lRet := .F.
	EndIf
	
	DbSetorder(nOrder)
	DbGoto(nRecno)

Endif

restArea(aArea)

Return( lRet )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M080DArmOrig      ³Fabio Alves Silva      ³ Data ³ 11/04/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Armazém  de Origem					             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC01: Codigo do Armazém                                   ³±±
±±³Retorno   ³ExpC02: descricao do Armazém                                ³±±
±±³          ³             												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M080                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M080DArmOrig(cLocOrig,cDescArm,cProduto,cLote)

Local lReturn 	:= .T.
Local aArea 	:= getArea()

Default cProduto := ""
Default cLote	 := CriaVar("SB2","B2_LOTE")

If ! Empty( cLocOrig )

	dbSelectArea("SAG")
	dbSetOrder(1)
	dbSeek(xFilial("SAG")+cLocOrig)
  	If !eof()
		cDescArm := AG_DESCRI
	Else
		Help(2,'REGNOIS',STR0043,STR0044) //"Não existe registro relacionado a este  código."###"Informe um código que exista no cadastro ou efetue a implantação no programa de manutenção do cadastro."
		lReturn := .F.
	EndIf

EndIf           

If lReturn .And. !Empty(cProduto) .And. SmUseLote(cProduto) $ "L/F" 
		cLote := SmBrwLote(cProduto,cLocOrig,cLote,"SD3")
		If ValType(cLote) == "A"
			cLote := cLote[4]
		Else
			cLote := ""
			lReturn := .F.
		EndIf
EndIf

restArea(aArea)

Return( lReturn )    


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M080DArmDest      ³Fabio Alves Silva      ³ Data ³ 11/04/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Armazém  de Destino					             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC01: Codigo do Armazém                                   ³±±
±±³Retorno   ³ExpC02: descricao do Armazém                                ³±±
±±³          ³             												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M080                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M080DArmDest(cLocDest,cDescArm)

Local lReturn 	:= .T.
Local aArea 	:= getArea()

If ! Empty( cLocDest )

	dbSelectArea("SAG")
	dbSetOrder(1)
	dbSeek(xFilial("SAG")+cLocDest)
  	If !eof()
		cDescArm := AG_DESCRI
	Else
		Help(2,'REGNOIS',STR0043,STR0044) //"Não existe registro relacionado a este  código."###"Informe um código que exista no cadastro ou efetue a implantação no programa de manutenção do cadastro."
		lReturn := .F.
	EndIf

EndIf

restArea(aArea)

Return( lReturn )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M080VQtdLot      ³Rafael O. de Almeida    ³ Data ³ 20/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Quantidade do lote                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC01: Produto 			                                  ³±±
±±³          ³ExpC02: Local 			                                  ³±±
±±³          ³ExpC03: Lote  			                                  ³±±
±±³          ³ExpN01: Quantidade		                                  ³±±
±±³          ³             												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M080                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M080VQtdLot(cProduto,cLocal,cLote,nQuant)

Local aAreaOld 		:= GetArea()

Default cProduto	:= CriaVar("SB2","B2_CODPROD")
Default cLocal		:= CriaVar("SB2","B2_LOCAL")
Default cLote		:= CriaVar("SB2","B2_LOTE")
Default nQuant		:= 0             
                                                                
If SmUseLote(cProduto) <> "L" .Or. nQuant == 0
	RestArea(aAreaOld)
	Return .T.
EndIf

If Empty(cProduto) 
	Help(2,"QTDLOTE","O código do produto está vazio!","Preencha o código do produto!")
	RestArea(aAreaOld)
	Return .F.
EndIf         

If Empty(cLocal)
	Help(2,"QTDLOTE","O código do armazém está vazio!","Preencha o código do armazém!")
	RestArea(aAreaOld)
	Return .F.
EndIf                                                      

If Empty(cLote)
	Help(2,"QTDLOTE","Você não escolheu um lote para a tranferência!","Retorne ao campo de armazém de origem pressione enter e escolha um lote!")
	RestArea(aAreaOld)
	Return .F.
EndIf                          

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adequação das variáveis para não desposicionar no dbSeek  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cProduto 	:= cProduto+Space(Len(cProduto)-Len(CriaVar("SB2","B2_CODPROD")))
cLocal 		:= cLocal+Space(Len(cLocal)-Len(CriaVar("SB2","B2_LOCAL")))
cLote 		:= cLote+Space(Len(cLocal)-Len(CriaVar("SB2","B2_LOTE")))

dbSelectArea("SB2")
dbSetOrder(1)
dbSeek(xFilial("SB2")+cProduto+cLocal+cLote)
If SB2->(!Eof()) .And. SB2->B2_QATU < nQuant
	Help(2,"QTDLOTE","Este produto possui controle de lote. Você está tentando transferir uma quantidade maior que a quantidade existente no armazém escolhido.",;
					"Quantidade no armazém "+cLocal+" é "+AllTrim(Str(SB2->B2_QATU)))
	RestArea(aAreaOld)
	Return .F.
	
EndIf

RestArea(aAreaOld)

Return .T.

/*/{Protheus.doc} M080IncMult
Inclusão de multiplas transferencias de estoque simultaneos

@return Return
@author paulo.barbosa
@since 26/10/2015
@version 1.0
/*/
Function M080IncMult(cAlias,nReg,nOpcx)
Local oDlg, oDlgArm
Local lContinua  := .F.
Local aSize      := {}
Local aPosGet    := {}
Local aLenGet    := {}
Local aAlter     := {}
Local aProd      := {"", ""}
Local lConfirm   := .F.
Local cError     := ""
Local cLog       := ""
Local nX         := 0
Local aCols      := {}

Private cLocDest   := Space(TamSx3("B1_LOCAL")[1])
Private cLocOrig   := Space(TamSx3("B1_LOCAL")[1])
Private aHeader   := {}

	DEFINE MSDIALOG oDlgArm FROM  0,0 TO 195,310 TITLE OemToAnsi(STR0005) PIXEL
	
	@ 010,007 TO 80,150 OF oDlgArm  PIXEL
	@ 013,017 SAY OemtoAnsi(STR0065)	SIZE 105,65 	OF oDlg PIXEL //"Produto"
	@ 032,015 TO 053,139 LABEL OemToAnsi(STR0007)	OF oDlgArm PIXEL //"Origem"
	@ 038,040 SAY OemToAnsi(STR0011)	SIZE 35,13	OF oDlgArm PIXEL //"Armazem"
	@ 038,085 MSGET oLocOrig VAR cLocOrig SIZE 12,09 	OF oDlgArm PIXEL Valid ValLocPad(cLocOrig, cLocDest, .T.)
	
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------	
	FstLookUp("SAG", cLocOrig, oLocOrig)
	
	@ 055,015 TO 076,139 LABEL OemToAnsi(STR0008)	OF oDlgArm  PIXEL	//"Destino"
	@ 061,040 SAY OemToAnsi(STR0011)	SIZE 35,13	OF oDlgArm PIXEL //"Armazem"
	@ 061,085 MSGET oLocDest VAR cLocDest SIZE 12,09 	OF oDlgArm PIXEL Valid ValLocPad(cLocOrig, cLocDest, .F.)
	
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SAG", cLocDest, oLocDest)
	
	@ 085,115 BUTTON STR0026 SIZE 35 ,11 FONT oDlgArm:oFont ACTION (lContinua := .T., oDlgArm:End()) OF oDlgArm PIXEL  //'OK'
	
	ACTIVATE MSDIALOG oDlgArm CENTERED
	
	If lContinua
		aAlter :=  {"D3_CODPROD", "D3_LOCAL", "D3_LOCDEST", "D3_QUANT", "D3_LOTE", "D3_OBSTXT"}
	
		aadd(aHeader,{STR0009, "D3_CODPROD" , "@!"                 , Len( SD3->D3_CODPROD ), 0, "M080Prod(oGetDados, aHeader, cLocDest, cLocOrig)", " ", "C", "SB1", " ", " ", " ", " ", .F., " ", {} })
		aadd(aHeader,{STR0057, "D3_DESCRI"  , "@!"                 , 15                    , 0, ""                                                , " ", "C", "   ", " ", " ", " ", " ", .T., " ", {} })
		aadd(aHeader,{STR0063, "D3_LOCAL"   , "@!"                 , Len( SD3->D3_LOCAL )  , 0, "M080Local(oGetDados, aHeader, .T.)"              , " ", "C", "SAG", " ", " ", " ", " ", .F., " ", {} })
		aadd(aHeader,{STR0058, "D3_QUANTOR" , "@E 99,999,999.99999", 14                    , 0, ""                                                , " ", "N", "   ", " ", " ", " ", " ", .F., " ", {} })
		aadd(aHeader,{STR0064, "D3_LOCDEST" , "@!"                 , Len( SD3->D3_LOCAL )  , 0, "M080Local(oGetDados, aHeader, .F.)"              , " ", "C", "SAG", " ", " ", " ", " ", .F., " ", {} })
		aadd(aHeader,{STR0012, "D3_QUANT"   , "@E 99,999,999.99999", 14                    , 0, "M080Quant(oGetDados, aHeader)"                   , " ", "N", "   ", " ", " ", " ", " ", .F., " ", {} })
		aadd(aHeader,{STR0059, "D3_LOTE"    , "@!"                 , Len( SD3->D3_LOTE )   , 0, "M080Lote(oGetDados, aHeader)"                    , " ", "C", "LOT", " ", " ", " ", " ", .F., " ", {} })
		aadd(aHeader,{STR0060, "D3_DTFABRI" , "@!   /  /  "        , 8                     , 0, ""                                                , " ", "C", "   ", " ", " ", " ", " ", .F., " ", {} })
		aadd(aHeader,{STR0061, "D3_DTVALID" , "@!   /  /  "        , 8                     , 0, ""                                                , " ", "C", "   ", " ", " ", " ", " ", .F., " ", {} })
		aadd(aHeader,{STR0062, "D3_OBSTXT"  , "@!"                 , 30                    , 0, ""                                                , " ", "C", "   ", " ", " ", " ", " ", .F., " ", {} })
	
		aSize := MsAdvSize(,.F.)
		aPosGet := MsObjGetPos(aSize[6],842,{{600},{13,290}})
		aLenGet := MsObjGetPos(aSize[5],1266,{{1200},{3,597}})
	
		DEFINE MSDIALOG oDlg FROM  0,0 TO aPosGet[1][1],aLenGet[1][1] TITLE OemToAnsi(STR0005) PIXEL
	
		oGetDados := MsGetDados():New(aPosGet[2][1],aLenGet[2][1],aPosGet[2][2],aLenGet[2][2],aHeader,3,aAlter,,"M080LinOk(oGetDados, aHeader)",,,,,,,,,,)
	
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| IIF(M080Tudok(oGetDados, aHeader, @cError), (lConfirm := .T., oDlg:End()),.F.)},{||oDlg:End()})
	
		aCols := oGetDados:aCols
		
		If lConfirm
			For nX := 1 to Len(aCols)
				If !(aCols[nX][Len(aCols[nX])])
					A080Grava(aCols[nX][1],aCols[nX][3],aCols[nX][6],ProxDocto(),Date(),Posicione("SB1",1,aCols[nX][1],"B1_CODUM"),aCols[nX][2],aCols[nX][5],aCols[nX][10],aCols[nX][7])
					If !Empty(cLog)
						cLog += aCols[nX][1] + Space(1) + Transform(aCols[nX][6], "@E 999,999,999.99999") + Space(1) + PadL(aCols[nX][3], 12) + Space(1) + PadL(aCols[nX][5], 13) + Space(2) + aCols[nX][7] + CRLF
					Else
						cLog := "Os seguintes produtos foram transferidos com sucesso:" + CRLF
						cLog += "Produto:              Quantidade: Arm. Origem: Arm. Destino:  Lote:" + CRLF
						cLog += aCols[nX][1] + Space(1) + Transform(aCols[nX][6], "@E 999,999,999.99999") + Space(1) + PadL(aCols[nX][3], 12) + Space(1) + PadL(aCols[nX][5], 13) + Space(2) + aCols[nX][7] + CRLF
					EndIf
				EndIf
			Next nX
		EndIf 
		
		If !empty(cError)
			cLog += CRLF + STR0054 + CRLF + cError
		EndIf
		
		If !empty(cLog)
			VisLog(STR0005, cLog)
		EndIf
	EndIf
Return

/*/{Protheus.doc} M080Prod
Faz as validações necessárias ao alterar o produto

@return Return
@author paulo.barbosa
@since 26/10/2015
@version 1.0
/*/
Function M080Prod(oGetDados, aHeader, cLocDest, cLocOrig)
Local lRet       := .T.
Local nAt        := oGetDados:nAt
Local nPosDesc   := GetPosHead("D3_DESCRI", aHeader)
Local nPosLocal  := GetPosHead("D3_LOCAL", aHeader)
Local nPosQtdOri := GetPosHead("D3_QUANTOR", aHeader)
Local nPosLocDes := GetPosHead("D3_LOCDEST", aHeader)
Local nPosQtd    := GetPosHead("D3_QUANT", aHeader)
Local nPosLote   := GetPosHead("D3_LOTE", aHeader)
Local nPosDtFabr := GetPosHead("D3_DTFABRI", aHeader)
Local nPosDtVal  := GetPosHead("D3_DTVALID", aHeader)
Local nPosObs    := GetPosHead("D3_OBSTXT", aHeader)
Local aAreaSB2   := SB2->( GetArea() )

lRet := RetCodProd(M->D3_CODPROD,"M->D3_CODPROD") .And. FValProAti(M->D3_CODPROD, .T.)

If lRet
	oGetDados:aCols[nAt][nPosDesc] := POSICIONE("SB1",1,M->D3_CODPROD,"B1_DESCRI")
	oGetDados:aCols[nAt][nPosLocal] := IIF(Empty(cLocOrig), POSICIONE("SB1",1,M->D3_CODPROD,"B1_LOCAL"), cLocOrig)
	oGetDados:aCols[nAt][nPosLocDes] := cLocDest
	oGetDados:aCols[nAt][nPosQtd] := 0
	If POSICIONE("SB1",1,M->D3_CODPROD,"B1_RASTRO") == "L"
		oGetDados:aCols[nAt][nPosLote] := SMTrigLote("SD3", "LOTE", M->D3_CODPROD, oGetDados:aCols[nAt][nPosLocal])
		oGetDados:aCols[nAt][nPosDtFabr] := SMTrigLote("SD3", "FABRICA", M->D3_CODPROD, oGetDados:aCols[nAt][nPosLocal])
		oGetDados:aCols[nAt][nPosDtVal] := SMTrigLote("SD3", "VALIDADE", M->D3_CODPROD, oGetDados:aCols[nAt][nPosLocal])
	Else
		oGetDados:aCols[nAt][nPosLote] := ""
		oGetDados:aCols[nAt][nPosDtFabr] := "  /  /  "
		oGetDados:aCols[nAt][nPosDtVal] := "  /  /  "
	EndIf
	oGetDados:aCols[nAt][nPosObs] := space(512)
	DbSelectArea("SB2")
	DbSetOrder(1)
	If DbSeek(xFilial("SB2")+M->D3_CODPROD+oGetDados:aCols[nAt][nPosLocal]+oGetDados:aCols[nAt][nPosLote])
		oGetDados:aCols[nAt][nPosQtdOri] := B2_QATU
	Else
		oGetDados:aCols[nAt][nPosQtdOri] := 0
	EndIf
EndIf

RestArea(aAreaSB2)
Return lRet

/*/{Protheus.doc} M080Local
Faz as validações necessárias ao alterar o armazém

@return Return
@author paulo.barbosa
@since 26/10/2015
@version 1.0
/*/
Function M080Local(oGetDados, aHeader, lOri)
Local lRet       := .T.
Local nAt        := oGetDados:nAt
Local nPosCod    := GetPosHead("D3_CODPROD", aHeader)
Local nPosQtdOri := GetPosHead("D3_QUANTOR", aHeader)
Local nPosLote   := GetPosHead("D3_LOTE", aHeader)
Local nPosLocal  := GetPosHead("D3_LOCAL", aHeader)
Local nPosLocDes := GetPosHead("D3_LOCDEST", aHeader)
Local aAreas     := GetAreas({"SAG","SB2"})
Local cLocal     := IF(lOri == .T., M->D3_LOCAL, M->D3_LOCDEST)

If cLocal != "CQ"
	DbSelectArea("SAG")
	DbSetOrder(1)
	if	!DbSeek(xFilial("SAG") + (cLocal))
		SmHelp(2, 'REGNOIS', STR0043, STR0044) //"Não existe registro relacionado a este  código."###"Informe um código que exista no cadastro ou efetue a implantação no programa de manutenção do cadastro."
		lRet := .F.
	EndIf
	If lRet
		lRet := VldLocal(cLocal)
	EndIf
	If lRet .And. lOri
		DbSelectArea("SB2")
		DbSetOrder(1)
		If DbSeek(xFilial("SB2")+oGetDados:aCols[nAt][nPosCod]+cLocal+oGetDados:aCols[nAt][nPosLote])
			oGetDados:aCols[nAt][nPosQtdOri] := B2_QATU
		Else
			oGetDados:aCols[nAt][nPosQtdOri] := 0
		EndIf
	EndIf
Else
	SmHelp(2, 'CQ', STR0031, STR0032) //"Não é Possivel Liberar CQ nesta Rotina."###"Por Favor, utilize a rotina LIBERAR CQ"
	lRet := .F.
EndIf

RestAreas(aAreas)
Return lRet

/*/{Protheus.doc} M080Quant
Faz as validações necessárias ao alterar a quantidade a ser transferida.

@return Return
@author paulo.barbosa
@since 26/10/2015
@version 1.0
/*/
Function M080Quant(oGetDados, aHeader)
Local lRet := .T.
Local nPosQtdOri := GetPosHead("D3_QUANTOR", aHeader)

If M->D3_QUANT < 0
	M->D3_QUANT := 0
EndIf

If M->D3_QUANT > oGetDados:aCols[oGetDados:nAt][nPosQtdOri]
	SmHelp(2, 'ESTOQUE', STR0050, STR0051) //"Quantidade para transferência maior que quantidade atual em estoque."###"Informe uma quantidade menor ou igual a quantidade em estoque."
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} M080Lote
Faz as validações necessárias ao alterar o lote

@return Return
@author paulo.barbosa
@since 26/10/2015
@version 1.0
/*/
Function M080Lote(oGetDados, aHeader)
Local lRet       := .T.
Local nAt        := oGetDados:nAt
Local nPosCod    := GetPosHead("D3_CODPROD", aHeader)
Local nPosDtFabr := GetPosHead("D3_DTFABRI", aHeader)
Local nPosDtVal  := GetPosHead("D3_DTVALID", aHeader)
Local nPosQtdOri := GetPosHead("D3_QUANTOR", aHeader)
Local nPosQtd    := GetPosHead("D3_QUANT", aHeader)
Local nPosLocal  := GetPosHead("D3_LOCAL", aHeader)
local cCodProd   := oGetDados:aCols[oGetDados:nAt][nPosCod]
Local aAreasSB   := GetAreas({"SB1","SB2"})

If POSICIONE("SB1",1,cCodProd,"B1_RASTRO") == "L"
	DbSelectArea("SB2")
	DbSetOrder(1)
	If DbSeek(xFilial("SB2")+cCodProd+oGetDados:aCols[nAt][nPosLocal]+M->D3_LOTE)
		oGetDados:aCols[nAt][nPosDtFabr] := B2_DTFABRI
		oGetDados:aCols[nAt][nPosDtVal] := B2_DTVALID
		oGetDados:aCols[nAt][nPosQtdOri] := B2_QATU
		oGetDados:aCols[nAt][nPosQtd] := 0
		
	Else
		SmHelp(2, 'ESTOQUE', STR0052, STR0053) //"Não existe registro de movimentação desse lote neste armazem para o produto selecionado."###"Corrija o lote selecionado."
		lRet := .F.
	EndIf
EndIf

RestAreas(aAreasSB)

Return lRet

/*/{Protheus.doc} M080LinOk
Valida a linha incluida antes de passar para a próxima ou confirmar o processo

@return Return
@author paulo.barbosa
@since 26/10/2015
@version 1.0
/*/
Function M080LinOk(oGetDados, aHeader)
Local nPosProd   := GetPosHead("D3_CODPROD", aHeader)
Local nPosLocal  := GetPosHead("D3_LOCAL", aHeader)
Local nPosLocDes := GetPosHead("D3_LOCDEST", aHeader)
Local nPosLote   := GetPosHead("D3_LOTE", aHeader)
Local nX         := 0
Local lRet       := .T.
Local aCols      := oGetDados:aCols
Local nAt        := oGetDados:nAt
Local lDeleted   := aCols[nAt][len(aCols[nAt])]

If !lDeleted
	If empty(aCols[nAt][nPosProd])
		lRet := .F.
	EndIf
EndIf

If lRet .And. !lDeleted
	If Empty(alltrim(oGetDados:aCols[nAt][nPosLocDest])) .Or. Empty(alltrim(oGetDados:aCols[nAt][nPosLocal]))
		Help(2,"M080LinOk",STR0023,STR0065) //"O armazem de origem ou destino não pode estar vazio."###"Informe os armazéns de origem e destino que serão utilizados como padrão:"
		lRet := .F.
	EndIf
	If oGetDados:aCols[nAt][nPosLocDest] == oGetDados:aCols[nAt][nPosLocal]
		SmHelp(2, 'ARMAZEM', STR0033, STR0049) //"O Armazem de Origem não pode ser o de Destino"###"Altere o armazem selecionado."
		lRet := .F.
	EndIf
	For nX:=1 To Len(oGetDados:aCols)
		If nX <> nAt
			If (aCols[nAt][nPosProd]+aCols[nAt][nPosLocal]+aCols[nAt][nPosLote]) == ;
			   (aCols[nX][nPosProd]+aCols[nX][nPosLocal]+aCols[nX][nPosLote]) .And. ;
			   !(aCols[nX][len(aCols[nX])])
				SmHelp(2, 'JAEXISTE', STR0047, STR0048) //"Já existe registro com mesmo produto, armazém e lote."###"Altere uma dessas informações ou exclua o registro."
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next nX	
EndIf

Return lRet

/*/{Protheus.doc} GetPosHead
Recebe o nome do campo e retorna sua posição no header

@return Return, Numerico, Posição do campo no array aHeader
@author paulo.barbosa
@since 26/10/2015
@version 1.0
/*/
Static Function GetPosHead(cCampo, aHeader)
Return ASCAN(aHeader,{|x|x[2] == cCampo})

Function M080Tudok(oGetDados, aHeader, cError)
Local lRet       := .T.
Local aCols      := oGetDados:aCols
Local nPosLocDes := GetPosHead("D3_LOCDEST", aHeader)
Local nPosProd   := GetPosHead("D3_CODPROD", aHeader)
Local nPosQtd    := GetPosHead("D3_QUANT", aHeader)
Local nX         := 0

//Ao confirmar, valida a linha atual para verificar se há algum problema
lRet := M080LinOk(oGetDados, aHeader)

If lRet
	For nX := 1 to Len(aCols)
		If !(aCols[nX][Len(aCols[nX])])
			If Empty(aCols[nX][nPosProd])
				aCols[nX][Len(aCols[nX])] := .T.
				Loop
			Elseif Empty(aCols[nX][nPosLocDes])
				cError += AllTrim(aCols[nX][nPosProd]) + STR0055 + CRLF
				aCols[nX][Len(aCols[nX])] := .T.
				Loop
			Elseif Empty(aCols[nX][nPosQtd])
				cError += AllTrim(aCols[nX][nPosProd]) + STR0056 + CRLF
				aCols[nX][Len(aCols[nX])] := .T.
				Loop
			EndIf
		EndIf
	Next nX
EndIf

Return lRet

/*/{Protheus.doc} ProxDocto
Gera o número sequencial ainda não utilizado para preencher o campo SD3->D3_DOC, baseado no parâmetro MV_TRNDOC

@return Return, String, Número sequencial ainda não utilizado na D3_DOC, em forma de string
@author paulo.barbosa
@since 26/10/2015
@version 1.0
/*/
Static Function ProxDocto()
Local cRet      := padl(SubStr(GetMv("MV_TRNDOC"), 1, 6),6,"0")
Local aAreaD3   := SD3->(GetArea())

DbSelectArea("SD3")
DbSetOrder(4)
While DbSeek(xFilial("SD3")+cRet)
	cRet := soma1(cRet)
EndDo

PutMv("MV_TRNDOC", soma1(cRet))

RestArea(aAreaD3)
Return cRet

/*/{Protheus.doc} ValLocPad
Valida armazéns que serão usados como padrão.

@param cLocOrig, String, Armazem de origem
@param cLocDest, String, Armazem de destino
@Param lOri, boolean, .T. se estiver validando o armazem de origem, .F. se estiver validando armazem destino

@return Return
@author paulo.barbosa
@since 27/10/2015
@version 1.0
/*/
Static Function ValLocPad(cLocOrig, cLocDest, lOri)
Local lRet       := .T.
Local aAreaSAG   := SAG->(getArea())

If Upper(cLocOrig) == "CQ" .Or. Upper(cLocDest) == "CQ"
	Help(2,"ValLocPad",STR0031,STR0032) //"Não é Possivel Liberar CQ nesta Rotina."//"Por Favor, utilize a rotina LIBERAR CQ"
	lRet := .F.
EndIf

If lOri .And. lRet
	If !Empty(cLocOrig)
		dbSelectArea("SAG")
		dbSetOrder(1)
		If !dbSeek(xFilial("SAG")+cLocOrig)
			Help(2,'REGNOIS',STR0043,STR0044) //"Não existe registro relacionado a este  código."###"Informe um código que exista no cadastro ou efetue a implantação no programa de manutenção do cadastro."
			lRet := .F.
		EndIf 
	
		If lRet
			lRet := VldLocal(cLocOrig)
		EndIf
	EndIf
ElseIf lRet
	If !Empty(cLocDest)
		dbSelectArea("SAG")
		dbSetOrder(1)
		If !dbSeek(xFilial("SAG")+cLocDest)
			Help(2,'REGNOIS',STR0043,STR0044) //"Não existe registro relacionado a este  código."###"Informe um código que exista no cadastro ou efetue a implantação no programa de manutenção do cadastro."
			lRet := .F.
		EndIf
	
		If lRet
			lRet := VldLocal(cLocDest)
		EndIf
	EndIf
EndIf

If lRet
	If !Empty(cLocDest) .And. !Empty(cLocOrig)
		If cLocDest == cLocOrig
			SmHelp(2, 'ARMAZEM', STR0033, STR0049) //"O Armazem de Origem não pode ser o de Destino"###"Altere o armazem selecionado."
			lRet := .F.
		EndIf
	EndIf
EndIf
restArea(aAreaSAG)
Return lRet

//==============================================================================
Static Function SM3WSTransf( oDadosWeb )	

Local lTransWeb := .F.

Local cCodOrig	:= ""
Local cLocOrig	:= ""
Local cLocDest	:= ""
Local cDocto	:= ""
Local cUmOrig	:= "" 
Local cDescOrig	:= "" 
Local cDescArm	:= "" 
Local nQuant	:= 0
Local dDtValid	:= Nil
Local cObsLib	:= ""

Default oDadosWeb := Nil
Default cLote	  := Space(TamSx3("B2_LOTE")[1])

If ! Empty( oDadosWeb ) 
	cCodOrig := PadR( oDadosWeb[#"productCode"] , TamSx3("B1_CODPROD")[1] )
	cLocOrig := PadR( oDadosWeb[#"warehouseOfOrigin"] , TamSx3("B1_LOCAL")[1] )
	cLocDest := PadR( oDadosWeb[#"warehouseOfDestiny"] , TamSx3("B1_LOCAL")[1] )
	cDocto   := PadR( oDadosWeb[#"document"] , TamSx3("D3_DOC")[1] )
	nQuant	 := oDadosWeb[#"quantity"]
	cObsLib	 := PadR( oDadosWeb[#"note"] , TamSx3("D3_OBSTXT")[1] )
	dDtValid := oDadosWeb[#"emissionDate"]
	
	If Empty( dDtValid )
		dDtValid := dDataBase
	ElseIf ValType( dDtValid ) == "C"
		dDtValid := StoD( dDtValid )
	EndIf
	
	If Empty(cCodOrig)
		Help(2,"M080PRODVAZIO",STR0028) //"O codigo do produto não pode estar vazio."
		Return ( .F. )
	ElseIf ! ExistCpo("SB1",cCodOrig)
		Help(2,"SM3WSTransf","Código do produto inválido") 
		Return ( .F. )
	ElseIf Empty(cLocOrig) .Or. Empty(cLocDest)
		Help(2,"ARMVAZIO",STR0023) //"O armazem de origem ou destino não pode estar vazio."
		Return ( .F. )
	ElseIf cLocOrig == cLocDest
		Help(2,"M080IGUAL",STR0015) //"A origem da transferência näo pode ser igual ao destino."
		Return ( .F. )
	ElseIf Empty(cDocto)
		Help(2,"M080DOCVazio",STR0029) //"O Código de documento não pode estar vazio."
		Return ( .F. )
	ElseIf !ValDataEst("SD3", dDtValid, "")   // valida data da transferencia
		Return .F.
	EndIf
	
	//--------------------------
	// Valida Liberação de CQ
	//--------------------------
	If cLocOrig == "CQ"
		lTransWeb := M3080VldCQ(cCodOrig,@cDescOrig,@cUmOrig,cLocOrig,cDescArm,@cLote,cLocDest,nQuant,dDtValid,cDocto)
	Else	
		//------------------------------------------------
		// Validações de Tranferência
		//------------------------------------------------
		lTransWeb := M080DPrd(cCodOrig,@cDescOrig,@cUmOrig) .And. ;
					FValProAti(cCodOrig) .And. FValEstNe(nQuant,cCodOrig,cLocOrig,cLote)
		
		//-----------------------------------------------
		// Valida Aramazem de origem
		//-----------------------------------------------
		If lTransWeb
			lTransWeb := Empty(cLocOrig) .Or. ( M080DArmOrig(cLocOrig,cDescArm,cCodOrig,@cLote) .And. ( ValidCQ(cLocOrig,cLocDest,2) ) .And. FValEstNe(nQuant,cCodOrig,cLocOrig,cLote) .And. VldLocal(cLocOrig) )
		EndIf
		
		//-----------------------------------------------
		// Valida Aramazem de destino
		//-----------------------------------------------
		If lTransWeb
			lTransWeb := Empty(cLocDest) .Or. ( M080DArmDest(cLocDest,cDescArm) .And. ValidCQ(cLocOrig,cLocDest,3) .And. VldLocal(cLocDest) )
		EndIf
		
		//------------------------------------------------
		// Valida quantidade 
		//------------------------------------------------
		If lTransWeb
			If ValType( nQuant ) == "C"
				nQuant := Val( nQuant )
			EndIf
			
			If nQuant == 0
				Help(2,"SM3WSTransf","Quantidade inválida!")
				lTransWeb := .F.
			Else
				lTransWeb := Positivo(nQuant) .And. FValEstNe(nQuant,cCodOrig,cLocOrig,cLote).And. M080VQtdLot(cCodOrig,cLocOrig,cLote,nQuant)
			EndIf
		EndIf
		
		//------------------------------------------------
		// Valida documento
		//------------------------------------------------
		If lTransWeb
			lTransWeb := M080VlDc(cDocto)
		EndIf
		
		//------------------------------------------------
		// Valida data
		//------------------------------------------------
		If lTransWeb
			lTransWeb := ValDataEst("SD3", dDtValid, "")
		EndIf
	EndIf
	//------------------------------------------------
	// Efetiva gravação da transferência
	//------------------------------------------------
	If lTransWeb
		a080Grava(cCodOrig,cLocOrig,nQuant,cDocto,dDtValid,cUmOrig,cDescOrig,cLocDest,cObsLib,cLote)
		SmRestResponse('{"message" : "Transferência efetuada com sucesso!" }', .T.) 
	EndIf
Else
	lTransWeb := .F.
	Help(2,"SM3WSTransf","Falha na transferência") 
EndIf

Return ( lTransWeb )

//==============================================================================
Static Function M3080VldEst(cCodOrig,cDescOrig,cUmOrig,cLocOrig,cLote,cLocDest,cDescArm,nQuant,dDtValid,cDocto)

Local lVldEst	:= .T.

lVldEst := M080DPrd(cCodOrig,@cDescOrig,@cUmOrig)

//-----------------------------------------------
// Valida Aramazem de origem
//-----------------------------------------------
If lVldEst
	lVldEst := !Empty(cLocOrig) .And. M080DArmOrig(cLocOrig,cDescArm,cCodOrig,@cLote) .And. VldLocal(cLocOrig)
EndIf

//-----------------------------------------------
// Valida Aramazem de destino
//-----------------------------------------------
If lVldEst
	lVldEst := !Empty(cLocDest) .And. M080DArmDest(cLocDest,cDescArm) .And. VldLocal(cLocDest)		
EndIf

//------------------------------------------------
// Valida quantidade 
//------------------------------------------------
If lVldEst
	If ValType( nQuant ) == "C"
		nQuant := Val( nQuant )
	EndIf
	lVldEst := Positivo(nQuant) .And. M080VQtdLot(cCodOrig,cLocOrig,cLotOri,nQuant)
EndIf

//------------------------------------------------
// Valida documento
//------------------------------------------------
If lVldEst
	lVldEst := M080VlDc(cDocto)
EndIf

//------------------------------------------------
// Valida data
//------------------------------------------------
If lVldEst
	lVldEst := ValDataEst("SD3", dDtValid, "")
EndIf

Return ( lVldEst )

//==============================================================================
Static Function M3080VldCQ(cCodOrig,cDescOrig,cUmOrig,cLocOrig,cDescArm,cLote,cLocDest,nQuant,dDtValid,cDocto)

Local lVldCQ := .T.

lVldCQ := M080DPrd(cCodOrig,@cdescOrig,@cUmOrig) .And. FValProAti(cCodOrig) .And. M080DArmOrig("CQ",cDescArm,cCodOrig,@cLote)

//-----------------------------------------------
// Valida Aramazem de destino
//-----------------------------------------------
If lVldCQ
	lVldCQ := !Empty(cLocDest) .and. M080DArmDest(cLocDest,cDescArm).and.(ValidCQ(cLocOrig,cLocDest,1)) .And. VldLocal(cLocDest)
EndIf

//------------------------------------------------
// Valida quantidade 
//------------------------------------------------
If lVldCQ
	lVldCQ := !Vazio(nQuant) .And. VSaldoCQ(cCodOrig,nQuant,cLote) .And. Positivo(nQuant) .And. M080VQtdLot(cCodOrig,cLocOrig,cLote,nQuant)  
EndIf

//------------------------------------------------
// Valida documento
//------------------------------------------------
If lVldCQ
	lVldCQ := M080VlDc(cDocto) 
EndIf

//------------------------------------------------
// Valida data
//------------------------------------------------
If lVldCQ
	lVldCQ := ValDataEst("SD3", dDtValid, "")
EndIf

Return ( lVldCQ )

//==============================================================================
Function SM3ArmDest( cCodProd , cLocal , cDTEmissao , cLote, cDoc )

Local cAliasTmp	:= GetNextAlias()
Local cLocDest	:= ""

Default cCodProd	:= ""
Default cLocal		:= ""
Default cDTEmissao	:= ""
Default cLote 		:= ""

BeginSql Alias cAliasTmp
	SELECT D3_LOCAL ArmDest
	FROM %Table:SD3%
	WHERE D3_FILIAL = %xFilial:SD3%
		AND D3_CODPROD	= %Exp:cCodProd%
		AND D3_LOCAL 	<> %Exp:cLocal%
		AND D3_EMISSAO 	= %Exp:cDTEmissao%
		AND D3_LOTE 	= %Exp:cLote%
		AND D3_DOC		= %Exp:cDoc%
		AND D3_CF		= 'DE4'	//DEVOLUÇÃO
		AND D3_CODTM	= '499' 
		AND %NotDel%
EndSql

If (cAliasTmp)->( ! EOF() )
	cLocDest := (cAliasTmp)->ArmDest
EndIf

(cAliasTmp)->( DbCloseArea() )	

Return ( cLocDest )

//==============================================================================
