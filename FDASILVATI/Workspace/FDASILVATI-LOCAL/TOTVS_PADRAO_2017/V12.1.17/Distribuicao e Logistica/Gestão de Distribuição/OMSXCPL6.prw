#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "OMSXCPL6.CH"

#DEFINE TYPE_MODEL	1
#DEFINE TYPE_VIEW  	2
                     
Static cDbType := TCGetDB()

/*/{Protheus.doc} OMSXCPL6
	Programa responsável por enviar os pedidos de venda como demanda de otimização para o Cockpit Logístico
	A execução é aceita com tela e execução agendada 
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@example
OMSXCPL6()
@see Integração OMS x Neolog
/*/
Function OMSXCPL6()

	Private aRotina := Nil
	
	If IsBlind()
		dbSelectArea('SC9')
		Pergunte("OMSXCPL6", .F.)    
		BatchProcess("OMSXCPL6",STR0001,,{ || OMSXCPL6EV() }) //"Envio de pedidos de venda"
		Return
	EndIf
	
	If !Pergunte("OMSXCPL6",.T.)
		Return
	EndIf
  
	FWExecView("-", "OMSXCPL6", 3,,{||.T.}) //"Envio de pedidos de venda"
	OMSXCLRCH()
	SetKey(VK_F3,{|| } )
	SetKey(VK_F4,{|| } )
	SetKey(VK_F5,{|| } )
	SetKey(VK_F6,{|| } )
	SetKey(VK_F7,{|| } )
	SetKey(VK_F8,{|| } )
	SetKey(VK_F9,{|| } )
	SetKey(VK_F10,{|| })
	SetKey(VK_F11,{|| })
	SetKey(VK_F12,{|| })
Return

/*/{Protheus.doc} OMSXCPL6EV
	Envia os pedidos de venda como demanda de otimização para o Cockpit Logístico de forma agendada
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Function OMSXCPL6EV()
	Local cAliasQry := Cpl6ConPed(.F.)
	Local aMarcado := {} 
	Local nX
	Local nOk := 0
	Local nY
	Local nZ
	Local lDbg := SuperGetMv("MV_CPLDBG",.F.,"2") == "1"
	
	
	While !(cAliasQry)->(Eof())
	
		nX := Ascan(aMarcado,{|aVal| aVal[1] == (cAliasQry)->SC5_RECNO})
	
		If nX == 0
			aAdd(aMarcado,{(cAliasQry)->SC5_RECNO,{Nil},{(cAliasQry)->SC6_RECNO},{''}})  
		Else
			aAdd(aMarcado[nX][2],Nil)
			aAdd(aMarcado[nX][3],(cAliasQry)->SC6_RECNO)
			aAdd(aMarcado[nX][4],'')
		EndIf
		
		(cAliasQry)->(dbSkip())
	EndDo
	
	nY := Len(aMarcado)
	
	If lDbg
		OmsLogMsg('[' + cValToChar(ThreadId()) + '-' + Time() + '-' + cEmpAnt + '/' + cFilAnt + '- OMSXCPL6EV - Enviando ' + AllTrim(Str(nY)) + STR0003) // Pedidos de venda 
	EndIf
	
	Cpl6EnvPed(MODEL_OPERATION_UPDATE,aMarcado)
	For nX := 1 To nY
		For nZ := 1 To Len(aMarcado[nX][3])
			If aMarcado[nX][4][nZ] == '2'
			nOk++
		EndIf
		Next nZ
	Next nX
	
	If lDbg
		If nOk == nY
			OmsLogMsg('[' + cValToChar(ThreadId()) + '-' + Time() + '-' + cEmpAnt + '/' + cFilAnt + '- OMSXCPL6EV - ' + STR0004) //"Todos os pedidos de venda selecionados foram enviados com sucesso"
		Else
			OmsLogMsg('[' + cValToChar(ThreadId()) + '-' + Time() + '-' + cEmpAnt + '/' + cFilAnt + '- OMSXCPL6EV -' + STR0005 + AllTrim(Str(nOk)) + STR0006 + AllTrim(Str(nY)) + STR0007 ) // Foram enviados  de com sucesso
		EndIf
	EndIf
	(cAliasQry)->(dbCloseArea())
Return

/*/{Protheus.doc} ModelDef
Estrutura do ModelDef
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function ModelDef()
	Local oModel
	Local oStruT02 := MdoStruT02()
	Local oStruPed := FWFormModelStruct():New() 
	Local nX
	Local aDadosCpo
	Local aCpoPedCpl := Cpl6CpoSC9()
	Local nTipTab
	aIndex   := {1, "1", "T01_FILIAL+T01_PEDIDO+T01_ITEM+T01_SEQUEN+T01_PRODUTO", STR0003} // Pedidos de venda

	oStruPed:AddTable('T01',{"T01_FILIAL","T01_PEDIDO","T01_ITEM","T01_SEQUEN","T01_PRODUTO"},STR0003) 
	
	oStruPed:AddIndex( ;
			aIndex[1]  , ;       // [01] Ordem do indice
			aIndex[2]  , ;       // [02] ID
			aIndex[3]  , ;       // [03] Chave do indice
			aIndex[4]  , ;       // [04] Descrição do indice
			''         , ;       // [05] Expressão de lookUp dos campos de indice
			''         , ;   		// [06] Nickname do indice
			.T.)                	// [07] Indica se o indice pode ser utilizado pela interface   
	
	
	For nX := 1 to Len(aCpoPedCpl)

			aDadosCpo := TMSX3Cpo(aCpoPedCpl[nX])
			nTipTab := If (SubsTr(aCpoPedCpl[nX],3,1) == "_",4,5)
			oStruPed:AddField(aDadosCpo[1],aDadosCpo[2],"T01_"+SubStr(aCpoPedCpl[nX],nTipTab,Len(aCpoPedCpl[nX])),aDadosCpo[6],aDadosCpo[3],aDadosCpo[4])

	Next nX
	
	oStruPed:AddField("SC5_RECNO","SC5_RECNO","SC5_RECNO", "N", 32, 0, NIL , NIL , NIL, .F., NIL, .F., .F., .T.)
	oStruPed:AddField("SC6_RECNO","SC6_RECNO","SC6_RECNO", "N", 32, 0, NIL , NIL , NIL, .F., NIL, .F., .F., .T.)
	oStruPed:AddField(" "," ","SC9_MARK", "L", 1, 0              , {||OMSXCPL6MK()}         , NIL , {}, .F., NIL, .F., .F., .T.)
	
	//Adiciona o campo como 'botao'
	oStruPed:AddField('CPL',          "Legenda", 'T01_LGCPL' , 'BT' , 1 , 0, {|| OMSXLEG('CPL')} , NIL , NIL, NIL, NIL, NIL, .F., .T.)
	oStruPed:AddField('STATUS' ,      "Legenda", 'T01_LGSTAT', 'BT' , 1 , 0, {|| OMSXLEG('STATUS')} , NIL , NIL, NIL, NIL, NIL, .F., .T.)
	
	oModel := MPFormModel():New('OMSXCPL6', /*bPreValidacao*/, /*bPosValid*/, { |oMdl| OMSCPLGRV( oMdl ) } /*bCommit*/, /*bCancel*/ )
	
	oModel:AddFields('MdFieldBAS',,oStruT02,,,{||})
	oModel:GetModel('MdFieldBAS'):SetDescription(STR0001) //"Envio de Pedidos de venda"
	
	oModel:AddGrid('MdGridPed','MdFieldBAS', oStruPed, /* bLinePre */, /* nLinePost */,/*bPre*/, /*bPos*/, {|oMdlDoc| Cpl6LdPed(oMdlDoc) } /*BLoad*/ )
	oModel:GetModel('MdGridPed'):SetDescription(STR0008) //Pedidos para envio
	
	oModel:GetModel('MdGridPed'):SetNoInsertLine( .T. )
	oModel:GetModel('MdGridPed'):SetNoDeleteLine( .T. )
	oModel:GetModel('MdGridPed'):SetOnlyQuery(.T.)
	oModel:GetModel('MdGridPed'):SetOptional(.T.)
	oModel:SetActivate ( { |oMod| OMSXCPL6AC( oMod ) } )
	
