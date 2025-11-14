#DEFINE CRLF chr(13) + chr(10)
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
ModelDef - MVC

@author    Lucas Nonato
@version   1.xx
@since     19/08/2016
/*/
//------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB4P := FWFormStruct( 1, 'B4P', /*bAvalCampo*/, /*lViewUsado*/ )
	Local oModel
	
	//--< DADOS DA GUIA >---
	oModel := MPFormModel():New( 'Monitoramento' )
	oModel:AddFields( 'MODEL_B4P',,oStruB4P )	
	
	oModel:SetDescription( "Monitoramento Erros TISS" )
	oModel:GetModel( 'MODEL_B4P' ):SetDescription( ".:: Monitoramento TISS ::." ) 
	oModel:SetPrimaryKey( { "B4P_FILIAL","B4P_CMPLOT","B4P_NUMLOT","B4P_CPFCNP","B4P_NMGOPE","B4P_NMGPRE" } )
return oModel

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
ViewDef - MVC

@author    Lucas Nonato
@version   1.xx
@since     19/08/2016
/*/
//------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oView	:= Nil
	Local oModel	:= FWLoadModel( 'PLSM270B4P' )
	
	oView := FWFormView():New()
	oView:SetModel( oModel )
return oView

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} procCriticas
Preenchimento e gravacao dos dados do Monitoramento TISS (tabela B4P)
@author    Lucas Nonato
@since     24/08/2016
/*/
//------------------------------------------------------------------------------------------
Function procCriticas(aLote, cCampo, cNvErro, cCodErro, cAliasCri, cNumGui, cCodPad, cCodPro, cGrupo)
Local aCampos		:= {}
Local aCampB4N		:= {}
Local aCampB4O		:= {}
Local aCampB4M		:= {}
Local cDescErro		:= ""
Local lRet			:= .T.
Local cSusep		:= ""
Local cGuiPre		:= ""

DEFAULT aLote		:= {}
DEFAULT cCampo		:= ""
DEFAULT cNvErro		:= ""
DEFAULT cCodErro	:= ""
DEFAULT cAliasCri	:= ""
DEFAULT cNumGui		:= ""
DEFAULT cCodPad		:= ""
DEFAULT cCodPro		:= ""
DEFAULT cAliasCri	:= ""
DEFAULT cGrupo		:= ""

BTQ->(dbSetOrder(1))//BTQ_FILIAL, BTQ_CODTAB, BTQ_CDTERM
B4P->(dbSetOrder(1))//B4P_FILIAL, B4P_SUSEP, B4P_CMPLOT, B4P_NUMLOT, B4P_NMGOPE, B4P_CODPAD, B4P_CODPRO, R_E_C_D_E_L_
B4O->(dbSetOrder(5)) // B4O_FILIAL, B4O_SUSEP, B4O_CMPLOT, B4O_NUMLOT, B4O_NMGOPE, B4O_CODGRU, B4O_CODTAB, B4O_CODPRO 
BTQ->(MsSeek(xFilial("BTQ")+'38'+ cCodErro))
cDescErro := AllTrim(BTQ->BTQ_DESTER)

if( allTrim( cCodErro ) == "1308" )
	BA0->( dbSetOrder( 1 ) )	// BA0_FILIAL, BA0_CODIDE, BA0_CODINT
	BA0->( dbSeek( xFilial( "BA0" ) + allTrim( __aRet[ 1 ] ) ) )
	cSusep := BA0->BA0_SUSEP
	cGuiPre	:= ""
else
	cSusep	:= ( cAliasCri )->B4N_SUSEP
	cGuiPre	:= ( cAliasCri )->B4N_NMGPRE
endIf

