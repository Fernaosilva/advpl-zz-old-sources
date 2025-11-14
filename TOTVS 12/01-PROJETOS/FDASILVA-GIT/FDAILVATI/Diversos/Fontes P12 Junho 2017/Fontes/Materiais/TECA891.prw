#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TECA891.CH"

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Realiza apontamento dos materiais 

@author Serviços
@since 22/06/2015
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function ModelDef()
Local oStruTFL 	:= 	FWFormStruct( 1, 'TFL' )
Local oStruTGU 	:= 	FWFormStruct( 1, 'TGU' )
Local bCommit	:= {|oModel|At891Commit(oModel)}
Local oModel 	:= MPFormModel():New( 'TECA891',/*bPreValidacao*/,/*bPosVld*/,bCommit,/*bCancel*/)

oStruTFL:AddField( STR0001 ,STR0001 ,'TFL_DESLOC', 'C', 60, 0,/*bValid*/,/*bWhen*/, /*aValues*/, .F., ,/*lKey*/, /*lNoUpd*/, .F./*lVirtual*/,/*cValid*/) //Descrição
oStruTFL:AddField( STR0002 ,STR0002 ,'TFL_SALDO' , 'N', 16, 2,,/*bWhen*/, /*aValues*/, .F., ,/*lKey*/, /*lNoUpd*/, .F./*lVirtual*/,/*cValid*/)			  //Status

oModel:AddFields( 'MODEL_TFL' , /*cOwner*/ , oStruTFL )

oModel:AddGrid ( 'MODEL_TGU' , 'MODEL_TFL' , oStruTGU, {|oModel,nLine,cAction| FDelReg(oModel,nLine,cAction)} )
oModel:GetModel( 'MODEL_TGU' ):SetUniqueLine( { 'TGU_COD'} )

oModel:SetRelation( 'MODEL_TGU', { { 'TGU_FILIAL', 'xFilial( "TGU" )' }, { 'TGU_CODTFL', 'TFL_CODIGO' } }, TGU->( IndexKey( 1 ) ) )

//Aplica o filtro no model
oModel:GetModel( 'MODEL_TGU' ):SetLoadFilter( { { 'TGU_APURAC', "' '" } } )

oModel:SetActivate( {|oModel| InitDados( oModel ) } )

Return ( oModel )

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Realiza apontamento dos materiais 

@author Serviços
@since 22/06/2015
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function ViewDef()

Local oModel 	:= 	FWLoadModel ( 'TECA891' )
Local oView 	:= 	FWFormView():New()

Local oStruTFL  :=  Nil
Local oStruTGU 	:= 	Nil

cCmpsFil   :=  '|TFL_LOCAL|'
oStruTFL 	:= 	FWFormStruct( 2, 'TFL', {|cCampo| ( AllTrim( cCampo )+"|" $ cCmpsFil ) } )

cCmpsFil   :=  '|TGU_DATA|TGU_COD|TGU_PROD|TGU_DESCPR|TGU_QUANT|TGU_VALOR|TGU_TOTAL|'
oStruTGU 	:= 	FWFormStruct( 2, 'TGU', {|cCampo| ( AllTrim( cCampo )+"|" $ cCmpsFil ) } )

oStruTFL:SetProperty('TFL_LOCAL', MVC_VIEW_CANCHANGE, .F.)

oView:SetModel( oModel )            
                                        
oStruTFL:AddField( 'TFL_DESLOC', ; // cIdField
       			 '04', ; // cOrdem
                   STR0001, ; // cTitulo - Descrição
                   STR0001, ; // cDescric  - Descrição
                   {}, ; // aHelp
                   'C', ; // cType
                   '', ; // cPicture
       			  Nil, ; // nPictVar
                    Nil, ; // Consulta F3
                    .F., ; // lCanChange
                    '', ; // cFolder
                    Nil, ; // cGroup
                    Nil, ; // aComboValues
                    Nil, ; // nMaxLenCombo
                    '', ; // cIniBrow
                    .T., ; // lVirtual
                    '' ) // cPictVar
                    
oStruTFL:AddField( 'TFL_CONTRT', ; // cIdField
       				'05',; // cOrdem
                    STR0003,; // cTitulo - Contrato
                    STR0003 , ; // cDescric - Contrato
                    {}, ; // aHelp
                   	'C', ; // cType
                   	'', ; // cPicture
       				Nil, ; // nPictVar
                    Nil, ; // Consulta F3
                    .F., ; // lCanChange
                    '', ; // cFolder
                    Nil, ; // cGroup
                    Nil, ; // aComboValues
                    Nil, ; // nMaxLenCombo
                    Nil, ; // cIniBrow
                    .T., ; // lVirtual
                    Nil ) // cPictVar     
                    
