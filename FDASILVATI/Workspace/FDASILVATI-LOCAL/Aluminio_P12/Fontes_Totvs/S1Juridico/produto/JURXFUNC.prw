#INCLUDE "JURXFUNC.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"            

STATIC __GetMv             
Static aFormBatch:={}
Static __cFileLog
Static __aErrAuto	:= {}
Static __CtbFilVld		// Filial para validacao CTB
Static __aCache := {}
Static __aLayCNAB	:= {}
Static __aCTBConta 	:= {}
Static __aCTBCusto 	:= {}
Static __aCTBItem 	:= {}
Static __aCTBClVlr 	:= {}
Static __lUMSMM

//-------------------------------------------------------------------
/*/{Protheus.doc}
Criação da validação na consulta padrão de cliente para filtrar de acordo com o grupo

Uso Geral.
@Return nRet	         	Valor numérico de retorno
@sample
@author Fabio Crespo Arruda
@since 01/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSA1GRP()
Local oModel := FwModelActive()
Local cRet   := Space( TamSx3( 'ACY_GRPVEN')[1] )
/*
If oModel:GetId() == 'JURA096'

If !Empty( oModel:GetValue("NT0MASTER","NT0_CGRPCL") )
cRet := oModel:GetValue("NT0MASTER","NT0_CGRPCL")
EndIf

EndIf
*/
If oModel:GetId() == 'JURA096'
	If !Empty(M->NT0_CGRPCL) .And. !(M->NT0_TPFAT == '1')
		cRet := M->NT0_CGRPCL
	EndIf
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURQRYRD0
Query para mostrar a pesquisa de casos
Uso Geral.

@Return cQuery	 	Query montada

@author Fabio Crespo Arruda
@since 02/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JQRYNVE(cGrupo, cCliente, cLoja)
Local cQuery   := ""

cQuery := "SELECT DISTINCT NVE.NVE_CCLIEN, NVE.NVE_LCLIEN, NVE.NVE_NUMCAS, NVE.R_E_C_N_O_ NVERECNO"
cQuery += " FROM "+RetSqlName("NVE")+" NVE,"+RetSqlName("SA1")+" SA1 "
cQuery += " WHERE NVE.NVE_FILIAL = '" + xFilial( "NVE" ) + "'"
cQuery += " AND SA1.A1_FILIAL = '" + xFilial("SA1") + "'"
cQuery += " AND NVE.NVE_CCLIEN = SA1.A1_COD "
cQuery += " AND NVE.NVE_LCLIEN = SA1.A1_LOJA "
If cGrupo != ' '
	cQuery += " AND SA1.A1_GRPVEN = '" + cGrupo + "'"
EndIf
If cCliente != ' '
	cQuery += " AND SA1.A1_COD = '" + cCliente + "'"
EndIf
If cLoja != ' '
	cQuery += " AND SA1.A1_LOJA = '" + cLoja + "'"
EndIf
cQuery += " AND NVE.D_E_L_E_T_ = ' '"
cQuery += " AND SA1.D_E_L_E_T_ = ' '"

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JURRD0
Filtra os casos de acordo com o grupo de clientes ou o cliente preenchidos

Uso Geral.

@Return lRet	 	.T./.F. As informações são válidas ou não

@sample

@author Fabio Crespo Arruda
@since 02/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JFILNVE()
Local oModel   := FwModelActive()
Local cQuery
Local lRet     := .T.
Local aArea    := GetArea()

If oModel:GetId() ==  'JURA096'
	cQuery   := JQRYNVE(oModel:GetValue("NT0MASTER","NT0_CGRPCL"), oModel:GetValue("NUTDETAIL","NUT_CCLIEN"), oModel:GetValue("NUTDETAIL","NUT_CLOJA"))
	cQuery := ChangeQuery(cQuery, .F.)
	
	uRetorno := ''
	
	RestArea( aArea )
	
	If JurF3Qry( cQuery, 'JURNVE', 'NVERECNO', @uRetorno, { 0, 0, 400, 600 } )
		NVE->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURNVE
Verifica se a consulta padrão de caso deve ser filtrada por cliente
e loja
Uso Geral.

@param 	cMaster  	Nome do master
@Return cCliente	Nome do campo de cliente
@Return cLoja	    Nome do campo de loja
@Return cRet	 	Comando para filtro

@sample
@#JURNVE('NSZMASTER', 'NSZ_CCLIEN', 'NSZ_LCLIEN')

@author Juliana Iwayama Velho
@since 04/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURNVE(cMaster, cCliente, cLoja)
Local cRet      := "@#@#"
Local cMVJcaso1 := SuperGetMV("MV_JCASO1",, "1")
Local cDivCli   := M->&(cCliente)
Local cDivLoj   := M->&(cLoja)
Local oModel

If IsPesquisa()
	
	If !(Empty(M->NSZ_CCLIEN) .And. Empty(M->NSZ_LCLIEN)) .And. SuperGetMV("MV_JCASO1",, "1") == "1"
		cRet := "@#NVE->NVE_CCLIEN == '"+M->NSZ_CCLIEN+"' .AND. NVE->NVE_LCLIEN == '"+M->NSZ_LCLIEN+"'@#"
	EndIF
	
ElseIf IsInCallStack( 'JURA201' )
	cRet := "@#@#"
	
	
ElseIf IsInCallStack( 'JA144DIVTS' )
	
	If !( Empty(cDivCli) .And. Empty(cDivLoj) ) .And. cMVJcaso1 == "1"
		cRet   := "@#NVE->NVE_CCLIEN == '" + cDivCli + "' .AND. NVE->NVE_LCLIEN == '" + cDivLoj + "' .AND. NVE->NVE_SITUAC == '1'@#"
	Else
		cRet   := "@#NVE->NVE_SITUAC == '1'@#"
	EndIf
	
	
Else
	oModel := FWModelActive()
	If !(Empty(oModel:GetValue(cMaster,cCliente)) .And. Empty(oModel:GetValue(cMaster,cLoja))) .And. SuperGetMV("MV_JCASO1",, "1") == "1"
		cRet   := "@#NVE->NVE_CCLIEN == '"+oModel:GetValue(cMaster,cCliente)+"' .AND. NVE->NVE_SITUAC == '1' .AND. NVE->NVE_LCLIEN == '"+oModel:GetValue(cMaster,cLoja)+"'@#"
	Else
		cRet   := "@#NVE->NVE_SITUAC == '1'@#"
	EndIf
	
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURSA1
Verifica se a consulta padrão de cliente filtrando pelo grupo
Uso Geral.

@param 	cMaster  	Nome do master
@param  cGrupo		Nome do campo de cliente
@param  cCliente	Nome do campo de cliente
@param  cLoja	    Nome do campo de loja

@Return cRet	 		Comando para filtro

@sample
@#JURSA1('NUEMASTER','NUE_CGRPCL') //Não pode ter espaços

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSA1(cMaster, cGrupo)
Local cRet := "@#@#"

If IsPesquisa()
	// Verificar se no processo usará o Grupo de vendas
	//	If !(Empty(M->NSZ_CCLIEN) .And. Empty(M->NSZ_LCLIEN))
	//		cRet := "@#SA1->A1_GRPVEN  == '"+M->NSZ_CCLIEN+"' .AND. NVE->NVE_LCLIEN == '"+M->NSZ_LCLIEN+"'@#"
	//	EndIF
	
	
ElseIf IsInCallStack( 'JA144DIVTS' )
	
	If !( Empty( M->&(cGrupo) ) )
		If __CUSERID <> "000000"
			cRet := "@#SA1->A1_GRPVEN == '" + M->&(cGrupo) + "' .AND. SA1->A1_ATIVO == '1'@#"
		Endif	
	EndIf
	
	
Else
	//	oModel := FWModelActive()
	If !(Empty(FWFldGet(cGrupo)))
		If __CUSERID <> "000000"
			cRet   := "@#SA1->A1_GRPVEN == '"+FWFldGet(cGrupo)+"' .AND. SA1->A1_ATIVO == '1'@#"
		Endif
	EndIf
	
	/*
	If !(Empty(oModel:GetValue(cMaster,cGrupo)) )
	cRet   := "@#SA1->A1_GRPVEN == '"+oModel:GetValue(cMaster,cGrupo)+"'@#"
	EndIf
	*/
EndIf

//Filtro da consulta padrão JUSA1 (old)
//SA1->A1_GRPVEN==JURSA1GRP() .OR. EMPTY(JURSA1GRP())
Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JAEXECPLAN
Função para exetucar rotinas ao preencher o cliente, loja ou caso
nos lançamentos (Time-Sheet / Despesa / Tabelado)
- Preenche o Grupo, Cliente e Loja ao digitar o caso quando a numeração única
- Preenche o Grupo, ao digitar Cliente e Loja

@param 	cModel  	Nome do Model que possui os campos
@param 	cGrupo  	Nome do Campo de Gruo de cliente do model
@param 	cCliente  Nome do Campo de cliente do model
@param 	cLoja  		Nome do Campo de Loja do model
@param 	cCaso  		Nome do Campo de Caso do model

@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample JAEXECPLAN('NUEMASTER', 'NUE_C', cCliente, cLoja, cCaso)


@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAEXECPLAN(cModel, cCpGrupo, cCpCliente, cCpLoja, cCpCaso, cCampo)
Local lRet     := .T.
Local oModel   := FWModelActive()
Local cNumCaso := SuperGetMV('MV_JCASO1',,'1')
Local aArea    := GetArea()
Local aAreaNVE := NVE->(GetArea())
Local aAreaSA1 := SA1->(GetArea())
Local cClien   := ''
Local cLoja    := ''
Local cGrupo   := ''
Local cMsg     := ''

if oModel:GetOperation() == 3 .OR. oModel:GetOperation() == 4
	
	if cCampo ==cCpCaso .AND. cNumCaso == '2' .AND.  !Empty(oModel:GetValue(cModel,cCpCaso))
		cClien := Posicione('NVE',4,xFilial('NVE')+oModel:GetValue(cModel,cCpCaso) ,'NVE_CCLIEN')
		cLoja  := Posicione('NVE',4,xFilial('NVE')+oModel:GetValue(cModel,cCpCaso) ,'NVE_LCLIEN')
		cGrupo := Posicione('SA1',1,xFilial('SA1')+cClien+cLoja                    ,'A1_GRPVEN')
		
		if Empty(cClien)
			if !(oModel:LoadValue(cModel,cCpLoja,    '' ) .AND.;
				oModel:LoadValue(cModel,cCpCliente, '' ))
				cMsg := STR0001 //"Erro ao preencher o código do Grupo / Cliente / Loja"
			EndIf
			lRet := .F.
			cMSG := STR0003 //"Não há registro relacionado a este código"
		Elseif  !(oModel:LoadValue(cModel,cCpCliente,cClien ) .AND.;
			oModel:LoadValue(cModel,cCpLoja   ,cLoja  ) )
			lRet := .F.
			cMsg := STR0001 //"Erro ao preencher o código do Grupo / Cliente / Loja"
		EndIf
	ElseIf cCampo == cCpCliente .OR. cCampo == cCpLoja
		
		if !Empty(oModel:GetValue(cModel,cCpCliente)) .AND. !Empty(oModel:GetValue(cModel,cCpLoja))
			//cGrupo := Posicione('SA1',1,xFilial('SA1')+oModel:GetValue(cModel,cCpCliente)+oModel:GetValue(cModel,cCpLoja) ,'A1_GRPVEN ')
			/*if !(oModel:LoadValue(cModel,cCpGrupo,cGrupo) )
				lRet := .F.
				cMsg := STR0002 //"Erro ao preencher o código do Grupo"
			EndIf*/
		EndIf
		
	EndIf
	
EndIf
if !lRet
	JurMsgErro(cMsg)
EndIf

RestArea( aAreaNVE )
RestArea( aAreaSA1 )
RestArea( aArea )

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JAVLDCPLAN
Função para validar os referências dos campos ao preencher o
cliente, loja, caso nos lançamentos (Time-Sheeet, Despesa , Tabelado)

@param 	cCampo  	Nome do campo que será validado
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAVLDCPLAN(cModel, cCpCliente, cCpLoja, cCpCaso, cCampo, cCpoLanc)
Local lRet     := .T.
Local oModel   := FWModelActive()
Local aArea     := GetArea()
Local aAreaNVE := NVE->(GetArea())
Local aAreaSA1 := SA1->(GetArea())
Local cClien   := oModel:GetValue(cModel,cCpCliente)
Local cLoja    := oModel:GetValue(cModel,cCpLoja)
Local cCaso    := oModel:GetValue(cModel,cCpCaso)

if (oModel:GetOperation() == 3 .OR. oModel:GetOperation() == 4)
	
	if cCampo ==cCpCaso .AND. ;
		!Empty(cClien) .AND. ;
		!Empty(cLoja)
		//Existe CPO
		lRet := ExistCpo('NVE',cClien+cLoja+cCaso,2)
		//Condições para o lançamento
		if lRet
			lRet := Posicione ("NVE",2,xFilial("NVE")+cClien+cLoja+cCaso,cCpoLanc) == '1'
			if lRet
				lRet := Posicione ("NVE",2,xFilial("NVE")+cClien+cLoja+cCaso,'NVE_SITUAC') == '1'
				if !lRet
					lRet := JRetDtEnc(Posicione ("NVE",2,xFilial("NVE")+cClien+cLoja+cCaso,"NVE_DTENCE") , SuperGetMV('MV_JLANC1',,0)) >= Date()
					if !lRet
						lRet := Posicione ("NUR",1,xFilial("NUR")+JurUsuario(__CUSERID),"NUR_CASOEN") == '1'
					EndIf
				EndIf
			EndIf
		EndIf
	ElseIf (cCampo == cCpCliente .OR. cCampo == cCpLoja) .AND. ;
		!Empty(cClien) .AND. ;
		!Empty(cLoja)
		
		lRet := ExistCpo('SA1',cClien+cLoja,1)
	EndIf
EndIf
RestArea( aAreaNVE )
RestArea( aAreaSA1 )
RestArea( aArea )

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JANVELANC
Rotina para consulta padrão de caso , considerando o parâmetro dias de
encerramento do caso e as permissões do participante logado.
Uso Geral.

@param 	cMaster  	Nome do master
@param 	cMaster  	Nome do master
@param  cGrupo		Nome do campo de cliente
@param  cCliente	Nome do campo de cliente
@param  cLoja	    Nome do campo de loja
@param  cCpoLanc	Nome do campo do caso que permite / bloqueia o lançamento
NVE_LANTS / NVE_LANDSP / NVE_LANTAB

@Return cRet	 		Comando para filtro

@sample
@#JANVELANC("NUEMASTER","NUE_CGRPCL","NUE_CCLIEN","NUE_CLOJA","NVE_LANTS") //Não pode ter espaços

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JANVELANC(cMaster, cGrupo, cCliente, cLoja, cCpoLanc)
Local cRet      := "@#@#"
Local cQuery    := ""
Local cCasoEnc  := Posicione("NUR",1,xFilial("NUR")+JurUsuario(__CUSERID),"NUR_CASOEN")
Local cResQRY   := GetNextAlias()
Local aArea     := GetArea()
Local nQtd      := 0
Local cData			:= DtoC(Date())
Default cCasoEnc := "2"
Default cMaster  := "NUEMASTER"
Default cCliente := "NUE_CCLIEN"
Default cLoja    := "NUE_CLOJA"
	

oModel := FWModelActive()

//Filtra casos que permitem lançamento
cRet   := "@#NVE->"+cCpoLanc+" == '1'"   //NVE_LANTS / NVE_LANDSP / NVE_LANTAB


//Filtra se o cliente estiver preenchido
If !(Empty(oModel:GetValue(cMaster,cCliente)) )
	cRet   += " .AND. NVE->NVE_CCLIEN == '" + oModel:GetValue(cMaster,cCliente) + "'"
EndIf

//Filtra se a loja estiver preenchida
If !(Empty(oModel:GetValue(cMaster,cLoja)) )
	cRet   += " .AND. NVE->NVE_LCLIEN == '" + oModel:GetValue(cMaster,cLoja) + "'"
EndIf

//Filtra a situação do caso for em andamento ou estiver na permissão
If cCasoEnc == '2'
	cRet   += " .AND. ( NVE->NVE_SITUAC == '1')"                              
EndIf
cRet   += "@#" 		

	RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JQRYNRCNR5
Monta a query de atividades conforme o idioma do caso

@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JQRYNRCNR5(cClien, cLoja, cCaso,cAtiv)
Local cQuery   := ""
//Local cIdioma  := Posicione('NVE',1,xFilial('NVE')+cClien+cLoja+cCaso,'NVE_CIDIO')
Default cAtiv  := ""

cQuery := "	SELECT NRC.NRC_COD, NRC_DESC,NRC.R_E_C_N_O_ NRCRECNO " + CRLF
cQuery += "   FROM "+RetSqlName("NRC")+" NRC " + CRLF
cQuery += " WHERE NRC.D_E_L_E_T_ = '' " + CRLF
cQuery += "   AND NRC.NRC_FILIAL = '" + xFilial( "NRC" ) + "'" + CRLF
cQuery += "   AND NRC.NRC_ATIVO = '1' " + CRLF
if cAtiv <> ""
	cQuery += "   AND NRC.NRC_COD = '"+cAtiv+"' "
EndIf


Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JURNRC
Verifica se o valor do campo de atividade é válido quando o mesmo o
digita no campo

@param 	cMaster  	Fields ou Grid a ser verificado
@Return cCampo	    Campo de participante a ser verificado
@Return lRet	 	.T./.F. As informações são válidas ou não

@sample
ExistCpo('RD0',M->NTE_CPART,1).AND.JURRD0('NTEDETAIL','NTE_CPART')

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURNRC(cMaster, cCpClien, cCpLoja, cCpCaso, cCpAtiv)
Local lRet     := .F.
Local aArea    := GetArea()
Local cAlias   := GetNextAlias()
Local oModel 	 := FWModelActive()
Local cClien   := oModel:GetValue(cMaster, cCpClien)
Local cLoja    := oModel:GetValue(cMaster, cCpLoja)
Local cCaso    := oModel:GetValue(cMaster, cCpCaso)
Local cQuery   := JQRYNRCNR5(cClien, cLoja, cCaso)

cQuery := JQRYNRCNR5(cClien, cLoja, cCaso)
cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->NRC_COD == oModel:GetValue(cMaster,cCpAtiv)
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
EndDo

