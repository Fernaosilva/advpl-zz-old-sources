#include "BIXDefs.ch"
#include "bixfatos.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVidaProfissional
Extrator para a Fato RH (Vida Profissional) do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   24/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
@obs Função de extração mensal sempre informar cDataDe e cDataAte como periodo mensal	
/*/
//-------------------------------------------------------------------             
function BIXVidaProfissional(aParam)
	
	// processa a tabela de Compras
	BIXVidaProfissional():BIXVidaProfissional(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVidaProfissional
Classe do extrator para a fato RH (Vida Profissional) do Projeto Extrator TOTVS B.I.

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
Class BIXVidaProfissional from BIXProcess
	
	method BIXVidaProfissional() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVidaProfissional
Construtor do extrator para a fato RH (Vida Profissional) do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   31/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
@obs Função de extração mensal sempre informar cDataDe e cDataAte como periodo mensal	
/*/
//-------------------------------------------------------------------
method BIXVidaProfissional(aParam) class BIXVidaProfissional
	Local aParms := {}
	Local aFKs 	 := {}
	
	aAdd( aFKs, {"HLQ_CCUSTO"	, "CTT"})
	aAdd( aFKs, {"HLQ_TURNO"	, "SR6"})
	aAdd( aFKs, {"HLQ_SINDIC"	, "RCE"})
	aAdd( aFKs, {"HLQ_COLABR"	, "SRA"})
	aAdd( aFKs, {"HLQ_CARGO"	, "SRJ"})
	aAdd( aFKs, {"HLQ_SECAO"	, "SQB"})
	aAdd( aFKs, {"HLQ_CATSAL"	, "SX5"})
	aAdd( aFKs, {"HLQ_ESTCIV"	, "SX5"})
	aAdd( aFKs, {"HLQ_GRAINS"	, "SX5"})
	If AliasInDic("CC2") 
		aAdd( aFKs, {"HLQ_REGIAO", "CC2"} )
	Else
		aAdd( aFKs, {"HLQ_REGIAO", "SX5"} )	
	EndIf
	aAdd( aFKs, {"HLQ_RELTRB", "SX5"} )
	aAdd( aFKs, {"HLQ_SITCLB", "SX5"} )
	aAdd( aFKs, {"HLQ_NIVHIE"	, LK_EMPTY})
	aAdd( aFKs, {"HLQ_PLCCST"	, LK_EMPTY})          
	aAdd( aFKs, {"HLQ_MOTMOV"	, LK_EMPTY})
	aAdd( aFKs, {"HLQ_TIPMOT"	, LK_EMPTY})
	aAdd( aFKs, {"HLQ_PRESRV"	, LK_EMPTY})
	aAdd( aFKs, {"HLQ_PLOTAC"	, LK_EMPTY})	
	aAdd( aFKs, {"HLQ_ULOTAC"	, LK_EMPTY})
	aAdd( aFKs, {"HLQ_LOCALI"	, LK_EMPTY})			

	//Permitir somente periodos mensais
	aParms := BIXBEVMonth(aParam, STR0001 + "(HLQ)") // "Vida Profissional "
	
	::BIXProcess(aParms, aFKs, "HLQ")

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
@obs Função de extração mensal sempre informar cDataDe e cDataAte como periodo mensal 
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXVidaProfissional
	Local aMoedas    	:= BIXGetMxF(::cTabStage)
	Local aVldHLQ    	:= {}
	Local aVldReg	 	:= {}
	Local aExcessao  	:= {}
	Local prevAlias  	:= GetArea()
	Local cMoeda     	:= ""
	Local cMsg       	:= ""
	Local cCargo     	:= ""
	Local cFuncao    	:= ""
	Local cMesAtu    	:= Month2STR(StoD(cDataDe))
	Local dDataAlt   	:= Stod("//") 
	Local nInd       	:= 1
	Local nSalAtu    	:= 0
	Local nValHrs    	:= 0
	Local lPromo     	:= .F.
	Local aPerA			:= {}
	Local aPerF			:= {}
	Local nPos 			:= 0
	Local cCod318 		:= FGetCodFol("0318")
	Local nDCalcM	 	:= 0
	Local aFXSal 	  	:= {}	
	Local aFXEta 	  	:= {}
	Local aTpCasa 	  	:= {}
	Local aTpCarg 	  	:= {}
	Local lDemis	  	:= .F.
	Local lRecebDemis	:= .F.	

	Private cAuxAlias 	:= getNextAlias()
	Private cMainAlias 	:= getNextAlias()	

	aAdd(aVldHLQ, { "SX5" , 1 , {"'28'", "(cMainAlias)->RA_CATFUNC"} , "HJT" , {"HLQ_CATSAL"} , .T. } ) // Dimensão Categoria Salarial
	aAdd(aVldHLQ, { "CTT" , 1 , {"(cMainAlias)->RA_CC"}              , "HJ5" , {"CTT_CUSTO"}  , .T. } ) // Dimensão Centro de Custo
	aAdd(aVldHLQ, { "SR6" , 1 , {"(cMainAlias)->RA_TNOTRAB"}         , "HJU" , {"R6_TURNO"}   , .T. } ) // Dimensão Turno
	aAdd(aVldHLQ, { "RCE" , 1 , {"(cMainAlias)->RA_SINDICA"}         , "HJV" , {"RCE_CODIGO"} , .T. } ) // Dimensão Sindicato
	aAdd(aVldHLQ, { "SX5" , 1 , {"'31'", "(cMainAlias)->RA_SITFOLH"} , "HKA" , {"HLQ_SITCLB"} , .T. } ) // Dimensão Situação do Colaborador
	aAdd(aVldHLQ, { "SRJ" , 1 , {"(cMainAlias)->RA_CODFUNC"}         , "HJP" , {"RJ_FUNCAO"}  , .T. } ) // Dimensão Cargo
	aAdd(aVldHLQ, { "SX5" , 1 , {"'33'", "(cMainAlias)->RA_ESTCIVI"} , "HKE" , {"HLQ_ESTCIV"} , .T. } ) // Dimensão Estado Civil			
	aAdd(aVldHLQ, { "SX5" , 1 , {"'26'", "(cMainAlias)->RA_GRINRAI"} , "HK9" , {"HLQ_GRAINS"} , .T. } ) // Dimensão Grau de Instrução
	aAdd(aVldHLQ, { "SX5" , 1 , {"'38'", "(cMainAlias)->RA_TIPOADM"} , "HKD" , {"HLQ_RELTRB"} , .T. } ) // Dimensão Relação Trabalho
	aAdd(aVldHLQ, { "SQB" , 1 , {"(cMainAlias)->RA_DEPTO"}           , "HQ0" , {"QB_DEPTO"}   , .T. } ) // Dimensão Seção
	
	chkfile("SRA")         // Funcionarios
	SRA->( dbSetOrder(1) ) // Filial + RA_MAT
	
	chkfile("SR3")         // Historico Valores Salariais
	SR3->( dbSetOrder(1) ) // R3_FILIAL + R3_MAT + DTOS(R3_DATA) + R3_TIPO + R3_PD
	
	chkfile("SR7")         // Historico Alteracoes Salariais
	SR7->( dbSetOrder(1) ) // R7_FILIAL + R7_MAT + DTOS(R7_DATA) + R7_TIPO
	
	chkfile("SRF")         // Programacao de Férias
	SRF->( dbSetOrder(1) ) // RF_FILIAL + RF_MAT + DTOS(RF_DATABAS) + RF_PD
	
	chkfile("SRR")         // Itens de Férias e Rescis§es
	SRR->( dbSetOrder(9) ) // RR_FILIAL+RR_MAT+RR_TIPO3+RR_PERIODO+RR_ROTEIR+RR_SEMANA+RR_PD+RR_CC+RR_ITEM+RR_CLVL+RR_SEQ+DTOS(RR_DATA)                                                       
	
	chkfile("SRV")         // Verbas	
	SRV->( dbSetOrder(1) ) // RV_FILIAL + RV_COD
	
	chkfile("SRB")         // Dependentes	
	SRB->( dbSetOrder(1) ) // RB_FILIAL + RB_MAT
	
	chkfile("SR8")         // Controle de Ausencias
	SR8->( dbSetOrder(3) ) // R8_FILIAL+R8_MAT+R8_PER+R8_NUMPAGO                                                                                                                              
	
	chkfile("SRJ")         // Funções
	SRJ->( dbSetOrder(1) ) // RJ_FILIAL + RJ_FUNCAO
	
	chkfile("SRD")
	SRD->( dbSetOrder(1) )
	
	chkfile("SRE")
	SRE->( dbSetOrder(3) )
	
	aFXSal := aBIToken( BIXParInfo( PARM_FAIXA_SALARIAL, "C", "" ), ";", .F. )	
	aFXEta := aBIToken( BIXParInfo( PARM_FAIXA_ETARIA, "C", "" ), ";", .F. )
	aTpCasa := aBIToken( BIXParInfo( PARM_TEMPO_CASA, "C", "" ), ";", .F. )
	aTpCarg := aBIToken( BIXParInfo( PARM_TEMPO_CARGO, "C", "" ), ";", .F. )	

	//-------------------------------------------------------------------
	// Carrega os perídos abertos e fechados 
	//-------------------------------------------------------------------
	fRetPerComp( Subs(cDataDe, 5, 2), Subs(cDataDe, 1, 4), , , , @aPerA, @aPerF ) 

	BIXMainFlow( cMainAlias, cDataDe, cDataAte )
		    
	While (cMainAlias)->(! EoF() ) 
		nPos := 0
		nDCalcM := 0

		//Verifica se o colaborador foi demitido no período
		lDemis := .F.
		If (cMainAlias)->RA_DEMISSA >= stod(cDataDe) .And. (cMainAlias)->RA_DEMISSA <= stod(cDataAte)
	    	BIXSubFlow( cAuxAlias, (cMainAlias)->RA_MAT, cDataDe, cDataAte )
	    	//Verifica se a demissão acusada é por causa de transferência, se sim, não considera o colaborador na extração
	    	If (cAuxAlias)->(! Eof() )
	    		(cAuxAlias)->(DbCloseArea())
				(cMainAlias)->(dBSkip())
				Loop
			Else
				(cAuxAlias)->(DbCloseArea())
				lDemis := .T.
			Endif	    
	    EndIf

		//Verifica se o colaborador foi transferido
		If ( RIGHT((cMainAlias)->RA_TIPOADM, 1) == "C"  )
	    	BIXSubFlow( cAuxAlias, (cMainAlias)->RA_MAT, cDataAte, '', .T. ) //DataAte será o início da busca, assumindo papel de DataDe
	    	//Verifica se o colaborador não veio para a filial de extração somente após a data de ref. da extração
	    	If (cAuxAlias)->(! Eof() )
	    		(cAuxAlias)->(DbCloseArea())
				(cMainAlias)->(dBSkip()) //Não será considerado por não fazer parte da filial na data
				Loop
			Else
				(cAuxAlias)->(DbCloseArea())
			Endif	    
	    EndIf		
		
		//-------------------------------------------------------------------
		// Valida o relacionamento com a região geográfica.  
		//-------------------------------------------------------------------
		aVldReg := BIXVldRegGeo( 'SRA', 'HLQ', (cMainAlias)->RA_NATURAL )
		BIXVldIntegridade( cAlias, @aVldReg ) // talvez
				
		BIXVldIntegridade(cAlias, aVldHLQ) // Valida os demais Lookups da fato
		
		For nInd := 1 To Len(aMoedas)
			cMoeda  := aMoedas[nInd][1]
			
			nSalAtu  := 0   // Controle para comparação do histórico salarial 
			nValHrs  := 0
			lPromo   := .F. // Indica True caso tenha havido alteração de cargo/função e salario na mesma data 
			dDataAlt := Stod("//") 

			(cAlias)->( dbAppend() )
			
			BIXGravaLookUp(cAlias, aVldHLQ) // Grava Lookup da fato			
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
				 
			(cAlias)->HLQ_MOEDA  := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado
			(cAlias)->RA_MAT     := (cMainAlias)->RA_MAT                                                                       // Dimensão Colaborador			
			(cAlias)->HLQ_FXAETA := BIXParGetFaixa( PARM_FAIXA_ETARIA, DateDiffYMD((cMainAlias)->RA_NASC, stod(cDataAte))[1], @aFxEta )   // Dimensão Faixa Etária
			(cAlias)->HLQ_FXASAL := BIXParGetFaixa( PARM_FAIXA_SALARIAL, (cMainAlias)->RA_SALARIO, @aFxSal )                              // Dimensão Faixa Salarial
			(cAlias)->HLQ_TPCASA := BIXParGetFaixa( PARM_TEMPO_CASA, DateDiffYMD((cMainAlias)->RA_ADMISSA, stod(cDataAte))[1], @aTpCasa )  // Dimensão Tempo de Casa
			(cAlias)->HLQ_TPCARG := BIXParGetFaixa( PARM_TEMPO_CARGO, BIXRetTPCARG((cMainAlias)->RA_MAT, Stod(cDataAte)), @aTpCarg )       // Dimensão Tempo Cargo
			
			// Dimensão Mão de Obra
			If SRJ->( MsSeek( xFilial("SRJ") + (cMainAlias)->RA_CODFUNC) ) .And. !Empty(SRJ->RJ_MAOBRA)
			   (cAlias)->HLQ_TIPMOB := SRJ->RJ_MAOBRA
			Endif

			// Indicadores 
			(cAlias)->HLQ_QAMSAL := 0 // Qtde Aumento Salarial 
			(cAlias)->HLQ_VAMSAL := 0 // Vl Aumento Salarial
			(cAlias)->HLQ_QPROMO := 0 // Qtde Promovidos 
			(cAlias)->HLQ_VCBDEM := 0 // Vl Custo Bruto Demissão 
			(cAlias)->HLQ_VCLDEM := 0 // Vl Custo Líquido Demissão 
			(cAlias)->HLQ_QDEPEN := 0 // Qtde Dependentes 
			(cAlias)->HLQ_QHRAFT := 0 // Qtde Horas Afastamento
			(cAlias)->HLQ_QDFERI := 0 // Qtde Dias Férias
			(cAlias)->HLQ_QDFAVC := 0 // Qtde Dias Férias a Vencer 
			(cAlias)->HLQ_QDFVCD := 0 // Qtde Dias Férias Vencidas 

			(cAlias)->HLQ_DATA   := IIf( !Empty(Stod(cDataAte)), Stod(cDataAte), DATE_EMPTY ) // Data da Extração 			
			(cAlias)->HLQ_QHRPRV := (cMainAlias)->RA_HRSMES                                            // Horas Previstas 
			(cAlias)->HLQ_QTRANS := NUM_EMPTY                                                 // Qtde Transferência Setor
			(cAlias)->HLQ_QTRANL := NUM_EMPTY                                                 // Qtde Transferência Localidade 
			
			// Qtde Colaboradores Admitidos
			If (cMainAlias)->RA_ADMISSA >= stod(cDataDe) .And. (cMainAlias)->RA_ADMISSA <= stod(cDataAte)
				(cAlias)->HLQ_QCBADM := 1	
			Else
				(cAlias)->HLQ_QCBADM := 0
			EndIf
			
			// Qtde Colaboradores Demitidos
			If lDemis
				(cAlias)->HLQ_QCBDEM := 1	
			Else
				(cAlias)->HLQ_QCBDEM := 0
			EndIf
			
			SR3->( MsSeek( xFilial("SR3") + (cMainAlias)->RA_MAT + cDataDe, .T. ) )
			While SR3->(! EoF() ) .And.  SR3->R3_MAT == (cMainAlias)->RA_MAT .And. SR3->R3_DATA <= stod(cDataAte) .And. SR3->R3_FILIAL == xFilial("SR3")
				If nSalAtu == 0
					SR3->( dbSkip(-1) )
					If SR3->R3_MAT == (cMainAlias)->RA_MAT .And. SR3->R3_FILIAL == xFilial("SR3")
						nSalAtu := SR3->R3_VALOR
						SR3->( dbSkip() )
					Else
						SR3->( dbSkip() )
						nSalAtu := SR3->R3_VALOR
					EndIf
				EndIf
				
				If SR3->R3_VALOR > nSalAtu
					(cAlias)->HLQ_VAMSAL += BIXConvValor((SR3->R3_VALOR - nSalAtu), 1, cMoeda, SR3->R3_DATA) // Vl Aumento Salarial
					
					nSalAtu  := SR3->R3_VALOR                         // Atualiza o salario
					dDataAlt := SR3->R3_DATA                          // Data da alteração
				EndIf
             
				If SR7->(MsSeek( xFilial("SR7") + (cMainAlias)->RA_MAT + Dtos(SR3->R3_DATA)))
					SR7->( dbSkip(-1) )
					If SR7->R7_MAT == (cMainAlias)->RA_MAT .And. SR7->R7_FILIAL == xFilial("SR7")
						cCargo  := SR7->R7_CARGO
						cFuncao := SR7->R7_FUNCAO
						SR7->( dbSkip() )
					Else
						SR7->( dbSkip() )
						cCargo  := SR7->R7_CARGO
						cFuncao := SR7->R7_FUNCAO						
					EndIf
					
					While SR7->(!Eof()) .And. SR7->R7_MAT == (cMainAlias)->RA_MAT .And. SR7->R7_DATA == SR3->R3_DATA .And. SR7->R7_FILIAL == xFilial("SR7")
						If SR7->R7_CARGO <> cCargo .Or. SR7->R7_FUNCAO <> cFuncao
							(cAlias)->HLQ_QRELOQ := 1 // Qtde Realocação
							
							// Indica que houve alteração de cargo ou função na mesma data da ação salarial (foi promovido)
							If dDataAlt == SR7->R7_DATA
								lPromo := .T. 
								exit
							EndIf
						EndIf
						SR7->( dbSkip() )
					EndDo
				EndIf
				SR3->( dbSkip() )
			EndDo

			If (cAlias)->HLQ_VAMSAL > 0
				(cAlias)->HLQ_QAMSAL := 1 // Qtde Aumento Salarial
			EndIf

			If (cAlias)->HLQ_QAMSAL == 1 .And. (cAlias)->HLQ_QRELOQ == 1 .And. lPromo
				(cAlias)->HLQ_QPROMO := 1 // Qtde Promovidos
				(cAlias)->HLQ_QRELOQ := 0 // Qtde Realocação
				(cAlias)->HLQ_QAMSAL := 0 // Qtde Aumento Salarial
			EndIf

			If SRB->( MsSeek( xFilial("SRB") + (cMainAlias)->RA_MAT ) )
				While SRB->(! EoF() ) .And. SRB->RB_MAT == (cMainAlias)->RA_MAT .And. SRB->RB_FILIAL == xFilial("SRB")
					
					// Qtde Dependentes
					If  SRB->RB_TIPIR <> '4'						
						(cAlias)->HLQ_QDEPEN += 1  
					EndIf	
					SRB->( dbSkip() )
				EndDo
			EndIf 
			 
			If SRF->( MsSeek( xFilial("SRF") + (cMainAlias)->RA_MAT )) 			 
				While SRF->(! EoF() ) .And. SRF->RF_FILIAL == xFilial("SRF") .And. SRF->RF_MAT == (cMainAlias)->RA_MAT  	
					If SRF->RF_STATUS == '1'		 
						(cAlias)->HLQ_QDFERI += (SRF->RF_DFERVAT + SRF->RF_DFERAAT) // Qtde Dias Férias
						(cAlias)->HLQ_QDFAVC += SRF->RF_DFERAAT                     // Qtde Dias Férias a Vencer 
						(cAlias)->HLQ_QDFVCD += SRF->RF_DFERVAT                     // Qtde Dias Férias Vencidas
					EndIf
					
					SRF->(Dbskip())
				Enddo 
			EndIf
			
			If ( nPos := Ascan( aPerF, {|x| x[8] == "FOL"})) > 0
				SR8->( MsSeek( xFilial("SR8") + (cMainAlias)->RA_MAT  + aPerF[nPos][1] + aPerF[nPos][2], .T. ) )
				While SR8->(! EoF() ) .And. SR8->R8_FILIAL == xFilial("SR8") .And. SR8->R8_MAT == (cMainAlias)->RA_MAT .And. SR8->R8_PER == aPerF[nPos][1] .And. SR8->R8_NUMPAGO == aPerF[nPos][2] 
					If RCM->( MsSeek( xFilial("RCM") + SR8->R8_TIPOAFA) )
						If RCM->RCM_TIPOAF == "1" .And. RCM->RCM_CODSEF $ "O1|P1|Q1|Q2|Q3|Q4|Q5|Q6"
							nQtdDias := 0 
							
							// Assumimos o padrão de 8h trabalhadas por dia
							(cAlias)->HLQ_QHRAFT += (SR8->R8_DURACAO * 8) // Qtde Horas Afastamento
			
							// Absenteísmo
							If Month2STR(SR8->R8_DATAINI) == cMesAtu .And. Month2STR(SR8->R8_DATAFIM) == cMesAtu
								(cAlias)->HLQ_ABSENT += ( SR8->R8_DPAGAR * 8 )
								
							ElseIf Month2STR(SR8->R8_DATAINI) == cMesAtu
								nQtdDias := DateDiffDay( LastDate( SR8->R8_DATAINI ), SR8->R8_DATAINI )
								(cAlias)->HLQ_ABSENT += ( IIf(nQtdDias > 15, 15, nQtdDias) * 8 )
								
							Else
								nQtdDias := DateDiffDay( FirstDate( SR8->R8_DATAFIM ), SR8->R8_DATAINI )
								
								If  nQtdDias > 15
									(cAlias)->HLQ_ABSENT += 0
								Else
									(cAlias)->HLQ_ABSENT += (( 15 - nQtdDias ) * 8 )
								EndIf
							EndIf
						EndIf
					EndIf
					SR8->( dbSkip() )
				EndDo            
			EndIf
				
			// Vl Calculado Absenteísmo 
			IF ( nPos := Ascan( aPerF, {|x| x[8] == "FOL"}) ) > 0
				If SRD->( MsSeek( xFilial("SRD") + (cMainAlias)->RA_MAT + aPerF[nPos][1] + cCod318) )
					If RCF->( MSSeek( xFilial("RCF") + aPerF[nPos][4] + aPerF[nPos][3] ) )
	 					While RCF->(!Eof()) .And. RCF->RCF_FILIAL == xFilial("RCF") .And. RCF->RCF_ANO == aPerF[nPos][4] .And. RCF->RCF_MES == aPerF[nPos][3] 
	 						IF RCF->RCF_PER == aPerF[nPos][1] .And. RCF->RCF_PROCES == aPerF[nPos][7]
								nDCalcM := RCF->RCF_DCALCM
								Exit
	 						EndIf
	 					
	 						RCF->(DbSkip())
	 					EndDo
					EndIf
					 
					While SRD->( !Eof() ) .And. SRD->RD_FILIAL == xFilial("SRD") .And. ;
						SRD->RD_MAT == (cMainAlias)->RA_MAT .And. SRD->RD_DATARQ == aPerF[nPos][1] ;
						.And. SRD->RD_PD == cCod318
						
						If SRD->RD_HORAS <> 0
							nValHrs +=  (SRD->RD_VALOR / nDCalcM)
						EndIf
						SRD->( dbSkip() )
					EndDo
					
					(cAlias)->HLQ_VLABST := BIXConvValor( (( nValHrs / 8) * (cAlias)->HLQ_ABSENT), 1, cMoeda, aPerF[nPos][6] )
				EndIf
			EndIF

			lRecebDemis := .F.			                                        
			IF ( nPos := Ascan( aPerF, {|x| x[8] == "RES"} )) > 0			                                        
				If SRR->( MsSeek( xFilial("SRR") + (cMainAlias)->RA_MAT + 'R' + aPerF[nPos][1]) )
					While SRR->(! EoF() ) .And. SRR->RR_FILIAL == xFilial("SRR") .And. SRR->RR_MAT == (cMainAlias)->RA_MAT .And. SRR->RR_TIPO3 == 'R' .And. SRR->RR_PERIODO == aPerF[nPos][1]
						If SRV->( MsSeek( xFilial("SRV") + SRR->RR_PD  ) )
							// Vl Custo Bruto Demissão
							If SRV->RV_TIPOCOD = '1' .And. SRR->RR_VALOR <> 0 
								(cAlias)->HLQ_VCBDEM += BIXConvValor(SRR->RR_VALOR, 1, cMoeda, SRR->RR_DATAPAG)
								lRecebDemis := .T.
							EndIf
						
							// Vl Custo Líquido Demissão 
							If  SRV->RV_CODFOL = '0126' .And. SRR->RR_VALOR <> 0
								(cAlias)->HLQ_VCLDEM += BIXConvValor(SRR->RR_VALOR, 1, cMoeda, SRR->RR_DATAPAG)
								lRecebDemis := .T.
							EndIf
						EndIf
						SRR->( dbSkip() )
					EndDo
				EndIf 
			EndIf
			
			//Se o colaborador não foi demitido no período mas receberá valores ref. demissão
			If !lDemis .AND. lRecebDemis
				(cAlias)->HLQ_QCOLAB := 0 // Qtde Colaboradores - não ativo no período
			Else
				(cAlias)->HLQ_QCOLAB := 1 // Qtde Colaboradores - ativo no mês, inclusive quando foi demitido no período
			EndIF
			
		Next nInd	
			
		(cMainAlias)->( dbSkip() ) 

	EndDo

	(cMainAlias)->(DbCloseArea())
	RestArea(prevAlias)

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAddInFlow
Criação da query anterior ao fluxo principal para adicionar colaboradores 
que receberão valores por demissão ao fluxo

