#INCLUDE "GFEA032.ch"                                                                                                                  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GFEA032  ³ Autor ³ Luiz Fernando Soares  ³ Data ³ 25.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Registro de Ocorrencia                                  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GFEA032()	                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 			 ³        ³XXXXXX³	                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/**/

Function GFEA032()
	Local oBrowse

	Private cAliGWU
	Private _CodDocTransp
	Private aCalc := {}
	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("GWD") // Alias da tabela utilizada
	oBrowse:SetMenuDef("GFEA032") //  Nome do fonte onde esta a função MenuDef
	oBrowse:SetDescription(STR0044)	//"Registrar Ocorrência"

	oBrowse:AddLegend("GWD_SIT=='1'", "BLUE", STR0001 )	//"Pendente"
	oBrowse:AddLegend("GWD_SIT=='2'", "GREEN",STR0002 )	//"Aprovada"
	oBrowse:AddLegend("GWD_SIT=='3'", "RED", 	STR0003)	//"Reprovada"

	oBrowse:Activate()

	If !Empty(Select(cAliGWU))
		GFEDelTab(cAliGWU)
	EndIf

Return Nil

//--------------------------------------------------------------------//
//-------------------------Funcao MenuDEF----------------------------//
//-------------------------------------------------------------------//
Static Function MenuDef()
	Local aRotina := {}

	//-------------------------------------------------------
	// Adiciona botões do browse
	//-------------------------------------------------------
	 AAdd(aRotina, {STR0004                , 'AxPesqui'       , 0, 1 , 0, .F. /*Habilita Menu Funcional*/})
	 AAdd(aRotina, {STR0005                , "VIEWDEF.GFEC032", 0, 2 , 0, .F. /*Habilita Menu Funcional*/})
	 AAdd(aRotina, {STR0006                , "VIEWDEF.GFEA032", 0, 3 , 0, .F. /*Habilita Menu Funcional*/})
	 AAdd(aRotina, {STR0007                , "GFEA032ALT()"   , 0, 4 , 0, .F. /*Habilita Menu Funcional*/})
	 AAdd(aRotina, {'Excluir'              , "GFEA032DEL()"   , 0, 5 , 0, .F. /*Habilita Menu Funcional*/})//É proposital para aproveitar a viewdef do GFEC032
	 AAdd(aRotina, {STR0008                , "VIEWDEF.GFEA032", 0, 9 , 0, .F. /*Habilita Menu Funcional*/})
	 AAdd(aRotina, {STR0009                , "GFEA032APR()"   , 0, 11, 0, .F. /*Habilita Menu Funcional*/})
	 AAdd(aRotina, {"Cancelar Aprov/Reprov", "GFEA032CAN()"   , 0, 4 , 0, .F. /*Habilita Menu Funcional*/})
	 AAdd(aRotina, {"Simular"              , "GFEA032SIM()"   , 0, 4 , 0, .F. /*Habilita Menu Funcional*/})
	 AAdd(aRotina, {STR0010                , "VIEWDEF.GFEA032", 0, 8 , 0, .F. /*Habilita Menu Funcional*/})

	If SuperGetMv("MV_TMS2GFE", .F. , .F.)
		 AAdd(aRotina, {"Enviar TMS", "GFE032TMSINT()", 0, 12, 0, .F.  /*Habilita Menu Funcional*/})
	EndIf

	If ExistBlock("GFEA0322")
		aRotAdic := ExecBlock("GFEA0322 ",.f.,.f.)
		If ValType(aRotAdic) == "A"
			AEval(aRotAdic, {|x| AAdd(aRotina ,x)})
		EndIf
	EndIf

Return aRotina

//-------------------------------------------------------------------//
//-------------------------Funcao ModelDEF---------------------------//
//-------------------------------------------------------------------//
Static Function ModelDef()

	Local oModel
	Local oStructGWD := FWFormStruct(1, "GWD")
	Local oStructGWL := FWFormStruct(1, "GWL")

	// cID     Identificador do modelo
	// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
	// bPost   Code-Block de validação do formulário de edição
	// bCommit Code-Block de persistência do formulário de edição
	// bCancel Code-Block de cancelamento do formulário de edição
	oModel := MPFormModel():New("GFEA032", /*bPre*/, {|oModel| GFEA032VAL(oModel)}/* bPost*/, {|oModel| GFEA032CMT(oModel)}, /*bCancel*/)
	// cId          Identificador do modelo
	// cOwner       Identificador superior do modelo
	// oModelStruct Objeto com  a estrutura de dados
	// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
	// bPost        Code-Block de validação do formulário de edição
	// bLoad        Code-Block de carga dos dados do formulário de edição
	oModel:AddFields("GFEA032_GWD", Nil, oStructGWD,/*bPre*/,/*bPost*/,/*bLoad*/)

	oModel:AddGrid("GFEA032_GWL","GFEA032_GWD", oStructGWL,/*bLinePre*/,{|oModel| GFEA032VB(oModel)} /*bLinePost*/,/*bPre*/,/*bPost*/,/*bLoad*/)

	oModel:SetRelation("GFEA032_GWL",{{"GWL_FILIAL",'xFilial("GWD")'},{"GWL_NROCO","GWD_NROCO"}},"GWL_FILIAL+GWL_NROCO")

	oModel:SetPrimaryKey({"GWD_FILIAL", "GWD_NROCO"})

	oModel:GetModel("GFEA032_GWL"):SetUniqueLine({"GWL_FILDC", "GWL_TPDC", "GWL_EMITDC", "GWL_SERDC", "GWL_NRDC"})
	oModel:GetModel("GFEA032_GWL"):SetDelAllLine(.T.)
	oModel:SetOptional("GFEA032_GWL", .T.)
	oModel:SetVldActivate({|oModel| GFEA032VAC(oModel)})
	oModel:SetActivate({|oModel| GFEA032ACT(oModel)})
Return oModel

Function GFEA032VAC(oModel)
	Local lRet := .T.
	
	If oModel:GetOperation() == MODEL_OPERATION_DELETE
		
		If GWD->GWD_SIT == '2'
			Help(,,'HELP',, "Para excluir a ocorrência, é necessário efetuar o cancelamento da aprovação.",1,0)
			lRet := .F.
		EndIf
		
		If GWD->GWD_SIT == '3'
			Help(,,'HELP',, "Para excluir a ocorrência, é necessário efetuar o cancelamento da reprovação.",1,0)
			lRet := .F.
		EndIf
		
	EndIf
	
Return lRet
//-------------------------------------------------------------------//

Function GFEA032ACT(oModel)
	Local aAreaGWE
	Local aAreaGWU

	If IsInCallStack("GFEA044") .Or. IsInCallStack("GFEC041") .Or. IsInCallStack("GFEC054")

		oModel:GetModel("GFEA032_GWD"):SetValue("GWD_CDTRP"	, GWU->GWU_CDTRP)
		oModel:GetModel("GFEA032_GWL"):SetValue("GWL_NRDC"  	, GWU->GWU_NRDC)
		oModel:GetModel("GFEA032_GWL"):SetValue("GWL_FILDC"	, GWU->GWU_FILIAL)
		oModel:GetModel("GFEA032_GWL"):SetValue("GWL_EMITDC"	, GWU->GWU_EMISDC)
		oModel:GetModel("GFEA032_GWL"):SetValue("GWL_SERDC" 	, GWU->GWU_SERDC)
		oModel:GetModel("GFEA032_GWL"):SetValue("GWL_TPDC"  	, GWU->GWU_CDTPDC)

		If SuperGetMv("MV_TMS2GFE",.F.,.F.)
			aAreaGWE := GWE->(GetArea())

			If IsInCallStack("GFEC054")
				dbSelectArea("GWE")
				GWE->(dbSetOrder(1))
				If Empty(_CodDocTransp) .And. GWE->(dbSeek(GWU->(GWU_FILIAL+GWU_CDTPDC+GWU_EMISDC+GWU_SERDC+GWU_NRDC)))
					_CodDocTransp := GWE->(GWE_FILIAL+GWE_FILDT+GWE_NRDT+GWE_SERDT)
				EndIf
			Endif

			If IsInCallStack("GFEC054OCO")

				aAreaGWU := GWU->(GetArea())

				GWE->(dbSetOrder(2))
				GWE->(dbSeek(_CodDocTransp))

				dbSelectArea("GWU")
				GWU->(dbSetOrder(1))
				While !GWE->(Eof()) .And. GWE->(GWE_FILIAL+GWE_FILDT+GWE_NRDT+GWE_SERDT) == _CodDocTransp
					If GWU->(dbSeek(GWE->(GWE_FILIAL+GWE_CDTPDC+GWE_EMISDC+GWE_SERDC+GWE_NRDC))) ;
						.And. oModel:GetModel("GFEA032_GWD"):GetValue("GWD_CDTRP") == GWU->GWU_CDTRP; //Mesmo Transportador
						.And. !GFEA32SKDC() // Não está no model ainda
						oModel:GetModel("GFEA032_GWL"):AddLine()
						oModel:GetModel("GFEA032_GWL"):SetValue("GWL_NRDC"  , GWU->GWU_NRDC)
						oModel:GetModel("GFEA032_GWL"):SetValue("GWL_FILDC" , GWU->GWU_FILIAL)
						oModel:GetModel("GFEA032_GWL"):SetValue("GWL_EMITDC", GWU->GWU_EMISDC)
						oModel:GetModel("GFEA032_GWL"):SetValue("GWL_SERDC" , GWU->GWU_SERDC)
						oModel:GetModel("GFEA032_GWL"):SetValue("GWL_TPDC"  , GWU->GWU_CDTPDC)
					EndIf
					GWE->(dbSkip())
				EndDo

				RestArea(aAreaGWU)

			EndIf
			RestArea(aAreaGWE)

		EndIf
	EndIf

Return .T.

