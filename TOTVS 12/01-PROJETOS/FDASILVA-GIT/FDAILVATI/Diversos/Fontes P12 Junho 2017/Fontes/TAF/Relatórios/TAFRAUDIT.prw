#INCLUDE "PROTHEUS.CH"     
#INCLUDE "REPORT.CH"
#INCLUDE "TAFRAUDIT.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFRAUDIT 
Relatório de Auditoria TAF

@Author Evandro dos Santos Oliveira
@Since 02/04/2015
@Version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFRAUDIT()
 
	Local   cPerg   := PadR ("TAFRAUD", Len (SX1->X1_GRUPO))
	Private cRecSet := ""
	
	If FwIsTopCon()
		If FwATDBMSAp()
			If TRepInUse()
				oReport := ReportDef(cPerg)
				oReport:oPage:nPaperSize := 9 
				oReport:PrintType := 1                                
				oReport:PrintDialog()
				FwATTDropLog(cRecSet)
			Else
				Aviso(STR0001,STR0047,{"OK"},1) //"TReport não disponível no repositório"	
			EndIf
		Else
			Aviso(STR0001,STR0048,{"OK"},1) //"AuditTrail não homologado para esta versão de Banco de Dados"	
		EndIf	
	Else
		Aviso(STR0001,STR0046,{"OK"},1) //"Relatório de Auditoria TAF"#"Funcionalidade disponível apenas em base de dados Top Connect !"
	EndIf

Return Nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportDef
Relatório de Auditoria TAF

@Author Evandro dos Santos Oliveira
@Since 02/04/2015
@Version 1.0

@param cPerg - Nome do Grupo de Perguntas.

