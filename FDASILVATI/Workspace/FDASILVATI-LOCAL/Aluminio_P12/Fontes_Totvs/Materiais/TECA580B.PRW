#include "TECA580B.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH" 

//----------------------------------------------------------
/*/{Protheus.doc} TECA580B()
Gestão de Escalas  

@Return 	nil
@author 	Serviços
@since 		15/05/2014
/*/
//----------------------------------------------------------
Function TECA580B()

Local aColumns	:= {}
Local aFiltros	:= {}
Local cQuery		:= ""
Local cAliasGES	:= "TECA580BTRAB"
Local oDlg 		:= Nil   							// Janela Principal.
Local aSize	 	:= FWGetDialogSize( oMainWnd ) 	// Array com tamanho da janela.
Local oBrwAcessos := Nil
Local aMenu
Local nI

Private INCLUI := .T.

dbSelectArea("TFF")
dbSelectArea("ABQ")
dbSelectArea("ABB")

AjustaSX1("TEC580B")
Pergunte("TEC580B",.F.)

aInfoColumn := At580BCols()
cQuery   := At580BQuery(aInfoColum[2])

SetKey( VK_F12 ,{|| Pergunte("TEC580B",.T.), Refresh(oBrwAcessos)})//Filtro através de F12

//Cria a tela para o browse
DEFINE DIALOG oDlg TITLE STR0001 FROM aSize[1],aSize[2] TO aSize[3],aSize[4] PIXEL // STR0001//"Gestão de Escalas"
	
	oBrwAcessos := FWFormBrowse():New()	
	oBrwAcessos:SetOwner(oDlg)	
	oBrwAcessos:SetDataQuery(.T.)
	oBrwAcessos:SetQuery(cQuery)
	oBrwAcessos:SetAlias(cAliasGES)	
	oBrwAcessos:SetUseFilter( .T. )
	oBrwAcessos:SetFieldFilter(aInfoColumn[2]) 
	oBrwAcessos:SetColumns(aInfoColumn[1])
	
	oBrwAcessos:AddButton( STR0003, {|| Tx580PxC((oBrwAcessos:cAlias)->TFF_COD)} )//"Posto x Calendario"
	oBrwAcessos:AddButton( STR0004, {|| Tx580PxE((oBrwAcessos:cAlias)->TFF_COD)} )//"Posto x Escala"
	oBrwAcessos:AddButton( STR0005, {|| Tx580PxF((oBrwAcessos:cAlias)->TFF_COD)} )//"Posto x Funcionario"
	oBrwAcessos:AddButton( STR0009, {|| At580BAloc((oBrwAcessos:cAlias)->TFF_COD,1)} )//"Alocação por escala"
	oBrwAcessos:AddButton( STR0010, {|| At580BAloc((oBrwAcessos:cAlias)->TFF_COD,2)} )//"Alocação automatica"		 
	
	oBrwAcessos:DisableDetails()
	oBrwAcessos:SetDescription(STR0002)  // STR0002//"Gestão de Escalas"
	oBrwAcessos:Activate()
		
ACTIVATE DIALOG oDlg CENTERED

oBrwAcessos:DeActivate()

SetKey( VK_F12, Nil )

Return 


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At580BQuery

Query com os dados da gestão de escala

@author 	Serviços
@since 		14/05/2014
@version 	P12
	
@return	cQuery - Query com as informações da gestão de escala
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At580BQuery(aColumns)

Local cQuery := ""
Local nI := 1

cQuery += "SELECT "
For nI := 1 To Len(aColumns)
	cQuery += " "+aColumns[nI][1]+","
Next nI

cQuery := substr(cQuery, 1, Len(cQuery)-1)

cQuery += " FROM " + RetSqlName("TFF") + " TFF "
cQuery += "JOIN " + RetSqlName("CN9") + " CN9 ON " 
cQuery += "	CN9.CN9_FILIAL = '" + xFilial("CN9") + "' AND "
cQuery += "	CN9.CN9_NUMERO = TFF.TFF_CONTRT AND "   
cQuery += "	CN9.CN9_REVISA = TFF.TFF_CONREV AND " 
cQuery += "	CN9.CN9_SITUAC = '05' AND "
cQuery += "	CN9.D_E_L_E_T_ = ' ' "