If !lRet
	JurMsgErro(STR0003)//Não há registro relacionado com este código
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURF3NRC
Monta a consulta padrão participantes ativos
Uso Geral.
@param 	cMaster 	Nome da estrutura do modelo de dados
cCpClien 	Nome do campo de cliente do cadastro utilizado
cCpLoja 	Nome do campo de loja
cCpCaso 	Nome do campo de caso

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample
Consulta padrão específica RD0ATV

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURF3NRC(cMaster, cCpClien, cCpLoja, cCpCaso)
Local lRet     := .F.
Local aArea    := GetArea()
Local cQuery   := ""
Local oModel   := FWModelActive()
Local cClien   := oModel:GetValue(cMaster, cCpClien)
Local cLoja    := oModel:GetValue(cMaster, cCpLoja)
Local cCaso    := oModel:GetValue(cMaster, cCpCaso)
Local aPesq	   := { "NRC_COD","NRC_DESC"}

cQuery := JQRYNRCNR5(cClien, cLoja, cCaso)
cQuery := ChangeQuery(cQuery, .F.)

uRetorno := ''

RestArea( aArea )

If JurF3Qry( cQuery, 'JURNRC', 'NRCRECNO', @uRetorno, { 0, 0, 400, 600 } , aPesq )
	DBSELECTAREA("NRC")        //TESTE ERRO NO POSICIONAMENTO ABAIXO
	NRC->( dbGoto( uRetorno ) )
	lRet := .T.
EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JURATIV
Retorna a descrição da atividade no idioma do caso
Uso Geral.
@param 	cClien 	Cliente do cadastro utilizado
cLoja 	Código da loja
cCaso 	Código do caso
cAtivi 	Código da Atividade

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURATIV(cClien, cLoja, cCaso, cAtiv)
Local cRet     := ""
Local cAlias   := GetNextAlias()
Local aArea    := GetArea()
Local cQuery   := ""
cQuery         := JQRYNRCNR5(cClien, cLoja, cCaso, cAtiv)
cQuery         := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
if !Empty( (cAlias)->NR5_DESC )
	cRet := (cAlias)->NR5_DESC
EndIf
(cAlias)->( dbcloseArea() )
RestArea( aArea )

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JAUSAEBILL
Retorna o código do documento, senão, retorna vazio
Uso Geral.
@param 	cClien	Código do cliente
cLoja		Código da loja

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAUSAEBILL(cClien,cLoja)
Local lRet := ""

lRet 	 := POSICIONE("NUH",1,xFilial("NUH")+cClien+cLoja,"NUH_UTEBIL") =='1'

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JAEMPEBILL
Retorna o código do documento, senão, retorna vazio
Uso Geral.
@param 	cClien	Código do cliente
cLoja		Código da loja

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAEMPEBILL(cClien,cLoja)
Local cEmp   := ""
Local cRet := ""

cEmp 	 := POSICIONE("NUH",1,xFilial("NUH")+cClien+cLoja,"NUH_CEMP")

If Empty(cEmp)
	cEmp := FwFldGet("NUH_CEMP")
EndIf         

cRet 	 := POSICIONE("NRX",1,xFilial("NRX")+cEmp,"NRX_CDOC")

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JAEBILLCPO
Valida se a fase ou tarefa existem para o documento padrão do cliente
Uso Geral.
@param 	cCpClien		Nome do Campo de Cliente
cCpLoja			Nome do Campo de Loja
cCpFase			Nome do Campo de Fase eBilling
cCpTarefa		Nome do Campo de Tarefa eBilling

@Return cRet	 	Re

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
function JAEBILLCPO(cClien, cLoja, cFase, cCodTarefa,lMsg)
Local lret   	:= .T.
Local aArea     := GetArea()
Local aAreaNRZ  := NRZ->( GetArea() )
Local aAreaNRY  := NRY->( GetArea() )
Local cDocto 	:= ""
Local cMsg   	:= ""      
Local cCodFaseT := ""
Local cCodFaseF := ""      

Default lMsg := .T.

if !Empty(cClien) .AND. !Empty(cLoja)
	
	cDocto := JAEMPEBILL(cClien,cLoja)
	
	if !Empty(cDocto)
		
		If !Empty(cFase)
			
			NRY->( dbSetOrder( 1 ) )
			If NRY->( dbSeek( xFilial('NRY') + cDocto ) )
				
				While !NRY->( EOF() ) .AND. NRY->NRY_CDOC == cDocto
					If AllTrim(NRY->NRY_CFASE) == AllTrim(cFase)
						lRet := .T.
						Exit
					Else
						lRet := .F.
					EndIf
					NRY->( dbSkip() )
				End
			Else
				lRet:= .F.
			EndIf
		EndIf
		
		If lRet .And. !Empty(cCodTarefa)
			
			NRZ->( dbSetOrder( 2 ) )
			If NRZ->( dbSeek( xFilial('NRZ') + cDocto ) )
				cCodFaseF := JAEBILLFAS(cClien, cLoja, cFase) 
				While !NRZ->( EOF() ) .AND. NRZ->NRZ_CDOC == cDocto
					If AllTrim(NRZ->NRZ_CTAREF) == AllTrim(cCodTarefa)
						cCodFaseT := Posicione("NRY",4,xFilial("NRY")+cDocto+NRZ->NRZ_CFASE, "NRY_COD" )
						lRet := cCodFaseT == cCodFaseF
						If lRet
							Exit
						EndIf
					Else
						lRet := .F.
					EndIf
					NRZ->( dbSkip() )
				End
			Else
				lRet:= .F.
			EndIf
		EndIf
		
		if !lRet
			cMsg := STR0003 //Não há registro relacionado com este código
		EndIf
	Else
		lRet := .F.
		cMsg := STR0004 //"A Empresa de Ebilling não foi definida no cadastro do cliente
	EndIf
	
Else
	lRet := .F.
	cMsg := STR0005 //"Dados do cliente não preenchidos"
EndIf

if !lRet .And. lMsg
	JurMsgErro(cMsg)
EndIf

RestArea(aArea)
RestArea(aAreaNRZ)
RestArea(aAreaNRY)

return lret       

//-------------------------------------------------------------------
/*/{Protheus.doc} JAEBILLFAS
Verifica a fase e-billing
Uso Geral.

@param 	cClien	Código de Cliente
@param  cLoja	Código da loja
@param  cFase	Código da fase

@Return cRet	Código sequencial da fase

@author Juliana Iwayama Velho
@since 27/05/1
@version 1.0
/*/
//-------------------------------------------------------------------
function JAEBILLFAS(cClien, cLoja, cFase)
Local cRet   	:= ''  
Local aArea     := GetArea()
Local aAreaNRY  := NRY->( GetArea() )
Local cDocto 	:= ""

if !Empty(cClien) .AND. !Empty(cLoja)
	
	cDocto := JAEMPEBILL(cClien,cLoja)
	
	if !Empty(cDocto)
		
		If !Empty(cFase)
			
			NRY->( dbSetOrder( 1 ) )
			If NRY->( dbSeek( xFilial('NRY') + cDocto ) )
				
				While !NRY->( EOF() ) .AND. NRY->NRY_CDOC == cDocto
					If AllTrim(NRY->NRY_CFASE) == AllTrim(cFase)
						cRet := NRY->NRY_COD
						Exit
					EndIf
					NRY->( dbSkip() )
				End
			EndIf
		EndIf						
	EndIf	
EndIf

RestArea(aArea)
RestArea(aAreaNRY)

return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JASelOpcao
Cria a tela para definir qual a ação a realizar nos time-sheets
@param 	cCampo	"NUE_DATIVI" ou "NUE_DCASO"
@Return lRet	 	.T./.F. As informações são válidas ou não

@author David G. Fernandes
@since 22/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JASelOpcao(cCampo, aCoord)
Local cRet  := ''
Local aInfo	:= nil
Local aArea := GetArea()
Local dRet  := ctod('')
Local cTipoAlt := CriaVar(cCampo)
Local oDlg, oBtnOk, oBtnCan
Local oCmbValor
Local oGetValor
Local oPnlTop, oPnlBtn, oPnlBtnR, oPnlBtnL
Local cTitCampo := ''
Local aItems    := {}

aInfo := AVSX3(cCampo)
if !Empty(aInfo[5])
	cTitCampo  := aInfo[5]
EndIf
if !Empty(aInfo[12])
	aItems  := StrToArray( aInfo[12], ';' )
EndIf

ParamType 1 Var aCoord  As Array Optional Default { 0, 0, 100, 240 }

Define MsDialog oDlg FROM aCoord[1], aCoord[2] To aCoord[3], aCoord[4] Title STR0006 Pixel Of oMainWnd

oPnlTop       := tPanel():New(0,0,'',oDlg,,,,,,0,25)
oPnlBtn       := tPanel():New(0,0,'',oDlg,,,,,,0,20)
oPnlTop:Align := CONTROL_ALIGN_TOP
oPnlBtn:Align := CONTROL_ALIGN_BOTTOM

oPnlBtnR      := tPanel():New(0,0,'',oPnlBtn,,,,,,35,0)
oPnlBtnL      := tPanel():New(0,0,'',oPnlBtn,,,,,,35,0)
oPnlBtnR:Align:= CONTROL_ALIGN_RIGHT
oPnlBtnL:Align:= CONTROL_ALIGN_RIGHT

oSayTipoAlt := tSay():New(01,03,{||cTitCampo},oPnlTop,,,,,,.T.,,,50,10)
oSayTipoAlt:lWordWrap   := .T.
oSayTipoAlt:lTransparent:= .T.

if !Empty(aInfo[12])
	oCmbValor := TComboBox():New(10,03,{|u|IIf(PCount()>0,cTipoAlt:=u,cTipoAlt)},;
	aItems,60,20,oPnlTop,,{||/*Ação*/},,,,.T.,,,,,,,,,'cTipoAlt')
Else
	if !Empty(aInfo[8])
		oGetValor := TGet():New(10,03,{|u|IIf(PCount()>0,cTipoAlt:=u,cTipoAlt)},oPnlTop,100,010,;
		/*"@!"*/,,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,aInfo[8]/*F3*/,'cTipoAlt',,,,.T. )
	else
		oGetValor := TGet():New(10,03,{|u|IIf(PCount()>0,cTipoAlt:=u,cTipoAlt)},oPnlTop,100,010,;
		/*"@!"*/,,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,'cTipoAlt',,,, )
	EndIf
EndIf

//	oCmbTipoAlt := TJurPnlCampo():New(01,03,50,22,oPnlTop,cTitCampo,cCampo,{||  },{||  },,,)
//Action ( IIf( ApMsgYesNo(STR0033) ,( dRet := ctod(''), oDlg:End() ), .F.) )
//	@ 03,03 Button oBtnOk  Prompt STR0007 Size 30,10 Pixel Of oPnlBtnL Action ( cRet := cTipoAlt , oDlg:End() )
//	@ 03,03 Button oBtnOk  Prompt STR0007 Size 30,10 Pixel Of oPnlBtnL Action (  IIf(Empty(cTipoAlt),jurmsgerro(cTipoAlt,STR0009), (cRet := cTipoAlt , oDlg:End()) ) )
@ 03,03 Button oBtnOk  Prompt STR0007 Size 30,10 Pixel Of oPnlBtnL Action (  iif(Empty(cTipoAlt),(jurmsgerro(STR0010,STR0009),cRet := ''), (cRet := cTipoAlt , oDlg:End()) ) )
@ 03,03 Button oBtnCan Prompt STR0008 Size 30,10 Pixel Of oPnlBtnR Action ( cRet :=          ''       , oDlg:End()  )

Activate MsDialog oDlg Centered

RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144QNT0
Monta a query para relacionar os contratos envolvidos do caso ao efetuar lançamentos

@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAQRYNT0(cClien, cLoja, cCaso)
Local cQuery   := ""

cQuery := "		SELECT NT0.NT0_FILIAL, NT0.NT0_COD, NT0.NT0_NOME,                                                                                "  + CRLF
cQuery += "		       NT0.NT0_CCLIEN, NT0.NT0_CLOJA,                                                                                            "  + CRLF
cQuery += "	       NT0.R_E_C_N_O_ NT0RECNO                                                                                                     "  + CRLF
cQuery += "	  FROM "+RetSqlName("NT0")+" NT0                                                                                                   "  + CRLF
cQuery += "	 WHERE NT0.D_E_L_E_T_ = ''                                                                                                         "  + CRLF
cQuery += "	   AND NT0.NT0_FILIAL = '" + xFilial( "NT0" ) + "'                                                                                 "  + CRLF
cQuery += "	   AND NT0.NT0_COD IN ( SELECT NW3_CCONTR                                                                                          "  + CRLF
cQuery += "	                          FROM "+RetSqlName("NW3")+" NW3                                                                           "  + CRLF
cQuery += "	                         WHERE NW3.D_E_L_E_T_ = ''                                                                                 "  + CRLF
cQuery += "	                           AND NW3.NW3_FILIAL = '" + xFilial( "NW3" ) + "'                                                         "  + CRLF
cQuery += "	                           AND NW3.NW3_CJCONT IN (SELECT NW3_CJCONT                                                                "  + CRLF
cQuery += "	                                                    FROM "+RetSqlName("NW3")+" NW3_2                                               "  + CRLF
cQuery += "	                                                   WHERE NW3_2.NW3_CCONTR IN ( SELECT NUT.NUT_CCONTR                               "  + CRLF
cQuery += "	                                                                                 FROM "+RetSqlName("NUT")+" NUT                    "  + CRLF
cQuery += "	                                                                                WHERE NUT.D_E_L_E_T_ = ''                          "  + CRLF
cQuery += "	                                                                                  AND NUT.NUT_FILIAL = '" + xFilial( "NUT" ) + "'  "  + CRLF
cQuery += "	                                                                                  AND NUT.NUT_CCLIEN = '" + cClien + "'            "  + CRLF
cQuery += "	                                                                                  AND NUT.NUT_CLOJA  = '" + cLoja  + "'            "  + CRLF
cQuery += "	                                                                                  AND NUT.NUT_CCASO  = '" + cCaso  + "')           "  + CRLF
cQuery += "	                                                  )                                                                                "  + CRLF
cQuery += "	                        )                                                                                                          "  + CRLF

Return cQuery
//-------------------------------------------------------------------
/*/{Protheus.doc} JA144QNT0
Monta a consulta padrão de contratos envolvidos para o lançamento
@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAF3NT0(cClien, cLoja, cCaso)
Local lRet     := .F.
Local aArea    := GetArea()
Local cQuery   := ''

cQuery := JAQRYNT0( cClien, cLoja, cCaso )

cQuery := ChangeQuery(cQuery, .F.)

uRetorno := ''

RestArea( aArea )

If JurF3Qry( cQuery, 'JURNT0', 'NT0RECNO', @uRetorno, { 0, 0, 400, 600 } )
	NT0->( dbGoto( uRetorno ) )
	lRet := .T.
EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA144QNT0
Valida o contrato envolvido ao vincluar o contrato ao lançamento (digitando o código)
@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAVLDNT0(cMaster, cCpClien, cCpLoja, cCpCaso, cCpContr)
Local lRet     := .F.
Local aArea    := GetArea()
Local cQuery   := ''
Local cAlias   := GetNextAlias()
Local oModel   := FWModelActive()
Local cClien   := oModel:GetValue(cMaster, cCpClien)
Local cLoja    := oModel:GetValue(cMaster, cCpLoja)
Local cCaso    := oModel:GetValue(cMaster, cCpCaso)

cQuery := JA144QNT0(cClien, cLoja, cCaso )

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->NT0_COD == oModel:GetValue(cMaster,cCpContr)
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
EndDo

If !lRet
	JurMsgErro(STR0003) //Verificar????
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JAWOInclui
Cria o registro de WO para utilizar no WO caso e vincular aos lançamentos
Após utilizar a rotina é preciso chamar o ConfirmSX8
@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAWOInclui(cOBS)
Local cWoCodig := '0'

cWoCodig := GetSxEnum('NUF', 'NUF_COD')

RecLock( 'NUF', .T. )
NUF->NUF_FILIAL := xFilial('NUF')
NUF->NUF_COD    := cWoCodig
NUF->NUF_SITUAC :=  '1'
NUF->NUF_DTEMI  :=  Date()
NUF->NUF_USREMI :=  __cUserId
NUF->NUF_OBSEMI :=  cOBS
MsUnlock()

Return cWoCodig
//-------------------------------------------------------------------
/*/{Protheus.doc} JAWOCasInc
Inclui um registro no WO caso com os dados informados
Após utilizar a rotina é preciso chamar o ConfirmSX8
@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAWOCasInc(cWoCodig, cClien, cLoja, cCaso, cMoeda, nValorCaso)
Local cWoCasCod  := GetSxEnum('NUG', 'NUG_COD')

RecLock( 'NUG', .T. )
NUG->NUG_FILIAL  := xFilial('NUG')
NUG->NUG_COD     := cWoCasCod
NUG->NUG_CWO     := cWoCodig
NUG->NUG_CCLIEN  := cClien
NUG->NUG_CLOJA   := cLoja
NUG->NUG_CCASO   := cCaso
NUG->NUG_CMOEDA  := cMoeda
NUG->NUG_VALOR   := nValorCaso
MsUnlock()

Return Nil
//-------------------------------------------------------------------
//-------------------------------------------------------------------
/*/{Protheus.doc} JAWOLancto
Envia os Lanctos Tabelados Filtradas para WO
@param 	cTipo				  Tipo do WO - 1 - Time-Sheet, 2 - Despesas, 3 - Tabelado
cOBS					Observação para o WO dos lançamentos
cFiltro       Filtro para envio dos lançamentos
cDefFiltro		Diltro Default da tela que chama a rotina, caso haja
@Return ncountNV4	 		Retorna a quantidade de lançamentos

@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAWOLancto(nTipo, /*aCampos,*/ cOBS, cFiltro, cDefFiltro)
Local aCampos    := {}
Local cCaso      := ''
Local cClien     := ''
Local cLoja      := ''
Local cWoCodig   := ''
Local nValorCaso := ''
Local nCountWO   := 0

Local aArea
Local aAreaWO
Local cAliasVinc
Local cCpCaso
Local cCpClien
Local cCpCodigo
Local cCpLoja
Local cCpMoeda
Local cCpSituac
Local cCpValor
Local cCpVinculo

