#INCLUDE "SM2M040.CH" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQRY.CH"
#INCLUDE "SDIC.CH"    

#DEFINE VALMERC	 		1	// Valor total do mercadoria                                                       
#DEFINE VALDESC			2	// Valor total do desconto
#DEFINE FRETE  			3	// Valor total do Frete
#DEFINE VALDESP			4	// Valor total da despesa                        
#DEFINE TOTF1		    5	// Total de Despesas Folder 1
#DEFINE TOTPE			6	// Total do Pedido
#DEFINE TOTF3		   	7	// Total utilizado no Folder 3
#DEFINE VALIRRF			8	// Valor IRRF
#DEFINE TOTIRRF			9	// Total abatendo IRRF
#DEFINE OUTDESP         10  // Valor total da despesas não incidentes em impostos
#DEFINE SEGURO          11  // Valor do seguro

#DEFINE DIRALER "IMP_ENTRADA_XML\"
#DEFINE DIRLIDO "XML_IMPORTADOS\"
#DEFINE DIRALERTXT "IMP_ENTRADA_TXT\"
#DEFINE DIRLIDOTXT "TXT_IMPORTADOS\"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2M040  ³ Autor ³ Edson Maricate        ³ Data ³ 22-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao dos Documentos de Entrada              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Claudio Silva³ 15/12/08      ³  Tratamento de geracao e exclusao titulo ³±±
±±³              ³               ³  de NCC na devolucao de NF de saida.     ³±±
±±³ Claudio Silva³ 23/12/08      ³  Tratamento nota fiscal de devolucao ref.³±±
±±³              ³               ³  tela de origem.                         ³±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM2M040(nCallOpc)
Local bBlock
Local cPerg := "M2M040"
Local aPerg := {;
	{cPerg,"01","Visualiza LP       ?","Visualiza LP       ?","Visualiza LP       ?","mv_ch1","N",1,0,1,"C","","mv_par01","Não","No","No","","","Sim","Sim","Yes","","","","","","","","","","","","","","","","",""},;
	{cPerg,"02","LP Default         ?","LP Default         ?","LP Default         ?","mv_ch2","C",3,0,0,"G","Vazio() .Or. (ExistCpo('CVA').And.FValLPAtiv(Mv_Par02,'1'))","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","VA1"},;
	{cPerg,"03","Rec.Custo.Rep. Auto?","Rec.Custo.Rep. Auto?","Rec.Custo.Rep. Auto?","mv_ch3","N",1,0,1,"C","","mv_par03","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""},;
	{cPerg,"04","Duplicata de Crédito?","Duplicata de Crédito?","Duplicata de Crédito?","mv_ch4","C",1,0,2,"C","","mv_par04","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""}}
Local oUser      := SmUserUtil(.T.)
Local cId        := oUser:GetIdRotina("FATURAMENTO",{"ATUALIZAÇÕES","NFE"})

PRIVATE aRelImp := MaFisRelImp("MT100",{"SF1","SD1"})
PRIVATE aRotina := MenuDef() 
Private cCliente := ""
Private cNumOS	 := ""
Private lPedSelec:= .F.
Private aIteOS	 := {}
PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}
DEFAULT nCallOpc := 0

Private	MVCRNEG	:= ""
Private cLocPad	:= ""
Private bCodeF12 := SetKey( VK_F12 )

//Carrega variaveis com a definicao default dos tipos de titulos financeiro
CarTpTit()                
FstAddLKD("F1_PESSOA",{||ChangeF3Pe()})
CreateSX1(aPerg)
Pergunte(cPerg,.F.)
SetKey( VK_F12, { || M2M040Prg(cPerg) } )

If cPaisLoc <> "BRA"    //"Filtro para mostrar somente as notas fiscais de entrada"
	If nCallOpc	!= 0
		M2M040Dlg("SF1",0,nCallOpc) 
	Else
		dbSelectArea("SF1")
		dbSetOrder(3)	
		mBrowse("SF1",STR0023,aRotina,'M2M040Filt','M2M040Filt',,,M2M040Legen()) //"Documento de Entrada"	
	EndIf
Else
	If nCallOpc	!= 0
		M2M040Dlg("SF1",0,nCallOpc)
	Else
		mBrowse("SF1",STR0023,aRotina,,,,,M2M040Legen()) //"Documento de Entrada"
	EndIf
EndIf
Return

Static Function MenuDef()
Local aRotina    := {}
Local cPerg := "M2M040"
Local lAllMenu := FWIsAllMenu()
Local oUser
Local cId

If !lAllMenu
	oUser      := SmUserUtil(.T.)
	cId        := oUser:GetIdRotina("FATURAMENTO",{"ATUALIZAÇÕES","NFE"})
EndIf

Aadd(aRotina,{ STR0001,		"AxPesqui"		,1}) //"Pesquisar"
Aadd(aRotina,{ STR0002,		"M2M040Dlg"	,2}) //"Visualizar"
Aadd(aRotina,{ STR0003,		"M2M040Dlg"	,3}) //"Incluir"
Aadd(aRotina,{ STR0005,		"M2M040Dlg"	,5}) //"Excluir"
Aadd(aRotina,{ STR0129,		"M2M040Dlg"	,4}) //"Cancelar"
Aadd(aRotina,{ STR0100,		"M2M040Imp"	,7}) //"Imprimir"
Aadd(aRotina,{ STR0140,		"CsNotPed"		,2}) //"Pedidos Compra"
Aadd(aRotina,{ STR0006,		"M2M040Legen" ,6})
Aadd(aRotina,{ STR0219,	    "AltESPED"	,6}) //"Alterar. SPED"
Aadd(aRotina,{ STR0169,		"M2M040Nfe"	,3}) // "Imp. XML Doc.Entrada"
Aadd(aRotina,{ STR0285,		"SmImpNfTXT",3}) //"Imp. TXT Doc.Entrada"
Aadd(aRotina,{ STR0242,{ || M2M040Prg(cPerg) },7}) // "Parâmetros"

If lAllMenu .Or. (oUser:IsPermiss(cId) .And. !(AllTrim(GetMV("MV_FATUNI")) ==  "0"))
	aAdd(aRotina, {STR0252, "NfeUtilTela('SF1','M2M040')", 2}) // "Enviar Nfe"
EndIf

return aRotina
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2M040Dlg³ Autor ³ Edson Maricate         ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de Inclusao/Alteracao/Visualizacao/Exclusao        ³±±
±±³          ³das Notas Fiscais de Entrada                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2M040Dlg(ExpC1,ExpN1,ExpN2)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³			 ³ ExpN1 = Numero do registro                                 ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP                                                    ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo   ³31/10/05³       ³Inclusao da importacao por pedido de compra³±±
±±³Custodio  ³        ³       ³                     					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M040Dlg(cAlias, nReg, nOpc, aCpoSF1, aCpoSD1, lCond, aImpostos, aSituacao)
Local oDlg
Local nRecSF1
Local aObj := {}

Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aRecSD1	:= {}
Local oWnd		:= GetMainWnd()
Local lOk		:= .F.
Local l040Visual:= .F.
Local l040Inclui:= .F.
Local l040Altera:= .F.
Local l040Deleta:= .F.
Local l040Cancel:= .F.
Local lContinua	:= .T.
Local aRecSE2	:= {}
Local aButtons	:= {}
Local aCposEnc  := Iif(cPaisLoc<>"BRA",{"F1_TIPO","F1_FORMUL"},{})   
Local cNatureza	:= ''
Local nx,ny
Local cNomeDoc  := FieldDIC("D1_REMITO",SD_FTITLE,"SD1")
Local nPosTipo  := RetPosCpo("SF1","F1_TIPO")
Local nPosPessoa:= RetPosCpo("SF1","F1_PESSOA")
Local cPerg
Local aPerg := {}
Local cDocOri    := ""
Local cSerOri    := ""
Local nJ         := 0
Local cItemOri   := ""
Local cDoc       := ""
Local cSerie     := ""							
Local cFornec    := ""
Local cDocAux		:= ""
Local cSerieAux	:= ""

Default lCond    := .F.
Default aImpostos := {}
Default aSituacao := {}

Private aRecSE1	:= {}
PRIVATE cCodCat   := CriaVar("SED","ED_CODCAT")
PRIVATE oGetDados
PRIVATE aDupl		:= {}
PRIVATE cMoedaCor	:= "1"
PRIVATE cCondicao	:= IIF(lCond,cCondicao,)
PRIVATE bDoRefresh		
PRIVATE bFolderRefresh	
PRIVATE bGDRefresh		
PRIVATE bRefresh		
PRIVATE bListRefresh	
PRIVATE nItemNF
PRIVATE aCabPed  := {}
PRIVATE aColsSWN := {}
PRIVATE aHeadSWN := CriaAhead("SWN","WN_DOC/WN_ITEM/WN_SERIE/WN_PESSOA/WN_TIPODOC")
Private lGerOs	:= .F.
Private a040Var	:= {}
SetKey( VK_F12, { || } )
//If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
aObj := Array(12)
a040Var	:= 	{0,0,0,0,0,0,0,0,0,0,0} 
bFolderRefresh	:= {|| (M2M040RObj(aObj))}				// Efetua o Refresh do Folder
bGDRefresh		:= {|| (oGetDados:oBrowse:Refresh()) }		// Efetua o Refresh da GetDados
bRefresh		:= {|| (M2M040Rfsh(@a040Var)),(Eval(bFolderRefresh)),Eval(bDoRefresh)}	//Efetua o Refresh da NF
bListRefresh	:= {|| (MaFisToCols(oGetDados:aHeader,oGetDados:aCols,,"MT100")),Eval(bRefresh),Eval(bGdRefresh)}	// Carrega os valores da Funcao fiscal e executa o Refresh
nItemNF         := 0	
/*ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
	aObj := Array(10)
	a040Var	:= 	{0,0,0,0,0,0,0,0}
	bFolderRefresh	:= {|| (M2M040RObj(aObj))}				// Efetua o Refresh do Folder
	bGDRefresh		:= {|| (oGetDados:oBrowse:Refresh()) }		// Efetua o Refresh da GetDados
	bRefresh		:= {|| (M2M040Rfsh(@a040Var)),(Eval(bFolderRefresh)),Eval(bDoRefresh)}	//Efetua o Refresh da NF
	bListRefresh	:= {|| (MaFisToCols(oGetDados:aHeader,oGetDados:aCols,,"MT100")),Eval(bRefresh),Eval(bGdRefresh)}	// Carrega os valores da Funcao fiscal e executa o Refresh
	nItemNF         := 0		
EndIf
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclusao)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case nOpc == 2                                                    //
		l040Visual := .T.
		
		aadd( aButtons ,{ "ORDEM" ,{|| M2M040TRK( oGetDados:aCols, oGetDados:aHeader ) } ,"System tracker", "Tracker" })
		Aadd( aButtons ,{ "CARGA"  ,{|| If(M2M040CabOk(oMsmGet,l040Visual) .And. M2M040RaOk(oMsmGet,l040Visual),M2M040Rate(oGetDados,l040Visual,nOpc),) } ,STR0118 ,STR0158}) //"Incluir rateio por item" ## "Rateio", "Rateio"
		Aadd( aButtons ,{ "PEDIDO2"  ,{|| M2M040DI(oGetDados,l040Visual,nOpc,"SF1") } ,STR0166 ,STR0167 }) //"Incluir DI" ## "DI"
		
	Case nOpc == 3
		l040Inclui	:= .T.
		If !IsInCallStack('M2M040Nfe')
			Aadd( aButtons ,{ "PEDIDO" ,{|| If(M2M040CabOk(oMsmGet,l040Visual),M2M040SelPCI(oGetDados),) } ,STR0115 ,STR0116 }) //"Selecionar Item de Pedido de Compra..." ## "Pedido"
			Aadd( aButtons ,{ "PEDIDO2",{|| If(M2M040CabOk(oMsmGet,l040Visual),M2M040PCSel(oGetDados,@a040Var),) } ,STR0026 ,STR0101 }) //"Selecionar Pedido de Compra..." ## "Pedido"
			Aadd( aButtons ,{ "CARGA"  ,{|| If(M2M040CabOk(oMsmGet,l040Visual) .And. M2M040RaOk(oMsmGet,l040Visual),M2M040Rate(oGetDados,l040Visual,nOpc),) } ,STR0118 ,STR0158}) //"Incluir rateio por item" ## "Rateio", "Rateio"
			If cPaisLoc == "BRA"		
			   Aadd( aButtons ,{ "RECALC" ,{|| M2M040Orig(oGetDados) } ,STR0063 ,STR0102 }) //"Selecionar Documento Origem...( Devolucao/Complemento de Preco )" ## "Doc.Origem"
			Else
			   Aadd(aButtons,{"SOLICITA",{|| M2M040SelRem(oGetDados) },OemToAnsi(STR0080)+cNomeDoc+OemToAnsi(STR0081) ,cNomeDoc })	//"Selecionar "+cNomeDoc+" de Compra..." ## cNomeDoc
			EndIf   		
			Aadd( aButtons ,{ "POSCLI" ,{|| If(M2M040CabOk(oMsmGet,l040Visual),ConPessoa(oGetDados,"E","SF1"),) } ,STR0138 ,STR0139 }) //"Consulta dados do Fornecedor" ## "Pessoa"
 
		Else
			Aadd( aButtons ,{ "CARGA"  ,{|| If(M2M040CabOk(oMsmGet,l040Visual) .And. M2M040RaOk(oMsmGet,l040Visual),M2M040Rate(oGetDados,l040Visual,nOpc),) } ,STR0118 ,STR0158}) //"Incluir rateio por item" ## "Rateio", "Rateio"
			
			Aadd( aButtons ,{ "PEDIDO2",{|| If(M2M040CabOk(oMsmGet,l040Visual),M2M040Ped(oGetDados,@a040Var),) } ,STR0026 ,STR0101 }) //"Selecionar Pedido de Compra..." ## "Pedido"

			Aadd( aButtons ,{ "LIMPED" ,{|| If(M2M040CabOk(oMsmGet,l040Visual),LimpaPed(oGetDados),) } ,STR0026 ,STR0211 }) //"Selecionar Pedido de Compra..." ##"Limpar Pedido"
		EndIf
		Aadd( aButtons ,{ "PEDIDO2"  ,{|| M2M040DI(oGetDados,l040Visual,nOpc,"SF1") } ,STR0166 ,STR0167 }) //"Incluir DI" ## "DI"
	Case nOpc == 5

		If SF1->F1_ORIGLAN == "F "
			HELP(2,STR0130,STR0160,STR0157) // "Atenção"###"Documento de Entrada relacionado a um Conhec. Frete"###"Utilize a rotina de Conhecimento de NF de Frete."
			Return
		ElseIf SF1->F1_FORMUL == "1" .And. !Empty(SF1->F1_CHVNFE)
			HELP(2,"EXCLNF",STR0222,STR0223) // "A Nota Fiscal não pode ser excluida."###"A Nota Fiscal ja foi transmitida para o Sefaz, portanto não poderá ser excluida."
			Return
		Endif

		l040Deleta	:= .T.
		l040Visual	:= .T.

	Case nOpc == 8 .OR. nOpc == 4	//Cancela NF emitida com Formulario proprio.


		If !VlSpedExc("SF1")
			lContinua := .F.
		Endif

		If (SF1->F1_FORMUL == "1")
			l040Cancel	:= .T.
			l040Visual	:= .T.
		EndIf
		
		If lContinua .And. SF1->F1_STATUS == "2"
			HELP(2,STR0130,STR0249,"") // "Atenção", "Este documento já está cancelado"
			lContinua := .F.
		EndIf

		If lContinua .And. SF1->F1_ORIGLAN == "F "
			HELP(2,STR0130,STR0161,STR0157) // "Atenção", "Documento de Entrada não poderá ser cancelado pois está relacionado a um Conhec. de Frete.", "Utilize a rotina de Conhecimento de NF de Frete."
			lContinua := .F.
		Endif

		If lContinua .And. SF1->F1_FIMP $ "XS" //Cancelamento via rotina de NFe
			SpedCanc("SF1")
			lContinua := .F.
		EndIf
EndCase

If lContinua
	cCondicao := IIF(Empty(cCondicao),IIf(l040Inclui,SF1->(CriaVar("SF1","F1_COND")),SF1->F1_COND),cCondicao)
	
	If l040Deleta .Or. l040Altera .Or. l040Cancel
	
		If !Empty(SF1->F1_DTEXP)
		    HELP(2,"SINTEGRA",STR0110,STR0111) //"Esta nota fiscal ja foi exportada para Sintegra e nao podera ser alterada ou excluida."###"Verifique a nota fiscal selecionada."		
			lContinua := .F.	
		ElseIf !VldFecha()
			lContinua := .F.
		Else
			lContinua := MaCanDelF1(SF1->(RecNo()), aRecSE2,, aRecSE1)
		EndIf 
	
	Else
		MaCanDelF1(SF1->(RecNo()),aRecSE2,.F., aRecSE1)
	EndIf
	
	//verificar data de digitacao na inclusao / exclusao
	If (l040Inclui .Or. l040Deleta) .And. ! ValDataEst("SD1", dDataBase(), "")
	   lContinua := .F.
	EndIf
EndIf
   
If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o calculo automatico de dimensoes de objetos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MsAdvSize(,.F.,460)
	aObjects := {}
	AAdd( aObjects, { 120 , 86 ,.T. ,.F. } )
	AAdd( aObjects, {  90 , 93 ,.T. ,.T. } )
	AAdd( aObjects, {   0 , 75 ,.T. ,.F. } )
	
	aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj	:= MsObjSize( aInfo, aObjects )
	
	aPosGet := MsObjGetPos(aSize[3]-aSize[1],310,;
			{{5,70,160,205,310},;
			{6,34,200,215},;
			{6,34,80,113,160,175},;
			{6,34,245,268,260},;
			{11,50,150,190},;
			{310,130,190,293,205}})

	DEFINE MSDIALOG oDlg TITLE STR0023 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL  //"Documento de Entrada"

	oDlg:lMaximized := .F.	
		
	oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"SF1",nOpc,aCposEnc)
	
	oGetDados := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],"SD1",nOpc,,,"M2M040LinOk","M2M040TdOK","+D1_ITEM",,,,,,,'M2M040Del')
	oGetDados:oBrowse:bGotFocus	:= {||M2M040CabOk(oMsmGet,l040Visual) }
	oGetDados:cFieldOK := "A230VldFld()"
				
	oFolder := TFolder():New(aPosObj[3,1],aPosObj[3,2],{STR0012,STR0013,STR0014,STR0015 },{},oDlg,,,, .T., .F.,aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1],) //"Totais"###"Descontos/Frete/Despesas"###"Impostos"###"Duplicatas"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca Condicao default do cadastro de Pessoa.                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oMsmGet:aEntryCtrls[nPosPessoa]:bLostFocus := { || IIF(lPedSelec, lPedSelec := .f., cCondicao := POSICIONE("SA1",1,M->F1_PESSOA,"A1_COND"))}		
			
	For nX := 1 to Len(oFolder:aDialogs)
		DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[nX]
	Next nX			
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder dos Totalizadores                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder:aDialogs[1]:oFont := oDlg:oFont
	@ 06,aPosGet[1,1] SAY STR0016 Of oFolder:aDialogs[1] PIXEL SIZE 55 ,9  //"Mercadoria"
	@ 05,aPosGet[1,2] MSGET aObj[1] VAR a040Var[VALMERC] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
	@ 06,aPosGet[1,3] SAY STR0017 Of oFolder:aDialogs[1] PIXEL SIZE 49 ,9  //"Descontos"
	@ 05,aPosGet[1,4] MSGET aObj[2] VAR a040Var[VALDESC]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9			
	@ 20,aPosGet[1,1] SAY STR0018 Of oFolder:aDialogs[1] PIXEL SIZE 45 ,9  //"Frete"
	@ 19,aPosGet[1,2] MSGET aObj[3] VAR a040Var[FRETE]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
	@ 20,aPosGet[1,3] SAY STR0019 Of oFolder:aDialogs[1] PIXEL SIZE 50 ,9 //"Despesas"
	@ 19,aPosGet[1,4] MSGET aObj[4] VAR a040Var[TOTF1]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F.  SIZE 80 ,9
	@ 34,aPosGet[1,1] SAY STR0293 Of oFolder:aDialogs[1] PIXEL SIZE 50 ,9 //"Despesas"
	@ 33,aPosGet[1,2] MSGET aObj[12] VAR a040Var[SEGURO]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F.  SIZE 80 ,9
	//If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
		@ 34,aPosGet[1,3] SAY STR0117 Of oFolder:aDialogs[1] PIXEL SIZE 50 ,9 //"Descontado IRRF"
		@ 33,aPosGet[1,4] MSGET aObj[11] VAR a040Var[TOTIRRF]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F.  SIZE 80 ,9	
	//EndIf
	@ 51,aPosGet[1,3] SAY STR0020 Of oFolder:aDialogs[1] PIXEL SIZE 58 ,9 //"Total da Nota"
	@ 49,aPosGet[1,4] MSGET aObj[5] VAR a040Var[TOTPE]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
	@ 45,3 TO 46,aPosGet[1,5] LABEL '' OF oFolder:aDialogs[1] PIXEL
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder das Despesas acessorias e descontos                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder:aDialogs[2]:oFont := oDlg:oFont
	@ 06,aPosGet[5,1] SAY STR0021 Of oFolder:aDialogs[2] PIXEL SIZE 48 ,9 //"Desconto"
	@ 05,aPosGet[5,2] MSGET aObj[6] VAR a040Var[VALDESC]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL When !l040Visual  VALID Positivo(a040Var[VALDESC]).And.M2M040VFold("NF_DESCONTO",a040Var[VALDESC],) SIZE 80,9
	@ 06,aPosGet[5,3] SAY STR0018 Of oFolder:aDialogs[2] PIXEL SIZE 35 ,9 //"Frete"
	@ 05,aPosGet[5,4] MSGET aObj[7] VAR a040Var[FRETE]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN !l040Visual VALID Positivo(a040Var[FRETE]).And.M2M040VFold("NF_FRETE",a040Var[FRETE],) SIZE 80,9
	@ 20,aPosGet[5,1] SAY STR0276 Of oFolder:aDialogs[2] PIXEL SIZE 63 ,9 //"Despesas não incidentes"
	@ 19,aPosGet[5,2] MSGET aObj[8] VAR a040Var[OUTDESP] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN !l040Visual VALID Positivo(a040Var[OUTDESP]).And.M2M040VFold("NF_OUTDESP",a040Var[OUTDESP],) SIZE 80,9
	@ 20,aPosGet[5,3] SAY STR0019 Of oFolder:aDialogs[2] PIXEL SIZE 42 ,9 //"Despesas"
	@ 19,aPosGet[5,4] MSGET aObj[8] VAR a040Var[VALDESP] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN !l040Visual VALID Positivo(a040Var[VALDESP]).And.M2M040VFold("NF_DESPESA",a040Var[VALDESP],) SIZE 80,9
	@ 33,aPosGet[5,1] SAY STR0293 Of oFolder:aDialogs[2] PIXEL SIZE 42 ,9 //"Seguro"
	@ 32,aPosGet[5,2] MSGET aObj[8] VAR a040Var[SEGURO] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN !l040Visual VALID Positivo(a040Var[SEGURO]).And.M2M040VFold("NF_SEGURO",a040Var[SEGURO],) SIZE 80,9
	@ 51,aPosGet[6,2] SAY STR0022 Of oFolder:aDialogs[2] PIXEL SIZE 60 ,9  //"Total ( Frete+Despesas)"
	@ 49,aPosGet[6,3] MSGET a040Var[TOTF3] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN .F. SIZE 80,9
	
	@ 43,3 TO 46,aPosGet[1,5] LABEL '' OF oFolder:aDialogs[2] PIXEL
	
	If !l040Inclui
		If (l040Altera.Or.l040Deleta.Or.l040Cancel) .And. SoftLock("SF1")
			nRecSF1 := SF1->(RecNo())
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta vetor aCols e trava os registros do SC8 na Alteracao/Exclusao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		bCondic := { || !Eof() .And. SD1->D1_FILIAL == xFilial("SD1") .And. SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO == SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO}
		aRecSD1	:= BuildAcols("SD1",1,SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO,oGetDados:aHeader,bCondic,(l040Altera.Or.l040Deleta.Or.l040Cancel))
		M2M040CabOk(oMsmGet,l040Visual)
		aRelImp := MaFisRelImp("MT100",{"SF1","SD1"})
		For nx := 1 to Len(aRecSD1)
			SD1->(dbGoto(aRecSD1[nx]))
			MaFisIniLoad(nx)
			For ny := 1 To Len(aRelImp)
				If aRelImp[ny][1]=="SD1"
					MaFisLoad(aRelImp[ny][3],SD1->(FieldGet(FieldPos(aRelImp[ny][2]))),nx)
				EndIf
			Next ny
			MaFisEndLoad(nx,2)
			MaFisAlt("NF_VALIRR",SF1->F1_IRRF,)	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Executa o Refresh nos valores de impostos.  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			M2M040Rfsh(@a040Var)
		Next	
	EndIf
	
	aObj[9] := MaFisRodape(1,oFolder:aDialogs[3],,{5,4,( aPosObj[1,4]-aPosObj[1,2] )-10,53},bListRefresh,l040Visual)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder do Financeiro                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder:aDialogs[4]:oFont := oDlg:oFont	
	aObj[10] := M2M040Financ(@cCondicao,oFolder:aDialogs[4],l040Visual,aRecSE2,( aPosObj[3,4]-aPosObj[3,2] ) - 101,,@cCodCat, aRecSE1)

    If cPaisLoc	!= "BRA"
       M->F1_TIPO  := "1"
    EndIf
    
    If l040Inclui
	    M->F1_LANPAD := cLocPad
	Endif

	//David Moras 27/08/12 - Preenchimento de tela de forma automática
	If	ValType(aCpoSF1)=="A" .And. Len(aCpoSF1)>0 .And. ;
		ValType(aCpoSD1)=="A" .And. Len(aCpoSD1)>0

		//Array de impostos
		aRelImp := MaFisRelImp("MT100",{"SF1","SD1"})
		
		PopCabecNf(aCpoSF1,aCpoSD1,@a040Var)
		
		oMsmget:Refresh()
		
		oGetDados:aAlter:={	"D1_CODPROD","D1_QUANT","D1_UNSVEN","D1_PRCUNI","D1_TOTAL","D1_CODCAT","D1_VALIPI","D1_VALICM","D1_TES","D1_CFOP",;
							"D1_VALDESC","D1_DESCONT","D1_IPI","D1_PICM","D1_BASEIPI","D1_BASEICM","D1_LOCAL","D1_ICMSRET","D1_BRICMS","D1_ALIQIRR",;
							"D1_VALCMP","D1_NFORI","D1_SERIORI","D1_ITEMORI","D1_CLASFIS","D1_LOTE","D1_DTFABRI","D1_DTVALID","D1_ORIGLAN","D1_ICMSDIF"}
		
		//Desabilita todos os campos usados do cabeçalho
		FDesCpoCab()

		a040Var[FRETE]   := aCpoSF1[1][17]
		a040Var[VALDESP] := aCpoSF1[1][19]+aCpoSF1[1][18]//Seguro + Despesa
		a040Var[VALDESC] := aCpoSF1[1][20]
		a040Var[TOTF3]   := a040Var[FRETE]+a040Var[VALDESP]+a040Var[OUTDESP] - a040Var[VALDESC] 

		MaFisAlt("NF_FRETE"    ,a040Var[FRETE])
		MaFisAlt("NF_DESPESA"  ,a040Var[VALDESP])				
		MaFisAlt("NF_OUTDESP"  ,a040Var[OUTDESP])
		MaFisAlt("NF_DESCONTO" ,a040Var[VALDESC])

		lVisConPag:=Iif(Empty(cCondicao),.F.,.T.)
		lVisCodCat:=Iif(Empty(cCodCat),.T.,.F.)

		aObj[9] := MaFisRodape(1,oFolder:aDialogs[3],,{5,4,( aPosObj[1,4]-aPosObj[1,2] )-10,53},bListRefresh,l040Visual)

		Eval(bDoRefresh)
		Eval(bListRefresh)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa o Refresh nos valores de impostos.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		M2M040Rfsh(@a040Var)
	EndIf
	
	//Verifica se existe DI e faz o calculo do imposto se necessário
	If l040Inclui
		SmIniDI(l040Inclui)
	EndIf
	
	If Len(aImpostos) > 0 .And. MsgYesNo("Importar os dados de impostos contidos no arquivo?")
		M040ImpFis(aImpostos, aSituacao)
		Eval(bFolderRefresh)
		Eval(bDoRefresh)
		Eval(bListRefresh)
		M->F1_IMPARQ := .T.
		M2M040Rfsh(@a040Var, l040Inclui)
	EndIf
	
	ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{|| If( l040Visual .And. !l040Deleta .Or. ( oMsmGet:ChkRequired().And.oGetDados:TudoOk().And. M2M040TudOk(l040Inclui,oGetDados, @cSerieAux, @cDocAux)),(lOk:=.T.,oDlg:End()),lOk:=.F.) },{||oDlg:End()},,aButtons) ,oMsmGet:oBox:Align := CONTROL_ALIGN_TOP,oGetDados:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT,oFOlder:Align := CONTROL_ALIGN_BOTTOM)	
EndIf
	
If lOk .And. (l040Inclui .or. l040Deleta .Or. l040Cancel)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa a gravacao atraves nas funcoes MATXFIS         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If M->F1_FORMUL == "1"
		M->F1_DOC := cDocAux
		M->F1_SERIE := cSerieAux
	EndIf
	MaFisWrite(1)
	Begin Transaction
		If M->F1_FORMUL == "2" .Or. (M->F1_FORMUL == "1" .And. (l040Deleta .Or. l040Cancel .Or. SmallNxtNF(@M->F1_SERIE,@M->F1_DOC)))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicializa a gravacao atraves nas funcoes MATXFIS         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaFisSetLv(.T.) // executa a funcao de livros fiscais
			If lOk .And. M->F1_TIPO == "2" .And. GetMv("MV_ESTCOMI") <> 0 .And. (l040Inclui .Or. l040Deleta) 
				M130EstCom(l040Inclui,oGetDados:aCols,oGetDados:aHeader,;
				          	 IIF(EMPTY(M->F1_DOC), SF1->F1_DOC, M->F1_DOC),;
				          	 	IIF(EMPTY(M->F1_SERIE), SF1->F1_SERIE, M->F1_SERIE),;
				          	 		IIF(EMPTY(M->F1_PESSOA), SF1->F1_PESSOA, M->F1_PESSOA) )// Faz o estorno das comissões do titulo original
			EndIf		
			M2M040Grv(nRecSF1,aRecSD1,l040Deleta,l040Cancel,oGetDados:aCols,oGetDados:aHeader,aRecSE2,cCodCat,aRecSE1)
			M2M040GDI(l040Deleta,l040Deleta,"SF1")
		EndIf
	End Transaction
EndIf
                 
MaFisEnd()  

If l040Inclui .or. l040Deleta
	If lOk .And. GetMv("MV_CUSTENT")== "2"
		aNota:= oGetDados:aCols
		If M->F1_TIPO $ "3" .And. Len(aNota)>0
			MsSeek(xFilial("SF1")+ M->(F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO))
			For nJ:=1 To Len(aNota)
				cDocOri := aNota[nJ][32]
				cSerOri := aNota[nJ][33]	
				cItemOri:= aNota[nJ][34]
				cDoc    := SF1->F1_DOC
				cSerie  := SF1->F1_SERIE
				cFornec := SF1->F1_PESSOA								
				If l040Inclui
					cChave := SF1->F1_FILIAL + cDocOri + cSerOri + cFornec + "1" //passa dados da origem para calcular o custo do complemento
				Else
					cChave := SF1->F1_FILIAL + cDocOri + cSerOri + cFornec + "1" + cItemOri
				EndIf
			Processa({ |lEnd| M2M200Proc(cChave)})
			Next nJ
		Else
			cChave := SF1->(F1_FILIAL+F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO)
			Processa({ |lEnd| M2M200Proc(cChave)})
		EndIf
	EndIf 
	NFEGrvRat(cCodCat) // Grava o Rateio por Centro de Custo
EndIf

If lOk .And. l040Inclui .And. MV_PAR03 == 2 .And. SF1->F1_TIPO == "1"
	M3M320Auto()//Faz o calculo automatico do custo de reposição
EndIf
// A função Pergunte abaixo se faz necessario pois pode haver a carga da variavel MV_PAR02 em outra tela
// Ao definir novamente, evita-se erro ao relacionado ao campo F1_LANPAD

cPerg := "M2M040"
aPerg := {;
	{cPerg,"01","Visualiza LP       ?","Visualiza LP       ?","Visualiza LP       ?","mv_ch1","N",1,0,1,"C","","mv_par01","Não","No","No","","","Sim","Sim","Yes","","","","","","","","","","","","","","","","",""},;
	{cPerg,"02","LP Default         ?","LP Default         ?","LP Default         ?","mv_ch2","C",3,0,0,"G","Vazio() .Or. (ExistCpo('CVA').And.FValLPAtiv(Mv_Par02,'1'))","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","VA1"},;
	{cPerg,"03","Rec.Custo.Rep. Auto?","Rec.Custo.Rep. Auto?","Rec.Custo.Rep. Auto?","mv_ch3","N",1,0,1,"C","","mv_par03","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""},;
	{cPerg,"04","Duplicata de Crédito?","Duplicata de Crédito?","Duplicata de Crédito?","mv_ch4","C",1,0,2,"C","","mv_par04","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""}}

Pergunte(cPerg,.F.)

If lOk .And. SF1->F1_FORMUL == "1" .And. (l040Inclui .Or. l040Cancel) .And. SF1->F1_FIMP != "D"
	SF1->(NfeUtilEnv({{Recno(), F1_SERIE, F1_DOC}}, "SF1",,.T.,"SM2M040"))
EndIf

SetKey( VK_F12, { || M2M040Prg(cPerg) } )
aColsSDE := {}
Return lOk

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2M040Grv³ Autor ³ Edson Maricate         ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao da Nota Fiscal de Entrada                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2040Grv(nRecSF1,aRecSD1,lDeleta)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M040Grv(nRecSF1,aRecSD1,lDeleta,lCancela,aCols,aHeader,aRecSE2,cCodCat,aRecSE1)
Local lRet      := .F.
Local nx
Local ny
Local bCampo 	:= {|n| FieldName(n) }
Local lAltera	:= (nRecSF1!=Nil)
Local aPedido	:= {}
Local nxI, nxY, nxW, nxZ
Local cChave, nChave

Local cIdentB6:=""           
Local nCodProd:=	aScan(aHeader,{|x| AllTrim(x[2]) == "D1_CODPROD"})
Local nNFOri:=		aScan(aHeader,{|x| AllTrim(x[2]) == "D1_NFORI"})
Local nSerieOri:=	aScan(aHeader,{|x| AllTrim(x[2]) == "D1_SERIORI"})
Local nItemOri:=	aScan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEMORI"})
Local nTES:=		aScan(aHeader,{|x| AllTrim(x[2]) == "D1_TES"})
Local nCodCat:=		aScan(aHeader,{|x| AllTrim(x[2]) == "D1_CODCAT"})

LOCAL cArquivo
LOCAL nTotal	:= 0
LOCAL nHdlPrv	:= 0		
LOCAL cPadrao	:= ""
LOCAL cChave1 := ""

PRIVATE cLote    	:= Posicione("SX5",1,"09COM","X5_DESCRI")
PRIVATE cCliente	:= ""
PRIVATE aIteOS		:= {}
Private cNumOS	 	:= ""

Default aRecSE1 := {}

If !lDeleta .And. !lCancela 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a gravacao do cabecalho da Nota Fiscal - SF1 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF1")
	If lAltera
		dbGoto(nRecSF1)
		RecLock("SF1",.F.)
		M2M040AtuSE2(2,aRecSE2,cCodCat,aRecSE1)
	Else
		RecLock("SF1",.T.)	
	EndIf
	For nx := 1 TO FCount()
		FieldPut(nx,M->&(EVAL(bCampo,nx)))
	Next nx
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a gravacao dos campos referentes ao imposto   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SF1->F1_FILIAL := xFilial("SF1")
	SF1->F1_DTDIGIT := dDataBase()
	SF1->F1_HORA := Left(Time(), 5)
	SF1->F1_COND	:= cCondicao
	If cPaisLoc <> "BRA"
		SF1->F1_TIPO    := "1"
		SF1->F1_ESPECIE := "NF"
	EndIf
	MaFisWrite(2,"SF1",Nil)
	MsUnlock()
	M2M040AtuSE2(1,aRecSE2,cCodCat,aRecSE1)	
	
	nHdlPrv:=HeadProva(cLote,"SM2M040",cUsuario(),@cArquivo)
		
	For nx := 1 to Len(aCols)
		If !aCols[nx][Len(aCols[nx])]
			dbSelectArea("SD1")
 			IF SF1->F1_TIPO$"1|4"				
				If SF4TIPOD(aCols[nX][nTes])!="D"
				    cIdentB6:="SD2->D2_NUMSEQ"
 			    ELSE
					DbSelectArea("SD2")
		 			DbSetOrder(2)
	 				If DbSeek(xFilial("SD2")+aCols[nX][nCodProd]+aCols[nX][nNFOri]+aCols[nX][nSerieOri]+SF1->F1_PESSOA+aCols[nX][nItemOri])
	 					cIdentB6:=SD2->D2_IDENTB6	 			
					Endif
		 		EndIf
		 	EndIf			 					
			If nx <= Len(aRecSD1)
				dbGoto(aRecSD1[nx])
				RecLock("SD1",.F.)
				lRet := M2M040AvalNF(2,"SD1") .Or. lRet
			Else
				RecLock("SD1",.T.)
				SD1->D1_NUMSEQ	:= ProxNum()
				SD1->D1_FILIAL  := xFilial("SD1")
			EndIf    
			For nY := 1 To Len(aHeader)
				If ( aHeader[nY][10] != "V" )
					FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY])
				EndIf
			Next nY                                                      
			
			if cIdentB6="SD2->D2_NUMSEQ"
		   		SD1->D1_IDENTB6:=SD1->D1_NUMSEQ
			else
				SD1->D1_IDENTB6:=cIdentB6
			EndIf                               
			cIdentB6:=""			
			
			SD1->D1_DOC		  	:= SF1->F1_DOC
			SD1->D1_PESSOA	  	:= SF1->F1_PESSOA
			SD1->D1_SERIE	  	:= SF1->F1_SERIE
			SD1->D1_TIPO		:= SF1->F1_TIPO
			SD1->D1_EMISSAO  	:= SF1->F1_EMISSAO
			SD1->D1_DTDIGIT  	:= dDataBase()

			If !Empty(SD1->D1_NUMPED)
				AADD(aPedido,{SD1->D1_FILPED,SD1->D1_NUMPED})
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso nao seja informado a categoria financeira       ³
			//³ nos itens, será gravado a categoria do rodapé.       ³			
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If Empty(aCols[nX][nCodCat])
				SD1->D1_CODCAT := cCodCat
			EndIf			
			// Atualiza o cadastro de produto
			dbSelectArea("SB1")
			dbSetOrder(1)
			AtuCadPrd()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua a gravacao dos campos referentes aos impostos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaFisWrite(2,"SD1",nx)
			lRet := M2M040AvalNF(1,"SD1") .Or. lRet
			MsUnlock()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Envia para Lan‡amento Contabil 						³
			//³ por Daniel A.M. Moreira em 04/12/08         		³	
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cPadrao:=SF1->F1_LanPad
			If !Empty(cPadrao)
				nTotal+=DetProva(nHdlPrv,cPadrao,"SM2M040",cLote,,,,,,,,,,,"SF1")
			EndIf
			
		Else
			If nx <= Len(aRecSD1)
				dbGoto(aRecSD1[nx])
				If !Empty(SD1->D1_NUMPED)
					AADD(aPedido,{SD1->D1_FILPED,SD1->D1_NUMPED})
				EndIf
				
				lRet := M2M040AvalNF(2,"SD1") .Or. lRet
				lRet := M2M040AvalNF(3,"SD1") .Or. lRet

				// Reposicionar o registro da SD1
				dbSelectArea("SD1")
				dbGoto(aRecSD1[nx])
				RecLock("SD1",.F.,.T.)
				dbDelete()
				MsUnlock()
			EndIf
		EndIf
	Next     
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Geração da Ordem de Serviço a partir do documento   ³
	//³ de entrada.por Daniel A.M. Moreira em 04/12/08         		³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lGerOs
		SmIncOs(cCliente,@cNumOS,aIteOS)
		dbSelectArea("SF1")
		RecLock("SF1",.F.)
		SF1->F1_NUMOS := cNumOs
		MsUnlock()
	EndIf
	cChave1 := SF1->(F1_FILIAL+F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO)
	RodaProva(nHdlPrv,nTotal)
	CTB_Incl(cArquivo,nHdlPrv,3,cLote,.T.,.F.,,SF1->F1_EMISSAO,,,,,"COM",cChave1)
	
	//Inplementação para controle do NSU - por Daniel Matos - 05/06/08
	//Grava tabela SD9 e SF1/SF2
	If cPaisLoc == "BRA" .And. GetMV("Mv_Estado") == "SC"
		FSD9Grv(SF1->F1_DOC,SF1->F1_SERIE,"SF1")
	EndIf
	//ADALTON
	MaAtuSB6("SD1",1,.F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do Fiscal                                                      ³
	//³por Daniel Matos (20/08/2008)                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MaFisReprocess()
	MaFisAtuSF3(1,"E",SF1->(RecNo()),"SF1")	
	
ElseIf lCancela
	CancSF1(nRecSF1, lDeleta, aRecSE2, aPedido)
Else // excluir, pois foi o que sobrou
	
	M2M040AtuSE2(2,aRecSE2,cCodCat,aRecSE1)
	
	// Tratamendo do Rateio por Centro de Custo - Exclusao
	cChave := SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO+DToS(SF1->F1_EMISSAO)+"SM2M040   "+Iif(Len(Alltrim(xFilial("SF1"))) == 4, xFilial("SF1"), "")
	nChave := Len(cChave)
	dbSelectArea("SDE")
	dbSetOrder(4)
	dbSeek(xFilial("SDE")+cChave)
	While !SDE->(Eof()) .And. xFilial("SDE") == SDE->DE_Filial .And.;
				cChave	== SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+"SM2M040   "+Iif(Len(Alltrim(xFilial("SF1"))) == 4, DE_FILORIG, ""))
		RecLock("SDE",.F.,.T.)
		dbDelete()
		MsUnLock()
		dbSkip()
	EndDo
		
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga o arquivo de Livros Fiscais (SF3)                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MaFisAtuSF3(2,"E",SF1->(RecNo()))
    
   	MaAtuSB6("SD1",2,.F.)
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga Lançamentos Contábeis                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF1")
	CTB_Del()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga Ordem de Serviço                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Iif(!Empty(SF1->F1_NUMOS),SmDelOS(SF1->F1_NUMOS),)

	dbSelectArea("SF1")
	dbGoto(nRecSF1)
	RecLock("SF1",.F.,.T.)
	dbDelete()
	MsUnlock()

	dbSelectArea("SD1")
	
	For nx := 1 to Len(aRecSD1)
		dbGoto(aRecSD1[nx])
		If !Empty(SD1->D1_NUMPED)
			AADD(aPedido,{SD1->D1_FILPED,SD1->D1_NUMPED})
		EndIf
		
		// Se o documento de entrada já tiver sido cancelado, nao processar 
		If SF1->F1_STATUS <> "2"
			lRet := M2M040AvalNF(2,"SD1") .Or. lRet
			lRet := M2M040AvalNF(3,"SD1") .Or. lRet
		Endif
		
		// Reposicionar o registro da SD1
		dbSelectArea("SD1")
		dbGoto(aRecSD1[nx])
		RecLock("SD1",.F.,.T.)
		dbDelete()
		MsUnlock()
	Next nx

	//Inplementação para controle do NSU - por Daniel Matos - 05/06/08
	//Dialog para digitar a observação	
	If cPaisLoc == "BRA" .And. lDeleta .And. GetMV("Mv_Estado") == "SC"
		DlgNSUMot(SF1->F1_SERIE+SF1->F1_DOC)
	EndIf
Endif		

If lRet
	SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndIf

StatusPC(aPedido)

Return

/*/{Protheus.doc} AtuCadPrd
Atualiza o último preço de compra do Produto
@author Felipe Leno
@since 31/07/2012
/*/
Static Function AtuCadPrd()
Local nUPRC	     := 0
Local aInfo      := {}
//------------------------------------------------------------------------------------------------
//Pesquisa o produto e verifica se a TES está configurada para atualizar ultimo preço de compra
//Adicionado tratamento para atualizar o preço de compras somente somente das nf do tipo normal.
//------------------------------------------------------------------------------------------------
If dbSeek(xFilial("SB1")+SD1->D1_CODPROD)

	If dDataBase() >= SB1->B1_UCOM .And. Posicione("SF4",1,SD1->D1_TES,"F4_UPRC") <> "2" .And. M->F1_TIPO == "1"
		//-----------------------------------------------------------------------------------------
		//Caso o parâmetro MV_ULTPRST esteja como .T., soma o valor de ICMS ST no ult. prc. compra
		//-----------------------------------------------------------------------------------------
		If(GetMv("MV_ULTPRST") .And. SD1->D1_ICMSRET>0)
			nUPRC:= SD1->(D1_PRCUNI+D1_ICMSRET/D1_QUANT)
		Else
			nUPRC:= SD1->D1_PRCUNI
		EndIf
		//Grava
		aAdd(aInfo, {"B1_UCOM", dDataBase()})
		aAdd(aInfo, {"B1_UPRC", nUPRC})
	EndIf

	If Posicione("SF4",1,SD1->D1_TES,"F4_ATUORIG") == "1"
		aAdd(aInfo, {"B1_FCICOD", SD1->D1_FCICOD})
		aAdd(aInfo, {"B1_ORIGEM", Left(SD1->D1_CLASFIS, 1)})
	EndIf
	
	If Len(aInfo) > 0
		RecLock("SB1",.F.)
		AEval(aInfo, {|aLine| SB1->(&(aLine[1]) := aLine[2])})
		MsUnlock()
	EndIf
EndIf


Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2M040AvalNF³ Autor ³ Edson Maricate      ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao dos arquivos atualizados pela gravacao   ³±±
±±³          ³da Nota Fiscal de Entrada                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2M040AvalNF(nOpcx,cAlias)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpcx : Opcao - 1 Inclusao , 2 Estorno, 3 Exclusao          ³±±
±±³          ³cAlias: Alias do Arquivo de Notas Fiscais                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   							  				      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M2M040AvalNF(nOpcx,cAlias)
Local lRet      := .F.
Local aArea	    := GetArea()
Local aAreaSD1  := {}
Local nQtde     := 0
Local cFilEnt   := xFilial("SC7")
Local cMsExp

//Verifica filial de entrega do pedido de compra
dbSelectArea("SC7")
dbSetOrder(1)
If dbSeek((cAlias)->D1_FILPED+(cAlias)->D1_NUMPED)
	cFilEnt := SC7->C7_FILENT
EndIf

SF4->(dbSetOrder(1))
SF4->(dbSeek(xFilial("SF4")+(cAlias)->D1_TES))

Do Case
	Case nOpcx==1
	    //Na geracao de nota fiscal a partir de remito nao atualizar SB2, pois
	    //ja foi realizado pelo proprio remito(Localizacoes)
		If	(cPaisLoc == "BRA") .Or. (cPaisLoc <> "BRA"			.And.;
		                              (Empty((cAlias)->D1_REMITO)	.And.;
		                               Empty((cAlias)->D1_SERIREM)))	

           
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Atualiza os saldos em estoque                        ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If SF4->F4_ESTOQUE == "1" .And. (cAlias)->(SmAtuEst(D1_CODPROD, D1_LOCAL, D1_LOTE, D1_DTVALID, D1_DTFABRI, D1_DTDIGIT, D1_NUMSEQ, D1_QUANT, cFilEnt))
			  lRet := .T.
		   EndIf                     
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Carrega arrays para geração da Ordem de Serviço.     ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If SF4->F4_GEROS == "1"
				cCliente:= Iif(Empty(cCliente),SD1->D1_PESSOA,cCliente)
				Aadd(aIteOS,{SD1->D1_CODPROD,SD1->D1_DESCRI})
				lGerOs	 := .T.
		   EndIf
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Baixa o Pedido de Compras                            ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   dbSelectArea("SC8")
		   dbSetOrder(1)
		   If dbSeek((cAlias)->D1_FILPED+(cAlias)->D1_NUMPED+(cAlias)->D1_ITEMPC)
			  nQuantPC := MIN(SC8->C8_QUANT-SC8->C8_QUJE,(cAlias)->D1_QUANT)
			  RecLock("SC8",.F.)
			  SC8->C8_QUJE += nQuantPC
			  MsUnlock()
			  SD1->D1_QTDPC := nQuantPC
			  If SF4->F4_ESTOQUE == "1" .And. SMSeekSB2(SC8->C8_CODPROD,SC8->C8_LOCAL,cFilEnt,"",StoD(""))
			  	 cMsExp := SB2->B2_MSEXP
				 RecLock("SB2",.F.)
				 SB2->B2_SALPC -= nQuantPC
				 SB2->B2_MSEXP := cMsExp
				 MsUnlock()
			  EndIf
		   EndIf		   
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a Qtde. classificada do Remito              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                     
			nQtde  := (cAlias)->D1_QUANT			
			aAreaSD1 := SD1->(GetArea())
			dbSelectArea("SD1")
			dbSetOrder(1)
			If dbSeek(xFilial("SD1")+(cAlias)->D1_REMITO+(cAlias)->D1_SERIREM+;
			          (cAlias)->D1_PESSOA+"4"+(cAlias)->D1_ITEMREM)

				RecLock("SD1",.F.)
				SD1->D1_QTDCLAS += nQtde
				MsUnLock()
			EndIf
			SD1->(RestArea(aAreaSD1))
		EndIf		   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Baixa a Quantidade devolvida (Devolucao)             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (SF1->F1_TIPO == "2").or.(SF1->F1_TIPO $ "1|4".And.(SF4TIPOD((cAlias)->D1_TES)=="D"))
			dbSelectArea("SD2")
			dbSetOrder(1)
			If dbSeek(xFilial("SD2")+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_PESSOA+"1"+SD1->D1_ITEMORI)
			RecLock("SD2",.F.)
			SD2->D2_QTDDEV += SD1->D1_QUANT
			MsUnlock()
			EndIf
		EndIf
	Case nOpcx == 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Baixa a Quantidade devolvida (Devolucao)             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (SF1->F1_TIPO == "2").or.(SF1->F1_TIPO $ "1|4".And.(SF4TIPOD((cAlias)->D1_TES)=="D"))
			dbSelectArea("SD2")
			dbSetOrder(1)
			If dbSeek(xFilial("SD2")+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_PESSOA+"1"+SD1->D1_ITEMORI)
			RecLock("SD2",.F.)
			SD2->D2_QTDDEV -= SD1->D1_QUANT
			MsUnlock()
			EndIf
		EndIf 
		
		If	(cPaisLoc == "BRA") .Or. (cPaisLoc <> "BRA"			.And.;
		                              (Empty((cAlias)->D1_REMITO)	.And.;
		                               Empty((cAlias)->D1_SERIREM)))			
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Atualiza os saldos em estoque                        ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If SF4->F4_ESTOQUE == "1" .And. (cAlias)->(SmAtuEst(D1_CODPROD, D1_LOCAL, D1_LOTE, D1_DTVALID, D1_DTFABRI, D1_DTDIGIT, D1_NUMSEQ, -D1_QUANT, cFilEnt))
			  //Grava o movimento de saída, para não perder o log
			  SmNFLogMV("SD1", "1", (cAlias)->D1_DTDIGIT, (cAlias)->D1_QUANT, 1)
			  //Grava o movimento de entrada, para não prejudicar a história do log
			  SmNFLogMV("SD1", "2", dDataBase, (cAlias)->D1_QUANT, 2)
			  lRet := .T.
		   EndIf
		   
	       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Estorna o Pedido de Compras                          ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   dbSelectArea("SC8")
		   dbSetOrder(1)
		   If dbSeek((cAlias)->D1_FILPED+(cAlias)->D1_NUMPED+(cAlias)->D1_ITEMPC)
			  RecLock("SC8",.F.)
			  SC8->C8_QUJE -= (cAlias)->D1_QTDPC
			  MsUnlock()
			  If SF4->F4_ESTOQUE == "1" .And. SMSeekSB2(SC8->C8_CODPROD,SC8->C8_LOCAL,cFilEnt,"",StoD(""))
			  	 cMsExp := SB2->B2_MSEXP
				 RecLock("SB2",.F.)
				 SB2->B2_SALPC += (cAlias)->D1_QTDPC
				 SB2->B2_MSEXP := cMsExp
				 MsUnlock()
			  EndIf

			  SD1->(RecLock("SD1",.F.))
			  SD1->D1_QTDPC 	:= 0
			  SD1->D1_FILPED	:= ""
			  SD1->D1_NUMPED	:= ""
			  SD1->D1_ITEMPC	:= ""
			  SD1->(MsUnlock())

		   EndIf  
		   
		Else
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Atualiza a Qtde. classificada do Remito              ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                     
		   nQtde  := (cAlias)->D1_QUANT			
		   aAreaSD1 := SD1->(GetArea())
		   dbSelectArea("SD1")
		   dbSetOrder(1)
		   If dbSeek(xFilial("SD1")+(cAlias)->D1_REMITO+(cAlias)->D1_SERIREM+;
		             (cAlias)->D1_PESSOA+"4"+(cAlias)->D1_ITEMREM)

		  	  RecLock("SD1",.F.)
			  SD1->D1_QTDCLAS -= nQtde
			  MsUnLock()
		   EndIf
		   SD1->(RestArea(aAreaSD1))				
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
±±³Fun‡…o    ³M2M040RObj³ Autor ³ Edson Maricate        ³ Data ³20.02.2002³±±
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
Function M2M040RObj(aObj)
Local nx

For nx := 1 to Len(aObj)
	aObj[nx]:Refresh()
Next

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040Rfsh

Executa o Refresh da Tela

@author Edson Maricate
@since 21/02/2002
@version 1.0 
/*/
//-------------------------------------------------------------------
Function M2M040Rfsh(a040Var, l040Inclui)
Local aArea	:= GetArea()
Local nOperation
Local nValIrrf   := 0
Local oViewAct
Local oModel  := FWModelActive()

Default l040Inclui := .T.

If ValType(oModel) == "O" .And. oModel:GetId() == "SM2M040"

	oViewAct := FwViewActive()
	
	nOperation 	:= oModel:GetOperation()
	
	If 	!nOperation = MODEL_OPERATION_DELETE .And. !nOperation = MODEL_OPERATION_VIEW
		If !EMPTY(oModel:GetValue("SF1MASTER", "F1_PESSOA")) .AND. !EMPTY(oModel:GetValue("SD1DETAIL", "D1_CODPROD"))
			// Campos do folder Totais
			oModel:LoadValue("SF1TOTAIS", "TOT_VALMER", MaFisRet(,"NF_VALMERC"))
			oModel:LoadValue("SF1TOTAIS", "TOT_FRETE",  MaFisRet(,"NF_FRETE"))
			oModel:LoadValue("SF1TOTAIS", "TOT_VALDES", MaFisRet(,"NF_DESCONTO"))
			oModel:LoadValue("SF1TOTAIS", "TOT_DESPES", (MaFisRet(,"NF_DESPESA") + MaFisRet(,"NF_OUTDESP")))
			oModel:LoadValue("SF1TOTAIS", "TOT_IMPOST", MaFisRet(,"NF_TOTTAX"))
		
			nValIrrf := MaFisRet(,"NF_VALIRR")
			//Apenas subtrai do campo informativo de IRRF se não tiver sido retido do total da nota ainda
			If nValIrrf >= oModel:GetValue("SF1TOTAIS", "TOT_NOTA") .OR. IsIRRRet(oModel)
				nValIrrf := 0
			EndIf
			
			oModel:LoadValue("SF1TOTAIS", "TOT_VALDIR", MaFisRet(,"NF_TOTAL") - nValIrrf)
			
			oModel:LoadValue("SF1TOTAIS", "TOT_NOTA", MaFisRet(,"NF_TOTAL"))
	
			// Campos do folder desconto/frete/despesa
			oModel:LoadValue("SF1DESCON", "DES_VALDES", MaFisRet(,"NF_DESCONTO"))
			oModel:LoadValue("SF1DESCON", "DES_FRETE",  MaFisRet(,"NF_FRETE"))
			oModel:LoadValue("SF1DESCON", "DES_DESPOU", MaFisRet(,"NF_OUTDESP"))
			oModel:LoadValue("SF1DESCON", "DES_DESPES", MaFisRet(,"NF_DESPESA"))
			oModel:LoadValue("SF1DESCON", "DES_TOTDES", (MaFisRet(,"NF_FRETE") + MaFisRet(,"NF_DESPESA") + MaFisRet(,"NF_OUTDESP")) )
					
			If !EMPTY(oModel:GetValue("SE2FINANC", "FIN_COND"))
				MVC040DUPL()
			EndIf
	
		If Valtype(oViewAct) == "O"
			If oViewAct:lActivate	
				oViewAct:Refresh()
			EndIf
		EndIf
							
		EndIf				
	EndIf
Else	
	//If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
		a040Var[VALMERC] := MaFisRet(,"NF_VALMERC")
		a040Var[VALDESC] := MaFisRet(,"NF_DESCONTO")
		a040Var[FRETE]	 := MaFisRet(,"NF_FRETE")
		If l040Inclui
		a040Var[TOTPE]	 := MaFisRet(,"NF_TOTAL")
		Else
			a040Var[TOTPE] := SF1->F1_VALBRUT
		EndIf
		a040Var[VALDESP] := MaFisRet(,"NF_DESPESA")
		a040Var[OUTDESP] := MaFisRet(,"NF_OUTDESP")
		a040Var[SEGURO]  := MaFisRet(,"NF_SEGURO")
		a040Var[VALIRRF] := MaFisRet(,"NF_VALIRR")
		a040Var[TOTF1]	 := a040Var[VALDESP]+a040Var[OUTDESP]
		a040Var[TOTF3]	 := a040Var[FRETE]+a040Var[SEGURO]+a040Var[TOTF1]
		//Apenas subtrai do campo informativo de IRRF se não tiver sido retido do total da nota ainda
		a040Var[TOTIRRF] := a040Var[TOTPE]-Iif(a040Var[VALIRRF]==0 .Or. IsIRRRet(),0,a040Var[VALIRRF])
	/*ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 	
		a040Var[VALMERC]:= MaFisRet(,"NF_VALMERC")
		a040Var[VALDESC]:= MaFisRet(,"NF_DESCONTO")
		a040Var[FRETE]	:= MaFisRet(,"NF_FRETE")
		a040Var[TOTPE]	:= MaFisRet(,"NF_TOTAL")
		a040Var[VALDESP]:= MaFisRet(,"NF_DESPESA")
		a040Var[TOTF1]	:= a040Var[VALDESP]
		a040Var[TOTF3]	:= a040Var[FRETE]+a040Var[VALDESP]
	EndIf*/
EndIf

RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} IsIRRRet
Retorna se o imposto de renda já foi retido do total da nota
@author Felipe Leno
@since 15/08/2012
/*/
//-------------------------------------------------------------------	
Static Function IsIRRRet(oModelAct)
Local aArea      := GetArea()
Local aAreaSF4   := SF4->(GetArea())
Local aHeader
Local aCols
Local cCodTes    := ""
Local nI         := 1
Local lRet       := .F.
Local lContinua  := .T.
Local oModelGrid
Local nLinAtu

Default oModelAct	:= FwModelActive()

If ValType(oModelAct) == "O" .And. oModelAct:GetId() == "SM2M040"
	
	oModelGrid	:= oModelAct:GetModel("SD1DETAIL")
	nLinAtu		:= oModelGrid:GetLine()
	
	DBSelectArea("SF4")
	SF4->(DbSetOrder(1))
	
	For nI := 1 to oModelGrid:Length()
		oModelGrid:GoLine(nI)
		
		//Verifica o código da TES do produto
		cCodTes := oModelGrid:GetValue("D1_TES")
		If SF4->(DBSeek(xFilial("SF4")+cCodTes))
			//Verifica se há calculo de IR, se houver, valida se retem no total
			If(SF4->F4_CALCIRR == "1") //Se calcula IRR
				If(SF4->F4_RETIRR == "1") //Se retem IRR
					lRet := GetMv("MV_TIPORET") == "1"
				EndIf
				Exit
			EndIf
		EndIf							
	Next
				
	oModelGrid:GoLine(nLinAtu)
	
Else
	aHeader := oGetDados:aHeader
	aCols := oGetDados:aCols
	
	DBSelectArea("SF4")
	While lContinua .And. nI<=Len(aCols)
		//Verifica o código da TES do produto
		cCodTes:= aCols[nI][aScan(aHeader,{|x| Alltrim(x[2]) == "D1_TES" })]
		If(DBSeek(xFilial("SF4")+cCodTes))
			//Verifica se há calculo de IR, se houver, valida se retem no total
			If(F4_CALCIRR=="1") //Se calcula IRR
				If(F4_RETIRR=="1") //Se retem IRR
					//Se o mv_TIPORET==1, já reteve do total
					lRet := GetMv("MV_TIPORET")=="1" 
				EndIf
				lContinua:= .F.
			EndIf
		EndIf
		nI++
	EndDO
EndIf
RestArea(aAreaSF4)
RestArea(aArea)

Return lRet


Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M040CabOk³ Autor ³ Edson Maricate       ³ Data ³ 10.12.99 ³±±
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
Function M2M040CabOk(oMsmGet,lVisual)
Local cTipo
Local lRet 	:= .T.
aRelImp := MaFisRelImp("MT100",{"SF1","SD1"})

If cPaisLoc <> "BRA"
	M->F1_TIPO := "1"
EndIf

// Verificar campos obrigatorios na SF1
If !oMsmGet:ChkRequired()
	lRet := .F.
	oMsmGet:oBox:SetFocus()
Else
	Do Case
		Case M->F1_TIPO == "1"
			cTipo := "N"
		Case M->F1_TIPO == "2"
			cTipo := "D"
		Case M->F1_TIPO == "3"
			cTipo := "C"
		Case M->F1_TIPO == "4"
			cTipo := "B"			
		Case M->F1_TIPO == "6"
			cTipo := "I"
		Case M->F1_TIPO == "7"
			cTipo := "P"
	EndCase
	If !MaFisFound("NF")
		MaFisIni(M->F1_PESSOA,If(M->F1_TIPO$"2|4","C","F"),cTipo,Nil,aRelImp,,!lVisual)
		If cPaisLoc != "BRA"
		   MaFisAlt("NF_MOEDA",M->F1_MOEDA)
		   MaFisAlt("NF_TXMOEDA",M->F1_TXMOEDA)		   
		   MaFisAlt("NF_ESPECIE","NF ")		   		   		   
		EndIf   		
	EndIf
EndIf 

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040VFOLD

Executa o Refresh da Tela

@author Edson Maricate
@since 20/02/2002
@version 1.0 
/*/
//-------------------------------------------------------------------
Function M2M040VFOLD(cReferencia, xValor, lRefre)

Local aArea	   	:= GetArea()
Local cModel   	:= ""
Local oModel 	:= FWModelActive()
Local cPessoa	:= ""
Local oModelAct

Private oView 	:= FWViewActive()

Default lRefre	:= .T.

If oModel:GetId() == "SM2M040"
	cModel     := "SD1DETAIL"
	cPessoa    := M->F1_PESSOA
ElseIf oModel:GetId() == "SM2M030"
	cModel     := "SC8DETAIL"
	cPessoa    := M->C7_PESSOA
EndIf

If !Empty(cModel)
	oModelAct  := oModel:GetModel(cModel)
	
	If MaFisFound("NF") .And. !(MaFisRet(,cReferencia) == xValor)
		
		MaFisAlt(cReferencia, xValor)
		MaFisToCols(oModelAct:aHeader, oModelAct:aCols,, "MT100")
		VldItsSD1()
		
		//---------------------------------------------------------------------
		//Caso tenha sido alterado o desconto, verifica todas as % de desconto
		//---------------------------------------------------------------------
		If(AllTrim(cReferencia) == "NF_DESCONTO")
			DescPercen(oModelAct, cModel)
		EndIf
		
		If lRefre .And. IsInCallStack({"SM2M040"})
			Eval(bRefresh)
			Eval(bGDRefresh)
		EndIf
	EndIf
Else	
	If MaFisFound("NF") .And. !(MaFisRet(,cReferencia)==xValor)
		MaFisAlt(cReferencia,xValor)
		MaFisToCols(oGetDados:aHeader,oGetDados:aCols,,"MT100")
		
		VldItsSD1()
		//---------------------------------------------------------------------
		//Caso tenha sido alterado o desconto, verifica todas as % de desconto
		//---------------------------------------------------------------------
		If(AllTrim(cReferencia)=="NF_DESCONTO")
			DescPercen(oGetDados:aHeader,oGetDados:aCols)
		EndIf
		
		If lRefre
			Eval(bRefresh)
			Eval(bGDRefresh)
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M2M040Financ³Rev  ³ Edson Maricate        ³ Data ³06.02.2002 ³±±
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
Function M2M040Financ(cCondicao, oDlg, lVisual, aRecSE2, nPosX, lWhenGet, cCodCat, aRecSE1)

Local aTemp		:= {{"","","",CTOD("  /  /  "),0,""}}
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
Local aAuxCombo1:= {"1","2","3","4","5"}
Local aRec      := IIF(SF1->F1_DUPCRED == "1", aRecSE1 , aRecSE2 )
Local cTable    := IIF(SF1->F1_DUPCRED == "1", "SE1" , "SE2" )
Local oTH       := TableHash():New(cTable)
Local aCombo1	:= { STR0027 ; //"1=Corrente"
					,"2=" + GetMV("MV_MOEDA2") ;  
					,"3=" + GetMV("MV_MOEDA3") ;
					,"4=" + GetMV("MV_MOEDA4") ;
					,"5=" + GetMV("MV_MOEDA5") }


cCodCat	:= oTH:CriaVar("CODCAT")
bDoRefresh	:= {||  M2M040Dupl(If(M->F1_TIPO<>"2",Round(MaFisRet(,"NF_BASEDUP"),  2),0),Val(cMoedaCor),M->F1_EMISSAO,cCondicao,@aTemp,oList,@oNatu,@oDescri,@oCond,@oMoeda,@cCodCat)}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array com as duplicatas qdo. for visual      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVisual
	dbSelectArea("SE6")
	dbSetOrder(1)
	If dbSeek(xFilial("SE6")+cCondicao)
		cDescri := SE6->E6_DESCRI
	EndIf
	
	dbSelectArea (cTable)
	
	If !Empty(aRec)
		oTH:Goto(aRec[1])
		aTemp := {}
		cCodCat	:= oTH:Get("CODCAT")
		cMoedaCor	:= oTH:Get("MOEDA")
		For nX	:= 1 To Len(aRec)
			dbGoto(aRec[nX])
			If oTH:Get("TIPO") = '1'
				aAdd(aTemp, oTH:Get("{NUM, SERIE, PARCELA, VENCTO, VALOR, DESCRI}"))
			EndIf
		Next nX
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para alterar valor da Duplicata     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MaFisFound("NF")
		cCodCat := Space(10)
		
		lDoVisual := IIF(MaFisRet(,"NF_BASEDUP")>0.And.M->F1_TIPO<>"2",.T.,.F.)
		dbSelectArea("SE6")
		dbSetOrder(1)
		If dbSeek(xFilial("SE6")+cCondicao)
			cDescri := SE6->E6_DESCRI
		Else
			cDescri := ""
		EndIf
		If !Empty(aRec)
			oTH:Goto(aRec[1])
			aTemp := {}
			cCodCat	:= oTH:Get("CODCAT")
			cMoedaCor	:= oTH:Get("MOEDA")
			For nX	:= 1 To Len(aRec)
				dbGoto(aRec[nX])
				If oTH:Get("TIPO") = '1'
					aAdd(aTemp,oTH:Get("{ NUM, SERIE, PARCELA, VENCTO, VALOR, DESCRI}"))
				EndIf
			Next nX
		EndIf
	EndIf
EndIf

@ 05,04  SAY STR0029 Of oDlg PIXEL SIZE 39 ,9  //"Condicao"
@ 04,31  MSGET oCond VAR cCondicao  PICTURE "@!";
	When M2M040Cond(@cCondicao,oDescri,@cDescri) .And. lDoVisual .And.MaFisFound("NF") ;
	Valid Vazio().Or.(M2M040Cond(cCondicao,@oDescri,@cDescri, @aTemp) .And. If(!lVisual,Eval(bDoRefresh),.T.) ) ;
	OF oDlg PIXEL SIZE 22 ,9
// --------------------------------------------------------------
// Cria a consulta padrão para o objeto
// --------------------------------------------------------------
FstLookUp("SE6", cCondicao, oCond)

@ 19,04  SAY STR0085 Of oDlg PIXEL SIZE 19 ,9  //"Descr."
@ 18,31  MSGET oDescri VAR cDescri  PICTURE "@!" When .F. OF oDlg PIXEL SIZE 54 ,9	

@ 33,04  SAY STR0030 Of oDlg PIXEL SIZE 41 ,9  //"Categoria"
@ 33,31  MSGET oNatu VAR cCodCat  PICTURE "@!";//"SED" ;
		When lDoVisual .And. MaFisFound("NF") ;
		VALID Vazio(cCodCat).Or.(IIF(M->F1_DUPCRED == "1", SMVldCat(cCodCat,"1") , SMVldCat(cCodCat,"2")) .And. ValidCat()) OF oDlg PIXEL SIZE 54,9
// --------------------------------------------------------------
// Cria a consulta padrão para o objeto
// --------------------------------------------------------------
FstLookUp("ED2", cCodCat, oNatu)

If cPaisLoc == 	"BRA"
   cCombo1 := cMoedaCor	
   @ 48,04  SAY STR0031 Of oDlg PIXEL SIZE 30,09 //"Moeda"
   @ 47,31  MSCOMBOBOX oMoeda VAR cCombo1 ITEMS aCombo1 SIZE 50 ,90 ;
            WHEN lDoVisual .And. MaFisFound("NF") ;
            VALID M2M040Combo(@cMoedaCor,aCombo1,cCombo1,aAuxCombo1).And.If(!lVisual,Eval(bDoRefresh),.T.) OF oDlg PIXEL
EndIf

oList := TWBrowse():New( 4,95,nPosX,54,,{STR0032,STR0033,STR0034,STR0035,STR0036,STR0042},,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,, )  //"Numero"###"Serie"###"Parc."###"Vencto"###"Valor"###"Descrição"
oList:SetArray(aTemp)
oList:bLDblClick := {||M040EditDupl(oList ,aTemp ,lVisual )}
oList:bLine := {|| M2M040Line(oList,aTemp) }
oList:lAutoEdit	:= !lVisual

If !Empty(cCondicao) .And. MaFisFound("NF")
	M2M040Cond(cCondicao,@oDescri,@cDescri)
	If !lVisual
		Eval(bDoRefresh)
	EndIf
EndIf

Return oList

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M2M040Dupl³ Rev   ³ Edson Maricate        ³ Data ³07.08.2001 ³±±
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
Static Function M2M040Dupl(nBaseDup,nMoeda,dConvert,cCondicao,aRet,oList,oNatu,oDescri,oCond,oMoeda,cCodCat)

Local aVenc		:= {}
Local a103Cnd2  := {}
Local nX		:= 0
Local nValor	:= 0
Local nValIpi	:= 0
Local nValSol	:= 0
Local nTotDup 	:= 0
Local cParcela	:= "" 
Local cDescri  := Criavar("SE2","E2_DESCRI")

DEFAULT cCodCat := ""

If !Empty(cCondicao) .And. nBaseDup> 0 .And. M->F1_TIPO <> "2"
	nValor 	:= 	xMoeda(nBaseDup,1,nMoeda,dConvert)
	nValIpi := 	xMoeda(MaFisRet(,"NF_VALIPI"),1,nMoeda,dConvert)
	nValSol	:= 	xMoeda(MaFisRet(,"NF_VALSOL"),1,nMoeda,dConvert)
	aVenc	:= 	Condicao(nValor,cCondicao,nValIpi,M->F1_EMISSAO,nValSol)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se condicao de pagamento e' valida          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aVenc)==0
		aVenc:={{Ctod("  /  /  "),0}}
	EndIf	
	cParcela:= IIF(Len(aVenc)>1,"01","  ")
	If Len(aRet) > 0 .And. !Empty(aRet[1,4]) .And. Len(aVenc) == Len(aRet)
		For nX := 1 To Len(aRet)  
			aVenc[nX][1] := aRet[nX][4]
		Next
	EndIf
	aRet := {}
	For nX := 1 To Len(aVenc)
		If nX == Len(aVenc)
			aADD(aRet,{M->F1_DOC,M->F1_SERIE,cParcela,aVenc[nX][1],NoRound(nValor-nTotDup,2),cDescri})
		Else
			aADD(aRet,{M->F1_DOC,M->F1_SERIE,cParcela,aVenc[nX][1],aVenc[nX][2],cDescri})
			nTotDup += aVenc[nx][2]
		EndIf
		cParcela := IIF(cParcela=="  ","01",SmParcela(cParcela))
	Next nX
Else
	aRet := {{"      ","   "," ",CTOD("  /  /  "),0,""}}
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array utilizado na geracao das duplicatas    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDupl	:= aClone(aRet)

If cPaisLoc == "BRA"
   oMoeda:Refresh()
EndIf   
oNatu:Refresh()
oDescri:Refresh()
oCond:Refresh()
oList:SetArray(aRet)
oList:bLine := {|| M2M040Line(oList,aRet) }
oList:Refresh()

Return aRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M2M040Cond³ Rev   ³ Edson Maricate        ³ Data ³07.02.2002 ³±±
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
Static Function M2M040Cond(cCondicao,oDescri,cDescri, aTemp)
Local lRet := Empty(cCondicao).Or.SE6->(dbSeek(xFilial("SE6")+cCondicao))

If lRet
	If SE6->(dbSeek(xFilial("SE6")+cCondicao))
		cDescri	:= SE6->E6_DESCRI
	Else
		cDescri := ""
	EndIf
	oDescri:Refresh()
Else
	cDescri	:= ""
	oDescri:Refresh()
EndIf

If ValType(aTemp) == "A"
	aSize(aTemp, 0)
	aAdd(aTemp, {"","","",CTOD("  /  /  "),0,""})
EndIf

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M040EditDupl³ Autor ³ Edson Maricate      ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Permite a edicao doa valores das duplicatas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M040EditDupl( oList ,aTemp ,lVisual )
Local dVenctoAnt	:= aTemp[oList:nAT][4]
Local dVencto		:= dVenctoAnt
Local nValorAnt	:= aTemp[oList:nAT][5]
Local nValor		:= nValorAnt
Local nDescriAnt	:= Criavar("SE2","E2_DESCRI")
Local nDescri		:= nDescriAnt

If M->F1_TIPO <> "2" .AND. ! lVisual

	If oList:nColPos == 4
		MaFisEditCell(@dVencto,oList,'',4,'M040VldDupl(1)')
	EndIf

	If oList:nColPos == 5
		MaFisEditCell(@nValor,oList,"@E 99,999,999,999.99",5,'M040VldDupl(2)')
	EndIf 
	
	If oList:nColPos == 6
		MaFisEditCell(@nDescri,oList,'',6,'M040VldDupl(3)')
	EndIf                                                      

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o array utilizado na geracao das duplicatas    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDupl	:= aClone(aTemp)
	
EndIf	

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M040VldDupl³ Autor ³ Edson Maricate       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida os dados digitados pelo usuario na Duplicata         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M040VldDupl(nCpo)
Local lRet	:= .T.

Do Case
Case nCpo == 1
	If M->CELL < M->F1_EMISSAO
//		"   ",1,"A100DATADU")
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M040Line³ Autor ³  Edson Maricate       ³ Data ³05.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a linha de Dados da DoContabil.                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M040Line(oList,aTemp)
Local aRet:= {aTemp[oList:nAt][1],;
	aTemp[oList:nAt][2],;
	aTemp[oList:nAt][3],;
	aTemp[oList:nAt][4],;
	TransForm(aTemp[oList:nAt][5],"@E 99,999,999,999.99"),;
	aTemp[oList:nAt][6]}
Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M040Combo³Autor³ Edson Maricate         ³ Data ³21.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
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
Function M2M040Combo(cVariavel,aCombo,cCombo,aReferencia)

Local nPos	:= aScan(aCombo,cCombo)

If nPos > 0
	cVariavel	:= aReferencia[nPos]
EndIf


Return (nPos>0)

//-----------------------------------------------------------------------
/*/{Protheus.doc} M2M040SELPCI

Tela de importacao de Pedidos de Compra por Item.

@author Edson Maricate
@since 08/02/2002
@version 1.0
@obs 19/05/2008 - Daniel Matos - Tratar a validação dos campos de origem na validação da linha do grid.
/*/
//-----------------------------------------------------------------------
Function M2M040SelPCI(oGetDados)

Local cSeek
Local n				:= 0
Local nOpca 		:= 0
Local aArea			:= GetArea()
Local aAreaSC8		:= SC8->(GetArea())
Local aAreaSC7		:= SC7->(GetArea())
Local nFreeQt		:= 0
Local aArrSldo		:= {}
Local aArrayF4		:= {}
Local nPosPRD		:= 0
Local nPosFIL		:= 0
Local nPosPDD		:= 0
Local nPosITM		:= 0
Local nPosQTD		:= 0
Local cVar			:= ""
Local nSavQual
Local aCab, aNew, nAuxNew
Local lRet103Vpc    := .T.
Local lRet          := .F.
Local oQual
Local oDlg 

Local nAuxCNT 		:= 0
Local cFilCod       := IIf(Empty(xFilial("SC7")),cFilAnt,xFilial("SC7"))
Local lVazio        := .T.
Local lGeraList     := .T.
Local nItem         := 0
Local aAuxC7
Local oModelAct     := FwModelActive()

If ValType(oModelAct) == "O" .And. oModelAct:GetId() == "SM2M040"
	lRet := MVC040SelPCI(oModelAct)
Else
	n				:= oGetDados:nAT
	nPosPRD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_CODPROD" })
	nPosFIL		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_FILPED" })
	nPosPDD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_NUMPED" })
	nPosITM		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_ITEMPC" })
	nPosQTD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_QUANT" })
	cVar			:= oGetDados:aCols[n][nPosPrd]

	If MaFisFound('NF')
		If M->F1_TIPO $ '1|2|4'
			dbSelectArea("SC7")
			dbSetOrder(4)
			dbSeek(cFilAnt)
			
			While !SC7->(Eof()) .And. SC7->C7_FILENT == cFilAnt
			    
				//Não aparece o PDC bloqueado - por Daniel Matos - 24/10/08
				If SC7->C7_STATUS == "4"
					dbSelectArea("SC7")			
					dbSkip()
					Loop
				EndIf
	
				dbSelectArea("SC8")
				dbSetOrder(6)
				cSeek := SC7->C7_FILIAL+SC7->C7_NUMPED+M->F1_PESSOA
				dbSeek(cSeek)
	
				If !Eof()
					lVazio := .F.
				
					cCond := "C8_FILIAL+C8_NUMPED+C8_PESSOA"
	
					While !Eof() .And. cSeek == &(cCond)
						nFreeQT := 0
						lGeraList:=.T.
						For nAuxCNT := 1 To Len( oGetDados:aCols )
							  If	(oGetDados:aCols[ nAuxCNT,nPosPRD ] == C8_CODPROD) .And. ;
									(oGetDados:aCols[ nAuxCNT,nPosFil ] == C8_FILIAL) .And. ;
									(oGetDados:aCols[ nAuxCNT,nPosPDD ] == C8_NUMPED) .And. ;
									(oGetDados:aCols[ nAuxCNT,nPosITM ] == C8_ITEM) .And. ;
									!ATail( oGetDados:aCols[ nAuxCNT ] ) .And. ;
									oGetDados:aCols[nAuxCNT][Len(oGetDados:aHeader)+1] == .F.//daniel
								lGeraList:=.F.	
								nFreeQT += oGetDados:aCols[ nAuxCNT,nPosQTD ]
							EndIf
						Next         
					    If ((nFreeQT := (C8_QUANT-C8_QUJE-nFreeQT)) > 0)
						    AAdd( aArrayF4,{	SC8->C8_NUMPED,;
							    				SC8->C8_ITEM,;
											    TransForm(nFreeQT,PesqPict("SC8","C8_QUANT")),;
											    DTOC(SC8->C8_DATPRF),;
											    Substr(C8_CODPROD,1,15),;
											    Substr(C8_DESCRI,1,20),;
											    TransForm(SC8->C8_PRCUNI,PesqPict("SC8","C8_PRCUNI")) ,;
											    DTOC(SC7->C7_EMISSAO) ,;
											    SC8->C8_LOCAL,;
											    SC8->C8_OBS,;
											    SC7->C7_IDTXT} )
	
							AAdd( aArrSldo,{nFreeQT,RecNo()} )
					    EndIf
						dbSkip()
					EndDo
				EndIf
			
				SC7->(dbSkip())
			EndDo		
	
			If !lVazio
				If !Empty(aArrayF4)
						
					DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0037 PIXEL //"Selecione o Pedido de Compras"
	
					If ALLTRIM(GETMV("MV_ARQBALA")) != "" // Caso o usuário utilize importação de balança, apresentar coluna com o ID do pedido.
						aCab := {STR0032,STR0038,STR0039,STR0040,STR0041,STR0042,STR0043,STR0044,STR0045, STR0258, STR0257} //"Numero"###"Item"###"Saldo"###"Dt.Entrega"###"Produto"###"Descricao"###"Valor Unit."###"Emissao"###"Local"###"Observaçao"###"ID"
					Else
						aCab := {STR0032,STR0038,STR0039,STR0040,STR0041,STR0042,STR0043,STR0044,STR0045, STR0258} //"Numero"###"Item"###"Saldo"###"Dt.Entrega"###"Produto"###"Descricao"###"Valor Unit."###"Emissao"###"Local"###"Observaçao"
					EndIf
	
					oQual := TWBrowse():New( 29,3,245,82,,aCab,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
					oQual:SetArray(aArrayF4)
					oQual:bLine := { || aArrayF4[oQual:nAT] }
	
					If !Empty(cVar)
						@ 15  ,4   SAY STR0041 Of oDlg PIXEL SIZE 47 ,9	 //"Produto"
						@ 14  ,30  MSGET cVar PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
					Else
						@ 15  ,4   SAY STR0046 Of oDlg PIXEL SIZE 120 ,9  //'Selecione o Pedido de Compra'
					EndIf
	
					ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nSavQual:=oQual:nAT,nOpca:=1,oDlg:End()},{||oDlg:End()})
	
					If nOpca == 1
					
						nItem:=0
						Do Case
							Case Len(oGetDados:aCols) > 1 .And. !Empty(GDFieldGet("D1_CODPROD",Len(oGetDados:aCols),,oGetDados:aHeader,oGetDados:aCols))
								nItem := Len(oGetDados:aCols)
							Case Len(oGetDados:aCols) > 1 .And. Empty(GDFieldGet("D1_CODPROD",Len(oGetDados:aCols),,oGetDados:aHeader,oGetDados:aCols))
								nItem := Len(oGetDados:aCols)-1
							Case Len(oGetDados:aCols) == 1 .And. !Empty(GDFieldGet("D1_CODPROD",Len(oGetDados:aCols),,oGetDados:aHeader,oGetDados:aCols))
								nItem := Len(oGetDados:aCols)
						EndCase
						nItem++
					
						dbSelectArea("SC8")
						dbGoto(aArrSldo[nSavQual][2])
						M040SC8ToaCols(aArrSldo[nSavQual][2],nItem,aArrSldo[nSavQual][1],,oGetDados)
					EndIf
					Eval(bListRefresh)
					Eval(bDoRefresh)
				Else
					HELP(2,"SCANPED",STR0047,"") //"Nao existem pedidos em aberto para este Fornecedor/Produto"
				EndIf
			Else
				HELP(2,"SCANPED",STR0047,"") //"Nao existem pedidos em aberto para este Fornecedor/Produto"
			EndIf
		Else
			HELP(2,"TIPODOC",STR0048,"") //"Esta opcao so podera ser utilizada nos Documentos de Entrada Tipo NF Normal"
		EndIf
	Else
		HELP(2,"CABOK",STR0049,STR0050) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
	EndIf
EndIf

RestArea(aAreaSC8)
RestArea(aAreaSC7)
RestArea(aArea)
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M040PCSel   ³ Autor ³ Marcelo Custodio  ³ Data ³31.10.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exibe os pedidos de compra nao atendidos                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³First                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Daniel Matos ³19/05/08³      ³ Tratar a validação dos campos de origem³±±
±±³              ³        ³      ³ na validação da linha do grid.         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M040PCSel(oGetDados,a040Var,lMVC)

Local cSeek
Local n
Local nX        := 0
Local nOpca     := 0
Local aArea     := GetArea()
Local aAreaSC8  := SC8->(GetArea())
Local aAreaSC7  := SC7->(GetArea())
Local nFreeQt   := 0
Local aArrSldo  := {}
Local aArrayF4  := {}
Local nPosPRD
Local nPosPDD
Local nPosITM
Local nPosQTD
Local cVar
Local nSavQual
Local aCab, aNew, nAuxNew
Local bLine     := ""
Local oModelAct := FwModelActive()
Local oModelSD1

Local oOk       := LoadBitMap(GetResources(), "LBOK")
Local oNo       := LoadBitMap(GetResources(), "LBNO")

Local oQual
Local oDlg

Local nAuxCNT   := 0
Local cA100For  := ""
Local cFornecedor := ""
Local cCodFil   := xFilial("SC8")
Local cFilSF1   := xFilial("SF1")
Local lGeraList := .T.

Default a040Var := {}

If ValType(oModelAct) == "O" .And. oModelAct:GetId() == "SM2M040"

	oModelSD1 := oModelAct:GetModel("SD1DETAIL")

	If MaFisFound('NF')
		If M->F1_TIPO $ '1|4'
			dbSelectArea("SA1")
			dbSetOrder(1)
			dbSeek(xFilial("SA1")+M->F1_PESSOA)
			cFornecedor := SA1->A1_NOME  //Seleciona Fornecedor
			cA100For    := M->F1_PESSOA

			//Filtra os pedidos com a mesma filial, filial de entrega, fornecedor e nao apresenta os pedidos bloqueados
			DbSelectarea("SC7")
			DbSetOrder(3) //C7_FILIAL+C7_PESSOA+C7_NUMPED
			cFilter := " C7_FILIAL == '" + xFilial("SC7") + "' .And. "
			cFilter += " C7_PESSOA == '" + M->F1_PESSOA + "' .And. "
			cFilter += " C7_FILENT == '" + cFilAnt + "' .And. "
			cFilter += " C7_STATUS != '" + "4" + "'"

			dbSetFilter({||&cFilter},cFilter)
			dbGoTop()

			While !Eof()

				dbSelectArea("SC8")
				dbSetOrder(1)
				dbSeek(SC7->C7_FILIAL+SC7->C7_NUMPED)

				while SC8->(!Eof() .And. C8_FILIAL == SC7->C7_FILIAL .And. C8_NUMPED == SC7->C7_NUMPED)//Filtra os itens do pedido
					//Verifica se todos os itens tenham sido atendidos, se o pedido
					//estiver completamente atendido este nao e adicionado ao aArrayF4
					If(SC8->C8_QUANT > SC8->C8_QUJE)

						lGeraList:=.T.
						For nAuxCNT := 1 To oModelSD1:GetQTDLine()
							  If	(oModelSD1:GetValue("D1_CODPROD") == C8_CODPROD) .And. ;
									(oModelSD1:GetValue("D1_NUMPED") == C8_NUMPED) .And. ;
									(oModelSD1:GetValue("D1_ITEMPC") == C8_ITEM) .And. ;
									!oModelSD1:IsDeleted(nX)
								lGeraList:=.F.
							EndIf
						Next

						If lGeraList
					 		AAdd( aArrayF4,{.F.,SC7->C7_NUMPED,;
						    		DTOC(SC7->C7_EMISSAO),;
									SC7->C7_CONTATO, SC7->(Recno()),;
									SC7->C7_IDTXT } )
						    Exit
						EndIf

					EndIf
					dbSelectArea("SC8")
					dbSkip()
				End
				dbSelectArea("SC7")
				dbSkip()
			End

			If len(aArrayF4) > 0
				If !Empty(aArrayF4)
					DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0037 PIXEL //"Selecione o Pedido de Compras"

					aCab := {" ",STR0101,STR0044}//"Pedido"###"Emissao"###"
					If ALLTRIM(GETMV("MV_ARQBALA")) != "" // Caso o usuário utilize importação de balança, apresentar coluna com o ID do pedido.
						aAdd(aCab, STR0257)
						bLine := "{If(aArrayF4[oQual:nAt,1], oOk, oNo), aArrayF4[oQual:nAT][2], aArrayF4[oQual:nAT][3], aArrayF4[oQual:nAT][6]}"
					Else
						bLine := "{If(aArrayF4[oQual:nAt,1], oOk, oNo), aArrayF4[oQual:nAT][2], aArrayF4[oQual:nAT][3]}"
					EndIf
					oQual := TWBrowse():New( 29,3,245,82,,aCab,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
					oQual:SetArray(aArrayF4)
					oQual:bLDblClick := { || aArrayF4[oQual:nAt,1] := !aArrayF4[oQual:nAt,1] }
					oQual:bLine := &( "{ || " + bLine + " }" )

					@ 15  ,4   SAY STR0089 Of oDlg PIXEL SIZE 47 ,9	 //"Fornecedor"
					@ 14  ,35  MSGET cFornecedor  When .F. Of oDlg PIXEL SIZE 80,9

					ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nSavQual:=oQual:nAT,nOpca:=1,oDlg:End()},{||oDlg:End()})
					For nX := 1 to LEN(aArrayF4)
						If aArrayF4[nX][1]
							AADD(a040Var,aArrayF4[nX])
							Exit
						EndIf
					Next
					Processa({|| M2M040procPC(aArrayF4,cA100For,oGetDados,@a040Var)})
				  	Eval(bListRefresh)
				  	Eval(bDoRefresh)
				Else
					HELP(2,"SCANPED",STR0047,"") //"Nao existem pedidos em aberto para este Fornecedor/Produto"
				EndIf
			Else
				HELP(2,"SCANPED",STR0047,"") //"Nao existem pedidos em aberto para este Fornecedor/Produto"
			EndIf
		Else
			HELP(2,"TIPODOC",STR0048,"") //"Esta opcao so podera ser utilizada nos Documentos de Entrada Tipo NF Normal"
		EndIf
	Else
		HELP(2,"CABOK",STR0049,STR0050) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
	EndIf
Else

	n := oGetDados:nAT
	nPosPRD := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_CODPROD" })
	nPosPDD := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_NUMPED" })
	nPosITM := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_ITEMPC" })
	nPosQTD := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_QUANT" })
	cVar := oGetDados:aCols[n][nPosPrd]

	If MaFisFound('NF')
		If M->F1_TIPO $ '1|4'       
			dbSelectArea("SA1")
			dbSetOrder(1)    
			dbSeek(xFilial("SA1")+M->F1_PESSOA) 
			cFornecedor := SA1->A1_NOME  //Seleciona Fornecedor
			cA100For    := M->F1_PESSOA
	
			//Filtra os pedidos com a mesma filial, filial de entrega, fornecedor e nao apresenta os pedidos bloqueados
			DbSelectarea("SC7")
			DbSetOrder(3) //C7_FILIAL+C7_PESSOA+C7_NUMPED
			cFilter := " C7_FILIAL == '" + xFilial("SC7") + "' .And. "
			cFilter += " C7_PESSOA == '" + M->F1_PESSOA + "' .And. "
			cFilter += " C7_FILENT == '" + cFilAnt + "' .And. "
			cFilter += " C7_STATUS != '" + "4" + "'"
			
			dbSetFilter({||&cFilter},cFilter)
			dbGoTop()
			
			While !Eof()
	
				
				dbSelectArea("SC8")
				dbSetOrder(1)	      
				dbSeek(SC7->C7_FILIAL+SC7->C7_NUMPED)
		
				while SC8->(!Eof() .And. C8_FILIAL == SC7->C7_FILIAL .And. C8_NUMPED == SC7->C7_NUMPED)//Filtra os itens do pedido
					//Verifica se todos os itens tenham sido atendidos, se o pedido
					//estiver completamente atendido este nao e adicionado ao aArrayF4
					If(SC8->C8_QUANT > SC8->C8_QUJE)
						
						lGeraList:=.T.
						For nAuxCNT := 1 To Len( oGetDados:aCols )
							  If	(oGetDados:aCols[ nAuxCNT,nPosPRD ] == C8_CODPROD) .And. ;
									(oGetDados:aCols[ nAuxCNT,nPosPDD ] == C8_NUMPED) .And. ;
									(oGetDados:aCols[ nAuxCNT,nPosITM ] == C8_ITEM) .And. ;
									oGetDados:aCols[nAuxCNT][Len(oGetDados:aHeader)+1] == .F.
								lGeraList:=.F.
							EndIf
						Next
					    
						If lGeraList
					 		AAdd( aArrayF4,{.F.,SC7->C7_NUMPED,;
						    		DTOC(SC7->C7_EMISSAO),;
									SC7->C7_CONTATO, SC7->(Recno()),;
									SC7->C7_IDTXT } )    
						    Exit
						EndIf
						
					EndIf     
					dbSelectArea("SC8")
					dbSkip()
				End		
				dbSelectArea("SC7")
				dbSkip()
			End
			
			If len(aArrayF4) > 0
				If !Empty(aArrayF4)
					DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0037 PIXEL //"Selecione o Pedido de Compras"
	
					aCab := {" ",STR0101,STR0044}//"Pedido"###"Emissao"###"
					If ALLTRIM(GETMV("MV_ARQBALA")) != "" // Caso o usuário utilize importação de balança, apresentar coluna com o ID do pedido.
						aAdd(aCab, STR0257)
						bLine := "{If(aArrayF4[oQual:nAt,1], oOk, oNo), aArrayF4[oQual:nAT][2], aArrayF4[oQual:nAT][3], aArrayF4[oQual:nAT][6]}"
					Else
						bLine := "{If(aArrayF4[oQual:nAt,1], oOk, oNo), aArrayF4[oQual:nAT][2], aArrayF4[oQual:nAT][3]}"
					EndIf
					oQual := TWBrowse():New( 29,3,245,82,,aCab,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
					oQual:SetArray(aArrayF4)      
					oQual:bLDblClick := { || aArrayF4[oQual:nAt,1] := !aArrayF4[oQual:nAt,1] }
					oQual:bLine := &( "{ || " + bLine + " }" )
	
					@ 15  ,4   SAY STR0089 Of oDlg PIXEL SIZE 47 ,9	 //"Fornecedor"
					@ 14  ,35  MSGET cFornecedor  When .F. Of oDlg PIXEL SIZE 80,9
	
					ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nSavQual:=oQual:nAT,nOpca:=1,oDlg:End()},{||oDlg:End()})
					For nX := 1 to LEN(aArrayF4)
						If aArrayF4[nX][1]
							AADD(a040Var,aArrayF4[nX])
							Exit
						EndIf
					Next 
					Processa({|| M2M040procPC(aArrayF4,cA100For,oGetDados,@a040Var)})
				  	Eval(bListRefresh)
				  	Eval(bDoRefresh)
				Else
					HELP(2,"SCANPED",STR0047,"") //"Nao existem pedidos em aberto para este Fornecedor/Produto"
				EndIf
			Else
				HELP(2,"SCANPED",STR0047,"") //"Nao existem pedidos em aberto para este Fornecedor/Produto"
			EndIf
		Else
			HELP(2,"TIPODOC",STR0048,"") //"Esta opcao so podera ser utilizada nos Documentos de Entrada Tipo NF Normal"
		EndIf
	Else
		HELP(2,"CABOK",STR0049,STR0050) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
	EndIf
EndIf

SC7->( DbClearFilter() )
RestArea(aAreaSC8)
RestArea(aAreaSC7)
RestArea(aArea)
Return .F.        

                        
//-----------------------------------------------------------------------
/*/{Protheus.doc} M2M040PROCPC

Exibe os pedidos de compra nao atendidos.

@author Marcelo Custodio
@since 31/10/2005
@version 1.0
@obs 19/05/2008 - Daniel Matos - Tratar a validação dos campos de origem na validação da linha do grid.
/*/
//-----------------------------------------------------------------------
Function M2M040procPC(aArrayF4,cA100For,oGetDados,a040Var)
Local cMoeda    	:= "1"
Local nPrecoUnit	:= 0
Local nTaxa     	:= 0
Local nY			:= 0
Local nX			:= 0
Local nCntFor   	:= 0 
Local nItem     	:= 0
Local nSalPed   	:= 0  
Local nValor    	:= 0
Local lGeraList 	:=.T.
Local nPosPRD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_CODPROD" })
Local nPosPDD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_NUMPED" })
Local nPosITM		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_ITEMPC" })
Local nAuxCNT   	:= 0
Local nNSeq     	:= aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "D1_ITEM"} )
Local cChaveSwn 	:= ""
Local cItem 		:= "00"
Local lFrete    	:= .T.
Local aTransp   	:= {}
Local aArea     	:= GetAreas({"SA1"})
Local cMenNota  	:= ""
Local oModel    	:= FwModelActive()
Local nTotFrete		:= 0
Local nTotDesp		:= 0
Local nTotDesOu		:= 0
Local nTotDesc 		:= 0				
Local nTotNf		:= 0
Local oModelAct 	:= FwModelActive()
Local oModelDes		:= oModelAct:GetModel("SF1DESCON")
Local nLinAtu
Local nLenProc		:= Len(aArrayF4)
Local cTransp		:= ""
Private oView		:= FwViewActive()

ProcRegua(nLenProc)

If oModelAct:GetId() == "SM2M040"
	nLinAtu := oGetDados:GetLine()
EndIf

For nX := 1 to Len(aArrayF4)
	If aArrayF4[nx][1]//Verifica se o pedido foi selecionado
		SC7->(dbGoto(aArrayF4[nx][5]))//Posiciona no pedido de compra
		If !Empty(SC7->C7_TRANSP) .And. aScan(aTransp, {|aLine| aLine[1] == SC7->C7_TRANSP }) == 0
			aAdd(aTransp, { SC7->C7_TRANSP, Posicione("SA1", 1, SC7->C7_TRANSP, "A1_NOME"), SA1->A1_CGC })
		EndIf
	EndIf
next
RestAreas(aArea)

If Len(aTransp) > 1
	aTransp := ShowSet(aTransp, { STR0259, STR0261, STR0262 }, STR0260, 0) //Seleção de transportadora
	If Empty(aTransp)
		aTransp := { "" }
	EndIf
ElseIf Len(aTransp) == 1
	aTransp := aTransp[1]
Else
	aTransp := { "" }
EndIf

If ValType(oModelAct) == "O" .And. oModelAct:GetId() == "SM2M040"
	If EMPTY(oModelAct:GetValue("SF1MASTER", "F1_TRANSP")) .And. !Empty(aTransp[1]) //Empty(M->F1_TRANSP) .And. !Empty(aTransp[1])
		oModelAct:LoadValue("SF1MASTER", "F1_TRANSP", aTransp[1]) //M->F1_TRANSP := aTransp[1]
	EndIf
Else
	If Empty(M->F1_TRANSP) .And. !Empty(aTransp[1])
		M->F1_TRANSP := aTransp[1]
		cTransp := M->F1_TRANSP
	EndIf
EndIf

For nX := 1 to Len(aArrayF4)

	IncProc()
	
	If aArrayF4[nx][1]//Verifica se o pedido foi selecionado
		SC7->(dbGoto(aArrayF4[nx][5]))//Posiciona no pedido de compra
		If ValType(oModelAct) == "O" .And. oModelAct:GetId() == "SM2M040"
			If M->F1_TPFRETE == " " .And. lFrete
				M->F1_TPFRETE := SC7->C7_TPFRETE
			Else
				If M->F1_TPFRETE <> SC7->C7_TPFRETE
					lFrete := .F.
					M->F1_TPFRETE := " "
				EndIf
			EndIf

			oModelAct:LoadValue("SF1MASTER", "F1_MENNOTA", SC7->C7_MENNOTA)

			oModelAct:LoadValue("SF1MASTER", "F1_REFNFE", SC7->C7_REFNFE)
		Else
			If M->F1_TPFRETE == " " .And. lFrete
				M->F1_TPFRETE := SC7->C7_TPFRETE
			Else
				If M->F1_TPFRETE <> SC7->C7_TPFRETE
					lFrete := .F.
					M->F1_TPFRETE := " "
				EndIf
			EndIf

			If !EMPTY(SC7->C7_MENNOTA)
				cMenNota := Alltrim(SC7->C7_MENNOTA)
				oModel:GetModel("TABLESF1"):SetValue("F1_MENNOTA",cMenNota)
				IF !EMPTY(cTransp) .AND. EMPTY(M->F1_TRANSP)
					M->F1_TRANSP := cTransp
				EndIF
			EndIf
			
			If !EMPTY(SC7->C7_REFNFE)
				M->F1_REFNFE := SC7->C7_REFNFE
			EndIf
		EndIf
		
		dbSelectArea("SC8")
		dbSetOrder(1)  
		dbSeek(SC7->C7_FILIAL+aArrayF4[nX][2])                                  
		
		//Seleciona os itens que nao forma completamente atendidos         
		while SC7->C7_FILIAL == SC8->C8_FILIAL .And. SC8->C8_NUMPED == aArrayF4[nX][2]   
		   
			if SC8->C8_QUANT == SC8->C8_QUJE//Verifica se o item ja foi atendido
				dbskip()
				loop
			EndIf      
			
			nItem := Len(oGetDados:aCols)
			Do Case
				Case !Empty(GDFieldGet("D1_CODPROD",Len(oGetDados:aCols),,oGetDados:aHeader,oGetDados:aCols))
					cItem := oGetDados:aCols[nItem, nNSeq]
					cItem := Soma1(cItem, LEN(SD1->D1_ITEM))
					nItem++
				OtherWise
					cItem := oGetDados:aCols[nItem, nNSeq]
					aTail(oGetDados:aCols[Len(oGetDados:aCols)]) := .F. 
			EndCase
			
			If nItem == Nil .Or. nItem > Len(oGetDados:aCols) //Verifica se o item existe
			
				lGeraList:=.T.
				For nAuxCNT := 1 To Len( oGetDados:aCols )
					  If	(oGetDados:aCols[ nAuxCNT,nPosPRD ] == C8_CODPROD) .And. ;
							(oGetDados:aCols[ nAuxCNT,nPosPDD ] == C8_NUMPED) .And. ;
							(oGetDados:aCols[ nAuxCNT,nPosITM ] == C8_ITEM) .And. ;
							oGetDados:aCols[nAuxCNT][Len(oGetDados:aHeader)+1] == .F.
						lGeraList:=.F.
					EndIf
				Next
						
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Faz a montagem de uma linha em branco no oGetDados:aCols.    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lGeraList
					aadd(oGetDados:aCols,Array(Len(oGetDados:aHeader)+1))
					For ny := 1 to Len(oGetDados:aHeader)
						If Trim(oGetDados:aHeader[ny][2]) == "D1_ITEM"
							oGetDados:aCols[Len(oGetDados:aCols)][ny] 	:= cItem //Acrescenta 0 a esquerda															
						ElseIf ( oGetDados:aHeader[ny][10] <> "V")
							oGetDados:aCols[Len(oGetDados:aCols)][ny] := CriaVar("SD1",oGetDados:aHeader[ny][2])
						EndIf
						oGetDados:aCols[Len(oGetDados:aCols)][Len(oGetDados:aHeader)+1] := .F.
					Next ny
				Else
					dbSelectArea("SC8")
					dbSkip()
					Loop
				EndIf
			Endif

			//Calcula sldo do pedido "Quantidade do Pedido" - "Quantidade Atendida"
			nSalPed := SC8->C8_QUANT - SC8->C8_QUJE
				
			dbSelectArea("SB1")
			dbSetOrder(1)
			dbSeek(xFilial("SB1")+SC8->C8_CODPROD)
		
			If SC8->(!Eof())
				cCondicao := SC7->C7_COND
				lPedSelec := .T.
				If cPaisLoc != "BRA"
				   cMoeda    := Str(Max(Val(SC7->C7_MOEDA),1))
				   IIf(SC7->C7_TXMOEDA > 0,nTaxa := SC7->C7_TXMOEDA,nTaxa := 0)	   
				EndIf   
				MaFisIniLoad(nItem)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza os demais campos do Pedido                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nCntFor := 1 To Len(oGetDados:aHeader)
					Do Case
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_CODPROD"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_CODPROD
						MaFisLoad("IT_PRODUTO",SC8->C8_CODPROD,nItem)
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_CODUM"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_CODUM
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_NUMPED"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_NUMPED
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_FILPED"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_FILIAL
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_QUANT"
						oGetDados:aCols[nItem,nCntFor] := nSalPed
						MaFisLoad("IT_QUANT",nSalPed,nItem)			
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_PRCUNI"
					   If cPaisLoc == "BRA"
						  oGetDados:aCols[nItem,nCntFor] := SC8->C8_PRCUNI
						  MaFisLoad("IT_PRCUNI",SC8->C8_PRCUNI,nItem)						  
					   Else		   
					     nPrecoUnit  := xMoeda(SC8->C8_PRCUNI,Val(cMoeda),Val(M->F1_MOEDA),M->F1_EMISSAO,,IIf(nTaxa>0,nTaxa,0))
						  oGetDados:aCols[nItem,nCntFor] := nPrecoUnit
						  MaFisLoad("IT_PRCUNI",nPrecoUnit,nItem)						  
					   EndIf
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_ITEMPC"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_ITEM
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_LOCAL"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_LOCAL
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_UM"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_UM
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_DESCRI"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_DESCRI    
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_TOTAL"
						If cPaisLoc == "BRA"
						  oGetDados:aCols[nItem,nCntFor] := (Round(nSalPed,4) * SC8->C8_PRCUNI)
						  MaFisLoad("IT_VALMERC",(Round(nSalPed,4) * SC8->C8_PRCUNI),nItem)						  
					   Else		   
					     nPrecoUnit  := xMoeda(SC8->C8_PRCUNI,Val(cMoeda),Val(M->F1_MOEDA),M->F1_EMISSAO,,IIf(nTaxa>0,nTaxa,0))
						  oGetDados:aCols[nItem,nCntFor] := (Round(nSalPed,4) * nPrecoUnit)
						  MaFisLoad("IT_VALMERC",(Round(nSalPed,4) * nPrecoUnit),nItem)						  						  
					   EndIf					   
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_CODCAT"					   
					   oGetDados:aCols[nItem,nCntFor] := SC8->C8_CODCAT 
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_TES"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_TES
						MaFisAlt("IT_TES",SC8->C8_TES,nItem)
						MaFisLoad("IT_TES",SC8->C8_TES,nItem)
						MaAvalTes("E",SC8->C8_TES)					
				   	Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_VALDESC"
				   		oGetDados:aCols[nItem,nCntFor] :=SC8->C8_VALDESC   
				   		MaFisAlt("IT_DESCONTO",SC8->C8_VALDESC,nItem)
						MaFisLoad("IT_DESCONTO",SC8->C8_VALDESC,nItem)
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_CFOP"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_CFOP
						MaFisLoad("IT_CF",SC8->C8_CFOP,nItem)
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_CLASFIS"
						oGetDados:aCols[nItem,nCntFor] := POSICIONE("SB1",1,SC8->C8_CODPROD,"B1_ORIGEM")+POSICIONE("SF4",1,SC8->C8_TES,"F4_SITTRIB")
			    	Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_DESCONT"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_DESCONT     
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_SEGUM"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_SEGUM
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_UNSVEN"
						oGetDados:aCols[nItem,nCntFor] := SMConvUM(SC8->C8_CODPROD,nSalPed,"2")
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_OPER"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_OPER
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_REFNFE"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_REFNFE 
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_NRE"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_NRE 
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_QUANEXP"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_QUANEXP 
					Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_SEGURO"
						oGetDados:aCols[nItem,nCntFor] := SC8->C8_SEGURO
						MaFisLoad("IT_SEGURO",SC8->C8_SEGURO,nItem)
				EndCase                    
				Next

				If oModelAct:GetId() == "SM2M040"
					If !oGetDados:SetValue("D1_CLASFIS", POSICIONE("SB1",1,SC8->C8_CODPROD,"B1_ORIGEM")+POSICIONE("SF4",1,SC8->C8_TES,"F4_SITTRIB"))
						oGetDados:LoadValue("D1_CLASFIS", POSICIONE("SB1",1,SC8->C8_CODPROD,"B1_ORIGEM")+POSICIONE("SF4",1,SC8->C8_TES,"F4_SITTRIB"))
					EndIf
	
					If !oGetDados:SetValue("D1_DESCONT", SC8->C8_DESCONT)
						oGetDados:LoadValue("D1_DESCONT", SC8->C8_DESCONT)
					EndIf     
	
					If !oGetDados:SetValue("D1_SEGUM", SC8->C8_SEGUM)
						oGetDados:LoadValue("D1_SEGUM", SC8->C8_SEGUM)
					EndIf
	
					If !oGetDados:SetValue("D1_UNSVEN", SMConvUM(SC8->C8_CODPROD,nSalPed,"2"))
						oGetDados:LoadValue("D1_UNSVEN", SMConvUM(SC8->C8_CODPROD,nSalPed,"2"))
					EndIf 
	
					If !oGetDados:SetValue("D1_OPER", SC8->C8_OPER)
						oGetDados:LoadValue("D1_OPER", SC8->C8_OPER)											
					EndIf
			
					oGetDados:LoadValue("D1_FILPED", SC8->C8_FILIAL)
					oGetDados:LoadValue("D1_NUMPED", SC8->C8_NUMPED)
					oGetDados:LoadValue("D1_ITEMPC", SC8->C8_ITEM)			
	
					If !oGetDados:SetValue("D1_REFNFE", SC8->C8_REFNFE)
						oGetDados:LoadValue("D1_REFNFE", SC8->C8_REFNFE)											
					EndIf
	
					If !oGetDados:SetValue("D1_NRE", SC8->C8_NRE)
						oGetDados:LoadValue("D1_NRE", SC8->C8_NRE)											
					EndIf
	
					If !oGetDados:SetValue("D1_QUANEXP", SC8->C8_QUANEXP)
						oGetDados:LoadValue("D1_QUANEXP", SC8->C8_QUANEXP)											
					EndIf
									
			  		//Dados do rodapé
					nTotFrete  += SC8->C8_FRETE
					nTotDesp	+= SC8->C8_DESPESA
					nTotDesOu	+= SC8->C8_OUTDESP
					nTotDesc 	+= SC8->C8_VALDESC				
					nTotNf		+= SC8->C8_FRETE + SC8->C8_DESPESA - SC8->C8_VALDESC
	
											
		  			MaFisEndLoad(nItem) 
					If !Empty(oModelAct:GetValue("SF1MASTER", "F1_PESSOA")) .And. SA1->( MsSeek(xFilial("SA1") + oModelAct:GetValue("SF1MASTER", "F1_PESSOA")) ) .And. SA1->A1_EST == "EX"
						SWN->( DbSetOrder(1) )
						cChaveSWN := xFilial("SWN")+SC8->C8_NUMPED+Space(Len(SF1->F1_SERIE)+3/*3 espaços pelo tamanho do DOC*/)+SC8->C8_PESSOA+"1"+SC8->C8_ITEM
						If SWN->( MsSeek(cChaveSWN) )
							Aadd(aColsSWN,{oGetDados:GetValue("D1_ITEM"),CriaACols("SWN",aHeadSWN,.F.,cChaveSWN	,1)})
						EndIf		
					EndIf
  	  			Else
			  		//Dados do rodapé
					a040Var[FRETE]   += SC8->C8_FRETE
					a040Var[VALDESP] += SC8->C8_DESPESA
					a040Var[OUTDESP] += SC8->C8_OUTDESP
					a040Var[VALDESC] += SC8->C8_VALDESC
	
					a040Var[TOTF3]   += SC8->C8_FRETE + SC8->C8_DESPESA + SC8->C8_OUTDESP - SC8->C8_VALDESC
											
		  			MaFisEndLoad(nItem) 
					If !Empty(M->F1_PESSOA) .And. SA1->( MsSeek(xFilial("SA1") + M->F1_PESSOA ) ) .And. SA1->A1_EST == "EX"
						SWN->( DbSetOrder(1) )
						cChaveSWN := xFilial("SWN")+SC8->C8_NUMPED+Space(Len(SF1->F1_SERIE)+3/*3 espaços pelo tamanho do DOC*/)+SC8->C8_PESSOA+"1"+SC8->C8_ITEM
						If SWN->( MsSeek(cChaveSWN) )
							Aadd(aColsSWN,{oGetDados:aCols[nItem][nNSeq],CriaACols("SWN",aHeadSWN,.F.,cChaveSWN	,1)})
						EndIf		
					EndIf
				EndIf
	  		EndIf

  					
			/*
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verificacao para manter os valores do rodape do Documento de  ³
			//³Saida IGUAIS aos valores do Pedido de Compra                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			*/  		
	   		If SC8->C8_BASEICM > 0 
				nValor := CalcImp(SC8->C8_QUJE,SC8->C8_QUANT, SC8->C8_BASEICM) 
 				MaFisAlt("IT_BASEICM",nValor ,nItem)
				MaFisLoad("IT_BASEICM",nValor ,nItem)				
			EndIf
			If SC8->C8_PICM > 0 
 				MaFisAlt("IT_ALIQICM",SC8->C8_PICM,nItem)
				MaFisLoad("IT_ALIQICM",SC8->C8_PICM,nItem)				
			EndIf
			If SC8->C8_VALICM > 0 
				nValor := CalcImp(SC8->C8_QUJE,SC8->C8_QUANT, SC8->C8_VALICM) 
 				MaFisAlt("IT_VALICM",nValor ,nItem)
				MaFisLoad("IT_VALICM",nValor ,nItem)				
			EndIf
			If SC8->C8_BRICMS > 0 
				nValor := CalcImp(SC8->C8_QUJE,SC8->C8_QUANT, SC8->C8_BRICMS ) 
 				MaFisAlt("IT_BASESOL",nValor ,nItem)
				MaFisLoad("IT_BASESOL",nValor ,nItem)				
			EndIf
			If SC8->C8_ICMSRET > 0
				nValor := CalcImp(SC8->C8_QUJE,SC8->C8_QUANT, SC8->C8_ICMSRET ) 
				MaFisAlt("IT_VALSOL",nValor ,nItem)
				MaFisLoad("IT_VALSOL",nValor ,nItem)
			EndIf
			If SC8->C8_IPI > 0
				MaFisAlt("IT_ALIQIPI",SC8->C8_IPI,nItem)
				MaFisLoad("IT_ALIQIPI",SC8->C8_IPI,nItem)
			EndIf
			If SC8->C8_BASEIPI > 0
				nValor := CalcImp(SC8->C8_QUJE,SC8->C8_QUANT, SC8->C8_BASEIPI ) 
				MaFisAlt("IT_BASEIPI",nValor ,nItem)
				MaFisLoad("IT_BASEIPI",nValor ,nItem)
			EndIf
			If SC8->C8_VALIPI > 0
				nValor := CalcImp(SC8->C8_QUJE,SC8->C8_QUANT, SC8->C8_VALIPI ) 
				MaFisAlt("IT_VALIPI",nValor ,nItem)
				MaFisLoad("IT_VALIPI",nValor  ,nItem)
			EndIf
			If SC8->C8_BASEISS > 0
				nValor := CalcImp(SC8->C8_QUJE,SC8->C8_QUANT, SC8->C8_BASEISS ) 
				MaFisAlt("IT_BASEISS",nValor ,nItem)
				MaFisLoad("IT_BASEISS",nValor ,nItem)
			EndIf 
			If SC8->C8_ALIQISS > 0
				MaFisAlt("IT_ALIQISS",SC8->C8_ALIQISS,nItem)
				MaFisLoad("IT_ALIQISS",SC8->C8_ALIQISS,nItem)
			EndIf
			If SC8->C8_VALISS > 0
				nValor := CalcImp(SC8->C8_QUJE,SC8->C8_QUANT, SC8->C8_VALISS) 
				MaFisAlt("IT_VALISS",nValor ,nItem)
				MaFisLoad("IT_VALISS",nValor ,nItem)
			EndIf
		   	If SC8->C8_BASECSL > 0 
				nValor := CalcImp(SC8->C8_QUJE,SC8->C8_QUANT, SC8->C8_BASECSL) 
 				MaFisAlt("IT_BASECSL",nValor ,nItem)
				MaFisLoad("IT_BASECSL",nValor ,nItem)				
			EndIf	   		
			If SC8->C8_BASEPIS > 0 
				nValor := CalcImp(SC8->C8_QUJE,SC8->C8_QUANT, SC8->C8_BASEPIS) 
 				MaFisAlt("IT_BASEPIS",nValor ,nItem)
				MaFisLoad("IT_BASEPIS",nValor ,nItem)				
			EndIf			
			If SC8->C8_BASECOF > 0 
				nValor := CalcImp(SC8->C8_QUJE,SC8->C8_QUANT, SC8->C8_BASECOF) 
 				MaFisAlt("IT_BASECOF",nValor ,nItem)
				MaFisLoad("IT_BASECOF",nValor ,nItem)				
			EndIf 
			If SC8->C8_ALIQCSL > 0 
 				MaFisAlt("IT_ALIQCSL",SC8->C8_ALIQCSL,nItem)
				MaFisLoad("IT_ALIQCSL",SC8->C8_ALIQCSL,nItem)				
			EndIf 
			If SC8->C8_ALIQCOF > 0 
 				MaFisAlt("IT_ALIQCOF",SC8->C8_ALIQCOF,nItem)
				MaFisLoad("IT_ALIQCOF",SC8->C8_ALIQCOF,nItem)				
			EndIf
			If SC8->C8_ALIQPIS > 0    
 				MaFisAlt("IT_ALIQPIS",SC8->C8_ALIQPIS,nItem)
				MaFisLoad("IT_ALIQPIS",SC8->C8_ALIQPIS,nItem)				
			EndIf			
 			If SC8->C8_VALCOF > 0 
				nValor := CalcImp(SC8->C8_QUJE,SC8->C8_QUANT, SC8->C8_VALCOF )
 				MaFisAlt("IT_VALCOF",nValor ,nItem)
				MaFisLoad("IT_VALCOF",nValor ,nItem)
			EndIf
			If SC8->C8_VALPIS > 0 
				nValor := CalcImp(SC8->C8_QUJE,SC8->C8_QUANT, SC8->C8_VALPIS )
 				MaFisAlt("IT_VALPIS",nValor ,nItem)
				MaFisLoad("IT_VALPIS",nValor ,nItem)				
			EndIf		
			If SC8->C8_VALCSLL > 0 
				nValor := CalcImp(SC8->C8_QUJE,SC8->C8_QUANT, SC8->C8_VALCSLL )
 				MaFisAlt("IT_VALCSL",nValor ,nItem)
				MaFisLoad("IT_VALCSL",nValor ,nItem)				
			EndIf
			
 			//Carrega no array o numero do pedido para averiguação do Tipo de Frete
 		  	AAdd(aCabPed,{SC8->C8_NUMPED})
 			
  			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o Item possui rateio no pedido.              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			M2M040ItRa(nItem)
		 			 
			dbSelectArea("SC8")
			dbSkip()
		EndDo
		
		If oModelAct:GetId() == "SM2M040"
			oModelDes:SetValue("DES_FRETE"	, oModelDes:GetValue("DES_FRETE")+nTotFrete)
			oModelDes:SetValue("DES_DESPOU", oModelDes:GetValue("DES_DESPOU")+nTotDesOu)
			oModelDes:SetValue("DES_DESPES", oModelDes:GetValue("DES_DESPES")+nTotDesp)
			oModelDes:SetValue("DES_VALDES", oModelDes:GetValue("DES_VALDES")+nTotDesc)
			oModelDes:SetValue("DES_TOTDES", oModelDes:GetValue("DES_TOTDES")+nTotNf)
		EndIf

		If oModelAct:GetId() == "SM2M040" 
			MaFisAlt("NF_FRETE"    , nTotFrete)
			MaFisAlt("NF_OUTDESP"  , nTotDesOu)
			MaFisAlt("NF_DESPESA"  , nTotDesp)				
			MaFisAlt("NF_DESCONTO" , nTotDesc)	
			
		Else
			MaFisAlt("NF_FRETE"    , a040Var[FRETE])
			MaFisAlt("NF_DESPESA"  , a040Var[VALDESP])
			MaFisAlt("NF_OUTDESP"  , a040Var[OUTDESP])
			MaFisAlt("NF_DESCONTO" , a040Var[VALDESC])		
		EndIf	
	EndIf
		
Next nX           

For nX := 1 to len(aColsSWN)
	xMaFisRef("IT_VALII","MT100", aColsSWN[nX,2,1, aScan(aHeadSWN,{|x| AllTrim(x[2]) == "WN_VII"})], nX)
Next nX

CalcPeso(3)//tratamento para alimentar os campos de peso no cabecalho.

If oModelAct:GetId() == "SM2M040"
	oGetDados:GoLine(nLinAtu)
	Eval(bGDRefresh)
Else
	oMsmget:Refresh()
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M040SC8TOACOLS

Carrega os dados do Pedido no item especificado.

@author Edson Maricate
@since 14/02/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Function M040SC8ToaCols(nRecSC8,nItem,nSalPed,cItem,oGetDados)

Local aArea		:= GetArea()
Local aAreaSC8	:= SC8->(GetArea())
Local aAreaSF4	:= SF4->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local cMoeda    := "1"
Local nPrecoUnit:= 0
Local nTaxa     := 0
Local nY		:= 0
Local nCntFor 	:= 0
Local nTmItem   := FieldDic("D1_ITEM",SD_FSIZE,"SD1")//Tamanho do campo D1_ITEM
Local nNSeq     := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "D1_ITEM"} )
Local cChaveSwn := ""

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
			oGetDados:aCols[Len(oGetDados:aCols)][ny] 	:= padl(nItem,nTmItem,"0") //Acrescenta 0 a esquerda
		ElseIf ( oGetDados:aHeader[ny][10] <> "V")
			oGetDados:aCols[Len(oGetDados:aCols)][ny] := CriaVar("SD1",oGetDados:aHeader[ny][2])
		EndIf
		oGetDados:aCols[Len(oGetDados:aCols)][Len(oGetDados:aHeader)+1] := .F.
	Next ny
	nItem := Len(oGetDados:aCols)
EndIf

dbSelectArea("SC8")
dbGoto(nRecSC8)

dbSelectArea("SC7")
dbSetOrder(1)
dbSeek(xFilial("SC7")+SC8->C8_NUMPED)

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+SC8->C8_CODPROD)

If SC8->(!Eof())
	cCondicao := SC7->C7_COND
	If cPaisLoc != "BRA"
	   cMoeda    := Str(Max(Val(SC7->C7_MOEDA),1))
	   IIf(SC7->C7_TXMOEDA > 0,nTaxa := SC7->C7_TXMOEDA,nTaxa := 0)	   
	EndIf   

	MaFisIniLoad(nItem)
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os demais campos do Pedido                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCntFor := 1 To Len(oGetDados:aHeader)
		Do Case
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_CODPROD"
			oGetDados:aCols[nItem,nCntFor] := SC8->C8_CODPROD
			MaFisLoad("IT_PRODUTO",SC8->C8_CODPROD,nItem)
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_CODUM"
			oGetDados:aCols[nItem,nCntFor] := SC8->C8_CODUM
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_NUMPED"
			oGetDados:aCols[nItem,nCntFor] := SC8->C8_NUMPED
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_FILPED"
			oGetDados:aCols[nItem,nCntFor] := SC8->C8_FILIAL
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_QUANT"
			oGetDados:aCols[nItem,nCntFor] := nSalPed
			MaFisLoad("IT_QUANT",nSalPed,nItem)			
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_PRCUNI"
		   If cPaisLoc == "BRA"
			  oGetDados:aCols[nItem,nCntFor] := SC8->C8_PRCUNI
			  MaFisLoad("IT_PRCUNI",SC8->C8_PRCUNI,nItem)						  
		   Else		   
		     nPrecoUnit  := xMoeda(SC8->C8_PRCUNI,Val(cMoeda),Val(M->F1_MOEDA),M->F1_EMISSAO,,IIf(nTaxa>0,nTaxa,0))
			  oGetDados:aCols[nItem,nCntFor] := nPrecoUnit
			  MaFisLoad("IT_PRCUNI",nPrecoUnit,nItem)						  
		   EndIf
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_ITEMPC"
			oGetDados:aCols[nItem,nCntFor] := SC8->C8_ITEM
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_LOCAL"
			oGetDados:aCols[nItem,nCntFor] := SC8->C8_LOCAL
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_UM"
			oGetDados:aCols[nItem,nCntFor] := SC8->C8_UM
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_DESCRI"
			oGetDados:aCols[nItem,nCntFor] := SC8->C8_DESCRI    
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_TOTAL"
			If cPaisLoc == "BRA"
			  oGetDados:aCols[nItem,nCntFor] := Round((Round(nSalPed,4) * SC8->C8_PRCUNI),2)
			  MaFisLoad("IT_VALMERC",Round((Round(nSalPed,4) * SC8->C8_PRCUNI),2),nItem)						  
		   Else		   
		     nPrecoUnit  := xMoeda(SC8->C8_PRCUNI,Val(cMoeda),Val(M->F1_MOEDA),M->F1_EMISSAO,,IIf(nTaxa>0,nTaxa,0))
			  oGetDados:aCols[nItem,nCntFor] := Round((Round(nSalPed,4) * nPrecoUnit),2)
			  MaFisLoad("IT_VALMERC",Round((Round(nSalPed,4) * nPrecoUnit),2),nItem)						  						  
		   EndIf					   
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_CODCAT"					   
		   oGetDados:aCols[nItem,nCntFor] := SC8->C8_CODCAT 
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_TES"
			oGetDados:aCols[nItem,nCntFor] := SC8->C8_TES
			MaFisAlt("IT_TES",SC8->C8_TES,nItem)
			MaFisLoad("IT_TES",SC8->C8_TES,nItem)
			MaAvalTes("E",SC8->C8_TES)					
	   	Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_VALDESC"
	   		oGetDados:aCols[nItem,nCntFor] :=SC8->C8_VALDESC   
	   		MaFisAlt("IT_DESCONTO",SC8->C8_VALDESC,nItem)
			MaFisLoad("IT_DESCONTO",SC8->C8_VALDESC,nItem)
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_CFOP"
			oGetDados:aCols[nItem,nCntFor] := SC8->C8_CFOP
			MaFisLoad("IT_CF",SC8->C8_CFOP,nItem)
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_CLASFIS"
			oGetDados:aCols[nItem,nCntFor] := POSICIONE("SB1",1,SC8->C8_CODPROD,"B1_ORIGEM")+POSICIONE("SF4",1,SC8->C8_TES,"F4_SITTRIB")
    	Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_DESCONT"
			oGetDados:aCols[nItem,nCntFor] :=SC8->C8_DESCONT     
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_SEGUM"
			oGetDados:aCols[nItem,nCntFor] := SC8->C8_SEGUM
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_UNSVEN"
			oGetDados:aCols[nItem,nCntFor] := SMConvUM(SC8->C8_CODPROD,nSalPed,"2")
		Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_OPER"
			oGetDados:aCols[nItem,nCntFor] := SC8->C8_OPER		
    	Case Trim(oGetDados:aHeader[nCntFor,2]) == "D1_SEGURO"
			oGetDados:aCols[nItem,nCntFor] :=SC8->C8_SEGURO
			MaFisLoad("IT_SEGURO",SC8->C8_SEGURO,nItem)
	EndCase             
	Next
	MaFisEndLoad(nItem)
	If !Empty(M->F1_PESSOA) .And. SA1->( MsSeek(xFilial("SA1") + M->F1_PESSOA ) ) .And. SA1->A1_EST == "EX"
		cChaveSWN := xFilial("SWN")+SC8->C8_NUMPED+Space(Len(SF1->F1_SERIE)+3)+SC8->C8_PESSOA+"1"+SC8->C8_ITEM
		SWN->( DbSetOrder(1) )
		If SWN->( MsSeek(cChaveSWN) )// Na alteracao se encontrou registro na tabela SWN cria registro no aColsSWN
			Aadd(aColsSWN,{oGetDados:aCols[nItem][nNSeq],CriaACols("SWN",aHeadSWN,.F.,cChaveSWN	,1)})
			xMaFisRef("IT_VALII","MT100", aColsSWN[nItem, 2, 1, aScan(aHeadSWN,{|x| AllTrim(x[2]) == "WN_VII"})], nItem)
		EndIf		
	EndIf
EndIf



/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificacao para manter os valores do rodape do Documento de    ³
//³Saida IGUAIS aos valores do Pedido de Compra                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/  		
If SC8->C8_BASEICM > 0 
 	MaFisAlt("IT_BASEICM",SC8->C8_BASEICM,nItem)
	MaFisLoad("IT_BASEICM",SC8->C8_BASEICM,nItem)				
EndIf
If SC8->C8_PICM > 0 
	MaFisAlt("IT_ALIQICM",SC8->C8_PICM,nItem)
	MaFisLoad("IT_ALIQICM",SC8->C8_PICM,nItem)				
EndIf
If SC8->C8_VALICM > 0 
 	MaFisAlt("IT_VALICM",SC8->C8_VALICM,nItem)
	MaFisLoad("IT_VALICM",SC8->C8_VALICM,nItem)				
EndIf
If SC8->C8_BRICMS > 0 
 	MaFisAlt("IT_BASESOL",SC8->C8_BRICMS,nItem)
	MaFisLoad("IT_BASESOL",SC8->C8_BRICMS,nItem)				
EndIf
If SC8->C8_ICMSRET > 0
	MaFisAlt("IT_VALSOL",SC8->C8_ICMSRET,nItem)
	MaFisLoad("IT_VALSOL",SC8->C8_ICMSRET,nItem)
EndIf
If SC8->C8_IPI > 0
	MaFisAlt("IT_ALIQIPI",SC8->C8_IPI,nItem)
	MaFisLoad("IT_ALIQIPI",SC8->C8_IPI,nItem)
EndIf
If SC8->C8_BASEIPI > 0
	MaFisAlt("IT_BASEIPI",SC8->C8_BASEIPI,nItem)
	MaFisLoad("IT_BASEIPI",SC8->C8_BASEIPI,nItem)
EndIf
If SC8->C8_VALIPI > 0
	MaFisAlt("IT_VALIPI",SC8->C8_VALIPI,nItem)
	MaFisLoad("IT_VALIPI",SC8->C8_VALIPI,nItem)
EndIf
If SC8->C8_BASEISS > 0
	MaFisAlt("IT_BASEISS",SC8->C8_BASEISS,nItem)
	MaFisLoad("IT_BASEISS",SC8->C8_BASEISS,nItem)
EndIf 
If SC8->C8_ALIQISS > 0
	MaFisAlt("IT_ALIQISS",SC8->C8_ALIQISS,nItem)
	MaFisLoad("IT_ALIQISS",SC8->C8_ALIQISS,nItem)
EndIf
If SC8->C8_VALISS > 0
	MaFisAlt("IT_VALISS",SC8->C8_VALISS,nItem)
	MaFisLoad("IT_VALISS",SC8->C8_VALISS,nItem)
EndIf
   	If SC8->C8_BASECSL > 0 
 	MaFisAlt("IT_BASECSL",SC8->C8_BASECSL,nItem)
	MaFisLoad("IT_BASECSL",SC8->C8_BASECSL,nItem)				
EndIf	   		
If SC8->C8_BASEPIS > 0 
 	MaFisAlt("IT_BASEPIS",SC8->C8_BASEPIS,nItem)
	MaFisLoad("IT_BASEPIS",SC8->C8_BASEPIS,nItem)				
EndIf			
If SC8->C8_BASECOF > 0 
 	MaFisAlt("IT_BASECOF",SC8->C8_BASECOF,nItem)
	MaFisLoad("IT_BASECOF",SC8->C8_BASECOF,nItem)				
EndIf 
If SC8->C8_ALIQCSL > 0 
 	MaFisAlt("IT_ALIQCSL",SC8->C8_ALIQCSL,nItem)
	MaFisLoad("IT_ALIQCSL",SC8->C8_ALIQCSL,nItem)				
EndIf 
If SC8->C8_ALIQCOF > 0 
 	MaFisAlt("IT_ALIQCOF",SC8->C8_ALIQCOF,nItem)
	MaFisLoad("IT_ALIQCOF",SC8->C8_ALIQCOF,nItem)				
EndIf
If SC8->C8_ALIQPIS > 0    
 	MaFisAlt("IT_ALIQPIS",SC8->C8_ALIQPIS,nItem)
	MaFisLoad("IT_ALIQPIS",SC8->C8_ALIQPIS,nItem)				
EndIf			
If SC8->C8_VALCOF > 0 
 	MaFisAlt("IT_VALCOF",SC8->C8_VALCOF,nItem)
	MaFisLoad("IT_VALCOF",SC8->C8_VALCOF,nItem)
EndIf
If SC8->C8_VALPIS > 0 
 	MaFisAlt("IT_VALPIS",SC8->C8_VALPIS,nItem)
	MaFisLoad("IT_VALPIS",SC8->C8_VALPIS,nItem)				
EndIf		
If SC8->C8_VALCSLL > 0 
 	MaFisAlt("IT_VALCSL",SC8->C8_VALCSLL,nItem)
	MaFisLoad("IT_VALCSL",SC8->C8_VALCSLL,nItem)				
EndIf

//Carrega no array o numero do pedido para averiguação do Tipo de Frete
AAdd( aCabPed,{SC8->C8_NUMPED})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Item possui rateio no pedido.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M2M040ItRa(nItem)
CalcPeso(3)//tratamento para alimentar os campos de peso no cabecalho.

RestArea(aAreaSB1)
RestArea(aAreaSF4)
RestArea(aAreaSC8)
RestArea(aArea)
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M2M040AtuSE2³ Autor ³ Edson Maricate      ³ Data ³11.10.2001 ³±±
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
Static Function M2M040AtuSE2(nOpc,aRecSE2,cCodCat,aRecSE1)

Local aArea     := GetArea()
Local aUsuCta   := Iif(GetMv("MV_LIMPAG")=="S",LimUsuCta(),{})
//Local cCodCat	:= MaFisRet(,"NF_NATUREZA") 
Local nX        := 0
Local nValGer   := 0
Local cChaveSDE := ""
Local cTable    := IIF(SF1->F1_DUPCRED == "1", "SE1" , "SE2" )
Local oTH       := TableHash():New(cTable)

If cPaisLoc != "BRA"
   cMoedaCor  := SF1->F1_MOEDA
EndIf

If nOpc == 1   
	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1")+SF1->F1_PESSOA))
	For nx := 1 to Len(aDupl)
		If aDupl[nx][5] > 0
			aArray := {}
			aAdd(aArray, {"FILIAL"  , xFilial(oTH:cTable) })
			aAdd(aArray, {"SERIE"   , SF1->F1_SERIE })         
			aAdd(aArray, {"NUM"     , SF1->F1_DOC })
			aAdd(aArray, {"TIPO"    , "1" })
			aAdd(aArray, {"CODCAT"  , cCodCat })
			aAdd(aArray, {"EMISSAO" , SF1->F1_EMISSAO })
			aAdd(aArray, {"DTDIGIT" , dDataBase() })
			aAdd(aArray, {"PESSOA"  , SF1->F1_PESSOA })
			aAdd(aArray, {"NOME"    , SA1->A1_NOME })
			aAdd(aArray, {"MOEDA"   , cMoedaCor })
			aAdd(aArray, {"PARCELA" , aDupl[nx][3] })
			aAdd(aArray, {"VENCTO"  , aDupl[nx][4] })
			aAdd(aArray, {"VENCORI" , aDupl[nx][4] })
			aAdd(aArray, {"VENCREA" , DataValida(aDupl[nx][4], POSICIONE("SA1",1,SF1->F1_PESSOA,"A1_VENCIM")) })
			aAdd(aArray, {"VALOR"   , aDupl[nx][5] })
			aAdd(aArray, {"SALDO"   , aDupl[nx][5] })  
			aAdd(aArray, {"DESCRI"  , aDupl[nx][6] })
			aAdd(aArray, {"ORIGEM"  , "SM2M040" })
			//If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
				If aDupl[nx][3] == "01" .Or. aDupl[nx][3] =="  "
					aAdd(aArray, {"VALIRRF"  , MaFisRet(,"NF_VALIRR") })
				Endif
			//EndIf
			If cPaisLoc != "BRA"
			   aAdd(aArray, {"VLCRUZ"  , xMoeda(aDupl[nx][5],Val(cMoedaCor),1,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0)) })
			EndIf
			If IsRateio(aColsSDE,aHeadSDE)
				aAdd(aArray, {"RATEIO"  ,  "S" })
			EndIf
			aAdd(aArray, {"FILORIG"  , cFilAnt })
			aAdd(aArray, {"FLUXO"    , "1" })  //"Sim"   
			aAdd(aArray, {"USUARIO"  , cUsuario() })   			
			aAdd(aArray, {"CNAB"     , "2" })
			//Retorna:
			//[1] - Limite Unitário
			//[2] - Limite Mensal
			//[3] - Valor de Cta no mês
			nValGer += aDupl[nx][5]			
			If Len(aUsuCta) > 0 .And. (aUsuCta[1][3]+nValGer > aUsuCta[1][2] .Or. aDupl[nx][5] > aUsuCta[1][1])
				aAdd(aArray, {"STATUS"  , "5" }) //Bloqueado
			EndIf
			MsUnlock()
			oTH:Set(aArray, .T.)
			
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
		
		DelRatSDE(E2_NUM+E2_SERIE+E2_PESSOA+E2_TIPO+DTOS(E2_EMISSAO))
		
		RecLock("SE2",.F.)
		dbDelete()
		MsUnlock()

	Next nX
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estorno dos titulos a receber                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFAULT aRecSE1 := {}
	For nX := 1 To Len(aRecSE1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorno dos titulos financeiros                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SE1")
		dbGoto(aRecSE1[nX])	
		
		DelRatSDE(E1_NUM+E1_SERIE+E1_PESSOA+E1_TIPO+DTOS(E1_EMISSAO))
		
		RecLock("SE1",.F.)
		dbDelete()
		MsUnlock()
	Next nX
EndIf

//Nota fiscal de devolucao trata titulo NCC
If SF1->F1_TIPO == "2"  //Devolucao
	M2M040E1(nOpc,aRecSE1,cCodCat)
EndIf

RestArea(aArea)

Return(.T.)



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M2M040AtuSE1³ Autor ³ Claudio Silva       ³ Data ³15.12.2008 ³±±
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
±±³          ³documento de entrada e os titulos financeiros, ref. aos      ³±±
±±³          ³titulos de credito de devolucao "NCC"                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M2M040E1(nOpc,aRecSE1,cCodCat)

Local aArea     := GetArea()
Local nX        := 0
Local nxI       := 0
Local nValBrut  := 0
Local nDespesa  := 0
Local nBaseDup
Local nPosNfOri
Local nPosSerOri
Local nPosIteOri
Local nPosQuant

If cPaisLoc != "BRA"
   cMoedaCor  := SF1->F1_MOEDA
EndIf

DEFAULT aRecSE1 := {}

If nOpc == 1
	nPosNfOri := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "D1_NFORI"} )
	nPosSerOri := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "D1_SERIORI"} )
	nPosIteOri := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "D1_ITEMORI"} )
	nPosQuant := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "D1_QUANT"} )

	For nxI := 1 To Len(oGetDados:aCols)

	   //Não analisa GetDados deletada.
	   If !oGetDados:aCols[nxI][Len(oGetDados:aCols[nxI])] 
			//Busco o item original, para saber se o valor devolvido é diferente do original.
			SD2->(dbSetOrder(1))
			If SD2->(dbSeek(xFilial("SD2")+oGetDados:aCols[nxI][nPosNfOri]+oGetDados:aCols[nxI][nPosSerOri]+SF1->F1_Pessoa+"1"+oGetDados:aCols[nxI][nPosIteOri]))
				//Verifica se o valor original é diferente do atual, aplicando regra de 3.
				If oGetDados:aCols[nxI][nPosQuant] <> SD2->D2_Quant
					nBaseDup := SD2->D2_BaseDup
					If GetMv("MV_FRETDEV") == "1"
						nBaseDup -= SD2->D2_FRETE
					EndIf
					nValBrut+=(nBaseDup*oGetDados:aCols[nxI][nPosQuant])/SD2->D2_Quant
				Else
					nBaseDup := SD2->D2_BaseDup
					If GetMv("MV_FRETDEV") == "1"
						nBaseDup -= SD2->D2_FRETE
					EndIf
					nValBrut+=nBaseDup
				EndIf
			EndIf
		EndIf

	Next nxI
EndIf

If nOpc == 1 .And. nValBrut > 0
	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1")+SF1->F1_PESSOA))

	dbSelectArea("SE1")
	RecLock("SE1",.T.)
	SE1->E1_FILIAL      := xFilial("SE1")
	SE1->E1_SERIE 		:= SF1->F1_SERIE         
	SE1->E1_NUM   		:= SF1->F1_DOC
	SE1->E1_TIPO  		:= MVCRNEG
	SE1->E1_CODCAT		:= cCodCat
	SE1->E1_EMISSAO		:= SF1->F1_EMISSAO
	SE1->E1_DTDIGIT		:= dDataBase()
	SE1->E1_PESSOA		:= SF1->F1_PESSOA
	SE1->E1_NOME		:= SA1->A1_NOME
	SE1->E1_MOEDA		:= cMoedaCor
	SE1->E1_PARCELA		:= ""
	SE1->E1_VENCTO		:= dDataBase()
	SE1->E1_VENCORI		:= SE1->E1_VENCTO
	SE1->E1_VENCREA		:= DataValida(dDataBase(), POSICIONE("SA1",1,SF1->F1_PESSOA,"A1_VENCIM"))
	SE1->E1_VALOR		:= nValBrut//SF1->F1_VALBRUT
	SE1->E1_SALDO		:= nValBrut//SF1->F1_VALBRUT
	SE1->E1_DESCRI    	:= "CREDITO DE DEVOLUCAO"
	SE1->E1_ORIGEM	   	:= "SM2M040"

	If cPaisLoc != "BRA"
	   SE1->E1_VLCRUZ		:= xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,SE1->E1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
	EndIf

	SE1->E1_FILORIG		:= cFilAnt
	SE1->E1_FLUXO		:= "1" //"Sim"   
//	SE1->E1_USUARIO		:= cUsuario()   			
	SE1->E1_CNAB 		:= "2"
	MsUnlock()

Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estorno dos titulos de credito                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFAULT aRecSE1 := {}
	For nX := 1 To Len(aRecSE1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorno dos titulos financeiros                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SE1")
		dbGoto(aRecSE1[nX])	
		If RecLock('SE1',.F.)
			DbDelete()
		MsUnlock()
		EndIf
	Next nX

EndIf

RestArea(aArea)

Return(.T.)



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaCanDelF1³ Autor ³ Edson Maricate        ³ Data ³11.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de validacao da exclusao de uma nota fiscal de entrada³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero do Registro do SF1.                       (OPC)³±±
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
Function MaCanDelF1(nRecSF1, aRecSE2, lHelp, aRecSE1)

Local lRetorno := .T.
Local cFilCod  := ""
Local nSpedExc 		:= Iif ( ValType( GetMV("MV_SPEDEXC") ) == "N" .And. !Empty( GetMV("MV_SPEDEXC") )  ,GetMV("MV_SPEDEXC") , 24 ) // Praze de cancelamento da Nota Fiscal Eletrônica
Local nHoras		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa os parametros da Rotina                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT lHelp	:= .T.
DEFAULT aRecSE2 := {}
DEFAULT aRecSE1 := {}

If nRecSF1 <> Nil
	dbSelectArea("SF1")
	dbGoto(nRecSF1)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se as duplicatas podem ser excluidas  SE2           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRetorno
	cFilCod := xFilial("SE2")

	dbSelectArea("SE2")
	dbSetOrder(2)
	dbSeek(cFilCod+SF1->F1_PESSOA+SF1->F1_DOC)
	While ( !Eof() .And. lRetorno .And. SE2->E2_FILIAL == cFilCod .And.;
		SF1->F1_PESSOA == SE2->E2_PESSOA .And.;
		SF1->F1_DOC == SE2->E2_NUM )
		//
		If SE2->E2_TIPO == "1" .And. SE2->E2_SERIE == SF1->F1_SERIE ;
			.And. LEFT(SE2->E2_FILORIG, Len(Alltrim(SF1->F1_FILIAL))) == Alltrim(SF1->F1_FILIAL)
			//
			If SE2->E2_SALDO != SE2->E2_VALOR
				If lHelp
					HELP(2,"TITBX",STR0061,STR0062) //"Este documento nao podera ser excluido pois os titulos financeiros a pagar gerados por este documento ja foram baixados."###"Verifique o saldo dos titulos gerados no contas a Pagar."
					lRetorno := .F.
				EndIf
			EndIf           
			If !Empty(SE2->E2_NUMBOR) .And. lRetorno
				If lHelp
					HELP(2,"BORDERO","Este documento esta vinculado a um bordero!","Para cancelar este título é necessário cancelar o bordero!") 
					lRetorno := .F.
				EndIf
				lRetorno	 := .F.
			EndIf
			aadd(aRecSE2,SE2->(RecNo()) )
		EndIf
		dbSelectArea("SE2")
		dbSkip()
	EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica prazo de exclusão conforme NT 006/2011 - SOMENTE NFE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	
	If SF1->F1_FORMUL == "1" .And. Alltrim(SF1->F1_ESPECIE) $ "SPED" .And. ;
				SF1->(FieldPos("F1_FIMP")) > 0
		If SF1->F1_FIMP $ "S" //Somente Formul Prórip "S" e Espécie "SPED" - Legendas : Autorizada e Transmitida | Verde e Azul
			nHoras := SubtHoras(	IIF(SF1->(FieldPos("F1_DAUTNFE")) <> 0 .And. !Empty(SF1->F1_DAUTNFE), ;	
																	SF1->F1_DAUTNFE , SF1->F1_DTDIGIT ),;
																	IIF(SF1->(FieldPos("F1_HAUTNFE")) <> 0 .And. !Empty(SF1->F1_HAUTNFE),;
																	SF1->F1_HAUTNFE,SF1->F1_HORA),;
																	dDataBase, Left(Time(),5) )
			If nHoras > nSpedExc // Validando parâmetro com nota.
				If lHelp
					Help(2,"VLDSPEDEXC",STR0217,STR0218)
				EndIf
				lRetorno := .F.
			Else	 
				lRetorno := .T.
			EndIf
		ElseIf (SF1->F1_FIMP$"T")
			If lHelp
  			Help(2,"VLDSPEDEXC",STR0226,STR0227)
  		EndIf  
			lRetorno := .F.
		Else
			lRetorno := .T.
   EndIf
	EndIf	

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se as duplicatas podem ser excluidas  SE1           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRetorno
	cFilCod := xFilial("SE1")

	dbSelectArea("SE1")
	dbSetOrder(2)
	dbSeek(cFilCod+SF1->F1_PESSOA+SF1->F1_DOC)
	While ( !Eof() .And. lRetorno .And. SE1->E1_FILIAL == cFilCod .And.;
		SF1->F1_PESSOA == SE1->E1_PESSOA .And.;
		SF1->F1_DOC    == SE1->E1_NUM )
		//
		If (SE1->E1_TIPO == MVCRNEG .Or. SF1->F1_DUPCRED == "1" ) .And. SE1->E1_SERIE == SF1->F1_SERIE ;
			.And. LEFT(SE1->E1_FILORIG, Len(Alltrim(SF1->F1_FILIAL))) == Alltrim(SF1->F1_FILIAL)
			//
			If SE1->E1_SALDO != SE1->E1_VALOR
				If lHelp
					HELP(2,"TITBX2","Este documento nao podera ser excluido pois os titulos financeiros de credito gerados por este documento ja foram baixados.","Verifique o saldo dos titulos gerados no contas a Receber.")
					lRetorno := .F.
				EndIf
				lRet	 := .F.
			EndIf
			aadd(aRecSE1,SE1->(RecNo()) )
		EndIf
		dbSelectArea("SE1")
		dbSkip()
	EndDo
EndIf                   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Ordem de serviço gerou pedido de venda.         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRetorno .And. !Empty(SF1->F1_NUMOS)
	dbSelectArea("AB6")
	dbSetOrder(1)
	dbSeek(xFilial("AB6")+SF1->F1_NUMOS)
	If AB6->(!Eof()) .And. AB6->AB6_STATUS == "P"
		HELP(2,"OS_FAT","Este documento de entrada gerou uma ordem de serviço que já estava faturada.","Verifique a Ordem de Serviço. "+SF1->F1_NUMOS)
		lRetorno := .F.
	EndIf
	
	If lRetorno
		dbSelectArea("AB9")
		dbSetOrder(1)
		If dbSeek(xFilial("AB9")+SF1->F1_NUMOS)
			HELP(2,"TEMAPONTA", STR0228, STR0229 +SF1->F1_NUMOS) //"Este documento de entrada gerou uma ordem de serviço que já tem apontamentos."###"Verifique a Ordem de Serviço "
			lRetorno := .F.
		EndIf
	EndIf
EndIf

Return lRetorno



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M040Tipo³ Autor ³ Edson Maricate        ³ Data ³20.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao do Tipo da Nota Fiscal de Entrada                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M040Tipo()
Local ny
Local cTipo		:= ""
Local oModelAct	:= FwModelActive()
Local oModelSF1
Local oModelSD1

If ValType(oModelAct) == "O" .And. oModelAct:GetId() == "SM2M040
	
	oModelSF1	:= oModelAct:GetModel("SF1MASTER")
	oModelSD1	:= oModelAct:GetModel("SD1DETAIL")
	
	Private oView 	:= FWViewActive()
	
	Do Case
		Case oModelSF1:GetValue("F1_TIPO") == "1"
			cTipo := "N"
		Case oModelSF1:GetValue("F1_TIPO") == "2"
			cTipo := "D"
		Case oModelSF1:GetValue("F1_TIPO") == "3"
			cTipo := "C"
		Case oModelSF1:GetValue("F1_TIPO") == "4"
			cTipo := "B"		
		Case oModelSF1:GetValue("F1_TIPO") == "6"
			cTipo := "I"
		Case oModelSF1:GetValue("F1_TIPO") == "7"
			cTipo := "P"
	EndCase
	
	If MaFisFound("NF") .And. cTipo <> MafisRet(,"NF_TIPONF")
		cCondicao	:= 	CriaVar("SF1","F1_COND")
	
		dbSelectArea("SD1")
	
		If oModelSD1:Length() == 0
			oModelSD1:AddLine()
		EndIf
		
		MaFisAlt("NF_CLIFOR",	IIf(cTipo $ "DB", "C", "F"))
		MaFisAlt("NF_TIPONF", cTipo)
		MaFisClear()
		Eval(bGDRefresh)
		Eval(bRefresh)
	EndIf
Else
	Do Case
		Case M->F1_TIPO == "1"
			cTipo := "N"
		Case M->F1_TIPO == "2"
			cTipo := "D"
		Case M->F1_TIPO == "3"
			cTipo := "C"
		Case M->F1_TIPO == "4"
			cTipo := "B"		
		Case M->F1_TIPO == "6"
			cTipo := "I"
		Case M->F1_TIPO == "7"
			cTipo := "P"
	EndCase
	
	If MaFisFound("NF") .And. cTipo<> MafisRet(,"NF_TIPONF")
		cCondicao	:= 	CriaVar("SF1","F1_COND")
		oGetDados:aCols 		:= {}
		dbSelectArea("SD1")
		aadd(oGetDados:aCols,Array(Len(oGetDados:aHeader)+1))
		For ny := 1 to Len(oGetDados:aHeader)
			If Trim(oGetDados:aHeader[ny][2]) == "D1_ITEM"
				oGetDados:aCols[1][ny] 	:= "01"
			Else
				oGetDados:aCols[1][ny] := CriaVar("SD1",oGetDados:aHeader[ny][2])
			EndIf
			oGetDados:aCols[1][Len(oGetDados:aHeader)+1] := .F.
		Next ny
		MaFisAlt("NF_CLIFOR",IIf(cTipo$"DB","C","F"))
		MaFisAlt("NF_TIPONF",cTipo)
		MaFisClear()
		Eval(bGDRefresh)
		Eval(bRefresh)
	EndIf
EndIf

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M040Legen³ Autor ³ Edson Maricate       ³ Data ³20-02-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria uma janela contendo a legenda da mBrowse ou retorna a  ³±±
±±³          ³para o BROWSE                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M040Legen(nReg)
Local uRetorno := .T.
Local aLegenda := {	{"BR_PRETO"		, STR0132},;//"NF. Cancelada"
					{"BR_VERDE"		,STR0079},;	 //"NF.Normal"
					{"BR_VERMELHO"	,STR0051},;	 //"NF.Devolucao"
					{"BR_AZUL"	   , STR0052},; //"NF.Complemento preco"
					{"BR_MARROM"	, STR0112},;//"NF.Complemento de ICMS"
					{"BR_AMARELO"	, STR0113},;
					{"BR_LARANJA"	, STR0133}}//NF. Beneficiamento
					

If nReg = Nil
	uRetorno := {}
	Aadd(uRetorno, { {|| SF1->F1_STATUS $ "2" }, aLegenda[1][1]})
	Aadd(uRetorno, { {|| SF1->F1_TIPO=="1"}	, aLegenda[2][1]})
	Aadd(uRetorno, { {|| SF1->F1_TIPO=="2"}	, aLegenda[3][1]})
	Aadd(uRetorno, { {|| SF1->F1_TIPO=="3"}	, aLegenda[4][1]})
	Aadd(uRetorno, { {|| SF1->F1_TIPO=="6"}	, aLegenda[5][1]})
	Aadd(uRetorno, { {|| SF1->F1_TIPO=="7"}	, aLegenda[6][1]})
	Aadd(uRetorno, { {|| SF1->F1_TIPO=="4"}	, aLegenda[7][1]})		
	
Else
	BrwLegenda(STR0023, STR0006, aLegenda) //"Documento de Entrada"###"Legenda"
Endif

Return uRetorno

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M040TudOk³ Autor ³ Edson Maricate       ³ Data ³20-02-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se todos os dados da NF estao preenchidos correta- ³±±
±±³          ³mente.                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data   | BOPS  ³Manutencao Efetuada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo   ³31/10/05³       ³Validacao da TES em caso de importacao do  ³±±
±±³Custodio  ³        ³       ³pedido de compra         					     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M040TudOk(lInclui, oGetDados, cSerieAux, cDocAux)
Local lTes1 := .F. 
Local lTes2 := .F.
Local cTes  
Local cChvNFDev
Local lCondNat := .T.
Local lRet := .T.
Local nX
Local nCtd, nPos, nQtdDev
Local aAuxDev   := {}
Local aColsl    := {}
Local aColsSDEl := {}
Local nTotParc  := 0
Local lVlrZero  := .F.
Local nBaseDup  := 0 
Local nBaseConv := 0    
Local nItens    := 0    
Local nPosTes := aScan(oGetDados:aHeader,{|x| AllTrim(x[2])=="D1_TES"})
Local nPed      := 0
Local nGetNota
Local nxI, cMens
Local cItRat    := ""
Local lEx       := IIF(POSICIONE("SA1", 1, M->F1_PESSOA, "A1_EST") == "EX", .T., .F.)
Local dDataEnt
Local cHoraEnt
Local nBsICM    := 0
Local nBsPIS    := 0
Local nBsCOF    := 0
Local cRatObr   := Upper(GetMV("MV_RATOBR"))
Local lRatObr   := Substr(cRatObr,AT("DOCENT=",cRatObr)+7,1) == "1"

If Type("a040Var") == "U"
	Private a040Var	:= 	{0,0,0,0,0,0,0,0,0}
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o preenchimaneto da tes dos itens devido a importacao do pedido de compras ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nItens := 0
For nx:=1 to len(oGetDados:aCols)
	If !oGetDados:aCols[nx][Len(oGetDados:aCols[nx])]
		nItens ++
		If Empty(oGetDados:aCols[nx][nPosTES])
			HELP(2,"TESINV",STR0114)//Existe algum campo obrigatorio em branco     
			lRet := .F.
			Exit
		Endif
	Endif
Next

If lRet
	If Empty(M->F1_ESPECIE)
		Help(2,STR0130,STR0162,STR0095) // "Atenção"###"O Campo Espécie é de preenchimento obrigatório."###"Verifique os dados do cabecalho"
		lRet := .F.
	Endif
Endif

// se NAO for exclusao, deve validar as TES, condicao de pagamento
// valores das duplicatas, itens e cheques

If lRet
	If oGetDados:nMode != 5
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificar se algum item TES gera Duplicata para ³
		//³Validar  Campos Condicao Pagto e Natureza       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nCtd := 1 to Len(oGetDados:aCols)
			If ! oGetDados:aCols[nCtd][Len(oGetDados:aCols[nCtd])]
				cTes := oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_TES"})]
				If SF4->(dBSeek(xFilial("SF4")+cTes)) .And. SF4->F4_DUPLIC == "1"
					lCondNat := .T.
					Exit
				Else
					lCondNat := .F.
				Endif						
		   EndIf
		Next
		
		If lRet
			For nCtd := 1 to Len(oGetDados:aCols) 		
				If  oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_ICMSRET"})]  < 0
					HELP(2,"ICMSRETNEG","Valor do ICMS retido negativo","Verifique os cadastros envolvidos no cálculo de retenção do ICMS solidário" )
					lRet := .F.
				EndIf   
			Next nCtd
		EndIf		
	  
		If lCondNat   // se TES Gera Duplicata Campos Cond./Natureza sao Obrigatorio
			//Base de calculo das duplicatas geradas no financeiro
			nBaseDup := Round(MaFisRet(,"NF_BASEDUP"), 2)
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o Tipo de Frete do Pedido          |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If M->F1_TPFRETE == " "
		      For nPed := 1 to Len(aCabPed)
					dbSelectArea("SC7")
					dbSetOrder(1)  
					dbSeek(SC7->C7_FILIAL+aCabPed[nPed][1])
					If M->F1_TPFRETE == " "
						M->F1_TPFRETE := SC7->C7_TPFRETE
					Else
						If M->F1_TPFRETE <> SC7->C7_TPFRETE
							cMens := ""
							For nxI := 1 To Len(aCabPed)
								cMens += STR0122+aCabPed[nxI][1]+STR0123+IIf(Posicione("SC7",1,aCabPed[nxI][1],"C7_TPFRETE") == "1","CIF","FOB")+"        " //"Pedido "###" Tipo de Frete: "
							Next
							HELP(2,"TPFRETE",STR0124,cMens) //"O Tipo do Frete dos Pedidos é diferente."
							lRet := .F.
							M->F1_TPFRETE := " "
							Exit
						EndIf
					EndIf
			   Next nPed
		   EndIf
		   	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica a condicao de pagamento.           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nBaseDup > 0 .And. Empty(cCondicao) .And. M->F1_TIPO<>"2"
				HELP(2,"CONDPAG",STR0053,STR0054) //"Condicao de pagamento invalida."###"Verifique a condicao de pagamento informada na pasta de Duplicatas."
				oFolder:nOption := 4   
				lRet := .F.
			EndIf
		    
			If Empty(cCodCat) .And. M->F1_TIPO <> "2"
				HELP(2,"NATUREZ",STR0098,STR0099)  //"Categoria obrigatória."###"Selecione uma categoria."
				oFolder:nOption := 4   
				lRet := .F.
			EndIf              
			
			// Converte o valor da base de duplicatas na moeda 1 para a moeda selecionada
			nBaseConv := xMoeda(nBaseDup,1,val(cMoedaCor),M->F1_EMISSAO)
			
			//
			// verifica se o total das parcelas condiz com o valor do documento
			//
			aEval( aDupl,{|aParcela| Iif( aParcela[5] <= 0 .AND. ! lVlrZero ,lVlrZero := .T., );
										,nTotParc += aParcela[5] } )
				
			// se o valor da base das duplicatas for maior q zero e a convertida
			// nao for, nao encontrou o fator de conversao da moeda.
			If nBaseConv <= 0 .AND. nBaseDup > 0 
				HELP(2,"VLRDUPL",STR0106 ,STR0107) //"Não existe cotação para a moeda selecionada."## "Verifique se existe cotação para a moeda selecionada." 
				oFolder:nOption := 4   
				lRet := .F.
			ElseIf ( nBaseConv > 0 .AND. lVlrZero ) .And. M->F1_TIPO <> "2"
				HELP(2,"VLRDUPL",STR0105 ,STR0104 ) //"Não pode existir duplicata(s) sem valor."## "Verifique o(s) valor(es) da(s) duplicata(s)." 
				oFolder:nOption := 4   
				lRet := .F.
			ElseIf (nBaseConv > 0 .AND. nTotParc <> nBaseConv ) .And. M->F1_TIPO <> "2"
				HELP(2,"VLRDUPL",STR0103+ transform(nTotParc-nBaseConv,"@E 99,999,999,999.99") ,STR0104 ) // "A soma dos valores das duplicatas difere do total da nota em "##"Verifique o(s) valor(es) da(s) parcela(s)."
				oFolder:nOption := 4   
				lRet := .F.
			Endif
		EndIf	
	EndIf	
Endif

If lRet     
    lRet := .F.
    nX   := 1
	While !lRet .And. nX <= len(oGetDados:aCols)
		If !oGetDados:aCols[nX][Len(oGetDados:aCols[nX])]
			lRet  := .T.
		EndIf
		nX++
	End
	If !lRet
		HELP(2,"NOITENS",STR0086,STR0087)	 //"Não é possível gravar uma nota fiscal sem itens."###"Selecione pelo menos um produto para efetuar a compra."
	EndIf
	If lRet .And. (oGetDados:nMode == 3 .Or. oGetDados:nMode == 4 )// so incl/alteracao
		For nCtd := 1 to Len(oGetDados:aCols)
        
			cChvNFDev := oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_NFORI"})] 
			If ! Empty(cChvNFDev) .And.!oGetDados:aCols[nCtd][Len(oGetDados:aCols[nCtd])]
				cChvNFDev += oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_SERIORI"})]
				cChvNFDev += M->F1_PESSOA	
				cChvNFDev += "1"
				cChvNFDev += oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_ITEMORI"})]
				nQtdDev   := oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_QUANT"})]
				nPos := Ascan(aAuxDev,{|x| x[1]== cChvNFDev})
            	If nPos > 0
             		aAuxDev[nPos,2] += nQtdDev
	            Else
					AADD(aAuxDev,{ cChvNFDev, nQtdDev })
	    	    EndIf
		    EndIf    
		Next

		For nCtd := 1 TO Len(aAuxDev)		

			SD2->(dbSetOrder(1))
			If SD2->(dbSeek(xFilial("SD2")+aAuxDev[nCtd,1])) //cChvNFDev
			   If SD2->(D2_QUANT-D2_QTDDEV) < aAuxDev[nCtd,2]
			      Aviso(STR0096+SD2->D2_DOC+"/"+SD2->D2_SERIE+" - "+SD2->D2_ITEM,STR0097,{'Ok'},2)
			      lRet := .F.
		    	  Exit
		   		EndIf
			EndIf
		
		Next	
	EndIf
EndIf

If lRet .And. lInclui
	If Len(aColsSDE) > 0 .Or. lRatObr
		aColsl    := aClone(oGetDados:aCols)
		aColsSDEl := aClone(aColsSDE)
		//corrige os arrays eliminando as linhas correspondentes aos itens deletados
		CorrArrRat(@aColsl, @aColsSDEl)
		
		If  Len(aColsSDEl) < Len(aColsl)
			For nX := 1 To Len(aColsl)
				If aScan(aColsSDEl,{|x| x[1] == aColsl[nX][1]}) == 0
					cItRat += aColsl[nX][1] + ", "
				EndIf
			Next nX
			Help(2,"Rateio",STR0230,STR0231+SubStr(cItRat,1,Len(cItRat)-2))//Existem itens no Documento de Entrada que não possuem rateio##É necessário informar o rateio em todos os itens do Documento de Entrada.
			lRet := .F.
		EndIf
	EndIf
	
	If lRet .And. !Empty(a040Var[FRETE]) .And. Empty(M->F1_TPFRETE)
		HELP(2,"",STR0245,STR0246)
		lRet := .F.
	EndIf

	If lRet .And. lEx .And. M->F1_TIPO <> "2"
		aColsl    := aClone(oGetDados:aCols)
		aColsSWNl := aClone(aColsSWN)
		//corrige os arrays eliminando as linhas correspondentes aos itens deletados
		CorrArrRat(@aColsl, @aColsSDEl)
		
		If Len(aColsSWNl) < Len(aColsl)
			For nX := 1 To Len(aColsl)
				If aScan(aColsSDEl,{|x| x[1] == aColsl[nX][1]}) == 0
						cItRat += aColsl[nX][1] + ", "
				EndIf
			Next nX
			HELP(2,"",STR0247,STR0248)
			lRet := .F.
		EndIf		
	EndIf

	If lRet .And. lEx .And. M->F1_TIPO <> "2"
		If Empty(M->F1_INTERM) .Or. Empty(M->F1_VTRANS)
			SmHelp(2, "", STR0263, STR0264)
			lRet := .F. 
		EndIf
	EndIf
	
	If lRet .And. M->F1_DUPCRED == "1" .And. M->F1_TIPO == "2"
		HELP(2,"",STR0253,STR0254)
		lRet := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Consiste valor total da NF (MV_VALNFE)      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lInclui .And. GetMv("MV_VALNFE")=="1"  .And. lRet
	lRet := M2ValTotNF(nBaseConv)
EndIf

If lRet
	GrvPrcTes(M->F1_PESSOA)
EndIf

If lRet .And. lInclui
	dDataEnt := M->F1_DTENTR
	cHoraEnt := M->F1_HRENTR
	
	//Se a data de saída for menor que a de emissão, erro
	If !Empty(dDataEnt) .And. dDataEnt < M->F1_EMISSAO
		SmHELP(2, "DTENTR", STR0265, STR0267)
		lRet:= .F.
	EndIf

	//Se a data de saída for igual a de emissão, mas a hora for menor, erro
	If lRet .And. (Empty(dDataEnt) .Or. dDataEnt == M->F1_EMISSAO) ;
		.And. !Empty(StrTran(cHoraEnt, ":", "")) .And. cHoraEnt != "00:00" ;
		.And. M->F1_HREMIS > cHoraEnt
		//
		SmHELP(2, "HRENTR", STR0266, STR0267)
		lRet:= .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Formulario Proprio          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lInclui .And. lRet
	If M->F1_FORMUL == "2"
		If Len(Alltrim(M->F1_DOC)) < 9
			HELP(2,"NUMDOC",STR0055,STR0056) //"Numero do documento invalido."###"Verifique a numero do documento informado."
			lRet := .F.
		EndIf

	Else
		While (nGetNota := SmallNumLK(@cSerieAux, @cDocAux, .F.)) != 1 ;
			.And. nGetNota != 0
			//
			Sleep(100)
		End

		If nGetNota == 1
			If Alltrim(M->F1_ESPECIE) == "SPED" .And. !IsNumeric(cSerieAux)
				HELP(2,"",STR0250,STR0251) // "Não é permitido utilizar séries não numéricos para notas do tipo SPED" ### "Selecione uma série que contenham apenas números e que seja maior do que zero"
				NFeUnlock()
				lRet := .F.
			Else
				M->F1_DOC	:= cDocAux
				M->F1_SERIE	:= cSerieAux
			EndIf
		Else
			lRet := .F.
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se os impostos ficaram negativos por conta do do imposto de importação ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	For nCtd := 1 to Len(oGetDados:aCols)
		If ! oGetDados:aCols[nCtd][Len(oGetDados:aCols[nCtd])]
			nBsICM := oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_BASEICM"})]
			nBsPIS := oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_BASEPIS"})]
			nBsCOF := oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_BASECOF"})]
			If nBsICM < 0 .Or. nBsPIS < 0 .Or. nBsCOF < 0
				SmHelp(2, "NEGATIVO", STR0268 + oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_CODPROD"})] + "Item: " + oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_ITEM"})], STR0269)
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next nCtd
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040PC

Valida o pedido de compras digitado.  

@author Edson Maricate
@since 21/02/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2M040PC()
Local lRet       := .T.
Local nPosPedido
Local nPosFilial
Local nPosItemPC
Local oModelAct	 := FwModelActive()
Local oModelSD1
Local aAreaSC7   := SC7->(GetArea())

If ValType(oModelAct) == "O" .And. oModelAct:GetId() == "SM2M040"

	oModelSD1 := oModelAct:GetModel("SD1DETAIL")

	DbSelectArea("SC7")
	SC7->(DbSetOrder(1)) //C7_FILIAL, C7_NUMPED

	If EMPTY(oModelSD1:GetValue("D1_FILPED"))
		If !SC7->(DbSeek(xFilial("SC7")+oModelSD1:GetValue("D1_NUMPED")))
			HELP(2,"REGNOIS", "O pedido de compra informado é inválido - Pedido "+ALLTRIM(oModelSD1:GetValue("D1_NUMPED"))+".", "Verifique o número do pedido informado.")	
			lRet := .F.
		EndIf
	Else	
		If !SC7->(DbSeek(oModelSD1:GetValue("D1_FILPED")+oModelSD1:GetValue("D1_NUMPED")))
			HELP(2,"REGNOIS", "O pedido de compra informado é inválido - Pedido "+ALLTRIM(oModelSD1:GetValue("D1_NUMPED"))+".", "Verifique o número do pedido informado.")	
			lRet := .F.
		EndIf
	EndIf
Else

	nPosPedido := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_NUMPED" })
	nPosFilial := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_FILPED" })
	nPosItemPC := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_ITEMPC" })

	If dbSeek(aCols[n][nPosFilial]+aCols[n][nPosPedido])
		oGetDados:aCols[n][nPosItemPC] := CriaVar("SD1","D1_ITEMPC")
	Else
		HELP(2,"REGNOIS","","")
		lRet := .F.
	EndIf
EndIf

RestArea(aAreaSC7)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040IT

Valida o item do Pedido de Compras.

@author Edson Maricate
@since 22/02/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2M040IT()

Local aArea      := GetArea()
Local aAreaSC8   := SC8->(GetArea())
Local oModelAct	 := FwModelActive()
Local oModelSD1
Local nLinSD1
Local nPosQTD
Local nPosPrd
Local nPosFilPed
Local nPosPedido
Local nPosItemPC
Local cItem
Local lRet		 := .F.
Local nFreeQt    := 0
Local nX		 := 0
Local cChave

If ValType(oModelAct) == "O" .And. oModelAct:GetId() == "SM2M040"

	oModelSD1  := oModelAct:GetModel("SD1DETAIL")
	nLinSD1	   := oModelSD1:GetLine()

	If !Empty(oModelSD1:GetValue("D1_NUMPED"))
		DbSelectArea("SC8")
		DbSetOrder(1) //C8_FILIAL, C8_NUMPED, C8_ITEM
		cChave := oModelSD1:GetValue("D1_FILPED")
		If Empty(cChave)
			cChave := xFilial("SC8")
			oModelSD1:LoadValue("D1_FILPED", cChave)
		EndIf
		cChave += oModelSD1:GetValue("D1_NUMPED")+oModelSD1:GetValue("D1_ITEMPC")
		ConOut("CHAVE BUSCA PEDIDO: " + cChave)
		If SC8->(DbSeek(cChave))
			nFreeQT := 0
			For nx := 1 To oModelSD1:Length()
				If 	!oModelSD1:IsDeleted() .AND. oModelSD1:GetValue("D1_CODPROD", nx) == SC8->C8_CODPROD .And. ;
					oModelSD1:GetValue("D1_NUMPED", nx) == SC8->C8_NUMPED .And. oModelSD1:GetValue("D1_ITEMPC", nx) == SC8->C8_ITEM .And. nx <> nLinSD1
					
					nFreeQT += oModelSD1:GetValue("D1_QUANT", nx)
				EndIf
			Next

			If (nFreeQT := SC8->C8_QUANT - SC8->C8_QUJE - nFreeQT) > 0
				M040SC8ToaCols(SC8->(RecNo()), nLinSD1, IIf(Empty(oModelSD1:GetValue("D1_QUANT")) .Or. oModelSD1:GetValue("D1_QUANT") > nFreeQt, nFreeQt, oModelSD1:GetValue("D1_QUANT")), oModelSD1:GetValue("D1_ITEMPC"), oModelSD1)
				lRet 	:= .T.
			Else
				HELP(2,"SALPED", STR0057, STR0058) //"Este item do pedido de compras nao possui mais saldo."###"Verifique o saldo do pedido informado."
			EndIf
		Else
			HELP(2, "REGNOIS", "Pedido de compra não encontrado.", "")
		EndIf
	Else
		HELP(2, "REGNOIS", "Pedido de compra não encontrado.")
	EndIf
Else

	nPosQTD    := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_QUANT" })
	nPosPrd    := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_CODPROD" })
	nPosFilPed := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_FILPED" })
	nPosPedido := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_NUMPED" })
	nPosItemPC := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_ITEMPC" })
	cItem      := &(ReadVar())
	
	If !Empty(aCols[n][nPosPedido])
		dbSelectArea("SC8")
		dbSetOrder(1)
		If dbSeek(aCols[n][nPosFilPed]+aCols[n][nPosPedido]+cItem)
			nFreeQT := 0
			For nx := 1 To Len( aCols )
				If (nx # n) .And. ;
						(aCols[nx,nPosPrd] == C8_CODPROD) .And. ;
						(aCols[nx,nPosPedido] == C8_NUM) .And. ;
						(aCols[nx,nPosItemPC] == C8_ITEM) .And. ;
						!ATail( aCols[nx] )
					nFreeQT += aCols[nx,nPosQTD]
				EndIf
			Next
			If (nFreeQT:=C8_QUANT-C8_QUJE-nFreeQT) > 0
				M040SC8ToaCols(SC8->(RecNo()),oGetDados:nAT,IIf(Empty(aCols[n][nPosQtd]).Or.aCols[n][nPosQtd]>nFreeQt,nFreeQt,aCols[n][nPosQtd]),cItem,oGetDados)
				lRet 	:= .T.
			Else
				HELP(2,"SALPED",STR0057,STR0058) //"Este item do pedido de compras nao possui mais saldo."###"Verifique o saldo do pedido informado."
			EndIf
		Else
			HELP(2,"REGNOIS","","")
		EndIf
	Else
		HELP("   ",1,"REGNOIS")
	EndIf
EndIf

RestArea(aAreaSC8)
RestArea(aArea)
Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³StatusPC ³ Autor ³ Edson Maricate         ³ Data ³01.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Analisa a Situacao do Pedido de Compras                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³StatusPC(ExpA1)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ExpA1 = Array com Nro do Pedido                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SM2M040    												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function StatusPC(aPedidos)
Local cStatus  := ""
Local aArea	   := GetArea()
Local nCntFor  := 0
Local cCodFil  := xFilial("SC8")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa a situacao do Pedido de Compras              ³
//³ Status : 1 - PC em Aberto                            ³
//³          2 - PC Atendido Parcialmente                ³
//³          3 - PC Atendido                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCntFor := 1 To Len(aPedidos)
	cStatus	:= ""
	
	//Atualiza estrutura quando formato antigo
	If valtype(aPedidos[nCntFor]) == "C"
		aPedidos[nCntFor] := {cCodFil,aPedidos[nCntFor]}
	EndIf
	
	dbSelectArea("SC8")
	dbSetOrder(1)
	dbSeek(aPedidos[nCntFor,1]+aPedidos[nCntFor,2])
	While ( !Eof() .And. SC8->C8_FILIAL == aPedidos[nCntFor,1] .And. aPedidos[nCntFor,2] == SC8->C8_NUMPED )
		If SC8->C8_QUJE == 0
			cStatus +="1"
		ElseIf SC8->C8_QUJE==SC8->C8_QUANT
			cStatus +="3"
		ElseIf SC8->C8_QUJE > 0
			cStatus +="2"
		EndIf
		dbSkip()
	EndDo
	dbSelectArea("SC7")
	dbSetOrder(1)
	If dbSeek(aPedidos[nCntFor,1]+aPedidos[nCntFor,2])
		RecLock("SC7",.F.)
		SC7->C7_STATUS := Iif("2" $ cStatus .oR. ("1"$cStatus.And."3"$cStatus),"2",Iif("1" $ cStatus,"1","3" ))
		MsUnLock()
	EndIf
Next nCntFor

RestArea(aArea)
Return(.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040TOT

Valida o valor total digitado no Documento de Entrada.

@author Edson Maricate
@since 01/03/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2M040Tot()
Local lRet	:= .T.
Local aArea		:= GetArea()
Local nPQuant
Local nPPreco
Local nQuant	:= 0
Local nPreco	:= 0
Local nDif		:= 0
Local nx
Local oModelAct	:= FwModelActive()
Local oModelSF1
Local oModelSD1

lRet := Positivo()

If ValType(oModelAct) == "O" .And. oModelAct:GetId() == "SM2M040"

	oModelSF1	:= oModelAct:GetModel("SF1MASTER")
	oModelSD1	:= oModelAct:GetModel("SD1DETAIL")

	If !EMPTY(oModelSD1:GetValue("D1_QUANT")) .AND. !EMPTY(oModelSD1:GetValue("D1_PRCUNI")) .AND. !EMPTY(oModelSD1:GetValue("D1_TOTAL"))// .AND. oModelSD1:IsFieldUpdated("D1_TOTAL")
	 
		nDif := NoRound(oModelSD1:GetValue("D1_QUANT") * oModelSD1:GetValue("D1_PRCUNI"), 2) - oModelSD1:GetValue("D1_TOTAL")
			
		If GetMv("MV_ALTTOT") == "2"
			If nDif < 0
				nDif := -(nDif)
			EndIf
			
			If oModelSF1:GetValue("F1_TIPO") $ '1|2|4' .And. nDif > 0.09
				HELP(2, "TOTAL", STR0059, STR0060) //"Valor total invalido."###"Verifique o valor informado."
				lRet := .F.
			EndIf
		Else
			nDif := Abs(NoRound(oModelSD1:GetValue("D1_QUANT") * oModelSD1:GetValue("D1_PRCUNI"), 2) - oModelSD1:GetValue("D1_TOTAL"))
		EndIf
	
	EndIf
Else

	nPQuant   := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_QUANT"})
	nPPreco   := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_PRCUNI"})

	If nPQuant > 0
		nQuant := aCols[n][nPQuant]
	EndIf
	If nPPreco > 0
		nPreco := aCols[n][nPPreco]
	EndIf
	
	nDif		:= NoRound(nQuant*nPreco,2)-M->D1_TOTAL
	If GetMv("MV_ALTTOT") == "2"
		If nDif < 0
			nDif := -(nDif)
		EndIf
		
		If M->F1_TIPO$'1|2|4' .And. nDif > 0.09
			HELP(2,"TOTAL",STR0059,STR0060) //"Valor total invalido."###"Verifique o valor informado."
			lRet := .F.
		EndIf
	Else
		nDif		:= Abs(NoRound(nQuant*nPreco,2)-M->D1_TOTAL)
	EndIf
EndIf

RestArea(aArea)
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M2M040Orig³ Autor ³ Edson Maricate        ³ Data ³07.03.2002 ³±±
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
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Daniel Matos ³19/05/08³      ³ Tratar a validação dos campos de origem³±±
±±³              ³        ³      ³ na validação da linha do grid.         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M040Orig(oGetDados, cDocOri, cSerieOri, cItemOri)

Local nSavQual
Local aList		:= {}
Local aArea     := GetArea()
Local nOpca		:= 0
Local cPessoa
Local cProduto
Local nPosProd
Local nPosNFDev
Local nPosSerDev
Local nPosItDev
Local nPosQt
Local nX		:= 0
Local cFilCod   := ""
Local lGeraList := .T.
Local nTmItem   := FieldDic("D1_ITEM",SD_FSIZE,"SD1")//Tamanho do campo D1_ITEM
Local nItem     := 0            
Local nSalNF	:= 0
Local nTamDoc 	:= 0 
Local nTamPrd 	:= 0
Local nCount    := 0
Local nX        := 0
Local oOk       := LoadBitmap( GetResources(), "LBOK")
Local oNo       := LoadBitmap( GetResources(), "LBNO")
Local aParam    := {}
Local cSerie    := Space(Len(SF2->F2_SERIE))
Local cNFDe     := Space(Len(SF2->F2_DOC))
Local cNFAte    := Space(Len(SF2->F2_DOC))
Local cNomPerg  := FunName()+xFilial("SF1")
Local lTodas    := .F.
Local cTesInfo
Local cTesInfo2
Local cNfOri    := ""
Local cSerOri   := ""
Local lRet      := .T.
Local oModelAct := FwModelActive()

Private aNFItem	:= {" "}


If ValType(oModelAct) == "O" .And. oModelAct:GetId() == "SM2M040"
	cPessoa		:= ""
	cProduto		:= ""
	
	Private aNFItem		:= {" "}
	Private oGetDados
	
	Default cDocOri		:= ""
	CONOUT(cDocOri + " *************")
	Default cSerieOri	:= ""
	CONOUT(cSerieOri + " *************")
	Default cItemOri	:= ""
	CONOUT(cItemOri + " *************")
	
	If !EMPTY(cDocOri) .AND. !EMPTY(cSerieOri) .AND. !EMPTY(cItemOri)
	
		oGetDados 	:= oModelAct:GetModel("SD1DETAIL")
		
		If oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "1|2|4"
	
			If oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "2" //Devolucao
	
				If oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "2"
					MaFisIni(oModelAct:GetValue("SF1MASTER", "F1_PESSOA"), "C", "D", Nil, aRelImp,, .F.)
				Endif
	
				dbSelectArea("SD2")
				dbSetOrder(13) //D2_FILIAL, D2_DOC, D2_SERIE, D2_PESSOA, D2_ITEM, D2_TIPO
				If dbSeek(xFilial("SD2")+cDocOri+cSerieOri+oModelAct:GetValue("SF1MASTER", "F1_PESSOA")+cItemOri+"1")
					nSalNF	:= SD2->D2_QUANT - SD2->D2_QTDDEV
									
					For nx := 1 to oGetDados:Length()
						oGetDados:GoLine(nx)								
						If oGetDados:GetValue("D1_CODPROD") == SD2->D2_CODPROD .And. ;
							oGetDados:GetValue("D1_NFORI") == SD2->D2_DOC .And. ;
							oGetDados:GetValue("D1_SERIORI") == SD2->D2_SERIE .And.;
							oGetDados:GetValue("D1_ITEMORI") == SD2->D2_ITEM .And. ;
							!oGetDados:IsDeleted()
							nSalNF -= oGetDados:GetValue("D1_QUANT")
						EndIf
					Next
							
					If nSalNF > 0
						aAdd(aList, {.T.,D2_DOC,D2_SERIE,D2_ITEM,D2_CODPROD,D2_EMISSAO,TransForm(nSalNF,PesqPict("SD2","D2_QUANT")),Transform(D2_PRCUNI,PesqPict("SD2","D2_PRCUNI")),SD2->D2_LOTE,SD2->D2_DTFABRI,SD2->D2_DTVALID, {SD2->(RecNo()),nSalNF}})
					EndIf
				EndIf
	
			ElseIf oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "1" //Normal
	
				dbSelectArea("SD2")
				dbSetOrder(13) //D2_FILIAL, D2_DOC, D2_SERIE, D2_PESSOA, D2_ITEM, D2_TIPO
				If dbSeek(xFilial("SD2")+cDocOri+cSerieOri+oModelAct:GetValue("SF1MASTER", "F1_PESSOA")+cItemOri)				
					While 	!SD2->(EOF()) .AND. xFilial("SD2") == SD2->D2_FILIAL .AND. SD2->D2_DOC == cDocOri .AND. SD2->D2_SERIE == cSerieOri .AND. ; 
							SD2->D2_PESSOA == oModelAct:GetValue("SF1MASTER", "F1_PESSOA") .AND. SD2->D2_ITEM == cItemOri
							  
						If oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "1|4" .AND. SF4TIPOD(SD2->D2_TES) == "R"				
							nSalNF	:= SD2->D2_QUANT - SD2->D2_QTDDEV
							For nx := 1 to oGetDados:Length()
								oGetDados:GoLine(nx)								
								If oGetDados:GetValue("D1_CODPROD") == SD2->D2_CODPROD .And. ;
									oGetDados:GetValue("D1_NFORI") == SD2->D2_DOC .And. ;
									oGetDados:GetValue("D1_SERIORI") == SD2->D2_SERIE .And.;
									oGetDados:GetValue("D1_ITEMORI") == SD2->D2_ITEM .And. ;
									!oGetDados:IsDeleted()
									nSalNF -= oGetDados:GetValue("D1_QUANT")
								EndIf
							Next
	
							If nSalNF > 0  .And. ((SD2->D2_TIPO =="1" .OR. SD2->D2_TIPO == "4") .AND. (SF4TIPOD(SD2->D2_TES)!= "D"))
								nTamDoc := Len(SB6->B6_DOC)
								nTamPrd := Len(SB6->B6_PRODUTO)
								SB6->(dbSetOrder(1))
								SB6->(dbSeek(xFilial("SB6")+SD2->D2_CODPROD+SD2->D2_PESSOA+SD2->D2_IDENTB6))
								If SB6->(!Eof()) .And. SB6->B6_SALDO > 0
									aAdd(aList,{.T.,D2_DOC,D2_SERIE,D2_ITEM,D2_CODPROD,D2_EMISSAO,TransForm(SB6->B6_SALDO,PesqPict("SD2","D2_QUANT")),Transform(D2_PRCUNI,PesqPict("SD2","D2_PRCUNI")),SD2->D2_LOTE,SD2->D2_DTFABRI,SD2->D2_DTVALID, {SD2->(RecNo()),SB6->B6_SALDO}})
								EndIf
							EndIf
						EndIf
											
						SD2->(DbSkip())
					EndDo
				EndIf				
			EndIf
	
			If Len(aList) > 0
				aAddItens(aList, "1")
			Else
				HELP(2,"NAODEV",STR0068,STR0069) //"Nao existem documentos de saida para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
				lRet := .F.
			EndIf
			
		ElseIf oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "3|6|7"
	
			dbSelectArea("SD1")
			dbSetOrder(15)
			If dbSeek(xFilial("SD1")+cDocOri+cSerieOri+oModelAct:GetValue("SF1MASTER", "F1_PESSOA")+cItemOri+"1") //D1_FILIAL, D1_DOC, D1_SERIE, D1_PESSOA, D1_ITEM, D1_TIPO
				While !SD1->(EOF()) .AND. xFilial("SD1") == SD1->D1_FILIAL .AND. SD1->D1_DOC == cDocOri .AND. SD1->D1_SERIE == cSerieOri .AND. ; 
							SD1->D1_PESSOA == oModelAct:GetValue("SF1MASTER", "F1_PESSOA") .AND. SD1->D1_ITEM == cItemOri 
					If !SD1->D1_TIPO $ "3|6|7"
						lGeraList := .T.
						For nx := 1 to oGetDados:Length()
							oGetDados:GoLine(nx)								
							If oGetDados:GetValue("D1_CODPROD") == SD1->D1_CODPROD .And. ;
								oGetDados:GetValue("D1_NFORI") == SD1->D1_DOC .And. ;
								oGetDados:GetValue("D1_SERIORI") == SD1->D1_SERIE .And.;
								oGetDados:GetValue("D1_ITEMORI") == SD1->D1_ITEM .And. ;
								!oGetDados:IsDeleted()
								lGeraList := .F.
							EndIf
						Next
							
					EndIf
						
					If lGeraList .And. SD1->D1_TIPO == "1"
						aAdd(aList,{.T.,D1_DOC,D1_SERIE,D1_ITEM,D1_CODPROD,D1_EMISSAO,TransForm(D1_QUANT,PesqPict("SD1","D1_QUANT")),Transform(D1_PRCUNI,PesqPict("SD1","D1_PRCUNI")),SD1->D1_LOTE,SD1->D1_DTFABRI,SD1->D1_DTVALID, SD1->(RecNo())})
					EndIf
					 	
					SD1->( dbSkip() )
				EndDo
			EndIf			
	
			If Len (aList) > 0
				aAddItens(aList, "2")
			Else
				HELP(2,"NAODEV",STR0071,STR0069) //"Nao existem documentos de entrada disponiveis para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
				lRet := .F.
			EndIf
		
		EndIf
			
	Else
	
		oGetDados 	:= oModelAct:GetModel("SD1DETAIL")
		cPessoa		:= oModelAct:GetValue("SF1MASTER", "F1_PESSOA")
		cProduto	:= oGetDados:GetValue("D1_CODPROD")
	
		aAdd(aParam,{1,"Serie da Nota Fiscal",	cSerie,"@!",".T.","",".T.",30,.F.})  //"Serie da Nota Fiscal"
		aAdd(aParam,{1,"Nota fiscal inicial",	cNFDe,"@!",".T.","",".T.",30,.F.})  //"Nota fiscal inicial"
		aAdd(aParam,{1,"Nota fiscal final",		cNFAte,"@!",".T.","",".T.",30,.T.})  //"Nota fiscal final"
		
		LoadParams(cNomPerg, @aParam)
	
		If oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "3|6|7"
			For nx := 1 to oGetDados:Length()
				oGetDados:GoLine(nX) 
			    If !oGetDados:IsDeleted()
					cNfOri  := oGetDados:GetValue("D1_NFORI")
					cSerOri := oGetDados:GetValue("D1_SERIORI")
					Exit
				Endif
			Next nx	
		EndIf
			
		If !Empty(cNfOri) .Or. ParamBox(aParam,"Selecionar Documentos",,,,,,,,cNomPerg,.T.,.T.)
			If !Empty(cNfOri)
				LoadParams(cNomPerg, @aParam)
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Salva os parametros.                                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ParamSave(cNomPerg,aParam,"1")
			EndIf
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Transfere os valores escolhidos nos paramentros para as       ³
			//³variaveis usadas no programa.                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cSerie := ParamLoad(cNomPerg,aParam,01,aParam[01][03]) 
			cNFDe  := ParamLoad(cNomPerg,aParam,02,aParam[02][03])
			cNFAte := ParamLoad(cNomPerg,aParam,03,aParam[03][03])
		
			dbSelectArea("SB6")
			dbSetOrder(5)
			
			If (oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "1|2|4")
				If 	!Empty(oModelAct:GetValue("SF1MASTER", "F1_TIPO")) .And. !Empty(oModelAct:GetValue("SF1MASTER", "F1_FORMUL")) .And.; 
					!Empty(oModelAct:GetValue("SF1MASTER", "F1_PESSOA")) .And. !Empty(oModelAct:GetValue("SF1MASTER", "F1_EMISSAO"))
		
					If oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "2"
						MaFisIni(oModelAct:GetValue("SF1MASTER", "F1_PESSOA"), "C", "D", Nil, aRelImp,, .F.)
					Endif
			
					If MaFisFound("NF")
						cCodFil := xFilial("SD2")
			
						If oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "2" //Devolucao
		
							dbSelectArea("SD2")
							dbSetOrder(4)
							dbSeek(cCodFil+oModelAct:GetValue("SF1MASTER", "F1_PESSOA"))
							While !Eof() .And. cCodFil+cPessoa==SD2->D2_FILIAL+SD2->D2_PESSOA
								If 	SD2->D2_SERIE == cSerie .and. ;
									SD2->D2_DOC >= cNFDe .and. SD2->D2_DOC <= cNFAte
									nSalNF	:= SD2->D2_QUANT-SD2->D2_QTDDEV
									lGeraList:=.T.
									For nx := 1 to oGetDados:Length()
										oGetDados:GoLine(nx)								
										If oGetDados:GetValue("D1_CODPROD") == SD2->D2_CODPROD .And. ;
											oGetDados:GetValue("D1_NFORI") == SD2->D2_DOC .And. ;
											oGetDados:GetValue("D1_SERIORI") == SD2->D2_SERIE .And.;
											oGetDados:GetValue("D1_ITEMORI") == SD2->D2_ITEM .And. ;
											!oGetDados:IsDeleted()
											lGeraList := .F.
											nSalNF -= oGetDados:GetValue("D1_QUANT")
										EndIf
									Next
		
									If nSalNF > 0 .And. lGeraList .And. SD2->D2_TIPO == "1"
										aAdd(aList,{.F.,D2_DOC,D2_SERIE,D2_ITEM,D2_CODPROD,D2_EMISSAO,TransForm(nSalNF,PesqPict("SD2","D2_QUANT")),Transform(D2_PRCUNI,PesqPict("SD2","D2_PRCUNI")),SD2->D2_LOTE,SD2->D2_DTFABRI,SD2->D2_DTVALID, {SD2->(RecNo()),nSalNF}})
									EndIf
								EndIf
								dbSkip()
							EndDo
						
						ElseIf oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "1" //Normal
				
							dbSelectArea("SD2")
							dbSetOrder(4)
							dbGoTop()
							dbSeek(cCodFil+oModelAct:GetValue("SF1MASTER", "F1_PESSOA"))
							While !Eof() .And. cCodFil+cPessoa == SD2->D2_FILIAL+SD2->D2_PESSOA
								If	SD2->D2_SERIE == cSerie .and. SD2->D2_DOC >= cNFDe .and. SD2->D2_DOC <= cNFAte .and.;
									(oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "1|4".and.(SF4TIPOD(SD2->D2_TES) == "R"))			                                                                 			
									nSalNF	:= SD2->D2_QUANT - SD2->D2_QTDDEV
									lGeraList := .T.
									
									For nx := 1 to oGetDados:Length()
										oGetDados:GoLine(nx)								
										If oGetDados:GetValue("D1_CODPROD") == SD2->D2_CODPROD .And. ;
											oGetDados:GetValue("D1_NFORI") == SD2->D2_DOC .And. ;
											oGetDados:GetValue("D1_SERIORI") == SD2->D2_SERIE .And.;
											oGetDados:GetValue("D1_ITEMORI") == SD2->D2_ITEM .And. ;
											!oGetDados:IsDeleted()
											lGeraList := .F.
											nSalNF -= oGetDados:GetValue("D1_QUANT")
										EndIf
									Next
				
									If nSalNF > 0 .And. lGeraList .And.	((SD2->D2_TIPO =="1" .OR. SD2->D2_TIPO =="4") .AND. (SF4TIPOD(SD2->D2_TES) != "D"))
										nTamDoc := Len(SB6->B6_DOC)
										nTamPrd := Len(SB6->B6_PRODUTO)
										SB6->(dbSetOrder(1))
										SB6->(dbSeek(xFilial("SB6")+SD2->D2_CODPROD+SD2->D2_PESSOA+SD2->D2_IDENTB6))
										If SB6->(!Eof()) .And. SB6->B6_SALDO > 0
											aAdd(aList,{.F.,D2_DOC,D2_SERIE,D2_ITEM,D2_CODPROD,D2_EMISSAO,TransForm(SB6->B6_SALDO,PesqPict("SD2","D2_QUANT")),Transform(D2_PRCUNI,PesqPict("SD2","D2_PRCUNI")),SD2->D2_LOTE,SD2->D2_DTFABRI,SD2->D2_DTVALID, {SD2->(RecNo()),SB6->B6_SALDO}})
										EndIf
									EndIf
								EndIf				
								dbSkip()
							EndDo
						EndIf
					
						If !Empty(aList)
							aSort(aList, 1, Len(aList), {|aLine1, aLine2| aLine1[2]+aLine1[3]+aLine1[4] < aLine2[2]+aLine2[3]+aLine2[4] })
		
							DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0064 PIXEL  //"Selecione o Documento de Saida"
							
							@ 15,190 CHECKBOX oTodos VAR lTodas PROMPT "Inverter Seleção" SIZE 53,8 PIXEL ;
							ON CHANGE {|| nCount := 0 ,aEval(aList,{|x| nCount++, Marca(aList,nCount,oBrw, M->F1_TIPO)  }),oBrw:Refresh() } //"Selecionar Todas"
							
							@ 29,3 LISTBOX oBrw Fields HEADER "",STR0065,STR0033,STR0038,STR0041,STR0044,STR0066,STR0067,"Lote","Fabricação","Validade"; //"Documento"###"Serie"###"Item"###"Produto"###"Emissao"###"Quantidade"###"Vlr.Unitario"
							SIZE 245,82 ON DBLCLICK (Marca(aList,oBrw:nAt,oBrw, M->F1_TIPO) ) PIXEL
							oBrw:SetArray( aList )
							oBrw:bLine := { || { If(aList[ oBrw:nAT,1 ],oOk,oNo) ,aList[ oBrw:nAT,2 ],aList[ oBrw:nAT,3 ],aList[ oBrw:nAT,4 ],aList[ oBrw:nAT,5 ],aList[ oBrw:nAT,6 ],aList[ oBrw:nAT,7 ],aList[ oBrw:nAT,8 ],aList[ oBrw:nAT,9 ],aList[ oBrw:nAT,10 ],aList[ oBrw:nAT,11 ] } }
							
							If !Empty(cProduto)
								@ 15  ,4   SAY STR0041 Of oDlg PIXEL SIZE 47 ,9 //"Produto"
								@ 14  ,30  MSGET cProduto PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
							Else
								@ 15  ,4   SAY STR0064 Of oDlg PIXEL SIZE 120 ,9  //"Selecione o Documento de Saida"
				
							EndIf
				
							ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca:=1,oDlg:End()},{||oDlg:End()})
		
						Else
							HELP(2,"NAODEV",STR0068,STR0069) //"Nao existem documentos de saida para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
							lRet := .F.
						EndIf
					Else
						HELP(2,"NAODEV",STR0068,STR0069) //"Nao existem documentos de saida para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
						lRet := .F.
					EndIf
				
					If nOpca <> 0
						aAddItens(aList, "1")
					EndIf
				Else
					HELP(2,"CABOK",STR0049,STR0050) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
					lRet := .F.
				EndIf
			
			ElseIf oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "3|6|7"
			
				If MaFisFound("NF")
					cFilCod := xFilial("SD1")
		
					dbSelectArea("SD1")
					dbSetOrder(7)
					dbSeek(cFilCod+M->F1_PESSOA)
					While !SD1->( Eof() ) .And. cFilCod+cPessoa==SD1->D1_FILIAL+SD1->D1_PESSOA
						If 	SD1->D1_SERIE == cSerie .and.;
							SD1->D1_DOC >= cNFDe .and. SD1->D1_DOC <= cNFAte .and.;
							!( SD1->D1_TIPO $ "3|6|7" )
							lGeraList:=.T.
							For nx := 1 to oGetDados:Length()
								oGetDados:GoLine(nx)								
								If oGetDados:GetValue("D1_CODPROD") == SD1->D1_CODPROD .And. ;
									oGetDados:GetValue("D1_NFORI") == SD1->D1_DOC .And. ;
									oGetDados:GetValue("D1_SERIORI") == SD1->D1_SERIE .And.;
									oGetDados:GetValue("D1_ITEMORI") == SD1->D1_ITEM .And. ;
									!oGetDados:IsDeleted()
									lGeraList := .F.
								EndIf
							Next
							
							If lGeraList .And. SD1->D1_TIPO == "1" .And. (Empty(cNfOri) .Or. ((D1_DOC == cNfOri).And. (D1_SERIE == cSerOri)))
								aAdd(aList,{.F.,D1_DOC,D1_SERIE,D1_ITEM,D1_CODPROD,D1_EMISSAO,TransForm(D1_QUANT,PesqPict("SD1","D1_QUANT")),Transform(D1_PRCUNI,PesqPict("SD1","D1_PRCUNI")),SD1->D1_LOTE,SD1->D1_DTFABRI,SD1->D1_DTVALID, SD1->(RecNo())})
							EndIf
						EndIf 	
						SD1->( dbSkip() )
					EndDo 
		
					If !Empty(aList)
						DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0070 PIXEL  //"Selecione o Documento de Entrada"
						@ 29,3 LISTBOX oBrw Fields HEADER "",STR0065,STR0033,STR0038,STR0041,STR0044,STR0066,STR0067,"Lote","Fabricação","Validade"; //"Documento"###"Serie"###"Item"###"Produto"###"Emissao"###"Quantidade"###"Vlr.Unitario"
						SIZE 245,82 ON DBLCLICK (Marca(aList,oBrw:nAt,oBrw, M->F1_TIPO) ) PIXEL
						oBrw:SetArray( aList )
						oBrw:bLine := { || { If(aList[ oBrw:nAT,1 ],oOk,oNo) ,aList[ oBrw:nAT,2 ],aList[ oBrw:nAT,3 ],aList[ oBrw:nAT,4 ],aList[ oBrw:nAT,5 ],aList[ oBrw:nAT,6 ],aList[ oBrw:nAT,7 ],aList[ oBrw:nAT,8 ],aList[ oBrw:nAT,9 ],aList[ oBrw:nAT,10 ],aList[ oBrw:nAT,11 ] } }
						
						If !Empty(cProduto)
							@ 15  ,4   SAY STR0041 Of oDlg PIXEL SIZE 47 ,9 //"Produto"
							@ 14  ,30  MSGET cProduto PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
						Else
							@ 15  ,4   SAY STR0070 Of oDlg PIXEL SIZE 120 ,9  //"Selecione o Documento de Entrada"
						EndIf
						ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca:=1,oDlg:End()},{||oDlg:End()})
					Else
						HELP(2,"NAODEV",STR0071,STR0069) //"Nao existem documentos de entrada disponiveis para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
						lRet := .F.
					EndIf
					
					If nOpca <> 0
						aAddItens(aList, "2")
					EndIf	
				Else
					HELP(2,"CABOK",STR0049,STR0050) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
					lRet := .F.
				EndIf
			Else
				HELP(2,"TIPONF",STR0072,"")  //"Esta opcao so podera ser utilizada nos Documentos de Devolucao de Saida."
				lRet := .F.
			EndIf
		EndIf
	EndIf
Else

	cPessoa	:= M->F1_PESSOA
	cProduto := oGetDados:aCols[oGetDados:nAT][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_CODPROD"})]
	nPosProd := aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_CODPROD"})
	nPosNFDev := aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_NFORI"})
	nPosSerDev := aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_SERIORI"})
	nPosItDev := aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_ITEMORI"})
	nPosQt := aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_QUANT"})

	aAdd(aParam,{1,"Serie da Nota Fiscal",	cSerie,"@!",".T.","",".T.",30,.F.})  //"Serie da Nota Fiscal"
	aAdd(aParam,{1,"Nota fiscal inicial",	cNFDe,"@!",".T.","",".T.",30,.F.})  //"Nota fiscal inicial"
	aAdd(aParam,{1,"Nota fiscal final",		cNFAte,"@!",".T.","",".T.",30,.T.})  //"Nota fiscal final"
	
	LoadParams(cNomPerg, @aParam)
	
	If M->F1_TIPO $ "3|6|7"
		For nx := 1 to Len(oGetDados:aCols)
		    If  !( oGetDados:aCols[nx][Len(oGetDados:aHeader)+1] )
				cNfOri  := oGetDados:aCols[nx][nPosNFDev]
				cSerOri := oGetDados:aCols[nx][nPosSerDev]
				Exit
			Endif
		Next nx	
	EndIf
		
	If !Empty(cNfOri) .Or. ParamBox(aParam,"Selecionar Documentos",,,,,,,,cNomPerg,.T.,.T.)
		If !Empty(cNfOri)
			LoadParams(cNomPerg, @aParam)
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Salva os parametros.                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ParamSave(cNomPerg,aParam,"1")
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Transfere os valores escolhidos nos paramentros para as       ³
		//³variaveis usadas no programa.                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSerie := ParamLoad(cNomPerg,aParam,01,aParam[01][03]) 
		cNFDe  := ParamLoad(cNomPerg,aParam,02,aParam[02][03])
		cNFAte := ParamLoad(cNomPerg,aParam,03,aParam[03][03])
	
		dbSelectArea("SB6")
		dbSetOrder(5)
		
		If (M->F1_TIPO $ "1|2|4")
			If !Empty(M->F1_TIPO) .And. !Empty(M->F1_FORMUL) .And. !Empty(M->F1_PESSOA) .And. !Empty(M->F1_EMISSAO)
		
				If M->F1_TIPO == "2"
					MaFisIni(M->F1_PESSOA,"C","D",Nil,aRelImp,,.F.)
				Endif
		
				If MaFisFound("NF")
					cCodFil := xFilial("SD2")
		
					If (M->F1_TIPO == "2") //Devolucao
		
						dbSelectArea("SD2")
						dbSetOrder(4)
						dbSeek(cCodFil+M->F1_PESSOA)
						While !Eof() .And. cCodFil+cPessoa==SD2->D2_FILIAL+SD2->D2_PESSOA
							If 	SD2->D2_SERIE == cSerie .and. ;
								SD2->D2_DOC >= cNFDe .and. SD2->D2_DOC <= cNFAte
								nSalNF	:= SD2->D2_QUANT-SD2->D2_QTDDEV
								lGeraList:=.T.
								For nx := 1 to Len(oGetDados:aCols)
									If  oGetDados:aCols[nx][nPosProd]==SD2->D2_CODPROD .And. ;
										oGetDados:aCols[nx][nPosNFDev]==SD2->D2_DOC .And. ;
										oGetDados:aCols[nx][nPosSerDev]==SD2->D2_SERIE .And.;
										oGetDados:aCols[nx][nPosItDev]==SD2->D2_ITEM .And. ;
										oGetDados:aCols[nx][Len(oGetDados:aHeader)+1] == .F.
										lGeraList:=.F.
										nSalNF -= oGetDados:aCols[nx][nPosQt]
									EndIf
								Next
								
								If nSalNF > 0 .And. lGeraList .And. SD2->D2_TIPO == "1"
									aAdd(aList,{.F.,D2_DOC,D2_SERIE,D2_ITEM,D2_CODPROD,D2_EMISSAO,TransForm(nSalNF,PesqPict("SD2","D2_QUANT")),Transform(D2_PRCUNI,PesqPict("SD2","D2_PRCUNI")),SD2->D2_LOTE,SD2->D2_DTFABRI,SD2->D2_DTVALID, {SD2->(RecNo()),nSalNF}})
								EndIf
							EndIf
							dbSkip()
						EndDo
					
					ElseIf (M->F1_TIPO == "1") //Devolucao
				
						dbSelectArea("SD2")
						dbSetOrder(4)
						dbGoTop()
						dbSeek(cCodFil+M->F1_PESSOA)
						While !Eof() .And. cCodFil+cPessoa==SD2->D2_FILIAL+SD2->D2_PESSOA
							If 	SD2->D2_SERIE == cSerie .and.;
								SD2->D2_DOC >= cNFDe .and. SD2->D2_DOC <= cNFAte .and.;
								(M->F1_TIPO $ "1|4".and.(SF4TIPOD(SD2->D2_TES)=="R"))			                                                                 			
								nSalNF	:= SD2->D2_QUANT-SD2->D2_QTDDEV
								lGeraList:=.T.
								For nx := 1 to Len(oGetDados:aCols)
									If  oGetDados:aCols[nx][nPosProd]==SD2->D2_CODPROD .And. ;
										oGetDados:aCols[nx][nPosNFDev]==SD2->D2_DOC .And. ;
										oGetDados:aCols[nx][nPosSerDev]==SD2->D2_SERIE .And.;
										oGetDados:aCols[nx][nPosItDev]==SD2->D2_ITEM .And. ;
										oGetDados:aCols[nx][Len(oGetDados:aHeader)+1] == .F.
										lGeraList:=.F.
										nSalNF -= oGetDados:aCols[nx][nPosQt]
									EndIf
								Next
			
								If nSalNF > 0 .And. lGeraList .And.	((SD2->D2_TIPO =="1" .OR. SD2->D2_TIPO =="4") .AND. (SF4TIPOD(SD2->D2_TES)!="D"))
									nTamDoc := Len(SB6->B6_DOC)
									nTamPrd := Len(SB6->B6_PRODUTO)
									SB6->(dbSetOrder(1))
									SB6->(dbSeek(xFilial("SB6")+SD2->D2_CODPROD+SD2->D2_PESSOA+SD2->D2_IDENTB6))
									If SB6->(!Eof()) .And. SB6->B6_SALDO > 0
										aAdd(aList,{.F.,D2_DOC,D2_SERIE,D2_ITEM,D2_CODPROD,D2_EMISSAO,TransForm(SB6->B6_SALDO,PesqPict("SD2","D2_QUANT")),Transform(D2_PRCUNI,PesqPict("SD2","D2_PRCUNI")),SD2->D2_LOTE,SD2->D2_DTFABRI,SD2->D2_DTVALID, {SD2->(RecNo()),SB6->B6_SALDO}})
									EndIf
								EndIf
							EndIf				
							dbSkip()
						EndDo
					EndIf
					
					If !Empty(aList)
						aSort(aList, 1, Len(aList), {|aLine1, aLine2| aLine1[2]+aLine1[3]+aLine1[4] < aLine2[2]+aLine2[3]+aLine2[4] })
	
						DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0064 PIXEL  //"Selecione o Documento de Saida"
						
						@ 15,190 CHECKBOX oTodos VAR lTodas PROMPT "Inverter Seleção" SIZE 53,8 PIXEL ;
						ON CHANGE {|| nCount := 0 ,aEval(aList,{|x| nCount++, Marca(aList,nCount,oBrw, M->F1_TIPO)  }),oBrw:Refresh() } //"Selecionar Todas"
						
						@ 29,3 LISTBOX oBrw Fields HEADER "",STR0065,STR0033,STR0038,STR0041,STR0044,STR0066,STR0067,"Lote","Fabricação","Validade"; //"Documento"###"Serie"###"Item"###"Produto"###"Emissao"###"Quantidade"###"Vlr.Unitario"
						SIZE 245,82 ON DBLCLICK (Marca(aList,oBrw:nAt,oBrw, M->F1_TIPO) ) PIXEL
						oBrw:SetArray( aList )
						oBrw:bLine := { || { If(aList[ oBrw:nAT,1 ],oOk,oNo) ,aList[ oBrw:nAT,2 ],aList[ oBrw:nAT,3 ],aList[ oBrw:nAT,4 ],aList[ oBrw:nAT,5 ],aList[ oBrw:nAT,6 ],aList[ oBrw:nAT,7 ],aList[ oBrw:nAT,8 ],aList[ oBrw:nAT,9 ],aList[ oBrw:nAT,10 ],aList[ oBrw:nAT,11 ] } }
						
						If !Empty(cProduto)
							@ 15  ,4   SAY STR0041 Of oDlg PIXEL SIZE 47 ,9 //"Produto"
							@ 14  ,30  MSGET cProduto PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
						Else
							@ 15  ,4   SAY STR0064 Of oDlg PIXEL SIZE 120 ,9  //"Selecione o Documento de Saida"
			
						EndIf
						ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca:=1,oDlg:End()},{||oDlg:End()})
					Else
						HELP(2,"NAODEV",STR0068,STR0069) //"Nao existem documentos de saida para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
					EndIf
				Else
					HELP(2,"NAODEV",STR0068,STR0069) //"Nao existem documentos de saida para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
				EndIf
				
				If nOpca <> 0
					aAddItens(aList, "1")
				EndIf
			Else
				HELP(2,"CABOK",STR0049,STR0050) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
			EndIf
		ElseIf M->F1_TIPO $ "3|6|7"
			If MaFisFound("NF")
				cFilCod := xFilial("SD1")
	
				dbSelectArea("SD1")
				dbSetOrder(7)
				dbSeek(cFilCod+M->F1_PESSOA)
				While !SD1->( Eof() ) .And. cFilCod+cPessoa==SD1->D1_FILIAL+SD1->D1_PESSOA
					If 	SD1->D1_SERIE == cSerie .and.;
						SD1->D1_DOC >= cNFDe .and. SD1->D1_DOC <= cNFAte .and.;
						!( SD1->D1_TIPO $ "3|6|7" )
						lGeraList:=.T.
						For nx := 1 to Len(oGetDados:aCols)
							If  oGetDados:aCols[nx][nPosProd]==SD1->D1_CODPROD .And. ;
								oGetDados:aCols[nx][nPosNFDev]==SD1->D1_DOC .And. ;
								oGetDados:aCols[nx][nPosSerDev]==SD1->D1_SERIE .And.;
								oGetDados:aCols[nx][nPosItDev]==SD1->D1_ITEM .And. ;
								oGetDados:aCols[nx][Len(oGetDados:aHeader)+1] == .F.
								lGeraList:=.F.
							EndIf
						Next
						
						If lGeraList .And. SD1->D1_TIPO $ "1|2" .And. (Empty(cNfOri) .Or. ((D1_DOC == cNfOri).And. (D1_SERIE == cSerOri)))
							aAdd(aList,{.F.,D1_DOC,D1_SERIE,D1_ITEM,D1_CODPROD,D1_EMISSAO,TransForm(D1_QUANT,PesqPict("SD1","D1_QUANT")),Transform(D1_PRCUNI,PesqPict("SD1","D1_PRCUNI")),SD1->D1_LOTE,SD1->D1_DTFABRI,SD1->D1_DTVALID, SD1->(RecNo())})
						EndIf
					EndIf 	
					SD1->( dbSkip() )
				EndDo 
				If !Empty(aList)
					DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0070 PIXEL  //"Selecione o Documento de Entrada"
					@ 29,3 LISTBOX oBrw Fields HEADER "",STR0065,STR0033,STR0038,STR0041,STR0044,STR0066,STR0067,"Lote","Fabricação","Validade"; //"Documento"###"Serie"###"Item"###"Produto"###"Emissao"###"Quantidade"###"Vlr.Unitario"
					SIZE 245,82 ON DBLCLICK (Marca(aList,oBrw:nAt,oBrw, M->F1_TIPO) ) PIXEL
					oBrw:SetArray( aList )
					oBrw:bLine := { || { If(aList[ oBrw:nAT,1 ],oOk,oNo) ,aList[ oBrw:nAT,2 ],aList[ oBrw:nAT,3 ],aList[ oBrw:nAT,4 ],aList[ oBrw:nAT,5 ],aList[ oBrw:nAT,6 ],aList[ oBrw:nAT,7 ],aList[ oBrw:nAT,8 ],aList[ oBrw:nAT,9 ],aList[ oBrw:nAT,10 ],aList[ oBrw:nAT,11 ] } }
					
					If !Empty(cProduto)
						@ 15  ,4   SAY STR0041 Of oDlg PIXEL SIZE 47 ,9 //"Produto"
						@ 14  ,30  MSGET cProduto PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
					Else
						@ 15  ,4   SAY STR0070 Of oDlg PIXEL SIZE 120 ,9  //"Selecione o Documento de Entrada"
					EndIf
					ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca:=1,oDlg:End()},{||oDlg:End()})
				Else
					HELP(2,"NAODEV",STR0071,STR0069) //"Nao existem documentos de entrada disponiveis para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
				EndIf
				
				If nOpca <> 0
					aAddItens(aList, "2")
				EndIf	
			Else
				HELP(2,"CABOK",STR0049,STR0050) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
			EndIf
		Else
			HELP(2,"TIPONF",STR0072,"")  //"Esta opcao so podera ser utilizada nos Documentos de Devolucao de Saida."
		EndIf
	EndIf
EndIf
RestArea(aArea)

Pergunte("M2M040",.F.)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M040LinOk³ Autor ³ Edson Maricate       ³ Data ³01-03-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao LinOk da GetDados.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M040LinOk()
Local lRet 	 := .T.
Local nQuant   :=aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_QUANT"})
Local nTes  	 :=aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_TES"})
Local nNFOri   :=aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_NFORI"})
Local nPrcUni	 :=aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_PRCUNI"})
Local nValTot  :=aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_TOTAL"})
Local nCodProd :=aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_CODPROD"})
Local nItemOri :=aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_ITEMORI"})
Local cTipoOrig:=""
Local lUseLote := .F.
Local cTes     := oGetDados:aCols[oGetDados:nAT][nTes]   
Local aArea    := GetArea()   
Local aAreaSD2
Local lDevol   := .F.
Local lRetBenef := .F. //Nota de entrada de Devolução de uma nota de saida de retorno de beneficiamento
Local cTesInfo := ""
Local cTesInfo2 := ""
DbSelectArea("SF4")
DbSetOrder(1)
DbSeek(xFilial("SF4")+cTES)

If !oGetDados:aCols[oGetDados:nAT][Len(oGetDados:aCols[oGetDados:nAT])]
	If M->F1_TIPO $ "1|2|4" .And. Empty(oGetDados:aCols[oGetDados:nAT][nQuant])
		HELP(2,"QUANTITEM",STR0073,STR0074)  //"Quantidade invalida."###"Varifique a quantidade do item."
		lRet := .F.
	EndIf
	
	If ((M->F1_TIPO == "2").OR.;
		(M->F1_TIPO $ "1|4".AND.(SF4TIPOD(oGetDados:aCols[oGetDados:nAT][nTes])=="D"))).And.;
		Empty(oGetDados:aCols[oGetDados:nAT][nNFOri])
		//
		HELP(2,"NFORIOBRIG",STR0075,STR0076) //"Nota Fiscal e Serie Origem invalida."###"O numero da Nota Fiscal Origem deve ser informada nas Notas Fiscais de Devolucao de Vendas."
		lRet := .F.
	EndIf

	If lRet .And. M->F1_TIPO $ "12" .And. !Empty(oGetDados:aCols[oGetDados:nAT][nNFOri])
	
		cTipoOrig :=	Posicione("SD2",2,oGetDados:aCols[oGetDados:nAT][nCodProd]+;
						oGetDados:aCols[oGetDados:nAT][nNFOri]+oGetDados:aCols[oGetDados:nAT][nNFOri+1]+;
						M->F1_PESSOA+oGetDados:aCols[oGetDados:nAT][nItemOri],"D2_TIPO")
						
		cTesInfo := Posicione("SD2", 1, oGetDados:aCols[oGetDados:nAT][nNFOri]+oGetDados:aCols[oGetDados:nAT][nNFOri+1]+;
						M->F1_PESSOA + cTipoOrig + oGetDados:aCols[oGetDados:nAT][nItemOri], "D2_TES")
		cTesInfo := Posicione("SF4", 1, cTesInfo, "F4_PODER3")
		cTesInfo2 := Posicione("SF4", 1, oGetDados:aCols[oGetDados:nAT][nTes], "F4_PODER3")
		
		lRetBenef := (M->F1_TIPO == "2" .AND. cTipoOrig == "1" .AND.;
							 cTesInfo == "D" .AND. cTesInfo2 == "R")
							 
		/*If lRetBenef
			SMHELP(2,"NFORIGEM",STR0291, STR0292) //"Este produto não possue controle de lote."#"Os campos lote e data de validade devem estar vazios."
			lRet := .F.
		EndIf*/
		
		If cTesInfo == "N" .And. cTesInfo2 != "N"
			aAreaSD2 := SD2->(GetArea())
			dbSelectArea('SD2')
			ApplyFilter("D2_FILIAL == '" + xFilial('SD2') + "' .and. D2_DOC == '" + oGetDados:aCols[oGetDados:nAT][nNFOri] +;
						  "' .and. D2_PESSOA == '" + M->F1_PESSOA + "' .and. D2_CODPROD == '" + oGetDados:aCols[oGetDados:nAT][nCodProd] +;
						  "' .and. D2_SERIE == '" + oGetDados:aCols[oGetDados:nAT][nNFOri+1] + "'")
			If Posicione("SF4",1,D2_TES,"F4_PODER3") == cTesInfo .OR. Posicione("SF4",1,D2_TES,"F4_PODER3") == "N"
				HELP(2,"NFORIGEM",STR0236, STR0237) //"Este produto não possue controle de lote."#"Os campos lote e data de validade devem estar vazios."
				lRet := .F.
			Else
				lDevol := .T.
			EndIf
			DbClearFilter()
			RestArea(aAreaSD2)
			DbSelectArea("SF4")
			DbSetOrder(1)
			DbSeek(xFilial("SF4")+cTES)
		EndIf
		
		If lRet .And. cTesInfo == "R" .And. cTesInfo2 != "D"
			HELP(2,"NFORIGEM",STR0238, STR0239) //"Este produto não possue controle de lote."#"Os campos lote e data de validade devem estar vazios."
			lRet := .F.
		EndIf
	EndIf

	/*
	If M->F1_TIPO $ "3|6|7" .And. Empty(oGetDados:aCols[oGetDados:nAT][nNFOri])
		HELP(2,"NFORIOBRIG",STR0075,STR0077) //"Nota Fiscal e Serie Origem invalida."###"O numero da Nota Fiscal Origem deve ser informada nas Notas Fiscais de Complemento de Preco."
		lRet := .F.
	EndIf
	*/
	
	If lRet  //Validacao do valor total(quantidade * preco unitario), considerando a moeda
	   lRet  := IIf(cPaisLoc!="BRA",M2M040VldSoma(),.T.) 
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida documentos de Origem - por Daniel Matos - 16/05/08
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		lRet:=M2M040ItDev()
	EndIf
	
	If lRet
		lRet:=FValProAti(GdFieldGet('D1_CODPROD',oGetDados:nAT,,oGetDados:aHeader,oGetDados:aCols))
	EndIf       

   	If lRet
   		IF !lRetBenef .AND. (cTesInfo $ "D|R" .OR. cTesInfo2 $ "D|R")//Não verificar saldo se for uma Devolução (Tipo = 2) de uma Devolução (F4_PODER3 = 'D') e a TES estiver configurada como Remessa
			lRet:=FSalPoder3(GdFieldGet('D1_CODPROD',oGetDados:nAT,,oGetDados:aHeader,oGetDados:aCols),;
				  	  	     M->F1_PESSOA,;
					   		 GdFieldGet('D1_IDENTB6',oGetDados:nAT,,oGetDados:aHeader,oGetDados:aCols),;
					   		 GdFieldGet('D1_QUANT',oGetDados:nAT,,oGetDados:aHeader,oGetDados:aCols),;
					   		 lDevol)
		EndIf
	EndIf
	
	If lRet
		IF !lRetBenef
			If (M->F1_TIPO <> "4" .And. SF4->F4_PODER3 == "R") .Or. (M->F1_TIPO == "4" .And. (SF4->F4_PODER3 <> "R" .Or. SF4->F4_PODER3 == "D"))
				lRet := .F.		
				HELP(2,"TESPODER3",STR0136,STR0137)
			EndIf
		EndIF
	EndIf
	
	If M->F1_TIPO $ "1|2|4"
		If SF4->F4_NFCRED != "1" .And. Empty(oGetDados:aCols[oGetDados:nAT][nPrcUni])
			HELP(2,"PrecoUnit",STR0272,STR0273)  //"Campo Preço Unitário Obrigatório"
			lRet := .F.
		EndIf
	EndIf
	
	If SF4->F4_NFCRED != "1" .And. Empty(oGetDados:aCols[oGetDados:nAT][nValTot])
		HELP(2,"ValorTotal",STR0274,STR0275)  //"Campo Valor Total Obrigatório"
		lRet := .F.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida controle de Lote - por Rafael Almedia - 03/02/09      ³
    //³ Correções por Frasson em 25/06/2010                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. SF4->F4_ESTOQUE == "1"  
		If SmUseLote(GdFieldGet('D1_CODPROD',oGetDados:nAT,,oGetDados:aHeader,oGetDados:aCols)) $ "L/F"
		
			lRet := SmVldDtLot("SD1",oGetDados)
		
		ElseIf !Empty(GdFieldGet('D1_LOTE',oGetDados:nAT,,oGetDados:aHeader,oGetDados:aCols)) .Or. !Empty(GdFieldGet('D1_DTVALID',oGetDados:nAT,,oGetDados:aHeader,oGetDados:aCols)) 
			HELP(2,"CTRLLOTE",STR0234, STR0235) //"Este produto não possue controle de lote."#"Os campos lote e data de validade devem estar vazios."
			lRet := .F.
			
		EndIf
		
	EndIf

EndIf                    

RestArea( aArea )

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} FSalPoder3
Verifica quantidade movimentado, analisando se há saldo na SB6.
@param cProduto, Produto movimentado
@param cPessoa, Pessoa do Documento
@param cIdentB6, Identificação do movimento na tabela SB6
@param nQtde, Quantidade movimentada
@param lDevol, Se o movimento é uma Devolução de uma nota de Saída de Beneficiamento
@return lRetFun, Falso caso saldo insuficiente
/*/
//-----------------------------------------------------------------------
Static Function FSalPoder3(cProduto,cPessoa,cIdentB6,nQtde,lDevol)

Local aAreSB6 := {}
Local lRetFun := .T.

Default lDevol := .F.

dbSelectArea("SB6")
aAreSB6:=GetArea()
dbSetOrder(1)

If SB6->(DBSeek(xFilial("SB6")+cProduto+cPessoa+cIdentB6))
	While ( !Eof() .And.	xFilial("SB6") == SB6->B6_Filial .And.;
							cProduto == SB6->B6_Produto .And.;
							cPessoa == SB6->B6_CliFor .And.;
							cIdentB6 == SB6->B6_Ident)	
							
			If (SB6->B6_Poder3=="R")
				If (nQtde > SB6->B6_Saldo) .AND. !lDevol
					lRetFun := .F.
					Help(2,"SALDOPODER3",STR0134,STR0135)
					Exit
				EndIf
			EndIf
			
		SB6->(DbSkip())
	EndDo
EndIf

RestArea(aAreSB6)

Return lRetFun


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M2M040ITDEV³ Autor ³ Edson Maricate       ³ Data ³07.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consiste a Nota Fiscal Origem Digitada                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M040ItDev(oModelAct)

Local lRet := .T.
Local aArea		:= GetArea()
Local aAreaSD2	:= SD2->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local nPosNfOri
Local nPosSerOri
Local nPosIteOri
Local nPosProd
Local nPosTes
Local nPosItem
Local cTipoOr :=""
Local nLinSD1		:= 0
Local oModelSD1
Local cTipoOr2 := ""

Default oModelAct := FwModelActive()

If ValType(oModelAct) == "O" .And. oModelAct:GetId() == "SM2M040"

	oModelSD1 	:= oModelAct:GetModel("SD1DETAIL")
	nLinSD1		:= oModelSD1:GetLine()
	
	If (oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "1" .And. SF4TIPOD(oModelSD1:GetValue("D1_TES")) == "D")
		cTipoOr := "4"
	Else
		cTipoOr := "1"
	EndIf
	
	If (oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "2" .AND. (EMPTY(oModelSD1:GetValue("D1_NFORI")) .OR. EMPTY(oModelSD1:GetValue("D1_ITEMORI"))))
		HELP(2, "NAOEXISTE", STR0075, STR0076) //"Nota Fiscal e Serie Origem invalida."###"O numero da Nota Fiscal Origem deve ser informada nas Notas Fiscais de Devolucao de Vendas."
		lRet := .F.
	ElseIf (oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "3" .AND. (EMPTY(oModelSD1:GetValue("D1_NFORI")) .OR. EMPTY(oModelSD1:GetValue("D1_ITEMORI"))))
		HELP(2, "NAOEXISTE", STR0075, STR0077) //"Nota Fiscal e Serie Origem invalida."###"O numero da Nota Fiscal Origem deve ser informada nas Notas Fiscais de Complemento de Preco."
		lRet := .F.
	ElseIf (oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "6" .AND. (EMPTY(oModelSD1:GetValue("D1_NFORI")) .OR. EMPTY(oModelSD1:GetValue("D1_ITEMORI"))))
		HELP(2, "NAOEXISTE", STR0075, STR0281) //"Nota Fiscal e Serie Origem invalida."###"O numero da Nota Fiscal Origem deve ser informada nas Notas Fiscais de Complemento de ICMS."
		lRet := .F.
	ElseIf (oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "7" .AND. (EMPTY(oModelSD1:GetValue("D1_NFORI")) .OR. EMPTY(oModelSD1:GetValue("D1_ITEMORI"))))
		HELP(2, "NAOEXISTE", STR0075, STR0282) //"Nota Fiscal e Serie Origem invalida."###"O numero da Nota Fiscal Origem deve ser informada nas Notas Fiscais de Complemento de IPI."	
		lRet := .F.
	ElseIf (oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "2" .OR. (oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "1|4" .AND. SF4TIPOD(oModelSD1:GetValue("D1_TES")) == "D"))
	
		dbSelectArea("SD2")
		dbSetOrder(1)
		
		If !dbSeek(xFilial("SD2")+oModelSD1:GetValue("D1_NFORI")+oModelSD1:GetValue("D1_SERIORI")+oModelAct:GetValue("SF1MASTER", "F1_PESSOA")+cTipoOr+oModelSD1:GetValue("D1_ITEMORI"))
			HELP(2, "NAOEXISTE", STR0055, STR0056) //"Documento nao encontrado."###"Verifique o numero do documento informado"
			lRet := .F.
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//Verifição se é o mesmo produto de acordo com o item de origem informado  ³
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If oModelSD1:GetValue("D1_CODPROD") == SD2->D2_CODPROD
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a Funcao Fiscal                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaColsToFis(oModelSD1:aHeader, oModelSD1:aCols, nLinSD1, "MT100", .F.)
				MaFisAlt("IT_RECORI", SD2->(RecNo()), nLinSD1)
				Eval(bListRefresh)
			Else 
				HELP(2, "NAOEXISTE", STR0055, STR0056) //"Documento nao encontrado."###"Verifique o numero do documento informado"
				lRet := .F.
			EndIf
		EndIf
		
	ElseIf oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "3|6|7" .And. !Empty(oModelSD1:GetValue("D1_NFORI"))
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Notas de Credito e Debito e complemento de impostos          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SD1")
		dbSetOrder(1)
		If !dbSeek(xFilial("SD1")+oModelSD1:GetValue("D1_NFORI")+oModelSD1:GetValue("D1_SERIORI")+oModelAct:GetValue("SF1MASTER", "F1_PESSOA")+cTipoOr+oModelSD1:GetValue("D1_ITEMORI"))
			HELP(2, "NAOEXISTE", STR0055, STR0056) //"Documento nao encontrado."###"Verifique o numero do documento informado"
			lRet := .F.
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//Verifição se é o mesmo produto de acordo com o item de origem informado  ³
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If oModelSD1:GetValue("D1_CODPROD") == SD1->D1_CODPROD
				MaFisIniLoad(Val(oModelSD1:GetValue("D1_ITEM")))
				MaFisLoad("IT_NFORI", SD1->D1_DOC, nLinSD1)
				MaFisLoad("IT_SERORI", SD1->D1_SERIE,nLinSD1)
				MaFisLoad("IT_RECORI", SD1->(RecNo()), nLinSD1)
				MaFisEndLoad(Val(oModelSD1:GetValue("D1_ITEM")))
			Else
				HELP(2, "NAOEXISTE", STR0055, STR0056) //"Documento nao encontrado."###"Verifique o numero do documento informado"
				lRet := .F.
			EndIf
		EndIf
	
	ElseIf !EMPTY(oModelSD1:GetValue("D1_NFORI")) .OR. !EMPTY(oModelSD1:GetValue("D1_ITEMORI"))
	
		HELP(2, "NAOEXISTE", STR0055, STR0135) //"Documento nao encontrado."###"Verifique o Documento de Origem."
		lRet := .F.
		
	EndIf
Else

	nPosNfOri := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "D1_NFORI"} )
	nPosSerOri:= aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "D1_SERIORI"} )
	nPosIteOri:= aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "D1_ITEMORI"} )
	nPosProd  := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "D1_CODPROD"} )
	nPosTes  := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "D1_TES"} )
	nPosItem  := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "D1_ITEM"} )


	IF (M->F1_TIPO=="1".And. SF4TIPOD(oGetDados:aCols[oGetDados:nAT][nPosTes])=="D")
		cTipoOr:="4"
	ELSE
		cTipoOr:="1"
		If M->F1_TIPO=="6"
			cTipoOr2 := "2"
		EndIf
	ENDIF

	If (M->F1_TIPO$"2".OR.(M->F1_TIPO$"1|4".AND.(SF4TIPOD(oGetDados:aCols[oGetDados:nAT][nPosTes])=="D")))
		dbSelectArea("SD2")
		dbSetOrder(1)
		
		If !dbSeek(xFilial("SD2")+oGetDados:aCols[oGetDados:nAT][nPosNfOri]+oGetDados:aCols[oGetDados:nAT][nPosSerOri]+M->F1_PESSOA+cTipoOr+oGetDados:aCols[oGetDados:nAT][nPosIteOri])
			HELP(2,"NAOEXISTE",STR0055,STR0056) //"Documento nao encontrado."###"Verifique o numero do documento informado"
			lRet := .F.
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//Verifição se é o mesmo produto de acordo com o item de origem informado  ³
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If oGetDados:aCols[oGetDados:nAT][nPosProd] == SD2->D2_CODPROD
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a Funcao Fiscal                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaColsToFis(oGetDados:aHeader,oGetDados:aCols,oGetDados:nAT,"MT100",.F.)
				MaFisAlt("IT_RECORI",SD2->(RecNo()),oGetDados:nAT)
				Eval(bListRefresh)
			Else 
				HELP(2,"NAOEXISTE",STR0055,STR0056) //"Documento nao encontrado."###"Verifique o numero do documento informado"
				lRet := .F.			
			EndIf
		EndIf
		
	ElseIf M->F1_TIPO$"3|6|7" .And. !Empty(oGetDados:aCols[oGetDados:nAT][nPosNfOri])
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Notas de Credito e Debito e complemento de impostos          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SD1")
		dbSetOrder(1)
		If !dbSeek(xFilial("SD1")+oGetDados:aCols[oGetDados:nAT][nPosNfOri]+oGetDados:aCols[oGetDados:nAT][nPosSerOri]+M->F1_PESSOA+cTipoOr+oGetDados:aCols[oGetDados:nAT][nPosIteOri])
			If EMPTY(cTipoOr2)
				HELP(2,"NAOEXISTE",STR0055,STR0056) //"Documento nao encontrado."###"Verifique o numero do documento informado"
				lRet := .F.
			ElseIf !dbSeek(xFilial("SD1")+oGetDados:aCols[oGetDados:nAT][nPosNfOri]+oGetDados:aCols[oGetDados:nAT][nPosSerOri]+M->F1_PESSOA+cTipoOr2+oGetDados:aCols[oGetDados:nAT][nPosIteOri])
				HELP(2,"NAOEXISTE",STR0055,STR0056) //"Documento nao encontrado."###"Verifique o numero do documento informado"
				lRet := .F.
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//Verifição se é o mesmo produto de acordo com o item de origem informado  ³
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If oGetDados:aCols[oGetDados:nAT][nPosProd] == SD1->D1_CODPROD
				MaFisIniLoad(Val(oGetDados:aCols[oGetDados:nAT][nPosItem]))
				MaFisLoad("IT_NFORI",SD1->D1_DOC,oGetDados:nAT)
				MaFisLoad("IT_SERORI",SD1->D1_SERIE,oGetDados:nAT)
				MaFisLoad("IT_RECORI",SD1->(RecNo()),oGetDados:nAT)
				MaFisEndLoad(Val(oGetDados:aCols[oGetDados:nAT][nPosItem]))
			Else
				HELP(2,"NAOEXISTE",STR0055,STR0056) //"Documento nao encontrado."###"Verifique o numero do documento informado"
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aAreaSD1)
RestArea(aAreaSD2)
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M040SelR³ Autor ³ Fernando Machima      ³ Data ³07.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tela de importacao de Remitos de Compra por Item.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M2M040SelRem(oGetDados)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M040SelRem(oGetDados)

Local cSeek
Local cDescr        := ""
Local n				:= oGetDados:nAT
Local nOpca 		:= 0
Local aArea			:= GetArea()
Local aAreaSD1		:= SD1->(GetArea())
Local aAreaSF1		:= SF1->(GetArea())
Local nFreeQt		:= 0
Local aArrSldo		:= {}
Local aArrayF4		:= {}
Local aRegSD1       := {"","","",""}
Local nPosPRD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_CODPROD" })
Local nPosRem		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_REMITO" })
Local nPosItRem		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_ITEMREM" })
Local nPosSerRem	:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_SERIREM" })
Local nPosQTD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_QUANT" })
Local cVar			:= oGetDados:aCols[n][nPosPrd]
Local cNomeDoc      := FieldDIC("D1_REMITO",SD_FTITLE,"SD1")
Local nSavQual
Local aCab, aNew, nAuxNew
Local lRet103Vpc    := .T.
Local nAuxCNT
Local oQual
Local oDlg
Local lSaldo        := .F.
Local cFilCod       := ""

If MaFisFound('NF')
	dbSelectArea("SF1")
	dbSetOrder(4)
	If dbSeek(xFilial("SF1")+"4"+M->F1_PESSOA)		
		cFilCod := xFilial("SD1")
	
		dbSelectArea("SD1")
		dbSetOrder(4)
		cSeek := cFilCod+"4"+SF1->F1_PESSOA
		dbSeek(cSeek)
	
		If !Eof()
			cCond := "D1_FILIAL+'4'+D1_PESSOA"
	    	AAdd( aArrSldo,{})    
			SF1->(dbSetOrder(1))
			While !Eof() .And. cSeek == &(cCond)
				nFreeQT := 0
				For nAuxCNT := 1 To Len( oGetDados:aCols )
				   If   (oGetDados:aCols[ nAuxCNT,nPosPRD ] == D1_CODPROD) .And. ;
					  	(oGetDados:aCols[ nAuxCNT,nPosRem ] == D1_DOC)     .And. ; 
						(oGetDados:aCols[ nAuxCNT,nPosItRem ] == D1_ITEM)   .And. ;
						(oGetDados:aCols[ nAuxCNT,nPosSerRem ] == D1_SERIREM)
				
						nFreeQT += oGetDados:aCols[ nAuxCNT,nPosQTD ]
					EndIf
				Next         
			    If ((nFreeQT := (D1_QUANT-D1_QTDCLAS-nFreeQT)) > 0)
   			    	SB1->(dbSetOrder(1))
			    	SB1->(dbSeek(xFilial("SB1")+SD1->D1_CODPROD))
 
   			    	SA1->(dbSetOrder(1))
			    	SA1->(dbSeek(xFilial("SA1")+SF1->F1_PESSOA)) 
			    	
   			    	SE6->(dbSetOrder(1))
			    	SE6->(dbSeek(xFilial("SE6")+SF1->F1_COND))                       
					AAdd( aArrSldo[Len(aArrSldo)],{nFreeQT,RecNo()} )
					lSaldo := .T.
			    EndIf
			    aRegSD1[1] := SD1->D1_DOC
			    aRegSD1[2] := SD1->D1_SERIE
			    aRegSD1[3] := SD1->D1_PESSOA
			    aRegSD1[4] := SD1->D1_TIPO			    
				dbSkip()
				If (aRegSD1[1]+aRegSD1[2]+aRegSD1[3]+aRegSD1[4] <> ;
				    SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO) .and. lSaldo
					
					SF1->(dbSeek(xFilial("SF1")+aRegSD1[1]+aRegSD1[2]+aRegSD1[3]+aRegSD1[4]))
   				    AAdd( aArrayF4,{	SF1->F1_DOC,;
										SF1->F1_SERIE,;
										SF1->F1_PESSOA,;
										SA1->A1_NOME,;
										Dtoc(SF1->F1_EMISSAO),;
								    	TransForm(SF1->F1_VALBRUT,PesqPict("SF1","F1_VALBRUT"))})
			    	AAdd( aArrSldo,{})								    	
					lSaldo := .F.
				EndIf				
			End

			If !Empty(aArrayF4)
				DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE OemToAnsi(STR0088)+cNomeDoc+OemToAnsi(STR0093) PIXEL  //"Selecione o(a) "+cNomeDoc+"de Compras"   
                
                //"Numero"###"Serie"###"Fornecedor"###"Nome"###"Emissao"###"Valor Bruto"      	  
				aCab := {OemToAnsi(STR0032),OemToAnsi(STR0033),OemToAnsi(STR0089),OemToAnsi(STR0094),OemToAnsi(STR0044),OemToAnsi(STR0090)}

				oQual := TWBrowse():New( 29,3,245,82,,aCab,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
				oQual:SetArray(aArrayF4)
				oQual:bLine := { || aArrayF4[oQual:nAT] }
                
				@ 15  ,4   SAY OemToAnsi(STR0080)+cNomeDoc+OemToAnsi(STR0081) Of oDlg PIXEL SIZE 120 ,9 //"Selecionar "+cNomeDoc+"de Compras..."   

				ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nSavQual:=oQual:nAT,nOpca:=1,oDlg:End()},{||oDlg:End()})

				If nOpca == 1
					dbSelectArea("SD1")
					//"Geracao de itens da nota fiscal"###"Aguarde! Gerando itens da nota fiscal..."    					
                    Processa({|lEnd| M040SD1ToaCols(aArrSldo,nSavQual)},STR0091,STR0092)									
				EndIf
				Eval(bListRefresh)
				Eval(bDoRefresh)
			Else
				HELP(2,"SCANREM",OemToAnsi(STR0082)+cNomeDoc+OemToAnsi(STR0083),STR0095)  //"Nao existem "+cNomeDoc+" em aberto para este Fornecedor/Produto"###"Verifique os dados do cabecalho"
			EndIf
		Else
			HELP(2,"SCANREM",OemToAnsi(STR0082)+cNomeDoc+OemToAnsi(STR0083),STR0095)  //"Nao existem "+cNomeDoc+" em aberto para este Fornecedor/Produto"###"Verifique os dados do cabecalho"
		EndIf
	EndIf	
Else
	HELP(2,"CABOK",OemToAnsi(STR0049),OemToAnsi(STR0050))  //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
EndIf

RestArea(aAreaSD1)
RestArea(aAreaSF1)
RestArea(aArea)

Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M040SD1ToaCols³ Autor ³ Fernando Machima  ³ Data ³07.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega os dados do Remito no item especificado.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M040SD1ToaCols(aArrSldo,nSavQual)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M040SD1ToaCols(aArrSldo,nSavQual)

Local aArea		:= GetArea()
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSF4	:= SF4->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local cMoeda    := "1"
Local nPrecoUnit:= 0
Local nPrecoTot := 0
Local nTaxa     := 0
Local nI
Local nRecSD1
Local nSalRem
Local nTam      := Len(oGetDados:aHeader)+1
Local nPosRem	:= aScan(oGetDados:aHeader,{|x| Trim(x[2]) == "D1_REMITO" })
Local nPosSerRem:= aScan(oGetDados:aHeader,{|x| Trim(x[2]) == "D1_SERIREM" })
Local nY		:= 0

Private aHeader := oGetDados:aHeader
Private aCols   := oGetDados:aCols
Private n       := oGetDados:nAT

ProcRegua(Len(aArrSldo[nSavQual]))										
For nI := 1 To Len(aArrSldo[nSavQual])
	IncProc()
	nRecSD1  := aArrSldo[nSavQual][nI][2]
	dbGoto(nRecSD1)
	nItemNF++
	nSalRem  := aArrSldo[nSavQual][nI][1]
	cItem := StrZero(nItemNF,2)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Verifica a existencia do item                        ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If nItemNF > Len(oGetDados:aCols)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a montagem de uma linha em branco no oGetDados:aCols.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   aadd(oGetDados:aCols,Array(nTam))
	   For ny := 1 to nTam-1
		  If Trim(oGetDados:aHeader[ny][2]) == "D1_ITEM"
			 oGetDados:aCols[Len(oGetDados:aCols)][ny] 	:= IIF(cItem<>Nil,cItem,"01")
		  ElseIf ( oGetDados:aHeader[ny][10] <> "V")
			 oGetDados:aCols[Len(oGetDados:aCols)][ny] := CriaVar("SD1",oGetDados:aHeader[ny][2])
		  EndIf
		  oGetDados:aCols[Len(oGetDados:aCols)][Len(oGetDados:aHeader)+1] := .F.
	   Next ny
	   nItemNF := Len(oGetDados:aCols)
	ElseIf nItemNF == Len(oGetDados:aCols)	//Prever quando linha do aCols esta deletada
	   If oGetDados:aCols[Len(oGetDados:aCols)][nTam]        
	      oGetDados:aCols[Len(oGetDados:aCols)][nTam] := .F.
	   EndIf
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
	   cCondicao := SF1->F1_COND
	   cMoeda    := Str(Max(Val(SF1->F1_MOEDA),1))
	   IIf(SF1->F1_TXMOEDA > 0,nTaxa := SF1->F1_TXMOEDA,nTaxa := 0)
	      MaFisIniLoad(nItemNF)
	      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³ Atualiza os demais campos do Remito                      ³
	      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	      nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_CODPROD"})
	      oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_CODPROD
	      MaFisLoad("IT_PRODUTO",SD1->D1_CODPROD,nItemNF)
                                                               
	      nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_CODUM"})
	      oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_CODUM

	      nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_REMITO"})
	      oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_DOC
                                                              
	      nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_QUANT"})
	      oGetDados:aCols[nItemNF,nCntFor] := nSalRem
	      MaFisLoad("IT_QUANT",nSalRem,nItemNF)			
                                                             
	      nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_PRCUNI"})
	      nPrecoUnit  := xMoeda(SD1->D1_PRCUNI,Val(cMoeda),Val(M->F1_MOEDA),M->F1_EMISSAO,,IIf(nTaxa>0,nTaxa,0))		   
	      oGetDados:aCols[nItemNF,nCntFor] := nPrecoUnit
	      MaFisLoad("IT_PRCUNI",nPrecoUnit,nItemNF)					      

	      nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_TOTAL"})
          nPrecoTot  := xMoeda(SD1->D1_TOTAL,Val(cMoeda),Val(M->F1_MOEDA),M->F1_EMISSAO,,IIf(nTaxa>0,nTaxa,0))		   		
	      oGetDados:aCols[nItemNF,nCntFor] := nPrecoTot
	      MaFisLoad("IT_VALMERC",nPrecoTot,nItemNF)						

	      nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_TES"})
	      oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_TES			
	      MaFisLoad("IT_TES",SD1->D1_TES,nItemNF)
	      MaAvalTes("E",SD1->D1_TES)
	      MaFisRef("IT_TES","MT100",SD1->D1_TES)

	      nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_CFOP"})
	      oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_CFOP
	      MaFisLoad("IT_CF",SD1->D1_CFOP,nItemNF)
	      MaFisRef("IT_CF","MT100",SD1->D1_CFOP)
	                                                         
	      nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_ITEMREM"})
	      oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_ITEM
                                                               
	      nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_LOCAL"})
	      oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_LOCAL
                                                             
	      nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_CODUM"})
	      oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_CODUM
                                                          
	      nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_SERIREM"})
	      oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_SERIE	
	      
		  nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_NFORI"})
		  oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_NFORI
		  
		  nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_SERIORI"})
		  oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_SERIORI
			
		  nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_ITEMORI"})
		  oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_ITEMORI						
			
		  nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_IDENTB6"})
		  oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_IDENTB6
		    
		  nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_LOTE"})
		  oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_LOTE      					
		  		  
		  nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_DTVALID"})
		  oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_DTVALID
		  
  		  nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_DTFABRI"})
		  oGetDados:aCols[nItemNF,nCntFor] := SD1->D1_DTFABRI

	      MaFisEndLoad(nItemNF)                          
	      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	      //³ Atualiza a Funcao Fiscal                    ³
	      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  oGetDados:nAt := nItemNF
	      MaColsToFis(oGetDados:aHeader,oGetDados:aCols,oGetDados:nAt,"MT100",.F.)
	      MaFisAlt("IT_RECORI",nRecSD1,oGetDados:nAt)
	      oGetDados:oBrowse:Refresh()
    EndIf
Next nI

oGetDados:aAlter := {"D1_PRCUNI","D1_TES","D1_CFOP"}
oGetDados:Refresh()
oGetDados:oBrowse:bDelete := { || M040DelGet(oGetDados:aCols[oGetDados:nAT,nPosRem],oGetDados:aCols[oGetDados:nAT,nPosSerRem])}

RestArea(aAreaSB1)
RestArea(aAreaSF4)
RestArea(aAreaSD1)
RestArea(aArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M040Filt³ Autor ³ Julio Cesar	        ³ Data ³ 09-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o filtro da mBrowse para exibir somente as notas de   ³±±
±±³          ³entrada                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M040                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M040Filt()

Return "1"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M040VldS³ Autor ³ Fernando Machima      ³ Data ³ 29-05-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao do total do item = quantidade * preco unitario      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M040                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M2M040VldSoma()

LOCAL lRet      := .T.
Local nPosQuant := aScan(oGetdados:aHeader,{|x| Trim(x[2]) == "D1_QUANT"})
Local nPosPreco := aScan(oGetdados:aHeader,{|x| Trim(x[2]) == "D1_PRCUNI"})
Local nPosTotal := aScan(oGetdados:aHeader,{|x| Trim(x[2]) == "D1_TOTAL"})
Local nQuant	:= 0
Local nPreco	:= 0
Local nDif		:= 0
Local nLin      := oGetdados:nAT
Local cMoeda    := Str(Max(Val(M->F1_MOEDA),1),1)
Local nDecs     := MsDecimais(cMoeda)

If nPosQuant > 0
	nQuant := oGetdados:aCols[nLin][nPosQuant]
EndIf

If nPosPreco > 0
	nPreco := oGetdados:aCols[nLin][nPosPreco]
EndIf

nDif		:= Abs(NoRound(nQuant*nPreco,nDecs)-oGetdados:aCols[nLin][nPosTotal])
If nDif > (1/(10**nDecs))
	HELP(2,"TOTAL",STR0059,STR0060) //"Valor total invalido."###"Verifique o valor informado."
	lRet := .F.
EndIf

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M040Del ³ Autor ³ Fernando Machima      ³ Data ³11.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica a delecao da linha                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Objeto a ser verificado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M040Del(o)
LOCAL nLin       := oGetDados:nAT
Local lRet       := .T.
Local cPed
Local cItem
Local nI
Local cValCamp := oGetDados:aCols[oGetDados:nAT][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="D1_CODPROD"})]
Local nDesp := oGetDados:aCols[nLin][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="D1_DESPESA"})]

If aTail(oGetDados:aCols[nLin]) ;
	.And. !Empty(cPed := GDFieldGet("D1_NUMPED",nLin,,oGetDados:aHeader,oGetDados:aCols))
	//
	cItem := GDFieldGet("D1_ITEMPC",nLin,,oGetDados:aHeader,oGetDados:aCols)
	For nI := 1 To Len(oGetDados:aCols)
		If !aTail(oGetDados:aCols[nI])
			If cPed == GDFieldGet("D1_NUMPED",nI,,oGetDados:aHeader,oGetDados:aCols) ;
				.And. cItem == GDFieldGet("D1_ITEMPC",nI,,oGetDados:aHeader,oGetDados:aCols)
				//
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next
	
	If !lRet
		Help(2,"PEDIDO",STR0233) //"Já existe registro não deletado para o mesmo item de pedido referenciado neste item!"
	EndIf
EndIf

If lRet
	If MaFisFound("NF")
		If nDesp > 0 .And. ( !Empty(MaFisRet(,"NF_FRETE")) .Or. !Empty(MaFisRet(,"NF_DESPESA")) .Or. !Empty(MaFisRet(,"NF_SEGURO"))) 
			If Empty(cValCamp)
				lRet := .T.
			Else	
				HELP(2,"NOEXCITEM",STR0270, STR0271)
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

If lRet
	If !MaFisFound("IT",nLin)
		MaFisAdd("","",0,0,0,CriaVar("SD1","D1_NFORI"),CriaVar("SD1","D1_SERIORI"),,0,0,0,0,0)
	EndIf
	MaFisDel(nLin,oGetDados:aCols[nLin][Len(oGetDados:aCols[nLin])])
	Eval(bRefresh)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua o ajuste dos campos referentes ao PESO (F1_PESBRUT e F1_PESLIQ)   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CalcPeso(3)
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M040DelGet³ Autor ³ Fernando Machima      ³ Data ³ 20-06-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Altera a rotina padrao de delecao das linhas do aCols         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M040DelGet(cNumRem,cSerRem)

Local nI      := 0
Local aHeader := oGetDados:aHeader
Local nPosNum := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_REMITO" })
Local nPosSer := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_SERIREM" })
Local nPosProd:= aScan(aHeader,{|x| Alltrim(x[2]) == "D1_CODPROD" })
Local nLin    := oGetDados:nAT

For nI := 1 To Len(oGetDados:aCols)
	If ((oGetDados:aCols[nI,nPosNum] == cNumRem) .And. (oGetDados:aCols[nI,nPosSer] == cSerRem)) .And.;
	   (!Empty(oGetDados:aCols[nI,nPosNum]))
	   oGetDados:aCols[nI,Len(aHeader)+1] := !oGetDados:aCols[nI,Len(aHeader)+1]	   
       MaFisDel(nI,oGetDados:aCols[nI][Len(oGetDados:aCols[nI])])
	EndIf
Next nI

If Empty(oGetDados:aCols[nLin,nPosProd])
   oGetDados:aCols[nLin,Len(aHeader)+1] := !oGetDados:aCols[nLin,Len(aHeader)+1]
EndIf

Eval(bRefresh)       
oGetDados:oBrowse:Refresh()
		
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2M040Imp ºAutor  ³Paulo Carnelossi    º Data ³  18/12/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprimir Boletim de Entrada a partir do Mbrowse             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M2M040Imp(cAlias,nReg,nOpc)
Local aArea := GetArea()

SM2C040(cAlias, SF1->(Recno()) )

RestArea(aArea)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M2M040TRK ³ Autor ³ Sergio Silveira       ³ Data ³05/06/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz o tratamento da chamada do System Tracker              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M2M040TRK(aCols,aHeader) 

Local aEnt     := {}
 
Local nPosItem := AScan( aHeader, { |x| x[2] == "D1_ITEM" } ) 
Local nPosCod  := AScan( aHeader, { |x| x[2] == "D1_CODPROD" } ) 
Local nLoop    := 0
Local aArea    := GetArea()
Local aAreaSF1 := SF1->( GetArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa a funcao fiscal                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nLoop := 1 To Len( aCols )
	AAdd( aEnt, { "SD1",  aCols[ nLoop, nPosCod ] + M->F1_DOC + M->F1_SERIE + M->F1_PESSOA + aCols[ nLoop, nPosItem ] } )
Next nLoop

MaFisSave()
MaFisEnd()

MaTrkShow( aEnt )

MaFisRestore()

RestArea(aAreaSF1)
RestArea(aArea)

Return( .T. )

//-----------------------------------------------------------------------
/*/{Protheus.doc} M2M040RATE

Rateio dos itens da Peedido de Compra.   

@author Jorge C. P. Cury
@since 01/03/2008
@version 1.0
/*/
//-----------------------------------------------------------------------
Function M2M040Rate(oGetDados,l040Visual,nOpc)
Local cStrChave := ""
Local oModel    := FwModelActive()
Local nOperation
Local oModelSF1
Local oModelSD1
Local lAltera
Local cOrigem   := "SM2M040"

Private aCols   := oGetDados:aCols
Private aHeader := oGetDados:aHeader
Private N		  := oGetDados:nAt

If ValType(oModel) == "O" .And. oModel:GetId() == "SM2M040"

	oViewAct := oGetDados
	oModel := oViewAct:GetModel()

	nOperation 	:= oModel:GetOperation()
	oModelSF1 	:= oModel:GetModel("SF1MASTER")
	oModelSD1 	:= oModel:GetModel("SD1DETAIL")
	lAltera    	:= (nOperation == MODEL_OPERATION_INSERT .or. nOperation == MODEL_OPERATION_UPDATE)
	
	cStrChave := oModelSF1:GetValue("F1_DOC") + "/" + oModelSF1:GetValue("F1_SERIE") + "/" + oModelSF1:GetValue("F1_PESSOA") + "/" + DTOC(oModelSF1:GetValue("F1_EMISSAO"))
Else
	cStrChave := M->F1_DOC+"/"+M->F1_SERIE+"/"+M->F1_PESSOA+"/"+DToC(M->F1_EMISSAO)
EndIf
	
NfeRatCC(aHeadSDE, aColsSDE, lAltera,, l040Visual, nOpc, cOrigem, cStrChave, .F.)
	
	
Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³NFEGrvRat ³ Autor ³ Pilar S. Albaladejo	³ Data ³ 15/05/01   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava o Rateio realizado                            		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³NfeGrvRat()     								  						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM2M040																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function NFEGrvRat(cCodCat)

Local nxI, nxY, nxW, nxZ, nCont := 0
Local cChave, nChave
Local lAdd       := .F.
Local cChaveSD1  := ""

dbSelectArea("SD1")
dbSetOrder(1)
dbSeek(SF1->(F1_FILIAL+F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO))

cChaveSD1 := SD1->(D1_DOC+D1_SERIE+D1_PESSOA+D1_TIPO)//Chave utilizada na funcao ReplcRatD1

While !Eof() .And. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_PESSOA+D1_TIPO) ==;
						  SF1->(F1_FILIAL+F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO)
	nCont := 0					  
	If (nxY	:= aScan(aColsSDE,{|x| x[1] == SD1->D1_ITEM})) > 0
		For nxZ := 1 To Len(aColsSDE[nxY][2])
			If !aColsSDE[nxY][2][nxZ][Len(aHeadSDE)+1]                              				
				lAdd := .T. //Se pelo menos 1 rateio foi inserido, deverá ser replicado para o título
				SDE->(DbSetOrder(1))
				RecLock("SDE",.T.)
				nCont += 1
				For nxW := 1 To Len(aHeadSDE)
					If aHeadSDE[nxW][10] <> "V"
						SDE->(FieldPut(FieldPos(aHeadSDE[nxW][2]),aColsSDE[nxY][2][nxZ][nxW]))
					EndIf
				Next nxW
				SDE->DE_FILIAL	 := xFilial("SDE")
				SDE->DE_ORIGEM  := "SM2M040"
				SDE->DE_DOC		 := SF1->F1_DOC
				SDE->DE_TIPO	 := SF1->F1_TIPO
				SDE->DE_PESSOA	 := SF1->F1_PESSOA
				SDE->DE_SERIE	 := SF1->F1_SERIE
				SDE->DE_PARCITE := SD1->D1_ITEM
				SDE->DE_EMISSAO := SF1->F1_EMISSAO
				SDE->DE_CODCAT  := IIf(!Empty(SD1->D1_CODCAT),SD1->D1_CODCAT,cCodCat)
				For nxI := 1 To 5
					SDE->(FieldPut(FieldPos("DE_CUSTO"+AllTrim(Str(nxI))),SD1->(FieldGet(SD1->(FieldPos("D1_CUSTO"+AllTrim(Str(nxI))))))*(SDE->DE_PERC/100)))
				Next
				SDE->DE_ITEM := StrZero(nCont,Len(SDE->DE_ITEM))
				SDE->DE_FILORIG := cFilAnt
				MsUnLock()
				
			EndIf
		Next nxZ
	EndIf
	
	dbSelectArea("SD1")
	dbSkip()
EndDo

If lAdd //Se pelo menos 1 rateio foi inserido, deverá ser replicado para o título
	ReplcRatD1(cChaveSD1)
EndIf

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³M2M040RaOk³ Autor ³ Jorge C. P. Cury   	  ³ Data ³ 15/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica a possibilidade de se utilizar o rateio    		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2M040RaOk()    								  						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM2M040																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M040RaOk()

lRetorno := .T.

Return(lRetorno)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³IsRateio  ³ Autor ³ Jorge C. P. Cury   	  ³ Data ³ 15/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o acols do rateio contem dados          		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³IsRateio(aColsAux)    						                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM2M040																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function IsRateio(aColsAux,aHeadAux)

Local nxY, nxZ
Local nSoma	   := 0

For nxY := 1 To Len(aColsAux)
	For nxZ := 1 To Len(aColsAux[nxY][2])
		If !aColsAux[nxY][2][nxZ][Len(aHeadAux)+1] .And. GdFieldGet("DE_PERC",nxZ,NIL,aHeadAux,ACLONE(aColsAux[NxY,2])) > 0
			nSoma += GdFieldGet("DE_PERC",nxZ,NIL,aHeadAux,ACLONE(aColsAux[NxY,2]))
      EndIf
   Next
Next

Return(nSoma > 0)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ChangeF3Pe ºAutor  ³Rodrigo A G da Silvaº Data ³  20/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera em tempo de execução a consulta padrão da NFE        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ChangeF3Pe()
Local cF3
Local cTipoPessoa := "F" 
Local cTipo := M->F1_TIPO
	If (cTipo=="2")//Devolução
		If cTipoPessoa == "C"
			CF3 := "SAO" // Consulta padrão de Fornecedores
		ElseIf cTipoPessoa == "F"
			CF3 := "SAL" // Consulta padrão de CLIENTES
		EndIf
	ElseIf (cTipo $ "4|6|7")
		CF3 := "FEC" // Consulta padrão de Clientes e Fornecedores
	Else
		CF3 := "SAO"
	EndIf 
Return cF3

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  M2040CONPD ºAutor  ³Daniel Matos        º Data ³  28/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera em tempo de execução a consulta padrão da NFE        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cTipoPessoa = Tipo da Pessoa                    		      º±±
±±º          ³ cTipo       = Tipo da NFE                       		      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno³    Boolean = Sempre .T.	                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function M2040CONPD(cTipoPessoa,cTipo)           

Local nPosPessoa := RetPosCpo("SF1","F1_PESSOA")

If nPosPessoa > 0 .And. !Empty(cTipo)
	If (cTipo=="2" .or. cTipo=="4")//Devolução
		If cTipoPessoa == "C"
			oMsmGet:aEntryCtrls[nPosPessoa]:CF3 := "SAO"
		ElseIf cTipoPessoa == "F"
			oMsmGet:aEntryCtrls[nPosPessoa]:CF3 := "SAL"
		EndIf
	Else
		oMsmGet:aEntryCtrls[nPosPessoa]:CF3 := "SAO"
	EndIf
	
	oMsmGet:aEntryCtrls[nPosPessoa]:CTEXT := SPACE(6)	
EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2M040ItRaºAutor  ³Fluvio              º Data ³  06/30/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o Item possui rateio no pedido.                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM2M040                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M2M040ItRa(nItem)
Local cChaveSDE := ""

dbSelectArea("SDE")
dbSetOrder(3) //DE_FILIAL+DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+DE_PARCITE+DE_ORIGEM+DE_FILORIG
// 6 Char em branco - 3 Char Diferença entre D2_DOC e C8_NUMPED + 3 char Pedido de compra não tem série
cChaveSDE := xFilial("SDE")+SC8->C8_NUMPED+"      "+SC8->C8_PESSOA+"1"+DToS(SC7->C7_EMISSAO)+SC8->C8_ITEM+"SM2M030   "+Iif(Len(Alltrim(xFilial("SC8"))) == 4, cFilAnt, "")
If dbSeek(cChaveSDE) // Na alteracao se encontrou registro na tabela SDE cria registro no aColsSDE
	Aadd(aColsSDE,{StrZero(nItem,2),CriaACols("SDE",aHeadSDE,.F.,cChaveSDE,3)})
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2ValTotNFºAutor  ³Fluvio              º Data ³  07/29/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM2M040                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2ValTotNF(nBaseConv)
Local oDlg
Local nValor	:= 0
Local lOK		:= .T.

DEFINE MSDIALOG oDlg FROM 30,20  TO 115,270 TITLE STR0125 PIXEL //"Consiste Valor Total da NF de Entrada"

@  10 ,05  SAY STR0126 Of oDlg PIXEL SIZE 45 ,9 //"Valor Total da NF:"
@  10 ,50  MSGET nValor Picture "@E 999,999,999,999.99" Valid Positivo(nValor) OF oDlg HASBUTTON PIXEL SIZE 70,9
@  30 ,83  BUTTON STR0126 SIZE 35 ,10 FONT oDlg:oFont ACTION (oDlg:End()) OF oDlg PIXEL  //"Confirma"

ACTIVATE MSDIALOG oDlg 

If nValor <> nBaseConv
   HELP(2,"",STR0127,STR0128)   //"O valor da NF (física) digitado diverge do valor Total da NF calculado pelo    sistema."###"Acerte os valores divergentes."
   lOK  := .F.   
EndIf

Return lOK

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2ValTotNFºAutor  ³Rafael Almeida      º Data ³  23/03/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Compara os dados do pedido de compra com o documento de     º±±
±±º          ³entrada e alerta caso exista diferença.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ ExpC1 = Identificador do campo que será validado.          ³±±
±±³			 ³                                                            ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM2M040                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SmPdcXDEnt(cIdCmp)

Local	aAreaOld:= GetArea()
Local oModelAct	:= FwModelActive()
Local oModelSD1	:= oModelAct:GetModel("SD1DETAIL")
Local lRet		:= .T.

Default	cIdCmp := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as informações somente se existir pedido de³
//³ origem.                                             ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(M->D1_NUMPED) .And. Empty(M->D1_ITEMPC) 
     
	dbSelectArea("SC8")
	dbSetOrder(1)
	dbSeek(xFilial("SC8")+M->D1_NUMPED+M->D1_ITEMPC)
	If SC8->(!Eof())
		Do Case
			Case Upper(AllTrim(cIdCmp)) == "QUANTIDADE" .And. M->D1_QUANT > (SC8->C8_QUANT - SC8->C8_QUJE)
				If oModelAct:GetId() == "SM2M040"
					MsgAlert(	STR0141+Chr(10)+Chr(13)+; //"A quantidade informada na nota é maior que o saldo do pedido de compra!"
							STR0142+Transform(oModelSD1:GetValue("D1_QUANT"), FieldDic('D1_QUANT',SD_FPICTURE,'SD1'))+Chr(10)+Chr(13)+;  //"Quantidade na nota de entrada:	"
							STR0143+Transform((SC8->C8_QUANT - SC8->C8_QUJE),FieldDic('D1_QUANT',SD_FPICTURE,'SD1')))//"    Saldo do pedido de compra:	"
				Else
					MsgAlert(	STR0141+Chr(10)+Chr(13)+; //"A quantidade informada na nota é maior que o saldo do pedido de compra!"
								STR0142+Transform(M->D1_QUANT,FieldDic('D1_QUANT',SD_FPICTURE,'SD1'))+Chr(10)+Chr(13)+;  //"Quantidade na nota de entrada:	"
								STR0143+Transform((SC8->C8_QUANT - SC8->C8_QUJE),FieldDic('D1_QUANT',SD_FPICTURE,'SD1')))//"    Saldo do pedido de compra:	"
				EndIf
			Case Upper(AllTrim(cIdCmp)) == "QUANTIDADE_SM" .And. M->D1_UNSVEN > SMConvUM(M->D1_CODPROD,(SC8->C8_QUANT - SC8->C8_QUJE),"2")
				If oModelAct:GetId() == "SM2M040"
					MsgAlert(	STR0141+Chr(10)+Chr(13)+;//"A quantidade informada na nota é maior que o saldo do pedido de compra!"
								STR0142+Transform(oModelSD1:GetValue("D1_UNSVEN"), FieldDic('D1_UNSVEN',SD_FPICTURE,'SD1'))+Chr(10)+Chr(13)+;  //"Quantidade na nota de entrada:	"
								STR0143+Transform(SMConvUM(oModelSD1:GetValue("D1_CODPROD"), (SC8->C8_QUANT - SC8->C8_QUJE),"2"),FieldDic('D1_UNSVEN',SD_FPICTURE,'SD1')))//"    Saldo do pedido de compra:	"
				Else
					MsgAlert(	STR0141+Chr(10)+Chr(13)+;//"A quantidade informada na nota é maior que o saldo do pedido de compra!"
								STR0142+Transform(M->D1_UNSVEN,FieldDic('D1_UNSVEN',SD_FPICTURE,'SD1'))+Chr(10)+Chr(13)+;  //"Quantidade na nota de entrada:	"
								STR0143+Transform(SMConvUM(M->D1_CODPROD,(SC8->C8_QUANT - SC8->C8_QUJE),"2"),FieldDic('D1_UNSVEN',SD_FPICTURE,'SD1')))//"    Saldo do pedido de compra:	"
				EndIf
			Case Upper(AllTrim(cIdCmp)) == "VALOR" .And. M->D1_PRCUNI <> SC8->C8_PRCUNI
				If oModelAct:GetId() == "SM2M040"
					MsgAlert(	STR0144+Chr(10)+Chr(13)+;//"O valor unitário informado na nota é diferente do valor unitário do pedido de compra!"
								STR0145+Transform(oModelSD1:GetValue("D1_PRCUNI"),FieldDic('D1_PRCUNI',SD_FPICTURE,'SD1'))+Chr(10)+Chr(13)+;//" Valor unitário na nota de entrada: "
								STR0146+Transform(SC8->C8_PRCUNI,FieldDic('D1_PRCUNI',SD_FPICTURE,'SD1')))//"Valor unitário no pedido de compra: "
				Else
					MsgAlert(	STR0144+Chr(10)+Chr(13)+;//"O valor unitário informado na nota é diferente do valor unitário do pedido de compra!"
								STR0145+Transform(M->D1_PRCUNI,FieldDic('D1_PRCUNI',SD_FPICTURE,'SD1'))+Chr(10)+Chr(13)+;//" Valor unitário na nota de entrada: "
								STR0146+Transform(SC8->C8_PRCUNI,FieldDic('D1_PRCUNI',SD_FPICTURE,'SD1')))//"Valor unitário no pedido de compra: "
				EndIf
			Case Upper(AllTrim(cIdCmp)) == "IPI" .And. M->D1_VALIPI <> SC8->C8_VALIPI
				If oModelAct:GetId() == "SM2M040"
					MsgAlert(	STR0147+Chr(10)+Chr(13)+;//"O valor de IPI informado na nota é diferente do valor de IPI do pedido de compra!"
								STR0148+Transform(oModelSD1:GetValue("D1_VALIPI"), FieldDic('D1_VALIPI',SD_FPICTURE,'SD1'))+Chr(10)+Chr(13)+;//" Valor de IPI na nota de entrada: "
								STR0149+Transform(SC8->C8_VALIPI,FieldDic('D1_VALIPI',SD_FPICTURE,'SD1')))//"Valor de IPI no pedido de compra: "
				Else
					MsgAlert(	STR0147+Chr(10)+Chr(13)+;//"O valor de IPI informado na nota é diferente do valor de IPI do pedido de compra!"
								STR0148+Transform(M->D1_VALIPI,FieldDic('D1_VALIPI',SD_FPICTURE,'SD1'))+Chr(10)+Chr(13)+;//" Valor de IPI na nota de entrada: "
								STR0149+Transform(SC8->C8_VALIPI,FieldDic('D1_VALIPI',SD_FPICTURE,'SD1')))//"Valor de IPI no pedido de compra: "
				EndIf
			Case Upper(AllTrim(cIdCmp)) == "TES" .And. M->D1_TES <> SC8->C8_TES
				If oModelAct:GetId() == "SM2M040"
					MsgAlert(	STR0150+Chr(10)+Chr(13)+;//"A TES informada na nota é diferente da TES do pedido de compra."
								STR0151+oModelSD1:GetValue("D1_TES")+Chr(10)+Chr(13)+;//" TES na nota de entrada: "
								STR0152+SC8->C8_TES)//"TES no pedido de compra: "
				Else
					MsgAlert(	STR0150+Chr(10)+Chr(13)+;//"A TES informada na nota é diferente da TES do pedido de compra."
								STR0151+M->D1_TES+Chr(10)+Chr(13)+;//" TES na nota de entrada: "
								STR0152+SC8->C8_TES)//"TES no pedido de compra: "
				EndIf
			Case Upper(AllTrim(cIdCmp)) == "CFOP".And. M->D1_CFOP <> SC8->C8_CFOP
				If oModelAct:GetId() == "SM2M040"
					MsgAlert(	STR0153+Chr(10)+Chr(13)+;//"O CFOP informado na nota é diferente do CFOP do pedido de compra."
								STR0154+oModelSD1:GetValue("D1_CFOP")+Chr(10)+Chr(13)+;//" CFOP na nota de entrada: "
								STR0155+SC8->C8_CFOP)//"CFOP no pedido de compra: "
				Else
					MsgAlert(	STR0153+Chr(10)+Chr(13)+;//"O CFOP informado na nota é diferente do CFOP do pedido de compra."
								STR0154+M->D1_CFOP+Chr(10)+Chr(13)+;//" CFOP na nota de entrada: "
								STR0155+SC8->C8_CFOP)//"CFOP no pedido de compra: "
				EndIf
		EndCase
	EndIf
EndIf

RestArea(aAreaOld)   
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040DI

Tela para digitação das informacoes da DI - declaracao de importação.

@author Wellington A SAntos 
@since 06/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2M040DI(oGetDados, l040Visual, nOpc, cAlias)

Local cStrChave := ""
Local aAreaSA1  := SA1->( GetArea() )
Local cPessoa   := ""
Local oModelAct := FwModelActive()

Private aCols   := {}
Private aHeader := {}
Private N       := 1

If cAlias == "SF1"

	cStrChave 	:= M->F1_DOC+"/"+M->F1_SERIE+"/"+M->F1_PESSOA+"/"+DToC(M->F1_EMISSAO)
	cPessoa   	:= M->F1_PESSOA
	cPrograma 	:= "SM2M040"
	
	If ValType(oModelAct) != 'U' .AND. oModelAct:GetId() == "SM2M040" .And. !IsInCallStack({"CSNOTPED"}) 
		aCols	:= oGetDados:GetModel("SD1DETAIL"):ACOLS
		aHeader := oGetDados:GetModel("SD1DETAIL"):AHEADER
		N       := oGetDados:GetModel("SD1DETAIL"):NLINE
	Else
		aCols	:= oGetDados:aCols
		aHeader := oGetDados:aHeader
		N       := oGetDados:nAt
	EndIf	
	
ElseIf cAlias == "SC7"

	cStrChave := M->C7_NUMPED
	cPessoa   := M->C7_PESSOA
	cPrograma := "SM2M030"

	If oModelAct:GetId() == "SM2M030" .And. !IsInCallStack({"CSNOTPED"})
		aCols	:= oGetDados:GetModel("SC8DETAIL"):ACOLS
		aHeader := oGetDados:GetModel("SC8DETAIL"):AHEADER
		N       := oGetDados:GetModel("SC8DETAIL"):NLINE
	Else
		aCols	:= oGetDados:aCols
		aHeader := oGetDados:aHeader
		N       := oGetDados:nAt
	EndIf

EndIf

SA1->( DbSetOrder(1) )
If !Empty(cPessoa) .And. SA1->(MsSeek(xFilial("SA1") + cPessoa)) .And. CheckDI(.T.)
	M2M040TDI(aHeadSWN, aColsSWN, .T.,, l040Visual, nOpc, cPrograma, cStrChave, .F.)
EndIf

RestArea(aAreaSA1)

Return



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M2M040TDi ³ Autor ³Wellington A SAntos    ³ Data ³06/01/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Interface com o usuario para o documento de importacao   dos ³±±
±±³          ³itens do documento de entrada                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: aHeader do alias SDE                                  ³±±
±±³          ³ExpA2: aCols do alias SDE com a seguinte estrutura:          ³±±
±±³          ³       [1] Item do documento de entrada                      ³±±
±±³          ³       [2] aCols do SDE                                      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo controlar a interface com o usu³±±
±±³          ³ario do documento de importacao dos itens do documento       ³±±
±±³          ³de entrada                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2m040TDi(aHeadSWN,aColsSWN,lAltera,lValidX3,lVisual,nOpc,cOrigem,cStrChave,lFatura)

Local aArea       := GetArea()
Local aSavaRotina := aClone(aRotina)
Local aColsCC     := {}
Local aColsCCC    := {}
Local aButtons    := {}
Local aButtonUsr  := {}
Local bSavKeyF4   := SetKey(VK_F4 ,Nil)
Local bSavKeyF5   := SetKey(VK_F5 ,Nil)
Local bSavKeyF6   := SetKey(VK_F6 ,Nil)
Local bSavKeyF7   := SetKey(VK_F7 ,Nil)
Local bSavKeyF8   := SetKey(VK_F8 ,Nil)
Local bSavKeyF10  := SetKey(VK_F10,Nil)
Local bSavKeyF11  := SetKey(VK_F11,Nil)
Local nUsadoSWN   := 0
Local nX          := 0
Local nSavN       := N
Local nDi         := 0
Local nOpcA       := 0
Local lContinua   := .T.
Local lRatII      := .F.
Local oDlg

Local cCampo      := ReadVar()
Local nNSeq    := 0	   
Local cItem            
Local nItem       := 0
Local cChaveSWN   := ""
Local nY          := 0
Local nTotMerc   := 0
Local nIIRat     := 0	
Local nZ         := 0

Private oGetDad
DEFAULT aHeadSWN  := {}
DEFAULT aColsSWN  := {}
DEFAULT lAltera   := .T.
DEFAULT lValidX3  := .T.

If cOrigem == "SM2M040"
	nNSeq    := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEM"} )
	cItem    := aCols[N][nNSeq]
	nItem    := aScan(aColsSWN,{|x| x[1] == aCols[n][nNSeq]})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Item possui documento de importacao.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aColsSWN) == 0
		SWN->( DbSetOrder(1) )
		For nY := 1 to Len(oGetDados:aCols)
			cChaveSWN := xFilial("SWN")+M->F1_DOC+M->F1_SERIE+M->F1_PESSOA+"2"+oGetDados:aCols[nY][nNSeq]
			If SWN->(dbSeek(cChaveSWN)) // Na alteracao se encontrou registro na tabela SWN cria registro no aColsSWN
				Aadd(aColsSWN,{aCols[nY][nNSeq],CriaACols("SWN",aHeadSWN,.F.,cChaveSWN	,1)})
			EndIf		
		Next
	EndIf
		
	nItem := aScan(aColsSWN,{|x| x[1] == aCols[n][nNSeq]})
	
ElseIf cOrigem == "SM2M030"
	nNSeq    := aScan(aHeader,{|x| AllTrim(x[2]) == "C8_ITEM"} )
	cItem    := aCols[N][nNSeq]
	nItem    := aScan(aColsSWN,{|x| x[1] == aCols[n][nNSeq]})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Item possui documento de importacao.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aColsSWN) == 0
		SWN->( DbSetOrder(1) )
		For nY := 1 to Len(oGetDados:aCols)
			cChaveSWN := xFilial("SWN")+M->C7_NUMPED+Space(Len(SF1->F1_SERIE)+3)+M->C7_PESSOA+"1"+oGetDados:aCols[nY][nNSeq]
			If SWN->(dbSeek(cChaveSWN)) // Na alteracao se encontrou registro na tabela SWN cria registro no aColsSWN
				If aScan(aColsSWN,{|x| x[1] == aCols[nY][nNSeq]}) == 0
					Aadd(aColsSWN,{aCols[nY][nNSeq],CriaACols("SWN",aHeadSWN,.F.,cChaveSWN	,1)})
				EndIf
			EndIf		
		Next
	EndIf
	
	nItem := aScan(aColsSWN,{|x| x[1] == aCols[n][nNSeq]})
   
EndIf
Private aOrigAcols := aClone(aCols)
Private aOrigHeader:= aClone(aHeader)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impede de executar a rotina quando a tecla F3 estiver ativa		    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("InConPad") == "L"
	lContinua := !InConPad
EndIf

If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader do SWN                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nUsadoSWN := Len(aHeadSWN)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aCols do SWN                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nItem > 0
		aColsCC := aClone(aColsSWN[nItem][2])
	Else
		If nOpc == 3
			//Posiciona em uma linha nova em branco para inclusão de um novo registro
			SWN->(DbGoBottom())
			SWN->(DbSkip())
		Else
			SWN->(DbSeek(xFilial("SWN")+SC7->C7_NUMPED+space(6)+SC7->C7_PESSOA+"1"+cItem))
		EndIf
		aadd(aColsCC,Array(nUsadoSWN+1))
		For nX := 1 To nUsadoSWN
			Do Case
				Case Trim(aHeadSWN[nX][2]) == "WN_NSEQ"
					aColsCC[1][nX] 	:= 1
				OtherWise
					aColsCC[1][nX]  := &("SWN->"+aHeadSWN[nX][2])
			EndCase
		Next nX
		aColsCC[1][nUsadoSWN+1] := .F.
	EndIf

	DEFINE MSDIALOG oDlg FROM 100,100 TO 350,600 TITLE "Documento de importacao" Of oMainWnd PIXEL
	oGetDad := MsGetDados():New(030,005,105,245,aHeadSWN,Iif(lVisual,2,3),,,,,"+WN_ITEM",,,,1,,,)
	oGetDad:aCols := aColsCC
	aHeader := oGetDad:aHeader

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||IIF( lVisual .Or. LinOk('SWN',oGetDad)  ,(nOpcA:=1,oDlg:End()),(nOpcA:=0))},{||oDlg:End()},,)

	If lAltera
		aColsCC := Aclone(oGetDad:aCols)
	EndIf

	If nOpcA == 1 .And. lAltera
		If ValType(aColsCC[1][Len(aColsCC[1])]) == "L"  .And. !aColsCC[1][Len(aColsCC[1])]
			aColsPar :={}
			AEval( aColsCC, { |x| If( !x[ nUsadoSWN + 1], AAdd( aColsPar, x ), ) } ) 
			aColsCC := aClone( aColsPar )   
			nDI := aScan(aHeadSWN,{|x| AllTrim(x[2]) == "WN_NDI"})
			nDI := aColsCC[1][nDI]
			If !Empty(nDi)
				If nItem > 0
					aColsSWN[nItem][2]	:= aClone(aColsCC)
				Else
					aadd(aColsSWN,{If(Empty(cItem), 01, cItem) ,aClone(aColsCC)})
				EndIf
				xMaFisRef("IT_VALII","MT100", aColsCC[1, aScan(aHeadSWN,{|x| AllTrim(x[2]) == "WN_VII"})])
				If N == 1 .And. Len(aCols) > 1
					If Aviso("Atenção",STR0232,{"Sim","Não"})==1 //"Replicar informações para os demais itens do documento?"
						If Aviso("Atenção","Deseja ratear o valor de base do II e o valor do II entre os itens?",{"Sim","Não"})==1 //"Deseja ratear o valor de base do II e o valor do II entre os itens?"
							lRatII:= .T.
						EndIf
							aColsSWN := {}
							For nZ:= 1 To Len(aCols) 
								nTotMerc +=  aCols[nZ][9] //Obtem o total das mercadorias
							Next nZ
							aColsCCC:= aClone(aColsCC)
							For nX := 1 To Len(aCols)
								nItem := aScan(aColsSWN,{|x| x[1] == aCols[nX][nNSeq]})
								If lRatII									
									If !Empty(aColsCCC[1][9])
										nBIIRat:= aCols[nX][9] //a base do II é sempre o valor da mercadoria.
										aColsCCC[1][9] := nBIIRat
									EndIf
									//Valor do II rateado: Valor do II * Total do Item / Total das Mercadorias								
									nIIRat:= Round(aColsCC[1, aScan(aHeadSWN,{|x| AllTrim(x[2]) == "WN_VII"})] * aCols[nX][9] / nTotMerc, 2)
									aColsCCC[1][10] := nIIRat
									If nItem == 0
										aadd(aColsSWN,{aCols[nX][nNSeq],aClone(aColsCCC)})
										xMaFisRef("IT_VALII","MT100", aColsCCC[1, aScan(aHeadSWN,{|x| AllTrim(x[2]) == "WN_VII"})], nX)
									EndIf
								Else
									If nItem == 0
										aadd(aColsSWN,{aCols[nX][nNSeq],aClone(aColsCC)})
										xMaFisRef("IT_VALII","MT100", aColsCC[1, aScan(aHeadSWN,{|x| AllTrim(x[2]) == "WN_VII"})], nX)
									EndIf
								EndIf
							Next nX			
					EndIf
				EndIf
			EndIf
		Else
			If Len(aColsSWN) <> 0
				aDel(aColsSWN,nItem)
				ASIZE(aColsSWN,Len(aColsSWN)-1)
				Aadd(aColsSWN,{cItem,CriaACols("SWN",aHeadSWN,.T.,cChaveSWN,1)}) // E necessario criar registro em branco para que nao recrie o registro no aColsSWN com os dados gravados na base.
			EndIf
		EndIf	
	EndIf	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da rotina                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRotina	:= aClone(aSavaRotina)
N := nSavN
SetKey(VK_F4 ,bSavKeyF4)
SetKey(VK_F5 ,bSavKeyF5)
SetKey(VK_F6 ,bSavKeyF6)
SetKey(VK_F7 ,bSavKeyF7)
SetKey(VK_F8 ,bSavKeyF8)
SetKey(VK_F10,bSavKeyF10)
SetKey(VK_F11,bSavKeyF11)
aCols   := aClone ( aOrigAcols )
aHeader := aClone ( aOrigHeader )
RestArea(aArea)
Return(.T.)

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2M040Prg ºAutor  ³Jose C. Frasson     º Data ³  29/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chama o grupo de perguntas e atualiza a variavel cLocPad    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³                                                            ³±±
±±³			 ³                                                            ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM2M040                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M040Prg(cPerg)
Pergunte(cPerg,.T.)
cLocPad	:= MV_PAR02
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2M040GDI ºAutor  ³Wellington A Santos º Data ³  12/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava o Documento de importacao                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM2M040                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M040GDI(lAltera,lDeleta,cAlias)
Default cAlias := "SF1"
If !lDeleta .And. !lAltera
	M2M040InRa(cAlias)
ElseIf lAltera .And. !lDeleta
	If Len(aColsSwn) <> 0
		M2M040ExRa(cAlias)
	EndIf
	M2M040InRa(cAlias)
ElseIf lDeleta     
	M2M040ExRa(cAlias)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2M040ExRaºAutor  ³Wellington A Santos º Data ³  12/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui o DI.                                                º±± 
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM2M040                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function M2M040ExRa(cAlias)
Local cChave

If cAlias == "SF1"
	cChave := xFilial(cAlias) + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_PESSOA + "2" 
ElseIf cAlias == "SC7"
	cChave := xFilial(cAlias) + SC7->C7_NUMPED + Space(3) + Space(Len(SF1->F1_SERIE)) + SC7->C7_PESSOA + "1"
EndIf
SWN->( dbSetOrder(1) )
If SWN->( MsSeek( cChave ) )
	While !SWN->(Eof()) .And. cChave == SWN->(WN_FILIAL + WN_DOC + WN_SERIE + WN_PESSOA + WN_TIPODOC)
		RecLock("SWN",.F.,.T.)
		SWN->( dbDelete() )
		SWN->( MsUnLock() )
		SWN->( dbSkip() )
	EndDo	
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2M040InRaºAutor  ³Wellington A Santos º Data ³  12/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclui documento de importacao.                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM2M040                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function M2M040InRa(cAlias)
Local nxY
Local nxW
Local nxZ
Local cChave
Local cItem
Local cWhile
If cAlias == "SC7"
	cChave:= SC7->(C7_FILIAL+C7_NUMPED)
	cAlias := "SC8"
ElseIf cAlias == "SF1"
	cChave:= SF1->(F1_FILIAL+F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO)
	cAlias := "SD1"
EndIf

(cAlias)->( dbSetOrder(1) )
If (cAlias)->( MsSeek(cChave) )
	If cAlias == "SD1"
		cWhile := SD1->( D1_FILIAL+D1_DOC+D1_SERIE+D1_PESSOA+D1_TIPO )
	ElseIf cAlias == "SC8"
		cWhile := SC8->( C8_FILIAL+C8_NUMPED )
	EndIf
	While (cAlias)->( !Eof() ) .And. cWhile == cChave
		If cAlias == "SD1"
			cItem := SD1->D1_ITEM
		Else
			cItem := SC8->C8_ITEM
		EndIf
		If (nxY	:= aScan(aColsSWN,{|x| x[1] == cItem })) > 0
			For nxZ := 1 To Len(aColsSwn[nxY][2])
				If !aColsSwn[nxY][2][nxZ][Len(aHeadSwn)+1] .And. !Empty( aColsSwn[nxY][2][nxZ][1] )
					SWN->(DbSetOrder(1))
					RecLock("SWN",.T.)
					For nxW := 1 To Len(aHeadSwn)
						If aHeadSwn[nxW][10] <> "V"
							SWN->(FieldPut(FieldPos(aHeadSwn[nxW][2]),aColsSwn[nxY][2][nxZ][nxW]))
						EndIf
					Next nxW
					SWN->WN_FILIAL	:= xFilial("SWN")
					If cAlias == "SD1"
						SWN->WN_DOC     := SF1->F1_DOC
						SWN->WN_SERIE   := SF1->F1_SERIE
						SWN->WN_PESSOA	:= SF1->F1_PESSOA
						SWN->WN_ITEM    := SD1->D1_ITEM
						SWN->WN_TIPODOC := "2" // 1= Pedido de compras ; 2= Nota fiscal de entrada
					ElseIf cAlias == "SC8"
 						SWN->WN_DOC     := SC8->C8_NUMPED
						SWN->WN_SERIE   := Space(Len(SF1->F1_DOC)) 
						SWN->WN_PESSOA	:= SC8->C8_PESSOA
						SWN->WN_ITEM    := SC8->C8_ITEM
						SWN->WN_TIPODOC := "1" // 1= Pedido de compras ; 2= Nota fiscal de entrada
					EndIf
					MsUnLock()
				EndIf
			Next nxZ
		EndIf
		
		(cAlias)->( dbSkip() )
		If cAlias == "SD1"
			cWhile := SD1->( D1_FILIAL+D1_DOC+D1_SERIE+D1_PESSOA+D1_TIPO )
		Else
			cWhile := SC8->( C8_FILIAL+C8_NUMPED )
		EndIf
	EndDo
EndIf
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Marca         ³WILSON JORGE TEDOKON       ³ Data ³ 29/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função para marcar e atualizar o flag de seleção           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³		     ³                                                            ³±±
±±³			 ³							                                  ³±±
±±³          ³             												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2M040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function Marca(aItens,nAt,oBrw,tipo)
Local cNfOri     := ""
Local cSerOri    := ""
Local nX         := 0
Local nTam       := Len(aItens)
Local lOk        := .T.
Default tipo := "1"

If tipo $ "6|7"
	Begin Sequence
	
	If  !aItens[nAt,1]
		cNfOri := aItens[nAt, 2]
		cSerori:= aitens[nAt, 3]
	    For nX:= 1 To nTam
	    	If nX == nAt  //propria linha ignora
	    		Loop
	    	EndIf
	    	If  aItens[nX,1] .And. ((aItens[nX, 2] <> cNfOri) .Or. (aitens[nX, 3] <> cSerori))
	    		HELP(2, "NFORI", STR0255, STR0256)
	    		lOk := .F.
	    		Exit
	    	EndIf    			
	     Next nX
	EndIf
	
	End Sequence
	
	If  lOk
	  	aItens[nAt,1] := !aItens[nAt,1]
	EndIf
Else
	aItens[nAt,1] := !aItens[nAt,1]
EndIf

oBrw:Refresh() 
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³aAddItens     ³WILSON JORGE TEDOKON       ³ Data ³ 29/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Adiciona itens na getdados com origem de outras notas      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³		     ³                                                            ³±±
±±³			 ³							                                  ³±±
±±³          ³             												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2M040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function aAddItens(aItens, cTipo)
Local nItem      := 0
Local nI         := 0
Local nx         := 0
Local nY         := 0
Local nTmItem    := FieldDic("D1_ITEM",SD_FSIZE,"SD1")//Tamanho do campo D1_ITEM
Local oLog       := Logger():New(STR0241)
Local cUFAnt     := MafisRet(,"NF_UFORIGEM")
Local oModelAct	:= FwModelActive()
Local oModelSF1
Local oModelSD1
Local nTamSD1
Local nLinSD1
Local aErro
	
If ValType(oModelAct) == "O" .And. oModelAct:GetId() == "SM2M040"
	oModelSF1	:= oModelAct:GetModel("SF1MASTER")
	oModelSD1	:= oModelAct:GetModel("SD1DETAIL")
	nTamSD1	:= oModelSD1:Length()
	nLinSD1	:= oModelSD1:GetLine()

	Private aCols  	:= oModelSD1:aCols
	Private aHeader	:= oModelSD1:aHeader
	Private N		:= oModelSD1:GetLine()
	
	If aColsEmpty(aCols) //Se houver alguma linha não deletada e preenchida
		cUfAnt := ""
	EndIf
	
	For nI := 1 to Len(aItens)
		If cTipo == "1"
			If aItens[nI][1]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica linhas do Grid
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Do Case
					Case nTamSD1 > 1 .And. !Empty(oModelSD1:GetValue("D1_CODPROD"))
						nItem := nTamSD1
					Case nTamSD1 > 1 .And. Empty(oModelSD1:GetValue("D1_CODPROD"))
						nItem := nTamSD1 - 1
					Case nTamSD1 == 1 .And. !Empty(oModelSD1:GetValue("D1_CODPROD"))
						nItem := nTamSD1
				EndCase
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Carrega Dados
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
				dbSelectArea("SD2")
				dbGoto(aTail(aItens[nI])[1])
				If !Empty(cUfAnt) .And. cUfAnt != Posicione("SF2", 1, SD2->(D2_DOC+D2_SERIE), "F2_EST")
					oLog:Put(STR0241, STR0065+" "+SD2->D2_DOC+", "+STR0033+" "+SD2->D2_SERIE; //Documento xxxxxxxxx, série xxx
							+", "+STR0038+" "+SD2->D2_ITEM+":"; //, item xx:
							+STR0240+"("+SF2->F2_EST+")") //UF diverge dos itens já selecionados (xx)
				Else
					If Empty(cUfAnt)
						cUfAnt := Posicione("SF2", 1, SD2->(D2_DOC+D2_SERIE), "F2_EST")
						xMaFisRef("NF_UFORIGEM", "MT100", cUfAnt)
					EndIf
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Cria novo item
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nItem++
					If nItem > nTamSD1
						If oModelSD1:AddLine() == nItem
							oModelSD1:SetValue("D1_ITEM", Padl(nItem, nTmItem, "0"))
						Else
							aErro := oModelAct:GetErrorMessage()
							Help(2, aErro[5], aErro[6], "")
						EndIf
					Else
						oModelSD1:GoLIne(nItem)						
					EndIf
	
					MaFisIniLoad(nItem)
					
					For nY := 1 To Len(aRelImp)
						If aRelImp[ny][1] == "SD1"
							MaFisLoad(aRelImp[ny][3],SD1->(FieldGet(FieldPos(aRelImp[ny][2]))), nItem)
						EndIf
					Next
					
					MaFisEndLoad(nItem, 2)	
	
					oModelSD1:LoadValue("D1_CODPROD", SD2->D2_CODPROD)	
					MaFisAlt("IT_PRODUTO", SD2->D2_CODPROD, nItem)		
					
					oModelSD1:LoadValue("D1_CODUM"		, SD2->D2_CODUM) 
					oModelSD1:LoadValue("D1_LOCAL"		, SD2->D2_LOCAL)
					oModelSD1:LoadValue("D1_IDENTB6"	, SD2->D2_IDENTB6)
	
					oModelSD1:LoadValue("D1_QUANT"	, aTail(aItens[nI])[2])
					MaFisAlt("IT_QUANT", aTail(aItens[nI])[2], nItem)
	
					oModelSD1:LoadValue("D1_PRCUNI"	, SD2->D2_PRCUNI)
					MaFisAlt("IT_PRCUNI", SD2->D2_PRCUNI, nItem)		
				 	
				 	oModelSD1:LoadValue("D1_TOTAL"		, aTail(aItens[nI])[2] * SD2->D2_PRCUNI)
					MaFisAlt("IT_VALMERC", (aTail(aItens[nI])[2] * SD2->D2_PRCUNI), nItem)						  
				 	
				 	If SmUseLote(SD2->D2_CODPROD) $ "L/F"
						oModelSD1:LoadValue("D1_LOTE"		, SD2->D2_LOTE)				 			
						oModelSD1:LoadValue("D1_DTVALID"	, SD2->D2_DTVALID)
						oModelSD1:LoadValue("D1_DTFABRI"	, SD2->D2_DTFABRI)
					EndIf
					
					oModelSD1:LoadValue("D1_SEGUM"		, SD2->D2_SEGUM)				 
					oModelSD1:LoadValue("D1_UNSVEN"		, SD2->D2_UNSVEN)
				 	oModelSD1:LoadValue("D1_DESCONT"	, SD2->D2_DESCONT)
					oModelSD1:LoadValue("D1_VALDESC"	, SD2->D2_VALDESC) 	
					
					dbSelectArea("SB1")
					dbSetOrder(1)
					dbSeek(xFilial("SB1")+SD2->D2_CODPROD)
			
					oModelSD1:SetValue("D1_CLASFIS"	, SB1->B1_ORIGEM) 
			
					If oModelSF1:GetValue("F1_TIPO") == "2" // Devolucao - Retornar a descricao informada na nota de saida
						oModelSD1:LoadValue("D1_DESCRI"	, SD2->D2_DESCRI)
					Else
						oModelSD1:LoadValue("D1_DESCRI"	, SB1->B1_DESCRI)
					Endif
	
					If SF4->(dbSeek(xFilial("SF4")+SD2->D2_TES)) .And. ! Empty(SF4->F4_TESDV)
			  			If SF4->(dbSeek(xFilial("SF4")+SF4->F4_TESDV))
			  				oModelSD1:SetValue("D1_TES"	, SF4->F4_COD)
				  			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Classificação fiscal do item. ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							oModelSD1:SetValue("D1_CLASFIS"	, SB1->B1_ORIGEM+SF4->F4_SITTRIB)
							MaFisAlt("IT_TES", SF4->F4_COD, nItem)
				    	EndIf
			        EndIf
			
			        If 	Empty(oModelSD1:GetValue("D1_TES")) .and. !Empty(SB1->B1_TE)
			  			If SF4->(dbSeek(xFilial("SF4")+SB1->B1_TE))
			  					oModelSD1:SetValue("D1_TES"	, SF4->F4_COD)
					  			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Classificação fiscal do item. ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								oModelSD1:SetValue("D1_CLASFIS"	, SB1->B1_ORIGEM+SF4->F4_SITTRIB)
								MaFisAlt("IT_TES", SF4->F4_COD, nItem)
				    	EndIf
			        EndIf
	
					oModelSD1:LoadValue("D1_NFORI"		, SD2->D2_DOC)
					oModelSD1:LoadValue("D1_SERIORI"	, SD2->D2_SERIE)
					oModelSD1:LoadValue("D1_ITEMORI"	, SD2->D2_ITEM)
											
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza a Funcao Fiscal                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					MaColsToFis(oModelSD1:aHeader, oModelSD1:aCols, oModelSD1:GetLine(), "MT100", .F.)
					MaFisAlt("IT_RECORI", aTail(aItens[nI])[1], nItem)
					Eval(bListRefresh)
				EndIf
			EndIf
		ElseIf cTipo == "2"
			If aItens[nI][1]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica linhas do Grid
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Do Case
					Case nTamSD1 > 1 .And. !Empty(oModelSD1:GetValue("D1_CODPROD"))
						nItem := nTamSD1
					Case nTamSD1 > 1 .And. Empty(oModelSD1:GetValue("D1_CODPROD"))
						nItem := nTamSD1 - 1
					Case nTamSD1 == 1 .And. !Empty(oModelSD1:GetValue("D1_CODPROD"))
						nItem := nTamSD1
				EndCase
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Carrega Dados
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
				dbSelectArea("SD1")
				dbGoto(aTail(aItens[nI]))
				If !Empty(cUfAnt) .And. cUfAnt != Posicione("SF1", 1, SD1->(D1_DOC+D1_SERIE), "F1_EST")
					oLog:Put(STR0241, STR0065+" "+SD1->D1_DOC+", "+STR0033+" "+SD1->D1_SERIE; //Documento xxxxxxxxx, série xxx
							+", "+STR0038+" "+SD1->D1_ITEM+":"; //, item xx:
							+STR0240+"("+SF1->F1_EST+")") //UF diverge dos itens já selecionados|
				Else
					If Empty(cUfAnt)
						cUfAnt := Posicione("SF1", 1, SD1->(D1_DOC+D1_SERIE), "F1_EST")
						xMaFisRef("NF_UFORIGEM", "MT100", cUfAnt)
					EndIf
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Cria novo item
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nItem++
	
					If nItem > nTamSD1
						If oModelSD1:AddLine() == nItem
							oModelSD1:SetValue("D1_ITEM", Padl(nItem, nTmItem, "0"))
						EndIf
					Else
						oModelSD1:GoLIne(nItem)						
					EndIf
					
					oModelSD1:SetValue("D1_CODPROD"	, SD1->D1_CODPROD)
					oModelSD1:SetValue("D1_CODUM"	, SD1->D1_CODUM)
					oModelSD1:LoadValue("D1_NFORI"	, SD1->D1_DOC)				 
					oModelSD1:LoadValue("D1_SERIORI", SD1->D1_SERIE)				 
					oModelSD1:LoadValue("D1_ITEMORI", SD1->D1_ITEM)
					oModelSD1:LoadValue("D1_DESCRI"	, SD1->D1_DESCRI)
					oModelSD1:SetValue("D1_IDENTB6"	, SD1->D1_IDENTB6)				 
					oModelSD1:SetValue("D1_LOCAL"	, SD1->D1_LOCAL)
									
					If SmUseLote(SD1->D1_CODPROD) $ "L/F"
						oModelSD1:LoadValue("D1_LOTE"	, SD1->D1_LOTE)								
						oModelSD1:LoadValue("D1_DTVALID", SD1->D1_DTVALID)				
						oModelSD1:LoadValue("D1_DTFABRI", SD1->D1_DTFABRI)								
					EndIf
					
					oModelSD1:SetValue("D1_CLASFIS"	, SD1->D1_CLASFIS)
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza a Funcao Fiscal                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					MaColsToFis(oModelSD1:aHeader, oModelSD1:aCols, nItem, "MT100", .F.)
					MaFisAlt("IT_RECORI",aTail(aItens[nI]),nItem)
					
					Eval(bListRefresh)
				EndIf
			EndIf
		EndIf
	Next nI
	
	oModelSD1:GoLine(nLinSD1)

Else
	
	Private aCols    := oGetDados:aCols
	Private aHeader  := oGetDados:aHeader

	If aColsEmpty(aCols) //Se houver alguma linha não deletada e preenchida
		cUfAnt := ""
	EndIf
	
	For nI := 1 to Len(aItens)
		If cTipo == "1"
			If aItens[nI][1]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica linhas do Grid
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Do Case
					Case Len(oGetDados:aCols) > 1 .And. !Empty(GDFieldGet("D1_CODPROD",Len(oGetDados:aCols),,oGetDados:aHeader,oGetDados:aCols))
						nItem := Len(oGetDados:aCols)
					Case Len(oGetDados:aCols) > 1 .And. Empty(GDFieldGet("D1_CODPROD",Len(oGetDados:aCols),,oGetDados:aHeader,oGetDados:aCols))
						nItem := Len(oGetDados:aCols)-1
					Case Len(oGetDados:aCols) == 1 .And. !Empty(GDFieldGet("D1_CODPROD",Len(oGetDados:aCols),,oGetDados:aHeader,oGetDados:aCols))
						nItem := Len(oGetDados:aCols)
				EndCase
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Carrega Dados
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
				dbSelectArea("SD2")
				dbGoto(aTail(aItens[nI])[1])
				If !Empty(cUfAnt) .And. cUfAnt != Posicione("SF2", 1, SD2->(D2_DOC+D2_SERIE), "F2_EST")
					oLog:Put(STR0241, STR0065+" "+SD2->D2_DOC+", "+STR0033+" "+SD2->D2_SERIE; //Documento xxxxxxxxx, série xxx
							+", "+STR0038+" "+SD2->D2_ITEM+":"; //, item xx:
							+STR0240+"("+SF2->F2_EST+")") //UF diverge dos itens já selecionados (xx)
				Else
					If Empty(cUfAnt)
						cUfAnt := Posicione("SF2", 1, SD2->(D2_DOC+D2_SERIE), "F2_EST")
						MaFisRef("NF_UFORIGEM","MT100",cUfAnt)
					EndIf
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Cria novo item
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nItem++
					If nItem > Len(oGetDados:aCols)
						AAdd(oGetDados:aCols,Array(Len(oGetDados:aHeader)+1))
						For nx := 1 to Len(oGetDados:aHeader)
							If Trim(oGetDados:aHeader[nx][2]) == "D1_ITEM"
								oGetDados:aCols[Len(oGetDados:aCols)][nx] :=padl(nItem,nTmItem,"0")//Acrescenta 0 a esquerda
							ElseIf (oGetDados:aHeader[nx][10] <> "V")
								oGetDados:aCols[Len(oGetDados:aCols)][nx] := CriaVar("SD1",oGetDados:aHeader[nx][2])
							EndIf
							oGetDados:aCols[Len(oGetDados:aCols)][Len(oGetDados:aHeader)+1] := .F.
						Next nx
					EndIf
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_CODPROD"}) ] := SD2->D2_CODPROD
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_CODUM"}) ]   := SD2->D2_CODUM
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_NFORI"}) ]   := SD2->D2_DOC
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_SERIORI"}) ] := SD2->D2_SERIE
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_ITEMORI"}) ] := SD2->D2_ITEM
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_LOCAL"}) ]   := SD2->D2_LOCAL
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_PRCUNI"}) ]  := SD2->D2_PRCUNI
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_IDENTB6"}) ] := SD2->D2_IDENTB6			
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_QUANT"}) ]   := aTail(aItens[nI])[2]
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_TOTAL"}) ]   := aTail(aItens[nI])[2] * SD2->D2_PRCUNI
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_LOTE"}) ]    := SD2->D2_LOTE
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_DTVALID"}) ] := SD2->D2_DTVALID
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_DTFABRI"}) ] := SD2->D2_DTFABRI
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_SEGUM"}) ]   := SD2->D2_SEGUM
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_UNSVEN"}) ]  := SD2->D2_UNSVEN
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_DESCONT"}) ] := SD2->D2_DESCONT
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_VALDESC"}) ] := SD2->D2_VALDESC
					
					dbSelectArea("SB1")
					dbSetOrder(1)
					dbSeek(xFilial("SB1")+SD2->D2_CODPROD)
			
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_CLASFIS"}) ] := SB1->B1_ORIGEM
			
					If M->F1_TIPO == "2" // Devolucao - Retornar a descricao informada na nota de saida
						oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_DESCRI"}) ]  := SD2->D2_DESCRI
					Else
						oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_DESCRI"}) ]  := SB1->B1_DESCRI
					Endif
			
					If SF4->(dbSeek(xFilial("SF4")+SD2->D2_TES)) .And. ! Empty(SF4->F4_TESDV)
			  			If SF4->(dbSeek(xFilial("SF4")+SF4->F4_TESDV))
							oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_TES"}) ]   := SF4->F4_COD
				  			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Classificação fiscal do item. ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_CLASFIS"}) ] := SB1->B1_ORIGEM+SF4->F4_SITTRIB
							
							MaFisAlt("IT_TES",SF4->F4_COD,nItem)
				    	EndIf
			        EndIf
			
			        If 	Empty(oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_TES"}) ]) .and.;
			        	!Empty(SB1->B1_TE)
			  			If SF4->(dbSeek(xFilial("SF4")+SB1->B1_TE))
								oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_TES"}) ]   := SF4->F4_COD
					  			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Classificação fiscal do item. ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_CLASFIS"}) ] := SB1->B1_ORIGEM+SF4->F4_SITTRIB
								
								MaFisAlt("IT_TES",SF4->F4_COD,nItem)
				    	EndIf
			        EndIf
											
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza a Funcao Fiscal                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					MaColsToFis(oGetDados:aHeader,oGetDados:aCols,nItem,"MT100",.F.)
					MaFisAlt("IT_RECORI",aTail(aItens[nI])[1],nItem)
					Eval(bListRefresh)
				EndIf
			EndIf
		ElseIf cTipo == "2"
			If aItens[nI][1]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica linhas do Grid
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Do Case
					Case Len(oGetDados:aCols) > 1 .And. !Empty(GDFieldGet("D1_CODPROD",Len(oGetDados:aCols),,oGetDados:aHeader,oGetDados:aCols))
						nItem := Len(oGetDados:aCols)
					Case Len(oGetDados:aCols) > 1 .And. Empty(GDFieldGet("D1_CODPROD",Len(oGetDados:aCols),,oGetDados:aHeader,oGetDados:aCols))
						nItem := Len(oGetDados:aCols)-1
					Case Len(oGetDados:aCols) == 1 .And. !Empty(GDFieldGet("D1_CODPROD",Len(oGetDados:aCols),,oGetDados:aHeader,oGetDados:aCols))
						nItem := Len(oGetDados:aCols)
				EndCase
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Carrega Dados
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
				dbSelectArea("SD1")
				dbGoto(aTail(aItens[nI]))
				If !Empty(cUfAnt) .And. cUfAnt != Posicione("SF1", 1, SD1->(D1_DOC+D1_SERIE), "F1_EST")
					oLog:Put(STR0241, STR0065+" "+SD1->D1_DOC+", "+STR0033+" "+SD1->D1_SERIE; //Documento xxxxxxxxx, série xxx
							+", "+STR0038+" "+SD1->D1_ITEM+":"; //, item xx:
							+STR0240+"("+SF1->F1_EST+")") //UF diverge dos itens já selecionados|
				Else
					If Empty(cUfAnt)
						cUfAnt := Posicione("SF1", 1, SD1->(D1_DOC+D1_SERIE), "F1_EST")
						MaFisRef("NF_UFORIGEM","MT100",cUfAnt)
					EndIf
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Cria novo item
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nItem++
					If nItem > Len(oGetDados:aCols)
						AAdd(oGetDados:aCols,Array(Len(oGetDados:aHeader)+1))
						For nx := 1 to Len(oGetDados:aHeader)
							If Trim(oGetDados:aHeader[nx][2]) == "D1_ITEM"
								oGetDados:aCols[Len(oGetDados:aCols)][nx] :=padl(nItem,nTmItem,"0")//Acrescenta 0 a esquerda
							ElseIf (oGetDados:aHeader[nx][10] <> "V")
								oGetDados:aCols[Len(oGetDados:aCols)][nx] := CriaVar("SD1",oGetDados:aHeader[nx][2])
							EndIf
							oGetDados:aCols[Len(oGetDados:aCols)][Len(oGetDados:aHeader)+1] := .F.
						Next nx
					EndIf
		
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_CODPROD"}) ] := SD1->D1_CODPROD
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_CODUM"}) ]   := SD1->D1_CODUM
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_NFORI"}) ]   := SD1->D1_DOC
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_SERIORI"}) ] := SD1->D1_SERIE
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_ITEMORI"}) ] := SD1->D1_ITEM 
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_DESCRI"}) ]  := SD1->D1_DESCRI			
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_IDENTB6"}) ] := SD1->D1_IDENTB6				
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_LOCAL"}) ]   := SD1->D1_LOCAL
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_LOTE"}) ]    := SD1->D1_LOTE				
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_DTVALID"}) ] := SD1->D1_DTVALID
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_DTFABRI"}) ] := SD1->D1_DTFABRI
					oGetDados:aCols[nItem][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D1_CLASFIS"}) ] := SD1->D1_CLASFIS
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza a Funcao Fiscal                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					MaColsToFis(oGetDados:aHeader,oGetDados:aCols,nItem,"MT100",.F.)
					MaFisAlt("IT_RECORI",aTail(aItens[nI]),nItem)
					Eval(bListRefresh)
				EndIf
			EndIf
		EndIf
	Next nI
EndIf

oLog:Show() 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PopCabecNfºAutor  ³David Moraes        º Data ³  29/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Preenche o cabeçalho da NF importada                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PopCabecNf(aCpoSF1,aCpoSD1,a040Var)
Local cCodCli    := ""
Local cTipo      := ""

M->F1_DOC     := aCpoSF1[1][2]
M->F1_SERIE   := aCpoSF1[1][3]
M->F1_FORMUL  := aCpoSF1[1][23]

M->F1_PESSOA  := aCpoSF1[1][4]
M->F1_NOMPES  := Posicione("SA1",1,aCpoSF1[1][4],"A1_NOME")

cCodCli    := M->F1_PESSOA
cCondicao  := Posicione("SA1",1,aCpoSF1[1][4],"A1_COND")

M->F1_TIPO    := aCpoSF1[1][6]

If aCpoSF1[1][25] == "B" 
	M->F1_TIPO    := "4"
	cTipo         := "B"
EndIf

If M->F1_TIPO == "1"
	cTipo := "N"
EndIf

M->F1_TRANSP  := aCpoSF1[1][7]
M->F1_TPFRETE := aCpoSF1[1][8]
M->F1_QTDVOL  := aCpoSF1[1][13]
M->F1_PESBRUT := aCpoSF1[1][09]
M->F1_PESLIQ  := aCpoSF1[1][10]
M->F1_ESPECIE := aCpoSF1[1][11]
M->F1_MARCA   := aCpoSF1[1][12]
M->F1_MENNOTA := SubStr(ValidObs(aCpoSF1[1][14]),1,Len(F1_MENNOTA))
M->F1_ESPVOL  := aCpoSF1[1][15]
M->F1_EMISSAO := aCpoSF1[1][16]
M->F1_CHVNFE  := aCpoSF1[1][26]
M->F1_CODNFE  := aCpoSF1[1][31]
If LEN(aCpoSF1[1]) >= 32
	If !EMPTY(aCpoSF1[1][32]) .AND. VALTYPE(aCpoSF1[1][32]) == 'N'
		M->F1_BASEISS := aCpoSF1[1][21]
		M->F1_ISS		:= aCpoSF1[1][32]
	EndIf
EndIf
oGetDados:aCols :={}

//Chama preenchimento do aCols (GetDados)
M2M040PopA(aCpoSD1,cCodCli,cTipo)

M2M040VFold("NF_FRETE",aCpoSF1[1][17],.T.)
M2M040VFold("NF_DESPESA",aCpoSF1[1][19]+aCpoSF1[1][18],.T.)//Seguro + Despesa
M2M040VFold("NF_DESCONTO",aCpoSF1[1][20],.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder do Financeiro                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Eval(bListRefresh)
Eval(bDoRefresh)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FDesCpoCabºAutor  ³David Moraes        º Data ³  29/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Desabilita todos os campos do cabeçalho                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FDesCpoCab()
Local cAlias     := "SF1"
Local cCampo     := ""
Local aCampAlias := FieldList(cAlias)
Local nXi        := 0

For nXi:=1 To Len(aCampAlias)
	cCampo:=aCampAlias[nXi][1]
	If FieldDic(cCampo,SD_FUSED,cAlias)
		If !cCampo $ "F1_TIPO|F1_FORMUL|F1_NOMPES|F1_STATUS|F1_NUMOS|F1_DOC|F1_SERIE|F1_PESSOA"
			oMsmGet:aEntryCtrls[RetPosCpo(cAlias,cCampo)]:BWHEN := {|| .T.}
		Else
			oMsmGet:aEntryCtrls[RetPosCpo(cAlias,cCampo)]:BWHEN := {|| .F.}
		EndIf		
	EndIf
Next nXi

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2M040PopA ºAutor  ³David Moraes       º Data ³  29/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Preenche o Acols da NF importada                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M2M040PopA (aCpoSD1,cCodCli,cTipo)
Local nItem      := 0
Local nY         := 0
Local nPrecoUnit := 0
Local nCntFor    := 0
Local cCFOP      := ""
Local oHashSWN   := HeaderHashMap():New(aHeadSWN)
Default cCodCli    := M->F1_PESSOA
Default cTipo      := "N"

Private n          := oGetDados:nAT
Private aHeader    := oGetDados:aHeader
Private aCols      := oGetDados:aCols

oGetDados:aCols:={}
oGetDados:Refresh()
oGetDados:SetArray()

MaFisSave()
MaFisEnd()

If !MaFisFound("NF")
	MaFisIni(cCodCli,If(M->F1_TIPO$"2|4","C","F"),cTipo,Nil,aRelImp,,.T.)
EndIf

aColsSWN := {}
n:=0
cXi:="00"
For nItem := 1 To Len(aCpoSD1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a montagem de uma linha em branco no oGetDados:aCols.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SD1")

	aAdd(aCols,Array(Len(aHeader)+1))
	For ny := 1 To Len(aHeader)
		If Trim(aHeader[ny][2]) == "D1_ITEM"
			aCols[Len(aCols)][ny] := cXi:=Soma1(cXi,LEN(SD1->D1_ITEM))//StrZero(nXi,2)
		ElseIf ( oGetDados:aHeader[ny][10] <> "V")
			aCols[Len(aCols)][ny] := CriaVar("SD1",aHeader[ny][2])
		EndIf
		aCols[Len(aCols)][Len(aHeader)+1] := .F.
	Next ny

	n++

	MaFisIniLoad(nItem)
	
	nCntFor  := aScan(aHeader,{|x| Trim(x[2]) == "D1_CODPROD"})
	aCols[nItem,nCntFor] := aCpoSD1[nItem][6]
	MaFisLoad("IT_PRODUTO",aCpoSD1[nItem][6],nItem)		

	nCntFor  := aScan(aHeader,{|x| Trim(x[2]) == "D1_DESCRI"})
	aCols[nItem ,nCntFor] := POSICIONE("SB1",1,aCpoSD1[nItem][6],"B1_DESCRI")

	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_CODUM"})
	aCols[nItem,nCntFor] := aCpoSD1[nItem][7]

	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_QUANT"})
	aCols[nItem,nCntFor] := aCpoSD1[nItem][8]
	MaFisLoad("IT_QUANT",aCpoSD1[nItem][8],nItem)
	
	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_PRCUNI"})
	aCols[nItem,nCntFor] := aCpoSD1[nItem][9]
	MaFisLoad("IT_PRCUNI",aCpoSD1[nItem][9],nItem)

	nCntFor  := aScan(aHeader,{|x| Trim(x[2]) == "D1_SEGUM"})
	aCols[nItem ,nCntFor] := aCpoSD1[nItem][27]

	nCntFor  := aScan(aHeader,{|x| Trim(x[2]) == "D1_UNSVEN"})
	aCols[nItem ,nCntFor] := aCpoSD1[nItem][28]

	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_TOTAL"})
	If cPaisLoc == "BRA"
		aCols[nItem,nCntFor] := (aCpoSD1[nItem][8] * aCpoSD1[nItem][9])
		MaFisLoad("IT_VALMERC",(aCpoSD1[nItem][8] * aCpoSD1[nItem][9]),nItem)						  
	Else		   
		nPrecoUnit  := xMoeda(aCpoSD1[nItem][9],Val(cMoeda),Val(M->F1_MOEDA),M->F1_EMISSAO,,IIf(nTaxa>0,nTaxa,0))
		aCols[nItem,nItem] := (aCpoSD1[nItem][8] * aCpoSD1[nItem][9])
		MaFisLoad("IT_VALMERC",(aCpoSD1[nItem][8] * aCpoSD1[nItem][9]),nItem)						  						  
	EndIf
	
	MaFisLoad("IT_DESPESA",aCpoSD1[nItem][15],nItem)
	
	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_VALDESC"})
	aCols[nItem,nCntFor] := aCpoSD1[nItem][17]

	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_LOCAL"})
	aCols[nItem,nCntFor] := RetB1Locap(aCpoSD1[nItem][6])
	
	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_LOTE"})
	aCols[nItem,nCntFor] := Padr(aCpoSD1[nItem][20], TamSX3("D1_LOTE")[1])
	
	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_DTFABRI"})
	aCols[nItem,nCntFor] := aCpoSD1[nItem][21]

	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_DTVALID"})
	aCols[nItem,nCntFor] := aCpoSD1[nItem][22]

	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_NUMPED"})
	aCols[nItem,nCntFor] := aCpoSD1[nItem][19]
		
	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_ITEMPC"})
	aCols[nItem,nCntFor] := aCpoSD1[nItem][23]

	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_FILPED"})
	aCols[nItem,nCntFor] := aCpoSD1[nItem][01]

	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_TES"})
	aCols[nItem,nCntFor] := Padr(aCpoSD1[nItem][24], TamSX3("D1_TES")[1])
	MaFisAlt("IT_TES",aCols[nItem,nCntFor],nItem)
	MaFisLoad("IT_TES",aCols[nItem,nCntFor],nItem)
	MaAvalTes("E",aCols[nItem,nCntFor])
	MaFisRef("IT_TES","MT100",aCols[nItem,nCntFor])
	
	If !Empty(aCpoSD1[nItem][10]) .And. IsInCallStack("SmImpNfTXT")
		cCFOP := aCpoSD1[nItem][10]
	Else
		cCFOP := MaFisCFO(nItem)//Verifica a CFOP correta de acordo com o parâmetro MV_ESTADO
	EndIf
	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_CFOP"})
	aCols[nItem,nCntFor] := cCFOP	

	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_CODCAT"})
	aCols[nItem,nCntFor] := aCpoSD1[nItem][26]

	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_CLASFIS"})
	aCols[nItem,nCntFor] := POSICIONE("SB1",1,aCpoSD1[nItem][6],"B1_ORIGEM")+POSICIONE("SF4",1,aCpoSD1[nItem][24],"F4_SITTRIB")

	nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_FCICOD"})
	aCols[nItem,nCntFor] := aCpoSD1[nItem][29]
	
	If LEN(aCpoSD1[nItem]) >= 30
		If !IsNull(aCpoSD1[nItem, 30])
			oHashSWN:ResetVal()
			oHashSWN:SetPairs(aCpoSD1[nItem, 30])
			aAdd(aColsSWN, {cXi, { oHashSWN:aValues }})
		EndIf
	EndIf
	
	If LEN(aCpoSD1[nItem]) >= 32 .AND. VALTYPE(aCpoSD1[nItem][32]) == 'N' .AND.;
			VALTYPE(aCpoSD1[nItem][31]) == 'N' .AND. !EMPTY(aCpoSD1[nItem][31]) .AND.;
				!EMPTY(aCpoSD1[nItem][32])
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_ALIQISS"})
		aCols[nItem,nCntFor] := aCpoSD1[nItem][32]
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_VALISS"})
		aCols[nItem,nCntFor] := aCpoSD1[nItem][31]
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_BASEISS"})
		aCols[nItem,nCntFor] := aCpoSD1[nItem][9]
	EndIf
	
	MaFisEndLoad(nItem)
	
	SC8->(DbSetOrder(1))
	SC8->(DbSeek(xFilial("SC8")+aCpoSD1[nItem][19]+aCpoSD1[nItem][20]))
	
 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Item possui rateio no pedido.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M2M040ItRa(nItem)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza a Funcao Fiscal                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGetDados:nAt   := nItem
	oGetDados:aCols := aCols
	MaColsToFis(oGetDados:aHeader,oGetDados:aCols,oGetDados:nAt,"MT100",.F.)

	oGetDados:oBrowse:Refresh()
Next nItem

Eval(bFolderRefresh)
Eval(bListRefresh)
Eval(bDoRefresh)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2M040Ped ºAutor  ³David Moraes       º Data ³  31/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Procura possiveis pedidos de compra relacionados a NF      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M2M040Ped(oGetDados)
Local aHeader    := oGetDados:aHeader
Local aCols      := oGetDados:aCols
Local aArrayPed  := {}
Local aPedido    := {}
Local aArrSldo   := {}
Local aCpoSD1    := {}
Local nItem      := oGetDados:nAT
Local nPosPRD    := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_CODPROD" })
Local nPosFIL    := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_FILPED" })
Local nPosPDD    := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_NUMPED" })
Local nPosITM    := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_ITEMPC" })
Local nPosQTD    := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_QUANT" })
Local nY         := 0
Local nOpca      := 0
Local nFreeQt    := 0
Local nSavList   := 0
Local nCntFor    := 0
Local cCodprod   := aCols[nItem][nPosPrd]
Local lGeraList  := .F.
Local lRet       := .T.
Local oListBox

DbSelectArea("SC8")
DbSetOrder(3)//C8_CODPROD+C8_PESSOA+C8_NUMPED
cSeek := xFilial("SC7")+cCodprod+M->F1_PESSOA			
DbSeek(cSeek)

cCond := "C8_FILIAL+C8_CODPROD+C8_PESSOA"

While SC8->(!Eof()) .And. cSeek == &(cCond)
	nFreeQT   := 0
	lGeraList :=.T.
	
	SC7->(DbSetOrder(4))
	SC7->(MsSeek(cFilAnt+SC8->C8_PESSOA))
	If SC7->C7_STATUS == "4"								
		DbSkip()
		Loop
	EndIf

	If SC8->C8_QUJE >= SC8->C8_QUANT
		SC8->(DbSkip())
		Loop
	EndIf
	For nY := 1 To Len( oGetDados:aCols )
		  If	(oGetDados:aCols[ nY,nPosPRD ] == C8_CODPROD) .And. ;
				(oGetDados:aCols[ nY,nPosFil ] == C8_FILIAL) .And. ;
				(oGetDados:aCols[ nY,nPosPDD ] == C8_NUMPED) .And. ;
				(oGetDados:aCols[ nY,nPosITM ] == C8_ITEM) .And. ;
				(oGetDados:aCols[ nY,nPosQTD ] == C8_QUANT) .And. ;
				!ATail( oGetDados:aCols[ nY ] ) .And. ;
				oGetDados:aCols[nY][Len(oGetDados:aHeader)+1] == .F.
				lGeraList :=.F.	
			nFreeQT += oGetDados:aCols[ nY,nPosQTD ]
		EndIf
	Next
	
	If !aScan(aPedido,{|x| Alltrim(x[1]) == C8_NUMPED }) > 0
	   If ((nFreeQT := (C8_QUANT-C8_QUJE-nFreeQT)) > 0) .And. lGeraList
	   		
			AAdd( aArrayPed,{	SC8->C8_NUMPED,;
				    			SC8->C8_ITEM,;
								TransForm(nFreeQT,PesqPict("SC8","C8_QUANT")),;
								DTOC(SC8->C8_DATPRF),;
								Substr(C8_CODPROD,1,15),;
								Substr(C8_DESCRI,1,20),;
								TransForm(SC8->C8_PRCUNI,PesqPict("SC8","C8_PRCUNI")) ,;
								DTOC(SC7->C7_EMISSAO) ,;
								SC8->C8_LOCAL,;
								SC8->C8_OBS } )

			AAdd( aArrSldo,{nFreeQT,RecNo()} )
	    EndIf
	EndIf
	SC8->(DbSkip())				
EndDo

If !Empty(aArrayPed)

	DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0037 PIXEL //"Selecione o Pedido de Compras"

	aCab := {STR0032,STR0038,STR0039,STR0040,STR0041,STR0042,STR0043,STR0044,STR0045} //"Numero"###"Item"###"Saldo"###"Dt.Entrega"###"Produto"###"Descricao"###"Valor Unit."###"Emissao"###"Local"

	oListBox := TCBrowse():New( 29,3,245,82,,aCab,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oListBox:SetArray(aArrayPed)
	oListBox:bLine := { || aArrayPed[oListBox:nAT] }
	oListBox:lAutoEdit := .T.
		
	@ 15  ,4   SAY STR0046 Of oDlg PIXEL SIZE 120 ,9  //'Selecione o Pedido de Compra'

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nSavList:=oListBox:nAT,nOpca:=1,oDlg:End()},{||oDlg:End()})
	
	If nOpca == 1 
	
		DbSelectArea("SC8")
		DbGoto(aArrSldo[nSavList][2])
		cCondicao := POSICIONE("SC7",1,SC8->C8_NUMPED,"C7_COND")
		
		AtuPedido(aArrSldo,nSavList)
	Else
		lRet := .F.				
	EndIf
	aArrayPed := {}
	aArrSldo  := {}
Else
	HELP(2,"SCANPED",STR0047,"") //"Nao existem pedidos em aberto para este Fornecedor/Produto"
EndIf	

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  AtuPedido  ºAutor  ³David Moraes        º Data ³  18/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza o Pedido de Venda nos Itens                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuPedido(aArrSldo,nSavList)
Local nCntFor    := 0
Local nPosPRD    := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_CODPROD" })
Local cCodprod   := ""

Private aHeader    := oGetDados:aHeader
Private aCols      := oGetDados:aCols
Private n          := oGetDados:nAT

DbSelectArea("SC8")
DbGoto(aArrSldo[nSavList][2])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o Pedido de Compra                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_NUMPED"})
aCols[n,nCntFor] := SC8->C8_NUMPED

nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_ITEMPC"})
aCols[n,nCntFor] := SC8->C8_ITEM

nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_FILPED"})
aCols[n,nCntFor] := SC8->C8_FILIAL

nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_TES"})
aCols[n,nCntFor] := SC8->C8_TES
MaFisAlt("IT_TES",aCols[n,nCntFor],n)
MaFisLoad("IT_TES",aCols[n,nCntFor],n)
MaAvalTes("E",aCols[n,nCntFor])
MaFisRef("IT_TES","MT100",aCols[n,nCntFor])

nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_CFOP"})
aCols[n,nCntFor] :=  SC8->C8_CFOP
MaFisLoad("IT_CF",aCols[n,nCntFor],n)

nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_CODCAT"})
aCols[n,nCntFor] :=  SC8->C8_CODCAT

oGetDados:nAt   := n
oGetDados:aCols := aCols
MaColsToFis(oGetDados:aHeader,oGetDados:aCols,oGetDados:nAt,"MT100",.F.)

oGetDados:oBrowse:Refresh()

Eval(bFolderRefresh)
Eval(bListRefresh)
Eval(bDoRefresh)

Return           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |LimpaPed  ºAutor  ³David Moraes        º Data ³  18/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Apaga o pedido do Item selecionado                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LimpaPed(oGetDados)
Local aHeader    := oGetDados:aHeader
Local aCols      := oGetDados:aCols
Local nItem      := oGetDados:nAT
Local nPosPRD    := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_CODPROD" })
Local nPosPED    := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_NUMPED" })
Local nPosITE    := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_ITEM" })
Local cPedido    := aCols[nItem][nPosPED]
Local cCodprod   := aCols[nItem][nPosPrd]
Local cItem      := aCols[nItem][nPosITE]

If !Empty(cPedido)
	If MsgYesNo(STR0207+cPedido+STR0208+cItem+STR0209+cCodprod+" ?",STR0210)//"Deseja desfazer o vínculo com o pedido: "#0000#" do item: "#00#" produto: "000000000
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_NUMPED"})
		aCols[nItem,nCntFor] := ""
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_ITEMPC"})
		aCols[nItem,nCntFor] := ""
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D1_FILPED"})
		aCols[nItem,nCntFor] := ""
	EndIf
Else
	HELP(2,STR0210,STR0212+cItem+STR0209+cCodprod+STR0213)//"O item: "#00# " não possuiu pedido vinculado"
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040Nfe
Importação do XML Documento de Entrada
@author David Araujo de Moraes
@since 23/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2M040Nfe()
Local nDesPosici := 2 //Desmarca a seleção do arquivo posicionado
Local nOpca      := 0
Local nCount     := 0
Local aArrayDir  := M2M040List()
Local oOk        := LoadBitmap( GetResources(), "LBOK")
Local oNo        := LoadBitmap( GetResources(), "LBNO")
Local oBrw
Local oDlg
Local oTodos
Local lTodas     := .T.

Private cCondicao	

If Len(aArrayDir) > 0 

	DEFINE MSDIALOG oDlg FROM 10,10  TO 280,495 TITLE STR0170 PIXEL //Importação XML Documento de Entrada //"Importação XML Documento de Entrada"

		@ 013,010 CHECKBOX oTodos VAR lTodas PROMPT STR0216 SIZE 53,8 PIXEL ;//"Inverter Seleção"
					ON CHANGE {|| nCount := 0 ,aEval(aArrayDir,{|x| nCount++,Marca(aArrayDir,nCount,oBrw) }),oBrw:Refresh() } //"Selecionar Todas":Refresh() } //"Selecionar Todas"
		
		@ 002,001 LISTBOX oBrw Fields HEADER "", STR0171 SIZE 230,100 ON DBLCLICK (M2M040InvS(aArrayDir,oBrw:nAt,oBrw,nDesPosici) )  //"Arquivo XML de importação"
				oBrw:SetArray( aArrayDir )
				oBrw:bLine := { || {If(aArrayDir[ oBrw:nAT,1 ],oOk,oNo), aArrayDir[ oBrw:nAT,2]} }
		
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,;
					{||nOpca:=1,If(ProcImport(aArrayDir),oDlg:End(),nOpca := 0)},;
					{||nOpca:=2,oDlg:End()},,) ;
					VALID nOpca != 0 CENTERED
				
Else 
	HELP(2,"",STR0199,STR0200+ GetMV("MV_IMPNFE"))//"Não existe XML para ser importado"#"Verifique o diretório: "
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040List
Carrega o array com o nome do arquivo e cria as pastas

@param nTipo, Numerico, Tipo do arquivo. 1=XML, 2=TXT (Padrão 1)
@author David Moraes
@since 23/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M040List(nTipo)
Local nI         := 0
Local aDir       := {}
Local aRet       := {}
Local cDirLay    := GetMV("MV_IMPNFE")
Local lFileName  := .T.
Local LocDir
Local lHtml      := GetRemoteType() == 5
Local cFileExt   := ""

Default nTipo := 1

lFileName := IIF(nTipo == 1, ExistDir(cDirLay+DIRALER), ExistDir(cDirLay+DIRALERTXT) .AND. ExistDir(cDirLay+DIRALERTXT+DIRLIDOTXT))

//Cria pasta no diretório do First
If !lFileName
	If nTipo == 1
		Makedir( cDirLay )
		MakeDir( cDirLay+DIRALER )//Caminho onde serão localizados os arquivos para serem importados.
		MakeDir( cDirLay+DIRALER+DIRLIDO )//Caminho para onde serão enviados os XMLs Lidos pela rotina.	 
	Else
		Makedir( cDirLay )
		MakeDir( cDirLay+DIRALERTXT )//Caminho onde serão localizados os arquivos para serem importados.
		MakeDir( cDirLay+DIRALERTXT+DIRLIDOTXT )//Caminho para onde serão enviados os TXTs Lidos pela rotina.	 
	EndIf
EndIf

If nTipo == 1
	cFileExt := "*.XML"
Else
	cFileExt := "*.TXT"
EndIf

If 	lHtml	
	LocDir     := cGetFile( cFileExt ,, 1,cDirLay,,,.T., .T. )
	aDir   := ({{LocDir}})
Else
	If nTipo == 1
		aDir := Directory(cDirLay+DIRALER+cFileExt+"*","D")
	Else
		aDir := Directory(cDirLay+DIRALERTXT+cFileExt+"*","D")
	EndIf
EndIf	

For nI := 1 To Len(aDir)
	aAdd(aRet,{.T.,aDir[nI][1],aDir[nI][1]})
Next nI
 
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040InvS
Inverte seleção dos arquivos
@author David Moraes
@since 23/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M040InvS(aArray,nAt,oBrw,nSelecao)
Local nX         := 0

If nSelecao == 1 // Seleciona todos
	For nX := 1 To Len(aArray)
		aArray[nX,1] := !aArray[nX,1] 
		oBrw:Refresh()
	Next nX
Else
	aArray[nAt,1] := !aArray[nAt,1] 
	oBrw:Refresh()  
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcImport
Processa importacao dos arquivos

@Param nTipo, Numerico, Tipo do arquivo. 1=XML, 2=TXT (Padrão 1)

@author David Moraes
@since 23/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ProcImport(aArrayDir, nTipo)
Local nX         := 0
Local aErros     := {}
Local aArray     := {}
Local lRet       := .T.

Default nTipo := 1

aArray := aClone(aArrayDir)

If nTipo == 1
	For nX := 1 To Len(aArray)
		If aArray[nX][1]		
			ProcXml(aArray[nX,2],.T.,@aErros)
		EndIf
	Next nX
Else
	For nX := 1 To Len(aArray)
		If aArray[nX][1]
			FwMSGRun(, {|| ReadNfTXT(aArray[nX,2], .T., @aErros) }, "Lendo arquivo...")
		EndIf
	Next nX
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcXml
Funcao para leitura de XMLs de NFe
@author David Moraes
@since 23/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ProcXml(cFile,lJob,aErros)
Local cError     := ""
Local cWarning   := ""
Local cCGCDes    := ""
Local cInscDes   := ""
Local cInsc      := ""
Local cCGC       := ""
Local cTabEmit   := ""
Local cTipoFrete := ""
Local cProduto   := ""
Local cProdForn  := "" 
Local cLote      := Space(TamSX3("D1_LOTE")[1])
Local cMarca     := ""
Local cMsgNota   := ""
Local cPedido    := ""
Local nItemPed   := ""
Local cCodTransp := ""
Local cPlacaTran := ""
Local cCNPJTran  := ""
Local cCodNfe    := ""
Local cSegUni    := ""
Local cCodUM     := ""
Local cDtEmi     := ""
Local nQtdSegUni := 0
Local cDirLay    := GetMV("MV_IMPNFE")
Local nX         := 0
Local nY         := 0
Local nPesoLiq   := 0
Local nPesoBruto := 0
Local nTamCGC    := 0
Local nTamCgcTra := 0
Local dDtFabri   := CtoD("  /  /  ")
Local dDtValid   := CtoD("  /  /  ") 
Local lNFeTransp := .F.
Local lFound     := .F.
Local lProdFor   := .T.
Local lDelFile   := .F.
Local lProces    := .T.
Local lPedido    := .T.
Local aEspVol    := {}
Local aCpoSF1    := {}//Cabeçalho
Local aCpoSD1    := {}//Itens
Local oFullXml   := NIL
Local cCatFin    := ""
Local cCodFCI    := ""
Local cOrigem    := ""
Local oFilial    := FilialHash():New()
Local cCFOPBEF   := GetMV("MV_CFOPBEF")
Local cNewProd
Local oPessoa
Local oDest
Local oEnd		
Local cEmit		 
Local oImposto
Local lTranXML := .F.

Local aImpostos  := {}
Local aSituacao  := {}
Local nPerPis    := 0
Local nPerCof    := 0
Local nPerIPI    := 0
Local nBsCof     := 0
Local nBsCSLL    := 0
Local nBsICMS    := 0
Local nBsICMSST  := 0
Local nBsIPI     := 0
Local nBsPIS     := 0
Local nPerCSLL   := 0
Local nPerICMS   := 0
Local nPerICMSST := 0
Local nPerINSS   := 0
Local nPerIRR    := 0
Local nPerISS    := 0
Local nValCof    := 0
Local nValCSLL   := 0
Local nValICMS   := 0
Local nValICMDif := 0
Local nValICSN   := 0
Local nValINSS   := 0
Local nValIPI    := 0
Local nValIRRF   := 0
Local nValISS    := 0
Local nValPIS    := 0
Local nBsISS     := 0
Local nValICMSST := 0
Local nPRedICM   := 0
Local nValTot    := 0
Local nTotBcICM  := 0
Local nTotICMS   := 0
Local nTotBcICST := 0
Local nTotICMST  := 0
Local nTotIPI    := 0
Local nTotPIS    := 0
Local nTotCOF    := 0
Local nTotTax    := 0
Local cSitPis    := ""
Local cSitCof    := ""
Local cSitIPI    := ""
Local cClasFis   := ""
Local cCSOSN     := ""
Local nTotDup    := 0
Local aDupAux    := {}
Local aImpAux    := {}

Private nHandle1   := 0
Private cXml       := ""

nHandle1 := FOpen(cDirLay+DIRALER+cFile,64)
FSEEK(nHandle1,0,0)
nTamArq  := FSEEK(nHandle1,0,2)
FSEEK(nHandle1,0,0)   
FREAD(nHandle1,@cXML,nTamArq)//Le o arquivo XML

oFullXML := XmlParser ( cXML,"_",@cError,@cWarning)//Retorna um objeto, que possui uma estrutura XML

//-- Erro na sintaxe do XML
If Empty(oFullXML) .Or. !Empty(cError)
	aAdd(aErros,{cFile,STR0197+cError,STR0198}) //"Erro de sintaxe no arquivo XML: "#"Entre em contato com o emissor do documento e comunique a ocorrência." //"Erro de sintaxe no arquivo XML:"###"Entre em contato com o emissor do documento e comunique a ocorrência."
	lProces := .F.
Else
	oXML    := oFullXML
	oAuxXML := oXML			
	//-- Resgata o no inicial da NF-e
	While !lFound
		oAuxXML := XmlChildEx(oAuxXML,"_NFE")
		If !(lFound := oAuxXML # NIL)
			For nX := 1 To XmlChildCount(oXML)
				oAuxXML  := XmlChildEx(XmlGetchild(oXML,nX),"_NFE")
				lFound := oAuxXML:_InfNfe# Nil
				If lFound
					oXML := oAuxXML
					Exit
				EndIf
			Next nX
		EndIf				
		If lFound
			oXML := oAuxXML
			Exit
		EndIf
	EndDo			

	oAuxXml := XmlChildEx(oXml,"_INFNFE")
	
	cEmit	:= oAuxXml:_EMIT:_CNPJ:TEXT
	cEmit 	:= Transform(cEmit,"@R 99.999.999/9999-99")
	
	If cEmit == oFilial:Get("CNPJ")
		oPessoa := oAuxXml:_DEST
		oEnd := oPessoa:_ENDERDEST
		oDest := oAuxXml:_EMIT
	Else
		oPessoa := oAuxXml:_EMIT
		oEnd := oPessoa:_ENDEREMIT
		oDest := oAuxXml:_DEST
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Emitente				   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
	If XmlChildEx(oPessoa,"_CNPJ") # NIL
		cCGC := oPessoa:_CNPJ:TEXT
	ElseIf XmlChildEx(oPessoa,"_CPF") # NIL
		cCGC := oPessoa:_CPF:TEXT
	EndIf	
	If XmlChildEx(oPessoa,"_IE") # NIL
		cInsc := oPessoa:_IE:TEXT
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Destinatario			   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If XmlChildEx(oDest,"_CNPJ") # NIL
		cCGCDes := oDest:_CNPJ:TEXT
	ElseIf XmlChildEx(oDest,"_CPF") # NIL
		cCGCDes := oDest:_CPF:TEXT
	EndIf
	If XmlChildEx(oDest,"_IE") # NIL
		cInscDes := oDest:_IE:TEXT					
	EndIf
	
EndIf	

If lProces
	//-- Se tag _InfNfe:_Det valida
	//-- Extrai CGC do fornecedor/cliente
	aItens := IIF(ValType(oXML:_InfNfe:_Det) == "O",{oXML:_InfNfe:_Det},oXML:_InfNfe:_Det)			
	If AllTrim(oXML:_InfNfe:_Ide:_finNFe:Text) == "1"
		cTipoNF := "N"
		For nX = 1 To Len(aItens)
			If (Substr(AllTrim(aItens[nX]:_PROD:_CFOP:TEXT), 2) $ cCFOPBEF)
				cTipoNF := "B"
				Exit
			EndIf
		Next
	ElseIf AllTrim(oXML:_InfNfe:_Ide:_finNFe:Text) == "2"
		cTipoNF := "C"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a NF eh compl. de preco ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		aAdd(aErros,{cFile,STR0172,STR0173}) //"Documento complemento de preço icms/ipi não é importado pelo sistema"#""Gere o documento complementeo de preço icms/ipi de forma manual através da rotina documento de entrada." //"Documento complemento de preço icms/ipi não é importado pelo sistema"###"Gere o documento complemento de preço icms/ipi de forma manual através da rotina documento de entrada."
		lProces	:= .F.
	Else
		lProces	:= .F.
	EndIf	

	
	cDoc   := StrZero(Val(AllTrim(oXML:_InfNfe:_Ide:_nNF:Text)),TamSx3("F1_DOC")[1])
	cSerie := PadR(oXML:_InfNfe:_Ide:_Serie:Text,TamSX3("F1_SERIE")[1])
	
	nTamCGC	:= Len(AllTrim(cCgc))
	cCgc  		:= 	IIF(nTamCgc == 11 ,;
					Transform(cCgc,"@R 999.999.999-99"),;
					Transform(cCgc,"@R 99.999.999/9999-99"))

	cCodigo    := BuscaPessoa(oPessoa,oEnd)
	DbSelectArea("SA1")
	SA1->(DbSetOrder(3)) //A1_FILIAL+A1_CGC
	If (cEmit == oFilial:Get("CNPJ") .And. Empty(cCodigo)) .Or. (!EMPTY(SmJustDig(cCgc)) .AND. !(SA1->(DbSeek(xFilial("SA1")+cCgc))))
		lProces := DoError("Fornecedor '"+oPessoa:_xNOME:TEXT+"' não encontrado!", "Selecione ou cadastre o fornecedor", aErros, lJob, lNFeTransp, cFile)
		lProces := .F.
	EndIf	
	cNomeFor   := SA1->A1_NOME
	
	If lProces
		//-- Verifica se este ID ja foi processado	
		If !lNFeTransp
			DbSelectArea("SF1")
			SF1->(DbSetOrder(1))
			lFound := SF1->(DbSeek(xFilial("SF1")+cDoc+cSerie+cCodigo))	
		EndIf
		If lFound
			If lJob .And. !lNFeTransp
				aAdd(aErros,{cFile,STR0177 +SF1->(F1_DOC+"/"+F1_SERIE); //"ID de NF-e já registrado na NF "
				+STR0174 + SF1->F1_PESSOA ,; //" do fornecedor " //" do fornecedor "
				+STR0175}) //"Exclua o documento registrado na ocorrência." //"Exclua o documento registrado na ocorrência."
			Else
				Aviso(STR0176,STR0177 +SF1->(F1_DOC+"/"+F1_SERIE); //"Error"###"ID de NFe ja registrado na NF "
				+ STR0174 +SF1->F1_PESSOA+".",{STR0178},2,STR0179) //" do fornecedor "###"OK"###
				lMensExib := .T.
			EndIf
			lProces	:= .F.
		EndIf
	EndIf

	cDoc     := StrZero(Val(AllTrim(oXML:_InfNfe:_Ide:_nNF:Text)),TamSx3("F1_DOC")[1])
	cSerie   := PadR(oXML:_InfNfe:_Ide:_Serie:Text,TamSX3("F1_SERIE")[1])

	If !lNFeTransp .And. lProces
		If Empty(cCodigo)
			If lJob
				aAdd(aErros,{cFile,IIF(cTipoNF $ "DB", STR0188 +Space(1)+oPessoa:_XNOME:Text, STR0188+Space(1)+oPessoa:_XNOME:Text) +" [" + cCGC +"] "+ IIF(cTipoNF $ "DB",STR0181,STR0182),STR0183}) //"Fonecedor/Cliente"#"inexistente na base."#"Gere cadastro para este fornecedor/cliente." //"Cliente "###"Cliente "###"Gere cadastro para este cliente."###"inexistente na base."###"Gere cadastro para este fornecedor."
			ElseIf !lMensExib
				Aviso(STR0176,If(cTipoNF $ "DB","",STR0184) + STR0185 +Space(1)+Transform(cCGC,STR0186) +STR0187,{STR0178},2,STR0179) //"Error"###"Proveedor "###" de RNPJ/RPF numero "###"@R 99.999.999/9999-99"###" inexistente na base."###"OK"###
				lMensExib := .T.				
			EndIf
			lProces := .F.
		EndIf  
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o tipo do frete ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	Do Case 
		Case AllTrim(oXML:_InfNfe:_Transp:_ModFrete:Text) == "0" //0- Por conta do emitente
			cTipoFrete := "1"
		Case AllTrim(oXML:_InfNfe:_Transp:_ModFrete:Text) == "1" //1- Por conta do destinatário/remetente
			cTipoFrete := "2"
		Case AllTrim(oXML:_InfNfe:_Transp:_ModFrete:Text) == "2" //2- Por conta de terceiros
			cTipoFrete := "2"			
		Case AllTrim(oXML:_InfNfe:_Transp:_ModFrete:Text) == "9" //9- Sem frete
			cTipoFrete := ""
	End Case

	If !lNFeTransp .And. lProces
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Prepara o Array aEspVol para gravar os campos Vol/Esp ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd(aEspVol,{"F1_ESPECIE",0})
		aAdd(aEspVol,{"F1_QTDVOL",""})			
		If ValType(XmlChildEx(oXML:_InfNFe,"_TRANSP")) == "O" 			
			If ValType(XmlChildEx(oXML:_InfNFe:_Transp,"_TRANSPORTA")) == "O"
				If ValType(XmlChildEx(oXML:_InfNFe:_Transp:_Transporta,"_CPF")) == "O"
					cCNPJTran := oXML:_InfNfe:_Transp:_Transporta:_CPF:Text	
				ElseIf ValType(XmlChildEx(oXML:_InfNFe:_Transp:_Transporta,"_CNPJ")) == "O"
					cCNPJTran := oXML:_InfNfe:_Transp:_Transporta:_CNPJ:Text
				EndIf
				nTamCgcTra := Len(AllTrim(cCNPJTran))
				If !Empty(cCNPJTran)
					cCNPJTran  := IIF(nTamCgcTra == 11 ,;
										Transform(cCNPJTran, "@R 999.999.999-99"),;
										Transform(cCNPJTran, "@R 99.999.999/9999-99"))
					
					SA1->(DbSetOrder(3))
					If SA1->(DbSeek(xFilial("SA1")+cCNPJTran))
						cCodTransp := SA1->A1_PESSOA
					ElseIf nTamCgcTra > 0
						aAdd(aErros,{cFile, STR0202 + cCNPJTran + STR0203}) //"Transportadora CNPJ: "#"não encontrada no cadastro de pessoa"   		    		
						lProces := .F.
					EndIf
				EndIf
			EndIf
			If ValType(XmlChildEx(oXML:_InfNFe:_Transp,"_VEICTRANSP")) == "O"
				If ValType(XmlChildEx(oXML:_InfNFe:_Transp:_VeicTransp,"_PLACA")) == "O"
					cPlacaTran := oXML:_InfNFe:_Transp:_VeicTransp:_Placa:Text
				EndIf
			EndIf
			If ValType(XmlChildEx(oXML:_InfNFe:_Transp,"_VOL")) == "O"
				aQtdVol := IIF(ValType(oXML:_InfNfe:_Transp:_Vol) == "O",{oXML:_InfNfe:_Transp:_Vol},oXML:_InfNfe:_Transp:_Vol)
				If ValType(XmlChildEx(aQtdVol[1],"_QVOL")) == "O"
					aEspVol[1][2] := Val(aQtdVol[1]:_QVOL:Text)
				EndIf
				If ValType(XmlChildEx(aQtdVol[1],"_ESP")) == "O"
					aEspVol[2][2] := aQtdVol[1]:_ESP:Text
				EndIf
				If ValType(XmlChildEx(aQtdVol[1],"_PESOL")) == "O"
					nPesoLiq := Val(aQtdVol[1]:_PESOL:Text)
				EndIf
				If ValType(XmlChildEx(aQtdVol[1],"_PESOB")) == "O"
					nPesoBruto := Val(aQtdVol[1]:_PESOB:Text)
				EndIf
				If ValType(XmlChildEx(aQtdVol[1],"_MARCA")) == "O"
					cMarca := Left(aQtdVol[1]:_MARCA:Text, 20)
				EndIf
			EndIf
		EndIf       		
		If 	ValType(XmlChildEx(oXML:_InfNfe,"_INFADIC")) == "O"    
			If 	ValType(XmlChildEx(oXML:_InfNfe:_Infadic,"_INFCPL")) == "O" 
				cMsgNota := oXML:_InfNfe:_Infadic:_InfCpl:TEXT
			EndIf
		EndIf
		If ValType(XmlChildEx (oFullXml, "_NFEPROC" )) == "O" .AND.;//Codigo Ver.NF-e 
				ValType(XmlChildEx (oFullXml:_NFEPROC, "_PROTNFE" )) == "O"
			cCodNfe := oFullXml:_NFEPROC:_PROTNFE:_INFPROT:_NPROT:TEXT
		Else
			If !MsgYesNo(STR0204+cFile+STR0205,STR0206) //"O arquivo XML: "#" não possui Código de Validação da Nota Fiscal Eletrônica, deseja continuar?"#"Código de Validação!" 
				lProces := .F.
			EndIf
		EndIf
		
		If oXML:_InfNfe:_VERSAO:TEXT == "3.10"		
			cDtEmi := StoD(StrTran(AllTrim(LEFT(oXML:_InfNfe:_Ide:_DHEmi:Text, 10)),"-",""))
		Else
			cDtEmi := StoD(StrTran(AllTrim(oXML:_InfNfe:_Ide:_DEmi:Text),"-",""))
		EndIf
		
		If GETMV("MV_FORMXML")
			If MsgYesNo("Deseja transmitir o XML importado?")
				lTranXML := .T.
				cCodigo := FindPessoa(,,,, .T.)
				cNomeFor := POSICIONE("SA1",1,cCodigo,"A1_NOME")
				cDoc := ""
				cSerie := ""
			EndIf
		EndIF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava os Dados do Cabecalho        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙk
		AADD(aCpoSF1,{cCGC																				,; //[1]CGC
						cDoc																				,; //[2]Numero do Documento
						cSerie 																			,; //[3]Serie
						cCodigo																			,; //[4]Fornecedor
						cNomeFor																			,; //[5]Nome do Fornecedor
						IIF(cTipoNF == "N","1","")								 						,; //[6]Tipo da Nota
						cCodTransp																			,; //[7]Codigo da Transportadora
						cTipoFrete																			,; //[8]Tipo de Frete
						nPesoBruto																			,; //[9]Peso Bruto
						nPesoLiq																			,; //[10]Peso Liquido
						"SPED"																				,; //[11]Especie
						cMarca																				,; //[12]Marca
						aEspVol[1][2]																		,; //[13]Qtd.Volume
						cMsgNota																			,; //[14]Mensagem Nota
						cValToChar(aEspVol[2][2])														,; //[15]Especie Vol.
						cDtEmi                                                                 	,; //[16]Data de Emissão
						Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vFrete:TEXT) 								,; //[17]Valor Frete
						Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vSeg:TEXT)									,; //[18]Valor Seguro
						Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vOutro:TEXT)								,; //[19]Valor Despesas
						Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vDesc:TEXT)									,; //[20]Valor Desconto
						Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vProd:TEXT)									,; //[21]Valor Mercadoria
						oEnd:_UF:TEXT																		,; //[22]Estado de emissao da NF						
						IIF(lTranXML,"1","2")															,; //[23]Formulario proprio
						AllTrim(cFile)																	,; //[24]Arquivo importado
						If(cTipoNF <> "N",cTipoNF," ")													,; //[25]Status
						Right(AllTrim(oXML:_InfNfe:_Id:Text),44)										,; //[26]Chave de Acesso da NF
						oXML:_InfNfe:_versao:text														,; //[27]Versão
						IIf(!lJob,cUserName,"")															,; //[28]Usuario na importacao
						dDataBase																			,; //[29]Data importacao do XML
						SubStr(Time(),1,5)																,; //[30]Hora importacao XML
						cCodNfe																			}) //[31]Codigo Ver.NF-e 						
						
		If ValType(XmlChildEx(oXML:_InfNfe,"_COBR")) == "O" .And. ValType(XmlChildEx(oXML:_InfNfe:_cobr,"_DUP")) $ "O|A"
			aDupAux := IIF(ValType(XmlChildEx(oXML:_InfNfe:_cobr,"_DUP")) == "O", {oXML:_InfNfe:_cobr:_dup}, oXML:_InfNfe:_cobr:_dup)
			For nX := 1 To Len(aDupAux)
				nTotDup += Val(aDupAux[nX]:_vDup:TEXT)
			Next nX
		EndIf		
		
		aAdd(aImpAux, {{"NF_VALIPI",	TryGet({|| &(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vIPI:TEXT) }, 0)}		,; //[1]
						{"NF_BASEICM",	TryGet({|| &(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vBC:TEXT) }, 0)}			,; //[2]
						{"NF_VALICM",	TryGet({|| &(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vICMS:TEXT) }, 0)}		,; //[3]
						{"NF_BASESOL",	TryGet({|| &(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vBCST:TEXT) }, 0)}		,; //[4]
						{"NF_VALSOL",	TryGet({|| &(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vST:TEXT) }, 0)}			,; //[5]
						{"NF_VALPIS",	TryGet({|| &(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vPIS:TEXT) }, 0)}		,; //[6]
						{"NF_VALCOF",	TryGet({|| &(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vCOFINS:TEXT) }), 0}		,; //[7]
						{"NF_FRETE",	TryGet({|| &(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vFrete:TEXT) }, 0)}		,; //[8]
						{"NF_SEGURO",	TryGet({|| &(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vSeg:TEXT) }, 0)}		,; //[9]
						{"NF_DESPESA",	TryGet({|| &(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vOutro:TEXT) }, 0)}		,; //[10]
						{"NF_DESCONTO",	TryGet({|| &(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vDesc:TEXT) }, 0)}		,; //[11]
						{"NF_TOTTAX",	TryGet({|| &(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vTotTrib:TEXT) }, 0)}	,; //[12]
						{"NF_VALMERC",	TryGet({|| &(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vProd:TEXT) }, 0)}		,; //[13]
						{"NF_BASEDUP",	nTotDup}															,; //[14]						
						{"NF_TOTAL",	TryGet({|| &(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vNF:TEXT) }, 0)}			}) //[15]
		
	EndIf
	If lProces 
		SA5->(DbSetOrder(1))
		For nX := 1 To Len(aItens)
			
			If ValType(XmlChildEx(aItens[nX]:_Prod, "_NFCI")) <> "U" 
				cCodFCI := Upper(aItens[nX]:_Prod:_nFCI:Text)
			EndIf

			If Empty(cProdForn)
				cProdForn := Upper(AllTrim(aItens[nX]:_Prod:_cProd:Text))
				lProdFor := .F.				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica o código do produto está cadastrado no SA5				 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SA5->(DbSeek(xFilial("SA5")+cCodigo))				
				While SA5->(!EOF()) .AND. SA5->(A5_FILIAL+A5_FORNECE) == xFilial("SA5")+cCodigo
					If Alltrim(SA5->A5_CODPRF) == Upper(AllTrim(aItens[nX]:_Prod:_cProd:Text))
						cProduto := SA5->A5_PRODUTO
						lProdFor := .T.
						Exit
					Else
						
					EndIf
					SA5->(DbSkip())
				EndDo

				//Pedido do Cliente
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_XPED")) == "O"
					cPedido := AllTrim(aItens[nX]:_Prod:_xPed:Text)
				EndIf
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_NITEMPED")) == "O"
					nItemPed:= AllTrim(aItens[nX]:_Prod:_nItemPed:Text)
				EndIf

				If !lProdFor
					If !Empty(cNewProd := SmNextSeq("MV_CODPROD", "SB1"))
						aDados := {}
						aAdd(aDados,{"B1_CODPROD", cNewProd})
						aAdd(aDados,{"B1_DESCRI", aItens[nX]:_Prod:_xProd:Text})
						aAdd(aDados,{"B1_CODUM", aItens[nX]:_Prod:_uCom:Text})
						If ValType(XmlChildEx(aItens[nX]:_Prod, "_NCM")) <> "U" 
							aAdd(aDados,{"B1_NCM", aItens[nX]:_Prod:_NCM:Text})
						EndIf
						If ValType(XmlChildEx(aItens[nX]:_Prod, "_EXTIPI")) <> "U" 
							aAdd(aDados,{"B1_EX_NCM", aItens[nX]:_Prod:_EXTIPI:Text})
						EndIf
						aAdd(aDados,{"B1_CODPRF", cProdForn})
						aAdd(aDados,{"B1_LOCAL", GetMV("MV_LOCALXML")})
						aAdd(aDados,{"B1_TE", GetMV("MV_TESXML")})

						If ValType(XmlChildEx(aItens[nX]:_Prod, "_COMB")) <> "U"  .And. ValType(XmlChildEx(aItens[nX]:_Prod:_comb, "_CPRODANP")) <> "U" 
							aAdd(aDados,{"B1_CODSIMP",aItens[nX]:_Prod:_comb:_cProdANP:Text})
						EndIf

						oImposto := GetTAGICMS(aItens[nX])
						If ValType(XmlChildEx(oImposto, "_ORIG")) <> "U"
							cOrigem := AllTrim(oImposto:_Orig:Text)
							If cOrigem == "1" // Estrangeira - Importação direta, exceto a indicada no código 6;
								cOrigem := "2" // Estrangeira - Adquirida no mercado interno, exceto a indicada no código 7;
							ElseIf cOrigem == "6" // Estrangeira - Importação direta, sem similar nacional, constante em lista da CAMEX e gás natural;
								cOrigem := "7" // Estrangeira - Adquirida no mercado interno, sem similar nacional, constante em lista da CAMEX e gás natural.
							EndIf
							aAdd(aDados,{"B1_ORIGEM",cOrigem})
						EndIf

						If !Empty(cCodFCI)
							aAdd(aDados,{"B1_FCICOD",cCodFCI})
						EndIf
												
						cProduto := TrataItem(cProdForn,cCodigo,aDados,cFile,aErros)
						oImposto := Nil
					Else //Se o produto não existe ou não possui vinculo com o fornecedor e o parâmetro MV_CODPROD estiver em branco
						DbSelectArea("SB1")
						SB1->(DbSetOrder(8)) //B1_FILIAL+B1_CODPRF
						If !(SB1->(SmSeek(xFilial("SB1") + aItens[nX]:_Prod:_cProd:Text))) //Se o cód.Referencia do XML não estiver vinculado a nenhum produto
							SmHelp(2,"Produto","Produto "+ aItens[nX]:_Prod:_xProd:Text +" [Cód.Referencia: "+aItens[nX]:_Prod:_cProd:Text +"] não está cadastrado.", "Cadastre este produto com o seu código de referência e tente importar o XML novamente.")
						Else
							SmHelp(2,"Produto X Fornecedor","Fornecedor "+oPessoa:_XNOME:Text +" [" +cCGC+"] não possui cadastro 'Produto X Fornecedor' com o produto "+ aItens[nX]:_Prod:_xProd:Text +" [Cód.Referencia: "+ aItens[nX]:_Prod:_cProd:Text +"].","Faça este cadastro e tente importar o XML novamente.")
						EndIf
						lProces := .F.
					EndIf

					If Empty(cProduto) .And. lProces
						If lJob .And. !lNFeTransp
								aAdd(aErros,{cFile,IIF(cTipoNF $ "DB",STR0188,STR0188) +Space(1)+ oPessoa:_XNOME:Text +" [" +cCGC+"]"; //"Fornecedor " //"Cliente "###"Fornecedor"
													+IIF(cTipoNF $ "DB",STR0189,STR0189); //" sem cadastro de Produto X Fornecedor" //" sem cadastro de Produto X Fornecedor"###" sem cadastro de Produto X Fornecedor"
													+STR0190 +AllTrim(aItens[nX]:_Prod:_cProd:Text) +".",STR0191}) //" para o código "#"Gere cadastro para esta relação." //" para o código "###"Gere cadastro para esta relação."
						ElseIf lNFeTransp
							cMotivo  := STR0192//--"Cadastro Produto x Cliente" //"Cadastro Produto x Cliente"
							nNumDet	+= 1
							cDetalhe += Str(nNumDet,1)+"º " + STR0193 + STR0188 + " " + oPessoa:_XNOME:Text + STR0194 + STR0188 + STR0190 + AllTrim(aItens[nX]:_Prod:_cProd:Text)+ cPulaLinha //--"Erro: "#//--"Cliente "#//--" sem cadastro de Produto X"#//--"Cliente"#//--"para o código "  //"Erro: "###"Cliente "###" sem cadastro de Produto X "###"Cliente "###" para o código "
							aAdd(aErros,{cFile,cDetalhe,STR0026}) //"Verifique as informações da Nf-e." //"Verifique as informações da Nf-e."					
						EndIf
						lProces := .F.
					EndIf
				EndIf				
			EndIf

			nQuant		:= Val(aItens[nX]:_Prod:_qCom:Text)

			If !lNFeTransp .And. lProces
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe a Tag para os valores de frete/seguro/despesa³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nFretItem  := 0
				nDespItem  := 0
				nSegItem   := 0    
				nDescItem  := 0

				If ValType(XmlChildEx(aItens[nX]:_Prod,"_VFRETE")) == "O"
					nFretItem := Val(aItens[nX]:_Prod:_vFrete:Text)
				EndIf
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_VOUTRO")) == "O"
					nDespItem := Val(aItens[nX]:_Prod:_vOutro:Text)
				EndIf
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_VSEG")) == "O"
					nSegItem := Val(aItens[nX]:_Prod:_vSeg:Text)
				EndIf
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_VDESC")) == "O"
					nDescItem := Val(aItens[nX]:_Prod:_vDesc:Text)
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe a Tag lote		   								 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				cLote    := Space(TamSX3("D1_LOTE")[1])
				dDtFabri := CToD("")
				dDtValid := CToD("")
				If ValType(XmlChildEx(aItens[nX]:_PROD,"_MED")) == "O"
					cLote		:= PADR(Right(aItens[nX]:_PROD:_MED:_NLOTE:TEXT, TamSX3("D1_LOTE")[1]), TamSX3("D1_LOTE")[1])
					dDtFabri	:= aItens[nX]:_PROD:_MED:_DFAB:TEXT
					dDtValid	:= aItens[nX]:_PROD:_MED:_DVAL:TEXT
					
					//Converte a data do XML para o padrão	do sistema									
					For nY := 1 To 2
						nPosFab		:= At("-",dDtFabri)
						nPosVld		:= At("-",dDtValid)
						
						dDtFabri		:= Stuff(dDtFabri,nPosFab,1, "")
						dDtValid      := Stuff(dDtValid,nPosVld,1, "")
					Next nY
					dDtFabri := StoD(dDtFabri)
					dDtValid := StoD(dDtValid)
				EndIf
				
				SB1->(DbSetOrder(1))
				If SB1->( DbSeek(xFilial("SB1")+cProduto) )
					If !Empty(SB1->B1_CODCATE)
						cCatFin := SB1->B1_CODCATE
					EndIf
					
					cCodUM := SB1->B1_CODUM
					If SB1->B1_CONV > 0
						cSegUni := SB1->B1_SEGUM
						// Caso a unidade de medida do documento de entrada esteja igual a segunda unidade de medida do cadastro do produto
						// Deverá realizar a conversão inversa da quantidade					
						If AllTrim(Upper(aItens[nX]:_PROD:_UCOM:TEXT)) ==  AllTrim(Upper(SB1->B1_SEGUM))
							nQtdSegUni := nQuant
							If AllTrim(Upper(SB1->B1_TIPCONV)) == "M"
								nQuant := Round(nQtdSegUni/SB1->B1_CONV,5)
							Else
								nQuant := Round(nQtdSegUni*SB1->B1_CONV,5)
							EndIf
							
						Else
						// Caso a unidade de medida do documento de entrada esteja igual ou diferente do unidade do cadastro do produto
						// Manterá o valor da quantidade que veio do documento de entrada e converte o valor da segunda unidade de medidia de acordo 
						// com a conversao no cadastro do produto
							If AllTrim(Upper(SB1->B1_TIPCONV)) == "M"
								nQtdSegUni := Round(nQuant*SB1->B1_CONV,5)
							Else
								nQtdSegUni := Round(nQuant/SB1->B1_CONV,5)
							EndIf
						EndIf
						
					Else
						cSegUni := ""
						nQtdSegUni := 0
					EndIf

				EndIf
				
				nPrecUni := Round(Val(aItens[nX]:_PROD:_VPROD:TEXT) / nQuant, 5)

				//ICMS				
				If ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMS00")) == "O"
					cClasFis := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMS00:_CST:TEXT }, "")
					nBsICMS  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS00:_vBC:TEXT) }, 0)
					nPerICMS := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS00:_pICMS:TEXT) }, 0)
					nValICMS := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS00:_vICMS:TEXT) }, 0)
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMS10")) == "O"
					cClasFis := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMS10:_CST:TEXT }, "")
					nBsICMS  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS10:_vBC:TEXT) }, 0)
					nPerICMS := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS10:_pICMS:TEXT) }, 0)
					nValICMS := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS10:_vICMS:TEXT) }, 0)
					nBsICMSST  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS10:_vBCST:TEXT) }, 0)
					nPerICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS10:_pICMSST:TEXT) }, 0)
					nValICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS10:_vICMSST:TEXT) }, 0)
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMS20")) == "O"
					cClasFis := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMS20:_CST:TEXT }, "")
					nBsICMS  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS20:_vBC:TEXT) }, 0)
					nPerICMS := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS20:_pICMS:TEXT) }, 0)
					nValICMS := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS20:_vICMS:TEXT) }, 0)
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMS30")) == "O"
					cClasFis := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMS30:_CST:TEXT }, "")
					nBsICMSST  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS30:_vBCST:TEXT) }, 0)
					nPerICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS30:_pICMSST:TEXT) }, 0)
					nValICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS30:_vICMSST:TEXT) }, 0)
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMS40")) == "O"
					cClasFis := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMS40:_CST:TEXT }, "")
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMS51")) == "O"
					cClasFis := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMS51:_CST:TEXT }, "")
					nBsICMS  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS51:_vBC:TEXT) }, 0)
					nPerICMS := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS51:_pICMS:TEXT) }, 0)
					nValICMS := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS51:_vICMSOp:TEXT) }, 0)
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMS60")) == "O"
					cClasFis := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMS60:_CST:TEXT }, "")
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMS70")) == "O"
					cClasFis := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMS70:_CST:TEXT }, "")
					nBsICMS  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS70:_vBC:TEXT) }, 0)
					nPerICMS := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS70:_pICMS:TEXT) }, 0)
					nValICMS := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS70:_vICMS:TEXT) }, 0)
					nBsICMSST  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS70:_vBCST:TEXT) }, 0)
					nPerICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS70:_pICMSST:TEXT) }, 0)
					nValICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS70:_vICMSST:TEXT) }, 0)
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMS90")) == "O"
					cClasFis := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMS90:_CST:TEXT }, "")
					nBsICMS  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS90:_vBC:TEXT) }, 0)
					nPerICMS := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS90:_pICMS:TEXT) }, 0)
					nValICMS := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS90:_vICMS:TEXT) }, 0)
					nBsICMSST  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS90:_vBCST:TEXT) }, 0)
					nPerICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS90:_pICMSST:TEXT) }, 0)
					nValICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMS90:_vICMSST:TEXT) }, 0)
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMSST")) == "O"
					cClasFis := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMSST:_CST:TEXT }, "")
					nBsICMSST  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSST:_vBCSTRet:TEXT) }, 0)
					nValICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSST:_vICMSSTRet:TEXT) }, 0)
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMSSN101")) == "O"
					cCSOSN   := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN101:_CSOSN:TEXT }, "")
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMSSN102")) == "O"
					cCSOSN   := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN102:_CSOSN:TEXT }, "")
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMSSN201")) == "O"
					cCSOSN   := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN201:_CSOSN:TEXT }, "")
					nBsICMSST  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN201:_vBCST:TEXT) }, 0)
					nPerICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN201:_pICMSST:TEXT) }, 0)
					nValICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN201:_vICMSST:TEXT) }, 0)
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMSSN202")) == "O"
					cCSOSN   := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN202:_CSOSN:TEXT }, "")
					nBsICMSST  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN202:_vBCST:TEXT) }, 0)
					nPerICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN202:_pICMSST:TEXT) }, 0)
					nValICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN202:_vICMSST:TEXT) }, 0)
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMSSN500")) == "O"
					cCSOSN   := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN500:_CSOSN:TEXT }, "")
					nBsICMSST  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN500:_vBCSTRet:TEXT) }, 0)
					nValICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN500:_vICMSSTRet:TEXT) }, 0)
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMSSN900")) == "O"
					cCSOSN   := TryGet({|| aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN900:_CSOSN:TEXT }, "")
					nBsICMS  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN900:_vBC:TEXT) }, 0)
					nPerICMS := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN900:_pICMS:TEXT) }, 0)
					nValICMS := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN900:_vICMS:TEXT) }, 0)
					nBsICMSST  := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN900:_vBCST:TEXT) }, 0)
					nPerICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN900:_pICMSST:TEXT) }, 0)
					nValICMSST := TryGet({|| &(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN900:_vICMSST:TEXT) }, 0)
				EndIf
				
				//IPI
				If ValType(XmlChildEx(aItens[nX]:_IMPOSTO,"_IPI")) == "O" .And. ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_IPI, "_IPITRIB")) == "O"
					nBsIPI  := TryGet({|| &(aItens[nX]:_IMPOSTO:_IPI:_IPITRIB:_vBC:TEXT) }, 0)
					nPerIPI := TryGet({|| &(aItens[nX]:_IMPOSTO:_IPI:_IPITRIB:_pIPI:TEXT) }, 0)
					nValIPI := TryGet({|| &(aItens[nX]:_IMPOSTO:_IPI:_IPITRIB:_vIPI:TEXT) }, 0)
					cSitIPI := TryGet({|| aItens[nX]:_IMPOSTO:_IPI:_IPITRIB:_CST:TEXT }, "")
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO,"_IPI")) == "O" .And. ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_IPI, "_IPINT")) == "O"
					cSitIPI := TryGet({|| aItens[nX]:_IMPOSTO:_IPI:_IPINT:_CST:TEXT }, "")
				EndIf
				
				//PIS
				If ValType(XmlChildEx(aItens[nX]:_IMPOSTO,"_PIS")) == "O" .And. ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_PIS, "_PISALIQ")) == "O"
					cSitPis := TryGet({|| aItens[nX]:_IMPOSTO:_PIS:_PISAliq:_CST:TEXT }, "")
					nBsPIS  := TryGet({|| &(aItens[nX]:_IMPOSTO:_PIS:_PISAliq:_vBC:TEXT) }, "")
					nPerPis := TryGet({|| &(aItens[nX]:_IMPOSTO:_PIS:_PISAliq:_pPIS:TEXT) }, "")
					nValPIS := TryGet({|| &(aItens[nX]:_IMPOSTO:_PIS:_PISAliq:_vPIS:TEXT) }, "")
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO,"_PIS")) == "O" .And. ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_PIS, "_PISQTDE")) == "O"
					cSitPis := TryGet({|| aItens[nX]:_IMPOSTO:_PIS:_PISQtde:_CST:TEXT }, "")
					nValPIS := TryGet({|| &(aItens[nX]:_IMPOSTO:_PIS:_PISQtde:_vPIS:TEXT) }, "")
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO,"_PIS")) == "O" .And. ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_PIS, "_PISNT")) == "O"
					cSitPis := TryGet({|| aItens[nX]:_IMPOSTO:_PIS:_PISNT:_CST:TEXT }, "")
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO,"_PIS")) == "O" .And. ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_PIS, "_PISOUTR")) == "O"
					cSitPis := TryGet({|| aItens[nX]:_IMPOSTO:_PIS:_PISOutr:_CST:TEXT }, "")
					nBsPIS  := TryGet({|| &(aItens[nX]:_IMPOSTO:_PIS:_PISOutr:_vBC:TEXT) }, "")
					nPerPis := TryGet({|| &(aItens[nX]:_IMPOSTO:_PIS:_PISOutr:_pPIS:TEXT) }, "")
					nValPIS := TryGet({|| &(aItens[nX]:_IMPOSTO:_PIS:_PISOutr:_vPIS:TEXT) }, "")
				EndIf
				
				//COFINS
				If ValType(XmlChildEx(aItens[nX]:_IMPOSTO,"_COFINS")) == "O" .And. ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_COFINS, "_COFINSALIQ")) == "O"
					cSitCof := TryGet({|| aItens[nX]:_IMPOSTO:_COFINS:_COFINSAliq:_CST:TEXT }, "")
					nBsCof  := TryGet({|| &(aItens[nX]:_IMPOSTO:_COFINS:_COFINSAliq:_vBC:TEXT) }, "")
					nPerCof := TryGet({|| &(aItens[nX]:_IMPOSTO:_COFINS:_COFINSAliq:_pCOFINS:TEXT) }, "")
					nValCof := TryGet({|| &(aItens[nX]:_IMPOSTO:_COFINS:_COFINSAliq:_vCOFINS:TEXT) }, "")
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO,"_COFINS")) == "O" .And. ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_COFINS, "_COFINSQTDE")) == "O"
					cSitCof := TryGet({|| aItens[nX]:_IMPOSTO:_COFINS:_COFINSQtde:_CST:TEXT }, "")
					nValCof := TryGet({|| &(aItens[nX]:_IMPOSTO:_COFINS:_COFINSQtde:_vCOFINS:TEXT) }, "")
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO,"_COFINS")) == "O" .And. ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_COFINS, "_COFINSNT")) == "O"
					cSitCof := TryGet({|| aItens[nX]:_IMPOSTO:_COFINS:_COFINSNT:_CST:TEXT }, "")
				ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO,"_COFINS")) == "O" .And. ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_COFINS, "_COFINSOUTR")) == "O"
					cSitCof := TryGet({|| aItens[nX]:_IMPOSTO:_COFINS:_COFINSOutr:_CST:TEXT }, "")
					nBsCof  := TryGet({|| &(aItens[nX]:_IMPOSTO:_COFINS:_COFINSOutr:_vBC:TEXT) }, "")
					nPerCof := TryGet({|| &(aItens[nX]:_IMPOSTO:_COFINS:_COFINSOutr:_pCOFINS:TEXT) }, "")
					nValCof := TryGet({|| &(aItens[nX]:_IMPOSTO:_COFINS:_COFINSOutr:_vCOFINS:TEXT) }, "")
				EndIf
				
				//----------------------------------------------------------------
				// Importa dados de DI
				//----------------------------------------------------------------
				aDI := nil
				If !IsNull(XmlChildEx(aItens[nX]:_PROD, "_DI"))
					aDI := { ;
							{ "NDI", aItens[nX]:_PROD:_DI:_nDI:TEXT } ;
						,	{ "DTEMI", STOD(JustChars(aItens[nX]:_PROD:_DI:_dDI:TEXT, "0123456789")) } ;
						,	{ "LOCEMB", aItens[nX]:_PROD:_DI:_xLocDesemb:TEXT } ;
						,	{ "UFDESEM", aItens[nX]:_PROD:_DI:_UFDesemb:TEXT } ;
						,	{ "DTDESEM", STOD(JustChars(aItens[nX]:_PROD:_DI:_dDesemb:TEXT, "0123456789")) } ;
						,	{ "NADIC", TryGet({|| &(aItens[nX]:_PROD:_DI:_adi:_nAdicao:TEXT) }, 0) } ;
						,	{ "VDESADU", TryGet({|| &(aItens[nX]:_IMPOSTO:_II:_vDespAdu:TEXT) }, 0) } ;
						,	{ "IOF", TryGet({|| &(aItens[nX]:_IMPOSTO:_II:_VIOF:TEXT) }, 0) } ;
						,	{ "BC", TryGet({|| &(aItens[nX]:_IMPOSTO:_II:_vBC:TEXT) }, 0) } ;
						,	{ "VII", TryGet({|| &(aItens[nX]:_IMPOSTO:_II:_vII:TEXT) }, 0) } ;
					}
				EndIf
				

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³  DADOS DO PRODUTO      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                     
				aAdd(aCpoSD1,{xFilial("SC7")												,; //[1]Filial
								cCGC														,; //[2]CGC
								aItens[nX]:_PROD:_CPROD:TEXT								,; //[3]Código do produto do Fornecedor
								aItens[nX]:_PROD:_XPROD:TEXT								,; //[4]Descrição do produto do Fornecedor
								PadL(aItens[nX]:_nItem:Text,TamSX3("D1_ITEM")[1],"0")		,; //[5]Item
								cProduto													,; //[6]Produto
								cCodUM 														,; //[7]Unidade de Medida
								nQuant														,; //[8]Qtde
								nPrecUni													,; //[9]Vlor Unitário
								aItens[nX]:_PROD:_CFOP:TEXT									,; //[10]CFOP
								cCodigo														,; //[11]Forncedor
								cDoc														,; //[12]Documento
								cSerie														,; //[13]Serie
								nFretItem													,; //[14]Valor Frete
								nDespItem							   						,; //[15]Valor Despesa
								nSegItem													,; //[16]Valor Seguro
								nDescItem													,; //[17]Valor Desconto
								Round(nQuant * nPrecUni, 2)									,; //[18]Vlor Total		
								cPedido														,; //[19]Pedido do Cliente
								cLote														,; //[20]Lote
								dDtFabri													,; //[21]Data de Fabricacao
								dDtValid													,; //[22]Data de Validade
								nItemPed													,; //[23]Item do Pedido
								""       													,; //[24]TES
								""															,; //[25]CFOP ENTRADA
								cCatFin														,; //[26]Categoria
								cSegUni                                                     ,;// [27] Segunda Unidade de Medida
								nQtdSegUni													,;// [28] Segunda Quantidade do item
								cCodFCI                                   					; // [29] Codigo FCI
							,	aDI															;
								})
								
				aAdd(aImpostos, {{"IT_ALIQIPI",	nPerIPI}	,; //[1]
								{"IT_ALIQICM",	nPerICMS}	,; //[2]
								{"IT_BASEIPI",	nBsIPI}		,; //[3]
								{"IT_BASEICM",	nBsICMS}	,; //[4]
								{"IT_ALIQSOL",	nPerICMSST}	,; //[5]
								{"IT_VALSOL",	nValICMSST}	,; //[6]
								{"IT_BASESOL",	nBsICMSST}	,; //[7]
								{"IT_BASEISS",	nBsISS}		,; //[8]
								{"IT_ALIQISS",	nPerISS}	,; //[9]
								{"IT_VALISS",	nValISS}	,; //[10]
								{"IT_ALIQINS",	nPerINSS}	,; //[11]
								{"IT_VALINS",	nValINSS}	,; //[12]
								{"IT_ALIQIRR",	nPerIRR}	,; //[13]
								{"IT_VALIRR",	nValIRRF}	,; //[14]
								{"IT_ALIQCSL",	nPerCSLL}	,; //[15]
								{"IT_VALCSL",	nValCSLL}	,; //[16]
								{"IT_BASECSL",	nBsCSLL}	,; //[17]
								{"IT_VALIPI",	nValIPI}	,; //[18]
								{"IT_VALICM",	nValICMS}	,; //[19]
								{"IT_VALPIS",	nValPIS}	,; //[20]
								{"IT_BASEPIS",	nBsPIS}		,; //[21]
								{"IT_ALIQPIS",	nPerPis}	,; //[22]
								{"IT_VALCOF",	nValCof}	,; //[23]
								{"IT_BASECOF",	nBsCof}		,; //[24]
								{"IT_ALIQCOF",	nPerCof}	,; //[25]
								{"IT_VALICSN",	nValICSN}	,; //[26]
								{"IT_ICMSDIF",	nValICMDif}	,; //[27]
								{"IT_DESCONTO",	nDescItem}	,; //[28]
								{"IT_DESPESA",	nDespItem}	,; //[29]
								{"IT_FRETE",	nFretItem}	,; //[30]
								{"IT_SEGURO",	nSegItem}	}) //[31]
				
				aAdd(aSituacao, {{"D1_CSTPIS",	cSitPis}	,; //[1]
								{"D1_CSTCOF",	cSitCof}	,; //[2]
								{"D1_CSTIPI",	cSitIPI}	,; //[3]
								{"D1_CSOSN",	cCSOSN}		,; //[4]
								{"D1_CLASFIS",	cClasFis}	}) //[5]
								
				cProdForn := ""
				cProduto  := ""
				cCatFin   := ""
				
				nPerPis    := 0
				nPerCof    := 0
				nPerIPI    := 0
				nBsCof     := 0
				nBsCSLL    := 0
				nBsICMS    := 0
				nBsICMSST  := 0
				nBsIPI     := 0
				nBsPIS     := 0
				nPerCSLL   := 0
				nPerICMS   := 0
				nPerICMSST := 0
				nPerINSS   := 0
				nPerIRR    := 0
				nPerISS    := 0
				nValCof    := 0
				nValCSLL   := 0
				nValICMS   := 0
				nValICMDif := 0
				nValICSN   := 0
				nValINSS   := 0
				nValIPI    := 0
				nValIRRF   := 0
				nValISS    := 0
				nValPIS    := 0
				nBsISS     := 0
				nValICMSST := 0
				nPRedICM   := 0
				cPedido    := ""
				cLote      := ""
				dDtFabri   := StoD("")
				dDtValid   := StoD("")
				cItemPed   := ""
				cCatFin    := ""
				cCodFCI    := ""
				cSitPis    := ""
				cSitCof    := ""
				cSitIPI    := ""
				cClasFis   := ""
				cCSOSN     := ""
			EndIf
		Next nX
		//Colocar dados do cabeçalho no final do array
		aAdd(aImpostos, aImpAux[1])
    EndIf

    If lProces	    	    
	    //Verifica o vinculo com o pedido de compra
		lPedido := PedidoNfe(@aCpoSF1,@aCpoSD1,aErros,cFile)
		lProces := lPedido
		If	lPedido    
			lProces := M2M040Dlg("SF1", 0, 3, aCpoSF1, aCpoSD1, .T., aImpostos, aSituacao)
		EndIf
    EndIf

    If lDelFile .Or. !Empty(aErros)
    	For nX := 1 To LEN(aErros)
    		If !EMPTY(aErros[nX][2])
    			Aviso(STR0176,aErros[nX][2],{"OK"},2,"ProcXml")
    			Exit
    		EndIf
    	Next
    EndIf
EndIf

aErros     := {}//Limpa o array. 

//-- Copia o arquivo para pasta dos processados
FClose(nHandle1)
If lProces .And. !SmIsHtml()
	MoveFile(cDirLay+DIRALER+cFile, cDirLay+DIRALER+DIRLIDO+cFile)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PedidoNfe  ºAutor  ³David Moraes       º Data ³  31/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Procura possiveis pedidos de compra relacionados a NFº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PedidoNfe(aCpoSF1,aCpoSD1,aErros,cFile)
Local nX         := 0
Local lRet       := .T.
Local lPedido    := .T.
Local lCond      := .T.
Local lTes       := .F.
Local cProduto   := ""
Local cCod       := ""
Local cFornece   := ""
Local cChave     := ""

For nX := 1 To Len(aCpoSD1)
	If !Empty(aCpoSD1[nX][19]) // Pedido do Cliente

		cChave := aCpoSD1[nX][23] // Item do Pedido
		If Empty(cChave)
			cChave := aCpoSD1[nX][06]//Produto
			SC8->(DbSetOrder(5))//C8_FILIAL+C8_NUMPED+C8_CODPROD+C8_PESSOA
		Else
			SC8->(DbSetOrder(1))//C8_FILIAL+C8_NUMPED+C8_ITEM			
		EndIf
		If SC8->(DbSeek(xFilial("SC8")+aCpoSD1[nX][19]+cChave))	
			cCod := POSICIONE("SA1",3,aCpoSD1[nX][2],"A1_PESSOA")			
			SC7->(DbSetOrder(3))//C7_FILIAL+C7_PESSOA+C7_NUMPED
			If SC7->(DbSeek(xFilial("SC7")+cCod+SC8->C8_NUMPED))
				If SC7->C7_STATUS == "4"
					DbSelectArea("SC7")			
					DbSkip()
					Loop
				EndIf

				If SC8->C8_CODPROD == aCpoSD1[nX][6]
					//Verifica se os itens foram atendidos
					If  (SC8->C8_QUANT - SC8->C8_QUJE) >= aCpoSD1[ nX,8 ]
						lPedido         := .F.
						
						aCpoSD1[nX][01] := SC8->C8_FILIAL
						aCpoSD1[nX][23] := SC8->C8_ITEM
						aCpoSD1[nX][24] := SC8->C8_TES
						aCpoSD1[nX][25] := SC8->C8_CFOP
						aCpoSD1[nX][26] := SC8->C8_CODCAT
						
						cCondicao       := SC7->C7_COND
					Else
						lTes := .T.
						aCpoSD1[nX][19] := ""
						aCpoSD1[nX][23] := ""
					EndIf
				Else
					aCpoSD1[nX][19] := ""
					aCpoSD1[nX][23] := ""			
					lTes := .T.									
				EndIf
			Else
				lTes := .T.						
			EndIf
		Else
			lTes := .T.
		EndIf
	Else
		lTes := .T.		
	EndIf
	If lTes
		SB1->(Dbsetorder(1))
		If Alltrim(aCpoSD1[nX][6]) != aCpoSD1[nX][3] .And. Empty(aCpoSD1[nX][6])
			aCpoSD1[nX][6] := aCpoSD1[nX][3] + SPACE(15 - Len(aCpoSD1[nX][3]))
		EndIf	
		SB1->(DbSeek(xFilial("SB1")+aCpoSD1[nX][6]))
		If Empty(SB1->B1_TE)
			lRet     := .F.			
			cProduto := aCpoSD1[nX][6]
			Exit							
		Else
			cCondicao  := POSICIONE("SA1",1, aCpoSD1[nX][11],"A1_COND")
			If Empty(cCondicao)
				lCond      := .F.
				cFornece   := aCpoSD1[nX][2]+" ("+Alltrim(SA1->A1_NOME)+")"
				cProduto   := aCpoSD1[nX][6]
				Exit
			EndIf
			aCpoSD1[nX][24] := SB1->B1_TE
			aCpoSD1[nX][25] := POSICIONE("SF4",1,aCpoSD1[nX][24],"F4_CF")
		EndIf
	EndIf
Next nX

If !lRet
	aAdd(aErros,{cFile,IIF(cTipoNF $ "DB",STR0201,STR0201); //"Produto não possui TES cadastrada")
   		    		+STR0190 +cProduto}) //" para o código "#"Gere cadastro para esta relação." //" para o código "###"Gere cadastro para esta relação."
   	lRet := .F.
EndIf

If !lCond
	aAdd(aErros,{cFile,IIF(cTipoNF $ "DB",STR0214+cFornece+STR0215,STR0214+cFornece+STR0215)})//"Fornecedor CNPJ: "#" não possui condição de pagamento cadastrada!"		
   	lRet := .F.
EndIf

If lPedido .And. lRet .And. lCond
	VldPedido(aCpoSD1,aCpoSF1)
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidObs  ºAutor  ³David Moraes       º Data ³  17/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retira os espaços em branco da observação.                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidObs(cMenNota)
Local nX      := 0
Local cReturn := ""
Local aMenRet := {}

aMenRet := QuebraTexto(cMenNota,40,Space(1))

For nX := 1 To Len(aMenRet)
	cReturn +=	aMenRet[nX]+Space(2)
Next nX 

Return cReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldPedido  ºAutor  ³David Moraes       º Data ³  18/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se existe pedido para os itens                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldPedido(aCpoSD1, aCpoSF1)
Local nX         := 0
Local nItem      := Len(aCpoSD1)
Local cCod       := ""
Local cFilter    := ""
Local lRet       := .F.
Local aCondicao  := {}

cCod := POSICIONE("SA1",3,aCpoSF1[1][1],"A1_PESSOA")   

//Filtra os pedidos com a mesma filial, filial de entrega, fornecedor e nao apresenta os pedidos bloqueados
DbSelectarea("SC7")
DbSetOrder(3) //C7_FILIAL+C7_PESSOA+C7_NUMPED
cFilter := " C7_FILIAL == '" + xFilial("SC7") + "' .And. "
cFilter += " C7_PESSOA == '" + cCod + "' .And. "
cFilter += " C7_FILENT == '" + cFilAnt + "' .And. "
cFilter += " C7_STATUS != '" + "4" + "'"

ApplyFilter(cFilter)

While !Eof()
	
	DbSelectArea("SC8")
	DbSetOrder(1)	      
	DbSeek(SC7->(C7_FILIAL+C7_NUMPED))
	
	While SC8->(!Eof() .And. C8_FILIAL == SC7->C7_FILIAL .And. C8_NUMPED == SC7->C7_NUMPED)//Filtra os itens do pedido
		//Verifica se todos os itens tenham sido atendidos, se o pedido
		//estiver completamente atendido este nao e adicionado ao aArray
		If(SC8->(C8_QUANT > C8_QUJE))
			For nX := 1 To Len(aCpoSD1)
				If	Empty(aCpoSD1[nX][19]) .And.;
					(aCpoSD1[ nX,6 ] == C8_CODPROD) .And.;
					(aCpoSD1[ nX,9 ] == C8_PRCUNI)  .And.;
					(aCpoSD1[ nX,8 ] == C8_QUANT)
					//
					//Para checar se todas as condições de pagamento são iguais basta saber que no mínimo duas são diferentes
					If Len(aCondicao) <= 1 .And. aScan(aCondicao, SC7->C7_COND) == 0
						aAdd(aCondicao, SC7->C7_COND)
					EndIf
					aCpoSD1[nX][19] := C8_NUMPED
					aCpoSD1[nX][23] := C8_ITEM
					aCpoSD1[nX][24] := C8_TES
					aCpoSD1[nX][25] := C8_CFOP
					aCpoSD1[nX][26] := C8_CODCAT
					M2M040ItRa(nX)
					nItem--
					Exit
				EndIf
			Next nX
		EndIf
		If nItem == 0
			Exit
		EndIf
		
		DbSelectArea("SC8")
		DbSkip()
	End
	DbSelectArea("SC7")
	DbSkip()
EndDo

If Len(aCondicao) == 1 //Se houver divergência entre as condições de pagamento dos pedidos, deixa em branco
	cCondicao := aCondicao[1]
EndIf

SC7->( DbClearFilter() )



Return


//-------------------------------------------------------------------
/*/{Protheus.doc} AltESPED
Permite alterar os campos chave de acesso e autorização de uso do documento de entrada.
@author Raphael Augustos
@since 19/12/2012
/*/
//-------------------------------------------------------------------	
Function AltESPED()
Local nOpca := 0  
Local oModel:= FWModelActive()

If ValType(oModel) == "O" .And. oModel:GetId() == "SM2M040"
	nRet  := FWExecView(STR0023, 'SM2M040', MODEL_OPERATION_UPDATE)
Else
	Private aCpos := {"F1_CHVNFE","F1_CODNFE"}  // Campos que permitem edição.

	AxAltera("SF1",STR0023 + " - " + STR0219,4,,aCpos,,,,,,,,,,,,,,,) // Documento de etrada  - Alterar SPED
EndIf

Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} CheckDI
Valida regra de negocio para o preenchimento da DI

@author Raphael Augusto Ferreira
@since 20/02/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------

Static Function CheckDI(lHelp)
Local lRet       := .T.
DEFAULT lHelp      :=  .F.
    
If !SA1->A1_EST == "EX" //Precisa ser EX 
	If lHelp
		HELP(2,"",STR0164,STR0165)     
	EndIf
	lRet       := .F.
EndIf

If lRet .And. Empty(aCols[N][2])  //Precisa ter código do produto preenchido - não mexer
   If lHelp
	   HELP(2,"",STR0220,STR0221)//Código do produto em branco - Preencha o código do produto"
   EndIf
   lRet       := .F.
EndIf    

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} ReplcRatD1
Replica o rateio para o Título a Pagar na inclusão do Documento de Entrada

@author Guilherme Spadaccia
@since 10/05/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Function ReplcRatD1(cChaveSD1, cFilNow)
Local aPercTot  := {}
Local aColsTemp := {}
Local aResultado:= {}
Local nCont     := 0
Local nPesq     := 0
Local nRepres   := 0
Local n1        := 0
Local nI        := 0
Local nX        := 0
Local nValTot   := 0
Local nPerc     := 0
Local nRatIt    := 0
Local nSoma     := 0
Local nDifer    := 0
Local nPos      := 0
Local nLenChave := Len(cChaveSD1+xFilial("SD1"))
Local aAreaSDE  := SDE->(GetArea())
Local aAreaSD1  := SD1->(GetArea())
Local lParc     := .T.
Local cCentCust := ""
Local cChaveSDE

Default cFilNow := xFilial("SD1")

SD1->(DbSetOrder(1))
SD1->(DbSeek(xFilial("SD1")+cChaveSD1))
cChaveSDE  := cChaveSD1+DTOS(SD1->D1_EMISSAO)+"SM2M040   "+cFilAnt

SDE->(DbSetOrder(4))
If SDE->( DbSeek(xFilial("SDE")+cChaveSDE) ) 
	Do While SD1->( !Eof() .And. cFilNow+cChaveSD1 == Left(&(IndexKey()), nLenChave) )
		Aadd( aPercTot, { SD1->D1_ITEM , ( SD1->D1_VALBRUT / SF1->F1_VALBRUT ) * 100 } )
		SD1->( Dbskip() )
	EndDo

	If Len(aPercTot) > 0
		Do While SDE->( !Eof() .And. xFilial("SDE")+cChaveSDE == &(IndexKey()) )
			aadd(aColsTemp,Array(Len(aHeadSDE)+1))
			For nCont := 1 To Len(aHeadSDE)
				If AllTrim(aHeadSDE[nCont][2]) $ "DE_PERC"
					
					nPesq   := aScan(aPercTot,{|x| AllTrim(x[1]) = SDE->DE_PARCITE } )
					nRepres := NoRound( ( aPercTot[nPesq][2] /100 ) * SF1->F1_BASEDUP,2 )
					n1      := ( SDE->DE_PERC / 100 ) * nRepres
					n1      := ( n1 / SF1->F1_BASEDUP ) * 100
					aColsTemp[Len(aColsTemp), nCont] := n1
		
				Else
					If ( aHeadSDE[nCont][10] <> "V" )
						aColsTemp[Len(aColsTemp), nCont] := SDE->(FieldGet(FieldPos(aHeadSDE[nCont][2])))
					EndIf
				EndIf
			Next nCont
			aColsTemp[Len(aColsTemp),Len(aHeadSDE) + 1]  := .F.
			SDE->( DbSkip() )
		EndDo
		//Agrupa os centros de custo iguais
		For nI := 1 To Len(aColsTemp)
			If !aColsTemp[nI][4]
				cCentCust := aColsTemp[nI][3]
				If (nPos := aScan(aResultado, {|aLine| aLine[3] == cCentCust})) > 0
					aResultado[nPos][2] += aColsTemp[nI][2]
				Else
					aAdd(aResultado, aColsTemp[nI])
				EndIf
			EndIf
		Next nI
		aColsTemp := aResultado
		//Verifica a diferença dos arredondamentos
		For nI := 1 To Len(aColsTemp)
			nSoma   += Round(aColsTemp[nI][2],2)
		Next nI
		nDifer := 100 - nSoma
		If nDifer > 0
			aColsTemp[Len(aColsTemp)][2] += nDifer
		EndIf
	EndIf
EndIf

//verifica se preenche o campo parcela
If Len(aDupl) == 1
	lParc := .F.
EndIf

For nI := 1 To Len(aDupl)
	nValTot += aDupl[nI][5]
Next nI

//Trata os valores rateados de acordo com o valor de cada parcela
For nX := 1 To Len(aDupl)
	nRatIt := 0
	nPerc  := ((aDupl[nX][5]*100/nValTot)/100)
	SD1->(DbSetOrder(1))
	SD1->(DbSeek(xFilial("SD1")+cChaveSD1))
	//Replica o rateio diretamente para o título a pagar
	For nCont := 1 To Len(aColsTemp)
		If Val(aColsTemp[nCont][1]) > nRatIt
			nRatIt    := Val(aColsTemp[nCont][1])
		EndIf
		RecLock("SDE",.T.)
		SDE->DE_PERC    := aColsTemp[nCont][2]
		SDE->DE_CC      := aColsTemp[nCont][3]
		SDE->DE_FILIAL  := xFilial("SDE")
		SDE->DE_ORIGEM  := IIF(SF1->F1_DUPCRED == "1","SM1M010", "SM1M020")
		SDE->DE_DOC     := SF1->F1_DOC
		SDE->DE_TIPO    := "1" //Rateio de SE1 de NF de Entrada sempre é tipo 1
		SDE->DE_PESSOA  := SF1->F1_PESSOA
		SDE->DE_SERIE   := SF1->F1_SERIE
		SDE->DE_PARCITE := Iif(lParc,StrZero(nX,2),"  ")
		SDE->DE_EMISSAO := SF1->F1_EMISSAO
		SDE->DE_CODCAT  := IIf(!Empty(SD1->D1_CODCAT),SD1->D1_CODCAT,cCodCat)
		SDE->DE_CUSTO1  := nValTot*(SDE->DE_PERC/100)*nPerc
		SDE->DE_ITEM    := StrZero(nCont,Len(SDE->DE_ITEM))
		SDE->DE_FILORIG := Iif(FunName() == "SMCHKVER",cFilSmchk,cFilAnt)
		MsUnLock()
	Next nCont
Next nX

RestArea(aAreaSDE)
RestArea(aAreaSD1)

Return 

//-----------------------------------------------------------------------
/*
Calcula o valor do imposto de acordo com a quantidade que sobrou do item
@author Bruno Akyo Kubagawa
@since 21/06/2013
@version 1.0
*/ 
//-----------------------------------------------------------------------
Static Function CalcImp(nQtdSld,nQtdTot,nVlImpTot)
Local nRet       := 0
Local nFator     := 1
Default nQtdSld   :=0
Default nQtdTot   :=0

If nQtdSld > 0 
	nFator := (nQtdTot-nQtdSld)/nQtdTot
EndIf

nRet := nFator * nVlImpTot

Return nRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} DelRatSDE
Elimina os rateios dos títulos.

@author Guilherme Spadaccia
@since 11/07/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function DelRatSDE(cChave)
Local cParc      := SE2->E2_PARCELA
Local cTab       := IIF(SF1->F1_DUPCRED == "1", "SE1", "SE2")
Local cChavel    

If SF1->F1_DUPCRED != "1"
	cChavel := cChave+SE2->(SE2->E2_PARCELA+"SM1M020   "+Iif(Len(Alltrim(xFilial("SE2"))) == 4, E2_FILORIG, ""))
Else
	cChavel := cChave+SE1->(SE1->E1_PARCELA+"SM1M010   "+Iif(Len(Alltrim(xFilial("SE1"))) == 4, E1_FILORIG, ""))
EndIf 

SDE->(DbSetOrder(3))
If SDE->(dbSeek(xFilial("SDE")+cChavel))	
	While !SDE->(EOF()) .And. cChave == SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DToS(DE_EMISSAO))
		If cChavel == SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DToS(DE_EMISSAO)+cParc+IIF(SF1->F1_DUPCRED == "1", "SM1M010   ", "SM1M020   ")+Iif(Len(Alltrim(xFilial(cTab))) == 4, DE_FILORIG, "") )
			RecLock("SDE",.F.)
			SDE->(DbDelete())
			MsUnlock()
		Else
			cParc := Soma1(cParc)
		EndIf
		SDE->(DBSkip())
	EndDo
EndIf

Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} aColsEmpty
Determina se a aCols possui itens não deletados

@param aCols aCols a analisar

@return Verdadeiro se há ao menos um item não deletado, faço caso contrário

@author Thiago Santos
@since 05/06/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Function aColsEmpty(aCols)

Return (aScan(aCols, { |aLine| !aTail(aLine) .And. !Empty(aLine[2]) }) == 0)

//-----------------------------------------------------------------------
/*/{Protheus.doc} VldItsSD1
Executa processos necessários em todos os itens da SD1 que o smallxfis não trata.
Esta função deve ser chamada caso algo relevante no cabeçalho, como pessoa, seja modificado

@author Bruno Akyo Kubagawa
@since 01/08/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function VldItsSD1()
Local nI         := 0
Local cTES       := ""
Local cCodProd   := ""
Local cEstado    := ""
Local cPessoa    := ""
Local cTpOper    := ""
Local nTES
Local nCodProd
Local nTpOper
Local oModel   	:= FwModelActive()
Local nLinGrid	:= 1
Local oModelGrid
Local oModelCab

Private aHeader 
Private aCols

If ValType(oModel) == "O" .And. oModel:GetId() == "SM2M040"
	
	oModelCab 	:= oModel:GetModel("SF1MASTER")
	oModelGrid 	:= oModel:GetModel("SD1DETAIL")
	cPessoa 	:= oModel:GetValue("SF1MASTER", "F1_PESSOA")
	aHeader 	:= oModelGrid:aHeader
	aCols 		:= oModelGrid:aCols
	nLinGrid 	:= oModelGrid:GetLine()
	
	For nI := 1 To oModelGrid:Length()
		oModelGrid:GoLine(nI)
		If !oModelGrid:IsDeleted()
			N 			:= nI
			cTES 		:= oModelGrid:GetValue("D1_TES")
			cCodProd 	:= oModelGrid:GetValue("D1_CODPROD")
			cEstado 	:= MaFisRet(, "NF_UFORIGEM")
			cPessoa 	:= oModelCab:GetValue("F1_PESSOA")
			cTpOper 	:= oModelGrid:GetValue("D1_OPER")
			
			GetOperTES(cCodProd, cEstado, cPessoa, cTpOper, .F., "SD1", "D1_TES", cTES)
		EndIf
	Next
	
	oModelGrid:GoLine(nLinGrid)
	
	MaFisToCols(oModelGrid:aHeader, oModelGrid:aCols,, "MT100")
Else

	nTES := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_TES" })
	nCodProd := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_CODPROD" })
	nTpOper := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_OPER" })

	aHeader := oGetDados:aHeader 
	aCols := oGetDados:aCols
	
	For nI := 1 To Len(oGetDados:aCols)
		If !oGetDados:aCols[ni][Len(oGetDados:aCols[nI])]
			N := nI
			cTES := oGetDados:aCols[nI][nTES]
			cCodProd := oGetDados:aCols[nI][nCodProd]
			cEstado := mafisret(,"NF_UFORIGEM")
			cPessoa := M->F1_PESSOA
			cTpOper :=  oGetDados:aCols[nI][nTpOper]
			GetOperTES(cCodProd,cEstado,cPessoa,cTpOper,.F.,"SD1","D1_TES",cTES)
		EndIf
	Next
EndIf

Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} TrataItem
Função utilizada para caso não exista o produto cadastrado no sistema na importação do XML
@param cProd, character, Codigo do produto vindo do arquivo XML
@param cFornec, character, Codigo do Fornecedor
@param aDados, Array, Vetor com os dados do produtos
@param cArquivo, character, Nome do arquivo que esta sendo importado
@param aErros, array, Vetor contendo informações de inconsistencia
@return character, codigo do produto (padrão)
@author Bruno Akyo Kubagawa
@since 20/08/2013
/*/
//-----------------------------------------------------------------------
Static Function TrataItem(cProd,cFornec,aDados,cArquivo,aErros)
Local cRet       := ""
Local nRet       := 1
Local oLog       := Logger():New("Inclusão de Produto")
Local lError     := .F. 
Local oModel
Local oLicense   := SmGetLicense()
Local lHasMobi   := oLicense:GetMaxMobi() > 0
Local lHasCShop  := HasCShop()
Local lHasPDV    := SmPDV()

DbSelectArea("SB1")

// Verifica se o codigo do produto do XML está cadastrado no sistema, caso ele tenha somente 
// cadastrado o produto e não a vinculação com o fornecedor
SB1->(DbSetOrder(8)) // B1_FILIAL + B1_CODPRF
If SB1->(DbSeek(xFilial("SB1") + Padr(cProd, TamSX3("B1_CODPRF")[1])))
	cRet := SB1->B1_CODPROD
EndIf

// Caso não encontre o cadastro do produto 
If Empty(cRet) // Grava o Produto
	If Len(GetMv("MV_CODPROD")) > TamSX3("B1_CODPROD")[1]
		aAdd(aErros,{cArquivo,"Defina o parametro MV_CODPROD com tamanho do conteudo maximo de 15 caracteres.","O parametro MV_CODPROD define o codigo do produto."})
		cRet := ""
	Else
		oModel := FwLoadModel("SM2A290")
		oModel:SetOperation( MODEL_OPERATION_INSERT )
		oModel:Activate()
		oLog:Put("Produto "+cProd, "Confira os dados que não puderam ser importados")
		SetValues(oModel, oModel:GetModel( "SB1MASTER" ), aDados, {|x| lError := .T., oLog:Put("Erros "+cArquivo, "Campo: "+TitleSX3(x[4])+CRLF+"Valor: "+Any2Str(x[9])+CRLF+"Problema: "+AllTrim(x[6])+CRLF+"Solução: "+AllTrim(x[7]))})
		If lError
			oLog:Show()
			oLog:Finalize()
		EndIf
		//0 Se o usuário finalizar a operação com o botão confirmar;
		//1 Se o usuário finalizar a operação com o botão cancelar;
		nRet  := FWExecView('INCLUIR','SM2A290', MODEL_OPERATION_INSERT, , , , , , , , , oModel)
		If nRet == 1
			aAdd(aErros,{cArquivo,"Item não incluído: " + AllTrim(cProd),""})
		Else
			cRet := SB1->B1_CODPROD
			// Excuta a integração de Produtos com o Mobilidade, PDV e E-Commerce 
			If (FieldPos("B1_UMOVME") > 0 .And. B1_UMOVME == "1" .And. Empty(B1_MSEXP)) .Or.;
			   (FieldPos("B1_IPDV") > 0 .And. B1_IPDV == "1" .And. B1_IPDVATV == "1") .Or.;
			   (FieldPos("B1_ICSHOP") > 0 .And. B1_ICSHOP == "1")
			   
				If lHasMobi .Or. lHasPDV .Or. lHasCShop //Verifica se há integração Ativa
					Sm010Integra("SB1", {Recno()}, GetMV("MV_UMOVMAN"))
				EndIf
			EndIf	
		EndIf
	EndIf
EndIf
	
// Grava o Fornecedor vinculado com o Produto
If nRet == 0 .Or. !Empty(cRet)
	aInfo:= {}
	aAdd(aInfo,{"A5_FORNECE",cFornec})
	aAdd(aInfo,{"A5_PRODUTO",cRet})
	aAdd(aInfo,{"A5_CODPRF",cProd})
	cRet := GrvFrnPrd(aInfo,cArquivo,aErros)
	
	If !Empty(cRet)
		GrvSX6Emp(cEmpAnt,"MV_CODPROD",cRet)
	EndIf
EndIf

Return cRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} GrvFrnPrd
Função utilizada para caso não exista o código do produto vinculado ao fornecedor
@param aInfo, array, Vetor com as informações do cadastro entre fornecedor e produto
@param cArquivo, character, Nome do arquivo que esta sendo importado
@param aErros, array, Vetor contendo informações de inconsistencia
@return character, codigo do produto (padrão)
@author Bruno Akyo Kubagawa
@since 20/08/2013
/*/
//-----------------------------------------------------------------------
Static Function GrvFrnPrd(aInfo,cArquivo,aErros)
Local cRet       := ""
Local oMdl := FWLoadModel( 'SM2A210' )
Local i
Local lOk       := .T.
Local cVazio    := SPACE(15)

If (nPos := aScan( aInfo, { |x| AllTrim( x[1] ) ==  "A5_PRODUTO" } ) ) > 0
	cProd := aInfo[nPos][2]
EndIf 

If (nPos := aScan( aInfo, { |x| AllTrim( x[1] ) ==  "A5_FORNECE" } ) ) > 0
	cForn := aInfo[nPos][2]
EndIf 

DbSelectArea("SA5")
SA5->(DbSetOrder(1)) // A5_FILIAL+A5_FORNECE+A5_PRODUTO
If SA5->(DbSeek(xFilial("SA5")+cForn+cProd))
	nOpc := 4
Else
	//Caso exista registros na SA5 informando apenas o fornecedor, o sistema deleta este evitando erro na inclusão de novos
	If SA5->(DbSeek(xFilial("SA5")+cForn+cVazio)) .And. SA5->(A5_FORNECE+A5_PRODUTO) == (cForn+cVazio)
		RecLock("SA5", .F.)
		dbDelete()
		MSUnlock()
	EndIf
	nOpc := 3
EndIf

oMdl:SetOperation( nOpc )
oMdl:Activate()

cRet := cProd
If nOpc == 3
	SetValues( oMdl, oMdl:GetModel( 'SA5MASTER' ), aInfo, {|X| aAdd(aErros,{cArquivo,AllTrim(X[6]), AllTrim(X[7])}) })
	If !Empty(aErros)
		cRet := ""
		lOk := .F.
	EndIf
EndIf

If !Empty(cRet)
	If ( lOk := oMdl:VldData() )
		lOk := oMdl:CommitData()
	EndIf
EndIf

If !lOk
	aErro   := oMdl:GetErrorMessage()
	aAdd(aErros,{cArquivo,AllTrim(aErro[6]), AllTrim(aErro[7])})
EndIf

// Desativamos o Model
oMdl:DeActivate()

Return cRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} GetTAGICMS
Função utilizada para retornar a origem do produto na importação do arquivo XML
@param oImposto, Object, Objeto com o dados de um único item
@return Object, Objeto do imposto
@author Bruno Akyo Kubagawa
@since 20/08/2013
/*/
//-----------------------------------------------------------------------
Static Function GetTAGICMS(oImposto)
Local oRet       := oImposto
Local aSitTrib   := {}
Local nY

If ValType(XmlChildEx(oImposto, "_IMPOSTO")) <> "U" 
	aAdd(aSitTrib,"00")
	aAdd(aSitTrib,"10")
	aAdd(aSitTrib,"20")
	aAdd(aSitTrib,"30")
	aAdd(aSitTrib,"40")
	aAdd(aSitTrib,"41")
	aAdd(aSitTrib,"50")
	aAdd(aSitTrib,"51")
	aAdd(aSitTrib,"60")
	aAdd(aSitTrib,"70")
	aAdd(aSitTrib,"90")
	aAdd(aSitTrib,"PART")
	aAdd(aSitTrib,"SST")
	aAdd(aSitTrib,"SN101") //- Tributada pelo Simples Nacional com permissão de crédito
	AAdd(aSitTrib,"SN102") //- Tributada pelo Simples Nacional sem permissão de crédito
	aAdd(aSitTrib,"SN103") //- Isenção do ICMS no Simples Nacional para faixa de receita bruta
	aAdd(aSitTrib,"SN201") //- Tributada pelo Simples Nacional com permissão de crédito e com cobrança do ICMS por substituição tributária
	aAdd(aSitTrib,"SN202") //- Tributada pelo Simples Nacional sem permissão de crédito e com cobrança do ICMS por substituição tributária
	aAdd(aSitTrib,"SN203") //- Isenção do ICMS no Simples Nacional para faixa de receita bruta e com cobrança do ICMS por substituição tributária
	aAdd(aSitTrib,"SN300") //- Imune
	aAdd(aSitTrib,"SN400") //- Não tributada pelo Simples Nacional
	aAdd(aSitTrib,"SN500") //- ICMS cobrado anteriormente por substituição tributária (substituído) ou por antecipação
	aAdd(aSitTrib,"SN900") //- Outros
	
	If ValType(XmlChildEx(oImposto:_Imposto, "_ICMS")) <> "U"
		For nY := 1 To Len(aSitTrib)
	 		If ValType(XmlChildEx(oImposto:_Imposto:_ICMS,"_ICMS"+aSitTrib[nY])) <> "U"
	 			oRet := XmlChildEx(oImposto:_Imposto:_ICMS,"_ICMS"+aSitTrib[nY])
	 			Exit
	 		EndIf
		Next nY
	EndIf
EndIf
	
Return oRet

Function CancSF1(nRecSF1, lDeleta, aRecSE2, aPedido, aRecSE1)
Local lRet := .F.
Default nRecSF1 := SF1->(Recno())
Default lDeleta := .F.

If ValType(aRecSE2) != "A" .Or. ValType(aRecSE1) != "A"
	aRecSE2 := {}
	aRecSE1 := {}
	MaCanDelF1(nRecSF1,aRecSE2,, aRecSE1)
EndIf

M2M040AtuSE2(2,aRecSE2,,aRecSE1)

dbSelectArea("SF1")
dbGoto(nRecSF1)
RecLock("SF1",.F.,.T.)
SF1->F1_STATUS	:= "2"
MsUnlock()  
dbSelectArea("SD1")
dbSetOrder(1)
dbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO)
While SD1->(!Eof()) .And. SF1->F1_DOC == SD1->D1_DOC .And. SF1->F1_SERIE == SD1->D1_SERIE .And. SF1->F1_PESSOA == SD1->D1_PESSOA .And. SF1->F1_TIPO == SD1->D1_TIPO
	If !Empty(SD1->D1_NUMPED)
		AADD(aPedido,{SD1->D1_FILPED,SD1->D1_NUMPED})
	EndIf
	lRet := M2M040AvalNF(2,"SD1") .Or. lRet
	SD1->(dbSkip())
EndDo
If lRet
	SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndIf

//Inplementação para controle do NSU - por Daniel Matos - 05/06/08
//Dialog para digitar a observação	
If cPaisLoc == "BRA" .And. lDeleta .And. GetMV("Mv_Estado") == "SC"
	DlgNSUMot(SF1->F1_SERIE+SF1->F1_DOC)
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga o arquivo de Livros Fiscais (SF3)                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MaFisAtuSF3(3,"E",SF1->(RecNo()))
MaAtuSB6("SD1",2,.F.)	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga Lançamentos Contábeis                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF1")
CTB_Del()

Return

Function M2M040TdOK(oGetDados)
Local lRet       := .T.
Local nI
Local nAnt

nAnt := oGetDados:nAt
For nI := 1 To Len(oGetDados:aCols)
	oGetDados:nAt := nI
	If !aTail(oGetDados:aCols[nI]) .And. !oGetDados:LinhaOk()
		lRet := .F.
		Exit
	EndIf
Next
oGetDados:nAt := nAnt

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} BuscaPessoa
Função utilizada 
@param 
@return 
@author Janaina Jesus
@since 18/11/2013
/*/
//-----------------------------------------------------------------------
Static Function BuscaPessoa(oPessoa, oEnd)
Local cCGC       := TryGet({|| Transform(oPessoa:_CNPJ:TEXT,"@R 99.999.999/9999-99") })
Local cPais
Local aResult
Local aHeader
Local uRet
Local cSelEmpr 	:= ""
Local nAux		:= 0
Local aOpc		:= {}
Default cCGC := TryGet({|| Transform(oPessoa:_CPF:TEXT,"@R 999.999.999-99") }, "")

If (cPais := XmlChildEx(oEnd, "_CPAIS")) != nil
	cPais := cPais:TEXT
Else
	cPais := "1058"
EndIf

IF Empty(JustChars(cCGC, "0123456789"))
	aResult := {}
	XSELECT #(A1_PESSOA), #(A1_NOME), #(A1_NREDUZ) ;
		FROM (TAB SA1 WHERE A1_FILIAL == ?xFilial("SA1")? ;
						.And. A1_NOME >= ?XML_NOME1? ;
						.And. A1_NOME <= ?XML_NOME2? ;
						.And. A1_PAIS == ?XML_PAIS? ;
				ORDER 2) ;
		PARAMS { { "XML_NOME1", oPessoa:_xNOME:TEXT } ;
				,{ "XML_NOME2", oPessoa:_xNOME:TEXT+CHR(254) } ;
				,{ "XML_PAIS", oEnd:_cPAIS:TEXT } ;
				} ;
	PROC (aAdd(aResult, aLine))
	
	IF XmlChildEx(oPessoa,"_xFANT") # NIL
		XSELECT #(A1_PESSOA), #(A1_NOME), #(A1_NREDUZ) ;
			FROM (TAB SA1 WHERE A1_FILIAL == ?xFilial("SA1")? ;
							.And. A1_NREDUZ >= ?XML_FANT1? ;
							.And. A1_NREDUZ <= ?XML_FANT2? ; 
							.And. A1_PAIS == ?XML_PAIS? ;
					ORDER 4) ;
			PARAMS { { "XML_FANT1", oPessoa:_xFANT:TEXT } ;
					,{ "XML_FANT2", oPessoa:_xFANT:TEXT } ;
					,{ "XML_PAIS", oEnd:_cPAIS:TEXT } ;
					} ;
		PROC (aAdd(aResult, aLine))
	EndIf
	
	If Len(aResult) == 0
		XSELECT #(A1_PESSOA), #(A1_NOME), #(A1_NREDUZ) ;
			FROM (TAB SA1 WHERE A1_FILIAL == ?xFilial("SA1")? ;
							.And. A1_PAIS == ?XML_PAIS? ;
					) ;
			PARAMS { { "XML_PAIS", oEnd:_cPAIS:TEXT } } ;
		PROC (aAdd(aResult, aLine))
	EndIf
	
	If Len(aResult) > 0
		aHeader := ArrSetHead("SA1", {"A1_PESSOA", "A1_NOME", "A1_NREDUZ"} )
		uRet := ShowSet(aResult, aHeader)
		If Len(uRet) > 0
			uRet := Posicione("SA1", 1, uRet[1], "A1_PESSOA")
		Else
			uRet := ""
		EndIf
	EndIf
Else
	aResult := {}
	XSELECT #(A1_PESSOA), #(A1_NOME), #(A1_NREDUZ) ;
		FROM (TAB SA1 WHERE A1_FILIAL == ?xFilial("SA1")? ;
						.And. A1_CGC == ?CGC? ;
				) ;	
		PARAMS { { "CGC", cCGC } } ;
	PROC (aAdd(aResult, aLine))
	If Len(aResult) <= 1
		uRet := Posicione("SA1", 3, cCGC, "A1_PESSOA")
	Else
		For nAux := 1 to Len(aResult)
			cSelEmpr += Str(nAux) + " - " + Alltrim(aResult[nAux][1]) + " - " + Alltrim(aResult[nAux][2]) + " - " + AllTrim(aResult[nAux][3]) + Chr(13) + Chr(10)
			AADD(aOpc,  Str(nAux))
		Next nAux
		cSelEmpr += Chr(13) + Chr(10)
		nAux :=0
		While nAux ==0
			nAux := Aviso("Conflito entre empresas",  cSelEmpr, aOpc,,"Selecione abaixo a empresa correta.",,,,,1)
		EndDo
		uRet := aResult[nAux][1]		
	EndIf
EndIf

Return uRet

Static Function DoError(cMsg1, cMsg2, aErros, lJob, lNFeTransp, cFile)
If lJob .And. !lNFeTransp
	aAdd(aErros,{cFile, cMsg1, cMsg2}) //"Exclua o documento registrado na ocorrência." //"Exclua o documento registrado na ocorrência."
Else
	Aviso(STR0176, cMsg1,{STR0178}, 2, cMsg2) //" do fornecedor "###"OK"###
	lMensExib := .T.
EndIf

Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} DelCodCat

Apaga os campos de categoria financeira da memória

@author Rafael Machado
@since 31/03/2014
/*/
//-----------------------------------------------------------------------
Function DelCodCat()

Local oModelAct		:= FwModelActive()
Local oModelSF1
Local oModelSD1
Local oModelFIN
Local nTamSX3     	:= TamSx3("D1_CODCAT")[1]
Local nLinSD1
Local nPosCodCat
Local nPosCodPrd
Local ni

If ValType(oModelAct) == "O" .And. oModelAct:GetId() == "SM2M040"
	oModelSF1		:= oModelAct:GetModel("SF1MASTER")
	oModelSD1		:= oModelAct:GetModel("SD1DETAIL")
	oModelFIN		:= oModelAct:GetModel("SE2FINANC")
	
	Private oView 		:= FWViewActive()
	
	For ni := 1 To oModelSD1:Length()
		oModelSD1:GoLine(ni)
		
		If !Empty(oModelSD1:GetValue("D1_CODPROD"))
			oModelSD1:SetValue("D1_CODCAT", POSICIONE("SB1", 1, oModelSD1:GetValue("D1_CODPROD"), "B1_CODCAT"+ IIF(oModelSF1:GetValue("F1_DUPCRED") == "1", "S", "E")))
		EndIf
	Next
	
	oModelSD1:GoLine(nLinSD1)
	
	oModelFIN:SetValue("FIN_CODCAT", SPACE(nTamSX3))

	Eval(bRefresh)
Else
	nPosCodCat  := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_CODCAT" })
	nPosCodPrd  := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D1_CODPROD" })
	
	DEFAULT cCodCat := ""

	For ni := 1 To Len(oGetDados:aCols)
		If !Empty(oGetDados:aCols[ni][nPosCodPrd])
			oGetDados:aCols[ni][nPosCodCat] := POSICIONE("SB1", 1, oGetDados:aCols[ni][nPosCodPrd], "B1_CODCAT"+ IIF(M->F1_DUPCRED == "1", "S", "E"))
		EndIf
	Next
	
	oGetDados:oBrowse:Refresh()
	
	cCodCat := Space(nTamSX3)
EndIf

Return .T.

//-----------------------------------------------------------------------
/*/{Protheus.doc} GrvPrcTes
Grava o último preço de compra e TES utilizado na SA5 (relação produto x fornecedor)

@author Rafael Machado
@since 14/05/2014
/*/
//-----------------------------------------------------------------------

Function GrvPrcTes(cPessoa)
Local aArea	  := GetArea()
Local oHM := HeaderHashMap():New(oGetDados:aHeader)
Local nI

dbSelectArea("SA5")
dbSetOrder(1) // A5_FILIAL+A5_FORNECE+A5_PRODUTO
For nI := 1 To Len(oGetDados:aCols)
	oHM:aValues := oGetDados:aCols[nI]
	If DbSeek(xFilial("SA5") + cPessoa + oHM:Get("CODPROD"))
		RecLock("SA5")
		SA5->A5_UPRC := oHM:Get("PRCUNI")
		SA5->A5_TES  := oHM:Get("TES")
		MsUnlock()
	Else
		RecLock("SA5", .T.)
		SA5->A5_FILIAL  := xFilial("SA5")
		SA5->A5_FORNECE := cPessoa
		SA5->A5_PRODUTO := oHM:Get("CODPROD")
		SA5->A5_UPRC    := oHM:Get("PRCUNI")
		SA5->A5_TES     := oHM:Get("TES")
		MsUnlock()
	EndIf
Next

RestArea(aArea)

Return

Static Function SmIniDI()
Local cChaveSWN := ""
Local nX        := 0
Local nSeq      := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "D1_ITEM"} )
Local aArea     := GetArea()
Local aAreaSA1  := SA1->( GetArea() )

If POSICIONE("SA1",1,M->F1_PESSOA,"A1_EST") == "EX"
	For nX := 1 To len(oGetDados:aCols)
		cChaveSWN := xFilial("SWN")+M->(F1_DOC+F1_SERIE+F1_PESSOA)+"2"+oGetDados:aCols[nX][nSeq]
		SWN->( DbSetOrder(1) )
		If SWN->( MsSeek(cChaveSWN) )// Na alteracao se encontrou registro na tabela SWN cria registro no aColsSWN
			Aadd(aColsSWN,{oGetDados:aCols[nX][nSeq],CriaACols("SWN",aHeadSWN,.F.,cChaveSWN	,1)})
			xMaFisRef("IT_VALII","MT100", aColsSWN[nX, 2, 1, aScan(aHeadSWN,{|x| AllTrim(x[2]) == "WN_VII"})], nX)
		ElseIf Len(aColsSWN) > 0
			xMaFisRef("IT_VALII","MT100", aColsSWN[nX, 2, 1, aScan(aHeadSWN,{|x| AllTrim(x[2]) == "WN_VII"})], nX)
		EndIf
	Next nX
EndIf

RestArea(aAreaSA1)
RestArea(aArea)

Return

/*/{Protheus.doc} SmImpNfTXT

Programa utilizado para importação de NFs de entrada em TXT

@author Paulo Barbosa
@since 08/04/2016
/*/
Function SmImpNfTXT()
Local nDesPosici := 2 //Desmarca a seleção do arquivo posicionado
Local nOpca      := 0
Local nCount     := 0
Local aArrayDir  := M2M040List(2)
Local oOk        := LoadBitmap( GetResources(), "LBOK")
Local oNo        := LoadBitmap( GetResources(), "LBNO")
Local oBrw
Local oDlg
Local oTodos
Local lTodas     := .T.

Private cCondicao	

If Len(aArrayDir) > 0 

	DEFINE MSDIALOG oDlg FROM 10,10  TO 280,495 TITLE STR0286 PIXEL //Importação TXT Documento de Entrada

		@ 013,010 CHECKBOX oTodos VAR lTodas PROMPT STR0216 SIZE 53,8 PIXEL ;//"Inverter Seleção"
					ON CHANGE {|| nCount := 0 ,aEval(aArrayDir,{|x| nCount++,Marca(aArrayDir,nCount,oBrw) }),oBrw:Refresh() } //"Selecionar Todas"

		@ 002,001 LISTBOX oBrw Fields HEADER "", STR0287 SIZE 230,100 ON DBLCLICK (M2M040InvS(aArrayDir,oBrw:nAt,oBrw,nDesPosici) )  //"Arquivo TXT de importação"
				oBrw:SetArray( aArrayDir )
				oBrw:bLine := { || {If(aArrayDir[ oBrw:nAT,1 ],oOk,oNo), aArrayDir[ oBrw:nAT,2]} }
		
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,;
					{||nOpca:=1,If(ProcImport(aArrayDir, 2),oDlg:End(),nOpca := 0)},;
					{||nOpca:=2,oDlg:End()},,) ;
					VALID nOpca != 0 CENTERED
				
Else 
	HELP(2,"",STR0288,STR0200+ GetMV("MV_IMPNFE")+DIRALERTXT)//"Não existe TXT para ser importado"#"Verifique o diretório: "
EndIf

Return

Static Function ReadNfTXT(cArq, lJob, aErros)

Local cDirLay    := GetMV("MV_IMPNFE")
Local lNFTS	   := UPPER(LEFT(cArq, 5)) == "NFTS_"
Local lNFSe	   := UPPER(LEFT(cArq, 4)) == "NFSE"
Local oReader    := BufferedReader():New(cDirLay+DIRALERTXT+cArq)
Local aCpoSD1    := {}
Local aCpoSF1    := {} 
Local aLine      := {}
Local cVersao    := ""
Local cIDNFe     := ""
Local cSerie     := ""
Local cDoc       := ""
Local dDtEmi     := CtoD("  /  /  ")
Local cNomeFor   := ""
Local cCGC       := ""
Local cCNPJTran  := ""
Local cTipoFrete := ""
Local nPesoBruto := 0
Local nPesoLiq   := 0
Local cMarca     := ""
Local nQtdVol    := 0
Local cMsgNota   := ""
Local cEspVol    := ""
Local nValFrete  := 0
Local nValSeg    := 0
Local nValOutro  := 0
Local nValDesc   := 0
Local nValProd   := 0
Local cCodNfe    := ""
Local aDI        := nil
Local cNDI       := ""
Local dDTEMIDI   := CtoD("  /  /  ")
Local cLOCEMB    := ""
Local cUFDESEM   := ""
Local dDTDESEM   := CtoD("  /  /  ")
Local nNADIC     := 0
Local nVDESADU   := 0
Local nIOF       := 0
Local nBC        := 0 //BC do imposto de importação
Local nVII       := 0
Local cProdForn  := ""
Local cDesProFor := ""
Local cItem      := ""
Local lProdFor   := .F.
Local cCodigo    := ""
Local cPais      := ""
Local cFantFor   := ""
Local cCodTransp := ""
Local cUF        := ""
Local cProduto   := ""
Local cNewProd   := ""
Local aDados     := {}
Local cCodUM     := ""
Local cNCM       := ""
Local cExTIPI    := ""
Local cProdANP   := ""
Local cOrig      := ""
Local cSegUni    := ""
Local nQuant     := 0
Local nPrecUni   := 0
Local cCFOP      := ""
Local nFretItem  := 0
Local nDespItem  := 0
Local nSegItem   := 0
Local nDescItem  := 0
Local cPedido    := ""
Local cItemPed   := ""
Local cCatFin    := ""
Local nQtdSegUni := ""
Local cCodFCI    := ""
Local cLote      := ""
Local dDtFabri   := CtoD("  /  /  ")
Local dDtValid   := CtoD("  /  /  ")
Local lnfetransp := .F.
Local lPedido    := .F.
Local aArea      := GetArea()
Local lTransmite := .F.
Local cDetalhe   := ""
Local nNumDet    := 0

Local aImpostos  := {}
Local aSituacao  := {}
Local nPerPis    := 0
Local nPerCof    := 0
Local nPerIPI    := 0
Local nBsCof     := 0
Local nBsCSLL    := 0
Local nBsICMS    := 0
Local nBsICMSST  := 0
Local nBsIPI     := 0
Local nBsPIS     := 0
Local nPerCSLL   := 0
Local nPerICMS   := 0
Local nPerICMSST := 0
Local nPerINSS   := 0
Local nPerIRR    := 0
Local nPerISS    := 0
Local nValCof    := 0
Local nValCSLL   := 0
Local nValICMS   := 0
Local nValICMDif := 0
Local nValICSN   := 0
Local nValINSS   := 0
Local nValIPI    := 0
Local nValIRRF   := 0
Local nValISS    := 0
Local nValPIS    := 0
Local nBsISS     := 0
Local nValICMSST := 0
Local nPRedICM   := 0
Local nValTot    := 0
Local nTotBcICM  := 0
Local nTotICMS   := 0
Local nTotBcICST := 0
Local nTotICMST  := 0
Local nTotIPI    := 0
Local nTotPIS    := 0
Local nTotCOF    := 0
Local nTotTax    := 0
Local cSitPis    := ""
Local cSitCof    := ""
Local cSitIPI    := ""
Local cClasFis   := ""
Local cCSOSN     := ""
Local nTotDup    := 0

Private cTipoNF := ""
Private lProces    := .T.

If !(lNFTS .OR. lNFSe)
	lTransmite := IIF(MsgYesNo(STR0290), .T., .F.)
EndIf

While !oReader:EndOfStream()
	If lNFTS .OR. lNFSe 
		cLinha := oReader:ReadLine()
		If lNFTS
			If LEFT(cLinha,1) != "4"
				Loop
			EndIf
			ExecutaTXT(cLinha, cArq, lJob)
		Else
			If LEFT(cLinha,1) != "2"
				Loop
			EndIf
			ExecutaTXT(cLinha, cArq, lJob, .T.)
		EndIf
		Loop
	Else
		aLine := Split(oReader:ReadLine(), "|")
	EndIf
	//Ignora primeira linha do arquivo até encontrar o registro A, que é o primeiro registro a ser lido.
	If aLine[1] != "A"
		Loop
	Else
		
		cVersao := aLine[2]
		If !lTransmite
			cIDNFe  := aLine[3]
		EndIf
		
		aLine := Split(oReader:ReadLine(), "|")
		If aLine[1] == "B"
			If !lTransmite
				cSerie     := PadR(aLine[7], 3)
				cDoc       := strzero(val(aLine[8]), 9)
				dDtEmi     := StoD(StrTran(Substr(aLine[9], 0, 10), "-", ""))
			EndIf
						
			If aLine[18] == "1"
				cTipoNF    := "N"
			ElseIf aLine[18] == "2"
				aAdd(aErros,{cArq,STR0172,STR0173}) //"Documento complemento de preço icms/ipi não é importado pelo sistema"#""Gere o documento complementeo de preço icms/ipi de forma manual através da rotina documento de entrada." //"Documento complemento de preço icms/ipi não é importado pelo sistema"###"Gere o documento complemento de preço icms/ipi de forma manual através da rotina documento de entrada."
				Exit
			EndIf
			
			aLine := Split(oReader:ReadLine(), "|")
			
			While aLine[1] == "BA"
				aLine := Split(oReader:ReadLine(), "|")
				If aLine[1] == "BA02"
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
				If aLine[1] == "BA03"
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
				If aLine[1] == "BA10"
					aLine := Split(oReader:ReadLine(), "|")
					If aLine[1] == "BA13"
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "BA14"
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
				EndIf
				If aLine[1] == "BA19"
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
				If aLine[1] == "BA20"
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
			EndDo
		EndIf
		If aLine[1] == "C"
			
			cNomeFor := aLine[2]
			cFantFor := aLine[3]
			
			aLine := Split(oReader:ReadLine(), "|")
			If aLine[1] == "C02"
				
				cCGC := aLine[2]
				
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "C02a"
				
				cCGC := aLine[2]
				
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "C05"
				
				cPais := aLine[10]
				cUF   := aLine[8]
				
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
		EndIf
		If aLine[1] == "D"
			aLine := Split(oReader:ReadLine(), "|")
		EndIf
		If aLine[1] == "E"
			aLine := Split(oReader:ReadLine(), "|")
			If aLine[1] == "E02"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "E03"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "E03a"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "E05"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
		EndIf
		If aLine[1] == "F"
			aLine := Split(oReader:ReadLine(), "|")
			If aLine[1] == "F02"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "F02a"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
		EndIf
		If aLine[1] == "G"
			aLine := Split(oReader:ReadLine(), "|")
			If aLine[1] == "G02"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "G02a"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
		EndIf
		While aLine[1] == "GA"
			aLine := Split(oReader:ReadLine(), "|")
			If aLine[1] == "GA02"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "GA03"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
		EndDo
		
		cCodigo    := FindPessoa(@cCGC, @cPais, @cNomeFor, @cFantFor, lTransmite)
		
		If !lTransmite
			If SF1-> (DbSeek( xFilial("SF1")+cDoc+cSerie+cCodigo+"1"))
				nNumDet	+= 1
				cDetalhe += Str(nNumDet,1)+"º " + STR0193 + STR0279+ CRLF
				aAdd(aErros, {cArq, cDetalhe, STR0279})
				lProces := .F.
			EndIf
		EndIf
		
		//Itens da NF
		SA5->(DbSetOrder(1)) // Cadastro Prod x Fornecedor
		While aLine[1] == "H"
			
			cItem      := aLine[2]
			
			aDI        := nil
			cNDI       := ""
			dDTEMIDI   := CtoD("  /  /  ")
			cLOCEMB    := ""
			cUFDESEM   := ""
			dDTDESEM   := CtoD("  /  /  ")
			nNADIC     := 0
			nVDESADU   := 0
			nIOF       := 0
			nBC        := 0
			nVII       := 0
		
			aLine := Split(oReader:ReadLine(), "|")
			If aLine[1] == "I"
				
				cProdForn  := aLine[2]
				cDesProFor := SubStr(aLine[4], 1, 100)
				cNCM       := aLine[5]
				cExTIPI    := aLine[6]
				cCFOP      := aLine[7]
				cCodUM     := aLine[8]
				nQuant     := Val(aLine[9])
				nPrecUni   := Val(aLine[10])
				nFretItem  := Val(aLine[16])
				nSegItem   := Val(aLine[17])
				nDescItem  := Val(aLine[18])
				nDespItem  := Val(aLine[19])
				If len(aLine) >= 22
					cPedido    := aLine[21]
					cItemPed   := aLine[22]
				EndIf
				If len(aLine) >= 23
					cCodFCI    := aLine[23]
				EndIf
				
				aLine := Split(oReader:ReadLine(), "|")
				While aLine[1] == "I05a"
					aLine := Split(oReader:ReadLine(), "|")
				EndDo
				If aLine[1] == "I05c"
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
				While aLine[1] == "I18"
					
					cNDI     := aLine[2]
					dDTEMIDI := STOD(JustChars(aLine[3], "0123456789"))
					cLOCEMB  := aLine[4]
					cUFDESEM := aLine[5]
					dDTDESEM := STOD(JustChars(aLine[6], "0123456789"))
					
					aLine := Split(oReader:ReadLine(), "|")
					While aLine[1] == "I25"
						
						nNADIC   := Val(aLine[2])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndDo
				EndDo
				While aLine[1] == "I50"
					aLine := Split(oReader:ReadLine(), "|")
					If aLine[1] == "I52"
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
				EndDo
			EndIf
			If aLine[1] == "J"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			While aLine[1] == "K"
				
				cLote    := aLine[2]
				dDtFabri := STOD(JustChars(aLine[4], "0123456789"))
				dDtValid := STOD(JustChars(aLine[5], "0123456789"))
				
				aLine := Split(oReader:ReadLine(), "|")
			EndDo
			While aLine[1] == "L"
				aLine := Split(oReader:ReadLine(), "|")
			EndDo
			If aLine[1] == "LA"
				
				cProdANP := aLine[2]
				
				aLine := Split(oReader:ReadLine(), "|")
				If aLine[1] == "LA07"
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
			EndIf
			If aLine[1] == "LB"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "M"
				aLine := Split(oReader:ReadLine(), "|")
				If aLine[1] == "N"
					aLine := Split(oReader:ReadLine(), "|")
					If aLine[1] == "N02"
						
						cOrig := aLine[2]
						cClasFis := aLine[3]
						nBsICMS  := Val(aLine[5])
						nPerICMS := Val(aLine[6])
						nValICMS := Val(aLine[7])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N03"
						
						cOrig := aLine[2]
						cClasFis := aLine[3]
						nBsICMS := Val(aLine[5])
						nPerICMS := Val(aLine[6])
						nValICMS := Val(aLine[7])
						nBsICMSST := Val(aLine[11])
						nPerICMSST := Val(aLine[12])
						nValICMSST := Val(aLine[13])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N04"
						
						cOrig := aLine[2]
						cClasFis := aLine[3]
						nBsICMS := Val(aLine[6])
						nPerICMS := Val(aLine[7])
						nValICMS := Val(aLine[8])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N05"
						
						cOrig := aLine[2]
						cClasFis := aLine[3]
						nBsICMSST := Val(aLine[7])
						nPerICMSST := Val(aLine[8])
						nValICMSST := Val(aLine[9])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N06"
						
						cOrig := aLine[2]
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N07"
						
						cOrig := aLine[2]
						cClasFis := aLine[3]
						nBsICMS := Val(aLine[6])
						nPerICMS := Val(aLine[7])
						nValICMDif := Val(aLine[10])
						nValICMS := Val(aLine[11])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N08"
						
						cOrig := aLine[2]
						cClasFis := aLine[3]
						nBsICMSST := Val(aLine[4])
						nValICMSST := Val(aLine[5])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N09"
						
						cOrig := aLine[2]
						cClasFis := aLine[3]
						nBsICMS := Val(aLine[6])
						nPerICMS := Val(aLine[7])
						nValICMS := Val(aLine[8])
						nBsICMSST := Val(aLine[12])
						nPerICMSST := Val(aLine[13])
						nValICMSST := Val(aLine[14])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N10"
						
						cOrig := aLine[2]
						cClasFis := aLine[3]
						nBsICMS := Val(aLine[5])
						nPerICMS := Val(aLine[7])
						nValICMS := Val(aLine[8])
						nBsICMSST := Val(aLine[12])
						nPerICMSST := Val(aLine[13])
						nValICMSST := Val(aLine[14])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N10a"
						
						cOrig := aLine[2]
						cClasFis := aLine[3]
						nBsICMS := Val(aLine[5])
						nPerICMS := Val(aLine[7])
						nValICMS := Val(aLine[8])
						nBsICMSST := Val(aLine[12])
						nPerICMSST := Val(aLine[13])
						nValICMSST := Val(aLine[14])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N10b"
						
						cOrig := aLine[2]
						cClasFis := aLine[3]
						nBsICMSST := Val(aLine[4])
						nValICMSST := Val(aLine[5])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N10c"
						
						cOrig := aLine[2]
						cCSOSN := aLine[3]
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N10d"
						
						cOrig := aLine[2]
						cCSOSN := aLine[3]
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N10e"
						
						cOrig := aLine[2]
						cCSOSN := aLine[3]
						nBsICMSST := Val(aLine[7])
						nPerICMSST := Val(aLine[8])
						nValICMSST := Val(aLine[9])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N10f"
						
						cOrig := aLine[2]
						cCSOSN := aLine[3]
						nBsICMSST := Val(aLine[7])
						nPerICMSST := Val(aLine[8])
						nValICMSST := Val(aLine[9])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N10g"
						
						cOrig := aLine[2]
						cCSOSN := aLine[3]
						nBsICMSST := Val(aLine[4])
						nValICMSST := Val(aLine[5])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "N10h"
						
						cOrig := aLine[2]
						cCSOSN := aLine[3]
						nBsICMS := Val(aLine[5])
						nPerICMS := Val(aLine[7])
						nValICMS := Val(aLine[8])
						nBsICMSST := Val(aLine[12])
						nPerICMSST := Val(aLine[13])
						nValICMSST := Val(aLine[14])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
				EndIf
			EndIf
			If aLine[1] == "O"
				aLine := Split(oReader:ReadLine(), "|")
				If aLine[1] == "O07"
					
					cSitIPI := aLine[2]
					nValIPI := Val(aLine[3])
					
					aLine := Split(oReader:ReadLine(), "|")
					If aLine[1] == "O10"
						
						nBsIPI := Val(aLine[2])
						nPerIPI := Val(aLine[3])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "O11"
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
				EndIf
				If aLine[1] == "O08"
				
					cSitIPI := aLine[2]
					
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
			EndIf
			If aLine[1] == "P"
				
				nBC      := Val(aLine[2])
				nVDESADU := Val(aLine[3])
				nVII     := Val(aLine[4])
				nIOF     := Val(aLine[5])
				
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "Q"
				aLine := Split(oReader:ReadLine(), "|")
				If aLine[1] == "Q02"
					
					cSitPIS := aLine[2]
					nBsPIS := Val(aLine[3])
					nPerPis := Val(aLine[4])
					nValPIS := Val(aLine[5])
					
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
				If aLine[1] == "Q03"
					
					cSitPIS := aLine[2]
					nValPIS := Val(aLine[5])
					
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
				If aLine[1] == "Q04"
				
					cSitPIS := aLine[2]
					
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
				If aLine[1] == "Q05"
				
					cSitPIS := aLine[2]
					
					aLine := Split(oReader:ReadLine(), "|")
					If aLine[1] == "Q07"
						
						nBsPIS := Val(aLine[2])
						nPerPis := Val(aLine[3])
						nValPIS := Val(aLine[4])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "Q10"
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
				EndIf
			EndIf
			If aLine[1] == "R"
				
				nValPIS := Val(aLine[2])
				
				aLine := Split(oReader:ReadLine(), "|")
				If aLine[1] == "R02"
					
					nBsPIS := Val(aLine[2])
					nPerPis := Val(aLine[3])
					
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
				If aLine[1] == "R04"
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
			EndIf
			If aLine[1] == "S"
				aLine := Split(oReader:ReadLine(), "|")
				If aLine[1] == "S02"
					
					cSitCof := aLine[2]
					nBsCof := Val(aLine[3])
					nPerCof := Val(aLine[4])
					nValCof := Val(aLine[5])
					
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
				If aLine[1] == "S03"
					
					cSitCof := aLine[2]
					nValCof := Val(aLine[5])
					
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
				If aLine[1] == "S04"
					
					cSitCof := aLine[2]
					
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
				If aLine[1] == "S05"
					
					cSitCof := aLine[2]
					
					aLine := Split(oReader:ReadLine(), "|")
					If aLine[1] == "S07"
						
						nBsCof := Val(aLine[2])
						nPerCof := Val(aLine[3])
						
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
					If aLine[1] == "S09"
						aLine := Split(oReader:ReadLine(), "|")
					EndIf
				EndIf
			EndIf
			If aLine[1] == "T"
				
				nValCof := Val(aLine[2])
				
				aLine := Split(oReader:ReadLine(), "|")
				If aLine[1] == "T02"
				
					nBsCof := Val(aLine[2])
					nPerCof := Val(aLine[3])
					
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
				If aLine[1] == "T04"
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
			EndIf
			If aLine[1] == "NA"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "U"
				
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "UA"
				aLine := Split(oReader:ReadLine(), "|")
				If aLine[1] == "UA03"
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
			EndIf
			
			lProdFor := .F.
			SA5->(DbSeek(xFilial("SA5")+cCodigo))
			While SA5->(!EOF()) .AND. SA5->(A5_FILIAL+A5_FORNECE) == xFilial("SA5")+cCodigo
				If Alltrim(SA5->A5_CODPRF) == Upper(AllTrim(cProdForn))
					cProduto := SA5->A5_PRODUTO
					lProdFor := .T.
					Exit
				EndIf
				SA5->(DbSkip())
			EndDo
			
			If !lProdFor
				
				If !Empty(cNewProd := SmNextSeq("MV_CODPROD", "SB1"))
					aDados := {}
					aAdd(aDados,{"B1_CODPROD", cNewProd})
					aAdd(aDados,{"B1_DESCRI", cDesProFor})
					aAdd(aDados,{"B1_CODUM", cCodUM})
					If !Empty(cNCM)
						aAdd(aDados,{"B1_NCM", cNCM})
					EndIf
					If !Empty(cExTIPI)
						aAdd(aDados,{"B1_EX_NCM", cExTIPI})
					EndIf
					aAdd(aDados,{"B1_CODPRF", cProdForn})
					aAdd(aDados,{"B1_LOCAL", GetMV("MV_LOCALTX")})
					aAdd(aDados,{"B1_TE", GetMV("MV_TESTXT")})
					If !Empty(cProdANP)
						aAdd(aDados,{"B1_CODSIMP", cProdANP})
					EndIf
					If !Empty(cOrig)
						If cOrig == "1" // Estrangeira - Importação direta, exceto a indicada no código 6;
							cOrig := "2" // Estrangeira - Adquirida no mercado interno, exceto a indicada no código 7;
						ElseIf cOrig == "6" // Estrangeira - Importação direta, sem similar nacional, constante em lista da CAMEX e gás natural;
							cOrig := "7" // Estrangeira - Adquirida no mercado interno, sem similar nacional, constante em lista da CAMEX e gás natural.
						EndIf
						aAdd(aDados,{"B1_ORIGEM",cOrig})
					EndIf
					If !Empty(cCodFCI)
						aAdd(aDados,{"B1_FCICOD",cCodFCI})
					EndIf
					If nPerIPI > 0
						aAdd(aDados,{"B1_IPI", nPerIPI})
					EndIf
					If nPerPis > 0
						aAdd(aDados,{"B1_PPIS", nPerPis})
					EndIf
					If nPerCof > 0
						aAdd(aDados,{"B1_PCOFINS", nPerCof})
					EndIf
					
					cProduto := TrataItem(cProdForn,cCodigo,aDados,cArq,aErros)
				EndIf

				If Empty(cProduto)
					If lJob .And. !lNFeTransp
						aAdd(aErros,{cArq,IIF(cTipoNF $ "DB",STR0188,STR0188) +Space(1)+ cNomeFor +" [" +cCGC+"]"; //"Fornecedor " //"Cliente "###"Fornecedor"
											+IIF(cTipoNF $ "DB",STR0189,STR0189); //" sem cadastro de Produto X Fornecedor" //" sem cadastro de Produto X Fornecedor"###" sem cadastro de Produto X Fornecedor"
											+STR0190 +AllTrim(cProdForn) +".",STR0191}) //" para o código "#"Gere cadastro para esta relação." //" para o código "###"Gere cadastro para esta relação."
					ElseIf lNFeTransp
						cMotivo  := STR0192//--"Cadastro Produto x Cliente" //"Cadastro Produto x Cliente"
						nNumDet	+= 1
						cDetalhe += Str(nNumDet,1)+"º " + STR0193 + STR0188 + " " + cNomeFor + STR0194 + STR0188 + STR0190 + AllTrim(cProdForn)+ CRLF //--"Erro: "#//--"Cliente "#//--" sem cadastro de Produto X"#//--"Cliente"#//--"para o código "  //"Erro: "###"Cliente "###" sem cadastro de Produto X "###"Cliente "###" para o código "
						aAdd(aErros, {cFile, cDetalhe, STR0026}) //"Verifique as informações da Nf-e." //"Verifique as informações da Nf-e."
					EndIf
					lProces := .F.
				EndIf
			EndIf
			
			SB1->(DbSetOrder(1))
			If SB1->( DbSeek(xFilial("SB1")+cProduto) )
				If !Empty(SB1->B1_CODCATE)
					cCatFin := SB1->B1_CODCATE
				EndIf
				
				cCodUM := SB1->B1_CODUM
				If SB1->B1_CONV > 0
					cSegUni := SB1->B1_SEGUM
					// Caso a unidade de medida do documento de entrada esteja igual a segunda unidade de medida do cadastro do produto
					// Deverá realizar a conversão inversa da quantidade					
					If AllTrim(Upper(cCodUM)) ==  AllTrim(Upper(SB1->B1_SEGUM))
						nQtdSegUni := nQuant
						If AllTrim(Upper(SB1->B1_TIPCONV)) == "M"
							nQuant := Round(nQtdSegUni/SB1->B1_CONV,5)
						Else
							nQuant := Round(nQtdSegUni*SB1->B1_CONV,5)
						EndIf
						
					Else
					// Caso a unidade de medida do documento de entrada esteja igual ou diferente do unidade do cadastro do produto
					// Manterá o valor da quantidade que veio do documento de entrada e converte o valor da segunda unidade de medidia de acordo 
					// com a conversao no cadastro do produto
						If AllTrim(Upper(SB1->B1_TIPCONV)) == "M"
							nQtdSegUni := Round(nQuant*SB1->B1_CONV,5)
						Else
							nQtdSegUni := Round(nQuant/SB1->B1_CONV,5)
						EndIf
					EndIf
					
				Else
					cSegUni := ""
					nQtdSegUni := 0
				EndIf

			EndIf
			
			aDI := {{ "NDI", cNDI },;
					{ "DTEMI", dDTEMIDI },;
					{ "LOCEMB", cLOCEMB },;
					{ "UFDESEM", cUFDESEM },;
					{ "DTDESEM", dDTDESEM },;
					{ "NADIC", nNADIC },;
					{ "VDESADU", nVDESADU },;
					{ "IOF", nIOF },;
					{ "BC", nBC },;
					{ "VII", nVII } }
			
			aAdd(aCpoSD1,{xFilial("SD1")													,; //[1]Filial
								cCGC														,; //[2]CGC
								cProdForn													,; //[3]Código do produto do Fornecedor
								cDesProFor													,; //[4]Descrição do produto do Fornecedor
								PadL(cItem, TamSX3("D1_ITEM")[1], "0")						,; //[5]Item
								cProduto													,; //[6]Produto
								cCodUM 														,; //[7]Unidade de Medida
								nQuant														,; //[8]Qtde
								nPrecUni													,; //[9]Vlor Unitário
								cCFOP														,; //[10]CFOP
								cCodigo														,; //[11]Forncedor
								cDoc														,; //[12]Documento
								cSerie														,; //[13]Serie
								nFretItem													,; //[14]Valor Frete
								nDespItem							   						,; //[15]Valor Despesa
								nSegItem													,; //[16]Valor Seguro
								nDescItem													,; //[17]Valor Desconto
								Round(nQuant * nPrecUni, 2)									,; //[18]Vlor Total		
								cPedido														,; //[19]Pedido do Cliente
								cLote														,; //[20]Lote
								dDtFabri													,; //[21]Data de Fabricacao
								dDtValid													,; //[22]Data de Validade
								cItemPed													,; //[23]Item do Pedido
								""       													,; //[24]TES
								""															,; //[25]CFOP ENTRADA
								cCatFin														,; //[26]Categoria
								cSegUni                                                     ,; //[27]Segunda Unidade de Medida
								nQtdSegUni													,; //[28]Segunda Quantidade do item
								cCodFCI                                   					,; //[29]Codigo FCI
								aDI															}) //[30]Dados do DI
								
			aAdd(aImpostos, {	{"IT_ALIQIPI",	nPerIPI}	,; //[1]
								{"IT_ALIQICM",	nPerICMS}	,; //[2]
								{"IT_BASEIPI",	nBsIPI}		,; //[3]
								{"IT_BASEICM",	nBsICMS}	,; //[4]
								{"IT_ALIQSOL",	nPerICMSST}	,; //[5]
								{"IT_VALSOL",	nValICMSST}	,; //[6]
								{"IT_BASESOL",	nBsICMSST}	,; //[7]
								{"IT_BASEISS",	nBsISS}		,; //[8]
								{"IT_ALIQISS",	nPerISS}	,; //[9]
								{"IT_VALISS",	nValISS}	,; //[10]
								{"IT_ALIQINS",	nPerINSS}	,; //[11]
								{"IT_VALINS",	nValINSS}	,; //[12]
								{"IT_ALIQIRR",	nPerIRR}	,; //[13]
								{"IT_VALIRR",	nValIRRF}	,; //[14]
								{"IT_ALIQCSL",	nPerCSLL}	,; //[15]
								{"IT_VALCSL",	nValCSLL}	,; //[16]
								{"IT_BASECSL",	nBsCSLL}	,; //[17]
								{"IT_VALIPI",	nValIPI}	,; //[18]
								{"IT_VALICM",	nValICMS}	,; //[19]
								{"IT_VALPIS",	nValPIS}	,; //[20]
								{"IT_BASEPIS",	nBsPIS}		,; //[21]
								{"IT_ALIQPIS",	nPerPis}	,; //[22]
								{"IT_VALCOF",	nValCof}	,; //[23]
								{"IT_BASECOF",	nBsCof}		,; //[24]
								{"IT_ALIQCOF",	nPerCof}	,; //[25]
								{"IT_VALICSN",	nValICSN}	,; //[26]
								{"IT_ICMSDIF",	nValICMDif}	,; //[27]
								{"IT_DESCONTO",	nDescItem}	,; //[28]
								{"IT_DESPESA",	nDespItem}	,; //[29]
								{"IT_FRETE",	nFretItem}	,; //[30]
								{"IT_SEGURO",	nSegItem}	}) //[31]
			
			aAdd(aSituacao, {	{"D1_CSTPIS",	cSitPis}	,; //[1]
								{"D1_CSTCOF",	cSitCof}	,; //[2]
								{"D1_CSTIPI",	cSitIPI}	,; //[3]
								{"D1_CSOSN",	cCSOSN}		,; //[4]
								{"D1_CLASFIS",	cClasFis}	}) //[5]
			
			nPerPis    := 0
			nPerCof    := 0
			nPerIPI    := 0
			nBsCof     := 0
			nBsCSLL    := 0
			nBsICMS    := 0
			nBsICMSST  := 0
			nBsIPI     := 0
			nBsPIS     := 0
			nPerCSLL   := 0
			nPerICMS   := 0
			nPerICMSST := 0
			nPerINSS   := 0
			nPerIRR    := 0
			nPerISS    := 0
			nValCof    := 0
			nValCSLL   := 0
			nValICMS   := 0
			nValICMDif := 0
			nValICSN   := 0
			nValINSS   := 0
			nValIPI    := 0
			nValIRRF   := 0
			nValISS    := 0
			nValPIS    := 0
			nBsISS     := 0
			nValICMSST := 0
			nPRedICM   := 0
			cPedido  := ""
			cLote    := ""
			dDtFabri := StoD("")
			dDtValid := StoD("")
			cItemPed := ""
			cCatFin  := ""
			cCodFCI  := ""
			cSitPis    := ""
			cSitCof    := ""
			cSitIPI    := ""
			cClasFis   := ""
			cCSOSN     := ""
			
		EndDo
		If aLine[1] == "W"
			aLine := Split(oReader:ReadLine(), "|")
			If aLine[1] == "W02"
				
				nTotBcICM  := Val(aLine[2])
				nTotICMS   := Val(aLine[3])
				nTotBcICST := Val(aLine[5])
				nTotICMST  := Val(aLine[6])
				nValProd   := Val(aLine[7])
				nValFrete  := Val(aLine[8])
				nValSeg    := Val(aLine[9])
				nValDesc   := Val(aLine[10])
				nTotIPI    := Val(aLine[12])
				nTotPIS    := Val(aLine[13])
				nTotCOF    := Val(aLine[14])
				nValOutro  := Val(aLine[15])
				nValTot    := Val(aLine[16])
				nTotTax    := Val(aLine[16])
				
				aLine := Split(oReader:ReadLine(), "|")
				If aLine[1] == "W04c"
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
				If aLine[1] == "W04e"
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
				If aLine[1] == "W04g"
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
			EndIf
			If aLine[1] == "W17"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "W23"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
		EndIf
		If aLine[1] == "X"
		
			Do Case 
				Case AllTrim(aLine[2]) == "0" //0- Por conta do emitente
					cTipoFrete := "1"
				Case AllTrim(aLine[2]) == "1" //1- Por conta do destinatário/remetente
					cTipoFrete := "2"
				Case AllTrim(aLine[2]) == "2" //2- Por conta de terceiros
					cTipoFrete := "2"			
				Case AllTrim(aLine[2]) == "9" //9- Sem frete
					cTipoFrete := ""
			End Case
			
			aLine := Split(oReader:ReadLine(), "|")
			If aLine[1] == "X03"				
				aLine := Split(oReader:ReadLine(), "|")
				If aLine[1] == "X04"
				
					cCNPJTran := aLine[2]
					
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
				If aLine[1] == "X05"
					
					cCNPJTran := aLine[2]
					
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
			EndIf
			If aLine[1] == "X11"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "X18"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			While aLine[1] == "X22"
				aLine := Split(oReader:ReadLine(), "|")
			EndDo
			If aLine[1] == "X25a"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "X25b"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			While aLine[1] == "X26"
				
				nQtdVol    := Val(aLine[2])
				cEspVol    := cValToChar(aLine[3])
				cMarca     := Left(aLine[4], 20)
				nPesoLiq   := Val(aLine[6])
				nPesoBruto := Val(aLine[7])
				
				aLine := Split(oReader:ReadLine(), "|")
				If aLine[1] == "X33"
					aLine := Split(oReader:ReadLine(), "|")
				EndIf
			EndDo
		EndIf
		If aLine[1] == "Y"
			aLine := Split(oReader:ReadLine(), "|")
			If aLine[1] == "Y02"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			While aLine[1] == "Y07"
			
				nTotDup += Val(aLine[4])
				
				aLine := Split(oReader:ReadLine(), "|")
			EndDo
		EndIf
		If aLine[1] == "YA"
			aLine := Split(oReader:ReadLine(), "|")
			If aLine[1] == "YA04"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
		EndIf
		If aLine[1] == "Z"
			cMsgNota := aLine[3]
			aLine := Split(oReader:ReadLine(), "|")
			If aLine[1] == "Z04"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "Z07"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "Z10"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
		EndIf
		If aLine[1] == "ZA"
			aLine := Split(oReader:ReadLine(), "|")
		EndIf
		If aLine[1] == "ZB"
			aLine := Split(oReader:ReadLine(), "|")
		EndIf
		If aLine[1] == "ZC"
			aLine := Split(oReader:ReadLine(), "|")
			If aLine[1] == "ZC04"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
			If aLine[1] == "ZC10"
				aLine := Split(oReader:ReadLine(), "|")
			EndIf
		EndIf
	EndIf
	
	If !Empty(cCNPJTran)
		SA1->(DbSetOrder(3))
		cCNPJTran := IIF(Len(cCNPJTran) == 11, Transform(cCNPJTran, "@R 999.999.999-99"), Transform(cCNPJTran,"@R 99.999.999/9999-99"))
		If SA1->(DbSeek(xFilial("SA1")+cCNPJTran))
			cCodTransp := SA1->A1_PESSOA
		ElseIf Len(cCNPJTran) > 0
			aAdd(aErros,{cArq, STR0202 + cCNPJTran + STR0203}) //"Transportadora CNPJ: "#"não encontrada no cadastro de pessoa"
			lProces := .F.
		EndIf
	EndIf
	
	AADD(aCpoSF1,{cCGC											,; //[1]CGC
				cDoc											,; //[2]Numero do Documento
				cSerie 											,; //[3]Serie
				cCodigo											,; //[4]Fornecedor
				cNomeFor										,; //[5]Nome do Fornecedor
				IIF(cTipoNF == "N","1","")						,; //[6]Tipo da Nota
				cCodTransp										,; //[7]Codigo da Transportadora
				cTipoFrete										,; //[8]Tipo de Frete
				nPesoBruto										,; //[9]Peso Bruto
				nPesoLiq										,; //[10]Peso Liquido
				"SPED"											,; //[11]Especie
				cMarca											,; //[12]Marca
				nQtdVol											,; //[13]Qtd.Volume
				cMsgNota										,; //[14]Mensagem Nota
				cEspVol											,; //[15]Especie Vol.
				IIF(lTransmite, dDataBase, dDtEmi)				,; //[16]Data de Emissão
				nValFrete 										,; //[17]Valor Frete
				nValSeg											,; //[18]Valor Seguro
				nValOutro										,; //[19]Valor Despesas
				nValDesc										,; //[20]Valor Desconto
				nValProd										,; //[21]Valor Mercadoria
				cUF												,; //[22]Estado de emissao da NF
				IIF(lTransmite, "1", "2")						,; //[23]Formulario proprio
				AllTrim(cArq)									,; //[24]Arquivo importado
				If(cTipoNF <> "N",cTipoNF," ")					,; //[25]Status
				Right(AllTrim(cIDNFe),44)						,; //[26]Chave de Acesso da NF
				cVersao											,; //[27]Versão
				IIf(!lJob,cUserName,"")							,; //[28]Usuario na importacao
				dDataBase										,; //[29]Data importacao do XML
				SubStr(Time(),1,5)								,; //[30]Hora importacao XML
				cCodNfe											}) //[31]Codigo Ver.NF-e
				
	aAdd(aImpostos, {	{"NF_VALIPI",	nTotIPI}	,; //[1]
						{"NF_BASEICM",	nTotBcICM}	,; //[2]
						{"NF_VALICM",	nTotICMS}	,; //[3]
						{"NF_BASESOL",	nTotBcICST}	,; //[4]
						{"NF_VALSOL",	nTotICMST}	,; //[5]
						{"NF_VALPIS",	nTotPIS}	,; //[6]
						{"NF_VALCOF",	nTotCOF}	,; //[7]
						{"NF_FRETE",	nValFrete}	,; //[8]
						{"NF_SEGURO",	nValSeg}	,; //[9]
						{"NF_DESPESA",	nValOutro}	,; //[10]
						{"NF_DESCONTO",	nValDesc}	,; //[11]
						{"NF_TOTTAX",	nTotTax}	,; //[12]
						{"NF_VALMERC",	nValProd}	,; //[13]
						{"NF_BASEDUP",	nTotDup}	,; //[14]						
						{"NF_TOTAL",	nValTot}	}) //[15]
EndDo


oReader:Close()

If !(lNFTS .OR. lNFSe)
	If lProces
		//Verifica o vinculo com o pedido de compra
		lPedido := PedidoNfe(@aCpoSF1,@aCpoSD1,aErros,cArq)
		lProces := lPedido
		If lPedido
			FwMSGRun(, {|| lProces := M2M040Dlg("SF1", 0, 3, aCpoSF1, aCpoSD1, .T., aImpostos, aSituacao) }, "Registrando dados da nota...")
		EndIf
	EndIf
	
	If !Empty(aErros)
		Aviso(STR0176,aErros[1][2],{"OK"},2,"ProcXml")
	EndIf
	
	aErros := {}
	
	If lProces .And. !SmIsHtml()
		MoveFile(cDirLay+DIRALERTXT+cArq, cDirLay+DIRALERTXT+DIRLIDOTXT+cArq)
	EndIf
ElseIf MsgYesNo("Deseja mover o arquivo para a pasta de TXT importados?")
	MoveFile(cDirLay+DIRALERTXT+cArq, cDirLay+DIRALERTXT+DIRLIDOTXT+cArq)
EndIf
RestArea(aArea)
Return

/*/{Protheus.doc} FindPessoa
Função utilizada para encontrar pessoa da importação TXT.

@author Paulo Barbosa
@since 12/04/2016
/*/
Static Function FindPessoa(cCGC, cPais, cNomeFor, cFantFor, lTransmite)
Local aResult
Local aHeader
Local uRet
Local cSelEmpr 	 := ""
Local nAux		 := 0
Local aOpc		 := {}
Local nDesPosici := 2 //Desmarca a seleção do arquivo posicionado
Local nOpca      := 0
Local nCount     := 0
Local aArrayDir  := {}
Local oOk        := LoadBitmap( GetResources(), "LBOK")
Local oNo        := LoadBitmap( GetResources(), "LBNO")
Local oBrw
Local oDlg
Local oCodPes
Local cCodPes    :=Space(6)
Local olblPes
Local olblNam
Local aArea      := GetArea()

If !lTransmite
	cCGC := IIF(Len(cCGC) == 11, Transform(cCGC, "@R 999.999.999-99"), Transform(cCGC,"@R 99.999.999/9999-99"))
	
	IF Empty(JustChars(cCGC, "0123456789"))
		aResult := {}
		XSELECT #(A1_PESSOA), #(A1_NOME), #(A1_NREDUZ) ;
			FROM (TAB SA1 WHERE A1_FILIAL == ?xFilial("SA1")? ;
							.And. A1_NOME >= ?XML_NOME1? ;
							.And. A1_NOME <= ?XML_NOME2? ;
							.And. A1_PAIS == ?XML_PAIS? ;
					ORDER 2) ;
			PARAMS { { "XML_NOME1", cNomeFor } ;
					,{ "XML_NOME2", cNomeFor+CHR(254) } ;
					,{ "XML_PAIS", cPais } ;
					} ;
		PROC (aAdd(aResult, aLine))
		
		IF !empty(cFantFor)
			XSELECT #(A1_PESSOA), #(A1_NOME), #(A1_NREDUZ) ;
				FROM (TAB SA1 WHERE A1_FILIAL == ?xFilial("SA1")? ;
								.And. A1_NREDUZ >= ?XML_FANT1? ;
								.And. A1_NREDUZ <= ?XML_FANT2? ; 
								.And. A1_PAIS == ?XML_PAIS? ;
						ORDER 4) ;
				PARAMS { { "XML_FANT1", cFantFor } ;
						,{ "XML_FANT2", cFantFor } ;
						,{ "XML_PAIS", cPais } ;
						} ;
			PROC (aAdd(aResult, aLine))
		EndIf
		
		If Len(aResult) == 0
			XSELECT #(A1_PESSOA), #(A1_NOME), #(A1_NREDUZ) ;
				FROM (TAB SA1 WHERE A1_FILIAL == ?xFilial("SA1")? ;
								.And. A1_PAIS == ?XML_PAIS? ;
						) ;
				PARAMS { { "XML_PAIS", cPais } } ;
			PROC (aAdd(aResult, aLine))
		EndIf
		
		If Len(aResult) > 0
			aHeader := ArrSetHead("SA1", {"A1_PESSOA", "A1_NOME", "A1_NREDUZ"} )
			uRet := ShowSet(aResult, aHeader)
			If Len(uRet) > 0
				uRet := Posicione("SA1", 1, uRet[1], "A1_PESSOA")
			Else
				uRet := ""
			EndIf
		EndIf
	Else
		aResult := {}
		XSELECT #(A1_PESSOA), #(A1_NOME), #(A1_NREDUZ) ;
			FROM (TAB SA1 WHERE A1_FILIAL == ?xFilial("SA1")? ;
							.And. A1_CGC == ?CGC? ;
					) ;	
			PARAMS { { "CGC", cCGC } } ;
		PROC (aAdd(aResult, aLine))
		If Len(aResult) <= 1
			uRet := Posicione("SA1", 3, cCGC, "A1_PESSOA")
		Else
			For nAux := 1 to Len(aResult)
				cSelEmpr += Str(nAux) + " - " + Alltrim(aResult[nAux][1]) + " - " + Alltrim(aResult[nAux][2]) + " - " + AllTrim(aResult[nAux][3]) + Chr(13) + Chr(10)
				AADD(aOpc,  Str(nAux))
			Next nAux
			cSelEmpr += Chr(13) + Chr(10)
			nAux :=0
			While nAux ==0
				nAux := Aviso("Conflito entre empresas",  cSelEmpr, aOpc,,"Selecione abaixo a empresa correta.",,,,,1)
			EndDo
			uRet := aResult[nAux][1]		
		EndIf
	EndIf
Else

	uRet := ""
	
	DEFINE MSDIALOG oDlg FROM 0,0  TO 100,300 TITLE STR0289 PIXEL
	
	@ 13,10 SAY olblPes VAR STR0089 Of oDlg SIZE 150,30 PIXEL
	@ 20,10 MSGET oCodPes VAR cCodPes Picture "@!" Valid !Vazio(cCodPes).And.(ExistCpo("SA1",cCodPes)).And. VldPessoaTp(cCodPes,"F","1") SIZE 10, 10 OF oDlg PIXEL HASBUTTON
	@ 20,50 SAY olblNam VAR POSICIONE("SA1",1,cCodPes,"A1_NOME") Of oDlg SIZE 150,30 PIXEL
	
	FstLookUp("SAO", cCodPes, oCodPes)
	
	DEFINE SBUTTON FROM 35,120 TYPE 1 ACTION ( nOpc:=0, uRet := cCodPes, oDlg:End() ) ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	cNomeFor := POSICIONE("SA1", 1, cCodPes, "A1_NOME")
	cFatFor  := POSICIONE("SA1", 1, cCodPes, "A1_NREDUZ")
	cCGC     := POSICIONE("SA1", 1, cCodPes, "A1_CGC")
	cPais    := POSICIONE("SA1", 1, cCodPes, "A1_PAIS")

EndIf

RestArea(aArea)
Return uRet

/*/{Protheus.doc} ExecutaTXT
@author Mateus Boiani
Realize importação de arquivo TXT
@since 12/07/2016
/*/
Static Function ExecutaTXT(cLinha, cArq, lJob, lNFSe)
Local aDados		:= {}
Local cCodigo		:= ""
Local cSerie		:= ""
Local cDoc			:= ""
Local cCodProd	:= ""
Local cCodUM		:= ""
Local cSegUni		:= ""
Local cIM			:= ""
Local cNFSE		:= ""
Local lContinua 	:= .T.
Local lRetem		:= .F.
Local aDadosSD1 	:= {}
Local aDadosSF1 	:= {}
Local aDI			:= {}
Local nValISS 	:= 0
Local nAliqIss 	:= 0
Local cRazao		:= ""
Local cCGC			:= ""
Local cServ		:= ""

DEFAULT lNFSe := .F.

If lNFSe
	cIM := ALLTRIM(SUBSTR(cLinha, 2, 8))
	cNFSE := "0" + ALLTRIM(SUBSTR(cLinha, 10, 8))
	cServ := ALLTRIM(SUBSTR(cLinha, 517    ))
	lContinua := FornecIM(cIM, @cRazao, @cCGC, @cCodigo, cServ)
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 45 ,  3))) //[01] Série Doc
	AADD(aDados, "0"+ALLTRIM(SUBSTR(cLinha,10,8))) //[02] Número Doc
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 18 ,  8))) //[03] data da prestação dos serviços no formato AAAAMMDD
	AADD(aDados, ""								   ) //[04] data de cancelamento
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 79 , 15))) //[05] valor dos serviços
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 94 , 15))) //[06] valor das deduções
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 114,  4))) //[07] aliquota iss
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 118, 15))) //[08] valor do ISS
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 148,  1))) //[09] ISS Retido? (s/n)
	AADD(aDados, "3"  							   ) //[10] Identificador do CGC (1 - CPF, 2 - CNPJ, 3 - CPF não informado)
	AADD(aDados, cCGC					   			   ) //[11] CPF/CNPJ do prestador
	AADD(aDados, cIM								   ) //[12] Inscrição Municipal do Prestador
	AADD(aDados, cRazao							   ) //[13] Razão Social do Prestador
	AADD(aDados, ""								   ) //[14] Tipo do endereço do prestador (rua, av...)
	AADD(aDados, ""								   ) //[15] Endereço do prestador
	AADD(aDados, ""								   ) //[16] Nº do Endereço Prestador
	AADD(aDados, ""								   ) //[17] Complemento do Endereço do Prestador
	AADD(aDados, ""								   ) //[18] Bairro do Endereço do Prestador
	AADD(aDados, ""								   ) //[19] Cidade do Prestador
	AADD(aDados, ""								   ) //[20] UF do Prestador
	AADD(aDados, ""								   ) //[21] CEP do prestador
	AADD(aDados, ""								   ) //[22] E-mail do Prestador
	AADD(aDados, "0"								   ) //[23] ISS Recolhido
	AADD(aDados, cServ							   ) //[24] Descrição do serviços (até o final da linha)
Else
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 26 ,  5))) //[01] Série Doc
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 31 , 12))) //[02] Número Doc
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 43 ,  8))) //[03] data da prestação dos serviços no formato AAAAMMDD
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 409,  8))) //[04] data de cancelamento
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 437, 15))) //[05] valor dos serviços 
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 452, 15))) //[06] valor das deduções
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 476,  4))) //[07] aliquota iss
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 480, 15))) //[08] valor do ISS
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 495,  1))) //[09] ISS Retido? (s/n)
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 496,  1))) //[10] Identificador do CGC (1 - CPF, 2 - CNPJ, 3 - CPF não informado)
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 497, 14))) //[11] CPF/CNPJ do prestador
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 511,  8))) //[12] Inscrição Municipal do Prestador
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 519, 75))) //[13] Razão Social do Prestador
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 594,  3))) //[14] Tipo do endereço do prestador (rua, av...)
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 597, 50))) //[15] Endereço do prestador
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 647, 10))) //[16] Nº do Endereço Prestador
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 657, 30))) //[17] Complemento do Endereço do Prestador
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 687, 30))) //[18] Bairro do Endereço do Prestador
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 717, 50))) //[19] Cidade do Prestador
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 767,  2))) //[20] UF do Prestador
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 769,  8))) //[21] CEP do prestador
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 777, 75))) //[22] E-mail do Prestador
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 869, 15))) //[23] ISS Recolhido
	AADD(aDados, ALLTRIM(SUBSTR(cLinha, 884    ))) //[24] Descrição do serviços (até o final da linha)
EndIf

IF !lContinua
	SmHELP(2, "IMPORT", "Não foi possível importar o arquivo selecionado", "Por favor, verifique o arquivo texto em execução")
EndIF

If EMPTY(aDados[4]) .OR. MsgYesNo("A Nota " + aDados[1] + aDados[2] +;
							" possui uma Data de Cancelamento. Prosseguir com a inclusão ?")
	
Else
	lContinua := .F.
EndIf

If lContinua .AND. EMPTY(cCodigo)
	cCodigo    := FindPessoa(aDados[11], "1058", aDados[13], "", .F.)
EndIF

If lContinua .AND. EMPTY(cCodigo)
	SmHELP(2, "FORNEC", "Fornecedor " + aDados[13] + " CPF/CNPJ: " + aDados[11]+". Não encontrado.", "Por favor, cadastre um Fornecedor com este CPF/CNPJ")
	lContinua := .F.
EndIF

If lContinua
	cSerie := RIGHT(aDados[1],3)
	cDoc	:= RIGHT(aDados[2],9)
	If EMPTY(cSerie)
		cSerie := LEFT(aDados[2],3)
	EndIf
	If cDoc == REPLICATE("0" , 9 ) .AND. !EMPTY(cNFSE)
		cDoc := cNFSE
	EndIf
	aDados[3] := RIGHT(aDados[3],2) + "/" + SUBSTR(aDados[3],5,2) + "/" + LEFT(aDados[3],4)
	nValISS := VAL(aDados[8]) / 100
	nAliqIss := VAL(aDados[7]) / 100
	nValMerc := VAL(aDados[5])/100
	lRetem := aDados[9] == "S"
	AADD(aDadosSF1,{	aDados[11],;					//[1]CGC
						cDoc,;							//[2]Numero do Documento
						cSerie,;						//[3]Serie
						cCodigo,;						//[4]Fornecedor
						aDados[13],;					//[5]Nome do Fornecedor
						"1",;							//[6]Tipo da Nota
						"",;							//[7]Codigo da Transportadora
						"",;							//[8]Tipo de Frete
						"",;							//[9]Peso Bruto
						"",;							//[10]Peso Liquido
						"RPS",;						//[11]Especie
						"",;							//[12]Marca
						0,;								//[13]Qtd.Volume
						"",;							//[14]Mensagem Nota
						"",;							//[15]Especie Vol.
						CTOD(aDados[3]),;				//[16]Data de Emissão
						0,;								//[17]Valor Frete
						0,;								//[18]Valor Seguro
						0,;								//[19]Valor Despesas
						VAL(aDados[6])/100,;			//[20]Valor Desconto
						nValMerc,;						//[21]Valor Mercadoria
						aDados[20],;					//[22]Estado de emissao da NF
						"2",;							//[23]Formulario proprio
						Alltrim(cArq),;				//[24]Arquivo importado
						" ",;	 						//[25]Status
						"",; 							//[26]Chave de Acesso da NF
						"",; 							//[27]Versão
						IIf(!lJob,cUserName,""),;	//[28]Usuario na importacao
						dDataBase,;					//[29]Data importacao do XML
						SubStr(Time(),1,5),;			//[30]Hora importacao XML
						"",;							//[31]Codigo Ver.NF-e
						nValISS})						//[32]Valor do ISS
	
	If VerificaPK(xFilial("SF1") + cDoc + cSerie + cCodigo + "1")
		cCodProd := SelectProduct(aDados[24], lRetem)
	EndIf

	If EMPTY(cCodProd)
		lContinua := .F.
	EndIf
	IF lContinua
		cCodUM := POSICIONE("SB1",1,cCodProd,"B1_CODUM")
		cSegUni := POSICIONE("SB1",1,cCodProd,"B1_SEGUM")
		cB1TE	:= POSICIONE("SB1",1,cCodProd,"B1_TE")
		AADD(aDadosSD1,{	xFilial("SD1")				,; //[1]Filial
							aDados[11]						,; //[2]CGC
							""								,; //[3]Código do produto do Fornecedor
							aDados[24]						,; //[4]Descrição do produto do Fornecedor
							"01"							,; //[5]Item
							cCodProd						,; //[6]Produto
							cCodUM 						,; //[7]Unidade de Medida
							1								,; //[8]Qtde
							VAL(aDados[5])/100			,; //[9]Vlor Unitário
							""								,; //[10]CFOP
							cCodigo						,; //[11]Forncedor
							cDoc							,; //[12]Documento
							cSerie							,; //[13]Serie
							0								,; //[14]Valor Frete
							0								,; //[15]Valor Despesa
							0								,; //[16]Valor Seguro
							VAL(aDados[6])/100			,; //[17]Valor Desconto
							nValMerc						,; //[18]Vlor Total		
							""								,; //[19]Pedido do Cliente
							""								,; //[20]Lote
							""								,; //[21]Data de Fabricacao
							""								,; //[22]Data de Validade
							""								,; //[23]Item do Pedido
							cB1TE     						,; //[24]TES
							""								,; //[25]CFOP ENTRADA
							""								,; //[26]Categoria
							cSegUni                     ,; //[27]Segunda Unidade de Medida
							0								,; //[28]Segunda Quantidade do item
							""		                     ,; //[29]Codigo FCI
							aDI								,; //[30]Dados da DI
							nValISS						,; //[31]Valor ISS
							nAliqIss						}) //[32]Aliquota ISS				
	EndIf
Else
	SmHelp(2, "IMPTXT", "Registro não importado", "Verifique a linha do registro: " + LEFT(cLinha,14))		
EndIF

If VerificaPK(xFilial("SF1") + cDoc + cSerie + cCodigo + "1") .AND. lContinua
	M2M040Dlg("SF1",0,3,aDadosSF1,aDadosSD1,.T.)
EndIf

Return

/*/{Protheus.doc} SelectProduct
Função utilizada para encontrar produto na importação TXT.

@author Mateus Boiani
@since 26/07/2016
/*/
Static Function SelectProduct(cDescri, lRetem)
Local cCodigo := ""
Local aProds  := {}
Local aDados	:= {}
Local nX		:= ""
Local cFiltro := ""
Local cRetem	:= ""
Local aArea 	:= GetArea()

DEFAULT lRetem := .F.

If lRetem
	cRetem := ". A NF possui retenção de ISS"
EndIf

DbSelectArea("SB1")
DbSetOrder(3)//B1_DESCRI+B1_CODPROD
aProds := split(cDescri," ")

If LEN(aProds) < 15
	For nX := 1 to LEN(aProds)
		If nX == LEN(aProds)
			cFiltro += "'" + UPPER(aProds[nX]) + "'" + " $ UPPER(B1_DESCRI) "
		Else
			cFiltro += "'" + UPPER(aProds[nX]) + "'" + " $ UPPER(B1_DESCRI) .OR."
		EndIf
	Next nX
EndIf

If !EMPTY(cFiltro)
	ApplyFilter("B1_FILIAL == '" + xFilial('SB1') + "' .and. B1_TIPO == '7' .AND. (" + cFiltro + ")")
Else
	ApplyFilter("B1_FILIAL == '" + xFilial('SB1') + "' .and. B1_TIPO == '7'")
EndIf

DbGoTop()

If EOF() .AND. !EMPTY(cFiltro)
	DbCloseArea()
	DbSelectArea("SB1")
	DbSetOrder(3)//B1_DESCRI+B1_CODPROD
	ApplyFilter("B1_FILIAL == '" + xFilial('SB1') + "' .and. B1_TIPO == '7'")
	DbGoTop()
EndIf

While !(EOF())
	AADD(aDados,{B1_CODPROD, B1_TE ,B1_DESCRI})
	DbSkip()
End

If !EMPTY(aDados)
	Aviso("Seleção de Produto",;
		("Por favor, selecione o Produto correspondente para o item: " + CRLF + CRLF + ALLTRIM(cDescri) + cRetem),;
		{"Ok"},3)
	aDados := ShowSet(aDados, { "Codigo", "TES","Descrição"}, "Selecione o produto", 2)
	If !EMPTY(aDados)
		cCodigo := aDados[1][1]
	Else
		SmHelp(2, "PRODS", "Nenhum registro selecionado", "")
	EndIf
Else
	SmHelp(2, "PRODS", "Nenhum produto do tipo Serviço localizado", "Por favor, cadastre um Produto para o item " + ALLTRIM(cDescri))
	cCodigo := ""
EndIf

RestArea(aArea)
Return cCodigo


Static Function ConvCFOP(nCfop)
Do Case
Case LEFT(nCfop,1) == "5"
	nCfop = "1" + RIGHT(nCfop,3)
Case LEFT(nCfop,1) == "6"
	nCfop = "2" + RIGHT(nCfop,3)
Case LEFT(nCfop,1) == "7"
	nCfop = "3" + RIGHT(nCfop,3)
EndCase
Return nCfop

/*/{Protheus.doc} M2M030When
Valida modo edição de campos

@author jorge.oliveira
@since 30/11/2016
@version 1.0
/*/
Function M2M040When(cField,oGet,nLinha)

Local lRet	:= .T.
Local nPos	:= 0

If lRet .And. cField == "D1_DESPESA"

	nPos := aScan(oGet:aHeader,{|x| x[2] == "D1_CODPROD"})
	If nPos > 0
		
		//Produto preenchido
		If Empty(oGet:aCols[nLinha][nPos])
		
			lRet := .F.
	
		EndIf
		
	EndIf
	
EndIf

Return lRet

/*/{Protheus.doc} FornecIM
Função utilizada para encontrar o fornecedor na importação TXT.
@author Mateus Boiani
@since 13/01/2017
/*/
Static Function FornecIM(cIM, cRazao, cCGC, cCodigo, cServ)
Local lRet := !EMPTY(cIM)
Local aArea := {}
Local aAreaSA1 := {}
Local aFornecs := {}

If lRet
	aArea := GetArea()
	aAreaSA1 := SA1->(GetArea())
	
	DbSelectArea("SA1")
	DBSetOrder(17) //A1_FILIAL+A1_INSCRM
	DbGoTop()
	IF DbSeek(xFilial("SA1") + cIM) .AND. SA1->A1_FORNEC == "S" .AND. SA1->A1_EST == "SP"
		cRazao := ALLTRIM(SA1->A1_NOME)
		cCGC := DELCHAR(SA1->A1_CGC,{".","-","/"})
		cCodigo := SA1->A1_PESSOA
	Else
		DbSetOrder(1)
		DbGoTop()
		While !(EOF()) .AND. SA1->A1_FILIAL == xFilial("SA1") 
			If "50308" $ SA1->A1_COD_MUN .AND. SA1->A1_FORNEC == "S" .AND. SA1->A1_EST == "SP"
				AADD(aFornecs, {SA1->A1_PESSOA, SA1->A1_NOME, SA1->A1_CGC})
			EndIf
			SA1->(DbSkip())
		End
		lRet := !EMPTY(aFornecs)
		If lRet
			Aviso("Seleção de Fornecedor",("Por favor, selecione o Fornecedor correspondente para o serviço: " + CRLF + CRLF + cServ),{"Ok"},3)
			aFornecs := ShowSet(aFornecs, { "Codigo", "Nome", "CGC"}, "Selecione o Fornecedor", 2)
				If !EMPTY(aFornecs)
					cCodigo := aFornecs[1][1]
					cRazao := aFornecs[1][2]
					cCGC := aFornecs[1][3]
				Else
					SmHelp(2, "FORNEC", "Nenhum registro selecionado", "")
					lRet := .F.
				EndIf
		Else
			SmHELP(2, "NAOFORNEC", "Nenhum fornecedor cadastrado na cidade de SP",;
			"Para importar esse tipo de arquivo, é necessário cadastrar fornecedores com o campo Código do Municipio igual a 50308")
		EndIF
	EndIf
	RestArea(aAreaSA1)
	RestArea(aArea)
EndIF

Return lRet

/*/{Protheus.doc} VerificaPK
Impede a inclusão de NFe com mesma PK.
@author Mateus Boiani
@since 13/01/2017
/*/
Static Function VerificaPK(cChave)
Local lRet := .T.
Local aArea := GetArea()
Local aAreaSF1 := SF1->(GetArea())

DbSelectArea("SF1")
DBSetOrder(1)
DbGoTop()

IF DbSeek(cChave)
	lRet := .F.
	SmHelp(2, "", "Nota fiscal já importada", "Verifique a NFe de número " + SUBSTR(cChave,4,10))
EndIF

RestArea(aAreaSF1)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M040ImpFis

Função para importar os valores dos impostos contidos no arquivo TXT/XML de entrada, ignorando os calculos feitos pelo TES
Como não vou permitir que o Sistema recalcule os valores, a ordem em que os impostos são carregados não afeta o resultado

@param aImpostos, array, array contendo os impostos da nota. A ultima posição do array é reservada para os totais da nota.

@author Paulo Barbosa
@since 21/06/2017
@version 1.0
/*/
// -------------------------------------------------------------------
Function M040ImpFis(aImpostos, aSituacao)
Local nX, nY     := 0
Local nPosHead   := len(aImpostos)
Local nPos       := 0

Private n          := oGetDados:nAT
Private aHeader    := oGetDados:aHeader
Private aCols      := oGetDados:aCols

//preenche o cabeçalho.
For nY := 1 to len(aImpostos[nPosHead])
	//Alguns arquivos não tem o Frete/Seguro/Desconto/Despesa rateados nos itens.
	//Devemos deixar que o Sistema faça o rateio. 
	If aImpostos[nPosHead,nY,1] $ "NF_FRETE|NF_SEGURO|NF_DESCONTO|NF_DESPESA"
		MaFisAlt(aImpostos[nPosHead,nY,1], aImpostos[nPosHead,nY,2])
	Else
		MaFisLoad(aImpostos[nPosHead,nY,1], aImpostos[nPosHead,nY,2])
	EndIf
Next nY

//preenche os impostos dos itens
For nX := 1 to nPosHead - 1
	For nY := 1 to len(aImpostos[nX])
		//Podem existir casos onde o frete dos itens está zerado, e foi informado apenas no total da nota.
		//Caso o valor esteja zerado, não alteramos o valor, pois nesse ponto o Sistema já fez o rateio do frete total da nota.
		If !(aImpostos[nX, nY, 1] $ "IT_FRETE|IT_SEGURO|IT_DESCONTO|IT_DESPESA") .Or. aImpostos[nX, nY, 2] <> 0
			MaFisLoad(aImpostos[nX, nY, 1], aImpostos[nX, nY, 2], nX)
		EndIf
	Next nY
Next nX

For nX := 1 to len(aSituacao)
	For nY := 1 to len(aSituacao[nX])
		If aSituacao[nX, nY, 1] == "D1_CLASFIS" .And. !Empty(aSituacao[nX, nY, 1])
			nPos  := aScan(aHeader,{|x| x[2] == "D1_CLASFIS"})
			aCols[nX, nPos] := Substr(aCols[nX, nPos],1,1) + aSituacao[nX, nY, 2]
		Else
			nPos  := aScan(aHeader,{|x| x[2] == aSituacao[nX, nY, 1]})
			aCols[nX, nPos] := aSituacao[nX, nY, 2]
		EndIf
	Next nY
Next nX

Return