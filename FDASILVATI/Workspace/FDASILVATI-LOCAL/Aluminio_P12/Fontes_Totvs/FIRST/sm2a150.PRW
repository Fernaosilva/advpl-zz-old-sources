#INCLUDE "sm2a150.ch"
#include "Protheus.ch"
#include "sdic.ch"
#include "ISAMQry.ch"

Static lVencSys := .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2A150  ³ Autor ³ Daniel Matos          ³ Data ³ 09-10-2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Análise de Cotações                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ First                                                        ³±±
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
Function SM2A150(cAlias, nReg, nCallOpc)
Static nOption
Local lRet := .T.

PRIVATE aRelImp := MaFisRelImp("MT150",{"SC4"})

PRIVATE aRotina := menudef()	

//Abre o Video de Treinamento da rotina
If FindFunction("WizVideo")
	M2A150Video(.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona Registros                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC4")
dbSetOrder(1)

SMPergunte("M2A150")
bCodeF12 := SetKey( VK_F12 )
SetKey( VK_F12, { || Pergunte("M2A150", .T.)} ) 
nOption := mv_par01

If nCallOpc	== 4
	If (SC4->C4_FILIAL==xFilial("SC4") .And. SC4->C4_PRECO <> 0 .And. EMPTY(SC4->C4_NUMPED))
		lRet := M2A150Dlg("SC4","Cotação de Compras - ANALISE",nCallOpc)
	Else
		HELP(2,"","Não existem cotações para finalizar a análise","Verifique as Cotações atualizadas")	
	Endif	 
Else
	FiltM2A150()
	If !SC4->(Eof())
		mBrowse("SC4",STR0004,aRotina,,,,,) //"Cotação de Compras"
	Else
		HELP(2,"","Não existem cotações para finalizar a análise","Verifique as Cotações atualizadas")
		lRet := .F.
	Endif	
Endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura as condicoes de Entrada                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//EndFilBrw("SC4",aIndexSC1)

//dbSelectArea("SC4")
//dbClearFilter()
//RetIndex("SC4")

SetKey( VK_F12, bCodeF12 )

Return lRet

Static Function menudef()
Local aRotina    := {}
Local lAllMenu := FWIsAllMenu()

Aadd(aRotina,{ STR0001, "AxPesqui"	,1}) //"Pesquisar"
Aadd(aRotina,{ STR0002, "M2A150Dlg"	,2}) //"Visualizar"
Aadd(aRotina,{ STR0003, "M2A150Dlg"	,4})  //"Analise"
Aadd(aRotina,{ STR0034, "Pergunte('M2A150', .T.)"	,3})  //"Analise"
Aadd(aRotina,{ STR0035, "M2A150Filt",	5}) //"Filtro por Fornecedor"
					
If FindFunction("WizVideo") .Or. lAllMenu
	aAdd(aRotina, { STR0033,"M2A150Video(.T.)" ,3})	//"Vídeo de Treinamento"
EndIf

return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A150Video()
Faz chamada ao youtube abrindo o vídeo de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Rafael Machado
@since 24/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A150Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0032, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/h0PQSRjTItk"},;
			{"SHARE","http://www.youtube.com/watch?v=h0PQSRjTItk"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return


Function M2A150Dlg(cAlias,cTitle,nOpcx, aItems)
                                                         
Local aArqPro := {}    
Local nOpcA   := 0
Local oWnd	  := GetMainWnd()
Local cMsgs
Local aCpoBrw :=	{{ "TRB_PRODUT" ,, STR0007    			, "@!" },; //"Produto"
					 { "TRB_DESCRI" ,, STR0008  			, "@!" },; //"Descrição"
 					 { "TRB_CODUM" ,, "Und.Med."  			, "@!" },; 
					 { "TRB_SEGUM" ,, "Seg.Und.Med."		, "@!" },; 
					 { "TRB_QUANT"  ,, STR0009 			, "@E 99,999,999,999.99999" },; //"Quantidade"
 					 { "TRB_SQUANT"  ,, "Qt.Seg.UM"			, "@E 99,999,999,999.99999" },; 
					 { "TRB_QATU"   ,, STR0010     	, "@E 99,999,999,999.99999" }} //"Saldo Em Estoque"
Local cRotBkp
Local oMainApp
Local cFiltro
Local cJson
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)
Local lRet		:= .T.
Local aChaveItem 
Local cChaveItem 
Local nX
Local lWinner
Local aItens

Private oDlg
Private oOk := LoadBitMap(GetResources(), "LBTIK")
Private oNo := LoadBitMap(GetResources(), "LBNO")
Private cNomArq, cNomArq1, cNomArq2, cNomArqP, cNomArqP1
Private cMarca := GetMark()
Private cFiltIndex := CriaTrab( Nil,.F. )
Private cFiltIndex2 := CriaTrab( Nil,.F. )

DEFAULT aItems := {}

PRIVATE bRefresh := {|| Nil }
PRIVATE nDel:=0

FCriaArqPro()
FGravArqPro()

If Select("TRBP") > 0 .And. TRBP->(LastRec()) == 0
	If lRestCall
		Help(2, STR0028, "")//"ATENÇÃO"###"Não existem Cotações para o filtro informado!"###"&Ok"
	Else
		Aviso(STR0027,STR0028,{STR0029})//"ATENÇÃO"###"Não existem Cotações para o filtro informado!"###"&Ok"
	Endif	
	Return .F.
EndIf

FCriaArq()
FGravArq(nOpcx)

dbSelectArea("TRBP")
dbGoTop()

If !lRestCall
	// Faz o cálculo automático das dimensões
	aSize := MsAdvSize(,.F.,460)
	aObjects := {}
	AAdd( aObjects, { 100, 85, .T., .T.} )
	AAdd( aObjects, { 90, 93, .T., .T. } )
	
	aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj	:= MsObjSize( aInfo, aObjects )
	
	DEFINE MSDIALOG oDlg TITLE STR0011 From aSize[7],0 To aSize[6],aSize[5] Of oWnd PIXEL //"Análise de Cotação"
	
	oMainApp := GetMainApp()
	cRotBkp := oMainApp:cFunName
	oMainApp:cFunName := "SM2A150Dlg"
	oMark := MsSelect():New("TRBP","",,aCpoBrw,,cMarca,{ aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4] },,,)
	oMainApp:cFunName := cRotBkp
	
	oMark:OBROWSE:SetChange({ || {FProFor(TRBP->TRB_PRODUT, aItems), M2150BoxFor(aPosObj,nOpcX)}})
	
	If Len(aItems) > 0
		cFiltro := Join(aItems, " .And. ", {|aLine| "TRB_FORNEC != '" + aLine[1] + "'"})
		TRB->(ApplyFilter(cFiltro))
		While TRB->( ! EoF() )	
			TRB->TRB_MARK := ""		
			TRB->( dbSkip() )	
		EndDo
		TRB->(ApplyFilter())
	EndIf

	FProFor(TRBP->TRB_PRODUT, aItems)
	M2150BoxFor(aPosObj,nOpcX)
		
	ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||Iif(FVerMarca(),nOpcA:=1,nOpcA:=0),oDlg:End()},{||nOpcA:=0,oDlg:End()}))
