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
	Local oStruB4O := FWFormStruct( 1, 'B4O', /*bAvalCampo*/, /*lViewUsado*/ )
	Local oModel
	
	//--< DADOS DA GUIA >---
	oModel := MPFormModel():New( 'Monitoramento' )
	oModel:AddFields( 'MODEL_B4O',,oStruB4O )	
	oModel:SetDescription( "Monitoramento Itens TISS" )
	oModel:GetModel( 'MODEL_B4O' ):SetDescription( ".:: Monitoramento TISS ::." ) 
	oModel:SetPrimaryKey( { "B4O_FILIAL","B4O_SUSEP","B4O_CMPLOT","B4O_NUMLOT","B4O_NMGOPE","B4O_CODGRU","B4O_CODTAB","B4O_CODPRO","B4O_CODRDA" } )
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
	Local oView		:= Nil
	Local oModel	:= FWLoadModel( 'PLSM270B4O' )
	
	oView := FWFormView():New()
	oView:SetModel( oModel )
return oView

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
MenuDef - MVC

@author    Lucas Nonato
@since     02/09/2016
/*/
//------------------------------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}
	
	ADD OPTION aRotina Title 'Ver Pacote'		Action 'StaticCall(PLSM270B4O,PLDLGPAC)'	OPERATION MODEL_OPERATION_VIEW ACCESS 0

return aRotina

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PL270B4O
Preenchimento e gravacao dos dados do Monitoramento TISS (tabela B4O)

@param		[cAlias], lógico, Alias gerado pela query na função carregaDados
@param		[aRDA], array, Array com os dados da RDA.
@param		[aUsuario], array, Array com os dados do Usuário.	
@param		[aLote], array, Array com os dados do Lote que está sendo gerado, faz a relação com as tabelas B4N e B4M.
@author    Lucas Nonato
@since     18/08/2016
/*/
//------------------------------------------------------------------------------------------
Function PL270B4O(cAlias, aRDA, aUsuario, aLote, lAtuProc, cAliasGui, dDTPRGU)

Local aCampos		:= {}
Local aCmpB4N		:= {}
Local aPacote		:= {}
Local aProced		:= {}
Local cCnpjFor		:= ""
Local cGrupo		:= ""
Local cSusep		:= ""
Local cTpDia		:= ""
Local cNumGui		:= ""
Local cStatus		:= '1'
Local cNumGuiPre	:= ""
Local cTipCon		:= ""
Local cChave		:= ""
Local cCodRDA		:= ""
Local cCBOS			:= ""
Local cDente		:= ""
Local cFace			:= ""
Local cRegiao		:= ""
Local dDtInFt		:= SToD("  /  /   ")
Local dDtAut		:= SToD("  /  /   ")
Local dDtSol		:= SToD("  /  /   ") 
Local dDtFiFt		:= SToD("  /  /   ") 
Local dDtRea		:= SToD("  /  /   ") 
Local nTotForn		:= 0
Local nVlrTbProp	:= 0
Local lPacote		:= .F.
Local lRet			:= .T.
Local lOdonto		:= GetNewPar("MV_PLATIOD","0") == "1"
Local lPagoDps		:= cAliasGui == "BD5" .And. ((cAlias)->(BD7_FASE) == "4" .And. SubStr((cAlias)->(BD5_DTDIGI),1,6) == aLote[2] .And. SubStr((cAlias)->(BD5_DTPAGT),1,6) >= aLote[2])
Local nVlrCop		:= 0 //Valor coparticipacao
Local nVlrInf		:= 0 //Valor informado
Local nVlrPag		:= 0 //Valor pago procedimento

DEFAULT cAlias		:= ""	
DEFAULT aRDA		:= {}
DEFAULT aUsuario	:= {}
DEFAULT aLote		:= {}
DEFAULT lAtuProc	:= .F.
DEFAULT cAliasGui:= PlRetAlias( ( cAlias )->( BD6_CODOPE ),( cAlias )->( BD6_TIPGUI ) )
DEFAULT dDTPRGU	:= STOD("  /  /   ")

