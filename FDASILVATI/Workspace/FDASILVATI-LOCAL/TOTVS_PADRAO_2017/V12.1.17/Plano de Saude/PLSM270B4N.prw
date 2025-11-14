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
	Local oStruB4N := FWFormStruct( 1, 'B4N', /*bAvalCampo*/, /*lViewUsado*/ )
	Local oModel
	
	//--< DADOS DA GUIA >---
	oModel := MPFormModel():New( 'Monitoramento' )
	oModel:AddFields( 'MODEL_B4N',,oStruB4N )	
	oModel:SetDescription( "Monitoramento Guias TISS" )
	oModel:GetModel( 'MODEL_B4N' ):SetDescription( ".:: Monitoramento TISS ::." ) 
	oModel:SetPrimaryKey( { "B4N_FILIAL","B4N_SUSEP","B4N_CMPLOT","B4N_NUMLOT","B4N_NMGOPE","B4N_CODRDA" } )
return oModel

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
MenuDef - MVC

@author    Lucas Nonato
@since     02/09/2016
/*/
//------------------------------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}
	
	ADD OPTION aRotina Title 'Confirmar'		Action 'oDlgSec:End()'	OPERATION MODEL_OPERATION_VIEW ACCESS 0

return aRotina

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
	Local oModel	:= FWLoadModel( 'PLSM270B4N' )
	
	oView := FWFormView():New()
	oView:SetModel( oModel )
return oView

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PL270B4N
Preenchimento e gravacao dos dados do Monitoramento TISS (tabela B4N)

@param		[cAlias], lógico, Alias gerado pela query na função carregaDados
@param		[aRDA], array, Array com os dados da RDA.
@param		[aUsuario], array, Array com os dados do Usuário.		
@param		[aLote], array, Array com os dados do Lote que está sendo gerado, faz a relação com as tabelas B4O e B4M.
@author    Lucas Nonato
@since     18/08/2016
/*/
//------------------------------------------------------------------------------------------
Function PL270B4N(cAlias, aRDA, aUsuario, aLote, lAtuProc, dDTPRGU, nOpcao,dDtEmRmb)
Local aCampos		:= {}
Local cGuiPri		:= ""
Local cIdReemb		:= ""
Local cAliasGui		:= PlRetAlias( ( cAlias )->( BD6_CODOPE ),( cAlias )->( BD6_TIPGUI ) )
Local cCNES			:= "9999999"
Local cVerTiss		:= ""
Local cGuiPrest		:= ""
Local cCodMunEx		:= ""
Local cTpReg		:= ""
Local cChave		:= ""
Local cTpAdm		:= ""
Local cRefIni		:= __aRet[2] + SubStr(__aRet[3],0,2) + "00"
Local cRefFim		:= __aRet[2] + SubStr(__aRet[3],0,2) + "99"
Local cTpEvt		:= ""
Local cFase			:= "3"
Local cNumGui		:= ""
Local cOrigEvt		:= ""
Local cEmpInter		:= GetNewPar("MV_PLSGEIN","9999")
Local nTotForn		:= 0
Local nVlrTbProp	:= 0
Local nTotInt		:= 0
Local nVlrTotInf	:= 0 //Valor total informado
Local nVlrProces	:= 0 //Valor processado
Local nVlrGloGui	:= 0 //Valor glosa guia
Local nVlrTotCop 	:= 0 //Valor total da coparticipacao
Local lRet			:= .F.
Local lOdonto		:= GetNewPar("MV_PLATIOD","0") == "1"
local nI			:= 0
Local cCodOpeInt 	:= ""
Local cMotSai		:= ""
Local cSolInt		:= ""
Local cCodCID		:= ""
Local lDTHRLB		:= IIf( (BCI->(FieldPos("BCI_DTHRLB")) > 0 .And. GetNewPar("MV_STATISS",.F.)) , .T., .F.)
Local dDATPAG		:= STOD("  /  /   ")
Local cIDCOPR		:= ""
Local nVLRCON		:= 0
Local cPLIDCPR		:= GetNewPar("MV_PLIDCPR","")
Local cTpFat		:= ""
Local lPagoDps		:= cAliasGui == "BD5" .And. ((cAlias)->(BD7_FASE) == "4" .And. SubStr((cAlias)->(BD5_DTDIGI),1,6) == aLote[2] .And. SubStr((cAlias)->(BD5_DTPAGT),1,6) > aLote[2] ;
.Or. (( cAlias )->( BD6_TIPGUI ) == '04' .And. Empty(dDTPRGU)))

DEFAULT cAlias		:= ""	
DEFAULT aRDA		:= {}
DEFAULT aUsuario	:= {}
DEFAULT aLote		:= {}
DEFAULT lAtuProc	:= .F.
DEFAULT dDTPRGU		:= STOD("  /  /   ")
DEFAULT nOpcao  	:= 1
DEFAULT dDtEmRmb	:= STOD("  /  /   ")

