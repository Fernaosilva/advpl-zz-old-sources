#INCLUDE "CRMA020.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA020

Chamada para rotina de transferencia de contas em MVC - Model View Controller,
verifica tambem se o vendedor que esta acessando essa rotina tem autorizacao.

@sample	CRMA020()

@param		Nenhum

@return		Nenhum

@author		Anderson Silva
@since		19/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Function CRMA020()

Local aArea	 := GetArea()
Local aAreaSA3 := SA3->(GetArea())
Local cCodUser := RetCodUsr()
Local cIdEstN	 := ""
Local nNvEstN  := 0

DbSelectArea("SA3")
DbSetOrder(7)//A3_FILIAL+A3_CODUSR

#IFDEFTOP
	If DbSeek(xFilial("SA3")+cCodUser)
		If SA3->A3_MODTRF $ "1|2" 
			If nModulo == 73
				DbSelectArea("AO3")
				DbSetOrder(1)		// AO3_FILIAL+AO3_CODUSR
				If AO3->(DbSeek(xFilial("AO3")+cCodUser))
					cIdEstN := AO3->AO3_IDESTN
					nNvEstN := AO3->AO3_NVESTN
				EndIf 	
			Else
				cIdEstN := SA3->A3_NVLSTR
				nNvEstN := SA3->A3_NIVEL		
			EndIf
			MsgRun(STR0001,STR0002,{|| ExcTrfCtas(SA3->A3_COD,nNvEstN,cIdEstN) })//"Aguarde localizado as contas..."//"Aguarde"
		Else
			MsgAlert(STR0003,STR0004)//"Este vendedor não tem permissão para acessar a rotina de transferência de conta!"//"Atenção"
		EndIf
	Else
		Aviso(STR0005,STR0006,{STR0007},2)//"Atenção"//"Este usuário não esta associado a nenhum vendedor!"//"OK"
	EndIf
#ELSE
	MsgAlert(STR0008,STR0009)//"Esta rotina está preparada para ser processada somente em ambientes TOPCONNECT/DBACCESS"//"Atenção"
#ENDIF

RestArea(aAreaSA3)
RestArea(aArea)

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} ExcTrfCtas

Executa a rotina de transferencia de contas em MVC - Model View Controller.

@sample		CRMA20Exec()

@param 	ExpC1 Codigo do vendedor logado no CRM.
			ExpN2 Nivel que vendedor que esta na estrutura de negocio.
			ExpC3 Codigo inteligente da estrutura de negocio.            

@return		Nenhum

@author		Anderson Silva
@since		19/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Static Function ExcTrfCtas(cCodVend,nNivelEstr,cCodInt)

Local aArea			:= GetArea()
Local aAreaSA3		:= SA3->(GetArea())
Local aSize	 		:= FWGetDialogSize( oMainWnd )
Local oMdlCRM20		:= Nil
Local oView	 		:= Nil
Local oFWMVCWin		:= Nil
Local aTimeVends		:= {}
Local aButtons 		:= {}

oMdlCRM20 := FWLoadModel("CRMA020")

//Verifica se há vendedores subordinados do vendedor logado no CRM. 
If nNivelEstr > 0 .AND. !Empty(cCodInt)
	aTimeVends := Ft520Sub(cCodInt)
EndIf

//Adiciona o vendedor logado no CRM
aAdd(aTimeVends,cCodVend)         
aSort(aTimeVends) 

oMdlCRM20:GetModel("SA3DETAIL"):bLoad := {|oMdlSA3| LoadTimeVend(oMdlSA3,aTimeVends)} 
oMdlCRM20:SetOperation(4)
oMdlCRM20:Activate()

oView := FWLoadView("CRMA020")
oView:SetModel(oMdlCRM20)
oView:SetOperation(4)

//Adiciona o botao de transferir;
aButtons  := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},;
				{.T.,STR0010},{.T.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},;
				{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}}

oFWMVCWin := FWMVCWindow():New()
oFWMVCWin:SetUseControlBar(.T.)
oFWMVCWin:SetView(oView)
oFWMVCWin:SetCentered(.T.)
oFWMVCWin:SetPos(aSize[1],aSize[2])
oFWMVCWin:SetSize(aSize[3],aSize[4])
oFWMVCWin:SetTitle(STR0010)//"Transferir"
oFWMVCWin:oView:BCloseOnOk := {|oView| VldFormTrf(oView:GetModel()) }  
oFWMVCWin:Activate(,,aButtons)

RestArea(aAreaSA3)
RestArea(aArea)

Return Nil   

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Modelo de dados da Transferencia de Contas.

@sample		ModelDef()

@param		Nenhum

@return		ExpO - Objeto MPFormModel

@author		Anderson Silva
@since		19/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel 	 	:= Nil
Local cCampo		:= ""
Local cCpoSA3	 	:= "A3_FILIAL|A3_COD|A3_NOME|A3_EMAIL|A3_DDDTEL|A3_TEL|A3_GRPREP|A3_DSCGRP|A3_UNIDAD|A3_DSCUNID|"
Local cCpoACH	 	:= "ACH_FILIAL|ACH_CODIGO|ACH_LOJA|ACH_RAZAO|ACH_NFANT|ACH_TIPO|ACH_PESSOA|ACH_CGC|ACH_VEND|ACH_EST|ACH_CIDADE|ACH_DDD|ACH_TEL|ACH_EMAIL|ACH_STATUS|ACH_DTCAD|ACH_HRCAD|ACH_DTCONV|ACH_HRCONV|ACH_CODPRO|ACH_LOJPRO|"
Local cCpoSUS	 	:= "US_FILIAL|US_COD|US_LOJA|US_NOME|US_NREDUZ|US_TIPO|US_TPESSOA||US_CGC|US_VEND|US_EST|US_MUN|US_DDD|US_TEL|US_EMAIL|US_STATUS|US_DTCAD|US_HRCAD|US_DTCONV|US_HRCONV|US_CODCLI|US_LOJACLI| "
Local cCpoSA1	 	:= "A1_FILIAL|A1_COD|A1_LOJA|A1_NOME|A1_NREDUZ|A1_TIPO|A1_PESSOA|A1_CGC|A1_VEND|A1_EST|A1_MUN|A1_DDD|A1_TEL|A1_EMAIL|A1_DTCAD|A1_HRCAD|"
Local bAvCpoSA3  	:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoSA3 }
Local bAvCpoACH		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoACH }
Local bAvCpoSUS		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoSUS }
Local bAvCpoSA1		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoSA1 }
Local oStructFke	:= FWFormModelStruct():New()
Local oStructSA3	:= FWFormStruct(1,"SA3",bAvCpoSA3,/*lViewUsado*/)
Local oStructACH	:= FWFormStruct(1,"ACH",bAvCpoACH,/*lViewUsado*/)
Local oStructSUS	:= FWFormStruct(1,"SUS",bAvCpoSUS,/*lViewUsado*/)
Local oStructSA1	:= FWFormStruct(1,"SA1",bAvCpoSA1,/*lViewUsado*/)
Local bCarga 		:= {|| {xFilial("SA3")} }
Local aButtons 		:= {}

