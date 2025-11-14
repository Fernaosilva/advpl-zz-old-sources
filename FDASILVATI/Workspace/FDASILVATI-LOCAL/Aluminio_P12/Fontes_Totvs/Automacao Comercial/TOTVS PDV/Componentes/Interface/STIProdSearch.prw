#Include 'Protheus.ch'
#INCLUDE 'FWBROWSE.CH'
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWEVENTVIEWCONSTS.CH"                            
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "POSCSS.CH"
#INCLUDE "STPOS.CH" 
#INCLUDE "STIPRODSEARCH.CH" 

Static aRecno			:= {}  
Static lHomolPaf		:= STBHomolPaf()
Static lDisableBtn 	:= .F.
Static cGetProduct	:= Space(40)				// Variável do Get 
Static cPictValUnit	:= PesqPict("SL2","L2_VRUNIT")
Static oLblProdDados:= Nil
Static oLblProdVal	:= Nil						// Variável para armazenar o valor do produto
Static oMainPanel   := Nil
Static nGetVlrDesc  := 0		// Valor de desconto
Static nGetPercDesc := 0		// Percentual de desconto
Static nGetQtde     := 1		// Quantidade

//-------------------------------------------------------------------
/*{Protheus.doc} STIProdSearch
Funcao responsavel por chamar a troca do painel atual pelo painel de selecao de produtos.

@author Vendas CRM
@since 26/04/2013
@version 11.80

*/
//-------------------------------------------------------------------

Function STIProdSearch()

Local lMobile := STFGetCfg("lMobile", .F.)		//Smart Client Mobile
	
STIChangeCssBtn("oBtnConProd")

If ValType(lMobile) == "L" .AND. lMobile
	//Tela especifica versao mobile
	STIExchangePanel( { || STIPanMobProdSearch() } )
Else
	//Tela Padrao
	STIExchangePanel( { || STIPanProdSearch() } )
EndIf
	
Return

//-------------------------------------------------------------------
/*{Protheus.doc} STIPanProdSearch
Funcao responsavel pela criacao do Painel de selecao de produtos.

@author Vendas CRM
@since 26/04/2013
@version 11.80
@return oMainPanel - Objeto contendo o painel principal de selecao de clientes.
*/
//-------------------------------------------------------------------
Static Function STIPanProdSearch()

Local oPanelMVC  		:= STIGetPanel()				// Objeto do Panel onde a interface de selecao de clientes sera criada

Local oLblCab			:= Nil							// Objeto do label "Seleção de Cliente"
Local oLblSearch		:= NIl							// Objeto do label "Digite aqui para filtrar"

/*/
	Get Combo de Busca
/*/
Local oGetList			:= Nil							// TComboBox Escolha do campo a ser utilizado na busca
Local cGetList			:= ""							// Variável do Get


/*/
	Get de Busca
/*/
Local oGetSearch		:= Nil							// TGet Cancelamento de Item
Local lPAFECF 			:= STFGetCfg("lPafEcf")


/*/
	Botão "Selecionar Cliente"
/*/
Local oButton			:= Nil							// Botao "Selecionar Produto"
Local oButCan			:= Nil							// Botao "Selecionar Produto"

Local oListFont 		:= TFont():New("Courier New") 	// Fonte utilizada no listbox
Local oLblList		:= Nil
Local bConfirm		:= { || STIConfirmProd(oGetList), SetKey(19, {|| .F.})}
Local cLabelCons		:= STR0003 + IIF(!lPAFECF, "", STR0012) /// UN / Sit Trib/ IAT / IPPT 

Local oImg 			:= Nil
Local oLblInfProd 	:= Nil
Local cDados		:= "Descrição do Produto" + CRLF + CRLF + CRLF + "Código" 
Local lBusca		:= .F. //Executou a busca do componente
Local cValor		:= CRLF + CRLF + CRLF + "Valor"		
Local oLblValProd 	:= Nil
Local cPathImg  := AllTrim(SuperGetMV("MV_LJIMAGE", .F., ""))	 // Caminho da imagem do produto Opcional

oMainPanel 		:= TPanel():New(00,00,"",oPanelMVC,,,,,,oPanelMVC:nWidth/2,(oPanelMVC:nHeight)/2) // Painel de Get de Consulta