BCI->( dbSetOrder(1)) // BCI_FILIAL, BCI_CODOPE, BCI_CODLDP, BCI_CODPEG, BCI_FASE, BCI_SITUAC
BAQ->( dbSetOrder(1)) // BAQ_FILIAL, BAQ_CODINT, BAQ_CODESP
SF1->( dbSetOrder(1)) // F1_FILIAL, F1_DOC, F1_SERIE, F1_FORNECE, F1_LOJA, F1_TIPO    
SA2->( dbSetOrder(1)) // A2_FILIAL,  A2_COD_A2_LOJA
B19->( dbSetOrder(2)) // B19_FILIAL, B19_GUIA
SD1->( dbSetOrder(1)) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
BEA->( dbSetOrder(12))// BEA_FILIAL, BEA_OPEMOV, BEA_CODLDP, BEA_CODPEG, BEA_NUMGUI, BEA_ORIMOV
B4O->( dbSetOrder(1)) // B4O_FILIAL, B4O_SUSEP, B4O_CMPLOT, B4O_NUMLOT, B4O_NMGOPE, B4O_CODGRU, B4O_CODTAB, B4O_CODPRO, B4O_CODRDA                                                                               
BA0->( dbSetOrder(1)) // BA0_FILIAL, BA0_CODIDE, BA0_CODINT
BR8->( dbSetOrder(1)) // BR8_FILIAL, BR8_CODPAD, BR8_CODPSA, BR8_ANASIN

// Número do SUSEP
If BA0->(dbSeek(xFilial("BA0")+allTrim( __aRet[ 1 ])))
	cSusep := BA0->BA0_SUSEP 
EndIf

// Código CBOS
If ( (cAlias)->(BD6_TIPGUI) == "01" .Or. (cAlias)->(BD6_TIPGUI) == "02" ) .And. PLSISCON((cAlias)->(BD6_CODPAD),(cAlias)->(BD6_CODPRO))
	If BAQ->(dbSeek(xFilial("BAQ")+(cAlias)->(BD6_CODOPE + BD7_CODESP)) ) .And. !Empty(BAQ->BAQ_CBOS)
		cCBOS	:= BAQ->BAQ_CBOS
	Else
		cCBOS	:= "999999"
	EndIf
EndIf

// Valor Pago ao Fornecedor 
If cAliasGui == "BE4" .Or. (cAliasGui == "BD5" .And. ((cAlias)->(BD7_FASE) == "4" .And. SubStr((cAlias)->(BD5_DTPAGT),1,6) = aLote[2]) ;
	.Or. ((cAlias)->(BD7_FASE) == "4" .And. SubStr((cAlias)->(BD5_DTDIGI),1,6) == aLote[2] .And. SubStr((cAlias)->(BD5_DTPAGT),1,6) >= aLote[2]))
	
	If B19->(dbSeek(xFilial("B19")+(cAlias)->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		If SD1->(dbSeek(xFilial("SD1")+B19->(B19_DOC+B19_SERIE+B19_FORNEC+B19_LOJA+B19_COD+B19_ITEM)))
			nTotForn := SD1->D1_TOTAL
		EndIf
	EndIf
	
EndIf

//CNPJ fornecedor, verifico se o evento foi atrelado a uma NF
If nTotForn > 0 .And. SF1->(dbSeek(Substr((cAlias)->BD6_NFE,1,len(SF1->F1_FILIAL)+len(SF1->F1_DOC)+len(SF1->F1_SERIE)+len(SF1->F1_FORNECE)+len(SF1->F1_LOJA))))
	If SA2->(DbSeek(xFilial("SA2")+SF1->(F1_FORNECE+F1_LOJA)))
		cCnpjFor:= Strzero(Val(SA2->A2_CGC),14,0)			
	EndIf
EndIf

If BR8->(dbSeek(xFilial("BR8")+ (cAlias)->(BD6_CODPAD + BD6_CODPRO)))
	cTipDia := BR8->BR8_TIPDIA
EndIf

//--< Campos Internação >--
if( ( cAlias )->( BD6_TIPGUI ) $ "03#05#11" ) 
	dDtAut		:= STOD((cAlias)->(DTSOLINT))
	dDtInFt		:= Iif(Empty((cAlias)->(BE4_DTINIF)),STOD((cAlias)->(BE4_DATPRO)),STOD((cAlias)->(BE4_DTINIF)))
	dDtSol		:= STOD((cAlias)->(DTSOLINT))
	dDtFiFt		:= Iif(Empty((cAlias)->(BE4_DTFIMF)),STOD((cAlias)->(BE4_DTALTA)),STOD((cAlias)->(BE4_DTFIMF)))
	cNumGui		:= ( cAlias )->( BE4_CODLDP + BE4_CODPEG + BE4_NUMERO )
	cNumGuiPre	:= (cAlias)->(BE4_NUMIMP)
	dDtRea		:= STOD((cAlias)->(BE4_DATPRO))
	
//--< Campos SADT >--
Else
	If BEA->(dbSeek( xFilial("BEA") + (cAlias)->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) ))
		dDtAut	:= 	Iif(Empty(BEA->BEA_DATSOL),STOD((cAlias)->(BD5_DATPRO)),BEA->BEA_DATSOL)
		dDtInFt	:= 	STOD((cAlias)->(BD5_DATPRO))
		dDtSol	:= 	BEA->BEA_DATSOL
	Else
		dDtAut	:= 	STOD((cAlias)->BD5_DATPRO)
		dDtInFt	:= 	STOD((cAlias)->BD5_DATPRO)
		dDtSol	:= 	STOD((cAlias)->BD5_DATSOL)	
	EndIf

	cTipCon		:= 	(cAlias)->(BD5_TIPCON)
	cNumGui		:= 	(cAlias)->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO )
	cNumGuiPre	:= 	(cAlias)->(BD5_NUMIMP)  
	dDtRea		:= 	GetMinDtRea(cAlias,STOD((cAlias)->BD6_DATPRO))  