AAdd(aCampos, {"NUE_CCLIEN","NUE_CLOJA","NUE_CCASO","NUE_CMOEDA","NUE_VALOR" ,"NUE_SITUAC","NUE_COD", ""   , ""          , ""       } )
AAdd(aCampos, {"NVY_CCLIEN","NVY_CLOJA","NVY_CCASO","NVY_CMOEDA","NVY_VALOR" ,"NVY_SITUAC","NVY_COD", ""   , ""          , ""       } )
AAdd(aCampos, {"NV4_CCLIEN","NV4_CLOJA","NV4_CCASO","NV4_CMOEH" ,"NV4_VLHFAT","NV4_SITUAC","NV4_COD", "NUE", "NUE_CLTAB" ,"NUE_COD" } )

Default cDefFiltro := ''

cAlias    := SubStr(aCampos[nTipo][1],1,3)
aArea     :=  GetArea()
aAreaWO   :=  (cAlias)->( GetArea() )

cCpClien   := aCampos[nTipo][01] //- Cliente
cCpLoja    := aCampos[nTipo][02] //- Loja
cCpCaso    := aCampos[nTipo][03] //- Caso
cCpMoeda   := aCampos[nTipo][04] //- Moeda
cCpValor   := aCampos[nTipo][05] //- Valor
cCpSituac  := aCampos[nTipo][06] //- Situação
cCpCodigo  := aCampos[nTipo][07] //- Cód do Lançamento
cAliasVinc := aCampos[nTipo][08] //- Alias
cCpVinculo := aCampos[nTipo][09] //- Cód do Lançamento
cCpVincCod := aCampos[nTipo][10] //- Cód do Lançamento

cFiltro   := cFiltro + " .AND. " + cAlias + "_FILIAL = '" + xFilial( cAlias ) + "'"

cAux := &( '{|| ' + cFiltro + ' }')
(cAlias)->( dbSetFilter( cAux, cFiltro ) )
(cAlias)->( dbSetOrder(2) )// ordena pelo cliente / loja /caso - tem que criar um WO por cliente
(cAlias)->( dbgotop() )

cClien := (cAlias)->&(cCpClien)
cLoja  := (cAlias)->&(cCpLoja)
cCaso  := (cAlias)->&(cCpCaso)
cMoeda := (cAlias)->&(cCpMoeda)

BEGIN TRANSACTION

If !((cAlias)->( EOF() ))
	//Adiciona na NUF
	//Cria o número do WO
	nValorCaso := 0
	cWoCodig   := JAWOInclui(cOBS)
EndIf

While !((cAlias)->( EOF() ))
	
	//Se mudar o cliente, adiciona novo WO na NUF
	If (cAlias)->&(cCpClien) != cClien .OR. (cAlias)->&(cCpLoja) != cLoja
		JAWOCasInc(cWoCodig, cClien, cLoja, cCaso, cMoeda, nValorCaso)
		
		cWoCodig   := JAWOInclui(cOBS)
		nValorCaso := 0
		cClien     := (cAlias)->&(cCpClien)
		cLoja      := (cAlias)->&(cCpLoja)
		cCaso      := (cAlias)->&(cCpCaso)
	EndIf
	
	If (cAlias)->&(cCpClien) != cClien .OR. (cAlias)->&(cCpLoja) != cLoja .OR. (cAlias)->&(cCpCaso) != cCaso
		//Se mudar o caso, grava o total do caso e zera o valor do WO para o caso
		JAWOCasInc(cWoCodig, cClien, cLoja, cCaso, cMoeda, nValorCaso)
		
		nValorCaso := 0
		cClien     := (cAlias)->&(cCpClien)
		cLoja      := (cAlias)->&(cCpLoja)
		cCaso      := (cAlias)->&(cCpCaso)
	EndIf
	
	//Incluir na tabela de utilização do Lançamento:
	JAUsaLanc(cAlias, (cAlias)->&(cCpCodigo), '3', cWoCodig, __cUserId)
	
	//Inclui os lançamentos vinculados para WO. Por ex Tabelado vinculado em TS
	If !Empty(cAliasVinc) .AND. !Empty(cCpVinculo)
		cFiltro := ""
		cFiltro	+= cAliasVinc + "_CCLIEN == '" + (cAlias)->&(cCpClien) + "' .AND. "
		cFiltro	+= cAliasVinc + "_CLOJA   == '" + (cAlias)->&(cCpLoja)  + "' .AND. "
		cFiltro	+= cAliasVinc + "_CCASO   == '" + (cAlias)->&(cCpCaso)  + "' .AND. "
		cFiltro	+= cCpVinculo + " == '" + (cAlias)->&(cCpCodigo) + "'"
		
		cAux := &( '{|| ' + cFiltro + ' }')
		
		(cAliasVinc)->( dbSetFilter( cAux, cFiltro ) )
		(cAliasVinc)->( dbSetOrder(1) )// ordena pelo Código do Lancto
		(cAliasVinc)->( dbgotop() )
		
		While !((cAliasVinc)->( EOF() ))
			JAUsaLanc(cAliasVinc, (cAliasVinc)->&(cCpVincCod), '3', cWoCodig, __cUserId)
			
			RecLock( cAliasVinc, .F. )
			(cAliasVinc)->&(cAliasVinc+"_SITUAC") := "2" //WO
			(cAliasVinc)->&(cAliasVinc+"_CPREFT") := ""  //Cod da Pre fatura
			MsUnlock()
			
			(cAliasVinc)->( dbskip() )
		EndDo
		(cAliasVinc)->( dbClearFilter() )
	EndIF
	
	//Ajusta a situação do Lançamento
	RecLock( cAlias, .F. )
	(cAlias)->&(cAlias+"_SITUAC") := '2' //WO
	(cAlias)->&(cAlias+"_CPREFT") := ""  //Cod da Pre fatura
	nValorCaso += (cAlias)->&(cCpValor)
	MsUnlock()
	
	nCountWO++
	
	(cAlias)->( dbSkip() )
EndDo

JAWOCasInc(cWoCodig, cClien, cLoja, cCaso, cMoeda, nValorCaso)

If Empty(cDefFiltro)
	(cAlias)->( dbClearFilter() )
Else
	cAux := &( "{|| "+cDefFiltro+" }") //Filtro padrão - somente lançamentos ativos...
	(cAlias)->( dbSetFilter( cAux, cDefFiltro ) )
EndIf

While GetSX8Len() > 0
	ConfirmSX8()
EndDo

END TRANSACTION

RestArea( aAreaWO )
RestArea( aArea )

Return nCountWO

//-------------------------------------------------------------------
/*/{Protheus.doc} JAWOFATURA
Envia os Lanctos da Fatura para WO
@Return lRet	 		Indica se a opração foi bem sucedida ou não

@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAWOFATURA(cFiltro, cDefFiltro, cOBS)
Local nRet       := 0
Local cWOCodig
Local cQuery     := ""
Local cQryRes    := GetNextAlias()
Local nLanctos   := 0
Local aArea      := GetArea()
Local aAreaNXA   := NXA->( GetArea() )
Local lValida    := .T.
Local lPaga      := .T.
Local cMSG       := ""
Local lTitBaixa	 := .T.
Local cNumFatura := ""
Local cCodEscr   := ""

Default cDefFiltro := ''

cFiltro   := cFiltro + " .AND. (NXA_FILIAL = '" + xFilial( "NXA" ) + "')"

NXA->( dbSetFilter( &( '{|| ' + cFiltro + ' }'), cFiltro ) )
NXA->( dbSetOrder(1) )
NXA->( dbGoTop() )

While !(NXA->( EOF() ))
	
	cNumFatura := NXA->NXA_COD
	cCodEscr   := NXA->NXA_CESCR
	
	SE1->( DbSetOrder(24) )
	If SE1->( DbSeek( xFilial("SE1") + xFilial( 'NXA' ) + '-' + cCodEscr + '-' + cNumFatura + '-' + cFilAnt  ) )
		If SE1->E1_VALOR != SE1->E1_SALDO
			lTitBaixa := .F.
		Endif
	Endif
	
	lValida  := NXA->(dbSeek(xFilial('NXA') + cCodEscr + cNumFatura ) )
	lPaga    := JAFATPAGA(cNumFatura, cCodEscr)
	
	if lValida .AND. !lPaga .AND. (NXA->NXA_SITUAC=='1')  .And. lTitBaixa
		
		BEGIN TRANSACTION
		//Cancela o compromisso a Receber Pendente
		//
		
		//Cancela a Fatura
		RecLock("NXA",.F.)
		NXA->NXA_SITUAC := '2'
		NXA->NXA_WO     := '1'
		MsUnlock()
		
		//Cria o Num de WO para a Fatura
		cWoCodig := JAWOInclui(cOBS)
		
		//////////Time Sheets
		cQuery := " SELECT R_E_C_N_O_ NW0RECNO, NW0_CTS"
		cQuery += "   FROM " + RetSqlName( 'NW0' )
		cQuery += "  WHERE D_E_L_E_T_ = ' ' "
		cQuery +=	"    AND NW0_FILIAL = '" + xFilial("NW0") + "' "
		cQuery +=	"    AND NW0_CFATUR = '" + cNumFatura + "'"
		cQuery +=	"    AND NW0_CESCR  = '" + cCodEscr + "'"
		cQuery +=	"    AND NW0_CANC   = '2'"
		
		cQuery := ChangeQuery(cQuery)
		cQryRes := GetNextAlias()
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
		
		(cQryRes)->( DbGotop() )
		While !(cQryRes)->( EOF() )
			//Cancela o lancto Faturado
			NW0->( dbGoTo( (cQryRes)->NW0RECNO ) )
			RecLock("NW0",.F.)
			NW0->NW0_CANC := '1'
			MsUnlock()
			
			//Adiciona o lancto no WO
			RecLock("NW0",.T.)
			NW0->NW0_FILIAL := xFilial("NW0")
			NW0->NW0_CTS    := (cQryRes)->NW0_CTS
			NW0->NW0_CFATUR := cNumFatura
			NW0->NW0_CESCR  := cCodEscr
			NW0->NW0_SITUAC := '3'   //WO
			NW0->NW0_CANC   := '2'
			NW0->NW0_CWO    := cWOCodig
			NW0->NW0_CODUSR := __CUSERID
			MsUnlock()
			nLanctos++
			(cQryRes)->( DbSkip() )
		EndDo
		dbCloseArea()
		
		//////////Despesas
		cQuery := " SELECT R_E_C_N_O_ NVZRECNO, NVZ_CDESP"
		cQuery += "   FROM " + RetSqlName( 'NVZ' )
		cQuery += "  WHERE D_E_L_E_T_ = ' ' "
		cQuery +=	"    AND NVZ_FILIAL = '" + xFilial("NVZ") + "' "
		cQuery +=	"    AND NVZ_CFATUR = '" + cNumFatura + "'"
		cQuery +=	"    AND NVZ_CESCR  = '" + cCodEscr + "'"
		cQuery +=	"    AND NVZ_CANC   = '2'"
		
		cQuery := ChangeQuery(cQuery)
		cQryRes := GetNextAlias()
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
		
		(cQryRes)->( DbGotop() )
		While !(cQryRes)->( EOF() )
			//Cancela o lancto Faturado
			NVZ->( dbGoTo( (cQryRes)->NVZRECNO ) )
			RecLock("NVZ",.F.)
			NVZ->NVZ_CANC := '1'
			MsUnlock()
			
			//Adiciona o lancto no WO
			RecLock("NVZ",.T.)
			NVZ->NVZ_FILIAL := xFilial("NVZ")
			NVZ->NVZ_CDESP  := (cQryRes)->NVZ_CDESP
			NVZ->NVZ_CFATUR := cNumFatura
			NVZ->NVZ_CESCR  := cCodEscr
			NVZ->NVZ_SITUAC := '3'     //WO
			NVZ->NVZ_CANC   := '2'
			NVZ->NVZ_CWO    := cWOCodig
			NVZ->NVZ_CODUSR := __CUSERID
			MsUnlock()
			nLanctos++
			(cQryRes)->( DbSkip() )
		EndDo
		dbCloseArea()
		
		//////////Tabelados
		cQuery := " SELECT R_E_C_N_O_ NW4RECNO, NW4_CLTAB"
		cQuery += "   FROM " + RetSqlName( 'NW4' )
		cQuery += "  WHERE D_E_L_E_T_ = ' ' "
		cQuery +=	"    AND NW4_FILIAL = '" + xFilial("NW4") + "' "
		cQuery +=	"    AND NW4_CFATUR = '" + cNumFatura + "'"
		cQuery +=	"    AND NW4_CESCR  = '" + cCodEscr + "'"
		cQuery +=	"    AND NW4_CANC   = '2'"
		
		cQuery := ChangeQuery(cQuery)
		cQryRes := GetNextAlias()
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
		
		(cQryRes)->( DbGotop() )
		While !(cQryRes)->( EOF() )
			//Cancela o lancto Faturado
			NW4->( dbGoTo( (cQryRes)->NW4RECNO ) )
			RecLock("NW4",.F.)
			NW4->NW4_CANC := '1'
			MsUnlock()
			
			//Adiciona o lancto no WO
			RecLock("NW4",.T.)
			NW4->NW4_FILIAL := xFilial("NW4")
			NW4->NW4_CLTAB    := (cQryRes)->NW4_CLTAB
			NW4->NW4_CFATUR := cNumFatura
			NW4->NW4_CESCR  := cCodEscr
			NW4->NW4_SITUAC := '3'     //WO
			NW4->NW4_CANC   := '2'
			NW4->NW4_CWO    := cWOCodig
			NW4->NW4_CODUSR := __CUSERID
			MsUnlock()
			nLanctos++
			(cQryRes)->( DbSkip() )
		EndDo
		dbCloseArea()
		
		//////////Parc. Êxito
		cQuery := " SELECT R_E_C_N_O_ NWCRECNO, NWC_CEXITO"
		cQuery += "   FROM " + RetSqlName( 'NWC' )
		cQuery += "  WHERE D_E_L_E_T_ = ' ' "
		cQuery +=	"    AND NWC_FILIAL = '" + xFilial("NWC") + "' "
		cQuery +=	"    AND NWC_CFATUR = '" + cNumFatura + "' "
		cQuery +=	"    AND NWC_CESCR  = '" + cCodEscr + "' "
		cQuery +=	"    AND NWC_CANC   = '2'"
		
		cQuery := ChangeQuery(cQuery)
		cQryRes := GetNextAlias()
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
		
		(cQryRes)->( DbGotop() )
		While !(cQryRes)->( EOF() )
			//Cancela o lancto Faturado
			NWC->( dbGoTo( (cQryRes)->NWCRECNO ) )
			RecLock("NWC",.F.)
			NWC->NWC_CANC := '1'
			MsUnlock()
			
			//Adiciona o lancto no WO
			RecLock("NWC",.T.)
			NWC->NWC_FILIAL := xFilial("NWC")
			NWC->NWC_CEXITO := (cQryRes)->NWC_CEXITO
			NWC->NWC_CFATUR := cNumFatura
			NWC->NWC_CESCR  := cCodEscr
			NWC->NWC_SITUAC := '3'     //WO
			NWC->NWC_CANC   := '2'
			NWC->NWC_CWO    := cWOCodig
			NWC->NWC_CODUSR := __CUSERID
			MsUnlock()
			nLanctos++
			(cQryRes)->( DbSkip() )
		EndDo
		dbCloseArea()
		//////////Parc. Fat. Adic
		cQuery := " SELECT R_E_C_N_O_ NWDRECNO, NWD_CFTADC"
		cQuery += "   FROM " + RetSqlName( 'NWD' )
		cQuery += "  WHERE D_E_L_E_T_ = ' ' "
		cQuery +=	"    AND NWD_FILIAL = '" + xFilial("NWD") + "' "
		cQuery +=	"    AND NWD_CFATUR = '" + cNumFatura + "'"
		cQuery +=	"    AND NWD_CESCR  = '" + cCodEscr + "'"
		cQuery +=	"    AND NWD_CANC   = '2'"
		
		cQuery := ChangeQuery(cQuery)
		cQryRes := GetNextAlias()
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
		
		(cQryRes)->( DbGotop() )
		While !(cQryRes)->( EOF() )
			//Cancela o lancto Faturado
			NWD->( dbGoTo( (cQryRes)->NWDRECNO ) )
			RecLock("NWD",.F.)
			NWD->NWD_CANC := '1'
			MsUnlock()
			
			//Adiciona o lancto no WO
			RecLock("NWD",.T.)
			NWD->NWD_FILIAL := xFilial("NWD")
			NWD->NWD_CFTADC := (cQryRes)->NWD_CFTADC
			NWD->NWD_CFATUR := cNumFatura
			NWD->NWD_CESCR  := cCodEscr
			NWD->NWD_SITUAC := '3'     //WO
			NWD->NWD_CANC   := '2'
			NWD->NWD_CWO    := cWOCodig
			NWD->NWD_CODUSR := __CUSERID
			MsUnlock()
			nLanctos++
			(cQryRes)->( DbSkip() )
		EndDo
		dbCloseArea()
		//////////Par. Fixo
		cQuery := " SELECT R_E_C_N_O_ NWERECNO, NWE_CFIXO"
		cQuery += "   FROM " + RetSqlName( 'NWE' )
		cQuery += "  WHERE D_E_L_E_T_ = ' ' "
		cQuery +=	"    AND NWE_FILIAL = '" + xFilial("NWE") + "' "
		cQuery +=	"    AND NWE_CFATUR = '" + cNumFatura + "'"
		cQuery +=	"    AND NWE_CESCR  = '" + cCodEscr + "'"
		cQuery +=	"    AND NWE_CANC   = '2'"
		
		cQuery := ChangeQuery(cQuery)
		cQryRes := GetNextAlias()
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
		
		(cQryRes)->( DbGotop() )
		While !(cQryRes)->( EOF() )
			//Cancela o lancto Faturado
			NWE->( dbGoTo( (cQryRes)->NWERECNO ) )
			RecLock("NWE",.F.)
			NWE->NWE_CANC := '1'
			MsUnlock()
			
			//Adiciona o lancto no WO
			RecLock("NWE",.T.)
			NWE->NWE_FILIAL := xFilial("NWE")
			NWE->NWE_CFIXO  := (cQryRes)->NWE_CFIXO
			NWE->NWE_CFATUR := cNumFatura
			NWE->NWE_CESCR  := cCodEscr
			NWE->NWE_SITUAC := '3'     //WO
			NWE->NWE_CANC   := '2'
			NWE->NWE_CWO    := cWOCodig
			NWE->NWE_CODUSR := __CUSERID
			MsUnlock()
			nLanctos++
			(cQryRes)->( DbSkip() )
		EndDo
		dbCloseArea()
		
		//////////Casos da Fatura
		cQuery := " SELECT R_E_C_N_O_ NXCRECNO, NXC_CFATUR, NXC_CESCR, NXC_CCLIEN, NXC_CLOJA, NXC_CCASO, NXC_VLTS "
		cQuery += "   FROM " + RetSqlName( 'NXC' )
		cQuery += "  WHERE D_E_L_E_T_ = ' ' "
		cQuery +=	"    AND NXC_FILIAL = '" + xFilial("NXC") + "' "
		cQuery +=	"    AND NXC_CFATUR = '" + cNumFatura + "'"
		cQuery +=	"    AND NXC_CESCR  = '" + cCodEscr + "'"
		
		cQuery := ChangeQuery(cQuery)
		cQryRes := GetNextAlias()
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
		(cQryRes)->( DbGotop() )
		While !(cQryRes)->( EOF() )
			JAWOCasInc(cWOCodig, (cQryRes)->NXC_CCLIEN, (cQryRes)->NXC_CLOJA, (cQryRes)->NXC_CCASO, NXA->NXA_CMOEDA, (cQryRes)->NXC_VLTS)
			(cQryRes)->( DbSkip() )
		EndDo
		
		dbCloseArea()
		
		NUF->( dbSetOrder(1) )
		NUF->( dbGoTop() )
		NUF->(dbSeek(xFilial('NUF') + cWOCodig ) )
		
		RecLock("NUF",.F.)
		NUF->NUF_CFATU  := cNumFatura
		NUF->NUF_CESCR  := cCodEscr
		MsUnlock()
		
		While GetSX8Len()>0
			ConfirmSX8()
		EndDo
		
		Processa( { || JA204CanTit() } , STR0029, STR0030, .F. )  //'Aguarde'###'Cancelando Financeiro...'
		
		END TRANSACTION
		
		//nRet := nLanctos
		nRet++
	Else
		if !lValida
			cMsg := STR0017+" ("+cCodEscr + "-" + cNumFatura+")" //"Número da Fatura inválido"
		elseif !(NXA->NXA_SITUAC=='1')
			cMsg := STR0018+" ("+cCodEscr + "-" + cNumFatura+")" //"Não é possível enviar Fatura cancelada para WO"
		elseif lPaga
			cMsg := STR0019+" ("+cCodEscr + "-" + cNumFatura+")" //"Não é possível enviar Fatura cancelada para WO, é preciso cancelar o compromisso antes de cancelar a Fatura"
		elseif ! lTitBaixa
			cMsg := STR0028+" ("+cCodEscr + "-" + cNumFatura+")" //"Não é possível enviar Fatura cancelada para WO, é preciso cancelar o compromisso antes de cancelar a Fatura"
		EndIf
		
		JurMsgErro(cMsg)
	EndIf
	
	NXA->( dbSkip() )
EndDo

if Empty(cDefFiltro)
	NXA->( dbClearFilter() )
Else
	NXA->( dbSetFilter( &( "{|| "+cDefFiltro+" }"), cDefFiltro ) )
EndIf

While GetSX8Len() > 0
	ConfirmSX8()
EndDo

RestArea( aAreaNXA )
RestArea( aArea )

Return {nRet, nLanctos}

//-------------------------------------------------------------------
/*/{Protheus.doc} JAFATPAGA
Marca os lançamentos como WO
/*/
//-------------------------------------------------------------------
Function JAFATPAGA
Local lRet := .F.
//Verifica se o compromisso a pagar está pago

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JAUsaLanc
Marca os lançamentos como utilizados
/*/
//-------------------------------------------------------------------
Function JAUsaLanc(cAlias, cCodLanc, cSituac, cCodOper, cUser)
local lRet := .T.

