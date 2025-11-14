#include "GCPA300.CH"
#Include 'PROTHEUS.CH'
#Include 'FWMVCDEF.CH'

Static aPercs := {}

#DEFINE CRLF Chr(13)+Chr(10)
//-------------------------------------------------------------------
/*/{Protheus.doc} GCPA300
Manutenção da Ata

@author Flavio Lopes Rasta
@since 06/11/2013
@version P11
@return nil
/*/
//-------------------------------------------------------------------
Function GCPA300()
Local oBrowse := FWMBrowse():New()

oBrowse:SetAlias('CPH')
oBrowse:SetDescription(STR0001)//'Manutenção da Ata'

oBrowse:AddLegend( "CPH_STATUS=='1'", "BLUE"  ,  STR0002)	//'Em Análise'
oBrowse:AddLegend( "CPH_STATUS=='2'", "GRAY"  ,  STR0003)	//'Aguardando Assinatura'
oBrowse:AddLegend( "CPH_STATUS=='3'", "GREEN",   STR0004)	//'Publicada'
oBrowse:AddLegend( "CPH_STATUS=='4'", "YELLOW" , STR0005)	//'Suspensa'
oBrowse:AddLegend( "CPH_STATUS=='5'", "RED"  ,   STR0006)	//'Cancelada'
oBrowse:AddLegend( "CPH_STATUS=='6'", "BLACK"  , STR0007)	//'Finalizada'
oBrowse:AddLegend( "CPH_STATUS=='7'", "ORANGE"  ,STR0008)	//'Aguardando Publicação'

oBrowse:Activate()
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Definição do menu

@author Flavio Lopes Rasta
@since 06/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------

Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title STR0015	Action 'GCP300Vis()'		OPERATION 2 ACCESS 0		//'Visualizar' 
ADD OPTION aRotina Title STR0001	Action 'GCP300Manu()'	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0		//'Manutenção da Ata'
ADD OPTION aRotina Title STR0016	Action 'GCP300Susp()'	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0	//'Suspender'
ADD OPTION aRotina Title STR0017	Action 'GCP300Retm()'	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0	//'Retomar'
ADD OPTION aRotina Title STR0018	Action 'GCP300Canc()'	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0	//'Cancelar'
ADD OPTION aRotina Title STR0019	Action 'GCP300Publ()'	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0		//'Publicar'
ADD OPTION aRotina Title STR0014	Action 'GCP300MSld()'	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0	// "Manutenção do Saldo"


Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

@author Flavio Lopes Rasta
@since 06/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oStruCPH	:= FWFormStruct(1, 'CPH')
Local oStruCO2	:= FWFormStruct(1, 'CO2')
Local oStruCO3	:= FWFormStruct(1, 'CO3')
Local oStruCPI	:= FWFormStruct(1, 'CPI')
Local oStruCPN	:= FWFormStruct(1, 'CPN', {|cCampo| !AllTrim(cCampo) $ "CPN_NUMATA"} )
Local oStruCPE	:= FWFormStruct(1, 'CPE')

Local oModel		:= Nil
 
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
                        { || "BR_VERDE" } , ;  		// [11] B Code-block de inicializacao do campo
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
                        { || "BR_VERDE" } , ;  		// [11] B Code-block de inicializacao do campo
                        NIL , ;                     // [12] L Indica se trata de um campo chave
                        NIL , ;                     // [13] L Indica se o campo pode receber valor em uma operação de update.
                        .T. )                       // [14] L Indica se o campo é virtual
                        
oStruCPI:AddField( ;                                                  
                        AllTrim('') , ; 			// [01] C Titulo do campo
                        AllTrim('') , ; 			// [02] C ToolTip do campo
                        'CPI_LEGEND' , ;            // [03] C identificador (ID) do Field
                        'C' , ;                     // [04] C Tipo do campo
                        50 , ;                      // [05] N Tamanho do campo
                        0 , ;                       // [06] N Decimal do campo
                        NIL , ;                     // [07] B Code-block de validação do campo
                        NIL , ;                     // [08] B Code-block de validação When do campo
                        NIL , ;                     // [09] A Lista de valores permitido do campo
                        NIL , ;                     // [10] L Indica se o campo tem preenchimento obrigatório
                        { || IIF((!Inclui .And. CPI->CPI_TIPO == '1') .Or. IsInCallStack('GCP200SRP'),"BR_AZUL","BR_AMARELO") } , ;  		// [11] B Code-block de inicializacao do campo
                        NIL , ;                     // [12] L Indica se trata de um campo chave
                        NIL , ;                     // [13] L Indica se o campo pode receber valor em uma operação de update.
                        .T. )                       // [14] L Indica se o campo é virtual
                    

oModel	:= MPFormModel():New('GCPA300',/*bPreValidacao*/, /*bPosValidacao*/{|oModel|GCP300PVLD(oModel)},/*bCommit*/, /*bCancel*/ )


