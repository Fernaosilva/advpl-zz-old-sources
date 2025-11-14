#INCLUDE "Protheus.ch"

#define UPDVERSAO 1//Versao do update

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTC1
UPDATE tem a finalidade de realizar a alteração de tamanho do campo 
da TN2

@author Jean Pytter da Costa
@since 31/08/15
  
@return 
/*/
//---------------------------------------------------------------------
User Function UPDMDTC1()
	Local cModulo := "MDT"
	Local bPrepar := {|| fInicio() }
	Local nVersao := UPDVERSAO
	 
	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio   
Função inicial do UpDate, responsável pela alteração do tamanho do campo
da TN2.
   
@author Jean Pytter da Costa
@since 31/08/2015
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fInicio()

//-------------------------------------------------    
//-  Preparando o SX2                             -
//-------------------------------------------------
	aSX2:= {}

	aAdd(aSX2, {"TN2"})

//-------------------------------------------------
//-  Alteração de SX3                             -
//-------------------------------------------------    
	aSX3Alter := {}

	aAdd(aSx3Alter,{"TN2","TN2_NOMEXA","X3_TAMANHO",40})//Troca tamanho do campo.

Return
 