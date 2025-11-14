#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include 'FINA887.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} FINA887
Fonte de cobros diversos (Padrão)
@author 	alfredo.medrano
@since 		11/12/2017
@version	12.1.17 / Superior
/*/
//-------------------------------------------------------------------
Function FINA887()
Local 	oBrowse
Private aItemImp 	:= {} 
Private aItemSal 	:= {}
private aNomeMoed	:= {}
private oLbxFPMN 	:= NIL
private oLbxSALM 	:= NIL
Private bLinea, bLineaSal
Private lMVSERREC 	:= SuperGetMV('MV_SERREC')
Private lCobrador	:= GetNewPar("MV_UTILCOB",.F.)
Private dDataRef 	:= dDatabase
private nQtMoedas	:= Moedfin()
private aTaxa		:= Array(nQtMoedas)
private aLinMoed	:= Array(nQtMoedas)
Private anPosMoed	:= Array(nQtMoedas)
private nTax		:= 0
//variables Modo de Pago     
Private cCredMed	:= ""
Private cCredInm	:= ""
Private cCpMoed 	:= ""
Private nRecnoSAQ	:= 0
Private cTiposAdm   := GetSAETipos()
Private nSaveSX8 	:= GetSX8Len()
Private  aAltera 	:= {}
Private aCamp 		:= {}
private lDigita  	:= .F.	
private lAglutina	:= .F.	
private lGeraLanc	:= .F.	
private aCampVrt	:= {"EL_DESCONT", "EL_MULTA", "EL_JUROS", "EL_VALOR"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // ¿Muestra  Asientos ?                             ³
//³ mv_par02 // ¿Agrupa Asientos ?  			                 ³
//³ mv_par03 // ¿Asientos Online ?		                         ³
//³ mv_par04 // ¿Filtrar cliente ?                               ³
//³ mv_par05 // ¿Para Generar Saldos ?                           ³
//³ mv_par06 //¿Considera sucursal ?  		        	         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Pergunte("FIN887",.T.)
	lDigita  	:= If( mv_par01==1,.T.,.F.)  // Mostra Lanctos.
	lAglutina	:= If( mv_par02==1,.T.,.F.)  // Aglutina Lanctos.
	lGeraLanc	:= If( mv_par03==1,.T.,.F.)  // Lanctos. On-Line
	dbSelectArea("FJT") //Encabezado de Recibo
	oBrowse := BrowseDef()
	oBrowse:AddLegend("FJT_CANCEL == '1'"	, "RED"   , STR0003 ) // "Cancelado"
	oBrowse:AddLegend("FJT_CANCEL == ' '"	, "GREEN" , STR0004 ) // "Generado"
	oBrowse:Activate()

Endif

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} BrowseDef
Definição do Browse
@author	 	alfredo.medrano
@since 		11/12/2017
@version	12.1.17 / Superior
/*/
//-------------------------------------------------------------------
Static Function BrowseDef()
Local oBrowse := Nil
Local cCadena := ""

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('FJT')
oBrowse:SetDescription(STR0002) //Cobros Diversos
	//punto entrada
	//cCadena := funcion
	
	//--------------------------------------------------------------------
	// Punto de entrada para adicionar Filtros al browse FJT. 
	// Valor de retorno esperado cadena con Filtro  ejemplo : 
	// cCadena := "FJT_RECIBO == '123456' .AND. FJT_DTDIGI ==''"                                              
	//--------------------------------------------------------------------
	If ExistBlock("FIN887BFil")
		cCadena := ExecBlock("FIN887BFil", .F., .F.)
		oBrowse:SetFilterDefault( cCadena )
	EndIf
	aCamp := fcVldMoed() //carga los campos de valor moneda
	
Return oBrowse


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Define las operaciones que serán realizadas por la aplicación
@author 	alfredo.medrano
@since 		11/12/2017
@version	12.1.17 / Superior
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.FINA887' OPERATION 2 ACCESS 0 //'Visualizar'
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.FINA887' OPERATION 3 ACCESS 0 //'Incluir'
ADD OPTION aRotina TITLE STR0007 ACTION 'VIEWDEF.FINA887' OPERATION 5 ACCESS 0 //'Borrar'  
ADD OPTION aRotina TITLE STR0008 ACTION 'VIEWDEF.FINA887' OPERATION 4 ACCESS 0 //'Modificar Cheque'
ADD OPTION aRotina TITLE STR0009 ACTION 'VIEWDEF.FINA887' OPERATION 8 ACCESS 0 //'Imprimir'	

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados
@author 	alfredo.medrano
@return		oModel objeto del Model
@since 		11/12/2017
@version	12.1.17 / Superior
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local cCampSE1	:= "E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_FILIAL,E1_CLIENTE,E1_LOJA,E1_NOMCLI,E1_EMISSAO,E1_MOEDA,E1_VALOR,E1_VENCREA,E1_NATUREZ,E1_RECIBO,E1_MOTBX"
Local oStruFJT 	:= FWFormStruct( 1, 'FJT', /*bAvalCampo*/, /*lViewUsado*/ ) //ENCABEZADO DE RECIBO
Local oStruSEL 	:= FWFormStruct( 1, 'SEL', /*bAvalCampo*/, /*lViewUsado*/ ) //DETALLE DE RECIBO DE COBRO
Local oStruSE1 	:= FWFormStruct( 1, 'SE1', { | cCampo |  AllTrim( cCampo ) $ cCampSE1  }, /*lViewUsado*/ ) //CUENTAS POR COBRAR
Local oEvtDEF	:= FINA887EventDEF():New() //instancia objeto de la clase FINA887EventDEF  
local aREg 		:= {}
Local cNum 		:= ""
Local cCmpVrt	:= ""
Local cCampS 	:= ""
Local cCampB	:= ""
Local nX 		:= 0
Local nJ		:= 0
Local cBloc 	:= ""
Local oModel 	:= NIL
//Desactiva la edición de los campos de la estructura oStruSE1
oStruSE1:SetProperty( '*' , MODEL_FIELD_WHEN, {|| .F.} ) 
//Crea campo temporal para visualizar check box de seleccion 
oStruSE1:AddField(' ',' ' , 'OK', 'L', 1, 0,{||FVALMOE()},{| | .T. } , {}	, .F.	, , .F., .F., .F.,  )

DbSelectArea("SX3") 
SX3 -> (DBSETORDER(2))
		
For nJ := 1 to len(aCamp)
	cNum := aCamp[nJ][1]
	cCampS := aCamp[nJ][2]
	cCampB := "EL_" + substr(cCampS, 4, len(cCampS) )
	If SX3 -> (dbSeek(cCampB)) 
		cBloc := "{||fVlMoed('" + cCampS + "')}"
		oStruSE1:AddField( X3Titulo(), X3Descric(), cCampS	,SX3 -> X3_TIPO, SX3 -> X3_TAMANHO, SX3 -> X3_DECIMAL,{||fDescts()},&(cBloc),{},.F.,,.F.,.F.,.F.,)
	EndIf
Next
		

For nX := 1  to Len(aCampVrt)
	If SX3 -> (dbSeek(aCampVrt[nx]))
		cCmpVrt := "E1_" + substr(aCampVrt[nx],4, Len(aCampVrt[nx]))
		If aCampVrt[nx] == "EL_VALOR"
			oStruSE1:AddField( X3Titulo(), X3Descric(), "E1_CANCEL", SX3 -> X3_TIPO, SX3 -> X3_TAMANHO, SX3 -> X3_DECIMAL,{||fDescts()},{||.T.},{},.F.,,.F.,.F.,.F.,)
		Else
			oStruSE1:AddField( X3Titulo(), X3Descric(), cCmpVrt	,SX3 -> X3_TIPO, SX3 -> X3_TAMANHO, SX3 -> X3_DECIMAL,{||fDescts()},{||.T.},{},.F.,,.F.,.F.,.F.,)
		EndIf
	EndIf
Next


