#include "BIXDefs.ch"
#include "bixcolaborador.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXColaborador
Extrator para a dimensão Colaborador do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   09/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXColaborador(aParam)
	
	// processa a tabela de Colaborador
	BIXColaborador():BIXColaborador(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXColaborador
Classe do extrator para a dimensão Colaborador do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   09/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXColaborador from BIXProcess
	
	method BIXColaborador() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXColaborador
Construtor do extrator para a dimensão Colaborador do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   09/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXColaborador(aParam) class BIXColaborador
	Local aFKs := {}

	aAdd( aFKs, {"HJM_COLABR", "SRA"} )

	::BIXProcess(aParam, aFKs, "HJM")
return



//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   09/08/2010
@param cAlias, Alias usado para abrir o Colaboradorr
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXColaborador

	SRA->( dbSetOrder(1) )
	SRA->( dbSeek(xFilial("SRA")) )
	While SRA->(! EoF() ) .And. SRA->RA_FILIAL == xFilial("SRA")
		(cAlias)->( dbAppend() )
		(cAlias)->RA_MAT		:= SRA->RA_MAT

		(cAlias)->HJM_CODIGO	:= SRA->RA_MAT
		(cAlias)->HJM_PNECES	:= SRA->RA_DEFIFIS
		(cAlias)->HJM_GENERO	:= SRA->RA_SEXO
		(cAlias)->HJM_DTNASC	:= SRA->RA_NASC
		(cAlias)->HJM_NOME		:= SRA->RA_NOME
		(cAlias)->HJM_EXTERN	:= DESC_EMPTY
		(cAlias)->HJM_EXTEMP	:= DESC_EMPTY
		
		if SRA->RA_SEXO == "F"
			(cAlias)->HJM_DSGNRO := STR0001 // "Feminino"
		else
			(cAlias)->HJM_DSGNRO := STR0002 // "Masculino"
		endif
		
		//1=Indigena;2=Branca;4=Negra;6=Amarela;8=Parda;9=Nao Informado
		do case
	   		case SRA->RA_RACACOR == "1" 
	   			(cAlias)->HJM_DSRACA := STR0003 // "Indigena"
	   			(cAlias)->HJM_RACA	 := 1
	   		case SRA->RA_RACACOR == "2" 
	   			(cAlias)->HJM_DSRACA := STR0004 // "Branca"
	   			(cAlias)->HJM_RACA	 := 2
	   		case SRA->RA_RACACOR == "4" 
	   			(cAlias)->HJM_DSRACA := STR0005 // "Negra"
	   			(cAlias)->HJM_RACA	 := 4
	   		case SRA->RA_RACACOR == "6" 
	   			(cAlias)->HJM_DSRACA := STR0006 // "Amarela"
	   			(cAlias)->HJM_RACA	 := 6			
	   		case SRA->RA_RACACOR == "8" 
	   			(cAlias)->HJM_DSRACA := STR0007 // "Parda"
	   			(cAlias)->HJM_RACA	 := 8
	   		otherwise
	   			(cAlias)->HJM_DSRACA := STR0008 // "Nao Informado"
	   			(cAlias)->HJM_RACA	 := 9
	   	endcase
	   	
	   	// Colaborador (T) - Desligado (F) - Não Desligado
	   	If !Empty(SRA->RA_DEMISSA) .And. SRA->RA_SITFOLH == "D"
	   		(cAlias)->HJM_DESLIG := "T"
	   	Else
	   		(cAlias)->HJM_DESLIG := "F"
	   	EndIF 
	   	
	   	// Prestador de serviço (S) - Sim (N) - Não
	   	If SRA->RA_CATFUNC == "A"
	   		(cAlias)->HJM_PRSERV := "S"
	   	Else
	   		(cAlias)->HJM_PRSERV := "N"
	   	EndIf

		SRA->( dbSkip() )
	EndDo
	
return