/*/
	Objetos
/*/

oLblCab:= TSay():New(POSVERT_CAB,POSHOR_1,{||STR0001},oMainPanel,,,,,,.T.,,,,)  //"Consulta de Produtos"
oLblCab:SetCSS( POSCSS (GetClassName(oLblCab), CSS_BREADCUMB )) 

oLblSearch := TSay():New(oPanelMVC:nHeight/26.92,POSHOR_1, {||STR0002}, oMainPanel,,,,,,.T.)  //'Pesquisar Produto:'
oLblSearch:SetCSS( POSCSS (GetClassName(oLblSearch), CSS_LABEL_FOCAL )) 
                                                
oGetSearch:= TGet():New(	oPanelMVC:nHeight/14.955,POSHOR_1,{|u| If(PCount()>0,(lBusca := .F.,cGetProduct:=u), cGetProduct)}, ;
							oMainPanel,120 ,ALTURAGET,"@!",,,,,,,.T.,,,,,,,,,,"cGetProduct") //colocar o valid
oGetSearch:SetCSS( POSCSS (GetClassName(oGetSearch), CSS_GET_NORMAL )) 

oGetSearch:bLostFocus 	:= { || STWReaderFocus(.F.), If(!lBusca, Iif(Empty(Alltrim(cGetProduct)), STIFocusList(oGetList,oButCan), STLostFocus(oGetSearch,oGetList,@cGetProduct, @lBusca)), .t. )}
oGetSearch:bGotFocus 	:= { || STWReaderFocus(.T.) }

oLblList := TSay():New(oPanelMVC:nHeight/8.412,POSHOR_1, {|| cLabelCons }, oMainPanel,,,,,,.T.)  //'Descrição / Código / Valor'
oLblList:SetCSS( POSCSS (GetClassName(oLblList), CSS_LABEL_FOCAL )) 

oGetList := TListBox():Create(oMainPanel, oPanelMVC:nHeight/6.73, POSHOR_1, {|u| If(PCount()>0,cGetList:=u,cGetList)}, , LARG_LIST_CONSULT , oPanelMVC:nHeight/9 ,{|o| IF(lBusca,  STIChangeInfo( o, oImg ), ) },,,,.T.,,bConfirm,oListFont)
oGetList:SetCSS( POSCSS (GetClassName(oGetList), CSS_LISTBOX )) 

oLblInfProd := TSay():New(oPanelMVC:nHeight/3.6378,POSHOR_1,{||cDados},oMainPanel,,,,,,.T.,,,,100)	// Descrição e Código do Produto
oLblInfProd:SetCSS( POSCSS (GetClassName(oLblInfProd), CSS_LABEL_NORMAL )) 

oLblValProd := TSay():New(oPanelMVC:nHeight/3.6378,POSHOR_1+130,{||cValor},oMainPanel,,,,,,.T.,,,,100)	// Valor do Produto
oLblValProd:SetCSS( POSCSS (GetClassName(oLblValProd), CSS_LABEL_NORMAL )) 

//Verifica se usa foto de arquivo 
If Empty(cPathImg)
	@ oPanelMVC:nHeight/3.6378,oPanelMVC:nWidth/3.01886 REPOSITORY oImg OF oMainPanel NOBORDER SIZE 100,100 PIXEL
	ShowBitmap(oImg,"SEMFOTO","SEMFOTO")
Else
	oImg := TBitmap():New( oPanelMVC:nHeight/3.6378,oPanelMVC:nWidth/3.01886,100,100,,"",.T.,oMainPanel,{||},,.F.,.F.,,,.F.,,.T.,,.F.)
	oImg:lStretch:= .T.
EndIf 

oButton	:= TButton():New(	POSVERT_BTNFOCAL,POSHOR_BTNFOCAL,STR0004+CRLF+STR0014,oMainPanel,bConfirm, ;  //"Selecionar Produto" + "CTRL+S"
							LARGBTN,ALTURABTN,,,,.T.,,,,{||IIF(Len(aRecno) > 0, .T., .F.)})
oButton:SetCSS( POSCSS (GetClassName(oButton), CSS_BTN_FOCAL )) 

