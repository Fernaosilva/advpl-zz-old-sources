#include "BIXDefs.ch"
#include "bixfatos.ch"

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
	aAdd( aFKs, {"HLP_CATSAL"	, "SX5"})
	aAdd( aFKs, {"HLP_ESTCIV"	, "SX5"})
	aAdd( aFKs, {"HLP_GRAINS"	, "SX5"})
	If AliasInDic("CC2")  
		aAdd( aFKs, {"HLP_REGIAO", "CC2"} )
	Else
		aAdd( aFKs, {"HLP_REGIAO", "SX5"} )	
	EndIf
	aAdd( aFKs, {"HLP_RELTRB", "SX5"} )	
	aAdd( aFKs, {"HLP_SITCLB", "SX5"} )
	aAdd( aFKs, {"HLP_NIVHIE"	, LK_EMPTY})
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
	Local aMoedas		 := BIXGetMxF(::cTabStage)
	Local aVldHLP        := {}
	Local aVldReg		 := {}
	Local cMoeda		 := ""
	Local nInd      	 := 1           
	Local lRHR			 := AliasInDic("RHR")
	Local aInterval		 := BIXInterval( cDataDe, cDataAte ) 
	Local nI			 := 0
	Local nQHREXT 		 := 0
	Local nQHRTRB 		 := 0
	Local nVHREXT 		 := 0
	Local nVHRTRB 		 := 0
	Local nVENCEM		 := 0
	Local nVENCCB		 := 0
	Local nVFLHPG		 := 0
	Local nVDESFP		 := 0
	Local nVBENCB		 := 0
	Local nVBENEM		 := 0
	Local nQHRPRE		 := 0
	Local nQDEPEN		 := 0
	Local nQCBCAL		 := 0
	Local nQCBNCA		 := 0
	Local aPerA			 := {}
	Local aPerF			 := {}
	Local cCodFol148 	 := "" 
	Local cCodFol229 	 := "" 
	Local cCodFol943 	 := ""
	Local cCodFol973 	 := ""
	Local cCodFol064 	 := "" 
	Local cCodFol065 	 := ""
	Local cCodFol066 	 := ""
	Local cCodFol067 	 := ""
	Local cCodFol070 	 := ""
	Local cCodFol071 	 := ""
	Local cFXASAL		 := ""
	Local cFXAETA		 := ""
	Local cTPCASA		 := ""
	Local cTPCARG 		 := ""
	Local cTIPMOB		 := ""
	Local cRAMatAnterior := ""
	Local cSINDICA		 := ""
	Local cTNOTRAB		 := ""
	Local cCC		 	 := ""
	Local cCODFUNC		 := ""
	Local cCATFUNC		 := ""
	Local cESTCIVI		 := ""
	Local cGRINRAI		 := ""
	Local cTIPOADM		 := ""
	Local cSITFOLH		 := ""
	Local cDEPTO		 := ""
	Local cPD			 := ""
	Local lRHS			 := AliasInDic("RHS")
	Local lRHP 			 := AliasInDic("RHP")
	Local lRG2 			 := AliasInDic("RG2")
	Local lRIR 			 := AliasInDic("RIR")
	Local lTemFolha		 := .F.
	Local aFXSal := {}
	Local aFxEta := {}
	Local aTpCasa := {}
	Local aTpCarg := {}
	
	Private cRetAlias := getNextAlias()
	
	if lRHR
		dbSelectArea("RHR")
		RHR->( dbSetOrder(1) )
	else
    	BIXSysOut('BIXFolhaPag', STR0025, WARNING)     
    endif	

	if lRHS
		dbSelectArea("RHS")
		RHS->( dbSetOrder(1) )
	else
    	BIXSysOut('BIXFolhaPag', I18n( STR0026, {"RHS"}) , WARNING) //"Tabela #1 não encontrada para extração da fato"     
    endif	

	if lRHP
		dbSelectArea("RHP")
		RHP->( dbSetOrder(1) )
	else
    	BIXSysOut('BIXFolhaPag', I18n( STR0026, {"RHP"}) , WARNING) //"Tabela #1 não encontrada para extração da fato"     
    endif	
	
	if lRG2
		dbSelectArea("RG2")
		RG2->( dbSetOrder(5) )
	else
    	BIXSysOut('BIXFolhaPag', I18n( STR0026, {"RG2"}) , WARNING) //"Tabela #1 não encontrada para extração da fato"     
	endif	
	
	if lRIR
		dbSelectArea("RIR")
		RIR->( dbSetOrder(1) )
	else
    	BIXSysOut('BIXFolhaPag', I18n( STR0026, {"RIR"}) , WARNING) //"Tabela #1 não encontrada para extração da fato"     
	endif	

	cCodFol148 := FGETCODFOL('0148') 
	cCodFol229 := FGETCODFOL('0229') 
	cCodFol943 := FGETCODFOL('0943')
	cCodFol973 := FGETCODFOL('0973')
	cCodFol064 := FGETCODFOL('0064') 
	cCodFol065 := FGETCODFOL('0065')
	cCodFol066 := FGETCODFOL('0066')
	cCodFol067 := FGETCODFOL('0067')
	cCodFol070 := FGETCODFOL('0070')
	cCodFol071 := FGETCODFOL('0071')
	
	aFXSal := aBIToken( BIXParInfo( PARM_FAIXA_SALARIAL, "C", "" ), ";", .F. )	
	aFXEta := aBIToken( BIXParInfo( PARM_FAIXA_ETARIA, "C", "" ), ";", .F. )
	aTpCasa := aBIToken( BIXParInfo( PARM_TEMPO_CASA, "C", "" ), ";", .F. )
	aTpCarg := aBIToken( BIXParInfo( PARM_TEMPO_CARGO, "C", "" ), ";", .F. )

	For nI := 1 to len(aInterval)

		aPerA	:= {}
		aPerF	:= {}
		nPos	:= 0
		
		//-------------------------------------------------------------------
		// Carrega os perídos abertos e fechados 
		//-------------------------------------------------------------------
		fRetPerComp( Month2Str(aInterval[nI][1]) , Year2Str(aInterval[nI][1]), , , , @aPerA, @aPerF )

		If ( nPos := Ascan( aPerF, {|x| x[8] == "FOL"}) ) > 0 
			cRAMatAnterior := ""
	 		BIXMainFlow( cRetAlias,  aPerf[nPos][1] )

			While (cRetAlias)->(! EoF() )
				aSize(aVldHLP,0)
				nQHREXT := 0
				nQHRTRB := 0
				nVHREXT := 0
				nVHRTRB := 0
				nVENCEM	:= 0
				nVENCCB	:= 0
				nVFLHPG	:= 0
				nVDESFP	:= 0
				nVBENCB	:= 0
				nVBENEM	:= 0
				nQHRPRE := 0
				nQDEPEN := 0
				nQCBCAL := 0
				nQCBNCA := 0

				//-------------------------------------------------------------------
				// Preenchimento das dimensões
				//-------------------------------------------------------------------
				cSINDICA := (cRetAlias)->RA_SINDICA 	//Dimensão Sindicato
				cTNOTRAB := (cRetAlias)->RA_TNOTRAB 	//Dimensão Turno
				cCC 	 := (cRetAlias)->RA_CC 			//Dimensão Centro de Custo
				cCODFUNC := (cRetAlias)->RA_CODFUNC 		//Dimensão Cargo
				cCATFUNC := (cRetAlias)->RA_CATFUNC 	//Dimensão Categoria Salarial
				cESTCIVI := (cRetAlias)->RA_ESTCIVI 	//Dimensão Estado Civil
				cGRINRAI := (cRetAlias)->RA_GRINRAI 	//Dimensão Grau de Instrução
				cTIPOADM := (cRetAlias)->RA_TIPOADM 	//Dimensão Relação Trabalho
				cSITFOLH := (cRetAlias)->RA_SITFOLH 	//Dimensão Situação Colaborador
				cDEPTO 	 := (cRetAlias)->RA_DEPTO 		//Dimensão Seção
				cPD 	 := (cRetAlias)->RD_PD 			//Dimensão Enveto				
				cFXASAL  := BIXParGetFaixa( PARM_FAIXA_SALARIAL, (cRetAlias)->RA_SALARIO, @aFXSal )                                // Dimensão Faixa Salarial
				cFXAETA  := BIXParGetFaixa( PARM_FAIXA_ETARIA, DateDiffYMD((cRetAlias)->RA_NASC, aInterval[nI][2])[1], @aFxEta )   // Dimensão Faixa Etária
				cTPCASA  := BIXParGetFaixa( PARM_TEMPO_CASA, DateDiffYMD((cRetAlias)->RA_ADMISSA, aInterval[nI][2])[1], @aTpCasa ) // Dimensão Tempo Casa
				cTPCARG  := BIXParGetFaixa( PARM_TEMPO_CARGO, BIXRetTPCARG((cRetAlias)->RA_MAT, aInterval[nI][2]), @aTpCarg )      // Dimensão Tempo Cargo

				//-------------------------------------------------------------------
				// Dimensão Mão de Obra  
				//-------------------------------------------------------------------
				If SRJ->( MsSeek( xFilial("SRJ") + (cRetAlias)->RA_CODFUNC) ) .And. !Empty(SRJ->RJ_MAOBRA)
					cTIPMOB := SRJ->RJ_MAOBRA
				Endif				

				aAdd(aVldHLP, { "RCE" , 1 , {cBIStr( cSINDICA, 		   .T. )} , "HJV" , {"RCE_CODIGO"} , .T. } ) // Dimensão Sindicato
				aAdd(aVldHLP, { "SR6" , 1 , {cBIStr( cTNOTRAB, 		   .T. )} , "HJU" , {"R6_TURNO"}   , .T. } ) // Dimensão Turno
				aAdd(aVldHLP, { "CTT" , 1 , {cBIStr( cCC, 			   .T. )} , "HJ5" , {"CTT_CUSTO"}  , .T. } ) // Dimensão Centro de Custo
				aAdd(aVldHLP, { "SRJ" , 1 , {cBIStr( cCODFUNC, 		   .T. )} , "HJP" , {"RJ_FUNCAO"}  , .T. } ) // Dimensão Cargo
				aAdd(aVldHLP, { "SX5" , 1 , {"'28'", cBIStr( cCATFUNC, .T. )} , "HJT" , {"HLP_CATSAL"} , .T. } ) // Dimensão Categoria Salarial
				aAdd(aVldHLP, { "SX5" , 1 , {"'33'", cBIStr( cESTCIVI, .T. )} , "HKE" , {"HLP_ESTCIV"} , .T. } ) // Dimensão Estado Civil
				aAdd(aVldHLP, { "SX5" , 1 , {"'26'", cBIStr( cGRINRAI, .T. )} , "HK9" , {"HLP_GRAINS"} , .T. } ) // Dimensão Grau de Instrução
				aAdd(aVldHLP, { "SX5" , 1 , {"'38'", cBIStr( cTIPOADM, .T. )} , "HKD" , {"HLP_RELTRB"} , .T. } ) // Dimensão Relação Trabalho
				aAdd(aVldHLP, { "SX5" , 1 , {"'31'", cBIStr( cSITFOLH, .T. )} , "HKA" , {"HLP_SITCLB"} , .T. } ) // Dimensão Situação do Colaborador
				aAdd(aVldHLP, { "SQB" , 1 , {cBIStr( cDEPTO, 		   .T. )} , "HQ0" , {"QB_DEPTO"}   , .T. } ) // Dimensão Seção
				aAdd(aVldHLP, { "SRV" , 1 , {cBIStr( cPD, 			   .T. )} , "HJR" , {"RV_COD"}	   , .T. } ) // Dimensão Evento				 				

				//-------------------------------------------------------------------
				// Valida o relacionamento com a região geográfica.  
				//-------------------------------------------------------------------
				aVldReg := BIXVldRegGeo( 'SRA', 'HLP', (cRetAlias)->RA_NATURAL, , , cRetAlias )
				BIXVldIntegridade( cAlias, @aVldReg )
				
		  		//-------------------------------------------------------------------
				// Verifica a integridade referencial das dimensões.  
				//-------------------------------------------------------------------
				BIXVldIntegridade(cAlias, @aVldHLP) // Valida os demais Lookups da fato

				//-------------------------------------------------------------------
				// Transformação de indicadores  
				//-------------------------------------------------------------------
				If (cRetAlias)->RV_HE == 'S'          
					If (cRetAlias)->RD_TIPO1 == 'H' 
						nQHREXT := (cRetAlias)->RD_HORAS       // Qtde Horas Extras       
					ElseIf (cRetAlias)->RD_TIPO1 == 'D' 
						nQHREXT := ((cRetAlias)->RD_HORAS * 8) // Qtde Horas Extras
					EndIf
						
					nVHREXT := (cRetAlias)->RD_VALOR			// Vl Horas Extras
				ElseIf (cRetAlias)->RV_CODFOL == '0031' .Or. (cRetAlias)->RV_CODFOL == '0032' .Or. (cRetAlias)->RV_CODFOL == '0033'
					// Qtde Horas Trabalhadas 
					If (cRetAlias)->RD_TIPO1 == 'H' 
						nQHRTRB := (cRetAlias)->RD_HORAS
					ElseIf (cRetAlias)->RD_TIPO1 == 'D' 
						nQHRTRB := ((cRetAlias)->RD_HORAS * 8)
					EndIf
					    
					nVHRTRB := (cRetAlias)->RD_VALOR			// Vl Horas Trabalhadas
				EndIf
					
				// Vl Encargos Empresa
				If (cRetAlias)->RD_PD == cCodFol148 .Or. (cRetAlias)->RD_PD == cCodFol229 .Or. ;
					(cRetAlias)->RD_PD == cCodFol943 .Or. (cRetAlias)->RD_PD == cCodFol973
						nVENCEM := (cRetAlias)->RD_VALOR
						
				EndIf 
					
				// Vl Encargos Colaborador
				If	(cRetAlias)->RD_PD == cCodFol064 .Or. (cRetAlias)->RD_PD  == cCodFol065 .Or. ;
					(cRetAlias)->RD_PD == cCodFol066 .Or. (cRetAlias)->RD_PD == cCodFol067 .Or. ;
					(cRetAlias)->RD_PD == cCodFol070 .Or. (cRetAlias)->RD_PD == cCodFol071
					
					nVENCCB := (cRetAlias)->RD_VALOR
				EndIf
				
				// Vl Folha Pagamento
				If (cRetAlias)->RV_TIPOCOD == '1'
					nVFLHPG := (cRetAlias)->RD_VALOR 
				ElseIf (cRetAlias)->RV_TIPOCOD == '2'
					nVFLHPG :=  ((cRetAlias)->RD_VALOR * -1) 
				EndIf
				
				// Vl Desconto Folha Pagamento
				If (cRetAlias)->RV_TIPOCOD == '2'
					nVDESFP := (cRetAlias)->RD_VALOR 
				EndIf

				//-------------------------------------------------------------------
				// Indicadores de preenchimento único para cada colaborador  
				//-------------------------------------------------------------------
				If (cRetAlias)->RA_MAT <> cRAMatAnterior				
					nQDEPEN := Val((cRetAlias)->RA_DEPIR)     // Qtde Dependentes
					nQHRPRE := (cRetAlias)->RA_HRSMES         // Qtde Horas Previstas
				
					// Vl Beneficios 
					If nPos > 0
						//plano de saúde e plano odontológico
						If lRHS .and. RHS->( MsSeek( xFilial("RHS") + (cRetAlias)->RA_MAT + aPerF[nPos][1]) )
							While RHS->(!Eof()) .And. RHS->RHS_FILIAL == xFilial("RHS") .And. RHS->RHS_MAT == (cRetAlias)->RA_MAT .And. RHS->RHS_COMPPG == aPerF[nPos][1] 
								nVBENEM += RHS->RHS_VLREMP
								nVBENCB += RHS->RHS_VLRFUN
								
								RHS->( dbSkip() )
							End
						EndIf
							
						//Co-participação plano de saúde e co-participação plano odontologico
						If lRHP .and. RHP->( MsSeek( xFilial("RHP") + (cRetAlias)->RA_MAT) )
							While RHP->(!Eof()) .And. RHP->RHP_FILIAL == xFilial("RHP") .And. RHP->RHP_MAT == (cRetAlias)->RA_MAT
								IF RHP->RHP_COMPPG == aPerF[nPos][1]
									nVBENEM += RHP->RHP_VLREMP
									nVBENCB += RHP->RHP_VLRFUN
								EndIf
								RHP->( dbSkip() )
							End
						EndIf
		
						//Vale Transporte/Vale Refeição/Vale Alimentação
						If lRG2 .and. RG2->( MsSeek( xFilial("RG2") + (cRetAlias)->RA_MAT + aPerF[nPos][1] ) )
							While RG2->(!Eof()) .And. RG2->RG2_FILIAL == xFilial("RG2") .And. RG2->RG2_MAT == (cRetAlias)->RA_MAT .And. RG2->RG2_PERIOD == aPerF[nPos][1]
								nVBENEM += RG2->RG2_CUSEMP
								nVBENCB += RG2->RG2_CUSFUN
									
								RG2->( dbSkip() )
							End
						EndIf
		
						// Outros benefícios
						If lRIR .and. RIR->( MsSeek( xFilial("RIR") + (cRetAlias)->RA_MAT) )
							While RIR->(!Eof()) .And. RIR->RIR_FILIAL == xFilial("RIR") .And. RIR->RIR_MAT == (cRetAlias)->RA_MAT 
								IF RIR->RIR_PERIOD == aPerF[nPos][1]
									nVBENEM += RIR->RIR_VLREMP 
									nVBENCB += RIR->RIR_VLRFUN
								EndIf
								RIR->( dbSkip() )
							End
						EndIf
					EndIf
				EndIf				
				
				//-------------------------------------------------------------------
				// Verifica se houve movimento de folha de pagamento  
				//-------------------------------------------------------------------
				If !lTemFolha	
					lTemFolha := (nVFLHPG != 0 .OR. nVBENCB != 0 .OR. nVDESFP != 0 .OR. nVENCCB != 0 .OR. nVENCEM != 0;
						.OR. nVHREXT != 0 .OR. nVHRTRB != 0)	
				EndIf
				
				//-------------------------------------------------------------------
				// Posiciona no próximo registro para identificação do último registro
				// de cada colaboradorador
				//-------------------------------------------------------------------
				cRAMatAnterior := (cRetAlias)->RA_MAT
				(cRetAlias)->( dbSkip() )    
				
				If !(cRAMatAnterior == (cRetAlias)->RA_MAT)
					//-------------------------------------------------------------------
					// Indicadores de Qtd de Colaboradores Calculados e Não Calculados
					// são preenchidos somente no último registro para cada colaborador  
					//-------------------------------------------------------------------
					If lTemFolha
						nQCBCAL := 1
						nQCBNCA := 0
					Else
						nQCBCAL := 0
						nQCBNCA := 1
					Endif
					lTemFolha := .F.
				Else
					nQCBCAL := 0
					nQCBNCA := 0				
				EndIf     	
		
				//-------------------------------------------------------------------
				// Atribuição dos registros por moeda.
				// O colaborador ativo encontra-se em cRAMatAnterior 
				//-------------------------------------------------------------------			  		
				For nInd := 1 To Len(aMoedas)
					cMoeda := aMoedas[nInd][1]
					(cAlias)->( dbAppend() )
					
					BIXGravaLookUp(cAlias, aVldHLP) // Grava Lookup da fato
					BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica

					(cAlias)->HLP_MOEDA  := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado                                                                           		// Dimensão Moeda
					(cAlias)->RA_MAT     := cRAMatAnterior   // Dimensão Colaborador
					(cAlias)->HLP_FXASAL := cFXASAL			 // Dimensão Faixa Salarial
					(cAlias)->HLP_FXAETA := cFXAETA			 // Dimensão Faixa Etária
					(cAlias)->HLP_TPCASA := cTPCASA			 // Dimensão Tempo Casa
					(cAlias)->HLP_TPCARG := cTPCARG			 // Dimensão Tempo Cargo
					(cAlias)->HLP_TIPMOB := SRJ->RJ_MAOBRA   // Dimensão Mão de Obra
					(cAlias)->HLP_DATA   := IIf( !Empty(aPerF[nPos][6]), aPerF[nPos][6], DATE_EMPTY ) // Data do Periodo Informado (Mês/Ano)
							
					// Indicadores
					(cAlias)->HLP_QDEPEN := nQDEPEN     										// Qtde Dependentes
					(cAlias)->HLP_QHRPRV := nQHRPRE     										// Qtde Horas Previstas
					(cAlias)->HLP_VEVESP := NUM_EMPTY                                           // Vl Eventos Especiais
					(cAlias)->HLP_QHRTRB := nQHRTRB												// Qtde Horas Trabalhadas
					(cAlias)->HLP_QHREXT := nQHREXT												// Qtde Horas Extras
					(cAlias)->HLP_QCBCAL := nQCBCAL												// Qtde Colaboradores Calculados
					(cAlias)->HLP_QCBNCA := nQCBNCA												// Qtde Colaboradores não Calculados
					(cAlias)->HLP_VHRTRB := BIXConvValor(nVHRTRB, 1, cMoeda, aPerF[nPos][6] ) 	// Vl Horas Trabalhadas
					(cAlias)->HLP_VHREXT := BIXConvValor(nVHREXT, 1, cMoeda, aPerF[nPos][6] ) 	// Vl Horas Extras
					(cAlias)->HLP_VDESFP := BIXConvValor(nVDESFP, 1, cMoeda, aPerF[nPos][6] ) 	// Vl Desconto Folha Pagamento
					(cAlias)->HLP_VFLHPG := BIXConvValor(nVFLHPG, 1, cMoeda, aPerF[nPos][6] ) 	// Vl Folha Pagamento
					(cAlias)->HLP_VENCEM := BIXConvValor(nVENCEM, 1, cMoeda, aPerF[nPos][6] ) 	// Vl Encargos Empresa
					(cAlias)->HLP_VENCCB := BIXConvValor(nVENCCB, 1, cMoeda, aPerF[nPos][6] )	// Vl Encargos Colaborador
					(cAlias)->HLP_VBENCB := BIXConvValor(nVBENCB, 1, cMoeda, aPerF[nPos][6] )	// Vl Benefícios Colaborador
					(cAlias)->HLP_VBENEM := BIXConvValor(nVBENEM, 1, cMoeda, aPerF[nPos][6] )	// Vl Beneficios Empresa
				Next nInd

				aSize(aVldHLP, 0)
				aSize(aVldReg, 0)
			EndDo
			(cRetAlias)->(DbCloseArea())
		EndIf
	Next
	aSize(aMoedas, 0)
	aMoedas := Nil
	aSize(aInterval, 0)
	aInterval := Nil
	aSize(aPerF, 0)
	aPerF := Nil
	aSize(aPerA, 0)
	aPerA := Nil
	aSize(aFXSal, 0)
	aFXSal := Nil
	aSize(aFxEta, 0)
	aFxEta := Nil
	aSize(aTpCasa, 0)
	aTpCasa := Nil
	aSize(aTpCarg, 0)
	aTpCarg := Nil				
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
No fluxo principal serão considerados todos os registros da tabela SRA 
(Funcionários) da filial corrente.

