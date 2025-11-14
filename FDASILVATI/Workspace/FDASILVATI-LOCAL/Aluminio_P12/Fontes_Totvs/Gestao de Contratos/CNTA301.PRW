#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "CNTA301.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} CNTA301
Programa de manutenção de Contratos - Venda

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function CNTA301()
Return

//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
Rotina para montagem da view da manutenção de contratos - Tipo Venda

@author Leandro.Moura
@since 23/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel		:= FWLoadModel("CNTA301")
Local oView		:= FWFormView():New()
Local oStruCN9		:= FWFormStruct(2,'CN9')
Local oStruCNU		:= FWFormStruct(2,'CNU')
Local oStruCN8		:= FWFormStruct(2,'CN8')
Local oStruCNI		:= FWFormStruct(2,'CNI')
Local oStruCNA		:= FWFormStruct(2,'CNA')
Local oStruCNB		:= FWFormStruct(2,'CNB')
Local oStruCNF		:= FWFormStruct(2,'CNF')
Local oStruCNH		:= FWFormStruct(2,'CNH')
Local oStruCNK		:= FWFormStruct(2,'CNK')
Local oStruCNX		:= FWFormStruct(2,'CNX')
Local oStruCNC		:= FWFormStruct(2,'CNC')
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
				STR0016 									,;	// [03]  C   Titulo do campo
				STR0017									,;	// [04]  C   Descricao do campo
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
				STR0018 									,;	// [03]  C   Titulo do campo
				STR0019									,;	// [04]  C   Descricao do campo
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

oView:AddField('VIEW_CN9',oStruCN9,'CN9MASTER');oView:AddGrid('VIEW_CNU',oStruCNU,'CNUDETAIL') 
oView:AddGrid('VIEW_CN8',oStruCN8,'CN8DETAIL');oView:AddGrid('VIEW_CNI',oStruCNI,'CNIDETAIL') 
oView:AddGrid('VIEW_CNA',oStruCNA,'CNADETAIL');oView:AddGrid('VIEW_CNB',oStruCNB,'CNBDETAIL') 
oView:AddGrid('VIEW_CNF',oStruCNF,'CNFDETAIL');oView:AddGrid('VIEW_CNH',oStruCNH,'CNHDETAIL') 
oView:AddGrid('VIEW_CNK',oStruCNK,'CNKDETAIL');oView:AddGrid('VIEW_CNX',oStruCNX,'CNXDETAIL') 
oView:AddGrid('VIEW_CNC',oStruCNC, 'CNCDETAIL');oView:AddGrid('VIEW_CNZ',oStruCNZ,'CNZDETAIL')  
oView:AddGrid('VIEW_CNS',oStruCNS,'CNSDETAIL');oView:AddField('VIEW_CLC1',oCalcCNF,'CALC_CNF')  
oView:AddField('VIEW_CLC2',oStruTCNS,'CALC_CNS');oView:AddGrid('VIEW_CNV',oStruCNV,'CNVDETAIL')
oView:AddGrid('VIEW_CNW',oStruCNW,'CNWDETAIL');oView:AddGrid('VIEW_CNT',oStruCNT,'CNTDETAIL')

//-- Cria as 2 divisoes da interface
oView:CreateHorizontalBox('SUPERIOR',40)
oView:CreateHorizontalBox('INFERIOR',60)

//-- Cria a pasta e planilhas da Manutencao de Contratos
oView:CreateFolder('FLDCNT','INFERIOR')

oView:AddSheet('FLDCNT','GRDCLI',STR0001)		//"Clientes"
oView:AddSheet('FLDCNT','GRDVEND',STR0002) 	//"Vendedores"
oView:AddSheet('FLDCNT','GRDCAUC',STR0003)    //"Cauçao"
oView:AddSheet('FLDCNT','GRDPLAN',STR0004)    //"Planilhas"
oView:AddSheet('FLDCNT','GRDMULT',STR0005)    //"Multas/Bonificações"
oView:AddSheet('FLDCNT','GRDDOC',STR0006)		//"Documentos"
oView:AddSheet('FLDCNT','GRDADT',STR0007)		//"Adiantamentos"
oView:AddSheet('FLDCNT','GRDCRT',STR0008)		//"Caucões Retidas"