cQuery += "JOIN " + RetSqlName("TFL") + " TFL ON " 
cQuery += "	TFL.TFL_FILIAL = '" + xFilial("TFL") + "' AND "
cQuery += "	TFL.TFL_CODIGO = TFF.TFF_CODPAI AND "   
cQuery += "	TFL.D_E_L_E_T_ = ' ' "

cQuery += "JOIN " + RetSqlName("TFJ") + " TFJ ON " 
cQuery += "	TFJ.TFJ_FILIAL = '" + xFilial("TFJ") + "' AND "
cQuery += "	TFJ.TFJ_CODIGO = TFL.TFL_CODPAI AND "
cQuery += "	TFJ.TFJ_STATUS = '1' AND " //Filtra somente orçamento de serviços ativo      
cQuery += "	TFJ.D_E_L_E_T_ = ' ' "

cQuery += "LEFT JOIN " + RetSqlName("ABS") + " ABS ON " 
cQuery += "	ABS.ABS_FILIAL = '" + xFilial("ABS") + "' AND " 
cQuery += "	ABS.ABS_LOCAL = TFF.TFF_LOCAL AND " 
cQuery += "	ABS.D_E_L_E_T_ = ' ' " 

cQuery += "LEFT JOIN "+RetSqlName("SA1") + " SA1 ON "
cQuery += "	SA1.A1_FILIAL = '" + xFilial("SA1") + "' AND " 
cQuery += "	SA1.A1_COD = ABS.ABS_CODIGO AND " 
cQuery += "	SA1.A1_LOJA = ABS.ABS_LOJA AND " 
cQuery += "	SA1.D_E_L_E_T_ = ' ' "

cQuery += "LEFT JOIN " + RetSqlName("SB1") + " SB1 ON "
cQuery += "	SB1.B1_FILIAL = '" + xFilial("SB1") + "' AND "
cQuery += "	SB1.B1_COD = TFF.TFF_PRODUT AND " 
cQuery += "	SB1.D_E_L_E_T_ = ' ' "

cQuery += "LEFT JOIN " + RetSqlName("SRJ") + " SRJ ON " 
cQuery += "	SRJ.RJ_FILIAL = '" + xFilial("SRJ") + "' AND " 
cQuery += "	SRJ.RJ_FUNCAO = TFF.TFF_FUNCAO AND  "
cQuery += "	SRJ.D_E_L_E_T_ = ' ' "

cQuery += "WHERE TFF.TFF_FILIAL = '" + xFilial("TFF") + "' AND "
cQuery += "	TFF.TFF_CONTRT BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' AND "
cQuery += "	ABS.ABS_CODIGO BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR03+"' AND "
cQuery += "	ABS.ABS_LOJA BETWEEN '"+MV_PAR02+"' AND '"+MV_PAR04+"' AND "
cQuery += " TFF.TFF_CODSUB = '      '  AND TFF.D_E_L_E_T_ = ' ' "
cQuery += "ORDER BY TFF.TFF_LOCAL, TFF.TFF_CONTRT, TFF.TFF_CONREV"  

Return(cQuery)


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At580BCols

Colunas e filtros para o browse com os dados da gestão de escala

@author 	Serviços
@since 		14/05/2014
@version 	P12

@return	aInfoColumn - [aColumns - Colunas para o browse, aFiltros - Descrição dos filtros do Browse]
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At580BCols()

Local nI		 := 0 
Local aColumns := {}
Local aFiltros := {}
Local cCampo   := ''
Local nLinha   := 0
Local aCampos := { "TFF_LOCAL", "ABS_DESCRI", "A1_COD", "A1_LOJA", "A1_NOME", "TFF_COD", "TFF_PRODUT", "B1_DESC", "TFF_QTDVEN",; 
					  "TFF_CONTRT", "TFF_ESCALA", "TFF_TURNO", "TFF_FUNCAO", "RJ_DESC" }

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

