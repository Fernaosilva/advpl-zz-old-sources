#Include 'Protheus.ch' 
#include "FWMVCDEF.CH"
#include "TOTVS.CH"
#include "ISAMQRY.CH"
#include "MSGRAPHI.CH"
#include "SM4M400.CH"

static oUser := SmUserUtil():New(.T.)

/*/{Protheus.doc} M4M400Vinc
	Vincula o usuario ao vendedor. Caso o vendedor ja esta associado a um usuario, verifica se o usuario consta no sistema

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Function M4M400Vinc()
If oUser:lAdmin .Or. !oUser:IsSellerUsr()
	oUser:SaveUser(SA1->(Recno()))
EndIf
Return 

/*/{Protheus.doc} M4M400When
	Verifica se o campo será possivel a alteração ou não

@param cCpo, character, Campo a ser tratado

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Function M4M400When(cCpo)
Local lRet       := .T.
Local cCampo     := ""
Local oModel
Local nOperation := 0

Default cCpo       := "" 

cCampo := AllTrim(Upper(cCpo))

If !Empty(cCampo)
	Do Case
		Case cCampo $ "A1_TABELA|A1_ATIVO|A1_COMISS|A1_CREDITO|A1_LIMCRED|A1_VENDE1|A1_VENDE2|A1_VENDE3|A1_COND|A1_VENCIM|A1_COMCLI" .Or. ;
			 cCampo $ "C5_PESSOA|C5_EMISSAO|C5_REVENC|C5_TABELA|C5_LANPAD|C5_DTSAIDA|C5_HRSAIDA|C5_VEND1|C5_PEMISS1|C5_PBAIXA1|C5_VEND2|C5_PEMISS2|C5_PBAIXA2|C5_VEND3|C5_PEMISS3|C5_PBAIXA3" .Or. ;
			 cCampo $ "C5_VALDESC|C5_DESPESA|C5_FRETE" .Or. ;
			 cCampo $ "C6_DESCONT|C6_VALDESC|C6_FRETE|C6_DESPESA|C6_VALIPI|C6_VALICM|C6_CONTSOC|C6_PERFUN|C6_IPI|C6_PICM|C6_BASEIPI|C6_BASEICM|C6_ICMSRET|C6_BRICMS|C6_BASEISS|C6_ALIQISS|C6_VALISS|C6_BASEINS|C6_ALIQINS|C6_VALINS|C6_VALCMP|C6_BASEIRR|C6_ALIQIRR|C6_VALIRRF|C6_VALCSLL|C6_BASECSL|C6_ALIQCSL|C6_COMISS|C6_RGCOMIS|C6_DESCALC|C6_ICMSDIF" .Or. ;
			 cCampo $ "DES_FRETE|DES_DESPES|DES_VALDES"
			lRet := oUser:lAdmin .Or. !oUser:IsSellerUsr()
			If ValType(oModel := FWModelActive()) == "O" .And. IsInCallStack("SM4M400")
				nOperation := oModel:GetOperation()			
				If nOperation == MODEL_OPERATION_UPDATE
					lRet := .F.
				EndIf
			EndIf
		Case cCampo == "C5_TIPO"
			oModel := FWModelActive()	
			nOperation := oModel:GetOperation()			
			If nOperation == MODEL_OPERATION_UPDATE
				lRet := EMPTY(M->C5_TIPO)
			ElseIf nOperation == MODEL_OPERATION_INSERT 
				lRet := oUser:lAdmin .Or. !oUser:IsSellerUsr()
			EndIf
		Case cCampo $ "EA_VENCTO|EA_VALOR"
			If IsInCallStack("SM4M010") .Or. IsInCallStack("SM4M400")
				lRet := oUser:lAdmin .Or. !oUser:IsSellerUsr()
			EndIf 
		Case cCampo == "A1_CODUSER"
		 	lRet := oUser:lAdmin .Or. !oUser:IsSellerUsr()
	End Case

EndIf

Return lRet

/*/{Protheus.doc} M4M400IniP
	Realiza a inicialização padrao do campo

@param cCpo, character, Campo a ser tratado
@param xInfo, undefined, Informação

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Function M4M400IniP(cCpo,xInfo)
Local cRet       := ""
Local cCampo     := ""

cCampo := AllTrim(Upper(cCpo))

If !Empty(cCampo)
	Do Case
		Case cCampo == "A1_VENDE1" 
			If oUser:IsSellerUsr()
				cRet := oUser:GetVend()
			EndIf
			
		Case cCampo == "A1_CODUSER" .Or. cCampo == "C5_VEND1" 
			If IsInCallStack("SM2A230") .Or. IsInCallStack("SM4M400")
				cRet := POSICIONE("SA1",1,xInfo,"A1_CODUSER")
			EndIf
		Case cCampo == "C5_PESSOA"
			If IsInCallStack("SM4M400")
				dbSelectArea("SA1")
				If SA1->(!Eof())			
					cRet := SA1->A1_PESSOA 
				EndIf
			EndIf
	EndCase
EndIf
		
Return cRet

/*/{Protheus.doc} SM4M400
	Função principal da rotina de Gestão de Venda

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Function SM4M400()
Local oUser      := SmUserUtil():New()
Private cM4m400Vnd  := oUser:GetVend()
Private oSmGestao := SmPanelUtil():New("Gestão de Venda")
Private lDlgVideo := .F.
dbSelectArea("SZC")

//Abre o Video de Treinamento da rotina
M4M400Video(.F.)

If oUser:lAdmin .Or. Empty(cM4m400Vnd)
	cM4m400Vnd := oUser:ChooseVen()		
EndIf
GestaoVenda(cM4m400Vnd)

Return 