EndIf

If dDtRea > STOD( (cAlias)->( BCI_DATREC ) )
	dDTPROT := dDtRea
Else
	dDTPROT := STOD( (cAlias)->( BCI_DATREC ) )
EndIf

//Retorna o procedimento padrão TISS
aProced	:= PLGETPROC(Alltrim((cAlias)->(BD6_CODPAD)),Alltrim((cAlias)->(BD6_CODPRO)))
If aProced[1]
	cCodPad := aProced[2]
	cCodPro := aProced[3]
	nQtdPct := (cAlias)->(BD6_QTDPRO)
	
	If (cAlias)->(BR8_TPPROC) == "6"
		aPacote := PLGETPAC(Alltrim((cAlias)->(BD6_CODPAD)),Alltrim((cAlias)->(BD6_CODPRO)), (cAlias)->(BD6_CODOPE) + cNumGui, (cAlias)->(BD6_SEQUEN))
		If aPacote[1]
			PL270B4U(cAlias, aPacote[2], aLote, cSusep, cNumGui, cCodPad, cCodPro, nQtdPct )			
		EndIf
	EndIF
		
Else
	cStatus := '2'
	cCodPad := aProced[2]
	cCodPro := aProced[3]	
EndIf

//Retorna o Grupo de procedimento e itens assistenciais padrão TISS
cGrupo		:= PLGETGRUP(cCodPro, cCodPad)

if( !empty( aRDA[ 2 ][ 1 ] ) )
	cCodRDA := padR( aRDA[ 2 ][ 1 ],tamSX3( "B4O_CODRDA" )[ 1 ] )
else
	cCodRDA := padR( B4N->B4N_CODRDA,tamSX3( "B4O_CODRDA" )[ 1 ] )
endIf

//Dente, face e regiao
If lOdonto
	If !Empty((cAlias)->BD6_DENREG) .Or. !Empty((cAlias)->BD6_FADENT)
		if( allTrim( ( cAlias )->( B04_TIPO ) ) == "1" )//1-Dente,2-Segmento,3-M-Arco,4-Supranumerario,5-Demais areas
		cDente	:= PLGETPROC( "28",( cAlias )->( BD6_DENREG ),"B04" )[ 3 ]
		cFace		:= PLGETPROC( "32",( cAlias )->( BD6_FADENT ),"B09" )[ 3 ]
	EndIf
		cRegiao	:= PLGETPROC( "42",( cAlias )->( BD6_DENREG ),"B04" )[ 3 ]
	EndIf
