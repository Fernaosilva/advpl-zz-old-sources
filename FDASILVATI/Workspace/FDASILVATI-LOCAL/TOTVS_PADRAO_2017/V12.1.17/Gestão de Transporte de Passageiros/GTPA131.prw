#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'GTPA131.CH'
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA131()
Cadastro de Comissões Apuradas
 
@sample		GTPA131()
 
@return		oBrowse  Retorna o Cadastro de Comissões Apuradas
 
@author		Gislaine Sabino - Consultir
@since		03/04/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Function GTPA131()

Local oBrowse 

Private cCadastro	:= STR0001 // #Cadastro de Comissões Apuradas
Private aRotina 	:= MenuDef()
Private cAliasTRB	:= ""
Private cAliasTRBC	:= ""
Private cAliasRel	:= ""

cAliasTRB  := GetNextAlias() //Carrega o Alias para a Tabela temporária do relatório Prévia
cAliasTRBC := GetNextAlias() //Carrega o Alias para a Tabela temporária do Cálculo

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("GIA")
oBrowse:SetDescription(cCadastro)
oBrowse:Activate()

Return oBrowse
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definição do modelo de Dados
 
@sample		ModelDef()
 
@return		oModel - Objeto do Model
 
@author		Gislaine Sabino - Consultir
@since		03/04/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel   := Nil
Local oStruGIA := FWFormStruct(1,'GIA')

oModel := MPFormModel():New('GTPA131', , )
oModel:AddFields('GIAMASTER',/*cOwner*/,oStruGIA)
oModel:SetDescription(cCadastro)
oModel:GetModel('GIAMASTER'):SetDescription(STR0005) // #Comissoes Apuradas
oModel:SetVldActivate( { |oModel| ValEstCom(oModel) } )
oModel:SetPrimaryKey({"GIA_FILIAL","GIA_DOC"})

Return oModel
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definição da interface
 
@sample		ViewDef()
 
@return		oView - Objeto do interface
 
@author		Gislaine Sabino - Consultir
@since		03/04/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := ModelDef()
Local oView    := FWFormView():New()
Local oStruGIA := FWFormStruct(2, 'GIA')

oView:SetModel(oModel)
oView:AddField('VIEW_GIA' , oStruGIA,'GIAMASTER' )
oView:CreateHorizontalBox( 'TELA', 100)
oView:SetOwnerView('VIEW_GIA','TELA')

Return oView
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do menu
 
@sample		MenuDef()

@return		aRotina - Array de opções do menu
 
@author		Gislaine Sabino - Consultir
@since		03/04/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function MenuDef()

Local aRotina	:= {}

ADD OPTION aRotina TITLE  STR0002   ACTION 'VIEWDEF.GTPA131' 	OPERATION 2 ACCESS 0 	// #Visualizar
ADD OPTION aRotina TITLE  STR0003   ACTION 'GA131Calc' 			OPERATION 3 ACCESS 0 	// #Calcular
ADD OPTION aRotina TITLE  STR0004   ACTION 'VIEWDEF.GTPA131' 	OPERATION 5 ACCESS 0 	// #Estornar

Return aRotina
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GA131Calc()
Cálculo de Comissão
 
@sample		GA131Calc()
 
@return		lRet  .T. para efetuar o cálculo ou relatório e .F. caso contrário
 
@author		Gislaine Sabino - Consultir
@since		03/04/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Function GA131Calc ()

Local lRet			:= .T.
Local cAliasGIC		:= ""
Local cAliasCom		:= ""
Local nTarifa		:= 0
Local nTaxa			:= 0
Local nPedagio		:= 0
Local nSeguro		:= 0
Local cDoc			:= ""
Local cAgenci		:= ""
Local cAgenCom		:= ""
Local aArea			:= GetArea()
Local aAreaGIC  := GIC->(GetArea())

Private nValTot 	:=  0
Private cNumDoc 	:= ""
Private cPerg		:= "GTPA131"
Private lMsErroAuto := .F.

DbSelectArea("GIC")		// Bilhetes Prestação de Contas
GIC->(DbSetOrder(1))	// GIC_FILIAL+GIC_LOTE+GIC_ITEM+GIC_SERIE+GIC_BILHET

