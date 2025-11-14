#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTreinamento
Extrator para a Fato RH (Treinamento) do Projeto Extrator TOTVS B.I.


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
function BIXTreinamento(aParam)
	
	// processa a tabela de Compras
	BIXTreinamento():BIXTreinamento(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTreinamento
Classe do extrator para a fato RH (Treinamento) do Projeto Extrator TOTVS B.I.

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
Class BIXTreinamento from BIXProcess
	
	method BIXTreinamento() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTreinamento
Construtor do extrator para a fato RH (Treinamento) do Projeto Extrator TOTVS B.I.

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
method BIXTreinamento(aParam) class BIXTreinamento
	Local aFKs := {}

	aAdd( aFKs, {"HLM_SINDIC"	, "RCE"})
	aAdd( aFKs, {"HLM_TURNO"	, "SR6"})
	aAdd( aFKs, {"HLM_COLABR"	, "SRA"})
	aAdd( aFKs, {"HLM_CCUSTO"	, "CTT"})
	aAdd( aFKs, {"HLM_INSTIT"	, "RA0"})
	aAdd( aFKs, {"HLM_INSTRU"	, "RA7"})
	aAdd( aFKs, {"HLM_CURSO"	, "RA1"})
	aAdd( aFKs, {"HLM_TIPCUR"	, "SQX"})   
	aAdd( aFKs, {"HLM_CARGO"	, "SRJ"})
	aAdd( aFKs, {"HLM_SECAO"	, "SQB"})
	If AliasInDic("CC2") 
		aAdd( aFKs, {"HLM_REGIAO", "CC2"} )
	EndIf		
	aAdd( aFKs, {"HLM_NIVHIE"	, LK_EMPTY})
	aAdd( aFKs, {"HLM_PLCCST"	, LK_EMPTY})
	aAdd( aFKs, {"HLM_LOCALI"	, LK_EMPTY})
	aAdd( aFKs, {"HLM_PLOTAC"	, LK_EMPTY})
	aAdd( aFKs, {"HLM_ULOTAC"	, LK_EMPTY})
	aAdd( aFKs, {"HLM_BOLSA"	, LK_EMPTY})
	aAdd( aFKs, {"HLM_MOTTRE"	, LK_EMPTY})

	::BIXProcess(aParam, aFKs, "HLM")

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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTreinamento
	Local aMoedas	    := BIXGetMoeFato(::cTabStage)
	Local aVldHLM       := {}
	Local aVldRA4       := {}
	Local aVldRA3       := {}
	Local aVldReg		:= {}
	Local prevAlias 	:= GetArea()
	Local cFilter		:= ""                    
	Local cMoeda	    := ""
	Local cMsg          := ""
	Local dDataMudCargo := CtoD("//")
	Local nInd          := 1 
	Local aFXSal 		:= {}
	Local aFxEta 		:= {}
	Local aTpCasa 		:= {}
	Local aTpCarg 		:= {}	
	
	aAdd(aVldHLM, { "SX5" , 1 , {"'28'", "SRA->RA_CATFUNC"} , ID_MSGCATSA , {"HLM_CATSAL"} , .T. } ) // Dimensão Categoria Salarial
	aAdd(aVldHLM, { "RCE" , 1 , {"SRA->RA_SINDICA"}         , ID_MSGSINDI , {"RCE_CODIGO"} , .T. } ) // Dimensão Sindicato	
	aAdd(aVldHLM, { "SR6" , 1 , {"SRA->RA_TNOTRAB"}         , ID_MSGTURNO , {"R6_TURNO"}   , .T. } ) // Dimensão Turno	
	aAdd(aVldHLM, { "CTT" , 1 , {"SRA->RA_CC"}              , ID_MSGCEDCU , {"CTT_CUSTO"}  , .T. } ) // Dimensão Centro de Custo	
	aAdd(aVldHLM, { "RA7" , 1 , {"RA2->RA2_INSTRU"}         , ID_MSGINSTR , {"RA7_INSTRU"} , .T. } ) // Dimensão Instrutor	
	aAdd(aVldHLM, { "SQX" , 1 , {"RA1->RA1_TIPOPP"}         , ID_MSGTPCUR , {"QX_CODIGO"}  , .T. } ) // Dimensão Tipo de Curso
	aAdd(aVldHLM, { "SX5" , 1 , {"'33'", "SRA->RA_ESTCIVI"} , ID_MSGESTCI , {"HLM_ESTCIV"} , .T. } ) // Dimensão Estado Civil
	aAdd(aVldHLM, { "SX5" , 1 , {"'26'", "SRA->RA_GRINRAI"} , ID_MSGGRINS , {"HLM_GRAINS"} , .T. } ) // Dimensão Grau de Instrução		
	aAdd(aVldHLM, { "SX5" , 1 , {"'38'", "SRA->RA_TIPOADM"} , ID_MSGRELTR , {"HLM_RELTRB"} , .T. } ) // Dimensão Relação Trabalho
	aAdd(aVldHLM, { "SRJ" , 1 , {"SRA->RA_CODFUNC"}         , ID_MSGCARGO , {"RJ_FUNCAO"}  , .T. } ) // Dimensão Cargo	
	aAdd(aVldHLM, { "SQB" , 1 , {"SRA->RA_DEPTO"}           , ID_MSGSECAO , {"QB_DEPTO"}   , .T. } ) // Dimensão Seção

// =================================== FLUXO DA RA4
	
	aAdd(aVldRA4, { "SRA" , 1 , {"RA4->RA4_MAT"}            , ID_MSGCOLAB , {"RA_MAT"}     , .T. } ) // Dimensão Colaborador
	aAdd(aVldRA4, { "RA1" , 1 , {"RA4->RA4_CURSO"}          , ID_MSGCURSO , {"RA1_CURSO"}  , .T. } ) // Dimensão Curso
	aAdd(aVldRA4, { "RA0" , 1 , {"RA4->RA4_ENTIDA"}         , ID_MSGINSTI , {"RA0_ENTIDA"} , .T. } ) // Dimensão Instituição

	chkfile("RA4")         // Curso de funcionário	
	RA4->( dbSetOrder(1) ) // Filial + ...
	
	cFilter := " RA4_DATAIN >= STOD('" + cDataDe + "') "
	cFilter += " .AND. RA4_DATAIN <= STOD('" + cDataAte + "') "
	cFilter += " .AND. RA4_FILIAL = '" + xFilial("RA4") + "'"

	RA4->( DBSetFilter ( &("{|| " + cFilter + "}"), cFilter) )
	RA4->( dbGoTop() )
	
	chkfile("RA1")         // Cursos
	RA1->( dbSetOrder(1) ) // Filial + RA1_CURSO

	chkfile("RA2")         // Treinamento
	RA2->( dbSetOrder(2) ) // RA2_FILIAL + RA2_CURSO + RA2_TURMA

	chkfile("SRA")         // Funcionário
	SRA->( dbSetOrder(1) ) // Filial + RA_MAT

	chkfile("SRJ")         // Funções
	SRJ->( dbSetOrder(1) ) // Filial + RJ_FUNCAO

	chkfile("RA0")         // Entidades
	RA0->( dbSetOrder(1) ) // Filial + RA0_ENTIDA

	//-------------------------------------------------------------------
	// Carrega o conteúdo das faixas  
	//-------------------------------------------------------------------
	aFXSal 	:= aBIToken( BIXGetParam( PARM_FAIXA_SALARIAL, "C", "" ), ";", .F. )	
	aFXEta 	:= aBIToken( BIXGetParam( PARM_FAIXA_ETARIA, "C", "" ), ";", .F. )
	aTpCasa := aBIToken( BIXGetParam( PARM_TEMPO_CASA, "C", "" ), ";", .F. )
	aTpCarg := aBIToken( BIXGetParam( PARM_TEMPO_CARGO, "C", "" ), ";", .F. )
    
	BIXLogMsgRej("BIXTreinamento",GetMsg(ID_MSGINIEXTR) + " RA4 ." + CRLF) 

	While RA4->(! Eof() )

		RA2->( dbSetOrder(2) )
		
		If  RA1->( MsSeek( xFilial("RA1") + RA4->RA4_CURSO  ) ) .And. ;
			RA2->( MsSeek( xFilial("RA2") + RA4->RA4_CURSO  ) ) .And. ;
			RA0->( MsSeek( xFilial("RA0") + RA4->RA4_ENTIDA ) ) .And. ;
			SRA->( MsSeek( xFilial("SRA") + RA4->RA4_MAT 	) ) .And. ;
			SRJ->( MsSeek( xFilial("SRJ") + SRA->RA_CODFUNC ) )

			cMsg := GetMsg(ID_MSGANTRE) + RA4->RA4_CURSO  + " Recno: " + AllTrim(Str(RA4->(Recno()))) // Mensagem para LOG inicial de registro rejeitado
			
			RA2->( dbSetOrder(1) ) // RA2_FILIAL + RA2_CALEND + RA2_CURSO + RA2_TURMA
			RA2->( MsSeek( xFilial("RA2") + RA4->RA4_CALEND + RA4->RA4_CURSO + RA4->RA4_TURMA  ) )

			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegiao( 'SRA', 'HLM', SRA->RA_NATURAL )
			BIXVldIntegridade( cAlias, @aVldReg )	
						
			BIXVldIntegridade(cAlias, aVldHLM)   // Valida os demais Lookups da fato
			BIXVldIntegridade(cAlias, aVldRA4)   // Valida os demais Lookups da fato
			
			BIXCriaLog({aVldHLM, aVldRA4, aVldReg}, cMsg) // Cria/gera as informações no arquivo de Log			
					
			For nInd := 1 To Len(aMoedas)
				cMoeda := aMoedas[nInd]

				(cAlias)->( dbAppend() )
				
				BIXGravaLookUp(cAlias, aVldHLM) // Grava Lookup da fato
				BIXGravaLookUp(cAlias, aVldRA4) // Grava Lookup da fato
				BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da fato					
	
				(cAlias)->HLM_MOEDA  := cMoeda                                                                            // Dimensão Moeda				
				(cAlias)->HLM_FXASAL := BIXLoadFaixa( PARM_FAIXA_SALARIAL, SRA->RA_SALARIO, @aFxSal )                              // Dimensão Faixa Salarial
				(cAlias)->HLM_FXAETA := BIXLoadFaixa( PARM_FAIXA_ETARIA, DateDiffYMD(SRA->RA_NASC, RA4->RA4_DATAIN)[1], @aFxEta )  // Dimensão Faixa Etária
				(cAlias)->HLM_TPCASA := BIXLoadFaixa( PARM_TEMPO_CASA, DateDiffYMD(SRA->RA_ADMISSA, RA4->RA4_DATAIN)[1], @aTpCasa ) // Dimensão Tempo Casa				
				(cAlias)->HLM_TPCARG := BIXLoadFaixa( PARM_TEMPO_CARGO, BIXRetTPCARG(SRA->RA_MAT, RA4->RA4_DATAFI), @aTpCarg )      // Dimensão Tempo Cargo
				
				// Dimensão Mão de Obra
				If !Empty(SRJ->RJ_MAOBRA)
					(cAlias)->HLM_TIPMOB := SRJ->RJ_MAOBRA
				Endif
				
				// Indicadores
				(cAlias)->HLM_STTREI := "S"                                                         // Treinamento Concluido
				(cAlias)->HLM_DATA   := IIf( !Empty(RA4->RA4_DATAFI), RA4->RA4_DATAFI, DATE_EMPTY ) // Data de Realização do Treinamento
				(cAlias)->HLM_QHTREI := RA1->RA1_HORAS                                              // Qtde Horas Treinamento 
				(cAlias)->HLM_VTREIN := BIXConvMoeda(RA1->RA1_VALOR,1,cMoeda,RA4->RA4_DATAIN)       // Vl Treinamento
				(cAlias)->HLM_QCTREI := 1                                                           // Qtde Colaboradores Treinados
				(cAlias)->HLM_VINVEP := NUM_EMPTY                                                   // Vl Investimento Empresa
				(cAlias)->HLM_VINVCL := NUM_EMPTY                                                   // Vl Investimento Colaborador 
				(cAlias)->HLM_DBOLSA := NUM_EMPTY                                                   // Qtde Dias Bolsa Estudo
				(cAlias)->HLM_QBOLSA := NUM_EMPTY                                                   // Qtde Colaboradores Bolsistas
				
            Next nInd
		EndIf
			
		RA4->( dbSkip() )

	EndDo
  
	RA4->( DBClearFilter() ) // Remove filtro

// =================================== FLUXO DA RA3

	aAdd(aVldRA3, { "SRA" , 1 , {"RA3->RA3_MAT"}    , ID_MSGTPCUR , {"RA_MAT"}     , .T. } ) // Dimensão Colaborador
	aAdd(aVldRA3, { "RA1" , 1 , {"RA3->RA3_CURSO"}  , ID_MSGCURSO , {"RA1_CURSO"}  , .T. } ) // Dimensão Curso	
	aAdd(aVldRA3, { "RA0" , 1 , {"RA2->RA2_ENTIDA"} , ID_MSGINSTI , {"RA0_ENTIDA"} , .T. } ) // Dimensão Instituição
	
	chkfile("RA3")         // Curso de funcionário	
	RA3->( dbSetOrder(1) ) // Filial + ...
	
	cFilter := " RA3_DATA >= STOD('" + cDataDe + "') "
	cFilter += " .AND. RA3_DATA <= STOD('" + cDataAte + "') "
	cFilter += " .AND. RA3_FILIAL = '" + xFilial("RA3") + "'"

	RA3->( DBSetFilter ( &("{|| " + cFilter + "}"), cFilter) )
	RA3->( dbGoTop() )
	
	BIXLogMsgRej("BIXTreinamento",GetMsg(ID_MSGINIEXTR) + " RA3 ." + CRLF) 

	While RA3->(! Eof() )
    	
    	RA2->( dbSetOrder(2) )
    	
		If  RA1->( MsSeek( xFilial("RA1") + RA3->RA3_CURSO  ) ) .And. ;
			RA2->( MsSeek( xFilial("RA2") + RA3->RA3_CURSO  ) ) .And. ;
			SRA->( MsSeek( xFilial("SRA") + RA3->RA3_MAT 	) ) .And. ;
			SRJ->( MsSeek( xFilial("SRJ") + SRA->RA_CODFUNC ) )

			cMsg := GetMsg(ID_MSGANTRE) + RA3->RA3_CURSO  + " Recno: " + AllTrim(Str(RA3->(Recno()))) // Mensagem para LOG inicial de registro rejeitado
			
			RA2->( dbSetOrder(1) ) // RA2_FILIAL + RA2_CALEND + RA2_CURSO + RA2_TURMA
			RA2->( MsSeek( xFilial("RA2") + RA3->RA3_CALEND + RA3->RA3_CURSO + RA3->RA3_TURMA  ) )

			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegiao( 'SRA', 'HLM', SRA->RA_NATURAL )
			BIXVldIntegridade( cAlias, @aVldReg )	
						
			BIXVldIntegridade(cAlias, aVldHLM)   // Valida os demais Lookups da fato
			BIXVldIntegridade(cAlias, aVldRA3)   // Valida os demais Lookups da fato
						
			BIXCriaLog({aVldHLM, aVldRA3, aVldReg}, cMsg) // Cria/gera as informações no arquivo de Log			
					
			For nInd := 1 To Len(aMoedas)
				cMoeda := aMoedas[nInd]

				(cAlias)->( dbAppend() )
				
				BIXGravaLookUp(cAlias, aVldHLM) // Grava Lookup da fato				
				BIXGravaLookUp(cAlias, aVldRA3) // Grava Lookup da fato
				BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da fato					
	
				(cAlias)->HLM_MOEDA  := cMoeda                                                                          // Dimensão Moeda				
				(cAlias)->HLM_FXASAL := BIXLoadFaixa( PARM_FAIXA_SALARIAL, SRA->RA_SALARIO, @aFxSal )                            // Dimensão Faixa Salarial
				(cAlias)->HLM_FXAETA := BIXLoadFaixa( PARM_FAIXA_ETARIA, DateDiffYMD(SRA->RA_NASC, RA3->RA3_DATA)[1], @aFxEta )  // Dimensão Faixa Etária
				(cAlias)->HLM_TPCASA := BIXLoadFaixa( PARM_TEMPO_CASA, DateDiffYMD(SRA->RA_ADMISSA, RA3->RA3_DATA)[1], @aTpCasa ) // Dimensão Tempo Casa				
				(cAlias)->HLM_TPCARG := BIXLoadFaixa( PARM_TEMPO_CARGO, BIXRetTPCARG(SRA->RA_MAT, RA3->RA3_DATA), @aTpCarg )      // Dimensão Tempo Cargo
				
				// Dimensão Mão de Obra
				If !Empty(SRJ->RJ_MAOBRA)
					(cAlias)->HLM_TIPMOB := SRJ->RJ_MAOBRA
				Endif
			
				// Indicadores
				(cAlias)->HLM_STTREI := "N"                                                     // Treinamento Concluido
				(cAlias)->HLM_DATA   := IIf( !Empty(RA3->RA3_DATA), RA3->RA3_DATA, DATE_EMPTY ) // Data de Realização do Treinamento
				(cAlias)->HLM_QHTREI := RA1->RA1_HORAS                                          // Qtde Horas Treinamento 
				(cAlias)->HLM_VTREIN := BIXConvMoeda(RA1->RA1_VALOR,1,cMoeda,RA3->RA3_DATA)     // Vl Treinamento
				(cAlias)->HLM_QCTREI := NUM_EMPTY                                               // Qtde Colaboradores Treinados
				(cAlias)->HLM_VINVEP := NUM_EMPTY                                               // Vl Investimento Empresa
				(cAlias)->HLM_VINVCL := NUM_EMPTY                                               // Vl Investimento Colaborador 
				(cAlias)->HLM_DBOLSA := NUM_EMPTY                                               // Qtde Dias Bolsa Estudo
				(cAlias)->HLM_QBOLSA := NUM_EMPTY                                               // Qtde Colaboradores Bolsistas
				
            Next nInd
		EndIf 
			
		RA3->( dbSkip() )

	EndDo		

	RA3->( DBClearFilter() ) // Remove filtro	
	
	BIXLogMsgRej("BIXTreinamento",GetMsg(ID_MSGFINET))	
	RestArea(prevAlias)

Return
