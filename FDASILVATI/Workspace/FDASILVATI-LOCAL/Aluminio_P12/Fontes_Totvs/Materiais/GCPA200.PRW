#include "GCPA200.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "FWEVENTVIEWCONSTS.CH"

#DEFINE CRLF Chr(13)+Chr(10)


Static lCopia := .F.

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPA200
Cadastro de Edital
@author guilherme.pimentel
@since 03/07/13
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCPA200()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('CO1')
oBrowse:SetDescription(STR0001)//'Editais'
//Legendas
oBrowse:AddLegend( "CO1_STATUS=='1'", "GREEN"		, STR0002 	)//STR0002//"Edital Aberto"
oBrowse:AddLegend( "CO1_STATUS=='2'", "RED"			, STR0003 	)//STR0003//"Edital Encerrado"
oBrowse:AddLegend( "CO1_STATUS=='3'", "YELLOW"		, STR0004	)//STR0004//"Edital Remanescente"
oBrowse:AddLegend( "CO1_STATUS=='4'", "BLUE"		, STR0005	)//"Edital Impugnadoo"//"Edital Impugnado"
oBrowse:AddLegend( "CO1_STATUS=='5'", "BLACK"		, STR0006	)//STR0006//"Edital Fracassado"
oBrowse:AddLegend( "CO1_STATUS=='6'", "BROWN"		, STR0007 	)//STR0007//"Edital Obsoleto"
oBrowse:AddLegend( "CO1_STATUS=='7'", "LIGHTBLU"		, STR0120 	)//"Integração - Gestão de Certame"
oBrowse:Activate()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Função para criação do menu 

