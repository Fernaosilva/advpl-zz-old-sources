#Include "Protheus.ch"
#Include "UPDMNTCH.ch"

#define UPDVERSAO 2
//---------------------------------------------------------------------
/*{Protheus.doc} UPDMNT89

Programa(s)	: UPDMNT89 – Alteração do campo TTM_FILPRO.
Tabela(s)	: TTM - Tabela De Veiculos do Grupo.
Definição	: Alterar o tamanho do campo TTM_FILPRO.

@author Tainã Alberto Cardoso
@since	27/02/2014
@uso	SIGAMNT
//---------------------------------------------------------------------
*/ 
User Function UPDMNT89()

	Local cModulo	:= "MNT"
	Local nVersao	:= UPDVERSAO
	Local bPrepar 	:= {|| UPDMNT89INI()}
	Local bFinish	:= {|| () }
	
	NGCRIAUPD( cModulo, bPrepar, nVersao, bFinish )	

Return
//---------------------------------------------------------------------
/*{Protheus.doc} UPDMNT89INI
Função que carrega as variáveis para alteração do dicionario.

@author Tainã Alberto Cardoso
@since  27/02/2014
@uso	SIGAMNT
//---------------------------------------------------------------------
*/
Static Function UPDMNT89INI()

	Local nSizeFil	 := If(FindFunction("FWSizeFilial"),FwSizeFilial(),Len(SX6->X6_FIL))
	Local lFrota	  := If( SuperGetMv("MV_NGMNTFR",.F.,"N") == "S", .t. , .f. )
	
	If !NGCADICBASE('TTM_FILPRO','A','TTM',.F.)
		NGUpdObserv(STR0438,.F.) //"Este update é necessário apenas para ambientes multi-empresa que foram migrados da versão 10 para versão 11"
		Return .F.
	ElseIf !lFrota
		NGUpdObserv(STR0439,.F.) //"Para utilizar este processo é necessário estar com o parâmetro MV_NGMNTFR habilitado"
		Return .F.
	Else
		aSX3Alter := {}
	
		//------------------------
		// PREPARANDO SX2 - Tabela
		//------------------------
		aAdd( aSX2, { "TTM" } )
		
		aAdd(aSx3Alter,{"TTM","TTM_FILPRO","X3_TAMANHO",nSizeFil})
	Endif

Return 