/*/{Protheus.doc} M4M400Video(lForce)
Faz chamada ao youtube abrindo o vídeo de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Rafael Machado
@since 05/03/2014
@version 1.0
/*/
Function M4M400Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0026, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/eDDSomyi7Xs?list=PLFAdFcnH-6WuENn_8I6e_gLVqPnYm3eJp"},;
			{"SHARE","http://www.youtube.com/watch?v=eDDSomyi7Xs&list=PLFAdFcnH-6WuENn_8I6e_gLVqPnYm3eJp"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return

/*/{Protheus.doc} GestaoVenda
	Função responsavel pela criação da tela do rotina Gestao de venda

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function GestaoVenda()
Local aStruTab   := {	GetFldStru("ZC_SEQ"    , "ZC_SEQ") ; 
					 ,	GetFldStru("ZC_CODPROD", "ZC_CODPROD") ; 
					 ,	GetFldStru("ZC_DESCRI" , "ZC_DESCRI" ) ;
					 ,	GetFldStru("ZC_PESSOA" , "ZC_PESSOA" ) ;
					 ,	GetFldStru("ZC_NOME"   , "ZC_NOME" ) ;
					 ,	GetFldStru("ZC_QUANT"  , "ZC_QUANT" ) ;
					 ,	GetFldStru("ZC_VALBRT1", "ZC_VALBRT1" ) ;
					 ,	GetFldStru("ZC_VALBRT2", "ZC_VALBRT2" ) ;
					 ,	GetFldStru("ZC_EMISSAO", "ZC_EMISSAO" ) ;
					 }
Local oTab       := WorkTable():New(aStruTab, "SZC")
Local bAction    := {|o,cID| MyAction(o, cId, @oSmGestao,bValFat,bValCli,bValCli01,bComboProd,cComboCli)}
Local aBotoes    := {}

Local cMes01     := cValTochar(Month(dDataBase))
Local cMes02     := cValTochar(Month(dDataBase))
Local cMes03     := cValTochar(Month(dDataBase))
Local cMes04     := "  "
Local cMes05     := "  "
Local cAno01     := cValTochar(Year(dDataBase))
Local cAno03     := cValTochar(Year(dDataBase))
Local cAno04     := "    "
Local cAno05     := "    "

Local bValCli    := { || AtuBrowse("CLIENTE01"   ,@oBCli,            ,oTab,cM4m400Vnd,cMes01,cAno01,,,,@oPnlTRBCOM,@oPnlTRBNCOM)}
Local bValCli01  := { || AtuBrowse("CLIENTE02"   ,@oBCli_N,          ,oTab,cM4m400Vnd,cMes02,,,,,@oPnlTRBCOM,@oPnlTRBNCOM)}
Local bValProd   := { || AtuBrowse("PRODUTO"     ,@oBProd01,@oBProd02,oTab,cM4m400Vnd,cMes03,cAno03,,,cComboProd,@oPnlTRBVL,@oPnlTRBQT) }
Local bValFat    := { || AtuBrowse("FATURAMENTO" ,@oBFat01,@oBFat02  ,oTab,cM4m400Vnd,cMes04,cAno04,cMes05,cAno05,cComboFat,@oPnlFAT01,@oPnlFAT02) .And. Eval(bChange)}
Local bChange    := { || M4M400Graf(@oSmGestao,@oPnlGraf1,@oPnlGraf2,@oPnlFAT01,@oMenu,cMes04,cAno04,cMes05,cAno05,cComboFat)}

Local bComboCli  := { || AtuCliente(cComboCli,@oPnlTRBCOM,@oPnlTRBNCOM,@oBCli,@oBCli_N,@oSayCli01,@oSayCli02,@oSayCli03,@oGetMes01,@oGetAno01,@oGetMes02,@oSayCli04,@oSayCli05) .And. If(AllTrim(Upper(cComboCli)) == "MAIS COMPRARAM",Eval(bValCli),Eval(bValCli01))}
Local bComboProd := { || AtuProduto(cComboProd,@oPnlTRBVL ,@oPnlTRBQT, @oBProd01,@oBProd02) .And.  Eval(bValProd)}

Local oTRACKMENU/*, /*oFWMBrwPed,*/ 
Local oBCli, oBCli_N, /*oFWMBrwCli,*/ oBProd01,oBProd02, oBFat01, oBFat02
Local oFWMBrwRel
Local oGetMes01, oGetAno01, oGetMes02, oGetMes03, oGetAno03, oGetMes04, oGetAno04, oGetMes05, oGetAno05  
Local oComboFat
Local oComboCli 
Local oComboProd

Local oMenu
Local oPnlTRBQT, oPnlTRBVL, oPnlFAT01,oPnlFAT02, oPnlTRBCOM, oPnlTRBNCOM
Local oPnlGraf1, oPnlGraf2
Local oFont      := TFont():New('Arial',,18,,.F.,,,,,.F.,.T.)
Local nRow       := 0
Local nCol       := 0 
Local nWidth     := 0
Local nHeight    := 0
Local aParams
Local oSayCli01
Local oSayCli02
Local oSayCli03
Local oSayCli04
Local oSayCli05
Local oSayProd01
Local oSayProd02
Local oSayProd03

Local cFilPes := ""
Local cComboFat  := ""
Local cComboCli  := ""
Local cComboProd := ""
Local cMsgCliPed := ""
Local cMsgPedido := ""
Local cMsgClie   := ""
Local cMsgProd   := ""
Local cMsgFat    := ""
Local cMsgVid    := ""

Local aLegenda   := {}

Local aSerie2    := {}
Local aCpoFat01  := FieldsCpo("FATURAMENTO01")
Local aCpoFat02  := FieldsCpo("FATURAMENTO02")
Local aCpoCli01  := FieldsCpo("CLIENTE01")
Local aCpoCli02  := FieldsCpo("CLIENTE02")
Local aCpoProd01 := FieldsCpo("PRODUTO01")
Local aCpoProd02 := FieldsCpo("PRODUTO02")
Local aComboFat  := {STR0001,STR0002}// {"Clientes","Produto"}
Local aComboCli  := {STR0003,STR0004}// {"mais compraram","não compram"}
Local aComboProd := {STR0005,STR0006}// {"Valor","Quantidade"}

PRIVATE bDoRefresh	    := {|| }
PRIVATE bGDRefresh		:= {|| (oView:Refresh()) }		// Efetua o Refresh da GetDados
PRIVATE bRefresh		:= {|| (A010Refresh()),Eval(bDoRefresh)}	//Efetua o Refresh da NF
PRIVATE nTipFil  := 0
PRIVATE cRotina  := ""
PRIVATE aNFBasRet := {}					
PRIVATE aNFVRetIR := {}
PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {} 
Private lRps     := .F.
Private cM4M400Pes
Private oFWMBrw

//************** Retirar apos liberação da Lib ***********************
Private oFWMBrwPed
Private oFWMBrwCli
Private oPanelPed
Private oPanelCli
//********************************************************************

oTab:CreateIndex("ZC_SEQ",.F.)

cMsgCliPed := STR0007 //" Esta opção tem o objetivo de apresentar todos os clientes de um determinado vendedor, assim como os Orçamentos/Pedidos de Venda relacionado ao seu cliente."
cMsgPedido := STR0008 //" Esta opção possibilita a opção de acesso direto à tela de Orçamentos / Pedidos de Vendas, mas apenas para alteração, visualização e impressão dos pedidos sem agrupamento por cliente."
cMsgClie := STR0009 //" Esta opção tem o objetivo de apresentar todos os clientes vinculado ao vendedor, sendo possível apresentar os que efetuaram mais ou menos compras em um determinado tempo."
cMsgProd := STR0010 //" Esta opção tem o objetivo de apresentar todos os produtos vendidos pelo vendedor, sendo possível listar por quantidade ou valor de venda de um determinado mes e ano."
cMsgFat := STR0011 //" Esta opção tem o objetivo de apresentar a relação de faturamento mensal, com comparativos entre vendas do mês atual x mês anterior, mês x mesmo mês do ano anterior, etc."
cMsgVid := STR0028 //" Esta opção apresenta um vídeo de treinamento sobre a rotina Gestão de Venda"

// Crição do Panel Pincipal
oMenu := oSmGestao:AddLayerC("MENU"        ,20)
oSmGestao:AddLayerC("ROTINA"      ,80)
aAdd(aBotoes,{"CLI_PEDIDO"  ,STR0012 ,"vendedor.png"}) //"Cliente x Orçamento"
aAdd(aBotoes,{"PEDIDO"      ,STR0013 ,"pedido.png"}) //"Consulta Pedido de Venda"
aAdd(aBotoes,{"FATURAMENTO" ,STR0014 ,"graf2d.png"}) //"Faturamento Mês x Mês"
aAdd(aBotoes,{"CLIENTE"     ,STR0015 ,"cliente.png"}) //"Clientes"
aAdd(aBotoes,{"PRODUTO"     ,STR0016 ,"produto.png"}) //"Produtos"
aAdd(aBotoes,{"VIDEOAULA"   ,STR0027 ,"CRITICA.PNG"}) //"Vídeo de Treinamento"
aAdd(aBotoes,{"SAIR"        ,STR0017 ,"final.png"}) //"Sair"
oTRACKMENU := oSmGestao:AddTTrackMenu("MENU_PRIN","MENU",aBotoes,bAction)
oPanelCli := oSmGestao:AddPanel("CLI_PEDIDO"  ,"ROTINA")
//************** Retirar apos liberação da Lib ***********************
oPanelPed := oSmGestao:AddPanel("CLI_PEDIDO1" ,"ROTINA")
//********************************************************************
oSmGestao:AddPanel("CLIENTE"     ,"ROTINA")
oSmGestao:AddPanel("PRODUTO"     ,"ROTINA")
oSmGestao:AddPanel("FATURAMENTO" ,"ROTINA")
oSmGestao:AddPanel("PEDIDO"      ,"ROTINA")
oSmGestao:AddPanel("VIDEOAULA"   ,"ROTINA")

//------------------------------------------------- Cliente x Pedido de Venda -----------------------------------------------------
PergPedVen()
Pergunte("M4M010",.F.)
nTipFil:=Mv_Par02

//aLegenda := M4M010Lege()
//oSmGestao:AddLayerL("T_CLIENTE"   ,50 ,"CLI_PEDIDO")
//oSmGestao:AddLayerL("T_PEDIDO"    ,50 ,"CLI_PEDIDO")
//oFWMBrwCli  := oSmGestao:AddFWMBrowse("CLIENTE"        ,"T_CLIENTE","Cliente","SA1","SM2A230","1",.T.,.T.,cFilPes)
//oFWMBrwCli:Activate()
//oFWMBrwPed  := oSmGestao:AddFWMBrowse("PEDIDO"         ,"T_PEDIDO","Pedido de Venda","SC5","SM4M010","2",.T.,.T.,cFilPed,aLegenda)
//oFWMBrwPed:Activate()
//oFWMBrwRel  := oSmGestao:AddFWBrwRel(@oFWMBrwCli,@oFWMBrwPed,{{"C5_PESSOA","A1_PESSOA"}})
oGetCliPed  := oSmGestao:AddGet("GETCLIPED","MENU",oTrackMenu:nBottom*0.18,5,(oMenu:nBottom-165)*0.18,oMenu:nWidth*0.465,,,,,,oFont,,,,,,cMsgCliPed,,,,,,,,,.T.)

//************** Retirar apos liberação da Lib ***********************
ApplyFilter(UnquotTran(FiltCli()), "SA1", 12, 1)
oFWMBrwCli  := oSmGestao:AddFWMBrowse("CLIENTE"        ,"CLI_PEDIDO",STR0001 /*"Cliente"*/,"SA1","SM2A230","1",.T.,.T.)
oFWMBrwCli:Activate()
oPanelPed:Hide()
//********************************************************************

//---------------------------------------------- Consulta Pedido de Venda ----------------------------------------------------
oGetPed  := oSmGestao:AddGet("GETPED","MENU",oTrackMenu:nBottom*0.18,5,(oMenu:nBottom-165)*0.18,oMenu:nWidth*0.465,,,,,,oFont,,,,,,cMsgPedido,,,,,,,,,.T.)
oGetPed:Hide()

//------------------------------------------------ Faturamento Mes x Mes -----------------------------------------------------
If Month(dDataBase) == 1
	cMes04 := "12"
	cMes05 := "01"
	cAno04 := cValToChar(Year(dDataBase)-1)
	cAno05 := cValToChar(Year(dDataBase))
Else
	cMes04 := cValToChar(Month(dDataBase)-1)
	cMes05 := cValToChar(Month(dDataBase))
	cMes04 := If(Len(cMes04) == 1,"0"+cMes04,cMes04)
	cMes05 := If(Len(cMes05) == 1,"0"+cMes05,cMes05)
	cAno04 := cValToChar(Year(dDataBase))
	cAno05 := cValToChar(Year(dDataBase))
EndIf
oSmGestao:AddLayerL("FATURAMENTOUP"  ,10 ,"FATURAMENTO")
oSmGestao:AddLayerL("FATURAMENTOMID" ,50 ,"FATURAMENTO")
oPnlFAT01 := oSmGestao:AddPanel("FATURAMENTO01"         ,"FATURAMENTOMID")
oPnlFAT02 := oSmGestao:AddPanel("FATURAMENTO02"        ,"FATURAMENTOMID")
oSmGestao:AddLayerL("FATURAMENTODOWN",40 ,"FATURAMENTO")
oPnlGraf1 := oSmGestao:AddLayerC("FATURAMENTODOWNL",50 ,"FATURAMENTODOWN")
oPnlGraf2 := oSmGestao:AddLayerC("FATURAMENTODOWNR",50 ,"FATURAMENTODOWN")
nRow := 0.8
nCol := 1
nWidth := 14
nHeight := 10
If !SmIsHtml()
	oGetMes04  := oSmGestao:AddGet("MES04","FATURAMENTOUP",nRow,nCol,nWidth,nHeight,,"99",bValFat,,,,,,,,,@cMes04,,,"Mês: ",2)
	oGetAno04  := oSmGestao:AddGet("ANO04","FATURAMENTOUP",nRow,nCol+5,nWidth+6,nHeight,,"9999",bValFat,,,,,,,,,@cAno04,,,"Ano: ",2)
	oGetMes05  := oSmGestao:AddGet("MES05","FATURAMENTOUP",nRow,nCol+11,nWidth,nHeight,,"99",bValFat,,,,,,,,,@cMes05,,," X Mês: ",2)
	oGetAno05  := oSmGestao:AddGet("ANO05","FATURAMENTOUP",nRow,nCol+17,nWidth+6,nHeight,,"9999",bValFat,,,,,,,,,@cAno05,,,"Ano: ",2)
	oComboFat  := oSmGestao:AddCombo("COMBO01","FATURAMENTOUP",,nRow,nCol+23,nWidth+20,nHeight,,aComboFat,bValFat, , , , , , , @cComboFat, "Agrupar por:", 2) 
Else
	oSayFat01 := oSmGestao:AddSay("SAYPROD01","FATURAMENTOUP",nRow,nCol,,, {||'Mes:'})
	oGetMes04 := oSmGestao:AddGet("MES04","FATURAMENTOUP",nRow,nCol+2,nWidth,nHeight,,"99",bValFat,,,,,,,,,@cMes04)
	oSayFat02 := oSmGestao:AddSay("SAYPROD02","FATURAMENTOUP",nRow,nCol+5,,, {||'Ano:'})
	oGetAno04 := oSmGestao:AddGet("ANO04","FATURAMENTOUP",nRow,nCol+7,nWidth+6,nHeight,,"9999",bValFat,,,,,,,,,@cAno04)
	oSayFat03 := oSmGestao:AddSay("SAYPROD02","FATURAMENTOUP",nRow,nCol+11.2,,, {||' X Mes:'})
	oGetMes05 := oSmGestao:AddGet("MES05","FATURAMENTOUP",nRow,nCol+14,nWidth,nHeight,,"99",bValFat,,,,,,,,,@cMes05)
	oSayFat04 := oSmGestao:AddSay("SAYPROD02","FATURAMENTOUP",nRow,nCol+17,,, {||'Ano:'})
	oGetAno05 := oSmGestao:AddGet("ANO05","FATURAMENTOUP",nRow,nCol+19,nWidth+6,nHeight,,"9999",bValFat,,,,,,,,,@cAno05)
	oSayFat05 := oSmGestao:AddSay("SAYPROD02","FATURAMENTOUP",nRow,nCol+24,,, {||"Agrupar por:"})
	oComboFat := oSmGestao:AddCombo("COMBO01","FATURAMENTOUP",,nRow,nCol+29.3,nWidth+20,nHeight,,aComboFat,bValFat, , , , , , , @cComboFat) 
EndIf
oBFat01 := oSmGestao:AddFWMBrowse("GRIDFAT01","FATURAMENTO01",STR0020 /*"Faturamento Mes x Mes"*/,"SZC","","1",.T.,.T.,,,{},aCpoFat01,bChange,.F.)
oBFat02 := oSmGestao:AddFWMBrowse("GRIDFAT02","FATURAMENTO02",STR0020 /*"Faturamento Mes x Mes"*/,"SZC","","2",.T.,.T.,,,{},aCpoFat02,bChange,.F.)
oBFat01:Activate()
oBFat02:Activate()
oGetFat  := oSmGestao:AddGet("GETFAT","MENU",oTrackMenu:nBottom*0.18,5,(oMenu:nBottom-165)*0.18,oMenu:nWidth*0.465,,,,,,oFont,,,,,,cMsgFat,,,,,,,,,.T.)
oGetFat:Hide()
Eval(bValFat)

//---------------------------------------------------- Clientes ---------------------------------------------------------
cMes01 := If(Len(cMes01) == 1,"0"+cMes01,cMes01)
cMes02 := "  "
oSmGestao:AddLayerL("CLIENTEUP"  ,10 ,"CLIENTE")
oSmGestao:AddLayerL("CLIENTEDOWN",90 ,"CLIENTE")
oPnlTRBCOM  := oSmGestao:AddPanel("TRBCOM"         ,"CLIENTEDOWN")
oPnlTRBNCOM := oSmGestao:AddPanel("TRBNCOM"        ,"CLIENTEDOWN")

nRow := 0.8
nCol := 1
nWidth := 14
nHeight := 10
If !SmIsHtml()
	oComboCli := oSmGestao:AddCombo("COMBO02","CLIENTEUP",,nRow,nCol,nWidth+45,nHeight,,aComboCli,bComboCli, , , , , , , @cComboCli, "Cliente:", 2)
	oGetMes01 := oSmGestao:AddGet("MES01","CLIENTEUP",nRow,nCol+11,nWidth+6,nHeight,,"99",bValCli,,,,,,,,,@cMes01,,,"Mês: ",2)
	oGetAno01 := oSmGestao:AddGet("ANO01","CLIENTEUP",nRow,nCol+16,nWidth+6,nHeight,,"9999",bValCli,,,,,,,,,@cAno01,,,"Ano: ",2)
	oGetMes02 := oSmGestao:AddGet("MES02","CLIENTEUP",nRow,nCol+11,nWidth,nHeight,,"99",bValCli01,,,,,,,,,@cMes02,,,"há: ",2)
	oSayCli04 := oSmGestao:AddSay("SAY01","CLIENTEUP",nRow,nCol+14.5,,, {||'meses.'})
Else
	oSayCli01 := oSmGestao:AddSay("SAYCLI01","CLIENTEUP",nRow,nCol,,, {||'Cliente'})
	oComboCli := oSmGestao:AddCombo("COMBO02","CLIENTEUP",,nRow,nCol+3,nWidth+45,nHeight,,aComboCli,bComboCli, , , , , , , @cComboCli)
	
	oSayCli02 := oSmGestao:AddSay("SAYCLI02","CLIENTEUP",nRow,nCol+11,,, {||'Mes:'})
	oGetMes01  := oSmGestao:AddGet("MES01","CLIENTEUP",nRow,nCol+13,nWidth+6,nHeight,,"99",bValCli,,,,,,,,,@cMes01)
	oSayCli03 := oSmGestao:AddSay("SAYCLI03","CLIENTEUP",nRow,nCol+16,,, {||'Ano:'})
	oGetAno01  := oSmGestao:AddGet("ANO01","CLIENTEUP",nRow,nCol+18,nWidth+6,nHeight,,"9999",bValCli,,,,,,,,,@cAno01)
	oSayCli04 := oSmGestao:AddSay("SAYCLI01","CLIENTEUP",nRow,nCol+11,,, {||'há: '})

	oGetMes02 := oSmGestao:AddGet("MES02","CLIENTEUP",nRow,nCol+13,nWidth,nHeight,,"99",bValCli01,,,,,,,,,@cMes02)
	oSayCli05 := oSmGestao:AddSay("SAY01","CLIENTEUP",nRow,nCol+15.5,,, {||'meses.'})
EndIf
oBCli := oSmGestao:AddFWMBrowse("GRIDCLI01","TRBCOM",STR0001 /*"Clientes"*/,"SZC","","1",.T.,.T.,,,{},aCpoCli01,,.F.)
oBCli:Activate()
oBCli_N := oSmGestao:AddFWMBrowse("GRIDCLI02","TRBNCOM",STR0001 /*"Clientes"*/,"SZC","","2",.T.,.T.,,,{},aCpoCli02,,.F.)
oBCli_N:Activate()
oGetCliente  := oSmGestao:AddGet("GETCLI","MENU",oTrackMenu:nBottom*0.18,5,(oMenu:nBottom-165)*0.18,oMenu:nWidth*0.465,,,,,,oFont,,,,,,cMsgClie,,,,,,,,,.T.)
oGetCliente:Hide()
Eval(bComboCli)

//---------------------------------------------------- Produtos ---------------------------------------------------------
cMes03 := If(Len(cMes03) == 1,"0"+cMes03,cMes03)
oSmGestao:AddLayerL("PRODUTOUP"  ,10 ,"PRODUTO")
oSmGestao:AddLayerL("PRODUTODOWN",90 ,"PRODUTO")
oPnlTRBVL := oSmGestao:AddPanel("TRBVL"        ,"PRODUTODOWN")
oPnlTRBQT := oSmGestao:AddPanel("TRBQT"        ,"PRODUTODOWN")
nRow := 0.8
nCol := 1 
nWidth := 14
nHeight := 10
If !SmIsHtml()
	oGetMes03  := oSmGestao:AddGet("MES03","PRODUTOUP",nRow,nCol,nWidth,nHeight,,"99",bValProd,,,,,,,,,@cMes03,,,"Mês: ",2)
	oGetAno03  := oSmGestao:AddGet("ANO03","PRODUTOUP",nRow,nCol+5,nWidth+6,nHeight,,"9999",bValProd,,,,,,,,,@cAno03,,,"Ano: ",2)
	oComboProd := oSmGestao:AddCombo("COMBO03","PRODUTOUP",,nRow,nCol+11,nWidth+45,nHeight,,aComboProd,bComboProd, , , , , , , @cComboProd, "Listar por:", 2)
Else
	oSayProd01 := oSmGestao:AddSay("SAYPROD01","PRODUTOUP",nRow,nCol,,, {||'Mes:'})
	oGetMes03 := oSmGestao:AddGet("MES03","PRODUTOUP",nRow,nCol+2,nWidth,nHeight,,"99",bValProd,,,,,,,,,@cMes03)
	oSayProd02 := oSmGestao:AddSay("SAYPROD02","PRODUTOUP",nRow,nCol+5,,, {||'Ano:'})
	oGetAno03 := oSmGestao:AddGet("ANO03","PRODUTOUP",nRow,nCol+7.2,nWidth+13,nHeight,,"9999",bValProd,,,,,,,,,@cAno03)
	oSayProd03 := oSmGestao:AddSay("SAYPROD03","PRODUTOUP",nRow,nCol+12,,, {||'Listar por: '})
	oComboProd := oSmGestao:AddCombo("COMBO03","PRODUTOUP",,nRow,nCol+17,nWidth+45,nHeight,,aComboProd,bComboProd, , , , , , , @cComboProd)
EndIf
oBProd01 := oSmGestao:AddFWMBrowse("GRIPRODVLR","TRBVL",STR0021 /*"Produtos"*/,"SZC","","1",.T.,.T.,,,{},aCpoProd01,,.F.)
oBProd01:Activate()
oBProd02 := oSmGestao:AddFWMBrowse("GRIPRODQTD","TRBQT",STR0021 /*"Produtos"*/,"SZC","","1",.T.,.T.,,,{},aCpoProd02,,.F.)
oBProd02:Activate()
oGetProd  := oSmGestao:AddGet("GETPROD","MENU",oTrackMenu:nBottom*0.18,5,(oMenu:nBottom-165)*0.18,oMenu:nWidth*0.465,,,,,,oFont,,,,,,cMsgProd,,,,,,,,,.T.)
oGetProd:Hide()
Eval(bComboProd)

//---------------------------------------------------- Videoaula ---------------------------------------------------------
oGetVid  := oSmGestao:AddGet("GETVID","MENU",oTrackMenu:nBottom*0.18,5,(oMenu:nBottom-165)*0.18,oMenu:nWidth*0.465,,,,,,oFont,,,,,,cMsgVid,,,,,,,,,.T.)
oGetVid:Hide()

MyAction(@oTRACKMENU, "CLI_PEDIDO", @oSmGestao,bValFat,bValCli,bValCli01,bComboProd,cComboCli)
oSmGestao:oDlgPrinc:Refresh()
oSmGestao:Activate()
oSmGestao:Destroy()

oTab:Zap()
oTab:Close()

Return

/*/{Protheus.doc} MyAction
	Função responsavel pela ação do Menu

@param oTrackMenu, object, Objeto da classe TrackMenu
@param cVend, character, Código do Vendedor
@param oSmGestao, object, Objeto da classe SmPanelUtil

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function MyAction(oTrackMenu, cId, oSmGestao,bFat,bCli,bCli01,bProd,cComboCli)
Local oPanel

oTrackMenu:lReadOnly := .F.

oPanel := oSmGestao:GetPanel("CLI_PEDIDO")
oPanel:HIDE()
//************** Retirar apos liberação da Lib ***********************
oPanel := oSmGestao:GetPanel("CLI_PEDIDO1")
oPanel:HIDE()
//********************************************************************
oPanel := oSmGestao:GetPanel("CLIENTE")
oPanel:HIDE()
oPanel := oSmGestao:GetPanel("PRODUTO")
oPanel:HIDE()
oPanel := oSmGestao:GetPanel("FATURAMENTO")
oPanel:HIDE()
oPanel := oSmGestao:GetPanel("PEDIDO")
oPanel:HIDE()
oPanel := oSmGestao:GetPanel("VIDEOAULA")
oPanel:HIDE()

oSmGestao:Erase("GRAFIC1")
oSmGestao:Erase("GRAFIC2")
If !cId == "SAIR"
	oPanel := oSmGestao:GetPanel(cId)
	oPanel:Show()
	oObjCliPed := oSmGestao:GetObject("GETCLIPED")
	oObjCli := oSmGestao:GetObject("GETCLI")
	oObjProd := oSmGestao:GetObject("GETPROD")		
	oObjPed := oSmGestao:GetObject("GETPED")
	oObjFat := oSmGestao:GetObject("GETFAT")
	oObjVid := oSmGestao:GetObject("GETVID")
	
	If Valtype(oObjCliPed) == "O"
		oObjCliPed:Hide()
	EndIf
	If Valtype(oObjCli) == "O"
		oObjCli:Hide()
	EndIf
	If Valtype(oObjProd) == "O"
		oObjProd:Hide()
	EndIf
	If Valtype(oObjPed) == "O"
		oObjPed:Hide()
	EndIf
	If Valtype(oObjFat) == "O"
		oObjFat:Hide()
	EndIf
	If Valtype(oObjVid) == "O"
		oObjVid:Hide()	
	EndIf
	If cId == "CLI_PEDIDO" 
		ApplyFilter(UnquotTran(FiltCli()), "SA1", 12, 1)
		If Valtype(oObjCliPed) == "O"	
			oObjCliPed:Show()
		EndIf
		oObjCliPed := oSmGestao:GetObject("CLIENTE")
		oObjCliPed:Refresh(.T.)
	ElseIf cId == "CLIENTE"
		If Valtype(oObjCli) == "O"
			oObjCli:Show()
		EndIf
		If cComboCli == STR0003
			Eval(bCli)
		Else
			Eval(bCli01)
		EndIf
	ElseIf cId == "PRODUTO"
		If Valtype(oObjProd) == "O"	
			oObjProd:Show()
		EndIf
		Eval(bProd)
	ElseIf cId == "PEDIDO"
		ApplyFilter(,"SA1",,)
		If Valtype(oObjPed) == "O"
			ApplyFilter(UnquotTran(FiltPedi()), "SC5", 10, 1)
			SC5->(dbGotop())
			If Type("oFWmBrw") == "O"
				oFWMBrw:Refresh(.T.)
			Else
				oFWMBrw  := oSmGestao:AddFWMBrowse("CON_PEDIDO"         ,"PEDIDO",STR0019 /*"Pedido de Venda"*/,"SC5","","1",.T.,.T.,,M4M010Lege(),ConsPedido())
				oFWMBrw:Activate()
			EndIf
			oObjPed:Show()
		EndIf
	ElseIf cId == "FATURAMENTO" 
		ApplyFilter(,"SA1",,)
		If Valtype(oObjFat) == "O"	
			oObjFat:Show()
		EndIf
		Eval(bFat)
	ElSeIf cId == "VIDEOAULA"
		If Valtype(oObjVid) == "O" .And. !lDlgVideo
			oObjVid:Show()
			lDlgVideo := .T.
			M4M400Video(.T.)
			lDlgVideo := .F.
		EndIf	
	EndIf