@author guilherme.pimentel
@since 06/09/2013
@version 1.0
@return aRotina 
/*/
//-------------------------------------------------------------------

Static Function MenuDef()
Local aRotina  := {}
Local aRotInc  := {}
Local aRotAnMe := {}

aAdd(aRotInc, {STR0008,'GCP200IncL', 0, 3})//STR0008//'Por Lote'
aAdd(aRotInc, {STR0009,'GCP200IncI', 0, 3})//STR0009//'Por Item'

aAdd(aRotAnMe,{STR0010 		,"GCPGeraAnl" ,0,2})//Visualizar//'Visualizar'
aAdd(aRotAnMe,{STR0012 		,"GCPGeraAnl" ,0,1})//Incluir
aAdd(aRotAnMe,{STR0011		,"GCPGeraAnl" ,0,4})//Alterar//'Alterar'
aAdd(aRotAnMe,{STR0013   	,"GCPGeraAnl" ,0,5})//Excluir

ADD OPTION aRotina TITLE STR0010 		ACTION 'GCP200VIS()' 			OPERATION 2 ACCESS 0
ADD OPTION aRotina TITLE STR0012    	ACTION aRotInc 					OPERATION 3 ACCESS 0//'Incluir'
ADD OPTION aRotina TITLE STR0011	  	ACTION 'GCP200ALT()'				OPERATION 4 ACCESS 0
ADD OPTION aRotina TITLE STR0013    	ACTION 'GCP200EXC()' 			OPERATION 5 ACCESS 0//'Excluir'
ADD OPTION aRotina TITLE STR0014   	ACTION 'VIEWDEF.GCPA200'			OPERATION 8 ACCESS 0//'Imprimir'
ADD OPTION aRotina TITLE STR0015		ACTION 'GCP200Cpy' 	   			OPERATION 9 ACCESS 0//'Copiar Edital'
ADD OPTION aRotina TITLE STR0016 		ACTION 'GCP200Doc'				OPERATION 4 ACCESS 0//'Conhecimento'
ADD OPTION aRotina TITLE STR0017  		ACTION 'GCP200PERM'				OPERATION 4 ACCESS 0 //'Andamento'
ADD OPTION aRotina TITLE STR0018 		ACTION 'GCPA200IP'				OPERATION 4 ACCESS 0 //'Impugnar'
ADD OPTION aRotina TITLE STR0198 		ACTION 'GCPA200QU'			OPERATION 4 ACCESS 0//'Questionamentos'
ADD OPTION aRotina TITLE STR0020 		ACTION 'GCP200REMA'				OPERATION 4 ACCESS 0//'Remanescente'
ADD OPTION aRotina TITLE STR0021		ACTION aRotAnMe   				OPERATION 6 ACCESS 0 //STR0021//'Gerar Analise'
ADD OPTION aRotina TITLE STR0022 		ACTION 'VIEWDEF.GCPA160'			OPERATION 2 ACCESS 0//'Etapas/Checklist'
ADD OPTION aRotina TITLE STR0189 		ACTION 'VIEWDEF.GCPA170'			OPERATION 2 ACCESS 0//'Histórico do Edital'
ADD OPTION aRotina TITLE STR0199		ACTION 'GCP200ERR()'			OPERATION 2 ACCESS 0//'Errata'
ADD OPTION aRotina TITLE STR0200		ACTION 'GCP200REV()'			OPERATION 2 ACCESS 0//'Revogar Edital'
ADD OPTION aRotina TITLE STR0201		ACTION 'A200MsgCN()'			OPERATION 2 ACCESS 0//'Resultado Compras Net'
ADD OPTION aRotina TITLE STR0202		ACTION 'GCPCNExcl()'			OPERATION 2 ACCESS 0//'Cancelar Int. Compras Net'

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author guilherme.pimentel

@since 06/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oModel
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruCO1 := FWFormStruct( 1,'CO1' )
Local oStruCO2 := FWFormStruct( 1,'CO2' )
Local oStruCO3 := FWFormStruct( 1,'CO3' )
Local oStruCP4 := FWFormStruct( 1,'CP4' )
Local oStruCP7 := FWFormStruct( 1,'CP7' )
Local oStruCOW := FWFormStruct( 1,'COW' )
Local oStruCN9 := FWFormStruct( 1,'CN9' )
Local oStruSC7 := FWFormStruct( 1,'SC7' )
Local oStruSC5 := FWFormStruct( 1,'SC5' )
Local oStruCO9 := FWFormStruct( 1,'CO9' )
Local oStruCO7 := FWFormStruct( 1,'CO7' )
Local oStruCPH := FWFormStruct( 1,'CPH' )
Local oStruCPI := FWFormStruct( 1,'CPI' )
Local oStruCPT	 := FWFormStruct( 1,'CPT' )
Local oStruCPV	 := FWFormStruct( 1,'CPV' )

Local lVenda	:= CO1->CO1_GERDOC == '2'

oStruCO2:AddField( ;                                                  
                        AllTrim('') , ; 			// [01] C Titulo do campo
                        AllTrim('') , ; 			// [02] C ToolTip do campo
                        'CO2_LEGEND' , ;               // [03] C identificador (ID) do Field
                        'C' , ;                     // [04] C Tipo do campo
                        50 , ;                      // [05] N Tamanho do campo
                        0 , ;                       // [06] N Decimal do campo
                        NIL , ;                     // [07] B Code-block de validação do campo
                        NIL , ;                     // [08] B Code-block de validação When do campo
                        NIL , ;                     // [09] A Lista de valores permitido do campo
                        NIL , ;                     // [10] L Indica se o campo tem preenchimento obrigatório
                        { || GCP200SetLeg('CO2_STATUS') } , ;  		// [11] B Code-block de inicializacao do campo
                        NIL , ;                     // [12] L Indica se trata de um campo chave
                        NIL , ;                     // [13] L Indica se o campo pode receber valor em uma operação de update.
                        .T. )                       // [14] L Indica se o campo é virtual

oStruCO3:AddField( ;                                                  
                        AllTrim('') , ; 			// [01] C Titulo do campo
                        AllTrim('') , ; 			// [02] C ToolTip do campo
                        'CO3_LEGEND' , ;               // [03] C identificador (ID) do Field
                        'C' , ;                     // [04] C Tipo do campo
                        50 , ;                      // [05] N Tamanho do campo
                        0 , ;                       // [06] N Decimal do campo
                        NIL , ;                     // [07] B Code-block de validação do campo
                        NIL , ;                     // [08] B Code-block de validação When do campo
                        NIL , ;                     // [09] A Lista de valores permitido do campo
                        NIL , ;                     // [10] L Indica se o campo tem preenchimento obrigatório
                        { || GCP200SetLeg('CO3_STATUS') } , ;  		// [11] B Code-block de inicializacao do campo
                        NIL , ;                     // [12] L Indica se trata de um campo chave
                        NIL , ;                     // [13] L Indica se o campo pode receber valor em uma operação de update.
                        .T. )                       // [14] L Indica se o campo é virtual

oModel := MPFormModel():New('GCPA200', {|oModel|GCP200PreV(oModel)}/*bPreValidacao*/, {|oModel|GCP200PVld(oModel)}/*bPosValidacao*/, {|oModel|GCP200Grv(oModel)}/*bCommit*/, /*bCancel*/ )
FWMemoVirtual( oStruCN9,{ { 'CN9_CODOBJ' , 'CN9_OBJCTO' } , { 'CN9_CODCLA' , 'CN9_ALTCLA' }, { 'CN9_CODJUS' , 'CN9_JUSTIF' }  } )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( 'CO1MASTER',/*cOwner*/, oStruCO1, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid( 'CO2DETAIL', 'CO1MASTER', oStruCO2, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid( 'CO9DETAIL', 'CO1MASTER', oStruCO9, /*bPreValidacao*/, {|oModel|A200PVlCO9(oModel)}/*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid( 'CO3DETAIL', 'CO2DETAIL', oStruCO3, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid( 'CO7DETAIL', 'CO1MASTER', oStruCO7, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
If !lCopia
	oModel:AddGrid( 'CP4DETAIL', 'CO2DETAIL', oStruCP4, {|oModelGrid,  nLine,cAction,  cField|PreValCP4(oModelGrid, nLine, cAction, cField)}, /*bPosValidacao*/, /*bCarga*/ )
	oModel:AddGrid( 'COWDETAIL', 'CO1MASTER', oStruCOW, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
	oModel:AddGrid( 'CN9DETAIL', 'CO1MASTER', oStruCN9, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
	If lVenda
		oModel:AddGrid( 'SC5DETAIL', 'CO1MASTER', oStruSC5, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
	Else
		oModel:AddGrid( 'SC7DETAIL', 'CO1MASTER', oStruSC7, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
	EndIf
	oModel:AddGrid( 'CP7DETAIL', 'CO1MASTER', oStruCP7, /*bPreValidacao*/, {|oModel|A200PVlCP7(oModel)}, /*bCarga*/ )
	oModel:AddGrid( 'CPHDETAIL', 'CO1MASTER', oStruCPH, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
	oModel:AddGrid( 'CPVDETAIL', 'CO1MASTER', oStruCPV, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
EndIf
oModel:AddGrid( 'CPIDETAIL', 'CO2DETAIL', oStruCPI, /*bPreValidacao*/, {|oModel|GCPXQtdLic('CPIDETAIL')}, /*bCarga*/ )
oModel:AddGrid( 'CPTDETAIL', 'CO2DETAIL', oStruCPT, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

oModel:SetRelation('CO2DETAIL', { {'CO2_FILIAL','xFilial("CO2")'},{ 'CO2_CODEDT', 'CO1_CODEDT' }, { 'CO2_NUMPRO', 'CO1_NUMPRO' } }, CO2->(IndexKey(2)) )
oModel:SetRelation('CO3DETAIL', { {'CO3_FILIAL','xFilial("CO3")'},{ 'CO3_CODEDT', 'CO1_CODEDT' }, { 'CO3_NUMPRO', 'CO1_NUMPRO' }, { 'CO3_CODPRO', 'CO2_CODPRO' } }, CO3->(IndexKey(3)) )
oModel:SetRelation('CO9DETAIL', { {'CO9_FILIAL','xFilial("CO9")'},{ 'CO9_CODEDT', 'CO1_CODEDT' }, { 'CO9_NUMPRO', 'CO1_NUMPRO' } }, CO9->(IndexKey(1)) )
oModel:SetRelation('CO7DETAIL', { {'CO7_FILIAL' ,'xFilial("CO7")'},{ 'CO7_CODEDT'  , 'CO1_CODEDT' }, { 'CO7_NUMPRO'  , 'CO1_NUMPRO' } }, CO7->(IndexKey(1)) )
oModel:SetRelation('CPIDETAIL', { {'CPI_FILIAL','xFilial("CPI")'},{ 'CPI_CODEDT', 'CO1_CODEDT' }, { 'CPI_NUMPRO', 'CO1_NUMPRO' }, { 'CPI_CODPRO', 'CO2_CODPRO' } }, CPI->(IndexKey(1)) )
oModel:SetRelation('CPTDETAIL', { {'CPT_FILIAL','xFilial("CPT")'},{ 'CPT_CODEDT', 'CO1_CODEDT' }, { 'CPT_NUMPRO', 'CO1_NUMPRO' }, { 'CPT_CODPRO', 'CO2_CODPRO' } }, CPT->(IndexKey(1)) )
If !lCopia
	oModel:SetRelation('CP4DETAIL', { {'CP4_FILIAL','xFilial("CP4")'},{ 'CP4_CODEDT', 'CO1_CODEDT' }, { 'CP4_NUMPRO', 'CO1_NUMPRO' }, { 'CP4_REVISA', 'CO1_REVISA' } ,{ 'CP4_CODPRO', 'CO2_CODPRO' } }, CP4->(IndexKey(1)) )
	oModel:SetRelation('COWDETAIL', { {'COW_FILIAL','xFilial("COW")'},{ 'COW_CODEDT', 'CO1_CODEDT' }, { 'COW_NUMPRO', 'CO1_NUMPRO' }, { 'COW_REVISA', 'CO1_REVISA' }, { 'COW_ETAPA', 'CO1_ETAPA' } }, COW->(IndexKey(1)) )
	oModel:SetRelation('CN9DETAIL', { {'CN9_FILIAL','xFilial("CN9")'},{ 'CN9_CODED' , 'CO1_CODEDT' }, { 'CN9_NUMPR' , 'CO1_NUMPRO' } }, CN9->(IndexKey(1)) )
	If lVenda
		oModel:SetRelation('SC5DETAIL', { {'C5_FILIAL' ,'xFilial("SC5")'},{ 'C5_CODED'  , 'CO1_CODEDT' }, { 'C5_NUMPR'  , 'CO1_NUMPRO' } }, SC5->(IndexKey(1)) )
	Else
		oModel:SetRelation('SC7DETAIL', { {'C7_FILIAL' ,'xFilial("SC7")'},{ 'C7_CODED'  , 'CO1_CODEDT' }, { 'C7_NUMPR'  , 'CO1_NUMPRO' } }, SC7->(IndexKey(1)) )
	EndIf
	oModel:SetRelation('CP7DETAIL', { {'CP7_FILIAL','xFilial("CP7")'},{ 'CP7_CODEDT', 'CO1_CODEDT' }, { 'CP7_NUMPRO', 'CO1_NUMPRO' } }, CP7->(IndexKey(1)) )
	oModel:SetRelation('CPHDETAIL', { {'CPH_FILIAL','xFilial("CPH")'},{ 'CPH_CODEDT', 'CO1_CODEDT' }, { 'CPH_NUMPRO', 'CO1_NUMPRO' } }, CPH->(IndexKey(1)) )	
	oModel:SetRelation('CPVDETAIL', { {'CPV_FILIAL','xFilial("CPV")'},{ 'CPV_CODEDT', 'CO1_CODEDT' }, { 'CPV_NUMPRO', 'CO1_NUMPRO' } }, CPV->(IndexKey(1)) )	
EndIf
// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( STR0001 )

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'CO1MASTER' ):SetDescription( STR0001 )

//Modelos de Preenchimento Não Obrigatorio
oModel:GetModel( 'CO3DETAIL' ):SetOptional(.T.)
oModel:GetModel( 'CO9DETAIL' ):SetOptional(.T.)
oModel:GetModel( 'CO7DETAIL' ):SetOptional(.T.)
oModel:GetModel( 'CPIDETAIL' ):SetOptional(.T.)
oModel:GetModel( 'CPTDETAIL' ):SetOptional(.T.)

If !lCopia
	oModel:GetModel( 'CP4DETAIL' ):SetOptional(.T.)
	oModel:GetModel( 'COWDETAIL' ):SetOptional(.T.)
	oModel:GetModel( 'CN9DETAIL' ):SetOptional(.T.)
	oModel:GetModel( 'CP7DETAIL' ):SetOptional(.T.)
	oModel:GetModel( 'CPHDETAIL' ):SetOptional(.T.)
	oModel:GetModel( 'CPVDETAIL' ):SetOptional(.T.)

	oModel:GetModel( 'CP4DETAIL' ):SetNoInsertLine(.T.)
	oModel:GetModel( 'CN9DETAIL' ):SetNoInsertLine(.T.)
	oModel:GetModel( 'CPHDETAIL' ):SetNoInsertLine(.T.)
	oModel:GetModel( 'COWDETAIL' ):SetNoInsertLine(.T.)
	
	oModel:GetModel( 'CN9DETAIL' ):SetNoUpdateLine(.T.)
	oModel:GetModel( 'CPHDETAIL' ):SetNoUpdateLine(.T.)
	
	oModel:GetModel( 'CN9DETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'CPHDETAIL' ):SetOnlyView(.T.)
	
	oModel:GetModel( 'COWDETAIL' ):SetNoDeleteLine(.T.)
	oModel:GetModel( 'CN9DETAIL' ):SetNoDeleteLine(.T.)
	oModel:GetModel( 'CPHDETAIL' ):SetNoDeleteLine(.T.)
	
	If lVenda
		oModel:GetModel( 'SC5DETAIL' ):SetOnlyView(.T.)
		oModel:GetModel( 'SC5DETAIL' ):SetNoUpdateLine(.T.)
		oModel:GetModel( 'SC5DETAIL' ):SetOptional(.T.)
		oModel:GetModel( 'SC5DETAIL' ):SetNoInsertLine(.T.)
	Else
		oModel:GetModel( 'SC7DETAIL' ):SetOnlyView(.T.)
		oModel:GetModel( 'SC7DETAIL' ):SetNoUpdateLine(.T.)
		oModel:GetModel( 'SC7DETAIL' ):SetOptional(.T.)
		oModel:GetModel( 'SC7DETAIL' ):SetNoInsertLine(.T.)
	EndIf
EndIf

oModel:GetModel("CO7DETAIL"):SetNoDeleteLine(.T.)
oModel:GetModel("CO7DETAIL"):SetNoUpdateLine(.T.)

oModel:GetModel('CO2DETAIL'):SetUniqueLine( { 'CO2_CODPRO' } )
oModel:GetModel('CO3DETAIL'):SetUniqueLine( { 'CO3_TIPO', 'CO3_CODIGO', 'CO3_LOJA' } )
oModel:GetModel('CO9DETAIL'):SetUniqueLine( { 'CO9_CODUSR'} )
oModel:GetModel('CPIDETAIL'):SetUniqueLine( { 'CPI_CODORG' } )
oModel:GetModel('CPTDETAIL'):SetUniqueLine( { 'CPT_CODMUN' } )

oModel:GetModel('CPIDETAIL'):SetLoadFilter({{'CPI_TIPO',"'1'",MVC_LOADFILTER_EQUAL}})

If CO1->CO1_ETAPA $ 'JP' .And.(CO1->CO1_MODISP $ '3|4')
	oModel:GetModel('CO3DETAIL'):SetLoadFilter({{'CO3_STATUS',"'2'",MVC_LOADFILTER_NOT_EQUAL}})
EndIf
oModel:SetActivate({|oModel| GCP200xAnl(oModel),GCP200Bloc(@oStruCO1)})
oModel:SetVldActive({|oModel| GCP200VldA(oModel)})

Return oModel 

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição da interface

@author guilherme.pimentel

@since 06/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel   := FWLoadModel( 'GCPA200' )
// Cria a estrutura a ser usada na View
Local oStruCO1 := FWFormStruct( 2, 'CO1', {|cCampo| !AllTrim(cCampo) $ "CO1_REVISA, CO1_REMAN, CO1_STATUS"} )
Local oStruCO2 := FWFormStruct( 2, 'CO2', {|cCampo| !(cCampo) 	      $ "CO2_CODEDT,CO2_NUMPRO,CO2_REVISA,CO2_LOTE  ,CO2_STATUS,CO2_SALDO ,CO2_ITEMCN"} )
Local oStruCO3 := FWFormStruct( 2, 'CO3', {|cCampo| !AllTrim(cCampo) $ "CO3_CODEDT, CO3_NUMPRO, CO3_CODPRO, CO3_REVISA, CO3_LOTE"} )
Local oStruCO9 := FWFormStruct( 2, 'CO9', {|cCampo| !AllTrim(cCampo) $ "CO9_CODEDT, CO9_NUMPRO"} )
Local oStruCP4 := FWFormStruct( 2, 'CP4', {|cCampo| !AllTrim(cCampo) $ "CP4_CODEDT, CP4_NUMPRO, CP4_REVISA, CP4_CODPRO, CP4_LOTE"} )
Local oStruCP7 := FWFormStruct( 2, 'CP7', {|cCampo| !AllTrim(cCampo) $ "CP7_CODEDT, CP7_NUMPRO, CP7_REVISA, CP7_USER, CP7_DATA, CP7_HORA"} )
Local oStruCOW := FWFormStruct( 2, 'COW', {|cCampo| !AllTrim(cCampo) $ "COW_CODEDT, COW_NUMPRO, COW_REVISA"} )
Local oStruCN9 := FWFormStruct( 2, 'CN9', {|cCampo| !AllTrim(cCampo) $ "CN9_CODED, CN9_NUMPR, CN9_CODJUS, CN9_CODCLA, CN9_OBJCTO"} )
Local oStruSC7 := FWFormStruct( 2, 'SC7', {|cCampo| !AllTrim(cCampo) $ "C7_CODED, C7_NUMPR"} )
Local oStruSC5 := FWFormStruct( 2, 'SC5', {|cCampo| !AllTrim(cCampo) $ "C5_CODED, C5_NUMPR"} )
Local oStruCPH := FWFormStruct( 2, 'CPH', {|cCampo| !AllTrim(cCampo) $ "CPH_CODEDT, CPH_NUMPRO, CPH_OBJETO, CPH_JUSTIF"} )
Local oStruCPI := FWFormStruct( 2, 'CPI', {|cCampo| !AllTrim(cCampo) $ "CPI_CODEDT, CPI_NUMPRO,CPI_QTDRES,CPI_QTDCON,CPI_SALDO,CPI_CODPRO,CPI_LOTE,CPI_TIPO"} )
Local oStruCPT := FWFormStruct( 2, 'CPT', {|cCampo| !AllTrim(cCampo) $ "CPT_CODEDT, CPT_NUMPRO, CPT_CODPRO, CPT_LOTE"} )
Local oStruCPV := FWFormStruct( 2, 'CPV', {|cCampo| !AllTrim(cCampo) $ "CPV_CODEDT, CPV_NUMPRO"} )

Local lVenda	:= CO1->CO1_GERDOC == '2'

Local oView

Local lInclui := IsInCallStack('GCP200IncI')

oStruCO2:AddField( ;                                                            // Ord. Tipo Desc.
                                               'CO2_LEGEND' , ;                    // [01] C Nome do Campo
                                               '00' , ;                         // [02] C Ordem
                                               AllTrim('') , ;				   	// [03] C Titulo do campo
                                               AllTrim( 'Teste Bitmap' ) , ;   	// [04] C Descrição do campo
                                               { 'teste bitmap' } , ;           // [05] A Array com Help
                                               'C' , ;                          // [06] C Tipo do campo
                                               '@BMP' , ;                       // [07] C Picture
                                               NIL , ;                          // [08] B Bloco de Picture Var
                                               '' , ;                           // [09] C Consulta F3
                                               .F. , ;                          // [10] L Indica se o campo é evitável
                                               NIL , ;                          // [11] C Pasta do campo
                                               NIL , ;                          // [12] C Agrupamento do campo
                                               NIL , ;                          // [13] A Lista de valores permitido do campo (Combo)
                                               NIL , ;                          // [14] N Tamanho Maximo da maior opção do combo
                                               NIL , ;                          // [15] C Inicializador de Browse
                                               .T. , ;                          // [16] L Indica se o campo é virtual
                                               NIL )                            // [17] C Picture Variável

oStruCO3:AddField( ;                                                            // Ord. Tipo Desc.
                                               'CO3_LEGEND' , ;                    // [01] C Nome do Campo
                                               '00' , ;                         // [02] C Ordem
                                               AllTrim('') , ;				   	// [03] C Titulo do campo
                                               AllTrim( 'Teste Bitmap' ) , ;   	// [04] C Descrição do campo
                                               { 'teste bitmap' } , ;           // [05] A Array com Help
                                               'C' , ;                          // [06] C Tipo do campo
                                               '@BMP' , ;                       // [07] C Picture
                                               NIL , ;                          // [08] B Bloco de Picture Var
                                               '' , ;                           // [09] C Consulta F3
                                               .F. , ;                          // [10] L Indica se o campo é evitável
                                               NIL , ;                          // [11] C Pasta do campo
                                               NIL , ;                          // [12] C Agrupamento do campo
                                               NIL , ;                          // [13] A Lista de valores permitido do campo (Combo)
                                               NIL , ;                          // [14] N Tamanho Maximo da maior opção do combo
                                               NIL , ;                          // [15] C Inicializador de Browse
                                               .T. , ;                          // [16] L Indica se o campo é virtual
                                               NIL )                            // [17] C Picture Variável

oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField('VIEW_CO1', oStruCO1,'CO1MASTER')
oView:AddGrid('VIEW_CO2' , oStruCO2,'CO2DETAIL') 
oView:AddGrid('VIEW_CO3' , oStruCO3,'CO3DETAIL')
oView:AddGrid('VIEW_CO9' , oStruCO9,'CO9DETAIL')
oView:AddGrid('VIEW_CPT' , oStruCPT,'CPTDETAIL')
If !lCopia
	oView:AddGrid('VIEW_CP4' , oStruCP4,'CP4DETAIL')
	if !lInclui	
	    oView:AddGrid('VIEW_COW' , oStruCOW,'COWDETAIL')
	EndIf    
	If lVenda
		oView:AddGrid('VIEW_SC5' , oStruSC5,'SC5DETAIL')
	Else
		oView:AddGrid('VIEW_SC7' , oStruSC7,'SC7DETAIL')
	EndIf
	oView:AddGrid('VIEW_CN9' , oStruCN9,'CN9DETAIL')
	oView:AddGrid('VIEW_CP7' , oStruCP7,'CP7DETAIL')
	oView:AddGrid('VIEW_CPH' , oStruCPH,'CPHDETAIL')
	oView:AddGrid('VIEW_CPV' , oStruCPV,'CPVDETAIL')
EndIf
oView:AddGrid('VIEW_CPI' , oStruCPI,'CPIDETAIL')

// Criar um "box" horizontal para receber algum elemento da view
// Box Principais
oView:CreateHorizontalBox( 'CO1'  , 37 )
oView:CreateHorizontalBox( 'MEIO' , 30)
oView:CreateHorizontalBox( 'BAIXO'  , 32)

//Box auxiliares
//FLD MEIO
oView:CreateFolder( 'FLDMEIO', 'MEIO')

oView:AddSheet('FLDMEIO','FLDPRODUTO','Produtos')
oView:AddSheet('FLDMEIO','FLDLOCAL','Locais de Entrega')
If !lCopia
	oView:AddSheet('FLDMEIO','FLDSOLIC',STR0023)//'Solicitações'
	oView:AddSheet('FLDMEIO','FLDDOC',STR0024)//'Documentos'
	oView:AddSheet('FLDMEIO','FLDIMPQUEST',STR0026)//'Impugnação / Questionamento'
	oView:AddSheet('FLDMEIO','FLDHISTERR',"Hitórico / Errata")//'Impugnação / Questionamento'
	if !lInclui
	    oView:AddSheet('FLDMEIO','FLDCHECKLIST','Checklist')
	EndIf    
EndIf
//oView:AddSheet('FLDMEIO','FLDSRP','Registro de Preço')
oView:AddSheet('FLDMEIO','FLDCOMISS',STR0025)//'Comissão Licitação'

// Sub pastas
If !lCopia
	oView:CreateHorizontalBox( 'DOCS', 100, , .F., 'FLDMEIO', 'FLDDOC')
	oView:CreateFolder( 'FLDDOCS', 	'DOCS' )
	oView:AddSheet('FLDDOCS','FLDATA','Ata')//'Ata'
	oView:AddSheet('FLDDOCS','FLDCONTRATO',STR0027)//'Contrato'
	oView:AddSheet('FLDDOCS','FLDPC', 'Pedidos')//STR0028)//'Pedido de Compra'
	oView:CreateHorizontalBox( 'CPH', 100, /*owner*/, /*lUsePixel*/, 'FLDDOCS', 'FLDATA')
	oView:CreateHorizontalBox( 'CN9', 100, /*owner*/, /*lUsePixel*/, 'FLDDOCS', 'FLDCONTRATO')
	If lVenda
		oView:CreateHorizontalBox( 'SC5', 100, /*owner*/, /*lUsePixel*/, 'FLDDOCS', 'FLDPC')
	Else
		oView:CreateHorizontalBox( 'SC7', 100, /*owner*/, /*lUsePixel*/, 'FLDDOCS', 'FLDPC')
	EndIf
	oView:CreateHorizontalBox( 'CP7', 100, /*owner*/, /*lUsePixel*/, 'FLDMEIO', 'FLDIMPQUEST')
	oView:CreateHorizontalBox( 'CPV', 100, /*owner*/, /*lUsePixel*/, 'FLDMEIO', 'FLDHISTERR')
	if !lInclui
	    oView:CreateHorizontalBox( 'COW', 100, /*owner*/, /*lUsePixel*/, 'FLDMEIO', 'FLDCHECKLIST')
	EndIf    
	oView:CreateHorizontalBox( 'CP4', 100, /*owner*/, /*lUsePixel*/, 'FLDMEIO', 'FLDSOLIC')
EndIf

//Box dos modelos
oView:CreateHorizontalBox( 'CO9', 100, /*owner*/, /*lUsePixel*/, 'FLDMEIO', 'FLDCOMISS')
oView:CreateHorizontalBox( 'CO2', 100, /*owner*/, /*lUsePixel*/, 'FLDMEIO', 'FLDPRODUTO')
oView:CreateHorizontalBox( 'CPT', 100, /*owner*/, /*lUsePixel*/, 'FLDMEIO', 'FLDLOCAL')
oView:CreateVerticalBox( 'BAIXOVERT', 100, 'BAIXO')


//FLD BAIXO
oView:CreateFolder( 'FLDBAIXO', 'BAIXO')

oView:AddSheet('FLDBAIXO','FLDLICITANTES','Licitantes')
oView:CreateVerticalBox( 'BAIXOESQ', 100,/*owner*/, /*lUsePixel*/, 'FLDBAIXO', 'FLDLICITANTES')
oView:CreateVerticalBox( 'BAIXODIR', 100,/*owner*/, .T. , 'FLDBAIXO', 'FLDLICITANTES')

oView:AddSheet('FLDBAIXO','FLDORGAOS','Orgãos Participantes')
oView:CreateHorizontalBox( 'CPI', 100, /*owner*/, /*lUsePixel*/, 'FLDBAIXO', 'FLDORGAOS')

oView:AddOtherObject("OTHER_PANEL", {|oPanel| GCPGrdOrd( oPanel, oView, 'CO3DETAIL', 'CO3_ITEM' )})

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView('VIEW_CO1','CO1')
oView:SetOwnerView('VIEW_CO2','CO2')
oView:SetOwnerView('VIEW_CPT','CPT')
oView:SetOwnerView('VIEW_CO3','BAIXOESQ')
oView:SetOwnerView("OTHER_PANEL",'BAIXODIR')
//oView:SetOwnerView('VIEW_CO3','BAIXO')
oView:SetOwnerView('VIEW_CO9','CO9')
If !lCopia
	oView:SetOwnerView('VIEW_CP4','CP4')
	if !lInclui 
	    oView:SetOwnerView('VIEW_COW','COW')   
	EndIf    
	oView:SetOwnerView('VIEW_CN9','CN9')
	If lVenda
		oView:SetOwnerView('VIEW_SC5','SC5')
	Else
		oView:SetOwnerView('VIEW_SC7','SC7')
	EndIf
	oView:SetOwnerView('VIEW_CP7','CP7')
	oView:AddIncrementField('VIEW_CP7' , 'CP7_ITEM' )
	oView:SetOwnerView('VIEW_CPV','CPV')
	oView:AddIncrementField('VIEW_CPV' , 'CPV_ITEM' )
	oView:SetOwnerView('VIEW_CPH','CPH')
EndIf
oView:SetOwnerView('VIEW_CPI','CPI')

// Campos incrementais
oView:AddIncrementField('VIEW_CO2' , 'CO2_ITEM' )
oView:AddIncrementField('VIEW_CO3' , 'CO3_ITEM' )
oView:AddIncrementField('VIEW_CO9' , 'CO9_ITEM' )

// Títulos
oView:EnableTitleView('VIEW_CO3' , STR0029 ) //'Licitantes'
oView:EnableTitleView('VIEW_CO2' , STR0030 )//'Produtos'
oView:EnableTitleView('VIEW_CO9' , STR0032 )//'Comissão de Licitação'
If !lCopia
	oView:EnableTitleView('VIEW_CP4' , STR0149 )//'Solicitações'
	if !lInclui
	    oView:EnableTitleView('VIEW_COW' , STR0033 )//'CheckList'
	EndIf  
	If lVenda
		oView:EnableTitleView('VIEW_SC5' , STR0150  )//'"PedidoS"
	Else
		oView:EnableTitleView('VIEW_SC7' , STR0150 )//"PedidoS"
	EndIf	
	oView:EnableTitleView('VIEW_CN9' , STR0035 )//'Contratos'
	oView:EnableTitleView('VIEW_CP7' , STR0031 )//'Impugnação \ Questionamento'
	oView:EnableTitleView('VIEW_CPV' , "Histórico / Errata" )//'Impugnação \ Questionamento'
	oView:EnableTitleView('VIEW_CPH' , STR0151 )//Ata
EndIf
oView:EnableTitleView('VIEW_CPI' , STR0152 )//'Orgãos Participantes'

//Bloqueia atualuaziar campos do checklist
If !lCopia
	oStruCOW:SetProperty('*', 	MVC_VIEW_CANCHANGE  ,.F.) //Desabilita os campos						
	oStruCOW:SetProperty('COW_CHKOK', 	MVC_VIEW_CANCHANGE  ,.T.)
EndIf

oStruCO3:SetProperty('CO3_PERCRJ', MVC_VIEW_CANCHANGE  ,.F.)
oStruCO3:SetProperty('CO3_VALRRJ', MVC_VIEW_CANCHANGE  ,.F.)

oView:AddUserButton(STR0149, 'CLIPS', {|oView|  GCP200CaSC(oModel)})//'Solicitações'
oView:AddUserButton(STR0036, 'CLIPS', {|oView|  GCP200Reg(oModel)})//STR0036//'Regras da licitação'
oView:AddUserButton(STR0037, 'CLIPS', {|oView|  A200Legend()})//'Legenda do produto/licitante'//'Legenda'

oView:SetCloseOnOK({||.T.})

oView:SetAfterViewActivate({||A200PFirst()} )
//oView:SetAfterViewActivate({|oModel|GCP200Leg(Nil,lCopia,.T.)} )

Return oView


Function GCP200LjPrt()

Return .T.

//-------------------------------------------------------------------
/*{Protheus.doc} GCP200VldF
Validacao do campo CO3_CODIGO, CO3_LOJA, COP_CODFOR e COP_LOJFOR

@author Alex Egydio
@since 10/09/2013
@version P11.90
*/
//-------------------------------------------------------------------

Function GCP200VldF(oModel)
Local lRet		:= .T.
Local cIdModel:= oModel:GetId()
Local cCodigo	:= ""
Local cLoja	:= ""
Local cTipo	:= ""
Local oMod		:= FwModelActive()
Local lVenda	:= .F.


If	cIdModel=="CO3DETAIL"
	cCodigo := oModel:GetValue('CO3_CODIGO')
	cLoja   := oModel:GetValue('CO3_LOJA')
	cTipo   := oModel:GetValue('CO3_TIPO')
	lVenda	 := oMod:GetModel("CO1MASTER"):GetValue("CO1_GERDOC") == "2"	
ElseIf cIdModel=="COP_DETAIL"
	cCodigo := oModel:GetValue('COP_CODFOR')
	cLoja   := oModel:GetValue('COP_LOJFOR')
	cTipo   := oModel:GetValue('COP_TIPO')
EndIf

If	cTipo == "1"	//-- pre-licitante
	CO6->(DbSetOrder(1))
	lRet := CO6->(DbSeek(xFilial("CO6")+cCodigo+ RTrim(cLoja)))
	If	lRet
			If lVenda
				SA1->(DbSetOrder(1))
				If	SA1->(DbSeek(xFilial("SA1")+CO6->CO6_FORNEC+CO6->CO6_LOJFOR))
					Help("",1,"GCP100CLI") //"Cliente já cadastrado na tabela de Clientes"
					lRet := .F.
				ElseIf CO6->CO6_TIPO=="F"
					Help("",1,"GCP100PARTF") //"Pré-Licitante cadastrado como Fornecedor     
					lRet := .F.
				EndIf
			Else
				SA2->(DbSetOrder(1))
				If	SA2->(DbSeek(xFilial("SA2")+CO6->CO6_FORNEC+CO6->CO6_LOJFOR))
					Help("",1,"GCP100FORC")   //"Fornecedor já cadastrado na tabela de Fornecedores"
					lRet := .F.
				ElseIf CO6->CO6_TIPO=="C"
					Help("",1,"GCP100PART") //"Este participante está cadastrado como cliente."      
					lRet := .F.
				EndIf
			EndIf

			If	lRet.AND.!Empty(cLoja)
				If	cLoja==CO6->CO6_LOJFOR
					If	cIdModel=="CO3DETAIL"
						oModel:SetValue('CO3_NOME',CO6->CO6_NOME)
					ElseIf cIdModel=="COP_DETAIL"
						oModel:SetValue('COP_NOMFOR',CO6->CO6_NOME)
					EndIf
				Else
					Help("",1,"GCP100PLOJ") //"Loja do participante invalida
					lRet := .F.
				EndIf
			EndIf

		 
	Else
		Help("",1,"GCP02PART") //"Participante não cadastrado"
	EndIf
ElseIf cTipo == "2"	//-- licitante
	If lVenda
		SA1->(DbSetOrder(1))
		lRet := SA1->(DbSeek(xFilial("SA1")+cCodigo+AllTrim(cLoja)))
		If lRet .And. SA1->A1_MSBLQL == '1'
			lRet := .F.
			Help("",1,"REGBLOQ")
		ElseIf	lRet .And. cIdModel=="CO3DETAIL"
			oModel:SetValue('CO3_NOME',SA1->A1_NOME)
		Else
			Help("",1,"GCP02CLIENT") //"Cliente não cadastrado"
		EndIf	
	Else
		SA2->(DbSetOrder(1))
		lRet := SA2->(DbSeek(xFilial("SA2")+cCodigo+AllTrim(cLoja)))
		If lRet .And. SA2->A2_MSBLQL == '1'
			lRet := .F.
			Help("",1,"REGBLOQ")
		ElseIf	lRet
			If	cIdModel=="CO3DETAIL"
				oModel:SetValue('CO3_NOME',SA2->A2_NOME)
			ElseIf cIdModel=="COP_DETAIL"
				oModel:SetValue('COP_NOMFOR',SA2->A2_NOME)
			EndIf
		Else
			Help("",1,"GCP02FORC") //"Fornecedor não cadastrado"
		EndIf
	EndIf
EndIf


If lRet .And. cIdModel # "COP_DETAIL"
	GCPXStaCO3(oModel,.F.)
EndIf

Return(lRet)

//-------------------------------------------------------------------
/*{Protheus.doc} GCP200VlNPro
Validacao do campo CO1_NUMPRO

@author Alex Egydio
@since 10/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCP200VlNPro()
Local oModel := FWModelActive()
Local cCodEdt:= ""
Local cNumPro:= ""
Local lRet   := .F.

cCodEdt := oModel:GetValue("CO1MASTER","CO1_CODEDT")
cNumPro := oModel:GetValue("CO1MASTER","CO1_NUMPRO")
cNumPro := PadL(AllTrim(cNumPro),Len(CO1->CO1_NUMPRO),"0")

oModel:SetValue("CO1MASTER","CO1_NUMPRO",cNumPro)
lRet := ExistChav("CO1",cCodEdt+cNumPro)

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200CaSC(oModel)
Rotina que carrega as Solicitações de Compra.

@author alexandre.gimenez
@param oModel
@since 11/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GCP200CaSC(oModel)
Local aSolComp	:= {}
Local aSCs			:= {}
Local aHeader		:= {}
Local lUsaLote	:= oModel:GetId() == 'GCPA201'
Local lVenda		:= oModel:GetModel("CO1MASTER"):GetValue("CO1_GERDOC") == "2"
Local lPublic		:= !Empty(dtos(oModel:GetValue("CO1MASTER","CO1_DTPUBL"))) 

If lPublic
	Help("",1,"A200Public")//"O edital já foi publicado, esta funcionalidade esta desativada!"
ElseIf lVenda
	Help("",1,"A120Venda") //"Edital que gera documento de venda, não pode carregar solicitação de compra."
ElseIf IsInCallStack("GCP200Cpy")
	Help("",1,"A120Copy") //"Esta Funcionalida é desativada durante a copia do edital."
Else
	If lUsaLote
		aSCs := GCPSCS(oModel,'CO2DETAIL', 'CP4DETAIL', 'CP4_NUMSC', 'CP4_ITEMSC', 'CP3DETAIL')
	Else
		aSCs := GCPSCS(oModel,'CO2DETAIL', 'CP4DETAIL', 'CP4_NUMSC', 'CP4_ITEMSC')
	EndIf
	aSolComp := GCPSelSC(,,,,,,aSCs, , @aHeader)
	
	If Len(aSolComp) > 0
		GCPCadProd(@oModel, aSolComp, @aHeader,"CO2","CP4","CP3DETAIL","CP3")
	EndIf		
EndIf			       
Return

//-------------------------------------------------------------------
/*{Protheus.doc} GCP200PVld
Pos validacao da rotina GCPA200

@author Alex Egydio
@since 10/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCP200PVld(oModel)
Local lRet			:= .T.
Local oModelCO1 	:= oModel:GetModel("CO1MASTER")
Local oModelCO2 	:= oModel:GetModel("CO2DETAIL")
Local oModelCO3 	:= oModel:GetModel('CO3DETAIL')
Local oModelCOW 	:= oModel:GetModel('COWDETAIL')
Local n1Cnt		:= 0
Local nTotEdt		:= 0
Local cEtapa		:= ""
Local cUser		:= Alltrim(RetCodUsr())
Local cModali		:= oModel:GetValue("CO1MASTER","CO1_MODALI")
Local cTipo		:= ""
Local aGrp			:= UsrRetGrp()
Local aSaveLines	:= FWSaveRows()
Local cMsg			:= ""
Local lIntegDef	:=  a200AllowIt()

cEtapa := oModel:GetValue("CO1MASTER","CO1_ETAPA")

nTotEdt := GCPSUMEDT()

//Tratamento para as dispensas onde pode exceder até 10% do limite segundo a lei
If (oModelCO1:GetValue('CO1_LEI') == '1') .And. (Trim(oModelCO1:GetValue('CO1_ARTIGO')) == '24')
	If ((Trim(oModelCO1:GetValue('CO1_PARAG')) == 'I' ) .And. (oModelCO1:GetValue('CO1_ESPECI') == '1')) .Or. ; 
		((Trim(oModelCO1:GetValue('CO1_PARAG')) == 'II') .And. (oModelCO1:GetValue('CO1_ESPECI') == '2')) 
		nTotEdt := nTotEdt * 0.9
	EndIf
EndIf

If lRet
	lRet := GCPA018Lim(oModelCO1:GetValue("CO1_REGRA"),oModelCO1:GetValue("CO1_ESPECI"),oModelCO1:GetValue("CO1_MODALI"),nTotEdt)
EndIf

If lRet
	lRet:=A200VldTip()
EndIf

If	lRet
	lRet := GCP200Ipg(oModel)
EndIf

If	lRet
	lRet := GCP200Qus(oModel)
EndIf


If 	lRet
	//-- Andamento
	If IsInCallStack("GCP200PERM")
		//-- Verifica se ha lotes e/ou produtos validos para o andamento
		lRet := GCPXAndOk(oModel)
		
		//-- Verifica se o usuario tem permissao para efetuar o andamento da etapa
		If lRet
			lRet := GCP110Perm(cUser, aGrp, cEtapa)
		EndIf

		//-- Verifica se há questionamentos não respondidos
		If lRet
			lRet := A200VldQst(oModel)
		EndIf
		
		//-- Verifica se ha checklist obrigatorio e se o mesmo foi respondido
		If	lRet
			For n1Cnt := 1 To oModelCOW:Length()
				oModelCOW:GoLine( n1Cnt )
				If	!oModelCOW:IsDeleted()

					//-- Lei 8.666/93 Art. 18 concorrência para a venda de bens imóveis
					If	oModelCO1:GetValue("CO1_ETAPA") == "HA" .And. oModelCOW:GetValue("COW_CHKLT")=="VBI" .And. oModelCOW:GetValue("COW_CHKIT")=="001"
						If	GCPVlrImov(oModel,.T.) > 0
							oModelCOW:LoadValue("COW_CHKOK",.T.)
						EndIf
					EndIf

					If	oModelCOW:GetValue("COW_OBRIGA")=="1" .And. !oModelCOW:GetValue("COW_CHKOK")
						Help("",1,"OBRIGAT2",,CRLF+STR0039+CRLF+STR0040+AllTrim(Str(n1Cnt)),4,1)//"Checklist obrigatório"//"Linha: "
						lRet := .F.
						Exit
					EndIf
					If	oModelCO1:GetValue("CO1_MODALI") == "RD" .And.oModelCO1:GetValue("CO1_ETAPA") == "ED" .And.(oModelCO1:GetValue("CO1_REGEXE") == "2" .or.oModelCO1:GetValue("CO1_REGEXE") == "3" ) .And. !oModelCOW:GetValue("COW_CHKOK")
							Help("",1,"A200RegEx",,CRLF+STR0039+CRLF+STR0040+AllTrim(Str(n1Cnt)),4,1)//Caso o Regime de Execução seja Empreitada por Preço Unitário ou Tarefa//"Checklist obrigatório"//"Linha: "
							lRet := .F.
							Exit
					EndIf
				EndIf
			Next
		EndIf

		//-- Verifica se esta efetuando o andamento no prazo
		If	lRet
			lRet := A200VldPrz(oModel)
		EndIf
		
		//-- Publicacao
		If	lRet .And. cEtapa == "PB"
			//-- Obriga informar data e canal de publicacao
			lRet := GCPChkData(oModel:GetValue("CO1MASTER","CO1_DTPUBL"),,cEtapa,oModel:GetValue("CO1MASTER","CO1_DTABER"),oModel:GetValue("CO1MASTER","CO1_TPPRAZ"),oModel:GetValue("CO1MASTER","CO1_PRAZO"))
			If	lRet
				If cModali <> "DL" .And. cTipo <> "IN"
					If Empty(oModel:GetValue("CO1MASTER","CO1_DATARP")) .Or. Empty(oModel:GetValue("CO1MASTER","CO1_HORARP"))
						Help("",1,"A200DTOBRIGAT") // É necessario que seja informado a data de publicação e hora do edital.
					EndIf			
				EndIf
				If	Empty(oModel:GetValue("CO1MASTER","CO1_CNPUBL"))
					Help("",1,"A200CnPubl")//"Informe o canal de Publicação!"
					lRet := .F.				
				ElseIf oModel:GetValue("CO1MASTER","CO1_DTPUBL") > oModel:GetValue("CO1MASTER","CO1_DATARP")
					lRet := .F.
					Help("",1,"A200RecebPro") // A data de publicação é maior que a data de recebimento das popostas.
				ElseIf Empty(oModel:GetValue("CO1MASTER","CO1_PRAZO")) .Or. Empty(oModel:GetValue("CO1MASTER","CO1_TPPRAZ"))
					Help("",1,"GPCA200VldV")//Prazo invalido. Deverá ser maior que um mês(30 dias).
				EndIf					
			EndIf
			//-------------------------------------------------
			// Verifica se será gerado pedido de venda
			// e obrigado informar condição de pagamento
			//-------------------------------------------------
			If lRet .And. oModel:GetValue("CO1MASTER","CO1_GERDOC") == "2" 
				lRet := !Empty(oModel:GetValue("CO1MASTER","CO1_CONDPG"))
				If !lRet
					Help("",1,"a200CondPg") // "Por favor informe uma condição de pagamento para o edital"
				EndIf
			EndIf
			
			//----------------------------------
			// Verifica se Pregao eletronico
			// e pre fornecedores
			//-----------------------------------
			If lIntegDef .And. oModel:GetModel("CO1MASTER"):GetValue("CO1_MODALI") == "PG"  .And. ;
				oModel:GetModel("CO1MASTER"):GetValue("CO1_FORMRL") == "1" .And. oModel:GetModel("CO1MASTER"):GetValue("CO1_INTEGR") == "1" ;
				.And. a200PreFor(oModel)
				If !(MSGYESNO(STR0121,STR0122)) //"Existem Pre-Fornecedores no Edital, os mesmos não serão enviados para a integração. Deseja continuar?" # "Atenção"
					lRet := .F.
				EndIf				
			EndIf		
			//----------------------------------
			// Verifica o Prazo de vigência
			//-----------------------------------
				
		EndIf

		//-- Julgamento das Propostas
		If	lRet .And. cEtapa == "JP"

			//-- Valida margem de preferencia
			lRet:=A200VForEs(oModel)
			
			//-- Valida melhor oferta, caso o ganhador nao ofereca a melhor oferta, obriga informar uma justificativa			
			If	lRet
				lRet := GP200Lance(oModel)
			EndIf
			
		EndIf
		
		If	lRet
			If	cEtapa $ "JP|AD"
				//-- Valida a habilitacao do fornecedor
				lRet := A200VldFor(oModelCO3)
				
				//-- Verifica se a data de vigência da habilitração respeita o Art. 32 da Lei 8.666
				If	lRet
					lRet := GCPAVigCO3(oModelCO3)
				EndIf
				
				If !lRet
					lRet:=MSGYESNO(STR0042,"Atenção")//"Existem fornecedores inabilitados no cadastro, deseja continuar mesmo assim? "
				Endif
			EndIf
		EndIf

		//-- Adjudicacao
		If	lRet .And. cEtapa == "AD"
			//-- Gerar os documentos
			lRet := A200GerDoc(oModel,@cMsg)
			If !lRet .and. !Empty(cMsg)
				Help("",1,"Atenção",,cMsg,4,1)
			EndIf							
		Endif
		//-- Remanescente
		If	lRet .And. cEtapa == "RM"
			lRet := A200RemGrv(oModel)		
		EndIf
		//-- Obriga informar uma observacao caso o fornecedor esteja revogado ou anulado
		If	lRet
			lRet:=A200VldObs(oModelCO3)
		Endif
			
	ElseIf IsInCallStack("GCP200REMA")
		//REMANESCENTE
		If cEtapa == "RM"
			lRet := A200RemGrv(oModel)		
		EndIf

	ElseIf	oModel:GetOperation()==MODEL_OPERATION_DELETE .And. !Empty(oModel:GetValue("CO1MASTER","CO1_DTPUBL"))
		Help("",1,"A200Public")//"O edital já foi publicado, esta funcionalidade esta desativada!"
		lRet := .F.
	
	EndIf
	
	If (oModel:GetOperation()==MODEL_OPERATION_INSERT .Or. oModel:GetOperation()==MODEL_OPERATION_UPDATE) .And. lRet 
		If	Empty(oModel:GetValue("CO1MASTER","CO1_CODORG")) .And. (oModel:GetValue("CO1MASTER","CO1_COPC") == '3')
			Help("",1,"A200Orgao")//Caso o documento gerado seja Ata de Registro de Preço é obrigatório informar o órgão.
			lRet := .F.
		EndIf
		
		If !(oModel:GetValue('CO1MASTER','CO1_DATARP')>= (oModel:GetValue('CO1MASTER','CO1_DTABER') + 20)) 
		  Help("",1, 'A200Data') // A data de recebimento deverá ser no mínimo 20 dias maior que a data de abertura.
		  lRet := .F.	
		EndIf
		
		If lRet .And. (oModel:GetValue("CO1MASTER","CO1_COPC") == '3') .And. (oModel:GetValue("CO1MASTER","CO1_ETAPA") == 'HO')
			lRet := A200VldPar(oModel)
			If lRet
				lRet :=A200ParQtd(oModel) 
			EndIf
		EndIf	
		
		//Validação das modalidades DL e IN para obrigatoriedade da inclusão de artigo e parágrafo
		If oModel:GetValue("CO1MASTER", "CO1_MODALI") $ "DL|IN"
			If Empty( oModel:GetValue("CO1MASTER", "CO1_ARTIGO") ) .Or. Empty( oModel:GetValue("CO1MASTER", "CO1_PARAG") ) 
				Help("", 1, "Atenção", , "Para as modalidades DL(Dispensavel à Licitação) e IN(Inexigível à licitação), devem ter obrigatoriamente uma Lei e consequentemente um artigo e um parágrafo.", 4, 1)
				//Help("", 1, 'A200Lei') // Para as modalidades DL(Dispensavel à Licitação) e IN(Inexigível à licitação), devem ter obrigatoriamente uma Lei e consequentemente um artigo e um parágrafo.
				lRet := .F.
			EndIf
		EndIf
		
		If lRet
		  lRet := GPCA200VldV()
		EndIf	
		
		If lRet
		  lRet := A200VldVlp() 
		EndIf
			
		/*If lRet .And. oModel:GetModel('CO9DETAIL'):Length(.T.) < 3
			lRet := .F.
			Help("",1,"Atenção",,"É necessário que a comissão tenha no mínimo três membros.",4,1)
		EndIf*/			
	Endif
	
EndIf	

FWRestRows( aSaveLines )

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200xAnl(oModel)
Função executada na ativação do Model

@author Matheus Lando Raimundo
@since 26/09/2013
@version P11
/*/
//-------------------------------------------------------------------
Function GCP200xAnl(oModel)
Local aSaveLines	:= FWSaveRows()
Local lUsaLote	:= oModel:GetId() == 'GCPA201'
Local oModProd	:= IIF(lUsaLote,oModel:GetModel("CP3DETAIL"),oModel:GetModel("CO2DETAIL"))
Local oModLic		:= oModel:getModel('CO3DETAIL')
Local nX			:= 0
Local cCodEdt	:= oModel:GetValue("CO1MASTER","CO1_CODEDT")
Local cNumPro	:= oModel:GetValue("CO1MASTER","CO1_NUMPRO")
Local cRevisa	:= oModel:GetValue("CO1MASTER","CO1_REVISA")
Local cEtapa	:= oModel:GetValue("CO1MASTER","CO1_ETAPA")
Local oModCO1 := oModel:GetModel('CO1MASTER')

GCP200Act(oModel)

If FunName() = 'GCPA100'
	GCP200CabA(oModel)
	If lUsaLote
		GCP200LteA(oModel)
	Else
		GCP200PrdA(oModel)
	EndIf
EndIf	



If IsInCallStack("GCP200PERM")

	If oModel:GetModel("CO1MASTER"):GetValue("CO1_ETAPA") == 'JP'
		For nX := 1 to oModProd:Length()
			oModProd:GoLine(nX)		
			A200KeepWn(oModLic,.F.)
		Next nX		
		GCPXStaCO3(oModLic)
	EndIf
	 
	If lUsaLote
		GCP201CpLt(oModel)
	EndIf
	
	If oModCO1:GetValue('CO1_ETAPA') == 'PB'
		oModCO1:LoadValue("CO1_DTPUBL",CToD(''))
		oModCO1:LoadValue("CO1_CNPUBL",(''))  
	EndIf	

ElseIf IsInCallStack("GCPA200IP")
	oModCO1:SetValue("CO1_ETAPA","IM")
EndIf

//-- Necessario limpar a resposta do checklist, caso a etapa tenha voltado.
If (oModel:GetOperation() <> MODEL_OPERATION_INSERT) .And. (oModel:GetOperation() <> MODEL_OPERATION_VIEW) .And. !IsInCallStack("GCP200CPY")
	CP2->(DbSetOrder(1))
	If	CP2->(DbSeek(xFilial("CP2")+cCodEdt+cNumPro+cRevisa+cEtapa))	
		If !Empty(CP2->CP2_USER) .And. !Empty(CP2->CP2_DATA) 
			GCPXLmpCk(oModel, cCodEdt, cNumPro, cRevisa, cEtapa)	
		EndIf
	EndIf
EndIf

If IsInCallStack("GCP200REV")
	GCPRevgEdt(oModel)//-- Revogar Edital
EndIf

FWRestRows( aSaveLines )

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} A200IniCpy
Inicializador do processo de cópia do edital

@author guilherme.pimentel
@param oModel - Modelo ativo
@param lLote - Indicação se usa lote
@return Nil
@since 31/10/2013
@version P11
/*/
//-------------------------------------------------------------------

Function A200IniCpy(oModel,lLote)
Local oModelCO1 := oModel:GetModel('CO1MASTER')
Local oModelCO2 := oModel:GetModel('CO2DETAIL')
Local oModelCO3 := oModel:GetModel('CO3DETAIL')
Local oModelCP3 := oModel:GetModel('CP3DETAIL')
Local oModelCPI := oModel:GetModel('CPIDETAIL')
Local nX := 0
Local nY := 0
Local nZ := 0

If lLote
	GCP018BMod(oModel,{'CO2DETAIL','CO3DETAIL','CP3DETAIL'},.F.)
Else
	GCP018BMod(oModel,{'CO2DETAIL','CO3DETAIL'},.F.)
EndIf

//Cabeçalho
oModelCO1:SetValue("CO1_STATUS","1")
oModelCO1:SetValue("CO1_EDTANT",CO1->CO1_EDTANT)
oModelCO1:SetValue("CO1_REMAN",.F.)

oModelCO1:LoadValue("CO1_DTPUBL",CToD(''))
oModelCO1:LoadValue("CO1_CNPUBL",'')
oModelCO1:LoadValue("CO1_HORAAB",'')
oModelCO1:LoadValue("CO1_DTHOMO",CToD(''))
oModelCO1:LoadValue("CO1_HRHOMO",'')
oModelCO1:LoadValue("CO1_DTADJU",CToD(''))
oModelCO1:LoadValue("CO1_HRADJU",'')
oModelCO1:LoadValue("CO1_OBSHOM",'')
oModelCO1:LoadValue("CO1_OBSADJ",'')


If lLote
	//Lote
	For nX := 1 to oModelCP3:Length()
		oModelCP3:GoLine(nX)
		oModelCP3:SetValue("CP3_STATUS","1")
		//Produtos do lote
		For nY := 1 to oModelCO3:Length()
			oModelCO3:GoLine(nY)
			oModelCO3:SetValue("CO3_STATUS","1")
		Next nY
		//Participantes do lote
		For nY := 1 to oModelCO2:Length()
			oModelCO2:GoLine(nY)
			oModelCO2:SetValue("CO2_STATUS","1")
			oModelCO2:LoadValue("CO2_REMAN",.F.)
		Next nY	
	Next nX
Else
	//Produtos
	For nX := 1 to oModelCO2:Length()
		oModelCO2:GoLine(nX)
		oModelCO2:SetValue("CO2_STATUS","1")
		oModelCO2:LoadValue("CO2_REMAN",.F.)
		//Participantes do Produto
		For nY := 1 to oModelCO3:Length()
			oModelCO3:GoLine(nY)
			oModelCO3:SetValue("CO3_STATUS","1")
			oModelCO3:LoadValue("CO3_VALATU",oModelCO3:GetValue("CO3_VLUNIT"))
		Next nY
		//Participantes da ata
		For nZ := 1 to oModelCPI:Length()
			oModelCPI:GoLine(nZ)
			If !Empty(oModelCPI:GetValue("CPI_CODORG"))
				oModelCPI:LoadValue("CPI_QTDRES",0)
				oModelCPI:LoadValue("CPI_QTDCON",0)
				oModelCPI:LoadValue("CPI_SALDO",oModelCPI:GetValue("CPI_QTDLIC"))
			EndIf				
		Next nZ	
	Next nX

EndIf
	
Return Nil
//-------------------------------------------------------------------
/*/{Protheus.doc} A200MdTip
Função que retorna todos os tipos de uma determinada modalidade

@author guilherme.pimentel
@param cMod Modalidade do Edital
@param cRegra Regra do Edital
@param cEspecie Especie relacionada ao Edital
@return aRet
@since 10/09/2013
@version P11
/*/
//-------------------------------------------------------------------

Function A200MdTip(cMod,cRegra,cEspecie)
Local aRet := {}
Local cAliasCOZ := ""

cAliasCOZ := GetNextAlias()

BeginSql Alias cAliasCOZ

	Select COZ.COZ_TIPO
	
	FROM %table:COZ% COZ
	
	WHERE COZ.COZ_FILIAL = %xfilial:COZ%
	  AND COZ.COZ_MODALI = %exp:cMod%
	  AND COZ.COZ_REGRA = %exp:cRegra%
	  AND COZ.COZ_USADO = 'T'
	  AND COZ.%NotDel%
	
EndSql

While (cAliasCOZ)->(!EOF())
	If (cAliasCOZ)->COZ_TIPO == 'VZ'
		aAdd(aRet,Space(2))
	Else
		aAdd(aRet,(cAliasCOZ)->COZ_TIPO)
	EndIf
	(cAliasCOZ)->(dbSkip())
EndDo  

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VldTip
Função que valida os tipos e suas modalidades

@author guilherme.pimentel
@return lRet
@since 10/09/2013
@version P11
/*/
//-------------------------------------------------------------------

Function A200VldTip()
Local oModel := FWModelActive()
Local lRet := .T.
Local aTip := {}
Local cMsg := ""
Local nX := 0

aTip := A200MdTip(oModel:GetValue("CO1MASTER","CO1_MODALI"),oModel:GetValue("CO1MASTER","CO1_REGRA"),oModel:GetValue("CO1MASTER","CO1_ESPECI"))

// Validação da Modalidade
If ('CO1_MODALI' $ ReadVar())
	If !aScan(aTip,oModel:GetValue("CO1MASTER","CO1_TIPO")) > 0
		oModel:LoadValue("CO1MASTER","CO1_TIPO","")
		oModel:LoadValue("CO1MASTER","CO1_DESTIP","")	
	EndIf
// Validação do tipo
ElseIf ('CO1_TIPO' $ ReadVar())
	If !aScan(aTip,oModel:GetValue("CO1MASTER","CO1_TIPO")) > 0
		lRet := .F.
		cMsg := STR0047//"O tipo de modalidade selecionado não é valido para a modalidade"
		cMsg += STR0048//". Esta modalidade adimite os seguintes tipos de modalidade:"
		For nX := 1 To Len(aTip)
	        If !Empty(aTip[nX])
	            cMsg += CRLF + aTip[nX] +" - "+AllTrim(Tabela("LG",aTip[nX],.F.))
			EndIf
		Next nX	    
	    Help("",1,"Atenção",,cMsg,4,1)
	EndIf
// Validação Final
Else
	If !aScan(aTip,oModel:GetValue("CO1MASTER","CO1_TIPO")) > 0		
		Help("",1,STR0061,,STR0049,4,1)//"Tipo e modalidade não compatíveis"
		lRet := .F.	
	EndIf
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} PreValCP4(oModelGrid, nLinha, cAcao, cCampo)
Rotina de Pre validação do modelo CP4(Solicitações)

@author alexandre.gimenez
@param oModelGrid Modelo
@param nLinha Linha corrente
@param cAcao  Ação ("DELETE", "SETVALUE", e etc)
@param cCampo Campo atualizado
@return lRet
@since 12/09/2013
@version 1.1
/*/
//------------------------------------------------------------------
Function PreValCP4(oModelGrid, nLinha, cAcao, cCampo)
Local oModel		:= FWModelActive()
Local oModProd 	:= oModel:GetModel('CO2DETAIL')
Local oModSC		:= oModel:GetModel('CP4DETAIL')
Local lUsaLote	:= oModel:GetId() == 'GCPA201'
Local aSaveLines 	:= FWSaveRows()
Local nQtde 		:= 0
Local nQtdeSegu	:= 0
Local nX			:= 0
Local lDelAll		:= .T.
local lRet			:= .T.

//Posiciona o registro na SC1 para recuperar a quantidade da SC.
SC1->(dbSetOrder(1))
If SC1->( dbSeek(xFilial('SC1')+oModSC:GetValue('CP4_NUMSC')+oModSC:GetValue('CP4_ITEMSC')))
	nQtde := SC1->C1_QUANT	
	nQtdeSegu := SC1->C1_QTSEGUM
EndIf

If cAcao == 'DELETE'		
	oModProd:LoadValue('CO2_QUANT', oModProd:GetValue('CO2_QUANT') - nQtde)	
	oModProd:LoadValue('CO2_QTSEGU', oModProd:GetValue('CO2_QTSEGU') - nQtdeSegu)
	For nX := 1 to oModSC:length() 
		oModSC:GoLine(nX)
		If !oModSC:IsDeleted() .And. nLinha <> nX
			lDelAll := .F.
			Exit
		EndIf
	Next nX
	If lDelAll .And. oModProd:GetValue('CO2_QUANT') == 0 
		oModProd:DeleteLine()
	EndIf
EndIf	
		
If cAcao == 'UNDELETE'
	oModProd:LoadValue('CO2_QUANT', oModProd:GetValue('CO2_QUANT') + nQtde)		
	oModProd:LoadValue('CO2_QTSEGU', oModProd:GetValue('CO2_QTSEGU') + nQtdeSegu)			
	oModProd:UnDeleteLine()		
EndIf

//recalcular lote.
If lUsaLote
	GCP201CVLT()
EndIf

FWRestRows(aSaveLines)	 
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200Reg(oModel)
Rotina de visualização da regra selecionada

@author guilherme.pimentel
@param oModel Modelo ativo
@return Nil
@since 13/09/2013
@version 1.0
/*/
//------------------------------------------------------------------

Function GCP200Reg(oModel)
	CO0->( dbSeek(xFilial('CO0')+oModel:GetValue("CO1MASTER","CO1_REGRA")) )
	FWExecView (STR0010, "GCPA018", MODEL_OPERATION_VIEW ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,  /*bCancel*/ )
Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200IncL()
Rotina para incluir um Edital por Lote

@author alexandre.gimenez
@since 13/09/2013
@version 1.1
/*/
//-------------------------------------------------------------------
Function GCP200IncL()		
Local cUser	:= Alltrim(RetCodUsr())
Local aGrp		:= UsrRetGrp()
		
If GCP110Perm(cUser,aGrp,'ED') 
	FWExecView (STR0012, "GCPA201", MODEL_OPERATION_INSERT,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ , {||.T.}/*bCancel*/ )		
Else
	Help('',1,'GCP200Perm') // Usuário e/ou Grupo sem permissão para dar andamento na atual etapa do edital.	
EndIf	
		
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200IncI()
Rotina para incluir um Edital por Item

@author alexandre.gimenez
@since 13/09/2013
@version 1.1
/*/
//-------------------------------------------------------------------
Function GCP200IncI()		
Local cUser	:= Alltrim(RetCodUsr())
Local aGrp		:= UsrRetGrp()
		
If GCP110Perm(cUser,aGrp,'ED')			
	FWExecView (STR0012, "GCPA200", MODEL_OPERATION_INSERT,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ , {||.T.}/*bCancel*/ )		
Else
	Help('',1,'GCP200Perm') // Usuário e/ou Grupo sem permissão para dar andamento na atual etapa do edital.		
EndIf
			
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200Cpy
Rotina para realizar a copia do Edital

@author Leandro.Moura

@since 12/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GCP200Cpy()
Local cView		:= ""

lCopia := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama a view conforme edital: Por lote ou item  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If CO1->CO1_AVAL = '1'			
	cView := "GCPA200"	
Else
	cView := "GCPA201"	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama a View com operacao de copia ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOpcView := FWExecView (STR0050, cView, OP_COPIA, /*oDlg*/, { || .T. } )//"Copiar"

lCopia := .F.

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} A200lCopia
Acesso a variavel lCopia

@author guilherme.pimentel

@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Function A200lCopia()
// Essa função foi colocada para que outro fonte acesse essa variavel estática

Return lCopia

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200Doc()
Visualiza o banco de conhecimento conforme permissão usuario.

@author leonardo.quintania
@param cUser Usuario Logado
@param aGrp Grupo associado ao usuario
@return Nil
@since 13/09/2013
@version 1.0
/*/
//------------------------------------------------------------------
Function GCP200Doc(oModel)
Local cUser		:= AllTrim(RetCodUsr())
Local aGrp		:= UsrRetGrp()
Local cPerm		:= GCP110Doc(cUser,aGrp)

//VARIAVEIS ADICIONADAS DEVIDO A UTILIZAÇÃO NA FUNÇÃO MSDOCUMENT.
Private aRotina	:= MenuDef()
Private cCadastro	:= STR0051//"Documentos"

If cPerm == '2'
	MsDocument( 'CO1', CO1->( Recno() ), 2 ) 
ElseIf cPerm == '1'	
	MsDocument( 'CO1', CO1->( Recno()) , 1 )  
Else
	Help(" ",1,"SEMPERM")//Opção Não Permitida
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200Alt
Funcao para realizar os tratamentos para alteracao

@author Leandro.Moura
@return
@since 16/09/2013
@version 1.0
/*/
//------------------------------------------------------------------
Function GCP200Alt()
Local cView		:= ""	
Local lRet		:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama a view conforme edital: Por lote ou item  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If CO1->CO1_ETAPA = 'FI'
    lRet := .F.
	Help("",1,"GCP200Alt")//Não é permitido alterar a etapa no fim do processo	
ElseIf CO1->CO1_AVAL = '1'			
	cView := "GCPA200"	
Else
	cView := "GCPA201"	
EndIf

If lRet
    FWExecView(STR0011,cView,MODEL_OPERATION_UPDATE,,{ || .T. })
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200Exc()
Rotina para excluir um Edital alterando o modelo de acordo
com o Tipo (Item ou Lote)

@author alexandre.gimenez
@since 16/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GCP200Exc()

If CO1->CO1_AVAL = '1'
	FWExecView (STR0013, "GCPA200", MODEL_OPERATION_DELETE,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,{||.T.} /*bCancel*/ )
Else
	FWExecView (STR0013, "GCPA201", MODEL_OPERATION_DELETE ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ , {||.T.}/*bCancel*/ )
EndIf	

Return .T. 

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200Vis()
Rotina para Visualizar um Edital alterando o modelo de acordo
com o Tipo (Item ou Lote)

@author alexandre.gimenez
@since 16/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GCP200Vis()

If CO1->CO1_AVAL = '1'
	FWExecView (STR0010, "GCPA200", MODEL_OPERATION_VIEW,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,{||.T.} /*bCancel*/ )
Else
	FWExecView (STR0010, "GCPA201", MODEL_OPERATION_VIEW,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ , {||.T.}/*bCancel*/ )
EndIf	

Return .T. 
//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200InAv()
Inicializador padrão do campo CO1_AVAL

@author alexandre.gimenez
@since 16/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GCP200InAv()
Local nRet   := 0
Local oModel := FWModelActive()

If oModel:GetId() == 'GCPA200'
	nRet := 1
ElseIf oModel:GetId() == 'GCPA201'
	nRet := 2	
EndIf	

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200PreV()
Pre validação do modelo

@author alexandre.gimenez
@since 16/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GCP200PreV(oModel)
Local cEtapa	:= ""
Local lRet		:= .T.
Local oModelCO1 := oModel:GetModel('CO1MASTER')
Local oModelCO3 := oModel:GetModel('CO3DETAIL')
Local oModelCOW := oModel:GetModel('COWDETAIL')
Local aSaveLines:=	FwSaveRows()
Local lRetCond	:= .F.
Local n1Cnt		:= 0

//-- Andamento da Licitacao
If	IsInCallStack("GCP200PERM")
	cEtapa := oModel:GetValue("CO1MASTER","CO1_ETAPA")
	
	For n1Cnt := 1 To oModelCOW:Length()
		oModelCOW:GoLine( n1Cnt )
		If	!oModelCOW:IsDeleted()
			//-- Marcacao automatica do checklist. O checklist sera marcado ou desmarcado conforme o retorno logico da condicao 
			If	!Empty(oModelCOW:GetValue("COW_COND"))
				lRetCond := &(oModelCOW:GetValue("COW_COND"))
				If	ValType(lRetCond)=="L"
					oModelCOW:LoadValue("COW_CHKOK",lRetCond)
				EndIf
			EndIf
		EndIf
	Next	
	
	//Atualiza modelo para permitir Andamento mesmo que não ocorra nenhuma alteração de formulário
	oModelCO1:LoadValue("CO1_ETAPA",cEtapa)
	
EndIf

FWRestRows( aSaveLines )

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} GCP200Grv
Acoes na gravacao Commit

@author Alex Egydio
@since 10/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCP200Grv(oModel)
Local cCodEdt	:= oModel:GetValue("CO1MASTER","CO1_CODEDT")
Local cNumPro	:= oModel:GetValue("CO1MASTER","CO1_NUMPRO")
Local cRevisa	:= oModel:GetValue("CO1MASTER","CO1_REVISA")
Local cRegra	:= oModel:GetValue("CO1MASTER","CO1_REGRA")
Local cLei		:= oModel:GetValue("CO1MASTER","CO1_LEI")
Local cModali	:= oModel:GetValue("CO1MASTER","CO1_MODALI")
Local cTipoMd := oModel:GetValue("CO1MASTER","CO1_TIPO")
Local cEtapa	:= oModel:GetValue("CO1MASTER","CO1_ETAPA")
Local dDataPb := oModel:GetValue("CO1MASTER","CO1_DTPUBL")
Local cSrp		:= oModel:GetValue("CO1MASTER","CO1_SRP")
Local oModCO1 := oModel:GetMOdel("CO1MASTER")
Local oModCO3 := oModel:GetModel('CO3DETAIL')
Local cPrxEtp	:= ""
Local cEventID	:= "058"	//-- Alteracao no Andamento do Edital [TOTVS Licitacoes] - Event View
Local cMensagem := ""
Local lRet		:= .T.
Local lRetCond	:= .T.
Local aRet		:= {}
Local lIntegDef	:=  a200AllowIt()
Local lCNet		:= .F.
Local nX		:= 0

//-- Andamento da Licitacao
If	IsInCallStack("GCP200PERM")

	//-- Posiciona Edital X Etapa de Licitacao
	CP2->(DbSetOrder(1))
	If	CP2->(DbSeek(xFilial("CP2")+cCodEdt+cNumPro+cRevisa+cEtapa))
		RecLock("CP2",.F.)
		CP2->CP2_USER := RetCodUsr()
		If	cEtapa == "PB"
			CP2->CP2_DATA := oModel:GetValue("CO1MASTER","CO1_DTPUBL")
		Else
			CP2->CP2_DATA := dDataBase
		EndIf
		CP2->CP2_HORA := Time()
		MsUnLock()

		If	cEtapa == "AD"
			lRet := oModel:LoadValue("CO1MASTER","CO1_DTADJU",dDataBase)
			lRet := oModel:LoadValue("CO1MASTER","CO1_HRADJU",Subs(Time(),1,5))
		EndIf
			
		If	cEtapa == "HO"
			lRet := oModel:LoadValue("CO1MASTER","CO1_DTHOMO",dDataBase)
			lRet := oModel:LoadValue("CO1MASTER","CO1_HRHOMO",Subs(Time(),1,5))
		EndIf
		
		If cEtapa == "JP" 
			lRet := GCPWinner(oModel)
		EndIf
		If cEtapa == "J3" 
			A200EscFor(oModel)
		EndIf
		If lRet
			//-- Executa a funcao condicional da etapa
			If	!Empty(CP2->CP2_CONDIC)
		
				lRetCond := &(CP2->CP2_CONDIC)
					
				If	lRetCond
					cPrxEtp := Iif(Empty(CP2->CP2_PROXIV),cEtapa,CP2->CP2_PROXIV)
				Else
					cPrxEtp := Iif(Empty(CP2->CP2_PROXIF),cEtapa,CP2->CP2_PROXIF)
				EndIf
			Else
				cPrxEtp := Iif(Empty(CP2->CP2_PROXIV),cEtapa,CP2->CP2_PROXIV)
			EndIf
			
			If cPrxEtp $ "ED|PB"
			  oModCO1:LoadValue("CO1_DTPUBL",CToD(''))
		      oModCO1:LoadValue("CO1_CNPUBL",(''))  	
	        EndIf
	        
	       If cPrxEtp $ "ED"
	       	oModCO3:SetNoUpdateLine(.F.) 
				For nX := 1 To oModCO3:Length()
					oModCO3:GoLine( nX )
					oModCO3:LoadValue("CO3_STATUS","1")
					GCP200SetLeg("CO3_STATUS",oModCO3:GetValue('CO3_STATUS'))	 	
				Next nX
			EndIf
			
			cMensagem := STR0053+cCodEdt+" / "+ STR0055 + cNumPro + STR0052 + Posicione("SX5",1,xFilial("SX5")+'LE'+cPrxEtp,"X5_DESCRI")//" se encontra na Etapa "//"O Edital "
			// Envio de notificação do andamento do edital.
			GCP200EnWf(cEventID, cMensagem)
		EndIf
	
	EndIf
		
//-- Impugnar / Questionar a Licitacao, o sistema apenas alterou a etapa como Impugnar ou Questionar, todo o fluxo sera executado no andamento da licitacao.
ElseIf	IsInCallStack("GCPA200IP").Or. IsInCallStack("GCPA200QU")

	cPrxEtp:= oModel:GetValue("CO1MASTER","CO1_ETAPA")
	cMensagem	:= STR0053 +cCodEdt+" / "+STR0055+cNumPro+STR0054+Posicione("SX5",1,xFilial("SX5")+'LE'+cPrxEtp,"X5_DESCRI")//" se encontra na Etapa "//"Processo "
	
	// Envio de notificação do andamento do edital.
	GCP200EnWf(cEventID, cMensagem)

ElseIf	oModel:GetOperation()==MODEL_OPERATION_INSERT

	//-- Etapas de Licitacao
	//-- CP0_FILIAL + CP0_REGRA + CP0_MODALI + CP0_ETAPA
	CP0->(DbSetOrder(1))
	lRet := CP0->(DbSeek(xFilial("CP0")+cRegra+cModali))
	If	lRet
		//-- Efetua carga Edital x Checklist 
		GCPXGrvCOW(cCodEdt,cNumPro,cRegra,cModali,cRevisa)
		//-- Efetua carga Edital x Etapas de Licitacao
		lRet := GCPXGrvCP2(cCodEdt,cNumPro,cRevisa,cRegra,cModali,cEtapa)
	EndIf
	
	If lRet
		lRet := A200VldDsp(oModel)
	EndIf
ElseIf IsInCAllStack('GCP200REMA')
	lRet := GCPWinner(oModel)
EndIf

If	lRet .And. !(IsInCallStack("GCP200PERM")) .And. (oModel:GetOperation()==MODEL_OPERATION_INSERT .Or. oModel:GetOperation()==MODEL_OPERATION_UPDATE)

	GCP200Praz()
	
		

	//Chama Check-List Inteligente.
	//Audiencia Publica para o edital conforme art. 39 lei 8.666
	lRet := GCPSmartCL(cCodEdt,cNumPro,cRevisa,"PB","ADP","001",STR0153,,.F.,"1",{|| Empty(dtos(dDataPb)) .And. cLei == '1' .And. (GCPSUMEDT() > 150000000) },,,STR0154) // "Foi realizado audiência publica, conforme Art.39 lei 8.666/93 ?" + "Lei 8.666/93 Art. 39"

	//-- Lei 8.666/93 Art. 18 concorrência para a venda de bens imóveis
	GCPSmartCL(cCodEdt,cNumPro,cRevisa,"HA","VBI","001",	STR0155,,.F.,"1",{|| GCPVlrImov(oModel)>0 },,,STR0156)


EndIf

// Tratamentos para a Análise de Mercado
If (oModel:GetOperation()==MODEL_OPERATION_INSERT) 
	If	lRet .And. (FunName() = 'GCPA100' .Or. FunName() = 'GCPA101' ) 
		COM->(dbSetOrder(1))
		If	COM->( MsSeek(xFilial("COM")+COM->COM_CODIGO)) 
			RecLock("COM",.F.)
	        COM->COM_CODEDT := M->CO1_CODEDT
	        COM->COM_NUMPRO := M->CO1_NUMPRO
	        COM->COM_STATUS := "2"
	        MsUnLock()
		EndIf 
	EndIf
ElseIf oModel:GetOperation()==MODEL_OPERATION_DELETE
		COM->(dbSetOrder(2))
		If	COM->( MsSeek(xFilial("COM")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO))
			If COM->COM_STATUS == '2' 
				RecLock("COM",.F.)
				COM->COM_CODEDT := ''
				COM->COM_NUMPRO := ''
				COM->COM_STATUS := "1"
				MsUnLock()
			ElseIf COM->COM_STATUS == '3'
				lRet := (MSGYESNO(STR0209,STR0122)) //"Existem Pre-Fornecedores no Edital, os mesmos não serão enviados para a integração. Deseja continuar?" # "Atenção"
				
				If lRet	
					oModel100 := IF(COM->COM_AVAL == '1',FWLoadModel('GCPA100'),FWLoadModel('GCPA101'))
					oModel100:SetOperation(MODEL_OPERATION_DELETE)
					
					If oModel100:Activate() 
						If oModel100:VldData() 
							oModel100:CommitData()
						EndIf
					EndIf
				Else
					Help("",1,"USERCANCEL")
				EndIf
			EndIf
		EndIf	   
	EndIf 

	//Verifica integração com ComprasNet
	If lRet .And. oModel:GetValue('CO1MASTER','CO1_INTEGR') == "2" .And. cEtapa == "PB" ;
			 .And. cModali == 'PG' .And. oModel:GetValue('CO1MASTER','CO1_FORMRL') == "1"
		If lRet := GCPCNVldCN(oModel) //-- validacao comprasnet
			MsgRun(STR0194,STR0195,{|| lRet := GCPCNIniIn(oModel) })
			lCNet := lRet
			If !lCNet
				Help(' ', 1,"A200CNERRO")//"Erro durante a integração com o portal ComprasNet.
			EndIf
		EndIf
	EndIf
If lRet
	If	!(oModel:GetOperation()==MODEL_OPERATION_DELETE)
		A200GrHist(oModel)
	EndIf
	
	If !IsInCallStack("GCP200Cpy")
		//Vinculos com a SC1
		A200SC1(oModel)
	EndIf
	
	
//-- Alteracao apos publicacao do edital
If lRet .And. IsInCallStack("GCP200ALT") .And. !Empty(CO1->CO1_DTPUBL)
	//-- Lei 8.666 Art. 21 inciso III paragrafo 4o.
	//-- Decreto 5.450 Art. 20 
	//-- Qualquer modificação no edital exige divulgação pela mesma forma que se deu o texto original, reabrindo-se o prazo inicialmente estabelecido, exceto quando, inqüestionavelmente, a alteração não afetar a formulação das propostas.
	If	MsgYesNo(STR0057+CRLF+STR0056)//"A alteração afetará a formulação das propostas?"//"Lei 8.666 Art. 21 inciso III paragrafo 4o."
		//-- O edital volta para a etapa de Aprovacao do Juridico.	
		GCPXLmpCk(oModel, cCodEdt, cNumPro, cRevisa, cEtapa)
		oModCO1:LoadValue("CO1_DTPUBL",CToD(''))
		oModCO1:LoadValue("CO1_CNPUBL",(''))
		oModCO1:LoadValue("CO1_ETAPA",('AN'))  		
	EndIf		
EndIf				
	
	lRet:= FwFormCommit(oModel)
	
EndIf

//---------------------------------------
// Atualiza Status quando for integração
//----------------------------------------
If (lRet .And. lIntegDef .And. CO1->CO1_MODALI == "PG"  .And. CO1->CO1_FORMRL == "1";
		 .And. CO1->CO1_ETAPA == "PB" .And. CO1->CO1_INTEGR = "1") .Or. lCNet
	RecLock("CO1",.F.)
	CO1->CO1_STATUS := "7"
	MsUnLock()	
EndIf

//---------------------------------------
// Atualiza o status do uMov
//----------------------------------------
If lRet
	RecLock("CO1",.F.)
	CO1->CO1_UMOV := "2"
	MsUnLock()
EndIf

//-- Remanescente
If lRet .And. IsInCallStack("GCP200REMA")
	RecLock("CO1",.F.)
	CO1->CO1_STATUS := "3"
	MsUnLock()
	
	//-- Sistema de Registro de Precos - SRP
	If	cSrp=="1" .And. (cModali=="CC" .Or. cModali=="PG")
		CPH->(DbSetOrder(1))
		If	CPH->(DbSeek(xFilial("CPH")+cCodEdt+cNumPro))
			GCP300AtSt('8')
		EndIf
	EndIf

//-- Andamento da Licitacao
ElseIf	lRet .And. IsInCallStack("GCP200PERM") 
	
	//-- Sistema de Registro de Precos - SRP
	If	cSrp=="1" .And. (cModali=="CC" .Or. cModali=="PG")
		//-- Confirmou o andamento da homologacao, gera ata de registro de preco. 1 - Em analise
		If	cEtapa=="HO"
			If !GCP200Srp(oModel)
				cPrxEtp :="HO"
			EndIf 
		//-- Confirmou o andamento da Ata, grava o status da ata de registro de preco. 2 - Aguardando assinatura
		ElseIf cEtapa=="AT"
			CPH->(DbSetOrder(1))
			If	CPH->(DbSeek(xFilial("CPH")+cCodEdt+cNumPro))
				GCP300AtSt('2')
			EndIf
		//-- Confirmou o andamento da Assinatura da Ata, grava o status da ata de registro de preco. 3 - Aguardando Publicação
		ElseIf cEtapa=="AA"
			CPH->(DbSetOrder(1))
			If	CPH->(DbSeek(xFilial("CPH")+cCodEdt+cNumPro))
				GCP300AtSt('7')
			EndIf
		//Remanescente
		ElseIf cPrxEtp=="FI"
			CPH->(DbSetOrder(1))
			If	CPH->(DbSeek(xFilial("CPH")+cCodEdt+cNumPro))
				GCP300AtSt('3')
			EndIf
		EndIf
	EndIf
	
	If	!( cPrxEtp==cEtapa )
		//-- Atualiza a proxima etapa do Edital
		RecLock("CO1",.F.)
		CO1->CO1_ETAPA := cPrxEtp
		MsUnLock()
	EndIf

	If cPrxEtp == "FI"
		RecLock("CO1",.F.)
		CO1->CO1_STATUS := "2" // Atualiza o status do edital para "Encerrado".	
		MsUnLock()
	EndIf
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200SC1
Ajuste nas solicitações do relacionadas ao edital

@author guilherme.pimentel
@param oModel - Modelo ativo
@return Nil
@since 07/11/2013
@version P11
/*/
//-------------------------------------------------------------------

Function A200SC1(oModel)
Local oModelCO1 := oModel:GetModel('CO1MASTER') //Cabeçalho
Local oModelCO2 := oModel:GetModel('CO2DETAIL') //Produtos
Local oModelCP3 := oModel:GetModel('CP3DETAIL') //Lote
Local oModelCP4 := oModel:GetModel('CP4DETAIL') //SC
Local lLote     := oModelCO1:GetValue("CO1_AVAL") == "2"
Local nX := 0
Local nY := 0
Local nZ := 0

SC1->(dbSetOrder(1))  
//Na inclusão rodar todos os nao deletados e preencher a SC
//Na alteração rodar inclusive os deletados e remover de lá

If !lLote
	For nX := 1 to oModelCO2:Length()
		oModelCO2:GoLine(nX)
		For nY := 1 to oModelCP4:Length()
			oModelCP4:GoLine(nY)
			//Trata o operação de delete para excluir sempre
			If (oModel:GetOperation()==MODEL_OPERATION_DELETE)
				If SC1->(DbSeek(xFilial('CP4')+oModelCP4:GetValue('CP4_NUMSC')+oModelCP4:GetValue('CP4_ITEMSC')))
					RecLock("SC1",.F.)
                	SC1->C1_CODED   := ''
                	SC1->C1_NUMPR   := ''
                	SC1->(MsUnLock())
				EndIf
				Loop
			EndIf
			//
			If oModelCP4:IsDeleted() 
				If (oModel:GetOperation()==MODEL_OPERATION_UPDATE)
					If SC1->(DbSeek(xFilial('CP4')+oModelCP4:GetValue('CP4_NUMSC')+oModelCP4:GetValue('CP4_ITEMSC')))
						RecLock("SC1",.F.)
                		SC1->C1_CODED   := ''
                		SC1->C1_NUMPR   := ''
                		SC1->(MsUnLock())
					EndIf
				EndIf
			Else
				If SC1->(DbSeek(xFilial('CP4')+oModelCP4:GetValue('CP4_NUMSC')+oModelCP4:GetValue('CP4_ITEMSC')))
					RecLock("SC1",.F.)
                	SC1->C1_CODED   := oModelCO1:GetValue('CO1_CODEDT')
                	SC1->C1_NUMPR   := oModelCO1:GetValue('CO1_NUMPRO')
                	SC1->(MsUnLock())
				EndIf
			EndIf
		Next nY
	Next nX
Else
	For nZ := 1 to oModelCP3:Length()
		oModelCP3:GoLine(nZ)
		For nX := 1 to oModelCO2:Length()
			oModelCO2:GoLine(nX)
			For nY := 1 to oModelCP4:Length()
				oModelCP4:GoLine(nY)
				//Trata o operação de delete para excluir sempre
				If (oModel:GetOperation()==MODEL_OPERATION_DELETE)
					If SC1->(DbSeek(xFilial('CP4')+oModelCP4:GetValue('CP4_NUMSC')+oModelCP4:GetValue('CP4_ITEMSC')))
						RecLock("SC1",.F.)
	                	SC1->C1_CODED   := ''
	                	SC1->C1_NUMPR   := ''
	                	SC1->(MsUnLock())
					EndIf
					Loop
				EndIf
				//
				If oModelCP4:IsDeleted() 
					If (oModel:GetOperation()==MODEL_OPERATION_UPDATE)
						If SC1->(DbSeek(xFilial('CP4')+oModelCP4:GetValue('CP4_NUMSC')+oModelCP4:GetValue('CP4_ITEMSC')))
							RecLock("SC1",.F.)
	                		SC1->C1_CODED   := ''
	                		SC1->C1_NUMPR   := ''
	                		SC1->(MsUnLock())
						EndIf
					EndIf
				Else
					If SC1->(DbSeek(xFilial('CP4')+oModelCP4:GetValue('CP4_NUMSC')+oModelCP4:GetValue('CP4_ITEMSC')))
						RecLock("SC1",.F.)
	                	SC1->C1_CODED   := oModelCO1:GetValue('CO1_CODEDT')
	                	SC1->C1_NUMPR   := oModelCO1:GetValue('CO1_NUMPRO')
	                	SC1->(MsUnLock())
					EndIf
				EndIf
			Next nY
		Next nX
	Next nZ
EndIf

Return nil

//-------------------------------------------------------------------
/*{Protheus.doc} GCP200Ipg
Acoes no botao Impugnar

@author Alex Egydio
@since 10/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCP200Ipg(oModel)
Local lRet := .T.
Local cLei	:= oModel:GetValue('CO1MASTER','CO1_LEI')
Local cEspecie := oModel:GetValue('CO1MASTER','CO1_ESPECI')

If	IsInCallStack("GCPA200IP")
	
	If cLei == '1'
		If MsgYesNo(STR0058,STR0061)//"A Solicitação de impugnação origina-se de um Licitante deste Edital ?"
			lRet := DateWorkDay( dDataBase , CO1->CO1_DATARP , .T. /*lSaturday */, .T. /* lSunday */ , .T. /* lHoliday */ ) > 2
		Else 
			lRet := DateWorkDay( dDataBase , CO1->CO1_DATARP , .T. /*lSaturday */, .T. /* lSunday */ , .T. /* lHoliday */ ) > 5
		EndIf
	ElseIf CO0->CO0_LEI == '3'
		lRet := DateWorkDay( dDataBase , CO1->CO1_DATARP , .T. /*lSaturday */, .T. /* lSunday */ , .T. /* lHoliday */  ) > 2
	ElseIf	cLei == '4'
		If cEspecie == '1'
			lRet := DateWorkDay( dDataBase , CO1->CO1_DATARP , .T. /*lSaturday */, .T. /* lSunday */ , .T. /* lHoliday */ ) > 5
		Else
			lRet := DateWorkDay( dDataBase , CO1->CO1_DATARP , .T. /*lSaturday */, .T. /* lSunday */ , .T. /* lHoliday */  ) > 2
	EndIf
	EndIf
	If !lRet
		Help(' ', 1,'A200IMPPRZ',,STR0059,1,0) //O Prazo impugnação deste edital expirou.//"O Prazo impugnação deste edital expirou."
	Endif

	If	lRet

		lRet := MsgYesNo(STR0060,STR0061)//"Confirma a Impugnacao da Licitacao?"
	
		If	lRet
			oModel:LoadValue("CO1MASTER","CO1_ETAPA","IM")
		EndIf
		
	EndIf
	
EndIf

Return lRet
//-------------------------------------------------------------------
/*{Protheus.doc} GCP200Qus
Acoes no botao Questionar

@author Alex Egydio
@since 10/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCP200Qus(oModel)
Local lRet := .T.


If	IsInCallStack("GCPA200QU")

	lRet := MsgYesNo(STR0062,STR0061)//"Atenção"//"Confirma o Questionamento da Licitacao?"

	If	lRet
		oModel:SetValue("CO1MASTER","CO1_ETAPA","QU")
	EndIf
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} GCP200CabA
Efetua o preenchimento do cabecalho para a rotina do Edital vindo da analise de mercado

@author Matheus Lando Raimundo
@since 10/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCP200CabA(oModel)
Local nY			:= 0
Local oCO1Master 	:= oModel:GetModel( 'CO1MASTER' )
Local aHeader    	:= oCO1Master:GetStruct():GetFields()
Local oModel_AM  	:= FwLoadModel('GCPA100')
Local oCOMMaster 	:= oModel_AM:GetModel('COM_MASTER')
Local aHeaderCOM 	:= oCOMMaster:GetStruct():GetFields()

//Preenche itens
For nY := 1 To Len(aHeader)       
	If !(aHeader[nY][MODEL_FIELD_VIRTUAL])   .And. ; // Desconsidera campos virtuais
    	       	!(Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) $ ;    	       				
    	       				"CO1_FILIAL|CO1_VERSAO|CO1_DTABER|CO1_OBRIGA|CO1_COM|CO1_DTPUBL|CO1_CNPUBL|CO1_REGEXE|CO1_EXEC|CO1_DIREIT|CO1_ARTIGO")// Campos que não devem ser populados
    	      
		cCampo := SubStr(aHeader[nY,MODEL_FIELD_IDFIELD],At("_",aHeader[nY,MODEL_FIELD_IDFIELD]),Len(aHeader[nY,MODEL_FIELD_IDFIELD]))
                      				        			        				         			         			        		            			                       			                 
		If Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO1_NUMPRO" //Tratamento pontual  
                    oCO1Master:SetValue("CO1_NUMPRO", COM->COM_NUMPRO)
                    	                    
		ElseIf Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO1_REGRA" //Tratamento pontual  
                    oCO1Master:SetValue("CO1_REGRA", COM->COM_REGRA)                    
                    
		ElseIf Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO1_CODEDT" //Tratamento pontual  
                    oCO1Master:SetValue("CO1_CODEDT", COM->COM_CODEDT)                    
		
		ElseIf Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO1_ETAPA" //Tratamento pontual  
                    oCO1Master:SetValue("CO1_ETAPA", "ED")
                    
		ElseIf Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO1_MODALI" //Tratamento pontual  
                    oCO1Master:SetValue("CO1_MODALI", COM->COM_MODACA)

		ElseIf Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO1_TIPO" //Tratamento pontual  
                    oCO1Master:SetValue("CO1_TIPO", COM->COM_TIPO)                    
                    
		ElseIf Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO1_ESPECI" //Tratamento pontual  
                    oCO1Master:SetValue("CO1_ESPECI", COM->COM_ESPECI)                                                                                		                    

		ElseIf  aScan(aHeaderCOM,{|x| AllTrim(Substr(x[MODEL_FIELD_IDFIELD],4)) == AllTrim(cCampo)}) > 0 
                    oCO1Master:SetValue("CO1"+cCampo,COM->(&("COM"+cCampo)))
		                                                                                                    		                    
        Else    
     		oCO1Master:LoadValue("CO1"+cCampo,(CriaVar(aHeader[nY][MODEL_FIELD_IDFIELD])))              
		EndIf 
	EndIf             
Next nX

Return NIL

//-------------------------------------------------------------------
/*{Protheus.doc} GCP200PrdA
Efetua o preenchimento dos produtos para a rotina do Edital vindo da analise de mercado

@author Matheus Lando Raimundo
@since 10/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCP200PrdA(oModel)
Local oCO2Detail 	:= oModel:GetModel( 'CO2DETAIL' )
Local aHeader		:= oCO2Detail:GetStruct():GetFields()
Local oModel_AM  	:= FwLoadModel('GCPA100')
Local oCONDetail 	:= oModel_AM:GetModel('CON_DETAIL')
Local aHeaderCON 	:= oCONDetail:GetStruct():GetFields()
Local cCampo 		:= "" 
Local cItem 		:= Replicate("0", TamSx3("CO2_ITEM")[1]  )
Local nY 			:= 0
Local lFornecs 	:= .T.
Local aSaveLines	:=	FwSaveRows()

lFornecs := MsgYesNo(STR0063,STR0064)//"Deseja importar todos os participantes da Análise de Mercado, cujo preço está dentro da consulta realizada ?"//"Geração de Edital"
CON->(dbSetOrder(1)) //CO2_FILIAL+CO2_CODEDT+CO2_NUMPRO+CO2_CODPRO
If CON->(dbSeek(cSeekCON:=xFilial("CON")+COM->COM_CODIGO))
	While CON->(!EOF()) .And. CON->( CON_FILIAL+CON->CON_CODIGO) == cSeekCON
		If !Empty(oCO2Detail:GetValue("CO2_CODPRO"))
			oCO2Detail:AddLine()					
		EndIf
		cItem := Soma1(cItem)
							     	    	    	
		For nY := 1 To Len(aHeader)       
			If !(aHeader[nY][MODEL_FIELD_VIRTUAL]).And.  !(Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) $ "CO2_FILIAL|CO2_CODEDT|CO2_LOTE|CO2_REMAN")				    	       							    	       						    	    
				cCampo := SubStr(aHeader[nY,MODEL_FIELD_IDFIELD],At("_",aHeader[nY,MODEL_FIELD_IDFIELD]),Len(aHeader[nY,MODEL_FIELD_IDFIELD]))			                      				        			        				         			         			        		            			                       			                 
				If Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO2_ITEM" //Tratamento pontual  
			   		oCO2Detail:SetValue("CO2_ITEM", cItem )
				
				ElseIf Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO2_CODPRO" //Tratamento pontual  
			    	oCO2Detail:SetValue("CO2_CODPRO", CON->CON_CODPRO)
									    				                    	                  
				ElseIf Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO2_QUANT" //Tratamento pontual  
			   		oCO2Detail:SetValue("CO2_QUANT", CON->CON_QUANT)
											   
				ElseIf Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO2_VLESTI" //Tratamento pontual  
			   		oCO2Detail:SetValue("CO2_VLESTI", CON->CON_VALEST / CON->CON_QUANT)			   				   					   		                    
			                                                                                                   		                    
				ElseIf  aScan(aHeaderCON,{|x| AllTrim(Substr(x[MODEL_FIELD_IDFIELD],4)) == AllTrim(cCampo)}) > 0 
                    oCO2Detail:SetValue("CO2"+cCampo,CON->(&("CON"+cCampo)))								   					   				   					   		                    		
			                                                                                                   		                    
			    Else    
			    	oCO2Detail:LoadValue("CO2"+cCampo,(CriaVar(aHeader[nY][MODEL_FIELD_IDFIELD])))              
				EndIf 
			EndIf             
		Next nY
		GCP200ScsA(oModel)
		If lFornecs
			GCP200FrnA(oModel)
		End			
		
    	CON->(dbSkip())
    	 	    	   
    EndDo
oCO2Detail:GoLine(1)    
EndIf	

FWRestRows( aSaveLines )

Return NIL

//-------------------------------------------------------------------
/*{Protheus.doc} GCP200ScsA
Efetua o preenchimento das solicitações para a rotina do Edital vindo da analise de mercado

@author Matheus Lando Raimundo
@since 10/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCP200ScsA(oModel)
Local oCP4Detail 	:= oModel:GetModel( 'CP4DETAIL' )
Local aHeader    	:= oCP4Detail:GetStruct():GetFields()
Local oModel_AM  	:= FwLoadModel('GCPA100')
Local oCOODetail 	:= oModel_AM:GetModel('COO_DETAIL')
Local lUsaLote	    := oModel:GetId() == 'GCPA201'
Local aHeaderCOO 	:= oCOODetail:GetStruct():GetFields()
Local cCampo 		:= "" 
Local nY 			:= 0
Local aSaveLines	:= FwSaveRows()
Local lRet         := .F.

If lUsalote
	COO->(dbSetOrder(2))
	lRet := COO->(dbSeek(cSeekCOO := xFilial("COO")+COM->COM_CODIGO+CON->CON_CODPRO+CON->CON_LOTE))//CO2_FILIAL+CO2_CODEDT+CO2_NUMPRO+CO2_CODPRO+CON_LOTE  
Else
    COO->(dbSetOrder(1))
    lRet := COO->(dbSeek(cSeekCOO := xFilial("COO")+COM->COM_CODIGO+CON->CON_CODPRO))//CO2_FILIAL+CO2_CODEDT+CO2_NUMPRO+CO2_CODPRO
EndIf
	
If lRet
	oCP4Detail:SetNoInsertLine(.F.) 
	While COO->(!EOF()) .And. If((lUsaLote),COO->COO_FILIAL+COM->COM_CODIGO+COO->COO_CODPRO+COO->COO_LOTE == cSeekCOO,COO->COO_FILIAL+COM->COM_CODIGO+COO->COO_CODPRO == cSeekCOO)
		If !Empty(oCP4Detail:GetValue("CP4_NUMSC"))		
			oCP4Detail:AddLine()
								
		EndIf
		For nY := 1 To Len(aHeader)       
			If !(aHeader[nY][MODEL_FIELD_VIRTUAL]).And.  !(Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) $ "CP4_FILIAL|CP4_CODEDT|CP4_NUMPRO")
				    	       							    	       						    	    
				cCampo := SubStr(aHeader[nY,MODEL_FIELD_IDFIELD],At("_",aHeader[nY,MODEL_FIELD_IDFIELD]),Len(aHeader[nY,MODEL_FIELD_IDFIELD]))
			                      				        			        				         			         			        		            			                       			                 
				If Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CP4_CODPRO" //Tratamento pontual  
			    	oCP4Detail:SetValue("CP4_CODPRO", COO->COO_CODPRO)
			                    	                    
				ElseIf Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CP4_NUMSC" //Tratamento pontual  
			   		oCP4Detail:SetValue("CP4_NUMSC", COO->COO_NUMSC)
				
				ElseIf Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CP4_ITEMSC" //Tratamento pontual  
			   		oCP4Detail:SetValue("CP4_ITEMSC", COO->COO_ITEMSC )			   		                    
			                                                                                                   		                    
				ElseIf  aScan(aHeaderCOO,{|x| AllTrim(Substr(x[MODEL_FIELD_IDFIELD],4)) == AllTrim(cCampo)}) > 0 
                    oCP4Detail:SetValue("CP4"+cCampo,COO->(&("COO"+cCampo)))								   					   					   		                    
			                                                                                                   		                    
			    Else    
			    	oCP4Detail:LoadValue("CP4"+cCampo,(CriaVar(aHeader[nY][MODEL_FIELD_IDFIELD])))              
				EndIf 
			EndIf             
		Next nY
		
    	COO->(dbSkip())
    	 	    	   
    EnddO
    oCP4Detail:GoLine(1)
    oCP4Detail:SetNoInsertLine(.T.)
EndIf

FWRestRows( aSaveLines )

Return NIL

//-------------------------------------------------------------------
/*{Protheus.doc} GCP200FrnA
Efetua o preenchimento dos participantes para a rotina do Edital vindo da analise de mercado

@author Matheus Lando Raimundo
@since 10/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCP200FrnA(oModel)
Local oCO3Detail 	:= oModel:GetModel( 'CO3DETAIL' )
Local aHeader 	:= oCO3Detail:GetStruct():GetFields()
Local oModel_AM  	:= FwLoadModel('GCPA100')
Local oCOPDetail 	:= oModel_AM:GetModel('COP_DETAIL')
Local aHeaderCOP 	:= oCOPDetail:GetStruct():GetFields()
Local cCampo 		:= "" 
Local cItem 		:= Replicate("0", TamSx3("CO3_ITEM")[1]  )
Local nY 			:= 0
Local aSaveLines	:= FWSaveRows()
Local nCO2Prc 		:= oModel:GetModel( 'CO2DETAIL' ):GetValue('CO2_VLESTI')


COP->(dbSetOrder(1)) //CO2_FILIAL+CO2_CODEDT+CO2_NUMPRO+CO2_CODPRO
If COP->(dbSeek(cSeekCOP := xFilial("COP")+COM->COM_CODIGO+CON->CON_CODPRO))
	While COP->(!EOF()) .And. COP->( COP_FILIAL+COP->COP_CODIGO+COP->COP_CODPRO) == cSeekCOP
		If COP -> COP_OK
			
				If !Empty(oCO3Detail:GetValue("CO3_CODIGO"))		
					oCO3Detail:AddLine()			
				EndIf
				cItem := Soma1(cItem)
									     	    	    	
				For nY := 1 To Len(aHeader)       
					If !(aHeader[nY][MODEL_FIELD_VIRTUAL]).And.  !(Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) $ "CO3_FILIAL|CO3_CODEDT|CO3_NUMPRO")
						    	       							    	       						    	    
						cCampo := SubStr(aHeader[nY,MODEL_FIELD_IDFIELD],At("_",aHeader[nY,MODEL_FIELD_IDFIELD]),Len(aHeader[nY,MODEL_FIELD_IDFIELD]))
					                      				        			        				         			         			        		            			                       			                 
						If Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO3_TIPO" //Tratamento pontual  
					    	oCO3Detail:SetValue("CO3_TIPO", COP->COP_TIPO)
					                    	                    
						ElseIf Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO3_CODIGO" //Tratamento pontual
							oCO3Detail:SetValue("CO3_CODIGO", COP->COP_CODFOR)  
					   	
					   	ElseIf Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO3_ITEM" //Tratamento pontual  
					   		oCO3Detail:SetValue("CO3_ITEM", cItem)			   	
					   				   				
						ElseIf Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO3_LOJA" //Tratamento pontual  
					   		oCO3Detail:SetValue("CO3_LOJA", COP->COP_LOJFOR)
					   		
						ElseIf Alltrim(aHeader[nY][MODEL_FIELD_IDFIELD]) == "CO3_VLUNIT" //Tratamento pontual  
					   		oCO3Detail:SetValue("CO3_VLUNIT", COP->COP_PRCUN)			   		
											                    			                                                                                                   		                  
							ElseIf  aScan(aHeaderCOP,{|x| AllTrim(Substr(x[MODEL_FIELD_IDFIELD],4)) == AllTrim(cCampo)}) > 0 
		                    	oCO3Detail:SetValue("CO3"+cCampo,COP->(&("COP"+cCampo)))								   						   					   			
												                    			                                                                                                   		                  
					    Else    
					    	oCO3Detail:LoadValue("CO3"+cCampo,(CriaVar(aHeader[nY][MODEL_FIELD_IDFIELD])))              
						EndIf 
					EndIf             
				Next nY
		EndIf		
    	COP->(dbSkip())    	 	    	  
    EndDo
oCO3Detail:GoLine(1) 
EndIf	

FWRestRows( aSaveLines )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200Act()
Funcao na ativacao do model

@param oModel Model executado
        
@author Leandro.Moura
@return
@since 16/09/2013
@version 1.0
/*/
//------------------------------------------------------------------
Function GCP200Act(oModel)

Local cNumRev		:= ""	
Local lRevisao		:= IsInCallStack("GCP200Alt")
Local lCopyEdt		:= IsInCallStack("GCP200Cpy")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for inclusao de revisao ou copia ³
//³Seta o conteudo dos campos		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oModel:GetOperation() == 3

	If  lRevisao
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica a proxima revisao do edital³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty( CO1->CO1_REVISA )
		cNumRev := STRZERO (1, TamSX3("CO1_REVISA")[1] )
		Else
		cNumRev := Soma1(CO1->CO1_REVISA)
		EndIf
		    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso seja inclusao de revisao³
		//³Carrega campo de Revisao     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oModel:LoadValue( 'CO1MASTER', 'CO1_CODEDT', CO1->CO1_CODEDT )
		oModel:LoadValue( 'CO1MASTER', 'CO1_NUMPRO', CO1->CO1_NUMPRO )
		oModel:LoadValue( 'CO1MASTER', 'CO1_REVISA', cNumRev )
		oModel:LoadValue( 'CO1MASTER', 'CO1_DTPUBL', CtoD("") )
		
	ElseIf lCopyEdt
		
		oModel:LoadValue( 'CO1MASTER', 'CO1_ETAPA', "ED" )	
		oModel:LoadValue( 'CO1MASTER', 'CO1_DESETA', Tabela("LE","ED",.F.) )	
		oModel:LoadValue( 'CO1MASTER', 'CO1_REVISA', "" )	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso o edital esteja encerrado, fracassado ou revogado³
		//³Inicializa os campos do edital de origem              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If CO1->CO1_ETAPA $ "PE|QI|"
			oModel:LoadValue( 'CO1MASTER', 'CO1_EDTANT', CO1->CO1_CODEDT )
			oModel:LoadValue( 'CO1MASTER', 'CO1_PROCAN', CO1->CO1_NUMPRO )
		EndIf
		     		
	EndIf

EndIf

//-- Processo Remanescente
If	IsInCallStack("GCP200REMA")
	A200RemIni(oModel)	
EndIf


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200Hr()
Validacao dos Campos H9_HRINI e H9_HRFIM 

@param oModel Model executado
        
@author Eduardo Dias 
@return
@since 19/04/2012
@version 1.0
/*/
//------------------------------------------------------------------
Function GCP200Hr()       
Local cHora := &(ReadVar())
 
If "-" $ cHora .Or. "  " $ cHora
	Help(" ",1,"HORAINVALI")
	Return(.F.)
Endif

If ! Empty(cHora)
	If Val(Left(ALLTRIM(cHora), 2)) > 23 .Or. Val(Right(ALLTRIM(cHora), 2)) > 59
		Help(" ",1,"HORAINVALI")
		Return(.F.)
	Endif
Endif

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200Leg()
Rotina responsável pelo preenchimento do campo de legenda para os
licitantes do edital de acordo com o status.
@author Flavio Lopes Rasta 
@since 20/09/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCP200Leg(b,lRefresh, lIni)
Local aSaveLines	:= FWSaveRows()
Local oModel		:= FWModelActive() 
Local nX			:= 0 
Local nY			:= 0
Local nZ			:= 0
Local nL           := 0	
Local lUsaLote	:= oModel:GetId() == 'GCPA201'
Local oModLic 	:= oModel:GetModel('CO3DETAIL')
Local oModProd	:= oModel:GetModel("CO2DETAIL")
Local oModLote	:= IIF(lUsaLote,oModel:GetModel("CP3DETAIL"),Nil)
local oModLeg := oModel:GetModel('CO1MASTER') 
Local oView
Local cEtapa := oModLeg:GetValue('CO1_ETAPA')

Default b	:= ""
Default lRefresh := .T.
Default lIni := .F.

If lUsaLote
	If LIni .And. (cEtapa = 'JP' .Or. cEtapa = 'ED')
	    oView := FwViewActive()
	    For nL := 1 To oModLote:Length()
	    	oModLote:Goline(nL) 
		    For nZ := 1 To oModProd:Length()
		    	oModProd:GoLine(nZ)		
			    For nX := 1 To oModLic:Length()
					oModLic:GoLine( nX )
				    GCP200SetLeg("CO3_STATUS",oModlic:GetValue('CO3_STATUS'))	 	
				Next nX
			Next nZ	
		Next nL		
		oView:Refresh("VIEW_CO3")
	EndIf
ElseIf	LIni .And. (cEtapa = 'JP' .Or. cEtapa = 'ED')
	    oView := FwViewActive()
	    For nZ := 1 To oModProd:Length()
	    	oModProd:GoLine(nZ)		
		    For nX := 1 To oModLic:Length()
				oModLic:GoLine( nX )
			    GCP200SetLeg("CO3_STATUS",oModlic:GetValue('CO3_STATUS'))	 	
			Next nX
		Next nZ		
		oView:Refresh("VIEW_CO3")
EndIf	

If !LIni
	If Empty(b)
		If lUsaLote
			For nZ := 1 to oModLote:length()
				oModLote:GoLine(nZ)
				GCP200SetLeg("CP3_STATUS",oModLote:GetValue('CP3_STATUS'))
				For nY := 1 to oModProd:Length()
					oModProd:GoLine(nY)
					GCP200SetLeg("CO2_STATUS",oModProd:GetValue('CO2_STATUS'))
				Next nY
				For nX := 1 To oModLic:Length()
					oModLic:GoLine( nX )
					GCP200SetLeg("CO3_STATUS",oModlic:GetValue('CO3_STATUS'))
				Next nX
			Next nZ
		
		Else
			For nY := 1 to oModProd:Length()
				oModProd:GoLine(nY)
				GCP200SetLeg("CO2_STATUS",oModProd:GetValue('CO2_STATUS'))	
				For nX := 1 To oModLic:Length()
					oModLic:GoLine( nX )
					GCP200SetLeg("CO3_STATUS",oModlic:GetValue('CO3_STATUS'))	
				Next nX
			Next nY
		EndIf
	Else
		If b == "CO3_STATUS"
			GCP200SetLeg("CO3_STATUS",oModlic:GetValue('CO3_STATUS'))		
		ElseIf b == "CO2_STATUS"
			GCP200SetLeg("CO2_STATUS",oModProd:GetValue('CO2_STATUS'))	
		ElseIf b == "CP3_STATUS"
			GCP200SetLeg("CP3_STATUS",oModLote:GetValue('CP3_STATUS'))
		EndIf	
	EndIf	
	
	If lRefresh
		oView := FwViewActive()
		If b == "CO3_STATUS"
			oView:Refresh("VIEW_CO3")
		ElseIf b == "CO2_STATUS"
			oView:Refresh("VIEW_CO2")
		ElseIf b == "CP3_STATUS"
			oView:Refresh("VIEW_CP3")
		Else
			oView:Refresh("VIEW_CO2")
			oView:Refresh("VIEW_CO3")
			oView:Refresh("VIEW_CP3")
		EndIf	
	EndIf	
EndIf
FWRestRows( aSaveLines )

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200SetLeg(cCampo,cValor)
Rotina responsável pelo preenchimento do campo de legenda para os
produtos do edital de acordo com o status.
@author Alexandre.Gimemez
@since 09/10/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function GCP200SetLeg(cCampo)

Local oModel		:= FWModelActive() 
Local cValor := "" 
Local cRet			:= "BR_VERDE"   

IF INCLUI
	cValor:= "1"
Else
	If cCampo == "CO2_STATUS"
		cValor := CO2->CO2_STATUS
	ElseIf cCampo == "CO3_STATUS"
		cValor := CO3->CO3_STATUS
	ElseIf cCampo == "CP3_STATUS"
		cValor := CP3->CP3_STATUS
	EndIf
Endif
	
If oModel:GetOperation() <> MODEL_OPERATION_DELETE
	If  cCampo == "CO2_STATUS"
		If cValor == '1'
			cRet := "BR_VERDE"
		ElseIf cValor == '2'
			cRet := "BR_VERMELHO"
		ElseIf cValor == '3'
			cRet := "BR_PRETO"
		ElseIf cValor == '4'
			cRet := "BR_AMARELO"
		Endif		
	ElseIf cCampo == "CO3_STATUS"
		If !Empty(CO3->CO3_CODIGO) 
			If cValor == '1'
				cRet := "BR_VERDE"
			ElseIf cValor == '2'
				cRet := "BR_VERMELHO"
			ElseIf cValor == '3'
				cRet := "BR_PRETO"
			ElseIf cValor == '4'
				cRet := "BR_AMARELO"
			ElseIf cValor == '5'
				cRet := "AVGLBPAR1"
			ElseIf cValor == '6'
				cRet := "BR_MARROM"
			EndIf
		EndIf
	ElseIf  cCampo == "CP3_STATUS"
		If cValor == '1'
			cRet := "BR_VERDE"
		ElseIf cValor == '2'
			cRet := "BR_VERMELHO"
		ElseIf cValor == '3'
			cRet := "BR_PRETO"
		ElseIf cValor == '4'
			cRet := "BR_AMARELO"
		Endif	
	EndIf
EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GCPGeraAnl()
Rotina para incluir a opção no Edital para visualizar, incluir, alterar e excluir Análise de Mercado.
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCPGeraAnl(cAlias,nRecNo,nOpc)
Local aArea 
Local oModel
Local cStrOpc
Local lRet := .T.

If nOpc == 1
	cStrOpc := STR0012
ElseIf nOpc == 2
	cStrOpc := STR0010
ElseIf nOpc == 4
	cStrOpc := STR0011
ElseIf nOpc == 5
	cStrOpc := STR0013
EndIf


If nOpc <> 1
	nOpc := nOpc + 1 	
EndIf	
 
  
aArea  := COM->(GetArea())
oModel := FWLoadModel('GCPA100')
	
COM->(DbSetOrder(2))
COM->(Dbseek(xFilial("COM")+CO1->CO1_CODEDT+CO1->CO1_NUMPRO))
	
If CO1->(Eof())
	Help("",1,"GCPAEDITAL") //Não foi selecionado um Edital para a analise de mercado.
	lRet := .F.
EndIf 

If CO1->CO1_MODALI == "LL"
	Help("", 1, STR0061,  , STR0203 , 1, 1)//A opção de Analise de mercado não está disponivel para a modalidade Leilão.
	lRet := .F.
EndIf

If lRet
	If nOpc == 3 .And. COM->(Found())
			Help("",1,"GCPAJAGRAV") //Análise de Mercado já cadastrada.
			lRet := .F.
	ElseIf nOpc # 3
		If !COM->(Found())
			Help("",1,"GCPANOANL") //Análise de Mercado não encontrada.
			lRet := .F.
		ElseIf nOpc <> 1 .And. COM->COM_STATUS <> "3" // Gerada por Edital
			Help("",1,'GCPAJAGER') //O Edital foi gerado a partir da rotina de Análise de Mercado e esta não poderá sofrer manutenções.
			lRet := .F.
		EndIf
	EndIf
EndIf
	
If lRet
	If nOpc # 3
		If CO1->CO1_AVAL = '1'                                    
			FWExecView(cStrOpc,"GCPA100",nOpc,,{||.T.})
		ElseIf CO1->CO1_AVAL = '2'                                      
			FWExecView(cStrOpc,"GCPA101",nOpc,,{||.T.})
		EndIf                                                       
	ElseIf nOpc = 3 .And. CO1->CO1_ETAPA <> Alltrim("ED")
		Help("",1,"GCPANAELAB",,STR0066+Alltrim(CO1->CO1_CODEDT)+STR0065,1,1) // Não é possível incluir Análise de Mercado por meio do edital xxxxxxxx, pois o mesmo não se encontra em estado de Elaboração.//' ,pois o mesmo não se encontra em estado de Elaboração.'//'Não é possível incluir Análise de Mercado por meio do edital '
	Else
		If CO1->CO1_AVAL = '1'
			FWExecView(STR0012,"GCPA100",MODEL_OPERATION_INSERT,,{||.T.})
		ElseIf CO1->CO1_AVAL = '2'
			FWExecView(STR0012,"GCPA101",MODEL_OPERATION_INSERT,,{||.T.})
		EndIf
	EndIf		
EndIf

RestArea(aArea)


Return	NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200EnWf(cEventID, cMensagem)
Função para enviar um WF do edital notificando os participantes de alguma alteração.
@author antenor.silva	
@since 24/09/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCP200EnWf(cEventID, cMensagem)
Default cEventID	:= "058"	//-- Alteracao no Andamento do Edital [TOTVS Licitacoes] - Event View
Default cMensagem	:= ""

EventInsert(FW_EV_CHANEL_ENVIRONMENT, FW_EV_CATEGORY_MODULES, cEventID,FW_EV_LEVEL_INFO,""/*cCargo*/,STR0067,cMensagem)//"Edital"

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200Perm()
Valida a permissão do usuário e/ou grupo para dar andamento no edital.
@author antenor.silva	
@since 25/09/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCP200Perm()
Local cView := ""	

cView := Iif(CO1->CO1_AVAL == '1',"GCPA200","GCPA201")
FwExecView(STR0068,cView,MODEL_OPERATION_UPDATE)	// Criar STR//'ANDAMENTO'

Return


//-------------------------------------------------------------------
/*{Protheus.doc} GCP200Praz
Obtem o prazo conforme a Lei

@author Alex Egydio
@since 27/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCP200Praz()
Local oModel	:= 	FWModelActive()
Local cCodEdt	:=	oModel:GetValue('CO1MASTER','CO1_CODEDT')
Local cNumPro	:=	oModel:GetValue('CO1MASTER','CO1_NUMPRO')
Local cRevisa	:= 	oModel:GetValue('CO1MASTER','CO1_REVISA')
Local cModali	:= 	oModel:GetValue('CO1MASTER','CO1_MODALI')
Local cTipo	:= 	oModel:GetValue('CO1MASTER','CO1_TIPO')
Local cEspeci	:= 	oModel:GetValue('CO1MASTER','CO1_ESPECI')
Local cTpExec	:= 	oModel:GetValue('CO1MASTER','CO1_EXEC')
Local cRegExe	:= 	oModel:GetValue('CO1MASTER','CO1_REGEXE')
Local cLei		:= 	oModel:GetValue('CO1MASTER','CO1_LEI') 
Local cLeiDesc:= 	""
Local nDias	:= 0

//-- Prazo minimo ate o recebimento das propostas ou da realizacao do evento
//-- CP2_FILIAL+CP2_CODEDT+CP2_NUMPRO+CP2_ETAPA+CP2_REVISA
//-- Obtem Prazo para andamento da Etapa AE - Abertura de Envelopes
CP2->(DbSetOrder(1))
If CP2->(DbSeek(xFilial("CP2")+cCodEdt+cNumPro+cRevisa+"AE"))

	If	cLei == "1"
		
		If	cModali == "CS"			//-- Concurso
			
			nDias := 45
			cLeiDesc  := STR0069  //"Lei 8.666/93, Art. 21, Paragrafo 2o, Inciso I Alinea a) - 45 dias"
			
		ElseIf cModali == "CC"		//-- Concorrencia
			
			//-- Lei 8.666 - Art. 6 - inciso I
			//-- Especie "Obra/Servicos de Engenharia" e Execucao da Obra "Indireta" e Regime de Execucao Indireta "Empreitada Integral"
			If	(cEspeci=="1" .And. cTpExec=="2" .And. cRegExe=="4")
				nDias := 45
				cLeiDesc  := STR0071+CRLF+STR0070  //"Lei 8.666/93, Art. 21, Paragrafo 2o, Inciso I Alinea b) - 45 dias"//"Lei 8.666/93, Art. 6 Inciso I"
	
			//-- ou Tipo igual a Melhor Tecnica ou Tecnica e Preco
			ElseIf	cTipo $ "MT*TP"
				nDias := 45
				cLeiDesc  := STR0072  //"Lei 8.666/93, Art. 21, Paragrafo 2o, Inciso I Alinea b) - 45 dias"
			Else
				nDias := 30
				cLeiDesc  := STR0073  //"Lei 8.666/93, Art. 21, Paragrafo 2o, Inciso II Alinea a) - 30 dias"
			EndIf
			
		ElseIf cModali == "TP"		//-- Tomada de Preco
		
			//-- ou Tipo igual a Melhor Tecnica ou Tecnica e Preco
			If	cTipo $ "MT*TP"
				nDias := 30
				cLeiDesc  := STR0074  //"Lei 8.666/93, Art. 21, Paragrafo 2o, Inciso II Alinea b) - 30 dias"
			Else
				nDias := 15
				cLeiDesc  := STR0075  //"Lei 8.666/93, Art. 21, Paragrafo 2o, Inciso III - 15 dias"
			EndIf	
		
		ElseIf cModali == "LL"		//-- Leilao
		
			nDias := 15
			cLeiDesc  := STR0076  //"Lei 8.666/93, Art. 21, Paragrafo 2o, Inciso III - 15 dias"
		
		ElseIf cModali == "CV"		//-- Convite
		
			nDias := 5
			cLeiDesc  := STR0077  //"Lei 8.666/93, Art. 21, Paragrafo 2o, Inciso IV - 5 dias"
		
		EndIf
	
	ElseIf cLei == "3"	//-- Pregao
	
			nDias := 8
			cLeiDesc  := STR0078//"Lei 10.520/02, Art. 4, Inciso V"
			 
	ElseIf cLei == "4" // -- RDC
		
		If cEspeci == "2"
		
			If cTipo == "MP"
				nDias := 5
				cLeiDesc := "Lei 12.462, Art. 15, Inciso I" 
			Else
				nDias := 10
				cLeiDesc := "Lei 12.462, Art. 15, Inciso I" 
	EndIf
			
		ElseIf cEspeci == "1"
		
			If cTipo == "MP"
				nDias := 15
				cLeiDesc := "Lei 12.462, Art. 15, Inciso II" 
			Else
				nDias := 30
				cLeiDesc := "Lei 12.462, Art. 15, Inciso II" 
			EndIf
			
		ElseIf cTipo == "MO"
		
			nDias := 10
			cLeiDesc := "Lei 12.462, Art. 15, Inciso III" 
			
		ElseIf	cTipo $ "MT*TP"
		
			nDias := 30
			cLeiDesc := "Lei 12.462, Art. 15, Inciso IV"
	
		EndIf		
		 
	EndIf

	RecLock("CP2",.F.)
	CP2->CP2_PRAZO := nDias
	MsUnLock()
	nDias := 0
EndIf

If CP2->(DbSeek(xFilial("CP2")+cCodEdt+cNumPro+cRevisa+"PB"))

	If	cLei == "1"
		If	cModali == "LL"		//-- Leilao

			nDias := 15
			
		EndIf
	EndIf

	RecLock("CP2",.F.)
	CP2->CP2_PRAZO := nDias
	MsUnLock()
	nDias := 0
	
EndIf


Return Nil
//-------------------------------------------------------------------
/*{Protheus.doc} A200VldFor()
Valida a habilitacao do fornecedor.
@author Flavio Lopes Rasta	
@since 25/09/2013
@version 1.0
@return lRet
*/
//-------------------------------------------------------------------
Function A200VldFor(oModelCO3)
Local lRet:=.T.
Local nAux 		:= 0
Local aSaveLines	:= FWSaveRows()

For nAux := 1 To oModelCO3:Length()
	oModelCO3:GoLine( nAux )
	//-- Fornecedor Inabilitado	
	If oModelCO3:GetValue('CO3_STATUS') == '6'
		lRet:=.F.
		Exit
	Endif
Next

FWRestRows( aSaveLines )

Return lRet

/**-------------------------------------------------------------------------------------
{Protheus.doc} A200Legend()
Apresenta tela de legenda para produtos e licitantes 


@param: Nil
@author: Flavio Lopes Rasta
@since: 27/09/2013
-------------------------------------------------------------------------------------**/
Function A200Legend()
Local aLeg             := {}

aAdd(aLeg,{"BR_VERDE"     	,STR0079 })	    //"HABILITADO"
aAdd(aLeg,{"BR_AMARELO"  	,STR0080 })	    //"IMPUGNADO"
aAdd(aLeg,{"AVGLBPAR1"		,STR0117 })		//"LICITANTE VENCEDOR" })    
aAdd(aLeg,{"BR_VERMELHO"  	,STR0081 })		//"REVOGADO"
aAdd(aLeg,{"BR_MARROM"  	,STR0082 })	    //"INABILITADO"
aAdd(aLeg,{"BR_PRETO"  		,STR0083 })		//"ANULADO"

BrwLegenda(STR0084,STR0157 ,aLeg) //"LEGENDA" //"PRODUTOS/LICITANTES"

Return

//-------------------------------------------------------------------
/*{Protheus.doc} A200VldPrz
Verifica se o andamento da etapa esta sendo efetuada no prazo

@author Alex Egydio
@since 27/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function A200VldPrz(oModel)
Local aAreaAnt	:= GetArea()
Local aAreaCP2	:= CP2->(GetArea())
Local lRet		:= .T.
Local cCodEdt	:= ""
Local cNumPro	:= ""
Local cRevisa	:= ""
Local cEtapa	:= ""
Local cEtpAnt	:= ""
Local cModali	:= ""
Local cMsg		:= ""
Local dDtIni	:= CtoD("")
Local nDias		:= 0

cCodEdt := CO1->CO1_CODEDT
cNumPro := CO1->CO1_NUMPRO
cRevisa := CO1->CO1_REVISA
cEtapa	:= CO1->CO1_ETAPA
cModali	:= CO1->CO1_MODALI
	
//-- Posiciona Edital X Etapa de Licitacao
CP2->(DbSetOrder(1))
lRet := CP2->(DbSeek(xFilial("CP2")+cCodEdt+cNumPro+cRevisa+cEtapa))
	
If	lRet
	cEtpAnt := CP2->CP2_ETPANT
	If	!Empty(cEtpAnt)
		nDias := CP2->CP2_PRAZO
		lRet := CP2->(DbSeek(xFilial("CP2")+cCodEdt+cNumPro+cRevisa+cEtpAnt))
		If	lRet
			dDtIni := CP2->CP2_DATA
				
			lRet := ( dDataBase >= GCPWorkDay(dDtIni,nDias,.F.,.F.,.F.) )
				
			If	!lRet
				cMsg := AllTrim(Posicione("SX5",1,xFilial("SX5")+"LE"+cEtapa,"X5_DESCRI"))
				cMsg += STR0085 + AllTrim(Posicione("SX5",1,xFilial("SX5")+"LF"+cModali,"X5_DESCRI"))//" com Modalidade "
				cMsg += STR0086+DToC(GCPWorkDay(dDtIni,nDias,.F.,.F.,.F.))//", deverá iniciar em "
	
				Help("",1,"A200VldPrz",,cMsg,4,1)
			EndIf
				
		EndIf		
	EndIf
EndIf

RestArea(aAreaCP2)
RestArea(aAreaAnt)
Return lRet

/*-------------------------------------------------------------------
{Protheus.doc} GCPAVigCO3
Verifica se a data de vigência habilitração respeita o Art. 32 da Lei 
8.666

@author Flavio Lopes Rasta
@since 25/09/2013
@version P11.80
-------------------------------------------------------------------*/
Function GCPAVigCO3(oModelCO3)
Local aArea		:= GetArea()
Local lRet			:=.T.
Local nAux 		:= 0
Local cCodForn		:= ""
Local cLojForn		:= ""
local cStatus		:= ""		
Local aSaveLines	:= FWSaveRows()
COR->(DbSetOrder(1))

For nAux := 1 To oModelCO3:Length()
	oModelCO3:GoLine( nAux )

	If !oModelCO3:IsDeleted()

		cCodForn 	:= oModelCO3:GetValue('CO3_CODIGO')
		cLojForn 	:= oModelCO3:GetValue('CO3_LOJA')				
		cStatus		:= oModelCO3:GetValue('CO3_STATUS')
	
		If COR->(DbSeek(xFilial("COR")+cCodForn+cLojForn))
			If !(COR->COR_DTHABI > dDataBase .AND. COR->COR_DTHABI <= dDataBase+365)
				If cStatus $ '1|4|5'  
					lRet := .F.
				EndIf
			EndIf
		Endif				

	EndIf

Next

RestArea(aArea)

FWRestRows( aSaveLines )
				
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VldObs()
Define o campo de observação como obrigatório caso o fornecedor
esteja Revogado ou Anulado

@author Flavio Lopes Rasta
@since 25/09/2013
@version P11.80
/*/
//-------------------------------------------------------------------
Function A200VldObs(oModelCO3)
Local lRet			:=.T.
Local nAux 		:= 0
Local aSaveLines	:= FWSaveRows()

For nAux := 1 To oModelCO3:Length()
	oModelCO3:GoLine( nAux )				
	If	!oModelCO3:IsDeleted() .And. oModelCO3:GetValue('CO3_STATUS') $ '2|3' .AND. Empty(oModelCO3:GetValue('CO3_OBS')) 
		lRet := .F.
		Exit
	Endif	
Next
					
FWRestRows( aSaveLines )

If	!lRet
	Help(" ",1,"GCP200Obs")	//"Informe a observação para os licitantes com status Revogado ou Anulado"
EndIf
					
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200BlqSta()
Bloqueia o campo CO3_STATUS quando o status é diferente de habilitado
ou inabilitado

@author Flavio Lopes Rasta
@since 25/09/2013
@version P11.80
/*/
//-------------------------------------------------------------------
Function A200BlqSta()
Local lRet			:=.T.
Local cStatus		:= FwFldGet( 'CO3_STATUS' )

If (cStatus $ '4|5|7') .And. (FwFldGet( 'CO1_ETAPA' ) <> 'RM')
	lRet:= .F.
Endif	
					
Return lRet


//-------------------------------------------------------------------
/*/ {Protheus.doc} GCP200Imed()
Libera a opção de escolha no campo Entrega Imediata (CO1_IMEDIA) quando a Modalidade é 
Concorrência, Tomada de Preço, Dispensas ou Inexigibilidade.
@author José Eulálio	
@since 27/09/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCP200Imed()
Local lRet := .T.

If (FwFldGet("CO1_MODALI") $ "CC|TP|DL|IN|LL") .AND. (FwFldGet("CO1_LEI") == "1")		
	lRet := .T.
ElseIf (FwFldGet("CO1_MODALI") $ "CC") .AND. (FwFldGet("CO1_LEI") == "2")		
	lRet := .T.
Else
	lRet := .F.		
EndIf

Return lRet

//-------------------------------------------------------------------
/*/ {Protheus.doc} GCP200Libe()
When no campo Entrega Imediata (CO1_IMEDIA) para liberar de acordo com a modalidade
@author José Eulálio	
@since 27/09/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCP200Libe()
Local lRet := .T.
Local dDtAber := ""

dDtAber := CO1->CO1_DTABER

If FwFldGet("CO1_LEI") == "4" // Atualiza RDC
	lRet := .F.
ElseIf (FwFldGet("CO1_MODALI") $ "CC|TP|DL|IN|LL") .AND. (FwFldGet("CO1_LEI") == "1") .AND. Empty(FwFldGet("CO1_DTPUBL")) 		
	lRet := .T.
ElseIf (FwFldGet("CO1_MODALI") $ "CC") .AND. (FwFldGet("CO1_LEI") == "2") .AND. Empty(FwFldGet("CO1_DTPUBL"))
	lRet := .T.
Else
	lRet := .F.	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/ {Protheus.doc} GCP200Regr
Valid do campo regra para atualizar o campo Imedia.
@author Antenor Silva	
@since 12/02/2014
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCP200Regr()
Local oModel := FWModelActive()

If FwFldGet("CO1_REGRA") == "004" // Atualiza RDC
	oModel:GetModel("CO1MASTER"):LoadValue("CO1_IMEDIA","2")
	oModel:GetModel("CO1MASTER"):LoadValue("CO1_COPC","1")
Else
	oModel:GetModel("CO1MASTER"):LoadValue("CO1_MODISP","")
EndIf

If !(FwFldGet("CO1_REGRA") $ "004|003") // Atualiza forma de licitação
	oModel:GetModel("CO1MASTER"):LoadValue("CO1_FORMLC","")
EndIf

Return .T.

//-------------------------------------------------------------------
/*/ {Protheus.doc} GCP200ImLib
Valida Modalidade e Regra para alterar o campo Entrega Imediata
@author José Eulálio	
@since 27/09/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCP200ImLib()
Local lRet := .T.
Local oModel := FWModelActive()

If !(FwFldGet("CO1_MODALI") $ "CC|TP|DL|IN|LL")
	oModel:LoadValue("CO1MASTER","CO1_IMEDIA","2")
ElseIf (FwFldGet("CO1_LEI") == "2") .AND. !(FwFldGet("CO1_MODALI") $ "CC")
	oModel:LoadValue("CO1MASTER","CO1_IMEDIA","2")
ElseIf (FwFldGet("CO1_LEI") == "3")
	oModel:LoadValue("CO1MASTER","CO1_IMEDIA","2")
	
EndIf

Return lRet  

//-------------------------------------------------------------------
/*/{Protheus.doc} A200WhnDis()
Função do When utilizado para liberação dos campos de lei

@author guilherme.pimentel
@return lRet Resultado da verificação 
@since 30/09/2013
@version 1.0
/*/
//------------------------------------------------------------------

Function A200WhnDis()
Local lRet := .T.

dbSelectArea("CPB")
dbSetOrder(2)
dbGoTop()
lRet := CPB->(DbSeek(xFilial("CPB")+FwFldGet('CO1_MODALI')))

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VldDsp(oModel)
Função de validação dos paragrafos relacionado a dispensas

@author guilherme.pimentel
@param oModel Modelo ativo
@return lRet Resultado da verificação 
@since 30/09/2013
@version 1.0
/*/
//------------------------------------------------------------------

Function A200VldDsp(oModel)
Local lRet := .T.
Local oModelCO1 := oModel:GetModel( 'CO1MASTER' )

If (oModelCO1:GetValue('CO1_LEI') == '1') .And. (Trim(oModelCO1:GetValue('CO1_ARTIGO')) == '24')
	If (Trim(oModelCO1:GetValue('CO1_PARAG')) == 'I') .And. (oModelCO1:GetValue('CO1_ESPECI') <> '1') 
		//(Criar validação do valor e de espécie) Obras e serviço de engenharia
		lRet := .F.
		cMsg := STR0087		//"Para a utilização desse parágrafo de dispensa é necessário que a espécie seja Obras e Serviço de Engenharia."
	
	ElseIf (Trim(oModelCO1:GetValue('CO1_PARAG')) == 'II') .And. (oModelCO1:GetValue('CO1_ESPECI') <> '2') 
		//(Criar validação do valor e de espécie) Compras e outros
		lRet := .F.
		cMsg := STR0088		//"Para a utilização desse parágrafo de dispensa é necessário que a espécie seja Compras e Outros."
	
	ElseIf (Trim(oModelCO1:GetValue('CO1_PARAG')) == 'IV')
		//(Validar vigência)
		If (oModelCO1:GetValue('CO1_TPPRAZ') == '1' .And. oModelCO1:GetValue('CO1_PRAZO') > 180) //Dia
			lRet := .F.
		ElseIf (oModelCO1:GetValue('CO1_TPPRAZ') == '2' .And. oModelCO1:GetValue('CO1_PRAZO') > 6) //Mes
			lRet := .F.
		EndIf
		cMsg := STR0089//"Para a utilização desse parágrafo de dispensa é necessário que a vigência seja menor que 180 dias."
		
	ElseIf (Trim(oModelCO1:GetValue('CO1_PARAG')) == 'V') .And. Empty(oModelCO1:GetValue('CO1_EDTANT'))
		//(Criar licitação relacionada)
		lRet := .F.
		cMsg := STR0090		//"Para a utilização desse parágrafo de dispensa é necessário que o edital seja uma cópia de outro."
	
	ElseIf (Trim(oModelCO1:GetValue('CO1_PARAG')) == 'VII') .Or. (Trim(oModelCO1:GetValue('CO1_PARAG')) == 'X') .Or. (Trim(oModelCO1:GetValue('CO1_PARAG')) == 'XX')
		//(Necessário análise de mercado)
		lRet := ExistAM(oModelCO1:GetValue('CO1_CODEDT'),oModelCO1:GetValue('CO1_NUMPRO'))
		cMsg := STR0091//"Para a utilização desse parágrafo de dispensa é necessário fazer uma análise de mercado previamente."
	
	EndIf
	
	If !lRet
		Help("",1,"A200VldDsp",,cMsg,4,1)
	EndIf

EndIf  

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200VldA(oModel)
Valida se é o andamento que está acontecendo.
@author antenor.silva	
@since 30/09/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCP200VldA(oModel)
Local cUser	:= Alltrim(RetCodUsr())
Local aGrp		:= UsrRetGrp()
Local lRet 	:= .T.
  
If IsInCallStack("GCP200PERM") .And. lRet

	If CO1->CO1_STATUS == "2"
		Help("",1,"A200VldEnc") // Edital encerrado, permitido apenas visualização.
		lRet := .F.
	EndIf
	
	If CO1->CO1_STATUS == "5"
		Help("",1,"A200VldFrc") // Edital deserto, permitido apenas visualização.
		lRet := .F.
	EndIf
	
	If lRet .And. !(lRet := GCP110Perm(cUser,aGrp,CO1->CO1_ETAPA))
		Help('',1,'GCP200Perm') // Usuário e/ou Grupo sem permissão para dar andamento na atual etapa do edital.
		lRet := .F.
	EndIf

	If	lRet
		lRet := GCPChkData(dDataBase,STR0092,,CO1->CO1_DTABER,CO1->CO1_TPPRAZ,CO1->CO1_PRAZO)//"Andamento"
	EndIf
	
EndIf

// Valida Integração
If lRet .And. oModel:GetOperation() != MODEL_OPERATION_INSERT .And. oModel:GetOperation() != MODEL_OPERATION_VIEW
	//Edital sem Integração ou Impugnação / Questionamento / Errata / Resultado, Cancelar ComprasNet
	If CO1->CO1_STATUS # '7'  .Or. ISinCallStack("GCPA200IP") .Or. IsInCallStack("GCPA200QU") ;
		.Or. IsInCallStack("GCP200ERR") .Or. IsInCallStack("A200MsgCN") .Or. IsInCallStack("GCPCNExcl") ; 
		.Or. IsInCallStack("GCP200REV")
		lRet := .T. 
	Else
		lRet := .F.
		Help(' ', 1,'A200INTEG')	 //Edital encontra-se em  'Integração - Gestão de Certame'. Somente é permitido visualização.
	EndIf
EndIf

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200VLMP(nValor)
Calcula a margem de preferência por item.
@author antenor.silva	
@since 01/10/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCP200VLMP(nValor)
Local cCodigo 		:= FwFldGet('CO2_CODPRO')
Local cFor			:= FwFldGet('CO3_CODIGO')
Local cLoj			:= FwFldGet('CO3_LOJA')
Local lRet			:=	.T.

SA2->(DbSetOrder(1))
If SA2->(dbSeek(xFilial("SA2") +cFor+cLoj))
	lRet := ((SA2->A2_PAIS <> "105") .And. !Empty(SA2->A2_PAIS))
	If lRet	
		SB5->(DbSetOrder(1)) //B5_FILIAL+B5_COD   
		lRet := SB5->(DbSeek( xFilial("SB5") +cCodigo))
		If lRet
			If !Empty(SB5->B5_MARGPRE)
				nValor := nValor * (1+SB5->B5_MARGPRE)
			EndIf
		EndIf	
	EndIf	
EndIf
Return (nValor)

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VForEs(oModel)
Verifica se o fornecedor selecionada é estrangeiro e valida se existe 
	margem de preferência mais indicada para a contratação.
@author antenor.silva	
@since 03/10/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function A200VForEs(oModel)
Local lRet			:= .T.
Local oModelCO2 	:= oModel:GetModel('CO2DETAIL')
Local oModelCO3 	:= oModel:GetModel('CO3DETAIL')
Local n1Cnt			:= 0
Local n2Cnt			:= 0
Local lFirst		:= .T.
Local nVlrPre		:= 0
Local nVlrLan		:= 0 // Melhor lance nacional
Local cJustifica	:=	""
Local aSaveLines	:= FWSaveRows()
Local nCont			:= 0
Local lForE			:= .F.

// -- Verifica se existe fornecedor estrangeiro participando do edital
For nCont	:= 1 To oModelCO3:Length()
	oModelCO3:GoLine ( nCont )
	If !oModelCO3:IsDeleted()
		If SA2->(dbSeek(xFilial("SA2")+oModelCO3:GetValue("CO3_CODIGO")+oModelCO3:GetValue("CO3_LOJA"))) .And. !Empty(SA2->A2_PAIS) .And. SA2->A2_PAIS <> "105"
			lForE := .T.
			Exit			
		EndIf
	EndIf
Next

// -- Verifica se existe margem de preferência mais indicada para a contratação.
If lForE
	For n2Cnt := 1 To oModelCO2:Length()
		oModelCO2:GoLine( n2Cnt )
		lFirst := .T.
		For n1Cnt := 1 To oModelCO3:Length()
			oModelCO3:GoLine( n1Cnt )
			If	!oModelCO3:IsDeleted()				
				If	lFirst
					If 	oModelCO3:GetValue("CO3_TIPO") == "2" // Quando o licitante for FORNECEDOR.
						If	SA2->(dbSeek(xFilial("SA2")+oModelCO3:GetValue("CO3_CODIGO")+oModelCO3:GetValue("CO3_LOJA"))) .And. !Empty(SA2->A2_PAIS) .And. SA2->A2_PAIS <> "105"   // Fornecedor Estrangeiro?
							nVlrPre		:= oModelCO3:GetValue("CO3_VLRPRE")
							cJustifica		:= oModelCO3:GetValue("CO3_OBS")
						EndIf
					EndIf
					lFirst := .F.
				Else					
					nVlrLan := MIN(nVlrPre,oModelCO3:GetValue("CO3_VLRPRE"))
				EndIf
			EndIf
		Next
	Next
	If nVlrPre >= nVlrLan
		lRet := MSGYESNO(STR0093,STR0061)//"A margem de preferência é mais indicada para a contratação. Deseja continuar assim mesmo? "
		If lRet .And. Empty(cJustifica)
			MSGINFO(STR0094)//"Favor preencher a Justificativa"
			lRet := .F. 
		EndIf
	EndIf
EndIf

FWRestRows( aSaveLines )
Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} A200SugWin(oModel)
Sugeri licitante vencedor

@author alexandre.gimenez
@since 04/10/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function A200SugWin(oModel)
Local lRet 		:= .T.
Local nX			:= 0
Local nY			:= 0
Local nVlWin		:= 0
Local nLicWinY	:= 0
Local oModLic		:= oModel:GetModel("CO3DETAIL")
Local lUsaLote	:= oModel:GetId() == 'GCPA201'
Local oModProd	:= IIF(lUsaLote,oModel:GetModel("CP3DETAIL"),oModel:GetModel("CO2DETAIL"))
Local aSaveLines	:= FWSaveRows()

//ordenar para menor preço



For nX := 1 to oModProd:Length()
	oModProd:GoLine(nX)
	For nY := 1 to oModLic:Length()
		oModLic:GoLine(nY)
		If oModLic:GetValue("CO3_STATUS") == '1'
			If nVlWin == 0 // Primeira Vez
				nLicWinY := nY
				nVlWin := oModLic:GetValue("CO3_VLRPRE")
			ElseIf nVlWin > oModLic:GetValue("CO3_VLRPRE")
				nLicWinY := nY
				nVlWin	:= oModLic:GetValue("CO3_VLRPRE")
			EndIf			
		EndIf
	Next nY
	// Sugestao do Sistema
	oModLic:GoLine(nLicWinY)
	oModLic:SetValue("CO3_STATUS","7") 
	nVlWin := 0
Next nX

FWRestRows( aSaveLines )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200OBS
Valida a justificativa informada
@author antenor.silva	
@since 04/10/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCP200OBS()
Local LRet			:= .T.      
Local oModel 		:= FWModelActive()     
Local oModelCO3 	:= oModel:GetModel('CO3DETAIL')
Local cJust		:= oModelCO3:GetValue('CO3_OBS')
                 
If Empty(AllTrim(cJust))
	MsgAlert(STR0095+CRLF+STR0096)	//"Lei 8.666/1993 - Art.45 Lei 10.520/2002 - Art.4, Inciso X e XVII"//"É obrigatório justificar a escolha do licitante de maior valor."
	lRet := .F.
ElseIf len(ALLTRIM(cJust)) < 30
	MsgAlert(STR0097+CRLF+STR0098)//"A justificativa informada é muito curta."//"Informe por favor uma justificativa com no mínimo trinta (30) caracteres."
	lRet := .F.			
EndIf

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} A200GerDoc(oModel,cMsg)
Geração de documentos relacionado com o Edital
@author guilherme.pimentel	
@param oModelCO1 Modelo de dados da tabela CO1
@since 07/10/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function A200GerDoc(oModel,cMsg)
Local oModelCO1 := oModel:GetModel('CO1MASTER')
Local lRet := .T. 
Local cMsgDoc := IIF(oModelCO1:GetValue('CO1_COPC')=='1',STR0099,IIF(oModelCO1:GetValue('CO1_COPC')=='2' .And.  oModelCO1:GetValue('CO1_GERDOC')=='1',STR0100,STR0101))//"Contrato"//"Pedido de Compra"//"Pedido de Venda"
// 1=Contrato;
// 2/1=Pedido de Compra;
// 2/2=Pedido de Venda;