BEA->( dbSetOrder(12)) 	// BEA_FILIAL, BEA_OPEMOV, BEA_CODLDP, BEA_CODPEG, BEA_NUMGUI, BEA_ORIMOV
BXX->( dbSetOrder(2))	// BXX_CODINT, BXX_CODRDA, BXX_CODPEG
BB8->( dbSetOrder(1))	// BB8_FILIAL, BB8_CODIGO, BB8_CODINT, BB8_CODLOC, BB8_LOCAL
BAG->( dbSetOrder(1)) 	// BAG_FILIAL, BAG_CODIGO
BA0->( dbSetOrder(1))	// BA0_FILIAL, BA0_CODIDE, BA0_CODINT
B19->( dbSetOrder(2))	// B19_FILIAL, B19_GUIA
SD1->( dbSetOrder(1)) 	// D1_FILIAL,  D1_DOC, D1_SERIE, D1_FORNECE, D1_LOJA, D1_COD, D1_ITEM
B4N->( dbSetOrder(1))	// B4N_FILIAL, B4N_SUSEP, B4N_CMPLOT, B4N_NUMLOT, B4N_NMGOPE, B4N_CODRDA
BDR->( dbSetOrder(1))	// BDR_FILIAL, BDR_CODOPE, BDR_CODTAD
BAU->( dbSetOrder(1))	// BAU_FILIAL, BAU_CODIGO
BVL->( dbSetOrder(2))  	// BVL_FILIAL, BVL_ALIAS, BVL_CODTAB 

// Número do SUSEP
If 	BA0->(dbSeek(xFilial("BA0")+allTrim( __aRet[ 1 ])))
	cSusep := BA0->BA0_SUSEP 
EndIf

// Número da Guia
cNumGui:= 	(cAlias)->( BD6_CODLDP+BD6_CODPEG+BD6_NUMERO )

// Número da SADT Principal
If BEA->(dbSeek( xFilial("BEA") + (cAlias)->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) ))
	cGuiPri := BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT)
EndIf

// 	Código Nacional de Estabelecimento de Saúde
If BB8->( dbSeek( xFilial("BB8")+(cAlias)->(BD7_CODRDA+BD6_CODOPE+ &(cAliasGui + "_CODLOC") ) )) 
	If !Empty(BB8->BB8_CNES) 
		cCNES		:= BB8->BB8_CNES
	ElseIf !Empty((cAlias)->BAU_CNES) 
		cCNES 		:= (cAlias)->BAU_CNES
	Else
		cCNES 	:= "9999999"
	EndIf 
	cCodMunEx	:= Iif( !Empty( BB8->BB8_CODMUN ),BB8->BB8_CODMUN,(cAlias)->(BAU_MUN) )
EndIf

If GetNewPar( "MV_PLMONCN", .F.)
	If !Empty((cAlias)->BAU_CNES) 
		cCNES 	:= (cAlias)->BAU_CNES
	Else
		cCNES 	:= "9999999"
	EndIf
EndIf

// Identificação reembolso
If (cAlias)->( BD6_TIPGUI ) == '04' 
	cIdReemb := (cAlias)->( BD6_CODLDP+BD6_CODPEG+BD6_NUMERO )
Else
	cIdReemb := "00000000000000000000" 
EndIf

// Versão TISS
If BXX->( dbSeek( xFilial("BXX")+(cAlias)->(BD6_CODOPE+BD6_CODRDA+BD6_CODPEG) ) ) 
	cVerTiss := Iif(!Empty(BXX->BXX_TISVER),BXX->BXX_TISVER,aRDA[2][2])
Else	
	cVerTiss := aRDA[2][2]
EndIf

//	Código do município do executante 
If Empty(cCodMunEx)
	cCodMunEx := aRDA[2][3]
EndIf

//--< Valor Pago ao Fornecedor >--
If cAliasGui == "BE4" .Or. (cAliasGui == "BD5" .And. ((cAlias)->(BD7_FASE) == "4" .And. SubStr((cAlias)->(BD5_DTPAGT),1,6) = aLote[2]) ;
	.Or. ((cAlias)->(BD7_FASE) == "4" .And. SubStr((cAlias)->(BD5_DTDIGI),1,6) == aLote[2] .And. SubStr((cAlias)->(BD5_DTPAGT),1,6) >= aLote[2]))
	
	If B19->(dbSeek(xFilial("B19")+(cAlias)->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		If SD1->(dbSeek(xFilial("SD1")+B19->(B19_DOC+B19_SERIE+B19_FORNEC+B19_LOJA+B19_COD+B19_ITEM)))
			nTotForn := SD1->D1_TOTAL
		EndIf
	EndIf  
EndIf

// Origem Evento
BAU->(dbSeek(xFilial("BAU") + (cAlias)->(BD7_CODRDA)))
cOrigEvt  := PLSGETVINC("BTU_CDTERM", 'BAU',.F.,"40")
If Empty(cOrigEvt)
	BAG->(dbSeek(xFilial("BAG")+(cAlias)->&(cAliasGui+"_TIPPRE")))
	cOrigEvt  := PLSGETVINC("BTU_CDTERM", "BAG",.F.,"40")
 
	If Empty(cOrigEvt) .And. BVL->(MsSeek(xFilial("BVL")+'BAU'+"40"))
 
		cChaveBVL := "BAU->(xFilial('BAU')+"+BVL->BVL_CHVTAB+")"
		nSpace := TamSX3("BTU_VLRSIS")[1] - Len(cChaveBVL)
		aChvTab := StrTokArr(AllTrim(BVL->BVL_CHVTAB),"+")
		cTip :=  BVL->BVL_TIPVIN
 
  		//Verifica se os campos chaves estão preenchidos
		If Len(aChvTab) > 0
			for nI:= 1 to Len(aChvTab)
				cOrigEvt := &("BAU->" + aChvTab[nI])
			next
		EndIf
	EndIf
Endif

// Caracter de Atendimento
cTpAdm 	:=  AllTrim(PLSGETVINC("BTU_CDTERM", "BDR", .F., "23", (cAlias)->(&(cAliasGui+"_TIPADM")), .F.))   

cTpReg 	:= TpRegEnv(cAlias, cAliasGui,nOpcao)
//	Acumulado do valor total da internacao.                                                                  
// (cAlias)->B19_GUIA, Indica que e um procedimento de alto custo e deve ser somado ao custo da internacao. 
If (cAlias)->BD6_TIPGUI == '05'
	If 	((cAlias)->BD7_LIBERA <> "1" .And. (cAlias)->BD7_FASE $ '3#4' .And. (cAlias)->BD7_SITUAC $ '1' .And. (cAlias)->BD7_BLOPAG <> "1" ) .Or. !Empty((cAlias)->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN))
		
		//Somando o custo da interncao
		If (cAlias)->BD7_BLOPAG <> '1'  				
			nTotInt	:= (cAlias)->BD7_VLRPAG				
		Else//Se tenho motivo de bloqueio , o valor de pagamento deve estar na guia de honorario
			//encontrar o valor de pagamento da guia que não tem bd7_blopag=1 mas tem bd7_motblo <> de vazio
			nTotInt	:= MONVLRBD7((cAlias)->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO),(cAlias)->BD6_CODOPE,cRefIni,cRefFim,cEmpInter,(cAlias)->BR8_CODPAD,(cAlias)->BR8_CODPSA,(cAlias)->BD7_DATPRO,"",cFase)
		EndIf	
	EndIf
	