If Select(cAliasTRB) <> 0
	DbSelectArea(cAliasTRB)
	(cAliasTRB)->(DBCloseArea())
EndIf

If !Pergunte(cPerg,.T.)
	Return
EndIf

If MV_PAR05 == 1 // Imprime o relatório Prévia

	If Select(cAliasTRB) <> 0
		DbSelectArea(cAliasTRB)
		(cAliasTRB)->(DBCloseArea())
	EndIf

	GR131Com()

ElseIf MV_PAR05 == 2 	//Efetua cálculo de Comissão

	cAgenci := ""

	If Select(cAliasTRBC) <> 0
		DbSelectArea(cAliasTRBC)
		(cAliasTRBC)->(DBCloseArea())
	EndIf

	GR131PrCom() //Função que busca a tabela temporária do que será calculado e para o relatório

	//Query para buscar os ítens que ainda não foram calculados comissão conforme parâmetros, usada para buscar os campos;
	//que não foi possível incluir na tabela temporária devido ao agrupamento da query da Tabela temporária.
	cAliasCom := GetNextAlias()

	If Select(cAliasCom) <> 0
		DbSelectArea(cAliasCom)
		(cAliasCom)->(DBCloseArea())
	EndIf

	BeginSql  Alias cAliasCom
		SELECT DISTINCT GIC.GIC_AGENCI, GIC.GIC_DTVIAG, GIC.GIC_NUMCOM, GIC.GIC_DOC, GIC.GIC_LOTE,
		GIC.GIC_ITEM, GIC.GIC_SERIE,GIC.GIC_BILHET,
		GI6.GI6_FORNEC, GI6.GI6_LOJA, GI6.GI6_DIASPG,
		GI9.GI9_VIGINI, GI9.GI9_VIGFIM, GI9.GI9_ITEM
			
		FROM   %Table:GIC% GIC
	
		INNER JOIN %Table:GI9% GI9 ON
				
		GI9.GI9_FILIAL = %xFilial:GI9% AND
		GI9.GI9_AGENCI = GIC.GIC_AGENCI AND
		GI9.%NotDel%
		INNER JOIN %Table:GI6% GI6 ON
				
		GI6.GI6_FILIAL = %xFilial:GI6% AND
		GI9.GI9_AGENCI = GI6.GI6_CODIGO AND
		GI6.%NotDel%
		
		WHERE   GIC.GIC_FILIAL =  %xFilial:GIC%  AND
		GIC.GIC_AGENCI BETWEEN %Exp:MV_PAR01% AND %Exp:MV_PAR02% AND
		GIC.GIC_DTVIAG BETWEEN %Exp:MV_PAR03% AND %Exp:MV_PAR04% AND
			
		GIC.GIC_DTVIAG BETWEEN GI9.GI9_VIGINI AND GI9.GI9_VIGFIM AND
			
		GIC.GIC_DTVIAG >= GI9.GI9_VIGINI AND
		GIC.GIC_DTVIAG <= GI9.GI9_VIGFIM AND
										
		GIC.GIC_NUMCOM = ' ' AND
		GIC.%NotDel%
	EndSql

	DbSelectArea(cAliasCom) // Alias tabela da query
	(cAliasCom)->(DbGoTop())

	DbSelectArea(cAliasTRBC) // Alias tabela temporária
	(cAliasTRBC)->(DbGoTop())

	If ((cAliasCom)->(EOF()))
		Help(,,"Help", "GTPA131", STR0016 , 1,0  )//Não existe registros para cálculo referente a Agência informada
		lRet := .F.
	Else

		While (!(cAliasTRBC)->(EOF()))
			If Empty( (cAliasTRBC)->NUMCOM )
				If cAgenci <> (cAliasTRBC)->AGENCIA .OR. EMPTY(cAgenci)
					cDoc :=  GETSXENUM ("GIA","GIA_DOC")
					RecLock("GIA",.T.)
					GIA_AGENCI  := (cAliasTRBC)->AGENCIA
					GIA_DOC   	:= cDoc
					
					nTarifa  := (cAliasTRBC)->Tarifa
					nTaxa    := (cAliasTRBC)->Taxa
					nPedagio := (cAliasTRBC)->Pedagio
					nSeguro  := (cAliasTRBC)->Seguro
					nValTot  :=  nTarifa + nTaxa + nPedagio + nSeguro
					   	
					GIA_VALTAR := nTarifa
					GIA_VALTAX := nTaxa
					GIA_VALPED := nPedagio
					GIA_VALSEG := nSeguro
					GIA_VALTOT := nValTot
					GIA_DATA   := dDataBase
					
					GIA->(MSUnlock())				
				
					While (!(cAliasCom)->(EOF())) //Grava na tabela Bilhetes Prestação de Contas (GIC) o número do Documento do cálculo e o ítem
						If GIC->(DbSeek( xFilial("GIC") + (cAliasCom)->GIC_LOTE + (cAliasCom)->GIC_ITEM + (cAliasCom)->GIC_SERIE + (cAliasCom)->GIC_BILHET))
							RecLock("GIC",.F.)
							GIC_NUMCOM   :=  cDoc
							GIC_ITECOM	 := (cAliasCom)->GI9_ITEM
							GIC->(MSUnlock())
						
							nDiasPg := (cAliasCom)->GI6_DIASPG
							cFornec := (cAliasCom)->GI6_FORNEC
							cLoja   := (cAliasCom)->GI6_LOJA
						EndIf
					
						If (cAliasCom)->GIC_AGENCI <> cAgenCom .AND. !EMPTY(cAgenCom)
							Exit
						Else
							cAgenCom := (cAliasCom)->GIC_AGENCI
							(cAliasCom)->(dbSkip())
						EndIf
				
					End
				
					aArray := { { "E2_PREFIXO"     , GetMv("MV_GTPPRE")      , NIL },;
						{ "E2_NUM"         , cDoc					 , NIL },;
						{ "E2_TIPO"        , "DP"            		 , NIL },;
						{ "E2_NATUREZ"     , GetMv("MV_GTPNAT")      , NIL },;
						{ "E2_FORNECE"     , cFornec    		   	 , NIL },;
						{ "E2_LOJA"  	   , cLoja                	 , NIL },;
						{ "E2_EMISSAO"     , dDataBase				 , NIL },;
						{ "E2_VENCTO"      , dDataBase + nDiasPg	 , NIL },;
						{ "E2_VALOR"       , nValTot				 , NIL },;
						{ "E2_ORIGEM"  	   , "GTPA131"				 , NIL }}
						
					MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aArray,, 3) // Gera título SE2 com a comissão a ser paga para a Agência informada
							
					If lMsErroAuto
						MostraErro()
					Endif
				
					RecLock("GIA",.F.)
					GIA_PREFIX := GetMv("MV_GTPPRE")
					GIA_NUMTIT := cDoc
					GIA_FORNEC := cFornec
					GIA_LOJA   := cLoja
					GIA->(MSUnlock())
				
				EndIf
				CONFIRMSX8()
			EndIf
			
			cAgenci := (cAliasTRBC)->AGENCIA
	
			(cAliasTRBC)->(dbSkip())
		End
	
		GR131Com() //Imprime o relatório após o cálculo
		lRet := .T.
	EndIf
