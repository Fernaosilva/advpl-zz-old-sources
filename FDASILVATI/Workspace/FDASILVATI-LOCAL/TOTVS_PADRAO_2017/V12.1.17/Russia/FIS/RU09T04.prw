#Include "Protheus.ch"
#Include "FwMVCDef.ch"
#Include "RU09T04.ch"

/*/{Protheus.doc} RU09T04
//TODO Descrição auto-gerada.
@author felipe.morais
@since 27/10/2017
@version 1.0
@return ${return}, ${return_description}

@type function
/*/

Function RU09T04()
Local lRet as Logical
Local oBrowse as Object

Private aRotina as Array

lRet := .T.
aRotina := MenuDef()

oBrowse := BrowseDef()
oBrowse:Activate()
Return(lRet)

/*/{Protheus.doc} BrowseDef
//TODO Descrição auto-gerada.
@author felipe.morais
@since 27/10/2017
@version 1.0
@return ${return}, ${return_description}

@type function
/*/

Static Function BrowseDef()
Local oBrowse as Object

oBrowse := FwMBrowse():New()
oBrowse:SetAlias("F39")
oBrowse:SetDescription(STR0001)
oBrowse:DisableDetails()

SetKey(VK_F12, {|a,b| AcessaPerg("RU09T04", .T.)})
Return(oBrowse)

/*/{Protheus.doc} MenuDef
//TODO Descrição auto-gerada.
@author felipe.morais
@since 27/10/2017
@version 1.0
@return ${return}, ${return_description}

@type function
/*/

Static Function MenuDef()
Local aRotina as Array

aRotina := {}

Add Option aRotina Title STR0002 Action "PesqBrw" Operation 1 Access 0
Add Option aRotina Title STR0003 Action "RU09T04Vis" Operation 2 Access 0
Add Option aRotina Title STR0004 Action "RU09T04Inc" Operation 3 Access 0
Add Option aRotina Title STR0005 Action "RU09T04Upd" Operation 4 Access 0
Add Option aRotina Title STR0006 Action "RU09T04Exc" Operation 5 Access 0
Return(aRotina)

/*/{Protheus.doc} ModelDef
//TODO Descrição auto-gerada.
@author felipe.morais
@since 27/10/2017
@version 1.0
@return ${return}, ${return_description}

@type function
/*/

Static Function ModelDef()
Local oModel as Object
Local aStruF39 as Array
Local aStruF3A as Array

Local aArea as Array
Local aAreaSX3 as Array


aStruF39 := FwFormStruct(1, "F39")
aStruF3A := FwFormStruct(1, "F3A")


aArea := GetArea()
aAreaSX3 := SX3->(GetArea())

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If (SX3->(DbSeek("F39_FILIAL")))
	aStruF39:AddField(     X3Titulo(),;                                                  //       [01]  C   Titulo do campo
                             X3Descric(),;                                                  //    [02]  C   ToolTip do campo
                             "XX_FILIAL",;                                              //    [03]  C   Id do Field
                             "C",;                                                      //    [04]  C   Tipo do campo
                             TamSX3("F39_FILIAL")[1],;                            //       [05]  N   Tamanho do campo
                             TamSX3("F39_FILIAL")[2],;                            //       [06]  N   Decimal do campo
                             NIL,;                                                      //    [07]  B   Code-block de validação do campo
                             NIL,;                                                      //    [08]  B   Code-block de validação When do campo
                             NIL,;                                                      //    [09]  A   Lista de valores permitido do campo
                             .F.,;                                                      //    [10]  L   Indica se o campo tem preenchimento obrigatório
                             {|| xFilial("F39")},;                  //    [11]  B   Code-block de inicializacao do campo
                             NIL,;                                                      //    [12]  L   Indica se trata-se de um campo chave
                             .T.,;                                                      //    [13]  L   Indica se o campo pode receber valor em uma operação de update.
                             .T.)                                                       //    [14]  L   Indica se o campo é virtual
Endif

RestArea(aAreaSX3)
RestArea(aArea)


aAdd(aStruF3A:aFields, {"Flag", "Flag", "F3A_FLAG", "C", 1, 0, {|| .T.}, Nil, {}, .F., Nil, .F., .F., .F., ""})

oModel := MpFormModel():New("RU09T04", , , {|| ModelRec(oModel)})

oModel:AddFields("F39MASTER", , aStruF39)
oModel:AddGrid("F3ADETAIL", "F39MASTER", aStruF3A, , , {|oModel, nLinVld, cAction, cField, xValue, xOldValue| RU09T04Pre(oModel, nLinVld, cAction, cField, xValue, xOldValue)}, , {|oModel,lCopy| RU09T04Ld(oModel, lCopy)})

oModel:SetDescription(STR0001)
oModel:GetModel("F39MASTER"):SetDescription(STR0008)
oModel:GetModel("F3ADETAIL"):SetDescription(STR0009)

oModel:SetRelation("F3ADETAIL", {{"F3A_FILIAL", "xFilial('F3A')"}, {"F3A_CODE", "F39_CODE"}}, F3A->(IndexKey(1)))
oModel:GetModel("F3ADETAIL"):SetUniqueLine({"F3A_KEY", "F3A_CODE", "F3A_DOC", "F3A_PDATE", "F3A_VATCOD", "F3A_VATCD2"})

If (INCLUI .And. !(FwIsInCallStack("gravaBook")))
	oModel:GetModel("F3ADETAIL"):SetOnlyQuery(.T.)
	oModel:GetModel("F3ADETAIL"):SetOptional(.T.)
Else
	oModel:GetModel("F3ADETAIL"):SetOnlyQuery(.F.)
	oModel:GetModel("F3ADETAIL"):SetOptional(.T.)
	
	If ((F39->F39_STATUS $ "2|3| " .Or. F39->F39_AUTO == "1") .And. !(FwIsInCallStack("gravaBook")))
		oModel:GetModel("F3ADETAIL"):SetNoInsertLine()
		
		If (F39->F39_STATUS $ "2|3| ")
			oModel:GetModel("F3ADETAIL"):SetNoDeleteLine()
		Endif
	Endif
Endif
Return(oModel)

/*/{Protheus.doc} ViewDef
//TODO Descrição auto-gerada.
@author felipe.morais
@since 27/10/2017
@version 1.0
@return ${return}, ${return_description}

@type function
/*/

Static Function ViewDef()
Local oView as Object
Local oModel as Object
Local aStruF39 as Array
Local aStruF3A as Array
Local cFldF3A as Character

Local aArea as Array
Local aAreaSX3 as Array


