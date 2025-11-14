#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
#include 'PLSMVCBENE.CH'

#DEFINE SIB_INCLUIR    "1" // Incluir
#DEFINE SIB_RETIFIC    "2" // Retificar
#DEFINE SIB_MUDCONT    "3" // Mud.Contrat
#DEFINE SIB_CANCELA    "4" // Cancelar
#DEFINE SIB_REATIVA    "5" // Reativar

#DEFINE MVCERRCOD 5
#DEFINE MVCERRDES 6
#DEFINE MVCERRSOL 7
#DEFINE PDTE_VALID		"1" // Pendente Validacao
#DEFINE VALIDO         "2" // Valido
#DEFINE INVALIDO			"3" // Invalido
#DEFINE ENV_ANS        "4" // Enviado ANS
#DEFINE CRIT_ANS       "5" // Criticado ANS
#DEFINE ACAT_ANS       "6" // Acatado ANS
#DEFINE CANCELADO      "7" // Cancelado
#DEFINE JOB_VALID		"1" // Job Validacao
#DEFINE ESPELHO_COMP	"2" // Comparacao de Espelhos
#DEFINE ARQ_RETORNO    "3" // Arquivo Retorno

#DEFINE CAMPO    		1
#DEFINE VALOR_NOVO    	2
#DEFINE VALOR_ANTIGO    3


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCB3M

Manutencao de beneficiarios no nucleo de informacoes e obrigacoes

@author timoteo.bega
@since 26/01/2016.
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCBENE()
Local oBrowse	:= Nil

