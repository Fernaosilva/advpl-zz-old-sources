#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "fwMvcDef.ch"

/*{Protheus.doc} OGX701
TELA DE PRECIFICAÇÃO DE COMMODITIES
@author jean.schulze
@since 28/08/2017
@version undefined
@param aCabDados, array, Dados da Negociação
@param aComponent, array, Lista de Componentes
@type function
*/
function OGX701(aCabDados,aComponent,lUpdate) //cabeçalho, componentes 	
	Local aCoors 		:= FWGetDialogSize(oMainWnd)
	Local aButtons		:= {}
	Local oView         := nil
	
	Default lUpdate     := .t.
	
	Private _aCabcalh  := aCabDados
	Private _aListComp := aComponent
	Private _oFWMVCWdw
	Private _cApliCad  := .f. //aplica em todas as cadências 
	Private _lUpdate   := lUpdate //permite modificar os dados
		
	//montanto a view
	oView	:= FwLoadView("OGX701")
	oView:SetOperation(3) //insert
	
	_oFWMVCWdw := FWMVCWindow():New()
	_oFWMVCWdw:SetStyle(2)
	_oFWMVCWdw:SetUseControlBar( .t. )
	_oFWMVCWdw:SetView(oView)
	_oFWMVCWdw:SetCentered( .T. )
	_oFWMVCWdw:SetPos(aCoors[1],aCoors[2] )
	_oFWMVCWdw:SetTitle(alltrim(POSICIONE("SB1", 1, FwxFilial("SB1") + _aCabcalh[1], "B1_DESC" )) +  iif(_aCabcalh[3] > 0, " - " + alltrim(str(_aCabcalh[3])) + " " + _aCabcalh[8], "" )) 
	_oFWMVCWdw:SetSize(630, 1000)

	aButtons  := {{.f.,nil},{.f.,nil},{.f.,nil},{.f.,nil},{.f.,nil},{.f.,nil}, {.T.,nil},{_lUpdate,nil},{.f.,nil},{.f.,nil},{.f.,nil},;
              	 {.f.,nil},{.f.,nil},{.f.,nil}}
	
	_oFWMVCWdw:Activate(,,abuttons)        
	  	  
	//destruindo o objeto  
	oView:DeActivate()
	FreeObj(oView)		
	_oFWMVCWdw:DeActivate()
	FreeObj(_oFWMVCWdw)	
	
return({_aListComp, _cApliCad}) //informar se vai aplicar a todos as cadências

/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param:     Nil
@return:    aRotina - Array com os itens do menu
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contrato de Venda
*/
Static Function MenuDef()
	Local aRotina := {}
	
Return( aRotina )