cFldF3A := "F3A_FILIAL|F3A_CODE"
oModel := FwLoadModel("RU09T04")
aStruF39 := FwFormStruct(2, "F39")
aStruF3A := FwFormStruct(2, "F3A", {|x| !(AllTrim(x) $ cFldF3A)})


aArea := GetArea()
aAreaSX3 := SX3->(GetArea())

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If (SX3->(DbSeek("F39_FILIAL")))
      aStruF39:AddField( ;                                                         // Ord. Tipo Desc.
                                                     "XX_FILIAL" , ;              // [01] C Nome do Campo
	                "00" , ;                      // [02] C Ordem
	                X3Titulo() , ;                             // [03] C Titulo do campo
	                X3Descric() , ; // [04] C Descrição do campo
	                { '' } , ;        // [05] A Array com Help
	                'C' , ;                       // [06] C Tipo do campo
	                PesqPict("F39", "F39_FILIAL") , ;                    // [07] C Picture
	                NIL , ;                       // [08] B Bloco de Picture Var
	                '' , ;                        // [09] C Consulta F3
	                .F. , ;                       // [10] L Indica se o campo é evitável
	                NIL , ;                       // [11] C Pasta do campo
	                NIL , ;                       // [12] C Agrupamento do campo
	                NIL , ;                       // [13] A Lista de valores permitido do campo (Combo)
	                NIL , ;                       // [14] N Tamanho Maximo da maior opção do combo
	                NIL , ;                       // [15] C Inicializador de Browse
	                .T. , ;                       // [16] L Indica se o campo é virtual
	                NIL )                         // [17] C Picture Variável
Endif

RestArea(aAreaSX3)
RestArea(aArea)

oView := FwFormView():New()

oView:SetModel(oModel)

oView:AddField("VIEW_F39", aStruF39, "F39MASTER")

oView:CreateHorizontalBox("HEADER", 25)

oView:SetOwnerView("VIEW_F39", "HEADER")

If !(INCLUI .Or. (FwIsInCallStack("gravaBook")))
	oView:AddGrid("VIEW_F3A", aStruF3A, "F3ADETAIL")
	
	oView:CreateHorizontalBox("DETAIL", 75)
	
	oView:SetOwnerView("VIEW_F3A", "DETAIL")

	oView:SetViewProperty("VIEW_F3A", "GRIDFILTER", {.T.})
	oView:SetViewProperty("VIEW_F3A", "GRIDSEEK", {.T.})
	
	If ((F39->F39_STATUS $ "2|3| " .Or. F39->F39_AUTO == "1") .And. !(FwIsInCallStack("gravaBook")))
		aStruF3A:SetProperty('F3A_DOC',	MVC_VIEW_CANCHANGE, .F.)
	Elseif (F39->F39_AUTO == "2")
		oView:AddUserButton(STR0010, '', {|| R09T4AInc(oModel,.T.,.T.)})
	Endif
	
	oView:AddUserButton(STR0012, '', {|| RUVATInvcV(oModel)})
	oView:AddUserButton(STR0014, '', {|| RUVATInExp(oModel)})
Endif
Return(oView)

/*/{Protheus.doc} RU09T04Pre
//TODO Descrição auto-gerada.
@author felipe.morais
@since 27/10/2017
@version 1.0
@return ${return}, ${return_description}
@param oModel, object, descricao
@param nLinVld, numeric, descricao
@param cAction, characters, descricao
@param cField, characters, descricao
@param xValue, , descricao
@param xOldValue, , descricao
@type function
/*/

Static Function RU09T04Pre(oModel, nLinVld, cAction, cField, xValue, xOldValue)
Local lRet as Logical
Local cQuery as Character
Local cSalesVAT as Character
Local cPrintDate as Character
Local cKey as Character
Local cTab as Character
Local nItem as Numeric
Local nLine as Numeric
Local nI as Numeric
Local oModelao as Object
Local oViewao as Object
Local aSaveRows as Array

lRet := .T.
aSaveRows := FwSaveRows()

