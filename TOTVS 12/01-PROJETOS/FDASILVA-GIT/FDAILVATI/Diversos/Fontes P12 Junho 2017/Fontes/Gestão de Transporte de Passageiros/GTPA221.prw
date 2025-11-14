#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'GTPA221.CH'
#INCLUDE "TBICONN.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} GTPA221()
Prestação de Contas Cobrador

@sample GTPA221()

@return oBrowse  Retorna o Cadastro de Prestação de help
Contas Manual

@author Thiago Henrique dos Santos - Consultir
@since 01/07/2014
@version P12                                                                                                              
/*/
//-------------------------------------------------------------------
Function GTPA221()

Local oBrowse

Private aRotina 	:= MenuDef()
Private cSecAtu   := ''  // Necessário para controlar o Andamento da Viagem
Private cLoteB 
Private dDataB 

oBrowse := FWMBrowse():New()

oBrowse:SetAlias('GIB')
oBrowse:SetDescription(STR0001)	// "Prestação de Contas Cobrador"
oBrowse:AddLegend( "GIB_BIlOK == 0  "  , "RED", STR0017)//#"Lote não Digitado"
oBrowse:AddLegend( "GIB_BIlOK > 0  .AND. GIB_BILOK < GIB_BILTOT"  , "YELLOW", STR0018)//#"Lote em Digitação"
oBrowse:AddLegend( "GIB_BIlOK > 0  .AND. GIB_BILOK == GIB_BILTOT .AND. GIB_OK <> '1' "  , "BLUE", STR0019 )//#"Lote Digitado"
oBrowse:AddLegend( "GIB_OK == '1' "  , "GREEN", STR0020 ) //#"Lote Fechado"
oBrowse:Activate()

Return oBrowse
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definição do modelo de Dados

@sample ModelDef()

@return oModel  Retorna o Modelo de dados

@author Thiago Henrique dos Santos - Consultir
@since 01/07/2014
@version P12
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruGIB := FWFormStruct(1,'GIB')
Local oStruGIC := FWFormStruct(1,'GIC')

Local oModel := MPFormModel():New('GTPA221',,{ |oModel| PosValid(oModel)})

oModel:AddFields('GIBMASTER',/*cOwner*/,oStruGIB)

oModel:AddGrid( 'GICDETAIL', 'GIBMASTER', oStruGIC,,{ |oModelGrid| PosValLin(oModelGrid)})

oModel:SetDescription(STR0001)//"Prestação de Contas Cobrador"

oModel:GetModel( 'GICDETAIL' ):SetNoInsertLine( .T. )

oModel:SetRelation( 'GICDETAIL', {{ 'GIC_FILIAL', 'xFilial( "GIC" )'},{ 'GIC_LOTE', 'GIB_LOTE' }},GIC->( IndexKey(1) ))

oModel:SetPrimaryKey({"GIB_FILIAL","GIB_LOTE"})

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definição da interface

@sample ViewDef()

@return oView  Retorna o objeto da View

@author Thiago Henrique dos Santos - Consultir
@since 01/07/2014
@version P12
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( 'GTPA221' )//"Prestação de Contas Cobrador"
Local oView    := FWFormView():New()
Local oStruGIB := FWFormStruct(2, 'GIB', {|cCampo| ( AllTrim(cCampo) $ "GIB_LOTE+GIB_AGENCI+GIB_DESCRI+GIB_DATA+GIB_LINHA+"+;
																	"GIB_NLINHA+GIB_SENTID+GIB_HORAR+GIB_MOTCOB+GIB_TPLOTE+GIB_DTVIAG") } )

Local oStruGIC := FWFormStruct(2, 'GIC')
Local nX		 := 0 


oView:SetModel(oModel)
oView:AddField('VIEW_GIB' ,oStruGIB,'GIBMASTER')
oView:AddGrid('VIEW_GIC' ,oStruGIC,'GICDETAIL')
oView:CreateHorizontalBox('SUPERIOR', 30)
oView:CreateHorizontalBox('INFERIOR', 70)
oView:SetOwnerView('VIEW_GIB','SUPERIOR')
oView:SetOwnerView('VIEW_GIC','INFERIOR')

