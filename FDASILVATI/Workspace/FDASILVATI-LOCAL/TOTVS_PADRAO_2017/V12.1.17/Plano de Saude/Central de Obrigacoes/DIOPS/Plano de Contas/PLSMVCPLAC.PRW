#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'

#DEFINE COD_CONTA  	1
#DEFINE DES_CONTA  	2
#DEFINE VIG_INI  		3
#DEFINE VIG_FIN  		4

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCPLAC
//PLPLACON
Manutencao de balancete

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCPLAC()
	
	Local oBrowse	:= Nil

	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B8B')
	oBrowse:SetDescription("Plano de Contas da ANS") //Plano de Contas
	oBrowse:SetMenuDef( 'PLSMVCPLAC' )
	oBrowse:Activate()

Return( NIL )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
	Private aRotina	:= {}

	aAdd( aRotina, { "Pesquisar"			, 'PesqBrw'				, 0 , 1 , 0 , .T. } ) //Pesquisar
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCPLAC'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCPLAC'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCPLAC'	, 0 , 3 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Alterar"				, 'VIEWDEF.PLSMVCPLAC'	, 0 , 4 , 0 , NIL } ) //Excluir

Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B8B

@return oModel	objeto model criado

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	
	Local oStruB8B 	:= FWFormStruct( 1, 'B8B', , )
	Local oModel		:= MPFormModel():New( "Plano de Contas ANS", /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'B8BMASTER', NIL, oStruB8B )
	oModel:GetModel( 'B8BMASTER' ):SetDescription( "Plano de Contas ANS" )
	oModel:SetDescription( "Plano de Contas ANS" )

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B8B