Else
	oSmGestao:oDlgPrinc:End()
EndIf

Return 

/*/{Protheus.doc} AtuBrowse
	Função responsavel pela atualização dos browse conforme a solitação realizada.

@param cOpcao, character, Objeto da classe TrackMenu
@param oObject01, object, Objeto da classe FWmBrowse
@param oObject02, object, Objeto da classe FWmBrowse
@param oTab, object, Objeto da classe WorkTable
@param cVend, character, Codigo do Vendedor
@param cMes, character, Mes 
@param cAno, character, Ano
@param cMes01, character, Mes01
@param cAno01, character, Mes02
@param cCombo, character, Opção do Combo
@param oPanel01, object, Objeto da classe TPanel
@param oPanel02, object, Objeto da classe TPanel

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function AtuBrowse(cOpcao,oObject01,oObject02,oTab,cVend,cMes,cAno,cMes01,cAno01,cCombo,oPanel01,oPanel02)
Local lRet       := .T.
Local i
Local cFilterSA1 := SA1->(DbFilter())
Local cFilterSF2 := SF2->(DbFilter())
Local cFilterSD2 := SD2->(DbFilter())

If !Empty(cFilterSA1)
	SA1->(DbClearFilter())
EndIf

If !Empty(cFilterSF2)
	SF2->(DbClearFilter())
EndIf

If !Empty(cFilterSD2)
	SD2->(DbClearFilter())
EndIf

If !(AllTrim(Upper(cOpcao)) == "CLIENTE02")
	If (ValType(cMes) == "C" .And. (Val(cMes) == 0 .Or. Val(cMes) > 12)) .Or. (ValType(cMes01) == "C" .And. (Val(cMes01) == 0 .Or. Val(cMes01) > 12)) 
		HELP(2,"",STR0022,STR0023) // "Informe um mes correto.","Entre 01 e 12."
		lRet :=  .F.
	EndIf 
EndIf

If lRet
	oTab:Zap()
	If AllTrim(Upper(cOpcao)) == "CLIENTE01"
		aDados := GetCliComp(cVend,cMes,cAno)	
		For i := 1 To Len(aDados)
			SZC->(RecLock("SZC",.T.))
			SZC->ZC_SEQ := StrZero(i,TamSX3("ZC_SEQ")[1])
			SZC->ZC_PESSOA := aDados[i][1]
			SZC->ZC_NOME := aDados[i][2]
			SZC->ZC_VALBRT1 := aDados[i][3]
		Next
		If ValType(oObject01) == "O"
			oObject01:Refresh(.T.)
		EndIf
		SZC->(DbGoTop())
	ElseIf AllTrim(Upper(cOpcao)) == "CLIENTE02"
		aDados := GetCliNCom(cVend,cMes)
		For i := 1 To Len(aDados)
			SZC->(RecLock("SZC",.T.))
			SZC->ZC_SEQ := StrZero(i,TamSX3("ZC_SEQ")[1]) 
			SZC->ZC_PESSOA := aDados[i][1]
			SZC->ZC_NOME := aDados[i][2]
			SZC->ZC_EMISSAO := aDados[i][3]
			SZC->ZC_VALBRT1 := aDados[i][4]
		Next
		If ValType(oObject01) == "O"
			oObject01:Refresh(.T.)
		EndIf
		SZC->(DbGoTop())
	ElseIf AllTrim(Upper(cOpcao)) == "PRODUTO"
		aDados := GetProduto(cVend,cMes,cAno,@cCombo)
		If AllTrim(Upper(cCombo)) == "VALOR"
			For i := 1 To Len(aDados)
				SZC->(RecLock("SZC",.T.))
				SZC->ZC_SEQ := StrZero(i,TamSX3("ZC_SEQ")[1])
				SZC->ZC_CODPROD := aDados[i][1]
				SZC->ZC_DESCRI := aDados[i][2]
				SZC->ZC_VALBRT1 := aDados[i][3]
			Next
			If ValType(oObject01) == "O"
				oObject01:Refresh(.T.)
			EndIf
			SZC->(DbGoTop())
		Else
			For i := 1 To Len(aDados)
				SZC->(RecLock("SZC",.T.))
				SZC->ZC_SEQ := StrZero(i,TamSX3("ZC_SEQ")[1])
				SZC->ZC_CODPROD := aDados[i][1]
				SZC->ZC_DESCRI := aDados[i][2]
				SZC->ZC_QUANT := aDados[i][3]
			Next
			If ValType(oObject02) == "O"
				oObject02:Refresh(.T.)
			EndIf
			SZC->(DbGoTop())
		EndIf

	ElseIf AllTrim(Upper(cOpcao)) == "FATURAMENTO"
		aDados := GetFat(cVend,cMes,cAno,cMes01,cAno01,@cCombo)
		If AllTrim(Upper(cCombo)) == "CLIENTES" 
			If ValType(oPanel01) == "O" .And. ValType(oPanel02) == "O"
				oPanel02:Hide()
				oPanel01:Show()
			EndIf
			For i := 1 To Len(aDados)
				SZC->(RecLock("SZC",.T.))
				SZC->ZC_SEQ := StrZero(i,TamSX3("ZC_SEQ")[1])
				SZC->ZC_PESSOA := aDados[i][1]
				SZC->ZC_NOME := aDados[i][2]
				SZC->ZC_VALBRT1 := aDados[i][3]
				SZC->ZC_VALBRT2 := aDados[i][4]
			Next
			If ValType(oObject01) == "O"
				oObject01:Refresh(.T.)
			EndIf
			SZC->(DbGoTop())
		Else
			If ValType(oPanel01) == "O" .And. ValType(oPanel02) == "O" 
				oPanel01:Hide()
				oPanel02:Show()
			EndIf
			For i := 1 To Len(aDados)
				SZC->(RecLock("SZC",.T.))
				SZC->ZC_SEQ := StrZero(i,TamSX3("ZC_SEQ")[1])
				SZC->ZC_CODPROD := aDados[i][1]
				SZC->ZC_DESCRI := aDados[i][2]
				SZC->ZC_VALBRT1 := aDados[i][3]
				SZC->ZC_VALBRT2 := aDados[i][4]
			Next
			If ValType(oObject02) == "O"
				oObject02:Refresh(.T.)
			EndIf			
			SZC->(DbGoTop())
		EndIf	
	EndIf

EndIf

If !Empty(cFilterSA1)
	If cOpcao == "CLIENTE02"
		cFilterSA1 := "A1_CLIENTE == 'S'"
	EndIF
	SA1->(DbSetFilter({|| &cFilterSA1 }, cFilterSA1))
	SA1->(DbGoTop())
EndIf

If !Empty(cFilterSF2)
	SF2->(DbSetFilter({|| &cFilterSF2 }, cFilterSF2))
	SF2->(DbGoTop())
EndIf

If !Empty(cFilterSD2)
	SD2->(DbSetFilter({|| &cFilterSD2 }, cFilterSD2))
	SD2->(DbGoTop())
EndIf

Return lRet

/*/{Protheus.doc} AtuCliente
	Função responsavel manipulação de visualização dos panels do cliente