/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param:     Nil
@return:    oModel - Modelo de dados
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA700 - Negociações
*/
Static Function ModelDef()
	Local oStruN7C  := FWFormStruct( 1, "N7C", { |x| !ALLTRIM(x) $ 	'N7C_CODNGC, N7C_VERSAO , N7C_CODCAD'} )
	Local oStruImp  := FWFormStruct( 1, "N7C", { |x|  ALLTRIM(x) $ 	'N7C_CODCOM, N7C_DESCRI , N7C_ALIQOT, N7C_APLICA, N7C_VLRUN1, N7C_VLRUN2'} )
	Local oStruct   := FWFormModelStruct():New()
	Local oModel    := MPFormModel():New( 'OGX701' , /*{| oModel | PreModelo( oModel ) }*/, /*{| oModel | PosModelo( oModel ) }*/, {| oModel | GrvModelo( oModel ) } )
	
	oModel:SetDescription( "PRECIFICAÇÃO" ) //"Precificação de Comodities"
		
	oStruct:AddField("Produto"   , "Produto"   , "XPRODUTO", "C", TamSX3("N79_CODPRO")[1], , , , , , , ,, ,)
	oStruct:AddField("Safra"     , "Safra"     , "XSAFRA"  , "C", TamSX3("N79_CODSAF")[1], , , , , , , ,, ,)
	oStruct:AddField("Quantidade", "Quantidade", "XQTDNGC" , "N", TamSX3("N79_QTDNGC")[1],TamSX3("N79_QTDNGC")[2], , , , , , , ,, ,)
	oStruct:AddField("UM Preço"  , "UM Preço"  , "XUMPRC" , "C", TamSX3("N7C_UMPROD")[1], , , , , , , ,, ,)
	oStruct:AddField("UM Produto", "UM Produto", "XUMPROD" , "C", TamSX3("N7C_UMPRC")[1], , , , , , , ,, ,)
	oStruct:AddField("Data Início Entrega", "Data Início Entrega", "XDTINI" , "D", 8, , , , , , , ,, ,)
	oStruct:AddField("Data Fim Entrega", "Data Fim Entrega", "XDTFIM" , "D", 8, , , , , , , ,, ,)
	oStruct:AddField("Tipo Preço", "Tipo Preço", "XTIPFIX" , "C", 1, , , , , , , ,, ,)
	oStruct:AddField("Quantidade Fixada", "Quantidade Fixada", "XQTDFIX" , "N", TamSX3("N79_QTDNGC")[1],TamSX3("N79_QTDNGC")[2], , , , , , , ,, ,)
	oStruct:AddField("Tipo Negócio", "Tipo Negócio", "XTIPNGC" , "C", 1, , , , , , , ,, ,)
	
	/*Parâmetro*/
	oStruct:AddField("Aplicar a todas as cadencias" , "Aplicar a todas as cadencias" , "XALLCAD", "L", 1, , , , , , , ,, ,)
	oStruct:AddField("Listar todos os componentes"  , "Listar todos os componentes"  , "XALLCOMP", "L" ,1, , , , , , , ,, ,)
					
	oStruN7C:AddTrigger( "N7C_VLRCOM", "N7C_VLRUN1", { || .T. }, { | oField | OGX700GVLR( oField , "N7C_VLRUN1") } )
	oStruN7C:AddTrigger( "N7C_TXCOTA", "N7C_VLRUN1", { || .T. }, { | oField | OGX700GVLR( oField , "N7C_VLRUN1") } )
	oStruN7C:AddTrigger( "N7C_QTAFIX", "N7C_VLTOTC", { || .T. }, { | oField | OGX700GVLR( oField , "N7C_VLTOTC") } )
				
	oStruN7C:AddField("TP" , "Legenda", 'N7C_STSLEG', 'BT' , 1 , 0, , ;
  					   NIL , NIL, NIL, NIL, NIL, .F., .F.) // Adiciona a Estrutura da Grid o Botão de Legenda
	
	//coloca o valid de dados na grid de impostos
	oStruImp:SetProperty( "N7C_APLICA" , MODEL_FIELD_VALID, {| oField | OGX701IMPT( oField, 'N7C_APLICA' ) } )
		
	oModel:AddFields( "XXXUNICO", /*cOwner*/, oStruct, , /*bPost*/, /*bLoad */  )
	oModel:GetModel( "XXXUNICO" ):SetDescription( "Dados do Negócio" ) //"Dados do Negócio"
	
	oModel:AddGrid( "N7CUNICO", "XXXUNICO", oStruN7C, , , , /*{ | oGrid | ValPosNN7( oGrid ) }*/ )
	oModel:GetModel( "N7CUNICO" ):SetDescription( "Componentes" ) //"Dados das Previsões Financeiras"
	oModel:GetModel( "N7CUNICO" ):SetOptional( .T. )
	oModel:SetPrimaryKey( {"XPRODUTO"} )
	
	//Impostos
	oModel:AddGrid( "N7CIMPOST", "XXXUNICO", oStruImp, , , , /*{ | oGrid | ValPosNN7( oGrid ) }*/ )
	oModel:GetModel( "N7CIMPOST" ):SetDescription( "Impostos" ) //"Dados das Previsões Financeiras"
	oModel:GetModel( "N7CIMPOST" ):SetOptional( .T. )
	
	oModel:SetActivate( 	{ | oMod   | ActivateMD( oMod,		oModel:GetOperation() ) } )

Return( oModel )


/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina

