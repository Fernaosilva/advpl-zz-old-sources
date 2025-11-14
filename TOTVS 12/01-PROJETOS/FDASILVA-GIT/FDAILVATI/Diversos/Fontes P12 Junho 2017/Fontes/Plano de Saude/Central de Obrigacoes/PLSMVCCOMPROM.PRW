#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#Include 'TOPCONN.CH'
#IFDEF lLinux
	#define CRLF Chr(13) + Chr(10)
#ELSE
	#define CRLF Chr(10)
#ENDIF
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@return aRotina	Lista de opcoes do menu

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
Local aRotSIP := {}
Local aRotSIB := {}
Local aRotCri := {}
Local aRotObr := {}

//Funções do SIP
ADD OPTION aRotSIP Title 'Relatório Sintético'		Action 'PLSR499(B3D->B3D_TIPOBR)' OPERATION 2 ACCESS 0
ADD OPTION aRotSIP Title 'Limpa Processamento'		Action 'CENLMPDAD(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO)' OPERATION 2 ACCESS 0

//Funções do SIB
ADD OPTION aRotSIB Title 'Impor Arq Ret'				Action 'PLSSIBRPX(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_CODIGO,B3D->B3D_ANO,B3D->B3D_TIPOBR)'OPERATION 2 ACCESS 0
ADD OPTION aRotSIB Title 'Impor Arq Conf'				Action 'PLSSIBCNX(B3D->B3D_TIPOBR)'OPERATION 2 ACCESS 0
ADD OPTION aRotSIB Title 'Histórico Arq SBX'			Action 'PLSARQSIB(B3D->B3D_TIPOBR)'OPERATION 4 ACCESS 0
ADD OPTION aRotSIB Title 'Movimen. SIB'				Action 'PLSMOVSIB(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_CODIGO,B3D->B3D_ANO,B3D->B3D_TIPOBR)'OPERATION 2 ACCESS 0
ADD OPTION aRotSIB Title 'Rel. Taxa Saúde'			Action 'PLSR460'OPERATION 2 ACCESS 0

//ADD OPTION aRotSIB Title 'Sinalizar Envio ANS' 		Action 'PLCOMPMF("4")'	OPERATION 10 ACCESS 0

//Funções de tratamento de críticas
ADD OPTION aRotCri Title 'Analise de Críticas' 		Action 'PlCritCom'		OPERATION 2 ACCESS 0
ADD OPTION aRotCri Title 'Exp Crít CSV' 				Action 'Processa( {||PlExpCriNIO(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO)}, "Exportação de Críticas" , "Exportando Críticas" , .F. )'		OPERATION 2 ACCESS 0

//Menu Principal
ADD OPTION aRotObr Title 'SIB'							Action aRotSIB OPERATION 2 ACCESS 0
ADD OPTION aRotObr Title 'SIP'							Action aRotSIP OPERATION 2 ACCESS 0
ADD OPTION aRotObr Title 'Criticas'					Action aRotCri OPERATION 2 ACCESS 0
ADD OPTION aRotObr Title 'Gerar Arquivo Envio'		Action 'PLGERXMLCN' OPERATION 2 ACCESS 0
ADD OPTION aRotObr Title 'Mudar Status Comprom.' 	Action 'PLCOMPMF' OPERATION 10 ACCESS 0
	
ADD OPTION aRotina Title 'Alterar' 					Action 'VIEWDEF.PLSMVCCOMPROM'	OPERATION 4 ACCESS 0
ADD OPTION aRotina Title 'Obrigações'					Action aRotObr OPERATION 2 ACCESS 0

Return aRotina
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para o conjunto B3D e B3E

@return oModel	objeto model criado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
// Cria as estruturas a serem usadas no Modelo de Dados
Local oStruB3D 		:= FWFormStruct( 1, 'B3D' )
Local oStruB3E 		:= FWFormStruct( 1, 'B3E' )
Local oModel // Modelo de dados construído

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( 'PLSMVCCOMPROM' )

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'B3DMASTER', /*cOwner*/ , oStruB3D )
// Adiciona ao modelo componente de grid
oModel:AddGrid( 'B3EDETAIL', 'B3DMASTER', oStruB3E )