Else
	nTotInt	:= (cAlias)->BD7_VLRPAG
EndIf

//Tipo de evento atenção
If lOdonto .And. (cAlias)->BR8_ODONTO == "1"
	cTpEvt := "4"
Else
	cTpEvt := PLTPEVAT((cAlias)->(BD6_TIPGUI), (cAlias)->(&(cAliasGui+"_TIPPRE")), Alltrim((cAlias)->(BD6_CODPAD)),Alltrim((cAlias)->(BD6_CODPRO)))
EndIf

// Guia Prestador
If !Empty((cAlias)->( &(cAliasGui + "_NUMIMP") )) .And. AllTrim(cOrigEvt) <> "4"
	cGuiPrest	:= (cAlias)->&(cAliasGui + "_NUMIMP")
ElseIf AllTrim(cOrigEvt) == "4"
	cGuiPrest 	:= "00000000000000000000"
	//cNumGui	Sera zerado somente na geração Arquivo para não influenciar nas chaves do indice.
EndIf

//Codigo da operadora intermediaria
If GetNewPar("MV_PLSUNI","1") == "1" .And. (cAlias)->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE")
	cCodOpeInt := RegOpeInt("",(cAlias)->(BD7_CODRDA))
ElseIf (cAlias)->(BD6_OPEORI) <> (cAlias)->(BD6_CODOPE)
	cCodOpeInt := RegOpeInt((cAlias)->(BD6_OPEORI),"") 
EndIf

// Preenchido com zeros quando o tipo de guia for igual a 3-Resumo de Internação ou o tipo de guia for igual 5-Honorários.
If !(AllTrim(cTpEvt) $ "3;5")
	nVlrTotCop := ( cAlias )->BD7_VLRTPF
EndIf

If (cAlias)->(BD6_BLOCPA) == '1' .Or. (cAlias)->(BD6_TIPGUI) == '05' .Or. ((cAlias)->(BD6_TIPGUI) == '02' .And. aUsuario[2,15])
	nVlrTotCop := 0
EndIf

If (cAlias)->BD7_VLRAPR > 0 .And. (cAlias)->BD7_VLRAPR >= (cAlias)->BD7_VLRPAG 
	nVlrTotInf := (cAlias)->BD7_VLRAPR * (cAlias)->BD6_QTDPRO
ElseIf (cAlias)->BD7_VLRMAN > 0 .And. (cAlias)->BD7_VLRMAN >= (cAlias)->BD7_VLRPAG
	nVlrTotInf := (cAlias)->BD7_VLRMAN
ElseIf (cAlias)->BD7_VLRGLO > 0 .And. (cAlias)->BD7_VLRMAN < (cAlias)->BD7_VLRPAG
	nVlrTotInf := (cAlias)->BD7_VLRGLO + (cAlias)->BD7_VLRPAG
Else
	nVlrTotInf := 0//Para evitar critica 1706 - VALOR APRESENTADO A MENOR
EndIf

nVlrGloGui := (cAlias)->BD7_VLRGLO
If nVlrTotInf > 0 .And. nVlrGloGui > 0
	nVlrProces := nVlrTotInf - nVlrGloGui
EndIf

//Para evitar criticas 	
//5042 - VALOR INFORMADO DA GUIA DIFERENTE DO SOMATÓRIO DO VALOR INFORMADO DOS ITENS 
//1706 - VALOR APRESENTADO A MENOR
If nVlrTotInf - nVlrGloGui < nTotInt
	nVlrTotInf := nTotInt
EndIf

cTpGrv := Iif( (cAlias)->(BD6_TPGRV) > "4","3",(cAlias)->(BD6_TPGRV)) 

If cTpEvt == "4" .And. cAliasGui == "BD5" .And. Empty((cAlias)->( BD5_TIPFAT ) ) 
	cTpFat := "4"
ElseIf cAliasGui == "BD5"	
	cTpFat := (cAlias)->( BD5_TIPFAT ) 
EndIf

//Reembolso 
If ( cAlias )->( BD6_TIPGUI ) == '04' .And. !lDTHRLB
	nVlrTotInf := nVlrGloGui + nVlrTotInf
	nVlrProces := nVlrTotInf - nVlrGloGui
EndIf