EndIf

RestArea(aArea)
RestArea(aAreaGIC)

Return lRet
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ValEstCom()
Validação Estorno de Comissão
 
@sample		ValEstCom(oModel)
 
@param		oModel - Objeto do Model
 
@return		lRet - Lógico para validação
 
@author		Gislaine Sabino - Consultir
@since		03/04/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ValEstCom (oModel)

Local lRet			:= .T.
Local cAliasEst		:= ""
Local nOperation	:= oModel:GetOperation()
Local cAliasExc		:= ""
Local aArea 		:= GetArea()
Local aAreaGIC      := GIC->(GetArea())
Local aAreaSE2      := SE2->(GetArea())

Private nValTot 	:=  0
Private cNumDoc 	:= ""

DbSelectArea("GIC")		// Bilhetes Prestação de contas
GIC->(DbSetOrder(1))	// GIC_FILIAL+GIC_LOTE+GIC_ITEM+GIC_SERIE+GIC_BILHET

DbSelectArea("SE2")		// Contas a Pagar
SE2->(DbSetOrder(1))	// E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA

If nOperation == MODEL_OPERATION_DELETE

	cAliasEst := GetNextAlias()

	If Select(cAliasEst) <> 0
		DbSelectArea(cAliasEst)
		(cAliasEst)->(DBCloseArea())
	EndIf

	BeginSql  Alias cAliasEst //Query para buscar os títulos gerados de comissão a pagar para a agencia que já foram baixados total ou parcial
		SELECT E2_NUM
		FROM   %Table:SE2% SE2
		INNER JOIN %Table:GIA% GIA ON
		GIA_FILIAL = %xFilial:GIA% AND
		GIA_PREFIX = E2_PREFIXO AND
		GIA_DOC    = E2_NUM AND
		GIA_PARCEL = E2_PARCELA AND
		GIA_FORNEC = E2_FORNECE AND
		GIA_LOJA   = E2_LOJA AND
		GIA.%NotDel%
		WHERE   E2_FILIAL  =  %xFilial:SE2%  AND
		E2_PREFIXO = %Exp:GIA->GIA_PREFIXO% AND
		E2_NUM     = %Exp:GIA->GIA_DOC% AND
		E2_PARCELA = %Exp:GIA->GIA_PARCEL% AND
		E2_TIPO    = 'DP' AND
		E2_FORNECE = %Exp:GIA->GIA_FORNEC% AND
		E2_LOJA    = %Exp:GIA->GIA_LOJA% AND
		E2_BAIXA   <> ' ' AND
		SE2.%NotDel%
	EndSql

	DbSelectArea(cAliasEst)
	(cAliasEst)->(DbGoTop())
	
	If  (!(cAliasEst)->(EOF()))
		Help(,,"Help", "GTPA131", STR0006 , 1,0  ) //Não é possível estornar Cálculo de Comissão que possui título baixado
		lRet := .F.
	
	Else  //Efetua o estorno do calculo de comissão

		cAliasExc := GetNextAlias() //Busca o próximo Alias ativo
		
		If Select(cAliasExc) <> 0
			DbSelectArea(cAliasExc)
			(cAliasExc)->(DBCloseArea())
		EndIf
		
		BeginSql  Alias cAliasExc
			SELECT GIC_NUMCOM, GIC_ITECOM, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA, E2_BAIXA,
			GIC_LOTE, GIC_ITEM, GIC_SERIE, GIC_BILHET
			FROM   %Table:GIC% GIC
			INNER JOIN %Table:GI9% GI9 ON
			GI9_FILIAL = %xFilial:GI9% AND
			GI9_AGENCI = GIC_AGENCI AND
			GI9_ITEM   = GIC_ITECOM AND
			GI9.%NotDel%
			INNER JOIN %Table:GIA% GIA ON
			GIA_FILIAL = %xFilial:GIA% AND
			GIA_AGENCI = GIC_AGENCI AND
			GIA_DOC    = GIC_NUMCOM	AND
			GIA_DOC    = %Exp:GIA->GIA_DOC% AND
			GIA_AGENCI = %Exp:GIA->GIA_AGENCI% AND
			GIA_DATA   = %Exp:GIA->GIA_DATA% AND
			GIA.%NotDel%
			INNER JOIN %Table:SE2% SE2 ON
			E2_FILIAL  =  %xFilial:SE2%  AND
			E2_PREFIXO = %Exp:GIA->GIA_PREFIX% AND
			E2_NUM     = %Exp:GIA->GIA_DOC% AND
			E2_PARCELA = %Exp:GIA->GIA_PARCEL% AND
			E2_TIPO    = 'DP' AND
			E2_FORNECE = %Exp:GIA->GIA_FORNEC% AND
			E2_LOJA    = %Exp:GIA->GIA_LOJA% AND
			E2_BAIXA   = ' ' AND
			SE2.%NotDel%
			WHERE   GIC_FILIAL =  %xFilial:GIC%  AND
			GIC_AGENCI = %Exp:GIA->GIA_AGENCI% AND
			GIC_NUMCOM = %Exp:GIA->GIA_DOC% AND
			GIC_ITECOM = GI9_ITEM AND
			GIC.%NotDel%
		EndSql
			
		DbSelectArea(cAliasExc)
		(cAliasExc)->(DbGoTop())
		
		While (!(cAliasExc)->(EOF()))
			
			If GIC->(DbSeek( xFilial("GIC") + (cAliasExc)->GIC_LOTE + (cAliasExc)->GIC_ITEM + (cAliasExc)->GIC_SERIE + (cAliasExc)->GIC_BILHET)) //Grava vazio na tabela de Bilhetes (GIC) os campos que tem informações da apuração de comissão
				RecLock("GIC",.F.)
				GIC_NUMCOM := ""
				GIC_ITECOM := ""
				GIC->(MSUnlock())
			EndIf		

			If SE2->(DbSeek( xFilial("SE2") + (cAliasExc)->E2_PREFIXO + (cAliasExc)->E2_NUM + (cAliasExc)->E2_PARCELA + (cAliasExc)->E2_TIPO + (cAliasExc)->E2_FORNECE + (cAliasExc)->E2_LOJA )) //Deleta os títulos para as Agências que estão sendo estornadas
				RecLock("SE2",.F.)
				SE2->(DBDelete())
				SE2->(MSUnlock())
			EndIf
	
			(cAliasExc)->(dbSkip())
		End

		lRet := .T.
	EndIf
