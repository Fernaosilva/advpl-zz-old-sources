#INCLUDE "JURA059.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA059
Índice

@author Juliana Iwayama Velho
@since 06/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA059()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0001 ) //"ìndice
oBrowse:SetAlias( "NW5" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NW5" )
JurSetBSize( oBrowse )
oBrowse:Activate()

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Juliana Iwayama Velho
@since 06/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0002, "PesqBrw"        , 0, 1, 0, .T. } )  //"Pesquisar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA059", 0, 2, 0, NIL } ) //"Visualizar"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA059", 0, 3, 0, NIL } ) //"Incluir"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA059", 0, 4, 0, NIL } ) //"Alterar"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA059", 0, 5, 0, NIL } ) //"Excluir"
aAdd( aRotina, { STR0007, "VIEWDEF.JURA059", 0, 8, 0, NIL } ) //"Imprimir"    
aAdd( aRotina, { STR0010, "JA059CONFG"     , 0, 3, 0, NIL } ) // "Config. Inicial"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Índice

@author Juliana Iwayama Velho
@since 06/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA059" )
Local oStruct := FWFormStruct( 2, "NW5" )

JurSetAgrp( "NW5",, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA059", oStruct, "NW5MASTER"  )
oView:CreateHorizontalBox( "NW5MASTER" , 100 )
oView:SetOwnerView( "JURA059", "NW5MASTER" )

oView:SetDescription( STR0001 )
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Índice

@author Juliana Iwayama Velho
@since 06/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel  := NIL
Local oStruct := FWFormStruct( 1, "NW5" )
//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA059", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NW5MASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) 

oModel:GetModel( "NW5MASTER" ):SetDescription( STR0009 )

JurSetRules( oModel, "NW5MASTER",, "NW5" )

Return oModel      

//-------------------------------------------------------------------
/*/{Protheus.doc} JA059CONFG
Realiza a carga inicial da configuração de índices

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 05/03/10
@version 1.0

/*/
//------------------------------------------------------------------- 
Function JA059CONFG()
Local lRet     := .T.
Local oModel   := ModelDef()
Local aArea    := GetArea()
//Local aAreaNW5 := NW5->( GetArea() )
Local aDados   := {} 
Local aErro    := {}
Local nI       := 0

/*NW5->(dbGoTop())
If !(NW5->(DBSEEK(XFILIAL('NW5'))))*/
cTabela := RetSqlName("NW5")
cAlias := "TMP"
USE (cTabela) ALIAS (cAlias) EXCLUSIVE NEW VIA "TOPCONN"

If NetErr()
   //MsgStop("Nao foi possivel abrir "+cTabela+" em modo EXCLUSIVO.")   
Else
   ZAP
   USE
//   MsgStop("Registros da tabela "+cTabela+" eliminados com sucesso.")
Endif
	
	aDados := {}
	/*aAdd( aDados, { '01', 'TJ'        , '2', '2' } )
	aAdd( aDados, { '02', 'IGPM'      , '2', '2' } )	
	aAdd( aDados, { '03', 'TR'        , '2', '2' } )	
	aAdd( aDados, { '04', 'UFIR'      , '2', '2' } )	
	aAdd( aDados, { '05', 'SELIC'     , '2', '1' } )
	aAdd( aDados, { '06', 'TST'       , '2', '2' } )	
	aAdd( aDados, { '07', 'UFESP'     , '2', '2' } )	
	aAdd( aDados, { '08', 'IPCA'      , '2', '2' } )    
	aAdd( aDados, { '09', 'IPCA-E'    , '2', '1' } )    	
	aAdd( aDados, { '10', 'INPC'      , '2', '2' } )    		
	aAdd( aDados, { '11', 'JF-CondGer', '2', '2' } )    		
	aAdd( aDados, { '12', 'JF-CGSelic', '2', '1' } ) 
	aAdd( aDados, { '13', 'JF-IndTrib', '2', '2' } ) 
	aAdd( aDados, { '14', 'JF-ITSelic', '2', '1' } ) 
	aAdd( aDados, { '15', 'JF-Previde', '2', '2' } ) 
	aAdd( aDados, { '16', 'JF-Desapro', '2', '2' } )
	aAdd( aDados, { '17', 'Selic-Fed' , '2', '2' } )  				      
	aAdd( aDados, { '18', 'INPC-IBGE' , '2', '1' } )
	aAdd( aDados, { '19', 'IGPM-Acum' , '2', '1' } )
	aAdd( aDados, { '20', 'IndebSelic', '2', '2' } )
	aAdd( aDados, { '21', 'CondGSelic', '2', '2' } )
	aAdd( aDados, { '22', 'UFIR-RJ'   , '2', '2' } )
	aAdd( aDados, { '23', 'IPCA-Acum' , '2', '1' } )*/
  
	aAdd( aDados, { '01', 'TJ' 		, '2', '2' } )
	aAdd( aDados, { '02', 'IGPM'		, '2', '2' } )
	aAdd( aDados, { '03', 'TR' 		, '2', '2' } )
	aAdd( aDados, { '04', 'UFIR' 		, '2', '2' } )
	aAdd( aDados, { '05', 'SELIC' 		, '2', '1' } )
	aAdd( aDados, { '06', 'TRT02' 		, '2', '2' } )
	aAdd( aDados, { '07', 'UFESP' 		, '2', '2' } )
	aAdd( aDados, { '08', 'IPCA' 		, '2', '2' } )
	aAdd( aDados, { '09', 'IPCA-E' 	, '2', '2' } )
	aAdd( aDados, { '10', 'INPC' 		, '2', '2' } )
	aAdd( aDados, { '11', 'JF-CondGer' , '2', '2' } )
	aAdd( aDados, { '12', 'JF-CGSelic' , '2', '1' } )
	aAdd( aDados, { '13', 'JF-IndTrib' , '2', '2' } )
	aAdd( aDados, { '14', 'JF-ITSelic' , '2', '1' } )
	aAdd( aDados, { '15', 'JF-Desapro' , '2', '2' } )
	aAdd( aDados, { '16', 'JF-CondGer' , '2', '2' } )
	aAdd( aDados, { '17', 'Selic-Fed'  , '2', '2' } )
	aAdd( aDados, { '18', 'INPC-IBGE'  , '2', '1' } )
	aAdd( aDados, { '19', 'IGPM-Acum'  , '2', '1' } )
	aAdd( aDados, { '20', 'IndebSelic' , '2', '2' } )
	aAdd( aDados, { '21', 'CondGSelic' , '2', '2' } )
	aAdd( aDados, { '22', 'UFIR-RJ'    , '2', '2' } )
	aAdd( aDados, { '23', 'IPCA-Acum'  , '2', '2' } )
	aAdd( aDados, { '25', 'SelicAutSP' , '2', '2' } )


	oModel:SetOperation( 3 )
	oModel:Activate()		
	
	For nI := 1 To Len( aDados )
				
		If !oModel:SetValue("NW5MASTER",'NW5_COD',aDados[nI][1]) .Or. !oModel:SetValue("NW5MASTER",'NW5_DESC',aDados[nI][2]) .Or.;
			!oModel:SetValue("NW5MASTER",'NW5_TIPO',aDados[nI][3]) .Or. !oModel:SetValue("NW5MASTER",'NW5_ATUTAB',aDados[nI][4])
			lRet := .F.
			JurMsgErro( STR0012 )
			Exit
		EndIf
		
		If	lRet
			If ( lRet := oModel:VldData() )
				oModel:CommitData()				
				If __lSX8
					ConfirmSX8()
				EndIf
			Else
				aErro := oModel:GetErrorMessage()
				JurMsgErro(aErro[6])				
			EndIf
		EndIf
			
	Next

	oModel:DeActivate()
	

//RestArea(aAreaNW5)
RestArea(aArea)

Return lRet
                