Begin transaction 
	If MSGYESNO(STR0102 + cMsgDoc + "?",STR0122)//"Deseja realmente gerar " + "Atenção"
		If oModelCO1:GetValue('CO1_COPC')=='1' 
			lRet := A200GerCtr(oModel,@cMsg)
		ElseIf oModelCO1:GetValue('CO1_COPC')=='2' .And. oModelCO1:GetValue('CO1_GERDOC')=='1'
			lRet := GCPXGerPed()[1]
		ElseIf oModelCO1:GetValue('CO1_COPC')=='2' .And. oModelCO1:GetValue('CO1_GERDOC')=='2'
			lRet := a200GerPVd()
		EndIf
	Else
		cMsg := STR0104	//"Caso o motivo do cancelamento seja a geração da opção errada mude o valor do campo para Entrega Imediata"
		lRet := .F.
	EndIf
	
	If !lRet
		DisarmTransaction()
	EndIf
	
	
End Transaction	

Return lRet

/*-------------------------------------------------------------------
{Protheus.doc} A200GerCtr(oModel,cMsg)
Formato da geração do contrato
@author guilherme.pimentel	
@param oModel Modelo de dados
@since 21/10/2013
@version 1.0
@return NIL
-------------------------------------------------------------------*/
Function A200GerCtr(oModel,cMsg)
Local lRet := .F.