@param:     Nil
@return:    oView - View do modelo de dados
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos
*/
Static Function ViewDef()
	Local oStruN7C  := FWFormStruct( 2, "N7C", { |x| !ALLTRIM(x) $ 	'N7C_CODNGC,N7C_CODCAD,N7C_VERSAO,N7C_TPCALC, N7C_CODCOM,N7C_CODIDX,N7C_UMPRC,N7C_MOEDACO,N7C_PAUTA,N7C_RETIDO,N7C_REEMBO, N7C_UMPROD, N7C_TPPREC, N7C_REGRA, N7C_ORDEM, N7C_VISUAL, N7C_DEFLAT, N7C_ALTVLR, N7C_ITEMCO, N7C_MOEDCO, N7C_ALIQOT, N7C_APLICA, N7C_NUMPED'}  )
	Local oStruImp  := FWFormStruct( 2, "N7C", { |x|  ALLTRIM(x) $ 	'N7C_DESCRI, N7C_ALIQOT, N7C_APLICA, N7C_VLRUN1, N7C_VLRUN2'} )
	Local oView     := FWFormView():New()
	Local oModel    := FWLoadModel( "OGX701" )
	Local oStruct   := FWFormViewStruct():New()
	Local oStruct2  := FWFormViewStruct():New()
	Local oStruct3  := FWFormViewStruct():New()
								
	/*Parametros*/
	if _aCabcalh[11] == "1" //somente para novos negócios 
		oStruct2:AddField("XALLCAD","6","Aplicar a todas as cadências" ,"Aplicar a todas as cadências" ,,"L")
	endif
	
	oStruct2:AddField("XALLCOMP","7", "Listar todos os componentes" , "Listar todos os componentes" ,,"L",)
			
	//verifica se é negócio novo, ou fixacao
	if _aCabcalh[11] <> "2" //fixação 
		oStruN7C:RemoveField("N7C_QTDFIX")
		oStruN7C:RemoveField("N7C_VLRFIX")
	endif	
	
	//trata visualização da quantidade fixa ou a fixar - pedido SLC
	if !_lUpdate
		oStruN7C:SetProperty( "N7C_QTAFIX" , MVC_VIEW_TITULO , "Qtd. Fixada" )
		oStruN7C:SetProperty( "N7C_VLRCOM" , MVC_VIEW_TITULO , "Vlr. Fixado" )
	endif	
			
	oView:SetModel( oModel )
			
	oStruN7C:AddField( "N7C_STSLEG" ,'01' , "", "Legenda" , {} , 'BT' ,'@BMP', ;//Tipo do Calculo
	 					NIL, NIL, .T., NIL, NIL, NIL,    NIL, NIL, .T. )
	 					
	oStruN7C:SetProperty( "N7C_VLRUN1", MVC_VIEW_TITULO,  AGRMVSIMB(_aCabcalh[6]) + " / " + _aCabcalh[7]) // Altera o titulo conforme a Moeda e UM Preço
	oStruN7C:SetProperty( "N7C_VLRUN2", MVC_VIEW_TITULO,  AGRMVSIMB(_aCabcalh[6]) + " / " + _aCabcalh[8]) // Altera o titulo conforme a Moeda e UM Produto
	oStruN7C:SetProperty( "N7C_TIPORD", MVC_VIEW_COMBOBOX, OGX701CBOX()) // Altera para combo com as opções da tabela NB8 (tipo de ordem)
	
	//tratamento da grid de imposto
	oStruImp:SetProperty( "N7C_VLRUN1", MVC_VIEW_TITULO,  AGRMVSIMB(_aCabcalh[6]) + " / " + _aCabcalh[7]) // Altera o titulo conforme a Moeda e UM Preço
	oStruImp:SetProperty( "N7C_VLRUN2", MVC_VIEW_TITULO,  AGRMVSIMB(_aCabcalh[6]) + " / " + _aCabcalh[8]) // Altera o titulo conforme a Moeda e UM Produto
	oStruImp:SetProperty( "N7C_DESCRI", MVC_VIEW_TITULO, "Imposto")
						
	oView:AddField( "VIEW_NX2", oStruct2,  "XXXUNICO")
	oView:AddGrid( "VIEW_N7C" , oStruN7C,  "N7CUNICO", {|oGridModel, cIDField, xValue| OGX700TLG(oModel, oGridModel, cIDField, xValue, "OGX701")})
	oView:AddGrid( "VIEW_IMP" , oStruImp,  "N7CIMPOST")
		
	oView:SetFieldAction( "N7C_VLRCOM",  { |oView| OGX700VUPV(oView) }  ) 
	oView:SetFieldAction( "N7C_TXCOTA",  { |oView| OGX700VUPV(oView) }  ) 
		
	oView:CreateHorizontalBox( "TOP" , 18 )
	oView:CreateHorizontalBox( "BOTTOM" , 82 )
	
	oView:CreateFolder( "FOLDERS", "BOTTOM")
	oView:AddSheet( "FOLDERS", "PASTA01", OemToAnsi("Componentes") ) 
	oView:AddSheet( "FOLDERS", "PASTA02", OemToAnsi("Impostos") ) 
	
	oView:CreateHorizontalBox( "PASTA_COMP", 100, , , "FOLDERS", "PASTA01" )
	oView:CreateHorizontalBox( "PASTA_IMPS", 100, , , "FOLDERS", "PASTA02" )

	oView:SetOwnerView( "VIEW_NX2", "TOP" )
	
	oView:SetOwnerView( "VIEW_N7C", "PASTA_COMP" )
	oView:SetOwnerView( "VIEW_IMP", "PASTA_IMPS" )

	oView:EnableTitleView( "VIEW_NX2", "Parâmetros de Precificação" )
	oView:EnableTitleView( "VIEW_N7C" ) 
	oView:EnableTitleView( "VIEW_IMP" ) 
		
	//Trata Tamanho de determinados campos do Grid de Componentes
    oStruN7C:SetProperty( "N7C_TIPORD", MVC_VIEW_WIDTH,  40)
    oStruN7C:SetProperty( "N7C_DMOECO", MVC_VIEW_WIDTH,  70)
    oStruN7C:SetProperty( "N7C_TXCOTA", MVC_VIEW_WIDTH,  90)
    oStruN7C:SetProperty( "N7C_VLRIDX", MVC_VIEW_WIDTH,  90) 
    oStruN7C:SetProperty( "N7C_VLRCOM", MVC_VIEW_WIDTH, 120) 
    oStruN7C:SetProperty( "N7C_QTAFIX", MVC_VIEW_WIDTH, 120)     
	oStruN7C:SetProperty( "N7C_VLRUN1", MVC_VIEW_WIDTH, 110)     
	oStruN7C:SetProperty( "N7C_VLRUN2", MVC_VIEW_WIDTH, 110)     
	oStruN7C:SetProperty( "N7C_VLTOTC", MVC_VIEW_WIDTH, 120)
	
	//trata as opções de grid
	oView:SetViewProperty("VIEW_N7C", "ENABLENEWGRID")
    oView:SetViewProperty("VIEW_N7C", "GRIDNOORDER")
    //oView:SetViewProperty("VIEW_N7C", "GRIDFILTER")
	
	oView:SetViewProperty("VIEW_IMP", "ENABLENEWGRID")
    oView:SetViewProperty("VIEW_IMP", "GRIDNOORDER")
    
	
	//no messages
	oView:showInsertMsg(.f.)
	oView:showUpdateMsg(.f.)
		