//-------------------------------------------------------------------//
//-------------------------Funcao ViewDef----------------------------//
//-------------------------------------------------------------------//
Static Function ViewDef()

	Local oModel     := FWLoadModel("GFEA032")
	Local oStructGWD := FWFormStruct(2, "GWD")
	Local oStructGWL := FWFormStruct(2, "GWL")
	
	Static nValorTot := 0
	Static oBrwGWU, cFilGWU, oViewOco, cGWUFil := GetNextAlias()
	
	Pergunte("GFEA032", .F.)

	oStructGWD:RemoveField("GWD_NMCLI")

	oStructGWD:AddGroup("GrpId" , "Identificação", "2", 2)
	oStructGWD:AddGroup("GrpReg", "Registro", "2", 2)
	oStructGWD:AddGroup("GrpGen", "Generalidades", "2", 2)
	oStructGWD:AddGroup("GrpPP" , "Pátios e Portarias", "2", 2)

	oStructGWD:AddGroup("GrpGer", "Gerais", "2", 2)
	oStructGWD:AddGroup("GrpApr", "Aprovação", "2", 2)

	oStructGWD:AddGroup("GrpInt" , "Integrações", "2", 2)

	oStructGWD:SetProperty("GWD_NROCO" , MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGWD:SetProperty("GWD_CDTRP" , MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGWD:SetProperty("GWD_NMTRP" , MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGWD:SetProperty("GWD_ORIGEM", MVC_VIEW_GROUP_NUMBER, "GrpId")

	oStructGWD:SetProperty("GWD_DSOCOR", MVC_VIEW_GROUP_NUMBER, "GrpReg")
	oStructGWD:SetProperty("GWD_DSOCOR" , MVC_VIEW_ORDEM, "01")
	oStructGWD:SetProperty("GWD_CDTIPO", MVC_VIEW_GROUP_NUMBER, "GrpReg")
	oStructGWD:SetProperty("GWD_CDTIPO" , MVC_VIEW_ORDEM, "02")
	oStructGWD:SetProperty("GWD_DSTIPO", MVC_VIEW_GROUP_NUMBER, "GrpReg")
	oStructGWD:SetProperty("GWD_DSTIPO" , MVC_VIEW_ORDEM, "03")
	oStructGWD:SetProperty("GWD_CDMOT" , MVC_VIEW_GROUP_NUMBER, "GrpReg")
	oStructGWD:SetProperty("GWD_CDMOT" , MVC_VIEW_ORDEM, "04")
	oStructGWD:SetProperty("GWD_DSMOT" , MVC_VIEW_GROUP_NUMBER, "GrpReg")
	oStructGWD:SetProperty("GWD_DSMOT" , MVC_VIEW_ORDEM, "05")

	If AScan(oStructGWD:aFields,{|x| x[1] == "GWD_PRESTS"}) != 0
		oStructGWD:SetProperty("GWD_PRESTS" , MVC_VIEW_GROUP_NUMBER, "GrpReg")
		oStructGWD:SetProperty("GWD_PRESTS" , MVC_VIEW_ORDEM, "06")
	EndIf
	If AScan(oStructGWD:aFields,{|x| x[1] == "GWD_DESPRE"}) != 0
		oStructGWD:SetProperty("GWD_DESPRE" , MVC_VIEW_GROUP_NUMBER, "GrpReg")
		oStructGWD:SetProperty("GWD_DESPRE" , MVC_VIEW_ORDEM, "07")
	EndIf

	oStructGWD:SetProperty("GWD_DSPROB", MVC_VIEW_GROUP_NUMBER, "GrpReg")
	oStructGWD:SetProperty("GWD_NMCONT", MVC_VIEW_GROUP_NUMBER, "GrpReg")
	oStructGWD:SetProperty("GWD_DTOCOR", MVC_VIEW_GROUP_NUMBER, "GrpReg")
	oStructGWD:SetProperty("GWD_HROCOR", MVC_VIEW_GROUP_NUMBER, "GrpReg")

	oStructGWD:SetProperty("GWD_QTPERN", MVC_VIEW_GROUP_NUMBER, "GrpGen")

	oStructGWD:SetProperty("GWD_NRMOV" , MVC_VIEW_GROUP_NUMBER, "GrpPP")
	oStructGWD:SetProperty("GWD_CDPTCT", MVC_VIEW_GROUP_NUMBER, "GrpPP")

	oStructGWD:SetProperty("GWD_DTCRIA", MVC_VIEW_GROUP_NUMBER, "GrpGer")
	oStructGWD:SetProperty("GWD_HRCRIA", MVC_VIEW_GROUP_NUMBER, "GrpGer")
	oStructGWD:SetProperty("GWD_ACAODF", MVC_VIEW_GROUP_NUMBER, "GrpGer")
	oStructGWD:SetProperty("GWD_ACAODC", MVC_VIEW_GROUP_NUMBER, "GrpGer")
	oStructGWD:SetProperty("GWD_SIT"   , MVC_VIEW_GROUP_NUMBER, "GrpGer")
	oStructGWD:SetProperty("GWD_USUCRI", MVC_VIEW_GROUP_NUMBER, "GrpGer")

	oStructGWD:SetProperty("GWD_DSSOLU", MVC_VIEW_GROUP_NUMBER, "GrpApr")
	oStructGWD:SetProperty("GWD_DTBAI" , MVC_VIEW_GROUP_NUMBER, "GrpApr")
	oStructGWD:SetProperty("GWD_HRBAI" , MVC_VIEW_GROUP_NUMBER, "GrpApr")
	oStructGWD:SetProperty("GWD_USUBAI", MVC_VIEW_GROUP_NUMBER, "GrpApr")

	If AScan(oStructGWD:aFields,{|x| x[1] == "GWD_SITTMS"}) != 0
		oStructGWD:SetProperty("GWD_SITTMS" , MVC_VIEW_GROUP_NUMBER, "GrpInt")
		oStructGWD:SetProperty("GWD_DTTMS" , MVC_VIEW_GROUP_NUMBER, "GrpInt")
		oStructGWD:SetProperty("GWD_MOTTMS" , MVC_VIEW_GROUP_NUMBER, "GrpInt")
		oStructGWD:SetProperty("GWD_QTDVOL" , MVC_VIEW_GROUP_NUMBER, "GrpInt")
	EndIf

	If IsInCallStack("GFEA044") .Or. IsInCallStack("GFEC041") .Or. IsInCallStack("GFEC054")

		oStructGWD:SetProperty("GWD_CDTRP", MVC_VIEW_CANCHANGE, .F.)

	EndIf

	oViewOco := FWFormView():New()

	oViewOco:SetModel(oModel)

	oViewOco:AddField("GFEA032_GWD", oStructGWD, /*cLinkID*/)

	oViewOco:AddOtherObject("GFEA032_GWL", {|oPanel, oObj| GFEA032GWL(oPanel, oObj)},,{|oPanel| oBrwGWU:Refresh()})

	oViewOco:SetFieldAction("GWD_CDTRP", {|oView, cIdView, cField, cValue| GFEA32LOAD(oView, cValue, .T.)})

	oViewOco:CreateHorizontalBox("MASTER", 55)
	oViewOco:CreateHorizontalBox("DETAILGWL", 45)

	oViewOco:SetOwnerView("GFEA032_GWD", "MASTER")
	oViewOco:SetOwnerView("GFEA032_GWL", "DETAILGWL")

	oViewOco:AddUserButton(STR0012, 'GCTIMG32', {|oView| GFEADCOK(oView)}) //"Doc. Relac."

Return oViewOco

//-------------------------------------------------------------------

Function GFEA32LOAD(oView, cValue, lChange, lPergunte)

	Local nTot      := 0
	Local nOp       := oView:GetModel():GetOperation()
	Local oModelGWL := oView:GetModel():GetModel("GFEA032_GWL")
	Local aSaveRows := FWSaveRows()
	Local nI
	Local lDisable  := .T.
	Local aRom      := {}
	Local lOp       := .F.
	Local aStruct   := {{"GWU_OK", "C", 2, 0}}
	Local aTmpStru  := {}
	Local lExistVol := GfeVerCmpo({"GWD_QTDVOL"})
	Local aAreaCGWU
	Local aPergunte := {'', '', '', '', '', '2', '', ''}
	
	If !lPergunte

		dbSelectArea("SX1")
		SX1->( dbSetOrder(1) )
		SX1->( dbSeek(PadR("GFEA032", 10)) )
		While !SX1->( Eof() ) .And. SX1->X1_GRUPO == PadR("GFEA032", 10)

			RecLock("SX1", .F.)

				SX1->X1_CNT01 := aPergunte[Val(SX1->X1_ORDEM)]

			SX1->( MsUnlock() )

			SX1->( dbSkip() )

		EndDo

		PswOrder(1)
		If PswSeek(RetCodUsr())
			cUserName := cEmpAnt + PswRet(1)[1][2]
			If FindProfDef(cUserName, "GFEA032", "PERGUNTE", "MV_PAR")
				WriteProfDef(cUserName, "GFEA032", "PERGUNTE", "MV_PAR", ; // Chave antiga
							 cUserName, "GFEA032", "PERGUNTE", "MV_PAR", ; // Chave nova
							 "C#G#        "			 + CRLF + ;
							 "C#G#        "			 + CRLF + ;
							 "C#G#        "			 + CRLF + ;
							 "D#G#        "			 + CRLF + ;
							 "D#G#        "			 + CRLF + ;
							 "C#G#2	    "			 + CRLF + ;
							 "D#G#        "			 + CRLF + ;
							 "D#G#        ")
			EndIf
		EndIf
		Pergunte("GFEA032", .F.)
	EndIf


	If lExistVol .AND. nOp == MODEL_OPERATION_INSERT //Reseta o valor da quantidade de volumes ao recarregar browse de escolha
			oView:GetModel():GetModel("GFEA032_GWD"):SetValue("GWD_QTDVOL",0)
	EndIf
	
	dbSelectArea("GWU")
	aTmpStru := GWU->( dbStruct() )
	AEval(aTmpStru, {|x| IIf(x[1] $ "GWU_FILIAL|GWU_CDTPDC|GWU_EMISDC|GWU_SEQ|GWU_SERDC|GWU_NRDC|GWU_DTENT", AAdd(aStruct, x), )})
	AAdd(aStruct, {"GWU_NMEMIS", "C", TamSX3("GU3_NMEMIT")[1], 0})
	AAdd(aStruct, {"GW1_CDDEST" , "C", TamSX3("GU3_CDEMIT")[1], 0})
	AAdd(aStruct, {"GU3_NMEMIT", "C", TamSX3("GU3_NMEMIT")[1], 0})

	AAdd(aStruct, {"GW1_QTVOL", "N", TamSX3("GW1_QTVOL")[1], TamSX3("GW1_QTVOL")[2]})
	AAdd(aStruct, {"GW1_NRROM", "C", TamSX3("GW1_NRROM")[1], TamSX3("GW1_NRROM")[2]})
	AAdd(aStruct, {"GW1_NRDC",  "C", TamSX3("GW1_NRDC")[1],  TamSX3("GW1_NRDC")[2]})
	AAdd(aStruct, {"GW1_DTSAI", "D", TamSX3("GW1_DTSAI")[1], TamSX3("GW1_DTSAI")[2]})

	If Empty(cValue)
		Return
	EndIf

	If lChange .And. (oModelGWL:Length() > 1 .Or. !oModelGWL:IsEmpty())

		For nI := 1 To oModelGWL:Length()

			oModelGWL:GoLine(nI)
			oModelGWL:DeleteLine()

		Next nI

		FWRestRows(aSaveRows)

	EndIf

	dbSelectArea(cAliGWU)
	(cAliGWU)->( dbSetorder(1) )
	ZAP

	cQuery := "SELECT ' ' AS GWU_OK, GWU.GWU_FILIAL, GWU.GWU_NRDC, GWU.GWU_CDTPDC, GWU.GWU_SERDC, GWU.GWU_SEQ, "
	cQuery += "GWU.GWU_EMISDC, GU3.GU3_NMEMIT AS GWU_NMEMIS, GWU.GWU_DTENT, GW1.GW1_QTVOL, "
	cQuery += "GW1.GW1_NRROM, GW1.GW1_NRDC, GW1.GW1_DTSAI,GW1.GW1_CDDEST, GU3DES.GU3_NMEMIT  "
	If ExistBlock("GFEA0324")
		cQuery := ExecBlock("GFEA0324",.F.,.F.,{(cQuery)})
	Endif
	cQuery += "FROM " + RetSQLName("GWU") + " GWU "
	cQuery += "INNER JOIN " + RetSQLName("GW1") + " GW1 ON GW1.GW1_FILIAL = '" + xFilial("GW1") + "' AND "
	cQuery += "GWU.GWU_CDTPDC = GW1.GW1_CDTPDC AND GWU.GWU_EMISDC = GW1.GW1_EMISDC AND "
	cQuery += "GWU.GWU_SERDC = GW1.GW1_SERDC AND GWU.GWU_NRDC = GW1.GW1_NRDC "
	cQuery += "INNER JOIN " + RetSQLName("GU3") + " GU3 ON (GU3.GU3_FILIAL = '" + xFilial("GU3") + "' AND "
	cQuery += "GU3.GU3_CDEMIT = GWU.GWU_EMISDC) "
	cQuery += "INNER JOIN " + RetSQLName("GU3") + " GU3DES ON (GU3DES.GU3_FILIAL = '" + xFilial("GU3") + "' AND "
	cQuery += "GU3DES.GU3_CDEMIT = GW1.GW1_CDDEST) "

	//Se não for inclusão através da GFEA044 e não for chamada do Pergunte.
	cQuery += "WHERE"
	If !IsInCallStack("GFEA044") .And. !lPergunte .And. nOp == MODEL_OPERATION_INSERT
		cQuery += " GW1.GW1_SIT = '4' AND "
	EndIf
	
	// Caso seja chamado pelo GFEA044 utiliza a GW1 que está ativa.
	If IsInCallStack("GFEA044")
		dbSelectArea("GW1")
		cQuery += " GW1.GW1_FILIAL = '" + GW1->GW1_FILIAL + "' AND "
		cQuery += " GW1.GW1_CDTPDC = '" + GW1->GW1_CDTPDC + "' AND "
		cQuery += " GW1.GW1_EMISDC = '" + GW1->GW1_EMISDC + "' AND "
		cQuery += " GW1.GW1_SERDC = '" + GW1->GW1_SERDC + "' AND "
		cQuery += " GW1.GW1_NRDC = '" + GW1->GW1_NRDC + "' AND "
	EndIf
	
	//Utiliza os filtros dos parâmetros caso seja chamado via pergunte.
	If lPergunte

		If !Empty(cRoman)
			cQuery += "GW1.GW1_NRROM = '" + cRoman + "' AND "
		EndIf

		If !Empty(cDcAte)
			cQuery += "GW1.GW1_NRDC >= '" + cDcDe + "' AND  GW1.GW1_NRDC  <= '" + cDcAte + "' AND "
		EndIf

		If !Empty(dDeSaiAte)
			cQuery += "GW1.GW1_DTSAI >= '" + DToS(dDtSaiDe) + "' AND GW1.GW1_DTSAI <= '" + DToS(dDeSaiAte) + "' AND "
		EndIf

		If cValToChar(cSit) != "3"
			cQuery += "GW1.GW1_SIT = '" + Iif(cValToChar(cSit) == "1", "5", "4") + "' AND "
		EndIf

		If !Empty(dDtEntAte)
			If cValToChar(cSit) == "1"
				cQuery += " GWU.GWU_DTENT >= '" + DToS(dDtEntDe) + "' AND GWU.GWU_DTENT <= '" + DToS(dDtEntAte) + "' AND "
			ElseIf cValToChar(cSit) == "3"
				cQuery += " ( (GWU.GWU_DTENT >= '" + DToS(dDtEntDe) + "' AND GWU.GWU_DTENT <= '" + DToS(dDtEntAte) + "' ) "
				cQuery += " OR GWU.GWU_DTENT = '' ) AND "
			EndIf
		EndIf

	EndIf

	cQuery += " GWU.GWU_CDTRP = '" + cValue + "' AND GWU.GWU_FILIAL = '" + xFilial("GWU") + "'"
	cQuery += "	AND GW1.D_E_L_E_T_ = '' AND GWU.D_E_L_E_T_ = '' AND GU3.D_E_L_E_T_ = '' AND GU3DES.D_E_L_E_T_ = ''"

	// Executa a criação da área de acordo com a Query montada.
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cGWUFil, .F., .T.)

	(cGWUFil)->( dbGoTop() )
	While !(cGWUFil)->( Eof() )
		If lDisable
			lDisable := .F.
		EndIf
		
		// Realiza a verificação se o registro será exibido.
		If lChange .Or. IIf(Empty(cFilGWU), .T., &(cFilGWU))
			dbSelectArea(cAliGWU)
			(cAliGWU)->( dbSetOrder(1) ) //GWU_FILIAL+GWU_CDTPDC+GWU_EMISDC+GWU_SERDC+GWU_NRDC+GWU_SEQ
			If !(cAliGWU)->( dbSeek((cGWUFil)->GWU_FILIAL + ;
										(cGWUFil)->GWU_CDTPDC + ;
										(cGWUFil)->GWU_EMISDC + ;
										(cGWUFil)->GWU_SERDC  + ;
										(cGWUFil)->GWU_NRDC   + ;
										(cGWUFil)->GWU_SEQ ))
				RecLock(cAliGWU, .T.)
					(cAliGWU)->GWU_FILIAL := (cGWUFil)->GWU_FILIAL
					(cAliGWU)->GWU_NRDC   := (cGWUFil)->GWU_NRDC  
					(cAliGWU)->GWU_CDTPDC := (cGWUFil)->GWU_CDTPDC
					(cAliGWU)->GWU_SERDC  := (cGWUFil)->GWU_SERDC 
					(cAliGWU)->GWU_SEQ    := (cGWUFil)->GWU_SEQ   
					(cAliGWU)->GWU_EMISDC := (cGWUFil)->GWU_EMISDC
					(cAliGWU)->GWU_NMEMIS := (cGWUFil)->GWU_NMEMIS
					(cAliGWU)->GWU_DTENT  := StoD((cGWUFil)->GWU_DTENT)
					(cAliGWU)->GW1_CDDEST := (cGWUFil)->GW1_CDDEST
					(cAliGWU)->GU3_NMEMIT := (cGWUFil)->GU3_NMEMIT
					(cAliGWU)->GW1_NRROM	 := (cGWUFil)->GW1_NRROM
					(cAliGWU)->GWU_OK     := oBrwGWU:Mark()
					If ExistBlock("GFEA0325")
						ExecBlock("GFEA0325",.F.,.F.,{(cAliGWU),(cGWUFil)})
					EndIf
					(cAliGWU)->( MSUnlock() )
			EndIf

			If IsInCallStack("GFEA044") .And. !lOp
				lOp := .T.
				aRom := {}
				aRom := GFEA32REL()

				
				
				If (Len(aRom) > 0 .OR. !Empty(aRom)) .And. IIf(!Empty((cGWUFil)->GW1_NRROM),MsgYesNo("Deseja vincular os Documentos de Carga do mesmo Romaneio?"),.F.)

					dbSelectArea(cAliGWU)
					(cAliGWU)->( dbSetOrder(1) )
					
					For nI := 1 To Len(aRom)
						If !(cAliGWU)->( dbSeek(aRom[nI][1] + aRom[nI][2] + aRom[nI][3] + aRom[nI][4] + aRom[nI][5] + aRom[nI][6]) )
							RecLock(cAliGWU, .T.)
								(cAliGWU)->GWU_FILIAL := aRom[nI][1]
								(cAliGWU)->GWU_NRDC   := aRom[nI][5]
								(cAliGWU)->GWU_CDTPDC := aRom[nI][2]
								(cAliGWU)->GWU_SERDC  := aRom[nI][4]
								(cAliGWU)->GWU_SEQ    := aRom[nI][6]
								(cAliGWU)->GWU_EMISDC := aRom[nI][3]
								(cAliGWU)->GWU_DTENT  := CTOD(aRom[nI][7])
								(cAliGWU)->GWU_NMEMIS := Posicione("GU3", 1, xFilial("GU3") + aRom[nI][3] , "GU3_NMEMIT")
								(cAliGWU)->GW1_CDDEST := aRom[nI][9]
								(cAliGWU)->GU3_NMEMIT := Posicione("GU3", 1, xFilial("GU3") + aRom[nI][9] , "GU3_NMEMIT")
						Else
							RecLock(cAliGWU, .F.)
						EndIf

						If ExistBlock("GFEA0329")
							ExecBlock("GFEA0329",.F.,.F.,{(cAliGWU),aRom,nI})
						EndIf	
					
						(cAliGWU)->GWU_OK     := oBrwGWU:Mark()
						(cAliGWU)->( MSUnlock() )
						GFEA32MOD()
						If lExistVol .And. nOp == MODEL_OPERATION_INSERT .And. oBrwGWU:IsMark(oBrwGWU:Mark())
							oView:GetModel():GetModel("GFEA032_GWD"):SetValue("GWD_QTDVOL"  ,;
							oView:GetModel():GetModel("GFEA032_GWD"):GetValue("GWD_QTDVOL") + aRom[nI][8])
						EndIf

					Next nI
				Else
					aCalc := {}

					dbSelectArea("GWH")
					GWH->( dbSetOrder(2) )
					GWH->( dbSeek(xFilial("GWH") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) ) //Retirar campo filial quando puder relacionar ocorrência e DC de filiais distintas.
					While !GWH->( Eof()) .And. GWH->GWH_FILIAL == xFilial("GWH") .AND. GWH->GWH_CDTPDC == GW1->GW1_CDTPDC .AND. GWH->GWH_EMISDC == GW1->GW1_EMISDC .AND. GWH->GWH_SERDC == GW1->GW1_SERDC .AND. GWH->GWH_NRDC == GW1->GW1_NRDC
						aCalc := GFEA32CAL()
						dbSelectArea("GWH")
						GWH->( dbSkip() )
					EndDo
					If (Len(aCalc) > 0 .or. !Empty(aCalc)) .and. MsgYesNo("Deseja vincular os Documentos de Carga da mesma entrega?")
						aAreaCGWU := (cAliGWU)->(GetArea())
						dbSelectArea(cAliGWU)
						(cAliGWU)->( dbSetOrder(1) )
						For nI := 1 To Len(aCalc)
							If !(cAliGWU)->( dbSeek(aCalc[nI][1] + aCalc[nI][2] + aCalc[nI][3] + aCalc[nI][4] + aCalc[nI][5] + aCalc[nI][6]) )
								RecLock(cAliGWU, .T.)
									(cAliGWU)->GWU_FILIAL := aCalc[nI][1]
									(cAliGWU)->GWU_NRDC   := aCalc[nI][5]
									(cAliGWU)->GWU_CDTPDC := aCalc[nI][2]
									(cAliGWU)->GWU_SERDC  := aCalc[nI][4]
									(cAliGWU)->GWU_SEQ    := aCalc[nI][6]
									(cAliGWU)->GWU_EMISDC := aCalc[nI][3]
									(cAliGWU)->GWU_DTENT  := CTOD(aCalc[nI][7])
									(cAliGWU)->GWU_NMEMIS := Posicione("GU3", 1, xFilial("GU3") + aCalc[nI][3] , "GU3_NMEMIT")
									(cAliGWU)->GW1_CDDEST := aCalc[nI][9]
									(cAliGWU)->GU3_NMEMIT := Posicione("GU3", 1, xFilial("GU3") + aCalc[nI][9] , "GU3_NMEMIT")
							Else
								RecLock(cAliGWU, .F.)
							EndIf
						
							If ExistBlock("GFEA0329")
								ExecBlock("GFEA0329",.F.,.F.,{(cAliGWU),aCalc ,nI})
							EndIf		
													
							(cAliGWU)->GWU_OK     := oBrwGWU:Mark()
							(cAliGWU)->( MSUnlock() )

							GFEA32MOD()
							If lExistVol .And. nOp == MODEL_OPERATION_INSERT .And. oBrwGWU:IsMark(oBrwGWU:Mark())
								oView:GetModel():GetModel("GFEA032_GWD"):SetValue("GWD_QTDVOL"  ,;
								oView:GetModel():GetModel("GFEA032_GWD"):GetValue("GWD_QTDVOL") + aCalc[nI][8])
							EndIf

							Next nI

							RestArea(aAreaCGWU)
						EndIf
					EndIf
				EndIf

				nTot++

				RecLock(cAliGWU, .F.)
					(cAliGWU)->GWU_OK := IIf(GFEA32SKDC(), oBrwGWU:Mark(), "")
				(cAliGWU)->( MSUnlock() )
				If lExistVol .And. nOp == MODEL_OPERATION_INSERT .And. oBrwGWU:IsMark(oBrwGWU:Mark())
					oView:GetModel():GetModel("GFEA032_GWD"):SetValue("GWD_QTDVOL"  , ;
					oView:GetModel():GetModel("GFEA032_GWD"):GetValue("GWD_QTDVOL") + (cAliGWU)->GW1_QTVOL)
				EndIf
			EndIf

		(cGWUFil)->( dbSkip() )
	EndDo
	
	If nOp != MODEL_OPERATION_DELETE

		oBrwGWU:Enable()

		If lExistVol .And. nOp == MODEL_OPERATION_INSERT
			oView:Refresh()
		EndIf
	EndIf
	
	oBrwGWU:Refresh(.T.)
	
	(cGWUFil)->(dbCloseArea())
Return

//-------------------------------------------------------------------
Function GFEA32SKDC(lBlank)
	Local oModel    := FWModelActive()
	Local oModelGWL := oModel:GetModel("GFEA032_GWL")

	Default lBlank  := .F.

	If lBlank .And. oModelGWL:IsEmpty()
		Return .T.
	EndIf
	
	If IsInCallStack("GFEC054")
		Return oModelGWL:SeekLine({{"GWL_NRDC", (cAliasGWU)->GWU_NRDC}, {"GWL_FILDC", (cAliasGWU)->GWU_FILIAL}, {"GWL_EMITDC", (cAliasGWU)->GWU_EMISDC},;
						  {"GWL_SERDC", (cAliasGWU)->GWU_SERDC}, {"GWL_TPDC", (cAliasGWU)->GWU_CDTPDC}}) .And. !oModelGWL:IsDeleted()
	Else
		Return oModelGWL:SeekLine({{"GWL_NRDC", (cGWUFil)->GWU_NRDC}, {"GWL_FILDC", (cGWUFil)->GWU_FILIAL}, {"GWL_EMITDC", (cGWUFil)->GWU_EMISDC},;
						  {"GWL_SERDC", (cGWUFil)->GWU_SERDC}, {"GWL_TPDC", (cGWUFil)->GWU_CDTPDC}}) .And. !oModelGWL:IsDeleted()
	EndIf

Return

//-------------------------------------------------------------------
Function GFEA32FDC()

	Local oFilter  := FWFilter():New(oBrwGWU:GetOwner())
	Local aFields  := {}
	Local aTmpStru := {}
	Local nI
	Local cFilter  := 'GWU_FILIAL|GWU_CDTPDC|GWU_EMISDC|GWU_SEQ|GWU_SERDC|GWU_NRDC|GWU_DTENT'
	
	dbSelectArea(cAliGWU)
	aTmpStru := (cAliGWU)->( dbStruct() )

	AAdd(aTmpStru, {"GWU_NMEMIS", "C", TamSX3("GU3_NMEMIT")[1], 0})

	If ExistBlock("GFEA0326")
		cFilter := ExecBlock("GFEA0326",.F.,.F.,{cFilter})
	EndIf
	
	For nI := 1 To Len(aTmpStru)
		If aTmpStru[nI][1] $ cFilter

			dbSelectArea("SX3")
			SX3->( dbSetOrder(2) )
			If SX3->( dbSeek(IIf(aTmpStru[nI][1]=="GWU_NMEMIS", "GW1_NMEMIS", aTmpStru[nI][1])) )

				If aTmpStru[nI][1]=="GWU_DTENT"
					AAdd(aFields, {"sToD((cGWUFil)->" + aTmpStru[nI][1] + ")", X3TITULO(), aTmpStru[nI][2], aTmpStru[nI][3], aTmpStru[nI][4], X3PICTURE()})
				Else                                                       
					AAdd(aFields, {"(cGWUFil)->" + aTmpStru[nI][1], X3TITULO(), aTmpStru[nI][2], aTmpStru[nI][3], aTmpStru[nI][4], X3PICTURE()})
				EndIf

			EndIf

		EndIf
	Next nI

	AAdd(aFields, {"(cGWUFil)->GW1_NRROM", "Romaneio", "C", TamSX3("GW1_NRROM")[1], 0, Replicate("9", TamSX3("GW1_NRROM")[1])})
	AAdd(aFields, {"(cGWUFil)->GW1_CDDEST", "Cod Dest", "C", TamSX3("GW1_CDDEST")[1], TamSX3("GW1_CDDEST")[2], Replicate("9", TamSX3("GW1_CDDEST")[1])})

	oFilter:SetAlias(cAliGWU)
	oFilter:SetProfileID("1")
	oFilter:SetField(aFields)
	oFilter:SetExecute({|| cFilGWU := oFilter:GetExprAdvPL(), GFEA32LOAD(oViewOco, FWFldGet("GWD_CDTRP"), .F.)})
	oFilter:DisableValid(.F.)
	oFilter:CleanFilter(.F.)

	//Filtros
	AAdd(oFilter:aCheckFil, oViewOco:GetModel():GetOperation() != MODEL_OPERATION_INSERT .Or. IsInCallStack("GFEA044") .Or. IsInCallStack("GFEC041") .Or. IsInCallStack("GFEC054OCO"))
	AAdd(oFilter:aFilter, {"Somente Relacionados", "GFEA32SKDC()",, {}, .F., .F., .F.,,})

	AAdd(oFilter:aCheckFil, .T.)
	AAdd(oFilter:aFilter, {"Parametros", "GFEA32PERG()",, {}, .T., .T., .F.,,})

	If IsInCallStack("GFEC054")
		AAdd(oFilter:aCheckFil, .T.)
		AAdd(oFilter:aFilter, {"Documento de Transporte", "GFEA32DTP()",, {}, .T., .T., .F.,,})
	EndIf

	//Filtro pro romaneio com pergunta ao usuário, colocado no pergunte.
	//AAdd(oFilter:aCheckFil, .T.)
	//AAdd(oFilter:aFilter, {"Romaneio", '"%GW1->GW1_NRROM0%" $ GW1->GW1_NRROM',, {{'GW1->GW1_NRROM','FIELD'},{'..','OPERATOR'},{'%GW1->GW1_NRROM0%','EXPRESSION'}}, .F., .F., .T.,,})
	//-------

	oFilter:LoadFilter()

	oFilter:Activate()

Return Nil

Function GFEA32DTP()
	Local lRet := .F.
	Local aAreaGWE := GWE->(GetArea())
	
	dbSelectArea("GWE")
	GWE->(dbSetOrder(1))
	GWE->(dbSeek(GWU->(GWU_FILIAL+GWU_CDTPDC+GWU_EMISDC+GWU_SERDC+GWU_NRDC)))

	lRet := _CodDocTransp == GWE->(GWE_FILIAL+GWE_FILDT+GWE_NRDT+GWE_SERDT)

	RestArea(aAreaGWE)	
Return lRet

//-------------------------------------------------------------------

Function GFEA32PDC(lVincRom)

	Private cRoman
	Private cDcDe
	Private cDcAte
	Private dDtSaiDe
	Private dDtSaiAte
	Private nSit
	Private dDtEntDe
	Private dDtEntAte	
	
	Default lVincRom := .F.
	
	If lVincRom
	
		cRoman    := (cAliGWU)->GW1_NRROM
		cDcDe     := ""
		cDcAte    := ""
		dDtSaiDe  := MV_PAR04
		dDeSaiAte := MV_PAR05
		cSit      := MV_PAR06
		dDtEntDe  := MV_PAR07
		dDtEntAte := MV_PAR08

		GFEA32LOAD(oViewOco, FwFldGet("GWD_CDTRP"), .T., .T.)
	
	Else

	If Pergunte("GFEA032", .T.)

		cRoman := MV_PAR01
		cDcDe := MV_PAR02
		cDcAte := MV_PAR03
		dDtSaiDe := MV_PAR04
		dDeSaiAte := MV_PAR05
		cSit := MV_PAR06
		dDtEntDe := MV_PAR07
		dDtEntAte := MV_PAR08

		GFEA32LOAD(oViewOco, FwFldGet("GWD_CDTRP"), .F., .T.)
	
		EndIf
	EndIf

Return Nil

//-------------------------------------------------------------------

Static Function GFEA32PERG()

	If ((cAliGWU)->GW1_NRROM == MV_PAR01 .Or. Empty(MV_PAR01)) .And. ;
		(cAliGWU)->GW1_NRDC  >= MV_PAR02 .And. ((cAliGWU)->GW1_NRDC <= MV_PAR03 .Or. Empty(MV_PAR03)) .And. ;
		(cAliGWU)->GW1_DTSAI >= MV_PAR04 .And. ((cAliGWU)->GW1_DTSAI <= MV_PAR05 .Or. Empty(MV_PAR05))

		If MV_PAR06 == 1 // Entregue

			Return (cAliGWU)->GWU_DTENT >= MV_PAR07 .And. ((cAliGWU)->GWU_DTENT <= MV_PAR08 .Or. Empty(MV_PAR08)) .And. !Empty((cAliGWU)->GWU_DTENT)

		ElseIf MV_PAR06 == 2 // Não Entregue

			Return Empty((cAliGWU)->GWU_DTENT)

		Else // Todas

			Return Empty((cAliGWU)->GWU_DTENT) .Or. ((cAliGWU)->GWU_DTENT >= MV_PAR07 .And. ((cAliGWU)->GWU_DTENT <= MV_PAR08 .Or. Empty(MV_PAR08)) .And. !Empty((cAliGWU)->GWU_DTENT))

		EndIf

	EndIf

Return .F.

//-------------------------------------------------------------------

Function GFEA032GWL(oPanel, oObj)

	Local aStruct  := {{"GWU_OK", "C", 2, 0}}
	Local aTmpStru := {}
	Local nI
	Local aPos     := {{"GWU_FILIAL", 1},;
						{"GWU_NRDC"  , 2},;
						{"GWU_CDTPDC", 3},;
						{"GWU_SERDC" , 4},;
						{"GWU_SEQ"   , 5},;
						{"GWU_DTENT" , 6},;
						{"GW1_CDDEST", 7},;
						{"GU3_NMEMIT", 8},;
						{"GWU_EMISDC", 9},;
						{"GWU_NMEMIS",10}}
	Local aHeader  
	Local oView    := oObj:oControl
	Local aRet := {}

	dbSelectArea("GWU")
	aTmpStru := GWU->( dbStruct() )

	AEval(aTmpStru, {|x| IIf(x[1] $ "GWU_FILIAL|GWU_CDTPDC|GWU_EMISDC|GWU_SEQ|GWU_SERDC|GWU_NRDC|GWU_DTENT", AAdd(aStruct, x), )})

	AAdd(aStruct, {"GWU_NMEMIS", "C", TamSX3("GU3_NMEMIT")[1], 0})
	AAdd(aStruct, {"GW1_CDDEST", "C", TamSX3("GW1_CDDEST")[1], TamSX3("GW1_CDDEST")[2]})
	AAdd(aStruct, {"GU3_NMEMIT", "C", TamSX3("GU3_NMEMIT")[1], TamSX3("GU3_NMEMIT")[2]})


	If ExistBlock("GFEA0327")
		aRet := ExecBlock("GFEA0327",.F.,.F.,{aPos,Len(aPos),aStruct})
		aPos := aRet[1]
		aStruct := aRet[2]
	EndIf

	aHeader := Array(Len(aPos))
	
	For nI := 2 To Len(aStruct)

		dbSelectArea("SX3")
		SX3->( dbSetOrder(2) )
		If SX3->( dbSeek(IIf(aStruct[nI][1]=="GWU_NMEMIS", "GW1_NMEMIS", aStruct[nI][1])) )

			aHeader[aPos[AScan(aPos, {|x| x[1]==aStruct[nI][1]})][2]] := ;
			{;
			IIf(aStruct[nI][1]=="GWU_SEQ", "Seq. Trecho", X3TITULO()), ; //Título
			aStruct[nI][1], ; // Nome do campo
			aStruct[nI][2], ; // Tipo
			aStruct[nI][3], ; // Tamanho
			aStruct[nI][4], ; // Decimal
			X3PICTURE() ;     // Picture
			}

		EndIf

	Next nI
	aHeader[7] := {"Cod. Destin.","GW1_CDDEST","C",TamSx3("GW1_CDDEST")[1],0,"@!"}
	aHeader[8] := {"Nome Destinatário","GU3_NMEMIT","C",TamSx3("GU3_NMEMIT")[1],0,"@!"}

//	AAdd(aStruct, {"GW1_CDDEST", "C", TamSX3("GW1_CDDEST")[1], TamSX3("GW1_CDDEST")[2]})
//	AAdd(aStruct, {"GU3_NMEMIT", "C", TamSX3("GU3_NMEMIT")[1], TamSX3("GU3_NMEMIT")[2]})
	AAdd(aStruct, {"GW1_QTVOL", "N", TamSX3("GW1_QTVOL")[1], TamSX3("GW1_QTVOL")[2]})
	AAdd(aStruct, {"GW1_NRROM", "C", TamSX3("GW1_NRROM")[1], TamSX3("GW1_NRROM")[2]})
	AAdd(aStruct, {"GW1_NRDC",  "C", TamSX3("GW1_NRDC")[1],  TamSX3("GW1_NRDC")[2]})
	AAdd(aStruct, {"GW1_DTSAI", "D", TamSX3("GW1_DTSAI")[1], TamSX3("GW1_DTSAI")[2]})

	cAliGWU := GFECriaTab({aStruct, {"GWU_FILIAL+GWU_CDTPDC+GWU_EMISDC+GWU_SERDC+GWU_NRDC+GWU_SEQ",;
									 "GWU_CDTPDC+GWU_EMISDC+GWU_SERDC+GWU_NRDC+GWU_SEQ+GWU_FILIAL",;
									 "GWU_OK+GWU_FILIAL+GWU_CDTPDC+GWU_EMISDC+GWU_SERDC+GWU_NRDC"}})

	oBrwGWU := FWMarkBrowse():New()
	oBrwGWU:SetTemporary(.T.)
	oBrwGWU:SetAlias(cAliGWU)
	oBrwGWU:SetFields(aHeader)
	oBrwGWU:SetOwner(oPanel)
	oBrwGWU:SetMenuDef("")
	oBrwGWU:SetProfileID("1")
	oBrwGWU:SetFieldMark("GWU_OK")
	oBrwGWU:SetDescription("Documentos de Carga")
	oBrwGWU:DisableReport()
	oBrwGWU:SetSeeAll(.T.)
	oBrwGWU:SetAllMark({|| })
	oBrwGWU:SetCustomMarkRec({|| GFEA32MARK()})

	//Botões
	oBrwGWU:AddButton("Parâmetros", "GFEA32PDC()",, 3, 0)
	oBrwGWU:AddButton("Filtrar"   , "GFEA32FDC()",, 3, 0)
	oBrwGWU:AddButton("Doc Carga" , "GFEA32DOC()",, 2, 0)
	oBrwGWU:AddButton("Romaneio"  , "GFEA32ROM()",, 2, 0)
	//------

	oBrwGWU:Activate()

	oBrwGWU:Disable()

	If SuperGetMv("MV_TMS2GFE",.F.,.F.) .And. IsInCallStack("GFEC054")
		cFilGWU := "GFEA32SKDC(.T.) .And. GFEA32DTP()"
	Else
		cFilGWU := "GFEA32SKDC(.T.)"
	EndIf
	GFEA32LOAD(oView, oView:GetModel():GetModel("GFEA032_GWD"):GetValue("GWD_CDTRP"), .F.)

	// Código abaixo foi necessário pois o foco estava no browse - oBrwGWU:Activate()
	// fazendo com que o usuário tivesse que clicar no campo Transportador para começar a digitação da ocorrência
	oView:GetViewObj("GFEA032_GWD")[3]:GetFWEditCTRL("GWD_CDTRP"):OCONTAINER:NextControl():SetFocus()

Return Nil
//-------------------------------------------------------------------

Function GFEA32DOC()

	dbSelectArea("GW1")
	GW1->( dbSetOrder(1) )
	If GW1->( dbSeek((cAliGWU)->GWU_FILIAL + (cAliGWU)->GWU_CDTPDC + (cAliGWU)->GWU_EMISDC + (cAliGWU)->GWU_SERDC + (cAliGWU)->GWU_NRDC) )

		FWExecView("Visualizar", "GFEC040", 1,, {||.T.})

	EndIf

Return Nil

//-------------------------------------------------------------------

Function GFEA32ROM()

	dbSelectArea("GW1")
	GW1->( dbSetOrder(1) )
	If GW1->( dbSeek((cAliGWU)->GWU_FILIAL + (cAliGWU)->GWU_CDTPDC + (cAliGWU)->GWU_EMISDC + (cAliGWU)->GWU_SERDC + (cAliGWU)->GWU_NRDC) )

		dbSelectArea("GWN")
		GWN->( dbSetOrder(1) )
		If GWN->( dbSeek(xFilial("GW1") + GW1->GW1_NRROM) )
			FWExecView("Visualizar", "GFEC050", 1,, {||.T.})
		EndIf

	EndIf

Return Nil

//-------------------------------------------------------------------

Function GFEA32MARK(lMark)

	Local aAreaGWU  := (cAliGWU)->( GetArea() )
	Local aAreaGW1  := GW1->( GetArea() )
	Local cChave    := (cAliGWU)->GWU_FILIAL + (cAliGWU)->GWU_CDTPDC + (cAliGWU)->GWU_EMISDC + (cAliGWU)->GWU_SERDC + (cAliGWU)->GWU_NRDC + (cAliGWU)->GWU_SEQ
	Local nDC       := 0
	Local nQtdVol := 0

	Default lMark     := .F.

	If !oBrwGWU:IsMark(oBrwGWU:Mark()) .Or. lMark
		lMark := .T.
	EndIf

	If lMark
		lMark := GFEA32DCREL()
		If lMark
			nDC++
		EndIf
	EndIf

	dbSelectArea(cAliGWU)
	(cAliGWU)->( dbSetOrder(1) )
	(cAliGWU)->( dbSeek(cChave) )
	While !(cAliGWU)->( Eof() ) .And. (cAliGWU)->GWU_FILIAL + (cAliGWU)->GWU_CDTPDC + (cAliGWU)->GWU_EMISDC + ;
		  (cAliGWU)->GWU_SERDC + (cAliGWU)->GWU_NRDC + (cAliGWU)->GWU_SEQ == cChave

		RecLock(cAliGWU, .F.)
			(cAliGWU)->GWU_OK := IIf(lMark, oBrwGWU:Mark(), "  ")
		(cAliGWU)->( MSUnlock() )

		GFEA32MOD()

		nDC++

		(cAliGWU)->( dbSkip() )

	EndDo

	GW1->(dbSetOrder(1))
	If GfeVerCmpo({"GWD_QTDVOL"})
		(cAliGWU)->( dbSetOrder(3) )
		(cAliGWU)->( dbSeek(oBrwGWU:Mark()) )
		While !(cAliGWU)->( Eof() ) .And. (cAliGWU)->GWU_OK == oBrwGWU:Mark()
			If GW1->(dbSeek((cAliGWU)->(GWU_FILIAL + GWU_CDTPDC + GWU_EMISDC + GWU_SERDC + GWU_NRDC)))
				nQtdVol += GW1->GW1_QTVOL
			EndIf

			(cAliGWU)->( dbSkip() )
		EndDo
		oViewOco:GetModel():GetModel("GFEA032_GWD"):SetValue("GWD_QTDVOL"  , nQtdVol)
	EndIf

	RestArea(aAreaGWU)

	If nDc > 1
		oBrwGWU:Refresh()
	EndIf

	RestArea(aAreaGW1)
Return Nil

//-------------------------------------------------------------------

Function GFEA32MOD()
	Local oModelGWL
	Local aSaveLn   := FWSaveRows()
	Local aTotLen
	Local oModel   := FWMODELACTIVE()

	If Empty(oViewOco)
		oViewOco := FWViewActive()
	EndIf

	oModelGWL := oViewOco:GetModel():GetModel("GFEA032_GWL")
	aTotLen   := oModelGWL:Length() + 1

	If oBrwGWU:IsMark(oBrwGWU:Mark()) //Marcando

		If oModelGWL:SeekLine({{"GWL_NRDC", (cAliGWU)->GWU_NRDC}, {"GWL_FILDC", (cAliGWU)->GWU_FILIAL}, ;
								{"GWL_EMITDC", (cAliGWU)->GWU_EMISDC}, {"GWL_SERDC", (cAliGWU)->GWU_SERDC}, ;
								{"GWL_TPDC", (cAliGWU)->GWU_CDTPDC}})

			oModelGWL:UndeleteLine()

			oViewOco:SetModified(.T.)

		ElseIf !oModelGWL:IsEmpty()

			If oModelGWL:AddLine() != aTotLen

				Help(,,'HELP',, oModel:GetErrorMessage()[6],1,0)

			Else

				oModelGWL:SetValue("GWL_NRDC"  , (cAliGWU)->GWU_NRDC)
				oModelGWL:SetValue("GWL_FILDC" , (cAliGWU)->GWU_FILIAL)
				oModelGWL:SetValue("GWL_EMITDC", (cAliGWU)->GWU_EMISDC)
				oModelGWL:SetValue("GWL_SERDC" , (cAliGWU)->GWU_SERDC)
				oModelGWL:SetValue("GWL_TPDC"  , (cAliGWU)->GWU_CDTPDC)

				oViewOco:SetModified(.T.)

			EndIf

		ElseIf oModelGWL:IsEmpty()

			oModelGWL:GoLine(1)

			oModelGWL:SetValue("GWL_NRDC"  , (cAliGWU)->GWU_NRDC)
			oModelGWL:SetValue("GWL_FILDC" , (cAliGWU)->GWU_FILIAL)
			oModelGWL:SetValue("GWL_EMITDC", (cAliGWU)->GWU_EMISDC)
			oModelGWL:SetValue("GWL_SERDC" , (cAliGWU)->GWU_SERDC)
			oModelGWL:SetValue("GWL_TPDC"  , (cAliGWU)->GWU_CDTPDC)

			oViewOco:SetModified(.T.)

		EndIf

	Else //Desmarcando

		If oModelGWL:SeekLine({{"GWL_NRDC", (cAliGWU)->GWU_NRDC}, {"GWL_FILDC", (cAliGWU)->GWU_FILIAL}, ;
								{"GWL_EMITDC", (cAliGWU)->GWU_EMISDC}, {"GWL_SERDC", (cAliGWU)->GWU_SERDC}, ;
								{"GWL_TPDC", (cAliGWU)->GWU_CDTPDC}})

			oModelGWL:DeleteLine()

			oViewOco:SetModified(.T.)

		EndIf

	EndIf

	FWRestRows(aSaveLn)

Return

//-------------------------------------------------------------------

Function GFEA032APR()

	Local oDlg
	Local oGet
	Local cSitDoc := .T.
	Local lSimula := PodeSimularOcorrencia(.F.)
	Local cDcOco 	:= .F. 
	
	Private cTexto1,cTexto2,nRadio
	Private cTipoCalc
	cTexto2 := GWD->GWD_DSPROB

	If lSimula
		cTipoCalc := TipoCalc(.F.)
	EndIf

	
	dbSelectArea("GU5")
	GU5->(dbSetOrder(1))
	GU5->(dbSeek(xFilial("GU5") + GWD->GWD_CDTIPO))	
	If GU5->GU5_EVENTO == "1"
	
		dbSelectArea("GWL")
		GWL->(dbSetOrder(1))
		GWL->(dbSeek(xFilial("GWL")+GWD->GWD_NROCO))
		While !Eof() .And. xFilial("GWL") == GWL->GWL_FILIAL .And. GWL->GWL_NROCO == GWD->GWD_NROCO
			cDcOco := .T.
	
			dbSelectArea("GW1")
			GW1->(dbSetOrder(1))
			GW1->(dbSeek(GWL->GWL_FILDC + GWL->GWL_TPDC + GWL->GWL_EMITDC + GWL->GWL_SERDC + GWL->GWL_NRDC))
			If !(GW1->GW1_SIT $ '456') 
				GFEMsgErro("Situação do documento de carga, série: " + GWL->GWL_SERDC +" número: " +GWL->GWL_NRDC+ " não permite ocorrências aprovadas.") 
				cSitDoc := .F.
			Endif
		
			dbSelectArea("GWL")
			GWL->(dbSkip())
		EndDo
	
		If !cDcOco 
			GFEMsgErro("Não foram encontrados documentos de carga vinculados a ocorrência.") 	
			cSitDoc := .F.
		Endif
	Endif
	
	If cSitDoc
		If GWD->GWD_SIT == "1" 
	
			DEFINE MSDIALOG oDlg TITLE STR0014 From 4,0 To 28,60 OF oMainWnd				 //"Aprovar\Reprovar" //"Aprovar\Reprovar"
				@ 20, 006  SAY STR0015 SIZE 25,7 PIXEL OF oDlg //"Motivo :" //"Problema:"
				@ 90, 006  SAY STR0016 SIZE 20,7 PIXEL OF oDlg //"Motivo :" //"Solução:"
				@ 03, 006  SAY STR0017 SIZE 30,7 PIXEL OF oDlg  //"Ocorrência:"
				nRadio := 1
				aItens := {STR0018,STR0019} //'Aprovar'###'Reprovar'
				oRadio := TRadMenu():New(06,140,aItens,,oDlg,,,,,,,,100,42,,,,.T.)
				oRadio:bSetGet := {|u|Iif (PCount()==0,nRadio,nRadio:=u)}
				oTMultiget1 := TMultiget():New(30,06,{|u|if(Pcount()>0,cTexto2:=u,cTexto2)},;
												oDlg,225,60,,,,,,.T.,,,,,,.T.)
				 oTMultiget2 := TMultiget():New(100,06,{|u|if(Pcount()>0,cTexto1:=u,cTexto1)},;
												oDlg,225,60,,,,,,.T.)
	
				@ 02, 036 MSGET GWD->GWD_NROCO When .F. SIZE 40,7 PIXEL OF oDlg
	
				oButtonOK   :=tButton():New(165,5,'OK',oDlg,{|| if(GFEAPROV(),oDlg:End(),oDlg:End())},25,10,,,,.T.)
				oButtonCanc :=tButton():New(165,35,STR0020,oDlg,{||(oDlg:End())},25,10,,,,.T.) //'Cancelar'
			
				If lSimula .And. !Empty(cTipoCalc)
					tButton():New(165,65,"Simular",oDlg,{||GFEA032CA(GWD->GWD_NROCO, cTipoCalc,,,lSimula)},25,10,,,,.T.)
				EndIf
	
			ACTIVATE MSDIALOG oDlg
		Else
			GFEMsgErro(STR0021)  //"Ocorrência já foi aprovada\reprovada"
		EndIf
	Endif 

Return

//-------------------------------------------------------------------

//
// Retorna em ponto de controle corrente da operação
//
Function GFEA32PCAT()

	Local cOp    := ""
	Local lLast  := .F.
	Local aChave := {}
	Local cOcor

	aAreaGWD := GWD->( GetArea() )

	dbSelectArea("GX4")
	GX4->( dbSetOrder(4) )
	GX4->( dbSeek(xFilial("GX4") + GWD->GWD_NRMOV) )
	While !GX4->( Eof() ) .And. GX4->GX4_FILIAL == xFilial("GX4") .And. GX4->GX4_NRMOV == GWD->GWD_NRMOV

		aChave := {GX4->GX4_CDPTCT, GX4->GX4_SEQ}

		If lLast
			dbSelectArea("GX4")
			GX4->( dbSkip() )
			Loop
		EndIf

		If GX4->GX4_SIT == "1"
			cOp := "1"
		ElseIf ( Empty(GX4->GX4_DTSAI) .Or. Empty(GX4->GX4_HRSAI) ) .And. GX4->GX4_SIT == "2"
			cOp := "2"
		ElseIf ( !Empty(GX4->GX4_DTSAI) .And. !Empty(GX4->GX4_HRSAI) ) .And. GX4->GX4_SIT == "2"
			cOp := "3"
		ElseIf ( Empty(GX4->GX4_DTSAI) .Or. Empty(GX4->GX4_HRSAI) ) .And. GX4->GX4_SIT == "3"
			cOp := "4"
		ElseIf ( !Empty(GX4->GX4_DTSAI) .And. !Empty(GX4->GX4_HRSAI) ) .And. GX4->GX4_SIT == "3"
			cOp := "5"
		EndIf

		cOcor := GFEA519BIM(GX4->GX4_NRMOV, GX4->GX4_CDPTCT, GX4->GX4_SEQ)

		If cOp $ "124"
			Exit
		Else
			If cOp == "5" .And. Posicione("GVF",1,xFilial("GVF")+GX4->GX4_CDPTCT,"GVF_IDIMPE") == "1"
				If cOcor == "3"
					lLast  := .T.
				ElseIf cOcor $ "0;1"
					Exit
				EndIf
			EndIf
		EndIf

		dbSelectArea("GX4")
		GX4->( dbSkip() )
	EndDo

	RestArea(aAreaGWD)

Return aChave

//-------------------------------------------------------------------
/*
Verifica se o ponto de controle é o último da movimentação/CONFIGURAÇÃO DE OPERAÇÃO
*/
Function GFEA32PCP(cPtCt, cSeq, cOper, cOpSeq)

	Local aAreaGVJ := GVJ->( GetArea() )
	Local cChave   := xFilial("GVJ") + cOper + cOpSeq
	Local aPts := {}
	Local lRet := .F.

	dbSelectArea("GVJ")
	GVJ->( dbSetOrder(1) )

	//
	// Verifica se é o índice antigo
	//
	If GVJ->(IndexKey()) == "GVJ_FILIAL+GVJ_CDOPER+GVJ_SEQ+GVJ_CDPTCT+GVJ_ORDEM"

		If GVJ->( dbSeek(cChave) )
			While GVJ->( !Eof() ) .And. ;
				  GVJ->GVJ_FILIAL == xFilial("GVJ") .And. ;
				  GVJ->GVJ_CDOPER == cOper .And. ;
				  GVJ->GVJ_SEQ == cOpSeq

				aAdd(aPts, { GVJ->GVJ_CDPTCT, GVJ->GVJ_ORDEM })

				GVJ->( dbSkip() )
			EndDo

			aSort(aPts, , ,{|x, y| x[2] <  y[2]})

			If AllTrim(aPts[Len(aPts)][1]) == AllTrim(cPtCt) .And.  aPts[Len(aPts)][2] == cSeq
				lRet := .T.
			EndIf

		EndIf

	Else
		If GVJ->( dbSeek(cChave + cSeq) )

			GVJ->( dbSkip() )

			If cChave != (GVJ->GVJ_FILIAL + GVJ->GVJ_CDOPER + GVJ->GVJ_SEQ)
				lRet := .T.
			EndIf

		EndIf
	EndIf

	RestArea(aAreaGVJ)

Return lRet

/*-------------------------------------------------------------------
-------------------------------------------------------------------*/
Function GFEAPROV()
	Local lRet  	 := .T.
	Local lPass 	 := .F.
	Local cMsgErro := ""
	Local cGX4Seq	 := ""
	Local cSituacao
	Local aAreaTmp
	Private cNovoNrCalc := ""

	If Empty(cTexto1)
		GFEMsgErro(STR0022)  //"Informe uma solução"
		Return .F.
	EndIf

	If nRadio == 1
		cSituacao := "2" // APROVAR
	Else
		cSituacao := "3" // REPROVAR
	EndIf

	dbSelectArea("GU5")
	GU5->(dbSetOrder(1))
	If GU5->(dbSeek(xFilial("GU5") + GWD->GWD_CDTIPO)) .And. GU5->GU5_EVENTO == "4" .And. nRadio == 1
		cMsgErro := GFE32REGET()
		If !Empty(cMsgErro)
			GFEMsgErro(cMsgErro)
			Return .F.
		EndIf
	EndIf

	//Início da transação.
	//Caso haja geração de cálculo na aprovação da ocorrência (reentrega, devolução ou serviço), a transação deve garantir que a aprovação
	//só será feita em conjunto com o cálculo.
	BeginTran()
	RecLock("GWD",.F.)
	
	If nRadio == 1

		dbSelectArea("GU5")
		dbSetOrder(1)
		If dbSeek(xFilial("GU5") + GWD->GWD_CDTIPO)

			If GU5->GU5_EVENTO == "1"
				If GU5->GU5_TPCALC == "1" //reeentrega
					cTipoCalc := "4"
					lRet := GFEA032CA(GWD->GWD_NROCO, cTipoCalc)

				Elseif GU5->GU5_TPCALC == "2" // devolução
					cTipoCalc := "5"
					lRet := GFEA032CA(GWD->GWD_NROCO, cTipoCalc)

				Elseif GU5->GU5_TPCALC == "3" //serviço
					cTipoCalc := "7"
					lRet := GFEA032CA(GWD->GWD_NROCO, cTipoCalc)

					// Quando o nValorTot ficou zerado, a função GFEA032CA já emitiu um Help de erro, o restante das validações não são necessários
					If !lRet .AND. nValorTot <= 0
						DisarmTransaction()
						Return .F.
					EndIf
				EndIf

			EndIf

			If lRet
				If GU5->GU5_CANCDC == "1"
					dbSelectArea("GWL")
					dbSetOrder(1)
					dbSeek(xFilial("GWL")+GWD->GWD_NROCO)
					While !EOF()

						dbSelectArea("GW1")
						dbSetOrder(1)
						If dbSeek(GWL->GWL_FILDC + GWL->GWL_TPDC + GWL->GWL_EMITDC + GWL->GWL_SERDC + GWL->GWL_NRDC)
							RecLock(("GW1"),.F.)
							GW1->GW1_SIT := "8"
							MsUnLock("GW1")
						EndIf

						dbSelectArea("GWL")
						dbSkip()
					Enddo
				EndIf
			EndIf
		EndIf
	EndIf

	aChave := GFEA32PCAT()

	If lRet
		dbSelectArea("GWL")	// Ocorrencia x Docto Carga
		GWL->(dbSetOrder(1))
		If GWL->(dbSeek(xFilial("GWL")+GWD->GWD_NROCO)) .Or. Posicione("GU5",1,xFilial("GU5") + GWD->GWD_CDTIPO,"GU5_EVENTO") == "3"
			lPass := .T.
				GWD->GWD_DSSOLU:= cTexto1
				GWD->GWD_SIT   := cSituacao
				GWD->GWD_HRBAI := TIME()
				GWD->GWD_DTBAI := DDATABASE
				GWD->GWD_USUBAI:= cUserName
				If GfeVerCmpo({"GU5_INTTMS"}) .And. GU5->GU5_INTTMS  == "2" .And. nRadio == 1
					GWD->GWD_SITTMS := "2"
					GWD->GWD_DTTMS := DDATABASE
				EndIf
		Else
			GFEMsgErro(STR0023)  //"Ocorrência sem documentos de carga"
			DisarmTransaction()
			Return .F.
		EndIf
	Else
		dbSelectArea("GU5")
		dbSetOrder(1)
		If dbSeek(xFilial("GU5") + GWD->GWD_CDTIPO)
			If GU5->GU5_EVENTO <> "3"
				GFEMsgErro("Apenas é permitido criar ocorrência sem documento de carga, quando o evento do tipo da ocorrência for 'Simples Registro'.")
				DisarmTransaction()
				Return .F.
			Else
				lPass := .T.
					GWD->GWD_DSSOLU:= cTexto1
					GWD->GWD_SIT   := cSituacao
					GWD->GWD_HRBAI := TIME()
					GWD->GWD_DTBAI := DDATABASE
					GWD->GWD_USUBAI:= cUserName
			EndIf
		EndIf
	EndIf
	
	//Fim da transação
	MsUnLock("GWD")						
	EndTran()	

	// CONTINUAR
	If cSituacao == "2" .And. !Empty(aChave)

		If aChave[1] == GWD->GWD_CDPTCT

			dbSelectArea("GX4")
			GX4->( dbSetOrder(1) )
			If GX4->( dbSeek(xFilial("GX4") + GWD->GWD_NRMOV + GWD->GWD_CDPTCT + aChave[2]) )

				If !Empty(GX4->GX4_DTSAI) .And. !Empty(GX4->GX4_HRSAI) .And. GX4->GX4_SIT == "3" //.And. ;
					//Posicione("GVF",1,xFilial("GVF")+GX4->GX4_CDPTCT,"GVF_IDIMPE") == "1"

					aAreaTmp := GX4->(GetArea())
					dbSelectArea("GX4")
					GX4->( dbSetOrder(4) )
					If GX4->( dbSeek(xFilial("GX4") + GWD->GWD_NRMOV ) )
						While GX4->( !Eof() ) .And. xFilial("GX4") == GX4->GX4_FILIAL .And. GX4->GX4_NRMOV == GWD->GWD_NRMOV
							cGX4Seq := GX4->GX4_SEQ

							GX4->( dbSkip() )
						EndDo
					EndIf
					RestArea(aAreaTmp)

					// Verifica se GX4_SEQ é o ultimo.. Se sim.... (GX3) deve ser concluído
					If cGX4Seq == GX4->GX4_SEQ
						dbSelectArea("GX3")
						GX3->( dbSetOrder(1) )
						If GX3->( dbSeek(xFilial("GX3") + GWD->GWD_NRMOV ) )
							// GX3_SIT >>>> 1=Aberto;2=Movimentado;3=Em Fila;4=Enderecado;5=Cancelado;6=Concluido
							RecLock("GX3", .F.)
								GX3->GX3_SIT := "6"
							MsUnlock("GX3")
						EndIf
					EndIf

					// GX4_SIT   -> 1=Nao avaliado; 2=Aprovado; 3=Reprovado
					// Continuar -> GX4_SIT do ponto de controle da movimentação como aprovado
					RecLock("GX4", .F.)
						GX4->GX4_SIT := "2"
						GX4->GX4_REPUSU := cUserName
					MsUnlock("GX4")
				EndIf

			EndIf

		EndIf

	EndIf

	// Reprova OCORRENCIA
	If cSituacao == "3" .And. !Empty(aChave)

		dbSelectArea("GX4")
		GX4->( dbSetOrder(1) )
		If GX4->( dbSeek(xFilial("GX4") + GWD->GWD_NRMOV + GWD->GWD_CDPTCT ) )

			dbSelectArea("GX3")
			GX3->( dbSetOrder(1) )
			If GX3->( dbSeek(xFilial("GX3") + GWD->GWD_NRMOV ) )

				dbSelectArea("GVJ")	// GVJ Config Operacao Pto Controle
				GVJ->( dbSetOrder(2) ) // GVJ_FILIAL+GVJ_ORDEM+GVJ_CDPTCT+GVJ_CDOPER+GVJ_SEQ
				If GVJ->( dbSeek(xFilial("GVJ") + GX4->GX4_SEQ + GX4->GX4_CDPTCT + GX3->GX3_CDOPER + GX3->GX3_SEQ ) )

					// GVJ_REPOCO -- 1=Cancelar Movimentacao;
					If GVJ->GVJ_REPOCO == "1"
						// Cancelar  -> GX3_SIT da movimentação corrente deve utilizar o status "Cancelado"
						RecLock("GX3", .F.)
							GX3->GX3_SIT := "5"
						MsUnlock("GX3")
						RecLock("GX4", .F.)
							GX4->GX4_REPUSU := cUserName
						MsUnlock("GX4")
					EndIf

					// GVJ_REPOCO -- 2=Retornar ao Ponto Anterior
					If GVJ->GVJ_REPOCO == "2"
						// .... copiado da FUNCTION GFEA519BRP()
						// ########### INICIO ###########
						dbSelectArea("GX4")
						GX4->( dbSetOrder(4) )
						If GX4->( dbSeek(xFilial("GX4") + GX4->GX4_NRMOV + GX4->GX4_SEQ ) )

							If Val(GX4->GX4_SEQ) == 1
								Help( ,, 'HELP',, "Somente a partir do segundo Ponto de Controle pode-se retornar ao Ponto de Controle anterior.", 1, 0)
								Return lRet
							EndIf
							RecLock("GX4",.F.)
							GX4->GX4_SIT	:= "1"
							GX4->GX4_DTENTR	:= CToD("  /  /    ")
							GX4->GX4_HRENTR	:= ""
							GX4->GX4_REPUSU := cUserName
							dbSelectArea("GVK")
							GVK->( dbSetOrder(2) )
							If GVK->( dbSeek(xFilial("GVK") + GX4->GX4_NRMOV+ GX4->GX4_CDPTCT + GX4->GX4_SEQ) )

								GFEA519RGK()// Remove da fila do endereçamento

							ElseIf !Empty(GX4->GX4_DTCHEN) .And. Empty(GX4->GX4_DTLIEN)
								GFEA519BPF(GX4->GX4_CDENDE)// Desfaz endereçamento
							EndIf
							A523CanEnd() // Desfaz endereçamento
							MSUnlock("GX4")
							dbSelectArea("GX4")
							GX4->( dbSetOrder(4) )
							If GX4->( dbSeek(xFilial("GX4") + GX4->GX4_NRMOV + StrZero(Val(GX4->GX4_SEQ)-1, 3)) )
								RecLock("GX4", .F.)
									GX4->GX4_DTSAI := CToD("  /  /    ")
									GX4->GX4_HRSAI := ""
									GX4->GX4_SIT   := "1"
								MSUnlock("GX4")
							EndIf
							RecLock("GX3", .F.)
								GX3->GX3_SIT := "2"
							MsUnlock("GX3")
						EndIf
						// ########### FIM ###########

					EndIf

				EndIf

			EndIf

		EndIf

	EndIf

	If ExistBlock("GFEA0321")
		ExecBlock("GFEA0321",.F.,.F.)
	EndIf

Return lRet

/*-------------------------------------------------------------------
-------------------------------------------------------------------*/
function GFEADCOK(oView)

	Local oDlg
	Local oModelGWD := FWMODELACTIVE()
	local nOpc      := (oModelGWD:GetOperation())
	Local oGet
	Local oModelGWL := oView:GetModel( "GFEA032_GWL" )
	Local cNrDoc     := oModelGWL:GetValue( 'GWL_NRDC' )
	Private nOrigemDC

	If nOpc == 3 .or. nOpc == 4
		 If !empty(cNrDoc)
			DEFINE MSDIALOG oDlg TITLE STR0024 From 4,0 To 13,45 OF oMainWnd				 //"Aprovar\Reprovar" //"Doc. Relacionados"
					@ 03, 006  SAY STR0025 SIZE 150,7 PIXEL OF oDlg  //"Origem dos Documentos de Cargas relacionados:"
					nOrigemDC := 1
					aItens := {STR0026,STR0027} //'Cálculo de Frete'###'Romaneio de Carga'
					oRadio := TRadMenu():New(20,80,aItens,,oDlg,,,,,,,,60,32,,,,.T.)
					oRadio:bSetGet := {|u|Iif (PCount()==0,nOrigemDC,nOrigemDC:=u)}

					oButtonOK   :=tButton():New(050,5,'OK',oDlg,{|| if(GFEA032DCT(oView),oDlg:End(),NIL)},25,10,,,,.T.)
					oButtonCanc :=tButton():New(050,35,STR0020,oDlg,{||(oDlg:End())},25,10,,,,.T.) //'Cancelar'

			 ACTIVATE MSDIALOG oDlg
		Else
			Alert(STR0028) //"Selecione um Documento de Carga"
		EndIf
	EndIf

Return .T.

/*-------------------------------------------------------------------
-------------------------------------------------------------------*/
Function GFEA032DCT(oView)

	Local oModelGWD := FWModelActive()
	Local oModelGWL := oModelGWD:GetModel( "GFEA032_GWL" )
	Local cNrDc     := ""
	Local cSerDc    := ""
	Local cTpDc     := ""
	Local cEmitDc   := ""
	Local lExist    := .F. // verifica se existe apenas um registro para o romaneio ou calculo
	Local lIgual    := .F. // Verifica se os elementos do array são iguais dos registros do grid
	Local nIgualTd  := 0
	Local cNrCalc	:= ""
	Local cNrRom	:= ""
	Local nCont		:= 0
	Local nContA    := 0
	Local aArray    := {}
	Local nLineaUX  := 0

	Local aAreaGWH  := GWH->(GetArea())
	Local aAreaGWF  := GWF->(GetArea())
	Local aAreaGW1  := GW1->(GetArea())

	nLineaUX := oModelGWL:nLine
	For nCont := 1 to oModelGWL:GetQtdLine()
		oModelGWL:GoLine( nCont )
		If !oModelGWL:IsDeleted()
			cNrDc     := FwFldGet( 'GWL_NRDC'  )
			cSerDc    := FwFldGet( 'GWL_SERDC' )
			cTpDc     := FwFldGet( 'GWL_TPDC'  )
			cEmitDc   := FwFldGet( 'GWL_EMITDC')
			Exit
		 EndIf
	Next
	oModelGWL:GoLine( nLineaUX )

	If nOrigemDC == 1
		dbSelectArea("GWH")
		dbSetOrder(2)
		If dbSeek(xFilial("GWH")+cTpDc+cEmitDc+cSerDc+cNrDc)
			While !Eof() .And. xFilial("GWH")+cTpDc+cEmitDc+cSerDc+cNrDc == GWH->GWH_FILIAL+GWH->GWH_CDTPDC+GWH->GWH_EMISDC+GWH->GWH_SERDC+GWH->GWH_NRDC

				dbSelectArea("GWF")
				dbSetOrder(1)
				if dbSeek(xFilial("GWF")+GWH->GWH_NRCALC)
					While !Eof() .And. xFilial("GWF")+GWH->GWH_NRCALC == GWF->GWF_FILIAL+GWF->GWF_NRCALC .And. Empty(cNrCalc)
						If GWF->GWF_TPCALC == '1'
							cNrCalc := GWH->GWH_NRCALC
						EndIf
						dbSkip()
					EndDo
				EndIf
				dbSelectArea("GWH")
				dbSkip()

			EndDo
		EndIf
		If !Empty(cNrCalc)
			dbSelectArea("GWH")
			dbSetOrder(1)
			dbSeek(xFilial("GWH")+cNrCalc)
			while !Eof() .and. GWH->GWH_NRCALC == cNrCalc

				If GWH->GWH_EMISDC+ GWH->GWH_CDTPDC + GWH->GWH_SERDC +GWH->GWH_NRDC != cEmitDc+cTpDc+cSerDc+cNrDc

					aAdd(aArray,{GWH->GWH_NRDC,GWH->GWH_FILIAL,GWH->GWH_EMISDC,GWH->GWH_SERDC,GWH->GWH_CDTPDC})

					lExist := .T.

					 EndIf
				dbSelectArea("GWH")
				 dbSkip()
			EndDo
			If !lExist
				GFEMsgErro(STR0045 +Alltrim(cNrCalc)+STR0046) //"O cálculo "###" possui apenas este Documento de carga."
				Return .F.
			EndIf
		Else
			GFEMsgErro(STR0047)	 //"Este Documento de Carga não possui cálculo do tipo 'Normal'."
			Return .F.
		EndIf
	Elseif nOrigemDC == 2
		DbSelectArea("GW1")
		DbSetOrder(1)
		If DbSeek(xFilial("GW1")+cTpDc+cEmitDc+cSerDc+cNRDC)
			cNrRom := GW1->GW1_NRROM
		EndIf
		if !Empty(cNrRom)
			 dbSelectArea("GW1")
			 dbSetOrder(9)
			 dbSeek(xFilial("GW1")+cNrRom)
			 While !Eof() .and. GW1->GW1_NRROM == cNrRom
					If GW1->GW1_EMISDC+ GW1->GW1_CDTPDC + GW1->GW1_SERDC +GW1->GW1_NRDC + GW1->GW1_FILIAL != ;
				FwFldGet( 'GWL_EMITDC') + FwFldGet( 'GWL_TPDC') + FwFldGet( 'GWL_NRDC') + FwFldGet( 'GWL_FILDC')

						aAdd(aArray,{GW1->GW1_NRDC,GW1->GW1_FILIAL,GW1->GW1_EMISDC,GW1->GW1_SERDC,GW1->GW1_CDTPDC})
						lExist := .T.
				 EndIf

				dbSelectArea("GW1")
				dbSkip()
			EndDo
			If !lExist
					GFEMsgErro(STR0048 +Alltrim(cNrRom)+STR0046) //"O romaneio "###" possui apenas este Documento de carga."
					Return .F.
			EndIf
		 Else
			GFEMsgErro(STR0049) //"Este Documento de Carga não possui romaneio."
			Return .F.
		 EndIf
	EndIf

	RestArea( aAreaGW1 )
	RestArea( aAreaGWF )
	RestArea( aAreaGWH )

	If Len(aArray) != 0
		For nContA := 1 to Len(aArray)
			lIgual := .F.
			nLineaUX := oModelGWL:nLine
			For nCont := 1 to oModelGWL:GetQtdLine()
				If !oModelGWL:IsDeleted()
					oModelGWL:GoLine( nCont )
					If aArray[nContA][1]+aArray[nContA][2]+aArray[nContA][3]+aArray[nContA][4]+aArray[nContA][5] == FwFldGet( 'GWL_NRDC' ) + FwFldGet( 'GWL_FILDC' ) + FwFldGet( 'GWL_EMITDC' ) + FwFldGet( 'GWL_SERDC' ) + FwFldGet( 'GWL_TPDC' )
						lIgual := .T.
						nIgualTd := nIgualTd + 1
					  EndIf
				  EndIf
			Next nCont
			oModelGWL:GoLine( nLineaUX )
			If !lIgual
				oModelGWL:AddLine()
				oModelGWL:SetValue("GWL_EMITDC",PadR(aArray[nContA][3], TamSx3("GWL_EMITDC")[1]))
				oModelGWL:LoadValue("GWL_EMITDC")
				oModelGWL:SetValue("GWL_TPDC"  ,PadR(aArray[nContA][5],5))
				oModelGWL:LoadValue("GWL_TPDC")
				oModelGWL:SetValue("GWL_SERDC" ,PadR(aArray[nContA][4],5))
				oModelGWL:LoadValue("GWL_SERDC")
				 oModelGWL:SetValue("GWL_NRDC"  ,PadR(aArray[nContA][1],16))
				oModelGWL:LoadValue("GWL_NRDC")
				oModelGWL:SetValue("GWL_FILDC" ,PadR(aArray[nContA][2],2))
				oModelGWL:LoadValue("GWL_FILDC")
			EndIf
		 Next nContA
		 If nIgualTd == Len(aArray)
			GFEMsgErro(STR0050) //"Todos os Documentos de Cargas relacionados por este critérios já foram relacionados."
			Return .F.
		 EndIf
	EndIf

	dbSelectArea("GWL")
	dbGotop()

	oModelGWL:SetLine(1)

Return .T.

/*-------------------------------------------------------------------
-------------------------------------------------------------------*/
Function GFEA032VAL(oModel)

	Local oModelGWD  :=  oModel:GetModel   ("GFEA032_GWD")
	Local oModelGWL  :=  oModel:GetModel   ("GFEA032_GWL")
	local nOpc       := (oModel:GetOperation())
	local cNrOcor    :=  oModelGWD:GetValue( 'GWD_NROCO'  )
	local cCdTipo    :=  oModelGWD:GetValue( 'GWD_CDTIPO' )
	local cCdMot     :=  oModelGWD:GetValue( 'GWD_CDMOT'  )
	local cNumDoc    :=  oModelGWL:GetValue( 'GWL_NRDC'   )
	local nqtdeServ  :=  oModelGWD:GetValue( 'GWD_QTPERN' )
	Local lTrecho    := .F.
	Local cDocTrp    := ""
	Local cDocBase   := ""
	Local cChaveGWE  := FwFldGet('GWL_FILDC',1) + FwFldGet('GWL_TPDC',1) + FwFldGet('GWL_EMITDC',1) + FwFldGet('GWL_SERDC',1) + FwFldGet('GWL_NRDC',1)
	Local aDocSemRel := {}
	Local cErroMsg   := ""
	Local nLine      := 0
	Local lExistRec
	Local lExistVal
	Local lRecorr    := .F.
	Local cQuery     := ''
	Local cAliasQry  := ''

	dbSelectArea("GU5")
	GU5->( dbSetOrder(1) )

	lExistRec := GfeVerCmpo({"GU5_RECOR"})
	lExistVal := GfeVerCmpo({"GU5_RECVAL"})

	//Verifica o romaneio
	For nLine := 1 To oModelGWL:GetQtdLine()
		oModelGWL:GoLine(nLine)
		If !oModelGWL:IsDeleted()
			dbSelectArea("GW1")
			dbSetOrder(1)
			If dbSeek(FwFldGet('GWL_FILDC',nLine)+FwFldGet('GWL_TPDC',nLine)+ FwFldGet('GWL_EMITDC',nLine) + FwFldGet('GWL_SERDC',nLine) + FwFldGet('GWL_NRDC',nLine))
				dbSelectArea("GWN")
				dbSetOrder(1)
				If dbSeek(xFilial("GWN")+GW1->GW1_NRROM)
					dbSelectArea("GU5")
					dbSetOrder(1)
					If dbSeek(xFilial("GU5")+FwFldGet("GWD_CDTIPO"))
						If (GWN->GWN_SIT == "1" .Or. GWN->GWN_SIT == "2") .And. GU5->GU5_EVENTO != "3"
							Help(,,'HELP',,"O Documento de carga " + Alltrim(GW1->GW1_NRDC) + " deve possuir data de saída para que a ocorrência seja registrada",1,0)
							Return .F.
						EndIf
						If GU5->GU5_EVENTO == "1" .And. GWN->GWN_CALC != "1"
							Help(,,'HELP',,"Para gerar Cálculo Adicional o documento de carga " + Alltrim(GW1->GW1_NRDC) + " deve estar Calculado",1,0)
							Return .F.
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	Next nLine


	If nOpc == 5
		If !Empty(oModelGWD:GetValue('GWD_NRMOV')) .And. !Empty(oModelGWD:GetValue('GWD_CDPTCT'))
			//verifica se o parâmetro "Permite Ocorrência" do ponto de controle informado esteja marcado
			dbSelectArea('GX4')
			dbSetOrder(1)
			If dbSeek(xFilial('GX4')+oModelGWD:GetValue('GWD_NRMOV')+oModelGWD:GetValue('GWD_CDPTCT'))

				dbSelectArea('GX3')
				dbSetOrder(1)
				If DbSeek(xFilial('GX3')+GX4->GX4_NRMOV)
					GFEMsgErro(STR0051) //"Não é permitido eliminar uma ocorrência que esteja relacionada a uma Movimentação"
				EndIf
			EndIf
		EndIf
	EndIf

	If nOpc == 3 .or. nOpc == 4

		//Validação de recorrência não avaliada de pátios e portarias
		If !Empty(cDocBase := GFEA032PTO(oModelGWD:GetValue('GWD_NROCO'),oModelGWD:GetValue('GWD_NRMOV'),oModelGWD:GetValue('GWD_CDPTCT')))
			GFEMsgErro("Existe uma outra ocorrência para este ponto de controle que está pendente." + CRLF + "Ocorrência :" + AllTrim(cDocBase))
			Return .F.
		EndIf

		//Validação da ocorrência retroativa
		If !GFEA32VCO(oModelGWL,.T.)
			Return .F.
		EndIf
    	//Valida o Transportador
		If oModelGWL:Length() > 1 .Or. !oModelGWL:IsEmpty() // Se é (SIMPLES REGISTRO) --> GU5_EVENTO = 5  e  não existe GWL .... não validar
			dbSelectArea("GWU")
			GWU->( dbSetOrder(1) )
			If GWU->(dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC))
				While !GWU->( Eof() ) .And. GWU->GWU_FILIAL == GW1->GW1_FILIAL .And. GWU->GWU_CDTPDC == GW1->GW1_CDTPDC .And. GWU->GWU_EMISDC == GW1->GW1_EMISDC .And. ;
					GWU->GWU_SERDC == GW1->GW1_SERDC .And. GWU->GWU_NRDC == GW1->GW1_NRDC

					If GWU->GWU_CDTRP == (oModelGWD:GetValue('GWD_CDTRP'))
						lTrecho := .T.
					EndIf
					dbSelectArea("GWU")
					GWU->( dbSkip() )
				EndDo

				If !lTrecho
					GFEMsgErro("Transportador do arquivo difere do transportador do trecho do Documento de Carga.")
					Return .F.
				EndIf
			EndIf
		EndIf
		/* ----- Pátios e Portarias ------ */

		If !Empty(oModelGWD:GetValue('GWD_NRMOV')) .And. !Empty(oModelGWD:GetValue('GWD_CDPTCT'))

			//verifica se o parâmetro "Permite Ocorrência" do ponto de controle informado esteja marcado
			dbSelectArea('GX4')
			dbSetOrder(1)
			If dbSeek(xFilial('GX4')+oModelGWD:GetValue('GWD_NRMOV')+oModelGWD:GetValue('GWD_CDPTCT'))

				dbSelectArea('GVF')
				dbSetOrder(1)
				If DbSeek(xFilial('GVF')+GX4->GX4_CDPTCT)
					If GVF->GVF_IDOCOR != '1'
						GFEMsgErro(STR0052)	 //"Ponto de Controle não permite vincular ocorrência"
					EndIf
				EndIf
			EndIf
		ElseIf (Empty(oModelGWD:GetValue('GWD_NRMOV')) .Or. Empty(oModelGWD:GetValue('GWD_CDPTCT'))) .And. !(Empty(oModelGWD:GetValue('GWD_NRMOV')) .And. Empty(oModelGWD:GetValue('GWD_CDPTCT')))
			GFEMsgErro(STR0053)	 //"É necessário informar o Número da Movimentação e o Código do Ponto de Controle'"
		EndIf

		dbSelectArea("GWL")
		GWL->( dbSetOrder(3) )
		dbSelectArea("GW1")
		GW1->(dbSetOrder(1))
		dbSelectArea("GWD")
		GWD->( dbSetOrder(1) )
		For nLine := 1 To oModelGWL:GetQtdLine()
			oModelGWL:GoLine(nLine)
			If !oModelGWL:IsDeleted() .And. !Empty(FwFldGet('GWL_FILDC',nLine)+FwFldGet('GWL_TPDC',nLine)+ FwFldGet('GWL_EMITDC',nLine) + FwFldGet('GWL_SERDC',nLine) + FwFldGet('GWL_NRDC',nLine))

				If GW1->(dbSeek(FwFldGet('GWL_FILDC',nLine)+FwFldGet('GWL_TPDC',nLine)+ FwFldGet('GWL_EMITDC',nLine) + FwFldGet('GWL_SERDC',nLine) + FwFldGet('GWL_NRDC',nLine)  ))
					If Empty(GW1->GW1_NRROM)
						GFEMsgErro(STR0029+". "+STR0030) //"Documento Inválido" "Documento não possui romaneio"
						Return .F.
					EndIf
					If lExistRec .And. GU5->( dbSeek(xFilial("GU5") + FwFldGet("GWD_CDTIPO")) ) .And. GU5->GU5_RECOR == "2"
						GWL->( dbSeek(GW1->GW1_FILIAL + GW1->GW1_EMISDC + GW1->GW1_CDTPDC+ GW1->GW1_SERDC  + GW1->GW1_NRDC) )
						While !GWL->( Eof() ) .And. GWL->GWL_FILDC == GW1->GW1_FILIAL .AND. GWL->GWL_EMITDC == GW1->GW1_EMISDC;
														.AND. GWL->GWL_TPDC == GW1->GW1_CDTPDC .AND. GWL->GWL_SERDC == GW1->GW1_SERDC;
														.AND. GWL->GWL_NRDC == GW1->GW1_NRDC

							If GWL->GWL_FILIAL == FwFldGet("GWD_FILIAL") .And. GWL->GWL_NROCO == FwFldGet("GWD_NROCO")
								GWL->( dbSkip() )
								Loop
							EndIf

							If GWD->( dbSeek(GWL->GWL_FILIAL + GWL->GWL_NROCO) )
								 If GWD->GWD_SIT <> "3" .And. FwFldGet("GWD_CDTIPO") == GWD->GWD_CDTIPO
									lRecorr := .F.
									If !lExistVal
										lRecorr := .T.
									Else//GU5_RECVAL = 1=Tipo;2=Tipo e data/hora;3=Tipo e transportador;4=Tipo,transportador e data/hora;5=Tipo,motivo e resumo
										If Empty(GU5->GU5_RECVAL) .Or. GU5->GU5_RECVAL == "1"
											lRecorr := .T.
										ElseIf GU5->GU5_RECVAL == "2";
												.And. FwFldGet("GWD_DTOCOR") == GWD->GWD_DTOCOR .And. FwFldGet("GWD_HROCOR") == GWD->GWD_HROCOR
											lRecorr := .T.
										ElseIf GU5->GU5_RECVAL == "3";
												.And. FwFldGet("GWD_CDTRP") == GWD->GWD_CDTRP
											lRecorr := .T.
										ElseIf GU5->GU5_RECVAL == "4" .And. FwFldGet("GWD_CDTRP") == GWD->GWD_CDTRP;
												.And. FwFldGet("GWD_DTOCOR") == GWD->GWD_DTOCOR .And. FwFldGet("GWD_HROCOR") == GWD->GWD_HROCOR
											lRecorr := .T.
										ElseIf GU5->GU5_RECVAL == "5" .And. FwFldGet("GWD_CDTRP") == GWD->GWD_CDTRP;
												.And. FwFldGet("GWD_CDMOT") == GWD->GWD_CDMOT .And. FwFldGet("GWD_DSOCOR") == GWD->GWD_DSOCOR
											lRecorr := .T.
										EndIf
									EndIf
									If lRecorr
										GFEMsgErro("Conforme a validação do tipo de ocorrência, não é possível inserir uma recorrência." + CRLF + "Documento " + AllTrim(GW1->GW1_NRDC) + " possui outra ocorrência (" + AllTrim(GWL->GWL_NROCO) + ")")
										Return .F.
									EndIf
								EndIf
							Endif

							dbSelectArea("GWL")
							GWL->( dbSkip() )
						EndDo
					EndIf
				Endif
			EndIf
		Next nLine

		dbSelectArea("GU5")
		dbSetOrder(1)
		If dbSeek(xFilial("GU5") + cCdTipo)
			If GU5->GU5_TPCALC == "3" //Serviço

				// Quando o tipo da ocorrência gera cálculo adicional, possui outro
				// prestador de serviço e deverá ser utilizada a tabela de frete do
				// Prestador o campo Prestador de Serviço na ocorrência não poderá estar em branco
				If GU5->GU5_EVENTO == "1" .and.;
					GfeVerCmpo({"GU5_PRESTS"}) .And. GU5->GU5_PRESTS == "1" .and.;
					GfeVerCmpo({"GU5_TABFRE"}) .And. GU5->GU5_TABFRE == "2" .and.;
					GfeVerCmpo({"GWD_PRESTS"}) .And. Empty(FwFldGet("GWD_PRESTS"))

					GFEMsgErro("Para este tipo de ocorrência gerar um cálculo de serviço é necessário que seja informado o Prestador de Serviço")
					Return .F.

				EndIf

				If nqtdeServ == 0
					If SuperGetMV("MV_SERVTO",.F.,"2") == '2' //Serviço por tipo de ocorrência 1 = Sim, 2 = Não
						GFEMsgErro(STR0032) //"Informe Qtde de Serviço"
						Return .F.
					Else
						//Se gera serviço por tipo de ocorrência, deve verificar se algum
						//dos componentes gera cálculo por quantidade de serviço
						cQuery := "SELECT 1 "
						cQuery +=  " FROM "+RetSqlName('GV2')+" GV2"
						cQuery += " WHERE GV2_FILIAL = '"+xFilial('GV2')+"'"
						cQuery +=   " AND GV2_CDCOMP IN ('"+GU5->GU5_SERV1+"','"+GU5->GU5_SERV2+"','"+GU5->GU5_SERV3+"')"
						cQuery +=   " AND GV2_ATRCAL = '11'" //Quantidade de serviço
						cQuery +=   " AND D_E_L_E_T_ = ' '"
						cQuery := ChangeQuery(cQuery)
						cAliasQry := GetNextAlias()
						DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)

						If (cAliasQry)->(!Eof())
							GFEMsgErro(STR0032) //"Informe Qtde de Serviço"
							(cAliasQry)->(DbCloseArea())
							Return .F.
						EndIf
						(cAliasQry)->(DbCloseArea())
					EndIf
				EndIf
			Else
				If nqtdeServ <> 0
					GFEMsgErro(STR0033) //"Não é necessário informar Qtde de Serviço"
					Return .F.
				EndIf
			EndIf

		EndIf

		dbSelectArea("GU5")
		dbSetOrder(1)
		If dbSeek(xFilial("GU5") + cCdTipo)

			If GU5->GU5_SIT == "2"
				GFEMsgErro(STR0034)  //"Informe um tipo de ocorrência ativo"
				Return .F.
			EndIf
		EndIf

		dbSelectArea("GU4")
		dbSetOrder(1)
		If !dbSeek(xFilial("GU4")+cCdMot+cCdTipo)
			GFEMsgErro(STR0035)  //"Motivo não está relacionado ao tipo"
			Return .F.
		Else
			dbSelectArea("GU6")
			dbSetOrder(1)
			if dbSeek(xFilial("GU6")+cCdMot)
				if GU6->GU6_SIT == "2"
					GFEMsgErro(STR0036)  //"Informe um motivo de ocorrência ativo"
					Return .F.
				EndIf
			EndIf
		EndIf

		If nOpc != MODEL_OPERATION_DELETE .And. oModelGWL:Length() > 0 .And. SuperGetMv("MV_TMS2GFE",.F.,.F.) .And. GfeVerCmpo({"GU5_INTTMS"}) ;
			.And. !Empty(FwFldGet("GWD_CDTIPO")) .And. Posicione("GU5",1,xFilial("GU5") + FwFldGet("GWD_CDTIPO"), "GU5_INTTMS") == "2"
			dbSelectArea("GWE")
			GWE->(dbSetOrder(1))
			If GWE->(dbSeek(cChaveGWE))
				cDocTrp := GWE->(GWE_FILIAL+GWE_FILDT+GWE_NRDT+GWE_SERDT)
				cDocBase :=  "O Documento de Carga " + FwFldGet('GWL_SERDC',1) + "/" + FwFldGet('GWL_NRDC',1) + " está vinculado ao Documento de Transporte " + GWE->GWE_SERDT + "/" + GWE->GWE_NRDT +" que possui também os seguintes  documentos de carga "
				GWE->(dbSetOrder(2))
				GWE->(dbSeek(cDocTrp))
				While !GWE->(	Eof()) .And. GWE->(GWE_FILIAL+GWE_FILDT+GWE_NRDT+GWE_SERDT) == cDocTrp
					If !oModelGWL:SeekLine({{"GWL_NRDC", GWE->GWE_NRDC}, {"GWL_FILDC", GWE->GWE_FILIAL}, {"GWL_EMITDC", GWE->GWE_EMISDC},;
							  {"GWL_SERDC", GWE->GWE_SERDC}, {"GWL_TPDC", GWE->GWE_CDTPDC}}) .Or. oModelGWL:IsDeleted() // Tem na gwe mas não na gwl
						//Documentos de carga que estão em um doc transporte relacionado mas não estão na ocorrência
						If cChaveGWE != GWE->(GWE_FILIAL + GWE_CDTPDC  + GWE_EMISDC + GWE_SERDC + GWE_NRDC) ;
							.And. aScan(aDocSemRel,{|x| x == GWE->(GWE_FILIAL + GWE_CDTPDC  + GWE_EMISDC + GWE_SERDC + GWE_NRDC)}) == 0
							If Len(aDocSemRel) > 0
								cDocBase += ", "
							EndIf
							aAdd (aDocSemRel, GWE->(GWE_FILIAL + GWE_CDTPDC  + GWE_EMISDC + GWE_SERDC + GWE_NRDC))
							cDocBase += AllTrim(GWE->GWE_SERDC) + "/" + AllTrim(GWE->GWE_NRDC)
						EndIf
					EndIf
					GWE->(dbSkip())
				EndDo
				cDocBase += " confirma o registro desta Ocorrência?"
				If Len(aDocSemRel) > 0
					If !IsBlind() .And. !MsgYesNo(cDocBase)
						oModel:SetErrorMessage(,,,,,"Abortado pelo usuário.")
						Return .F.
					EndIf
				EndIf
			EndIf
		EndIf
			
		dbSelectArea("GU6")
		dbSetOrder(1)
		If dbSeek(xFilial("GU6")+cCdMot)
			If GU6->GU6_APRAUT == "1"
				dbSelectArea("GU5")
				dbSetOrder(1)
				If dbSeek(xFilial("GU5") + cCdTipo)					
					If empty(cNumDoc)
						dbSelectArea("GWL")
						dbSetOrder(1)
						If !dbSeek(xFilial("GWL")+cNrOcor)
							If GU5->GU5_EVENTO <> "3"
								GFEMsgErro(STR0023)  //"Ocorrência sem documentos de carga"
								Return .F.
							EndIf
						EndIf
					EndIf
										
					If GU5->GU5_EVENTO == "4" // Registrar Entrega por evento
						cErroMsg := GFE32REGET(oModel) // Retorna um array com os erros do registro da entrega
						If !Empty(cErroMsg)
							oModel:SetErrorMessage(,,,,,cErroMsg)
							Return .F.
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
	
	// Integração TMS
	dbSelectArea("GU5")
	GU5->(dbSetOrder(1))
	If nOpc != MODEL_OPERATION_DELETE .And. GU5->(dbSeek(xFilial("GU5") + cCdTipo)) .And. GfeVerCmpo({"GU5_INTTMS"})
		If !(SuperGetMv("MV_TMS2GFE",.F.,.F.)) .Or. GU5->GU5_INTTMS != "2"
			If nopc == 3
				oModel:LoadValue("GFEA032_GWD","GWD_SITTMS","0")
			ElseIf nopc == 4
				RecLock("GWD",.F.)
					GWD->GWD_SITTMS   := "0"
				MsUnLock("GWD")
			EndIf
		Else
			If nopc == 3
				oModel:LoadValue("GFEA032_GWD","GWD_SITTMS","2")
				oModel:LoadValue("GFEA032_GWD","GWD_DTTMS",DDATABASE)
			ElseIf nopc == 4
				RecLock("GWD",.F.)
					GWD->GWD_SITTMS   := "2"
					GWD->GWD_DTTMS	:= DDATABASE
				MsUnLock("GWD")
			EndIf
		EndIf
	EndIf