Return oModel

/*/{Protheus.doc} OMSXCPL6MK
	Função responsável por tratar o Check na lista dos itens
@author rafael.kleestadt
@since 24/10/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function OMSXCPL6MK()
	Local oModel := FwModelActive()
	Local oModelBS	
	Local oModelGr
	Local lMark
	Local nLine
	Local nX
	Local nSc5Rec
	
	If  oModel		!= Nil 
		oModelBS	:= oModel:GetModel('MdFieldBAS')
		oModelBS:SetValue("T02_FAKE","2")
		oModelGr	:= oModel:GetModel('MdGridPed')
		lMark		:= oModelGr:GetValue("SC9_MARK")
		nSc5Rec	:= oModelGr:GetValue("SC5_RECNO")
		nLine		:= oModelGr:GetLine()
		
		For nX := 1 To oModelGr:Length()
			oModelGr:GoLine(nX)
			If oModelGr:GetValue("SC5_RECNO") == nSc5Rec
				oModelGr:LoadValue("SC9_MARK",lMark)
			EndIf
		Next nX 
		
		oModelGr:GoLine(nLine)
		oModel:LMODIFY := .F. // Tentativa de não apresentar mensagem que deve ser salvo no cancelamento
		OMSXCPL6RV('MdGridPed')
	EndIf
Return .T.

/*/{Protheus.doc} OMSXCPL6RV
	Executa um refresh de um componente view pertencente a uma FwFormView
@author rafael.kleestadt
@since 24/10/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function OMSXCPL6RV(cObjView)
	Local oView := FwViewActive()
	
	If oView != Nil
		oView:Refresh(cObjView)
	EndIf
	
Return