oModel:AddFields('CPHMASTER'  ,  /*cOwner*/  ,oStruCPH, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid(  'CO2DETAIL'  , 'CPHMASTER'  ,oStruCO2, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:addGrid(  'CPNDETAIL'  , 'CPHMASTER'  ,oStruCPN)
oModel:AddGrid(  'CO3DETAIL'  , 'CO2DETAIL'  ,oStruCO3, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid(  'CPIDETAIL' , 'CO2DETAIL' ,oStruCPI, {|oModelGrid, nLine, cAction, cField|A300PreCPIN(oModelGrid, nLine, cAction, cField)} /*bPreValidacao*/, { |oModel| A300CPIN(oModel) }, /*bCarga*/ )
oModel:AddGrid(  'CPEDETAIL' , 'CPIDETAIL' ,oStruCPE, {|oModel, nLinha, cAcao|A300CPEPVl(oModel, nLinha, cAcao)}, {|oModel| A300POSPVl(oModel)})

//Relacionamentos
oModel:SetRelation('CO2DETAIL' , { {'CO2_FILIAL','xFilial("CO2")'},{ 'CO2_CODEDT', 'CPH_CODEDT' }, { 'CO2_NUMPRO', 'CPH_NUMPRO' } }, CO2->(IndexKey(3)) )
oModel:SetRelation('CO3DETAIL' , { {'CO3_FILIAL','xFilial("CO3")'},{ 'CO3_CODEDT', 'CPH_CODEDT' }, { 'CO3_NUMPRO', 'CPH_NUMPRO' }, { 'CO3_CODPRO', 'CO2_CODPRO' } }, CO3->(IndexKey(3)) )
oModel:SetRelation('CPNDETAIL', { {'CPN_FILIAL','xFilial("CPN")'},{ 'CPN_NUMATA', 'CPH_NUMATA' }}, CPN->(IndexKey(1)) )
oModel:SetRelation('CPIDETAIL', { {'CPI_FILIAL','xFilial("CPI")'},{ 'CPI_CODEDT', 'CPH_CODEDT' }, { 'CPI_NUMPRO', 'CPH_NUMPRO' }, { 'CPI_CODPRO', 'CO2_CODPRO' } }, CPI->(IndexKey(1)) )
oModel:SetRelation('CPEDETAIL', { {'CPE_FILIAL','xFilial("CPE")'},{ 'CPE_CODEDT', 'CPH_CODEDT' }, { 'CPE_NUMPRO', 'CPH_NUMPRO' }, { 'CPE_CODPRO', 'CO2_CODPRO' }, { 'CPE_CODORG', 'CPI_CODORG' }, { 'CPE_TIPO', 'CPI_TIPO' } }, CPE->(IndexKey(1)) )

//Filtro para verificar somente produtos válidos
oModel:GetModel('CO2DETAIL'):SetLoadFilter({{'CO2_STATUS',"'1'",MVC_LOADFILTER_EQUAL}})

//Colocado para não duplicar os dados
oModel:GetModel('CO2DETAIL' ):SetOnlyQuery(.T.)
oModel:GetModel('CO3DETAIL' ):SetOnlyQuery(IsInCallStack('GCP200SRP'))
oModel:GetModel('CPIDETAIL'):SetOnlyQuery(IsInCallStack('GCP200SRP'))

//Modelos não obrigatórios
oModel:GetModel( 'CPEDETAIL' ):SetOptional(.T.)
oModel:GetModel( 'CPNDETAIL' ):SetOptional(.T.)

oModel:GetModel('CPIDETAIL'):SetUniqueLine( { 'CPI_CODORG' } )

//Descrições
oModel:SetDescription( STR0001 )	//'Manutenção da Ata'
oModel:GetModel( 'CO2DETAIL' ):SetDescription( STR0010 )	//'Produtos'
oModel:GetModel( 'CO3DETAIL' ):SetDescription( STR0011 )	//'Licitantes'
oModel:GetModel( 'CPIDETAIL'):SetDescription( 'Orgãos' )
oModel:GetModel( 'CPEDETAIL'):SetDescription( 'Controle de saldo' )

oModel:SetVldActive({|oModel| GCP300VldA()})
oModel:SetActivate({|oModel| GCP300Ini(@oModel)})

Gcp017BMod(oModel, {'CPNDETAIL'})

If IsInCallStack('GCP300Manu')
	Gcp017BMod(oModel, {'CO2DETAIL','CO3DETAIL'/*,'CPIDETAILP', 'CPIDETAILN'*/},.T.)
EndIf

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author Flavio Lopes Rasta
@since 06/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ViewDef()
Local oView
Local oModel 	:= FWLoadModel( 'GCPA300' )
Local oStruCPH	:= FWFormStruct(2, 'CPH', {|cCampo| !AllTrim(cCampo) $ "CPH_AVAL"})
Local oStruCO2	:= FWFormStruct(2, 'CO2', {|cCampo| !AllTrim(cCampo) $ "CO2_ITEM, CO2_CODEDT, CO2_NUMPRO, CO2_REVISA, CO2_LOTE, CO2_STATUS, CO2_REMAN"} )
Local oStruCO3	:= FWFormStruct(2, 'CO3', {|cCampo| !AllTrim(cCampo) $ "CO3_CODEDT, CO3_NUMPRO, CO3_CODPRO, CO3_REVISA, CO3_LOTE, CO3_VLRPRE, CO3_PRZENT, CO3_CLASS, CO3_CLAANT, CO3_VALRRJ"} )
Local oStruCPI	:= FWFormStruct(2, 'CPI', {|cCampo| !AllTrim(cCampo) $ "CPI_CODEDT,CPI_NUMPRO,CPI_CODNAT,CPI_DESNAT,CPI_CODPRO,CPI_LOTE,CPI_TIPO"} )
Local oStrCPN		:= FWFormStruct(2, 'CPN', {|cCampo| !AllTrim(cCampo) $ "CPN_NUMATA"} )
Local oStrCPE		:= FWFormStruct(2, 'CPE', {|cCampo| !AllTrim(cCampo) $ "CPE_CODORG, CPE_DESORG, CPE_TIPO, CPE_CODEDT, CPE_NUMPRO, CPE_NUMATA, CPE_LOTE, CPE_CODPRO, CPE_OK"})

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
                                               

oStruCPI:AddField( ;                                                            // Ord. Tipo Desc.
                                               'CPI_LEGEND' , ;                    // [01] C Nome do Campo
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
oView:SetModel(oModel)
oView:AddField('CPHMASTER' , oStruCPH ) 
oView:AddGrid( 'VIEW_CO2' , oStruCO2,  'CO2DETAIL')
oView:AddGrid( 'VIEW_CO3' , oStruCO3,  'CO3DETAIL')
oView:AddGrid( 'VIEW_CPI', oStruCPI, 'CPIDETAIL')
oView:AddGrid('VIEW_CPN' , oStrCPN,'CPNDETAIL') 

oView:CreateHorizontalBox( 'TOPO', 26)
oView:CreateHorizontalBox( 'MEIO', 34)
oView:CreateHorizontalBox( 'INFERIOR', 40)

//Folder do Topo
oView:CreateFolder( 'FLDTOPO', 'CPHMASTER')
oView:AddSheet('FLDTOPO','FLDHIST',STR0046) //'Histórico da Ata'
oView:CreateHorizontalBox( 'HIST', 100, /*owner*/, /*lUsePixel*/, 'FLDTOPO', 'FLDHIST')	//'Participantes'
oView:SetOwnerView('VIEW_CPN','HIST')

//Folder de Baixo
oView:CreateVerticalBox( 'INFERIORVERT', 100, 'INFERIOR')

oView:CreateFolder( 'FLINFERIOR', 'INFERIORVERT')
oView:AddSheet('FLINFERIOR','FLLICITANTES',STR0011)	//'Licitantes'
oView:CreateVerticalBox( 'LICITA', 100,,,'FLINFERIOR','FLLICITANTES')
oView:CreateVerticalBox( 'BTREPACTUA', 100,,.T.,'FLINFERIOR','FLLICITANTES')
oView:AddOtherObject("OTHER_PANEL", {|oPanel| A300BtRep( oPanel, oView)})

oView:AddSheet('FLINFERIOR','FLPARTICIPA' ,STR0012)
oView:AddGrid('VIEW_CPE' , oStrCPE,'CPEDETAIL')
		
oView:CreateHorizontalBox( 'BPART', 100, /*owner*/, /*lPixel*/, 'FLINFERIOR', 'FLPARTICIPA')
oView:CreateFolder( 'FLPART', 'BPART')
oView:AddSheet('FLPART','FLORGP','Orgãos')
oView:CreateHorizontalBox( 'PARTI', 100, /*owner*/, /*lUsePixel*/, 'FLPART', 'FLORGP')
oView:AddSheet('FLPART','FLSLDP','Saldo')

oView:CreateHorizontalBox( 'SLDP', 100, /*owner*/, /*lUsePixel*/, 'FLPART', 'FLSLDP')

//Propritários
oView:SetOwnerView('CPHMASTER' , 'TOPO')
oView:SetOwnerView('VIEW_CO2' , 'MEIO')
oView:SetOwnerView('VIEW_CO3' , 'LICITA')
oView:SetOwnerView('VIEW_CPI', 'PARTI')
oView:SetOwnerView('OTHER_PANEL', 'BTREPACTUA')
oView:SetOwnerView('VIEW_CPE','SLDP')

//Títulos
oView:EnableTitleView('VIEW_CO2')
oView:EnableTitleView('VIEW_CO3')
oView:EnableTitleView('VIEW_CPI')
oView:EnableTitleView('VIEW_CPE')

oView:AddIncrementField('VIEW_CPE' , 'CPE_ITEM' )

// Propriedades
oStruCPH:SetProperty('*', 	MVC_VIEW_CANCHANGE,.F.) //Desabilita os campos
If FunName() == 'GCPA200'
	oStruCPH:SetProperty('CPH_NUMATA', 	MVC_VIEW_CANCHANGE,.T.) //habilita num Ata
EndIf

oStruCPI:SetProperty('CPI_QTDRES', MVC_VIEW_CANCHANGE, .F.)	//Habilita este campo
oStruCPI:SetProperty('CPI_QTDCON', MVC_VIEW_CANCHANGE, .F.)	//Habilita este campo
oStruCPI:SetProperty('CPI_SALDO', MVC_VIEW_CANCHANGE, .F.)		//Habilita este campo

// Agrupadores
oStruCPH:AddGroup( "GRP1" , STR0047 , "" , 1 )//'1º Publicação'
oStruCPH:AddGroup( "GRP2" , STR0048 , "" , 1 )//'2º Publicação'
oStruCPH:AddGroup( "GRP3" , STR0049 , "" , 1 )//'3º Publicação'
oStruCPH:AddGroup( "GRP4" , STR0050 , "" , 1 )//'4º Publicação'

oStruCPH:SetProperty( "CPH_DTPB1"  , MVC_VIEW_GROUP_NUMBER, "GRP1" )
oStruCPH:SetProperty( "CPH_CANAL1" , MVC_VIEW_GROUP_NUMBER, "GRP1" )
oStruCPH:SetProperty( "CPH_DTPB2"  , MVC_VIEW_GROUP_NUMBER, "GRP2" )
oStruCPH:SetProperty( "CPH_CANAL2" , MVC_VIEW_GROUP_NUMBER, "GRP2" )
oStruCPH:SetProperty( "CPH_DTPB3"  , MVC_VIEW_GROUP_NUMBER, "GRP3" )
oStruCPH:SetProperty( "CPH_CANAL3" , MVC_VIEW_GROUP_NUMBER, "GRP3" )
oStruCPH:SetProperty( "CPH_DTPB4"  , MVC_VIEW_GROUP_NUMBER, "GRP4" )
oStruCPH:SetProperty( "CPH_CANAL4" , MVC_VIEW_GROUP_NUMBER, "GRP4" )

oView:SetAfterViewActivate({||GCPA300AtLg(oModel)} )

oView:AddUserButton(STR0051, 'CLIPS', {|oView|  A300Legend()})//"Legenda"

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300Bloc
Rotina para bloqueio de modelos - Necessidade de bloquear caronas de acordo com o estado

@author guilherme.pimentel
@param oModel - modelo Ativo
@since 20/11/2013
@return lRet
@version 1.0
/*/
//-------------------------------------------------------------------

Function GCP300Bloc(oModel)
Local lRet		:= .T.
Local lPerm	:= .F.
Local oModelCPH  := oModel:GetModel('CPHMASTER')
Local oModelCPI := oModel:GetModel('CPIDETAIL')
Local oModelCPE := oModel:GetModel('CPEDETAIL')

Local cRegra	:= CO1->CO1_REGRA
Local cOrgao	:= CO1->CO1_CODORG
Local cUF		:= ''

If CPA->(DbSeek(xFilial('CPA')+cOrgao))
	cUF := CPA->CPA_UF
	If CPK->(DbSeek(xFilial('CPK')+cRegra+cUF))
		lPerm := CPK->CPK_CARONA == '2'
		lRet := .T.
	EndIf
EndIf

If Empty(oModelCPH:GetValue('CPH_DTPB1'))
	lPerm := .T.	
	oModelCPE:SetNoUpdateLine(.T.)
	oModelCPE:SetNoInsertLine(.T.)
	oModelCPE:SetNoDeleteLine(.T.)
EndIf

If lRet
	oModelCPI:SetNoUpdateLine(lPerm)
	oModelCPI:SetNoInsertLine(lPerm)
	oModelCPI:SetNoDeleteLine(lPerm)
	
	oModelCPE:SetNoUpdateLine(lPerm)
	oModelCPE:SetNoInsertLine(lPerm)
	oModelCPE:SetNoDeleteLine(lPerm)
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300Dlg()
Rotina para criação da tela onde será informada a Justificativa

@author Matheus Lando Raimundo
@since 12/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------
Function GCP300Dlg(cJust, cCabecalho, lPublic, dDataDe, cCanal)
Local oDlg		:= Nil
Local oFont1	:= Nil      
Local lRet		:= .F.

Default lPublic := .F.

If !lPublic
	Define Font oFont1 Name "Consolas" Size 07,17
	Define MsDialog oDlg Title cCabecalho From 0,0 To 190,400 Of oDlg Pixel 
							@ 06,06 To 80,195 LABEL  OF oDlg PIXEL 
						@ 15,09 Get oObs  Var cJust Multiline Text Font oFont1 Size 183 ,60 Valid !Empty(cJust)  Pixel Of oDlg
						ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{|| lRet := .T. ,oDlg:End()},{|| lRet := .F., oDlg:End()})
Else
	Define Font oFont1 Name "Consolas" Size 07,17
	Define MsDialog oDlg Title cCabecalho From 0,0 To 100,400 Of oDlg Pixel 
							@ 06,06 To 35,195 LABEL  OF oDlg PIXEL
							@ 09,40 SAY STR0021+":" OF oDlg PIXEL		//'Data de Publicação'  
							@ 16,40 Get oDataDe   Var dDataDe  Font oFont1 Size 50 ,10 Valid /*!Empty(dDataDe) .AND. GCP300VlP(dDataDe)*/ Pixel Of oDlg
							
							@ 09,120 SAY 'Canal de Publicação'+":" OF oDlg PIXEL		//'Canal de Publicação'  
							@ 16,120 MSGet oCanal  Var cCanal Font oFont1 Size 50 ,10 Valid /*!Empty(Trim(cCanal))*/ Of oDlg PIXEL  
							
							ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{||  lRet := A300VlOk(dDataDe, cCanal, oDlg) },{|| lRet := .F., oDlg:End()})

EndIf							
						
Return lRet											

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300AtSt()
Rotina para cancelamento da Ata

@author Matheus Lando Raimundo
@since 12/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------
Function GCP300AtSt(cStatus, cJust, lPublic, dDataDe)
Local cStAnt := ""
Local cStNovo := ""
Local cLinhas := ""
Default cJust := ""

Do Case
	Case CPH->CPH_STATUS == '1'        
    	cStAnt := STR0002					//'Em Análise'
   	Case CPH->CPH_STATUS == '2'        
    	cStAnt := STR0003					//'Aguardando Assinatura'
    Case CPH->CPH_STATUS == '3'        
    	cStAnt := STR0004					//'Publicada'
   	Case CPH->CPH_STATUS == '4'        
    	cStAnt := STR0005					//'Suspensa'
   	Case CPH->CPH_STATUS == '5'
    	cStAnt := STR0006					//'Cancelada'
	Case CPH->CPH_STATUS == '6'
    	cStAnt := STR0007					//'Finalizada'    	 	
    Case CPH->CPH_STATUS == '7'
    	cStAnt := STR0008					//'Aguardando Publicação'
    Case CPH->CPH_STATUS == '8'
    	cStAnt := STR0022					//'Processo Remanescente'                                                      
EndCase

Do Case
	Case cStatus == '1'        
    	cStNovo := STR0002					//'Em Análise'
   	Case cStatus == '2'        
    	cStNovo := STR0003					//'Aguardando Assinatura'
    Case cStatus == '3'        
    	cStNovo := STR0004					//'Publicada'
   	Case cStatus == '4'        
    	cStNovo := STR0005					//'Suspensa'
   	Case cStatus == '5'
    	cStNovo := STR0006					//'Cancelada'
	Case cStatus == '6'
    	cStNovo := STR0007					//'Finalizada'    	 	
    Case cStatus == '7'
    	cStNovo := STR0008					//'Aguardando Publicação'                                                      
    Case cStatus == '8'
    	cStNovo := STR0022					//'Processo Remanescente'
EndCase

RecLock("CPH",.F.)
CPH->CPH_STATUS := cStatus

If !Empty(CPH->CPH_JUSTIF)
	cLinhas := CRLF + CRLF
EndIf

RecLock("CPN",.T.)
CPN->CPN_FILIAL 	:= xFilial('CPN')
CPN->CPN_NUMATA	:= CPH->CPH_NUMATA
CPN->CPN_DATA 		:= dDataBase
CPN->CPN_HORA 		:= Time()
CPN->CPN_TIPO		:= '1'
CPN->CPN_ORIGEM	:= cStAnt
CPN->CPN_DESTIN	:= cStNovo
CPN->CPN_USER		:= __cUserId
If !Empty(cJust) 
	CPN->CPN_JUST	:= cJust
EndIf
CPN->(MsUnLock())


/*If !Empty(cJust) 
	CPH->CPH_JUSTIF := CPH->CPH_JUSTIF + cLinhas +    STR0023 + CRLF + ;
															STR0024+"  : " + cStAnt + CRLF + ;
															STR0025+": " + cStNovo + CRLF + ;
															STR0026+" : " + UsrRetName(__cUserId) + CRLF + ;	
													    	STR0027+"  : "+  DtoC(dDataBase) + CRLF + ;													    	 
													    	STR0028+": " + cJust						//'A Ata foi alterada'###'De'###'Para'###'Por'###'Em'###'Justificativa'
Else
	CPH->CPH_JUSTIF := CPH->CPH_JUSTIF + cLinhas +    STR0023 + CRLF + ;
															STR0024+"  : " + cStAnt + CRLF + ;
															STR0025+": " + cStNovo + CRLF + ;
															STR0026+" : " + UsrRetName(__cUserId) + 	CRLF + ;
													    	STR0027+"  : "+  DtoC(dDataBase)			//'A Ata foi alterada'###'De'###'Para'###'Por'###'Em'
EndIf*/

//Primeira publicação
If Empty(CPH->CPH_VGATAI)
	If lPublic
		CPH->CPH_VGATAI := dDataDe
		CPH->CPH_VGATAF := dDataDe + 365
	EndIf
EndIf											 
											 
CPH->(MsUnLock())

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300Susp()
Rotina para suspensão da Ata

@author Matheus Lando Raimundo
@since 12/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------
Function GCP300Susp()
Local cJust := ""

If GCP300Alt()
	If CPH->CPH_STATUS == '4'
		Help(' ', 1, 'A300ATASUS')		//'A Ata já está suspensa!' 	   	
	ElseIf GCP300Dlg(@cJust, STR0030)					//'Informe a Justificativa da Suspensão da Ata'
		GCP300AtSt('4', cJust)
	EndIf								
EndIf

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300Canc()
Rotina para cancelamento da Ata

@author Matheus Lando Raimundo
@since 12/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------
Function GCP300Canc()
Local cJust := ""

If GCP300Alt()	   	 	
	If  GCP300Dlg(@cJust, STR0031)		//'Informe a Justificativa do Cancelamento da Ata'
		GCP300AtSt('5', cJust)
	EndIf
EndIf		

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300Fnlz()
Rotina para Finalização da Ata

@author Matheus Lando Raimundo
@since 12/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------
Function GCP300Fnlz()
Local cJust := ""

GCP300AtSt('6', cJust)

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300Retm()
Rotina para Retomada da Ata

@author Matheus Lando Raimundo
@since 12/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------
Function GCP300Retm()
Local cJust := ""
Local lRet  := .T.

If GCP300Alt()
	If CPH->CPH_STATUS <> '4'
	Help(' ', 1, 'A300ATASUSR')		//'Não será possível retomar a Ata, pois ela não está suspensa!'
	lRet := .F.
	Else	 	
		GCP300AtSt('3', cJust)						
	EndIf						
EndIf	
Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300Publ()
Rotina para Publicação da Ata

@author Matheus Lando Raimundo
@since 12/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------
Function GCP300Publ()
Local cJust := ""
Local dDataDe  := CToD("")
Local cCanal	:= CriaVar('CPH_CANAL1')

If GCP300Alt(.T.)
	If CPH->CPH_STATUS == '4'
		Help(' ', 1, 'A300ATASUSP')			//'A Ata está suspensa!'
	ElseIf 	CPH->CPH_STATUS == '3'
		Help(' ', 1, 'A300ATAPUBL')			//'A Ata está Publicada!'
	ElseIf !Empty(CPH->CPH_DTPB4)
		Help(' ', 1, 'A300ATAPUBLMT')			//Foi excedido o limite de 4 publicações.
	ElseIf	CPH->CPH_STATUS == '7'
		If GCP300Dlg(, STR0034,.T., @dDataDe, @cCanal)				//'Informe a Vigência da Ata'
			A300GrvPb(dDataDe,cCanal)
			GCP300AtSt('3', cJust, .T.,dDataDe)
		EndIf
	EndIf		
EndIf		

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300Alt()
Rotina que verifica se a ata não esta finalizada

@author Matheus Lando Raimundo
@since 12/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------
Function GCP300Alt(lPublic)
Local lRet := .T.
Default lPublic := .F.

If CPH->CPH_STATUS == '1' 
	lRet := .F.
	Help(' ', 1, 'A300ATAANA')		//'Não será possível alterar a situação da Ata, pois seu status está: Em Analise'
ElseIf	CPH->CPH_STATUS == '2'
	lRet := .F.
	Help(' ', 1, 'A300ATAASS')		//'Não será possível alterar a situação da Ata, pois seu status está: Aguardando Assinatura'
ElseIf	CPH->CPH_STATUS == '4'
	If IsInCallStack('GCP300Manu')
		lRet := .F.
		Help(' ', 1, 'A300ATASUSALT')		//'Não será possível alterar a situação da Ata, pois seu status está: Suspensa'	
	Endif
ElseIf	CPH->CPH_STATUS == '5'
	lRet := .F.
	Help(' ', 1, 'A300ATACANCEL')		//'Não será possível alterar a situação da Ata, pois seu status está: Cancelada'
ElseIf CPH->CPH_STATUS =='6'    
	lRet := .F.
	Help(' ', 1, 'A300ATAFIN')		//'Não será possível alterar a situação da Ata, pois seu status está: Finalizada'
ElseIf CPH->CPH_STATUS =='8'    
	lRet := .F.
	Help(' ', 1, 'A300ATAREMA')		//'Não será possível alterar a situação da Ata, pois seu status está: Processo Remanescente'
EndIf

If !lPublic	
	If CPH->CPH_STATUS == '7' 
	lRet := .F.
		Help(' ', 1, 'A300ATAPUBAG')		//'Não será possível alterar a situação da Ata, pois seu status está: Aguardando Publicacao'
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300VldA()
Rotina que valida a abertura da Ata de acordo os meses de publicação.

@author Matheus Lando Raimundo
@since 12/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------
Function GCP300VldA()
Local lRet := .T.
Local dDataUlPb 	:= CPH->CPH_DTPB1

//Pega a última data de publicação.
If !Empty(CPH->CPH_DTPB4)
	dDataUlPb := CPH->CPH_DTPB4	
ElseIf !Empty(CPH->CPH_DTPB3)
	dDataUlPb := CPH->CPH_DTPB3
ElseIf !Empty(CPH->CPH_DTPB2)
	dDataUlPb := CPH->CPH_DTPB2
ElseIf !Empty(CPH->CPH_DTPB1)
	dDataUlPb := CPH->CPH_DTPB1
EndIf

If (CPH->CPH_STATUS == '3') .And. (dDatabase - CPH->CPH_VGATAI) > 365	
	Help(' ', 1, 'A300ATAVIGEX')				//'A Ata excedeu o prazo de vigência e será Cancelada!'
	GCP300AtSt('5', "")
	lRet := .F.
ElseIf (CPH->CPH_STATUS == '3') .And. (dDatabase - dDataUlPb) > 90
	lRet := .F.
	Help(' ', 1, 'A300ATAREPUB')				//'A Ata excedeu o prazo de 90 dias sem Publicação, a mesma será alterada para Aguardando Publicalção!'
	GCP300AtSt('7', "")
EndIf	
Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} A300CarInd
Verificação individual dos caronas

@author guilherme.pimentel
@since 21/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A300CarInd()
Local oModel	  := FWModelActive()
Local oModelCO2 := oModel:GetModel('CO2DETAIL')
Local lRet := .T.

If oModel:GetId() == 'GCPA300' .Or. oModel:GetId() == 'GCPA300' 
	If FwFldGet('CPI_QTDLIC') > oModelCO2:GetValue('CO2_QUANT')
		lRet := .F.		
	EndIf
EndIf  

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A300CarTot
Verificação total dos caronas

@author guilherme.pimentel
@since 21/11/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A300CarTot()
Local oModel	  := FWModelActive()
Local oModelCPI := oModel:GetModel('CPIDETAIL')
Local oModelCO2 := oModel:GetModel('CO2DETAIL')
Local aSaveLines	:= FWSaveRows()
Local nX   := 0
Local nTotQuant := 0
Local lRet := .T.

If oModel:GetId() == 'GCPA300' .Or. oModel:GetId() == 'GCPA300'
	For nX := 1 To oModelCPI:Length()
		oModelCPI:GoLine(nX)
		If !oModelCPI:IsDeleted() .And. oModelCPI:GetValue('CPI_TIPO') == '2'
			nTotQuant += oModelCPI:GetValue('CPI_QTDLIC')
		EndIf	
	Next Nx
	
	If nTotQuant > (oModelCO2:GetValue('CO2_QUANT') * 5)
		lRet := .F.
	EndIf  
EndIf

FWRestRows( aSaveLines )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A300CPIN
Ajuste no tipo do não participante

@author guilherme.pimentel
@since 21/11/2013
@version 1.0
@param oModel
@return lRet
/*/
//-------------------------------------------------------------------

Function A300CPIN(oModel)
Local oMdl   		:= FWModelActive()
Local lRet 		:= .T.
Local aQtdsP		:= {}
Local aQtdsN		:= {}
Local aQtdsTotal 	:= {}
Local nI 			:= 0

lRet := !(Empty(oModel:GetValue("CPI_QTDLIC")))

If !IsInCallStack('GCP200SRP')
	If lRet
		aQtdsN := GPCA200Qtds(oMdl, 'CPIDETAIL')
		
		For nI := 1 To Len(aQtdsP)
			Aadd(aQtdsTotal, aQtdsN[nI])
		Next nI	
		
	Else
		help("",1,"A300QTDLIC") //Quantidade licitada não informada. Favor informe a quantidade.
	EndIf
EndIf
	 
Return lRet

//------------------------------------------------------------------------
/*/{Protheus.doc} A300BtRep
Botão de repactuação

@author Flavio Lopes Rasta
@since 10/09/2013
@version P11
/*/
//------------------------------------------------------------------------
Function A300BtRep( oPanel, oView )
Local lWhen 	:= .T.
Local oModel := FWModelActive()
If (oModel:GetOperation() == MODEL_OPERATION_VIEW) .OR. IsInCallStack('GCPA200')
	lWhen 	:= .F.
Endif

@ oPanel:nTop + 15, 5 Button STR0040 Size 37, 10 Message STR0041 Pixel Action (A300REPAC(),oView:Refresh('CO3DETAIL')) of oPanel when lWhen

Return .T.

//------------------------------------------------------------------------
/*/{Protheus.doc} A300BtSld
Botão de manutenção do saldo

@author guilherme.pimentel
@since 26/11/2013
@version P11
/*/
//------------------------------------------------------------------------
Function A300BtSld( oPanel, oView, oModel )
Local lWhen 	:= .T.
Default oModel := FWModelActive()

If (oModel:GetOperation() == MODEL_OPERATION_VIEW) .OR. IsInCallStack('GCPA200')
	lWhen 	:= .F.
Endif

@ oPanel:nTop + 15, 5 Button STR0042 Size 37, 10 Message STR0043 Pixel Action (GCP300Sld(oModel,oView),oView:Refresh('CPIDETAILP')) of oPanel when lwhen

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} A300REPAC()
Rotina para repactuação dos preços da ata do SRP

@author Flavio Lopes Rasta
@since 20/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------

Function A300REPAC()
Local aArea := GetArea()
Local aSaveLines := FWSaveRows()
Local oModel := FWModelActive() 
Local cTipAta := oModel:GetValue('CPHMASTER','CPH_AVAL') 
Local cChave := 	oModel:GetValue('CO3DETAIL','CO3_CODEDT')+oModel:GetValue('CO3DETAIL','CO3_NUMPRO')

If oModel:GetValue('CO3DETAIL','CO3_STATUS') == '5' //Vencedor
	If cTipAta == '2'
		CO3->(DbSetOrder(2))
		CO3->(DbSeek(xFilial('CO3')+cChave+oModel:GetValue('CO3DETAIL','CO3_LOTE')+oModel:GetValue('CO3DETAIL','CO3_CODIGO')))									
		FWExecView ('', "GCPA311", MODEL_OPERATION_UPDATE ,/*oDlg*/ ,{||.T.},{|| GCP311Atu(oModel) },/*nPercReducao*/ ,/*aEnableButtons*/ ,  /*bCancel*/ )
	Else
		CO3->(DbSetOrder(1))
		CO3->(DbSeek(xFilial('CO3')+cChave+;
										oModel:GetValue('CO2DETAIL','CO2_CODPRO')+;
										'2'+;
										oModel:GetValue('CO3DETAIL','CO3_CODIGO')+;
										oModel:GetValue('CO3DETAIL','CO3_LOJA')))
		aPercs := A310PercsV(oModel)
		FWExecView ('', "GCPA310", MODEL_OPERATION_UPDATE ,/*oDlg*/ ,{||.T.},{|| GCP310Atu(oModel) },/*nPercReducao*/ ,/*aEnableButtons*/ ,  /*bCancel*/ )
	Endif
Else
	Aviso(STR0052,STR0044,{'OK'})//ATENCAO	//'A Repactuação de preços está disponível apenas para os licitantes vencedores'
Endif	

FWRestRows( aSaveLines )
RestArea( aArea )

oModel:Activate()
Return .T.


/*
*/
Function GCP300Sld(oModel,oView)
Local aArea := GetArea()
Local aSaveLines := FWSaveRows()



CPI->(DbSetOrder(1))
CPI->(DbSeek(xFilial("CPI")+oModel:GetValue("CPHMASTER","CPH_CODEDT")+oModel:GetValue("CPHMASTER","CPH_NUMPRO")+oModel:GetValue("CPIDETAIL","CPI_CODORG")))
	
FWExecView ('', 'GCPA320', MODEL_OPERATION_UPDATE ,/*oDlg*/ , {||.T.},{|| GCP320Atu(oModel) }/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,  /*bCancel*/ )

	
oView:Refresh()

FWRestRows( aSaveLines )
RestArea( aArea )
Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300Vis()
Função para visualização da Ata de acordo com a avaliação

@author Matheus Lando 
@since 20/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------
Function GCP300Vis()

If CO1->(DbSeek(xFilial('CO1')+CPH->CPH_CODEDT+CPH->CPH_NUMPRO))
	If CPH->CPH_AVAL = '1'	
		FWExecView ('', "GCPA300", MODEL_OPERATION_VIEW ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,  /*bCancel*/ )
	ElseIf CPH->CPH_AVAL = '2'
		FWExecView ('', "GCPA301", MODEL_OPERATION_VIEW ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,  /*bCancel*/ )
	EndIf	
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300Manu()
Função para manutenção da Ata de acordo com a avaliação

@author Matheus Lando 
@since 20/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------
Function GCP300Manu()
Local nGravou := 0
If CO1->(DbSeek(xFilial('CO1')+CPH->CPH_CODEDT+CPH->CPH_NUMPRO))
	If GCP300Alt()
		Begin Transaction
	
		If CPH->CPH_AVAL = '1'	
			nGravou := FWExecView ('', "GCPA300", MODEL_OPERATION_UPDATE ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,  /*bCancel*/ )
		ElseIf CPH->CPH_AVAL = '2'
			nGravou := FWExecView ('', "GCPA301", MODEL_OPERATION_UPDATE ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,  /*bCancel*/ )
		EndIf	
	
		If nGravou == 1
			DisarmTransaction()
		EndIf
		End Transaction
	Endif
EndIf
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300VlP(dDataDe)
Função para validar a data de publicação da ata.

@author Flavio Lopes Rasta
@since 20/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------
Function GCP300VlP(dDataDe)
Local aArea 	:= GetArea()
Local lRet 	:= .T.


C01->(DbSetOrder(1))
If CO1->(DbSeek(xFilial('CO1')+CPH->CPH_CODEDT+CPH->CPH_NUMPRO))
	If CO1->CO1_DTHOMO > dDataDe
		Help("",1,"GCP300VlP",,STR0045+Dtoc(CO1->CO1_DTHOMO),4,1)	//"A data da publicação deve ser maior ou igual a: "
		lRet:= .F.
	Endif 
EndIf

RestArea( aArea ) 
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A300WHENNP()
Funcao when para validar se o nao participante (Carona) ja teve efetuou
alguma manutenção de saldo na ata.

@author alexandre.gimenez
@since 10/12/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function A300WHENNP()
Local oModel	:= FwModelActive()
Local lRet		:= .T.

If IsInCallStack("GCP300Manu") 
	//-- Caso não tenha quantidade reservada e nem quantidade consumida
	lRet := Empty(oModel:GetModel('CPIDETAIL'):GetValue('CPI_QTDRES')) .And. ;
			 Empty(oModel:GetModel('CPIDETAIL'):GetValue('CPI_QTDCON')) .And. ;
			 oModel:GetModel('CPIDETAIL'):GetValue('CPI_TIPO') == '2' 
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} A300PreCPIN()
Pre valid da não participante