Return .T.



/*-------------------------------------------------------------------
-------------------------------------------------------------------*/
Function GFEA032ALT()

	Local lRet := .T.

	If GWD->GWD_SIT <> "1"
		GFEMsgErro(STR0038)  //"Não é posivel alterar ocorrencia"
		Return .F.
	Else
		FWExecView("",'GFEA032',4,,{||.T.})
	EndIf

Return .T.

/*-------------------------------------------------------------------
-------------------------------------------------------------------*/
Function GFEA032VB(oModel) //validação do BROWSE

	Local oModelGWD  :=  oModel:GetModel   ("GFEA032_GWD")
	Local oModelGWL  :=  oModelGWD:GetModel("GFEA032_GWL")
	Local nQtdFil    :=  0
	Local cFilialGW1 := ""
	Local cTpValid
	Local lRet := .T.

	If !oModelGWL:IsDeleted()
		dbSelectArea("GW1")
		GW1->( dbSetOrder(1) )
		If !GW1->( dbSeek(FwFldGet('GWL_FILDC')+FwFldGet('GWL_TPDC')+ FwFldGet('GWL_EMITDC') + FwFldGet('GWL_SERDC') + FwFldGet('GWL_NRDC')  ) )
			GFEMsgErro(STR0039+". "+STR0040)  //"Documento Inexistente"###"Documento relacionado a outra ocorrencia"
			lRet := .F.
		EndIf

	EndIf
  If lRet
		//Validação da ocorrência retroativa
		lRet	:= GFEA32VCO(oModelGWL,.F.)
	EndIf
	If lRet .And. Empty(FwFldGet('GWL_FILDC')) 

		dbSelectArea("GW1")
		dbSetOrder(10)
		dbSeek(FwFldGet('GWL_TPDC') + FwFldGet('GWL_EMITDC') + FwFldGet('GWL_SERDC') + FwFldGet('GWL_NRDC'))
		 While !Eof()	.and. GW1->GW1_CDTPDC == FwFldGet('GWL_TPDC')  ;
						.and. GW1->GW1_EMISDC == FwFldGet('GWL_EMITDC');
						.and. GW1->GW1_SERDC  == FwFldGet('GWL_SERDC') ;
						.and. GW1->GW1_NRDC   == FwFldGet('GWL_NRDC')

			nQtdFil   +=  1
			cFilialGW1 := GW1->GW1_FILIAL

			dbSelectArea("GW1")
			dbSkip()

		EndDo

		If nQtdFil = 1
			oModel:SetValue('GWL_FILDC',cFilialGW1,.T.)
			nQtdFil := 0
		Else
			GFEMsgErro(STR0043)  //"Documento de Carga em filiais diferentes"
			lRet := .F.
		EndIf
	EndIf

