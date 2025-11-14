#INCLUDE "JURA170.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH" 
#INCLUDE "FWMVCDEF.CH"
			
//-------------------------------------------------------------------
/*/{Protheus.doc} JURA170
Fila de Sincronização

@author André Spirigoni Pinto
@since 06/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA170()
Local oBrowse
Local lRet := (SuperGetMV("MV_JFSINC",.F.,'2') == '2')

//Valida se a integração com o Legal Desk está ativada antes de abrir a tela
If lRet
	JurMsgErro(STR0008) //"O parâmetro MV_JFSINC deve ser configurado para abrir a fila de integração."
Else
	oBrowse := FWMBrowse():New()
	oBrowse:SetDescription( STR0007 )
	oBrowse:SetAlias( "NYS" )
	oBrowse:SetLocate()
	JurSetLeg( oBrowse, "NYS" )
	JurSetBSize( oBrowse )
	
	oBrowse:SetFilterDefault("NYS_STATUS == 1")
	
	oBrowse:Activate()
Endif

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

@author André Spirigoni Pinto
@since 06/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
//aAdd( aRotina, { STR0002, "VIEWDEF.JURA170", 0, 2, 0, NIL } ) // "Visualizar"
//aAdd( aRotina, { STR0003, "VIEWDEF.JURA170", 0, 3, 0, NIL } ) // "Incluir"
//aAdd( aRotina, { STR0004, "VIEWDEF.JURA170", 0, 4, 0, NIL } ) // "Alterar"
//aAdd( aRotina, { STR0005, "VIEWDEF.JURA170", 0, 5, 0, NIL } ) // "Excluir"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA170", 0, 8, 0, NIL } ) // "Imprimir"
aAdd( aRotina, { STR0009, "J170CARGA()", 0, 3, 0, .T. } ) // "Carga Inicial"
                                              	
Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Campos Exportação Personalizada

@author André Spirigoni Pinto
@since 06/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel  := FWLoadModel( "JURA170" )
Local oStructNYS
Local oView

oStructNYS := FWFormStruct( 2, "NYS" )

JurSetAgrp( 'NYS',, oStructNYS )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "NYSMASTER", oStructNYS, "NYSMASTER"  )   
                                                   
oView:CreateHorizontalBox( "PRINCIPAL" , 100 )

oView:SetOwnerView( "NYSMASTER" , "PRINCIPAL" )

oView:SetUseCursor( .T. )
oView:EnableControlBar( .T. )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados da fila de sincronização

@author André Spirigoni Pinto
@since 06/03/14
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oStructNYS := NIL
Local oModel     := NIL

//-----------------------------------------
//Monta a estrutura do formulário com base no dicionário de dados
//-----------------------------------------
oStructNYS := FWFormStruct(1,"NYS")

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA170", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NYSMASTER", /*cOwner*/, oStructNYS,/*Pre-Validacao*/,/*Pos-Validacao*/,/*{ |oM| J170Load(oM) }*/) 
oModel:GetModel( "NYSMASTER" ):SetDescription( STR0007 ) //"Fila de sincronização"

JurSetRules( oModel, "NYSMASTER",, 'NYS' )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} J170GRAVA
Faz a gravação na fila de sincronização.

@Params	xModel   Recebe o modelo de dados em casos em que a manipulação 
										está sendo feita via modelo ou o nome da tabela quando   
										via Reclock
@Params  cChave   Chave do registro que foi manipulado
@Params  cOper    Operação que está sendo realizada, quando via Reclock
@Params  lForce   Força a gravação na fila de sincronização (usado na situação de 
					retorno da revisão para gravar os lançamentos)

@author André Spirigoni Pinto
@since 10/03/14
@version 1.0

