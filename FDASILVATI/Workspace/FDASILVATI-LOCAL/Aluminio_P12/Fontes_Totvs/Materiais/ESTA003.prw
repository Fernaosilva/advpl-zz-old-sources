#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ESTA003.CH"

//Situacoes do Inventário
#DEFINE DEF_SELAB "00" //-- Elaboração
#DEFINE DEF_SDEIT "01" //-- Em Definição de Itens
#DEFINE DEF_DECON "02" //-- Em Definição de Contagens
#DEFINE DEF_SEXEC "03" //-- Execução
#DEFINE DEF_SAPUR "04" //-- Em Apuração
#DEFINE DEF_SFINA "05" //-- Finalizado
#DEFINE DEF_SVIGE "06" //-- Cancelado

Static lLocaliz	:= Iif(GetMV("MV_LOCALIZ")=='S',.T.,.F.)
Static lRastro	:= Iif(GetMV("MV_RASTRO")=='S',.T.,.F.)

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTA003()
Contagem do Inventário 
@author Leonardo Quintania
@since 23/01/2016
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTA003(cFiltro) 
Local oBrowse

Default cFiltro	:= ''

oBrowse := FWMBrowse():New()
If !Empty(cFiltro)
	oBrowse:SetFilterDefault(cFiltro)
EndIf
oBrowse:SetAlias("IN4")                                          
oBrowse:SetDescription(STR0001) //Contagem do Inventário
oBrowse:SetMenuDef("ESTA003")

//-- Legendas
oBrowse:AddLegend( "Alltrim(IN4->IN4_SITUAC) == '0'", "WHITE"				, STR0031)	//-- Contagem Incluida
oBrowse:AddLegend( "Alltrim(IN4->IN4_SITUAC) == '1'", "GREEN"				, STR0002)	//-- Contagem Iniciada
oBrowse:AddLegend( "Alltrim(IN4->IN4_SITUAC) == '2'", "BLUE"				, STR0030 + " sem divergência")	//-- Contagem Finalizada sem divergência
oBrowse:AddLegend( "Alltrim(IN4->IN4_SITUAC) == '3'", "BR_VERDE_ESCURO"	, STR0025)	//-- Contagem Reaberta
oBrowse:AddLegend( "Alltrim(IN4->IN4_SITUAC) == '4'", "RED"					, STR0030 + " com divergência")	//-- Contagem Finalizada com divergência

oBrowse:Activate()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definicao do Menu
@author Leonardo Quintania
@since 24/08/2015
@version 1.0
@return aRotina
/*/
//-------------------------------------------------------------------
Static Function MenuDef()  

Local aRotina 	:= {}

ADD OPTION aRotina Title STR0011 	Action "A03LanCont"		OPERATION MODEL_OPERATION_INSERT 	ACCESS 0 	//-- Lançar Contagens
ADD OPTION aRotina Title STR0012 	Action "VIEWDEF.ESTA003"	OPERATION MODEL_OPERATION_VIEW 		ACCESS 0 	//-- Visualizar
ADD OPTION aRotina Title STR0024	Action "A03EncCont"		OPERATION MODEL_OPERATION_INSERT 	ACCESS 0	//-- Finalizar Contagem
ADD OPTION aRotina Title STR0026	Action "A03ReabCon"		OPERATION MODEL_OPERATION_INSERT 	ACCESS 0	//-- Reabrir da Contagem

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definicao do Modelo
@author Leonardo Quintania
@since 24/08/2015
@version 1.0
@return oModel
/*/
//-------------------------------------------------------------------
Static Function ModelDef()  

Local oStruM		:= FWFormStruct( 1,'IN4',{|cCampo| AllTrim(cCampo) $ "IN4_CODINV|IN4_DTREFE|IN4_CODOPE|IN4_PLANIL|IN4_CODDIG"}) 
Local oStruIN4	:= FWFormStruct( 1,'IN4',{|cCampo| AllTrim(cCampo) $ "IN4_CODPRO|IN4_DESCPR|IN4_LOCAL|IN4_LOTECT|IN4_NUMLOT|IN4_LOCALI|IN4_NUMSER|IN4_QTDSIS|IN4_QTDCON|IN4_DIVERG|IN4_SITUAC|IN4_CONTOK|IN4_SOBRAQ|IN4_FALTAQ|IN4_DIVERC|IN4_SOBRAC|IN4_FALTAC|IN4_CODCON|IN4_CODOPE"})
Local oModel		:= Nil

oModel:= MPFormModel():New("ESTA003", /*Pre-Validacao*/,/*Pos-Validacao*/, { |oModel| A003Commit( oModel ) }/*Commit*/,/*Cancel*/)
 
   
oModel:AddFields("IN4MASTER",/*cOwner*/ , oStruM)	
oModel:AddGrid( 'IN4DETAIL', 'IN4MASTER', oStruIN4) 

oModel:SetRelation('IN4DETAIL', {{'IN4_FILIAL','xFilial("IN4")'},{'IN4_CODINV','IN4_CODINV'},{'IN4_DTREFE','IN4_DTREFE'},{'IN4_CODOPE','IN4_CODOPE'},{'IN4_PLANIL','IN4_PLANIL'}},IN4->(IndexKey(4)))

oModel:SetPrimaryKey( {} )

oModel:GetModel("IN4MASTER"):SetDescription(STR0008) //Contagem
oModel:GetModel('IN4DETAIL'):SetOptional(.T.)

oModel:GetModel('IN4DETAIL'):SetNoInsertLine(.T.)
oModel:GetModel('IN4DETAIL'):SetNoDeleteLine(.T.)

oModel:SetActivate({|oModel| A003SetAct()})

Return oModel 

//--------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definicao da View 
@author Leonardo Quintania
@since 19/08/2015
@version 1.0
@return oView
/*/
//--------------------------------------------------------------------
Static Function ViewDef()  

Local oModel	:= FWLoadModel ( "ESTA003" )     //Carrega model definido
Local oStruCab	:= FWFormStruct(2, "IN4", {|cCampo| AllTrim(cCampo) $ "IN4_CODINV|IN4_DTREFE|IN4_CODOPE|IN4_PLANIL|IN4_CODDIG" })  
Local oStruGrid	:= FWFormStruct(2, "IN4", {|cCampo| AllTrim(cCampo) $ "IN4_CODPRO|IN4_DESCPR|IN4_LOCAL|IN4_LOTECT|IN4_NUMLOT|IN4_LOCALI|IN4_NUMSER|IN4_QTDSIS|IN4_QTDCON|IN4_DIVERG|IN4_SITUAC|IN4_CONTOK|IN4_SOBRAQ|IN4_FALTAQ|IN4_DIVERC|IN4_SOBRAC|IN4_FALTAC|IN4_CODCON|IN4_CODOPE"})//Estrutura Grid Contagens

Local oView		:= FWFormView():New()
Local lIniCont	:= IsInCallStack('A03IniCont')
Local lLancCont	:= IsInCallStack('A03LanCont')
Local lReabCont	:= IsInCallStack('A03ReabCon')

oView:SetModel(oModel)  
oView:AddField("VIEW_CABEC", oStruCab,  "IN4MASTER")  
oView:AddGrid("VIEW_GRID",	 oStruGrid, "IN4DETAIL")

oView:CreateHorizontalBox("CABEC", 25)
oView:CreateHorizontalBox("GRID",	75) 

oView:SetOwnerView("VIEW_CABEC", "CABEC")
oView:SetOwnerView("VIEW_GRID" , "GRID" )

If lIniCont
	oStruGrid:RemoveField("IN4_QTDCON")
	oStruCab:RemoveField("IN4_CODDIG")
EndIf

If lLancCont
	oStruGrid:RemoveField("IN4_SITUAC")
	oStruGrid:RemoveField("IN4_CODOPE")
EndIf


oStruGrid:RemoveField("IN4_QTDSIS")
oStruGrid:RemoveField("IN4_DIVERG")	
oStruGrid:RemoveField("IN4_CONTOK")
oStruGrid:RemoveField("IN4_SOBRAQ")
oStruGrid:RemoveField("IN4_FALTAQ")
oStruGrid:RemoveField("IN4_DIVERC")
oStruGrid:RemoveField("IN4_SOBRAC")
oStruGrid:RemoveField("IN4_FALTAC")
oStruGrid:RemoveField("IN4_CODCON")
oStruGrid:RemoveField("IN4_CODDIG")

If lReabCont
	oStruCab:SetProperty('*', MVC_VIEW_CANCHANGE, .F.) 				
	oStruGrid:SetProperty('*', MVC_VIEW_CANCHANGE, .F.) 	//-- Desabilita os campos
EndIf

If !lLocaliz
	oStruGrid:RemoveField("IN4_LOCALI")
	oStruGrid:RemoveField("IN4_NUMSER")
EndIf

If !lRastro
	oStruGrid:RemoveField("IN4_LOTECT")
	oStruGrid:RemoveField("IN4_NUMLOT")
EndIF

If lLancCont
	oView:addUserButton("Finalizar Contagem"	,"Finalizar Contagem"	,{||A03EncCont(oModel)})
	oView:addUserButton("Reabrir"	,"Reabrir"		,{||A03ReabCon(oModel)})	
EndIf

Return oView


//--------------------------------------------------------------------
/*/{Protheus.doc} A03IniCont()
Função para iniciar contagens de acordo com Mark Browse 