Return lRet


/*-------------------------------------------------------------------
-------------------------------------------------------------------*/
Function GFEA032CA(cNumOcor,cTpCalc,oModel,lApraut,lSimular)

	Local nCont
	Local lRet       := .T.
	Local lServ      := .F.
	Local lMosTela   := .F.
	Local nQuant     := 0
	Local oDlg
	Local oGet
	Local nVlConf    := 0
	Local aDocCalc   := {}
	Local cCalcAnt   := ""
	Local nCount     := 0
	Local nCalc      := 0
	Local lGravaCalc := .T.
	Local nQtdPern   := 0
	Local cDescTela  := ""
	Local oModelGWD
	Local oModelGWL
	Local nI         := 0
	Local nValorSug  := 0 // guarda o valor sugerido com o percentual aplicado
	Local aAux       := {}
	Local nPcReen    := 0
	Local nMaxReen   := 0
	Local nPcDev     := 0
	Local aRet       := {}
	Local aCServ     := {}
	Local nPos       := 0
	Local nServico   := 0
	Local nVlOcor    := 0
	Local nTmpServi  := 0
	Local nMinReen   := 0
	Local nDocCarga  := 0
	Local cCdTipo
	Local cPrests
	Local cTpCalcDes := ""
	Local nTotOcorren := 0
	Local cMsgErro	:= ""
	Private cTRBCCF
	Private GFELog032 := GFELog():New("Ocorren" + cNumOcor + "_Calc_Add", "Cálculo da ocorrência", SuperGetMV('MV_GFEEDIL',,'1'))
	Private cTransp
	Private aAgrFrt  := {}
	Private aDocCarg := {}
	Private aTrchDoc := {}
	Private aItDoc   := {}
	Private lValorSug := .T. //indica se o valor sugerido foi usado
	Private lPrestServ := .F.

	Default lApraut := .F.
	Default lSimular := .F.
	
	If cTpCalc == "4"
		cTpCalcDes := "Reentrega"
	ElseIf cTpCalc == "5"
		cTpCalcDes := "Devolução"
	ElseIf cTpCalc == "7"
		cTpCalcDes := "Serviço"
	EndIf

	GFELog032:Add(Replicate("-",15) + "Ocorrência" + Replicate("-",15))
	GFELog032:Add("Filial....: " + LgInfo("GWD_FILIAL",lApraut))
	GFELog032:Add("Número....: " + LgInfo("GWD_NROCO",lApraut))
	GFELog032:Add("Transp....: " + AllTrim(LgInfo("GWD_CDTRP",lApraut)) + " - " + Posicione("GU3",1,xFilial('GU3') + LgInfo("GWD_CDTRP",lApraut),"GU3_NMEMIT"))
	GFELog032:Add("Tipo......: " + LgInfo("GWD_CDTIPO",lApraut) + " - " + Posicione("GU5",1,xFilial('GU5') + LgInfo("GWD_CDTIPO",lApraut),"GU5_DESC"))
	GFELog032:Add("Motivo....: " + LgInfo("GWD_CDMOT",lApraut) + " - " + Posicione("GU6",1,xFilial('GU6') + LgInfo("GWD_CDMOT",lApraut),"GU6_DESC"))
	GFELog032:Add("Dt ocorrên: " + LgInfo("GWD_DTOCOR",lApraut) + " " + LgInfo("GWD_HROCOR",lApraut) ) 
	GFELog032:Add("Cálculo de: " + cTpCalcDes)
	GFELog032:Add("Simulação?: " + Iif(lSimular,"Sim","Não"))
	GFELog032:NewLine()
	aDocCalc := GFE32DCCLC(@nDocCarga,lApraut,oModel,cTpCalc,cNumOcor,lSimular) // Cálculos dos documentos e preparação do cálculo serviço

	nQtPern  := IIf(lApraut, FwFldGet("GWD_QTPERN"), GWD->GWD_QTPERN)

	If cTpCalc == "7" // Servico
		GFELog032:NewLine()
		GFELog032:Add(Replicate("-",8) + "Informações Cálculo " + cTpCalcDes + Replicate("-",8))
		If nDocCarga == 0
			GFEMsgErro("Ocorrência não possui Documentos de Carga vinculados!")
			GFELog032:Add("Erro......: Ocorrência não possui Documentos de Carga vinculados!")
			GFELog032:Save()
			Return .F.
		Endif

		If lApraut
			cCdTipo := FwFldGet('GWD_CDTIPO')
			cPrests  := If(GfeVerCmpo({"GWD_PRESTS"}), FwFldGet("GWD_PRESTS"), "")
		Else
			cCdTipo := GWD->GWD_CDTIPO
			cPrests  := If(GfeVerCmpo({"GWD_PRESTS"}), GWD->GWD_PRESTS, "")
		EndIf

		If !Empty(cPrests)
			GFELog032:Add("Prestador: " + cPrests + " - " + Posicione("GU3",1,xFilial('GU3') + cPrests,"GU3_NMEMIT"))
		EndIf

		If SuperGetMV("MV_SERVTO",.F.,"2") == "1"
			GFELog032:Add("Serviço por tipo de ocorrência: 1-Sim")
			dbSelectArea("GU5")
			dbSetOrder(1)
			dbSeek(xFilial("GU5") + cCdTipo)
			While !eof() .and. xFilial("GU5") == GU5->GU5_FILIAL .and. GU5->GU5_CDTIPO == cCdTipo

				IF !EMPTY(GU5->GU5_SERV1)
					GFELog032:Add("Comp 01..: " + GU5->GU5_SERV1)
					aAdd(aCServ,GU5->GU5_SERV1)
				Endif
				IF !EMPTY(GU5->GU5_SERV2)
					GFELog032:Add("Comp 02..: " + GU5->GU5_SERV2)
					aAdd(aCServ,GU5->GU5_SERV2)
				EndIf
				IF !EMPTY(GU5->GU5_SERV3)
					GFELog032:Add("Comp 03..: " + GU5->GU5_SERV3)
					aAdd(aCServ,GU5->GU5_SERV3)
				EndIf

				dbSelectArea("GU5")
				dbSkip()
			EndDo
		Else
			GFELog032:Add("Serviço por tipo de ocorrência: 2-Não")
		Endif

		// Nas seguintes situações o cálculo de serviço utilizará a função padrão GFECLCFRT:
		// 1 - Quando o parâmetro Serviço por Tipo de Ocorrência estiver marcado
		// 2 - Quando no tipo da ocorrência permitir informar um outro prestador de serviço e utilizar a tabela do mesmo
		//     para o cálculo de serviço deve-se procurar todas as tabelas disponíveis deste prestador localizando
		//     as que possuam componentes de serviço
		If SuperGetMV("MV_SERVTO",.F.,"2") == "1" .or. (lPrestServ .and. SuperGetMV("MV_SERVTO",.F.,"2") != "1")
			dbSelectArea("GU5")
			dbSetOrder(1)
			dbSeek(xFilial("GU5") + cCdTipo)
			GFELog032:NewLine()
			GFELog032:Add("Utilizando cálculo de frete para calcular o valor do serviço...")
			aRet := GFEServFrete(aCServ, aAgrFrt, aDocCarg, aTrchDoc, aItDoc, nQtPern, cNumOcor, IsInCallStack('GFEA117'), GU5->GU5_TPIMP, cCdTipo,lSimular)
			If !Empty(aRet[2])
				GFELog032:Add("Caminho do Log: " + aRet[2] )
			EndIf
			If aRet[1] == .F.
				If !lSimular
					If lApraut
						GFEMsgErro("Ocorrência de Serviço não foi criada. Verifique os erros ocasionados no cálculo do frete!")
					Else
						GFEMsgErro("Ocorrência de Serviço não foi aprovada. Verifique os erros ocasionados no cálculo do frete!")
					Endif
				EndIf
				GFELog032:Add("Cálculo: Erro" )
				GFELog032:Add("Motivo: " + GFERomErro(aRet[3], AllTrim(cNumOcor)))
				GFELog032:Save()
				Return .F.
			ElseIf !lSimular
				GFELog032:Add("Cálculo(s): OK")
				// Prestador de serviço foi informado na ocorrência mas será utilizada a tabela de frete do Transportador do Romaneio
				// Será verificado o cálculo gerado e alterado o Transportador para o Prestador de Serviço
					dbSelectArea("GWF")
					dbsetorder(5)
					dbseek(xfilial("GWF") + cNumOcor)
					While !Eof() .AND. GWF->GWF_NROCO == cNumOcor
						nTmpServi := VLTOTFRET(GWF->GWF_NRCALC)
						nServico += nTmpServi
						GFELog032:Add("Número...: " + GWF->GWF_NRCALC + " - Valor: " + AllTrim(Transform(nTmpServi,"@E 999,999,999.99")))
						dbSelectArea("GWF")
						dbskip()
					EndDo
				If !lPrestServ .and. !Empty(cPrests)
					dbseek(xfilial("GWF") + cNumOcor)
					While !Eof() .AND. GWF->GWF_NROCO == cNumOcor
						GFELog032:Add("Alterando o prestador do cálculo " + GWF->GWF_NRCALC)
						GFELog032:Add("De: " + AllTrim(GWF->GWF_TRANSP) + " - " + Posicione("GU3",1,xFilial('GU3') + GWF->GWF_TRANSP,"GU3_NMEMIT"))
						GFELog032:Add("Para: " + AllTrim(cPrests) + " - " + Posicione("GU3",1,xFilial('GU3') + cPrests,"GU3_NMEMIT"))
						GFE032TRAN(GWF->GWF_NRCALC, cPrests, cCdTipo)

						dbSelectArea("GWF")
						dbskip()
					EndDo
				EndIf

				If SuperGetMV('MV_CALSER',,'N') $ "1S"
					Help(,,'HELP',,"Para alterar o Valor do Cálculo de Serviço o parâmetro Serviço Por Tipo de Ocorrência deve estar desmarcado e o tipo de ocorrência não pode utilizar a tabela de frete do prestador de serviço",1,0)
				Endif
			ElseIf lSimular
				If SuperGetMv("MV_GFEBRF",.F.,"0") == "1"
					For nI := 1 To Len(aRet[10])
						If ARET[10][nI][15] == "0" .And. ARET[10][nI][9] == "1"	
							nServico += ARET[10][nI][8]
						EndIf 
					Next nX
				Else
					(cTRBCCF)->(dbGoTop())
					While !(cTRBCCF)->(Eof())
						If (cTRBCCF)->TOTFRE == "1"
							nServico += (cTRBCCF)->VALOR
						EndIf
						(cTRBCCF)->(dbSkip())
					EndDo
				EndIf
			EndIf
		EndIf
	Endif

	If cTpCalc != "7" .or. (SuperGetMV("MV_SERVTO",.F.,"2") != "1" .and. !lPrestServ)
		GFELog032:NewLine()
		For nCount := 1 To Len(aDocCalc)
			cNumCalc := aDocCalc[nCount]
			nValorTot := 0
			GFELog032:Add("Cálculo...: " + cNumCalc)
			// Retorna os percentuais de reentrega e devolução
			if cTpCalc == "4" .Or. cTpCalc == "5" // 4 - Reentrega, 5 - Devolução
				cDescTela := STR0055				 //"Deseja alterar o valor do frete?"
				aAux      := GFEPcReenDev(cNumCalc,cTpCalc)
				nPcReen   := aAux[1]
				nMaxReen  := aAux[2]
				nPcDev    := aAux[3]
				nMinReen  := aAux[4]
				cTransp   := aAux[5]
				
				GFELog032:Add("Emitente..: " + AllTrim(aAux[6]) + " - Tabela: " + aAux[7])
				GFELog032:Add("Negociação: " + aAux[8] + " - Rota: " + aAux[9])
				
				nValorTot := GFE32VLRAT(xFilial("GWD"),cNumOcor,lApraut,oModel,cNumCalc)
				GFELog032:NewLine()
				GFELog032:Add("Valor referência: " + AllTrim(Transform(nValorTot,"@E 999,999,999.99")))
				
				If cTpCalc == "4" //Reentrega
					GFELog032:Add("Percentual reentrega: " + cValToChar(nPcReen))
					
					nValorTot := nValorTot * (nPcReen/100)
					
					GFELog032:Add("Valor do cálculo: " + AllTrim(Transform(nValorTot,"@E 999,999,999.99")))
					
					If nMaxReen > 0
						If nValorTot > nMaxReen
							GFELog032:Add("Ultrapassou o valor máximo permitido. Usando valor máximo: " + AllTrim(Transform(nMaxReen,"@E 999,999,999.99")))
						EndIf
						nValorTot := Min(nValorTot, nMaxReen)
					EndIf
					
					If nMinReen > 0
						If nValorTot < nMinReen
							GFELog032:Add("Ultrapassou o valor mínimo permitido. Usando valor mínimo: " + AllTrim(Transform(nMinReen,"@E 999,999,999.99")))
						EndIf
						nValorTot := Max(nValorTot, nMinReen)
					EndIf
				Else //Devolução
					GFELog032:Add("Percentual devolução: " + cValToChar(nPcDev))
					nValorTot := nValorTot * (nPcDev/100)
					GFELog032:Add("Valor do cálculo: " + AllTrim(Transform(nValorTot,"@E 999,999,999.99")))
				EndIf
													
			EndIf

			If cTpCalc == "7" .and. SuperGetMV("MV_SERVTO",.F.,"2") != "1" .and. !lPrestServ // Servico
				cDescTela := STR0056 //"Deseja alterar o valor de Serviço?"
				GFELog032:NewLine()
				GFELog032:Add("Procurando componente de serviço nas tarifas das tabelas do cálculo...")
				GFELog032:Add("Utilizando 'Vl. Fixo Nor' da tarifa para cálculo do serviço...")
				nValorTot := GFEVlServ(cNumCalc, GWD->GWD_FILIAL, GWD->GWD_NROCO)
				GFELog032:Add("Valor do cálculo: " + AllTrim(Transform(nValorTot,"@E 999,999,999.99")) + " " + If(GWD->GWD_QTPERN <> 1,"X " + AllTrim(Transform(GWD->GWD_QTPERN,"@E 999,999,999.99")) + " = " + AllTrim(Transform(GWD->GWD_QTPERN * nValorTot,"@E 999,999,999.99")),""))
				If lSimular
					nValorTot := nValorTot * GWD->GWD_QTPERN
				EndIf
				If SuperGetMV('MV_CALSER',,'N') $ "1S"
					lMosTela := .T.
				EndIf
			EndIf

			If cTpCalc == "4" //reentrega
				If SuperGetMV('MV_CALREN',,'N') $ "1S"
					lMosTela := .T.
				EndIf
			ElseIf cTpCalc == "5" // devolução
				If SuperGetMV('MV_CALDEV',,'N') $ "1S"
						lMosTela := .T.
				EndIf
				
			EndIf

			nValorSug := nValorTot
			If (lMosTela .And. !IsInCallStack('GFEA117')) .Or. lSimular
				DEFINE MSDIALOG oDlg TITLE If(lSimular,"Simulação valor frete",STR0057) From 4,0 To 12,40 OF oMainWnd //"Liberar" //"Valor Frete"

				If !lSimular
					@  4,  6 SAY   cDescTela     SIZE 100,7 PIXEL OF oDlg
				EndIf

				@ 19,  6 SAY   If(lSimular,"Valor",STR0057) SIZE 70,7  PIXEL OF oDlg  //"Valor Frete"
				@ 18, If(lSimular,20,60) MSGET nValorTot     When !lSimular   Picture "@E 999,999,999.99" SIZE 50,7 PIXEL OF oDlg
				If !lSimular
					oButtonOK := tButton():New(45,5,'OK',oDlg,{||GFE32GECAL(cNumCalc,cNumOcor,lApraut,oModel,cTpCalc),oDlg:End(),lRet},25,10,,,,.T.)
				Else
					oButtonOK := tButton():New(45,5,'Fechar',oDlg,{||oDlg:End()},25,10,,,,.T.)
				EndIf
				ACTIVATE MSDIALOG oDlg
			Elseif lret
				GFE32GECAL(cNumCalc,cNumOcor,lApraut,oModel,cTpCalc)
			EndIf
			
			If cTpCalc == "7" .and. SuperGetMV("MV_SERVTO",.F.,"2") != "1" .and. !lPrestServ
				If !lSimular
					nServico += nValorTot * GWD->GWD_QTPERN
				EndIf
			EndIf

			If nValorSug != nValorTot .And. !lSimular
				GFELog032:NewLine()
				GFELog032:Add("Valor do cálculo " + cNumCalc + " alterado pelo usuário de " + AllTrim(Transform(nValorSug,"@E 999,999,999.99")) + " para " + AllTrim(Transform(nValorTot,"@E 999,999,999.99")))
				// Zerar a quantidade para cálculo dos componentes
				dbSelectArea("GWF")
				dbSetOrder(1)
				If dbSeek(xFilial("GWF")+cNovoNrCalc)
					While !Eof() .and. xFilial("GWF")+cNovoNrCalc == GWF->GWF_FILIAL+GWF->GWF_NRCALC
	
						 If GWF->GWF_TPCALC == '4' // Reentrega
							DbSelectArea("GWI")
							dbSetOrder(1)
							dbSeek(xFilial("GWI")+cNovoNrCalc)
							While !Eof() .and. xFilial("GWI")+GWF->GWF_NRCALC == GWI->GWI_FILIAL+GWI->GWI_NRCALC
								RecLock("GWI",.F.)
								GWI->GWI_QTCALC := 0
								MsUnLock("GWI")
								DbSelectArea("GWI")
								dbSkip()
							EndDo
						EndIf
						dbSelectArea("GWF")
						dbSkip()
					EndDo
				EndIf
			EndIf
			nVlOcor += nValorTot
			
		Next nCount
	
	endif
	
	If nServico != 0
		GFELog032:Add("Valor da ocorrência: " + AllTrim(Transform(nServico,"@E 999,999,999.99")))
	Else
		GFELog032:Add("Valor da ocorrência: " + AllTrim(Transform(nVlOcor,"@E 999,999,999.99")))
	EndIf
	
	If GU5->(FieldPos("GU5_DEVTOT")) > 0 .And. !lSimular .And. lRet .And. cTpCalc == "5"
		aAux := GetArea()
		
		If GU5->GU5_CDTIPO != LgInfo("GWD_CDTIPO", lApraut) .Or. xFilial("GU5") != GU5->GU5_FILIAL
			dbSelectArea("GU5")
			GU5->(dbSetOrder(1))
			GU5->(msSeek(xFilial("GU5") + LgInfo("GWD_CDTIPO", lApraut)))
		EndIf
		
		If GU5->GU5_DEVTOT == "1"
			GFELog032:NewLine()
			GFELog032:Add("Registrando as entregas dos documentos...")
			cMsgErro := GFE32REGET(oModel, .T.)
			If !Empty(cMsgErro)
				GFELog032:Add("Ocorreu um ou mais erros ao registrar a entrega: " + cMsgErro)
				GFEMsgErro(cMsgErro)
				lRet := .F.
			Else
				GFELog032:Add("Sucesso no registro das entregas dos documentos...")
			EndIf
		EndIf
		
		RestArea(aAux)
	EndIf
	GFELog032:Save()
