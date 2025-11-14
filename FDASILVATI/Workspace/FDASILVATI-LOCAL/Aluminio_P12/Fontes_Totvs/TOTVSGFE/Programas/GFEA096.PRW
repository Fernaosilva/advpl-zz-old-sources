#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA096
Lotes Provisão


@sample
GFEA096()

@author Siegklenes.Beulke
@since 09/01/2014 
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFEA096()
	Local oBrowse
	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("GXE") // Alias da tabela utilizada
	oBrowse:SetMenuDef("GFEA096") // Nome do fonte onde esta a função MenuDef
	oBrowse:SetDescription("Lotes de Provisão Contábil")
	
	oBrowse:AddLegend("GXE_SIT=='1'", "WHITE"	, "Não Enviado") 
	oBrowse:AddLegend("GXE_SIT=='2'", "YELLOW"	, "Enviado") 
	oBrowse:AddLegend("GXE_SIT=='3'", "GRAY"	, "Rejeitado") 
	oBrowse:AddLegend("GXE_SIT=='4'", "BLUE"	, "Atualizado")
	oBrowse:AddLegend("GXE_SIT=='5'", "RED"		, "Pendente Estorno")
	oBrowse:AddLegend("GXE_SIT=='6'", "BLACK"	, "Estornado")
	oBrowse:Activate()

Return Nil

Static Function MenuDef
	Local aRotina := {}

	//-------------------------------------------------------
	// Adiciona botões do browse
	//-------------------------------------------------------
	ADD OPTION aRotina TITLE "Pesquisar" 	ACTION "AxPesqui"			OPERATION 1  ACCESS 0
	ADD OPTION aRotina TITLE "Visualizar" 	ACTION "VIEWDEF.GFEA096A"	OPERATION 2  ACCESS 0
	ADD OPTION aRotina TITLE "Incluir" 		ACTION "VIEWDEF.GFEA096"	OPERATION 3  ACCESS 0
	ADD OPTION aRotina TITLE "Alterar" 		ACTION "VIEWDEF.GFEA096"    OPERATION 4  ACCESS 0
	ADD OPTION aRotina TITLE "Montar Lote" 	ACTION "GFEA096MNT()"	    OPERATION 4  ACCESS 0
	ADD OPTION aRotina TITLE "Integrar ERP"	ACTION "GFEA096ATU()"	    OPERATION 4  ACCESS 0
	ADD OPTION aRotina TITLE "Estornar ERP"	ACTION "GFEA096DES()"	    OPERATION 4  ACCESS 0
	
	ADD OPTION aRotina TITLE "Excluir" 		ACTION "VIEWDEF.GFEA096"	OPERATION 5  ACCESS 0
	ADD OPTION aRotina TITLE "Imprimir" 	ACTION "VIEWDEF.GFEA096"	OPERATION 8  ACCESS 0

Return aRotina