Return( oView )

/** {Protheus.doc} ActivateMD
Função que ativaa o modelo padrao da rotina

@param:     Nil
@return:    boolean - True ou False
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos
*/
Static Function ActivateMD( oModel, nOperation )
	Local oModelN7C  := oModel:GetModel( "N7CUNICO" )
	Local oModelImp  := oModel:GetModel( "N7CIMPOST" )
	Local nI         := 0
	Local nQtdMaxCmp := 0
	Local nT         := 1
	
	If nOperation == MODEL_OPERATION_INSERT
		
		oModel:LoadValue("XXXUNICO" , "XPRODUTO", _aCabcalh[1])
		oModel:LoadValue("XXXUNICO" , "XSAFRA"  , _aCabcalh[2])
		oModel:LoadValue("XXXUNICO" , "XQTDNGC" , _aCabcalh[3])
		oModel:LoadValue("XXXUNICO" , "XDTINI"  , _aCabcalh[4])
		oModel:LoadValue("XXXUNICO" , "XDTFIM"  , _aCabcalh[5])
		oModel:LoadValue("XXXUNICO" , "XUMPRC"  , _aCabcalh[7])
		oModel:LoadValue("XXXUNICO" , "XUMPROD" , _aCabcalh[8])
		oModel:LoadValue("XXXUNICO" , "XTIPFIX" ,  _aCabcalh[9])
		oModel:LoadValue("XXXUNICO" , "XQTDFIX" ,  _aCabcalh[10])
		oModel:LoadValue("XXXUNICO" , "XTIPNGC" ,  _aCabcalh[11])
								
		//chamar function de montagem de componente
		oModelN7C:cleardata() // Limpa o Grid
		oModelN7C:InitLine()
		
		for nI:=1 to len(_aListComp) 
			
			IF nI > 1
				oModelN7C:AddLine()
			EndIF
			
			oModelN7C:GoLine( nI )
			
			//monta a quantidade para o componente
			nQtdMaxCmp := (oModel:GetValue("XXXUNICO","XQTDNGC") + oModel:GetValue("XXXUNICO","XQTDFIX") ) - _aListComp[nI][22]  //quantidade fixavel - quantidade já fixada
			
			//load values
			oModelN7C:LoadValue( "N7C_STSLEG", OGX700LEG(_aListComp[nI][14]))
			oModelN7C:LoadValue( "N7C_CODCOM", _aListComp[nI][1])
			oModelN7C:LoadValue( "N7C_TPCALC", _aListComp[nI][14])
			oModelN7C:LoadValue( "N7C_CODIDX", _aListComp[nI][3])
			oModelN7C:LoadValue( "N7C_DESCRI", _aListComp[nI][4])
			oModelN7C:LoadValue( "N7C_MOEDA" , _aCabcalh[6])
			oModelN7C:LoadValue( "N7C_TXCOTA", _aListComp[nI][6])
			oModelN7C:LoadValue( "N7C_MOEDCO", _aListComp[nI][5])
			oModelN7C:LoadValue( "N7C_DMOECO", AGRMVSIMB( _aListComp[nI][5]))
			oModelN7C:LoadValue( "N7C_UMCOM" , _aListComp[nI][7])
			oModelN7C:LoadValue( "N7C_VLRIDX", _aListComp[nI][8])
			oModelN7C:LoadValue( "N7C_VLRCOM", _aListComp[nI][9])
			oModelN7C:LoadValue( "N7C_QTAFIX", IIF(_aCabcalh[9] == "1", nQtdMaxCmp,_aListComp[nI][20]))
			oModelN7C:LoadValue( "N7C_UMPROD", oModel:GetValue("XXXUNICO","XUMPROD"))
			oModelN7C:LoadValue( "N7C_UMPRC" , oModel:GetValue("XXXUNICO","XUMPRC"))
			oModelN7C:LoadValue( "N7C_TPPREC", _aListComp[nI][17])
			oModelN7C:LoadValue( "N7C_ALTVLR", _aListComp[nI][21])
			oModelN7C:LoadValue( "N7C_QTDFIX", _aListComp[nI][22])
			oModelN7C:LoadValue( "N7C_VLRFIX", _aListComp[nI][23])
			oModelN7C:LoadValue( "N7C_TIPORD", _aListComp[nI][24])
			oModelN7C:LoadValue( "N7C_APLICA", _aListComp[nI][25])
			
			OGX700LNCP(oModel:GetModel( "N7CUNICO" ),oModel:GetValue("XXXUNICO","XUMPRC"),oModel:GetValue("XXXUNICO","XUMPROD"), iif(oModel:GetValue("XXXUNICO","XTIPNGC") == "2" /*Fixação*/ .and. oModel:GetValue("XXXUNICO","XTIPFIX") == "1" /*Preço*/,.t.,.f.)) //aplica o valor total
			
			//adiciona os campos de imposto
			if _aListComp[nI][14] == "T" //é tributo
				IF nT > 1
					oModelImp:AddLine()
				EndIF
				
				oModelImp:LoadValue( "N7C_CODCOM", oModelN7C:GetValue( "N7C_CODCOM"))
				oModelImp:LoadValue( "N7C_DESCRI", oModelN7C:GetValue( "N7C_DESCRI"))
				oModelImp:LoadValue( "N7C_VLRUN1", oModelN7C:GetValue( "N7C_VLRUN1"))
				oModelImp:LoadValue( "N7C_VLRUN2", oModelN7C:GetValue( "N7C_VLRUN2"))
				oModelImp:LoadValue( "N7C_APLICA", oModelN7C:GetValue( "N7C_APLICA"))
				//falta aliquota e se aplica ou não
				
				nT++
			endif 
			
		nExt nI
				
		//atualiza os campos totais
		OGX700CTPP(oModel)
		
		//posiciona na primeira linha - aplicação dos whens e outros
		if len(_aListComp) > 0
			oModelN7C:GoLine( 1 ) 
		endif
		
		/*Bloqueia a edição*/
		oModel:GetModel( "N7CUNICO" ):SetNoDelete( .t. )
		oModel:GetModel( "N7CUNICO" ):SetNoInsert( .t. )
		
		oModel:GetModel( "N7CIMPOST" ):SetNoDelete( .t. )
		oModel:GetModel( "N7CIMPOST" ):SetNoInsert( .t. )
		
		if !_lUpdate
			oModel:GetModel( "N7CUNICO" ):SetNoUpdate( .t. )
			oModel:GetModel( "N7CIMPOST" ):SetNoUpdate( .t. )
		endif						
								
	EndIf
		