EndIf

RestArea(aAreaGIC)
RestArea(aAreaSE2)
RestArea(aArea)

Return lRet
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GR131Com()
Relatório de Comissões  (Prévia ou Apuradas)
 
@sample		GR131Com()
 
@param		oModel  Objeto do Model
 
@return		Nil
 
@author		Gislaine Sabino - Consultir
@since		03/04/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Function GR131Com()

Local oReport
                            
oReport := ReportDef()
oReport:PrintDialog()

Return
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ReportDef()
Definições para o relatório
 
@sample		ReportDef()
 
@return		oReport  Objeto do tReport para o Relatório
 
@author		Gislaine Sabino - Consultir
@since		03/04/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ReportDef()

Local oReport
Local oSection1
Local oSection2
Local oSection3

If MV_PAR05 == 1 //Prévia  // Altera a tabela temporária conforme parametrização (Prévia ou Cálculo)
	GR131PrCom()//Busca Tabela temporária do relatório
	cAliasRel := cAliasTRB
ElseIf MV_PAR05 == 2 //Cálculo (Tabela temporária já está ativa)
	cAliasRel := cAliasTRBC
EndIf

DbSelectArea(cAliasRel)
(cAliasRel)->(DbGoTop())
	
oReport := TReport():New("GR131Com",STR0007,cPerg,{|oReport| PrintReport(oReport)},STR0008)//Relatório Apuração de Comissões.
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)
oReport:ShowHeader()

