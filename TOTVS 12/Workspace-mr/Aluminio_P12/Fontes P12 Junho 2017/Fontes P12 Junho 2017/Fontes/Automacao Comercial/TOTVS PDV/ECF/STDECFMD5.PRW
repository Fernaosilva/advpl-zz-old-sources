#INCLUDE "PROTHEUS.CH"
#INCLUDE "AUTODEF.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STPOS.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} STDECFMD5
Function   Gera MD5
@param   	cAlias - Alias
@param   	nItemLine	- numerodo item
@param   	nItemAnt - Item anterior
@author  Varejo
@version 	P11.8
@since   	13/06/2012
@return  	cPafMd5 - Texto MD5
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function  STDECFMD5(cAlias, nItemLine, nItemAnt, cTipo)

Local cPafMd5		:= ""		//Conteudo MD5 para retorno da function    
Local oModel		:= NIL		//Model
Local oModelDet	:= NIL		//Detalhes do Model      
Local aArea			:= GetArea()
Local aAreaSF3		:= {}

Default cAlias 		:= ""
Default nItemLine 	:= 0
Default nItemAnt 	:= 0
Default cTipo		:= "1"	

ParamType 0 Var 	cAlias 		As Character	Default 	""
ParamType 1 Var 	nItemLine 		As Numeric		Default 	0
ParamType 2 Var 	nItemAnt 		As Numeric		Default 	0

If SubStr( cAlias, 1, 3 ) == "SL1"          

	oModel := STDGPBModel()//retorna o model Da Cesta      


   cPafMd5 := AllTrim(oModel:GetValue(STDGModelID("SL1"),"L1_DOC"))
   cPafMd5 += AllTrim(oModel:GetValue(STDGModelID("SL1"),"L1_NUMCFIS"))
   cPafMd5 += AllTrim(oModel:GetValue(STDGModelID("SL1"),"L1_NUMORC"))
   cPafMd5 += AllTrim(oModel:GetValue(STDGModelID("SL1"),"L1_EMISSAO")) 
   cPafMd5 += AllTrim(oModel:GetValue(STDGModelID("SL1"),"L1_VLRTOT"))
   cPafMd5 += AllTrim(oModel:GetValue(STDGModelID("SL1"),"L1_CONTDOC"))
   cPafMd5 += AllTrim(oModel:GetValue(STDGModelID("SL1"),"L1_SERPDV"))
   cPafMd5 += AllTrim(oModel:GetValue(STDGModelID("SL1"),"L1_STORC"))
		
        
ElseIf 	SubStr( cAlias, 1, 3 ) == "SL2"

    If nItemAnt > 0 .AND. nItemLine > 0
    	oModel := STDGPBModel()//retorna o model Da Cesta  
    	oModelDet :=  oModel:GetModel( STDGModelID("SL2"))
    	oModelDet:GoLine(nItemLine)
		cPafMd5 := oModelDet:GetValue("L2_SERPDV")
		cPafMd5 += AllTrim(oModelDet:GetValue("L2_DOC"))
		cPafMd5 += AllTrim(oModelDet:GetValue("L2_CONTDOC"))
		cPafMd5 += AllTrim(oModelDet:GetValue("L2_PRODUTO"))    
		cPafMd5 += AllTrim(oModelDet:GetValue("L2_QUANT"))
		cPafMd5 += AllTrim(oModelDet:GetValue("L2_VRUNIT"))
		cPafMd5 += AllTrim(oModelDet:GetValue("L2_VLRITEM"))
		cPafMd5 += AllTrim(oModelDet:GetValue("L2_SITTRIB"))
    	cPafMd5 += AllTrim(oModelDet:GetValue("L2_VENDIDO"))

		If nItemAnt <> nItemLine	  
			oModelDet:GoLine(nItemAnt)
		EndIf
		
    EndIf
    
ElseIf 	SubStr( cAlias, 1, 3 ) == "SL4"

    If nItemAnt > 0 .AND. nItemLine > 0
    	oModel := STDGPBModel()//retorna o model Da Cesta  
    	oModelDet :=  oModel:GetModel( STDGModelID("SL4"))
    	oModelDet:GoLine(nItemLine)
		cPafMd5 := AllTrim(oModelDet:GetValue("L4_SERPDV"))
		cPafMd5 += AllTrim(oModelDet:GetValue("L4_DOC"))    	//COO
		cPafMd5 += AllTrim(oModelDet:GetValue("L4_CONTDOC"))  //CCF
		cPafMd5 += AllTrim(oModelDet:GetValue("L4_CONTONF"))  //GNF

		If nItemAnt <> nItemLine	  
			oModelDet:GoLine(nItemAnt)
		EndIf
    EndIf
    