oStruTFL:AddField( 'TFL_CONREV', ; // cIdField
       				'06', ; // cOrdem
                    STR0004 , ; // cTitulo - Revisão
                    STR0004 , ; // cDescric - Revisão
                    {}, ; // aHelp
                   	'C', ; // cType
                   	'', ; // cPicture
       				Nil, ; // nPictVar
                    Nil, ; // Consulta F3
                    .F., ; // lCanChange
                    '', ; // cFolder
                    Nil, ; // cGroup
                    Nil, ; // aComboValues
                    Nil, ; // nMaxLenCombo
                    Nil, ; // cIniBrow
                    .T., ; // lVirtual
                    Nil ) // cPictVar    
                    
oStruTFL:AddField( 'TFL_SALDO', ; // cIdField
       				'07', ; // cOrdem
                    STR0002 , ; // cTitulo - Saldo
                    STR0002 , ; // cDescric - Saldo
                    {}, ; // aHelp
                   	'N', ; // cType
                   	'@E 999,999,999.99', ; // cPicture
       				Nil, ; // nPictVar
                    Nil, ; // Consulta F3
                    .F., ; // lCanChange
                    '', ; // cFolder
                    Nil, ; // cGroup
                    Nil, ; // aComboValues
                    Nil, ; // nMaxLenCombo
                    Nil, ; // cIniBrow
                    .T., ; // lVirtual
                    Nil ) // cPictVar     


//Exibindo os titulos da tela
oView:AddField( 'VIEW_TFL', oStruTFL, 'MODEL_TFL' )
oView:EnableTitleView( 'VIEW_TFL', STR0005 ) //Local de Atendimento"

oView:AddGrid ( 'VIEW_TGU', oStruTGU, 'MODEL_TGU' )
oView:EnableTitleView( 'VIEW_TGU', STR0006 ) //Apontamento por Valor

oView:AddOtherObject( 'PANEL_BUTTONS',{ |oPanel| FChBtkMon( oPanel ) } )		//Botoes de Manipulacao das informacoes

//Definindo os espaços de tela
oView:CreateHorizontalBox( 'FIELDSTFL', 20 )
oView:CreateHorizontalBox( 'GRIDTGU', 70 )
oView:CreateHorizontalBox( 'HISTORIC', 10 )

oView:SetOwnerView( 'VIEW_TFL', 'FIELDSTFL' )
oView:SetOwnerView( 'VIEW_TGU', 'GRIDTGU' )
oView:SetOwnerView( 'PANEL_BUTTONS', 'HISTORIC' )

Return ( oView ) 

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} InitDados
Realiza a inicialização dos valores na carga da tela

@Param
oModel - Model Corrente 

@author Serviços
@since 22/06/2015
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------	
Static Function InitDados( oModel )

Local cDesLoc   := ''
Local cQuery    := ''
Local cSelect   := ''
Local cFrom     := '' 
Local cWhere    := '' 
Local cAliasQry := ''
Local cDesPrd   := ''

Local nSaldo    := 0
Local nX        := 0

//Grava a descrição do Local de Atendimento para exibição no cabeçalho
cDesLoc	:= Alltrim( Posicione( "ABS", 1, xFilial("ABS") + FWFLDGET("TFL_LOCAL"), "ABS_DESCRI") )
oModel:LoadValue("MODEL_TFL", "TFL_DESLOC", cDesLoc)

dbSelectArea("TGU")
TGU->( dbGoTop() )
while TGU->( !Eof() ) 
	
	if TGU->TGU_CODTFL == TFL->TFL_CODIGO
		nSaldo += ( TGU->TGU_QUANT * TGU->TGU_VALOR )
	endif 
	TGU->( dbSkip() )
enddo

//Busca o valor de materiais de todos os itens de recursos humanos utilizados no local de trabalho
cSelect := "%SUM( TFF_VLRMAT ) TFF_VLRMAT%"
cFrom   := "%"+RetSqlName("TFF")+"%" 
cWhere  := "%TFF_LOCAL = '" + TFL->TFL_LOCAL + "'" 
cWhere  += " AND " + RetSqlName("TFF") + ".D_E_L_E_T_ = ''%"