oStruGIB:SetProperty('*', MVC_VIEW_CANCHANGE, .F. )

// Nesta Rotina a Ordem dos Campos serão Fixas para otimizar
aOrdem := {}  
aAdd(aOrdem,{'GIC_SERIE' ,'01'})
aAdd(aOrdem,{'GIC_BILHET','02'})
aAdd(aOrdem,{'GIC_TAR'   ,'03'})
aAdd(aOrdem,{'GIC_PED'   ,'04'})
aAdd(aOrdem,{'GIC_NLOCOR','05'})
aAdd(aOrdem,{'GIC_NLOCDE','06'})
cOrdem := StrZero(Len(aOrdem)+1,2)

For nX := 1 To Len(oStruGIC:aFields)
    cCampo := oStruGIC:aFields[nX][1]
    nAchou := aScan (aOrdem,{|x| x[1]==cCampo})
    If nAchou <> 0
       oStruGIC:SetProperty( aOrdem[nAchou][1] , MVC_VIEW_ORDEM   , aOrdem[nAchou][2] )
    Else
    	oStruGIC:SetProperty( oStruGIC:aFields[nX][1] , MVC_VIEW_ORDEM   , cOrdem )
    	cOrdem := soma1(cOrdem)
    Endif   
Next nX



Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do Menu

@sample MenuDef()

@return aRotina  Retorna uma Array com as opções do menu

@author Hilton T. Brandão - Consultir
@since 31/03/2014
@version P12
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE "Legenda"  ACTION "GTPA221Leg()" 		OPERATION 1 ACCESS 0 //# Legenda
ADD OPTION aRotina TITLE STR0003    ACTION 'VIEWDEF.GTPA221' 	OPERATION 2 ACCESS 0 //# Visualizar
ADD OPTION aRotina TITLE STR0004    ACTION 'VIEWDEF.GTPA221A'	OPERATION 3 ACCESS 0 //# Abertura de Lote
ADD OPTION aRotina TITLE STR0005    ACTION 'VIEWDEF.GTPA221' 	OPERATION 4 ACCESS 0 //# Manutenção de Lote
ADD OPTION aRotina TITLE STR0006    ACTION 'GA221FECHA()' 		OPERATION 4 ACCESS 0 //# Fechamento de Lote

Return aRotina
//-------------------------------------------------------------------
/*/{Protheus.doc} PosValid(oModel)
Valida linha de Grid do modelo na manutenção de lote

@sample PosValid(oModel)

@return 	lRet 	Retorna o resultado da Validação da Linha de Grid
@param 		oModel  Recebe o Modelo de Dados
@author Thiago Henrique dos Santos - Consultir
@since 01/07/2014
@version P12
/*/
//-------------------------------------------------------------------
Static Function PosValid(oModel)

Local oModelGrid 	:= oModel:GetModel("GICDETAIL")
Local nI 			:= 0
Local nBilOK 		:= 0
Local lRet 		:= .T.

For nI := 1 To oModelGrid:Length()
	
	oModelGrid:GoLine(nI)
	
	If !Empty(oModelGrid:GetValue("GIC_HORA")) .OR. oModelGrid:GetValue("GIC_ABERTO") == "1" ;
			.OR. oModelGrid:GetValue("GIC_CANCEL") == "1"
		nBilOk += 1
	Endif
	
Next nI

RecLock("GIB",.F.)
GIB->GIB_BILOK := nBilOk
GIB->(MSUnlock())

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} PosValLin(oModelGrid)
Valida linha de gride do modelo na manutenção de lote

@sample PosValLin(oModelGrid)

@return 	lRet  		Retorna o resultado da Validação

@param 		oModelGrid  Recebe o Modelo de Dados da Grid