@param cCombo, character, Opção do Combo
@param oGetMes01, object, Objeto da classe TGet
@param oGetAno01, object, Objeto da classe TGet
@param oPanel01, object, Objeto da classe TPanel
@param oGetMes02, object, Objeto da classe TGet
@param oSay01, object, Objeto da classe TSay
@param oPanel02, object, Objeto da classe TPanel 

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function AtuCliente(cCombo,oPanel01,oPanel02,oBrowse01,oBrowse02,oSay01,oSay02,oSay03,oGetMes01,oGetAno01,oGetMes02,oSay04,oSay05)

If AllTrim(Upper(cCombo)) == "MAIS COMPRARAM"
	oGetMes01:show()
	oGetAno01:show()
	oPanel01:show()
	oGetMes02:hide()
	oSay04:hide()
	oPanel02:hide()
	oBrowse01:Refresh(.T.)
	If ValType(oSay05) == "O"
		oSay05:Hide()
	EndIf
	If ValType(oSay02) == "O"
		oSay02:Show()
	EndIf
	If ValType(oSay03) == "O"
		oSay03:Show()
	EndIf
Else
	oGetMes01:hide()
	oGetAno01:hide()
	oPanel01:hide()
	oGetMes02:show()
	If ValType(oSay02) == "O"
		oSay02:hide()
	EndIf
	If ValType(oSay03) == "O"
		oSay03:hide()
	EndIf
	oSay04:show()
	
	If Valtype(oSay05) == "O"
		oSay05:Show()
	EndIf 
	oPanel02:show()
	oBrowse02:Refresh(.T.)