// Faz relacionamento entre os componentes do model
oModel:SetRelation( 'B3EDETAIL',  { 	{ 'B3E_FILIAL', 'xFilial( "B3E" )' },;
											{ 'B3E_CODOPE' , 'B3D_CODOPE' },;
											{ 'B3E_CDOBRI' , 'B3D_CDOBRI' },;
											{ 'B3E_ANO' , 'B3D_ANO' },;
											{ 'B3E_CDCOMP' , 'B3D_CODIGO' };
					}, B3E->( IndexKey( 1 ) ) )
					
// Adiciona a descrição do Modelo de Dados
oModel:SetDescription( 'Compromissos' )

// Adiciona a descrição dos Componentes do Modelo de Dados
oModel:GetModel( 'B3DMASTER' ):SetDescription( "Compromissos" )
oModel:GetModel( 'B3EDETAIL' ):SetDescription( "Contatos" )

//Seta Chaves primarias
oModel:SetPrimaryKey({})

// Retorna o Modelo de dados
Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para o conjunto B3D e B3E

@return oView	objeto view criado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oModel := FWLoadModel( 'PLSMVCCOMPROM' )
// Cria as estruturas a serem usadas na View
Local oStruB3D 			:= FWFormStruct( 2, 'B3D' )
Local oStruB3E 			:= FWFormStruct( 2, 'B3E' )

// Interface de visualização construída
Local oView

oView := FWFormView():New()

// Define qual Modelo de dados será utilizado
oView:SetModel( oModel )

// Adiciona no nosso View um controle do tipo formulário (antiga Enchoice)
oView:AddField( 'VIEW_B3D', oStruB3D, 'B3DMASTER' )

//Adiciona no nosso View um controle do tipo Grid (antiga Getdados)
oView:AddGrid( 'VIEW_B3E', oStruB3E, 'B3EDETAIL' )

oStruB3E:RemoveField('B3E_CODOPE')
oStruB3E:RemoveField('B3E_CDOBRI')
oStruB3E:RemoveField('B3E_ANO')
oStruB3E:RemoveField('B3E_CDCOMP')

// Cria um "box" horizontal para receber cada elemento da view
oView:CreateHorizontalBox( 'SUPERIOR', 50 )
oView:CreateHorizontalBox( 'INFERIOR', 50 )

// Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView( 'VIEW_B3D', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_B3E', 'INFERIOR' )

//Insiro descrições nas views
oView:EnableTitleView( 'VIEW_B3D', "Compromisso" )
oView:EnableTitleView( 'VIEW_B3E', "Contatos do Compromisso" )

//Adiciona campo incremental
oView:AddIncrementField( 'VIEW_B3E', 'B3E_CODIGO' )

// Retorna o objeto de View criado
Return oView
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLBRWCOMPR

Tela que exibe todos os compromissos

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLBRWCOMPR()
Local aCoors := FWGetDialogSize( oMainWnd )
Local oFWLayer
Local oPnl
Local oBrowse
Private oDlgPrinc

B3D->(dbSetOrder(2))