Return( .t. )

/*{Protheus.doc} OGX701WQTD
When do campo de quantidade da fixação de componente
@author jean.schulze
@since 28/08/2017
@version undefined
@type function
*/
Function OGX701WQTD() 
	Local lret   := .t.
	Local oModel := FwModelActive()
	
	if valtype(oModel) == "O" //é um objeto
		if oModel:GetId() == "OGA700" //tela negócio
			lRet := IIF(oModel:GetValue("N79UNICO" , "N79_FIXAC") == "1", .f.,.t.) //fixação de preço
			if lRet
				lRet := IIF(oModel:GetValue("N7CUNICO" , "N7C_TPCALC") $ "P|C|M|I", .t.,.f.)	 //somente campos diferente de resultado/tributo podem ter seus valores alterados
				if lRet
					lRet := IIF(oModel:GetValue("N7AUNICO" , "N7A_USOFIX") == "LBNO", .f.,.t.) //fixação de preço
				endif				
			endif
		elseif oModel:GetId() == "OGX701" //tela precificação
			lRet := IIF(oModel:GetValue("XXXUNICO" , "XTIPFIX") == "1", .f.,.t.)
			if lRet
				lRet := IIF(oModel:GetValue("N7CUNICO" , "N7C_TPCALC") $ "P|C|M|I", .t.,.f.)	 //somente campos diferente de resultado/tributo podem ter seus valores alterados
			endif
		endif
	endif
	
