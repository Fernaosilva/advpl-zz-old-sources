#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBancoHoras
Extrator para a Fato RH (Banco de Horas) do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   22/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------             
function BIXBancoHoras(aParam)
	
	// processa a tabela de Compras
	BIXBancoHoras():BIXBancoHoras(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBancoHoras
Classe do extrator para a fato RH (Banco de Horas) do Projeto Extrator TOTVS B.I.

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
Class BIXBancoHoras from BIXProcess
	
	method BIXBancoHoras() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBancoHoras
Construtor do extrator para a fato RH (Banco de Horas) do Projeto Extrator TOTVS B.I.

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
method BIXBancoHoras(aParam) class BIXBancoHoras
	Local aFKs := {}
	
	aAdd( aFKs, {"HLO_SINDIC"	, "RCE"})  
	aAdd( aFKs, {"HLO_TURNO"	, "SR6"})
	aAdd( aFKs, {"HLO_CCUSTO"	, "CTT"})
	aAdd( aFKs, {"HLO_COLABR"	, "SRA"})
	aAdd( aFKs, {"HLO_CARGO"	, "SRJ"})
	aAdd( aFKs, {"HLO_SECAO"	, "SQB"})	     
	If AliasInDic("CC2")          
		aAdd( aFKs, {"HLO_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKs, {"HLO_PLCCST"	, LK_EMPTY})   
	aAdd( aFKs, {"HLO_NIVHIE"	, LK_EMPTY})   
	aAdd( aFKs, {"HLO_LOCALI"	, LK_EMPTY})
	aAdd( aFKs, {"HLO_PRESRV"	, LK_EMPTY})
	aAdd( aFKs, {"HLO_PLOTAC"	, LK_EMPTY})
	aAdd( aFKs, {"HLO_ULOTAC"	, LK_EMPTY})				

	::BIXProcess(aParam, aFKs, "HLO")

return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   22/11/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXBancoHoras
	Local aMoedas	    := BIXGetMoeFato(::cTabStage)
	Local aVldHLO       := {}
	Local aVldReg		:= {}
	Local prevAlias	    := GetArea()
	Local cFilter	    := ""                    
	Local cMoeda	    := ""
	Local cMsg          := ""
	Local dDataMudCargo := CtoD("//")
	Local nInd          := 1 
	Local aFXSal 		:= {}
	Local aFxEta 		:= {}
	Local aTpCasa 		:= {}
	Local aTpCarg 		:= {}
	Loca nVlrHora		:= 0
	
	aAdd(aVldHLO, { "RCE" , 1 , {"SRA->RA_SINDICA"}         , ID_MSGSINDI , {"RCE_CODIGO"} , .T. } ) // Dimensão Sindicato
	aAdd(aVldHLO, { "SR6" , 1 , {"SRA->RA_TNOTRAB"}         , ID_MSGTURNO , {"R6_TURNO"}   , .T. } ) // Dimensão Turno
	aAdd(aVldHLO, { "CTT" , 1 , {"SPI->PI_CC"}              , ID_MSGCEDCU , {"CTT_CUSTO"}  , .T. } ) // Dimensão Centro de Custo
	aAdd(aVldHLO, { "SX5" , 1 , {"'28'", "SRA->RA_CATFUNC"} , ID_MSGCATSA , {"HLO_CATSAL"} , .T. } ) // Dimensão Categoria Salarial
	aAdd(aVldHLO, { "SRJ" , 1 , {"SRA->RA_CODFUNC"}         , ID_MSGCARGO , {"RJ_FUNCAO"}  , .T. } ) // Dimensão Cargo             
	aAdd(aVldHLO, { "SX5" , 1 , {"'33'", "SRA->RA_ESTCIVI"} , ID_MSGESTCI , {"HLO_ESTCIV"} , .T. } ) // Dimensão Estado Civil
	aAdd(aVldHLO, { "SX5" , 1 , {"'26'", "SRA->RA_GRINRAI"} , ID_MSGGRINS , {"HLO_GRAINS"} , .T. } ) // Dimensão Grau de Instrução
	aAdd(aVldHLO, { "SX5" , 1 , {"'38'", "SRA->RA_TIPOADM"} , ID_MSGRELTR , {"HLO_RELTRB"} , .T. } ) // Dimensão Relação Trabalho
	aAdd(aVldHLO, { "SRA" , 1 , {"SPI->PI_MAT"}             , ID_MSGCOLAB , {"RA_MAT"}     , .T. } ) // Dimensão Colaborador
	aAdd(aVldHLO, { "SQB" , 1 , {"SRA->RA_DEPTO"}           , ID_MSGSECAO , {"QB_DEPTO"}   , .T. } ) // Dimensão Seção

	chkfile("SPI")         // Banco de horas	
	SPI->( dbSetOrder(2) ) // Filial + PI_MAT + Dtos(PI_DATA) + PI_PD
	
	cFilter := " PI_DATA >= STOD('" + cDataDe + "') "
	cFilter += " .AND. PI_DATA <= STOD('" + cDataAte + "') "
	cFilter += " .AND. PI_FILIAL = '" + xFilial("SPI") + "'"

	SPI->( DBSetFilter ( &("{|| " + cFilter + "}"), cFilter) )
	SPI->( dbGoTop() )

	chkfile("SRA")         // Funcionarios
	SRA->( dbSetOrder(1) ) // Filial + RA_MAT

	chkfile("SP9")         // Eventos
	SP9->( dbSetOrder(1) ) // Filial + P9_CODIGO

	chkfile("SRJ")         // Tranferencias	
	SRJ->( dbSetOrder(1) ) // Filial + RJ_FUNCAO

	//-------------------------------------------------------------------
	// Carrega o conteúdo das faixas  
	//-------------------------------------------------------------------
	aFXSal 	:= aBIToken( BIXGetParam( PARM_FAIXA_SALARIAL, "C", "" ), ";", .F. )	
	aFXEta 	:= aBIToken( BIXGetParam( PARM_FAIXA_ETARIA, "C", "" ), ";", .F. )
	aTpCasa := aBIToken( BIXGetParam( PARM_TEMPO_CASA, "C", "" ), ";", .F. )
	aTpCarg := aBIToken( BIXGetParam( PARM_TEMPO_CARGO, "C", "" ), ";", .F. )
	
	BIXLogMsgRej("BIXBancoHoras",GetMsg(ID_MSGINIEXTR) + " SPI." + CRLF) 

	While SPI->(! Eof() )

		If SRA->( MsSeek( xFilial("SRA") + SPI->PI_MAT ) ) .And. ;
			SP9->( MsSeek( xFilial("SP9") + SPI->PI_PD  ) ) .And. ;
			Empty(SPI->PI_DTBAIX)
			
			cMsg := GetMsg(ID_MSGANAMA) + SPI->PI_MAT  + " Recno: " + AllTrim(Str(SPI->(Recno()))) // Mensagem para LOG inicial de registro rejeitado

			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegiao( 'SRA', 'HLO', SRA->RA_NATURAL )
			BIXVldIntegridade( cAlias, @aVldReg )			 
			
			BIXVldIntegridade(cAlias, aVldHLO) // Valida os demais Lookups da fato
			BIXCriaLog({aVldHLO, aVldReg}, cMsg)        // Cria/gera as informações no arquivo de Log			
		
			If SRA->RA_CATFUNC == "S"
				nVlrHora := (SRA->RA_SALARIO / SRA->RA_HRSEMAN)			
			Else
				nVlrHora := (SRA->RA_SALARIO / SRA->RA_HRSMES)
			EndIf
			
			For nInd := 1 To Len(aMoedas)
				cMoeda := aMoedas[nInd]

				(cAlias)->( dbAppend() )
				
				BIXGravaLookUp(cAlias, aVldHLO) // Grava Lookup da fato
				BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da fato					
                
				// Dimensão Mão de Obra
				If SRJ->( MsSeek( xFilial("SRJ") + SPI->PI_CODFUNC) ) .And. !Empty(SRJ->RJ_MAOBRA)
					(cAlias)->HLO_TIPMOB := SRJ->RJ_MAOBRA
				Endif
				
				// Dimensão Tipo Horas
				If !Empty(SP9->P9_CLASEV)
					(cAlias)->HLO_TIPHRS := SP9->P9_CLASEV
				EndIf

				(cAlias)->HLO_MOEDA  := cMoeda                                                                         			 // Dimensão Moeda
				(cAlias)->HLO_FXASAL := BIXLoadFaixa( PARM_FAIXA_SALARIAL, SRA->RA_SALARIO, @aFxSal )                            // Dimensão Faixa Salarial
				(cAlias)->HLO_FXAETA := BIXLoadFaixa( PARM_FAIXA_ETARIA, DateDiffYMD(SRA->RA_NASC, SPI->PI_DATA)[1], @aFxEta )   // Dimensão Faixa Etária
				(cAlias)->HLO_TPCASA := BIXLoadFaixa( PARM_TEMPO_CASA, DateDiffYMD(SRA->RA_ADMISSA, SPI->PI_DATA)[1], @aTpCasa ) // Dimensão Tempo Casa
				(cAlias)->HLO_TPCARG := BIXLoadFaixa( PARM_TEMPO_CARGO, BIXRetTPCARG(SRA->RA_MAT, SPI->PI_DATA), @aTpCarg )      // Dimensão Tempo Cargo
				
				(cAlias)->HLO_DATA   := IIf( !Empty(SPI->PI_DATA), SPI->PI_DATA, DATE_EMPTY ) // Data Movto do Banco de Horas

				// Indicadores
				
				If SP9->P9_TIPOCOD == '2'
					(cAlias)->HLO_QBCOHR := (SPI->PI_QUANTV * -1)			                              			 // Qtde Horas Banco Horas				
					(cAlias)->HLO_VBCOHR := BIXConvMoeda((SPI->PI_QUANTV * nVlrHora * -1), 1, cMoeda, SPI->PI_DATA)  // Vl Horas Banco Horas
				Else
					(cAlias)->HLO_QBCOHR := SPI->PI_QUANTV 					                              			 // Qtde Horas Banco Horas								
					(cAlias)->HLO_VBCOHR := BIXConvMoeda(SPI->PI_QUANTV * nVlrHora, 1, cMoeda, SPI->PI_DATA)		 // Vl Horas Banco Horas
				EndIf

	        Next nInd
	        
		EndIf	
		SPI->( dbSkip() )     
	
	EndDo
	
	BIXLogMsgRej("BIXBancoHoras",GetMsg(ID_MSGFINET))
	SPI->( DBClearFilter() ) // Remove filtro
	RestArea(prevAlias)

Return