/*/{Protheus.doc} OMSXCPL6AC
	Utilizado para carregar a lista de dados da grid
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function OMSXCPL6AC(oModel)

	Cpl6AtzSX1(.F.,oModel)
	oModel:LMODIFY := .F.

Return .T.

/*/{Protheus.doc} Cpl6ConPed
	Realiza a consulta e retorna alias com os pedidos.
	No envio sem tela, é considerado apenas os pedidos pendentes
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function Cpl6ConPed(lCampos)
	Local cAliasPed := GetNextAlias()
	Local cQuery
	Local aTipo := {}
	Local nPos			:= 0
	Local cStatusDe	:= '' //--Status Inicial Informado no range de acordo com o "-";
	Local cStatusAte	:= '' //--Status Final Informado no range de acordo com o "-";
	Local cStatusAll	:= '' //--Todos Status informados no range separados pelo";"
	Local nX			:= 0
	Local cFilDe		:= ""
	Local cFilAte		:= ""
	Local lTipoFtC		:= ValType(MV_PAR21) == "C" //Variável utilizada para suavização 12.1.17
	Local aTipFre		:= Iif(lTipoFtC,Iif(!Empty(mv_par21),Str2Arr(Upper(mv_par21), ";"),{}),"")
	Local cTipFre		:= "" 

	Default lCampos := .T.
	
	//--Bloco que controla as informações do Range do pergunte do Tipo de Pedido (MV_Par15)
	
	aTipo := Iif(!Empty(mv_par15),Str2Arr(Upper(mv_par15), ";"),{})
	
	If Len(aTipo) > 0                        
		nPos:= At("-",aTipo[1])
		If nPos > 0
			cStatusDe := SubStr(aTipo[1],1,(nPos-1))
			cStatusAte:= SubStr(aTipo[1],nPos+1)			   			
		Else
			For nX := 1 To Len(aTipo)
				cStatusAll +=  "'" + aTipo[nx] + Iif(nX == Len(aTipo),"'", "',")
			Next nX
		EndIf	
	Else
		cFilDe	:= Space(Len(SC9->C9_FILIAL))
		cFilAte := Replicate('Z',Len(SC9->C9_FILIAL))
	EndIf
	
	//---- Tratamento de Tipo de Frete
	If lTipoFtC .And. Len(aTipFre) > 0
		For nX := 1 To Len(aTipFre)
			cTipFre+=  "'" + aTipFre[nx] + Iif(nX == Len(aTipFre),"'", "',")
		Next nX
	EndIf
		
	cQuery := "SELECT DISTINCT"
	cQuery += "	SC6.C6_INTROT  T01_INTROT, "	//Situação CPL (C6_INTROT)
	cQuery += "	SC9.C9_FILIAL  T01_FILIAL, "	//Filial (C9_FILIAL)
	cQuery += "	SC9.C9_PEDIDO  T01_PEDIDO, "	//Pedido (C9_PEDIDO)
	cQuery += "	SC9.C9_ITEM    T01_ITEM,   "	//Item (C9_ITEM)
	cQuery += "	SC9.C9_SEQUEN  T01_SEQUEN, "	//Sequencial (C9_SEQUEN)
	cQuery += "	SC9.C9_CLIENTE T01_CLIENTE,"	//Cliente (C9_CLIENTE)
	cQuery += "	SC9.C9_LOJA    T01_LOJA,   "	//Loja (C9_LOJA)
	cQuery += " CASE "
	cQuery += "      WHEN SC5.C5_TIPO IN ('B', 'D') THEN SA2.A2_NOME " 
	cQuery += "      WHEN SC5.C5_TIPO = 'N' THEN SA1.A1_NOME "
	cQuery += " END AS T01_NOME, " 
	cQuery += "	SC9.C9_PRODUTO T01_PRODUTO,"	//Produto (C9_PRODUTO)
	cQuery += "	SC9.C9_QTDLIB  T01_QTDLIB, "	//Qtd liberada (C9_QTDLIB)
	cQuery += "	SC9.C9_DATALIB T01_DATALIB,"	//Data Liberação (C9_DATALIB)
	cQuery += "	SC9.C9_DATENT  T01_DATENT, "	//Data Entrega (C9_DATENT)
	cQuery += " 	SC5.C5_LIBEROK C5_LIBEROK, "
	cQuery += " 	SC5.C5_NOTA    C5_NOTA,    "
	cQuery += " 	SC5.C5_BLQ     C5_BLQ,     "
	cQuery += " 	SC5.R_E_C_N_O_ SC5_RECNO,  "
	cQuery += " 	SC9.R_E_C_N_O_ SC9_RECNO,  "
	cQuery += " 	SC6.R_E_C_N_O_ SC6_RECNO   "  
	cQuery += "FROM "
	cQuery += "	" + RetSqlName("SC9") + " SC9 "
	cQuery += "LEFT JOIN " + RetSqlName("SA2") + " SA2 "
	cQuery += "	ON  SA2.A2_FILIAL = '"+FwxFilial('SA2')+"' "
	cQuery += "	AND SA2.A2_COD = SC9.C9_CLIENTE 	"
	cQuery += "	AND SA2.A2_LOJA = SC9.C9_LOJA  "
	cQuery += "LEFT JOIN " + RetSqlName("SA1") + " SA1 "
	cQuery += "	ON SA1.A1_FILIAL = '"+FwxFilial('SA1')+"' "
	cQuery += "	AND SA1.A1_COD = SC9.C9_CLIENTE "
	cQuery += "	AND SA1.A1_LOJA = SC9.C9_LOJA   "
	cQuery += "INNER JOIN " + RetSqlName("SC5") + " SC5 "
	cQuery += "	ON	SC9.C9_PEDIDO = SC5.C5_NUM " 
	cQuery += "	AND SC9.C9_FILIAL = SC5.C5_FILIAL "
	cQuery += "INNER JOIN " + RetSqlName("SC6") + " SC6 "
	cQuery += "	ON  SC9.C9_FILIAL = SC6.C6_FILIAL	"
	cQuery += "   AND SC9.C9_PEDIDO = SC6.C6_NUM " 
	cQuery += "	AND	SC9.C9_ITEM = SC6.C6_ITEM " 
	cQuery += " WHERE SC9.C9_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	cQuery += " 	AND SC9.C9_PEDIDO BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	cQuery += "	AND SC5.C5_EMISSAO BETWEEN '" + dtos(MV_PAR05) + "' AND '" + dtos(MV_PAR06) + "'"
	cQuery += "	AND SC9.C9_DATALIB BETWEEN '" + dtos(MV_PAR07) + "' AND '" + dtos(MV_PAR08) + "'"
	cQuery += "	AND SC9.C9_CLIENTE >= '" + MV_PAR09 + "' AND SC9.C9_LOJA >= '" + MV_PAR10 + "'"
	cQuery += "	AND SC9.C9_CLIENTE <= '" + MV_PAR11 + "' AND SC9.C9_LOJA <= '" + MV_PAR12 + "'"
	cQuery += "	AND SC9.C9_DATENT BETWEEN '" + dtos(MV_PAR13) + "' AND '" + dtos(MV_PAR14) + "'"
	cQuery += "	AND SC9.C9_CARGA = ' '"
	If !Empty(cStatusAll)
		cQuery += "	AND SC5.C5_TIPO IN (" + cStatusAll + ")"
	Else
		cQuery += "	AND SC5.C5_TIPO >= '" + cStatusDe + "' AND SC5.C5_TIPO <= '" + cStatusAte + "'"
	EndIf 
	If AllTrim(MV_PAR15) == "B" .Or. AllTrim(MV_PAR15) == "D"
		cQuery += "	AND SA2.A2_EST BETWEEN '" + MV_PAR16 + "' AND '" + MV_PAR17 + "'"
		cQuery += "	AND SA2.A2_COD_MUN BETWEEN '" + MV_PAR18 + "' AND '" + MV_PAR19+ "'"
	Else
		cQuery += "	AND SA1.A1_EST BETWEEN '" + MV_PAR16 + "' AND '" + MV_PAR17 + "'"
		cQuery += "	AND SA1.A1_COD_MUN BETWEEN '" + MV_PAR18 + "' AND '" + MV_PAR19+ "'"
	EndIf
	cQuery += "	AND	SC5.C5_TPCARGA = '1' "
	cQuery += "   AND SC9.C9_OK      = ' ' "
	cQuery += "   AND SC9.C9_BLEST   = ' ' "
	cQuery += "   AND SC9.C9_BLCRED  = ' ' "
	cQuery += "	AND SC9.D_E_L_E_T_ = ' ' "
	If AllTrim(MV_PAR15) == "B" .Or. AllTrim(MV_PAR15) == "D"
		cQuery += "	AND SA2.D_E_L_E_T_ = ' ' "
	Else
		cQuery += "	AND SA1.D_E_L_E_T_ = ' ' "
	EndIf 
	If ValType(MV_PAR20) == "N"
		If MV_PAR20 == 1			
			cQuery += "	AND SC6.C6_INTROT = '1' " //-- Não Integrado 
		ElseIf MV_PAR20 == 2 	
			cQuery += "	AND SC6.C6_INTROT = '2' " //- Integrado 
		ElseIf MV_PAR20 == 3						
			cQuery += "	AND SC6.C6_INTROT = '3' " //-- Falha de Integração
		Else
			cQuery += "	AND SC6.C6_INTROT IN(' ', '1','2','3') " //--Todos
		EndIf
		If lTipoFtC //Suavização 12.1.17
			If !Empty(cTipFre) 
				If Len(aTipFre) > 1 
					cQuery += "   AND  SC5.C5_TPFRETE  IN (" + cTipFre + ")"
				Else
					cQuery += "   AND  SC5.C5_TPFRETE   = " + cTipFre 
				EndIf	
			EndIf			
		Else
			If MV_PAR21 == 1
				cQuery += "	AND SC5.C5_TPFRETE IN(' ', 'C','F','T', 'S') "  //-- TODOS
			ElseIf MV_PAR21 == 2
				cQuery += "	AND SC5.C5_TPFRETE = 'C' "  //-- CIF
			ElseIf MV_PAR21 == 3
				cQuery += "	AND SC5.C5_TPFRETE = 'F' " //-- FOB
			ElseIf MV_PAR21 == 4 
				cQuery += "	AND SC5.C5_TPFRETE = 'T' " //-- POR CONTA DE TERCEIROS
			Else
				cQuery += "	AND SC5.C5_TPFRETE = 'S' " //-- SEM FRETE
			EndIf
		EndIf
	EndIf   
	
	cQuery += "	AND SC5.D_E_L_E_T_ = ' ' "  
	cQuery += "	AND SC6.D_E_L_E_T_ = ' ' "
	cQuery += "	AND SC9.C9_FILIAL || SC9.C9_PEDIDO NOT IN " 
	cQuery += " (	SELECT SC9X.C9_FILIAL || SC9X.C9_PEDIDO "
	cQuery += " FROM	"
	cQuery += "	" + RetSqlName("SC9") + " SC9X "
	cQuery += " WHERE SC9X.C9_FILIAL = SC9.C9_FILIAL " 
	cQuery += " 	AND SC9X.C9_PEDIDO = SC9.C9_PEDIDO "
	cQuery += "	AND (SC9X.C9_OK <> ' '  OR SC9X.C9_BLEST <> ' '   OR SC9X.C9_BLCRED <> ' ') "
	cQuery += "	AND SC9X.D_E_L_E_T_ = '' )"

	If !lCampos
		cQuery += " AND SC6.C6_INTROT IN(' ', '1') "
		cQuery += " ORDER BY C6_INTROT "
	EndIf

    cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasPed, .T., .T. )
	
	If lCampos
		TCSetField(cAliasPed,'T01_DATALIB', 'D',8,0)
		TCSetField(cAliasPed,'T01_DATENT', 'D',8,0)
	EndIf
	