If !B4P->(dbSeek(xFilial('B4P') + cSusep + aLote[ 2 ] + aLote[ 1 ]	 + cNumGui + cCodPad + cCodPro))
	aadd( aCampos,{ "B4P_FILIAL", 	xFilial('B4P')			} ) //Filial 
	aadd( aCampos,{ "B4P_CDCMGU", 	cCampo					} ) //Campo Guia 
	aadd( aCampos,{ "B4P_CDCMER", 	cCodErro				} ) //Cod Erro 
	aadd( aCampos,{ "B4P_DESERR", 	cDescErro				} ) //Desc Erro 
	aadd( aCampos,{ "B4P_NIVERR", 	cNvErro					} ) //Nivel Erro
	aadd( aCampos,{ "B4P_SUSEP ", 	cSusep					} ) //Reg Ans
	aadd( aCampos,{ "B4P_CMPLOT", 	aLote[2]				} ) //Competencia do Lote 
	aadd( aCampos,{ "B4P_NUMLOT", 	aLote[1]				} ) //Num Lote 
	aadd( aCampos,{ "B4P_NMGOPE", 	(cAliasCri)->B4N_NMGOPE	} ) //Num Guia Operadora 
	aadd( aCampos,{ "B4P_NMGPRE", 	cGuiPre					} ) //Num Guia Prestador 
	aadd( aCampos,{ "B4P_CODPRO", 	cCodPro					} ) //Cod Tabela
	aadd( aCampos,{ "B4P_CODPAD", 	cCodPad					} ) //Cod Procedimento
	aadd( aCampos,{ "B4P_ORIERR", 	'1'						} ) //Origem do Erro 1-PLS;2-Retorno;3-Qualidade
	
	lRet := gravaMonit( 3,aCampos,'MODEL_B4P','PLSM270B4P' )
	If lRet
		If B4M->(dbSeek(xFilial('B4M') +  cSusep + aLote[2] + aLote[1] )) 
			aAdd( aCampB4M,{ "B4M_STATUS",	'2' } )	// Status
			lRet := gravaMonit( 4,aCampB4M,'MODEL_B4M','PLSM270' )
			If B4N->(dbSeek(xFilial('B4N') +  cSusep + aLote[2] + aLote[1] + cNumGui)) 
				aAdd( aCampB4N,{ "B4N_STATUS",	'2' } )	// Status
				lRet := gravaMonit( 4,aCampB4N,'MODEL_B4N','PLSM270B4N' )
					If !Empty(cCodPro) .And. B4O->(dbSeek(xFilial('B4O') +  cSusep + aLote[2] + aLote[1] + cNumGui + cGrupo + cCodPad + AllTrim(cCodPro) )) 
						aAdd( aCampB4O,{ "B4O_STATUS",	'2' } )	// Status
						lRet := gravaMonit( 4,aCampB4O,'MODEL_B4O','PLSM270B4O' )
					EndIf
			EndIf
		EndIf
	EndIf
EndIf	
Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} procValida

@author    Lucas Nonato
@since     18/08/2016
/*/
//------------------------------------------------------------------------------------------
Function procValida(aLote)
Local cAliasCri	:= GetNextAlias()
DEFAULT aLote := {}

BeginSql Alias cAliasCri
	
	SELECT 
	
	B4N_NMGOPE, B4N_CODRDA, Count(*) 
	
	FROM 
	
	%table:B4N% B4N 	/*Guias*/
	
	WHERE
	
	B4N_FILIAL = %xfilial:B4N% AND
	B4N_NUMLOT = %exp:aLote[1]% AND
	B4N_CMPLOT = %exp:aLote[2]% AND
	B4N.%notDel% 		
	
	GROUP BY B4N_NMGOPE, B4N_CODRDA
	HAVING Count(*) > 1	
		
EndSql

//Pergunta respondida pela ANS em caso de guias iguais com prestadores diferentes
//Como devemos proceder no caso de divisão de remuneração em arquivo de SADT? Por exemplo: foi realizada uma ultrassonografia onde, conforme padrão TISS, foi lançada uma participação 12 - Clínico. Neste caso, parte do pagamento ocorre para o médico e parte para a clínica, mas a guia é a mesma.
//Resp: Como os prestadores são distintos, a chave do monitoramento já separa.