Local cSzACHCod		:= Space( TAMSX3("ACH_CODPRO")[1] ) //Tamanho do código de Suspect  - usado em Query Oracle
Local cSzACHLoj		:= Space( TAMSX3("ACH_LOJPRO")[1] ) //Tamanho da Loja   de Suspect  - usado em Query Oracle
Local cSzSUSCod		:= Space( TAMSX3("US_CODCLI")[1]  ) //Tamanho do código de Prospect - usado em Query Oracle
Local cSzSUSLoj		:= Space( TAMSX3("US_LOJACLI")[1] ) //Tamanho do Loja   de Prospect - usado em Query Oracle

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retira a obrigatoriedade dos campos. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructACH:SetProperty("*",MODEL_FIELD_OBRIGAT,.F.)
oStructSUS:SetProperty("*",MODEL_FIELD_OBRIGAT,.F.)
oStructSA1:SetProperty("*",MODEL_FIELD_OBRIGAT,.F.)

//----------Estrutura do campo tipo Model----------------------------

// [01] C Titulo do campo
// [02] C ToolTip do campo
// [03] C identificador (ID) do Field
// [04] C Tipo do campo
// [05] N Tamanho do campo
// [06] N Decimal do campo
// [07] B Code-block de validação do campo
// [08] B Code-block de validação When do campo
// [09] A Lista de valores permitido do campo
// [10] L Indica se o campo tem preenchimento obrigatório
// [11] B Code-block de inicializacao do campo
// [12] L Indica se trata de um campo chave
// [13] L Indica se o campo pode receber valor em uma operação de update.
// [14] L Indica se o campo é virtual

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo filial da tabela fake. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructFke:AddField(STR0011,STR0012,"ZFK_FILIAL","C",FwSizeFilial(),0)//"Filial"//"Filial do Sistema"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo de marca da tabela ACH-Suspects. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructACH:AddField("","","ACH_MARK","L",1,0,FwBuildFeature(STRUCT_FEATURE_VALID,"CRMA20MrkCta('ACHDETAIL')"),Nil,Nil,Nil,Nil,Nil,Nil,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo que diz se a conta esta habilitada para transferencia  dos suspects         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructACH:AddField(AllTrim(STR0013),STR0014,"ACH_DISPON","C",1,0,Nil,Nil,{STR0015,STR0016} ,Nil,{|| VerfDispConta("ACH")},Nil,Nil,Nil)//"Disponivel"//"Disponivel p/ Tranferência"//"1=Sim"//"2=Não"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo de marca da tabela SUS-Prospects. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructSUS:AddField("","","US_MARK","L",1,0,FwBuildFeature(STRUCT_FEATURE_VALID,"CRMA20MrkCta('SUSDETAIL')"),Nil,Nil,Nil,Nil,Nil,Nil,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo que controla o numero de oportunidade de vendas em aberto para os suspects. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructSUS:AddField(STR0017,STR0018,"US_NROPAB","N",2,0,Nil,Nil,Nil,Nil,FwBuildFeature(STRUCT_FEATURE_INIPAD,"CRMA20COpt('SUS')"),Nil,Nil,.T.)//"Oport. Aberta"//"Número de oportunidades em aberto."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo que diz se a conta esta habilitada para transferencia  dos Prospects        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructSUS:AddField(AllTrim(STR0019),STR0020,"US_DISPON","C",1,0,Nil,Nil,{STR0021,STR0022} ,Nil,{|| VerfDispConta("SU5") },Nil,Nil,Nil )//"Disponivel"//"Disponivel p/ Tranferência"//"1=Sim"//"2=Não"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo de marca da tabela SA1-Clientes. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructSA1:AddField("","","A1_MARK","L",1,0,FwBuildFeature(STRUCT_FEATURE_VALID,"CRMA20MrkCta('SA1DETAIL')"),Nil,Nil,Nil,Nil,Nil,Nil,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo que controla o numero de oportunidade de vendas em aberto para os clientes. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructSA1:AddField(STR0023,STR0024,"A1_NROPAB","N",2,0,Nil,Nil,Nil,Nil,FwBuildFeature(STRUCT_FEATURE_INIPAD,"CRMA20COpt('SA1')"),Nil,Nil,.T.)//"Oport. Aberta"//"Número de oportunidades em aberto."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo que diz se a conta esta habilitada para transferencia   dos clientes        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructSA1:AddField(AllTrim(STR0025),STR0026,"A1_DISPON","C",1,0,Nil,Nil,{STR0027,STR0028} ,Nil,{|| VerfDispConta("SA1") },Nil,Nil,Nil )//"Disponivel"//"Disponivel p/ Tranferência"//"1=Sim"//"2=Não"