Return cAliasPed

/*/{Protheus.doc} Cpl6LdPed
	Responsável por retornar o array dos dados utilizados no model grid
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@param oMdlDoc, object, Modelo de negócio que contém dos dados da grid
@param nModoLd, numeric, Modo do retorno dos dados, 1 -> para o Model e carregamento inicial, 2 -> Para recarregamendo da tela
@example
(examples)
@see (links_or_references)
/*/
Static Function Cpl6LdPed(oMdlDoc,nModoLd)
Local oStructPed := oMdlDoc:GetStruct()
Local aCamposPed := aClone(oStructPed:GetFields())
Local nX
Local nReg 		:= 0
Local cAliasQry
Local aLinhas 	:= {}
Local aTmp 		:= {}

Static nLimitLdDoc := 990

Default nModoLd := 1 
	
	Pergunte("OMSXCPL6",.F.)
	
	cAliasQry := Cpl6ConPed()
	
	If (cAliasQry)->(Eof()) .Or. Empty((cAliasQry)->SC6_RECNO)
		If nModoLd == 2
			aAdd(aLinhas,{++nReg,Array(Len(aCamposPed)+1)})
		Else
			aAdd(aLinhas,{++nReg,Array(Len(aCamposPed))})
		EndIf
	Else
		While !(cAliasQry)->(Eof())
			
			If nModoLd == 2
				aAdd(aLinhas,{++nReg,Array(Len(aCamposPed)+1)})
			Else
				aAdd(aLinhas,{++nReg,Array(Len(aCamposPed))})
			EndIf
			
			For nX := 1 To Len(aCamposPed)
				If (cAliasQry)->(FieldPos(aCamposPed[nX][MODEL_FIELD_IDFIELD])) > 0
					aLinhas[nReg][2][nX] := (cAliasQry)->&(aCamposPed[nX][MODEL_FIELD_IDFIELD])
				ElseIf aCamposPed[nX][MODEL_FIELD_IDFIELD] $ ("SC9_MARK")
					aLinhas[nReg][2][nX] := .F.
				ElseIf aCamposPed[nX][MODEL_FIELD_IDFIELD] $ ("T01_LGCPL")
					aLinhas[nReg][2][nX] := OMSXCOR('CPL',(cAliasQry)->T01_INTROT)
				ElseIf aCamposPed[nX][MODEL_FIELD_IDFIELD] $ ("T01_LGSTAT")
					aLinhas[nReg][2][nX] := OMSXCOR('STATUS',(cAliasQry)->C5_LIBEROK, (cAliasQry)->C5_NOTA, (cAliasQry)->C5_BLQ )
				EndIf
			Next nX
			
			If nModoLd == 2
				aLinhas[nReg][2][Len(aCamposPed)+1] := .F.
			EndIf
			
			(cAliasQry)->(dbSkip())
			If nReg >= nLimitLdDoc
				MsgInfo(STR0009 + cValToChar(nLimitLdDoc) + STR0010) // Limite de registros atingido
				Exit
			EndIf
		EndDo
	EndIf
	
	If nModoLd == 2
		For nX := 1 To Len(aLinhas)
			aAdd(aTmp,aClone(aLinhas[nX][2]))
		Next nX
		aLinhas := aTmp
	EndIf
	
	(cAliasQry)->(dbCloseArea())