// Passado cNumGui chave por causa Reembolso
cChave := xFilial( 'B4N' )
cChave += padR( cSusep,tamSX3( "B4N_SUSEP" )[ 1 ] )
cChave += padR( aLote[ 2 ],tamSX3( "B4N_CMPLOT" )[ 1 ] )
cChave += padR( aLote[ 1 ],tamSX3( "B4N_NUMLOT" )[ 1 ] )
cChave += padR( cNumGui   ,tamSX3( "B4N_NMGOPE" )[ 1 ] )
cChave += padR( ( cAlias )->( BD7_CODRDA ),tamSX3( "B4N_CODRDA" )[ 1 ] )

If !B4N->( dbSeek( cChave ) )//Inclusao  
	//--< Campos Genéricos >--
	aAdd( aCampos,{ "B4N_FILIAL",	xFilial( "B4N" ) 			} )	// Filial
	aadd( aCampos,{ "B4N_NUMLOT",	aLote[ 1 ] 					} )	// Numero de lote
	aadd( aCampos,{ "B4N_CMPLOT",	aLote[ 2 ] 					} )	// Competencia lote
	aAdd( aCampos,{ "B4N_SUSEP",	cSusep						} )	// Operadora
	aAdd( aCampos,{ "B4N_NMGOPE",  	cNumGui  					} )	// Número da Guia Operadora
	aAdd( aCampos,{ "B4N_NMGPRE",  	cGuiPrest 					} ) // Número da Guia Prestador 
	aAdd( aCampos,{ "B4N_CODOPE",  	(cAlias)->(BD6_CODOPE) 		} ) // Número da Operadora  
	aAdd( aCampos,{ "B4N_CODLDP",  	(cAlias)->(BD6_CODLDP) 		} ) // Código Local de Atendimento 
	aAdd( aCampos,{ "B4N_CODPEG",  	(cAlias)->(BD6_CODPEG) 		} ) // Número da PEG
	aAdd( aCampos,{ "B4N_NUMERO",  	(cAlias)->(BD6_NUMERO) 		} ) // Número sequencial guia
	aAdd( aCampos,{ "B4N_STATUS",	'1' 						} )	// Status
	aAdd( aCampos,{ "B4N_CODUSR",	retCodUsr() 				} )	// Codigo usuario corrente
	aAdd( aCampos,{ "B4N_IDEREE",  	cIdReemb  					} )	// Identificação de Reembolso
	aAdd( aCampos,{ "B4N_TISVER",	cVerTiss 					} )	// versao TISS
	aAdd( aCampos,{ "B4N_TPRGMN",  	cTpReg 						} )	// Tipo de Registro do Monitoramento - 1-Inclusão, 2-Alteração ou 3-Exclusão;	 
	aAdd( aCampos,{ "B4N_CNES"	,	cCNES						} )	// Código Nacional de Estabelecimento de Saúde	 
	aAdd( aCampos,{ "B4N_VTISPR",  	padr( allTrim( cVerTiss ),tamSX3( "B4N_VTISPR" )[ 1 ] )	} )	// 	Versão TISS Prestador
	aAdd( aCampos,{ "B4N_FORENV",	cTpGrv						} )	// Forma de Envio	 
	aAdd( aCampos,{ "B4N_CODRDA",	(cAlias)->(BD7_CODRDA)		} )	// Cód Rda	
	aAdd( aCampos,{ "B4N_CDMNEX",  	cCodMunEx   				} )	//	Código do município do executante
	aAdd( aCampos,{ "B4N_RGOPIN",  	cCodOpeInt					} )	//	Registro operadora intermediária
	aAdd( aCampos,{ "B4N_NUMCNS",  	aUsuario[2,10]   			} )	//	CNS do beneficiário
	aAdd( aCampos,{ "B4N_SEXO",  	aUsuario[2,11]   			} )	//	Sexo do beneficiário
	aAdd( aCampos,{ "B4N_DATNAS",  	STOD(aUsuario[2,12])		} )	//	Data de nascimento 
	aAdd( aCampos,{ "B4N_CDMNRS",  	aUsuario[2,13]				} )	//	Código do município de residência
	aAdd( aCampos,{ "B4N_SCPRPS",  	aUsuario[3]  				} )	//	Número de registro do plano 
	aAdd( aCampos,{ "B4N_TPEVAT",  	cTpEvt						} )	// Tipo de evento atenção
	aAdd( aCampos,{ "B4N_OREVAT",  	cOrigEvt  					} )	// Origem do evento atenção 
	aAdd( aCampos,{ "B4N_TIPADM",  	cTpAdm  					} )	// Caráter de Atendimento
	aAdd( aCampos,{ "B4N_VLTINF",   nVlrTotInf					} )	// Valor total informado
	aAdd( aCampos,{ "B4N_VLTPRO",  	nVlrProces 					} ) // Valor total processado
		 
	Do Case
		Case (cAlias)->(BR8_TPPROC) $ '069# ' 
			aAdd( aCampos,{ "B4N_VLTPGP",  	B4N->B4N_VLTPGP + Iif(lPagoDps,0,nTotInt)  } )	// Valor total de todos procedimentos, pacotes(6) e Outros(9)
		Case (cAlias)->(BR8_TPPROC) == '4'
			aAdd( aCampos,{ "B4N_VLTDIA",  	B4N->B4N_VLTDIA + Iif(lPagoDps,0,nTotInt)  } )	// Valor total de todas diarias	
		Case (cAlias)->(BR8_TPPROC) $ '387'
			aAdd( aCampos,{ "B4N_VLTTAX",  	B4N->B4N_VLTTAX + Iif(lPagoDps,0,nTotInt)  } )	// Valor total de todas taxas e Alugueis(8) e Gases(7) 
		Case (cAlias)->(BR8_TPPROC) == '1'
			aAdd( aCampos,{ "B4N_VLTMAT",  	B4N->B4N_VLTMAT + Iif(lPagoDps,0,nTotInt)  } )	// Valor total de todos materias 
		Case (cAlias)->(BR8_TPPROC) == '5'
			aAdd( aCampos,{ "B4N_VLTOPM",  	B4N->B4N_VLTOPM + Iif(lPagoDps,0,nTotInt)  } )	// Valor total de todos OPMEs
		Case (cAlias)->(BR8_TPPROC) == '2'
			aAdd( aCampos,{ "B4N_VLTMED",  	B4N->B4N_VLTMED + Iif(lPagoDps,0,nTotInt)  } )	// Valor total de todos medicamentos
	EndCase
	
	aAdd( aCampos,{ "B4N_VLTGLO",  	nVlrGloGui 	} )	// Valor total de glosa 
	aAdd( aCampos,{ "B4N_VLTGUI",  	Iif(lPagoDps,0,nTotInt) 	} )	// Valor total pago
	aAdd( aCampos,{ "B4N_VLTFOR",	nTotForn 	} )	// Valor total pago aos fornecedores  
	aAdd( aCampos,{ "B4N_VLTTBP",  	nVlrTbProp 	} )	// Valor total pago tabela propria
	aAdd( aCampos,{ "B4N_VLTCOP",  	nVlrTotCop 	} )	// Valor total de coparticipação

	//--< Internação, GHI, GRI >--
	If (cAlias)->( BD6_TIPGUI ) $  "03#05#11" 

		cMotSai := PLSGETVINC("BTU_CDTERM", "BIY", .F., "39", (cAlias)->(BE4_TIPALT), .F.)
		cSolInt := AllTrim( SubStr( (cAlias)->( BE4_GUIINT ),5,20) )
		If !Empty( (cAlias)->BE4_CIDREA )
			cCodCID := AllTrim(SubStr((cAlias)->BE4_CIDREA,1,4))
		Else
			cCodCID := AllTrim(SubStr((cAlias)->BE4_CID,1,4))
		EndIf
		
		If lDTHRLB
		
			// 13/04/17 Deve ser considerado a fase 4 para o primeiro envio e o pagamento para o segundo envio os status da tiss não são todos que o sistema está utilizando então da para utiliza-los
			If (cAlias)->BD7_FASE == "4" .And. !Empty(dDtPrGu) .And. AllTrim(Substr(dtos(dDtPrGu),1,6)) == AllTrim(aLote[ 2 ])
				// Se mes/Ano Liberei igual que Pagou
				If AllTrim(Substr((cAlias)->(BCI_DTHRLB),1,6)) == AllTrim(Substr(dtos(dDtPrGu),1,6)) // AllTrim(Substr((cAlias)->(BD5_DTPAGT),1,6))
					dDtPrGu := STOD((cAlias)->(BCI_DTHRLB))
					dDATPAG := dDtPrGu
					
				Else
					dDtPrGu := dDtPrGu
					dDATPAG := dDtPrGu
					
				Endif
			Else
				dDtPrGu := STOD((cAlias)->(BCI_DTHRLB))
				dDATPAG := Stod("  /  /  ")
			Endif
			
		Else

			If Empty(dDTPRGU)	 
				If (cAlias)->BD7_FASE == "4" .And. AllTrim(Substr((cAlias)->(BE4_DTPAGT),1,6)) == AllTrim(aLote[ 2 ])
					dDTPRGU := STOD((cAlias)->(BE4_DTPAGT))
					dDATPAG := STOD((cAlias)->(BE4_DTPAGT))
				Else//Fase 3
					dDTPRGU := STOD((cAlias)->(DTSOLINT))					
				EndIf
			Else
				dDATPAG := dDTPRGU
			EndIf
		EndIf
		
		
		aAdd( aCampos,{ "B4N_SOLINT",	cSolInt } ) 										// Solicitação de Internação
		aAdd( aCampos,{ "B4N_TIPINT",  	(cAlias)->( BE4_GRPINT )  			} ) 			// Tipo de Internação
		aAdd( aCampos,{ "B4N_REGINT",  	(cAlias)->( BE4_REGINT ) 			} ) 			// Grupo de Internação
		aAdd( aCampos,{ "B4N_CODCID",	cCodCID 				 			} ) 			// Código CID 10
		aAdd( aCampos,{ "B4N_MOTSAI",  	cMotSai								} ) 			// Motivo de Saída
		aAdd( aCampos,{ "B4N_INAVIV",  	Iif((cAlias)->( BE4_ATERNA) == "0", "N","S")  } ) 	// Indicação de Nascido Vivo
		aAdd( aCampos,{ "B4N_NRDCNV",  	(cAlias)->( BE4_NRDCNV )  			} ) 			// Número da declaração de nascido vivo
		aAdd( aCampos,{ "B4N_NRDCOB",  	(cAlias)->( BE4_NRDCOB )  			} ) 			// Número da declaração de óbito
		aAdd( aCampos,{ "B4N_TIPFAT",  	(cAlias)->( BE4_TIPFAT ) 			} ) 			// Tipo de faturamento
		aAdd( aCampos,{ "B4N_DIAACP",  	cValToChar((cAlias)->( BE4_DIASIN+BE4_DIASPR ))	} ) // Diárias Acompanhante		
		aAdd( aCampos,{ "B4N_DIAUTI",  	cValToChar((cAlias)->( BE4_DIASIN+BE4_DIASPR ))	} ) // Diárias UTI 		
		aAdd( aCampos,{ "B4N_INDACI",  	(cAlias)->( BE4_INDACI )  			} )				// Indicação Clinica
		aAdd( aCampos,{ "B4N_DTPAGT",  	Iif(lPagoDps,STOD("  /  /   "),dDATPAG)  } )		// Data de Pagamento
		aAdd( aCampos,{ "B4N_DTPRGU",  	dDTPRGU 							} ) 			// Data de Processamento da Guia
	
	//--< SADT, Reembolso, Consulta, Odonto, Honorario >--
	Else
		
		If lDTHRLB
			// 13/04/17 Lucas - Deve ser considerado a fase 4 para o primeiro envio e o pagamento para o segundo envio os status da tiss não são todos que o sistema está utilizando então nao da para utiliza-los			
			If (cAlias)->BD6_TIPGUI <> '04'
			
				If (cAlias)->BD7_FASE == "4" .And. !Empty(dDtPrGu) .And. AllTrim(Substr(dtos(dDtPrGu),1,6)) == AllTrim(aLote[ 2 ])
					// Se mes/Ano Liberei igual que Pagou
					If AllTrim(Substr((cAlias)->(BCI_DTHRLB),1,6)) == AllTrim(Substr(dtos(dDtPrGu),1,6)) 
						dDtPrGu := STOD((cAlias)->(BCI_DTHRLB))
						dDATPAG := dDtPrGu
						
					Else
						dDtPrGu := dDtPrGu
						dDATPAG := dDtPrGu
						
					Endif
				Else
					dDtPrGu := STOD((cAlias)->(BCI_DTHRLB))
					dDATPAG := Stod("  /  /  ")
				Endif
			
			Else // Reembolso
				
				// Data de Pagamento/ Baixa
				If !Empty(dDtPrGu) .And. AllTrim(Substr(dtos(dDtPrGu),1,6)) == AllTrim(aLote[ 2 ])
					dDATPAG := dDtPrGu // E2_BAIXA
				Else
					dDATPAG := Stod("  /  /  ")
					dDtPrGu := dDtEmRmb // E2_EMISSAO
				Endif								
									
			EndIf

		Else
			If Empty(dDTPRGU) .Or. Substr(DToS((cAlias)->(dDTPRGU)),1,6) <> AllTrim(aLote[ 2 ])
				If (cAlias)->BD7_FASE == "4" .And. AllTrim(Substr((cAlias)->(BD5_DTPAGT),1,6)) == AllTrim(aLote[ 2 ])
					dDTPRGU := STOD((cAlias)->(BD5_DTPAGT))
					dDATPAG := STOD((cAlias)->(BD5_DTPAGT))
				Else//Fase 3
					dDTPRGU := STOD((cAlias)->(BD5_DTDIGI))					
				EndIf
			Else
				dDATPAG := dDTPRGU
			EndIf
		EndIf
		
		If (cAlias)->(BD6_TIPGUI) == "06"
			aAdd( aCampos,{ "B4N_SOLINT",	SubStr((cAlias)->( BD5_GUIINT ),5,20) } ) // Solicitação de Internação
		EndIf
		aAdd( aCampos,{ "B4N_NMGPRI",  	cGuiPri  					} )	// Número da SADT Principal
		aAdd( aCampos,{ "B4N_INDACI",  	(cAlias)->( BD5_INDACI )	} )	// Indicação Clinica   
		aAdd( aCampos,{ "B4N_TIPATE",  	(cAlias)->( BD5_TIPATE )	} )	// Tipo de Atendimento
		If (cAlias)->( BD5_TIPATE ) == "07"
			aAdd( aCampos,{ "B4N_SOLINT",	(cAlias)->( BD5_GUIPRI ) } )// Solicitação de Internação
		EndIf           
		aAdd( aCampos,{ "B4N_DTPAGT",  	Iif(lPagoDps,STOD("  /  /   "),dDATPAG)	} )	// Data de Pagamento             
		aAdd( aCampos,{ "B4N_DTPRGU",  	dDTPRGU } )						// Data de Processamento da Guia
		If lOdonto
			aAdd( aCampos,{ "B4N_TIPFAT",  	cTpFat } ) 	// Tipo de faturamento
		EndIf
	EndIf
	
	//Tem definido o parametro que informa o local de digitacao referente a valor preestabelecido
	If (cAlias)->(BD6_CODLDP) $ cPLIDCPR .And. B4N->(FieldPos("B4N_IDCOPR")) > 0 .And. B4N->(FieldPos("B4N_VLRCON")) > 0
		BuscaConPre(@cIDCOPR,@nVLRCON,cAlias,cRefIni,cRefFim,dDTPRGU)
		aAdd( aCampos,{ "B4N_IDCOPR",  	cIDCOPR 				} ) // Identificacao de valor preestabelecido
		aAdd( aCampos,{ "B4N_VLRCON",  	nVLRCON 				} ) // Valor preestabelecido
	EndIf
	
	lRet := gravaMonit( 3,aCampos,'MODEL_B4N','PLSM270B4N' )
	