@author alexandre.gimenez
@since 10/12/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Static Function A300PreCPIN(oModelGrid, nLine, cAction, cField)
Local lRet := .T.

If cAction = 'DELETE'
	lRet := A300WHENNP()
	If !lRet
		Help("",1,"A300NOEXCLUI") //Não é permitido excluir órgão que tenha reserva ou quantidade consumida.
	ElseIf oModelGrid:GetValue('CPI_TIPO') == '1' //Não é permitida a exclusão de participantes da ata.
		Help("",1,"A300NOP")
		lRet := .F.
	EndIf
EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A300VldQNP()
Funcao para validar a quantidade informada para um orgao nao participante (carona)

@author alexandre.gimenez
@since 10/12/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function A300VldQNP()
Local lRet		:= .T.

If IsInCallStack("GCP300Manu") 

	If lRet := A300CarInd()//Valida se quantidade maior que licitada
		lRet :=  A300CarTot() //Valida se soma é 5vezes qtd licitada
		If !lRet
			Help("",1,"A300CarTot")	//"A totalidade das contratações não pode exceder 5 vezes o quantitativo total."
		EndIf
	Else
		Help("",1,"A300CarInd")	//"A contratação não pode exceder 100% do quantitativo total registrado em ata."
	EndIf
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300Ini
Função de inicialização do modelo