@author José Eulálio
@since	18/03/2015
@version 1.0
@return 
/*/
//--------------------------------------------------------------------
Function A03IniCont()
Local cCodInv	:= AllTrim(INF->INF_CODINV)
Local cUsrLog	:= RetCodUsr()
Local aButtons := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,"Iniciar"},{.T.,"Cancelar"},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}}
Local cAliasTMP := ""
Local nQtdTotal := 0 
Local nQtdIniciada := 0 

If INF->INF_SITUAC == DEF_SEXEC 
	// Query para vrificar as contagens inicadas
	cAliasTMP := GetNextAlias()	
	BeginSQL Alias cAliasTMP
		SELECT COUNT(IN4_SITUAC) QtdIniciada
		FROM %Table:IN4%
		WHERE IN4_FILIAL = %xFilial:IN4%
		AND IN4_CODINV = %Exp:cCodInv%
		AND IN4_SITUAC = '1' AND %NotDel%
	EndSQL
	nQtdIniciada := (cAliasTMP)->QtdIniciada
	(cAliasTMP)->(dbCloseArea())
	
	// Query para vrificar as o total de contagens 	
	cAliasTMP := GetNextAlias()
	BeginSQL Alias cAliasTMP
		SELECT COUNT(IN4_SITUAC) QtdTotal
		FROM %Table:IN4%
		WHERE IN4_FILIAL = %xFilial:IN4%
		AND IN4_CODINV = %Exp:cCodInv%
		AND %NotDel%
	EndSQL
	
	nQtdTotal := (cAliasTMP)->QtdTotal
	(cAliasTMP)->(dbCloseArea())	
		
	If nQtdTotal > nQtdIniciada
		IN5->(DbSetOrder(1)) //IN5_FILIAL+IN5_CODINV+IN5_CPLANO+IN5_CODUSU+IN5_TIPOEQ	
		If IN5->(dbSeek(xFilial("IN5") + cCodInv + INF->INF_CPLANO + cUsrLog + "02")) //-- Apenas supervisor inicia contagem
			DbSelectArea("IN4")
			IN4->(DbSetOrder(1))
			If IN4->(DbSeek(xFilial("IN4") + cCodInv))
				FWExecView(STR0010,"ESTA003",MODEL_OPERATION_UPDATE,,{|| .F.},/*bOk*/ ,/*nPercReducao*/ ,aButtons,  /*bCancel*/ )
			EndIf
		Else
			Help( ,,'A03UsrNoPerm',,STR0033,1,0) //-- O Usuário logado não possui permissão para iniciar a contagem selecionada.
		EndIf
	Else
		MsgInfo( "Todos os itens ja foram iniciados",'ESTA03JAINC') //"Não foi possível realizar o bloqueio do estoque"	
	EndIf
Else
	MsgInfo( "Só é possivel inicar a(s) batida(s) se a situação do inventario estiver em execução",'Aviso') //"Não foi possível realizar o bloqueio do estoque"
EndIf

Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} Est03OK()
Função para lançar a contagem

@author Leonardo Quintania
@since	16/11/2015
@version 1.0
@return 
/*/
//--------------------------------------------------------------------
Function Est03OK(cTrab)
Local cQuery		:= ""
Local cPlanilha	:= ""
Local cCodOpe		:= ""
Local cCodInv		:= (cTrab)->IN4_CODINV 
Local lRet			:= .T.
Local lPlanilha	:= Type("(cTrab)->IN4_PLANIL") <> "UI"
Local aAreaINF	:= INF->(GetArea())
Local aAreaIN1	:= IN1->(GetArea())

INF->(dbSetOrder(1)) //INF_FILIAL+INF_CODINV+INF_CPLANO+INF_SEQUEN
If INF->(dbSeek(xFilial("INF") + cCodInv ))
	IN1->(dbSetOrder(2)) //-- IN1_FILIAL+IN1_CPLANO                                                                                                                      
	If IN1->(dbSeek(xFilial("IN1") + INF->INF_CPLANO)) 
		
		//Posiciona o Alias no Ínicio	
		(cTrab)->(DbGoTop())
		While (cTrab)->(!(Eof()))
			
			If lPlanilha
				cPlanilha	:= (cTrab)->IN4_PLANIL
			EndIf
			
			cCodOpe	:= (cTrab)->IN4_CODOPE
			
			//Realiza o bloqueio caso esteja configurado como a cada contagem
			If IN1->IN1_BLQEST == "2"
				lRet := A001Blq(cCodInv,Nil,"IN4",cPlanilha,cCodOpe)
			EndIf
			
			//-- Alteração da situação IN4			
			If lRet
				cQuery := " UPDATE " + RetSqlName("IN4")
				cQuery += " SET IN4_SITUAC = '1' " 
				cQuery += " WHERE IN4_CODINV = '" + cCodInv + "' AND "
				If lPlanilha 
					cQuery += " 		IN4_PLANIL = '" + cPlanilha + "' AND "
				EndIf
				cQuery += " 		IN4_CODOPE = '"  + cCodOpe + "' AND "
				cQuery += " 		D_E_L_E_T_ = '' "
				
				If TcSqlExec(cQuery) <> 0
					Help( ,, 'Est03EstNoOk',, "Erro durante atualização da tabela IN4" + TCSQLError() +'  ', 1, 0 )
					lRet:= .F.
					Exit	
				EndIf
			EndIf
			
			(cTrab)->(DbSkip())
			
		EndDo
		
		If !lRet
			Help( ,, 'Est03NoBloq',, STR0017, 1, 0 ) //"Não foi possível realizar o bloqueio do estoque"
			lRet := .F.
		EndIf
	EndIf
	
	If lRet 
		//-- Alteração da situação INF
		RecLock("INF",.F.)			
		INF->INF_SITUAC:= "03" //-- Em Execução			 			
		INF->(MsUnlock())
		
		If MsgYesNo('Deseja imprimir o relatório destas contagens agora?','Imprimir Relatórios')
			(cTrab)->(DbGoTop())
			MV_PAR01	:= cCodInv
			MV_PAR003	:= ""
			While (cTrab)->(!(Eof()))
				MV_PAR02	:= INF->INF_DTREFE
				MV_PAR03	:= IIF(lPlanilha,(cTrab)->IN4_PLANIL,"")
				MV_PAR003	+= ";" + (cTrab)->IN4_CODOPE
				(cTrab)->(DbSkip())
			EndDo
			ESTR001()
			
		EndIf
	EndIf
EndIf

If Type("oDlgMark") == "O"
	oDlgMark:End()
EndIf

RestArea(aAreaINF)
RestArea(aAreaIN1)

Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} A03LanCont()
Função para lançar a contagem

@author Totvs
@since	16/11/2015
@version 1.0
@return 
/*/
//--------------------------------------------------------------------
Function A03LanCont()
Local cCodInv	:= AllTrim(INF->INF_CODINV)
Local cUsrLog	:= RetCodUsr()
Local aButtons := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,"Gravar"},{.T.,"Cancelar"},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}}
Local cAliasTMP := ""
local nQtdIniciada := 0 

