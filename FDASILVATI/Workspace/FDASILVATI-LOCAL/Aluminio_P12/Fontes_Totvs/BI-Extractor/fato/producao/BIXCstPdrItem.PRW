#include "BIXDefs.ch"
#include "bixfatos.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCstPdrItem
Extrator para a tabela fato Custo Padrão por Item do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   23/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXCstPdrItem(aParam)
		
	// processa a tabela de Custo Padrão por Item
	BIXCstPdrItem():BIXCstPdrItem(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCstPdrItem
Classe do extrator para a tabela fato Custo Padrão por Item do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   23/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXCstPdrItem from BIXProcess
	
	method BIXCstPdrItem() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCstPdrItem
Construtor do extrator para a tabela fato Custo Padrão por Item do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   23/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXCstPdrItem(aParam) class BIXCstPdrItem
	Local aParms := {}
	Local aFKs := {}
	
	aAdd( aFKs, {"HKU_ITEM"		, "SB1"} )
	aAdd( aFKs, {"HKU_FAMCOM"	, "ACU"} )
	aAdd( aFKs, {"HKU_GRPEST"	, "SBM"} )
	aAdd( aFKs, {"HKU_LINHAP"	, LK_EMPTY} )
	aAdd( aFKs, {"HKU_REFER"	, LK_EMPTY} )
	
	//Permitir somente periodos mensais
	aParms := ::BIXVldMonth(aParam, STR0003 + "(HKU)") // "Custo Padrão por Item "

	::BIXProcess(aParms, aFKs, "HKU")     
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   19/11/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCstPdrItem
	Local aVldHKU  := {}
	Local aVldACV  := {}
	Local aMoedas  := BIXGetMoeFato(::cTabStage)
	Local cMoeda   := ""
	Local cMsg     := ""
	Local nMoeda   := 1	
	Local nCusto   := 0

	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHKU, { "SX5" , 1 , {"'02'", "SB1->B1_TIPO"} , ID_MSGFAMMA , {"HKU_FAMMAT"} , .T. } ) // Dimensão Família Material
	aAdd(aVldHKU, { "SBM" , 1 , {"SB1->B1_GRUPO"}        , ID_MSGGRUES , {"BM_GRUPO"}   , .T. } ) // Dimensão Grupo de Estoque
	
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}      , ID_MSGFAMCO , {"ACU_COD"}    , .T. } ) // Dimensão Familia Comercial

	DbSelectArea("ACV")
	ACV->( dbSetOrder(5) ) // Filial + ACV_CODPRO + ACV_CATEGO

	DbSelectArea("SG1")
	SG1->( dbSetOrder(1) ) // Filial + G1_COD + G1_COMP + G1_TRT

	DbSelectArea("SB1")	
	SB1->( dbSetOrder(1) ) // Filial + B1_COD
   
	BIXLogMsgRej("BIXCstPdrItem", GetMsg(ID_MSGINIEXTR) + " SB1." + CRLF)
	
	SB1->( MsSeek(xFilial("SB1")) ) 
	While SB1->(! Eof() ) .And. SB1->B1_FILIAL == xFilial("SB1")

		cMsg := GetMsg(ID_MSGANPRO) + SB1->B1_COD + " Recno: " + AllTrim(Str(SB1->(Recno()))) // Mensagem para LOG inicial de registro rejeitado

  		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------
		BIXVldIntegridade(cAlias, @aVldACV, "ACV", xFilial("ACV") + SB1->B1_COD )
		BIXVldIntegridade(cAlias, @aVldHKU)   // Valida os demais Lookups da fato   
		
		BIXCriaLog({aVldACV, aVldHKU}, cMsg) // Cria/gera as informações no arquivo de Log
		    
		For nMoeda := 1 To Len(aMoedas)
			cMoeda := aMoedas[nMoeda]
			
			(cAlias)->( dbAppend() )

			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldHKU) // Grava Lookup da fato
			
			(cAlias)->B1_COD     := SB1->B1_COD     // Dimensão Item
			(cAlias)->HKU_MOEDA  := cMoeda          // Dimensão Moeda
			(cAlias)->HKU_DATA   := LastDay(date()) // Dimensão Periodo (Data do Custo do Item)
			(cAlias)->HKU_CNCUST := NUM_EMPTY       // Dimensão Cenário de Custo
			
			// Dimensão Tipo Item
			If SG1->( MsSeek( xFilial("SG1") + SB1->B1_COD) )
				If SB1->B1_TIPO == "MP"
					(cAlias)->HKU_TIPITM := "3" // Matéria Prima
				Else
					(cAlias)->HKU_TIPITM := "2" // Fabricado
				EndIf
			Else
				(cAlias)->HKU_TIPITM := "1" // Comprado
			EndIf

			// Indicadores  
			(cAlias)->HKU_VCSPDR := RetCostStd(1, 1, SB1->B1_COD, (cAlias)->HKU_DATA,  , cMoeda) // Custo Padrão
			(cAlias)->HKU_VCSPDM := RetCostStd(1, 2, SB1->B1_COD, (cAlias)->HKU_DATA,  , cMoeda) // Custo Padrão de Material
			(cAlias)->HKU_VCSPMO := RetCostStd(1, 3, SB1->B1_COD, (cAlias)->HKU_DATA, 1, cMoeda) // Custo Padrão de Mão de Obra (1 - Com roteiro de operação)
			(cAlias)->HKU_VCSPGF := NUM_EMPTY                                                    // Custo Padrão de GGF   
			
		Next nMoeda
		
		SB1->( dbSkip() )        
		
	EndDo
 	
 	BIXLogMsgRej("BIXCstPdrItem",  GetMsg(ID_MSGFINET))

Return