//Agrega Campos Virtuales para SE1
//oStruSE1:AddField("Mot.Cancelam	","Motivo de Cancel. de Tit.","E1_MOTBX"	,'C',3 ,0,{||.T.},{||.T.},{},.F.,,.F.,.F.,.F.,)
oStruSE1:SetProperty( 'E1_MOTBX' , MODEL_FIELD_WHEN, {|| .T.} ) 
//oStruSE1:AddField("Descuento    ","Descuento por Factura    ","E1_DESCONT"	,'N',16,2,{||fDescts()},{||.T.},{},.F.,,.F.,.F.,.F.,)
//oStruSE1:AddField("Valor Multa  ","Valor Multa              ","E1_MULTA"	,'N',16,2,{||fDescts()},{||.T.},{},.F.,,.F.,.F.,.F.,)
//oStruSE1:AddField("Val Interes  ","Valor Interes            ","E1_JUROS"	,'N',16,2,{||fDescts()},{||.T.},{},.F.,,.F.,.F.,.F.,)
//oStruSE1:AddField("Val.Cancelar ","Valor a Cancelar         ","E1_CANCEL"	,'N',16,2,{||fDescts()},{||.T.},{},.F.,,.F.,.F.,.F.,)
oStruSE1:AddField("RECNO        ","RECNO                    ","RECNO"	    ,'N',4 ,0,{||.T.},{||.T.},{},.F.,,.F.,.F.,.T.,)
//Agrega Campos Virtuales para SEL
oStruSEL:AddField("RECNO        ","RECNO                    ","RECNO"	    ,'N',4 ,0,{||.T.},{||.T.},{},.F.,{|| SEL->(Recno())},.F.,.F.,.T.,)
// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( 'FINA887', /*bPreValidacao*/ , /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( 'FJTMASTER', /*cOwner*/, oStruFJT, {|| fModifDis(oModel) }/*bPreValidacao*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por grid
oModel:AddGrid( 'SELDETAIL', 'FJTMASTER', oStruSEL, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por grid
oModel:AddGrid( 'SE1DETAIL', 'FJTMASTER', oStruSE1, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( 'SELDETAIL', { { 'EL_FILIAL', 'xFilial( "SEL" )' }, { 'EL_SERIE', 'FJT_SERIE' }, { 'EL_RECIBO', 'FJT_RECIBO' } }, SEL->( IndexKey( 1 ) ) )
// Liga o controle de nao repeticao de linha
oModel:GetModel( 'SELDETAIL' ):SetUniqueLine( { 'EL_NUMERO' } )

oModel:SetRelation( 'SE1DETAIL', { { 'E1_FILIAL', 'xFilial( "SE1" )' }, { 'E1_CLIENTE', 'FJT_CLIENT' }, { 'E1_LOJA', 'FJT_LOJA' },  { 'E1_RECIBO', 'FJT_RECIBO'} }, SE1->( IndexKey( 1 ) ) )
// Indica que é opcional ter dados informados na Grid
oModel:GetModel( 'SE1DETAIL' ):SetOptional(.T.)
//Define que o submodelo não irá permitir a edição de dados.
oModel:GetModel( 'SE1DETAIL' ):SetOnlyView(.T.)
//Indica No grabar datos de un componente del modelo de datos
oModel:GetModel('SE1DETAIL'):SetOnlyQuery(.T.)

//utilizado para compatibilizar com o Browse antigo do Protheus (Acols / aHeader)
oModel:GetModel("SE1DETAIL"):SetUseOldGrid()
oModel:GetModel("SELDETAIL"):SetUseOldGrid()

//No permite que se inserten líneas en el grid.
oModel:GetModel( 'SE1DETAIL' ):SetNoInsertLine( .T. )
//No permite que se borren líneas en el grid.
oModel:GetModel( 'SE1DETAIL' ):SetNoDeleteLine( .T. )

oModel:SetPrimaryKey( {} ) 
// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( STR0002  ) //'Cobros Diversos'

//Filtro a ser usado en la carga del formulario
//MVC_LOADFILTER_EQUAL Igual a
//MVC_LOADFILTER_NOT_EQUAL Diferente de
//MVC_LOADFILTER_LESS Menor que
//MVC_LOADFILTER_LESS_EQUAL Menor que ou Igual a
//MVC_LOADFILTER_GREATER Maior que
//MVC_LOADFILTER_GREATER_EQUAL Maior que ou Igual a
//MVC_LOADFILTER_CONTAINS Contém
//MVC_LOADFILTER_NOT_CONTAINS Não Contém
//MVC_LOADFILTER_IS_CONTAINED Está Contido Em
//MVC_LOADFILTER_IS_NOT_CONTAINED Não Está Contido Em
oModel:GetModel( 'SELDETAIL' ):SetLoadFilter( { { 'EL_TIPODOC', "'TB'", MVC_LOADFILTER_NOT_EQUAL } } )
//Configura o bloco de código de pós validação da linha do grid.
oModel:GetModel( 'SELDETAIL' ):SetLPost({|| FNA887Bco('L')  })
// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'FJTMASTER' ):SetDescription( STR0010 ) //'Recibos de Cobro'
//oModel:GetModel( 'SELDETAIL' ):SetDescription( 'Detalle Recibo'  )
oModel:GetModel( 'SELDETAIL' ):SetDescription( STR0011 ) //'Documentos Pendientes'
//Seta um bloco que será chamado antes do Activate do model.
oModel:SetVldActivate( { | oModel | INICVAL(oModel) }  )

//oModel:GetModel( 'SE1DETAIL' ):isEnable()
//oModel:GetModel( 'FJTMASTER' ):isEnable()

//-------------------------------------------
// Instalação do evento padrão por modulos.
//-------------------------------------------
oModel:InstallEvent("LOCDEF"	,/*cOwner*/,oEvtDEF)	

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Interface do modelo de dados de Cobros Diversos para localização padrão.
@param		Nenhum
@return		oView objeto del View
@author 	alfredo.medrano
@version	12.1.17 / Superior
@since 		11/12/2017
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local cCampSE1	:= "E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_FILIAL,E1_CLIENTE,E1_LOJA,E1_NOMCLI,E1_EMISSAO,E1_MOEDA,E1_VALOR,E1_VENCREA,E1_NATUREZ,E1_RECIBO,E1_MOTBX"
Local oStruFJT	:= FWFormStruct( 2, 'FJT' ) //ENCABEZADO DE RECIBO
Local oStruSEL	:= FWFormStruct( 2, 'SEL' ) //DETALLE DE RECIBO DE COBRO
Local oStruSE1	:= FWFormStruct( 2, 'SE1',{ | cCampo |  AllTrim( cCampo ) $ cCampSE1  } ) //CUENTAS POR COBRAR
// Cria a estrutura a ser usada na View
Local oModel  	:= FWLoadModel( 'FINA887' )
Local oView		:= Nil
Local nNumC 	:= 0
Local cNum 		:= ""
Local cCampS 	:= ""
Local nX 		:= 0
Local nJ 		:= 0
Local nOrden    := 0
Local aOrden   	:= {{0,""}}

If !lMVSERREC
	oStruFJT:RemoveField("FJT_SERIE") 
EndIf

If !lCobrador
	oStruFJT:RemoveField("FJT_COBRAD") 
EndIf

If !UsaSeqCor()
	oStruFJT:RemoveField("FJT_RECPRV") 
EndIf 

DbSelectArea("SX3") 
SX3 -> (DBSETORDER(2))

//Crea campo temporal para visualizar check box de seleccion  		
oStruSE1:AddField('OK'  ,'01',' ',' ',, 'Check' ,,,,,,,,,,,, )
//Agrega Campos Virtuales para SE1
//oStruSE1:AddField("E1_MOTBX"	,'56',"Mot.Cancelam	  ","Motivo de Cancel. de Tit."	,{"Motivo de Cancel. de Tit."},	'C' ,'@!',,,.T.,,,FN887MOTBX(),,,.F.,)
nOrden	:= ProxOrdem("SE1") //Buscar el siguiente consecutivo para agregar los campos a la tabla

For nX := 1  to Len(aCampVrt)
	If SX3 -> (dbSeek(aCampVrt[nx]))
		cCmpVrt := "E1_" + substr(aCampVrt[nx],4, Len(aCampVrt[nx]))
		If aCampVrt[nx] != "EL_VALOR"
			aOrden[1,1] := Alltrim(Str(nOrden))
			aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
			oStruSE1:AddField( cCmpVrt	, aOrden[1,2], X3Titulo(), X3Descric(),{Ap5GetHelp(aCampVrt[nx])}, SX3 -> X3_TIPO ,SX3 -> X3_PICTURE,,,.T.,,,,,,.F.,)
			nOrden ++
		EndIf
	EndIf
Next



//oStruSE1:AddField("E1_DESCONT"	,'57',"Descuento      ","Descuento por Factura"		,{"Descuento por Factura    "},	'N' ,'@E 9,999,999,999,999.99',,,.T.,,,,,,.F.,)
//oStruSE1:AddField("E1_MULTA"	,'58',"Valor Multa 	  ","Valor Multa          "		,{"Valor Multa              "},	'N' ,'@E 9,999,999,999,999.99',,,.T.,,,,,,.F.,)
//oStruSE1:AddField("E1_JUROS"	,'59',"Val Interes    ","Valor Interes        "		,{"Valor Interes            "},	'N' ,'@E 9,999,999,999,999.99',,,.T.,,,,,,.F.,)
nNumC := 60


For nJ := 1 to len(aCamp)
	cNum := aCamp[nJ][1]
	cCampS := aCamp[nJ][2]
	cCampB := "EL_" + substr(cCampS, 4, len(cCampS) )
	If SX3 -> (dbSeek(cCampB)) 
		aOrden[1,1] := Alltrim(Str(nOrden))
		aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
		oStruSE1:AddField( cCampS	,aOrden[1,2],  X3Titulo(), X3Descric() ,{Ap5GetHelp(cCampB)},	SX3 -> X3_TIPO ,SX3 -> X3_PICTURE,,,.T.,,,,,,.F.,)
		//oStruSE1:AddField(X3Descric(), X3Titulo(), cCampS	,SX3 -> X3_TIPO, SX3 -> X3_TAMANHO, SX3 -> X3_DECIMAL,{||fDescts()},&(cBloc),{},.F.,,.F.,.F.,.F.,)
		nOrden ++
	EndIf
Next

cCampB := "EL_VALOR"
If SX3 -> (dbSeek(cCampB)) 
	aOrden[1,1] := Alltrim(Str(nOrden))
	aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
	oStruSE1:AddField( "E1_CANCEL"	,aOrden[1,2],  X3Titulo(), X3Descric() ,{Ap5GetHelp(cCampB)},	SX3 -> X3_TIPO ,SX3 -> X3_PICTURE,,,.T.,,,,,,.F.,)
	//oStruSE1:AddField("E1_CANCEL"	,alltrim(str(nNumC)),"Valor a Cancelar","Valor a Cancelar    "		,{"Valor a Cancelar         "},	'N' ,'@E 9,999,999,999,999.99',,,.T.,,,,,,.F.,)
	nOrden ++
EndIf

/*
For nX := 1 to len(aCamp)

	cNum := aCamp[nX][1]
	cCampS := aCamp[nX][2]
	oStruSE1:AddField( cCampS	,alltrim(str(nNumC)), "Val Moneda " + cNum ,"Valor en la moneda " + cNum ,{"Valor en la moneda " + cNum},	'N' ,'@E 9,999,999,999,999.99',,,.T.,,,,,,.F.,)
	nNumC++
Next  
*/

aOrden[1,1] := Alltrim(Str(nOrden))
aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
oStruSE1:AddField("RECNO"	    ,aOrden[1,2],"RECNO           ","RECNO               "		,{"RECNO                    "},	'N' ,'@E 9999',,,.F.,,,,,,.T.,)
//Agrega Campos Virtuales para SEL
oStruSEL:AddField("RECNO"	    ,'99',"RECNO           ","RECNO               "		,{"RECNO                    "},	'N' ,'@E 9999',,,.F.,,,,,,.T.,)
// se excluyen los campos que no se desean mostrar
oStruSE1:RemoveField("RECNO") 
oStruSEL:RemoveField("RECNO") 
oStruFJT:Removefield("FJT_DTDIGI")
// Cria o objeto de View
oView := FWFormView():New()
// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )
//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_FJT', oStruFJT, 'FJTMASTER' )
//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  'VIEW_SEL', oStruSEL, 'SELDETAIL' )
//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  'VIEW_SE1', oStruSE1, 'SE1DETAIL' )
// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'SUPERIOR', 18 )
oView:CreateHorizontalBox( 'MEDIO', 22 )
oView:CreateHorizontalBox( 'MEDIOBAJO', 40 )	
oView:CreateHorizontalBox( 'BAJO', 20 )
// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'VIEW_FJT', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_SEL', 'MEDIO' )
oView:SetOwnerView( 'VIEW_SE1', 'MEDIOBAJO' )

// obtiene descripción de preguntas para mostrar en el view de Documentos a Compensar 
dbSelectArea("SX1") 
dbSetOrder(1)
If dbSeek( "FIN887    " + "04" )
	cFiltro :=" ( " +  &("X1Def0" + alltrim(str(mv_par04)) +"()") + " )"
EndIf

// Liga a identificacao do componente
oView:EnableTitleView('VIEW_FJT','')
oView:EnableTitleView('VIEW_SEL',STR0012 ) //'Detalle Recibo'
oView:EnableTitleView('VIEW_SE1',STR0013 + cFiltro) //'Documentos a Compensar '
//Retira los folders da estructura
oStruFJT:SetNoFolder()
// Crea folder 
oView:CreateFolder('FOLDER','BAJO')
// Crea las pestañas del folder
oView:AddSheet('FOLDER','SALDOMONEDA',STR0014 ) //"Saldo por Moneda" 
oView:AddSheet('FOLDER','IMPORTECOBRO',STR0015) //"Importe por Forma de Cobro en MN"
// Crea la caja contenedora del Folder enla ubicacion indicada
oView:CreateHorizontalBox( 'PESTANA1', 100,,, 'FOLDER', 'SALDOMONEDA' )
oView:CreateHorizontalBox( 'PESTANA2', 100,,, 'FOLDER', 'IMPORTECOBRO' )
//agrega objetos TWBrowse para el pie de página 
oView:AddOtherObject("OTHER_PANEL1", {|oPanel| fGridSalMon(oPanel) })
//Relaciona um formulário ou uma pasta com um box visual.
oView:SetOwnerView('OTHER_PANEL1','PESTANA1')
//agrega objetos TWBrowse para el pie de página 
oView:AddOtherObject("OTHER_PANEL2", {|oPanel| fGridIFPMN(oPanel) })
//Relaciona um formulário ou uma pasta com um box visual.
oView:SetOwnerView('OTHER_PANEL2','PESTANA2')
//Define se será exibida ou nao a opcao de pesquisa no grid
oView:SetViewProperty("VIEW_SE1", "GRIDSEEK", {.T.})
//Define se será exibida ou nao a opcao de filtro no grid. 
oView:SetViewProperty("VIEW_SE1", "GRIDFILTER", {.T.}) 
// Define um bloco de código que será executado na troca de linha do grid
oView:SetViewProperty("VIEW_SE1", "GRIDDOUBLECLICK", {{|oForm,cFieldName,nLineGrid,nLineModel| fLinDbSE1(oForm,cFieldName,nLineGrid,nLineModel)}}) 
oView:SetViewProperty("VIEW_SEL", "GRIDDOUBLECLICK", {{|oForm,cFieldName,nLineGrid,nLineModel| fLinDbSEL(oForm,cFieldName,nLineGrid,nLineModel)}}) 
//Executa a ação na deleção da linha da grid
oView:SetViewAction( 'DELETELINE'    , { |o| FN887SALIM()  } )
// Executa a ação na restauração da linha da grid
oView:SetViewAction( 'UNDELETELINE '    , { |o| FN887SALIM()  } )
//Executa a ação que será executado na troca de linha do grid
//oView:SetViewProperty( 'VIEW_SEL', "CHANGELINE", {{ |oView, cViewID| changeline(oview,cViewid) }} )
//Seta um bloco de código que será chamado depois do Activate do View.
oView:SetAfterViewActivate({|oView| fLlenaVis(oView)}) 

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} INICVAL
Inicializa Monedas y tasas según la fecha informada. Cuando se visualiza el documento se 
Actualiza también el pie de página	
@author 	alfredo.medrano
@param		oModel - Objeto del Modelo
@return		Nenhum
@since 		11/12/2017
@version	12.1.17 / Superior
/*/
//-------------------------------------------------------------------
Static Function INICVAL(oModel)
Local nI		:= 0
Local cTitMoed 	:= ""
Local bFilt1 	:= {|| ((FJS->FJS_RCOP == "1") 	.and. (FJS->FJS_CARTE $ "1|3") .and. (FJS->FJS_FILIAL == xFilial("FJS")))} 
Local bFilt2 	:= {|| ((FJS->FJS_RCOP == "2") 	.and. (FJS->FJS_CARTE $ "1|3") .and. (FJS->FJS_FILIAL == xFilial("FJS")))} 
Local bFilt3 	:= {|| ((FJS->FJS_RCOP == "3") 	.and. (FJS->FJS_CARTE $ "1|3") .and. (FJS->FJS_FILIAL == xFilial("FJS")))} 
Local cChave	:= xFilial("FJS")
Local cAlias	:= "FJS"
Local cCampo	:= "FJS_TIPO" 
Local nOrder	:= 1   //FJS_FILIAL+FJS_TIPO   
//obtener la tasa de la moneda
aNomeMoed	:= {}
aItemSal 	:= {}
aItemImp 	:= {}

For nI := 1 To nQtMoedas
	cTitMoed:= SuperGetMv("MV_MOEDA"+Alltrim(Str(nI)))
	AAdd(aNomeMoed,cTitMoed)
Next nI

If dDataRef!=NIL// Se a data for informada, remonta taxas das moedas
	For nI:= 1 to Len(aTaxa)
		aTaxa[nI]	:= xMoeda(1,nI,1,dDataRef,TamSx3("M2_MOEDA"+Alltrim(Str(nI)))[2])
		AADD(aItemSal, {aNomeMoed[nI],aTaxa[nI]," "," "}) 
	Next nI
Endif
//Obtiene el tipo del Modo de Pago
cCredMed	:=	FinGetTipo(bFilt1,cAlias,cChave,cCampo,nOrder)
cCredInm	:=	FinGetTipo(bFilt2,cAlias,cChave,cCampo,nOrder)
cCredMed	:=	IIf(Empty(cCredMed),GetSESNew("CH","3"),cCredMed)
cCredInm	:=	IIf(Empty(cCredInm),"TF /EF /CC /CD ",cCredInm)
cTiposAdm   :=  IIf(Empty(cTiposAdm),"TJ",cTiposAdm)

Return .T. 


//-------------------------------------------------------------------
/*/{Protheus.doc} fcVldMoed
Llena array con campos VLMOED encontrados en la tabla SEL
@author 	alfredo.medrano
@param		Nenhum
@return		Array -  campos de moneda
@since 		11/12/2017
@version	12.1.17 / Superior
/*/
//-------------------------------------------------------------------
Static function fcVldMoed()
Local aCampos 	:= {}
Local cCamp 	:= ""
Local cNumC 	:= ""
Local cVldMod 	:= ""
Local nNumc 	:= 0

	dbSelectArea("SX3")
	dbGoTop()
	SX3->(dbSeek("SEL"))
	While !EoF() .And. AllTrim(SX3->X3_ARQUIVO) == "SEL"
		cCamp := alltrim(SX3->X3_CAMPO)
		If ("EL_VLMOED" $ cCamp  )
			cNumC := substr(cCamp, len(cCamp), 1 )
			cVldMod:= "E1" + Substr(cCamp, 3, Len(cCamp))
			If Val(cNumC) > 0  
				AADD(aCampos, {cNumC, cVldMod})
				cCpMoed += cVldMod + ","
			EndIf
		EndIf
		dbSkip()
	EndDo
	
Return aCampos

//-------------------------------------------------------------------
/*/{Protheus.doc} fModifDis
En Modo Edición desactiva estructura de FJTMASTER (campos de FJT) 
@author 	alfredo.medrano
@param		oModel - Objeto del Modelo 
@return		Boolean
@since 		07/03/2018
@version	12.1.17 / Superior
/*/
//-------------------------------------------------------------------

static function fModifDis(oModel) 
Local nOperation:= oModel:GetOperation()
Local lRet := .T.

If nOperation == 4 // Edición de Documento
	lRet := .F.	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} fLlenaVis
Función llamada después de la activación de la Vista.
Inicializa los valores para la Edición y Visualización del documento.
@author 	alfredo.medrano
@param		oView - objeto de la Vista
@return		Boolean
@since 		11/12/2017
@version	12.1.17 / Superior
/*/
//-------------------------------------------------------------------
static function fLlenaVis(oView)
Local oModel 	:= FWModelActivate() 	
Local oModelSE1	:= oModel:GetModel('SE1DETAIL')
Local oModelSEL	:= oModel:GetModel('SELDETAIL')
Local oModelFJT := oModel:GetModel('FJTMASTER')
Local cSeekSEL 	:= ""
Local nX 		:= 1
Local nY 		:= 0	
local nTxMoe	:= 0 
Local nMoed 	:= 0
Local cMoned 	:= ""
Local nMoned	:= 0
Local aMoedtx 	:= {}
Local cNum 		:= ""
Local cCampS 	:= ""
Local nOperation:= oModel:GetOperation()

If nOperation == 4 // Edición
	oModelSEL:SetNoInsertLine( .T. )
	oModelSEL:SetNoDeleteLine( .T. )
EndIf

If  nOperation == 3 //Inclusión  
	oModelFJT:LoadValue("FJT_DTDIGI", dDataBase)
	oModelSEL:SetNoInsertLine( .F. )
	oModelSEL:SetNoDeleteLine( .F. )
EndIf

//Visualización y  Edición
If nOperation == 1 .OR. nOperation == 4 
	
	oModelFJT:LoadValue("FJT_DTDIGI", dDataBase)
	
	For nX:= 1 to oModelSE1:Length()
	
		cSeekSEL := xfilial("SEL") + FJT->FJT_RECIBO + "TB" + FJT->FJT_SERIE +  oModelSE1:GetValue("E1_NUM", nX)
		dbselectarea("SEL")
		SEL->(DbSetOrder(1)) //EL_FILIAL+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO+EL_VERSAO                                                                           
		If SEL->(DbSeek(cSeekSEL))
		
			oModelSE1:GoLine(nX)
			oModelSE1:LoadValue("E1_DESCONT", SEL->EL_DESCONT )
			oModelSE1:LoadValue("E1_MULTA", SEL->EL_MULTA) 
			oModelSE1:LoadValue("E1_JUROS", SEL->EL_JUROS)
			//oModelSE1:LoadValue("E1_MOTBX", SE1->E1_MOTBX)
			
			For nY  := 1 to len(aCamp)
				cNum := aCamp[nY][1]
				cCampS := aCamp[nY][2]
				oModelSE1:LoadValue(cCampS, &("SEL->EL_VLMOED" + cNum) )	
			Next
			
			oModelSE1:LoadValue("OK", .T.)
			cMoned :=  SEL->EL_MOEDA
			nMoned := Val(cMoned)
			
			If nMoned > 1 
				nTxMoe :=  &("SEL->EL_TXMOE" + alltrim(cMoned) )
				nMoed 	:= aScan(aMoedtx, { |x,y| x == nMoned	} )
				
				If nMoed <= 0
					aItemSal[nMoned][2] := nTxMoe
				EndIf
				
			EndIf
			
			nTax := 1
			FN887SALIM()
			
		EndIf
		
	Next

	oModelSE1:GoLine(1)
	oView:Refresh()	
EndIf

Return .T.
//-------------------------------------------------------------------
/*/{Protheus.doc} fVlMoed
Habilita o deshabilita el campo de moneda según la moneda del documento seleccionado.
@author 	alfredo.medrano
@param		String - Nombre de campo
@return		Boolean
@since 		11/12/2017
@version	12.1.17 / Superior
/*/
//------------------------------------------------------------------
Static function fVlMoed(cCampo)
local lRet 		:= .T.
Local oModel 	:= FWModelActivate() 
Local oModelSE1 := oModel:GetModel('SE1DETAIL')
Local aHedSE1 	:= {}
Local nx 		:= 0

aHedSE1 := aclone(oModelSE1:aHeader)

For nx:= 1 to Len(aHedSE1)
	If "E1_VLMOED" $ aHedSE1[nx][2]
		IF oModelSE1:GetValue(aHedSE1[nx][2]) >  0 .and. cCampo != aHedSE1[nx][2]
			lRet := .f.		
			Exit
		EndIf
	EndIf
Next

return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} FN887MOTBX
Obtiene los Motivos de Cancelación de Títulos
@author alfredo.medrano
@param		Nenhum
@return		Array - Motivos de Cancelación
@since 11/12/2017
@version P12
/*/
//-------------------------------------------------------------------
Function FN887MOTBX()

Local aMotBx 	:= {}
//Local aDescMotbx:= {}
Local cCadena := ""
Local nI 		:= 0

aMotBx := ReadMotBx()
For nI := 1 to Len(aMotBx)
	If substr(aMotBx[nI],34,01) == "A" .or. substr(aMotBx[nI],34,01) =="R"
		//AADD( aDescMotbx,substr(aMotBx[nI],01,03) + "=" + substr(aMotBx[nI],07,10))
		cCadena += substr(aMotBx[nI],01,03) + "=" + substr(aMotBx[nI],07,10) + ";" 
	EndIf
Next
cCadena:= substr(cCadena, 1,Len(cCadena) - 1)
Return cCadena

//-------------------------------------------------------------------
/*/{Protheus.doc} FN887TXMOE
Realiza los cálculos para la conversión de moneda con relación a su tasa.
@author alfredo.medrano
@param		Nenhum
@return		Nenhum
@since 11/12/2017
@version P12
/*/
//-------------------------------------------------------------------
Function FN887TXMOE()
Local nI 			:= 0
Local nRec			:= 0
Local nBax			:= 0
Local oModel 		:= FWModelActivate() 
Local oModelGrid 	:= oModel:GetModel('SE1DETAIL')
Local anTotRec		:= {}
Local anTotBax		:= {}

//obtener la tasa de la moneda

If nTax > 0
	For nI:= 1 to Len(aTaxa)
		aTaxa[nI]	:= aItemSal[nI][2]
	Next nI
EndIf

anTotRec:=SomaReceb(oModel)
anTotBax:=SomaBaixa(oModel)
nI:=1

For nI := 1 To nQtMoedas
	nRec	:= anTotRec[nI]
	nBax 	:=anTotRec[nI] - anTotBax[nI]
	aItemSal[nI]:={aNomeMoed[nI],aTaxa[nI],nRec,nBax}
Next nI

nTax++
oLbxSALM:SetArray( aItemSal ) 
oLbxSALM:nAt := 1
oLbxSALM:bLine := bLineaSal
oLbxSALM:Refresh()
	
Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} FVALMOE
Inicializa los valores de las monedas y sus descuentos / cargos cuando se deselecciona un documento
@author alfredo.medrano
@param		Nenhum
@return		Nenhum
@since 11/12/2017
@version P12
/*/
//-------------------------------------------------------------------
Static Function FVALMOE()
	Local oModel 	:= FWModelActivate() 
	Local oModelSE1 := oModel:GetModel('SE1DETAIL')
	Local cMoedSE1 	:= ""
	Local nx 		:= 0
	
	cMoedSE1 := oModelSE1:GetValue('E1_MOEDA')
	If !oModelSE1:GetValue('OK')
			 	
	 	For nX := 1 to len(aCamp)
			cNum := aCamp[nX][1]
			cCampS := aCamp[nX][2]
			oModelSE1:LoadValue(cCampS, 0 )
		Next
	 	
	 	oModelSE1:LoadValue('E1_CANCEL'	, 0 )		
	 	oModelSE1:LoadValue('E1_DESCONT', 0 )
	 	oModelSE1:LoadValue('E1_MULTA'	, 0 )
	 	oModelSE1:LoadValue('E1_JUROS'	, 0 )
	 	oModelSE1:LoadValue('E1_MOTBX'  , "")
	EndIf
	//fDescts()
	FN887TXMOE()
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} fDescts
Actualiza el valor de cancelación cuando se modifican la moneda, el valor, descuentos y cargos
@author alfredo.medrano
@param		Nenhum
@return		boolean
@since 11/12/2017
@version P12
/*/
//-------------------------------------------------------------------
Static Function fDescts()
Local oModel 	:= FWModelActivate() 
Local oModelSE1 := oModel:GetModel('SE1DETAIL')
Local oModelSEL := oModel:GetModel('SELDETAIL')
Local nSaldo 	:= 0
Local nValCanc 	:= 0
Local nX 		:= 0
Local cMoedDesc := ""
Local cCamVlMod := "E1_VLMOED"
Local cCamTip 	:=  alltrim(substr(ReadVar(), 4, len(ReadVar())))
Local nCrts		:= 0
Local nNmVal	:= 0
Local lRet 		:= .T.
Local nOperation:= oModel:GetOperation()	  

	cMoedDesc := ALLTRIM(STR(oModelSE1:GetValue('E1_MOEDA')))
	If Val(cMoedDesc) > 0
		If cCamVlMod $  cCamTip
			nCrts := len(cCamTip) 
			nNmVal := val(substr(cCamTip,nCrts, 1))
					
			If aItemSal[nNmVal][2]<=0 .And. aTaxa[nNmVal]<=0
				Help( ,, STR0017,  "Aviso",, STR0016 ,1, 0 ) //"Aviso"//"Informe todas las tasas de las monedas que se utilizaron en los documentos "
			Endif
			
			//--ALF --- NOTA:verificar validación en campo cancelar	
			If !(oModelSE1:GetValue('E1_TIPO') $ (MVRECANT+"/"+MV_CRNEG)) .And. Round(oModelSE1:GetValue(cCamTip),MsDecimais(nNmVal)) > Round(aItemSal[nNmVal][3],MsDecimais(nNmVal)) 
				//If lTemReceb  
			//	Help( ,, "Aviso",, "Saldo en " + aItemSal[nNmVal][1] + " insuficiente para efectuar la Cancelación ",1, 0 )
				//Else
					 //"Saldo em "###" insuficiente para efetuar a baixa. "		
					 //"Como nao foram digitados recebimentos na tela inicial, selecione primeiro os documentos de credito do cliente(NCCs, RAs, etc.)"                
					 //Help( ,, "Aviso",, "Saldo en " + aItemSal[nX][1] + " insuficiente para efectuar la Cancelación " + chr(13) + " Como no se informaron cobranzas en la ventana inicial, elija primero los documentos de credito del cliente(NCCs, RAs, etc.)",1, 0 )
					//EndIf   
					//Return .F.
			EndIf
			nSaldo := oModelSE1:GetValue(cCamTip  )	
			oModelSE1:LoadValue('E1_CANCEL', nSaldo )	
			
		Else
			
			IF nOperation == 3
			
				For nX := 1 to Len(aCamp)
					oModelSE1:LoadValue(aCamp[nX][2] , 0 )
				Next nX
				
				nValCanc :=oModelSE1:GetValue('E1_VALOR' )
				
			Else
			
				For nX := 1 to Len(aCamp)
					If oModelSE1:GetValue(aCamp[nX][2]) > 0
						nValCanc :=oModelSE1:GetValue(aCamp[nX][2])
						Exit
					EndIf
				Next nX
				
			EndIf	
			 				 
			oModelSE1:LoadValue('E1_CANCEL', nValCanc )	
			
			IF nOperation == 3
				nSaldo := oModelSE1:GetValue('E1_CANCEL') - oModelSE1:GetValue('E1_DESCONT') + oModelSE1:GetValue('E1_MULTA') + oModelSE1:GetValue('E1_JUROS')
				oModelSE1:LoadValue('E1_VLMOED' + cMoedDesc , nSaldo )	
				oModelSE1:LoadValue('E1_CANCEL', nSaldo )
			EndIf
					
		EndIf
		
	EndIf
	
	FN887TXMOE()

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} fLinDbSE1
Valida la modificación de los campos Valor Moneda, Motivo de Cancelación, descuento, multa y Valor a cancelar.
@author alfredo.medrano
@param		oForm - objeto Grid, cFieldName - nombre del campo, nLineGrid - linea Grid, nLineModel - Linea de l modelo
@return		boolean
@since 11/12/2017
@version P12
/*/
//-------------------------------------------------------------------
Static function fLinDbSE1(oForm, cFieldName,nLineGrid,nLineModel)
	Local cCampos 	:= cCpMoed + "E1_MOTBX,E1_DESCONT,E1_MULTA,E1_JUROS,E1_CANCEL "
	Local lRet 		:= .T.
	Local oModel := FWModelActivate() 
	Local oModelGrid := oModel:GetModel('SE1DETAIL')
	Local cCampo := ""
	
	cCampo := AllTrim(cFieldName)
	
	
	If  cCampo $ cCampos
	
		If !oModelGrid:GetValue('OK', nLineModel )  // si el check del registro no esta seleccionado no dejara editar
		 	
		 	Help( ,, STR0017 ,, STR0018 ,1, 0 )   // "Aviso" // "Seleccione el registro para Editarlo"
		 	lRet := .F.
		 	
		EndIf 
	
	ElseIf cCampo =='OK'
	//validacion de CFDI Documento timbrado

	EndIf
	
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} FN887LdSE1
Función que filtra y obtiene valores de la tabla SE1 relacionados al Cliente y Tienda
@param		Nenhum
@return		boolean
@author 	alfredo.medrano
@version	12.1.17 / Superior
@since		13/12/2017 
/*/
//-------------------------------------------------------------------
Function FN887LdSE1()
Local aArea     := GetArea()
Local oStruct	:= Nil
Local oView 	:= FWViewActive()
Local oModel    := FWModelActive()
Local oModelSE1	:= oModel:GetModel( 'SE1DETAIL' )
Local oModelFJT	:= oModel:GetModel( 'FJTMASTER' )
Local aAux 		:= {}
Local cCliente	:= ""
Local cLoja 	:= ""
Local cSeek		:= ""
Local cWhi		:= ""
Local cWhiSuc   := ""
local x 		:= 1
local y 		:= 0
Local nItErro 	:= 0
Local nFiltro	:= 0
Local nConSuc	:= 0
Local lRet 		:= .T.
Local cCampos 	:= "OK," + cCpMoed +"E1_MOTBX,E1_DESCONT,E1_MULTA,E1_JUROS,E1_CANCEL, RECNO"

CURSORWAIT()
nFiltro := mv_par04
nConSuc := mv_par06

cCliente	:= oModelFJT:GetValue("FJT_CLIENT")
cLoja		:= oModelFJT:GetValue("FJT_LOJA")

oModelSE1:SetNoInsertLine( .F. )
oModelSE1:SetNoDeleteLine( .F. )

//limpia todo el contenido del grid 
//PARAM 1 Indica se deve carregar os inicializadores padrão
//PARAM 2 Indica se deve criar a linha em branco
oModelSE1:ClearData(.T., .T.)

oStruct := oModelSE1:GetStruct()
aAux := oStruct:GetFields()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Devolve todos os tipos de Titulos validos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cTipos := If(SES->(FieldPos("ES_BXRCOP")) > 0, GetSESTipos({|| ES_BXRCOP == "1"},"1"), "" )
cTipos += "/"+MVNOTAFIS+"/"+MVRECANT+"/"+"DP /FT /NV /RTI /LTR/NDC/"
If Right(Trim(MV_CRNEG),1) == "," //Se encontrar uma virgula retira
	cTipos += Left(Trim(MV_CRNEG),Len(MV_CRNEG)-1)
Else
	ctipos += Trim(MV_CRNEG)
EndIf	
If  ExistBLock('A087TIPTI')
	cTipos	+=	ExecBlock('A087TIPTI',.F.,.F.)	
Endif
	
	If nFiltro==1 //codigo + Tienda
		cSeek	:= xFilial("SE1")+cCliente+cLoja
		cWhi  	:=  "SE1->E1_CLIENTE +SE1->E1_LOJA =='" + cCliente + cLoja + "'"
	ElseIf nFiltro==2 //codigo
		cSeek	:= xFilial("SE1")+cCliente
		cWhi  	:=  "SE1->E1_CLIENTE  == '" + cCliente + "'" 
	Else		//ninguno
		Seek	:= xFilial("SE1")
		cWhi := ".T."
	Endif
	
	If nConSuc == 1 // considerar sucursal 1 = Si, 2 = No
		cWhiSuc := 	"SE1->E1_FILIAL == xFilial('SE1')"
	Else
		cWhiSuc:= ".T."
	EndIf
 //

DbSelectArea("SE1")
SE1->(DbSetOrder(2)) //E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO     
If SE1->(DbSeek(cSeek))

	While(!SE1->(EOF()) .AND. &(cWhiSuc)  .AND.  &(cWhi ) )				
	
		IF SE1->E1_TIPO $ cTipos .AND. SE1->E1_SALDO > 0 .AND. SE1->E1_NUM <> ' ' .AND. SE1->E1_EMISSAO <= dDataRef
			If x > 1
				If  ( nItErro := oModelSE1:AddLine() ) <> x
				// Se por algum motivo o metodo AddLine() não consegue incluir a linha,
				// ele retorna a quantidade de linhas já
				// existem no grid. Se conseguir retorna a quantidade mais 1
					lRet    := .F.
					Exit
				EndIf
			EndIf
			//agrega los valores obtenidos de la DB a los campos del modelo SE1DETAIL
			For y := 1 to len(aAux) //campos
				If !(AllTrim(aAux[y][3]) $ cCampos) 
					oModelSE1:LoadValue(aAux[y][3] ,SE1->&(aAux[y][3]) )
					//oModelSE1:setValue(aAux[y][3] ,SE1->&(aAux[y][3]) )
				//ElseIf "E1_VLMOED" $ aAux[y][3] 
					//oModelSE1:LoadValue( "E1_VLMOED" + ALLTRIM(str(SE1->E1_MOEDA)), SE1->E1_VALOR)
				EndIf
				If AllTrim(aAux[y][3])== "RECNO"
					oModelSE1:LoadValue(  AllTrim(aAux[y][3]) ,SE1->(Recno()))
				EndIf
			
			Next
			x++
		
		EndIf
		SE1->(DbSkip())
	EndDo
	
EndIf
oModelSE1:GoLine(1)
oModelSE1:SetNoInsertLine( .T. )
oModelSE1:SetNoDeleteLine( .T. )

oView:Refresh()
RestArea(aArea)

CURSORARROW()

return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} FN887SALIM
Actualiza Valores del pie de página (Saldo por Moneda y Importe forma de cobro MN) cuando se borra o se restaura una línea en el Grid del Recibo
@param		Nenhum
@return	Nenhum
@author 	alfredo.medrano
@version	12.1.17 / Superior
@since		13/12/2017 
/*/
//-------------------------------------------------------------------
Function FN887SALIM()
	Local oView		:= FWViewActive()
	Local oModel    := FWModelActive()
	Local oModelSE1	:= oModel:GetModel( 'SE1DETAIL' )
	Local oModelSEL	:= oModel:GetModel( 'SELDETAIL' )
	Local nImport	:= 0
	Local nI		:= 0
	Local nX		:= 0
	Local aLnGrid	:={}
	Local aLnGrdBx	:={}
	Local nPos 		:= 0
	Local nPval 	:= 0
	Local nCls		:= 0
	Local cTipo		:= ""
	Local nTGrid	:= 0
	Local nMoedD   := 0
	Local nMoedTit := 1

	aItemImp := {}
	
	aLnGrid := aClone(oModelSEL:ACols)
	nPos 	:= aScan(oModelSEL:aHeader, { |x,y| x[2] == "EL_TIPODOC"	} )
	nPval	:= aScan(oModelSEL:aHeader, { |x,y| x[2] == "EL_VALOR"	} )
	nMoedD  := aScan(oModelSEL:aHeader, { |x,y| x[2] == "EL_MOEDA"	} )
	nTGrid 	:= len(aLnGrid)
		
	nRet	:= 0
	For nI := 1 To nTGrid
	
		If !oModelSEL:IsDeleted(nI)
			AADD(aLnGrdBx, {aLnGrid[nI,nPos]	,aLnGrid[nI,nPval],  aLnGrid[nI,nMoedD] })	
		EndIf
		
	Next nI
	
	nTGrid := len(aLnGrdBx)
	ASort(aLnGrdBx,,,{|x,y| x[1]> y[1]})
	For nI := 1 To nTGrid
		If cTipo != "" .AND. cTipo != aLnGrdBx[nI,1] //Tipo
			
			AADD(aItemImp, {cTipo,nImport})	
			nImport := 0
							
		EndIf
		
		
		For nX:=1 to nQtMoedas
			If aItemSal[nMoedTit][2]>0 .And. aItemSal[nX][2]>0 
				If val(aLnGrdBx[nI,3]) == nX
					nImport += aLnGrdBx[nI,2]*(aItemSal[nX][2]/aItemSal[nMoedTit][2])
				Endif
			Endif
		Next nX
		
		cTipo := aLnGrdBx[nI,1]	//tipo
		If nTGrid == nI
			AADD(aItemImp, {cTipo,nImport})
		EndIf
	Next nI
		
	oLbxFPMN:SetArray(aItemImp)
	oLbxFPMN:nAt := 1
	oLbxFPMN:bLine := bLinea
	oLbxFPMN:Refresh()
	fDescts()
	
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} fGridSalMon
Forma el grid de Saldo por Moneda ubicado en el pie de página
@param		oPanel - objeto de panel creado
@return		Nenhum
@author 	alfredo.medrano
@version	12.1.17 / Superior
@since		13/12/2017 
/*/
//-------------------------------------------------------------------
static Function fGridSalMon(oPanel)
	
	Local aCabec		:= {STR0019 , STR0020 , STR0021 , STR0022} //"Moneda","Tasa Moneda", "Recibido", "Saldo"
	
	If Len(aItemSal) < 1
		AADD(aItemSal,{" "," "," "," "} )
	Endif
	
	bLineaSal	:= { ||{aItemSal[oLbxSALM:nAT][1],;
	Transform(aItemSal[oLbxSALM:nAT][2],PesqPict("SM2","M2_MOEDA"+AllTrim(Str(oLbxSALM:nAT)),TamSx3("M2_MOEDA"+AllTrim(Str(oLbxSALM:nAT)))[1])),;
	Transform(aItemSal[oLbxSALM:nAT][3],PesqPict("SEL","EL_VALOR",TamSx3("EL_VALOR")[1],oLbxSALM:nAT)),;
	Transform(aItemSal[oLbxSALM:nAT][4],PesqPict("SEL","EL_VALOR",TamSx3("EL_VALOR")[1],oLbxSALM:nAT)) }}
	
	// 			TWBrowse(): New ( [ nRow], [ nCol], [ nWidth], [ nHeight], [ bLine], [ aHeaders], [ aColSizes], [ oDlg], [ cField], [ uValue1], [ uValue2], [ bChange], [ bLDblClick], [ bRClick], [ oFont], [ oCursor], [ nClrFore], [ nClrBack], [ cMsg], [ uParam20], [ cAlias], [ lPixel], [ bWhen], [ uParam24], [ bValid], [ lHScroll], [ lVScroll] )			
	oLbxSALM := TWBrowse():New(5,5,700,50,,aCabec,,oPanel,,,,,{|| EditCel() },,,,,,,.T.,,.T.,,.F.,,.T.,.T.) 

	oLbxSALM:SetArray( aItemSal ) 
	oLbxSALM:bLine := bLineaSal
		
Return NIL



//-------------------------------------------------------------------
/*/{Protheus.doc} fGridIFPMN
Permite modificar la tasa de la moneda del grid de Saldo por Moneda
@param		Nenhum
@return		Nenhum
@author 	alfredo.medrano
@version	12.1.17 / Superior
@since		13/12/2017 
/*/
//-------------------------------------------------------------------
static function EditCel() 
Local oModel 	:= FWModelActivate() 	
Local nOperation:= oModel:GetOperation()
If nOperation == 3
	lEditCell(@aItemSal,oLbxSALM,PesqPict("SM2","M2_MOEDA"+AllTrim(Str(oLbxSALM:nAT)),TamSx3("M2_MOEDA"+AllTrim(Str(oLbxSALM:nAT)))[1]),2)
	nTax++
	FN887SALIM()
EndIf
Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} fGridIFPMN
Forma el grid de Importe por Forma de cobro en MN ubicado en el pie de página
@param		Nenhum
@return		Nenhum
@author 	alfredo.medrano
@version	12.1.17 / Superior
@since		13/12/2017 
/*/
//-------------------------------------------------------------------
static Function fGridIFPMN(oPanel)
	
	Local aCabec	:= {STR0023 ,STR0024} //"Tipo","Importe"
	
	If Len(aItemImp) < 1
		AADD(aItemImp,{" "," " } )
	Endif
	
	bLinea	:= { ||{aItemImp[oLbxFPMN:nAT][1],;
	Transform(aItemImp[oLbxFPMN:nAT][2],PesqPict("SEL","EL_VALOR",TamSx3("EL_VALOR")[1],oLbxFPMN:nAT)) }}
	// 			TWBrowse(): New ( [ nRow], [ nCol], [ nWidth], [ nHeight], [ bLine], [ aHeaders], [ aColSizes], [ oDlg], [ cField], [ uValue1], [ uValue2], [ bChange], [ bLDblClick], [ bRClick], [ oFont], [ oCursor], [ nClrFore], [ nClrBack], [ cMsg], [ uParam20], [ cAlias], [ lPixel], [ bWhen], [ uParam24], [ bValid], [ lHScroll], [ lVScroll] )	
	oLbxFPMN := TWBrowse():New(5,5,700,50,,aCabec,,oPanel,,,,,,,,,,,,.F.,,.T.,,.F.,,.T.,.T.) 
	oLbxFPMN:SetArray( aItemImp ) 
	oLbxFPMN:bLine := bLinea
		
Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} FN887SER
Valida y genera la serie. Funcion utilizada en valid del campo FJT_SERIE 
@param		String - Serie
@return		Boolean
@author 	alfredo.medrano
@version	12.1.17 / Superior
@since		13/12/2017 
/*/
//-------------------------------------------------------------------
Function FN887SER(cSerie)
Local aArea 	:= getArea()
Local oModel   	:= FWModelActive()
Local oModelFJT	:= oModel:GetModel( 'FJTMASTER' )
Local aSerRec	:= {}
Local nOpcA    	:= 0    
Local lRet 		:= .T. 
Local cNewRec	:=	StrZero(1,TamSx3("EL_RECIBO")[1])
Local cRecibo 	:= ""

DbSelectArea("SX5")
SX5->(DbSetOrder(1))
If DbSeek( xFilial("SX5")+"RN"+cSerie )
	AADD( aSerRec,{ Padr( SX5->X5_CHAVE, 3 ), StrZero( Val( X5Descri() ),TamSX3("EL_RECIBO")[1] ) } )  
	cRecibo := aSerRec[1,2]
	cSerie  := aSerRec[1,1]
Else
	If Empty(cSerie)
		FJT->(DbSetOrder(1) ) //FJT_FILIAL+FJT_SERIE+FJT_RECIBO+FJT_VERSAO
		FJT->(MsSeek(xFilial()+cSerie))
		FJT->(DbSkip(-1))
		If FJT->FJT_FILIAL+FJT->FJT_SERIE==xFilial('FJT')+cSerie
			cNewRec	:=	Soma1(FJT->FJT_RECIBO)
		Endif	
		RecLock('SX5',.T.)
		Replace X5_FILIAL	With xFilial('SX5')
		Replace X5_TABELA 	With 'RN'
		Replace X5_DESCRI  	With cNewRec
		Replace X5_DESCENG 	With cNewRec
		Replace X5_DESCSPA 	With cNewRec
		MsUnLock()
		AADD( aSerRec,{ Padr( SX5->X5_CHAVE, 3 ), StrZero( Val( X5Descri() ),TamSX3("EL_RECIBO")[1] ) } )  
		cRecibo := aSerRec[1,2]
		cSerie  := aSerRec[1,1]
	Else
		Help( ,, STR0017 ,, STR0025 ,1, 0 )   // "Aviso" // "Serie invalida"
		
	   lRet := .F.
	Endif
EnDIf

oModelFJT:LoadValue('FJT_SERIE', cSerie)
oModelFJT:SetValue('FJT_RECIBO', cRecibo)
FN887REC(cRecibo)

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FN887REC
Valida el numero de Recibo. Funcion utilizada en valid del campo FJT_RECIBO 
@param		String - Numero Recibo
@return		boolean
@author 	alfredo.medrano
@version	12.1.17 / Superior
@since		13/12/2017 
/*/
//-------------------------------------------------------------------
Function FN887REC(cRecibo )
Local aArea := getArea()
Local lRet 	:= .T.   
Local cSerie := Space(TamSX3("FJT_SERIE")[1])                   
DEFAULT cRecibo := ""