cAliasQry := GetNextAlias() 
BeginSql Alias cAliasQry     
    SELECT							
	    %Exp:cSelect%
    FROM              	
        %Exp:cFrom%
	WHERE
		%EXP:cWhere% 
EndSql

nSaldo := (cAliasQry)->TFF_VLRMAT - nSaldo
(cAliasQry)->( dbCloseArea() )

//Atualiza o campo de Saldo do cabeçalho
oModel:LoadValue("MODEL_TFL", "TFL_SALDO", nSaldo )

Return ( Nil )

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} F891VldGrid
Atualiza o valor do Saldo 

@Param
cCmp - Campo que será validado

@author Serviços
@since 22/06/2015
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Function F891VldGrid( cCmp )

Local nX      := 0
Local cCmp    := cCmp
Local lRet    := .T.
 
Local nTotAtu := 0
Local nSaldo  := 0

Local nPosAtu := 0

oView 		:= 	FWViewActive()	//Recuperando a view ativa da interface
oModel 		:= 	FWModelActive()	//Recuperando a view ativa da interface

nSaldo := oModel:GetValue( 'MODEL_TGU' , 'TGU_TOTAL' ) //Valor Anterior

if 'TGU_QUANT' $ cCmp
	nTotAtu := M->TGU_QUANT * ( oModel:GetValue( 'MODEL_TGU' , 'TGU_VALOR' ) )

elseif 'TGU_VALOR' $ cCmp
	nTotAtu := ( oModel:GetValue( 'MODEL_TGU' , 'TGU_QUANT' ) ) * M->TGU_VALOR

else
	Return ( .T. )	
	
endif 

if nTotAtu <> nSaldo
	nSaldo :=  nTotAtu - nSaldo	
else
	nSaldo := 0
endif

nSaldo := oModel:GetValue( 'MODEL_TFL' , 'TFL_SALDO' ) - nSaldo 

if nSaldo >= 0
	//Atualiza o campo de Saldo do cabeçalho
	oModel:LoadValue("MODEL_TFL", "TFL_SALDO", nSaldo)
	
else
	Help( ' ', 1, 'TECA891', , STR0007 , 1, 0 ) //Limite de saldo excedido
	lRet := .F.
	
endif
 
Return ( lRet )

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FVld891Dt
Verifica se a data informada esta no período de vigência 

@author Serviços
@since 22/06/2015
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Function FVld891Dt()

Local lRet := .T.

if ( M->TGU_DATA > TFL->TFL_DTFIM ) .Or. ( M->TGU_DATA < TFL->TFL_DTINI )
	Help( ' ', 1, 'TECA891', , STR0008, 1, 0 ) //Data fora do período de vigência do local
	lRet := .F.
endif

Return ( lRet )                                                                                                                     

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FHist891
Monta tela de Histórico de apontamento de materiais 

@author Serviços
@since 22/06/2015
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function FHist891()

Local cAliasPro	:= "AT891QRY"
Local cRotina  := 'TECA891'
Local cTitulo  := STR0009 //Histórico
Local cQuery   := ''

Local aSize	 	:= FWGetDialogSize( oMainWnd ) 	// Array com tamanho da janela.
Local aFields  := {}

Local oPanel   := Nil
Local oFWLayer := Nil
Local oBrowse  := Nil

oBrowse := FWFormBrowse():New()

aColumns := At891Cols()
cQuery   := At891Query()

DEFINE DIALOG oDlg TITLE STR0009 FROM aSize[1] + 100,aSize[2] + 100 TO aSize[3] - 100, aSize[4] - 100 PIXEL //Histórico
	
// Cria um Form Browse
oBrowse := FWFormBrowse():New()

// Atrela o browse ao Dialog form nao abre sozinho
oBrowse:SetOwner(oDlg)

// Indica que vai utilizar query
oBrowse:SetAlias(cAliasPro)
oBrowse:SetDataQuery(.T.)
oBrowse:SetQuery(cQuery)


oBrowse:SetColumns(aColumns)						 
oBrowse:DisableDetails()

oBrowse:AddButton( STR0010 , { || oDlg:End() },,,, .F., 2 ) //Sair	

oBrowse:SetDescription(STR0009)	//Histórico

oBrowse:Activate()

ACTIVATE DIALOG oDlg CENTERED

