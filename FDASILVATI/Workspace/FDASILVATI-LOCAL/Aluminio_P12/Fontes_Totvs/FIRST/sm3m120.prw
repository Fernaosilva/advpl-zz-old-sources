#INCLUDE "sm3m120.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "VKEY.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "ISAMQry.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM3M120   ºAutor  ³Fluvio              º Data ³  03/13/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inventario.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM3M120( lManutCall , nCallOpcx  )

Local bBlock	:= Nil
Local lRet 		:= .T.

Local aPerg := {;
{"M3M120","01",STR0010,STR0010,STR0010,"mv_ch1","N",01,0,1,"C","","mv_par01","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""},;//Prod. Aut. Incluir? 
{"M3M120","02",STR0011,STR0011,STR0011,"mv_ch2","N",01,0,1,"C","","mv_par02","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""},;//Sugere Saldo Atual? 
{"M3M120","03",STR0012,STR0012,STR0012,"mv_ch3","N",01,0,1,"C","","mv_par03","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""},; //Prod. Sld. Zero?
{"M3M120","04",STR0047,STR0047,STR0047,"mv_ch4","N",01,0,1,"C","","mv_par04","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""}} //Lote Vencido?

Private aRotina := menudef() 
Private cCadastro := OemToAnsi(STR0006)  //"Inventario
Default lManutCall := .F.

CreateSX1(aPerg)

Pergunte("M3M120",.F.)

If nCallOpcx <> Nil
	bBlock := &( "{ |a,b,c,d,e| " + aRotina[ nCallOpcx,2 ] + "(a,b,c,d,e) }" )
	lRet := Eval( bBlock, Alias(), "Processa") 	
Else
	SetKey(VK_F12,{|a,b|AcessaPerg("M3M120",.T.)})
	
	dbSelectArea("SB7")
	dbSetOrder(2)
	mBrowse("SB7",STR0006,aRotina,,,,,M3M120Lege())
	
	SET KEY VK_F12 to
EndIf

Return ( lRet ) 

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{ OemToAnsi(STR0001),"AxPesqui"  , 1 })     //"Pesquisar"
Aadd(aRotina,{ OemToAnsi(STR0002) ,"AxPrepare" , 2 })    //"Visualizar"
Aadd(aRotina,{ OemToAnsi(STR0003) ,"SM3M120Cad", 3 })    //"Incluir"
Aadd(aRotina,{ OemToAnsi(STR0004) ,"SM3M120Cad" , 4 })   //"Alterar"
Aadd(aRotina,{ OemToAnsi(STR0005) ,"SM3M120Cad" , 5 })   //"Excluir"
Aadd(aRotina,{ OemToAnsi("Processa"),"SM3M120Prc" , 6 }) //"Processa"
Aadd(aRotina,{ OemToAnsi("Legenda") ,"M3M120Lege" , 7 }) //"Legenda"
Aadd(aRotina,{ OemToAnsi(STR0039) ,"SM3120Perg", 8 })  //"Parâmetros"

Return ( aRotina )							

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SM3M120Cad³ Autor ³ Fluvio                ³ Data ³ 03/13/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Inventario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³SM3M120Cad(cAlias,nReg,nOpc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do Registro                                 ³±±
±±³          ³ ExpN2 = Numero da Opcao                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM3M120Cad(cAlias,nReg,nOpc)

Local nOpca		   := 0
Local cTitulo      :=""
Local oHHM
Local nRecSB7
Local dDataInve
Local cLocalInve

Private cDescInv   := ""
Private cLocal     := ""
Private oGetDados
Private aTela	  := {}
Private aGets	  := {}
Private aHeader	  := {}
Private aCols	  := {}
Private dData
Private cSayDesPro := CriaVar("SB1","B1_DESCRI")
Private oSayDesPro
Private lCarrProd := (Mv_Par01 == 1)
Private lSugeSald := (Mv_Par02 == 1)
Private lCarrZero := (Mv_Par03 == 1)
Private lLotVenc  := (Mv_Par04 == 1)
Private cGrpDe    := ""
Private cGrpAte   := ""

If (nOpc == 4 .Or. nOPc == 5) // Alterar/Excluir
	dbSelectArea("SB7")
	nRecSB7 := SB7->(Recno())
	dbSetOrder(1)
	dbSeek(xFilial("SB7")+DToS(SB7->B7_Data)+SB7->B7_Local)
	dDataInve := SB7->B7_Data
	cLocalInve := SB7->B7_Local
	While SB7->(!Eof()) .And. xFilial("SB7") == SB7->B7_Filial;
						.And. DToS(dDataInve) == DToS(SB7->B7_Data);
						.And. cLocalInve		 == SB7->B7_Local
		If !Empty(SB7->B7_DtProc)
			Help(2,"JAPROC",STR0013,STR0014)//Operação não permitida###Não se pode alterar ou excluir um inventário já processado
			SB7->(DbGoTo(nRecSB7))
			Return(0)
		EndIf
		SB7->(dbSkip())
	EndDo
	SB7->(DbGoTo(nRecSB7))
EndIf

dbSelectArea("SB7")
dbSetOrder(1)

If nOpc == 3 //Incluir
	dData		:= dDataBase //CriaVar("SB7","B7_DATA")		// Data
	cDescInv	:= CriaVar("SB7","B7_DESCINV")				// Descricao do Inventario
	cLocal		:= CriaVar("SAG","AG_LOCAL")				// Armazem 
	cGrpDe		:= CriaVar("SBM","BM_CODGRP")				// Grupo De
	cGrpAte		:= "ZZZZ"									// Grupo Ate "ZZZZ" 
Else
	dData		:= SB7->B7_DATA
	cDescInv	:= SB7->B7_DESCINV
	cLocal		:= SB7->B7_LOCAL
EndIf

SM3M120Hea() // Monta aHeader
SM3M120Car(nOpc) //Carrega getdados

Do Case
	Case nOpc==3
		cTitulo:=" - "+OemToAnsi(STR0003) //Incluir
	Case nOpc==4
		cTitulo:=" - "+OemToAnsi(STR0004) //Alterar
	Case nOpc==5
		cTitulo:=" - "+OemToAnsi(STR0005) //Excluir
EndCase

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0006)+cTitulo From 005,000 To 035,080 OF oMainWnd  //"Inventario"

	DEFINE FONT oFnt	NAME "Arial" Size 10,15

	@ 18, 007  	SAY OemToAnsi(STR0007) PIXEL				//"Data: "
	
	@ 18, 037	MSGET dData Picture "@D" SIZE 020,08 ;
					When (nOpc == 3);
					Valid !Empty(dData) .And. SM3M120Vld(nOpc,1) OF oDlg PIXEL
					
	@ 18, 077 	Say OemToAnsi(STR0008) PIXEL  			   //"Descricao: "
	@ 18, 117 	MSGET cDescInv Picture "@!"  SIZE 140,08 ;
					When (nOpc == 3 .Or. nOpc == 4) ;                        
					Valid !Empty(cDescInv) .And. SM3M120Vld(nOpc,1) OF oDlg PIXEL
   
	@ 30, 007	Say OemToAnsi(STR0009) PIXEL				// "Armazem:"
	@ 30, 037 	MSGET oLocal VAR cLocal Picture "@!"  SIZE 002,08 ;
					When (nOpc == 3 .Or. nOpc == 4);
					Valid !Empty(cLocal) .And. SM3M120Vld(nOpc,1) ;
						.And. VldLocal(cLocal) .And. AtuQtd(oHHM) OF oDlg PIXEL

	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SAG", cLocal, oLocal)

   If (nOpc == 3)
		@ 30, 077	Say OemToAnsi("De Grupo:") PIXEL				// "De Grupo:"
		@ 30, 117 	MSGET oGrpDe VAR cGrpDe Picture "@!"  SIZE 004,08 ;
						When (nOpc == 3);
						Valid SM3M120Vld(nOpc) OF oDlg PIXEL 

	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SBM", cGrpDe, oGrpDe)
		                    
		@ 30, 177	Say OemToAnsi("Até Grupo:") PIXEL				// "Até Grupo:"
		@ 30, 217 	MSGET oGrpAte VAR cGrpAte Picture "@!"  SIZE 004,08 ;
						When (nOpc == 3);
						Valid SM3M120Vld(nOpc,1) OF oDlg PIXEL

	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SBM", cGrpAte, oGrpAte)
							
	EndIf

	oGetDados := MsGetDados():New(044, 007, 200, 310,aHeader,Iif(nOpc==3,4,nOpc),,,"SM3M120LOK","SM3M120TOK",,,,,,,,"SM3M120Del")
	oHHM := HeaderHashMap():New(oGetDados:aHeader)
    oGetDados:aCols := aCols
	oGetDados:oBrowse:bChange := {|| SM3M120Chg()}
	
	@ 210,007	SAY oSayDesPro VAR cSayDesPro Picture "@!" OF oDlg PIXEL /*FONT oFnt*/

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,;
				{||nOpca:=1,if(SM3M120TOK(),oDlg:End(),nOpca := 0)},;
				{||nOpca:=2,oDlg:End()}) ;
				VALID nOpca != 0 CENTERED

IF nOpcA == 1
	Begin Transaction
		SM3M120Gra(dData,cDescInv,cLocal,nOpc)
	End Transaction	
ENDIF               

dbSelectArea("SB7")
dbSetOrder(1)

Return nOpca                                                                                  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SM3M120Hea³ Autor ³ Fluvio                ³ Data ³ 03/13/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta aHeader                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM3M120Hea()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Matriz com campos alteraveis                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM3M120Hea()

Local aSaveArea := GetArea()
Local cFora		  := "B7_SEQ/B7_DATA/B7_DESCINV/B7_LOCAL/B7_DTPROC/B7_NUMSEQ/B7_ATUEST/B7_LOADTP/B7_ESTNOW"
Local cAlias	  := "SB7"
PRIVATE nUsado  := 0

dbselectarea("SB7")

aHeader := CriaAhead(cAlias,cFora)

RestArea(aSaveArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SM3M120Car³ Autor ³ Fluvio                ³ Data ³ 03/13/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega dados para GetDados                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³SM3M120Car(nOpc)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao do Menu                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM3M120Car(nOpc)

Local aSaveArea:= GetArea()
Local cAlias	:= "SB7"
Local cChave   := xFilial("SB7")+DTOS(dData)+cLocal
Local nIndice  := 4

aCols := CriaACols(cAlias,aHeader,(nOpc == 3),cChave,nIndice)

RestArea(aSaveArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SM3M120LOK³ Autor ³ Fluvio                ³ Data ³ 03/13/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Linha da Getdados -> Linha OK                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM3M120LOK()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM3M120LOK(nCount, lTOK, aInfo)

Local lRet     := .T.
Local nPosProd := Ascan(aHeader,{ |x| Alltrim(x[2])=="B7_COD"})
Local cCodigo  := ""
Local cLote    := ""

Default aInfo := {}
Default nCount := oGetDados:nAt
Default lTOK	:= .F.

If ValType(nCount) == "O"
	nCount := oGetDados:nAt
EndIf

If !(oGetDados:aCols[nCount][Len(oGetDados:aCols[nCount])])
	If Empty(oGetDados:aCols[nCount][nPosProd])
		lRet := .F.
	EndIf

	cCodigo := GdFieldGet('B7_COD',nCount,,oGetDados:aHeader,oGetDados:aCols)
	cLote   := GdFieldGet('B7_LOTE',nCount,,oGetDados:aHeader,oGetDados:aCols)

	If lRet
		lRet:=FValProAti(cCodigo)
	EndIf
	
	// Valida se existe movimento com data superior a data do inventário
	If lRet .AND. lTOK .AND. ASCAN(aValMov, Alltrim(cCodigo)) > 0//No Confirmar já faz a mesma validação para todos os itens
		lRet:=ValMovProd(cCodigo, dDatabase, cLocal, cLote)
	EndIf

	If lRet .And. GdFieldGet('B7_QUANT',nCount,,oGetDados:aHeader,oGetDados:aCols) < 0
		Help(2,"OBRIGAT",STR0037,STR0038) // "Quantidade informada negativa"###"Informe um valor maior que zero."	
		lRet := .F.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida controle de Lote - por Rafael Almedia - 11/02/09
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	If lRet 
		lRet := SmVldDtLot("SB7",oGetDados,cLocal,nCount, , , , lTOK, @aInfo)
	EndIf
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SM3M120TOK³ Autor ³ Fluvio                ³ Data ³ 03/13/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Getdados -> TUDO OK                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM3M120TOK()

Local aSaveArea := GetArea()
Local lRet := .T.
Local nX := 0
Local aInfo := {}
Local cProdutos:= ""
Static aValMov := {}
//Descrição é obrigatório
If lRet .and. Empty(cDescInv)
	Help(2,"OBRIGAT",STR0028,STR0029) //"Descrição obrigatória"###"Informe o campo descrição"	
	lRet := .F.
EndIf

//Local é obrigatório
If lRet .and. Empty(cLocal)
	Help(2,"OBRIGAT",STR0030,STR0031) //"Armazém obrigatório"###"Informe o campo armazém"
	lRet := .F.
EndIf

If lRet
	aValMov := ValMovArr()
	For nX:=1 To Len(oGetDados:aCols)
		If lRet .And. !(oGetDados:aCols[nX][Len(oGetDados:aCols[nX])])
			lRet:=FValProAti(GdFieldGet('B7_COD',nX,,oGetDados:aHeader,oGetDados:aCols))
		EndIf
		If lRet .And. ( Altera .Or. Inclui ) .And. !SM3M120LOK(nX, .T., @aInfo)
			lRet := .F.
			Exit
		EndIf
	Next nX
EndIf	

If !EMPTY(aInfo)
	For nX := 1 To LEN(aInfo)
		If !(aInfo[nX] $ cProdutos)
			cProdutos += aInfo[nX]
			If nX != LEN(aInfo)
				cProdutos += ", "
			EndIf
		EndIF
	Next
	If Aviso("Atenção","Os produtos: " + cProdutos + " possuem LOTE com a data de validade menor ou igual a data de hoje. Deseja continuar ?" + CRLF,{"Sim","Não"}) != 1
		lRet := .F.
	EndIF
EndIf

RestArea(aSaveArea)
FwFreeObj(aValMov)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³SM3M120Del ³ Autor ³Fluvio                ³ Data ³ 03/13/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Altera valores totais quando deleta linha                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³SM3M120Del()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SM3M120Del()

Local aSaveArea := GetArea()
Local lRet 		  := .T.

RestArea(aSaveArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SM3M120GHg³ Autor ³ Fluvio                ³ Data ³ 03/13/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Bloco de Change do GetDados                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM3M120Chg()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM3M120Chg()

Local nPosProd := Ascan(aHeader,{ |x| Alltrim(x[2])=="B7_COD"})

cSayDesPro := "Produto: "+AllTrim(oGetDados:aCols[oGetDados:nAT][nPosProd])+"-"+Posicione("SB1",1,oGetDados:aCols[oGetDados:nAT][nPosProd],"B1_DESCRI")

oSayDesPro:Refresh()

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SM3M120Gra³ Autor ³ Fluvio                ³ Data ³ 03/13/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava registros                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM3M120Gra(dData,cDescInv,nOpc,cMoedaLc,cTpSald)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Numero do Rateio                                   ³±±
±±³          ³ ExpC2 = Descricao do Rateio                                ³±±
±±³          ³ ExpC3 = Armazem                                            ³±±
±±³          ³ ExpN1 = Numero da Opcao no Menu                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM3M120Gra(dData,cDescInv,cLocal,nOpc)

Local aSaveArea := GetArea()
Local nxI := 0
Local nxJ := 0

dbSelectArea("SB7")
dbSetOrder(1)

If nOpc == 3 .Or. nOpc == 4 .Or. nOpc == 5 // Incluir - Alterar - Excluir
	SB7->(dbSeek(xFilial("SB7")+DTOS(dData)+cLocal))
	While !Eof() .And. xFilial("SB7") == SB7->B7_Filial .And. SB7->B7_DATA == dData .And. SB7->B7_LOCAL == cLocal
		RecLock("SB7",.F.)
		dbDelete()
		MsUnLock()
		dbSkip()
	EndDo
EndIf

If nOpc == 3 .Or. nOpc == 4
	For nxI := 1 To Len(oGetDados:aCols)
		If !(oGetDados:aCols[nxI][Len(oGetDados:aCols[nxI])])
			dbSelectArea("SB7")
			RecLock("SB7",.T.)
			For nxJ := 1 To Len(aHeader)
				If ( aHeader[nxJ][10] != "V" )
					FieldPut(FieldPos(aHeader[nxJ][2]),aCols[nxI][nxJ])
				EndIf
			Next nxJ
			SB7->B7_FILIAL  := xFilial("SB7")
			SB7->B7_DATA	 := dData
			SB7->B7_DESCINV := cDescInv
			SB7->B7_LOCAL   := cLocal
			MsUnLock()
		EndIf
	Next nxI
EndIf

RestArea(aSaveArea)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SM3M120Vld³ Autor ³ Fluvio                ³ Data ³ 03/13/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Campos Digitados                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM3M120Vld()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM3M120Vld(nOpc,nCarrega)

Local nPosProd := Ascan(aHeader,{ |x| Alltrim(x[2])=="B7_COD"})
Local nPosLote := Ascan(aHeader,{ |x| Alltrim(x[2])=="B7_LOTE"})

Local lRet      := .T.
Local aSaveArea := GetArea()
Local cReadVar  := Upper(AllTrim(ReadVar()))
Local cAlias	:= "SB7"
Local cChave    := xFilial("SB7")+DTOS(dData)+cLocal
Local nIndice   := 1
local qtAtual 	:=0
Local aArea
Local lAchou    := .F.
Local aTes      := {}
Local nRegSD1   := 0
local nRegSD2   := 0
Private cFilter := ""
Default nOpc 	:= IIf(Inclui,3,IIf(Altera,4,5))

If cReadVar == "CLOCAL" .Or. ;
	(cReadVar == "DDATA" .And. !Empty(cLocal))

	dbSelectArea("SB7")
	dbSetOrder(1)
	dbSeek(xFilial("SB7")+DToS(dData)+cLocal)
	
	If !Eof() .And. (nOpc == 3)
		Help(2,"EXISTINV",STR0015,STR0016) //Inventário já cadastrado.###Já existe um inventário para esta data. Localize e altere o existente caso seja necessário.
		lRet := .F.
	EndIf
	
	If lRet .And. (nOpc == 3 .or. nOpc == 4)
	
		dbSelectArea("SF4")
		dbSetOrder(1) // F4_COD
		dbSeek(xFilial("SF4"),.T.)
		
		While !Eof()
			If xFilial("SF4") == SF4->F4_FILIAL .And. SF4->F4_ESTOQUE == '1'
				aAdd(aTes,SF4->F4_COD)
			EndIf
			dbSkip()
		End
	
		dbSelectArea("SD1")
		dbSetOrder(8)
		dbSeek(xFilial("SD1")+dTos(dData),.t.)
		
		nRegSD1 := SD1->(RECNO())
		While !Eof() .And. xFilial("SD1") == SD1->D1_FILIAL
			If aScan(aTes,SD1->D1_TES) > 0
				lAchou := .T.
				Exit
			EndIf
			dbSkip()
		End
		DbGoTo(nRegSD1)
		
		If lAchou
			Help(2,"ITEMMOV",STR0017,STR0020) //Notas Fiscais de Entrada já foram         realizadas nesta data.###Nao é possivel inventariar hoje.
			lRet := .F.
		Else
			dbSelectArea("SD2")
			dbSetOrder(8)
			dbSeek(xFilial("SD2")+dTos(dData),.t.)
			
			nRegSD2 := SD1->(RECNO())
			While !Eof() .And. xFilial("SD2") == SD2->D2_FILIAL
				If aScan(aTes,SD2->D2_TES) > 0
					lAchou := .T.
					Exit
				EndIf
				dbSkip()
			End
			DbGoTo(nRegSD2)
			
			If lAchou
				Help(2,"ITEMMOV",STR0018,STR0020) //Notas Fiscais de Saida já foram         realizadas nesta data.###Nao é possivel inventariar hoje.
				lRet := .F.
			Else
				dbSelectArea("SD3")
				dbSetOrder(2)
				dbSeek(xFilial("SD3")+dTos(dData),.t.)
				If !Eof() .and. D3_FILIAL == xFilial("SD3") .And. If("LOCAL"$cReadVar,D3_LOTE == &cReadVar,.t.) 
					Help(2,"ITEMMOV",STR0019,STR0020) //Movimentacoes Internas já foram         realizadas nesta data.###Nao é possivel inventariar hoje.
					lRet := .F.
				EndIf		
			EndIf
		EndIf
	EndIf
	
EndIf


If lRet .And. (nOpc == 3) .And. (Alltrim(cGrpDe) > Alltrim(cGrpAte))
	Help(2,"CGRPATE",STR0026,STR0027) // "O intervalo entre as opções de Grupo não é válido." ### "Informe um intervalo válido. A segunda  opção de Grupo deve ser igual ou maior  que a primeira."
	lRet := .F.
EndIf

If lRet .And. nOpc == 3 .And. "LOCAL"$cReadVar
	DbSelectArea("SAG")
	SAG->(dbSetOrder(1))
	If !SAG->(DbSeek(xFilial("SAG")+&cReadVar))  
		Help(2,"LOCAL","Código do Armazem inválido.","Informe um código correto.")
		lRet := .F.
	EndIf
EndIf

If lRet .And. nCarrega == 1

	If (nOpc == 3) .And. lCarrProd
		CursorWait()
		dbSelectArea("SB2")
		dbSetOrder(1)
		dbGoTop()
		aCols := {}
		oGetDados:aCols := {}
		
		cFilter := "B2_FILIAL == '" + xFilial("SB2") + "'"
		If !Empty(cLocal)
			cFilter += " .And. B2_Local == '" + cLocal + "'"
		EndIf
		If !lCarrZero
			cFilter += " .And. B2_QAtu != 0"
		EndIf
		If !lLotVenc
			cFilter += " .AND.  DTOS(B2_DTVALID) > '" + DTOS(dDatabase) + "'"
		EndIf
		ApplyFilter(cFilter, "SB2")

		While SB2->( !Eof())
			aArea := SB2->(GetArea())
			If SmUseLote(SB2->B2_CODPROD) != ' ' ;
				.And. FValProAti(SB2->B2_CodProd, .F.) ;
				.And. GrupProd(SB2->B2_CodProd, .F.) >= cGrpDe ;
				.And. GrupProd(SB2->B2_CodProd, .F.) <= cGrpAte
				//
				RestArea(aArea)
				If (!len(aCols)+1>len(oGetDados:aCols) .AND. !EMPTY(oGetDados:aCols[1][1]) )	  			
					qtAtual :=oGetDados:aCols[len(aCols)+1][3]
				Else 
					qtAtual:=SB2->B2_QAtu
				EndIf
				If SB1->B1_RASTRO == "N" .Or. SB1->B1_RASTRO == "L" .And. !Empty(SB2->B2_LOTE)	//Não retorna os produtos que não tem Lote informado, mas possuem o RASTRO = L em seu cadastro.
					If SB2->B2_QATU > 0 .Or. SB2->B2_DTVALID > dDataBase .Or. Empty(SB2->B2_LOTE)  //Retorna apenas os produtos que NÃO estão com o lote vencido e estoque negativo.			   
						Aadd(aCols,{SB2->B2_CodProd,SB2->B2_QAtu,IIf(lSugeSald .And. (/*SB2->B2_QAtu*/qtAtual > 0),qtAtual/*SB2->B2_QAtu*/,0),SB2->B2_LOTE,SB2->B2_DTFABRI,SB2->B2_DTVALID,.F.})
					EndIf
				EndIf
			EndIf
			RestArea(aArea)
			SB2->( dbSkip() )
		EndDo
		If Len(aCols) == 0
			aCols := CriaACols(cAlias,aHeader,(nOpc == 3),cChave,nIndice)
		EndIf
		oGetDados:aCols := aCols
		oGetDados:nAT   := 1
		oGetDados:Refresh()
		CursorArrow()
		SB2->( DbClearFilter() )
	EndIf
	SM3M120Chg()
EndIf

If cReadVar == "M->B7_COD"                                           
	If SmUseLote(M->B7_COD) $ "L/F"
		If aScan(oGetDados:aCols,{ |x| Alltrim(x[nPosProd])==AllTrim(&cReadVar)}) <> 0 .And.;
			aScan(oGetDados:aCols,{ |x| Alltrim(x[nPosProd])==AllTrim(&cReadVar)}) <> oGetDados:nAT .And.;
			aScan(oGetDados:aCols,{ |x| Alltrim(x[nPosLote])==AllTrim(M->B7_LOTE)}) <> 0 .And.;
			aScan(oGetDados:aCols,{ |x| Alltrim(x[nPosLote])==AllTrim(M->B7_LOTE)}) <> oGetDados:nAT 
			Help(2,"EXISTPROD",STR0021,STR0022) //Produto já lançado em outra linha###Encontre e altere o produto na linha já lançada
			lRet := .F.
		EndIf	
	Else
		If aScan(oGetDados:aCols,{ |x| Alltrim(x[nPosProd])==AllTrim(&cReadVar)}) <> 0 .And.;
			aScan(oGetDados:aCols,{ |x| Alltrim(x[nPosProd])==AllTrim(&cReadVar)}) <> oGetDados:nAT
			Help(2,"EXISTPROD",STR0021,STR0022) //Produto já lançado em outra linha###Encontre e altere o produto na linha já lançada
			lRet := .F.
		EndIf	
	EndIf
	If lRet
		DbSelectArea("SB2")
		SB2->(DbSetOrder(1)) // B2_FILIAL+B2_CODPROD+B2_LOCAL+B2_LOTE
		SB2->(DbSeek(xFilial("SB2")+(&cReadVar)+cLocal))
		If !Empty(cLocal) .And. !Empty(&cReadVar) .And. !SB2->(DbSeek(xFilial("SB2")+(&cReadVar)+cLocal)) 
			Help(2,"Local",STR0044,STR0046)
			lRet := .F.
		Else
			GdFieldPut("B7_QTDEST",Posicione("SB2",2,M->B7_COD+M->B7_LOTE+cLocal,"B2_QATU"),oGetDados:nAt)
		EndIf
	EndIf
ElseIf cReadVar == "M->B7_LOTE"                                           
	If SmUseLote(M->B7_COD) $ "L/F"
		If aScan(oGetDados:aCols,{ |x| Alltrim(x[nPosProd])==AllTrim(&cReadVar)}) <> 0 .And.;
			aScan(oGetDados:aCols,{ |x| Alltrim(x[nPosProd])==AllTrim(&cReadVar)}) <> oGetDados:nAT .And.;
			aScan(oGetDados:aCols,{ |x| Alltrim(x[nPosLote])==AllTrim(M->B7_LOTE)}) <> 0 .And.;
			aScan(oGetDados:aCols,{ |x| Alltrim(x[nPosLote])==AllTrim(M->B7_LOTE)}) <> oGetDados:nAT 
			Help(2,"EXISTPROD",STR0021,STR0022) //Produto já lançado em outra linha###Encontre e altere o produto na linha já lançada
			lRet := .F.
		EndIf	      
		
	Else
		If aScan(oGetDados:aCols,{ |x| Alltrim(x[nPosProd])==AllTrim(&cReadVar)}) <> 0 .And.;
			aScan(oGetDados:aCols,{ |x| Alltrim(x[nPosProd])==AllTrim(&cReadVar)}) <> oGetDados:nAT
			Help(2,"EXISTPROD",STR0021,STR0022) //Produto já lançado em outra linha###Encontre e altere o produto na linha já lançada
			lRet := .F.
		EndIf	
	EndIf
	If lRet 
		DbSelectArea("SB2")
		SB2->(DbSetOrder(1)) // B2_FILIAL+B2_CODPROD+B2_LOCAL+B2_LOTE
		SB2->(DbSeek(xFilial("SB2")+(&cReadVar)+cLocal))
		If !Empty(cLocal) .And. !Empty(&cReadVar) .And. !SB2->(DbSeek(xFilial("SB2")+M->B7_COD+cLocal+(&cReadVar))) 
			Help(2,"Local",STR0044,STR0046)
			lRet := .F.
		Else
			GdFieldPut("B7_QTDEST",Posicione("SB2",2,M->B7_COD+M->B7_LOTE,"B2_QATU"),oGetDados:nAt)
		EndIf
	EndIf
EndIf

RestArea(aSaveArea)

Return(lRet)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M3M120Lege  ³ Autor ³ Edson Maricate      ³ Data ³20-02-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M3M120Lege(cAlias, nReg, nOpc, nTipo)
Local uRetorno := .T.
Local aLegenda := {{"BR_VERDE"	   , "Não Processado"},; //"Não Processado"
 						{"BR_PRETO"	   , "Processado"}}  //"Processado" 
			
If nReg = Nil
	uRetorno := {}
	Aadd(uRetorno, { {|| Empty(SB7->B7_DTPROC)}	, aLegenda[1][1]})
	Aadd(uRetorno, { {||!Empty(SB7->B7_DTPROC)}	, aLegenda[2][1]})
Else
	BrwLegenda("Inventário","Legenda", aLegenda) 
Endif

uRetorno := SmSubTitle(uRetorno, aLegenda, nTipo)

Return( uRetorno )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SM3M120Prc  ³ Autor ³ Edson Maricate      ³ Data ³20-02-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa o Inventário                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM3M120Prc(oDadosWeb)
Local lRet       := .T.
Local dDataInve  := SB7->B7_Data
Local cLocalInve  := SB7->B7_Local
Local cSeq       := SB7->B7_SEQ
Local aSaveArea  := GetArea()
Local lGeraDev	 := .F.
Local nQtdeMov   := 0
Local nQtdeEst   := 0
Local cUseLote   := ""
Local aDadosLote := {}
Local cProxNum
Local lAdd
Local cTemp
Local dUltFec		:= GetMV("MV_ULMES")
Local aInvent		:= {}
Default oDadosWeb := SmRestContent()

If !ValDataEst("SB7",dDataBase())
Return ( .F. )
EndIf

If !Empty(SB7->B7_DTProc)
	Help(2,"JAPROC",STR0023,STR0024) //Inventário já processado###O inventário posicionado já foi processado
Return ( .F. )
EndIf

If Empty( oDadosWeb ) // Verifica se a chamada vem d WEB e não monta tela
	If !MsgYesNo(STR0025+DToC(SB7->B7_Data)+" Armazém: "+SB7->B7_Local+"?") //Confirma a atualização do Estoque para o inventário de
		Return ( .F. )
	EndIf
EndIf

If !CheckSB2(SB7->B7_DATA, SB7->B7_LOCAL, SB7->B7_SEQ)
	
	dbSetOrder(2)
	ApplyFilter("DtoS(B7_DATA) = '" + DtoS(dDataInve) + "'")
	
	Aadd(aInvent, {SB7->B7_COD, SB7->B7_LOCAL, SB7->B7_LOTE})
	SB7->(DbGoBottom())
	Aadd(aInvent, {SB7->B7_COD, SB7->B7_LOCAL, SB7->B7_LOTE})
	
	If Empty(oDadosWeb)
		SmHelp(2,"INVENT","O saldo em estoque mudou desde a criação deste inventário.","Refaça os inventários para evitar problemas de saldo em estoque.")
		Return ( .F. )
	Else
		If MsgYesNo("O saldo em estoque mudou desde a criação deste inventário. O sistema irá recalcular os saldos dos produtos inventariados. Deseja prosseguir?")
					
			Processa({|lEnd| M3100Processa(dUltFec, aInvent)})  // Chamada da funcao de recalculo
			
		Else
				Return ( .F. )
			EndIf
		EndIf
	
	DbGoTop()
	
	While(SB7->(!EoF()))
		DbSelectArea("SB2")
		If DbSeek(xFilial("SB2")+SB7->(B7_COD+B7_LOCAL+B7_LOTE))
			RecLock("SB7", .F.)
			SB7->B7_QTDEST := SB2->B2_QATU
			MsUnlock()
		EndIf
		SB7->(dbSkip())
	EndDo

	SB7->(DbClearFilter())
EndIf

dbSelectArea("SB7")
dbSetOrder(1)
dbSeek(xFilial("SB7")+DToS(dDataInve)+cLocalInve)

//Fora de transação para garantir que outras threads
//também obterão a numeração atualizada
cProxNum := ProxNum()
Begin Transaction
	If GetRemoteType() == -1//#IFDEF TOP

		//Inclui movimentações necessárias
		SmInsertFrom("SD3", "D3_CODPROD,D3_DESCRI,D3_CODUM,D3_LOCAL,D3_EMISSAO,D3_CF" ;  //INSERT INTO
		+	",D3_QUANT,D3_CODTM,D3_VALOR,D3_NUMSEQ" ;
			+	",D3_INVENT,D3_OBSERV,D3_DOC,D3_LOTE,D3_DTVALID,D3_DTFABRI" ;
			;	//
		,	"B7_COD,B1_DESCRI,B1_CODUM,B7_LOCAL," + Any2DbStr(dDataBase) + ",(CASE WHEN B7_QTDEST < B7_QUANT THEN 'DE0' ELSE 'RE0' END)" ;
			+	",ABS(B7_QTDEST - B7_QUANT),(CASE WHEN B7_QTDEST < B7_QUANT THEN '499' ELSE '999' END),'2'," + Any2DbStr(cProxNum) ;
			+	",'1'," + Any2dbStr("INVENTÁRIO - "+AllTrim(SB7->B7_DESCINV)+" - "+DTOC(dDataInve)) + ",'INVENT',B7_LOTE,B7_DTVALID,B7_DTFABRI" ;
			,	"SB7 INNER JOIN SB1 ON " + SmSubRegFil("SB1", xFilial("SB1")) ;
			+		" and " + SmSubRegFil("SB7", xFilial("SB7")) ; //FROM
		+		" and B1_CODPROD = B7_COD and B7_QTDEST != B7_QUANT" ;
			+		" and B7_DATA = " + Any2DbStr(dDataInve) ;
			+		" and B7_LOCAL = " + Any2DbStr(cLocalInve) ;
			+		" and B7_SEQ=" + Any2DbStr(cSeq) ;
			)

		//Atualiza os saldos em estoque já existentes com o novo valor do inventário, se necessário
		SmUpdateFrom("SB2", "B2_QATU = B7_QUANT" ; //SET
		,	"SB7"; //FROM
		,	SmSubRegFil("SB7", xFilial("SB7"));
			+	" and B7_DATA=" + Any2DbStr(dDataInve) + " and B7_LOCAL=" + Any2DbStr(cLocalInve);
			+	" and B7_SEQ=" + Any2DbStr(cSeq) ;
			+	" and B2_CODPROD = B7_COD and B2_LOTE = B7_LOTE and B2_LOCAL = B7_LOCAL and B2_QATU != B7_QUANT") //WHERE

		//Inclui novos itens de estoque, se necessário
		SmInsertFrom("SB2", "B2_CODPROD,B2_LOCAL,B2_LOTE,B2_DTFABRI,B2_DTVALID,B2_QATU" ; //INSERT INTO
		,	"B7_COD,B7_LOCAL,B7_LOTE,B7_DTFABRI,B7_DTVALID,B7_QUANT" ; //SELECT
		,	" SB7 WHERE " + SmSubRegFil("SB7", xFilial("SB7")) ; //FROM
		+	" and B7_DATA = " + Any2DbStr(dDataInve) ;
			+	" and B7_LOCAL = " + Any2DbStr(cLocalInve) ;
			+	" and B7_SEQ=" + Any2DbStr(cSeq) ;
			+	" and NOT EXISTS (SELECT * FROM SB2 WHERE " ;
			+	SmSubRegFil("SB2", xFilial("SB2")) + " and B2_CODPROD = B7_COD" ;
			+	" and B2_LOTE = B7_LOTE and B2_LOCAL = B7_LOCAL and B7_QUANT > 0)" ;
			)

		//Atualiza data de processamento em todos os itens de inventário
		SmUpdateFrom("SB7", "B7_DTPROC = " + Any2DbStr(dDataBase) ; //SET
		,,	"B7_DATA = " + Any2DbStr(dDataInve) ;
			+	" and B7_LOCAL = " + Any2DbStr(cLocalInve)) //WHERE

		//Grava dados do lote
		//TODO: Otimizar gravação de lote para TOP. Por enquanto não é prioridade
		cTemp := SMSQLExec("SELECT B7_COD, B7_DTVALID, ABS(B7_QTDEST - B7_QUANT) B7_QUANT, B1_CODUM, B7_LOTE, B7_DTFABRI" ;
			+	" FROM SB7 INNER JOIN SB1 ON " + SmSubRegFil("SB7",, "SB1") ;
			+		" and B1_CODPROD = B7_COD" ;
			+	" WHERE " + SmSubRegFil("SB7", xFilial("SB7")) ;
			+	" and B7_DATA = " + Any2DbStr(dDataInve) ;
			+	" and B7_LOCAL = " + Any2DbStr(cLocalInve) ;
			+	" and B7_SEQ=" + Any2DbStr(cSeq) ;
			+	" and B7_LOTE != ''" ;
			+	" and B7_QTDEST != B7_QUANT" ;
			)
		lRet := .T.
		While !Eof()
			//Efetua a gravacao dos dados do lote - Rafael Almeida
			If AllTrim(SmUseLote(SD3->D3_CODPROD)) $ "L/F"
				aDadosLote :=  {"",;//Filial
				(cTemp)->B7_COD,;//Produto
				cUseLote,;//Tipo da rastreabilidade
				dDataBase,;//Data da movimentação
				(cTemp)->B7_DTVALID,;//Validade
				"I",;//Tipo de movimento
				(cTemp)->B7_QUANT,;//Quantidade
				(cTemp)->B1_CODUM,;//Unidade de medida
				"INVENT",;//Numero do documento
				"",;//Serie
				"",;//Pessoa
				(cTemp)->B7_LOTE,;//Lote
				cLovalInve,;//Local
				(cTemp)->B7_DTFABRI}//Data de fabricacao

				SMIncLote(aDadosLote)
			EndIf
		EndDo
		(cTemp)->(dbCloseArea())
	Else//#ELSE
		While SB7->(!Eof()) .And. xFilial("SB7") == SB7->B7_Filial;
				.And. DToS(dDataInve) == DToS(SB7->B7_Data);
				.And. cLocalInve		 == SB7->B7_Local
												
			If SB7->B7_QTDEST <> SB7->B7_QUANT
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava movimentos internos na tabela SD3        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				dbSelectArea("SB2")
				dbSetOrder(1)
				//Alterado por Daniel Matos, buscar quantidade em estoque do SB2
				//em 15/10/2008
				If lAdd := !dbSeek(xFilial("SB2")+SB7->B7_COD+SB7->B7_LOCAL+SB7->B7_LOTE)
					nQtdeEst := 0
				Else
					nQtdeEst := SB2->B2_QATU
				EndIf
		
				lGeraDev := IIF(nQtdeEst < SB7->B7_QUANT,.F.,.T.)
				nQtdeMov := ABS(nQtdeEst - SB7->B7_QUANT)
			   
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SB7->B7_COD)
				dbSelectArea("SD3")

				SB7->(SMAjusteD3(B7_COD, B7_LOCAL, B7_LOTE, B7_DTVALID, B7_DTFABRI;
					, dDataBase; //A data do lançamento deve ser a do processamento, não a do inventário
				, cProxNum ;
					, IIF(lGeraDev, nQtdeMov, -nQtdeMov) ;
					, "INVENTÁRIO - "+AllTrim(SB7->B7_DESCINV)+" - "+DTOC(SB7->B7_Data) ;
					, ;
					))

				cSinal		:= IIF(lGeraDev,"+","-")
				Reclock("SB2", lAdd)
				If lAdd
					SB2->B2_FILIAL  := xFilial("SB2")
					SB2->B2_CODPROD := SB7->B7_COD
					SB2->B2_LOCAL   := SB7->B7_LOCAL
					SB2->B2_LOTE    := SB7->B7_LOTE
					SB2->B2_DTFABRI := SB7->B7_DTFABRI
					SB2->B2_DTVALID := SB7->B7_DTVALID
				EndIf
				SB2->B2_QATU := SB7->B7_QUANT
				MsUnlock()
				dbSelectArea("SB7")
				RecLock("SB7",.F.)
				SB7->B7_DTProc  := dDataBase
				MsUnLock()
			Else
				dbSelectArea("SB7")
				RecLock("SB7",.F.)
				SB7->B7_DTProc  := dDataBase
				MsUnLOck()
			EndIf
			lRet := .T.
			SB7->(dbSkip())
		EndDo
	EndIf//#ENDIF
End Transaction

If lRet
	SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndIf

If lRet
	If !Empty( oDadosWeb )
		SmRestResponse('{"message" : "Processamento de inventário efetuado com sucesso!"}' )
	EndIf
Else
	Help(2,"SM3M120Prc","Falha no processamento!","Contate o administrador do sistema.")
EndIf
	
RestArea(aSaveArea)

Return ( lRet )

/*/{Protheus.doc} ValMovProd
Valida se todos os itens do inventário podem ser processados.
Para que isso possa ocorrer, não pode haver movimentação me data posterior à do processamento do inventário.
Será permitido, no entanto, processar caso haja movimentações no mesmo dia.

@param cCodigo, character, Código do produto
@param dDataInv, date, data base de validação
@param cLocal, character, armazém
@param cLote, character, lote

@return boolean, Verdadeiro se o produto puder ser processado

@author Edson Maricate
@since 20/02/2002
@version 1.0
/*/
Static Function ValMovProd(cCodigo, dDataInv, cLocal, cLote)
Local lRet       := .T.
Local aAreas     := GetAreas({"SD1", "SD2", "SD3", "SF4"})

DbSelectArea("SF4")
DbSetOrder(1)

DbSelectArea("SD1")
DbSetOrder(8) //D1_FILIAL+DTOS(D1_DTDIGIT)+D1_NUMSEQ
ApplyFilter("D1_FILIAL = " + Any2Str(xFilial("SD1")) ;
		+	" .and. DTOS(D1_DTDIGIT) > " + Any2Str(DTOS(dDataInv)) ;
		)

While SD1->( !Eof() )

	If xFilial("SD1")+cCodigo+cLocal+cLote == SD1->(D1_FILIAL+D1_CODPROD+D1_LOCAL+D1_LOTE)
		If SF4->( DbSeek(xFilial("SF4")+SD1->D1_TES) ) .and. SF4->F4_ESTOQUE == "1"
			Help(2,"OBRIGAT",STR0032,STR0033+SD1->(D1_DOC+D1_SERIE)) //"Produto com documento de entrada com data superior ao inventário"###"Verifique documento+Serie"	
			lRet := .F.
			Exit
		EndIf
	EndIf
					
	SD1->( DbSkip() )
EndDo
SD1->(ApplyFilter())

If lRet
	DbSelectArea("SD2")
	DbSetOrder(8) //D2_FILIAL+DTOS(D2_EMISSAO)+D2_NUMSEQ
	ApplyFilter("D2_FILIAL = " + Any2Str(xFilial("SD2")) ;
		+	" .and. DTOS(D2_EMISSAO) > " + Any2Str(DTOS(dDataInv)) ;
		)

	While SD2->( !Eof() )
		
		If xFilial("SD2")+cCodigo+cLocal+cLote == SD2->(D2_FILIAL+D2_CODPROD+D2_LOCAL+D2_LOTE)
			If SF4->( DbSeek(xFilial("SF4")+SD2->D2_TES) ) .and. SF4->F4_ESTOQUE == "1"
				Help(2,"OBRIGAT",STR0034,STR0033+SD2->(D2_DOC+D2_SERIE)) //"Produto com documento de saída com data superior ao inventário"###"Verifique documento+Serie"	
				lRet := .F.
				Exit
			EndIf
		EndIf
						
		SD2->( DbSkip() )
	EndDo
	SD2->(ApplyFilter())
EndIf
	
If lRet
	DbSelectArea("SD3")
	DbSetOrder(2) //D3_FILIAL+DTOS(D3_EMISSAO)+D3_CODPROD
	ApplyFilter("D3_FILIAL = " + Any2Str(xFilial("SD3")) ;
		+	" .and. DTOS(D3_EMISSAO) > " + Any2Str(DTOS(dDataInv)) ;
		)

	While SD3->( !Eof() )
		
		If xFilial("SD3")+cCodigo+cLocal+cLote == SD3->(D3_FILIAL+D3_CODPROD+D3_LOCAL+D3_LOTE)
			Help(2,"OBRIGAT",STR0035,STR0036+SD3->(D3_CODPROD)) //"Produto com movimento interno com data superior ao inventário"###"Verifique o produto"	
			lRet := .F.
			Exit
		EndIf
						
		SD3->( DbSkip() )
	EndDo
	SD3->(ApplyFilter())
EndIf

RestAreas(aAreas)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GrupProd  ºAutor  ³Felipe Santiago     º Data ³  03/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Identifica o grupo de codigo do produto corrente.           º±±
±±º          ³                                                            º±±
±±³Parametros³ExpC1 = Codigo do produto                                   ³±±
±±³          ³                                              			  ³±±
±±³Retorno   ³Expc1 = Codigo do Grupo                                     ³±±
±±³          ³       				                         			  ³±±
±±³          ³         			                              			  ³±±
±±³          ³                                               			  ³±±
±±³          ³                			                                  ³±±
±±³          ³                                              			  ³±±
±±³          ³                                              			  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                            
                                                                   
Function GrupProd(cProduto)

Local aAreaOld := GetArea()
Local cGrupo := ""

Default cProduto := ""

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+cProduto)
If SB1->(!Eof())   
	cGrupo := SB1->B1_CODGRP
EndIf                      

RestArea(aAreaOld)

Return(cGrupo)

/*/{Protheus.doc} AtuQtd
Atualiza a quantidade atual nos itens

@param oHHM, object, hashmap de mapeamento do cabeçalho do ogetdados com a linha
@return boolean, sempre verdadeiro

@author thiago.santos
@since 28/10/2013
@version 1.0
/*/
Static Function AtuQtd(oHHM)
Local nI

For nI := 1 To Len(oGetDados:aCols)
	oHHM:aValues := oGetDados:aCols[nI]
	oHHM:Set("QTDEST", Posicione("SB2",2,oHHM:Get("COD")+oHHM:Get("LOTE")+cLocal,"B2_QATU"))
Next
oGetDados:Refresh()

Return .T.

//==============================================================================
Function SM3120Perg()

Local oDados	:= SmRestContent() 
Local lRet		:= .T.	
Local cPerg		:= "M3M120"

If Empty(oDados) 
	Eval( {|a,b|AcessaPerg("M3M120",.T.)} ) 
Else
	lRet := M3M120RestPerg()
Endif

Return ( lRet )

//==============================================================================
/*/{Protheus.doc} M3M120RestPerg()
Função utilizada para obter as parametros do cadastro de 
Inventário para o serviço Rest.

(Mv_Par01) Carrega Produtos ?
(Mv_Par02) Sugere Saldo ?
(Mv_Par03) Considera produtos com saldos 0 ?

@author		Jonatas Martins
@since		17/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M3M120RestPerg()

Local lRet   := .T.
Local cResp  := ""

Pergunte("M3M120",.F.)

cResp += '{'
	cResp += ' "loadProduct":' + SmTrimJson(MV_PAR01)
	cResp += ',"suggestsQuantity":' + SmTrimJson(MV_PAR02)
	cResp += ',"enableProductWithoutBalance":' + SmTrimJson(MV_PAR03)
cResp += '}'

SmRestResponse(cResp)

Return ( lRet )

//==============================================================================
/*/{Protheus.doc} M3M120Put
Função de UPDATE das perguntas M3M120

@param		Nenhum
@Return		Nenhum

@author		Jonatas Martins
@since		17/12/2015
@version	11.8
/*/
//==============================================================================
Function M3M120Put()

Local lRet   	:= .T.
Local aJson  	:= SmRestContent()
Local cMensagem	:= ""
Local nA		:= 0 

lRet := WritePergunte("M3M120", { aJson[#"loadProduct"], aJson[#"suggestsQuantity"], aJson[#"enableProductWithoutBalance"] } ,@cMensagem, @nA)

If !lRet
	Help(2,"M3M120Put", cMensagem + " " + FieldPar(nA), "Verifique os valores informados.") 
EndIf

Return ( lRet )

//==============================================================================
/*/{Protheus.doc} FieldPar
Função de para código da mensagem vs json

@param		Nenhum
@return		Nenhum

@author		Jonatas Martins
@since		17/12/2015
@version	11.8
/*/
//-------------------------------------------------------------------
Static Function FieldPar(nA)
Local cRet := ""

If nA == 1
	cRet := "loadProduct"
ElseIf nA == 2
	cRet := "suggestsQuantity"
ElseIf nA == 3
	cRet := "enableProductWithoutBalance"
EndIf

Return ( cRet )

//Função para checar se houve movimentos posteriores ao inventário em questão
//Caso tenha ocorrido, é preciso refazer a contagem dos itens movimentados
Static Function CheckMovs(dData, cLocal, cSeq)
Local lRet        := .T.

#IFDEF TOP
Local cSQL        := "SELECT * FROM SB7 INNER JOIN SB2 ON " + SmSubRegFil("SB2",, "SB7") ;
					+	" and B2_CODPROD=B7_COD" ;
					+	" and B2_LOTE=B7_LOTE" ;
					+	" and B2_LOCAL=B7_LOCAL" ;
					+	" and B2_QATU != B7_QTDEST" ;
					+	" and " + SmSubRegFil("SB7", xFilial("SB7")) ;
					+	" and B7_DATA=" + Any2DbStr(dData) ;
					+	" and B7_LOCAL=" + Any2DbStr(cLocal) ;
					+	" and B7_SEQ=" + Any2DbStr(cSeq)

lRet := !SMSQLExists(cSQL)
#ENDIF
If !lRet
	SmHelp(2, "operationDenied", "Operação não permitida!", "Alguns produtos do inventário foram movimentados após o seu início. Por favor, confirme o saldo antes de processar")
EndIf

Return lRet

/*/{Protheus.doc} ValMovArr
Objetivo de melhorar a performance. Preenche o Array com produtos que possuem movimentações superiores a data base
@return array, Array com CODPROD de produtos com movimentações
@author Mateus Boiani
@since 05/04/2017
@version 1.0
/*/
Static Function ValMovArr()
Local aAreas
Local aRet	:= {}
If dData != nil .AND. VALTYPE(dData) == 'D'
	aAreas := GetAreas({"SD1", "SD2", "SD3"})
	DbSelectArea("SD1")
	DbSetOrder(8) //D1_FILIAL+DTOS(D1_DTDIGIT)+D1_NUMSEQ
	ApplyFilter("D1_FILIAL = " + Any2Str(xFilial("SD1")) ;
			+	" .and. DTOS(D1_DTDIGIT) > " + Any2Str(DTOS(dData)) ;
			)
	While SD1->( !Eof() )
		AADD(aRet, Alltrim(SD1->D1_CODPROD))					
		SD1->( DbSkip() )
	EndDo
	SD1->(ApplyFilter())
	
	DbSelectArea("SD2")
	DbSetOrder(8) //D2_FILIAL+DTOS(D2_EMISSAO)+D2_NUMSEQ
	ApplyFilter("D2_FILIAL = " + Any2Str(xFilial("SD2")) ;
		+	" .and. DTOS(D2_EMISSAO) > " + Any2Str(DTOS(dData)) ;
		)
	While SD2->( !Eof() )
		AADD(aRet, Alltrim(SD2->D2_CODPROD))			
		SD2->( DbSkip() )
	EndDo
	SD2->(ApplyFilter())
	
	DbSelectArea("SD3")
	DbSetOrder(2) //D3_FILIAL+DTOS(D3_EMISSAO)+D3_CODPROD
	ApplyFilter("D3_FILIAL = " + Any2Str(xFilial("SD3")) ;
		+	" .and. DTOS(D3_EMISSAO) > " + Any2Str(DTOS(dData)) ;
		)
	While SD3->( !Eof() )
		AADD(aRet, Alltrim(SD3->D3_CODPROD))					
		SD3->( DbSkip() )
	EndDo
	SD3->(ApplyFilter())
	
	RestAreas(aAreas)
EndIf
Return aRet


/*/{Protheus.doc} CheckSB2
Função para validar mudanças no estoque de produtos inventariados
@return boolean informando se o estoque possui divergências nos saldos ou não
@author Jefferson Dias
@since 21/06/2017
@version 1.0
/*/
Static Function CheckSB2(dData, cLocal, cSeq)
Local lRet		:= .T.
Local cSQL		:= ""
Local aAreaSB7	:= SB7->(GetArea())

If GetRemoteType() == -1
	cSQL	:= "SELECT * FROM SB7 INNER JOIN SB2 ON " + SmSubRegFil("SB2",, "SB7") ;
			+	" and B2_CODPROD=B7_COD" ;
			+	" and B2_LOTE=B7_LOTE" ;
			+	" and B2_LOCAL=B7_LOCAL" ;
			+	" and B2_QATU != B7_QTDEST" ;
			+	" and " + SmSubRegFil("SB7", xFilial("SB7")) ;
			+	" and B7_DATA=" + Any2DbStr(dData) ;
			+	" and B7_LOCAL=" + Any2DbStr(cLocal) ;
			+	" and B7_SEQ=" + Any2DbStr(cSeq)
	
	lRet := !SMSQLExists(cSQL)
Else
	DbSelectArea("SB7")
	DbSetOrder(7)
	DbSeek(xFilial("SB7") + DtoS(dData) + cLocal + cSeq)
	While SB7->( !EoF() ) .And. DtoS(B7_DATA) == DtoS(dData) .And. lRet
		DbSelectArea("SB2")
		If DbSeek(xFilial("SB2")+SB7->(B7_COD+B7_LOCAL+B7_LOTE))
			lRet := SB7->B7_QTDEST == SB2->B2_QATU
		EndIf
		SB7->(DbSkip())
	EndDo
EndIf

RestArea( aAreaSB7 )

Return lRet

/*/{Protheus.doc} corrigeSB7
Função para corrigir inventários do cliente ELECTRON
@author Jefferson Dias
@since 21/06/2017
@version 1.0
/*/
Function corrigeSB7() //Jefferson Dias - Correção de SB7 e SD3 para ELECTRON

DbSelectArea("SB7")
DbSetOrder(2) //B7_FILIAL+DTOS(B7_DATA)+B7_COD+B7_LOCAL+B7_LOTE
DbSeek(xFilial("SB7") + "20170512", .T.)
DbSelectArea("SD3")
While(SB7->(!EoF()))
	DbSelectArea("SB9") //B9_FILIAL+B9_CODPROD+B9_LOCAL+B9_LOTE+DTOS(B9_DATA)
	If DbSeek(xFilial("SB9") + SB7->(B7_COD+B7_LOCAL+B7_LOTE+DtoS(B7_DATA)))
		RecLock("SB7", .F.)
		SB7->B7_QTDEST := SB9->B9_QINI
		MsUnlock()
		
		DbSelectArea("SD3")
		DbSetOrder(1) //D3_FILIAL+D3_CODPROD+D3_LOCAL+DTOS(D3_EMISSAO)+D3_LOTE
		If DbSeek(xFilial("SD3") + SB7->(B7_COD+B7_LOCAL+DtoS(B7_DATA + 1)+B7_LOTE))
			RecLock("SD3", .F.)
		Else
			RecLock("SD3", .T.)
			SD3->D3_CODPROD      := SB7->B7_COD
			SD3->D3_DESCRI       := Posicione("SB1", 1, xFilial("SB1")+SB7->B7_COD, "B1_DESCRI")
			SD3->D3_CODUM        := SB1->B1_CODUM
			SD3->D3_FILIAL       := xFilial("SD3")
			SD3->D3_LOCAL        := SB7->B7_LOCAL
			SD3->D3_EMISSAO      := SB7->B7_DTPROC
			SD3->D3_VALOR        := "2"
			SD3->D3_NUMSEQ       := ProxNum()
			SD3->D3_INVENT       := "1"
			SD3->D3_OBSERV       := "INVENTÁRIO - " + AllTrim(SB7->B7_DESCINV) + " - " + DTOC(SB7->B7_DATA)
			SD3->D3_LOTE		 	:= SB7->B7_LOTE
			SD3->D3_DTVALID		:= SB7->B7_DTVALID
			SD3->D3_DTFABRI		:= SB7->B7_DTFABRI
		EndIf
		
		If SB9->B9_QINI <= SB7->B7_QUANT
			SD3->D3_QUANT := SB7->B7_QUANT - SB9->B9_QINI
			SD3->D3_CODTM := "499"
			SD3->D3_CF		:= "DE0"
		Else
			SD3->D3_QUANT := SB9->B9_QINI - SB7->B7_QUANT
			SD3->D3_CODTM := "999"
			SD3->D3_CF		:= "RE0"
		EndIf
		MsUnlock()
		
	EndIf
	SB7->(DbSkip())
EndDo

Return .T.