Return lRet

/*--------------------------------------------------------------------
--------------------------------------------------------------------*/
Function GFE32GECAL(cNumBase, cNrOcor, lApraut, oModel, cTpCalc)
Local aDocOcor  := {}
Local nQtPern   := 0
Local oModelGWL := Nil
Local nLineAux  := 0
Local nI        := 0
Local cMsgErro  := ""

Default lApraut := .F.

	If lApraut

		oModelGWL := oModel:GetModel("GFEA032_GWL")
		nLineAux  := oModelGWL:nLine
		For nI := 1 To oModelGWL:Length()
			oModelGWL:GoLine( nI )
			If !oModelGWL:IsDeleted()
				dbSelectArea("GWH")
				dbSetOrder(2)
				dbSeek(xFilial("GWH")+FwFldGet('GWL_TPDC')+FwFldGet('GWL_EMITDC')+FwFldGet('GWL_SERDC')+FwFldGet('GWL_NRDC')+cNumBase)
				While !Eof() .AND.;
					xFilial("GWH")  == GWH->GWH_FILIAL        .And.;
					GWH->GWH_CDTPDC == FwFldGet('GWL_TPDC')   .And.;
					GWH->GWH_EMISDC == FwFldGet('GWL_EMITDC') .And.;
					GWH->GWH_SERDC  == FwFldGet('GWL_SERDC')  .And.;
					GWH->GWH_NRDC   == FwFldGet('GWL_NRDC')   .And.;
					GWH->GWH_NRCALC == cNumBase
					aAdd(aDocOcor,{	GWH->GWH_EMISDC,; //Emitente do Documento
										GWH->GWH_SERDC ,; //Serie do Documento
									GWH->GWH_NRDC  ,; //Numero do Documento
										GWH->GWH_CDTPDC})
					dbSelectArea("GWH")
					dbSkip()
				enddo
			EndIf
		Next
		oModelGWL:GoLine( nLineAux )
		nQtPern := FwFldGet("GWD_QTPERN")

	Else
		dbSelectArea("GWD")
		dbSetOrder(1)
		if dbSeek(xFilial("GWD")+cNrOcor)
			dbSelectArea("GWL")
			dbSetOrder(1)
			dbSeek(xFilial("GWL")+GWD->GWD_NROCO)
			While !Eof() .And. xFilial("GWL") == GWL->GWL_FILIAL .And. GWL->GWL_NROCO == GWD->GWD_NROCO
				aAdd(aDocOcor,{	GWL->GWL_EMITDC ,; //Emitente do Documento
									GWL->GWL_SERDC  ,; //Serie do Documento
								GWL->GWL_NRDC   ,; //Numero do Documento
									GWL->GWL_TPDC})
				dbSelectArea("GWL")
				dbSkip()
			EndDo
		EndIf
		nQtPern := GWD->GWD_QTPERN

	EndIf

	If nValorTot <= 0

		cMsgErro := "Valor total do frete ficou zerado."

		If cTpCalc == "7"
			cMsgErro += CHR(13) + CHR(10) + CHR(13) + CHR(10)
			cMsgErro += "Verifique se a tarifa da tabela de frete possui um componente do tipo serviço."
		EndIf

		GFEMsgErro(cMsgErro)

		Return .F.

	Else

		cNovoNrCalc := GETSXENUM("GWF","GWF_NRCALC")

		 ConfirmSX8()

		If cTipoCalc != '7' .or. SuperGetMV("MV_SERVTO",.F.,"2") != "1"
			If !GFECalcMan(aDocOcor, cNovoNrCalc, cNumBase, cTipoCalc, nQtPern, nValorTot, .T., cNrOcor)

				dbSelectArea("GWD")
				dbSetOrder(1)
				If dbSeek(xFilial("GWD")+cNrOcor)
					RecLock("GWD",.F.)
					GWD->GWD_DSSOLU := ""
					GWD->GWD_SIT    := "1"
					GWD->GWD_USUBAI := ""
					MsUnLock("GWD")
				EndIf

				Return .F.
			Else
				if lApraut
					If cTipoCalc == "4" .and. !Empty(cTransp)
						GFE032TRAN(cNovoNrCalc, cTransp, FwFldGet( 'GWD_CDTIPO')	)
					ElseIf cTipoCalc == "7" .And. GfeVerCmpo({"GWD_PRESTS"}) .And. !Empty(FwFldGet("GWD_PRESTS"))
						GFE032TRAN(cNovoNrCalc, FwFldGet("GWD_PRESTS"), FwFldGet( 'GWD_CDTIPO'))
					EndIf
				else
					If cTipoCalc == "4" .and. !Empty(cTransp)
						GFE032TRAN(cNovoNrCalc, cTransp, GWD->GWD_CDTIPO)
					ElseIf cTipoCalc == "7" .And. GfeVerCmpo({"GWD_PRESTS"}) .And. !Empty(GWD->GWD_PRESTS)
						GFE032TRAN(cNovoNrCalc, GWD->GWD_PRESTS, GWD->GWD_CDTIPO)
					EndIf
				ENDIF
			EndIf
		EndIf
	EndIf

Return .T.

//---------------------------------------------

Function GFEA32MVPC()

	Local aAreaGX3 := GX3->( GetArea() )
	Local aAreaGVJ := GVJ->( GetArea() )

	If Empty(FwFldGet("GWD_NRMOV")) .Or. Empty(FwFldGet("GWD_CDPTCT"))
		Return .T.
	EndIf

	If !ExistCpo(If("GWD_NRMOV" $ ReadVar(), "GX3", "GVF"))
		Help(,,'HELP',, STR0059,1,0) //"O Ponto de Controle não existe no cadastro de Pontos de Controle."
		Return .F.
	EndIf

	dbSelectArea("GX3")
	GX3->( dbSetOrder(1) )
	If GX3->( dbSeek(xFilial("GX3") + FwFldGet("GWD_NRMOV")) )

		dbSelectArea("GVJ")
		GVJ->( dbSetOrder(1) )
		GVJ->( dbSeek(xFilial("GVJ") + GX3->GX3_CDOPER + GX3->GX3_SEQ) )
		While !GVJ->( Eof() ) .And. GVJ->GVJ_FILIAL == xFilial("GVJ") .And. GVJ->GVJ_CDOPER == GX3->GX3_CDOPER .And. GVJ->GVJ_SEQ == GX3->GX3_SEQ

			If GVJ->GVJ_CDPTCT == FwFldGet("GWD_CDPTCT")
				RestArea(aAreaGX3)
				RestArea(aAreaGVJ)
				Return .T.
			EndIf

			dbSelectArea("GVJ")
			GVJ->( dbSkip() )
		EndDo

	EndIf

	RestArea(aAreaGX3)
	RestArea(aAreaGVJ)

	Help(,,'HELP',, STR0060,1,0) //"Não foi encontrado o Ponto de Controle na Movimentação informada."

Return .F.

//---------------------------------------------
Function GFEA032CMT(oModel)
	Local nOpc			:= (oModel:GetOperation())
	Local lRet
	Local lRollBack	:= .F.
	Local nrOco		:= oModel:GetModel("GFEA032_GWD"):GetValue("GWD_NROCO")

	Private cNovoNrCalc := ""	

	If (lRet := oModel:VldData())

		lRet := FwFormCommit(oModel)
		
		If nOpc == 5
			Return lRet
		EndIf

		dbSelectArea("GU5")
		dbSetOrder(1)
		If dbSeek(xFilial("GU5") + FWFldGet("GWD_CDTIPO"))
			If GU5->GU5_CANCDC == "1"
				dbSelectArea("GWL")
				dbSetOrder(1)
				If dbSeek(xFilial("GWL") + nrOco)
					While !GWL->(Eof()) .And. GWL->GWL_FILIAL == xFilial("GWL") .And. GWL->GWL_NROCO == nrOco
						dbSelectArea("GW1")
						dbSetOrder(1)
						If dbSeek(GWL->GWL_FILDC + GWL->GWL_TPDC  + GWL->GWL_EMITDC + GWL->GWL_SERDC + GWL->GWL_NRDC)
							RecLock(("GW1"),.F.)
								GW1->GW1_SIT := "8"
							MsUnLock("GW1")
						Endif
						dbSelectArea("GWL")
						dbSkip()
					EndDo
				Endif
			Endif
		
			//Cria os cálculos somente após salvar a ocorrência. 
			//Ao criar o cálculo, o número da ocorrência fica vinculado, se for serviço.
			//Assim, a tela do cálculo é exibida e, mesmo se houver um timeout sem ser confirmado, a ocorrência estará criada, o cálculo
			//também, e ambos estarão vinculados, sem ocorrer de ter um cálculo com uma numeração de ocorrência ainda não existente,
			//que ocasionava o erro da criação de 2 cálculos de diferentes documentos para a mesma ocorrência.
			If nOpc == 3 .or. nOpc == 4
				dbSelectArea("GU6")
				dbSetOrder(1)
				If dbSeek(xFilial("GU6")+FWFldGet("GWD_CDMOT"))
					If GU6->GU6_APRAUT == "1"

						BeginTran()

						dbSelectArea("GWD")
						GWD->( dbSetOrder(1) )
						GWD->( dbSeek(xFilial("GWD") + nrOco))
						
						aChave := GFEA32PCAT()
						
						If !Empty(aChave)
							If aChave[1] == GWD->GWD_CDPTCT					
								dbSelectArea("GX4")
								GX4->( dbSetOrder(1) )
								If GX4->( dbSeek(xFilial("GX4") + GWD->GWD_NRMOV + GWD->GWD_CDPTCT + aChave[2]) )
									If !Empty(GX4->GX4_DTSAI) .And. !Empty(GX4->GX4_HRSAI) .And. GX4->GX4_SIT == "3"
			
										aAreaTmp := GX4->(GetArea())
										dbSelectArea("GX4")
										GX4->( dbSetOrder(4) )
										If GX4->( dbSeek(xFilial("GX4") + GWD->GWD_NRMOV ) )
											While GX4->( !Eof() ) .And. xFilial("GX4") == GX4->GX4_FILIAL .And. GX4->GX4_NRMOV == GWD->GWD_NRMOV
												cGX4Seq := GX4->GX4_SEQ
				
												GX4->( dbSkip() )
											EndDo
										EndIf
										RestArea(aAreaTmp)
	
										// Verifica se GX4_SEQ é o ultimo.. Se sim.... (GX3) deve ser concluído
										If cGX4Seq == GX4->GX4_SEQ
											dbSelectArea("GX3")
											GX3->( dbSetOrder(1) )
											If GX3->( dbSeek(xFilial("GX3") + GWD->GWD_NRMOV ) )
												// GX3_SIT >>>> 1=Aberto;2=Movimentado;3=Em Fila;4=Enderecado;5=Cancelado;6=Concluido
												RecLock("GX3", .F.)
													GX3->GX3_SIT := "6"
												MsUnlock("GX3")
											EndIf
										EndIf
	
										// GX4_SIT   -> 1=Nao avaliado; 2=Aprovado; 3=Reprovado
										// Continuar -> GX4_SIT do ponto de controle da movimentação como aprovado
										RecLock("GX4", .F.)
											GX4->GX4_SIT := "2"
											GX4->GX4_REPUSU := cUserName
										MsUnlock("GX4")
									EndIf
								EndIf
							EndIf
						EndIf
						
						RecLock("GWD",.F.)
						
						If GU5->GU5_EVENTO == "1"
							If GU5->GU5_TPCALC == "1" //reeentrega
								cTipoCalc := "4"
								If !GFEA032CA(nrOco,cTipoCalc,oModel,.T.)
									lRollBack := .T.
								EndIf

							ElseIf GU5->GU5_TPCALC == "2" // devolução
								cTipoCalc := "5"
								If !GFEA032CA(nrOco,cTipoCalc,oModel,.T.)
									lRollBack := .T.
								EndIf

							ElseIf GU5->GU5_TPCALC == "3" //serviço
								cTipoCalc := "7"
								If !GFEA032CA(nrOco,cTipoCalc,oModel,.T.)
									lRollBack := .T.
								EndIf
							EndIf
						EndIf

						If !lRollBack 
							GWD->GWD_DSSOLU:= STR0037 //"Aprovada automaticamente"
							GWD->GWD_SIT   := "2"
							GWD->GWD_HRBAI := TIME()
							GWD->GWD_DTBAI := DDATABASE
							GWD->GWD_USUBAI:= cUserName
							GWD->(MsUnlock())												
								
							EndTran()
						Else
							DisarmTransaction()	
						EndIf							
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

Return lRet

Function GFEA032V1()
	Local lRet
	GU5->(dbCloseArea())
	dbSelectArea("GU5")
	dbGoTop()
	GU5->(dbSetOrder(1))
	If GU5->(dbSeek(xFilial("GU5") + M->GWD_CDTIPO))
		lRet := .T.
		If SuperGetMv("MV_TMS2GFE", .F., .F.) .And. GfeVerCmpo({"GU5_INTTMS"}) .And. GU5->GU5_INTTMS != '2' .And. IsInCallStack("GFEC054")
			Help(,,'HELP',,'Ao incluir uma ocorrência para um documento de carga associado a um documento de transporte, é obrigatório que o tipo da ocorrência integre com o SIGATMS',1,0)
			lRet := .F.
		EndIf
	Else
		lRet := .F.
	EndIf
Return lRet

Function GFEA032V2()
	Local lRet
	GU3->(dbCloseArea())
	dbSelectArea("GU3")
	dbGoTop()
	GU3->(dbSetOrder(1))
	If GU3->(dbSeek(xFilial("GU3") + M->GWD_PRESTS))
		lRet := .T.
		If GU3->GU3_SIT == '1'
			IF GU3->GU3_AUTON == '1'
				Help(,,'HELP',,'Prestador de Serviço não pode ser Autônomo',1,0)
				lRet := .F.
			Else
				If GU3->GU3_TRANSP != '1' .AND. GU3->GU3_FORN != '1'
					Help(,,'HELP',,'Prestador de Serviço deve ser uma Transportadora ou um Fornecedor',1,0)
					lRet := .F.
				EndIf
			ENDIF
		ELSE
			Help(,,'HELP',,'Emitente inativo',1,0)
			lRet := .F.
		ENDIF
	Else
		Help(,,'HELP',,'Emitente não cadastrado',1,0)
		lRet := .F.
	EndIf

Return lRet


/*/{Protheus.doc} GFEA32DCREL

@author siegklenes.beulke
@since 25/11/2013
@version 1.0

@description

Verifica documentos relacionados pelo documento de transporte

@example

lRet := GFEA32DCREL()

/*/

Function GFEA32DCREL()
	Local lMark := .T.
	Local lBranco := .F.
	Local cMsg := ""
	Local cDocTrp
	Local aDocMark := {}
	Local nI
	local lRom := .F.
	local lCalc := .T.
	Local aRom := {}

	If SuperGetMv("MV_TMS2GFE",.F.,.F.) .And. GfeVerCmpo({"GU5_INTTMS"}) ;
		.And. !Empty(FwFldGet("GWD_CDTIPO")) .And. Posicione("GU5",1,xFilial("GU5") + FwFldGet("GWD_CDTIPO"), "GU5_INTTMS") == "2"
		dbSelectArea("GU5")
		dbSelectArea("GWE")
		GWE->(dbSetOrder(1))
		If GWE->(dbSeek((cAliGWU)->(GWU_FILIAL + GWU_CDTPDC + GWU_EMISDC + GWU_SERDC + GWU_NRDC)))
			cDocTrp := GWE->(GWE_FILIAL+GWE_FILDT+GWE_NRDT+GWE_SERDT)
			cMsg := "Existem outros Documento de Carga relacionado ao Documento de Transporte " + AllTrim(GWE->GWE_SERDT) + "/" + AllTrim(GWE->GWE_NRDT)  + ". Deseja que o sistema selecione os demais Documentos de Carga a esta Ocorrência?"
		EndIf
		aDocMark := A32DocRelTrp(cDocTrp)
		lMark := aDocMark[1]
		lBranco := aDocMark[3]
		aDocMark := aDocMark[2]

		dbSelectArea(cAliGWU)
		(cAliGWU)->( dbSetOrder(1) )
		If lMark
			If !Empty(cDocTrp) .And. Len(aDocMark) >1 .And. MsgYesNo(cMsg)
				For nI := 1 To Len(aDocMark)
					If (cAliGWU)->( dbSeek(aDocMark[nI])) .And. Empty((cAliGWU)->GWU_OK)
						RecLock(cAliGWU, .F.)
						(cAliGWU)->GWU_OK := oBrwGWU:Mark()
						(cAliGWU)->( MSUnlock() )
						GFEA32MOD()
					EndIf
				Next nI
			EndIf
		Else
			If lBranco
				Help(,,'HELP',,"Não é possível selecionar Documentos de Carga sem um documento de Transporte",1,0)
			Else
				Help(,,'HELP',,"Não é possível selecionar Documentos de Carga de outros Documentos de Transporte quando houver integração da Ocorrência com TMS",1,0)
			EndIf
		EndIf
	Else

		dbSelectArea("GW1")
		GW1->( dbSetOrder(1) )
		If GW1->(dbSeek((cAliGWU)->(GWU_FILIAL + GWU_CDTPDC + GWU_EMISDC + GWU_SERDC + GWU_NRDC)))

			aRom := GFEA32REL(.T.)

		endif

		dbSelectArea(cAliGWU)
		(cAliGWU)->( dbSetOrder(1) )
		If (Len(aRom) > 1)

			If MsgYesNo("Deseja vincular os Documentos de Carga do mesmo Romaneio?")
				//chamado TSLZK9 - Nestle.
				//Caso esteja filtrado por Documento de Carga, altera o filtro do pergunte pro Romaneio 
				//do Docto de Carga.
			
				GFEA32PDC(.T.)				
		
				For nI := 1 To Len(aRom)
					If (cAliGWU)->( dbSeek(aRom[nI][1] + aRom[nI][2] + aRom[nI][3] + aRom[nI][4] + aRom[nI][5])) .And. Empty((cAliGWU)->GWU_OK)
						RecLock(cAliGWU, .F.)
						(cAliGWU)->GWU_OK := oBrwGWU:Mark()
						(cAliGWU)->( MSUnlock() )
						GFEA32MOD()
					EndIf
				Next nI
			Else

				aCalc := {}
				// Verifica se há outras notas fiscais na mesma entrega. A busca é feita verificando se há outras notas no cálculo da nota marcada
				dbSelectArea("GWH")
				GWH->( dbSetOrder(2) )
				GWH->( dbSeek((cAliGWU)->(GWU_FILIAL + GWU_CDTPDC + GWU_EMISDC + GWU_SERDC + GWU_NRDC)) )
				While !GWH->( Eof()) .And. GWH->GWH_FILIAL == (cAliGWU)->GWU_FILIAL  .AND. GWH->GWH_CDTPDC ==(cAliGWU)->GWU_CDTPDC .AND. GWH->GWH_EMISDC == (cAliGWU)->GWU_EMISDC .AND. GWH->GWH_SERDC == (cAliGWU)->GWU_SERDC .AND. GWH->GWH_NRDC == (cAliGWU)->GWU_NRDC

					aCalc := GFEA32CAL()

					dbSelectArea("GWH")
					GWH->( dbSkip() )
				ENDDO

				If (Len(aCalc) > 0 .or. !empty(aCalc)) .and. MsgYesNo("Deseja vincular os Documentos de Carga da mesma entrega?")
					For nI := 1 To Len(aCalc)
						If (cAliGWU)->( dbSeek(aCalc[nI][1] + aCalc[nI][2] + aCalc[nI][3] + aCalc[nI][4] + aCalc[nI][5])) .And. Empty((cAliGWU)->GWU_OK)
							RecLock(cAliGWU, .F.)
							(cAliGWU)->GWU_OK := oBrwGWU:Mark()
							(cAliGWU)->( MSUnlock() )
							GFEA32MOD()
						EndIf
					Next nI
				endif
			Endif
		EndIf
	EndIf
Return lMark


/*/{Protheus.doc} A32DocRelTrp

@author siegklenes.beulke
@since 25/11/2013
@version 1.0

@param cDocTrp, Char, Documento de Transporte

@description

traz um array com documentos de carga se os documentos marcados pertencerem ao documento de transporte
(GWE_FILIAL+GWE_FILDT+GWE_NRDT+GWE_SERDT)/DT6->(DT6_FILIAL+DT6_FILDOC+DT6_DOC+DT6_SERIE)

@example
aRet := A32DocRelTrp("0101123")

/*/