oView:CreateHorizontalBox('CLIENTE',100,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDCLI')
oView:CreateHorizontalBox('VEND',100,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDVEND')
oView:CreateHorizontalBox('CAUCAO',100,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDCAUC')
oView:CreateHorizontalBox('PLANCAB',30,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDPLAN')
oView:CreateHorizontalBox('PLANITS',70,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDPLAN')
oView:CreateHorizontalBox('MULTAS',100,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDMULT')
oView:CreateHorizontalBox('DOC',100,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDDOC')
oView:CreateHorizontalBox('ADTO',100,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDADT')

//-- Cria a pasta e planilhas do caucao
oView:CreateFolder('FLDCAUC','CAUCAO')

oView:AddSheet('FLDCAUC','GRDCAB',STR0009)		//"Caução"
oView:AddSheet('FLDCAUC','GRDITS',STR0010)		//"Notas Fiscais"

oView:CreateHorizontalBox('CAUCCB',100,/*owner*/,/*lUsePixel*/,'FLDCAUC','GRDCAB')
oView:CreateHorizontalBox('CAUCIT',100,/*owner*/,/*lUsePixel*/,'FLDCAUC','GRDITS')

//-- Cria a pasta e planilhas das Planilhas
oView:CreateFolder('FLDPLAN','PLANITS')

oView:AddSheet('FLDPLAN','ABAITS',STR0011)		//"Itens"
oView:AddSheet('FLDPLAN','ABARAT',STR0012)		//"Rateio It."	
oView:AddSheet('FLDPLAN','ABACRG',STR0013)		//"Cronog. Financ."
oView:AddSheet('FLDPLAN','ABACRF',STR0014)		//"Cronog. Fisico"
oView:AddSheet('FLDPLAN','ABACCB',STR0015)		//"Cronog. Contab."

oView:CreateHorizontalBox('GRDITS',100,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABAITS')
oView:CreateHorizontalBox('GRDRAT',100,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABARAT')
oView:CreateHorizontalBox('GRDCLC',20,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABACRG')
oView:CreateHorizontalBox('GRDCRG',80,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABACRG')
oView:CreateHorizontalBox('GRDCRC',20,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABACRF')
oView:CreateHorizontalBox('GRDCRF',80,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABACRF')
oView:CreateHorizontalBox('GRDCTB',40,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABACCB')
oView:CreateHorizontalBox('GRDCBI',60,/*owner*/,/*lUsePixel*/,'FLDPLAN','ABACCB')
oView:CreateHorizontalBox('CARET',100,/*owner*/,/*lUsePixel*/,'FLDCNT','GRDCRT')

//-- Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView('VIEW_CN9','SUPERIOR');oView:SetOwnerView('VIEW_CNC','CLIENTE')
oView:SetOwnerView('VIEW_CNU','VEND');oView:SetOwnerView('VIEW_CN8','CAUCCB')
oView:SetOwnerView('VIEW_CNI','CAUCIT');oView:SetOwnerView('VIEW_CNA','PLANCAB')
oView:SetOwnerView('VIEW_CNB','GRDITS');oView:SetOwnerView('CALC_CNF','GRDCLC')
oView:SetOwnerView('VIEW_CNF','GRDCRG');oView:SetOwnerView('VIEW_CNH','MULTAS')
oView:SetOwnerView('VIEW_CNK','DOC');oView:SetOwnerView('VIEW_CNX','ADTO')
oView:SetOwnerView('VIEW_CNZ','GRDRAT');oView:SetOwnerView('VIEW_CNS','GRDCRF')
oView:SetOwnerView('CALC_CNS','GRDCRC');oView:SetOwnerView('VIEW_CNV','GRDCTB')
oView:SetOwnerView('VIEW_CNW','GRDCBI');oView:SetOwnerView('VIEW_CNT','CARET')

//-- Campos incrementais
oView:AddIncrementField('VIEW_CNA','CNA_NUMERO');oView:AddIncrementField('VIEW_CNB','CNB_ITEM')
oView:AddIncrementField('VIEW_CNZ','CNZ_ITEM')

//-- Remove campos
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

oStruCNU:RemoveField("CNU_CONTRA")

oStruCN8:RemoveField("CN8_CONTRA");oStruCN8:RemoveField("CN8_REVISA")
oStruCN8:RemoveField("CN8_FORNEC");oStruCN8:RemoveField("CN8_LOJA")
oStruCN8:RemoveField("CN8_NOME")

oStruCNA:RemoveField("CNA_CONTRA");oStruCNA:RemoveField("CNA_REVISA")
oStruCNA:RemoveField("CNA_CRONCT");oStruCNA:RemoveField("CNA_FORNEC")
oStruCNA:RemoveField("CNA_LJFORN");oStruCNA:RemoveField("CNA_CRONOG")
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
oStruCNB:RemoveField("CNB_TE");oStruCNB:RemoveField("CNB_NUMSC")
oStruCNB:RemoveField("CNB_ITEMSC")

oStruCNF:RemoveField("CNF_CONTRA");oStruCNF:RemoveField("CNF_REVISA")
oStruCNF:RemoveField("CNF_MAXPAR");oStruCNF:RemoveField("CNF_PERANT") 
oStruCNF:RemoveField("CNF_PERIOD");oStruCNF:RemoveField("CNF_DIAPAR") 
oStruCNF:RemoveField("CNF_CONDPG");oStruCNF:RemoveField("CNF_NUMPLA") 

oStruCNK:RemoveField("CNK_CONTRA");oStruCNK:RemoveField("CNK_OBS") 

oStruCNX:RemoveField("CNX_CONTRA");oStruCNX:RemoveField("CNX_CLIENT") 
oStruCNX:RemoveField("CNX_LOJACL")

oStruCNC:RemoveField("CNC_NUMERO");oStruCNC:RemoveField("CNC_REVISA")
oStruCNC:RemoveField("CNC_CODIGO");oStruCNC:RemoveField("CNC_LOJA")
oStruCNC:RemoveField("CNC_NOME");oStruCNC:RemoveField("CNC_CODED")
oStruCNC:RemoveField("CNC_NUMPR")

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

oStruCNT:RemoveField("CNT_CONTRA");oStruCNT:RemoveField("CNT_FORNEC")
oStruCNT:RemoveField("CNT_LJFORN")

//-- Historico
oView:AddUserButton(STR0020,'CLIPS',{|| CN100Hist(M->CN9_NUMERO)})	//-- Historico
oView:AddUserButton(STR0021,'CLIPS',{|| StaticCall(CNTA100,CN100Track)})	//-- Tracker

//-- Banco de Conhecimento e Tracker
If IsInCallStack("CN300Visua")
	oView:AddUserButton(STR0022,'CLIPS',{|| StaticCall(CNTA100,CN100Conh)})	//-- Conhecimento		
ElseIf !IsInCallStack("CN300Delet")
	oView:AddUserButton(STR0023,'CLIPS',{|| CN300AddCrg()}) 		//-- Incluir cronograma financeiro/físico	
	oView:AddUserButton(STR0024,'CLIPS',{|| CN300DelCrg()}) 		//-- Excluir cronograma financeiro/físico
	oView:AddUserButton(STR0025,'CLIPS',{|| CN300AddCtb()}) 		//-- Incluir cronograma contábil
	oView:AddUserButton(STR0026,'CLIPS',{|| CN300DelCtb()}) 		//-- Excluir cronograma contábil
EndIf

If FunName() $ "GCPA200*GCPA300"
	oStruCNA:SetProperty('*',MVC_VIEW_CANCHANGE,.F.) 				//Desabilita os campos						
	oStruCNA:SetProperty('CNA_FLREAJ', 	MVC_VIEW_CANCHANGE,.T.)	//Habilita o campo
EndIf

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Rotina para montagem do model da manutenção de contratos - venda

@author Antenor Silva
@since 03/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
oModel := FWLoadModel("CNTA300")

//-- Seta função chamadora
CNTSetFun("CNTA301")

Return oModel