//-------------------------------------------------------------------------------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Instancia o modelo de dados. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel := MPFormModel():New("CRMA020",/*bPreValidacao*/,/*bPosValidacao*/,/*bCommit*/,/*bCancel*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona os campos no modelo de dados Model / ModelGrid. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:AddFields("SA3MASTER", /*cOwner*/,oStructFke,/*bPreValidacao*/,/*bPosValidacao*/,bCarga)
oModel:AddGrid("SA3DETAIL","SA3MASTER",oStructSA3,/*bLinePre*/,/*bLinePost*/,/*bPreVal*/,/*bPosVal*/)
oModel:AddGrid("ACHDETAIL","SA3DETAIL",oStructACH,/*bLinePre*/,/*bLinePost*/,/*bPreVal*/,/*bPosVal*/)
oModel:AddGrid("SUSDETAIL","SA3DETAIL",oStructSUS,/*bLinePre*/,/*bLinePost*/,/*bPreVal*/,/*bPosVal*/)
oModel:AddGrid("SA1DETAIL","SA3DETAIL",oStructSA1,/*bLinePre*/,/*bLinePost*/,/*bPreVal*/,/*bPosVal*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos calculados total de contas. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:AddCalc("CALC_TOTAL_CONTAS","SA3DETAIL","ACHDETAIL","ACH_CODIGO","ACH__TOTACH","COUNT",/*bCond*/,/*bInitValue*/,STR0029,/*bFormula*/)//"Suspects"
oModel:AddCalc("CALC_TOTAL_CONTAS","SA3DETAIL","SUSDETAIL","US_COD","US__TOTSUS","COUNT",/*bCond*/,/*bInitValue*/,STR0030,/*bFormula*/)//"Prospects"
oModel:AddCalc("CALC_TOTAL_CONTAS","SA3DETAIL","SA1DETAIL","A1_COD","A1__TOTSA1","COUNT",/*bCond*/,/*bInitValue*/,STR0031,/*bFormula*/)//"Clientes"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos calculados total de oportunidades. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:AddCalc("CALC_TOTAL_OPORT","SA3DETAIL","SUSDETAIL","US_NROPAB","US__TOTOPORT","SUM",/*bCond*/,/*bInitValue*/,STR0032,/*bFormula*/)//"Prospects"
oModel:AddCalc("CALC_TOTAL_OPORT","SA3DETAIL","SA1DETAIL","A1_NROPAB","A1__TOTOPORT","SUM",/*bCond*/,/*bInitValue*/,STR0033,/*bFormula*/)//"Clientes"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do relacionamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:SetRelation("SA3DETAIL",{{"A3_FILIAL","xFilial('SA3')"}},SA3->( IndexKey(1)))
oModel:SetRelation("ACHDETAIL",{{"ACH_FILIAL","xFilial('ACH')"},{"ACH_VEND"	,"A3_COD"}}	,ACH->( IndexKey(5)))
oModel:SetRelation("SUSDETAIL",{{"US_FILIAL" ,"xFilial('SUS')"},{"US_VEND"	,"A3_COD"}}	,SUS->( IndexKey(6)))
oModel:SetRelation("SA1DETAIL",{{"A1_FILIAL" ,"xFilial('SA1')"},{"A1_VEND"	,"A3_COD"}}	,SA1->( IndexKey(10)))

oModel:GetModel( 'ACHDETAIL' ):SetLoadFilter( { {"ACH_CODPRO","'"+cSzACHCod+"'", MVC_LOADFILTER_EQUAL},{"ACH_LOJPRO","'"+cSzACHLoj+"'", MVC_LOADFILTER_EQUAL }})
oModel:GetModel( 'SUSDETAIL' ):SetLoadFilter( { {"US_CODCLI" ,"'"+cSzSUSCod+"'", MVC_LOADFILTER_EQUAL},{"US_LOJACLI" ,"'"+cSzSUSLoj+"'", MVC_LOADFILTER_EQUAL}}) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura as propriedades do modelo de dados. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:GetModel("SA3MASTER"):SetOnlyView(.T.)
oModel:GetModel("SA3MASTER"):SetOnlyQuery(.T.)

oModel:GetModel("SA3DETAIL"):SetOnlyQuery(.T.)
oModel:GetModel("SA3DETAIL"):SetOptional(.T.)
oModel:GetModel("SA3DETAIL"):SetNoInsertLine(.T.)
oModel:GetModel("SA3DETAIL"):SetNoDeleteLine(.T.)

oModel:GetModel("ACHDETAIL"):SetOnlyQuery(.T.)
oModel:GetModel("ACHDETAIL"):SetOptional(.T.)
oModel:GetModel("ACHDETAIL"):SetNoInsertLine(.T.)
oModel:GetModel("ACHDETAIL"):SetNoDeleteLine(.T.)

oModel:GetModel("SUSDETAIL"):SetOnlyQuery(.T.)
oModel:GetModel("SUSDETAIL"):SetOptional(.T.)
oModel:GetModel("SUSDETAIL"):SetNoInsertLine(.T.)
oModel:GetModel("SUSDETAIL"):SetNoDeleteLine(.T.)

oModel:GetModel("SA1DETAIL"):SetOnlyQuery(.T.)
oModel:GetModel("SA1DETAIL"):SetOptional(.T.)
oModel:GetModel("SA1DETAIL"):SetNoInsertLine(.T.)
oModel:GetModel("SA1DETAIL"):SetNoDeleteLine(.T.)

oModel:GetModel("SA3MASTER"):SetDescription("Struct Fake")
oModel:SetDescription(STR0034)//"Transferência de Contas"
oModel:SetPrimaryKey({})
  
Return( oModel )

//------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Interface da Transferencia de Contas.

@sample		ViewDef()

@param	    Nenhum

@return		ExpO - Objeto FWFormView

@author		Anderson Silva
@since		19/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Static Function ViewDef()

Local oView			:= Nil
Local oModel		:= FWLoadModel("CRMA020")
Local cCampo		:= ""
Local cCpoSA3	 	:= "A3_FILIAL|A3_COD|A3_NOME|A3_EMAIL|A3_DDDTEL|A3_TEL|A3_GRPREP|A3_DSCGRP|A3_UNIDAD|A3_DSCUNID|"
Local cCpoACH	 	:= "ACH_FILIAL|ACH_CODIGO|ACH_LOJA|ACH_RAZAO|ACH_NFANT|ACH_TIPO|ACH_PESSOA|ACH_CGC|ACH_EST|ACH_CIDADE|ACH_DDD|ACH_TEL|ACH_EMAIL|ACH_STATUS|ACH_DTCAD|ACH_HRCAD|"
Local cCpoSUS	 	:= "US_FILIAL|US_COD|US_LOJA|US_NOME|US_NREDUZ|US_TIPO|US_TPESSOA||US_CGC|US_EST|US_MUN|US_DDD|US_TEL|US_EMAIL|US_STATUS|US_DTCAD|US_HRCAD|"
Local cCpoSA1	 	:= "A1_FILIAL|A1_COD|A1_LOJA|A1_NOME|A1_NREDUZ|A1_TIPO|A1_PESSOA|A1_CGC|A1_EST|A1_MUN|A1_DDD|A1_TEL|A1_EMAIL|A1_DTCAD|A1_HRCAD|"
Local bAvCpoSA3  	:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoSA3 }
Local bAvCpoACH		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoACH }
Local bAvCpoSUS		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoSUS }
Local bAvCpoSA1		:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoSA1 }
Local oStructSA3	:= FWFormStruct(2,"SA3",bAvCpoSA3,/*lViewUsado*/)
Local oStructACH	:= FWFormStruct(2,"ACH",bAvCpoACH,/*lViewUsado*/)
Local oStructSUS	:= FWFormStruct(2,"SUS",bAvCpoSUS,/*lViewUsado*/)
Local oStructSA1	:= FWFormStruct(2,"SA1",bAvCpoSA1,/*lViewUsado*/)
Local oCalcTCtas	:= Nil
Local oCalcTOpor	:= Nil