Define MsDialog oDlgPrinc Title 'Compromissos' From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel

	//Cria o conteiner
	oFWLayer := FWLayer():New()
	oFWLayer:Init( oDlgPrinc, .F., .T. )

	//Crio a linha principal da tela
	oFWLayer:AddLine( 'LINE', 100, .F. )
	//Divido a linha em 2 colunas.. a esquerda ficarão os grids e a direita a agenda
	oFWLayer:AddCollumn( 'COL', 100, .T., 'LINE' )

	//pega o objeto da coluna da esqueda
	oPnl := oFWLayer:GetColPanel( 'COL', 'LINE' )
	
	//
	// FWmBrowse Superior Obrigações
	//
	oBrowse:= FWmBrowse():New()
	// Aqui se associa o browse ao componente de tela
	oBrowse:SetOwner( oPnl )
	
	oBrowse:SetDescription( "Compromissos" )
	oBrowse:SetAlias( 'B3D' )
	
	// Define de onde virao os botoes deste browse
	oBrowse:SetMenuDef( 'PLSMVCCOMPROM' )
	oBrowse:SetProfileID( '1' )
	oBrowse:ForceQuitButton()
	oBrowse:DisableDetails()
	oBrowse:SetWalkthru(.F.)
	oBrowse:SetAmbiente(.F.)
	//1=Em Processamento;2=Criticado;3=Pronto para o Envio;4=Em processamento ANS;5=Criticado pela ANS;6=Finalizado
	oBrowse:AddLegend( "B3D_STATUS=='1'", "YELLOW", "Em Processamento" )
	oBrowse:AddLegend( "B3D_STATUS=='2'", "RED", "Criticado" )
	oBrowse:AddLegend( "B3D_STATUS=='3'", "BLUE", "Pronto para o Envio" )
	oBrowse:AddLegend( "B3D_STATUS=='4'", "ORANGE", "Em processamento ANS" )
	oBrowse:AddLegend( "B3D_STATUS=='5'", "BLACK", "Criticado pela ANS" )
	oBrowse:AddLegend( "B3D_STATUS=='6'", "GREEN", "Finalizado" )
	
	oBrowse:Activate()
		
	Activate MsDialog oDlgPrinc Center

Return NIL
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLCOMPMF

Rotina que centraliza as regras de mudanca de fase de um compromisso

@param cStatus	 Status em que quero colocar o compromisso

@return lRet	Indica se atualizou .T. ou nao .F. o status

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLCOMPMF() 
Local lRet := .F.
Local lManual := .T. //cStatus $ "4,5,6"  //Indica se o status está sendo alterado por JOB ou pela rotina da central
Local aArea	:= GetArea()

Local aButtons := {}
Local aItens := {"1=Em Processamento",;
					"2=Criticado",;
					"3=Pronto para o Envio",;
					"4=Em processamento ANS",;
					"5=Criticado pela ANS",;
					"6=Finalizado"}
Local oCmbStatus
Local nCmbStatus := 1
Local oDlg
Local cStatus := ""
Local nOpca := 0
Local nCmbStatus := ""

LOCAL bOK       := { || nOpca := 1, oDlg:End() }
LOCAL bCancel   := { || oDlg:End() }


DEFINE MSDIALOG oDlg TITLE "Mudança de Status" FROM 000, 000  TO 200, 300 COLORS 0, 16777215 PIXEL

@ 048, 029 MSCOMBOBOX oCmbStatus VAR nCmbStatus ITEMS aItens SIZE 090, 010 OF oDlg COLORS 0, 16777215 PIXEL
EnchoiceBar(oDlg,bOK,bCancel,,aButtons)

ACTIVATE MSDIALOG oDlg CENTERED