oButCan	:= TButton():New(	POSVERT_BTNFOCAL,POSHOR_1,STR0013+CRLF+STR0015,oMainPanel,{|| STIRetItem() }, ;  //"Cancela Pesquisa" + "(CTRL+A)"
							LARGBTN,ALTURABTN,,,,.T.,,,,{||.T.})
oButCan:SetCSS( POSCSS (GetClassName(oButCan), CSS_BTN_FOCAL )) 

SetKey(19, bConfirm)
SetKey(1, {|| STIRetItem() })

oGetSearch:SetFocus()

Return oMainPanel


//-------------------------------------------------------------------
/*{Protheus.doc} STIPanMobProdSearch
Funcao responsavel pela criacao do Painel de selecao de produtos versao Mobile.

@author Vendas CRM
@since 26/04/2013
@version 11.80
@return oMainPanel - Objeto contendo o painel principal de selecao
*/
//-------------------------------------------------------------------
Static Function STIPanMobProdSearch()
	
Local oPanelMVC  			:= STIGetPanel()				// Objeto do Panel onde a interface de selecao de produtos sera criada
Local oLblCab				:= Nil							// Objeto do label "Seleção de produtos"
Local oLblSearch			:= NIl							// Objeto do label "Digite aqui para filtrar"
Local oGetList			:= Nil							// TComboBox Escolha do campo a ser utilizado na busca
Local cGetList			:= ""							// Variável do Get
Local oGetSearch			:= Nil							// TGet busca do item
Local oGetQtde			:= Nil							// TGet quantidade do item
Local oGetVlrDesc			:= Nil							// TGet Valor desconto
Local oGetPercDesc		:= Nil							// TGet percentual de desconto
Local oButton				:= Nil							// Botao "Selecionar produto"
Local oListFont 			:= TFont():New("Courier New") // Fonte utilizada no listbox
Local oLblList			:= Nil							// Objeto list
Local bConfirm			:= { || } 						//Bloco de confirmacao
Local cLabelCons			:= STR0003 					 	// UN / Sit Trib/ IAT / IPPT
Local oImg              	:= Nil							 	// Objeto de imagem
Local oLblInfProd       	:= Nil								// Label de informacoes do rproduto
Local lBusca				:= .F. 							//Valida se Executou a busca do componente
Local oButPesq			:= Nil 							//Botao pesquisar
Local oLblQuantidade		:= Nil 							//Label quantidade
Local oLblVlrDesc			:= Nil 							//Label desconto valor
Local oLblPercDesc		:= Nil 							//Label desconto percentual
Local oLblSimbPerc		:= Nil 							//Label simbolo desconto percentual
Local lFindAll			:= .T.								//Busca em todos os registros caso deixe o get em branco
Local oGetPnBtnBottom	:= Nil								//Objeto Panel para botoes inferiores
Local oButCan				:= Nil							   	//Botao Cancelar

Local oButCamFind		:= Nil 							//Botao pesquisar item com camera
Local bCamFind		:= {|| cGetProduct := STICamPesq() , IIF( Empty(cGetProduct) ,oGetSearch:SetFocus(),STLostFocus(oGetSearch,oGetList,@cGetProduct, @lBusca , lFindAll ))}							//Bloco para pesquisa do item com camera
Local bFind			:= {|| STLostFocus(oGetSearch,oGetList,@cGetProduct, @lBusca , lFindAll )  }

bConfirm			:= { || STIConfirmProd( oGetList ,;
												IIF(nGetQtde > 0 .AND. nGetQtde <= 999,AllTrim(STR(nGetQtde))+"*","") + ; // Quantidade do item
												IIF(nGetVlrDesc > 0 , AllTrim(STR(nGetVlrDesc)) + "-" , IIF(nGetPercDesc > 0 , AllTrim(STR(nGetPercDesc)) + "%" , "" ) ) , .F. ) ; // Valor de desconto
												, SetKey(19, {|| .F.} )  , oGetList:Reset() ,  lBusca := .F. , oGetSearch:SetFocus() } 

oMainPanel 		:= TPanel():New(00,00,"",oPanelMVC,,,,,,oPanelMVC:nWidth/2,(oPanelMVC:nHeight)/2) // Painel de Get de Consulta