If lMVSERREC
 cSerie := M->FJT_SERIE
EndIf

If Empty(cRecibo)
	lRet := .F.
Else
	DbSelectArea("FJT")
	FJT->(DbSetorder(1)) ////FJT_FILIAL+FJT_SERIE+FJT_RECIBO+FJT_VERSAO
	If FJT->(dbSeek(xFilial("FJT")+cSerie+cRecibo))
		Help( ,, STR0017 ,,STR0026  ,1, 0 )   // "Aviso" // "El Número del Recibo ya Existe "
		//Help(" ",1,"EXISTNUM")
		lRet := .F.
	EndIf
Endif
RestArea(aArea)		
Return(lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} SomaReceb
Suma todos los recibos
@param		oModel - Objeto del Modelo
@return		Array
@author 	alfredo.medrano
@version	12.1.17 / Superior
@since		13/12/2017 
/*/
//-------------------------------------------------------------------
Static Function SomaReceb(oModel)

	Local nX		:= 1
	Local nY		:= 1
	Local nPosMoed 	:= 0
	Local nPosVal 	:= 0
	Local nTGrid 	:= 0
	Local aLnGrid 	:= {}
	Local oModelSEL:= oModel:GetModel('SELDETAIL')
	Local anRec 	:= Array(nQtMoedas)
	Local anR 		:= Array(nQtMoedas)
	Local nMoedTit := 1

	aFill(anRec,0)
	aFill(anR,0)

	aLnGrid	:= aClone(oModelSEL:ACols)
	nPosMoed:= aScan(oModelSEL:aHeader, { |x,y| x[2] == "EL_MOEDA"	} )
	nPosVal	:= aScan(oModelSEL:aHeader, { |x,y| x[2] == "EL_VALOR"	} )
	nTGrid 	:= len(aLnGrid)
	
	For nX:=1 to nTGrid
	
		if !oModelSEL:IsDeleted(nX)		// Se o registro nao estiver deletado
			
			For nY:=1 to nQtMoedas
			
				If aItemSal[nMoedTit][2]>0 .And. aItemSal[nY][2]>0 
				
					If val(aLnGrid[nX][nPosMoed]) == nY
					
						IF Empty(aLnGrid[nX][nPosMoed]) .Or. Val(aLnGrid[nX][nPosMoed]) <= 1
							anRec[1] += aLnGrid[nX][nPosVal] //*(aItemSal[nY][2]/aItemSal[nMoedTit][2])
						Else
							anRec[Val(aLnGrid[nX][nPosMoed])]+=aLnGrid[nX][nPosVal] //*(aItemSal[nY][2]/aItemSal[nMoedTit][2])
						Endif
						
					Endif
					
				Endif
				
			Next nX
			
		Endif
		
	Next nX

Return(anRec)


//-------------------------------------------------------------------
/*/{Protheus.doc} SomaBaixa
Suma los valores de los documentos a ser compensados 
@param		oModel - Objeto del Modelo
@return		Array
@author 	alfredo.medrano
@version	12.1.17 / Superior
@since		13/12/2017 
/*/
//-------------------------------------------------------------------
Static Function SomaBaixa(oModel)

	Local nX:=1
	Local nPosCanc	:= 0
	Local nMoed		:= 0
	Local aLinSE1 	:= {}
	Local oModelSE1	:= oModel:GetModel('SE1DETAIL')
	Local oModelSEL	:= oModel:GetModel('SELDETAIL')
	Local anBaixa 	:= Array(nQtMoedas)
	Local anB		:= Array(nQtMoedas)
	Local nMoedS	:= Len(aCamp)
	
	AFill(anBaixa,0)
	AFill(anB,0)

	nPosCanc:= aScan(oModelSE1:aHeader, { |x,y| x[2] == "E1_CANCEL"	} )
	nPosTipo:= aScan(oModelSE1:aHeader, { |x,y| x[2] == "E1_TIPO"	} )
	
	oStruct := oModelSE1:GetStruct()
	aAux := oStruct:GetFields()
	aLinSE1 := aClone(oModelSE1:ACols)
	
	 //SUMA LOS VALORES DE LAS MONEDAS ASIGNADAS A UN MISMO DOCUMENTO
	For nX :=1 to LEN(aLinSE1)
		If oModelSE1:GetValue('OK', nX ) // Esta Marcado
			
			For nMoed:=1 To nMoedS
				If aLinSE1[nX][nPosTipo] $ MVRECANT + "/" + MV_CRNEG
					anBaixa[nMoed] -=  oModelSE1:GetValue('E1_VLMOED' + alltrim(str(nMoed)) , nX )
				Else
					anBaixa[nMoed] 	+= oModelSE1:GetValue('E1_VLMOED' + alltrim(str(nMoed)) , nX )
					anB[nMoed]		+= oModelSE1:GetValue('E1_VLMOED' + alltrim(str(nMoed)) , nX )
				Endif
			Next nMoed	
				
		Endif
	Next nX
	
Return(anBaixa)

//-------------------------------------------------------------------
/*/{Protheus.doc} FNA887Cob
Valida si el recibo pertenece a un cobrador 
@param		String - cTipo tipo Recibo
@return		boolean
@author 	alfredo.medrano
@version	12.1.17 / Superior
@since		13/12/2017 
/*/
//-------------------------------------------------------------------
Function FNA887Cob(cTipo)

Local aArea:=GetArea()  
Local oModel    := FWModelActive()
Local oModelFJT	:= oModel:GetModel('FJTMASTER')     
Local lRet		:= .F.
Local cRecComp  := ""
Local cCobrador := ""
Local cRecibo 	:= ""
Local cRecProv 	:= ""
Local cSerie	:= ""
//lMVSERREC // Usando serie nos recibos 

cCobrador:= oModelFJT:GetValue("FJT_COBRAD")
cRecibo	:= oModelFJT:GetValue("FJT_RECIBO")
cRecProv:= oModelFJT:GetValue("FJT_RECPRV")
cSerie 	:= IIf(lMVSERREC,oModelFJT:GetValue("FJT_SERIE") ,"")

If !Empty(cCobrador)
	DbSelectArea("SAQ")
	DbSetOrder(1)
	If dbSeek(xFilial("SAQ")+cCobrador) 
		nRecnoSAQ:=Recno() // Recno para identificar cobrador 
		If SAQ->AQ_TIPOREC=="3" .or. cTipo <> SAQ->AQ_TIPOREC .or. cTipo= "3"
			lRet:=.T.
		Else
			cRecComp	:= Iif(SAQ->AQ_TIPOREC =="1",cRecibo,cRecProv)
			cTipo 	:= SAQ->AQ_TIPOREC // Valida Tipo do Recibo do Cobrador  
			DbSelectArea("SEY")
			DbSetOrder(1)
			If dbSeek(xFilial("SEY")+cCobrador)      
				//So validar a serie quando é um recibo definitivo, provisorio nao tem serie
				While !EOF() .and. cCobrador == SEY->EY_COBRAD 	
					If SEY->EY_STATUS<>"2" .and. cTipo == SEY->EY_TIPOREC .and. ;
						cRecComp  >= SEY->EY_RECINI .and. cRecComp <= SEY->EY_RECFIN .and.;
						If(lMVSERREC .And. cTipo == '1', cSerie== SEY->EY_SERIE .Or. Empty(SEY->EY_SERIE),.T.)
						lRet:=.T.
						nRecno:=Recno() // Recno para identificar cobrador 
						Exit
					EndIf
					DbSkip()
				Enddo
		   EndIf
		   If !lRet
		   	HELP(" ",1,"A087NUMV")
		   EndIf
		EndIf
	Else
		Help(" ",1,"RECNO")
	EndIf
Else	
	lRet:=.T.
EndIf	
RestArea(aArea)
Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} FNA887Bco
Valida el banco 
@param		String - cTpVal L = Linea, Vacio = todas las lineas
@return		boolean
@author 	alfredo.medrano
@version	12.1.17 / Superior
@since		13/12/2017 
/*/
//-------------------------------------------------------------------
Function FNA887Bco(cTpVal)
Local aArea		:= GetArea()
Local lRet 		:= .T.
Local oView 	:= FWViewActive()  
Local oModel 	:= FWModelActivate() 
Local oModelSEL := oModel:GetModel('SELDETAIL')
Local nI		:= 1
Local cTipoDc	:= ""
Local cBanco 	:= ""
Local cAgenc 	:= ""
Local cCuent 	:= ""
default cTpVal := ""
//Validar o banco dependendo do tipo de titulo