Else
	TRB->(DbSetOrder(1)) // TRB_PRODUT+TRB_FORNEC
	aItens := oDados[#"analyzePurchaseQuotationItems"]
	If ValType(aItens) == "A" .And. Len(aItens) > 0
		// Desmarca todos os itens para utilizar os itens enviados pelo REST
		TRB->(DbGotop())
		While TRB->( ! EoF() )	
			TRB->TRB_MARK := ""		
			TRB->( dbSkip() )	
		EndDo
		For nX := 1 To Len(aItens)
			aChaveItem := oDados[#"analyzePurchaseQuotationItems"][nX][#"id"]
			aChaveItem := SmParentKey(aChaveItem,"analyzePurchaseQuotationItems")
			cChaveItem := Pad(aChaveItem[2],Len(TRB->TRB_PRODUT))+;
						  Pad(aChaveItem[3],Len(TRB->TRB_FORNEC))
			
			If TRB->(DbSeek(cChaveItem))
				lWinner := oDados[#"analyzePurchaseQuotationItems"][nX][#"winner"]
				If lWinner
					nOpcA := 1
				Endif	
				Reclock("TRB",.F.)
				TRB->TRB_MARK := If(lWinner, cMarca, "")
				//TRB->TRB_VENCED := If(lWinner, oDados[#"analyzePurchaseQuotationItems"][nX][#"supplierId"], "")
				MsUnlock()
			Else
				lRet := .F.
				Help(2,"ANALISE", "Item não encontrado para finalizar a análise da cotação", "")
			Endif
		Next
	Else
		Help(2,"ANALISE", "Itens não enviados para finalizar a análise da cotação", "")
		lRet := .F.
	Endif	

Endif	

If ( nOpcA ==1 )
	Begin Transaction
		cMsgs := FGrvPdc()
	End Transaction
	If Empty(cMsgs)
		lRet := .F.
		If !lRestCall
			Aviso(STR0030)
		Else
			Help(2,"ANALISE", STR0030, "")
		Endif	
	Else
		If !lRestCall
			MsgInfo(STR0031+cMsgs)
		Else
			cJson := '{ "purchaseOrder": ' + SmTrimJson(cMsgs) + '}'
			SmRestResponse(cJson)
		Endif
	EndIf
Else
	If lRestCall
		Help(2,"ANALISE", "Itens não encontrados para finalizar a análise da cotação, ou não houve vencedores", "")
	Endif	
EndIf

FiltM2A150()

//Se houver arquivo de trabalho, apaga arquivo e índices referentes
If Select("TRBP") > 0
	dbSelectArea("TRBP")
	dbCloseArea()

	Ferase(cNomArqP+GetDBExtension())
	Ferase(cNomArqP1+OrdBagExt())
EndIf

//Se houver arquivo de trabalho, apaga arquivo e índices referentes
If Select("TRB") > 0
	dbSelectArea("TRB")
	dbCloseArea()

	Ferase(cNomArq+GetDBExtension())
	Ferase(cNomArq1+OrdBagExt())
	Ferase(cNomArq2+OrdBagExt())
EndIf

Return lRet

Function M2150BoxFor(aPosObj,nOpcX)

Local aCpoBrw :=	{{ "TRB_MARK"   ,, " "     ,  " " 	},;
					 { "TRB_FORNEC" ,, STR0012 , "@!" 	},; //"Fornecedor"
					 { "TRB_NOME"   ,, STR0008 , "@!" 	},; //"Descrição"
					 { "TRB_NUMPRO" ,, STR0013 , "@!" 	},; //"Proposta"
					 { "TRB_CUSTO"  ,, STR0014 , "@E 99,999,999,999.99999" },; //"Custo"
					 { "TRB_DATA"   ,, STR0015 , "" 	},; //"Data"
					 { "TRB_PRAZO"  ,, STR0016 , "" 	},;	//"Prazo"
					 { "TRB_OBS"    ,, STR0017 , "@!" 	},; //"Observação"
					 { "TRB_ITEM"   ,, STR0018 , "@!" 	},; //"Item"
					 { "TRB_PRECO"  ,, STR0019 , "@E 99,999,999,999.99999" },; //"Preço"
					 { "TRB_VALICM" ,, STR0038 , "@E 99,999,999,999.99" },; //"Valor ICMS"
					 { "TRB_VALIPI" ,, STR0039 , "@E 99,999,999,999.99" },; //"Valor IPI"
					 { "TRB_VALFRE" ,, STR0037 , "@E 99,999,999,999.99" },; //"Valor Frete"
					 { "TRB_COND"   ,, STR0020 , "@!" 	},; //"Cond.Pagto"
					 { "TRB_TPFRE"  ,, STR0036 , "@!" 	},; //"Tipo Frete"
					 { "TRB_DESCRI" ,, STR0008 , "@!" 	}}  //"Descrição"
					 //{ "TRB_PRAZO2" ,, "Prazo2"     , "" }}

Local oMark					 
Local cRotBkp
Local oMainApp

oMainApp := GetMainApp()
cRotBkp := oMainApp:cFunName
oMainApp:cFunName := "SM2A150Dlg"
oMark := MsSelect():New("TRB","TRB_MARK",,aCpoBrw,,cMarca,{ aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4] },,,)
oMainApp:cFunName := cRotBkp

oMark:bAval               := { || Iif( nOpcX == 4, M2150Marca(cMarca,oMark),"") }
oMark:oBrowse:lhasMark    := .F.
oMark:oBrowse:lCanAllmark := .T.

oMark:oBrowse:Refresh(.T.)

If !Empty( cFiltIndex )
	Ferase( cFiltIndex+OrdBagExt() )
Endif

dbSelectArea( "TRB" )
Set Filter To 

CursorArrow()

Return Nil



Static Function FRefrMark()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Marca e desmarca os itens da lista                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local nxI

For nxI := 1 To Len(aArqPro)
   aArqPro[nxI,1] := !aArqPro[nxI,1]
Next

Return(aArqPro)



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M2150Custo³ Autor ³ Daniel A.M.Moreira    ³ Data ³09.10.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de calculo do custo de entrada de um item da cotacao  ³±±
±±³          ³de compra                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do SC8                                          ³±±
±±³          ³ExpN2: Item da funcao fiscal                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Custo de entrada convertido para o valor presente     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta funcao calcula o custo de entrada da cotacao consideran-³±±
±±³          ³do o valor presente caso haja parcelamento de pagamentos     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2150Custo(cAliasSC8,nItem)

Local nValIPI   := MaFisRet(1,"IT_VALIPI")
Local nValICM   := MaFisRet(1,"IT_VALICM")
Local nBasDup   := MaFisRet(1,"IT_TOTAL")

Local nBasIPI   := MaFisRet(,"NF_BASEIPI")
Local nBasICM   := MaFisRet(,"NF_BASEICM")
Local nRetFun   := nBasDup

If nBasIPI > 0
	nRetFun -= nValIPI
EndIf

If nBasICM > 0
	nRetFun -= nValICM
EndIf

Return( nRetFun )



Static Function FVerVenc()

Local lRecCus := .F.
Local lRecPrz := .F.
Local lRecCon := .F.
Local nRecCus := 0
Local nRecPrz := 0
Local nRecCon := 0
Local nRecno  := 0
Local nCusto  := 0
Local nPrazo  := 0
Local nVencto := 0
Local cCodPro := ""
Local nItem   := 0

dbSelectArea("TRB")
dbGoTop()
dbSetOrder(1)
While ( !Eof() )

	lRecCus := .F.
	lRecPrz := .F.
	lRecCon := .F.
	cCodPro := TRB->TRB_PRODUT
	nCusto  := TRB->TRB_CUSTO
	nPrazo  := TRB->TRB_PRAZO2
	aVencto := Condicao(TRB->TRB_CUSTO, TRB->TRB_COND,,dDataBase)
	nVencto := Len(aVencto)
	nRecCus := TRB->( Recno() )
	nRecPrz := TRB->( Recno() )
	nRecCon := TRB->( Recno() )	

	dbSelectArea("TRB")	
	While ( !Eof() .And. cCodPro == TRB->TRB_PRODUT )
				
		nItem++
		nRecno  := TRB->( Recno() )
										
		If nItem > 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Regra 1 - Menor Custo                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If TRB->TRB_CUSTO < nCusto
				nCusto  := TRB->TRB_CUSTO
				nRecCus := TRB->( Recno() )
				lRecCus := .T.
			ElseIf TRB->TRB_CUSTO > nCusto
				lRecCus := .T.
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Regra 2 - Prazo de Entrega                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If TRB->TRB_PRAZO2 < nPrazo
				nPrazo  := TRB->TRB_PRAZO2
				nRecPrz := TRB->( Recno() )
				lRecPrz := .T.
			ElseIf TRB->TRB_PRAZO2 > nPrazo
				lRecPrz := .T.
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Regra 3 - Condicao de Pagamento                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			aVencto := Condicao(TRB->TRB_CUSTO, TRB->TRB_COND,,dDataBase)			
			If Len(aVencto) > nVencto
				nVencto := Len(aVencto)
				nRecCon := TRB->( Recno() )
				lRecCon := .T.
			ElseIf Len(aVencto) < nVencto
				lRecCon := .T.			
			EndIf			
		EndIf					
	
		TRB->(dbSkip())
	EndDo
	
	Do Case
		Case lRecCus
			FMarkVen(nRecCus)
		Case lRecPrz
			FMarkVen(nRecPrz)
		Case lRecCon
			FMarkVen(nRecCon)
		OtherWise
			FMarkVen(nRecno)			
	End Case	
	
EndDo


Return Nil



Static Function FMarkVen(nRecno)

Local aAreTRB := {}

dbSelectArea("TRB")
aAreTRB:=GetArea()
TRB->( dbGoTo(nRecno) )
Reclock("TRB",.F.)
TRB->TRB_MARK := cMarca
TRB->TRB_VENCED := TRB->TRB_FORNEC
MsUnlock()

RestArea(aAreTRB)

Return Nil



Static Function FCriaArq
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Função para criar arquivo de trabalho                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aStru := {}

Aadd( aStru,{ "TRB_MARK"   ,"C",   2,0})
Aadd( aStru,{ "TRB_FORNEC" ,"C",   6,0})
Aadd( aStru,{ "TRB_PRODUT" ,"C",  15,0})
Aadd( aStru,{ "TRB_NUMCOT" ,"C",   6,0})
Aadd( aStru,{ "TRB_ITEM"   ,"C",   4,0})
Aadd( aStru,{ "TRB_NUMPRO" ,"C",   2,0})
Aadd( aStru,{ "TRB_NOME"   ,"C", 100,0})
Aadd( aStru,{ "TRB_QUANT"  ,"N",  14,5})
Aadd( aStru,{ "TRB_PRCUNI" ,"N",  14,5})
Aadd( aStru,{ "TRB_CUSTO"  ,"N",  14,5})
Aadd( aStru,{ "TRB_DATA"   ,"D",   8,0})
Aadd( aStru,{ "TRB_PRAZO"  ,"D",   8,0})
Aadd( aStru,{ "TRB_OBS"    ,"C",  30,0})
Aadd( aStru,{ "TRB_PRECO"  ,"N",  14,5})
Aadd( aStru,{ "TRB_COND"   ,"C",   3,0})
Aadd( aStru,{ "TRB_CONTAT" ,"C",  45,0})
Aadd( aStru,{ "TRB_CODCAT" ,"C",  10,0})
Aadd( aStru,{ "TRB_DESCRI" ,"C",  20,0})
Aadd( aStru,{ "TRB_PRAZO2" ,"N",   4,0})
Aadd( aStru,{ "TRB_NUMSC"  ,"C",   6,0})
Aadd( aStru,{ "TRB_ITEMSC" ,"C",   4,0})
Aadd( aStru,{ "TRB_VALFRE" ,"N",  14,2})
Aadd( aStru,{ "TRB_VALICM" ,"N",  14,2})
Aadd( aStru,{ "TRB_VALIPI" ,"N",  14,2})
Aadd( aStru,{ "TRB_TPFRE"  ,"C",   3,0})
Aadd( aStru,{ "TRB_VENCED" ,"C",   6,0})

cNomArq  := CriaTrab(aStru,.T.)
cNomArq1 := Subs(cNomArq,1,7)+"A"
cNomArq2 := Subs(cNomArq,1,7)+"B"

DbUseArea(.T.,,cNomArq,"TRB",.F.,.F.)
//Índice 1
IndRegua("TRB",cNomArq1,"TRB_PRODUT+TRB_FORNEC",,,OemToAnsi(STR0021)) //"Indexando Arquivo..."
//Índice 1
IndRegua("TRB",cNomArq2,"TRB_FORNEC+TRB_PRODUT",,,OemToAnsi(STR0021)) //"Indexando Arquivo..."
dbClearIndex()
dbSetIndex(cNomArq1+OrdBagExt())

Return Nil



Static Function FCriaArqPro
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Função para criar arquivo de trabalho                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aStru := {}

Aadd( aStru,{ "TRB_PRODUT" ,"C",  15,0})
Aadd( aStru,{ "TRB_DESCRI" ,"C",  100,0})
Aadd( aStru,{ "TRB_CODUM" ,"C",  2,0})
Aadd( aStru,{ "TRB_SEGUM" ,"C",  2,0})
Aadd( aStru,{ "TRB_QUANT"  ,"N",  14,2})
Aadd( aStru,{ "TRB_SQUANT" ,"N",  14,2})
Aadd( aStru,{ "TRB_QATU"   ,"N",  14,2})

cNomArqP  := CriaTrab(aStru,.T.)
cNomArqP1 := Subs(cNomArqP,1,7)+"A"

DbUseArea(.T.,,cNomArqP,"TRBP",.F.,.F.)
//Índice 1
IndRegua("TRBP",cNomArqP1,"TRB_PRODUT",,,OemToAnsi(STR0021)) //"Indexando Arquivo..."

dbClearIndex()
dbSetIndex(cNomArqP1+OrdBagExt())

Return Nil



Static Function M2150Marca(cMarca,oMark)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Função para marcar arquivo de trabalho e objeto           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local lMarca  := Iif( TRB->TRB_MARK <> cMarca, .T., .F.)
Local lValMak := Iif( TRB->TRB_MARK <> cMarca .And. TRB->TRB_MARK == "  ", .T., .F.)
Local nRecno  := TRB->( Recno() )
Local lExist  := .F.

If lValMak	
	dbGoTop()
	While TRB->( ! EoF() )
	
		If TRB->TRB_MARK == cMarca
			cMarca := "  "
			Exit
		EndIf
			
		TRB->( dbSkip() )	
	EndDo
EndIf

TRB->( dbGoTo(nRecno) )

If TRB->( ! EoF() )

	//TRB->( dbGoTo(nRecno) )
	
	RecLock( "TRB", .F. )
	TRB->TRB_MARK := Iif( lMarca, cMarca, "  " )
	TRB->( MsUnlock() )
	 
	oMark:oBrowse:Refresh(.T.)
	
EndIf

Return( .T. ) 



Static Function FGravArq(nOpcX)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Função para gravar arquivo de trabalho                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aAreAtu := GetArea()
Local aAreSC4 := {}
Local cNumCot := SC4->C4_NUMCOT
Local nCusto  := 0
Local nxI     := 0

dbSelectArea("SC4")
aAreSC4:=GetArea()
dbSetOrder(3)
dbSeek(xFilial("SC4")+cNumCot)

While ( !Eof() .And. SC4->C4_FILIAL == xFilial("SC4") .And. ;
		 		     SC4->C4_NUMCOT == cNumCot )
        
	If Empty(SC4->C4_NUMPED)
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial("SA1")+SC4->C4_FORNECE)

		//Como condição de pagamento é obrigatório, só se estiver preenchida é q grava no arquivo de trabalho TRB.
		dbSelectArea("SE6")
		dbSetOrder(1)
		If dbSeek(xFilial("SE6")+SC4->C4_COND)
			
			If SC4->C4_PRECO != 0 //Processa apenas se o valor estiver atualizado.
			
				If !MaFisFound("NF")
					MaFisIni(SC4->C4_FORNECE,"F","N",Nil,aRelImp,,.F.)
				EndIf
				
				MaFisIniLoad(1)
				For nxI := 1 To Len(aRelImp)
					If aRelImp[nxI][1]=="SC4"
						MaFisLoad(aRelImp[nxI][3],SC4->(FieldGet(FieldPos(aRelImp[nxI][2]))),1)
					EndIf
				Next nxI
				MaFisEndLoad(1,2)
					
				nCusto := M2150Custo("SC4",1)
		
				RecLock("TRB",.T.)
				TRB->TRB_MARK   := "  "
				TRB->TRB_FORNEC := SC4->C4_FORNECE
				TRB->TRB_PRODUT := SC4->C4_PRODUTO
				TRB->TRB_NUMCOT := SC4->C4_NUMCOT
				TRB->TRB_ITEM   := SC4->C4_ITEM
				TRB->TRB_NOME   := SA1->A1_NOME
				TRB->TRB_NUMPRO := SC4->C4_NUMPRO		
				TRB->TRB_QUANT  := SC4->C4_QUANT
				TRB->TRB_PRCUNI := SC4->C4_PRECO
				TRB->TRB_CUSTO  := nCusto
				TRB->TRB_DATA   := SC4->C4_DATPRF
				TRB->TRB_PRAZO  := dDataBase+SC4->C4_PRAZO
				TRB->TRB_OBS    := SC4->C4_OBS
				TRB->TRB_PRECO  := SC4->C4_PRECO
				TRB->TRB_COND   := SC4->C4_COND
				TRB->TRB_CONTAT := SC4->C4_CONTATO
				TRB->TRB_CODCAT := SC4->C4_CODCAT
				TRB->TRB_DESCRI := SE6->E6_DESCRI
				TRB->TRB_PRAZO2 := SC4->C4_PRAZO
				TRB->TRB_NUMSC  := SC4->C4_NUMSC
				TRB->TRB_VALFRE := SC4->C4_VALFRE
				TRB->TRB_VALICM := SC4->C4_VALICM
				TRB->TRB_VALIPI := SC4->C4_VALIPI
				TRB->TRB_ITEMSC := SC4->C4_ITEMSC
				TRB->TRB_TPFRE  := GetCmbDsc(,"C4_TPFRETE",SC4->C4_TPFRETE)
				MsUnlock()
			EndIf
		EndIf
	EndIf
	dbSelectArea("SC4")
	dbSkip()
EndDo

If ( nOpcX == 4 )
	FVerVenc()	
EndIf

RestArea(aAreAtu)
SC4->(RestArea(aAreSC4))

Return Nil




Static Function FGravArqPro()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Função para buscar os produtos da cotação                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aAreAtu:=GetArea()
Local aAreSC4:={}
Local aRetPro:={}
Local cNumCot:=SC4->C4_NUMCOT
Local cLocal

dbSelectArea("SC4")
aAreSC4:=GetArea()
dbSetOrder(1)
dbSeek(xFilial("SC4")+cNumCot)

While ( !Eof() .And. SC4->C4_FILIAL == xFilial("SC4") .And. ;
		 		     SC4->C4_NUMCOT == cNumCot )

		dbSelectArea("TRBP")
		If !dbSeek(SC4->C4_PRODUTO) .And. Empty(SC4->C4_NUMPED) .And. SC4->C4_PRECO <> 0

			Reclock("TRBP",.T.)
			TRBP->TRB_PRODUT := SC4->C4_PRODUTO
			TRBP->TRB_DESCRI := SC4->C4_DESCRI
			TRBP->TRB_CODUM	 := SC4->C4_UM
			TRBP->TRB_SEGUM	 := SC4->C4_SEGUM
			TRBP->TRB_QUANT  := SC4->C4_QUANT
			TRBP->TRB_SQUANT  := SC4->C4_UNSVEN
			cLocal :=  Posicione("SC1",1,SC4->C4_NUMSC+ALLTRIM(SC4->C4_ITEMSC),"C1_LOCAL")
			TRBP->TRB_QATU   := Posicione("SB2",1,SC4->C4_PRODUTO+cLocal,"B2_QATU")									
			MsUnlock()
			
		EndIf
		
	dbSelectArea("SC4")
	dbSkip()
EndDo

RestArea(aAreAtu)
SC4->(RestArea(aAreSC4))

Return Nil


Static Function FProFor(cCodProd, aItems)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Função para filtrar o arquivo de trabalho                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("TRB")
IF !Empty(aItems)
	cFiltro := "(" + Join(aItems, " .Or. ", {|aLine| "TRB_FORNEC == '" + aLine[1] + "'"}) + ")"
	IndRegua("TRB",cFiltIndex,"TRB_PRODUT+TRB_FORNEC",,"TRB_PRODUT == '"+cCodProd+"' .And. " + cFiltro, STR0022,.F. ) //"Selecionando Registros..."
Else
	IndRegua("TRB",cFiltIndex,"TRB_PRODUT+TRB_FORNEC",,"TRB_PRODUT == '"+cCodProd+"'",STR0022,.F. ) //"Selecionando Registros..."
EndIf

Return Nil



Static Function FGrvPdc
Local lRet       := .F.
Local aUsuPeC    := {}
Local cCodFor    := ""
Local nItem      := 0
Local nValGer    := 0
Local nValTot    := 0
Local nTotUsu    := 0
Local ny         := 0
Local aSolicTot  :={}       
Local nX 	     :=0
Local lParcial   :=.F. 
Local aDados     := {}
Local cRet       := ""
Local aIgnore    := {}
Local cCodPed
Local cTesPadrao := mv_par02

If EMPTY(cTesPadrao) .OR. VAL(cTesPadrao) > 500 .OR. EMPTY(Posicione("SF4",1,cTesPadrao,"F4_COD"))
	cTesPadrao := ""
EndIf

// Array necessário para validar a regra de CFOP do fiscal
aAdd(aDados, {"OPERNF", "E"})
aAdd(aDados, {"TPCLIFOR", SA1->A1_TIPO})
aAdd(aDados, {"UFORIGEM",  SA1->A1_EST})
aAdd(aDados, {"UFDEST", SA1->A1_EST})
aAdd(aDados, {"TPCOMP", ""})
aAdd(aDados, {"INSCR", SA1->A1_INSCR}) 

If nOption == 2
	aIgnore := XSELECT #(TRB_PRODUT), #MAX(TRB_MARK) FROM (TAB TRB) GROUP BY TRB_PRODUT

	aIgnore := XSELECT #(pTab1[1]) FROM (ARR aIgnore WHERE Empty(pTab1[2]))
EndIf 

dbSelectArea("TRB")
IndRegua("TRB",cFiltIndex2,"TRB_FORNEC+TRB_PRODUT",,,STR0022,.F. ) //"Selecionando Registros..."
dbGoTop()
While ( ! EoF() )


	If !Empty(TRB->TRB_MARK)
		cCodFor := TRB->TRB_FORNEC
		nItem   := 0
		nValTot := 0

		cCodPed := SmGetSX8("SC7","C7_NUMPED")
		If !Empty(cRet)
			cRet += ", "
		EndIf
		cRet += cCodPed
		Reclock("SC7",.T.)
		SC7->C7_FILIAL  := xFilial("SC7")
		SC7->C7_NUMPED  := cCodPed
		SC7->C7_EMISSAO := dDataBase
		SC7->C7_PESSOA  := TRB->TRB_FORNEC
		SC7->C7_NOMPES  := TRB->TRB_NOME	
		SC7->C7_CONTATO := TRB->TRB_CONTAT
		SC7->C7_COND    := TRB->TRB_COND
		SC7->C7_STATUS  := "1"
		SC7->C7_FILENT  := cFilAnt
		SC7->C7_USUARIO := cUsuario()
		SC7->C7_MENNOTA := Alltrim(GetMv("MV_MENPADE"))
		SC7->C7_ENTREG  := POSICIONE("SX1",1,"M2M030" + "01","X1_CNT01",.F.)
		SC7->C7_COBRAN  := POSICIONE("SX1",1,"M2M030" + "02","X1_CNT01",.F.)
		MsUnlock()


		dbSelectArea("SC4")
		dbSetOrder(1)	

		dbSelectArea("SC1")
		dbSetOrder(1)
				
		dbSelectArea("SB1")
		dbSetOrder(1)

				
		While ( ! EoF() .And. cCodFor == TRB->TRB_FORNEC )
			If !Empty(TRB->TRB_MARK)
				AAdd(aSolicTot, {TRB->TRB_NUMSC,TRB->TRB_QUANT,TRB->TRB_NUMCOT})			   				
			
				nItem++
				
				SC4->(dbSeek(xFilial("SC4")+TRB->TRB_NUMCOT+TRB->TRB_FORNEC+TRB->TRB_ITEM))
				SC1->(dbSeek(xFilial("SC1")+TRB->TRB_NUMSC+TRB->TRB_ITEMSC))
	
				SB1->(dbSeek(xFilial("SB1")+SC4->C4_PRODUTO))
		
				Reclock("SC8",.T.)
				SC8->C8_FILIAL  := xFilial("SC8")
				SC8->C8_NUMPED  := SC7->C7_NUMPED
				SC8->C8_ITEM    := StrZero(nItem,2)
				SC8->C8_CODPROD := SC4->C4_PRODUTO//TRB->TRB_PRODUT
				SC8->C8_DESCRI  := SB1->B1_DESCRI
				SC8->C8_CODUM   := SB1->B1_CODUM
				SC8->C8_QUANT   := SC4->C4_QUANT//TRB->TRB_QUANT
				SC8->C8_PRCUNI  := SC4->C4_PRECO//TRB->TRB_PRCUNI
				SC8->C8_TOTAL   := SC4->C4_TOTAL//TRB->TRB_QUANT*TRB->TRB_PRCUNI
				SC8->C8_CODCAT  := SC4->C4_CODCAT//TRB->TRB_CODCAT
				SC8->C8_DATPRF  := TRB->TRB_PRAZO
				SC8->C8_LOCAL   := IIF(SB1->B1_CQ=="3","CQ",SB1->B1_LOCAL)
				SC8->C8_OBS     := SC4->C4_OBS//TRB->TRB_OBS
				SC8->C8_PESSOA  := SC4->C4_FORNECE//TRB->TRB_FORNEC
				SC8->C8_NUMSC   := SC4->C4_NUMSC//TRB->TRB_NUMSC
				SC8->C8_ITEMSC  := SC4->C4_ITEMSC//TRB->TRB_ITEMSC
				SC8->C8_QTDSC	  := SC4->C4_QUANT
				SC8->C8_COTACAO := SC4->C4_NUMCOT//TRB->TRB_NUMCOT			
				SC8->C8_IPI     := SC4->C4_ALIIPI
				SC8->C8_TES     := IIF(EMPTY(SC4->C4_TES),cTesPadrao,SC4->C4_TES)
				SC8->C8_CFOP    := MafisCfo(,POSICIONE("SF4",1,IIF(EMPTY(SC4->C4_TES),cTesPadrao,SC4->C4_TES),"F4_CF"),aDados)
				SC8->C8_PICM    := SC4->C4_PICM
				SC8->C8_FRETE   := SC4->C4_VALFRE
				SC8->C8_VALDESC := SC4->C4_VLDESC
				SC8->C8_DESPESA := SC4->C4_DESPESA
				SC8->C8_VALIPI  := SC4->C4_VALIPI
				SC8->C8_VALICM  := SC4->C4_VALICM
				SC8->C8_BASEICM := SC4->C4_BASEICM
				SC8->C8_BASEIPI := SC4->C4_BASEIPI
				SC8->C8_BRICMS  := SC4->C4_BASESOL
				SC8->C8_ICMSRET	:= SC4->C4_VALSOL 
				SC8->C8_SEGUM	:= SC4->C4_SEGUM
				SC8->C8_UNSVEN	:= SC4->C4_UNSVEN
				SC8->C8_OP      := SC4->C4_OP
				SC8->C8_VALPIS  := SC4->C4_VALPIS
				SC8->C8_BASEPIS := SC4->C4_BASEPIS
				SC8->C8_ALIQPIS := SC4->C4_ALIQPIS
				SC8->C8_VALCOF  := SC4->C4_VALCOF
				SC8->C8_BASECOF := SC4->C4_BASECOF
				SC8->C8_ALIQCOF := SC4->C4_ALIQCOF
																
				lRet := M2AvalPC(1, "SC8",,.T.) .Or. lRet
				MsUnlock()
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Encerro as cotações vencedoras                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ														
				RecLock("SC4",.F.)
				SC4->C4_NUMPED := SC7->C7_NUMPED
				SC4->C4_MOTIVO := Iif(TRB->TRB_VENCED<>TRB->TRB_FORNEC,STR0023,STR0024) //"VENCEDOR INFORMADO MANUALMENTE"###"VENCEDOR INFORMADO PELO SISTEMA"
				SC4->C4_DATPRF := dDataBase+TRB->TRB_PRAZO
				SC4->C4_PRAZO  := SC8->C8_DATPRF - dDataBase
				MsUnlock()
				
				M2A150Stat()//atualiza o campo C4_NUMPED das cotações de mesmo número
										
				nValTot += SC8->C8_TOTAL
				nValGer += nValTot
			EndIf
			dbSelectArea("TRB")	
			dbSkip()
		EndDo
		If lRet
			SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
		EndIf

		If !IsAdmin(cUsuario()) .And. GetMv("MV_LIMCOM") == "S"		
			aUsuPeC := LimUsuPc()
		EndIf
		//Retorna:
		//[1] - Limite Unitário
		//[2] - Limite Mensal
		//[3] - Valor de PC no mês
						
		If Len(aUsuPeC) > 0 .And. ( aUsuPeC[1][3]+nValGer > aUsuPeC[1][2] .Or. nValTot > aUsuPeC[1][1] )
			Reclock("SC7",.F.)
			SC7->C7_STATUS := "4" //Bloqueado
			MsUnlock()
		EndIf

		dbSelectArea("SC7")		
		ConfirmSx8()

	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Encerro as cotações perdedoras                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		dbSelectArea("TRB")			
		If ( !EoF() )
			If aScan(aIgnore, TRB->TRB_PRODUT) == 0 //Se produto não está marcado para ser ignorado
				dbSelectArea("SC4")
				If dbSeek(xFilial("SC4")+TRB->TRB_NUMCOT+TRB->TRB_FORNEC+TRB->TRB_ITEM)
					RecLock("SC4",.F.)	
					SC4->C4_NUMPED := Repl("X",Len(SC4->C4_NUMPED))
					SC4->C4_ITEMPED:= Repl("X",Len(SC4->C4_ITEMPED))
					SC4->C4_MOTIVO := Iif(TRB->TRB_VENCED==TRB->TRB_FORNEC,STR0025,STR0026) //"PERDEDOR INFORMADO MANUALMENTE"###"PERDEDOR INFORMADO PELO SISTEMA"
					MsUnlock()
				EndIf
			EndIf
			
			dbSelectArea("TRB")	
			dbSkip()
		EndIf
	EndIf		
EndDo


aSolicTot:=nSumTotCot(aSolicTot) // soma a quantidade total de produtos para cada solicitação
          
dbSelectArea("SC0")
dbSetOrder(1)

dbSelectArea("SC1")
dbSetOrder(4)

For  nX:=1 to len(aSolicTot) 
	If nSumQtdSol(aSolicTot[nX, 1]) > 0
	 	lParcial:=.T.
	ELSE
		lParcial:=.F.
	EndIf
	//Posiciona no topo da tabela para certificar que encontrará todas as solicitações
	SC1->(DbGoTop())
	
	If SC1->(DbSeek(xFilial("SC1")+aSolicTot[nX][3]))
		While !SC1->(EOF()) .And. aSolicTot[nX][3] == SC1->C1_COTACAO
				
			SC0->(dbSeek(xFilial("SC0")+SC1->C1_NUMSOL))
			
			Reclock("SC0",.F.)
			If(lParcial)
				SC0->C0_STATUS := '3'// PARCIAL
			Else
			   	SC0->C0_STATUS := '2'//TOTAL
			EndIf
			MsUnlock()
			
			SC1->(DbSkip())
		EndDo
	EndIf
Next

Return cRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³nSumTotCot³ Autor ³ Waldir de Oliveira    ³ Data ³ 21-10-09   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Soma as quantidades dos produtos na cotação para cada cotacao. compra    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FGrvPdc                                                      ³±±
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
static function nSumTotCot(aSolicitacoes)		
	local aTotSol:={}
	local nCont
	local cSolicitacao:="#"
	local nQuantSol:=0    
	local totSolicitacao:=0
	aSort( aSolicitacoes,,,{|x,y|x[1]<y[1]})	
	For nCont:=1 to len(aSolicitacoes) 
		If(alltrim(aSolicitacoes[nCont][1])!=alltrim(cSolicitacao))
			If(nQuantSol>0)
				aADD(aTotSol,{cSolicitacao,totSolicitacao,aSolicitacoes[nCont][3]})
				totSolicitacao:=0
		 	EndIf
			nQuantSol++	                                   			
			cSolicitacao:=alltrim(aSolicitacoes[nCont][1])	  		
		EndIf
		totSolicitacao+= aSolicitacoes[nCont][2]             
	Next  		
	aADD(aTotSol,{cSolicitacao,totSolicitacao,aSolicitacoes[nCont-1][3]})	
return aTotSol  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz um somatorio das quantidades de produtos para uma determinada  solicitação³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function nSumQtdSol(cSolicitacao)
	Local aArea:= getAreas( {"SC1", "SC4"} )
	Local nQtdProd:=0
	
	dbSelectArea("SC1")
	dbSetOrder(1)
	dbSeek(xFilial("SC1") +alltrim(cSolicitacao))
	
	While SC1->(!EOF()) .AND. (SC1->C1_FILIAL==xFilial("SC1")) .AND. (alltrim(C1_NUMSOL)==alltrim(cSolicitacao))
		If Empty(SC1->C1_COTACAO) .Or. Empty(Posicione("SC4", 3, SC1->(C1_COTACAO + C1_CODPROD), "C4_NUMPED"))
			nQtdProd += SC1->C1_QUANT
		EndIf
		SC1->(dbSkip())			
	EndDo	                                     
	
	restAreas(aArea)
return nQtdProd

Static Function FVerMarca
Local aAreas  := getAreas({"TRB"})
Local lRetFun := .F.

dbSelectArea("TRB")
dbSetOrder(0)
dbGoTop()
While ( ! EoF() )

	If !Empty(TRB->TRB_MARK)
		lRetFun	:= .T.
		Exit
	EndIf

	dbSelectArea("TRB")
	dbSkip()
EndDo

RestAreas(aAreas)
Return lRetFun



Static Function FiltM2A150

Local aIndexSC1 := {}
Local cFiltroSC1 := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do Filtro                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltroSC1+= "C4_FILIAL=='"+xFilial("SC4")+"' .And. C4_PRECO <> 0 .And. EMPTY(C4_NUMPED)"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza filtragem                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
bFiltraBrw := {|x| FilBrowse("SC4",aIndexSC1,cFiltroSC1) }
Eval(bFiltraBrw)
dbGotop()

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A150Stat
Altera o status das solicitações que tiverem mesmo número e produto
@author Guilherme Spadaccia
@since 15/06/2012
/*/
//-------------------------------------------------------------------
Static Function M2A150Stat()
Local aArea      := GetArea()
Local cNumCot    := SC4->C4_NUMCOT
Local cCodProd   := SC4->C4_PRODUTO

SC4->(DbSetOrder(3))
SC4->(DbSeek(xFilial("SC4")+cNumCot+cCodProd))

While !SC4->(EOF()) .And. cNumCot+cCodProd == SC4->C4_NUMCOT+SC4->C4_PRODUTO
	
	RecLock("SC4",.F.)
	SC4->C4_NUMPED := SC7->C7_NUMPED
	MsUnlock()
	
	SC4->(DbSkip())
EndDo

RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A150Filt
Aplica filtro por fornecedor nos itens da cotação
@author Mateus Boiani
@since 11/03/2015
/*/
//-------------------------------------------------------------------
Function M2A150Filt

Local cPerg := "M2A15O"
Local aPerg := {}

Local aItems := XSELECT #(C4_FORNECE), #(Posicione("SA1",1,SC4->C4_FORNECE,"A1_NOME")) ;
					FROM (TAB SC4 ;
							ORDER 1 ;
							WHERE C4_FILIAL == ?xFilial("SC4")? ;
								.And. C4_NUMCOT == ?SC4->C4_NUMCOT?) ;
					GROUP BY C4_FORNECE
aItems := ShowSet(aItems, {"COD","Descrição Fornecedor"}, "Selecione os fornecedores", 1)


If Len(aItems) > 0
	M2A150Dlg("SC4","Cotação de Compras - ANALISE",4, aItems)
EndIf

Return

Function SmA150Custo(cFornece)
Local aArea	  := GetArea() 
Local aRelImp := MaFisRelImp("MT150",{"SC4"})
Local nXI
Local cAliasTrb := Alias()
	
	If !MaFisFound("NF")
		MaFisIni(cFornece,"F","N",Nil,aRelImp,,.F.)
	EndIf
	
	MaFisIniLoad(1)
	If (cAliasTrb)->(FieldPos("R_E_C_N_O_")) > 0
		SC4->(DbGoto((cAliasTrb)->R_E_C_N_O_)) 
		For nxI := 1 To Len(aRelImp)
			If aRelImp[nxI][1]=="SC4"
				MaFisLoad(aRelImp[nxI][3],SC4->(FieldGet(FieldPos(aRelImp[nxI][2]))),1)
			EndIf
		Next nxI
		
		MaFisEndLoad(1,2)
	Endif
	
	RestArea(aArea)	
	
Return M2150Custo()

Function SMQAWinner(cQuotationId, cProductId, cSupplierId)
Local aArea	  := GetArea()
Local cKey := "QUOTATION##" + cQuotationId + "," + cProductId
Local aResult := SmRestBuff(cKey)
Local nPos
Local lRet := .F.

If ValType(aResult) == "A"
	nPos := aScan(aResult, {|aL| aL[1] == cProductId .And. aL[2] == cSupplierId })
	If nPos > 0
		lRet := aResult[nPos, 3]
	Else
		lRet := .F.
    Endif	
Else
	aResult := {}
	lRet := SmCalcWinner(aResult, cQuotationId, cProductId, cSupplierId)
	SmRestBuff(cKey, @aResult)
EndIf

RestArea(aArea)

Return lRet

Static Function SmCalcWinner(aResult, cQuotationId, cProductId, cSupplierId)
Local aArea	   := GetArea()
Local aAreaSC4 := SC4->(GetArea())
Local lRet	   := .F.

Private cNomArq, cNomArq1, cNomArq2, cNomArqP, cNomArqP1
Private cMarca := GetMark()
Private aRelImp := MaFisRelImp("MT150",{"SC4"})

SC4->(DbSeek(xFilial("SC4")+cQuotationId+cSupplierId))
FCriaArqPro()
FGravArqPro()

FCriaArq()
SC4->(DbSeek(xFilial("SC4")+cQuotationId+cSupplierId))
FGravArq(4)
TRB->(DbGotop())
While !TRB->(Eof())
	AAdd(aResult, {TRB->TRB_PRODUT, TRB->TRB_FORNEC, TRB->TRB_MARK == cMarca .And. TRB->TRB_PRODUT == cProductId })
	If TRB->TRB_FORNEC == cSupplierId .And. TRB->TRB_PRODUT == cProductId .And. TRB->TRB_MARK == cMarca
		lRet := .T.
	Endif 
	TRB->(DbSkip())
End

//Se houver arquivo de trabalho, apaga arquivo e índices referentes
If Select("TRBP") > 0
	dbSelectArea("TRBP")
	dbCloseArea()

	Ferase(cNomArqP+GetDBExtension())
	Ferase(cNomArqP1+OrdBagExt())
EndIf
//Se houver arquivo de trabalho, apaga arquivo e índices referentes
If Select("TRB") > 0
	dbSelectArea("TRB")
	dbCloseArea()

	Ferase(cNomArq+GetDBExtension())
	Ferase(cNomArq1+OrdBagExt())
	Ferase(cNomArq2+OrdBagExt())
EndIf

SC4->(RestArea(aAreaSC4))
RestArea(aArea)

Return lRet