oLblCab:= TSay():New(POSVERT_CAB,POSHOR_1,{||STR0001},oMainPanel,,,,,,.T.,,,,)  //"Consulta de Produtos"
oLblCab:SetCSS( POSCSS (GetClassName(oLblCab), CSS_BREADCUMB ))

oLblSearch := TSay():New(oPanelMVC:nHeight/26.92,POSHOR_1, {||STR0002}, oMainPanel,,,,,,.T.)  //'Pesquisar Produto:'
oLblSearch:SetCSS( POSCSS (GetClassName(oLblSearch), CSS_LABEL_FOCAL ))

//Get de Produtos
oGetSearch:= TGet():New(	oPanelMVC:nHeight/14.955,POSHOR_1,{|u| If(PCount()>0,(lBusca := .F.,cGetProduct:=u), cGetProduct)}, ;
oMainPanel,120 ,ALTURAGET,"@!",,,,,,,.T.,,,,,,,,,,"cGetProduct")
oGetSearch:SetCSS( POSCSS (GetClassName(oGetSearch), CSS_GET_NORMAL ))

//"Botao pesquisar"
oButPesq	:= TButton():New(	oPanelMVC:nHeight/14.955,POSHOR_1+130,"",oMainPanel, bFind ,20,20,,,,.T.,,,,)
oButPesq:SetCSS( POSCSS (GetClassName(oButPesq), CSS_BTN_LUPA ))

//"Botao pesquisar Item com camera"
oButCamFind	:= TButton():New(	oPanelMVC:nHeight/14.955,POSHOR_1+160 , "Pesquisar"  + CRLF + "com cãmera",oMainPanel,bCamFind,70,20,,,,.T.,,,,) //  "Pesquisar" ### "com cãmera"
oButCamFind:SetCSS( POSCSS (GetClassName(oButCamFind), CSS_BTN_BARCODE ))


oLblList := TSay():New(oPanelMVC:nHeight/8.412,POSHOR_1, {|| cLabelCons }, oMainPanel,,,,,,.T.)  //'Descrição / Código / Valor'
oLblList:SetCSS( POSCSS (GetClassName(oLblList), CSS_LABEL_FOCAL ))

oGetList := TListBox():Create(oMainPanel, oPanelMVC:nHeight/6.73, POSHOR_1, {|u| If(PCount()>0,cGetList:=u,cGetList)}, , LARG_LIST_CONSULT , oPanelMVC:nHeight/7 ,{|| },,,,.T.,,bConfirm,oListFont)
oGetList:SetCSS( POSCSS (GetClassName(oGetList), CSS_LISTBOX ))

//Get de Quantidade
oLblQuantidade := TSay():New(oPanelMVC:nHeight/3.3,POSHOR_1,{||STR0017},oMainPanel,,,,,,.T.,,,,100)//"Quantidade"
oLblQuantidade:SetCSS( POSCSS (GetClassName(oLblQuantidade), CSS_LABEL_NORMAL ))


oGetQtde:= TGet():New(	oPanelMVC:nHeight/3,POSHOR_1,{|u| If(PCount()>0,nGetQtde:=u,nGetQtde)}, ;
	oMainPanel,40 ,ALTURAGET,"@E 999",{|| nGetQtde > 0 .AND. nGetQtde <= 999 },,,,,,.T.,,,,,,,,,,"nGetQtde",,,,,.T.)
oGetQtde:SetCSS( POSCSS (GetClassName(oGetQtde), CSS_GET_NORMAL ))


//Get de valor de desconto
oLblVlrDesc := TSay():New(oPanelMVC:nHeight/3.3,oPanelMVC:nWidth/7,{||STR0018},oMainPanel,,,,,,.T.,,,,100)//"Valor de Desconto"
oLblVlrDesc:SetCSS( POSCSS (GetClassName(oLblVlrDesc), CSS_LABEL_NORMAL ))

oGetVlrDesc:= TGet():New(	oPanelMVC:nHeight/3,oPanelMVC:nWidth/7,{|u| If(PCount()>0,nGetVlrDesc:=u,nGetVlrDesc)}, ;
	oMainPanel,60 ,ALTURAGET,"@E 999,999.99",,,,,,,.T.,,,,,,,,,,"nGetVlrDesc",,,,,.T.)