Do Case
	Case cAlias == "NUE"  //Time-Sheet
		RecLock( 'NW0', .T. )
		NW0->NW0_FILIAL := xFilial("NW0")
		NW0->NW0_CTS    := cCodLanc
		NW0->NW0_SITUAC := cSituac
		NW0->NW0_CWO    := cCodOper
		NW0->NW0_CANC   := '2'
		NW0->NW0_CODUSR := cUser
		MsUnlock()
	Case cAlias == "NVY"	 //Despesa
		RecLock( 'NVZ', .T. )
		NVZ->NVZ_FILIAL := xFilial("NVZ")
		NVZ->NVZ_CDESP  := cCodLanc
		NVZ->NVZ_SITUAC := cSituac
		NVZ->NVZ_CWO    := cCodOper
		NVZ->NVZ_CANC   := '2'
		NVZ->NVZ_CODUSR := cUser
		MsUnlock()
	Case cAlias == "NV4"  //Tabelado
		RecLock( 'NW4', .T. )
		NW4->NW4_FILIAL := xFilial("NW4")
		NW4->NW4_CLTAB  := cCodLanc
		NW4->NW4_SITUAC := cSituac
		NW4->NW4_CWO    := cCodOper
		NW4->NW4_CANC   := '2'
		NW4->NW4_CODUSR := cUser
		MsUnlock()
	Case cAlias == "NT1"  //Fixo
		RecLock( 'NWE', .T. )
		NWE->NWE_FILIAL := xFilial("NWE")
		NWE->NWE_CFIXO  := cCodLanc
		NWE->NWE_SITUAC := cSituac
		NWE->NWE_CWO    := cCodOper
		NWE->NWE_CANC   := '2'
		NWE->NWE_CODUSR := cUser
		MsUnlock()
	Otherwise
		lRet := .F.
EndCase

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JACANCWO
Cancela o WO e volta os lançamentos para Pendente
@param 	cWoCodig			Código do WO que será cancelado
@Return nRet	 				Retorna a quantidade de lançamentos alterados

@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JACANCWO(cWoCodig, cObs)
Local nRet     := 0
Local ni       := 0
Local nLancWO  := 0
Local nLancOK  := 0
Local cQuery   := ''
Local cQAlias  := GetNextAlias()
Local aArea    := GetArea()

Local aCampos:= { {"NW0", "NUE", "NW0_CTS"   , 'NW0_CWO', 'NW0_SITUAC', 'NUE_SITUAC'},;    //Time-Sheet
{"NVZ", "NVY", "NVZ_CDESP" , 'NVZ_CWO', 'NVZ_SITUAC', 'NVY_SITUAC'},;    //Despesas
{"NW4", "NV4", "NW4_CLTAB" , 'NW4_CWO', 'NW4_SITUAC', 'NV4_SITUAC'},;    //Tabelado
{"NWC", "NUI", "NWC_CEXITO", 'NWC_CWO', 'NWC_SITUAC', 'NUI_SITUAC'},;    //Êxito
{"NWD", "NVV", "NWD_CFTADC", 'NWD_CWO', 'NWD_SITUAC', 'NVV_SITUAC'},;    //Fatura Adicional
{"NWE", "NT1", "NWE_CFIXO" , 'NWE_CWO', 'NWE_SITUAC', 'NT1_SITUAC'} }    //Fixo


BEGIN TRANSACTION

for ni := 1 to len(aCampos)
	
	nLancWO    := 0
	
	cAliasWO   := aCampos[ni][1]
	cAliasLan  := aCampos[ni][2]
	cCodLanWo  := aCampos[ni][3]
	cCodWo     := aCampos[ni][4]
	cSituacWo  := aCampos[ni][5]
	cSituacLan := aCampos[ni][6]
	
	cQuery := " SELECT COUNT( WO."+cCodLanWo+") COUNT	  "
	cQuery += "   FROM "+RetSqlName(cAliasWO)+"  WO "
	cQuery += "  WHERE WO.D_E_L_E_T_ = ''"
	cQuery += "    AND WO."+cAliasWO+"_FILIAL = '" + xFilial( cAliasWO ) + "'"
	cQuery += "    AND WO."+cCodWo+" = '" + cWoCodig + "'"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQAlias,.T.,.T.)
	
	nLancWO := (cQAlias)->COUNT
	(cQAlias)->( dbcloseArea() )
	
	if nLancWO > 0
		cFiltro := cCodWo + " == '" + cWOCodig + "'"
		cAux := &( '{|| ' + cFiltro + ' }')
		
		(cAliasWO)->( dbSetFilter( cAux, cFiltro ) )
		(cAliasWO)->( dbgotop() )
		
		//Ajusta a situação dos lanctos no WO
		nLancOK := 0
		While !( (cAliasWO)->( EOF() ))
			If (cAliasWO)->&(cSituacWo)  == '3' //Cancela se estiver em WO
				//Ajusta a situação do Lancto para pendente
				(cAliasLan)->(dbSetOrder( 1 ) ) 	 //Filial + Cód
				(cAliasLan)->(dbSeek( xFilial(cAliasLan) +  (cAliasWO)->&(cCodLanWo) ) )
				if !( (cAliasLan)->( EOF() ))
					RecLock(cAliasWO, .F. )
					(cAliasWO)->&(cAliasWO+"_CANC") := '1' //WO do Lancto Cancelado
					MsUnlock()
					RecLock( cAliasLan, .F. )
					(cAliasLan)->&(cSituacLan)      := '1' //Lançamento Pendente
					MsUnlock()
					nLancOK ++
				EndIf
			EndIf
			(cAliasWO)->( dbSkip() )
		EndDo
		if (nRet >= 0) .AND. (nLancOK == nLancWO)
			nRet += nLancOK
		Else
			nRet := -1
		EndIf
		(cAliasWO)->( dbClearFilter( ) )
	EndIf
Next

if nRet >= 0
	//Cancela o WO
	RecLock( 'NUF', .F. )
	NUF->NUF_SITUAC := '2'  //Cancelado
	NUF->NUF_DTCAN  := MsDate()
	NUF->NUF_OBSCAN := cObs
	NUF->NUF_USRCAN := __CUSERID
	MsUnlock()
Else
	RollBackDelTran(STR0016)  // "Problema para cancelar o WO"
EndIF

END TRANSACTION

RestArea( aArea )

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JANUFDESC
Descrição dos campos virtuais da tabela NUF

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JANUFDESC("NUF_DCLIEN")

@author David Gonçalves Fernandes
@since 04/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANUFDESC(cCampo)
Local cRet := ""
Local cCFatura := ""
Local cCEscrit := ""
Local cMoeda   := ""

cCodigo  := NUF->NUF_COD
cCFatura := NUF->NUF_CFATU
cCEscrit := NUF->NUF_CESCR

Do Case
	Case cCampo == "NUF_DTEMI"
		cRet := POSICIONE('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_DTEMI')
	Case cCampo == "NUF_DTVENF"
		cRet := POSICIONE('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_DTVENC')
	Case cCampo == "NUF_CMOEDA"
		cRet := POSICIONE('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_CMOEDA')
	Case cCampo == "NUF_DMOEDA"
		cMoeda := POSICIONE('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_CMOEDA')
		cRet   := POSICIONE('CTO',1,xFilial('CTO')+cMoeda,  'CTO_SIMB')
	Case cCampo == "NUF_VLFATH"
		cRet :=  AllTrim(Transform(POSICIONE('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_VLFATH'), '@E 99,999,999,999.99'))
	Case cCampo == "NUF_VLFATD"
		cRet :=  AllTrim(Transform(POSICIONE('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_VLFATD'), '@E 99,999,999,999.99'))
	Case cCampo == "NUF_VLDESC"
		cRet :=  AllTrim(Transform(POSICIONE('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_VLDESC'), '@E 99,999,999,999.99'))
	Case cCampo == "NUF_DREFIH"
		cRet := POSICIONE('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_DREFIH')
	Case cCampo == "NUF_DREFFH"
		cRet := POSICIONE('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_DREFFH')
	Case cCampo == "NUF_DREFID"
		cRet := POSICIONE('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_DREFID')
	Case cCampo == "NUF_DREFFD"
		cRet := POSICIONE('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_DREFFD')
	Otherwise
		cRet := ""
EndCase

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JANUGDESC
Descrição dos campos virtuais da tabela NUG

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JA146DESC("NUG_DCLIEN")

@author David Gonçalves Fernandes
@since 04/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANUGDESC(cCampo)
Local cRet := ""

Do Case
	Case cCampo == "NUG_DCLIEN"
		cRet := POSICIONE('SA1',1,xFilial('SA1')+NUG->NUG_CCLIEN+NUG->NUG_CLOJA,'A1_NOME')
	Case cCampo == "NUG_DCASO"
		cRet := POSICIONE('NVE',2,xFilial('NVE')+NUG->NUG_CCLIEN+NUG->NUG_CLOJA+NUG->NUG_CCASO,'NVE_TITULO')
	Otherwise
		cRet := ""
EndCase

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JANW0DESC
Retorna a descrição dos campos virtuais da tabela NW0

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JANW0DESC("NW0_DATATS")

@author David Gonçalves Fernandes
@since 04/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANW0DESC(cCampo)
Local cRet    := ""
Local cCodigo := ""
Local cClien  := ""
Local cLoja   := ""
Local cCaso   := ""
Local cPart2  := ""

cCodigo := NW0->NW0_CTS
cClien  := GetAdvFVal( "NUE", "NUE_CCLIEN", XFILIAL("NUE") + cCodigo )
cLoja   := GetAdvFVal( "NUE", "NUE_CLOJA", XFILIAL("NUE") + cCodigo )
cCaso   := GetAdvFVal( "NUE", "NUE_CCASO", XFILIAL("NUE") + cCodigo )

Do Case
	Case cCampo == "NW0_DATATS"
		cRet := GetAdvFVal( "NUE", "NUE_DATATS", XFILIAL("NUE") + cCodigo )
	Case cCampo == "NW0_CPART2"
		cRet := GetAdvFVal( "NUE", "NUE_CPART2", XFILIAL("NUE") + cCodigo )
	Case cCampo == "NW0_DPART2"
		cRet := GetAdvFVal( "NUE", "NUE_CPART2", XFILIAL("NUE") + cCodigo )
		cRet := POSICIONE("RD0",1,xFilial("RD0")+cPart2,"RD0_NOME")
	Case cCampo == "NW0_CCLIEN"
		cRet := GetAdvFVal( "NUE", "NUE_CCLIEN", XFILIAL("NUE") + cCodigo )
	Case cCampo == "NW0_CLOJA"
		cRet := GetAdvFVal( "NUE", "NUE_CLOJA", XFILIAL("NUE") + cCodigo )
	Case cCampo == "NW0_DCLIEN"
		cRet := POSICIONE("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_NOME")
	Case cCampo == "NW0_CCASO"
		cRet := GetAdvFVal( "NUE", "NUE_CCASO", XFILIAL("NUE") + cCodigo )
	Case cCampo == "NW0_DCASO"
		cRet := POSICIONE("NVE",2,xFilial("NVE")+cClien+cLoja+cCaso,"NVE_TITULO")
	Otherwise
		cRet := ""
EndCase

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JANVZDESC
Retorna a descrição dos campos virtuais da tabela NVY

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JANVZDESC("NVZ_DTDESP")

@author David Gonçalves Fernandes
@since 06/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANVZDESC(cCampo)
Local cRet    := ""
Local cCodigo := ""
Local cClien  := ""
Local cLoja   := ""
Local cCaso   := ""
Local cTpDesp := ""
Local cMoeda  := ""
Local aArea := getArea()

cCodigo := NVZ->NVZ_CDESP
cClien  := POSICIONE("NVY",1,xFilial("NVY")+cCodigo,"NVY_CCLIEN")
cLoja   := POSICIONE("NVY",1,xFilial("NVY")+cCodigo,"NVY_CLOJA")
cCaso   := POSICIONE("NVY",1,xFilial("NVY")+cCodigo,"NVY_CCASO")

Do Case
	Case cCampo == "NVZ_DTDESP"
		cRet := POSICIONE("NVY",1,xFilial("NVY")+cCodigo,"NVY_DATA")
	Case cCampo == "NVZ_CCLIEN"
		cRet := POSICIONE("NVY",1,xFilial("NVY")+cCodigo,"NVY_CCLIEN")
	Case cCampo == "NVZ_CLOJA"
		cRet := POSICIONE("NVY",1,xFilial("NVY")+cCodigo,"NVY_CLOJA")
	Case cCampo == "NVZ_DCLIEN"
		cRet := POSICIONE("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_NOME")
	Case cCampo == "NVZ_CCASO"
		cRet := POSICIONE("NVY",1,xFilial("NVY")+cCodigo,"NVY_CCASO")
	Case cCampo == "NVZ_DCASO"
		cRet := POSICIONE("NVE",2,xFilial("NVE")+cClien+cLoja+cCaso,"NVE_TITULO")
	Case cCampo == "NVZ_CTPDSP"
		cRet := POSICIONE("NVY",1,xFilial("NVY")+cCodigo,"NVY_CTPDSP")
	Case cCampo == "NVZ_DTPDSP"
		cTpDesp := POSICIONE("NVY",1,xFilial("NVY")+cCodigo,"NVY_CTPDSP")
		cRet := POSICIONE("NRH",1,xFilial("NRH")+cTpDesp,"NRH_DESC")
	Case cCampo == "NVZ_CMOEDA"
		cRet := POSICIONE("NVY",1,xFilial("NVY")+cCodigo,"NVY_CMOEDA")
	Case cCampo == "NVZ_DMOEDA"
		cMoeda  := POSICIONE("NVY",1,xFilial("NVY")+cCodigo,"NVY_CMOEDA")
		cRet := POSICIONE("CTO",1,xFilial("CTO")+cMoeda,"CTO_SIMB")
	Case cCampo == "NVZ_VALORD"
		cRet := AllTrim(Transform(POSICIONE("NVY",1,xFilial("NVY")+cCodigo,"NVY_VALOR"), '@E 99,999,999,999.99'))
	Otherwise
		cRet := ""
EndCase

RestArea(aArea)

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JANW4DESC
Retorna a descrição dos campos virtuais da tabela NW4O

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JANW4DESC("NW4_DATA")