If ((cAction == "SETVALUE") .And. (cField == "F3A_PDATE"))
	cSalesVAT := AllTrim(F35->F35_DOC)
	cPrintDate := DToS(F35->F35_PDATE)
	
	cQuery := "SELECT T0.F35_DOC," + CRLF
	cQuery += "T0.F35_PDATE," + CRLF
	cQuery += "T0.F35_KEY," + CRLF
	cQuery += "T0.F35_INVSER," + CRLF
	cQuery += "T0.F35_INVDOC," + CRLF
	cQuery += "T0.F35_CLIENT," + CRLF
	cQuery += "T0.F35_BRANCH," + CRLF
	cQuery += "T0.F35_ADVPM," + CRLF
	cQuery += "T0.F35_INVCUR," + CRLF
	cQuery += "T1.F36_VATCOD," + CRLF
	cQuery += "T1.F36_VATCD2," + CRLF
	cQuery += "SUM(T1.F36_VATVL) F36_VATVL," + CRLF
	cQuery += "SUM(T1.F36_VALGR) F36_VALGR," + CRLF
	cQuery += "SUM(T1.F36_VATBS) F36_VATBS," + CRLF
	cQuery += "T1.F36_VATRT," + CRLF
	cQuery += "T2.A1_NOME," + CRLF
	cQuery += "T3.F2_EMISSAO" + CRLF
	cQuery += "FROM " + RetSQLName("F35") + " T0" + CRLF
	cQuery += "INNER JOIN " + RetSQLName("F36") + " T1" + CRLF
	cQuery += "ON (" + CRLF
	cQuery += "(T0.F35_FILIAL = T1.F36_FILIAL)" + CRLF
	cQuery += "AND (T0.F35_KEY = T1.F36_KEY)" + CRLF
	cQuery += ")" + CRLF
	cQuery += "INNER JOIN " + RetSQLName("SA1") + " T2" + CRLF
	cQuery += "ON (" + CRLF
	cQuery += "(T0.F35_CLIENT = T2.A1_COD)" + CRLF
	cQuery += "AND (T0.F35_BRANCH = T2.A1_LOJA)" + CRLF
	cQuery += ")" + CRLF
	cQuery += "INNER JOIN " + RetSQLName("SF2") + " T3" + CRLF
	cQuery += "ON (" + CRLF
	cQuery += "(T0.F35_FILIAL = T3.F2_FILIAL)" + CRLF
	cQuery += "AND (T0.F35_INVSER = T3.F2_SERIE)" + CRLF
	cQuery += "AND (T0.F35_INVDOC = T3.F2_DOC)" + CRLF
	cQuery += "AND (T0.F35_CLIENT = T3.F2_CLIENTE)" + CRLF
	cQuery += "AND (T0.F35_BRANCH = T3.F2_LOJA)" + CRLF
	cQuery += ")" + CRLF
	cQuery += "WHERE T0.F35_FILIAL = '" + xFilial("F35") + "'" + CRLF
	cQuery += "AND T0.F35_DOC = '" + cSalesVAT + "'" + CRLF
	cQuery += "AND T0.F35_PDATE = '" + cPrintDate + "'" + CRLF
	cQuery += "AND T0.D_E_L_E_T_ = ' '" + CRLF
	cQuery += "AND T1.D_E_L_E_T_ = ' '" + CRLF
	cQuery += "AND T2.D_E_L_E_T_ = ' '" + CRLF
	cQuery += "AND T3.D_E_L_E_T_ = ' '" + CRLF
	cQuery += "GROUP BY T0.F35_DOC," + CRLF
	cQuery += "T0.F35_PDATE," + CRLF
	cQuery += "T0.F35_KEY," + CRLF
	cQuery += "T1.F36_VATCOD," + CRLF
	cQuery += "T1.F36_VATCD2," + CRLF
	cQuery += "T3.F2_EMISSAO," + CRLF
	cQuery += "T0.F35_INVSER," + CRLF
	cQuery += "T0.F35_INVDOC," + CRLF
	cQuery += "T0.F35_CLIENT," + CRLF
	cQuery += "T0.F35_BRANCH," + CRLF
	cQuery += "T0.F35_ADVPM," + CRLF
	cQuery += "T0.F35_INVCUR," + CRLF
	cQuery += "T1.F36_VATRT," + CRLF
	cQuery += "T2.A1_NOME" + CRLF
	cQuery += "ORDER BY T0.F35_DOC," + CRLF
	cQuery += "T0.F35_PDATE," + CRLF
	cQuery += "T1.F36_VATCOD," + CRLF
	cQuery += "T1.F36_VATCD2" + CRLF
	
	cTab := MPSysOpenQuery(ChangeQuery(cQuery))
	nItem := 1
	
	While ((cTab)->(!Eof()))
		If (nItem > 1)
			nLine := oModel:AddLine()
			oModel:GoLine(nLine)
		Endif
		
		oModel:LoadValue("F3A_KEY", (cTab)->F35_KEY)
		oModel:LoadValue("F3A_DOC", (cTab)->F35_DOC)
		oModel:LoadValue("F3A_PDATE", SToD((cTab)->F35_PDATE))
		oModel:LoadValue("F3A_VATCOD", (cTab)->F36_VATCOD)
		oModel:LoadValue("F3A_VATCD2", (cTab)->F36_VATCD2)
		oModel:LoadValue("F3A_INVDT", SToD((cTab)->F2_EMISSAO))
		oModel:LoadValue("F3A_INVSER", (cTab)->F35_INVSER)
		oModel:LoadValue("F3A_INVDOC", (cTab)->F35_INVDOC)
		oModel:LoadValue("F3A_CLIENT", (cTab)->F35_CLIENT)
		oModel:LoadValue("F3A_BRANCH", (cTab)->F35_BRANCH)
		oModel:LoadValue("F3A_PAYM", (cTab)->F35_ADVPM)
		oModel:LoadValue("F3A_INVCUR", (cTab)->F35_INVCUR)
		oModel:LoadValue("F3A_VATVL", (cTab)->F36_VATVL)
		oModel:LoadValue("F3A_VALGR", (cTab)->F36_VALGR)
		oModel:LoadValue("F3A_VATRT", (cTab)->F36_VATRT)
		oModel:LoadValue("F3A_VATBS", (cTab)->F36_VATBS)
		oModel:LoadValue("F3A_NAME", SubStr((cTab)->A1_NOME, 1, TamSX3("F3A_NAME")[1]))
		
		nItem++
		(cTab)->(DbSkip())
	Enddo

	(cTab)->(DbCloseArea())

	oModel:GoLine(1)
Elseif (((cAction == "DELETE") .Or. (cAction == "UNDELETE")) .And. (!(oModel:IsInserted()) .Or. (oModel:IsInserted() ;
		.And. !Empty(oModel:GetValue("F3A_DOC")) .And. !Empty(oModel:GetValue("F3A_KEY")))))
	cKey :=  AllTrim(oModel:GetValue("F3A_KEY"))
	cSalesVAT := AllTrim(oModel:GetValue("F3A_DOC"))
	cPrintDate := DToS(oModel:GetValue("F3A_PDATE"))
	
	For nI := 1 To oModel:Length()
		If (nLine <> nI)
			oModel:GoLine(nI)
			
			If ( cKey == AllTrim(oModel:GetValue("F3A_KEY")) .And. ;
				cSalesVAT == AllTrim(oModel:GetValue("F3A_DOC")) .And. ;
				cPrintDate == AllTrim(DToS(oModel:GetValue("F3A_PDATE"))) )
				If ((cAction == "DELETE") .And. !(oModel:IsDeleted()) .And. (oModel:GetValue("F3A_FLAG") <> "1"))
					oModel:LoadValue("F3A_FLAG", "1")
					oModel:DeleteLine()
					oViewao := FwViewActive()
					If (oViewao <> Nil)
						oViewao:Refresh()
					Endif
				Elseif ((cAction == "UNDELETE") .And. (oModel:IsDeleted()) .And. (oModel:GetValue("F3A_FLAG") == "1"))
					oModel:LoadValue("F3A_FLAG", " ")
					oModel:UnDeleteLine()
					oViewao := FwViewActive()
					If (oViewao <> Nil)
						oViewao:Refresh()
					Endif
				Endif
			Endif
		Endif
	Next nI
Endif

FwRestRows(aSaveRows)
Return(lRet)

/*/{Protheus.doc} RU09T04Ld
//TODO Descrição auto-gerada.
@author felipe.morais
@since 27/10/2017
@version 1.0
@return ${return}, ${return_description}
@param oModel, object, descricao
@param lCopy, logical, descricao
@type function
/*/

Static Function RU09T04Ld(oModel, lCopy)
Local aRet as Array
Local cQuery as Character
Local cCode as Character

aRet := {}

cCode := AllTrim(F39->F39_CODE)

