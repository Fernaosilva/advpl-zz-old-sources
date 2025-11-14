#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "CNTA300.CH"

//Situacoes de contrato
#DEFINE DEF_SCANC "01" //Cancelado
#DEFINE DEF_SELAB "02" //Em Elaboracao
#DEFINE DEF_SEMIT "03" //Emitido
#DEFINE DEF_SAPRO "04" //Em Aprovacao
#DEFINE DEF_SVIGE "05" //Vigente
#DEFINE DEF_SPARA "06" //Paralisado
#DEFINE DEF_SSPAR "07" //Sol Fina.
#DEFINE DEF_SFINA "08" //Finalizado
#DEFINE DEF_SREVS "09" //Revisao
#DEFINE DEF_SREVD "10" //Revisado

#DEFINE DEF_TRANS "001" //Transacao de controle total do contrato
#DEFINE DEF_TRAVIS "037"//Transacao de visualizacao do contrato
#DEFINE DEF_TRAEDT "039"//Transacao de controle sobre a edicao do contrato

Static cModel		:= ''
Static aDelsCNF	:= {}
//-------------------------------------------------------------------
/*{Protheus.doc} CNTA300
Programa de manutenção de Contratos

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CNTA300()
Local oBrowse		:= Nil
Local cCn100Fil	:= ""

//-- Instanciamento da Classe de Browse
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('CN9')
oBrowse:SetDescription(STR0076)	//-- Manutenção de Contratos

//-- Define legendas
oBrowse:AddLegend("Alltrim(CN9->CN9_SITUAC) == '01'"	,"RED",STR0001)		// "Cancelado" 	    
oBrowse:AddLegend("Alltrim(CN9->CN9_SITUAC) == '02'"	,"YELLOW",STR0002) 	// "Em Elaboracao"  
oBrowse:AddLegend("Alltrim(CN9->CN9_SITUAC) == '03'"	,"BLUE",STR0003) 		// "Emitido"		
oBrowse:AddLegend("Alltrim(CN9->CN9_SITUAC) == '04'"	,"ORANGE",STR0004) 	// "Em Aprovacao" 	
oBrowse:AddLegend("Alltrim(CN9->CN9_SITUAC) == '05'"	,"GREEN",STR0005) 	// "Vigente" 		
oBrowse:AddLegend("Alltrim(CN9->CN9_SITUAC) == '06'"	,"GRAY",STR0006) 		// "Paralisado"		
oBrowse:AddLegend("Alltrim(CN9->CN9_SITUAC) == '07'"	,"BROWN",STR0007) 	// "Sol. Finalizacao"
oBrowse:AddLegend("Alltrim(CN9->CN9_SITUAC) == '08'"	,"BLACK",STR0008) 	// "Finalizado"		
oBrowse:AddLegend("Alltrim(CN9->CN9_SITUAC) == '09'"	,"PINK",STR0009) 		// "Revisao"		
oBrowse:AddLegend("Alltrim(CN9->CN9_SITUAC) == '10'"	,"WHITE",STR0010) 	// "Revisado"		
  
//-- Ponto de Entrada - CN100COR - Inclusao de legenda
If ExistBlock("CN100COR")
	CN300COR(@oBrowse)
EndIf 

//-- Filtra Browse
If ExistBlock("CN100FIL")
	cCn100Fil := ExecBlock("CN100FIL",.F.,.F.)
	
	If ValType(cCn100Fil) == "C" .And. !Empty(cCn100Fil)
		oBrowse:SetFilterDefault(cCn100Fil)
	EndIf
EndIf

//-- Atalho para config. dos parametros
//-- mv_par01 - Mostra Lancamentos: S/N
//-- mv_par02 - Aglut Lancamentos:  S/N
//-- mv_par03 - Lancamentos Online: S/N
SetKey(VK_F12,{|| Pergunte("CNT100",.T.)}) 
Pergunte("CNT100",.F.)  

oBrowse:Activate()

//-- Limpa atalho
SetKey(VK_F12,Nil)

Return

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
			[n,5] Nivel de acesso
			[n,6] Habilita Menu Funcional

@author Leandro.Moura
@since 23/09/2013
@version P11.90
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
Local aRotInc := {}

ADD OPTION aRotInc TITLE STR0011	ACTION "CN300InCOM"	OPERATION MODEL_OPERATION_INSERT	ACCESS 0		//-- Compra
ADD OPTION aRotInc TITLE STR0012	ACTION "CN300InVEN"	OPERATION MODEL_OPERATION_INSERT	ACCESS 0		//-- Venda

ADD OPTION aRotina TITLE STR0013	ACTION "CN300Visua"		OPERATION MODEL_OPERATION_VIEW		ACCESS 0 	//-- Visualizar
ADD OPTION aRotina TITLE STR0014	ACTION aRotInc				OPERATION MODEL_OPERATION_INSERT	ACCESS 0 	//-- Incluir
ADD OPTION aRotina TITLE STR0015	ACTION "CN300Alter"		OPERATION MODEL_OPERATION_UPDATE	ACCESS 0 	//-- Alterar
ADD OPTION aRotina TITLE STR0016	ACTION "CN300Delet"		OPERATION MODEL_OPERATION_DELETE	ACCESS 3 	//-- Excluir 		
ADD OPTION aRotina TITLE STR0017	ACTION "CN100Situac"		OPERATION MODEL_OPERATION_UPDATE	ACCESS 0	//-- Situacao
ADD OPTION aRotina TITLE STR0018	ACTION "CN220Aval"		OPERATION MODEL_OPERATION_UPDATE	ACCESS 0	//-- Aval. Fornecedores
ADD OPTION aRotina TITLE STR0019	ACTION "CN240Acesso"		OPERATION MODEL_OPERATION_UPDATE	ACCESS 0	//-- Acesso
ADD OPTION aRotina TITLE STR0020	ACTION "CN300Docum"		OPERATION MODEL_OPERATION_UPDATE	ACCESS 0	//-- Conhecimento
ADD OPTION aRotina TITLE STR0021	ACTION "CN100CtrRet"		OPERATION MODEL_OPERATION_UPDATE	ACCESS 0	//-- Bx. Retenção
ADD OPTION aRotina TITLE STR0077	ACTION "CN100EstBx"  		OPERATION MODEL_OPERATION_UPDATE	ACCESS 0	//-- Est. Retenção
ADD OPTION aRotina TITLE STR0027	ACTION "CN100CtrAdia"		OPERATION MODEL_OPERATION_UPDATE	ACCESS 0	//-- Adiantamentos

Return aRotina 

//-------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Rotina para montagem do model da manutenção de contratos

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oModel		:= NIL
Local oStruCN9		:= FWFormStruct(1,'CN9')
Local oStruCNC		:= FWFormStruct(1,'CNC')
Local oStruCN8		:= FWFormStruct(1,'CN8')
Local oStruCNI		:= FWFormStruct(1,'CNI')
Local oStruCNA		:= FWFormStruct(1,'CNA')
Local oStruCNB		:= FWFormStruct(1,'CNB')
Local oStruCNF		:= FWFormStruct(1,'CNF')
Local oStruCNH		:= FWFormStruct(1,'CNH')
Local oStruCNK		:= FWFormStruct(1,'CNK')
Local oStruCNX		:= FWFormStruct(1,'CNX')
Local oStruCNU		:= FWFormStruct(1,'CNU')
Local oStruCPD		:= FWFormStruct(1,'CPD')
Local oStruCNZ		:= FWFormStruct(1,'CNZ')
Local oStruTCNS	:= FWFormModelStruct():New()
Local oStruCNS		:= FWFormStruct(1,'CNS')
Local oStruCNN		:= FWFormStruct(1,'CNN')
Local oStruCNV		:= FWFormStruct(1,'CNV')
Local oStruCNW		:= FWFormStruct(1,'CNW')
Local oStruCNT		:= FWFormStruct(1,'CNT')
Local bPreVldPl	:= {|oModel,nLine,cAction,cField,xValue| CN300PItPre(nLine,cAction,cField,xValue)}
Local bPreVlCTB	:= {|oModel,nLine,cAction,cField,xValue| CN300CtbPre(nLine,cAction,cField,xValue)}
Local bPreVlCBA	:= {|oModel,nLine,cAction,cField,xValue| CN300CtAPre(nLine,cAction,cField,xValue)}
Local nX			:= 0
Local aCamposCTB	:= {"CNZ_CC","CNZ_CONTA","CNZ_ITEMCT","CNZ_CLVL"}
Local aCTBEnt		:= CTBEntArr()

//-- Seta propriedade do campo CNA_CONTRA
oStruCNA:SetProperty('CNA_CONTRA',MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,"FwFldGet('CN9_NUMERO')"))

//-- Esqueminha patrão pra receber o valor antigo no valid
oStruCNB:SetProperty("CNB_QUANT",MODEL_FIELD_VALID,{|a,b,c,d,e| FWInitCpo(a,b,c,d),lRet := CN300VlQtd(d,e),FWCloseCpo(a,b,c,lRet,.T.),lRet})
oStruCNB:SetProperty("CNB_VLUNIT",MODEL_FIELD_VALID,{|a,b,c,d,e| FWInitCpo(a,b,c,d),lRet := CN300VlPrc(d,e),FWCloseCpo(a,b,c,lRet,.T.),lRet})
oStruCNB:SetProperty("CNB_DESC",MODEL_FIELD_VALID,{|a,b,c,d,e| FWInitCpo(a,b,c,d),lRet := CN300VlDes(d,e),FWCloseCpo(a,b,c,lRet,.T.),lRet})
oStruCNS:SetProperty("CNS_PRVQTD",MODEL_FIELD_VALID,{|a,b,c,d,e| FWInitCpo(a,b,c,d),lRet := CN110FsVld(e),FWCloseCpo(a,b,c,lRet,.T.),lRet})

oStruTCNS:AddTable("   ",{" "}," ")

//-- Adiciona campos header do cronograma fisico
oStruTCNS:AddField(STR0046								,;	// 	[01]  C   Titulo do campo  
				 STR0048									,;	// 	[02]  C   ToolTip do campo 
				 "TCNS_PARC"								,;	// 	[03]  C   Id do Field
				 "C"										,;	// 	[04]  C   Tipo do campo
				 TamSX3("CNF_PARCEL")[1]					,;	// 	[05]  N   Tamanho do campo
				 0											,;	// 	[06]  N   Decimal do campo
				 NIL										,;	// 	[07]  B   Code-block de validação do campo
				 NIL										,;	// 	[08]  B   Code-block de validação When do campo
				 NIL										,;	//	[09]  A   Lista de valores permitido do campo
				 .F.										,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
				 {|| If(Posicione("CN1",1,xFilial("CN1")+FWFldGet("CN9_TPCTO"),"CN1_CROFIS") == "1",;
				 						FWFldGet("CNF_PARCEL"),;
				 						"")}				,;	//	[11]  B   Code-block de inicializacao do campo
				 NIL										,;	//	[12]  L   Indica se trata-se de um campo chave
				 .T.										,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
				 .T.										)	// 	[14]  L   Indica se o campo é virtual
				 
oStruTCNS:AddField(STR0054								,;	// 	[01]  C   Titulo do campo  
				 STR0055									,;	// 	[02]  C   ToolTip do campo 
				 "TCNS_VTOT"								,;	// 	[03]  C   Id do Field
				 "N"										,;	// 	[04]  C   Tipo do campo
				 TamSX3("CNF_VLPREV")[1]					,;	// 	[05]  N   Tamanho do campo
				 TamSX3("CNF_VLPREV")[2]					,;	// 	[06]  N   Decimal do campo
				 NIL										,;	// 	[07]  B   Code-block de validação do campo
				 NIL										,;	// 	[08]  B   Code-block de validação When do campo
				 NIL										,;	//	[09]  A   Lista de valores permitido do campo
				 .F.										,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
				 {|| If(Posicione("CN1",1,xFilial("CN1")+FWFldGet("CN9_TPCTO"),"CN1_CROFIS") == "1",;
				 						FWFldGet("CNF_VLPREV"),;
				 						0)}					,;	//	[11]  B   Code-block de inicializacao do campo
				 NIL										,;	//	[12]  L   Indica se trata-se de um campo chave
				 .T.										,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
				 .T.										)	// 	[14]  L   Indica se o campo é virtual 

oModel := MPFormModel():New('CNTA300',/*bPreValid*/,{|oModel| CN300TOK(oModel)},{|oModel| CN300GRV(oModel)},/*bCancel*/)
oModel:AddFields('CN9MASTER',/*cOwner*/,oStruCN9,/*bPreValid*/,/*bPosValid*/,/*Carga*/)

//-- Adiciona Grids
oModel:AddGrid('CNCDETAIL','CN9MASTER',oStruCNC,{|oModel,nLine,cAction,cField| CN300VldFor(cAction)})
oModel:AddGrid('CN8DETAIL','CN9MASTER',oStruCN8)
oModel:AddGrid('CNIDETAIL','CN8DETAIL',oStruCNI)
oModel:AddGrid('CNADETAIL','CN9MASTER',oStruCNA,bPreVlCBA,{|| CN300VldPlan(1,.T.)})
oModel:AddGrid('CNBDETAIL','CNADETAIL',oStruCNB,bPreVldPl,{|| CN300VldPlan(2,.T.)})
oModel:AddGrid('CNFDETAIL','CNADETAIL',oStruCNF)
oModel:AddGrid('CNHDETAIL','CN9MASTER',oStruCNH)
oModel:AddGrid('CNKDETAIL','CN9MASTER',oStruCNK)
oModel:AddGrid('CNXDETAIL','CN9MASTER',oStruCNX)
oModel:AddGrid('CNUDETAIL','CN9MASTER',oStruCNU,,{|| CN300VldVen()})
oModel:AddGrid('CPDDETAIL','CN9MASTER',oStruCPD)
oModel:AddGrid('CNZDETAIL','CNBDETAIL',oStruCNZ,,{|| CN300VldRat(.T.)})
oModel:AddFields("CALC_CNS","CNFDETAIL",oStruTCNS,,,{|| {"",""}})
oModel:AddGrid('CNSDETAIL','CNFDETAIL',oStruCNS)
oModel:AddGrid('CNNDETAIL','CN9MASTER',oStruCNN)
oModel:AddGrid('CNVDETAIL','CNADETAIL',oStruCNV)
oModel:AddGrid('CNWDETAIL','CNVDETAIL',oStruCNW,bPreVlCTB)
oModel:AddGrid('CNTDETAIL','CN9MASTER',oStruCNT)

oModel:GetModel("CALC_CNS"):SetDescription(STR0064) //-- Dados do cronograma físico

//-- Seta UniqueLine
oModel:GetModel('CNCDETAIL'):SetUniqueLine({"CNC_CODIGO","CNC_LOJA","CNC_CLIENT","CNC_LOJACL"})
oModel:GetModel('CN8DETAIL'):SetUniqueLine({"CN8_CODIGO"})
oModel:GetModel('CNADETAIL'):SetUniqueLine({"CNA_NUMERO"})
oModel:GetModel('CNBDETAIL'):SetUniqueLine({"CNB_ITEM"})
oModel:GetModel('CNFDETAIL'):SetUniqueLine({"CNF_NUMERO","CNF_PARCEL"})
oModel:GetModel('CNHDETAIL'):SetUniqueLine({"CNH_CODIGO"})
oModel:GetModel('CNKDETAIL'):SetUniqueLine({"CNK_CODIGO"})
oModel:GetModel('CNXDETAIL'):SetUniqueLine({"CNX_NUMERO"})
oModel:GetModel('CNUDETAIL'):SetUniqueLine({"CNU_CODVD"})
oModel:GetModel('CPDDETAIL'):SetUniqueLine({"CPD_FILAUT","CPD_NUMPLA"})
oModel:GetModel('CNSDETAIL'):SetUniqueLine({"CNS_ITEM"})
oModel:GetModel('CNNDETAIL'):SetUniqueLine({"CNN_USRCOD","CNN_GRPCOD","CNN_TRACOD"})
oModel:GetModel('CNVDETAIL'):SetUniqueLine({"CNV_NUMERO","CNV_REVISA"})
oModel:GetModel('CNWDETAIL'):SetUniqueLine({"CNW_PARCEL"})
oModel:GetModel('CNTDETAIL'):SetUniqueLine({"CNT_NUMMED"})

For nX := 1 To Len(aCTBEnt)
	If CNZ->(FieldPos("CNZ_EC" +aCTBEnt[nX] +"CR")) > 0
		aAdd(aCamposCTB,"CNZ_EC" +aCTBEnt[nX] +"CR")
		aAdd(aCamposCTB,"CNZ_EC" +aCTBEnt[nX] +"DB")
	EndIf
Next nX

oModel:GetModel('CNZDETAIL'):SetUniqueLine(aCamposCTB)
  
//-- Seta relacao entre os grids
oModel:SetRelation('CNCDETAIL',{{'CNC_FILIAL','xFilial("CNC")'},{'CNC_NUMERO','CN9_NUMERO'},{'CNC_REVISA','CN9_REVISA'}},CNC->(IndexKey(1)))
oModel:SetRelation('CN8DETAIL',{{'CN8_FILIAL','xFilial("CN8")'},{'CN8_CONTRA','CN9_NUMERO'},{'CN8_REVISA','CN9_REVISA'}},CN8->(IndexKey(2)))
oModel:SetRelation('CNADETAIL',{{'CNA_FILIAL','xFilial("CNA")'},{'CNA_CONTRA','CN9_NUMERO'},{'CNA_REVISA','CN9_REVISA'}},CNA->(IndexKey(1)))
oModel:SetRelation('CNBDETAIL',{{'CNB_FILIAL','xFilial("CNB")'},{'CNB_CONTRA','CN9_NUMERO'},{'CNB_REVISA','CN9_REVISA'},{"CNB_NUMERO","CNA_NUMERO"}},CNB->(IndexKey(1)))
oModel:SetRelation('CNFDETAIL',{{'CNF_FILIAL','xFilial("CNF")'},{'CNF_CONTRA','CN9_NUMERO'},{'CNF_REVISA','CN9_REVISA'},{"CNF_NUMPLA","CNA_NUMERO"}},"CNF_PARCEL")
oModel:SetRelation('CNHDETAIL',{{'CNH_FILIAL','xFilial("CNH")'},{'CNH_NUMERO','CN9_NUMERO'}},CNH->(IndexKey(1)))
oModel:SetRelation('CNKDETAIL',{{'CNK_FILIAL','xFilial("CNK")'},{'CNK_CONTRA','CN9_NUMERO'}},CNK->(IndexKey(3)))
oModel:SetRelation('CNXDETAIL',{{'CNX_FILIAL','xFilial("CNX")'},{'CNX_CONTRA','CN9_NUMERO'}},CNX->(IndexKey(3)))
oModel:SetRelation('CNUDETAIL',{{'CNU_FILIAL','xFilial("CNU")'},{'CNU_CONTRA','CN9_NUMERO'}},CNU->(IndexKey(1)))
oModel:SetRelation('CNIDETAIL',{{'CNI_FILIAL','xFilial("CNI")'},{'CNI_CODIGO','CN8_CODIGO'}},CNI->(IndexKey(1)))
oModel:SetRelation('CPDDETAIL',{{'CPD_FILIAL','xFilial("CPD")'},{'CPD_CONTRA','CN9_NUMERO'}},CPD->(IndexKey(1)))
oModel:SetRelation('CNZDETAIL',{{'CNZ_FILIAL','xFilial("CNZ")'},{'CNZ_CONTRA','CN9_NUMERO'},{'CNZ_REVISA','CN9_REVISA'},{'CNZ_CODPLA','CNA_NUMERO'},{'CNZ_ITCONT','CNB_ITEM'}},CNZ->(IndexKey(1)))
oModel:SetRelation('CNSDETAIL',{{'CNS_FILIAL','xFilial("CNS")'},{'CNS_CONTRA','CN9_NUMERO'},{'CNS_REVISA','CN9_REVISA'},{'CNS_CRONOG','CNF_NUMERO'},{'CNS_PARCEL','CNF_PARCEL'},{'CNS_PLANI','CNA_NUMERO'}},CNS->(IndexKey(1)))
oModel:SetRelation('CNNDETAIL',{{'CNN_FILIAL','xFilial("CNN")'},{'CNN_CONTRA','CN9_NUMERO'}},CNN->(IndexKey(1)))
oModel:SetRelation('CNVDETAIL',{{'CNV_FILIAL','xFilial("CNV")'},{'CNV_CONTRA','CN9_NUMERO'},{'CNV_REVISA','CN9_REVISA'},{"CNV_PLANIL","CNA_NUMERO"}},CNV->(IndexKey(1)))
oModel:SetRelation('CNWDETAIL',{{'CNW_FILIAL','xFilial("CNW")'},{'CNW_CONTRA','CN9_NUMERO'},{'CNW_REVISA','CN9_REVISA'},{"CNW_NUMERO","CNV_NUMERO"}},CNW->(IndexKey(1)))
oModel:SetRelation('CNTDETAIL',{{'CNT_FILIAL','xFilial("CNT")'},{'CNT_CONTRA','CN9_NUMERO'}},CNT->(IndexKey(1)))

oModel:SetPrimaryKey({"CN9_FILIAL","CN9_NUMERO","CN9_REVISA"})  

//-- Modelos de preenchimento opcional
oModel:GetModel('CNUDETAIL'):SetOptional(.T.)
oModel:GetModel('CNCDETAIL'):SetOptional(.T.)
oModel:GetModel('CN8DETAIL'):SetOptional(.T.)
oModel:GetModel('CNIDETAIL'):SetOptional(.T.) 
oModel:GetModel('CNADETAIL'):SetOptional(.T.)
oModel:GetModel('CNBDETAIL'):SetOptional(.T.)
oModel:GetModel('CNFDETAIL'):SetOptional(.T.)
oModel:GetModel('CNHDETAIL'):SetOptional(.T.)
oModel:GetModel('CNKDETAIL'):SetOptional(.T.)
oModel:GetModel('CNXDETAIL'):SetOptional(.T.)
oModel:GetModel('CPDDETAIL'):SetOptional(.T.)
oModel:GetModel('CNZDETAIL'):SetOptional(.T.)
oModel:GetModel('CNSDETAIL'):SetOptional(.T.)
oModel:GetModel('CNNDETAIL'):SetOptional(.T.)
oModel:GetModel('CNVDETAIL'):SetOptional(.T.)
oModel:GetModel('CNWDETAIL'):SetOptional(.T.)
oModel:GetModel('CNTDETAIL'):SetOptional(.T.)

//-- Desabilita alteracoes nas grids que são somente leitura
CNTA300BlMd(oModel:GetModel('CN8DETAIL'),.T.)
CNTA300BlMd(oModel:GetModel('CNIDETAIL'),.T.)
CNTA300BlMd(oModel:GetModel('CNKDETAIL'),.T.)
CNTA300BlMd(oModel:GetModel('CNXDETAIL'),.T.)
CNTA300BlMd(oModel:GetModel('CNTDETAIL'),.T.)

//-- Desabilita inclusão e exclusão de linhas nos cronogramas
oModel:GetModel('CNFDETAIL'):SetNoInsertLine(.T.)
oModel:GetModel('CNFDETAIL'):SetNoDeleteLine(.T.)
oModel:GetModel('CNSDETAIL'):SetNoInsertLine(.T.)
oModel:GetModel('CNSDETAIL'):SetNoDeleteLine(.T.)
oModel:GetModel('CNVDETAIL'):SetNoInsertLine(.T.)
oModel:GetModel('CNVDETAIL'):SetNoDeleteLine(.T.)
oModel:GetModel('CNWDETAIL'):SetNoInsertLine(.T.)
oModel:GetModel('CNWDETAIL'):SetNoDeleteLine(.T.)

//-- Campos totalizadores
oModel:AddCalc('CALC_CNF','CNADETAIL','CNFDETAIL','CNF_VLPREV','CNF_CALC','SUM',,,STR0079) //-- Montante do Cronograma

//-- Utiliza o conceito de aHeader e aCols para uso de funções do CNTA100
oModel:GetModel('CN8DETAIL'):SetUseOldGrid(.T.)

//-- Validacao na ativacao do Model
oModel:SetVldActivate({|oModel| CN300VldAc(oModel)})
oModel:SetActivate({|oModel| CN300Activ(oModel)})

CNTSetFun("CNTA300")

Return oModel

//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef - Tipo Compra
Rotina para montagem da view da manutenção de contratos

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel		:= FWLoadModel("CNTA300")
Local oView		:= FWFormView():New()
Local oStruCN9		:= FWFormStruct(2,'CN9')
Local oStruCNC		:= FWFormStruct(2,'CNC')
Local oStruCN8		:= FWFormStruct(2,'CN8')
Local oStruCNI		:= FWFormStruct(2,'CNI')
Local oStruCNA		:= FWFormStruct(2,'CNA')
Local oStruCNB		:= FWFormStruct(2,'CNB')
Local oStruCNF		:= FWFormStruct(2,'CNF')
Local oStruCNH		:= FWFormStruct(2,'CNH')
Local oStruCNK		:= FWFormStruct(2,'CNK')
Local oStruCNX		:= FWFormStruct(2,'CNX')
Local oStruCNZ		:= FWFormStruct(2,'CNZ') 
Local oStruCNS		:= FWFormStruct(2,'CNS')
Local oStruCNV		:= FWFormStruct(2,'CNV')
Local oStruCNW		:= FWFormStruct(2,'CNW')
Local oStruCNT		:= FWFormStruct(2,'CNT')
Local oCalcCNF 	:= FWCalcStruct(oModel:GetModel('CALC_CNF'))
Local oStruTCNS	:= FWFormViewStruct():New()

//-- Adiciona campos header do cronograma fisico
oStruTCNS:AddField("TCNS_PARC"							,;	// [01]  C   Nome do Campo
				"01"										,;	// [02]  C   Ordem
				STR0046 									,;	// [03]  C   Titulo do campo
				STR0048									,;	// [04]  C   Descricao do campo
				NIL											,;	// [05]  A   Array com Help
				"C"											,;	// [06]  C   Tipo do campo
				""											,;	// [07]  C   Picture
				NIL											,;	// [08]  B   Bloco de Picture Var
				NIL											,;	// [09]  C   Consulta F3
				.F.											,;	// [10]  L   Indica se o campo é alteravel
				NIL											,;	// [11]  C   Pasta do campo
				NIL											,;	// [12]  C   Agrupamento do campo
				NIL											,;	// [13]  A   Lista de valores permitido do campo (Combo)
				NIL											,;	// [14]  N   Tamanho maximo da maior opção do combo
				NIL											,;	// [15]  C   Inicializador de Browse
				.T.											,;	// [16]  L   Indica se o campo é virtual
				NIL											,;	// [17]  C   Picture Variavel
				NIL											)	// [18]  L   Indica pulo de linha após o campo

oStruTCNS:AddField("TCNS_VTOT"							,;	// [01]  C   Nome do Campo
				"02"										,;	// [02]  C   Ordem
				STR0054	 								,;	// [03]  C   Titulo do campo
				STR0055									,;	// [04]  C   Descricao do campo
				NIL											,;	// [05]  A   Array com Help
				"N"											,;	// [06]  C   Tipo do campo
				PesqPict("CNF","CNF_VLPREV")			,;	// [07]  C   Picture
				NIL											,;	// [08]  B   Bloco de Picture Var
				NIL											,;	// [09]  C   Consulta F3
				.F.											,;	// [10]  L   Indica se o campo é alteravel
				NIL											,;	// [11]  C   Pasta do campo
				NIL											,;	// [12]  C   Agrupamento do campo
				NIL											,;	// [13]  A   Lista de valores permitido do campo (Combo)
				NIL											,;	// [14]  N   Tamanho maximo da maior opção do combo
				NIL											,;	// [15]  C   Inicializador de Browse
				.T.											,;	// [16]  L   Indica se o campo é virtual
				NIL											,;	// [17]  C   Picture Variavel
				NIL											)	// [18]  L   Indica pulo de linha após o campo

//-- Monta o modelo da interface do formulario
oView:SetModel(oModel)

oView:AddField('VIEW_CN9',oStruCN9,'CN9MASTER')
oView:AddGrid('VIEW_CNC',oStruCNC,'CNCDETAIL') 
oView:AddGrid('VIEW_CN8',oStruCN8,'CN8DETAIL') 
oView:AddGrid('VIEW_CNI',oStruCNI,'CNIDETAIL') 
oView:AddGrid('VIEW_CNA',oStruCNA,'CNADETAIL') 
oView:AddGrid('VIEW_CNB',oStruCNB,'CNBDETAIL') 
oView:AddGrid('VIEW_CNF',oStruCNF,'CNFDETAIL') 
oView:AddGrid('VIEW_CNH',oStruCNH,'CNHDETAIL') 
oView:AddGrid('VIEW_CNK',oStruCNK,'CNKDETAIL') 
oView:AddGrid('VIEW_CNX',oStruCNX,'CNXDETAIL')
oView:AddGrid('VIEW_CNZ',oStruCNZ,'CNZDETAIL')  
oView:AddGrid('VIEW_CNS',oStruCNS,'CNSDETAIL')
oView:AddField('VIEW_CLC1',oCalcCNF,'CALC_CNF')
oView:AddField('VIEW_CLC2',oStruTCNS,'CALC_CNS')
oView:AddGrid('VIEW_CNV',oStruCNV,'CNVDETAIL')
oView:AddGrid('VIEW_CNW',oStruCNW,'CNWDETAIL')
oView:AddGrid('VIEW_CNT',oStruCNT,'CNTDETAIL')

//-- Cria as 2 divisoes da interface
oView:CreateHorizontalBox('SUPERIOR',40)
oView:CreateHorizontalBox('INFERIOR',60)

//-- Cria a pasta e planilhas da Manutencao de Contratos
oView:CreateFolder('FLDCNT','INFERIOR')

oView:AddSheet('FLDCNT','GRDFORN',STR0022)	//"Fornecedores"		
oView:AddSheet('FLDCNT','GRDCAUC',STR0023)	//"Cauções"			
oView:AddSheet('FLDCNT','GRDPLAN',STR0024)	//"Planilhas"			
oView:AddSheet('FLDCNT','GRDMULT',STR0025)	//"Multas/Bonificações"
oView:AddSheet('FLDCNT','GRDDOC',STR0026) 		//"Documentos"		
oView:AddSheet('FLDCNT','GRDADT',STR0027) 		//"Adiantamentos"		
oView:AddSheet('FLDCNT','GRDCRT',STR0028) 		//"Caucões Retidas"