If oModel:GetValue('CO1MASTER','CO1_REMAN') == .T.
	lRet := GCPXGerCt(oModel)[1]
ElseIf oModel:GetValue('CO1MASTER','CO1_AVAL') == '1'
	lRet := GCP200Ctrs(oModel,@cMsg)
Else
	lRet := GCP201Ctrs(oModel,@cMsg)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200KeepWn()
Mantem o Solicitante em primeiro no rank com o status de ganhador

@author alexandre.gimenez
@since 04/10/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function A200KeepWn(oModLic,lRefresh)
Local aSaveLines	:= FWSaveRows()
Local nY			:= 0
Local lRet 		:= .T.
Local lWinner		:= .F.

Default lRefresh := .T.

If CO1->CO1_ETAPA == 'JP'			
	For nY := 1 to oModLic:Length()
		oModLic:GoLine(nY)	
		If oModLic:GetValue("CO3_STATUS") $ '1|5' 
			If !lWinner // Sem vencedor
				lWinner := .T.
				oModLic:LoadValue("CO3_STATUS","5")
				GCP200Leg("CO3_STATUS",lRefresh)
			Else
				oModLic:Loadvalue("CO3_STATUS","1")
				GCP200Leg("CO3_STATUS",lRefresh)
			EndIf			
		EndIf
	Next nY