// GUIA JÁ APRESENTADA
( cAliasCri )->( dbGoTop() )
While ( ( cAliasCri )->( !eof() ) )
	procCriticas( aLote,"","G","1308",cAliasCri,( cAliasCri )->B4N_NMGOPE )
	( cAliasCri )->( dbSkip() )
EndDo

VldConsulta(aLote)
VldGuiaB4N(aLote)
VldItemB4O(aLote)

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} existeBTQ
Pesquisa na tabela de terminologias
@author    Lucas Nonato
@since     26/08/2016
/*/
//------------------------------------------------------------------------------------------
Function existeBTQ(cCdTerm, cCodPro)
Local lAchou := .F.

BTQ->(dbSetOrder(1))//BTQ_FILIAL, BTQ_CODTAB, BTQ_CDTERM

If BTQ->(dbSeek(xFilial("BTQ")+cCdTerm+Alltrim(cCodPro)))
	lAchou := .T.
Endif

Return lAchou

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VldGuiaB4N
Valida os itens gravados da guia
@author    Lucas Nonato
@since     26/08/2016
/*/
//------------------------------------------------------------------------------------------
Static Function VldGuiaB4N(aLote)

Local cAliasB4N	:= GetNextAlias()
Local cDebug		:= ""
BeginSql Alias cAliasB4N
	
	SELECT 
	
	B4N_MOTSAI, B4N_NUMCNS, B4N_TIPADM, B4N_NMGOPE, B4N_NMGPRE, B4N_NUMLOT, B4N_VLTGUI, B4N_DTPRGU, B4N_MOTSAI, B4N_DATNAS, B4N_SUSEP
	
	FROM
	%table:B4N% B4N 	/*Guias*/				
	WHERE
	B4N_FILIAL = %xfilial:B4N% 	AND
	B4N_NUMLOT = %exp:aLote[1]% AND
	B4N_CMPLOT = %exp:aLote[2]% AND		
	B4N.%notDel% 					
		
EndSql

cDebug := GetLastQuery()[2]	//Para debugar a query



//--< Guia - B4N >--
While !(cAliasB4N)->(EOF())
	//NÚMERO DO CARTÃO NACIONAL DE SAÚDE INVÁLIDO
	If !Empty((cAliasB4N)->B4N_NUMCNS ) .And. !HS_VldCns((cAliasB4N)->B4N_NUMCNS )
		procCriticas(aLote, "016", "G", "1002",cAliasB4N,( cAliasB4N )->B4N_NMGOPE)
	EndIf
	
	
	
	// CARÁTER DE ATENDIMENTO INVÁLIDO
	If !Empty((cAliasB4N)->B4N_TIPADM) .And. !((cAliasB4N)->B4N_TIPADM) $ '1#2#E#U'
		procCriticas(aLote, "038", "G", "5031",cAliasB4N,( cAliasB4N )->B4N_NMGOPE)
	EndIf
	
	// NÚMERO DO LOTE NÃO INFORMADO
	If Empty((cAliasB4N)->B4N_NUMLOT)
		procCriticas(aLote, "002", "G", "5047",cAliasB4N,( cAliasB4N )->B4N_NMGOPE)
	EndIf
	
	// VALOR TOTAL MENOR QUE ZERO NA GUIA
	If (cAliasB4N)->B4N_VLTGUI < 0 
		procCriticas(aLote, "050", "G", "5049",cAliasB4N,( cAliasB4N )->B4N_NMGOPE)
	EndIf
	
	// NÚMERO DA GUIA INVÁLIDO
	If Len((cAliasB4N)->B4N_NMGOPE) <> 20
		procCriticas(aLote, "024", "G", "1307",cAliasB4N,( cAliasB4N )->B4N_NMGOPE)
	EndIf
	
	// DATA DE NASCIMENTO DO BENEFICIÁRIO INVÁLIDA
	If STOD((cAliasB4N)->B4N_DATNAS ) == STOD("")
		procCriticas(aLote, "018", "G", "5048",cAliasB4N,( cAliasB4N )->B4N_NMGOPE)
	EndIf
	
	// MOTIVO DE ENCERRAMENTO INVÁLIDO
	If !Empty((cAliasB4N)->B4N_MOTSAI ) .And. !existeBTQ('39', (cAliasB4N)->B4N_MOTSAI)
		procCriticas(aLote, "049", "G", "5033",cAliasB4N,( cAliasB4N )->B4N_NMGOPE)
	EndIf
	
	// COMPETÊNCIA NÃO ESTÁ LIBERADA PARA ENVIO DE DADOS
	If !Empty((cAliasB4N)->B4N_DTPRGU ) .And. Month(STOD((cAliasB4N)->B4N_DTPRGU)) > Month(Date()) .And. year(STOD((cAliasB4N)->B4N_DTPRGU)) > year(Date())
		procCriticas(aLote, "003", "G", "5023",cAliasB4N,( cAliasB4N )->B4N_NMGOPE)
	EndIf
	( cAliasB4N )->(dbSkip())