oView:CreateHorizontalBox('FORN' ,100,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDFORN')
oView:CreateHorizontalBox('CAUCAO',100,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDCAUC')
oView:CreateHorizontalBox('PLANCAB',30,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDPLAN')
oView:CreateHorizontalBox('PLANITS',70,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDPLAN')
oView:CreateHorizontalBox('MULTAS',100,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDMULT')
oView:CreateHorizontalBox('DOC',100,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDDOC')
oView:CreateHorizontalBox('ADTO',100,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDADT')
oView:CreateHorizontalBox('CARET',100,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDCRT')

//-- Cria a pasta e planilhas do caucao
oView:CreateFolder('FLDCAUC','CAUCAO')

oView:AddSheet('FLDCAUC','GRDCAB',STR0029)	//"Caução"
oView:AddSheet('FLDCAUC','GRDITS',STR0030)	//"Notas Fiscais"

oView:CreateHorizontalBox('CAUCCB',100,/*owner*/,/*lUsePixel*/,'FLDCAUC','GRDCAB')
oView:CreateHorizontalBox('CAUCIT',100,/*owner*/,/*lUsePixel*/,'FLDCAUC','GRDITS')

//-- Cria a pasta e planilhas das Planilhas
oView:CreateFolder('FLDPLAN','PLANITS')

oView:AddSheet('FLDPLAN','ABAITS',STR0031 ) 		//"Itens"
oView:AddSheet('FLDPLAN','ABARAT',STR0032 ) 		//"Rateio It."
oView:AddSheet('FLDPLAN','ABACRG',STR0033 ) 		//"Cronog. Financ."
oView:AddSheet('FLDPLAN','ABACRF',STR0034 ) 		//"Cronog. Fisico"
oView:AddSheet('FLDPLAN','ABACCB',STR0035 ) 		//"Cronog. Contab."

oView:CreateHorizontalBox('GRDITS',100,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABAITS')
oView:CreateHorizontalBox('GRDRAT',100,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABARAT')
oView:CreateHorizontalBox('GRDCLC',20,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABACRG')
oView:CreateHorizontalBox('GRDCRG',80,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABACRG')
oView:CreateHorizontalBox('GRDCRC',20,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABACRF')
oView:CreateHorizontalBox('GRDCRF',80,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABACRF')
oView:CreateHorizontalBox('GRDCTB',30,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABACCB')
oView:CreateHorizontalBox('GRDCBI',70,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABACCB')

//-- Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView('VIEW_CN9','SUPERIOR')
oView:SetOwnerView('VIEW_CNC','FORN')
oView:SetOwnerView('VIEW_CN8','CAUCCB')
oView:SetOwnerView('VIEW_CNI','CAUCIT')
oView:SetOwnerView('VIEW_CNA','PLANCAB')
oView:SetOwnerView('VIEW_CNB','GRDITS')
oView:SetOwnerView('CALC_CNF','GRDCLC')
oView:SetOwnerView('VIEW_CNF','GRDCRG')
oView:SetOwnerView('VIEW_CNH','MULTAS')
oView:SetOwnerView('VIEW_CNK','DOC')
oView:SetOwnerView('VIEW_CNX','ADTO')
oView:SetOwnerView('VIEW_CNZ','GRDRAT')
oView:SetOwnerView('VIEW_CNS','GRDCRF')
oView:SetOwnerView('CALC_CNS','GRDCRC')
oView:SetOwnerView('VIEW_CNV','GRDCTB')
oView:SetOwnerView('VIEW_CNW','GRDCBI')
oView:SetOwnerView('VIEW_CNT','CARET')

//-- Campos incrementais
oView:AddIncrementField('VIEW_CNA','CNA_NUMERO')
oView:AddIncrementField('VIEW_CNB','CNB_ITEM')
oView:AddIncrementField('VIEW_CNZ','CNZ_ITEM')

//-- Remove campos que nao devem ser exibidos em tela
oStruCN9:RemoveField("CN9_DESSTA");oStruCN9:RemoveField("CN9_TIPREV")
oStruCN9:RemoveField("CN9_MOTPAR");oStruCN9:RemoveField("CN9_DTFIMP")
oStruCN9:RemoveField("CN9_DTREIN");oStruCN9:RemoveField("CN9_DTREAJ")
oStruCN9:RemoveField("CN9_VLREAJ");oStruCN9:RemoveField("CN9_NUMTIT")
oStruCN9:RemoveField("CN9_VLMEAC");oStruCN9:RemoveField("CN9_TXADM")
oStruCN9:RemoveField("CN9_FORMA");oStruCN9:RemoveField("CN9_DTENTR")
oStruCN9:RemoveField("CN9_LOCENT");oStruCN9:RemoveField("CN9_CODENT")
oStruCN9:RemoveField("CN9_DESLOC");oStruCN9:RemoveField("CN9_DESFIN")
oStruCN9:RemoveField("CN9_CONTFI");oStruCN9:RemoveField("CN9_DTINPR")
oStruCN9:RemoveField("CN9_PERPRO");oStruCN9:RemoveField("CN9_UNIPRO")
oStruCN9:RemoveField("CN9_VLRPRO");oStruCN9:RemoveField("CN9_DTINCP") 
oStruCN9:RemoveField("CN9_FILCTR")

oStruCNC:RemoveField("CNC_CODED");oStruCNC:RemoveField("CNC_NUMPR") 
oStruCNC:RemoveField("CNC_REVISA");oStruCNC:RemoveField("CNC_CLIENT")
oStruCNC:RemoveField("CNC_LOJACL");oStruCNC:RemoveField("CNC_NOMECL")

oStruCN8:RemoveField("CN8_CONTRA");oStruCN8:RemoveField("CN8_REVISA") 
oStruCN8:RemoveField("CN8_CLIENT");oStruCN8:RemoveField("CN8_LOJACL") 
oStruCN8:RemoveField("CN8_NOMCLI") 

oStruCNA:RemoveField("CNA_CONTRA");oStruCNA:RemoveField("CNA_REVISA") 
oStruCNA:RemoveField("CNA_CRONCT");oStruCNA:RemoveField("CNA_CLIENT") 
oStruCNA:RemoveField("CNA_LOJACL");oStruCNA:RemoveField("CNA_CRONOG") 
oStruCNA:RemoveField("CNA_ESPEL");oStruCNA:RemoveField("CNA_DTMXMD") 
oStruCNA:RemoveField("CNA_CRONCT");oStruCNA:RemoveField("CNA_VLCOMS") 

oStruCNB:RemoveField("CNB_CONTRA");oStruCNB:RemoveField("CNB_NUMERO") 
oStruCNB:RemoveField("CNB_REVISA");oStruCNB:RemoveField("CNB_REALI")
oStruCNB:RemoveField("CNB_DTREAL");oStruCNB:RemoveField("CNB_VLTOTR")
oStruCNB:RemoveField("CNB_DTANIV");oStruCNB:RemoveField("CNB_CONORC")
oStruCNB:RemoveField("CNB_DTCAD");oStruCNB:RemoveField("CNB_DTPREV")
oStruCNB:RemoveField("CNB_RATEIO");oStruCNB:RemoveField("CNB_TIPO")
oStruCNB:RemoveField("CNB_ITSOMA");oStruCNB:RemoveField("CNB_PERC")
oStruCNB:RemoveField("CNB_FILHO");oStruCNB:RemoveField("CNB_PRCORI")
oStruCNB:RemoveField("CNB_SLDREC");oStruCNB:RemoveField("CNB_QTDORI")
oStruCNB:RemoveField("CNB_QTRDAC");oStruCNB:RemoveField("CNB_QTRDRZ")
oStruCNB:RemoveField("CNB_QTREAD");oStruCNB:RemoveField("CNB_VLREAD")
oStruCNB:RemoveField("CNB_VLRDGL");oStruCNB:RemoveField("CNB_PERCAL")
oStruCNB:RemoveField("CNB_SLDMED");oStruCNB:RemoveField("CNB_FLGCMS")
oStruCNB:RemoveField("CNB_TS")

oStruCNF:RemoveField("CNF_CONTRA");oStruCNF:RemoveField("CNF_REVISA")
oStruCNF:RemoveField("CNF_MAXPAR");oStruCNF:RemoveField("CNF_PERANT") 
oStruCNF:RemoveField("CNF_PERIOD");oStruCNF:RemoveField("CNF_DIAPAR") 
oStruCNF:RemoveField("CNF_CONDPG");oStruCNF:RemoveField("CNF_NUMPLA") 

oStruCNK:RemoveField("CNK_CONTRA");oStruCNK:RemoveField("CNK_OBS") 

oStruCNX:RemoveField("CNX_CONTRA");oStruCNX:RemoveField("CNX_CLIENT") 
oStruCNX:RemoveField("CNX_LOJACL")

oStruCNZ:RemoveField("CNZ_CONTRA");oStruCNZ:RemoveField("CNZ_CODPLA")
oStruCNZ:RemoveField("CNZ_REVISA");oStruCNZ:RemoveField("CNZ_NUMMED")
oStruCNZ:RemoveField("CNZ_FORNEC");oStruCNZ:RemoveField("CNZ_LJFORN")
oStruCNZ:RemoveField("CNZ_CLIENT");oStruCNZ:RemoveField("CNZ_LOJACL")
oStruCNZ:RemoveField("CNZ_ITCONT");oStruCNZ:RemoveField("CNZ_VALOR1")
oStruCNZ:RemoveField("CNZ_VALOR2");oStruCNZ:RemoveField("CNZ_VALOR3")
oStruCNZ:RemoveField("CNZ_VALOR4");oStruCNZ:RemoveField("CNZ_VALOR5")

oStruCNS:RemoveField("CNS_CONTRA");oStruCNS:RemoveField("CNS_REVISA")
oStruCNS:RemoveField("CNS_CRONOG");oStruCNS:RemoveField("CNS_PLANI")
oStruCNS:RemoveField("CNS_PARCEL");oStruCNS:RemoveField("CNS_ITOR")

oStruCNV:RemoveField("CNV_CONTRA");oStruCNV:RemoveField("CNV_REVISA")
oStruCNV:RemoveField("CNV_PLANIL")

oStruCNW:RemoveField("CNW_CONTRA");oStruCNW:RemoveField("CNW_REVISA")
oStruCNW:RemoveField("CNW_NUMERO");oStruCNW:RemoveField("CNW_DTLANC")

oStruCNT:RemoveField("CNT_CONTRA");oStruCNT:RemoveField("CNT_CLIENT")
oStruCNT:RemoveField("CNT_LOJACL")
			
//-- Historico
oView:AddUserButton(STR0036,'CLIPS',{|| CN100Hist(M->CN9_NUMERO)})	//-- Histórico
oView:AddUserButton(STR0038,'CLIPS',{|| StaticCall(CNTA100,CN100Track)})	//-- Tracker

//-- Banco de Conhecimento e Tracker
If IsInCallStack("CN300Visua")
	oView:AddUserButton(STR0037,'CLIPS',{|| CN300Docum()})	//-- Conhecimento		
ElseIf !IsInCallStack("CN300Delet")
	oView:AddUserButton(STR0039,'CLIPS',{|| CN300Solic()}) 		//-- Importar solicitações de compra	
	oView:AddUserButton(STR0040,'CLIPS',{|| CN300Solic(.T.)}) 	//-- Importar sol. de compra pro item	
	oView:AddUserButton(STR0041,'CLIPS',{|| CN300PedC()}) 		//-- Copiar dados de pedidos de compra	
	oView:AddUserButton(STR0042,'CLIPS',{|| CN300AddCrg()}) 		//-- Incluir cronograma financeiro/físico	
	oView:AddUserButton(STR0043,'CLIPS',{|| CN300DelCrg()}) 		//-- Excluir cronograma financeiro/físico
	oView:AddUserButton(STR0044,'CLIPS',{|| CN300AddCtb()}) 		//-- Incluir cronograma contábil"
	oView:AddUserButton(STR0045,'CLIPS',{|| CN300DelCtb()}) 		//-- Excluir cronograma contábil"
EndIf

If FunName() $ "GCPA200*GCPA300"
	oStruCNA:SetProperty('*',MVC_VIEW_CANCHANGE,.F.) 				//Desabilita os campos						
	oStruCNA:SetProperty('CNA_FLREAJ', 	MVC_VIEW_CANCHANGE,.T.)	//Habilita o campo
	oStruCNB:SetProperty('*', MVC_VIEW_CANCHANGE, .F.) 				//Desabilita os campos								
EndIf

Return oView

//-------------------------------------------------------------------
/*{Protheus.doc} CN300InCOM
Rotina para tratamento na opcao de inclusao de contrato de compra

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300InCOM()
Return FWExecView(STR0011,"CNTA300",MODEL_OPERATION_INSERT,,{|| .T.})

//-------------------------------------------------------------------
/*{Protheus.doc} CN300InVEN
Rotina para tratamento na opcao de inclusao de contrato de venda

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300InVEN()
Return FWExecView(STR0012,"CNTA301",MODEL_OPERATION_INSERT,,{|| .T.})

//-------------------------------------------------------------------
/*{Protheus.doc} CN300Visua
Rotina para tratamento na opcao de visualizacao

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300Visua()
Return FWExecView(STR0013,If(CN9->CN9_ESPCTR == "1","CNTA300","CNTA301"),MODEL_OPERATION_VIEW,,{|| .T.})

//-------------------------------------------------------------------
/*{Protheus.doc} CN300Alter
Rotina para tratamento na opcao de alteracao

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300Alter()
Return FWExecView(STR0015,If(CN9->CN9_ESPCTR == "1","CNTA300","CNTA301"),MODEL_OPERATION_UPDATE,,{|| .T.})

//-------------------------------------------------------------------
/*{Protheus.doc} CN300Delet
Rotina para tratamento na opcao de exclusao

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300Delet()
Return FWExecView(STR0016,If(CN9->CN9_ESPCTR == "1","CNTA300","CNTA301"),MODEL_OPERATION_DELETE,,{|| .T.})

//-------------------------------------------------------------------
/*{Protheus.doc} CN300VldAc
Rotina para validacao na ativacao do model

@param oModel Model da rotina

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300VldAc(oModel)
Local aArea		:= GetArea()
Local lRet			:= .T.
Local lUserOk		:= .T.
Local lVisualiza	:= oModel:GetOperation() == MODEL_OPERATION_VIEW
Local lInclui		:= oModel:GetOperation() == MODEL_OPERATION_INSERT
Local lAltera		:= oModel:GetOperation() == MODEL_OPERATION_UPDATE
Local lExclui		:= oModel:GetOperation() == MODEL_OPERATION_DELETE
Local lC100VlAt  	:= ExistBlock("C100VLAT")      

//-- Valida o acesso do usuario
If !lInclui .And. !Empty(CN9->CN9_NUMERO)
	lRet := CN240VldUsr(CN9->CN9_NUMERO,If(lVisualiza,DEF_TRAVIS,DEF_TRAEDT),.T.)
EndIf

//-- Verifica se valida exclusao de contrato gerado por edital
If lRet .And. lExclui .And. !Empty(CN9->CN9_CODED) .And. !Empty(CN9->CN9_NUMPR) .And. !IsInCallStack('GCP200PERM')
	Help(" ",1,"CNT100EDITAL")	//-- Contrato não pode ser excluido pois foi gerado por edital
	lRet := .F.
EndIf

//-- Verifica se o contrato possui revisao
If lRet .And. (lAltera .Or. lExclui) .And. !Empty(CN9->CN9_REVATU)
	Help(" ",1,"CNTA300REV")	//-- Contrato revisado
	lRet :=  .F.
EndIf

//-- Valida alteracoes em contratos que nao estao em elaboracao
If lRet .And. lC100VlAt .And. lAltera
	lUserOk := ExecBlock("C100VLAT",.F.,.F.,{CN9->CN9_SITUAC})

	If ValType(lUserOk) == "L" .And. !lUserOk
		Help(" ",1,"CNTA300ELB")	//-- Acao disponivel apenas para contratos em Elaboracao
		lRet := .F.
	EndIf
ElseIf lRet .And. (lAltera .Or. lExclui) .And. !(AllTrim(CN9->CN9_SITUAC) $ DEF_SELAB) .And. !(IsInCallStack('GCP200PERM'))
	Help(" ",1,"CNTA300ELB")	//-- Acao disponivel apenas para contratos em Elaboracao
	lRet :=  .F.
EndIf

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300Activ
Seta o campo CN9_ESPCTR de acordo com a view colocada

@param oModel Model da rotina

@author andre.oliveira
@since 05/12/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300Activ(oModel)

If oModel:GetOperation() == MODEL_OPERATION_INSERT
	If CNTGetFun() == "CNTA300"
		oModel:GetModel("CN9MASTER"):SetValue("CN9_ESPCTR","1")
	ElseIf CNTGetFun() == "CNTA301"
		oModel:GetModel("CN9MASTER"):SetValue("CN9_ESPCTR","2")
	EndIf
ElseIf oModel:GetOperation() == MODEL_OPERATION_UPDATE
	//-- Na alteracao, bloqueia trechos do modelo conforme tipo de contrato
	CN300TpCtr(oModel)
EndIf

//-- Coloca campos da CNC como obrigatorios
If FWFldGet("CN9_ESPCTR") == "1"
	oModel:GetModel("CNCDETAIL"):GetStruct():SetProperty("CNC_CODIGO",MODEL_FIELD_OBRIGAT,.T.)
	oModel:GetModel("CNCDETAIL"):GetStruct():SetProperty("CNC_LOJA",MODEL_FIELD_OBRIGAT,.T.)
Else
	oModel:GetModel("CNCDETAIL"):GetStruct():SetProperty("CNC_CLIENT",MODEL_FIELD_OBRIGAT,.T.)
	oModel:GetModel("CNCDETAIL"):GetStruct():SetProperty("CNC_LOJACL",MODEL_FIELD_OBRIGAT,.T.)
	oModel:GetModel("CNBDETAIL"):GetStruct():SetProperty("CNB_VLUNIT",MODEL_FIELD_OBRIGAT,.T.)
EndIf

aDelsCNF	:= {}

Return 

//-------------------------------------------------------------------
/*{Protheus.doc} CN300TOK
Rotina para validacao antes da gravacao do contrato

@param oModel Model da rotina

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300TOK(oModel)
Local lRet			:= .T.
Local lAltera 		:= oModel:GetOperation() == MODEL_OPERATION_UPDATE
Local aFornec		:= {}

//-- Validacoes genericas do contrato
lRet := CN100Valida()

//-- Valida obrigatoriedade do fornecedor
If lRet .And. FwFldGet("CN9_ESPCTR") == "1"
	aFornec := CN300GetForn()

	If Empty(aFornec)
		lRet := .F.
		Help(" ",1,"CNTA300FOR")	//-- Inclua ao menos um fornecedor no contrato
	EndIf
ElseIf lRet
	//-- Valida os vendedores
	lRet := CN300VldVen()
EndIf

//-- Valida cabecalho do contrato
If lRet .And. lAltera
	lRet := CN300CTVld()
EndIf 

//-- Valida planilhas do contrato
If lRet
	lRet := CN300PlaTOK()
EndIf 

//-- Valida Vigencia x Periodos dos Cronogramas
If lRet .And. lAltera   
	lRet := CN100VldPer()
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300VldVen
Rotina para validacao dos Vendedores do Contrato 

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300VldVen()
Local lRet	   		:= .T.
Local nFor	  		:= 0
Local nTotPerc 	:= 0
Local oModel		:= FWModelActive()
Local oModelCNU 	:= oModel:GetModel("CNUDETAIL")
Local aSaveLines	:= FWSaveRows()

For nFor := 1 To oModelCNU:Length()
	oModelCNU:GoLine(nFor)
	
	//-- Verifica o percentual de comissão
	If !oModelCNU:IsDeleted()
		nTotPerc += oModelCNU:GetValue("CNU_PERCCM")
	
		If nTotPerc > 100
	   		Help(" ",1,"CNTA300PVE")	//-- Execedeu o percentual maximo de comissão dos vendedores
	   		lRet := .F.
		Endif
	EndIf    

	If !lRet
		Exit
	EndIf
Next nFor

FWRestRows(aSaveLines)
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300CTVld
Valida o cabecalho do contrato

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300CTVld()
Local lRet        	:= .T.

//-- Percentual minimo de caucao
If lRet .And. M->CN9_FLGCAU == "1" .And. Empty(M->CN9_MINCAU)
	Help(" ",1,"CNTA300PER")	//-- Preencha o percentual minimo de caucao
	lRet := .F.
EndIf

//-- Tipo de tratamento da caucao
If lRet .And. M->CN9_FLGCAU == "1" .And. Empty(M->CN9_TPCAUC)
	Help(" ",1,"CNTA300TPC")	//-- Informe o tipo de tratamento da caucao
	lRet := .F.
EndIf

//-- Indice de reajuste
If lRet .And. M->CN9_FLGREJ == "1" .And. Empty(M->CN9_INDICE)
	Help(" ",1,"CNTA300IND")	//-- Preencha o indice de reajuste do contrato
	lRet := .F.
EndIf

//-- Moeda Corrente
If lRet .And. (M->CN9_MOEDA < 1 .Or. M->CN9_MOEDA > MOEDFIN())
	Help(" ",1,"CNTA300MOE") //-- Preencha a moeda corrente
	lRet := .F.
EndIf

//-- Valida diario contabil - Portugal
If lRet .And. cPaisloc == "PTG"
	lRet := CTBVldDiario(M->CN9_DIACTB)
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300GRV
Tratamentos na gravacao do contrato

@author Leandro.Moura
@since 25/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300Grv(oModel)
Local aArea		:= GetArea()
Local cEspCnt		:= ""
Local dTermino	 	:= CtoD("")
Local lFixo		:= .F.
Local lValor		:= .F.
Local lInclui		:= oModel:GetOperation() == MODEL_OPERATION_INSERT
Local lAltera		:= oModel:GetOperation() == MODEL_OPERATION_UPDATE
Local lExclui		:= oModel:GetOperation() == MODEL_OPERATION_DELETE
Local nStack     	:= GetSX8Len()
Local nTotCT		:= 0
Local oModelCN9	:= oModel:GetModel("CN9MASTER")
Local oModelCNN	:= oModel:GetModel("CNNDETAIL")
Local lEdital	    := !Empty(FWFldGet("CN9_CODED"))
Local nI			:= 0   

Begin Transaction
	//-- Calcula dia de termino
	dTermino := CN100DtFim(FWFldGet("CN9_UNVIGE"),FWFldGet("CN9_DTINIC"),FWFldGet("CN9_VIGE"))
	
	CN1->(dbSetOrder(1))
	If CN1->(dbSeek(xFilial("CN1")+M->CN9_TPCTO))
		cEspCnt := CN1->CN1_ESPCTR
		lFixo := Empty(CN1->CN1_CTRFIX) .Or. (CN1->CN1_CTRFIX == "1")
		lValor := Empty(CN1->CN1_VLRPRV) .Or. (CN1->CN1_VLRPRV == "1")		
	EndIf 
	
	If lInclui .Or. lAltera
		//-- Inicializa lançamento do PCO
		PcoIniLan("000354")
		//-- Insere filial original
		If Empty(FWFldGet("CN9_FILORI"))
			oModelCN9:SetValue('CN9_FILORI',xFilial("CN9"))
		EndIf
		
		//-- Insere filial origem do contrato
		oModelCN9:SetValue('CN9_FILCTR',cFilAnt)
	
		//-- Insere a situacao
		oModelCN9:SetValue("CN9_SITUAC",DEF_SELAB)
		
		//-- Insere data de termino
		oModelCN9:SetValue("CN9_DTFIM",dTermino)
		
		//-- Zera a vigencia caso seja indeterminada
		If FwFldGet("CN9_UNVIGE") == "4" .And. FwFldGet("CN9_VIGE") # 0
			oModelCN9:LoadValue("CN9_VIGE",0)
		EndIf
	
		//-- Verifica se o contrato possui planilha
		If !lFixo
			//-- Verifica se o contrato tem valor definido
			If lValor
				oModelCN9:SetValue("CN9_VLATU",FwFldGet("CN9_VLINI"))
				oModelCN9:SetValue("CN9_SALDO",FwFldGet("CN9_VLINI"))
			Else
				oModelCN9:LoadValue("CN9_VLINI",0)
				oModelCN9:SetValue("CN9_VLATU",0)
				oModelCN9:SetValue("CN9_SALDO",0)
			EndIf
		EndIf
		
		//-- Gera permissão de controle sobre o contrato
		If lInclui
			oModelCNN:SetValue("CNN_USRCOD",RetCodUsr())
			oModelCNN:SetValue("CNN_TRACOD",DEF_TRANS)
		EndIf
	
		//-- Tratamentos na gravacao da planilha
		If lFixo
			nTotCT := CN300PlnGr(oModel)
		EndIf
		
		//-- Atualiza valor inicial,atual e saldo do contrato
		If nTotCT > 0
			oModelCN9:LoadValue("CN9_VLINI",nTotCT)
			oModelCN9:SetValue("CN9_VLATU", nTotCT)
			oModelCN9:SetValue("CN9_SALDO", nTotCT)
		EndIf
		
		//-- Finaliza lancamentos do PCO
		PcoFinLan("000354")  
		PcoFreeBlq("000354")
		
		//-- Grava filiais autorizadas
		If !lEdital 
			CN300FilAut(If(lInclui,3,4))
		EndIf
		
		//-- Rotina que deleta os registro que foram deletados fisicamente
		If lAltera .And. Len(aDelsCNF) > 0
			For nI := 1 To Len(aDelsCNF)	
				CNF->( dbGoto( aDelsCNF[Ni]) )				
				RecLock( "CNF", .F. ) 
		      	CNF->( dbDelete() )
			  	CNF->( MsUnlock() )		        	 			
			Next nI		
		EndIf
		
	ElseIf lExclui
		//-- Inicializa lançamento do PCO
		PcoIniLan("000354")
		
		//-- Exclui a amarracao com os conhecimentos
		MsDocument("CN9",CN9->(Recno()),2,,3)
	
		CNB->(dbSetOrder(1))
		If CNB->(dbSeek(xFilial("CNB")+CN9->(CN9_NUMERO+CN9_REVISA)))	
			While !CNB->(EOF()) .And. CNB->(CNB_FILIAL+CNB_CONTRA+CNB_REVISA) == xFilial("CNB")+CN9->(CN9_NUMERO+CN9_REVISA)
				//-- Retira quantidade atendida da solicitacao de compra
				If !Empty(CNB->CNB_ITEMSC)				
					SC1->(dbSetOrder(1))
					If SC1->(dbSeek(xFilial("SC1")+CNB->(CNB_NUMSC+CNB_ITEMSC)))
						RecLock("SC1")
						SC1->C1_FLAGGCT := ""
						SC1->(MsUnlock())
					EndIf
				ElseIf !Empty(CN9->CN9_CODED)
					SC1->(dbOrderNickName("GCP01"))
					If SC1->(dbSeek(xFilial("SC1")+CN9->(CN9_CODED+CN9_NUMPR)+CNB->CNB_PRODUT))
						While !SC1->(EOF()) .And. SC1->(C1_FILIAL+C1_CODED+C1_NUMPR+C1_PRODUTO) == xFilial("SC1")+CN9->(CN9_CODED+CN9_NUMPR)+CNB->CNB_PRODUT
							RecLock("SC1",.F.)
							SC1->C1_FLAGGCT	:= ""
							SC1->(MsUnlock())
												
							SC1->(dbSkip())
						End
				    EndIf
				EndIf
				
				//-- Exclui localizacao fisica AGW
				CN300DelAGW(CNB->CNB_CONTRA,CNB->CNB_NUMERO)
				
				//-- Inicializa lançamento do PCO
				
				//-- Executa lancamento do PCO
				PcoDetLan("000354","02","CNTA200",.T.)
							
				CNB->(dbSkip())
			End
		EndIf
		
		//-- Executa lancamento do PCO ao deletar as planilhas
		CNA->(dbSetOrder(3))
		If CNA->(dbSeek(xFilial("CNA")+CN9->(CN9_NUMERO+CN9_REVISA)))
			While !CNA->(EOF()) .And. CNA->(CNA_FILIAL+CNA_CONTRA+CNA_REVISA) == xFilial("CNA")+CN9->(CN9_NUMERO+CN9_REVISA)
				PcoDetLan("000354","01","CNTA200",.T.)
		
				CNA->(dbSkip())
			End
		EndIf
		
		//-- Finaliza lancamentos do SIGAPCO
		PcoFinLan("000354")  
		PcoFreeBlq("000354")
	EndIf
	
	//-- Confirma num. sequencial e executa os gatilhos
	While GetSX8Len() > nStack
		ConfirmSX8()
	End
	
	If !FWFormCommit(oModel)
		DisarmTransaction()
	EndIf
End Transaction

//-- Grava campos memo
If !lExclui
	MSMM(FwFldGet("CN9_CODOBJ"),,,FwFldGet("CN9_OBJCTO"),1,,,"CN9","CN9_CODOBJ")
	MSMM(FwFldGet("CN9_CODCLA"),,,FwFldGet("CN9_ALTCLA"),1,,,"CN9","CN9_CODCLA")
	MSMM(FwFldGet("CN9_CODJUS"),,,FwFldGet("CN9_JUSTIF"),1,,,"CN9","CN9_CODJUS")
EndIf 

RestArea(aArea)
Return .T.

//-------------------------------------------------------------------
/*{Protheus.doc} CN300VldFor
Rotina para validacao dos fornecedores do Contrato 

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300VldFor(cAction)
Local cCodigo		:= ""
Local cLoja		:= ""
Local lRet	   		:= .T.
Local nPlan		:= 0
Local oModel		:= FWModelActive()
Local oModelCNA 	:= oModel:GetModel("CNADETAIL")
Local oModelCNC	:= oModel:GetModel("CNCDETAIL")
Local aSaveLines	:= FWSaveRows()
Local cCpoCodi		:= If(FWFldGet("CN9_ESPCTR")=="1","CNA_FORNEC","CNA_CLIENT")
Local cCpoLoja		:= If(FWFldGet("CN9_ESPCTR")=="1","CNA_LJFORN","CNA_LOJACL")
Local cCpoCodCNC	:= If(FWFldGet("CN9_ESPCTR")=="1","CNC_CODIGO","CNC_CLIENT")
Local cCpoLojCNC	:= If(FWFldGet("CN9_ESPCTR")=="1","CNC_LOJA","CNC_LOJACL")

If cAction == "DELETE"
	cCodigo := FwFldGet(If(FWFldGet("CN9_ESPCTR") == "1","CNC_CODIGO","CNC_CLIENT"))
	cLoja := FwFldGet(If(FWFldGet("CN9_ESPCTR") == "1","CNC_LOJA","CNC_LOJACL"))
	
	//-- Verifica se pode deletar o fornecedor
	For nPlan := 1 to oModelCNA:Length()
		oModelCNA:GoLine(nPlan)
		
		If MTFindMVC(oModelCNA,{{cCpoCodi,cCodigo},{cCpoLoja,cLoja}}) > 0 .And.; //-- Usado em planilha
		 			MTFindMVC(oModelCNC,{{cCpoCodCNC,cCodigo},{cCpoLojCNC,cLoja}}) == oModelCNC:GetLine()
   			Help(" ",1,If(FWFldGet("CN9_ESPCTR")=="1","CNTA300FRN","CNTA300CLI")) //-- O # nao pode ser deletado pois pertence a uma planilha.
	   		lRet := .F.
	   		Exit
		EndIf
	Next nPlan
EndIf

FWRestRows(aSaveLines)
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300VldPlan
Rotina para validacao na inclusao das planilhas do contrato

@param nTpVld Tipo de validacao (1-Cabecalho, 2-Itens)
@param lVldLine Validacao de linha

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300VldPlan(nTpVld,lVldLine)
Local aArea		:= GetArea()
Local aItensPla	:= {}
Local cProdGrp		:= ""
Local cProdut		:= ""
Local cFornec		:= ""
Local cLojFor		:= ""
Local cCronog		:= ""
Local lRet			:= .T.
Local lInclui		:= .F.
Local lExclui		:= .F.
Local lAltera		:= .F.
Local lProdCtr 	:= GetNewPar("MV_PRODCTR",.F.)
Local lVldPrd 		:= GetNewPar("MV_CNVLAMR","N") == "S"
Local nFor			:= 0
Local nVlrTot		:= 0
Local nCalcTot1	:= 0
Local nCalcTot2	:= 0
Local nTotPlan		:= 0
Local nTamTot    	:= TamSX3("CNB_VLTOT")[2]     
Local oModel		:= FWModelActive()
Local oModelCNA 	:= oModel:GetModel("CNADETAIL")
Local oModelCNB 	:= oModel:GetModel("CNBDETAIL")
Local aSaveLines	:= FWSaveRows()

lInclui := oModel:GetOperation() == MODEL_OPERATION_INSERT
lAltera := oModel:GetOperation() == MODEL_OPERATION_UPDATE
lExclui := oModel:GetOperation() == MODEL_OPERATION_DELETE

//-- Verifica se a planilha possui cronograma e/ou medicoes
If FWFldGet("CN9_SITUAC") # DEF_SELAB .And. (lAltera .Or. lExclui) .And. lVldLine .And. !Empty(oModelCNA:GetValue("CNA_CRONOG"))
	cCronog := oModelCNA:GetValue("CNA_CRONOG") 

	CNF->(dbSetOrder(1))	
	If CNF->(dbSeek(xFilial("CNF")+cCronog))
		While CNF->(CNF_FILIAL+CNF_NUMERO) == xFilial("CNF")+cCronog
			If !Empty(CNF->CNF_DTREAL)
				Help(" ",1,"CNTA300SEL")	//-- A planilha selecionada não pode ser alterada  ou excluída pois a mesma possui medições já efetuadas.
				lRet := .F.
				Exit                            
			EndIf                              
			CNF->(dbSkip())
		End
	EndIf
EndIf

//-- Validacoes do cabecalho da planilha
If lRet .And. (lInclui .Or. lAltera) .And. (!lVldLine .Or. (nTpVld == 1))
	//-- Verifica se o fornecedor/cliente foi informado
	If lRet .And. ((FWFldGet("CN9_ESPCTR") == "1" .And. (Empty(FWFldGet("CNA_FORNEC")) .Or. Empty(FWFldGet("CNA_LJFORN")))) .Or.;
					 (FWFldGet("CN9_ESPCTR") == "2" .And. (Empty(FWFldGet("CNA_CLIENT")) .Or. Empty(FWFldGet("CNA_LOJACL")))))
		Help(" ",1,If(FWFldGet("CN9_ESPCTR") == "1","CNT300FPLCT","CNT300CPLCT"))
		lRet := .F.
	EndIf
		
	//-- Verifica reajuste contrato x planilha
	If lRet .And. oModelCNA:GetValue("CNA_FLREAJ") == '1' .And. FwFldGet("CN9_FLGREJ") == '2'
		Help(" ",1,"CNT300PLRJ")	//-- Esta planilha não poderá ser Reajustada. O contrato desta planilha não possui Reajuste.
		lRet := .F.
	EndIf
	
	//-- Verifica o cronograma da planilha
	If lRet .And. !lVldLine
		lRet := CN300VldCrg(oModel,oModelCNA)
	EndIf	

	//-- Verifica o cronograma da contabil
	If lRet .And. !lVldLine
		lRet := CN300VldCtb(oModel,oModelCNA)
	EndIf	

	//-- Verifica se a planilha contem itens
	If lRet
		aItensPla := CN300GetPIt()
		
		If (nVlrTot := aScan(aItensPla,{|x| Empty(x[7])})) > 0
			oModelCNB:GoLine(nVlrTot)
			Help(" ",1,"CNPRECO",,STR0070 +aItensPla[nVlrTot,1] +STR0088 +FWFldGet("CNA_NUMERO") +STR0089,1,1) //-- O item ## da planilha ### não teve preço informado. 
			lRet := .F.
		EndIf
	    
		If lRet .And. Empty(aItensPla)
			Help(" ",1,"CNTA300PLA")  //-- Insira um item na planilha
			lRet := .F.
		ElseIf lRet .And. lExclui
			For nFor := 1 To Len(aItensPla)					
				If !(lRet := MaAvalPerm(1,{aItensPla[nFor,2],"CNT200",5}))
					Help(,,1,'SEMPERM')	//-- Usuário sem permissão para utilizar esta rotina.
					Exit
				EndIf
			Next nFor 	
		EndIf
	EndIf
EndIf

//-- Valida os itens da planilha
If lRet .And. (lInclui .Or. lAltera) .And. (lVldLine .Or. nTpVld == 2)
	For nFor := 1 To oModelCNB:Length()
		//-- Caso seja validacao de linha posiciona na linha atual
		If lVldLine
			nFor := oModelCNB:nLine		
		EndIf
	
		oModelCNB:GoLine(nFor)
		
		If !oModelCNB:IsDeleted()
			cProdut := oModelCNB:GetValue("CNB_PRODUT")  
		
			//-- Verifica se o valor total esta correto
			nVlrTot := oModelCNB:GetValue("CNB_VLTOT") 
			nCalcTot1 := NoRound(oModelCNB:GetValue("CNB_QUANT") * oModelCNB:GetValue("CNB_VLUNIT"),nTamTot) 
			nCalcTot2 := Round(oModelCNB:GetValue("CNB_QUANT") * oModelCNB:GetValue("CNB_VLUNIT"),nTamTot)
			
			If Empty(nVlrTot) .And. !IsInCallStack("CN300AddPrd")
				Help(" ",1,"OBRIGAT2",,CRLF +RetTitle("CNB_VLUNIT"),4,1)
				lRet := .F.
			EndIf
			
			If nCalcTot1 # nVlrTot .And. nCalcTot2 # nVlrTot
				Help(" ",1,"CN300PLVTO")	//-- Valor total inválido!
				lRet := .F.
			EndIf
			
			//Valida Tes de saida se contrato de venda
			If lRet .And. FWFldGet("CN9_ESPCTR") == "2" .And. Empty(oModelCNB:GetValue("CNB_TS"))
				lRet := .F.
				Help(" ",1,"CN300TS")  //"É obrigatório informar uma "	
			EndIf
			
			//-- Valida produto com Contrato de Parceria
			If lRet .And. !lProdCtr      
				SB1->(dbSetOrder(1))
				If SB1->(dbSeek(xFilial("SB1")+cProdut)) .And. SB1->B1_CONTRAT == 'S'
					Help(" ",1,"CNTA300PRD")	//-- Produto inválido para o item. Este produto possui  Contrato de Parceria.
					lRet := .F.       
				EndIf
			EndIf
			
			//-- Valida produto em relacao a solicitacao de compra
			If lRet .And. !Empty(oModelCNB:GetValue("CNB_NUMSC"))
				SC1->(dbSetOrder(1))
				If SC1->(dbSeek(xFilial("SC1")+oModelCNB:GetValue("CNB_NUMSC")+oModelCNB:GetValue("CNB_ITEMSC"))) .And. !(SC1->C1_PRODUTO == cProdut)
					Help(" ",1,"CNTA300INV")	//-- Produto inválido para o item.
					lRet := .F.
				EndIf
			EndIf
			
			//-- Valida lancamento do SIGAPCO
			If lRet
				lRet := PcoVldLan('000354','02','CNTA200',,,.T.)
			EndIf
			
			//-- Valida amarracao produto X fornecedor
			If lRet .And. lVldPrd .And. !Empty(oModelCNA:GetValue("CNA_FORNEC")+oModelCNA:GetValue("CNA_LJFORN"))
				cFornec	:= oModelCNA:GetValue("CNA_FORNEC")
				cLojFor	:= oModelCNA:GetValue("CNA_LJFORN")
				
				SA5->(dbSetOrder(1))
				If SA5->(dbSeek(xFilial("SA5")+cFornec+cLojFor+cProdut))
					cProdGrp := Posicione("SB1",1,xFilial("SB1")+cProdut,"B1_GRUPO")
					
					SAD->(dbSetOrder(1))
					If !Empty(cProdGrp) .And. !SAD->(dbSeek(xFilial("SAD")+cFornec+cLojFor+cProdGrp))
						Help(" ",1,"CNT300FPROD")	//-- O produto não está amarrado ao fornecedor informado. Verifique a amarração produto X fornecedor.
						lRet := .F.			
					EndIf
				EndIf
			EndIf
			
			//-- Valida lancamento do SIGAPCO
			If lRet
				lRet := 	PcoVldLan('000354','01','CNTA200',/*lUsaLote*/,/*lDeleta*/, .F./*lVldLinGrade*/)
			EndIf
			
			//-- Valida permissao de Produto
			If lRet .And. !lExclui
				lRet := CN200FldOk()
			EndIf

			//-- Valida rateio do item por CC
			If lRet .And. !lExclui
				lRet := CN300VldRat()
			EndIf					
		EndIf
		
		If !lRet .Or. lVldLine
			Exit
		Else
			nTotPlan += nVlrTot - oModelCNB:GetValue("CNB_VLDESC")	    
		EndIf	
	Next nFor
	
	If lRet .And. !lVldLine .And. nTotPlan <= 0
		Help(" ",1,"CNT300TOTPL")	//-- O valor total da planilha não pode ser zero ou negativa.
		lRet := .F.
	EndIf
EndIf 

//-- Se possui cronograma fisico, adiciona item incluido
If lRet .And. nTpVld == 2 .And. lVldLine .And. Posicione("CN1",1,xFilial("CN1")+FwFldGet("CN9_TPCTO"),"CN1_CROFIS") == "1" 
	CN300AddFis(oModel,FWFldGet("CNB_ITEM"),FWFldGet("CNB_PRODUT"),FWFldGet("CNB_QUANT"))
EndIf

FWRestRows(aSaveLines)
RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300PlaTOK
Rotina para validacao das planilhas do contrato

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300PlaTOK()
Local aPlan  		:= {}
Local lRet	   		:= .T.
Local nCount		:= 0
Local oModel		:= FWModelActive()
Local oModelCNA 	:= oModel:GetModel("CNADETAIL") 
Local aSaveLines	:= FWSaveRows()

//-- Validacoes dos grids de cada planilha
For nCount := 1 to oModelCNA:Length() 
	oModelCNA:GoLine(nCount)
	
	If (FwFldGet("CN9_ESPCTR") == "1" .And. !Empty(oModelCNA:GetValue("CNA_FORNEC")) .And. !oModelCNA:IsDeleted()) .Or.;
		 (FwFldGet("CN9_ESPCTR") == "2"  .And. !Empty(oModelCNA:GetValue("CNA_CLIENT")) .And. !oModelCNA:IsDeleted())
	
		//-- Valida o grid da planilha
		If (lRet := CN300VldPlan(0,.F.))		
			If FwFldGet("CN9_ESPCTR") == "1" 
 				aAdd(aPlan,{oModelCNA:GetValue("CNA_NUMERO"),FwFldGet("CN9_NUMERO"),FwFldGet("CN9_REVISA"),oModelCNA:GetValue("CNA_FORNEC")+oModelCNA:GetValue("CNA_LJFORN")})
 			Else
 				aAdd(aPlan,{oModelCNA:GetValue("CNA_NUMERO"),FwFldGet("CN9_NUMERO"),FwFldGet("CN9_REVISA"),oModelCNA:GetValue("CNA_CLIENT")+oModelCNA:GetValue("CNA_LOJACL")})
			EndIf		
		EndIf
	EndIf
	
	If !lRet
		Exit
	EndIf
Next nCount

If lRet .And. !Empty(aPlan)
	lRet := CN100VldPla(aPlan)
EndIf

FWRestRows(aSaveLines)
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300GetForn
Rotina para carregar o array com os fornecedores

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300GetForn()
Local aFornCt		:= {}
Local cFornec		:= ""
Local cLojForn		:= ""
Local nCount		:= 0
Local oModel		:= FWModelActive()
Local oModelCNC 	:= oModel:GetModel("CNCDETAIL")
Local aSaveLines	:= FWSaveRows()

For nCount := 1 To oModelCNC:Length()
	oModelCNC:GoLine(nCount)
	
	If !Empty(oModelCNC:GetValue("CNC_CODIGO")) .And. !oModelCNC:IsDeleted()
		//-- Adiciona Fornecedor, loja e Fornec.+Loja no array
		cFornec 	:= AllTrim(oModelCNC:GetValue("CNC_CODIGO"))
		cLojForn 	:= AllTrim(oModelCNC:GetValue("CNC_LOJA")) 
		
		aAdd(aFornCt,{cFornec,cLojForn,cFornec+cLojForn})
	EndIf
Next nCount

FWRestRows(aSaveLines)
Return aFornCt

//-------------------------------------------------------------------
/*{Protheus.doc} CN300PlnGr
Rotina para tratamentos na gravacao das planilhas

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300PlnGr(oModel)
Local aArea		:= GetArea()
Local aNewIt		:= {}
Local cNumSC		:= ""
Local cItSC		:= ""
Local cPlanil		:= ""
Local cItPlan		:= ""
Local cProdIt		:= ""
Local cBaseIns		:= ""
Local cContrat		:= FwFldGet("CN9_NUMERO")
Local cEspCnt		:= FwFldGet("CN9_ESPCTR")
Local cItsDel		:= ""
Local lInclui		:= oModel:GetOperation() == MODEL_OPERATION_INSERT
Local lAltera		:= oModel:GetOperation() == MODEL_OPERATION_UPDATE
Local nForCab		:= 0
Local nForIts		:= 0
Local nVlrTot		:= 0
Local nTotCT		:= 0
Local nQtde		:= 0
Local nTotComis	:= 0
Local oModelCNA 	:= oModel:GetModel("CNADETAIL") 
Local oModelCNB 	:= oModel:GetModel("CNBDETAIL")
Local aSaveLines	:= FWSaveRows()

//-- Libera o modelo para alteracoes nas planilhas
CNTA300BlMd(oModelCNA,.F.)
CNTA300BlMd(oModelCNB,.F.)
      
For nForCab := 1 to oModelCNA:Length()
	oModelCNA:GoLine(nForCab)
	cPlanil := oModelCNA:GetValue("CNA_NUMERO")
		
	If !oModelCNA:IsDeleted() .And. (cEspCnt == "1" .And. !Empty(oModelCNA:GetValue("CNA_FORNEC"))) .Or. (cEspCnt == "2" .And. !Empty(oModelCNA:GetValue("CNA_CLIENT")))	
		//-- Tratamento em todos os itens de cada planilha
		For nForIts := 1 to oModelCNB:Length()
			oModelCNB:GoLine(nForIts)
			
			cItPlan	:= oModelCNB:GetValue("CNB_ITEM")
			nQtde 		:= oModelCNB:GetValue("CNB_QUANT")
			cNumSC 		:= oModelCNB:GetValue("CNB_NUMSC") 
			cItSC		:= oModelCNB:GetValue("CNB_ITEMSC")
			cProdIt	:= oModelCNB:GetValue("CNB_PRODUT")
			cBaseIns	:= oModelCNB:GetValue("CNB_BASINS")
		
			If !oModelCNB:IsDeleted() .And. !Empty(oModelCNB:GetValue("CNB_PRODUT"))
				oModelCNB:SetValue("CNB_FILORI",xFilial("CNB"))
								
				If cEspCnt == "1"
					oModelCNB:SetValue("CNB_FLGCMS","2" )
				EndIf			 
		
				nVlrTot += (nQtde * oModelCNB:GetValue("CNB_VLUNIT")) - oModelCNB:GetValue("CNB_VLDESC")

				oModelCNB:SetValue("CNB_DTCAD",dDataBase)
				oModelCNB:SetValue("CNB_SLDMED",nQtde)
				oModelCNB:SetValue("CNB_SLDREC",nQtde)	
					
				//-- Executa o lancamento do SIGAPCO
				PcoDetLan("000354","02","CNTA200")
				
				//-- Atualiza solicitacao de compra
				If !Empty(cNumSC)
					SC1->(dbSetOrder(1))					
					If SC1->(dbSeek(xFilial("SC1")+cNumSC+cItSC))					                     
						//-- Bloqueia SC para SIGAGCT
						RecLock("SC1",.F.)   
						SC1->C1_FLAGGCT := "1"
						SC1->(MsUnlock())
					EndIf					
				EndIf
				
				//-- Tratamento para rateio por Centro de Custo
				If lInclui .Or. lAltera
					CN300RatCC(oModel,oModelCNA,oModelCNB)
				EndIf

				//-- Tratamento no Cronograma
				If lInclui .Or. lAltera
					CN300GrvCrg(oModel)
				EndIf

				//-- Adiciona no array de itens inseridos
				If lAltera .And. oModelCNB:IsInserted()
					Aadd(aNewIt,cItPlan)
				EndIf
			ElseIf oModelCNB:IsDeleted()
				//-- Retira quantidade atendida da solicitacao de compra
				If !Empty(cNumSC)
					SC1->(dbSetOrder(1))
					If SC1->(dbSeek(xFilial("SC1")+cNumSC+cItSC))
						RecLock("SC1")
						SC1->C1_FLAGGCT := ""
				  		SC1->(MsUnlock())
					EndIf
				EndIf

				//-- Deleta localizacao fisica
				CN300DelAGW(cContrat,cPlanil,cItPlan)
				
				//-- Exclui o lancamento do SIGAPCO
				PcoDetLan("000354","02","CNTA200",.T.)
				
				//-- Adiciona no array de itens inseridos
				If lAltera
					If Empty(cItsDel)
						cItsDel += "'" + cItPlan + "'"
					Else
						cItsDel += ",'" + cItPlan + "' "
					EndIf
				EndIf
			EndIf
		Next nForIts

		//-- Atualiza valor total do cabecalho
		oModelCNA:SetValue("CNA_VLTOT",nVlrTot)
		oModelCNA:SetValue("CNA_SALDO",nVlrTot)
		
		//-- Atualiza valor da comissao
		If cEspCnt == "2"
			oModelCNA:SetValue("CNA_VLCOMS",nTotComis)
		EndIf			

		//-- Executa o lancamento do SIGAPCO
		PcoDetLan("000354","01","CNTA200")
	ElseIf oModelCNA:IsDeleted()
		//-- Tratamento para os itens da planilha
		For nForIts := 1 to oModelCNB:Length()
			oModelCNB:GoLine(nForIts)
			
			//-- Exclui o lancamento do SIGAPCO
			PcoDetLan("000354","02","CNTA200",.T.)
			 
			//-- Desbloqueia Solicitacao de Compras
			SC1->(dbSetOrder(1))
			If !Empty(oModelCNB:GetValue("CNB_ITEMSC")) .And. SC1->(dbSeek(xFilial("SC1")+oModelCNB:GetValue("CNB_NUMSC")+oModelCNB:GetValue("CNB_ITEMSC")))			
				RecLock("SC1")
				SC1->C1_FLAGGCT := ""
				SC1->(MsUnlock())
			EndIf
			
			//-- Exclui o lancamento do SIGAPCO
			PcoDetLan("000354","02","CNTA200",.T.)
		Next nForIts
		
		//-- Deleta localizacao fisica
		CN300DelAGW(cContrat,cPlanil)

		//-- Exclui a amarracao com o banco de conhecimentos
		MsDocument( "CNA", CNA->( RecNo() ), 2, , 3 ) 

		//-- Executa o lancamento do SIGAPCO
		PcoDetLan("000354","01","CNTA200",.T.)

		//-- Atualiza o valor total do contrato
		nVlrTot := -(oModelCNA:GetValue("CNA_VLTOT"))
	EndIf
	
	nTotCT += nVlrTot
	nVlrTot := 0 
Next nForCab

If nTotCT < 0
	nTotCT := 0
EndIf  

FWRestRows(aSaveLines)
RestArea(aArea)
Return nTotCT

//-------------------------------------------------------------------
/*{Protheus.doc} CN300GrvAGW
Rotina para gravacao dos locais fisicos

@param cContrat Numero do contrato
@param cPlanil 	Numero da planilha
@param lInclui 	Informa se eh operacao de inclusao
@param nOper Numero da operacao (3-Inclusao,4-Alteracao,5-Exclusao)

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/                         	
//-------------------------------------------------------------------
Static Function CN300DelAGW(cContrat,cPlanil,cItem)
Local cKeySeek	 := xFilial("AGW")+cContrat+cPlanil+If(!Empty(cItem),cItem,"")

AGW->(dbSetOrder(2))
AGW->(dbSeek(cKeySeek))
While AGW->(!EOF()) .And. AGW->(AGW_FILIAL+AGW_CONTRA+If(!Empty(cItem),AGW_PLANIL,"")) == cKeySeek 
	RecLock("AGW")
	AGW->(dbDelete())
	AGW->(MsUnLock())
	
	AGW->(dbSkip())
End

Return

//-------------------------------------------------------------------
/*{Protheus.doc} CN300SOLIC
Rotina para importacao de solicitacao de compras

@param lItens	Informa se eh importacao por itens

@author Leandro.Moura
@since 01/10/2013
@version P11.90
*/                         	
//-------------------------------------------------------------------
Static Function CN300Solic(lItens)
Local aArea		:= GetArea()
Local aAreaSC1		:= SC1->( GetArea() )
Local aImpSC		:= {}
Local cEspCnt		:= FwFldGet("CN9_ESPCTR")
Local lOk			:= .T.
Local nCount		:= 0
Local nRecnoSC1	:= 0
Local oModel		:= FWModelActive()
Local oModelCNA 	:= oModel:GetModel("CNADETAIL") 
Local oModelCNB 	:= oModel:GetModel("CNBDETAIL")
Local nLine		:= oModelCNB:GetLine()

Default lItens		:= .F.

//-- Valida especie do contrato
If !(cEspCnt == "1")
	Aviso(STR0090,STR0047,{"OK"})	//-- Apenas contratos de compra podem importar solicitações.
	lOk := .F.
EndIf

//-- Verifica eh contrato de edital
If lOk .And. !Empty(FwFldGet("CN9_CODED"))
	Help(" ",1,"CNT300PLEDT")  //-- O contrato foi gerado por um edital e por isso não se pode excluir planilhas
	lOk := .F.
EndIf 

//-- Verifica se a linha do cabecalho nao esta em branco ou deletada
If lOk .And. (Empty(oModelCNA:GetValue("CNA_FORNEC")) .Or. Empty(oModelCNA:GetValue("CNA_LJFORN")))
	Aviso(STR0090,STR0050,{"OK"})	//-- Preencha os campos do cabeçalho da planilha.
	lOk := .F.
EndIf

If lOk .And. oModelCNA:IsDeleted()
	Aviso(STR0090,STR0051,{"OK"}) //-- A solicitação não pode ser importada pois a planilha está deletada.
	lOk := .F.
EndIf 

//-- Se for imporacao por item, verifica se o produto esta preenchido
If lOk .And. lItens .And. Empty(oModelCNB:GetValue("CNB_PRODUT"))
	Aviso(STR0090,STR0052,{"OK"}) //-- Informe o produto para importar a Solicitação de Compra por item.
	lOk := .F.
EndIf

//-- Chama rotina para selecionar as SC
If lOk
	If !lItens
		aImpSC := CN300ImpSC()
	Else
		aImpSC := CN300ImpIt(oModelCNB:GetValue("CNB_PRODUT"))	
	EndIf
	
	dbSelectArea("SC1")
	For nCount := 1 to Len(aImpSC)
		//-- Posiciona na SC1
		nRecnoSC1 := aImpSC[nCount]
		
		SC1->(dbGoto( nRecnoSC1))
		//-- Chama rotina para adicionar o item na planilha
		CN300AddPrd()
	Next nCount
EndIf

RestArea(aAreaSC1)
RestArea(aArea)
oModelCNB:GoLine(nLine)
Return

//-------------------------------------------------------------------
/*{Protheus.doc} CN300GetPIt
Rotina para retornar os itens da planilha

@author Leandro.Moura
@since 01/10/2013
@version P11.90
*/                         	
//-------------------------------------------------------------------
Static Function CN300GetPIt()
Local aArea		:= GetArea()
Local aItens		:= {}
Local nFor			:= 0
Local oModel		:= FWModelActive()
Local oModelCNB 	:= oModel:GetModel("CNBDETAIL")
Local aSaveLines	:= FWSaveRows()

//-- Verifica se a planilha contem itens
For nFor := 1 To oModelCNB:Length()
	oModelCNB:GoLine(nFor)
	If !Empty(oModelCNB:GetValue("CNB_PRODUT")) .And. !(oModelCNB:IsDeleted())		
		//-- Adiciona itens no array de retorno.
		aAdd(aItens,{ 	oModelCNB:GetValue("CNB_ITEM")		,;		// 1. Item da planilha
						oModelCNB:GetValue("CNB_PRODUT")	,;		// 2. Cod. Produto
						oModelCNB:GetValue("CNB_QUANT")		,;		// 3. Quantidade
						oModelCNB:GetValue("CNB_NUMSC")		,;		// 4. Num. Solic. Compra
						oModelCNB:GetValue("CNB_ITEMSC")	,;		// 5. Item Solic. Compra 
						oModelCNB:nLine						,;		// 6. Num. da linha do item
						oModelCNB:GetValue("CNB_VLUNIT")	,;		// 7. Valor unitario
						oModelCNB:GetValue("CNB_VLDESC")	} )		// 8. Valor do desconto
	EndIf
Next nFor

FWRestRows(aSaveLines)
RestArea(aArea)
Return aItens  

//-------------------------------------------------------------------
/*{Protheus.doc} CN300ImpSC
Rotina para selecionar as SC para importacao

@author Leandro.Moura
@since 01/10/2013
@version P11.90
*/                         	
//-------------------------------------------------------------------
Static Function CN300ImpSC()
Local aArea	 	:= GetArea()
Local aButEnc	 	:= {}
Local aMarca	 	:= {}
Local aCpos	 	:= {}
Local aCampos	 	:= {"C1_OK","C1_NUM","C1_ITEM","C1_PRODUTO","C1_QUANT","C1_QUJE","C1_DESCRI","C1_GRUPCOM"}
Local cCadastro 	:= STR0053	//-- Importar Solicitações de Compras
Local cCampoOk	 	:= "C1_OK"
Local cMarca	 	:= GetMark()
Local lInverte	 	:= .F.
Local nCount     	:= 0
Local nOpcA 	  	:= 0
Local oDlg			:= Nil
Local oMark		:= Nil
Local oMainWnd		:= Nil

//-- Monta os botoes da enchoice passando o filtro para ser restaurado na saida da visualizacao
aButEnc	:=  {	{"PESQUISA",{|| axPesqui()},STR0056 } ,;   					//-- Pesquisar
					{"RELATORIO" ,{|| A110Visual("SC1",RecNo(),2)},STR0057} }   	//-- Visualizar		
								
//-- Monta o Header com os titulos do MsSelect
dbSelectArea("SX3")
dbSetOrder(2)
For nCount	:= 1 to Len(aCampos)
	If MsSeek(aCampos[nCount])
		If AllTrim(aCampos[nCount])=="C1_OK"
			AADD(aCpos,{aCampos[nCount],""," ",X3_PICTURE})
		Else
			AADD(aCpos,{aCampos[nCount],"",AllTrim(X3Titulo()),X3_PICTURE})
		EndIf
	EndIf
Next nCount

dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("SC1")
While  SX3->(!EOF()) .And. SX3->X3_ARQUIVO == "SC1"
	If ( SX3->X3_BROWSE == "S" .And. SX3->X3_CONTEXT <> "V" .And. X3Uso(SX3->X3_USADO) .And. Ascan(aCpos,{|x| Alltrim(x[1]) == Alltrim(SX3->X3_CAMPO)}) == 0)
		aAdd(aCpos,{SX3->X3_CAMPO,"", AllTrim(X3Titulo()),X3_PICTURE})
	EndIf
	
	SX3->(dbSkip())
End

DEFINE MSDIALOG oDlg TITLE cCadastro From 30,30 To 285,600 OF oMainWnd PIXEL
oMark := MsSelect():New("SC1",cCampoOk,"CN200FLAG()",aCpos,@lInverte,@cMarca,{ 17,2,113,285})
oMark:bMark := {|| CN200AddMark(cMarca,@aMarca,cCampoOk,"SC1"),oMark:OBROWSE:Refresh()}
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||(nOpcA:=1),(oDlg:End())},{||oDlg:End()},,aButEnc)

If nOpcA == 0
	aMarca := {}
EndIf

Return aMarca

//-------------------------------------------------------------------
/*{Protheus.doc} CN300ImpIt
Rotina para selecionar as SC para importacao por item

@param cProdut Informa o produto para filtro 

@author Leandro.Moura
@since 01/10/2013
@version P11.90
*/                         	
//------------------------------------------------------------------- 
Static Function CN300ImpIt(cProdut)
Local aArea		:= GetArea()
Local aCampos		:= {"C1_NUM","C1_ITEM","C1_PRODUTO","C1_QUANT","C1_DESCRI"}
Local aSolic		:= {}
Local aHeadCpos	:= {}
Local aSolics		:= {}
Local aSavRec		:= {}
Local aGrupo     	:= UsrGrComp(RetCodUsr())
Local bLine      	:= ""
Local cCadastro 	:= STR0053	//-- Importar Solicitações de Compras
Local cDescr     	:= ""
Local cLine      	:= ""
Local lSolic	 	:= If(SuperGetMv("MV_RESTCOM")=="S",.T.,.F.)
Local nCount		:= 0
Local nSaldo		:= 0
Local nOpcA      	:= 0
Local nTamCot 		:= TamSX3("C1_COTACAO")[1]
Local oOk	     	:= LoadBitMap(GetResources(), "LBOK")
Local oNo		 	:= LoadBitMap(GetResources(), "LBNO")
Local oDlg			:= Nil
Local oQual		:= Nil
Local oMainWnd		:= Nil

//-- Monta o Header com os titulos do MsSelect
aAdd(aHeadCpos,"")
dbSelectArea("SX3")
dbSetOrder(2)
For nCount	:= 1 to Len(aCampos)
	If MsSeek(aCampos[nCount])
		aAdd(aHeadCpos,AllTrim(X3Titulo()))
	EndIf
Next nCount

//-- Filtra solicitacoes de compra conforme produto
BeginSQL Alias "TMPSC1"
	SELECT R_E_C_N_O_ SC1RECNO
	FROM %Table:SC1%
	WHERE %NotDel% AND
		C1_FILIAL = %xFilial:SC1% AND
		C1_PRODUTO = %Exp:cProdut% AND
		C1_QUJE < C1_QUANT AND
		C1_TPOP <> 'P' AND
		C1_TPSC <> '2' AND
		(C1_APROV = ' ' OR C1_APROV = 'L') AND
		(C1_COTACAO = %Exp:Space(nTamCot)% OR C1_COTACAO = %Exp:Replicate("X",nTamCot)%) AND
		C1_FLAGGCT <> '1'
EndSQL

While TMPSC1->(!EOF())
	//-- Posiciona na SC1
	SC1->(dbGoTo(TMPSC1->SC1RECNO))
	If !(lSolic .And. aScan(aGrupo,SC1->C1_GRUPCOM) <= 0) .Or. Empty(SC1->C1_GRUPCOM)
		//-- Calcula saldo do item
		nSaldo	:= SC1->(C1_QUANT - C1_QUJE)
	
		If nSaldo > 0
			aAdd(aSolics,{.F.,SC1->C1_NUM,SC1->C1_ITEM,SC1->C1_PRODUTO,TransForm(nSaldo,PesqPictQt("C1_QUANT")),SC1->C1_DESCRI})
			aAdd(aSavRec,TMPSC1->SC1RECNO) 
		EndIf
	EndIf
	
	TMPSC1->(dbSkip())
End

TMPSC1->(dbCloseArea())

//-- Seleciona descricao do produto
cDescr := Substr( Posicione("SB1",1,xFilial("SB1")+cProdut,"SB1->B1_DESC" ) ,1,15 )

If Len(aSolics) > 0
	//-- Monta dinamicamente o bline do CodeBlock
	cLine := "{Iif(aSolics[oQual:nAt,1],oOk,oNo)"
	For nCount := 2 To Len( aHeadCpos )
		cLine += ",aSolics[oQual:nAT," + AllTrim(Str(nCount)) + "]"
	Next nCount
	cLine += " } "
	
	bLine := &( "{ || " + cLine + " }" )
	
	//-- Monta interface para selecionar a solicitacao de compra
	DEFINE MSDIALOG oDlg FROM 30,30 TO 285,600 TITLE cCadastro OF oMainWnd PIXEL
	
	@ 15,4 Say STR0058 PIXEL //-- Produto
	@ 14,30 MSGET cDescr WHEN .F. PIXEL

	oQual:= TWBrowse():New( 29,4,278,86,,aHeadCpos,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oQual:SetArray(aSolics)
	oQual:bLDblClick := { || aSolics[oQual:nAt,1] := !aSolics[oQual:nAt,1] }
	oQual:bLine := bLine
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||(nOpcA := 1,oDlg:End() ) },{||(nOpcA := 0,oDlg:End())})
	
	If nOpcA == 1
		//-- Verifica as solicitacoes selecionadas
		For nCount := 1 to Len(aSolics)		    
			If aSolics[nCount,1]
				//-- Adiciona recno da SC1 no array de retorno
				aAdd(aSolic,aSavRec[nCount])			
			EndIf
		Next nCount
	EndIf
Else
	Aviso(STR0090,STR0059,{"OK"})	//-- Nao ha itens em aberto para o produto selecionado.
EndIf

RestArea(aArea)
Return aSolic

//-------------------------------------------------------------------
/*{Protheus.doc} CN300AddPrd
Rotina para adicionar o item na planilha

@author Leandro.Moura
@since 01/10/2013
@version P11.90
*/                         	
//------------------------------------------------------------------- 
Static Function CN300AddPrd()
Local aArea		:= GetArea()
Local aGrupo     	:= UsrGrComp(RetCodUsr())
Local aItens		:= {}
Local aCTBEnt		:= CTBEntArr()
Local cItem		:= ""
Local cCpoPre    	:= If(SuperGetMV("MV_CNPRECO",.F.,.T.),"B1_UPRC","B1_CUSTD")
Local lSolic		:= If(SuperGetMV("MV_RESTCOM",.F.,"N") == "S",.T.,.F.)   
Local nPosSC		:= 0
Local nCount		:= 0
Local nNewLine		:= 0
Local nVlrUnit		:= 0
Local oModel		:= FWModelActive()
Local oModelCNB 	:= oModel:GetModel("CNBDETAIL")

If !(lSolic .And. aScan(aGrupo,SC1->C1_GRUPCOM) <= 0) .Or. Empty(SC1->C1_GRUPCOM)
	//-- Verifica se o item ja foi adicionado a planilha
	nPosSC := MTFindMVC(oModelCNB,{{"CNB_NUMSC",SC1->C1_NUM},{"CNB_ITEMSC",SC1->C1_ITEM}})
	
	//-- Caso a linha nao esteja em branco, adiciona uma linha
	If nPosSC == 0 .And. !Empty(oModelCNB:GetValue("CNB_PRODUT")) .And. !Empty(oModelCNB:GetValue("CNB_QUANT"))
		cItem := Soma1(oModelCNB:GetValue("CNB_ITEM",oModelCNB:Length())) 
		nNewLine := oModelCNB:AddLine()
		oModelCNB:GoLine(nNewLine)
		
		oModelCNB:SetValue("CNB_ITEM",cItem)
	ElseIf nPosSC > 0
		//-- Posiciona na linha do item na planilha
		oModelCNB:GoLine(nPosSC)
	EndIf

	//-- Preenche os campos da grid
	nVlrUnit := Posicione("SB1",1,xFilial("SB1")+SC1->C1_PRODUTO,cCpoPre)
	                    
	oModelCNB:SetValue("CNB_QUANT",SC1->(C1_QUANT - C1_QUJE))
	oModelCNB:SetValue("CNB_PRODUT"	,SC1->C1_PRODUTO)
	oModelCNB:SetValue("CNB_NUMSC",SC1->C1_NUM)
	oModelCNB:SetValue("CNB_ITEMSC",SC1->C1_ITEM)
	oModelCNB:SetValue("CNB_QTDSOL",SC1->(C1_QUANT - C1_QUJE))
	oModelCNB:SetValue("CNB_DESCRI",SC1->C1_DESCRI)
	oModelCNB:SetValue("CNB_UM",SC1->C1_UM)
	oModelCNB:SetValue("CNB_VLUNIT",nVlrUnit)

	For nCount := 1 To Len(aCTBEnt)
		//-- Adiciona valor nas entidades contabeis
		If CNB->(FieldPos("CNB_EC" +aCTBEnt[nCount] +"CR")) > 0 .And. SC1->(FieldPos("C1_EC" +aCTBEnt[nCount] +"CR")) > 0
			oModelCNB:SetValue("CNB_EC" +aCTBEnt[nCount] +"CR",SC1->&("C1_EC" +aCTBEnt[nCount] +"CR"))
		EndIf
		If CNB->(FieldPos("CNB_EC" +aCTBEnt[nCount] +"DB")) > 0 .And. SC1->(FieldPos("C1_EC" +aCTBEnt[nCount] +"DB")) > 0
			oModelCNB:SetValue("CNB_EC" +aCTBEnt[nCount] +"DB",SC1->&("C1_EC" +aCTBEnt[nCount] +"DB"))
		EndIf
	Next nCount
	
	oModelCNB:AddLine()
	oModelCNB:DeleteLine(.T.,.T.)
EndIf

RestArea(aArea)
Return

//-------------------------------------------------------------------
/*{Protheus.doc}CNTA300xEdt()
Rotina para geração do Contrato a partir do Edital

@author Matheus Lando Raimundo
@since 30/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CNTA300xEdt(oModel200,oModel300,cCodFor,cLoja,lLote,cLote,aFilsEnv)
Local cItPla		:= Replicate("0", (TamSx3('CNA_NUMERO')[1]))
Local cItCNB		:= Replicate("0", (TamSx3('CNB_ITEM')[1]))
Local oCN9Master	:= oModel300:GetModel('CN9MASTER')
Local cCodEdt		:= oModel200:GetModel('CO1MASTER'):GetValue('CO1_CODEDT')
Local cNumPro		:= oModel200:GetModel('CO1MASTER'):GetValue('CO1_NUMPRO')
Local cRevisa		:= oModel200:GetModel('CO1MASTER'):GetValue('CO1_REVISA')
Local nLinhaPla	:= 0
Local lVenda		:= oModel200:GetModel('CO1MASTER'):GetValue('CO1_GERDOC') == "2"
Local lSrp 		:= oModel200:GetValue('CO1MASTER','CO1_SRP') == '1'

oCN9Master:SetValue('CN9_ESPCTR',If(!lVenda,'1','2'))
oCN9Master:SetValue('CN9_DTINIC',dDataBase)
oCN9Master:SetValue('CN9_UNVIGE','4')
oCN9Master:SetValue('CN9_CODED',cCodEdt)
oCN9Master:SetValue('CN9_NUMPR',cNumPro)

CNTA300BlMd(oModel300:GetModel('CNBDETAIL'),.F.)
CNTA300BlMd(oModel300:GetModel('CNZDETAIL'),.F.)
CNTA300BlMd(oModel300:GetModel('CNCDETAIL'),.F.)


If !lSrp
//Função que cria os itens das planilhas com os produtos das SC's.
	If CNTA300Itns(oModel300, cCodEdt, cNumPro, cRevisa, cCodFor, cLoja ,@cItPla, lLote, cLote)
	//Função que cria os itens das planilhas com as sobras das quantidades.
		nLinhaPla := CNTA300Rst(oModel300,cCodEdt,cNumPro,cRevisa,cCodFor,cLoja,@cItPla,@cItCNB,@aFilsEnv,lLote,cLote)		
	EndIf	 	
EndIf	

//Função que cria os itens das planilhas para os produtos sem SC's.
CNTA300Pss(oModel300,cCodEdt,cNumPro,cRevisa,cCodFor,cLoja,@cItPla,@cItCNB,@aFilsEnv,lLote,cLote,nLinhaPla,lVenda,oModel200)

CNTA300BlMd(oModel300:GetModel('CNBDETAIL'),.T.,.T.)
CNTA300BlMd(oModel300:GetModel('CNZDETAIL'),.T.)
CNTA300BlMd(oModel300:GetModel('CNCDETAIL'),.T.)
CNTA300BlMd(oModel300:GetModel('CNADETAIL'),.T.,.T.)

Return

//-------------------------------------------------------------------
/*{Protheus.doc}CNTA300Itns()
Rotina para carga das planilhas dos produtos que possuem SC's

@author Matheus Lando Raimundo
@since 30/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CNTA300Itns(oModel,cCodEdt,cNumPro,cRevisa,cCodFor,cLoja,cItPla,lLote,cLote)
Local aFils		:= {}
Local oCNADetail	:= oModel:GetModel("CNADETAIL")
Local oCPDDetail	:= oModel:GetModel("CPDDETAIL") 
Local oCNBDetail	:= oModel:GetModel("CNBDETAIL")
Local oCNCDetail	:= oModel:GetModel("CNCDETAIL")
Local oCNZDetail	:= oModel:GetModel("CNZDETAIL")
Local cAliasCP4	:= GetNextAlias()
Local cItemRat		:= Replicate("0", (TamSx3('CNZ_ITEM')[1]))
Local cItem		:= Replicate("0", (TamSx3('CNB_ITEM')[1]))
Local lRateio		:= .F.
Local cSeekCNZ		:= ""
Local cRelacao		:= ""
Local cTpPla		:= SuperGetMV("MV_TPPLA", .T., "")
Local lRet			:= .F.
Local aRetorno		:= aR()
Local nQuant		:= 0
Local nPosNCtr		:= 0
Local cReman		:= ''

If lLote
	cRelacao := '% AND CP4.CP4_LOTE = CO3.CO3_LOTE%'  
Else
	cRelacao := '% AND CP4.CP4_CODPRO = CO3.CO3_CODPRO%'
	cLote     := '%(' + "'" + CriaVar('CO2_LOTE', .F.) +  "'" + ')%' 
EndIf

If CO1->CO1_REMAN
	cReman := 	" AND CO2.CO2_REMAN = 'T'"
EndIf
cReman := '%'+cReman+'%'	

BeginSQL Alias cAliasCP4

	SELECT SC1.C1_FILENT, C1_PRODUTO, SC1.C1_UM, SC1.C1_NUM, SC1.C1_ITEM, CO3.CO3_VLUNIT, SUM(SC1.C1_QUANT) C1_QUANT,
			SC1.C1_RATEIO, SC1.C1_CC, SC1.C1_CLVL, SC1.C1_CONTA, SC1.C1_ITEMCTA, CO2.CO2_ITEM	, CP6.CP6_PRCUN, CO3.CO3_LOTE
	FROM %table:CP4% CP4	
		
		INNER JOIN %table:SC1% SC1 ON CP4.CP4_FILIAL = %xFilial:CP4% 
								    	  AND CP4.CP4_NUMSC  = SC1.C1_NUM 
								    	  AND CP4.CP4_ITEMSC = SC1.C1_ITEM
		
		INNER JOIN %table:CO2% CO2 ON CP4.CP4_FILIAL      = CO2.CO2_FILIAL 
										  AND CP4.CP4_CODEDT = CO2.CO2_CODEDT 
								          AND CP4.CP4_NUMPRO = CO2.CO2_NUMPRO   
								          AND CP4.CP4_REVISA = CO2.CO2_REVISA  
								    	  AND CP4.CP4_CODPRO = CO2.CO2_CODPRO
								    	  AND CP4.CP4_LOTE   = CO2.CO2_LOTE  
		
		INNER JOIN %table:CO3% CO3 ON CP4.CP4_FILIAL      = CO3.CO3_FILIAL 
	    								  AND CP4.CP4_CODEDT = CO3.CO3_CODEDT
										  AND CP4.CP4_NUMPRO = CO3.CO3_NUMPRO  
										  AND CP4.CP4_REVISA = CO3.CO3_REVISA 									    	  									    
								    	  %exp:cRelacao%
								    									    											       			
		LEFT JOIN %table:CP6% CP6  ON CP4.CP4_FILIAL       = CP6.CP6_FILIAL
										  AND CP4.CP4_CODEDT  = CP6.CP6_CODEDT
										  AND CP4.CP4_NUMPRO  = CP6.CP6_NUMPRO
										  AND CP4.CP4_REVISA  = CP6.CP6_REVISA
										  AND CP4.CP4_LOTE    = CP6.CP6_LOTE				
										  AND CP4.CP4_CODPRO  = CP6.CP6_CODPRO
										  AND CP6.%NotDel%			
										  										    											       		
	WHERE CP4.CP4_FILIAL  = %xfilial:CP4%
		AND CP4.CP4_CODEDT = %exp:cCodEdt%
		AND CP4.CP4_NUMPRO = %exp:cNumPro% 		
		AND CP4.CP4_REVISA = %exp:cRevisa%		
		AND CP4.CP4_LOTE   IN %exp:cLote%		
		AND CO3.CO3_CODIGO = %exp:cCodFor%
		AND CO3.CO3_LOJA   = %exp:cLoja%
		AND CO3.CO3_STATUS = '5'
		AND CP4.%NotDel%
		AND SC1.%NotDel%
		AND CO2.%NotDel%
		AND CO3.%NotDel%		
				
	GROUP BY SC1.C1_FILENT, C1_PRODUTO, SC1.C1_UM, CO2.CO2_QUANT , CO3.CO3_VLUNIT, SC1.C1_NUM, SC1.C1_ITEM,
			  SC1.C1_RATEIO, SC1.C1_CC, SC1.C1_CLVL, SC1.C1_CONTA, SC1.C1_ITEMCTA, CO2.CO2_ITEM , CP6.CP6_PRCUN, CO3.CO3_LOTE  	 	  	 
	ORDER BY SC1.C1_FILENT
							 
EndSql

lRet := (cAliasCP4)->(!EOF())

While (cAliasCP4)->(!EOF())
	//Caso o produto esteja vinculado a uma SC.
	If aScan(aFils,(cAliasCP4)->C1_FILENT) == 0		
		cItem := Replicate("0",(TamSx3('CNB_ITEM')[1]))
								
		If cItPla <> Replicate("0",(TamSx3('CNA_NUMERO')[1]))
			oCNADetail:AddLine()
		EndIf			
				
		cItPla := Soma1(cItPla)
				
		//-- Carrega dados da Planilha
		oCNADetail:SetValue('CNA_FORNEC',oCNCDetail:GetValue('CNC_CODIGO'))
		oCNADetail:SetValue('CNA_LJFORN',oCNCDetail:GetValue('CNC_LOJA'))	
		oCNADetail:SetValue('CNA_TIPPLA',cTpPla)		
		oCNADetail:SetValue('CNA_NUMERO',cItPla)		
		oCNADetail:SetValue('CNA_DTINI',dDataBase)
										     		 			
		//-- Carrega filial autorizada
		If !Empty(oCPDDetail:GetValue('CPD_FILAUT'))
			oCPDDetail:AddLine()					
		EndIf
		oCPDDetail:SetValue('CPD_FILAUT',(cAliasCP4)->C1_FILENT)
		oCPDDetail:SetValue('CPD_NUMPLA',cItPla)			
		aAdd(aFils, (cAliasCP4)->C1_FILENT)
	EndIf
			
	If cItem <> Replicate("0", (TamSx3('CNB_ITEM')[1]))
		oCNBDetail:AddLine()	
	EndIf			
				
	//-- Carrega Itens da planilha
	cItem := Soma1(cItem)
	oCNBDetail:SetValue('CNB_ITEM',cItem)
	oCNBDetail:SetValue('CNB_PRODUT',(cAliasCP4)->C1_PRODUTO)		
	oCNBDetail:SetValue('CNB_GCPIT',(cAliasCP4)->CO2_ITEM)
	oCNBDetail:SetValue('CNB_GCPLT',(cAliasCP4)->CO3_LOTE)			
	aRetorno := aR()
	nPosNCtr := aScan(aRetorno,{|x| x[2] + x[8] == (cAliasCO2)->CO2_CODPRO + (cAliasCO2)->CO3_LOTE })
	If CO1->CO1_REMAN .And. nPosNCtr > 0
		nQuant := aRetorno[nPosNCtr,3]
		oCNBDetail:SetValue('CNB_QUANT',nQuant)
	Else
		oCNBDetail:SetValue('CNB_QUANT',(cAliasCP4)->C1_QUANT)
	EndIf
	oCNBDetail:SetValue('CNB_NUMSC',(cAliasCP4)->C1_NUM)
	oCNBDetail:SetValue('CNB_ITEMSC',(cAliasCP4)->C1_ITEM)
	
	If !lLote
		oCNBDetail:SetValue('CNB_VLUNIT', (cAliasCP4)->CO3_VLUNIT)
		oCNBDetail:SetValue('CNB_VLTOTR', (cAliasCP4)->CO3_VLUNIT * oCNBDetail:GetValue('CNB_QUANT'))
	Else
		oCNBDetail:SetValue('CNB_VLUNIT', (cAliasCP4)->CP6_PRCUN)
		oCNBDetail:SetValue('CNB_VLTOTR', (cAliasCP4)->CP6_PRCUN * oCNBDetail:GetValue('CNB_QUANT'))				
	EndIf
	
	//Verifica se possui rateio, caso sim alimenta o model "CNZ".
	SCX->(DbSetOrder(1))
	lRateio := SCX->(dbSeek(cSeekCNZ := xFilial("SCX")+(cAliasCP4)->(C1_NUM+C1_ITEM)))
				
	If lRateio
		cItemRat := Replicate("0", (TamSx3('CNZ_ITEM')[1]))

		While SCX->(!Eof()) .And. SCX->(CX_FILIAL+CX_SOLICIT+CX_ITEMSOL) == cSeekCNZ 
			If cItemRat <> Replicate("0", (TamSx3('CNZ_ITEM')[1]))
				oCNZDetail:AddLine()		
			EndIf
		
			cItemRat := Soma1(cItemRat)		
			oCNZDetail:SetValue('CNZ_ITEM',cItemRat)
			oCNZDetail:SetValue('CNZ_PERC',SCX->CX_PERC)
			oCNZDetail:SetValue('CNZ_CC',SCX->CX_CC)		
			oCNZDetail:SetValue('CNZ_CONTA',SCX->CX_CONTA)
			oCNZDetail:SetValue('CNZ_ITEMCT',SCX->CX_ITEMCTA)
			oCNZDetail:SetValue('CNZ_CLVL',SCX->CX_CLVL)
			SCX->(dbSkip())			
		End			
	Else
		oCNBDetail:SetValue('CNB_CC',(cAliasCP4)->C1_CC)
		oCNBDetail:SetValue('CNB_CLVL',(cAliasCP4)->C1_CLVL)		
		oCNBDetail:SetValue('CNB_CONTA',(cAliasCP4)->C1_CONTA)
		oCNBDetail:SetValue('CNB_ITEMCT',(cAliasCP4)->C1_ITEMCTA)																											
	EndIf
	(cAliasCP4)->(dbSkip())
End

oCNADetail:GoLine(1)
oCPDDetail:GoLine(1)  
oCNBDetail:GoLine(1) 
oCNCDetail:GoLine(1) 
oCNZDetail:GoLine(1) 

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc}CNTA300Rst()
Rotina para carga dos itens das planilhas referente a sobra 
das quantidades do Edital e das Solicitações de Compra

@author Matheus Lando Raimundo
@since 30/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CNTA300Rst(oModel,cCodEdt,cNumPro,cRevisa,cCodFor,cLoja,cItPla,cItemCNB,aFils,lLote,cLote)
Local oCNADetail	:= oModel:GetModel("CNADETAIL")
Local oCPDDetail	:= oModel:GetModel("CPDDETAIL")
Local oCNBDetail	:= oModel:GetModel("CNBDETAIL")
Local oCNCDetail	:= oModel:GetModel("CNCDETAIL")
Local cAliasCP4	:= GetNextAlias()
Local nI			:= 0
Local cTpPla		:= SuperGetMV("MV_TPPLA", .T., "")
Local nLinhaPla	:= 0
Local aRetorno		:= aR()
Local nQuant		:= 0
Local nPosNCtr		:= 0
Local cReman		:= ""

If aScan(aFils, cFilAnt) == 0 
	aAdd(aFils,cFilAnt)
EndIf	

If lLote
	cRelacao := '% AND CP4.CP4_LOTE = CO3.CO3_LOTE%'  
Else
	cRelacao := '% AND CP4.CP4_CODPRO = CO3.CO3_CODPRO%'
	cLote     := '%(' + "'" + CriaVar('CO2_LOTE', .F.) +  "'" + ')%' 
EndIf

If CO1->CO1_REMAN
	cReman := 	" AND CO2.CO2_REMAN = 'T'"
EndIf
cReman := '%'+cReman+'%'
	
BeginSQL Alias cAliasCP4
SELECT SC1.C1_PRODUTO, CO2.CO2_QUANT - SUM(SC1.C1_QUANT) QUANT, CO3.CO3_VLUNIT, CO2.CO2_ITEM, CP6.CP6_PRCUN, CO3.CO3_LOTE
	 FROM %table:CP4% CP4
		
		INNER JOIN %table:SC1% SC1 ON CP4.CP4_FILIAL      = %xFilial:CP4%
										  AND CP4.CP4_NUMSC  = SC1.C1_NUM 
										  AND CP4.CP4_ITEMSC = SC1.C1_ITEM
												
		INNER JOIN %table:CO2% CO2 ON CP4.CP4_FILIAL 	   = CO2.CO2_FILIAL  
										  AND CP4.CP4_CODEDT = CO2.CO2_CODEDT 
								      	  AND CP4.CP4_NUMPRO = CO2.CO2_NUMPRO   
								      	  AND CP4.CP4_REVISA = CO2.CO2_REVISA  
										  AND CP4.CP4_CODPRO = CO2.CO2_CODPRO 								 
										  AND CP4.CP4_LOTE   = CO2.CO2_LOTE
										  
	    INNER JOIN %table:CO3% CO3 ON CP4.CP4_FILIAL      = CO3.CO3_FILIAL 
	    								  AND CP4.CP4_CODEDT = CO3.CO3_CODEDT
										  AND CP4.CP4_NUMPRO = CO3.CO3_NUMPRO  
										  AND CP4.CP4_REVISA = CO3.CO3_REVISA 	
								    	 %exp:cRelacao%						    								    
										    								    
		LEFT JOIN %table:CP6% CP6 ON CP4.CP4_FILIAL	   = CP6.CP6_FILIAL
									     AND CP4.CP4_CODEDT   = CP6.CP6_CODEDT
										 AND CP4.CP4_NUMPRO   = CP6.CP6_NUMPRO
										 AND CP4.CP4_REVISA   = CP6.CP6_REVISA
										 AND CP4.CP4_LOTE     = CP6.CP6_LOTE
										 AND CP4.CP4_CODPRO   = CP6.CP6_CODPRO
										 AND CP6.%NotDel%										    			    								    
										       					 											
	WHERE CP4.CP4_FILIAL  = %xfilial:CP4%
		AND CP4.CP4_CODEDT = %exp:cCodEdt%
		AND CP4.CP4_NUMPRO = %exp:cNumPro%   			
		AND CP4.CP4_REVISA = %exp:cRevisa%	   			
		AND CP4.CP4_LOTE IN %exp:cLote%
		AND CO3.CO3_CODIGO = %exp:cCodFor%
		AND CO3.CO3_LOJA   = %exp:cLoja%
		AND CO3.CO3_STATUS = '5'												
	    AND CP4.%NotDel%
		AND SC1.%NotDel%
		AND CO2.%NotDel%
		AND CO3.%NotDel%
														
	GROUP BY SC1.C1_PRODUTO, CO2.CO2_QUANT ,CO3.CO3_VLUNIT, CO2.CO2_ITEM, CP6.CP6_PRCUN, CO3.CO3_LOTE
	HAVING CO2.CO2_QUANT - SUM(SC1.C1_QUANT) > 0
	
EndSql

If !(cAliasCP4)->(Eof())
	//-- Carrega dados da Planilha
	If cItPla <> Replicate("0", (TamSx3('CNA_NUMERO')[1]))
		nLinhaPla := oCNADetail:AddLine()
	Else
		nLinhaPla := 1		
	EndIf			
			
	cItPla := Soma1(cItPla)
	oCNADetail:SetValue('CNA_FORNEC',oCNCDetail:GetValue('CNC_CODIGO'))
	oCNADetail:SetValue('CNA_LJFORN',oCNCDetail:GetValue('CNC_LOJA'))	
	oCNADetail:SetValue('CNA_TIPPLA',cTpPla)
	oCNADetail:SetValue('CNA_NUMERO',cItPla)		
	oCNADetail:SetValue('CNA_DTINI',dDataBase)
	
	//-- Carrega todas as filiais autorizadas
	For nI := 1 To Len(aFils)
		If !Empty(oCPDDetail:GetValue('CPD_FILAUT'))
			oCPDDetail:AddLine()
		EndIf
		oCPDDetail:SetValue('CPD_FILAUT',aFils[nI])						
		oCPDDetail:SetValue('CPD_NUMPLA',cItPla)						
	Next nI
	
	While (cAliasCP4)->(!Eof())
		If 	cItemCNB <> Replicate("0",(TamSx3('CNB_ITEM')[1]))
			oCNBDetail:AddLine()	
		EndIf			
		 
		cItemCNB := Soma1(cItemCNB)
		oCNBDetail:SetValue('CNB_ITEM',cItemCNB)
		oCNBDetail:SetValue('CNB_PRODUT',(cAliasCP4)->C1_PRODUTO)		
		oCNBDetail:SetValue('CNB_GCPIT',(cAliasCP4)->CO2_ITEM)
		oCNBDetail:SetValue('CNB_GCPLT',(cAliasCP4)->CO3_LOTE)
		
		aRetorno := aR()
		nPosNCtr := aScan(aRetorno,{|x| x[2] + x[8] == (cAliasCO2)->CO2_CODPRO + (cAliasCO2)->CO3_LOTE })
		If CO1->CO1_REMAN .And. nPosNCtr > 0
			nQuant := aRetorno[nPosNCtr,3]
			oCNBDetail:SetValue('CNB_QUANT',nQuant)			
		Else
			oCNBDetail:SetValue('CNB_QUANT',(cAliasCP4)->QUANT)
		EndIf
		
		If !lLote
			oCNBDetail:SetValue('CNB_VLUNIT',(cAliasCP4)->CO3_VLUNIT)
			oCNBDetail:SetValue('CNB_VLTOTR',(cAliasCP4)->CO3_VLUNIT * oCNBDetail:GetValue('CNB_QUANT'))
		Else
			oCNBDetail:SetValue('CNB_VLUNIT',(cAliasCP4)->CP6_PRCUN)
			oCNBDetail:SetValue('CNB_VLTOTR',(cAliasCP4)->CP6_PRCUN * oCNBDetail:GetValue('CNB_QUANT'))				
		EndIf
		(cAliasCP4)->(dbSkip())
	End
EndIf	

oCNADetail:GoLine(1)
oCPDDetail:GoLine(1)
oCNBDetail:GoLine(1)	
	
Return nLinhaPla

//-------------------------------------------------------------------
/*{Protheus.doc}CNTA300Pss()
Rotina para carga dos itens das planilhas dos produtos sem SC's

@author Matheus Lando Raimundo
@since 30/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CNTA300Pss(oModel,cCodEdt,cNumPro,cRevisa,cCodFor,cLoja,cItPla,cItemCNB,aFils,lLote,cLote,nLinhaPla,lVenda,oModel200)		  
Local oCNADetail	:= oModel:GetModel("CNADETAIL")
Local oCPDDetail	:= oModel:GetModel("CPDDETAIL")
Local oCNBDetail	:= oModel:GetModel("CNBDETAIL")
Local oCNCDetail	:= oModel:GetModel("CNCDETAIL")
Local nI			:= 0
Local nI2			:= 0
Local nX			:= 0
Local nY 			:= 0
Local cAliasCO2	:= GetNextAlias()
Local cTpPla		:= SuperGetMV("MV_TPPLA", .T., "")
Local aRetorno		:= aR()
Local nQuant		:= 0
Local nPosNCtr		:= 0
Local cReman		:= ""
Local aProds 		:= {}
Local lSrp 		:= 	oModel200 <> Nil .And. oModel200:GetValue('CO1MASTER','CO1_SRP') == '1'

Default oModel200 := Nil

//-- Caso esteja gerando o contrato pela Ata filtra somente os produtos selecionados na tela de manutenção do saldo.
If lSrp 
	For nX := 1 to oModel200:GetModel("CPIDETAIL"):Length()
		oModel200:GetModel("CPIDETAIL"):Goline(nX)
		If oModel200:GetModel("CPHMASTER"):GetValue("CPH_CODORG") == oModel200:GetModel("CPIDETAIL"):GetValue("CPI_CODORG") //-- Somente orgao Gerenciador
			For nY := 1 To oModel200:GetModel("CPEDETAIL"):Length()
				oModel200:GetModel("CPEDETAIL"):GoLine(nY)
				If oModel200:GetModel("CPEDETAIL"):GetValue('CPE_TIPDOC') == '1' .And. oModel200:GetModel("CPEDETAIL"):GetValue('CPE_OK') 										
					If Ascan(aProds, oModel200:GetModel("CPIDETAIL"):GetValue('CPI_CODPRO')) == 0 
						Aadd(aProds, oModel200:GetModel("CPIDETAIL"):GetValue('CPI_CODPRO'))
					EndIf																	
				EndIf			
			Next nY
		EndIf		
	Next nX		
EndIf

Default lVenda		:= .F.

If aScan(aFils, cFilAnt) == 0 
	aAdd(aFils, cFilAnt)
EndIf	

If lLote 
	cRelacao := '% AND CO2.CO2_LOTE = CO3.CO3_LOTE%'  
Else
	cRelacao := '% AND CO2.CO2_CODPRO = CO3.CO3_CODPRO%'
	cLote     := '%(' + "'" + CriaVar('CO2_LOTE', .F.) +  "'" + ')%' 
EndIf

If CO1->CO1_REMAN
	cReman := 	" AND CO2.CO2_REMAN = 'T'"
EndIf
cReman := '%'+cReman+'%'

BeginSQL Alias cAliasCO2

SELECT CO2.CO2_CODPRO, SB1.B1_UM, CO2.CO2_QUANT, CO3.CO3_VLUNIT, CO2.CO2_ITEM, CP6.CP6_PRCUN, CO3.CO3_LOTE  
	FROM %table:CO2% CO2
		
		INNER JOIN %table:SB1% SB1 ON SB1.B1_FILIAL       = %xFilial:SB1% 
									  	  AND CO2.CO2_CODPRO = SB1.B1_COD
		
		INNER JOIN %table:CO3% CO3 ON CO2.CO2_FILIAL      = CO3.CO3_FILIAL  
									  	  AND CO2.CO2_CODEDT = CO3.CO3_CODEDT 
										  AND CO2.CO2_NUMPRO = CO3.CO3_NUMPRO  
										  AND CO2.CO2_REVISA = CO3.CO3_REVISA 	
								    	  %exp:cRelacao%								    							    
										       					 								
		LEFT JOIN %table:CP6% CP6  ON CO2.CO2_FILIAL       = CP6.CP6_FILIAL
										  AND CO2.CO2_CODEDT  = CP6.CP6_CODEDT
										  AND CO2.CO2_NUMPRO  = CP6.CP6_NUMPRO
										  AND CO2.CO2_REVISA  = CP6.CP6_REVISA
										  AND CO2.CO2_LOTE    = CP6.CP6_LOTE				
										  AND CO2.CO2_CODPRO  = CP6.CP6_CODPRO
										  AND CP6.%NotDel%			
				    									    							    										       					 							
	WHERE CO2.CO2_FILIAL  = %xfilial:CO2%
		AND CO2.CO2_CODEDT = %exp:cCodEdt%
		AND CO2.CO2_NUMPRO = %exp:cNumPro%
		AND CO2.CO2_REVISA = %exp:cRevisa%
		AND CO3.CO3_CODIGO = %exp:cCodFor%
		AND CO3.CO3_LOJA   = %exp:cLoja%
		AND CO3.CO3_STATUS = '5'
		AND CO2.CO2_LOTE   IN %exp:cLote%
		AND CO2.%NotDel%
		AND SB1.%NotDel%
		AND CO3.%NotDel%
		%exp:cReman%
		AND NOT EXISTS (SELECT 1 FROM %table:CP4% CP4 WHERE CP4.CP4_FILIAL = CO2.CO2_FILIAL 
													   AND CP4.CP4_CODEDT   = CO2.CO2_CODEDT
													   AND CP4.CP4_CODPRO   = CO2.CO2_CODPRO
													   AND CP4.CP4_REVISA   = CO2.CO2_REVISA
													   AND CP4.CP4_NUMPRO   = CO2.CO2_NUMPRO
													   AND CP4.CP4_LOTE     IN %exp:cLote%
													   AND CP4.%NotDel%)
EndSql

If !(cAliasCO2)->(Eof())		
	//-- Carrega dados da Planilha
	If nLinhaPla == 0
		If cItPla <> Replicate("0", (TamSx3('CNA_NUMERO')[1]))
			oCNADetail:AddLine()
		EndIf									
		cItPla := Soma1(cItPla)
		If lVenda
			oCNADetail:SetValue('CNA_CLIENT', oCNCDetail:GetValue('CNC_CLIENT'))
			oCNADetail:SetValue('CNA_LOJACL', oCNCDetail:GetValue('CNC_LOJACL'))
		Else
			oCNADetail:SetValue('CNA_FORNEC',oCNCDetail:GetValue('CNC_CODIGO'))
			oCNADetail:SetValue('CNA_LJFORN',oCNCDetail:GetValue('CNC_LOJA'))
		EndIf	
		oCNADetail:SetValue('CNA_TIPPLA',cTpPla)	
		oCNADetail:SetValue('CNA_NUMERO',cItPla)		
		oCNADetail:SetValue('CNA_DTINI',dDataBase)
		
		//-- Carrega todas as filiais autorizadas
		For nI := 1 To Len(aFils)
			If !Empty(oCPDDetail:GetValue('CPD_FILAUT'))
				oCPDDetail:AddLine()
			EndIf
			oCPDDetail:SetValue('CPD_FILAUT', aFils[nI])						
			oCPDDetail:SetValue('CPD_NUMPLA', cItPla)						
		Next nI
	Else
		//-- Posiciona na ultima planilha inclusa.
		oCNADetail:GoLine(nLinhaPla)				
	EndIf
	
	
	While (cAliasCO2)->(!Eof())
		If Len(aProds) == 0 .Or. Ascan(aProds, (cAliasCO2)->CO2_CODPRO) > 0
			If 	cItemCNB <> Replicate("0",(TamSx3('CNB_ITEM')[1])) 
				oCNBDetail:AddLine()	
			EndIf			
			cItemCNB := Soma1(cItemCNB)
			oCNBDetail:SetValue('CNB_ITEM',cItemCNB)
			oCNBDetail:SetValue('CNB_PRODUT',(cAliasCO2)->CO2_CODPRO)		
			oCNBDetail:SetValue('CNB_GCPIT',(cAliasCO2)->CO2_ITEM)
			oCNBDetail:SetValue('CNB_GCPLT',(cAliasCO2)->CO3_LOTE)		
			aRetorno := aR()
			nPosNCtr := aScan(aRetorno,{|x| x[2] + x[8] == (cAliasCO2)->CO2_CODPRO + (cAliasCO2)->CO3_LOTE })
			If CO1->CO1_REMAN .And. nPosNCtr > 0
				nQuant := aRetorno[nPosNCtr,3]
				oCNBDetail:SetValue('CNB_QUANT',nQuant)			
				ElseIf lSrp
					oCNBDetail:SetValue('CNB_QUANT',A320GetQtC(oModel200, (cAliasCO2)->CO2_CODPRO))											
				Else
					oCNBDetail:SetValue('CNB_QUANT',(cAliasCO2)->CO2_QUANT)
				EndIf
			If !lLote
				oCNBDetail:SetValue('CNB_VLUNIT',(cAliasCO2)->CO3_VLUNIT)
				oCNBDetail:SetValue('CNB_VLTOTR',(cAliasCO2)->CO3_VLUNIT * oCNBDetail:GetValue('CNB_QUANT'))
			Else
				oCNBDetail:SetValue('CNB_VLUNIT',(cAliasCO2)->CP6_PRCUN)
				oCNBDetail:SetValue('CNB_VLTOTR',(cAliasCO2)->CP6_PRCUN * oCNBDetail:GetValue('CNB_QUANT'))				
			EndIf																				
		EndIf																	
		(cAliasCO2)->(dbSkip())
	End
EndIf	

oCNADetail:GoLine(1)
oCPDDetail:GoLine(1)
oCNBDetail:GoLine(1)	
	
Return Nil
//-------------------------------------------------------------------
/*{Protheus.doc}CN300VlDAss()
Valida data de assinatura 

@author Aecio Ferreira Gomes
@since 03/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300VlDAss(dDataAssi,dDataInic)
Local lRet			:= .T.             
Local lValidAss	:= GetNewPar("MV_CNVLASS","S") == "S"  

DEFAULT dDataAssi:= FwFldGet("CN9_DTASSI")
DEFAULT dDataInic:= FwFldGet("CN9_DTINIC")

If lValidAss
	If !Empty(dDataInic)
		lRet := (dDataAssi >= dDataInic)
	EndIf
	
	If !lRet
		Help(" ",1,"CNTA300ASS") //-- Data de assinatura deve ser maior que a data de inicio.
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300PedC
Rotina para importacao de pedido de compra para planilha

@author Leandro.Moura
@since 01/10/2013
@version P11.90
*/                         	
//------------------------------------------------------------------- 
Static Function CN300PedC()
Local aArea	 	:= GetArea()
Local aAreaSC7		:= SC7->( GetArea() )
Local aPCs			:= ""
Local cEspCnt		:= FwFldGet("CN9_ESPCTR")
Local lOk			:= .T.
Local nCount		:= 0
Local nRecnoSC7	:= 0
Local oModel		:= FWModelActive()
Local oModelCNA 	:= oModel:GetModel("CNADETAIL") 
Local aSaveLines	:= FWSaveRows() 

//-- Valida especie do contrato
If !(cEspCnt == "1") 
	Aviso(STR0090,STR0060,{"OK"})	//-- Apenas contratos de compra podem importar pedido de compra.
	lOk := .F.
EndIf

//-- Verifica eh contrato de edital
If lOk .And. !Empty(FwFldGet("CN9_CODED"))
	Help(" ",1,"CNT300PLEDT")  //-- O contrato foi gerado por um edital e por isso não se pode excluir planilhas
	lOk := .F.
EndIf 

//-- Verifica se a linha do cabecalho nao esta em branco ou deletada
If lOk .And. (Empty(oModelCNA:GetValue("CNA_FORNEC")) .Or. Empty(oModelCNA:GetValue("CNA_LJFORN")))    
	Aviso(STR0090,STR0050,{"OK"})	//-- Preencha os campos do cabeçalho da planilha.
	lOk := .F.
EndIf

If lOk .And. oModelCNA:IsDeleted()
	Aviso(STR0090,STR0062,{"OK"})	//-- O pedido não pode ser importado pois a planilha está deletada.
	lOk := .F.
EndIf 

If lOk
	//-- Chama rotina para selecionar os PCs
	aPCs := CN300GetPC()
	
	dbSelectArea("SC7")
	For nCount := 1 to Len(aPCs)
		//-- Posiciona na SC1
		nRecnoSC7 := aPCs[nCount]
		
		SC7->(dbGoto(nRecnoSC7))
		//-- Chama rotina para adicionar o item na planilha
		CN300AddPC()
	Next nCount
EndIf

RestArea(aAreaSC7)
RestArea(aArea)
FWRestRows(aSaveLines)
Return

//-------------------------------------------------------------------
/*{Protheus.doc} CN300PedC
Rotina para importacao de pedido de compra para planilha

@author Leandro.Moura
@since 01/10/2013
@version P11.90
*/                         	
//------------------------------------------------------------------- 
Static Function CN300GetPC()
Local aArea		:= GetArea()
Local aAreaSC7		:= SC7->( GetArea() )
Local aButEnc		:= {}
Local aMarca	 	:= {}
Local aCampos	 	:= {}
Local aCpos	 	:= {}
Local cCadastro  	:= STR0063		//"Pedido de Compra"
Local cMarca	 	:= GetMark()
Local cCampoOk	 	:= "C7_OK"
Local cFilSC7    	:= ""
Local lInverte	 	:= .F.
Local nCount		:= 0
Local nOpcA      	:= 0
Local oDlg			:= Nil
Local oMark		:= Nil
Local oMainWnd		:= Nil

aCampos	:= {"C7_OK","C7_NUM","C7_ITEM","C7_PRODUTO","C7_QUANT","C7_PRECO","C7_DESCRI","C7_GRUPCOM"}
cFilSC7	:= 'C7_FILIAL == "'+xFilial('SC7')+'" .And. (C7_QUANT-C7_QUJE-C7_QTDACLA)>0 .And. C7_RESIDUO=" " .And. C7_TPOP<>"P"'
    
//-- Monta os botoes da enchoice passando o filtro para ser restaurado na saida da visualizacao
aButEnc	:=  {	{"PESQUISA",{|| axPesqui() },STR0056} ,;	   		//-- Pesquisar
					{"ANALITIC",{|| C200VisuPC(RecNo())},STR0057} }	//-- Visualizar

//-- Monta o Header com os titulos do MsSelect
SX3->(dbSetOrder(2))
For nCount	:= 1 to Len(aCampos)
	If SX3->(dbSeek(aCampos[nCount]))
		If AllTrim(aCampos[nCount]) == "C7_OK"
			aAdd(aCpos,{aCampos[nCount],""," ",SX3->X3_PICTURE})
		Else
			aAdd(aCpos,{aCampos[nCount],"",AllTrim(X3Titulo()),SX3->X3_PICTURE})
		EndIf
	EndIf
Next nCount

SX3->(dbSetOrder(1))
SX3->(dbSeek("SC7"))
While !SX3->(EOF()) .And. SX3->X3_ARQUIVO == "SC7"
	If SX3->X3_BROWSE == "S" .And. SX3->X3_CONTEXT <> "V" .And. X3Uso(SX3->X3_USADO) .And. aScan(aCpos,{|x| AllTrim(x[1]) == AllTrim(SX3->X3_CAMPO)}) == 0
		aAdd(aCpos,{SX3->X3_CAMPO,"",AllTrim(X3Titulo()),SX3->X3_PICTURE})
	EndIf
	SX3->(dbSkip())
End

//-- Filtra Pedido de Compra
dbSelectArea("SC7")
dbSetOrder(1)
Set Filter To &(cFilSC7)

//-- Monta interface para selecionar os pedidos de compra
DEFINE MSDIALOG oDlg TITLE cCadastro From 30,30 To 285,600 OF oMainWnd PIXEL

oMark := MsSelect():New("SC7",cCampoOk,"CN200FLAGPC()",aCpos,@lInverte,@cMarca,{ 17,2,113,285})
oMark:bMark := {|| CN200AddMark(cMarca,@aMarca,cCampoOk,"SC7"),oMark:OBROWSE:Refresh()}

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||(nOpcA:=1),(oDlg:End())},{||oDlg:End()},,aButEnc)

If !(nOpcA == 1)
	aMarca := {}
EndIf 

SC7->(dbClearFilter())

RestArea(aAreaSC7)
RestArea(aArea)
Return aMarca

//-------------------------------------------------------------------
/*{Protheus.doc} CN300AddPC
Rotina para adicionar o item na planilha

@author Leandro.Moura
@since 01/10/2013
@version P11.90
*/                         	
//------------------------------------------------------------------- 
Static Function CN300AddPC()
Local aArea	 	:= GetArea()
Local aGrupo     	:= UsrGrComp(RetCodUsr())
Local aCTBEnt		:= If(FindFunction("CTBEntArr"),CTBEntArr(),{})
Local cItem		:= ""
Local cCpoPre    	:= If(SuperGetMV("MV_CNPRECO",.F.,.T.),"B1_UPRC","B1_CUSTD")
Local lPedido   	:= If(SuperGetMV("MV_RESTPED",.F.,"N") == "S",.T.,.F.)
Local nNewLine		:= 0
Local nCount		:= 0
Local oModel		:= FWModelActive()
Local oModelCNB 	:= oModel:GetModel("CNBDETAIL")

If !(lPedido .And. aScan(aGrupo,SC7->C7_GRUPCOM) <= 0) .Or. Empty(SC7->C7_GRUPCOM)	
	//-- Caso a linha nao esteja em branco, adiciona uma linha
	If !Empty(oModelCNB:GetValue("CNB_PRODUT")) .And. !Empty(oModelCNB:GetValue("CNB_QUANT"))
		cItem := Soma1(oModelCNB:GetValue("CNB_ITEM",oModelCNB:Length()))
		nNewLine := oModelCNB:AddLine()
		oModelCNB:GoLine(nNewLine)
		
		oModelCNB:SetValue("CNB_ITEM",cItem)
	EndIf
		
	oModelCNB:SetValue("CNB_QUANT",SC7->(C7_QUANT - C7_QUJE))
	oModelCNB:SetValue("CNB_PRODUT",SC7->C7_PRODUTO)
	oModelCNB:SetValue("CNB_QTDSOL",SC7->(C7_QUANT - C7_QUJE))
	oModelCNB:SetValue("CNB_DESCRI",SC7->C7_DESCRI)
	oModelCNB:SetValue("CNB_UM",SC7->C7_UM)
	oModelCNB:SetValue("CNB_VLUNIT"	,SC7->C7_PRECO)
	oModelCNB:SetValue("CNB_TE",SC7->C7_TES)
	
	For nCount := 1 To Len(aCTBEnt)
		//-- Adiciona valor nas entidades contabeis
		If CNB->(FieldPos("CNB_EC" +aCTBEnt[nCount] +"CR")) > 0 .And. SC7->(FieldPos("C7_EC"+aCTBEnt[nCount]+"CR")) > 0
			oModelCNB:SetValue("CNB_EC" +aCTBEnt[nCount] +"CR",SC7->&("C7_EC" +aCTBEnt[nCount] +"CR"))
		EndIf
		If CNB->(FieldPos("CNB_EC" +aCTBEnt[nCount] +"DB")) > 0 .And. SC7->(FieldPos("C7_EC" +aCTBEnt[nCount] +"DB")) > 0
			oModelCNB:SetValue("CNB_EC" +aCTBEnt[nCount] +"DB",SC7->&("C7_EC" +aCTBEnt[nCount] +"DB"))
		EndIf
	Next nCount           	
EndIf

RestArea(aArea)
Return

//-------------------------------------------------------------------
/*{Protheus.doc}CN300VlFor()
Validação para os campos Codigo(CNC_CODIGO) e Loja(CNC_LOJA) do Fornecedor 

@author Aecio Ferreira Gomes
@since 03/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300VlFor()
Local lRet		:= .T.
Local oModel	:= FWModelActive()
Local lIsCNC	:= Substr(ReadVar(),4,3) == "CNC"
Local cForn	:= If(lIsCNC,FwFldGet("CNC_CODIGO"),FwFldGet("CNA_FORNEC"))
Local cLoja 	:= If(lIsCNC,FwFldGet("CNC_LOJA"),FwFldGet("CNA_LJFORN"))

If lIsCNC
	If !Empty(cLoja)
		lRet := ExistCpo("SA2",cForn+cLoja)
	Else 
		lRet := ExistCpo("SA2")
	EndIf
Else
	If !Empty(cLoja)
		lRet := MTFindMVC(oModel:GetModel("CNCDETAIL"),{{"CNC_CODIGO",cForn},{"CNC_LOJA",cLoja}}) > 0
	Else
		lRet := MTFindMVC(oModel:GetModel("CNCDETAIL"),{{"CNC_CODIGO",cForn}}) > 0
	EndIf
	If !lRet
		Help(" ",1,"REGNOIS")
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc}CN300VlCli()
Validação para os campos Codigo(CNC_CLIENT) e Loja(CNC_LOJACL) do Cliente 

@author Aecio Ferreira Gomes
@since 03/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300VlCli()
Local lRet		:= .T.
Local oModel	:= FWModelActive()
Local lIsCNC	:= Substr(ReadVar(),4,3) == "CNC"
Local cClient	:= If(lIsCNC,FwFldGet("CNC_CLIENT"),FwFldGet("CNA_CLIENT"))
Local cLoja 	:= If(lIsCNC,FwFldGet("CNC_LOJACL"),FwFldGet("CNA_LOJACL"))

If lIsCNC
	If !Empty(cLoja)
		lRet := ExistCpo("SA1",cClient+cLoja)
	Else 
		lRet := ExistCpo("SA1")
	EndIf
Else
	If !Empty(cLoja)
		lRet := MTFindMVC(oModel:GetModel("CNCDETAIL"),{{"CNC_CLIENT",cClient},{"CNC_LOJACL",cLoja}}) > 0
	Else
		lRet := MTFindMVC(oModel:GetModel("CNCDETAIL"),{{"CNC_CLIENT",cClient}}) > 0
	EndIf
	If !lRet
		Help(" ",1,"REGNOIS")
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300VldRat
Rotina para validacao do rateio por CC dos itens da planilha

@param lLine Informa se eh validacao de linha

@author Leandro.Moura
@since 01/10/2013
@version P11.90
*/                         	
//-------------------------------------------------------------------
Static Function CN300VldRat(lLine)
Local aArea		:= GetArea()
Local lRet			:= .T.
Local lTemRat		:= .F.
Local oModel		:= FWModelActive()
Local oModelCNZ 	:= oModel:GetModel("CNZDETAIL") 
Local nCount		:= 0
Local nPerc		:= 0
Local aSaveLines	:= FWSaveRows()

Default lLine		:= .F.

For nCount := 1 to oModelCNZ:Length()
	oModelCNZ:GoLine(nCount)

	If !oModelCNZ:IsDeleted() .And. !Empty(oModelCNZ:GetValue("CNZ_PERC"))
		lTemRat := .T.
	
		//-- Verifica se o percentual difere de 100%
		nPerc += oModelCNZ:GetValue("CNZ_PERC")

		If lLine .And. nPerc > 100
			Help(" ",1,"CN300ERAT") //"A soma dos percentuais excedem 100%."
			lRet := .F.
		EndIf
			
		If !lRet
			Exit		
		EndIf
	EndIf
Next nCount

If lRet .And. lTemRat .And. !lLine .And. nPerc <> 100
	Help(" ",1,"CN300PRAT") //-- A soma dos percentuais diferem de 100%.
	lRet := .F.
EndIf

FWRestRows(aSaveLines)
RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300RatCC
Rotina para tratamento na gravacao de rateio por CC de itens da planilha

@param oModel		Model da rotina 
@param oModelCNA	Model da tabela CNA - Planilhas
@param oModelCNB	Model da tabela CNB - Itens Planilha

@author Leandro.Moura
@since 01/10/2013
@version P11.90
*/                         	
//------------------------------------------------------------------- 
Static Function CN300RatCC(oModel,oModelCNA,oModelCNB)
Local aArea		:= GetArea()
Local aAreaCNZ		:= CNZ->(GetArea())
Local cFornec		:= oModelCNA:GetValue("CNA_FORNEC")
Local cLjForn		:= oModelCNA:GetValue("CNA_LJFORN")	
Local cClient		:= oModelCNA:GetValue("CNA_CLIENT")
Local cLojCli		:= oModelCNA:GetValue("CNA_LOJACL")
Local cEspCnt		:= FwFldGet("CN9_ESPCTR")
Local nCount		:= 0
Local nVlrProd		:= oModelCNB:GetValue("CNB_VLTOT")
Local nPerc		:= 0
Local nVlrRat		:= 0
Local oModelCNZ 	:= oModel:GetModel("CNZDETAIL")
Local aSaveLines	:= FWSaveRows()

//-- Tratamento para cada item
For nCount := 1 to oModelCNZ:Length()
	oModelCNZ:GoLine(nCount)
	
	If !(oModelCNZ:IsDeleted()) .And. !Empty(oModelCNZ:GetValue("CNZ_PERC"))
		nPerc := (oModelCNZ:GetValue("CNZ_PERC") / 100)
		nVlrRat := nVlrProd * nPerc
		
		If cEspCnt == "1" 
			oModelCNZ:SetValue("CNZ_FORNEC",cFornec)
			oModelCNZ:SetValue("CNZ_LJFORN",cLjForn)
		Else
			oModelCNZ:SetValue("CNZ_CLIENT",cClient)
			oModelCNZ:SetValue("CNZ_LOJACL",cLojCli)
		EndIf

		oModelCNZ:SetValue("CNZ_VALOR1",nVlrRat)
		oModelCNZ:SetValue("CNZ_VALOR2",xMoeda(nVlrRat,1,2,dDatabase))
		oModelCNZ:SetValue("CNZ_VALOR3",xMoeda(nVlrRat,1,3,dDatabase))
		oModelCNZ:SetValue("CNZ_VALOR4",xMoeda(nVlrRat,1,4,dDatabase))
		oModelCNZ:SetValue("CNZ_VALOR5",xMoeda(nVlrRat,1,5,dDatabase))
	EndIf
Next nCount

FWRestRows(aSaveLines)
RestArea(aAreaCNZ)
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*{Protheus.doc} CN300PItPre
Rotina para tratamento no pre valid do grid de itens da planilha

@param nLine	Linha atual
@param cAction	Acao do usuario
@param cCampo	Campo em memoria
@param xValue	Valor em memoria

@author Leandro.Moura
@since 01/10/2013
@version P11.90
*/                         	
//------------------------------------------------------------------- 
Static Function CN300PItPre(nLine,cAction,cCampo,xValue)
Local lRet 		:= .T.
Local nVlrAtu		:= 0
Local nVlrPlan		:= 0
Local nVlrSald		:= 0
Local nVlrDes		:= 0
Local nX			:= 0
Local oModel 		:= FWModelActive()
Local oModelCNA 	:= oModel:GetModel("CNADETAIL")
Local oModelCNB 	:= oModel:GetModel("CNBDETAIL")
Local oModelCN9 	:= oModel:GetModel("CN9MASTER")
Local oModelCNF	:= oModel:GetModel("CNFDETAIL")
Local oModelCNS	:= oModel:GetModel("CNSDETAIL")

//-- Tratamento para gatilhar o valor total e saldo da planilha
If cAction == 'DELETE' .And. (lRet := CN200DelOk()) .And. !Empty(oModelCNB:GetValue("CNB_VLTOT"))
	nVlrPlan := oModelCNA:GetValue("CNA_VLTOT") - oModelCNB:GetValue("CNB_VLTOT") + oModelCNB:GetValue("CNB_VLDESC")   
	nVlrSald := oModelCNA:GetValue("CNA_SALDO") - oModelCNB:GetValue("CNB_VLTOT") + oModelCNB:GetValue("CNB_VLDESC")

	oModelCNA:SetValue("CNA_VLTOT",nVlrPlan)
	oModelCNA:SetValue("CNA_SALDO",nVlrSald)
	
	//-- Se cronograma fisico, deleta item
	If Posicione("CN1",1,xFilial("CN1")+FWFldGet("CN9_TPCTO"),"CN1_CROFIS") == "1"
		For nX := 1 To oModelCNF:Length()
			oModelCNF:GoLine(nX)
			If !oModelCNF:IsDeleted() .And. !Empty(oModelCNF:GetValue("CNF_PARCEL")) .And. oModelCNS:Length() >= nLine
				oModelCNS:GoLine(nLine)
				If !Empty(oModelCNS:GetValue("CNS_ITEM"))
					oModelCNS:DeleteLine()
				EndIf
			EndIf
		Next nX
	EndIf	
ElseIf cAction == 'UNDELETE' .Or. (cAction == 'SETVALUE' .And. AllTrim(cCampo) $ "CNB_VLTOT/CNB_DESC/CNB_VLDESC" )				  
	If !( cAction == 'SETVALUE' )
		nVlrPlan := oModelCNA:GetValue("CNA_VLTOT") + oModelCNB:GetValue("CNB_VLTOT") - oModelCNB:GetValue("CNB_VLDESC") 
		nVlrSald := oModelCNA:GetValue("CNA_SALDO") + oModelCNB:GetValue("CNB_VLTOT") - oModelCNB:GetValue("CNB_VLDESC")
		If cAction == 'UNDELETE' .And. Posicione("CN1",1,xFilial("CN1")+FWFldGet("CN9_TPCTO"),"CN1_CROFIS") == "1"
			For nX := 1 To oModelCNF:Length()
				oModelCNF:GoLine(nX)
				If !oModelCNF:IsDeleted() .And. !Empty(oModelCNF:GetValue("CNF_PARCEL")) .And. oModelCNS:Length() >= nLine
					oModelCNS:GoLine(nLine)
					If !Empty(oModelCNS:GetValue("CNS_ITEM"))
						oModelCNS:UnDeleteLine()
					EndIf
				EndIf
			Next nX	
		EndIf
	ElseIf cCampo == "CNB_VLTOT"
		nVlrAtu := oModelCNB:GetValue("CNB_VLTOT") - oModelCNB:GetValue("CNB_VLDESC")   
	
		nVlrPlan := oModelCNA:GetValue("CNA_VLTOT") +(xValue - oModelCNB:GetValue("CNB_VLDESC")) - nVlrAtu
		nVlrSald := oModelCNA:GetValue("CNA_SALDO") +(xValue - oModelCNB:GetValue("CNB_VLDESC")) - nVlrAtu
	ElseIf cCampo == "CNB_DESC"
		nVlrAtu := oModelCNB:GetValue("CNB_VLTOT") - oModelCNB:GetValue("CNB_VLDESC")
		nVlrDes := If(Positivo(xValue) .And. xValue < 100,(xValue / 100) * oModelCNB:GetValue("CNB_VLTOT"),oModelCNB:GetValue("CNB_VLDESC"))
	
		nVlrPlan := oModelCNA:GetValue("CNA_VLTOT") +(oModelCNB:GetValue("CNB_VLTOT") - nVlrDes) - nVlrAtu
		nVlrSald := oModelCNA:GetValue("CNA_SALDO") +(oModelCNB:GetValue("CNB_VLTOT") - nVlrDes) - nVlrAtu
	ElseIf cCampo == "CNB_VLDESC"
		nVlrAtu := oModelCNB:GetValue("CNB_VLTOT") - oModelCNB:GetValue("CNB_VLDESC")  
	
		nVlrPlan := oModelCNA:GetValue("CNA_VLTOT") +(oModelCNB:GetValue("CNB_VLTOT") - xValue) - nVlrAtu
		nVlrSald := oModelCNA:GetValue("CNA_SALDO") +(oModelCNB:GetValue("CNB_VLTOT") - xValue) - nVlrAtu
	EndIf
	
	oModelCNA:LoadValue("CNA_VLTOT",nVlrPlan)
	oModelCNA:LoadValue("CNA_SALDO",nVlrSald)
EndIf

oModelCN9:LoadValue("CN9_VLINI",CNTA300VlIn(oModel))

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300Period
Rotina para tratamentos ao selecionar a Periodicidade no pergunte CN300CRG

@author Leandro.Moura
@since 07/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300Period(nRotina) 
Local lRet	:= .T.
Local nPeriod := If(nRotina == 1,mv_par01,mv_par04)
Local cVarDia := If(nRotina == 1,"mv_par02","mv_par05")

//-- Gatilha os dias conforme periodicidade
If nPeriod == 1 
	&(cVarDia) := 30
ElseIf nPeriod == 2
	&(cVarDia) := 15
Else
	&(cVarDia) := 0
EndIf

If nRotina == 1
	If nPeriod == 1 
		mv_par03 := 1
	Else
		mv_par03 := 2
	EndIf 
EndIf

If nPeriod == 4 .And. Posicione("CN1",1,xFilial("CN1")+FwFldGet("CN9_TPCTO"),"CN1_CROFIS") == "1"
	Help(" ",1,"CNTA300TFS")  //-- A periodicidade Condição de Pagamento não permitida para cronograma do tipo Físico, somente para o tipo Financeiro.
	lRet := .F.
EndIf 

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300VlDia
Rotina para validação da quantidade de dias de acordo com periodicidade

@author andre.oliveira
@since 26/11/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300VlDia(nRotina)
Local lRet		:= .T.
Local nPeriod	:= If(nRotina == 1,mv_par01,mv_par04)
Local nDias	:= If(nRotina == 1,mv_par02,mv_par05)
Local cVarDia	:= If(nRotina == 1,"mv_par02","mv_par05")

//-- Gatilha os dias conforme periodicidade
If nPeriod == 1 .And. nDias # 30 
	Aviso(STR0090,STR0091,{"OK"})	//-- A periodicidade mensal admite somente 30 dias de intervalo entre as parcelas.
	&(cVarDia) := 30
ElseIf nPeriod == 2 .And. nDias # 15
	Aviso(STR0090,STR0092,{"OK"})	//-- A periodicidade quinzenal admite somente 15 dias de intervalo entre as parcelas.
	&(cVarDia) := 15
ElseIf nPeriod == 3 .And. !(NaoVazio() .And. Positivo())
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300VlCpt
Rotina para validação da competencia

@author andre.oliveira
@since 26/11/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300VlCpt() 
Local lRet	:= .T.

If mv_par01 # 4 .And. (Vazio() .Or. Substr(mv_par04,1,2) > "12" .Or. Len(AllTrim(Substr(mv_par04,4))) < 4)
	Help(" ",1,"CNTA300CPT")	//-- Competência de início inválida 
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300AddCrg
Rotina para inclusao de cronograma

@author Leandro.Moura
@since 07/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300AddCrg()
Local aArea		:= GetArea()
Local cComp		:= ""
Local cCondPg		:= ""
Local dDtPrev		:= CToD("")
Local nParcelas	:= 0
Local lUltDia		:= .F.
Local lOk			:= .T.
Local nPeriod		:= 0
Local lFisico		:= .F.
Local nDias		:= 0
Local nCount		:= 0
Local oModel		:= FWModelActive()
Local oView		:= FWViewActive()
Local oModelCNA 	:= oModel:GetModel("CNADETAIL") 
Local oModelCNF 	:= oModel:GetModel("CNFDETAIL") 

If Posicione("CN1",1,xFilial("CN1")+FwFldGet("CN9_TPCTO"),"CN1_MEDEVE") == '1'
	Aviso(STR0090,STR0087,{"OK"}) //-- Esta opção não está disponível para contratos de medição eventual.
	lOk := .F.
EndIf 

If lOk .And. ((FwFldGet("CN9_ESPCTR") == "1" .And. Empty(oModelCNA:GetValue("CNA_FORNEC"))) .Or.;
				(FwFldGet("CN9_ESPCTR") == "2" .And. Empty(oModelCNA:GetValue("CNA_CLIENT"))))    
	Aviso(STR0090,STR0050,{"OK"})	//-- Preencha os campos do cabeçalho da planilha.
	lOk := .F.
EndIf

If lOk .And. oModelCNA:IsDeleted()
	Aviso(STR0090,STR0067,{"OK"})	//-- O cronograma não pode ser incluído pois a planilha está deletada.
	lOk := .F.
EndIf

If lOk .And. oModelCNA:GetValue("CNA_VLTOT") == 0
	Help(" ",1,"CNTA300PLA")  //-- Insira um item na planilha
	lOk := .F.
EndIf 

//-- Verifica se existe cronograma para a planilha
If lOk
	For nCount := 1 to oModelCNF:Length()
		oModelCNF:GoLine(nCount)
	
		If !oModelCNF:IsDeleted() .And. !Empty(oModelCNF:GetValue("CNF_COMPET"))
    		Aviso(STR0090,STR0068,{"OK"})	//-- Esta planilha já contém um cronograma associado.
    		lOk := .F.
	  		Exit
	  	EndIf		
	Next nCount
EndIf

If lOK
	//-- Verifica se o contrato possui controle fisico
	lFisico := Posicione("CN1",1,xFilial("CN1")+FwFldGet("CN9_TPCTO"),"CN1_CROFIS") == "1"
	
	While (lOk := Pergunte("CN300CRG",.T.))
		//-- Carrega as variaveis informadas no pergunte
		nPeriod	:= MV_PAR01
		nDias		:= MV_PAR02
		lUltDia	:= MV_PAR03 == 1
		cComp		:= MV_PAR04
		dDtPrev	:= MV_PAR05
		nParcelas	:= MV_PAR06
		cCondPg	:= MV_PAR07

		If (lOK := CN300VldPar(nPeriod,nDias,lUltDia,cComp,dDtPrev,nParcelas,cCondPg,lFisico))
			Exit
		EndIf
	End
	
	//-- Cria cronograma
	If lOk
		MsgRun(STR0083,STR0084,{|| CursorWait(), CN300MkCrg(oModel,nPeriod,nDias,lUltDia,cComp,dDtPrev,nParcelas,cCondPg,lFisico), CursorArrow()})	
	EndIf
EndIf

Pergunte("CNT100",.F.) //-- Retorna pergunte
oModelCNF:GoLine(1)
oView:Refresh()

RestArea(aArea)
Return
 
//-------------------------------------------------------------------
/*{Protheus.doc} CN300VldCrg
Rotina validacao do cronograma

@author Leandro.Moura
@since 07/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300VldCrg(oModel,oModelCNA)
Local aArea	 	:= GetArea()
Local lRet			:= .T.
Local lFisico     	:= .F.
Local lTemCrg		:= .F.
Local nTotPlan		:= oModelCNA:GetValue("CNA_VLTOT")
Local nTotCrg		:= 0
Local nCount		:= 0
Local oModelCNF 	:= oModel:GetModel("CNFDETAIL")
Local aSaveLines	:= FWSaveRows()

lFisico := (Posicione("CN1",1,xFilial("CN1")+FwFldGet("CN9_TPCTO"),"CN1_CROFIS") == "1")

For nCount := 1 to oModelCNF:Length()
	oModelCNF:GoLine(nCount)
	
	If !oModelCNF:IsDeleted() .And. !Empty(oModelCNF:GetValue("CNF_COMPET"))
    	lTemCrg := .T.
		    	
    	If oModelCNF:GetValue("CNF_PRUMED") < oModelCNA:GetValue("CNA_DTINI") .Or. oModelCNF:GetValue("CNF_PRUMED") > oModelCNA:GetValue("CNA_DTFIM")
    		Help(" ",1,"CN300DTCRG",,STR0097 +oModelCNA:GetValue("CNA_NUMERO") +STR0098,1,1) //-- O cronograma financeiro/físico da planilha ### possui parcela(s) fora das datas de início e fim.
    		lRet := .F.   
    	EndIf
    	
		//-- Valida lancamento do PCO
		If lRet
			lRet := PcoVldLan('000357','01','CNTA110',/*lUsaLote*/,/*lDeleta*/, .T./*lVldLinGrade*/)
		EndIf
    
		//-- Soma no total do cronograma
		If lRet 
			nTotCrg += oModelCNF:GetValue("CNF_VLPREV")
		EndIf
		
		If !lRet
			Exit		
		EndIf
    EndIf
Next nCount

//-- Valida cronograma fisico
If lRet .And. lFisico
	lRet := CN300VldFis(oModel,oModelCNF)
EndIf

If lRet .And. lTemCrg .And. (nTotCrg <> nTotPlan)
	Help(" ",1,"CNTA300MON") //-- O montante do cronograma deve ser igual ao montante das planilhas.
	lRet := .F.
EndIf

FWRestRows(aSaveLines)
RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300VldPar
Rotina validacao dos parametros informados

@author Leandro.Moura
@since 07/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300VldPar(nPeriod,nDias,lUltDia,cComp,dDtPrev,nParcelas,cCondPg,lFisico)
Local lRet	  		:= .T.
Local dFimCrono	:= CtoD("") 
Local lVldVige    	:= GetNewPar("MV_CNFVIGE","N") == "N"
Local nCount		:= 0
Local nTamParc 	:= TamSx3("CNF_PARCEL")[1]       
Local nDiaIni     	:= 0
Local nAvanco		:= 0

//-- Valida campos nao preenchidos
If !(nPeriod == 4)
	lVazio := Empty(nDias) .Or.	Empty(cComp) .Or. Empty(dDtPrev) .Or. Empty(nParcelas)
Else
	lVazio := Empty(cCondPg)
EndIf

If lVazio
	Help(" ",1,"CNTA300CAM") //-- Preencha todos os campos.
	lRet := .F.	
EndIf

If lRet .And. dDtPrev < CToD("01/"+cComp)
	Help(" ",1,"CNTA300PRE") //-- A data de previsão deve ser maior que a competência de início.
	lRet := .F.
EndIf

//-- Validacao para condicao de pagamento
If lRet .And. (nPeriod == 4) .And. Posicione("SE4",1,xFilial("SE4")+AllTrim(cCondPg),"E4_TIPO") == "9"
	Help(" ",1,"CN300CDPG") //-- Tipo da condição de pagamento inválido.
	lRet := .F.
EndIf

//-- Valida numero de parcelas
If lRet .And. (nTamParc == 1 .And. nParcelas > 35)
	Help(" ",1,"CNTA300NPA")	//-- O tamanho do campo CNF_PARCEL não permite a configuração da quantidade de parcelas inserida.
	lRet := .F.
EndIf

//-- Valida data prevista
If lRet .And. lVldVige .And. (dDtPrev < FwFldGet("CNA_DTINI") .Or. dDtPrev > FwFldGet("CNA_DTFIM"))
	Help(" ",1,"CNTA300DAT") //-- Data da primeira medição inválida.
	lRet := .F.
EndIf

//-- Calcula data final do cronograma
If lRet .And. Empty(cCondPg)
	nDiaIni := Day(dDtPrev)
	dFimCrono := dDtPrev

	For nCount := 1 to (nParcelas-1)
		If nDias == 30 .And. nPeriod # 3
			nAvanco := CalcAvanco(dFimCrono,.F.,.F.,nDiaIni)
		Else
			nAvanco := nDias
		EndIf
		
		dFimCrono += nAvanco
	Next nCount     

	//-- Verifica data final do cronograma x data final da planilha
	If lVldVige .And. dFimCrono > FwFldGet("CNA_DTFIM")
		Help(" ",1,"CNTA300ULT") //-- A quantidade de parcelas é inválida pois ultrapassou a data final do contrato
		lRet := .F.
	EndIf   
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300DelCrg
Rotina para exclusao de cronograma

@author Leandro.Moura
@since 07/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300DelCrg(lConfirm)
Local aArea		:= GetArea()
Local cCronog		:= ""
Local nCount		:= 0
Local nFisico		:= 0
Local oModel		:= FWModelActive()
Local oModelCNF 	:= oModel:GetModel("CNFDETAIL") 
Local oModelCNS 	:= oModel:GetModel("CNSDETAIL")
Local aSaveLines	:= FWSaveRows()

Default lConfirm 	:= .F.

cCronog := oModelCNF:GetValue("CNF_NUMERO")

If !Empty(cCronog) .And. !lConfirm
	lConfirm := MsgYesNo(STR0069 +cCronog +"?")	//"Deseja excluir o cronograma " # "?"
EndIf

If lConfirm
	For nCount := 1 to oModelCNF:Length()
		oModelCNF:GoLine(nCount)
		
		//-- Valida o numero do cronograma
		If !oModelCNF:GetValue("CNF_NUMERO") == cCronog 
			Loop
		EndIf
		
		//-- Deleta cronograma fisico
		For nFisico := 1 to oModelCNS:Length()
			oModelCNS:GoLine(nFisico)
			oModelCNS:SetNoDeleteLine(.F.)
	   		oModelCNS:DeleteLine()
			oModelCNS:SetNoDeleteLine(.T.)
		Next nFisico		

		//-- Deleta a parcela do cronograma
		If !oModelCNF:IsDeleted()
			oModelCNF:SetNoDeleteLine(.F.)
	   		oModelCNF:DeleteLine()
			oModelCNF:SetNoDeleteLine(.T.)
		EndIf
	Next nCount
EndIf

FWRestRows(aSaveLines)
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*{Protheus.doc} CN300GrvCrg
Rotina para tratamentos na gravacao do Cronograma

@author Leandro.Moura
@since 07/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300GrvCrg(oModel)
Local aCrgDel		:= {}
Local cTpRev     	:= Posicione("CN0",1,xFilial("CN0")+FwFldGet("CN9_TIPREV"),"CN0_TIPO")  
Local nCount		:= 0
Local lFisico 		:= Posicione("CN1",1,xFilial("CN1")+FwFldGet("CN9_TPCTO"),"CN1_CROFIS") == "1"
Local nFisico		:= 0
Local nStack     	:= GetSX8Len()
Local oModelCNA 	:= oModel:GetModel("CNADETAIL") 
Local oModelCNF 	:= oModel:GetModel("CNFDETAIL")
Local oModelCNS 	:= oModel:GetModel("CNSDETAIL")
Local aSaveLines	:= FWSaveRows()

For nCount := 1 to oModelCNF:Length()
	oModelCNF:GoLine(nCount)
	
	If !oModelCNF:IsDeleted() .And. !Empty(oModelCNF:GetValue("CNF_COMPET"))
		//-- Atualiza a planilha com o cronograma
		oModelCNA:LoadValue("CNA_CRONOG", oModelCNF:GetValue("CNF_NUMERO"))

		//-- Executa lancamento do PCO
		PcoDetLan("000357","01","CNTA110")
		
		//-- Confirma num. sequencial
		While GetSX8Len() > nStack
			ConfirmSX8()
		End
	ElseIf oModelCNF:IsDeleted()
		If aScan(aCrgDel,oModelCNF:GetValue("CNF_NUMERO")) == 0
			//-- Altera cabecalho da planilha
			oModelCNA:LoadValue("CNA_CRONOG","")
			oModelCNA:SetValue("CNA_SALDO",oModelCNA:GetValue("CNA_VLTOT"))
			
			//-- Adiciona cronograma no array de controle
			aAdd(aCrgDel,oModelCNF:GetValue("CNF_NUMERO"))
	
			//-- Exclui lancamento do PCO
			PcoDetLan("000357","01","CNTA110",.T.)
	    EndIf
	    
		//-- Exclui lancamento PCO do cronograma fisico
		If lFisico
			For nFisico := 1 to oModelCNS:Length()
				oModelCNS:GoLine(nFisico)
				
				If !Empty( oModelCNS:GetValue("CNS_PRVQTD") ) .And. oModelCNS:IsDeleted() 
					CN110PcoLan("000357","02",FwFldGet("CN9_NUMERO"),FwFldGet("CN9_REVISA"),oModelCNS:GetValue("CNS_PLANI"),oModelCNS:GetValue("CNS_ITEM"),cTpRev,.T.)			
				EndIf
			Next nFisico 
		EndIf
	EndIf
Next nCount 

FWRestRows(aSaveLines)
Return

//-------------------------------------------------------------------
/*{Protheus.doc} CN300FilAut
Rotina para tratamento das filiais autorizadas para medicao do contrato

@param nOper 	Operacao: 3-Inclusao 4-alteracao

@author Leandro.Moura
@since 07/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300FilAut(nOper)
Local aArea		:= GetArea()
Local aPlans		:= {}
Local cContrat		:= FwFldGet("CN9_NUMERO")
Local nCount		:= 0
Local nNewLine		:= 0
Local oModel		:= FWModelActive()
Local oModelCNA 	:= oModel:GetModel("CNADETAIL")
Local oModelCPD 	:= oModel:GetModel("CPDDETAIL")
Local aSaveLines	:= FWSaveRows()

//-- Verifica se o contrato tem planilha
For nCount := 1 to oModelCNA:Length() 
	oModelCNA:GoLine(nCount)
	
	If ((FwFldGet("CN9_ESPCTR") == "1") .And. !Empty(oModelCNA:GetValue("CNA_FORNEC")) .And. !(oModelCNA:IsDeleted()) .Or.;
		 (FwFldGet("CN9_ESPCTR") == "2") .And. !Empty(oModelCNA:GetValue("CNA_CLIENT")) .And. !(oModelCNA:IsDeleted()))

		aAdd(aPlans,{AllTrim(oModelCNA:GetValue("CNA_NUMERO")),.F.})	
	EndIf
Next nCount

If (nOper == 3) .And. Empty(aPlans) 
	//-- Caso nao tenha planilha adiciona posicao no array ref. ao contrato
	aAdd( aPlans, {Space(TamSX3("CNA_NUMERO")[1]),.T.})
ElseIf (nOper == 4) .And. !Empty(aPlans)
	//-- Verifica se existe registro sem planilha na CPD e deleta
	CPD->(dbSetOrder(1))
	If CPD->(dbSeek(xFilial("CPD")+cContrat+Space(TamSX3("CNA_NUMERO")[1])+cFilAnt))
		RecLock("CPD",.F.)
		CPD->(dbDelete())	
		CPD->(MsUnLock())
	EndIf
EndIf

For nCount := 1 to Len(aPlans)
	//-- Se for alteracao, verifica se foi adicionado a filial anteriormente
	If (nOper == 4)
		CPD->(dbSetOrder(1))
		If !Empty(aPlans[nCount,1])
			If CPD->(dbSeek(xFilial("CPD")+cContrat+aPlans[nCount,1]+cFilAnt))
				Loop
			EndIf			
		Else
			CPD->(dbSetOrder(2))
			If CPD->(dbSeek(xFilial("CPD")+cContrat+Space(TamSX3("CNA_NUMERO")[1])+cFilAnt))
				Loop
			EndIf
		EndIf
	EndIf 

	//-- Caso a linha nao esteja em branco, adiciona uma linha
	If !Empty(oModelCPD:GetValue("CPD_FILAUT"))
		nNewLine := oModelCPD:AddLine()
		oModelCPD:GoLine(nNewLine)
	EndIf 

	oModelCPD:LoadValue("CPD_FILIAL",xFilial("CPD"))
	oModelCPD:LoadValue("CPD_CONTRA",cContrat)
	oModelCPD:LoadValue("CPD_FILAUT",cFilAnt)
	oModelCPD:LoadValue("CPD_NUMPLA",aPlans[nCount,1])
Next nCount	

FWRestRows(aSaveLines)
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*{Protheus.doc} CN300MkCrg
Rotina para montar o cronograma financeiro da planilha

@param oModelCNA 	Modelo do cab. da planilha
@param oModelCNF	Modelo do cronograma financeiro
@param oModelCNS	Modelo do cronograma fisico
@param nPeriod		Periodicidade
@param nDias		Numero de dias
@param lUltDia		Informa se eh o ultimo dia do mes
@param cComp		Competencia
@param dDtPrev		Data prevista primeira medicao
@param nParcelas	Numero de parcelas
@param cCondPg		Condicao de pagamento
@param lFisico		Informa se controla cron. fisico

@author Leandro.Moura
@since 07/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300MkCrg(oModel,nPeriod,nDias,lUltDia,cComp,dDtPrev,nParcelas,cCondPg,lFisico)
Local aArea	   	:= GetArea()
Local oModelCNA	:= oModel:GetModel("CNADETAIL")
Local oModelCNF	:= oModel:GetModel("CNFDETAIL")
Local oModelCNS	:= oModel:GetModel("CNSDETAIL")
Local aParcel  	:= {}
Local aCrgFis		:= {}
Local aParFis		:= {}
Local aCondComp	:= {}
Local aItens		:= CN300GetPIt()
Local aItCrgFis	:= CN300GetPIt()
Local aCondicao	:= {}
Local cRefer		:= ""
Local cMoeda		:= ""
Local cNumCrg		:= GetSX8Num("CNF","CNF_NUMERO")
Local cNumParc		:= "0"
Local dCompet		:= CToD("")
Local dVencto		:= dDtPrev
Local dDtFimInd  	:= GetNewPar("MV_CNVIGCP", CTOD("31/12/2049"))
Local dFimCondPG	:= CToD("")
Local lAjFim		:= .F.
Local lAjFev    	:= .F.
Local lAjFimC		:= .F.
Local lAjFevC   	:= .F.
Local lCPCompet 	:= GetNewPar("MV_CNCPCMP","S") == "S"
Local lCNAUpd		:= oModelCNA:CanUpdateLine()
Local nVlrParc		:= 0
Local nQtdePv		:= 0
Local nNewLine		:= 0
Local nTamPRVQTD	:= TamSX3("CNS_PRVQTD")[2]
Local nCount		:= 0
Local nFor			:= 0
Local nVlrReal		:= 0
Local nVgContrato	:= 0        
Local nVlrSld		:= 0
Local nAvanco		:= 0
Local nDiaIni    	:= Day(dDtPrev)
Local nCompet    	:= GetNewPar("MV_CNCOMCP", 30)
Local nTamParc 	:= TamSx3("CNF_PARCEL")[1]       
Local nVlrPlan	:= oModelCNA:GetValue("CNA_VLTOT")
Local nI			:= 0

//-- Verifica se utiliza ultimo dia do mes
If lUltDia
	lAjFim := .T.
	lAjFev := .T.
	lAjFimC:= .T.
	lAjFevC:= .T.
EndIf

//-- Verifica se utiliza condicao de pagamento
If nPeriod == 4 .And. !Empty(cCondPg)
	//-- Verifica se a condicao de pgto. eh por competencia
	If lCPCompet
		//-- Verifica se contrato o contrato eh indeterminado
		dFimCondPG		:= Iif(FwFldGet("CN9_UNVIGE") == "4",dDtFimInd,FwFldGet("CN9_DTFIM"))
		nVgContrato	:= Int((dFimCondPG - dDtPrev) / nCompet)  	
		nVlCompet		:= nVlrPlan / nVgContrato      
		dCompet		:= CtoD(Str(Day(dDtPrev))+"/"+cComp)       
				
		//-- Calcula a quantidade de parcelas
		For nCount := 1 to nVgContrato
			aCondComp := Condicao(nVlCompet,cCondPg,,dCompet)	
			
			For nFor := 1 to len(aCondComp)
				aAdd(aCondicao,{aCondComp[nFor,1],aCondComp[nFor,2],dCompet})
			Next nFor                                     
			
			nAvanco	:= CalcAvanco(dCompet,.F.,.F.,nDiaIni)
	   		dCompet	+= nAvanco
			aCondComp 	:= {}
		Next nCount
	Else
		aCondicao := Condicao(nVlrPlan,cCondPg,,dDtPrev)
	EndIf

	nParcelas := Len(aCondicao)      		
	
	If nTamParc == 1 .And. nParcelas > 35
		Help(" ",1,"CNTA300NPA")	//-- O tamanho do campo CNF_PARCEL não permite a configuração da quantidade de parcelas inserida.
		lRet := .F.
	EndIf
EndIf

//-- Cria array de parcelas
For nCount := 1 to nParcelas
	cNumParc := Soma1(cNumParc)

	//-- Divide valor total pelas parcelas
	If !Empty(aCondicao)
		dVencto	:= aCondicao[nCount,1]
		dCompet	:= IIf(lCPCompet,aCondicao[nCount,3],aCondicao[nCount,1])
		nVlrParc	:= aCondicao[nCount,2] 	   				    	
	ElseIf (nCount == 1) 
		nVlrParc	:= nVlrPlan/nParcelas
		dCompet	:= CalcDiaCom(dDtPrev,cComp)   
	Else
		//-- Calcula proxima data de vencto
		If nDias == 30 .And. nPeriod # 3
			nAvanco := CalcAvanco(dVencto,@lAjFim,@lAjFev,nDiaIni)
		Else
		    nAvanco := nDias
		EndIf
		
		dVencto += nAvanco
			
		//-- Calcula competencia
		dCompet := dVencto 
	EndIf

	//-- Verifica referencia da parcela
	cRefer := StrZero(Month(dCompet),2)+"/"+str(Year(dCompet),4)	

	//-- Calcula valor real da parcela e verifica o arrendondamento
	If !lFisico
		nVlrReal := Round(nVlrParc,TamSx3("CNF_VLPREV")[2])
	EndIf
		
	//-- Obtem moeda
	cMoeda := RecMoeda(dVencto,FwFldGet("CN9_MOEDA") )

	//-- Verifica se utiliza cronograma fisico
	//-- Adiciona parcela para todos os itens da planilha
	If lFisico
		For nFor := 1 to Len(aItCrgFis)
			//³Verifica a quantidade prevista e desconto do item ³
			nQtdePv := If(nCount < nParcelas,NoRound(aItens[nFor,3]/nParcelas,nTamPRVQTD),aItCrgFis[nFor,3]) 
			nDescon := NoRound(aItens[nFor,8]/nParcelas,nTamPRVQTD)
			
			//-- Atualiza valor da parcela de acordo com o cronograma fisico
			//-- (Valor unitario * qtde.) - desconto
			nVlrReal += Round((aItCrgFis[nFor,7] * nQtdePv) - nDescon,TamSx3("CNF_VLPREV")[2])
			
			//-- Atualiza a quantidade no array de itens
			aItCrgFis[nFor,3] -= nQtdePv

			//-- Adiciona item no array de cronograma fisico
			aAdd(aParFis,{nQtdePv,aItens[nFor,3],aItens[nFor,2],aItens[nFor,1]})
		Next nFor
	EndIf	

	//-- Adiciona informacoes no array de parcelas
	aAdd(aParcel,{cNumParc,cRefer,nVlrReal,dVencto,cMoeda})
	
	//-- Tratamento no resto do valor da parcela
	nVlrSld 	+= nVlrParc - nVlrReal
	nVlrReal	:= 0

	//-- Adiciona informacoes no array de parcelas
	If lFisico .And. !Empty(aParFis)
		aAdd(aCrgFis,aClone(aParFis))
		aParFis := {}
	EndIf	
Next nCount

//-- Adiciona o saldo do arredondamento
If !lFisico .And. nVlrSld # 0
	aParcel[Len(aParcel),3] += nVlrSld 
ElseIf lFisico
	//-- Ajusta parcelas do cronograma fisico
	CN300AjFis(@aParcel,@aCrgFis,aItCrgFis,nVlrPlan,nParcelas)
EndIf

If lFisico
	oModelCNF:SetNoUpdateLine(.F.)
EndIf


//-- Rotina para guardar o Recno dos registros deletados e deleta-los nos Commit do modelo, pois o Delete Físico não deleta os 
//-- registros do banco.
oModelCNF:GoLine(1)
If oModelCNF:Length() > 0 .And. !Empty(oModelCNF:GetValue("CNF_PARCEL"))
	For nI := 1 To oModelCNF:Length()
		oModelCNF:GoLine(nI)
		If oModelCNF:IsDeleted()	
			If oModelCNF:GetDataId() <> 0 .And. Ascan(aDelsCNF, oModelCNF:GetDataId()) == 0
				Aadd(aDelsCNF, oModelCNF:GetDataId())
			EndIf
		EndIf										
	Next nI
EndIf
//-- Inclui as parcelas do cronograma financeiro
For nCount := 1 to Len(aParcel)
	//-- Caso a linha nao esteja em branco, adiciona uma linha
	If !Empty(oModelCNF:GetValue("CNF_PARCEL"))
		oModelCNF:SetNoInsertLine(.F.)
		nNewLine := oModelCNF:AddLine()
		oModelCNF:GoLine( nNewLine )
		oModelCNF:SetNoInsertLine(.T.)
	EndIf
	
	oModelCNF:LoadValue("CNF_NUMERO",cNumCrg)	
	oModelCNF:LoadValue("CNF_PARCEL",aParcel[nCount,1])
	oModelCNF:LoadValue("CNF_COMPET",aParcel[nCount,2])
	oModelCNF:SetValue("CNF_VLPREV",aParcel[nCount,3])
	oModelCNF:SetValue("CNF_VLREAL",0)
	oModelCNF:SetValue("CNF_SALDO",aParcel[nCount,3])
	oModelCNF:SetValue("CNF_DTVENC",aParcel[nCount,4])
	oModelCNF:SetValue("CNF_PRUMED",aParcel[nCount,4])
	oModelCNF:SetValue("CNF_TXMOED",aParcel[nCount,5])
	oModelCNF:SetValue("CNF_MAXPAR",nParcelas)
	If !( nPeriod == 4 )
		oModelCNF:SetValue("CNF_PERIOD",CValToChar(nPeriod))
		oModelCNF:SetValue("CNF_DIAPAR",nDias)
	Else
		oModelCNF:SetValue("CNF_CONDPG",cCondPg)
	EndIf
	
	//-- Tratamento para remover da grid as linha deletadas
	If oModelCNF:GetLine() # nCount
		nFor := oModelCNF:GetLine()
		oModelCNF:LineShift(nCount,nFor)
		oModelCNF:GoLine(nFor)
		oModelCNF:DeleteLine(.T., .T.)		
		oModelCNF:GoLine(nCount)		
	EndIf
	
	//-- Inclui as parcelas do cronograma fisico
	If lFisico .And. !Empty(aCrgFis)
		oModel:GetModel("CALC_CNS"):LoadValue("TCNS_PARC",aParcel[nCount,1])
		
		For nFor := 1 to Len(aCrgFis[nCount])
			//-- Caso a linha nao esteja em branco, adiciona uma linha
			If !Empty(oModelCNS:GetValue("CNS_ITEM"))
				oModelCNS:SetNoInsertLine(.F.)	
				nNewLine := oModelCNS:AddLine()
				oModelCNS:GoLine( nNewLine )
				oModelCNS:SetNoInsertLine(.T.)
			EndIf
			
			oModelCNS:SetValue("CNS_PARCEL",aParcel[nCount,1])
			oModelCNS:LoadValue("CNS_ITEM",aCrgFis[nCount,nFor,4])
			oModelCNS:SetValue("CNS_PRODUT",aCrgFis[nCount,nFor,3])
			oModelCNS:SetValue("CNS_DESCRI",Posicione("SB1",1,xFilial("SB1")+aCrgFis[nCount,nFor,3],"B1_DESC"))
			oModelCNS:SetValue("CNS_DISTSL",aCrgFis[nCount,nFor,1])
			oModelCNS:SetValue("CNS_PRVQTD",aCrgFis[nCount,nFor,1])
			oModelCNS:SetValue("CNS_RLZQTD",0)
			oModelCNS:LoadValue("CNS_SLDQTD",aCrgFis[nCount,nFor,1])
			oModelCNS:SetValue("CNS_TOTQTD",aCrgFis[nCount,nFor,2])
			oModelCNS:SetValue("CNS_ITOR","")
		Next nFor
	EndIf
Next nCount

//-- Tratamento para remover linhas deletadas da tela
oModelCNF:SetNoDeleteLine(.F.)
While oModelCNF:IsDeleted(oModelCNF:Length())
	oModelCNF:GoLine(oModelCNF:Length())
	oModelCNF:DeleteLine(.T., .T.)		
End
oModelCNF:SetNoDeleteLine(.T.)

If lFisico
	oModelCNF:SetNoUpdateLine(.T.)
EndIf

//-- Atualiza a planilha com o cronograma
oModelCNA:SetNoUpdateLine(.F.)
oModelCNA:SetValue("CNA_CRONOG"	,oModelCNF:GetValue("CNF_NUMERO"))
oModelCNA:SetNoUpdateLine(!lCNAUpd)

//-- Se tiver cronog. fisico, nao permite alteracao no grid
If lFisico
	oModelCNF:SetNoUpdateLine(.T.)
EndIf

RestArea(aArea)
Return

//-------------------------------------------------------------------
/*{Protheus.doc} CN300AjFis
Rotina para ajustar as parcelas do cronograma fisico

@param aParcel		Parcelas do cronograma financeiro
@param aCrgFis		Parcelas do cronograma fisico	
@param aItCrgFis	Array com os itens utilizados no cronograma
@param nVlrPlan		Valor total da planilha

@author Leandro.Moura
@since 07/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300AjFis(aParcel,aCrgFis,aItCrgFis,nVlrPlan,nParcelas)
Local aArea	   	:= GetArea()
Local aItens		:= CN300GetPIt()
Local nQtdePv		:= 0
Local nTamPRVQTD	:= TamSX3("CNS_PRVQTD")[2]
Local nCount		:= 0
Local nFor			:= 0
Local nVlrParc		:= 0
Local nVlrTot		:= 0

//-- Verifica as quantidades restantes dos itens do cronograma fisico 
For nCount := 1 to Len(aItCrgFis)
	If aItCrgFis[nCount,3] != 0		
		//-- Converte o resto em um numero inteiro
		nQtdRest := Round((aItCrgFis[nCount,3] * (10**nTamPRVQTD)), 2)			
		
		//-- Tratamento caso o resto seja maior que o numero de parcelas
		While nQtdRest > 0
			//-- Realiza o rateio da quantidade restante a partir da ultima parcela
			For nFor := nParcelas To 1 Step -1
				If nQtdRest <= 0
					Exit
				EndIf				
				aCrgFis[nFor,nCount,1] += (10** (-nTamPRVQTD) * IIf(aItCrgFis[nCount,3]<0,-1,1))
				nQtdRest -= 1
			Next nFor
		End
	EndIf
Next nCount

//-- Recalcula valor das parcelas 
For nCount := 1 to nParcelas
	//-- Total de todos os itens do cronograma fisico
	For nFor := 1 to Len(aCrgFis[nCount])
		nQtdePv := aCrgFis[nCount,nFor,1]
		nDescon := aItens[nFor,8] / nParcelas
		nVlrParc += (aItens[nFor,7]*nQtdePv) - nDescon
	Next nFor
    
	//-- Atualiza o valor da parcela
	aParcel[nCount,3] := Round(nVlrParc,TamSx3("CNF_VLPREV")[2])

	//-- Armazena soma do total das parcelas
	nVlrParc	:= 0
	nVlrTot 	+= aParcel[nCount,3]
Next nCount

//-- Ajusta o valor financeiro na ultima parcela
If nVlrPlan # nVlrTot
	aParcel[Len(aParcel),3] += (nVlrPlan - nVlrTot)
EndIf

RestArea(aArea)
Return

//-------------------------------------------------------------------
/*{Protheus.doc} CN300TpCtr
Rotina para bloquear partes do modelo conforme tipo do contrato

@author Leandro.Moura
@since 15/10/2013
@version P11.90
*/                         	
//------------------------------------------------------------------- 
Function CN300TpCtr(oModel)
Local lRet			:= .T.
Local lVldCpo 		:= .F.
Local lHelpFis		:= .F.
Local nX			:= 0
Local aSaveLines	:= FWSaveRows()
Local oModelCN9	:= NIL
Local oModelCNA	:= NIL
Local oModelCNB	:= NIL
Local oModelCNC	:= NIL
Local oModelCNF	:= NIL
Local oModelCNS	:= NIL
Local oModelCNV	:= NIL
Local oModelCNW	:= NIL

//-- Caso chamada pelo valid do campo, inicializa variaveis
If Empty(oModel)
	lVldCpo := .T.
	oModel := FWModelActive()
EndIf

oModelCN9	:= oModel:GetModel("CN9MASTER")
oModelCNA	:= oModel:GetModel("CNADETAIL")
oModelCNB	:= oModel:GetModel("CNBDETAIL")
oModelCNC	:= oModel:GetModel("CNCDETAIL")
oModelCNF	:= oModel:GetModel("CNFDETAIL")
oModelCNS	:= oModel:GetModel("CNSDETAIL")
oModelCNV	:= oModel:GetModel("CNVDETAIL")
oModelCNW	:= oModel:GetModel("CNWDETAIL")

CN1->(dbSetOrder(1))
If !CN1->(dbSeek(xFilial("CN1")+If(lVldCpo,FWFldGet("CN9_TPCTO"),CN9->CN9_TPCTO)))
	Help(" ",1,"REGNOIS")
	lRet := .F.
EndIf

If lRet .And. CN1->CN1_ESPCTR # FWFldGet("CN9_ESPCTR")
	Aviso(STR0090,STR0095,{"OK"}) //-- A espécie do tipo de contrato informado é diferente da espécie do contrato que está sendo editado. 
	lRet := .F.
EndIf

If lRet .And. !Empty(FWFldGet("CN9_CODED")) .And. CN1->CN1_CTRFIX # "1"
	Aviso(STR0090,STR0094,{"OK"})
	lRet := .F. 
EndIf

//-- Realiza tratamentos para troca do tipo de contrato
If lRet
	//-- Se contrato de edital, bloqueia alteracao de clientes/fornecedores
	If !Empty(CN9->CN9_CODED)
		CNTA300BlMd(oModelCNC,.T.)
	EndIf
	
	//-- Se contrato de medicao eventual, bloqueia cronogramas
	If CN1->CN1_MEDEVE == "1"
		CNTA300BlMd(oModelCNF,.T.)
		CNTA300BlMd(oModelCNS,.T.)
		
		//-- Deleta cronogramas que possam ter sido adicionados
		oModelCNF:SetNoDeleteLine(.F.)
		oModelCNS:SetNoDeleteLine(.F.)
		CNTA300DlMd(oModelCNF,'CNF_PARCEL')
		CNTA300DlMd(oModelCNS,'CNS_ITEM')
		oModelCNF:SetNoDeleteLine(.T.)
		oModelCNS:SetNoDeleteLine(.T.)
		
	//-- Se contrato de medicao nao eventual e com crg fisico, bloqueia financeiro e libera fisico
	ElseIf CN1->CN1_CROFIS == "1"
		CNTA300BlMd(oModelCNF,.T.)
		CNTA300BlMd(oModelCNS,.T.,.T.)
				
		//-- Tratamento para adicionar cronograma fisico quando alterado o tipo de contrato e ja possui itens.
		For nX := 1 To oModelCNA:Length()
			oModelCNA:GoLine(nX)
			If !oModelCNA:IsDeleted() .And. oModelCNA:GetValue("CNA_VLTOT") > 0
				If !oModelCNF:IsDeleted() .And. !Empty(oModelCNF:GetValue("CNF_PARCEL")) .And.;	//-- Se possui cronograma fisico
						(oModelCNS:IsDeleted() .Or. Empty(oModelCNS:GetValue("CNS_ITEM")))			//-- e não financeiro
					
					//-- Deleta cronograma da planilha
					CN300DelCrg(.T.)
					lHelpFis := .T.
					//-- Funcao que cria o crg fisico a partir do cronograma financeiro
					//CN300CriCF(oModel)
				EndIf
			EndIf
		Next nX
		
		If lHelpFis
			Aviso(STR0090,STR0096,{"OK"})
		EndIf	
		
	//-- Se contrato de medicao nao eventual e sem crg fisico, libera financeiro e bloqueia fisico
	Else
		CNTA300BlMd(oModelCNF,.T.,.T.)
		CNTA300BlMd(oModelCNS,.T.)
			
		//-- Deleta cronogramas fisicos que possam ter sido adicionados
		oModelCNS:SetNoDeleteLine(.F.)
		For nX := 1 To oModelCNF:Length()
			oModelCNF:GoLine(nX)
			CNTA300DlMd(oModelCNS,'CNS_ITEM')
		Next nX
		oModelCNS:SetNoDeleteLine(.T.)
	EndIf
	
	//-- Se contrato nao fixo ou de edital, bloqueia planilha e itens
	If CN1->CN1_CTRFIX # "1" .Or. !Empty(CN9->CN9_CODED) 		
		//-- Se contrato nao fixo
		If CN1->CN1_CTRFIX # "1"
			CNTA300BlMd(oModelCNA,.F.)
			CNTA300BlMd(oModelCNB,.F.)
			
			//-- Deleta planilhas que possam ter sido adicionadas
			CNTA300DlMd(oModelCNA,'CNA_TIPPLA')
			
			//-- Se contrato com previsao financeira, limpa valor inicial do contrato para nova digitação
			If lVldCpo .And. CN1->CN1_VLRPRV == "1"
				oModelCN9:LoadValue('CN9_VLINI',0)
			EndIf
		EndIf
		
		CNTA300BlMd(oModelCNA,.T.)
		CNTA300BlMd(oModelCNB,.T.)
				
	//-- Se contrato fixo, atualiza valor inicial do contrato
	ElseIf CN1->CN1_CTRFIX == "1"
		oModelCN9:LoadValue('CN9_VLINI',CNTA300VlIn(oModel))
		CNTA300BlMd(oModelCNA,.F.)
		CNTA300BlMd(oModelCNB,.F.)
	EndIf
	
	//-- Se contrato com crg contabil, libera edicao de linhas nos modelos
	If CN1->CN1_CROCTB == "1"
		CNTA300BlMd(oModelCNV,.T.,.T.)
		CNTA300BlMd(oModelCNW,.T.,.T.)
		
	//-- Se nao, bloqueia modelos
	Else
		CNTA300BlMd(oModelCNV,.T.)
		CNTA300BlMd(oModelCNW,.T.)
		
		//-- Deleta cronogramas que possam ter sido adicionados
		oModelCNV:SetNoDeleteLine(.F.)
		oModelCNW:SetNoDeleteLine(.F.)
		CNTA300DlMd(oModelCNV,'CNV_NUMERO')
		CNTA300DlMd(oModelCNW,'CNW_PARCEL')
		oModelCNV:SetNoDeleteLine(.T.)
		oModelCNW:SetNoDeleteLine(.T.)
	EndIf
EndIf

FWRestRows(aSaveLines)
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300CriCF
Função que cria o cronograma físico a partir do cronograma financeiro
para caso de troca do tipo de contrato

@param oModel Modelo de dados
@author andre.oliveira
@since 06/12/2013
@version P11.90
*/                         	
//------------------------------------------------------------------- 
Static Function CN300CriCF(oModel)
Local nItem		:= 0
Local nFinanc		:= 0
Local nQuant		:= 0
Local nQuantTot	:= 0
Local nDecCNS		:= TamSX3("CNS_PRVQTD")[2]
Local aPercsCNF	:= {}
Local oModelCNA	:= oModel:GetModel("CNADETAIL")
Local oModelCNB	:= oModel:GetModel("CNBDETAIL")
Local oModelCNF	:= oModel:GetModel("CNFDETAIL")
Local oModelCNS	:= oModel:GetModel("CNSDETAIL")

CNTA300BlMd(oModelCNS,.F.)
For nItem := 1 To oModelCNB:Length()
	oModelCNB:GoLine(nItem)
	If !oModelCNB:IsDeleted() .And. !Empty(oModelCNB:GetValue("CNB_PRODUT")) .And. !Empty(oModelCNB:GetValue("CNB_QUANT"))
		//-- Adiciona item no cronograma fisico
		CN300AddFis(oModel,FWFldGet("CNB_ITEM"),FWFldGet("CNB_PRODUT"),FWFldGet("CNB_QUANT"),.T.)
		nQuantTot := 0
		
		//-- Percorre parcelas distribuindo as quantidades
		For nFinanc := 1 To oModelCNF:Length()
			oModelCNF:GoLine(nFinanc)
			If !oModelCNF:IsDeleted() .And. !Empty(oModelCNF:GetValue("CNF_COMPET"))
				If Len(aPercsCNF) < nFinanc
					aAdd(aPercsCNF,oModelCNF:GetValue("CNF_VLPREV") / oModelCNA:GetValue("CNA_VLTOT"))
				EndIf
		
				nQuant := NoRound(aPercsCNF[nFinanc] * oModelCNB:GetValue("CNB_QUANT"),nDecCNS)
								
				oModelCNS:GoLine(oModelCNS:Length())
				//-- Se ultima parcela, trata possivel arredondamento
				If nFinanc == oModelCNF:Length() .And. Abs((nQuantTot+nQuant) - oModelCNB:GetValue("CNB_QUANT")) == 0.01
					oModelCNS:SetValue("CNS_PRVQTD",oModelCNB:GetValue("CNB_QUANT") - nQuantTot)
				Else
					oModelCNS:SetValue("CNS_PRVQTD",nQuant)
					nQuantTot += nQuant
				EndIf
			EndIf
		Next nFinanc	 
	EndIf
Next nItem
CNTA300BlMd(oModelCNS,.T.,.T.)

Return

//-------------------------------------------------------------------
/*{Protheus.doc} CN300VldFis
Rotina para validacao do cronograma fisico

@param oModel		Model da rotina
@param oModelCNF	Model da tabela CNF - Cronograma Financeiro

@author Leandro.Moura
@since 15/10/2013
@version P11.90
*/                         	
//------------------------------------------------------------------- 
Static Function CN300VldFis(oModel,oModelCNF)
Local lRet	   		:= .T.
Local aItens		:= {}
Local nFinan   	:= 0
Local nFisic   	:= 0
Local oModelCNS 	:= oModel:GetModel("CNSDETAIL")
Local oModelCNB 	:= oModel:GetModel("CNBDETAIL")
Local aSaveLines	:= FWSaveRows()

//-- Posiciona no cronograma financeiro
For nFinan := 1 To oModelCNF:Length()
	oModelCNF:GoLine(nFinan)	
	If !(oModelCNF:IsDeleted()) .And. !Empty(oModelCNF:GetValue("CNF_COMPET"))
		If Empty(aItens)
			For nFisic := 1 To oModelCNS:Length()
				aAdd(aItens,0)
			Next nFisic
		EndIf
		For nFisic := 1 To oModelCNS:Length()
			oModelCNS:GoLine(nFisic)
			If !(oModelCNS:IsDeleted()) .And. !Empty(oModelCNS:GetValue("CNS_ITEM"))
				aItens[nFisic] += oModelCNS:GetValue("CNS_PRVQTD")
			EndIf			
		Next nFisic 
	EndIf
Next nFinan

For nFisic := 1 To Len(aItens)
	oModelCNB:GoLine(nFisic) 
	If Round(aItens[nFisic],TamSX3("CNB_QUANT")[2]) # oModelCNB:GetValue("CNB_QUANT")
		Help(" ",1,"CN300PRDFIS") //-- O saldo físico dos itens não foram distríbuidos corretamente entre as parcelas.
		lRet := .F.
		Exit
	EndIf
Next nFisic 

FWRestRows(aSaveLines)
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300AddFis
Rotina para adicionar o produto no cronograma fisico

@param oModel		Model do contrato
@param cItPlan	Numero do item da planilha
@param cProd		Produto do item da planilha
@param nQtde		Qtde. do produto do item da planilha
@param lDeleta	Indica se deleta as linhas deletadas

@author Leandro.Moura
@since 16/10/2013
@version P11.90
*/                         	
//------------------------------------------------------------------- 
Static Function CN300AddFis(oModel,cItPlan,cProd,nQtde,lDeleta)
Local cParcCrg		:= ""
Local cDescPrd		:= ""
Local nNewLine		:= 0
Local nFinan		:= 0
Local aSaveLines	:= FWSaveRows()
Local oModelCNF	:= oModel:GetModel("CNFDETAIL")
Local oModelCNS	:= oModel:GetModel("CNSDETAIL")

Default lDeleta := .F.

//-- Posiciona no cronograma financeiro
For nFinan := 1 to oModelCNF:Length()
	oModelCNF:GoLine(nFinan)
	
	If !(oModelCNF:IsDeleted()) .And. !Empty(oModelCNF:GetValue("CNF_COMPET"))
		If oModelCNS:Length() >= Val(cItPlan) .And. !oModelCNS:IsDeleted(Val(cItPlan)) .And. !Empty(oModelCNS:GetValue("CNS_ITEM",Val(cItPlan)))
			Exit
		EndIf
		
		If lDeleta .And. Val(cItPlan) == 1
			oModel:GetModel("CALC_CNS"):LoadValue("TCNS_VTOT",0)
			//oModelCNF:SetNoUpdateLine(.F.)
			//oModelCNF:SetValue("CNF_VLPREV",0)
			//oModelCNF:SetNoUpdateLine(.T.)
		EndIf
	     
		cParcCrg := oModelCNF:GetValue("CNF_PARCEL") 
		cDescPrd := Posicione("SB1",1,xFilial("SB1")+cProd,"B1_DESC")
		
		oModel:GetModel("CALC_CNS"):LoadValue("TCNS_PARC",cParcCrg) 
	    
		//-- Adiciona linha no grid do cronog. fisico
		If oModelCNS:IsDeleted() .Or. !Empty(oModelCNS:GetValue("CNS_ITEM"))
			oModelCNS:SetNoInsertLine(.F.)
			nNewLine := oModelCNS:AddLine()
			oModelCNS:GoLine(nNewLine)
			oModelCNS:SetNoInsertLine(.T.)
		EndIf		
		
		//-- Adiciona produto na parcela do cronog. fisico
		oModelCNS:SetValue("CNS_PARCEL",cParcCrg)
		oModelCNS:LoadValue("CNS_ITEM",cItPlan)
		oModelCNS:SetValue("CNS_PRODUT",cProd)
		oModelCNS:SetValue("CNS_DESCRI",cDescPrd)
		oModelCNS:SetValue("CNS_PRVQTD",0)
		oModelCNS:SetValue("CNS_RLZQTD",0)
		oModelCNS:LoadValue("CNS_SLDQTD",0)
		oModelCNS:SetValue("CNS_DISTSL",nQtde)
		oModelCNS:SetValue("CNS_TOTQTD",nQtde)
		oModelCNS:SetValue("CNS_ITOR","")
		
		If lDeleta .And. oModelCNS:GetLine() # Val(cItPlan)
			oModelCNS:LineShift(oModelCNS:GetLine(),Val(cItPlan))
		EndIf
	EndIf
	
	If lDeleta
		//-- Tratamento para remover linhas deletadas da tela
		oModelCNS:SetNoDeleteLine(.F.)
		While oModelCNS:IsDeleted(oModelCNS:Length())
			oModelCNS:GoLine(oModelCNS:Length())
			oModelCNS:DeleteLine(.T.,.T.)
		End
		oModelCNS:SetNoDeleteLine(.T.)
	EndIf
Next nFinan

FWRestRows(aSaveLines)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CN300Docum
Visualiza o banco de conhecimento.
@author antenor.silva
@return Nil
@since 16/10/2013
@version 1.0
/*/
//------------------------------------------------------------------
Function CN300Docum()
Private aRotina	:= MenuDef()
Private cCadastro	:= STR0071		//"Contratos - Documentos"
Return MsDocument('CN9',CN9->(Recno()),8)

//-------------------------------------------------------------------
/*{Protheus.doc} CN300InFis
Inicializador padrão do campo CNS_PRODUT 

@author Leandro.Moura
@since 16/10/2013
@version P11.90
*/                         	
//------------------------------------------------------------------- 
Function CN300InFis()
Local aArea	:= GetArea()
Local cReadVar	:= SubStr(AllTrim(ReadVar()),4)
Local xRet		:= NIL
Local cProd	:= ""
Local cContra	:= CN9->CN9_NUMERO
Local cRevisa	:= CN9->CN9_REVISA
Local cPlanil	:= CNS->CNS_PLANI
Local cItemPl	:= CNS->CNS_ITEM

If cReadVar == "CNS_PRODUT" 
	//-- Busca o produto utilizando o item da planilha
	xRet := Posicione("CNB",1,xFilial("CNB")+cContra+cRevisa+cPlanil+cItemPl,"CNB_PRODUT")
ElseIf cReadVar == "CNS_DESCRI" 
	//-- Busca a descricao do produto utilizando o item da planilha
	cProd := Posicione("CNB",1,xFilial("CNB")+cContra+cRevisa+cPlanil+cItemPl,"CNB_PRODUT")
	xRet  := Posicione("SB1",1,xFilial("SB1")+cProd,"B1_DESC")
ElseIf cReadVar == "CNS_TOTQTD"
	xRet := Posicione("CNB",1,xFilial("CNB")+cContra+cRevisa+cPlanil+cItemPl,"CNB_QUANT")
EndIf
	
RestArea(aArea)
Return xRet

//-------------------------------------------------------------------
/*{Protheus.doc}CNTA300ItF()
Rotina para carga das planilhas dos produtos que possuem SC's

@author Matheus Lando Raimundo
@since 30/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CNTA300ItF(oModel,cCodEdt,cNumPro,cRevisa,cFilEdt,cFilEnt,cCodFor,cLoja,lLote,cLote)
Local oCNADetail	:= oModel:GetModel("CNADETAIL") 
Local oCNBDetail	:= oModel:GetModel("CNBDETAIL")
Local oCNZDetail	:= oModel:GetModel("CNZDETAIL")
Local oCNCDetail	:= oModel:GetModel("CNCDETAIL")
Local cAliasCP4	:= GetNextAlias()
Local cItemRat 	:= Replicate("0", (TamSx3('CNZ_ITEM')[1]))
Local lRateio		:= .F.
Local cSeekCNZ		:= ""
Local lRet			:= .F.
Local cRelacao		:= ""
Local cTpPla		:= SuperGetMV("MV_TPPLA", .T., "")
Local cItPla		:= Replicate("0", (TamSx3('CNA_NUMERO')[1]))
Local cItem		:= Replicate("0", (TamSx3('CNB_ITEM')[1]))
Local lFirst		:= .T.
Local aRetorno		:= aR()
Local nQuant		:= 0
Local nPosNCtr		:= 0
Local cReman		:= ""

If lLote
	cRelacao := '% AND CP4.CP4_LOTE = CO3.CO3_LOTE%'  
Else
	cRelacao := '% AND CP4.CP4_CODPRO = CO3.CO3_CODPRO%'
	cLote     := '%(' + "'" + CriaVar('CO2_LOTE', .F.) +  "'" + ')%' 
EndIf

If CO1->CO1_REMAN
	cReman := 	" AND CO2.CO2_REMAN = 'T'"
EndIf
cReman := '%'+cReman+'%'

BeginSQL Alias cAliasCP4

	SELECT SC1.C1_FILENT, C1_PRODUTO, SC1.C1_UM, SC1.C1_NUM, SC1.C1_ITEM, CO3.CO3_VLUNIT, SUM(SC1.C1_QUANT) C1_QUANT,
			SC1.C1_RATEIO, SC1.C1_CC, SC1.C1_CLVL, SC1.C1_CONTA, SC1.C1_ITEMCTA, CO3.CO3_CODIGO, CO2.CO2_ITEM, CP6.CP6_PRCUN, CO3.CO3_LOTE	 
	FROM %table:CP4% CP4	
		INNER JOIN %table:SC1% SC1 ON CP4.CP4_FILIAL      = %xFilial:CP4%				 
								    	  AND CP4.CP4_NUMSC  = SC1.C1_NUM 
								    	  AND CP4.CP4_ITEMSC = SC1.C1_ITEM
		
		INNER JOIN %table:CO2% CO2 ON CP4.CP4_FILIAL 		= CO2.CO2_FILIAL 
									  	  AND CP4.CP4_CODEDT = CO2.CO2_CODEDT 
								      	  AND CP4.CP4_NUMPRO = CO2.CO2_NUMPRO   
								      	  AND CP4.CP4_REVISA = CO2.CO2_REVISA  
								          AND CP4.CP4_CODPRO = CO2.CO2_CODPRO
								          AND CP4.CP4_LOTE   = CO2.CO2_LOTE  
		
		INNER JOIN %table:CO3% CO3 ON CP4.CP4_FILIAL  		= CO3.CO3_FILIAL 	  
										  AND CP4.CP4_CODEDT  = CO3.CO3_CODEDT
										  AND CP4.CP4_NUMPRO  = CO3.CO3_NUMPRO  
										  AND CP4.CP4_REVISA  = CO3.CO3_REVISA 									    	
								    	  %exp:cRelacao%
								    			
		LEFT JOIN %table:CP6% CP6  ON CP4.CP4_FILIAL       = CP6.CP6_FILIAL
										  AND CP4.CP4_CODEDT  = CP6.CP6_CODEDT
										  AND CP4.CP4_NUMPRO  = CP6.CP6_NUMPRO
										  AND CP4.CP4_REVISA  = CP6.CP6_REVISA
										  AND CP4.CP4_LOTE    = CP6.CP6_LOTE				
										  AND CP4.CP4_CODPRO  = CP6.CP6_CODPRO
										  AND CP6.%NotDel%									    	
										       					
	WHERE CP4.CP4_FILIAL  = %exp:cFilEdt%
		AND CP4.CP4_CODEDT = %exp:cCodEdt%
		AND CP4.CP4_NUMPRO = %exp:cNumPro% 		
		AND CP4.CP4_REVISA = %exp:cRevisa%		
		AND CP4.CP4_LOTE   IN %exp:cLote%		
		AND SC1.C1_FILENT  = %exp:cFilEnt%
		AND CO3.CO3_CODIGO = %exp:cCodFor%
		AND CO3.CO3_LOJA   = %exp:cLoja%
		AND CO3.CO3_STATUS = '5'
		AND CP4.%NotDel%
		AND SC1.%NotDel%
		AND CO2.%NotDel%
		AND CO3.%NotDel%		
						
	GROUP BY SC1.C1_FILENT, C1_PRODUTO, SC1.C1_UM, CO2.CO2_QUANT , CO3.CO3_VLUNIT, SC1.C1_NUM, SC1.C1_ITEM,
			  SC1.C1_RATEIO, SC1.C1_CC, SC1.C1_CLVL, SC1.C1_CONTA, SC1.C1_ITEMCTA, CO3.CO3_CODIGO, CO2.CO2_ITEM, CP6.CP6_PRCUN, CO3.CO3_LOTE   	 	  	    	 	  	 
	ORDER BY SC1.C1_FILENT
							
EndSql

lRet := (cAliasCP4)->(!EOF())
While (cAliasCP4)->(!EOF())
	//-- Caso o produto esteja vinculado a uma SC.
	If lFirst
		lFirst := .F.
		cItem  := Replicate("0",TamSx3('CNB_ITEM')[1])
				
		If cItPla <> Replicate("0",TamSx3('CNA_NUMERO')[1])
			oCNADetail:AddLine()
		EndIf			
				
		cItPla := Soma1(cItPla)
				
		//-- Carrega dados da Planilha
		oCNADetail:SetValue('CNA_FORNEC',oCNCDetail:GetValue('CNC_CODIGO'))
		oCNADetail:SetValue('CNA_TIPPLA',cTpPla)		
		oCNADetail:SetValue('CNA_NUMERO',cItPla)		
		oCNADetail:SetValue('CNA_DTINI',dDataBase)		
	EndIf
			
	If cItem <> Replicate("0",TamSx3('CNB_ITEM')[1])
		oCNBDetail:AddLine()	
	EndIf			
				
	//-- Carrega Itens da planilha
	cItem := Soma1(cItem)
	oCNBDetail:SetValue('CNB_ITEM',cItem)
	oCNBDetail:SetValue('CNB_PRODUT',(cAliasCP4)->C1_PRODUTO)		
	aRetorno := aR()
	nPosNCtr := aScan(aRetorno,{|x| x[2] + x[8] == (cAliasCO2)->CO2_CODPRO + (cAliasCO2)->CO3_LOTE })
	If CO1->CO1_REMAN .And. nPosNCtr > 0
		nQuant := aRetorno[nPosNCtr,3]
		oCNBDetail:SetValue('CNB_QUANT',nQuant)
	Else
		oCNBDetail:SetValue('CNB_QUANT',(cAliasCP4)->C1_QUANT)
	EndIf
	oCNBDetail:SetValue('CNB_GCPIT',(cAliasCP4)->CO2_ITEM)
	oCNBDetail:SetValue('CNB_GCPLT',(cAliasCP4)->CO3_LOTE)
	oCNBDetail:SetValue('CNB_NUMSC',(cAliasCP4)->C1_NUM)
	oCNBDetail:SetValue('CNB_ITEMSC',(cAliasCP4)->C1_ITEM)
	
	If !lLote
		oCNBDetail:SetValue('CNB_VLUNIT',(cAliasCP4)->CO3_VLUNIT)
		oCNBDetail:SetValue('CNB_VLTOTR',(cAliasCP4)->CO3_VLUNIT * oCNBDetail:GetValue('CNB_QUANT'))
	Else
		oCNBDetail:SetValue('CNB_VLUNIT',(cAliasCP4)->CP6_PRCUN)
		oCNBDetail:SetValue('CNB_VLTOTR',(cAliasCP4)->CP6_PRCUN * oCNBDetail:GetValue('CNB_QUANT'))				
	EndIf
	
	//-- Verifica se possui rateio, caso sim alimenta o model CNZ
	SCX->(dbSetOrder(1))
	lRateio := SCX->(dbSeek(cSeekCNZ := xFilial("SCX")+(cAliasCP4)->(C1_NUM+C1_ITEM)))
			
	If lRateio
		cItemRat := Replicate("0",TamSx3('CNZ_ITEM')[1])

		While SCX->(!EOF()) .And. SCX->(CX_FILIAL+CX_SOLICIT+CX_ITEMSOL) == cSeekCNZ 
			If cItemRat <> Replicate("0",TamSx3('CNZ_ITEM')[1])
				oCNZDetail:AddLine()		
			EndIf
		
			cItemRat := Soma1(cItemRat)		
			oCNZDetail:SetValue('CNZ_ITEM',cItemRat)
			oCNZDetail:SetValue('CNZ_PERC', SCX->CX_PERC)
			oCNZDetail:SetValue('CNZ_CC',SCX->CX_CC)		
			oCNZDetail:SetValue('CNZ_CONTA',SCX->CX_CONTA)
			oCNZDetail:SetValue('CNZ_ITEMCT',SCX->CX_ITEMCTA)
			oCNZDetail:SetValue('CNZ_CLVL',SCX->CX_CLVL)
			SCX->(dbSkip())			
		End			
	Else		
		oCNBDetail:SetValue('CNB_CC',(cAliasCP4)->C1_CC)
		oCNBDetail:SetValue('CNB_CLVL',(cAliasCP4)->C1_CLVL)		
		oCNBDetail:SetValue('CNB_CONTA',(cAliasCP4)->C1_CONTA)
		oCNBDetail:SetValue('CNB_ITEMCT',(cAliasCP4)->C1_ITEMCTA)																											
	EndIf
					
	(cAliasCP4)->(dbSkip())
End
	
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc}CNTA300xEfl()
Rotina para geração do Contrato a partir do Edital

@author Matheus Lando Raimundo
@since 30/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CNTA300xEfl(oModel200,oModel300,cFilEdt,cFilEnt,cCodFor,cLoja,lLote,cLote,aFilsEnv)					  
Local oCN9Master	:= oModel300:GetModel('CN9MASTER')
Local cCodEdt		:= oModel200:GetModel('CO1MASTER'):GetValue('CO1_CODEDT')
Local cNumPro		:= oModel200:GetModel('CO1MASTER'):GetValue('CO1_NUMPRO')
Local cRevisa		:= oModel200:GetModel('CO1MASTER'):GetValue('CO1_REVISA')
Local cItPla		:= Replicate("0",TamSx3('CNA_NUMERO')[1])
Local cItCNB		:= Replicate("0",TamSx3('CNB_ITEM')[1])
Local nLinhaPla	:= 0
Local lVenda		:= oModel200:GetModel('CO1MASTER'):GetValue('CO1_GERDOC') == "2"

oCN9Master:SetValue('CN9_ESPCTR',If(!lVenda,'1','2'))
oCN9Master:SetValue('CN9_DTINIC',dDataBase)
oCN9Master:SetValue('CN9_UNVIGE','4')
oCN9Master:SetValue('CN9_CODED',cCodEdt)
oCN9Master:SetValue('CN9_NUMPR',cNumPro)

CNTA300BlMd(oModel300:GetModel('CNBDETAIL'),.F.)
CNTA300BlMd(oModel300:GetModel('CNZDETAIL'),.F.)
CNTA300BlMd(oModel300:GetModel('CNCDETAIL'),.F.)

//-- Função que cria os itens das planilhas com os produtos das SC's.
If !Empty(cFilEnt) 
	CNTA300ItF(oModel300,cCodEdt,cNumPro,cRevisa,cFilEdt,cFilEnt,cCodFor,cLoja,lLote,cLote)
Else	
	//-- Função que cria os itens das planilhas com as sobras das quantidades.
	nLinhaPla := CNTA300Rst(oModel300,cCodEdt,cNumPro,cRevisa,cCodFor,cLoja,@cItPla,@cItCNB,aFilsEnv,lLote,cLote,nLinhaPla)

	//-- Função que cria os itens das planilhas para os produtos sem SC's.
	CNTA300Pss(oModel300,cCodEdt,cNumPro,cRevisa,cCodFor,cLoja,@cItPla,@cItCNB,aFilsEnv,lLote,cLote,nLinhaPla)			    				
EndIf	

CNTA300BlMd(oModel300:GetModel('CNBDETAIL'),.T.)
CNTA300BlMd(oModel300:GetModel('CNZDETAIL'),.T.)
CNTA300BlMd(oModel300:GetModel('CNCDETAIL'),.T.)
CNTA300BlMd(oModel300:GetModel('CNADETAIL'),.T.,.T.)

Return Nil

//-------------------------------------------------------------------
/*{Protheus.doc} CN300VlrCTB
Inicializador padrão do campo CNV_TOTCRG

@author Leandro.Moura
@since 16/10/2013
@version P11.90
*/                         	
//------------------------------------------------------------------- 
Function CN300VlrCTB()
Local aArea	:= GetArea()
Local nRet		:= 0

//-- Monta query para buscar o total do cronograma contabil
BeginSQL Alias "TMPCNW"
	SELECT 	SUM(CNW_VLPREV) AS VLRCRON
	FROM %Table:CNW% CNW
	WHERE CNW.%NotDel% AND
		CNW.CNW_FILIAL = %xFilial:CNW% AND
		CNW.CNW_CONTRA = %Exp:CN9->CN9_NUMERO% AND
		CNW.CNW_REVISA = %Exp:CN9->CN9_REVISA% AND
		CNW.CNW_NUMERO = %Exp:CNV->CNV_NUMERO%
EndSQL

//-- Retorna o valor total do cronograma
If TMPCNW->(!EOF())
	nRet := TMPCNW->VLRCRON
EndIf

TMPCNW->(dbCloseArea())

RestArea(aArea)
Return nRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300CtbPre
Rotina para tratamento no pre valid do grid de itens do cronog. contabil

@param nLine	Linha atual
@param cAction	Acao do usuario
@param cCampo	Campo em memoria
@param xValue	Valor em memoria

@author Leandro.Moura
@since 17/10/2013
@version P11.90
*/                         	
//------------------------------------------------------------------- 
Static Function CN300CtbPre(nLine,cAction,cCampo,xValue)
Local lRet 		:= .T.
Local nVlrAtu		:= 0
Local nVlrCrg		:= 0
Local oModel 		:= FWModelActive()
Local oModelCNV 	:= oModel:GetModel("CNVDETAIL")
Local oModelCNW 	:= oModel:GetModel("CNWDETAIL")
Local lExclui		:= oModel:GetOperation() == MODEL_OPERATION_DELETE

//-- Tratamento para gatilhar o valor total do cronograma
If !lExclui .And. cAction == 'SETVALUE' .And. cCampo == "CNW_VLPREV"
	nVlrAtu := oModelCNW:GetValue("CNW_VLPREV")
	nVlrCrg := (oModelCNV:GetValue("CNV_TOTCRG")+xValue) - nVlrAtu
	oModelCNV:LoadValue("CNV_TOTCRG",nVlrCrg)
EndIf

Return lRet   

//-------------------------------------------------------------------
/*{Protheus.doc} CN300VldCtb
Rotina para validacao do cronog. contabil da planilha

@param oModel		Model da rotina 
@param oModelCNA	Model da tabela CNA - Planilhas

@author Leandro.Moura
@since 17/10/2013
@version P11.90
*/                         	
//------------------------------------------------------------------- 
Static Function CN300VldCtb(oModel,oModelCNA)
Local lRet	   		:= .T.
Local nVlrPlan		:= oModelCNA:GetValue("CNA_VLTOT")
Local nCount		:= 0
Local oModelCNV 	:= oModel:GetModel("CNVDETAIL")
Local oModelCNW 	:= oModel:GetModel("CNWDETAIL")
Local aSaveLines	:= FWSaveRows()

//-- Verifica o total do cronog. com o total da planilha
If !Empty(oModelCNV:GetValue("CNV_NUMERO")) .And. !(nVlrPlan == oModelCNV:GetValue("CNV_TOTCRG"))
	Help(" ",1,"CNTA300MON") //-- O montante do cronograma deve ser igual ao montante das planilhas.
	lRet := .F.
EndIf

//-- Verifica se contem parcelas com valor 0
If lRet
	For nCount := 1 to oModelCNW:Length()
		oModelCNW:GoLine(nCount)
		If !(oModelCNW:IsDeleted()) .And. !Empty(oModelCNW:GetValue("CNW_PARCEL")) .And. Empty(oModelCNW:GetValue("CNW_VLPREV"))
			Help(" ",1,"CNTA300ZER") //-- Não é permitido incluir parcelas com valor zerado.
			Exit
			lRet := .F.
		EndIf
	Next nCount	
EndIf

FWRestRows(aSaveLines)
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300DelCtb
Rotina para exclusao de cronograma contabil

@author Leandro.Moura
@since 07/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300DelCtb()
Local aArea		:= GetArea()
Local cCronog		:= ""
Local lConfirm		:= .F.
Local nCount		:= 0
Local oModel		:= FWModelActive()
Local oModelCNA 	:= oModel:GetModel("CNADETAIL") 
Local oModelCNV 	:= oModel:GetModel("CNVDETAIL") 
Local oModelCNW 	:= oModel:GetModel("CNWDETAIL")
Local aSaveLines	:= FWSaveRows()

cCronog := oModelCNV:GetValue("CNV_NUMERO")

If !Empty(cCronog)
	lConfirm 	:= MsgYesNo(STR0072 +cCronog +"?")	//"Deseja excluir o cronograma contábil " # "?")
EndIf

If lConfirm
	//-- Limpa o campo CNA_CRONCT
	oModelCNA:SetValue("CNA_CRONCT","")

	//-- Exclui itens do cronograma
	oModelCNW:SetNoDeleteLine(.F.)
	For nCount := 1 to oModelCNW:Length()
		oModelCNW:GoLine(nCount)		
   		oModelCNW:DeleteLine()
	Next nCount
	oModelCNW:SetNoDeleteLine(.T.)

	//-- Exclui cabecalho do cronograma
	oModelCNV:GoLine(1)
	oModelCNV:SetNoDeleteLine(.F.)
	oModelCNV:DeleteLine()
	oModelCNV:SetNoDeleteLine(.T.)
EndIf

FWRestRows(aSaveLines)
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*{Protheus.doc} CN300AddCtb
Rotina para inclusao de cronograma contabil

@author Leandro.Moura
@since 07/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300AddCtb()
Local aArea		:= GetArea()
Local dDtPrev		:= CToD("")
Local cHistor		:= ""
Local lOk			:= .T.
Local nParcelas	:= 0
Local nPeriod		:= 0
Local nDias		:= 0
Local nCount		:= 0
Local oModel		:= FWModelActive()
Local oModelCNA 	:= oModel:GetModel("CNADETAIL")
Local oModelCNV 	:= oModel:GetModel("CNVDETAIL")
Local oModelCNW 	:= oModel:GetModel("CNWDETAIL")
Local aSaveLines	:= FWSaveRows()

//-- Verifica se permite crg. contabil
CN1->(dbSetOrder(1))
If CN1->(dbSeek(xFilial("CN1")+FWFldGet("CN9_TPCTO")+FWFldGet("CN9_ESPCTR"))) .And. CN1->CN1_CROCTB # "1"
	Aviso(STR0090,STR0073,{"OK"})	 //-- O tipo de contrato informado não permite Cronog. Contábil.
	lOk := .F.
EndIf

//-- Verifica se a linha do cabecalho nao esta em branco ou deletada
If lOk .And. ((FwFldGet("CN9_ESPCTR") == "1" .And. Empty(oModelCNA:GetValue("CNA_FORNEC"))) .Or.;
				(FwFldGet("CN9_ESPCTR") == "2" .And. Empty(oModelCNA:GetValue("CNA_CLIENT"))))    
	Aviso(STR0090,STR0050,{"OK"})	//-- Preencha os campos do cabeçalho da planilha.
	lOk := .F.
EndIf

If oModelCNA:IsDeleted()            	
	Aviso(STR0090,STR0093,{"OK"})	//-- O cronograma não pode ser incluído pois a planilha está deletada.
	lOk := .F.
EndIf 

If lOk .And. oModelCNA:GetValue("CNA_VLTOT") == 0
	Help(" ",1,"CNTA300PLA")  //-- Insira um item na planilha
	lOk := .F.
EndIf 

//-- Verifica se existe cronograma ctb. para a planilha
If lOk
	For nCount := 1 to oModelCNV:Length()
		oModelCNV:GoLine(nCount)
	
		If !oModelCNV:IsDeleted() .And. !Empty(oModelCNV:GetValue("CNV_NUMERO"))
	    	lOk := .F.
    		Aviso(STR0090,STR0075,{"OK"})	//-- Esta planilha já contém um cronograma contábil associado.
	  		Exit
	  	EndIf
	Next nCount
EndIf

If lOK
	While (lOK := Pergunte("CN300CTB",.T.))
		dDtPrev	:= MV_PAR01
		nParcelas	:= MV_PAR02
		cHistor	:= MV_PAR03
		nPeriod	:= MV_PAR04
		nDias		:= MV_PAR05
		
		If (lOk := CN300PGCtb(oModelCNA:GetValue("CNA_DTINI"),dDtPrev,nParcelas,nPeriod,nDias))
			Exit
		EndIf
	End

	If lOK
		MsgRun(STR0085,STR0084,{|| CursorWait(), CN300MkCtb(oModel,oModelCNA,oModelCNV,oModelCNW,dDtPrev,nParcelas,nPeriod,nDias,cHistor), CursorArrow()})  				
	EndIf
EndIf

Pergunte("CNT100",.F.) //-- Retorna pergunte

FWRestRows(aSaveLines)
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*{Protheus.doc} CN300PGCtb
Rotina validacao dos parametros informados no pergunte - Cronog. Ctb.

@author Leandro.Moura
@since 18/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300PGCtb(dDtIni,dDtPrev,nParcelas,nPeriod,nDias)
Local lRet	   		:= .T.
Local cCompete		:= Strzero(Month(dDtIni),2)+"/"+str(Year(dDtIni),4)
Local lVldVige 	:= GetNewPar("MV_CNFVIGE","N") == "N"
Local dFimCrg		:= dDtPrev
Local nCount		:= 0
Local nAvanco		:= 0
Local nTamParc  	:= TamSx3("CNW_PARCEL")[1]

//-- Valida os parametros informados
If Empty(nPeriod) .Or. Empty(dDtPrev) .Or. Empty(nParcelas)
	Help(" ",1,"CNTA300CAM") //-- Preencha todos os campos
	lRet := .F.
EndIf

If lRet .And. dDtPrev < CToD("01/"+cCompete)
	Help(" ",1,"CNTA300PRE") //-- A data de previsão deve ser maior que a competência de início
	lRet := .F.
EndIf

//-- Valida a data informada com a data incial e final do contrato
If lRet .And. lVldVige .And. (dDtPrev < FWFldGet("CNA_DTINI") .Or. dDtPrev > FWFldGet("CNA_DTFIM")) 
	Help(" ",1,"CNTA300DAT") //-- Data da primeira medição inválida
	lRet := .F.
EndIf

//-- Verifica a data final do cronograma com a data final do contrato
If lRet .And. lVldVige 
	//-- Calcula data final do cronograma
	For nCount := 1 to (nParcelas-1)
		If nDias == 30
			nAvanco := Day(LastDay(dFimCrg))
		Else
			nAvanco := nDias
		EndIf
	
		dFimCrg+= nAvanco
	Next nCount
	
	If dFimCrg > FWFldGet("CNA_DTFIM")
		Help(" ",1,"CNTA300ULT") //-- A quantidade de parcelas é inválida pois ultrapassou a data final do contrato
		lRet := .F.
	EndIf
EndIf

If lRet .And. (nTamParc == 1) .And. (nParcelas > 35)
	Help(" ",1,"CNTA300NPA")	//-- O tamanho do campo CNF_PARCEL não permite a configuração da quantidade de parcelas inserida.
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CN300MkCtb
Rotina para montar o cronograma contabil da planilha

@param oModel 		Modelo da rotina
@param oModelCNA 	Modelo do cab. da planilha
@param oModelCNV	Modelo do cabecalho do cronograma contabil
@param oModelCNW	Modelo do item do cronograma contabil
@param dDtPrev		Data prevista primeira medicao
@param nParcelas	Numero de parcelas
@param nPeriod		Periodicidade
@param nDias		Numero de dias
@param cHistor		Historico do cronograma

@author Leandro.Moura
@since 18/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300MkCtb(oModel,oModelCNA,oModelCNV,oModelCNW,dDtPrev,nParcelas,nPeriod,nDias,cHistor)		
Local aArea	   	:= GetArea()
Local aParcela 	:= {}
Local cNumParc		:= "0"
Local cCompete		:= ""
Local cNumCrg		:= ""
Local dDtMed		:= dDtPrev
Local nVlrPlan		:= oModelCNA:GetValue("CNA_VLTOT")
Local nAvanco		:= 0
Local nCount		:= 0
Local nVlParcel	:= 0
Local nVlrReal		:= 0
Local nNewLine		:= 0
Local nVlrSald		:= 0
Local aSaveLines	:= FWSaveRows()
Local lUpdCNA		:= oModelCNA:CanUpdateLine()

//-- Calcula valor das parcelas sem arredondar
nVlParcel := nVlrPlan/nParcelas

For nCount := 1 to nParcelas 
	cNumParc := Soma1(cNumParc) 
	
	//-- Calcula data prevista da proxima parcela
	If nCount > 1
		If nDias == 30
			nAvanco := Day(LastDay(dDtMed))
		Else
		    nAvanco := nDias
		EndIf
	
		dDtMed += nAvanco
	EndIf
	
	cCompete := Strzero(Month(dDtMed),2)+"/"+str(Year(dDtMed),4)

	//-- Calcula valor real da parcela e armazena o arredondamento
	nVlrReal := Round(nVlParcel,TamSx3("CNW_VLPREV")[2])
	nVlrSald += nVlParcel-nVlrReal
	
	//-- Adicona no array de parcelas
	aAdd(aParcela,{cNumParc,cCompete,dDtMed,nVlrReal,cHistor})
Next nCount 

//-- Verifica valor restante do arredondamento
If !(nVlrSald == 0)
	//-- Adiciona na ultima parcela
	aParcela[ Len(aParcela) ,4] += nVlrSald
EndIf

If !Empty(aParcela)
	cNumCrg := GetSX8Num("CNW","CNW_NUMERO") 

	//-- Cria o cabecalho do cronograma Contabil
	oModelCNV:UnDeleteLine()
	oModelCNV:SetValue("CNV_NUMERO"	,cNumCrg)
	oModelCNV:SetValue("CNV_TXMOED"	,1)
	oModelCNV:SetValue("CNV_PERIOD"	,cValtoChar(nPeriod))
	oModelCNV:SetValue("CNV_DIAPAR"	,nDias)
	oModelCNV:SetValue("CNV_TOTCRG",0)
	
	//-- Cria os itens do cronograma Contabil
	For nCount := 1 to Len(aParcela)
		//-- Caso a linha nao esteja em branco, adiciona uma linha
		If !Empty( oModelCNW:GetValue("CNW_PARCEL") )
			oModelCNW:SetNoInsertLine(.F.)
			nNewLine := oModelCNW:AddLine()
			oModelCNW:GoLine(nNewLine)
			oModelCNW:SetNoInsertLine(.T.)
		EndIf
		
		oModelCNW:SetValue("CNW_PARCEL",aParcela[nCount,1])
		oModelCNW:SetValue("CNW_COMPET",aParcela[nCount,2])
		oModelCNW:SetValue("CNW_DTPREV",aParcela[nCount,3])
		oModelCNW:SetValue("CNW_VLPREV",aParcela[nCount,4])
		oModelCNW:SetValue("CNW_HIST",aParcela[nCount,5])
		oModelCNW:SetValue("CNW_CC","")
		oModelCNW:SetValue("CNW_ITEMCT","")
		oModelCNW:SetValue("CNW_CLVL","")
		oModelCNW:SetValue("CNW_FLGAPR","2")
		
		//-- Tratamento para remover da grid as linha deletadas
		If oModelCNW:GetLine() # nCount
			nNewLine := oModelCNW:GetLine()
			oModelCNW:LineShift(nCount,nNewLine)
			oModelCNW:GoLine(nNewLine)
			oModelCNW:DeleteLine(.T.,.T.)
			oModelCNW:GoLine(nCount)
		EndIf		
	Next nCount
	
	//-- Gravando codigo do cronograma Contabil no CNA
	oModelCNA:SetNoUpdateLine(.F.)
	oModelCNA:SetValue("CNA_CRONCT",cNumCrg)
	oModelCNA:SetNoUpdateLine(!lUpdCNA)
EndIf

//-- Tratamento para remover linhas deletadas da tela
oModelCNW:SetNoDeleteLine(.F.)
While oModelCNW:IsDeleted(oModelCNW:Length())
	oModelCNW:GoLine(oModelCNW:Length())
	oModelCNW:DeleteLine(.T.,.T.)
End
oModelCNW:SetNoDeleteLine(.T.)

FWRestRows(aSaveLines)
RestArea(aArea)
Return  

//-------------------------------------------------------------------
/*{Protheus.doc}CNTA300BlMd()
Função que bloqueia ou desbloqueia um modelo

@author Matheus Lando Raimundo
@since 30/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CNTA300BlMd(oModel,lBloqueia,lOnlyUpd)
Default lOnlyUpd := .F.

If lOnlyUpd
	oModel:SetNoDeleteLine(.T.)
	oModel:SetNoInsertLine(.T.)
	oModel:SetNoUpdateLine(.F.)
Else
	oModel:SetNoDeleteLine(lBloqueia)
	oModel:SetNoUpdateLine(lBloqueia)
	oModel:SetNoInsertLine(lBloqueia)	
EndIf

Return Nil

//-------------------------------------------------------------------
/*{Protheus.doc}CNTA300VlIn()
Função que retorna total de acordo com as planilhas

@author Matheus Lando Raimundo
@since 14/11/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CNTA300VlIn(oModel)
Local nTotal		:= 0
Local nI			:= 1
Local oModelCNA	:= oModel:GetModel('CNADETAIL')
Local aSaveLines	:= FWSaveRows()

For nI := 1 To oModelCNA:Length()
	oModelCNA:GoLine(nI)	
	If !oModelCNA:IsDeleted()
		nTotal := nTotal + oModelCNA:GetValue('CNA_VLTOT') 
	EndIf
Next nI

FWRestRows(aSaveLines)
Return nTotal

//-------------------------------------------------------------------
/*{Protheus.doc}CN300CtAPre()
Função que atualiza o valor inicial do cabecalho do Contrato

@author Matheus Lando Raimundo
@since 14/11/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300CtAPre(nLine,cAction,cCampo,xValue)
Local lRet 		:= .T.
Local nFilAut		:= 0 
Local oModel 		:= FWModelActive()
Local oModelCNA 	:= oModel:GetModel("CNADETAIL")
Local oModelCPD 	:= oModel:GetModel("CPDDETAIL")
Local oModelCN9 	:= oModel:GetModel("CN9MASTER")
Local aSaveLines	:= FWSaveRows()

If cAction == 'DELETE'
	If !Empty(FwFldGet("CN9_CODED"))
		Help(" ",1,"CNT300PLEDT")  //-- O contrato foi gerado por um edital e por isso não se pode excluir planilhas
		lRet := .F.
	EndIf
	
	If lRet
		//-- Deleta as filiais autorizadas da planilha
		For nFilAut := 1 To oModelCPD:Length() 
			oModelCPD:GoLine(nFilAut)
			If !oModelCPD:IsDeleted() .And. !Empty(oModelCPD:GetValue("CPD_NUMPLA")) .And. oModelCPD:GetValue("CPD_NUMPLA") == oModelCNA:GetValue("CNA_NUMERO")  
				oModelCPD:DeleteLine()
			EndIf
		Next nCount
		
		oModelCN9:LoadValue("CN9_VLINI",  oModelCN9:GetValue("CN9_VLINI") - oModelCNA:GetValue('CNA_VLTOT'))
	EndIf
ElseIf cAction == 'UNDELETE' 
	oModelCN9:LoadValue("CN9_VLINI",  oModelCN9:GetValue("CN9_VLINI") + oModelCNA:GetValue('CNA_VLTOT'))
EndIf
FWRestRows(aSaveLines)

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc}CNTA300DlMd()
Função que deleta todos os registros de um modelo

@author Matheus Lando Raimundo
@since 14/11/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CNTA300DlMd(oModel,cCampo)
Local nI			:= 1
Local aSaveLines	:= FWSaveRows()

If !Empty(oModel:GetValue(cCampo))
	For nI := oModel:Length() to  1 Step -1
		oModel:Goline(nI)
		oModel:DeleteLine()							
	Next nI			
EndIf

FWRestRows(aSaveLines)
Return Nil

//-------------------------------------------------------------------
/*{Protheus.doc}CNTA300PRQT()
Função que retorna o valor do campo CNS_PRVQTD de acordo 
com a tecnologia usada 

@author Matheus Lando Raimundo
@since 14/11/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CNTA300PRQT()
Local oModel	:= FWModelActive()
Local lMVC		:= ValType(oModel) <> "U"
Local nRetorno	:= 0

If lMVC
	nRetorno := FWFldGet("CNS_PRVQTD")
Else
	nRetorno := CNS->CNS_PRVQTD
EndIf
                                                              
Return nRetorno

//-------------------------------------------------------------------
/*{Protheus.doc}CN300VlDtI()
Validacao da data de inicio do contrato

@author Matheus Lando Raimundo
@since 30/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300VlDtI()
Local lRet := .T.

If !Empty(FWFldGet("CN9_CODED")) .And. M->CN9_DTINIC < dDataBase
	Aviso(STR0090,STR0086,{"OK"}) //-- A data de início do contrato deve ser igual ou superior a data atual.
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc}CN300VlQtd()
Validacao do campo CNB_QUANT

@author André Anjos
@since 30/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300VlQtd(nLinha,nOldValue)
Local lRet		:= Positivo()
Local oModel	:= FWModelActive()
Local nX		:= 0
Local aSave	:= FWSaveRows()

//-- Atualiza dados do cronograma fisico
If lRet .And. Posicione("CN1",1,xFilial("CN1")+FWFldGet("CN9_TPCTO"),"CN1_CROFIS") == "1"
	For nX := 1 To oModel:GetModel("CNFDETAIL"):Length()
		oModel:GetModel("CNFDETAIL"):GoLine(nX)
		If !oModel:GetModel("CNFDETAIL"):IsDeleted() .And. !Empty(FWFldGet("CNF_COMPET"))
			If oModel:GetModel("CNSDETAIL"):Length() < Val(FWFldGet("CNB_ITEM"))
				Exit
			EndIf
			oModel:GetModel("CNSDETAIL"):GoLine(nLinha)
			FWFldPut("CNS_DISTSL",FWFldGet("CNS_DISTSL") + M->CNB_QUANT - nOldValue)
			FWFldPut("CNS_TOTQTD",M->CNB_QUANT)
		EndIf
	Next nX
EndIf

FWRestRows(aSave)
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc}CN300VlPrc()
Validacao do campo CNB_VLUNIT

@author André Anjos
@since 30/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300VlPrc(nLinha,nOldValue)
Local lRet		:= Positivo()
Local oModel	:= FWModelActive()
Local nX		:= 0
Local nTotal	:= 0
Local nDesc	:= 0
Local aSave	:= FWSaveRows()

If lRet .And. FwFldGet("CN9_ESPCTR") == "2"        
	//-- Zera campos Desconto e Valor de Desconto
	FWFldPut("CNB_DESC",0)
	FWFldPut("CNB_VLDESC",0)
EndIf

//-- Atualiza dados do cronograma fisico
If lRet .And. Posicione("CN1",1,xFilial("CN1")+FWFldGet("CN9_TPCTO"),"CN1_CROFIS") == "1"
	For nX := 1 To oModel:GetModel("CNFDETAIL"):Length()
		oModel:GetModel("CNFDETAIL"):GoLine(nX)
		If !oModel:GetModel("CNFDETAIL"):IsDeleted() .And. !Empty(FWFldGet("CNF_COMPET"))
			If oModel:GetModel("CNSDETAIL"):Length() < nLinha
				Exit
			EndIf
			
			nTotal := FWFldGet("TCNS_VTOT")
			oModel:GetModel("CNSDETAIL"):GoLine(nLinha)
			
			nDesc	:= NoRound(((FWFldGet("CNB_DESC") / 100) * M->CNB_VLUNIT) * FWFldGet("CNS_PRVQTD"))
			
			nTotal -= (FWFldGet("CNS_PRVQTD") * nOldValue) - ((FWFldGet("CNB_VLDESC") / FWFldGet("CNB_QUANT")) * FWFldGet("CNS_PRVQTD"))
			nTotal += (FWFldGet("CNS_PRVQTD") * M->CNB_VLUNIT) - nDesc
			nTotal := Round(nTotal,TamSX3("CNF_VLPREV")[2])

			//-- Atualiza total da parcela no header e CNF
			oModel:GetModel("CALC_CNS"):LoadValue("TCNS_VTOT",nTotal)
			oModel:GetModel("CNFDETAIL"):SetNoUpdateLine(.F.)
			FWFldPut("CNF_VLPREV",nTotal)
			FWFldPut("CNF_SALDO",nTotal)
			oModel:GetModel("CNFDETAIL"):SetNoUpdateLine(.T.)
		EndIf
	Next nX
EndIf

FWRestRows(aSave)
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc}CN300VlDes()
Validacao do campo CNB_DESC

@author André Anjos
@since 30/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function CN300VlDes(nLinha,xOldValue)
Local lRet 	:= Positivo() .And. M->CNB_DESC < 100
Local oModel	:= FWModelActive()
Local nDesc	:= M->CNB_DESC
Local nVlUnit	:= FWFldGet("CNB_VLUNIT")
Local nQuant	:= FWFldGet("CNB_QUANT")
Local nVlDesc	:= FWFldGet("CNB_VLDESC")
Local nX		:= 0
Local aSave	:= FWSaveRows()

If lRet
	//-- Calcula valor de desconto
	FtDescItem(0,@nVlUnit,@nQuant,0,@nDesc,@nVlDesc,0,1)

	If Posicione("CN1",1,xFilial("CN1")+FWFldGet("CN9_TPCTO"),"CN1_CROFIS") == "1"	
		For nX := 1 To oModel:GetModel("CNFDETAIL"):Length()
			oModel:GetModel("CNFDETAIL"):GoLine(nX)
			If !oModel:GetModel("CNFDETAIL"):IsDeleted() .And. !Empty(FWFldGet("CNF_COMPET"))
				If oModel:GetModel("CNSDETAIL"):Length() < nLinha
					Exit
				EndIf
				
				nTotal := FWFldGet("TCNS_VTOT")
				oModel:GetModel("CNSDETAIL"):GoLine(nLinha)
				
				nTotal -= (FWFldGet("CNS_PRVQTD") * FWFldGet("CNB_VLUNIT")) - ((FWFldGet("CNB_VLDESC")  / FWFldGet("CNS_TOTQTD")) * FWFldGet("CNS_PRVQTD"))
				nTotal += (FWFldGet("CNS_PRVQTD") * FWFldGet("CNB_VLUNIT")) - ((nVlDesc / FWFldGet("CNB_QUANT")) * FWFldGet("CNS_PRVQTD"))
				nTotal := Round(nTotal,TamSX3("CNF_VLPREV")[2])
		
				//-- Atualiza total da parcela no header e CNF
				oModel:GetModel("CALC_CNS"):LoadValue("TCNS_VTOT",nTotal)
				oModel:GetModel("CNFDETAIL"):SetNoUpdateLine(.F.)
				FWFldPut("CNF_VLPREV",nTotal)
				FWFldPut("CNF_SALDO",nTotal)
				oModel:GetModel("CNFDETAIL"):SetNoUpdateLine(.T.)
			EndIf
		Next nX
	EndIf

	//-- Preenche campos alterados pelo desconto
	oModel:GetModel("CNBDETAIL"):LoadValue("CNB_VLUNIT",nVlUnit)
	oModel:GetModel("CNBDETAIL"):LoadValue("CNB_QUANT",nQuant)
	oModel:GetModel("CNBDETAIL"):LoadValue("CNB_VLDESC",nVlDesc)
EndIf

FWRestRows(aSave)
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc}CN300EnVl()
Funcao do When do campo CN9_VLINI para liberar dependendo do tipo do contrato 

@author Aecio Ferreira Gomes
@since 03/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CN300EnVl()
Local lRet := .F.

If !Empty(FwFldGet("CN9_TPCTO"))
	CN1->(dbSetOrder(1))
	If CN1->(dbSeek(xFilial("CN1")+FwFldGet("CN9_TPCTO")))
		lRet := (CN1->CN1_CTRFIX == "2" .And. CN1->CN1_VLRPRV $ "1 ")
	EndIf
EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} CNTSetFun()
Aplica getID do modelo ativo.

@author Antenor Silva
@since 03/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function CNTSetFun(cMod)

cModel := cMod

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} CNTGetFun()
Recupera getID do modelo ativo.

@author Antenor Silva
@since 03/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function CNTGetFun()

Return cModel