/*/
//-------------------------------------------------------------------
Function J170GRAVA(xModel, cChave, cOper, lForce)
Local aArea       := GetArea()
Local aAreaNYS    := {}
Local lRet        := .T.
Local cModelo     := ""
Local cModNSinc   := SuperGetMV("MV_JMDLSIN", ,"") //Relação dos modelos que não serão sincronizados e não devem gerar registros na fila

Default cOper     := ""
Default lForce    := .F.

If SuperGetMV("MV_JFSINC",.F.,'2') == '1' .And. (!JurIsRest() .Or. lForce) //Varíavel do JurRESTModel que define se a operação é pelo REST ou não  
	If ValType(xModel) == "C" //Manipulação manual ou inclusão prioritária de pré-fatura (Em revisão)
		Do Case
		Case xModel == "NUE"
		  	cModelo := "JURA144"
		Case xModel == "NVY"
			cModelo := "JURA049"
		Case xModel == "NV4"
			cModelo := "JURA027"
		Case xModel == "SA1"
			cModelo := "JURA148"
		Case xModel == "NVE"
			cModelo := "JURA070"	
		Case xModel == "NXA"
			cModelo := "JURA204"			
		Case xModel == "NVQ"
			cModelo := "JURA030"	
		Case xModel == "NT0"
			cModelo := "JURA096"	
		Case xModel == "CTO"
			cModelo := "CTBA140"		
		Case xModel == "CTT"
			cModelo := "CTBA030"	
		Case xModel == "SM2"
			cModelo := "MATA090"	
		Case xModel == "ACY"
			cModelo := "FATA110"	
		Case xModel == "SE4"
			cModelo := "MATA360"	
		Case xModel == "NX0"
			cModelo := "JURA202"
		Case xModel == "JURA202E"
			cModelo := xModel
		Case xModel == "SU5"
			cModelo := "TMKA070"
		OtherWise
			lRet := .F.
		EndCase
	Else                      //Manipulação via Model
		cModelo := xModel:GetId()
		cOper := AllTrim(str(xModel:GetOperation()))
	EndIf

	If lRet .And. (cOper $ "3/4/5") .And. !(cModelo $ cModNSinc) 
		aAreaNYS := NYS->(GetArea())
		NYS->( dbSetOrder( 2 ) )
		If NYS->( dbSeek( xFilial( 'NYS' ) + PadR(cModelo,10,' ') + PadR(cChave,160,' ') + '1' ) )
			RecLock("NYS",.F.)
			NYS->NYS_TSTAMP := JurTime(.T.,.F.)
			NYS->NYS_OPERAT := cOper
			NYS->(MsUnlock())
			NYS->(DbCommit())
		Else	
			RecLock("NYS",.T.)
			NYS->NYS_FILIAL := xFilial('NYS')
			NYS->NYS_CODIGO := GetSXENum("NYS","NYS_CODIGO")
			NYS->NYS_MODELO := cModelo
			NYS->NYS_CHAVE  := cChave
			NYS->NYS_OPERAT := cOper
			NYS->NYS_TSTAMP := JurTime(.T.,.F.)
			NYS->NYS_STATUS := "1"
			NYS->(MsUnlock())
			NYS->(DbCommit())
			ConfirmSX8()
		Endif
		RestArea( aAreaNYS )
	EndIf

EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J170Load
Função que carrega os dados manualmente para fazer o filtro do campo
status e evitar que o REST receba linhas com o status de já sincronizado

CRS - Não será utilizado pois a Juritis irá excluir o registro da fila
após sincronizar, além disso, quando o registro estava com situação 2
era montada a estrutura XML, mas sem valores.

@author André Spirigoni Pinto
@since 10/03/14
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function J170Load( oObj, lCopy )
Local aArea := GetArea()
Local aRet := {}
Local cTmp := ''
Local cQuery := ''
Local cItem := ''
Local nRecno := 0

If Select( 'NYS' ) > 0
	cItem := NYS->NYS_CODIGO
	nRecno := NYS->( Recno() )
	NYS->( dbCloseArea() )
Endif

cTmp := GetNextAlias()
cQuery := ""
cQuery += "SELECT * FROM " + RetSqlName( 'NYS' ) + " NYS "
cQuery += " WHERE NYS_FILIAL = '" + xFilial('NYS') + "' "
cQuery += " AND NYS_STATUS = '1' "

If (cItem <> '')
	cQuery += " AND NYS_CODIGO = '" + cItem + "'"
Endif

cQuery += " AND NYS.D_E_L_E_T_ = ' ' "

dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .F., .T. )

// Como tem o campo R_E_C_N_O_, nao é preciso informar qual o campo contem o Recno() real
aRet := FWLoadByAlias( oObj, cTmp, 'NYS' ) 

(cTmp)->( dbCloseArea() )

RestArea( aArea )

If !Empty(nRecno)
	NYS->( dbSelectArea("NYS") )
	NYS->( dbGoto(nRecno) )
Endif

Return aRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} J170CARGA
Exibe o Pergunte (SX1 - JURA170) para escolha dos modelos que devem sofrer
a carga inicial na fila de sincronização.

@author Cristina Cintra
@since 19/05/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function J170CARGA()
Local aArea    := GetArea()
Local oGrid
Local lUsaInteg := SuperGetMV("MV_JFSINC",.F.,'2') == '1'

	If lUsaInteg
		oGrid:=FWGridProcess():New("JURA170",STR0009,STR0010,{|oGrid, lEnd|J170Exec(oGrid)},"JURA170"/*Pergunte*/) //"Carga Inicial""Escolha os modelos para carga inicial da fila de sincronização."
		oGrid:SetMeters(2)
		oGrid:Activate()
	Else
		MsgInfo(STR0011) //"Opção disponível apenas quando utilizada a Integração com LegalDesk! - MV_JFSINC = '1'"
	Endif