oBrowse := FWmBrowse():New()
oBrowse:SetAlias('B3K')
oBrowse:SetDescription(STR0001) //Beneficiarios 
oBrowse:AddLegend( "B3K_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
oBrowse:AddLegend( "B3K_STATUS=='2'", "GREEN",	"Valido" )
oBrowse:AddLegend( "B3K_STATUS=='3'", "RED",	"Invalido" )
oBrowse:Activate()

Return( NIL )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()

	Local cAlerta := "AVISO('A validação será executada via JOB','Dentro de instantes o Status do beneficiário será atualizado',{'OK'})" 
	Local cRotVldSib := 'PLSVALSIB(B3K->B3K_CODOPE,B3K->(RECNO()))'
	Local cRotVldSip := 'PLSSIPVAL(DTOS(dDataBase),B3K->B3K_CODOPE,"2",B3K->(RECNO()))' 
	Local cRotCmpAns := 'PLSSIBESP(B3K->(RECNO()))'
	Local aRotEnv	 := {} 
	Local aRotVld	 := {} 

	Private aRotina	:= {}

	aAdd( aRotEnv, { "Inclusão"	, 'PLSENVANS("' + SIB_INCLUIR + '")'	, 0 , 4 , 0 , NIL } ) 
	aAdd( aRotEnv, { "Cancelamento"	, 'PLSENVANS("' + SIB_CANCELA + '")'	, 0 , 4 , 0 , NIL } ) 
	aAdd( aRotEnv, { "Reativação"	, 'PLSENVANS("'+ SIB_REATIVA + '")'	, 0 , 4 , 0 , NIL } )

	aAdd( aRotVld, { "SIB"	, cAlerta + "," + cRotVldSib	, 0 , 9 , 0 , NIL } ) //Val. Beneficiarios
	aAdd( aRotVld, { "SIP"	, cAlerta + "," + cRotVldSip 	, 0 , 9 , 0 , NIL } ) //Val. Beneficiarios
	aAdd( aRotVld, { "Cad. ANS"	, cRotCmpAns , 0 , 9 , 0 , NIL } ) //Val. Beneficiarios


	aAdd( aRotina, { STR0002	, 'PesqBrw'				, 0 , 1 , 0 , .T. } ) //Pesquisar
	aAdd( aRotina, { STR0003	, 'VIEWDEF.PLSMVCBENE'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { STR0006	, 'VIEWDEF.PLSMVCBENE'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { STR0007	, 'VIEWDEF.PLSMVCBENE'	, 0 , 8 , 0 , NIL } ) //Imprimir
	aAdd( aRotina, { "Inc. Movto SIB"	, aRotEnv			, 0 , 3 , 0 , NIL } ) //Inc. Movto SIB
	aAdd( aRotina, { "Valid. Selec."	, aRotVld			, 0 , 3 , 0 , NIL } ) //Validações
	aAdd( aRotina, { STR0008	, 'PLSCARBEN'			, 0 , 3 , 0 , NIL } ) //Imp. Beneficiarios
	aAdd( aRotina, { "Visualizar Críticas"	, 'PlCenCriBen()'			, 0 , 9 , 0 , NIL } ) //Visualizar Críticas

Return aRotina
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B3K

@return oModel	objeto model criado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB3K := FWFormStruct( 1, 'B3K')
	Local oStruB3X := FWFormStruct( 1, 'B3X')

	oModel := MPFormModel():New( STR0001,,,{ |oModel| PLCenGrvBen( oModel ) } )
	oModel:AddFields( 'B3KMASTER', NIL, oStruB3K )
	oModel:AddGrid( 'B3XDETAIL', 'B3KMASTER', oStruB3X )

	// Faz relacionamento entre os componentes do model
	oModel:SetRelation( 'B3XDETAIL',  { 	{ 'B3X_FILIAL', 'xFilial( "B3K" )' },;
												{ 'B3X_BENEF' , 'B3K->(Recno())' };
						}, B3X->( IndexKey( 1 ) ) )

	oModel:GetModel( 'B3KMASTER' ):SetDescription( STR0001 ) 
	oModel:GetModel( 'B3XDETAIL' ):SetDescription( "Movimentações" ) 
	oModel:SetDescription( STR0001 )

	oModel:GetModel( 'B3XDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3XDETAIL' ):SetOptional(.T.)

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B3K

@return oView	objeto view criado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()  
	Local oModel   := FWLoadModel( 'PLSMVCBENE' )
	Local oStruB3K := FWFormStruct( 2, 'B3K' ) 
	Local oStruB3X := FWFormStruct( 2, 'B3X' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B3K' , oStruB3K, 'B3KMASTER' )
	oView:AddGrid( 'VIEW_B3X', oStruB3X, 'B3XDETAIL' )
		
	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )

	// Relaciona o identificador (ID) da View com o "box" para exibição
	oView:SetOwnerView( 'VIEW_B3K', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3X', 'INFERIOR' )

	//Insiro descrições nas views
	oView:EnableTitleView( 'VIEW_B3K', "Beneficiário" )
	oView:EnableTitleView( 'VIEW_B3X', "Movimento SIB" )

Return oView
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLCGrvBen

Funcao criada para encapsular a gravação e limpar o model depois

@author everton.mateus
@since 21/07/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLCGrvBen( oModel,lSoVld,aCrit,aDadCob,lEnvOpe  )

	PLCenGrvBen( oModel,@lSoVld,aCrit,aDadCob,@lEnvOpe  )

	oModel:DeActivate()
	oModel:Destroy()
	FreeObj(oModel)
	oModel := Nil

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLGrvBen

Funcao criada para validar e persistir os dados

@author everton.mateus
@since 21/07/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLCenGrvBen( oModel,lSoVld,aCrit,aDadCob,lEnvOpe  )
	
	Local lRet 			:= .F.
	Local lUsaSIB		:= "2" $ GetNewPar("MV_PLSTIPO","") 
	Local lUsaSIP		:= "1" $ GetNewPar("MV_PLSTIPO","") 
	Local lSIBSincrono	:= "2" $ GetNewPar("MV_PLOBRSI","1,2") 
	//So valido sincrono qndo o parâmetro manda e a gravacao tbm e sincrona.
	Local lVldSibSin 	:= "2" $ GetNewPar("MV_PLVLDSI","2") .AND. lSIBSincrono 
	Local lGrvCritic	:= GetNewPar("MV_PLGRCRI",.T.) //Indica se pode gravar o registro mesmo com críticas.
	Local lAltCancel	:= GetNewPar("MV_PLATCAN",.F.) //Indica se beneficiarios inativos enviarao retificacoes para a ANS
	Local lBenVld		:= .T.
	
	Local nOpc			:= oModel:GetOperation()
	Local nI			:= 0

	Local cCampos		:= ""
	Local cRegAns 		:= oModel:GetValue( "B3KMASTER", 'B3K_CODOPE' )
	Local cSitAns 		:= oModel:GetValue( "B3KMASTER", "B3K_SITANS" )
	Local cSitAnsAnt	:= IIf(cSitAns == 'A','I','A')
	Local cMatric 		:= oModel:GetValue( "B3KMASTER", 'B3K_MATRIC' )
	Local cNome 		:= oModel:GetValue( "B3KMASTER", 'B3K_NOMBEN' )
	Local cMotBlo 		:= oModel:GetValue( "B3KMASTER", 'B3K_MOTBLO' )
	Local cOpera 		:= oModel:GetValue( "B3KMASTER", 'B3K_OPESIB' )
	Local cHoraMov		:= Time()

	Local dDatInc 		:= oModel:GetValue( "B3KMASTER", 'B3K_DATINC' )
	Local dDatBlo 		:= oModel:GetValue( "B3KMASTER", 'B3K_DATBLO' )
	Local dDatRea 		:= oModel:GetValue( "B3KMASTER", 'B3K_DATREA' )

	Local aDadosAlt		:= {}
	
	Local cCodPro       := oModel:GetValue( "B3KMASTER", 'B3K_CODPRO')

	Default lSoVld 	:= .F.
	Default aCrit 	:= {}
	Default aDadCob := {}
	Default lEnvOpe := .T.
	
	lGrava := !lSoVld
	dDatInc := IIf(Empty(dDatInc),dDataBase,dDatInc)

	lBenNaAns := PlBenNaANS(oModel)
	cDesOpe := RetOpeSIB(cOpera,lBenNaAns)
	lRotBloq := cDesOpe $ "Cancelar,Reativar"
	lBloqueio := cDesOpe == "Cancelar"
	
	//Preencho o model com os dados que vieram da rotina
	If lEnvOpe
		If cDesOpe == "Alterar" .AND. lBenNaAns 
			
			RetDadosAlt(oModel,aDadosAlt,@cCampos)
			
		EndIf

		lBenVld := PLSIBVLOP(cEmpAnt,cFilAnt,{},DTOS(dDataBase),cRegAns,cEmpAnt,oModel,JOB_VALID,aCrit,,,,cCampos,cDesOpe)
	EndIf

	//Se nao tiver crítica ou Se permite gravar mesmo criticado ou a Validacao e assincrona (Schedulada)
	If lGrava .AND. (lBenVld .OR. lGrvCritic .OR. !lVldSibSin )

		If oModel:VldData()

			If FWFormCommit( oModel )	
				
				If nOpc != MODEL_OPERATION_DELETE
						
					//Atualizo a tabela de historico de operacoes do SIB
					If lUsaSib .AND. lEnvOpe
										
						If cDesOpe == "Incluir" .OR. (cDesOpe $ "Alterar,Transferir" .AND. !lBenNaAns )
						
							If ( cSitAns == 'A' .OR. lAltCancel)
								
								PlAtuHisOpe(B3K->(Recno()),"",dDatInc,SIB_INCLUIR,cMatric,cNome,lVldSibSin,lGrvCritic,cRegAns,,cHoraMov)
								//Se o beneficiario nao esta na ANS e veio bloqueado, eu gero um bloqueio pra ele

								If GetNewPar("MV_PLINBLS",.F.) .AND. !Empty(dDatBlo) .AND. !Empty(cMotBlo) .AND. cSitAns="I"
									
									B3X->(DbSetOrder(3)) //B3X_FILIAL+B3X_BENEF+B3X_CAMPO+B3X_OPERA+B3X_ARQUIV+DTOS(B3X_DATA)
									If  !B3X->(MsSeek(xFilial("B3X")+PADL(AllTrim(Str(B3K->(Recno()))),10)+PADR("",tamSX3("B3X_CAMPO")[1])+SIB_CANCELA)) 
										
										PlAtuHisOpe(B3K->(Recno()),"",dDatBlo,SIB_CANCELA,cMatric,cNome,lVldSibSin,lGrvCritic,cRegAns,,cHoraMov,cSitAnsAnt,cSitAns)
										
										//Atualizo o historico de cancelamentos
										PLInHisCanCO(dDatBlo,.T.,cMatric,cMotBlo,cHoraMov)
									
									EndIf

								EndIf							

							EndIf //(B3K->B3K_SITANS == 'A' .OR. lAltCancel)
						
						ElseIf cDesOpe == "Cancelar"
							
							If !lBenNaAns
								PlAtuHisOpe(B3K->(Recno()),"",dDatInc,SIB_INCLUIR,cMatric,cNome,lVldSibSin,lGrvCritic,cRegAns,,cHoraMov)
							EndIf
							
							PlAtuHisOpe(B3K->(Recno()),"",dDatBlo,SIB_CANCELA,cMatric,cNome,lVldSibSin,lGrvCritic,cRegAns,,cHoraMov,cSitAnsAnt,cSitAns)
							//Atualizo o historico de cancelamentos
							PLInHisCanCO(dDatBlo,.T.,cMatric,cMotBlo,cHoraMov)
							
						ElseIf cDesOpe == "Reativar"
							
							PlAtuHisOpe(B3K->(Recno()),"",dDatRea,SIB_REATIVA,cMatric,cNome,lVldSibSin,lGrvCritic,cRegAns,,cHoraMov)
							//Atualizo o historico de cancelamentos
							PLInHisCanCO(dDatRea,.F.,cMatric,cMotBlo,cHoraMov)
							
						ElseIf cDesOpe == "Transferir"
		
							PlAtuHisOpe(B3K->(Recno()),"",dDataBase,SIB_MUDCONT,cMatric,cNome,lVldSibSin,lGrvCritic,cRegAns,,cHoraMov)
						
						ElseIf lBenNaAns //As opeacoes abaixo so podem ser incluídas se o beneficiario ja esta na base da ANS.
							
							If cDesOpe == "Alterar" .AND. (cSitAns == 'A' .OR. lAltCancel)
								
								nLen := Len(aDadosAlt)
							
								For nI := 1 to nLen
									PlAtuHisOpe(B3K->(Recno()),aDadosAlt[nI,CAMPO],dDataBase,SIB_RETIFIC,cMatric,;
												cNome,lVldSibSin,lGrvCritic,cRegAns,,;
												cHoraMov,aDadosAlt[nI,VALOR_ANTIGO],aDadosAlt[nI,VALOR_NOVO])
								Next nI
							
							EndIf //If cDesOpe == "Alterar"
						
						EndIf //If cDesOpe == "Incluir"
					
					EndIf //If lUsaSib .AND. lEnvOpe
					
				EndIf //If nOpc != MODEL_OPERATION_DELETE

			EndIf
		
		EndIf //VldData
	
		//Condicoes para mexer nas coberturas
		//Inclusao de novo beneficiario
		//Rotina de bloqueio/desbloqueio
		//Exclusao de beneficiario
		//Mudou a data de inclusao do beneficiario
		lAtuCob := lRotBloq .OR. nOpc == MODEL_OPERATION_INSERT .OR. nOpc == MODEL_OPERATION_DELETE .OR. (!Empty(dDatInc) .And. dDatInc <> B3K->B3K_DATINC)
		if lUsaSIP .and. lAtuCob .and. Len(aDadCob) > 0
			If lRotBloq
				If lBloqueio
					cDtRef := DTOS(dDatBlo)
				Else
					cDtRef := DTOS(dDatRea)
				EndIf
			Else
				cDtRef := DTOS(dDatInc)
			EndIf
			PlsAtuCob(cRegAns,cDtRef,cMatric,lBloqueio,aDadCob,dDatInc,lRotBloq)
		EndIf
		//Condicoes para atualizar os dados sinteticos
		// Exclusao
		lAtuSint := lUsaSIP .and. nOpc == MODEL_OPERATION_DELETE
		
		If lAtuSint
			PLNioDeSin(nOpc,cRegAns,cCodPro,cMatric)
		EndIf

	EndIf //If lGrava .AND. (lBenVld .OR. lGrvCritic .OR. !lVldSibSin )

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetOpe

Retorna o texto descritivo da operação do SIB

@param cOpera		Código da Operação SIB. 1=Incluir;2=Retificar;3=Mud.Contrat;4=Cancelar;5=Reativar;6=Atualizado ANS

@return cOpe		Descrição da Operação

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function RetOpeSIB(cOpera,lBenNaAns)
Local cOpe := ""
Default cOpera := "1"

Do Case

Case cOpera == '1' .OR. (cOpera == '2' .AND. !lBenNaAns)

	cOpe := "Incluir"

Case cOpera == '2'
	
	cOpe := "Alterar"
	
Case cOpera == '3'
	
	cOpe := "Transferir"
	
Case cOpera == '4'
	
	cOpe := "Cancelar"
	
Case cOpera == '5'
	
	cOpe := "Reativar"
	
EndCase

Return cOpe

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PreencheModel

Verifico se o beneficiario ja foi incluído na base da ANS

@param cAlias		Area de trabalho corrente
@param oModel		Objeto do model de beneficiarios
@param aDados		Dados que vieram do ERP
@param aDadosAlt	Campos que serao enviados para a ANS

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function RetDadosAlt(oModel,aDadosAlt,cCampos)

	Local cNaoEnvia	:= "B3K_TRADES,B3K_TRAORI,B3K_SITANS,B3K_MATANT,B3K_STASIB,B3K_DATREA,B3K_STAESP,B3K_STATUS,B3K_DATBLO,B3K_MOTBLO,B3K_UF,B3K_CODCCO,B3K_OPESIB,B3K_SUSEP,B3K_CODPRO"
	Local cCampo	:= ""
	Local cValorAnt	:= ""
	Local cValorNovo:= ""
	Local nI 		:= 0
	Local nLen 		:= 0
	Local lVlrMudou	:= 0

	Default oModel 	:= nil
	Default aDadosAlt	:= {}
	Default cCampos	:= ""

	If oModel <> nil
		aCampos := FWFORMSTRUCT(1,"B3K"):aFields
		nLen := Len(aCampos)
		For nI := 1 to nLen
		
			cCampo := aCampos[nI,3]

			//So grava valores que foram alterados
			cValorNovo := oModel:GetValue( "B3KMASTER", cCampo)
			cValorAnt := &("B3K->"+cCampo)
			
			If ValType(cValorAnt) == 'C'
				cValorAnt := AllTrim(cValorAnt)
				cValorNovo := AllTrim(cValorNovo)
			EndIf
			
			//Para evitar atualizacoes desnecessarias, so atualizo se o valor mudou
			lVlrMudou := cValorNovo != Nil .AND. !(cValorNovo == cValorAnt)
			//Regra para saber se deve atualizar o valor no NIO
			If lVlrMudou .AND. !(cCampo $ cNaoEnvia) //Verifica se deve enviar o campo para a ANS
				aAdd(aDadosAlt, {cCampo,cValorNovo,cValorAnt} )
				cCampos += cCampo + "."
			EndIf

		Next nI
		
		//Remove o último ponto
		nLen := Len(AllTrim(cCampos))
		If nLen > 0
			cCampos := SubStr(cCampos ,1, nLen-1)
		EndIf

	EndIf //If oModel <> nil

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExibeCadastro

Funcao criada para exibir as telas de cadastros de beneficiario, produto ou despesa

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlCenCriBen()

FWExecView('Visualização',"PLSMVCBENECRIT",MODEL_OPERATION_VIEW)

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSENVANS

Força o envio de uma operação para a ANS

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSENVANS(cOpe)
Local lRet := .T.
Local cMatric := ""
Local cMotBlo := ""
Local dDtRef := dDataBase
Local dDatInc := CTOD("")

cNome 	 := B3K->B3K_NOMBEN
dDatInc := B3K->B3K_DATINC
cMatric := B3K->B3K_MATRIC
cRegANS := B3K->B3K_CODOPE

If cOpe == SIB_INCLUIR .AND. !Empty(B3K->B3K_CODCCO)

	Alert("O Beneficiário já possui CCO, não é possível enviar uma inclusão.")
	lRet := .F.

ElseIf cOpe == SIB_CANCELA

	If Empty(B3K->B3K_DATBLO) 
		Alert("O beneficiário não possui dados de bloqueio." + CHR(13)+CHR(10) +;
				"Realize o bloqueio pelo sistema de origem.")
		lRet := .F.
	Else
		DadosBloq("0",@dDtRef,@cMotBlo)
	EndIf
	
ElseIf cOpe == SIB_REATIVA
	If Empty(B3K->B3K_DATREA) 
		Alert("O beneficiário não possui dados de desbloqueio." + CHR(13)+CHR(10) +;
				"Realize o desbloqueio pelo sistema de origem.")
		lRet := .F.
	Else
		DadosBloq("1",@dDtRef,@cMotBlo)
	EndIf
		
EndIf

//Recupera valores

If lRet
	cHoraMov := Time()
		
	PlAtuHisOpe(B3K->(Recno()),"",dDtRef,cOpe,cMatric,;
						cNome,,,cRegANS,;
						,cHoraMov)
					
	If cOpe $ SIB_CANCELA + "," + SIB_REATIVA 
		
		//Atualizo o histórico de cancelamentos
		PLInHisCanCO(dDtRef,cOpe==SIB_CANCELA,cMatric,cMotBlo,cHoraMov)
		
		
	EndIf
	
	MsgInfo("Movimentação incluída.")
Else
	Alert("Esta operação não é valida para o beneficiário selecionado.")
EndIf 
	
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DadosBloq

Retorna o RetMatric do beneficiário

@return lRet .T. pendente envio de inclusão

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function DadosBloq(cTipo,dData,cMotBlo)
Local lRet := .T.

Default cTipo := "0" //0=Bloqueio;1=Desbloqueio
Default dData := CTOD("")
Default cMotBlo := ""

If (cTipo =='0' .AND. Empty(B3K->B3K_DATBLO) ) .OR.;
	(cTipo =='1' .AND. Empty(B3K->B3K_DATREA) )//Se o beneficiário estiver ativo
	//Busco no histórico os dados do último (des)bloqueio para reenviar

	cSql := " SELECT B4W_DATA ,B4W_MOTBLO "
	cSql += " FROM " + RetSqlName("B4W") + " " 
	cSql += " WHERE "
	cSql += "	B4W_FILIAL = '" + xFilial('B4W') + "' "
	cSql += "	AND B4W_MATRIC = '"+ B3K->B3K_MATRIC +"' "
	cSql += "	AND B4W_TIPO = '" + cTipo + "' "
	cSql += "	AND D_E_L_E_T_ = ' ' "
	cSql += " ORDER BY B4W_DATA DESC "
	
	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBBLO",.F.,.T.)
	
	If TRBBLO->(Eof())
		lRet := .F.
	Else
		dData := TRBBLO->DATA
		cMotBlo := TRBBLO->B4W_MOTBLO
	EndIf
	
	TRBBLO->(DbCloseArea())	
	
Else
	If cTipo == "0"
		dData := B3K->B3K_DATBLO
	Else
		dData := B3K->B3K_DATREA
	EndIf	
EndIf

Return lRet

