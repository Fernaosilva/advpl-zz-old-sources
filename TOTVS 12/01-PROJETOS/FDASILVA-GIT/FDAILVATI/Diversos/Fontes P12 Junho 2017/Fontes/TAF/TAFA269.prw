#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA269.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA269
Exclusão de Evento Enviado Indevidamente

@author Anderson Costa
@since 12/09/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA269()

Local   oBrw        :=  FWmBrowse():New()

oBrw:SetDescription(STR0001)    //"Exclusão de Evento Enviado Indevidamente"
oBrw:SetAlias( 'CMJ')
oBrw:SetMenuDef( 'TAFA269' )
oBrw:SetFilterDefault( "CMJ_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )

oBrw:AddLegend( "CMJ_EVENTO == 'I' ", "GREEN"		, "Registro Incluído" )
oBrw:AddLegend( "CMJ_EVENTO == 'A' ", "YELLOW"		, "Registro Alterado" )
oBrw:AddLegend( "CMJ_EVENTO == 'E' ", "RED"			, "Registro Excluído" ) 

oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Anderson Costa
@since 12/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "" , "TAF269Xml" , "1" }, { "" , "TAF269Vld" , "2" },{ "" , "xFunHisAlt( 'CMJ','TAFA269' )", "3" }}
Local aRotina := {}
	
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA269' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA269" , , aFuncao)
EndIf

Return (aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Anderson Costa
@since 12/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruCMJ  :=  FWFormStruct( 1, 'CMJ' )
Local oModel    :=  MPFormModel():New( 'TAFA269' ,,,{|oModel| SaveModel(oModel)})

oModel:AddFields('MODEL_CMJ', /*cOwner*/, oStruCMJ)
oModel:GetModel('MODEL_CMJ'):SetPrimaryKey({'CMJ_FILIAL', 'CMJ_ID', 'CMJ_VERSAO'})

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Anderson Costa
@since 12/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local   oModel      :=  FWLoadModel( 'TAFA269' )
Local   oStruCMJ    :=  FWFormStruct( 2, 'CMJ' )
Local   oView       :=  FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_CMJ', oStruCMJ, 'MODEL_CMJ' )

oView:EnableTitleView( 'VIEW_CMJ', STR0001 )    //"Exclusão de Evento Enviado Indevidamente"
oView:CreateHorizontalBox( 'FIELDSCMJ', 100 )
oView:SetOwnerView( 'VIEW_CMJ', 'FIELDSCMJ' )

xFunRmFStr(@oStruCMJ, 'CMJ')
oStruCMJ:RemoveField('CMJ_REGREF') //Não mostra o campo que tem o R_E_C_N_O_ da origem.

Return oView
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF269Xml
@author Evandro dos Santos Oliveira
@since 23/10/2013
@version 1.0
		
@Param:
lJob   - Informa se foi chamado por Job
nOpc   - Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )

@return
cXml - Estrutura do Xml do Layout S-2900 
/*/
//-------------------------------------------------------------------
Function TAF269Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    	:= ""
Local cLayout 	:= "2900"
Local cReg    	:= "Exclusao" 
	
Default lJob 		:= .F.
Default cAlias 	:= "CMJ"
Default nRecno	:= 1
Default nOpc		:= 1


cXml :=		"<infoExclusao>"    
cXml +=	 		xTafTag("tpEvento",Posicione("C8E",1,xFilial("C8E") + CMJ->CMJ_TPEVEN,"C8E_CODIGO"))
cXml +=			xTafTag("nrReciboEvento",CMJ->CMJ_NRRECI)
	
DBSelectArea("C9V")  
C9V->(DBSetOrder(1))
C9V->(MsSeek(xFilial("CMJ")+CMJ->CMJ_TRABAL))
cXml +=			"<ideTrabalhador>"    
cXml +=				xTafTag("cpfTrab",C9V->C9V_CPF)	
cXml +=				xTafTag("nisTrab",C9V->C9V_NIS)
cXml +=			"</ideTrabalhador>"    
cXml +=			"<ideFolhaPagto>"    
cXml +=				xTafTag("indApuracao",CMJ->CMJ_INDAPU)
cXml +=				xTafTag("perApuracao",CMJ->CMJ_PERAPU)    
cXml +=			"</ideFolhaPagto>"
cXml +=		"</infoExclusao>"
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Estrutura do cabecalho³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cXml := xTafCabXml(cXml,"CMJ",cLayout,cReg)

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Executa gravacao do registro³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF269Vld	
@author Evandro dos Santos Oliveira
@since 23/10/2013
@version 1.0

@param		
lJob   - Informa se foi chamado por Job
nOpc   - Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
/*/
//-------------------------------------------------------------------
Function TAF269Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro	:= {} 
Local aCampos   := {}
Local cStatus	:= 0

Default lJob := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CMJ->( Recno() )
	