cQuery := "SELECT T0.R_E_C_N_O_," + CRLF
cQuery += "T0.F3A_DOC," + CRLF
cQuery += "T0.F3A_PDATE," + CRLF
cQuery += "T0.F3A_KEY," + CRLF
cQuery += "T0.F3A_VATCOD," + CRLF
cQuery += "T0.F3A_VATCD2," + CRLF
cQuery += "T0.F3A_VATVL," + CRLF	// This field is calculated once. So it was saved in the table F3A
cQuery += "T0.F3A_VATRT," + CRLF	// This field is calculated once. So it was saved in the table F3A
cQuery += "T0.F3A_VATBS," + CRLF	// This field is calculated once. So it was saved in the table F3A
cQuery += "T1.F35_INVSER," + CRLF
cQuery += "T1.F35_INVDOC," + CRLF
cQuery += "T1.F35_CLIENT," + CRLF
cQuery += "T1.F35_BRANCH," + CRLF
cQuery += "T1.F35_ADVPM," + CRLF
cQuery += "T1.F35_INVCUR," + CRLF
cQuery += "SUM(T2.F36_VALGR) F36_VALGR," + CRLF
cQuery += "T3.A1_NOME," + CRLF
cQuery += "T4.F2_EMISSAO" + CRLF
cQuery += "FROM " + RetSQLName("F3A") + " T0" + CRLF
cQuery += "INNER JOIN " + RetSQLName("F35") + " T1" + CRLF
cQuery += "ON (" + CRLF
cQuery += "(T0.F3A_FILIAL = T1.F35_FILIAL)" + CRLF
cQuery += "AND (T0.F3A_KEY = T1.F35_KEY)" + CRLF
cQuery += ")" + CRLF
cQuery += "INNER JOIN " + RetSQLName("F36") + " T2" + CRLF
cQuery += "ON (" + CRLF
cQuery += "(T1.F35_FILIAL = T2.F36_FILIAL)" + CRLF
cQuery += "AND (T1.F35_KEY = T2.F36_KEY)" + CRLF
cQuery += "AND (T0.F3A_VATCOD = T2.F36_VATCOD)" + CRLF
cQuery += "AND (T0.F3A_VATCD2 = T2.F36_VATCD2)" + CRLF
cQuery += ")" + CRLF
cQuery += "INNER JOIN " + RetSQLName("SA1") + " T3" + CRLF
cQuery += "ON (" + CRLF
cQuery += "(T1.F35_CLIENT = T3.A1_COD)" + CRLF
cQuery += "AND (T1.F35_BRANCH = T3.A1_LOJA)" + CRLF
cQuery += ")" + CRLF
cQuery += "INNER JOIN " + RetSQLName("SF2") + " T4" + CRLF
cQuery += "ON (" + CRLF
cQuery += "(T1.F35_FILIAL = T4.F2_FILIAL)" + CRLF
cQuery += "AND (T1.F35_INVSER = T4.F2_SERIE)" + CRLF
cQuery += "AND (T1.F35_INVDOC = T4.F2_DOC)" + CRLF
cQuery += "AND (T1.F35_CLIENT = T4.F2_CLIENTE)" + CRLF
cQuery += "AND (T1.F35_BRANCH = T4.F2_LOJA)" + CRLF
cQuery += ")" + CRLF
cQuery += "WHERE T0.F3A_FILIAL = '" + xFilial("F3A") + "'" + CRLF
cQuery += "AND T0.F3A_CODE = '" + cCode + "'" + CRLF
cQuery += "AND T0.D_E_L_E_T_ = ' '" + CRLF
cQuery += "AND T1.D_E_L_E_T_ = ' '" + CRLF
cQuery += "AND T2.D_E_L_E_T_ = ' '" + CRLF
cQuery += "AND T3.D_E_L_E_T_ = ' '" + CRLF
cQuery += "AND T4.D_E_L_E_T_ = ' '" + CRLF
cQuery += "GROUP BY T0.R_E_C_N_O_," + CRLF
cQuery += "T0.F3A_DOC," + CRLF
cQuery += "T0.F3A_PDATE," + CRLF
cQuery += "T0.F3A_VATCOD," + CRLF
cQuery += "T0.F3A_VATCD2," + CRLF
cQuery += "T4.F2_EMISSAO," + CRLF
cQuery += "T1.F35_INVSER," + CRLF
cQuery += "T1.F35_INVDOC," + CRLF
cQuery += "T1.F35_CLIENT," + CRLF
cQuery += "T1.F35_BRANCH," + CRLF
cQuery += "T1.F35_ADVPM," + CRLF
cQuery += "T1.F35_INVCUR," + CRLF
cQuery += "T0.F3A_VATRT," + CRLF
cQuery += "T3.A1_NOME" + CRLF
cQuery += "ORDER BY T0.F3A_DOC," + CRLF
cQuery += "T0.F3A_PDATE," + CRLF
cQuery += "T0.F3A_VATCOD," + CRLF
cQuery += "T0.F3A_VATCD2," + CRLF
cQuery += "T0.R_E_C_N_O_" + CRLF

cTab := MPSysOpenQuery(ChangeQuery(cQuery))

While ((cTab)->(!Eof()))
	aAdd(aRet, {(cTab)->R_E_C_N_O_, {xFilial("F3A"), cCode, (cTab)->F3A_DOC, SToD((cTab)->F3A_PDATE), (cTab)->F3A_VATCOD, (cTab)->F3A_VATCD2, ;
				SToD((cTab)->F2_EMISSAO), (cTab)->F35_INVSER, (cTab)->F35_INVDOC, (cTab)->F35_CLIENT, (cTab)->F35_BRANCH,;
				SubStr((cTab)->A1_NOME, 1, TamSX3("F3A_NAME")[1]), (cTab)->F35_ADVPM, (cTab)->F35_INVCUR, (cTab)->F3A_VATVL,;
				 (cTab)->F36_VALGR, (cTab)->F3A_VATRT, (cTab)->F3A_VATBS, "", "", "", "", (cTab)->F3A_KEY, ""}})

	(cTab)->(DbSkip())
Enddo

(cTab)->(DbCloseArea())
Return(aRet)

/*/{Protheus.doc} ModelRec
//TODO Descrição auto-gerada.
@author felipe.morais
@since 30/10/2017
@version 1.0
@return ${return}, ${return_description}
@param oModel, object, descricao
@type function
/*/

Static Function ModelRec(oModel)
Local oModelF3A as Object
Local cCode := ''
Local nItem as numeric
Local cKey as Char
Local nOperation as numeric
Local lRet as logical
Local aArea as array
Local oModelF39	:= oModel:GetModel('F39MASTER')
oModelF3A := oModel:GetModel('F3ADETAIL')