Return aLinhas

//-------------------------------------------------------------------
/*/ {Protheus.doc} MdoStruT02()
Retorna estrutura do Model - Obrigatório para montagem da estrutura da tela Field (Oculto)
@author Katia
@since 30/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MdoStruT02()

Local oStruT02 := FWFormModelStruct():New()
Local aIndex   := {1, "1", "T02_FAKE", STR0001} // Criação da estrutura

oStruT02:AddTable('T02',{'T02_FAKE'},STR0001 )   // Campo FAKE para criação da estrutura

oStruT02:AddIndex( ;
		aIndex[1]  , ;       // [01] Ordem do indice
		aIndex[2]  , ;       // [02] ID
		aIndex[3]  , ;       // [03] Chave do indice
		aIndex[4]  , ;       // [04] Descrição do indice
		''         , ;       // [05] Expressão de lookUp dos campos de indice
		''         , ;   		// [06] Nickname do indice
		.T.)                	// [07] Indica se o indice pode ser utilizado pela interface   
			
oStruT02:AddField("Fake", "Fake",'T02_FAKE', 'C',1, 0,{|| .T.} , , {}, .F., , .F., .F., .T., , )

return oStruT02

/*/{Protheus.doc} ViewDef
	ViewDef()
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function ViewDef()
	Local oView
	Local oStructPed := FWFormViewStruct():New()
	Local aDadosCpo
	Local nX
	Local aCampos := Cpl6CpoSC9()
	Local oModel  := ModelDef()
	Local nDes := 1
	Local nTipTab
	
	For nX := 1 To Len(aCampos)
			aDadosCpo := TMSX3Cpo(aCampos[nX])
			nTipTab := If (SubsTr(aCampos[nX],3,1) == "_",4,5)
			oStructPed:AddField("T01_"+SubStr(aCampos[nX],nTipTab,Len(aCampos[nX])),StrZero(nX+nDes,2),aDadosCpo[1],aDadosCpo[2],{""},aDadosCpo[6],aDadosCpo[5],Nil,Nil,.F.,Nil) 	
	Next nX
	
	oStructPed:AddField( "SC9_MARK",   '01', "M ",                " ",       NIL, 'L',  '@BMP', NIL, NIL, .T., NIL, NIL, NIL, NIL, NIL, .T. )
	oStructPed:AddField( "T01_LGSTAT", '02', STR0011,  STR0012, {},  'BT', '@BMP', NIL, NIL, .T., NIL, NIL, NIL, NIL, NIL, .T. ) // Status do Pedido / Legenda
	oStructPed:AddField( "T01_LGCPL",  '03', STR0013,  STR0012, {},  'BT', '@BMP', NIL, NIL, .T., NIL, NIL, NIL, NIL, NIL, .T. ) //"Situação CPL" / Legenda

	oStructPed:RemoveField("T01_INTROT")
	
	oView := FWFormView():New()
	oView:SetModel(oModel)
	
	oView:AddGrid('VwGridDoc' , oStructPed ,'MdGridPed' )
	oView:CreateHorizontalBox( 'BDoctos', 100)
	
	oView:SetOwnerView( 'VwGridDoc'  ,'BDoctos')
	oView:SetViewProperty("VwGridDoc", "ENABLENEWGRID")
	oView:SetViewProperty("VwGridDoc", "GRIDFILTER", {.T.}) 
	oView:SetViewProperty("VwGridDoc", "GRIDSEEK", {.T.})
	
	oView:AddUserButton(STR0014,'',{|| Cpl6EnvOtm() })	//'Enviar Dados (CPL) - F5'
	oView:AddUserButton(STR0015,'',{|| Cpl6CanOtm() })	//'Desatualizar Dados (CPL) - F6'
	oView:AddUserButton(STR0016,'',{|| Cpl6VisPed() }) 	//'Consultar Pedido - F8'
	oView:AddUserButton(STR0017,'',{|| Cpl6ConSA1() })	//'Consultar Cliente'
	
	oView:AddUserButton(STR0018,'',{|| Cpl6AtzSX1() })	//'Parâmetros - F3'
	oView:AddUserButton(STR0019,'',{|| Cpl6MarcTd() })  //'Marcar/Desmarcar Todos - F4'
	oView:AddUserButton(STR0039,'',{|| Cpl6CFalha() })  //'Consultar Registro de Falha - F7'

	// Insere um SetKey
	SetKey(VK_F3,{|| Cpl6AtzSX1(),OMSXCPL6RV('MdGridPed') })
	SetKey(VK_F4,{|| Cpl6MarcTd(),OMSXCPL6RV('MdGridPed') })
	SetKey(VK_F5,{|| Cpl6EnvOtm(),OMSXCPL6RV('MdGridPed') })
	SetKey(VK_F6,{|| Cpl6CanOtm(),OMSXCPL6RV('MdGridPed') })
	SetKey(VK_F7,{|| Cpl6CFalha() })
	SetKey(VK_F8,{|| Cpl6VisPed() })
 
Return oView

