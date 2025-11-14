#Include 'Protheus.ch'

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*{Protheus.doc} UPDSGA39
Update que atribui o grupo de campo "032" para o campo TBI_META;

@author Juliani Schlickmann Damasceno
@since 12/03/2014
@version 11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDSGA39() 

Local cModulo := "SGA"
Local nVersao := UPDVERSAO
Local bPrepar := {|| SGA39INI() }
	
NgCriaUpd(cModulo, bPrepar, nVersao)

Return

//---------------------------------------------------------------------
/*{Protheus.doc} SGA39INI
Funcao que carrega variáveis para alteração do dicionário.

@author Juliani Schlickmann Damasceno
@since 12/03/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function SGA39INI() 
Local nTamanho := TAMSX3("TBI_META")[1]

aSx3Alter	:= {}
aSX2		:= {}

dbSelectArea("SXG")
dbSetOrder(1)
If dbSeek("032")
	nTamanho := SXG->XG_SIZE
EndIf

//---------------------------------
// Preparando SX2 - Tabela
//---------------------------------
aAdd(aSX2,{"TBI"}) // Objetivos e Metas

//---------------------------------
// Preparando SX3 - Campos
//---------------------------------
aAdd(aSx3Alter,{"TBI","TBI_META","X3_GRPSXG" ,"032"		})
aAdd(aSx3Alter,{"TBI","TBI_META","X3_TAMANHO",nTamanho	})

Return