@author David Gonçalves Fernandes
@since 06/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANW4DESC(cCampo)
Local cRet    := ""
Local cCodigo := ""
Local cClien  := ""
Local cLoja   := ""
Local cCaso   := ""
Local cTpSrv  := ""
Local cMoeda  := ""

cCodigo := NW4->NW4_CLTAB
cClien  := GetAdvFVal("NV4", "NV4_CCLIEN", XFILIAL("NV4") + cCodigo )
cLoja   := GetAdvFVal("NV4", "NV4_CLOJA", XFILIAL("NV4") + cCodigo )
cCaso   := GetAdvFVal("NV4", "NV4_CCASO", XFILIAL("NV4") + cCodigo )

Do Case
	Case cCampo == "NW4_DATA"
		cRet := GetAdvFVal("NV4", "NV4_DTLANC", XFILIAL("NV4") + cCodigo )
	Case cCampo == "NW4_CCLIEN"
		cRet := cClien
	Case cCampo == "NW4_CLOJA"
		cRet := cLoja
	Case cCampo == "NW4_DCLIEN"
		cRet := POSICIONE("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_NOME")
	Case cCampo == "NW4_CCASO"
		cRet := cCaso
	Case cCampo == "NW4_DCASO"
		cRet := POSICIONE("NVE",2,xFilial("NVE")+cClien+cLoja+cCaso,"NVE_TITULO")
	Case cCampo == "NW4_CTPSRV"
		cRet := GetAdvFVal("NV4", "NV4_CTPSRV", XFILIAL("NV4") + cCodigo )
	Case cCampo == "NW4_DTPSRV"
		cTpSrv := GetAdvFVal("NV4", "NV4_CTPSRV", XFILIAL("NV4") + cCodigo )
		cRet := POSICIONE("NRD",1,xFilial("NRD")+cTpSrv,"NRD_DESCH")
	Case cCampo == "NW4_CMOEDH"
		cRet := GetAdvFVal("NV4", "NV4_CMOEH", XFILIAL("NV4") + cCodigo )
	Case cCampo == "NW4_DMOEDH"
		cMoeda := GetAdvFVal("NV4", "NV4_CMOEH", XFILIAL("NV4") + cCodigo)
		cRet   := POSICIONE("CTO",1,xFilial("CTO")+cMoeda,"CTO_SIMB")
	Case cCampo == "NW4_VALORH"
		cRet := AllTrim(Transform( GetAdvFVal("NV4", "NV4_VLHFAT", XFILIAL("NV4") + cCodigo), '@E 99,999,999,999.99'))
	Case cCampo == "NW4_CMOEDT"
		cRet := GetAdvFVal("NV4", "NV4_CMOED", XFILIAL("NV4") + cCodigo)
	Case cCampo == "NW4_DMOEDT"
		cMoeda := GetAdvFVal("NV4", "NV4_CMOED", XFILIAL("NV4") + cCodigo)
		cRet   := POSICIONE("CTO",1,xFilial("CTO")+cMoeda,"CTO_SIMB")
	Case cCampo == "NW4_VALORT"
		cRet := AllTrim(Transform( GetAdvFVal("NV4", "NV4_VLDFAT", XFILIAL("NV4") + cCodigo), '@E 99,999,999,999.99'))
	Otherwise
		cRet := ""
EndCase

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JVldAnoMes
Retorna a validar se uma data no fomato Ano Mes("201001") esta correta.

@param 		cAnoMes		Campo com data no formato de ano mes
@Return 	nRet	 		.T./.F.
@Sample 	JVldAnoMes("201001")

@author Felipe Bonvicini Conti
@since 12/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JVldAnoMes(cAnoMes)
Local lRet := .T.
Local nAno, nMes

ParamType 0 Var cAnoMes As Character Optional Default &__ReadVar

IF !Empty(cAnoMes)
	nAno := Val(SubStr(cAnoMes, 1, 4))
	nMes := Val(SubStr(cAnoMes, 5, 2))
	
	if (nAno < 0000 .Or. nAno > 9999) .Or. (nMes < 01 .Or. nMes > 12)
		lRet := .F.
		JurMsgErro(STR0011) //"Data informada está inválida!"
	EndIF
EndIF

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JANWCDESC
Retorna a descrição dos campos virtuais da tabela NWWC

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JANWCDESC("NWC_CCLIEN")

@author David Gonçalves Fernandes
@since 13/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANWCDESCS()
Local cRet := ""
Local cMoeda := ""
Local cCampo := AllTrim(ReadVar())

cCodigo := NWC->NWC_CEXITO
cClien  := POSICIONE("NUI",1,xFilial("NUI")+cCodigo,"NUI_CCLIEN")
cLoja   := POSICIONE("NUI",1,xFilial("NUI")+cCodigo,"NUI_CLOJA")
cCaso   := POSICIONE("NUI",1,xFilial("NUI")+cCodigo,"NUI_NUMCAS")

Do Case
	Case "NWC_CCLIEN" $ cCampo
		cRet := cClien
	Case "NWC_CLOJA"  $ cCampo
		cRet := cLoja
	Case "NWC_DCLIEN" $ cCampo
		cRet := POSICIONE("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_NOME")
	Case "NWC_CCASO"  $ cCampo
		cRet := cCaso
	Case "NWC_DCASO"  $ cCampo
		cRet := POSICIONE("NVE",2,xFilial("NVE")+cClien+cLoja+cCaso,"NVE_TITULO")
	Case "NWC_PARC "  $ cCampo
		cRet := POSICIONE("NUI",1,xFilial("NUI")+cCodigo,"NUI_PARC")
	Case "NWC_DTVENC" $ cCampo
		cRet := POSICIONE("NUI",1,xFilial("NUI")+cCodigo,"NUI_DTVENC")
	Case "NWC_CMOEDA" $ cCampo
		cRet := POSICIONE("NUI",1,xFilial("NUI")+cCodigo,"NUI_CMOEDA")
	Case "NWC_DMOEDA" $ cCampo
		cMoeda := POSICIONE("NUI",1,xFilial("NUI")+cCodigo,"NUI_CMOEDA")
		cRet   := POSICIONE("CTO",1,xFilial("CTO")+cMoeda,"CTO_SIMB")
	Case "NWC_VALOR"  $ cCampo
		cRet := AllTrim(Transform( POSICIONE("NUI",1,xFilial("NUI")+cCodigo,"NUI_VALOR"), '@E 99,999,999,999.99'))
	Otherwise
		cRet := ""
EndCase

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JANWDDESC
Retorna a descrição dos campos virtuais da tabela NWD

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JANWDDESC("NWD_CCLIEN")

@author David Gonçalves Fernandes
@since 13/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANWDDESCS()
Local cRet := ""
Local cMoeda := ""
Local cCampo := AllTrim(ReadVar())

cCodigo := NWD->NWD_CFTADC
cClien  := POSICIONE("NVV",1,xFilial("NVV")+cCodigo,"NVV_CCLIEN")
cLoja   := POSICIONE("NVV",1,xFilial("NVV")+cCodigo,"NVV_CLOJA")
//	cCaso   := POSICIONE("NVV",1,xFilial("NVV")+cCodigo,"NVV_NUMCAS")
Do Case
	Case "NWD_CCLIEN"  $ cCampo
		cRet := cClien
	Case "NWD_CLOJA"  $ cCampo
		cRet := cLoja
	Case "NWD_DCLIEN" $ cCampo
		cRet := POSICIONE("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_NOME")
	Case "NWD_PARC" $ cCampo
		cRet := POSICIONE("NVV",1,xFilial("NVV")+cCodigo,"NVV_PARC")
	Case "NWD_DTINIH" $ cCampo
		cRet := POSICIONE("NVV",1,xFilial("NVV")+cCodigo,"NVV_DTINIH")
	Case "NWD_DTFIMH" $ cCampo
		cRet := POSICIONE("NVV",1,xFilial("NVV")+cCodigo,"NVV_DTFIMH")
	Case "NWD_CMOE1" $ cCampo
		cRet := POSICIONE("NVV",1,xFilial("NVV")+cCodigo,"NVV_CMOE1")
	Case "NWD_DMOE1" $ cCampo
		cMoeda := POSICIONE("NVV",1,xFilial("NVV")+cCodigo,"NVV_CMOE1")
		cRet := POSICIONE("CTO",1,xFilial("CTO")+cMoeda,"CTO_SIMB")
	Case "NWD_VALORH" $ cCampo
		cRet := AllTrim(Transform( POSICIONE("NVV",1,xFilial("NVV")+cCodigo,"NVV_VALORH"), '@E 99,999,999,999.99'))
	Case "NWD_DTINID" $ cCampo
		cRet := POSICIONE("NVV",1,xFilial("NVV")+cCodigo,"NVV_DTINID")
	Case "NWD_DTFIMD" $ cCampo
		cRet := POSICIONE("NVV",1,xFilial("NVV")+cCodigo,"NVV_DTFIMD")
	Case "NWD_CMOE2" $ cCampo
		cRet := POSICIONE("NVV",1,xFilial("NVV")+cCodigo,"NVV_CMOE2")
	Case "NWD_DMOE2" $ cCampo
		cMoeda := POSICIONE("NVV",1,xFilial("NVV")+cCodigo,"NVV_CMOE2")
		cRet := POSICIONE("CTO",1,xFilial("CTO")+cMoeda,"CTO_SIMB")
	Case "NWD_VALORD" $ cCampo
		cRet := AllTrim(Transform( POSICIONE("NVV",1,xFilial("NVV")+cCodigo,"NVV_VALORD"), '@E 99,999,999,999.99'))
	Otherwise
		cRet := ""
EndCase
Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JANWEDESC
Retorna a descrição dos campos virtuais da tabela NWE

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JANWEDESC("NWE_CCLIEN")

@author David Gonçalves Fernandes
@since 13/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANWEDESCS()
Local cRet   := ""
Local cContr := ""
Local cMoeda := ""
Local cCampo := AllTrim(ReadVar())

cCodigo := NWE->NWE_CFIXO
cContr  := POSICIONE("NT1",1,xFilial("NT1")+cCodigo,"NT1_CCONTR")
Do Case
	Case "NWE_CCONTR" $ cCampo
		cRet := cContr
	Case "NWE_DCONTR" $ cCampo
		cRet := POSICIONE("NT0",1,xFilial("NT0")+cContr,"NT0_NOME")
	Case "NWE_PARC" $ cCampo
		cRet := POSICIONE("NT1",1,xFilial("NT1")+cCodigo,"NT1_PARC")
	Case "NWE_DATAVE" $ cCampo
		cRet := POSICIONE("NT1",1,xFilial("NT1")+cCodigo,"NT1_DATAVE")
	Case "NWE_DATAIN" $ cCampo
		cRet := POSICIONE("NT1",1,xFilial("NT1")+cCodigo,"NT1_DATAIN")
	Case "NWE_DATAFI" $ cCampo
		cRet := POSICIONE("NT1",1,xFilial("NT1")+cCodigo,"NT1_DATAFI")
	Case "NWE_CMOEDA" $ cCampo
		cRet := POSICIONE("NT0",1,xFilial("NT0")+cContr,"NT0_CMOEF")
	Case "NWE_DMOEDA" $ cCampo
		cMoeda := POSICIONE("NT0",1,xFilial("NT0")+cContr,"NT0_CMOEF")
		cRet := POSICIONE("CTO",1,xFilial("CT0")+cMoeda,"CTO_SIMB")
	Case "NWE_VALORB" $ cCampo
		cRet := AllTrim(Transform( POSICIONE("NT1",1,xFilial("NT1")+cCodigo,"NT1_VALORB"), '@E 99,999,999,999.99'))
	Case "NWE_VALORA" $ cCampo
		cRet := AllTrim(Transform( POSICIONE("NT1",1,xFilial("NT1")+cCodigo,"NT1_VALORA"), '@E 99,999,999,999.99'))
	Case "NWE_DATAAT" $ cCampo
		cRet := POSICIONE("NT1",1,xFilial("NT1")+cCodigo,"NT1_DATAAT")
	Otherwise
		cRet := ""
EndCase
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURHIST
Ritina para comparar os campos.

@param 	oModel 		Model
@param 	cMaster 	Nome do grid mastes
@param 	cDetail		Nome do grid hist.
@param 	aCposM		Array com campos do master
@param 	aCposD		Array com campos do Hist.
@param 	cPAnoMes	Caracters com data de ano mes pré definida.
@param 	cCpoCond 	Nome do campo para condição de busca.
@param 	cCondicao Valor a ser encontrado para condição.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURHIST(oModel, cMaster, cDetail, aCposM, aCposD, cPAnoMes, cCpoCondM, cCpoCondD)
Local nOperation
Local nQtLin     := 0
Local nI         := 0
Local cAnoMes    := cPAnoMes
Local lUsaHist   := SuperGetMV( 'MV_JURHS1',, .F. )
Local lHstMesAnt := SuperGetMV( 'MV_JURHS2',, .F. )
Local lRet       := .T.
Local nPosAnoMes, nPos, nPosCond
Local nPosAMIni, nPosAMFim
Local oModelM := oModel:GetModel(cMaster)
Local oModelD := oModel:GetModel(cDetail)
Local cTableM := oModelM:oFormModelStruct:aTable[1]
Local cTableD := oModelD:oFormModelStruct:aTable[1]
Local nLinTblOld, nColDel, nPosValido
Local cCondicao := ""

Default cPAnoMes  := ""
Default cCpoCondD := ""
Default cCpoCondM := ""

cAnoMes    := cPAnoMes

nLinTblOld := oModelD:nLine

nOperation := oModel:GetOperation()

If !Empty(cCpoCondD)
	cCondicao := FwFldGet(cCpoCondM)
EndIF

If Empty(cAnoMes)
	
	If lUsaHist
		If lHstMesAnt
			cAnoMes := AnoMes(MsSomaMes(MsDate(),-1))
		Else
			cAnoMes := AnoMes(MsDate())
		EndIf
	Else
		cAnoMes := AnoMes(MsDate())
		
		//Retorna o Menor Ano-Mês que estiver no Grid de histórico
		nQtLin := oModelD:GetQtdLine()
		For nI := 1 To nQtLin
			oModelD:GoLine(nI)
			If !Empty(oModelD:GetValue( cTableD+"_AMINI", nI )  ) .And. (oModelD:GetValue( cTableD+"_AMINI", nI ) < cAnoMes) .And. ;
				JURHSTCOND(oModelD,nI,cCpoCondD,cCondicao) .And. !oModelD:IsDeleted()
				cAnoMes := oModelD:GetValue( cTableD+"_AMINI", nI )
			EndIf
		Next
	EndIf
	
EndIf

If !Empty(cCpoCondD)
	JurHstFix(oModelM, oModelD, cCpoCondD, cCpoCondM, cAnoMes)
EndIF

lRet = !( !Empty(cCpoCondD) .And. oModelM:IsDeleted() )

If nOperation == OP_INCLUIR .OR. nOperation == OP_ALTERAR .And. lRet
	
	nPosAMIni  := GdFieldPos( cTableD+"_AMINI", oModelD:aHeader )
	nPosAMFim  := GdFieldPos( cTableD+"_AMFIM", oModelD:aHeader )
	nPosCond   := GdFieldPos( cCpoCondD, oModelD:aHeader )
	
	nColDel    := Len(oModelD:aHeader)+1
	
	nPosValido := aScan(oModelD:aCols, {|x| !Empty(AllTrim(x[nPosAMIni])) .And. Empty(AllTrim(x[nPosAMFim])) .And. ;
	IIf(!Empty(cCpoCondD), x[nPosCond] == cCondicao, .T.)   				   .And. ;
	!x[nColDel] })
	If !Empty(nPosValido) .And. !cAnoMes == oModelD:GetValue(cTableD+"_AMINI", nPosValido) .And. ;
		!JURHSTCOMP(oModelD, oModelM, aCposM, aCposD, nPosValido)
		cAnoMes := oModelD:GetValue(cTableD+"_AMINI", nPosValido)
	EndIf
	
	If Empty(cCpoCondD)
		nPos := aScan(oModelD:aCols, {|x| AllTrim(x[nPosAMIni]) == cAnoMes .And. !x[nColDel]})
	Else
		nPos := aScan(oModelD:aCols, {|x| AllTrim(x[nPosAMIni]) == cAnoMes .And. x[nPosCond] == cCondicao .And. !x[nColDel]})
	EndIF
	
	If nOperation == OP_INCLUIR .Or. (nPos > 0  .And. ( JURHSTCOMP(oModelD, oModelM, aCposM, aCposD, nPos) ) ) .Or. ;
		(nPos == 0 .Or. ( JURHSTISUPD(oModelM, aCposM) ) ) .Or. oModelD:IsUpdated() .Or. ;
		JURHSTAllDELL(oModelD)
		// Atualiza Ano/Mes final na tabela de Historico
		While (nPosMesAnt := JUHSTAJFIM(oModelD, cAnoMes, cTableD, cCpoCondD, cCondicao)) > 0
			oModelD:GoLine( nPosMesAnt )
			If !oModelD:IsDeleted() .And.;
				!oModelD:SetValue( cTableD+"_AMFIM", IIf(oModelD:GetValue(cTableD+"_AMINI") < cAnoMes, AnoMes(MsSomaMes(StoD(cAnoMes+"01"),-1)), cAnoMes))
				lRet := .F.
				JurMsgErro(STR0012) //"Erro ao gravar a data final do histórico"
				Exit
			Endif
		EndDo
		
		If nPos > 0
			oModelD:GoLine( nPos )
		Else
			oModelD:AddLine()
		EndIf
		
		If !oModelD:IsDeleted()             							  .And. ;
			!(oModelD:SetValue( cTableD+"_AMINI" , cAnoMes ) .And. ;
			oModelD:ClearField(cTableD+"_AMFIM")           .And. ;
			JURHSTSET(oModelM, oModelD, aCposM, aCposD)  )
			JurMsgErro(STR0013) //"Não foi possível gravar o histórico do caso"
			lRet := .F.
		EndIF
		
	EndIf
	
	//Verifica se há registros inconsistentes
	//Hist. das Tabelas
	nQtLin := oModelD:GetQtdLine()
	For nI := 1 To nQtLin
		oModelD:GoLine( nI )
		If ((oModelD:GetValue( cTableD+"_AMINI", nI ) > cAnoMes) .OR. Empty(oModelD:GetValue( cTableD+"_AMINI", nI )) .Or. ;
			(!lUsaHist .And. !Empty(oModelD:GetValue( cTableD+"_AMINI", nI )) .And. !Empty(oModelD:GetValue( cTableD+"_AMFIM", nI ))) ) .And. ;
			JURHSTCOND(oModelD, nI, cCpoCondD, cCondicao)
			oModelD:DeleteLine(.T.)
		EndIf
	Next
	
	If nOperation == OP_INCLUIR .OR. nOperation == OP_ALTERAR
		// corrigi a existencia de linhas sobrepostas na inclusão
		lRet := JHCorriFim(oModelD, cTableD, cAnoMes, oModelD:GetQtdLine(), cCpoCondD, cCondicao)
	EndIF
	
	oModelD:GoLine(nLinTblOld)
	