@author Thiago Henrique dos Santos - Consultir
@since 01/07/2014
@version P12
/*/
//-------------------------------------------------------------------
Static Function PosValLin(oModelGrid)

Local cCampo 	:= ""
Local lRet 	:= .T.

cCampo 	:= ReadVar()
If oModelGrid:GetValue("GIC_CANCEL") <> "1" .AND. oModelGrid:GetValue("GIC_ABERTO") <> "1"
	If Empty(oModelGrid:GetValue("GIC_HORA"))
		Help(,,"Help", "GTPA221", STR0021 , 1,0  )//#"O horário da linha deve ser informado"
		lRet := .F.
	Endif
ElseIf oModelGrid:GetValue("GIC_CANCEL") <> "1" .AND. oModelGrid:GetValue("GIC_ABERTO") == "1"
	If Empty(oModelGrid:GetValue("GIC_LOCORI")) .OR. Empty(oModelGrid:GetValue("GIC_LOCDES"))
		Help(,,"Help", "GTPA221", STR0022 , 1,0  )//#"As localidades de origem e destino devem ser informadas."
		lRet := .F.
	Endif	
Endif
Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} GA221Fecha()
Fechamento de Lote

@sample GA221Fecha( )

@return nil

@author Thiago Henrique dos Santos - Consultir
@since 15/04/2014
@version P12
/*/
//-------------------------------------------------------------------
Function GA221FECHA(oModel)

Local cAliasIt  := ""
Local aAreaGIC 		:= GIC->(GETAREA())

DbSelectArea("GIC")   //Bilhetes - Prestação de Contas 
GIC->(DbSetOrder(1))  //GIC_FILIAL+GIC_LOTE+GIC_ITEM+GIC_SERIE+GIC_BILHET  

cLoteB := GIB->GIB_LOTE 
dDataB := GIB->GIB_DATA 

cAliasIt  := GetNextAlias()

IF GIB->GIB_BILOK < GIB->GIB_BILTOT
	Help(,,"Help", "GTPA221", STR0023 , 1,0  )	//#"É necessário confirmar todos os bilhetes do lote para fechá-lo."
ElseIF GIB->GIB_OK == "1"
	Help(,,"Help", "GTPA221", STR0024 , 1,0  )	//#"Lote já fechado anteriormente."
Else

	//Busca e grava os valores das tarifas atual 
	While GIC->(!Eof())  .AND. GIB->GIB_LOTE == GIC->GIC_LOTE
	
		If Select(cAliasIt) <> 0
			DBSelectArea(cAliasIt)
			DBCloseArea()
		EndIf
				
		BeginSql  Alias cAliasIt
			SELECT  GI4_TAR, GI4_PED, GI4_SGFACU, GI4_LINHA, GI4_LOCORI
			FROM   %Table:GI4% GI4
			LEFT JOIN %Table:GI3% GI3 ON GI3_FILIAL     =  GI4.GI4_FILIAL
			AND GI3_LINHA  =  GI4.GI4_LINHA
			AND GI3_SEQ    =  GI4.GI4_SEQ
			AND GI3_VIGINI <= %Exp:GIC->GIC_DTVIAG%
			AND GI3_VIGFIM >= %Exp:GIC->GIC_DTVIAG%
			AND GI3.%NotDel%
			WHERE
			GI4_FILIAL  =  %xFilial:GI4% AND
			GI4_LINHA   =  %Exp:GIC->GIC_LINHA% AND
			GI4_LOCORI  =  %Exp:GIC->GIC_LOCORI% AND
			GI4_LOCDES  =  %Exp:GIC->GIC_LOCDES% AND
			GI4_SEQ     =   GI3.GI3_SEQ AND
			GI4.%NotDel%
		EndSql
				
		DbSelectArea(cAliasIt)
		(cAliasIt)->(DbGoTop())
		
		If (!(cAliasIt)->(EOF()))
			RecLock("GIC",.F.)
			GIC_TARTAB := (cAliasIt)->GI4_TAR
			GIC_PEDTAB := (cAliasIt)->GI4_PED
			GIC_SGTAB  := (cAliasIt)->GI4_SGFACU
			GIC->(MsUnlock())
		EndIf
	
		("GIC")->(dbSkip())
	End
   
	If MSGYESNO( STR0029, STR0030 ) //"Deseja Imprimir o Relatório de Fechamento" , "Prestação de Contas Cobrador"
		GTPR221(cLoteB,dDataB)
	EndIf
	
	//Fecha o lote
	RecLock("GIB",.F.)
	GIB->GIB_OK := "1"
	GIB->(MsUnlock())
	
