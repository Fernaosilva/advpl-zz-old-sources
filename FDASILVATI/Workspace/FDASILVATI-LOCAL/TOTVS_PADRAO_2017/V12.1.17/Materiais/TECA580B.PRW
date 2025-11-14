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

//Foram Criadas as variáveis para controle do PONA080
Private INCLUI := .T.
Private ALTERA := .F.

dbSelectArea("TFF")
dbSelectArea("ABQ")
dbSelectArea("ABB")

//Criacao dos tipos de movimentos PADROES do sistema caso nao existam
At690Unit()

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
	oBrwAcessos:AddButton( STR0013, {|| At580GerMem((oBrwAcessos:cAlias)->TFF_CONTRT,(oBrwAcessos:cAlias)->TFF_CONREV) },,,, .F., 2 )	//"Memorando"
	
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
					  "TFF_CONTRT","TFF_CONREV", "TFF_ESCALA", "TFF_TURNO", "TFF_FUNCAO", "RJ_DESC" }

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

Local lRh := FindFunction("U_PNMSESC") .And. FindFunction("U_PNMSCAL") 

Local lConfirm

If lRh
	If nOpcx == 1 // Alocação por escala
			dbSelectArea("TFF")
			TFF->(dbSetOrder(1))
			
		If TFF->(dbSeek(xFilial("TFF")+cCodTFF)) .AND. TFF->TFF_ENCE != '1'
			If Pergunte( "TEC580BE", .T. )
				lConfirm := ( FWExecView( STR0009, "VIEWDEF.TECA330A", MODEL_OPERATION_UPDATE, /*oDlg*/, {||.T.} /*bCloseOk*/, ;  //  "Alocacao por escala" 
											{||.T.}/*bOk*/,/*nReducao*/, /*aButtons*/, {||.T.}/*bCancel*/ ) == 0 )								
			EndIf									
		Else
			Help(,,"AT580ENCPOST",,STR0019,1,0) //"Posto Encerrado, não poderá gerar novas agendas"
		EndIf
	ElseIf nOpcx == 2 // Alocação automática
	
		If Pergunte( "TEC580BA", .T. )					
			At330AloAut( MV_PAR01, MV_PAR02, MV_PAR03, MV_PAR04, MV_PAR05, MV_PAR06, MV_PAR07, MV_PAR08, MV_PAR09, MV_PAR10, MV_PAR11, MV_PAR12, MV_PAR13, MV_PAR14 )	
		EndIf			
		
	EndIf
Else
	Help( " ", 1, STR0011, Nil, STR0012, 1 )  //"Atenção"#"Para que seja possivel executar essa rotina, aplique o patch para as configurações do RH!"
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
	
If TFF->(DbSeek(xFilial("TFF")+cCodTFF)) .AND. TFF->TFF_ENCE != '1' 
	FWExecView(Upper(STR0008),"VIEWDEF.TECA580E",MODEL_OPERATION_UPDATE,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/)	//"Relacionamento PostoXFuncionario"	
Else
	Help(,,"AT580ENCPOST",,STR0019,1,0) //"Posto Encerrado, não poderá gerar novas agendas"
EndIf

Return(.T.)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Refresh
@author 	Serviços
@since 		08/04/2014
@version 	P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function Refresh(oBrowse)
	Local aInfoColumn := At580BCols()
	Local cQuery   	:= At580BQuery(aInfoColum[2])	
	
	oBrowse:SetQuery(cQuery)
	
	oBrowse:Refresh( .T. )
	oBrowse:ExecuteFilter()
Return


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At580GerMem
@since        05/02/2015
@version      12
@sample       At580GerMem(cNumContr, cRevContr)		
@param        cNumContr - Numero do Contrato
@param        cRevContr - Numero da Revisao
@return       lRet, Retorno logico
@description Realiza consistencias e chama tela de memorando
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At580GerMem(cNumContr, cRevContr)

Local lRet      := .F.
Local aAreaMe   := GetArea()
Local cAliasCN9 := GetNextAlias()
Local cMaxRev   := Space(TamSX3("CN9_REVISA")[1])

// Somente podera gerar o memorando para contratos vigentes
If ! Empty(cNumContr)
	DbSelectArea("CN9")
	CN9->(DbSetOrder(1)) // CN9_FILIAL, CN9_NUMERO, CN9_REVISA
	If CN9->(DbSeek(xFilial("CN9")+cNumContr+cRevContr))

		If CN9_SITUAC == '05'
		// Verifica se contrato possui revisao
			BeginSql Alias cAliasCN9

				SELECT MAX(CN9.CN9_REVISA) AS CN9_REVISA
				  FROM %table:CN9% CN9
				 WHERE CN9.CN9_FILIAL = %xFilial:CN9%
				   AND CN9.%notDel%
				   AND CN9.CN9_NUMERO = %Exp:cNumContr%
				   AND CN9.CN9_SITUAC = '05'

			EndSql

			DbSelectArea(cAliasCN9)
			While (cAliasCN9)->( !Eof() )
				cMaxRev := (cAliasCN9)-> CN9_REVISA
				(cAliasCN9)->(DbSkip())
			EndDo
			(cAliasCN9)->( DbCloseArea() )

			If cMaxRev <> cRevContr
				Help( ' ', 1, 'TECA580B', , STR0014, 1, 0 )	//"Não é possível gerar o memorando para revisões anteriores"
			Else
				If !(isBlind()) .AND. ( PerguntMemo() .AND. MSGYESNO( STR0015, STR0013 )) //"Deseja realmente gerar os memorandos?" # "Memorando"
				// Chama rotina de geracao do memorando
					lRet := At330GerMem(cNumContr, cRevContr, '')
				Else
					lRet := .F.
				EndIf
			EndIf
		Else
			Help( ' ', 1, 'TECA580B', , STR0016, 1, 0 )	//"Permitido somente para contratos vigentes"
		EndIf
	Else
		Help( ' ', 1, 'TECA580B', , STR0017, 1, 0 )	//"Contrato não localizado"
	EndIf
Else
	Help( ' ', 1, 'TECA580B', , STR0018, 1, 0 )	//"Não existe contrato gerado"
EndIf

RestArea(aAreaMe)
Return lRet