If nOpca == 1 .and. nCmbStatus != ""

	BEGIN TRANSACTION
	
	cStatus := nCmbStatus
	cStatusAtual := B3D->B3D_STATUS

	If cStatus == "" .OR.;
		(cStatus == "1" .AND. !(cStatusAtual$"5,3,2") ) .OR.; 
		(cStatus == "2" .AND. !(cStatusAtual$"1,3") ) .OR.;
		(cStatus == "3" .AND. !(cStatusAtual$"1,2") ) .OR.;
		(cStatus == "4" .AND. !(cStatusAtual$"1,2,3,5") ) .OR.;
		(cStatus == "5" .AND. !(cStatusAtual$"4") ) .OR.;
		(cStatus == "6" .AND. !(cStatusAtual$"4") )
		
		lRet := .F.
		If lManual
			If cStatus == "" 
				cMensagem := "Informe o status"
			Else
				cMensagem := "Não é permitido passar do Status " + X3COMBO("B3D_STATUS",cStatusAtual) ;
							+ " para o Status " + X3COMBO("B3D_STATUS",cStatus)
			EndIf 
			Help( ,, 'HELP',,  cMensagem, 1, 0)
		EndIf
		
	Else	
		//Perguntar ao usuario se deseja continuar
		If !lManual .OR. ApMsgNoYes ("Deseja mudar a fase de " + X3COMBO("B3D_STATUS",cStatusAtual) + ;
										" para " + X3COMBO("B3D_STATUS",cStatus) ,"Central de Obrigações")
		
			Reclock("B3D",.F.)
				B3D->B3D_STATUS := cStatus 
			MsUnlock()
			//Gravar histórico da mudança de fase
			PlCompHist(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO,cStatusAtual,cStatus)

		EndIf
	EndIf
	
	If lRet
		ConfirmSX8()
	Else
		RollBackSx8()
		DisarmTransaction()
	EndIf
	
	END TRANSACTION

EndIf

RestArea(aArea)

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlCompHist

Funcao generica para incluir historico da mudanca do status do compromisso

@param cCodOpe		Numero de registro da operadora na ANS
@param cCodObri		Chave da obrigacao
@param cAno			Ano do compromisso
@param cCodComp		Chave do compromisso
@param cStatusAnt	Status anterior
@param cStatus		Novo Status

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlCompHist(cCodOpe,cCodObri,cAno,cCodComp, cStatusAnt, cStatus)

	Reclock("B3G",.T.)		
		B3G->B3G_FILIAL 	:= xFilial("B3D")
		B3G->B3G_CODOPE 	:= cCodOpe 
		B3G->B3G_CDOBRI 	:= cCodObri
		B3G->B3G_ANO 		:= cAno
		B3G->B3G_CDCOMP 	:= cCodComp
		B3G->B3G_DATA 	:= dDataBase
		B3G->B3G_HORA 	:= Time()
		B3G->B3G_STANTE 	:= cStatusAnt
		B3G->B3G_STATUA 	:= cStatus
		B3G->B3G_LOGIN 	:= __cUserId + " - " + cUserName
	MsUnlock()

Return nil
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlExpCriNIO

Funcao criada para exportar dados de criticas para arquivo CSV

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlExpCriNIO(cOpe,cObri,cAno,cComp)
Local oExcel

Local cArq			:= "" 
Local cPath		:= ""

Local aHeader		:= {}

Local nArq			:= 0
Local nLen 		:= 0
Local nI			:= 1
Local nProc		:= 0

Default cOpe	:= ""
Default cObri	:= ""
Default cAno	:= ""
Default cComp	:= ""