@param cRetAlias	Alias de retorno da query
@param cPeriodo		Período para o retorno dos dados

@author  Marcia Junko
@version P12 
@since   03/11/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias, cPeriodo )
	Local cQuery 	:= ""

	cQuery := "SELECT RA_MAT, RA_SALARIO, RA_NASC, RA_ADMISSA, RA_CODFUNC, RA_HRSMES, " + ;
		"RA_DEPIR, RA_SINDICA, RA_TNOTRAB, RA_CC, RA_CODFUNC, RA_CATFUNC, RA_ESTCIVI, " + ;
		"RA_GRINRAI, RA_TIPOADM, RA_SITFOLH, RA_DEPTO, RA_NATURAL, SRA.R_E_C_N_O_ ID, " + ;
		"RD_PD, RD_TIPO1, RD_HORAS, RD_VALOR, RV_HE, RV_CODFOL, RV_TIPOCOD " + ;
		"FROM " + RetSQLName("SRA") + " SRA " + ;
		"LEFT JOIN (SELECT RD_PD, RD_TIPO1, RD_HORAS, RD_VALOR, RD_FILIAL, RD_MAT, " + ;
		"RD_PERIODO, SRD.D_E_L_E_T_,RV_HE, RV_CODFOL, RV_TIPOCOD " + ;
		"FROM " + RetSQLName("SRD") + " SRD " + ;
		"INNER JOIN " + RetSQLName("SRV") + " SRV " + ;
			"ON RV_FILIAL = '" + xFilial("SRV") + "' "+ ;
			"AND RV_COD = RD_PD AND " + ;
			"RV_TIPOCOD <> '3' AND " + ;
			"SRV.D_E_L_E_T_ = ' ') SUB " + ;
		"ON RD_FILIAL = '" + xFilial("SRD") + "' " + ;
			"AND RD_MAT = RA_MAT " + ;
			"AND RD_PERIODO = '" + cPeriodo + "' " + ;
			"AND SUB.D_E_L_E_T_ = ' ' " + ;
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