/*/{Protheus.doc} Cpl6RegMar - Cpl6RegMar
	Retorna os registros marcados pelo usuário em formato para envio de atualização/desatualização de dados
	no cockpit logístico e atualização dos dados apresentados em tela, considerando os já filtrados.
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@param aShow, array, Array que representa somente os dados exibidos, após um filtro ter sido executado em uma grid
@param oModelDoc, object, Modelo de dados da grid
@param nModo, numeric, Modo de operação, representando a atualização/desatualização de dados
@example
(examples)
@see (links_or_references)
/*/
Static Function Cpl6RegMar(aShow,oModelDoc,nModo)
	Local aRet := {}
	Local nX
	Local nY
	Local cMsgErro := ""
	Local nLine := oModelDoc:GetLine()
	If !Empty(aShow)
		For nX := 1 To Len(aShow)
			If !Empty(aShow[nX][Len(aShow[nX])-1])
				oModelDoc:GoLine(aShow[nX][Len(aShow[nX])-1])
				If !oModelDoc:IsDeleted(nX) .And. oModelDoc:GetValue("SC9_MARK") == .T.
					
					If nModo == MODEL_OPERATION_UPDATE
						If oModelDoc:GetValue("T01_INTROT") == '2'
							cMsgErro := STR0020 + oModelDoc:GetValue("T01_PEDIDO") + STR0021 // Pedido de venda já atualizado no CPL
							Exit
						EndIf
					EndIf
				
					If nModo == MODEL_OPERATION_DELETE
						
						If oModelDoc:GetValue("T01_INTROT") == '1'
							cMsgErro := STR0020 + oModelDoc:GetValue("T01_PEDIDO") + STR0022  // Pedido de venda já desatualizado no CPL.
							Exit
						EndIf
						
						If oModelDoc:GetValue("T01_INTROT") == '1' .Or. oModelDoc:GetValue("T01_INTROT") == '3'
							cMsgErro := STR0020 + oModelDoc:GetValue("T01_PEDIDO") + STR0023 // Pedido de venda não está atualizado no CPL.
							Exit
						EndIf
						
					EndIf
					
					nY := Ascan(aRet,{|aVal| aVal[1] == oModelDoc:GetValue("SC5_RECNO")}) 
					
					If nY == 0
						aAdd(aRet,{oModelDoc:GetValue("SC5_RECNO"),{oModelDoc:GetLine()},{oModelDoc:GetValue("SC6_RECNO")},{oModelDoc:GetValue("T01_INTROT")}})
					Else
						aAdd(aRet[nY][2],oModelDoc:GetLine())
						aAdd(aRet[nY][3],oModelDoc:GetValue("SC6_RECNO"))
						aAdd(aRet[nY][4],oModelDoc:GetValue("T01_INTROT"))
					EndIf

				EndIf
			EndIf
		Next nX
	EndIf
	If !Empty(cMsgErro)
		MsgInfo(cMsgErro)
		aSize(aRet,0)
	Endif
	oModelDoc:GoLine(nLine)
Return aRet

/*/{Protheus.doc} Cpl6EnvPed
	Realiza o envio de Pedidos de Venda para o cockpit logistico
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@param nModo, numeric, Operação configurada, MODEL_OPERATION_UPDATE ou MODEL_OPERATION_DELETE
@param aRec, array, Array de registros marcados e visiveis
@example
(examples)
@see (links_or_references)
/*/
Static Function Cpl6EnvPed(nModo,aRec)
	Local nX
	Local nY := Len(aRec)
	Local nOk := 0
	Local aAreaSC5 := SC5->(GetArea())
	Local aAreaSC6 := SC6->(GetArea())
	Local lBlind := isBlind()
	Local nZ
	If !Empty(aRec)
		
		If !lBlind
			ProcRegua(nY)
			OMSXSETFAL(.T.)
		EndIf
		
		For nX := 1 To nY
			
			If !lBlind
				IncProc( STR0003 + AllTrim(Str(nX)) + STR0006 + AllTrim(Str(nY)) + "...") // Pedidos de venda de ...
			EndIf
			
			SC5->(dbGoTo(aRec[nX][1]))
			If CPLENVBATCH("SC5",nModo) 
				For nZ := 1 To Len(aRec[nX][3])
					SC6->(dbGoTo(aRec[nX][3][nZ]))
					RecLock('SC6',.F.)
					
					If nModo == MODEL_OPERATION_UPDATE
						SC6->C6_INTROT := '2'	
						SC6->C6_DATCPL := DATE()
					    SC6->C6_HORCPL := TIME()			
					Else
						SC6->C6_INTROT := '1'
						SC6->C6_DATCPL := CTOD('')
					    SC6->C6_HORCPL := ''
					EndIf
					
					MsUnLock()
					aRec[nX][4][nZ] := SC6->C6_INTROT
				Next nZ
				nOk++
			ElseIf !OMSXGETCON() 
				Exit
			ElseIf nModo == MODEL_OPERATION_UPDATE
				For nZ := 1 To Len(aRec[nX][3])
					SC6->(dbGoTo(aRec[nX][3][nZ]))
					RecLock('SC6',.F.)
					SC6->C6_INTROT := '3'				
					MsUnLock()
					aRec[nX][4][nZ] := '3'
				Next nZ
			EndIf
		Next nX
		OMSXCLRCON()
		
		If !lBlind
			OMSXSETFAL(.T.)
			If nOk == nY
				MsgInfo(STR0024) //"Todos os pedidos selecionados foram enviados com sucesso"
			Else
				MsgInfo(STR0005 + AllTrim(Str(nOk)) + STR0006 + AllTrim(Str(nY)) + STR0007 ) // Foram enviados de com sucesso
			EndIf
		EndIf
	EndIf
	RestArea(aAreaSC5)
	RestArea(aAreaSC6)
Return

/*/{Protheus.doc} AtuSitPed
	Atualiza os dados das situações do movimento na tela 
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@param oModelDoc, object, oModel da grid
@param aRec, array, Array com os registros marcados em tela
@example
(examples)
@see (links_or_references)
/*/
Static Function AtuSitPed(oModelDoc,aRec)
	Local nX,nY
	Local nLine := oModelDoc:GetLine()
	For nX := 1 To Len(aRec)	    
		For nY := 1 To Len(aRec[nX][2])
			oModelDoc:GoLine(aRec[nX][2][nY])
			oModelDoc:LoadValue('T01_LGCPL',OMSXCOR('CPL',aRec[nX][4][nY])) 
			oModelDoc:SetValue('T01_INTROT',aRec[nX][4][nY])
			oModelDoc:SetValue('SC9_MARK',.F.)
		Next nY
	Next nX
	oModelDoc:GoLine(nLine)
Return