EndIf

Return .T.

/*/{Protheus.doc} AtuProduto
	Função responsavel manipulação de visualização dos panels do produto

@param cCombo, character, Opção do Combo
@param oPanel01, object, Objeto da classe TPanel
@param oPanel02, object, Objeto da classe TPanel 
@param oBrowse01, object, Objeto da classe FWmBrowse
@param oBrowse02, object, Objeto da classe FWmBrowse 

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function AtuProduto(cCombo,oPanel01,oPanel02,oBrowse01,oBrowse02)

If AllTrim(Upper(cCombo)) == "VALOR"
	oPanel02:hide()
	oPanel01:Show()
	oBrowse01:Refresh(.T.)
Else
	oPanel01:hide()
	oPanel02:Show()
	oBrowse02:Refresh(.T.)
EndIf

Return .T.

/*/{Protheus.doc} GetCliComp
	Função responsavel busca dos clientes que mais compram

@param cVendedor, character, Codigo do Vendedor
@param cMes, character, Mes
@param cAno, character, Ano 

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function GetCliComp(cVendedor,cMes,cAno)
Local aRet       := {}
Local aDates     := MonthInter(Val(cMes), Val(cAno))

If !Empty(cVendedor)
	XSELECT #(F2_PESSOA), #(F2_VALBRUT), #(F2_DOC), #(F2_SERIE);
		FROM (TAB SF2 ;
				WHERE F2_FILIAL == ?xFilial("SF2")? ;
					.And. DtoS(F2_EMISSAO) >= ?dDataIni? ;
					.And. DtoS(F2_EMISSAO) <= ?dDataFim? ;
					.And. F2_VEND1 == ?cVendedor? ;
					.And. F2_STATUS <> '2' ;
					.And. F2_BASEDUP > 0 ;
				ORDER 5 ;
			) ;
		PARAMS {{"dDataIni", DtoS(aDates[1])} ;
			, 	{"dDataFim", DtoS(aDates[2])} ;
			, 	{"cVendedor", cVendedor}} ;
		PROC (AddCli(aRet, aLine))
Else
	XSELECT #(F2_PESSOA), #(F2_VALBRUT), #(F2_DOC), #(F2_SERIE);
		FROM (TAB SF2 ;
				WHERE F2_FILIAL == ?xFilial("SF2")? ;
					.And. DtoS(F2_EMISSAO) >= ?dDataIni? ;
					.And. DtoS(F2_EMISSAO) <= ?dDataFim? ;
					.And. F2_STATUS <> '2' ;
					.And. F2_BASEDUP > 0 ;
				ORDER 5 ;
			) ;
		PARAMS {{"dDataIni", DtoS(aDates[1])} ;
			, 	{"dDataFim", DtoS(aDates[2])}} ;
		PROC (AddCli(aRet, aLine))
EndIf	
aSort(aRet,,, { |x, y| x[3] > y[3]  }) //Organizar por soma de total

Return aRet

/*/{Protheus.doc} GetCliNCom
	Função responsavel busca dos clientes que menos compram

@param cVendedor, character, Codigo do Vendedor
@param cMes, character, Mes

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function GetCliNCom(cVendedor,cMes)
Local aAntes     := {}
Local aDepois    := {}
Local aRet       := {}
Local i, nPos
Local nMes       := Val(cMes) 
Local dDataIni   := dDataBase-(nMes*30)
Local aClientes  := {}

If !Empty(cVendedor)
	XSELECT #(A1_PESSOA), #(dDataBase);
		FROM (TAB SA1 ;
				WHERE A1_FILIAL == ?xFilial("SA1")? ;
					.And. A1_CLIENTE == "S"   ;
					.And. A1_VENDE1 == ?cVendedor? ;
			) ;
		PARAMS {{"cVendedor", cVendedor}} ;
		PROC (AddCli(aClientes, aLine))

	XSELECT #(F2_PESSOA), #(F2_EMISSAO), #(F2_DOC), #(F2_SERIE), #(F2_VALBRUT) ;
		FROM (TAB SF2 ;
				WHERE F2_FILIAL == ?xFilial("SF2")? ;
					.And. DtoS(F2_EMISSAO) <= ?dDataIni? ;
					.And. F2_VEND1 == ?cVendedor? ;
					.And. F2_STATUS <> '2' ;
					.And. F2_BASEDUP > 0 ;
					.And. F2_TIPO   == '1' ;
				ORDER 5 ;
			) ;
		PARAMS {{"dDataIni", DtoS(dDataIni)} ;
			,  	{"cVendedor", cVendedor}} ;
		PROC (AddNCli(aAntes, aLine))
	XSELECT #(F2_PESSOA), #(F2_EMISSAO), #(F2_DOC), #(F2_SERIE), #(F2_VALBRUT) ;
		FROM (TAB SF2 ;
				WHERE F2_FILIAL == ?xFilial("SF2")? ;
					.And. DtoS(F2_EMISSAO) > ?dDataIni? ;
					.And. F2_VEND1 == ?cVendedor? ;
					.And. F2_STATUS <> '2' ;
					.And. F2_BASEDUP > 0 ;
					.And. F2_TIPO   == '1' ;
				ORDER 5 ;
			) ;
		PARAMS {{"dDataIni", DtoS(dDataIni)} ;
			,  	{"cVendedor", cVendedor}} ;
		PROC (AddNCli(aDepois,aLine))
Else
	XSELECT #(A1_PESSOA), #(dDataBase);
		FROM (TAB SA1 ;
				WHERE A1_FILIAL == ?xFilial("SA1")?; 
				.And. A1_CLIENTE == "S"   ;
			) ;
		PROC (AddCli(aClientes, aLine))

	XSELECT #(F2_PESSOA), #(F2_EMISSAO), #(F2_DOC), #(F2_SERIE), #(F2_VALBRUT) ;
		FROM (TAB SF2 ;
				WHERE F2_FILIAL == ?xFilial("SF2")? ;
					.And. DtoS(F2_EMISSAO) <= ?dDataIni? ;
					.And. F2_STATUS <> '2' ;
					.And. F2_BASEDUP > 0 ;
					.And. F2_TIPO   == '1' ;
				ORDER 5 ;
			) ;
		PARAMS {{"dDataIni", DtoS(dDataIni)}} ;
		PROC (AddNCli(aAntes, aLine))
	XSELECT #(F2_PESSOA), #(F2_EMISSAO), #(F2_DOC), #(F2_SERIE), #(F2_VALBRUT) ;
		FROM (TAB SF2 ;
				WHERE F2_FILIAL == ?xFilial("SF2")? ;
					.And. DtoS(F2_EMISSAO) > ?dDataIni? ;
					.And. F2_STATUS <> '2' ;
					.And. F2_BASEDUP > 0 ;
					.And. F2_TIPO   == '1' ;
				ORDER 5 ;
			) ;
		PARAMS {{"dDataIni", DtoS(dDataIni)}} ;
		PROC (AddNCli(aDepois, aLine))
EndIf

For i := 1 To Len(aDepois)
	If (nPos := aScan(aAntes,{|X| X[1] == aDepois[i][1]})) > 0
		aDel(aAntes,nPos)
		aSize(aAntes,Len(aAntes)-1)
	EndIf
	
	If (nPos := aScan(aClientes,{|X| X[1] == aDepois[i][1]})) > 0
		aDel(aClientes,nPos)
		aSize(aClientes,Len(aClientes)-1)
	EndIf	
Next

For i := 1 To Len(aClientes)
	If (nPos := aScan(aAntes,{|X| X[1] == aClientes[i][1]})) == 0
		aAdd(aAntes,{aClientes[i][1],aClientes[i][2],cToD(""), 0})
	EndIf
Next

aRet := aAntes
aSort(aRet,,, { |x, y| x[3] > y[3]  }) //Organizar por soma de total

Return aRet

/*/{Protheus.doc} GetProduto
	Função responsavel busca dos produtos

@param cVendedor, character, Codigo do Vendedor
@param cMes, character, Mes
@param cAno, character, Ano 
@param cCombo, character, Opção do Combo 

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function GetProduto(cVendedor,cMes,cAno,cCombo)
Local aRet       := {}
Local aDates     := MonthInter(Val(cMes), Val(cAno))

If AllTrim(Upper(cCombo)) == "VALOR"
	If !Empty(cVendedor)
		XSELECT #(F2_FILIAL), #(F2_DOC) , #(F2_SERIE) ;
			FROM (TAB SF2 ;
					WHERE F2_FILIAL == ?xFilial("SF2")? ;
						.And. DtoS(F2_EMISSAO) >= ?dDataIni? ;
						.And. DtoS(F2_EMISSAO) <= ?dDataFim? ;
						.And. F2_VEND1 == ?cVendedor? ;
						.And. F2_STATUS <> '2' ;
						.And. F2_BASEDUP > 0 ;
					ORDER 5 ;
					) ;
			PARAMS {{"dDataIni", DtoS(aDates[1])} ;
				, 	{"dDataFim", DtoS(aDates[2])} ;
				, 	{"cVendedor", cVendedor}} ;
			PROC (AddItemVl(aRet, aLine))
	Else
		XSELECT #(F2_FILIAL), #(F2_DOC) , #(F2_SERIE) ;
			FROM (TAB SF2 ;
					WHERE F2_FILIAL == ?xFilial("SF2")? ;
						.And. DtoS(F2_EMISSAO) >= ?dDataIni? ;
						.And. DtoS(F2_EMISSAO) <= ?dDataFim? ;
						.And. F2_STATUS <> '2' ;
						.And. F2_BASEDUP > 0 ;
					ORDER 5 ;			
				) ;
			PARAMS {{"dDataIni", DtoS(aDates[1])} ;
				, 	{"dDataFim", DtoS(aDates[2])}} ;
			PROC (AddItemVl(aRet, aLine))
	EndIf	