Else// Alteracao - If !B4N->( dbSeek( cChave ) )

	aAdd( aCampos,{ "B4N_VLTGLO",  	B4N->B4N_VLTGLO + nVlrGloGui 	} )	// Valor total de glosa 
	aAdd( aCampos,{ "B4N_VLTGUI",  	B4N->B4N_VLTGUI + Iif(lPagoDps,0,nTotInt)  		} )	// Valor total pago
	aAdd( aCampos,{ "B4N_VLTFOR",	B4N->B4N_VLTFOR + nTotForn		} )	// Valor total pago aos fornecedores  
	aAdd( aCampos,{ "B4N_VLTTBP",  	B4N->B4N_VLTTBP + nVlrTbProp	} )	// Valor total pago tabela propria
	aAdd( aCampos,{ "B4N_VLTCOP",  	B4N->B4N_VLTCOP + nVlrTotCop 	} )	// Valor total de coparticipação
	aAdd( aCampos,{ "B4N_VLTINF", 	B4N->B4N_VLTINF + nVlrTotInf	} ) // Valor total informado	 
	aAdd( aCampos,{ "B4N_VLTPRO",  	B4N->B4N_VLTPRO + nVlrProces	} ) // Valor total processado

	Do Case
		Case (cAlias)->(BR8_TPPROC) $ '069# ' 
			aAdd( aCampos,{ "B4N_VLTPGP",  	B4N->B4N_VLTPGP + Iif(lPagoDps,0,nTotInt)  } )	// Valor total de todos procedimentos, pacotes(6) e Outros(9)
		Case (cAlias)->(BR8_TPPROC) == '4'
			aAdd( aCampos,{ "B4N_VLTDIA",  	B4N->B4N_VLTDIA + Iif(lPagoDps,0,nTotInt)  } )	// Valor total de todas diarias	
		Case (cAlias)->(BR8_TPPROC) $ '387'
			aAdd( aCampos,{ "B4N_VLTTAX",  	B4N->B4N_VLTTAX + Iif(lPagoDps,0,nTotInt)  } )	// Valor total de todas taxas e Alugueis(8) e Gases(7) 
		Case (cAlias)->(BR8_TPPROC) == '1'
			aAdd( aCampos,{ "B4N_VLTMAT",  	B4N->B4N_VLTMAT + Iif(lPagoDps,0,nTotInt)  } )	// Valor total de todos materias 
		Case (cAlias)->(BR8_TPPROC) == '5'
			aAdd( aCampos,{ "B4N_VLTOPM",  	B4N->B4N_VLTOPM + Iif(lPagoDps,0,nTotInt)  } )	// Valor total de todos OPMEs
		Case (cAlias)->(BR8_TPPROC) == '2'
			aAdd( aCampos,{ "B4N_VLTMED",  	B4N->B4N_VLTMED + Iif(lPagoDps,0,nTotInt)  } )	// Valor total de todos medicamentos
	EndCase
	
	lRet := gravaMonit( 4,aCampos,'MODEL_B4N','PLSM270B4N' )
	
