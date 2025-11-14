#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNatFinanceira
Extrator para a dimensão Natureza Financeira
	
@author  Marcia Junko
@version P12 
@since   14/08/2015
/*/
//-------------------------------------------------------------------
Function BIXNatFinanceira( aParam )
	BIXNatFinanceira():BIXNatFinanceira( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNatFinanceira
Representação do extrator.

@author  Marcia Junko
@version P12 
@since   14/08/2015
/*/
//-------------------------------------------------------------------
Class BIXNatFinanceira from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXNatFinanceira() CONSTRUCTOR
	Method BIXAdvPL() 
EndClass
     
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Marcia Junko
@version P12 
@since   14/08/2015
/*/
//-------------------------------------------------------------------  
Method New() class BIXNatFinanceira
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNatFinanceira
Visualiza as informações pelo código e nome do atendente. Atendente 
representa a pessoa/recurso disponível para a prestação de serviços contratados.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Marcia Junko
@version P12 
@since   14/08/2015
/*/
//-------------------------------------------------------------------
method BIXNatFinanceira(aParam) class BIXNatFinanceira
	local aPk := {}
	
	aAdd( aPk, {"HYE_NATFIN", "SED"} )
	
	Self:BIXProcess( aParam, aPk, "HYE" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias	 Alias temporário. 
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 
@param aStruct	 Estrutura da tabela origem.    

@author  Marcia Junko
@version P12 
@since   14/08/2015
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXNatFinanceira
	Local aNatPai := {}
	Local cNatPai := ""
	Local cSup := ""
	Local nRecno := 0
	Local nCount := 0
	
	SED->( dbSetOrder(1) )
	SED->( dbSeek(xFilial("SED")) )
	While SED->(! EoF() ) .And. SED->ED_FILIAL == xFilial("SED")
		(cAlias)->( dbAppend() )

		(cAlias)->ED_CODIGO   	:= SED->ED_CODIGO
		
		(cAlias)->HYE_CODIGO	:= SED->ED_CODIGO
		(cAlias)->HYE_DESC		:= SED->ED_DESCRIC
		
		cNatPai := Alltrim(SED->ED_PAI) // Armazena a natureza superior
		nRecno := SED->( Recno() ) // Guarda o ponteiro do registro na SED

		SED->( dbGoTop() )
		If SED->( dbSeek(xFilial("SED") + cNatPai) ) .And. SED->ED_TIPO == "1" // Posiciona o registro e verifica se a natureza é sintética
			(cAlias)->HYE_CODPAI := cSup
			(cAlias)->HYE_NATPAI := BIXDoPkOrigem({{"ED_CODIGO", cSup}}, "SED")
		Else
			(cAlias)->HYE_NATPAI :=	BIXDoPkOrigem({{"ED_CODIGO", LK_EMPTY}}, "SED")
			(cAlias)->HYE_CODPAI := LK_EMPTY

			If !Empty(cNatPai)
				If aScan(aNatPai,{|x| Alltrim(x) == Alltrim(cNatPai)}) == 0
					Aadd(aNatPai, Alltrim(cNatPai))
				EndIf
			EndIf
		EndIf
		
		SED->( dbGoTo(nRecno) )
		SED->( dbSkip() )
	EndDo	

	For nCount := 1 To Len(aNatPai)
		If nCount != 1
			cSup += + ","
		EndIf
       	cSup += aNatPai[nCount]  // Acrescenta "," nos códigos.
  	Next nCount
						
	If !Empty(cSup)
		BIXSetLog( EVENT_RUNNING, "HYE",,,,, CHR(9) + GetMsg(ID_MSGNATFIN) + AllTrim(cSup) + GetMsg(ID_MSGSUPNF) ) //Natureza Financeira [ ###] identificada(s) como superior na hierarquia natureza financeira não são sintéticas."
	EndIf			

 	//-------------------------------------------------------------------
	// Mata as variáveis do tipo array para diminuir o consumo de memória 
	//-------------------------------------------------------------------  		  
	aSize(aNatPai, 0)
	aNatPai := Nil
return