Endif

RestArea(aAreaGIC)

Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GA221Tarifa()
Valida se a Tarifa Existe e mostra quais são os trechos que posseu aquela tarifa
@sample GA221Tarifa( )
@return nil
@author Alessandro Arnold - Consultir
@since 07/2014
@version P12
/*/
//-------------------------------------------------------------------
Function GA221Tarifa()

Local oModel 	  := FwModelActive()
Local nTarifa   := oModel:GetValue('GICDETAIL','GIC_TAR')
Local lRet      := .T.

If FunName() == 'GTPA221'
	cAliasTMP :=  MontaViagem(oModel,nTarifa)

	If  Empty((cAliasTMP)->GI4_LOCORI)
		Help(,,"Help", "GTPA221", STR0031  , 1,0  )//"Não Existe esta tarifa nesta linha"
		lRet := .F.
	Else
		MostraTarifa(oModel)
	Endif
	
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MontaViagem()
Monta as Secoes de acordo com o sentido da Viagem
@sample MontaViagem( )
@return nil
@author Alessandro Arnold - Consultir
@since 07/2014
@version P12
@obs
/*/
//-------------------------------------------------------------------
Static Function MontaViagem(oModel,nTarifa)

Local oModel 	  := FwModelActive()
Local cSentido  := oModel:GetValue('GIBMASTER','GIB_SENTID') // 1 - Ida , 2- Volta
Local cLinha    := oModel:GetValue('GIBMASTER','GIB_LINHA')
Local dDtViag   := oModel:GetValue('GIBMASTER','GIB_DTVIAG')
Local cUltSec   := Space(4)
Local oModelGrd := oModel:GetModel( 'GICDETAIL' )
Local aSaveLine := FWSaveRows()
Local nLin      := 0

//Busca a Ultima Seção Digitada
For nLin := 1 To oModelGrd:Length()
    oModelGrd:GoLine(nLin)
    If !Empty(oModelGrd:GetValue('GIC_SECORI'))
       cUltSec :=oModelGrd:GetValue('GIC_SECORI')
    Endif
Next    

FWRestRows( aSaveLine )

cWhere   := "%"
cOrder   := "%"
If cSentido == '1'
	cWhere += " AND GI4.GI4_SECORI < GI4.GI4_SECDES "
	cWhere += " AND GI4.GI4_SECORI >= '"  + cUltSec + "'"
	cWhere += " AND GI4.GI4_TAR = " + Str(nTarifa)
	cWhere += " ORDER BY GI4_SECORI,GI4_SECDES"
Else
	cWhere += ' AND GI4.GI4_SECORI > GI4.GI4_SECDES '
	cWhere += " AND GI4.GI4_SECORI <= '"  + cUltSec + "'"
	cWhere += ' AND GI4.GI4_TAR = ' + Str(nTarifa)
	cWhere += ' ORDER BY GI4_SECDES,GI4_SECORI DESC'
Endif

cWhere   += "%"
cOrder   += "%"