/*/{Protheus.doc} Cpl6AtzSX1
	Função responsável por carregar e atualizar os dados na grid.
	Desliga os filtros aplicados pelo usuário.
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@param lShow, logical, Exibe o pergunte para o usuário
@param oModel, object, oModel ativo
@example
(examples)
@see (links_or_references)
/*/
Static Function Cpl6AtzSX1(lShow, oModel)
	Local oModelDoc
	Local aLinhas
	Local nX
	Local nY
	Local aStruc
	Default oModel := FwModelActive()
	Default lShow := .T.
	
	oModelDoc := oModel:GetModel('MdGridPed')
	If lShow
		If !Pergunte("OMSXCPL6",.T.)
			Return
		EndIf
	Else
		Pergunte("OMSXCPL6",.F.)
	EndIf
	CursorWait()
	
	aLinhas := Cpl6LdPed(oModelDoc,2)
	
	aStruc := oModelDoc:GetStruct()
	oModelDoc:SetNoInsertLine(.F.)
	oModelDoc:SetNoDeleteLine(.F.)
	
	If lShow
		For nX := 1 To Len(OMODELDOC:OOBSINSERTLINE:AOBS[1][2]:OBROWSE:OBROWSEUI:OFWFILTER:ACHECKFIL)
			OMODELDOC:OOBSINSERTLINE:AOBS[1][2]:OBROWSE:OBROWSEUI:OFWFILTER:ACHECKFIL[nX]:= .F.
		Next Nx	
		
		oModelDoc:DeleteLine()
		oModelDoc:ClearData()
		oModelDoc:InitLine()
		oModelDoc:GoLine(1)
	EndIf
		
	For nX := 1 To Len(aLinhas) 
		If nX > 1
			oModelDoc:AddLine(.T.)
		EndIf
		For nY:= 1 To Len(aStruc:AFIELDS)
			If aLinhas[nX][nY] != Nil
				oModelDoc:LoadValue(aStruc:AFIELDS[nY][3],aLinhas[nX][nY])
			EndIf
		Next nY
	Next nX

	oModelDoc:SetNoInsertLine(.T.)
	oModelDoc:SetNoDeleteLine(.T.)
	oModelDoc:GoLine(1)
	
	CursorArrow()
	
Return

/*/{Protheus.doc} Cpl6EnvOtm
	Responsável por atualizar o movimento no cockpit logístico,
	de todos os movimentos visiveis e marcados na grid.
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function Cpl6EnvOtm()
	Local oModel		:= FwModelActive()
	Local oModelDoc	:= oModel:GetModel('MdGridPed')
	Local aShow 		:= oModelDoc:oObsInsertLine:aObs[1][2]:oBrowse:oData:ASHOW
	Local aMarcado	:= Cpl6RegMar(aShow,oModelDoc,MODEL_OPERATION_UPDATE)
	
	If !Empty(aMarcado)
		Processa({||Cpl6EnvPed(MODEL_OPERATION_UPDATE,aMarcado)},STR0002 + cValToChar(Len(aMarcado)) + STR0025, STR0026) // Enviando pedidos(s) ao Cockpit Logístico, aguarde.
		AtuSitPed(oModelDoc,aMarcado)
	EndIf
	oModel:LMODIFY := .F.
Return

/*/{Protheus.doc} Cpl6CanOtm
	Responsável por desatualizar o movimento no cockpit logístico,
	de todos os movimentos visiveis e marcados na grid.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function Cpl6CanOtm()
	Local oModel		:= FwModelActive()
	Local oModelDoc	:= oModel:GetModel('MdGridPed')
	Local aShow 		:= oModelDoc:oObsInsertLine:aObs[1][2]:oBrowse:oData:ASHOW
	Local aMarcado 	:= Cpl6RegMar(aShow,oModelDoc,MODEL_OPERATION_DELETE)
	Local nx
	
	If !Empty(aMarcado)
		Processa({||Cpl6EnvPed(MODEL_OPERATION_DELETE,aMarcado)},STR0027 + cValToChar(Len(aMarcado)) + STR0028, STR0026) // Cancelando pedidos no Cockpit Logístico, aguarde.
		AtuSitPed(oModelDoc,aMarcado)
	EndIf
	
	oModel:LMODIFY := .F.
Return

/*/{Protheus.doc} Cpl6ConSA1
	Consulta o cliente posicionado no SA1 
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function Cpl6ConSA1()
	Local oModel := FwModelActive()
	Local oModelDoc := oModel:GetModel('MdGridPed')
	Local cSeek := oModelDoc:GetValue('T01_CLIENTE') + oModelDoc:GetValue('T01_LOJA')
	
	If Empty(cSeek)
		Help("",1,"OMSXCPL61") //"Cliente não informado"
		Return (.F.) 
	Else
		dbSelectArea("SA1")
		If SA1->(IndexOrd()) != 1
			SA1->(DbSetOrder(1))
		EndIf
		
		If !SA1->(dbSeek(xFilial('SA1') + cSeek))
			Help("",1,"OMSXCPL62") //"Registro não encontrado" 
			Return (.F.)
		Else
			aRotina   := {{STR0030, "A030Visual", 0, 2, 0, NIL}} // Visualizar 
			cCadastro := STR0029 //"Clientes"
			A030Visual("SA1", SA1->(RecNo()), 1)
			aRotina   := {}
			cCadastro := ""
		EndIf
	EndIf
Return


/*/{Protheus.doc} Cpl6MarcTd
	Responsável por marcar/desmarcar todos os registros visiveis na grid
@author rafael.kleestadt
@since 21/10/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
Static Function Cpl6MarcTd()
	Local oModel := FwModelActive()
	Local oModelDoc := oModel:GetModel('MdGridPed')
	Local nX
	Local aShow := oModelDoc:oObsInsertLine:aObs[1][2]:oBrowse:oData:ASHOW
	Local nLine := oModelDoc:GetLine()
	
	Static lMarcar := .T.
	If !Empty(aShow)
		For nX := 1 To Len(aShow)
			If !Empty(aShow[nX][Len(aShow[nX])-1])
				oModelDoc:GoLine(aShow[nX][Len(aShow[nX])-1])
				If !oModelDoc:IsDeleted(nX)
					oModelDoc:LoadValue("SC9_MARK",lMarcar) 
				EndIf
			EndIf
		Next nX
	EndIf
	
	lMarcar := !lMarcar
	oModelDoc:GoLine(nLine)
Return