EndIf
//B4O_FILIAL+B4O_SUSEP+B4O_CMPLOT+B4O_NUMLOT+B4O_NMGOPE+B4O_DATREA+B4O_CODGRU+B4O_CODTAB+B4O_CODPRO+B4O_CDDENT+B4O_CDFACE+B4O_CDREGI+B4O_CODRDA
cChave := xFilial( "B4O" )
cChave += padR( cSusep,tamSX3( "B4O_SUSEP" )[ 1 ] )
cChave += padR( aLote[ 2 ],tamSX3( "B4O_CMPLOT" )[ 1 ] )
cChave += padR( aLote[ 1 ],tamSX3( "B4O_NUMLOT" )[ 1 ] )
cChave += padR( cNumGui,tamSX3( "B4O_NMGOPE" )[ 1 ] )
cChave += DTOS(dDtRea)
cChave += padR( cGrupo,tamSX3( "B4O_CODGRU" )[ 1 ] )
cChave += padR( cCodPad,tamSX3( "B4O_CODTAB" )[ 1 ] )
If Empty(cGrupo)
	cChave += padR( cCodPro,tamSX3( "B4O_CODPRO" )[ 1 ] )
Else
	cChave += padR( " ",tamSX3( "B4O_CODPRO" )[ 1 ] )
EndIf
cChave += padR( cDente,tamSX3( "B4O_CDDENT" )[ 1 ] )
cChave += padR( cFace,tamSX3( "B4O_CDFACE" )[ 1 ] )
cChave += padR( cRegiao,tamSX3( "B4O_CDREGI" )[ 1 ] )
cChave += cCodRDA

If (cAlias)->BD7_VLRAPR > 0 .And. (cAlias)->BD7_VLRAPR >= (cAlias)->BD7_VLRPAG
	nVlrInf := (cAlias)->BD7_VLRAPR * (cAlias)->BD6_QTDPRO
ElseIf (cAlias)->BD7_VLRMAN > 0 .And. (cAlias)->BD7_VLRMAN >= (cAlias)->BD7_VLRPAG
	nVlrInf :=  (cAlias)->BD7_VLRMAN
ElseIf (cAlias)->BD7_VLRGLO > 0 .And. (cAlias)->BD7_VLRMAN < (cAlias)->BD7_VLRPAG
	nVlrInf := (cAlias)->BD7_VLRGLO + (cAlias)->BD7_VLRPAG
Else
	nVlrInf := 0//Para evitar critica 1706 - VALOR APRESENTADO A MENOR
EndIf

nVlrPag := (cAlias)->BD7_VLRPAG

// Preenchido com zeros quando o tipo de guia for igual a 3-Resumo de Internação ou o tipo de guia for igual 5-Honorários.
If !(AllTrim(B4N->B4N_TPEVAT) $ "3;5")
	nVlrCop := (cAlias)->BD7_VLRTPF
EndIf

If cCodPad $ GetNewPar("MV_PLTABPR","00,90,98")
	nVlrTbProp := nVlrPag
EndIf

//Valor de co-participacao
If (cAlias)->(BD6_BLOCPA) == '1'
	nVlrCop := 0
EndIf

//Para evitar criticas 	
//5042 - VALOR INFORMADO DA GUIA DIFERENTE DO SOMATÓRIO DO VALOR INFORMADO DOS ITENS 
//1706 - VALOR APRESENTADO A MENOR
If nVlrInf - (cAlias)->BD7_VLRGLO < nVlrPag
	nVlrInf := nVlrPag
EndIf

If !Empty(dDTPRGU)
	dDTPAGT := dDTPRGU
Else
	dDTPAGT := STOD((cAlias)->&(cAliasGui+"_DTPAGT"))
EndIf