nOperation := oModel:GetOperation()
If((nOperation == MODEL_OPERATION_UPDATE) .OR. (nOperation == MODEL_OPERATION_DELETE) .Or. (FwIsInCallStack("gravaBook")))
	aArea := GetArea()
	oModelF3A:GoLine(1)
	For nItem := 1 To oModelF3A:Length()
		oModelF3A:GoLine(nItem)
		cKey		:= AllTrim(oModelF3A:GetValue('F3A_KEY'))
		cCode		:= oModelF39:GetValue('F39_CODE')
		DbSelectArea("F35")
		F35->(DbSetOrder(3))
		If !(Empty(cKey))
			If F35->(DbSeek(xFilial('F35')+ cKey))
				RecLock("F35", .F.)
				If (nOperation == MODEL_OPERATION_DELETE)
					F35->F35_BOOK := ''
				Else
					F35->F35_BOOK := Iif(oModelF3A:IsDeleted(), "", cCode)
				EndIf
				F35->(MsUnlock())
			EndIf
		Endif
	Next nItem
	RestArea(aArea)
	
	// Commit.
	lRet := FWFormCommit(oModel)
Else
	// Just commit.
	lRet := FWFormCommit(oModel)
Endif
Return lRet

/*/{Protheus.doc} RU09T04Vis
//TODO Descrição auto-gerada.
@author felipe.morais
@since 30/10/2017
@version 1.0
@return ${return}, ${return_description}

@type function
/*/

Function RU09T04Vis()
Local lRet as Logical

lRet := FwExecView(STR0003, "RU09T04", MODEL_OPERATION_VIEW, , {|| .T.})
Return(lRet)

/*/{Protheus.doc} RU09T04Inc
//TODO Descrição auto-gerada.
@author felipe.morais
@since 30/10/2017
@version 1.0
@return ${return}, ${return_description}

@type function
/*/

Function RU09T04Inc()
Local lRet as Logical

lRet := FwExecView(STR0004, "RU09T04", MODEL_OPERATION_INSERT, , {|| .T.})
Return(lRet)

/*/{Protheus.doc} RU09T04Upd
//TODO Descrição auto-gerada.
@author felipe.morais
@since 30/10/2017
@version 1.0
@return ${return}, ${return_description}

@type function
/*/

Function RU09T04Upd()
Local lRet as Logical

lRet := FwExecView(STR0005, "RU09T04", MODEL_OPERATION_UPDATE, , {|| .T.})
Return(lRet)

/*/{Protheus.doc} RU09T04Exc
//TODO Descrição auto-gerada.
@author felipe.morais
@since 30/10/2017
@version 1.0
@return ${return}, ${return_description}

@type function
/*/

Function RU09T04Exc()
Local lRet as Logical

lRet := FwExecView(STR0006, "RU09T04", MODEL_OPERATION_DELETE, , {|| .T.})
Return(lRet)

/*/{Protheus.doc} R09T4AInc
//TODO Descrição auto-gerada.
@author felipe.morais
@since 30/10/2017
@version 1.0
@return ${return}, ${return_description}
@param oModel, object, descricao
@param lAutoCompl, logical, descricao
@param lInput, logical, descricao
@type function
/*/
Function R09T4AInc(oModel,lAutoCompl,lInput)
Local aParam as Array
Local aPerguntas as Array
Local oModelF39 as Object
Local oModelF3A as Object
Local nItem as Numeric
Local nLine as Numeric 
Local cTab as Character
Local cQuery as Character
Local cCodeF3A as Character
Local cCode as Character
Local lParam as Logical
Local nLinha as Numeric

Default lAutoCompl 	:= .T.
Default lInput := .F.
Default nLine := 0

aParam :={}
aPerguntas	:= {}
nItem := 1
nLine := 0 
cTab :=''
cQuery := ""
cCodeF3A :=""
cCode		:=""
lParam := .T.
nLinha := 1
oModelF39 := oModel:GetModel("F39MASTER")
oModelF3A := oModel:GetModel("F3ADETAIL")
oModelF3A:GoLine(1)
cCodeF3A := oModelF3A:GetValue("F3A_CODE")