Else
	If !Empty(cVendedor)
		XSELECT #(F2_FILIAL), #(F2_DOC) , #(F2_SERIE) ;
			FROM (TAB SF2 ;
					WHERE F2_FILIAL == ?xFilial("SF2")? ;
						.And. DtoS(F2_EMISSAO) >= ?dDataIni? ;
						.And. DtoS(F2_EMISSAO) <= ?dDataFim? ;
						.And. F2_VEND1 == ?cVendedor? ;
						.And. F2_STATUS <> '2' ;
						.And. F2_BASEDUP > 0 ;
					ORDER 5 ;
					) ;
			PARAMS {{"dDataIni", DtoS(aDates[1])} ;
				, 	{"dDataFim", DtoS(aDates[2])} ;
				, 	{"cVendedor", cVendedor}} ;
			PROC (AddItemQtd(aRet, aLine))
	Else
		XSELECT #(F2_FILIAL), #(F2_DOC) , #(F2_SERIE) ;
			FROM (TAB SF2 ;
					WHERE F2_FILIAL == ?xFilial("SF2")? ;
						.And. DtoS(F2_EMISSAO) >= ?dDataIni? ;
						.And. DtoS(F2_EMISSAO) <= ?dDataFim? ;
						.And. F2_STATUS <> '2' ;
						.And. F2_BASEDUP > 0 ;
					ORDER 5 ;			
				) ;
			PARAMS {{"dDataIni", DtoS(aDates[1])} ;
				, 	{"dDataFim", DtoS(aDates[2])}} ;
			PROC (AddItemQtd(aRet, aLine))
	EndIf
EndIf
aSort(aRet,,, { |x, y| x[3] > y[3]  }) //Organizar por soma de total

Return aRet

/*/{Protheus.doc} GetFat
	Função responsavel busca da relação do faturamento mensal
	
@param cVendedor, character, Codigo do Vendedor
@param cMes, character, Mes
@param cAno, character, Ano 
@param cMes01, character, Mes 01
@param cAno01, character, Ano 01 
@param cCombo, character, Opção do Combo 

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function GetFat(cVendedor,cMes,cAno,cMes01,cAno01,cCombo)
Local aRet       := {}
Local aDates     := MonthInter(Val(cMes), Val(cAno))
Local aDates01   := MonthInter(Val(cMes01), Val(cAno01))
Local aFat01     := {}
Local i
Local nValor     := 0
Local nPos       := 0

If AllTrim(Upper(cCombo))=="CLIENTES"
	If !Empty(cVendedor)
		// MES 01
		XSELECT #(F2_PESSOA), #(F2_VALBRUT), #(F2_DOC), #(F2_SERIE);
			FROM (TAB SF2 ;
					WHERE F2_FILIAL == ?xFilial("SF2")? ;
						.And. DtoS(F2_EMISSAO) >= ?dDataIni? ;
						.And. DtoS(F2_EMISSAO) <= ?dDataFim? ;
						.And. F2_VEND1 == ?cVendedor? ;
						.And. F2_STATUS <> '2' ;
						.And. F2_BASEDUP > 0 ;
					ORDER 5 ;
				) ;
			PARAMS {{"dDataIni", DtoS(aDates[1])} ;
				, 	{"dDataFim", DtoS(aDates[2])} ;
				, 	{"cVendedor", cVendedor}} ;
			PROC (AddCli(aRet, aLine))
		// MES 02
		XSELECT #(F2_PESSOA), #(F2_VALBRUT), #(F2_DOC), #(F2_SERIE);
			FROM (TAB SF2 ;
					WHERE F2_FILIAL == ?xFilial("SF2")? ;
						.And. DtoS(F2_EMISSAO) >= ?dDataIni? ;
						.And. DtoS(F2_EMISSAO) <= ?dDataFim? ;
						.And. F2_VEND1 == ?cVendedor?;
						.And. F2_STATUS <> '2' ;
						.And. F2_BASEDUP > 0 ;
					ORDER 5 ;
				) ;
			PARAMS {{"dDataIni", DtoS(aDates01[1])} ;
				, 	{"dDataFim", DtoS(aDates01[2])} ;
				, 	{"cVendedor", cVendedor}} ;
			PROC (AddCli(aFat01, aLine))
	Else
		// Mes 01
		XSELECT #(F2_PESSOA), #(F2_VALBRUT), #(F2_DOC), #(F2_SERIE);
			FROM (TAB SF2 ;
					WHERE F2_FILIAL == ?xFilial("SF2")? ;
						.And. DtoS(F2_EMISSAO) >= ?dDataIni? ;
						.And. DtoS(F2_EMISSAO) <= ?dDataFim? ;
						.And. F2_STATUS <> '2' ;
						.And. F2_BASEDUP > 0 ;
					ORDER 5 ;
				) ;
			PARAMS {{"dDataIni", DtoS(aDates[1])} ;
				, 	{"dDataFim", DtoS(aDates[2])}} ;
			PROC (AddCli(aRet, aLine))
		// Mes 02
		XSELECT #(F2_PESSOA), #(F2_VALBRUT), #(F2_DOC), #(F2_SERIE);
			FROM (TAB SF2 ;
					WHERE F2_FILIAL == ?xFilial("SF2")? ;
						.And. DtoS(F2_EMISSAO) >= ?dDataIni? ;
						.And. DtoS(F2_EMISSAO) <= ?dDataFim? ;
						.And. F2_STATUS <> '2' ;
						.And. F2_BASEDUP > 0 ;
					ORDER 5 ;
				) ;
			PARAMS {{"dDataIni", DtoS(aDates01[1])} ;
				, 	{"dDataFim", DtoS(aDates01[2])}} ;
			PROC (AddCli(aFat01, aLine))
	EndIf
Else
	If !Empty(cVendedor)
		// Mes 01
		XSELECT #(F2_FILIAL), #(F2_DOC) , #(F2_SERIE) ;
			FROM (TAB SF2 ;
					WHERE F2_FILIAL == ?xFilial("SF2")? ;
						.And. DtoS(F2_EMISSAO) >= ?dDataIni? ;
						.And. DtoS(F2_EMISSAO) <= ?dDataFim? ;
						.And. F2_VEND1 == ?cVendedor?;
						.And. F2_STATUS <> '2' ;
						.And. F2_BASEDUP > 0 ;
					ORDER 5 ;
					) ;
			PARAMS {{"dDataIni", DtoS(aDates[1])} ;
				, 	{"dDataFim", DtoS(aDates[2])} ;
				, 	{"cVendedor", cVendedor}} ;
			PROC (AddItemVl(aRet, aLine))
		// Mes 02
		XSELECT #(F2_FILIAL), #(F2_DOC) , #(F2_SERIE) ;
			FROM (TAB SF2 ;
					WHERE F2_FILIAL == ?xFilial("SF2")? ;
						.And. DtoS(F2_EMISSAO) >= ?dDataIni? ;
						.And. DtoS(F2_EMISSAO) <= ?dDataFim? ;
						.And. F2_VEND1 == ?cVendedor? ;
						.And. F2_STATUS <> '2' ;
						.And. F2_BASEDUP > 0 ;
					ORDER 5 ;
					) ;
			PARAMS {{"dDataIni", DtoS(aDates01[1])} ;
				, 	{"dDataFim", DtoS(aDates01[2])} ;
				, 	{"cVendedor", cVendedor}} ;
			PROC (AddItemVl(aFat01, aLine))
	Else
		// Mes 01
		XSELECT #(F2_FILIAL), #(F2_DOC) , #(F2_SERIE) ;
			FROM (TAB SF2 ;
					WHERE F2_FILIAL == ?xFilial("SF2")? ;
						.And. DtoS(F2_EMISSAO) >= ?dDataIni? ;
						.And. DtoS(F2_EMISSAO) <= ?dDataFim? ;
						.And. F2_STATUS <> '2' ;
						.And. F2_BASEDUP > 0 ;
					ORDER 5 ;			
				) ;
			PARAMS {{"dDataIni", DtoS(aDates[1])} ;
				, 	{"dDataFim", DtoS(aDates[2])}} ;
			PROC (AddItemVl(aRet, aLine))
		// Mes 02
		XSELECT #(F2_FILIAL), #(F2_DOC) , #(F2_SERIE) ;
			FROM (TAB SF2 ;
					WHERE F2_FILIAL == ?xFilial("SF2")? ;
						.And. DtoS(F2_EMISSAO) >= ?dDataIni? ;
						.And. DtoS(F2_EMISSAO) <= ?dDataFim? ;
						.And. F2_STATUS <> '2' ;
						.And. F2_BASEDUP > 0 ;
					ORDER 5 ;			
				) ;
			PARAMS {{"dDataIni", DtoS(aDates01[1])} ;
				, 	{"dDataFim", DtoS(aDates01[2])}} ;
			PROC (AddItemVl(aFat01, aLine))
	EndIf	
EndIf

For i := 1 To Len(aRet) 
	nValor := 0
	If (nPos := aScan(aFat01,{|X| X[1] == aRet[i][1]})) > 0
		nValor := aFat01[nPos][3]
		aDel(aFat01,nPos)
		aSize(aFat01,Len(aFat01)-1)
	EndIf
	aAdd(aRet[i],nValor)
Next
	
For i := 1 To Len(aFat01)
	aAdd(aRet,{aFat01[i][1],aFat01[i][2],0,aFat01[i][3]})
Next
	
aSort(aRet,,, { |x, y| x[1] < y[1]  }) 
	
Return aRet

/*/{Protheus.doc} AddCli
	Função responsavel pelo armazenar as informações dos clientes que mais compram
	
@param aRet, array, Vetor responsavel por armazenar as informações
@param aLine, array, Vetor no qual esta posicionado o registro

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function AddCli(aRet, aLine)
Local nRet
Local nVlDev     := 0

If Len(aLine) > 2
	nVlDev := SmGetDev(aLine[1], aLine[3], aLine[4])[1]
EndIf

If (nRet := aScan(aRet, {|aLin| aLin[1] == aLine[1] })) > 0
	aRet[nRet, 3] += aLine[2] - nVlDev
Else
	aAdd(aRet, {aLine[1], Posicione("SA1",1,aLine[1],"A1_NOME"), aLine[2] - nVlDev })
EndIf

Return

