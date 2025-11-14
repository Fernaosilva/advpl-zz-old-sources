#INCLUDE "UPDSGACH1.CH"
#Include "Protheus.ch"

#define UPDVERSAO 1   
 
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA49
Cria um segundo índice na tabela TB2.
SS: 025041

@author Gabriel Augusto Werlich
@since 07/08/2015
@return
/*/ 
//---------------------------------------------------------------------
User Function UPDSGA49()
	
	Local cModulo := "SGA" //Modulo utilizado.
	Local bPrepar := {|| fUpdIni() } //Função inicial.
	Local nVersao := UPDVERSAO //Versão do programa.
	
	NGCriaUpd(cModulo,bPrepar,nVersao)

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIni
Carrega váriaveis para alteração do dicionario.

@author Gabriel Augusto Werlich
@since 07/08/2015
@return
/*/ 
//---------------------------------------------------------------------
Static Function fUpdIni()

	aSix := {}
	aSX2 := {}
	aAdd(aSX2,{"TB2"})
	aAdd(aSix,{"TB2","2","TB2_FILIAL+TB2_DESLOC" ,STR0172,STR0172,STR0172,"S","S"}) //"Descrição"###"Descrição"###"Descrição"
   
Return  