SA6->(DbSelectArea("SA6"))
SA6->(DbSetOrder(1))//A6_FILIAL+A6_COD+A6_AGENCIA+A6_NUMCON

If cTpVal == "L" // validacion por Linea	
	cTipoDc := oModelSEL:GetValue("EL_TIPODOC")
	cBanco := oModelSEL:GetValue("EL_BANCO")
	cAgenc := oModelSEL:GetValue("EL_AGENCIA")
	cCuent := oModelSEL:GetValue("EL_CONTA")
	If cTipoDc $ cCredMed+"|"+cCredInm .and. ALLTRIM(cTipoDc) != "EF"
		If Empty(cBanco+cAgenc+cCuent) .Or. !SA6->(DbSeek(xFilial("SA6")+cBanco+cAgenc+cCuent))
			//oModelSEL:GoLine(nI)
			//Help("",1,"FA087BCO")  //"Caja no existente"
			oModel:SetErrorMessage('SELDETAIL', 'EL_BANCO' , 'SELDETAIL' , 'EL_BANCO' , "Banco", 'Banco Vacío', 'Informe el Banco')      
			lRet	:=	.F.
		Endif 
	EndIf

Else //validacion por todas la lineas de SEL

	For nI := 1 To oModelSEL:Length()
		cTipoDc := oModelSEL:GetValue("EL_TIPODOC", nI)
		cBanco := oModelSEL:GetValue("EL_BANCO"	,	nI)
		cAgenc := oModelSEL:GetValue("EL_AGENCIA",	nI)
		cCuent := oModelSEL:GetValue("EL_CONTA"	, 	nI)
		
		If cTipoDc $ cCredMed+"|"+cCredInm .and. ALLTRIM(cTipoDc) != "EF"
			If Empty(cBanco+cAgenc+cCuent) .Or. !SA6->(DbSeek(xFilial("SA6")+cBanco+cAgenc+cCuent))
				//oModelSEL:GoLine(nI)
				//Help("",1,"FA087BCO")  //"Caja no existente"
				oModel:SetErrorMessage('SELDETAIL', 'EL_BANCO' , 'SELDETAIL' , 'EL_BANCO' , "Banco", 'Banco Vacío', 'Informe el Banco')    
				lRet	:=	.F.
				Exit
			Endif 
		EndIf
	
	Next