oGetVlrDesc:SetCSS( POSCSS (GetClassName(oGetVlrDesc), CSS_GET_NORMAL ))

//percentual de Desconto
oLblPercDesc := TSay():New(oPanelMVC:nHeight/3.3,oPanelMVC:nWidth/3.5,{||STR0019},oMainPanel,,,,,,.T.,,,,100)//"Percentual de Desconto"
oLblPercDesc:SetCSS( POSCSS (GetClassName(oLblPercDesc), CSS_LABEL_NORMAL ))

oGetPercDesc:= TGet():New(	oPanelMVC:nHeight/3,oPanelMVC:nWidth/3.5,{|u| If(PCount()>0,nGetPercDesc:=u,nGetPercDesc)}, ;
	oMainPanel,60 ,ALTURAGET,"@E 99.99",,,,,,,.T.,,,,,,,,,,"nGetPercDesc",,,,,.T.)
oGetPercDesc:SetCSS( POSCSS (GetClassName(oGetPercDesc), CSS_GET_NORMAL ))

oLblSimbPerc := TSay():New(oPanelMVC:nHeight/2.9, oPanelMVC:nWidth/3.5 + ((oGetPercDesc:nWidth/2) + 3 ) ,{||"%"},oMainPanel,,,,,,.T.,,,,100)
oLblSimbPerc:SetCSS( POSCSS (GetClassName(oLblSimbPerc), CSS_LABEL_NORMAL ))

//Selecioanr produto							
oButton	:= TButton():New(	POSVERT_BTNFOCAL,POSHOR_BTNFOCAL ,STR0004,oMainPanel,bConfirm, ;  //"Selecionar Produto"
								LARGBTN,ALTURABTN,,,,.T.,,,,{||IIF(Len(aRecno) > 0, .T., .F.)})								
oButton:SetCSS( POSCSS (GetClassName(oButton), CSS_BTN_FOCAL ))

oButton:bLostFocus := { || oGetSearch:SetFocus() }

//Cancelar
oButCan	:= TButton():New(	POSVERT_BTNFOCAL,POSHOR_1,STR0013,oMainPanel,{|| STIRetItem() }, ;  //"Cancela Pesquisa"
LARGBTN,ALTURABTN,,,,.T.,,,,{||.T.})
oButCan:SetCSS( POSCSS (GetClassName(oButCan), CSS_BTN_NORMAL ))

SetKey(19, bConfirm)
SetKey(1, {|| STIRetItem() })

oGetSearch:SetFocus()
	
Return oMainPanel


//-------------------------------------------------------------------
/*/{Protheus.doc} STICamPesq
Pesquisa de Item com camera

@param   cGetProd - Texto do Get de produtos 
@author  Varejo
@version P12
@since   25/05/2015
@return  Nil
@obs
@sample
/*/
//-------------------------------------------------------------------
Static Function STICamPesq()

Local oMbl					:= Nil 	// Objeto Tmobile para codigo de barras
Local cBarType				:= "" 	   	// Tipo de codigo de barras utilizado
Local aBarResult			:= {} 	   	// Resultado da consulta ao objeto de CodBar
Local cRet					:= "" 	   	// Retorno barcode

oMbl:= TMobile():New()

aBarResult:= oMbl:BarCode(cBarType)

If Len(aBarResult) > 0
	cRet := AllTrim(aBarResult[1])
EndIf	
	
Return cRet


