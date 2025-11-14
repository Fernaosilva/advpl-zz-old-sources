#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCxReal
Extrator para a tabela fato Fluxo de Caixa - Realizado do Projeto Extrator TOTVS B.I.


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
function BIXCxReal(aParam)
	
	// processa a tabela de Fluxo de Caixa
	BIXCxReal():BIXCxReal(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCxReal
Classe do extrator para a tabela fato Fluxo de Caixa - Realizado do Projeto Extrator TOTVS B.I.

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
Class BIXCxReal from BIXProcess
	
	method BIXCxReal() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCxReal
Construtor do extrator para a tabela fato Fluxo de Caixa - Realizado do Projeto Extrator TOTVS B.I.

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
method BIXCxReal(aParam) class BIXCxReal
	Local aFKs := {}
   
	aAdd( aFKs, {"HL8_BANCO"	, "SA6"} )
	aAdd( aFKs, {"HL8_CLIENT"	, "SA1"} )
	aAdd( aFKs, {"HL8_FORNEC"	, "SA2"} )
	aAdd( aFKs, {"HL8_MODALI"	, LK_EMPTY} )

	::BIXProcess(aParam, aFKs, "HL8")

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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCxReal
	local prevAlias 	:= GetArea()
	Local nInd        	:= 1 
	Local aMoedas		:= BIXGetMoeFato(::cTabStage)
	Local cMoeda		:= ""
      
	BIXSALD8LH(cAlias, cDataDe, ::cTabStage)
	
	chkfile("SE5")

	dbSelectArea("SE5")

	//filial + dtos(data) + ...
	SE5->( dbSetOrder(1) )    
	SA1->(DbSetOrder(1) )    
	SA6->(DbSetOrder(1) ) 
	SA2->(DbSetOrder(1) )

	//posiciona no primeiro registro com data maior ou igual à data inicial
	SE5->( MsSeek(xFilial("SE5") + cDataDe, .T. ) )
    
	BIXLogMsgRej("BIXCRReal", GetMsg(ID_MSGINIEXTR) + " SE5." + CRLF)
	while SE5->(! eof() ) .AND. SE5->E5_FILIAL == xFilial("SE5") .AND. ;
			SE5->E5_DATA >= stod(cDataDe) .AND. SE5->E5_DATA <= stod(cDataAte)
         
		BIXLogMsgRej("BIXCRReal", GetMsg(ID_MSGANMOB) + SE5->E5_DOCUMEN)
		
		//Verifica se baixa foi cancelada
		If TemBxCanc(SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ))
			SE5->(dbSkip())
			loop
		endif

		if ( (("_" + SE5->E5_TIPODOC + "_") $ "_VL_BA_CP_V2_LJ_RF_PE_" .Or. Empty(SE5->E5_TIPODOC))) .AND.;
			SE5->E5_MOTBX != "CMP"  .AND. SE5->E5_SITUACA != "C"

			for nInd := 1 to Len(aMoedas)
				cMoeda := aMoedas[nInd]

				(cAlias)->( dbAppend() )
	
				//CHAVES ESTRANGEIRAS
				//dimensão origem
				if SE5->E5_RECPAG=="R" .AND. !empty(SE5->E5_NUMERO)
					(cAlias)->HL8_ORIGEM	:= "01"
				elseif SE5->E5_RECPAG=="P" .AND. ( !empty(SE5->E5_NUMERO) .OR. !empty(SE5->E5_LA) )
					(cAlias)->HL8_ORIGEM	:= "02"
				elseif ("_" + SE5->E5_TIPODOC + "_") $ "_AP_RF_"
					(cAlias)->HL8_ORIGEM	:= "06"
				elseif ("_" + SE5->E5_TIPODOC + "_") $ "_EP_PE_"
					(cAlias)->HL8_ORIGEM	:= "07"
				else
					(cAlias)->HL8_ORIGEM	:= ""
				endif
	
				//dimensão espécie de documento
				(cAlias)->HL8_ESPDOC	:= SE5->E5_TIPO
	                
				// Dimensão Cliente e Fornecedor
				if SE5->E5_RECPAG=="R"
					If SA1->(MsSeek(xFilial("SA1")+SE5->E5_CLIFOR+SE5->E5_LOJA))
				   		(cAlias)->A1_COD		:= SE5->E5_CLIFOR
				  		(cAlias)->A1_LOJA		:= SE5->E5_LOJA
	                 Else
	                 	(cAlias)->A1_COD		:= ""
				  		(cAlias)->A1_LOJA		:= ""
				  	BIXLogMsgRej("BIXCRReal", GetMsg ( ID_MSGCLIEN) +	SE5->E5_CLIFOR+ GetMsg (ID_MSGELOJA) +SE5->E5_LOJA+ GetMsg (ID_MSGNCADO))
				 	EndIf
				 	
					(cAlias)->A2_COD		:= ""
					(cAlias)->A2_LOJA		:= ""
				Else   
					If SA2->(MsSeek(xFilial("SA2")+SE5->E5_CLIFOR+SE5->E5_LOJA))	
						(cAlias)->A2_COD		:= SE5->E5_CLIFOR
						(cAlias)->A2_LOJA		:= SE5->E5_LOJA   
					Else
						(cAlias)->A2_COD		:= ""
						(cAlias)->A2_LOJA		:= ""
					BIXLogMsgRej("BIXCRReal", GetMsg (ID_MSGFORNE) +	SE5->E5_CLIFOR+ GetMsg(ID_MSGELOJA) +SE5->E5_LOJA+ GetMsg (ID_MSGNCADO))
					EndIf
						(cAlias)->A1_COD		:= ""
				  		(cAlias)->A1_LOJA		:= ""
				Endif
		
				//dimensão moeda
				(cAlias)->HL8_MOEDA	:= cMoeda//SE5->E5_MOEDA
	
				//dimensão tipo de movimento
				if SE5->E5_RECPAG == "P"
					(cAlias)->HL8_TIPMOV	:= "3"
				else
					(cAlias)->HL8_TIPMOV	:= "2"
				endif
	
				//dimensão portador
				If SA6->(MsSeek(xFilial("SA6")+SE5->E5_BANCO))
					(cAlias)->A6_COD		:= SE5->E5_BANCO
					(cAlias)->A6_AGENCIA	:= SA6->A6_AGENCIA
					(cAlias)->A6_NUMCON		:= SA6->A6_NUMCON
				Else
					(cAlias)->A6_COD		:= LK_EMPTY
					(cAlias)->A6_AGENCIA	:= " "
					(cAlias)->A6_NUMCON		:= " "					
					BIXLogMsgRej("BIXCRReal", GetMsg(ID_MSGPORTD) + SE5->E5_BANCO  + GetMsg( ID_MSGNCADO)) 
				EndIf

				(cAlias)->HL8_SERDOC	:= SE5->E5_PREFIXO
				(cAlias)->HL8_NUMDOC	:= SE5->E5_NUMERO
				(cAlias)->HL8_PARCEL	:= SE5->E5_PARCELA
	
				//dimensão período
				(cAlias)->HL8_DATA	:= SE5->E5_DATA
	
				//INDICADORES    
				if SE5->E5_RECPAG == "P"			
					(cAlias)->HL8_VREENT	:= 0.0
					(cAlias)->HL8_VRESAI	:= BIXConvMoeda(SE5->E5_VALOR,SE5->E5_MOEDA,cMoeda,SE5->E5_DATA)
				else
					(cAlias)->HL8_VREENT	:= BIXConvMoeda(SE5->E5_VALOR,SE5->E5_MOEDA,cMoeda,SE5->E5_DATA)
					(cAlias)->HL8_VRESAI	:= 0.0
				endif	
	        next nInd
		endif

		SE5->( dbSkip() ) 
		BIXLogMsgRej("BIXCRReal", GetMsg (ID_MSGFIAMB)) 
	enddo
	BIXLogMsgRej("BIXCRReal", GetMsg( ID_MSGFINET) + " SE5.")
	RestArea(prevAlias)
