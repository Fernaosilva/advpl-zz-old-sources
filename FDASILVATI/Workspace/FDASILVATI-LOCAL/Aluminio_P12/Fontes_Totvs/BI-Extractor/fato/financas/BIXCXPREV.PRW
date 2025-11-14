#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCxPrev
Extrator para a tabela fato Fluxo de Caixa - Previsto do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   17/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------             
function BIXCxPrev(aParam)
	
	// processa a tabela de Fluxo de Caixa
	BIXCxPrev():BIXCxPrev(aParam)
	
return                                                         

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCxPrev
Classe do extrator para a tabela fato Fluxo de Caixa - Previsto do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXCxPrev from BIXProcess
	
	method BIXCxPrev() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCxPrev
Construtor do extrator para a tabela fato Fluxo de Caixa - Previsto do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXCxPrev(aParam) class BIXCxPrev
	Local aFKs := {}
   
	aAdd( aFKs, {"HLH_BANCO"	, "SA6"} )
	aAdd( aFKs, {"HLH_CLIENT"	, "SA1"} )
	aAdd( aFKs, {"HLH_FORNEC"	, "SA2"} )

	::BIXProcess(aParam, aFKs, "HLH")

return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   17/11/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCxPrev
	local aArea 	:= getArea()
	local cAliasTRB := criaTrab(,.F.)
	local nInd        	:= 1 
	local aMoedas		:= BIXGetMoeFato(::cTabStage)
	local cMoeda		:= ""


	//função da área de finanças	
	//if FinGerInd(stod(cDataDe), stod(cDataAte), cAliasTRB)

	if FuncWrapper("FinGerInd", "Manufatura - Finânceiro", {stod(cDataDe), stod(cDataAte), cAliasTRB} )

		dbSelectArea(cAliasTRB)

		(cAliasTRB)->( dbGoTop() )
       
		BIXLogMsgRej("BIXCxPrev", GetMsg( ID_MSGAFEFG))
		
		while (cAliasTRB)->(!eof())     
	   		BIXLogMsgRej("BIXCxPrev", GetMsg( ID_MSGAFEFG))
			For nInd := 1 to Len(aMoedas)
				cMoeda := aMoedas[nInd]

				(cAlias)->( dbAppend() )
	
				//CHAVES ESTRANGEIRAS
				//dimensão origem 
				(cAlias)->HLH_ORIGEM	:= (cAliasTRB)->HLH_ORIGEM
		
				//dimensão espécie de documento
				(cAlias)->HLH_ESPDOC	:= iif (!empty( (cAliasTRB)->HLH_ESPDOC ), (cAliasTRB)->HLH_ESPDOC, (cAliasTRB)->HLH_ESPREC )
		
				//dimensão fornecedor
				SA2->(DbSetOrder(1))
				If SA2->(MsSeek(xFilial("SA2")+(cAliasTRB)->HLH_FORNEC+ (cAliasTRB)->HLH_LJFORN))
					(cAlias)->A2_COD		:= (cAliasTRB)->HLH_FORNEC
					(cAlias)->A2_LOJA		:= (cAliasTRB)->HLH_LJFORN
				Else
					(cAlias)->A2_COD		:= ""
					(cAlias)->A2_LOJA		:= ""
					BIXLogMsgRej("BIXCxPrev",GetMsg (ID_MSGFORNE) + (cAliasTRB)->HLH_FORNEC +    GetMsg (ID_MSGELOJA) + (cAliasTRB)->HLH_LJFORN + GetMsg( ID_MSGNCADO))
		   EndIF                                  
		   
				//dimensão cliente  
				SA1->(DbSetOrder (1))
				If SA1->(MsSeek(xFilial("SA1")+(cAliasTRB)->HLH_CLIENT + (cAliasTRB)->HLH_LJCLI))
			  		(cAlias)->A1_COD		:= (cAliasTRB)->HLH_CLIENT
			  		(cAlias)->A1_LOJA		:= (cAliasTRB)->HLH_LJCLI  
			 	Else
			 		(cAlias)->A1_COD		:= ""
			  		(cAlias)->A1_LOJA		:= ""
	   	     		BIXLogMsgRej("BIXCxPrev", GetMsg ( ID_MSGCLIEN) + (cAliasTRB)->HLH_CLIENT+  GetMsg (ID_MSGELOJA) +(cAliasTRB)->HLH_LJCLI  +GetMsg( ID_MSGNCADO))      
			     EndIf                
		     
				//dimensão moeda
				(cAlias)->HLH_MOEDA		:= cMoeda//cBIStr((cAliasTRB)->HLH_MOEDA)
		
				//dimensão modalidade
				SX5->(DbSetOrder(1))
				If SX5->(MsSeek(xFilial("SX5")+"07"+ (cAliasTRB)->HLH_MODALI))
					(cAlias)->HLH_MODALI	:= (cAliasTRB)->HLH_MODALI
				Else
				 	(cAlias)->HLH_MODALI	:= LK_EMPTY
				 	BIXLogMsgRej("BIXCxPrev", GetMsg(ID_MSGMODLD) + (cAliasTRB)->HLH_MODALI + GetMsg (ID_MSGNCADA))
		    	EndIf
		           
				//dimensão tipo de movimento
				(cAlias)->HLH_TIPMOV	:= (cAliasTRB)->HLH_TIPMOV
		
				//dimensão portador
				SA6->(DbSetOrder(1))
				If SA6->(MsSeek(xFilial("SA6")+(cAliasTRB)->HLH_BANCO))
					(cAlias)->A6_COD		:= (cAliasTRB)->HLH_BANCO
					(cAlias)->A6_AGENCIA	:= SA6->A6_AGENCIA
					(cAlias)->A6_NUMCON	    := SA6->A6_NUMCON
				Else          
					(cAlias)->A6_COD		:= LK_EMPTY
					(cAlias)->A6_AGENCIA	:= " "
					(cAlias)->A6_NUMCON	    := " "					
				    BIXLogMsgRej("BIXCxPrev", GetMsg (ID_MSGPORTD) + (cAliasTRB)->HLH_BANCO  + GetMsg ( ID_MSGNCADO)) 
				EndIf   

				(cAlias)->HLH_SERDOC	:= (cAliasTRB)->HLH_SERDOC
				(cAlias)->HLH_NUMDOC	:= (cAliasTRB)->HLH_NUMDOC
				(cAlias)->HLH_PARCEL	:= (cAliasTRB)->HLH_PARCEL
		
				//dimensão período
				(cAlias)->HLH_DATA	:= (cAliasTRB)->HLH_DATA
		
				//INDICADORES    
				(cAlias)->HLH_VPRENT	:= BIXConvMoeda((cAliasTRB)->HLH_VPRENT,(cAliasTRB)->HLH_MOEDA,cMoeda,(cAliasTRB)->HLH_DATA)
				(cAlias)->HLH_VPRSAI	:= BIXConvMoeda((cAliasTRB)->HLH_VPRSAI,(cAliasTRB)->HLH_MOEDA,cMoeda,(cAliasTRB)->HLH_DATA)
			next nInd        
	
			(cAliasTRB)->( dbSkip() )  
			BIXLogMsgRej("BIXCxPrev", GetMsg( ID_MSGFIAFE))
		enddo
		BIXLogMsgRej("BIXCxPrev", GetMsg( ID_MSGFIAFE))
		
		(cAliasTRB)->( dbCloseArea() )

	endif
	
	restArea(aArea)

return