EndIf

//--< DADOS DA TABELA DE ITENS DO MONITORAMENTO >---
If lRet	
	lRet := PL270B4O( cAlias,aRDA,aUsuario,aLote,lAtuProc,cAliasGui,dDTPRGU, dDATPAG )
EndIf

return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLTPEVAT
Retorna o Tipo Evento Atenção

@param		[cTipGui], caracter, BD6_TIPGUI 
@param		[cTipPre], caracter, BD5_TIPPRE
@author    Lucas Nonato
@since     18/08/2016
/*/
//------------------------------------------------------------------------------------------
Function PLTPEVAT(cTipGui,cTipPre,cCodPad,cCodPro)
Local cRet := ''
Do Case
	Case cTipGui == '01'//GUIA DE CONSULTA              
		cRet  := "1" //1 para Consulta
	Case cTipGui == '02'//GUIA DE SP_SADT / ODONTOLOGIA
		cRet  := IIF(cTipPre =="DEN","4","2") //2 - SP/SADT
	Case cTipGui == '03' //GUIA DE SOL. INTERNACAO       
		cRet  := "3" //3 - Internação 
	Case cTipGui == '05' //Resumo Internação       
		cRet  := "3" //3 - Internação 
	Case cTipGui == "06" //GUIA DE HONORARIO INDIVIDUAL        
		cRet  := "5" //5 - Honorarios 
	Otherwise
		cRet  := "2"
EndCase

If cRet == '2'  .And. PLSISCON(cCodPad,cCodPro)
	cRet := '1'
EndIf
		
Return cRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MONVLRBD7
No monitoramento eh considerado sempre o evento da GRI quando este tambem existe na GHI. 
Aqui eu vou retornar o valor do evento pago na GHI, pois na GRI ele tem motivo de bloqueio ou esta
bloqueado o pagamento 
@author    Lucas Nonato
@since     05/09/2016
/*/
//------------------------------------------------------------------------------------------
Static Function MONVLRBD7(pGuiInt,pOpeLot,pLotIni,pLotFin,pCodEmp,pCodPad,pCodPro,pDatPro,pHorPro,pFase)
Local nValorBD7 := 0
Local cQuery    := ""
Default pGuiInt := ""
Default pOpeLot := PlsIndPad()
Default pLotIni := ""
Default pLotFin := ""
Default pCodEmp := ""
Default pCodPad := ""
Default pCodPro := ""
Default pDatPro := ""
Default pHorPro := ""
Default pFase   := "4"