If (lAutoCompl .AND. (Empty(cCodeF3A) .OR. lInput))
	AAdd(aPerguntas,{ 1, STR0016+ ' '+ STR0022	, Space(TamSX3("F35_DOC")[1])            ,"@!",'.T.',"",".T.",60, .F.})
	AAdd(aPerguntas,{ 1, STR0016+ ' '+ STR0023	, Replicate("Z", TamSX3("F35_DOC")[1])   ,"@!",'.T.',"",".T.",60, .F.})             
	AAdd(aPerguntas,{ 1, STR0017+ ' '+ STR0022	, F39->F39_INIT                          ,	 ,'.T.',"",".T.",60, .F.})             
	AAdd(aPerguntas,{ 1, STR0017+ ' '+ STR0023	, F39->F39_FINAL                         ,	 ,'.T.',"",".T.",60, .F.})             
	AAdd(aPerguntas,{ 1, STR0018+ ' '+ STR0022	, Space(TamSX3("F35_INVSER")[1])         ,"@!",'.T.',"",".T.",60, .F.})             
	AAdd(aPerguntas,{ 1, STR0018+ ' '+ STR0023	, Replicate("Z", TamSX3("F35_INVSER")[1]),"@!",'.T.',"",".T.",60, .F.})             
	AAdd(aPerguntas,{ 1, STR0019+ ' '+ STR0022	, Space(TamSX3("F35_INVDOC")[1])         ,"@!",'.T.',"",".T.",60, .F.})             
	AAdd(aPerguntas,{ 1, STR0019+ ' '+ STR0023	, Replicate("Z", TamSX3("F35_INVDOC")[1]),"@!",'.T.',"",".T.",60, .F.})             
	AAdd(aPerguntas,{ 1, STR0020+ ' '+ STR0022	, Space(TamSX3("F35_CLIENT")[1])         ,"@!",'.T.',"",".T.",60, .F.})             
	AAdd(aPerguntas,{ 1, STR0020+ ' '+ STR0023	, Replicate("Z", TamSX3("F35_CLIENT")[1]),"@!",'.T.',"",".T.",60, .F.})             
	AAdd(aPerguntas,{ 1, STR0021+ ' '+ STR0022	, Space(TamSX3("F35_BRANCH")[1])         ,"@!",'.T.',"",".T.",60, .F.})             
	AAdd(aPerguntas,{ 1, STR0021+ ' '+ STR0023	, Replicate("Z", TamSX3("F35_BRANCH")[1]),"@!",'.T.',"",".T.",60, .F.})   

	cQuery := "SELECT F35.F35_KEY,F35.F35_FILIAL,F35.F35_DOC,F35.F35_PDATE,F35.F35_INVSER,F35.F35_INVDOC,F35.F35_CLIENT,F35.F35_BRANCH,"
	cQuery += "	F35.F35_KPP_CL,sum(F36.F36_VATVL) as F36_VATVL,sum(F36.F36_VATBS) as F36_VATBS,F35.F35_INVCUR, "
	cQuery += "	F35.F35_ADJNR,F35.F35_ADVPM,F36.F36_VATRT,SUM(F36.F36_VALGR) as F36_VALGR,F36.F36_VATCD2, "
	cQuery += "	SF2.F2_EMISSAO,SA1.A1_NOME,F36.F36_VATCOD"+ CRLF
	If ParamBox(aPerguntas,STR0030,aParam, /*bOk*/, /*aButtons*/, /*lCentered*/, /*nPosX*/, /*nPosY*/, /*oDlgWizard*/, /*cLoad*/, .F., .F.)
		cQuery += "	FROM " + RetSQLName("F35") + " F35"+ CRLF
		cQuery += " INNER JOIN " +  RetSQLName("F36") + " F36 "+ CRLF
		cQuery += " ON F35_KEY = F36_KEY AND F35_FILIAL = F36_FILIAL "+ CRLF
		cQuery += "	INNER JOIN " +  RetSQLName("SA1") + " SA1 "+ CRLF
		cQuery += "	ON F35.F35_CLIENT = SA1.A1_COD and "+ CRLF
		cQuery += "	F35.F35_BRANCH = SA1.A1_LOJA "+ CRLF
		cQuery += " INNER JOIN " +  RetSQLName("SF2") + " SF2 "+ CRLF
		cQuery += " ON F35_INVDOC = F2_DOC AND F35_INVSER = F2_SERIE"
		cQuery += "	WHERE "+ CRLF
		cQuery += "	F35.F35_FILIAL = '" + xFilial("F35") + "' AND "
		cQuery += "	F35.D_E_L_E_T_ = ' ' AND "
		cQuery += "	F36.F36_FILIAL = '" + xFilial("F36") + "' AND "
		cQuery += "	F36.D_E_L_E_T_ = ' ' AND "
		cQuery += "	SA1.A1_FILIAL = '" + xFilial("SA1") + "' AND "
		cQuery += "	SA1.D_E_L_E_T_ = ' ' AND "
		cQuery += "	SF2.F2_FILIAL = '" + xFilial("SF2") + "' AND "
		cQuery += "	SF2.D_E_L_E_T_ = ' ' AND "
		cQuery += "	F35.F35_BOOK = '' AND "
		cQuery += "	F35.F35_DOC BETWEEN '"+aParam[1]+"' AND '"+aParam[2]+"' AND " 
		cQuery += "	F35.F35_PDATE BETWEEN '"+ DToS(aParam[3])+"' AND '"+ DToS(aParam[4])+"' AND "
		cQuery += "	F35.F35_INVSER BETWEEN '"+aParam[5]+"' AND '"+aParam[6]+"' AND "
		cQuery += "	F35.F35_INVDOC BETWEEN '"+aParam[7]+"' AND '"+aParam[8]+"' AND "
		cQuery += "	F35.F35_CLIENT BETWEEN '"+aParam[9]+"' AND '"+aParam[10]+"' AND "
		cQuery += "	F35.F35_BRANCH BETWEEN '"+aParam[11]+"' AND '"+aParam[12]+"'"
		cQuery += "	GROUP BY "
	Else 
		cCode := oModelF39:GetValue("F39_CODE")
		lParam := .F.
		cQuery += "	,F3A.F3A_CODE"+ CRLF 
		cQuery += "	FROM " + RetSQLName("F3A")+ " F3A " + CRLF
		cQuery += " INNER JOIN " + RetSQLName("F35") + " F35 "+ CRLF
		cQuery += " ON F3A_FILIAL = F35_FILIAL AND F3A_DOC = F35_DOC AND F3A_PDATE = F35_PDATE "+ CRLF
		cQuery += " INNER JOIN " +  RetSQLName("F36") + " F36 "+ CRLF
		cQuery += " ON F35_KEY = F36_KEY  AND F35_FILIAL = F36_FILIAL "+ CRLF
		cQuery += "	INNER JOIN " +  RetSQLName("SA1") + " SA1 "+ CRLF
		cQuery += "	ON F35.F35_CLIENT = SA1.A1_COD and "+ CRLF
		cQuery += "	F35.F35_BRANCH = SA1.A1_LOJA "+ CRLF
		cQuery += " INNER JOIN " +  RetSQLName("SF2") + " SF2 "+ CRLF
		cQuery += " ON F35_INVDOC = F2_DOC AND F35_INVSER = F2_SERIE"
		cQuery += "	WHERE "+ CRLF
		cQuery += "	F35.D_E_L_E_T_ = ' ' AND "
		cQuery += "	F36.D_E_L_E_T_ = ' ' AND "
		cQuery += "	SA1.D_E_L_E_T_ = ' ' AND "
		cQuery += "	SF2.D_E_L_E_T_ = ' ' AND "
		cQuery += "	F3A.D_E_L_E_T_ = ' ' AND "
		cQuery += "	F3A.F3A_CODE = '"+cCode+"'" 	
		cQuery += "	GROUP BY F3A.F3A_CODE,"
	EndIf
	cQuery += " F35.F35_FILIAL,F35.F35_KEY,F35.F35_DOC,F35.F35_PDATE,F36.F36_VATCOD,F36.F36_VATCD2,F35.F35_INVSER,"
	cQuery += " F35.F35_CLIENT,F35.F35_BRANCH,F35.F35_KPP_CL,F35.F35_INVCUR,F35.F35_INVDOC, " 
	cQuery += "	F35.F35_ADJNR,F35.F35_ADVPM,F36.F36_VATRT,F36.F36_VATCD2,SF2.F2_EMISSAO,SA1.A1_NOME ,F36.F36_VATCOD "
	cQuery += " ORDER BY F35.F35_FILIAL,F35.F35_DOC,F35.F35_PDATE,F36.F36_VATCOD,F36.F36_VATCD2"