EndIf

FWRestRows( aSaveLines )

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200Bloc(oModel)
Rotina para bloquear alguns modelos dependendo do etapa

@author alexandre.gimenez	 
@since 15/10/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function GCP200Bloc(oStruCO1)
Local aSaveLines	:= FWSaveRows()
Local oModel      := FWModelActive()
Local lRet			:= .T.
Local lPublic		:= !Empty(dtos(oModel:GetValue("CO1MASTER","CO1_DTPUBL"))) .And. !Empty(oModel:GetValue("CO1MASTER","CO1_CNPUBL"))  
Local lCompLote	:= !(oModel:GetValue("CO1MASTER","CO1_ETAPA") $ "JP|RM")
Local lWinner		:= GCPExistW()
Local lUsaLote	:= oModel:GetId() == 'GCPA201'
Local oModCO1		:= oModel:GetModel("CO1MASTER")
Local oModCO2		:= oModel:GetModel("CO2DETAIL")
Local oModCPT		:= oModel:GetModel("CPTDETAIL")
Local oModCO3		:= oModel:GetModel("CO3DETAIL")
Local oModCO9		:= oModel:GetModel("CO9DETAIL")
Local oModCP3		:= oModel:GetModel("CP3DETAIL")
Local oModCP6		:= oModel:GetModel("CP6DETAIL")
Local oModCPI		:= oModel:GetModel("CPIDETAIL")
Local oModCP7		:= oModel:GetModel("CP7DETAIL")
Local oModCPV		:= oModel:GetModel("CPVDETAIL")

//Condicao para bloqueio total do modelo
If IsInCallStack("GCPA200IP") .Or. IsInCallStack("GCP200ERR") ;
.Or. IsInCallStack("GCPA200QU") .Or. IsInCallStack("GCP200REV") 
	lPublic := .T.
	lWinner := .T.
	lCompLote := .T.
	If IsInCallStack("GCPA200IP") .Or. IsInCallStack("GCPA200QU")	
		// Bloqueia errata
		oModCPV:SetNoUpdateLine(.T.)
		oModCPV:SetNoInsertLine(.T.)
		oModCPV:SetNoDeleteLine(.T.)
	ElseIf  IsInCallStack("GCP200ERR") .Or. IsInCallStack("GCP200REV") 
		//Bloqueia questionamentos
		oModCP7:SetNoUpdateLine(.T.)
		oModCP7:SetNoInsertLine(.T.)
		oModCP7:SetNoDeleteLine(.T.)
	EndIf	
EndIf

oStruCO1:SetProperty( '*',MODEL_FIELD_NOUPD, lPublic)

oModCO2:SetNoUpdateLine(IF(IsInCallStack("GCP200REMA"),.F.,lPublic))
oModCO2:SetNoInsertLine(lPublic)
oModCO2:SetNoDeleteLine(lPublic)

oModCPT:SetNoUpdateLine(lPublic)
oModCPT:SetNoInsertLine(lPublic)
oModCPT:SetNoDeleteLine(lPublic)

If oModCO1:GetValue("CO1_INTEGR") == "1" .And. oModel:GetValue("CO1MASTER","CO1_ETAPA") $ "AE|HO"
	oModCO3:SetNoDeleteLine(.F.)
	oModCO3:SetNoInsertLine(.F.) 
	oModCO3:SetNoInsertLine(.F.)
Else
	oModCO3:SetNoDeleteLine(lWinner)
	oModCO3:SetNoInsertLine(lWinner)
	oModCO3:SetNoUpdateLine(IF(IsInCallStack("GCP200REMA"),.F.,lWinner))
EndIf
oModCO9:SetNoUpdateLine(lPublic)
oModCO9:SetNoInsertLine(lPublic)
oModCO9:SetNoDeleteLine(lPublic)

If !lUsaLote
	If oModCO1:GetValue("CO1_SRP") == "2" .Or. (oModCO1:GetValue("CO1_SRP") == "1" .And. oModCO1:GetValue("CO1_ETAPA")$"AT|AA") 
		oModCPI:SetNoUpdateLine(.T.)
		oModCPI:SetNoInsertLine(.T.)
		oModCPI:SetNoDeleteLine(.T.)
	EndIf
EndIf

If lUsaLote
	oModCP3:SetNoUpdateLine(IF(IsInCallStack("GCP200REMA"),.F.,lPublic))
	oModCP3:SetNoInsertLine(lPublic)
	oModCP3:SetNoDeleteLine(lPublic)
	If !lCopia
		If oModCO1:GetValue("CO1_INTEGR") == "1"
			 lCompLote := .F.
		EndIf
		oModCP6:SetNoUpdateLine(IF(IsInCallStack("GCP200REMA"),.F.,lCompLote))
	EndIf
EndIf

FWRestRows( aSaveLines )

Return lRet
//-------------------------------------------------------------------
/*{Protheus.doc} GCP200VlPt()
Rotina para bloquear o modelo do Órgão Participante na Ata dependendo da opção do SRP

@author José Eulálio	 
@since 30/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function GCP200VlPt()
Local oModel      	:= FWModelActive()
Local oModCPI		:= oModel:GetModel("CPIDETAIL")
Local lRet 		:= .T.
Local nI			:= 0
Local aSaveLines	:= FWSaveRows()

If M->CO1_SRP == "2"
	oModCPI:SetNoUpdateLine(.T.)
	oModCPI:SetNoInsertLine(.T.)
	oModCPI:SetNoDeleteLine(.T.)
	
	CNTA300BlMd(oModCPI, .F.)
	
	For nI := 1 To oModel:GetModel( 'CO2DETAIL' ):Length()
		oModel:GetModel( 'CO2DETAIL' ):GoLine(nI)
		CNTA300DlMd(oModCPI,"CPI_CODORG")
	Next nI		
	
	CNTA300BlMd(oModCPI, .T.)
	
Else
	oModCPI:SetNoUpdateLine(.F.)
	oModCPI:SetNoInsertLine(.F.)
	oModCPI:SetNoDeleteLine(.F.)
EndIf
FWRestRows( aSaveLines )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200REMA
Processo Remanescente
@author guilherme.pimentel	
@since 04/10/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function GCP200REMA()
Local lRet  := .T. 
Local cView := ""

//Validação da etapa
If CO1->CO1_STATUS == '3'
	Help("",1,"A200REMAN")//"O edital ja se encontra no processo de remanescente"
ElseIf CO1->CO1_MODALI $ 'DL|IN'
	Help("",1,"A200REMADI")//"O processo de remanescente não se aplica para Dispensa ou Inexigibilidade"
ElseIf CO1->CO1_GERDOC == '2' .And. CO1->CO1_COPC <> '3' 
	Help("",1,"A200REMAVD")//"O processo de remanescente não se aplica a edital que gera documentos de venda"
ElseIf CO1->CO1_ETAPA == 'FI'
	
	//Verificação de saldo e fornecedores disponiveis
	If GCPXVlRem(CO1->CO1_CODEDT,CO1->CO1_NUMPRO,(CO1->CO1_AVAL == '2'))
		//Verifica o método de avaliação e abre a tela para edição
		cView := IF(CO1->CO1_AVAL == '1',"GCPA200","GCPA201")
		FWExecView (STR0158, cView, MODEL_OPERATION_UPDATE,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ , {||.T.}/*bCancel*/ ) //'REMANESCENTE'	
	EndIf 

Else
	Help("",1,"A200REMA")//"O processo de remanescente somente se aplica a editais finalizados"
EndIf 

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200RemIni(oModel)
Ajustes para o inicio do processo remanescente

@author guilherme.pimentel	 
@since 21/10/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A200RemIni(oModel)
Local oModelCO1 := oModel:GetModel("CO1MASTER")
Local oModelCO2 := oModel:GetModel("CO2DETAIL")
Local oModelCP3 := oModel:GetModel("CP3DETAIL")
Local lLote	  := (oModel:GetValue("CO1MASTER","CO1_AVAL") == "2")
Local nX := 0
Local nY := 0 

//desmarcar passando os lotes tb
oModelCO1:SetValue("CO1_ETAPA","RM")
oModelCO1:LoadValue("CO1_REMAN",.T.)
iF !lLote
	For nX := 1 to oModelCO2:Length()
		oModelCO2:GoLine(nX)
		oModelCO2:LoadValue("CO2_REMAN",.F.)
	Next nX
Else
	For nY := 1 to oModelCP3:Length()
		oModelCP3:GoLine(nY)
		For nX := 1 to oModelCO2:Length()
			oModelCO2:GoLine(nX)
			oModelCO2:LoadValue("CO2_REMAN",.F.)
		Next nX
	Next nY
EndIf
oModelCO2:GoLine(1)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VldRem()
Valid do campo CO2_REMAN

@author guilherme.pimentel	 
@since 21/10/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A200VldRem()
Local oModel    := FWModelActive()
Local oModelCO2 := oModel:GetModel('CO2DETAIL')
Local oModelCP3 := oModel:GetModel('CP3DETAIL')
Local oModelCP6 := oModel:GetModel('CP6DETAIL') 
Local lRet      := .T.
Local lChecked  := oModelCO2:GetValue('CO2_REMAN')
Local lLote	  := (oModel:GetValue("CO1MASTER","CO1_AVAL") == "2")
Local nX := 0
Local aSaveLines	:= FWSaveRows()

lret := (oModel:GetValue("CO2DETAIL","CO2_STATUS") $ '1|4') .Or. (oModel:GetValue("CO2DETAIL","CO2_STATUS") == '2' .And. !lChecked)
//Verificação de saldo do produto
If lRet
	If lChecked
		If !lLote
			If IIf(oModel:GetValue("CO1MASTER","CO1_COPC") == '3',.F., !(GCPSldItm(oModelCO2:GetValue('CO2_CODPRO'),oModelCO2:GetValue('CO2_LOTE'))))
				lRet := .F.
				Help("",1,"A200RemSld")//"Não há saldo para efetuar o remanescente nesse produto"
			EndIf
		Else
			//Verificação do saldo do lote
			For nX := 1 to oModelCO2:Length()
				oModelCO2:GoLine(nX)		
				lRet := IIf(oModel:GetValue("CO1MASTER","CO1_COPC") == '3',.T.,GCPSldItm(oModelCO2:GetValue('CO2_CODPRO'),oModelCO2:GetValue('CO2_LOTE')))
				If lRet
					Exit
				EndIf
			Next nX
			If !lRet
				Help("",1,"A200RemSldLT")//"Este lote não possui nenhum produto com saldo"
			EndIf
		EndIf
	EndIf
EndIf
//Verificações de Status
If lRet 
	If lLote
		//Marca todos os produtos do lote
		For nX := 1 to oModelCO2:Length()
			oModelCO2:GoLine(nX)		
			oModelCO2:LoadValue("CO2_REMAN",lChecked)
		Next nX
		oModelCO2:GoLine(1)
		//Verificações da composição do lote
		For nX := 1 to oModelCP6:Length()
			oModelCP6:GoLine(nX)
			IF(lChecked,oModelCP6:SetValue('CP6_PRCUN',0),oModelCP6:SetValue('CP6_PRCUN',A200RecCpl(oModelCP6)))
		Next nX
		oModelCP6:GoLine(1)
		
		//Mudança do Status do Lote
		oModelCP3:SetValue('CP3_STATUS',If(lChecked,'4','1') )
		
		//Validação dos participantes
		A200RemPar(lChecked,lLote,oModel)
		//oModelCP3:SetValue('CP3_STATUS','4')
	Else
		//Validação dos participantes
		A200RemPar(lChecked,lLote,oModel)			
	EndIf
EndIf

FWRestRows( aSaveLines )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200RemPar(lChecked,lLote,oModel)
Tratamentos relacionado aos participantes do processo remanescente

@author guilherme.pimentel	 
@since 21/10/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A200RemPar(lChecked,lLote,oModel)
Local oModelCO2 := oModel:GetModel('CO2DETAIL')
Local oModelCO3 := oModel:GetModel('CO3DETAIL')
Local oModelCP3 := oModel:GetModel('CP3DETAIL')
Local nX 		  := 1 
Local lRet 	  := .T.
Local lControle := .F.
Local lVencedor := .F.
Local aSaveLines	:= FWSaveRows()

If lChecked
	For nX := 1 to oModelCO3:Length()
		oModelCO3:GoLine(nX)
		If (oModelCO3:GetValue('CO3_STATUS')=='5') //Marca o vencedor como remanescente
			oModelCO3:SetValue('CO3_STATUS','4') // Remanescente	
		
		ElseIf (oModelCO3:GetValue('CO3_STATUS')=='1') //Verifica se existe outro interessado habilitado  
			If MSGYESNO(AllTrim(STR0111+oModelCO3:GetValue('CO3_NOME')+STR0110),"Atenção")//" atenderá as mesmas condições do vencedor anterior?"//"O fornecedor "
				oModelCO3:SetValue('CO3_STATUS','5') // Vencedor
				lControle := .T.
				Exit	
			Else
				oModelCO3:SetValue('CO3_STATUS','2') // Revogado
				oModelCO3:SetValue('CO3_OBS',oModelCO3:GetValue('CO3_OBS')+ STR0159 ) //' - Participante do processo de Remanescente'
			EndIf
		EndIf
	Next nX
	If lLote
		oModelCP3:SetValue('CP3_STATUS','4')
	EndIf
	//Controle de produtos sem participantes
	If !lControle
		
		If lLote
			Help("",1,"A200Frac",,AllTrim(STR0113+oModelCP3:GetValue('CP3_LOTE')+STR0112),4,1)//" será fracassado por falta de vencedores"//"O lote "
			For nX := 1 to oModelCO2:Length()
				oModelCO2:GoLine(nX)
				oModelCO2:SetValue('CO2_STATUS','2')
			Next nX
			oModelCP3:SetValue('CP3_STATUS','2')
		Else
			Help("",1,"A200Frac",,AllTrim(STR0115+oModelCO2:GetValue('CO2_DESCR')+STR0114),4,1)//" será fracassado por falta de vencedores"//"O produto "
			oModelCO2:SetValue('CO2_STATUS','2')
		EndIf
		
	EndIf
	oModelCO2:GoLine(1)
	oModelCO3:GoLine(1)
	