DbSelectArea(cAliasRel)
(cAliasRel)->(DbGoTop())

oSection1 := TRSection():New(oReport,STR0009,cAliasRel) // #Comissão de Agência

oSection2 := TRSection():New(oSection1,STR0009,cAliasRel)
oSection2:SetTotalInLine(.F.)
        
TRCell():New(oSection2,'Agencia'   ,cAliasRel,  STR0010    ,PesqPict("GIC","GIC_AGENCI"),TamSx3("GIC_AGENCI")[1]+10)
TRCell():New(oSection2,'Tarifa'    ,cAliasRel,  STR0011    ,PesqPict("GIC","GIC_TAR")   ,TamSx3("GIC_TAR")   [1]+10)
TRCell():New(oSection2,'Taxa'      ,cAliasRel,  STR0012    ,PesqPict("GIC","GIC_TAX")   ,TamSx3("GIC_TAX")   [1]+10)
TRCell():New(oSection2,'Pedagio'   ,cAliasRel,  STR0013    ,PesqPict("GIC","GIC_PED")   ,TamSx3("GIC_PED")   [1]+10)
TRCell():New(oSection2,'Seguro'    ,cAliasRel,  STR0014    ,PesqPict("GIC","GIC_SGFACU"),TamSx3("GIC_SGFACU")[1]+10)
TRCell():New(oSection2,'Total'     ,cAliasRel,  STR0015    ,PesqPict("GIC","GIC_SGFACU"),TamSx3("GIC_SGFACU")[1]+10)