//----------Estrutura do campo tipo View----------------------------

// [01] C Nome do Campo
// [02] C Ordem
// [03] C Titulo do campo
// [04] C Descrição do campo
// [05] A Array com Help
// [06] C Tipo do campo
// [07] C Picture
// [08] B Bloco de Picture Var
// [09] C Consulta F3
// [10] L Indica se o campo é evitável
// [11] C Pasta do campo
// [12] C Agrupamento do campo
// [13] A Lista de valores permitido do campo (Combo)
// [14] N Tamanho Maximo da maior opção do combo
// [15] C Inicializador de Browse
// [16] L Indica se o campo é virtual
// [17] C Picture Variável

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo de marca da tabela ACH-Suspects. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructACH:AddField("ACH_MARK","01","","",{},"L","@BMP",Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra se as contas Estao disponiveis para Tranferencia ACH-Suspects   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructACH:AddField("ACH_DISPON","02",STR0035,STR0036,{},"C",Nil,Nil,Nil,Nil,Nil,Nil,{STR0037,STR0038},Nil,Nil,.T.)//"Disponivel"//"Disponivel p/ Tranferência"//"1=Sim"//"2=Não"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo de marca da tabela SUS-Prospects. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructSUS:AddField("US_MARK","01","","",{},"L","@BMP",Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra se as contas Estao disponiveis para Tranferencia SU5-Pospects   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructSUS:AddField("US_DISPON","02",STR0039,STR0040,{},"C",Nil,Nil,Nil,Nil,Nil,Nil,{STR0041,STR0042},Nil,Nil,.T.)//"Disponivel"//"Disponivel p/ Tranferência"//"1=Sim"//"2=Não"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo que controla o numero de oportunidade de vendas em aberto para os suspects. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructSUS:AddField("US_NROPAB","ZZ",STR0043,STR0044,{STR0045},"N","99",Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)//"Oport. Aberta"//"Nr. de Oport. Aberta"//"Número de oportunidades em aberto."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo de marca da tabela SA1-Clientes. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructSA1:AddField("A1_MARK","01","","",{},"L","@BMP",Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra se as contas Estao disponiveis para Tranferencia SA1-Clientes.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructSA1:AddField("A1_DISPON","02",STR0046,STR0047,{},"C",Nil,Nil,Nil,Nil,Nil,Nil,{STR0048,STR0049},Nil,Nil,.T.)//"Disponivel"//"Disponivel p/ Tranferência"//"1=Sim"//"2=Não"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo que controla o numero de oportunidade de vendas em aberto para os clientes. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructSA1:AddField("A1_NROPAB","ZZ",STR0050,STR0051,{STR0052},"N","99",Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)//"Oport. Aberta"//"Nr. de Oport. Aberta"//"Número de oportunidades em aberto."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta propriedade PictureVar nos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructACH:SetProperty("ACH_CGC",MVC_VIEW_PVAR,FwBuildFeature(STRUCT_FEATURE_PICTVAR,"CRMA20PcPJ('ACH_PESSOA')"))
oStructSUS:SetProperty("US_CGC" ,MVC_VIEW_PVAR,FwBuildFeature(STRUCT_FEATURE_PICTVAR,"CRMA20PcPJ('US_TPESSOA')"))
oStructSA1:SetProperty("A1_CGC" ,MVC_VIEW_PVAR,FwBuildFeature(STRUCT_FEATURE_PICTVAR,"CRMA20PcPJ('A1_PESSOA')"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta propriedade para nao editar os campos das estrutura.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructSA3:SetProperty("*",MVC_VIEW_CANCHANGE,.F.)
oStructACH:SetProperty("*",MVC_VIEW_CANCHANGE,.F.)
oStructSUS:SetProperty("*",MVC_VIEW_CANCHANGE,.F.)
oStructSA1:SetProperty("*",MVC_VIEW_CANCHANGE,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta propriedade para editar os campos de marca.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructACH:SetProperty("ACH_MARK",MVC_VIEW_CANCHANGE,.T.)
oStructSUS:SetProperty("US_MARK" ,MVC_VIEW_CANCHANGE,.T.)
oStructSA1:SetProperty("A1_MARK" ,MVC_VIEW_CANCHANGE,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Instancia a interface Transferência de Contas. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView := FWFormView():New()
oView:SetContinuousForm()
oView:SetModel(oModel)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona os campos no ModelGrid (Vendedores).³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:AddGrid("VIEW_SA3",oStructSA3,"SA3DETAIL")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona os campos no ModelGrid (Contas). ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:AddGrid("VIEW_ACH",oStructACH,"ACHDETAIL")
oView:AddGrid("VIEW_SUS",oStructSUS,"SUSDETAIL")
oView:AddGrid("VIEW_SA1",oStructSA1,"SA1DETAIL")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona os campos calculados. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oCalcTCtas := FWCalcStruct(oModel:GetModel("CALC_TOTAL_CONTAS"))
oView:AddField("VIEW_TOTAL_CONTAS",oCalcTCtas,"CALC_TOTAL_CONTAS")

oCalcTOpor := FWCalcStruct(oModel:GetModel("CALC_TOTAL_OPORT"))
oView:AddField("VIEW_TOTAL_OPORT_ABR",oCalcTOpor,"CALC_TOTAL_OPORT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grid Vendedores. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:CreateHorizontalBox("VENDEDORES",45)
oView:EnableTitleView("VIEW_SA3",STR0053)//"Equipe de Vendas"
oView:SetOwnerView("VIEW_SA3","VENDEDORES")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grid com as Contas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:CreateHorizontalBox("CONTAS",45)
oView:CreateFolder("FOLDER_CONTAS","CONTAS")
oView:AddSheet("FOLDER_CONTAS","FOLHA_ACH",STR0054)//"Suspects"
oView:AddSheet("FOLDER_CONTAS","FOLHA_SUS",STR0055)//"Prospects"
oView:AddSheet("FOLDER_CONTAS","FOLHA_SA1",STR0056)//"Clientes"
oView:CreateHorizontalBox("CONTA_ACH",100,,,"FOLDER_CONTAS","FOLHA_ACH")
oView:CreateHorizontalBox("CONTA_SUS",100,,,"FOLDER_CONTAS","FOLHA_SUS")
oView:CreateHorizontalBox("CONTA_SA1",100,,,"FOLDER_CONTAS","FOLHA_SA1")
oView:SetOwnerView("VIEW_ACH","CONTA_ACH")
oView:SetOwnerView("VIEW_SUS","CONTA_SUS")
oView:SetOwnerView("VIEW_SA1","CONTA_SA1")

oView:CreateHorizontalBox("TOTAL",10)
oView:CreateVerticalBox("TOTAL_CONTAS",50,"TOTAL")
oView:EnableTitleView("VIEW_TOTAL_CONTAS",STR0057)//"Total de Contas"
oView:SetOwnerView("VIEW_TOTAL_CONTAS","TOTAL_CONTAS")

oView:CreateVerticalBox("TOTAL_OPORT",50,"TOTAL")
oView:EnableTitleView("VIEW_TOTAL_OPORT_ABR",STR0058)//"Total de Oportunidades em Aberto"
oView:SetOwnerView("VIEW_TOTAL_OPORT_ABR","TOTAL_OPORT")

Return( oView )

//------------------------------------------------------------------------------
/*/{Protheus.doc} VldFormTrf

Valida o formulario de transferencia de contas.

@sample		VldFormTrf(oMdlCRM020)

@param		ExpO - Modelo de dados(CRMA020)

@return		ExpL - Verdadeiro / Falso

@author		Anderson Silva
@since		19/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Static Function VldFormTrf(oMdlCRM020)

Local oMdlSA3 	 	:= oMdlCRM020:GetModel("SA3DETAIL")
Local oMdlACH 	 	:= oMdlCRM020:GetModel("ACHDETAIL")
Local oMdlSUS 	 	:= oMdlCRM020:GetModel("SUSDETAIL")
Local oMdlSA1 	 	:= oMdlCRM020:GetModel("SA1DETAIL")
Local aEntidades 	:= {}
Local nX			:= 0
Local nY			:= 0
Local lRetorno 		:= .F.
Local lAutomato  := IsBlind()

aAdd(aEntidades,{oMdlACH,"ACH_MARK"})
aAdd(aEntidades,{oMdlSUS,"US_MARK"})
aAdd(aEntidades,{oMdlSA1,"A1_MARK"})

For nX := 1 To Len(aEntidades)
	For nY := 1 To aEntidades[nX][1]:Length()
		aEntidades[nX][1]:GoLine(nY)
		If aEntidades[nX][1]:GetValue(aEntidades[nX][2])
			lRetorno := .T.
			Exit
		EndIf
	Next nY
	If lRetorno
		Exit
	EndIf
Next nX

If lRetorno
	If !lAutomato
		lRetorno := MsgYesNo(STR0059+AllTrim(oMdlSA3:GetValue("A3_NOME"))+"?",STR0060)//"Deseja transferir as contas do vendedor "//"Transferência de Contas"
	EndIf
	If lRetorno
		lRetorno := TranfContas(oMdlSA3,oMdlACH,oMdlSUS,oMdlSA1)
	EndIf
EndIf

Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} TranfContas

Transfere as contas do vendedor proprietario para outro vendedor.

@sample	TranfContas(oMdlSA3,oMdlACH,oMdlSUS,oMdlSA1)

@param		ExpO1 - Modelo de dados Vendedores(SA3DETAIL).
			ExpO2 - Modelo de dados Suspects(ACHDETAIL).
			ExpO3 - Modelo de dados Prospects(SUSDETAIL).
			ExpO4 - Modelo de dados Clientes(SA1DETAIL).

@return		ExpL - Verdadeiro / Falso

@author		Anderson Silva
@since		19/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Static Function TranfContas(oMdlSA3,oMdlACH,oMdlSUS,oMdlSA1)

Local aSize	 		:= FWGetDialogSize( oMainWnd )
Local oMdlCRM20A		:= Nil
Local oView	   		:= Nil
Local oMdlZYX			:= Nil
Local oMdlZYZ			:= Nil
Local oStructZYX   	:= Nil
Local oStructZYZ		:= Nil
Local aCamposZYX		:= {}
Local aCamposZYZ    	:= {}
Local aLoadZYX		:= {}
Local aLoadZYZ		:= {}
Local nX				:= 0
Local nLinha			:= 0
Local cNomeEnt		:= ""
Local lRetorno 		:= .T.
Local lAutomato  		:= IsBlind() //Valida execução do robô de testes.
Local aRetAuto		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o load do model para transferencia de contas entres os vendedores. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMdlCRM20A 	:= FWLoadModel("CRMA020A")

oMdlZYX	:= oMdlCRM20A:GetModel("TRFMASTER")
oMdlZYZ 	:= oMdlCRM20A:GetModel("CONTASDET")

oStructZYX	:= oMdlZYX:GetStruct()
aCamposZYX := aClone(oStructZYX:GetFields())

oStructZYZ	:= oMdlZYZ:GetStruct()
aCamposZYZ := aClone(oStructZYZ:GetFields())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o load da estrutura Dados de Transferencia(TRFMASTER). ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aLoadZYX := Array(Len(aCamposZYX))
aLoadZYX[1] := oMdlSA3:GetValue("A3_COD")        	// Codigo
aLoadZYX[2] := oMdlSA3:GetValue("A3_NOME")			// Nome do vendedor
aLoadZYX[3] := oMdlSA3:GetValue("A3_EMAIL")			// E-mail
aLoadZYX[4] := oMdlSA3:GetValue("A3_DDDTEL")		// DDD
aLoadZYX[5] := oMdlSA3:GetValue("A3_TEL")			// Telefone
aLoadZYX[6] := oMdlSA3:GetValue("A3_UNIDAD")		// Codigo da Unidade
aLoadZYX[7] := oMdlSA3:GetValue("A3_DSCUNID")     	// Nome da Unidade

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o load da estrutura Contas(CONTASDET) - Suspects.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNomeEnt := AllTrim(Posicione("SX2",1,"ACH","X2NOME()"))
For nX := 1 To oMdlACH:Length()
	oMdlACH:GoLine(nX)
	If oMdlACH:GetValue("ACH_MARK")
		nLinha++
		aAdd(aLoadZYZ,{nLinha,Array(Len(aCamposZYZ))})
		aLoadZYZ[nLinha][2][1] := "ACH"							// Entidade
		aLoadZYZ[nLinha][2][2] := cNomeEnt							// Nome da Entidade
		aLoadZYZ[nLinha][2][3] := oMdlACH:GetValue("ACH_CODIGO")	// Codigo
		aLoadZYZ[nLinha][2][4] := oMdlACH:GetValue("ACH_LOJA")		// Loja
		aLoadZYZ[nLinha][2][5] := oMdlACH:GetValue("ACH_RAZAO")	// Razao
		aLoadZYZ[nLinha][2][6] := oMdlACH:GetValue("ACH_NFANT")	// Nome Reduzido
		aLoadZYZ[nLinha][2][7]	:= oMdlACH:GetValue("ACH_PESSOA") 	// Pessoa Fisica ou Juridica
		aLoadZYZ[nLinha][2][8]	:= oMdlACH:GetValue("ACH_CGC")		// CNPJ / CPF
		aLoadZYZ[nLinha][2][9]	:= oMdlACH:GetValue("ACH_DDD")		// DDD
		aLoadZYZ[nLinha][2][10]	:= oMdlACH:GetValue("ACH_TEL")		// Telefone
		aLoadZYZ[nLinha][2][11]	:= oMdlACH:GetValue("ACH_EMAIL")	// E-mail
		aLoadZYZ[nLinha][2][12]	:= oMdlACH:GetValue("ACH_EST")		// Estado
		aLoadZYZ[nLinha][2][13]	:= oMdlACH:GetValue("ACH_CIDADE")	// Municipio
		aLoadZYZ[nLinha][2][14]	:= 0								// Nr. Oportunidade de Vendas em Aberto
		aLoadZYZ[nLinha][2][15]	:= "3"								// Acao da oportunidade
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o load da estrutura Contas(CONTASDET) - Prospects. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNomeEnt := AllTrim(Posicione("SX2",1,"SUS","X2NOME()"))
For nX := 1 To oMdlSUS:Length()
	oMdlSUS:GoLine(nX)
	If oMdlSUS:GetValue("US_MARK")
		nLinha++
		aAdd(aLoadZYZ,{nLinha,Array(Len(aCamposZYZ))})
		aLoadZYZ[nLinha][2][1]	:= "SUS"							// Entidade
		aLoadZYZ[nLinha][2][2]	:= cNomeEnt							// Nome da Entidade
		aLoadZYZ[nLinha][2][3]	:= oMdlSUS:GetValue("US_COD")		// Codigo
		aLoadZYZ[nLinha][2][4]	:= oMdlSUS:GetValue("US_LOJA")		// Loja
		aLoadZYZ[nLinha][2][5]	:= oMdlSUS:GetValue("US_NOME")		// Razao
		aLoadZYZ[nLinha][2][6]	:= oMdlSUS:GetValue("US_NREDUZ")	// Nome Reduzido
		aLoadZYZ[nLinha][2][7]	:= oMdlSUS:GetValue("US_TPESSOA") 	// Pessoa Fisica ou Juridica
		aLoadZYZ[nLinha][2][8]	:= oMdlSUS:GetValue("US_CGC")		// CNPJ / CPF
		aLoadZYZ[nLinha][2][9]	:= oMdlSUS:GetValue("US_DDD")		// DDD
		aLoadZYZ[nLinha][2][10]	:= oMdlSUS:GetValue("US_TEL")		// Telefone
		aLoadZYZ[nLinha][2][11]	:= oMdlSUS:GetValue("US_EMAIL")		// E-mail
		aLoadZYZ[nLinha][2][12]	:= oMdlSUS:GetValue("US_EST")		// Estado
		aLoadZYZ[nLinha][2][13]	:= oMdlSUS:GetValue("US_MUN")		// Municipio
		aLoadZYZ[nLinha][2][14]	:= oMdlSUS:GetValue("US_NROPAB")	// Nr. Oportunidade de Vendas em Aberto
		If oMdlSUS:GetValue("US_NROPAB") > 0
			aLoadZYZ[nLinha][2][15]	:= "2"								// Acao da oportunidade
		Else
			aLoadZYZ[nLinha][2][15]	:= "3"
		EndIf
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o load da estrutura Contas(CONTASDET) - Prospects. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNomeEnt := AllTrim(Posicione("SX2",1,"SA1","X2NOME()"))
For nX := 1 To oMdlSA1:Length()
	oMdlSA1:GoLine(nX)
	If oMdlSA1:GetValue("A1_MARK")
		nLinha++
		aAdd(aLoadZYZ,{nLinha,Array(Len(aCamposZYZ))})
		aLoadZYZ[nLinha][2][1]	:= "SA1"							// Entidade
		aLoadZYZ[nLinha][2][2]	:= cNomeEnt							// Nome da Entidade
		aLoadZYZ[nLinha][2][3]	:= oMdlSA1:GetValue("A1_COD")		// Codigo
		aLoadZYZ[nLinha][2][4]	:= oMdlSA1:GetValue("A1_LOJA")		// Loja
		aLoadZYZ[nLinha][2][5]	:= oMdlSA1:GetValue("A1_NOME")		// Razao
		aLoadZYZ[nLinha][2][6]	:= oMdlSA1:GetValue("A1_NREDUZ")	// Nome Reduzido
		aLoadZYZ[nLinha][2][7]	:= oMdlSA1:GetValue("A1_PESSOA") 	// Pessoa Fisica ou Juridica
		aLoadZYZ[nLinha][2][8]	:= oMdlSA1:GetValue("A1_CGC")		// CNPJ / CPF
		aLoadZYZ[nLinha][2][9]	:= oMdlSA1:GetValue("A1_DDD")		// DDD
		aLoadZYZ[nLinha][2][10]	:= oMdlSA1:GetValue("A1_TEL")		// Telefone
		aLoadZYZ[nLinha][2][11]	:= oMdlSA1:GetValue("A1_EMAIL")		// E-mail
		aLoadZYZ[nLinha][2][12]	:= oMdlSA1:GetValue("A1_EST")		// Estado
		aLoadZYZ[nLinha][2][13]	:= oMdlSA1:GetValue("A1_MUN")		// Municipio
		aLoadZYZ[nLinha][2][14]	:= oMdlSA1:GetValue("A1_NROPAB")	// Nr. Oportunidade de Vendas em Aberto
		If oMdlSA1:GetValue("A1_NROPAB") > 0
			aLoadZYZ[nLinha][2][15]	:= "2"								// Acao da oportunidade
		Else
			aLoadZYZ[nLinha][2][15]	:= "3"
		EndIf
	EndIf
Next nX

oMdlZYX:bLoad := {|| aLoadZYX }
oMdlZYZ:bLoad := {|| aLoadZYZ }

oMdlCRM20A:SetOperation(4)
oMdlCRM20A:Activate()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o load da interface para transferencia de contas entres os vendedores. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lAutomato
	oView := FWLoadView("CRMA020A")
	oView:SetModel(oMdlCRM20A)
	oView:SetOperation(4)
	
	//Adiciona o botao de transferir;
	aButtons  := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},;
					{.T.,STR0010},{.T.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},;
					{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}}
					
	oFWMVCWin := FWMVCWindow():New()
	oFWMVCWin:SetUseControlBar(.T.)
	oFWMVCWin:SetView(oView)
	oFWMVCWin:SetCentered(.T.)
	oFWMVCWin:SetPos(aSize[1],aSize[2])
	oFWMVCWin:SetSize(aSize[3],aSize[4])
	oFWMVCWin:SetTitle(STR0061)//"Transferir Para:"
	oFWMVCWin:oView:BCloseOnOk := {|| .T. }
	oFWMVCWin:Activate(,,aButtons)
	
	//Abortou a transferencia de contas entre os vendedores
	If oFWMVCWin:oView:GetbuttonWasPressed() == 1
		lRetorno := .F.
	EndIf
Else
	//------------------------------------------------------------------------------------
	// Necessário utilização do GetParAuto para efetuar o SetValue direto no fonte
	// de instanciamento do modelo, pois, há campos que utilizam o FwBuildFeature 
	// que utiliza o stack para setar o valor, com o SetValue. Sendo efetuado no 
	// script o stack muda e é apresentado error log nas classes de Framework - ThamaraV 
	//------------------------------------------------------------------------------------
	If FindFunction( "GetParAuto" )
		aRetAuto 	:= GetParAuto( "CRMA020TESTCASE" )
		For nX := 1 To Len( aRetAuto )
			oMdlCRM20A:GetModel( aRetAuto[nX][1] ):SetValue( aRetAuto[nX][2], aRetAuto[nX][3] )  	
		Next nX 
	EndIf
		
EndIf

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA20COpt

Retorna o numero de oportunidades em aberto para o prospects e clientes.

@sample		CRMA20COpt(cCampo)

@param		ExpC - Codigo da entidade (SUS|SA1)

@return		ExpN - Numero de oportunidade em aberto

@author		Anderson Silva
@since		19/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Function CRMA20COpt(cEntidad,cCodVend)

Local cQuery 	:= ""
Local cAlias	:= GetNextAlias()
Local nNrOport	:= 0

If ( !Empty(SUS->US_COD) .AND. !Empty(SUS->US_LOJA) ) .OR. ( !Empty(SA1->A1_COD) .AND. !Empty(SA1->A1_LOJA) )
	
	//Total Oportunidade por conta
	cQuery :=   "SELECT COUNT(*) TOTAL_OPORT_ABERTA "
	cQuery +=   "  FROM "+RetSqlName("AD1")+" AD1 "
	cQuery +=   " WHERE AD1.AD1_FILIAL = '"+xFilial("AD1")+"' "
	If cEntidad == "SUS"
		cQuery +=	" 	AND AD1.AD1_PROSPE = '"+SUS->US_COD+"'  "
		cQuery +=	" 	AND AD1.AD1_LOJPRO = '"+SUS->US_LOJA+"' "
		cQuery +=	" 	AND AD1.AD1_VEND   = '"+SUS->US_VEND+"' "
	Else
		cQuery +=	" 	AND AD1.AD1_CODCLI = '"+SA1->A1_COD+"'  "
		cQuery +=	" 	AND AD1.AD1_LOJCLI = '"+SA1->A1_LOJA+"' "
		cQuery +=	" 	AND AD1.AD1_VEND   = '"+SA1->A1_VEND+"' "
	EndIf
	cQuery += 	"  AND AD1.AD1_STATUS = '1'  "
	cQuery +=   "  AND AD1.D_E_L_E_T_ <> '*' "
	
	IIF(Select(cAlias)>0,(cAlias)->(DbCloseArea()),Nil)
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
	nNrOport  := (cAlias)->TOTAL_OPORT_ABERTA
	
	(cAlias)->(DbCloseArea())
	
EndIf

Return( nNrOport )

//---------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA20PcPJ

Formata a picture do campo CGC para pessoa fisica ou juridica das entidades suspects, prospects e clientes.

@sample		CRMA20PcPJ(cCampo)

@param		ExpC - Campo que recebera a picture.

@return		ExpC - Picture para pessoa fisica ou juridica.

@author		Anderson Silva
@since		19/09/2013
@version	11.90
/*/
//---------------------------------------------------------------------------------------------------------------
Function CRMA20PcPJ(cCampo)

Local oModel 	:= FwModelActive()
Local oMdlGrid	:= Nil
Local cPict 	:= ""

If cCampo == "ACH_PESSOA"
	oMdlGrid := oModel:GetModel("ACHDETAIL")
	cTipPes  := oMdlGrid:GetValue("ACH_PESSOA")
ElseIf cCampo == "US_TPESSOA"
	oMdlGrid := oModel:GetModel("SUSDETAIL")
	cTipPes  := oMdlGrid:GetValue("US_TPESSOA")
Else
	oMdlGrid := oModel:GetModel("SA1DETAIL")
	cTipPes  := oMdlGrid:GetValue("A1_PESSOA")
EndIf

If cTipPes $ "F|CF"
	cPict := "@R 999.999.999-99"
Else
	cPict := "@R 99.999.999/9999-99"
Endif

Return( cPict )

//---------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LoadTimeVend

Faz load no ModelGrid(SA3DETAIL) para trazer as contas do vendedor logado no CRM e de seu time de vendas de acordo
com a sua posicao na estrutura de vendas caso o vendedor nao estiver na estrutura de vendas trazer todas as contas.

@sample		LoadTimeVend(oMdlSA3,aTimeVends)

@param		ExpO1 - Objeto ModelGrid(SA3DETAIL).
			ExpA2 - Array com o Time de Vendas.

@return		ExpA - Array com os vendedores para fazer a carga no ModelGrid(SA3DETAIL).

@author		Anderson Silva
@since		19/09/2013
@version	11.90
/*/
//---------------------------------------------------------------------------------------------------------------
Static Function LoadTimeVend(oMdlSA3,aTimeVends)

Local aAreaSA3		:= SA3->(GetArea())
Local oStructSA3	:= oMdlSA3:GetStruct()
Local aCamposSA3	:= aClone(oStructSA3:GetFields())
Local aLoadSA3		:= {}
Local nLinha		:= 0
Local nX			:= 0
Local nY			:= 0

Private INCLUI		:= .F.

DbSelectArea("SA3")
DbSetOrder(1)//A3_FILIAL+A3_COD

For nX := 1 To Len(aTimeVends)
	If DbSeek(xFilial("SA3")+aTimeVends[nX])
		nLinha++
		aAdd(aLoadSA3,{nLinha,Array(Len(aCamposSA3))})
		For nY := 1 To Len(aCamposSA3)
			If !aCamposSA3[nY][MODEL_FIELD_VIRTUAL]
				aLoadSA3[nLinha][2][nY]	:= &("SA3->"+aCamposSA3[nY][MODEL_FIELD_IDFIELD])
			Else
				aLoadSA3[nLinha][2][nY]	:= CriaVar(aCamposSA3[nY][MODEL_FIELD_IDFIELD],.T.)
			EndIf
		Next nY
	EndIf
Next nX

RestArea(aAreaSA3)

Return( aLoadSA3 )

//---------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA20MrkCta

Valida quando o usuario marcar os registros dos modelos.
Tambem verifica o campo ***_DISPON do modelo de dados,  se o campo for == 2 não deixa marcar
porque a conta estara indisponivel.

@sample		CRMA20MrkCta(cModelo)

@param		ExpC - Modelo de Dados

@return		ExpL - Verdadeiro / Falso

@author		Anderson Silva
@since		19/09/2013
@version	11.90
/*/
//---------------------------------------------------------------------------------------------------------------
Function CRMA20MrkCta(cModelo)

Local oModel 	:= FwModelActive()
Local oMdlGrid	:= oModel:GetModel(cModelo)
Local lRetorno 	:= .T.

If oMdlGrid:IsEmpty()
	Help("",1,"HELP","MarkConta",STR0062,1)//"Linha em branco"
	lRetorno := .F.
Else
	If cModelo == "ACHDETAIL"
		If oMdlGrid:GetValue("ACH_DISPON") == "2"
			Help("",1,"HELP","MarkConta",STR0063,1)//"Está conta não está disponivel para transferencia !" 
			lRetorno := .F.
		Else
			If oMdlGrid:GetValue("ACH_STATUS") == "5"
				Help("",1,"HELP","MarkConta",STR0064,1)//"Não será possível transferir esta conta a mesma está cancelada."
				lRetorno := .F.
			ElseIf oMdlGrid:GetValue("ACH_STATUS") == "6"
				Help("",1,"HELP","MarkConta",STR0065,1)//"Não será possível transferir esta conta a mesma foi convertida para prospect."
				lRetorno := .F.
			EndIf
		EndIf
	ElseIf cModelo == "SUSDETAIL"
		If oMdlGrid:GetValue("US_DISPON") == "2"
			lRetorno := .F.
			Help("",1,"HELP","MarkConta",STR0066,1)//"Está conta não está disponivel para transferencia !"
		Else
			If oMdlGrid:GetValue("US_STATUS") == "5"
				Help("",1,"HELP","MarkConta",STR0067,1)//"Não será possível transferir esta conta a mesma está cancelada."
				lRetorno := .F.
			ElseIf oMdlGrid:GetValue("US_STATUS") == "6"
				Help("",1,"HELP","MarkConta",STR0068,1)//"Não será possível transferir esta conta a mesma foi convertida para cliente."
				lRetorno := .F.
			EndIf
		EndIf
	EndIf
	If cModelo == "SA1DETAIL"
		If oMdlGrid:GetValue("A1_DISPON") == "2"
			Help("",1,"HELP","MarkConta",STR0069,1)//"Está conta não está disponivel para transferencia !"
			lRetorno := .F.
		EndIf
	EndIf
EndIf

Return( lRetorno )

//---------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} VerfDispConta

Verifica o status das contas e retorna se a conta está disponivel para tranferencia ou nao.

Status:	1 = 'Aguardando Liberacao'
		2 = 'Liberado'
		3 = 'Nao Liberado'
				
@sample	VerfDispConta(cEntidad)

@param		ExpC - Endidate em foco

@return		ExpL - Verdadeiro / Falso

@author		Victor Bitencourt
@since		03/10/2013
@version	11.90
/*/
//---------------------------------------------------------------------------------------------------------------

Static Function VerfDispConta(cEntidad)

Local cRetorno  := "2"
Local cCodCta   := ""
Local cLojCta	:= ""
Local cStatus   := "1"

Do Case
	Case cEntidad == "ACH"
		cCodCta  := ACH->ACH_CODIGO
		cLojCta  := ACH->ACH_LOJA
	Case cEntidad == "SUS"
		cCodCta  := SUS->US_COD
		cLojCta  := SUS->US_LOJA
	Case cEntidad == "SA1"
		cCodCta  := SA1->A1_COD
		cLojCta  := SA1->A1_LOJA
EndCase
      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//|Pesquisando na Tabela AIM  o status  1 porque e o unico status que bloqueia a tranferencia da conta |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("AIM")
DbSetOrder(2) //AIM_FILIAL+AIM_ENTIDA+AIM_CODCTA+AIM_LOJCTA+AIM_STATUS   

If AIM->(!DbSeek(xFilial("AIM")+cEntidad+cCodCta+cLojCta+cStatus))
	cRetorno := "1"
EndIf

Return(cRetorno)