return

function BIXSALD8LH(cAlias, cDataDe, cTabStage)
	local prevAlias 	:= GetArea()
	Local nInd        	:= 1 
	Local aMoedas		:= BIXGetMoeFato(cTabStage)
	Local cMoeda		:= ""
	Local cFilter		:= ""   
	Local dDataAnt		:= STOD(cDataDe) - 1    
	Local cTeste		:= DToS(dDataAnt)

	dbSelectArea("SE8")
	SE8->( dbSetOrder(1) ) 
     
	cFilter := 	"E8_DTSALAT= SToD('" 
	cFilter += cTeste 
	cFilter += "') .AND. E8_FILIAL = '"
	cFilter += xFilial("SE8")
	cFilter += "'"

	SE8->( DBSetFilter ( &("{|| " + cFilter + "}"), cFilter) )
	SE8->( dbGoTop() )

	while SE8->(! eof() )
		for nInd := 1 to Len(aMoedas)
			cMoeda := aMoedas[nInd]
			(cAlias)->( dbAppend() )		

			//dimensão origem
			(cAlias)->HL8_ORIGEM	:= "10" //Fixo Saldo Inicial
			//dimensão espécie de documento
			(cAlias)->HL8_ESPDOC	:= LK_EMPTY
	                
			// Dimensão Cliente
	       	(cAlias)->A1_COD		:= ""
			(cAlias)->A1_LOJA		:= ""
			// Dimensão Fornecedor		
			(cAlias)->A2_COD		:= ""
			(cAlias)->A2_LOJA		:= ""
	
			//dimensão moeda
			(cAlias)->HL8_MOEDA	:= cMoeda
	
			//dimensão tipo de movimento
			(cAlias)->HL8_TIPMOV	:= "1"
	
			//dimensão portador
			SA6->(DbSetOrder(1) ) 		
			If SA6->(MsSeek(xFilial("SA6")+SE8->E8_BANCO))
				(cAlias)->A6_COD		:= SE8->E8_BANCO              
			Else
				(cAlias)->A6_COD		:= LK_EMPTY
				BIXLogMsgRej("BIXCRReal", GetMsg(ID_MSGPORTD) + SE8->E8_BANCO  + GetMsg( ID_MSGNCADO)) 
			EndIf
		
			(cAlias)->A6_AGENCIA	:= " "
			(cAlias)->A6_NUMCON		:= " "
	
			(cAlias)->HL8_SERDOC	:= ""
			(cAlias)->HL8_NUMDOC	:= ""
			(cAlias)->HL8_PARCEL	:= ""
	
			//dimensão período
			(cAlias)->HL8_DATA	:= SE8->E8_DTSALAT
	    	
			//INDICADORES    
			(cAlias)->HL8_VREENT	:= BIXConvMoeda(SE8->E8_SALATUA,SE8->E8_MOEDA,cMoeda,SE8->E8_DTSALAT)
			(cAlias)->HL8_VRESAI	:= 0.0
		next nInd

		SE8->( dbSkip() ) 
	enddo
	RestArea(prevAlias)	
return
