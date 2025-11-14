#Include "Rwmake.ch"
#include "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYBXCAN   ºAutor  ³ Ricardo Beraldo    º Data ³  24/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rdmake para utilizado quando existem varios pontos de entraº±±
±±º          ³ da com a mesma funcao                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Pto Entrada - FINA110 da rotina FINA110                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Pto Entrada - F200FIM da rotina FINA200                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Pto Entrada - SACI008 da rotina FINA070                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function CYBXCAN(_cOrigem)

Local _aArea		:=	GetArea()
Local _cMsFil		:=	SE1->E1_MSFIL
Local _cPrefixo		:=	SE1->E1_PREFIXO
Local _cNum	  		:=	SE1->E1_NUM
Local _cParcela		:=	SE1->E1_PARCELA
Local _cProposta	:=	""
Local _cResiduo		:=	SE1->E1_CYCCRES
Local _cRotQ		:= 	SE1->E1_CYROTQ
Local _lRet			:= .T.

Public _nCYCMP   	:= SE1->E1_CYCMP
Public _nCYCMJ   	:= SE1->E1_CYCMJ
Public _nCYCMFP  	:= SE1->E1_CYCMFP
Public _nCYCMFJ  	:= SE1->E1_CYCMFJ

// Definicao do Valor da Price e do Principal que serao apropriados no E5
Public _nCYPRICE := (	Iif(Type("nValRec")		=="N",nValRec,	0) 	+; 
						Iif(Type("nDescont")	=="N",nDescont,0)	+;
						Iif(Type("nDecresc")	=="N",nDecresc,0)	-; 
						Iif(Type("nAcresc")		=="N",nAcresc,	0)	-; 
						Iif(Type("nMulta")		=="N",nMulta,	0) 	-; 
						Iif(Type("nJuros")		=="N",nJuros,	0))	*	(SE1->E1_CYPRICE / SE1->E1_VALOR) 
Public _nCYPRINC := (	Iif(Type("nValRec")		=="N",nValRec,	0) 	+; 
						Iif(Type("nDescont")	=="N",nDescont,0)	+;
						Iif(Type("nDecresc")	=="N",nDecresc,0)	-; 
						Iif(Type("nAcresc")		=="N",nAcresc,	0)	-; 
						Iif(Type("nMulta")		=="N",nMulta,	0) 	-; 
						Iif(Type("nJuros")		=="N",nJuros,	0))	-	_nCYPRICE