RestArea(aArea)

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} J170Exec
Executa a carga inicial de todos os registros dos modelos escolhidos
na fila de sincronização.

@author Cristina Cintra
@since 19/05/15
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J170Exec(oGrid)
Local aArea    := GetArea()
Local aFila    := {}
Local lTodos   := (MV_PAR01 == 1) //Opção de todos os modelos

/*Não alterar a ordem abaixo para respeitar a predecessão dos cadastros*/

	oGrid:SetMaxMeter(2, 1, STR0013) //"Gravação da carga inicial da fila de sincronização"

	If lTodos .Or. MV_PAR30 == 1 //Moedas
		aFila := J170Array(aFila, "CTBA140", "CTO", "CTO_MOEDA")
	EndIf		
	
	If lTodos .Or. MV_PAR31 == 1 //Grupo Jurídico / Centro de Custo
		aFila := J170Array(aFila, "CTBA030", "CTT", "CTT_CUSTO")
	EndIf		
	
	If lTodos .Or. MV_PAR32 == 1 //Municípios
		aFila := J170Array(aFila, "FISA010", "CC2", "CC2_EST", "CC2_CODMUN")
	EndIf
	
	If lTodos .Or. MV_PAR32 == 1 //Países
		aFila := J170Array(aFila, "JURA194", "SYA", "YA_CODGI")
	EndIf	
		
	If lTodos .Or. MV_PAR03 == 1 //Idioma de faturamento
		aFila := J170Array(aFila, "JURA029", "NR1", "NR1_COD")
	EndIf	
		
	If lTodos .Or. MV_PAR04 == 1 //Fechamento Período
		aFila := J170Array(aFila, "JURA030", "NVQ", "NVQ_COD")
	EndIf

	If lTodos .Or. MV_PAR05 == 1 //Tipo de Honorário
		aFila := J170Array(aFila, "JURA037", "NRA", "NRA_COD")
	EndIf

	If lTodos .Or. MV_PAR06 == 1 //Área Jurídica
		aFila := J170Array(aFila, "JURA038", "NRB", "NRB_COD")
	EndIf

	If lTodos .Or. MV_PAR07 == 1 //Tipo de atividade
		aFila := J170Array(aFila, "JURA039", "NRC", "NRC_COD")
	EndIf

	If lTodos .Or. MV_PAR12 == 1 //Tipo Tabela de serviços
		aFila := J170Array(aFila, "JURA047", "NRK", "NRK_COD")
	EndIf	

	If lTodos .Or. MV_PAR08 == 1 //Serviços Tabelados
		aFila := J170Array(aFila, "JURA040", "NRD", "NRD_COD")
	EndIf

	If lTodos .Or. MV_PAR09 == 1 //Tabela de Serviços 
		aFila := J170Array(aFila, "JURA041", "NRE", "NRE_COD")
	EndIf	

	If lTodos .Or. MV_PAR10 == 1 //Tipos de despesas 
		aFila := J170Array(aFila, "JURA044", "NRH", "NRH_COD")
	EndIf	

	If lTodos .Or. MV_PAR13 == 1 //Subárea Jurídica
		aFila := J170Array(aFila, "JURA048", "NRL", "NRL_COD")
	EndIf	
	
	If lTodos .Or. MV_PAR15 == 1 //Categ Participantes
		aFila := J170Array(aFila, "JURA050", "NRN", "NRN_COD")
	EndIf		
	
	If lTodos .Or. MV_PAR16 == 1 //Docs E-bill
		aFila := J170Array(aFila, "JURA057", "NRW", "NRW_COD")
	EndIf			

	If lTodos .Or. MV_PAR17 == 1 //Empr E-bill
		aFila := J170Array(aFila, "JURA058", "NRX", "NRX_COD")
	EndIf	

	If lTodos .Or. MV_PAR18 == 1 //Escritórios
		aFila := J170Array(aFila, "JURA068", "NS7", "NS7_COD")
	EndIf	

	If lTodos .Or. MV_PAR20 == 1 //Feriados
		aFila := J170Array(aFila, "JURA078", "NW9", "NW9_COD")
	EndIf		

	If lTodos .Or. MV_PAR22 == 1 //Cotações Mensais
		aFila := J170Array(aFila, "JURA111", "NXQ", "NXQ_ANOMES", "NXQ_CMOEDA")
	EndIf							

	If lTodos .Or. MV_PAR23 == 1 //Localidades
		aFila := J170Array(aFila, "JURA123", "NTP", "NTP_COD")
	EndIf

	If lTodos .Or. MV_PAR27 == 1 //Tp Prestação Contas
		aFila := J170Array(aFila, "JURA164", "NUO", "NUO_COD")
	EndIf				

	If lTodos .Or. MV_PAR26 == 1 //Participantes
		aFila := J170Array(aFila, "JURA159", "RD0", "RD0_CODIGO")
	EndIf	

	If lTodos .Or. MV_PAR11 == 1 //Tipos de Originação
		aFila := J170Array(aFila, "JURA045", "NRI", "NRI_COD")
	EndIf	
	
	If lTodos .Or. MV_PAR25 == 1 //Clientes
		aFila := J170Array(aFila, "JURA148", "SA1", "A1_COD", "A1_LOJA")
	EndIf	

	If lTodos .Or. MV_PAR19 == 1 //Casos
		aFila := J170Array(aFila, "JURA070", "NVE", "NVE_CCLIEN", "NVE_LCLIEN", "NVE_NUMCAS")
	EndIf		

	If lTodos .Or. MV_PAR21 == 1 //Contratos
		aFila := J170Array(aFila, "JURA096", "NT0", "NT0_COD")
	EndIf		

	If lTodos .Or. MV_PAR34 == 1 //Tipo de Retorno / Situação de Cobrança
		aFila := J170Array(aFila, "JURA073", "NSC", "NSC_COD")
	EndIf

	If lTodos .Or. MV_PAR35 == 1 //Grupo de Clientes
		aFila := J170Array(aFila, "FATA110", "ACY", "ACY_GRPVEN")
	EndIf

	If lTodos .Or. MV_PAR36 == 1 //Condição de Pagamento
		aFila := J170Array(aFila, "MATA360", "SE4", "E4_CODIGO")
	EndIf

	If lTodos .Or. MV_PAR37 == 1 //Motivos de WO
		aFila := J170Array(aFila, "JURA140", "NXV", "NXV_COD")
	EndIf

	If lTodos .Or. MV_PAR38 == 1 //Contatos
		aFila := J170Array(aFila, "JURA232", "SU5", "U5_CODCONT")
	EndIf

	/* Gravação da Parte 1*/
	//Efetiva a gravação dos registros do array na fila de sincronização via banco
	If Len(aFila) > 0
		J170GRBCO(oGrid, aFila)
		aFila := {}
	EndIf
	/* Gravação da Parte 1*/

	oGrid:SetIncMeter(1)

	If lTodos .Or. MV_PAR02 == 1 //Lançamento Tabelado
		aFila := J170Array(aFila, "JURA027", "NV4", "NV4_COD")
	EndIf		

	If lTodos .Or. MV_PAR14 == 1 //Despesa
		aFila := J170Array(aFila, "JURA049", "NVY", "NVY_COD")
	EndIf	

	If lTodos .Or. MV_PAR24 == 1 //Time Sheet
		aFila := J170Array(aFila, "JURA144", "NUE", "NUE_COD")
	EndIf	

	If lTodos .Or. MV_PAR28 == 1 //Pré-faturas
		aFila := J170Array(aFila, "JURA202", "NX0", "NX0_COD")
	EndIf				
	
	If lTodos .Or. MV_PAR29 == 1 //Faturas
		aFila := J170Array(aFila, "JURA204", "NXA", "NXA_CESCR", "NXA_COD")
	EndIf		

	/* Gravação da Parte 2*/
	If Len(aFila) > 0
		J170GRBCO(oGrid, aFila)		
	EndIf
	/* Gravação da Parte 2*/

	oGrid:SetIncMeter(1)
				 	
	RestArea(aArea)

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} J170Array
Executa a varredura dos modelos e alimenta o array.