//-------------------------------------------------------------------
/*{Protheus.doc} STISearchProd
Responsavel pela criaçao do filtro que sera passado ao Browse, com base nas informacoes digitadas pelo usuario.

@param cGetProduct   - String digitada pelo usuario utilizada para pesquisar o produto.
@param cGetList      - Campo que será utilizado para pesquisa.
@param lFindAll      - Busca todos os registros e traz os primeiros que achar
@author Vendas CRM
@since 26/04/2013
@version 11.80
*/
//-------------------------------------------------------------------
Static Function STISearchProd(cGetProduct, oGetList, oGetSearch , lFindAll )
Local aArea			:= GetArea()
Local nSec1, nSec2
Local nLimit		:= 50
Local lMinGetSize	:= Len(AllTrim(oGetSearch:cText)) >= 3
Local aInfoItem 	:= {}
Local aProducts		:= {}
Local nMoeda		:= STBGetCurrency()
Local oCliModel		:= STDGCliModel()					// Model do Cliente	
Local cCliCode  	:= oCliModel:GetValue("SA1MASTER","A1_COD")
Local cCliLoja  	:= oCliModel:GetValue("SA1MASTER","A1_LOJA")
Local cMoedaSimb	:= SuperGetMV( "MV_SIMB" + Str(nMoeda ,1 ) ) 
Local cFilter 		:= IIF(FindFunction("STDIsPrdLike"), AllTrim(cGetProduct), "'" + AllTrim(cGetProduct) + "' $ AllTrim(SB1->B1_DESC) .AND. SB1->B1_MSBLQL<>'1'") 	// Filtro que será utilizado para pesquisar o cliente desejado.
Local lRet			:= .T.   
Local lPAFECF 		:= STFGetCfg("lPafEcf")
Local cMsgAlert 	:= ""
Local lSTCODDIG		:= ExistBlock("STCODDIG")	// PE para poder alterar o código digitado no PDV na pesquisa
Local aRet			:= {}
Default  lFindAll := .F. //Busca todos os registros e traz os primeiros que achar 

nSec1 := Seconds()
oGetList:Reset()
aRecno := {}

If lSTCodDig // PE para alterar a infomração digitada no GET da tela
	aRet := ExecBlock("STCODDIG",.F., .F., {cGetProduct} )
	If ValType(aRet) == "A" .AND. Len(aRet) > 0
		cGetProduct := aRet[1] 
	EndIf
EndIf

If lFindAll 
	lFindAll := Empty(cGetProduct)	
EndIf

If !Empty(cGetProduct) .OR. lFindAll
	
	STFMessage(ProcName(),"STOP",STR0016) //"Pesquisando produto. Aguarde..."
	STFShowMessage(ProcName())
	
	CursorWait()
	
	/*	Busca item na base de dados */
	aInfoItem	:= STWFindItem( cGetProduct, lPAFECF, 		lHomolPaf )
		
	// Encontrou o item?
	If !lFindAll .AND. aInfoItem[ITEM_ENCONTRADO]
		If !aInfoItem[ITEM_BLOQUEADO]
			nPrice 	:= STWFormPr( 	aInfoItem[ITEM_CODIGO]	, cCliCode	, Nil 	, cCliLoja	,;
									nMoeda)
			If nPrice > 0
				nPrice := STBRound( nPrice )
				aAdd(aRecno,SB1->(Recno()))
				If !lPAFECF
					aAdd(aProducts,AllTrim(aInfoItem[ITEM_DESCRICAO])+" / "+AllTrim(aInfoItem[ITEM_CODIGO])+" / "+cMoedaSimb+AllTrim(Transform(nPrice,PesqPict("SL1","L1_VLRTOT"))))
				Else
					aAdd(aProducts,AllTrim(aInfoItem[ITEM_DESCRICAO])+" / "+;
									AllTrim(aInfoItem[ITEM_CODIGO])+" / "+;
									cMoedaSimb+AllTrim(Transform(nPrice,PesqPict("SL1","L1_VLRTOT")))+" / "+;
   									AllTrim(aInfoItem[ITEM_UNID_MEDIDA] ) +" / "+;
   									AllTrim(aInfoItem[ITEM_SITTRIB])  + " / "+;
   							   		AllTrim(aInfoItem[ITEM_IAT]) +" / "+; 
   							   		AllTrim(aInfoItem[ITEM_IPPT])) //

				EndIf
			EndIf
		EndIf
	ElseIf lMinGetSize .OR. lFindAll 
	
		If FindFunction("STDFindProd")
			aProducts := STDFindProd( cFilter, 		cCliCode, 		cCliLoja, nMoeda, ;
										nLimit, 		lPAFECF, 		lHomolPaf,	@aRecno,;
										lFindAll )
		Else
			ConOut("Atualizar o fonte STDFindItem")
		EndIf
		
	Else
		lRet := .F.
		cMsgAlert := STR0005 //"É necessário digitar pelo menos 3 caracteres."
	EndIf
EndIf

oGetList:SetArray(aProducts)

nSec2 := Seconds()-nSec1