@author guilherme.pimentel

@Param oModel - Modelo ativo
@since 11/12/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------

Function GCP300Ini(oModel)
Local lRet := .T.

GCP300Bloc(oModel)
If oModel:GetOperation() <> MODEL_OPERATION_VIEW
	A300IniSld(oModel)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A300IniSld
Inicialização dos saldos

@author guilherme.pimentel

@Param oModel - Modelo ativo
@since 11/12/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------

Function A300IniSld(oModel)
Local oModelCPH := Nil
Local oModelCO2 := Nil
Local oModelCPI := Nil
Local nX := 0
Local nY := 0
Local lRet := .T.
Local aSaveLines	:= FWSaveRows()

Default oModel := FWModelActive() 

oModelCPH := oModel:GetModel('CPHMASTER')
oModelCO2 := oModel:GetModel('CO2DETAIL')
oModelCPI := oModel:GetModel('CPIDETAIL')

For nX := 1 to oModelCO2:Length()
	oModelCO2:GoLine(nX)
	nQuant := 0
	For nY := 1 to oModelCPI:Length()
		oModelCPI:GoLine(nY)
		nQuant += oModelCPI:GetValue('CPI_SALDO')
	Next nY
	oModelCO2:SetNoUpdateLine(.F.)
	oModelCO2:LoadValue('CO2_SALDO',nQuant)
	oModelCO2:SetNoUpdateLine(.T.)