// Origem = C-Cancelamento
// Origem = B-Baixa
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se e Oriundo de Contrato e se Gera ou Nao Residuo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("LEB")
	LEB->(DbSetOrder(2))
	If LEB->(DbSeek(_cMsFil+_cNum)) 

		_cProposta := LEB->LEB_PROPOSA
		
    	LF7->(DbSetOrder(2))
	    If LF7->(DbSeek(_cMsFil+_cPrefixo+_cProposta+_cParcela))	        


			If _cOrigem = "B"			// Baixa
			    
				If _cRotQ = "S" .OR. _cRotQ = "Q"
					RecLock("SE1",.F.)
					SE1->E1_CYROTQ	:=	"Q"
					SE1->(MsunLock())
				EndIf
				
				If _cResiduo = "N"		// Sem Residuo
					RecLock("SE1",.F.)
					SE1->E1_CYCCMP 	+= SE1->E1_CYCMP
					SE1->E1_CYCMP 	:=	0

					SE1->E1_CYCCMJ 	+= SE1->E1_CYCMJ
					SE1->E1_CYCMJ 	:=	0

					SE1->E1_CYCCMFP	+= SE1->E1_CYCMFP
					SE1->E1_CYCMFP 	:=	0

					SE1->E1_CYCCMFJ	+= SE1->E1_CYCMFJ
					SE1->E1_CYCMFJ 	:=	0					
					SE1->(MsUnLock())    				
    			Else                	// Com Residuo
       				// Verifica se a Baixa foi feita pela rotina de Quitacao
       				
       				If _cRotQ = "S" .OR. _cRotQ = "Q"			// Por Quitacao 
						RecLock("SE1",.F.)
						SE1->E1_CYCCMP 	+= SE1->E1_CYCMP
						SE1->E1_CYCMP 	:=	0

						SE1->E1_CYCCMJ 	+= SE1->E1_CYCMJ
						SE1->E1_CYCMJ 	:=	0

						SE1->E1_CYCCMFP	+= SE1->E1_CYCMFP
						SE1->E1_CYCMFP 	:=	0						

						SE1->E1_CYCCMFJ	+= SE1->E1_CYCMFJ
						SE1->E1_CYCMFJ 	:=	0						
						SE1->(MsUnLock())    				
       				Else					// Por Baixa Manual
       					if (SE1->E1_CYCMP+SE1->E1_CYCMJ) > 0

	    					if LF7->LF7_ORIGEM = "R"		// PARCELA DE RESIDUO
	    						LF8->(DbSetOrder(2))
								If LF8->(DbSeek(xFilial("LF8")+_cProposta+SE1->E1_CYTIPO))
		
	       							RecLock("LF8",.F.)
									LF8->LF8_RESTOT += (SE1->E1_CYCMP+SE1->E1_CYCMJ)
									LF8->LF8_RESTTP += SE1->E1_CYCMP
									LF8->LF8_RESTTJ += SE1->E1_CYCMJ
						   			LF8->(MsUnLock())
		            
				   	   				T_MovResiduo((SE1->E1_CYCMP+SE1->E1_CYCMJ),SE1->E1_CYCMP,SE1->E1_CYCMJ,LF8->LF8_RESTOT,LF8->LF8_RESTTP,LF8->LF8_RESTTJ,0,0,0,	_cNum, _cParcela, dDataBase, LF8->LF8_TIPO, "RESID", 0,LF8->LF8_SEQ)
										
				  					RecLock("SE1",.F.)
				 					SE1->E1_CYCMP 	:= 0
									SE1->E1_CYCCMP 	:= 0

				 					SE1->E1_CYCMJ 	:= 0
									SE1->E1_CYCCMJ 	:= 0									

									SE1->E1_CYCCMFP	+= SE1->E1_CYCMFP
									SE1->E1_CYCMFP 	:= 0

									SE1->E1_CYCCMFJ	+= SE1->E1_CYCMFJ
									SE1->E1_CYCMFJ 	:= 0
									SE1->(MsUnLock())					
								Else
								   	Aviso("Atencao", "Nao foi possivel atualizar Saldo do Residuo (LF8_RESTOT) do Contrato " + alltrim(_cNum) + ", Chame o CPD!", {"Ok"} )
								   	_lRet := .F.
								EndIf	                                
							Else						// PARCELA NORMAL
								RecLock("SE1",.F.)
								SE1->E1_CYCCMP	+= SE1->E1_CYCMP
								SE1->E1_CYCMP 	:=	0

								SE1->E1_CYCCMJ 	+= SE1->E1_CYCMJ
								SE1->E1_CYCMJ 	:=	0								

								SE1->E1_CYCCMFP	+= SE1->E1_CYCMFP
								SE1->E1_CYCMFP 	:=	0						

								SE1->E1_CYCCMFJ	+= SE1->E1_CYCMFJ
								SE1->E1_CYCMFJ 	:=	0						
								SE1->(MsUnLock())
							EndIf
						Else
			  				RecLock("SE1",.F.)
							SE1->E1_CYCCMFP += SE1->E1_CYCMFP
							SE1->E1_CYCMFP :=	0

							SE1->E1_CYCCMFJ += SE1->E1_CYCMFJ
							SE1->E1_CYCMFJ :=	0
							SE1->(MsUnLock())												
						EndIf
						
					EndIf
					
				EndIf
			
			ElseIf _cOrigem = "C"		// Cancelamento
				
				if SE5->E5_TIPODOC == "VL"
				   	  	 	
					If _cRotQ = "S" .OR. _cRotQ = "Q"
						RecLock("SE1",.F.)
						SE1->E1_CYROTQ	:=	" "
						SE1->(MsunLock())
					EndIf
				                                        
					_nCYCMP		:= SE5->E5_CYCMP
					_nCYCMJ		:= SE5->E5_CYCMJ
					_nCYCMFP 	:= SE5->E5_CYCMFP					
					_nCYCMFJ 	:= SE5->E5_CYCMFJ
										
					If _cResiduo = "N"    	// Sem Residuo
						RecLock("SE1",.F.)
						SE1->E1_CYCMP 		+=	_nCYCMP  
						SE1->E1_CYCCMP		-=	_nCYCMP  
						
						SE1->E1_CYCMJ 		+=	_nCYCMJ
						SE1->E1_CYCCMJ		-=	_nCYCMJ  						
						
						SE1->E1_CYCMFP		+=	_nCYCMFP
						SE1->E1_CYCCMFP		-=	_nCYCMFP
											
						SE1->E1_CYCMFJ		+=	_nCYCMFJ
						SE1->E1_CYCCMFJ		-=	_nCYCMFJ
						
						SE1->E1_SDACRES		:= 	(SE1->E1_CYCMP+SE1->E1_CYCMJ + SE1->E1_CYCMFP+SE1->E1_CYCMFJ)	
						SE1->(MsUnLock())    				
    				Else					// Com Residuo
                
               	     	// Qaundo a baixa foi efetuada por quitacao deve voltar o valor da CM que esta no 
               	     	// E1_ACRESC para o E1_CYCMP saldo da CM.

						If _cRotQ = "S" .OR. _cRotQ = "Q"
							RecLock("SE1",.F.)
							SE1->E1_CYCMP 		+=	_nCYCMP  
							SE1->E1_CYCCMP		-=	_nCYCMP

							SE1->E1_CYCMJ 		+=	_nCYCMJ  
							SE1->E1_CYCCMJ		-=	_nCYCMJ							   

							SE1->E1_CYCMFP 		+= 	_nCYCMFP
							SE1->E1_CYCCMFP 	-=	_nCYCMFP

							SE1->E1_CYCMFJ 		+= 	_nCYCMFJ
							SE1->E1_CYCCMFJ 	-=	_nCYCMFJ