EndIf
//oView:Refresh()
SA6->(dbCloseArea())		
RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} fLinDbSEL
Valida la modificación de los campos Tipo Abono en Cheque
@author alfredo.medrano
@param		oForm - objeto Grid, cFieldName - nombre del campo, nLineGrid - linea Grid, nLineModel - Linea de l modelo
@return		boolean
@since 11/12/2017
@version P12
/*/
//-------------------------------------------------------------------
static Function fLinDbSEL(oForm, cFieldName,nLineGrid,nLineModel)

	Local oModel 	:= FWModelActivate() 
	Local oModelSEL := oModel:GetModel('SELDETAIL')
	Local aCpsEdit:= "EL_NUMERO, EL_DTVCTO, EL_BCOCHQ, EL_AGECHQ, EL_CTACHQ, EL_ENDOSSA, EL_EMISREC, EL_CGC "
	Local cTPCRED	:= ""
	Local cTPODOC   := ""
	Local lRet	:=	.T.
	Local nOperation:= oModel:GetOperation()

	If  AllTrim(cFieldName) == "EL_TPCRED"	
		cTPCRED := oModelSEL:GetValue("EL_TPCRED")
		cTPODOC := oModelSEL:GetValue("EL_TIPODOC")
		If Empty(cTPCRED)
			Help( ,,STR0017 ,, STR0029 ,1, 0 )   // "Aviso" //"Por favor, complete el campo 'Tipo de documento' primero"
			lRet	:=	.F.
		ElseIf	!(cTPODOC $ cCredMed) .Or. (cTPODOC == "CHF")
			Help( ,, STR0017,,STR0027  ,1, 0 )   // "Aviso" // "Este campo esta disponible solamente para documentos de credito Aplazado"
			lRet	:=	.F.
			If (cTPODOC $ cCredInm) 
			    //Imediato
				oModelSEL:LoadValue("EL_TPCRED", "1" )
			Else          
				If (cTPODOC == "CHF") 
				    //Acreditacion
					oModelSEL:LoadValue("EL_TPCRED", "3" )
				Else
					//Fiscal
					oModelSEL:LoadValue("EL_TPCRED", "4" )
				EndIF
			Endif
		Endif
	Endif	
	
	If nOperation == 4 // actualiza cheque
		
		IF oModelSEL:getValue("EL_TIPODOC", nLineGrid)	!= "CH"
			Help( ,, STR0017,, STR0028  ,1, 0 )   // "Aviso" // "Solo se pueden editar documentos de tipo Cheque"
			return lRet := .F.		
		EndIf
		
		If !(cFieldName $ aCpsEdit)
			lRet := .F.		
		EndIf
		
	EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FN887GrTx
Asigna Valores a los campos de Moneda
@author alfredo.medrano
@param		Array - aTx contiene las monedas a editar
@return		Nenhum
@since 11/12/2017
@version P12
/*/
//-------------------------------------------------------------------
Function FN887GrTx( aTx )
Local nTx := 0