//B4O_FILIAL+B4O_SUSEP+B4O_CMPLOT+B4O_NUMLOT+B4O_NMGOPE+B4O_DATREA+B4O_CODGRU+B4O_CODTAB+B4O_CODPRO+B4O_CDDENT+B4O_CDFACE+B4O_CDREGI+B4O_CODRDA
//Se nao encontrou o item OU e o mesmo item em data diferente OU e o mesmo item em dente diferente
If !B4O->( dbSeek( cChave ) ) .Or. dDtRea <> B4O->B4O_DATREA .Or. MudouDenReg(cDente,cFace,cRegiao)

	If (cAlias)->(BD6_QTDAPR) > 0
		nQtdInf := (cAlias)->(BD6_QTDAPR)
	Else
		nQtdInf := (cAlias)->(BD6_QTDPRO)
	EndIf
	
	If nQtdInf <= 0
		nQtdInf := 1
	EndIf
 
	//--< Campos Genéricos >--
	aAdd( aCampos,{ "B4O_FILIAL",	xFilial( "B4O" ) 		} )		// Filial
	aAdd( aCampos,{ "B4O_SUSEP"	,	cSusep 					} )		// Operadora
	aadd( aCampos,{ "B4O_NUMLOT", 	aLote[ 1 ] 				} )		// Numero de lote
	aadd( aCampos,{ "B4O_CMPLOT",	aLote[ 2 ] 				} )		// Competencia lote
	aadd( aCampos,{ "B4O_IDEEXC", 	aRda[2][4]				} )		// Identificador do executante
	aadd( aCampos,{ "B4O_CPFCNP", 	aRda[2][5]				} )		// CPF ou CNJ do prestador
	aadd( aCampos,{ "B4O_DATAUT", 	dDtAut					} )		// Data de autorização
	aadd( aCampos,{ "B4O_DTINFT", 	dDtInFt 				} )		// Data início faturamento
	aadd( aCampos,{ "B4O_DTFIFT", 	dDtFiFt					} )		// Data término faturamento 
	aAdd( aCampos,{ "B4O_NMGOPE",  	cNumGui  				} ) 	// Número da Guia Operadora 
	aAdd( aCampos,{ "B4N_NMGPRE",  	cNumGuiPre 				} )		// Número da Guia Prestador
	aadd( aCampos,{ "B4O_DATREA", 	dDtRea 					} )		// Data de realização 
	aAdd( aCampos,{ "B4O_CODOPE",  	(cAlias)->( BD6_CODOPE )} ) 	// Número da Operadora  
	aAdd( aCampos,{ "B4O_CODLDP",  	(cAlias)->( BD6_CODLDP )} ) 	// Código Local de Atendimento 
	aAdd( aCampos,{ "B4O_CODPEG",  	(cAlias)->( BD6_CODPEG )} ) 	// Número da PEG
	aAdd( aCampos,{ "B4O_NUMERO",  	(cAlias)->( BD6_NUMERO )} ) 	// Número sequencial guia
	aadd( aCampos,{ "B4O_TIPCON", 	cTipCon					} )		// Tipo de Consulta
	aadd( aCampos,{ "B4O_DATSOL", 	dDtSol					} )		// Data de Solicitação  
	aadd( aCampos,{ "B4O_DTPAGT", 	dDTPAGT 				} )		// Data de pagamento
	aadd( aCampos,{ "B4O_DTPROT", 	dDTPROT					} )		// Data protocolo cobrança 
	aadd( aCampos,{ "B4O_CBOS  ", 	cCBOS					} )		// Código CBOS 
	aadd( aCampos,{ "B4O_DIACP ", 	cTipDia					} )		// Diárias acompanhante 		
	aadd( aCampos,{ "B4O_DIAUTI", 	cTipDia					} )		// Diárias UTI - BR8_TIPDIA
	aadd( aCampos,{ "B4O_CODTAB", 	cCodPad					} )		// Código da tabela
	If !Empty(cGrupo) 
		aadd( aCampos,{ "B4O_CODGRU", 	cGrupo				} )		// Código do grupo
	Else 
		aadd( aCampos,{ "B4O_CODPRO", 	cCodPro				} )		// Código do procedimento
	EndIf 
	aadd( aCampos,{ "B4O_CDDENT", 	cDente 					} )		// Código do dente
	aadd( aCampos,{ "B4O_CDFACE", 	cFace 					} )		// Código da face do dente
	aadd( aCampos,{ "B4O_CDREGI", 	cRegiao 				} )		// Código da região
	aadd( aCampos,{ "B4O_QTDINF", 	nQtdInf					} )		// Quantidade informada 
	aadd( aCampos,{ "B4O_VLRINF", 	nVlrInf					} )		// Valor informado 
	aadd( aCampos,{ "B4O_QTDPAG", 	Iif(lPagoDps,0,(cAlias)->(BD6_QTDPRO))	} )		// Quantidade paga 
	aadd( aCampos,{ "B4O_VLPGPR", 	Iif(lPagoDps,0,nVlrPag)	} )		// Valor pago procedimento 
	aadd( aCampos,{ "B4O_VLRPGF",	nTotForn				} )		// Valor pago ao fornecedor 
	aadd( aCampos,{ "B4O_CNPJFR", 	cCnpjFor				} )		// CNPJ fornecedor 
	aadd( aCampos,{ "B4O_VLRCOP", 	nVlrCop					} )		// Valor de coparticipação 
	aadd( aCampos,{ "B4O_STATUS", 	cStatus					} )		// Status
	aadd( aCampos,{ "B4O_PACOTE", 	lPacote					} )		// Flag Pacote
	aadd( aCampos,{ "B4O_CODRDA", 	cCodRDA					} )		// Codigo RDA
	
	lRet := gravaMonit( 3,aCampos,'MODEL_B4O','PLSM270B4O' )