Conout("-------------------------")
ConOut("O tempo de pesquisa foi de "+AllTrim(Str(nSec2))+" segundos.")
Conout("-------------------------")

If lMinGetSize
	If Len(aProducts) == 0
		cMsgAlert := STR0006 //"Nenhum produto encontrado."
		lRet := .F.
	Else
		If Len(aProducts) == nLimit
			cMsgAlert := STR0007+" "+AllTrim(Str(Len(aProducts)))+" "+STR0008 //"O resultado foi limitado a" .. "produtos. Refine sua busca se for necessário."
		ElseIf Len(aProducts) == 1
			cMsgAlert := STR0009 //"1 produto foi encontrado."
		Else
			cMsgAlert := STR0010+" "+AllTrim(Str(Len(aProducts)))+" "+STR0011 //"Foram encontrados" .. "produtos."
		EndIf
		
		oGetList:SetFocus()
		oGetList:GoTop()

	EndIf
EndIf

STFCleanInterfaceMessage()

If !Empty(cMsgAlert)
	STFMessage(ProcName(),"STOP",cMsgAlert) //Exibe mensagem de alerta ao usuário
	STFShowMessage(ProcName())
EndIf

CoNout(Time())
RestArea(aArea)
CursorArrow()

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} STIConfirmProd
Responsavel por registrar o produto selecionado na venda.

@param oGetList     - Objeto da lista de produtos
@param cQtdDesc     - Texto para desconto e quantidade funciona idem ao get de produtos
@author Vendas CRM
@since 26/04/2013
@version 11.80
*/
//-------------------------------------------------------------------
Static Function STIConfirmProd( oGetList , cQtdDesc , lOpenRegItem ) 
Local nRecno	:= 0
Local nPos		:= oGetList:GetPos()
Local lSaveOrc	:= IIF( ValType(STFGetCfg( "lSaveOrc" , .F. )) == "L" , STFGetCfg( "lSaveOrc" , .F. )  , .F. )   //Salva venda como orcamento
Local lGrvPesq :=  AliasInDic("MFL") .AND. SuperGetMV("MV_LJGRVCS", .F., 0) == 1 //Valida se grava Consulta de produtos

Default cQtdDesc 		:= ""
Default lOpenRegItem := .T.

If Empty(cQtdDesc)
	cQtdDesc := AllTrim(STIGetProd())
EndIf

If nPos > 0
	nRecno := aRecno[nPos]
	cGetProduct := Space(40)
	SB1->(DbGoTo(nRecno))
	If lOpenRegItem
		STIRegItemInterface()
	EndIf	
	STIItemregister(cQtdDesc + SB1->B1_COD)
	
	// Grava Consulta na tabela MFL
	If lGrvPesq .AND. !lSaveOrc // Se existir tabela MFL - Consulta de Preco pelo PDV
		STIRecProdMFL({{SB1->B1_COD}})
	EndIf
	
	nGetVlrDesc := 0
	nGetPercDesc := 0
	nGetQtde := 1
	aRecno := {}
EndIf

Return .T.

//-------------------------------------------------------------------
/*{Protheus.doc} STIRetItem
Quando clicar em cancelar volta para a tela de registro de item

@param 
@author  Vendas CRM
@since   26/04/2013
@version 11.80
*/
//-------------------------------------------------------------------
Static Function STIRetItem()
CursorArrow()
cGetProduct := Space(40)
STIRegItemInterface()
Return .T.

//-------------------------------------------------------------------
/*{Protheus.doc} STIChangeInfo
Troca a imagem e as informacoes do produto ao rolar a lista de produtos.

@param 
@author  Vendas CRM
@since   26/04/2013
@version 11.80
*/
//-------------------------------------------------------------------
Static Function STIChangeInfo( oList, oImg )
Local nRecno	:= 0                                            // Recno do produto na SB1
Local nPos		:= oList:GetPos()                               // Linha posicionada da listbox
Local aArea     := GetArea()                                    // Guarda area corrente
Local nMoeda    := STBGetCurrency()                             // Moeda corrente
Local cMoedaSimb:= SuperGetMV( "MV_SIMB" + Str(nMoeda ,1 ) ) 	// Simbolo da moeda corrente
Local cProdData := ""                                           // Dados do produto
Local oPanelMVC := STIGetPanel()                                // Panel onde serao exibidas as informacoes do produto
Local nPrice    := 0                                            // Preco do produto
Local cProdVal  := ""
Local cPathImg  := AllTrim(SuperGetMV("MV_LJIMAGE", .F., ""))	 // Caminho da imagem Opcional 
Local cExtImg  := AllTrim(SuperGetMV("MV_LJIMGEX", .F., ".jpg"))	 // extensão da imagem Opcional 