For nTx := 2 To Len(aTx) 
	If ( SEL->(FieldPos("EL_TXMOE"+StrZero(nTx,2))) > 0 )
		SEL->&("EL_TXMOE"+StrZero(nTx,2)) := aTx[nTx]
	Endif
Next nTx

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} FN887VlMoed
llena las monedas en el campo EL_MOEDA  
@author alfredo.medrano
@param		Nenhum
@return		Nenhum
@since 11/12/2017
@version P12
/*/
//-------------------------------------------------------------------
Function FN887VlMoed()
Local cCombo := ""
Local nX := 0

For nX	:=	1 To MoedFin()
	If (!Empty(GetMV("MV_MOEDA"+Alltrim(STR(nX)))))
		cCombo += Alltrim(STR(nX))+ "=" + GetMV("MV_MOEDA"+Alltrim(STR(nX))) + ";"
	Else
		Exit
	Endif
Next

cCombo := substr(cCombo,1, len(cCombo)-1) 

Return cCombo


//-------------------------------------------------------------------
/*/{Protheus.doc} FN887DEL
Borra un Recibo de cobro  
@author alfredo.medrano
@param		Nenhum
@return		Nenhum
@since 11/12/2017
@version P12
/*/
//-------------------------------------------------------------------
Function FN887DEL()
Local oModel 	:= FWModelActivate() 
Local cAlias		:= ""
Local cKeyImp		:= ""
Local cArquivo	:= ""
Local nHdlPrv		:= 0
Local nTotalLanc	:= 0
Local cLoteCom	:= ""
Local nLinha		:= 2
Local cPadrao		:= ""
Local lLanctOk	:= .F.
Local lLancPad70:= .F.
Local aFlagCTB	:= {}
Local lUsaFlag	:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/)
Local nOrdSE5		:= 0 //Usada para posicionar no indice E5_FILIAL+E5_PROCTRA
Local aTitRec		:= {}
Local aChaveCH	:= {}
Local aChaveRet := {}
Local nChaveCH	:= 0
Local cFilSEF		:= ""
Local cFilFRF		:= ""
Local cChaveCH	:= ""
Local nRegSM0 	:= SM0->(RecNo())
Local nRegAnt		:= SM0->(RecNo())
Local nOperation := oModel:GetOperation()
Local oModel
Local aDiario :={}                                           
Local cSerie	:=	""
Local cRecibo	:=	""
Local lSELComp := .F.
Local aPE846Del := {}
Local lDel      := .F.
Local oModelSEL := oModel:GetModel('SELDETAIL')

nRegSM0 := SM0->(Recno())
SA1->(DbSetOrder(1))

If nOperation == MODEL_OPERATION_DELETE 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Punto de Entrada para validar anulaciones/borrados                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	/*If ExistBlock('FIN846DEL')
		aPE846Del := ExecBlock("FIN846DEL", .F., .F., {FJT->FJT_RECIBO, FJT->FJT_SERIE, FJT->FJT_CANCEL, oModel})
		If ValType(aPE846Del) == "A" .And. Len(aPE846Del) == 4 
			If ValType(aPE846Del[1]) == "L"
				If !aPE846Del[1]
					oModel:SetErrorMessage('FINA887', '', 'FINA887', '', aPE846Del[2], aPE846Del[3], aPE846Del[4])    
					Return .F.
				EndIf
			Else
				lDel := .T.
			EndIf
		Else
			lDel := .T.
		EndIf
		If lDel
			oModel:SetErrorMessage('FINA887', '','FINA887', '', "FN887DEL", OemToAnsi(STR0057), OemToAnsi(STR0058))
			Return .F.
		EndIf
	Endif
	*/
	//+--------------------------------------------------------------------------------+
	//¦Chequeo que no se puedan cancelar recibos cuyos cheques no estan en Cartera     ¦
	//+--------------------------------------------------------------------------------+
	If FJT->FJT_CANCEL <> '1'
		// Posiciona Cliente - Sergio Camurca
		SA1->(DbSeek(xFilial("SA1")+FJT->FJT_CLIENT+FJT->FJT_LOJA))
		While SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpAnt .And. !lSELComp
			cFilAnt  := FWGETCODFILIAL
			nRegAnt	 := SM0->(RecNo())
			aChaveCH := {}
			DbSelectArea("SEL")
			SEL->(DbSetorder(8))//EL_FILIAL+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO
			DbSeek(FwxFilial("SEL")+FJT->FJT_SERIE+FJT->FJT_RECIBO)
			Do While FwxFilial("SEL")==EL_FILIAL .AND. FJT_RECIBO==EL_RECIBO .AND. FJT->FJT_SERIE==EL_SERIE
				If FJT->FJT_VERSAO == SEL->EL_VERSAO
					If !(Subs(EL_TIPODOC,1,2) $ "RG|RI|RB|RS|RM")
						
						SM0->(dbGoTo(nRegSM0))
						cFilAnt := SM0->M0_CODFIL
						F088AtuaSE1(FJT->FJT_SERIE,FJT->FJT_RECIBO)
						SM0->(dbGoTo(nRegAnt))
						cFilAnt := SM0->M0_CODFIL
						
					Endif
					
					IF !Empty(SEL->EL_COBRAD) .and. !(Alltrim(SEL->EL_TIPODOC) $"TB|RA")
						fa088Comis(FJT->FJT_SERIE,FJT->FJT_RECIBO)
					EndIf
					If ALLTRIM(SEL->EL_TIPODOC) == "CH"
						Aadd(aChaveRet,{SEL->EL_BCOCHQ,SEL->EL_AGECHQ,SEL->EL_CTACHQ,SEL->EL_PREFIXO,SEL->EL_NUMERO})
					Endif
				Endif
				RecLock("SEL",.F.)
				Replace EL_CANCEL With .T.
				MsUnLock()
				SEL->(DbSkip())
				lSELComp := IIF(POSICIONE("SX2",1,"SEL","X2_MODO")=="C",.T.,.F.)
			EndDo
			F088DelSE5(FJT->FJT_SERIE,FJT->FJT_RECIBO)
			F088DelRet(aTitRec, FJT->FJT_SERIE, FJT->FJT_RECIBO, FJT->FJT_CLIENT, FJT->FJT_LOJA)  // Borra todos los documentos relativos a Retenciones.
			F088DelNCC(FJT->FJT_SERIE,FJT->FJT_RECIBO,FJT->FJT_VERSAO)  // excluir as NCCs geradas a partir do recibo excluido
			SM0->(DbSkip())
		End
		//+--------------------------------------------------------------+
		//¦ Genera asiento contable.                                     ¦
		//+--------------------------------------------------------------+
		SM0->(dbGoTo(nRegSM0))
		cFilAnt := SM0->M0_CODFIL

		If lGeraLanc // .and. !__TTSInUse
			
			//+--------------------------------------------------------------+
			//¦ Posiciona numero do Lote para Lancamentos do Financeiro      ¦
			//+--------------------------------------------------------------+
			dbSelectArea("SX5")
			dbSeek(xFilial()+"09FIN")
			cLoteCom:=IIF(Found(),Trim(X5_DESCRI),"FIN")
			//nHdlPrv:=HeadProva(cLoteCom,"FINA088",Subs(cUsuario,7,6),@cArquivo)
			nHdlPrv := HeadProva( cLoteCom,;
			"FINA887",;
			Substr( cUsuario, 7, 6 ),;
			@cArquivo )
			
			If nHdlPrv <= 0
				Help(" ",1,"A100NOPROV")
			EndIf
		EndIf
		If nHdlPrv > 0 .and. lGeraLanc //.and. !__TTSInUse
			SEL->(DbSetOrder(8))
			SEL->(DbSeek(xFilial("SEL")+FJT->FJT_SERIE+FJT->FJT_RECIBO,.F.))
			Do while !SEL->(EOF()).And.SEL->EL_RECIBO==FJT_RECIBO .And. SEL->EL_SERIE == FJT->FJT_SERIE
				If UsaSeqCor()
					aDiario := {{"SEL",SEL->(recno()),SEL->EL_DIACTB,"EL_NODIA","EL_DIACTB"}}
				endif
				
				Do Case 
					Case SEL->EL_TIPODOC == "TB" .And. SEL->EL_TIPO $ MV_CRNEG+"/"+MVRECANT .And. VerPadrao("5BV")   //Titulo de Credito
						lLancPad70 := .T. 
						cPadrao := "5BV" 
					Case SEL->EL_TIPODOC == "TB" .And. !(SEL->EL_TIPO $ MV_CRNEG+"/"+MVRECANT) .And. VerPadrao("5BX") // Titulo de Debito
						lLancPad70 := .T.
						cPadrao := "5BX"			
					Case SEL->EL_TIPODOC == "RA" .And. VerPadrao("5BW")
						lLancPad70 := .T. 
						cPadrao := "5BW"
					Case SEL->EL_TIPODOC == "CH" .And. VerPadrao("5BY")
						lLancPad70 := .T.  
						cPadrao := "5BY"
					Case SEL->EL_TIPODOC == "DC" .And. VerPadrao("5BZ")
						lLancPad70 := .T.
						cPadrao := "5BZ"
					Case SEL->EL_TIPODOC == "EF" .And. VerPadrao("5C2")
						lLancPad70 := .T. 
						cPadrao := "5C2"
					Case SEL->EL_TIPODOC == "TF" .And. VerPadrao("5C1")
						lLancPad70 := .T.
						cPadrao := "5C1"
					Case SEL->EL_TIPODOC $ "RS/RL/RB/RI/RG/RR" .And. VerPadrao("5C3")
						lLancPad70 := .T.
						cPadrao := "5C3"
					Otherwise
						lLancPad70 := VerPadrao("576")
						cPadrao := "576"   
				EndCase				
				 
				If lLancPad70
					SA6->(DbsetOrder(1))
					SA6->(DbSeek(xFilial("SA6")+SEL->EL_BANCO+SEL->EL_AGENCIA+SEL->EL_CONTA,.F.))
					SE1->(DbsetOrder(2))
					SE1->(DbSeek(xFilial("SE1")+SEL->EL_CLIORIG+SEL->EL_LOJORIG+SEL->EL_PREFIXO+SEL->EL_NUMERO+SEL->EL_PARCELA+SEL->EL_TIPO,.F.))
					If SEL->EL_LA=="S"
						Do Case
							Case ( Alltrim(SEL->EL_TIPO) == Alltrim(GetSESnew("NCC")) )
								cAlias := "SF1"
							Case ( Alltrim(SEL->EL_TIPO) == Alltrim(GetSESnew("NDE")) )
								cAlias := "SF1"
							Otherwise
								cAlias := "SF2"
						EndCase
						cKeyImp := 	xFilial(cAlias)	+;
						SE1->E1_NUM		+;
						SE1->E1_PREFIXO	+;
						SE1->E1_CLIENTE	+;
						SE1->E1_LOJA
						If ( cAlias == "SF1" )
							cKeyImp += SE1->E1_TIPO
						Endif
						Posicione(cAlias,1,cKeyImp,"F"+SubStr(cAlias,3,1)+"_VALIMP1")
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil
							aAdd( aFlagCTB, {"EL_LA", "C", "SEL", SEL->( Recno() ), 0, 0, 0} )
						Else
							RecLock("SEL",.F.)
							Replace EL_LA With "C"
							MsUnLock()
						Endif
						
						nTotalLanc := nTotalLanc + DetProva( 	nHdlPrv,;
						cPadrao,;
						"FINA088",;
						cLoteCom,;
						nLinha,;
						/*lExecuta*/,;
						/*cCriterio*/,;
						/*lRateio*/,;
						/*cChaveBusca*/,;
						/*aCT5*/,;
						/*lPosiciona*/,;
						@aFlagCTB,;
						/*aTabRecOri*/,;
						/*aDadosProva*/ )
					Endif
					
				Endif
				
				SEL->(DbSkip())
			ENDDO
			If lLancPad70
			
				//+-----------------------------------------------------+
				//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
				//+-----------------------------------------------------+
				RodaProva(  nHdlPrv,;
				nTotalLanc)
				//+-----------------------------------------------------+
				//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
				//+-----------------------------------------------------+
				lLanctOk := cA100Incl( cArquivo,;
				nHdlPrv,;
				3,;
				cLoteCom,;
				lDigita,;
				lAglutina,;
				/*cOnLine*/,;
				/*dData*/,;
				/*dReproc*/,;
				@aFlagCTB,;
				/*aDadosProva*/,;
				aDiario )
				aFlagCTB := {}  // Limpa o coteudo apos a efetivacao do lancamento
				
				If !lLanctOk
					SEL->(DbSeek(xFilial("SEL")+FJT->FJT_SERIE+FJT->FJT_RECIBO))
					Do while FJT->FJT_RECIBO==SEL->EL_RECIBO .AND. FJT->FJT_SERIE==SEL->EL_SERIE .AND. SEL->(!EOF())
						RecLock("SEL",.F.)
						Replace SEL->EL_LA With "S"
						MsUnLock()
						SEL->(DbSkip())
					Enddo
				EndIf
			Endif
		Endif
		cSerie	:=	FJT->FJT_SERIE
		cRecibo	:=	FJT->FJT_RECIBO
		FJT->(DbSetOrder(1))
		If FJT->(MsSeek(xFilial("FJT")+cSerie+cRecibo))//FJT_FILIAL+FJT_SERIE+FJT_RECIBO+FJT_VERSAO
			While !FJT->(Eof()) .And. xFilial("FJT")+cSerie+cRecibo == FJT->(FJT_FILIAL+FJT_SERIE+FJT_RECIBO)
				RecLock('FJT',.F.)
				FJT_CANCEL	:=	'1'
				MsUnLock()                                                                               
				FJT->(dBsKIP())
			EndDo	
		EndIf
		/*
		Atualiza os arquivos de controle de cheques recebidos*/
		If !Empty(aChaveRet)
			cFilSEF := xFilial("SEF")
			cFilFRF := xFilial("FRF")
			For nChaveCH := 1 To Len(aChaveRet)
				/*
				apaga os registros do historico */
				If FRF->(dbSeek(cFilFRF + aChaveRet[nChaveCH,1] + aChaveRet[nChaveCH,2] + aChaveRet[nChaveCH,3] + aChaveRet[nChaveCH,4] + aChaveRet[nChaveCH,5]))
					While !FRF->(Eof()) .And. FRF->FRF_FILIAL == cFilFRF .And. FRF->FRF_BANCO == aChaveRet[nChaveCH,1]  .And. FRF->FRF_AGENCIA == aChaveRet[nChaveCH,2] ;
						.And. FRF->FRF_CONTA == aChaveRet[nChaveCH,3]  .And. FRF->FRF_PREFIX == aChaveRet[nChaveCH,4] .And. FRF->FRF_NUM == aChaveRet[nChaveCH,5]
						RecLock("FRF",.F.)
						FRF->(DbDelete())
						FRF->(MsUnLock())
						FRF->(dbSkip())
					EndDo
				Endif
				/*
				apaga o registro do cheque */
				cChaveCH := cFilSEF + aChaveRet[nChaveCH,1] + aChaveRet[nChaveCH,2] + aChaveRet[nChaveCH,3] + aChaveRet[nChaveCH,5]
				If SEF->(DbSeek(cChaveCH))
					RecLock("SEF",.F.)
					SEF->(DbDelete())
					SEF->(MsUnLock())
				Endif
			Next
		Endif
	
	Else
		f088NumPend(FJT->FJT_SERIE,FJT->FJT_RECIBO)
		dbSelectArea("SEL")
		DbSeek(xFilial("SEL")+FJT->FJT_SERIE+FJT->FJT_RECIBO)
		Do While xFilial("SEL")==SEL->EL_FILIAL .AND. FJT->FJT_RECIBO==SEL->EL_RECIBO .AND. FJT->FJT_SERIE==SEL->EL_SERIE
			RecLock("SEL",.F.)
			dbDelete()
			MsUnLock()
			SEL->(dbSkip())
		EndDo
		cSerie	:=	FJT->FJT_SERIE
		cRecibo	:=	FJT->FJT_RECIBO
		FJT->(DbSetOrder(1))
		FJT->(DbSeek(xFilial()+cSerie+cRecibo))
		While !FJT->(Eof()) .And. xFilial('FJT')+cSerie+cRecibo == FJT->(FJT_FILIAL+FJT_SERIE+FJT_RECIBO)
			RecLock('FJT',.F.)
			DbDelete()
			MsUnLock()
			FJT->(dBsKIP())
		EndDo	
	Endif