Static Function A32DocRelTrp(cDocTrp)
	Local aRet := {}
	Local aAreaGWU := (cAliGWU)->(GetArea())
	Local lMark := .T.
	Local lBranco := .F.

	(cAliGWU)->(dbGotop())
	dbselectArea("GWE")
	GWE->(dbSetOrder(1))
	While !(cAliGWU)->( Eof() ) .And. lMark
		If GWE->(dbSeek((cAliGWU)->(GWU_FILIAL + GWU_CDTPDC + GWU_EMISDC + GWU_SERDC + GWU_NRDC)))
			If cDocTrp != GWE->(GWE_FILIAL+GWE_FILDT+GWE_NRDT+GWE_SERDT)
				If oBrwGWU:IsMark(oBrwGWU:Mark())
					lMark := .F.
				EndIf
			ElseIf aScan(aRet,{|x| x == GWE->(GWE_FILIAL + GWE_CDTPDC + GWE_EMISDC + GWE_SERDC + GWE_NRDC)}) == 0
				aAdd(aRet,GWE->(GWE_FILIAL + GWE_CDTPDC + GWE_EMISDC + GWE_SERDC + GWE_NRDC))
			EndIf
		ElseIf !Empty(cDocTrp) .And. oBrwGWU:IsMark(oBrwGWU:Mark()) // Mensagem que existem documentos selecionados que não estão no mesmo documento de transporte
			lMark := .F.
		ElseIf Empty(cDocTrp) //documento de transporte em branco
			lMark := .F.
			lBranco := .T.
		EndIf
		(cAliGWU)->(dbSkip())
	EndDo
	RestArea(aAreaGWU)

	If !lMark
		aRet := {}
	EndIf
Return {lMark,aRet,lBranco}


/*/{Protheus.doc} A32DocAprov

@author siegklenes.beulke
@since 25/11/2013
@version 1.0

@param aDocTrp, Array, por referencia, vai devolver um array com as chaves do documento de transporte
@param aGWD, Array, por referencia, vai devolver um array com as ocorrências relacionadas
@param cDocTrp, Char, chave do documento de transporte que se quer recuperar as ocorrencias, DT6->(DT6_FILIAL+DT6_FILDOC+DT6_DOC+DT6_SERIE)

@description

Verifica se todas as ocorrências relacionadas atraves do documento de transporte
dos documentos de carga estão aprovadas da ocorrencia posicionada
ou do documento de transporte passado pelo parametro cDocTrp

lRet:=A32DocAprov(@aDocTrp,@aGWD)
lRet:=A32DocAprov(@aDocTrp,@aGWD,'01011   A   ')

/*/
Static Function A32DocAprov(aDocTrp,aGWD,cDocTrp)
	Local lTodos := .T.
	Local lTemOcoInt := .F. // Tem pelo menos uma ocorrencia que integra para o documento de carga
	Local aAreaGWD
	Local aAreaGWL
	Local aAreaGWE
	Local aAreaGU5
	Default cDocTrp := ""
	Default aDocTrp := {}
	Default aGWD := {}
	dbSelectarea("GWD")
	dbSelectarea("GWL")
	dbSelectarea("GWE")
	dbSelectarea("GU5")

	aAreaGWD := GWD->(GetArea())
	aAreaGWL := GWL->(GetArea())
	aAreaGWE := GWE->(GetArea())
	aAreaGU5 := GU5->(GetArea())

	GWD->(dbSetOrder(1))
	GWL->(dbSetOrder(1))
	GWE->(dbSetOrder(1))
	GU5->(dbSetOrder(1))

	If Empty(cDocTrp) // Ocorrência posicionada
		If GWL->(dbseek(GWD->(GWD_FILIAL+GWD_NROCO)));
			.And. GWE->(dbSeek(GWL->(GWL_FILDC+GWL_TPDC+GWL_EMITDC+GWL_SERDC+GWL_NRDC)))
			cDocTrp := GWE->(GWE_FILIAL+GWE_FILDT+GWE_NRDT+GWE_SERDT)
			GWE->(dbSetOrder(2))
			GWE->(dbSeek(cDocTrp))
		EndIf
	Else //Documento como parâmetro
		GWE->(dbSetOrder(2))
		If !GWE->(dbSeek(cDocTrp))
			cDocTrp := ""
		EndIf
	EndIF
	GWL->(dbSetOrder(3))
	If !Empty(cDocTrp)

		aAdd(aDocTrp,GWE->GWE_FILIAL)
		aAdd(aDocTrp,GWE->GWE_FILDT)
		aAdd(aDocTrp,GWE->GWE_NRDT)
		aAdd(aDocTrp,GWE->GWE_SERDT)
		While !GWE->(Eof()) .And. cDocTrp == GWE->(GWE_FILIAL+GWE_FILDT+GWE_NRDT+GWE_SERDT) .And. lTodos
			// Procura todas as ocorrências do documento, independente da filial da ocorrência
			If GWL->(dbSeek(GWE->(GWE_FILIAL + GWE_EMISDC + GWE_CDTPDC + GWE_SERDC + GWE_NRDC)))
				lTemOcoInt := .F.
				While !GWL->(Eof())	.And. GWE->GWE_FILIAL	== GWL->GWL_FILDC;
										.And. GWE->GWE_NRDC	== GWL->GWL_NRDC;
										.And. GWE->GWE_EMISDC	== GWL->GWL_EMITDC;
										.And. GWE->GWE_SERDC	== GWL->GWL_SERDC;
										.And. GWE->GWE_CDTPDC== GWL->GWL_TPDC

					If GWD->(dbSeek(GWL->(GWL_FILIAL+GWL_NROCO)))
						If GWD->GWD_SIT != "3" // Reprovado
							if GWD->GWD_SIT != "2" .And. Posicione("GU5",1,xFilial("GU5") + GWD->GWD_CDTIPO,"GU5_INTTMS") == "2"//não aprovado ou pendente, integratms
								lTodos := .F.
								Exit
							Else
								If aScan(aGWD,{|x| x ==  GWD->(GWD_FILIAL+GWD_NROCO)}) == 0
									If GWD->GWD_SIT == "2" .And. GWD->GWD_SITTMS $ "2;3"  // aprovado, pendente integração
										aAdd(aGWD, GWD->(GWD_FILIAL+GWD_NROCO))
										lTemOcoInt := .T.
									ElseIf GWD->GWD_SITTMS == "4"
										lTemOcoInt := .T.
									EndIf
								Else
									lTemOcoInt := .T.
								EndIf
							EndIf
						EndIf
					Else
						lTodos := .F.
						Exit
					EndIf
					GWL->(dbSkip())
				EndDo
				If !lTemOcoInt // O documento possui ocorrencia, está aprovada e pendente a integração ou está integrada a ocorrência
					lTodos := .F.
					Exit
				EndIF
			Else
				lTodos := .F.
				Exit
			EndIf
			GWE->(dbSkip())
		EndDo
	Else
		lTodos := .F.
	EndIf
	RestArea(aAreaGWD)
	RestArea(aAreaGWL)
	RestArea(aAreaGWE)
	RestArea(aAreaGU5)

Return lTodos


/*/{Protheus.doc} GFE32REGET

@author siegklenes.beulke
@since 27/11/2013
@version 1.0

@description

Realiza a entrega dos documentos de carga relacionados à ocorrência posicionada
Baseado na função Processamento do Fonte GFEA117A

@example

aRet := GFE32REGET()

/*/

Function GFE32REGET(oModel,lDevTot)
	Local cErroMsg := ""
	Local aNrRoms := {}
	Local aDocsGW1 := {} // Posição dos registros a serem atualizados
	Local aTrechoGWU := {} // Posição dos registros a serem atualizados
	Local aAreaGWL
	Local aAreaGW1
	Local aAreaGU3
	Local nTrechoRec   := 0
	Local nPosTrecho   := 0
	Local nCountTrEn   := 0
	Local aGWL := {}
	Local cCdTrp := ""
	Local cDtOcor := ""
	Local cHrOcor := ""
	Local nI
	Default lDevTot := .F.

	dbSelectArea("GWL")
	aAreaGWL := GWL->(GetArea())
	GWL->(dbSetOrder(1))

	dbSelectArea("GW1")
	aAreaGW1 := GW1->(GetArea())
	GW1->(dbSetOrder(1))

	dbSelectArea("GU3")
	aAreaGU3 := GU3->(GetArea())
	GU3->(dbSetOrder(1))

	If oModel != Nil
		oModel:= oModel:GetModel("GFEA032_GWL")
		For nI := 1 to oModel:Length()
			If !oModel:IsDeleted(nI)
				aAdd(aGWL,{FwFldGet("GWL_FILDC",nI),FwFldGet("GWL_TPDC",nI),FwFldGet("GWL_EMITDC",nI),FwFldGet("GWL_SERDC",nI),FwFldGet("GWL_NRDC",nI)})
			EndIf
		Next nI
		cCdTrp := FwFldget("GWD_CDTRP")
		cDtOcor := FwFldget("GWD_DTOCOR")
		cHrOcor := FwFldget("GWD_HROCOR")
	Else
		If GWL->(dbSeek(GWD->(GWD_FILIAL+GWD_NROCO)))
			While !GWL->(Eof()) .And. GWD->(GWD_FILIAL+GWD_NROCO) == GWL->(GWL_FILIAL + GWL_NROCO)
				aAdd(aGWL, {GWL->GWL_FILDC,GWL->GWL_TPDC,GWL->GWL_EMITDC,GWL->GWL_SERDC,GWL->GWL_NRDC})
				GWL->(dbSkip())
			EndDo
		EndIf
		cCdTrp := GWD->GWD_CDTRP
		cDtOcor := GWD->GWD_DTOCOR
		cHrOcor := GWD->GWD_HROCOR
	EndIf

	If Len(aGWL) == 0
		cErroMsg += "Não existem Documentos de Carga relacionados à ocorrência"
	Else
		For nI := 1 to Len(aGWL)
			If GW1->( dbSeek(aGWL[nI][1] + aGWL[nI][2] + aGWL[nI][3] + aGWL[nI][4] + aGWL[nI][5]))

				nTrechoRec   := 0
				nPosTrecho   := 0
				nCountTrEn   := 0


					// Busca os trechos do documento de carga para atribuir a data e hora de entrega e marcar o documento de carga como entrege
					// A Data e Hora de entrega serão atribuidos nos trechos que:
					// 		a) O transportador do arquivo (GXL->GXL_CDTRP) for igual ao do trecho
					// 		b) O Transportador de faturamento do transportador do arquivo for igual ao do trecho
					//  	c) Também é possível buscar pela raiz do CNPJ, desconsiderando a filial
					// O Documento de Carga será entregue quando?
					//      a) For o último trecho
					dbSelectArea("GWU")
					GWU->( dbSetOrder(1) )
					If GWU->(dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC))
						While !GWU->( Eof() ) .And. ;
								GWU->GWU_FILIAL == GW1->GW1_FILIAL .And. ;
								GWU->GWU_CDTPDC == GW1->GW1_CDTPDC .And. ;
								GWU->GWU_EMISDC == GW1->GW1_EMISDC .And. ;
								GWU->GWU_SERDC  == GW1->GW1_SERDC  .And. ;
								GWU->GWU_NRDC   == GW1->GW1_NRDC

							// Caso um mesmo transportador atenda a mais de um trecho do documento
							If !Empty(GWU->GWU_DTENT)
								GWU->( dbSkip() )
								Loop
							EndIf

							// Soma os trechos que são de entregas ou não pagos
							If GWU->GWU_PAGAR == '1'
								nCountTrEn++
							EndIf

							If nTrechoRec == 0
								If AllTrim(GWU->GWU_CDTRP) == AllTrim(cCdTrp)
									nTrechoRec := GWU->( RecNo() )
									nPosTrecho := nCountTrEn
								Else
									If GU3->(dbSeek(xFilial("GU3") + cCdTrp))
										If AllTrim(GU3->GU3_CDEMFT) == AllTrim(GWU->GWU_CDTRP)
											nTrechoRec := GWU->( RecNo() )
											nPosTrecho := nCountTrEn
										EndIf
									EndIf
								EndIf
							EndIf

							dbSelectArea("GWU")
							GWU->( dbSkip() )
						EndDo
					EndIf

				If nTrechoRec == 0
					cErroMsg += AllTrim(GW1->GW1_SERDC) + '/' + AllTrim(GW1->GW1_NRDC) + " : Trecho não encontrado com transportador " + cCdTrp  + CRLF
				EndIf
				dbSelectArea("GWU")
				GWU->(dbGoTo(nTrechoRec))

				//Verificando se pode ser registrado uma entrega no Doc. Carga
				If GW1->GW1_SIT == "4" .Or. (!lDevTot .And. GW1->GW1_SIT == "6") .Or. (lDevTot .And. GW1->GW1_SIT == "5") .OR. (Empty(GWU->GWU_DTENT) .And. GW1->GW1_SIT == "5")// Se devolução total, pode ser entregue. // Se entrega normal, só vai registrar a entrega do trecho, mantendo a situação como retornado


					// Efetiva a alteração do trecho com a Data e Hora de entrega
					// Marca o Documento de Carga como entregue
					If nTrechoRec != 0

						If !GWU->( EoF() )

							If cDtOcor > Date()
								cErroMsg += AllTrim(GW1->GW1_SERDC) + '/' + AllTrim(GW1->GW1_NRDC) + " : A data de entrega da Ocorrência não pode ser maior que a data atual." + CRLF
								Loop
							Else
								If nPosTrecho == nCountTrEn
									//Armazena posição para atualização gw1
									aAdd(aDocsGW1,GW1->(RecNo()))
									//Armazena os romaneios afetados para atualização
									Aadd(aNrRoms, {GW1->GW1_FILIAL,GW1->GW1_NRROM})
								EndIf
								//Armazena posição para atualização gw1
								aAdd(aTrechoGWU,nTrechoRec)
							EndIf
						Else
							cErroMsg += AllTrim(GW1->GW1_SERDC) + '/' + AllTrim(GW1->GW1_NRDC) + " : Erro fatal ao encontrar trecho para entrega para o documento de carga." + CRLF
						EndIf
					EndIf

					Loop
				Else
					If !lDevTot
						cErroMsg += AllTrim(GW1->GW1_SERDC) + '/' + AllTrim(GW1->GW1_NRDC) + " : Documento de carga deve estar com a situação 4=Embarcado ou 6=Retornado, e com o trecho sem data de entrega." + CRLF
					Else
						cErroMsg += AllTrim(GW1->GW1_SERDC) + '/' + AllTrim(GW1->GW1_NRDC) + " : Documento de carga deve estar com a situação 4=Embarcado ou 5=Entregue." + CRLF
					EndIf
					Loop
				EndIf

			Else
				cErroMsg += AllTrim(aGWL[nI][4]) + '/' + AllTrim(aGWL[nI][5]) + " : Documento de carga inexistente." + CRLF
				Loop
			EndIf
		Next nI
	EndIf
	If Empty(cErroMsg)
		For nI := 1 to Len(aDocsGW1)
			// Altera o Documento de Carga para Entregue caso seja o último trecho
			GW1->(dbGoTo(aDocsGW1[nI]))
			If !GW1->(Eof())
				If lDevTot .And. GW1->GW1_SIT != "6"
					RecLock("GW1",.F.)
					GW1->GW1_SIT := "6"
					MsUnlock("GW1")
				ElseIf GW1->GW1_SIT != "6" .And. GW1->GW1_SIT != "5"
					RecLock("GW1",.F.)
					GW1->GW1_SIT := "5"
					MsUnlock("GW1")
				EndIf
				
			EndIf
		Next nI

		For nI := 1 to Len(aTrechoGWU)
			GWU->(dbGoTo(aTrechoGWU[nI]))
			If !GWU->(Eof())
				// Atribui a Data e Hora de entrega para o trecho
				RecLock("GWU",.F.)
					GWU->GWU_DTENT := cDtOcor
					GWU->GWU_HRENT := cHrOcor
				MSUnlock("GWU")
			EndIf
		Next nI

		If len(aNrRoms) > 0
			A117AtuSitRom(aNrRoms)
		EndIf
	EndIf
	RestArea(aAreaGWL)
	RestArea(aAreaGW1)
	RestArea(aAreaGU3)

Return cErroMsg



/*/{Protheus.doc} GFE032TMSINT

@author siegklenes.beulke
@since 29/11/2013
@version 1.0

@param cDocTrp,Char,chave do documento de transporte DT6->(DT6_FILIAL+DT6_FILDOC+DT6_DOC+DT6_SERIE)
@param lMan, Number, para automático é necessário estar declarado
					Private GFEResult := GFEViewProc():New()
					Private nCountErro := 0

@description

Verifica se é possível integrar a ocorrência Posicionada ou do documento de transporte passado por parâmetro
e integra com o TMS, atualizando a situação da integração

/*/
Function GFE032TMSINT(cDocTrp,lMan)
	Local lRet := .F.
	Local lOk := .F.
	Local aCab := {}
	Local aItens :={} // ocorrencias
	Local aNFAvaria := {} // documentos
	Local aDocTrp := {}
	Local aGWD := {}
	Local nPeso := 0
	Local nVolOri := 0
	Local aNF := {}
	Local aCols := {}
	Local nPesoNota := 0
	Local aErro := {}
	Local cMsg := ""
	Local nX
	Local cSeq := ""
	Local nSeq := 0
	Local dData
	Local cHora
	Local aAreaGWD := GWD->(GetArea())
	Local nAlt
	Local cMsgOco
	Default cDocTrp := ""
	Default lMan := .T. // Manual
	Private lMsErroAuto := .F.
	Private lAutoErrNoFile := .T.
	If Type("GFEResult") != "O"
		GFEResult := GFEViewProc():New()
		nCountErro := 0
	EndIf

	If Empty(cDocTrp) .And. !(GWD->GWD_SITTMS $ "2;3")// .And. GWD->GWD_SIT != "2"
		If !IsBlind()
			MsgInfo("Situação da Ocorrência não permite integração com o SIGATMS.","Aviso")
		EndIf
		Return .F.
	EndIf

	If GWD->GWD_SIT == "3"
		If !IsBlind()
			MsgInfo("Ocorrência Reprovadas não permite integração com o SIGATMS.","Aviso")
		EndIf
		Return .F.
	EndIf
	If GWD->GWD_SIT == "1"
		If !IsBlind()
			MsgInfo("Ocorrência Pendente não permite integração com o SIGATMS.","Aviso")
		EndIf
		Return .F.
	EndIf

	If !lMan
		GFEResult:Add("")
	EndIf
	dbSelectArea("GU5")
	GU5->(dbSetOrder(1))
	If GU5->(dbSeek(xFilial("GU5") + GWD->GWD_CDTIPO)) .Or. !Empty(cDocTrp)
		If GfeVerCmpo({"GU5_INTTMS"}) .And. SuperGetMv("MV_TMS2GFE", .F. , .F.) .And. (GU5->GU5_INTTMS == "2" .Or. !Empty(cDocTrp))
			If !A32DocAprov(@aDocTrp,@aGWD,cDocTrp)
				If !IsBlind()
					If Len(aDocTrp) == 0
						If (nCountErro > 0)
							GFEResult:AddErro("")
							GFEResult:AddErro(Replicate("-", 50))
						EndIf
						GFEResult:AddErro( "Não existe Documento de Transporte associado à Ocorrência." )
						nCountErro++
					Else
						If Empty(cDocTrp)
							If (nCountErro > 0)
								GFEResult:AddErro("")
								GFEResult:AddErro(Replicate("-", 50))
							EndIf
							GFEResult:AddErro(GWD->GWD_NROCO + " : poderá ser integrada ao SIGATMS quando todos os Documentos de Carga do Documento de Transporte " + AllTrim(aDocTrp[4]) + "/" + AllTrim(aDocTrp[3]) + " possuírem Ocorrências aprovadas no SIGAGFE.")
							nCountErro++
						Else
							If (nCountErro > 0)
								GFEResult:AddErro("")
								GFEResult:AddErro(Replicate("-", 50))
							EndIf
							GFEResult:Add(AllTrim(aDocTrp[4]) + "/" + AllTrim(aDocTrp[3]) + " : Não enviado.")
							GFEResult:AddErro(AllTrim(aDocTrp[4]) + "/" + AllTrim(aDocTrp[3]) + " : ocorrências não podem ser integradas no momento. Consulte as pendências do Documento de Transporte no Monitor de Integração SIGATMS X SIGAGFE para mais detalhes.")
							nCountErro++
						EndIf
					EndIf
				EndIf
			Else
				If Len(aGWD) > 0
					dbSelectArea("DUA")
					//-- Cabecalho da Ocorrencia
					AAdd(aCab,{"DUA_FILORI",Space(TamSx3("DUA_FILORI")[1]),Nil})
					AAdd(aCab,{"DUA_VIAGEM",Space(TamSx3("DUA_VIAGEM")[1]),Nil})
					dbSelectArea("GWD")
					GWD->(dbSetOrder(1))
					dbSelectArea("GU5")
					GU5->(dbSetOrder(1))
					dbSelectArea("GW8")
					GW8->(dbSetOrder(1))
					dbSelectArea("GW1")
					GW1->(dbSetOrder(1))
					dbSelectArea("GWL")
					GWL->(dbSetOrder(1))
					GWD->(dbSeek(aGWD[1]))
					dData := GWD->GWD_DTOCOR
					cHora := StrTran(GWD->GWD_HROCOR,":","")
					For nX := 2 to Len(aGWD) // Determina a melhor data hora da ocorrencia
						GWD->(dbSeek(aGWD[nX]))
						If GWD->GWD_DTOCOR == dData
							If StrTran(GWD->GWD_HROCOR,":","") > cHora
								cHora := StrTran(GWD->GWD_HROCOR,":","")
							EndIf
						ElseIf 	GWD->GWD_DTOCOR > dData
							dData := GWD->GWD_DTOCOR
							cHora := StrTran(GWD->GWD_HROCOR,":","")
						EndIf
					Next nX
					For nX := 1 to Len(aGWD)
						
						aSize(aItens,    0 )
						aSize(aNFAvaria, 0 )
						aSize(aNF,       0 )
												
						GWD->(dbSeek(aGWD[nX]))
						GU5->(dbSeek(xFilial("GU5") + GWD->GWD_CDTIPO))
						GWL->(dbSeek(GWD->(GWD_FILIAL+GWD_NROCO)))
						
						cMsgOco := 'Ocorrência: ' + IIF(Empty(GWL->GWL_FILIAL),'',GWL->GWL_FILIAL +'/') + GWL->GWL_NROCO +' Documentos de Transporte: '
						
						While !GWL->(Eof()) .And. GWD->(GWD_FILIAL+GWD_NROCO) == GWL->(GWL_FILIAL + GWL_NROCO)
							nPesoNota := 0
							GW8->(dbSeek(GWL->GWL_FILDC + GWL->GWL_TPDC + GWL->GWL_EMITDC + GWL->GWL_SERDC + GWL->GWL_NRDC))
							While !GW8->(Eof()) .And. GWL->GWL_FILDC + GWL->GWL_TPDC + GWL->GWL_EMITDC + GWL->GWL_SERDC + GWL->GWL_NRDC == GW8->GW8_FILIAL + GW8->GW8_CDTPDC + GW8->GW8_EMISDC + GW8->GW8_SERDC + GW8->GW8_NRDC
								nPesoNota += GW8->GW8_PESOR
								GW8->(dbSkip())
							EndDo
							nPeso += nPesoNota
							If GW1->(dbSeek(GWL->GWL_FILDC + GWL->GWL_TPDC + GWL->GWL_EMITDC + GWL->GWL_SERDC + GWL->GWL_NRDC))
								nVolOri += GW1->GW1_QTVOL
								//aNF -> {DTC->DTC_NUMNFC,(DTC->DTC_PESO/DTC->DTC_QTDVOL)}
								aAdd(aNf,{GW1->GW1_NRDC, (nPesoNota/GW1->GW1_QTVOL)})
								//aCols -> {DV4->DV4_NUMNFC,DV4->DV4_SERNFC,nQtdVol,DV4->DV4_QTDPND ,.F.}
								aAdd(aCols,{GW1->GW1_NRDC,GW1->GW1_SERDC,GWD->GWD_QTDVOL,GWD->GWD_QTDVOL,.F.})
							EndIf
							dbSelectArea("GWE")
							GWE->(dbSetOrder(1))
							GWE->(dbSeek(GWL->GWL_FILDC + GWL->GWL_TPDC + GWL->GWL_EMITDC + GWL->GWL_SERDC + GWL->GWL_NRDC))
							
							nAlt := ASCAN(aItens,{|X| AllTrim(X[06,02]) == AllTrim(GU5->GU5_OCOTMS) .AND.;
													  AllTrim(X[08,02]) == AllTrim(GWE->GWE_FILDT)  .AND.;
													  AllTrim(X[09,02]) == AllTrim(GWE->GWE_NRDT)   .AND.;
													  AllTrim(X[10,02]) == AllTrim(GWE->GWE_SERDT)})
							
							if nAlt == 0 	
								//-- Itens da Ocorrencia
								nSeq++
								cSeq := StrZero(nSeq,TamSx3("DUA_SEQOCO")[1])
								AAdd(aItens,{ ;
									{"DUA_FILIAL",GWD->GWD_FILIAL,Nil},;
									{"DUA_FILOCO",GWD->GWD_FILIAL,Nil},;
									{"DUA_SEQOCO",cSeq,Nil},;
									{"DUA_DATOCO",dData ,Nil},;
									{"DUA_HOROCO",cHora ,Nil},;
									{"DUA_CODOCO",GU5->GU5_OCOTMS ,Nil},;
									{"DUA_MOTIVO",Posicione("GU6",1,xFilial("GU6") + GWD->GWD_CDMOT,"GU6_DESC") ,Nil},;
									{"DUA_FILDOC",GWE->GWE_FILDT ,Nil},;
									{"DUA_DOC"   ,GWE->GWE_NRDT ,Nil},;
									{"DUA_SERIE" ,GWE->GWE_SERDT ,Nil},;
									{"DUA_QTDOCO",GW1->GW1_QTVOL ,Nil},;
									{"DUA_PESO"  ,nPesoNota ,Nil},;
									{"DUA_PESOCO",nPesoNota ,Nil},;
									{"DUA_CHVEXT",GWD->GWD_FILIAL + ";" + GWD->GWD_NROCO ,Nil},;
									{"DUA_ORIGEM","SIGAGFE" ,Nil}})
							Else
								aItens[nAlt,11,2] := aItens[nAlt,11,2] + GW1->GW1_QTVOL  
								aItens[nAlt,12,2] := aItens[nAlt,12,2] + nPesoNota  
								aItens[nAlt,13,2] := aItens[nAlt,13,2] + nPesoNota  
							EndIf
	
							GWL->(dbSkip())
						EndDo
	
						dbSelectArea("DT2")
						DT2->(DbSetOrder(1))
						DT2->(dbSeek(xFilial("DT2") + GU5->GU5_OCOTMS))
	
						if DT2->DT2_TIPOCO == "06" // Conforme instrução da Katia Bianch / Somente Tipo ocorrencia == "06"
							aAdd(aNFAvaria,{aDocTrp[2]+aDocTrp[3]+aDocTrp[4],;
											aCols,;
											aNF,;
											DT2->DT2_CODOCO,;
											DT2->DT2_TIPPND,;
											AllTrim(Str(Val(cSeq)))})
						EndIf
	
						MsAguarde( {|| MsExecAuto( {|a,b,c,d,e| TMSA360(a,b,c,d,e)}, aCab, aItens, aNFAvaria, 3, {} ) }, 'Aguarde, enviando ao TMS...' )
						//Default nOperacao = 3 // inserção
						 //TODO determinar erro somente se não existir um DUA (chave ext e chave documento transporte)
						If lMsErroAuto
							aErro := GetAutoGrLog()
							cMsg := ""
		
							For nX := 1 To Len(aErro)
								cMsg += aErro[nX] + CRLF
							Next nX
							dbSelectArea("DUA")
							DUA->(dbSetOrder(4))
							lMsErroAuto := .T.
							RecLock("GWD",.F.)
							DUA->(dbSeek(xFilial("DUA")+aDocTrp[2]+aDocTrp[3]+aDocTrp[4]))
							While !DUA->(Eof()) .And. DUA->(DUA_FILIAL+DUA_FILDOC+DUA_DOC+DUA_SERIE) == xFilial("DUA")+aDocTrp[2]+aDocTrp[3]+aDocTrp[4]
								If AllTrim(DUA->DUA_CHVEXT) == AllTrim(GWD->GWD_FILIAL + ";" + GWD->GWD_NROCO)
									lMsErroAuto := .F.
									lOk := .T.
								EndIf
								DUA->(dbSkip())
							EndDo
							If !lMsErroAuto
								GWD->GWD_SITTMS := "4"
							Else
								GWD->GWD_SITTMS := "3"
							EndIf
							GWD->GWD_MOTTMS := cMsg
							MSUnlock("GWD")
							If !IsBlind()
								If lOk
									GFEResult:Add(cMsgOco + AllTrim(aDocTrp[4]) + "/" + AllTrim(aDocTrp[3]) + " : Integrado.")
								Else
									GFEResult:Add(cMsgOco + AllTrim(aDocTrp[4]) + "/" + AllTrim(aDocTrp[3]) + " : Não Integrado.")
									If (nCountErro > 0)
										GFEResult:AddErro("")
										GFEResult:AddErro(Replicate("-", 50))
									EndIf
									GFEResult:AddErro(cMsgOco + AllTrim(aDocTrp[4]) + "/" + AllTrim(aDocTrp[3]) + " : Informações do SIGATMS.")
									GFEResult:AddErro(cMsg,2)
									nCountErro++
								EndIf
							EndIf
						Else
							dbSelectArea("GWD")
							RecLock("GWD",.F.)
							GWD->GWD_SITTMS := "4"
							GWD->GWD_MOTTMS := "Integração realizado com sucesso"
							GWD->GWD_DTTMS := Date()
							MSUnlock("GWD")
							lRet := .T.
							If !IsBlind()
								GFEResult:Add(cMsgOco + AllTrim( aDocTrp[4]) + "/" + AllTrim(aDocTrp[3]) + " : Integrado.")
							EndIf
						EndIf
					Next nX
				Else
					GFEResult:Add("Registros já integrados ou nenhum registro para ser integrado.")
				EndIf
			EndIf
		EndIf
	EndIf
	RestArea(aAreaGWD)
	
	If lMan // Se for manual, mostra aqui, se for automatico, a rotina chamadora mostra o resultado
		GFEResult:Show("Integração", "Documentos", "Informações", "Um ou mais documentos possuem alertas ou não foram integrados. Clique em 'Informações' para mais detalhes.")
	EndIf