//-----------------------
//Execucao da query
//-----------------------
cAlsQry	:=	GetNextAlias()
BeginSql Alias cAlsQry
	SELECT
	GI1_ORI.GI1_DESCRI NORIGEM,
	GI1_DES.GI1_DESCRI NDESTINO,
	GI4_TAR,GI4_PED,GI4_SGFACU,
	GI4_SECORI,GI4_SECDES,
	GI4_LOCORI,GI4_LOCDES,GI4_SEQ
	FROM
	%Table:GI4% GI4 ,
	%Table:GI1% GI1_ORI ,
	%Table:GI1% GI1_DES,
	%Table:GI3% GI3 
	WHERE
	GI3.GI3_LINHA = GI4.GI4_LINHA
	AND GI3.GI3_SEQ    = GI4.GI4_SEQ
	AND %Exp:DTOS(dDtViag)% between GI3.GI3_VIGINI AND GI3.GI3_VIGFIM
	AND GI1_ORI.GI1_COD = GI4.GI4_LOCORI
	AND GI1_DES.GI1_COD = GI4.GI4_LOCDES
	AND GI4.GI4_SECORI < GI4.GI4_SECDES
	AND GI4.GI4_LINHA  = %Exp:cLinha%
	AND GI3.D_E_L_E_T_ <> '*'
	AND GI4.D_E_L_E_T_ <> '*'
	AND GI1_ORI.D_E_L_E_T_ <> '*'
	AND GI1_DES.D_E_L_E_T_ <> '*'
	%Exp:cWhere%
	
EndSql

DbSelectArea(cAlsQry)

Return cAlsQry 

//-------------------------------------------------------------------
/*/{Protheus.doc} MostraTarifa()
@sample MostraTarifa( )
@return nil
@author Alessandro Arnold - Consultir
@since 07/2014
@version P12
/*/
//-------------------------------------------------------------------
Static Function MostraTarifa(oModel)

Local oModel 	  := FwModelActive()
Local nLinIni := 17
Local nColIni := 0
Local nLinFim := 300
Local nColFim := 900
Local aBotoes :={}
Local aHeaBc  := aHeader
Local aCoBc   := aCols
Local nBkp    := n
Local aArea   := GetArea()
Local ncATmp  := 0

aHeader := {}
aCols   := {}

aHeader := TpHeader(cAliasTmp)
aCols   := TpCols(cAliasTmp,aHeader)
 
DbSelectArea(cAliasTmp)
DbGoTOP()

If (cAliasTmp)->(Eof())
   nOpcao := 1  
Else 
   nOpcao  := TpShow(cAliasTmp,STR0032,aHeader,aCols,,nLinIni,nColIni,nLinFim,nColFim) //'Escolha o Itinerário'
Endif

If nOpcao == 1	
	oModel:SetValue('GICDETAIL', 'GIC_LOCORI', aCols[n][8])
	oModel:SetValue('GICDETAIL', 'GIC_LOCDES', aCols[n][9])
	oModel:SetValue('GICDETAIL', 'GIC_SECORI', aCols[n][6])
	oModel:SetValue('GICDETAIL', 'GIC_SECDES', aCols[n][7])
	oModel:SetValue('GICDETAIL', 'GIC_NLOCOR', aCols[n][1])
	oModel:SetValue('GICDETAIL', 'GIC_NLOCDE', aCols[n][2])
	oModel:SetValue('GICDETAIL', 'GIC_PED'   , aCols[n][4])
	oModel:SetValue('GICDETAIL', 'GIC_SGFACU', aCols[n][5])
Endif

aHeader := aHeaBc
aCols   := aCoBc
n       := nBkp

(cAliasTmp)->(DbCloseArea())
RestArea(aArea)

Return

//+--------------------------------------------------------------------------
/*/{Protheus.doc} 
GTPA101Leg
Description
Exibe tela de Legenda
@owner lucas.brustolin
@author lucas.brustolin
@since 24/09/2014
@param Params
@return Returns
@sample Samples
@project Projects
@menu Menu
@version Version
@obs Obs
@history History
/*/
//+--------------------------------------------------------------------------
Function GTPA221Leg()

oLegenda := FwLegend():New()

oLegenda:Add( "", "BR_VERMELHO"	, STR0017 ) //#"Lote não Digitado"
oLegenda:Add( "", "BR_AMARELO"	, STR0018 ) //#"Lote em Digitação"
oLegenda:Add( "", "BR_AZUL"		, STR0019 ) //#"Lote Digitado"
oLegenda:Add( "", "BR_VERDE"	, STR0020 ) //#"Lote Fechado"

oLegenda:Activate()
oLegenda:View()
oLegenda:DeActivate()

Return(Nil)