/*/{Protheus.doc} AddNCli
	Função responsavel pelo armazenar as informações dos clientes que menos compram
	
@param aRet, array, Vetor responsavel por armazenar as informações
@param aLine, array, Vetor no qual esta posicionado o registro

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function AddNCli(aRet, aLine)
Local nRet

If (nRet := aScan(aRet, {|aLin| aLin[1] == aLine[1] })) == 0
	aAdd(aRet, {aLine[1], Posicione("SA1",1,aLine[1],"A1_NOME"), aLine[2], aLine[5] })
Else
	If aRet[nRet][3] <= aLine[2]
		aRet[nRet][3] := aLine[2]
		aRet[nRet][4] := aLine[5]
	EndIf
EndIf

Return

/*/{Protheus.doc} AddItemVl
	Função responsavel pelo armazenar os valores dos produtos

@param aRet, array, Vetor responsavel por armazenar as informações
@param aLine, array, Vetor no qual esta posicionado o registro

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function AddItemVl(aRet, aLine)
Local nRet
Local nVlDev     := 0

DbSelectArea("SD2")
SD2->(dbSetOrder(1))
SD2->(dbSeek(aLine[1]+aLine[2]+aLine[3]))
While SD2->(!Eof()) .And. SD2->(D2_FILIAL+D2_DOC+D2_SERIE) == aLine[1]+aLine[2]+aLine[3]
	
	nVlDev := SmGetDev(SD2->D2_PESSOA,SD2->D2_DOC,SD2->D2_SERIE, SD2->D2_ITEM)[1]

	If (nRet := aScan(aRet, {|aLin| aLin[1] == SD2->D2_CODPROD })) == 0
		aAdd(aRet, {SD2->D2_CODPROD, Posicione("SB1",1,SD2->D2_CODPROD,"B1_DESCRI"), SD2->D2_VALBRUT - nVlDev })
	Else
		aRet[nRet][3] += SD2->D2_VALBRUT - nVlDev
	EndIf
	SD2->(DbSkip())
EndDo

Return

/*/{Protheus.doc} AddItemQtd
	Função responsavel pelo armazenar as quantidades dos produtos

@param aRet, array, Vetor responsavel por armazenar as informações
@param aLine, array, Vetor no qual esta posicionado o registro

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function AddItemQtd(aRet, aLine)
Local nRet
Local nQtDev := 0

DbSelectArea("SD2")
SD2->(dbSetOrder(1))
SD2->(dbSeek(aLine[1]+aLine[2]+aLine[3]))
While SD2->(!Eof()) .And. SD2->(D2_FILIAL+D2_DOC+D2_SERIE) == aLine[1]+aLine[2]+aLine[3]
	
	nQtDev := SmGetDev(SD2->D2_PESSOA,SD2->D2_DOC,SD2->D2_SERIE, SD2->D2_ITEM,,SD2->D2_CODPROD)[3]
	
	If (nRet := aScan(aRet, {|aLin| aLin[1] == SD2->D2_CODPROD })) == 0
		aAdd(aRet, {SD2->D2_CODPROD, Posicione("SB1",1,SD2->D2_CODPROD,"B1_DESCRI"), SD2->D2_QUANT - nQtDev})
	Else
		aRet[nRet][3] += SD2->D2_QUANT - nQtDev
	EndIf
	SD2->(DbSkip())
EndDo

Return

/*/{Protheus.doc} M4M400Graf
	Função responsavel pelo criação dos graficos no faturamento mensal

@param oGestao, object, Objeto da classe SMPanelUtil
@param cMes01, character, Mes 01
@param cAno01, character, Ano 01
@param cMes02, character, Mes 02
@param cAno02, character, Ano 02
@param cCombo, character, Opção do Combo

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Function M4M400Graf(oGestao,oPnlGraf1,oPnlGraf2,oPnlFat,oPnlMenu,cMes01,cAno01,cMes02,cAno02,cCombo)
Local nRecno     := 0
Local nTotal01   := 0
Local nTotal02   := 0
Local cNome      := ""
Local cTit       := ""
Local oGrafic1
Local oGrafic2
Local nRowGraf
Local nColGraf
Local nWidthGraf
Local nHeightGraf

If ValType(oGestao) == "O"
	oGestao:Erase("GRAFIC1")
	oGestao:Erase("GRAFIC2")
	nRecno := SZC->(Recno())
	SZC->(DbGoTop())
	While SZC->(!Eof())
		nTotal01 += SZC->ZC_VALBRT1
		nTotal02 += SZC->ZC_VALBRT2
		SZC->(DbSkip())
	EndDo
	SZC->(DbGoTo(nRecno))
	If AllTrim(Upper(cCombo)) == "CLIENTES"
		cNome := "Cliente: " + AllTrim(Posicione("SA1",1,SZC->ZC_PESSOA,"A1_NOME"))
	Else
		cNome := "Produto: " + AllTrim(Posicione("SB1",1,SZC->ZC_CODPROD,"B1_DESCRI"))
	EndIf 
	cTit := "Mes 01: " + AllTrim(cMes01) + "/" + AllTrim(cAno01) + " X Mes 02: " + AllTrim(cMes02) + "/" + AllTrim(cAno02)
	If !SmIsHtml()
		If nTotal01 > 0 .Or. nTotal02 > 0  
			oGrafic1 := oGestao:AddGrafic("GRAFIC1",oPnlGraf1, {{{GRP_BAR,AllTrim(cMes01) + "/" + AllTrim(cAno01)}, {{round(SZC->ZC_VALBRT1, 2) , '1' , CLR_HBLUE}}},{{GRP_BAR,AllTrim(cMes02) + "/" + AllTrim(cAno02)}, {{round(SZC->ZC_VALBRT2, 2) , '' , CLR_HRED}}}},,,0,0,,,cTit,cNome)
			oGrafic1:Show()
		Else
			oGrafic1 := oGestao:AddGrafic("GRAFIC1",oPnlGraf1, {{{GRP_BAR,AllTrim(cMes01) + "/" + AllTrim(cAno01)}, {{0 , '' , CLR_HBLUE}}},{{GRP_BAR,AllTrim(cMes02) + "/" + AllTrim(cAno02)}, {{0 , '' , CLR_HRED}}}},,,0,0,,,cTit,cNome)
			oGrafic1:Show()
		EndIf
		oGrafic2 := oGestao:AddGrafic("GRAFIC2",oPnlGraf2, {{{GRP_BAR,AllTrim(cMes01) + "/" + AllTrim(cAno01)}, {{round(nTotal01, 2) , '' , CLR_HBLUE}}},{{GRP_BAR,AllTrim(cMes02) + "/" + AllTrim(cAno02)}, {{round(nTotal02, 2) , '' , CLR_HRED}}}},,,0,0,,,"Total Geral")
		oGrafic2:Show()
	Else
		nRowGraf := oPnlGraf2:nBottom*0.83
		nColGraf := oPnlMenu:nRight*0.5
		nWidthGraf := oPnlGraf1:nWidth*0.5
		nHeightGraf := oPnlGraf1:nHeight*0.60
		If nTotal01 > 0 .Or. nTotal02 > 0  
			oGrafic1 := oGestao:AddGrafic("GRAFIC1",, {{{GRP_BAR,AllTrim(cMes01) + "/" + AllTrim(cAno01),TamSX3("ZC_VALBRT2")[2]}, {{round(SZC->ZC_VALBRT1, 2) , '' , CLR_HBLUE}}},{{GRP_BAR,AllTrim(cMes02) + "/" + AllTrim(cAno02)}, {{round(SZC->ZC_VALBRT2, 2) , '' , CLR_HRED}}}},,, nRowGraf, nColGraf, nWidthGraf, nHeightGraf,cTit,cNome)
			oGrafic1:Show()
		Else
			oGrafic1 := oGestao:AddGrafic("GRAFIC1",, {{{GRP_BAR,AllTrim(cMes01) + "/" + AllTrim(cAno01),TamSX3("ZC_VALBRT2")[2]}, {{0 , '' , CLR_HBLUE}}},{{GRP_BAR,AllTrim(cMes02) + "/" + AllTrim(cAno02)}, {{0 , '' , CLR_HRED}}}},,, nRowGraf, nColGraf, nWidthGraf, nHeightGraf,cTit,cNome)
			oGrafic1:Show()
		EndIf
		oGrafic2 := oGestao:AddGrafic("GRAFIC2",,  {{{GRP_BAR,AllTrim(cMes01) + "/" + AllTrim(cAno01),TamSX3("ZC_VALBRT2")[2]}, {{round(nTotal01, 2) , '' , CLR_HBLUE}}},{{GRP_BAR,AllTrim(cMes02) + "/" + AllTrim(cAno02)}, {{round(nTotal02, 2) , '' , CLR_HRED}}}},,, nRowGraf, nColGraf+nWidthGraf, nWidthGraf, nHeightGraf,"Total Geral")
		oGrafic2:Show()
	EndIf
EndIf

Return .T.

/*/{Protheus.doc} ConsPedido
	Função responsavel pelo Menu da opção do Consulta Pedido de Veda

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function ConsPedido()
Local lLoadAll   := SmAllMenu()
Local oUser
Local lLibOrc    := .F.
Local aPswret
Local aRet       := {}

If !lLoadAll
	oUser      := SmUserUtil():New(.T.)
	aPswret    := PswRet()//[2]
	//Se está com novo patch de lib
	If FindFunction("FWPoliceLoad")
		aPswret    := aPswret[2]
	EndIf
	lLibOrc    := oUser:lAdmin .Or. (Substr(aPswret[5],5,1) == "S")
EndIf

ADD OPTION aRet TITLE "Pesquisar"    ACTION 'AxPesqui'        OPERATION 1  ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE "Visualizar"   ACTION 'VIEWDEF.SM4M010' OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE "Alterar"      ACTION 'M4M010Alt'       OPERATION 4  ACCESS 0 //"Alterar"
If lLoadAll .Or. lLibOrc
	ADD OPTION aRet TITLE "Liberar Orc." ACTION 'M4010LiOrc'      OPERATION 10 ACCESS 0 //"Liberar Orc."
EndIf

Return aRet

/*/{Protheus.doc} FieldsCpo
	Função responsavel por tratar a apresentação dos campos no Browse

@param cRotina, character, Id da rotina

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function FieldsCpo(cRotina)
Local aRet       := {}
Default cRotina    := ""