If (CMJ->CMJ_STATUS $ (' 1'))	
	
	//Valida o perApuracao
	If !Empty(CMJ->CMJ_PERAPU)
		If CMJ->CMJ_INDAPU == "1"
			If Left(CMJ->CMJ_PERAPU,2) < "01" .Or. Left(CMJ->CMJ_PERAPU,2) > "12" .Or. Len(AllTrim(CMJ->CMJ_PERAPU)) <> 6 //Formato MMAAAA
				AADD(aLogErro,{"CMJ_PERAPU","000318","CMJ", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		ElseIf CMJ->CMJ_INDAPU == "2"
			If Len(AllTrim(CMJ->CMJ_PERAPU)) <> 4 //Formato AAAA
				AADD(aLogErro,{"CMJ_PERAPU","000318","CMJ", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		EndIf
	EndIf
	
	//REGRA_EXISTE_INFO_EMPREGADOR - Não existe data nesse evento, então a regra não pode ser chamada.
	
	//REGRA_EVE_EXCLUSAO_VALIDA_NRRECIBO
	dBSelectArea('C8E')
	dBSetOrder(1)
	If dbSeek(xFilial('C8E')+CMJ->CMJ_TPEVEN)	 
		If !(((C8E->C8E_CODIGO >= 'S-2100' .And. C8E->C8E_CODIGO <= 'S-2820');
			.Or. (C8E->C8E_CODIGO >= 'S-1100' .And. C8E->C8E_CODIGO <= 'S-1500'));
			.And. !(C8E->C8E_CODIGO >= 'S-1000' .And. C8E->C8E_CODIGO <= 'S-1080')) 
			 aAdd(aLogErro,{"CMJ_TPEVEN","000310","CMJ",nRecno})	//STR0310 - Evento em Branco ou Inválido. Eventos válidos: S-2100 a S-2820 e S-1100 a S-1500 	 
		EndIf
		
		//REGRA_EXCLUSAO_EVENTO_ADMISSAO 	
		If (C8E->C8E_CODIGO >= 'S-2100' .And. C8E->C8E_CODIGO <= 'S-2200')
			T269VlAdm(@aLogErro, nRecno)  			
		ElseIf (C8E->C8E_CODIGO = "S-1100")
			dBSelectArea('C8Y')
			dBSetOrder(6)
			If !(MsSeek(xFilial('C8Y')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_PERAPU <> C8Y->C8Y_PERAPU)
				AADD(aLogErro,{"CMJ_PERAPU","000318","CMJ", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
			
		ElseIf (C8E->C8E_CODIGO = "S-1200")
			dBSelectArea('C91')
			dBSetOrder(5)
			If !(MsSeek(xFilial('C91')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> C91->C91_TRABAL)
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			ElseIf (CMJ->CMJ_PERAPU <> C91->C91_PERAPU)
				AADD(aLogErro,{"CMJ_PERAPU","000318","CMJ", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-1300")
			dBSelectArea('CRW')
			dBSetOrder(4)
			If !(MsSeek(xFilial('CRW')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> CRW->CRW_IDFUNC)
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			EndIf
		
		ElseIf (C8E->C8E_CODIGO $ "S-1310|S-1320|S-1330|S-1340")
			dBSelectArea('CMN')
			dBSetOrder(4)
			If !(MsSeek(xFilial('CMN')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_PERAPU <> CMN->CMN_PERAPU)
				AADD(aLogErro,{"CMJ_PERAPU","000318","CMJ", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
				
		ElseIf (C8E->C8E_CODIGO = "S-1350")
			dBSelectArea('CMR')
			dBSetOrder(4)
			If !(MsSeek(xFilial('CMR')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_PERAPU <> CMR->CMR_PERAPU)
				AADD(aLogErro,{"CMJ_PERAPU","000318","CMJ", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-1360")
			dBSelectArea('C8Q')
			dBSetOrder(4)
			If !(MsSeek(xFilial('C8Q')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_PERAPU <> C8Q->C8Q_PERAPU)
				AADD(aLogErro,{"CMJ_PERAPU","000318","CMJ", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
						
		ElseIf (C8E->C8E_CODIGO = "S-1370")
			dBSelectArea('C9B')
			dBSetOrder(5)
			If !(MsSeek(xFilial('C9B')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_PERAPU <> C9B->C9B_PERAPU)
				AADD(aLogErro,{"CMJ_PERAPU","000318","CMJ", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-1380")
			dBSelectArea('CRR')
			dBSetOrder(4)
			If !(MsSeek(xFilial('CRR')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_PERAPU <> CRR->CRR_PERAPU)
				AADD(aLogErro,{"CMJ_PERAPU","000318","CMJ", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-1390")		
			dBSelectArea('CRV')
			dBSetOrder(3)
			If !(MsSeek(xFilial('CRV')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_PERAPU <> CRV->CRV_PERAPU)
				AADD(aLogErro,{"CMJ_PERAPU","000318","CMJ", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		ElseIf (C8E->C8E_CODIGO = "S-1399")
			dBSelectArea('CUO')
			dBSetOrder(3)
			If !(MsSeek(xFilial('CUO')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_PERAPU <> CUO->CUO_PERAPU)
				AADD(aLogErro,{"CMJ_PERAPU","000318","CMJ", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-1800")
			dBSelectArea('CRS')
			dBSetOrder(4)
			If !(MsSeek(xFilial('CRS')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			EndIf
						
		ElseIf (C8E->C8E_CODIGO $ "S-2100|S-2200|S-2220|S-2240|S-2600|S-2620|S-2680|")
			dBSelectArea('C9V')
			dBSetOrder(8)
			If !(MsSeek(xFilial('C9V')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> C9V->C9V_ID)
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-2260")
			dBSelectArea('CM0')
			dBSetOrder(6)
			If !(MsSeek(xFilial('CM0')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> CM0->CM0_TRABAL)
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-2280")
			dBSelectArea('C8B')
			dBSetOrder(4)
			If !(MsSeek(xFilial('C8B')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> C8B->C8B_FUNC)
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-2320")
			dBSelectArea('CM6')
			dBSetOrder(4)
			If !(MsSeek(xFilial('CM6')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> CM6->CM6_FUNC )
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			EndIf
						
		ElseIf (C8E->C8E_CODIGO = "S-2325")
			dBSelectArea('CRE')
			dBSetOrder(4)
			If !(MsSeek(xFilial('CRE')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> CRE->CRE_FUNC)
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-2330")
			dBSelectArea('CRF')
			dBSetOrder(4)
			If !(MsSeek(xFilial('CRF')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> CRF->CRF_FUNC)
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-2340")
			dBSelectArea('CM5')
			dBSetOrder(5)
			If !(MsSeek(xFilial('CM5')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> CM5->CM5_TRABAL)
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-2345")
			dBSelectArea('CRH')
			dBSetOrder(5)
			If !(MsSeek(xFilial('CRH')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> CRH->CRH_TRABAL)
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-2360")
			dBSelectArea('CM9')
			dBSetOrder(4)
			If !(MsSeek(xFilial('CM9')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> CM9->CM9_FUNC )
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-2365")
			dBSelectArea('CRI')
			dBSetOrder(4)
			If !(MsSeek(xFilial('CRI')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> CRI->CRI_FUNC)
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-2400")
			dBSelectArea('CM8')
			dBSetOrder(5)
			If !(MsSeek(xFilial('CM8')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> CM8->CM8_TRABAL)
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-2405")
			dBSelectArea('CRG')
			dBSetOrder(4)
			If !(MsSeek(xFilial('CRG')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> CRG->CRG_TRABAL)
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			EndIf				
			
		ElseIf (C8E->C8E_CODIGO = "S-2800")
			dBSelectArea('CMD')
			dBSetOrder(4)
			If !(MsSeek(xFilial('CMD')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> CMD->CMD_FUNC )
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-2820")
			dBSelectArea('CMF')
			dBSetOrder(4)
			If !(MsSeek(xFilial('CMF')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			ElseIf (CMJ->CMJ_TRABAL <> CMF->CMF_FUNC)
				aAdd(aLogErro,{"CMJ_NRRECI","000424","CMJ",nRecno})	//STR0424 - "Trabalhador informado difere do trabalhador referente ao evento que está sendo excluído."
			EndIf
		
		ElseIf (C8E->C8E_CODIGO = "S-2900")
			dBSelectArea('CMJ')
			dBSetOrder(4)
			If !(MsSeek(xFilial('CMJ')+CMJ->CMJ_NRRECI))
				aAdd(aLogErro,{"CMJ_NRRECI","000423","CMJ",nRecno})	//STR0423 - "Protocolo não encontrado. Para excluir um evento, é necessário que o protocolo encontre-se na base de dados."
			EndIf
		
		EndIf
		
		
		
		
	Else
		aAdd(aLogErro,{"CMJ_TPEVEN","000310","CMJ",nRecno})	//STR0310 - Evento em Branco ou Inválido. Eventos válidos: S-2100 a S-2820 e S-1100 a S-1500 
	EndIf

	//ATUALIZO O STATUS DO REGISTRO³
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	
	Begin Transaction 
		If RecLock("CMJ",.F.)
			CMJ->CMJ_STATUS := cStatus
			CMJ->(MsUnlock())
		EndIf
	End Transaction 

Else
	AADD(aLogErro,{"CMJ","000305", "CMJ", nRecno })   
EndIf
		
//Nao apresento o alert quando utilizo o JOB para validar³
If !lJob
	xValLogEr(aLogErro)
EndIf

	
Return(aLogErro)
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@author Evandro dos Santos oliveira
@since 23/10/2013
@version 1.0

@param   oModel -  Modelo de dados
@return .T.
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local nOperation 	:= oModel:GetOperation()
Local oModelCMJ  	:= oModel:GetModel("MODEL_CMJ") 
Local cVerAnt    	:= ""  
Local cProtocolo 	:= ""
Local cVersao    	:= ""    
Local cEvento	 	:= "" 
Local cChvRegAnt 	:= ""
Local nX,nY		:= 0
Local aGrava	 	:= {}

Begin Transaction	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CMJ', 'CMJ_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  			
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 
	    	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CMJ->( DbSetOrder( 3 ) )
	    If CMJ->( MsSeek( xFilial( 'CMJ' ) + CMJ->CMJ_ID + '1' ) )
	    	
			If CMJ->CMJ_STATUS $ ( "2|3|4" )   
				
				If nOperation == MODEL_OPERATION_DELETE 
					oModel:DeActivate()
					oModel:SetOperation( 4 ) 	
					oModel:Activate()
		        EndIf
			
				oModelCMJ := oModel:GetModel( 'MODEL_CMJ' )  
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt   	:= oModelCMJ:GetValue( "CMJ_VERSAO" )				
				cProtocolo	:= oModelCMJ:GetValue( "CMJ_PROTUL" )
				cEvento	:= oModelCMJ:GetValue( "CMJ_EVENTO" )   
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas    ³
				//³na tela, pois o usuario ja fez as modificacoes que precisava  ³
				//³mesmas estao armazenadas em memoria, ou seja, nao devem ser   ³
				//³consideradas agora.					                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nX := 1 To 1
					For nY := 1 To Len( oModelCMJ:aDataModel[ nX ] )			
						Aadd( aGrava, { oModelCMJ:aDataModel[ nX, nY, 1 ], oModelCMJ:aDataModel[ nX, nY, 2 ] } )									
					Next
				Next  
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³ 
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FAltRegAnt( 'CMJ', '2' ) 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu preciso setar a operacao do model³
				//³como Inclusao                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oModel:DeActivate()
				oModel:SetOperation( 3 ) 	
				oModel:Activate() 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu realizo a inclusao do novo registro ja³
				//³contemplando as informacoes alteradas pelo usuario     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nX := 1 To Len( aGrava )	
					oModel:LoadValue( 'MODEL_CMJ', aGrava[ nX, 1 ], aGrava[ nX, 2 ] )
				Next        
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao que sera gravada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVersao := xFunGetVer()	
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
				oModel:LoadValue( 'MODEL_CMJ', 'CMJ_VERSAO', cVersao )
				oModel:LoadValue( 'MODEL_CMJ', 'CMJ_VERANT', cVerAnt )
				oModel:LoadValue( 'MODEL_CMJ', 'CMJ_PROTPN', cProtocolo )
				oModel:LoadValue( 'MODEL_CMJ', 'CMJ_PROTUL', "" )
				
				
				If nOperation == MODEL_OPERATION_DELETE 		
					oModel:LoadValue( 'MODEL_CMJ', 'CMJ_EVENTO', "E" )                                               		                    		
				Else
					If cEvento == "E"
						oModel:LoadValue( 'MODEL_CMJ', 'CMJ_EVENTO', "I" )
					Else
						oModel:LoadValue( 'MODEL_CMJ', 'CMJ_EVENTO', "A" )
					EndIf			
				EndIf		
					    
				FwFormCommit( oModel ) 
			Else
				cChvRegAnt := CMJ->CMJ_ID + CMJ_VERANT              
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If CMJ->CMJ_EVENTO == "E"
	                If nOperation == MODEL_OPERATION_DELETE
	                	If Aviso( STR0002, STR0003, { STR0004, STR0005 }, 1 ) == 2 
	                		cChvRegAnt := ""
	                	EndIf
		            Else
	                	oModel:LoadValue( "MODEL_CMJ", "CMJ_EVENTO", "A" )
	                EndIf
				EndIf
													
				If !Empty( cChvRegAnt )
					TAFAltStat( 'CMJ', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If CMJ->CMJ_EVENTO == "A" .Or. CMJ->CMJ_EVENTO == "E"
							TAFRastro( 'CMJ', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf 
End Transaction       
	    
Return (.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF269Grv
@author Evandro dos Santos Oliveira
@since 22/10/2013
@version 1.0
		
@param
cLayout	- Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
        		alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
           		tratamentos de acordo com o layout que esta sendo enviado.
nOpc  		- Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv 		- Filial do ERP para onde as informacoes deverao ser importadas
oXML   		- Objeto com as informacoes a serem manutenidas ( Outras Integracoes )  
cTafKey 	- Chave do registro que está sendo excluído.

@Return    
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as 
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao 
/*/
//-------------------------------------------------------------------
Function TAF269Grv( cLayout, nOpc, cFilEv, oXML, cTafKey )

Local cCmpsNoUpd 	:=	"|CMJ_FILIAL|CMJ_ID|CMJ_VERSAO|CMJ_VERANT|CMJ_PROTUL|CMJ_PROTPN|CMJ_EVENTO|CMJ_STATUS|CMJ_ATIVO|"
Local cCabec     	:=	"/eSocial/evtExclusao/infoExclusao"
//Layouts que podem ser excluídos através desse evento.
Local cLaysOK		:=	"S-1100|S-1200|S-1300|S-1310|S-1320|S-1330|S-1340|S-1350|S-1360|"+; // Layouts Mensais
						"S-1370|S-1380|S-1390|S-1399|S-1400|S-1800|" 						  +; // Layouts Mensais
						"S-2100|S-2200|S-2220|S-2240|S-2260|S-2280|S-2320|"				  +; // Layouts Eventuais
						"S-2325|S-2340|S-2345|S-2360|S-2365|S-2400|S-2405|" 				  +; // Layouts Eventuais
				   		"S-2330|S-2600|S-2620|S-2680|S-2800|S-2820|S-2900|" 					 //	 Layouts Eventuais
 
Local lRet       	:= .F.
Local aIncons    	:= {}
Local aRules     	:= {}
Local aChave     	:= {}
Local oModel     	:= Nil
Local nX			:= 0
Local aRecibo		:= ""
Local cTpEvento		:= ""
Local nRecOrigem	:= 0
Local lDelRec		:= .F. 
Local cRecibo		:= ""

Private oDados   	:= {}
Private lVldModel 	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.

Default cLayout 	:= ""
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil
Default cTafKey  	:= ""
	
oDados := oXML

//Pego o layout para verificar se é um layout que pode ser excluído através desse evento.
cLayoutRef := FTafGetVal( cCabec + "/tpEvento", "C", .F., @aIncons, .F. )

If (cLayoutRef $ cLaysOK) .And. (nOpc <> 5)

	cTpEvento := FGetIdInt("tpEvento","", cLayoutRef,, .F.)
	aADD( aChave, { "C", "CMJ_TPEVEN" , cTpEvento, .T. } )
	//Verifica se o número do recibo já veio preenchido no xml.
   
	cRecibo := FTafGetVal( cCabec + "/nrReciboEvento", "C", .F. ) 		 
	If (cRecibo = "")
		//Caso não tenha o número do recibo busca na nossa base de dados.
		aRecibo := T269NroRec(FTafGetVal( cCabec + "/tpEvento", "C", .F. ) , cTafKey)
	EndIf 	
	//Add o número do recibo para o array aChave
	aADD( aChave, { "C", "CMJ_NRRECI" , IIf(Empty(AllTrim(cRecibo)),aRecibo[1,1],cRecibo) , .T. } )
	
	
	Begin Transaction 
		//Se não tiver número de recibo, verifica se o registro ainda não foi transmitido e deleta ele.
		If (cRecibo = "")		
			(aRecibo[1,2])->( DbSetOrder( aRecibo[1,3] ) )
			If (aRecibo[1,2])->( MsSeek( aRecibo[1,4] ) )
				nRecOrigem	:= (aRecibo[1,2])->(RECNO()) //Pega o RECNO da origem para salvar no S2900
				If	(&(aRecibo[1,2] + "->" + aRecibo[1,2] + "_STATUS") $ ' 0')
					lDelRec	:= .T.		
					RecLock(aRecibo[1,2],.F.) 
					DbDelete() 
					MsUnLock()
				EndIf
			EndIf			
		EndIf
		
		If FTafVldOpe( "CMJ", 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA269", cCmpsNoUpd )
			//Carrego array com os campos De/Para de gravacao das informacoes                                       
			aRules := TAF269Rul( cLayout, cTafKey )
			
			//Começo a gravar as informações.
			oModel:LoadValue( "MODEL_CMJ", "CMJ_FILIAL", CMJ->CMJ_FILIAL )
			oModel:LoadValue( "MODEL_CMJ", "CMJ_TPEVEN", cTpEvento  )
			oModel:LoadValue( "MODEL_CMJ", "CMJ_NRRECI", IIf(Empty(AllTrim(cRecibo)),aRecibo[1,1],cRecibo ))
			oModel:LoadValue( "MODEL_CMJ", "CMJ_REGREF", nRecOrigem )
			If (lDelRec)//Caso tenha deletado um registro que não foi transmitido, grava como inativo.
				oModel:LoadValue( "MODEL_CMJ", "CMJ_ATIVO", "2") //Neste caso já cria o registro como inativo.
			EndIf
			//Rodo o aRules para gravar as informacoes
			For nX := 1 To Len( aRules )                 					
			 	oModel:LoadValue( "MODEL_CMJ", aRules[ nX, 01 ],  FTafGetVal( aRules[ nX, 02 ], aRules[nX, 03], aRules[nX, 04], @aIncons, .F. ) )
			Next nX					
		EndIf
	End Transaction 
	
	//Efetiva a operacao desejada
	FWFormCommit( oModel )	 
	lRet := .T.							 			   
	oModel:DeActivate()
Endif
				
Return { lRet, aIncons }    


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF269Rul           

Regras para gravacao das informacoes do registro S-2365

@Param


@Return	
aRull  - Regras para a gravacao das informacoes

@author Leandro Prado
@since 27/01/2014
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF269Rul( cTagOper , cTafKey)
Local cCabec	:= "/eSocial/evtExclusao/infoExclusao"
Local aRull	:= {}

aAdd( aRull,{ "CMJ_TRABAL" , FGetIdInt("cpfTrab","", cCabec +  "/ideTrabalhador/cpfTrab")	, "C", .T. } ) // ID do Trabalhador 
aAdd( aRull,{ "CMJ_INDAPU" , cCabec + "/ideFolhaPagto/indApuracao", "C", .F. } ) // Ind. Per. Apuração 
aAdd( aRull,{ "CMJ_PERAPU" , cCabec + "/ideFolhaPagto/perApuracao", "C", .F. } ) // Per. Apuração			
			 
Return ( aRull )  
//-------------------------------------------------------------------
/*/{Protheus.doc} T269NroRec           

Função que pesquisa o nrRecibo (***_PROTUL) do registro que está sendo excluído.
Caso não encontre ou o registro ainda não tenha sido transmitido, irá retornar branco ("")

@Param
cTpEvento - O tipo do evento, por exemplo, "S-2260"
cTafKey - A chave de busca na tabela do evento.

@Return	
aRet  - nrRecibo(***_PROTUL), Tabela, Indice ID+Versao, Chave: Filial + ID + Versao

@author Leandro Prado
@since 27/01/2014
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Function T269NroRec(cTpEvento, cTafKey)
Local nPosEve		:= 0
Local aEvexTbl	:= {}
Local cTbl			:= ""
Local nIndice		:= 0
Local aRet			:= {} //nrRecibo(***_PROTUL), Tabela, Indice ID+Versao, Chave ID + Versao
Local cCampo		:= ""
/*
Valores de preenchimento do array aEvexTbl:
1 - Evento
2 - Tabela
3 - Índice da chave única da Aplicação;
4 - Índice da chave única da tabela;
5 - Campos da chave única da tabela;
*/
aAdd(aEvexTbl,{"S-1100","C8Y", "2", "1", "C8Y_FILIAL + C8Y_ID + C8Y_VERSAO"} ) 
aAdd(aEvexTbl,{"S-1200","C91", "2", "1", "C91_FILIAL + C91_ID + C91_VERSAO"} ) 
aAdd(aEvexTbl,{"S-1300","CRW", "2", "1", "CRW_FILIAL + CRW_ID + CRW_VERSAO"} ) 
aAdd(aEvexTbl,{"S-1310","CMN", "2", "1", "CMN_FILIAL + CMN_ID + CMN_VERSAO"} ) 
aAdd(aEvexTbl,{"S-1320","CMN", "2", "1", "CMN_FILIAL + CMN_ID + CMN_VERSAO"} ) 
aAdd(aEvexTbl,{"S-1330","CMN", "2", "1", "CMN_FILIAL + CMN_ID + CMN_VERSAO"} ) 
aAdd(aEvexTbl,{"S-1340","CMN", "2", "1", "CMN_FILIAL + CMN_ID + CMN_VERSAO"} ) 
aAdd(aEvexTbl,{"S-1350","CMR", "2", "1", "CMR_FILIAL + CMR_ID + CMR_VERSAO"} ) 
aAdd(aEvexTbl,{"S-1360","C8Q", "2", "1", "C8Q_FILIAL + C8Q_ID + C8Q_VERSAO"} )   
aAdd(aEvexTbl,{"S-1370","C9B", "2", "1", "C9B_FILIAL + C9B_ID + C9B_VERSAO"} ) 
aAdd(aEvexTbl,{"S-1380","CRR", "2", "1", "CRR_FILIAL + CRR_ID + CRR_VERSAO"} )  
aAdd(aEvexTbl,{"S-1390","CRV", "2", "1", "CRV_FILIAL + CRV_ID + CRV_VERSAO"} )  
aAdd(aEvexTbl,{"S-1399","CUO", "2", "1", "CUO_FILIAL + CUO_ID + CUO_VERSAO"} )  
aAdd(aEvexTbl,{"S-1400","CMX", "2", "1", "CMX_FILIAL + CMX_ID + CMX_VERSAO"} )   
				//   {"S-1800","CUG",} 	,;
aAdd(aEvexTbl,{"S-2100","C9V", "4", "1", "C9V_FILIAL + C9V_ID + C9V_VERSAO + C9V_NOMEVE"} )
aAdd(aEvexTbl,{"S-2200","C9V", "4", "1", "C9V_FILIAL + C9V_ID + C9V_VERSAO + C9V_NOMEVE"} )
aAdd(aEvexTbl,{"S-2220","C9V", "4", "1", "C9V_FILIAL + C9V_ID + C9V_VERSAO + C9V_NOMEVE"} )
aAdd(aEvexTbl,{"S-2240","C9V", "4", "1", "C9V_FILIAL + C9V_ID + C9V_VERSAO + C9V_NOMEVE"} )
aAdd(aEvexTbl,{"S-2260","CM0", "4", "1", "CM0_FILIAL + CM0_ID + CM0_VERSAO"} )
aAdd(aEvexTbl,{"S-2280","C8B", "2", "1", "C8B_FILIAL + C8B_ID + C8B_VERSAO"} ) 
aAdd(aEvexTbl,{"S-2320","CM6", "2", "1", "CM6_FILIAL + CM6_ID + CM6_VERSAO"} )
aAdd(aEvexTbl,{"S-2325","CRE", "2", "1", "CRE_FILIAL + CRE_ID + CRE_VERSAO"} )
aAdd(aEvexTbl,{"S-2330","CRF", "2", "1", "CRF_FILIAL + CRF_ID + CRF_VERSAO"} )
aAdd(aEvexTbl,{"S-2340","CM5", "2", "1", "CM5_FILIAL + CM5_ID + CM5_VERSAO"} )   
aAdd(aEvexTbl,{"S-2345","CRH", "2", "1", "CRH_FILIAL + CRH_ID + CRH_VERSAO"} )
aAdd(aEvexTbl,{"S-2360","CM9", "2", "1", "CM9_FILIAL + CM9_ID + CM9_VERSAO"} )
aAdd(aEvexTbl,{"S-2365","CRI", "2", "1", "CRI_FILIAL + CRI_ID + CRI_VERSAO"} )
aAdd(aEvexTbl,{"S-2400","CM8", "2", "1", "CM8_FILIAL + CM8_ID + CM8_VERSAO"} )
aAdd(aEvexTbl,{"S-2405","CRG", "2", "1", "CRG_FILIAL + CRG_ID + CRG_VERSAO"} ) 
			    //   {"S-2600","C9V",???} 	,;
			    //   {"S-2620","CRC",???} 	,;
			    //   {"S-2680","CRD",???} 	,;
aAdd(aEvexTbl,{"S-2800","CMD", "2", "1", "CMD_FILIAL + CMD_ID + CMD_VERSAO"} )
aAdd(aEvexTbl,{"S-2820","CMF", "2", "1", "CMF_FILIAL + CMF_ID + CMF_VERSAO"} )
aAdd(aEvexTbl,{"S-2900","CMJ", "2", "1", "CMJ_FILIAL + CMJ_ID + CMJ_VERSAO"} )   
	
nPosEve := aScan(aEvexTbl, {|x| x[1] == cTpEvento}) //Procuro a posição do evento no array para saber a tabela e índice do seek
If (nPosEve > 0) 
	cTbl		:=	aEvexTbl[nPosEve, 2] //Pego o nome da tabela
	nIndice	:=	Val(aEvexTbl[nPosEve, 3]) //Pego o número do índice
	cCampo		:=	cTbl + "_PROTUL"		//Gera o nome do campo onde está o nrRecibo (XXX_PROTUL)
	(cTbl)->( DbSetOrder( nIndice ) )
	If (cTbl)->( MsSeek( cTafKey ) ) 
		//Busca o valor do campo onde está o nrRecibo, esse valor será retornado para a chamada da função
		aRet := { {ALLTrim(&(cTbl + "->" + cCampo)), aEvexTbl[nPosEve, 2], Val(aEvexTbl[nPosEve, 4]), &(cTbl + "->(" + aEvexTbl[nPosEve, 5] + ")")}}
	Else
		aRet := { {"", aEvexTbl[nPosEve, 2], Val(aEvexTbl[nPosEve, 4]), ""}}
	EndIf
EndIf

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} T269VlAdm           

Função que Valida a regra REGRA_EXCLUSAO_EVENTO_ADMISSAO
@Param
aLogErro

@Return	


@author Leandro Prado
@since 24/04/2014
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function T269VlAdm(aLogErro, nRecno )  
//S-1200 - Remuneração do trabalhador
dbSelectArea('C91') 
dbSetOrder(4)
MsSeek(CMJ->CMJ_FILIAL+CMJ->CMJ_TRABAL)
While C91->(!Eof()) .And. CMJ->CMJ_TRABAL == C91->C91_TRABAL 
	If C91->C91_ATIVO == "1"    
    	aAdd(aLogErro,{"CMJ_TRABAL","000383","CMJ",nRecno})  //"Não é possível excluir o vínculo, pois existem um ou mais eventos para esse mesmo vínculo."
		EndIf			            
	C91->(dbSkip())
EndDo  
//S-2260 - Comunicacao de Acidente de Trabalho
dbSelectArea('CM0') 
dbSetOrder(4)
MsSeek(CMJ->CMJ_FILIAL+CMJ->CMJ_TRABAL)
While CM0->(!Eof()) .And. CMJ->CMJ_TRABAL == CM0->CM0_TRABAL 
	If CM0->CM0_ATIVO == "1"    
    	aAdd(aLogErro,{"CMJ_TRABAL","000383","CMJ",nRecno})  //"Não é possível excluir o vínculo, pois existem um ou mais eventos para esse mesmo vínculo."
	EndIf			            
	CM0->(dbSkip())
EndDo   
//S-2280 - Atestado de Saude Ocupacional
dbSelectArea('C8B') 
dbSetOrder(2)  
MsSeek(CMJ->CMJ_FILIAL+CMJ->CMJ_TRABAL)
While C8B->(!Eof()) .And. CMJ->CMJ_TRABAL == C8B->C8B_FUNC
	If C8B->C8B_ATIVO == "1"    
    	aAdd(aLogErro,{"CMJ_TRABAL","000383","CMJ",nRecno})  //"Não é possível excluir o vínculo, pois existem um ou mais eventos para esse mesmo vínculo."
	EndIf			
	C8B->(dbSkip())	
EndDo   
//S-2320 - Afastamento Temporario
dbSelectArea('CM6') 
dbSetOrder(2)  
MsSeek(CMJ->CMJ_FILIAL+CMJ->CMJ_TRABAL)
While CM6->(!Eof()) .And. CMJ->CMJ_TRABAL == CM6->CM6_FUNC
	If CM6->CM6_ATIVO == "1"    
    	aAdd(aLogErro,{"CMJ_TRABAL","000383","CMJ",nRecno})  //"Não é possível excluir o vínculo, pois existem um ou mais eventos para esse mesmo vínculo."
	EndIf			
	CM6->(dbSkip())	
EndDo  
//S-2325 - Alteracao de Motivo de Afastamento
dbSelectArea('CRE') 
dbSetOrder(2)  
MsSeek(CMJ->CMJ_FILIAL+CMJ->CMJ_TRABAL)
While CRE->(!Eof()) .And. CMJ->CMJ_TRABAL == CRE->CRE_FUNC
	If CRE->CRE_ATIVO == "1"     
    	aAdd(aLogErro,{"CMJ_TRABAL","000383","CMJ",nRecno})  //"Não é possível excluir o vínculo, pois existem um ou mais eventos para esse mesmo vínculo."
	EndIf			
	CRE->(dbSkip())	
EndDo  
//S-2330 - Retorno de Afastamento Temporario
dbSelectArea('CRF') 
dbSetOrder(2)  
MsSeek(CMJ->CMJ_FILIAL+CMJ->CMJ_TRABAL)
While CRF->(!Eof()) .And. CMJ->CMJ_TRABAL == CRF->CRF_FUNC
	If CRF->CRF_ATIVO == "1"    
    	aAdd(aLogErro,{"CMJ_TRABAL","000383","CMJ",nRecno})  //"Não é possível excluir o vínculo, pois existem um ou mais eventos para esse mesmo vínculo."
	EndIf			
	CRF->(dbSkip())	
EndDo   

//S-2340 - Estabilidade - Inicio
dbSelectArea('CM5') 
dbSetOrder(2)  
MsSeek(CMJ->CMJ_FILIAL+CMJ->CMJ_TRABAL)
While CM5->(!Eof()) .And. CMJ->CMJ_TRABAL == CM5->CM5_TRABAL
	If CM5->CM5_ATIVO == "1"    
    	aAdd(aLogErro,{"CMJ_TRABAL","000383","CMJ",nRecno})  //"Não é possível excluir o vínculo, pois existem um ou mais eventos para esse mesmo vínculo."
	EndIf
	CM5->(dbSkip())	
EndDo  

//S-2345 - Estabilidade - Termino
dbSelectArea('CRH') 
dbSetOrder(2)  
MsSeek(CMJ->CMJ_FILIAL+CMJ->CMJ_TRABAL)
While CRH->(!Eof()) .And. CMJ->CMJ_TRABAL == CRH->CRH_TRABAL
	If  CRH->CRH_ATIVO == "1"   
    	aAdd(aLogErro,{"CMJ_TRABAL","000383","CMJ",nRecno})  //"Não é possível excluir o vínculo, pois existem um ou mais eventos para esse mesmo vínculo."
	EndIf			
	CRH->(dbSkip())	
EndDo 

//S-2360 - Condicao Diferenciada de Trabalho - Inicio
dbSelectArea('CM9') 
dbSetOrder(2)  
MsSeek(CMJ->CMJ_FILIAL+CMJ->CMJ_TRABAL)
While CM9->(!Eof()) .And. CMJ->CMJ_TRABAL == CM9->CM9_FUNC
	If CM9->CM9_ATIVO == "1"   
    	aAdd(aLogErro,{"CMJ_TRABAL","000383","CMJ",nRecno})  //"Não é possível excluir o vínculo, pois existem um ou mais eventos para esse mesmo vínculo."
	EndIf			
	CM9->(dbSkip())	
EndDo

//S-2365 - Condicao Diferenciada de Trabalho - Termino       
dbSelectArea('CRI') 
dbSetOrder(2)  
MsSeek(CMJ->CMJ_FILIAL+CMJ->CMJ_TRABAL)
While CRI->(!Eof()) .And. CMJ->CMJ_TRABAL == CRI->CRI_FUNC
	If CRI->CRI_ATIVO == "1"   
    	aAdd(aLogErro,{"CMJ_TRABAL","000383","CMJ",nRecno})  //"Não é possível excluir o vínculo, pois existem um ou mais eventos para esse mesmo vínculo."
	EndIf			
	CRI->(dbSkip())	
EndDo

//S-2400 - Aviso Previo 
dbSelectArea('CM8') 
dbSetOrder(3)  
If MsSeek(CMJ->CMJ_FILIAL+CMJ->CMJ_TRABAL) 
	aAdd(aLogErro,{"CMJ_TRABAL","000383","CMJ",nRecno})  //"Não é possível excluir o vínculo, pois existem um ou mais eventos para esse mesmo vínculo."
EndIf

//S-2405 - Cancelamento Aviso Previo
dbSelectArea('CRG') 
dbSetOrder(2)  
MsSeek(CMJ->CMJ_FILIAL+CMJ->CMJ_TRABAL)
While CRG->(!Eof()) .And. CMJ->CMJ_TRABAL == CRG->CRG_TRABAL
	If CRG->CRG_ATIVO == "1"  
    	aAdd(aLogErro,{"CMJ_TRABAL","000383","CMJ",nRecno})  //"Não é possível excluir o vínculo, pois existem um ou mais eventos para esse mesmo vínculo."
	EndIf			
	CRG->(dbSkip())	
EndDo

Return 