Else 
	cCode := oModelF39:GetValue("F39_CODE")
	
	cQuery := "SELECT F3A.F3A_KEY," + CRLF
	cQuery := "F3A.F3A_CODE," + CRLF
	cQuery += "F35.F35_FILIAL," + CRLF
	cQuery += "F35.F35_DOC," + CRLF
	cQuery += "F35.F35_PDATE," + CRLF
	cQuery += "F35.F35_INVSER," + CRLF
	cQuery += "F35.F35_INVDOC," + CRLF
	cQuery += "F35.F35_CLIENT," + CRLF
	cQuery += "F35.F35_BRANCH," + CRLF
	cQuery += "F35.F35_KPP_CL," + CRLF
	cQuery += "SUM(F36.F36_VATVL) F36_VATVL," + CRLF
	cQuery += "SUM(F36.F36_VATBS) F36_VATBS," + CRLF
	cQuery += "F35.F35_INVCUR," + CRLF
	cQuery += "F35.F35_ADJNR," + CRLF
	cQuery += "F35.F35_ADVPM," + CRLF
	cQuery += "F36.F36_VATRT," + CRLF
	cQuery += "F36.F36_VALGR," + CRLF
	cQuery += "F36.F36_VATCD2," + CRLF
	cQuery += "SF2.F2_EMISSAO," + CRLF
	cQuery += "SA1.A1_NOME," + CRLF
	cQuery += "F36.F36_VATCOD" + CRLF
	cQuery += "FROM " + RetSQLName("F3A") + " F3A" + CRLF
	cQuery += "INNER JOIN " + RetSQLName("F35") + " F35" + CRLF
	cQuery += "ON (" + CRLF
	cQuery += "(F35.F35_FILIAL = F3A.F3A_FILIAL)" + CRLF
	cQuery += "AND (F35.F35_DOC = F3A.F3A_DOC)" + CRLF
	cQuery += "AND (F35.F35_PDATE = F3A.F3A_PDATE)" + CRLF
	cQuery += ")" + CRLF
	cQuery += "INNER JOIN " + RetSQLName("F36") + " F36" + CRLF
	cQuery += "ON (" + CRLF
	cQuery += "(F36.F36_FILIAL = F35.F35_FILIAL)" + CRLF
	cQuery += "AND (F36.F36_KEY = F35.F35_KEY)" + CRLF
	cQuery += ")" + CRLF
	cQuery += "INNER JOIN " + RetSQLName("SA1") + " SA1" + CRLF
	cQuery += "ON (" + CRLF
	cQuery += "(SA1.A1_COD = F35.F35_CLIENT)" + CRLF
	cQuery += "AND (SA1.A1_LOJA = F35.F35_BRANCH)" + CRLF
	cQuery += ")" + CRLF
	cQuery += "INNER JOIN " + RetSQLName("SF2") + " SF2" + CRLF
	cQuery += "ON (" + CRLF
	cQuery += "(SF2.F2_FILIAL = F35.F35_FILIAL)" + CRLF
	cQuery += "AND (SF2.F2_DOC = F35.F35_INVDOC)" + CRLF
	cQuery += "AND (SF2.F2_SERIE = F35.F35_INVSER)" + CRLF
	cQuery += ")" + CRLF
	cQuery += "WHERE F3A.F3A_FILIAL = '" + xFilial("F3A") + "'" + CRLF
	cQuery += "AND F3A.F3A_CODE = '" + cCode + "'" + CRLF
	cQuery += "AND F3A.D_E_L_E_T_ = ' '" + CRLF
	cQuery += "AND F35.D_E_L_E_T_ = ' '" + CRLF
	cQuery += "AND F36.D_E_L_E_T_ = ' '" + CRLF
	cQuery += "AND SA1.D_E_L_E_T_ = ' '" + CRLF
	cQuery += "GROUP BY F3A.F3A_CODE," + CRLF
	cQuery += "F35.F35_FILIAL," + CRLF
	cQuery += "F35.F35_DOC," + CRLF
	cQuery += "F35.F35_PDATE," + CRLF
	cQuery += "F35.F35_INVSER," + CRLF
	cQuery += "F35.F35_INVDOC," + CRLF
	cQuery += "F35.F35_CLIENT," + CRLF
	cQuery += "F35.F35_BRANCH," + CRLF
	cQuery += "F35.F35_KPP_CL," + CRLF
	cQuery += "F35.F35_INVCUR," + CRLF
	cQuery += "F35.F35_ADJNR," + CRLF
	cQuery += "F35.F35_ADVPM," + CRLF
	cQuery += "F36.F36_VATRT," + CRLF
	cQuery += "F36.F36_VALGR," + CRLF
	cQuery += "F36.F36_VATCD2," + CRLF
	cQuery += "SF2.F2_EMISSAO," + CRLF
	cQuery += "SA1.A1_NOME," + CRLF
	cQuery += "F36.F36_VATCOD"
EndIf

cTab := MPSysOpenQuery(ChangeQuery(cQuery))

// Filling the table F3A with from SQL request
nItem := 1
While (cTab)->(!Eof())
	If (oModelF3A:Length(.T.) > 1)
		For nLinha := 1 to oModelF3A:Length(.T.)
			oModelF3A:GoLine(nLinha)
			If AllTrim(oModelF3A:GetValue("F3A_KEY")) = AllTrim((cTab)->F35_KEY) .And.;
			   AllTrim(oModelF3A:GetValue("F3A_DOC")) = AllTrim((cTab)->F35_DOC) .And.;
			   AllTrim(oModelF3A:GetValue("F3A_PDATE")) = AllTrim((cTab)->F35_PDATE) .And.;
			   AllTrim(oModelF3A:GetValue("F3A_VATCOD")) = AllTrim((cTab)->F36_VATCOD) .And.;
			   AllTrim(oModelF3A:GetValue("F3A_VATCD2")) = AllTrim((cTab)->F36_VATCD2)
				Loop
				Exit
			Endif
		Next nLinha
	Endif
	
	If (SToD((cTab)->F35_PDATE) < F39->F39_INIT .Or. SToD((cTab)->F35_PDATE) > F39->F39_FINAL)
		(cTab)->(DbSkip())
		Loop
	Endif
	
	If lAutoCompl .AND. lParam
		If ((nItem > 1) .Or. !(Empty(oModelF3A:GetValue("F3A_KEY"))))
			nLine := oModelF3A:AddLine()
			oModelF3A:GoLine(nLine)
		Endif
	Else
		oModelF3A:GoLine(nItem)
	EndIf
	
	If lAutoCompl .AND. lParam
		oModelF3A:LoadValue("F3A_KEY",(cTab)->F35_KEY   )//20
		oModelF3A:LoadValue("F3A_DOC",(cTab)->F35_DOC   )//20
		oModelF3A:LoadValue("F3A_PDATE",Stod( (cTab)->F35_PDATE)   )//8
		oModelF3A:LoadValue("F3A_VATCOD",   (cTab)->F36_VATCOD) //4
		oModelF3A:LoadValue("F3A_VATCD2", (cTab)->F36_VATCD2 )//Artem created this field
	Endif
	
	oModelF3A:LoadValue("F3A_INVDT", Stod((cTab)->F2_EMISSAO ))//8+ 
	oModelF3A:LoadValue("F3A_INVSER",(cTab)->F35_INVSER) // 3+
	oModelF3A:LoadValue("F3A_INVDOC",(cTab)->F35_INVDOC) // 13-8
	oModelF3A:LoadValue("F3A_CLIENT",(cTab)->F35_CLIENT) // 6+
	oModelF3A:LoadValue("F3A_BRANCH",(cTab)->F35_BRANCH) // 2+
	oModelF3A:LoadValue("F3A_PAYM",(cTab)-> F35_ADVPM  )//50+
	oModelF3A:LoadValue("F3A_INVCUR",   (cTab)->F35_INVCUR)//1+
	oModelF3A:LoadValue("F3A_VATVL", (cTab)->F36_VATVL   )//16+
	oModelF3A:LoadValue("F3A_VALGR",  (cTab)->F36_VALGR )//Artem created this field
	oModelF3A:LoadValue("F3A_VATRT",  (cTab)-> F36_VATRT ) //5-6
	oModelF3A:LoadValue("F3A_VATBS",  	(cTab)->F36_VATBS )//16+
	oModelF3A:LoadValue("F3A_NAME", Alltrim((cTab)->A1_NOME)  ) //50-250 
	nItem++
	(cTab)->(DbSkip())