ElseIf 	SubStr( cAlias, 1, 3 ) == "SFI"

		If cTipo == "2" // Para o campo FI_MD5TRIB
			
			//Usado para validar exclusão/inclusão do Registro R03 da SFI - TESTE BLOCO VII
			cPafMd5 += AllTrim((cAlias)->FI_SERPDV)					//numero de serie
			cPafMd5 += AllTrim((cAlias)->FI_NUMREDZ)					//CRZ
			cPafMd5 += AllTrim(cValToChar((cAlias)->FI_DESC))
			cPafMd5 += AllTrim(cValToChar((cAlias)->FI_SUBTRIB))
			cPafMd5 += AllTrim(cValToChar((cAlias)->FI_ISENTO))
			cPafMd5 += AllTrim(cValToChar((cAlias)->FI_NTRIB))
			
			
			//Aliquotas de ICMS
			DbSelectArea("SX3") 
			aAreaSF3		:= GetArea()
			SX3->(DbSetOrder(2))
			SX3->(DbSeek("FI_BAS" , .T.))
			Do While !SX3->(Eof()) .AND. SubStr(SX3->X3_CAMPO,1,6) == "FI_BAS"
				cAux	:=	SX3->X3_CAMPO
				cPafMd5+=	AllTrim(cValToChar((cAlias)->&(cAux)))				
				SX3->(dbSkip())
			Enddo
			
			//Alíquotas de ISS			
			SX3->(DbSeek("FI_BIS" , .T.))
			Do While !SX3->(Eof()) .AND. SubStr(SX3->X3_CAMPO,1,6) == "FI_BIS"
				cAux	:=	SX3->X3_CAMPO
				cPafMd5+=	AllTrim(cValToChar((cAlias)->&(cAux)))
				SX3->(dbSkip())
			Enddo 
			
			RestArea(aAreaSF3)
			
		Else	
			//Para o campo FI_PAFMD5
			//R02
			cPafMd5 += AllTrim((cAlias)->FI_SERPDV)	//numero de serie
			cPafMd5 += AllTrim((cAlias)->FI_NUMREDZ)	//CRZ
			cPafMd5 += AllTrim((cAlias)->FI_COO)		//COO
			cPafMd5 += AllTrim((cAlias)->FI_CRO)		//CRO			 
			cPafMd5 += AllTrim(STxEDtoC((cAlias)->FI_DTMOVTO))	//data do movimento			
			cPafMd5 += AllTrim(STxEDtoC((cAlias)->FI_DTREDZ))	//data emissão
			cPafMd5 += AllTrim(cValToChar((cAlias)->FI_HRREDZ))	//hora emissão
			cPafMd5 += AllTrim(cValToChar((cAlias)->(FI_VALCON+FI_DESC+FI_CANCEL+FI_ISS)))	//venda bruta
		EndIf

ElseIf 	SubStr( cAlias, 1, 3 ) == "SB1"
		
	//Envia em branco para ser atualizado no PDV
	cPafMd5	:= "" 
		
ElseIf 	SubStr( cAlias, 1, 3 ) == "SFI"
		
	cPafMd5 := AllTrim((cAlias)->FI_SERPDV)
	cPafMd5 += AllTrim((cAlias)->FI_NUMREDZ)
	cPafMd5 += AllTrim((cAlias)->FI_COO)
	cPafMd5 += AllTrim((cAlias)->FI_CRO)
	cPafMd5 += AllTrim(cValToChar((cAlias)->FI_DTMOVTO))
	cPafMd5	+= AllTrim(cValToChar((cAlias)->FI_DTREDZ))
	cPafMd5 += AllTrim(cValToChar((cAlias)->FI_HRREDZ))
	cPafMd5 += AllTrim(cValToChar((cAlias)->FI_VALCON))
	cPafMd5	+= AllTrim(cValToChar((cAlias)->FI_DESC))


ElseIf 	SubStr( cAlias, 1, 3 ) == "MDZ"			

	cPafMd5 := AllTrim((cAlias)->MDZ_COO)
	cPafMd5 += AllTrim((cAlias)->MDZ_GNF)
	cPafMd5 += AllTrim((cAlias)->MDZ_GRG)
	cPafMd5 += AllTrim((cAlias)->MDZ_CDC)
	cPafMd5 += AllTrim(cValToChar((cAlias)->MDZ_VALOR))
	cPafMd5 += AllTrim((cAlias)->MDZ_SERPDV)
	cPafMd5 += AllTrim(cValToChar((cAlias)->MDZ_HORA))
	cPafMd5 += AllTrim(cValToChar((cAlias)->MDZ_DATA))
	cPafMd5 += AllTrim((cAlias)->MDZ_CCF)
    
			
EndIf 

If !Empty(AllTrim(cPafMd5))
	cPafMd5 := MD5(cPafMd5,2)
EndIf	

RestArea(aArea)          
	
Return cPafMd5    



//-------------------------------------------------------------------
/*/{Protheus.doc} STxEDtoC
Converte o Campo Data
@param   	xValor - Valor
@author  Varejo
@version 	P11.8
@since   	03/07/2013
@return  	cValor - Valor
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STxEDtoC( xValor )
Local cValor := ""

 If ValType(xValor) == "D"
 	cValor :=	Dtos(xValor)
ElseIf ValType(xValor) == "C"
 	If Empty(AllTrim(xValor))
 		cValor := ""
 	Else
 		cValor := Dtos(stod(xValor))
 	EndIf
EndIf

Return cValor