//Totalizadores                          
TRFunction():New(oSection2:Cell("Tarifa"),NIL,"SUM") 
TRFunction():New(oSection2:Cell("Taxa"),NIL,"SUM")
TRFunction():New(oSection2:Cell("Pedagio"),NIL,"SUM")
TRFunction():New(oSection2:Cell("Seguro"),NIL,"SUM")
TRFunction():New(oSection2:Cell("Total"),NIL,"SUM")

Return oReport
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PrintReport(oReport)
Impressão do relatório
 
@sample		PrintReport()
 
@param		oReport - Objeto do tReport para o Relatório
 
@return		Nil
 
@author		Gislaine Sabino - Consultir
@since		03/04/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function PrintReport(oReport)
  
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local cAgencia  := ""

Ncount:= 0
count to  ncount
oReport:setmeter(ncount)

oSection2:Init()

While (!(cAliasRel)->(EOF()))

	If oReport:Cancel()
		Exit
	EndIf

	oSection2:Cell("Agencia"):SetValue ((cAliasRel)->Agencia)
	oSection2:Cell("Tarifa") :SetValue ((cAliasRel)->Tarifa)
	oSection2:Cell("Taxa")   :SetValue ((cAliasRel)->Taxa)
	oSection2:Cell("Pedagio"):SetValue ((cAliasRel)->Pedagio)
	oSection2:Cell("Seguro") :SetValue ((cAliasRel)->Seguro)
	oSection2:Cell("Total")  :SetValue ((cAliasRel)->Tarifa + (cAliasRel)->Taxa + (cAliasRel)->Pedagio + (cAliasRel)->Seguro)

	oSection2:PrintLine()

	DbSelectArea(cAliasRel)
	oReport:IncMeter()

	(cAliasRel)->(dbSkip())
End

//Fecha tabela temporária do Cálculo
If Select(cAliasTRBC) <> 0
	DbSelectArea(cAliasTRBC)
	(cAliasTRBC)->(DBCloseArea(cAliasTRBC))
EndIf
	
Return
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GR131PrCom()
Grava tabela temporária para relatórios e Cálculos de Comissão
 
@sample		GR131PrCom()
 
@return		Nil
 
@author		Gislaine Sabino - Consultir
@since		03/04/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Function GR131PrCom()

Local cOrdem4	:= ""
Local cArq4 	:= ""
Local cInd4 	:= ""
Local cOrdem 	:= ""
Local cArq 		:= ""
Local cInd 		:= ""
Local cAliasGIC := ""
Local aCampos 	:= {}
Local aCampos4 	:= {}
Local aArea		:= GetArea()

cAliasGIC := GetNextAlias()

If Select(cAliasGIC) <> 0 
	DbSelectArea(cAliasGIC)
	(cAliasGIC)->(DBCloseArea())
EndIf
				
cWhere := "%GIC.GIC_NUMCOM = ' ' AND%"
 