If INF->INF_SITUAC == DEF_SEXEC 	

	cAliasTMP := GetNextAlias()	
	BeginSQL Alias cAliasTMP
		SELECT COUNT(IN4_SITUAC) QtdIniciada
		FROM %Table:IN4%
		WHERE IN4_FILIAL = %xFilial:IN4%
		AND IN4_CODINV = %Exp:cCodInv%
		AND IN4_SITUAC <> '0' AND %NotDel%
	EndSQL
	nQtdIniciada := (cAliasTMP)->QtdIniciada
	(cAliasTMP)->(dbCloseArea())

	If nQtdIniciada > 0 
		DbSelectArea("IN4")
		IN4->(DbSetOrder(1))
		If IN4->(DbSeek(xFilial("IN4") + cCodInv))
			FWExecView(STR0010,"ESTA003",MODEL_OPERATION_UPDATE,,{|| .T.},/*bOk*/ ,/*nPercReducao*/ ,aButtons ,  /*bCancel*/ )
		EndIf
	Else
		MsgInfo( "Só é possivel executar a(s) batida(s) se tiver pelo menos uma batida iniciada",'Aviso') //"Não foi possível realizar o bloqueio do estoque"
	EndIf
Else
	MsgInfo( "Só é possivel executar a(s) batida(s) se a situação do inventario estiver em execução",'Aviso') //"Não foi possível realizar o bloqueio do estoque"
EndIf

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} A03EncCont()
Função para encerrar uma contagem

@author Leonardo Quintania
@since	23/11/2015
@version 1.0
@return 
/*/
//-----------------------------------------------------------------

Function A03EncCont(oModel)
Local oModelCabec	:= oModel:GetModel('IN4MASTER')
Local oModelDetail	:= oModel:GetModel('IN4DETAIL')
Local cInvent			:= oModelCabec:GetValue('IN4_CODINV')
Local cCodOper		:= oModelCabec:GetValue('IN4_CODOPE')
Local cPlanil			:= oModelCabec:GetValue('IN4_PLANIL')
Local cOper			:= ""
Local cUsrLog			:= RetCodUsr()
Local dDtRefe			:= oModelCabec:GetValue('IN4_DTREFE')
Local nCusto			:= 0
Local lRet			:= .F.
Local aAreaIN4		:= IN4->(GetArea())

Begin Transaction
If MsgYesNo(STR0021,"Finalização de Contagem" ) //-- Deseja realizar a finalização da contagem selecionada? 
	If	Est03ApDiv() //Apura as divergências
		IN4->(DbSetOrder(4))
		IN4->(DbSeek(xFilial("IN4") + cInvent + DToS(dDtRefe) + cCodOper + cPlanil))
		While IN4->(IN4_CODINV + DToS(IN4_DTREFE) + IN4_CODOPE + IN4_PLANIL ) == cInvent + Dtos(dDtRefe) + cCodOper + cPlanil .AND.  IN4->IN4_SITUAC $ "13"
			cOper	:= IIF(IN4->IN4_DIVERG > 0,"S",(IIF(IN4->IN4_DIVERG < 0,"F","")))
			nCusto	:= ESTCusSB2(IN4->IN4_CODPRO,IN4->IN4_LOCAL,cOper)
			RecLock("IN4",.F.)
			
			IN4->IN4_SITUAC := Est03StIN4() //-- Contagem Encerrada
			
			//Verifica divergências
			If Est03Div()
				//Atualiza Status
				RecLock("IN4",.F.)
				IN4->IN4_SITUAC	:= "2" //Contagem Finalizada sem divergência
				IN4->IN4_CONTOK	:= '01'
				IN4->(MsUnLock())
			Else
				RecLock("IN4",.F.)
				IN4->IN4_SITUAC := "4" //Contagem Finalizada com divergência
				IN4->(MsUnLock())
			EndIf
			
			//Atualiza custo
			If nCusto > 0
				IN4->IN4_FALTAC := 0
				IN4->IN4_SOBRAC := nCusto
			ElseIf nCusto < 0
				IN4->IN4_FALTAC := nCusto
				IN4->IN4_SOBRAC := 0
			Else
				IN4->IN4_FALTAC := 0
				IN4->IN4_SOBRAC := 0
			EndIf
			IN4->(MsUnLock())
			IN4->(dbSkip())
			lRet := .T.
		EndDo 
		
		If !lRet
			Help( ,, 'ESTA003FIN',, STR0023, 1, 0 ) // "Só é possível finalizar contagens em situação de Iniciada ou Reaberta" //(old)"Contagem já finalizada"
		EndIf
	Else
		lRet := .F.
		Help( ,, 'ESTA003FI2',, "", 1, 0 ) // "Só é possível finalizar contagens em situação de Iniciada ou Reaberta" //(old)"Contagem já finalizada"	
	EndIf
EndIf

If lRet .And. A001VldCont(cInvent)
		
	A001Canc(cInvent)

	//Atualiza o custo na IN4 (B2_CM1)
	If lRet
		EstAtuIn4C(cInvent)
	EndIf
	
	lAcompanha:= IN1->IN1_CATEGO == "2" //-- É acompanhamento?
	lRet:= EstXApura(lAcompanha,cInvent)

	// Gravar a situação na tabela INF
	If lRet .And. !lAcompanha //-- Não for acompanhamento
		RestArea(aArea) 
		RecLock("INF",.F.)
		INF->INF_SITUAC:= DEF_SAPUR	
		INF->(MsUnlock())
	Else
		DisarmTransaction()
	Endif
Else
lRet := .F.
EndIf

End Transaction

RestArea(aAreaIN4)

Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} A03ReabCon()
Função para realizar a reabertura de uma contagem

@author Leonardo Quintania
@since	08/12/2015
@version 1.0
@return 
/*/
//--------------------------------------------------------------------

Function A03ReabCon(oModel)
Local oModelCabec	:= oModel:GetModel('IN4MASTER')
Local oModelDetail	:= oModel:GetModel('IN4DETAIL')
Local cInvent			:= oModelCabec:GetValue('IN4_CODINV')
Local cCodOper		:= oModelCabec:GetValue('IN4_CODOPE')
Local cPlanil			:= oModelCabec:GetValue('IN4_PLANIL')
Local cOper			:= ""
Local cUsrLog			:= RetCodUsr()
Local dDtRefe			:= oModelCabec:GetValue('IN4_DTREFE')
Local lRet			:= .F.
Local aAreaIN4		:= IN4->(GetArea())

If MsgYesNo("Deseja reabrir a contagem ?",	"Reabertura de Contagem" )  
	IN4->(DbSetOrder(4))
	If IN4->(dbSeek(xFilial("IN4")+cInvent+DToS(dDtRefe)+cCodOper+cPlanil)) .AND. IN4->IN4_SITUAC $ "24" 
		RecLock("IN4",.F.)
		IN4->IN4_SITUAC := "3" //-- Contagem Reaberta
		IN4->IN4_QTDCON := 0
		IN4->(MsUnLock())
		IN4->(dbSkip())
		lRet := .T.
			MsgInfo( "Contagem reaberta.",'EST03CONTREAB')
	Else 
		Help( ,,'Est03NoReab',,STR0016,1,0) //-- "Apenas contagens finalizada podem ser reabertas, selecione outra contagem."
		lRet := .F.
	EndIf
EndIf

RestArea(aAreaIN4)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} A003Commit
Função de commit

@author Filipe Gonçalves
@since  17/11/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function A003Commit(oModel)
Local oModelM		:= oModel:GetModel('IN4MASTER')
Local oModelIN4	:= oModel:GetModel('IN4DETAIL')
Local cCodInv 	:= AllTrim(oModelM:GetValue('IN4_CODINV'))
Local cPlanilha	:= ""
Local cCodOpe		:= ""
Local lIniCont	:= IsInCallStack('A03IniCont')
Local lLanCont	:= IsInCallStack("A03LanCont")
Local lReabCon	:= IsInCallStack("A03ReabCon")
Local lRet 		:= .T.
Local mMotivo		:= ""
Local nX			:= 0
Local nLine		:= oModelIN4:GetLine()

Begin Transaction

// Verificar se a batida ja foi confirmada
If lIniCont
	For nX := 1 to oModelIN4:Length()
	oModelIN4:GoLine(nX)
	If oModelIN4:GetValue('IN4_SITUAC') <> "0"
			MsgInfo("Contagem já iniciada.","CONTJAINI") 
		lRet := .F.
	EndIf
	Next nX
EndIf