If Pergunte('PLSCRICSV',.T.,"Exportação de críticas para CSV",.F.)
	
	cArq := CriaTrab(Nil, .F.)
	
	cPath := AllTrim(MV_PAR01)
	
	cTipoCri := IIf(Empty(MV_PAR02),"3",Alltrim(str(MV_PAR02)))
	cTipoCri := IIf(cTipoCri=="3","",cTipoCri)
	
	cStatus := IIf(Empty(MV_PAR03),"3",Alltrim(str(MV_PAR03)))
	cStatus := IIf(cStatus=="3","",cStatus)
	
	nArq := FCreate(cPath + cArq + ".CSV")
	 
	If nArq == -1
	 
		MsgAlert("Nao conseguiu criar o arquivo!")
		Return
	 
	EndIf
	
	//Carrega cabeçalho
	
	SX3->(DbSetOrder(1))
	 
	If SX3->(MsSeek("B3F"))
	 
		While SX3->X3_Arquivo == "B3F" .And. !SX3->(EOF())
		 
			If X3Uso(SX3->X3_Usado) .OR. SX3->X3_Campo == "B3F_FILIAL"
				 
				AAdd(aHeader, {Trim(SX3->X3_Titulo),;
				SX3->X3_Campo ,;
				SX3->X3_Picture ,;
				SX3->X3_Tamanho ,;
				SX3->X3_Decimal ,;
				SX3->X3_Valid ,;
				SX3->X3_Usado ,;
				SX3->X3_Tipo ,;
				SX3->X3_Arquivo ,;
				SX3->X3_Context,;
				SX3->X3_RELACAO})
	
				nLen++
			EndIf
			 
			SX3->(dbSkip())
		
		EndDo 
		
		//Escreve cabeçalho
		cLinha := ""
		For nI:=1 To nLen
			cLinha += aHeader[nI][1] + ";" 
		Next nI
		//cLinha += "CHAVE;" 
		
		FWrite(nArq, cLinha + Chr(13) + Chr(10))
		IncProc("Recuperando dados...")
		ProcessMessage()
		cLinha := ""
		
		cSql := "SELECT *"
		cSql += " FROM " + RetSqlName("B3F") + " "
		cSql += " WHERE "
		cSql += " B3F_FILIAL = '" + xFilial("B3L") + "' "
		cSql += " AND B3F_CODOPE = '"+ cOpe +"'"
		cSql += " AND B3F_CDOBRI = '"+ cObri +"'"
		If !Empty(cComp)
			cSql += " AND B3F_ANO = '"+ cAno +"'"
			cSql += " AND B3F_CDCOMP = '"+ cComp +"'"
		EndIf
		If !Empty(cStatus)
			cSql += " AND B3F_STATUS = '"+ cStatus +"'"
		EndIf
		If !Empty(cTipoCri)
			cSql += " AND B3F_TIPO = '"+ cTipoCri +"'"
		EndIf
		
		cSql := ChangeQuery(cSql)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCRI",.F.,.T.)
		
		If !TRBCRI->(Eof())
	
			Do While !TRBCRI->(Eof()) 
				cLinha := ""
				nProc++
				If nProc % 100 == 0
					IncProc(Alltrim(Str(nProc)) + " registros processados.")
					ProcessMessage()
				EndIf
				For nI:=1 To nLen
					If aHeader[nI][2] == "B3F_FILIAL"
						cLinha += xFilial("B3F") + ";"
					ElseIf AllTrim(aHeader[nI][2]) $ "B3F_TIPO;B3F_STATUS"
						cLinha += RETCBOX(aHeader[nI][2],TRBCRI->&(aHeader[nI][2])) + ";"
					Else
						If aHeader[nI][10] == "V"
							cLinha += &(aHeader[nI][11]) + ";"
						Else
							If aHeader[nI][8]=="D"
						 		cLinha += Dtos(TRBCRI->&(aHeader[nI][2]))+ ";"
					 		ElseIf aHeader[nI][8]=="N"
						 		cLinha += AllTrim(Str(TRBCRI->&(aHeader[nI][2]))) + ";"
					 		Else
					 			cLinha += TRBCRI->&(aHeader[nI][2]) + ";"
					 		EndIf
						EndIf
					EndIf 
				Next nI
							
				cLinha += ";" + Chr(13) + Chr(10)
				FWrite(nArq, cLinha)
				TRBCRI->(dbSkip())
				cLinha := ""
			EndDo
		EndIf
		
		TRBCRI->(dbCloseArea()) 
	EndIf
	
	IncProc("Gravando arquivo.")
	ProcessMessage()
	FClose(nArq)
	
	If ApOleClient("MSExcel")
	 
		IncProc("Exportação concluída. Abrindo arquivo.")
		ProcessMessage()
		oExcel := MSExcel():New()
		 
		oExcel:WorkBooks:Open(cPath + cArq + ".CSV")
		 
		oExcel:SetVisible(.T.)
		 
		oExcel:Destroy()
		 
		FErase(cPath + cArq + ".CSV")
			
	Else
		IncProc("Exportação concluída.")
		ProcessMessage()
	EndIf