@return oReport - Objeto do Relatório.
/*/ 
//-------------------------------------------------------------------
Static Function ReportDef(cPerg)

	Local oSection := Nil
	Local oReport  := Nil 
	Local cTitulo  := STR0001 //'Relatório de Auditoria TAF'      
	Local cDesc    := STR0002 //'Este relatório extrai informações dos Logs do AuditTrail informando as manutenções efetuadas nas tabelas TAF'       
	Local nX		 := 1
	Local aOrdem	 := {}
	

	oReport := TReport():New('TAFRLALT',cTitulo,cPerg,{|oReport|PrintReport(oReport,cPerg)},cDesc)
	
	oSection := TRSection():New(oReport,STR0003) //'Auditoria tabelas TAF'        
	oSection:SetLeftMargin(5) 
	oSection:SetHeaderPage(.T.) //Unico cabecalho por pagina   
	
	AAdd( aOrdem, STR0004 ) //"Data+Campo+Usuário"       
	AAdd( aOrdem, STR0005 ) //"Origem/Programa+Usuário+Data"      
	AAdd( aOrdem, STR0006 ) //"Campo+Usuário+Data"   
	AAdd( aOrdem, STR0007 ) //"Usuário+Data+Campo"       
	AAdd( aOrdem, STR0008 ) //"Operação+Data+Campo"    
	
	For nX := 1 to Len(aOrdem)
		TROrder():New(oSection,nX,aOrdem[nX])
	Next nX

	oCampo   := TRCell():New(oSection,'TMP_FIELD'		,,STR0009	,/*cPicture*/	,18,/*lPixel*/,/*bBlock*/		,/*cAlign*/,.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,.T.,/*nClrBack*/,/*nClrFore*/,/*lBold*/) //"Campo"	
	oVlrAnt  := TRCell():New(oSection,'TMP_COLD'		,,STR0010	,/*cPicture*/	,20,/*lPixel*/,/*bBlock*/		,/*cAlign*/,.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,.T.,/*nClrBack*/,/*nClrFore*/,/*lBold*/) //"Valor Antigo"
	oVlrAtu  := TRCell():New(oSection,'TMP_CNEW'		,,STR0011	,/*cPicture*/	,20,/*lPixel*/,/*bBlock*/		,/*cAlign*/,.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,.T.,/*nClrBack*/,/*nClrFore*/,/*lBold*/) //"Valor Atual"
	oUserErp := TRCell():New(oSection,'TMP_USER'		,,STR0012	,/*cPicture*/	,45,/*lPixel*/,/*bBlock*/		,/*cAlign*/,.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,.T.,/*nClrBack*/,/*nClrFore*/,/*lBold*/) //"Usuário Erp"
	oOper	  := TRCell():New(oSection,'TMP_OPERATI'	,,STR0013	,/*cPicture*/	,19,/*lPixel*/,{||ValidOp()}	,/*cAlign*/,.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,.T.,/*nClrBack*/,/*nClrFore*/,/*lBold*/) //"Operação"	
	oData	  := TRCell():New(oSection,'TMP_DTIME'		,,STR0014	,/*cPicture*/	,10,/*lPixel*/,{||ValidDt("D")}	,/*cAlign*/,.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,.T.,/*nClrBack*/,/*nClrFore*/,/*lBold*/) //"Data"
	oHora	  := TRCell():New(oSection,'TMP_DTIME'		,,STR0015	,/*cPicture*/	,08,/*lPixel*/,{||ValidDt("H")}	,/*cAlign*/,.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,.T.,/*nClrBack*/,/*nClrFore*/,/*lBold*/) //"Hora"
	oOK		  := TRCell():New(oSection,'TMP_OK'		,,STR0016	,/*cPicture*/	,18,/*lPixel*/,{||ValidSt()}	,/*cAlign*/,.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,.T.,/*nClrBack*/,/*nClrFore*/,/*lBold*/) //"Situação"
	oOrigem  := TRCell():New(oSection,'TMP_PROGRAM'	,,STR0017	,/*cPicture*/	,10,/*lPixel*/,{||ValidOr()}	,/*cAlign*/,.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,.T.,/*nClrBack*/,/*nClrFore*/,/*lBold*/) //"Origem"	
	oRecNo	  := TRCell():New(oSection,'TMP_RECNO'		,,STR0018	,'9999999999' ,10,/*lPixel*/,/*bBlock*/	  	,/*cAlign*/,.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,.T.,/*nClrBack*/,/*nClrFore*/,/*lBold*/) //"RecNo"
	
	oType	  := TRCell():New(oSection,'TMP_TYPE'		,,STR0019	,/*cPicture*/	,01,/*lPixel*/,/*bBlock*/		,/*cAlign*/,.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,.T.,/*nClrBack*/,/*nClrFore*/,/*lBold*/) //"Tipo"
	oUserBd  := TRCell():New(oSection,'TMP_UDB'		,,STR0020	,/*cPicture*/	,30,/*lPixel*/,/*bBlock*/		,/*cAlign*/,.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,.T.,/*nClrBack*/,/*nClrFore*/,/*lBold*/) //"Usuário BD"
	oIp		  := TRCell():New(oSection,'TMP_HOSTNAM'	,,STR0021	,/*cPicture*/	,30,/*lPixel*/,/*bBlock*/		,/*cAlign*/,.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,.T.,/*nClrBack*/,/*nClrFore*/,/*lBold*/) //"Ip"
	oRotina  := TRCell():New(oSection,'TMP_PROGRAM'	,,STR0022	,/*cPicture*/	,30,/*lPixel*/,/*bBlock*/		,/*cAlign*/,.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,.T.,/*nClrBack*/,/*nClrFore*/,/*lBold*/) //"Rotina"
	oChave	  := TRCell():New(oSection,'TMP_UNQ'		,,STR0023	,/*cPicture*/	,30,/*lPixel*/,/*bBlock*/		,/*cAlign*/,.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,.T.,/*nClrBack*/,/*nClrFore*/,/*lBold*/) //"Chave Única"

	oType:lUserEnabled 	:= .F.
	oUserBd:lUserEnabled := .F.
	oIp:lUserEnabled 		:= .F.
	oRotina:lUserEnabled := .F.
	oChave:lUserEnabled 	:= .F.
	
Return (oReport)