If lRet .and. lIniCont
	INF->(dbSetOrder(1)) //INF_FILIAL+INF_CODINV+INF_CPLANO+INF_SEQUEN
	If INF->(dbSeek(xFilial("INF") + cCodInv ))
		IN1->(dbSetOrder(2)) //-- IN1_FILIAL+IN1_CPLANO                                                                                                                      
		If IN1->(dbSeek(xFilial("IN1") + INF->INF_CPLANO)) 
			If IN1->IN1_BLQEST == "2"
				cPlanilha	:= oModelM:GetValue('IN4_CODPLA')
				cCodOpe	:= oModelIN4:GetValue('IN4_CODOPE')
				lRet := A001Blq(cCodInv,Nil,"IN4",cPlanilha,cCodOpe)	
				If !lRet
					Help( ,, 'Est03NoBloq',, STR0017, 1, 0 ) //"Não foi possível realizar o bloqueio do estoque"
					lRet := .F.
				EndIf
			EndIf

				//-- Alteração da situação INF
				RecLock("INF",.F.)			
				INF->INF_SITUAC:= "03" //-- Em Execução			 			
				INF->(MsUnlock())
				//-- Alteração da situação IN4
				For nX := 1 to oModelIN4:Length()
					oModelIN4:GoLine(nX)
					oModelIN4:SetValue('IN4_SITUAC', "1")//-- Contagem Iniciada
				Next nX
				oModelIN4:GoLine(nLine)
				MsgInfo( "Contagem iniciada com sucesso.",'CONTSUCESS') //"Contagem iniciada com sucesso."
		EndIf
	EndIf
EndIf

If lReabCon
	mMotivo	:= oModel:GetModel('IN4MASTER'):GetValue('IN4_MOTIVO')
	If Empty(mMotivo)
		Help( ,, 'Est03ObrigMot',, STR0029, 1, 0 ) //"É obrigatório o preenchimento do campo 'Motivo' para realizar a Reabertura da contagem"
		lRet := .F.
	EndIf
EndIf

If lRet
	FwFormCommit(oModel)
EndIf

If lRet .and. lLanCont
	//-- Atualiza divergências tabelas Temporárias
	For nX:=1 To oModelIN4:Length() 
		oModelIN4:GoLine(nX)
		aChavNivel := {}
		AADD(aChavNivel,{'IN4_CODPRO'	,oModelIN4:GetValue("IN4_CODPRO")	})//Nível 1
		AADD(aChavNivel,{'IN4_LOCAL'	,oModelIN4:GetValue("IN4_LOCAL")	})//Nível 2
		AADD(aChavNivel,{'IN4_LOCALI'	,oModelIN4:GetValue("IN4_LOCALI")	})//Nível 3
		AADD(aChavNivel,{'IN4_NUMSER'	,oModelIN4:GetValue("IN4_NUMSER")	})//Nível 3
		AADD(aChavNivel,{'IN4_LOTECT'	,oModelIN4:GetValue("IN4_LOTECT")	})//Nível 4
		AADD(aChavNivel,{'IN4_NUMLOT'	,oModelIN4:GetValue("IN4_NUMLOT")	})//Nível 4
		
		EstAtuSF(AllTrim(IN4->IN4_CODINV),aChavNivel)
		
	Next nX
EndIf

End Transaction

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A003SetAct(oModel )
Tarefas feitas no activate do modelo

@author Leonardo Quintania
@since  18/12/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function A003SetAct()
Local oModel		:=	FwModelActive()
Local oModelM		:= oModel:GetModel("IN4MASTER") 
Local lLanCont	:= IsInCallStack("A03LanCont")
Local lRet		:= .T.
Local lLancCont	:= IsInCallStack('A03LanCont')
Local cCodOpe		:= oModelM:GetValue('IN4_CODOPE')

// deve alterar o modelo
oModelM:LoadValue('IN4_CODOPE',"")
oModelM:LoadValue('IN4_CODOPE',cCodOpe)

IF lLancCont
	oModelM:SetValue('IN4_CODDIG', RETCODUSR())
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Est03ApDiv()
Apura as divergências

@author jose.eulalio
@since  21/01/2016
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Function Est03ApDiv()
Local aAreaIN1	:= IN1->(GetArea())
Local aAreaIN5	:= IN5->(GetArea())
Local cCodInv		:= AllTrim(IN4->IN4_CODINV)
Local lRepDiv		:= IN1->IN1_REPDIV
Local lRepSup		:= IN1->IN1_REPSUP
Local lLastIN4	:= EstLastIN4()
Local lRet 		:= .T.

If lLastIN4
	IN1->(DbSetOrder(2))
	//Apura o método de contagem
	If IN1->(MsSeek(xFilial("IN1") + INF->INF_CPLANO )) .And. IN1->IN1_MTCONT == "1" //Batidas
		//Verifica se as batidas necessárias foram atendidas
		lRet := Est03Bat()
	
		//Verifica se não existe contagem para o supervisor
		/*If Est03CntSp() .And. lRepSup
			//Gera contagem para supervisor
			
			INF->(dbSetOrder(1)) //INF_FILIAL+INF_CODINV+INF_CPLANO+INF_SEQUEN
			If INF->(dbSeek(xFilial("INF") + cCodInv ))
			
				DbSelectArea("IN5")
				IN5->(DbSetOrder(3))
			
				If IN5->(MsSeek(xFilial("IN5") + cCodInv + INF->INF_CPLANO + "02"))
					cSuperv := IN5->IN5_CODUSU
				EndIf
	
				A001GerIn4(cSuperv)
			
			EndIf

		EndIf*/
	
		// "2"  - Na execução de cada contagem
		If IN1->IN1_BLQEST == "2"
			//Libera o bloqueio
			A001Canc(cCodInv,"IN4",cPlanilha,cCodOpe)
		//"1" – No início da execução do inventário
		//ElseIf IN1->IN1_BLQEST == "1"
			//não faz nada por ora
		EndIf
	EndIf
EndIf

RestArea(aAreaIN1)
RestArea(aAreaIN5)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} EstLastIN4()
Verifica se todas as contagens estão fechadas

@author jose.eulalio
@since  22/01/2016
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function EstLastIN4()
Local lRet 	:= .T.
Local cInvent	:= AllTrim(IN4->IN4_CODINV)
Local dDtRefe	:= IN4->IN4_DTREFE
Local cPlanil	:= IN4->IN4_PLANIL
Local cQuery	:= ""
Local cAliasIN4	:= GetNextAlias()

cQuery	+= " SELECT COUNT(*) NOTCLOSED "
cQuery	+= " FROM " + RetSqlName("IN4") "
cQuery	+= " WHERE IN4_CODINV = '" + cInvent + "' "
cQuery	+= " AND IN4_DTREFE = '" + Dtos(dDtRefe) + "' "
cQuery	+= " AND IN4_PLANIL = '" + cPlanil + "' "
cQuery	+= " AND (IN4_SITUAC <> '2' AND IN4_SITUAC <> '4') "
cQuery	+= " AND D_E_L_E_T_ = '' "
	
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasIN4)

lRet := (cAliasIN4)->NOTCLOSED == 1 // ou seja, somente a atual está aberta

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} Est03QtIN4()
Gatilho que atualiza Quantidade do Sistema na tabela de Contagem

@author jose.eulalio
@since  22/01/2016
@version 1.0
@return nQtdSis
/*/
//--------------------------------------------------------------------
Function Est03QtIN4()
Local oModel      := FwModelActive()
Local oModelIN4
Local aResult		:= {}
Local nQtdSis		:= 0
	
If oModel:GetId() == "ESTA004"
	oModelIN4	:= oModel:GetModel("IN4MASTER")
Else
	oModelIN4	:= oModel:GetModel("IN4DETAIL")
EndIf	

cCod		:= oModelIN4:GetValue("IN4_CODPRO")
cLocal		:= oModelIN4:GetValue("IN4_LOCAL")
cLoteCt	:= oModelIN4:GetValue("IN4_LOTECT")
cNumLot	:= oModelIN4:GetValue("IN4_NUMLOT")
cLocali	:= oModelIN4:GetValue("IN4_LOCALI")
cNumSer	:= oModelIN4:GetValue("IN4_NUMSER")

dbSelectArea("IN4")
If !(Empty(cLoteCt))
	aResult := CalcEstL(cCod,cLocal,dDataBase,cLoteCt,cNumLot,cLocali,cNumSer)
Else
	aResult := CalcEst(cCod,cLocal)
EndIf	

nQtdSis := aResult[1]

Return nQtdSis

//-------------------------------------------------------------------
/*/{Protheus.doc} Est03StIN4()
Gatilho que atualiza a Situação do item da contagem