return lRet

/*{Protheus.doc} OGX701WVLR
When do campo de valor da fixação de componente
@author jean.schulze
@since 28/08/2017
@version undefined
@type function
*/
Function OGX701WVLR() 
	Local lret   := .t.
	Local oModel := FwModelActive()
	
	if valtype(oModel) == "O" //é um objeto
		if oModel:GetId() $ "OGA700|OGX701" //tela negócio
			lRet := IIF(oModel:GetValue("N7CUNICO" , "N7C_TPCALC") $ "P|C|M|I", .t.,.f.)	 //somente campos diferente de resultado podem ter seus valores alterados
			if lRet 
				lRet := IIF(oModel:GetValue("N7CUNICO" , "N7C_ALTVLR") == "0", .t.,.f.)	 //componente que pode ter seu valor alterado
				if lRet .and. oModel:GetId() == "OGA700" //opção disponível somente na tela principal
					lRet := IIF(oModel:GetValue("N7AUNICO" , "N7A_USOFIX") == "LBNO", .f.,.t.) //fixação de preço
				endif				
			endif
		endif
	endif
	
return lRet

/*{Protheus.doc} OGX701WTOR
When do campo de tipo de ordem da fixação de componente
@author niara.caetano
@since 24/10/2017
@version undefined
@type function
*/
Function OGX701WTOR() 
	Local lret   := .t.
	Local oModel := FwModelActive()

	If valtype(oModel) == "O" //é um objeto
		If oModel:GetId() $ "OGA700|OGX701" //tela negócio
			lRet := IIF(oModel:GetValue("N7CUNICO" , "N7C_TPCALC") <> "R", .t.,.f.)	 //somente campos diferente de resultado podem ter seus valores alterados
			If lRet
				lRet := IIF(ALLTRIM(POSICIONE("NK7", 1, FwXFilial("NK7") + oModel:GetValue("N7CUNICO","N7C_CODCOM"), "NK7_HEDGE")) = '1',.t.,.f.) //permitir alterar o tipo de ordem somente quando o hedge for Sim.
				if lRet .and. oModel:GetId() == "OGA700" //opção disponível somente na tela principal
					lRet := IIF(oModel:GetValue("N7AUNICO" , "N7A_USOFIX") == "LBNO", .f.,.t.) //fixação de preço
				endif								
			EndIf			
		EndIf
	EndIf