//----------------------------------------------------------------------
/*/{Protheus.doc} PrintReport
Realiza a Impressão do Relatório

@author Evandro dos Santos Oliveira
@since 02/04/2015
@version 1.0	

@param oReport	- Objeto do Relatório
@param cPerg  	- Grupo de Perguntas

@return Nil
/*/
//------------------------------------------------------------------------
Static Function PrintReport(oReport,cPerg)
    
	Local oSection	:= oReport:Section(1)
	Local aOrdem 		:= {} 
	Local cOrdem		:= ""
	Local aTables  	:= {}
	Local cFilter  	:= ""
	Local dDataDe  	:= CTOD("  /  /  ")
	Local dDataFim 	:= CTOD("  /  /  ")
	Local cAftFil	 	:= ""
	Local aTabelas	:= {}
	Local nX		 	:= 0

	AAdd( aOrdem, "TMP_DTIME		, TMP_FIELD	, TMP_USER" 	)
	AAdd( aOrdem, "TMP_PROGRAM	, TMP_DTIME	, TMP_FIELD" 	)
	AAdd( aOrdem, "TMP_FIELD		, TMP_USER		, TMP_DTIME" 	)
	AAdd( aOrdem, "TMP_USER		, TMP_DTIME	, TMP_FIELD" 	)
	AAdd( aOrdem, "TMP_OPERATI	, TMP_DTIME	, TMP_FIELD" 	)
	
	nOrder := oSection:nOrder
	cOrdem := aOrdem[nOrder]
	oSection:nOrder := 0


	Pergunte(cPerg,.F.)
	MakeSqlExp(cPerg)
	
	/*+----------------------------+
	  | Tratamento dos Parâmetros  |
	  +----------------------------+*/ 	
	If mv_par01 == 1
		cFilter += " TMP_PROGRAM IN ('TAFAINTEG','TAFA500','CFGA600','') "
	ElseIf mv_par01 == 2 
		cFilter += " TMP_PROGRAM NOT IN ('TAFAINTEG','TAFA500','CFGA600','') "
	EndIf
	//Datas
	dDataDe  := mv_par02
	dDataFim := mv_par03
	
	//Tabelas
	If !Empty(AllTrim(mv_par04)) .And. !Empty(AllTrim(mv_par05))
		aTables := {mv_par04,mv_par05}
	Else
		aTables := {"C00","CZZ"}
	EndIf	
	
	//Operação
	If mv_par06 == 2 
		cFilter += IIf (!Empty(AllTrim(cFilter)),' AND ','')
		cFilter += " OPERATI <> 'I' "	
	EndIf
	
	If mv_par07 == 2 
		cFilter += IIf (!Empty(AllTrim(cFilter)),' AND ','')
		cFilter += " OPERATI <> 'U' "	
	EndIf
	
	If mv_par08 == 2 
		cFilter += IIf (!Empty(AllTrim(cFilter)),' AND ','')
		cFilter += " OPERATI <> 'X' "	
	EndIf
	
	//Usuário
	If !Empty(AllTrim(mv_par10)) 
		cFilter += IIf (!Empty(AllTrim(cFilter)),' AND ','')
		cFilter += " TMP_USER = '" + AllTrim(mv_par10) + "'" 	
	EndIf
	
	/*+---------------------------------------------+
	  | Filtro pós consolidação para as tabelas TAF |
	  +---------------------------------------------+*/ 
	aTabelas := TAFRotinas()
	
    //Situação
	If mv_par09 == 1
		cAftFil += " TMP_OK = '1' "
	ElseIf mv_par09 == 2 
		cAftFil += " TMP_OK = '2' "
	EndIf
	
	cAftFil += IIf (!Empty(AllTrim(cAftFil)),' AND ','')
	cAftFil += " TMP_PROGRAM IN ('TAFAINTEG','TAFA500','CFGA600',''"
	
	//Rotinas Fiscais
	For nX := 1 To Len(aTabelas)
		cAftFil += ",'" + aTabelas[nX][1] + "'"	
	Next nX
	
	cAftFil += ")"
	
	FWMsgRun(,{||cRecSet := FwATTViewLog(aTables,cFilter,cOrdem,cAftFil,dDataDe,dDataFim) },,STR0049) //"Executando Importação dos arquivos... "

	oReport:Section(1):cAlias := cRecSet
	oSection:Print()   
	oSection:Finish() 
	
Return Nil   