Else
	//Status dos participantes
	lVencedor := .F.
	For nX := oModelCO3:Length() to 1 Step -1
		oModelCO3:GoLine(nX)	
		If oModelCO3:GetValue('CO3_STATUS') == '2' //Revogado
			If !lVencedor
				oModelCO3:SetValue('CO3_STATUS','1') //Habilitado
			EndIf
		ElseIf oModelCO3:GetValue('CO3_STATUS') == '4' // Remanescente
			If !lVencedor
				oModelCO3:SetValue('CO3_STATUS','5') // Vencedor
				lVencedor := .T.
			EndIf
		ElseIf oModelCO3:GetValue('CO3_STATUS') == '5' // Remanescente
			oModelCO3:SetValue('CO3_STATUS','1')
		EndIf
	Next nX
	
	//Status dos produtos
	If lLote
		For nX := 1 to oModelCO2:Length()
			oModelCO2:GoLine(nX)
			oModelCO2:SetValue('CO2_STATUS','1')
		next nX
		
		oModelCP3:SetValue('CP3_STATUS',Posicione('CP3',1,xFilial('CP3')+oModelCP3:GetValue('CP3_CODEDT')+oModelCP3:GetValue('CP3_NUMPRO')+oModelCP3:GetValue('CP3_LOTE'),'CP3_STATUS'))

	Else
		oModelCO2:SetValue('CO2_STATUS','1')
	EndIf
EndIf

FWRestRows( aSaveLines )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200RecCpl(oModelCP6)
Reconstrução da composição do lote

@author guilherme.pimentel	 
@since 21/10/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A200RecCpl(oModelCP6)
Local nRet := 0
Local lRet := .T.

CP6->(DbSetOrder(1))
lRet := CP6->(DbSeek(xFilial("CP6")+oModelCP6:GetValue("CP6_CODEDT")+oModelCP6:GetValue("CP6_NUMPRO")+oModelCP6:GetValue("CP6_REVISA")+oModelCP6:GetValue("CP6_LOTE")+oModelCP6:GetValue("CP6_CODIGO")+oModelCP6:GetValue("CP6_LOJA")+oModelCP6:GetValue("CP6_CODPRO")))

If lRet
	nRet := CP6->CP6_PRCUN
Else
	nRet := 0
EndIf

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200RemGrv(oModel)
Validações finais do processo de remanescente

@author guilherme.pimentel	 
@since 21/10/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A200RemGrv(oModel)
Local lRet 	  := .T.
Local lExist 	  := .F.
Local oModelCO2 := oModel:GetModel('CO2DETAIL')
Local oModelCP3 := oModel:GetModel('CP3DETAIL')
Local lLote 	  := (oModel:GetValue("CO1MASTER","CO1_AVAL") == "2")
Local nX 		  := 1
Local nL 		  := 1

//Verificação se algum item foi marcado
If lLote
	For nL := 1 to oModelCP3:Length()
		oModelCP3:GoLine(nL)
		For nX := 1 to oModelCO2:Length()
			oModelCO2:GoLine(nX)
			If oModelCO2:GetValue("CO2_REMAN")
				lExist := .T.
				Exit
			EndIf
		Next nX
	Next nL
Else
	For nX := 1 to oModelCO2:Length()
		oModelCO2:GoLine(nX)
		If oModelCO2:GetValue("CO2_REMAN")
			lExist := .T.
			Exit
		EndIf
	Next nX
EndIf 
If !lExist	
	Help("",1,"A200REMANO")//"Nenhum produto foi marcado com a opção de remanescente."
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} A200GrHist(oModelCO1)
Gravação do Histórico do Edital
@author José Eulálio	
@param oModelCO1 Modelo de dados da tabela CO1
@since 15/10/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function A200GrHist(oModel)

Local lRet := .F.
Local oModelCO1 := oModel:GetModel('CO1MASTER')
Local oModelCO2 := oModel:GetModel('CO2DETAIL')
Local oModelCO7 := oModel:GetModel('CO7DETAIL')
Local cCodEdt := oModelCO1:getValue('CO1_CODEDT')
Local nNumPro := oModelCO1:getValue('CO1_NUMPRO')
Local cEtapa := oModelCO1:getValue('CO1_ETAPA')
Local cDesc := oModelCO1:getValue('CO1_DESETA')
Local cAcao := STR0160//"Inclusão"
Local cSeq := ""
Local cRevisa := oModelCO2:getValue('CO2_REVISA')
Local dDataMov := date()
Local cHoraMov := time()
Local cAliasCO7 := ""

Local cObs001 := ""
Local cObs002 := ""

//Libera o modelo para gravação
oModel:GetModel("CO7DETAIL"):SetNoUpdateLine(.F.)

  
//Impugnação
If IsInCallStack("GCPA200IP")
	cAcao := STR0161//"Impugnação"
EndIf 
//Questionamento
If IsInCallStack("GCPA200QU")
	cAcao := STR0162//"Questionamento"
EndIf 

//Andamento
If (IsInCallStack("GCP200PERM"))
	cAcao := STR0163//"Andamento"
EndIf 
//Alteração
If (IsInCallStack("GCP200ALT"))
	cAcao := STR0164//"Alteração"
EndIf
//-- Processo Remanescente
If	IsInCallStack("GCP200REMA")
	cAcao := STR0165//"Processo Remanescente"	
EndIf

//Verificações do Campo Observação
// Etapa de Elaboração do Edital e Análise
If cEtapa $ "ED|AN"	
	cObs001 := STR0166 + dToC(oModelCO1:getValue('CO1_DTABER')) // "Data Abertura: "
	cObs001 += " " + oModelCO1:getValue('CO1_HRABER')
	cObs001 += STR0167 + oModelCO1:getValue('CO1_MODALI') //", Modalidade: "
	cObs001 += STR0168 + oModelCO1:getValue('CO1_TIPO') //", Tipo: "
	cObs001 += STR0169 + cValToChar(oModelCO1:getValue('CO1_REGRA')) //", Regra: "			
EndIf

//Verifica se já existe registro de Histórico na CO7
CO7->(DbSetOrder(1))
If (CO7->(DbSeek(xFilial("CO7")+cCodEdt+nNumPro)))	
	
	//Busca maior registro pela sequência
	cAliasCO7 := GetNextAlias()	
	BeginSql Alias cAliasCO7
		SELECT
			CO7.CO7_SEQ,
			CO7.CO7_OBS001	
		FROM 
			%table:CO7% CO7	
		WHERE 
			CO7.CO7_FILIAL = %xfilial:CO7%
		  	AND CO7.CO7_CODEDT = %exp:cCodEdt%
		  	AND CO7.CO7_NUMPRO = %exp:nNumpro%
		  	AND CO7.%NotDel%
		ORDER BY
			CO7.CO7_SEQ
		DESC		
	EndSql
	
	//Valor para nova Sequência
	cSeq := SOMA1((cAliasCO7)->CO7_SEQ)
	
	//Adiciona linha para nova incidência no histórico	
	oModelCO7:AddLine()		
	//Atribui os valores para os campos do Histórico
	oModelCO7:setValue('CO7_CODEDT',cCodEdt)
	oModelCO7:setValue('CO7_NUMPRO',nNumPro)
	oModelCO7:setValue('CO7_REVISA',cRevisa)
	oModelCO7:setValue('CO7_SEQ',cSeq)
	oModelCO7:setValue('CO7_DTMOV',dDataMov)
	oModelCO7:setValue('CO7_HRMOV',cHoraMov)
	oModelCO7:setValue('CO7_CODUSU',RetCodUsr())
	oModelCO7:setValue('CO7_ETAPA',cEtapa)
	oModelCO7:setValue('CO7_DESETA',cDesc)
	oModelCO7:setValue('CO7_ACAO',cAcao)	
	oModelCO7:setValue('CO7_OBS001',cObs001)
	oModelCO7:setValue('CO7_OBS002',cObs002)
	lRet := .T.	
Else	
	//Caso não tenha histórico para o Edital, adiciona registro
	oModelCO7:AddLine()	
	//Atribui os valores para os campos do Histórico
	oModelCO7:setValue('CO7_CODEDT',cCodEdt)
	oModelCO7:setValue('CO7_NUMPRO',nNumPro)
	oModelCO7:setValue('CO7_REVISA',cRevisa)
	oModelCO7:setValue('CO7_SEQ',"000001")
	oModelCO7:setValue('CO7_DTMOV',dDataMov)
	oModelCO7:setValue('CO7_HRMOV',cHoraMov)
	oModelCO7:setValue('CO7_CODUSU',RetCodUsr())
	oModelCO7:setValue('CO7_ETAPA',cEtapa)
	oModelCO7:setValue('CO7_DESETA',cDesc)
	oModelCO7:setValue('CO7_ACAO',cAcao)
	oModelCO7:setValue('CO7_OBS001',cAcao)
	oModelCO7:setValue('CO7_OBS002',cAcao)
	lRet := .T.
EndIf

//Bloqueia o modelo novamente
oModel:GetModel("CO7DETAIL"):SetNoUpdateLine(.T.)

//Caso não tenha gravado no Histórico
If !lRet	
	Help("",1,"A200GrHist",,STR0129,4,1)//"Ocorreu um erro na gravação do Histórico, verifique se as informações foram preenchidas corretamente."	
EndIf

Return NIL

/*-------------------------------------------------------------------
{Protheus.doc} GCP200Ctrs(oModel,cMsg)
Função que chama o View da tela de Contratos para a geração.
@author Matheus Lando Raimundo	 
@since 07/10/2013
@version 1.0
@return NIL
-------------------------------------------------------------------*/
Function GCP200Ctrs(oModel,cMsg, aFornsSRP)
//Para a geração dos contratos é obrigatório preencher o parâmetro MV_TPPLA. 
Local cTpPla	:= SuperGetMV("MV_TPPLA", .T., "")
Local cGcpFIAP:= SuperGetMV("MV_GCPFIAP", .T., "E")
Local cTpAdt	:= SuperGetMV("MV_REMADT", .T., "")
Local lVenda	:= oModel:GetModel("CO1MASTER"):GetValue("CO1_GERDOC") == "2"
Local lRet    :=  .T.
					
Default aFornsSRP := {}
					
If	Empty(cTpPla)
	cMsg := STR0130//"É necessário preencher o parâmetro MV_TPPLA com um Tipo de Planilha válido para a geração dos contratos"
	lRet := .F.
ElseIf	CNL->( ! DbSeek(xFilial("CNL")+cTpPla) )
	cMsg := STR0131+cTpPla+STR0132 //"Tipo de Planilha " + " não cadastrado. Favor cadastrá-lo para continuar o processo" 
	lRet := .F.
ElseIf CN0->( ! DbSeek(xFilial("CN0")+cTpAdt) ) .Or. CN0->CN0_TIPO <> '1'
	cMsg := "Para utilização dos é necessário preencher o parâmetro MV_REMADT com um tipo de revisão de aditivo"
	lRet := .F.
Else
	If cGcpFIAP == 'C' .Or. lVenda 
		lRet := GCP200CtCC(oModel,@cMsg, aFornsSRP)	
	ElseIf cGcpFIAP == 'E'
		lRet := GCP200CtCE(oModel,@cMsg)
	EndIf						
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200Vncd()
Função que popula o Contrato a partir do Edital
@author Matheus Lando Raimundo	 
@since 07/10/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCP200Vncd(oModel200, oModel300, cCodigo, cLoja, cLote, nCtrs, nContrato, aFilsEnv)
Local oCNCDetail := oModel300:GetModel("CNCDETAIL")
Local lLote := oModel200:GetId() == 'GCPA201'

oModel300:SetOperation(3)                                 
oModel300:Activate()
	
CNTA300BlMd(oModel300:GetModel( 'CNCDETAIL' ), .F.)
If oModel200:GetModel('CO1MASTER'):GetValue('CO1_GERDOC') == "1"
	oCNCDetail:SetValue('CNC_CODIGO', cCodigo)
	oCNCDetail:SetValue('CNC_LOJA'  , cLoja)
ElseIf oModel200:GetModel('CO1MASTER'):GetValue('CO1_GERDOC') == "2"	
	oCNCDetail:SetValue('CNC_CLIENT', cCodigo)
	oCNCDetail:SetValue('CNC_LOJACL'  , cLoja)
EndIf

CNTA300BlMd(oModel300:GetModel( 'CNCDETAIL' ), .T.)

MsgRun(STR0170 + AllTrim(Str(nContrato)) + STR0171 + AllTrim(Str(nCtrs)), STR0172 ,{||CNTA300xEdt(oModel200, oModel300, cCodigo, cLoja, lLote, cLote, aFilsEnv)}) // "Gerando Contrato " + " de " + "Gerando Contrato(s)"

Return oModel300

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200Fils()
Função que popula o Contrato a partir do Edital na Filial de Entrega
@author Matheus Lando Raimundo	 
@since 07/10/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCP200Fils(oModel200, oModel300, cFilEdt, cFilEnt, cCodFor, cLoja, cLote,aFilsEnv, nCtrs, nContrato)
Local oCPDDetail := oModel300:GetModel("CPDDETAIL")
Local lLote 	   := oModel200:GetId() == 'GCPA201'
Local oCNCDetail := oModel300:GetModel("CNCDETAIL")

oModel300:SetOperation(3)                                 
oModel300:Activate()

If !Empty(cFilEnt)
	oCPDDetail:SetValue('CPD_FILAUT', cFilEnt)
	oCPDDetail:SetValue('CPD_NUMPLA',  Replicate("0", TamSx3('CPD_NUMPLA')[1] -1)  + '1') //'000001')
EndIf	

CNTA300BlMd(oModel300:GetModel( 'CNCDETAIL' ), .F.)

oCNCDetail:SetValue('CNC_CODIGO', cCodFor)
oCNCDetail:SetValue('CNC_LOJA'  , cLoja)

CNTA300BlMd(oModel300:GetModel( 'CNCDETAIL' ), .T.)

MsgRun(STR0170 +  AllTrim(Str(nContrato)) + STR0171 + AllTrim(Str(nCtrs)) , STR0172 ,{||CNTA300xEfl(oModel200, oModel300, cFilEdt, cFilEnt, cCodFor, cLoja, lLote, cLote, aFilsEnv)}) //"Gerando Contrato " + " de " + "Gerando Contrato(s)" 
Return oModel300


/*-------------------------------------------------------------------
{Protheus.doc} GCP200CtCC()
Função que prepara os dados para geração do Contrato a partir do Edital
@author Matheus Lando Raimundo	 
@since 07/10/2013
@version 1.0
@return NIL
-------------------------------------------------------------------*/
Function GCP200CtCC(oModel,cMsg, aFornsSRP)
Local oCO2Detail := oModel:GetModel("CO2DETAIL")
Local oCO3Detail := oModel:GetModel("CO3DETAIL")
Local oCP4Detail := IIF(oModel:GetId() $ 'GCPA320|GCPA321',Nil,oModel:GetModel("CP4DETAIL"))
Local lVenda	   := (oModel:GetModel("CO1MASTER"):GetValue("CO1_GERDOC") == "2")
Local nI 		   := 0
Local nI2 		   := 0
Local nI3 		   := 0
Local aForns 	   := {}
Local oModel300  := Nil    
Local aSaveLines := FWSaveRows()
Local cCodFor     := ""
Local cLoja       := ""
Local nGravou     := 0
Local lRet        := .F.
Local aFilsEnv   := {}
Local nX	          := 0
Local nY	          := 0
Local nXP         := 0
Local nYP         := 0
Local nP	          := 0

Default aFornsSRP := {}		
		
//Percorre o modelo e guarda em um array todos os vencedores do Edital.
For nI := 1 To oCO2Detail:Length()
	oCO2Detail:GoLine(nI)
	If (oCO2Detail:GetValue('CO2_STATUS') == '1' .Or. oCO2Detail:GetValue('CO2_STATUS') == '4') .And. (IF(CO1->CO1_REMAN,oCO2Detail:GetValue('CO2_REMAN'),.T.))  
		For nI2 := 1 To oCO3Detail:Length()
			oCO3Detail:GoLine(nI2)
			If oCO3Detail:GetValue('CO3_STATUS') == '5'										
				cCodFor := oCO3Detail:GetValue('CO3_CODIGO')
				cLoja   := oCO3Detail:GetValue('CO3_LOJA')
				
				If oModel:GetValue('CO1MASTER','CO1_SRP') == '1' .And. Len(aFornsSRP) > 0
					If aScan( aForns, {|x| AllTrim(x[1]) + AllTrim(x[2]) == AllTrim(cCodFor) +  AllTrim(cLoja)} ) == 0 					
						If aScan( aFornsSRP, {|x| AllTrim(x[1]) + AllTrim(x[2]) == AllTrim(cCodFor) +  AllTrim(cLoja)} )  > 0
							Aadd(aForns, {cCodFor, cLoja})
						EndIf	
					EndIf																			
				Else
					If aScan( aForns, {|x| AllTrim(x[1]) + AllTrim(x[2]) == AllTrim(cCodFor) +  AllTrim(cLoja)} ) == 0
						Aadd(aForns, {cCodFor, cLoja})
					EndIf						
				EndIf
											
				If oModel:GetValue('CO1MASTER','CO1_SRP') <> '1'
					For nI3 := 1 To oCP4Detail:Length()
						oCP4Detail:GoLine(nI3)
						If !Empty(oCP4Detail:GetValue('CP4_NUMSC')) 	 
							SC1->(dbSetOrder(1))
							SC1->( dbSeek(xFilial('SC1')+oCP4Detail:GetValue('CP4_NUMSC')+oCP4Detail:GetValue('CP4_ITEMSC')))
							cFilEnt := SC1->C1_FILENT 
						     	    
			    			If !Empty(cFilEnt)	 
								If aScan( aFilsEnv, cFilEnt ) == 0
									Aadd(aFilsEnv, cFilEnt)				
								EndIf
							EndIf
						EndIf						
					Next nI3
				EndIf
											
			EndIf
		Next nI2
	EndIf						
Next nI

Begin Transaction
	For nI := 1 To Len(aForns)
		oModel300:= FWLoadModel( "CNTA300" )
		If lVenda
			nGravou  := FWExecView (STR0012, "CNTA301",  MODEL_OPERATION_INSERT,/*oDlg*/ , {||.T.}, /*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,  /*bCancel*/ , /*cOperatId*/, /*cToolBar*/, GCP200Vncd(oModel, oModel300,  aForns[nI, 1], aForns[nI, 2], ,Len(aForns), nI, aFilsEnv) )	
		Else
			nGravou  := FWExecView (STR0012, "CNTA300",  MODEL_OPERATION_INSERT,/*oDlg*/ , {||.T.}, /*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,  /*bCancel*/ , /*cOperatId*/, /*cToolBar*/, GCP200Vncd(oModel, oModel300,  aForns[nI, 1], aForns[nI, 2], ,Len(aForns), nI, aFilsEnv) )
		EndIf
	
		If nGravou == 1
			cMsg := STR0133
			lRet := .F.
			oModel:Activate()
			DisarmTransaction()
			Exit
		Else
			//-- Rotina para gravar o numero do Contrato nas reservas da Ata.
			If oModel:GetValue('CO1MASTER','CO1_SRP') == '1'
				For nX := 1 to oModel:GetModel("CPIDETAIL"):Length()
					oModel:GetModel("CPIDETAIL"):Goline(nX)
					If oModel:GetModel("CPHMASTER"):GetValue("CPH_CODORG") == oModel:GetModel("CPIDETAIL"):GetValue("CPI_CODORG") //-- Somente orgao Gerenciador
						For nY := 1 To oModel:GetModel("CPEDETAIL"):Length()
							oModel:GetModel("CPEDETAIL"):GoLine(nY)
							If oModel:GetModel("CPEDETAIL"):GetValue('CPE_TIPDOC') == '1' .And. oModel:GetModel("CPEDETAIL"):GetValue('CPE_OK') 										
								For nXP:= 1 To oCO2Detail:Length()
									oCO2Detail:GoLine(nXP)				
									If oCO2Detail:GetValue('CO2_CODPRO') == oModel:GetModel("CPIDETAIL"):GetValue("CPI_CODPRO")
										For nYP := 1 To oCO3Detail:Length()
											oCO3Detail:GoLine(nYP)
											If 	oCO3Detail:GetValue('CO3_STATUS') == '5' .And. (oCO3Detail:GetValue('CO3_CODIGO') == aForns[nI, 1] .And. oCO3Detail:GetValue('CO3_LOJA') == aForns[nI, 2] )  
												oModel:GetModel("CPEDETAIL"):LoadValue("CPE_DOCMOV",CN9->CN9_NUMERO)	
											EndIf
										Next nYP
									EndIf				
								Next nXP														
							EndIf			
						Next nY
					EndIf		
				Next nX				
			EndIf
				
			lRet := .T.
		EndIf	
																																																	
		oModel300  := Nil								
	Next nI	
End Transaction	
oModel:Activate()

oCO2Detail:GoLine(1)
oCO3Detail:GoLine(1)
Return lRet

/*-------------------------------------------------------------------
{Protheus.doc} GCP200CtCE()
Função que prepara os dados para geração do Contrato a partir do Edital
@author Matheus Lando Raimundo	 
@since 07/10/2013
@version 1.0
@return NIL
-------------------------------------------------------------------*/
Function GCP200CtCE(oModel, cMsg)
Local oCO2Detail := oModel:GetModel("CO2DETAIL")
Local oCO3Detail := oModel:GetModel("CO3DETAIL")
Local oCP4Detail := oModel:GetModel("CP4DETAIL")
Local nI 		   := 0
Local nI2 		   := 0
Local nI3 		   := 0
Local oModel300  := Nil    
Local aSaveLines := FWSaveRows()
Local cCodFor     := ""
Local cLoja       := ""
Local aFils       := {}
Local cFilBkp	   := cFilAnt
Local aAreaSM0	   := SM0->(GetArea())
Local aProds     := {}
Local lRet       := .F.
Local lGeraCE    := .T.   
Local aFilsEnv   := {}
Local nGravou    := 1
Local aPrdNLoc   := {}
Local aFrnNLoc   := {}
Local aTpPlaNLoc := {}
Local aUndMed    := {}
Local cTpPla      :=  SuperGetMV("MV_TPPLA", .T., "")
Local cAviso     := ""
Local nQtdTot     := 0

For nI := 1 To oCO2Detail:Length()
	oCO2Detail:GoLine(nI)
	aProds := {}
	
	//Se o produto não estiver cancelado, processa
	If oCO2Detail:GetValue('CO2_STATUS') == '1' .Or. oCO2Detail:GetValue('CO2_STATUS') == '4'
		Aadd(aProds, {oCO2Detail:GetValue('CO2_CODPRO'), oCO2Detail:GetValue('CO2_UM')})
	
		//Encontra o Vencedor
		For nI2 := 1 To oCO3Detail:Length()
			oCO3Detail:GoLine(nI2)
			If oCO3Detail:GetValue('CO3_STATUS') == '5'
				cCodFor := oCO3Detail:GetValue('CO3_CODIGO')
				cLoja   := oCO3Detail:GetValue('CO3_LOJA')
				Exit							
			EndIf													
		Next nI2
		
		//Caso o produto não tenha SC's adiciona no array o fornecedor, os produtos do Lote e um booleano que indica 
		//se é referente ao resto da quantidade de uma SC.
		If Empty(oCP4Detail:GetValue('CP4_NUMSC')) 
			If aScan( aFils, {|x| (AllTrim(x[1]) + AllTrim(x[2]) + AllTrim(x[3]) ==  "" + AllTrim(cCodFor) + AllTrim(cLoja))}) == 0
				Aadd(aFils, {"", cCodFor, cLoja, aProds}) 			
			EndIf							    				
		Else				 					
			For nI3 := 1 To oCP4Detail:Length()
				oCP4Detail:GoLine(nI3)												
																																		
				SC1->(dbSetOrder(1))
				SC1->( dbSeek(xFilial('SC1')+oCP4Detail:GetValue('CP4_NUMSC')+oCP4Detail:GetValue('CP4_ITEMSC')))
	    		cFilEnt := SC1->C1_FILENT
	    	 
		    	nQtdTot := nQtdTot + SC1->C1_QUANT
		    	//Adiociona no array os dados dos produtos que possuem SC.
	    		If !Empty(cFilEnt)	 
					If aScan( aFils, {|x| AllTrim(x[1]) + AllTrim(x[2]) + AllTrim(x[3]) == AllTrim(cFilEnt) + AllTrim(cCodFor) + AllTrim(cLoja) } ) == 0
						Aadd(aFils, {cFilEnt, cCodFor, cLoja, aProds})				
					EndIf
				EndIf	
			Next nI3													
			//Adiociona no array os dados dos produtos que possuem sobra de quantidade.
			If oCO2Detail:GetValue('CO2_QUANT') > nQtdTot
				If aScan( aFils, {|x| (AllTrim(x[1]) + AllTrim(x[2]) + AllTrim(x[3]) ==  "" + AllTrim(cCodFor) + AllTrim(cLoja)) }) == 0
					Aadd(aFils, {"", cCodFor, cLoja, aProds})					
				EndIf							    
			EndIf							    
		EndIf						
	EndIf						
Next nI

aSort(aFils,,,{|x,y| If(x[1] == "","1","0") < If(y[1] == "","1","0")})

SB1->(dbSetOrder(1))
SA2->(dbSetOrder(1))
SAH->(dbSetOrder(1))


//Popula um array com todas as filias envolvidas no Edital mais a cFilAnt
For nI := 1 To Len(aFils)
	If !Empty(aFils[nI, 1])
		If aScan(aFilsEnv, aFils[nI, 1]) == 0
			Aadd(aFilsEnv, aFils[nI, 1])						
		EndIf	
	EndIf		
		
	If aScan(aFilsEnv, cFilAnt) == 0
		Aadd(aFilsEnv, cFilAnt)						
	EndIf
Next nI

//Verifica se todos os produtos e fornecedores existem nas duas filiais,.
For nI := 1 To Len(aFils)								
	If !Empty(aFils[nI, 1])
		For nI2 := 1 To Len(aFils[nI, 4])
			lRet := SB1->( dbSeek(xFilial("SB1", aFils[nI, 1])+aFils[nI, 4, nI2, 1]) )
		
			If !lRet
				Aadd(aPrdNLoc, STR0173 + aFils[nI, 1] + STR0174 + aFils[nI, 4, nI2, 1])  //"Filial: " +" - Produto: "				 	
			EndIf
			
			lRet := SAH->( dbSeek(xFilial("SAH", aFils[nI, 1])+aFils[nI, 4, nI2, 2]) )
			If !lRet
				Aadd(aUndMed, STR0173 + aFils[nI, 1] + STR0175 + aFils[nI, 4, nI2, 2])	 //"Filial: " +" - Und. Medida: "			 	
			EndIf
			
		Next nI2		 	
						 		
		lRet := SA2->( dbSeek(xFilial("SA2", aFils[nI, 1])+aFils[nI, 2]+aFils[nI, 3]) )	
		If !lRet
			Aadd(aFrnNLoc, STR0173 + aFils[nI, 1] +  STR0176 + aFils[nI, 2] + STR0178 + aFils[nI, 3])	 //"Filial: " + " - Fornecedor: "+ "Loja: "
		EndIf	
		
		lRet := CNL->( dbSeek(xFilial("CNL", aFils[nI, 1])+cTpPla))
		If !lRet
			Aadd(aTpPlaNLoc, STR0173 + aFils[nI, 1] + STR0177 + cTpPla ) // "Filial: " +" - Tipo de Planilha: "
		EndIf	
	EndIf			
Next nI

lRet := (Len(aPrdNLoc) == 0) .And. (Len(aFrnNLoc) == 0) .And. (Len(aTpPlaNLoc) == 0) .And. (Len(aUndMed) == 0)

If lRet
//Caso encontre todos os dados necessários,gera os contratos.
	Begin Transaction
		For nI := 1 To Len(aFils)									
			If !Empty(aFils[nI, 1])			
				SM0->(dbSetOrder(1))
    			SM0->(dbSeek(cEmpAnt+AllTrim(aFils[nI, 1])))
    			cFilAnt := FWCodFil() 	
			Else
				If cFilAnt <> cFilBkp
					SM0->(RestArea(aAreaSM0))
					cFilAnt := cFilBkp
				EndIf						 	
			EndIf	
			oModel300  := FWLoadModel( "CNTA300" )		
			nGravou := FWExecView (STR0012, "CNTA300",  MODEL_OPERATION_INSERT,/*oDlg*/ , {||.T.},,,,/*{||.F.}*/,,,GCP200Fils(oModel, oModel300, cFilBkp, aFils[nI, 1], aFils[nI, 2], aFils[nI, 3], "",aFilsEnv,Len(aFils), nI))

			If nGravou == 1
				cMsg := STR0133 //"Operação cancelada pelo Usuario!"
				lRet := .F.
				oModel:Activate()
				DisarmTransaction()
				Exit
			Else
				lRet := .T.				
			EndIf						
			oModel300  := Nil
		Next nI
	End Transaction
		
	If cFilAnt <> cFilBkp
		SM0->(RestArea(aAreaSM0))
		cFilAnt := cFilBkp	
	EndIf			
Else
	For nI := 1 to Len(aPrdNLoc)		
		If (nI == 1) .And. Len(aPrdNLoc) == 1   
			cAviso := STR0179 +  CRLF + "   " + aPrdNLoc[nI] +  CRLF + CRLF //"Produtos: "		
		ElseIf nI == 1 
			cAviso := STR0179  + CRLF  +  "   " + aPrdNLoc[nI] +  CRLF //"Produtos: "						
		ElseIf Len(aPrdNLoc) == nI
			cAviso := cAviso +  "   " + aPrdNLoc[nI] +  CRLF + CRLF
		Else
			cAviso := cAviso +  "   " + aPrdNLoc[nI] +  CRLF												 
		EndIf			
		
	Next NI
	
	For nI := 1 to Len(aUndMed)		
		If (nI == 1) .And. Len(aUndMed) == 1   
			cAviso := STR0180 +  CRLF + "   " + aUndMed[nI] +  CRLF + CRLF //"Und. Medida: "		
		ElseIf nI == 1 
			cAviso := STR0180 + CRLF  +  "   " + aUndMed[nI] +  CRLF //"Und. Medida: "						
		ElseIf Len(aUndMed) == nI
			cAviso := cAviso +  "   " + aUndMed[nI] +  CRLF + CRLF
		Else
			cAviso := cAviso +  "   " + aUndMed[nI] +  CRLF												 
		EndIf					
	Next NI
	
	For nI := 1 to Len(aFrnNLoc)		
		If (nI == 1) .And. Len(aFrnNLoc) == 1   
			cAviso := cAviso + STR0181 +  CRLF + "   " + aFrnNLoc[nI] +  CRLF + CRLF //"Fornecedores: "		
		ElseIf nI == 1 
			cAviso := cAviso + STR0181  + CRLF  +  "   " + aFrnNLoc[nI] +  CRLF //"Fornecedores: "				
		ElseIf Len(aFrnNLoc) == nI
			cAviso := cAviso +  "   " + aFrnNLoc[nI] +  CRLF +  CRLF
		Else
			cAviso := cAviso +  "   " + aFrnNLoc[nI] +  CRLF															  
		EndIf					
	Next NI
		
	For nI := 1 to Len(aTpPlaNLoc)		
		If (nI == 1) .And. Len(aTpPlaNLoc) == 1   
			cAviso := cAviso  + STR0182 +  CRLF + "   " + aTpPlaNLoc[nI] +  CRLF + CRLF //"Tipos de Planilha: "		
		ElseIf nI == 1 
			cAviso := cAviso + STR0182  + CRLF  +  "   " + aTpPlaNLoc[nI] +  CRLF //"Tipos de Planilha: "				
		ElseIf Len(aTpPlaNLoc) == nI
			cAviso := cAviso +  "   " + aTpPlaNLoc[nI] +  CRLF +  CRLF
		Else
			cAviso := cAviso +  "   " + aTpPlaNLoc[nI] +  CRLF									  
		EndIf					
	Next NI 				

	Help("",1,STR0134,,STR0135,4,1)//'Dados não encontrados' * 'Existem dados que não foram encontrados na(s) filial(is) de geração do contrato: '
	
EndIf										
			
oCO2Detail:GoLine(1)
oCO3Detail:GoLine(1)
oModel:Activate()

FWRestRows( aSaveLines )

Return lRet

/*-------------------------------------------------------------------
{Protheus.doc} GP200Lance
Durante a etapa de julgamento das propostas, validar a melhor oferta.

@author Alex Egydio
@since 04/11/2013
@version P11.90
-------------------------------------------------------------------*/
Function GP200Lance(oModel)
Local lRet := .T.
Local lUsaLote	:= oModel:GetId() == 'GCPA201'
Local oModelLtPr:= Iif(lUsaLote,oModel:GetModel('CP3DETAIL'),oModel:GetModel('CO2DETAIL'))
Local oModelCO3 := oModel:GetModel('CO3DETAIL')
Local cEtapa	:= ""
Local cModali	:= ""
Local cTipo	:= ""
Local cLei		:= ""
Local cJustif	:= ""
Local cMsgItem	:= ""
Local n1Cnt		:= 0
Local n2Cnt		:= 0
Local nVlrVenc	:= 0
Local nMelhorVlr:= 0

cEtapa := oModel:GetValue("CO1MASTER","CO1_ETAPA")
cModali:= oModel:GetValue("CO1MASTER","CO1_MODALI")
cTipo:= oModel:GetValue("CO1MASTER","CO1_TIPO")
cLei   := oModel:GetValue("CO1MASTER","CO1_LEI")