EndIf
 
Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLGERXMLCN

Funcao criada para exportar dados de criticas para arquivo CSV

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLGERXMLCN()

If B3A->B3A_TIPO == "1"//SIP
	PLCNXMLSIP(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_CODIGO,B3D->B3D_ANO,B3A->B3A_TIPO )
ElseIf B3A->B3A_TIPO == "2"//SIB
	PLCNXMLSIB(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_CODIGO,B3D->B3D_ANO,B3A->B3A_TIPO )
EndIf

Return

MenuDef()
ModelDef()
ViewDef()
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlCritCom
Funcao criada para verificar se o número de criticas não ultrapassa o limite do grid do MVC

@param cAlias		Area de trabalho corrente

@return lRetorno	retorno logico indicando se foi .T. ou nao .F. encontrado registros

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------

Function PlCritCom()

If PlLimitGrid(B3D->B3D_CODOPE,B3D->B3D_CDOBRI)
	If ApMsgNoYes ("Existem mais criticas do que é possível exibir em tela. Deseja exportar as críticas para CSV?","Central de Obrigações")
		Processa( {||PlExpCriNIO(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO)}, "Exportação de Críticas" , "Exportando Críticas" , .F. )
	EndIf
Else
	FWExecView('Vizualizar'	,'PLSMVCCRITICA', MODEL_OPERATION_VIEW	,, { || .T. } )
EndIf

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CENLMPDAD
Funcao criada para chamar a limpeza dos dados processados pela central para a obrigacao

@param cOpe		Codigo da operadora
@param cObri	Codigo da obrigacao
@param cAno		Ano do compromisso
@param cComp	Codigo do compromisso