@author jose.eulalio
@since  28/01/2016
@version 1.0
@return cSituac
/*/
//--------------------------------------------------------------------
Function Est03StIN4()
Local oModel		:= FwModelActive()
Local oModelIN4
Local cSituac		:= ""
Local lMVC			:= IIF(ValType(oModel) == "0",.T.,.F. )
Local nQtdCon		:= 0
Local nQtdSis		:= 0

If lMVC
	If oModel:GetId() == "ESTA004"
		oModelIN4	:= oModel:GetModel("IN4MASTER")
	Else
		oModelIN4	:= oModel:GetModel("IN4DETAIL")
	EndIf	
	cSituac	:= oModelIN4:SetValue("IN4_SITUAC")
	nQtdCon	:= oModelIN4:GetValue("IN4_QTDCON")
	nQtdSis	:= oModelIN4:GetValue("IN4_QTDSIS")
Else
	cSituac	:= IN4->IN4_SITUAC
	nQtdCon	:= IN4->IN4_QTDCON
	nQtdSis	:= IN4->IN4_QTDSIS
EndIf

/*Status do IN4_SITUAC (0=Não iniciada;1=Iniciada;2=Finalizada sem batida;3=Finalizada sem divergência;4=Finalizada com divergência)*/

If nQtdCon == 0
	cSituac := "2" //Finalizada sem batida
ElseIf nQtdCon == nQtdSis
	cSituac := "3" //Finalizada sem divergência
Else
	cSituac := "4" //Finalizada com divergência
EndIf

Return cSituac

//-------------------------------------------------------------------
/*/{Protheus.doc} Est03Div()
Verifica se não existem divergências na contagem

@author jose.eulalio
@since  26/01/2016
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function Est03Div()
Local lRet 	:= .T.
Local cInvent	:= AllTrim(IN4->IN4_CODINV)
Local dDtRefe	:= IN4->IN4_DTREFE
Local cPlanil	:= IN4->IN4_PLANIL
Local cCodCon	:= IN4->IN4_CODCON
Local cQuery	:= ""
Local cAliasIN4	:= GetNextAlias()

cQuery	+= " SELECT COUNT(*) DIVERG "
cQuery	+= " FROM " + RetSqlName("IN4") "
cQuery	+= " WHERE IN4_CODINV = '" + cInvent + "' "
cQuery	+= " AND IN4_DTREFE = '" + Dtos(dDtRefe) + "' "
cQuery	+= " AND IN4_PLANIL = '" + cPlanil + "' "
cQuery	+= " AND IN4_CODCON = '" + cCodCon + "' "
cQuery	+= " AND IN4_DIVERG <> 0 "
cQuery	+= " AND D_E_L_E_T_ = '' "
	
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasIN4)

lRet := (cAliasIN4)->DIVERG == 0

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Est03CntSp()
Verifica se não existe contagem para o supervisor

@author jose.eulalio
@since  26/01/2016
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function Est03CntSp()
Local lRet 	:= .T.
Local cInvent	:= AllTrim(IN4->IN4_CODINV)
Local dDtRefe	:= IN4->IN4_DTREFE
Local cPlanil	:= IN4->IN4_PLANIL
Local cQuery	:= ""
Local cAliasIN4	:= GetNextAlias()

cQuery	+= " SELECT COUNT(DISTINCT IN4.IN4_CODINV) CONTSUP "
cQuery	+= " FROM " + RetSqlName("IN4") + " IN4 "
cQuery	+= " INNER JOIN " + RetSqlName("IN5") + " IN5 "
cQuery	+= " ON IN4.IN4_CODOPE = IN5.IN5_CODUSU "
cQuery	+= " WHERE IN4_CODINV = '" + cInvent + "' "
cQuery	+= " AND IN4_DTREFE = '" + Dtos(dDtRefe) + "' "
cQuery	+= " AND IN4_PLANIL = '" + cPlanil + "' "
cQuery	+= " AND IN5.IN5_TIPOEQ = '02' "
cQuery	+= " AND IN4.D_E_L_E_T_ = '' "
cQuery	+= " AND IN5.D_E_L_E_T_ = '' "
	
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasIN4)

lRet := (cAliasIN4)->CONTSUP == 0

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Est03Bat()
Verifica se as batidas necessárias foram atendidas

@author jose.eulalio
@since  27/01/2016
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function Est03Bat()
Local lRet 		:= .T.
Local cInvent		:= AllTrim(IN4->IN4_CODINV)
Local dDtRefe		:= IN4->IN4_DTREFE
Local cPlanil		:= IN4->IN4_PLANIL
Local cQuery		:= ""
Local cCompara	:= ""
Local cAliasIN4	:= GetNextAlias()
Local cAliasCont	:= GetNextAlias()
Local cTableIN4	:= RetSqlName("IN4")
Local nBatidas	:= IN1->IN1_QTDCON

cQuery	+= " SELECT 	IN4_CODPRO, "
cQuery	+= " 			IN4_QTDSIS, " 
cQuery	+= " 			IN4_QTDCON, " 
cQuery	+= " 			IN4_DIVERG, "
cQuery	+= " 			IN4_LOCAL,  "
cQuery	+= " 			IN4_LOTECT, " 
cQuery	+= " 			IN4_NUMLOT, " 
cQuery	+= " 			IN4_LOCALI, " 
cQuery	+= " 			IN4_NUMSER, "  
cQuery	+= " 			COUNT(IN4_DIVERG) OCORRENCIAS "
cQuery	+= " FROM " + cTableIN4
cQuery	+= " WHERE IN4_CODINV = '" + cInvent + "' "
cQuery	+= " AND IN4_DTREFE = '" + DtoS(dDtRefe) + "' "
cQuery	+= " AND IN4_PLANIL = '" + cPlanil + "' "
cQuery	+= " AND IN4_QTDCON <> 0 "
cQuery	+= " AND D_E_L_E_T_ = '' "
cQuery	+= " GROUP BY IN4_DIVERG,IN4_CODPRO,IN4_QTDSIS,IN4_QTDCON,IN4_LOCAL,IN4_LOTECT,IN4_NUMLOT,IN4_LOCALI,IN4_NUMSER "
cQuery	+= " HAVING COUNT(IN4_DIVERG) < " + Str(nBatidas)
cQuery	+= " ORDER BY IN4_CODPRO "

cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasIN4)

//Gera nova contagem com os itens divergentes
If (cAliasIN4)->(!(Eof()))
	
	//Recupera número da última contagem
	cQuery := " SELECT TOP 1 IN4_CODCON FROM " + cTableIN4
	cQuery	+= " WHERE IN4_CODINV = '" + cInvent + "' "
	cQuery	+= " AND IN4_DTREFE = '" + Dtos(dDtRefe) + "' "
	cQuery	+= " AND IN4_PLANIL = '" + cPlanil + "' "
	cQuery	+= " AND D_E_L_E_T_ = '' "
	cQuery	+= " ORDER BY IN4_CODCON DESC "
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCont)
		
	//-- Insere cabeçalho
	cQuery := "INSERT INTO " + cTableIN4
	cQuery +=	"(IN4_FILIAL,IN4_CODINV,IN4_DTREFE,IN4_CODCON,IN4_SITUAC "
	
	//Operador específico
	/*If !(Empty(cSuperv))
		cQuery += ",IN4_CODOPE "
	EndIf*/
	
	cQuery +=	" ) "
	cQuery +=	" VALUES ( "
	cQuery +=	" '" + IN4->IN4_FILIAL + "'  "
	cQuery +=	" ,'" + cInvent + "'  "
	cQuery +=	" ," + Dtos(dDtRefe) + " "
	
	cQuery +=	" ,'" + SOMA1((cAliasCont)->IN4_CODCON) + "' "
	
	cQuery +=	" ,'" + '0' + "' "
	
	//Operador específico
	/*If !(Empty(cSuperv))
		cQuery +=	" ,'" + cSuperv + "' "
	EndIf*/
	
	cQuery +=	" ) "
	
	If ( TCSqlExec( cQuery ) < 0)
		FWWriteLog( cTableIN4, TCSQLError(), 1, .F.  )
		lRet := .F.	
	EndIf

	If lRet

		While (cAliasIN4)->(!(Eof()))
			If (cAliasIN4)->(IN4_CODPRO + IN4_LOCAL + IN4_LOTECT + IN4_NUMLOT + IN4_LOCALI + IN4_NUMSER) <> cCompara	
			
				//-- Insere Itens
				cQuery := "INSERT INTO " + cTableIN4
				cQuery +=	" (IN4_FILIAL,IN4_CODINV,IN4_DTREFE,IN4_CODCON,IN4_CODPRO,IN4_LOCAL "
				cQuery +=	",IN4_LOTECT,IN4_NUMLOT "
				cQuery +=	",IN4_LOCALI,IN4_NUMSER "
				cQuery +=	",IN4_SITUAC "
				cQuery +=	" ) "
				
				cQuery +=	" VALUES ("
				cQuery +=	" '" + IN4->IN4_FILIAL + "' " 
				cQuery +=	" ,'" + cInvent + "' "
				cQuery +=	" ,'" + Dtos(dDtRefe) + "' "
				cQuery +=	" ,'" + SOMA1((cAliasCont)->IN4_CODCON) + "' "
				cQuery +=	" ,'" + (cAliasIN4)->IN4_CODPRO + "' "
				cQuery +=	" ,'" + (cAliasIN4)->IN4_LOCAL + "' "
				cQuery +=	" ,'" + (cAliasIN4)->IN4_LOTECT + "' "
				cQuery +=	" ,'" + (cAliasIN4)->IN4_NUMLOT + "' "
				cQuery +=	" ,'" + (cAliasIN4)->IN4_LOCALI + "' "
				cQuery +=	" ,'" + (cAliasIN4)->IN4_NUMSER + "' "
				cQuery +=	" ,'0' "
				cQuery +=	" ) "
				
				If ( TCSqlExec( cQuery ) < 0)
					FWWriteLog( cTableIN4, TCSQLError(), 1, .F. )
					lRet:= .F.
					Exit
				EndIf
			EndIf
		
			cCompara := (cAliasIN4)->(IN4_CODPRO + IN4_LOCAL + IN4_LOTECT + IN4_NUMLOT + IN4_LOCALI + IN4_NUMSER)
			(cAliasIN4)->(dbSkip())
			
		EndDo
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Est03LcIn5()
Retorna array com os endereços x operador de todos operadores de determinado inventário