Return lRet

/*{Protheus.doc} OGX701CBOX
Lista para o Combo Box do Tipo de Ordem
@author niara.caetano
@since 24/10/2017
@version undefined
@type function
*/
Function OGX701CBOX()
	Local aLista := {}

	aAdd( aLista, "" )
	DBSelectArea( "N8B" )
	dbGoTop()
	While N8B ->( !Eof() )
		aAdd( aLista, N8B->N8B_CODIGO )
		N8B->(DbSkip())
	EndDo	

Return aLista


/*{Protheus.doc} OGX701IMPT
Tratamento alteração de imposto
@author jean.schulze
@since 27/10/2017
@version undefined
@param oGrid, object, descricao
@param cCampo, characters, descricao
@type function
*/
Function OGX701IMPT(oGrid, cCampo)
	Local oModel 	:= oGrid:GetModel()
	Local oModelN7C := oModel:GetModel("N7CUNICO") 
	Local nX        := 0
	Local nLinha    := 0
	
	//atualiza o dado na tabela principal
	if oModelN7C:SeekLine( { {"N7C_CODCOM", oGrid:GetValue("N7C_CODCOM")  } } ) //posiocina no registro correto
		oModelN7C:SetValue(cCampo,  oGrid:GetValue(cCampo)  ) 
	else
		return(.f.)
	endif
	
	nLinha := oGrid:getLine()
	
	//reload de dados na tela de impostos - futuros updates
	For nX := 1 to oModelN7C:Length()
		oModelN7C:GoLine( nX )
		
		if oModelN7C:GetValue( "N7C_TPCALC") == "T" // é resultado - calcula os valores   
			if oGrid:SeekLine( { {"N7C_CODCOM", oModelN7C:GetValue("N7C_CODCOM")  } } ) //posiocina no registro correto
				oGrid:LoadValue( "N7C_VLRUN1", oModelN7C:GetValue( "N7C_VLRUN1"))
				oGrid:LoadValue( "N7C_VLRUN2", oModelN7C:GetValue( "N7C_VLRUN2"))
				oGrid:LoadValue( "N7C_APLICA", oModelN7C:GetValue( "N7C_APLICA"))
			endif
		endif
				
	next nX		
	
	oGrid:goLine(nLinha) 
	
return .t.

/*{Protheus.doc} GrvModelo
Tela de Tratamento do array de retorno.
@author jean.schulze
@since 28/08/2017
@version undefined
@param oModel, object, descricao
@type function
*/
static function GrvModelo(oModel)
	Local oModelN7C  := oModel:GetModel( "N7CUNICO" )
	Local nX         := 0
	Local nPos       := 0
	
	oModel:GetModel( "N7CUNICO" ):SetNoUpdate( .F. )
	
	if _lUpdate
		//monta o array de retorno
		For nX := 1 to oModelN7C:Length()
		    oModelN7C:GoLine( nX )
		    
		    //atualiza os valores 
		    nPos = ASCAN(_aListComp, {|x| AllTrim(x[1]) == AllTrim(oModelN7C:GetValue("N7C_CODCOM")) }) //pesquisa pelo código do componente
		  	if nPos > 0 
		  		_aListComp[nPos][9] := oModelN7C:GetValue("N7C_VLRCOM") 
		  		_aListComp[nPos][6] := oModelN7C:GetValue("N7C_TXCOTA") 
		  		_aListComp[nPos][20] := oModelN7C:GetValue("N7C_QTAFIX") 
		  		_aListComp[nPos][24] := oModelN7C:GetValue("N7C_TIPORD")
		   		_aListComp[nPos][25] := oModelN7C:GetValue("N7C_APLICA") 
		  	endif
		  			  	
		nExt nX
		
		//repopula os dados para voltar corretamente no array...
		_cApliCad := oModel:GetValue("XXXUNICO" , "XALLCAD") //aplica em todas as cadencias 
	endif
return .t.