Return lRet
//Uso do dicionário gatilho gwd_cdtipo 005
Function GFE32TPMOT(cCDTipo,cCDMot)
	dbSelectArea("GU5")
	dbSelectArea("GU4")
	If Posicione("GU5",1,xFilial("GU5") + cCDTipo,"GU5_INTTMS") == "2"
		cCDMot := Posicione("GU4",2,xFilial("GU4") + cCDTipo,"GU4_CDMOT")
	EndIf
Return cCDMot

Static Function GFEA32REL(lMesmo)

	Local aRom := {}
	Local cValue := FWFldGet("GWD_CDTRP")
	Local nRecno
	
	//Indica se o próprio documento de carga que está sendo utilizado 
	//como base para pesquisa também será trazido na consulta
	Default lMesmo := .F. 
	
	nRecno := Iif(lMesmo,0,GW1->(Recno()))

	 BeginSql Alias 'QryGW1'
		Select
			GW1.GW1_FILIAL, GW1.GW1_NRDC, GW1.GW1_CDTPDC, GW1.GW1_SERDC, GW1.GW1_EMISDC, GW1.GW1_NRROM, GWU.GWU_SEQ, GWU.GWU_DTENT, GW1.GW1_QTVOL, GW1.GW1_CDDEST
		From
			%table:GW1% GW1, %table:GWU% GWU
		Where
			GW1.GW1_FILIAL  = %xFilial:GW1% And
			GW1.GW1_NRROM   = %exp:GW1->GW1_NRROM% And
			GW1.R_E_C_N_O_ != %exp:nRecno% AND
			 GWU.GWU_FILIAL  = %xFilial:GWU% And
			 GWU.GWU_CDTPDC  = GW1.GW1_CDTPDC AND
			 GWU.GWU_EMISDC  = GW1.GW1_EMISDC AND
			 GWU.GWU_SERDC   = GW1.GW1_SERDC AND
			 GWU.GWU_NRDC    = GW1.GW1_NRDC AND
			 GWU.GWU_CDTRP   = %exp:cValue% and
			GW1.%NotDel% AND
			GWU.%NotDel%
	EndSql

	QryGW1->( dbGotop() )
	While QryGW1->( !Eof() )

		aAdd(aRom, {QryGW1->(GW1_FILIAL), QryGW1->(GW1_CDTPDC), QryGW1->(GW1_EMISDC), QryGW1->(GW1_SERDC), QryGW1->(GW1_NRDC), QryGW1->(GWU_SEQ), QryGW1->(GWU_DTENT), QryGW1->(GW1_QTVOL), QryGW1->(GW1_CDDEST)})
		QryGW1->( dbSkip() )

	EndDo
	QryGW1->( dbCloseArea( ) )

	If ExistBlock("GFEA0328") .And. Len(arom) > 0
		aRom := ExecBlock("GFEA0328",.F.,.F.,{aRom,len(arom[1])})
	EndIf	

Return aRom

Static Function GFEA32CAL()
	Local cValue 		:= FWFldGet("GWD_CDTRP")
	Local cSelect		:= ""
	Local lCpoSrGW1	:= GfeVerCmpo({"GW1_SDOC"})
	
	If lCpoSrGW1
		cSelect := "%GWH.GWH_NRCALC, GW1.GW1_NRDC, GW1.GW1_FILIAL, GW1.GW1_CDTPDC, GW1.GW1_EMISDC, GW1.GW1_SERDC, GWU.GWU_SEQ, GWU.GWU_DTENT, GW1.GW1_QTVOL, GW1.GW1_CDDEST, GW1.GW1_SDOC%"
	Else 
		cSelect := "%GWH.GWH_NRCALC, GW1.GW1_NRDC, GW1.GW1_FILIAL, GW1.GW1_CDTPDC, GW1.GW1_EMISDC, GW1.GW1_SERDC, GWU.GWU_SEQ, GWU.GWU_DTENT, GW1.GW1_QTVOL, GW1.GW1_CDDEST%"
	Endif

	dbSelectArea("GWF")
	GWF->( dbSetOrder(1) )
	If GWF->( dbSeek(xFilial("GWF") + GWH->GWH_NRCALC ) )

		IF GWF->GWF_TPCALC == '1'

			BeginSql Alias 'QryGWH'
			Select
				%exp:cSelect%
			From
				%table:GWH% GWH, %table:GW1% GW1, %table:GWU% GWU
			Where
				GWH.GWH_FILIAL = %xFilial:GWH% And
				GWH.GWH_NRCALC = %exp:GWH->GWH_NRCALC% And
				GWH.R_E_C_N_O_ != %exp:GWH->(recno())% And
				GW1.GW1_FILIAL  = %xFilial:GW1% And
				GW1.GW1_CDTPDC  = GWH.GWH_CDTPDC AND
				GW1.GW1_EMISDC  = GWH.GWH_EMISDC AND
				GW1.GW1_SERDC   = GWH.GWH_SERDC AND
				GW1.GW1_NRDC    = GWH.GWH_NRDC AND
				GWU.GWU_FILIAL  = %xFilial:GWU% And
				GWU.GWU_CDTPDC  = GW1.GW1_CDTPDC AND
				GWU.GWU_EMISDC  = GW1.GW1_EMISDC AND
				GWU.GWU_SERDC   = GW1.GW1_SERDC AND
				GWU.GWU_NRDC    = GW1.GW1_NRDC AND
				GWU.GWU_CDTRP   = %exp:cValue% AND
				GWH.%NotDel% AND
				GWU.%NotDel% AND
				GW1.%NotDel%
			EndSql

			QryGWH->( dbGotop() )
			While QryGWH->( !Eof() )

				aAdd(aCalc,{QryGWH->(GW1_FILIAL), QryGWH->(GW1_CDTPDC), QryGWH->(GW1_EMISDC), QryGWH->(GW1_SERDC), QryGWH->(GW1_NRDC), QryGWH->(GWU_SEQ), QryGWH->(GWU_DTENT), QryGWH->(GW1_QTVOL), QryGWH->(GW1_CDDEST),If(lCpoSrGW1,QryGWH->(GW1_SDOC),"")})

				QryGWH->( dbSkip() )
			EndDo
			QryGWH->( dbCloseArea( ) )
			
			If ExistBlock("GFEA0328") .And. Len(aCalc)
				aCalc := ExecBlock("GFEA0328",.F.,.F.,{aCalc,Len(aCalc[1])})
			EndIf				

		EndIf
	EndIf
Return aCalc