Else

	If (cAlias)->(BD6_QTDAPR) > 0
		nQtdInf := (cAlias)->(BD6_QTDAPR)
	Else
		nQtdInf := (cAlias)->(BD6_QTDPRO)
	EndIf

	If lAtuProc
		aadd( aCampos,{ "B4O_VLRPGF", B4O->B4O_VLRPGF + nTotForn				} ) // Valor pago fornecedor
		aadd( aCampos,{ "B4O_QTDPAG", B4O->B4O_QTDPAG + Iif(lPagoDps,0,(cAlias)->(BD6_QTDPRO))	} )	// Quantidade paga
		aadd( aCampos,{ "B4O_QTDINF", B4O->B4O_QTDINF + nQtdInf					} )	// Quantidade informada
	Endif

	aadd( aCampos,{ "B4O_VLPGPR", 	B4O->B4O_VLPGPR + Iif(lPagoDps,0,nVlrPag)	} ) // Valor pago procedimento
	aadd( aCampos,{ "B4O_VLRCOP", 	B4O->B4O_VLRCOP + nVlrCop					} ) // Valor de coparticipação
	aadd( aCampos,{ "B4O_VLRINF", 	B4O->B4O_VLRINF + nVlrInf					} ) // Valor informado

	lRet := gravaMonit( 4,aCampos,'MODEL_B4O','PLSM270B4O' )
	
EndIf

If lRet .And. nVlrTbProp > 0 .And. !lPagoDps //Atualiza a guia com o valor pago em tabela propria

	aAdd(aCmpB4N,{"B4N_VLTTBP"	, B4N->B4N_VLTTBP + nVlrTbProp})
	lRet := gravaMonit( 4,aCmpB4N,'MODEL_B4N','PLSM270B4N' )

EndIf

Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MudouDenReg
Verifica se mudou o dente / face ou regiao para procedimentos repetidos na guia

@param	cDente
@param	cFace
@param	cRegiao
@author	timoteo.bega
@since	17/03/2017
/*/
//------------------------------------------------------------------------------------------
Static Function MudouDenReg(cDente,cFace,cRegiao)
Local		lRet		:= .F.
Default	cDente	:= ""
Default	cFace		:= ""
Default	cRegiao	:= ""

If !Empty(cDente) .And. !Empty(cFace) .And. ( AllTrim(B4O->B4O_CDDENT) != AllTrim(cDente) .Or. AllTrim(B4O->B4O_CDFACE) != AllTrim(cFace) )
	lRet := .T.
EndIf

If !lRet .And. !Empty(cRegiao) .And. AllTrim(B4O->B4O_CDREGI) != AllTrim(cRegiao)
	lRet := .T.
EndIf

Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLGETPROC
Faz o DE-PARA dos procedimentos Tiss x Protheus

@param		[cCodPad], caracter, Código da tabela
@param		[cCodPro], caracter, Código do procedimento
@author    Lucas Nonato
@since     23/08/2016
/*/
//------------------------------------------------------------------------------------------
Function PLGETPROC(cCodPad,cCodPro,cAliTerm) 					
Local lAchou   := .F.  
Local cTabPro  := GetNewPar("MV_PLTABPR","00","90,98") // Tabelas Proprias.
Local aRetPto  := {}

DEFAULT cAliTerm	:= "BR8"
// Ponto Entrada para tratar casos especificos em tabelas de clientes	
If ExistBlock("PLSTMON2")
	aRetPto:= ExecBlock("PLSTMON2",.F.,.F.,{lAchou,cCodPad,cCodPro})
	Return (aRetPto)
EndIf

// Para otimizar ja vou direto BTU
BTU->(dbSetOrder(7))//BTU_FILIAL+BTU_ALIAS+BTU_VLRSIS+BTU_CODTAB
If BTU->(dbSeek(xFilial("BTU")+"BR8"+xFilial("BR8")+cCodPad+cCodPro))
	cCodPad:= Alltrim(BTU->BTU_CODTAB)
	cCodPro := Alltrim(BTU->BTU_CDTERM)
	lAchou := .T.
Endif
				
