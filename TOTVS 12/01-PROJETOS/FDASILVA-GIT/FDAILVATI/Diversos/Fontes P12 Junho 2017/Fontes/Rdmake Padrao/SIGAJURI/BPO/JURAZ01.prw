#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURAZ01
Cadastro de Cliente de atualização de índices

@author Jorge Luis Branco Martins Junior
@since 24/03/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURAZ01()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( "Clientes - BPO" )
oBrowse:SetAlias( "Z01" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "Z01" )
JurSetBSize( oBrowse )
oBrowse:Activate()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Jorge Luis Branco Martins Junior
@since 24/03/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { "Pesquisar" , "PesqBrw"        , 0, 1, 0, .T. } )  //"Pesquisar"
aAdd( aRotina, { "Visualizar", "VIEWDEF.JURAZ01", 0, 2, 0, NIL } ) //"Visualizar"
aAdd( aRotina, { "Incluir"   , "VIEWDEF.JURAZ01", 0, 3, 0, NIL } ) //"Incluir"
aAdd( aRotina, { "Alterar"   , "VIEWDEF.JURAZ01", 0, 4, 0, NIL } ) //"Alterar"
aAdd( aRotina, { "Excluir"   , "VIEWDEF.JURAZ01", 0, 5, 0, NIL } ) //"Excluir"
aAdd( aRotina, { "Imprimir"  , "VIEWDEF.JURAZ01", 0, 8, 0, NIL } ) //"Imprimir"
aAdd( aRotina, { "Relatório Andamentos"  , "JURRZ03()", 0, 1, 0, NIL } ) //"Relatório Andamentos"
aAdd( aRotina, { "Uso total andamentos x Vista"  , "JZ01QTDTOT(.T.)", 0, 1, 0, NIL } ) //"Uso total andamentos x Vista"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Log de Importação de Publicações

@author Jorge Luis Branco Martins Junior
@since 24/03/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURAZ01" )
Local oStruct := FWFormStruct( 2, "Z01" )
Local oStructZ03 := FWFormStruct( 2, "Z03" )
Local oStructZ06 := FWFormStruct( 2, "Z06" )
Local oStructZ09 := FWFormStruct( 2, "Z09" )

oStruct:RemoveField("Z01_COD")
oStructZ03:RemoveField("Z03_LOGIN")
oStructZ06:RemoveField("Z06_LOGIN")
oStructZ09:RemoveField("Z09_LOGIN")

oStruct:SetProperty('Z01_SENHA',MVC_VIEW_INSERTLINE,.T.)
oStruct:SetProperty('Z01_RAZAOS',MVC_VIEW_INSERTLINE,.T.)

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURAZ01_VIEW", oStruct, "Z01MASTER"  )
oView:AddGrid(  "JURAZ01_Z03", oStructZ03, "Z03DETAIL" )
oView:AddGrid(  "JURAZ01_Z06", oStructZ06, "Z06DETAIL" )
oView:AddGrid(  "JURAZ01_Z09", oStructZ09, "Z09DETAIL" )

oView:CreateHorizontalBox( "FORMFIELD", 50 )
oView:CreateHorizontalBox( "FORMFOLDER", 50 )

oView:CreateFolder("FOLDER_01","FORMFOLDER")
oView:AddSheet("FOLDER_01", "ABA_Z03", "Andamentos Auto" )
oView:AddSheet("FOLDER_01", "ABA_Z06", "Publicações" )
oView:AddSheet("FOLDER_01", "ABA_Z09", "Distribuições" )

oView:CreateHorizontalBox("FORMFOLDERZ03",100,,,'FOLDER_01',"ABA_Z03")
oView:CreateHorizontalBox("FORMFOLDERZ06",100,,,'FOLDER_01',"ABA_Z06")
oView:CreateHorizontalBox("FORMFOLDERZ09",100,,,'FOLDER_01',"ABA_Z09")

oView:SetOwnerView( "JURAZ01_VIEW", "FORMFIELD" )
oView:SetOwnerView( "JURAZ01_Z03", "FORMFOLDERZ03" )
oView:SetOwnerView( "JURAZ01_Z06", "FORMFOLDERZ06" )
oView:SetOwnerView( "JURAZ01_Z09", "FORMFOLDERZ09" )

oView:SetDescription( "Clientes - BPO" ) //"Clientes - BPO"
oView:EnableControlBar( .T. )