Next nX

oModelCO2:GoLine(1)
oModelCPI:GoLine(1)

FWRestRows( aSaveLines )	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A300GrvPb
Gravação das datas e canal de publicação

@author guilherme.pimentel

@Param dData - Data da publicação
@Param cCanal - Canal da publicação
@since 11/12/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------

Function A300GrvPb(dData,cCanal)

RecLock("CPH",.F.)
If Empty(CPH->CPH_DTPB1)
	CPH->CPH_DTPB1 := dData
	CPH->CPH_CANAL1 := cCanal	
ElseIf Empty(CPH->CPH_DTPB2)
	CPH->CPH_DTPB2 := dData
	CPH->CPH_CANAL2 := cCanal
ElseIf Empty(CPH->CPH_DTPB3)
	CPH->CPH_DTPB3 := dData
	CPH->CPH_CANAL3 := cCanal
ElseIf Empty(CPH->CPH_DTPB4)
	CPH->CPH_DTPB4 := dData
	CPH->CPH_CANAL4 := cCanal
EndIf
MsUnLock()

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} GCPA300AtLg(oModel, oView)
Função para atualizar as legendas dos modelos

@author Matheus Lando
@since 20/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------
Function GCPA300AtLg(oModel)
Local nI 		:= 0
Local nI2 		:= 0
Local oModLic 	:= oModel:GetModel('CO3DETAIL')
Local oModProd	:= oModel:GetModel("CO2DETAIL")
Local oView 	:= FWViewActive() 

