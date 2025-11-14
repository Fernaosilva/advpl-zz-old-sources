#include "BIXDefs.ch"
#include "bixfatos.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCstItem
Extrator para a tabela fato Custo por Item do Projeto Extrator TOTVS B.I.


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
function BIXCstItem(aParam)
		
	// processa a tabela de Custo por Item
	BIXCstItem():BIXCstItem(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCstItem
Classe do extrator para a tabela fato Custo por Item do Projeto Extrator TOTVS B.I.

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
Class BIXCstItem from BIXProcess
	
	method BIXCstItem() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCstItem
Construtor do extrator para a tabela fato Custo por Item do Projeto Extrator TOTVS B.I.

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
method BIXCstItem(aParam) class BIXCstItem
	Local aParms := {}
	Local aFKs := {}
	
	aAdd( aFKs, {"HKV_ITEM"		, "SB1"} )
	aAdd( aFKs, {"HKV_FAMCOM"	, "ACU"} )
	aAdd( aFKs, {"HKV_GRPEST"	, "SBM"} )
	aAdd( aFKs, {"HKV_LINHAP"	, LK_EMPTY} )
	aAdd( aFKs, {"HKV_REFER"	, LK_EMPTY} )

	//Permitir somente periodos mensais
	aParms := ::BIXVldMonth(aParam, STR0005 + "(HKV)") // "Custo por Item "
	
	::BIXProcess(aParms, aFKs, "HKV")
	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCstItem
	Local aVldHKV   := {}
	Local aVldACV   := {}
	Local prevAlias := GetArea()
	Local aMoedas	:= BIXGetMoeFato(::cTabStage)
	Local cMoeda	:= ""	
	Local cMsg      := ""
	Local nMoeda	:= 1	

	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHKV, { "SX5" , 1 , {"'02'", "SB1->B1_TIPO"} , ID_MSGFAMMA , {"HKV_FAMMAT"} , .T. } ) // Dimensão Família Material
	aAdd(aVldHKV, { "SBM" , 1 , {"SB1->B1_GRUPO"}        , ID_MSGGRUES , {"BM_GRUPO"}   , .T. } ) // Dimensão Grupo de Estoque
	
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}      , ID_MSGFAMCO , {"ACU_COD"}    , .T. } ) // Dimensão Familia Comercial

	DbSelectArea("ACV")
	ACV->( dbSetOrder(5) ) // Filial + ACV_CODPRO + ACV_CATEGO

	DbSelectArea("SG1")
	SG1->( dbSetOrder(1) ) // Filial + G1_COD + G1_COMP + G1_TRT

	DbSelectArea("SB1")	
	SB1->( dbSetOrder(1) ) // Filial + B1_COD

	BIXLogMsgRej("BIXCstItem", GetMsg(ID_MSGINIEXTR) + " SB1." + CRLF)

	SB1->( dbSeek(xFilial("SB1")) )
	While SB1->( !Eof() ) .And. SB1->B1_FILIAL == xFilial("SB1")
		
		// Considera apenas produtos que não são Mão de Obra	
		If IsProdMod(SB1->B1_COD)
			SB1->( dbSkip() )
			Loop
		EndIf
	
   		cMsg := GetMsg(ID_MSGANPRO) + SB1->B1_COD  + " Recno: " + AllTrim(Str(SB1->(Recno()))) // Mensagem para LOG inicial de registro rejeitado
   		
  		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------
   		BIXVldIntegridade(cAlias, @aVldACV, "ACV", xFilial("ACV") + SB1->B1_COD  )
		BIXVldIntegridade(cAlias, @aVldHKV)   // Valida os demais Lookups da fato    
		
		BIXCriaLog({aVldACV, aVldHKV}, cMsg) // Cria/gera as informações no arquivo de Log		      		
   		
		For nMoeda := 1 To Len(aMoedas)
			cMoeda := aMoedas[nMoeda]

			(cAlias)->( dbAppend() )
                       	
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldHKV) // Grava Lookup da fato			

			(cAlias)->B1_COD     := SB1->B1_COD     // Dimensão Item
			(cAlias)->HKV_MOEDA  := cMoeda          // Dimensão Moeda
			(cAlias)->HKV_DATA   := LastDay(date()) // Dimensão Periodo (Data do Custo do Item (Mensal))
			(cAlias)->HKV_CNCUST := NUM_EMPTY       // Dimensão Cenário de Custo 
			
			// Dimensão Tipo Item
			If SG1->( MsSeek( xFilial("SG1") + SB1->B1_COD) )
				If SB1->B1_TIPO == "MP"
					(cAlias)->HKV_TIPITM := "3" // Matéria Prima
				Else
					(cAlias)->HKV_TIPITM := "2" // Fabricado
				EndIf
			Else
				(cAlias)->HKV_TIPITM := "1" // Comprado
			EndIf

			// Indicadores            
			(cAlias)->HKV_VCSREA := RetCostStd(2, 1, SB1->B1_COD, (cAlias)->HKV_DATA,  , cMoeda) // Custo Real
			(cAlias)->HKV_VCSRMT := RetCostStd(2, 2, SB1->B1_COD, (cAlias)->HKV_DATA,  , cMoeda) // Custo Real de Material
			(cAlias)->HKV_VCSRMO := RetCostStd(2, 3, SB1->B1_COD, (cAlias)->HKV_DATA, 1, cMoeda) // Custo Real de Mão de Obra (1 - Com roteiro de operação)

			(cAlias)->HKV_VCSRGF := NUM_EMPTY // Custo Real de GGF
			
		Next nMoeda		
		
		SB1->( dbSkip() )        
		
	EndDo
	
	BIXLogMsgRej("BIXCstItem", GetMsg(ID_MSGFINET))
	RestArea(prevAlias)

Return