EndDo
( cAliasB4N )->( dbCloseArea() )

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VldItemB4O
Valida os procedimentos das guias
@author    Lucas Nonato
@since     26/08/2016
/*/
//------------------------------------------------------------------------------------------
Static Function VldItemB4O(aLote)

Local cAliasB4O	:= GetNextAlias()
Local cDebug		:= ""

BeginSql Alias cAliasB4O
	
	SELECT 
	
	B4O_CPFCNP, B4N_NMGOPE, B4O_CODPRO, B4O_CODTAB, B4O_CODGRU, B4O_CDDENT, B4O_CBOS, B4O_QTDINF, B4N_TPEVAT,
	B4O_DIAUTI, B4O_DATSOL, B4O_QTDPAG, B4O_VLPGPR, B4N_SUSEP, B4N_NMGPRE, B4O_STATUS, B4O_NMGOPE, B4O_CODTAB, B4O_CODPRO 
	
	FROM
	%table:B4N% B4N, 	/*Guias*/
	%table:B4O% B4O	/*Itens*/	
				
	WHERE
	B4N_FILIAL = %xfilial:B4N% 	AND
	B4N_NUMLOT = %exp:aLote[1]% AND
	B4N_CMPLOT = %exp:aLote[2]% AND		
	B4N_FILIAL = B4O_FILIAL 		AND
	B4N_SUSEP  = B4O_SUSEP 		AND
	B4N_NUMLOT = B4O_NUMLOT 		AND
	B4N_CMPLOT = B4O_CMPLOT 		AND
	B4N_NMGOPE = B4O_NMGOPE		AND
	B4N.%notDel% 					AND
	B4O.%notDel%				
		
EndSql

cDebug := GetLastQuery()[2]		//Para debugar a query