/*/{Protheus.doc} OMSCPLGRV
	Responsável por realizar a gravação do Modelo
@author rafael.kleestadt
@since 21/10/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
Static Function OMSCPLGRV(oModel)

Return .T.

/*/{Protheus.doc} Cpl6CpoSC9
	Retorna os campos que serão adicionadas automaticamente no model/view.
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function Cpl6CpoSC9()
	Static aCPOSC9 := {"C6_INTROT",; 
	                  "C9_FILIAL",; 
						"C9_PEDIDO",;
						"C9_ITEM",;
						"C9_CLIENTE",;
						"C9_LOJA",;
						"A1_NOME",;
						"C9_PRODUTO",;
						"C9_QTDLIB",;
						"C9_DATALIB",;
						"C9_DATENT"}
Return aCPOSC9

/*/{Protheus.doc} Cpl6VisPed
	Realiza a consulta dos dados do Pedido de Venda posicionado na grid.
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function Cpl6VisPed()	

Local oModel := FwModelActive()
Local oModelDoc := oModel:GetModel('MdGridPed')

	SC5->(dbGoTo(oModelDoc:GetValue("SC5_RECNO")))
	A410Visual("SC5",oModelDoc:GetValue("SC5_RECNO"),2) 

Return

/*/{Protheus.doc} OMSXLEG
	Exibe a legenda solicitada. É executada em valid do campo que exibe a imagem.
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@param cTipo, characters, Tipo da legenda
@example
(examples)
@see (links_or_references)
/*/
Function OMSXLEG(cTipo)
	Local aLegenda := {}		
	Local cTitulo  := ""
	
	If cTipo == 'STATUS'
		cTitulo  := "Status do Pedido"
		aLegenda := {{ "BR_VERDE" , STR0031 },; //"Pedido de Venda em aberto"
				   	{ "BR_VERMELHO",	STR0032 },; //"Pedido de Venda Encerrado"
					{ "BR_AMARELO" ,	STR0033 },; //"Pedido de Venda Liberado"
					{ "BR_AZUL"    ,	STR0034 },;  //"Pedido de Venda com Bloqueio de Regra"
					{ "BR_LARANJA" ,	STR0035 }}   //"Pedido de Venda com Bloqueio de Verba"
	ElseIf cTipo == 'CPL'
		cTitulo  := STR0013 // "Situação CPL" 
		Aadd(aLegenda,{"BR_VERDE"	, STR0036})	//"Integrado"
		Aadd(aLegenda,{"BR_VERMELHO", STR0037})	//"Falha de Integração"
		Aadd(aLegenda,{"BR_AMARELO" , STR0038}) 	//"Não Integrado"
	EndIf

	BrwLegenda(cTitulo, "Legenda", aLegenda)
Return .T.

/*/{Protheus.doc} OMSXCOR
	Retorna o id de imagem para ser gravado em campo e exibido em tela
	Cada cTipo tem a sua própria configuração de xInfo1,xInfo2,xInfo3
@author rafael.kleestadt
@since 21/10/2016
@version 1.0
@param cTipo, characters, Tipo da legenda
@param xInfo1, , Informação 1
@param xInfo2, , Informação 2
@param xInfo3, , Informação 3
@example
(examples)
@see (links_or_references)
/*/
Function OMSXCOR(cTipo,xInfo1,xInfo2,xInfo3)
	Local cRetorno := ""
	
	If cTipo == 'STATUS'	
		If Empty(xInfo1) .And. Empty(xInfo2) .And. Empty(xInfo3) //Pedido em Aberto
			cRetorno := "BR_VERDE" 
		ElseIf !Empty(xInfo2) .Or. xInfo1 == 'E' .And. Empty(xInfo3) //Pedido Encerrado
			cRetorno := "BR_VERMELHO" 
		ElseIf !Empty(xInfo1) .And. Empty(xInfo2) .And. Empty(xInfo3) //Pedido Liberado
			cRetorno := "BR_AMARELO" 
		ElseIf xInfo3 == '1'  //Pedido Bloqueadodo por regra
			cRetorno := "BR_AZUL" 
		ElseIf xInfo3 == '2' //Pedido Bloqueadodo por verba
			cRetorno := "BR_LARANJA" 
		EndIf
	ElseIf cTipo == 'CPL'	    
		If xInfo1 == '1' .Or. Empty(xInfo1)//Não Integrado
			cRetorno := "BR_AMARELO"
		ElseIf xInfo1 == '2' //Integrado
			cRetorno := "BR_VERDE"
		Else //Falha de Integração
			cRetorno := "BR_VERMELHO"
		EndIf
	EndIf
Return cRetorno

/*/{Protheus.doc} Cpl6CFalha
	Consulta o registro de falha do item posicionado na grid
@author rafael.kleestadt
@since 06/12/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function Cpl6CFalha()
	Local oModel    := FwModelActive()
	Local oModelDoc := oModel:GetModel('MdGridPed')
	Local aAreaAnt  := DJW->(GetArea())
	Local cQuery    := ""
	Local cAliasDJW := GetNextAlias()
	
	cQuery := " SELECT MAX(R_E_C_N_O_) RECNODJW" 
	cQuery +=   " FROM "+RetSqlName('DJW')
	cQuery +=  " WHERE DJW_TABELA = 'SC5'" 
	cQuery +=    " AND DJW_RECTAB = '"+cValToChar(oModelDoc:GetValue("SC5_RECNO"))+"'"
	cQuery +=    " AND D_E_L_E_T_ = ' '"
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasDJW, .T., .T. )
	If (cAliasDJW)->(!EoF())
		DJW->(DbGoTo((cAliasDJW)->RECNODJW))
		FwExecView("Registro de falha","OMSXCPL4")
	EndIf
	(cAliasDJW)->(DbCloseArea())
	
	RestArea(aAreaAnt)
Return
/*/{Protheus.doc} Scheddef
	Permite a execução agendada.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Static Function Scheddef()
	Local aParam
	aParam := { "P",;	//Tipo R para relatorio P para processo   
				"OMSXCPL6",;	 // Pergunte do relatorio, caso nao use passar ParamDef            
							,;  // Alias            
							,;   //Array de ordens   
				"Envio de Pedidos pendentes para o Cockpit Logístico"}    
Return aParam

Static Function OmsLogMsg(cMsg)

	FWLogMsg("INFO", "", "BusinessObject", "OMSXCPL", "", "", cMsg, 0, 0)

Return