@author jose.eulalio
@since  08/03/2016
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function Est03LcIn5(cCodInv,cPlano)
Local aEndOpe		:= {}
Local aAreaIN5	:= IN5->(GetArea())
Local aAreaINF	:= INF->(GetArea())
Local nCont		:= 0

INF->(DbSetOrder(1))
If INF->(DbSeek(xFilial("INF") + cCodInv ))

	IN5->(DbSetOrder(3))
	If IN5->(DbSeek(xFilial("IN5") + cCodInv + INF->INF_CPLANO + "01"))
	cChave := cCodInv + cPlano + "01"
	While IN5->(!Eof()) .And. (cChave == IN5->IN5_CODINV + IN5->IN5_CPLANO + IN5->IN5_TIPOEQ)
		nCont++
		Aadd(aEndOpe,EstxDeAte(IN5->IN5_ENDERE))
		If Len(aEndOpe[nCont]) == 1
			Aadd(aEndOpe[nCont],{})
		EndIf
		Aadd(aEndOpe[nCont],IN5->IN5_CODUSU)
		Aadd(aEndOpe[nCont],EstxDeAte(IN5->IN5_LOCAIS))
		IN5->(DbSkip())
	Enddo 
	EndIf
	
EndIf

RestArea(aAreaIN5)
RestArea(aAreaINF)

Return aEndOpe

//-------------------------------------------------------------------
/*/{Protheus.doc} Est03OpIn4()
Distribui as contagens da IN4 de acordo com os operadores autorizados

@author jose.eulalio
@since  08/03/2016
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function Est03OpIn4(cCodInv,cPlano)
Local lRet			:= .T.
Local cTableIN4 	:= RetSqlName("IN4")
Local cQuery		:= ""
Local cOperador	:= "" 
Local aLocaliz	:= Est03LcIn5(cCodInv,cPlano)
Local nX			:= 0
Local nY			:= 0
Local nZ			:= 0
Local nW			:= 0

//grava Operadores nas IN4 onde apenas um operadorador pode acessar 
For nX := 1 To Len(aLocaliz)

	cOperador	:= aLocaliz[nX][3]
	//cAliasIN4a	:= GetNextAlias()
	
	cQuery	:= " UPDATE " + cTableIN4
	cQuery	+= " SET IN4_CODOPE = '" + cOperador + "' "
	cQuery	+= " FROM " 
	
	cQuery	+= " ( " 
	cQuery	+= " SELECT IN4_CODINV,IN4_CODPRO,IN4_LOCAL,IN4_LOCALI "
	cQuery	+= " FROM " + cTableIN4
	cQuery	+= " ) IN4 " 
	cQuery	+= " WHERE "
	
	cQuery	+= " ( "
	
	//Endereços avulsos
	For nZ := 1 To Len(aLocaliz[nX][1])
		If nZ > 1
			cQuery	+= " OR "
		Else
			cQuery += " ( "
		EndIf
		cQuery	+= " " + cTableIN4 + ".IN4_LOCALI = '" + aLocaliz[nX][1][nZ] + "' " 
	Next nZ
	
	//Endereços por range
	For nZ := 1 To Len(aLocaliz[nX][2])
		If nZ > 1 .Or. Len(aLocaliz[nX][1]) > 0
			cQuery	+= " OR "
		ElseIf nZ == 1 .Or. Len(aLocaliz[nX][1]) == 0
			cQuery += " ( "
		EndIf
		cQuery	+= " " + cTableIN4 + ".IN4_LOCALI BETWEEN '" + aLocaliz[nX][2][nZ][1] + "' AND '"  + aLocaliz[nX][2][nZ][2] + "' "
	Next nZ
	
	If Len(aLocaliz[nX][1]) > 0 .Or. Len(aLocaliz[nX][2]) > 0
		cQuery += " ) "
	EndIf
	
	//Armazéns avulsos
	For nZ := 1 To Len(aLocaliz[nX][4][1])
		If nZ > 1
			cQuery	+= " OR "
		Else
			cQuery	+= " AND ( "
		EndIf
		cQuery	+= " " + cTableIN4 + ".IN4_LOCAL = '" + aLocaliz[nX][4][1][nZ] + "' " 
	Next nZ
	
	If Len(aLocaliz[nX][4][1]) > 0
		cQuery	+= " ) "
	EndIf
	
	//Armazéns por range
	If Len(aLocaliz[nX][4]) > 1
		For nZ := 1 To Len(aLocaliz[nX][4][2])
			If nZ > 1 .Or. Len(aLocaliz[nX][4][1]) > 0
				cQuery	+= " OR "
			Else
				cQuery	+= " AND ( "
			EndIf
			cQuery	+= " " + cTableIN4 + ".IN4_LOCAL BETWEEN '" + aLocaliz[nX][4][2][nZ][1] + "' AND '"  + aLocaliz[nX][4][2][nZ][2] + "' "
		Next nZ
		
		cQuery	+= " ) "
		
	EndIf
	
	cQuery	+= " ) "
	
	//Exceto endereços que ele não tem acesso
	For nW := 1 To Len(aLocaliz)
	
		nY := 0
		nZ := 0
		
		If aLocaliz[nW][3] == cOperador
			Loop
		EndIf
		
		//Endereços avulsos
		For nZ := 1 To Len(aLocaliz[nW][1])
			If nZ > 1
				cQuery	+= " OR "
			Else
				cQuery	+= " AND ( "
			EndIf
			cQuery	+= " " + cTableIN4 + ".IN4_LOCALI <> '" + aLocaliz[nW][1][nZ] + "' " 
		Next nZ
		
		//Endereços por range
		For nZ := 1 To Len(aLocaliz[nW][2])
			If nZ > 1 .Or. Len(aLocaliz[nW][1]) > 0
				cQuery	+= " OR "
			Else
				cQuery += " AND ( "
			EndIf
			cQuery	+= " " + cTableIN4 + ".IN4_LOCALI NOT BETWEEN '" + aLocaliz[nW][2][nZ][1] + "' AND '"  + aLocaliz[nW][2][nZ][2] + "' "
		Next nZ
		
		If Len(aLocaliz[nW][1]) > 0 .Or. Len(aLocaliz[nW][2]) > 0
			cQuery	+= " ) "
		EndIf
		
		//Armazéns avulsos
		For nZ := 1 To Len(aLocaliz[nW][4][1])
			If nZ > 1
				cQuery	+= " OR "
			Else
				cQuery	+= " AND ( "
			EndIf
			cQuery	+= " " + cTableIN4 + ".IN4_LOCAL <> '" + aLocaliz[nW][4][1][nZ] + "' " 
		Next nZ
		
		//Armazéns por range
		If Len(aLocaliz[nW][4]) > 1
			For nZ := 1 To Len(aLocaliz[nW][4][2])
				If nZ > 1 .Or. Len(aLocaliz[nW][4][1]) > 0
					cQuery	+= " OR "
				ElseIf nZ == 1 .And. Len(aLocaliz[nW][1]) == 0
					cQuery	+= " AND ( "
				EndIf
				cQuery	+= " " + cTableIN4 + ".IN4_LOCAL NOT BETWEEN '" + aLocaliz[nW][4][2][nZ][1] + "' AND '"  + aLocaliz[nW][4][2][nZ][2] + "' "
			Next nZ
		EndIf
		
		cQuery	+= " ) "
		
	Next nW
	
	cQuery	+= " AND " + cTableIN4 + ".IN4_CODINV = '" + cCodInv + "' "
	cQuery	+= " AND " + cTableIN4 + ".IN4_CODOPE = '' "
	cQuery	+= " AND " + cTableIN4 + ".D_E_L_E_T_ = '' "
	
	If TcSqlExec(cQuery) <> 0
		Help( ,, 'Est03OpIn4',, "Erro durante atualização da tabela IN4" + TCSQLError() +'  ', 1, 0 )
		lRet:= .F.
		Exit
	EndIf

Next nX

//Grava operadores
If lRet
	
	//Grava operadores nas IN4 com Endereço e Armazem
	Est03In4At(cCodInv)
	
	//Verifica e informa que existem IN4 sem operadores
	Est03In4No(cCodInv)
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Est03OpMin()
Retorna lista de Operadores ordenados por menor numero de contagens

@author jose.eulalio
@since  08/03/2016
@version 1.0
@return aOpMin
/*/
//--------------------------------------------------------------------
Function Est03OpMin(cCodInv)
Local cQuery