//----------------------------------------------------------------------
/*/{Protheus.doc} ValidOp
Realiza o tratamento do campo Operação

@author Evandro dos Santos Oliveira
@since 02/04/2015
@version 1.0	

@return Nil
/*/
//------------------------------------------------------------------------
Static Function ValidOp()

	Local cOper := ""
	
	If Type("TMP_OPERATI") <> "U"
		If TMP_OPERATI == "I"
			cOper := STR0026
		ElseIf TMP_OPERATI == "X" .And. TMP_DELET = '*'
			cOper := STR0027
		ElseIf TMP_OPERATI == "X" .And. TMP_DELET = ' '
			cOper := STR0028
		ElseIf TMP_OPERATI == "U"
			cOper := STR0029
		ElseIf TMP_OPERATI == "D"
			cOper := STR0030
		End
	EndIf
	
Return (cOper)

//----------------------------------------------------------------------
/*/{Protheus.doc} ValidDt
Realiza o tratamento do campo Data/Hora

@author Evandro dos Santos Oliveira
@since 02/04/2015
@version 1.0	

@param cTipo - D=Data,H=Hora (Defalut = Data)

@return cData - Data ou Hora Convertida
/*/
//------------------------------------------------------------------------
Static Function ValidDt(cTipo)

	Local cData := ""
	
	If Type("TMP_DTIME") <> "U"
		If cTipo == "H" 
			cData := Substr(AllTrim(TMP_DTIME),12,8)
		Else
			cData := Substr(AllTrim(TMP_DTIME),9,2) + "/"
			cData += Substr(AllTrim(TMP_DTIME),6,2) + "/"
			cData += Substr(AllTrim(TMP_DTIME),1,4)	
		EndIf
	EndIf
	
Return (cData)

//----------------------------------------------------------------------
/*/{Protheus.doc} ValidSt
Realiza o tratamento do campo Situação

@author Evandro dos Santos Oliveira
@since 02/04/2015
@version 1.0	

@return cSit - Situação formatada
/*/
//------------------------------------------------------------------------
Static Function ValidSt()

	Local cSit := ""
	
	If Type("TMP_OK") <> "U"
		cSit := IIf(AllTrim(TMP_OK) == "1",STR0024,IIf(AllTrim(TMP_OK) == "2",STR0025,""))	
	EndIf

Return (cSit) 

//----------------------------------------------------------------------
/*/{Protheus.doc} ValidOr
Realiza o tratamento do campo Origem

@author Evandro dos Santos Oliveira
@since 02/04/2015
@version 1.0	

@return Origem - Origem formatada
/*/
//------------------------------------------------------------------------
Static Function ValidOr()

	Local Origem := ""
	
	If Type("TMP_PROGRAM") <> "U"
		Origem := IIf(AllTrim(TMP_PROGRAM) $ "TAFAINTEG|TAFA500|CFGA600",STR0031,STR0032)
	EndIf	
	
Return (Origem) 

//-------------------------------------------------------------------
/*/{Protheus.doc} SchedDef
Informacoes de definicao dos parametros do schedule
@Return  Array com as informacoes de definicao dos parametros do schedule
		 Array[x,1] -> Caracter, Tipo: "P" - para Processo, "R" - para Relatorios
		 Array[x,2] -> Caracter, Nome do Pergunte
		 Array[x,3] -> Caracter, Alias(para Relatorio)
		 Array[x,4] -> Array, Ordem(para Relatorio)
		 Array[x,5] -> Caracter, Titulo(para Relatorio)

@author Evandro dos Santos Oliveira
@since  07/04/2015
@version 1.0

/*///----------------------------------------------------------------
Static Function SchedDef()

	Local aParam  := {}
	Local aOrdem  := {}

	AAdd( aOrdem, STR0004 ) //"Data+Campo+Usuário"       
	AAdd( aOrdem, STR0005 ) //"Origem/Programa+Usuário+Data"      
	AAdd( aOrdem, STR0006 ) //"Campo+Usuário+Data"   
	AAdd( aOrdem, STR0007 ) //"Usuário+Data+Campo"       
	AAdd( aOrdem, STR0008 ) //"Operação+Data+Campo"   

	aParam := { "R";				//Tipo R para relatorio P para processo
	            ,"TAFRAUD";		//Pergunte do relatorio, caso nao use passar ParamDef
	            ,;				//Alias
	            ,aOrdem;			//Array de ordens
	            ,STR0001}		//Titulo

Return ( aParam )