Endif


DbSelectArea("SEL")
DbSetOrder(1)
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} FN887VldNt
Valida la modalidad del documento en el campo FJT_NATURE 
@author alfredo.medrano
@param		Nenhum
@return		Nenhum
@since 11/12/2017
@version P12
/*/
//-------------------------------------------------------------------
Function FN887VldNt(cNatur)

	Local lRet := .T.
	Local lVazio := .T.
	
	DEFAULT cNatur := ""

	//294 - Natureza sintetica/Analitica
	If !(FinVldNat( lVazio, cNatur ))
		lRet := .F.
	Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ProxOrdem
Obtiene el ultimo orden de una tabla 
@author alfredo.medrano
@param		cTabla - string con nombre de tabla, cOrden string con el Orden 
@return		Nenhum
@since 11/12/2017
@version P12
/*/
//-------------------------------------------------------------------
Static Function ProxOrdem(cTabla,cOrden)

Local nProxOrdem:= 0
Local aAreaSX3  := SX3->(GetArea())
Local nOrden    := 0

Default cOrden	:= ""

// Verificando a ultima ordem utilizada
If  Empty(cOrden)
	dbSelectArea("SX3")
	dbSetOrder(1)
	If MsSeek(cTabla)
		Do While SX3->X3_ARQUIVO == cTabla  .And. !SX3->(Eof())
			cOrden := SX3->X3_ORDEM
			SX3->(dbSkip())
		Enddo
	Else
		cOrden := "00"
	EndIf