If nPos > 0 .AND. nPos <= Len(aRecno)
	nRecno := aRecno[nPos]
	cGetProduct := Space(40)
	SB1->(DbGoTo(nRecno))
	
	nPrice 	:= STWFormPr( SB1->B1_COD, STDGPBasket( "SL1", "L1_CLIENTE" ), Nil, STDGPBasket( "SL1" , "L1_LOJA" ), nMoeda )
	
	cProdData := SB1->B1_DESC+CRLF+CRLF+CRLF+AllTrim(SB1->B1_COD)
	cProdVal  := CRLF+CRLF+CRLF+cMoedaSimb+AllTrim(Transform(nPrice,PesqPict("SL1","L1_VLRTOT")))
	
	If ValType(oLblProdDados) <> "U"
		oLblProdDados:SetText(cProdData)
		oLblProdVal:SetText(cProdVal)
	Else
		oLblProdDados:= TSay():New(oPanelMVC:nHeight/3.6378+10,POSHOR_1,{||cProdData},oMainPanel,,,,,,.T.,,,,100)
		oLblProdDados:SetCSS( POSCSS (GetClassName(oLblProdDados), CSS_LABEL_FOCAL )) 
		
		oLblProdVal := TSay():New(oPanelMVC:nHeight/3.6378+10,POSHOR_1+130,{||cProdVal},oMainPanel,,,,,,.T.,,,,100)
		oLblProdVal:SetCSS( POSCSS (GetClassName(oLblProdVal), CSS_LABEL_FOCAL ))
	EndIf

    //Verifica se usa foto de arquivo 
	If Empty(cPathImg)
		ShowBitmap(oImg,SB1->B1_BITMAP,"SEMFOTO")		
	Else	
		//If File( cPathImg + AllTrim(SB1->B1_COD) + cExtImg )
		If	oImg:Load( Nil ,cPathImg + SB1->&(AllTrim(SuperGetMV("MV_LJB1COD",,"B1_COD"))) + cExtImg )
			oImg:Refresh()
		Else			
			oImg:SetEmpty()					
		EndIf		
	EndIf

EndIf

RestArea(aArea)

Return
//-------------------------------------------------------------------
/*{Protheus.doc} STLostFocus
Rotina executada ao mudar o foco do componente

@param oGetSearch - Objeto contento o componente que será executada a rotina de perda de foco 
@param oGetList     - Objeto da lista de produtos
@param lFindAll      - Busca todos os registros e traz os primeiros que achar
@author  Vendas CRM
@since   20/08/2014
@version 11.80
*/
//-------------------------------------------------------------------
Static Function STLostFocus(oGetSearch,oGetList, cGetProduct, lBusca ,;
								lFindAll)

Default  lFindAll := .F. //Busca todos os registros e traz os primeiros que achar

lBusca := .T.
If !Empty(cGetProduct) .OR. ( Empty(cGetProduct) .AND. lFindAll)
	STISearchProd(cGetProduct, oGetList, oGetSearch ,lFindAll )  // se produto nao encontrado
	cGetProduct := Space(40)
	oGetSearch:SetFocus()
EndIf

Return .T.


//-------------------------------------------------------------------
/*{Protheus.doc} STIFocusList
Rotina executada ao mudar o foco do componente de pesquisa

@param oGetList     - Objeto da lista de produtos
@author  Vendas CRM
@since   02/09/2015
@version 11.80
*/
//-------------------------------------------------------------------
Static Function STIFocusList(oGetList,oButCan)

If Len(oGetList:Aitems) > 0  
	Alert("oGetList:SetFocus()")
	oGetList:SetFocus()
	oGetList:GoTop()
Else
	oButCan:SetFocus()
EndIf

Return .T.
