#INCLUDE "Protheus.ch"

#define UPDVERSAO 1//Versao do update

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTB1
UPDATE tem a finalidade de realizar a alteração de tamanho do campo 
da TM8.

@author Guilherme Freudenburg
@since 24/10/2014
  
@return 
/*/
//---------------------------------------------------------------------
User Function UPDMDTB1()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fInicio() }
	Local nVersao := UPDVERSAO   
	 
	NGCriaUpd(cModulo,bPrepar,nVersao)
Return   

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio   
Função inicial do UpDate, responsável pela alteração do tamanho do campo
da TM8.
   
@author Guilherme Freudenburg   
@since 24/10/2014
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fInicio()	

Local nTamanho:= 6 //Tamanho que receberá o campo
 
//-------------------------------------------------    
//-  Preparando o SX2                             -
//-------------------------------------------------
aSX2:= {} 

aAdd(aSX2, {"TM8"})   

//-------------------------------------------------
//-  Alteração de SX3                             -
//-------------------------------------------------    
aSX3Alter := {}

aAdd(aSx3Alter,{"TM8","TM8_UNIDAD","X3_TAMANHO",nTamanho})//Troca tamanho do campo.

Return   
 