BeginSql  Alias cAliasGIC	//Query para buscar os ítens que ainda não foram calculados comissão conforme parâmetros
	SELECT GIC_AGENCI, GIC_NUMCOM, SUM(Tarifa) Tarifa, SUM(Taxa) Taxa, SUM(Pedagio) Pedagio, SUM(Seguro) Seguro, 0 Total  FROM (

	SELECT DISTINCT GIC.GIC_AGENCI, GIC.GIC_TAR, GIC.GIC_NUMCOM, GI9.GI9_PERTAR, (GIC.GIC_TAR *GI9.GI9_PERTAR)/100 Tarifa,
	GIC.GIC_TAX, GI9.GI9_PERTAX, (GIC.GIC_TAX *GI9.GI9_PERTAX)/100 Taxa,
	GIC.GIC_PED, GI9.GI9_PERPED, (GIC.GIC_PED *GI9.GI9_PERPED)/100 Pedagio,
	GIC.GIC_SGFACU, GI9.GI9_PERSEG, (GIC.GIC_SGFACU *GI9.GI9_PERSEG)/100 Seguro, 0 Total
		
	FROM   %Table:GIC% GIC

	INNER JOIN %Table:GI9% GI9 ON
			
	GI9.GI9_FILIAL = %xFilial:GI9% AND
	GI9.GI9_AGENCI = GIC.GIC_AGENCI AND
	GI9.%NotDel%
	INNER JOIN %Table:GI6% GI6 ON
			
	GI6.GI6_FILIAL = %xFilial:GI6% AND
	GI9.GI9_AGENCI = GI6.GI6_CODIGO AND
	GI6.%NotDel%
	
	WHERE   GIC.GIC_FILIAL =  %xFilial:GIC%  AND
	GIC.GIC_AGENCI BETWEEN %Exp:MV_PAR01% AND %Exp:MV_PAR02% AND
	GIC.GIC_DTVIAG BETWEEN %Exp:MV_PAR03% AND %Exp:MV_PAR04% AND
		
	GIC.GIC_DTVIAG BETWEEN GI9.GI9_VIGINI AND GI9.GI9_VIGFIM AND
		
	GIC.GIC_DTVIAG >= GI9.GI9_VIGINI AND
	GIC.GIC_DTVIAG <= GI9.GI9_VIGFIM AND
									
	%Exp:cWhere%
	GIC.%NotDel% ) AS CALC
		
	GROUP BY GIC_AGENCI, GIC_NUMCOM
EndSql

DbSelectArea(cAliasGIC)
(cAliasGIC)->(DbGoTop())

If Select(cAliasTRB) <> 0 //Fecha alias da Tabela Temporária caso esteja ativo
	DbSelectArea(cAliasTRB)
	(cAliasTRB)->(DBCloseArea())
EndIf

aTam:=TamSX3("GIC_FILIAL")
AAdd(aCampos4,{"FILIAL" ,"C",aTam[1],aTam[2]})

aTam:=TamSX3("GIC_AGENCI")
AAdd(aCampos4,{"AGENCIA" ,"C",aTam[1],aTam[2]})

aTam:=TamSX3("GIC_TAR")
AAdd(aCampos4,{"TARIFA" ,"N",aTam[1],aTam[2]})

aTam:=TamSX3("GIC_TAX")
AAdd(aCampos4,{"TAXA" ,"N",aTam[1],aTam[2]})

aTam:=TamSX3("GIC_PED")
AAdd(aCampos4,{"PEDAGIO" ,"N",aTam[1],aTam[2]})

aTam:=TamSX3("GIC_SGFACU")
AAdd(aCampos4,{"SEGURO" ,"N",aTam[1],aTam[2]})

aTam:=TamSX3("GIC_SGFACU")
AAdd(aCampos4,{"TOTAL" ,"N",aTam[1],aTam[2]})

aTam:=TamSX3("GIC_NUMCOM")
AAdd(aCampos4,{"NUMCOM" ,"C",aTam[1],aTam[2]})

cArq4 := CriaTrab( aCampos4, .T. )
cInd4 := Left( cArq4, 7 ) + "1"

dbUseArea( .T., , cArq4, cAliasTRB , .F., .F. ) // Acessa o arquivo e coloca na lista de arquivos abertos.

cOrdem4 := "FILIAL + AGENCIA " // Cria os índices.

IndRegua( cAliasTRB, cInd4, cOrdem4, ,.T. , )

dbSetIndex( cInd4 + OrdBagExt() ) // Agrega a lista dos índices da tabela (arquivo).

DbSelectArea(cAliasTRB)
(cAliasTRB)->(DbSetOrder(1))
DbGoTop(cAliasTRB)