@author timoteo.bega
@since 17/07/2016
/*/
//--------------------------------------------------------------------------------------------------
Function CENLMPDAD(cCodOpe,cCodObr,cAno,cCDComp)
Local nCont			:= 0
Local aSays 		:={}
Local aButtons		:={}
Local cSql			:= ""
Local cAliTmp		:= GetNextAlias()
Local nCont			:= 0
Local lMsg			:= .T.
Local cTab			:= ""
Local cMsg			:= ""
Local nOpca 		:= 0// Inicializa o log de processamento
Default cCodOpe	:= ""
Default cCodObr	:= ""
Default cAno		:= ""
Default cCDComp	:= ""

ProcLogIni( aButtons ) 

AADD(aSays, 'Este programa tem como objetivo limpar os dados processados do SIP.')  
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( .T., FechaBatch(), nOpca:=0 ) }} ) 
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( 'Central de Obrigacoes - Limpeza dos dados do SIP por Compromisso', aSays, aButtons,, 220, 560 )

If nOpca == 1

	ProcLogIni({},"CENOBRSIP")
	ProcLogAtu("INICIO")
	ProcLogAtu("MENSAGEM","Iniciando Limpeza do Processamento SIP","Iniciando Limpeza do Processamento SIP")
	Proc2BarGauge( {||LimpaTabela("B3F","Tabela B3F - Criticas da Central de Obrigacoes",cCodOpe,cCodObr,cAno,cCDComp)},"Central de Obrigacoes" ,"Limpeza do dados do SIP" ,"Excluindo registros. Aguarde...")
	Proc2BarGauge( {||LimpaTabela('B3H','Tabela B3H - Fila de Sintentizacao',cCodOpe,cCodObr,cAno,cCDComp)},"Central de Obrigacoes" ,"Limpeza do dados do SIP" ,"Excluindo registros. Aguarde...")
	Proc2BarGauge( {||LimpaTabela('B3L','Tabela B3L - Eventos X Despesas',cCodOpe,cCodObr,cAno,cCDComp)},"Central de Obrigacoes" ,"Limpeza do dados do SIP" ,"Excluindo registros. Aguarde...")
	Proc2BarGauge( {||LimpaTabela('B3Q','Tabela B3Q - Temporaria de Eventos X Despesas',cCodOpe,cCodObr,cAno,cCDComp)},"Central de Obrigacoes" ,"Limpeza do dados do SIP" ,"Excluindo registros. Aguarde...")
	ProcLogAtu("FIM")
EndIf  

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LimpaTabela
Funcao criada para limpar os dados processados pela central para a obrigacao

@param cTab		Tabela onde serao excluidos os registros
@param cMsg		Mensagem com o nome da tabela para a regua
@param cOpe		Codigo da operadora
@param cObri	Codigo da obrigacao
@param cAno		Ano do compromisso
@param cComp	Codigo do compromisso

@author timoteo.bega
@since 17/07/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function LimpaTabela(cTab,cMsg,cCodOpe,cCodObr,cAno,cCDComp)
Local cSql			:= ""
Local cAliTmp		:= GetNextAlias()
Local nCont			:= 0
Local lMsg			:= .T.
Default cTab		:= ""
Default cMsg		:= ""
Default cCodOpe	:= ""
Default cCodObr	:= ""
Default cAno		:= ""
Default cCDComp	:= ""

Do Case
	Case cTab == "B3L"
		cSql := "SELECT R_E_C_N_O_ REC FROM " + RetSqlName(cTab) + " WHERE B3L_FILIAL='" + xFilial(cTab) + "' AND B3L_CODOPE='" + cCodOpe + "' AND B3L_CODOBR='" + cCodObr + "' AND B3L_ANOCMP='" + cAno + "' AND B3L_CDCOMP='" + cCdComp + "' AND D_E_L_E_T_=' ' "
	Case cTab == "B3H"
		cSql := "SELECT R_E_C_N_O_ REC FROM " + RetSqlName(cTab) + " WHERE B3H_FILIAL='" + xFilial(cTab) + "' AND B3H_CODOPE='" + cCodOpe + "' AND B3H_CDOBRI='" + cCodObr + "' AND B3H_ANO='" + cAno + "' AND B3H_CDCOMP='" + cCdComp + "' AND B3H_ALIAS='B3L' AND D_E_L_E_T_=' ' "
	Case cTab == "B3F"
		cSql := "SELECT R_E_C_N_O_ REC FROM " + RetSqlName(cTab) + " WHERE B3F_FILIAL='" + xFilial(cTab) + "' AND B3F_CODOPE='" + cCodOpe + "' AND B3F_CDOBRI='" + cCodObr + "' AND B3F_ANO='" + cAno + "' AND B3F_CDCOMP='" + cCdComp + "' AND B3F_ORICRI='B3L' AND D_E_L_E_T_=' ' "
	Case cTab == "B3Q"
		cSql := "SELECT R_E_C_N_O_ REC FROM " + RetSqlName(cTab) + " WHERE B3Q_FILIAL='" + xFilial(cTab) + "' AND B3Q_CODOPE='" + cCodOpe + "' AND B3Q_CODOBR='" + cCodObr + "' AND B3Q_ANOCMP='" + cAno + "' AND B3Q_CDCOMP='" + cCdComp + "' AND D_E_L_E_T_=' ' "
EndCase

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAliTmp,.F.,.T.)
		
If !(cAliTmp)->(Eof())

	ProcRegua(-1)

	While !(cAliTmp)->(Eof())
		(cTab)->(dbGoTo((cAliTmp)->REC))
		(cTab)->(RecLock(cTab,.F.))
		(cTab)->(dbDelete())
		(cAliTmp)->(dbSkip())
		nCont++
		Sleep(500)
		If nCont % 100 == 0
			IncProcG1(cMsg + " [" + AllTrim(Str(nCont)) + "] registros excluidos")
		EndIf
	EndDo

	(cAliTmp)->(dbCloseArea())
	lMsg := .F.

EndIf

If lMsg
	MsgInfo("Nenhum dado encontrado para ser excluido foi encontrado!" + CRLF + cMsg)
EndIf

Return