EndIf


Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JHCorriFim
Rotina para corrigir a existencia de linhas sobrepostas na inclusão

@author Felipe Bonvicini Conti
@since 23/11/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JHCorriFim(oModelD, cTableD, cAnoMes, nI, cCpoCondD, cCondicao)
Local aRet := {}
Local lRet := .T.

If !oModelD:IsDeleted()
	IF !Empty(cCpoCondD) .And. !Empty(cCondicao) .And. !(FwFldGet(cCpoCondD,,,.F.) == NIL)
		aRet := JFindMdlM(oModelD, ;
		"FwFldGet('"+cCpoCondD+"') == '"+cCondicao+"' .And. FwFldGet('NUU_AMINI') == '"+oModelD:GetValue(cTableD+"_AMFIM", nI)+"'", ;
		{"POSICAO"})
	Else
		aRet := JFindMdl(oModelD, cTableD+"_AMINI", oModelD:GetValue(cTableD+"_AMFIM", nI), {"POSICAO"})
	EndIf
	
	If !Empty(aRet)
		oModelD:GoLine(nI)
		//			lRet := oModelD:SetValue(cTableD+"_AMFIM", AnoMes(MsSomaMes(StoD(FwFldGet(cTableD+"_AMFIM")+"01"),-1)))
		lRet := oModelD:SetValue( cTableD+"_AMFIM", IIf(oModelD:GetValue(cTableD+"_AMINI") < cAnoMes, AnoMes(MsSomaMes(StoD(cAnoMes+"01"),-1)), cAnoMes))
	EndIF
EndIf

If lRet .And. nI-1 > 0
	lRet := JHCorriFim(oModelD, cTableD, cAnoMes, nI-1, cCpoCondD, cCondicao)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurHstFix
Rotina para corrigir registros no grid de histórico

@author Felipe Bonvicini Conti
@since 09/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurHstFix(oModelM, oModelD, cCpoCondD, cCpoCondM, cAnoMes)
Local nQtLinD   := oModelD:GetQtdLine()
Local nLinOldD  := oModelD:nLine
Local cTableM   := oModelM:oFormModelStruct:aTable[1]
Local cTableD   := oModelD:oFormModelStruct:aTable[1]
Local	nCodPosM  := GdFieldPos(cCpoCondM, oModelM:aHeader)
Local	nColDel   := Len(oModelM:aHeader)+1
Local nI

If !JMdlNewLine(oModelD)
	
	For nI := 1 to nQtLinD
		oModelD:GoLine(nI)
		If Empty(FwFldGet(cTableD+"_AMFIM")) .And. ;
			!Empty(FwFldGet(cCpoCondD))       .And. ;
			!oModelD:IsDeleted()              .And. ;
			aScan(oModelM:aCols, {|x| x[nCodPosM] == FwFldGet(cCpoCondD) .And. !x[nColDel] } ) == 0
			
			If FwFldGet(cTableD+"_AMINI") == cAnoMes
				oModelD:DeleteLine(.T.)
			Else
				oModelD:SetValue( cTableD+"_AMFIM", AnoMes(MsSomaMes(SToD(cAnoMes+"01"),-1)) )
			EndIF
			
		EndIf
	Next
	
EndIF

oModelD:GoLine(nLinOldD)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JURHSTCOMP
Rotina para comparar os campos.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURHSTCOMP(oModelD, oModelM, aCposM, aCposD, nPos)
Local lRet := .F.
Local nI, nQtd := Len(aCposM)

For nI := 1 to nQtd
	//		If oModelD:GetValue(aCposD[nI] , nPos) <> oModelM:GetValue(aCposM[nI])
	If oModelD:GetValue(aCposD[nI] , nPos) <> FwFldGet(aCposM[nI])
		lRet := .T.
	EndIf
Next

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURHSTISUPD
Ritina para verificar se o field foi alterado.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURHSTISUPD(oModelM, aCposM)
Local lRet := .F.
Local nI, nQtd := Len(aCposM)

For nI := 1 to nQtd
	//		If oModelM:IsFieldUpdated(aCposM[nI])
	If &(SubString(aCposM[nI],1,At("_",aCposM[nI])-1)+"->"+aCposM[nI]) <> FwFldGet(aCposM[nI])
		lRet := .T.
	EndIF
Next

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURHSTCOND
Ritina para verificar a condição de master/detail

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURHSTCOND(oModel, nI, cCpoCondD, cCondicao)
Local lRet := .T.

IF !Empty(cCpoCondD) .And. !Empty(cCondicao)
	lRet := oModel:GetValue(cCpoCondD, nI) == cCondicao
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURHSTAllDELL
Ritina para verificar todas as linhas estao deletadas.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 12/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURHSTAllDELL(oModelD)
Local lRet := .F.
Local nI, nQtd  := oModelD:GetQtdLine()
Local nDeleteds := 0
Local nLnOld    := oModelD:nLine

For nI := 1 to nQtd
	oModelD:GoLine(nI)
	If oModelD:IsDeleted()
		nDeleteds += 1
	EndIF
Next
oModelD:GoLine(nLnOld)

lRet := nDeleteds == nQtd

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURHSTSET
Ritina para setar os valores dos campos.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURHSTSET(oModelM, oModelD, aCposM, aCposD)
Local lRet := .F.
Local nI, nQtd := Len(aCposM)
Local nSucesso := 0

For nI := 1 to nQtd
	If oModelD:LoadValue( aCposD[nI] , FwFldGet(aCposM[nI]) )
		//		If oModelD:SetValue( aCposD[nI], FwFldGet(aCposM[nI]) )
		nSucesso += 1
	EndIf
Next

lRet := nQtd == nSucesso

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Jur070VMIni
Validação da data inicial no cadastro de histórico

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 10/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JHISTVMIni(cAlias)
Local lRet := .T.
Local lHstMesAnt := SuperGetMV( 'MV_JURHS2',, .T. ) // Considerar a alteração dos cadatros ajustando o históricos no mês anterior
Local lUsaHist   := SuperGetMV( 'MV_JURHS1',, .F. )
Local dData := MsDate()

IF JVldAnoMes(FwFldGet(cAlias+"_AMINI"))
	
	If lHstMesAnt .And. lUsaHist
		dData := MsSomaMes(dData,-1)
	Endif
	
	If FwFldGet(cAlias+"_AMINI") > MesAno(dData)
		lRet := .F.
		JurMsgErro(STR0014) //"Não é permitido histórico futuro"
	Endif
	
Else
	lRet := .F.
EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JHistValid
Validação da data inicial no cadastro de histórico

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 10/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JHistValid(oGrid, aCpoCond)
Local lHstMesAnt := SuperGetMV( 'MV_JURHS2',, .T. ) // Considerar a alteração dos cadatros ajustando o históricos no mês anterior
Local lUsaHist   := SuperGetMV( 'MV_JURHS1',, .F. )
Local dData      := MsDate()
Local lRet 			 := .T.
Local cStruct    := oGrid:GetID()
Local oStruct    := oGrid:GetModel():GetModel( cStruct )
Local cAlias     := oStruct:oFormModelStruct:aTable[1]
Local nOperation := oGrid:GetModel():GetOperation()
Local nposBranco
Local cMsg := ''
Local aColsOrd   := {}
Local nLinha     := 0

Default aCpoCond := ""

IF JVldAnoMes(FwFldGet(cAlias+"_AMINI"))
	
	If lHstMesAnt .And. lUsaHist
		dData := MsSomaMes(dData,-1)
	Endif
	
	If FwFldGet(cAlias+"_AMINI") > MesAno(dData) .Or. (!Empty(FwFldGet(cAlias+"_AMFIM")) .AND. FwFldGet(cAlias+"_AMFIM") > MesAno(dData))
		lRet := .F.
		cMsg := STR0014 //"Não é permitido histórico futuro"
		//			JurMsgErro(STR0014) //"Não é permitido histórico futuro"
	Endif
	
	if oStruct <> NIL .And. nOperation == OP_INCLUIR .OR. nOperation == OP_ALTERAR //Inclusão (3) ou Alteração (4)
		
		nLinha := oStruct:nLine
		
		nPosAMIni := GdFieldPos(cAlias+"_AMINI", oStruct:aHeader )
		nPosAMFim := GdFieldPos(cAlias+"_AMFIM", oStruct:aHeader )
		
		//Não permitir inclusão de mais de 1 hist com ano-mês final em branco para o mesmo participante e mesma tabela
		if lRet
			if Empty(oStruct:GetValue(cAlias+"_AMFIM"))
				
				nposBranco :=	ascan(oStruct:aCols, {|x| Empty( x[ nPosAMFim ] )                             			.AND. ;
				!Empty( x[ nPosAMIni ] )																	.AND. ;
				x[ nPosAMIni ] <> oStruct:GetValue(cAlias+"_AMINI") 			.AND. ;
				!x[ len(x) ]    																		      .AND. ;
				IIf(!Empty(aCpoCond), JHstVldCpo(aCpoCond,oStruct,x), .T.) .AND. ;
				!oStruct:IsDeleted() } )
				
				If nposBranco > 0
					cMsg := STR0025 // "É preciso preencher o ano-nês final deste histórico"
					lRet := .F.
				Endif
				
			EndIf
			//Não permitir períodos sobrepostos
			// Ordena os dados em uma copia, para nao prejudicar a referencia do aCols
			aColsOrd := aClone(oStruct:aCols)
			aSort( aColsOrd,,, { |aX,aY| aX[nPosAmIni] > aY[nPosAmIni] } )
			nPosSobre := 0
			
			//Verifica se o ano-mês inicial é menor ou igual a algum ano-mês final de período anterior
			if !Empty(oStruct:GetValue(cAlias+"_AMFIM"))
				nPosSobre :=		ascan(aColsOrd, {|x| x[ nPosAMIni ]  <  oStruct:GetValue(cAlias+"_AMINI") 			 .AND. ; //períodos anteriores
				x[ nPosAMFim ]  >= oStruct:GetValue(cAlias+"_AMINI")        .AND. ;
				x[ nPosAMIni ]  <> x[ nPosAMFim ]									 			   .AND. ;
				!x[ len(x) ]		  																					 .AND. ;
				IIf(!Empty(aCpoCond), JHstVldCpo(aCpoCond,oStruct,x), .T.)   .AND. ;
				!oStruct:IsDeleted() } )
			EndIf
			//Verifica se o ano-mês final é maior ou igual a algum ano-mês inicial de período posterior
			if nPosSobre == 0 .AND. !Empty(oStruct:GetValue(cAlias+"_AMFIM"))
				nPosSobre :=		ascan(aColsOrd, {|x| x[ nPosAMIni ]  >  oStruct:GetValue(cAlias+"_AMINI") 			 .AND. ; //períodos posteriores
				x[ nPosAMIni ]  <= oStruct:GetValue(cAlias+"_AMFIM") 			 .AND. ;
				x[ nPosAMIni ]  <> x[ nPosAMFim ]				            			 .AND. ;
				!x[ len(x) ]		   																	 				 .AND. ;
				IIf(!Empty(aCpoCond), JHstVldCpo(aCpoCond,oStruct,x), .T.)   .AND. ;
				!oStruct:IsDeleted() } )
			EndIf
			//Verifica se o ano-mês inicial do período aberto é menor ou igual a algum ano-mês final
			if nPosSobre == 0 .AND. Empty(oStruct:GetValue(cAlias+"_AMFIM"))
				nPosSobre :=		ascan(aColsOrd, {|x| x[ nPosAMFim ] >= oStruct:GetValue(cAlias+"_AMINI") 				.AND. ;
				!Empty( x[ nPosAMFim ] ) 							             				.AND. ; //Períodos fechados
				!x[ len(x) ]                                        			  .AND. ;
				IIf(!Empty(aCpoCond), JHstVldCpo(aCpoCond,oStruct,x), .T.)  .AND. ;
				!oStruct:IsDeleted() } )
			EndIf
			//Verifica se o ano-mês inicial é maior que algum ano-mês inicial em aberto
			if nPosSobre == 0 .AND. !Empty(oStruct:GetValue(cAlias+"_AMFIM"))
				nPosSobre :=		ascan(aColsOrd, {|x| x[ nPosAMIni ] <= oStruct:GetValue(cAlias+"_AMINI") 				.AND. ;
				Empty( x[ nPosAMFim ] )  													 				.AND. ; //Período aberto
				!x[ len(x) ]		  																	 				.AND. ;
				IIf(!Empty(aCpoCond), JHstVldCpo(aCpoCond,oStruct,x), .T.)  .AND. ;
				!oStruct:IsDeleted() } )
			EndIf
			
			if nPosSobre > 0
				lRet := .F.
				cMsg := STR0026 // "Períodos sobrepostos no histórico"
			EndIf
			
			oStruct:Goline(nLinha)
		EndIf
		
		if !lRet
			JurMsgErro(cMsg)
		EndIF
		
	EndIf
	
Else
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JHstVldCpo
Validação da dos campos de condição

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 11/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JHstVldCpo(aCpoCond, oStruct, aColsOrd)
Local lRet      := .T.
Local nQtd      := Len(aCpoCond)
Local nPosCond, cCondicao
Local nSucesso  := 0
Local nI

For nI := 1 to nQtd
	nPosCond  := GdFieldPos(aCpoCond[nI], oStruct:aHeader)
	cCondicao := FwFldGet(aCpoCond[nI])
	If aColsOrd[nPosCond] == cCondicao
		nSucesso++
	EndIF
Next

lRet := nQtd == nSucesso

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JHISTVMFim
Validação da data final no cadastro de histórico

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 10/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JHISTVMFim(cAlias)
Local lRet := .F.

If JVldAnoMes(FwFldGet(cAlias+"_AMFIM"))
	
	lRet := Vazio(M->&(cAlias+"_AMFIM")) .Or. FwFldGet(cAlias+"_AMFIM") >= FwFldGet(cAlias+"_AMINI")
	
	IF !lRet
		JurMsgErro(STR0015) //"Ano-Mes final deve ser maior que Ano-Mes inicial"
	EndIF
	/*
	If lRet
	JHISTVMIni(cAlias)
	EndIF
	*/
EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUHSTAJFIM
Função utilizada para o while do historico

@author Felipe Bonvicini Conti
@since 04/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JUHSTAJFIM(oModel, cAnoMes, cTableD, cCpoCondD, cCondicao)
Local nI, nPosMesAnt := 0
Local nQtd := oModel:GetQtdLine()

For nI := 1 to nQtd
	
	IF JModelGoLn(oModel, nI) .And. !oModel:IsDeleted()
		
		If oModel:GetValue(cTableD+"_AMINI", nI) <= cAnoMes .And. ;
			Empty(oModel:GetValue(cTableD+"_AMFIM", nI)) .And. !Empty(oModel:GetValue(cTableD+"_AMINI", nI))
			
			If JURHSTCOND(oModel,nI,cCpoCondD,cCondicao)
				nPosMesAnt := nI
				Exit
			EndIF
			
		EndIF
		
	EndIF
	
Next

Return nPosMesAnt