EndDo

(cTab)->(dbCloseArea())

oModelF3A:GoLine(1)
Return

/*/{Protheus.doc} RUVATInvcV
//TODO Descrição auto-gerada.
@author felipe.morais
@since 30/10/2017
@version 1.0
@return ${return}, ${return_description}
@param oModel, object, descricao
@type function
/*/
Function RUVATInvcV(oModel)
Local aAreaF35 as Array
Local oModelInvc as Object
Local cKey as Character

aAreaF35 := getArea()
oModelInvc := oModel:GetModel('F3ADETAIL')
cKey := AllTrim(oModelInvc:GetValue("F3A_KEY"))

If !Empty(cKey)
	dbSelectArea('F35') 
	F35->(DbSetOrder(3))
	If F35->(DbSeek(xFilial('F35')+ cKey))
		FWExecView("STR0003","RU09T02",MODEL_OPERATION_VIEW,,{|| .T.})
	Endif
	RestArea(aAreaF35)
EndIf
oModelInvc:GoLine(1)
Return

/*/{Protheus.doc} RUVATInExp
//TODO Descrição auto-gerada.
@author felipe.morais
@since 30/10/2017
@version 1.0
@return ${return}, ${return_description}
@param oModel, object, descricao
@type function
/*/

Function RUVATInExp(oModel)
Local lRet as Logical
Local cArq as Character
Local nHandle as Numeric

lRet := .T.

cArq := cGetFile("File CSV | *.csv", "File .CSV", 1, "C:\", .F., GETF_LOCALHARD, .F., .T.)

If (!Empty(cArq))
	nHandle := FCreate(cArq)
	
	If !(nHandle == -1)
		Processa({|| gravaReg(@nHandle,oModel)}, STR0028, STR0029, .F.)

		FClose(nHandle)

		Aviso(STR0024, STR0025, {STR0027}, 1)
	Else
		Aviso(STR0024, STR0026, {STR0027}, 1)
	Endif
Endif

Return(lRet)

/*/{Protheus.doc} gravaReg
//TODO Descrição auto-gerada.
@author felipe.morais
@since 30/10/2017
@version 1.0
@return ${return}, ${return_description}
@param nHandle, numeric, descricao
@param oModel, object, descricao
@type function
/*/

Static Function gravaReg(nHandle,oModel)
Local lRet as Logical
Local aArea as Array
Local aAreaF3A as Array
Local aStructF39 as Array
Local aStructF3A as Array
Local nI as Numeric
Local nJ as Numeric
Local cString as Character
Local oModelF3A as Object 
Local oModelF39 as Object
Local cCode :=''
Local cFilF39 :=''

aArea := GetArea()
aAreaF3A := F3A->(GetArea())
aAreaF39 := F39->(GetArea())
aStructF3A := F3A->(DbStruct())
aStructF39 := F39->(DbStruct())
cString := ""
oModelF39 := oModel:GetModel("F39MASTER")
cCode := oModelF39:GetValue("F39_CODE")
cFilF39 := oModelF39:GetValue("F39_FILIAL")

For nI := 1 To Len(aStructF39)
	cString += AllTrim(Posicione("SX3", 2, aStructF39[nI, 1], "X3Titulo()"))  +  ";"                                                   
Next nI


DbSelectArea("F39")
F39->(DbSetOrder(1))
//F39->(DbGoTop())

If (F39->(DbSeek(cFilF39+cCode)))
	FWrite(nHandle, cString + CRLF)
	While ((F39->(!Eof())) .And. (F39->(F39_FILIAL+F39_CODE) == cFilF39+cCode))
		cString := ""
		For nJ := 1 To Len(aStructF39)
			If (aStructF39[nJ, 2] == "N")
				cString += StrTran(STR(&("F39->"+aStructF39[nJ, 1])),'.',',') + ";"
			ElseIf (aStructF39[nJ , 2] == "D")
				cString += CHR(160) + DtoC(&("F39->"+aStructF39[nJ, 1])) + ";"
			Else 
				cString += CHR(160) + &("F39->"+aStructF39[nJ, 1]) + ";"
			Endif
		Next nJ
	
		FWrite(nHandle, cString + CRLF)
	
		IncProc(STR0029 + StrZero(nJ, 10))
		F39->(DbSkip())
	EndDo
	cString :=""
	cString := cString + CRLF
	
	For nJ := 1 To Len(aStructF3A)
		cString += AllTrim(Posicione("SX3", 2, aStructF3A[nJ, 1], "X3Titulo()"))  +  ";" 
	Next nJ
	
	DbSelectArea("F3A")
	F3A->(DbSetOrder(1))
	F3A->(DbGoTop())
	FWrite(nHandle, cString + CRLF)
	While (F3A->(!Eof()))
		If F3A->(F3A_FILIAL+F3A_CODE) <> cFilF39+cCode
			F3A->(DbSkip())
			Loop
		EndIf
	
		cString := ""
	
		For nI := 1 To Len(aStructF3A)
			If (aStructF3A[nI, 2] == "N")
				cString += StrTran(STR(&("F3A->"+aStructF3A[nI, 1])),'.',',')  + ";"
			ElseIf (aStructF3A[nI, 2] == "D")
				cString += CHR(160) + DtoC(&("F3A->"+aStructF3A[nI, 1])) + ";"
			Else 
				cString += CHR(160) + &("F3A->"+aStructF3A[nI, 1]) + ";"
			Endif
		Next nI
	
		FWrite(nHandle, cString + CRLF)
	
		IncProc(STR0029 + StrZero(nI, 10))
	
		F3A->(DbSkip())
	Enddo
Endif

RestArea(aAreaF39)
RestArea(aAreaF3A)
RestArea(aArea)
Return(lRet)