// Utilizado para Ocorrências de Serviço
// Agrupa as Notas Fiscais para que o cálculo do frete seja realizado pela GFEXFUNB - GFECLCFRT
// Lógica retirada da GFE050CALC
Static Function criaTabTemp(lApraut)
	Local cCdTransp
	Local cCdPrest

	dbSelectArea("GWN")
	GWN->( dbSetOrder(1) )
	If GWN->( dbSeek(xFilial("GW1") + GW1->GW1_NRROM) )

		if lApraut

			cCdTransp := FwFldGet('GWD_CDTRP')
			cCdPrest  := FwFldGet('GWD_CDTRP')

			dbSelectArea('GU5')
			dbSetOrder(01)
			If dbSeek(xFilial('GU5')+FwFldGet('GWD_CDTIPO'))
					If GU5->GU5_TPCALC == "3" .And. GfeVerCmpo({"GU5_PRESTS"}) .And. GU5->GU5_PRESTS == "1";
						.And. GfeVerCmpo({"GU5_TABFRE"}) .And. GU5->GU5_TABFRE == "2"

							 cCdPrest := FwFldGet('GWD_PRESTS')
							 lPrestServ := .T.
				 EndIf
			EndIf

			if aScan(aAgrFrt,{|x| x[1] == FwFldGet('GWD_NROCO') }) = 0

				aAdd(aAgrFrt, {;
					FwFldGet('GWD_NROCO'),; //Numero do Agrupador
					cCdPrest,; //Transportador
					GWN->GWN_CDTPVC,; //Tipo de Veículo
					GWN->GWN_CDCLFR,; // Classificação de Frete
					GWN->GWN_CDTPOP,; // Tipo de Operação
					GWN->GWN_DISTAN,; //Distancia Percorrida
					"",;
					"",;
					"0"})
			Endif
		Else

			cCdTransp := GWD->GWD_CDTRP
			cCdPrest  := GWD->GWD_CDTRP

			dbSelectArea('GU5')
			dbSetOrder(01)
			If dbSeek(xFilial('GU5')+GWD->GWD_CDTIPO)
					If GU5->GU5_TPCALC == "3" .And. GfeVerCmpo({"GU5_PRESTS"}) .And. GU5->GU5_PRESTS == "1";
						.And. GfeVerCmpo({"GU5_TABFRE"}) .And. GU5->GU5_TABFRE == "2"

							 cCdPrest := GWD->GWD_PRESTS
							 lPrestServ := .T.

				 EndIf
			EndIf

			if aScan(aAgrFrt,{|x| x[1] == GWD->GWD_NROCO }) = 0
				aAdd(aAgrFrt, {;
					GWD->GWD_NROCO,; //Numero do Agrupador
					cCdPrest,; //Transportador
					GWN->GWN_CDTPVC,; //Tipo de Veículo
					GWN->GWN_CDCLFR,; // Classificação de Frete
					GWN->GWN_CDTPOP,; // Tipo de Operação
					GWN->GWN_DISTAN,; //Distancia Percorrida
					"",;
					"",;
					"0"})

			Endif
		Endif
	EndIf

	// Obtem a quantidade de unitizadores (embalagens) do documento de carga
	nQtdeUnit := 0

	dbSelectArea("GWB")
	GWB->( dbSetOrder(2) )
	GWB->( dbSeek(xFilial("GWB") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )
	While !GWB->( Eof() ) .And. GWB->GWB_FILIAL == xFilial("GWB") .And. GWB->GWB_CDTPDC == GW1->GW1_CDTPDC .And. ;
		  GWB->GWB_EMISDC == GW1->GW1_EMISDC .And. GWB->GWB_SERDC  == GW1->GW1_SERDC .And. GWB->GWB_NRDC   == GW1->GW1_NRDC

		nQtdeUnit += GWB->GWB_QTDE

		GWB->( dbSkip() )
	EndDo

	aAdd(aDocCarg, {;
		GW1->GW1_EMISDC,; //Emitente do Documento
		GW1->GW1_SERDC ,; //Serie do Documento
		GW1->GW1_NRDC  ,; //Numero do Documento
		GW1->GW1_CDTPDC,; //Tipo do Documento
		GW1->GW1_CDREM ,; //Remetente do Documento
		GW1->GW1_CDDEST,; //Destinatario do Documento
		GW1->GW1_ENTEND,; //Endereco de Entrega
		GW1->GW1_ENTBAI,; //Bairro de entrega
		GW1->GW1_ENTNRC,; //Cidade de Entrega
		GW1->GW1_ENTCEP,; //CEP de Entrega
		GW1->GW1_NRREG ,; //Região de destino
		GW1->GW1_TPFRET,; //Tipo de Frete
		GW1->GW1_ICMSDC,; //ICMS?
		GW1->GW1_USO   ,; //Finalidade da mercadoria
		GW1->GW1_CARREG,; //Número do carregamento
		if(lApraut,FwFldGet('GWD_NROCO'),GWD->GWD_NROCO) ,; //Numero do Agrupador
		If(nQtdeUnit > 0, nQtdeUnit, GW1->GW1_QTVOL); //Quantidade de Unitizadores ou qtde de volumes do documento de carga
	})

	dbSelectArea("GWU")
	GWU->( dbSetOrder(1) )
	GWU->( dbSeek(xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )
	While !GWU->( Eof() ) .And. GWU->GWU_FILIAL == xFilial("GWU") .And. GWU->GWU_CDTPDC == GW1->GW1_CDTPDC .And. ;
		  GWU->GWU_EMISDC == GW1->GW1_EMISDC .And. GWU->GWU_SERDC == GW1->GW1_SERDC .And. ;
		  GWU->GWU_NRDC == GW1->GW1_NRDC

		aAdd(aTrchDoc, {;
			GWU->GWU_EMISDC,; // Emitente do Documento
			GWU->GWU_SERDC ,; // Serie do Documento
			GWU->GWU_NRDC  ,; // Numero do Documento
			GWU->GWU_CDTPDC,; // Tipo do Documento
			GWU->GWU_SEQ   ,; // Sequencia do Trecho
			if(GWU->GWU_CDTRP == cCdTransp,cCdPrest,GWU->GWU_CDTRP),; // Transportador do Trecho
			GWU->GWU_NRCIDD,; // Cidade Destino
			GWU->GWU_CDTPVC,; // Tipo de Veiculo do Trecho
			GWU->GWU_PAGAR;   // Trecho pago ou não?
		})

		GWU->( dbSkip() )
	EndDo

	dbSelectArea("GW8")
	GW8->( dbSetOrder(1) )
	GW8->( dbSeek(xFilial("GW8") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )
	While !GW8->( Eof() ) .And. GW8->GW8_FILIAL == xFilial("GW8") .And. GW8->GW8_CDTPDC == GW1->GW1_CDTPDC .And. ;
		  GW8->GW8_EMISDC == GW1->GW1_EMISDC .And. GW8->GW8_SERDC == GW1->GW1_SERDC .And. GW8->GW8_NRDC == GW1->GW1_NRDC

		aAdd(aItDoc, {;
			GW8->GW8_EMISDC,; // Emitente do Documento
			GW8->GW8_SERDC ,; // Serie do Documento
			GW8->GW8_NRDC  ,; // Numero do Documento
			GW8->GW8_CDTPDC,; // Tipo do Documento
			GW8->GW8_ITEM  ,; // Item
			GW8->GW8_CDCLFR,; // ClassIficacao de Frete
			GW8->GW8_TPITEM,; // ClassIficacao de Frete
			GW8->GW8_QTDE  ,; // Quantidade do Item
			GW8->GW8_PESOR ,; // Peso do Item
			GW8->GW8_PESOC ,; // Peso Cubado
			GW8->GW8_QTDALT,; // Quantidade/Peso Alternativo
			GW8->GW8_VALOR ,; // Valor do Item
			GW8->GW8_VOLUME,; // Volume ocupado (m3)
			GW8->GW8_TRIBP ;   // Frete tributado PIS
		})

		GW8->( dbSkip() )
	EndDo

Return .T.

/* Campo GWD_PREST será habilitado somente se o tipo de ocorrência for de Serviço
	e estiver habilitado para permitir outro Prestador de Serviço */
Function GFE032PSER()
	Local lRet := .F.

	dbSelectArea('GU5')
	dbSetOrder(01)
	If dbSeek(xFilial('GU5')+M->GWD_CDTIPO)
			If GU5->GU5_TPCALC == "3" .And. GfeVerCmpo({"GU5_PRESTS"}) .And. GU5->GU5_PRESTS == "1"
				lRet := .T.
		 EndIf
	//else

	EndIf

Return lRet

Static Function GFE032TRAN(cNrCalc, cTransp, cCdTipo)
// Quando o prestador de serviço for informado, o transportador do cálculo e dos movimentos contábeis serão alterados

	dbSelectArea("GWF")
	dbSetOrder(01)
	If dbSeek(xFilial("GWF")+cNrCalc)

		dbSelectArea("GWH")
		dbSetOrder(01)
		dbSeek(xFilial("GWH")+cNrCalc)
		While !Eof() .AND. GWH->GWH_FILIAL == xFilial("GWH") .and. GWH->GWH_NRCALC == cNrCalc

			dbSelectArea("GWM")
			dbSetOrder(02)
			If dbSeek(GWH->GWH_FILIAL + GWH->GWH_CDTPDC + GWH->GWH_EMISDC + GWH->GWH_SERDC + GWH->GWH_NRDC)
				While !GWM->(Eof()) .And. GWM->(GWM_FILIAL+GWM_CDTPDC+GWM_EMISDC+GWM_SERDC+GWM_NRDC) == GWH->GWH_FILIAL + GWH->GWH_CDTPDC + GWH->GWH_EMISDC + GWH->GWH_SERDC + GWH->GWH_NRDC
					If GWM->GWM_NRDOC == cNrCalc .And. GWM->GWM_TPDOC == '1'
						RecLock( "GWM", .F. )
							GWM->GWM_CDTRP := cTransp
						MsUnlock()
					EndIf
					GWM->(dbskip())	
				EndDo
			EndIf
			dbSelectArea("GWH")
			dbSkip()
		EndDo

		dbSelectArea("GWA")
		dbSetOrder(03)
		If dbSeek(xFilial("GWA")+'1'+cNrCalc)
			While !GWA->(Eof()) .And. GWA->(GWA_FILIAL+GWA_TPDOC+GWA_NRDOC) == xFilial("GWA")+'1'+cNrCalc
				RecLock( "GWA", .F. )
					GWA->GWA_CDEMIT := cTransp
				MsUnlock()
				GWA->(dbSkip())
			EndDo
		EndIf

		RecLock( "GWF", .F. )
			GWF->GWF_TRANSP := cTransp
		MsUnlock()
	EndIf

Return .T.

/*/{Protheus.doc} GFEA032PTO

Retorna o numero de uma ocorrência pendente para o ponto de controle

@author siegklenes.beulke
@since 08/09/2014
@version 1.0
@param cFil, Char, Filial da ocorrência para comparação
@param cNrOco, Char, Número da ocorrência para comparação
@param cNrMov, Char, Movimentação
@param cCdPtCt, Char, Ponto de controle
@example If !Empty(GFEA032PTO(,,"00000001","ENTRADA       "))
			//ponto já tem ocorrencia pendente
		  endif
/*/
Function GFEA032PTO(cNrOco,cNrMov,cCdPtCt)
	Local aAreaGWD
	Local cFil := xFilial("GWD")
	Default cNrOco := ""

	If !Empty(cNrMov) .And. !Empty(cCdPtCt)

		DbSelectArea("GWD")
		aAreaGWD := GWD->(GetArea())
		GWD->(dbSetOrder(3))
		GWD->(dbSeek(cFil+cNrMov+cCdPtCt))

		While !GWD->(Eof()) .And. GWD->GWD_FILIAL == cFil .And. GWD->GWD_NRMOV == cNrMov .And. GWD->GWD_CDPTCT == cCdPtCt
			If GWD->GWD_NROCO != cNrOco .And. GWD->GWD_SIT == "1"
				Return GWD->GWD_NROCO
			EndIf
			GWD->(dbSkip())
		EndDo
		RestArea(aAreaGWD)
	EndIf
Return ""
//Validação da ocorrência retroativa
Function GFEA32VCO(oModelGWL,lTodos,cNrOco,cCdTrp,cCdTipo,dDtOcor,cHrOcor,cOrigem)

Local nX //Loop
Local nI
Local nF
Local cTpCalcOco
Local lCmpExist := .F.
Local cMsg := ""
Default lTodos := .F.
Default cNrOco := FwFldGet("GWD_NROCO")
Default cCdTrp := FwFldGet("GWD_CDTRP")
Default cCdTipo := FwFldGet("GWD_CDTIPO")
Default dDtOcor := FwFldGet("GWD_DTOCOR")
Default cHrOcor := FwFldGet("GWD_HROCOR")
Default cOrigem := FwFldGet("GWD_ORIGEM")

nI := If(lTodos,1, oModelGWL:GetLine()) // Inicio
nF := If(lTodos,oModelGWL:Length(), oModelGWL:GetLine()) // Fim

dbSelectArea("GWD")
GWD->( dbSetOrder(1) )

dbSelectArea("GU5")
GU5->( dbSetOrder(1) )

dbSelectArea("GWL")
GWL->( dbSetOrder(2) )

dbSelectArea("GU3")
GU3->( dbSetOrder(1) )
lCmpExist := GfeVerCmpo({"GU3_OCORET"})

For nX := nI to Nf
	
	If !oModelGWL:IsDeleted(nX) .And. GWL->( dbSeek(xFilial("GWL")+ oModelGWL:GetValue('GWL_NRDC',nX)+oModelGWL:GetValue('GWL_FILDC',nX)+ oModelGWL:GetValue('GWL_EMITDC',nX) + oModelGWL:GetValue('GWL_SERDC',nX) + oModelGWL:GetValue('GWL_TPDC',nX)) )
		
			While !GWL->( Eof() ) .And. GWL->GWL_FILIAL == xFilial("GWL") .AND. GWL->GWL_NRDC == oModelGWL:GetValue('GWL_NRDC',nX);
						                        .AND. GWL->GWL_FILDC == oModelGWL:GetValue('GWL_FILDC',nX) .AND. GWL->GWL_EMITDC == oModelGWL:GetValue('GWL_EMITDC',nX);
						                        .AND. GWL->GWL_SERDC == oModelGWL:GetValue('GWL_SERDC',nX) .AND. GWL->GWL_TPDC == oModelGWL:GetValue('GWL_TPDC',nX)
				If GWL->GWL_NROCO != cNrOco
					If GWD->( dbSeek(xFilial("GWD") + GWL->GWL_NROCO) ) .And. cCdTrp == GWD->GWD_CDTRP
						If GWD->GWD_SIT <> "3"
							If GU5->( dbSeek(xFilial("GU5") + GWD->GWD_CDTIPO) )
								cTpCalcOco := GU5->GU5_TPCALC
								If GU5->( dbSeek(xFilial("GU5") + cCdTipo) )
									If GU5->GU5_TPCALC == "2" .And. cTpCalcOco == "2"
										GFEMsgErro("Documento " + GWL->GWL_NRDC + " relacionado a outra ocorrencia de devolução : " + GWD->GWD_NROCO)  //
										Return .F.
									Else
										If lCmpExist //Novo campo existe
											GU3->(dbSeek(xFilial("GU3")+GWD->GWD_CDTRP))
											If GU3->GU3_OCORET == "1" .Or. Empty(GU3->GU3_OCORET)
												cTpValid := SuperGetMv("MV_GFEOCO",.F.,"1")
												If Empty(cTpValid)
													cTpValid := "1" // Não permite ocorrência com data retroativa
												EndIf
											Else
												Do Case
													Case GU3->GU3_OCORET == "2"
														cTpValid := "1" // Não permite ocorrência com data retroativa
													Case GU3->GU3_OCORET == "3"
														cTpValid := "2" // Permite ocorrência com data retroativa para ocorrência EDI
													Case GU3->GU3_OCORET == "4"
														cTpValid := "3" // Sempre Permite
													OtherWise
														cTpValid := "1"
												EndCase
											EndIf
											If cTpValid == "3"
												GWL->(DbSkip())
												Loop
											Else
												If cTpValid == "1" .Or. (cTpValid == "2" .And. (cOrigem == "2" .Or. Empty(cOrigem)))
													If	(GWD->GWD_DTOCOR > dDtOcor) .Or. (GWD->GWD_DTOCOR == dDtOcor .and. AllTrim(StrTran(GWD->GWD_HROCOR,":","")) > AllTrim(StrTran(cHrOcor,":","")))
														cMsg := "Conforme " + If(GU3->GU3_OCORET == "1" .Or. Empty(GU3->GU3_OCORET),"parâmetro do módulo","transportador") + ", não é permitido a inserção de ocorrência com data retroativa a última para o documento de carga " + AllTrim(GWL->GWL_NRDC)  + ". Ocorrência " + GWD->GWD_NROCO + "."
													EndIf
												EndIf
											EndIf
										Else
											If GWD->GWD_DTOCOR > dDtOcor
												GFEMsgErro(STR0041)  //"Data de ocorrencia invalida"
												Return .F.
											ElseIf GWD->GWD_DTOCOR == dDtOcor .and. AllTrim(StrTran(GWD->GWD_HROCOR,":","")) > AllTrim(StrTran(cHrOcor,":",""))
												GFEMsgErro(STR0042)  //"Hora de ocorrencia invalida"
												Return .F.
											EndIf
										EndIf							
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
				GWL->(DbSkip())
			EndDo
		EndIf
Next nX
If !Empty(cMsg)
	GFEMsgErro(cMsg)
EndIf
Return Empty(cMsg)

Function GFE32VLRAT(cFil,cNumOcor,lApraut,oModel,cNumCalc)
Local nValorRet := 0
Local cQuery := ""
Local cAlGen := GetNextAlias()
Local oModelGWD
Local oModelGWL
Local cTrp     
Local cFils
Local cNrDcs 
Local cEmisDcs
Local cSerDcs 
Local cCdTpDcs
Local aTemp
Local cCampo
Local cCriRat := SuperGetMv("MV_CRIRAT",.F.,"1")
Local aCampo := {"GWM_VLFRET","GWM_VLFRE1","GWM_VLFRE3","GWM_VLFRE2"}

	If Empty(cCriRat) .Or. !(cCriRat $ "1234")
		cCriRat := "1"
	EndIf
	
	cCampo := aCampo[Val(cCriRat)]

	If lApraut
		oModelGWD := oModel:GetModel("GFEA032_GWD")
		oModelGWL := oModel:GetModel("GFEA032_GWL")
		cTrp      := oModelGWD:GetValue("GWD_CDTRP")
		
		aTemp := MDGrdtoArr(oModelGWL,"GWL_NRDC,GWL_FILDC,GWL_EMITDC,GWL_SERDC,GWL_TPDC")
		
		cNrDcs  := MDArrSqlIn(aTemp,"GWL_NRDC")
		cFils   := MDArrSqlIn(aTemp,"GWL_FILDC")
		cEmisDcs:= MDArrSqlIn(aTemp,"GWL_EMITDC")
		cSerDcs := MDArrSqlIn(aTemp,"GWL_SERDC")
		cCdTpDcs:= MDArrSqlIn(aTemp,"GWL_TPDC")
		
		cQuery := "select Sum(" + cCampo + ") VALOR from " + RetSqlName("GWM") + " GWM    "
		cQuery += "inner join " + RetSqlName("GWF") + " GWF                               "
		cQuery += "on GWF_FILIAL = GWM_FILIAL                          "
		cQuery += "   AND GWM_NRDOC = GWF_NRCALC                       "
		cQuery += "   AND GWF_TPCALC IN ('1','6')                      "
		cQuery += "   AND GWM_TPDOC = '1'                              "
		cQuery += "   AND GWF_TRANSP = GWM_CDTRP                       "
		cQuery += "   AND GWF.D_E_L_E_T_ = ''                          "
		cQuery += "   AND GWM.D_E_L_E_T_ = ''                          "
		cQuery += "WHERE GWF_TRANSP = '" + cTrp +"'                    "
		cQuery += "   AND GWM_FILIAL IN (" + cFils + ")                "
		cQuery += "   AND GWM_NRDC   IN (" + cNrDcs + ")               "
		cQuery += "   AND GWM_EMISDC IN (" + cEmisDcs + ")             "
		cQuery += "   AND GWM_SERDC  IN (" + cSerDcs + ")              "
		cQuery += "   AND GWM_CDTPDC IN (" + cCdTpDcs + ")             "
		cQuery += "   AND GWF_NRCALC = '" + cNumCalc + "'              "
	Else
		cQuery := "select Sum(" + cCampo + ") VALOR from " + RetSqlName("GWM") + " GWM    "
		cQuery += "inner join " + RetSqlName("GWL") + " GWL                               "
		cQuery += "on GWL_FILIAL	= '" + cFil + "'                      "
		cQuery += "   AND GWM_NRDC   = GWL_NRDC                        "
		cQuery += "   AND GWM_FILIAL = GWL_FILDC                       "
		cQuery += "   AND GWM_EMISDC = GWL_EMITDC                      "
		cQuery += "   AND GWM_SERDC  = GWL_SERDC                       "
		cQuery += "   AND GWM_CDTPDC = GWL_TPDC                        "
		cQuery += "   AND GWM.D_E_L_E_T_ = '' AND GWL.D_E_L_E_T_ = ''  "
		cQuery += "                                                    "
		cQuery += "inner join " + RetSqlName("GWD") + " GWD            "
		cQuery += "on GWD_FILIAL = GWL_FILIAL                          "
		cQuery += "   AND GWD_NROCO = GWL_NROCO                        "
		cQuery += "   AND GWM_CDTRP  = GWD_CDTRP                       "
		cQuery += "   AND GWD.D_E_L_E_T_ = ''                          "
		cQuery += "                                                    "
		cQuery += "inner join " + RetSqlName("GWF") + " GWF            "
		cQuery += "on GWF_FILIAL = GWM_FILIAL                          "
		cQuery += "   AND GWM_NRDOC = GWF_NRCALC                       "
		cQuery += "   AND GWF_TPCALC IN ('1','6')                      "
		cQuery += "   AND GWM_TPDOC = '1'                              "
		cQuery += "   AND GWF.D_E_L_E_T_ = ''                          "
		cQuery += "WHERE GWD_NROCO	= '" + cNumOcor + "'               "
		cQuery += "   AND GWF_NRCALC = '" + cNumCalc + "'              "
	EndIf
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAlGen,.F.,.T.)
	nValorRet := (cAlGen)->VALOR
	(cAlGen)->(dbCloseArea())
Return nValorRet

Function MDGrdtoArr(oModel,cField,cBlock)
	Local aArray := {}
	Local nX
	Local nY
	Local nCampo
	Local uValue
	Local nLine
	Local aFlds := StrToKarr(cField,",")
	Default cBlock := ""

	If Type("oModel:Length()") == "UI"
		nLine := oModel:nLine
		For nX := 1 to oModel:Length()
			For nY := 1 to Len(aFlds)

				If !oModel:IsDeleted(nX)
	
					If Empty(cBlock)
						uValue :=  oModel:GetValue(aFlds[nY],nX)
					Else
						oModel:GoLine(nX)
						uValue := &(cBlock)
					EndIf
					nCampo := aScan(aArray,{|x|x[1] == aFlds[nY]})
					If nCampo == 0
						aAdd(aArray,{aFlds[nY],{}})
						nCampo := Len(aArray)
					EndIf	
					If aScan(aArray[nCampo][2],{|x|x == uValue}) == 0
						aAdd(aArray[nCampo][2],uValue)
					EndIf
				EndIf
			Next nY
		Next nX
		oModel:GoLine(nLine)
	EndIf
Return aArray

Function MDArrSqlIn(aArray,cField)
	Local cRet := ""
	Local nX
	Local nY
	Local aValores
	nX := aScan(aArray,{|x|x[1] == cField})
	If nX != 0
		aValores := aArray[nX][2]
		For nY := 1 To Len(aValores)
			If nY != 1
				cRet += ","
			EndIf
			cRet += "'" + aValores[nY] + "'"
		Next nY
	EndIf
	If Empty(cRet)
		cRet := "''"
	EndIf
Return cRet

// Classe Mock da GFELog. Usado quando ocorrer execução sem instancia do log032
CLASS GFELogMock
	METHOD New() CONSTRUCTOR
	METHOD Add()
	METHOD NewLine()
	METHOD Save()
ENDCLASS

METHOD New() Class GFELogMock
Return Self

METHOD Add() Class GFELogMock
Return

METHOD NewLine() Class GFELogMock
Return

METHOD Save() Class GFELogMock
Return

Function GFE32DCCLC(nDocCargaOut,lApraut,oModel,cTpCalc,cNumOcor,lSimular)
Local oModelGWD
Local oModelGWL
Local nLineaUX 
Local nI
Local aDocCalc := {}
Local nItemAdd := 1
Default nDocCargaOut := 0

If Type("GFELog032") != "O"
	GFELog032 := GFELogMock():New()
EndIf

	GFELog032:Add(Replicate("-",15) + "Documentos" + Replicate("-",15))
	If lApraut
		oModelGWD :=  oModel:GetModel("GFEA032_GWD")
		oModelGWL :=  oModel:GetModel("GFEA032_GWL")
		nLineaUX := oModelGWL:nLine

		For nI := 1 To oModelGWL:Length()
			oModelGWL:GoLine( nI )
			If !oModelGWL:IsDeleted()
				If nItemAdd != 1
					GFELog032:NewLine()
					GFELog032:Add(Replicate("-",40))
					GFELog032:NewLine()
				EndIf
				GFELog032:Add("Número....:" + AllTrim(FwFldGet('GWL_NRDC')) + " | Série.....:" + FwFldGet('GWL_SERDC') )
				GFELog032:Add("Emissor...:" + AllTrim(FwFldGet('GWL_EMITDC')) + " | Tipo......:" + FwFldGet('GWL_TPDC') )
				nItemAdd++
				nDocCargaOut++
				
				ListaCalculosEPreparaServico(FwFldGet('GWL_TPDC'),FwFldGet('GWL_EMITDC'),FwFldGet('GWL_SERDC'),FwFldGet('GWL_NRDC'),oModelGWD:GetValue("GWD_CDTRP"),cTpCalc,aDocCalc,lApraut,lSimular)
				
			EndIf
		Next

		oModelGWL:GoLine( nLineaUX )

	Else

		dbSelectArea("GWL")
		dbSetOrder(1)
		dbSeek(xFilial("GWD") + cNumOcor)
		While !Eof() 						     .AND. ;
				GWL->GWL_FILIAL == xFilial("GWD") .AND. ;
				GWL->GWL_NROCO  == cNumOcor
			If nItemAdd != 1
				GFELog032:Add(Replicate("-",40))
			EndIf
			GFELog032:Add("Número....:" + AllTrim(GWL->GWL_NRDC) + " | Série.....:" + GWL->GWL_SERDC )
			GFELog032:Add("Emissor...:" + AllTrim(GWL->GWL_EMITDC) + " | Tipo......:" + GWL->GWL_TPDC )
			GFELog032:NewLine()
			nItemAdd++
			nDocCargaOut++
			
			ListaCalculosEPreparaServico(GWL->GWL_TPDC,GWL->GWL_EMITDC,GWL->GWL_SERDC,GWL->GWL_NRDC,GWD->GWD_CDTRP,cTpCalc,aDocCalc,lApraut,lSimular)

			dbSelectArea("GWL")
			dbSkip()
		EndDo

	EndIf
Return aDocCalc

Static Function ListaCalculosEPreparaServico(cTpDc,cEmtDc,cSerDc,cNrDc,cCdTrp,cTpCalc,aDocCalc,lApraut, lSimular)
	dbSelectArea("GWH")
	dbSetOrder(2)
	dbSeek(xFilial("GWH") + cTpDc + cEmtDc + cSerDc + cNrDc)
	While !eof() .and. xFilial("GWH") == GWH->GWH_FILIAL .And. GWH->GWH_CDTPDC == cTpDc .And. GWH->GWH_EMISDC == cEmtDc .And.;
		GWH->GWH_SERDC == cSerDc .And. GWH->GWH_NRDC ==cNrDc

		dbSelectArea("GWU")
		GWU->( dbSetOrder(5) )
		GWU->( dbSeek(cCdTrp+xFilial("GWU")+GWH->GWH_CDTPDC+GWH->GWH_EMISDC+GWH->GWH_SERDC+GWH->GWH_NRDC) )

		dbSelectArea("GWF")
		dbSetOrder(1)
		If dbSeek(xFilial("GWF")+GWH->GWH_NRCALC) .And. GWF->GWF_TPCALC $ "1;6" .And.  GWF->GWF_TRANSP == GWU->GWU_CDTRP
			nPos := aScan(aDocCalc, {|x| x == GWF->GWF_NRCALC})
			If nPos == 0
				aAdd(aDocCalc,GWF->GWF_NRCALC) //Nr Calc
			EndIf
		EndIf

		dbSelectArea("GWH")
		dbSkip()
	EndDo

	// Arrays utilizados somente para o cálculo de serviço realizados quando o parâmetro estiver marcado
	If cTpCalc == "7"

		dbSelectArea("GW1")
		dbSetOrder(1)
		If dbSeek(xFilial("GW1") + cTpDc + cEmtDc + cSerDc + cNrDc)

			If GW1->GW1_SIT $ '45' .Or. lSimular
				criaTabTemp(lApraut)
			EndIf
		Endif
	Endif
Return aDocCalc

Static Function LgInfo(cCampo, lModel)
	Local cTab := SubStr(cCampo,1,3)
	If lModel == .T.
		Return cValToChar(FwFldGet(cCampo))
	Else
		Return cValToChar(&(cTab + '->' + cCampo))
	EndIf
Return ""

Function GFEA032SIM()
	Local lSimula := PodeSimularOcorrencia()
	Local cTipoCalc
	
	If lSimula
		cTipoCalc := TipoCalc()
		If !Empty(cTipoCalc)
			       //(cNumOcor,cTpCalc,oModel,lApraut,lSimular)
			GFEA032CA(GWD->GWD_NROCO, cTipoCalc,/*oModel*/,/*lApraut*/,lSimula)
		EndIf
	EndIf
	
Return

Static Function PodeSimularOcorrencia(lMsg)
	dbSelectArea("GU5")
	GU5->(dbSetOrder(1))
	GU5->(dbSeek(xFilial("GU5") + GWD->GWD_CDTIPO))
	Default lMsg := .T.
	If GU5->GU5_EVENTO != "1"
		If lMsg
			Help(,,'HELP',,"Só é possível simular valores para ocorrências do tipo 'Cálculo Adicional'.",1,0)
		EndIf
		Return .F.
	EndIf
	
	If !("[" + GU5->GU5_TPCALC + "]" $ "[1][2][3]")
		If lMsg
			Help(,,'HELP',,"Só é possível simular valores para ocorrências de cálculos adicionais de Reentrega,Retorno ou Serviço.",1,0)
		EndIf
		Return .F.
	EndIf
	
	dbSelectArea("GWL")
	GWL->(dbSetOrder(1))
	If !GWL->(dbSeek(xFilial("GWL") + GWD->GWD_NROCO))
		If lMsg
			Help(,,'HELP',,"Não há documentos de carga associados à ocorrência.",1,0)
		EndIf
		Return .F.
	EndIf
	
Return .T.

Static Function TipoCalc(lMsg)
	Local cTipoCalc := ""
	Default lMsg := .T.
	If GU5->GU5_TPCALC == "1" //reeentrega
		cTipoCalc := "4"

	Elseif GU5->GU5_TPCALC == "2" // devolução
		cTipoCalc := "5"

	Elseif GU5->GU5_TPCALC == "3" //serviço
		cTipoCalc := "7"
	Else
		If lMsg
			Help(,,'HELP',,'Tipo Cálculo não definido',1,0)
		EndIf
	EndIf
	
Return cTipoCalc

//Função para padronizar o cancelamento da aprovação/reprovação da ocorrencia
Static Function CancAprRpr(cSit)
	Reclock("GWD",.F.)
	GWD->GWD_SIT		:= "1"
	GWD->GWD_DSSOLU	:= If( (cSit == "2"),"Aprovação","Reprovação") + " cancelada."
	GWD->GWD_DTBAI	:= DDATABASE
	GWD->GWD_HRBAI	:= SubStr(Time(),1,5)
	GWD->GWD_USUBAI	:= cUserName
	MsUnlock()
Return

//Verifica se existe outras ocorrencias de entrega para os documentos da ocorrencia
Static Function TemOcorEntApr(cNrOco)
	Local cAlQry
	Local cQryOco := "SELECT GWD.GWD_NROCO FROM " + RetSqlName("GWD") + " GWD " +;
	"INNER JOIN " + RetSqlName("GWL") + " GWLOUT " +;
	"ON GWLOUT.D_E_L_E_T_ = '' AND GWD.D_E_L_E_T_ = '' " +;
	"AND GWD.GWD_NROCO = GWLOUT.GWL_NROCO " +;
	"AND EXISTS (SELECT 1 FROM " + RetSqlName("GWL") + " GWLATU " +;
	"				WHERE GWLATU.D_E_L_E_T_ = '' " +;
	"					AND GWLOUT.GWL_FILDC = GWLATU.GWL_FILDC " +;
	"					AND GWLOUT.GWL_EMITDC = GWLATU.GWL_EMITDC " +;
	"					AND GWLOUT.GWL_SERDC = GWLATU.GWL_SERDC " +;
	"					AND GWLOUT.GWL_NRDC = GWLATU.GWL_NRDC " +;
	"					AND GWLOUT.GWL_TPDC = GWLATU.GWL_TPDC " +;
	"					AND GWLOUT.GWL_NROCO != GWLATU.GWL_NROCO AND GWL_NROCO = '" + cNrOco + "')" +;
	"INNER JOIN " + RetSqlName("GU5") + " GU5 " +;
	"ON GU5.D_E_L_E_T_ = '' "  +;
	"AND GU5.GU5_CDTIPO = GWD.GWD_CDTIPO " +;
	"AND GU5.GU5_EVENTO = '4' " +;
	"AND GU5.GU5_SIT = '1' " +;
	"WHERE GWD_NROCO != '" + cNrOco + "' " +;
	"AND GWD_SIT = '2'"
	
	cAlQry := MpSysOpenQuery(cQryOco)
	
	If !(cAlQry)->(Eof()) .And. !Empty((cAlQry)->GWD_NROCO)
		Return .T.
	EndIf
	
Return .F.

Static Function CancRegEntr(lMantemTrecho,lDevTot)
	Local cAlDc      := DocOcorrencia()
	Local cAliTchTrp := ""
	Local cQuery     := ""
	Local cSeek      := ""
	Local nTrecho    := 0
	Local nTrechoEnt := 0
	Local nTrechoPg  := 0
	Local nTrePgEnt  := 0

	Default lMantemTrecho := .F.
	Default lDevTot := .F.
	
	While !(cAlDc)->(Eof())
		
		If (cAlDc)->GW1_SIT == "6" .And. !lDevTot
			(cAlDc)->(dbSkip())
			Loop
		EndIf
		
		GW1->(dbGoTo((cAlDc)->RECNOGW1))
		
		nTrecho    := 0
		nTrechoEnt := 0
		nTrechoPg  := 0
		nTrePgEnt  := 0
		
		// Busca os trechos do documento atendidos pelo transportador. 
		// Em caso de cancelamento de entrega onde um mesmo transportador atendeu mais de um trecho do documento,
		// deverá cancelar da maior sequência para a menor, já que atualmente não existe forma de identificar de
		// que trecho é a ocorrência que está sendo cancelada.
		cQuery := "SELECT GWU.R_E_C_N_O_ RECNOGWU"
		cQuery +=  " FROM "+RetSqlName('GWU')+" GWU"
		cQuery += " INNER JOIN "+RetSqlName('GU3')+" GU3"
		cQuery +=    " ON GU3.GU3_FILIAL = '"+xFilial('GU3')+"'"
		cQuery +=   " AND GU3.GU3_CDEMIT = '"+GWD->GWD_CDTRP+"'"
		cQuery +=   " AND GU3.D_E_L_E_T_ = ' '"
		cQuery += " WHERE GWU.GWU_FILIAL = '"+xFilial('GWU')+"'"
		cQuery +=   " AND GWU.GWU_CDTPDC = '"+GW1->GW1_CDTPDC+"'"
		cQuery +=   " AND GWU.GWU_EMISDC = '"+GW1->GW1_EMISDC+"'"
		cQuery +=   " AND GWU.GWU_SERDC  = '"+GW1->GW1_SERDC+"'"
		cQuery +=   " AND GWU.GWU_NRDC   = '"+GW1->GW1_NRDC+"'"
		cQuery +=   " AND (GWU.GWU_CDTRP = '"+GWD->GWD_CDTRP+"'"
		cQuery +=     " OR GWU.GWU_CDTRP = GU3.GU3_CDEMFT)"
		cQuery +=   " AND GWU.GWU_DTENT <> ' '"
		cQuery +=   " AND GWU.D_E_L_E_T_ = ' '"
		cQuery += " ORDER BY GWU_SEQ DESC"
		cQuery := ChangeQuery(cQuery)
		cAliTchTrp := GetNextAlias()
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliTchTrp,.F.,.T.)
		
		If !(cAliTchTrp)->(Eof())
		
			If !lMantemTrecho
				GWU->(DbGoTo((cAliTchTrp)->RECNOGWU))
				RecLock ("GWU", .F.)
				GWU->GWU_DTENT := CToD(" / / ")
				GWU->GWU_HRENT := ""
				GWU->(MsUnlock())
				
				//Ponto de Entrada Vicunha
				If ExistBlock( "GFEA0515" )
					ExecBlock( "GFEA0515",.F.,.F.,{2})
				EndIf
			EndIf
			
			GWU->(dbSetOrder(1))
			GWU->(dbSeek(cSeek:=xFilial('GWU')+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC))
			
			While !GWU->(Eof()) .And. cSeek == GWU->(GWU_FILIAL+GWU_CDTPDC+GWU_EMISDC+GWU_SERDC+GWU_NRDC)

				// Soma a quantidade total de trechos e trechos entregues
				nTrecho++
				If !Empty(GWU->GWU_DTENT)
					nTrechoEnt++
				EndIf
				
				// Soma a quantidade total de trechos pagos e trechos pagos entregues
				If GWU->GWU_PAGAR == '1'
					nTrechoPg++
					If !Empty(GWU->GWU_DTENT)
						nTrePgEnt++
					EndIf
				EndIf
				
				GWU->(DbSkip())
				
			EndDo
			
			// Quando houverem trechos pagos, o sistema deve analisar somente eles.
			// Do contrário, analisa todos os trechos.
			If (nTrechoPg > 0 .And. nTrechoPg != nTrePgEnt) .Or. (nTrechoPg == 0 .And. nTrecho != nTrechoEnt)
				cDcSit := "4"
			Else
				cDcSit := GW1->GW1_SIT
			EndIf
			
			If lMantemTrecho .And. cDcSit != "4"
				cDcSit := "5"
			EndIf
			
			If cDcSit != GW1->GW1_SIT
				RecLock ("GW1", .F.)
				GW1->GW1_SIT := cDcSit
				GW1->(MsUnlock())
			EndIf
			
			If cDcSit == "4"
				GWN->( dbSetOrder(1) )
				If GWN->( dbSeek(GW1->GW1_FILIAL + GW1->GW1_NRROM) )
					If GWN->GWN_SIT == "4"
						RecLock("GWN", .F.)
						GWN->GWN_SIT := "3"
						GWN->(MSUnlock())
					EndIf
				EndIf
			EndIf
		
		EndIf
		
		(cAliTchTrp)->(DbCloseArea())
		
		(cAlDc)->(dbSkip())
		
	EndDo
	
	(cAlDc)->(dbcloseArea())
Return

//Cancelamento da aprovação de um ocorrência
Function GFEA032CAN(lShow)
	Local lCancelado := .F.
	Local cMsg := ""
	Local aAreaGWF := GWF->(GetArea())
	Local aAreaGW3   := GW3->(GetArea())
	Local cChave     := ""
	Local aCalcRel   := {}
	Local aDfRel     := {}
	Local nX         := 1
	Local cQryDf     := ""
	Local cAlDf      := ""
	Local cAlDc      := ""
	Local oModelGW3  := Nil

	Private cMotBloq := ""
	Default lShow := .T.

	If GWD->GWD_SIT == "1"
		cMsg := "A ocorrência possui pendência de aprovação/reprovação."
		If lShow
			MsgInfo(cMsg)
		EndIf
		Return {lCancelado,cMsg}
	EndIf

	If !Empty(GWD->GWD_NRMOV + GWD->GWD_CDPTCT)
		cMsg += "Não é permitido cancelar a " + If( (GWD->GWD_SIT == "2"), "aprovação","reprovação") + " de ocorrências relacionadas ao processo de Pátios e Portarias."  + CRLF
	EndIf
	
	If GWD->GWD_SITTMS == '4' //Esse status só assume na aprovação
		cMsg += "Não é permitido cancelar a aprovação de ocorrências integradas com o módulo SIGATMS." + CRLF
	EndIf
	
	If GWD->GWD_SIT == "3" //Não há o que desfazer quando a ocorrência foi reprovada 
		
		If Empty(cMsg) .And. MsgYesNo("Confirma o cancelamento da reprovação da ocorrência?")
			CancAprRpr(GWD->GWD_SIT)
			lCancelado := .T.
		EndIf
		
		If lShow .And. !Empty(cMsg)
			MsgInfo(cMsg)
		EndIf
		
		Return {lCancelado,cMsg}
		
	EndIf
	
	dbSelectArea("GWF")
	GWF->(dbSetOrder(5))
	cChave := xFilial("GWF") + GWD->GWD_NROCO
	
	If GWF->(dbseek(cChave)) // Validação cálculos de frete (devolução/reentrega/serviço)
		While !GWF->(Eof()) .And. GWF->(GWF_FILIAL+GWF_NROCO) == cChave
			
			// Valida o calculo de frete existente em relacao aos documentos de frete
			If !GFEVldDocFrete(GWF->GWF_NRCALC,.T.) // GFEXFUNB
				cMsg += "Um dos documentos de carga do cálculo " + GWF->GWF_NRCALC + " está vinculado a um documento de frete do mesmo tipo." + CRLF
			EndIf
			
			If !Empty(GWF->GWF_NRPREF)
				cMsg += "Cálculo " + GWF->GWF_NRCALC + " está associado a pré-fatura de frete." + CRLF
			EndIf
			
			If !Empty(GWF->GWF_NRCONT)
				cMsg += "Cálculo " + GWF->GWF_NRCALC + "  está associado a contrato com autônomo." + CRLF
			EndIf
			
			aAdd(aCalcRel,{GWF->GWF_FILIAL,GWF->GWF_NRCALC})
			
			GWF->(dbSkip())
		EndDo
	EndIf
	
	If Empty(cMsg) .And. MsgYesNo("Confirma o cancelamento da aprovação da ocorrência?")
		dbSelectArea("GU5")
		GU5->(dbSetOrder(1))
		GU5->(dbSeek(xFilial("GU5") + GWD->GWD_CDTIPO))
		
		BEGIN TRANSACTION
			
			CancAprRpr(GWD->GWD_SIT)
			
			If GU5->GU5_EVENTO == "1" //Cálculo Adicional
				For nX := 1 To Len(aCalcRel)
					GFEDelCalc(aCalcRel[nX][2], aCalcRel[nX][1]) // GFEXFUNB
				Next nX
				
				If GU5->GU5_TPCALC == '2' .And. GU5->(FieldPos("GU5_DEVTOT")) > 0 .And. GU5->GU5_DEVTOT == "1"
					If TemOcorEntApr(GWD->GWD_NROCO)//não existe ocorrencia de entrega aprovada?
						CancRegEntr(.T.,.T.)
					Else
						CancRegEntr(.F.,.T.)
					EndIf
				EndIf
				
			EndIf
			
			If GU5->GU5_EVENTO == "2" //Cancelamento de frete
				
				If GU5->GU5_ACAODF == "3" // Bloquear, realizar conferência para desbloquear se for o caso
    
					cQryDf := "SELECT DISTINCT " + RetSqlName("GW3") + ".R_E_C_N_O_ RECNO  "
					cQryDf += "FROM " + RetSqlName("GWL") + " "
					cQryDf += "INNER JOIN " + RetSqlName("GW4") + " "
					cQryDf += "ON GW4_FILIAL = GWL_FILDC "
					cQryDf += "AND GW4_EMISDC = GWL_EMITDC "
					cQryDf += "AND GW4_SERDC = GWL_SERDC "
					cQryDf += "AND GW4_NRDC = GWL_NRDC "
					cQryDf += "AND GW4_TPDC = GWL_TPDC "
					cQryDf += "INNER JOIN " + RetSqlName("GW3") + " "
					cQryDf += "ON GW3_FILIAL = GW4_FILIAL "
					cQryDf += "AND GW3_CDESP = GW4_CDESP "
					cQryDf += "AND GW3_EMISDF = GW4_EMISDF "
					cQryDf += "AND GW3_SERDF = GW4_SERDF " 
					cQryDf += "AND GW3_NRDF = GW4_NRDF "
					cQryDf += "AND GW3_DTEMIS = GW4_DTEMIS "
					cQryDf += "AND GW3_SIT = '2' "
					cQryDf += "WHERE " + RetSqlName("GWL") + ".D_E_L_E_T_ = '' " 
					cQryDf += "AND " + RetSqlName("GW4") + ".D_E_L_E_T_ = '' "
					cQryDf += "AND " + RetSqlName("GW3") + ".D_E_L_E_T_ = '' "
					cQryDf += "AND GWL_FILIAL = '" + GWD->GWD_FILIAL + "' "
					cQryDf += "AND GWL_NROCO = '" + GWD->GWD_NROCO + "' "
    				
    				cAlDf := GetNextAlias()
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQryDf)), cAlDf, .F., .T.)
					dbSelectArea("GW3")
					GW3->(dbSetOrder(1))
					
					While !(cAlDf)->(Eof())
						GW3->(dbGoTo((cAlDf)->RECNO))
						If GW3->GW3_SIT == '2' 
							MsgRun("Conferindo documento de frete","Aguarde...",{||StaticCall(GFEA065C,Conferencia)})
						EndIf
						(cAlDf)->(dbSkip())
					EndDo
					
					cQryDf := ""

					(cAlDf)->(dbcloseArea())
				EndIf
				
				If GU5->GU5_CANCDC == "1" // Bloquear, realizar conferência para desbloquear
					
					cAlDc := DocOcorrencia()
					dbSelectArea("GW1")
					GW1->(dbSetOrder(1))
					
					While !(cAlDc)->(Eof())
						cDcSit := "4" // Embarcado
						
						If !Empty(GFER059DTE((cAlDc)->(GW1_FILIAL+GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC)))
							cDcSit := "5"
						EndIf
						
						GW1->(dbGoTo((cAlDc)->RECNOGW1))
						RecLock("GW1",.F.)
						GW1->GW1_SIT := cDcSit
						MsUnLock()
						
						(cAlDc)->(dbSkip())
					EndDo
					
					(cAlDc)->(dbcloseArea())
					
				EndIf
				
			EndIf
			
			If GU5->GU5_EVENTO == "4"
				
				CancRegEntr()
				
			EndIf
			
		END TRANSACTION
		lCancelado := .T.
	EndIf 
	
	If lShow .And. !Empty(cMsg)
		MsgInfo(cMsg)
	EndIf
	
	RestArea(aAreaGWF)
	RestArea(aAreaGW3)
	aSize(aAreaGWF,0)
	aSize(aAreaGW3,0)
	aSize(aCalcRel,0)
	aSize(aDfRel,0)
	
	
Return {lCancelado,cMsg}

Static Function DocOcorrencia()
Local cQryDc := ""
Local cAlDc  := GetNextAlias()

	cQryDc := "SELECT GW1.GW1_FILIAL, GW1.GW1_CDTPDC, GW1.GW1_EMISDC, GW1.GW1_SERDC,"
	cQryDc +=       " GW1.GW1_NRDC, GW1.GW1_SIT, GW1.R_E_C_N_O_ RECNOGW1"
	cQryDc +=  " FROM "+RetSqlName("GW1")+" GW1"
	cQryDc += " INNER JOIN "+RetSqlName("GWL")+" GWL"
	cQryDc +=    " ON GWL.GWL_FILDC  = GW1.GW1_FILIAL"
	cQryDc +=   " AND GWL.GWL_EMITDC = GW1.GW1_EMISDC"
	cQryDc +=   " AND GWL.GWL_SERDC  = GW1.GW1_SERDC"
	cQryDc +=   " AND GWL.GWL_NRDC   = GW1.GW1_NRDC"
	cQryDc +=   " AND GWL.GWL_TPDC   = GW1.GW1_CDTPDC"
	cQryDc += " WHERE GW1.GW1_FILIAL = '"+xFilial('GW1')+"'"
	cQryDc +=   " AND GW1.D_E_L_E_T_ = ' '"
	cQryDc +=   " AND GWL.GWL_NROCO  = '"+GWD->GWD_NROCO+"'"
	cQryDc +=   " AND GWL.D_E_L_E_T_ = ' '"
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQryDc)), cAlDc, .F., .T.)

Return cAlDc

Function GFEA032DEL()
	Local oModel := FwLoadModel("GFEA032")
	Local aErro := {}
	Local nApaga
	oModel:SetOperation(MODEL_OPERATION_DELETE)
	If !oModel:Activate() .Or. !oModel:VldData() .Or. !oModel:VldData("GFEA032_GWD") .Or. !oModel:VldData("GFEA032_GWL") // eXECUTA AS FUNÇÕES DE VALIDAÇÃO
		aErro := oModel:GetErrorMessage()
		MsgInfo( AllToChar(aErro[6]) + CRLF +;
						 AllToChar(aErro[7]) + CRLF + CRLF +;
						 "Campo: " + AllToChar(aErro[2]) + CRLF +;
						 "Valor: " + AllToChar(aErro[9]))
		oModel:DeActivate()
		FreeObj(oModel)
	Else
		oModel:DeActivate()
		FreeObj(oModel)
		nApaga := FwExecView("Excluir",'GFEC032',MODEL_OPERATION_DELETE)
		If nApaga == 0
			oModel := FwLoadModel("GFEA032")
			oModel:SetOperation(MODEL_OPERATION_DELETE)
			If !oModel:Activate() .Or. !oModel:VldData() .Or. !oModel:VldData("GFEA032_GWD") .Or. !oModel:VldData("GFEA032_GWL") // eXECUTA AS FUNÇÕES DE VALIDAÇÃO
				aErro := oModel:GetErrorMessage()
				MsgInfo( AllToChar(aErro[6]) + CRLF +;
								AllToChar(aErro[7]) + CRLF + CRLF +;
								"Campo: " + AllToChar(aErro[2]) + CRLF +;
								"Valor: " + AllToChar(aErro[9]))
			Else
				oModel:CommitData()
				oModel:DeActivate()
				FreeObj(oModel)
			EndIf
		EndIf
	EndIf
	aSize(aErro,0)
Return