For nI:=1 To Len(aCampos)

	If SX3->(dbSeek(aCampos[nI]))
	
		cCampo := AllTrim(SX3->X3_CAMPO)
		
		AAdd(aColumns,FWBrwColumn():New())
		nLinha := Len(aColumns)
	   	aColumns[nLinha]:SetType(SX3->X3_TIPO)
	   	aColumns[nLinha]:SetTitle(X3Titulo())
		aColumns[nLinha]:SetSize(SX3->X3_TAMANHO)
		aColumns[nLinha]:SetDecimal(SX3->X3_DECIMAL)		
		aColumns[nLinha]:SetData(&("{||" + cCampo + "}"))
		
		aadd(aFiltros,{cCampo,X3Titulo(),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE})
		
	EndIf
	
Next nI

SX3->(dbCloseArea())

Return{aColumns, aFiltros}


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At580BAloc
Rotinas para a alocação do recurso selecionado  

@author 	Serviços
@since 		03/07/2014
@version 	P12

/*/
//--------------------------------------------------------------------------------------------------------------------
Function At580BAloc( cCodTFF, nOpcx )

Local lConfirm

AjustaSX1("TEC580BE")
AjustaSX1("TEC580BA")

If nOpcx == 1 // Alocação por escala
	
	If Pergunte( "TEC580BE", .T. )
	
		dbSelectArea("TFF")
		TFF->(dbSetOrder(1))
		
		If TFF->(dbSeek(xFilial("TFF")+cCodTFF))
			lConfirm := ( FWExecView( STR0009, "VIEWDEF.TECA330A", MODEL_OPERATION_UPDATE, /*oDlg*/, {||.T.} /*bCloseOk*/, ;  //  "Alocacao por escala" 
										{||.T.}/*bOk*/,/*nReducao*/, /*aButtons*/, {||.T.}/*bCancel*/ ) == 0 )								
		EndIf									
										
	EndIf

ElseIf nOpcx == 2 // Alocação por escala

	If Pergunte( "TEC580BA", .T. )					
		At330AloAut( MV_PAR01, MV_PAR02, MV_PAR03, MV_PAR04, MV_PAR05, MV_PAR06, MV_PAR07, MV_PAR08, MV_PAR09, MV_PAR10, MV_PAR11, MV_PAR12 )	
	EndIf			
	
EndIf

Return(Nil)


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tx580PxC

Chamada do relacionamento Feriado X Posto 

@author 	Serviços
@since 		08/04/2014
@version 	P12

/*/
//--------------------------------------------------------------------------------------------------------------------
Function Tx580PxC(cCodTFF)

Local nPercReducao := 50                

//Foi necessario abrir o SX3
DbSelectArea("SX3")
SX3->(DbSetOrder(1))

DbSelectArea("TFF")
TFF->(DbSetOrder(1))
	
If TFF->(DbSeek(xFilial("TFF")+cCodTFF))
	FWExecView(Upper(STR0006),"VIEWDEF.TECA580D",MODEL_OPERATION_UPDATE,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,nPercReducao)	//"Relacionamento FeriadoxPosto"
EndIf

Return(.T.)


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tx580PxE

Chamada para o relacionamento  Posto X Escala

@author 	Serviços
@since 		08/04/2014
@version 	P12

/*/
//--------------------------------------------------------------------------------------------------------------------
Function Tx580PxE(cCodTFF)

Local nPercReducao := 50                

//Foi necessario abrir o SX3
DbSelectArea("SX3")
SX3->(DbSetOrder(1))

DbSelectArea("TFF")
TFF->(DbSetOrder(1))
	
If TFF->(DbSeek(xFilial("TFF")+cCodTFF))
	FWExecView(Upper(STR0007),"VIEWDEF.TECA580C",MODEL_OPERATION_UPDATE,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,nPercReducao)	//"Relacionamento PostoXEscala"
EndIf

Return(.T.)


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tx580PxE

Chamada para o relacionamento  Posto X Funcionario

@author 	Serviços
@since 		08/04/2014
@version 	P12

/*/
//--------------------------------------------------------------------------------------------------------------------
Function Tx580PxF(cCodTFF)

//Foi necessario abrir o SX3
DbSelectArea("SX3")
SX3->(DbSetOrder(1))

DbSelectArea("TFF")
TFF->(DbSetOrder(1))
	
If TFF->(DbSeek(xFilial("TFF")+cCodTFF))
	FWExecView(Upper(STR0008),"VIEWDEF.TECA580E",MODEL_OPERATION_UPDATE,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/)	//"Relacionamento PostoXFuncionario"	
EndIf

Return(.T.)

Static Function Refresh(oBrowse)
	Local aInfoColumn := At580BCols()
	Local cQuery   	:= At580BQuery(aInfoColum[2])	
	
	oBrowse:SetQuery(cQuery)
	
	oBrowse:Refresh( .T. )
	oBrowse:ExecuteFilter()
Return


//------------------------------------------------------------------------------
/*/{Protheus.doc} AjustaSX1