//--< Itens - B4O >--
While !(cAliasB4O)->(EOF())
	//CPF / CNPJ INVÁLIDO
	If !Empty((cAliasB4O)->B4O_CPFCNP ) .And. !CGC((cAliasB4O)->B4O_CPFCNP )
		procCriticas(aLote, "090", "E", "1206",cAliasB4O,( cAliasB4O )->B4N_NMGOPE,( cAliasB4O )-> B4O_CODTAB,( cAliasB4O )-> B4O_CODPRO, (cAliasB4O)->B4O_CODGRU) 
	EndIf
	
	// PACOTE
	If (cAliasB4O)->B4O_CODTAB $ "90#98" 
		VldPacote(aLote, cAliasB4O)
			
	Else
		// CÓDIGO DO DENTE INVÁLIDO
		If !Empty((cAliasB4O)->B4O_CDDENT ) .And. !existeBTQ('28', (cAliasB4O)->B4O_CDDENT)
			procCriticas(aLote, "069", "E", "5037",cAliasB4O,( cAliasB4O )->B4N_NMGOPE,( cAliasB4O )-> B4O_CODTAB,( cAliasB4O )-> B4O_CODPRO, (cAliasB4O)->B4O_CODGRU)
		EndIf
		//CBO (ESPECIALIDADE) INVÁLIDO
		BAQ->(	dbSetOrder(4)) // BAQ_FILIAL, BAQ_CODINT, BAQ_CBOS
		If !BAQ->(dbSeek(xFilial("BAQ") + __aRet[1] +(cAliasB4O)->B4O_CBOS))
			procCriticas(aLote, "", "E", "1213",cAliasB4O,( cAliasB4O )->B4N_NMGOPE,( cAliasB4O )-> B4O_CODTAB,( cAliasB4O )-> B4O_CODPRO, (cAliasB4O)->B4O_CODGRU)
		EndIf
		
		//PROCEDIMENTO INVÁLIDO
		If (cAliasB4O)->B4O_STATUS == '2'
			procCriticas(aLote, "066", "E", "1801",cAliasB4O,( cAliasB4O )->B4N_NMGOPE,( cAliasB4O )-> B4O_CODTAB,( cAliasB4O )-> B4O_CODPRO, (cAliasB4O)->B4O_CODGRU)
		EndIf
		
		//QUANTIDADE DE PROCEDIMENTO DEVE SER MAIOR QUE ZERO
		//If Empty((cAliasB4O)->B4O_QTDINF) .Or. (cAliasB4O)->B4O_QTDINF <= 0 
		//	procCriticas(aLote, "070", "E", "1806",cAliasB4O,( cAliasB4O )->B4N_NMGOPE,( cAliasB4O )-> B4O_CODTAB,( cAliasB4O )-> B4O_CODPRO, (cAliasB4O)->B4O_CODGRU)
		//EndIf
		
		//QUANTIDADE DE DIÁRIAS DEVE SER MAIOR QUE ZERO  
		If (cAliasB4O)->B4N_TPEVAT == '3' .And. (Empty((cAliasB4O)->B4O_DIAUTI) .Or. Val((cAliasB4O)->B4O_DIAUTI) <= 0)
			procCriticas(aLote, "070", "E", "1905",cAliasB4O,( cAliasB4O )->B4N_NMGOPE,( cAliasB4O )-> B4O_CODTAB,( cAliasB4O )-> B4O_CODPRO, (cAliasB4O)->B4O_CODGRU)
		EndIf 
		
		//CÓDIGO DO GRUPO DO PROCEDIMENTO INVÁLIDO
		If !existeBTQ('63', (cAliasB4O)->B4O_CODGRU )
			procCriticas(aLote, "107", "E", "5036",cAliasB4O,( cAliasB4O )->B4N_NMGOPE,( cAliasB4O )-> B4O_CODTAB,( cAliasB4O )-> B4O_CODPRO, (cAliasB4O)->B4O_CODGRU)
		EndIf
		
		//CODIFICAÇÃO INCORRETA/INADEQUADA DO PROCEDIMENTO.
		If !existeBTQ('64', (cAliasB4O)->B4O_CODPRO) .And. !existeBTQ('00', (cAliasB4O)->B4O_CODPRO)
			procCriticas(aLote, "066", "E", "2601",cAliasB4O,( cAliasB4O )->B4N_NMGOPE,( cAliasB4O )-> B4O_CODTAB,( cAliasB4O )-> B4O_CODPRO, (cAliasB4O)->B4O_CODGRU)
		EndIf
		
		// DATA PREENCHIDA INCORRETAMENTE
		/*If Empty((cAliasB4O)->B4O_DATSOL) .Or. STOD((cAliasB4O)->B4O_DATSOL ) == STOD("")
			procCriticas(aLote, "027", "E", "1323",cAliasB4O,( cAliasB4O )->B4N_NMGOPE,( cAliasB4O )-> B4O_CODTAB,( cAliasB4O )-> B4O_CODPRO, (cAliasB4O)->B4O_CODGRU)
		EndIf*/
		
		// QUANTIDADE NÃO INFORMADA
		If Empty((cAliasB4O)->B4O_QTDPAG) .Or. (cAliasB4O)->B4O_QTDPAG <= 0 
			procCriticas(aLote, "070", "E", "5041",cAliasB4O,( cAliasB4O )->B4N_NMGOPE,( cAliasB4O )-> B4O_CODTAB,( cAliasB4O )-> B4O_CODPRO, (cAliasB4O)->B4O_CODGRU)
		EndIf
		 
		// VALOR NÃO INFORMADO
		If (cAliasB4O)->B4O_VLPGPR <= 0 
			procCriticas(aLote, "059", "E", "5034",cAliasB4O,( cAliasB4O )->B4N_NMGOPE,( cAliasB4O )-> B4O_CODTAB,( cAliasB4O )-> B4O_CODPRO, (cAliasB4O)->B4O_CODGRU)
		EndIf
		
		// VALOR DEVE SER MAIOR QUE ZERO
		If (cAliasB4O)->B4O_VLPGPR <= 0 
			procCriticas(aLote, "059", "E", "5040",cAliasB4O,( cAliasB4O )->B4N_NMGOPE,( cAliasB4O )-> B4O_CODTAB,( cAliasB4O )-> B4O_CODPRO, (cAliasB4O)->B4O_CODGRU)
		EndIf
		
	EndIf
	( cAliasB4O )->(dbSkip())