If	cEtapa=="JP"
	
	For n1Cnt := 1 To oModelLtPr:Length()
		oModelLtPr:GoLine( n1Cnt )

		nMelhorVlr	:= 0
		cJustif		:= ""

		For n2Cnt := 1 To oModelCO3:Length()
			oModelCO3:GoLine( n2Cnt )
			If	!oModelCO3:IsDeleted()
				If	oModelCO3:GetValue("CO3_STATUS")=="5"
					nVlrVenc:= oModelCO3:GetValue("CO3_VLRPRE")
					cJustif := oModelCO3:GetValue("CO3_OBS")
					If	Empty(nMelhorVlr) 
						nMelhorVlr := oModelCO3:GetValue("CO3_VLRPRE")
					EndIf
				Else
	            	If oModelCO3:GetValue("CO3_STATUS")=="1"
					 	If	cModali == "LL" .Or. (cLei == "4"  .And. cModali == "RD" .And. cTipo == "MO")
							//-- Maior valor entre os licitantes
							nMelhorVlr := Max(nMelhorVlr,oModelCO3:GetValue("CO3_VLRPRE"))
						Else
							//-- Menor valor entre os licitantes
							If	Empty(nMelhorVlr)
								nMelhorVlr := oModelCO3:GetValue("CO3_VLRPRE")
							Else
								nMelhorVlr := Min(nMelhorVlr,oModelCO3:GetValue("CO3_VLRPRE"))
							EndIf
						EndIf
			    	EndIf 
				EndIf
			EndIf
		Next n2Cnt				

		If	Empty(cJustif)
		
			If	cModali == "LL" .Or. (cLei == "4"  .And. cModali == "RD" .And. cTipo == "MO")
				If	nVlrVenc < nMelhorVlr
					lRet := .F.
				EndIf
			Else
				If	nVlrVenc > nMelhorVlr
					lRet := .F.
				EndIf
			EndIf
	
			If	lUsaLote
				cMsgItem := AllTrim(RetTitle("CP3_LOTE"))+" "+AllTrim(oModelLtPr:GetValue("CP3_LOTE"))
			Else
				cMsgItem := AllTrim(RetTitle("CO2_CODPRO"))+" "+ AllTrim(oModelLtPr:GetValue("CO2_CODPRO"))
			EndIf
	
			If	!lRet .And. cLei == "4"
				lRet :=  MSGYESNO(STR0191,STR0122)
			If	!lRet
					Help("",1,"GCPA200Jus",,STR0192,4,1)
				EndIf
				Exit
 			EndIf
	
			If	!lRet .And. !(cLei == "4")
				Help("",1,"GCPA200Jus",,cMsgItem +CRLF+ IIf(cLei=="3",STR0183,STR0184)+CRLF+STR0185,4,1)	//"Lei 8.666/1993 - Art.45"##"Lei 10.520/2002 - Art.4, Inciso X e XVII"##"O licitante vencedor foi selecionado, porem ha licitantes com melhor oferta e por isso deverá informar uma justificativa."
				Exit
			EndIf
	
		EndIf

	Next

EndIf

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VldLnc
Validação do lance informado pelos licitante

@author guilherme.pimentel
@return lRet
@since 07/11/2013
@version P11
/*/
//-------------------------------------------------------------------
Function A200VldLnc()
Local lRet 		:= .T.
Local oModel 	:= FwModelActive()
Local oModelCO1 := oModel:GetModel('CO1MASTER')
Local oModelCO3 := oModel:GetModel('CO3DETAIL')
Local oModelCP3 := oModel:GetModel('CP3DETAIL')

If !IsInCallStack('GCPA300')
//Verifica apenas se for compra
If oModelCO1:GetValue('CO1_GERDOC') == '1'	
		If oModelCO1:GetValue('CO1_AVAL') == '2'
		If oModelCO3:GetValue('CO3_VLUNIT') > oModelCP3:GetValue('CP3_VLRTOT')
			lRet := .F.
			Help("",1,"A200VldLnc")
		EndIf
	EndIf
EndIf	
EndIf
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} a200Integr(oModel)
Função para chamar a integração do edital
@author alexandre.gimenez
@since 06/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Static Function a200Integr(oModel)
Local lRet 		:= .T.
Local lUsaLote	:= oModel:GetId() == "GCPA201"
Local nX			:= 0
Local nY			:= 0
Local nLote		:= IIF(lUsaLote,oModel:GetModel("CP3DETAIL"):Length(),1)
Local lIntegDef	:= a200AllowIt()

oModel:GetModel("CO2DETAIL"):GoLine(1)
oModel:GetModel("CO3DETAIL"):GoLine(1)
If lUsaLote
	oModel:GetModel("CP3DETAIL"):GoLine(1)
EndIf

If lIntegDef
	For nX := 1 to nLote
		If lUsaLote
			oModel:GetModel("CP3DETAIL"):GoLine(nX)
		EndIf
		For nY := 1 to oModel:GetModel("CO2DETAIL"):Length()
			oModel:GetModel("CO2DETAIL"):GoLine(nY)
			//--------------------
			// Integração
			//-------------------
			FwIntegDef( 'GCPA200' )
		Next nY
	Next nX
EndIf	


Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} IntegDef()
Funcao de tratamento para o recebimento/envio de mensagem unica
@author alexandre.gimenez
@since 06/11/2013
@version 1.0
@return aRet
/*/
//-------------------------------------------------------------------
Static Function IntegDef( cXML, nTypeTrans, cTypeMessage )
Local oModel	:= FwModelActive()
Local aRet 	:= {.T. , ""}

//----------------------
// integração Portal
//----------------------
If IsInCallStack("RECEIVEMESSAGE") 
	aRet := GCPI200(cXml, nTypeTrans, cTypeMessage)
ElseIf IsInCallStack("APCFG020")
	aRet := GCPI200(cXml, nTypeTrans, cTypeMessage)
ElseIf oModel:GetModel("CO1MASTER"):GetValue("CO1_INTEGR") == '1'
	aRet := GCPI200(cXml, nTypeTrans, cTypeMessage)
EndIf

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} a200CanInt()
Funcao Autoriza integração automatica
@author alexandre.gimenez
@since 06/11/2013
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function a200CanInt()
Local oModel		:= FwModelActive()
Local lRet			:= .F.
Local lIntegDef	:=  a200AllowIt()

If IsInCallStack("a200Integr")
	lRet := .T.
ElseIf lIntegDef .And. oModel:GetModel("CO1MASTER"):GetValue("CO1_MODALI") == "PG"  .And. ;
		oModel:GetModel("CO1MASTER"):GetValue("CO1_FORMRL") == "1" .And. ;
		oModel:GetModel("CO1MASTER"):GetValue("CO1_ETAPA") == "PB" .And. ;
		oModel:GetModel("CO1MASTER"):GetValue("CO1_INTEGR") == "1"
	//--------------------------------
	// Integração Edital
	//--------------------------------
	a200Integr(oModel)
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} a200PreFor(oModel)
Função valida se existe pre fornecedor
@author alexandre.gimenez
@since 07/11/2013
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function a200PreFor(oModel)
Local lRet			:= .F.
Local lUsaLote	:= oModel:GetId() == "GCPA201"
Local nX			:= 0
Local nY			:= 0
Local oModProd	:= IIF(lUsaLote,oModel:GetModel("CP3DETAIL"),oModel:GetModel("CO2DETAIL"))
Local oModLic		:= oModel:GetModel("CO3DETAIL")		

For nX:= 1 to oModProd:Length()
	oModProd:Goline(nX)
	For nY:= 1 To oModLic:Length()
		oModLic:GoLine(nY)
		If oModLic:GetValue("CO3_TIPO") == '1'
			lRet:= .T.
			exit
		EndIf
	Next nY
	If lRet
		exit
	EndIf
Next nX

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} a200CheckIt()
Funcao valida se edital esta em integração e não permiti alteracao.
@author alexandre.gimenez
@since 07/11/2013
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Static Function a200CheckIt()
Local lRet := .T.

lRet := CO1->CO1_STATUS # '7'

If !lRet 
	Help(' ', 1,'A200INTEG')	 //Edital encontra-se em  'Integração - Gestão de Certame'. Somente é permitido visualização.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} a200AllowIt()
Funcao valida se existe integração cadastrada e ativa.
@author alexandre.gimenez
@since 07/11/2013
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Static Function a200AllowIt()
Local lRet 	:= 	FWHasEAI("GCPA200",.T.,,.T.) .And. FWHasEAI("GCPA201",.T.,,.T.) .And. ;
					SuperGetMv("MV_INTEDIT",.F.,.F.)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VldInt()
Funcao Valid para o campo CO1_INTEGR. 
@author alexandre.gimenez
@since 07/11/2013
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function A200VldInt()
Local oModel		:= FwModelActive()
Local lRet			:= .F.
Local lIntegDef	:=  a200AllowIt()
Local cValue		:= FwFldGet("CO1_INTEGR")

If cValue == "0" // Nenhuma
	lRet := .T.
ElseIf oModel:GetModel("CO1MASTER"):GetValue("CO1_MODALI") == "PG"  .And. oModel:GetModel("CO1MASTER"):GetValue("CO1_FORMRL") == "1"  
	If cValue == "1" .And. lIntegDef // Portal
	lRet := .T.
	ElseIf cValue == "2" // ComprasNet
		lRet := .T.
	EndIf
EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} GCPA200IP()
Abre o edital em modo impugnação
@author alexandre.gimenez	
@since 07/11/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCPA200IP()
Local cView := ""	

If CO1->CO1_ETAPA == 'AE'
	cView := Iif(CO1->CO1_AVAL == '1',"GCPA200","GCPA201")
	FwExecView(STR0186,cView,MODEL_OPERATION_UPDATE) //"Impugnação"
Else
	Help("",1,"GCPA200IP") //"Opção disponivel somente na etapa de Abertura dos Envelopes"
EndIf
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPA200QU()
Abre o edital em modo Questionamento
@author alexandre.gimenez	
@since 07/11/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function GCPA200QU()
Local cView := ""	

If (CO1->CO1_ETAPA <> 'FI' .Or. CO1->CO1_ETAPA <> 'IM') .And. !Empty(CO1->CO1_DTPUBL) 
	cView := Iif(CO1->CO1_AVAL == '1',"GCPA200","GCPA201")
	FwExecView(STR0187,cView,MODEL_OPERATION_UPDATE) //"Andamento"
Else
	Help("",1,"GCPA200QU") //"Opção indisponivel com o edital na atual etapa"
EndIf
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} a200VldLL()
Função para validar a troca da modalidade leilão
@author alexandre.gimenez	
@since 12/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function a200VldLL(oModel,cField,cValue,cOldValue)
Local lRet := .T.

If cValue <> cOldValue
	If  a200ExistL() 
		If MSGYESNO(STR0124,STR0122) //"Existem Licitantes cadastrado no edital, a troca de modalidade causará a perda dos mesmo. Deseja Continuar ? " # "Atenção"
			a200CleanL()
		Else
			lRet := .F.
		EndIf
	EndIf
	
	If cValue == "2" 
		If lRet .And. !lCopia .And. a200ExistS()  
			If MSGYESNO(STR0136,STR0122) // # "Atenção" * "Existem Solicitações de compra cadastradas no edital, a troca de modalidade causará a perda das mesmas. Deseja Continuar ? "
				a200CleanS()
				a200BloqSc(.T.)
			Else
				lRet := .F.
			EndIf
		EndIf
	ElseIf cValue == "1" 
		a200BloqSc(.F.)
	EndIf
EndIf
Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} a200ExistL()
Função verificar se existe licitantes no edital.
@author alexandre.gimenez	
@since 12/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function a200ExistL()
Local oModel	 	:= FwModelActive()
Local lUsaLote 	:= oModel:GetId() == "GCPA201"
Local aSaveLines	:= FWSaveRows()
Local oModLic		:= oModel:GetModel("CO3DETAIL")
Local oModProd	:= IIF(lUsaLote,oModel:GetModel("CP3DETAIL"),oModel:GetModel("CO2DETAIL"))
Local nX			:= 0
Local nY			:= 0
Local lRet		 	:= .F.

For nX := 1 to oModProd:Length()
	oModProd:Goline(nX)
	For nY := 1 to oModLic:Length()
		oModLic:Goline(nY)
		If !(Empty(oModLic:GetValue("CO3_CODIGO")))
			lRet:= .T.
			Exit
		EndIF	
	Next nY
	If lRet
		Exit
	EndIf		
Next nX

FWRestRows( aSaveLines )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} a200CleanL()
Função para limpar todos os participantes do edital.
@author alexandre.gimenez	
@since 12/11/2013
@version 1.0
@return Nil
/*/
//-------------------------------------------------------------------
Function a200CleanL()
Local oModel	 	:= FwModelActive()
Local lUsaLote 	:= oModel:GetId() == "GCPA201"
Local oModLic		:= oModel:GetModel("CO3DETAIL")
Local oModProd	:= IIF(lUsaLote,oModel:GetModel("CP3DETAIL"),oModel:GetModel("CO2DETAIL"))
Local nL			:= oModProd:GetLine()
Local aHearderCo3	:= oModLic:GetStruct():GetFields() 
Local cCampo		:= ""
Local nX			:= 0
Local nY			:= 0
Local nH			:= 0

For nX := 1 to oModProd:Length()
	oModProd:Goline(nX)
	For nY := oModLic:Length() to  1 Step -1
		oModLic:Goline(nY)
		oModLic:DeleteLine(.T.,.T.)		
		//Limpa todos os campos
		If nY == 1
			For nH := 1 To Len(aHearderCo3) 
				cCampo := aHearderCo3[nH][MODEL_FIELD_IDFIELD]      
				If !cCampo == "CO3_LEGEND" .And. !cCampo == "CO3_FILIAL"				
					oModLic:LoadValue(cCampo,CriaVar(cCampo,.T.))
				EndIf
			Next nH
		EndIf	
	Next nY
Next nX

oModProd:GoLine(nL)
Return 


/*-------------------------------------------------------------------
{Protheus.doc} GCP200Srp()
Geração de ata de SRP a partir do Edital.

@author Matheus Lando
@since 11/11/2013
@version P11.90
-------------------------------------------------------------------*/
Function GCP200Srp(oModel)
Local lRet := .T.
Local oModelSRP := Nil
Local nGravou := 1
local cView := If(CO1->CO1_AVAL == '1',"GCPA300","GCPA301")
 
Begin Transaction		
	
	oModelSRP  := FWLoadModel( cView )
	If ValType( oModelSRP) <> "U"
		oModelSRP:SetOperation(3)
		oModelSRP:Activate()
		
		nGravou := FWExecView (STR0012, cView,  MODEL_OPERATION_INSERT, , {||.T.},,,,,,, GCP200GAta(oModel, oModelSRP) )
		
		If nGravou == 1
			lRet := .F.
			Help("",1,"USERCANCEL") // Operação cancelada pelo Usuario!
			
			oModel:Activate()
			DisarmTransaction()
		EndIf
	Else
		Help("",1,"A200SRPATU")
		lRet := .F.
	EndIf
		
																																																	
	oModelSrp  := Nil								
End Transaction	
oModel:Activate()

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} a200ExistS()
Função verificar se existe Solicitações no edital.
@author alexandre.gimenez	
@since 12/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function a200ExistS()
Local oModel	 	:= FwModelActive()
Local lUsaLote 	:= oModel:GetId() == "GCPA201"
Local aSaveLines	:= FWSaveRows()
Local oModSC		:= oModel:GetModel("CP4DETAIL")
Local oModProd	:= oModel:GetModel("CO2DETAIL")
Local oModLote	:= IIF(lUsaLote,oModel:GetModel("CP3DETAIL"),Nil)
Local nLenLote	:= IIF(lUsaLote,oModLote:Length(),1)
Local nX			:= 0
Local nY			:= 0
Local nZ			:= 0 
Local lRet		 	:= .F.


For nZ:= 1 to nLenLote
	If lUsaLote
		oModLote:GoLine(nZ)
	EndIf
	For nX := 1 to oModProd:Length()
		oModProd:Goline(nX)
		For nY := 1 to oModSC:Length()
			oModSC:Goline(nY)
			If !(Empty(oModSC:GetValue("CP4_NUMSC")))
				lRet:= .T.
				Exit
			EndIF	
		Next nY
		If lRet
			Exit
		EndIf		
	Next nX
	If lRet
		Exit
	EndIf
Next nZ

FWRestRows( aSaveLines )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} a200CleanS()
Função para limpar todos as Solicitações de compra do Edital
@author alexandre.gimenez	
@since 12/11/2013
@version 1.0
@return Nil
/*/
//-------------------------------------------------------------------
Function a200CleanS()
Local oModel	 	:= FwModelActive()
Local lUsaLote 	:= oModel:GetId() == "GCPA201"
Local oModSC		:= oModel:GetModel("CP4DETAIL")
Local oModProd	:= oModel:GetModel("CO2DETAIL")
Local oModLote	:= IIF(lUsaLote,oModel:GetModel("CP3DETAIL"),Nil)
Local nLenLote	:= IIF(lUsaLote,oModLote:Length(),1)
Local nL			:= oModProd:GetLine()
Local nZ			:= 0
Local nX			:= 0
Local nY			:= 0

If !IsInCallStack("GCP200Cpy")
	For nZ:= 1 to nLenLote
		If lUsaLote
			oModLote:GoLine(nZ)
		EndIf
		For nX := 1 to oModProd:Length()
			oModProd:Goline(nX)
			For nY := oModSC:Length() to  1 Step -1
				oModSC:Goline(nY)
				oModSC:DeleteLine()		
			Next nY
		Next nX
	Next nZ
EndIf
oModProd:GoLine(nL)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} a200BloqSc()
Função para bloquear o modelo de Solicitações de compra
@author alexandre.gimenez	
@since 12/11/2013
@version 1.0
@return Nil
/*/
//-------------------------------------------------------------------
Function a200BloqSc(lBloq)
Local oModel	 	:= FwModelActive()
Local oModSc		:= oModel:GetModel("CP4DETAIL")

If !IsInCallStack("GCP200Cpy")
	oModSC:SetNoUpdateLine(lBloq)
	oModSC:SetNoDeleteLine(lBloq)
EndIf

Return Nil

/*-------------------------------------------------------------------
{Protheus.doc} GCP200GAta()
Função que retorna o model populado do SRP.

@author Matheus Lando
@since 11/11/2013
@version P11.90
-------------------------------------------------------------------*/
Function GCP200GAta(oModel, oModelSRP)
GCP200CAta(oModel, oModelSRP)
If CO1->CO1_AVAL == '1'
	GCP200CPrd(oModel, oModelSRP)
Else
	GCP200CLt(oModel, oModelSRP)
End

If oModel:GetValue('CO1MASTER', 'CO1_AVAL') == '1'
	Gcp018BMod(oModelSRP, {'CO2DETAIL','CO3DETAIL','CPIDETAIL'},.T.)
Else
	Gcp018BMod(oModelSRP, {'CP3DETAIL', 'CO2DETAIL','CO3DETAIL','CPIDETAIL'},.T.)
EndIf

Return oModelSRP


/*-------------------------------------------------------------------
{Protheus.doc} GCP200CAta()
Função que retorna o model populado com o cabecalho do Edital.

@author Matheus Lando
@since 11/11/2013
@version P11.90
-------------------------------------------------------------------*/
Function GCP200CAta(oModel, oModelSRP)
Local nI := 0
Local nX := 0
Local oCO1Master  := oModel:GetModel( 'CO1MASTER' )
Local aHeaderCO1  := oCO1Master:GetStruct():GetFields()
Local oCPHMaster  := oModelSRP:GetModel('CPHMASTER')
Local aHeaderCPH	:= oCPHMaster:GetStruct():GetFields()
Local aQtds		:= GPCA200Qtds(oModel, 'CPIDETAIL') 
 	
For nI := 1 To Len(aHeaderCPH)       
	cCampo := SubStr(aHeaderCPH[nI,MODEL_FIELD_IDFIELD],At("_",aHeaderCPH[nI,MODEL_FIELD_IDFIELD]),Len(aHeaderCPH[nI,MODEL_FIELD_IDFIELD]))
	If cCampo == '_QTDLIC'
		oCPHMaster:SetValue('CPH_QTDLIC', aQtds[1])
	ElseIf cCampo == '_QTDCON'
		oCPHMaster:SetValue('CPH_QTDCON', aQtds[2]	)	
	ElseIf cCampo == '_QTDRES'
		oCPHMaster:SetValue('CPH_QTDRES', aQtds[3])
	ElseIf cCampo == '_SALDO'
		oCPHMaster:SetValue('CPH_SALDO', aQtds[4])	
		    	       				    	    
	ElseIf  aScan(aHeaderCO1,{|x| AllTrim(Substr(x[MODEL_FIELD_IDFIELD],4)) == AllTrim(cCampo)}) > 0 
		oCPHMaster:SetValue("CPH"+cCampo, oCO1Master:GetValue("CO1" +cCampo))	                                                                                                    		                   
	Else    
		oCPHMaster:LoadValue("CPH"+cCampo,(CriaVar(aHeaderCPH[nI][MODEL_FIELD_IDFIELD])))              
	EndIf 
Next nI

Return oModelSRP

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200CLt
Carregamento dos lotes do edital para o SRP

@author guilherme.pimentel
@param oModel - Modelo ativo
@param oModelSRP - Modelo do SRP
@since 18/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Function GCP200CLt(oModel, oModelSRP)
Local aSaveLines	:= FWSaveRows()
Local nI := 0
Local nX := 0
Local oCP3Detail	:= oModel:GetModel( 'CP3DETAIL' )
Local oSRPMaster	:= oModelSRP:GetModel('CP3DETAIL')
Local aHeaderCP3	:= oCP3Detail:GetStruct():GetFields()
Local aHeaderSRP	:= oSRPMaster:GetStruct():GetFields()

For nX := 1 To oCP3Detail:Length()
	oCP3Detail:GoLine(nX)
	If nX <> 1
		oSRPMaster:AddLine()
	EndIf	
	
	For nI := 1 To Len(aHeaderSRP)       
		    	       				    	    
		cCampo := SubStr(aHeaderSRP[nI,MODEL_FIELD_IDFIELD],At("_",aHeaderSRP[nI,MODEL_FIELD_IDFIELD]),Len(aHeaderSRP[nI,MODEL_FIELD_IDFIELD]))                                                          		                    
		If  aScan(aHeaderCP3,{|x| AllTrim(Substr(x[MODEL_FIELD_IDFIELD],4)) == AllTrim(cCampo)}) > 0 
			oSRPMaster:SetValue("CP3"+cCampo, oCP3Detail:GetValue("CP3" +cCampo))	                                                                                                    		                   
		Else    
			oSRPMaster:LoadValue("CP3"+cCampo,(CriaVar(aHeaderSRP[nI][MODEL_FIELD_IDFIELD])))              
		EndIf
	 
	Next nI

	//Carregamento dos produtos e participantes do lote
	GCP200CPrd(oModel, oModelSRP)
	GCP200CFrn(oModel, oModelSRP)
	GCP200Part(oModel, oModelSRP)
		
Next nX

FWRestRows( aSaveLines )

oSRPMaster:GoLine(1)

Return oModelSRP


/*-------------------------------------------------------------------
{Protheus.doc} GCP200CPrd()
Função que retorna o model populado com os produtos do Edital.

@author Matheus Lando
@since 11/11/2013
@version P11.90
-------------------------------------------------------------------*/
Function GCP200CPrd(oModel, oModelSRP)
Local aSaveLines	:= FWSaveRows()
Local nI := 0
Local nX := 0
Local oCO2Detail	:= oModel:GetModel( 'CO2DETAIL' )
Local oCPFDetail	:= oModelSRP:GetModel('CO2DETAIL')
Local aHeaderCO2	:= oCO2Detail:GetStruct():GetFields()
Local aHeaderCPF	:= oCPFDetail:GetStruct():GetFields()
 	
For nX := 1 To oCO2Detail:Length()
	oCO2Detail:GoLine(nX)
	If nX <> 1
		oCPFDetail:AddLine()
	EndIf		

	For nI := 1 To Len(aHeaderCPF)       
		cCampo := SubStr(aHeaderCPF[nI,MODEL_FIELD_IDFIELD],At("_",aHeaderCPF[nI,MODEL_FIELD_IDFIELD]),Len(aHeaderCPF[nI,MODEL_FIELD_IDFIELD]))                                                          		                    
		oCPFDetail:SetNoUpdateLine(.F.)
		If  aScan(aHeaderCO2,{|x| AllTrim(Substr(x[MODEL_FIELD_IDFIELD],4)) == AllTrim(cCampo)}) > 0 
			oCPFDetail:LoadValue("CO2"+cCampo, oCO2Detail:GetValue("CO2" +cCampo))	                                                                                                    		                   
		Else    
			oCPFDetail:LoadValue("CO2"+cCampo,(CriaVar(aHeaderCPF[nI][MODEL_FIELD_IDFIELD])))              
		EndIf
		oCPFDetail:SetNoUpdateLine(.T.) 
	Next nI
	// carrega participantes
	If CO1->CO1_AVAL == '1'
		GCP200CFrn(oModel, oModelSRP)
		GCP200Part(oModel, oModelSRP)
	EndIf
Next nX

FWRestRows( aSaveLines )

oCPFDetail:GoLine(1)

Return oModelSRP

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200Part
Carregamento dos participante do edital para o SRP

@author guilherme.pimentel
@param oModel - Modelo ativo
@param oModelSRP - Modelo do SRP
@since 19/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Function GCP200Part(oModel, oModelSRP)
Local aSaveLines	:= FWSaveRows()
Local nI := 0
Local nX := 0
Local oCPIDetail	:= oModel:GetModel( 'CPIDETAIL' )
Local oSRPMaster	:= oModelSRP:GetModel('CPIDETAIL')
Local aHeaderCPI	:= oCPIDetail:GetStruct():GetFields()
Local aHeaderSRP	:= oSRPMaster:GetStruct():GetFields()
	
oSRPMaster:SetNoUpdateLine(.F.)
oSRPMaster:SetNoInsertLine(.F.)
oSRPMaster:SetNoDeleteLine(.F.)
	
For nX := 1 To oCPIDetail:Length()
	oCPIDetail:GoLine(nX)
	If nX <> 1
		oSRPMaster:AddLine()
	EndIf	
	
	For nI := 1 To Len(aHeaderSRP)       
		    	       				    	    
		cCampo := SubStr(aHeaderSRP[nI,MODEL_FIELD_IDFIELD],At("_",aHeaderSRP[nI,MODEL_FIELD_IDFIELD]),Len(aHeaderSRP[nI,MODEL_FIELD_IDFIELD]))                                                          		                    
		If cCampo == '_LEGEND'
		ElseIf  aScan(aHeaderCPI,{|x| AllTrim(Substr(x[MODEL_FIELD_IDFIELD],4)) == AllTrim(cCampo)}) > 0 
			oSRPMaster:SetValue("CPI"+cCampo, oCPIDetail:GetValue("CPI" +cCampo))	                                                                                                    		                   
		Else    
			oSRPMaster:LoadValue("CPI"+cCampo,(CriaVar(aHeaderSRP[nI][MODEL_FIELD_IDFIELD])))              
		EndIf
	 
	Next nI
		
Next nX

oSRPMaster:SetNoUpdateLine(.T.)
oSRPMaster:SetNoInsertLine(.T.)
oSRPMaster:SetNoDeleteLine(.T.)

FWRestRows( aSaveLines )

Return oModelSRP


/*-------------------------------------------------------------------
{Protheus.doc} GCP200CFrn()
Função que retorna o model populado com os fornecedores do Edital.

@author Matheus Lando
@since 11/11/2013
@version P11.90
-------------------------------------------------------------------*/
Function GCP200CFrn(oModel, oModelSRP)
Local aSaveLines	:= FWSaveRows()
Local nI := 0
Local nX := 0
Local oCO3Detail  := oModel:GetModel( 'CO3DETAIL' )
Local aHeaderCO3  := oCO3Detail:GetStruct():GetFields()
Local oCPGDetail  := oModelSRP:GetModel('CO3DETAIL')
Local aHeaderCPG	:= oCPGDetail:GetStruct():GetFields()
 	
For nX := 1 To oCO3Detail:Length()
	oCO3Detail:GoLine(nX)
	If nX <> 1
		oCPGDetail:AddLine()
	EndIf		

	For nI := 1 To Len(aHeaderCPG)       
		//If !(aHeaderCPG[nI][MODEL_FIELD_VIRTUAL])   
		//.And. !(Alltrim(aHeaderCO1[nI][MODEL_FIELD_IDFIELD]) $ "CO1_ARTIGO")// Campos que não devem ser populados
			cCampo := SubStr(aHeaderCPG[nI,MODEL_FIELD_IDFIELD],At("_",aHeaderCPG[nI,MODEL_FIELD_IDFIELD]),Len(aHeaderCPG[nI,MODEL_FIELD_IDFIELD]))                                                          		                    
			If  aScan(aHeaderCO3,{|x| AllTrim(Substr(x[MODEL_FIELD_IDFIELD],4)) == AllTrim(cCampo)}) > 0 
	       	oCPGDetail:LoadValue("CO3"+cCampo, oCO3Detail:GetValue("CO3" +cCampo))	                                                                                                    		                   
	       Else    
	    	 	oCPGDetail:LoadValue("CO3"+cCampo,(CriaVar(aHeaderCPG[nI][MODEL_FIELD_IDFIELD])))              
			EndIf 
		//EndIf             
	Next nI
Next nX

FWRestRows( aSaveLines )

Return oModelSRP

