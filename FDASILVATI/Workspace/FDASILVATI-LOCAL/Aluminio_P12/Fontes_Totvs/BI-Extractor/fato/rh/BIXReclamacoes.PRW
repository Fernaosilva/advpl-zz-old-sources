#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXReclamacoes
Extrator para a Fato RH (Processos) do Projeto Extrator TOTVS B.I.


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
function BIXReclamacoes(aParam)
	//Processa a tabela de Compras
	BIXReclamacoes():BIXReclamacoes(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXReclamacoes
Classe do extrator para a fato RH (Processos) do Projeto Extrator TOTVS B.I.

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
Class BIXReclamacoes from BIXProcess
	
	method BIXReclamacoes() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXReclamacoes
Construtor do extrator para a fato RH (Processos) do Projeto Extrator TOTVS B.I.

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
method BIXReclamacoes(aParam) class BIXReclamacoes
	Local aFKs   := {}

	aAdd( aFKs, {"HLF_SINDIC"	, "RCE"})
	aAdd( aFKs, {"HLF_SECAO"	, "SQB"})	
	aAdd( aFKs, {"HLF_NIVHIE"	, LK_EMPTY})

	::BIXProcess(aParam, aFKs, "HLF")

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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXReclamacoes 

	Local aVldHLF       := {}
	Local prevAlias     := GetArea()
	Local cFilter       := ""
	Local cMsg          := "" 
	Local cColabr       := ""  
	Local dDataMudCargo := CtoD("//")
	Local aTpCasa 		:= {}
	Local aTpCarg 		:= {}	
	
	aAdd(aVldHLF, { "SX5" , 1 , {"'26'", "SRA->RA_GRINRAI"}     , ID_MSGGRINS , {"HLF_GRAINS"}        , .T. } ) // Dimensão Grau de Instrução
	aAdd(aVldHLF, { "RCE" , 1 , {"RE0->RE0_CODSIN"}             , ID_MSGSINDI , {"RCE_CODIGO"}        , .T. } ) // Dimensão Sindicato
	aAdd(aVldHLF, { "SX5" , 1 , {"'31'", "SRA->RA_SITFOLH"}     , ID_MSGSITCO , {"HLF_SITCLB"}        , .T. } ) // Dimensão Situação do Colaborador	
	aAdd(aVldHLF, { "SQB" , 1 , {"SRA->RA_DEPTO"}               , ID_MSGSECAO , {"QB_DEPTO"}          , .T. } ) // Dimensão Seção

	chkfile("SRA")         // Funcionarios
	SRA->( dbSetOrder(1) ) // Filial + RA_MAT

	chkfile("RE0")
	RE0->( dbSetOrder(1) )

	cFilter := " (RE0_DTPROC >= STOD('" + cDataDe + "') .And. RE0_DTPROC <= STOD('" + cDataAte + "')) .Or. "
	cFilter += " (RE0_DTPROT >= STOD('" + cDataDe + "') .And. RE0_DTPROT <= STOD('" + cDataAte + "')) .Or. "
	cFilter += " (RE0_DTARQU >= STOD('" + cDataDe + "') .And. RE0_DTARQU <= STOD('" + cDataAte + "')) "		
	cFilter += " .And. RE0_FILIAL = '" + xFilial("RE0") + "'"
	
	RE0->( dbSetFilter ( &("{|| " + cFilter + "}"), cFilter) )
	RE0->( dbGoTop() )

	chkfile("RDZ")
	RDZ->( dbSetOrder(2) )	

	//-------------------------------------------------------------------
	// Carrega o conteúdo das faixas  
	//-------------------------------------------------------------------
	aTpCasa := aBIToken( BIXGetParam( PARM_TEMPO_CASA, "C", "" ), ";", .F. )
	aTpCarg := aBIToken( BIXGetParam( PARM_TEMPO_CARGO, "C", "" ), ";", .F. )

	BIXLogMsgRej("BIXReclamacoes",GetMsg(ID_MSGINIEXTR) + " RE0." + CRLF)

	While RE0->(! EoF() )
		
		If RDZ->(MsSeek(xFilial("RDZ") + RE0->RE0_RECLAM))
			cColabr := SubStr(RDZ->RDZ_CODENT,TamSX3("RDZ_FILIAL")[1] + 1)
		EndIf
		
		If SRA->(MsSeek(xFilial("SRA") + cColabr))
	   
	  		cMsg := GetMsg(ID_MSGANFUN) + SRA->RA_MAT  + " Recno: " + AllTrim(Str(SRA->(Recno()))) // Mensagem para LOG inicial de registro rejeitado

			BIXVldIntegridade(cAlias, aVldHLF) // Valida os demais Lookups da fato
			BIXCriaLog({aVldHLF}, cMsg)        // Cria/gera as informações no arquivo de Log  		
	
			(cAlias)->( dbAppend() ) 
			
			BIXGravaLookUp(cAlias, aVldHLF) // Grava Lookup da fato

			(cAlias)->HLF_COLREC := BIXDoPkOrigem({{"RA_MAT", cColabr }}, "SRA")                                    // Dimensão Colaborador 
			(cAlias)->HLF_TPCASA := BIXLoadFaixa( PARM_TEMPO_CASA, DateDiffYMD(SRA->RA_ADMISSA, IIf(!Empty(SRA->RA_DEMISSA), SRA->RA_DEMISSA, stod(cDataAte)))[1], @aTpCasa ) // Dimensão Tempo Casa
			(cAlias)->HLF_TPCARG := BIXLoadFaixa( PARM_TEMPO_CARGO, BIXRetTPCARG(SRA->RA_MAT, RE0->RE0_DTPROC), @aTpCarg )    // Dimensão Tempo Cargo

			// Indicadores 
			(cAlias)->HLF_DTPROC := IIf( !Empty(RE0->RE0_DTPROT), RE0->RE0_DTPROT, DATE_EMPTY ) // Data de Abertura do Processo
			(cAlias)->HLF_DTFIMP := IIf( !Empty(RE0->RE0_DTARQU), RE0->RE0_DTARQU, DATE_EMPTY ) // Data de Encerramento do Processo 
			(cAlias)->HLF_DATA   := IIf( !Empty(RE0->RE0_DTPROC), RE0->RE0_DTPROC, DATE_EMPTY ) // Data do Periodo Informado (Mês/Ano)
			(cAlias)->HLF_NUMPRC := RE0->RE0_NUM                                                // Numero Processo 
			(cAlias)->HLF_QTRECL := 1                                                           // Qtde Reclamações 

		EndIf
			
		RE0->( dbSkip() )    

	EndDo

	RE0->( DBClearFilter() ) // Remove filtro
	BIXLogMsgRej("BIXReclamacoes",GetMsg(ID_MSGFINET))
	RestArea(prevAlias)

Return