Static Function ModelDef()
	Local oModel
	Local oStructGXF := FWFormStruct(1, "GXF")
	Local oStructGXD := FWFormStruct(1, "GXD")

	// cID     Identificador do modelo 
	// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
	// bPost   Code-Block de validação do formulário de edição
	// bCommit Code-Block de persistência do formulário de edição
	// bCancel Code-Block de cancelamento do formulário de edição
	oModel := MPFormModel():New("GFEA096", /*bPré*/, /*bPost*/, /*bCommit*/, /*bCancel*/)
	// cId          Identificador do modelo
	// cOwner       Identificador superior do modelo
	// oModelStruct Objeto com  a estrutura de dados
	// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
	// bPost        Code-Block de validação do formulário de edição
	// bLoad        Code-Block de carga dos dados do formulário de edição
	oModel:SetVldActivate({|oModel|GFEA096PRE(oModel)})
	oModel:AddFields("GFEA096_GXE", Nil, FWFormStruct(1,"GXE"),/*bPre*/,{|oModel|GFEA096POS(oModel)},/*bLoad*/)
	oModel:SetPrimaryKey({"GXE_FILIAL", "GXE_CODLOT"})
	
	oModel:AddGrid("GFEA096_GXF","GFEA096_GXE", oStructGXF,/*bLinePre*/,/*blinepost*/,,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetRelation("GFEA096_GXF",{{"GXF_FILIAL","GXE_FILIAL"},{"GXF_CODLOT","GXE_CODLOT"}},"GXF_FILIAL+GXF_CODLOT")
	
	oModel:AddGrid("GFEA096_GXD","GFEA096_GXE", oStructGXD,/*bLinePre*/,/* Pos*/,,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetRelation("GFEA096_GXD",{{"GXD_FILIAL","GXE_FILIAL"},{"GXD_CODLOT","GXE_CODLOT"}},"GXD_FILIAL+GXD_CODLOT")
	
	oModel:GetModel("GFEA096_GXF"):SetOptional(.T.)
	oModel:GetModel("GFEA096_GXD"):SetOptional(.T.)
	oModel:GetModel("GFEA096_GXF"):SetUniqueLine({"GXF_CODLOT","GXF_SEQ"})
	
	oModel:AddCalc('CALCGXF_VLR', 'GFEA096_GXE', 'GFEA096_GXF', 'GXF_VALOR', 'TOTVALOR', 'SUM',,,'Valor Lote' )
Return oModel

Static Function ViewDef()
	Local oView := FWFormView():New()
	
	Local oStructGXE := FWFormStruct(2, "GXE")
	Local oModel := FWLoadModel("GFEA096")
	
	oStructGXE:AddGroup("GrpId" , "Geral", "", 2)
	oStructGXE:AddGroup("GrpCon", "Controle", "", 2)
	
	oStructGXE:SetProperty("GXE_CODLOT"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGXE:SetProperty("GXE_DTCRIA"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGXE:SetProperty("GXE_FILDE"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGXE:SetProperty("GXE_FILATE"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGXE:SetProperty("GXE_PERIOD"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGXE:SetProperty("GXE_CDEMIT"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGXE:SetProperty("GXE_DTDE"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGXE:SetProperty("GXE_DTATE"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	
	oStructGXE:SetProperty("GXE_SIT"	,MVC_VIEW_GROUP_NUMBER, "GrpCon")
	oStructGXE:SetProperty("GXE_DTSIT"	,MVC_VIEW_GROUP_NUMBER, "GrpCon")
	oStructGXE:SetProperty("GXE_MOTIVO"	,MVC_VIEW_GROUP_NUMBER, "GrpCon")
	
	oView:SetModel(oModel)
	
	oView:AddField("GFEA096_GXE",oStructGXE)
	
	oView:CreateHorizontalBox( 'MASTER', 100 ) 
	
	oView:SetOwnerView("GFEA096_GXE",'MASTER')
Return oView


//Carrega o periodo de corte
Function GFEA096PER(lAtual)
	Local dPer := SuperGetMv("MV_DTULFE",.F.,DDATABASE)
	Local cRet := ""
	Local nAno 
	Local nMes 
	Default lAtual := .F.
	
	If Empty(dPer)
		dPer := DDATABASE
		nAno := Year(dPer)
		nMes := Month(dPer) - If(lAtual,0,1)
		If nMes <= 0
			nAno := nAno - 1
			nMes := 12
		EndIf
	Else
		nAno := Year(dPer)
		nMes := Month(dPer) 
	EndIf
	
	If nAno > 0 .And. nMes > 0
		If nMes + If(lAtual,0,1) > 12
			nAno := nAno + 1
			nMes := 1
		Else
			nMes := nMes + If(lAtual,0,1)
		EndIf
		cRet := Str(nAno,4) + "/" + StrZero(nMes,2)
	EndIf
	
	 
Return cRet

Function GFEA096MNT()
	/*
		01 Finalidade Todos, Documento de Frete, Contrato com Autonomo
		02 Tipo Calc Todos, Estimativa, Romaneio
	*/
	If GXE->GXE_SIT != "1"
		Help(,,'HELP',,'Não é possivel montar o lote após o primeiro envio ao ERP',1,0)
		Return
	EndIf
	
	If Pergunte("GFEA096A",.T.)
		RptStatus({||GFEA096MON(.T.)}, "Carregando", "Aguarde, carregando dados...")
	EndIf
Return

Function GFEA096MON(lProgress)
	Local aAreaGWF := GWF->(GetArea())
	Local aAreaGWF2
	Local aAreaGWJ := GWJ->(GetArea())
	Local aAreaGWH := GWH->(GetArea())
	Local aAreaGW4 := GW4->(GetArea())
	Local aAreaGW3 := GW3->(GetArea())
	Local aAreaGW6 := GW6->(GetArea())
	Local aAreaGWA := GWA->(GetArea())
	Local aAreaGXF := GXF->(GetArea())
	Local aAreaGWM := GWM->(GetArea())
	Local aAreaGXD := GXD->(GetArea())
	Local aAreaGXE := GXE->(GetArea())
	Local aAreaGW2 := GW2->(GetArea())
	Local aCalc := {}
	Local nX
	Local lVincCalc := .F.
	Local lSkip := .F.
	Local cGXE_PERIOD := ""
	Local aGWH
	Local aGXD		:= {}
	Local aGXF		:= {}
	Local aGWA		:= {}
		
	Default lProgress := .F.
	dbSelectArea("GXF")
	GXF->(dbSetOrder(1))
	
	If GXF->(dbSeek(GXE->GXE_FILIAL+GXE->GXE_CODLOT)) .And. !Empty(GXF->GXF_SEQ)
		Help(,,'HELP',,'Os lançamentos de provisão já foram processados',1,0)
		Return
	EndIf
	
	dbSelectArea("GWF")
	GWF->(dbSetOrder(1))
	
	dbSelectArea("GXE")
	GXE->(dbSetOrder(1))
	
	dbSelectArea("GWM")
	GWM->(dbSetOrder(1))
	
	dbSelectArea("GWJ")
	GWJ->(dbSetOrder(1))
	
	dbSelectArea("GWH")
	GWH->(dbSetOrder(1))//		GWH_FILIAL+GWH_NRCALC+GWH_CDTPDC+GWH_EMISDC+GWH_SERDC+GWH_NRDC
	
	dbSelectArea("GW4")
	GW4->(dbSetOrder(2))//		GW4_FILIAL+GW4_EMISDC+GW4_SERDC+GW4_NRDC+GW4_TPDC
	
	dbSelectArea("GW3")
	GW3->(dbSetOrder(1))//		GW3_FILIAL+GW3_CDESP+GW3_EMISDF+GW3_SERDF+GW3_NRDF+DTOS(GW3_DTEMIS)
	
	dbSelectArea("GW6")
	GW6->(dbSetOrder(1))//		GW6_FILIAL+GW6_EMIFAT+GW6_SERFAT+GW6_NRFAT+DTOS(GW6_DTEMIS)
	
	dbSelectArea("GW2")
	GW2->(dbSetOrder(1))
	
	dbSelectArea("GWA")
	GWA->(dbSetOrder(3))
	
	dbSelectArea("GXD")
	GXD->(dbSetOrder(2))
	
	GWF->(dbSeek(GXE->GXE_FILDE))
	
	If lProgress
		SetRegua(If(Int(GWF->(RecCount()) - GWF->(RECnO())) >=0, Int(GWF->(RecCount()) - GWF->(RECnO())), 5))
	EndIf
	
	While !GWF->(Eof()) .And. GWF->GWF_FILIAL >= GXE->GXE_FILDE .And. GWF->GWF_FILIAL <= GXE->GXE_FILATE
		lVincCalc := .F.
		lSkip := .F.
		
		If lProgress
			IncRegua()
		EndIf
		
		//---------- Validações impeditivas/Parâmetros
		
		If !(GWF->GWF_TPCALC $ "1;6;8")
			GWF->(dbSkip())
			Loop
		EndIf
		
		If !(GWF->GWF_DTCRIA >= GXE->GXE_DTDE .And. GWF->GWF_DTCRIA <= GXE->GXE_DTATE)
			GWF->(dbSkip())
			Loop
		EndIf
		
		//Somente Cálculos com finalidade de documento de frete
		If MV_PAR01 == 2 .And. !( GWF->GWF_FINCAL  $ "1;2")
			GWF->(dbSkip())
			Loop 
		EndIf
		
		//Somente Cálculos com finalidade de documento de contrato
		If MV_PAR01 == 3 .And. GWF->GWF_FINCAL != "3"
			GWF->(dbSkip())
			Loop 
		EndIf
		
		//Somente Cálculos Estimativa
		If MV_PAR02 == 2 .And. GWF->GWF_TPCALC != "8"
			GWF->(dbSkip())
			Loop 
		EndIf
		
		//Somente Cálculos Normal/Redespacho
		If MV_PAR02 == 3 .And. !(GWF->GWF_TPCALC $ "1;6")
			GWF->(dbSkip())
			Loop 
		EndIf
		
		//---------- Validações impeditivas/Fixos
		
		// Já está relacionado a uma pré-fatura
		If GWJ->( dbSeek(GWF->GWF_FILIAL + GWF->GWF_NRPREF) ) 
			GWF->(dbSkip())
			Loop
		EndIf
		
		//Documentos de Carga relacionados a contrato de autonomos com fatura atualizada no contas a pagar
		If !Empty(GWF->GWF_NRCONT) .And. GW2->(dbSeek(GWF->GWF_FILIAL + GWF->GWF_NRCONT)) .And. GW2->GW2_SITFIN $ "2;4"
			GWF->(dbSkip())
			Loop
		EndIf
		
		// Possui um lote cancelado/estornado dentro do mesmo período do lote atual
		// Evitando duplicações de cálculo
		cGXE_PERIOD := GXE->GXE_PERIOD
		If GXD->(dbSeek(GWF->(GWF_FILIAL+GWF_NRCALC)))
			While !GXD->(Eof()) .And. GWF->(GWF_FILIAL+GWF_NRCALC) == GXD->(GXD_FILCAL+GXD_NRCALC)
				If GXE->(dbSeek(GXD->(GXD_FILIAL + GXD_CODLOT)));
					.And. cGXE_PERIOD == GXE->GXE_PERIOD;
					.And. GXE->GXE_SIT != "6"
					lSkip := .T.
					Exit
				EndIf
				
				GXD->(dbSkip())
			EndDo
		EndIf
		RestArea(aAreaGXE)
		If lSkip
			GWF->(dbSkip())
			Loop
		EndIf
		
		// Documentos de Carga relacionados a Documento de Frete com Fatura atualizada no Contas a Pagar
		// Guarda os documentos de carga para verificação posterior
		If GWH->(dbSeek(GWF->(GWF_FILIAL+GWF_NRCALC)))
			aGWH := {}
			While !GWH->(Eof()) .And. GWF->(GWF_FILIAL+GWF_NRCALC) == GWH->(GWH_FILIAL+GWH_NRCALC)
				If GWF->GWF_TPCALC == '8'
					aAdd(aGWH,GWH->(GWH_FILIAL+GWH_CDTPDC+GWH_EMISDC+GWH_SERDC+GWH_NRDC))
				EndIf
				If GW4->(dbSeek(GWH->(GWH_FILIAL+GWH_EMISDC+GWH_SERDC+GWH_NRDC+GWH_CDTPDC))) ;
					.And. GW3->(dbSeek(GW4->(GW4_FILIAL+GW4_CDESP+GW4_EMISDF+GW4_SERDF+GW4_NRDF+DTOS(GW4_DTEMIS))));
					.And. GW6->(dbSeek(GW3->GW3_FILIAL + GW3->GW3_EMIFAT + GW3->GW3_SERFAT + GW3->GW3_NRFAT + DTOS(GW3->GW3_DTEMFA)));
					.And. GW6->GW6_SITFIN == "4"
					lSkip := .T.
					Exit
				EndIf
				GWH->(dbSkip())
			EndDo
		EndIf
		
		If lSkip
			GWF->(dbSkip())
			Loop
		EndIf
		
		//Se o cálculo for de estimativa, não pode enviar caso os documentos desse cálculo possuir um cálculo normal dentro do mesmo período
		If GWF->GWF_TPCALC == '8'
			dbSelectArea("GWH")
			GWH->(dbSetOrder(2))
			aAreaGWF2 := GWF->(GetArea())
			For nX := 1 to Len(aGWH)
				GWH->(dbSeek(aGWH[nX]))
				While !GWH->(Eof()) .And. aGWH[nX] == GWH->(GWH_FILIAL+GWH_CDTPDC+GWH_EMISDC+GWH_SERDC+GWH_NRDC)
					If GWF->(dbseek(GWH->(GWH_FILIAL + GWH_NRCALC)));
						.And. GWF->GWF_DTCRIA >= GXE->GXE_DTDE .And. GWF->GWF_DTCRIA <= GXE->GXE_DTATE .And. GWF->GWF_TPCALC $ '1;6'
						lSkip := .T. // O cálculo já entrou ou vai entrar em outra interação
						Exit
					EndIf
					GWH->(dbSkip())
				EndDo
			Next nX
			RestArea(aAreaGWF2)
			dbSelectArea("GWH")
			GWH->(dbSetOrder(1))
		EndIf
		
		If lSkip
			GWF->(dbSkip())
			Loop
		EndIf
		
		// A montagem agrupada GWA_CTADEB+GWA_CCDEB+GWA_UNINEG
		If GWA->(dbSeek(GWF->GWF_FILIAL+If(GWF->GWF_TPCALC $ "1;6","1","4")+GWF->GWF_NRCALC))
			While !GWA->(Eof()) .And. GWA->GWA_FILIAL == GWF->GWF_FILIAL;
								   .And. GWA->GWA_TPDOC == If(GWF->GWF_TPCALC $ "1;6","1","4");
								   .And. AllTrim(GWA->GWA_NRDOC) == AllTrim(GWF->GWF_NRCALC)
				lVincCalc := .T.
				//	A despesa liquida/bruta é pelo parametro MV_PROVCON
				If (nX := aScan(aGXF,{|x| x[1] == GWA->GWA_CTADEB .And. x[2] == GWA->GWA_CCDEB .And. x[3] == GWA->GWA_UNINEG})) > 0
					aGXF[nX][4] += GWA->GWA_VLMOV
				Else
					aAdd(aGXF,{GWA->GWA_CTADEB,GWA->GWA_CCDEB,GWA->GWA_UNINEG,GWA->GWA_VLMOV})
				EndIf
				
				aAdd(aGWA,GWA->(RecNo()))
				GWA->(dbSkip())
			EndDo
		EndIf
		
		If lVincCalc
			aAdd(aCalc,{GWF->GWF_FILIAL,GWF->GWF_NRCALC})
		EndIf
		
		GWF->(dbSkip())
	EndDo
	
	RestArea(aAreaGXE)
	For nX := 1 to Len(aCalc)
		
		RecLock("GXD",.T.)
		GXD->GXD_FILIAL	:= GXE->GXE_FILIAL
		GXD->GXD_CODLOT	:= GXE->GXE_CODLOT
		GXD->GXD_FILCAL	:= aCalc[nX][1]
		GXD->GXD_NRCALC	:= aCalc[nX][2]
		MsUnlock("GXD")
	Next nX
	
	
	nX := 1
	For nX := 1 to Len(aGXF)
		RecLock("GXF",.T.)
		GXF->GXF_FILIAL := GXE->GXE_FILIAL
		GXF->GXF_CODLOT := GXE->GXE_CODLOT
		GXF->GXF_SEQ	:= nX
		GXF->GXF_CONTA	:= aGXF[nX][1]//GWA_CTADEB
		GXF->GXF_VALOR	:= aGXF[nX][4]//GWA_VLMOV
		GXF->GXF_TPLANC := "1"
		GXF->GXF_CCUSTO := aGXF[nX][2]//GWA_CCDEB
		GXF->GXF_UNINEG := aGXF[nX][3]//GWA_UNINEG	
		MsUnlock("GXF")
	Next nX
	
	RecLock("GXE",.F.)
	GXE->GXE_SIT	:= "1"
	MsUnlock("GXE")
	
	For nX := 1 to Len(aGWA)
		GWA->(dbGoTo(aGWA[nX]))
		RecLock("GWA",.F.)
		GWA->GWA_CODLOT := GXE->GXE_CODLOT
		msUnlock("GWA")
	Next nX
	
	RestArea(aAreaGWF)
	RestArea(aAreaGWJ)
	RestArea(aAreaGWH)
	RestArea(aAreaGW4)
	RestArea(aAreaGW3)
	RestArea(aAreaGW6)
	RestArea(aAreaGWA)
	RestArea(aAreaGXF)
	RestArea(aAreaGWM)
	RestArea(aAreaGXD)
	RestArea(aAreaGW2)
Return

Static Function ErroModel(oModel)
	//  A estrutura do vetor aErro com erro é:
	//  [1] Id do formulário de origem
	//  [2] Id do campo de origem
	//  [3] Id do formulário de erro
	//  [4] Id do campo de erro
	//  [5] Id do erro
	//  [6] mensagem do erro
	//  [7] mensagem da solução
	//  [8] Valor atribuido
	//  [9] Valor anterior
	Local aErro := oModel:GetErrorMessage()
	Help(,,'HELP',,'"Ocorreu um erro no campo: "' + aErro[4] + '". Motivo: "' + aErro[6] + '"',1,0)
Return

Static Function GravaModel(oModel)
	Local lRet := .F.
	If (lRet := oModel:VldData())
		oModel:CommitData()
	Else
		ErroModel(oModel)
	EndIf
	oModel:DeActivate()
	oModel:Destroy()
Return lRet

//Retorna o ultimo dia do período conforme o campo GXE_PERIOD, considerando qual mês deve ser avaliado (0 = mes do periodo, 1 mes seguinte...
Function GFEA096DIP(cPeriod,nMes)
	Local dData
	Local nMesPer := Val(SubStr(cPeriod,6))
	Local nAnoPer := Val(SubStr(cPeriod,1,4))
	Default nMes := 0
	
	nMesPer += 1 + nMes
	If nMesPer > 12
		nAnoPer += Int(nMesPer/12) // Quantidade de meses adicionada no periodo
		nMesPer := Mod(nMesPer,12) // meses é o resto da divisao
	EndIf
	
	dData := CTOD("01/" + StrZero(nMesPer,2) + "/" + StrZero(nAnoPer,4))-1
Return dData
//Atualiza o financeiro no ERP
Function GFEA096ATU()
	Local cMsg
	If GXE->GXE_SIT == "4"
		Help(,,'HELP',,"Financeiro já atualizado.",1,0)
		Return
	EndIf
	If GXE->GXE_SIT == "6"
		Help(,,'HELP',,"Financeiro já estornado.",1,0)
		Return
	EndIf
	cMsg := GFE096ILO("2")  
	If !Empty(cMsg)
		Help(,,'HELP',,cMsg,1,0)
	EndIf
Return

//DESAtualiza o financeiro no ERP
Function GFEA096DES()
	Local cMsg
	If GXE->GXE_SIT != "4"
		Help(,,'HELP',,"Financeiro deve estar atualizado para realizar o estorno.",1,0)
		Return
	EndIf
	cMsg := GFE096ILO("5")  
	If !Empty(cMsg)
		Help(,,'HELP',,cMsg,1,0)
	EndIf
Return

/*/{Protheus.doc} GFE096ILO
	
@author siegklenes.beulke
@since 14/01/2014
@version 1.0

@param cSituacao, Char, situação de integração desejada

@description

Integra um registro de lote

/*/

Function GFE096ILO(cSituacao)
	Local cMsg
	Local oModel := FWLoadModel("GFEA096")
	Local lIntGFE := SuperGetMv("MV_INTGFE",.F.,.F.)
	Local cIntGFE2 := SuperGetMv("MV_INTGFE2",.F.,"2")
	Local cERPGFE := GetMv("MV_ERPGFE")
	
	oModel:SetOperation( 4 )
	If !oModel:Activate()
		cMsg := oModel:GetErrorMessage()
		cMsg := '"Ocorreu um erro no campo: "' + cMsg[4] + '". Motivo: "' + cMsg[6] + '"'
		oModel:CommitData()
		oModel:Deactivate()
		RecLock("GXE",.F.)
		GXE->GXE_MOTIVO := cMsg
		MsUnlock("GXE")
		Return cMsg
	EndIf
	
	If oModel:GetModel('CALCGXF_VLR'):GetValue("TOTVALOR") == 0
		cMsg := "O valor do movimento contábil deve ser maior que zero. Verifique se foram relacionados cálculos e revise os critérios de seleção informados(Datas e Filiais). Se necessário, acione a ação relacionada 'Montar Lote'"
		oModel:CommitData()
		oModel:Deactivate()
		RecLock("GXE",.F.)
		GXE->GXE_MOTIVO := cMsg
		MsUnlock("GXE")
		Return cMsg
	Else
		If cSituacao != "5"
			oModel:GetModel("GFEA096_GXE"):SetValue("GXE_DTSIT",DDATABASE)
		EndIf
		oModel:GetModel("GFEA096_GXE"):SetValue("GXE_SIT",cSituacao)
		
		If !oModel:VldData()
			cMsg := oModel:GetErrorMessage()
			cMsg := '"Ocorreu um erro no campo: "' + cMsg[4] + '". Motivo: "' + cMsg[6] + '"'
			oModel:CommitData()			
			oModel:Deactivate()			
			RecLock("GXE",.F.)
			GXE->GXE_MOTIVO := cMsg
			MsUnlock("GXE")
			Return cMsg
		EndIf
		
		If  lIntGFE == .T. .And. cIntGFE2 $ "1S" .And. cERPGFE == "2" // Integra com o protheus e é direto
			cMsg:= IntegraSit(oModel,cSituacao)
		EndIf
		
		If cSituacao == "2" .And. lIntGFE == .T. .And. cIntGFE2 $ "1S" .And. cERPGFE == "2"
			oModel:GetModel("GFEA096_GXE"):SetValue("GXE_SIT",If(Empty(cMsg),"4","3"))
			oModel:GetModel("GFEA096_GXE"):SetValue("GXE_MOTIVO",cMsg)
		ElseIf cSituacao == "5" .And. lIntGFE == .T. .And. cIntGFE2 $ "1S" .And. cERPGFE == "2"
			oModel:GetModel("GFEA096_GXE"):SetValue("GXE_SIT",If(Empty(cMsg),"6","4"))
			oModel:GetModel("GFEA096_GXE"):SetValue("GXE_MOTIVO",cMsg)
			If Empty(cMsg)
				oModel:GetModel("GFEA096_GXE"):SetValue("GXE_DTSIT",StoD("        "))
			EndIf
		EndIf
		
		If !oModel:VldData()
			cMsg := oModel:GetErrorMessage()
			cMsg := '"Ocorreu um erro no campo: "' + cMsg[4] + '". Motivo: "' + cMsg[6] + '"'
			oModel:CommitData()
			RecLock("GXE",.F.)
			GXE->GXE_MOTIVO := cMsg
			MsUnlock("GXE")
		Else
			oModel:CommitData()
		EndIf
	EndIf
	oModel:Deactivate()
Return cMsg

Static Function IntegraSit(oModel,cSituacao)
	Local cMsg := ""
	
		Do Case

			Case cSituacao == "2"
				cMsg := AtuFinERP(oModel) //Atualização do lote no Financeiro

			Case cSituacao == "5"
				cMsg := DesAtuFinERP(oModel)//DesAtualização do lote no Financeiro

			Otherwise

				Return "Verifique a situação de integração do Lote("+cSituacao+")."

		EndCase

	
Return cMsg 

Static Function AtuFinERP(oModel)
	Local cMsg := ""
	Local oModelGXE := oModel:GetModel("GFEA096_GXE")
	Local oModelGXF := oModel:GetModel("GFEA096_GXF")
	Local aFornec := GFEA055GFL(oModelGXE:GetValue("GXE_CDEMIT")) // Retorna se o emissor do lote está no ERP
	Local dPeriod := GFEA096DIP(oModelGXE:GetValue("GXE_PERIOD"))//Ultimo dia do período
	Local dPeriodVc := GFEA096DIP(oModelGXE:GetValue("GXE_PERIOD"),1) //Ultimo dia do período do proximo mes
	Local aLoteFat := {}
	Local aRatCont := {}
	Local aRatAll := {}
	Local aErro
	Local nValorLot := 0
	Local nI := 0
	Private lMsHelpAuto := .T.
	Private lAutoErrNoFile := .T.
	Private lMsErroAuto := .F.
	
	If Empty(aFornec[1])
		cMsg := "Fornecedor do lote não cadastrado no Protheus."
	Else
		
		For nI := 1 to oModelGXF:Length()

			If nI != 1
				oModelGXF:GoLine( nI )
			EndIf

			nValorLot += oModelGXF:GetValue("GXF_VALOR")
			//Dados dos Rateios
			aRatCont := { {"CTJ_DEBITO"	, oModelGXF:GetValue("GXF_CONTA")	, Nil },;
							{"CTJ_VALOR"	, oModelGXF:GetValue("GXF_VALOR")	, Nil },;
							{"CTJ_CCD"		, oModelGXF:GetValue("GXF_CCUSTO")		, Nil } }

			Aadd(aRatAll, aRatCont)

		Next nI

		//Dados do Lote		
		aLoteFat := {	{"E2_PREFIXO"	, Space( TamSX3("E2_PREFIXO")[1]) 					, Nil },;
						{"E2_NUM" 		, Right(oModelGXE:GetValue("GXE_CODLOT"),TamSX3("E2_NUM")[1]), Nil },;
						{"E2_PARCELA"	, "1"                  									, Nil },;
						{"E2_TIPO"   	, "PR"                 									, Nil },;
						{"E2_NATUREZ"	, GetMv("MV_NTFGFE") 									, Nil },;
						{"E2_EMISSAO"	, dPeriod    											, Nil },;
						{"E2_VENCTO" 	, dPeriodVc   											, Nil },;
						{"E2_VENCREA"	, dPeriodVc   											, Nil },;
						{"E2_VALOR"  	, nValorLot            								, Nil },;
						{"E2_VLCRUZ" 	, nValorLot            								, Nil },;
						{"E2_FORNECE"	, aFornec[1]          									, Nil },;
						{"E2_LOJA"		, aFornec[2]          									, Nil },;
						{"E2_ORIGEM"	, "TOTVSGFE"          									, Nil },;
						{"E2_RATEIO"	, "S"          											, Nil } }
		MsAguarde( {|| MsExecAuto({ |a,b,c| FINA050(a,,b,,,,,c)}, aLoteFat,3,aRatAll ) }, 'Aguarde, enviando ao financeiro...' )
		If lMsErroAuto
			aErro := GetAutoGrLog()
			cMsg := ""

			For nI := 1 To Len(aErro)
				cMsg += aErro[nI] + CRLF
			Next nI

		EndIf
	EndIf
	
	
Return cMsg

Static Function DesAtuFinERP(oModel)
	Local cMsg := ""
	Local oModelGXE := oModel:GetModel("GFEA096_GXE")
	Local aFornec := GFEA055GFL(oModelGXE:GetValue("GXE_CDEMIT")) // Retorna se o emissor do lote está no ERP
	Local nI := 0
	Local aErro 
	Private lMsHelpAuto := .T.
	Private lAutoErrNoFile := .T.
	Private lMsErroAuto := .F.
	
	//Dados da Pré-Fatura
	aPreFat := {	{"E2_PREFIXO" , Space( TamSX3("E2_PREFIXO")[1])                               , Nil },;
					{"E2_NUM"     , PadR(oModelGXE:GetValue("GXE_CODLOT"),TamSX3("E2_NUM")[1]) , Nil },;
					{"E2_PARCELA" , AllTrim("1")+Space( (TamSX3("E2_PARCELA")[1])-(Len( AllTrim("1") )) ), Nil },;
					{"E2_TIPO"    , AllTrim("PR")+Space( (TamSX3("E2_TIPO")[1])-(Len( AllTrim("PR") )) ),Nil },;
					{"E2_FORNECE" , aFornec[1]                                                                 , Nil },;
					{"E2_LOJA"    , aFornec[2]                                                                 , Nil } }
	MsAguarde( {|| MsExecAuto({ |a,b| FINA050(a,,b)}, aPreFat,5 ) }, 'Aguarde, enviando ao financeiro...' )
	If lMsErroAuto
		aErro := GetAutoGrLog()
		cMsg := ""

		For nI := 1 To Len(aErro)
			cMsg += aErro[nI] + CRLF
		Next nI

	EndIf
Return cMsg
//Retorna o valor de um lote sem usar o model
Function GFEA096VL(cFil,cLot)
	Local nValor := 0
	Default cFil := GXE->GXE_FILIAL
	Default cLot := GXE->GXE_CODLOT
	dbSelectArea("GXF")
	GXF->(dbSetOrder(1))
	GXF->(dbSeek(cFil + cLot))
	While !GXF->(Eof()) .And. GXF->GXF_FILIAL == cFil .And. GXF->GXF_CODLOT == cLot
		nValor += GXF->GXF_VALOR
		GXF->(dbSkip())
	EndDo
Return nValor

//Habilita os campos edição enquanto o procedimento "Montar Lote" não for executado 
Function GFEA096WHE()
	Local oModel := FWModelActive()
	
Return oModel:GetModel("GFEA096_GXF"):GetValue("GXF_SEQ",1) == 0

// Validação de Post do Model
Function GFEA096POS(oModel)
	Local dDataIni	:= FwFldGet("GXE_DTDE")
	Local dDataFim	:= FwFldGet("GXE_DTATE")
	Local cPeriod	:= FwFldGet("GXE_PERIOD")
	Local dPeriod

	// cPeriodo 201401
	If Len(AllTrim(StrTran(cPeriod,"/",""))) < 6
		oModel:GetModel():SetErrorMessage(,"GXE_PERIOD",,"GXE_PERIOD",,"O período deve estar no formato de data aaaa/mm")
		Return .F.
	EndIf
	
	If Val(SubStr(cPeriod,6)) <= 0 .Or. Val(SubStr(cPeriod,6)) > 12
		oModel:GetModel():SetErrorMessage(,"GXE_PERIOD",,"GXE_PERIOD",,"O mês do período é inválido")
		Return .F.
	EndIf
	
	If (!Empty(SuperGetMv("MV_DTULFE",.F.,"")) .And. cPeriod <= GFEA096PER(.T.)) .Or. (Empty(SuperGetMv("MV_DTULFE",.F.,"")) .And. cPeriod < GFEA096PER())
		GFE096HELP("GFEA0962",'O período informado é inferior ou igual a data do último fechamento.','Informe um período superior a ' + GFEA096PER() + ' .')
		Return .F.
	EndIf
	
	If dDataIni > dDataFim
		oModel:GetModel():SetErrorMessage(,,,,,"O campo 'Data De' deve possuir uma data menor que o campo 'Data Ate'")
		Return .F.
	EndIf
	
	dPeriod := GFEA096DIP(cPeriod) // Último dia do período
	
	If dDataFim > dPeriod
		oModel:GetModel():SetErrorMessage(,,,,,"O campo 'Data Ate' deve possuir uma data menor que o campo 'Periodo'")
		Return .F.
	EndIf
	
Return .T.

//Ativação do Model
Function GFEA096PRE(oModel)
	Local nOp := oModel:GetOperation()
	If (nOp == MODEL_OPERATION_DELETE .Or. nOp == MODEL_OPERATION_UPDATE) .And. !(GXE->GXE_SIT $ "1;3") .And. !IsInCallStack("GFE096ILO")
		GFE096HELP("GFEA0961",'Não é possivel excluír ou alterar um lote de provisão após o primeiro envio ao ERP.','Efetue o estorno do lote atual e inclua um novo lote.')
		Return .F.
	EndIf
Return .T.

Function GFE096HELP(cIdHelp,cProblema,cSolucao)
	Local aMsg := {}
	Local cMsg := ""
	Local nTam := 40
	Local nPos := 1
	Local nSobra := 0
	
	While !Empty(cMsg:=SubStr(cProblema,nPos,nTam))
		nSobra := rat(" ",(cMsg))
		If nPos + nTam >= Len(cProblema)
			nSobra := 0
		EndIf 
		If nSobra > 0
			cMsg := Substr(cMsg,1,nSobra)
		Else
			nSobra := nTam
		EndIf
		aAdd(aMsg,cMsg)
		nPos +=nTam + (nSobra-nTam)
	EndDo
	
	PutHelp("P"+cIdHelp,aMsg,aMsg,aMsg)
	
	nPos := 1
	aMsg := {}
	While !Empty(cMsg:=SubStr(cSolucao,nPos,nTam))
		nSobra := rat(" ",(cMsg))
		If nPos + nTam >= Len(cSolucao)
			nSobra := 0
		EndIf 
		If nSobra > 0
			cMsg := Substr(cMsg,1,nSobra)
		Else	
			nSobra := nTam
		EndIf
		aAdd(aMsg,cMsg)
		nPos +=nTam + (nSobra-nTam)
	EndDo
	
	PutHelp("S"+cIdHelp,aMsg,aMsg,aMsg)
	
	HELP(" ",1,cIdHelp,cIdHelp )
Return
//Procura o próximo código de lote disponível
Function GFE096CodL()
	Local nTam := 8
	Local cGXENum := Right(GETSXENUM("GXE","GXE_CODLOT"),nTam)
	Local cGWJNum := Right(GETSXENUM("GWJ","GWJ_NRPF"),nTam)
	Local cNum := If(cGXENum>=cGWJNum,cGXENum,cGWJNum)
	Static cLastCod := ""
	dbSelectArea("GXE")
	GXE->(dbSetOrder(1))
	While GXE->(dbSeek(xFilial("GXE") + cNum))
		cNum := StrZero(Val(cNum)+1,nTam)
	EndDo
	If !Empty(cLastCod)
		GXE->(dbSeek(cLastCod))
	EndIf
	cLastCod := xFilial("GXE") + cNum
Return StrZero(Val(cNum),nTam)

//Retorna o valor dos campos
Function GFE096GXD(nTipo)
	dbselectarea("GWF")
	GWF->(dbSetOrder(1))
	GWF->(dbSeek(GXD->GXD_FILIAL+GXD->GXD_NRCALC))
	If nTipo == 1
		Return VLTOTFRET()
	EndIf
	If nTipo == 2
		Return GWF->GWF_VLICMS + GWF->GWF_VLPIS + GWF->GWF_VLCOFI
	EndIf
	If nTipo == 3
		Return If (GWF->GWF_CRDICM=='1',GWF->GWF_VLICMS,0) + If(GWF->GWF_CRDPC=='1',GWF->GWF_VLPIS + GWF->GWF_VLCOFI,0)
	EndIf
Return