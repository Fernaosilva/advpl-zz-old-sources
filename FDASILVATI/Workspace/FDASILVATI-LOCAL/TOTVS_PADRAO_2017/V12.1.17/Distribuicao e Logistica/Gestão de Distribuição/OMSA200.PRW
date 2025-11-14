#INCLUDE "OMSA200.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSGRAPHI.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWMVCDEF.CH"

#DEFINE CARGA_ENABLE    1
#DEFINE CARGA_COD       2
#DEFINE CARGA_DESC      3
#DEFINE CARGA_PESO      4
#DEFINE CARGA_VALOR     5
#DEFINE CARGA_VOLUM     6
#DEFINE CARGA_QTDLIB    7
#DEFINE CARGA_PTOENT    8
#DEFINE CARGA_VEIC      9
#DEFINE CARGA_VEI2      10
#DEFINE CARGA_VEI3      11
#DEFINE CARGA_MOTOR     12
#DEFINE CARGA_AJUD1     13
#DEFINE CARGA_AJUD2     14
#DEFINE CARGA_AJUD3     15
#DEFINE CARGA_AJUD3     16
#DEFINE CARGA_PESCIF    17
#DEFINE CARGA_QTDCIF    18
#DEFINE CARGA_VOLCIF    19
#DEFINE CARGA_VALCIF    20
#DEFINE CARGA_PESFOB    21
#DEFINE CARGA_QTDFOB    22
#DEFINE CARGA_VOLFOB    23
#DEFINE CARGA_VALFOB    24
#DEFINE CARGA_TRANSP    25
#DEFINE CARGA_TPOP      26
#DEFINE CARGA_CLFR      27

#DEFINE FRETE_COD       1
#DEFINE FRETE_VAL       2
#DEFINE FRETE_INSS      3
#DEFINE FRETE_PEDAG     4
#DEFINE FRETE_ADIANT    5
#DEFINE FRETE_RATEIO    6
#DEFINE FRETE_FREAUT    7
#DEFINE FRETE_TABFRE    8
#DEFINE FRETE_TIPTAB    9

#DEFINE OMSA20001 "OMSA20001"
#DEFINE OMSA20002 "OMSA20002"

Static cVeiAnt   := ""
Static cTabAnt   := ""
Static nDelItem  := 0
Static l200Auto  := .F.
Static cCargaID  := ""
Static lOM200QRY := ExistBlock("OM200QRY")
Static __oTmpTab := Nil
Static __oTmpSC9 := Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OMSA200  ³ Rev.  ³ DL                    ³ Data ³ 19.07.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Programa de Geracao de carga                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void OMSA200(void)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OMSA200(xAutoCab, xAutoItens,nOpc)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa vari veis utilizadas na criacao de Arquivos de Trabalho     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea     := GetArea()
Local aCores    := {}
Local aIndDAK   := {}
Local aRetPE    := {}
Local cCondicao := ""
Local cRetPE    := ""
Local aCoresPE  := {}
Local aSetKey   := {} 
Local nI        := 0

nOpc := If (nOpc == Nil,3,nOpc)
Private bFiltraBrw := {|| Nil}
Private cCadastro  := OemtoAnsi(STR0001) //"Montagem de Carga"
Private n := 1
Private aArrayCli  := {}
Private nIndice   := 5
Private aRotAuto   := {}
Private aAutoItens := {}
Private xArrCarga := {}
Private aVisErr    := {}

l200Auto   := ValType(xAutoCab) == "A" .And. ValType(xAutoItens) == "A"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perguntas :                                                  ³
//³                                                              ³
//³ mv_par01  // Pedidos do Tipo (PalmTop / Manual / Ambos )     ³
//³ mv_par02  // Do Vendedor                                     ³
//³ mv_par03  // Ate o Vendedor                                  ³
//³ mv_par04  // Da Emissao                                      ³
//³ mv_par05  // Ate a Emissao                                   ³
//³ mv_par06  // Do Pedido                                       ³
//³ mv_par07  // Ate o Pedido                                    ³
//³ mv_par08  // Do Cliente                                      ³
//³ mv_par09  // Ate o Cliente                                   ³
//³ mv_par10  // Trazer Tudo Marcado ?                           ³
//³ mv_par11  // Do Pedido Palm-Top                              ³
//³ mv_par12  // Ate Pedido Palm-Top                             ³
//³ mv_par13  // Utiliza Restricoes                              ³
//³ mv_par14  // Considera Todo Dia Quantio as Restricoes        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRotina := MenuDef()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para a criacao de botoes de usuario                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "OM200US" )
	aRetPE := ExecBlock( "OM200US", .F., .F.,aRotina)
	If ValType(aRetPE)=="A" .And. Len(aRetPE) > 0
		aRotina := aRetPE
	EndIf
EndIf

AAdd(aSetKey, { VK_F12 , { || Pergunte("OMS200C",.T.) } } )
//-- Inicializa Teclas de Atalhos
TmsKeyOn(aSetKey)

If (AMIIn(5,39)) // SigaFat - SigaOms
	If ExistBlock("OM200CND")
		If ValType( aCoresPE := ExecBlock("OM200CND",.F.,.F.) ) == "A"
			For nI := 1 To Len(aCoresPE)
				AAdd(aCores,aCoresPE[nI])
			Next nI
		EndIf
	EndIf
	
	If (l200Auto)
		aRotAuto   := xAutoCab
		aAutoItens := aClone(xAutoItens)
		 
		MBrowseAuto(nOpc,AClone(aRotAuto),"DAK")
	Else
		AAdd(aCores,{"DAK_FEZNF == '2' .And. DAK_ACECAR == '2'.And.(DAK_BLQCAR == '2' .Or. DAK_BLQCAR == ' ') .And. (DAK_JUNTOU=='MANUAL'.Or.DAK_JUNTOU=='ASSOCI'.Or.DAK_JUNTOU=='JUNTOU')","ENABLE"})      //Totalmente em aberto
		AAdd(aCores,{"DAK_FEZNF == '1' .And. DAK_ACECAR == '2'.And.(DAK_BLQCAR == '2' .Or. DAK_BLQCAR == ' ') .And. (DAK_JUNTOU=='MANUAL'.Or.DAK_JUNTOU=='ASSOCI'.Or.DAK_JUNTOU=='JUNTOU')","BR_LARANJA"})  //Somente faturada e nao acertada
		AAdd(aCores,{"DAK_FEZNF == '1' .And. DAK_ACECAR == '1'.And.(DAK_BLQCAR == '2' .Or. DAK_BLQCAR == ' ') .And. (DAK_JUNTOU=='MANUAL'.Or.DAK_JUNTOU=='ASSOCI'.Or.DAK_JUNTOU=='JUNTOU')","DISABLE"})     //Faturada e acertada
		AAdd(aCores,{"                                              DAK_BLQCAR == '1'                         .And. (DAK_JUNTOU=='MANUAL'.Or.DAK_JUNTOU=='ASSOCI'.Or.DAK_JUNTOU=='JUNTOU')","BR_PRETO"})    //Bloqueada

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclui Filial de / ate nos parametros OM341B                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Pergunte("OMS20A",.T.)
			cCondicao += " DAK_FILIAL='"+xFilial("DAK")+"' And "
			cCondicao += " DAK_COD >= '"+mv_par01+"' And DAK_COD <= '"+mv_par02+"' And "
			cCondicao += " DAK_DATA >= '"+Dtos(mv_par03)+"' And DAK_DATA <= '"+Dtos(mv_par04)+"' "
			If mv_par05 == 1
				cCondicao += " And DAK_FEZNF = '2' And DAK_ACECAR = '2' "
			ElseIf mv_par05 == 2
				cCondicao += " And DAK_FEZNF = '1' And DAK_ACECAR = '2' "
			ElseIf mv_par05 == 3
				cCondicao += " And DAK_FEZNF = '1' And DAK_ACECAR = '1' "
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ponto de Entrada para inserir filtro de usuario                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("OM200BRW")
				cRetPE := ExecBlock("OM200BRW",.F.,.F.)
				If ValTYpe(cRetPE)=="C"
					cCondicao += " And "+cRetPE
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Filtragem                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
			Mbrowse(6,1,22,75,"DAK",,,,,,aCores,,,,,,,,cCondicao)
	
		EndIf
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura a integridade da rotina                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("DAK")
	RetIndex("DAK")
	dbClearFilter()
	aEval(aIndDAK,{|x| Ferase(x[1]+OrdBagExt())})
	RestArea( aArea )
EndIf

Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OsA200Mont³ Autor ³DL                     ³ Data ³02.03.2001  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de interface da Montagem de Carga                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do Arquivo                                       ³±±
±±³          ³ExpN2: Numero do Registro                                     ³±±
±±³          ³ExpN3: Opcao do aRotina                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsA200Mont()
Local aSize       := MsAdvSize( .T. )
Local aPosObj1    := {}
Local aPosObj2    := {}
Local aPosObj3    := {}
Local aObjects    := {}
Local aArrayCarga := {}
Local aArrayRota  := {}
Local aArrayZona  := {}
Local aArraySetor := {}
Local aArrayMan   := {}
Local aLock       := {}
Local aArrayMod   := {}
Local aArrayTipo  := {}
Local aCampos     := {}
Local aCpoBrw     := {}
Local aRetPE      := {}
Local aButtonUsr  := {}
Local aButtons    := {  { "RPMNEW"  , { || (OmsAbreCarga(@oEnable,@oDisable,@aArrayCarga,@nSaveSx8,@aHeaderAdt,@aColsAdt,@cDakTransp,@aArrayRota,@aArrayZona,@aArraySetor)) }, OemtoAnsi(STR0008),OemtoAnsi(STR0166) },; //"Abre Carga"
						{ "CARGASEQ", { || Os200VisCg(@aArrayCarga,@aArrayMan,@cHrStart,@dDtStart)}, OemtoAnsi(STR0009),OemtoAnsi(STR0167) },; //"Sequencia de Entrega"
						{ "CARGA"   , { || OmsTransp(@aArrayMan,@aArrayCarga,@oEnable,@oDisable,@oMarked,@oNoMarked,@cHrStart,@dDtStart,@cGvCodOper, @cGvNoProc, @cGvPedComOp,@aHeaderAdt,@aColsAdt,"TRBPED",cMarca,cDakTransp )} , OemtoAnsi(STR0012),OemtoAnsi(STR0168) },; //"Associar Veiculo"
						{ "VENDEDOR", { || Os200VisCF()                        }, OemtoAnsi(STR0010), OemtoAnsi(STR0030)},; //"Visualizar Dados do Cliente"
						{ "PEDIDO"  , { || Os200VisPv()                        }, OemtoAnsi(STR0011), OemtoAnsi(STR0028)},; //"Visualizar Pedido"
						{ "PESQUISA", { || OmsPesqPed("TRBPED",aCampos,aCpoBrw)}, OemtoAnsi(STR0117), OemtoAnsi(STR0169) },; //"Pesquisa de pedidos"
						{ "GRAF3D"  , { || OmsVisGraph(@aArrayCarga,cMarca)    }, OemtoAnsi(STR0098), OemtoAnsi(STR0170)},; //"Graficos"
						{ "RELOAD"  , { || OsA200Refr(aCampos,aArrayCarga,aArrayRota,aArrayZona,aArraySetor,aArrayMod,aArrayTipo,{oCargas,oRotas,oZonas,oSetores},@nSaveSx8,aArrayMan,{oAllMark}, @cDakTransp,.T.)},"Refresh","Refresh"}}

Local lAllMark    := .F.
Local nTipoOper   := OsVlEntCom()
Local nSaveSx8    := GetSx8Len()
Local cCarga      := GetSx8Num("DAK","DAK_COD")
Local cMarca      := GetMark()
Local cAlocPer    := SuperGetMv("MV_ALOCPER",.F.,"N")
Local cHrStart    := SuperGetMv("MV_CGSTART",.F.,"08:00")
Local dDtStart    := dDatabase
Local oEnable     := LoadBitmap( GetResources() ,"ENABLE"  )
Local oDisable    := LoadBitmap( GetResources() ,"DISABLE" )
Local oNoMarked   := LoadBitmap( GetResources() ,"LBNO"    )
Local oMarked     := LoadBitmap( GetResources() ,"LBOK"    )
Local oDlg        := Nil
Local oProcess    := Nil
Local oAllMark    := Nil
Local nI          := 0
Local aHeadOrd    := {}
Local cAlias      := "TRBPED"
Local bBlockHead  := {||.T.}
Local cGvCodOper  := ""
Local cGvNoProc   := ""
Local cGvPedComOp := ""
Local aHeaderAdt  := {}
Local aColsAdt    := {}
Local aButtonBkp  := {}
Local cDakTransp  := Criavar("A4_COD",.F.)
Local cNTrans     := Criavar("A4_NREDUZ",.F.)
Local lDakTrp     := DAK->( FieldPos( "DAK_TRANSP" ) ) > 0
Local cQrySC6     := ""
Local cSC6Alias   := ""
Local lTpOp       := DAK->( ColumnPos( "DAK_CDTPOP" ) ) > 0 .AND. DAK->( ColumnPos( "DAK_CDCLFR" ) ) > 0
Local cDAKTpOp    := "" 
Local cDAKClFr    := ""

Private lWmsPergEP := .T.

If lDakTrp
	Aadd(aButtons , { "TRANSP"   , { || Om200Trans(@aArrayMan,@cDakTransp,cNtrans,@aArrayCarga,oCargas)}, OemtoAnsi(STR0011),(STR0260)} ) //"Transp."
EndIf

If lTpOp
	cDAKTpOp := Criavar("DAK_CDTPOP",.F.) 
	cDAKClFr := Criavar("DAK_CDCLFR",.F.)
	aAdd(aButtons , { "TP_OPER." , { || Om200TpOper(@aArrayMan, @cDAKTpOp, @cDAKClFr, @aArrayCarga, oCargas)} , OemtoAnsi("Tipo Oper/ Class. Frete"),OemtoAnsi("Tipo Oper/ Class. Frete") })
EndIf

aArrayCli := {}

If Empty(cHrStart)
	cHrStart:="08:00"
EndIf
Pergunte("OMS200",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Controle de botoes                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("OS200BUT")
	aButtonUsr := ExecBlock("OS200BUT",.F.,.F.)
	If ValType(aButtonUsr)=="A" .And. Len(aButtonUsr) > 0
		For nI := 1 To Len(aButtonUsr)
			AAdd(aButtons,aClone(aButtonUsr[nI]))
		Next nI
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PE - Deletar Elementos do aButtons                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("OS200DEA")
	aButtonBkp := aClone(aButtons)
	aButtons := ExecBlock("OS200DEA",.F.,.F.,{AButtons})
	If ValType(aButtons) != "A" .Or. Len(aButtons) <= 0
		aButtons := aClone(aButtonBkp)
	EndIf
EndIf

DbSelectArea("DAK")
DAK->(DbSetOrder(1))
dbClearFilter()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Traz janelas de perguntas e filtro para a montagem                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If OmsFilTipo(@oMarked,@oNoMarked,aArrayMod,aArrayTipo,.T.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Controle de botoes                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par06 == 2
		AAdd(aButtons,{ "OMSDIVIDE",{ || Os200DivSC9("TRBPED",@aArrayMan,cMarca),oMark:oBrowse:Refresh()},STR0210,STR0209}) //"Divide item de pedido de venda liberado"###"Divide Item"
	EndIf

	// Cria tabela temporária utilizada na rotina
	Os200CriaTrb(aCampos)

	// Filtra pedidos e monta o mapa de cargas
	If IsBlind()
		lEnd := OmsBuscaPed(cCarga,aArrayCarga,aArrayRota,aArrayZona,aArraySetor,aArrayMod,aArrayTipo,oProcess)
	Else
		oProcess := MsNewProcess():New({|lEnd| OmsBuscaPed(cCarga,;
															aArrayCarga,;
															aArrayRota,;
															aArrayZona,;
															aArraySetor,;
															aArrayMod,;
															aArrayTipo,;
															oProcess)},"","",.F.)
		oProcess:Activate()
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se e por pedido ou item para alterar colunas na MsSelect      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd( aCpoBrw ,{"PED_MARCA"  , ,OemtoAnsi(" ")," "} )
	AAdd( aCpoBrw ,{"PED_ROTA"   , ,OemtoAnsi(STR0022)} ) //"Rota"
	AAdd( aCpoBrw ,{"PED_SEQROT" , ,OemtoAnsi(STR0027)} ) //"Entrega"
	AAdd( aCpoBrw ,{"PED_PEDIDO" , ,OemtoAnsi(STR0028)} ) //"Pedido"
	AAdd( aCpoBrw ,{"PED_ITEM"   , ,OemtoAnsi(STR0029)} ) //"Item"
	AAdd( aCpoBrw ,{"PED_SEQLIB" , ,OemtoAnsi(STR0116)} ) //"Seq. Liberacao"
	If  mv_par06 == 2
		AAdd( aCpoBrw ,{"PED_CODPRO" , ,OemtoAnsi(STR0013)} )//"Codigo"
		AAdd( aCpoBrw ,{"PED_DESPRO" , ,OemtoAnsi(STR0131)} )//"Produto"
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclui campo de filial origem caso o tipo de operacao use todas as filiais³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  nTipoOper <> 1
		DbSelectArea("DAI")
		AAdd( aCpoBrw ,{"PED_FILORI" , ,RetTitle("DAI_FILIAL")} )
	EndIf
	AAdd( aCpoBrw ,{"PED_CODCLI" , ,OemtoAnsi(STR0030)} )//"Cliente"
	AAdd( aCpoBrw ,{"PED_LOJA"   , ,OemtoAnsi(STR0031)} )//"Loja"
	AAdd( aCpoBrw ,{"PED_NOME"   , ,OemtoAnsi(STR0032)} )//"Nome"
	AAdd( aCpoBrw ,{"PED_VALOR"  , ,OemtoAnsi(STR0016),"99999999."+Replicate("9",TamSx3("DAK_VALOR")[2])}  ) //"Valor"
	AAdd( aCpoBrw ,{"PED_VOLUM"  , ,OemtoAnsi(STR0034),"99999999."+Replicate("9",TamSx3("DAK_CAPVOL")[2])} ) //"Volume"
	AAdd( aCpoBrw ,{"PED_PESO"   , ,OemtoAnsi(STR0033),"99999999."+Replicate("9",TamSx3("DAK_PESO")[2])}   ) //"Qtde"
	AAdd( aCpoBrw ,{"PED_CARGA"  , ,OemtoAnsi(STR0014)} )//"Carga"
	AAdd( aCpoBrw ,{"PED_QTDLIB" , ,OemtoAnsi(STR0132)} )//"Quantidade"
	AAdd( aCpoBrw ,{"PED_EST"    , ,SA1->(RetTitle("A1_EST"))} ) //"Estado"
	AAdd( aCpoBrw ,{"PED_MUN"    , ,SA1->(RetTitle("A1_MUN"))} ) //"Municipio"
	AAdd( aCpoBrw ,{"PED_BAIRRO" , ,SA1->(RetTitle("A1_BAIRRO"))} ) //"Bairro"
	AAdd( aCpoBrw ,{"PED_CEP"    , ,SA1->(RetTitle("A1_CEP"))} ) //"CEP"
	AAdd( aCpoBrw ,{"PED_ENDCLI" , ,SA1->(RetTitle("A1_END"))} ) //"Endereço"

	If ExistBlock("DL200BRW")
		aRetPE := ExecBlock("DL200BRW",.F.,.F.,aCpoBrw)
		If ValType(aRetPE)=="A"
			aCpoBrw := aRetPE
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se e por pedido ou item para alterar a ordem na MsSelect      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par06 == 2
		aHeadOrd := {{3,3},{5,1},{8,5},{10,7},{18,8},{19,8}}
	Else
		aHeadOrd := {{3,3},{5,1},{8,7},{16,8},{17,8}}
	EndIf
	If ExistBlock("OM200ORD")
		aHeadOrd := ExecBlock("OM200ORD",.F.,.F.,aHeadOrd)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Passo parametros para calculo da resolucao da tela                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aObjects := {}
	AAdd( aObjects ,{ 100 ,100 ,.T. ,.T. } )
	AAdd( aObjects ,{ 100 ,100 ,.T. ,.T. } )
	AAdd( aObjects ,{ 100 ,150 ,.T. ,.T. } )
	AAdd( aObjects ,{ 100 ,10  ,.T. ,.F. } )
	aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
	aPosObj1 := MsObjSize( aInfo, aObjects, .T. )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Resolve as dimensoes dos objetos da parte esquerda da tela                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aObjects := {}
	AAdd( aObjects ,{ 100 ,100 ,.T. ,.T. ,.T. } )
	AAdd( aObjects ,{ 100 ,100 ,.T. ,.T. ,.T. } )
	aSize2 := aClone( aPosObj1[1] )
	aInfo    := { aSize2[ 2 ], aSize2[ 1 ], aSize2[ 4 ], aSize2[ 3 ], 3, 3  }
	aPosObj2 := MsObjSize( aInfo, aObjects, ,.T. )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Resolve as dimensoes dos objetos da parte direita da tela                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aObjects := {}
	AAdd( aObjects ,{ 100 ,100 ,.T. ,.T. ,.T. } )
	AAdd( aObjects ,{ 100 ,100 ,.T. ,.T. ,.T. } )
	aSize3 := aClone( aPosObj1[2] )
	aInfo    := { aSize3[ 2 ], aSize3[ 1 ], aSize3[ 4 ], aSize3[ 3 ], 3, 3 }
	aPosObj3 := MsObjSize( aInfo, aObjects, ,.T. )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem da Interface                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !l200Auto
		DEFINE MSDIALOG oDlg FROM aSize[7], 000 TO aSize[6], aSize[5] TITLE OemtoAnsi(STR0001) PIXEL //"Montagem de Carga"

		@ aPosObj2[1,1]+2,aPosObj2[1,2] Say OemtoAnsi(STR0074) OF oDlg PIXEL //"Cargas"
		@ aPosObj2[2,1]+2,aPosObj2[2,2] Say OemtoAnsi(STR0075) OF oDlg PIXEL //"Rotas"
		@ aPosObj3[1,1]+2,aPosObj3[1,2] Say OemtoAnsi(STR0076) OF oDlg PIXEL //"Zonas"
		@ aPosObj3[2,1]+2,aPosObj3[2,2] Say OemtoAnsi(STR0077) OF oDlg PIXEL //"Setores"
		@ aPosObj1[3,1]+2,aPosObj1[3,2] Say OemtoAnsi(STR0078) OF oDlg PIXEL //"Pedidos"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta Listbox de Cargas                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ aPosObj2[1,1]+10,aPosObj2[1,2] LISTBOX oCargas VAR cVar ;
			Fields HEADER " ",;
			OemToAnsi(STR0013),; //"Codigo"
			OemtoAnsi(STR0014),; //"Carga"
			OemtoAnsi(STR0015),; //"Peso"
			OemtoAnsi(STR0016),; //"Valor"
			OemtoAnsi(STR0017),; //"Volume"
			OemtoAnsi(STR0246),; //"Qtde.1a.UM"
			OemtoAnsi(STR0018),; //"Ptos. Entrega"
			OemtoAnsi(STR0259),;  //"Transportadora"
			OemtoAnsi(STR0019),; //"Veiculo"
			OemtoAnsi("Veiculo2"),; //"Veiculo2"
			OemtoAnsi("Veiculo3"),; //"Veiculo3"
			OemtoAnsi(STR0069),; //"Motorista"
			OemtoAnsi(STR0092),; //"Ajudante 1"
			OemtoAnsi(STR0093),; //"Ajudante 2"
			OemtoAnsi(STR0094); //"Ajudante 3"
			SIZE aPosObj2[1,3],aPosObj2[1,4]-10 ;
			ON DBLCLICK (OmsTroca(0,;
			dDtStart,;
			cHrStart,;
			@aArrayCarga,;
			@aArrayRota,;
			@aArrayZona,;
			@aArraySetor,;
			@aArrayMan,;
			@aLock,;
			@oEnable,;
			@oDisable,;
			@oMarked,;
			@oNoMarked,;
			cMarca,;
			lAllMark,;
			,;
			aHeaderAdt,;
			aColsAdt,;
			cDakTransp)) OF oDlg PIXEL

		oCargas:nFreeze := 1
		oCargas:SetArray(aArrayCarga)
		oCargas:bLine:={ ||{Iif(aArrayCarga[oCargas:nAT,CARGA_ENABLE],oEnable,oDisable),;
		aArrayCarga[oCargas:nAT,CARGA_COD],;
		aArrayCarga[oCargas:nAT,CARGA_DESC],;
		aArrayCarga[oCargas:nAT,CARGA_PESO],;
		aArrayCarga[oCargas:nAT,CARGA_VALOR],;
		aArrayCarga[oCargas:nAT,CARGA_VOLUM],;
		aArrayCarga[oCargas:nAT,CARGA_QTDLIB],;
		aArrayCarga[oCargas:nAT,CARGA_PTOENT],;
		aArrayCarga[oCargas:nAT,CARGA_TRANSP],;
		aArrayCarga[oCargas:nAT,CARGA_VEIC],;
		aArrayCarga[oCargas:nAT,CARGA_VEI2],;
		aArrayCarga[oCargas:nAT,CARGA_VEI3],;
		aArrayCarga[oCargas:nAT,CARGA_MOTOR],;
		aArrayCarga[oCargas:nAT,CARGA_AJUD1],;
		aArrayCarga[oCargas:nAT,CARGA_AJUD2],;
		aArrayCarga[oCargas:nAT,CARGA_AJUD3],;
		aArrayCarga[oCargas:nAT,CARGA_PESCIF],;
		aArrayCarga[oCargas:nAT,CARGA_QTDCIF],;
		aArrayCarga[oCargas:nAT,CARGA_VOLCIF],;
		aArrayCarga[oCargas:nAT,CARGA_VALCIF],;
		aArrayCarga[oCargas:nAT,CARGA_PESFOB],;
		aArrayCarga[oCargas:nAT,CARGA_QTDFOB],;
		aArrayCarga[oCargas:nAT,CARGA_VOLFOB],;
		aArrayCarga[oCargas:nAT,CARGA_VALFOB],;
		aArrayCarga[oCargas:nAT,CARGA_TPOP],;
		aArrayCarga[oCargas:nAT,CARGA_CLFR]}}
	Endif
		
	If !l200Auto
		//-- Ponto de entrada para adicionar campos na opcao Sequencia de Entrega.
		If  ExistBlock("OM200AD2")
			aRetCarga := ExecBlock("OM200AD2",.F.,.F.,{oCargas, oCargas:aArray, oCargas:aHeaders, oCargas:bLine, oEnable, oDisable})
			If  ValType(aRetCarga[1]) == "A" .And. ValType(aRetCarga[2]) == "A" .And. ValType(aRetCarga[3]) == "B"
				aArrayCarga         := aRetCarga[1]
				oCargas:aHeaders    := aRetCarga[2]
				oCargas:bLine       := aRetCarga[3]
			EndIf
		EndIf

		oCargas:Refresh()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta Listbox de Rotas                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ aPosObj2[2,1]+10,aPosObj2[2,2] LISTBOX oRotas VAR cVar ;
			Fields HEADER " ",;
			" ",;
			OemToAnsi(STR0013),; //"Codigo"
			OemToAnsi(STR0020),; //"Descricao"
			OemToAnsi(STR0014); //"Carga"
			SIZE aPosObj2[2,3],aPosObj2[2,4]-10 ;
			ON DBLCLICK (OmsTroca(1,;
				dDtStart,;
				cHrStart,;
				@aArrayCarga,;
				@aArrayRota,;
				@aArrayZona,;
				@aArraySetor,;
				@aArrayMan,;
				@aLock,;
				@oEnable,;
				@oDisable,;
				@oMarked,;
				@oNoMarked,;
				cMarca,;
				lAllMark,;
				,;
				aHeaderAdt,;
				aColsAdt,;
				cDakTransp)) OF oDlg PIXEL
	
		oRotas:nFreeze := 2
		oRotas:SetArray(aArrayRota)
		oRotas:bLine:={ ||{Iif(aArrayRota[oRotas:nAT,1],oEnable,oDisable),;
			Iif(aArrayRota[oRotas:nAT,2],oMarked,oNoMarked),;
						aArrayRota[oRotas:nAT,3],;
						aArrayRota[oRotas:nAT,4],;
						aArrayRota[oRotas:nAt,5]}}
		oRotas:cToolTip := OemToAnsi(STR0021) //"Duplo click para Habilitar/Desabilitar"
		oRotas:Refresh()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta Listbox de Zonas                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ aPosObj3[1,1]+10,aPosObj3[1,2] LISTBOX oZonas VAR cVar ;
			Fields HEADER " ",;
			" ",;
			OemtoAnsi(STR0022),; //"Rota"
			OemtoAnsi(STR0023),; //"Zona"
			OemToAnsi(STR0024),; //"Descricao da zona"
			OemToAnsi(STR0014);  //"Carga"
			SIZE aPosObj3[1,3],aPosObj3[1,4]-10 ;
			ON DBLCLICK (OmsTroca(2,;
			dDtStart,;
			cHrStart,;
			@aArrayCarga,;
			@aArrayRota,;
			@aArrayZona,;
			@aArraySetor,;
			@aArrayMan,;
			@aLock,;
			@oEnable,;
			@oDisable,;
			@oMarked,;
			@oNoMarked,;
			cMarca,;
			lAllMark,;
			,;
			aHeaderAdt,;
			aColsAdt,;
			cDakTransp)) OF oDlg PIXEL
	
		oZonas:nFreeze := 2
		oZonas:SetArray(aArrayZona)
		oZonas:bLine:={ ||{Iif(aArrayZona[oZonas:nAT,1],oEnable,oDisable),;
			Iif(aArrayZona[oZonas:nAT,2],oMarked,oNoMarked),;
			aArrayZona[oZonas:nAT,3],;
			aArrayZona[oZonas:nAT,4],;
			aArrayZona[oZonas:nAT,5],;
			aArrayZona[oZonas:nAT,6]}}
		oZonas:cToolTip := OemToAnsi(STR0021) //"Duplo click para Habilitar/Desabilitar"
		oZonas:Refresh()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta Listbox de Setor                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ aPosObj3[2,1]+10,aPosObj3[2,2] LISTBOX oSetores VAR cVar ;
			Fields HEADER " ",;
			" ",;
			OemtoAnsi(STR0022),; //"Rota"
			OemtoAnsi(STR0023),; //"Zona"
			OemtoAnsi(STR0025),; //"Setor"
			OemToAnsi(STR0026),; //"Descricao do Setor"
			OemToAnsi(STR0014);  //"Carga"
			SIZE aPosObj3[2,3],aPosObj3[2,4]-10 ;
			ON DBLCLICK (OmsTroca(3,;
			dDtStart,;
			cHrStart,;
			@aArrayCarga,;
			@aArrayRota,;
			@aArrayZona,;
			@aArraySetor,;
			@aArrayMan,;
			@aLock,;
			@oEnable,;
			@oDisable,;
			@oMarked,;
			@oNoMarked,;
			cMarca,;
			lAllMark,;
			,;
			aHeaderAdt,;
			aColsAdt,;
			cDakTransp)) OF oDlg PIXEL
	
		oSetores:nFreeze := 2
		oSetores:SetArray(aArraySetor)
		oSetores:bLine:={ ||{IIf(aArraySetor[oSetores:nAT,1],oEnable,oDisable),;
		Iif(aArraySetor[oSetores:nAT,2],oMarked,oNoMarked),;
		aArraySetor[oSetores:nAT,3],;
		aArraySetor[oSetores:nAT,4],;
		aArraySetor[oSetores:nAT,5],;
		aArraySetor[oSetores:nAT,6],;
		aArraySetor[oSetores:nAT,7]}}
		oSetores:cToolTip := OemToAnsi(STR0021) //"Duplo click para Habilitar/Desabilitar"
		oSetores:Refresh()
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Listbox de Pedidos                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRBPED->(DbGoTop())
	
	If l200Auto 
		aArrayMan := AClone(aAutoItens)
		OmsTroca(4,dDtStart,cHrStart,aArrayCarga,aArrayRota,aArrayZona,aArraySetor,aArrayMan,aLock,@oEnable,@oDisable,@oMarked,@oNoMarked,cMarca,lAllMark,,aHeaderAdt,aColsAdt,cDakTransp)

		cQrySC6 += " SELECT SUM(C6_VALOR) as C6_VALOR, SUM(C6_QTDVEN) as C6_QTDVEN FROM " + RetSqlName("SC6")
		cQrySC6 += " WHERE C6_NUM = '" + aArrayMan[1][5] + "' "
		cQrySC6 += " AND C6_FILIAL = '" + xFilial("SC6") + "' "
		cQrySC6 += " AND D_E_L_E_T_ = ' ' GROUP BY C6_NUM "

		cQrySC6 := ChangeQuery( cQrySC6 ) 

		cSC6Alias := GetNextAlias()

		dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQrySC6)), cSC6Alias, .F., .T.)

		aArrayCarga[1][5]  := cValToChar((cSC6Alias)->C6_VALOR)
		aArrayCarga[1][7]  := cValToChar((cSC6Alias)->C6_QTDVEN)

		(cSC6Alias)->(dbCloseArea())

		OmsCarrega(@oEnable,@oDisable,@oMarked,@oNoMarked,cMarca,@aArrayCarga,@aArrayRota,@aArrayZona,@aArraySetor,@aArrayMan,cHrStart,dDtStart,nSaveSx8,cGvCodOper,cGvNoProc,cGvPedComOp,aHeaderAdt,aColsAdt,cDakTransp,aArrayMod,cDAKTpOp,cDAKClFr,aCampos,aArrayTipo,oAllMark)

		nopca := 0
	Else 
		oMark :=MsSelect():New("TRBPED","PED_MARCA","PED_GERA == 'S'",aCpoBrw,.F.,@cMarca,{aPosObj1[3,1]+10,aPosObj1[3,2],aPosObj1[3,3]-3,aPosObj1[3,4]})
		
		oMark:bAval := {||OmsTroca(4,dDtStart,cHrStart,aArrayCarga,aArrayRota,aArrayZona,aArraySetor,aArrayMan,aLock,@oEnable,@oDisable,@oMarked,@oNoMarked,cMarca,lAllMark,,aHeaderAdt,aColsAdt,cDakTransp)}
		oMark:oBrowse:lhasMark    := .T.
		oMark:oBrowse:lCanAllmark := .T.
		oMark:oBrowse:bAllMark := {|| OmsTroca(4,dDtStart,cHrStart,aArrayCarga,aArrayRota,aArrayZona,aArraySetor,aArrayMan,aLock,@oEnable,@oDisable,@oMarked,@oNoMarked,cMarca,.F.,.T.,,,cDakTransp)}
		bBlockHead := &("{|oBrw,nCol| OS200COrd(nCol,oBrw,aHeadOrd,cAlias),oMark:oBrowse:SetFocus(),oMark:oBrowse:Refresh()}")
		oMark:oBrowse:bHeaderClick:= bBlockHead
	
		If  cAlocPer == "S"
			OS200COrd(5,oMark:oBrowse,aHeadOrd,"TRBPED") //-- Ordem Pedido
		Else
			OS200COrd(3,oMark:oBrowse,aHeadOrd,"TRBPED") //-- Ordem Rota
		EndIf

		oMark:oBrowse:Refresh()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se  a montagem e por item para incluir checkbox            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ aPosObj1[3,3]+1,5 CheckBox oAllMark Var lAllMark Prompt OemtoAnsi(STR0062) Size 150,10 OF oDlg PIXEL //"Marca todos os itens do pedido selecionado"
		oAllMark:lVisibleControl := (mv_par06 == 2)

		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg, { || OmsCarrega(@oEnable,@oDisable,@oMarked,@oNoMarked,cMarca,@aArrayCarga,@aArrayRota,@aArrayZona,@aArraySetor,@aArrayMan,cHrStart,dDtStart,nSaveSx8,cGvCodOper,cGvNoProc,cGvPedComOp,aHeaderAdt,aColsAdt,cDakTransp,aArrayMod,cDAKTpOp,cDAKClFr,aCampos,aArrayTipo,oAllMark) }, {||nopca := 0,oDlg:End()},,aButtons)
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura a integridade da rotina                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsUnLockAll()
	If ( __lSx8 )
		RollBackSx8()
	EndIf
	//-- Ponto de entrada apos encerramento da rotina de montagem da carga.
	If ExistBlock("OM200ENC")
		ExecBlock("OM200ENC",.F.,.F.)
	EndIf

	// Deleta a tabela temporária e reinicia o ID de carregamento de dados
	DelTabTmp("TRBPED",__oTmpTab)

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da rotina                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !l200Auto
	Eval(bFiltraBrw)
	DAK->(MsSeek(xFilial("DAK")))
	MbrChgLoop() //nao chama a tela de inclusao novamente
Endif

Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Os200VisCg³ Autor ³DL                     ³ Data ³02.03.2001  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de interface da visualizacao da carga                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array da Carga                                         ³±±
±±³          ³ExpA2: Array dos Pedidos                                      ³±±
±±³          ³ExpC2: Hora de inicio da carga                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Os200VisCg(aArrayCarga,aArrayMan,cHrStart,dDtStart)

Local aArrayAnt  := aClone(aArrayMan)
Local aButtons   := {   { "DOWN",       { || OmsTrocaSeq(@cHrStart,@dDtStart,cVeiculo,aArrayAnt,oPedMan,aObj,@lSeq,@cSeqAtual,@cSeqNova,1)},    STR0171, STR0127},; //"Sequencia anterior"
						{ "UP",         { || OmsTrocaSeq(@cHrStart,@dDtStart,cVeiculo,aArrayAnt,oPedMan,aObj,@lSeq,@cSeqAtual,@cSeqNova,2)},    STR0172, STR0128},; //"Sequencia posterior"
						{ "DESTINOS",   { || OmsTrocaSeq(@cHrStart,@dDtStart,cVeiculo,aArrayAnt,oPedMan,aObj,@lSeq,@cSeqAtual,@cSeqNova,3)},    STR0173, STR0129},; //"Mover para..."
						{ "CLOCK02",    { || OmsHrStart (@cHrStart,@dDtStart,cVeiculo,aArrayAnt,oPedMan,aObj,@lSeq,@cSeqAtual,@cSeqNova  )},    STR0174, STR0138},; //"Hora Inicial"###"Hr.Ini."
						{ "PESQUISA",   { || OmsVisRegra(aArrayAnt,oPedMan)},                                                                   STR0175, STR0140},; //"Visualiza regra de entrega"
						{ "RELATORIO",  { || Oms200VLeg()}, OemtoAnsi(STR0007) }} //"Legenda"
Local aButtonUsr := {}
Local aObj       := {}
Local aSize      := MsAdvSize( .T. )
Local aPosObj1   := {}
Local aObjects   := {}
Local nSeqInc    := SuperGetMV("MV_OMSENTR",.F.,5)
Local nSequencia := 0
Local nOpcA      := 0
Local nC         := 0
Local nPosCarga  := Ascan(aArrayCarga,{|x| x[CARGA_ENABLE] == .T.})
Local cCarga     := ""
Local cVar       := ""
Local cSeqAtual  := ""
Local cSeqNova   := ""
Local cVeiculo   := ""

Local lSeq       := .F.

Local oDlgman
Local oPedMan
Local oSayNewSeq
Local oNewSeq
Local oSaySeqAtu
Local oSeqAtual
Local oDown      := LoadBitmap( GetResources(), "TRIDOWN"  )
Local oUp        := LoadBitmap( GetResources(), "TRIUP"    )
Local oLiberado  := LoadBitmap( GetResources(), "PMSTASK4" )
Local oCalend    := LoadBitmap( GetResources(), "PMSTASK1" )
Local oHorario   := LoadBitmap( GetResources(), "PMSTASK2" )
Local oVeiculo   := LoadBitmap( GetResources(), "PMSTASK3" )
Local oSayCli
Local oSayEnd
Local oSayChP
Local oSayTmSrv
Local oSaySdP
Local oSayBai
Local oSayEst
Local oSayMun
Local oSayCep
Local aRetPE     := {}

//-- Verifica os pedidos marcados
If !Len( aArrayAnt ) == 0 .And. nPosCarga > 0
	//-- Permite incluir botoes
	If ExistBlock("OS200VSB")
		aButtonUsr := ExecBlock("OS200VSB",.F.,.F.)
		If ValType(aButtonUsr)=="A" .And. Len(aButtonUsr) > 0
			For nC := 1 To Len(aButtonUsr)
				AAdd(aButtons,aClone(aButtonUsr[nC]))
			Next nC
		EndIf
	EndIf
	//-- Obtem o numero da carga
	cCarga    := aArrayCarga[nPosCarga,CARGA_COD]
	cVeiculo  := aArrayCarga[nPosCarga,CARGA_VEIC]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dimensoes da matriz   ³
	//³[1]Ativo              ³
	//³[2]Marcado            ³
	//³[3]Rota               ³
	//³[4]Zona               ³
	//³[5]Setor              ³
	//³[6]Sequencia na Rota  ³
	//³[7]Pedido             ³
	//³[8]Item               ³
	//³[9]Cliente            ³
	//³[10Loja               ³
	//³[11]Nome              ³
	//³[12]Peso              ³
	//³[13]Carga             ³
	//³[14]Sequencia no Setor³
	//³[15]Sequencia final   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//-- Renumera a sequencia de entrega considerando intervalo conforme parametro: MV_OMSENTR
	nSeqInc := IIF(nSeqInc > 0,nSeqInc,5)
	For nC := 1 to Len(aArrayAnt)
		nSequencia += nSeqInc
		aArrayAnt[nC,1] := StrZero(nSequencia,6)
	Next nC

	//-- Atualiza as horas de entrega
	Oms200Time(cHrStart,dDtStart,aArrayAnt,cVeiculo,12,6,7,2,3,4,14,15,16,17,18,19,20)

	//-- Montagem da Interface
	aObjects := {}
	AAdd( aObjects, { 100 ,100 ,.T. ,.T. ,.T.   } )
	AAdd( aObjects, { 100 ,50  ,.T. ,.F.        } )

	aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
	aPosObj1 := MsObjSize( aInfo, aObjects)

	DEFINE MSDIALOG oDlgMan FROM aSize[7], 000 TO aSize[6],aSize[5] TITLE OemtoAnsi(STR0035+cCarga) OF oMainWnd PIXEL //"Sequencia da Carga "

	@ 013,233 TO 075,317 OF oDlgMan Pixel

	@ 017,(aSize[5]/2)-75 Say oSaySeqAtu Prompt OemToAnsi(STR0045) Size 50,10 OF oDlgMan Pixel //"Seq. Atual" //235
	@ 030,(aSize[5]/2)-75 MSGet oSeqAtual VAR cSeqAtual Picture "999999"  When .F. Size 30,10 OF oDlgMan Pixel //285

	@ 052,(aSize[5]/2)-75 Say oSayNewSeq Prompt OemToAnsi(STR0046) Size 50,10 OF oDlgMan Pixel //"Nova Seq."
	@ 065,(aSize[5]/2)-75 MSGet oNewSeq VAR cSeqNova Picture "999999"  Valid OmsVldSeq(cSeqNova,aArrayAnt[oPedMan:nAt,2]) When .T. Size 30,10 OF oDlgMan Pixel

	DEFINE SBUTTON oButton1 FROM 90,(aSize[5]/2)-75 TYPE 1 ACTION OmsTrocaSeq(cHrStart,dDtStart,cVeiculo,aArrayAnt,oPedMan,aObj,@lSeq,@cSeqAtual,@cSeqNova,5) ENABLE OF oDlgMan
	DEFINE SBUTTON oButton2 FROM 90,(aSize[5]/2)-45 TYPE 2 ACTION OmsTrocaSeq(cHrStart,dDtStart,cVeiculo,aArrayAnt,oPedMan,aObj,@lSeq,@cSeqAtual,@cSeqNova,4) ENABLE OF oDlgMan

	AAdd( aObj ,oSaySeqAtu )
	AAdd( aObj ,oSeqAtual  )
	AAdd( aObj ,oSayNewSeq )
	AAdd( aObj ,oNewSeq    )
	AAdd( aObj ,oButton1   )
	AAdd( aObj ,oButton2   )

	aEval(aObj,{|x| x:hide()})

	//-- ListBox dos pedido
	@ aPosObj1[1,1],aPosObj1[1,2] LISTBOX oPedMan VAR cVar Fields HEADER OemtoAnsi(" "),OemtoAnsi(" "),OemtoAnsi(" "),;
		OemtoAnsi(STR0036),; //"Sequencia"
		OemtoAnsi(STR0022),; //"Rota"
		OemtoAnsi(STR0028),; //"Pedido"
		OemtoAnsi(STR0150),; //"Data Chegada"
		OemtoAnsi(STR0133),; //"Chegada Prevista"
		OemtoAnsi(STR0134),; //"Time Service"
		OemtoAnsi(STR0151),; //"Data Saida"
		OemtoAnsi(STR0030),; //"Cliente"
		OemtoAnsi(STR0031),; //"Loja"
		OemToAnsi(STR0032),; //"Nome"
		OemToAnsi(STR0108),; //"Bairro"
		OemToAnsi(STR0109),; //"Cidade"
		OemToAnsi(STR0110) ; //"UF"
		SIZE aPosObj1[1,3],aPosObj1[1,4] OF oDlgMan PIXEL
	oPedMan:SetArray(aArrayAnt)

	oPedMan:bLine:={||{ Iif(aArrayAnt[oPedMan:nAT,18]==1,oLiberado,;
						Iif(aArrayAnt[oPedMan:nAT,18]==2,oVeiculo,;
						Iif(aArrayAnt[oPedMan:nAT,18]==3,oHorario,;
						Iif(aArrayAnt[oPedMan:nAT,18]==4,oCalend,oLiberado)))),;
						oDown, oUp,;
						aArrayAnt[oPedMan:nAT, 1],;
						aArrayAnt[oPedMan:nAT, 2],;
						aArrayAnt[oPedMan:nAT, 5],;
						aArrayAnt[oPedMan:nAT,19],;
						aArrayAnt[oPedMan:nAT,16],;
						aArrayAnt[oPedMan:nAT,17],;
						aArrayAnt[oPedMan:nAT,20],;
						aArrayAnt[oPedMan:nAT, 6],;
						aArrayAnt[oPedMan:nAT, 7],;
						aArrayAnt[oPedMan:nAT, 8],;
						aArrayAnt[oPedMan:nAT, 9],;
						aArrayAnt[oPedMan:nAT,10],;
						aArrayAnt[oPedMan:nAT,11],;
						aArrayAnt[oPedMan:nAT,21],;
						aArrayAnt[oPedMan:nAT,22],;
						aArrayAnt[oPedMan:nAT,23],;
						aArrayAnt[oPedMan:nAT,24]}}

	//-- Ponto de entrada para adicionar campos na opcao Sequencia de Entrega.
	If  ExistBlock("OM200ADC")
		aRetPE := ExecBlock("OM200ADC",.F.,.F.,{oPedMan:aArray, oPedMan:aHeaders, oPedMan:bLine, oLiberado, oCalend, oHorario, oVeiculo})
		If  ValType(aRetPE[1]) == "A" .And. ValType(aRetPE[2]) == "A" .And. ValType(aRetPE[3]) == "B"
			oPedMan:aArray      := aRetPE[1]
			oPedMan:aHeaders    := aRetPE[2]
			oPedMan:bLine       := aRetPE[3]
		EndIf
	EndIf

	//-- Rodape da janela
	@ aPosObj1[2,1]+2, aPosObj1[2,2] TO aPosObj1[2,3], aPosObj1[2,4] LABEL OemToAnsi(STR0137) OF oDlgMan PIXEL //"Dados da Entrega"

	@ aPosObj1[2,1]+10,05  Say OemtoAnsi(STR0030)+":"   SIZE 040,08 OF oDlgMan PIXEL //"Cliente: "
	@ aPosObj1[2,1]+10,30  Say oSayCli Prompt ""        SIZE 300,08 OF oDlgMan PIXEL

	@ aPosObj1[2,1]+20,05  Say OemtoAnsi(STR0114)+":"   SIZE 060,08 OF oDlgMan PIXEL //"Endereco:"
	@ aPosObj1[2,1]+20,30  Say oSayEnd Prompt ""        SIZE 300,08 OF oDlgMan PIXEL

	@ aPosObj1[2,1]+20,170 Say OemtoAnsi(STR0108)+":"   SIZE 060,08 OF oDlgMan PIXEL //"Bairro"
	@ aPosObj1[2,1]+20,210 Say oSayBai Prompt ""        SIZE 300,08 OF oDlgMan PIXEL

	@ aPosObj1[2,1]+30,05  Say OemtoAnsi(STR0109)+":"   SIZE 060,08 OF oDlgMan PIXEL //"Cidade"
	@ aPosObj1[2,1]+30,30  Say oSayMun Prompt ""        SIZE 300,08 OF oDlgMan PIXEL

	@ aPosObj1[2,1]+30,90  Say OemtoAnsi(STR0110)+":"   SIZE 060,08 OF oDlgMan PIXEL //"Estado"
	@ aPosObj1[2,1]+30,120 Say oSayEst Prompt ""        SIZE 040,08 OF oDlgMan PIXEL

	@ aPosObj1[2,1]+30,170 Say OemtoAnsi(STR0136)+":"   SIZE 060,08 OF oDlgMan PIXEL //"Cep"
	@ aPosObj1[2,1]+30,210 Say oSayCep Prompt ""        SIZE 040,08 OF oDlgMan PIXEL

	@ aPosObj1[2,1]+40,05  Say OemtoAnsi(STR0133)+":"   SIZE 060,08 OF oDlgMan PIXEL //"Chegada Prevista:"
	@ aPosObj1[2,1]+40,50  Say oSayChP Prompt ""        SIZE 040,08 OF oDlgMan PIXEL

	@ aPosObj1[2,1]+40,90  Say OemtoAnsi(STR0134)+":"   SIZE 060,08 OF oDlgMan PIXEL //"Time Service:"
	@ aPosObj1[2,1]+40,125 Say oSayTmSrv Prompt ""      SIZE 040,08 OF oDlgMan PIXEL

	@ aPosObj1[2,1]+40,170 Say OemtoAnsi(STR0135)+":"   SIZE 060,08 OF oDlgMan PIXEL //"Saida Prevista"
	@ aPosObj1[2,1]+40,210 Say oSaySdP Prompt ""        SIZE 040,08 OF oDlgMan PIXEL

	oPedMan:bLDblClick := { |oObj,nCol| IIF(nCol==2,OmsTrocaSeq(@cHrStart,@dDtStart,cVeiculo,aArrayAnt,oPedMan,aObj,@lSeq,@cSeqAtual,@cSeqNova,1),;
										IIF(nCol==3,OmsTrocaSeq(@cHrStart,@dDtStart,cVeiculo,aArrayAnt,oPedMan,aObj,@lSeq,@cSeqAtual,@cSeqNova,2),Nil)) }
	oPedMan:bChange  := {|| Oms200Msg(aArrayAnt,oPedMan,oSayCli,oSayEnd,oSayBai,oSayMun,oSayEst,oSayCep,oSayChP,oSayTmSrv,oSaySdP) }
	oPedMan:Refresh()

	//--                              EnchoiceBar(oDlg,bOk,bCancel,lMessageDel,aButtons,nReg,cAlias,lMashups,lImpCad,lPadrao,lHasOk)
	ACTIVATE MSDIALOG oDlgMan ON INIT EnchoiceBar( oDlgMan, { || nOpca := 1,oDlgMan:End()}, {||oDlgMan:End()},,aButtons,,,.F.,.F.,.F.,)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizo o Array principal                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpca == 1
		aArrayMan := aClone(aArrayAnt)
	EndIf
Else
	Help(" ",1,"OMSPEDMARK") //Nao existem pedidos marcados
EndIf

Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OmsVisRegra³ Autor ³DL                    ³ Data ³22.07.2002  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de visualizacao das regras de entrega do cliente       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array com os dados dos clientes                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OmsVisRegra(aArrayAnt,oPedMan)

Local aArea     := GetArea()
Local aAreaSA1  := SA1->(GetArea())
Local lIncluiBk := INCLUI

INCLUI := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe janela de entrega para o cliente ou grupo        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SA1->(DbSetOrder(1))
If SA1->(MsSeek(OsFilial("SA1",aArrayAnt[oPedMan:nAt][12])+aArrayAnt[oPedMan:nAt][6]+aArrayAnt[oPedMan:nAt][7] ))
	DAD->(DbSetOrder(2))
	If DAD->(MsSeek(xFilial("DAD")+Space(Len(SA1->A1_GRPVEN))+aArrayAnt[oPedMan:nAt][6]+aArrayAnt[oPedMan:nAt][7]))
		Oms120Mnt("DAD", DAD->(Recno()), 2)
	Else
		If DAD->(MsSeek(xFilial("DAD")+SA1->A1_GRPVEN+Space(Len(SA1->A1_COD))+Space(Len(SA1->A1_LOJA))))
			Oms120Mnt("DAD", DAD->(Recno()), 2)
		Else
			Help(" ",1,"OMS200REGR") //Não existem regras de entrega para este cliente.
		EndIf
	EndIf
EndIf

INCLUI := lIncluiBk

RestArea( aAreaSA1 )
RestArea( aArea    )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Oms200VLeg³ Autor ³ DL                    ³ Data ³23/01/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Exibe a legenda dos status do pedido                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Oms200VLeg()
Local aLegenda := { { "PMSTASK4" ,OemToAnsi(STR0142) },; //"Entrega permitida"
					{ "PMSTASK1" ,OemToAnsi(STR0143) },; //"Restricao por calendario"
					{ "PMSTASK2" ,OemToAnsi(STR0144) },; //"Restricao por horario"
					{ "PMSTASK3" ,OemToAnsi(STR0145) } } //"Restricao por veiculo"
BrwLegenda(cCadastro, OemToAnsi(STR0146), aLegenda) //"Status"

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OmsHrStart³ Autor ³DL                     ³ Data ³02.03.2001  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina alteracao da hora de inicio da entrega                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array da Carga                                         ³±±
±±³          ³ExpA2: Array dos Pedidos                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsHrStart(cHrStart,dDtStart,cVeiculo,aArrayAnt,oPedMan,aObj,lSeq,cSeqAtual,cSeqNova)

Local nOpca   := 0
Local cNewHr  := cHrStart
Local dNewDt  := dDtStart
Local cBitmap := "PROJETOAP"

DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0139) From 0,0 To 120,280 OF oMainWnd PIXEL //"Hora Inicial da Entrega"

@ 0 , 0 BITMAP oBmp RESNAME cBitMap OF oDlg SIZE 48,488 NOBORDER WHEN .F. PIXEL

@ 005,055 Say OemtoAnsi(STR0138) OF oDlg PIXEL SIZE 45,10 //"Hora Inicial"
@ 005,088 MSGET cNewHr OF oDlg Valid OmsVldHr(cNewHr) PIXEL SIZE 34,10 Picture "99:99"

@ 020,055 Say OemtoAnsi(STR0070) Of oDlg PIXEL SIZE 45,10 //"Data"
@ 020,088 MSGET dNewDt OF oDlg Valid OmsVldHr(cNewHr) PIXEL SIZE 41,10

DEFINE SBUTTON FROM 045, 067 TYPE 1 ENABLE OF oDlg ACTION( nOpcA := 1,oDlg:End())
DEFINE SBUTTON FROM 045, 097 TYPE 2 ENABLE OF oDlg ACTION( oDlg:End())

ACTIVATE DIALOG oDlg Centered

If nOpca ==1
	cHrStart := cNewHr
	dDtStart := dNewDt
	OmsTrocaSeq(cHrStart,dDtStart,cVeiculo,aArrayAnt,oPedMan,aObj,.T.,cSeqAtual,cSeqNova,6)
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Oms200Msg ³ Autor ³DL                     ³ Data ³02.03.2001  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de mensagem do rodape da sequencia de carga            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array da Carga                                         ³±±
±±³          ³ExpO2: Objeto do ListBox                                      ³±±
±±³          ³ExpO3: Objeto do Cliente                                      ³±±
±±³          ³ExpO4: Objeto do Endereco                                     ³±±
±±³          ³ExpO5: Objeto da chegada prevista                             ³±±
±±³          ³ExpO6: Objeto dO TIME SERVICE                                 ³±±
±±³          ³ExpO7: Objeto da SAIDA PREVISTA                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Oms200Msg(aArrayAnt,oPedMan,oSayCli,oSayEnd,oSayBai,oSayMun,oSayEst,oSayCep,oSayChP,oSayTmSrv,oSaySdP)

Local aArea    := GetArea()
Local aAreaSA1 := SA1->(GetArea())

DbSelectArea("SC5")
SC5->(DbSetOrder(1)) //C5_FILIAL+C5_NUM
MsSeek(OsFilial("SC5",aArrayAnt[oPedMan:nAt][12])+aArrayAnt[oPedMan:nAt][05])

If !SC5->C5_TIPO$'DB'
	SA1->(DbSetOrder(1)) //A1_FILIAL+A1_COD+A1_LOJA
	If SA1->(MsSeek(OsFilial("SA1",aArrayAnt[oPedMan:nAt][12])+aArrayAnt[oPedMan:nAt][6]+aArrayAnt[oPedMan:nAt][7]))
		oSayCli:SetText(aArrayAnt[oPedMan:nAt][6]+"-"+aArrayAnt[oPedMan:nAt][7]+"   "+SA1->A1_NOME)
		Do Case
		Case SuperGetMv("MV_ROTCEP",.F.,"1") == "1"
			oSayEnd:SetText(Alltrim(SA1->A1_END))
			oSayBai:SetText(SA1->A1_BAIRRO)
			oSayMun:SetText(SA1->A1_MUN)
			oSayEst:SetText(SA1->A1_EST)
			oSayCep:SetText(SA1->A1_CEP)
		Case SuperGetMv("MV_ROTCEP",.F.,"1") == "2"
			oSayEnd:SetText(IIf(Empty(Alltrim(SA1->A1_ENDENT)),Alltrim(SA1->A1_END),Alltrim(SA1->A1_ENDENT)))
			oSayBai:SetText(IIf(Empty(SA1->A1_BAIRROE),SA1->A1_BAIRRO,SA1->A1_BAIRROE))
			oSayMun:SetText(IIf(Empty(SA1->A1_MUNE),SA1->A1_MUN,SA1->A1_MUNE))
			oSayEst:SetText(IIf(Empty(SA1->A1_ESTE),SA1->A1_EST,SA1->A1_ESTE))
			oSayCep:SetText(IIf(Empty(SA1->A1_CEPE),SA1->A1_CEP,SA1->A1_CEPE))
		Case SuperGetMv("MV_ROTCEP",.F.,"1") == "3"
			oSayEnd:SetText(Alltrim(SA1->A1_ENDENT))
			oSayBai:SetText(SA1->A1_BAIRROE)
			oSayMun:SetText(SA1->A1_MUNE)
			oSayEst:SetText(SA1->A1_ESTE)
			oSayCep:SetText(SA1->A1_CEPE)
		EndCase
	EndIf
Else
	SA2->(DbSetOrder(1))
	If SA2->(MsSeek(OsFilial("SA2",aArrayAnt[oPedMan:nAt][12])+aArrayAnt[oPedMan:nAt][6]+aArrayAnt[oPedMan:nAt][7]))
		oSayCli:SetText(aArrayAnt[oPedMan:nAt][6]+"-"+aArrayAnt[oPedMan:nAt][7]+"   "+SA2->A2_NOME)
		oSayEnd:SetText(Alltrim(SA2->A2_END))
		oSayBai:SetText(SA2->A2_BAIRRO)
		oSayMun:SetText(SA2->A2_MUN)
		oSayEst:SetText(SA2->A2_EST)
		oSayCep:SetText(SA2->A2_CEP)
	EndIf
EndIf
oSayChP:SetText(aArrayAnt[oPedMan:nAt][16])
oSayTmSrv:SetText(aArrayAnt[oPedMan:nAt][17])
oSaySdP:SetText(IntToHora(HoraToInt(aArrayAnt[oPedMan:nAt][16],2)+HoraToInt(aArrayAnt[oPedMan:nAt][17],4),2))

RestArea( aAreaSA1 )
RestArea( aArea    )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Os200VisCF³ Autor ³DL                     ³ Data ³17.01.2001  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de interface da visualizacao de cliente/fornecedor     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200VisCF()

Local aArea     := GetArea()
Local aAreaSC5  := SC5->(GetArea())
Local aAreaSA1  := SA1->(GetArea())
Local aAreaSA2  := SA2->(GetArea())
Local cAliasArq := ""
Local cSavFil   := cFilAnt
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a filial correta do Pedido de Venda                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If OsVlEntCom() <> 1
	cFilAnt := TRBPED->PED_FILORI
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica-se se o pedido eh para um cliente ou Fornecedor                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SC5")
SC5->(DbSetOrder(1))
If MsSeek(OsFilial("SC5",TRBPED->PED_FILORI)+TRBPED->PED_PEDIDO)
	If SC5->C5_TIPO == "B".Or. SC5->C5_TIPO == "D"
		cAliasArq := "SA2"
	Else
		cAliasArq := "SA1"
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da Interface                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !Empty(cAliasArq)

	DbSelectArea(cAliasArq)
	DbSetOrder(1)
	If MsSeek(OsFilial(cAliasArq,TRBPED->PED_FILORI)+TRBPED->PED_CODCLI+TRBPED->PED_LOJA)
		AxVisual(cAliasArq,Recno(),2)
	EndIf

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da rotina                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilAnt := cSavFil
RestArea( aAreaSC5 )
RestArea( aAreaSA1 )
RestArea( aAreaSA2 )
RestArea( aArea    )

Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Os200VisPv³ Autor ³DL                     ³ Data ³17.01.2001  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de interface da visualizacao do Pedido de Venda        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Os200VisPv()
Local aArea   := GetArea()
Local cSavFil := cFilAnt
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a filial correta do Pedido de Venda                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  OsVlEntCom() <> 1
	cFilAnt := TRBPED->PED_FILORI
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da interface                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SC5")
SC5->(DbSetOrder(1))
If  MsSeek(OsFilial("SC5",TRBPED->PED_FILORI)+TRBPED->PED_PEDIDO)
	A410Visual("SC5",Recno(),2)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega perguntas do OMSA200 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("OMS200",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da rotina                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilAnt := cSavFil
RestArea( aArea )

Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OmsTroca  ºAutor  ³DL                  º Data ³  12/26/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca e valida as amarracoes da geracao de carga           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nEscolha - Analisa o listbox escolhido                     º±±
±±º          ³ aArrayCarga - aArray de cargas passado por referencia      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OmsTroca(nEscolha,dDtStart,cHrStart,aArrayCarga,aArrayRota,aArrayZona,aArraySetor,aArrayMan,aLock,oEnable,oDisable,oMarked,oNoMarked,cMarca,lPedMark,lAllMark,aHeaderAdt,aColsAdt,cDakTransp)
Local aArea      := GetArea()
Local aAreaTRB   := TRBPED->(GetArea())
Local cCarga     := ""
Local nPosMan    := 0
Local cBusca     := ""
Local nPosCarga  := 0
Local cPictVal   := "99999999." + Replicate("9",TamSx3("DAK_VALOR")[2])
Local cPictVol   := "99999999." + Replicate("9",TamSx3("DAK_CAPVOL")[2])
Local cPictPeso  := "99999999." + Replicate("9",TamSx3("DAK_PESO")[2])
Local cPictQtde  := "99999999." + Replicate("9",TamSx3("C9_QTDLIB")[2])
Local aArrayPto  := {}
Local nPtoEntr   := 0
Local nPesoItem  := 0
Local nVolItem   := 0
Local nValorItem := 0
Local nQtdItem   := 0
Local nPesoCIF   := 0
Local nVolCIF    := 0
Local nValorCIF  := 0
Local nQtdCIF    := 0
Local nPesoFOB   := 0
Local nVolFOB    := 0
Local nValorFOB  := 0
Local nQtdFOB    := 0
Local nC0        := 0
Local nC1        := 0
Local nC2        := 0
Local nC3        := 0
Local lSomaCarga := .T.
Local lAbatCarga := .T.
Local lDelMan    := .F.
Local cAlocPer   := SuperGetMv("MV_ALOCPER",.F.,"N")
Local cVeiculo   := ""
Local cSeekPed   := ""
Local cWhile     := "PED_ROTA+PED_ZONA+PED_SETOR"
Local cRota      := ""
Local cZona      := ""
Local cSetor     := ""
Local lMarca     := .T.
Local nOrder     := 4 //-- PED_ROTA+PED_ZONA+PED_SETOR+PED_FILORI+PED_FILORI+PED_PEDIDO
Local nMultiplic := 0
Local aPesqRota  := {}
Local aRetPE     := {}
Local lOM200MRC  := ExistBlock("OM200MRC")
Local cCpoCapac  := IIf(SuperGetmv("MV_OMSCAPA",.F.,"1")=="1","DA3_CAPACN","DA3_CAPACM")
Local nCapac     := 0
Local nPosRotAlt := 0

Default lAllMark  := .F.
Default cDakTransp:= Criavar("A4_COD",.F.)

//-- Verifico se existe carga disponivel aberta
nPosCarga := Ascan(aArrayCarga,{|x| x[CARGA_ENABLE] == .T.})
If nPosCarga == 0
	Help(" ",1,"DLACGDISP") //Nao existe carga disponivel aberta
	Return
Else
	cCarga := aArrayCarga[nPosCarga,CARGA_COD]
	cVeiculo  := aArrayCarga[nPosCarga,CARGA_VEIC]
EndIf

If !l200Auto
	oRotas:lDisablePaint        := .T.
	oZonas:lDisablePaint        := .T.
	oSetores:lDisablePaint      := .T.
	oMark:oBrowse:lDisablePaint := .T.
Endif

If  nEscolha == 4
	//-- Verifico se o total da carga esta fechado com a capacidade do caminhao se parametro considerar restricoes
	If !Empty(cVeiculo)
		Pergunte("OMS200",.F.) //Parametro da Montagem de Cargas
		If  mv_par05 == 1 .And. TRBPED->PED_MARCA <> cMarca
			DA3->(DbSetOrder(1))
			If  DA3->(MsSeek(xFilial("DA3")+cVeiculo))
				nCapac := DA3->(FieldGet(FieldPos(cCpoCapac)))
				If  (Val(aArraycarga[oCargas:nAt,CARGA_PESO]) + TRBPED->PED_PESO > nCapac).Or.;
					(Val(aArrayCarga[oCargas:nAt,CARGA_VOLUM]) + TRBPED->PED_VOLUM > DA3->DA3_VOLMAX).Or.;
					(Val(aArrayCarga[oCargas:nAt,CARGA_PTOENT]) + 1 > DA3->DA3_LIMMAX)
					Help(" ",1,"OMSULTCARG") //Caminhao nao suporta carga montada
					oRotas:lDisablePaint        := .F.
					oZonas:lDisablePaint        := .F.
					oSetores:lDisablePaint      := .F.
					oMark:oBrowse:lDisablePaint := .F.
					Return (.F.)
				EndIf
			EndIf
		EndIf
	EndIf
	If  TRBPED->PED_GERA == "N"
		cRota  := TRBPED->PED_ROTA
		cZona  := TRBPED->PED_ZONA
		cSetor := TRBPED->PED_SETOR
		RecLock("TRBPED",.F.)
		TRBPED->PED_MARCA  := Iif(TRBPED->PED_MARCA <> cMarca, cMarca, "  ")
		TRBPED->PED_CARGA  := Iif(TRBPED->PED_MARCA == cMarca, cCarga, "ZZZZZZ")
		//-- Verifico se existe no array de sequencia e incluo ou excluo caso a opcao escolhida pelo usuario
		cBusca  := TRBPED->(PED_PEDIDO+PED_CODCLI+PED_LOJA+PED_FILORI)
		nPosMan := Ascan(aArrayMan,{|x| x[5]+x[6]+x[7]+x[12] == cBusca})

		//-- Verifico se o pedido foi marcado para inclusao no array de sequencia
		If (TRBPED->PED_MARCA == cMarca)
			If  cAlocPer == "S"
				//-- Buscar 1a. Rota disponivel.
				If (nC1 := aScan(aArraySetor,{|x| x[4]+x[5] == cZona+cSetor}))>0
					cRota := aArraySetor[nC1,3]
				EndIf
				TRBPED->PED_ROTA := cRota
			EndIf

			If l200Auto
			   aArrayMan := AClone(aAutoItens)
			   nPosMan := Len(aArrayMan)
			Else
				If nPosMan == 0 
					AAdd(aArrayMan,{TRBPED->PED_SEQROT,;
					TRBPED->PED_ROTA,;
					TRBPED->PED_ZONA,;
					TRBPED->PED_SETOR,;
					TRBPED->PED_PEDIDO,;
					TRBPED->PED_CODCLI,;
					TRBPED->PED_LOJA,;
					TRBPED->PED_NOME,;
					TRBPED->PED_BAIRRO,;
					TRBPED->PED_MUN,;
					TRBPED->PED_EST,;
					TRBPED->PED_FILORI,;
					TRBPED->PED_FILCLI,;
					0,;
					0,,,,,,,,,,;
					0,;
					0,;
					TRBPED->PED_ENDCLI})
					nPosMan := Len(aArrayMan)
				EndIf
			EndIf
			//-- Se nao estiver pego apenas os valores do item marcado
			nPesoItem  := TRBPED->PED_PESO
			nValorItem := TRBPED->PED_VALOR
			nVolItem   := TRBPED->PED_VOLUM
			nQtdItem   := TRBPED->PED_QTDLIB
			//-- Procura e marca Rota --//
			If  (nC1:=aScan(aArrayRota,{|x|x[3] == cRota .And. x[1] .And. !x[2]}))>0
				aArrayRota[nC1,2] := .T.
			EndIf
			//-- Procura e marca Zona --//
			If  (nC1:=aScan(aArrayZona,{|x|x[3]+x[4] == cRota+cZona .And. x[1] .And. !x[2]}))>0
				aArrayZona[nC1,2] := .T.
			EndIf
			//-- Procura e marca Setor --//
			If  (nC1:=aScan(aArraySetor,{|x|x[3]+x[4]+x[5] == cRota+cZona+cSetor .And. x[1] .And. !x[2]}))>0
				aArraySetor[nC1,2] := .T.
			EndIf
			//-- Verifico se a montagem e por item e se esta ativo a marcacao de todos os itens do pedido automatica
			If lPedMark .Or. lAllMark
				If (mv_par06 == 2 .And. lPedMark)
					cPedido := TRBPED->(PED_FILORI+PED_PEDIDO)
				Else
					cPedido := ""
				EndIf
				TRBPED->(DbSetOrder(1)) //-- PED_FILORI+PED_PEDIDO+PED_ITEM+PED_SEQLIB+PED_CODCLI+PED_LOJA
				If TRBPED->(MsSeek(cPedido))
					While TRBPED->(!Eof() .And. (Empty(cPedido) .Or. PED_FILORI+PED_PEDIDO == cPedido))

						SC9->(DbSetOrder(1))
						SC9->(MsSeek(TRBPED->PED_FILORI+TRBPED->PED_PEDIDO+TRBPED->PED_ITEM+TRBPED->PED_SEQLIB))

						//-- Marco todos os itens se o flag estiver ativo
						If (TRBPED->PED_MARCA <> cMarca) .And. Empty(SC9->C9_CARGA)
							cRota  := TRBPED->PED_ROTA
							cZona  := TRBPED->PED_ZONA
							cSetor := TRBPED->PED_SETOR
							TRBPED->PED_MARCA := cMarca
							TRBPED->PED_CARGA := Iif(TRBPED->PED_MARCA == cMarca,cCarga,"ZZZZZZ")
							If  cAlocPer == "S"
								//-- Buscar 1a. Rota disponivel.
								If (nC1 := aScan(aArraySetor,{|x| x[4]+x[5] == cZona+cSetor}))>0
									cRota := aArraySetor[nC1,3]
								EndIf
								TRBPED->PED_ROTA := Iif(TRBPED->PED_MARCA == cMarca, cRota , Space(Len(DA8->DA8_COD)))
							EndIf

							//-- Verifico se existe no array de sequencia e incluo ou excluo caso a opcao escolhida pelo usuario
							cBusca  := TRBPED->(PED_PEDIDO+PED_CODCLI+PED_LOJA+PED_FILORI)
							nPosMan := Ascan(aArrayMan,{|x| x[5]+x[6]+x[7]+x[12] == cBusca})

							//-- Verifico se o pedido foi marcado para inclusao no array de sequencia
							If (TRBPED->PED_MARCA == cMarca)
								If  nPosMan == 0
									AAdd(aArrayMan,{TRBPED->PED_SEQROT,;
									TRBPED->PED_ROTA,;
									TRBPED->PED_ZONA,;
									TRBPED->PED_SETOR,;
									TRBPED->PED_PEDIDO,;
									TRBPED->PED_CODCLI,;
									TRBPED->PED_LOJA,;
									TRBPED->PED_NOME,;
									TRBPED->PED_BAIRRO,;
									TRBPED->PED_MUN,;
									TRBPED->PED_EST,;
									TRBPED->PED_FILORI,;
									TRBPED->PED_FILCLI,;
									0,;
									0,,,,,,,,,,;
									0,;
									0,;
									TRBPED->PED_ENDCLI})
									nPosMan := Len(aArrayMan)
								EndIf
								//-- Se nao estiver pego apenas os valores do item marcado
								nPesoItem  += TRBPED->PED_PESO
								nValorItem += TRBPED->PED_VALOR
								nVolItem   += TRBPED->PED_VOLUM
								nQtdItem   += TRBPED->PED_QTDLIB
								cRota      := TRBPED->PED_ROTA
								cZona      := TRBPED->PED_ZONA
								cSetor     := TRBPED->PED_SETOR
								//-- Procura e marca Rota --//
								If  (nC1:=aScan(aArrayRota,{|x|x[3] == cRota .And. x[1] .And. !x[2]}))>0
									aArrayRota[nC1,2] := .T.
								EndIf
								//-- Procura e marca Zona --//
								If  (nC1:=aScan(aArrayZona,{|x|x[3]+x[4] == cRota+cZona .And. x[1] .And. !x[2]}))>0
									aArrayZona[nC1,2] := .T.
								EndIf
								//-- Procura e marca Setor --//
								If  (nC1:=aScan(aArraySetor,{|x|x[3]+x[4]+x[5] == cRota+cZona+cSetor .And. x[1] .And. !x[2]}))>0
									aArraySetor[nC1,2] := .T.
								EndIf
							EndIf
						EndIf
						//--
						TRBPED->(DbSkip())
					EndDo
				EndIf
			EndIf
			//-- Atualizo no array de carga os dados de volume, peso, valor e ptos de entrega
			aArrayCarga[nPosCarga,CARGA_PESO]   := Transform(Val(aArrayCarga[nPosCarga,CARGA_PESO])   + nPesoItem ,cPictPeso)
			aArrayCarga[nPosCarga,CARGA_VALOR]  := Transform(Val(aArrayCarga[nPosCarga,CARGA_VALOR])  + nValorItem,cPictVal )
			aArrayCarga[nPosCarga,CARGA_VOLUM]  := Transform(Val(aArrayCarga[nPosCarga,CARGA_VOLUM])  + nVolItem  ,cPictVol )
			aArrayCarga[nPosCarga,CARGA_QTDLIB] := Transform(Val(aArrayCarga[nPosCarga,CARGA_QTDLIB]) + nQtdItem  ,cPictVol )
			aArrayCarga[nPosCarga,CARGA_PESCIF] := Transform(Val(aArrayCarga[nPosCarga,CARGA_PESCIF]) + nPesoCIF  ,cPictPeso)
			aArrayCarga[nPosCarga,CARGA_VALCIF] := Transform(Val(aArrayCarga[nPosCarga,CARGA_VALCIF]) + nValorCIF ,cPictVal )
			aArrayCarga[nPosCarga,CARGA_VOLCIF] := Transform(Val(aArrayCarga[nPosCarga,CARGA_VOLCIF]) + nVolCIF   ,cPictVol )
			aArrayCarga[nPosCarga,CARGA_QTDCIF] := Transform(Val(aArrayCarga[nPosCarga,CARGA_QTDCIF]) + nQtdCIF   ,cPictQtde)
			aArrayCarga[nPosCarga,CARGA_PESFOB] := Transform(Val(aArrayCarga[nPosCarga,CARGA_PESFOB]) + nPesoFOB  ,cPictPeso)
			aArrayCarga[nPosCarga,CARGA_VALFOB] := Transform(Val(aArrayCarga[nPosCarga,CARGA_VALFOB]) + nValorFOB ,cPictVal )
			aArrayCarga[nPosCarga,CARGA_VOLFOB] := Transform(Val(aArrayCarga[nPosCarga,CARGA_VOLFOB]) + nVolFOB   ,cPictVol )
			aArrayCarga[nPosCarga,CARGA_QTDFOB] := Transform(Val(aArrayCarga[nPosCarga,CARGA_QTDFOB]) + nQtdFOB   ,cPictQtde)


			aArrayMan[nPosMan][14] += nPesoItem
			aArrayMan[nPosMan][15] += nVolItem
			aArrayMan[nPosMan][25] += nValorItem
			aArrayMan[nPosMan][26] += nQtdItem

			//-- PE permite manipular pedidos de vendas, por exemplo, a sequencia de entrega.
			If  ExistBlock("OM200MRC")
				aRetPE := ExecBlock("OM200MRC",.F.,.F.,{aArrayMan,nPosMan})
				If  ValType(aRetPE)=="A"
					aArrayMan := aRetPE
				EndIf
			EndIf

		ElseIf(TRBPED->PED_MARCA <> cMarca)
			If  cAlocPer == "S"
				TRBPED->PED_ROTA := Space(Len(DA8->DA8_COD))
			EndIf
			//-- Se nao estiver pego apenas os valores do item marcado
			nPesoItem  := TRBPED->PED_PESO
			nValorItem := TRBPED->PED_VALOR
			nVolItem   := TRBPED->PED_VOLUM
			nQtdItem   := TRBPED->PED_QTDLIB
			//-- Pesquisa se existem Pedidos marcados para a Rota / Zona / Setor
			Oms200Rot(aArrayRota,aArrayZona,aArraySetor,cRota,cZona,cSetor,cMarca)
			//-- Verifico se a montagem e por item e se esta ativo a marcacao de todos os itens do pedido automatica
			If lPedMark .Or. lAllMark
				If (mv_par06 == 2 .And. lPedMark)
					cPedido := TRBPED->PED_FILORI+TRBPED->PED_PEDIDO
				Else
					cPedido := ""
				EndIf
				TRBPED->(DbSetOrder(1)) //-- PED_FILORI+PED_PEDIDO+PED_ITEM+PED_SEQLIB+PED_CODCLI+PED_LOJA
				If TRBPED->(MsSeek(cPedido))
					While TRBPED->(!Eof() .And. (Empty(cPedido) .Or. PED_FILORI+PED_PEDIDO == cPedido))
						//-- Marco todos os itens se o flag estiver ativo
						If (TRBPED->PED_MARCA == cMarca)
							cRota  := TRBPED->PED_ROTA
							cZona  := TRBPED->PED_ZONA
							cSetor := TRBPED->PED_SETOR
							TRBPED->PED_MARCA  := "  "
							TRBPED->PED_CARGA  := "ZZZZZZ"
							If  cAlocPer == "S"
								TRBPED->PED_ROTA := Space(Len(DA8->DA8_COD))
							EndIf
							nPesoItem  += TRBPED->PED_PESO
							nValorItem += TRBPED->PED_VALOR
							nVolItem   += TRBPED->PED_VOLUM
							nQtdItem   += TRBPED->PED_QTDLIB
							//-- Pesquisa se existem Pedidos marcados para a Rota / Zona / Setor
							Oms200Rot(aArrayRota,aArrayZona,aArraySetor,cRota,cZona,cSetor,cMarca)
						EndIf
						//--
						TRBPED->(DbSkip())
					EndDo
				EndIf
				lDelMan := .T.
				If lAllMark
					nPosMan := 0
				EndIf
			Else
				lDelMan := .T.
				cPedido := TRBPED->(PED_FILORI+PED_PEDIDO)
				TRBPED->(DbSetOrder(1))  //-- PED_FILORI+PED_PEDIDO+PED_ITEM+PED_SEQLIB+PED_CODCLI+PED_LOJA
				If TRBPED->(MsSeek(cPedido))
					While TRBPED->(!Eof() .And. PED_FILORI+PED_PEDIDO == cPedido)
						If (TRBPED->PED_MARCA == cMarca)
							lDelMan := .F.
							Exit
						EndIf
						TRBPED->(DbSkip())
					EndDo
				EndIf
			EndIf
			//-- Atualizo no array de carga os dados de volume, peso, valor e ptos de entrega
			aArrayCarga[nPosCarga,CARGA_PESO]   := Transform(Val(aArrayCarga[nPosCarga,CARGA_PESO])   - nPesoItem ,cPictPeso)
			aArrayCarga[nPosCarga,CARGA_VALOR]  := Transform(Val(aArrayCarga[nPosCarga,CARGA_VALOR])  - nValorItem,cPictVal )
			aArrayCarga[nPosCarga,CARGA_VOLUM]  := Transform(Val(aArrayCarga[nPosCarga,CARGA_VOLUM])  - nVolItem,cPictVol   )
			aArrayCarga[nPosCarga,CARGA_QTDLIB] := Transform(Val(aArrayCarga[nPosCarga,CARGA_QTDLIB]) - nQtdItem,cPictVol   )
			aArrayCarga[nPosCarga,CARGA_PESCIF] := Transform(Val(aArrayCarga[nPosCarga,CARGA_PESCIF]) - nPesoCIF,cPictPeso  )
			aArrayCarga[nPosCarga,CARGA_QTDCIF] := Transform(Val(aArrayCarga[nPosCarga,CARGA_QTDCIF]) - nQtdCIF,cPictQtde   )
			aArrayCarga[nPosCarga,CARGA_VALCIF] := Transform(Val(aArrayCarga[nPosCarga,CARGA_VALCIF]) - nValorCIF,cPictVal  )
			aArrayCarga[nPosCarga,CARGA_VOLCIF] := Transform(Val(aArrayCarga[nPosCarga,CARGA_VOLCIF]) - nVolCIF,cPictVol    )
			aArrayCarga[nPosCarga,CARGA_PESFOB] := Transform(Val(aArrayCarga[nPosCarga,CARGA_PESFOB]) - nPesoFOB,cPictPeso  )
			aArrayCarga[nPosCarga,CARGA_QTDFOB] := Transform(Val(aArrayCarga[nPosCarga,CARGA_QTDFOB]) - nQtdFOB,cPictQtde   )
			aArrayCarga[nPosCarga,CARGA_VALFOB] := Transform(Val(aArrayCarga[nPosCarga,CARGA_VALFOB]) - nValorFOB,cPictVal  )
			aArrayCarga[nPosCarga,CARGA_VOLFOB] := Transform(Val(aArrayCarga[nPosCarga,CARGA_VOLFOB]) - nVolFOB,cPictVol    )

			If nPosMan > 0
				aArrayMan[nPosMan][14] -= nPesoItem
				aArrayMan[nPosMan][15] -= nVolItem
				aArrayMan[nPosMan][25] -= nValorItem
				aArrayMan[nPosMan][26] -= nQtdItem
			EndIf
			If lDelMan
				If nPosMan > 0
					aDel(aArrayMan,nPosMan)
					aSize(aArrayMan,Len(aArrayMan)-1)
				Else
					aArrayMan := {}
				EndIf
			EndIf
		EndIf
	EndIf
Else

	//-- Escolha da rota / Zona / Setor / Pedido de Vendas
	Do Case

		Case nEscolha == 1 //-- Rotas --//
			//-- Verifico o flag se esta habilitado ou se esta como rota inativa para deixar marcar para geracao
			aArrayRota[oRotas:nAt,2] := Iif((!aArrayRota[oRotas:nAt,2]) .And. (aArrayRota[oRotas:nAt,1]), .T., .F.)
			lMarca := aArrayRota[oRotas:nAt,2]
			cRota  := aArrayRota[oRotas:nAt,3]

			nC0 := aScan(aArrayZona,{|x|x[3] == cRota})
			For nC1 := nC0 To Len(aArrayZona)
				If (aArrayZona[nC1,3] == cRota)
					If (aArrayZona[nC1,1])
						aArrayZona[nC1,2] := lMarca
						cZona  := aArrayZona[nC1,4]
						//-- Procura primeiro setor desta rota + zona e (des)marca setores da zona --//
						nC2 := aScan(aArraySetor,{|x|x[3]+x[4] == cRota+cZona})
						For nC3 := nC2 To Len(aArraySetor)
							If (aArraySetor[nC3,3]+aArraySetor[nC3,4] == cRota+cZona)
								If  aArraySetor[nC3,1]
									aArraySetor[nC3,2] := lMarca
									AAdd(aPesqRota,{cRota, aArraySetor[nC3,4], aArraySetor[nC3,5]})
								EndIf
							EndIf
						Next nC3
					EndIf
				Else
					Exit
				EndIf
			Next nC1

		Case nEscolha == 2 //-- Zonas --//
			//--  Verifico o flag se esta habilitado ou se esta como rota inativa para deixar marcar para geracao
			aArrayZona[oZonas:nAt,2] := Iif((!aArrayZona[oZonas:nAt,2]) .And. (aArrayZona[oZonas:nAt,1]), .T., .F.)
			lMarca := aArrayZona[oZonas:nAt,2]
			cRota  := aArrayZona[oZonas:nAt,3]
			cZona  := aArrayZona[oZonas:nAt,4]
			//-- Procura e (des)marca Rota --//
			If lMarca
				If (nC1:=aScan(aArrayRota,{|x|x[3] == cRota .And. x[1] .And. !x[2]}))>0
					aArrayRota[nC1,2] := .T.
				EndIf
			Else
				If (nC1:=aScan(aArrayZona,{|x|x[3] == cRota .And. x[4] <> cZona .And. x[1] .And. x[2]}))==0
					If (nC1:=aScan(aArrayRota,{|x|x[3] == cRota .And. x[1] .And. x[2]}))>0
						aArrayRota[nC1,2] := .F.
					EndIf
				EndIf
			EndIf
			//-- Procura primeiro setor desta rota + zona e (des)marca Setores da Zona --//
			nC0 := aScan(aArraySetor,{|x|x[3]+x[4] == cRota+cZona})
			For nC1 := nC0 to Len(aArraySetor)
				If (aArraySetor[nC1,3]+aArraySetor[nC1,4] == cRota+cZona)
					If (aArraySetor[nC1,1])
						aArraySetor[nC1,2] := lMarca
						AAdd(aPesqRota,{cRota, cZona, aArraySetor[nC1,5]})
					EndIf
				EndIf
			Next nC1

		Case nEscolha == 3 //-- Setores --//
			//-- Verifico o flag se esta habilitado ou se esta como rota inativa para deixar marcar para geracao
			aArraySetor[oSetores:nAt,2] := Iif((!aArraySetor[oSetores:nAt,2]) .And. (aArraySetor[oSetores:nAt,1]), .T., .F.)
			cRota  := aArraySetor[oSetores:nAt,3]
			cZona  := aArraySetor[oSetores:nAt,4]
			cSetor := aArraySetor[oSetores:nAt,5]
			lMarca := aArraySetor[oSetores:nAt,2]
			AAdd(aPesqRota,{cRota, cZona, cSetor})
			//-- Procura e (des)marca Rota --//
			If  lMarca
				If  (nC1:=aScan(aArrayRota,{|x|x[3] == cRota .And. x[1] .And. !x[2]}))>0
					aArrayRota[nC1,2] := .T.
				EndIf
			Else
				If (nC1:=aScan(aArraySetor,{|x|x[3] == cRota .And. x[5] <> cSetor .And. x[1] .And. x[2]}))==0
					If (nC1:=aScan(aArrayRota,{|x|x[3] == cRota .And. x[1] .And. x[2]}))>0
						aArrayRota[nC1,2] := .F.
					EndIf
				EndIf
			EndIf
			//-- Procura e (des)marca Zona --//
			If  lMarca
				If  (nC1:=aScan(aArrayZona,{|x|x[3]+x[4] == cRota+cZona .And. x[1] .And. !x[2]}))>0
					aArrayZona[nC1,2] := .T.
				EndIf
			Else
				If (nC1:=aScan(aArraySetor,{|x|x[3]+x[4] == cRota+cZona .And. x[5] <> cSetor .And. x[1] .And. !x[2]}))==0
					If (nC1:=aScan(aArrayZona,{|x|x[3]+x[4] == cRota+cZona .And. x[1] .And. x[2]}))>0
						aArrayZona[nC1,2] := .F.
					EndIf
				EndIf
			EndIf
	EndCase

	//-- Se nEscolha < 4 - Selecionado Rota, Setor ou Zona.
	If  cAlocPer == "S"
		cWhile := "PED_ZONA+PED_SETOR"
		nOrder := 5     
		nIndice := 7 //--PED_CODCLI+PED_LOJA
	EndIf
	For nC1 := 1 to Len(aPesqRota)
		cSeekPed := Iif(cAlocPer == "S","",aPesqRota[nC1,1])+aPesqRota[nC1,2]+aPesqRota[nC1,3]
		DbSelectArea("TRBPED")
		If !TRBPED->(MsSeek(cSeekPed))
			TRBPED->(DbSetOrder(nIndice))   //--PED_CODCLI+PED_LOJA
			aSort(aArrayCli,,,{|x,y| x[3]+x[4]+x[5] < y[3]+y[4]+y[5]}) 
			nPosRotAlt := aScan(aArrayCli, {|x|x[3]+x[4]+x[5]=aPesqRota[nC1,1]+aPesqRota[nC1,2]+aPesqRota[nC1,3]})          
			While nPosRotAlt > 0 .And. aArrayCli[nPosRotAlt][3]+aArrayCli[nPosRotAlt][4]+aArrayCli[nPosRotAlt][5] == aPesqRota[nC1,1]+aPesqRota[nC1,2]+aPesqRota[nC1,3] 
				If TRBPED->(MsSeek(aArrayCli[nPosRotAlt][1]+aArrayCli[nPosRotAlt][2]))
					While TRBPED->(!Eof()) .And. TRBPED->(PED_CODCLI+PED_LOJA) == aArrayCli[nPosRotAlt][1]+aArrayCli[nPosRotAlt][2]
						If TRBPED->(PED_ZONA+PED_SETOR) <> aPesqRota[nC1,2]+aPesqRota[nC1,3] 
							RecLock("TRBPED",.F.)
							TRBPED->PED_ZONA := aPesqRota[nC1,2]
							TRBPED->PED_SETOR:= aPesqRota[nC1,3] 
							MsUnlock()
						EndIf
					   TRBPED->(DbSkip())                   
					EndDo                   
				EndIf               
				If nPosRotAlt < Len(aArrayCli) 
					nPosRotAlt++
				Else
					Exit                    
				EndIf
			EndDo
			TRBPED->(DbSetOrder(nOrder))
			TRBPED->(MsSeek(cSeekPed))      
		EndIf

		While TRBPED->(!Eof() .And. &cWhile == cSeekPed)
			//-- Nao desmarcar pedido selecionados por outra Rota
			If  cAlocPer == "S" .And. !lMarca .And. TRBPED->PED_ROTA <> cRota
				TRBPED->(DbSkip())
				Loop
			EndIf

			//-- Verifico Flag do pedido
			If (TRBPED->PED_GERA == "N")

				lSomaCarga := Iif(TRBPED->PED_MARCA == cMarca,.F.,.T.)
				lAbatCarga := Iif(TRBPED->PED_MARCA <> cMarca,.F.,.T.)

				RecLock("TRBPED",.F.)
				TRBPED->PED_MARCA := Iif(lMarca, cMarca, "  ")
				TRBPED->PED_CARGA := Iif(lMarca, cCarga, "ZZZZZZ")
				If  cAlocPer == "S"
					TRBPED->PED_ROTA := Iif(lMarca, cRota, Space(Len(DA8->DA8_COD)))
				EndIf
				MsUnlock()

				//-- Verifico se existe no array de sequencia e incluo ou excluo caso a opcao escolhida pelo usuario
				cBusca  := TRBPED->(PED_PEDIDO+PED_CODCLI+PED_LOJA+PED_FILORI)
				nPosMan := Ascan(aArrayMan,{|x| x[5]+x[6]+x[7]+x[12] == cBusca})

				//-- Verifico se o pedido foi marcado para inclusao no array de sequencia
				If (TRBPED->PED_MARCA == cMarca)
					nMultiplic := 1
					If  nPosMan == 0
						AAdd(aArrayMan,{TRBPED->PED_SEQROT,;
						TRBPED->PED_ROTA,;
						TRBPED->PED_ZONA,;
						TRBPED->PED_SETOR,;
						TRBPED->PED_PEDIDO,;
						TRBPED->PED_CODCLI,;
						TRBPED->PED_LOJA,;
						TRBPED->PED_NOME,;
						TRBPED->PED_BAIRRO,;
						TRBPED->PED_MUN,;
						TRBPED->PED_EST,;
						TRBPED->PED_FILORI,;
						TRBPED->PED_FILCLI,;
						TRBPED->PED_PESO,;
						TRBPED->PED_VOLUM,,,,,,,,,,;
						TRBPED->PED_VALOR,;
						TRBPED->PED_QTDLIB,;
						TRBPED->PED_ENDCLI})
					ElseIf lSomaCarga
						aArrayMan[nPosMan][14] += TRBPED->PED_PESO
						aArrayMan[nPosMan][15] += TRBPED->PED_VOLUM
						aArrayMan[nPosMan][26] += TRBPED->PED_QTDLIB
					EndIf

					//-- PE permite manipular pedidos de vendas, por exemplo, a sequencia de entrega.
					If  lOM200MRC
						aRetPE := ExecBlock("OM200MRC",.F.,.F.,{aArrayMan,nPosMan})
						If  ValType(aRetPE)=="A"
							aArrayMan := aRetPE
						EndIf
					EndIf

				ElseIf (TRBPED->PED_MARCA <> cMarca)
					nMultiplic := -1
					If nPosMan > 0
						aDel(aArrayMan,nPosMan)
						aSize(aArrayMan,Len(aArrayMan)-1)
					EndIf
				EndIf
				//-- Atualizo no array de carga os dados de volume, peso, valor e ptos de entrega
				If (lSomaCarga .And. nMultiplic==1) .Or. (lAbatCarga .And. nMultiplic==-1)
					aArrayCarga[nPosCarga,CARGA_PESO]   := Transform(Val(aArrayCarga[nPosCarga,CARGA_PESO])   + (nMultiplic * TRBPED->PED_PESO),  cPictPeso)
					aArrayCarga[nPosCarga,CARGA_VALOR]  := Transform(Val(aArrayCarga[nPosCarga,CARGA_VALOR])  + (nMultiplic * TRBPED->PED_VALOR), cPictVal)
					aArrayCarga[nPosCarga,CARGA_VOLUM]  := Transform(Val(aArrayCarga[nPosCarga,CARGA_VOLUM])  + (nMultiplic * TRBPED->PED_VOLUM), cPictVol)
					aArrayCarga[nPosCarga,CARGA_QTDLIB] := Transform(Val(aArrayCarga[nPosCarga,CARGA_QTDLIB]) + (nMultiplic * TRBPED->PED_QTDLIB),cPictQtde)
				EndIf
			EndIf
			TRBPED->(DbSkip())
		EndDo
	Next nC1
EndIf

If !Empty(aVisErr)
	TmsMsgErr(aVisErr)
	aVisErr := {}
EndIf

//-- Calculo sequencia de entrega
If GetNewPar("MV_SEQENT","1") == "1" //-- Sequencia + Rota + Pedido
	aArrayMan := aSort(aArrayMan,,,{|x,y| x[1]+x[2]+x[5] < y[1]+y[2]+y[5]})
Else //-- Rota + Sequencia + Pedido
	aArrayMan := aSort(aArrayMan,,,{|x,y| x[2]+x[1]+x[5] < y[2]+y[1]+y[5]})
EndIf

//-- Calculo janela de entregas dos clientes da carga
 Oms200Time(cHrStart,dDtStart,aArrayMan,aArrayCarga[nPosCarga,CARGA_VEIC],12,6,7,2,3,4,14,15,16,17,18,19,20)
//-- Retirado: Efetuado na confirmacao da montagem da carga.

//-- Calculo pontos de entrega
For nC1 := 1 to Len(aArrayMan)
	If (Ascan(aArrayPto,{|x| x[1]+x[2]+x[3] == aArrayMan[nC1,6]+aArrayMan[nC1,7]+aArrayMan[nC1,13]}) == 0)
		AAdd(aArrayPto, {aArrayMan[nC1,6],aArrayMan[nC1,7],aArrayMan[nC1,13]})
	EndIf
Next nC1
aArrayCarga[nPosCarga,CARGA_PTOENT] := StrZero(Len(aArrayPto),6)

//-- Posiciono no registro inicial do arquivo de trabalho
RestArea( aAreaTRB )
RestArea( aArea    )

If !l200Auto
	oRotas:lDisablePaint        := .F.
	oZonas:lDisablePaint        := .F.
	oSetores:lDisablePaint      := .F.
	oMark:oBrowse:lDisablePaint := .F.
	oCargas:Refresh()
	oRotas:Refresh()
	oZonas:Refresh()
	oSetores:Refresh()
	oMark:oBrowse:Refresh(.T.)
Endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OmsCarregaºAutor  ³DL                  º Data ³  12/22/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Gera carregamento                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aArrayCarga - Array  de cargas passado por referencia      º±±
±±º          ³ aArrayRota  - Array  de rotas  passado por referencia      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OmsCarrega(oEnable,oDisable,oMarked,oNoMarked,cMarca,aArrayCarga,aArrayRota,aArrayZona,aArraySetor,aArrayMan,cHrStart,dDtStart,nSaveSx8,cGvCodOper,cGvNoProc,cGvPedComOp,aHeaderAdt,aColsAdt,cDakTransp,aArrayMod,cDAKTpOp,cDAKClFr,aCampos,aArrayTipo,oAllMark)
Local aArrayGera := {}
Local aHoras     := {}
Local cCarga     := ""
Local cVeiculo   := ""
Local cVeiculo2  := ""
Local cVeiculo3  := ""
Local cMotorista := ""
Local cAjuda1    := ""
Local cAjuda2    := ""
Local cAjuda3    := ""
Local cRota      := ""
Local cEndereco  := ""
Local cEndPad    := ""
Local cCliente   := ""
Local cLoja      := ""
Local cQuery     := ""
Local cAliasSC9  := "SC9"
Local cGrpCarga  := ""
Local aAreaTRB   := TRBPED->(GetArea())
Local nPosRota   := 0
Local nPosZona   := 0
Local nPosSetor  := 0
Local nPosCarga  := Ascan(aArrayCarga,{|x| x[CARGA_ENABLE] == .T.})
Local nTipoOper  := OsVlEntCom()
Local lIntWms    := IntWms()
Local nZona      := 0
Local nSetor     := 0
Local nRota      := 0
Local nC         := 0
Local nRejeitados:= 0
Local lProcessa  := .T.
Local lRetPE     := .T.
Local lEndeWMS   := .F.
Local lRefresh   := .F.
Local lOms200Ok  := ExistBlock("OM200OK")
Local lOms200Fim := ExistBlock("OM200FIM")
Local lOS200PC9  := ExistBlock("OS200PC9")
Local lOM200CAR  := ExistBlock("OM200CAR")
Local cRetPE     := ""
Local cAlocPer   := SuperGetMv("MV_ALOCPER",.F.,"N")
Local cCpoCapac  := IIf(SuperGetmv("MV_OMSCAPA",.F.,"1")=="1","DA3_CAPACN","DA3_CAPACM")
Local nCapac     := 0
Local nRecSC9    := 0
Local cCplInt    := SuperGetMv("MV_CPLINT",.F.,"2") 
Local lAgrUBS    := SuperGetMV("MV_AGRUBS",.F.,.F.)

Default cGvCodOper  := ""
Default cGvNoProc   := ""
Default cGvPedComOp := ""
Default cDakTransp  := Criavar("A4_COD",.F.)

If  Len( aArrayMan ) == 0
	Help(" ",1,"OMSPEDMARK") //Não existem pedidos selecionados para a visualização
	lProcessa := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico se existe carga disponivel aberta³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  lProcessa
	If  nPosCarga == 0
		Help(" ",1,"DLACGDISP") //Nao existe carga disponivel aberta
		lProcessa := .F.
	EndIf
EndIf

If HasTemplate("DCLEST") .And. !Empty(SuperGetMv("MV_COMBUS")) .And. Empty(cDakTransp)
	Help(" ",1,"OBRIGATORIO",,STR0267,3,1) //Campo Tranportadora Obrigatório
	lProcessa := .F.
EndIf

If  lProcessa
	cCarga     := aArrayCarga[nPosCarga,CARGA_COD]
	cVeiculo   := aArrayCarga[nPosCarga,CARGA_VEIC]
	cVeiculo2  := aArrayCarga[nPosCarga,CARGA_VEI2]
	cVeiculo3  := aArrayCarga[nPosCarga,CARGA_VEI3]
	cMotorista := aArrayCarga[nPosCarga,CARGA_MOTOR]
	cAjuda1    := aArrayCarga[nPosCarga,CARGA_AJUD1]
	cAjuda2    := aArrayCarga[nPosCarga,CARGA_AJUD2]
	cAjuda3    := aArrayCarga[nPosCarga,CARGA_AJUD3]
	
	If l200Auto
		xArrCarga := aClone(aArrayCarga)
	EndIf

	//-- Calculo janela de entregas dos clientes da carga
	Oms200Time(cHrStart,dDtStart,aArrayMan,aArrayCarga[nPosCarga,CARGA_VEIC],12,6,7,2,3,4,14,15,16,17,18,19,20)

	If !Empty(cVeiculo)
		aHoras := { aArrayMan[1][19],;
					aArrayMan[1][16],;
					aArrayMan[Len(aArrayMan)][20],;
					IntToHora(HoraToInt(aArrayMan[Len(aArrayMan)][16],2)+HoraToInt(aArrayMan[Len(aArrayMan)][17],4),2) }
		If !OmsVeiDisp(cVeiculo,aHoras[1],aHoras[2],aHoras[3],aHoras[4])
			Help(" ",1,"OMSVEIEMP") //Veículo já empenhado em outra carga ou viagem.
			lProcessa := .F.
		EndIf
		If !OmsVeiDisp(cVeiculo2,aHoras[1],aHoras[2],aHoras[3],aHoras[4])
			Help(,1,"OMSVEI2EMP",,STR0268,1,0,,,,,,{STR270,STR0271}) //Veículo já empenhado em outra carga ou viagem. // Favor selecionar outro veículo disponível // para entrega.
			lProcessa := .F.
		EndIf
		If !OmsVeiDisp(cVeiculo3,aHoras[1],aHoras[2],aHoras[3],aHoras[4])
			Help(,1,"OMSVEI3EMP",,STR0269,1,0,,,,,,{STR270,STR0271}) //Veículo já empenhado em outra carga ou viagem. // Favor selecionar outro veículo disponível // para entrega.
			lProcessa := .F.
		EndIf
	EndIf
	//-- Verifico se o total da carga esta fechado com a capacidade do caminhao se parametro considerar restricoes
	If lProcessa .And. !Empty(cVeiculo)
		Pergunte("OMS200",.F.) //Parametro da Montagem de Cargas
		If  mv_par05 == 1
			DA3->(DbSetOrder(1))
			If  DA3->(MsSeek(xFilial("DA3")+cVeiculo))
				nCapac := DA3->(FieldGet(FieldPos(cCpoCapac)))
				If  (Val(aArraycarga[oCargas:nAt,CARGA_PESO])   > nCapac).Or.;
					(Val(aArrayCarga[oCargas:nAt,CARGA_VOLUM])  > DA3->DA3_VOLMAX).Or.;
					(Val(aArrayCarga[oCargas:nAt,CARGA_PTOENT]) > DA3->DA3_LIMMAX)
					Help(" ",1,"OMSULTCARG") //Caminhao nao suporta carga montada
					lProcessa := .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico o numero de rotas que existem na carga para³
//³a escolha de apenas uma caso haja mais do que uma   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  lProcessa
	If !Oms200ARota(@aArrayMan)
		lProcessa := .F.
	EndIf
EndIf

If lProcessa
	If lIntWms
		If !Oms200EPad(@aArrayMan,@cEndereco,@lEndeWMS)
			lProcessa := .F.
		EndIf
	EndIf
EndIf

//-- Ponto de entrada antes da geracao da carga, permitindo ao usuario interferir na geracao da carga
If  lOms200Ok .And. lProcessa
	lRetPE := ExecBlock("OM200OK",.F.,.F.,{ aArrayMan, aArrayCarga, nPosCarga})
	lProcessa := If(ValType(lRetPE)=="L", lRetPE, lProcessa)
EndIf

//-- Se ok confirmo geracao da carga
If  lProcessa
	
	//-- Armazena variável com os tipos de carga marcados
	aEval(aArrayMod,{|aArray|Iif(aArray[1],cGrpCarga += Iif(!Empty(cGrpCarga),",'"+aArray[2]+"'","'"+aArray[2]+"'"),)})
	
	Begin Transaction
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Prepara array para a funcao de geracao                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nC := 1 to Len(aArrayMan)
			cAliasSC9 := "QRYSC9"
			cQuery := " SELECT SC9.C9_FILIAL,"
			cQuery +=        " SC9.C9_PEDIDO,"
			cQuery +=        " SC9.C9_ITEM,"
			cQuery +=        " SC9.C9_SEQUEN,"
			cQuery +=        " SC9.C9_CARGA,"
			cQuery +=        " SC9.C9_CLIENTE,"
			cQuery +=        " SC9.C9_LOJA,"
			cQuery +=        " SC9.C9_ENDPAD," 
			cQuery +=        " SC9.R_E_C_N_O_ RECSC9, "
			cQuery +=        " SC5.R_E_C_N_O_ RECSC5"
			cQuery +=  " FROM "+RetSqlName("SC9")+" SC9"
			cQuery += " INNER JOIN "+RetSqlName('SC5')+" SC5"
			cQuery +=    " ON SC5.C5_FILIAL  = '"+xFilial('SC5')+"' "
			cQuery +=   " AND SC5.C5_NUM     = SC9.C9_PEDIDO"
			cQuery +=   " AND SC5.D_E_L_E_T_ = ' '"
			cQuery += " INNER JOIN "+RetSqlName("SB1")+" SB1"
			If  nTipoOper == 1
				cQuery += " ON SB1.B1_FILIAL = '"+xFilial("SB1")+"'"
			Else
				cQuery += " ON SB1.B1_FILIAL = " +OsFilQry("SB1","SC9.C9_FILIAL")
			EndIf
			cQuery +=   " AND SB1.B1_COD = SC9.C9_PRODUTO"
			cQuery +=   " AND SB1.B1_TIPCAR IN ("+Iif(!Empty(cGrpCarga),cGrpCarga,"' '")+")"
			cQuery +=   " AND SB1.D_E_L_E_T_ = ' '"
			If !l200Auto
				cQuery += " INNER JOIN "+__oTmpTab:GetRealName()+" TRBPED"
				cQuery +=    " ON TRBPED.PED_FILORI = SC9.C9_FILIAL"
				cQuery +=   " AND TRBPED.PED_PEDIDO = SC9.C9_PEDIDO"
				If MV_PAR06 == 2
					cQuery +=   " AND TRBPED.PED_ITEM   = SC9.C9_ITEM"
					cQuery +=   " AND TRBPED.PED_SEQLIB = SC9.C9_SEQUEN"
				EndIf
				cQuery +=   " AND TRBPED.PED_MARCA  = '"+cMarca+"'"
			EndIf
			cQuery += " WHERE SC9.C9_FILIAL = '"+aArrayMan[nC,12]+"'"
			cQuery +=   " AND SC9.C9_PEDIDO = '"+aArrayMan[nC, 5]+"'"
			If !l200Auto
				cQuery += " AND SC9.C9_BLCRED = '"+Space(Len(SC9->C9_BLCRED))+"'"
				If !lAgrUBS
					cQuery += " AND SC9.C9_BLEST  = '"+Space(Len(SC9->C9_BLEST)) +"'"
				EndIf
			EndIf
			cQuery +=    " AND SC9.D_E_L_E_T_ = ' '"
			// Permite alterar query dos pedidos na Montagem da Carga
			If lOM200CAR
				cRetPE := ExecBlock("OM200CAR",.F.,.F.,{ cQuery , 1 })
				cQuery := If(ValType(cRetPE)=="C", cRetPE, cQuery)
			EndIf
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasSC9,.F.,.T.)
			While !(cAliasSC9)->(Eof())

				nRecSC9 := (cAliasSC9)->RECSC9

				// Verifica se não possui carga gerada
				If !Empty((cAliasSC9)->C9_CARGA)
					nRejeitados += 1
					(cAliasSC9)->(DbSkip())
					Loop
				EndIf
				
				// Tenta realizar lock do pedido de venda
				SC5->(DbGoTo((cAliasSC9)->RECSC5))
				If !SoftLock("SC5")
					nRejeitados += 1
					(cAliasSC9)->(DbSkip())
					Loop
				EndIf

				// Ponto de entrada para validar itens do Pedido de Venda
				If lOS200PC9
					lRetPE := ExecBlock("OS200PC9",.F.,.F.,{cAliasSC9})
					If ValType(lRetPE) == "L" .And. !lRetPE
						(cAliasSC9)->(DbSkip())
						Loop
					EndIf
				EndIf
				
				// Gera array contendo os pedidos para inclusao na carga gerada
				If nTipoOper == 3
					//-- Amarracao Codigo Cliente x Codigo Operador Logistico
					DCK->(DbSetOrder(2)) //DCK_FILIAL+DCK_CODCLI+DCK_LOJCLI
					If  DCK->(MsSeek(xFilial("DCK")+(cAliasSC9)->C9_CLIENTE+(cAliasSC9)->C9_LOJA))
						cCliente := DCK->DCK_CODOPL
						cLoja    := DCK->DCK_LOJOPL
					Else
						cCliente := (cAliasSC9)->C9_CLIENTE
						cLoja    := (cAliasSC9)->C9_LOJA
					EndIf
				Else
					cCliente := (cAliasSC9)->C9_CLIENTE
					cLoja    := (cAliasSC9)->C9_LOJA
				EndIf
				
				// Usa endereco padrao do pedido se sem endereco retornado (Oms200EPad)
				If lIntWms .And. Empty(cEndPad)
					cEndPad := (cAliasSC9)->C9_ENDPAD
				Else
					cEndPad := cEndereco
				EndIf

				AAdd(aArrayGera, {  aArrayMan[nC,1],;           //  1- Sequencia
									aArrayMan[nC,2],;           //  2- Rota
									aArrayMan[nC,3],;           //  3- Zona
									aArrayMan[nC,4],;           //  4- Setor
									(cAliasSC9)->C9_PEDIDO,;    //  5- Pedido
									(cAliasSC9)->C9_ITEM,;      //  6- Item
									cCliente,;                  //  7- Cliente
									cLoja,;                     //  8- Loja
									nRecSC9,;                   //  9- Reg. SC9
									cEndPad,;                   // 10- Endereco padrao
									(cAliasSC9)->C9_FILIAL,;    // 11- Filial Pedido
									aArrayMan[nC][13],;         // 12- Filial Cliente
									aArrayMan[nC][16],;         // 13- Hora chegada
									aArrayMan[nC][17],;         // 14- Time Service
									aArrayMan[nC][19],;         // 15- Data chegada
									aArrayMan[nC][20],;         // 16- Data saida
									aArrayMan[nC][23],;         // 17- Valor do Frete
									aArrayMan[nC][24] })        // 18- Frete Autonomo

				(cAliasSC9)->(DbSkip())
			EndDo
			(cAliasSC9)->(DbCloseArea())
		Next nC

		If Len(aArrayGera) == 0
			MsgAlert(STR0277)  //Não foi possível gerar a carga. Todos os pedidos selecionados encontram-se reservados por outros processos.
			lProcessa := .F.
			lRefresh  := .T.
		ElseIf QtdComp(nRejeitados) > 0
			If !MsgYesNo(STR0278+CRLF+STR0279) //Existem pedidos selecionados que encontram-se reservados por outros processos e não serão incluídos na carga. // Confirma a geração da carga?
				lRefresh  := .T.
				lProcessa := .F.
			EndIf
		EndIf
		
		If lProcessa .And. !l200Auto
			lProcessa := OMSA200IPG(3,cVeiculo,cMotorista,.F.,cCarga,Nil,aArrayMan[1][5],cDakTransp,cDAKTpOp,cDAKClFr)
		EndIf

		If lProcessa .And. Len(aArrayGera) > 0
			//-- Gerar a carga baseado no array
			If IsBlind()
				 Oms200Carga(@aArrayGera,cCarga,Nil,cVeiculo,cMotorista,cAjuda1,cAjuda2,cAjuda3,cHrStart,dDtStart,nSaveSx8,,cGvCodOper,cGvNoProc,cGvPedComOp,aHeaderAdt,aColsAdt,cDakTransp,lEndeWMS,cVeiculo2,cVeiculo3,cDAKTpOp,cDAKClFr) 
			Else
				 Processa({||Oms200Carga(@aArrayGera,cCarga,Nil,cVeiculo,cMotorista,cAjuda1,cAjuda2,cAjuda3,cHrStart,dDtStart,nSaveSx8,,cGvCodOper,cGvNoProc,cGvPedComOp,aHeaderAdt,aColsAdt,cDakTransp,lEndeWMS,cVeiculo2,cVeiculo3,cDAKTpOp,cDAKClFr)})
			EndIf
			If !l200Auto
				//-- Integração Protheus x GFE (INCLUSAO)
				If !OMSA200IPG(3,,,.T.,,,,cDakTransp,cDAKTpOp,cDAKClFr)
					DisarmTransaction()
					lProcessa := .F.
				EndIf
			EndIf
		EndIf

		If lProcessa
			//-- Atualiza flags de geracao na markbrowse
			aArrayCarga[nPosCarga,CARGA_ENABLE] := .F.

			For nRota := 1 to Len(aArrayRota)
				If (aArrayRota[nRota,2])
					aArrayRota[nRota,5] := cCarga
				EndIf
				aArrayRota[nRota,1] := .F.
				aArrayRota[nRota,2] := .F.
			Next nRota

			For nZona := 1 to Len(aArrayZona)
				If (aArrayZona[nZona,2])
					aArrayZona[nZona,6] := cCarga
				EndIf
				aArrayZona[nZona,1] := .F.
				aArrayZona[nZona,2] := .F.
			Next nZona

			For nSetor := 1 to Len(aArraySetor)
				If (aArraySetor[nSetor,2])
					aArraySetor[nSetor,7] := cCarga
				EndIf
				aArraySetor[nSetor,1] := .F.
				aArraySetor[nSetor,2] := .F.
			Next nSetor

			DbSelectArea("TRBPED")
			DbGoTop()
			While !Eof()
				//-- Desmarca pedidos selecionados para a carga
				If (TRBPED->PED_MARCA == cMarca)
					TRBPED->PED_GERA  := "S"
					TRBPED->PED_MARCA := "  "
					TRBPED->PED_CARGA := cCarga
				EndIf
				DbSkip()
			EndDo

			//-- Verifico o array de pedidos para ver se sobraram alguns pedidos das rotas para nao desbilitar
			DbSelectArea("TRBPED")
			DbGoTop()
			While !Eof()
				If TRBPED->PED_GERA == "N"
					If cAlocPer == "S"
						//-- Podem existir mais de uma Rota para um mesmo Setor e/ou Zona
						While (nPosSetor := Ascan(aArraySetor,{|x| x[4]+x[5] == TRBPED->PED_ZONA+TRBPED->PED_SETOR .And. x[1] == .F.}))>0
							aArraySetor[nPosSetor,1] := .T.
							If (nPosZona := Ascan(aArrayZona,{|x| x[3]+x[4] == aArraySetor[nPosSetor,3]+aArraySetor[nPosSetor,4] .And. x[1] == .F.}))>0
								aArrayZona[nPosZona,1] := .T.
								If (nPosRota := Ascan(aArrayRota,{|x| x[3] == aArraySetor[nPosSetor,3] .And. x[1] == .F.}))>0
									aArrayRota[nPosRota,1] := .T.
								EndIf
							EndIf
						EndDo
					Else
						If (nPosSetor := Ascan(aArraySetor,{|x| x[3]+x[4]+x[5] == TRBPED->PED_ROTA+TRBPED->PED_ZONA+TRBPED->PED_SETOR .And. x[1] == .F.}))>0
							aArraySetor[nPosSetor,1] := .T.
							If (nPosZona := Ascan(aArrayZona,{|x| x[3]+x[4] == TRBPED->PED_ROTA+TRBPED->PED_ZONA .And. x[1] == .F.}))>0
								aArrayZona[nPosZona,1] := .T.
								If (nPosRota := Ascan(aArrayRota,{|x| x[3] == TRBPED->PED_ROTA .And. x[1] == .F.}))>0
									aArrayRota[nPosRota,1] := .T.
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
				DbSkip()
			EndDo
		EndIf

	End Transaction

	If lProcessa
		If lIntWms
			WmsAvalExe()
		EndIf
	EndIf
	
	//-- Zero o array de sequencia na carga
	If lProcessa
		aArrayMan := {}
	EndIf
	RestArea( aAreaTRB )

	If !l200Auto
		oCargas:Refresh()
		oRotas:Refresh()
		oZonas:Refresh()
		oSetores:Refresh()
		oMark:oBrowse:Refresh()
	EndIf

	If lProcessa
		//-- Ponto de entrada no final do carregamento
		If lOms200Fim
			ExecBlock("OM200FIM",.F.,.F.)
		EndIf
	EndIf

	If !lProcessa .And. lRefresh
		OsA200Refr(aCampos,aArrayCarga,aArrayRota,aArrayZona,aArraySetor,aArrayMod,aArrayTipo,{oCargas,oRotas,oZonas,oSetores},@nSaveSx8,aArrayMan,{oAllMark},@cDakTransp,.F.)
	EndIf

EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Oms200CargaºAutor  ³DL                  º Data ³  01/17/01  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao de geracao de carga                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aArrayMan - Array contendo os pedidos que deve ser gerados º±±
±±º          ³             ja na sequencia de entrega                     º±±
±±º          ³             [1] - Sequencia                                º±±
±±º          ³             [2] - Rota                                     º±±
±±º          ³             [3] - Zona                                     º±±
±±º          ³             [4] - Setor                                    º±±
±±º          ³             [5] - Pedido                                   º±±
±±º          ³             [6] - Cliente                                  º±±
±±º          ³             [7] - Loja                                     º±±
±±º          ³ cCarga    - Numero da carga a ser gerada                   º±±
±±º          ³ cSeqCarga - Sequencia da carga                             º±±
±±º          ³ cVeiculo - Caminhao a ser gerado a carga                   º±±
±±º          ³ cMotorista- Motorista do veiculo                           º±±
±±º          ³ cAjuda1   - Ajudante 1                                     º±±
±±º          ³ cAjuda2   - Ajudante 2                                     º±±
±±º          ³ cAjuda3   - Ajudante 3                                     º±±
±±º          ³ cHrStart  - Hora de inicio de entrega                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Oms200Carga(aArrayGera,cCarga,cSeqCar,cVeiculo,cMotorista,cAjuda1,cAjuda2,cAjuda3,cHrStart,dDtStart,nSaveSx8,aCargaAnt,cGvCodOper,cGvNoProc,cGvPedComOp,aHeaderAdt,aColsAdt,cDakTransp,lEndeWMS,cVeiculo2,cVeiculo3,cDAKTpOp,cDAKClFr)

Local aArrayPto  := {}
Local aArraySeq  := {}
Local aRotas     := {}
Local cBusca     := ""
Local cMay       := ""

Local lGerou     := .F.
Local lOs200DAK  := ExistBlock("OS200DAK")
Local OS200Ger   := ExistBlock("OS200GER")

Local nPtoEntr   := 0
Local nSequencia := 0
Local nC         := 0
Local nSeqInc    := SuperGetMV("MV_OMSENTR" ,.F.,5)
Local lAlocVei   := SuperGetMv("MV_ALOCVEI",.F.,.T.)
//-- Variaveis utilizadas pela funcao wmsexedcf
Local nA         := 0

Local nCols      := 0
Local cIdent     := ""
Local lContVei   := GetMV('MV_CONTVEI',,.F.) // Parametro para verificar se o sistema devera' controlar veiculo/motorista
Local aFieldValue:= {}
Local aStruModel := {}
Local cTransp    := ""
Local lIntGFE    := SuperGetMv("MV_INTGFE",,.F.)
Local lDakTrp    := DAK->( FieldPos( "DAK_TRANSP" ) ) > 0
Local cDakTrp    := ""
Local cCdTpOp    := SuperGetMv("MV_CDTPOP",.F.,"")
Local cCdClFr    := SuperGetMv("MV_CDCLFR",.F.,"")
Local lTpOp      := DAK->( ColumnPos( "DAK_CDTPOP" ) ) > 0 .AND. DAK->( ColumnPos( "DAK_CDCLFR" ) ) > 0

Private cCgcTransp := ""

//--
Default cMotorista  := Criavar( "DA4_COD" ,.F. )
Default cAjuda1     := Criavar( "DAU_COD" ,.F. )
Default cAjuda2     := Criavar( "DAU_COD" ,.F. )
Default cAjuda3     := Criavar( "DAU_COD" ,.F. )
Default cSeqCar     := "01"
Default cHrStart    := "00:00"
Default dDtStart    := dDatabase
Default nSaveSX8    := 0
Default aCargaAnt   := {}
Default cGvCodOper  := ""
Default cGvNoProc   := ""
Default cGvPedComOp := ""
Default aHeaderAdt  := {}
Default aColsAdt    := {}
Default cDakTransp  := Criavar("A4_COD",.F.)
Default lEndeWMS    := .F.
Default cVeiculo2  := ""
Default cVeiculo3  := ""
Default cDAKTpOp   := ""
Default cDAKClFr   := ""

Pergunte("OMS200C",.F.)

//-- Renumera a sequencia de entrega considerando intervalo conforme parametro: MV_OMSENTR
nSeqInc := IIF(nSeqInc > 0,nSeqInc,5)

If lDakTrp
	cDakTrp := Criavar( "DAK_TRANSP", .F.)
EndIf

aVisErr := {}
//-- Reordeno o array pois o usuario pode nao ter solicitado a visualizacao ordenada
For nC := 1 to Len(aArrayGera)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calculo pontos de entrega³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (Ascan(aArrayPto,{|x| x[1]+x[2]+x[3] == aArrayGera[nC,7]+aArrayGera[nC,8]+aArrayGera[nC,11]}) == 0)
		AAdd(aArrayPto, {aArrayGera[nC,7],aArrayGera[nC,8],aArrayGera[nC,11]})
	EndIf

	If (Ascan(aArraySeq,{|x| x[1]+x[2] == aArrayGera[nC,11]+aArrayGera[nC,5]}) == 0)
		nSequencia += nSeqInc
		AAdd(aArraySeq,{ aArrayGera[nC,11],aArrayGera[nC,5] })
	EndIf

	aArrayGera[nC,1] := StrZero(nSequencia,6)

Next nC

nPtoEntr := Len(aArrayPto)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico se tenho um numero de carga pre-definido ou se ³
//³terei que gerar                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCarga := Iif(cCarga == Nil, CriaVar("DAK_COD",.T.),cCarga)

DbSelectArea("DAK")
cMay := "DAK"+ Alltrim(xFilial("DAK"))
DAK->(DbSetOrder(1))
While ( DbSeek(xFilial("DAK")+cCarga) .or. !MayIUseCode(cMay+cCarga) )
	cCarga := Soma1(cCarga,Len(DAK->DAK_COD))
EndDo

ProcRegua(Len(aArrayGera))

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Gera o Arquivo DAK.                                         ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("DAK")
RecLock("DAK",.T.)
DAK->DAK_COD    := cCarga
DAK->DAK_SEQCAR := cSeqCar
DAK->DAK_FILIAL := xFilial("DAK")
DAK->DAK_ROTEIR := If(Len(aArrayGera)>0,aArrayGera[Len(aArrayGera),2],"")
DAK->DAK_CAMINH := cVeiculo
If DAK->(FieldPos("DAK_VEIC2")) > 0
	DAK->DAK_VEIC2  := cVeiculo2
	DAK->DAK_VEIC3  := cVeiculo3
EndIf
DAK->DAK_MOTORI := cMotorista
DAK->DAK_AJUDA1 := cAjuda1
DAK->DAK_AJUDA2 := cAjuda2
DAK->DAK_AJUDA3 := cAjuda3
DAK->DAK_DATA   := dDtStart
DAK->DAK_HORA   := Time()
DAK->DAK_PESO   := 0
DAK->DAK_CAPVOL := 0
DAK->DAK_PTOENT := 0
DAK->DAK_VALOR  := 0
DAK->DAK_JUNTOU := "MANUAL"
DAK->DAK_FLGUNI := "2"
DAK->DAK_FEZNF  := "2"
DAK->DAK_ACECAR := "2"
DAK->DAK_ACEFIN := "2"
DAK->DAK_ACEVAS := "2"
DAK->DAK_HRSTAR := cHrStart
If lDakTrp
	DAK->DAK_TRANSP := cDakTransp
EndIf

If lTpOp
	If !Empty(cDAKTpOp)
		DAK->DAK_CDTPOP := cDAKTpOp
	Else
		DAK->DAK_CDTPOP := cCdTpOp
	EndIf   
	If !Empty(cDAKClFr)
		DAK->DAK_CDCLFR := cDAKClFr
	Else
		DAK->DAK_CDCLFR := cCdClFr
	EndIF
EndIf

MsUnlock()

DAK->(FkCommit())

//-- PE apos a geracao da carga
If  lOs200Dak
	ExecBlock("OS200DAK",.F.,.F.)
EndIf

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Gera o Arquivo DAI e atualizo os acumuladores do DAK        ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nSequencia := 1 to Len(aArrayGera)

	IncProc()

	aRotas := {}

	//Tratamento pois existe a possibilidade de nao existir o SC9
	If aArrayGera[nSequencia,9] > 0

		SC9->(DbGoTo(aArrayGera[nSequencia,9]))

		xCarga := SC9->C9_CARGA
		xSeqCar:= SC9->C9_SEQCAR

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o SC9 com os dados da carga gerada                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SC9")
		Reclock("SC9",.F.)
		C9_CARGA   := cCarga
		C9_SEQCAR  := cSeqCar
		C9_SEQENT  := aArrayGera[nSequencia,1]
		If SC9->C9_STSERV != '3'
		   C9_ENDPAD  := aArrayGera[nSequencia,10]
		EndIf
		MsUnlock()
		
		If mv_par01 == 1
			SC5->(DbSetOrder(1))
			If  SC5->(MsSeek(xFilial("SC5")+SC9->C9_PEDIDO)) .And. !Empty(cVeiculo)
				RecLock('SC5',.F.)
				SC5->C5_VEICULO := cVeiculo
				MsUnlock()
			Else
				cVeiculo := SC5->C5_VEICULO
			EndIf
		EndIf
	EndIf
//-- Avalia o SC9 para inclusao do DAI
//-- Array com os dados da roteirizacao
//   [01] Codigo da Rota
//   [02] Codigo da Zona
//   [03] Codigo do Setor
//   [04] Motorista
//   [05] Caminhao
//   [06] Ajudante 1
//   [07] Ajudante 2
//   [08] Ajudante 3
//   [09] Hora chegada
//   [10] Time Service
//   [11] Data chegada
//   [12] Data saida
//   [13] Hora de inicio de entrega
//   [14] Valor do Frete (DAI_VALFRE)*
//   [15] Frete Autonomo (DAI_FREAUT)*


	AAdd( aRotas ,aArrayGera[nSequencia,2]  )
	AAdd( aRotas ,aArrayGera[nSequencia,3]  )
	AAdd( aRotas ,aArrayGera[nSequencia,4]  )
	AAdd( aRotas ,cVeiculo                  )
	AAdd( aRotas ,cMotorista                )
	AAdd( aRotas ,cAjuda1                   )
	AAdd( aRotas ,cAjuda2                   )
	AAdd( aRotas ,cAjuda3                   )
	AAdd( aRotas ,aArrayGera[nSequencia,13] )
	AAdd( aRotas ,aArrayGera[nSequencia,14] )
	AAdd( aRotas ,aArrayGera[nSequencia,15] )
	AAdd( aRotas ,aArrayGera[nSequencia,16] )
	AAdd( aRotas ,cHrStart)
	lGerou := .T.

	//-- Inclui o item do SC9 na nova carga
	MaAvalSC9("SC9",7,,,,,,aRotas)

	//----------------------------------------------------------------------------------------------------------
	// Posicionamento no item do pedido de venda para buscar a TES informada e consistir atualização de estoque
	//----------------------------------------------------------------------------------------------------------
	dbSelectArea("SC6")
	If !(xFilial("SC6")==SC6->C6_FILIAL .And.;
			SC6->C6_NUM==SC9->C9_PEDIDO .And.;
			SC6->C6_ITEM==SC9->C9_ITEM .And.;
			SC6->C6_PRODUTO==SC9->C9_PRODUTO)
		dbSetOrder(1)
		MsSeek(xFilial("SC6")+SC9->(C9_PEDIDO+C9_ITEM+C9_PRODUTO))
	EndIf
	dbSelectArea("SF4")
	dbSetOrder(1)
	MsSeek(xFilial("SF4")+SC6->C6_TES)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera o Servico de WMS na montagem da Carga                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SF4->F4_ESTOQUE=="S" .And. IntWms(SC9->C9_PRODUTO) .And. !Empty(SC9->C9_SERVIC)
		SC5->(DbSetOrder(1))
		If SC5->(MsSeek(xFilial("SC5")+SC9->C9_PEDIDO))
			//-- 1=no Pedido;2=na Montagem da Carga;3=na Unitizacao da Carga
			If SC5->C5_GERAWMS == '2'
				WmsIntPed(SC9->(Recno()))
			ElseIf SC5->C5_GERAWMS == '1' .And. lEndeWMS
				WmsEndDCF(SC9->C9_ENDPAD,.F.)
			EndIf
		EndIf
	EndIf

	If lDakTrp .And. !Empty(cDakTransp)
		If SC5->(MsSeek(xFilial("SC5")+ aArrayGera [nSequencia,5]))
			RecLock('SC5',.F.)
			SC5->C5_TRANSP := cDakTransp
			MsUnlock()
		EndIf
	EndIf

Next nSequencia

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Reserva o veiculo                                           ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  lAlocVei
	If !Empty(cVeiculo)
		OsVAgenda(cCarga,cSeqCar,cVeiculo,1)
	EndIf
	If DAK->(FieldPos("DAK_VEIC2")) > 0
		If !Empty(cVeiculo2)
			OsVAgenda(cCarga,cSeqCar,cVeiculo2,1)
		EndIf
		If !Empty(cVeiculo3)
			OsVAgenda(cCarga,cSeqCar,cVeiculo3,1)
		EndIf
	EndIf
EndIf

If  lGerou
	While ( GetSx8Len() > nSaveSx8 )
		ConfirmSX8()
	EndDo
Else
	While ( GetSx8Len() > nSaveSx8 )
		RollBackSX8()
	EndDo
EndIf

//-- PE aCpos a geracao da carga e itens de carga
If  OS200Ger
	ExecBlock("OS200GER",.F.,.F.)
EndIf

If lIntGFE .And. FindFunction("MaEnvEAI")
	cTransp     := Posicione('SC5',1,xFilial('SC5')+Posicione("DAI",1,xFilial("DAI")+cCarga+cSeqCar,"DAI_PEDIDO"),'C5_TRANSP')
	cCgcTransp  := Posicione('SA4',1,xFilial('SA4')+cTransp,'A4_CGC')

	If !Empty(cTransp)
		aFieldValue := { { "DAK_CDTPOP", { || SuperGetMv("MV_CDTPOP",.F.,"")} },;
						 { "DAK_CGCTRA", { || cCGCTransp                    } } }

		Aadd(aStruModel, { "DAK", "OMSA200_DAK", NIL, NIL, NIL, aFieldValue } )
		MaEnvEAI(,,3,"OMSA200",aStruModel)
	EndIf
ElseIf FindFunction("MaEnvEAI")
	Aadd(aStruModel, { "DAK", "OMSA200_DAK", NIL, NIL, NIL, aFieldValue } )
	MaEnvEAI(,,3,"OMSA200",aStruModel)
EndIf
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OmsAbreCargaºAutor  ³DL                  º Data ³ 12/26/00  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Abre Carga Disponivel                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aArrayCarga - Array  de cargas passado por referencia      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OmsAbreCarga(oEnable, oDisable, aArrayCarga ,nSaveSx8, aHeaderAdt, aColsAdt, cDakTransp,aArrayRota,aArrayZona,aArraySetor)
Local cCarga    := ""
Local cPictVal  := "99999999." + Replicate("9",TamSx3("DAK_VALOR")[2])
Local cPictVol  := "99999999." + Replicate("9",TamSx3("DAK_CAPVOL")[2])
Local cPictPeso := "99999999." + Replicate("9",TamSx3("DAK_PESO")[2])
Local cPictQtde := "99999999." + Replicate("9",TamSx3("C9_QTDLIB")[2])
Local nC        := 0
Local lOpen     := .T.
Local bLineSav  := oCargas:bLine
Local bLinSRot  := oRotas:bLine
Local bLinSZon  := oZonas:bLine
Local bLinSSet  := oSetores:bLine 
Local _x        := 0
Local lTpOp     := DAK->( ColumnPos( "DAK_CDTPOP" ) ) > 0 .AND. DAK->( ColumnPos( "DAK_CDCLFR" ) ) > 0

DEFAULT nSaveSX8    := 0
DEFAULT aHeaderAdt  := {}
DEFAULT aColsAdt    := {}
DEFAULT cDakTransp  := Criavar("A4_COD",.F.)
DEFAULT aArrayCarga := {}
DEFAULT aArrayRota  := {}
DEFAULT aArrayZona  := {}
DEFAULT aArraySetor := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico se existem cargas abertas para geracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nC := 1 to Len(aArrayCarga)
	If aArrayCarga[nC,CARGA_ENABLE]
		Help(" ",1,"OMSCGABERT") //Ja existem cargas abertas para geracao
		lOpen := .F.
	EndIf
Next nC

If lOpen
	//-- Limpa o conteudo do Array de adiantamento.
	aHeaderAdt  := {}
	aColsAdt    := {}

	nSaveSx8 := Getsx8Len()
	cCarga   := GetSX8Num("DAK","DAK_COD")
	
	cDakTransp := Criavar("A4_COD",.F.)

	If Len(aArrayCarga) >= 1 .And. !Empty(aArrayCarga[1,CARGA_COD])
		AAdd(aArrayCarga,{.T.,;
		cCarga,;
		OemtoAnsi(STR0040)+cCarga,; //"CARGA"
		TransForm(0,cPictPeso),;
		TransForm(0,cPictVal),;
		TransForm(0,cPictVol),;
		TransForm(0,cPictQtde),;
		StrZero(0,6),;
		Space(7),;
		Space(Len(DA3->DA3_COD)),;
		Space(Len(DA3->DA3_COD)),;
		Space(Len(DA3->DA3_COD)),;
		Space(Len(DA4->DA4_COD)),;
		Space(Len(DAU->DAU_COD)),;
		Space(Len(DAU->DAU_COD)),;
		Space(Len(DAU->DAU_COD)),;
		TransForm(0,cPictPeso),;
		TransForm(0,cPictQtde),;
		TransForm(0,cPictVol),;
		TransForm(0,cPictVal),;
		TransForm(0,cPictPeso),;
		TransForm(0,cPictQtde),;
		TransForm(0,cPictVol),;
		TransForm(0,cPictVal),;
		Space(6),;
		Space(10),;
		Space(4)})
		//-- Ponto de entrada para adicionar campos na opcao Sequencia de Entrega.
		If  ExistBlock("OM200AD2")
			aRetCarga := ExecBlock("OM200AD2",.F.,.F.,{oCargas, aArrayCarga, oCargas:aHeaders, oCargas:bLine, oEnable, oDisable})
			If  ValType(aRetCarga[1]) == "A" .And. ValType(aRetCarga[2]) == "A" .And. ValType(aRetCarga[3]) == "B"
				aArrayCarga := aRetCarga[1]
				bLineSav    := aRetCarga[3]
			EndIf
		EndIf
		For _x := 1 To Len(aArrayRota)
			aArrayRota[_x,5] := cCarga
		Next
		For _x := 1 To Len(aArrayZona)
			aArrayZona[_x,6] := cCarga
		Next
		
		For _x := 1 To Len(aArraySetor)
			aArraySetor[_x,7] := cCarga
		Next
	Else
		aArrayCarga[1,CARGA_ENABLE] := .T.
		aArrayCarga[1,CARGA_COD]    := cCarga
		aArrayCarga[1,CARGA_DESC]   := OemtoAnsi(STR0040) + cCarga //"CARGA "
		aArrayCarga[1,CARGA_PESO]   := TransForm(0,cPictPeso)
		aArrayCarga[1,CARGA_VALOR]  := TransForm(0,cPictVal)
		aArrayCarga[1,CARGA_VOLUM]  := TransForm(0,cPictVol)
		aArrayCarga[1,CARGA_QTDLIB] := TransForm(0,cPictQtde)
		aArrayCarga[1,CARGA_PTOENT] := StrZero(0,6)
		aArrayCarga[1,CARGA_VEIC]   := Space(Len(DA3->DA3_COD))
		aArrayCarga[1,CARGA_VEI2]   := Space(Len(DA3->DA3_COD))
		aArrayCarga[1,CARGA_VEI3]   := Space(Len(DA3->DA3_COD))
		aArrayCarga[1,CARGA_MOTOR]  := Space(Len(DA4->DA4_COD))
		aArrayCarga[1,CARGA_AJUD1]  := Space(Len(DAU->DAU_COD))
		aArrayCarga[1,CARGA_AJUD2]  := Space(Len(DAU->DAU_COD))
		aArrayCarga[1,CARGA_AJUD3]  := Space(Len(DAU->DAU_COD))
		aArrayCarga[1,CARGA_PESCIF] := TransForm(0,cPictPeso)
		aArrayCarga[1,CARGA_QTDCIF] := TransForm(0,cPictQtde)
		aArrayCarga[1,CARGA_VOLCIF] := TransForm(0,cPictVol)
		aArrayCarga[1,CARGA_VALCIF] := TransForm(0,cPictVal)
		aArrayCarga[1,CARGA_PESFOB] := TransForm(0,cPictPeso)
		aArrayCarga[1,CARGA_QTDFOB] := TransForm(0,cPictQtde)
		aArrayCarga[1,CARGA_VOLFOB] := TransForm(0,cPictVol)
		aArrayCarga[1,CARGA_VALFOB] := TransForm(0,cPictVal)
		If lTpOp
			aArrayCarga[1,CARGA_TPOP] := Space(Len(DAK->DAK_CDTPOP))
			aArrayCarga[1,CARGA_CLFR] := Space(Len(DAK->DAK_CDCLFR))
		Else
			aArrayCarga[1,CARGA_TPOP] := ""
			aArrayCarga[1,CARGA_CLFR] := ""
		EndIf
	EndIf
EndIf

If !l200Auto
	oCargas:SetArray(aArrayCarga)
	oCargas:bLine := bLineSav
	oCargas:nAt   := Len(aArrayCarga)
	oCargas:Refresh()
	oRotas:SetArray(aArrayRota)
	oRotas:bLine := bLinSRot
	oRotas:nAt   := 1
	oRotas:Refresh()
	oZonas:SetArray(aArrayZona)
	oZonas:bLine := bLinSZon
	oZonas:nAt   := 1
	oZonas:Refresh()
	
	
	oSetores:SetArray(aArraySetor)
	oSetores:bLine := bLinSSet
	oSetores:nAt   := 1
	oSetores:Refresh()
Endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OmsFilTipoºAutor  ³DL                  º Data ³  05/04/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Mastra janela inicial da montagem de carga para filtrar os  º±±
±±º          ³tipos de carga.                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OmsFilTipo(oMarked,oNoMarked,aArrayMod,aArrayTipo,lOmsRefr)
Local lRet     := .T.
Local cBitMap  := ""
Local lDisable := .F.
Local aSX5Tipo := {}
Local xFilDB0  := ""
Local nI       := 1

	// Busca os grupos e os tipos de carga, e carrega nos respectivos arrays
	If Len(aArrayMod) <= 0 .Or. lOmsRefr
		aArrayMod  := {}
		aArrayTipo := {}
		// Busca os grupos (ou modelos) de carga
		DB0->(DbSetOrder(1))
		DB0->(MsSeek(xFilDB0:=xFilial("DB0")))
		While DB0->(!Eof()) .And. DB0->DB0_FILIAL == xFilDB0
			AAdd(aArrayMod,{.F.,DB0->DB0_CODMOD,DB0->DB0_DESMOD,DB0->DB0_TIPCAR})
			DB0->(DbSkip())
		EndDo
		// Se não encontrou, carrega registro em branco
		If Len(aArrayMod) == 0
			AAdd(aArrayMod,{.F.,CriaVar("DB0_CODMOD",.F.),CriaVar("DB0_DESMOD",.F.),CriaVar("DB0_TIPCAR",.F.)})
			lDisable := .T.
		EndIf
		// Busca tipos de carga
		aSX5Tipo := FWGetSX5("DU")
		For nI := 1 To Len(aSX5Tipo)
			AAdd(aArrayTipo,{.F.,aSX5Tipo[nI][3],aSX5Tipo[nI][4]})
		Next
		// Se não encontrou, carrega registro em branco
		If Len(aArrayTipo) == 0
			AAdd(aArrayTipo,{.F.,Space(6),Space(30)})
		EndIf
	EndIf

	DEFINE FONT oFont NAME "Arial" SIZE 0, -11

	cBitmap := "PROJETOAP"

	If !l200Auto
		DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0079) FROM 0,0 TO 300,620 OF oMainWnd PIXEL //"Tipos de Cargas"
		@ 0 , 0 BITMAP oBmp RESNAME cBitMap OF oDlg SIZE 48,488 NOBORDER WHEN .F. PIXEL
		@ 25,50 TO 26,500 OF oDlg Pixel
		@ 03, 50 SAY OemtoAnsi(STR0080) OF oDlg Pixel //"Esta rotina ira montar o mapa de Rotas, Zonas, Setores e Pedidos disponiveis"
		@ 10, 50 SAY OemtoAnsi(STR0081) OF oDlg Pixel //"para a montagem de carga de acordo com os parametros escolhidos pelo usuario."
		
		@ 28, 50 SAY OemtoAnsi(STR0082) OF oDlg Pixel //"Grupos de Carga"
		@ 28,180 SAY OemtoAnsi(STR0079) OF oDlg Pixel //"Tipos de Carga"
		
		@ 35,50 LISTBOX oModelo Var cModelo FIELDS HEADER " ",;
			OemToAnsi(STR0013),; //"Codigo"
			OemtoAnsi(STR0020) SIZE 125,85 ; //"Descricao"
			ON DBLCLICK (OmsTrocaTip(1,;
			aArrayMod,;
			aArrayTipo)) OF oDlg PIXEL
		
			oModelo:nFreeze := 0
			oModelo:SetArray(aArrayMod)
			oModelo:bHeaderClick:= {|oObj,nCol| If(nCol==1,OmsMarcaTip(1,aArrayMod,aArrayTipo),)}
			oModelo:bLine:={||{Iif(aArrayMod[oModelo:nAT,1],oMarked,oNoMarked),;
			aArrayMod[oModelo:nAT,2],;
			aArrayMod[oModelo:nAT,3]}}
		
		@ 35,180 LISTBOX oTipo Var cTipo FIELDS HEADER " ",;
			OemToAnsi(STR0013),; //"Codigo"
			OemtoAnsi(STR0020) SIZE 125,85 ; //"Descricao"
			ON DBLCLICK (OmsTrocaTip(2,;
			aArrayMod,;
			aArrayTipo)) OF oDlg PIXEL
		
			oTipo:nFreeze := 0
			oTipo:SetArray(aArrayTipo)
			oTipo:bHeaderClick:= {|oObj,nCol| If(nCol==1,OmsMarcaTip(2,aArrayMod,aArrayTipo),)}
			oTipo:bLine:={||{Iif(aArrayTipo[oTipo:nAT,1],oMarked,oNoMarked),;
			aArrayTipo[oTipo:nAT,2],;
			aArrayTipo[oTipo:nAT,3]}}
		
		If lDisable
			oTipo:Disable()
			oModelo:Disable()
		EndIf

		DEFINE SBUTTON oBut1 FROM 130, 220 TYPE 5 ENABLE OF oDlg PIXEL ACTION Pergunte("OMS200",.T.)
		DEFINE SBUTTON oBut2 FROM 130, 250 TYPE 1 ENABLE OF oDlg PIXEL ACTION (oDlg:End())
		DEFINE SBUTTON oBut3 FROM 130, 280 TYPE 2 ENABLE OF oDlg PIXEL ACTION (lRet := .F.,oDlg:End())
		
		ACTIVATE MSDIALOG oDlg CENTERED
	Endif

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OmsTrocaTipºAutor  ³Microsiga           º Data ³  05/04/01  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Troca a marca no filtro de grupos de cargas                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OmsTrocaTip(nOpcao,aArrayMod,aArrayTipo)
Local lMarca   := .T.
Local nPosTipo := 0
Local nCntFor  := 0

If nOpcao == 1
	oObjMark := Iif(aArrayMod[oModelo:nAt,1],.F.,.T.)
	aArrayMod[oModelo:nAt,1] := oObjMark
	nPosTipo := Ascan(aArrayTipo,{|x| Trim(x[2]) == Trim(aArrayMod[oModelo:nAt,4])})
	If nPosTipo > 0
		aArrayTipo[nPosTipo,1]   := oObjMark
	EndIf
Else
	oObjMark := Iif(aArrayTipo[oTipo:nAt,1],.F.,.T.)
	aArrayTipo[oTipo:nAt,1] := oObjMark
	For nCntFor := 1 to Len(aArrayMod)
		If Trim(aArrayMod[nCntFor,4]) == Trim(aArrayTipo[oTipo:nAt,2])
			aArrayMod[nCntFor,1] := oObjMark
		EndIf
	Next nCntFor
EndIf

oModelo:Refresh()
oTipo:Refresh()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OmsMarcaTipºAutor  ³VICCO               º Data ³  14/05/09  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Troca a marca no filtro de grupos de cargas                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsMarcaTip(nOpcao,aArrayMod,aArrayTipo)
Local nCntFor := 0
Local lMarca  := Nil
If nOpcao == 1
	For nCntFor := 1 to Len(aArrayMod)
		If  (lMarca==Nil)
			lMarca := aArrayMod[nCntFor,1]
		EndIf
		If  aArrayMod[nCntFor,1] == lMarca
			oModelo:nAt := nCntFor
			OmsTrocaTip(1,aArrayMod,aArrayTipo)
		EndIf
	Next nCntFor
	oModelo:nAt := 1
Else
	For nCntFor := 1 to Len(aArrayTipo)
		If  (lMarca==Nil)
			lMarca := aArrayTipo[nCntFor,1]
		EndIf
		If  aArrayTipo[nCntFor,1]==lMarca
			oTipo:nAt := nCntFor
			OmsTrocaTip(2,aArrayMod,aArrayTipo)
		EndIf
	Next nCntFor
	oTipo:nAt := 1
EndIf
oModelo:Refresh()
oTipo:Refresh()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OmsBuscaPedºAutor  ³DL                  º Data ³  01/02/01  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Monta Pedidos nos arrays para marcacao                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aArrayCarga - Array  de cargas passado por referencia      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OmsBuscaPed(cCarga,;
							aArrayCarga,;
							aArrayRota,;
							aArrayZona,;
							aArraySetor,;
							aArrayMod,;
							aArrayTipo,;
							oProcess)
Local aRegDA7    := {}
Local cCliente   := ""
Local cLoja      := ""
Local cQuery     := ""
Local cCodRota   := ""
Local cDescRota  := ""
Local cRota      := ""
Local cZona      := ""
Local cSetor     := ""
Local cSequen    := ""
Local cSeqRota   := ""
Local cPictVal   := X3Picture("DAK_VALOR" )
Local cPictVol   := X3Picture("DAK_CAPVOL")
Local cPictPeso  := X3Picture("DAK_PESO"  )
Local cPictQtde  := X3Picture("C9_QTDLIB" )
Local cAliasQry  := "TRBSC9"
Local cAliasCli  := ""
Local cAliasDA8  := ""
Local cAliasDA6  := ""
Local cCEPCli    := ""
Local cGrpCarga  := ""
Local cDAKTpOp   := ""
Local cDAKClFr   := ""
Local cPedLib    := ""
Local lTransp    := SuperGetMv("MV_CGTRANS",.F.,.F.)
Local cRotAtv    := SuperGetMv("MV_ROTATV" ,.F.,"2")
Local cAlocPer   := SuperGetMv("MV_ALOCPER",.F.,"N")
Local cRotCep    := SuperGetMv("MV_ROTCEP",.F.,"1")
Local nSeqInc    := SuperGetMV("MV_OMSENTR",.F.,5  )
Local nPesoProd  := 0
Local nPosPedido := 0
Local nSequencia := 0
Local nValor     := 0
Local nCapVol    := 0
Local nQtdLib    := 0
Local nCapArm    := 0
Local nTipoOper  := OsVlEntCom()
Local nRegDA7    := 0
Local nPosRota   := 0
Local nPosTipo   := 0
Local lOM200DA7  := ExistBlock("OM200DA7")
Local lOM200PED  := ExistBlock("OM200PED") .AND. ExecBlock("OM200PED",.F.,.F.)
Local lOM200TPC  := ExistBlock("OM200TPC")
Local lOM200CLI  := ExistBlock("OM200CLI")
Local lOM200GRV  := ExistBlock("OM200GRV")
Local cRotaDe    := MV_PAR21
Local cRotaAte   := MV_PAR22
Local cGrpCliDe  := MV_PAR19
Local cGrpCliAte := MV_PAR20
Local lProcess   := oProcess != Nil .And. !IsBlind()
Local lTpOp      := DAK->( ColumnPos( "DAK_CDTPOP" ) ) > 0 .AND. DAK->( ColumnPos( "DAK_CDCLFR" ) ) > 0
Local lAchou     := .F.
Local lFiltRota  := !Empty(cRotaDe) .And. !Empty(cRotaAte)
Local xRetPE     := Nil

	If lTpOp
		cDAKTpOp := Space(Len(DAK->DAK_CDTPOP))
		cDAKClFr := Space(Len(DAK->DAK_CDCLFR))
	EndIf

	// Armazena variável com os grupos e tipos de carga marcados
	aEval(aArrayMod ,{|aArray|Iif(aArray[1],cGrpCarga += Iif(!Empty(cGrpCarga),",'"+aArray[2]+"'","'"+aArray[2]+"'"),"")})

	// Limpa tabela temporária
	DbSelectArea("TRBPED")
	ZAP

	cQuery := "SELECT SC9.R_E_C_N_O_ RECNOSC9,"
	cQuery +=       " SC5.R_E_C_N_O_ RECNOSC5,"
	cQuery +=       " SB1.B1_COD,"
	cQuery +=       " SB1.B1_DESC,"
	cQuery +=       " SB1.B1_TIPCAR"
	cQuery +=  " FROM "+RetSqlName("SC9")+" SC9"
	cQuery += " INNER JOIN "+RetSqlName("SC5")+" SC5"
	cQuery +=    " ON SC5.C5_FILIAL   = SC9.C9_FILIAL"
	cQuery +=   " AND SC5.C5_NUM      = SC9.C9_PEDIDO"
	// Se na montagem da carga não serão incluídos pedidos que possuem transportadora
	If !lTransp
		cQuery += " AND SC5.C5_TRANSP = '"+Space(Len(SC5->C5_TRANSP))+"'"
	EndIf
	// Se filtra data de entrega por pedido
	If MV_PAR06 == 1
		cQuery += " AND SC5.C5_FECENT >= '"+DtoS(MV_PAR15)+"'"
		cQuery += " AND SC5.C5_FECENT <= '"+DtoS(MV_PAR16)+"'"
	EndIf
	// Se não é localização Brasil
	If !(cPaisLoc == "BRA")
		cQuery += " AND SC5.C5_DOCGER <> '3'"
	EndIf
	cQuery +=   " AND SC5.D_E_L_E_T_  = ' '"
	cQuery += " INNER JOIN "+RetSqlName("SC6")+" SC6"
	cQuery +=    " ON SC6.C6_FILIAL   = SC9.C9_FILIAL"
	cQuery +=   " AND SC6.C6_NUM      = SC9.C9_PEDIDO"
	cQuery +=   " AND SC6.C6_ITEM     = SC9.C9_ITEM"
	cQuery +=   " AND SC6.C6_PRODUTO  = SC9.C9_PRODUTO"
	// Se filtra data de entrega por itens
	If MV_PAR06 == 2
		cQuery += " AND SC6.C6_ENTREG >= '"+DtoS(MV_PAR15)+"'"
		cQuery += " AND SC6.C6_ENTREG <= '"+DtoS(MV_PAR16)+"'"
	EndIf
	// Se não estiver sendo chamado via ExecAuto
	If !l200Auto
		cQuery += " AND SC6.C6_INTROT <> '2'"
	EndIf
	cQuery +=   " AND SC6.D_E_L_E_T_  = ' '"
	cQuery += " INNER JOIN "+RetSqlName("SB1")+" SB1"
	// Se busca filial através do método padrão
	If nTipoOper == 1
		cQuery += " ON SB1.B1_FILIAL = '"+xFilial("SB1")+"'"
	Else
		cQuery += " ON SB1.B1_FILIAL = "+OsFilQry("SB1","SC9.C9_FILIAL")
	EndIf
	cQuery +=   " AND SB1.B1_COD      = SC9.C9_PRODUTO"
	cQuery +=   " AND SB1.B1_TIPCAR  IN ("+Iif(!Empty(cGrpCarga),cGrpCarga,"' '")+")"
	cQuery +=   " AND SB1.D_E_L_E_T_  = ' '"
	// Se preencheu alguma das perguntas do Grupo de Vendas
	If !Empty(cGrpCliDe) .And. !Empty(cGrpCliAte)
		cQuery += " INNER JOIN "+RetSqlName("SA1")+" SA1"
		cQuery +=    " ON SA1.A1_FILIAL   = '"+xFilial("SA1")+"'"
		cQuery +=   " AND SA1.A1_COD      = SC9.C9_CLIENTE"
		cQuery +=   " AND SA1.A1_LOJA     = SC9.C9_LOJA"
		cQuery +=   " AND SA1.A1_GRPVEN  >= '"+cGrpCliDe+"'"
		cQuery +=   " AND SA1.A1_GRPVEN  <= '"+cGrpCliAte+"'"
		cQuery +=   " AND SA1.D_E_L_E_T_  = ' '"
	EndIf
	// Join Agroindústria
	If SuperGetMV("MV_AGRUBS",.F.,.F.)
		cQuery := OGX225H(.T.,.F.,nTipoOper,l200Auto,lTransp,cPaisLoc)
	EndIf
	// Se busca filial através do método padrão
	If nTipoOper == 1
		cQuery += " WHERE SC9.C9_FILIAL = '"+xFilial("SC9")+"'"
	Else
		cQuery += " WHERE SC9.C9_FILIAL >= '"+MV_PAR09+"'"
		cQuery += "   AND SC9.C9_FILIAL <= '"+MV_PAR10+"'"
	EndIf
	cQuery +=   " AND SC9.C9_CARGA    = '"+Space(Len(SC9->C9_CARGA))+"'"
	cQuery +=   " AND SC9.C9_SEQCAR   = '"+Space(Len(SC9->C9_SEQCAR))+"'"
	cQuery +=   " AND SC9.C9_PEDIDO  >= '"+MV_PAR01+"'"
	cQuery +=   " AND SC9.C9_PEDIDO  <= '"+MV_PAR02+"'"
	cQuery +=   " AND SC9.C9_CLIENTE >= '"+MV_PAR03+"'"
	cQuery +=   " AND SC9.C9_CLIENTE <= '"+MV_PAR04+"'"
	cQuery +=   " AND SC9.C9_LOJA    >= '"+MV_PAR13+"'"
	cQuery +=   " AND SC9.C9_LOJA    <= '"+MV_PAR14+"'"
	cQuery +=   " AND SC9.C9_ENDPAD  >= '"+MV_PAR07+"'"
	cQuery +=   " AND SC9.C9_ENDPAD  <= '"+MV_PAR08+"'"
	cQuery +=   " AND SC9.C9_DATALIB >= '"+DtoS(MV_PAR11)+"'"
	cQuery +=   " AND SC9.C9_DATALIB <= '"+DtoS(MV_PAR12)+"'"
	cQuery +=   " AND SC9.C9_LOCAL   >= '"+MV_PAR17+"'"
	cQuery +=   " AND SC9.C9_LOCAL   <= '"+MV_PAR18+"'"
	cQuery +=   " AND SC9.C9_BLCRED   = '"+Space(Len(SC9->C9_BLCRED))+"'"
	cQuery +=   " AND SC9.C9_BLEST    = '"+Space(Len(SC9->C9_BLEST))+"'"
	cQuery +=   " AND SC9.C9_TPCARGA  = '1'"
	// Se não é localização Brasil
	If !(cPaisLoc == "BRA")
		cQuery += " AND SC9.C9_REMITO = '"+Space(Len(SC9->C9_REMITO))+"'"
	EndIf
	cQuery +=   " AND SC9.D_E_L_E_T_  = ' '"
	If lOM200QRY
		xRetPE := ExecBlock("OM200QRY",.F.,.F.,{ cQuery , aArrayTipo,aArrayMod })
		cQuery := Iif(ValType(xRetPE)=="C", xRetPE, cQuery)
	EndIf
	cQuery += " ORDER BY SC9.C9_FILIAL,"
	cQuery +=          " SC9.C9_CLIENTE,"
	cQuery +=          " SC9.C9_LOJA,"
	cQuery +=          " SC9.C9_PEDIDO,"
	cQuery +=          " SC9.C9_ITEM"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T.)

	If lProcess
		oProcess:SetRegua1((cAliasQry)->(LastRec()))
	EndIf

	While !(cAliasQry)->(Eof())

		If lProcess
			oProcess:IncRegua1(STR0041)
		EndIf

		// Posiciona nos registros correspondentes
		SC9->(DbGoTo((cAliasQry)->RECNOSC9))
		SC5->(DbGoto((cAliasQry)->RECNOSC5))

		// Permite selecionar os pedidos que serão exibidos
		If lOM200TPC
			xRetPE := ExecBlock("OM200TPC",.F.,.F.,{SC9->C9_PRODUTO,(cAliasQry)->B1_TIPCAR,.T.,aArrayMod})
			If ValType(xRetPE) == "L" .And. !xRetPE
				(cAliasQry)->(DbSkip())
				Loop
			EndIf
		EndIf
		
		// Verifica os tipo de pedido e o codigo/loja do cliente/fornecedor
		cAliasCli := Iif(SC5->C5_TIPO $ "BD", "SA2", "SA1")
		If !Empty(SC5->C5_CLIENT)
			cCliente := SC5->C5_CLIENT
			cLoja    := SC5->C5_LOJAENT
		Else
			cCliente := SC9->C9_CLIENTE
			cLoja    := SC9->C9_LOJA
		EndIf
		
		// Permite alterar cliente/loja na montagem de carga usados na identificacao das rotas
		If lOM200CLI
			xRetPE := ExecBlock("OM200CLI",.F.,.F.,{SC9->C9_FILIAL,SC9->C9_PEDIDO,cCliente,cLoja})
			If ValType(xRetPE)=="A"
				cCliente := xRetPE[1]
				cLoja    := xRetPE[2]
			EndIf
		EndIf
		
		// Verifica o codigo de referencia para o operador logistico - Amarracao Cod Cli X OL
		If nTipoOper == 3
			DCK->(DbSetOrder(2)) // DCK_FILIAL+DCK_CODCLI+DCK_LOJCLI
			If DCK->(DbSeek(xFilial("DCK")+SC9->C9_CLIENTE+SC9->C9_LOJA)) .And.;
				SC9->C9_FILIAL != cFilAnt
				cCliente := DCK->DCK_CODOPL
				cLoja    := DCK->DCK_LOJOPL
			EndIf
		EndIf

		// Só procede com a busca de rotas se for um pedido diferente, para não onerar o processo de roteirização
		If !(cPedLib == SC9->C9_FILIAL+SC9->C9_CLIENTE+SC9->C9_LOJA+SC9->C9_PEDIDO)
			 cPedLib := SC9->C9_FILIAL+SC9->C9_CLIENTE+SC9->C9_LOJA+SC9->C9_PEDIDO
			// Permite indicar se deve acionar a consulta da DA7 a cada novo pedido do cliente
			If !lOM200PED .And. (nPosRota := aScan(aArrayCli, {|x|x[1]+x[2] == cCliente+cLoja})) > 0
				cCodRota := aArrayCli[nPosRota,3]
				cZona    := aArrayCli[nPosRota,4]
				cSetor   := aArrayCli[nPosRota,5]
				cSeqRota := aArrayCli[nPosRota,6]
				cSequen  := aArrayCli[nPosRota,7]
			Else
				lAchou := .F.
				// Busca um Ponto por Zona e Setor que atenda o pedido
				aRegDA7 := OmsHasDA7(SC9->C9_FILIAL,cCliente,cLoja,cAliasCli)
				// Permite manipular o array de Pontos por Zona e Setor
				If lOM200DA7
					xRetPE := ExecBlock("OM200DA7",.F.,.F.,{SC9->C9_FILIAL,cCliente,cLoja,SC9->C9_PEDIDO,aRegDA7})
					If ValType(xRetPE)=="A"
						aRegDA7 := xRetPE
					EndIf
				EndIf
				// Se encontrou registros válidos, prossegue com as validações
				If Len(aRegDA7) > 0
					For nRegDA7 := 1 To Len(aRegDA7)
						DA7->(DbGoto(aRegDA7[nRegDA7]))
						cZona   := DA7->DA7_PERCUR
						cSetor  := DA7->DA7_ROTA
						cSequen := DA7->DA7_SEQUEN
						// Avalia se o Ponto por Zona e Setor pertence a uma rota válida
						cQuery := "SELECT DA8.DA8_COD,"
						cQuery +=       " DA8.DA8_DESC,"
						cQuery +=       " DA8.DA8_TIPCAR,"
						cQuery +=       " DA8.DA8_CODCAL,"
						cQuery +=       " DA9.DA9_SEQUEN"
						cQuery +=  " FROM "+RetSqlName("DA8")+" DA8,"
						cQuery +=           RetSqlName("DA9")+" DA9"
						cQuery += " WHERE DA8.DA8_FILIAL = '"+xFilial("DA8")+"'"
						cQuery +=   " AND DA8.DA8_COD    = DA9.DA9_ROTEIR"
						cQuery +=   " AND DA8.DA8_ATIVO  = '1'"
						cQuery +=   " AND DA8.D_E_L_E_T_ = ' '"
						cQuery +=   " AND DA9.DA9_FILIAL = '"+xFilial("DA9")+"'"
						cQuery +=   " AND DA9.DA9_PERCUR = '"+cZona+"'"
						cQuery +=   " AND DA9.DA9_ROTA   = '"+cSetor+"'"
						If lFiltRota
							cQuery += " AND DA9.DA9_ROTEIR >= '"+cRotaDe+"'"
							cQuery += " AND DA9.DA9_ROTA   <= '"+cRotaAte+"'"
						EndIf
						cQuery +=   " AND DA9.D_E_L_E_T_ = ''"
						cQuery := ChangeQuery(cQuery)
						cAliasDA8 := GetNextAlias()
						DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDA8,.F.,.T.)
						While !(cAliasDA8)->(Eof())
							// Verifica a necessidade de avaliar o tipo de carga, de acordo com parametrização e calendáro de entrega
							If cRotAtv == "2" .Or. Empty((cAliasDA8)->DA8_CODCAL) .Or. (!Empty((cAliasDA8)->DA8_CODCAL) .And. OmsDtEntr((cAliasDA8)->DA8_CODCAL,dDataBase) == dDataBase)
								// Verifica se a rota está vinculada a um dos tipos de carga selecionados na tela de parâmetros
								If (nPosTipo := Ascan(aArrayTipo,{|x| AllTrim(x[2]) == AllTrim((cAliasDA8)->DA8_TIPCAR)})) > 0
									// Se o tipo não estiver marcado, pula o registro
									If !aArrayTipo[nPosTipo,1]
										(cAliasDA8)->(DbSkip())
										Loop
									EndIf
									// Consiste com o registro de modelo de carga
									DB0->(DbSetOrder(1)) // DB0_FILIAL+DB0_CODMOD
									If DB0->(DbSeek(xFilial("DB0")+(cAliasQry)->B1_TIPCAR)) .And.;
										!((cAliasDA8)->DA8_TIPCAR == DB0->DB0_TIPCAR)
										(cAliasDA8)->(DbSkip())
										Loop
									EndIf
								EndIf
							EndIf
							lAchou   := .T.
							cCodRota := (cAliasDA8)->DA8_COD
							cDescRota:= (cAliasDA8)->DA8_DESC
							cSeqRota := (cAliasDA8)->DA9_SEQUEN
							// Pesquisa os Setores por Zona
							cQuery := "SELECT DA6.DA6_REF,"
							cQuery +=       " DA5.DA5_DESC"
							cQuery +=  " FROM "+RetSqlName("DA6")+" DA6"
							cQuery +=  " LEFT JOIN "+RetSqlName("DA5")+" DA5"
							cQuery +=    " ON DA5.DA5_FILIAL = '"+xFilial("DA5")+"'"
							cQuery +=   " AND DA5.DA5_COD    = DA6.DA6_PERCUR"
							cQuery +=   " AND DA5.D_E_L_E_T_ = ' '"
							cQuery += " WHERE DA6.DA6_FILIAL = '"+xFilial("DA6")+"'"
							cQuery +=   " AND DA6.DA6_PERCUR = '"+cZona+"'"
							cQuery +=   " AND DA6.DA6_ROTA   = '"+cSetor+"'"
							cQuery +=   " AND DA6.D_E_L_E_T_ = ' '"
							cQuery := ChangeQuery(cQuery)
							cAliasDA6 := GetNextAlias()
							DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDA6,.F.,.T.)
							If !(cAliasDA6)->(Eof())
								If Ascan(aArrayRota, {|x| x[3] == cCodRota}) == 0
									AAdd(aArrayRota, { .T.,.F.,cCodRota,cDescRota,Space(6)} )
								EndIf
								If Ascan(aArraySetor, {|x| x[3]+x[4]+x[5] == cCodRota+cZona+cSetor}) == 0
									AAdd(aArraySetor, { .T.,.F.,cCodRota,cZona,cSetor,(cAliasDA6)->DA6_REF,Space(6),cSeqRota} )
									If Ascan(aArrayZona, {|x| x[3]+x[4] == cCodRota+cZona}) == 0
										AAdd(aArrayZona, { .T.,.F.,cCodRota,cZona,(cAliasDA6)->DA5_DESC,Space(6),cSeqRota} )
									EndIf
								EndIf
							EndIf
							(cAliasDA6)->(DbCloseArea())
							// Adiciona no array de Rotas por Cliente, caso ainda não exista
							If aScan(aArrayCli, {|x|x[1]+x[2]+x[3]+x[4]+x[5]=cCliente+cLoja+cCodRota+cZona+cSetor}) == 0
								AAdd(aArrayCli, { cCliente, cLoja, cCodRota, cZona, cSetor, cSeqRota, cSequen })
							EndIf
							// Se localizou uma rota válida e não permite seleção de diversas rotas
							If cAlocPer == "N"
								Exit
							EndIf
							(cAliasDA8)->(DbSkip())
						EndDo
						(cAliasDA8)->(DbCloseArea())
					Next nRegDa7
					// Posiciona novamente na primeira DA7 para gravar a
					// rota priorizada nos registros da tabela temporária
					DA7->(DbGoto(aRegDA7[1]))
					cZona   := DA7->DA7_PERCUR
					cSetor  := DA7->DA7_ROTA
					cSequen := DA7->DA7_SEQUEN
				EndIf
				// Se não encontrou rota válida, cria o registro sem roteirização
				If !lAchou .And. !lFiltRota
					cDescRota := OemToAnsi(STR0043) //"PEDIDOS SEM ROTEIRIZACAO"
					cCodRota  := Replicate("9",Len(DA8->DA8_COD))
					cZona     := Replicate("9",Len(DA7->DA7_PERCUR))
					cSetor    := Replicate("9",Len(DA7->DA7_ROTA))
					cSeqRota  := Replicate("9",Len(DA9->DA9_SEQUEN))
					cSequen   := Replicate("9",Len(DA7->DA7_SEQUEN))
					If Ascan(aArrayRota , {|x| x[3] == cCodRota}) == 0
						AAdd(aArrayRota , {.T.,.F.,cCodRota,cDescRota,Space(6)} )
						AAdd(aArrayZona , {.T.,.F.,cCodRota,cSetor,cDescRota,Space(6),cSeqRota} )
						AAdd(aArraySetor, {.T.,.F.,cCodRota,cZona,cSetor,cDescRota,Space(6),cSeqRota} )
					EndIf
				EndIf
			EndIf
		EndIf
		// Se informou os filtros de rota no grupo de perguntas e
		// não encontrou rota válida, deve desconsiderar o Pedido
		If !lAchou .And. lFiltRota
			(cAliasQry)->(DbSkip())
			Loop
		EndIf
		// Verifica se é um Cliente/Fornecedor válido
		(cAliasCli)->(DbSetOrder(1))
		If !(cAliasCli)->(DbSeek(OsFilial(cAliasCli,SC9->C9_FILIAL)+cCliente+cLoja))
			(cAliasQry)->(DbSkip())
			Loop
		EndIf
		// Calcula o peso e capacidade do item do pedido
		nQtdLib   := SC9->C9_QTDLIB
		nPesoProd := (OsPesoProd(SC9->C9_PRODUTO)*nQtdLib)
		nValor    := A410Arred((nQtdLib*SC9->C9_PRCVEN),"DAK_VALOR")
		nCapArm   := OsPrCapArm(SC9->C9_PRODUTO,SC9->C9_FILIAL)
		nCapVol   := (nCapArm *nQtdLib)
		TRBPED->(DbSetOrder(1))
		If !TRBPED->(MsSeek(SC9->C9_FILIAL+SC9->C9_PEDIDO+Iif(MV_PAR06 == 2,SC9->C9_ITEM+SC9->C9_SEQUEN,"")))
			// Busca o CEP do cliente de acordo com o tipo do pedido e demais parametrizações
			If !(SC5->C5_TIPO $ "BD")
				Do Case
					Case cRotCep == "1"
						cCEPCli := (cAliasCli)->A1_CEP
					Case cRotCep == "2"
						cCEPCli := Iif(!Empty((cAliasCli)->A1_CEPE),(cAliasCli)->A1_CEPE,(cAliasCli)->A1_CEP)
					Case cRotCep == "3"
						cCEPCli := (cAliasCli)->A1_CEPE
				EndCase
			Else
				cCEPCli := (cAliasCli)->A2_CEP
			EndIf
			// Grava o novo registro na tabela temporária
			RecLock("TRBPED",.T.)
			TRBPED->PED_GERA   := "N"
			TRBPED->PED_MARCA  := "  "
			TRBPED->PED_ROTA   := Iif(cAlocPer=="S",Space(Len(DA8->DA8_COD)),cCodRota)
			TRBPED->PED_ZONA   := cZona
			TRBPED->PED_SETOR  := cSetor
			TRBPED->PED_SEQROT := cSeqRota
			TRBPED->PED_PEDIDO := SC9->C9_PEDIDO
			If MV_PAR06 == 2
				TRBPED->PED_ITEM   := SC9->C9_ITEM
				TRBPED->PED_SEQLIB := SC9->C9_SEQUEN
				TRBPED->PED_CODPRO := (cAliasQry)->B1_COD
				TRBPED->PED_DESPRO := (cAliasQry)->B1_DESC
			EndIf
			TRBPED->PED_FILORI := SC9->C9_FILIAL
			TRBPED->PED_FILCLI := OsFilial("SA1",SC9->C9_FILIAL)
			TRBPED->PED_CODCLI := cCliente
			TRBPED->PED_LOJA   := cLoja
			If SC5->C5_TIPO $ "BD"
				TRBPED->PED_NOME   := SA2->A2_NOME
				TRBPED->PED_ENDCLI := SA2->A2_END
				TRBPED->PED_BAIRRO := SA2->A2_BAIRRO
				TRBPED->PED_MUN    := SA2->A2_MUN
				TRBPED->PED_EST    := SA2->A2_EST
			Else
				TRBPED->PED_NOME   := SA1->A1_NOME
				TRBPED->PED_ENDCLI := SA1->A1_END
				TRBPED->PED_BAIRRO := SA1->A1_BAIRRO
				TRBPED->PED_MUN    := SA1->A1_MUN
				TRBPED->PED_EST    := SA1->A1_EST
			EndIf
			TRBPED->PED_CEP    := cCEPCli
			TRBPED->PED_PESO   := nPesoProd
			TRBPED->PED_CARGA  := "ZZZZZZ"
			TRBPED->PED_SEQSET := cSequen
			TRBPED->PED_SEQORI := cSeqRota
			TRBPED->PED_VALOR  := nValor
			TRBPED->PED_VOLUM  := nCapVol
			TRBPED->PED_QTDLIB := nQtdLib
			TRBPED->PED_ENDPAD := Space(Len(SC9->C9_ENDPAD))
			TRBPED->(MsUnlock())
		Else
			If MV_PAR06 == 1
				TRBPED->PED_PESO  += nPesoProd
				TRBPED->PED_VALOR += nValor
				TRBPED->PED_VOLUM += nCapVol
				TRBPED->PED_QTDLIB+= nQtdLib
			EndIf
		EndIf
		If lOM200GRV
			ExecBlock("OM200GRV",.F.,.F.)
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ordena por: Rota                              ³
	//³            SeqRota                           ³
	//³            Sequencia de clientes             ³
	//³            Zona                              ³
	//³            Setor                             ³
	//³            Pedido                            ³
	//³            Item                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lProcess
		oProcess:SetRegua2(TRBPED->(LastRec()))
	EndIf

	TRBPED->(DbSetOrder(2))
	TRBPED->(DbGoTop())

	// Renumera a sequencia de entrega considerando intervalo conforme parametro: MV_OMSENTR
	nSeqInc    := IIF(nSeqInc > 0,nSeqInc,5)
	nSequencia := nSeqInc
	cRota      := TRBPED->PED_ROTA
	cCliente   := TRBPED->PED_CODCLI
	cLoja      := TRBPED->PED_LOJA
	While !TRBPED->(Eof())
		If lProcess
			oProcess:IncRegua2(OemtoAnsi(STR0111)) //"Roteirizando pedidos..."
		EndIf
		If !(TRBPED->PED_ROTA == cRota)
			cRota      := TRBPED->PED_ROTA
			cCliente   := TRBPED->PED_CODCLI
			cLoja      := TRBPED->PED_LOJA
			nSequencia := nSeqInc
		EndIf
		If !(TRBPED->PED_CODCLI+TRBPED->PED_LOJA == cCliente+cLoja)
			cCliente   := TRBPED->PED_CODCLI
			cLoja      := TRBPED->PED_LOJA
			nSequencia += nSeqInc
		EndIf
		RecLock("TRBPED",.F.)
		TRBPED->PED_SEQROT := StrZero(nSequencia,6)
		TRBPED->(MsUnlock())
		TRBPED->(DbSkip())
	EndDo

	If ExistBlock("OM200GR2")
		ExecBlock("OM200GR2",.F.,.F.,{"TRBPED"})
	EndIf

	// Ordeno o array de pedidos de acordo com a sequencia de geracao
	TRBPED->(DbSetOrder(3))
	// Adiciono no array de carga a inicial
	AAdd(aArrayCarga,{.T.,;
	cCarga,;
	OemtoAnsi(STR0040)+cCarga,; //"CARGA"
	TransForm(0,cPictPeso),;
	TransForm(0,cPictVal),;
	TransForm(0,cPictVol),;
	TransForm(0,cPictQtde),;
	StrZero(0,6),;
	Space(7),;
	Space(Len(DA3->DA3_COD)),;
	Space(Len(DA3->DA3_COD)),;
	Space(Len(DA3->DA3_COD)),;
	Space(Len(DA4->DA4_COD)),;
	Space(Len(DAU->DAU_COD)),;
	Space(Len(DAU->DAU_COD)),;
	Space(Len(DAU->DAU_COD)),;
	TransForm(0,cPictPeso),;
	TransForm(0,cPictQtde),;
	TransForm(0,cPictVol),;
	TransForm(0,cPictVal),;
	TransForm(0,cPictPeso),;
	TransForm(0,cPictQtde),;
	TransForm(0,cPictVol),;
	TransForm(0,cPictVal),;
	"",;
	cDAKTpOp,;
	cDAKClFr})

	// Verifico se existe algum em branco pois  nao e possivel criar uma dialog com array vazio
	If Len(aArrayRota) == 0
		AAdd(aArrayRota, {.T.,.F.,Space(6),Space(20),Space(6)})
	EndIf
	If Len(aArrayZona) == 0
		AAdd(aArrayZona, {.T.,.F.,Space(6),Space(6),Space(20),Space(6)})
	EndIf
	If Len(aArraySetor) == 0
		AAdd(aArraySetor, {.T.,.F.,Space(6),Space(6),Space(6),Space(20),Space(6)})
	EndIf

	// Ordena os browses de rota, zona e setor de acordo com a sequencia
	aArrayRota  := aSort(aArrayRota,,,{|x,y| x[3] < y[3] })
	aArrayZona  := aSort(aArrayZona,,,{|x,y| x[3]+x[7]+x[4] < y[3]+y[7]+y[4] })
	aArraySetor := aSort(aArraySetor,,,{|x,y| x[3]+x[8]+x[4]+x[5] < y[3]+y[8]+y[4]+x[5] })

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OmsTrocaSeq ºAutor  ³DL                  º Data ³  01/02/01 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Monta Pedidos nos arrays para marcacao                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 - Horario inicial da carga                           º±±
±±º          ³ ExpA2 - Array da carga                                     º±±
±±º          ³ ExpA3 - Array da carga anterior para alteracao             º±±
±±º          ³ ExpO4 - Array com os objetos a dar refresh                 º±±
±±º          ³ ExpL5 - Se ira trocar a sequencia de entrega               º±±
±±º          ³ ExpC6 - Sequencia atual                                    º±±
±±º          ³ ExpC7 - Nova sequencia                                     º±±
±±º          ³ ExpN8 - Tipo de aplicacao ao registro                      º±±
±±º          ³         [1]-Move para baixo pela toolbar                   º±±
±±º          ³         [2]-Move para cima pela toolbar                    º±±
±±º          ³         [3]-Habilita a janela de mover para                º±±
±±º          ³         [4]-Cancela  a janela de mover para                º±±
±±º          ³         [6]-Confirma a janela de mover para                º±±
±±º          ³         [7]-Apenas troca o horario                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OmsTrocaSeq(cHrStart,dDtStart,cVeiculo,aArrayAnt,oPedMan,aObj,lSeq,cSeqAtual,cSeqNova,nUpDown)
Local nSeqInc     := SuperGetMV("MV_OMSENTR",.F.,5)
Local nSequencia  := 0
Local nOpca       := 0
Local nPos        := oPedMan:nAt
Local nPosAnt     := 0
Local nC          := 0
Local oDown       := LoadBitmap( GetResources(), "TRIDOWN"  )
Local oUp         := LoadBitmap( GetResources(), "TRIUP"    )
Local oLiberado   := LoadBitmap( GetResources(), "PMSTASK4" )
Local oCalend     := LoadBitmap( GetResources(), "PMSTASK1" )
Local oHorario    := LoadBitmap( GetResources(), "PMSTASK2" )
Local oVeiculo    := LoadBitmap( GetResources(), "PMSTASK3" )

cSeqAtual   := aArrayAnt[oPedMan:nAt,1]

//-- Verifico se o pedido esta marcado para a geracao da carga disponivel

nPosAnt := nPos

Do Case

	//-- Move registro para baixo pelas setas da toolbar
	Case nUpDown == 1

		OmsTrocaSeq(cHrStart,dDtStart,cVeiculo,aArrayAnt,oPedMan,aObj,lSeq,cSeqAtual,cSeqNova,4)
		If  nPos <> Len(aArrayAnt)
			nPos++
		EndIf
		cSeqNova := StrZero(Val(aArrayAnt[nPos,1]),6)
		lSeq     := .T.

	//-- Move registro para cima pelas setas da toolbar
	Case nUpDown == 2

		OmsTrocaSeq(cHrStart,dDtStart,cVeiculo,aArrayAnt,oPedMan,aObj,lSeq,cSeqAtual,cSeqNova,4)
		If  nPos <> 1
			nPos--
		EndIf
		cSeqNova := StrZero(Val(aArrayAnt[nPos,1]),6)
		lSeq     := .T.

	//-- Habilita janela para digitacao de Mover para....
	Case nUpDown == 3

		If !lSeq
			cSeqNova    := Space(6)
			oPedMan:nRight -= 160
			aEval(aObj,{|x| x:show()})
			lSeq := .T.
		EndIf

	//-- Cancela janela de Mover para...
	Case nUpDown == 4

		If lSeq
			aEval(aObj,{|x| x:hide()})
			oPedMan:nRight += 160
			lSeq := .F.
		EndIf

	//-- Confirmacao da janela mover para...
	Case nUpDown == 5

		If lSeq
			aEval(aObj,{|x| x:hide()})
			oPedMan:nRight += 160
			lSeq := .T.
		EndIf

	Case nUpDown == 6
		lSeq := .F.

EndCase

If lSeq

	If !Empty(cSeqNova)
		aArrayAnt[oPedMan:nAt,1] := cSeqNova
		//--Ordena a Sequencia de entrega 
		aArrayAnt := aSort(aArrayAnt,,,{|x,y| x[1] < y[1]})     
		nSeqInc   := IIF(nSeqInc > 0,nSeqInc,5)
		For nC := 1 to Len(aArrayAnt)
			nSequencia += nSeqInc
			aArrayAnt[nC,1] := StrZero(nSequencia,6)
		Next nC
	EndIf

	If nUpDown == 1 .Or. nUpDown == 2 .Or. nUpDown == 5
		lSeq := .F.
	EndIf

EndIf

//-- Verifica se a opcao e de alguma alteracao
If nUpDown == 1 .Or. nUpDown == 2 .Or. nUpDown == 5 .Or. nUpDown == 6
	//-- Atualiza as horas de entrega
	Oms200Time(cHrStart,dDtStart,aArrayAnt,cVeiculo,12,6,7,2,3,4,14,15,16,17,18,19,20)
EndIf

//-- Da refresh no objeto da listbox
oPedMan:bLine:={||{ Iif(aArrayAnt[oPedMan:nAT,18]==1,oLiberado,;
					Iif(aArrayAnt[oPedMan:nAT,18]==2,oVeiculo,;
					Iif(aArrayAnt[oPedMan:nAT,18]==3,oHorario,;
					Iif(aArrayAnt[oPedMan:nAT,18]==4,oCalend,oLiberado)))),;
					oDown, oUp,;
					aArrayAnt[oPedMan:nAT,1],;
					aArrayAnt[oPedMan:nAT,2],;
					aArrayAnt[oPedMan:nAT,5],;
					aArrayAnt[oPedMan:nAT,19],;
					aArrayAnt[oPedMan:nAT,16],;
					aArrayAnt[oPedMan:nAT,17],;
					aArrayAnt[oPedMan:nAT,20],;
					aArrayAnt[oPedMan:nAT,6],;
					aArrayAnt[oPedMan:nAT,7],;
					aArrayAnt[oPedMan:nAT,8],;
					aArrayAnt[oPedMan:nAT,9],;
					aArrayAnt[oPedMan:nAT,10],;
					aArrayAnt[oPedMan:nAT,11],;
					aArrayAnt[oPedMan:nAT,21],;
					aArrayAnt[oPedMan:nAT,22],;
					aArrayAnt[oPedMan:nAT,23],;
					aArrayAnt[oPedMan:nAT,24]}}
oPedMan:nAt := nPos
oPedMan:Refresh()

Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OmsTransp ºAutor  ³DL                  º Data ³  01/22/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Associa caminhao para a carga                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5Dl                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OmsTransp(aArrayMan,aArrayCarga,oEnable,oDisable,oMarked,oNoMarked,cHrStart,dDtStart,cGvCodOper,cGvNoProc,cGvPedComOp,aHeaderAdt,aColsAdt,cAliasTRB,cMarca,cDakTransp)
Local aHoras     := {}
Local aButtons   := { { "CARGA" , { || cVeiDisp := OmsCVDisp(aHoras[1],aHoras[2],aHoras[3],aHoras[4],nPeso,nVolume),Iif(!Empty(cVeiDisp),cVeiculo:= cVeiDisp,cVeiculo := cVeiculo )}, OemtoAnsi(STR0164),OemtoAnsi(STR0176) }} //"Disponibilidade"
Local aButtonUsr := {}
Local nI         := 0

Local nPosCarga  := Ascan(aArrayCarga,{|x| x[CARGA_ENABLE] == .T. })
Local cCarga     := ""
Local cIdent     := ""
Local nPeso      := 0
Local nVolume    := 0
Local nPtoEntr   := 0

Local cVeiculo   := ""
Local cMotorista := ""
Local cAjuda1    := ""
Local cAjuda2    := ""
Local cAjuda3    := ""
Local cNomeAju1  := ""
Local cNomeAju2  := ""
Local cNomeAju3  := ""
Local cBitmap    := "PROJETOAP"
Local cPlaca     := Criavar("DA3_PLACA",.F.)
Local cNomeCam   := Criavar("DA3_DESC",.F.)
Local cNomeMot   := Criavar("DA4_NOME",.F.)
Local cVeiDisp   := ""

Local cVeiculo2   := Criavar("DAK_CAMINH",.F.)
Local cNomeVeic2  := Criavar("DA3_DESC",.F.)
Local cPlaca2     := Criavar("DA3_PLACA",.F.)
Local cVeicAnt2   := ""

Local cVeiculo3   := Criavar("DAK_CAMINH",.F.)
Local cNomeVeic3  := Criavar("DA3_DESC",.F.)
Local cPlaca3     := Criavar("DA3_PLACA",.F.)
Local cVeicAnt3   := ""

Local oDlg
Local oVeiculo

Local nOpca      := 0
Local nCapacMax  := 0
Local nLimMax    := 0

Local oFolder
Local lContVei   := GetMV('MV_CONTVEI',,.F.) // Parametro para verificar se o sistema devera' controlar veiculo/motorista
Local nAdiant    := 0
Local oAdiant
Local nPedag     := 0
Local oPedag
Local nInssRet   := 0
Local oInssRet
Local cCodOper   := ""
Local oCodOper
Local cNoProc    := ""
Local oNoProc
Local cOperadora := ""
Local oOperadora
Local cPedComOp  := ""
Local oPedComOp
Local nUsado     := 0
Local cSeekDAT   := ""
Local aNoFields  := {}
Local oTabFre
Local cTipTab    := "  "
Local nOpcX      := 3
Local cTabFre    := ""
Local cRatFre    := ""
Local aRatFre    := {"1-"+STR0015,"2-"+STR0132,"3-"+STR0017,"4-"+STR0029} //"Peso"##"Quantidade"##"Volume"##"Item"
Local nRatFre    := 1
Local nFretAnt   := 0
Local nRatAnt    := 0
Local cCpoCapac  := IIf(SuperGetmv("MV_OMSCAPA",.F.,"1")=="1","DA3_CAPACN","DA3_CAPACM")
Local lOs200Ass  := ExistBlock("OS200ASS")

//Declaradas como Private porque sao utilizadas nas funcoes da getdados do frete.
Private aHeader  := {}
Private aCols    := {}
Private oFrete
Private nFrete   := 0
Private oFreAut
Private nFreAut  := 0
Private oRatFre
Private oTipTab
Private n        := 0

Default aHeaderAdt := {}
Default aColsAdt   := {}
Default cDakTransp := Criavar("A4_COD",.F.)

cCargaID := aArrayCarga[1][2]

aButtons   := { { "CARGA" , { || cVeiDisp := OmsCVDisp(aHoras[1],aHoras[2],aHoras[3],aHoras[4],nPeso,nVolume),Iif(!Empty(cVeiDisp),cVeiculo:= cVeiDisp,cVeiculo := cVeiculo )}, OemtoAnsi(STR0164),OemtoAnsi(STR0176) }} //Disponibilidade

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se existir carga em aberto abro a tela de caminhoes       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If nPosCarga <> 0

	If Len(aArrayMan) > 0

		//Ponto de entrada para adicao de botoes pelo usuario
		If ExistBlock("OS200VEI")
			aButtonUsr := ExecBlock("OS200VEI",.F.,.F.)
			If ValType(aButtonUsr) == "A"  .And. Len(aButtonUsr) > 0
				For nI := 1 To Len(aButtonUsr)
					AAdd(aButtons,aClone(aButtonUsr[nI]))
				Next nI
			EndIf
		EndIf

		//-- Calculo janela de entregas dos clientes da carga
		Oms200Time(cHrStart,dDtStart,aArrayMan,aArrayCarga[nPosCarga,CARGA_VEIC],12,6,7,2,3,4,14,15,16,17,18,19,20)

		cVeiculo   := Iif(!Empty(aArrayCarga[nPosCarga][CARGA_VEIC]) ,aArrayCarga[nPosCarga][CARGA_VEIC] ,Criavar("DA3_COD",.F.))
		cVeiculo2  := Iif(!Empty(aArrayCarga[nPosCarga][CARGA_VEI2]) ,aArrayCarga[nPosCarga][CARGA_VEI2] ,Criavar("DA3_COD",.F.))
		cVeiculo3  := Iif(!Empty(aArrayCarga[nPosCarga][CARGA_VEI3]) ,aArrayCarga[nPosCarga][CARGA_VEI3] ,Criavar("DA3_COD",.F.))
		cMotorista := Iif(!Empty(aArrayCarga[nPosCarga][CARGA_MOTOR]),aArrayCarga[nPosCarga][CARGA_MOTOR],Criavar("DA4_COD",.F.))
		cAjuda1    := Iif(!Empty(aArrayCarga[nPosCarga][CARGA_AJUD1]),aArrayCarga[nPosCarga][CARGA_AJUD1],Criavar("DAU_COD",.F.))
		cAjuda2    := Iif(!Empty(aArrayCarga[nPosCarga][CARGA_AJUD2]),aArrayCarga[nPosCarga][CARGA_AJUD2],Criavar("DAU_COD",.F.))
		cAjuda3    := Iif(!Empty(aArrayCarga[nPosCarga][CARGA_AJUD3]),aArrayCarga[nPosCarga][CARGA_AJUD3],Criavar("DAU_COD",.F.))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de Entrada para alteracao do veiculo.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("OS200MNT")
			aVeiculo := ExecBlock("OS200MNT",.F.,.F.,{cVeiculo,cMotorista,cAjuda1,cAjuda2,cAjuda3,3,cVeiculo2,cVeiculo3})
			If ValType(aVeiculo) == "A" .And. Len(aVeiculo) >= 5
				cVeiculo   := aVeiculo[1]
				cMotorista := aVeiculo[2]
				cAjuda1    := aVeiculo[3]
				cAjuda2    := aVeiculo[4]
				cAjuda3    := aVeiculo[5]
				If Len(aVeiculo) >= 7
					cVeiculo2  := aVeiculo[6]
					cVeiculo3  := aVeiculo[7]
				EndIf
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Guarda o veiculo anterior para da unlock caso troque      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cVeiAnt   := cVeiculo
		cVeicAnt2 := cVeiculo2
		cVeicAnt3 := cVeiculo3


		cCarga   := aArrayCarga[nPosCarga,CARGA_COD]
		cNomeCam := ""
		cPlaca   := ""
		nCapaxMax:= 0
		nLimMax  := 0
		nPeso    := Val(aArrayCarga[nPosCarga,CARGA_PESO])
		nVolume  := Val(aArrayCarga[nPosCarga,CARGA_VOLUM])
		nPtoEntr := Val(aArrayCarga[nPosCarga,CARGA_PTOENT])

		aHoras := { aArrayMan[1][19],;
					aArrayMan[1][16],;
					aArrayMan[Len(aArrayMan)][20],;
					IntToHora(HoraToInt(aArrayMan[Len(aArrayMan)][16],2)+HoraToInt(aArrayMan[Len(aArrayMan)][17],4),2) }

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Dialog Principal.                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cVeiculo)
			DA3->(DbSetOrder(1))
			If  DA3->(MsSeek(xFilial("DA3")+cVeiculo))
				cNomeCam   := DA3->DA3_DESC
				cPlaca     := DA3->DA3_PLACA
				nCapacMax  := DA3->(FieldGet(FieldPos(cCpoCapac)))
				nLimMax    := DA3->DA3_LIMMAX
			EndIf
		EndIf

		If !Empty(cMotorista)
			DA4->(DbSetOrder(1))
			If DA4->(MsSeek(xFilial("DA4")+cMotorista))
				cNomeMot := DA4->DA4_NOME
			EndIf
		EndIf

		If !Empty(cAjuda1)
			DAU->(DbSetOrder(1))
			If DAU->(MsSeek(xFilial("DAU")+cAjuda1))
				cNomeAju1 := DAU->DAU_NOME
			EndIf
		EndIf

		If !Empty(cAjuda2)
			DAU->(DbSetOrder(1))
			If DAU->(MsSeek(xFilial("DAU")+cAjuda2))
				cNomeAju2 := DAU->DAU_NOME
			EndIf
		EndIf

		If !Empty(cAjuda3)
			DAU->(DbSetOrder(1))
			If DAU->(MsSeek(xFilial("DAU")+cAjuda3))
				cNomeAju3 := DAU->DAU_NOME
			EndIf
		EndIf

		DEFINE MSDIALOG oDlg Title OemtoAnsi(STR0112) From 200,001 to 670,690 Pixel //"Associacao do Veiculo"

		@ 0 , 0 BITMAP oBmp RESNAME cBitMap OF oDlg SIZE 48,488 NOBORDER WHEN .F. PIXEL

		@ 030,055 FOLDER oFolder OF oDlg PROMPT OemtoAnsi(STR0014) PIXEL SIZE 275,190
		// Cria os componentes da folder Carga
		@ 012,015 Say OemtoAnsi(STR0014) Size 30,7 OF oFolder:aDialogs[1] Pixel //"Carga:"
		@ 010,050 MsGet cCarga Picture "@!" When .F. Size 25,10 OF oFolder:aDialogs[1] Pixel

		@ 029,010 to 095,270 OF oFolder:aDialogs[1] Pixel
		@ 096,010 to 163,270 OF oFolder:aDialogs[1] Pixel

		@ 037,015 Say OemToAnsi(STR0019) Size 30,10 OF oFolder:aDialogs[1] Pixel //"Veiculo"

		@ 035,050 MSGet oVeiculo VAR cVeiculo Valid ( OmsVldTransp(cVeiculo,cVeiAnt,@cNomeCam,@cPlaca,@nCapacMax,@nLimMax,nPeso,nVolume,nPtoEntr,@cMotorista,@cNomeMot,@cAjuda1,@cNomeAju1,@cAjuda2,@cNomeAju2,@cAjuda3,@cNomeAju3,aHoras,,@cVeiculo2,@cVeiculo3,@cNomeVeic2,@cNomeVeic3,@cPlaca2,@cPlaca3) );
				Picture "@!" F3 "DA3" Size 30,10 OF oFolder:aDialogs[1] Pixel
		@ 035,095 MSGet oNomeCam VAR cNomeCam When .F. Size 148,10 OF oFolder:aDialogs[1] Pixel

		@ 052,015 Say OemtoAnsi(STR0095) Size 30,10 OF oFolder:aDialogs[1] Pixel //"Placa"
		@ 050,050 MSGet oPlaca VAR cPlaca When .F. Size 35,10 OF oFolder:aDialogs[1] Pixel

		@ 052,095 Say OemtoAnsi(STR0096) Size 30,10 OF oFolder:aDialogs[1] Pixel //"Capac.Max"
		@ 050,130 MSGet oCapacMax VAR nCapacMax When .F. Size 35,10 OF oFolder:aDialogs[1] Pixel

		@ 052,180 Say OemtoAnsi(STR0097) Size 30,10 OF oFolder:aDialogs[1] Pixel //
		@ 050,208 MSGet oLimMax VAR nLimMax When .F. Size 35,10 OF oFolder:aDialogs[1] Pixel

		@ 067,015 Say OemtoAnsi("Veículo 2") Size 30,10 OF oFolder:aDialogs[1] Pixel //"Veículo 2"
		@ 065,050 MSGet cVeiculo2 Valid VldReboque(cVeiculo2,@cNomeVeic2,@cPlaca2,aHoras) Picture "@!" F3 "DA3" Size 30,10  OF oFolder:aDialogs[1] Pixel

		@ 065,095 MSGet cNomeVeic2 When .F. Size 70,10 OF oFolder:aDialogs[1] Pixel

		@ 067,180 Say OemtoAnsi("Placa 2") Size 30,10 OF oFolder:aDialogs[1] Pixel //"Placa 2"
		@ 065,208 MSGet cPlaca2 When .F. Size 35,10 OF oFolder:aDialogs[1] Pixel

		@ 082,015 Say OemtoAnsi("Veículo 3") Size 30,10 OF oFolder:aDialogs[1] Pixel //"Veículo 3"
		@ 080,050 MSGet cVeiculo3 Valid VldReboque(cVeiculo3,@cNomeVeic3,@cPlaca3,aHoras) Picture "@!" F3 "DA3" Size 30,10 OF oFolder:aDialogs[1] Pixel

		@ 080,095 MSGet cNomeVeic3 When .F. Size 70,10 OF oFolder:aDialogs[1] Pixel

		@ 082,180 Say OemtoAnsi("Placa 3") Size 30,10 OF oFolder:aDialogs[1] Pixel //"Placa 3"
		@ 080,208 MSGet cPlaca3 When .F. Size 35,10 OF oFolder:aDialogs[1] Pixel

		@ 103,015 Say OemtoAnsi(STR0069) Size 30,10 OF oFolder:aDialogs[1] Pixel //"Motorista"
		@ 101,050 MSGet cMotorista Picture "@!" Valid ( Os200Motor(cMotorista,@cNomeMot) ) F3 "DA4" Size 30,10 OF oFolder:aDialogs[1] Pixel
		@ 101,095 MsGet oNomeMot VAR cNomeMot When .F. Size 148,10 OF oFolder:aDialogs[1] Pixel

		@ 118,015 Say OemtoAnsi(STR0092) Size 40,10 OF oFolder:aDialogs[1] Pixel //"1o. Ajudante"
		@ 116,050 MSGet cAjuda1 Picture "@!" Valid Oms200Aju(cAjuda1,@cNomeAju1,{"",cAjuda2,cAjuda3}) F3 "DAU" Size 30,10 OF oFolder:aDialogs[1] Pixel
		@ 116,095 MsGet oNomeAju1 VAR cNomeAju1 When .F. Size 148,10 OF oFolder:aDialogs[1] Pixel

		@ 133,015 Say OemtoAnsi(STR0093) Size 40,10 OF oFolder:aDialogs[1] Pixel //"2o. Ajudante"
		@ 131,050 MSGet cAjuda2 Picture "@!" Valid Oms200Aju(cAjuda2,@cNomeAju2,{cAjuda1,"",cAjuda3}) F3 "DAU" Size 30,10 OF oFolder:aDialogs[1] Pixel
		@ 131,095 MsGet oNomeAju1 VAR cNomeAju2 When .F. Size 148,10 OF oFolder:aDialogs[1] Pixel

		@ 148,015 Say OemtoAnsi(STR0094) Size 40,10 OF oFolder:aDialogs[1] Pixel //"3o. Ajudante"
		@ 146,050 MSGet cAjuda3 Picture "@!" Valid Oms200Aju(cAjuda3,@cNomeAju3,{cAjuda1,cAjuda2,""}) F3 "DAU" Size 30,10 OF oFolder:aDialogs[1] Pixel
		@ 146,095 MsGet oNomeAju1 VAR cNomeAju3 When .F. Size 148,10 OF oFolder:aDialogs[1] Pixel


		ACTIVATE DIALOG oDlg CENTERED ON INIT (EnchoiceBar( oDlg , { || Iif(MesCodVeic(cVeiculo,cVeiculo2,cVeiculo3),(nOpca := 1,,oDlg:End()),.F.) }, {||nopca := 0,oDlg:End()},,aButtons))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizo carga com o caminhao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpca == 1
			aArrayCarga[nPosCarga, CARGA_VEIC  ] := cVeiculo
			aArrayCarga[nPosCarga, CARGA_VEI2  ] := cVeiculo2
			aArrayCarga[nPosCarga, CARGA_VEI3  ] := cVeiculo3
			aArrayCarga[nPosCarga, CARGA_MOTOR ] := cMotorista
			aArrayCarga[nPosCarga, CARGA_AJUD1 ] := cAjuda1
			aArrayCarga[nPosCarga, CARGA_AJUD2 ] := cAjuda2
			aArrayCarga[nPosCarga, CARGA_AJUD3 ] := cAjuda3

			If lOs200Ass
				ExecBlock("OS200ASS",.F.,.F.)
			EndIf
		EndIf
		Oms200Time(cHrStart,dDtStart,aArrayMan,aArrayCarga[nPosCarga,CARGA_VEIC],12,6,7,2,3,4,14,15,16,17,18,19,20)
	Else
		Help(" ",1,"OMSPEDMARK") //Não existem pedidos selecionados para a visualização
	EndIf

Else
	Help(" ",1,"DLACGDISP") //Não existe carga disponível aberta.
EndIf

oMark:oBrowse:Refresh()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OmsVldTranspºAutor  ³DL                 º Data ³  01/22/01  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida caminhao na associacao da carga                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5Dl                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OmsVldTransp(cVeiculo,cVeiAnt, cNomeCam, cPlaca,nCapacMax ,nLimMax ,nPeso,nVolume,nPtoEntr,cMotorista,cNomeMot,cAjuda1,cNomeAju1,cAjuda2,cNomeAju2,cAjuda3,cNomeAju3,aHoras,lContVei,cVeiculo2,cVeiculo3,cNomeVeic2,cNomeVeic3,cPlaca2,cPlaca3)
Local lRet      := .T.
Local nRatFre   := 1
Local cCpoCapac := IIf(SuperGetmv("MV_OMSCAPA",.F.,"1")=="1","DA3_CAPACN","DA3_CAPACM")
Local nCapac    := 0
Local cCplInt   := SuperGetMv("MV_CPLINT",.F.,"2") 
Local lAssociaV := SuperGetmv("MV_CPLTVO",.F.,"1")

Default lContVei   := GetMV('MV_CONTVEI',,.F.) // Parametro para verificar se o sistema devera controlar veiculo/motorista

	If  !Empty(cVeiAnt) .And. cVeiAnt <> cVeiculo
		DA3->(DbSetOrder(1))
		If  DA3->(DbSeek(xFilial("DA3")+cVeiAnt))
			DA3->(MsUnlock())
		EndIf
	EndIf

	DA3->(DbSetOrder(1))
	If  DA3->(DbSeek(xFilial("DA3")+cVeiculo))

		  //Integração OMSxCPL
		 If DAK->(ColumnPos("DAK_VIAROT")) > 0 .And. cCplInt == '1' .And. !l200Auto
			DK0->(DbSetOrder(2))
			If DK0->(DbSeek(xFilial("DK0")+DAK->DAK_COD))
				If DK0->DK0_TIPVEI <> DA3->DA3_TIPVEI
					If lAssociaV == "1" //Impedir
						Help(" ",1,"OMS200ASSVEI")// O veículo deve ser do mesmo tipo informado pelo Cockpit Logístico. 
						lRet := .F.
					ElseIf lAssociaV == "2"
						If !(MsgYesNo(STR0266," ")) 
							lRet := .F.
						EndIf 
					EndIf
					EndIf
				EndIf
			DK0->(MsUnlock())
		 EndIf
		  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o peso, o volume e os pontos de entrega ultrapassan os limites³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Pergunte("OMS200",.F.) //Parametro da Montagem de Cargas
		If  mv_par05 == 1 .And. lRet
			nCapac := DA3->(FieldGet(FieldPos(cCpoCapac)))
			If ((nPeso    > nCapac)           .Or. ;
				(nVolume  > DA3->DA3_VOLMAX)  .Or. ;
				(nPtoEntr > DA3->DA3_LIMMAX)) .And.;
				DA3->DA3_ATIVO == "1"
				Help(" ",1,"OMSULTCARG") //Caminhao nao suporta carga montada
				lRet := .F.
			ElseIf  DA3->DA3_ATIVO == "2"
				Help(" ",1,"OMSCAMINDS")  //Caminhao indisponivel
				lRet := .F.
			EndIf
		EndIf
		Pergunte("OMS20A",.F.) //Restaura Parametros da tela de Cargas
		
		If  lRet .And. (!Empty(cVeiAnt) .Or. IsIncallstack("Os200Assoc")) .And. cVeiAnt <> cVeiculo
			If !OmsVeiDisp(cVeiculo,aHoras[1],aHoras[2],aHoras[3],aHoras[4])
				Help(" ",1,"OMSVEIEMP") //Veículo já empenhado em outra carga ou viagem.
				lRet := .F.
			EndIf       
		EndIf
		If  lRet
			If !RecLock("DA3")
				lRet := .F.
			EndIf
		EndIf
		If  lRet
			If  Empty(cMotorista)
				cMotorista := DA3->DA3_MOTORI
			EndIf
			If  lRet
				cNomeCam   := DA3->DA3_DESC
				cPlaca     := DA3->DA3_PLACA
				nCapacMax  := DA3->DA3_CAPACM
				nLimMax    := DA3->DA3_LIMMAX
				If !Empty(cMotorista) 
					DA4->(DbSetOrder(1))
					If  DA4->(MsSeek(xFilial("DA4")+DA3->DA3_MOTORI)) 
						cMotorista  := DA3->DA3_MOTORI
						cNomeMot    := DA4->DA4_NOME
						//-- 1o. Ajudante
						DAU->(DbSetOrder(1))
						If  DAU->(MsSeek(xFilial("DAU")+DA4->DA4_AJUDA1)) .AND. Empty(cAjuda1) 
							cAjuda1   := DAU->DAU_COD
							cNomeAju1 := DAU->DAU_NOME
						EndIf
						//-- 2o. Ajudante
						DAU->(DbSetOrder(1))
						If  DAU->(MsSeek(xFilial("DAU")+DA4->DA4_AJUDA2)) .AND. Empty(cAjuda2) 
							cAjuda2   := DAU->DAU_COD
							cNomeAju2 := DAU->DAU_NOME
						EndIf
						//-- 3o. Ajudante
						DAU->(DbSetOrder(1))
						If  DAU->(MsSeek(xFilial("DAU")+DA4->DA4_AJUDA3)) .AND. Empty(cAjuda3) 
							cAjuda3   := DAU->DAU_COD
							cNomeAju3 := DAU->DAU_NOME
						EndIf
					EndIf
				Else
				cAjuda1   := Criavar("DAU_COD",.F.)
				cAjuda2   := Criavar("DAU_COD",.F.)
				cAjuda3   := Criavar("DAU_COD",.F.)
				cNomeMot  := ""
				cNomeAju1 := ""
				cNomeAju2 := ""
				cNomeAju3 := ""     
				EndIf
			EndIf
			oNomeCam:Refresh()
			oPlaca:Refresh()
			oCapacMax:Refresh()
			oLimMax:Refresh()
			oNomeMot:Refresh()
		EndIf
		//-- Ponto de Entrada para validar o veiculo
		If lRet
			If ExistBlock("OM200VEI")
				lRetPE := ExecBlock("OM200VEI",.F.,.F.,{cVeiculo})
				lRet   := If(ValType(lRetPE)=="L", lRetPE, lRet)
			EndIf
		EndIf
	ElseIf !Empty(cVeiculo)
		Help(" ",1,"REGNOIS")//Mensagem de registro nao relacionado
		lRet := .F.
	ElseIf Empty(cVeiculo)
		cVeiculo2  := ""
		cVeiculo3  := ""
		cNomeCam   := ""
		cNomeVeic2 := ""
		cNomeVeic3 := ""
		cPlaca     := ""
		cPlaca2    := ""
		cPlaca3    := ""
		nCapacMax  := ""
		nLimMax    := ""
		cMotorista := ""
		cNomeMot   := ""
		cAjuda1    := Criavar("DAU_COD",.F.)
		cAjuda2    := Criavar("DAU_COD",.F.)
		cAjuda3    := Criavar("DAU_COD",.F.)
		cNomeAju1  := ""
		cNomeAju2  := ""
		cNomeAju3  := ""    
		oNomeCam:Refresh()
		oPlaca:Refresh()
		oCapacMax:Refresh()
		oLimMax:Refresh()
		oNomeMot:Refresh()
	EndIf

Return( lRet )

//-----------------------------------------------------
/*/{Protheus.doc} MesCodVeic
Valida se os códigos de veículo informados são iguais entre si

@author  Guilherme A. Metzger
@version P12
@since   15/12/2017
/*/
//------------------------------------------------------
Static Function MesCodVeic(cVeiculo,cVeiculo2,cVeiculo3)

	If (!Empty(cVeiculo2) .And. AllTrim(cVeiculo2) $ (cVeiculo+cVeiculo3)) .Or.;
	   (!Empty(cVeiculo3) .And. AllTrim(cVeiculo3) $ (cVeiculo+cVeiculo2))
		MsgAlert("Os veículos informados devem ser diferentes entre si!",OMSA20001)
		Return .F.
	EndIf

Return .T.

//-----------------------------------------------------
/*/{Protheus.doc} VldReboque
Efetua a validação dos campos Veículo 2 e Veículo 3
da tela de Associação de Veículos

@author  Guilherme A. Metzger
@version P12
@since   14/12/2017
/*/
//------------------------------------------------------
Static Function VldReboque(cVeiculo,cNomeVeic,cPlaca,aHoras)

	If Empty(cVeiculo)
		Return .T.
	EndIf

	DA3->(DbSetOrder(1))
	If  DA3->(DbSeek(xFilial("DA3")+cVeiculo))
		If !OmsVeiDisp(cVeiculo,aHoras[1],aHoras[2],aHoras[3],aHoras[4])
			Help(" ",1,"OMSVEIEMP") // Veículo já empenhado em outra carga ou viagem
			Return .F.
		EndIf
		cNomeVeic := DA3->DA3_DESC
		cPlaca    := DA3->DA3_PLACA
	Else
		Help(" ",1,"REGNOIS") // Mensagem de registro nao relacionado
		Return .F.
	EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OmsVldSeq ºAutor  ³DL                  º Data ³  01/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao Validacao da sequencia na carga se ja existe        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cSequencia := Sequencia digitada                           º±±
±±º          ³ cCarga     := Carga Disponivel para verificacao            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OmsVldSeq(cSequencia,cRota,aArrayMan)
Local lRet := .T.
If  Ascan(aArrayMan,{|x| x[1]+x[2] == cSequencia+cRota}) > 0
	lRet := .F.
	Help(" ",1,"OMSSEQEXIS") //Sequencia ja existe na carga disponivel
EndIf

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³Os200Estor³ Autor ³ DL                    ³ Data ³ 19/01/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Processa o estorno de cargas indicadas                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Ap5Dl                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revisao  ³                                          ³ Data ³ 27.01.00   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200Estor()
Local cMens     := ""
Local lProcessa := .T.
Local lRetPE    := .T.
Local lBloqueio := OsBlqExec(DAK->DAK_COD, DAK->DAK_SEQCAR)
Local cCplInt     := SuperGetMv("MV_CPLINT",.F.,"2") 

//Integração OMSxCPL
If DAK->(ColumnPos("DAK_VIAROT")) > 0
	If !Empty(DAK_VIAROT) .And. cCplInt == '1'
		// Se carga totalmente aberta, então pode gerar estorno via SIGAOMS
		IF !(DAK->DAK_FEZNF == '2' .And.;
			 DAK->DAK_ACECAR == '2' .And.;
			 (DAK->DAK_BLQCAR == '2' .Or. DAK->DAK_BLQCAR == ' ') .And.;
			 (DAK->DAK_JUNTOU == 'MANUAL' .Or. DAK->DAK_JUNTOU == 'ASSOCI' .Or. DAK->DAK_JUNTOU == 'JUNTOU'))
			lProcessa := .F.
		Endif
			
		IF !lProcessa
			Help(" ",1,"OMS200ESTCPL")//Carga gerada pela integração com o Cockpit Logístico, estorno não permitido.
		Endif
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico se a carga ja foi unitizada impossibilitando o estorno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lProcessa .and. ( DAK->DAK_FLGUNI == "1" )
	Help(" ",1,"OMS200CUNI") //A carga mencionada já foi unitizada.
	lProcessa := .F.
EndIf
If lProcessa .And. ( DAK->DAK_FEZNF == "1" )
	Help(" ",1,"OMS200CFAT") //Esta carga já se encontra faturada.
	lProcessa := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe o campo e se esta bloqueada                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lProcessa .And. (DAK->DAK_BLQCAR == '1' .Or. lBloqueio)
	lProcessa := .F.
	Help(" ",1,"OMS200CGBL") //Carga bloqueada ou com serviço em execução.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impede o estorno de Cargas com Servico de WMS jah executado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lProcessa
   lProcessa := WmsAvalDAK(DAK->DAK_COD,DAK->DAK_SEQCAR)
EndIf

//-- Template DCL-EST - Validacao do estorno de Cargas com Compartimentos/Lacres associados.
If lProcessa .And. ExistTemplate("OMSA200P")
	lRetPE    := ExecTemplate("OMSA200P",.F.,.F.,{DAK->DAK_COD,DAK->DAK_SEQCAR})
	lProcessa := If(ValType(lRetPE)=="L", lRetPE, lProcessa)
EndIf

// AGROINDUSTRIA - Verifica se existe agendamento e não deixa estornar
If lProcessa .And. FindFunction("OGX225K") .And. (SuperGetMV("MV_AGRUBS", .F., .F.))
	If !OGX225K(DAK->DAK_FILIAL, DAK->DAK_COD, DAK->DAK_SEQCAR)
		lProcessa := .F. 
	EndIf
EndIF

//--PE antes da pergunta se deseja ou não realizar o estorno
If lProcessa .And. ExistBlock("OMSA200P")
	lRetPE    := ExecBlock("OMSA200P",.F.,.F.,{DAK->DAK_COD,DAK->DAK_SEQCAR})
	lProcessa := If(ValType(lRetPE)=="L", lRetPE, lProcessa)
EndIf

If lProcessa
	cMens := OemToAnsi(STR0052) //"Confirma estorno das Cargas selecionadas ? Os Pedidos de Venda contidos nestas "
	cMens := cMens + OemToAnsi(STR0053) //"Cargas voltarao a ficar sem carga definida e aptos a serem utilizados em outras Cargas."
	If MsgYesNo(cMens,OemToAnsi(STR0054)) //"ATEN€AO"
		Processa( { || Os200ProcEst(DAK->DAK_COD) }, cCadastro, OemtoAnsi(STR0055) ) //"Estornando Cargas..."
		
		// Atualiza as informações das tabelas da integração Cockpit Logístico
		If DAK->(ColumnPos("DAK_VIAROT")) > 0 
			If !Empty(DAK->DAK_VIAROT) .And. cCplInt == '1'
				dbSelectArea('DK0')
				DK0->(dbSetOrder(2))
				If DK0->(dbSeek(xFilial('DK0')+DAK->DAK_COD))
					RecLock('DK0',.F.)
					DK0->DK0_CARGER := '2'
					DK0->DK0_CARGA  := ''
					DK0->(MsUnLock())
				EndIf
			Endif
		Endif
	EndIf
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³Os200ProcEst³ Autor ³ DL                  ³ Data ³ 19/01/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Efetivamente estorna as cargas indicadas                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Ap5Dl                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200ProcEst(cCarga,cDakTransp)
Local aArea     := GetArea()
Local aAreaSC9  := SC9->(GetArea())
Local nTpVlEnt  := OsVlEntCom()
Local nRegSC9   := 0
Local cFilPV    := ""
Local lOS200Est := ExistBlock("OS200EST")
Local lContinua := .T.
Local lDclNew   := SuperGetMv("MV_DCLNEW",.F.,.F.)
Local oMdl

Default cDakTransp := Criavar("A4_COD",.F.)

If FindFunction("MaEnvEAI")
	oMdl := MaEnvEAI(/*cEmpX*/, /*cFilX*/, /*nOpcx*/5, /*cMainModel*/"OMSA200", /*aStruModel*/, /*lHelp*/, /*lEnvia*/.F., /*lLoadModel*/, /*oMdl*/, /*cXml*/, /*cFunName*/)
EndIf

Begin Transaction

	If lOS200Est
		ExecBlock("OS200EST",.F.,.F.,{DAK->DAK_COD,DAK->DAK_SEQCAR})
	EndIf

	DbSelectArea("DAI")
	DAI->(DbSetOrder(1)) //--DAI_FILIAL+DAI_COD+DAI_SEQCAR+DAI_SEQUEN+DAI_PEDIDO
	DAI->(MsSeek(xFilial("DAI")+DAK->DAK_COD+DAK->DAK_SEQCAR))
	While DAI->(!Eof()) .And. xFilial("DAI") == DAI->DAI_FILIAL .And.;
		DAK->DAK_COD    == DAI->DAI_COD .And.;
		DAK->DAK_SEQCAR == DAI->DAI_SEQCAR

		cFilPv := IIf(nTpVlEnt<>1,DAI->DAI_FILPV,xFilial("SC9"))
		DbSelectArea("SC9")
		SC9->(DbSetOrder(5)) //-- C9_FILIAL+C9_CARGA+C9_SEQCAR+C9_SEQENT
		SC9->(MsSeek(OsFilial("SC9",cFilPv)+DAK->DAK_COD+DAK->DAK_SEQCAR))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Limpa a carga do SC9                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While SC9->(!Eof()) .And. SC9->C9_FILIAL == cFilPv .And.;
				SC9->C9_CARGA  == DAK->DAK_COD .And.;
				SC9->C9_SEQCAR == DAK->DAK_SEQCAR

			//-- Guarda RecNo
			SC9->(DbSkip())
			nRegSC9 := SC9->(Recno())
			SC9->(DbSkip(-1))

			SC5->(dbSetOrder(1)) //C5_FILIAL+C5_NUM
			If SC5->(MsSeek(OsFilial("SC5",cFilPv)+SC9->C9_PEDIDO))
				// Exclui a Transportadora do pedido de venda
				If DAK->(FieldPos('DAK_TRANSP')) > 0
					If !Empty( DAK->DAK_TRANSP )
						RecLock('SC5',.F.)
						SC5->C5_TRANSP := ""
						MsUnlock()
					EndIf
				EndIf
			EndIf
			//Exclui a integração com o módulo WMS
			//-- 1=no Pedido;2=na Montagem da Carga;3=na Unitizacao da Carga
			If SC5->C5_GERAWMS <> "1" .And. IntWms(SC9->C9_PRODUTO) .And. !Empty(SC9->C9_SERVIC)
				WmsUndoPed(SC9->(Recno()))
			EndIf
			//-- 8.Estorno Mont.Carga
			MaAvalSC9("SC9",8)
			//-- Restaura RecNo
			SC9->(MsGoTo(nRegSC9))
		EndDo

		DbSelectArea("DAI")
		DAI->(DbSkip())
	EndDo

	//-- Template DCL-EST - Estorno de Cargas com Compartimentos/Lacres associados.
	If lDclNew
		DCLOS200ES(DAK->DAK_COD,DAK->DAK_SEQCAR)
	ElseIf ExistTemplate("OS200ES2")
		ExecTemplate("OS200ES2",.F.,.F.,{DAK->DAK_COD,DAK->DAK_SEQCAR})
	EndIf
	//-- PE executado no final do estorno da carga
	If ExistBlock("OS200ES2")
		ExecBlock("OS200ES2",.F.,.F.,{DAK->DAK_COD,DAK->DAK_SEQCAR})
	EndIf

	//-- Integração Protheus x GFE (EXCLUSAO)
	If !OMSA200IPG(5,,,.T.,,,,cDakTransp)
		DisarmTransaction()
		lContinua := .F.
	EndIf

End Transaction

If lContinua
	If FindFunction("MaEnvEAI")
		MaEnvEAI(/*cEmpX*/, /*cFilX*/, /*nOpcx*/5, /*cMainModel*/ "OMSA200", /*aStruModel*/, /*lHelp*/, /*lEnvia*/, /*lLoadModel*/.F., oMdl, /*cXml*/, /*cFunName*/)
	EndIf
EndIf

RestArea( aAreaSC9 )
RestArea( aArea    )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Os200Manut³ Autor ³ DL                    ³ Data ³ 02/07/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Manipulacao de Pedidos por Carga                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico (DISTRIBUIDORES)                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200Manut(cAlias,nReg,nOpc)

Local aPosObj   := {}
Local aObjects  := {}
Local aSize     := {}
Local aInfo     := {}
Local aRecno    := {}
Local aButtons  := {}
Local aAcho     := {"DAK_COD",  "DAK_SEQCAR","DAK_ROTEIR","DAK_CAMINH","DAK_MOTORI","DAK_PESO",  "DAK_CAPVOL","DAK_PTOENT",;
					"DAK_VALOR","DAK_DATA",  "DAK_HORA",  "DAK_AJUDA1","DAK_AJUDA2","DAK_AJUDA3","DAK_FLGUNI","DAK_HRSTAR","DAK_TRANSP","DAK_NOMTRA"}
Local aCpos := {"DAK_TRANSP","DAK_NOMTRA"}
Local cHrStart  := ""
Local dDtStart  := CTOD( "" )
Local nOpca     := 0
Local lProcessa := .T.
Local lBloqueio := OsBlqExec(DAK->DAK_COD, DAK->DAK_SEQCAR)

Local cSeek     := ""
Local cWhile    := ""
Local bCond     := {|| .T.}                  // Se bCond .T. executa bAction1, senao executa bAction2
Local bAction1  := {|| Oms200Rec(@aRecno) } // Retornar .T. para considerar o registro e .F. para desconsiderar
Local bAction2  := {|| .F. }                 // Retornar .T. para considerar o registro e .F. para desconsiderar
Local cCplInt   := SuperGetMv("MV_CPLINT",.F.,"2")  

Private cCadastro := Iif(nOpc == 5,OemtoAnsi(STR0056),OemtoAnsi(STR0147)) //"Manipulacao de Pedidos Por Carga"
Private aTela[0][0],aGets[0]

Private lWmsPergEP := .T.

AAdd( aButtons ,{ "PESQUISA" ,{ || GdSeek(oGetD,OemtoAnsi(STR0060)) },          OemtoAnsi(STR0060),OemtoAnsi(STR0060) } ) //"Pesquisar"
AAdd( aButtons ,{ "CARGASEQ" ,{ || Os200SeqMn(aRecno,@cHrStart,@dDtStart)}, OemtoAnsi(STR0009),OemtoAnsi(STR0167) } ) //"Sequencia de Entrega"###"Seq. Ent."
AAdd( aButtons ,{ "EXCLUIR"  ,{ || Os200DelSC9()},                              OemtoAnsi(STR0214),OemtoAnsi(STR0213) } ) //"Estorno do item do pedido"###"Est.Ped"

//Integração OMSxCPL
If DAK->(ColumnPos("DAK_VIAROT")) > 0
	If !Empty(DAK->DAK_VIAROT) .And. cCplInt == '1' 
		Help(" ",1,"OMS200MNTCPL")//Carga gerada pela integração com o Cockpit Logístico, manutenção não permitida.
		Return
	EndIf
EndIf
If  GetMV("MV_MANCARG") == "N" .And. DAK->DAK_FEZNF == "1"
	Help(" ",1,"OMS200CFAT") //Esta carga já se encontra faturada.
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Primeiro verifica se a carga selecionada ainda pode ser edit.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(DAK->DAK_JUNTOU) .And. DAK->DAK_JUNTOU != "JUNTOU" .And. DAK->DAK_JUNTOU != "MANUAL" .And. DAK->DAK_JUNTOU != "ASSOCI"
	Help(" ",1,"DS2602141") //A carga selecionada está indisponível para manipulaçães.
	lProcessa := .F.
EndIf

If DAK->DAK_ACECAR == "1"
	Help(" ",1,"DS2602143") //Retorno de Cargas já realizado, não é possível a ManipulaçÆo desta Carga.
	lProcessa := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe o campo e se esta bloqueada                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If DAK->DAK_BLQCAR == '1' .Or. lBloqueio
	lProcessa := .F.
	Help(" ",1,"OMS200CGBL") //Carga bloqueada ou com serviço em execução.
EndIf

If lProcessa

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria variaveis M->????? da Enchoice                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegToMemory( "DAK", .F., .F. )
	SoftLock("DAK")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega a data e hora de inicio da carga gravada                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cHrStart := DAK->DAK_HRSTAR
	dDtStart := DAK->DAK_DATA

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria aHeader da GetDados                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nUsado  := 0
	aHeader := {}
	n       := 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader e aCols                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³FillGetDados( nOpcx, cAlias, nOrder, cSeekKey, bSeekWhile, uSeekFor, aNoFields, aYesFields, lOnlyYes,       ³
	//³              cQuery, bMountFile, lInclui )                                                                 ³
	//³nOpcx        - Opcao (inclusao, exclusao, etc).                                                             ³
	//³cAlias       - Alias da tabela referente aos itens                                                          ³
	//³nOrder       - Ordem do SINDEX                                                                              ³
	//³cSeekKey     - Chave de pesquisa                                                                            ³
	//³bSeekWhile   - Loop na tabela cAlias                                                                        ³
	//³uSeekFor     - Valida cada registro da tabela cAlias (retornar .T. para considerar e .F. para desconsiderar ³
	//³               o registro)                                                                                  ³
	//³aNoFields    - Array com nome dos campos que serao excluidos na montagem do aHeader                         ³
	//³aYesFields   - Array com nome dos campos que serao incluidos na montagem do aHeader                         ³
	//³lOnlyYes     - Flag indicando se considera somente os campos declarados no aYesFields + campos do usuario   ³
	//³cQuery       - Query para filtro da tabela cAlias (se for TOP e cQuery estiver preenchido, desconsidera     ³
	//³               parametros cSeekKey e bSeekWhiele)                                                           ³
	//³bMountFile   - Preenchimento do aCols pelo usuario (aHeader e aCols ja estarao criados)                     ³
	//³lInclui      - Se inclusao passar .T. para qua aCols seja incializada com 1 linha em branco                 ³
	//³aHeaderAux   -                                                                                              ³
	//³aColsAux     -                                                                                              ³
	//³bAfterCols   - Bloco executado apos inclusao de cada linha no aCols                                         ³
	//³bBeforeCols  - Bloco executado antes da inclusao de cada linha no aCols                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("DAI")
	cSeek  := xFilial("DAI")+DAK->DAK_COD+DAK_SEQCAR
	cWhile := "DAI_FILIAL+DAI_COD+DAI_SEQCAR"
	FillGetDados(2,"DAI",1,cSeek,{|| &cWhile },{{bCond,bAction1,bAction2}},/*aNoFields*/,/*aYesFields*/,/*lOnlyYes*/,/*cQuery*/,/*bMontCols*/,/*Inclui*/,/*aHeaderAux*/,/*aColsAux*/,/*bAfterCols*/,/*bBeforeCols*/)    

	// Carrega maualmente a validacao do campo DAI_COD pois a funcao esta no fonte e nao nao no dicionario.
	aHeader[GDFieldPos("DAI_COD")][6] := "D200VlCg2()"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a Modelo 3                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MsAdvSize()
	AAdd( aObjects, { 100, 100, .T., .T. } )
	AAdd( aObjects, { 200, 200, .T., .T. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
	aPosObj := MsObjSize( aInfo, aObjects,.T.)

	DEFINE MSDIALOG oDlg1 TITLE cCadastro From aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe as informacoes fixas de acordo com a opcao escolhida.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("DAK")
	EnChoice("DAK", nReg, 2, , , , aAcho,aPosObj[1], aCpos, 3, , , , , , .F.)

	DbSelectArea("DAI")
	oGetD := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"Os200LOk","AllWaysTrue()", ,.T., Nil,,,Len(aCols))

	ACTIVATE MSDIALOG oDlg1 ON INIT EnchoiceBar(oDlg1,{||nOpcA := 1,If(OS200TOk().And.oGetd:TudoOk(),If(!Obrigatorio(aGets,aTela),nOpcA := 0,oDlg1:End()),nOpcA := 0)},{||oDlg1:End()},,aButtons)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se o retorno for verdadeiro, grava os dados alterados        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpca == 1
		Begin Transaction
			lGravou := Os200ProcMan(aRecno)
			If ( !lGravou )
			Else
				If ( __lSX8 )
					ConfirmSX8()
					EvalTrigger()
				EndIf
			EndIf
		End Transaction
	Else
		If ( __lSX8 )
			RollBackSX8()
		EndIf
	EndIf
	MsUnlockAll()

EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Os200ProcManºAutor  ³DL                 º Data ³  01/19/01  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processamento da manipulacao da carga                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5Dl                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200ProcMan()

Local aRotas     := {}
Local nPosCar    := AScan( aHeader ,{|x|Alltrim(x[2])=="DAI_COD"   } )
Local nPosSeqCar := AScan( aHeader ,{|x|Alltrim(x[2])=="DAI_SEQCAR"} )
Local nPosSeq    := AScan( aHeader ,{|x|Alltrim(x[2])=="DAI_SEQUEN"} )
Local nPosPed    := AScan( aHeader ,{|x|Alltrim(x[2])=="DAI_PEDIDO"} )
Local nPosCli    := AScan( aHeader ,{|x|Alltrim(x[2])=="DAI_CLIENT"} )
Local nPosLoja   := AScan( aHeader ,{|x|Alltrim(x[2])=="DAI_LOJA"  } )
Local nPosRota   := AScan( aHeader ,{|x|Alltrim(x[2])=="DAI_ROTEIR"} )
Local nPosZona   := AScan( aHeader ,{|x|Alltrim(x[2])=="DAI_PERCUR"} )
Local nPosSetor  := AScan( aHeader ,{|x|Alltrim(x[2])=="DAI_ROTA"  } )
Local nPosTime   := AScan( aHeader ,{|x|Alltrim(x[2])=="DAI_CHEGAD"} )
Local nPosSrv    := AScan( aHeader ,{|x|Alltrim(x[2])=="DAI_TMSERV"} )
Local nPosDtC    := AScan( aHeader ,{|x|Alltrim(x[2])=="DAI_DTCHEG"} )
Local nPosDtS    := AScan( aHeader ,{|x|Alltrim(x[2])=="DAI_DTSAID"} )

Local nRegSC9    := 0
Local nUsado     := Len(aHeader)+1
Local nTpVlEnt   := OsVlEntCom()
Local nElem      := 0
Local lTransp      := DAK->(FieldPos("DAK_TRANSP")) > 0

Local cCarOri    := M->DAK_COD
Local cSeqOri    := M->DAK_SEQCAR
Local cRota      := ""

Local lGravou    := .F.

Local cCarga      := ""
Local cSequencia := ""
Local cFilPv     := IIf(nTpVlEnt<>1,DAI->DAI_FILPV,xFilial("SC9"))

Local lNumProp   := SuperGetMv("MV_EMITMP",.F.,"0") == "1" .And. SuperGetMv("MV_INTGFE2",.F.,"2") == "1"
Local cCgcTransp := ""

//-- Grava no cabecalho da carga os horarios!
RecLock("DAK")
DAK->DAK_DATA   := M->DAK_DATA
DAK->DAK_HORA   := M->DAK_HORA
DAK->DAK_HRSTAR := M->DAK_HRSTAR
If lTransp
	DAK->DAK_TRANSP := M->DAK_TRANSP
EndIf
MsUnlock()

//-- Varre todas as linhas do aCols
aCols := aSort(aCols,,,{|x,y| x[nPosCar]+x[nPosSeqCar]+x[nPosSeq] < y[nPosCar]+y[nPosSeqCar]+y[nPosSeq]})
For nElem := 1 to Len(aCols)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona o item de carga correspondente a linha do aCols    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("DAI")
	DAI->(DbSetOrder(4)) //DAI_FILIAL+DAI_PEDIDO+DAI_COD+DAI_SEQCAR
	If MsSeek(xFilial("DAI")+aCols[nElem][nPosPed]+cCarOri+cSeqOri)
		
		If lTransp
			//Altera a Transportadora do Pedido
			If !Empty(M->DAK_TRANSP)
				DbSelectArea("SC5")
				SC5->(DbSetOrder(1))
				If SC5->(MsSeek(xFilial("SC5")+DAI->DAI_PEDIDO))
					If SC5->C5_TRANSP <> M->DAK_TRANSP
						RecLock('SC5',.F.)
						SC5->C5_TRANSP := M->DAK_TRANSP
						MsUnlock()
					EndIf
				EndIf
			EndIf
			//Altera a Transportadora do Romaneio
			If AliasIndic('GWN')                
				DbSelectArea("GWN")
				GWN->(DbSetOrder(1))
				If GWN->(MsSeek(xFilial("GWN")+M->DAK_COD+M->DAK_SEQCAR))
					If lNumProp
						cCgcTransp := Posicione('GU3',13,xFilial('GU3')+M->DAK_TRANSP,'GU3_CDEMIT')
					ELse
						cCgcTransp := Posicione('SA4',1,xFilial('SA4')+M->DAK_TRANSP,'A4_CGC')
					EndIf
						RecLock('GWN',.F.)
						GWN->GWN_CDTRP := cCgcTransp
						MsUnlock()
				EndIf
			EndIf
		EndIf           

		
		//-- Verifica se usa Operador Logistico: Entrega compartilhada (pedidos de outras filiais)
		cFilPv := IIf(nTpVlEnt<>1,DAI->DAI_FILPV,xFilial("SC9"))

		Do Case

		Case !aCols[nElem][nUsado] .And.( aCols[nElem][nPosSeq] <> DAI->DAI_SEQUEN )

			//-- Procura no SC9 o registro correspondente e atualiza a carga
			DbSelectArea("SC9")
			SC9->(DbSetOrder(5)) //C9_FILIAL+C9_CARGA+C9_SEQCAR+C9_SEQENT
			If MsSeek(OsFilial("SC9",cFilPv)+DAI->DAI_COD+DAI->DAI_SEQCAR+DAI->DAI_SEQUEN)
				While !Eof() .And.  SC9->(C9_FILIAL + C9_CARGA + C9_SEQCAR + C9_SEQENT) == ;
									OsFilial("SC9",cFilPv)+DAI->(DAI_COD + DAI_SEQCAR + DAI_SEQUEN)
					SC9->(DbSkip())
					nRegSC9 := SC9->(Recno())
					SC9->(DbSkip(-1))
					If DAI->DAI_PEDIDO == SC9->C9_PEDIDO
						RecLock("SC9")
						SC9->C9_SEQENT:= aCols[nElem][nPosSeq]
						MsUnlock()
						SF2->(DbSetOrder(1))//F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
						If SF2->(MsSeek(xFilial("SF2")+SC9->C9_NFISCAL+SC9->C9_SERIENF+SC9->C9_CLIENTE+SC9->C9_LOJA)) .And. ;
							SF2->F2_SEQENT <> SC9->C9_SEQENT
							RecLock("SF2")
							SF2->F2_SEQENT := aCols[nElem][nPosSeq]
							MsUnlock()
						EndIf
					EndIf
					SC9->(MsGoto(nRegSC9))
				EndDo
			EndIf
			Reclock("DAI")
			DAI->DAI_SEQUEN := aCols[nElem,nPosSeq]
			If !Empty( nPosSrv )
				DAI->DAI_TMSERV := aCols[nElem,nPosSrv ]
			EndIf
			If !Empty( nPosTime )
				DAI->DAI_CHEGAD := aCols[nElem,nPosTime]
			EndIf
			If !Empty( nPosDtC )
				DAI->DAI_DTCHEG := aCols[nElem,nPosDtC ]
			EndIf
			If !Empty( nPosDtS )
				DAI->DAI_DTSAID := aCols[nElem,nPosDtS ]
			EndIf
			MsUnlock()

		//-- Verifica se houve alteracao do numero da carga
		Case !aCols[nElem][nUsado] .And. ( aCols[nElem][nPosCar   ] <> DAI->DAI_COD .Or. ;
											aCols[nElem][nPosSeqcar] <> DAI->DAI_SEQCAR )

			DbSelectArea("SC9")
			SC9->(DbSetOrder(1))
			If MsSeek(OsFilial("SC9",cFilPv)+aCols[nElem][nPosPed])
				While SC9->(!Eof()) .And. SC9->C9_FILIAL == OsFilial("SC9",cFilPv) .And.;
						SC9->C9_PEDIDO  == aCols[nElem][nPosPed]
					If SC9->C9_CARGA == cCarOri .And. SC9->C9_SEQCAR == cSeqOri
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Exclui o SC9 da carga origem                                   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						MaAvalSC9("SC9",8)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Atualiza SC9 com a nova carga                                  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Reclock("SC9",.F.)
						SC9->C9_CARGA  := aCols[nElem][nPosCar   ]
						SC9->C9_SEQCAR := aCols[nElem][nPosSeqCar]
						SC9->C9_SEQENT := OsSeqEnt(SC9->C9_CARGA,SC9->C9_SEQCAR,SC9->C9_PEDIDO)
						MsUnlock()
						//-- Array com os dados da roteirizacao
						//   [01] Codigo da Rota
						//   [02] Codigo da Zona
						//   [03] Codigo do Setor
						//   [04] Motorista
						//   [05] Caminhao
						//   [06] Ajudante 1
						//   [07] Ajudante 2
						//   [08] Ajudante 3
						//   [09] Hora chegada
						//   [10] Time Service
						//   [11] Data chegada
						//   [12] Data saida
						//   [13] Hora de inicio de entrega
						//   [14] Valor do Frete (DAI_VALFRE)*
						//   [15] Frete Autonomo (DAI_FREAUT)*
						AAdd( aRotas ,aCols[nElem,nPosRota ] )
						AAdd( aRotas ,aCols[nElem,nPosZona ] )
						AAdd( aRotas ,aCols[nElem,nPosSetor] )
						AAdd( aRotas ,"" )
						AAdd( aRotas ,"" )
						AAdd( aRotas ,"" )
						AAdd( aRotas ,"" )
						AAdd( aRotas ,"" )
						AAdd( aRotas ,aCols[nElem][nPosTime] )
						AAdd( aRotas ,aCols[nElem][nPosSrv ] )
						AAdd( aRotas ,aCols[nElem][nPosDtC ] )
						AAdd( aRotas ,aCols[nElem][nPosDtS ] )
						AAdd( aRotas ,"" )
						//-- Inclui o item do SC9 na nova carga
						MaAvalSC9("SC9",7,,,,,,aRotas)
					EndIf
					SC9->(DbSkip())
				EndDo
			EndIf

		//-- Verifica se o pedido corrente foi deletado da carga
		Case aCols[nElem][nUsado]

			SC5->(DbSetOrder(1))
			DbSelectArea("SC9")
			SC9->(DbSetOrder(1))
			If MsSeek(OsFilial("SC9",cFilPv)+aCols[nElem][nPosPed])
				While SC9->(!Eof()) .And. SC9->C9_FILIAL == OsFilial("SC9",cFilPv) .And.;
									SC9->C9_PEDIDO == aCols[nElem][nPosPed]
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se o item do SC9 pertence a carga selecionada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If SC9->C9_CARGA == cCarOri .And. SC9->C9_SEQCAR == cSeqOri
						//-- Estornando a ordem de serviço do WMS
						If IntWms(SC9->C9_PRODUTO) .And. !Empty(SC9->C9_SERVIC) .And. ;
							SC5->(MsSeek(OsFilial("SC5",cFilPv)+SC9->C9_PEDIDO)) .And. SC5->C5_GERAWMS <> "1"
							WmsUndoPed(SC9->(Recno()))
						EndIf
						//-- 8.Estorno Mont.Carga
						MaAvalSC9("SC9",8)
					EndIf
					SC9->(DbSkip())
				EndDo
			EndIf

		OtherWise
			Reclock("DAI")
			DAI->DAI_SEQUEN := aCols[nElem,nPosSeq]
			If !Empty( nPosSrv )
				DAI->DAI_TMSERV := aCols[nElem,nPosSrv ]
			EndIf
			If !Empty( nPosTime )
				DAI->DAI_CHEGAD := aCols[nElem,nPosTime]
			EndIf
			If !Empty( nPosDtC )
				DAI->DAI_DTCHEG := aCols[nElem,nPosDtC ]
			EndIf
			If !Empty( nPosDtS )
				DAI->DAI_DTSAID := aCols[nElem,nPosDtS ]
			EndIf
			MsUnlock()

		EndCase

	EndIf

Next nElem

//-- Ponto de entrada apos gravacao da manutencao da carga.
If ExistBlock("OS200PM")
	ExecBlock("OS200PM",.F.,.F.)
EndIf

lGravou := .T.

Return( lGravou )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Oms200ARotaºAutor  ³DL                  º Data ³  01/31/01  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se existe mais de uma rota  no range de pedidos   º±±
±±º          ³ e obriga o usuario a escolher apenas uma                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Oms200ARota(aArrayMan)
Local oDlgRot
Local nOpca      := 0
Local nPosRota   := 0
Local nC         := 0
Local aArrayRt   := {}
Local cDescRota  := ""

For nC := 1 to Len(aArrayMan)
	If (Ascan(aArrayRt,{|x| x[1] == aArrayMan[nC,3]}) == 0)
		DA8->(DbSetOrder(1))
		If DA8->(MsSeek(xFilial("DA8")+aArrayMan[nC,2]))
			cDescRota:= DA8->DA8_DESC
		EndIf
		AAdd(aArrayRt, {aArrayMan[nC,3],cDescRota})
	EndIf
Next nC

aArrayRt := aSort(aArrayRt,,,{|x,y| x[1] < y[1]})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se existir mais de uma rota monto checkbox para o usuario³
//³escolher apenas uma par associar                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aArrayRt) > 1
	DEFINE MSDIALOG oDlgRot FROM 009, 000 TO 28,80 TITLE OemtoAnsi(STR0061) OF oMainWnd //"Composicao de Rotas na Carga"
	@ 015,005 LISTBOX oRt VAR cVar Fields HEADER OemtoAnsi(STR0022), ;
		OemtoAnsi(STR0020) SIZE 300,120 OF oDlgRot PIXEL //"Rota" ### "Descricao"
	oRt:SetArray(aArrayRt)
	oRt:bLine:={||{ aArrayRt[oRt:nAT,1], aArrayRt[oRt:nAT,2] }}
	oRt:Refresh()
	ACTIVATE MSDIALOG oDlgRot ON INIT EnchoiceBar(oDlgRot, {|| nOpca := 1,oDlgRot:End()}, {||oDlgRot:End()}) CENTERED
Else
	nOpca := 1
EndIf

Return( nOpca == 1 )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Os200CriaTrbºAutor  ³DL                  º Data ³  02/13/01 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria arquivo temporarios para MsSelect da tela de montagem º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5dl                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Os200CriaTrb(aCampos)
Local aRetPE    := {}
Local cAlocPer  := SuperGetMv("MV_ALOCPER",.F.,"N")
Local aTamSX3   := {}

	nIndice := 5
	aCampos := {}
									 AAdd(aCampos,{"PED_MARCA" ,"C",2             ,0         })
									 AAdd(aCampos,{"PED_GERA"  ,"C",1             ,0         })
									 AAdd(aCampos,{"PED_ROTA"  ,"C",6             ,0         })
									 AAdd(aCampos,{"PED_ZONA"  ,"C",6             ,0         })
									 AAdd(aCampos,{"PED_SETOR" ,"C",6             ,0         })
									 AAdd(aCampos,{"PED_SEQROT","C",6             ,0         })
									 AAdd(aCampos,{"PED_PEDIDO","C",6             ,0         })
									 AAdd(aCampos,{"PED_ITEM"  ,"C",2             ,0         })
									 AAdd(aCampos,{"PED_SEQLIB","C",2             ,0         })
	aTamSX3 := TamSx3("B1_COD" )   ; AAdd(aCampos,{"PED_CODPRO","C",aTamSX3[1]    ,aTamSX3[2]})
	aTamSX3 := TamSx3("B1_DESC")   ; AAdd(aCampos,{"PED_DESPRO","C",aTamSX3[1]    ,aTamSX3[2]})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o campo de filial de origem caso o tipo de operacao trabalhe com todas as filiais³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									 AAdd(aCampos,{"PED_FILORI","C",FWGETTAMFILIAL,0         })
									 AAdd(aCampos,{"PED_FILCLI","C",FWGETTAMFILIAL,0         })
	aTamSX3 := TamSx3("A1_COD")    ; AAdd(aCampos,{"PED_CODCLI","C",aTamSX3[1]    ,aTamSX3[2]})
	aTamSX3 := TamSx3("A1_LOJA")   ; AAdd(aCampos,{"PED_LOJA"  ,"C",aTamSX3[1]    ,aTamSX3[2]})
									 AAdd(aCampos,{"PED_NOME"  ,"C",30            ,0         })
	aTamSX3 := TamSx3("DAK_PESO")  ; AAdd(aCampos,{"PED_PESO"  ,"N",aTamSX3[1]    ,aTamSX3[2]})
									 AAdd(aCampos,{"PED_CARGA" ,"C",6             ,0         })
									 AAdd(aCampos,{"PED_SEQSET","C",6             ,0         })
									 AAdd(aCampos,{"PED_SEQORI","C",6             ,0         })
	aTamSX3 := TamSx3("DAK_VALOR") ; AAdd(aCampos,{"PED_VALOR" ,"N",aTamSX3[1]    ,aTamSX3[2]})
	aTamSX3 := TamSx3("DAK_CAPVOL"); AAdd(aCampos,{"PED_VOLUM" ,"N",aTamSX3[1]    ,aTamSX3[2]})
									 AAdd(aCampos,{"PED_ENDPAD","C",15            ,0         })
	aTamSX3 := TamSx3("A1_END")    ; AAdd(aCampos,{"PED_ENDCLI","C",aTamSX3[1]    ,aTamSX3[2]})
									 AAdd(aCampos,{"PED_BAIRRO","C",30            ,0         })
	aTamSX3 := TamSx3("A1_MUN")    ; AAdd(aCampos,{"PED_MUN"   ,"C",aTamSX3[1]    ,0         })
									 AAdd(aCampos,{"PED_EST"   ,"C",2             ,0         })
	aTamSX3 := TamSx3("A1_CEP" )   ; AAdd(aCampos,{"PED_CEP"   ,"C",aTamSX3[1]    ,aTamSX3[2]})
									 AAdd(aCampos,{"PED_QTDLIB","N",14            ,2         })
									 AAdd(aCampos,{"TRANSP"    ,"C",6             ,0         })
	If ExistBlock("DL200TRB")
		aRetPE := ExecBlock("DL200TRB",.F.,.F.,aCampos)
		If ValType(aRetPE)=="A"
			aCampos := aRetPE
		EndIf
	EndIf

	__oTmpTab := FWTemporaryTable():New( "TRBPED" )
	__oTmpTab:SetFields( aCampos )
	If MV_PAR06 == 2
		__oTmpTab:AddIndex("01", {"PED_FILORI","PED_PEDIDO","PED_ITEM","PED_SEQLIB"} )
	Else
		__oTmpTab:AddIndex("01", {"PED_FILORI","PED_PEDIDO"} )
	EndIf
	__oTmpTab:AddIndex("02", {"PED_ROTA","PED_SEQORI","PED_SEQSET","PED_ZONA","PED_SETOR","PED_CEP","PED_FILORI","PED_PEDIDO","PED_ITEM"} )
	__oTmpTab:AddIndex("03", {"PED_ROTA","PED_SEQROT","PED_FILORI","PED_PEDIDO"} )
	__oTmpTab:AddIndex("04", {"PED_ROTA","PED_ZONA","PED_SETOR","PED_FILORI","PED_PEDIDO"} )

	If cAlocPer == "S" .And. MV_PAR06 <> 2
		__oTmpTab:AddIndex("05", {"PED_ZONA","PED_SETOR","PED_FILORI","PED_PEDIDO"} )
	ElseIf MV_PAR06 == 2 
		__oTmpTab:AddIndex("05", {"PED_ZONA","PED_SETOR","PED_FILORI","PED_CODPRO","PED_PEDIDO","PED_ITEM","PED_SEQLIB","PED_CODCLI","PED_LOJA"} )
	Else
		__oTmpTab:AddIndex("05", {"PED_ZONA","PED_SETOR","PED_FILORI","PED_PEDIDO","PED_ITEM","PED_SEQLIB","PED_CODCLI","PED_LOJA"} )
	EndIf

	If MV_PAR06 == 2
		__oTmpTab:AddIndex("06", {"PED_FILORI","PED_CODPRO","PED_PEDIDO","PED_ITEM","PED_SEQLIB","PED_CODCLI","PED_LOJA"} )
		nIndice++
	Else
		__oTmpTab:AddIndex("06", {"PED_FILORI","PED_PEDIDO","PED_ITEM","PED_SEQLIB","PED_CODCLI","PED_LOJA","PED_MARCA"} )
		nIndice++
	EndIf

	__oTmpTab:AddIndex("07", {"PED_CODCLI","PED_LOJA"} )
	nIndice++

	__oTmpTab:AddIndex("08", {"PED_EST","PED_MUN","PED_CODCLI","PED_LOJA","PED_PEDIDO"} )
	nIndice++

	If ExistBlock("DL200TR2")
		SA1->(ExecBlock("DL200TR2",.F.,.F.,{__oTmpTab }))
	EndIf

	__oTmpTab:Create()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Os200Junta³ Autor ³ Eduardo Riera         ³ Data ³29.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de agrupamento de cargas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Esta rotina tem como objetivo controlar a interface com o    ³±±
±±³          ³usuario.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Distribuicao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200Junta()
Local cBitmap    := "PROJETOAP"
Local cCodCarOri := DAK->DAK_COD
Local cRoteirOri := DAK->DAK_ROTEIR
Local cCaminhOri := DAK->DAK_CAMINH
Local cMotoriOri := DAK->DAK_MOTORI
Local cSeqCarOri := DAK->DAK_SEQCAR
Local cCodCarDes := CriaVar( "DAK_COD"    ,.F. )
Local cRoteirDes := CriaVar( "DAK_ROTEIR" ,.F. )
Local cCaminhDes := CriaVar( "DAK_CAMINH" ,.F. )
Local cMotoriDes := CriaVar( "DAK_MOTORI" ,.F. )
Local cSeqCarDes := CriaVar( "DAK_SEQCAR" ,.F. )
Local aAreaSC9   := {}
Local dDatCarOri := DAK->DAK_DATA
Local dDatCarDes := CriaVar("DAK_DATA",.F.)
Local lJunta     := .T.
Local cSeekSC9   := ''

Local oDlg
Local cCplInt := SuperGetMv("MV_CPLINT",.F.,"2") 

//Integração OMSxCPL
If DAK->(ColumnPos("DAK_VIAROT")) > 0
	If !Empty(DAK->DAK_VIAROT) .And. cCplInt == '1'
		Help(" ",1,"OMS200AGRPCPL")//Carga gerada pela integração com o Cockpit Logístico, agrupamento não permitido.
		Return(.F.)
	EndIf
EndIf

//-- Carga bloqueada ou com servico em execucao
If  DAK->DAK_ACECAR == '1' .Or. OsBlqExec(DAK->DAK_COD,DAK->DAK_SEQCAR) .Or. DAK->DAK_BLQCAR == '1'
	Help(" ",1,"OMS200CGBL") //Carga bloqueada ou com serviço em execução.
	Return( .F. )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao permite agutinar Cargas quando TOP, parametro MV_DEL_PVL igual a 1 e ja faturado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  SuperGetMV("MV_DEL_PVL")==1
	aAreaSC9 := SC9->(GetArea())
	SC9->(DbSetOrder(5)) //-- C9_FILIAL+C9_CARGA+C9_SEQCAR+C9_SEQENT
	If !(SC9->(MsSeek(xFilial('SC9')+DAK->DAK_COD+DAK->DAK_SEQCAR,.F.)))
		Aviso('SIGAOMS',STR0212, {'Ok'}) //"Não localizada a liberação do pedido de venda. A carga está faturada e a liberação excluída. A aglutinação não será permitida."###", {'Ok'})
		lJunta := .F.
	EndIf
	SC9->(DbSetOrder(aAreaSc9[2]))
	SC9->(DbGoTo(aAreaSc9[3]))
EndIf
If ! lJunta
	Return( .F. )
EndIf


If  IntWms()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nao permite agutinar Cargas Unitizadas quando utilizar WMS         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If DAK->DAK_FLGUNI == '1'
		Aviso('OMSA20002', STR0204, {'Ok'})//"Esta Carga ja foi Unitizada. A aglutinacao so sera permitida apos o estorno desta Unitizacao."###", {'Ok'})
		Return( .F. )
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nao permite agutinar Cargas quando utilizar WMS e o Servico jah tiver sido executado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAreaSC9 := SC9->(GetArea())
	SC9->(DbSetOrder(5)) //-- C9_FILIAL+C9_CARGA+C9_SEQCAR+C9_SEQENT
	If SC9->(MsSeek(cSeekSC9:=xFilial('SC9')+DAK->DAK_COD+DAK->DAK_SEQCAR, .F.))
		Do While !SC9->(Eof())  .And. cSeekSC9 == SC9->C9_FILIAL+SC9->C9_CARGA+SC9->C9_SEQCAR
			If IntWms(SC9->C9_PRODUTO) .And. !Empty(SC9->C9_SERVIC) .And. (SC9->C9_STSERV $'23')
				Aviso('OMSA20003', STR0205, {'Ok'}) //"Esta Carga possui um servico de WMS executado. A aglutinacao so sera permitida apos o estorno deste Servico."
				lJunta := .F.
				Exit
			EndIf
			SC9->(DbSkip())
		EndDo
	EndIf
	SC9->(DbSetOrder(aAreaSc9[2]))
	SC9->(DbGoTo(aAreaSc9[3]))
	If ! lJunta
		Return( .F. )
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialog Principal.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0064) FROM 000,000 TO 278,480 OF oMainWnd PIXEL //"Agrupa Cargas"

@ 0 , 0 BITMAP oBmp RESNAME cBitMap OF oDlg SIZE 48,488 NOBORDER WHEN .F. PIXEL

@ 004,054 TO 102,140 OF oDlg PIXEL LABEL OemToAnsi(STR0065)
@ 016,058 SAY OemToAnsi(STR0014) OF oDlg PIXEL //"CARGA"
@ 016,088 MSGET cCodCarOri WHEN .F. OF oDlg PIXEL
@ 030,058 SAY RetTitle("DAK_SEQCAR") OF oDlg PIXEL
@ 030,088 MSGET cSeqCarOri WHEN  .F. OF oDlg PIXEL
@ 044,058 SAY OemToAnsi(STR0067) OF oDlg PIXEL //"ROTA"
@ 044,088 MSGET cRoteirOri WHEN .F.OF oDlg PIXEL
@ 058,058 SAY OemToAnsi(STR0068) OF oDlg PIXEL //"VEICULO"
@ 058,088 MSGET cCaminhOri WHEN .F. OF oDlg PIXEL
@ 072,058 SAY OemToAnsi(STR0069) OF oDlg PIXEL //"MOTORISTA"
@ 072,088 MSGET cMotoriOri WHEN .F. OF oDlg PIXEL
@ 086,058 SAY OemToAnsi(STR0070) OF oDlg PIXEL //"DATA"
@ 086,088 MSGET dDatcarOri WHEN .F. OF oDlg PIXEL

@ 004,144 TO 102,230 OF oDlg PIXEL LABEL OemToAnsi(STR0071)
@ 016,148 SAY OemToAnsi(STR0066) OF oDlg PIXEL //"CARGA"
@ 016,178 MSGET cCodCarDes VALID Os200VldCg(cCodCarDes,@cSeqCarDes,cCodCarOri,cSeqCarOri,dDatCarOri,@cRoteirDes,@cCaminhDes,@cMotOriDes,@dDatCarDes) F3 "DAK" OF oDlg PIXEL
@ 030,148 SAY RetTitle("DAK_SEQCAR") OF oDlg PIXEL
@ 030,178 MSGET cSeqCarDes VALID Os200VldCg(cCodCarDes,cSeqCarDes,cCodCarOri,cSeqCarOri,dDatCarOri,@cRoteirDes,@cCaminhDes,@cMotOriDes,@dDatCarDes) OF oDlg PIXEL
@ 044,148 SAY OemToAnsi(STR0067) OF oDlg PIXEL //"ROTA"
@ 044,178 MSGET cRoteirDes WHEN .F.OF oDlg PIXEL
@ 058,148 SAY OemToAnsi(STR0068) OF oDlg PIXEL //"CAMINHAO"
@ 058,178 MSGET cCaminhDes WHEN  .F. OF oDlg PIXEL
@ 072,148 SAY OemToAnsi(STR0069) OF oDlg PIXEL //"MOTORISTA"
@ 072,178 MSGET cMotoriDes WHEN .F. OF oDlg PIXEL
@ 086,148 SAY OemToAnsi(STR0070) OF oDlg PIXEL //"DATA"
@ 086,178 MSGET dDatCarDes WHEN .F. OF oDlg PIXEL

DEFINE SBUTTON FROM 122,145 TYPE 5 ENABLE OF oDlg PIXEL ACTION Pergunte("OMS200A",.T.)
DEFINE SBUTTON FROM 122,175 TYPE 1 ENABLE OF oDlg ACTION( OSAgrCarga(cCodCarOri,cSeqCarOri,cCodCarDes,cSeqCarDes, cCaminhDes),oDlg:End() )
DEFINE SBUTTON FROM 122,205 TYPE 2 ENABLE OF oDlg ACTION( oDlg:End() )

ACTIVATE MSDIALOG oDlg CENTERED

Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OSAgrCarga³ Autor ³ Eduardo Riera         ³ Data ³29.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de atualizacao do processo de agrupamento de cargas   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array com as cargas de origem                         ³±±
±±³          ³       [1] Codigo da Carga                                   ³±±
±±³          ³       [2] Sequencia da Carga                                ³±±
±±³          ³ExpC2: Carga de Destino                                      ³±±
±±³          ³ExpC3: Sequencia da carga de Destino                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Esta rotina tem como objetivo atualizar os dados necessarios ³±±
±±³          ³para agrupar as cargas                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Distribuicao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OSAgrCarga(cCodCarOri,cSeqCarOri,cCodCarDes,cSeqCarDes,cCaminhDes)
Local aArea      := GetArea()
Local aCarga     := {}
Local aItens     := {}
Local aCliente   := {}
Local cQuery     := ""
Local cAliasDAI  := "DAI"
Local cAliasDAK  := ""
Local cAliasQry  := ""
Local cCodCli    := ""
Local cLoja      := ""
Local cSeqAnt    := ""
Local cFilPed    := ""
Local cPedido    := ""
Local cEndereco  := ""
Local nX         := 0
Local nY         := 0
Local nPeso      := 0
Local nPesoProd  := 0
Local nCapVol    := 0
Local nCapArm    := 0
Local nVlCarga   := 0
Local nRecSC9    := 0
Local nTipoOper  := OsVlEntCom()
Local nSeqTemp   := 0
Local nSequencia := 0
Local nSeqInc    := SuperGetMV("MV_OMSENTR",.F.,5)
Local oMdl       := ""
Local lIntGFE    := SuperGetMv("MV_INTGFE",.F.,.F.)
Local cIntGFE2   := SuperGetMv("MV_INTGFE2",.F.,"2")
Local cIntCarga  := SuperGetMv("MV_GFEI12",.F.,"2")
Local cDakTransp := Criavar("A4_COD",.F.)
Local lDakTrp    := DAK->( FieldPos( "DAK_TRANSP" ) ) > 0
Local lIntWMS    := .F.
Local nCapac     := 0
Local lRet       := .T.
Local nVldRestr  := 0
Local lFezNF     := .F.
Local lAlocVei   := SuperGetMv("MV_ALOCVEI",.F.,.T.)
Local aTamSX3    := {}

Default cCaminhDes := ""

	Begin Transaction

		Pergunte("OMS200A",.F.)
		nVldRestr := MV_PAR01

		// Validação Restrição de Veiculos
		If nVldRestr == 1 .And. !Empty(cCaminhDes)
			cQuery := "SELECT SUM(DAK_PESO)   DAK_PESO,"
			cQuery +=       " SUM(DAK_PTOENT) DAK_PTOENT,"
			cQuery +=       " SUM(DAK_CAPVOL) DAK_CAPVOL"
			cQuery +=  " FROM "+RetSqlName("DAK")+" DAK"
			cQuery += " WHERE DAK.DAK_FILIAL = '"+xFilial("DAK")+"'"
			cQuery +=   " AND (DAK.DAK_COD   = '"+cCodCarDes+"' AND DAK.DAK_SEQCAR = '"+cSeqCarDes+"')"
			cQuery +=    " OR (DAK.DAK_COD   = '"+cCodCarOri+"' AND DAK.DAK_SEQCAR = '"+cSeqCarOri+"')"
			cQuery +=   " AND DAK.D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cQuery)
			cAliasDAK := GetNextAlias()
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDAK,.T.,.T.)
			aTamSX3 := TamSX3("DAK_PESO"  ); TcSetField(cAliasDAK,"DAK_PESO"  ,"N",aTamSX3[1],aTamSX3[2])
			aTamSX3 := TamSX3("DAK_PTOENT"); TcSetField(cAliasDAK,"DAK_PTOENT","N",aTamSX3[1],aTamSX3[2])
			aTamSX3 := TamSX3("DAK_CAPVOL"); TcSetField(cAliasDAK,"DAK_CAPVOL","N",aTamSX3[1],aTamSX3[2])
			DA3->(DbSetOrder(1))
			If DA3->(DbSeek(xFilial("DA3")+cCaminhDes))
				If (cAliasDAK)->DAK_PESO   > DA3->DA3_CAPACN .Or. ;
				   (cAliasDAK)->DAK_CAPVOL > DA3->DA3_VOLMAX .Or. ;
				   (cAliasDAK)->DAK_PTOENT > DA3->DA3_LIMMAX
					Help(" ",1,"OMSULTCARG") //Caminhao nao suporta carga montada
					lRet := .F.
				EndIf
			EndIf
			(cAliasDAK)->(DbCloseArea())
		EndIf

		If lRet
			// Atualiza os dados da carga de destino
			DAK->(DbSetOrder(1)) //DAK_FILIAL+DAK_COD+DAK_SEQCAR
			If DAK->(DbSeek(xFilial("DAK")+cCodCarOri+cSeqCarOri)) .And. DAK->DAK_FEZNF == '2'
				lFezNF := .T.
			EndIf

			// Atualiza os dados da carga de destino
			If DAK->(DbSeek(xFilial("DAK")+cCodCarDes+cSeqCarDes))
				If lDakTrp
					cDakTransp := DAK->DAK_TRANSP
				EndIf
				// Busca o endereco padrao da carga
				cEndereco := Om200EndOri(cCodCarDes,cSeqCarDes)
				// Atualizo variaveis com os dados da carga origem
				RecLock("DAK",.F.)
				DAK->DAK_JUNTOU := "JUNTOU"
				DAK->DAK_PESO   := 0
				DAK->DAK_CAPVOL := 0
				DAK->DAK_VALOR  := 0
				DAK->DAK_PTOENT := 0
				If lFezNF
					DAK->DAK_FEZNF := '2'
				EndIf
				DAK->(MsUnlock())
				
				// Selecao dos itens das cargas para coloca-las em ordem
				AAdd(aCarga,{cCodCarDes,cSeqCarDes})
				AAdd(aCarga,{cCodCarOri,cSeqCarOri})
				For nX := 1 To 2
					cQuery := "SELECT DAI.DAI_COD,"
					cQuery +=       " DAI.DAI_SEQCAR,"
					cQuery +=       " DAI.DAI_CLIENT,"
					cQuery +=       " DAI.DAI_LOJA,"
					cQuery +=       " DAI.DAI_PEDIDO,"
					cQuery +=       " DAI.DAI_ROTEIR,"
					cQuery +=       " DAI.DAI_PERCUR,"
					cQuery +=       " DAI.DAI_ROTA,"
					If nTipoOper <> 1
						cQuery +=   " DAI.DAI_FILPV,"
					EndIf
					cQuery +=       " DAI.DAI_PEDIDO,"
					cQuery +=       " DAI.R_E_C_N_O_ DAIRECNO"
					cQuery +=  " FROM "+RetSqlName("DAI")+" DAI"
					cQuery += " WHERE DAI.DAI_FILIAL = '"+xFilial("DAI")+"'"
					cQuery +=   " AND DAI.DAI_COD    = '"+aCarga[nX,1]+"'"
					cQuery +=   " AND DAI.DAI_SEQCAR = '"+aCarga[nX,2]+"'"
					cQuery +=   " AND DAI.D_E_L_E_T_ = ' '"
					cQuery += " ORDER BY DAI.DAI_FILIAL,"
					cQuery +=          " DAI.DAI_COD,"
					cQuery +=          " DAI.DAI_SEQCAR,"
					cQuery +=          " DAI.DAI_SEQUEN,"
					cQuery +=          " DAI.DAI_PEDIDO"
					cQuery := ChangeQuery(cQuery)
					cAliasDAI := GetNextAlias()
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDAI,.T.,.T.)
					While !(cAliasDAI)->(Eof())
						nSeqTemp++
						AAdd(aItens,{;
						(cAliasDAI)->DAI_COD,;
						(cAliasDAI)->DAI_SEQCAR,;
						StrZero(nSeqTemp,6),;
						(cAliasDAI)->DAI_CLIENT,;
						(cAliasDAI)->DAI_LOJA,;
						(cAliasDAI)->DAI_PEDIDO,;
						(cAliasDAI)->DAI_ROTEIR,;
						(cAliasDAI)->DAI_PERCUR,;
						(cAliasDAI)->DAI_ROTA,;
						(cAliasDAI)->DAIRECNO,;
						Iif(nX==1," ","z"),;
						Iif(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SC9")),;
						(cAliasDAI)->DAI_PEDIDO})
						(cAliasDAI)->(DbSkip())
					EndDo
					(cAliasDAI)->(DbCloseArea())
				Next nX
				
				// Marca os pedidos repetidos para delecao
				For nX := 1 To Len(aItens)
					cPedido := aItens[nX][12]+aItens[nX][6]
					If aItens[nX][11] == " "
						If (nY := aScan(aItens,{|x| x[12]+x[6] == cPedido .And. x[11] == "z"})) > 0
							aItens[nY][6] := ""
						EndIf
					Else
						Exit
					EndIf
				Next nX
				
				// Pedidos iguais devem permancer na mesma sequencia
				For nX := 1 To Len(aItens)
					cFilPed := aItens[nX][12]
					cPedido := aItens[nX][13]
					If aItens[nX][11] == "z"
						Exit
					EndIf
					If (nY := aScan(aItens,{|x| x[12]+x[13] == cFilPed+cPedido .And. x[11] == "z"})) > 0
						aItens[nY][3] := aItens[nX][3]
					EndIf
				Next nX
				
				// Clientes iguais deve permancer na mesma sequencia
				For nX := 1 To Len(aItens)
					For nY := nX+1 To Len(aItens)
						If aItens[nY,12]+aItens[nY,4]+aItens[nY,5] == aItens[nX,12]+aItens[nX,4]+aItens[nX,5]
							aItens[nY,3] := aItens[nX,3]
						EndIf
					Next nY
				Next nX
				
				// Ordena os itens da carga
				aItens := aSort(aItens,,,{|x,y| x[2]+x[3]+x[13]+x[11] < y[2]+y[3]+y[13]+y[11] })
				
				// Renumera a sequencia de entrega
				nSeqInc := IIF(nSeqInc > 0,nSeqInc,5)
				nSequencia += nSeqInc
				For nX := 1 To Len(aItens)
					cSeqAnt := aItens[nX][13]+aItens[nX][3]
					aItens[nX][3] := StrZero(nSequencia,6)
					If cSeqAnt <> aItens[Min(nX+1,Len(aItens))][13]+aItens[Min(nX+1,Len(aItens))][3]
						nSequencia += nSeqInc
					EndIf
				Next nX
				
				// Atualiza os dados da nova carga
				For nX := 1 To Len(aItens)
					nPeso    := 0
					nCapVol  := 0
					nVlCarga := 0
					// Posiciona registros
					DAI->(DbGoTo(aItens[nX][10]))
					cQuery := "SELECT SC9.R_E_C_N_O_ RECNOSC9,"
					cQuery +=       " SC5.C5_GERAWMS,"
					cQuery +=       " SC5.R_E_C_N_O_ RECNOSC5,"
					cQuery +=       " SF4.F4_ESTOQUE"
					cQuery +=  " FROM "+RetSqlName("SC9")+" SC9"
					cQuery += " INNER JOIN "+RetSqlName("SC5")+" SC5"
					cQuery +=    " ON SC5.C5_FILIAL  = '"+xFilial("SC5")+"'"
					cQuery +=   " AND SC5.C5_NUM     = SC9.C9_PEDIDO"
					cQuery +=   " AND SC5.D_E_L_E_T_ = ' '"
					cQuery += " INNER JOIN "+RetSqlName("SC6")+" SC6"
					cQuery +=    " ON SC6.C6_FILIAL  = '"+xFilial("SC6")+"'"
					cQuery +=   " AND SC6.C6_NUM     = SC9.C9_PEDIDO"
					cQuery +=   " AND SC6.C6_ITEM    = SC9.C9_ITEM"
					cQuery +=   " AND SC6.C6_PRODUTO = SC9.C9_PRODUTO"
					cQuery +=   " AND SC6.D_E_L_E_T_ = ' '"
					cQuery += " INNER JOIN "+RetSqlName("SF4")+" SF4"
					cQuery +=    " ON SF4.F4_FILIAL  = '"+xFilial("SF4")+"'"
					cQuery +=   " AND SF4.F4_CODIGO  = SC6.C6_TES"
					cQuery +=   " AND SF4.D_E_L_E_T_ = ' '"
					cQuery += " WHERE SC9.C9_FILIAL  = '"+xFilial("SC9")+"'"
					cQuery +=   " AND SC9.C9_CARGA   = '"+DAI->DAI_COD+"'"
					cQuery +=   " AND SC9.C9_SEQCAR  = '"+DAI->DAI_SEQCAR+"'"
					cQuery +=   " AND SC9.C9_SEQENT  = '"+DAI->DAI_SEQUEN+"'"
					cQuery +=   " AND SC9.C9_PEDIDO  = '"+DAI->DAI_PEDIDO+"'"
					cQuery +=   " AND SC9.D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery(cQuery)
					cAliasQry := GetNextAlias()
					DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
					While !(cAliasQry)->(Eof())
						// Posiciona na SC9 correspondente
						SC9->(DbGoTo((cAliasQry)->RECNOSC9))
						// Cancela as ordens de serviço WMS a executar
						lIntWMS := IntWms(SC9->C9_PRODUTO) .And. !Empty(SC9->C9_SERVIC)
						If lIntWMS .And. (cAliasQry)->C5_GERAWMS == "2"
							WmsUndoPed(SC9->(Recno()))
						EndIf
						// Atualiza o registro com as informações da carga
						RecLock("SC9",.F.)
						SC9->C9_CARGA  := DAK->DAK_COD
						SC9->C9_SEQCAR := DAK->DAK_SEQCAR
						SC9->C9_SEQENT := aItens[nX][3]
						SC9->C9_ENDPAD := cEndereco
						SC9->(MsUnlock())
						// Atualiza a transportadora nos pedidos de venda
						If lDakTrp .And. !Empty(cDakTransp)
							SC5->(DbGoTo(SC5->RECNOSC5))
							RecLock('SC5',.F.)
							SC5->C5_TRANSP := cDakTransp
							SC5->(MsUnlock())
						 EndIf
						// Integra novamente o pedido com o WMS, com base na nova carga
						If lIntWMS .And. (cAliasQry)->C5_GERAWMS == "2" .And. (cAliasQry)->F4_ESTOQUE == "S"
							WmsIntPed(SC9->(Recno()))
						EndIf
						// Se o item já tiver sido faturado, atualiza a NF de saída
						If !Empty(SC9->C9_NFISCAL)
							SF2->(DbSetOrder(1)) // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
							If SF2->(DbSeek(OsFilial("SF2",SC9->C9_FILIAL)+SC9->C9_NFISCAL+SC9->C9_SERIENF+SC9->C9_CLIENTE+SC9->C9_LOJA))
								RecLock("SF2",.F.)
								SF2->F2_CARGA  := DAK->DAK_COD
								SF2->F2_SEQCAR := DAK->DAK_SEQCAR
								SF2->(MsUnlock())
								// Envia as informações para o EAI
								MaEnvEAI(,,4,"MATA461")
							EndIf
						EndIf
						// Calcula os dados acumulados do DAI/DAK
						nPesoProd := OsPesoProd(SC9->C9_PRODUTO)
						nPeso    += (nPesoProd * SC9->C9_QTDLIB)
						nCapVol  += (OsPrCapArm(SC9->C9_PRODUTO,SC9->C9_FILIAL) * SC9->C9_QTDLIB)
						nVlCarga += A410Arred((SC9->C9_QTDLIB * SC9->C9_PRCVEN), "DAK_VALOR")
						(cAliasQry)->(DbSkip())
					EndDo
					(cAliasQry)->(DbCloseArea())
					
					// Verifica se o pedido de venda ja possui um item vinculado
					If Empty(aItens[nX][6])
						// Estorna o item duplicado do DAI e posiciona no item anterior
						Reclock("DAI",.F.)
						DAI->(dbDelete())
						DAI->(MsUnLock())

						DAI->(DbSetOrder(1))
						DAI->(DbSeek(xFilial("DAI")+DAK->DAK_COD+DAK->DAK_SEQCAR+aItens[nX][3]))
					EndIf
					
					// Atualiza os dados do item da carga
					Reclock("DAI",.F.)
					DAI->DAI_COD    := DAK->DAK_COD
					DAI->DAI_SEQCAR := DAK->DAK_SEQCAR
					DAI->DAI_SEQUEN := aItens[nX][3]
					DAI->DAI_CARORI := aItens[nX][1]
					DAI->DAI_PESO   := nPeso
					DAI->DAI_CAPVOL := nCapVol
					DAI->(MsUnlock())
					
					// Atualiza os dados da carga
					nY := aScan(aCliente,DAI->DAI_CLIENT+DAI->DAI_LOJA)
					RecLock("DAK",.F.)
					DAK->DAK_PESO   += nPeso
					DAK->DAK_CAPVOL += nCapVol
					DAK->DAK_VALOR  += nVlCarga
					DAK->DAK_PTOENT += If(nY>0,0,1)
					DAK->(MsUnlock())

					AAdd(aCliente,DAI->DAI_CLIENT+DAI->DAI_LOJA)

				Next nX

				DAI->(DbSetOrder(1))
				DAI->(DbSeek(xFilial("DAI")+cCodCarOri+cSeqCarOri))
				While !DAI->(Eof()) .And. DAI->DAI_FILIAL+DAI->DAI_COD+DAI->DAI_SEQCAR == xFilial("DAI")+cCodCarOri+cSeqCarOri
					RecLock("DAI")
					DAI->(dbDelete())
					DAI->(MsUnlock())
					DAI->(DbSkip())
				EndDo

				DAK->(DbSetOrder(1))
				If DAK->(DbSeek(xFilial("DAK")+cCodCarOri+cSeqCarOri))
					oMdl := MaEnvEAI(,,5,"OMSA200",,,.F.)
					RecLock("DAK",.F.)
					// Retira a reserva do veiculo
					If lAlocVei
						OsVAgenda(DAK->DAK_COD,DAK->DAK_SEQCAR,DAK->DAK_CAMINH,2)
						If DAK->(FieldPos("DAK_VEIC2")) > 0
							OsVAgenda(DAK->DAK_COD,DAK->DAK_SEQCAR,DAK->DAK_VEIC2,2)
							OsVAgenda(DAK->DAK_COD,DAK->DAK_SEQCAR,DAK->DAK_VEIC3,2)
						EndIf
					EndIf
					DAK->(dbDelete())
					DAK->(MsUnlock())
				EndIf

				// Exclusão da carga integrada ao GFE na integração Direta
				If lIntGFE .And. cIntGFE2 $ "1" .And. cIntCarga == "1"
					OMSA200IPG(5,,,.T.,cCodCarOri,cSeqCarOri,,cDakTransp)
				EndIf

			EndIf
			// PE executado apos a aglutinacao de cargas
			If ExistBlock("OSAGRCAR")
				ExecBlock("OSAGRCAR",.F.,.F.,{{{cCodCarOri,cSeqCarOri}},cCodCarDes,cSeqCarDes})
			EndIf
		EndIf

		If !lRet
			DisarmTransaction()
		EndIf

	End Transaction

	// Executando as ordens de serviços geradas no WMS
	If lRet .And. IntWms()
		WmsAvalExe()
	EndIf

	If !Empty(oMdl)
		MaEnvEAI(,,5,"OMSA200",,,,.F.,oMdl)
	EndIf

RestArea(aArea)
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Oms200VlCg³ Autor ³ Eduardo Riera         ³ Data ³29.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Validacao da rotina de agrupamento de cargas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Carga de Origem                                       ³±±
±±³          ³ExpC2: Sequencia de Origem                                   ³±±
±±³          ³ExpC3: Carga de destino                                      ³±±
±±³          ³ExpC4: Sequencia de destino                                  ³±±
±±³          ³ExpD5: Data de Origem                                        ³±±
±±³          ³ExpC6: Roteiro de Destino                                    ³±±
±±³          ³ExpC7: Caminhao de Destino                                   ³±±
±±³          ³ExpC8: Motorista de Destino                                  ³±±
±±³          ³ExpD9: Data de Destino                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Esta rotina tem como objetivo validar os dados informados na ³±±
±±³          ³interface                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Distribuicao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Os200VldCg(cCodCarDes,cSeqCarDes,cCodCarOri,cSeqCarOri,dDatCarOri,cRoteirDes,cCaminhDes,cMotoriDes,dDatCarDes)

Local aArea     := GetArea()
Local aAreaDAK  := DAK->(GetArea())
Local aAreaSC9  := {}
Local cSeekSC9  := ""
Local lRet      := .T.
Local cStatOri  := ""
Local cStatDes  := ""
Local cCplInt   := SuperGetMv("MV_CPLINT",.F.,"2")  

cSeqCarDes := If(Empty(cSeqCarDes),DAK->DAK_SEQCAR,cSeqCarDes)

//Integração OMSxCPL            
If MsSeek(xFilial("DAK") + cCodCarDes + cSeqCarDes)
	If DAK->(ColumnPos("DAK_VIAROT")) > 0
		If !Empty(DAK_VIAROT) .And. cCplInt == '1'
			Help(" ",1,"OMS200AGRPCPL")//Carga gerada pela integração com o Cockpit Logístico, agrupamento não permitido.
			Return(.F.)
		EndIf
	EndIf
EndIf

DbSelectArea("DAK")
DAK->(DbSetOrder(1))
If MsSeek(xFilial("DAK")+cCodCarOri+cSeqCarOri)
	cStatOri := DAK->DAK_FEZNF
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida no cadastro de cargas o codigo de carga informado     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("DAK")
DAK->(DbSetOrder(1))
If MsSeek(xFilial("DAK")+cCodCarDes+cSeqCarDes)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe o campo e se esta bloqueada                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If OsBlqExec(DAK->DAK_COD,DAK->DAK_SEQCAR) .Or. DAK->DAK_BLQCAR == '1' //Bloqueada
		Help(" ",1,"OMS200CGBL") //Carga bloqueada ou com serviço em execução.
		lRet := .F.
	EndIf

	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Verifica se o Acerto de Cargas realizado ou j  iniciado                ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		If DAK->DAK_ACECAR == "1"
			Help(" ",1,"OMS320JAAC") //Carga já encerrada.
			lRet := .F.
		Else
			cStatDes := DAK->DAK_FEZNF
		EndIf
	EndIf
Else
	Help(" ",1,"DS2602131") //A carga informada nÆo existe.
	lRet := .F.
EndIf

If lRet
	Do Case
		Case DAK->DAK_COD == cCodCarOri .And. !Empty(cSeqCarOri) .And. DAK->DAK_SEQCAR == cSeqCarOri
			Help(" ",1,"DS2602134") //O código da carga selecionada é o mesmo da carga atual.
			lRet := .F.
		Case !Empty(DAK->DAK_JUNTOU) .And. DAK->DAK_JUNTOU != "JUNTOU" .And. DAK->DAK_JUNTOU != "MANUAL" .And. DAK->DAK_JUNTOU != "ASSOCI"
			Help(" ",1,"DS2602135") //A carga informada já foi agregada a outra e encontra-se indisponível.
			lRet := .F.
		Case cStatOri != cStatDes .And. GetMV("MV_ASSCARG") == "N"
			Help(" ",1,"DS2602136") //???
			lRet := .F.
		Case IntWms()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Nao permite agutinar Cargas Unitizadas quando utilizar WMS         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If DAK->DAK_FLGUNI == '1'
				Aviso('OMSA20004', STR0206, {'Ok'}) //"A Carga Destino ja foi Unitizada. A aglutinacao so sera permitida apos o estorno desta Unitizacao."
				lRet := .F.
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Nao permite aglutinar Cargas quando utilizar WMS e o Servico jah tiver sido executado ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAreaSC9 := SC9->(GetArea())
				SC9->(DbSetOrder(5)) //-- C9_FILIAL+C9_CARGA+C9_SEQCAR+C9_SEQENT
				If  SC9->(MsSeek(cSeekSC9:=xFilial('SC9')+DAK->DAK_COD+DAK->DAK_SEQCAR, .F.))
					Do While !SC9->(Eof())  .And. cSeekSC9 == SC9->C9_FILIAL+SC9->C9_CARGA+SC9->C9_SEQCAR
						If IntWms(SC9->C9_PRODUTO) .And. !Empty(SC9->C9_SERVIC) .And. (SC9->C9_STSERV $'23')
							Aviso('OMSA20005', STR0207, {'Ok'}) //"A Carga Destino possui um servico de WMS executado. A aglutinacao so sera permitida apos o estorno deste Servico."
							lRet := .F.
							Exit
						EndIf
						SC9->(DbSkip())
					EndDo
				EndIf
				SC9->(DbSetOrder(aAreaSc9[2]))
				SC9->(DbGoTo(aAreaSc9[3]))
			EndIf
	EndCase
EndIf

If lRet .And. SuperGetMV("MV_DEL_PVL")==1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nao permite agutinar Cargas quando TOP, parametro MV_DEL_PVL igual a 1 e ja faturado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAreaSC9 := SC9->(GetArea())
	SC9->(DbSetOrder(5)) //-- C9_FILIAL+C9_CARGA+C9_SEQCAR+C9_SEQENT
	If !(SC9->(MsSeek(xFilial('SC9')+DAK->DAK_COD+DAK->DAK_SEQCAR,.F.)))
		Aviso('SIGAOMS',STR0212, {'Ok'}) //"Não localizada a liberação do pedido de venda. A carga está faturada e a liberação excluída. A aglutinação não será permitida."###", {'Ok'})
		lRet := .F.
	EndIf
	SC9->(DbSetOrder(aAreaSc9[2]))
	SC9->(DbGoTo(aAreaSc9[3]))
EndIf

If lRet
	cRoteirDes := DAK->DAK_ROTEIR
	cCaminhDes := DAK->DAK_CAMINH
	cMotoriDes := DAK->DAK_MOTORI
	dDatCarDes := DAK->DAK_DATA
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa ponto de entrada para validacao                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. ExistBlock("OM200VCG")
	lRet := ExecBlock("OM200VCG",.F.,.F.,{cCodCarDes,cSeqCarDes,cCodCarOri,cSeqCarOri})
EndIf
DbSetOrder(1)
DbSelectArea("DAK")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a entrada da rotina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aAreaDAK )
RestArea( aArea    )

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ Os200Leg ³ Autor ³ DL                    ³ Data ³23/01/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Exibe a legenda dos status da carga                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200Leg()
Local nI       := 0
Local aLegenPE := {}
Local aLegenda := { { "BR_VERDE",   OemToAnsi(STR0058) },; //"Totalmente em aberto"
					{ "BR_LARANJA", OemToAnsi(STR0059) },; //"Somente faturada e nao acertada"
					{ "BR_VERMELHO",OemToAnsi(STR0057) } } //"Faturada e acertos efetuados"

	AAdd(aLegenda,{"BR_PRETO", OemtoAnsi( STR0141 ) } ) //"Bloqueada"

	If ExistBlock('OM200LEG')
		If ValType( aLegenPE := ExecBlock("OM200LEG",.F.,.F.) ) == "A"
			For nI := 1 To Len(aLegenPE)
				AAdd(aLegenda,aLegenPE[nI])
			Next nI
		EndIf
	EndIf

	BrwLegenda( cCadastro, OemToAnsi( "Status" ), aLegenda  )

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Oms200ePadºAutor  ³DL                  º Data ³  06/01/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca enredeco padrao para os itens                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º20/02/2015³ Alterado propósito do parametro MV_WMSEOMS, agora quando   º±±
±±º          ³ "N" considera o endereço da SC9, mesmo que seja diferente  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Oms200ePad(aArrayMan,cEndereco,lEndeWMS)
Local cBusca    := ""
Local lEndereco := .T.
Local lServico  := .F.
Local lRet      := .T.
Local cMens1    := ""
Local cMens2    := ""
Local cMens3    := ""
Local cMens4    := ""
Local cMens5    := ""
Local lProcessa := .T.
Local cEstrut   := ""
Local nC        := 0
Local aRetPE    := {}
Local lPergWMS  := .T.
Local lGeraWMS  := .F.
Local lEndWms   := .F.
Local lWmsEOms  := SuperGetMV("MV_WMSEOMS", .F., "S") == "S"
Local cArmazem  := SC9->C9_LOCAL
Local cProduto  := SC9->C9_PRODUTO
Local cPedido   := SC9->C9_PEDIDO

If  lProcessa
	If lWmsEOms
		//-- Pego o primeiro endereco de um determinado pedido da carga
		cBusca := aArrayMan[1,12]+aArrayMan[1,5]
		DbSelectArea("SC9")
		SC9->(DbSetOrder(1))
		If  MsSeek(cBusca)
			cArmazem  := SC9->C9_LOCAL
			cProduto  := SC9->C9_PRODUTO
			cPedido   := SC9->C9_PEDIDO
			cEndereco := SC9->C9_ENDPAD
			cEstrut   := Posicione("SBE",1, xFilial("SBE")+SC9->C9_LOCAL+cEndereco,"BE_ESTFIS")
			lServico  := !Empty(SC9->C9_SERVIC) .Or. lServico
		EndIf

		// Se parametro MV_WMSEOMS igual a "N" SEMPRE pergunta endereco destino do WMS.
		// Como padrão (sem o parametro ou com MV_WMSEOMS = "S")
		// pergunta o endereco destino se nos pedidos houver enderecos diferentes definidos.
		For nC := 1 to Len(aArrayMan)
			cBusca := aArrayMan[nC,12]+aArrayMan[nC,5]
			// Verifico se existem mais de um endereco entre os itens
			// dos pedidos, se existirem, trago o endereco em branco
			// como sugestao, caso contrario, trago o proprio endereco
			DbSelectArea("SC9")
			SC9->(DbSetOrder(1))
			If  MsSeek(cBusca)
				While !Eof() .And. C9_FILIAL+C9_PEDIDO == cBusca
					lServico := !Empty(SC9->C9_SERVIC) .Or. lServico
					If  cEndereco <> SC9->C9_ENDPAD
						lEndereco := .F.
						Exit
					EndIf
					DbSelectArea("SC9")
					DbSkip()
				EndDo
			EndIf
			If !lEndereco
				Exit
			EndIf
		Next nC
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se existirem enderecos diferentes trago o get em branco³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lEndereco
		cEndereco := Space(Len(SC9->C9_ENDPAD))
		cEstrut   := Space(Len(SBE->BE_ESTFIS))
		cMens1 := OemtoAnsi(STR0084)
		cMens2 := OemtoAnsi(STR0085)
		cMens3 := OemtoAnsi(STR0086)
		cMens4 := OemtoAnsi(STR0087)
	Else
		cMens1 := OemtoAnsi(STR0084) //"De acordo com a integracao com o modulo de WMS e necessario a escolha de um endereco  "
		cMens2 := OemtoAnsi(STR0088) //"de destino comum para os pedidos. Nesta montagem de carga foi constatado o que todos os "
		cMens3 := OemtoAnsi(STR0089) //"pedidos selecionados deverao seguir para o endereco abaixo mencionado. Caso necessite,"
		cMens4 := OemtoAnsi(STR0090) //"indique um novo endereco ou se permanecer em branco o mesmo sera novamente solicitado na"
		cMens5 := OemtoAnsi(STR0091) //"rotina de Mapa de Separacao."
	EndIf

	//-- Permite a informacao do Endereco e da Estrutura de Origem via Ponto de Entrada
	If  ExistBlock('OMSA200E')
		//-- Retorno esperado do RDMAKE
		aRetPE := ExecBlock("OMSA200E", Nil, Nil, {cProduto, cPedido})
		If  ValType(aRetPE)=="A" .And. Len(aRetPE) >= 2
			lPergWMS   := .F.
			cEndereco  := aRetPE[1]
		EndIf
	EndIf
	If  lServico .And. lPergWMS .And. (Type('l250Auto') == 'U' .Or. (Type('l250Auto') == 'L' .And. !l250Auto));
		.And. Empty(cEndereco)
		SC5->(DbSetOrder(1))
		For nC := 1 To Len(aArrayMan)
			If SC5->(MsSeek(xFilial("SC5")+aArrayMan[nC,5]))
				//Verifica se gera OS WMS na montagem da carga
				lGeraWMS := SC5->C5_GERAWMS == '2'
			EndIf
			If !lGeraWMS
				//Verifica se existe OS pendente de execução para o pedido
				lEndWms := WmsChkDCF('SC9',,,,"1,2",,aArrayMan[nC,5],,,,,,,,,,,'4')
			EndIf
			If lGeraWMS .Or. lEndWms
				Exit
			EndIf
		Next
		//Se gera serviço WMS na montagem da carga ou
		//existe OS pendente de execução (no caso de gerar serviço WMS no pedido)
		//deve perguntar endereço destino
		If lGeraWMS .Or. lEndWms
			//-- Pergunta destino Serviço WMS
			lEndeWMS := DLPergEnd(@cEndereco,,.F.,'2',cArmazem)
			//-- Verifica se exite alguma ordem de serviço executada
			If lEndeWMS
				For nC := 1 To Len(aArrayMan)
					If WmsChkDCF('SC9',,,,'3',,aArrayMan[nC,5],,,,,,,,,,,'4')
						Exit
					EndIf
				Next
			EndIf
		EndIf
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Os200LiberºAutor  ³DL                  º Data ³  06/01/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Liberacao automatica de pedidos                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200Liber(cAlias,nReg,nOpc)

Pergunte("MTA440",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Transfere locais para a liberacao                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lTransf :=IIF(mv_par01==1,.T.,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Libera Parcial pedidos de vendas                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lLiber  :=IIF(mv_par02==1,.T.,.F.)
A440Automa(cAlias,nReg,nOpc)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Os200MotorºAutor  ³DL                  º Data ³  06/01/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica o motorista informado na associacao               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200Motor(cMotorista,cNomeMot)
Local aAreaSav  := GetArea()
Local aAreaDAK  := DAK->(GetArea())
Local lRet      := .T.
Local lRetPE    := .T.
Local cAliasDAN := "DAN"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca nome do motorista padrao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DA4->(DbSetOrder(1))
If !Empty(cMotorista)
	If DA4->(MsSeek(xFilial("DA4")+cMotorista))
		cNomeMot := DA4->DA4_NOME
		oNomeMot:Refresh()
		//-- Verifica se o motorista funcionario nao esta demitido ou afastado.
		If DA4->DA4_BLQMOT = "1" //Sim
			Help(" ",1,"REGBLOQ")
			lRet := .F.
		EndIf
	Else
		Help(" ",1,"REGNOIS")
		lRet := .F.
	EndIf
	Pergunte("OMS200",.F.) //Parametro da Montagem de Cargas
	If  lRet .And. mv_par05 == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o motorista esta disponivel para carga                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DAN->(DbSetOrder(1)) //DAN_FILIAL+DAN_CODVEI+DAN_CODCAR+DAN_SEQCAR
		cAliasDAN := GetNextAlias()
		BeginSql Alias cAliasDAN
			SELECT 1
			FROM %Table:DAN% DAN, %Table:DAK% DAK, %Table:DA3% DA3
			WHERE   DAN_FILIAL = %xFilial:DAN% AND
					DAN.%notdel% AND
					DAN_CODCAR <> %exp:DAK->DAK_COD% AND
					DAN_SEQCAR <> %exp:DAK->DAK_SEQCAR% AND
					DAK_FILIAL = %xFilial:DAK% AND
					DAN_CODCAR = DAK_COD    AND
					DAN_SEQCAR = DAK_SEQCAR AND
					DAK_MOTORI = %exp:cMotorista% AND
					DAK.%notdel% AND
					DA3_FILIAL = %xFilial:DA3% AND
					DAK_CAMINH = DA3_COD AND
					DA3_STATUS = '3' AND
					DA3.%notdel%
					ORDER BY %Order:DAN%
		EndSql
		DbSelectArea(cAliasDAN)
		lRet := Eof()
		DbCloseArea()
		If  !lRet
			Aviso('SIGAOMS',STR0249, {'Ok'}) //"Motorista nao esta disponivel"
		EndIf
	EndIf
	Pergunte("OMS20A",.F.) //Restaura Parametros da tela de Cargas
Else
	cNomeMot := " "
EndIf

	//--PE na validação do motorista.
	If lRet
		If ExistBlock("OM200MOT")
			lRetPE := ExecBlock("OM200MOT",.F.,.F.)
			lRet   := If(ValType(lRetPE)=="L", lRetPE, lRet)
		EndIf
	EndIf

RestArea( aAreaDAK )
RestArea( aAreaSav )

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Oms200Aju ºAutor  ³DL                  º Data ³  07/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca ajudante e traz seu respectivo nome                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Oms200Aju(cAjuda,cDescAju,aAjuda)
Local aAreaSav  := GetArea()
Local aAreaDAK  := DAK->(GetArea())
Local lRet      := .T.
Local cAliasDAN := "DAN"

Default aAjuda  := {}

If !Empty(cAjuda)
	DAU->(DbSetOrder(1))
	If DAU->(MsSeek(xFilial("DAU")+cAjuda))
		cDescAju := DAU->DAU_NOME
	Else
		Help(" ",1,"REGNOIS")
		lRet := .F.
	EndIf
	If  lRet .And. !Empty(aAjuda)
		If  aScan(aAjuda,cAjuda)>0
			Aviso('SIGAOMS',STR0250, {'Ok'}) //"Codigo ajudante ja informado"
			lRet := .F.
		EndIf
	EndIf
	Pergunte("OMS200",.F.) //Parametro da Montagem de Cargas
	If  lRet .And. mv_par05 == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o Ajudante esta disponivel para carga                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DAN->(DbSetOrder(1))
		cAliasDAN := GetNextAlias()
		BeginSql Alias cAliasDAN
			SELECT 1
			FROM %Table:DAN% DAN, %Table:DAK% DAK, %Table:DA3% DA3
			WHERE    DAN_FILIAL = %xFilial:DAN% AND
					 DAN.%notdel% AND
					 DAN_CODCAR <> %exp:DAK->DAK_COD% AND
					 DAN_SEQCAR <> %exp:DAK->DAK_SEQCAR% AND
					 DAK_FILIAL = %xFilial:DAK% AND
					 DAN_CODCAR = DAK_COD    AND
					 DAN_SEQCAR = DAK_SEQCAR AND
					(DAK_AJUDA1 = %exp:cAjuda%  OR
					 DAK_AJUDA2 = %exp:cAjuda%  OR
					 DAK_AJUDA3 = %exp:cAjuda%) AND
					 DAK.%notdel% AND
					 DA3_FILIAL = %xFilial:DA3% AND
					 DAK_CAMINH = DA3_COD AND
					 DA3_STATUS = '3' AND
					 DA3.%notdel%
					ORDER BY %Order:DAN%
		EndSql
		DbSelectArea(cAliasDAN)
		lRet := Eof()
		DbCloseArea()
		If  !lRet
			Aviso('SIGAOMS',STR0251,{'Ok'}) //"Ajudante nao esta disponivel"
		EndIf
	EndIf
	Pergunte("OMS20A",.F.) //Restaura Parametros da tela de Cargas
Else
	cDescAju:=" "
EndIf

RestArea( aAreaDAK )
RestArea( aAreaSav )

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OmsVisGraph ºAutor  ³DL                  º Data ³  07/05/01 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca endereco padrao e traz a descricao                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³aExp1 : Array das cargas                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsVisGraph(aArrayCarga,cMarca)

Local nPosCarga  := Ascan(aArrayCarga,{|x| x[CARGA_ENABLE] == .T.})
Local nPerKg     := 0
Local nPerM3     := 0
Local nX         := 0
Local nValor     := 0
Local cVeiculo   := ""
Local oGraph
Local aSize      := MsAdvSize( .F. )
Local aPosObj    := {}
Local aObjects   := {}
Local aColors    := {}
Local nColor     := 1
Local aSeries    := {}
Local nPosSerie  := 0
Local nTrbRec    := TRBPED->(Recno())
Local oFont
Local aCbx       := {OemtoAnsi(STR0103),OemtoAnsi(STR0104),OemtoAnsi(STR0105),OemtoAnsi(STR0106),OemtoAnsi(STR0107)}
Local nModelo    := 1
Local cCbx       := ""

AAdd( aColors ,CLR_HBLUE     )
AAdd( aColors ,CLR_HGREEN    )
AAdd( aColors ,CLR_HCYAN     )
AAdd( aColors ,CLR_HRED      )
AAdd( aColors ,CLR_HMAGENTA  )
AAdd( aColors ,CLR_YELLOW    )
AAdd( aColors ,CLR_WHITE     )
AAdd( aColors ,CLR_BLACK     )
AAdd( aColors ,CLR_BLUE      )
AAdd( aColors ,CLR_GREEN     )
AAdd( aColors ,CLR_CYAN      )
AAdd( aColors ,CLR_RED       )
AAdd( aColors ,CLR_MAGENTA   )
AAdd( aColors ,CLR_BROWN     )
AAdd( aColors ,CLR_HGRAY     )
AAdd( aColors ,CLR_LIGHTGRAY )
AAdd( aColors ,CLR_GRAY      )

DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0101)  FROM 09,0 TO 20,40 OF oMainWnd  //Dados do Grafico

@ 000, 0 BITMAP oBmp RESNAME "PROJETOAP" OF oDlg SIZE 30, 1000 NOBORDER WHEN .F. PIXEL ADJUST
@ 014, 35 MSCOMBOBOX oCbx VAR cCbx ITEMS aCbx SIZE 115, 65 OF oDlg PIXEL ON CHANGE nModelo := oCbx:nAt
DEFINE SBUTTON oBut1 FROM 062, 120 TYPE 1 ACTION (nOpca := 1, oDlg:End())  ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED

aSize := MsAdvSize()
AAdd( aObjects ,{ 100 ,020 ,.T. ,.F. } )
AAdd( aObjects ,{ 100 ,100 ,.T. ,.T., .T. } )
AAdd( aObjects ,{ 100 ,15  ,.T. ,.F. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)

DEFINE FONT oFontLbl SIZE 10,0 BOLD
DEFINE MSDIALOG oDlg FROM aSize[7],00 TO aSize[6],aSize[5] TITLE OemtoAnsi(STR0102) OF oMainWnd PIXEL //Grafico de Disposicao da carga

If nPosCarga > 0
	cVeiculo := aArrayCarga[nPosCarga,CARGA_VEIC]
EndIf

Do Case
Case nModelo == 1
	@ 10,10 Say OemtoAnsi(STR0103) OF oDlg PIXEL FONT oFontLbl //"Disposicao em Peso na carga"
Case nModelo == 2
	@ 10,10 Say OemtoAnsi(STR0104) OF oDlg PIXEL FONT oFontLbl  //"Disposicao em Volume na carga"
Case nModelo == 3
	@ 10,10 Say OemtoAnsi(STR0105) OF oDlg PIXEL FONT oFontLbl  //"Disposicao em Valor  na carga"
Case nModelo == 4
	@ 10,10 Say OemtoAnsi(STR0106) OF oDlg PIXEL FONT oFontLbl  //"Ocupacao do Veiculo em Peso"
Case nModelo == 5
	@ 10,10 Say OemtoAnsi(STR0107) OF oDlg PIXEL FONT oFontLbl  //"Ocupacao do Veiculo em Volume"
EndCase

@ aPosObj[2,1], aPosObj[2,2] MSGRAPHIC oGraph SIZE aPosObj[2,3], aPosObj[2,4] OF oDlg
oGraph:SetMargins( 5, 5, 5, 5 )
oGraph:SetGradient( GDBOTTOMTOP, CLR_HGRAY, CLR_WHITE )
nSerie := oGraph:CreateSerie( 10 )


If  nModelo == 4 .Or. nModelo == 5

	If !Empty(cVeiculo)
		DA3->(DbSetOrder(1))
		If DA3->(MsSeek(xFilial("DA3")+cVeiculo))
			nPerM3 := Val(aArrayCarga[nPosCarga,CARGA_VOLUM])
			nPerKg := Val(aArrayCarga[nPosCarga,CARGA_PESO])
			oGraph:Add(nSerie,Iif(nModelo == 4,nPerKg,nPerM3) ,Iif(nModelo == 4,OemtoAnsi(STR0106),OemtoAnsi(STR0107)),aColors[ 1 ]) //"OCUPACAO EM KG"###"OCUPACAO EM VOLUME"
			oGraph:Add(nSerie,Iif(nModelo == 4,DA3->DA3_CAPACN-nPerKg ,DA3->DA3_VOLMAX-nPerM3) ,OemtoAnsi(STR0115),aColors[ 5 ]) //"LIVRE"      EndIf
		EndIf
	EndIf

Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Crio o acumulado por produto para passar par as series³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	DbSelectArea("TRBPED")
	DbGoTop()
	While !Eof()

		If TRBPED->PED_MARCA == cMarca
			nPosSerie := Ascan(aSeries,{ |x| x[1] == Iif(mv_par06 == 1,TRBPED->PED_PEDIDO, AllTrim(TRBPED->PED_CODPRO) + ' - '+ Alltrim(TRBPED->PED_DESPRO))})
			If  nPosSerie == 0
				AAdd(aSeries,{Iif(mv_par06 == 1,TRBPED->PED_PEDIDO,AllTrim(TRBPED->PED_CODPRO) + ' - '+ Alltrim(TRBPED->PED_DESPRO)),TRBPED->PED_PESO,TRBPED->PED_VOLUM,TRBPED->PED_VALOR})
			Else
				aSeries[nPosSerie][2] += TRBPED->PED_PESO
				aSeries[nPosSerie][3] += TRBPED->PED_VOLUM
				aSeries[nPosSerie][4] += TRBPED->PED_VALOR
			EndIf
		EndIf

		DbSkip()

	EndDo

	For nX := 1 to Len(aSeries)
		nValor := Iif(nModelo == 1,aSeries[nX][2],Iif(nModelo == 2,aSeries[nX][3],Iif(nModelo == 3,aSeries[nX][4],aSeries[nX][2])))
		If  nValor > 0
			oGraph:Add(nSerie,nValor,aSeries[nX][1],aColors[ nColor ])
			nColor++
			If  nColor >= 18
				nColor := 1
			EndIf
		EndIf
	Next nX

EndIf

oGraph:l3D := .T.

DEFINE SBUTTON FROM aPosObj[3,1],(aSize[5]/2)-33 TYPE 1 ACTION oDlg:End() ENABLE

ACTIVATE MSDIALOG oDlg

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Volta a posicionar no registro corrente do arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("TRBPED")
DbGoTo(nTrbRec)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Oms200VlEndºAutor ³DL                  º Data ³  07/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca endereco padrao e traz a descricao                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Oms200VlEnd(cLocaliza,cDescEnd)

Local lRet := .T.

cDescEnd := SBE->BE_DESCRIC

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Oms200Rot ºAutor  ³DL                  º Data ³  08/23/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz consistencia nas marcacoes na montagem da carga         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ExpA1 - Array das rotas                                     º±±
±±º          ³ExpA2 - Array das Zonas                                     º±±
±±º          ³ExpA3 - Array dos Setores                                   º±±
±±º          ³ExpC4 - Rota corrente                                       º±±
±±º          ³ExpC5 - Zona corrente                                       º±±
±±º          ³ExpC6 - Setor corrente                                      º±±
±±º          ³ExpC7 - Marca                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Oms200Rot(aArrayRota,aArrayZona,aArraySetor,cRotaPed,cZonaPed,cSetorPed,cMarca)
Local aAreaTRB  := TRBPED->(GetArea())
Local nX        := 0
Local lDesSetor := .T.
Local lDesZona  := .F.
Local lDesRota  := .F.

DbSelectArea("TRBPED")
TRBPED->(DbSetOrder(4)) //-- PED_ROTA+PED_ZONA+PED_SETOR+PED_FILORI+PED_PEDIDO
If TRBPED->(MsSeek(cRotaPed+cZonaPed+cSetorPed))
	//-- Pesquisa se existem Pedidos marcados para a Rota / Zona / Setor
	While TRBPED->(!Eof() .And. PED_ROTA+TRBPED->PED_ZONA+TRBPED->PED_SETOR == cRotaPed+cZonaPed+cSetorPed)
		If TRBPED->PED_MARCA == cMarca
			lDesSetor := .F.
			Exit
		EndIf
		TRBPED->(DbSkip())
	EndDo
EndIf
//-- Nao encontrou Pedidos marcados para a Rota / Zona / Setor
If  lDesSetor
	If  (nX:=aScan(aArraySetor,{|x|x[3]+x[4]+x[5] == cRotaPed+cZonaPed+cSetorPed .And. x[1] .And. x[2]}))>0
		aArraySetor[nX,2] := .F.
		lDesZona := .T.
	EndIf
	//-- Procura e desmarca Zona --//
	If  lDesZona
		If (nX:=aScan(aArraySetor,{|x|x[3]+x[4] == cRotaPed+cZonaPed .And. x[1] .And. x[2]}))==0
			If (nX:=aScan(aArrayZona,{|x|x[3]+x[4] == cRotaPed+cZonaPed .And. x[1] .And. x[2]}))>0
				aArrayZona[nX,2] := .F.
				lDesRota := .T.
			EndIf
		EndIf
		//-- Procura e desmarca Rota --//
		If  lDesRota
			If (nX:=aScan(aArrayZona,{|x|x[3] == cRotaPed .And. x[1] .And. x[2]}))==0
				If (nX:=aScan(aArrayRota,{|x|x[3] == cRotaPed .And. x[1] .And. x[2]}))>0
					aArrayRota[nX,2] := .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf
RestArea( aAreaTRB )

If !l200Auto
	oCargas:Refresh()
	oRotas:Refresh()
	oZonas:Refresh()
	oSetores:Refresh()
	oMark:oBrowse:Refresh()
Endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³D200VlCg2   ³Autor  ³ DL                  ³ Data ³ 02/07/1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nome Orig.³ DFATA215                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Valida a carga de destino selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ DFATA214                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function D200VlCg2()
Local lRet     := .T.
Local aAreaSav := GetArea()
Local aAreaDAK := DAK->(GetArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida no cadastro de cargas o codigo de carga informado     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("DAK")
DAK->(DbSetOrder(1))
DAK->(MsSeek(xFilial("DAK")+M->DAI_COD))

If DAK->(Eof())
	Help(" ",1,"DS2602131") //A carga informada nÆo existe.
	lRet := .F.
ElseIf DAK->DAK_DATA <> M->DAK_DATA
	Help(" ",1,"DS2602132") //A data da carga informada difere da data da carga selecionada.
	lRet := .F.
ElseIf !Empty(DAK->DAK_JUNTOU) .And. DAK->DAK_JUNTOU != "JUNTOU" .And. DAK->DAK_JUNTOU != "MANUAL" .And. DAK->DAK_JUNTOU != "ASSOCI"
	Help(" ",1,"DS2602135") //A carga informada já foi agregada a outra e encontra-se indisponível.
	lRet := .F.
ElseIf GetMV("MV_MANCARG") == "N" .And. DAK->DAK_FEZNF == "1"
	//-- MV_MANCARG = S -> Permitir a Manipulacao ou Associacao de Pedidos a Cargas com faturamento ja iniciado (Especifico Distribuidores).
	Help(" ",1,"OMS200CFAT") //Esta carga já se encontra faturada.
	lRet := .F.
ElseIf DAK->DAK_ACECAR == "1"
	//-- Verifico se o Acerto de Cargas realizado ou j  iniciado (DAN)
	Help(" ",1,"DS2412133") //A carga selecionada nÆo pode sofrer alteraçÆo, pois já esta em fase de Acerto de Cargas.
	lRet := .F.
EndIf

//-- Reposiciona o registro original e retorna o resultado da val.
RestArea(aAreaDAK)
RestArea(aAreaSav)
Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Os200AssocºAutor  ³DL                  º Data ³  03/09/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Associacao do motorista apos geracao de carga               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200Assoc()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis proprias da rotina                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCargas     := {}
Local aHoras      := {}
Local aButtons    := { { "CARGA" , { || cVeiDisp := OmsCVDisp(aHoras[1],aHoras[2],aHoras[3],aHoras[4],nPeso,nVolume),Iif(!Empty(cVeiDisp),cVeiculo:= cVeiDisp,cVeiculo := cVeiculo )}, OemtoAnsi(STR0164),OemtoAnsi(STR0176) }} //"Sequencia anterior"
Local aButtonUsr  := {}
Local nI          := 0

Local cCarga      := DAK->DAK_COD
Local cSeqCar     := DAK->DAK_SEQCAR
Local cMotorista  := DAK->DAK_MOTORI
Local cIdent      := ""
Local cNomeMot    := ""
Local cVeiDisp    := ""
Local cVeiculo    := DAK->DAK_CAMINH
Local cNomeCam    := Criavar("DA3_DESC",.F.)
Local cPlaca      := Criavar("DA3_PLACA",.F.)
Local nCapacMax   := 0
Local nLimMax     := 0
Local nOpcA       := 0

Local lExistVei2  := DAK->(FieldPos("DAK_VEIC2")) > 0
Local cVeiculo2   := IiF(lExistVei2,DAK->DAK_VEIC2,"")
Local cNomeVeic2  := Iif(lExistVei2,Criavar("DA3_DESC",.F.),"")
Local cPlaca2     := Iif(lExistVei2,Criavar("DA3_PLACA",.F.),"")
Local cVeicAnt2   := ""

Local cVeiculo3   := Iif(lExistVei2,DAK->DAK_VEIC3,"")
Local cNomeVeic3  := Iif(lExistVei2,Criavar("DA3_DESC",.F.),"")
Local cPlaca3     := Iif(lExistVei2,Criavar("DA3_PLACA",.F.),"")
Local cVeicAnt3   := ""

Local cAjuda1     := DAK->DAK_AJUDA1
Local cNomeAju1   := Criavar("DAU_NOME",.F.)

Local cAjuda2     := DAK->DAK_AJUDA2
Local cNomeAju2   := Criavar("DAU_NOME",.F.)

Local cAjuda3     := DAK->DAK_AJUDA3
Local cNomeAju3   := Criavar("DAU_NOME",.F.)

Local lProcessa   := .T.
Local lContVei    := GetMV('MV_CONTVEI',,.F.) // Parametro para verificar se o sistema devera' controlar veiculo/motorista
Local lOs200Ass   := ExistBlock("OS200ASS")

Local nPeso       := DAK->DAK_PESO
Local nVolume     := DAK->DAK_CAPVOL
Local nPtoEntr    := DAK->DAK_PTOENT
Local cBitmap     := "PROJETOAP"
Local aNoFields   := {}
Local cSeekDAT    := ""
Local cSeekSDG    := ""
Local cCodOper    := ""
Local cNoProc     := ""
Local cOperadora  := ""
Local cPedComOp   := ""
Local oFolder
Local oAdiant
Local oPedag
Local oInssRet
Local oCodOper
Local oNoProc
Local oOperadora
Local oPedComOp
Local nAdiant    := 0
Local nPedag     := 0
Local nInssRet   := 0
Local nUsado     := 0
Local nA         := 0
Local nCols      := 0
Local nOpcX      := 3
Local oTabFre
Local cTabFre    := ""
Local cTipTab    := "  "
Local cRatFre    := ""
Local aRatFre    := {"1-"+STR0015,"2-"+STR0132,"3-"+STR0017,"4-"+STR0029} //"Peso"##"Quantidade"##"Volume"##"Item"
Local nRatFre    := 1
Local nFretAnt   := 0
Local nRatAnt    := 0

Local aHeaderAdt := {}
Local aColsAdt   := {}
Local lTrava     := .T.

Local cDakTransp := DAK->DAK_TRANSP
Local cNTrans    := ""

//Declaradas como Private porque sao utilizadas nas funcoes da getdados do frete.
Private aHeader  := {}
Private aCols    := {}
Private oFrete
Private nFrete   := 0
Private oFreAut
Private nFreAut  := 0
Private oRatFre
Private oTipTab

aButtons   := {     { "CARGA" , { || cVeiDisp := OmsCVDisp(aHoras[1],aHoras[2],aHoras[3],aHoras[4],nPeso,nVolume),Iif(!Empty(cVeiDisp),cVeiculo:= cVeiDisp,cVeiculo := cVeiculo )}, OemtoAnsi(STR0164),OemtoAnsi(STR0176) }}  //Disponibilidade


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se houve acerto financeiro                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If DAK->DAK_ACEFIN <> "2"
	Help(" ",1,"OMS200ACE") //Não é permitido alterar o motorista pois a carga está com a movimentação de Prestação de Contas realizada.
	lProcessa := .F.
EndIf

If DAK->DAK_ACECAR == "1"
	Help(" ",1,"DS2602143") //Retorno de Cargas já realizado, não é possível a ManipulaçÆo desta Carga.
	lProcessa := .F.
EndIf

cVeiAnt   := cVeiculo
cVeicAnt2 := cVeiculo2
cVeicAnt3 := cVeiculo3

If lProcessa

	//Ponto de entrada para adicao de botoes
	If ExistBlock("OS200VEI")
		aButtonUsr := ExecBlock("OS200VEI",.F.,.F.)
		If ValType(aButtonUsr) == "A"  .And. Len(aButtonUsr) > 0
			For nI := 1 To Len(aButtonUsr)
				AAdd(aButtons,aClone(aButtonUsr[nI]))
			Next nI
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de Entrada para alteracao do veiculo.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("OS200MNT")
		aVeiculo := ExecBlock("OS200MNT",.F.,.F.,{cVeiculo,cMotorista,cAjuda1,cAjuda2,cAjuda3,4,cVeiculo2,cVeiculo3})
		If ValType(aVeiculo) == "A" .And. Len(aVeiculo) >= 5
			cVeiculo   := aVeiculo[1]
			cMotorista := aVeiculo[2]
			cAjuda1    := aVeiculo[3]
			cAjuda2    := aVeiculo[4]
			cAjuda3    := aVeiculo[5]
			If Len(aVeiculo) >= 7
				cVeiculo2  := aVeiculo[6]
				cVeiculo3  := aVeiculo[7]
			EndIf
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca horarios da carga                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCargas   := OmsTimeCg(DAK->DAK_COD,DAK->DAK_SEQCAR)
	aHoras    := {aCargas[1][6],aCargas[1][7],aCargas[1][8],aCargas[1][9]}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dialog Principal.                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cVeiculo)
		DA3->(DbSetOrder(1))
		If DA3->(DbSeek(xFilial("DA3")+cVeiculo))
			cNomeCam   := DA3->DA3_DESC
			cPlaca     := DA3->DA3_PLACA
			nCapacMax  := DA3->DA3_CAPACM
			nLimMax    := DA3->DA3_LIMMAX
		EndIf
	EndIf

	If !Empty(cVeiculo2)
		DA3->(DbSetOrder(1))
		If DA3->(DbSeek(xFilial("DA3")+cVeiculo2))
			cNomeVeic2 := DA3->DA3_DESC
			cPlaca2    := DA3->DA3_PLACA
		EndIf
	EndIf

	If !Empty(cVeiculo3)
		DA3->(DbSetOrder(1))
		If DA3->(DbSeek(xFilial("DA3")+cVeiculo3))
			cNomeVeic3 := DA3->DA3_DESC
			cPlaca3    := DA3->DA3_PLACA
		EndIf
	EndIf

	If !Empty(cMotorista)
		DA4->(DbSetOrder(1))
		If DA4->(DbSeek(xFilial("DA4")+cMotorista))
			cNomeMot := DA4->DA4_NOME
		EndIf
	EndIf

	If !Empty(cAjuda1)
		DAU->(DbSetOrder(1))
		If DAU->(DbSeek(xFilial("DAU")+cAjuda1))
			cNomeAju1 := DAU->DAU_NOME
		EndIf
	EndIf

	If !Empty(cAjuda2)
		DAU->(DbSetOrder(1))
		If DAU->(DbSeek(xFilial("DAU")+cAjuda2))
			cNomeAju2 := DAU->DAU_NOME
		EndIf
	EndIf

	If !Empty(cAjuda3)
		DAU->(DbSetOrder(1))
		If DAU->(DbSeek(xFilial("DAU")+cAjuda3))
			cNomeAju3 := DAU->DAU_NOME
		EndIf
	EndIf

	If !Empty(cDakTransp)
		SA4->(DbSetOrder(1))
		If SA4->(DbSeek(xFilial("SA4")+cDakTransp))
			cNTrans := SA4->A4_NREDUZ
		EndIf
	EndIf

	DEFINE MSDIALOG oDlg Title OemtoAnsi(STR0112) From 200,001 to 690,690 Pixel //"Associacao do Veiculo"

	@ 0 , 0 BITMAP oBmp RESNAME cBitMap OF oDlg SIZE 48,488 NOBORDER WHEN .F. PIXEL

	// Cria as folders
	@ 030,055 FOLDER oFolder OF oDlg PROMPT OemtoAnsi(STR0014) PIXEL SIZE 275,210

	@ 012,015 Say OemtoAnsi(STR0014) Size 30,7 OF oFolder:aDialogs[1] Pixel //"Carga:"
	@ 010,050 MsGet cCarga  Picture "@!" When .F. Size 25,10 OF oFolder:aDialogs[1] Pixel
	@ 010,090 MsGet cSeqCar Picture "@!" When .F. Size 15,10 OF oFolder:aDialogs[1] Pixel

	@ 029,010 to 095,270 OF oFolder:aDialogs[1] Pixel
	@ 096,010 to 163,270 OF oFolder:aDialogs[1] Pixel
	@ 164,010 to 185,270 OF oFolder:aDialogs[1] Pixel

	@ 037,015 Say OemToAnsi(STR0019)  Size 30,10  OF oFolder:aDialogs[1] Pixel //"Veiculo"

	@ 035,050 MSGet oVeiculo VAR cVeiculo Valid ( OmsVldTransp(cVeiculo,cVeiAnt,@cNomeCam,@cPlaca,@nCapacMax,@nLimMax,nPeso,nVolume,nPtoEntr,@cMotorista,@cNomeMot,@cAjuda1,@cNomeAju1,@cAjuda2,@cNomeAju2,@cAjuda3,@cNomeAju3,aHoras,,@cVeiculo2,@cVeiculo3,@cNomeVeic2,@cNomeVeic3,@cPlaca2,@cPlaca3) .And. OMSA200IPG(4,cVeiculo,"",.F.,,,,cDakTransp) );
			Picture "@!" F3 "DA3" Size 30,10 When lTrava  OF oFolder:aDialogs[1] Pixel
	@ 035,095 MSGet oNomeCam VAR cNomeCam When .F. Size 148,10 OF oFolder:aDialogs[1] Pixel

	@ 052,015 Say OemtoAnsi(STR0095) Size 30,10 OF oFolder:aDialogs[1] Pixel //"Placa"
	@ 050,050 MSGet oPlaca VAR cPlaca When .F. Size 35,10 OF oFolder:aDialogs[1] Pixel

	@ 052,095 Say OemtoAnsi(STR0096) Size 30,10 OF oFolder:aDialogs[1] Pixel //"Capac.Max"
	@ 050,130 MSGet oCapacMax VAR nCapacMax When .F. Size 35,10 OF oFolder:aDialogs[1] Pixel

	@ 052,180 Say OemtoAnsi(STR0097) Size 30,10 OF oFolder:aDialogs[1] Pixel //"Lim. Max."
	@ 050,208 MSGet oLimMax VAR nLimMax When .F. Size 35,10 OF oFolder:aDialogs[1] Pixel

	@ 067,015 Say OemtoAnsi(STR0272) Size 30,10 OF oFolder:aDialogs[1] Pixel //"Veículo 2"
	@ 065,050 MSGet cVeiculo2 Valid VldReboque(cVeiculo2,@cNomeVeic2,@cPlaca2,aHoras) Picture "@!" F3 "DA3" Size 30,10 When lTrava  OF oFolder:aDialogs[1] Pixel

	@ 065,095 MSGet cNomeVeic2 When .F. Size 70,10 OF oFolder:aDialogs[1] Pixel

	@ 067,180 Say OemtoAnsi(STR0274) Size 30,10 OF oFolder:aDialogs[1] Pixel //"Placa 2"
	@ 065,208 MSGet cPlaca2 When .F. Size 35,10 OF oFolder:aDialogs[1] Pixel

	@ 082,015 Say OemtoAnsi(STR0273) Size 30,10 OF oFolder:aDialogs[1] Pixel //"Veículo 3"
	@ 080,050 MSGet cVeiculo3 Valid VldReboque(cVeiculo3,@cNomeVeic3,@cPlaca3,aHoras) Picture "@!" F3 "DA3" Size 30,10 When lTrava  OF oFolder:aDialogs[1] Pixel

	@ 080,095 MSGet cNomeVeic3 When .F. Size 70,10 OF oFolder:aDialogs[1] Pixel

	@ 082,180 Say OemtoAnsi(STR0275) Size 30,10 OF oFolder:aDialogs[1] Pixel //"Placa 3"
	@ 080,208 MSGet cPlaca3 When .F. Size 35,10 OF oFolder:aDialogs[1] Pixel

	@ 103,015 Say OemtoAnsi(STR0069) Size 30,10 OF oFolder:aDialogs[1] Pixel //"Motorista"
	@ 101,050 MSGet cMotorista Picture "@!" Valid ( Os200Motor(cMotorista,@cNomeMot) .And. OMSA200IPG(4,"",cMotorista,.F.,,,,cDakTransp) ) F3 "DA4" Size 30,10 When lTrava OF oFolder:aDialogs[1] Pixel
	@ 101,095 MsGet oNomeMot VAR cNomeMot When .F. Size 148,10 OF oFolder:aDialogs[1] Pixel

	@ 118,015 Say OemtoAnsi(STR0092) Size 40,10 OF oFolder:aDialogs[1] Pixel //"1o. Ajudante"
	@ 116,050 MSGet cAjuda1 Picture "@!" Valid Oms200Aju(cAjuda1,@cNomeAju1,{"",cAjuda2,cAjuda3}) F3 "DAU" Size 30,10 When lTrava OF oFolder:aDialogs[1] Pixel
	@ 116,095 MsGet oNomeAju1 VAR cNomeAju1 When .F. Size 148,10 OF oFolder:aDialogs[1] Pixel

	@ 133,015 Say OemtoAnsi(STR0093) Size 40,10 OF oFolder:aDialogs[1] Pixel //"2o. Ajudante"
	@ 131,050 MSGet cAjuda2 Picture "@!" Valid Oms200Aju(cAjuda2,@cNomeAju2,{cAjuda1,"",cAjuda3}) F3 "DAU" Size 30,10 When lTrava OF oFolder:aDialogs[1] Pixel
	@ 131,095 MsGet oNomeAju1 VAR cNomeAju2 When .F. Size 148,10 OF oFolder:aDialogs[1] Pixel

	@ 148,015 Say OemtoAnsi(STR0094) Size 40,10 OF oFolder:aDialogs[1] Pixel //"3o. Ajudante"
	@ 146,050 MSGet cAjuda3 Picture "@!" Valid Oms200Aju(cAjuda3,@cNomeAju3,{cAjuda1,cAjuda2,""}) F3 "DAU" Size 30,10 When lTrava OF oFolder:aDialogs[1] Pixel
	@ 146,095 MsGet oNomeAju1 VAR cNomeAju3 When .F. Size 148,10 OF oFolder:aDialogs[1] Pixel

	@ 170,015 Say OemtoAnsi(STR0260) Size 40,10 OF oFolder:aDialogs[1] Pixel //"Transp."
	@ 168,050 MSGet cDakTransp Picture "@!" Valid Os200NomTr(cDakTransp, @cNTrans) F3 "SA4" Size 30,10 OF oFolder:aDialogs[1] Pixel
	@ 168,095 MsGet cNTrans When .F. Size 148,10 OF oFolder:aDialogs[1] Pixel

	ACTIVATE DIALOG oDlg ON INIT (EnchoiceBar( oDlg , { || Iif(MesCodVeic(cVeiculo,cVeiculo2,cVeiculo3),(nOpcA:=1,,OMSA200IPG(4,cVeiculo,cMotorista,.T.,,,,cDakTransp),oDlg:End()),.F.) }, {||nOpcA := 0,oDlg:End()},,aButtons)) CENTERED

	If nOpcA == 1
		Oms200PMot(cCarga,cSeqCar,cVeiculo,cMotorista,cAjuda1,cAjuda2,cAjuda3,cVeiAnt,cCodOper,cNoProc,cPedComOp,cDakTransp,cVeiculo2,cVeicAnt2,cVeiculo3,cVeicAnt3)

		If lOs200Ass
			ExecBlock("OS200ASS",.F.,.F.)
		EndIf
	EndIf
EndIf

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³Oms200PMot³ Autor ³ Octavio Moreira       ³ Data ³ 22/07/1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Chamada do Processamento.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ DFATA431                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Oms200PMot(cCarga,cSeqCar,cVeiculo,cMotorista,cAjuda1,cAjuda2,cAjuda3,cVeiAnt,cCodOper,cNoProc,cPedComOp,cDakTransp,cVeiculo2,cVeicAnt2,cVeiculo3,cVeicAnt3)
Local aCargas   := {{cCarga,cSeqCar}}
Local aArea     := GetArea()
Local aAreaDAK  := DAK->(GetArea())
Local aAreaDAI  := DAI->(GetArea())
Local aAreaSF2  := SF2->(GetArea())
Local oTempTable:= ""
Local cPrxSeq   := ""
Local lAlocVei  := SuperGetMv("MV_ALOCVEI",.F.,.T.)
Local lOs200Mot := ExistBlock("OS200MOT")
Local lContVei  := GetMV("MV_CONTVEI",,.F.) // Parametro para verificar se o sistema devera' controlar veiculo/motorista
Local cCpoCapac := IIf(SuperGetmv("MV_OMSCAPA",.F.,"1")=="1","DA3_CAPACN","DA3_CAPACM")
Local nCapac    := 0
Local aRotas    := {}
Local cSeekSC9  := {}

Default cVeiAnt   := ""
Default cCodOper  := ""
Default cNoProc   := ""
Default cPedComOp := ""
Default cDakTransp:= Criavar("A4_COD",.F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retira o empenho do veiculo anterior ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  lAlocVei
		If cVeiAnt <> cVeiculo .And. !Empty(cVeiAnt)
			OsVAgenda(cCarga,cSeqCar,cVeiAnt,2)
		EndIf
		If cVeicAnt2 <> cVeiculo2 .And. !Empty(cVeicAnt2)
			OsVAgenda(cCarga,cSeqCar,cVeicAnt2,2)
		EndIf
		If cVeicAnt3 <> cVeiculo3 .And. !Empty(cVeicAnt3)
			OsVAgenda(cCarga,cSeqCar,cVeicAnt3,2)
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Regrava a carga atual com o codigo da carga de destino       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DA3->(DbSetOrder(1))
	If  DA3->(DbSeek(xFilial("DA3")+cVeiculo))
		nCapac := DA3->(FieldGet(FieldPos(cCpoCapac)))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Pergunta a quebra de carga caso a carga ainda nao tenha sido faturada³
		//³e nao caiba no caminhao selecionado                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Pergunte("OMS200", .F.)
		If ((DAK->DAK_PESO > nCapac) .Or. (DAK->DAK_CAPVOL > DA3->DA3_VOLMAX)) .And. DAK->DAK_FEZNF == "2" .And. MV_PAR05 == 1
			If  MsgYesNo(OemtoAnsi(STR0126)) //"Caminhao nao suporta a carga selecionada. Deseja dividir a carga em outra sequencia para que esta seja alocada em outro veiculo ?"

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Processa a diferenca de itens para a quebra de carga     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Processa({ ||Oms210Unt(aCargas,cVeiculo,@oTempTable,1,1,DA3->DA3_CAPACN,DA3->DA3_VOLMAX,.T.,.T.) })

				If  Select("TRB") > 0
					cPrxSeq := OsSeqCar(aCargas[1][1])
					DbSelectArea("TRB")
					DbGoTop()
					While !(Eof())

						SC9->(MsGoto(TRB->TRB_RECNO))

						//-- Exclui o item do SC9 da carga atual
						MaAvalSC9("SC9",8,,,,,,aRotas)

						Reclock("SC9",.F.)
						SC9->C9_CARGA  := aCargas[1][1]
						SC9->C9_SEQCAR := cPrxSeq
						SC9->C9_SEQENT := OsSeqEnt(SC9->C9_CARGA,SC9->C9_SEQCAR,SC9->C9_PEDIDO)
						SC9->(MsUnlock())

						//-- Inclui o item do SC9 na nova carga
						MaAvalSC9("SC9",7,,,,,,aRotas)

						DbSelectArea("TRB")
						DbSkip()
					EndDo
					oTempTable:Delete()
				EndIf

			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Empenha o veiculo                                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  lAlocVei
			If !Empty(cVeiculo)
				OsVAgenda(cCarga,cSeqCar,cVeiculo ,1)
			EndIf
			If DAK->(FieldPos("DAK_VEIC2")) > 0
				If !Empty(cVeiculo2)
					OsVAgenda(cCarga,cSeqCar,cVeiculo2,1)
				EndIf
				If !Empty(cVeiculo3)
					OsVAgenda(cCarga,cSeqCar,cVeiculo3,1)
				EndIf
			EndIf
		EndIf

	EndIf

	DAK->(DbSetOrder(1))
	If DAK->(DbSeek(xFilial("DAK")+cCarga+cSeqCar))

		RecLock("DAK",.F.)
		DAK->DAK_CAMINH := cVeiculo
		If DAK->(FieldPos("DAK_VEIC2")) > 0
			DAK->DAK_VEIC2  := cVeiculo2
			DAK->DAK_VEIC3  := cVeiculo3
		EndIf
		DAK->DAK_MOTORI := cMotorista
		DAK->DAK_AJUDA1 := cAjuda1
		DAK->DAK_AJUDA2 := cAjuda2
		DAK->DAK_AJUDA3 := cAjuda3
		DAK->DAK_TRANSP := cDakTransp
		DAK->(MsUnLock())

		Pergunte("OMS200C",.F.)
		SC5->(DbSetOrder(1))
		SC9->(DbSetOrder(5))
		If SC9->(DbSeek(cSeekSC9 := xFilial('SC9')+DAK->DAK_COD+DAK->DAK_SEQCAR))
			While SC9->( !Eof() .And. SC9->C9_FILIAL+SC9->C9_CARGA+SC9->C9_SEQCAR == cSeekSC9 )
				If  SC5->(DbSeek(xFilial("SC5")+SC9->C9_PEDIDO))
					RecLock('SC5',.F.)
					If mv_par01 == 1
						SC5->C5_VEICULO := cVeiculo
					EndIf
					If !Empty(cDakTransp)
						SC5->C5_TRANSP  := cDakTransp
					EndIf
					SC5->(MsUnlock())
				EndIf
				SC9->(DBSkip())
			EndDo
		EndIf

		SF2->(DbSetOrder(1)) //F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL
		DAI->(DbSetOrder(1)) //DAI_FILIAL+DAI_COD+DAI_SEQCAR+DAI_SEQUEN+DAI_PEDIDO
		If  DAI->(DbSeek(xFilial("DAI")+DAK->DAK_COD+DAK->DAK_SEQCAR))
			While DAI->(!EOF() .And. DAI_FILIAL+DAI_COD+DAI_SEQCAR==xFilial("DAI")+DAK->DAK_COD+DAK->DAK_SEQCAR)
				If  SF2->(DbSeek(xFilial("SF2")+DAI->DAI_NFISCA+DAI->DAI_SERIE))
					RecLock("SF2",.F.)
					SF2->F2_VEICUL1 := cVeiculo
					SF2->F2_VEICUL2 := cVeiculo2
					SF2->F2_VEICUL3 := cVeiculo3
					If !Empty(cDakTransp)
						SF2->F2_TRANSP  := cDakTransp
					EndIf
					SF2->(MsUnlock())
				EndIf
				DAI->(DbSkip())
			EndDo
		EndIf
	EndIf

	If  lOs200Mot
		ExecBlock("OS200MOT",.F.,.F.)
	EndIf

RestArea( aAreaSF2 )
RestArea( aAreaDAK )
RestArea( aAreaDAI )
RestArea( aArea    )
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsPesqPed³ Autor ³ DL                    ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Pesquisa registro em um arquivo temporario                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 : Array com a estrutura do TRB                         ³±±
±±³          ³ExpA2 : Array com os dados de exibicao do TRB                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Esta rotina tem como objetivo cancelar as movimentacoes      ³±±
±±³          ³feitas do cliente                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsPesqPed(cAliasTRB,aCampos,aCpoBrw)

Local aCpoLbl  := {}
Local aCpo     := {}

Local cCpoLbl  := ""
Local cCpo     := ""
Local xPesq    := Space(20)

Local nX       := 0
Local nTipo    := 1
Local nOpca    := 0
Local nRegTRB  := TRBPED->(Recno())

Local oDlg

For nX := 1 to Len(aCpoBrw)
	If !Empty(aCpoBrw[nX][3])
		AAdd(aCpoLbl,aCpoBrw[nX][3])
		AAdd(aCpo,aCpoBrw[nX][1])
	EndIf
Next nX

DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0117)  FROM 09,0 TO 20,50 OF oMainWnd

@ 000, 0 BITMAP oBmp RESNAME "PROJETOAP" OF oDlg SIZE 30, 1000 NOBORDER WHEN .F. PIXEL ADJUST


@ 014,035 SAY OemtoAnsi(STR0118) OF oDlg PIXEL
@ 014,075 MSCOMBOBOX oCpo VAR cCpoLbl ITEMS aCpoLbl SIZE 55, 65 OF oDlg PIXEL ON CHANGE (nTipo := oCpo:nAt,OmsChgPict(nTipo,aCampos,aCpo,@xPesq,oPesq,@cCpo))

@ 028,035 SAY OemtoAnsi(STR0119) OF oDlg PIXEL
@ 028,075 MSGET oPesq VAR xPesq Picture "@!" SIZE 113, 10 OF oDlg PIXEL

DEFINE SBUTTON oBut1 FROM 062, 130 TYPE 1 ACTION ( nOpca := 1, oDlg:End() ) ENABLE OF oDlg
DEFINE SBUTTON oBut1 FROM 062, 160 TYPE 2 ACTION ( nOpca := 0, oDlg:End() ) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED ON INIT OmsChgPict(nTipo, aCampos, aCpo, @xPesq, oPesq, @cCpo)

If nOpca == 1
	DbSelectArea(cAliasTRB)
	DbGoTop()

	While !Eof() .And. FieldGet(FieldPos(cCpo)) != xPesq
		(cAliasTRB)->(DbSkip())
	EndDo

	If (cAliasTRB)->(Eof())
		(cAliasTRB)->(MsGoto(nRegTRB))
	EndIf

	oMark:oBrowse:SetFocus()

EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsChgPict³ Autor ³ DL                    ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Tratamento da pesquisa de arquivos temporarios               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Posicao do campo no Array                            ³±±
±±³          ³ExpA2 : Array com a estrutura do arquivo                     ³±±
±±³          ³ExpA3 : Array com os campos e labels do arquivo              ³±±
±±³          ³ExpX4 : Variavel de pesquisa                                 ³±±
±±³          ³ExpN5 : Objeto da variavel de pesquisa                       ³±±
±±³          ³ExpC6 : Nome do campo por referencia para ser pesquisado     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Esta rotina tem como objetivo tratar a pesquisa a ser reali  ³±±
±±³          ³zada no arquivo temporario                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OmsChgPict(nTipo,aCampos,aCpo,xPesq,oPesq,cCpo)

Local nPosCpo := 0
Local cPict   := ""

nPosCpo := Ascan(aCampos,{|x| x[1] == Alltrim(aCpo[nTipo])})

If nPosCpo > 0

	cCpo  := aCampos[nPosCpo][1]

	Do Case
	Case aCampos[nPosCpo][2] == "N"
		xPesq := 0
		cPict := "@E 99,999,999.99"
	Case aCampos[nPosCpo][2] == "D"
		xPesq := dDataBase
		cPict := "@D"
	Case aCampos[nPosCpo][2] == "C"
		xPesq := Space(aCampos[nPosCpo][3])
		cPict := Replicate("!",aCampos[nPosCpo][3])
	EndCase
EndIf

oPesq:oGet:Picture := cPict
oPesq:Refresh()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Os200Blq  ³ Autor ³ DL                    ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Bloqueio de carga manual                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Esta rotina tem como objetivo bloquear as cargas manualmente ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200Blq()

Local aArea    := GetArea()

Local cTexto    := ""
Local cCarga    := DAK->DAK_COD
Local cSeqCar   := DAK->DAK_SEQCAR
Local cTipoOper := ""

Local lBloqueio := .F.

	Do Case
		Case DAK->DAK_BLQCAR == "1"
			cTexto    := OemtoAnsi(STR0124) //"Deseja desbloquear manualmente a carga para alteracoes ?"
			cTipoOper := "2"
		Case DAK->DAK_BLQCAR == "2" .Or. DAK->DAK_BLQCAR == ' '
			cTexto    := OemtoAnsi(STR0125) //"Deseja bloquear manualmente a carga para alteracoes ?"
			cTipoOper := "1"
	EndCase

	lBloqueio := OsBlqExec(cCarga,cSeqCar)

	//-- PE para tratamento adicional no bloqueio da carga
	If ExistBlock("OM200BLQ")
		lRetPE := ExecBlock("OM200BLQ",.F.,.F.,{lBloqueio})
		lBloqueio := If(ValType(lRetPE)=="L",lRetPE,lBloqueio)
	EndIf

	If lBloqueio
		Help(" ",1,"OMS200CGBL") //"Carga bloqueada ou com serviço em execução."
	Else
		If MsgYesNo(cTexto)

			Do Case
				Case cTipoOper == "1"
					OsAvalDAK("DAK",11)
				Case cTipoOper == "2"
					OsAvalDAK("DAK",12)
			EndCase
		EndIf
	EndIf

RestArea( aArea )
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Oms200Time³ Autor ³ DL                    ³ Data ³12.04.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Calcula hora de chegada no cliente                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ExpC1 - Hora de inicio                                       ³±±
±±³          ³ExpD2 - Data de inicio                                       ³±±
±±³Parametros³ExpA3 - Array com os dados dos contendo e nao importando a   ³±±
±±³          ³        ordem pois a posicao sera passada nos outros parame- ³±±
±±³          ³        tros da funcao.                                      ³±±
±±³          ³      [1]-Filial                                             ³±±
±±³          ³      [2]-Rota                                               ³±±
±±³          ³      [3]-Zona                                               ³±±
±±³          ³      [4]-Setor                                              ³±±
±±³          ³      [5]-Cliente                                            ³±±
±±³          ³      [6]-Loja                                               ³±±
±±³          ³      [7]-Peso                                               ³±±
±±³          ³      [8]-Volume                                             ³±±
±±³          ³      [9]-Hora (a ser retornado pela funcao)                 ³±±
±±³          ³      [10]-Time Service (a ser retornado pela funcao)        ³±±
±±³          ³ExpC4 - Veiculo                                              ³±±
±±³          ³ExpN5 - Posicao da Filial de origem no array                 ³±±
±±³          ³ExpN6 - Posicao do cliente no array                          ³±±
±±³          ³ExpN7 - Posicao da Loja no array                             ³±±
±±³          ³ExpN8 - Posicao da Rota no Array                             ³±±
±±³          ³ExpN9 - Posicao da Zona no array                             ³±±
±±³          ³ExpN10 - Posicao do Setor no array                           ³±±
±±³          ³ExpN11 - Posicao da Peso no array                            ³±±
±±³          ³ExpN12-  Posicao do Volume no array                          ³±±
±±³          ³ExpN13 - Posicao da Hora no array  (retorno)                 ³±±
±±³          ³ExpN14 - Posicao do Time Service   (retorno)                 ³±±
±±³          ³ExpN15 - Posicao do retorno da janela (.T. ou .F.)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 - .T. Sucesso no Lock ou no Unlock                     ³±±
±±³          ³        .F. Nao realizou o lock ou Unlock                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Esta rotina tem como objetivo bloquear os registros dos pe-  ³±±
±±³          ³didos marcados no browse de cargas                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Oms200Time(cHrStart,dDtStart,aTime,cVeiculo,nPosFil,nPosCli,nPosLoja,nPosRota,nPosZona,nPosSetor,nPosPeso,nPosVol,nPosHora,nPosTime,nPosJan,nPosDtC,nPosDtS)

Local aRotas    := {}
Local cFilSA1   := ""
Local cRotaAnt  := ""
Local cZonaAnt  := ""
Local cSetorAnt := ""
Local cCliAnt   := ""
Local cLojaAnt  := ""
Local dDataIni  := dDtStart
Local nX        := 0
Local nTempo    := 0
Local nSetor    := 0
Local nZona     := 0
Local nRota     := 0
Local lNew      := .F.
Local lNSrvTime := .T.
Local lRet      := .T.
Local cTimSrv   := SuperGetMv("MV_CTIMSRV",.F.,"1")

DEFAULT nPosFil   := 1
DEFAULT nPosCli   := 2
DEFAULT nPosLoja  := 3
DEFAULT nPosRota  := 4
DEFAULT nPosZona  := 5
DEFAULT nPosSetor := 6
DEFAULT nPosPeso  := 7
DEFAULT nPosVol   := 8
DEFAULT nPosHora  := 9
DEFAULT nPosTime  := 10
DEFAULT nPosJan   := 0
DEFAULT cHrStart  := SuperGetMv("MV_CGSTART",.F.,"08:00")
DEFAULT dDtStart  := dDatabase

If Empty(cHrStart)
	cHrStart:="08:00"
EndIf

If l200Auto
	aArrayCarga := aClone(xArrCarga)
EndIf

If Len(aTime) > 0
	SA1->(DbSetOrder(1))
	cRotaAnt  := aTime[1][nPosRota]
	cZonaAnt  := aTime[1][nPosZona]
	cSetorAnt := aTime[1][nPosSetor]
	cCliAnt   := aTime[1][nPosCli]
	cLojaAnt  := aTime[1][nPosLoja]

	For nX := 1 to Len(aTime)

		nTempo := 0
		lNew   := .F.
		cFilSA1 := Iif(nPosFil == 0, xFilial("SA1"),OsFilial("SA1",aTime[nX][nPosFil]))
		SA1->(MsSeek(cFilSA1+aTime[nX][nPosCli]+aTime[nX][nPosLoja]))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclui no array caso seja a primeira vez³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aRotas) == 0
			DA8->(DbSetOrder(1)) //DA8_FILIAL+DA8_COD
			If DA8->(MsSeek(xFilial("DA8")+aTime[nX][nPosRota]))
				nTempo += HoratoInt(DA8->DA8_TEMPO,4)
				AAdd(aRotas,{aTime[nX][nPosRota],aTime[nX][nPosZona],aTime[nX][nPosSetor],aTime[nX][nPosCli],aTime[nX][nPosLoja] })
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca se existe troca de cliente no setor               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nSetor := Ascan(aRotas,{|x| x[3] == aTime[nX][nPosSetor]})
		If nSetor > 0
			lNew := ( Ascan(aRotas,{|x| x[3]+x[4]+x[5] == aTime[nX][nPosSetor]+aTime[nX][nPosCli]+aTime[nX][nPosLoja] } ) == 0 )
			If lNew .Or. cSetorAnt+cCliAnt+cLojaAnt <> aTime[nX][nPosSetor]+aTime[nX][nPosCli]+aTime[nX][nPosLoja]
				DA6->(DbSetOrder(1)) //DA6_FILIAL+DA6_PERCUR+DA6_ROTA
				If DA6->(MsSeek(xFilial("DA6")+aTime[nX][nPosZona]+aTime[nX][nPosSetor]))
					nTempo += HoratoInt(DA6->DA6_TEMPO,4)
					If lNew
						AAdd(aRotas,{aTime[nX][nPosRota],aTime[nX][nPosZona],aTime[nX][nPosSetor],aTime[nX][nPosCli],aTime[nX][nPosLoja] })
					EndIf
				EndIf
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca se existe troca de Setores nas zonas              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nZona := Ascan(aRotas,{|x| x[2] == aTime[nX][nPosZona]})
		If nZona > 0
			lNew := ( Ascan(aRotas,{|x| x[2]+x[3] == aTime[nX][nPosZona]+aTime[nX][nPosSetor]}) == 0 )
			If lNew .Or. cZonaAnt+cSetorAnt <> aTime[nX][nPosZona]+aTime[nX][nPosSetor]
				DA5->(DbSetOrder(1)) //DA5_FILIAL+DA5_COD
				If DA5->(MsSeek(xFilial("DA5")+aTime[nX][nPosZona]))
					nTempo := HoratoInt(DA5->DA5_TEMPO,4)
					If lNew
						AAdd(aRotas,{aTime[nX][nPosRota],aTime[nX][nPosZona],aTime[nX][nPosSetor],aTime[nX][nPosCli],aTime[nX][nPosLoja] })
					EndIf
				EndIf
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca se existe troca de zonas e setores na rota        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nRota := Ascan(aRotas,{|x| x[1] == aTime[nX][nPosRota]})
		If nRota > 0
			lNew := ( Ascan(aRotas,{|x| x[1]+x[2]+x[3] == aTime[nX][nPosRota]+aTime[nX][nPosZona]+aTime[nX][nPosSetor]}) == 0 )
			If lNew .Or. cRotaAnt+cZonaAnt+cSetorAnt <> aTime[nX][nPosRota]+aTime[nX][nPosZona]+aTime[nX][nPosSetor]
				DA8->(DbSetOrder(1)) //DA8_FILIAL+DA8_COD
				If DA8->(MsSeek(xFilial("DA8")+aTime[nX][nPosRota]))
					nTempo += HoratoInt(DA8->DA8_TEMPO,4)
					If lNew
						AAdd(aRotas,{aTime[nX][nPosRota],aTime[nX][nPosZona],aTime[nX][nPosSetor],aTime[nX][nPosCli],aTime[nX][nPosLoja] })
					EndIf
				EndIf
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula hora de parada                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aTime[nX][nPosDtC]  := dDataIni
		If nTempo > 0
			SomaDiaHor(@aTime[nX][nPosDtC],@cHrStart,nTempo)
		EndIf
		aTime[nX][nPosDtS]  := aTime[nX][nPosDtC]
		aTime[nX][nPosHora] := cHrStart
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula time service                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTimSrv == "2" // Considera somente uma vez o TIME SERVICE para o mesmo cliente/loja do Pedido.
			If lNSrvTime .Or. cCliAnt+cLojaAnt <> aTime[nX][nPosCli]+aTime[nX][nPosLoja]
				aTime[nX][nPosTime] := OmsSrvTime(SA1->A1_GRPVEN,aTime[nX][nPosCli],aTime[nX][nPosLoja],aTime[nX][nPosPeso],aTime[nX][nPosVol])
				lNSrvTime := .F.
			Else
				aTime[nX][nPosTime] := "0000:00"
			EndIf
		Else // Considera o TIME SERVICE para o mesmo cliente/loja do Pedido.
			aTime[nX][nPosTime] := OmsSrvTime(SA1->A1_GRPVEN,aTime[nX][nPosCli],aTime[nX][nPosLoja],aTime[nX][nPosPeso],aTime[nX][nPosVol])
		EndIf

		If nPosJan <> 0
			aTime[nX][nPosJan] := OmsJanEntr(SA1->A1_GRPVEN,aTime[nX][nPosCli],aTime[nX][nPosLoja],aTime[nX][nPosHora],cVeiculo,aTime[nX][nPosDtC])
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se houve aluguma restricao devolve .F. para verificacao   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aTime[nX][nPosJan] <> 1
				lRet := .F.
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula proxima hora de parada incluindo time service ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTempo := HoraToInt(aTime[nX][nPosTime],4)
		If nTempo > 0
			SomaDiaHor(@aTime[nX][nPosDtS],@cHrStart,nTempo)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atribui os Valores                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dDataIni  := aTime[nX][nPosDtS]
		cRotaAnt  := aTime[nx][nPosRota]
		cZonaAnt  := aTime[nx][nPosZona]
		cSetorAnt := aTime[nx][nPosSetor]
		cCliAnt   := aTime[nx][nPosCli]
		cLojaAnt  := aTime[nx][nPosLoja]
	Next nX
EndIf

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Oms200Seq ³ Autor ³ DL                    ³ Data ³12.04.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Reordena e recalcula horas no acols na manutencao de carga   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 - .T.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Esta rotina tem como objetivo ordenar o acols de acordo com  ³±±
±±³          ³o digitado para recalculo das horas de entrega               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Oms200Seq()

Local nPosSeq  := Ascan( aHeader ,{|x| Alltrim(x[2]) == "DAI_SEQUEN"} )
Local nPosFil  := Ascan( aHeader ,{|x| Alltrim(x[2]) == "DAI_FILPV"}  )
Local nPosCli  := Ascan( aHeader ,{|x| Alltrim(x[2]) == "DAI_CLIENT"} )
Local nPosLoja := Ascan( aHeader ,{|x| Alltrim(x[2]) == "DAI_LOJA"}   )
Local nPosRota := Ascan( aHeader ,{|x| Alltrim(x[2]) == "DAI_ROTEIR"} )
Local nPosZona := Ascan( aHeader ,{|x| Alltrim(x[2]) == "DAI_PERCUR"} )
Local nPosSetor:= Ascan( aHeader ,{|x| Alltrim(x[2]) == "DAI_ROTA"}   )
Local nPosPeso := Ascan( aHeader ,{|x| Alltrim(x[2]) == "DAI_PESO"}   )
Local nPosVol  := Ascan( aHeader ,{|x| Alltrim(x[2]) == "DAI_CAPVOL"} )
Local nPosHora := Ascan( aHeader ,{|x| Alltrim(x[2]) == "DAI_CHEGAD"} )
Local nPosTime := Ascan( aHeader ,{|x| Alltrim(x[2]) == "DAI_TMSERV"} )


aCols[n][nPosSeq] := M->DAI_SEQUEN
aCols := aSort(aCols,,,{|x,y| x[nPosSeq] < y[nPosSeq] })

Oms200Time(DAK->DAK_HRSTAR,DAK->DAK_DATA,aCols,nPosFil,nPosCli,nPosLoja,nPosRota,nPosZona,nPosSetor,nPosPeso,nPosVol,nPosHora,nPosTime)

oGetD:oBrowse:Refresh()

Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Os200Gant ³ Autor ³ DL                    ³ Data ³12.04.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Exibe grafico de ] das cargas em aberto                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 - .T.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Esta rotina tem como objetivo ordenar o acols de acordo com  ³±±
±±³          ³o digitado para recalculo das horas de entrega               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200Gant()

Local aCargas  := {}
Local aCores   := {CLR_HBLUE, CLR_HRED,CLR_BROWN, CLR_BLACK, CLR_GREEN, CLR_GRAY}
Local aArea    := GetArea()
Local aAreaDAK := DAK->(GetArea())
Local aConfig  := {}
Local aAuxCfg  := {}

Local nTop     := oMainWnd:nTop
Local nLeft    := oMainWnd:nLeft
Local nBottom  := oMainWnd:nBottom-60
Local nRight   := oMainWnd:nRight-10
Local nCor     := 0
Local nX       := 0

Local oFont
Local oDlgCar
Local oBmp
Local lRet     := .T.
Local nTsk
Local dIni     := ddatabase

Private bRfshGantt //variavel utilizada no PMSGANTT para fazer o refresh

DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD

aConfig := {1,.T.,.T.,.T.,.T.,.T.,.T.,.T.}

aCargas  := OmsTimeCg()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do array de retorno                              ³
//³              [1] - Codigo da carga                        ³
//³              [2] - Sequencia da carga                     ³
//³              [3] - Veiculo da carga                       ³
//³              [4] - Descricao do veiculo                   ³
//³              [5] - Recno                                  ³
//³              [6] - Data da Carga                          ³
//³              [7] - Hora de inicio da entrega              ³
//³              [8] - Data de Saida final da carga           ³
//³              [9] - Hora de Saida final da carga           ³
//³              [10] - SubArray com os itens da carga        ³
//³                    [1] - Sequencia de entrega             ³
//³                    [2] - Pedido                           ³
//³                    [3] - Cliente                          ³
//³                    [4] - Loja                             ³
//³                    [5] - Data de Chegada                  ³
//³                    [6] - Hora de Chegada                  ³
//³                    [7] - Time Service                     ³
//³                    [8] - Data Saida                       ³
//³                    [9] - Hora Saida                       ³
//³                    [10] - Peso                            ³
//³                    [11] - Capacidade volumetrica          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aGant := {}
For nX := 1 to Len(aCargas)

	nCor++

	If nX > 6
		nCor := 1
	EndIf

	AAdd(aGant,{{aCargas[nX][1]+"-"+aCargas[nX][2],""},{{aCargas[nX][6],aCargas[nX][7],aCargas[nX][8],aCargas[nX][9],aCargas[nX][4],aCores[nCor],'Os200Visual("DAK",'+Str(aCargas[nX][5])+',2)',1,}},CLR_GRAY,oBold})

Next nX

While lRet

	DEFINE FONT oFont NAME "Arial" SIZE 0, -10
	DEFINE MSDIALOG oDlgCar TITLE OemtoAnsi(STR0148) OF oMainWnd PIXEL FROM nTop,nLeft TO nBottom,nRight STYLE nOR(WS_VISIBLE,WS_POPUP) //"Programacao de Entrega das Cargas"
	oDlgCar:lMaximized := .T.
	bRfshGantt := Nil

	@ 00,00 BITMAP oBmp RESNAME "FAIXASUPERIOR" SIZE 1200,50 NOBORDER PIXEL
	oBmp:Align:= CONTROL_ALIGN_TOP
	aAuxCfg := {aConfig[1],aConfig[3],aConfig[4],aConfig[5],aConfig[6],aConfig[7]}

	@ 39,01 BUTTON  OemtoAnsi(STR0152) SIZE 35,12 ACTION If(Os200CfgGnt("Teste",@oDlgCar,aConfig,@dIni,aGant),(oDlgCar:End(),lRet := .T.),Nil) OF oDlgCar PIXEL //"Opcoes"
	@ 39,38 BUTTON  OemtoAnsi(STR0153) SIZE 35,12 ACTION (lRet := .F.,oDlgCar:End()) OF oDlgCar PIXEL  //"Sair"

	oPanel  := PmsGantt(aGant,aAuxCfg,@dIni,,oDlgCar,{50,1,((nBottom-nTop))-45,((nRight-nLeft)/2)-10},{{OemtoAnsi(STR0014),30}},@nTsk)
	If  aConfig[1] != 6
		aConfig[1] := aAuxCfg[1]
	EndIf

	ACTIVATE MSDIALOG oDlgCar

EndDo

Eval(bFiltraBrw)

RestArea( aAreaDAK )
RestArea( aArea    )

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Os200CfgGnt³ Autor ³ Edson Maricate       ³ Data ³ 09-02-2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exibe uma tela com as configuracoes de visualizacao do Gantt  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200CfgGnt(cVersao,oDlg,aConfig,dIni,aGantt)
Local lRet      := .F.
Local aConfigBk := aClone(aConfig)
lRet := ParamBox({{3,   OemtoAnsi(STR0156),aConfig[1],{; //"Escala de tempo"
						OemtoAnsi(STR0157),; //"Diario"
						OemtoAnsi(STR0158),; //"Semanal"
						OemtoAnsi(STR0159),; //"Mensal"
						OemtoAnsi(STR0160),; //"Mensal (Zoom 30%)"
						OemtoAnsi(STR0161),; //"Bimestral"
						OemtoAnsi(STR0162)},60,,.F.}},; //"Melhor escala"
						OemtoAnsi(STR0163),aConfig,,,.F.,120,3) //"Configuracoes"
aConfigBk[1] := aConfig[1]
aConfig := aClone(aConfigBk)
Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Os200Visual³ Autor ³ DL                   ³ Data ³ 02/07/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Visualizacao da carga pelo Gantt                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico APDL                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200Visual(cAlias,nRec,nOpc)

Local aArea    := Getarea()
Local aAreaDAK := DAK->(GetArea())

DAK->(MsGoto(nRec))

OmsVisCg(cAlias,nRec,2)

RestArea( aAreaDAK )
RestArea( aArea    )

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Oms200EndOri³ Autor ³ DL                  ³ Data ³06.12.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Retorna o endereco padrao da carga                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Cargal de origem do pedido                           ³±±
±±³          ³ExpC2 - Sequencia                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1 - Endereco padrao da carga                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Esta rotina tem como objetivo retornar o endereco padrao de  ³±±
±±³          ³uma determinada carga                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Om200EndOri(cCarga,cSeqCar)
Local aArea     := GetArea()
Local aAreaDAI  := DAI->(GetArea())
Local cFilPv    := ""
Local nTpVlEnt  := OsVlEntCom()
Local cEndereco := ""

DbSelectArea("DAI")
DAI->(DbSetOrder(1))
If  MsSeek(xFilial("DAI")+cCarga+cSeqCar)
	cFilPv := IIf(nTpVlEnt<>1,DAI->DAI_FILPV,xFilial("SC9"))
	DbSelectArea("SC9")
	SC9->(DbSetOrder(5)) //C9_FILIAL+C9_CARGA+C9_SEQCAR+C9_SEQENT
	If  MsSeek(OsFilial("SC9",cFilPv)+DAI->DAI_COD+DAI->DAI_SEQCAR+DAI->DAI_SEQUEN)
		cEndereco := SC9->C9_ENDPAD
	EndIf
EndIf

RestArea( aAreaDAI )
RestArea( aArea    )

Return( cEndereco )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Os200SeqMn   ³ Autor ³ DL                 ³ Data ³13/09/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Os200SeqMn(ExpN1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 -> Array com os recnos da tabela DAI associados ao     ³±±
±±³          ³acols                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Altera a sequencia de carga a partir da rotina de manutencao ³±±
±±³          ³de carga                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ OMSA200                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Os200SeqMn(aRecnoDAI,cHrStart,dDtStart)
Local aArea       := GetArea()
Local aArrayCarga := {}
Local aArrayMan   := {}

Local cCodCli     := ""
Local cLoja       := ""

Local nPosSequen  := GdFieldPos( "DAI_SEQUEN" )
Local nPosRota    := GdFieldPos( "DAI_ROTEIR" )
Local nPosZona    := GdFieldPos( "DAI_PERCUR" )
Local nPosSetor   := GdFieldPos( "DAI_ROTA"   )
Local nPosPedido  := GdFieldPos( "DAI_PEDIDO" )
Local nPosLoja    := GdFieldPos( "DAI_LOJA"   )
Local nPosPeso    := GdFieldPos( "DAI_PESO"   )
Local nPosVolume  := GdFieldPos( "DAI_CAPVOL" )
Local nPosTmServ  := GdFieldPos( "DAI_TMSERV" )
Local nPosChgPrev := GdFieldPos( "DAI_CHEGAD" )
Local nPosCarga   := GdFieldPos( "DAI_COD" )
Local nPosDtCheg  := GdFieldPos( "DAI_DTCHEG" )
Local nPosDtSaid  := GdFieldPos( "DAI_DTSAID" )
Local nPosData    := GdFieldPos( "DAI_DATA" )
Local nPosHora    := GdFieldPos( "DAI_HORA" )
Local cPictVal    := "99999999." + Replicate("9",TamSx3("DAK_VALOR")[2])
Local cPictVol    := "99999999." + Replicate("9",TamSx3("DAK_CAPVOL")[2])
Local cPictPeso   := "99999999." + Replicate("9",TamSx3("DAK_PESO")[2])
Local cPictQtde   := "99999999." + Replicate("9",TamSx3("C9_QTDLIB")[2])
Local nLoop       := 0
Local nTpVlEnt    := OsVlEntCom()
Local cFilPV      := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Constroi o aArraycarga                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aArrayCarga, Array(22) )

aArrayCarga[1,CARGA_ENABLE] := .T.
aArrayCarga[1,CARGA_COD]    := M->DAK_COD
aArrayCarga[1,CARGA_DESC]   := OemtoAnsi(STR0040) + M->DAK_COD //"CARGA "
aArrayCarga[1,CARGA_PESO]   := TransForm( M->DAK_PESO  , PesqPict("DAK", "DAK_PESO"  ) )
aArrayCarga[1,CARGA_VALOR]  := TransForm( M->DAK_VALOR , PesqPict("DAK", "DAK_VALOR" ) )
aArrayCarga[1,CARGA_VOLUM]  := TransForm( M->DAK_CAPVOL, PesqPict("DAK", "DAK_CAPVOL") )
aArrayCarga[1,CARGA_PTOENT] := StrZero( M->DAK_PTOENT,6)
aArrayCarga[1,CARGA_VEIC]   := M->DAK_CAMINH
aArrayCarga[1,CARGA_MOTOR]  := M->DAK_MOTORI
aArrayCarga[1,CARGA_AJUD1]  := M->DAK_AJUDA1
aArrayCarga[1,CARGA_AJUD2]  := M->DAK_AJUDA2
aArrayCarga[1,CARGA_AJUD3]  := M->DAK_AJUDA3
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o pedido de vendas                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nLoop := 1 to Len( aCols )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Considera apenas os nao deletados e que nao tiveram o numero da carga alterado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !aCols[ nLoop, Len( aHeader ) + 1 ] .And. aCols[ nLoop, nPosCarga ] == M->DAK_COD

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona no DAI referente ao ACOLS                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DAI->( DbGoTo( aRecnoDAI[ nLoop ] ) )

		AAdd( aArrayMan, Array( 26 ) )

		nTam := Len( aArrayMan )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Obtem os dados preferencialmente do ACOLS                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aArrayMan[ nTam, 1 ] := If( Empty( nPosSequen ), DAI->DAI_SEQUEN, aCols[ nLoop,nPosSequen ] )
		aArrayMan[ nTam, 2 ] := If( Empty( nPosRota   ), DAI->DAI_ROTEIR, aCols[ nLoop,nPosRota   ] )
		aArrayMan[ nTam, 3 ] := If( Empty( nPosZona   ), DAI->DAI_PERCUR, aCols[ nLoop,nPosZona   ] )
		aArrayMan[ nTam, 4 ] := If( Empty( nPosSetor  ), DAI->DAI_ROTA  , aCols[ nLoop,nPosSetor  ] )
		aArrayMan[ nTam, 5 ] := If( Empty( nPosPedido ), DAI->DAI_PEDIDO, aCols[ nLoop,nPosPedido ] )

		cFilPv := IIf(nTpVlEnt<>1,DAI->DAI_FILPV,xFilial("SC5"))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o pedido de vendas                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SC5->(DbSetOrder(1))
		SC5->(DbSeek(cFilPv+aCols[nLoop,nPosPedido]))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se e cliente ou cliente de entrega                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( SC5->C5_CLIENT ) .And. !Empty( SC5->C5_LOJAENT )
			cCodCli := SC5->C5_CLIENT
			cLoja   := SC5->C5_LOJAENT
		Else
			cCodCli := SC5->C5_CLIENTE
			cLoja   := SC5->C5_LOJACLI
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se e cliente ou fornecedor                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SC5->C5_TIPO $ "DB"

			SA2->(DbSetOrder(1))
			If SA2->(MsSeek(xFilial("SA2")+cCodCli+cLoja))
				aArrayMan[ nTam, 6  ] := SA2->A2_COD
				aArrayMan[ nTam, 7  ] := SA2->A2_LOJA
				aArrayMan[ nTam, 8  ] := SA2->A2_NOME
				aArrayMan[ nTam, 9  ] := SA2->A2_BAIRRO
				aArrayMan[ nTam, 10 ] := SA2->A2_MUN
				aArrayMan[ nTam, 11 ] := SA2->A2_EST
			EndIf

		Else

			SA1->(DbSetOrder(1))
			If SA1->(MsSeek(xFilial("SA1")+cCodCli+cLoja))
				aArrayMan[ nTam, 6  ] := SA1->A1_COD
				aArrayMan[ nTam, 7  ] := SA1->A1_LOJA
				aArrayMan[ nTam, 8  ] := SA1->A1_NOME
				aArrayMan[ nTam, 9  ] := SA1->A1_BAIRRO
				aArrayMan[ nTam, 10 ] := SA1->A1_MUN
				aArrayMan[ nTam, 11 ] := SA1->A1_EST
			EndIf

		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa a liberacao do pedido para localizar as filiais de origem  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SC9->(DbSetOrder(5))
		SC9->(DbSeek(xFilial("SC9")+DAI->DAI_COD+DAI->DAI_SEQCAR+DAI->DAI_SEQUEN))

		aArrayMan[ nTam, 12 ] := SC9->C9_FILIAL
		aArrayMan[ nTam, 13 ] := OsFilial("SA1",SC9->C9_FILIAL)
		aArrayMan[ nTam, 14 ] := If( Empty( nPosPeso    ), DAI->DAI_PESO  , aCols[ nLoop,nPosPeso   ] )
		aArrayMan[ nTam, 15 ] := If( Empty( nPosVolume  ), DAI->DAI_CAPVOL, aCols[ nLoop,nPosVolume ] )
		aArrayMan[ nTam, 16 ] := If( Empty( nPosChgPrev ), DAI->DAI_CHEGAD, aCols[ nLoop,nPosChgPrev] )
		aArrayMan[ nTam, 17 ] := If( Empty( nPosTmServ  ), DAI->DAI_TMSERV, aCols[ nLoop,nPosTmServ ] )
		aArrayMan[ nTam, 19 ] := If( Empty( nPosDtCheg  ), DAI->DAI_DTCHEG, aCols[ nLoop,nPosDtCheg ] )
		aArrayMan[ nTam, 20 ] := If( Empty( nPosDtSaid  ), DAI->DAI_DTSAID, aCols[ nLoop,nPosDtSaid ] )
	EndIf

Next nLoop

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena o aArrayMan por sequencia de entrega                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ASort( aArrayMan, , , { |x,y| y[1] > x[1] } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dispara a manipulacao da sequencia de entrega                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Os200VisCg(@aArrayCarga,@aArrayMan,@cHrStart,@dDtStart)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Aplica as alteracoes ao aCols                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nLoop := 1 to Len( aArrayMan )

	If !Empty( nLinha := AScan( aCols, { |x| x[nPosPedido] == aArrayMan[ nLoop, 5 ] .And. ;
		x[nPosLoja] == aArrayMan[ nLoop, 7 ] } ) )

		aCols[ nLinha, nPosSequen ] := aArrayMan[nLoop,1 ]
		aCols[ nLinha, nPosTmServ ] := aArrayMan[nLoop,17]
		aCols[ nLinha, nPosChgPrev] := aArrayMan[nLoop,16]

		If !Empty( nPosDtCheg )
			aCols[ nLinha, nPosDtCheg ] := aArrayMan[nLoop,19]
		EndIf

		If !Empty( nPosDtSaid )
			aCols[ nLinha, nPosDtSaid ] := aArrayMan[nLoop,20]
		EndIf

		If !Empty( nPosData )
			aCols[ nLinha, nPosData   ] := dDtStart
		EndIf

		If !Empty( nPosHora )
			aCols[ nLinha, nPosHora   ] := cHrStart
		EndIf

	EndIf

Next nLoop

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Aplica as alteracoes no cabecalho                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M->DAK_DATA   := dDtStart
M->DAK_HORA   := cHrStart
M->DAK_HRSTAR := cHrStart

RestArea( aArea )

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Os200TOk    ³ Autor ³ DL                 ³ Data ³17/11/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Os200TOk()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao na manutenção da carga.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ OMSA200                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200TOk()
Local lRet   := .T.
Local lRetPE := .T.
Local nAnt   := n
Local nX     := 0
//verifica se tentativa de excluir o pedido da carga, com servico de WMS jah executado
For nX:= 1 to Len(aCols)
	n:= nX // atualizando a variavel n da getdados.
	lRet := Os200DCF()
	If ! lRet
		Exit
	EndIf
Next nX
n:= nAnt
//--PE na validação da manutenção da carga.
If lRet .And. ExistBlock("OS200TOK")
	lRetPE := ExecBlock("OS200TOK",.F.,.F.)
	lRet   := If(ValType(lRetPE)=="L", lRetPE, lRet)
EndIf

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Os200LOk    ³ Autor ³ Flavio Luiz Vicco  ³ Data ³21/11/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao da linha na manutenção da carga.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ OMSA200                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200LOk()
Local lRet := .T.

//verifica se tentativa de excluir o pedido da carga, com servico de WMS jah executado
lRet := Os200DCF()

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Os200DCF    ³ Autor ³ Alex Egydio        ³ Data ³31/10/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ So permite retirar o item da carga se NAO houver o.s.wms    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os200DCF()
Local lRet := .T.
//-- So permite retirar o item da carga se NAO houver ordem de servico do WMS executada
If GDDeleted( n )
	lRet := WmsAvalDAK(GdFieldGet('DAI_COD',n),GdFieldGet('DAI_SEQCAR',n),GdFieldGet('DAI_SEQUEN',n),GdFieldGet('DAI_PEDIDO',n))
EndIf

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OsA200Refr³ Autor ³Eduardo Riera          ³ Data ³02.01.2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de interface da Montagem de Carga                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do Arquivo                                       ³±±
±±³          ³ExpN2: Numero do Registro                                     ³±±
±±³          ³ExpN3: Opcao do aRotina                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OsA200Refr(aCampos,aArrayCarga,aArrayRota,aArrayZona,aArraySetor,aArrayMod,aArrayTipo,aObjetos,nSaveSx8,aArrayMan,aObjPed,cDakTransp,lFiltro)
Local oProcess   := Nil
Local oEnable    := LoadBitmap( GetResources(), "ENABLE" )
Local oDisable   := LoadBitmap( GetResources(), "DISABLE" )
Local oNoMarked  := LoadBitmap( GetResources(), "LBNO" )
Local oMarked    := LoadBitmap( GetResources(), "LBOK" )
Local nX         := 0
Local lHasOpen   := .F.
Local lOmsRefr   := SuperGetMv("MV_OMSREFR",.F.,.F.)
Local cCarga     := ""
Local aMarcados  := {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega perguntas do OMSA200 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("OMS200",.F.)

	// Traz janelas de perguntas e filtro para a montagem
	If lFiltro .And. !OmsFilTipo(@oMarked,@oNoMarked,aArrayMod,aArrayTipo,lOmsRefr)
		Return .T.
	EndIf

	cDakTransp := Criavar("A4_COD",.F.)

	For nX := 1 to Len(aArrayCarga)
		If aArrayCarga[nX,CARGA_ENABLE]
			lHasOpen := .T.
		EndIf
	Next nX

	If !lHasOpen
		OmsAbreCarga(@oEnable,@oDisable,@aArrayCarga,@nSaveSx8)
	EndIf

	For nX := 1 to Len(aArrayCarga)
		If aArrayCarga[nX,CARGA_ENABLE]
			cCarga := aArrayCarga[nX,CARGA_COD]
		EndIf
	Next nX

	// Armazena os registros marcados em array
	If !lOmsRefr
		MarkRegBkp(aMarcados)
	EndIf

	aArrayCarga := {}
	aArrayRota  := {}
	aArrayZona  := {}
	aArraySetor := {}
	aArrayMan   := {}
	aArrayCli   := {}

	For nX := 1 To Len(aObjetos)
		aObjetos[nX]:nAt := 1
	Next nX

	// Filtra pedidos e monta o mapa de cargas
	If IsBlind()
		lEnd := OmsBuscaPed(cCarga,aArrayCarga,aArrayRota,aArrayZona,aArraySetor,aArrayMod,aArrayTipo,oProcess)
	Else
		oProcess := MsNewProcess():New({|lEnd| OmsBuscaPed(cCarga,;
														   aArrayCarga,;
														   aArrayRota,;
														   aArrayZona,;
														   aArraySetor,;
														   aArrayMod,;
														   aArrayTipo,;
														   oProcess)},"","",.F.)
		oProcess:Activate()
	EndIf

	// Executa a regra para marcação dos registros que já estavam selecionados
	If !lOmsRefr
		MarkTabPed(aMarcados,aArrayCarga,aArrayMan,aArrayRota,aArrayZona,aArraySetor)
	EndIf

	// Atualiza os objetos
	aObjetos[1]:SetArray(aArrayCarga)
	aObjetos[1]:bLine := { ||{Iif(aArrayCarga[oCargas:nAT,CARGA_ENABLE],oEnable,oDisable),;
								  aArrayCarga[oCargas:nAT,CARGA_COD],;
								  aArrayCarga[oCargas:nAT,CARGA_DESC],;
								  aArrayCarga[oCargas:nAT,CARGA_PESO],;
								  aArrayCarga[oCargas:nAT,CARGA_VALOR],;
								  aArrayCarga[oCargas:nAT,CARGA_VOLUM],;
								  aArrayCarga[oCargas:nAT,CARGA_QTDLIB],;
								  aArrayCarga[oCargas:nAT,CARGA_PTOENT],;
								  aArrayCarga[oCargas:nAT,CARGA_TRANSP],;
								  aArrayCarga[oCargas:nAT,CARGA_VEIC],;
								  aArrayCarga[oCargas:nAT,CARGA_VEI2],;
								  aArrayCarga[oCargas:nAT,CARGA_VEI3],;
								  aArrayCarga[oCargas:nAT,CARGA_MOTOR],;
								  aArrayCarga[oCargas:nAT,CARGA_AJUD1],;
								  aArrayCarga[oCargas:nAT,CARGA_AJUD2],;
								  aArrayCarga[oCargas:nAT,CARGA_AJUD3],;
								  aArrayCarga[oCargas:nAT,CARGA_PESCIF],;
								  aArrayCarga[oCargas:nAT,CARGA_QTDCIF],;
								  aArrayCarga[oCargas:nAT,CARGA_VOLCIF],;
								  aArrayCarga[oCargas:nAT,CARGA_VALCIF],;
								  aArrayCarga[oCargas:nAT,CARGA_PESFOB],;
								  aArrayCarga[oCargas:nAT,CARGA_QTDFOB],;
								  aArrayCarga[oCargas:nAT,CARGA_VOLFOB],;
								  aArrayCarga[oCargas:nAT,CARGA_VALFOB],;
								  aArrayCarga[oCargas:nAT,CARGA_TPOP],;
								  aArrayCarga[oCargas:nAT,CARGA_CLFR]}}

	// Ponto de entrada para adicionar campos na opcao Sequencia de Entrega
	If ExistBlock("OM200AD2")
		aRetCarga := ExecBlock("OM200AD2",.F.,.F.,{aObjetos[1], aObjetos[1]:aArray, aObjetos[1]:aHeaders, aObjetos[1]:bLine, oEnable, oDisable})
		If ValType(aRetCarga[1]) == "A" .And. ValType(aRetCarga[2]) == "A" .And. ValType(aRetCarga[3]) == "B"
			aArrayCarga       := aRetCarga[1]
			aObjetos[1]:bLine := aRetCarga[3]
		EndIf
	EndIf

	aObjetos[1]:nAt := 1
	aObjetos[1]:Refresh()

	aObjetos[2]:SetArray(aArrayRota)
	aObjetos[2]:bLine:={ ||{Iif(aArrayRota[oRotas:nAT,1],oEnable,oDisable),;
							Iif(aArrayRota[oRotas:nAT,2],oMarked,oNoMarked),;
							aArrayRota[oRotas:nAT,3],;
							aArrayRota[oRotas:nAT,4],;
							aArrayRota[oRotas:nAt,5]}}
	aObjetos[2]:nAt := 1
	aObjetos[2]:Refresh()

	aObjetos[3]:SetArray(aArrayZona)
	aObjetos[3]:bLine:={ ||{Iif(aArrayZona[oZonas:nAT,1],oEnable,oDisable),;
							Iif(aArrayZona[oZonas:nAT,2],oMarked,oNoMarked),;
							aArrayZona[oZonas:nAT,3],;
							aArrayZona[oZonas:nAT,4],;
							aArrayZona[oZonas:nAT,5],;
							aArrayZona[oZonas:nAT,6]}}
	aObjetos[3]:nAt := 1
	aObjetos[3]:Refresh()

	aObjetos[4]:SetArray(aArraySetor)
	aObjetos[4]:bLine:={ ||{IIf(aArraySetor[oSetores:nAT,1],oEnable,oDisable),;
							Iif(aArraySetor[oSetores:nAT,2],oMarked,oNoMarked),;
							aArraySetor[oSetores:nAT,3],;
							aArraySetor[oSetores:nAT,4],;
							aArraySetor[oSetores:nAT,5],;
							aArraySetor[oSetores:nAT,6],;
							aArraySetor[oSetores:nAT,7]}}
	aObjetos[4]:nAt := 1
	aObjetos[4]:Refresh()

	aObjPed[1]:lVisibleControl := (mv_par06 == 2)
	aObjPed[1]:Refresh()

	TRBPED->(DbGoTop())

Return .T.

//----------------------------------------------------------
/*/{Protheus.doc} MarkRegBkp
Armazena registros marcados na consulta anterior ao Refresh

@author  Guilherme A. Metzger
@version P12
@since   27/04/2018
/*/
//----------------------------------------------------------
Static Function MarkRegBkp(aMarcados)
Local aAreaAnt   := GetArea()
Local cQuery     := ""
Local cAliasQry  := ""

	cQuery := "SELECT PED_FILORI,"
	cQuery +=       " PED_PEDIDO,"
	cQuery +=       " PED_ITEM,"
	cQuery +=       " PED_SEQLIB,"
	cQuery +=       " PED_ROTA,"
	cQuery +=       " PED_ZONA,"
	cQuery +=       " PED_SETOR,"
	cQuery +=       " PED_MARCA"
	cQuery +=  " FROM "+__oTmpTab:GetRealName()
	cQuery += " WHERE PED_MARCA <> '  '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	While !(cAliasQry)->(Eof())
		aAdd(aMarcados,{;
						(cAliasQry)->PED_FILORI,;
						(cAliasQry)->PED_PEDIDO,;
						(cAliasQry)->PED_ITEM,;
						(cAliasQry)->PED_SEQLIB,;
						(cAliasQry)->PED_ROTA,;
						(cAliasQry)->PED_ZONA,;
						(cAliasQry)->PED_SETOR,;
						(cAliasQry)->PED_MARCA})
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())

RestArea(aAreaAnt)
Return

//----------------------------------------------------------
/*/{Protheus.doc} MarkTabPed
Marca os registros da tabela temporária TRBPED no Refresh
de tela quando o parâmetro MV_OMSREFR for falso

@author  Guilherme A. Metzger
@version P12
@since   26/04/2018
/*/
//----------------------------------------------------------
Static Function MarkTabPed(aMarcados,aArrayCarga,aArrayMan,aArrayRota,aArrayZona,aArraySetor)
//Local aAreaAnt  := TRBPED->(GetArea())
Local nI        := 0
Local nPosMan   := 0
Local nPosCarga := Len(aArrayCarga)
Local cPictPes  := X3Picture("DAK_PESO"  )
Local cPictVal  := X3Picture("DAK_VALOR" )
Local cPictVol  := X3Picture("DAK_CAPVOL")
Local cPictQtd  := X3Picture("C9_QTDLIB" )

	TRBPED->(DbSetOrder(1))
	For nI := 1 To Len(aMarcados)
		If TRBPED->(DbSeek(aMarcados[nI,1]+aMarcados[nI,2]+Iif(MV_PAR06 == 2,aMarcados[nI,3]+aMarcados[nI,4],"")))
			// Atribui informações ao novo registro
			RecLock("TRBPED",.F.)
			TRBPED->PED_MARCA := aMarcados[nI,8]
			TRBPED->PED_ROTA  := aMarcados[nI,5]
			TRBPED->PED_ZONA  := aMarcados[nI,6]
			TRBPED->PED_SETOR := aMarcados[nI,7]
			TRBPED->(MsUnlock())
			// Procura e marca Rota
			If (nPos := aScan(aArrayRota,{|x| x[3] == aMarcados[nI,5] .And. x[1] .And. !x[2]}))>0
				aArrayRota[nPos,2] := .T.
			EndIf
			// Procura e marca Zona
			If (nPos := aScan(aArrayZona,{|x| x[3]+x[4] == aMarcados[nI,5]+aMarcados[nI,6] .And. x[1] .And. !x[2]}))>0
				aArrayZona[nPos,2] := .T.
			EndIf
			// Procura e marca Setor
			If (nPos := aScan(aArraySetor,{|x| x[3]+x[4]+x[5] == aMarcados[nI,5]+aMarcados[nI,6]+aMarcados[nI,7] .And. x[1] .And. !x[2]}))>0
				aArraySetor[nPos,2] := .T.
			EndIf
			// Adiciona os registros no array de pedidos
			If (nPosMan := Ascan(aArrayMan,{|x| x[5]+x[6]+x[7]+x[12] == TRBPED->PED_PEDIDO+TRBPED->PED_CODCLI+TRBPED->PED_LOJA+TRBPED->PED_FILORI})) <= 0
				AAdd(aArrayMan,{TRBPED->PED_SEQROT,;
								TRBPED->PED_ROTA,;
								TRBPED->PED_ZONA,;
								TRBPED->PED_SETOR,;
								TRBPED->PED_PEDIDO,;
								TRBPED->PED_CODCLI,;
								TRBPED->PED_LOJA,;
								TRBPED->PED_NOME,;
								TRBPED->PED_BAIRRO,;
								TRBPED->PED_MUN,;
								TRBPED->PED_EST,;
								TRBPED->PED_FILORI,;
								TRBPED->PED_FILCLI,;
								TRBPED->PED_PESO,;
								TRBPED->PED_VOLUM,;
								,,,,,,,,,;
								TRBPED->PED_VALOR,;
								TRBPED->PED_QTDLIB,;
								TRBPED->PED_ENDCLI})
			Else
				aArrayMan[nPosMan][14] += TRBPED->PED_PESO
				aArrayMan[nPosMan][15] += TRBPED->PED_VOLUM
				aArrayMan[nPosMan][25] += TRBPED->PED_VALOR
				aArrayMan[nPosMan][26] += TRBPED->PED_QTDLIB
			EndIf
			// Soma os valores no array de cargas
			aArrayCarga[nPosCarga,CARGA_PESO  ] := Transform(Val(aArrayCarga[nPosCarga,CARGA_PESO  ])+TRBPED->PED_PESO  ,cPictPes)
			aArrayCarga[nPosCarga,CARGA_VOLUM ] := Transform(Val(aArrayCarga[nPosCarga,CARGA_VOLUM ])+TRBPED->PED_VOLUM ,cPictVol)
			aArrayCarga[nPosCarga,CARGA_VALOR ] := Transform(Val(aArrayCarga[nPosCarga,CARGA_VALOR ])+TRBPED->PED_VALOR ,cPictVal)
			aArrayCarga[nPosCarga,CARGA_QTDLIB] := Transform(Val(aArrayCarga[nPosCarga,CARGA_QTDLIB])+TRBPED->PED_QTDLIB,cPictQtd)
		EndIf
	Next

	If SuperGetMV("MV_ALOCPER",.F.,.F.) == "S"
		TRBPED->(DbSetOrder(5))
	Else
		TRBPED->(DbSetOrder(3))
	EndIf

//RestArea(aAreaAnt)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Os200DivSC9³ Autor ³Eduardo Riera         ³ Data ³03.02.2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina quebra da quantidade do SC9.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias com os itens do pedido de venda                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Os200DivSC9(cAliasTrb,aArrayMan,cMarca,nRecSC9,oObjMrk)
Local aArea      := GetArea()
Local aAreaSC5   := SC5->(GetArea())
Local aAreaSC6   := SC6->(GetArea())
Local aAreaSC9   := SC9->(GetArea())
Local aAreaSA1   := SA1->(GetArea())
Local aAreaSA2   := SA2->(GetArea())
Local aAreaSB1   := SB1->(GetArea())
Local aAreaTRB   := (cAliasTRB)->(GetArea())
Local aCopySC9   := {}
Local aCopySDC   := {}
Local nX         := 0
Local nY         := 0
Local nQtdNew    := 0
Local nDif       := 0
Local nOpcA      := 0
Local nRetPE     := 0
Local nPesoProd  := 0
Local nPesoNew   := 0
Local nVolNew    := 0
Local nBaixa     := 0
Local nQuant     := 0
Local cPedido    := ""
Local cItem      := ""
Local cCarga     := ""
Local cOMSFilial := ""
Local cSequen    := ""
Local cSeqNew    := ""
Local cProduto   := ""
Local cProdDesc  := ""
Local cBlWMS     := ""
Local cCpoPeso   := IIf(SuperGetMV("MV_PESOCAR") == "L","B1_PESO","B1_PESBRU")
Local cAliasSDC  := Nil
Local lSC9       := .F.
Local oDlg
Local lOMS200DIV := ExistBlock("OMS200DIV")
Local lOM200SC9  := ExistBlock("OM200SC9")
Local lProcessa  := .T.
Local lEstLib    := SuperGetMV("MV_OMSESTP",.F.,.T.) // Indica se estorna liberacao do pedido de vendas de uma carga ao dividir um item. Onde .T. (default) efetua o estorno.
Local lRet       := .T.
Local nNewRecno  := 0

Default cAliasTRB := "SC9"
Default cMarca    := ""
Default nRecSC9   := 0

	//------------------------------
	// Pesquisa o registro no SC9
	//------------------------------
	lSC9 := cAliasTRB=="SC9"
	If lSC9 .Or. (cAliasTRB)->(FieldPos("PED_CODPRO"))>0
		If lSC9
			If nRecSC9 > 0
				SC9->(MsGoto(nRecSC9))
			EndIf
			cPedido    := SC9->C9_PEDIDO
			cItem      := SC9->C9_ITEM
			cOMSFilial := SC9->C9_FILIAL
			cSequen    := SC9->C9_SEQUEN
			cProduto   := SC9->C9_PRODUTO
			cBlWMS     := SC9->C9_BLWMS
		Else
			cPedido    := (cAliasTRB)->PED_PEDIDO
			cItem      := (cAliasTRB)->PED_ITEM
			cCarga     := (cAliasTRB)->PED_CARGA
			cOMSFilial := (cAliasTRB)->PED_FILORI
			cSequen    := (cAliasTRB)->PED_SEQLIB
			cProduto   := (cAliasTRB)->PED_CODPRO
		EndIf
		
		SC9->(DbSetOrder(1))
		If  SC9->(MsSeek(OsFilial("SC9",cOMSFilial)+cPedido+cItem+cSequen+cProduto) .And. SoftLock("SC9"))
		
			SB1->(DbSetOrder(1))
			SB1->(MsSeek(xFilial("SB1") + SC9->C9_PRODUTO))
	
			SC5->(DbSetOrder(1))
			SC5->(MsSeek(OsFilial("SC5",cOMSFilial)+cPedido))
	
			SC6->(DbSetOrder(1))
			SC6->(MsSeek(OsFilial("SC6",cOMSFilial)+cPedido+cItem))
	
			If SC5->C5_TIPO $ "BD"
				SA2->(DbSetOrder(1))
				SA2->(MsSeek(OsFilial("SA2",cOMSFilial)+SC5->C5_CLIENTE+SC5->C5_LOJACLI))
			Else
				SA1->(DbSetOrder(1))
				SA1->(MsSeek(OsFilial("SA1",cOMSFilial)+SC5->C5_CLIENTE+SC5->C5_LOJACLI))
			EndIf
	
			If !lSC9
				nQtdNew := SC9->C9_QTDLIB
				nVolNew := (cAliasTRB)->PED_VOLUM
				nPesoNew:= (cAliasTRB)->PED_PESO
			EndIf
	
			// Ponto de Entrada que permite sugerir quantidade para quebra
			If lOMS200DIV
				nRetPE := ExecBlock("OMS200DIV",.F.,.F.)
				If  ValType(nRetPE) == "N"
					nQtdNew := nRetPE
				EndIf
			EndIf
	
			//------------------------------------
			// Montagem da tela para exibicao
			//------------------------------------
			DEFINE MSDIALOG oDlg FROM  158,001 TO 450,600 TITLE STR0211 PIXEL //"Divisão dos itens de pedido de venda liberado"
			@ 005,011 TO 045,295 LABEL "" OF oDlg  PIXEL
			@ 048,144 TO 144,295 LABEL "" OF oDlg  PIXEL
			@ 048,011 TO 087,138 LABEL "" OF oDlg  PIXEL
	
			@ 012,015 SAY RetTitle("C9_PEDIDO")     SIZE 23,7 OF oDlg PIXEL
			@ 012,044 SAY SC9->C9_PEDIDO            SIZE 26,7 OF oDlg PIXEL
			@ 012,149 SAY RetTitle("C9_ITEM")       SIZE 23,7 OF oDlg PIXEL
			@ 012,190 SAY SC9->C9_ITEM              SIZE 26,7 OF oDlg PIXEL
			//--
			@ 023,015 SAY RetTitle("C5_CLIENTE")    SIZE 23,7 OF oDlg PIXEL
			@ 023,044 SAY IIf(SC5->C5_TIPO$"BD",Substr(SA2->A2_NOME,1,35),Substr(SA1->A1_NOME,1,35))    SIZE 114,7 OF oDlg PIXEL
			//--
			cProdDesc := Substr(AllTrim(SB1->B1_COD)+" - "+SB1->B1_DESC,1,60)
			@ 034,015 SAY RetTitle("C6_PRODUTO")    SIZE 25,7 OF oDlg PIXEL
			@ 034,044 SAY cProdDesc                 SIZE 90,7 OF oDlg PIXEL
			@ 034,149 SAY RetTitle("C6_LOCAL")      SIZE 27,7 OF oDlg PIXEL
			@ 034,190 SAY SC9->C9_LOCAL             SIZE 15,7 OF oDlg PIXEL
			//--
			@ 056,016 SAY RetTitle("C6_LOTECTL")    SIZE 38,7 OF oDlg PIXEL
			@ 056,072 SAY SC9->C9_LOTECTL           SIZE 27,7 OF oDlg PIXEL
			//--
			@ 067,016 SAY RetTitle("C6_NUMLOTE")    SIZE 37,7 OF oDlg PIXEL
			@ 067,072 SAY SC9->C9_NUMLOTE           SIZE 23,7 OF oDlg PIXEL
			//--
			@ 056,151 SAY RetTitle("C9_QTDLIB")     SIZE 53,7 OF oDlg PIXEL
			@ 056,203 GET oGet3 VAR SC9->C9_QTDLIB  PICTURE PesqPictQt("C6_QTDVEN",14) SIZE 53,7 OF oDlg PIXEL
			oGet3:lReadOnly := .T.
			@ 067,151 SAY OemtoAnsi(STR0252)        SIZE 46,7 OF oDlg PIXEL //"Qtd.p/Quebra"
			@ 067,203 MSGET nQtdNew                 PICTURE PesqPictQt("C9_QTDLIB",14) Valid nQtdNew > 0 .And. nQtdNew < SC9->C9_QTDLIB .And. Os200VlDiv(nQtdNew,@nPesoNew,@nVolNew)SIZE 53,7 OF oDlg PIXEL
			@ 078,151 SAY OemtoAnsi(STR0034)        SIZE 53,7 OF oDlg PIXEL //"Volume"
			@ 078,203 MSGET oGet1 VAR nVolNew       PICTURE "99999999."+Replicate("9",TamSx3("DAK_CAPVOL")[2]) SIZE 53,7 OF oDlg PIXEL
			oGet1:lReadOnly := .T.
			@ 089,151 SAY OemtoAnsi(STR0033)        SIZE 53,7 OF oDlg PIXEL //"Peso"
			@ 089,203 MSGET oGet2 VAR nPesoNew      PICTURE "99999999."+Replicate("9",TamSx3("DAK_PESO")[2])   SIZE 53,7 OF oDlg PIXEL
			oGet2:lReadOnly := .T.
			DEFINE SBUTTON FROM 128,230 TYPE 1 ACTION (If(nQtdNew>0,Eval({||nOpca := 1,oDlg:End()}),Eval({||nOpca := 2,oDlg:End()}))) ENABLE OF oDlg
			DEFINE SBUTTON FROM 128,263 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
	
			ACTIVATE MSDIALOG oDlg CENTERED
			//---------------------------------------------------------------
			// Processamento da divisao do item de pedido de venda liberado
			//---------------------------------------------------------------
			If nOpcA == 1 .And. nQtdNew <> SC9->C9_QTDLIB
				//Validação para verificar se os serviços no WMS já estão em andamento
				lProcessa := WmsAvalDAK(/*cCarga*/,/*cSeqCar*/,/*cSeqEnt*/,SC9->C9_PEDIDO,SC9->C9_ITEM,SC9->C9_SEQUEN,1,(lEstLib .And. lSC9))
				If lProcessa
					Begin Transaction
						nRecSc9 := SC9->(Recno())
						For nX := 1 To SC9->(FCount())
							Aadd(aCopySC9, SC9->(FieldGet(nX)))
						Next nX
						//-- Inclui uma nova Seq. no SC9 com DIFERENCA
						nDif := SC9->C9_QTDLIB - nQtdNew
						If nQtdNew > 0 .And. Len(aCopySC9) > 0
							//-- registro do SC9 com DIFERENCA da quantidade
							RecLock('SC9',.F.)
								Replace C9_QTDLIB  With nDif
								Replace C9_QTDLIB2 With ConvUM(SC9->C9_PRODUTO, nDif, 0, 2)
							SC9->(MsUnlock())
							If lOM200SC9
								ExecBlock("OM200SC9",.F.,.F.)
							EndIf
							//-- Verifica a Sequencia de Liberacao do SC9
							cQrSC9 := "MANEXTSC9"
							cQuery := "SELECT MAX(C9_SEQUEN) SEQUEN "
							cQuery += "FROM "+RetSqlName("SC9")+" SC9 "
							cQuery += "WHERE C9_FILIAL='"+xFilial("SC9")+"' AND "
							cQuery += "C9_PEDIDO='"+SC9->C9_PEDIDO+"' AND "
							cQuery += "C9_ITEM  ='"+SC9->C9_ITEM  +"' AND "
							cQuery += "SC9.D_E_L_E_T_=' '"
							cQuery := ChangeQuery(cQuery)
							dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQrSC9,.T.,.T.)
							If (cQrSC9)->(!Eof())
								cSeqNew := (cQrSC9)->SEQUEN
							EndIf
							(cQrSC9)->(dbCloseArea())
							//-- Novo registro do SC9 com nova quantidade e sequencia
							cSeqNew := Soma1(cSeqNew,Len(SC9->C9_SEQUEN))
							dbSelectArea("SC9")
							RecLock("SC9", .T.)
							For nX := 1 To Len(aCopySC9)
								FieldPut(nX, aCopySC9[nX])
							Next nX
							Replace C9_SEQUEN  With cSeqNew
							Replace C9_QTDLIB  With nQtdNew
							Replace C9_QTDLIB2 With ConvUM(SC9->C9_PRODUTO, nQtdNew, 0, 2)
							SC9->(MsUnlock())
							
							nNewRecno := SC9->(Recno())
							//-- registro do SDC com DIFERENCA da quantidade empenho
							nQuant := nQtdNew
							// Busca as SDC da sequencia do pedido que será alterada.
							cQuery :=  "SELECT SDC.R_E_C_N_O_ RECNOSDC"
							cQuery +=   " FROM "+RetSqlName("SDC")+" SDC"
							cQuery +=  " WHERE SDC.DC_FILIAL = '"+xFilial("SDC")+"'"
							cQuery +=    " AND SDC.DC_PRODUTO = '"+SC9->C9_PRODUTO+"'"
							cQuery +=    " AND SDC.DC_LOCAL = '"+SC9->C9_LOCAL+"'"
							cQuery +=    " AND SDC.DC_ORIGEM = 'SC6'"
							cQuery +=    " AND SDC.DC_PEDIDO = '"+SC9->C9_PEDIDO+"'"
							cQuery +=    " AND SDC.DC_ITEM = '"+SC9->C9_ITEM+"'"
							cQuery +=    " AND SDC.DC_SEQ = '"+cSequen+"'"
							cQuery +=    " AND SDC.DC_LOTECTL = '"+SC9->C9_LOTECTL+"'"
							cQuery +=    " AND SDC.DC_NUMLOTE = '"+SC9->C9_NUMLOTE+"'"
							cQuery +=    " AND SDC.D_E_L_E_T_ = ' '"
							cQuery +=   " ORDER BY SDC.DC_QUANT DESC"
							cQuery := ChangeQuery(cQuery)
							cAliasSDC := GetNextAlias()
							dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSDC,.T.,.T.)
							Do While (cAliasSDC)->(!Eof()) .And. nQuant > 0
								aCopySDC := {}
								SDC->(dbGoTo((cAliasSDC)->RECNOSDC))
								For nX := 1 To SDC->(FCount())
									Aadd(aCopySDC, SDC->(FieldGet(nX)))
								Next nX
								// Ajusta empenho
								If QtdComp(SDC->DC_QUANT) <= QtdComp(nQuant)
									RecLock("SDC", .F.)
									Replace DC_SEQ     With cSeqNew
									SDC->(MsUnlock())
									nQuant -= SDC->DC_QUANT
								Else
									nBaixa := SDC->DC_QUANT - nQuant
									// Ajusta empenho da sequencia origem
									RecLock("SDC", .F.)
									Replace DC_QUANT   With nBaixa
									Replace DC_QTSEGUM With ConvUM(SDC->DC_PRODUTO, nBaixa, 0, 2)
									SDC->(MsUnlock())
									// Gera empenho para nova sequencia
									dbSelectArea("SDC")
									RecLock("SDC", .T.)
									For nX := 1 To Len(aCopySDC)
										FieldPut(nX, aCopySDC[nX])
									Next nX
									Replace DC_SEQ     With cSeqNew
									Replace DC_QUANT   With nQuant
									Replace DC_QTSEGUM With ConvUM(SDC->DC_PRODUTO, nQuant, 0, 2)
									SDC->(MsUnlock())
									nQuant -= SDC->DC_QUANT
								EndIf
								(cAliasSDC)->(dbSkip())
							EndDo
							(cAliasSDC)->(dbCloseArea())
						EndIf
						If lRet
							If lSC9
								If nQtdNew > 0
									// Estorna a nova liberacao de pedido de venda.
									Os200TrbSC9(,SC9->(Recno()))
									oObjMrk:Refresh()
									Os200EstSC9()
								EndIf
							Else
								//-----------------------------------------------------------
								// Atualiza o arquivo temporario com os novos itens criados
								//-----------------------------------------------------------
								aCopySC9 := {}
								DbSelectArea(cAliasTRB)
								For nX := 1 To FCount()
									AAdd(aCopySC9,FieldGet(nX))
								Next nX
								
								For nX := 1 To 2
									If nX == 1
										SC9->(dbGoTo(nRecSc9))
										RecLock(cAliasTRB,.F.)
									Else
										SC9->(dbGoTo(nNewRecno))
										RecLock(cAliasTRB,.T.)
										For nY := 1 To FCount()
											FieldPut(nY,aCopySC9[nY])
										Next nY
									EndIf
									
									(cAliasTRB)->PED_SEQLIB := SC9->C9_SEQUEN
									If  (cAliasTRB)->(FieldPos("PED_QTDLIB"))>0
										(cAliasTRB)->PED_QTDLIB := SC9->C9_QTDLIB
									EndIf
									// Calculo peso do item do pedido
									nPesoProd := OsPesoProd(SC9->C9_PRODUTO)
									
									(cAliasTRB)->PED_PESO  := (nPesoProd * SC9->C9_QTDLIB)
									(cAliasTRB)->PED_VALOR := A410Arred(( SC9->C9_QTDLIB * SC9->C9_PRCVEN ),"DAK_VALOR")
									(cAliasTRB)->PED_VOLUM := OsPrCapArm(SC9->C9_PRODUTO,SC9->C9_FILIAL) * SC9->C9_QTDLIB
									(cAliasTRB)->(MsUnlock())
								Next nX
							EndIf
							If Type("aArrayMan") <> "U"
								aSize(aArrayMan,0)
							EndIf
						EndIf
						If !lRet
							Disarmtransaction()
						EndIf
					End Transaction
					// após gravação da divisão do item do pedido de vendas da carga.
					If lRet .And. lSC9 .And. ExistBlock("OM200DV9")
						ExecBlock("OM200DV9",.F.,.F.,{nRecSC9,nQtdNew})
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	RestArea( aAreaTRB )
	RestArea( aAreaSB1 )
	RestArea( aAreaSC9 )
	RestArea( aAreaSC6 )
	RestArea( aAreaSC5 )
	RestArea( aAreaSA2 )
	RestArea( aAreaSA1 )
	RestArea( aArea    )

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Os200VlDiv³ Autor ³Eduardo Riera          ³ Data ³03.02.2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da quantidade informada na rotina OS200DivSC9       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Quantidade Informada                                   ³±±
±±³          ³ExpN2: Peso do item                                           ³±±
±±³          ³ExpN3: Volume do item                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Os200VlDiv(nQtdNew,nPesoNew,nVolNew)

Local cCpoPeso  := IIf(SuperGetMV("MV_PESOCAR") == "L","B1_PESO","B1_PESBRU")
Local lOM200DIV := ExistBlock("OM200DIV")
Local lRet      := .T.
Local nPesoProd := 0

DbSelectArea("SB1")
SB1->(DbSetOrder(1))
MsSeek(xFilial("SB1")+SC9->C9_PRODUTO)
//-- Calculo peso do item do pedido
nPesoProd := OsPesoProd(SC9->C9_PRODUTO)

nPesoNew := nPesoProd * nQtdNew
nVolNew  := OsPrCapArm(SC9->C9_PRODUTO,SC9->C9_FILIAL) * nQtdNew

//-- Ponto de Entrada para validar a quantidade digitada pelo usuario
If lOM200DIV
	lRetPE := ExecBlock("OM200DIV",.F.,.F.,{nQtdNew})
	lRet   := If(ValType(lRetPE)=="L", lRetPE, lRet)
EndIf

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OS200COrd ³ Autor ³Keber Dias Gomes       ³ Data ³05/06/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Alteracao na ordem dos pedidos de venda.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Coluna do browse                                       ³±±
±±³          ³ExpO2: Objeto browse                                          ³±±
±±³          ³ExpA3: Array de ordem [1]-Coluna [2]-Indice do arquivo        ³±±
±±³          ³ExpC4: Alias do arquivo                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OS200COrd(nCol,oBrw,aHeadOrd,cAlias)
Local nPosOrd := aScan(aHeadOrd,{|x| x[1] == nCol })
Local nx

If nPosOrd > 0
	DbSelectArea(cAlias)
	DbSetOrder(aHeadOrd[nPosOrd][2])
	DbGoTop()

	For nx := 1 to Len(aHeadOrd)
		cRes := If(nCol == aHeadOrd[nx,1],"COLDOWN","COLRIGHT")
		oBrw:SetHeaderImage(aHeadOrd[nx,1],cRes)
	Next
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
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
±±³          ³    1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MenuDef()
Local aSubRotina
Private aRotina := {}

if l200Auto
	  aRotina :=  {;
					  {     OemtoAnsi(STR0060) ,'PesqBrw'      , 0 ,1 ,0 ,.F. },; //"Pesquisar"
					  {     OemtoAnsi(STR0165) ,'Os200Visual'  , 0 ,2 ,0 ,Nil },; //"Visualizar"
					  {     OemtoAnsi(STR0003) ,'Os200Liber'   , 0 ,4 ,0 ,Nil },; //"Liberacao"
					  {     OemtoAnsi(STR0254) ,'MATA456'      , 0 ,4 ,0 ,Nil },; //"Liberacao Cred/Estoque"
					  {     OemtoAnsi(STR0004) ,'OsA200Mont'   , 0 ,3 ,0 ,Nil },; //"Carregamento"
					  {     OemtoAnsi(STR0149) ,'Os200Gant'    , 0 ,4 ,0 ,Nil },; //"Bloqueio"
					  {     OemtoAnsi(STR0007) ,'Os200Leg'     , 0 ,2 ,0 ,.F. }; 
				  } //"Legenda"
Else
	aSubRotina :=   {{  OemtoAnsi(STR0001) ,'OsA200Mont'    , 0 ,3 },; //"Montagem de Carga"
					{   OemtoAnsi(STR0063) ,'OS200Junta'    , 0 ,4 },; //"Agrupa"
					{   OemtoAnsi(STR0005) ,'Os200Manut'    , 0 ,4 },; //"Manutencao"
					{   OemtoAnsi(STR0006) ,'Os200Estor'    , 0 ,4 },; //"Estorno"
					{   OemtoAnsi(STR0012) ,'Os200Assoc'    , 0 ,4 },; //"Associar Veiculo"
					{   OemtoAnsi(STR0120) ,'Os200Blq'      , 0 ,4 } } //"Bloqueio"

	aRotina :=     {{   OemtoAnsi(STR0060) ,'PesqBrw'       , 0 ,1 ,0 ,.F. },; //"Pesquisar"
					{   OemtoAnsi(STR0165) ,'Os200Visual'   , 0 ,2 ,0 ,Nil },; //"Visualizar"
					{   OemtoAnsi(STR0003) ,'Os200Liber'    , 0 ,4 ,0 ,Nil },; //"Liberacao"
					{   OemtoAnsi(STR0254) ,'MATA456'       , 0 ,4 ,0 ,Nil },; //"Liberacao Cred/Estoque"
					{   OemtoAnsi(STR0004) ,aSubRotina      , 0 ,3 ,0 ,Nil },; //"Carregamento"
					{   OemtoAnsi(STR0149) ,'Os200Gant'     , 0 ,4 ,0 ,Nil },; //"Bloqueio"
					{   OemtoAnsi(STR0007) ,'Os200Leg'      , 0 ,2 ,0 ,.F. } } //"Legenda"
Endif

//-- TEMPLATE DCL-EST - Cargas x Compartimentos e Lacres
If SuperGetMv("MV_DCLNEW",.F.,.F.)
	aAdd(aRotina,{STR0276,"DclVaAloc",0,4,NIL}) // "Lacres"
ElseIf HasTemplate("DCLEST")
	aAdd(aRotina,{STR0276,"DCVA04Aloc",0,4,NIL}) // "Lacres"
EndIf

If ExistBlock("OM200MNU")
	ExecBlock("OM200MNU",.F.,.F.)
EndIf

Return( aRotina )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Oms200Rec ³ Autor ³ Marco Bianchi         ³ Data ³27/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao disparada para validar cada registro da tabela      ³±±
±±³          ³ DAI e adicionar recno no array aRecSF2 utilizado na grava- ³±±
±±³          ³ cao da tabela DAI.                                         ³±±
±±³          ³ Se retornar .T. considera o registro.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array com numero dos registros da tabela DAI         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Oms200Rec(aRecno)

AAdd(aRecno,DAI->(RecNo()))

Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Os200EstSC9ºAutor  ³Vicco - N3-DL       º Data ³  09/01/13  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Estorno as liberacoes de pedido de venda.                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Os200EstSC9()
Local cAviso := ""
Local lOk    := .F.
Local lOM200EST := ExistBlock("OM200EST")
Local lEstLib   := SuperGetMV("MV_OMSESTP",.F.,.T.) //Indica se estorna liberacao do pedido de vendas de uma carga ao dividir um item. Onde .T. (default) efetua o estorno.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao permitir a exclusao de todos os itens. Somente algums podem ser estor-³
//³nado devido ao vinculo com o DAI.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TRB")
DbGoTop()
While !Eof()
	If !TRB->(IsMark("TRB_OK",ThisMark(),ThisInv()))
		lOk := .T.
		Exit
	EndIf
	DbSelectArea("TRB")
	DbSkip()
EndDo
If lOk
	If MsgYesNo(OemtoAnsi(STR0253),OemToAnsi(STR0054)) //"Confirma estorno dos itens selecionados? Os Pedidos de Vendas voltarao a ficar sem carga e aptos a serem utilizados em outras cargas."###"ATEN€AO"
		Begin Transaction
			DbSelectArea("TRB")
			DbGoTop()
			While !Eof()
				If TRB->(IsMark("TRB_OK",ThisMark(),ThisInv()))
					lOk  := .T.
					DbSelectArea("SC9")
					MsGoto(TRB->TRB_RECNO)
					If (SC9->C9_BLEST == "10" .And. SC9->C9_BLCRED == "10") .OR. (SC9->C9_BLEST == "ZZ" .And. SC9->C9_BLCRED == "ZZ")
						Help(" ",1,"NFEMITIDA")
						lOk := .F.
					EndIf
					If lOk .And. !IsInCallStack("Os200DivSC9") // Já validou na função anterior
						lOk := WmsAvalDAK(/*cCarga*/,/*cSeqCar*/,/*cSeqEnt*/,SC9->C9_PEDIDO,SC9->C9_ITEM,SC9->C9_SEQUEN,1,lEstLib)
					EndIf
					If lOk
						If lOM200EST
							ExecBlock("OM200EST",.F.,.F.)
						EndIf
						If lEstLib
							//-- Estorna liberacao do pedido de vendas
							a460Estorna()
						Else
							//-- Estornando a ordem de serviço do WMS
							If IntWms(SC9->C9_PRODUTO) .And. !Empty(SC9->C9_SERVIC)  .And. SC5->C5_GERAWMS <> "1"
								WmsUndoPed(SC9->(Recno()))
							EndIf
							//-- 8.Estorno Mont.Carga
							MaAvalSC9("SC9",8)
						EndIf
					EndIf
				EndIf
				DbSelectArea("TRB")
				DbSkip()
			EndDo
		End Transaction
	Else
		lOk := .F.
	EndIf
	If !lOk
		DisarmTransaction()
	EndIf
	Os200TrbSC9()
Else
	cAviso := STR0215 //"Para estornar todos os itens deste pedido, deve-se estornar o item da carga!"
EndIf
If  !Empty(cAviso)
	Aviso( STR0192, cAviso, { STR0194 }, 2 ) // "Atencao !"###"Ok"
EndIf
Return lOk

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Os200TrbSC9ºAutor  ³Vicco - N3-DL       º Data ³  09/01/13  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Criar TRB de Pedidos para uso na MsSelect.                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Os200TrbSC9(aBrowse,nRecMrk)
Local aStruTrb   := {}
Local aTamSX3    := {}
Local cStatement := ""
Local cMark      := ThisMark()
Local nTpVlEnt   := OsVlEntCom()
Local cFilPv     := IIf(nTpVlEnt<>1,aCols[n][nPFilPv],xFilial("SC9"))
Local nPCarga    := aScan(aHeader,{|x| AllTrim(x[2]) == "DAI_COD"   })
Local nPSeqCar   := aScan(aHeader,{|x| AllTrim(x[2]) == "DAI_SEQCAR"})
Local nPPedido   := aScan(aHeader,{|x| AllTrim(x[2]) == "DAI_PEDIDO"})
Local nPFilPv    := aScan(aHeader,{|x| AllTrim(x[2]) == "DAI_FILPV" })

Default nRecMrk := 0

	If Select("TRB") > 0
		TRB->(DbGoTop())
		While TRB->(!Eof())
			Reclock("TRB",.F.)
			TRB->(DbDelete())
			TRB->(MsUnlock())
			TRB->(DbSkip())
		EndDo
	Else
		// Define arquivo de trabalho
										 AAdd(aStruTrb,{"TRB_OK"    ,"C",2         ,0         })
		aTamSX3 := TamSx3("C9_ITEM"   ); AAdd(aStruTrb,{"TRB_ITEM"  ,"C",aTamSX3[1],aTamSX3[2]})
		aTamSX3 := TamSx3("C9_SEQUEN" ); AAdd(aStruTrb,{"TRB_SEQUEN","C",aTamSX3[1],aTamSX3[2]})
		aTamSX3 := TamSx3("C9_PRODUTO"); AAdd(aStruTrb,{"TRB_PRODUT","C",aTamSX3[1],aTamSX3[2]})
		aTamSX3 := TamSx3("C9_QTDLIB" ); AAdd(aStruTrb,{"TRB_QTDLIB","N",aTamSX3[1],aTamSX3[2]})
		aTamSX3 := TamSx3("C9_LOTECTL"); AAdd(aStruTrb,{"TRB_LOTECT","C",aTamSX3[1],aTamSX3[2]})
		aTamSX3 := TamSx3("C9_NUMLOTE"); AAdd(aStruTrb,{"TRB_NUMLOT","C",aTamSX3[1],aTamSX3[2]})
		aTamSX3 := TamSx3("C9_DTVALID"); AAdd(aStruTrb,{"TRB_DTVALI","D",aTamSX3[1],aTamSX3[2]})
										 AAdd(aStruTrb,{"TRB_RECNO" ,"N",17        ,0         })
		// Define Campos
		AAdd(aBrowse,{"TRB_OK"    ,,""                    })
		AAdd(aBrowse,{"TRB_ITEM"  ,,RetTitle("C9_ITEM"   )})
		AAdd(aBrowse,{"TRB_SEQUEN",,RetTitle("C9_SEQUEN" )})
		AAdd(aBrowse,{"TRB_PRODUT",,RetTitle("C9_PRODUTO")})
		AAdd(aBrowse,{"TRB_QTDLIB",,RetTitle("C9_QTDLIB" )})
		AAdd(aBrowse,{"TRB_LOTECT",,RetTitle("C9_LOTECTL")})
		AAdd(aBrowse,{"TRB_NUMLOT",,RetTitle("C9_NUMLOTE")})
		AAdd(aBrowse,{"TRB_DTVALI",,RetTitle("C9_DTVALID")})
		
		__oTmpSC9 := FWTemporaryTable():New( "TRB" )
		__oTmpSC9:SetFields( aStruTrb )
		__oTmpSC9:AddIndex("indice1", {"TRB_ITEM","TRB_SEQUEN","TRB_PRODUT"} )
		__oTmpSC9:Create()
	EndIf

	If Empty(cMark)
		cMark := Space(2)
	EndIf

	// Alimenta a tabela temporária
	cStatement := "INSERT INTO "+__oTmpSC9:GetRealName()+" ("
	cStatement +=       " TRB_OK,"
	cStatement +=       " TRB_ITEM,"
	cStatement +=       " TRB_SEQUEN,"
	cStatement +=       " TRB_PRODUT,"
	cStatement +=       " TRB_QTDLIB,"
	cStatement +=       " TRB_LOTECT,"
	cStatement +=       " TRB_NUMLOT,"
	cStatement +=       " TRB_DTVALI,"
	cStatement +=       " TRB_RECNO)"
	cStatement +=" SELECT CASE WHEN SC9.R_E_C_N_O_ = "+Str(nRecMrk)+" THEN '"+cMark+"' ELSE '  ' END C9_OK,"
	cStatement +=       " SC9.C9_ITEM,"
	cStatement +=       " SC9.C9_SEQUEN,"
	cStatement +=       " SC9.C9_PRODUTO,"
	cStatement +=       " SC9.C9_QTDLIB,"
	cStatement +=       " SC9.C9_LOTECTL,"
	cStatement +=       " SC9.C9_NUMLOTE,"
	cStatement +=       " SC9.C9_DTVALID,"
	cStatement +=       " SC9.R_E_C_N_O_ SC9RECNO"
	cStatement +=  " FROM "+RetSqlName("SC9")+" SC9"
	cStatement += " WHERE SC9.C9_FILIAL  = '"+cFilPv+"'"
	cStatement +=   " AND SC9.C9_CARGA   = '"+aCols[n,nPCarga ]+"'"
	cStatement +=   " AND SC9.C9_SEQCAR  = '"+aCols[n,nPSeqCar]+"'"
	cStatement +=   " AND SC9.C9_PEDIDO  = '"+aCols[n,nPPedido]+"'"
	cStatement +=   " AND SC9.D_E_L_E_T_ = ' '"

	If TcSQLExec(cStatement) < 0
		MSgStop(STR0280 + CRLF + TCSQLError(),OMSA20002) // "Inconsistência ao tentar carregar os itens do pedido na tabela temporária: "
		Return
	EndIf

	TRB->(DbGoTop())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Os200DelSC9³ Autor ³Eduardo Riera         ³ Data ³28.12.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Estorno da liberação do item do pedido de venda vinculado ao³±±
±±³          ³item da carga.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Retornar                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³OMSA200                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Os200DelSC9()
Local aArea      := GetArea()
Local aBrowse    := {}
Local aObjects   := {}
Local aSize      := MsAdvSize( .F. )
Local aPosObj    := {}
Local aInfo      := {}
Local nOpcA      := 0
Local nPCarga    := aScan(aHeader,{|x| AllTrim(x[2]) == "DAI_COD"})
Local nPSeqCar   := aScan(aHeader,{|x| AllTrim(x[2]) == "DAI_SEQCAR"})
Local nPSequen   := aScan(aHeader,{|x| AllTrim(x[2]) == "DAI_SEQUEN"})
Local nPPedido   := aScan(aHeader,{|x| AllTrim(x[2]) == "DAI_PEDIDO"})
Local oDlg
Local oMark

	If nPCarga <> 0 .And. nPSeqCar <> 0 .And. nPSequen <> 0 .And. nPPedido <> 0

		Os200TrbSC9(aBrowse)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Passo parametros para calculo da resolucao da tela                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aObjects := {}
		AAdd( aObjects, { 100, 030, .T., .F. } )
		AAdd( aObjects, { 100, 090, .T., .T. } )
		aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
		aPosObj  := MsObjSize( aInfo, aObjects, .T. )

		DEFINE MSDIALOG oDlg FROM aSize[7], 000 TO aSize[6], aSize[5] TITLE OemToAnsi(STR0214) PIXEL//"Estorno do item do pedido"

		DEFINE SBUTTON FROM aPosObj[1,1]+010,aPosObj[1,4]-105 TYPE 11 ACTION (Os200DivSC9("SC9",,,TRB->TRB_RECNO,oMark:oBrowse),oMark:oBrowse:Refresh()) ENABLE OF oDlg
		DEFINE SBUTTON FROM aPosObj[1,1]+010,aPosObj[1,4]-070 TYPE  3 ACTION (Os200EstSC9(),oMark:oBrowse:Refresh())    ENABLE OF oDlg
		DEFINE SBUTTON FROM aPosObj[1,1]+010,aPosObj[1,4]-035 TYPE  1 ACTION (nOpcA:=2,oDlg:End())                  ENABLE OF oDlg
		@ aPosObj[1,1],aPosObj[1,2] TO aPosObj[1,3],aPosObj[1,4] LABEL "" OF oDlg  PIXEL
		@ aPosObj[1,1]+010,010 SAY RetTitle("C9_CARGA")                         SIZE 46, 7 OF oDlg PIXEL
		@ aPosObj[1,1]+010,072 SAY aCols[n][nPCarga]+"/"+aCols[n][nPSeqCar]    SIZE 53, 7 OF oDlg PIXEL

		@ aPosObj[1,1]+010,120 SAY RetTitle("C9_PEDIDO")    SIZE 46, 7 OF oDlg PIXEL
		@ aPosObj[1,1]+010,160 SAY aCols[n][nPPedido]       SIZE 53, 7 OF oDlg PIXEL

		oMark:=MsSelect():New("TRB","TRB_OK",Nil,aBrowse,.F.,Nil,{aPosObj[2,1]+3,aPosObj[2,2],aPosObj[2,3]-3,aPosObj[2,4]})
		oMark:oBrowse:lCanAllmark := .F.

		ACTIVATE MSDIALOG oDlg

		DelTabTmp("TRB",__oTmpSC9)
	EndIf

RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsA200LOk³ Autor ³ Eduardo Vicente       ³ Data ³29.05.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao da linha de GetDados                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsA200LOk()

Local lRet := .T.
Local nI

If !GDDeleted( n )
	lRet := MaCheckCols( aHeader, aCols, n )

	If lRet
		lRet := GDCheckKey( { 'DAT_CODPAS' }, 4 )
	EndIf

	If lRet .And. aCols[n][Ascan(aHeader,{|x| x[2] == 'DAT_VALPAS'})] == 0
		lRet := .F.
	EndIf

EndIf

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsA200TOk³ Autor ³ Eduardo Vicente       ³ Data ³29.05.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao da GetDados                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsA200TOk()

Local lRet := .T.

lRet := OmsA200LOk()

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsA200Del³ Autor ³ Eduardo Vicente       ³ Data ³30.05.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida a exclusao da linha da GetDados                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsA200Del()

Local lRet := .T.

//Condicao para nao chamar o delOk duas vezes
If nDelItem == 1
	nDelItem := 0
	Return( .F. )
EndIf

nDelItem := 1

If DAK->DAK_FEZNF == '2' //- So altera os valores se nao gerou fatura.
	If aCols[n][Len(aCols[n])] == .F.
		nFrete -= aCols[n][Ascan(aHeader,{|x| x[2] == 'DAT_VALPAS'})]
	Else
		nFrete += aCols[n][Ascan(aHeader,{|x| x[2] == 'DAT_VALPAS'})]
	EndIf
EndIf
oFrete:Refresh()

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsA200Vld³ Autor ³ Eduardo Vicente       ³ Data ³30.05.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Efetua a soma do frete.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsA200Vld()

Local lRet := .T.

If ReadVar() == "M->DAT_VALPAS" .And. aCols[n][Len(aCols[n])] == .F.
	nFrete += ( M->DAT_VALPAS - aCols[n][Ascan(aHeader,{|x| x[2] == 'DAT_VALPAS'})] )
	oFrete:Refresh()
EndIf

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OA200Adto  ³ Autor ³Eduardo Vicente       ³ Data ³26.06.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Adiantamentos de Viagem                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TA240Adto(ExpN1, ExpC2, ExpC3, ExpN4, ExpA5, ExpA6)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Opcao Selecionada                                   ³±±
±±³          ³ExpC1 - Carga                                               ³±±
±±³          ³ExpC2 - Seq.Carga                                           ³±±
±±³          ³ExpC3 - Veiculo                                             ³±±
±±³          ³ExpA1 - ARRAY contendo os campos editaveis                  ³±±
±±³          ³ExpN2 - Qtde de linhas na GETDADOS                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³OMSA200                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OA200Adto(nOpcX,cCarga,cCodVei,nFrete,aHeaderAdt,aColsAdt,cIdent,nAdiant)

Local oDlg,nCntFor
Local nOpc         := 0
Local l200Visual   := .F.
Local aButtons     := {}
Local lAchou       := .F.
//Local lTMSOPdg     := AliasInDic('DEG') .And. SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local aAltCpo      := Nil
Local nQtdLin      := 100 //-- Qtde de linhas na GETDADOS
Local nDespAb      := 0
Local nI           := 0
Local cSeekSDG     := ""
Local nUsado       := 0
Local nPTDesp      := 0
Local nPValCob     := 0

Private oGDados
Private aCols      := {}
Private aHeader    := {}
Private aTela[0][0],aGets[0]

Default cIdent     := ""
Default nAdiant    := 0

If Empty(cCodVei)
	Help('',1,'TMSA24037') //"Informe o Veiculo"
	Return( .F. )
EndIf

//-- Trata o adiantamento quando houver integracao com Operadoras de Frota
/*
If lTMSOPdg .And. !Empty(M->DAK_CODOPE)
	Help('',1,'TMSA24056') //-- "Quando houver integracao com Operadoras de Frota, o Adiantamento deve ser especificado na pasta 'OPERADORAS DE FROTA'"
	Return( .F. )
EndIf
*/

If nOpcx == 3 .Or. nOpcx == 4
	AAdd(aButtons , {'PRECO', { || OMSA200Mrk(nOpcx, cCodVei, @nDespAb) }, STR0228 , STR0229 }) //'Despesas em Aberto'
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader e aCols                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aHeaderAdt) == 0
	DbSelectArea("SX3")
	SX3->(DbSetOrder(1))
	MsSeek("SDG")
	While !Eof() .And. (x3_arquivo == "SDG")
		If X3USO(x3_usado) .And. cNivel >= x3_nivel .And. ;
			AllTrim(x3_campo)$'DG_CODDES.DG_DESCRI.DG_TOTAL.DG_VALCOB.DG_VALBAI.DG_SALDO.DG_DATVENC.DG_NUMSEQ.DG_TIPDES.DG_BANCO.DG_AGENCIA.DG_NUMCON.DG_NUMCHEQ'
			nUsado += 1
			AAdd(aHeader,{ TRIM(x3titulo()), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			x3_usado, x3_tipo, x3_arquivo,x3_context } )
		EndIf
		DbSkip()
	EndDo

	SDG->(DbSetOrder(8))
	If SDG->(MsSeek(cSeekSDG := xFilial("SDG")+'2'+cIdent+cCodVei))
		While SDG->(!EOF()) .And. SDG->(DG_FILIAL+DG_TIPUSO+DG_IDENT+DG_CODVEI) == cSeekSDG
			AAdd(aCols,Array(nUsado+1))
			For nI := 1 To nUsado
				If ( aHeader[nI][10] != "V" )
					aCols[Len(aCols),nI] := SDG->(FieldGet(SDG->(FieldPos(aHeader[nI,2]))))
				Else
					aCols[Len(aCols),nI] := CriaVar(aHeader[nI,2])
				EndIf
			Next nI
			aCols[Len(aCols),nUsado+1] := .F.
			SDG->(DbSkip())
		EndDo
	Else
		AAdd(aCols,Array(Len(aHeader)+1))
		For nCntFor := 1 To Len(aHeader)
			aCols[1,nCntFor] := CriaVar(aHeader[nCntFor,2])
		Next
		aCols[1,Len(aHeader)+1] := .F.
	EndIf
Else
	aHeader := aClone(aHeaderAdt)
	aCols   := aClone(aColsAdt)
EndIf

DEFINE MSDIALOG oDlg FROM 94 ,104 TO 330,650 TITLE STR0230 OF oMainWnd PIXEL //"Adiantamentos"

	oGDados := MSGetDados():New(30,2,118,271,nOpcX,'AdtoLinOk()','AlwaysTrue', ,.T.,aAltCpo,,,nQtdLin,,,,If(l200Visual,"AlwaysFalse",Nil))

	@ 18,3   SAY STR0234 OF oDlg PIXEL SIZE 60,10 //"Carga : "
	@ 18,20  SAY cCarga  OF oDlg PIXEL SIZE 60,10
	@ 18,69  SAY STR0227 OF oDlg PIXEL SIZE 60,10 //"Veiculo : "
	@ 18,91  SAY cCodVei OF oDlg PIXEL SIZE 60,10
	@ 18,145 SAY STR0235 OF oDlg PIXEL SIZE 60,10 //"Desp.Ab.: "
	@ 18,181 SAY nDespAb OF oDlg Picture "@E 999,999.99" PIXEL SIZE 60,10

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {||Iif( AdtoTudOk(IIf(l200Visual,2,3)),(nOpc:=1,oDlg:End()),(nOpc:=0))},{||oDlg:End()},, aButtons )

If nOpc == 1
	aHeaderAdt  := aClone(aHeader)
	aColsAdt    := aClone(aCols)
	nPTDesp     := Ascan( aHeaderAdt, { |x| AllTrim(x[2]) == "DG_TIPDES" } )
	nPValCob    := Ascan( aHeaderAdt, { |x| AllTrim(x[2]) == "DG_VALCOB" } )
	nAdiant     := 0
	aEval(aColsAdt,{|x| If(x[nPTDesp]=="1",nAdiant += x[nPValCob],)})
EndIf

Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AdtoLinOk  ³ Autor ³Eduardo Vicente       ³ Data ³26/06/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Validacao da Linha da GetDados de Adiantamentos             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AdtoLinOk()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³OMSA200                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AdtoLinOk()

Local lRet     := .T.
Local nPosBco  := Ascan(aHeader, { |x| AllTrim(x[2]) == 'DG_BANCO'} )
Local nPosAg   := Ascan(aHeader, { |x| AllTrim(x[2]) == 'DG_AGENCIA'} )
Local nPosCC   := Ascan(aHeader, { |x| AllTrim(x[2]) == 'DG_NUMCON'} )
Local nPosDesp := Ascan(aHeader, { |x| AllTrim(x[2]) == 'DG_CODDES'} )
Local nX       := 0

If !GdDeleted(n)
	If !MaCheckCols(aHeader,aCols,n)
		Return( .F. )
	EndIf

	DT7->(DbSetOrder(1))
	If DT7->(MsSeek(xFilial('DT7')+GdFieldGet('DG_CODDES',n) ))
		//-- Se no cadastro da despesa o campo 'Movimento bancario' tiver conteudo igual a 'Sim'
		If DT7->DT7_MOVBCO == '1'
			If Empty(GdFieldGet('DG_BANCO',n)) .Or. Empty(GdFieldGet('DG_AGENCIA',n)) .Or. ;
				Empty(GdFieldGet('DG_NUMCON',n))
				Help('',1,'TMSA24035') //-- Informe o Banco / Agencia / No. da Conta ...
				GdFieldPut( 'DG_BANCO'   ,'   '        ,n )
				GdFieldPut( 'DG_AGENCIA' ,'     '      ,n )
				GdFieldPut( 'DG_NUMCON'  ,'          ' ,n )
				oGDados:oBrowse:Refresh(.T.)
				Return( .F. )
			EndIf
			//-- Copia os dados bancarios da despesa posicionada, para as outras despesas
			//-- informadas no aCols que tenham movimento bancario
			For nX := 1 To Len(aCols)
				If nX <> n  .And. DT7->(MsSeek(xFilial('DT7')+aCols[nX][nPosDesp] )) .And. DT7->DT7_MOVBCO == '1'
					GdFieldPut( 'DG_BANCO'  ,aCols[n][nPosBco] ,nX )
					GdFieldPut( 'DG_AGENCIA',aCols[n][nPosAg]  ,nX )
					GdFieldPut( 'DG_NUMCON' ,aCols[n][nPosCC]  ,nX )
				EndIf
			Next
			oGDados:oBrowse:Refresh(.T.)
		Else
			If  !Empty(GdFieldGet('DG_BANCO',n)) .Or. !Empty(GdFieldGet('DG_AGENCIA',n)) .Or. ;
				!Empty(GdFieldGet('DG_NUMCON',n))
				Help('',1,'TMSA24042') //-- Foi informado Banco, Conta ou Agencia para
				Return( .F. )          //   uma despesa que nao tem movimentacao bancaria.
			EndIf                       //    Retire essas informacoes !!!
		EndIf
	EndIf

	If Empty(GdFieldGet('DG_TOTAL',n)) .Or. Empty(GdFieldGet('DG_VALCOB',n)) .Or. ;
		Empty(GdFieldGet('DG_VALBAI',n))
		Help('',1,'TMSA24007', , STR0231 + AllTrim(Str(n)), 3, 1 ) //"Existem campos com valores zerados" ### "Linha :"
		Return( .F. )
	EndIf
EndIf

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AdtoTudOk  ³ Autor ³Eduardo Vicente       ³ Data ³26/06/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Validacao da Tela da GetDados de Adiantamentos              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AdtoTudOk(ExpN1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Opcao Selecionada                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³OMSA200                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AdtoTudOk(nOpcx)

Static lOMA200Adt := ExistBlock('OMA200ADT')
Local lRet        := .T.
Local nX          := 0
Local nTotal      := 0
Local lGerAdf     := GetMV("MV_GERADF",,.F.)  // Gera Titulo de Adiantamento de Frete com valor superior ao Valor do Frete+Pedagio

lRet := IIf(nOpcx==3, AdtoLinOk(), .T.)

//-- Analisa se ha itens duplicados na GetDados.
If lRet
	For nX:=1 To Len(aCols)
		If !GDDeleted(nX)
			If Empty(GdFieldGet('DG_TOTAL',nX)) .Or. Empty(GdFieldGet('DG_VALCOB',nX)) .Or. ;
				Empty(GdFieldGet('DG_VALBAI',nX))
				Help('',1,'TMSA24007', , STR0231 + AllTrim(Str(nX)), 3, 1 ) //"Existem campos com valores zerados" ### "Linha :"
				Return( .F. )
			EndIf
			nTotal  += GdFieldGet('DG_VALBAI', nX)
		EndIf
	Next
EndIf

//-- Verifica se o valor cobrado e maior que valor do adiantamento.
If !lGerADF .And. !Empty(nFrete) .And. nTotal > nFrete
	Help("",1,"TMSA24038") //"O total dos adiantamentos nao podera ser maior o valor do frete"
	Return( .F. )
EndIf

//-- Ponto de Entrada apos confirmar os Adiantamentos
If lRet .And. lOMA200Adt
	lRet := ExecBlock("OMA200ADT",.F.,.F.,{nOpcx,nTotal,nFrete})
	If  ValType(lRet) <> "L"
		lRet := .T.
	EndIf
EndIf

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OMSA200Mrk ³ Autor ³ Eduardo Vicente    ³ Data ³ 26/06/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³MarkBrowse para mostrar os custos em aberto do veiculo posi ³±±
±±³          ³cionado.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³OMSA200Mrk(ExpN1,ExpC1)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Opcao Selecionada                                   ³±±
±±³          ³ExpC1 - Codigo do Veiculo                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³OMSA200                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OMSA200Mrk(nOpcx, cCodVei, nDespAb)

Local nOpc      := 0
Local nCntFor   := 0
Local cArqTrab  := CriaTrab( Nil, .F. )
Local aStru     := {}
Local aCampos   := {}
Local lInvert   :=.F.
Local aAreaSDG  := SDG->(GetArea())
Local oDlg

Private cMark, oMark

//-- Antes de mostrar a MarkBrowse(), valida os dados da linha posicionada
If !GdDeleted(n) .And. !Empty(GdFieldGet('DG_CODDES',n)) .And. !AdtoLinOk()
	Return( .F. )
EndIf

//-- Aguarde...
CursorWait()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos Campos da MarkBrowse                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampos := {    {"MARK"   ,"O200Marca", "Ok"},;
				{"DOC"    ,"O200Marca", AllTrim(FWX3Titulo('DG_DOC'    )), X3Picture('DG_DOC'    ) },;
				{"CODDES" ,"O200Marca", AllTrim(FWX3Titulo('DG_CODDES' )), X3Picture('DG_CODDES' ) },;
				{"DESCRI" ,"O200Marca", AllTrim(FWX3Titulo('DG_DESCRI' )), X3Picture('DG_DESCRI' ) },;
				{"TOTAL"  ,"O200Marca", AllTrim(FWX3Titulo('DG_TOTAL'  )), X3Picture('DG_TOTAL'  ) },;
				{"VALCOB" ,"O200Marca", AllTrim(FWX3Titulo('DG_VALCOB' )), X3Picture('DG_VALCOB' ) },;
				{"SALDO"  ,"O200Marca", AllTrim(FWX3Titulo('DG_SALDO'  )), X3Picture('DG_SALDO'  ) },;
				{"VENCTO" ,"O200Marca", AllTrim(FWX3Titulo('DG_DATVENC')), X3Picture('DG_DATVENC') },;
				{"NUMSEQ" ,"O200Marca", AllTrim(FWX3Titulo('DG_NUMSEQ' )), X3Picture('DG_NUMSEQ' ) } }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da estrutura do arquivo de Trabalho                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aStru ,{ "MARK"    ,"C" ,2                    ,0 } )
AAdd( aStru ,{ "DOC"     ,"C" ,Len(SDG->DG_DOC)    ,0 } )
AAdd( aStru ,{ "CODDES"  ,"C" ,Len(SDG->DG_CODDES) ,0 } )
AAdd( aStru ,{ "DESCRI"  ,"C" ,30                   ,0 } )
AAdd( aStru ,{ "TOTAL"   ,"N" ,14                   ,2 } )
AAdd( aStru ,{ "VALCOB"  ,"N" ,14                   ,2 } )
AAdd( aStru ,{ "SALDO"   ,"N" ,14                   ,2 } )
AAdd( aStru ,{ "VENCTO"  ,"D" ,8                    ,0 } )
AAdd( aStru ,{ "NUMSEQ"  ,"C" ,Len(SDG->DG_NUMSEQ)  ,0 } )

DbCreate(cArqTrab,aStru,__cRdd)
dbUseArea( .T.,__cRdd, cArqTrab, "TRB" )

//-- So' considerar os custos do veiculo com status 'Em Aberto' / 'Baixa Parcial'
SDG->(DbSetOrder(6))
SDG->(MsSeek(xFilial('SDG')+cCodVei+StrZero(1,Len(SDG->DG_STATUS)) ,.T.))
While !SDG->(Eof()) .And. SDG->DG_CODVEI == cCodVei .And. SDG->DG_STATUS <= StrZero(2,Len(SDG->DG_STATUS))
	//-- Verifica se a Despesa ja' foi selecionada; Se ja' tiver sido, nao mostra-la novamente
	//-- na MarkBrowse()
	If (Ascan(aCols, { |x| x[GdFieldPos('DG_NUMSEQ')]==SDG->DG_NUMSEQ} )) == 0
		DbSelectArea("TRB")
		RecLock("TRB",.T.)
		Replace MARK   With cMark
		Replace DOC    With SDG->DG_DOC
		Replace CODDES With SDG->DG_CODDES
		Replace DESCRI With Posicione('DT7',1,xFilial('DT7')+SDG->DG_CODDES,"DT7_DESCRI")
		Replace TOTAL  With SDG->DG_TOTAL
		Replace VALCOB With SDG->DG_VALCOB
		Replace SALDO  With SDG->DG_SALDO
		Replace VENCTO With SDG->DG_DATVENC
		Replace NUMSEQ With SDG->DG_NUMSEQ
	EndIf
	SDG->(DbSkip())
EndDo

DbSelectArea("TRB")
DbGoTop()

//-- Desliga Aguarde...
CursorArrow()

If TRB->(!Eof())
	DEFINE MSDIALOG oDlg TITLE STR0226 From 2,0 To 24,75 OF oMainWnd //"Despesas em Aberto"

		@ 017,005 SAY STR0227 SIZE 100,15 COLOR CLR_HBLUE PIXEL //"Veiculo :"
		@ 017,030 SAY cCodVei SIZE 200,15 PIXEL

		oMark := MsSelect():New("TRB","MARK",,aCampos,@lInvert,@cMark,{30,02,160,295})

		oMark:oBrowse:lHasMark    := .T.
		oMark:oBrowse:lCanAllMark := .T.

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||IIF(Obrigatorio(aGets,aTela),(nOpc:=1,oDlg:End()),(nOpc:=0))},{||oDlg:End()} ) CENTERED

	If nOpc == 1
		n:= Len(aCols) //-- Ultima linha do aCols
		DbSelectArea( "TRB" )
		DbGoTop()
		//-- Carrega a GetDados de Adiantamento com as Depesas Selecionadas
		Do While !TRB->(Eof())
			If  !TRB->( IsMark( 'MARK', ThisMark(), ThisInv() ) ) .Or. TRB->( Eof() )
				TRB->(DbSkip())
				Loop
			EndIf

			//-- Se a ultima linha do aCols estiver preenchida ou deletada, adiciona uma linha em branco
			If !Empty(GdFieldGet('DG_CODDES',n)) .Or. GdDeleted(n)
				n++
				AAdd(aCols,Array(Len(aHeader)+1))
				For nCntFor := 1 To Len(aHeader)
					aCols[Len(aCols),nCntFor] := CriaVar(aHeader[nCntFor,2])
				Next
				aCols[Len(aCols),Len(aHeader)+1] := .F.
			EndIf
			GdFieldPut('DG_CODDES' , TRB->CODDES , n)
			GdFieldPut('DG_DESCRI' , TRB->DESCRI , n)
			GdFieldPut('DG_TOTAL'  , TRB->TOTAL  , n)
			GdFieldPut('DG_VALCOB' , TRB->VALCOB , n)
			GdFieldPut('DG_SALDO'  , TRB->SALDO  , n)
			GdFieldPut('DG_DATVENC', TRB->VENCTO , n)
			GdFieldPut('DG_NUMSEQ' , TRB->NUMSEQ , n)
			GdFieldPut('DG_VALBAI' , TRB->SALDO  , n)
			GdFieldPut('DG_TIPDES' , StrZero(2,Len(SDG->DG_STATUS)) , n)    //-- Despesa Selecionada

			nDespAb += TRB->TOTAL
			TRB->(DbSkip())
		EndDo
		oGDados:oBrowse:nAt := n
		oGDados:oBrowse:Refresh(.T.)
	EndIf
Else
	Help("",1,"TMSA24040") //"Nao existem despesas em aberto para serem selecionadas"
EndIf

DbSelectArea('TRB')
DbCloseArea()

TCDelFile(cArqTrab)

RestArea( aAreaSDG )

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OMS200VerBaºAutor ³Fabricio Bernardo   º Data ³  12/15/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação de campo para zerar campos DG_AGENCIA e          º±±
±±º          ³ DG_NUMCON caso DG_BANCO esteja em branco.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OMS200VerBa()

If !(ExistCpo('SA6'))
		GDFIELDPUT('DG_BANCO','   ', n)
	If Empty(GdFieldGet('DG_BANCO',n))
		GDFIELDPUT('DG_BANCO'   ,'   '        , n)
		GDFIELDPUT('DG_AGENCIA' ,'     '      , n)
		GDFIELDPUT('DG_NUMCON'  ,'          ' , n)
		oGDados:oBrowse:Refresh(.T.)
		Return( .F. )
	EndIf
EndIf

Return( .T. )

//-------------------------------------
/*  Modelo de Dados
@author     Jefferson Tomaz
@version    P10 R1.4
@build      7.00.101202A
@since      06/04/2011
@return         oModel Objeto do Modelo*/
//-------------------------------------
Static Function ModelDef()

Local oModel   := Nil
Local oStruDAK := FwFormStruct(1,"DAK")
Local oStruDAI := FwFormStruct(1,"DAI")
Local lIntGFE  := SuperGetMv("MV_INTGFE",,.F.)
Local aAux     := {}

If lIntGFE

	oStruDAK:AddField( ;                      // Ord. Tipo Desc.
	"Cod.Tp.Op."                     , ;      // [01]  C   Titulo do campo
	"Cod.Tp.Op."                     , ;      // [02]  C   ToolTip do campo
	"DAK_CDTPOP"                     , ;      // [03]  C   Id do Field
	'C'                              , ;      // [04]  C   Tipo do campo
	10                               , ;      // [05]  N   Tamanho do campo
	0                                , ;      // [06]  N   Decimal do campo
	NIL                              , ;      // [07]  B   Code-block de validação do campo
	NIL                              , ;      // [08]  B   Code-block de validação When do campo
	NIL                              , ;      // [09]  A   Lista de valores permitido do campo
	NIL                              , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório
	FwBuildFeature( STRUCT_FEATURE_INIPAD,'SuperGetMv("MV_CDTPOP",.F.,"")' ), ;   // [11]  B   Code-block de inicializacao do campo
	NIL                              , ;      // [12]  L   Indica se trata-se de um campo chave
	NIL                              , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update.
	.T.                              )        // [14]  L   Indica se o campo é virtual

	oStruDAK:AddField( ;                      // Ord. Tipo Desc.
	"CGC Transp"                     , ;      // [01]  C   Titulo do campo
	"CGC Transp"                     , ;      // [02]  C   ToolTip do campo
	"DAK_CGCTRA"                     , ;      // [03]  C   Id do Field
	'C'                              , ;      // [04]  C   Tipo do campo
	14                               , ;      // [05]  N   Tamanho do campo
	0                                , ;      // [06]  N   Decimal do campo
	NIL                              , ;      // [07]  B   Code-block de validação do campo
	NIL                              , ;      // [08]  B   Code-block de validação When do campo
	NIL                              , ;      // [09]  A   Lista de valores permitido do campo
	NIL                              , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório
	NIL                              , ;      // [11]  B   Code-block de inicializacao do campo
	NIL                              , ;      // [12]  L   Indica se trata-se de um campo chave
	NIL                              , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update.
	NIL                              )        // [14]  L   Indica se o campo é virtual

	oStruDAK:AddField( ;                      // Ord. Tipo Desc.
	"Tipo Veic"                      , ;      // [01]  C   Titulo do campo
	"Tipo Veic"                      , ;      // [02]  C   ToolTip do campo
	"DAK_CDTPVC"                     , ;      // [03]  C   Id do Field
	'C'                              , ;      // [04]  C   Tipo do campo
	2                                , ;      // [05]  N   Tamanho do campo
	0                                , ;      // [06]  N   Decimal do campo
	NIL                              , ;      // [07]  B   Code-block de validação do campo
	NIL                              , ;      // [08]  B   Code-block de validação When do campo
	NIL                              , ;      // [09]  A   Lista de valores permitido do campo
	NIL                              , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório
	FwBuildFeature( STRUCT_FEATURE_INIPAD,'Posicione("DA3",1,xFilial("DA3")+DAK->DAK_CAMINH,"DA3_TIPVEI")'), ;      // [11]  B   Code-block de inicializacao do campo
	NIL                              , ;      // [12]  L   Indica se trata-se de um campo chave
	NIL                              , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update.
	.T.                              )        // [14]  L   Indica se o campo é virtual         +

	oStruDAK:AddField( ;                 // Ord. Tipo Desc.
	"Placa Vei"                     , ;     // [01]  C   Titulo do campo
	"Placa Vei"                     , ;     // [02]  C   ToolTip do campo
	"DAK_PLACA"                 , ;     // [03]  C   Id do Field
	'C'                                     , ;     // [04]  C   Tipo do campo
	TamSX3("DA3_PLACA")[1]  , ;     // [05]  N   Tamanho do campo
	0                                       , ;     // [06]  N   Decimal do campo
	NIL                                 , ;     // [07]  B   Code-block de validação do campo
	NIL                                 , ;     // [08]  B   Code-block de validação When do campo
	NIL                                 , ;     // [09]  A   Lista de valores permitido do campo
	NIL                                 , ;     // [10]  L   Indica se o campo tem preenchimento obrigatório
	FwBuildFeature( STRUCT_FEATURE_INIPAD,'Posicione("DA3",1,xFilial("DA3")+DAK->DAK_CAMINH,"DA3_PLACA")'), ;      // [11]  B   Code-block de inicializacao do campo
	NIL                                 , ;     // [12]  L   Indica se trata-se de um campo chave
	NIL                                 , ;     // [13]  L   Indica se o campo pode receber valor em uma operação de update.
	.T.                              )              // [14]  L   Indica se o campo é virtual         +

	aAux := FwStruTrigger(;
	"DAK_CAMINH", ;                                                      // [01] Id do campo de origem
	"DAK_CDTPVC" , ;                                                   // [02] Id do campo de destino
	'Posicione("DA3",1,xFilial("DA3")+M->DAK_CAMINH,"DA3_TIPVEI")' )

	oStruDAK:AddTrigger( ;
	aAux[1], ;                                                      // [01] Id do campo de origem
	aAux[2], ;                                                      // [02] Id do campo de destino
	aAux[3], ;                                                      // [03] Bloco de codigo de validação da execução do gatilho
	aAux[4] )                                                       // [04] Bloco de codigo de execução do gatilho

	aAux := FwStruTrigger(;
	"DAK_CAMINH", ;                          // [01] Id do campo de origem
	"DAK_PLACA" , ;                          // [02] Id do campo de destino
	'Posicione("DA3",1,xFilial("DA3")+M->DAK_CAMINH,"DA3_PLACA")')

	oStruDAK:AddTrigger( ;
	aAux[1], ;                                       // [01] Id do campo de origem
	aAux[2], ;                                       // [02] Id do campo de destino
	aAux[3], ;                                       // [03] Bloco de codigo de validação da execução do gatilho
	aAux[4] )                                        // [04] Bloco de codigo de execução do gatilho

	oStruDAK:SetProperty( '*', MODEL_FIELD_VALID, FWBuildFeature( STRUCT_FEATURE_VALID, '.T.' ) )
	oStruDAK:SetProperty( '*'         , MODEL_FIELD_WHEN,  NIL )

	oStruDAI:SetProperty( '*'         , MODEL_FIELD_VALID, { || .T. } )
	oStruDAI:SetProperty( '*'         , MODEL_FIELD_WHEN,  NIL )

EndIf

oModel := MpFormModel():New("OMSA200",/*PREVAL*/,/*POSVAL*/,,/*BCANCEL*/)
oModel:AddFields("OMSA200_DAK",,oStruDAK,/*prevalid*/,,/*bCarga*/)
oModel:SetDescription(OemtoAnsi(STR0001)) //"Montagem de carga"
oModel:GetModel("OMSA200_DAK"):SetDescription(OemtoAnsi(STR0001)) //"Montagem de carga"
oModel:SetPrimaryKey({"DAK_COD","DAK_SEQCAR"})

oModel:AddGrid("OMSA200_DAI","OMSA200_DAK",oStruDAI,)
oModel:SetRelation("OMSA200_DAI",{ {"DAI_FILIAL","xFilial('DAI')"}, {"DAI_COD","DAK_COD"}, {"DAI_SEQCAR","DAK_SEQCAR"} },"DAI_FILIAL+DAI_COD+DAI_SEQCAR")

Return oModel
//-----------------------------------------------------
/*/ Valid após a confirmação de inclusão/alteração/exclusão
@author Felipe Machado de Oliveira
@version P11
@since 18/04/2013
/*/
//------------------------------------------------------
Function OMSA200IPG(nOperation,cVeiculo,cMotorista,lCommit,cCarga,cSeqCar,cPedido,cDakTransp,cDAKTpOp,cDAKClFr)
Local lRet      := .T.
Local lIntGFE   := SuperGetMv("MV_INTGFE",.F.,.F.)
Local cIntGFE2  := SuperGetMv("MV_INTGFE2",.F.,"2")
Local cIntCarga := SuperGetMv("MV_GFEI12",.F.,"2")

Default cVeiculo   := ""
Default cMotorista := ""
Default lCommit    := .T.
Default cCarga     := ""
Default cSeqCar    := "01"
Default cPedido    := ""
Default cDakTransp := Criavar("A4_COD",.F.)
Default cDAKTpOp   := ""
Default cDAKClFr   := ""

If lIntGFE .And. cIntGFE2 $ "1" .And. cIntCarga == "1"
	If !InterGWN(nOperation,cVeiculo,cMotorista,lCommit,cCarga,cSeqCar,cPedido,cDakTransp,cDAKTpOp,cDAKClFr)
		lRet := .F.
	EndIf
EndIf

Return lRet
//-----------------------------------------------------
/*/ Integra a tabela DAK(Protheus) com GWN(SIGAGFE) a cada registro novo
@author Felipe Machado de Oliveira
@version P11
@since 18/04/2013
/*/
//------------------------------------------------------
Static Function InterGWN(nOperation,cVeiculo,cMotorista,lCommit,cCarga,cSeqCar,cPedido,cDakTransp,cDAKTpOp,cDAKClFr)
Local aAreaGWN   := GWN->( GetArea() )
Local aAreaGU3   := GU3->( GetArea() )
Local lRet       :=  .T.
Local oModelGWN  := FWLoadModel("GFEA050")
Local nTpOpSetad := 0
Local lPula      := .F.
Local cMsg       := ""
Local cTransp    := ""
Local cCgcTransp := ""
Local lNumProp   := SuperGetMv("MV_EMITMP",.F.,"0") == "1" .And. SuperGetMv("MV_INTGFE2",.F.,"2") == "1"
Local cSeqMV     := ""

dbSelectArea("GWN")
GWN->( dbSetOrder(1) )
GWN->( dbSeek( xFilial("GWN")+IIF(Empty(cCarga),DAK->DAK_COD+DAK->DAK_SEQCAR,cCarga+cSeqCar) ) )
If !GWN->( Eof() ) .And. GWN->GWN_FILIAL == xFilial("GWN");
					 .And. AllTrim(GWN->GWN_NRROM) == AllTrim(IIF(Empty(cCarga),DAK->DAK_COD+DAK->DAK_SEQCAR,cCarga+cSeqCar))

	If nOperation == MODEL_OPERATION_INSERT
		oModelGWN:SetOperation( MODEL_OPERATION_UPDATE )
		nTpOpSetad := MODEL_OPERATION_UPDATE
	Else
		oModelGWN:SetOperation( nOperation )
	EndIf

Else
	If nOperation == MODEL_OPERATION_INSERT
		oModelGWN:SetOperation( MODEL_OPERATION_INSERT )
		nTpOpSetad := MODEL_OPERATION_INSERT
	Else
		If Empty(cCarga)
			lPula := .T.
		Else
			oModelGWN:SetOperation( MODEL_OPERATION_INSERT )
			nTpOpSetad := MODEL_OPERATION_INSERT
		EndIf
	EndIf
EndIf

If !lPula
	oModelGWN:Activate()

	If !oModelGWN:IsActive()
		cMsg := oModelGWN:GetErrorMessage()[6]
		lRet := .F.
	Else
		If nOperation <> MODEL_OPERATION_DELETE
			If nOperation == MODEL_OPERATION_INSERT .Or. ( nTpOpSetad == MODEL_OPERATION_INSERT .And. nOperation == MODEL_OPERATION_UPDATE )
				oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_CDMTR'  , IIF(Empty(cCarga),DAK->DAK_MOTORI,SubStr(cMotorista,1,TamSx3("GWN_CDMTR")[1])) )
				oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_CDTPVC' , Posicione("DA3",1,xFilial("DA3")+IIF(Empty(cCarga),DAK->DAK_CAMINH,cVeiculo),"DA3_TIPVEI") )
				oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_PLACAD' , Posicione("DA3",1,xFilial("DA3")+IIF(Empty(cCarga),DAK->DAK_CAMINH,cVeiculo),"DA3_PLACA") )
				If nTpOpSetad <> MODEL_OPERATION_UPDATE
					oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_FILIAL', IIF(Empty(cCarga),DAK->DAK_FILIAL,xFilial("DAK")) )
					oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_NRROM ', IIF(Empty(cCarga),DAK->DAK_COD+DAK->DAK_SEQCAR,cCarga+cSeqCar) )
					oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_ORI'   , "2" )
				EndIf

				If !Empty(cDakTransp)
					cTransp := cDakTransp
				Else
					If Select("TRBPED")>0
						cTransp := Posicione('SC5',1,xFilial('SC5')+IIF(Empty(cCarga),Posicione("DAI",1,xFilial("DAI")+DAK->DAK_COD+DAK->DAK_SEQCAR,"DAI_PEDIDO"),TRBPED->PED_PEDIDO),'C5_TRANSP')
					Else
						cTransp := Posicione('SC5',1,xFilial('SC5')+IIF(Empty(cCarga),Posicione("DAI",1,xFilial("DAI")+DAK->DAK_COD+DAK->DAK_SEQCAR,"DAI_PEDIDO"),cPedido),'C5_TRANSP')
					EndIf
				EndIf

				If lNumProp
					dbSelectArea("GU3")
					GU3->( dbSetOrder(13) )
					GU3->( dbSeek( xFilial("GU3")+cTransp ) )
					If !GU3->( EOF() ) .And. GU3->GU3_FILIAL == xFilial("GU3");
											.And. GU3->GU3_CDTERP == cTransp

						cCgcTransp := GU3->GU3_CDEMIT
					Else
						cCgcTransp := Posicione('SA4',1,xFilial('SA4')+cTransp,'A4_CGC')

						If !Empty(cCgcTransp)
							GU3->( dbSetOrder(11) )
							GU3->( dbSeek( xFilial("GU3")+cCgcTransp ) )
							While !GU3->( EOF() ) .And. GU3->GU3_FILIAL == xFilial("GU3");
													  .And. GU3->GU3_IDFED == cCgcTransp

								cCgcTransp := GU3->GU3_CDEMIT

								If GU3->GU3_IE == SA4->A4_INSEST .And. GU3->GU3_SIT == "1"
									cCgcTransp := GU3->GU3_CDEMIT
								EndIf

								GU3->( dbSkip() )
							EndDo
						EndIf
					EndIf
				Else
					cCgcTransp := Posicione('SA4',1,xFilial('SA4')+cTransp,'A4_CGC')
				EndIf
				If !Empty(cDAKTpOp)
					oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_CDTPOP' , cDAKTpOp )
				Else
					oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_CDTPOP' , SuperGetMv("MV_CDTPOP",.F.,"") )
				EndIf
				
				If !Empty(cDAKClFr)
					oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_CDCLFR' , cDAKClFr )
				Else
					oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_CDCLFR' , SuperGetMv("MV_CDCLFR",.F.,"") )
				EndIF
				oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_CDTRP'  , cCGCTransp )
				oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_DTIMPL' , IIF(Empty(cCarga),DAK->DAK_DATA,dDatabase) )
				oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_HRIMPL' , SubStr(IIF(Empty(cCarga),DAK->DAK_HORA,Time()),1,5) )
			Else
			   oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_CDMTR'  , cMotorista )
			   If !Empty(cVeiculo)
				  oModelGWN:LoadValue( 'GFEA050_GWN', 'GWN_CDTPVC' , Posicione("DA3",1,xFilial("DA3")+cVeiculo,"DA3_TIPVEI") )
				  oModelGWN:SetValue( 'GFEA050_GWN', 'GWN_PLACAD' , Posicione("DA3",1,xFilial("DA3")+cVeiculo,"DA3_PLACA") )
			   EndIf
			EndIf

		EndIf

		If oModelGWN:VldData()
			If lCommit
				oModelGWN:CommitData()
					// Integração Agroindustria - SIGAAGR                                                    
					If FindFunction("OGX225I") .And. (SuperGetMV("MV_AGRUBS",.F.,.F.))

						//Pegando a resposta do pergunte para passar como parametro.
						Pergunte("OMS200C",.F.)
						cSeqMV := mv_par03
						OGX225I(nOperation,cVeiculo,cMotorista,GWN->GWN_CDTRP,AllTrim(GWN->GWN_NRROM),IIF(Empty(cCarga),DAK->DAK_COD,cCarga),cSeqCar,mv_par02,cSeqMV)

						//Devolvendo a resposta ao pergunte padrão para não impactar em outras funções.
						Pergunte("OMS200",.F.)
					EndIf
			EndIf
		Else
				cMsg := STR0255+CRLF+CRLF+oModelGWN:GetErrorMessage()[6]//"Inconsistência com o Frete Embarcador (SIGAGFE): "##
				lRet := .F.
		EndIf
	EndIf

	oModelGWN:Deactivate()
EndIf

If !lRet
	Help( ,, STR0192,,cMsg, 1, 0 ) //"Atenção"
EndIf

RestArea( aAreaGWN )
RestArea( aAreaGU3 )

Return lRet

//-----------------------------------------------------
/*  
	Funcao Om200TpOper - Informa Tipo de Operação e Classificação de Frete
	@Author Gustavo Krug
	@Version P12
	@Since 03/10/2017
*/
//------------------------------------------------------
Static Function Om200TpOper(aArrayMan, cDAKTpOp, cDAKClFr, aArrayCarga, oCargas)
Local oDlg   := Nil
Local oTpOp  := Nil
Local oClFr  := Nil
Local nCarga := 1

	If Len(aArrayMan) > 0

		DEFINE FONT oBold  NAME "Arial" SIZE 0, -12  BOLD

		DEFINE MSDIALOG oDlg TITLE OemtoAnsi("Tipo Oper/ Class. Frete") FROM C(221),C(250) TO C(370),C(620) PIXEL // "Tipo Oper/ Class. Frete"

		@ C(033),C(006) Say ("Tipo Operação") + ":"    Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold //"Tipo Operação"
		@ C(031),C(045) MsGet oTpOp Var cDAKTpOp Valid ( Empty(cDAKTpOp) .Or. Os200VdOp(cDAKTpOp) ) F3 "GV4" Size C(040),C(009) COLOR CLR_BLACK OF oDlg PIXEL HASBUTTON 
		@ C(043),C(006) Say ("Class. Frete") +  ":"    Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold // Class. Frete
		@ C(045),C(045) MsGet oClFr Var cDAKClFr Valid ( Empty(cDAKClFr) .Or. Os200VdClF(cDAKClFr) ) F3 "GUB" Size C(040),C(009) COLOR CLR_BLACK OF oDlg PIXEL HASBUTTON 

		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {||oDlg:End()}, {|| oDlg:End() })

		nCarga := Len(aArrayCarga)
		aArrayCarga[nCarga,CARGA_TPOP] := cDAKTpOp
		aArrayCarga[nCarga,CARGA_CLFR] := cDAKClFr

	Else
		Help(" ",1,"OMSPEDMARK") //Nao existem pedidos selecionados para a visualizacao
	EndIf

Return

//-----------------------------------------------------
/*  Funcao Os200VdOp - Valida se Tipo de Operação 
	existe na tela de selecao
	@author Gustavo Krug
	@version P12
	@since 03/10/2017
*/
//------------------------------------------------------
Static Function Os200VdOp(cDAKTpOp)
Local aAreaGV4 := GV4->(GetArea())
Local lRet     := .T.

	GV4->(DbSetOrder(1))
	If !GV4->(MsSeek(xFilial("GV4")+cDAKTpOp))
		Help(" ",1,"REGNOIS")//Mensagem de registro nao relacionado
		lRet := .F.
	EndIf

RestArea(aAreaGV4)
Return lRet

//-----------------------------------------------------
/*  Funcao Os200VdClF - Valida se Classificação de
	Frete existe na tela de selecao
	@author Gustavo Krug
	@version P12
	@since 03/10/2017
*/
//------------------------------------------------------
Static Function Os200VdClF(cDAKClFr)
Local aAreaGUB := GUB->(GetArea())
Local lRet     := .T.

	GUB->(DbSetOrder(1))
	If !GUB->(MsSeek(xFilial("GUB")+cDAKClFr))
		Help(" ",1,"REGNOIS")//Mensagem de registro nao relacionado
		lRet := .F.
	EndIf

RestArea(aAreaGUB)
Return lRet

/*/ Funcao OM200TRANS - Informa Transportadora na Carga
@author Rafael Souza
@version P12
@since 27/09/2013
/*/
//------------------------------------------------------

Static Function Om200Trans(aArrayMan,cDakTransp,cNtrans,aArrayCarga,oCargas)

Local oTrans
Local onTrans
Local aButtons := {}
Local nCarga

Private oDlg
Private INCLUI  := .F.  // (na Enchoice) .T. Traz registro para Inclusao / .F. Traz registro para Alteracao/Visualizacao

Default aArrayMan   := {}
Default cDakTransp  := Criavar("A4_COD",.F.)
Default aArrayCarga := {}
Default cNtrans     := ""

If Len(aArrayMan) > 0
	If SA4->(FieldPos("A4_MSBLQL"))>0
		If !Empty(cDakTransp)
			SA4->(DbSetOrder(1))
			If SA4->(MsSeek(xFilial("SA4")+cDakTransp))
				If SA4->A4_MSBLQL <> '1'
					cNtrans := SA4->A4_NREDUZ
				Else
					Help(" ",1,"OMS200TPBL")//Transportadora Bloqueada.
					lRet := .F.
				EndIf
			EndIf
		EndIf
	Else
		If !Empty(cDakTransp)
			SA4->(DbSetOrder(1))
			If SA4->(MsSeek(xFilial("SA4")+cDakTransp))
				cNtrans := SA4->A4_NREDUZ
			EndIf
		EndIf
	EndIf
	DEFINE FONT oBold  NAME "Arial" SIZE 0, -12  BOLD

	DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0259) FROM C(221),C(260) TO C(320),C(620) PIXEL // "Transportadora"

		@ C(033),C(006) Say (STR0259) + ":"    Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold //"Transportadora:"
		@ C(031),C(045) MsGet oTrans  Var cDakTransp  Picture "@!" Valid ( Os200NomTr(cDakTransp, @cNtrans) ) F3 "SA4" Size C(040),C(009) COLOR CLR_BLACK PIXEL OF oDlg
		@ C(031),C(090) MsGet onTrans Var cNtrans Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg  When .F.

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {||oDlg:End()}, {||cDakTransp:=Criavar("A4_COD",.F.),oDlg:End()},,aButtons)

	nCarga := Len(aArrayCarga)
	aArrayCarga[nCarga,CARGA_TRANSP] := cDakTransp

Else
	Help(" ",1,"OMSPEDMARK") //Nao existem pedidos selecionados para a visualizacao
EndIf

Return


//-----------------------------------------------------
/*/ Funcao Os200NomTr - Busca o nome da transportadora
//  na tela de selecao
@author Rafael Souza
@version P12
@since 25/10/2013
/*/
//------------------------------------------------------
Static Function Os200NomTr(cDakTransp,cNTrans)

Local aAreaSA4 := GetArea()
Local lRet     := .T.

Default cDakTransp := Criavar("A4_COD",.F.)
Default cNtrans    := ""

	If Empty(cDakTransp)
		cNtrans := ""
		Return .T.
	EndIf

	SA4->(DbSetOrder(1))
	If SA4->(FieldPos("A4_MSBLQL"))>0
		If SA4->(MsSeek(xFilial("SA4")+cDakTransp))
			If SA4->A4_MSBLQL <> '1'
				cNtrans := SA4->A4_NREDUZ
			Else
				Help(" ",1,"OMS200TPBL")//Transportadora Bloqueada.
				lRet := .F.
			EndIf
		Else
			Help(" ",1,"REGNOIS")//Mensagem de registro nao relacionado
			lRet := .F.
		EndIf
	Else
		If SA4->(MsSeek(xFilial("SA4")+cDakTransp))     
			cNtrans := SA4->A4_NREDUZ
		Else    
			Help(" ",1,"REGNOIS")//Mensagem de registro nao relacionado
			lRet := .F.
		EndIf
	EndIf

RestArea( aAreaSA4 )
Return lRet