@return oView	objeto view criado

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	
	Local oModel   := FWLoadModel( 'PLSMVCPLAC' )
	Local oStruB8B := FWFormStruct( 2, 'B8B' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B8B' , oStruB8B, 'B8BMASTER' )
	oView:CreateHorizontalBox( 'SUPERIOR', 100 )
	oView:SetOwnerView( 'VIEW_B8B', 'SUPERIOR' )
	oView:EnableTitleView( 'VIEW_B8B', "Plano de Contas ANS" )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLCARPLCO

Rotina para leitura e importação do arquivo de plano de contas da ANS.

@author TOTVS PLS Team
@since 08/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLCARPLCO(cTipo)

	Local aSay		:= {}
	Local aButton	:= {}
	Local nOpc		:= 0
	Local Titulo	:= 'Importacao de Balancete Diops'
	Local cDesc1	:= 'Processamento do arquivo do Balancete '
	Local cDesc2	:= ''
	Local cDesc3	:= ''
	Local lOk		:= .T.
	Local lManual := .T.
	Local aErro := {}
	Private cCadastro	:= "Processamento do arquivo de Balancete DIOPS"
	DEFAULT cTipo := ""

	If Empty(cTipo) .OR. cTipo == "3" //Diops
		
		aAdd( aSay, cDesc1 )
		aAdd( aSay, cDesc2 )
		aAdd( aSay, cDesc3 )
		
		aAdd( aButton, { 5, .T., { || nOpc := 5, Pergunte('PLSDIOPCS',.T.,Titulo,.F.) } } )
		aAdd( aButton, { 1, .T., { || nOpc := 2, Iif( ValidaPergunta(), FechaBatch(), nOpc := 0 ) } } )
		aAdd( aButton, { 2, .T., { || FechaBatch()            } } )
		
		FormBatch( Titulo, aSay, aButton )
		
		If nOpc == 2
			
			cArq	:= AllTrim(mv_par01)
			
			If !Empty(cArq)
				Processa( { || lOk := PLImPlaCsv(lManual, cArq, aErro) },'Aguarde','Processando...',.F.)
				DelClassIntf()
			Else
				MsgInfo("Para confirmar o processamento selecione um arquivo.","TOTVS")
			EndIf
			
		EndIf
	Else
		
		Alert("Operação não disponível para este tipo de obrigação.")
		
	EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ValidaPergunta

Funcao criada para verificar se as perguntas obrigatorias foram respondidas

@return lRet	Verdadeiro (.T.) se as perguntas foram respondidas, senao Falso (.F.)

@author timoteo.bega
@since 03/06/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ValidaPergunta()
	
	Local lRet	:= .T.
	Local cMsg	:= ""

	If Empty(mv_par01)
		lRet := .F.
		cMsg += "Qual arquivo deve ser importado ?" + CRLF
	EndIf

	If !lRet
		MsgInfo("Os seguintes parametros nao foram respondidos: " + CRLF + CRLF + cMsg ,"TOTVS")
	EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLImPlaCsv

Funcao criada para importar o arquivo CSV do Plano de Contas ANS

@author everton.mateus
@since 30/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLImPlaCsv(lManual, cArq, aErro)

	Local cLinha	:= ""
	Local cConta    := ""
	Local cData    := ""
	Local nI	:= 0
	Local lRet := .T.
	Local aDados	:= {}
	Local oModel 	:= FWLoadModel('PLSMVCPLAC')
	DEFAULT lManual	:= .T.
	DEFAULT cArq	:= ""
	DEFAULT aErro	:= {}
	
	If !File(cArq)
		MsgStop("O arquivo " +cArq + " não foi encontrado. A importação será abortada!","[AEST901] - ATENCAO")
		Return
	EndIf
	
	FT_FUSE(cArq)
	If lManual
		ProcRegua(FT_FLASTREC())
	EndIf

	FT_FGOTOP()
	While !FT_FEOF()
		If lManual
			IncProc("Lendo arquivo texto...")
		EndIf
		
		cLinha := FT_FREADLN()
	
		AADD(aDados,Separa(cLinha,";",.T.))
		
		FT_FSKIP()
	EndDo

	Begin Transaction
		
		If lManual
			ProcRegua(Len(aDados))
		EndIf
		
		B8B->(DbSetOrder(1))//B8B_FILIAL+B8B_CONTA+B8B_VIGINI+B8B_VIGFIN
		
		nLen := Len(aDados)
		If nLen > 0
			
			For nI :=1 to Len(aDados)
				
				If lManual
					IncProc("Importando Plano de Contas ANS...")
				EndIf
							
				cConta  	:= Alltrim(aDados[nI,COD_CONTA])
				cDescri	:= Alltrim(aDados[nI,DES_CONTA])
				dVigIni 	:= CtoD(aDados[nI,VIG_INI])
				dVigFin 	:= CtoD(aDados[nI,VIG_FIN])
				
				lExist := B8B->(MsSeek(xFilial("B8B")+PadR( cConta, tamSX3("B8B_CONTA")[1])+DtoS(dVigIni)))
				
				If lExist
					nOpcMVC := MODEL_OPERATION_UPDATE
				Else
					nOpcMVC := MODEL_OPERATION_INSERT
				EndIf
					
				oModel:SetOperation( nOpcMVC )
				
				oModel:Activate()
				
				oModel:SetValue( 'B8BMASTER',	'B8B_FILIAL',	xFilial("B8B"))
				oModel:SetValue( 'B8BMASTER',	'B8B_CONTA' ,	cConta)
				oModel:SetValue( 'B8BMASTER',	'B8B_DESCRI',	cDescri)
				oModel:SetValue( 'B8BMASTER',	'B8B_VIGINI',	dVigIni)
				oModel:SetValue( 'B8BMASTER',	'B8B_VIGFIN',	dVigFin)
				
				If oModel:VldData()
					oModel:CommitData()
				Else
					aErro := oModel:GetErrorMessage()
					DisarmTransaction()
					Exit
				EndIf
				
				oModel:DeActivate()
				
			Next nI
			
		EndIf
	End Transaction

	oModel:Destroy()
	FreeObj(oModel)
	oModel := Nil

	FT_FUSE()
	
	ApMsgInfo("Importação do Plano de Contas ANS foi concluída com sucesso!","SUCESSO")
 
Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DataTrimestre

Funcao criada para transformar a data em trimestre valido para o SIP

@param cData	Data (AAAAMMDD) que sera transformata em trimestre (AAAAMM) ou AAAAMMDD inicial ou final do trimestre
@param nOpc		Tipo de retorno	
	1 - monto o retorno da data AAAAMMDD inicial
	2 - monto o retorno da data AAAAMMDD final
	3 - default - monto o retorno do trimestre AAAAMM

@return cTrimestre	Retorno o trimestre identificado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function Trimestre(cData)
	
	Local nTrimestre	:= 1
	Local nAscan		:= 0
	Local cTrimestre	:= ""
	Local aPeriodos		:= {}
	Default cData		:= DTOS(dDataBase)

	aAdd(aPeriodos,{"01","02","03"})
	aAdd(aPeriodos,{"04","05","06"})
	aAdd(aPeriodos,{"07","08","09"})
	aAdd(aPeriodos,{"10","11","12"})

	//Identifico o trimestre que pertence a data
	nAscan := Ascan( aPeriodos,{|x| x[1] == Substr(cData,5,2) .Or. x[2] == Substr(cData,5,2) .Or. x[3] == Substr(cData,5,2)})
	If nAscan > 0//Devo proteger nTrimestre de receber zero
		nTrimestre := nAscan
	EndIf

	cTrimestre := PADL(Alltrim(Str(nTrimestre)),3,"0")

Return cTrimestre
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} B8BDescri

Retorna a descricao da conta para campo campo virtual

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Function B8BDescri()
	Local cDescri	:= ""
	
	cDescri := POSICIONE('B8B',3,XFILIAL('B8B')+B8A->(B8A_CONTA),'B8B_DESCRI')
	
	If Empty(cDescri)

		cDescri := POSICIONE('B8B',1,XFILIAL('B8B')+B8A->(B8A_CODOPE+B8A_CONTA),'B8B_DESCRI')

	EndIf
	
Return cDescri