If !lAchou
	BTU->(dbSetOrder(2))//BTU_FILIAL, BTU_CODTAB, BTU_ALIAS, BTU_VLRSIS					
	If BTU->(dbSeek(xFilial("BTU")+"87"+"BR4"+xFilial("BR8")+cCodPad))
		While !BTU->(Eof()) .And. BTU->(BTU_FILIAL+BTU_CODTAB+BTU_ALIAS+BTU_VLRSIS);
			= xFilial("BTU")+"87"+"BR4"+xFilial("BR8")+cCodPad
		   
			cCodPad := Alltrim(BTU->BTU_CDTERM) 
			
			// Se for tabela Propria nao tem BTQ
			If cCodPad $ cTabPro
				lAchou := .T.
			Else
				// Verifica se encontra procedimento no cadastro de Itens e portanto nao necessita Depara
				BTQ->(dbSetOrder(1))//BTQ_FILIAL, BTQ_CODTAB, BTQ_CDTERM
				If BTQ->(dbSeek(xFilial("BTQ")+cCodPad+Alltrim(cCodPro)))
					lAchou := .T.
				Endif
			Endif
			// Se encontrou Sai do Loop
			If lAchou
				Exit
			Endif
		 	BTU->(dbSkip())
		End 
	Endif	
Endif		

//Procuro os procedimentos ODONTO
If !lAchou
	BTU->(dbSetOrder(2))//BTU_FILIAL+BTU_CODTAB+BTU_ALIAS+BTU_VLRSIS+
	If BTU->(dbSeek(xFilial("BTU")+cCodPad+cAliTerm+xFilial(cAliTerm)+cCodPro))
		cCodPad:= Alltrim(BTU->BTU_CODTAB)
		cCodPro := Alltrim(BTU->BTU_CDTERM)
		lAchou := .T.
	EndIf
EndIf

If !lAchou//Busca direta na BTQ pois o cliente pode ter a tuss como alguma tabela de preco e nao precisa de-para

	BTQ->(dbSetOrder(1))//BTQ_FILIAL+BTQ_CODTAB+BTQ_CDTERM
	If BTQ->(dbSeek(xFilial("BTQ")+cCodPad+cCodPro))
		lAchou := .T.
	EndIf 
 
EndIf

cCodPad	:= Alltrim(cCodPad)
cCodPro := Alltrim(cCodPro)

Return {lAchou,cCodPad,cCodPro}

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLGETGRUP
Faz o DE-PARA dos Grupos de Procedimento Tiss(Terminologia 63) x Protheus

@param		[cCodPro], caracter, Código do procedimento
@param		[cCodPad], caracter, Código da tabela
@author    Lucas Nonato
@since     23/08/2016
/*/
//------------------------------------------------------------------------------------------
Function PLGETGRUP(cCodPro, cCodPadPro) 					
Local cRetGru   :=	"   "
Local cCodPad	:= 	'64'
DEFAULT cCodPadPro := ""

BTQ->(dbSetOrder(1))//BTQ_FILIAL, BTQ_CODTAB, BTQ_CDTERM

If ExistBlock("PLSTMON3")
	cRetGru:= ExecBlock("PLSTMON3",.F.,.F.,{cCodPro,cCodPadPro})	
ElseIf BTQ->(dbSeek(xFilial("BTQ")+cCodPad+Alltrim(cCodPro))) .And. UPPER(Alltrim(BTQ->BTQ_FENVIO)) == "CONSOLIDADO"
	cRetGru := Iif(!Empty(Alltrim(BTQ->BTQ_CODGRU)),BTQ->BTQ_CODGRU,"   ")	
Endif

Return cRetGru

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLGETPAC
Retorna os itens do pacote.

@param		[cCodPad], caracter, Código da tabela do procedimento
@param		[cCodPro], caracter, Código do procedimento
@param		[cNumGui], caracter, Numero da guia
@author    Lucas Nonato
@since     23/08/2016
/*/
//------------------------------------------------------------------------------------------
Function PLGETPAC(cCodPad, cCodPro, cNumGui, cSequen) 					
Local aPacote		:=	{}
Local aRetTiss		:= {}
Local lPacote		:= .F.
Default cCodPad	:= ""
Default cCodPro	:= ""
Default cNumGui	:= ""
Default cSequen	:= ""