//-------------------------------------------------------------------
/*/{Protheus.doc} JLoadGrid
Faz a carga dos dados da grid e ordena decrescente pelo campo informado

@author Felipe Bonvicini Conti
@since 05/11/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JLoadGrid( oGrid, cCampo, oModel)
Local nOperacao := oGrid:GetModel():GetOperation()
Local aStruct   := oGrid:oFormModelStruct:GetFields()
Local nAt       := 0
Local aRet      := {}

If nOperacao <> OP_INCLUIR
	
	aRet := FormLoadGrid(oGrid)
	
	// Ordena decrescente pelo campo informado
	If ( nAt := aScan( aStruct, { |e| e[MODEL_FIELD_IDFIELD] == cCampo } ) ) > 0
		aSort( aRet,,, { |aX,aY| aX[2][nAt] > aY[2][nAt] } )
	EndIf
	
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JValidDts
Função utilizada para validar se a data inicial é menor do que a final.

@author Felipe Bonvicini Conti
@since 14/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JValidDts(cCpoDataIni, cCpoDataFim)
Local lRet := .T.

if !Empty(FWFLDGET(cCpoDataIni)) .AND. !Empty(FWFLDGET(cCpoDataFim)) .And. ;
	FWFLDGET(cCpoDataIni) > FWFLDGET(cCpoDataFim)
	lRet := .F.
	JurMsgErro(STR0020) // "A Data Final deve ser maior do que a Data Inicial"
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JValidDts
Função utilizada para validar sobreposição de faixas
@Params 	cCpoIni 	Campo de Inicio da Faixa
cCpoFim   Campo de Final  da Faixa

@Return		nPos 			linha do grid onde há sobreposção

@author David G. Fernandes
@since 18/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JVldFaixas( oGrid, cCpoIni, cCpoFim, cCpoCod)
Local nPos
Local cStruct    := oGrid:GetID()
Local oStruct    := oGrid:GetModel():GetModel( cStruct )
Local cAlias     := oStruct:oFormModelStruct:aTable[1]
Local nOperation := oGrid:GetModel():GetOperation()
Local nPosIni    := GdFieldPos(cCpoIni, oStruct:aHeader )
Local nPosFim    := GdFieldPos(cCpoFim, oStruct:aHeader )
Local nPosCod    := GdFieldPos(cCpoCod, oStruct:aHeader )
Local nColDel    := Len(oStruct:aHeader)+1

If nOperation == OP_INCLUIR .OR. nOperation == OP_ALTERAR
	
	//Não permitir Faixas sobrepostas
	// Ordena os dados em uma copia, para nao prejudicar a referencia do aCols
	aColsOrd := aClone(oStruct:aCols)
	aSort( aColsOrd,,, { |aX,aY| aX[nPosIni] > aY[nPosIni] } )
	nPosSobre := 0
	
	//Verifica se início é menor ou igual a algum final de linhas anteriores
	/*
	if !Empty(oStruct:GetValue(cCpoIni)) .AND. oGrid:GetQtdLine() > 1
	nPosSobre := ascan(aColsOrd, {|x| x[ nPosIni ]  <  oStruct:GetValue(cCpoIni) .AND. ; //períodos anteriores
	x[ nPosFim ]  >= oStruct:GetValue(cCpoIni) .AND. ;
	x[ nPosIni ]  <> x[ nPosFim ]							 .AND. ;
	!x[ len(x) ]		  												 .AND. ;
	!oStruct:IsDeleted() } )
	EndIf
	*/
	//Verifica se existe valores intercalados entre as faixas
	if nPosSobre == 0 .And. !Empty(oStruct:GetValue(cCpoIni)) .AND. !Empty(oStruct:GetValue(cCpoFim))
		nPosSobre := ascan(aColsOrd, {|x| (((x[nPosIni] >= oStruct:GetValue(cCpoIni) .AND. x[nPosIni] <= oStruct:GetValue(cCpoFim))  .Or.   ;
		(x[nPosFim] >= oStruct:GetValue(cCpoIni) .AND. x[nPosFim] <= oStruct:GetValue(cCpoFim))  .Or.   ;
		(oStruct:GetValue(cCpoIni) >= x[nPosIni] .And. oStruct:GetValue(cCpoIni) <= x[nPosFim] .And. 	 ;
		oStruct:GetValue(cCpoFim) >= x[nPosIni] .And. oStruct:GetValue(cCpoFim) <= x[nPosFim]))) .And. ;
		x[ nPosCod] <> oStruct:GetValue(cCpoCod) 																								   .And. ;
		x[ nPosIni ]  <> x[ nPosFim ]				    																								   .And. ;
		!x[nColDel]		   			  						    																							     .And. ;
		!oStruct:IsDeleted() } )
	Else
		nPosSobre := 1
	EndIf
	/*
	if nPosSobre == 0 .And. !Empty(oStruct:GetValue(cCpoIni)) .AND. !Empty(oStruct:GetValue(cCpoFim)) .AND. oGrid:GetQtdLine() > 1
	nPosSobre := ascan(aColsOrd, {|x| x[ nPosIni ]  >  oStruct:GetValue(cCpoIni) .AND. ; //períodos posteriores
	x[ nPosIni ]  <= oStruct:GetValue(cCpoFim) .AND. ;
	x[ nPosIni ]  <> x[ nPosFim ]				       .AND. ;
	!x[ len(x) ]		   			  								 .AND. ;
	!oStruct:IsDeleted() } )
	EndIf
	
	/*****************************************************************************************
	//só precisa para validação de histórico
	//Verifica se inicial do período aberto é menor ou igual a algum ano-mês final
	if nPosSobre == 0 .AND. Empty(oStruct:GetValue(cCpoFim))
	nPosSobre :=		ascan(aColsOrd, {|x| x[ nPosFim ] >= oStruct:GetValue(cCpoIni) .AND. ;
	!Empty( x[ nPosFim ] ) 							     .AND. ; //Períodos fechados
	!x[ len(x) ]                              .AND. ;
	!oStruct:IsDeleted() } )
	EndIf
	//Verifica se o ano-mês inicial é maior que algum ano-mês inicial em aberto
	if nPosSobre == 0 .AND. !Empty(oStruct:GetValue(cCpoFim))
	nPosSobre :=		ascan(aColsOrd, {|x| x[ nPosIni ] <= oStruct:GetValue(cCpoIni) .AND. ;
	Empty( x[ nPosFim ] )  									 .AND. ; //Período aberto
	!x[ len(x) ]		  												 .AND. ;
	!oStruct:IsDeleted() } )
	EndIf
	*****************************************************************************************/
EndIF

Return nPosSobre

//-------------------------------------------------------------------
/*/{Protheus.doc} JMdlNewLine
Função utilizada para verificar se a única linha do model é valida.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 26/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JMdlNewLine(oModel)
Local lRet := .F.

If oModel:GetQtdLine() == 1
	
	oModel:GoLine(1)
	aDados := oModel:GetData()
	If aDados[1][MODEL_GRID_ID] == 0 .And. !oModel:IsUpdated()
		lRet := .T.
	EndIf
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JRetDtEnc
Calcula Quantidade de Dias Uteis entre duas datas
Uso Geral.

@param 	dData1  Primeira Data
@param 	nQtde   Qtde de dias

@sample

Data := JRetDtEnc( CToD( '01/10/09' ), 10 )

@author Jacques Alves Xavier
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JRetDtEnc( dData1, nQtde )
Local dData  := dData1
Local nQtTot := nQtde

ParamType 0 Var dData1       As Date Optional Default Date()

While nQtTot > 0
	If (dData == DataValida( dData ))
		nQtTot -= 1
	EndIf
	dData++
EndDo

Return dData

Function JurConvVal(cMoedaNac, cMoedaFat, cMoedaCond, nValor, cDtCotacao)
Local aRet     := {,,,}
Local aSQL		 := {}
Local nTaxa1   := 0
Local nTaxa2   := 0
Local cSemTaxa := '2'
Local cSQL     := ""
Local cErro		 := ""

/*
Parâmetros
1 - Moeda Nacional (MOENAC)
2 - Moeda Fatura (@IN_MOEFAT )
3 - Moeda da Condição (MOECOND)
4 - @VALOR a ser convertido (@VALOR)
5 - @IN_TIPOCALC (@IN_TIPOCALC = 1 - Pré-Fatura / 2 - Regerar Pré / 3 - Minuta de Pré /
4 - Minuta da Fatura / 5 - Fatura / 6 - Regerar Fatura /
7 - Conferência Fatura)
6 - Data da Cotação (DTCOT = AAAAMMDD)
Return @OUT_RESULT, @OUT_TAXA1, @OUT_TAXA2 (NUMBER)
*/

cSQL := "SELECT CTP_TAXA FROM "+RetSqlname('CTP')
cSQL += "  WHERE CTP_FILIAL = '"+xFilial("CTP")+"' AND D_E_L_E_T_ = ' ' "
cSQL += "    AND CTP_DATA  = '"+cDtCotacao+"'"
cSQL += "    AND CTP_MOEDA = '"+cMoedaCond+"'"
aSQL := JurSQL(cSQL, {"CTP_TAXA"})
if !Empty( aSQL )
	nTaxa1 := aSQL[1][1]
Else
	nTaxa1 := 1
EndIf

cSQL := "SELECT CTP_TAXA FROM "+RetSqlname('CTP')
cSQL += "  WHERE CTP_FILIAL = '"+xFilial("CTP")+"' AND D_E_L_E_T_ = ' ' "
cSQL += "    AND CTP_DATA  = '"+cDtCotacao+"'"
cSQL += "    AND CTP_MOEDA = '"+cMoedaFat+"'"
aSQL := JurSQL(cSQL, {"CTP_TAXA"})
if !Empty( aSQL )
	nTaxa2 := aSQL[1][1]
Else
	nTaxa2 := 1
EndIf

//	IF JurIN(cTpCalc, {'1','2','3','4','5','6','7'})
If (cMoedaFat == cMoedaCond .And. cMoedaFat == cMoedaNac) .Or. (cMoedaFat == cMoedaCond)
	aRet[1] := nValor
	aRet[2] := nTaxa1
	aRet[3] := nTaxa2
Else
	IF cMoedaFat == cMoedaNac
		IF nTaxa1 > 0 .Or. !Empty(nTaxa1)
			aRet[1] := ROUND((nValor / nTaxa1),2)   //FAZER O ROUND DO RESULTADO PARA DUAS CASAS DECIMAIS
			aRet[2] := nTaxa1
			aRet[3] := 1
		Else
			cSemTaxa := '1'
			cErro    := STR0021 + cMoedaCond + STR0022 + cDtCotacao // "É necessário informar a cotação da moeda " e " na data "
		EndIF
	Else
		IF cMoedaCond == cMoedaNac
			IF nTaxa1 > 0 .Or. !Empty(nTaxa2)
				aRet[1] := ROUND((nValor * nTaxa2),2)   //FAZER O ROUND DO RESULTADO PARA DUAS CASAS DECIMAIS
				aRet[2] := nTaxa2
				aRet[3] := 1
			Else
				cSemTaxa := '1'
				cErro    := STR0021 + cMoedaCond + STR0022 + cDtCotacao // "É necessário informar a cotação da moeda " e " na data "
			EndIF
		Else
			IF (nTaxa1 > 0 .Or. !Empty(nTaxa1)) .And. (nTaxa2 > 0 .Or. !Empty(nTaxa1))
				aRet[1] := ROUND(((nValor * nTaxa1)/nTaxa2),2)   //FAZER O ROUND DO RESULTADO PARA DUAS CASAS DECIMAIS
				aRet[2] := nTaxa1
				aRet[3] := nTaxa2
			Else
				cSemTaxa := '1'
				cErro    := STR0021 + cMoedaCond + STR0022 + cDtCotacao // "É necessário informar a cotação da moeda " e " na data "
			EndIF
		EndIF
	EndIF
EndIF
//	Else
//		cSemTaxa := '1'
//	EndIF

IF cSemTaxa == '1'
	aRet[1] := nValor
	aRet[2] := 1
	aRet[3] := 1
EndIF

aRet[4] := cErro

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JCorrIndic
Função utilizada para corrigir um determinado valor quanto a tabela de indices.

@Param 	nValorBase	Valor a ser calculado, podendo ser nulo
@Param 	cDataBase		Data base do valor
@Param 	cDataVenc		Data de vencimento
@Param 	nPeriodic		Periodiciade que será calculado o valor
@Param 	nIndice			Código do indice(NW5)
@Param 	cTpRetorno	Tipo de retorno, sendo o valor calculado, ou a taxa do indice ("V", "I")

@Return Valor calculado, ou a taxa do indice

@author Felipe Bonvicini Conti
@since 12/04/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCorrIndic(nValorBase, cDataBase, cDataVenc, nPeriodic, cIndice, cTpRetorno)
Local nRet 			  := 0
Local fRet            := DEC_CREATE("0",12,11)
Local cErro           := ""
//Local nTaxa           := 0
Local fTaxa			  := DEC_CREATE("1",12,11)
//Local nTaxaIndice     := 0
Local fTaxaIndice     := DEC_CREATE("1",12,11)
Local cDataAux
Local cProxDtCor
Local aSql 			  := {}
//Local nTaxaCadas      := 0
Local fTaxaCadas      := DEC_CREATE("0",12,11)

Default nValorBase := 0
Default cDataBase  := Date()
Default cDataVenc  := Date()
Default nPeriodic  := 0
Default cIndice    := ""
Default cTpRetorno := "V"

cDataAux   := JurDtAdd( cDataBase, "M", 1 )
cProxDtCor := JurDtAdd( cDataBase, "M", nPeriodic )
cDataVenc  := JSToFormat(cDataVenc, "YYYYMM") + "01"

While JSToFormat(cDataAux,'YYYYMM') <= JSToFormat(cDataVenc,'YYYYMM')
	
	//	cQuery := "SELECT NW6_VALOR VALOR "
	cQuery := "SELECT NW6_PVALOR VALOR "
	cQuery += "  FROM "+RetSqlName("NW6")+" NW6 "+ CRLF
	cQuery += " WHERE NW6_FILIAL = '"+xFilial("NW6")+"' AND NW6.D_E_L_E_T_ = ' '"+ CRLF
	cQuery += "   AND NW6_CINDIC ='"+cIndice+"' "+ CRLF
	cQuery += "   AND NW6_DTINDI ='"+JSToFormat(JurDtAdd(cDataAux,"M", -1), "YYYYMM")+"01'"
	cQuery += "   AND NW6_VALOR IS NOT NULL"
	
	aSql := JurSQL(cQuery, "VALOR")
	If Empty(aSql)
		//  nTaxaCadas := 0
		fTaxaCadas := DEC_CREATE("0",12,11)
		If (JSToFormat(JurDtAdd(cDataAux,"M",-1),'yyyy-mm') < JSToFormat(JurDtAdd(Date(),"M",-1),'YYYY-MM'))
			cErro := STR0023 + Posicione('NW5',1,xFilial('NW5')+cIndice,'NW5_DESC')+ STR0024 + JSToFormat(JurDtAdd(cDataAux,"M",-1),'YYYY-MM')
			//"Não existe valor do índice " + cIndice + " cadastrado no Ano-Mês " + cDataAux
		EndIf
	Else
		// nTaxaCadas := aSql[1][1]
		fTaxaCadas := DEC_CREATE((StrTran((aSql[1][1]), ',', '.')),12,11)
	EndIF
	
	If JSToFormat(cDataAux,'YYYY-MM') == JSToFormat(cProxDtCor,'YYYY-MM')
		
		//  nTaxaIndice := nTaxa * (1 + (nTaxaCadas/100))
		fTaxaIndice := DEC_MUL((fTaxa),(DEC_ADD(DEC_CREATE("1",12,11),(DEC_DIV(fTaxaCadas,DEC_CREATE("100",12,11))))))
		cProxDtCor := JurDtAdd(cProxDtCor, "M", nPeriodic)
		
	Endif
	
	// nTaxa := nTaxa * (1 + (nTaxaCadas/100))
	fTaxa := DEC_MUL((fTaxa),(DEC_ADD(DEC_CREATE("1",12,11),(DEC_DIV(fTaxaCadas,DEC_CREATE("100",12,11))))))
	cDataAux := JurDtAdd(cDataAux,"M",1)
	
EndDo

Do Case
	Case cTpRetorno == "V"
		//	  nRet := nValorBase * nTaxaIndice
		fRet := DEC_RESCALE(DEC_MUL(DEC_CREATE(nValorBase,12,11),fTaxaIndice),8,0)
		nRet := Val(cValToChar(fRet))
	Case cTpRetorno == "I"
		//    nRet := nTaxa
		fRet := DEC_RESCALE(fTaxa,8,0)
		nRet := Val(cValToChar(fRet))
EndCase

If !Empty(cErro)
	JurMsgErro(cErro)
EndIF

Return nRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JCorrMoeda
Função utilizada para corrigir um determinado valor quanto a cotação da moeda 1 e moeda 2.

@Param 	nValorBase	Valor a ser calculado, podendo ser nulo
@Param 	cDataBase		Data base do valor
@Param 	cDataVenc		Data de vencimento
@Param 	cMoeda1			Código da Moeda 1
@Param 	cMoeda1			Código da Moeda 2

@Return Valor calculado, ou a taxa do indice

@author Felipe Bonvicini Conti
@since 14/04/10
@version 1.0
/*/
//-------------------------------------------------------------------
/*Function JCorrMoeda(nValorBase, cDataBase, cDataVenc, cMoeda1, cMoeda2)
Local nValorCorr := 0
Local nIndiceB := 0
Local nIndiceV := 0
Local nPerc := 0

nValorCorr := nValorBase;
If vpdData_Venc <= Date()

cQuery := 'select valor'
cQuery += '  into nIndiceB'
cQuery += '  from rcr.tabval_d'
cQuery += ' where cod_conv = vpcTabConv'
cQuery += '   and data = cDataBase-1'
aSql := JurSQL(cQuery, "VALOR")
If Empty(aSql)
nIndiceB := -1;
cErro := STR0023 + " na tabela " +vpcTabConv+ " na data de " + cDataBase
//"Não existe valor do índice " + Indice + " cadastrado no Ano-Mês " + CDataAux
EndIf
Else
nIndiceB := aSql[1][1]
EndIF

cQuery := ' select valor'
cQuery += '   into nIndiceV'
cQuery += '   from rcr.tabval_d'
cQuery += '  where cod_conv = vpcTabConv'
cQuery += '    and data = vpdData_Venc-1'
aSql := JurSQL(cQuery, "VALOR")
If Empty(aSql)
nIndiceV := -1;
cErro := STR0023 + " na tabela " +vpcTabConv+ " na data de " + cDataBase
//"Não existe valor do índice " + Indice + " cadastrado no Ano-Mês " + CDataAux
EndIf
Else
nIndiceV := aSql[1][1]
EndIF

If (nIndiceV <> -1) And (nIndiceB <> -1) Then
nPerc := (nIndiceV/nIndiceB);
nValorCorr := nPerc * nValorCorr;
If nValorCorr < 0 Then
nValorCorr := nValorBase;
EndIf;
EndIf;

EndIf;

Return nValorCorr
*/

