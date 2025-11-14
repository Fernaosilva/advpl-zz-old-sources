#include "BIXDefs.ch"
#include "bixfatos.ch"

Static cAliasSRD := RetSqlName("SRD")
Static cAliasSRV := RetSqlName("SRV")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFolhaPag
Extrator para a Fato RH (Folha Pag) do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   24/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------             
function BIXFolhaPag(aParam)
	//Processa a tabela de Compras
	BIXFolhaPag():BIXFolhaPag(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFolhaPag
Classe do extrator para a fato RH (Folha Pag) do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   31/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXFolhaPag from BIXProcess
	
	method BIXFolhaPag() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFolhaPag
Construtor do extrator para a fato RH (Folha Pag) do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   31/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXFolhaPag(aParam) class BIXFolhaPag
	Local aParms := {}
	Local aFKs   := {}

	aAdd( aFKs, {"HLP_SINDIC"	, "RCE"})
	aAdd( aFKs, {"HLP_TURNO"	, "SR6"})
	aAdd( aFKs, {"HLP_COLABR"	, "SRA"})
	aAdd( aFKs, {"HLP_CCUSTO"	, "CTT"})
	aAdd( aFKs, {"HLP_INSTIT"	, "RA0"})
	aAdd( aFKs, {"HLP_INSTRU"	, "RA2"})
	aAdd( aFKs, {"HLP_CURSO"	, "RA1"})
	aAdd( aFKs, {"HLP_TIPCUR"	, "SQX"})
	aAdd( aFKs, {"HLP_CARGO"	, "SRJ"})
	aAdd( aFKs, {"HLP_SECAO"	, "SQB"})
	aAdd( aFKs, {"HLP_EVENTO"	, "SRV"})
	If AliasInDic("CC2")  
		aAdd( aFKs, {"HLP_REGIAO", "CC2"} )
	EndIf	
	aAdd( aFKs, {"HLP_NIVHIE"	, LK_EMPTY})
	aAdd( aFKs, {"HLP_EVENTO"	, LK_EMPTY}) 
	aAdd( aFKs, {"HLP_PLCCST"	, LK_EMPTY}) 
	aAdd( aFKs, {"HLP_LOCALI"	, LK_EMPTY})
	aAdd( aFKs, {"HLP_PRESRV"	, LK_EMPTY})
	aAdd( aFKs, {"HLP_PLOTAC"	, LK_EMPTY})
	aAdd( aFKs, {"HLP_ULOTAC"	, LK_EMPTY})				

	::BIXProcess(aParam, aFKs, "HLP")

return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   24/11/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFolhaPag
	Local aMoedas		:= BIXGetMoeFato(::cTabStage)
	Local aVldHLP       := {}
	Local aVldSRV       := {}
	Local aVldReg		:= {}
	Local cMoeda		:= ""
	Local cMsg          := ""   
	Local nInd      	:= 1           
	Local lRHR			:= AliasInDic("RHR")
	Local aInterval		:= BIXInterval( cDataDe, cDataAte ) 
	Local nI			:= 0
	Local nQHREXT 		:= 0
	Local nQHRTRB 		:= 0
	Local nVHREXT 		:= 0
	Local nVHRTRB 		:= 0
	Local nVENCEM		:= 0
	Local nVENCCB		:= 0
	Local nVFLHPG		:= 0
	Local nVDESFP		:= 0
	Local nVBENCB		:= 0
	Local nVBENEM		:= 0
	Local aFXSal 		:= {}
	Local aFxEta 		:= {}
	Local aTpCasa 		:= {}
	Local aTpCarg 		:= {}	

	Private cRetAlias := getNextAlias()
	Private cAuxAlias := getNextAlias()  	

	aAdd(aVldHLP, { "RCE" , 1 , {"(cRetAlias)->RA_SINDICA"}         , ID_MSGSINDI , {"RCE_CODIGO"} , .T. } ) // Dimensão Sindicato
	aAdd(aVldHLP, { "SR6" , 1 , {"(cRetAlias)->RA_TNOTRAB"}         , ID_MSGTURNO , {"R6_TURNO"}   , .T. } ) // Dimensão Turno
	aAdd(aVldHLP, { "CTT" , 1 , {"(cRetAlias)->RA_CC"}              , ID_MSGCEDCU , {"CTT_CUSTO"}  , .T. } ) // Dimensão Centro de Custo
	aAdd(aVldHLP, { "SRJ" , 1 , {"(cRetAlias)->RA_CODFUNC"}         , ID_MSGCARGO , {"RJ_FUNCAO"}  , .T. } ) // Dimensão Cargo
	aAdd(aVldHLP, { "SX5" , 1 , {"'28'", "(cRetAlias)->RA_CATFUNC"} , ID_MSGCATSA , {"HLP_CATSAL"} , .T. } ) // Dimensão Categoria Salarial
	aAdd(aVldHLP, { "SX5" , 1 , {"'33'", "(cRetAlias)->RA_ESTCIVI"} , ID_MSGESTCI , {"HLP_ESTCIV"} , .T. } ) // Dimensão Estado Civil
	aAdd(aVldHLP, { "SX5" , 1 , {"'26'", "(cRetAlias)->RA_GRINRAI"} , ID_MSGGRINS , {"HLP_GRAINS"} , .T. } ) // Dimensão Grau de Instrução
	aAdd(aVldHLP, { "SX5" , 1 , {"'38'", "(cRetAlias)->RA_TIPOADM"} , ID_MSGRELTR , {"HLP_RELTRB"} , .T. } ) // Dimensão Relação Trabalho
	aAdd(aVldHLP, { "SX5" , 1 , {"'31'", "(cRetAlias)->RA_SITFOLH"} , ID_MSGSITCO , {"HLP_SITCLB"} , .T. } ) // Dimensão Situação do Colaborador
	aAdd(aVldHLP, { "SQB" , 1 , {"(cRetAlias)->RA_DEPTO"}           , ID_MSGSECAO , {"QB_DEPTO"}   , .T. } ) // Dimensão Seção
	
	aAdd(aVldSRV, { "SRV" , 1 , {"SRD->RD_PD"}              , ID_MSGEVENT , {"RV_COD"}     , .T. } ) // Dimensão Evento

	if lRHR
		chkfile("RHR")
		RHR->( dbSetOrder(1) )
	else
    	SysOut('BIXFolhaPag', STR0025, WARNING)     
       	lRHR := .F.
    endif	

	//-------------------------------------------------------------------
	// Carrega o conteúdo das faixas  
	//-------------------------------------------------------------------
	aFXSal 	:= aBIToken( BIXGetParam( PARM_FAIXA_SALARIAL, "C", "" ), ";", .F. )	
	aFXEta 	:= aBIToken( BIXGetParam( PARM_FAIXA_ETARIA, "C", "" ), ";", .F. )
	aTpCasa := aBIToken( BIXGetParam( PARM_TEMPO_CASA, "C", "" ), ";", .F. )
	aTpCarg := aBIToken( BIXGetParam( PARM_TEMPO_CARGO, "C", "" ), ";", .F. )

	BIXLogMsgRej("BIXFolhaPag",GetMsg(ID_MSGINIEXTR) + " SRA." + CRLF)

	For nI := 1 to len(aInterval)
		BIXMainFlow( cRetAlias )

		While (cRetAlias)->(! EoF() )
			nQHREXT 		:= 0
			nQHRTRB 		:= 0
			nVHREXT 		:= 0
			nVHRTRB 		:= 0
			nVENCEM		:= 0
			nVENCCB		:= 0
			nVFLHPG		:= 0
			nVDESFP		:= 0
			nVBENCB		:= 0
			nVBENEM		:= 0

			cMsg := GetMsg(ID_MSGANFUN) + (cRetAlias)->RA_MAT  + " Recno: " + AllTrim(Str((cRetAlias)->ID)) // Mensagem para LOG inicial de registro rejeitado

			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegiao( "SRA", 'HLP', (cRetAlias)->RA_NATURAL, , , cRetAlias )
			BIXVldIntegridade( cAlias, @aVldReg )
			
	  		//-------------------------------------------------------------------
			// Verifica a integridade referencial das dimensões.  
			//-------------------------------------------------------------------
			BIXVldIntegridade(cAlias, @aVldSRV, "SRD", xFilial("SRD") + (cRetAlias)->RA_MAT )
			BIXVldIntegridade(cAlias, @aVldHLP) // Valida os demais Lookups da fato
			
			BIXCriaLog({aVldHLP, aVldReg}, cMsg)        // Cria/gera as informações no arquivo de Log  		

			//-------------------------------------------------------------------
			// Executa o subfluxo 
			//-------------------------------------------------------------------  	
			BIXSubFlow( cAuxAlias, (cRetAlias)->RA_MAT, Left(Dtos(aInterval[nI][1]), 6), Left(Dtos(aInterval[nI][2]), 6) )

			While (cAuxAlias)->(! EoF() )				
				If (cAuxAlias)->RV_HE == 'S'          
					If (cAuxAlias)->RD_TIPO1 == 'H' 
						nQHREXT += (cAuxAlias)->RD_HORAS       // Qtde Horas Extras        
					ElseIf (cAuxAlias)->RD_TIPO1 == 'D' 
						nQHREXT += ((cAuxAlias)->RD_HORAS * 8) // Qtde Horas Extras
					EndIf
					
					nVHREXT += (cAuxAlias)->RD_VALOR			// Vl Horas Extras
					
				ElseIf (cAuxAlias)->RV_CODFOL == '0031' .Or. (cAuxAlias)->RV_CODFOL == '0032' .Or. (cAuxAlias)->RV_CODFOL == '0033'
					 
					// Qtde Horas Trabalhadas 
					If (cAuxAlias)->RD_TIPO1 == 'H' 
						nQHRTRB += (cAuxAlias)->RD_HORAS
					ElseIf (cAuxAlias)->RD_TIPO1 == 'D' 
						nQHRTRB += ((cAuxAlias)->RD_HORAS * 8)
					EndIf
				    
					nVHRTRB += (cAuxAlias)->RD_VALOR			// Vl Horas Trabalhadas
				EndIf
				
				// Vl Encargos Empresa
				If	(cAuxAlias)->RV_CODFOL == '0148' .Or. (cAuxAlias)->RV_CODFOL == '0229' .Or. ;
					(cAuxAlias)->RV_CODFOL == '0943' .Or. (cAuxAlias)->RV_CODFOL == '0973'
					
					nVENCEM += (cAuxAlias)->RD_VALOR
				EndIf
								
				// Vl Encargos Colaborador
				If	(cAuxAlias)->RV_CODFOL == '0064' .Or. (cAuxAlias)->RV_CODFOL == '0065' .Or. (cAuxAlias)->RV_CODFOL == '0066' .Or. ;
					(cAuxAlias)->RV_CODFOL == '0067' .Or. (cAuxAlias)->RV_CODFOL == '0070' .Or. (cAuxAlias)->RV_CODFOL == '0071'
					
					nVENCCB += (cAuxAlias)->RD_VALOR
				EndIf
				
				// Vl Folha Pagamento
				If (cAuxAlias)->RV_TIPOCOD == '1'
					nVFLHPG += (cAuxAlias)->RD_VALOR 
				ElseIf (cAuxAlias)->RV_TIPOCOD == '2'
					nVFLHPG +=  ((cAuxAlias)->RD_VALOR * -1) 
				EndIf
			
				// Vl Desconto Folha Pagamento
				If (cAuxAlias)->RV_TIPOCOD == '2'
					nVDESFP += (cAuxAlias)->RD_VALOR 
				EndIf

				// Vl Benefícios Colaborador
				If (cAuxAlias)->RV_CODFOL == '0156' .Or. (cAuxAlias)->RV_CODFOL == '0050' .Or. (cAuxAlias)->RV_CODFOL == '0051'
					nVBENCB += (cAuxAlias)->RD_VALOR
												
					If lRHR .and. RHR->( MsSeek( xFilial("RHR") + (cRetAlias)->RA_MAT) ) 
						While RHR->( !Eof() ) .And. RHR->RHR_MAT == (cRetAlias)->RA_MAT .And. RHR->RHR_FILIAL == xFilial("RHR")
							nVBENCB += RHR->RHR_VLRFUN
						
							RHR->( dbSkip() )
						EndDo
					EndIf
				EndIf
				
				// Vl Beneficios Empresa
				If (cAuxAlias)->RV_CODFOL == '0210' .Or. (cAuxAlias)->RV_CODFOL == '0211' .Or. (cAuxAlias)->RV_CODFOL == '0212'
					nVBENEM += (cAuxAlias)->RD_VALOR
												
					If lRHR .and. RHR->( MsSeek( xFilial("RHR") + (cRetAlias)->RA_MAT) ) 
						While RHR->( !Eof() ) .And. RHR->RHR_MAT == (cRetAlias)->RA_MAT .And. RHR->RHR_FILIAL == xFilial("RHR")
							nVBENEM += RHR->RHR_VLREMP
						
							RHR->( dbSkip() )
						EndDo
					EndIf
				EndIf
				(cAuxAlias)->( dbSkip() )
			EndDo
			(cAuxAlias)->(DbCloseArea())					 	  		
			
			For nInd := 1 To Len(aMoedas)
				cMoeda := aMoedas[nInd]
	
				(cAlias)->( dbAppend() )
				
				BIXGravaLookUp(cAlias, aVldSRV) // Grava Lookup da fato			
				BIXGravaLookUp(cAlias, aVldHLP) // Grava Lookup da fato
				BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
	
				(cAlias)->HLP_MOEDA  := cMoeda                                                                           		// Dimensão Moeda
				(cAlias)->RA_MAT     := (cRetAlias)->RA_MAT                                                                      // Dimensão Colaborador
				(cAlias)->HLP_FXASAL := BIXLoadFaixa( PARM_FAIXA_SALARIAL, (cRetAlias)->RA_SALARIO, @aFxSal )                             // Dimensão Faixa Salarial
				(cAlias)->HLP_FXAETA := BIXLoadFaixa( PARM_FAIXA_ETARIA, DateDiffYMD((cRetAlias)->RA_NASC, aInterval[nI][2])[1], @aFxEta )  // Dimensão Faixa Etária
				(cAlias)->HLP_TPCASA := BIXLoadFaixa( PARM_TEMPO_CASA, DateDiffYMD((cRetAlias)->RA_ADMISSA, aInterval[nI][2])[1], @aTpCasa ) // Dimensão Tempo Casa
				(cAlias)->HLP_TPCARG := BIXLoadFaixa( PARM_TEMPO_CARGO, BIXRetTPCARG((cRetAlias)->RA_MAT, aInterval[nI][2]), @aTpCarg )      // Dimensão Tempo Cargo
	
				// Dimensão Mão de Obra
				If SRJ->( MsSeek( xFilial("SRJ") + (cRetAlias)->RA_CODFUNC) ) .And. !Empty(SRJ->RJ_MAOBRA)
					(cAlias)->HLP_TIPMOB := SRJ->RJ_MAOBRA
				Endif
	
				// Indicadores
				(cAlias)->HLP_DATA   := IIf( !Empty(aInterval[nI][2]), aInterval[nI][2], DATE_EMPTY ) // Data do Periodo Informado (Mês/Ano)
				(cAlias)->HLP_QHRPRV := (cRetAlias)->RA_HRSMES                                            // Qtde Horas Previstas
				(cAlias)->HLP_QDEPEN := Val((cRetAlias)->RA_DEPIR)                                        // Qtde Dependentes
				(cAlias)->HLP_VEVESP := NUM_EMPTY                                                 // Vl Eventos Especiais
	
				// Inicializando Indicadores
				(cAlias)->HLP_QHRTRB := nQHRTRB
				(cAlias)->HLP_VHRTRB := BIXConvMoeda(nVHRTRB, 1, cMoeda, (cAlias)->HLP_DATA) 	// Vl Horas Trabalhadas
				(cAlias)->HLP_QHREXT := nQHREXT
				(cAlias)->HLP_VHREXT := BIXConvMoeda(nVHREXT, 1, cMoeda, (cAlias)->HLP_DATA) 	// Vl Horas Extras
				(cAlias)->HLP_VDESFP := BIXConvMoeda(nVDESFP, 1, cMoeda, (cAlias)->HLP_DATA) 	// Vl Desconto Folha Pagamento
				(cAlias)->HLP_QCBCAL := 0
				(cAlias)->HLP_QCBNCA := 0
				(cAlias)->HLP_VFLHPG := BIXConvMoeda(nVFLHPG, 1, cMoeda, (cAlias)->HLP_DATA) 	// Vl Folha Pagamento
				(cAlias)->HLP_VENCEM := BIXConvMoeda(nVENCEM, 1, cMoeda, (cAlias)->HLP_DATA) 	// Vl Encargos Empresa
				(cAlias)->HLP_VENCCB := BIXConvMoeda(nVENCCB, 1, cMoeda, (cAlias)->HLP_DATA)	// Vl Encargos Colaborador
				(cAlias)->HLP_VBENCB := BIXConvMoeda(nVBENCB, 1, cMoeda, (cAlias)->HLP_DATA)	// Vl Benefícios Colaborador
				(cAlias)->HLP_VBENEM := BIXConvMoeda(nVBENEM, 1, cMoeda, (cAlias)->HLP_DATA)	// Vl Beneficios Empresa
				
				If (cAlias)->HLP_VFLHPG != 0 .Or. (cAlias)->HLP_VBENCB != 0 .Or. (cAlias)->HLP_VBENEM != 0 .Or. (cAlias)->HLP_VDESFP != 0 .Or.;
				   (cAlias)->HLP_VENCCB != 0 .Or. (cAlias)->HLP_VENCEM != 0 .Or. (cAlias)->HLP_VEVESP != 0 .Or. (cAlias)->HLP_VHREXT != 0 .Or.;
				   (cAlias)->HLP_VHRTRB != 0 
				   
					(cAlias)->HLP_QCBCAL := 1 // Qtde Colaboradores Calculados com movimentacoes
				Else
					(cAlias)->HLP_QCBNCA := 1 // Qtde Colaboradores Não Calculados
				EndIf 
			Next nInd
			(cRetAlias)->( dbSkip() )    
		EndDo
		(cRetAlias)->(DbCloseArea())	
	Next

	BIXLogMsgRej("BIXFolhaPag",GetMsg(ID_MSGFINET))

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
No fluxo principal serão considerados todos os registros da tabela SRA 
(Funcionários) da filial corrente.

@param cRetAlias	Alias de retorno da query

@author  Marcia Junko
@version P11 
@since   03/11/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias )
	Local cQuery 	:= ""

	cQuery := "SELECT RA_MAT, RA_SALARIO, RA_NASC, RA_ADMISSA, RA_CODFUNC, RA_HRSMES, " + ;
		"RA_DEPIR, RA_SINDICA, RA_TNOTRAB, RA_CC, RA_CODFUNC, RA_CATFUNC, RA_ESTCIVI, " + ;
		"RA_GRINRAI, RA_TIPOADM, RA_SITFOLH, RA_DEPTO, RA_NATURAL, R_E_C_N_O_ ID " + ;
		"FROM " + RetSQLName("SRA") + " SRA " + ;
		"WHERE RA_FILIAL = '" + xFilial("SRA") + "' " + ;
			"AND SRA.D_E_L_E_T_ = ' ' " + ;
			"ORDER BY RA_FILIAL, RA_MAT"

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cQuery := ChangeQuery( cQuery )
	
	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	
	
	//-------------------------------------------------------------------
	// Converte os campos do tipo data. 
	//-------------------------------------------------------------------  	
	TcSetField( cRetAlias, "RA_NASC"	, "D", 8, 0 ) 		
	TcSetField( cRetAlias, "RA_ADMISSA"	, "D", 8, 0 )
Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Fluxo auxiliar para onter o histórico de movimentações de 
determinado funcionário.