Gcp017BMod(oModel, {'CO2DETAIL','CO3DETAIL'},.F.)

For nI := 1 To oModProd:Length()
	oModProd:GoLine(nI)
	GCP200SetLeg("CO3_STATUS",oModProd:GetValue('CO2_STATUS'))
		
	For nI2 := 1 To oModLic:Length()
		oModLic:GoLine(nI2)
		GCP200SetLeg("CO3_STATUS",oModlic:GetValue('CO3_STATUS'))
	Next nI	
Next nI	 	 

Gcp017BMod(oModel, {'CO2DETAIL','CO3DETAIL'},.T.)
A200PFirst()

oView:Refresh("VIEW_CO2")
oView:Refresh("VIEW_CO3")

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} A310PercsV(oModel, oModell310)
Função para recuperar os percentuais dos produtos

@author Matheus Lando
@since 20/11/2013
@version P11
@return aRotina
/*/
//--------------------------------------------------------------------
Function A310PercsV(oModel)
Local oCO3Detail	:= oModel:GetModel('CO3DETAIL')
Local oCO2Detail	:= oModel:GetModel('CO2DETAIL')
Local nI			:= 0
Local nI2 			:= 0
Local cCodigo 		:= oCO3Detail:GetValue('CO3_CODIGO')
Local cLoja		:= oCO3Detail:GetValue('CO3_LOJA')
Local aPercs 		:= {}
Local aSaveLines	:= FWSaveRows()
 
For nI := 1 tO oCO2Detail:Length()
	oCO2Detail:GoLine(nI)
	
	For nI2 := 1 tO oCO3Detail:Length()
		oCO3Detail:GoLine(nI2)
		If  cCodigo == oCO3Detail:GetValue('CO3_CODIGO')  .And.  cLoja == oCO3Detail:GetValue('CO3_LOJA') .And. oCO3Detail:GetValue('CO3_STATUS') == '5'
			aadd(aPercs, {oCO2Detail:GetValue('CO2_CODPRO'), oCO3Detail:GetValue('CO3_PERCRJ')})				
		EndIf
	Next nI2
Next nI
FWRestRows( aSaveLines )
Return aPercs

//-------------------------------------------------------------------
/*/{Protheus.doc} A300GetPrcs()
Função para retornar o array com os percentuais dos produtos