//  						SE1->E1_ACRESC		:= 	SE1->E1_CYCMFP+SE1->E1_CYCMFJ 
//  						SE1->E1_SDACRESC	:= 	SE1->E1_CYCMFP+SE1->E1_CYCMFJ 

  							SE1->E1_ACRESC		:= 	SE1->E1_CYCMP+SE1->E1_CYCMJ + SE1->E1_CYCMFP+SE1->E1_CYCMFJ // Alterado - Beraldo 07/04/04
  							SE1->E1_SDACRESC	:= 	SE1->E1_CYCMP+SE1->E1_CYCMJ + SE1->E1_CYCMFP+SE1->E1_CYCMFJ // Alterado - Beraldo 07/04/04
							SE1->(MsUnLock())    	
						Else
  							RecLock("SE1",.F.)
							SE1->E1_CYCMFP 		+= 	_nCYCMFP
							SE1->E1_CYCCMFP 	-=	_nCYCMFP

							SE1->E1_CYCMFJ 		+= 	_nCYCMFJ 
							SE1->E1_CYCCMFJ 	-=	_nCYCMFJ

//							SE1->E1_SDACRES		:= 	SE1->E1_CYCMFP+SE1->E1_CYCMFJ
							SE1->E1_SDACRES		:= 	SE1->E1_CYCMP+SE1->E1_CYCMJ + SE1->E1_CYCMFP+SE1->E1_CYCMFJ // Alterado - Beraldo 07/04/04
  							SE1->(MsUnLock())   
						EndIf
    			
    				EndIf			
				    
				    // Atualiza o status da parcela do Z7
                    If SE1->E1_VALOR = SE1->E1_SALDO
	        			LF7->(DbSetOrder(2))      
   						If LF7->(DbSeek(xFilial("LF7")+_cPrefixo+_cNum+_cParcela))    
					   	  	RecLock("LF7",.F.)
					   	 	LF7->LF7_STATUS 	:= "A"
							LF7->(MsunLock())                			    
                    	EndIf	
                    EndIf
				    
				EndIf
						
			EndIf

        EndIf
    EndIf

	RestArea(_aArea)
	
Return(_lRet)