Endif

SX3->(RestArea(aAreaSX3))

nOrden    := RetAsc(cOrden,3,.F.)   //A0 -> 100
nProxOrdem:= VAL(nOrden)+ 1

Return nProxOrdem



//-------------------------------------------------------------------
/*/{Protheus.doc} MyFINA887

Função de exemplo para utilização da rotina automática de Recibos cobro.

@param		Nenhum

@return	Nenhum

@author 	Squad Innovacion / FIS
@version	12.1.17 / Superior
@since		13/12/2017 
/*/
//-------------------------------------------------------------------
/*
User Function MyFINA887()

Local aFJTAuto	:= {} 
Local aSELAuto	:= {} 
Local nOpcAuto	:= MODEL_OPERATION_INSERT
Local lRet		:= .T.

Private lMsErroAuto := .F.

lRet := RpcSetEnv("T1","D MG 01","Admin") 

If lRet 
	
	//----------------------------------
	// Dados de Recibo cobro (encabezado)
	//----------------------------------
	aAdd(aFJTAuto,{"FJT_RECIBO"		,"XBX139"				,Nil})

	
	//---------------------------------------------------------
	// Dados de detalle SEL
	//---------------------------------------------------------
	aAdd(aSELAuto,{"EL_RECIBO"	,30						,Nil})
	
	//------------------------------------
	// Chamada para cadastrar o cliente.
	//------------------------------------
	MSExecAuto({|a,b,c| CRMA980(a,b,c)}, aFJTAuto, nOpcAuto, aSELAuto) 
	 
	If lMsErroAuto	 
		lRet := lMsErroAuto	
	Else
		Conout("Recibo Incluido!")
	EndIf
	
EndIf

RpcClearEnv()
             
Return lRet
*/

            