@author Matheus Lando
@since 20/11/2013
@version P11
@return aRotina
/*/
//--------------------------------------------------------------------
Function A300GetPrcs() 
//--
Return aPercs

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300MSld()
Funcao para chamar a tela de manutencao do saldo com geracao de documentos	

@author alexandre.gimenez	
@since 16/12/2013
@version 1.0
@return Nil
/*/
//--------------------------------------------------------------------
Function GCP300MSld() 

If GCP300VldA()
	If CPH->CPH_STATUS <> '3'
		Help('',1,"A300NOPUBL") //A Ata não está publicada, esta funcionalidade esta desativada.
	Else
		FWExecView ('', "GCPA320", MODEL_OPERATION_UPDATE ,/*oDlg*/ ,{||.T.},,/*nPercReducao*/ ,/*aEnableButtons*/ ,  /*bCancel*/ )
	EndIf
EndIf


Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} A300CPEPVl
Rotina de pos validação do modelo 

@author guilherme.pimentel

@param oModel = Modelo
@return lRet - Confirmação da validação
@since 17/12/2013
@version P11
/*/
//-------------------------------------------------------------------
Function A300CPEPVl(oModelCPE, nLinha, cAcao)

Local oModel	  := FWModelActive()
Local oModelCPI := oModel:GetModel('CPIDETAIL')
Local nQuant := 0
Local nX := 0
Local lRet := .T.
Local aSaveLines	:= FWSaveRows()

For nX := 1 To oModelCPE:Length()
	oModelCPE:GoLine(nX)
	If cAcao == 'DELETE' .And. nX == nLinha
		If (oModelCPE:GetValue('CPE_TIPMOV')=='2')
			lRet := .F.
			Help(' ', 1, 'A300CPEPVl') //Não é possível deletar registros de baixa.
		EndIf
	ElseIf cAcao == 'UNDELETE' .And. nX == nLinha
		nQuant += IF(oModelCPE:GetValue('CPE_TIPMOV')=='1',oModelCPE:GetValue('CPE_QUANT'),0)
	ElseIf !oModelCPE:IsDeleted()
		nQuant += IF(oModelCPE:GetValue('CPE_TIPMOV')=='1',oModelCPE:GetValue('CPE_QUANT'),0)
	EndIf
Next nX 

oModelCPE:GoLine(1)

If nQuant + oModelCPI:GetValue('CPI_QTDCON') <= oModelCPI:GetValue('CPI_QTDLIC') 
	oModelCPI:SetValue('CPI_QTDRES',nQuant )
Else
	lRet := .F.
	Help(' ', 1, 'A300CPEPVl') //O valor reservado é maior que o licitado.
EndIf
	

FWRestRows( aSaveLines )									      			        		

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300PVLD()
Pos validação do modelo

@author Matheus Lando	
@since 16/12/2013
@version 1.0
@return Nil
/*/
//--------------------------------------------------------------------
Function GCP300PVLD(oModel)
Local lRepac 		:= .F.
Local lRet 		:= .T.
Local nI  			:= 0
Local oCO3Detail	:= oModel:GetModel('CO3DETAIL')
Local cJust		:= ""