B43->(dbSetOrder(1))//B43_FILIAL, B43_CODOPE, B43_CODLDP, B43_CODPEG, B43_NUMERO, B43_ORIMOV, B43_SEQUEN, R_E_C_N_O_, D_E_L_E_T_
If B43->(dbSeek(xFilial('B43') + cNumGui))  
	While !B43->(Eof()) .And. B43->(B43_CODOPE+B43_CODLDP+B43_CODPEG+B43_NUMERO) == cNumGui 
	
		If B43->B43_SEQUEN == cSequen 
			aRetTiss:= PLGETPROC(B43->B43_CODPAD,B43->B43_CODPRO) 
			Aadd(aPacote,{aRetTiss[2],aRetTiss[3],B43->B43_VALFIX,cCodPad,cCodPro})
			lPacote := .T.
		EndIf	
		B43->(dbSkip())

	EndDo

	If Len(aPacote) > 0
		lPacote := .T.
	Endif
Endif

Return {lPacote, aPacote}

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLDLGPAC
Tela com os itens do pacote

@author    Lucas Nonato
@since     02/09/2016
/*/
//------------------------------------------------------------------------------------------
Function PLDLGPAC()
Local aPac			:= {}
Local cDesc			:= "Não encontrado De/Para Tiss"
Local cAliasPac	:= GetNextAlias()

BeginSql Alias cAliasPac
	
	SELECT
	
  	B4U_CDTBIT, B4U_CDPRIT, B4U_VALFIX, B4U_QTPRPC
  	
  	FROM
  	
	%table:B4U% B4U
				
	WHERE
	B4U_FILIAL = %exp:B4O->B4O_FILIAL% AND
	B4U_SUSEP  = %exp:B4O->B4O_SUSEP% 	AND
	B4U_CMPLOT = %exp:B4O->B4O_CMPLOT% AND
	B4U_NUMLOT = %exp:B4O->B4O_NUMLOT% AND
	B4U_NMGOPE = %exp:B4O->B4O_NMGOPE% AND
	B4U_CDTBPC = %exp:B4O->B4O_CODTAB% AND
	B4U_CDPRPC = %exp:B4O->B4O_CODPRO% AND
	B4U.%notDel%							
		
EndSql

If B4O->B4O_CODTAB $ "90#98"

	BTQ->(dbSetOrder(1))
	While !(cAliasPac)->(EOF())
		If BTQ->(dbSeek(xFilial('BTQ') + (cAliasPac)->B4U_CDTBIT + (cAliasPac)->B4U_CDPRIT))
			cDesc := AllTrim(BTQ->BTQ_DESTER)
		EndIf
		aAdd(aPac, {(cAliasPac)->B4U_CDTBIT, (cAliasPac)->B4U_CDPRIT, cDesc, (cAliasPac)->B4U_QTPRPC, (cAliasPac)->B4U_VALFIX})
		(cAliasPac)->(dbSkip())
	EndDo
	
	PLSCRIGEN(aPac,{ {"Tabela","@!",6},{"Código ","@!",8},{"Descrição","@!",30},{"Quantidade ","@E 999.99",10},{"Valor ","@E 99,999,999.99",11} },"Itens do Pacote",nil,nil)

Else
	MsgInfo("O procedimento selecionado não é um pacote")
EndIf

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetMinDtRea
Pega a menor data dos itens da guia para ser enviada como data de realizacao 

@author    timoteo.bega
@since     16/05/2017
/*/
//------------------------------------------------------------------------------------------
Static Function GetMinDtRea(cAlias,dDtRea)
Local cSql			:= ""
Local cAliSql		:= GetNextAlias()
Default dDtRea	:= dDataBase

cSql := "SELECT MIN(BD6_DATPRO) BD6_DATPRO FROM " + RetSqlName("BD6") + " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' "
cSql += "AND BD6_CODOPE = '" + (cAlias)->BD6_CODOPE + "' "
cSql += "AND BD6_CODLDP = '" + (cAlias)->BD6_CODLDP + "' "
cSql += "AND BD6_CODPEG = '" + (cAlias)->BD6_CODPEG + "' "
cSql += "AND BD6_NUMERO = '" + (cAlias)->BD6_NUMERO + "' "
cSql += "AND D_E_L_E_T_ = ' ' "

If PLSM270QRY(cSql,cAliSql)
	dDtRea := STOD((cAliSql)->BD6_DATPRO) 
EndIf

(cAliSql)->(dbCloseArea())

Return dDtRea
/**/