//Caso já esteja aberto
If Select("IN4OPMIN") > 0
	IN4OPMIN->(DbCloseArea())
EndIf

cQuery := " SELECT IN5_CODUSU, "
cQuery += " ( " 
cQuery += " 	SELECT COUNT(1) FROM " + RetSqlName("IN4")
cQuery += "	WHERE	IN4_CODOPE = IN5_CODUSU "
cQuery += "			AND IN4_CODINV = '" + cCodInv + "' "
cQuery += "			AND D_E_L_E_T_ = '' "
cQuery += " ) QTDE "
cQuery += " FROM " + RetSqlName("IN5")
cQuery += " WHERE		IN5_CODINV = '" + cCodInv + "' "
cQuery += " 			AND IN5_TIPOEQ = '01' "
cQuery += "			AND D_E_L_E_T_ = '' "
cQuery += " GROUP BY IN5_CODUSU " 
cQuery += " ORDER BY QTDE " 

cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"IN4OPMIN")

/*SELECT IN5_CODUSU,(SELECT COUNT(1) FROM IN4T10 WHERE IN4_CODOPE = IN5_CODUSU 
								AND IN4_CODINV = '000000025'
								AND D_E_L_E_T_ = '' ) QTDE  FROM IN5T10
WHERE IN5_CODINV = '000000025' AND IN5_TIPOEQ = '01'	AND D_E_L_E_T_ = '' 
GROUP BY IN5_CODUSU
ORDER BY QTDE*/ 
 
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Est03OpEnd()
Cria tabela de Operador x Endereço

@author jose.eulalio
@since  08/03/2016
@version 1.0
@return 
/*/
//--------------------------------------------------------------------
Function Est03OpEnd(cCodInv,cPlano,lDeleta)
Local lRet			:= .T.
Local cQuery		:= ""
Local cIndex		:= "CODINV+CODUSU"
Local cArquivo	:= ""
Local aLocaliz	:= Est03LcIn5(cCodInv,cPlano)
Local aCpos		:= {}
Local nZ			:= 0
Local nW			:= 0

Default lDeleta	:= .F.

cArquivo	:= "OPEND" + cCodInv
	
If lDeleta
	If MsFile(cArquivo,Nil,__cRDD)
		cQuery := "DROP TABLE OPEND" + cCodInv
		TCSQLEXEC(cQuery)
	EndIf
Else

	For nW := 1 To Len(aLocaliz)
	
		If MsFile(cArquivo,Nil,__cRDD)
			cQuery := " INSERT INTO " + cArquivo
			cQuery += " (FILIAL,CODINV,CODUSU,ARMAZEM,ENDERE) "   
		EndIf
	
		cQuery += " SELECT DISTINCT "
		cQuery += " 	IN4_FILIAL FILIAL,IN4_CODINV CODINV,IN5_CODUSU CODUSU,IN4_LOCAL ARMAZEM,IN4_LOCALI ENDERE   "
		cQuery += " FROM " + RetSqlName("IN4") + " IN4 " 
		cQuery += " JOIN " + RetSqlName("IN5") + " IN5 " 
		cQuery += " ON 	IN4.IN4_CODINV = IN5.IN5_CODINV "
		cQuery += " 		AND IN5.IN5_CODUSU = '" + aLocaliz[nW][3] + "' "
		cQuery += " WHERE "
		cQuery += " IN4.IN4_CODINV = '"+ cCodInv + "' "
		cQuery += " AND ( "
		
		//Endereços avulsos
		For nZ := 1 To Len(aLocaliz[nW][1])
			If !Empty(aLocaliz[nW][1][nZ])
				If nZ > 1
					cQuery	+= " OR "
				EndIf
				cQuery	+= " IN4.IN4_LOCALI = '" + aLocaliz[nW][1][nZ] + "' " 
			EndIf
		Next nZ
		
		//Endereços por range
		For nZ := 1 To Len(aLocaliz[nW][2])
			If nZ > 1 .Or. Len(aLocaliz[nW][1]) > 0
				cQuery	+= " OR "
			EndIf
			cQuery	+= " IN4.IN4_LOCALI BETWEEN '" + aLocaliz[nW][2][nZ][1] + "' AND '"  + aLocaliz[nW][2][nZ][2] + "' "
		Next nZ
		
		//Armazéns avulsos
		For nZ := 1 To Len(aLocaliz[nW][4][1])
			If nZ > 1
				cQuery	+= " OR "
			EndIf
			cQuery	+= " IN4.IN4_LOCAL = '" + aLocaliz[nW][4][1][nZ] + "' " 
		Next nZ
		
		//Armazéns por range
		If Len(aLocaliz[nW][4]) > 1
			For nZ := 1 To Len(aLocaliz[nW][4][2])
				If nZ > 1 .Or. Len(aLocaliz[nW][4][1]) > 0
					cQuery	+= " OR "
				EndIf
				cQuery	+= " IN4.IN4_LOCAL BETWEEN '" + aLocaliz[nW][4][2][nZ][1] + "' AND '"  + aLocaliz[nW][4][2][nZ][2] + "' "
			Next nZ
		EndIf
		
		cQuery += " ) "
		cQuery += "	AND IN5_TIPOEQ = '01' "
		cQuery += "	AND IN5.D_E_L_E_T_ = '' "
		cQuery += "	AND IN4.D_E_L_E_T_ = '' "
		
		cQuery += " "
		
		If ( TCSqlExec( cQuery ) < 0)
			FWWriteLog( RetSqlName("IN4"), TCSQLError(), 1, .F.  )
			lRet := .F.
		EndIf
		
		If !(MsFile(cArquivo,Nil,__cRDD))
			// - Criar a tabela temporaria
			ESTXCriaTb(cArquivo,"",cIndex,"02")
			// -  Popular as tabelas
			AADD(aCpos,{"FILIAL","CODINV","CODUSU","ARMAZEM","ENDERE"})
			ESTXInsert(cArquivo,cQuery,cArquivo,aCpos)
		EndIf
		
	Next nW
EndIf	
	
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} Est03In4At()
//Distribui as contagens para a IN4 Gerada

@author jose.eulalio
@since  08/03/2016
@version 1.0
@return 
/*/
//--------------------------------------------------------------------
Function Est03In4At(cCodInv,lRet,lArm,lEnd)
Local cQuery		:= ""
Local cTableIN4	:= RetSqlName("IN4")

Default lRet		:= .T.
Default lArm		:= .T.
Default lEnd		:= .T.