EndDo

( cAliasB4O )->( dbCloseArea() )

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VldB4OxB4N
Valida se o valor da somatória dos procedimentos é igual ao valor da guia
@author    Lucas Nonato
@since     29/08/2016
/*/
//------------------------------------------------------------------------------------------
Static Function VldB4OxB4N(aLote, cNumGui, cVlr)
Local cAliasSoma	:= GetNextAlias()
Local cDebug		:= ""

BeginSql Alias cAliasSoma
	
	SELECT
	
  	SUM(B4O_VLPGPR) SOMA 	
  	
  	FROM
  	
	%table:B4N% B4N, 	/*Guias*/
	%table:B4O% B4O	/*Itens*/					
	WHERE
	B4N_FILIAL = %xfilial:B4N% 	AND
	B4N_NUMLOT = %exp:aLote[1]% AND
	B4N_CMPLOT = %exp:aLote[2]% AND		
	B4N_FILIAL = B4O_FILIAL 		AND
	B4N_NMGOPE = %exp:cNumGui%	AND
	B4N_SUSEP  = B4O_SUSEP 		AND
	B4N_NUMLOT = B4O_NUMLOT 		AND
	B4N_CMPLOT = B4O_CMPLOT 		AND
	B4N_NMGOPE = B4O_NMGOPE		AND
	B4N.%notDel% 					AND
	B4O.%notDel%							
		
EndSql

cDebug := GetLastQuery()[2]	//Para debugar a query

//--< Guia - B4N >--
If (cAliasSoma)->SOMA <> cVlr
	//VALOR INFORMADO DA GUIA DIFERENTE DO SOMATÓRIO DO VALOR INFORMADO DOS ITENS
	procCriticas(aLote, 'G', "050", "5042",cAliasSoma,( cAliasSoma )->B4N_NMGOPE)
		
	//--< Item - B4O >--
	If Val(cAliasSoma->(SOMA)) <  Val(cVlr) 
		//VALOR APRESENTADO A MAIOR
		procCriticas(aLote, 'G', "050", "1705",cAliasSoma,( cAliasSoma )->B4N_NMGOPE)
	ElseIf Val(cAliasSoma->(SOMA)) >  Val(cVlr) 
		//VALOR APRESENTADO A MENOR
		procCriticas(aLote, 'G', "050", "1706",cAliasSoma,( cAliasSoma )->B4N_NMGOPE)		
	EndIf