@param cAuxAlias	Alias de retorno da query
@param cMatricula	Matrícula do funcionário para pesquisa
@param cDataDe		Data início para retorno dos registros
@param cDataAte		Data fim para retorno dos registros

@author  Marcia Junko
@version P11 
@since   03/11/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXSubFlow( cAuxAlias, cMatricula, cDataDe, cDataAte )
	Local cQuery 	:= ""

	cQuery := "SELECT RD_PD, RD_TIPO1, RD_HORAS, RD_VALOR, " + ; 
		"RV_HE, RV_CODFOL, RV_TIPOCOD " + ;
		"FROM " + cAliasSRD + " SRD " + ;
		"INNER JOIN " + cAliasSRV + " SRV " + ;
			"ON RV_FILIAL = '" + xFilial("SRV") + "' " + ;
			"AND RV_COD = RD_PD " + ;
			"AND RV_TIPOCOD <> '3' " + ;
			"AND SRV.D_E_L_E_T_ = ' ' " + ;
		"WHERE RD_FILIAL = '" + xFilial("SRD") + "' " + ;	
			"AND RD_MAT = '" + cMatricula + "' " + ;
			"AND RD_DATARQ >= '" + cDataDe + "' " + ;
			"AND RD_DATARQ <= '" + cDataAte + "' " + ;
			"AND SRD.D_E_L_E_T_ = ' '"

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cQuery := ChangeQuery( cQuery )

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cAuxAlias, .T., .T.)       	
	
Return NIL