cQuery := "SELECT BD7_VLRPAG FROM " + RetSqlName("BD7") + " BD7 "
cQuery += " INNER JOIN " + RetSqlName("BD5") + " BD5 ON "
cQuery += "     BD5_FILIAL = BD7_FILIAL "
cQuery += " AND BD5_GUIINT = '" + pGuiInt + "'"
cQuery += " AND BD5_CODOPE = BD7_CODOPE "
cQuery += " AND BD5_CODLDP = BD7_CODLDP "
cQuery += " AND BD5_CODPEG = BD7_CODPEG "
cQuery += " AND BD5_NUMERO = BD7_NUMERO "
cQuery += " AND BD5_SITUAC = BD7_SITUAC "
cQuery += " AND BD5_FASE   = BD7_FASE   "
cQuery += " AND BD5.D_E_L_E_T_ = ' ' "
cQuery += " WHERE BD7_FILIAL  = '" + xFilial("BD5") + "' "
cQuery += "   AND BD7_OPELOT  = '" + pOpeLot + "' "
cQuery += "   AND BD7_NUMLOT >= '" + pLotIni + "'"
cQuery += "   AND BD7_NUMLOT <= '" + pLotFin + "'"
cQuery += "   AND BD7_CODEMP <> '" + pCodEmp + "'"
cQuery += "   AND BD7_CODPAD  = '" + pCodPad + "'"
cQuery += "   AND BD7_CODPRO  = '" + pCodPro + "'"
cQuery += "   AND BD7_DATPRO  = '" + pDatPro + "'"
cQuery += "   AND BD7_LIBERA <> '1' "
cQuery += "   AND BD7_FASE    >= '" + pFase + "' "
cQuery += "   AND BD7_SITUAC  = '1' "
cQuery += "   AND (BD7_BLOPAG <> '1' Or BD7_MOTBLO = ' ')"
cQuery += "   AND BD7_VLRPAG  > 0 "
cQuery += "   AND BD5_TIPGUI = '06'"
cQuery += "   AND BD7.D_E_L_E_T_ = ' '"
cQuery += "   AND BD5.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRBMON",.F.,.T.)