Do Case
	Case AllTrim(Upper(cRotina)) == "FATURAMENTO01"
		aAdd(aRet,{TitleSX3("ZC_PESSOA"),{||SZC->ZC_PESSOA},TypeSX3("ZC_PESSOA"),PictSX3("ZC_PESSOA"),1,TamSX3("ZC_PESSOA")[1],TamSX3("ZC_PESSOA")[2],.F.})
		aAdd(aRet,{TitleSX3("ZC_NOME"),{||Posicione("SA1",1,SZC->ZC_PESSOA,"A1_NOME")},TypeSX3("ZC_NOME"),PictSX3("ZC_NOME"),1,TamSX3("ZC_NOME")[1],TamSX3("ZC_NOME")[2],.F.})
		aAdd(aRet,{STR0024 /*"Mes 01"*/,{||SZC->ZC_VALBRT1},TypeSX3("ZC_VALBRT1"),PictSX3("ZC_VALBRT1"),1,TamSX3("ZC_VALBRT1")[1],TamSX3("ZC_VALBRT1")[2],.F.})
		aAdd(aRet,{STR0025 /*"Mes 02"*/,{||SZC->ZC_VALBRT2},TypeSX3("ZC_VALBRT2"),PictSX3("ZC_VALBRT2"),1,TamSX3("ZC_VALBRT2")[1],TamSX3("ZC_VALBRT2")[2],.F.})
	Case AllTrim(Upper(cRotina)) == "FATURAMENTO02"
		aAdd(aRet,{TitleSX3("ZC_CODPROD"),{||SZC->ZC_CODPROD},TypeSX3("ZC_CODPROD"),PictSX3("ZC_CODPROD"),1,TamSX3("ZC_CODPROD")[1],TamSX3("ZC_CODPROD")[2],.F.})
		aAdd(aRet,{TitleSX3("ZC_DESCRI"),{||Posicione("SB1",1,SZC->ZC_CODPROD,"B1_DESCRI")},TypeSX3("ZC_DESCRI"),PictSX3("ZC_DESCRI"),1,TamSX3("ZC_DESCRI")[1],TamSX3("ZC_DESCRI")[2],.F.})
		aAdd(aRet,{STR0024 /*"Mes 01"*/,{||SZC->ZC_VALBRT1},TypeSX3("ZC_VALBRT1"),PictSX3("ZC_VALBRT1"),1,TamSX3("ZC_VALBRT1")[1],TamSX3("ZC_VALBRT1")[2],.F.})
		aAdd(aRet,{STR0025 /*"Mes 02"*/,{||SZC->ZC_VALBRT2},TypeSX3("ZC_VALBRT2"),PictSX3("ZC_VALBRT2"),1,TamSX3("ZC_VALBRT2")[1],TamSX3("ZC_VALBRT2")[2],.F.})
	Case AllTrim(Upper(cRotina)) == "CLIENTE01"
		aAdd(aRet,{TitleSX3("ZC_PESSOA"),{||SZC->ZC_PESSOA},TypeSX3("ZC_PESSOA"),PictSX3("ZC_PESSOA"),1,TamSX3("ZC_PESSOA")[1],TamSX3("ZC_PESSOA")[2],.F.})
		aAdd(aRet,{TitleSX3("ZC_NOME"),{||Posicione("SA1",1,SZC->ZC_PESSOA,"A1_NOME")},TypeSX3("ZC_NOME"),PictSX3("ZC_NOME"),1,TamSX3("ZC_NOME")[1],TamSX3("ZC_NOME")[2],.F.})
		aAdd(aRet,{TitleSX3("ZC_VALBRT1"),{||SZC->ZC_VALBRT1},TypeSX3("ZC_VALBRT1"),PictSX3("ZC_VALBRT1"),1,TamSX3("ZC_VALBRT1")[1],TamSX3("ZC_VALBRT1")[2],.F.})
	Case AllTrim(Upper(cRotina)) == "CLIENTE02"
		aAdd(aRet,{TitleSX3("ZC_PESSOA"),{||SZC->ZC_PESSOA},TypeSX3("ZC_PESSOA"),PictSX3("ZC_PESSOA"),1,TamSX3("ZC_PESSOA")[1],TamSX3("ZC_PESSOA")[2],.F.})
		aAdd(aRet,{TitleSX3("ZC_NOME"),{||Posicione("SA1",1,SZC->ZC_PESSOA,"A1_NOME")},TypeSX3("ZC_NOME"),PictSX3("ZC_NOME"),1,TamSX3("ZC_NOME")[1],TamSX3("ZC_NOME")[2],.F.})
		aAdd(aRet,{"Dt. ult. compra",{||SZC->ZC_EMISSAO},TypeSX3("ZC_EMISSAO"),PictSX3("ZC_EMISSAO"),1,TamSX3("ZC_EMISSAO")[1],TamSX3("ZC_EMISSAO")[2],.F.})
		aAdd(aRet,{"Valor ult. compra",{||SZC->ZC_VALBRT1},TypeSX3("ZC_VALBRT1"),PictSX3("ZC_VALBRT1"),1,TamSX3("ZC_VALBRT1")[1],TamSX3("ZC_VALBRT1")[2],.F.})
	Case AllTrim(Upper(cRotina)) == "PRODUTO01"
		aAdd(aRet,{TitleSX3("ZC_CODPROD"),{||SZC->ZC_CODPROD},TypeSX3("ZC_CODPROD"),PictSX3("ZC_CODPROD"),1,TamSX3("ZC_CODPROD")[1],TamSX3("ZC_CODPROD")[2],.F.})
		aAdd(aRet,{TitleSX3("ZC_DESCRI"),{||Posicione("SB1",1,SZC->ZC_CODPROD,"B1_DESCRI")},TypeSX3("ZC_DESCRI"),PictSX3("ZC_DESCRI"),1,TamSX3("ZC_DESCRI")[1],TamSX3("ZC_DESCRI")[2],.F.})
		aAdd(aRet,{TitleSX3("ZC_VALBRT1"),{||SZC->ZC_VALBRT1},TypeSX3("ZC_VALBRT1"),PictSX3("ZC_VALBRT1"),1,TamSX3("ZC_VALBRT1")[1],TamSX3("ZC_VALBRT1")[2],.F.})
	Case AllTrim(Upper(cRotina)) == "PRODUTO02"
		aAdd(aRet,{TitleSX3("ZC_CODPROD"),{||SZC->ZC_CODPROD},TypeSX3("ZC_CODPROD"),PictSX3("ZC_CODPROD"),1,TamSX3("ZC_CODPROD")[1],TamSX3("ZC_CODPROD")[2],.F.})
		aAdd(aRet,{TitleSX3("ZC_DESCRI"),{||Posicione("SB1",1,SZC->ZC_CODPROD,"B1_DESCRI")},TypeSX3("ZC_DESCRI"),PictSX3("ZC_DESCRI"),1,TamSX3("ZC_DESCRI")[1],TamSX3("ZC_DESCRI")[2],.F.})
		aAdd(aRet,{TitleSX3("ZC_QUANT"),{||SZC->ZC_QUANT},TypeSX3("ZC_QUANT"),PictSX3("ZC_QUANT"),1,TamSX3("ZC_QUANT")[1],TamSX3("ZC_QUANT")[2],.F.})
EndCase
Return aRet

/*/{Protheus.doc} M4M400PVen
	Função responsavel para realizar a troca do Panel do Pedido de Venda

@param cRotina, character, Id da rotina

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Function M4M400PVen()
Local cFilter := ""
Local aArea
cM4M400Pes := SA1->A1_PESSOA
If ValType(oFWMBrwPed) == "O"
	oFWMBrwPed:oData:cFilterNative  := "( C5_PESSOA == '"+cM4M400Pes+"' )"
	oFWMBrwPed:oData:cFilterDefault := "C5_PESSOA == '"+cM4M400Pes+"'"
EndIf

If SA1->(!Eof())
	cFilter := "C5_PESSOA == ?SA1->A1_PESSOA?"
	cFilter := UnquotTran(cFilter)
	ApplyFilter(cFilter, "SC5", 3, 1)
	If Type("oFWMBrwPed") == "O"
		If SC5->( EOF() )
			aArea := GetArea()
			DbSelectArea("SC5")
			DbClearFilter()
			DbCloseArea()
			DbSelectArea("SC5")
			DbGoTop()
			dbSetFilter(&("{ || "+cFilter+"}"), cFilter)
			DbSetOrder(3)
			DbGoTop()
			RestArea(aArea)
			oFWMBrwPed:cORIGINALFILTER := cFilter
			oFWMBrwPed:cFILTERDEFAULT := cFilter
		EndIf
		oFWMBrwPed:Refresh(.T.)
	Else
		oFWMBrwPed  := oSmGestao:AddFWMBrowse("PEDIDO"         ,"CLI_PEDIDO1",STR0018 /*"Orçamentos\Pedido de Venda"*/,"SC5","SM4M010","2",.T.,.T.,,M4M010Lege())
		oFWMBrwPed:Activate()
	EndIf
	oPanelCli:Hide()
	oPanelPed:Show()
EndIf

Return

/*/{Protheus.doc} M4M400Clie
	Função responsavel para realizar a troca do Panel do Cliente

@param cRotina, character, Id da rotina

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/

Function M4M400Clie()

oPanelPed:Hide()
ApplyFilter(UnquotTran(FiltCli()), "SA1", 12, 1)
oFWMBrwCli:Refresh()
oPanelCli:Show()

Return

/*/{Protheus.doc} FiltPedi
	Função responsavel por filtrar a tabela de pedido de venda

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function FiltPedi()
Local cFilter := ""

If !Empty(cM4m400Vnd)
	cFilter += "C5_VEND1 == ?cM4m400Vnd?"
EndIf

Return cFilter

/*/{Protheus.doc} FiltCli
	Função responsavel por filtrar a tabela de pessoa

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function FiltCli()
Local cFilPes := "A1_CLIENTE == 'S'"

If !Empty(cM4m400Vnd)
	cFilPes += " .And. A1_VENDE1 == ?cM4m400Vnd?"
EndIf

cFilPes := UnquotTran(cFilPes)

Return cFilPes
//-----------------------------------------------------------------------------------------//
/*/{Protheus.doc} PosSa1Ven
Função criada para geração de coluna de vendedor no Gestão de Vendas
@author Wenderson Monteiro
@since 07/01/2015
@version 1.0
/*/
//-----------------------------------------------------------------------------------------//
Function PosSa1Ven()
Local cPosSA1Ven := ""
Local cFilterSA1 := SA1->(DbFilter())
Local aArea      := GetArea()
Local aAreaSA1   := SA1->( GetArea() )


If !Empty(cFilterSA1)
	SA1->(DbClearFilter())
EndIf

cPosSA1Ven := POSICIONE("SA1",1,POSICIONE("SA1",1,SZC->ZC_PESSOA, "A1_VENDE1"),"A1_NOME")

If !Empty(cFilterSA1)
	SA1->(DbSetFilter({|| &cFilterSA1 }, cFilterSA1))
	SA1->(DbGoTop())
EndIf

RestArea( aAreaSA1 )
RestArea( aArea )
 
Return (cPosSA1Ven)