EndIf
( cAliasSoma )->( dbCloseArea() )

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VldConsulta
Verifica se a consulta tem apenas um procedimento
@author    Lucas Nonato
@since     29/08/2016
/*/
//------------------------------------------------------------------------------------------
Static Function VldConsulta(aLote)
Local cAliasC	:= GetNextAlias()
Local cDebug	:= ""

BeginSql Alias cAliasC
	
	SELECT
	
  	B4N_NMGOPE
  	
  	FROM
  	
	%table:B4N% B4N, 	/*Guias*/
	%table:B4O% B4O	/*Itens*/					
	WHERE
	B4N_FILIAL = %xfilial:B4N% 	AND
	B4N_NUMLOT = %exp:aLote[1]% AND
	B4N_CMPLOT = %exp:aLote[2]% AND		
	B4N_FILIAL = B4O_FILIAL 		AND
	B4N_TPEVAT = %exp:'01'%		AND
	B4N_SUSEP  = B4O_SUSEP 		AND
	B4N_NUMLOT = B4O_NUMLOT 		AND
	B4N_CMPLOT = B4O_CMPLOT 		AND
	B4N_NMGOPE = B4O_NMGOPE		AND
	B4N.%notDel% 					AND
	B4O.%notDel%							
		
EndSql

cDebug := GetLastQuery()[2]	//Para debugar a query

// GUIA DE CONSULTA COM MAIS DE UM PROCEDIMENTO
While (( cAliasC )->( !eof() ) )
	procCriticas(aLote, 'G', "", "5057",cAliasC,( cAliasC )->B4N_NMGOPE)
EndDo

( cAliasC )->( dbCloseArea() )
Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VldPacote
Verifica se a consulta tem apenas um procedimento
@author    Lucas Nonato
@since     29/08/2016
/*/
//------------------------------------------------------------------------------------------
Static Function VldPacote(aLote, cAliasB4O)
Local cAliasP	:= GetNextAlias()

BeginSql Alias cAliasP
	
	SELECT
	
  	SUM(B4U_VALFIX) SOMA
  	
  	FROM
  	
	%table:B4U% B4U
				
	WHERE
	B4U_FILIAL = %xfilial:B4U% 	AND
	B4U_NUMLOT = %exp:aLote[1]% AND
	B4U_CMPLOT = %exp:aLote[2]% AND		
	B4U_NMGOPE = %exp:(cAliasB4O)->B4O_NMGOPE% AND
	B4U_CDTBPC = %exp:(cAliasB4O)->B4O_CODTAB% AND
	B4U_CDPRPC = %exp:(cAliasB4O)->B4O_CODPRO% AND
	B4U.%notDel%							
		
EndSql

// VALOR DO PACOTE SUPERIOR AO VALOR DOS ITENS
If (cAliasP)->SOMA > (cAliasB4O)->B4O_VLPGPR
	procCriticas(aLote, "", 'P', "2805",cAliasB4O,( cAliasB4O )->B4N_NMGOPE,(cAliasB4O)->B4O_CODTAB, (cAliasB4O)->B4O_CODPRO )

// VALOR TOTAL DO PACOTE DIFERENTE DO VALOR PROCESSADO
ElseIF (cAliasP)->SOMA <> (cAliasB4O)->B4O_VLPGPR
	procCriticas(aLote, "", 'P', "2804",cAliasB4O,( cAliasB4O )->B4N_NMGOPE,(cAliasB4O)->B4O_CODTAB, (cAliasB4O)->B4O_CODPRO )
	
EndIf

( cAliasP )->( dbCloseArea() )
Return