While (!(cAliasGIC)->(EOF()))	// Grava comissões a pagar para as agências na tabela temporária
	(RecLock(cAliasTRB,.T.))
	(cAliasTRB)->AGENCIA  := (cAliasGIC)->GIC_AGENCI
	(cAliasTRB)->TARIFA   := (cAliasGIC)->Tarifa
	(cAliasTRB)->TAXA     := (cAliasGIC)->Taxa
	(cAliasTRB)->PEDAGIO  := (cAliasGIC)->Pedagio
	(cAliasTRB)->SEGURO   := (cAliasGIC)->Seguro
	(cAliasTRB)->TOTAL    := (cAliasGIC)->Tarifa + (cAliasGIC)->Taxa + (cAliasGIC)->Pedagio + (cAliasGIC)->Seguro
	(cAliasTRB)->NUMCOM   := (cAliasGIC)->GIC_NUMCOM
	(cAliasTRB)->(MsUnLock())

	(cAliasGIC)->(dbSkip())
End

If MV_PAR05 == 2 // Gravar tabela do cálculo

	DbSelectArea(cAliasGIC)
	(cAliasGIC)->(DbGoTop())

	If Select(cAliasTRB) <> 0
		DbSelectArea(cAliasTRB)
		(cAliasTRB)->(DBCloseArea())
	EndIf

	aTam:=TamSX3("GIC_FILIAL")
	AAdd(aCampos,{"FILIAL" ,"C",aTam[1],aTam[2]})

	aTam:=TamSX3("GIC_AGENCI")
	AAdd(aCampos,{"AGENCIA" ,"C",aTam[1],aTam[2]})

	aTam:=TamSX3("GIC_TAR")
	AAdd(aCampos,{"TARIFA" ,"N",aTam[1],aTam[2]})

	aTam:=TamSX3("GIC_TAX")
	AAdd(aCampos,{"TAXA" ,"N",aTam[1],aTam[2]})

	aTam:=TamSX3("GIC_PED")
	AAdd(aCampos,{"PEDAGIO" ,"N",aTam[1],aTam[2]})

	aTam:=TamSX3("GIC_SGFACU")
	AAdd(aCampos,{"SEGURO" ,"N",aTam[1],aTam[2]})

	aTam:=TamSX3("GIC_SGFACU")
	AAdd(aCampos,{"TOTAL" ,"N",aTam[1],aTam[2]})

	aTam:=TamSX3("GIC_NUMCOM")
	AAdd(aCampos,{"NUMCOM" ,"C",aTam[1],aTam[2]})

	cArq := CriaTrab( aCampos, .T. )
	cInd := Left( cArq, 7 ) + "1"

	dbUseArea( .T., , cArq, cAliasTRBC, .F., .F. )	// Acessa o arquivo e coloca na lista de arquivos abertos.
	cOrdem := "FILIAL + AGENCIA "	// Cria os índices.
	IndRegua( cAliasTRBC, cInd, cOrdem, ,.T. , )
	dbClearIndex()	// Libera os índices.
	dbSetIndex( cInd + OrdBagExt() )	// Agrega a lista dos índices da tabela (arquivo).

	DbSelectArea(cAliasTRBC)
	(cAliasTRBC)->(DbSetOrder(1))
	DbGoTop(cAliasTRBC)

	While (!(cAliasGIC)->(EOF())) // Grava comissões a pagar para as agências na tabela temporária
		(RecLock(cAliasTRBC,.T.))
		(cAliasTRBC)->AGENCIA  := (cAliasGIC)->GIC_AGENCI
		(cAliasTRBC)->TARIFA   := (cAliasGIC)->Tarifa
		(cAliasTRBC)->TAXA     := (cAliasGIC)->Taxa
		(cAliasTRBC)->PEDAGIO  := (cAliasGIC)->Pedagio
		(cAliasTRBC)->SEGURO   := (cAliasGIC)->Seguro
		(cAliasTRBC)->TOTAL    := (cAliasGIC)->Tarifa + (cAliasGIC)->Taxa + (cAliasGIC)->Pedagio + (cAliasGIC)->Seguro
		(cAliasTRBC)->NUMCOM  := (cAliasGIC)->GIC_NUMCOM
		(cAliasTRBC)->(MsUnLock())

		(cAliasGIC)->(dbSkip())
	End
EndIf


RestArea(aArea)

Return