For nI := 1 To oCO3Detail:Length()
	oCO3Detail:GoLine(nI)
	If oCO3Detail:GetValue('CO3_PERCRJ') <> 0
		lRepac := .T.
		Exit
	EndIf
Next nI

If lRepac
	If GCP300Dlg(@cJust, 'Justificativa Repactuação')
		RecLock("CPN",.T.)
		CPN->CPN_FILIAL 	:= xFilial('CPN')
		CPN->CPN_NUMATA	:= CPH->CPH_NUMATA
		CPN->CPN_DATA 		:= dDataBase
		CPN->CPN_HORA 		:= Time()
		CPN->CPN_TIPO		:= '2'
		CPN->CPN_USER		:= __cUserId
		CPN->CPN_JUST		:= cJust
		CPN->(MsUnLock())
		lRet := .T.
	Else
		Help(' ', 1, 'GCP300JUST') //A Ata está suspensa!	
		lRet := .F.				
	EndIf		
EndIf	
	
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} A300WHEN()
when do campo cpe_quant

@author Alexandre.gimenez	
@since 18/12/2013
@version 1.0
@return Nil
/*/
//--------------------------------------------------------------------
Function A300WHEN(oModelCPE)
Local lRet := oModelCPE:GetValue('CPE_TIPMOV') == '1'

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP300PVLD()
Pos validação do modelo

@author Matheus Lando	
@since 16/12/2013
@version 1.0
@return Nil
/*/
//--------------------------------------------------------------------
Function A300POSPVl(oModel)
Local lRet := .F.

lRet := oModel:GetValue('CPE_QUANT') > 0

If !lRet
	Help(' ', 1, 'GCP300QUANT')		//A quantidade deve ser maior do que zero
EndIf

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} A300GetOrg(nTipo)
Funcao para pegar o orgao

@author Alexandre.gimenez	
@since 18/12/2013
@version 1.0
@return Nil
/*/
//--------------------------------------------------------------------
Function A300GetOrg(nTipo)
Local oModel := FwModelActive()
Local cRet := ""

If Valtype(oModel) == "O"
	cRet := IIF(nTipo = 1, oModel:GetModel('CPIDETAILP'):GetValue('CPI_CODORG'),oModel:GetModel('CPIDETAILN'):GetValue('CPI_CODORG'))
Else
	cRet := CPI->CPI_CODORG
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A300Legend()
Funcao para mostrar legendas.	

@author alexandre.gimenez	
@since 16/12/2013
@version 1.0
@return Nil
/*/
//--------------------------------------------------------------------
Function A300Legend()
Local aLeg             := {}

aAdd(aLeg,{"BR_AZUL"     	,STR0054})	//"Participante"
aAdd(aLeg,{"BR_AMARELO"  	,STR0055 })//"Carona"

BrwLegenda(STR0051,STR0056,aLeg) //"Legenda"//"Orgao"

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} A300VlOk()
Valida os campos de data e canal de publicação

@author Alexandre.gimenez	
@since 18/12/2013
@version 1.0
@return Nil
/*/
//--------------------------------------------------------------------
Function A300VlOk(dData ,cCanal,oDlg)
Local lRet := .T.

If Empty(dData)
	lRet := .F.
	Help(' ', 1, 'GCP300DTPUB') // Informe a data de Publicação
ElseIf !GCP300VlP(dData)
	lRet := .F.
ElseIf Empty(Trim(cCanal))
	lRet := .F.
	Help(' ', 1, 'GCP300NCNL') //Informe o canal de publicação		
EndIf	

If lRet
	oDlg:End()
EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A300IniTip()
Inicializador padrão do tipo do participante

@author guilherme.pimentel	
@since 19/12/2013
@version 1.0
@return Nil
/*/
//--------------------------------------------------------------------

Function A300IniTip()
local cRet := ""

cRet := IF(IsInCallStack('GCPA300'),"2","1")

Return cRet