//-------------------------------------------------------------------
/*/{Protheus.doc} a200GerPVd()
Função para gerar pedido de venda.
@author alexandre.gimenez	
@since 14/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function a200GerPVd()
Local aArea		:= GetArea()
Local oModel		:= FwModelActive()
Local lUsaLote	:= oModel:GetId() == "GCPA201"
Local lRet			:= .T.
Local nA			:= 0
Local nX			:= 0
Local cNumDoc		:= 0
Local nItemSC6	:= 0
Local aPedVenda	:= {}
Local aCabDoc		:= {}
Local aItemDoc	:= {}
Local aErro		:= {}
Local cErro		:= ""
Local cRelacao	:= ""
Local cOrdem		:= ""
Local cItemSC6	:= ""
Local cEdital		:= oModel:GetModel("CO1MASTER"):GetValue("CO1_CODEDT")
Local cNProc		:= oModel:GetModel("CO1MASTER"):GetValue("CO1_NUMPRO")
Local cRevisa		:= oModel:GetModel("CO1MASTER"):GetValue("CO1_REVISA")
Local cQuebra		:= ""
Local lQuebra		:= .T.
Local cMvTES		:= SupergetMv("MV_GCPLETS",.F.,"")

Local nSaveSX8 	:= GetSX8Len()
Local cAliasSql	:= GetNextAlias()

Private lMsErroAuto	:= .F.
//---------------------
// Query pedidos 
//---------------------
If lUsaLote
	cRelacao := '% AND CO2.CO2_LOTE = CO3.CO3_LOTE%'  
Else
	cRelacao := '% AND CO2.CO2_CODPRO = CO3.CO3_CODPRO%'
EndIf
cOrdem := '% CO3.CO3_CODIGO,CO3.CO3_LOJA,CO3_LOTE %'	

BeginSQL Alias cAliasSql
	SELECT 
			CO3.CO3_CODIGO,CO3.CO3_LOJA,CO2.CO2_CODPRO,SB1.B1_DESC,
			CO2.CO2_QUANT,CO3.CO3_VLUNIT,CP6.CP6_PRCUN,SB1.B1_UM,
		    SB1.B1_LOCPAD,CO2.CO2_ITEM,CO2.CO2_LOTE,CO1.CO1_CONDPG,
		    CO1.CO1_CODEDT,CO1.CO1_NUMPRO,SB1.B1_TS  
	FROM 
		%table:CO1% CO1	
		INNER JOIN %table:CO2% CO2 ON CO1.CO1_CODEDT 		= CO2.CO2_CODEDT 
									 	  AND CO1.CO1_NUMPRO = CO2.CO2_NUMPRO 
									 	  AND CO1.CO1_REVISA = CO2.CO2_REVISA 
									 	  AND CO1.CO1_FILIAL = CO2.CO2_FILIAL
		INNER JOIN %table:SB1% SB1 ON SB1.B1_FILIAL      = %xFilial:SB1%
									  	  AND CO2.CO2_CODPRO = SB1.B1_COD
		INNER JOIN %table:CO3% CO3 ON CO1.CO1_FILIAL     = CO3.CO3_FILIAL  
									  	  AND CO1.CO1_CODEDT = CO3.CO3_CODEDT 
										  AND CO1.CO1_NUMPRO = CO3.CO3_NUMPRO  
										  AND CO1.CO1_REVISA = CO3.CO3_REVISA 	
								    	  %exp:cRelacao%			    							    								       					 								
		LEFT JOIN %table:CP6% CP6  ON CO1.CO1_FILIAL     = CP6.CP6_FILIAL
										  AND CO1.CO1_CODEDT = CP6.CP6_CODEDT
										  AND CO1.CO1_NUMPRO = CP6.CP6_NUMPRO
										  AND CO1.CO1_REVISA = CP6.CP6_REVISA
										  AND CO2.CO2_LOTE   = CP6.CP6_LOTE				
										  AND CO2.CO2_CODPRO = CP6.CP6_CODPRO
										  AND CP6.%NotDel%						    									    							    										       					 							
	WHERE 
		CO1.CO1_FILIAL  	 	= %xfilial:CO1%
		AND CO1.CO1_CODEDT	= %exp:cEdital%
		AND CO1.CO1_NUMPRO	= %exp:cNProc%
		AND CO1.CO1_REVISA	= %exp:cRevisa%
		AND CO3.CO3_STATUS 	= '5'
		AND CO1.%NotDel%
		AND CO2.%NotDel%
		AND SB1.%NotDel%
		AND CO3.%NotDel%
	ORDER BY %exp:cOrdem%						
EndSql

//--------------------------------
// Monta Array de Pedidos
//--------------------------------
While (cAliasSql)->(!Eof())	
	If cQuebra == (cAliasSql)->(CO3_CODIGO+CO3_LOJA)
		lQuebra:= .F.
	Else 	
		lQuebra:= .T.
		cQuebra := (cAliasSql)->(CO3_CODIGO+CO3_LOJA)
		nItemSC6:= 0
	EndIf
	//-------------------------------------
	// Validar TES e Condição de Pagamento
	//-------------------------------------
	If Empty((cAliasSql)->CO1_CONDPG)
		lRet:= .F.
		Help("",1,"A200CondPg")//"Por favor insira uma condição de pagamento, para gerar pedido de venda."
	EndIf 
	If Empty((cAliasSql)->B1_TS) .And. Empty(cMvTES)
		lRet:= .F.
		Help("",1,"A200TES") //"Por favor informe a TES padrão para gerar pedidos de venda. Utilize o parametro MV_GCPLETS",4,1)
	EndIf 
	If lRet
		If 	lQuebra
			cNumDoc := Criavar('C5_NUM',.T.)
			While ( GetSX8Len() > nSaveSX8) 
				ConfirmSx8() 
			EndDo
		
			aAdd(aPedVenda,{{/*Cabecalho*/},{/*Itens*/}})
			//-----------------
			// Add Cabecalho
			//-----------------
			aAdd(aPedVenda[len(aPedVenda)][1],{;
						{"C5_NUM",	cNumDoc,Nil},;		 							// Numero do pedido
						{"C5_TIPO" ,"N",Nil},; 										// Tipo de pedido
						{"C5_CLIENTE",(cAliasSql)->CO3_CODIGO, Nil},; 		// Codigo do cliente
						{"C5_LOJAENT",(cAliasSql)->CO3_LOJA, Nil},; 			// Loja para entrada
						{"C5_LOJACLI",(cAliasSql)->CO3_LOJA, Nil},; 			// Loja do cliente
						{"C5_TIPOCLI","F",Nil},;
						{"C5_CONDPAG",(cAliasSql)->CO1_CONDPG, Nil},; 		// Codigo da condicao de pagamanto
						{"C5_EMISSAO",dDatabase,Nil},; 								// Data de emissao
						{"C5_CODED",(cAliasSql)->CO1_CODEDT, Nil},;			// Cod. do Edital
						{"C5_NUMPR",(cAliasSql)->CO1_NUMPRO, Nil} ;			// numero do processo
					})	
				
		EndIf
		//-----------------
		// Add Itens
		//-----------------
		cItemSC6 := STRZERO(++nItemSC6, TamSX3("C6_ITEM")[1] )
		aAdd(aPedVenda[len(aPedVenda)][2],{;
					{"C6_NUM",cNumDoc,Nil},;         	 					// Numero do Pedido
					{"C6_ITEM",cItemSC6,Nil},;        						// Numero do Item no Pedido
					{"C6_PRODUTO",(cAliasSql)->CO2_CODPRO	,Nil},;	// Codigo do Produto
					{"C6_DESCRI",(cAliasSql)->B1_DESC,NIL},;			// Descricao
					{"C6_QTDVEN",	(cAliasSql)->CO2_QUANT,Nil},;		// Quantidade Vendida
					{"C6_PRCVEN", IIF(lUsaLote,(cAliasSql)->CP6_PRCUN,(cAliasSql)->CO3_VLUNIT),Nil},;        // Preco Unitario Liquido
					{"C6_VALOR",  IIF(lUsaLote,(cAliasSql)->CP6_PRCUN * (cAliasSql)->CO2_QUANT,(cAliasSql)->CO3_VLUNIT * (cAliasSql)->CO2_QUANT),Nil},;	// Valor Total do Item
					{"C6_UM",(cAliasSql)->B1_UM,Nil},;					// Unidade de Medida.
					{"C6_LOCAL",(cAliasSql)->B1_LOCPAD,Nil},;			// Local
					{"C6_DESCRI",	(cAliasSql)->B1_DESC,Nil},;			// Descricao
					{"C6_TES",	IIF(Empty((cAliasSql)->B1_TS),cMvTES,(cAliasSql)->B1_TS) ,Nil},;			// Tes
					{"C6_GCPIT",(cAliasSql)->CO2_ITEM,Nil},; 			// Edital Item															
					{"C6_GCPLT",(cAliasSql)->CO2_LOTE,Nil} ; 			// Edital Lote
				})

		(cAliasSql)->(dbSkip())
	Else
		Exit
	EndIf
End
(cAliasSql)->(DbCloseArea())
//-------------------------------------
// Executa ExecAuto do Pedido de Venda
//-------------------------------------
If lRet
	Begin Transaction
	
		If Len(aPedVenda) > 0
			For nX := 1 To Len(aPedVenda)
				aCabDoc  := aPedVenda[nX, 1, 1]
				aItemDoc := aPedVenda[nX, 2]			
				MSExecAuto( {|x,y,z| MATA410(x, y, z) },aCabDoc, aItemDoc, 3)
				If lMsErroAuto
					MostraErro()
					Exit
				EndIf
			Next nX
		EndIf
		If lMsErroAuto
			lRet := .F.
			Help("",1,"a200GerPedVd") //Erro ao gerar pedido de venda, a geração foi cancelada.
			DisarmTransaction()
		EndIf
	
	End Transaction
EndIf

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} a200IniLic()
Inicializador padrao do licitante
@author alexandre.gimenez	
@since 18/11/2013
@version 1.0
@return cRet
/*/
//-------------------------------------------------------------------
Function a200IniLic()
Local cRet := ""
Local oModel      := FwModelActive()
Local aArea := GetArea()

If oModel:GetOperation() != MODEL_OPERATION_INSERT
      If (IsInCallStack('GCPA300') .Or. IsInCallStack('GCPA301')) .Or. oModel:GetModel("CO1MASTER"):GetValue("CO1_GERDOC") == "1" // COMPRA
            If CO3->CO3_TIPO == '1'                                                                                          
                  DbSelectArea("CO6")
                  DbSetOrder(1)
                  If dbSeek(xFilial("CO6")+CO3->CO3_CODIGO+CO3->CO3_LOJA)    
                        cRet := CO6->CO6_NOME
                  EndIf                
            Else                          
                  DbSelectArea("SA2")
                  DbSetOrder(1)
                  If dbSeek(xFilial("SA2")+CO3->CO3_CODIGO+CO3->CO3_LOJA)    
                        cRet := SA2->A2_NOME
                  EndIf 
            EndIf
      ElseIf oModel:GetModel("CO1MASTER"):GetValue("CO1_GERDOC") == "2" // VENDA
            If CO3->CO3_TIPO == '2' 
                  DbSelectArea("SA1")
                  DbSetOrder(1)
                  If dbSeek(xFilial("SA1")+CO3->CO3_CODIGO+CO3->CO3_LOJA)    
                        cRet := SA1->A1_NOME
                  EndIf
            Else
                  DbSelectArea("CO6")
                  DbSetOrder(1)
                  If dbSeek(xFilial("CO6")+CO3->CO3_CODIGO+CO3->CO3_LOJA)    
                        cRet := CO6->CO6_NOME
                  EndIf
            EndIf 
      EndIf
EndIf

RestArea(aArea)
Return cRet   

//-------------------------------------------------------------------
/*/{Protheus.doc} a200VldOpc()
Função para validar e manter atualizado o valor do campo CO1_COPC 
@author alexandre.gimenez	
@since 18/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function a200VldOpc(oModel,cField,cValue,cOldValue)
Local lRet 	:= .T.
Local oModel	:= FwModelActive()
Local cGerDoc := oModel:GetModel("CO1MASTER"):GetValue("CO1_GERDOC") 
Default cField 	:= ""

// Atualizar entrega imediata
If !(FwFldGet("CO1_MODALI") $ "CC|DL|LL") 
	oModel:GetModel("CO1MASTER"):LoadValue("CO1_IMEDIA","2") // NÃO
EndIf 

// Atualiza GerDoc
If FwFldGet("CO1_MODALI") == "LL" 
	oModel:GetModel("CO1MASTER"):LoadValue("CO1_GERDOC","2") // Venda		
	oModel:GetModel("CO1MASTER"):LoadValue("CO1_ESPECI","2") // Compras e Outros
	lRet := a200VldLL(oModel,cField, "2",cGerDoc)
ElseIf !(FwFldGet("CO1_MODALI") $ "CC|DL|LL")
	oModel:GetModel("CO1MASTER"):LoadValue("CO1_GERDOC","1") // Compra
	lRet := a200VldLL(oModel,cField, "1",cGerDoc)
EndIf

//Atualiza SRP
If !GCPWHENSRP()
	oModel:GetModel("CO1MASTER"):LoadValue("CO1_SRP","2")	
EndIf

//Atualiza COPC
If FwFldGet("CO1_SRP") == '1'
	oModel:GetModel("CO1MASTER"):LoadValue("CO1_COPC","3") // Ata SRP
	oModel:GetModel("CO1MASTER"):LoadValue("CO1_GERDOC","1") // Compra
	lRet := a200VldLL(oModel,cField, "1",cGerDoc)
ElseIf FwFldGet("CO1_IMEDIA") == '1' // Sim
	oModel:GetModel("CO1MASTER"):LoadValue("CO1_COPC","2") // Pedido
Else
	oModel:GetModel("CO1MASTER"):LoadValue("CO1_COPC","1") // Contrato
EndIf

If !lRet
	Help("",1,"a200VldOpc",,"Modalidade não permitida com o tipo de licitante",4,1)
EndIf

If oModel:GetModel("CO1MASTER"):GetValue("CO1_GERDOC") == "1"
	oModel:GetModel("CO1MASTER"):LoadValue("CO1_CONDPG","")
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VldPar
Verificação se o orgão gerenciador está em todos os produtos ou lotes

@author guilherme.pimentel
@param oModel
@since 21/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A200VldPar(oModel)
Local oModelCO1  := oModel:GetModel('CO1MASTER')
Local oModelCPI  := oModel:GetModel('CPIDETAIL')
Local oModelBase := oModel:GetModel(IF(oModelCO1:GetValue('CO1_AVAL') == '1','CO2DETAIL','CP3DETAIL'))
Local cOrgao := AllTrim(oModelCO1:GetValue('CO1_CODORG'))
Local nX     := 0
Local nY     := 0
Local nMax   := 0
Local lRet   := .T.

For nX := 1 To oModelBase:Length()
	oModelBase:GoLine(nX)
	If !oModelBase:IsDeleted()
		nMax := oModelCPI:Length()
		If !lRet
			Exit
		EndIf
		For nY := 1 To oModelCPI:Length()
			oModelCPI:GoLine(nY)
			If AllTrim(oModelCPI:GetValue('CPI_CODORG')) == cOrgao .And. !oModelCPI:IsDeleted()
				Exit
			EndIf
			If nY == nMax
				If oModelCO1:GetValue('CO1_AVAL') == '1'
					Help("",1,"A200VldPar",,STR0142+oModelBase:GetValue('CO2_CODPRO') ,4,1)//"É necessário que o órgão gerenciador esteja em todos os produtos. Produto: "
				Else
					Help("",1,"A200VldPar",,STR0143+oModelBase:GetValue('CP3_LOTE') ,4,1)//"É necessário que o órgão gerenciador esteja em todos os produtos. Lote: "
				EndIf
				lRet := .F.
			EndIf	
		Next nY
	EndIf	
Next nX

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200ParQtd
Verificação se a quantidade licitade é igual a quantidade total

@author guilherme.pimentel
@param oModel
@since 28/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A200ParQtd(oModel)
Local oModelCO1 := oModel:GetModel('CO1MASTER')
Local lLote     := oModelCO1:GetValue('CO1_AVAL') == '2'
Local oModelCPI := oModel:GetModel('CPIDETAIL')
Local oModelCO2 := oModel:GetModel('CO2DETAIL')
Local oModelCP3 := IIF(lLote,oModel:GetModel('CP3DETAIL'),Nil)
Local nX		  := 0
Local nY		  := 0
Local nZ		  := 0
Local nQtdCPI   := 0
Local nQtdCO2   := 0
Local lRet		  := .T.

If !lLote
	For nX := 1 To oModelCO2:Length()
		oModelCO2:GoLine(nX)
		If !oModelCO2:IsDeleted()
			nQtdCO2 += oModelCO2:GetValue('CO2_QUANT')
			For nY := 1 To oModelCPI:Length()
				oModelCPI:GoLine(nY)
				If !oModelCPI:IsDeleted()
					nQtdCPI += oModelCPI:GetValue('CPI_QTDLIC')	
				EndIf
			Next nY
			If nQtdCPI <> nQtdCO2
				lRet := .F.
				Exit
			EndIf
		EndIf	
	Next nX
	If !lRet
		Help("",1,"A200ParQtd",,STR0144+oModelCO2:GetValue('CO2_CODPRO') ,4,1)//"A quantidade licitada não é compativel com a quantidade total. Produto: "
	EndIf
Else
	For nZ := 1 To oModelCP3:Length()
		oModelCP3:GoLine(nZ)
		If !oModelCP3:IsDeleted()
			For nX := 1 To oModelCO2:Length()
				oModelCO2:GoLine(nX)
				If !oModelCO2:IsDeleted()
					nQtdCO2 += oModelCO2:GetValue('CO2_QUANT')
				EndIf	
			Next nX
			For nY := 1 To oModelCPI:Length()
				oModelCPI:GoLine(nY)
				If !oModelCPI:IsDeleted()
					nQtdCPI += oModelCPI:GetValue("CPI_QTDLIC")	
				EndIf
			Next nY
			If nQtdCPI <> nQtdCO2
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next nX
	If !lRet
		Help("",1,"A200ParQtd",,STR0145+oModelCP3:GetValue('CP3_LOTE') ,4,1)//"A quantidade licitada não é compativel com a quantidade total. Lote: "
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200PVlCO9
Verificação se o orgão gerenciador está em todos os produtos ou lotes

@author guilherme.pimentel
@param oModel
@since 21/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A200PVlCO9(oModel)
Local lRet := .F.

If Empty(AllTrim(oModel:GetValue('CO9_NOME'))) .Or. Empty(AllTrim(oModel:GetValue('CO9_EMAIL')))
	If MSGYesNo(STR0188,STR0122) //"Caso tenha incluido um membro da comissão de licitação equivocadamente, e esse registro tenha sido removido, Deseja que o Sistema desconsidere o mesmo?
		lRet := .T.
		oModel:DeleteLine()
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GPCA200Qtds()
Retorna as quantidades da Participantes
@author Matheus Lando	
@since 18/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function GPCA200Qtds(oModel, cModel)
Local nI 	 	:= 0
Local nI2 	   	:= 0
Local nI3 	   	:= 0
Local aQtds   	:= {}
Local nLics  	:= 0
Local nCons  	:= 0
Local nRes  	:= 0
Local nSaldo  	:= 0
Local lLote   	:= oModel:GetId() == 'GCPA201' .Or. oModel:GetId() == 'GCPA301'
Local aSaveLines	:= FWSaveRows() 

If !lLote
	For nI := 1 To oModel:GetModel('CO2DETAIL'):Length()
		oModel:GetModel('CO2DETAIL'):GoLine(nI)
		For nI2 := 1 To oModel:GetModel(cModel):Length()
			oModel:GetModel(cModel):GoLine(nI2)	
			nLics 	:= nLics  + oModel:GetModel(cModel):GetValue('CPI_QTDLIC')
			nCons 	:= nCons  + oModel:GetModel(cModel):GetValue('CPI_QTDCON')
			nRes 	:= nRes   + oModel:GetModel(cModel):GetValue('CPI_QTDRES')
			nSaldo := nSaldo + oModel:GetModel(cModel):GetValue('CPI_SALDO')
		Next nI2
	Next nI
Else
	For nI := 1 To oModel:GetModel('CP3DETAIL'):Length()
		oModel:GetModel('CP3DETAIL'):GoLine(nI)
		For nI2 := 1 To oModel:GetModel('CO2DETAIL'):Length()
			oModel:GetModel('CO2DETAIL'):GoLine(nI2)
			For nI3 := 1 To oModel:GetModel(cModel):Length()
				oModel:GetModel(cModel):GoLine(nI3)	
				nLics 	:= nLics  + oModel:GetModel(cModel):GetValue('CPI_QTDLIC')
				nCons 	:= nCons  + oModel:GetModel(cModel):GetValue('CPI_QTDCON')
				nRes 	:= nRes   + oModel:GetModel(cModel):GetValue('CPI_QTDRES')
				nSaldo := nSaldo + oModel:GetModel(cModel):GetValue('CPI_SALDO')
			Next nI3
		Next nI2
	Next nI		
EndIf	

Aadd(aQtds, nLics)
Aadd(aQtds, nCons)
Aadd(aQtds, nRes)
Aadd(aQtds, nSaldo)

FWRestRows( aSaveLines )

Return aQtds

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VldSRP
Validação do SRP

@author guilherme.pimentel
@since 21/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A200VldSRP()
Local lRet := .T.
Local lOpc := (FWFldGet('CO1_SRP') == '1')  
Local oModel := FWModelActive()

oModel:GetModel('CPIDETAIL'):SetNoInsertLine(lOpc)
oModel:GetModel('CPIDETAIL'):SetNoUpdateLine(lOpc)
oModel:GetModel('CPIDETAIL'):SetNoDeleteLine(lOpc)
oModel:GetModel('CPIDETAIL'):SetOnlyView(lOpc)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GPCA200VldV
Valida prazo de vigência
@author Taniel Balsanelli
@since 18/11/2013
@version P11.90
  
/*/
//-------------------------------------------------------------------
Function GPCA200VldV()
Local oModel 	:= FWModelActive()
Local dPrazo  := oModel:GetValue('CO1MASTER', 'CO1_PRAZO')
Local dTipo   := oModel:GetValue('CO1MASTER', 'CO1_TPPRAZ')
Local cEtapa := oModel:GetValue("CO1MASTER","CO1_ETAPA")
Local lRet    := .T.

If cEtapa == "PB"
	If dTipo == '1' .And. dPrazo < 30
		lRet := .F.
		Help("",1,"GPCA200VldV",,'Prazo invalido. Deverá ser maior que um mês(30 dias)' ,4,1)
	ElseIf dTipo == '2' .And. dPrazo < 1
		lRet := .F.
		Help("",1,"GPCA200VldV",,'Prazo invalido. Deverá ser maior que um mês(30 dias)' ,4,1)	
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VldQst
Validação dos questionamentos

@author guilherme.pimentel
@since 30/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A200VldQst(oModel)
Local lRet := .T.
Local oModelCP7 := oModel:GetModel('CP7DETAIL')
Local nX := 0

For nX := 1 to oModelCP7:Length()
	oModelCP7:Goline(nX)
	If !oModelCP7:IsDeleted()
		If oModelCP7:GetValue('CP7_STATUS') == '1' .And. oModelCP7:GetValue('CP7_TIPO') == '2' .And. !(Empty(oModelCP7:GetValue('CP7_DESC'))) 
			lRet := .F.
			Help("",1,"A200VldQst",,STR0147 ,4,1) //"Existem questionamentos não respondidos. Favor verificar."
			Exit
		EndIf
	EndIf
Next nX

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200TipQst
Função de validação do tipo de questionamento

@author guilherme.pimentel
@since 30/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A200TipQst(oModel,cField,cValue,cOldValue)
Local lRet := .T.

If cField == 'CP7_TIPO'
	If cValue == '1' .And. FwFldGet('CO1_ETAPA') <> 'IM'
		lRet := .F.
		Help("",1,"A200TipQst",,STR0148 ,4,1) //"Opção disponivel somente na etapa de Impugnação"
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VldVlp()
Valida se o valor informado pelo licitante é inferior ao informado no produto

@author Taniel Balsanelli
@param oModel
@since 30/11/2013
@version P11.90
@return lRet
/*/
//-------------------------------------------------------------------

Function A200VldVlp(oModel)
Local oModel 	:= FWModelActive()
Local oModelCO1 := oModel:GetModel('CO1MASTER')
Local oModelBase := oModel:GetModel(IF(oModelCO1:GetValue('CO1_AVAL') == '1','CO2DETAIL','CP3DETAIL'))
Local oModCO3    := oModel:GetModel('CO3DETAIL')
Local lRet := .T.
Local nB   := 0
Local nL   := 0

For nB := 1 To oModelBase:Length()
	oModelBase:Goline(nB)
	If !oModelbase:IsDeleted()
		For nL := 1 To oModCO3:Length()
			oModCO3:Goline(nL)
			If !oModCO3:Isdeleted()
				lRet := A200VldLnc()
				If !lRet	
					Exit
				EndIf
			EndIf
		Next nL
		If !lRet	
			Exit
		EndIf
	EndIf
Next nB 

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200PFirst()
Função que Posiciona os grids na primeira linha

@author Matheus Lando
@since 02/12/2013
@version P11.90
@return lRet
/*/
//-------------------------------------------------------------------
Function A200PFirst()
Local oModel		:= FWModelActive()
Local lUsaLote		:= oModel:GetId() == 'GCPA201'
Local oModCO2		:= oModel:GetModel("CO2DETAIL")
Local oModCO3		:= oModel:GetModel("CO3DETAIL")
Local oModCP3		:= oModel:GetModel("CP3DETAIL")
Local nX			:= 0

//Colocado nesse ponto devido uma necessidade de atualização da view
If IsInCallStack("GCP200CPY")
	A200IniCpy(oModel,lUsaLote)
EndIf

If !lUsaLote
	For nX := 1 To oModCO2:Length() 
		oModCO2:GoLine(nX)	
		oModCO3:GoLine(1)
	Next nX
	oModCO2:GoLine(1) 		
Else
	For nX := 1 To oModCP3:Length()
		oModCP3:GoLine(nX)
		oModCO2:GoLine(1)			 
		oModCO3:GoLine(1)			
	Next nX
	oModCP3:GoLine(1)
EndIf	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} A200PVlCP7
Verificação se na impugnação/questionamento tem informção preenchida antes de inserir o proximo registro

@author Taniel Balsanelli
@param oModel
@since 03/12/2013
@version P11.90
@return lRet
/*/
//-------------------------------------------------------------------

Function A200PVlCP7(oModel)
Local lRet := .T.

If Empty(AllTrim(oModel:GetValue('CP7_RESP'))) .And. (oModel:GetValue('CP7_STATUS')) <> '1' .And. !(Empty(oModel:GetValue('CP7_DESC'))) 
	lRet := .F.
	Help("",1,"A200PVlCP7")   	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200TpModR
Valida o tipo de modalidade do edital - RDC.

@author Antenor Silva
@param oModel
@since 04/02/2014
@version P11.90
@return lRet
/*/
//-------------------------------------------------------------------
Function A200TpModR(oModel)
Local oMod		:= FwModelActive()
Local lRet 	:= .T.
Local cLei 	:= FwFldGet('CO1_LEI')
Local cTpMod	:= FwFldGet('CO1_TIPO')
Local cEspc	:= FwFldGet('CO1_ESPECI') 

If cLei == "4"
	If cEspc == "3" .And. cTpMod $ "TP|MP|MT|MR"
		lRet := .F.
		Help("" ,1, "A200EspNot") //"Espécie do Edital não permitida para o Tipo de Modalidade."		
	ElseIf cTpMod == "MO"
		oMod:LoadValue("CO1MASTER","CO1_ESPECI","3")
		oMod:LoadValue("CO1MASTER","CO1_GERDOC","2")
		lRet := .T.
	ElseIf cEspc <> "3" .And. cTpMod $ "TP|MP|MT|MR"
		oMod:LoadValue("CO1MASTER","CO1_GERDOC","1")
		lRet := .T.
	EndIf
EndIf

If  cLei == "4" .And. oMod:GetModel("CO1MASTER"):GetValue('CO1_TIPO') <> "TP" 
	oMod:LoadValue("CO1MASTER","CO1_REGEXE","")
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VLDCTI
Valida a Contratação Integrada somente poderá ser escolhida 
caso o Critério de Julgamento seja Técnica e Preço (TP).
@author Aline Sebrian 
@param oModel
@since 04/02/2014
@version P11.90
@return lRet
/*/
//-------------------------------------------------------------------
Function A200VLDCTI()
Local oModel 	:= FWModelActive()
Local oCO1Master  := oModel:GetModel('CO1MASTER')
Local lRet 	:= .T.

If FwFldGet("CO1_LEI") == "4" .And. oCO1Master:GetValue('CO1_REGEXE') == "5"  .And. oCO1Master:GetValue('CO1_TIPO') <> "TP"
	lRet := .F.
	Help("",1,"A200PVlREG")   	
EndIf

If FwFldGet("CO1_LEI") == "4" .And. FwFldGet("CO1_MODALI") == "RD"
	If oCO1Master:GetValue('CO1_REGEXE') == "5" .And. oCO1Master:GetValue('CO1_ESPECI') <> "1" .And. oCO1Master:GetValue('CO1_TIPO') <> "TP" 
		lRet := .F.
		Help("" ,1, "A200RdcTP") //"Regime de execução apenas permitido para o tipo de modalidade Técnica e Preço (TP)."		
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VldExec()
Valida a execução
@author Antenor Silva
@param oModel
@since 05/02/2014
@version P11.90
@return lRet
/*/
//-------------------------------------------------------------------
Function A200VldExec()
Local oModel		:= FWModelActive()
Local oModCO1 	:= oModel:GetModel('CO1MASTER')
Local lRet 		:= .T.

If FwFldGet("CO1_LEI") == "4"
	If oModCO1:GetValue('CO1_EXEC') == "1" 
		oModCO1:LoadValue("CO1_REGEXE","")
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200EscFor()
Altera a partir do 4 fornecedor para Status Revogado
@author Aline Sebrian 
@param oModel
@since 07/02/2014
@version P11.90
@return lRet
/*/
//-------------------------------------------------------------------

Function A200EscFor(oModel)
Local oModCO3	:= oModel:GetModel("CO3DETAIL")
Local nX        := 0


For nX := 4 to oModCO3:Length()
	oModCO3:GoLine(nX)
	oModCO3:SetValue("CO3_STATUS","2")
	oModCO3:SetValue("CO3_OBS",STR0193) //"Licitante não classificado entre os três primeiros colocados na Etapa de Julgamento das Proposto – Modo de Disputa Combinado."
Next nX

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VldEsp
Valida espécie do edital de acordo com o tipo de modalidade - RDC.

@author Antenor Silva
@param oModel
@since 05/02/2014
@version P11.90
@return lRet
/*/
//-------------------------------------------------------------------
Function A200VldEsp(oModel)
Local lRet 	:= .T.
Local cLei 	:= FwFldGet('CO1_LEI')
Local cTpMod	:= FwFldGet('CO1_TIPO')
Local cEspc	:= FwFldGet('CO1_ESPECI') 

If cLei == "4"
	If cTpMod == "MO" .And. cEspc <> "3" 
		lRet := .F.
		Help("" ,1, "A200EspRDC")//"Especie não permitida para a modalidade selecionada."
	ElseIf cTpMod <> "MO" .And. cEspc == "3"
		lRet := .F.
		Help("" ,1, "A200EspRDC")//"Especie não permitida para a modalidade selecionada."
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200RegMod
Gatilha a Modalidade pela Regra escolhida

@author José Eulálio
@since 20/02/2014
@version P11.90
@return cModal
/*/
//-------------------------------------------------------------------
Function A200RegMod()

Local cRegra	:= FwFldGet('CO1_REGRA')
Local cModal	:= ""

If cRegra=="004"
	cModal:="RD"
ElseIf cRegra=="003"
	cModal:="PG"
Else	
	cModal:="CC"
EndIf

Return cModal

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VldMod
Alerta para Modalidades RDC e Pregão em outras Regras

@author José Eulálio
@since 20/02/2014
@version P11.90
@return lRet
/*/
//-------------------------------------------------------------------
Function A200VldMod()

Local lRet := .T.

If (FwFldGet("CO1_MODALI") == "RD" .And. FwFldGet("CO1_REGRA") != "004") .Or. ;
	(FwFldGet("CO1_MODALI") == "PG" .And. FwFldGet("CO1_REGRA") != "003") .Or. ;
	(FwFldGet("CO1_MODALI") != "RD" .And. FwFldGet("CO1_REGRA") == "004") .Or. ;
	(FwFldGet("CO1_MODALI") != "PG" .And. FwFldGet("CO1_REGRA") == "003")
		Help("" ,1, "Modalidade não permitida para a Regra selecionada")//"Modalidade não permitida para a Regra selecionada"
		lRet := .F.
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200ERR
Abre o edital permitindo inserir errata e historico

@author alexandre.gimenez
@since 16/04/2014
@version P12
@return lRet
/*/
//-------------------------------------------------------------------
Function GCP200ERR()
Local cView := ""	

cView := Iif(CO1->CO1_AVAL == '1',"GCPA200","GCPA201")
FwExecView("Histórico / Errata",cView,MODEL_OPERATION_UPDATE)	// "Histórico / Errata"

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP200REV
Abre o edital para revogar permitindo incluir apenas historico

@author alexandre.gimenez
@since 16/04/2014
@version P12
@return lRet
/*/
//-------------------------------------------------------------------
Function GCP200REV()
Local cView := ""	

If !Empty(CO1->CO1_DTPUBL)
	cView := Iif(CO1->CO1_AVAL == '1',"GCPA200","GCPA201")
	FwExecView("Revogar Edital",cView,MODEL_OPERATION_UPDATE)	// "Revogar Edital"
Else
	Help("",1,"GCPA200REV")//Não é possivel revogar não publicado.
EndIf


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} A200Atu
Valida se houve alteração no grid e campo obrigatorio foi preenchido.

@author alexandre.gimenez
@since 16/04/2014
@version P12
@return lRet
/*/
//-------------------------------------------------------------------
Function A200Atu(oModelGrid,cCampo)
Local nX 	:= 0
Local lRet	:= .F.

For nX := 1 To oModelGrid:Length()
	oModelGrid:GoLine(nX)
	If (oModelGrid:IsUpdated() .Or.  ( oModelGrid:IsInserted() .And. !Empty(oModelGrid:GetValue(cCampo)) )) .And. ;
		!oModelGrid:IsDeleted()
		lRet := .T.
		Exit
	EndIf
Next nX
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VldME
//Marca como inabilitados os fornecedores que não forem ME, EPP ou Cooperativa, caso o campo CO1_MEEPP == 1

@author José Eulálio
@since 15/04/2014
@version P11.90
@return lRet
/*/
//-------------------------------------------------------------------
Function A200VldME(oModel)
Local oModLic	:= oModel:GetModel("CO3DETAIL")
Local cCodFor := ""
Local cCodLoj := ""
Local lRet := .T.
Local nY

If (oModel:GetValue("CO1MASTER","CO1_MEEPP") == "1")
	SA2->(DbSetOrder(1))
	For nY := 1 To oModLic:length()
		oModLic:GoLine(nY)
		cCodFor := oModLic:GetValue("CO3_CODIGO")
		cCodLoj := oModLic:GetValue("CO3_LOJA")
		If	!oModLic:IsDeleted()		
			If SA2->(dbSeek(xFilial("SA2")+cCodFor+cCodLoj))
				If !(SA2->A2_TPJ $ "1|2")
					lRet := .F.
					Help( "",1, "GCP200ELMEPP")//Extistem licitantes que não são Microempresa ou Empresa de Pequeno Porte.
				EndIf
			EndIf
		EndIf
	Next nY
EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A200VldFrns
//Valida o preenchimento dos campos dos Licitantes

@author José Eulálio
@since 15/04/2014
@version P11.90
@return lRet
/*/
//-------------------------------------------------------------------
Function A200VldFrns(oModel)
Local lRet		   := .T.
Local nI 		   := 0
Local nI2 		   := 0
Local lLote 	   :=  oModel:GetModel('CO1MASTER'):GetValue('CO1_AVAL') == '2'
Local oModOwner  := If(!lLote, oModel:GetModel('CO2DETAIL'), oModel:GetModel('CO3DETAIL'))
Local oCO3Detail := oModel:GetModel('CO3DETAIL')
Local aSaveLines	:= FWSaveRows()

For nI := 1 To oModOwner:Length()
	oModOwner:GoLine(nI)
	If !lRet
		Exit
	EndIf
			
	If !oModOwner:IsDeleted()
		For nI2 := 1 To oCO3Detail:Length()
			If !lRet
				Exit
			EndIf				
			
			oCO3Detail:GoLine(nI2)
			If !oCO3Detail:IsDeleted()
				If Empty(oCO3Detail:GetValue('CO3_CODIGO')) .Or. Empty(oCO3Detail:GetValue('CO3_LOJA')) .Or. Empty(oCO3Detail:GetValue('CO3_VLUNIT'))					
					Help('',1,'A200LIC') //Existem campos obrigatórios não preenchidos na aba de Licitantes //Preencha os campos Código, Loja e Valor Unitário.  
					lRet := .F.
				EndIf
			EndIf				
		Next nI2	
	EndIf
Next nI

FWRestRows( aSaveLines )
Return lRet