If !TRBMON->(Eof())
	nValorBd7 := TRBMON->BD7_VLRPAG
EndIf

TRBMON->(dbCloseArea())

Return nValorBd7

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TpRegEnv
Retorna o tipo de envio do monitoramento

@param		[cTipGui], caracter, BD6_TIPGUI 
@param		[cTipPre], caracter, BD5_TIPPRE
@author    Lucas Nonato
@since     18/08/2016
/*/
//------------------------------------------------------------------------------------------
Static Function TpRegEnv(cAlias, cAliasGui,nOpcao)
Local cTpReg	:= Iif(SubStr(cValToChar(__aRet[10]),1,1) == '1','3' ,'1' )//1- Inclusão,2-Alteração, 3-Exclusão

DEFAULT nOpcao := 1

If cTpReg == '1' .And. (nOpcao == 5 .Or. nOpcao == 6)
	cTpReg := '2' 
EndIf

Return cTpReg

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} RegOpeInt
Retorna o numero de registro da operadora intermediaria

@param		codigo da operadora 
@author		timoteo.bega
@since		06/01/2017
/*/
//------------------------------------------------------------------------------------------
Static Function RegOpeInt(cCodOpeInt,cCodRDA)
Local cRegANS			:= ""
Default cCodOpeInt	:= ""
Default cCodRDA		:= ""

If !Empty(cCodOpeInt)

	BA0->(dbSetOrder(1))//BA0_FILIAL+BA0_CODIDE+BA0_CODINT
	If BA0->(dbSeek(xFilial("BA0")+cCodOpeInt))
		cRegANS := BA0->BA0_SUSEP
	EndIf 

ElseIf !Empty(cCodRDA) .And. PlsCkInd("BA06")

	BA0->(dbSetOrder(6))//BA0_FILIAL+BA0_CODRDA
	If BA0->(dbSeek(xFilial("BA0")+cCodRDA))
		cRegANS := BA0->BA0_SUSEP
	EndIf 

EndIf

Return cRegAns

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} BuscaConPre
Consulta os contratos preestabelecidos cadastrados e chama a gravacao da B8Q

@author    timoteo.bega
@since     04/05/2017
/*/
//------------------------------------------------------------------------------------------
Static Function BuscaConPre(cIDCOPR,nVLRCON,cAlias,cRefIni,cRefFim,dDTPRGU)
Local	cSql		:= ""
Local	cAliSql	:= GetNextAlias()
Default	cIDCOPR	:= ""
Default	nVLRCON	:= 0
Default cAlias	:= ""
Default	cRefIni	:= STOD("  /  /   ")
Default	cRefFim	:= STOD("  /  /   ")
Default	dDTPRGU	:= STOD("  /  /   ")

cSql := "SELECT B8O_CODRDA, B8O_IDCOPR, B8O_IDCOPR, B8O_VLRCON, B8O_VIGINI, B8O_VIGFIM, B8P_CODPAD, B8P_CODPRO FROM " + RetSqlName("B8O") + " B8O INNER JOIN " + RetSqlName("B8P") + " B8P ON "
cSql += "B8P_FILIAL = B8O_FILIAL AND B8P_CODRDA = B8O_CODRDA AND B8P_IDCOPR = B8O_IDCOPR AND B8P_CODPAD = '" + (cAlias)->BD6_CODPAD + "' AND B8P_CODPRO = '" + (cAlias)->BD6_CODPRO + "' AND B8O.D_E_L_E_T_ = ' ' "
cSql += "WHERE B8O_FILIAL = '" + xFilial("B8O") + "' AND B8O_CODRDA = '" + (cAlias)->BD7_CODRDA + "' AND B8O.D_E_L_E_T_ = ' '"

If PLSM270QRY(cSql,cAliSql)
	While (cAliSql)->(Eof())
		If PLSINTVAL(cAliSql,"B8O_VIGINI","B8O_VIGFIM",dDTPRGU)
			cIDCOPR := (cAliSql)->B8O_IDCOPR
			nVLRCON := (cAliSql)->B8O_VLRCON
		EndIf
		(cAliSql)->(dbSkip())
	EndDo
	(cAliSql)->(dbCloseArea())
EndIf

Return