If lRet

	If Select("IN4ATU") > 0
		IN4ATU->(DbCloseArea())
	EndIf

	cQuery := " SELECT TOP 1 "
	cQuery += " 	IN4_CODPRO,IN4_LOCAL,IN4_LOCALI,IN4.R_E_C_N_O_,CODUSU, "
	cQuery += "	(	SELECT COUNT(1) " 
	cQuery += "		FROM " + cTableIN4 
	cQuery += "		WHERE	IN4_CODOPE = CODUSU "
	cQuery += "				AND IN4_CODINV = '" + cCodInv + "' " 
	cQuery += "				AND D_E_L_E_T_ = '' " 
	cQuery += "	) QTDRET "
	cQuery += " FROM " + cTableIN4 + " IN4 "
	cQuery += " JOIN OPEND" + cCodInv + " OPEND "
	cQuery += " ON	IN4.IN4_CODINV = OPEND.CODINV "
	If lArm
		cQuery += "		AND IN4.IN4_LOCAL = OPEND.ARMAZEM "
	EndIf
	If lEnd
		cQuery += "		AND IN4.IN4_LOCALI = OPEND.ENDERE "
	EndIf
	cQuery += " WHERE	IN4.IN4_CODINV = '" + cCodInv + "' "
	cQuery += "		AND IN4.IN4_CODOPE = '' "
	cQuery += "		AND IN4.D_E_L_E_T_ = '' "
	cQuery += " ORDER BY QTDRET, IN4_LOCAL, IN4_LOCALI "
	
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"IN4ATU")
	
	If Empty(IN4ATU->IN4_CODPRO)
		lRet := .F.
	EndIf
	
	If lRet
		cQuery := " UPDATE " + cTableIN4
		cQuery += " SET IN4_CODOPE = '" + IN4ATU->CODUSU + "' "
		cQuery += " WHERE R_E_C_N_O_ = " + Str(IN4ATU->R_E_C_N_O_) 
		
		If ( TCSqlExec( cQuery ) < 0)
			lRet := .F.
			Help( ,, 'A001Exclui',, "Erro na atualização dos operadores na contagem" + TCSQLError() +'  ', 1, 0 ) //Erro durante a exclusão da tabela IN2  
		EndIf	 
		
	EndIf
EndIf

If lRet
	//Grava operadores nas IN4 com Armazem e Endereço 
	Est03In4At(cCodInv,lRet,lArm,lEnd)
Else
	If lArm .And. lEnd
		//Grava operadores nas IN4 sem Endereço e com Armazem
		Est03In4At(cCodInv,.T.,.T.,.F.)
	EndIf
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} Est03OrdOp()
Ordena a contagem dos operadores

@author jose.eulalio
@since  10/03/2016
@version 1.0
@return 
/*/
//--------------------------------------------------------------------
Function Est03OrdOp(cCodInv)
Local lInvert		:= .F.
Local aAreaIN4	:= IN4->(GetArea())
Local cChave		:= ""
Local cSequen		:= ""
Local cCodOpe		:= ""

IN4->(DbSetOrder(3))
If IN4->(DbSeek(xFilial("IN4") + cCodInv))
	cChave		:= IN4->(IN4_FILIAL + IN4_CODINV)
	cSequen	:= "000"
	cCodOpe	:= IN4->IN4_CODOPE 
	While IN4->(!(EoF())) .And. IN4->(IN4_FILIAL + IN4_CODINV) ==  cChave
		
		//Pula os itens que deverão ficar invertidos
		If IN4->IN4_CODOPE <> cCodOpe
			cCodOpe	:= IN4->IN4_CODOPE
			cSequen	:= "000"
			lInvert := !lInvert
		EndIf
		
		If !lInvert
			cSequen := Soma1(cSequen)
			RecLock("IN4",.F.)
			IN4->IN4_SEQUEN := cSequen 
			IN4->(MsUnLock())
		EndIf
		
		IN4->(DbSkip())
	EndDo
	//Grava ordem invertida
	cSequen	:= "000"
	IN4->(DbSkip(-1))
	While IN4->(!(BoF())) .And. IN4->(IN4_FILIAL + IN4_CODINV) ==  cChave
		//cCodOpe	:= IN4->IN4_CODOPE
		If Empty(IN4->IN4_SEQUEN)
			cSequen := Soma1(cSequen)
			RecLock("IN4",.F.)
			IN4->IN4_SEQUEN := cSequen //-- Contagem Encerrada
			IN4->(MsUnLock())
		Else
			cSequen	:= "000"
		EndIf
		IN4->(DbSkip(-1))
	EndDo
	
EndIf

RestArea(aAreaIN4) 

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Est03In4No()
Verifica e informa se exitem IN4 sem operadores atribuídos para contagem

@author jose.eulalio
@since  12/03/2016
@version 1.0
@return 
/*/
//--------------------------------------------------------------------
Function Est03In4No(cCodInv)
Local cQuery		:= ""
Local cAliasIN4	:= GetNextAlias()

cQuery := " SELECT COUNT(*) SEMOPER FROM " + RetSqlName("IN4")
cQuery += " WHERE IN4_CODINV = '" + cCodInv + " ' 
cQuery += " AND IN4_CODOPE = '' AND D_E_L_E_T_ = '' "

cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasIN4)

If (cAliasIN4)->SEMOPER > 0
	Help( ,,'A03NoIn4Cont',,"Existem itens de contagem sem operadores atribuídos. Utilize a rotina de Gestão Analítica para atribuir operadores.",1,0)
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Est03OperGrid()
Atualiza o grid conforme o operador selecionado.

@author jose.eulalio
@since  12/03/2016
@version 1.0
@return 
/*/
//--------------------------------------------------------------------
Function Est03OperGrid()
Local oModel	:=	FwModelActive()
Local oView  :=	FwViewActive()
Local cCodInv	:=	oModel:GetModel("IN4MASTER"):GetValue("IN4_CODINV")
Local dDtRefe	:=	oModel:GetModel("IN4MASTER"):GetValue("IN4_DTREFE")
Local cCodOpe	:=	oModel:GetModel("IN4MASTER"):GetValue("IN4_CODOPE")
Local cPlanil	:=	oModel:GetModel("IN4MASTER"):GetValue("IN4_PLANIL")
Local lRet	:= .F.

If ExistCpo("IN5",cCodInv + Dtos(dDtRefe) + cCodOpe,4)
	// Desabilitar o model
	oModel:DeActivate()
	
	//Posicionar no item selecionado.
	DbSelectArea("IN4")
	IN4->(DbSetOrder(4))
	If IN4->(DbSeek(xFilial("IN4") + cCodInv + Dtos(dDtRefe) + cCodOpe + cPlanil))
		oModel:Activate()
		oView:Refresh()
	EndIf
	lRet:= .T.
Endif

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} Est03IniValid()
Validação do campo quantidade , verificar se o inventario foi iniciado

@author Bruno.Schmidt
@since  12/03/2016
@version 1.0
@return 
/*/
//--------------------------------------------------------------------
Function Est03IniValid()
Local oModel			:=	FwModelActive()
Local oModelCabec	:= oModel:GetModel("IN4MASTER")
Local oModelDetail	:= oModel:GetModel("IN4DETAIL")
Local cCodInv			:=	oModelCabec:GetValue("IN4_CODINV")
Local dDtRefe			:=	oModelCabec:GetValue("IN4_DTREFE")
Local cCodOpe			:=	oModelCabec:GetValue("IN4_CODOPE")
Local cPlanil			:=	oModelCabec:GetValue("IN4_PLANIL")
Local cAliasTMP		:= ""
Local nQtdIniciada	:= ""

cAliasTMP := GetNextAlias()	
BeginSQL Alias cAliasTMP
	SELECT COUNT(IN4_SITUAC) QtdIniciada
	FROM %Table:IN4%
	WHERE IN4_FILIAL = %xFilial:IN4%
	AND IN4_CODINV = %Exp:cCodInv%
	AND IN4_DTREFE = %Exp:dDtRefe%
	AND IN4_CODOPE = %Exp:cCodOpe%
	AND IN4_PLANIL = %Exp:cPlanil%
	AND IN4_SITUAC <> '0' AND %NotDel%
EndSQL
nQtdIniciada := (cAliasTMP)->QtdIniciada
(cAliasTMP)->(dbCloseArea())

If nQtdIniciada <= 0 
	MsgInfo( "Só é possivel informar quantidade se a batida estiver iniciada",'Aviso')
	oModelDetail:LoadValue("IN4_QTDCON",0) 
EndIf

Return .T.