Return ( .T. )

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At891Cols
Monta as colunas de exibição da GRID 

@author Serviços
@since 22/06/2015
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At891Cols()

Local nI		:= 0 
Local aArea		:= GetArea()
Local aColumns	:= {}

Local aCampos 	:= { "TGU_DATA", "TGU_PROD", "B1_DESC", "TGU_QUANT", "TGU_VALOR", "TGU_TOTAL", "TGU_APURAC" }
							
DbSelectArea("SX3")
SX3->(DbSetOrder(2))

For nI:=1 To Len(aCampos)

	if aCampos[nI] == 'TGU_TOTAL'

		cCampo := aCampos[nI]
		
		AAdd(aColumns,FWBrwColumn():New())
		nLinha := Len(aColumns)
	   	aColumns[nLinha]:SetType("N")
	   	aColumns[nLinha]:SetTitle(STR0011) //Total
		aColumns[nLinha]:SetSize(14)
		aColumns[nLinha]:SetDecimal(2)
		aColumns[nLinha]:SetPicture("@E 999,999,999.99" )
		aColumns[nLinha]:SetData(&("{||" + cCampo + "}"))		
				
	else
		If SX3->(dbSeek(aCampos[nI]))
		
			cCampo := AllTrim(SX3->X3_CAMPO)
			
			AAdd(aColumns,FWBrwColumn():New())
			nLinha := Len(aColumns)
		   	aColumns[nLinha]:SetType(SX3->X3_TIPO)
		   	aColumns[nLinha]:SetTitle(X3Titulo())
			aColumns[nLinha]:SetSize(SX3->X3_TAMANHO)
			aColumns[nLinha]:SetDecimal(SX3->X3_DECIMAL)
			aColumns[nLinha]:SetPicture(SX3->X3_PICTURE)
			
			If SX3->X3_TIPO == "D"
				aColumns[nLinha]:SetData(&("{|| sTod(" + cCampo + ")}"))		
			Else
				aColumns[nLinha]:SetData(&("{||" + cCampo + "}"))	
			EndIf		
			
		EndIf
	endif
	
Next nI

SX3->(dbCloseArea())

RestArea(aArea)

Return(aColumns)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At891Query
Monta a Query de Exibição na GRID 

@author Serviços
@since 22/06/2015
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At891Query()

cQuery := " SELECT TGU_DATA, TGU_PROD, B1_DESC, TGU_QUANT, TGU_VALOR, ( TGU_QUANT * TGU_VALOR ) TGU_TOTAL, TGU_APURAC "
 
cQuery += " FROM " + RetSqlName("TGU")

cQuery += " INNER JOIN " + RetSqlName("SB1")
cQuery += " ON B1_FILIAL = '" + xFilial("SB1") + "' AND"
cQuery += " TGU_PROD = B1_COD "
  
cQuery += " WHERE TGU_APURAC <> ''"
cQuery += " AND TGU_CODTFL = '" + TFL->TFL_CODIGO + "'"
cQuery += " AND "+RetSqlName("TGU")+".D_E_L_E_T_ = ''"
cQuery += " AND "+RetSqlName("SB1")+".D_E_L_E_T_ = ''"

cQuery += " ORDER BY TGU_DATA"

Return ( cQuery )

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FA891Atu
Atualiza a View depois dos valores alterados na tela 

@author Serviços
@since 22/06/2015
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function FA891Atu()

oView 		:= 	FWViewActive()	
oview:Refresh( 'VIEW_TGU' )

Return ( Nil )

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FChBtkMon
Cria o botão de histórico na tela 

@Param
oPanel - Painel onde serão criados os objetos

@author Serviços
@since 22/06/2015
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function FChBtkMon( oPanel  )

Local nLinIni := 17     //Define a Linha Inicial dentro do Panel oPanel   
Local nColIni := 710    //Define a Coluna Inicial dentro do Panel oPanel       
Local oView :=	FWViewActive()	//Recuperando o View ativo da interface  

TButton():New( nLinIni, nColIni, STR0009 , oPanel, { || FHist891() },60,25,,,.F.,.T.,.F.,,.F.,,,.F. )   //Histórico
 
Return ( Nil )  

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FDelReg
Realiza o Delete / Undelete da GRID 


@author Serviços
@since 22/06/2015
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function FDelReg(oMdlApt, nLine, cAction)
Local lRet		:= .T.
Local oModel 	:= FWModelActive()	//Recuperando a view ativa da interface