//Ações relacionadas
oView:AddUserButton( "Uso de Andamentos", "GACIMG32", { | oView | JZ01QTDPROC(.T./*lMsg*/)} )
oView:AddUserButton( "Consumo total cliente x VISTA", "GACIMG32", { | oView | JZ01QTDPROC(.T./*lMsg*/,,.T./*lAgend*/)} )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Clientes - Atualização de índices

@author Jorge Luis Branco Martins Junior
@since 24/03/16
@version 1.0

@obs Z01MASTER - Dados de Clientes - Atualização de índices

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructZ01 := FWFormStruct( 1, "Z01" )
Local oStructZ03 := FWFormStruct( 1, "Z03" )
Local oStructZ06 := FWFormStruct( 1, "Z06" )
Local oStructZ09 := FWFormStruct( 1, "Z09" )

oStructZ03:RemoveField( "Z03_LOGIN" )
oStructZ06:RemoveField( "Z06_LOGIN" )
oStructZ09:RemoveField( "Z09_LOGIN" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURAZ01", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "Z01MASTER", NIL, oStructZ01, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( "Modelo de Dados de Clientes" ) //"Modelo de Dados de Clientes"
oModel:GetModel( "Z01MASTER" ):SetDescription( "Dados de Clientes - Atualização de índices" ) //"Dados de Clientes - Atualização de índices"

oModel:AddGrid( "Z03DETAIL", "Z01MASTER" /*cOwner*/, oStructZ03, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:SetRelation( "Z03DETAIL", { { "Z03_FILIAL", "XFILIAL('Z03')" }, { "Z03_LOGIN", "Z01_LOGIN" } }, Z03->( IndexKey( 1 ) ) )

oModel:AddGrid( "Z06DETAIL", "Z01MASTER" /*cOwner*/, oStructZ06, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:SetRelation( "Z06DETAIL", { { "Z06_FILIAL", "XFILIAL('Z06')" }, { "Z06_LOGIN", "Z01_LOGIN" } }, Z06->( IndexKey( 1 ) ) )

oModel:AddGrid( "Z09DETAIL", "Z01MASTER" /*cOwner*/, oStructZ09, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:SetRelation( "Z09DETAIL", { { "Z09_FILIAL", "XFILIAL('Z09')" }, { "Z09_LOGIN", "Z01_LOGIN" } }, Z09->( IndexKey( 1 ) ) )

oModel:GetModel( "Z03DETAIL" ):SetDescription( "Andamentos Auto" ) // "Andamentos Auto"
oModel:SetOptional( "Z03DETAIL" , .T. ) 

oModel:GetModel( "Z06DETAIL" ):SetDescription( "Publicações" ) // "Publicações"
oModel:SetOptional( "Z06DETAIL" , .T. )

oModel:GetModel( "Z09DETAIL" ):SetDescription( "Distribuições" ) // "Distribuições"
oModel:SetOptional( "Z09DETAIL" , .T. )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JZ01QTDPROC
Retorna a quantidade de processos

@author André Spirigoni Pinto
@since 10/08/16
@version 1.0

/*/
//-------------------------------------------------------------------
Function JZ01QTDPROC(lMsg,cLogin,lAgend, nEscritorio)
Local nQtd := 0
Local oWs := WSAndamentoProcessualService():New()
Local oMZ03 := Nil
Local cNome := ""
Local cToken := ""
Local nCt := 0
Local cLinha := ""

Default lMsg := .F.
Default cLogin := ""
Default LAgend := .F. //Informa se devem ser considerada a quantidade de processos na fila de agendamentos.
Default nEscritorio := 0


if Empty(cLogin)
	oMZ03 := FwModelActive()
	oMZ03 := oMZ03:GetModel("Z03DETAIL")
	
	cNome := oMZ03:GetValue("Z03_NOMER")
	cToken := oMZ03:GetValue("Z03_TOKEN")
	
	if (nEscritorio == 0)
		nEscritorio := val(oMZ03:GetValue("Z03_CESCRI"))
	Endif
Else
	cNome := JurGetDados("Z03",1,xFilial("Z03")+cLogin, "Z03_NOMER")
	cToken := JurGetDados("Z03",1,xFilial("Z03")+cLogin, "Z03_TOKEN")
	if (nEscritorio == 0)
		nEscritorio := val(JurGetDados("Z03",1,xFilial("Z03")+cLogin, "Z03_CESCRI"))
	Endif
Endif

if !Empty(cNome) .And. !Empty(cToken)

	nHdl := FCreate("/spool/listaCliente.txt")

	oWs:cnomeRelacional := cNome
	oWs:ctoken := cToken
	
	//se deve verificar os agendados
	if (lAgend)
		oWs:getAndamentosAgendados()
		if oWS:oWSgetAndamentosAgendadosreturn == Nil
			nQtd := 0
		Elseif len(oWS:oWSgetAndamentosAgendadosreturn:oWsProcesso) == 1
			nQtd := 0
		Else
			if nEscritorio > 0
				For nCt := 1 to len(oWS:oWSgetAndamentosAgendadosreturn:oWsProcesso)
					if (oWS:oWSgetAndamentosAgendadosreturn:oWsProcesso[nCt]:ncodEscritorio == nEscritorio)
						nQtd++
						cLinha := oWS:oWSgetAndamentosAgendadosreturn:oWsProcesso[nCt]:cnumeroProcesso + CRLF
						FWrite(nHdl, cLinha, Len(cLinha))
					Endif
				Next
			Else
				nQtd := len(oWS:oWSgetAndamentosAgendadosreturn:oWsProcesso)
			Endif			
		Endif
	Endif
	
	oWs:getAndamentos()
	
	if oWS:oWSgetAndamentosreturn == Nil
		nQtd += 0
		If lMsg .And. nQtd == 0
			alert("Erro ao obter dados do cliente na VISTA.")
		Endif
	Elseif len(oWS:oWSgetAndamentosreturn:oWsProcesso) == 1
		nQtd += 0
		If lMsg .And. nQtd == 0
			alert("Nenhum processo cadastrado.")
		Endif
	Else 
		if nEscritorio > 0
			For nCt := 1 to len(oWS:oWSgetAndamentosreturn:oWsProcesso)
				if (oWS:oWSgetAndamentosreturn:oWsProcesso[nCt]:ncodEscritorio == nEscritorio)
					nQtd++
					cLinha := oWS:oWSgetAndamentosreturn:oWsProcesso[nCt]:cnumeroProcesso + CRLF
					FWrite(nHdl, cLinha, Len(cLinha))
				Endif
			Next
		Else
			nQtd += len(oWS:oWSgetAndamentosreturn:oWsProcesso)
		Endif
		
		If lMsg
			alert(I18N("Encontrados #1 processos cadastrados.",{cValToChar(nQtd)}))
		Endif
	Endif
	
	FClose(nHdl)
	
Endif

//limpa o objeto
oWs:Reset()
freeObj(oWs)
oWs := Nil

Return nQtd


//-------------------------------------------------------------------
/*/{Protheus.doc} JZ01QTDTOT
Retorna a quantidade de processos cadastrados e agendados de todos os clientes

@author André Spirigoni Pinto
@since 16/08/16
@version 1.0

/*/
//-------------------------------------------------------------------
Function JZ01QTDTOT(lMsg)
Local nQtd := 0
Local aArea := GetArea()

Default lMsg := .F.

DbSelectArea("Z01")
While !Z01->(EOF())
	nQtd += JZ01QTDPROC(.F./*lMsg*/,Z01->Z01_LOGIN,.T./*lAgend*/,-1)
	Z01->(dbSkip())
End

RestArea(aArea)

if lMsg
	alert(I18N("Encontrados #1 processos cadastrados e agendados.",{cValToChar(nQtd)}))
Endif

Return nQtd

//-------------------------------------------------------------------
/*/{Protheus.doc} JVSAGRUPA
Retorna a quantidade de processos cadastrados e agendados de todos os clientes

@author André Spirigoni Pinto
@since 16/08/16
@version 1.0

/*/
//-------------------------------------------------------------------
Function JVSAGRUPA(cCodigo, cNome)
Local oWs := WSEscritorioServiceService():New()
Local cRet := ""

Default cCodigo := AllTrim(FWFLDGET("Z06_CGRUP"))
Default cNome := AllTrim(FWFLDGET("Z06_NOMER"))

oWs:cnomeRelacional := cNome
oWs:ctoken := Alltrim(SuperGetMv("MV_ZTOKENT",.F.,'143bd708303ffab6a4c2e1319c10b5af'))
oWs:ncodEscritorio := val(cCodigo)

oWs:getEscritorio()

if oWs:oWSgetEscritorioreturn != nil .And. oWs:oWSgetEscritorioreturn:lStatus 
	cRet := oWs:oWSgetEscritorioreturn:oWSretorno:cperfilContratante
	cNome := oWs:oWSgetEscritorioreturn:oWSretorno:cnome
	
	alert("Grupo relacionado ao nome " + cNome)
Else
	alert("Verifique o cadastro no sistema V-SAP. Nenhum escritório encontrado com este código.")
Endif

oWs:reset()
FwFreeObj(oWs)

Return cRet