Ajusta as perguntas para a visualização da escala

@sample 	AjustaSX1()

@return	Nil 
@author	Serviços
@since		01/07/2014       
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function AjustaSX1(cPerg)

Local nTamSA1Cod := TAMSX3('A1_COD')[1]
Local nTamSA1Loj	:= TAMSX3('A1_LOJA')[1]
Local nTamCont	:= TAMSX3('CN9_NUMERO')[1]

If cPerg == "TEC580BE"

	PutSx1( cPerg,"01", "Alocação de ?"		, " ", " ", "mv_ch1", "D", 8, 0, 0, "G", "", ""   , "", "", "MV_PAR01", Nil	, Nil,	Nil, Nil, Nil    	, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Informe a data inicial para alocacao"} )
	PutSx1( cPerg,"02", "Alocação Ate ?"		, " ", " ", "mv_ch2", "D", 8, 0, 0, "G", "", ""   , "", "", "MV_PAR02", Nil	, Nil,	Nil, Nil, Nil    	, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Informe a data final para alocacao"} )
		
	PutSx1( cPerg,"03", "Apresentar agendas ?", " ", " ", "mv_ch3", "C", 1, 0, 1, "C", "", ""   , "", "", "MV_PAR03", "Geradas", Nil, Nil, Nil, "Não Geradas"	, Nil, Nil, "Todas", Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Deseja visualizar as agendas geradas, não geradas ou todas ?"} )
	PutSx1( cPerg,"04", "Apresenta folgas ?"  , " ", " ", "mv_ch4", "C", 1, 0, 1, "C", "", ""   , "", "", "MV_PAR04", "Sim"    , Nil, Nil, Nil, "Não"	       , Nil, Nil, Nil    , Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Deseja visualizar as folgas das agendas ?"} )
	
ElseIf cPerg == "TEC580BA"

	PutSx1( cPerg,"01", "Escala De ?"   , " ", " ", "mv_ch1", "C", TAMSX3('TFF_ESCALA')[1], 0, 0, "G", "", "TDW"   , "", "", "MV_PAR01", Nil	, Nil,	Nil, Nil, Nil		, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Selecione a escala inicial para efetuar a alocação dos atendentes"} )
	PutSx1( cPerg,"02", "Escala Ate ?"  , " ", " ", "mv_ch2", "C", TAMSX3('TFF_ESCALA')[1], 0, 0, "G", "", "TDW"   , "", "", "MV_PAR02", Nil	, Nil,	Nil, Nil, Nil		, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Selecione a escala final para efetuar a alocação dos atendentes"} )
	PutSx1( cPerg,"03", "Contrato De ?" , " ", " ", "mv_ch3", "C", TAMSX3('TFF_CONTRT')[1], 0, 0, "G", "", "CN9001", "", "", "MV_PAR03", Nil	, Nil,	Nil, Nil, Nil		, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Selecione o contrato inicial para efetuar a alocação dos atendentes"} )
	PutSx1( cPerg,"04", "Contrato Ate ?", " ", " ", "mv_ch4", "C", TAMSX3('TFF_CONTRT')[1], 0, 0, "G", "", "CN9001", "", "", "MV_PAR04", Nil	, Nil,	Nil, Nil, Nil		, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Selecione o contrato final para efetuar a alocação dos atendentes"} )
	PutSx1( cPerg,"05", "Posto De ?" 	 , " ", " ", "mv_ch5", "C", TAMSX3('TFF_LOCAL')[1], 0, 0, "G", "", "ABS"   , "", "", "MV_PAR05", Nil	, Nil,	Nil, Nil, Nil		, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Selecione o posto inicial para efetuar a alocação dos atendentes"} )
	PutSx1( cPerg,"06", "Posto Ate ?" 	 , " ", " ", "mv_ch6", "C", TAMSX3('TFF_LOCAL')[1], 0, 0, "G", "", "ABS"   , "", "", "MV_PAR06", Nil	, Nil,	Nil, Nil, Nil		, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Selecione o posto final para efetuar a alocação dos atendentes"} )
	PutSx1( cPerg,"07", "Data Inicial ?", " ", " ", "mv_ch7", "D", 08, 0, 0, "G", "", ""      , "", "", "MV_PAR07", Nil	, Nil,	Nil, Nil, Nil    	, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Informe a data inicial para alocacao"} )
	PutSx1( cPerg,"08", "Data Final ?"	 , " ", " ", "mv_ch8", "D", 08, 0, 0, "G", "", ""      , "", "", "MV_PAR08", Nil	, Nil,	Nil, Nil, Nil    	, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Informe a data final para alocacao"} )
	PutSx1( cPerg,"09", "Cliente De ?"	 , " ", " ", "mv_ch9", "C", TAMSX3('A1_COD')[1], 0, 0, "G", "", "SA1"      , "", "", "MV_PAR09", Nil	, Nil,	Nil, Nil, Nil    	, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Informe de que cliente para alocacao"} )
	PutSx1( cPerg,"10", "Loja De ?" 	 , " ", " ","mv_ch10", "C", TAMSX3('A1_LOJA')[1], 0, 0, "G", "", ""      , "", "", "MV_PAR10", Nil	, Nil,	Nil, Nil, Nil    	, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Informe a loja de para cliente de alocacao"} )
	PutSx1( cPerg,"11", "Cliente Ate ?"	 , " ", " ","mv_ch11", "C", TAMSX3('A1_COD')[1], 0, 0, "G", "", "SA1"      , "", "", "MV_PAR11", Nil	, Nil,	Nil, Nil, Nil    	, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Informe de que cliente para alocacao"} )
	PutSx1( cPerg,"12", "Loja Ate ?" 	 , " ", " ","mv_ch12", "C", TAMSX3('A1_LOJA')[1], 0, 0, "G", "", ""      , "", "", "MV_PAR12", Nil	, Nil,	Nil, Nil, Nil    	, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Informe a loja ate do cliente de alocacao"} )

ElseIf cPerg == "TEC580B"
	PutSx1( cPerg,"01", "Cliente De ?"	 , " ", " ","mv_ch1", "C", nTamSA1Cod	, 0, 0, "G", "", "SA1"  		, "", "", "MV_PAR01", Nil	, Nil,	Nil, Replicate(" ", nTamSA1Cod), Nil    	, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Informe cliente para filtro"} )
	PutSx1( cPerg,"02", "Loja De ?" 	 , " ", " ","mv_ch2", "C", nTamSA1Loj	, 0, 0, "G", "", ""     	 	, "", "", "MV_PAR02", Nil	, Nil,	Nil, Replicate(" ", nTamSA1Loj), Nil    	, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Informe a loja do cliente para filtro"} )
	PutSx1( cPerg,"03", "Cliente Ate ?" , " ", " ","mv_ch3", "C", nTamSA1Cod	, 0, 0, "G", "", "SA1"   	, "", "", "MV_PAR03", Nil	, Nil,	Nil, Replicate("Z", nTamSA1Cod), Nil    	, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Informe cliente para filtro"} )
	PutSx1( cPerg,"04", "Loja Ate ?" 	 , " ", " ","mv_ch4", "C", nTamSA1Loj	, 0, 0, "G", "", ""      	, "", "", "MV_PAR04", Nil	, Nil,	Nil, Replicate("Z", nTamSA1Loj), Nil    	, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"nforme a loja do cliente para filtro"} )
	PutSx1( cPerg,"05", "Contrato De ?" , " ", " ","mv_ch5", "C", nTamCont	, 0, 0, "G", "", "CN9001"	, "", "", "MV_PAR05", Nil	, Nil,	Nil, Replicate(" ", nTamCont) , Nil		, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Selecione o contrato inicial para filtro"} )
	PutSx1( cPerg,"06", "Contrato Ate ?", " ", " ","mv_ch6", "C", nTamCont	, 0, 0, "G", "", "CN9001"	, "", "", "MV_PAR06", Nil	, Nil,	Nil, Replicate("Z", nTamCont)	 , Nil		, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Selecione o contrato final para filtro"} )	
EndIf	

Return(Nil)