@Param aFila   Array com os registros que devem ser incluídos na fila 
								de sincronização.

@author Cristina Cintra
@since 19/05/15
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J170Array(aFila, cModelo, cTabela, cCampo1, cCampo2, cCampo3)
Local aArea     := GetArea()
Local cCampoFil := Iif(Substr(cTabela, 1, 1) == "S", Substr(cTabela, 2, 2) + "_FILIAL" , cTabela + "_FILIAL")

Default aFila   := {}
Default cCampo2 := "" 
Default cCampo3 := ""

	DbSelectArea(cTabela)
	(cTabela)->( dbGoTop() )
	While !(cTabela)->(EOF())
			Aadd(aFila, {cModelo, (cTabela)->&(cCampoFil) + (cTabela)->&(cCampo1) + Iif(!Empty(cCampo2), (cTabela)->&(cCampo2),"") + Iif(!Empty(cCampo3), (cTabela)->&(cCampo3),"")})
		(cTabela)->(dbSkip())
	End
	
	RestArea(aArea)

Return aFila

//-------------------------------------------------------------------
/*/{Protheus.doc} J170GRBCO
Efetiva a gravação dos registros do array na fila de sincronização via banco.

@Param aFila   Array com os registros que devem ser incluídos na fila 
								de sincronização, contendo o modelo e a chave.

@author Cristina Cintra
@since 19/05/15
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J170GRBCO(oGrid, aFila)
Local aArea    := GetArea()
Local cOper    := "3" //Para a carga inicial será sempre inclusão
Local nQtdFila 
Local nI

Default aFila := {}

	nQtdFila := Len(aFila)
	
	oGrid:SetMaxMeter(nQtdFila, 2, "%") 

	For nI := 1 to nQtdFila
		RecLock("NYS",.T.)
		NYS->NYS_FILIAL := xFilial("NYS")
		NYS->NYS_CODIGO := GETSXENUM('NYS','NYS_CODIGO')
		NYS->NYS_MODELO := aFila[nI][1]
		NYS->NYS_CHAVE  := aFila[nI][2]
		NYS->NYS_OPERAT := cOper
		NYS->NYS_TSTAMP := JurTime(.T.,.F.)
		NYS->NYS_STATUS := "1"
		NYS->(MsUnlock())
		NYS->(DbCommit())
		ConfirmSX8() 
		oGrid:SetIncMeter(2)
	Next nI

	RestArea(aArea)
			
Return