if cAction == 'DELETE'	
	If (Empty(oMdlApt:GetValue("TGU_DATA")) .AND. Empty(oMdlApt:GetValue("TGU_PROD")) .AND. Empty(oMdlApt:GetValue("TGU_QUANT")) .AND. Empty(oMdlApt:GetValue("TGU_VALOR")))
		
		TGU->(RoolBackSx8())
	
	Else
		nSaldo := oModel:GetValue( 'MODEL_TFL' , 'TFL_SALDO' ) + oModel:GetValue( 'MODEL_TGU' , 'TGU_TOTAL' )
	
		oModel:LoadValue("MODEL_TFL", "TFL_SALDO", nSaldo )
	EndIf
	
elseif cAction == 'UNDELETE'
	nSaldo := oModel:GetValue( 'MODEL_TFL' , 'TFL_SALDO' ) - oModel:GetValue( 'MODEL_TGU' , 'TGU_TOTAL' )
	If nSaldo >= 0
		oModel:LoadValue("MODEL_TFL", "TFL_SALDO", nSaldo )
	Else
		Help( ' ', 1, 'TECA891', , STR0007 , 1, 0 ) //Limite de saldo excedido
		lRet := .F.
	EndIf
		
endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} At891Commit()
Commit do Modelo de Dados

@sample		At891Commit(oModel)

@param		ExpO - Modelo de Dados
	
@return		ExpL - Retorna Verdadeiro, caso a Inclusão dos campos foram feitos com sucesso

@author		Serviços
@since		02/02/2017
@version	12  
/*/
//------------------------------------------------------------------
Static Function At891Commit(oModel)
Local lRet 		:= .T.
Local bAfter	:= {|oModel,cID,cAlias| At891After(oModel,cID,cAlias)}

FWModelActive( oModel )
lRet := FWFormCommit( oModel,/*bBefore*/,bAfter,NIL)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} At891After()
Função para Realizar a Inclusão do Custo

@sample		At891After(oModel,cID,cAlias)

@param		ExpO - Modelo de Dados
			ExpC - ID do Modelo
			ExpC - Alias da Tabela
	
@return		ExpL - Retorna Verdadeiro, caso a Inclusão dos campos foram feitos com sucesso

@author		Serviços
@since		02/02/2017
@version	12  
/*/
//------------------------------------------------------------------
Static Function At891After(oModel,cID,cAlias)
Local lRet 		:= .T.
Local cCodTWZ	:= ""
Local aAlter	:= {}
Local oMdlFull	:= Nil

If ( cId == "MODEL_TGU" .AND. cAlias == "TGU" )
	oMdlFull := FwModelActive()
	Do Case
		Case oModel:IsDeleted()
			If !Empty(oModel:GetValue("TGU_CODTWZ"))
				At995ExcC(oMdlFull:GetModel("MODEL_TFL"):GetValue("TFL_CODPAI"),oModel:GetValue("TGU_CODTWZ"))
			EndIf	
		Case oModel:IsInserted()
			cCodTWZ := At995Custo(oMdlFull:GetModel("MODEL_TFL"):GetValue("TFL_CODPAI"),;
						NIL,oMdlFull:GetModel("MODEL_TFL"):GetValue("TFL_CODIGO"),;
						oModel:GetValue("TGU_PROD"),"5",oModel:GetValue("TGU_TOTAL"),"TECA891")
			If !Empty(cCodTWZ)
				RecLock("TGU", .F.)
					TGU->TGU_CODTWZ := cCodTWZ
				TWZ->(MsUnlock())
			EndIf		
		Case oModel:IsUpdated()
			At995ExcC(oMdlFull:GetModel("MODEL_TFL"):GetValue("TFL_CODPAI"),oModel:GetValue("TGU_CODTWZ"))
			cCodTWZ := At995Custo(oMdlFull:GetModel("MODEL_TFL"):GetValue("TFL_CODPAI"),;
						NIL,oMdlFull:GetModel("MODEL_TFL"):GetValue("TFL_CODIGO"),;
						oModel:GetValue("TGU_PROD"),"5",oModel:GetValue("TGU_TOTAL"),"TECA891")
			If !Empty(cCodTWZ)
				RecLock("TGU", .F.)
					TGU->TGU_CODTWZ := cCodTWZ
				TWZ->(MsUnlock())
			EndIf				
	End Case
EndIf

Return lRet