//-------------------------------------------------------------------
/*/{Protheus.doc} JurSA6
Retorna a informação do banco, agência e conta para
o inicializador do browse

@Param 	cBanco		Código do banco
@Param 	cAgencia	Código da agencia
@Param 	cConta		Código da conta
@Param 	cRet		Campo de retorno

@author Juliana Iwayama Velho
@since 18/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSA6(cBanco,cAgencia,cConta,cRet)
Return Posicione("SA6",1,xFilial("SA6")+cBanco+cAgencia+cConta,cRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} JURINSIDIO
Função utilizada para incluir todos os idiomas nas telas de Tipo de
Despesas, Tipo de Atividade e Categoria de Participantes.

@author Felipe Bonvicini Conti
@since 22/09/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURADDIDIO(oGrid, cTable,nTab)
Local lRet      := .T.
Local aArea     := GetArea()
Local nQtdLnNR1 := JurQtdReg("NR1")
Default nTab    := 0

IF oGrid:GetModel():GetOperation() == OP_INCLUIR
	
	NR1->(dbSetOrder(1))
	
	NR1->(dbgotop())
	While !NR1->(EOF())
		If  cTable == "NR3" .or. nTab == 1
			lRet := oGrid:SetValue(cTable + "_CIDIOM", NR1->NR1_COD ) .And. oGrid:SetValue(cTable + "_DESCHO", "" )
		Else
			lRet := oGrid:SetValue(cTable+"_CIDIOM", NR1->NR1_COD ) .And. oGrid:SetValue(cTable+"_DESC", "" )
		EndIf
		
		If lRet
			nQtdLnNR1--
		Else
			Exit
		EndIf
		
		If nQtdLnNR1 > 0
			oGrid:AddLine()
		EndIf
		NR1->(dbSkip())
	EndDo
	
EndIf
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurVldDesc
Função utilizada para validar camos de descrição.

@param 	oGrid	Objeto Model
@param 	aCampos	Array com os campos a validar

@Return Valor lógico: .T. -> Todas as descrições estão OK    .F. -> Uma das descrições não está OK

@sample

lRet := JurVldDesc( oModelNR3, { "NR3_DESCHO", "NR3_DESCDE", "NR3_NARRAP" )

@author Felipe Bonvicini Conti
@since 25/09/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurVldDesc( oGrid, aCampos )

Local lRet      := .T.					//retorno da função
Local nLineOld	:= oGrid:nLine			//linha atual que a grid esta posicionada
Local nQtdLn    := oGrid:GetQtdLine()	//quantidade de linhas da grid
Local nLoop1							//contador do numero de linhas da grid
Local nLoop2							//contador do numero de campos passados
Local nQtdCp							//quantidade de campos passados
Local aCpoVal	:= {}					//array com os campos que não estao preenchidos
Local cStrCpos 	:= ""					//String com todos os campos que não foram preenchidos
Local cCampo  	:= ""					//String com o nome do campo posicionado no array

DEFAULT aCampos := {}

nQtdCp := len( aCampos )

if ! nQtdCp == 0 //Verifica se não foram passados campos para validação
	
	for nLoop1 := 1 to nQtdLn
		
		oGrid:GoLine( nLoop1 )
		
		for nLoop2 := 1 to nQtdCp
			
			//Carrega o nome do campo para validação
			cCampo := aCampos[ nLoop2 ]
			
			if ! oGrid:IsDeleted() .and. empty( FwFldGet( cCampo ) )
				
				//Verifica se ja existe o campo no array para não duplicar as descrições da mensagem
				//Guarda a descrição do campo para uso fora dos loops
				nAux := aScan( aCpoVal, { | _x| _x[ 1 ] == cCampo } )
				
				IIf( nAux == 0, aadd( aCpoVal, { cCampo, AvSX3( cCampo )[ 5 ] } ), NIL )
				
			EndIf
			
		next nLoop2
		
	next nLoop1
	
	//Verifica se foram encontrados campos sem preenchimento
	if ! empty( aCpoVal )
		
		lRet := .F.
		
		//Monta string com todos os campos não preenchidos
		for nLoop1 := 1 to len( aCpoVal )
			
			cStrCpos += aCpoVal[ nLoop1 ][ 2 ] + CRLF
			
		next nLoop1
		
		JurMsgErro( STR0027 + CRLF + cStrCpos ) // "É preciso incluir todas as descrições!"
		
	endif
	
else
	
	//Avisa o usuário em caso de erro na passagem de parametros
	//Retorna falso para a rotina chamadora caso o array de campos esteja vazio
	ApMsgInfo( STR0031 ) //"Erro nos parametros. Comunique a TOTVS."
	
	lRet := .F.
	
endif

//Retorna para a linha original da grid
oGrid:GoLine(nLineOld)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURSA1PG
Verifica se a consulta padrão de cliente filtrando pelo grupo ou
pelo cliente/loja pagador
Uso Geral.

@Return cRet	 		Comando para filtro

@sample
@#JURSA1PG()

@author Jacques Alves Xavier
@since 05/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSA1PG()
Local cRet := "@#@#"

If IsPesquisa()
	// Verificar se no processo usará o Grupo de vendas
	//	If !(Empty(M->NSZ_CCLIEN) .And. Empty(M->NSZ_LCLIEN))
	//		cRet := "@#SA1->A1_GRPVEN  == '"+M->NSZ_CCLIEN+"' .AND. NVE->NVE_LCLIEN == '"+M->NSZ_LCLIEN+"'@#"
	//	EndIF
	
Else
	If !(Empty(FWFldGet("NW2_CGRUPO")))
		cRet   := "@#SA1->A1_GRPVEN == '" + FWFldGet("NW2_CGRUPO") + "'@#"
	Else
		cRet   := "@#SA1->A1_COD == '" + FWFldGet("NW2_CCLIEN") + "' .AND. SA1->A1_LOJA == '" + FWFldGet("NW2_CLOJA") + "'@#"
	EndIf
EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURSUGCLI
Função utilizada no inicializador dos campos para sugestão de cliente
e loja
Uso Geral.

@Return cRet	 		Cliente ou Loja

@author Juliana Iwayama Velho
@since 21/12/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSGNUT()
Local cRet   := ''
Local cCampo := AllTrim(ReadVar())

If "NUT_CCLIEN" $ cCampo
	
	If !INCLUI
		If IsInCallStack('JURA070')
			cRet := FwFldGet("NVE_CCLIEN")
		ElseIf IsInCallStack('JURA096')
			cRet := FwFldGet("NT0_CCLIEN")
		Else
			cRet := ''
		EndIf
	Else
		If IsInCallStack('JURA096')
			cRet := FwFldGet("NT0_CCLIEN")
		Else
			cRet := ''
		EndIf
	EndIf
	
ElseIf "NUT_CLOJA" $ cCampo
	
	If !INCLUI
		If IsInCallStack('JURA070')
			cRet := FwFldGet("NVE_LCLIEN")
		ElseIf IsInCallStack('JURA096')
			cRet := FwFldGet("NT0_CLOJA")
		Else
			cRet := ''
		EndIf
	Else
		If IsInCallStack('JURA096')
			cRet := FwFldGet("NT0_CLOJA")
		Else
			cRet := ''
		EndIf
	EndIf
	
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurMarkALL
Marca Todos

@author Felipe Bonvicini Conti
@since 28/04/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurMarkALL(oBrowse, cTabela, cCampo, lMarcar )
Local aArea   := GetArea()
Local cFiltro := oBrowse:oBrowse:oFWFilter:GetExprADVPL()
Local bFiltro := { || }
Local cFilOld := ''
Local bFilOld := { || }
Local cMarca  := oBrowse:Mark()

If !Empty( cFiltro )
	
	cFiltOld := (cTabela)->( dbFilter() )
	bFiltOld := IIf( !Empty( cFiltOld ) , &( ' { || ' + AllTrim( cFiltOld ) + ' } ' ) , '' )
	
	bFiltro  := &( ' { || ' + cFiltro + ' } ' )
	
	(cTabela)->( dbSetFilter( bFiltro, cFiltro ) )
	
EndIf

(cTabela)->( dbGoTop() )

While !( (cTabela)->( EOF() ) )
	RecLock( cTabela, .F. )
	(cTabela)->&cCampo := IIf( lMarcar, cMarca, '  ' )
	MsUnLock()
	(cTabela)->( dbSkip() )
EndDo

If !Empty( cFiltro )
	
	(cTabela)->( dbClearFilter() )
	
	If !Empty( cFiltOld )
		(cTabela)->( dbSetFilter( bFiltOld, cFiltOld ) )
	EndIf
	
EndIf

RestArea( aArea )

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} JURS1SA1
Verifica se a consulta padrão de cliente filtrando pelo grupo
Uso Geral.


@Return cRet	 		Comando para filtro

/*/
//-------------------------------------------------------------------
Function JURS1SA1()
Local cRet := "@#SA1->A1_ATIVO == '1'@#"

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURS1JW
Verifica se a consulta padrão de cliente filtrando pelo grupo
Uso Geral.


@Return cRet	 		Comando para filtro

/*/
//-------------------------------------------------------------------
Function JURS1JW()
Local cRet := "@#@#"
If __CUSERID <> "000000"
	cTipoAj:=JurTpAsJr(__CUSERID,.F.)
	cTipoAj:=STRTRAN(cTipoAj,"'",,,)
	cRet := "@#SX5->X5_TABELA == 'JW' .AND. SX5->X5_CHAVE $ ('"+cTipoAj+"')@#"   
Else	                                                                                    
	cRet := "@#SX5->X5_TABELA == 'JW'@#"   
Endif	

Return cRet

//*****************************************************************************************************
Function SuperGetMv( cParametro , lHelp , cDefault , cFil )

Local cSvFilAnt		:= cFilAnt
Local xResultado	:= NIL
Local nX			:= 0.00

IF PCount() == 0.00
	
	__GetMV := NIL
	
Else
	
	DEFAULT __GetMV		:= {}
	DEFAULT cFil		:= cFilAnt
	
	cFilAnt	:= cFil
	
	nX := aScan( __GetMv , { |x| x[1] == cFilAnt .And. x[2] == cParametro } )
	IF nX > 0
		xResultado := __GetMv[ nX , 3 ]
	Else
		xResultado := GetMv( cParametro , lHelp , cDefault )
		aAdd( __GetMv , { cFilAnt , cParametro , xResultado } )
	EndIF
	
	cFilAnt := cSvFilAnt
	
EndIF

Return( xResultado )
                                                                                                
                                                                                                
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Mesano 	³ Autor ³ R.H				    ³ Data ³ 23.02.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna AnoMes de um campo data							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function MesAno( dData )
Return( AnoMes( dData ) )
                                                                                                
                                                                                                

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MsSomaMes ºAutor  ³Microsiga           º Data ³  16/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Soma meses em determinada data                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MsSomaMes( dGivenDate, nAddMonths, lMakeEOM)
// Baseada em FT_MADD da Nanfor
  LOCAL nAdjDay, dTemp, i
 
  IF(VALTYPE(dGivenDate) != 'D', dGivenDate := DATE(), )
  IF(VALTYPE(nAddMonths) != 'N', nAddMonths := 0, )
  IF(VALTYPE(lMakeEOM)   != 'L', lMakeEom := .F., )
 
  nAdjDay := DAY( dGivenDate ) - 1
 
  dTemp := dGivenDate - nAdjDay     // first of month
 
  /* Trabalha sempre com o primeiro dia dos meses.*/
  For i := 1 To Abs(nAddMonths)
      dTemp += If( nAddMonths > 0, 31, -1 )
      dTemp += 1 - DAY( dTemp )
  Next
 
  If lMakeEom
     dTemp += 31 - DAY( dTemp + 31 )
  Else
     dTemp := MIN( (dTemp + nAdjday), (dTemp += 31 - DAY( dTemp + 31 )))
  Endif
 
Return dTemp
                                                                                                
                                                                                                
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o		  ³AutoGrLog ³ Autor ³ Sandro 			³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o Log com a descricao do HELP.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AutoGrLog [ cExpr ] )			      			        	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ ExpC1 - Texto a ser gravado no arquivo.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AutoGRLog(cLogErro)
DEFAULT __cFileLog := CriaTrab(,.f.)+".LOG"

If ( Type("lMSErroAuto") == "L" )
	lMSErroAuto := .T.
EndIf

If ( Type( 'lAutoErrNoFile' ) == 'L' ) .And. ( lAutoErrNoFile )
    Aadd( __aErrAuto, cLogErro )
	Return
EndIf

If ! File(__cFileLog)
	If (nHandle2 := MSFCreate(__cFileLog,0)) == -1
		Return
	EndIf
Else
	If (nHandle2 := FOpen(__cFileLog,2)) == -1
		Return
	EndIf
EndIf
FSeek(nHandle2,0,2)
FWrite(nHandle2,cLogErro+chr(13)+chr(10))
FClose(nHandle2)    

If FunName() == "ATUVER"
	Aviso("Erro - Atuver",cLogErro,{"Ok"},3)
Endif
	
Return

Function Posit(cCpo)         
Local cRet                    
Local aArea :=GetArea()

do case
	Case cCpo == "NSZ_DCLIEN" 
		cRet := POSICIONE("SA1",1,xFilial("SA1")+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN,"A1_NOME")
	Case cCpo == "NSZ_DESCRI"
		cRet := POSICIONE("NS7",1,xFilial("NS7")+NSZ->NSZ_CESCRI,"NS7_NOME")
	Case cCpo == "NSZ_DAREAJ"
		cRet :=POSICIONE("NRB",1,xFilial("NRB")+NSZ->NSZ_CAREAJ,"NRB_DESC")
	Case cCpo == "NSZ_DSUBAR"
		cRet :=POSICIONE("NRL",1,xFilial("NRL")+NSZ->NSZ_CSUBAR,"NRL_DESC")
	Case cCpo == "NSZ_DRITO"
		cRet := POSICIONE("NQO",1,xFilial("NQO")+NSZ->NSZ_CRITO,"NQO_DESC")          
	Case cCpo == "NSZ_DOBJET"
		cRet := POSICIONE("NQ4",1,xFilial("NQ4")+NSZ->NSZ_COBJET,"NQ4_DESC")  
	Case cCpo == "NRO_DFASE"
		cRet := POSICIONE("NQG",1,xFilial("NQG")+NRO->NRO_CFASE,"NQG_DESC")	
	Case cCpo == "NQS_DSUGES"
		cRet := POSICIONE("NRO",1,xFilial("NRO")+NQS->NQS_CSUGES,"NRO_DESC")   
	Case cCpo == "NTB_DCLIEN"
		cRet := POSICIONE("SA1",1,xFilial("SA1")+NTB->NTB_CCLIEN+NTB->NTB_LOJACL,"A1_NOME")
	Case cCpo == "NRL_DAREA"
		cRet := POSICIONE("NRB",1,XFILIAL("NRB")+NRL->NRL_CAREA,"NRB_DESC")
	Case cCpo == "NQL_DESPEC
		cRet := POSICIONE("NQB",1,xFilial("NQB")+NQL->NQL_CESPEC,"NQB_DESC")
	Case cCpo == "NT4_DFASE"
  		cRet := POSICIONE("NQG",1,xFilial("NQG")+NT4->NT4_CFASE,"NQG_DESC")
	Case cCpo == "NT4_DATO"
  		cRet := POSICIONE("NRO",1,xFilial("NRO")+NT4->NT4_CATO,"NRO_DESC")
	Case cCpo == "NT4_DPERIT"
  		cRet := POSICIONE("NQL",1,xFilial("NQL")+NT4->NT4_CPERIT,"NQL_NOME")
	Case cCpo == "NT4_DPERES"
  		cRet := POSICIONE("NQB",1,XFILIAL("NQB")+NQL->NQL_CESPEC,"NQB_DESC")
	Case cCpo == "NT4_CCLIEN"
  		cRet := POSICIONE("NSZ",1,xFilial("NSZ")+NT4->NT4_CAJURI,"NSZ_CCLIEN")
	Case cCpo == "NTA_DTIPO"
  		cRet := POSICIONE("NQS",1,xFilial("NQS")+NTA->NTA_CTIPO,"NQS_DESC")
	Case cCpo == "NTA_DPREPO"
  		cRet := POSICIONE("NQM",1,xFilial("NQM")+NTA->NTA_CPREPO,"NQM_DESC")
	Case cCpo == "NTA_DADVCR"
  		cRet := POSICIONE("SU5",1,XFILIAL("SU5")+NTA->NTA_CADVCR,"U5_CONTAT")
	Case cCpo == "NTA_DRESUL"
  		cRet := POSICIONE("NQN",1,xFilial("NQN")+NTA->NTA_CRESUL,"NQN_DESC")
	Case cCpo == "NTA_DATO"
  		cRet := POSICIONE("NRO",1,xFilial("NRO")+NTA->NTA_CATO,"NRO_DESC")
	Case cCpo == "NTA_DFASE"
  		cRet := POSICIONE("NQG",1,xFilial("NQG")+NTA->NTA_CFASE,"NQG_DESC")
	Case cCpo == "NTA_CCLIEN"
  		cRet := POSICIONE("NSZ",1,XFILIAL("NSZ")+NTA->NTA_CAJURI,"NSZ_CCLIEN")
	Case cCpo == "NT4_DASSIS"
  		cRet := POSICIONE("NQL",1,XFILIAL("NQL")+NT4->NT4_CASSIS,"NQL_NOME")
	Case cCpo == "NT4_DASTES"
  		cRet := POSICIONE("NQB",1,XFILIAL("NQB")+NQL->NQL_CESPEC,"NQB_DESC")
	Case cCpo == "NSY_DPEVLR"
  		cRet := POSICIONE("NSP",1,xFilial("NSP")+NSY->NSY_CPEVLR,"NSP_DESC")
	Case cCpo == "NSY_DDECPE"
  		cRet := POSICIONE("NQQ",1,xFilial("NQQ")+NSY->NSY_CDECPE,"NQQ_DESC")
	Case cCpo == "NSY_DENVOL"
  		cRet := POSICIONE("NT9",1,xFilial("NT9")+NSY->NSY_CENVOL,"NT9_NOME")
	Case cCpo == "NRT_DTIPOF"
  		cRet := POSICIONE("NQS",1,xFilial("NQS")+NRT->NRT_CTIPOF,"NQS_DESC")
	Case cCpo == "NRT_DPREPO"
  		cRet := POSICIONE("NQM",1,xFilial("NQM")+NRT->NRT_CPREPO,"NQM_DESC")
	Case cCpo == "NRT_DADVGC"
  		cRet := POSICIONE("SU5",1,XFILIAL("SU5")+NRT->NRT_CADVGC,"U5_CONTAT")
	Case cCpo == "NRT_DRESUL"
  		cRet := POSICIONE("NQN",1,xFilial("NQN")+NRT->NRT_CRESUL,"NQN_DESC")
	Case cCpo == "NRT_DSUATO"
  		cRet := POSICIONE("NRO",1,xFilial("NRO")+NRT->NRT_CSUATO,"NRO_DESC")
	Case cCpo == "NRT_DFASE"
  		cRet := POSICIONE("NQG",1,xFilial("NQG")+NRT->NRT_CFASE,"NQG_DESC")
	Case cCpo == "NT2_DTPGAR"
  		cRet := POSICIONE("NQW",1,xFilial("NQW")+NT2->NT2_CTPGAR,"NQW_DESC")
	Case cCpo == "NT2_DENVOL"
  		cRet := POSICIONE("NT9",1,xFilial("NT9")+NT2->NT2_CENVOL,"NT9_NOME")
	Case cCpo == "NT2_CCLIEN"
  		cRet := POSICIONE("NSZ",1,XFILIAL("NSZ")+NT2->NT2_CAJURI,"NSZ_CCLIEN")
	Case cCpo == "NT3_DTPDES"
  		cRet := POSICIONE("NSR",1,xFilial("NSR")+NT3->NT3_CTPDES,"NSR_DESC")
	Case cCpo == "NSZ_DPART1"
		cRet := POSICIONE("RD0",1,xFilial("RD0")+NSZ->NSZ_CPART1,"RD0_NOME")

RestArea(aArea)		

EndCase		
	
Return cRet