@param cDataDe 	Data de início do período verificado
@param cDataAte 	Data de fim do período verificado

@author  Tamara Clemente
@version P12 
@since   17/11/2015
/*/
//-------------------------------------------------------------------

Static Function BIXAddInFlow( cDataDe, cDataAte )
	Local cDemits 	:= ""
	Local cQuery := ""
	
	Private cPrevAlias := getNextAlias()
		
	cQuery := "SELECT DISTINCT SRR.RR_MAT " + ;
			"FROM " + RetSqlName("SRR") + " SRR " + ;
			"INNER JOIN " + RetSqlName("SRV") + " SRV " + ;
				"ON (SRV.RV_FILIAL = '" + xFilial("SRV") + "' " + ;
				"AND SRV.RV_COD = SRR.RR_PD " + ;
				"AND SRV.RV_TIPOCOD = '1' " + ;
				"AND SRV.D_E_L_E_T_ = ' ') " + ;
			"WHERE	SRR.RR_FILIAL = '" + xFilial("SRR") + "' " + ;
			"AND SRR.RR_TIPO3 = 'R' " + ;			
			"AND SRR.RR_DATAPAG BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' " + ;
			"AND SRR.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cPrevAlias, .T., .T.)   
	
	While (cPrevAlias)->(! Eof() )
		if Len(cDemits) > 0
			cDemits += ","
		EndIf		
		
		cDemits += "'" + (cPrevAlias)->RR_MAT + "'"
		(cPrevAlias)->( dbSkip() )
	EndDo
	
	(cPrevAlias)->(DbCloseArea())
Return cDemits

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Criação da query do fluxo principal

@param cMainAlias 		Alias utilizado pela query
@param cDataDe 	Data de início do período verificado
@param cDataAte 	Data de fim do período verificado

@author  Tamara Clemente
@version P12 
@since   17/11/2015
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cMainAlias, cDataDe, cDataAte )
	Local cQuery 	:= ""
	Local cDemitidos := BIXAddInFlow(cDataDe, cDataAte)
	
	cQuery := "SELECT SRA.RA_MAT, SRA.RA_DEMISSA, SRA.RA_ADMISSA, SRA.RA_CATFUNC, " + ;
			"SRA.RA_CC, SRA.RA_TNOTRAB, SRA.RA_SINDICA, SRA.RA_SITFOLH, SRA.RA_CODFUNC, " + ;
			"SRA.RA_ESTCIVI, SRA.RA_GRINRAI, SRA.RA_TIPOADM, SRA.RA_DEPTO, SRA.RA_NATURAL, " + ;
			"SRA.RA_NASC, SRA.RA_SALARIO, SRA.RA_HRSMES, SRA.R_E_C_N_O_ ID " + ;
			"FROM " + RetSqlName("SRA") + " SRA " + ;
			"WHERE	SRA.RA_FILIAL = '" + xFilial("SRA") + "' " + ;
			"AND SRA.RA_ADMISSA <= '" + cDataAte + "' " + ;
			"AND ((SRA.RA_DEMISSA = ' ' OR SRA.RA_DEMISSA >= '" + cDataDe + "') " 
			If !Empty(cDemitidos)
				cQuery += "OR SRA.RA_MAT IN (" + cDemitidos+ ") " 
			EndIf
	cQuery += ")" + ;
			"AND SRA.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cMainAlias, .T., .T.)   
	
	TcSetField( cMainAlias, "RA_DEMISSA", "D", 8, 0 )
	TcSetField( cMainAlias, "RA_ADMISSA", "D", 8, 0 )
	TcSetField( cMainAlias, "RA_NASC", "D", 8, 0 )
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSubFlow
Criação da query do fluxo auxiliar

@param cAuxAlias 	Alias utilizado pela query
@param cMat 		Matrícula do colaborador
@param cDataDe 	Data de início do período verificado
@param cDataAte 	Data de fim do período verificado
@param lFuncFilial 	Se .T. verifica transferências de ENTRADA 
			para a filial de extração, se .F. verifica 
			transferências de SAÍDA da filial de extração

@author  Tamara Clemente
@version P12 
@since   17/11/2015
/*/
//-------------------------------------------------------------------
Static Function BIXSubFlow( cAuxAlias, cMat, cDataDe, cDataAte, lFuncFilial )
	Local cQuery 	:= ""
	Default lFuncFilial := .F.
	
	cQuery := "SELECT SRE.R_E_C_N_O_ " + ;
			"FROM " + RetSqlName("SRE") + " SRE " + ;
			"WHERE	SRE.RE_FILIAL = '" + xFilial("SRE") + "' "
			
			If lFuncFilial
				cQuery += "AND SRE.RE_MATP = '" + cMat + "' " + ;
							"AND SRE.RE_DATA >= '" + cDataDe + "' " + ;
							"AND SRE.RE_FILIALP = '" + cFilAnt + "' " 							
			Else
			 	cQuery += "AND SRE.RE_MATD = '" + cMat + "' " + ;
			 				"AND SRE.RE_DATA Between '" + cDataDe + "' AND '" + cDataAte + "' "  
			EndIF

	cQuery += "AND (SRE.RE_FILIALD <> SRE.RE_FILIALP OR SRE.RE_EMPD <> SRE.RE_EMPP) " + ;
			"AND SRE.D_E_L_E_T_ = ' ' "
		
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cAuxAlias, .T., .T.)       	

Return NIL
