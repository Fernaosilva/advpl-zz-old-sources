#include "rwmake.ch"    

/*/           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXA450	³ Autor ³ Kelly Christine Lopes ³ Data ³ 15/12/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Rotina para Atualizacao/Controle do Estoque e dos Contado- ³±±
±±³          ³ res Minilab, executada na Precificacao de Envelopes.       ³±±
±±³          ³ Ao Precificar, Re-Precificar ou Cancelar um Envelope, sao  ³±±
±±³          ³ efetuados os devidos tratamentos no SB2 (Saldos Estoque).  ³±±
±±³          ³ Ao Precificar, Re-Precificar ou Cancelar um Envelope, e    ³±±
±±³          ³ este conter Copias ou Revelacoes, sao efetuados os devidos ³±±
±±³          ³ tratamentos no PB8 (Contadores Minilab).                   ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ Kelly Christine Lopes - 27/09/01                           ³±±
±±³27/09/01  ³ Inclusao da variavel nQtdEst, para atualizar corretamente a³±±
±±³          ³ qtde de estoque quando um mesmo kit conter duas ou mais    ³±±
±±³          ³ copias (dois servicos do mesmo tipo em um mesmo envelope). ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KODAK		 								              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXA450(Ant,cEnvelope,cCodCli,cLojCli,cTipo)

Local 	cStaAnt  :=	Ant  
Local	cEnvelo  :=	cEnvelope
Local	cCliente :=	cCodCli
Local	cLoja 	 :=	cLojCli
Local 	cStaDep  :=	cTipo
Local 	aArea    :=	GetArea()
Local 	nQtdC	 :=	0
Local 	nQtdR    :=	0
Local	aProduts :=	{}
Local	nQtdEst	 := 0	//	Qtde a ser baixada do estoque
Local	I

Private nQuant 	 := 0       
Private cNumMaq	 := ""
Private dData  	 := Date()

// Localizando Envelope
DbSelectArea("PA1")
DbSetOrder(1) // FILIAL + ENVELO + CODCLI + LOJA
dbSeek(xFilial("PA1")+cEnvelo+cCliente+cLoja)

cNumMaq := PA1->PA1_MAQUIN
dData   := dDataBase

DbSelectArea("PA2")
DbSetOrder(1) 			// FILIAL+ENVELO+CLIENT+LOJA+ITEM
DbSeek(xFilial("PA2")+cEnvelo+cCliente+cLoja)
	    	
While !Eof() .and. xFilial("PA2") == PA2->PA2_FILIAL .AND.; 
	PA2->PA2_ENVELO == cEnvelo .and. PA2->PA2_CLIENT == cCliente .AND.;
	PA2->PA2_LOJA == cLoja   // Guarda a quantidade do produto no envelope
	
	DbSelectArea("PB5")
	dbSetOrder(1) 		// FILIAL+CODKIT+CODPRO

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o Parametro MV_FATKITS == "N", indica que a estrutura do Kit nao e' explodida no envelope,³
	//³ou seja, somente sera gravado no PA2 (Itens do Envelope) o codigo do Kit e nao os seus compo-³
	//³nentes. E, sendo assim, e' necessario verificar se um desses  componentes  possui  estrutura,³
	//³para efetuar as devidas baixas no Estoque. - Kelly Christine.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If DbSeek(xFilial("PB5")+PA2->PA2_PRODUT) 	// Se localizer, e' Kit.

    	While !Eof() .and. PB5->PB5_CODKIT == PA2->PA2_PRODUT  .and.;
	  	      xFilial("PB5") == PB5->PB5_FILIAL   // Guarda a quantidade do produto no envelope

			If	(cStaAnt == "R" .and. cStaDep == "P") .or. (cStaAnt == " " .and. cStaDep == "P") .or.;
				(cStaAnt == "P" .and. cStaDep == "C") 
		 		// Precificando ou Captando pela Precificacao ou Cancelando a Precificacao
                
				If	PB5->PB5_FIXVAR == "F" // Fixo
				   dbSelectArea("SB1")
				   dbSetOrder(1)	// FILIAL+COD
	    			If	dbseek(xFilial("SB1")+PB5->PB5_CODPRO)
 		    			If	SB1->B1_PROD == "C" // Copia
		    				nQtdC := nQtdC 	+ PB5->PB5_QUANT
		    			ElseIf	SB1->B1_PROD == "R" // Revelacao
	   	 					nQtdR := nQtdR + PB5->PB5_QUANT
	    				Endif
	    				nQtdEst := nQtdEst 	+ PB5->PB5_QUANT
	   				Endif
			 	ElseIf PB5->PB5_FIXVAR == "V" // Variavel
					dbSelectArea("SB1")
					dbSetOrder(1)	// FILIAL+COD
					If	dbseek(xFilial("SB1")+PB5->PB5_CODPRO)
						If	SB1->B1_PROD == "C" // Copia
							If cStaDep <> "C" // Se nao for cancelado
								nQtdC 	:= nQtdC 	+ (PB5->PB5_QUANT * PA2->PA2_QUANT)
								nQtdEst := nQtdEst 	+ (PB5->PB5_QUANT * PA2->PA2_QUANT)
							Else
								nQtdC 	:= nQtdC 	+ (PB5->PB5_QUANT * PA2->PA2_QTDANT)
								nQtdEst := nQtdEst 	+ (PB5->PB5_QUANT * PA2->PA2_QTDANT)
							Endif                           
	   	 				ElseIf	SB1->B1_PROD == "R" // Revelacao
							If cStaDep <> "C" // Se nao for cancelado
		    					nQtdR 	:= nQtdR 	+ (PB5->PB5_QUANT * PA2->PA2_QUANT)
		    					nQtdEst := nQtdEst 	+ (PB5->PB5_QUANT * PA2->PA2_QUANT)
			   				Else
		    					nQtdR 	:= nQtdR 	+ (PB5->PB5_QUANT * PA2->PA2_QTDANT)
		    					nQtdEst := nQtdEst 	+ (PB5->PB5_QUANT * PA2->PA2_QTDANT)
			    			Endif
		    			Endif
		   			Endif
	  			Endif				
			ElseIf  cStaAnt == "P" .and. cStaDep == "P" .and. PA2->PA2_QUANT <> PA2->PA2_QTDANT 
				// Alterando a Precificacao

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso da Reprecificacao, a quantidade dos Produtos com Especie = "R" - Reve- ³	
				//³lacao, nao sao recalculados. Isto porque a revelacao ocorre uma unica vez, 	 ³
				//³independente da quantidade a ser copiada. - Kelly Christine.                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			   If PB5->PB5_FIXVAR == "F" // Fixo
				   dbSelectArea("SB1")
 				   dbSetOrder(1)	// FILIAL + COD
 				   If dbseek(xFilial("SB1")+PB5->PB5_CODPRO) 
 				   	If	SB1->B1_PROD == "C" // Copia
 			   	 		If	PA2->PA2_QUANT > PA2->PA2_QTDANT // A Qtde de servico foi maior que o previsto
 			    			nQtdC 	:= nQtdC 	+ ((PA2->PA2_QUANT - PA2->PA2_QTDANT)+PB5->PB5_QUANT)
 			    			nQtdEst := nQtdEst 	+ ((PA2->PA2_QUANT - PA2->PA2_QTDANT)+PB5->PB5_QUANT)
	 			   		ElseIf PA2->PA2_QUANT < PA2->PA2_QTDANT // A Qtde de servico foi menor que o previsto
 				   			nQtdC 	:= nQtdC 	- ((PA2->PA2_QTDANT - PA2->PA2_QUANT)+PB5->PB5_QUANT)
 				   			nQtdEst := nQtdEst 	- ((PA2->PA2_QTDANT - PA2->PA2_QUANT)+PB5->PB5_QUANT)
 				   		Endif
 				   	Endif
 				   Endif
	 			ElseIf PB5->PB5_FIXVAR == "V" // Variavel
					dbSelectArea("SB1")                 
					dbSetOrder(1)	// FILIAL + COD
 				   If	dbseek(xFilial("SB1")+PB5->PB5_CODPRO)
 				   	If	SB1->B1_PROD == "C" // Copia
 				  			If	PA2->PA2_QUANT > PA2->PA2_QTDANT // A Qtde de servico foi maior que o previsto
 				  				nQtdC 	:= nQtdC 	+ ((PA2->PA2_QUANT - PA2->PA2_QTDANT) * PB5->PB5_QUANT)
 				  				nQtdEst := nQtdEst	+ ((PA2->PA2_QUANT - PA2->PA2_QTDANT) * PB5->PB5_QUANT)
 				  			ElseIf PA2->PA2_QUANT < PA2->PA2_QTDANT // A Qtde de servico foi menor que o previsto
 				  				nQtdC 	:= nQtdC 	- ((PA2->PA2_QTDANT - PA2->PA2_QUANT) * PB5->PB5_QUANT)
 				  				nQtdEst := nQtdEst	- ((PA2->PA2_QUANT - PA2->PA2_QTDANT) * PB5->PB5_QUANT)
	 			   		Endif 	
 				   	Endif
 				   Endif
		   		Endif
 			Endif
			AADD(aProduts,{SB1->B1_COD,nQtdEst})
			nQtdEst := 0
			
	 		dbSelectArea("PB5")
 			dbSkip()   
		End
	Else	// Nao e' Kit		
		If	(cStaAnt == "R" .and. cStaDep == "P") .or. (cStaAnt == " " .and. cStaDep == "P") .or.;
			(cStaAnt == "P" .and. cStaDep == "C") 
	 		// Precificando ou Captando pela Precificacao ou Cancelando a Precificacao
    	
		   dbSelectArea("SB1")
		   dbSetOrder(1)	// FILIAL + COD
		   If	dbseek(xFilial("SB1")+PA2->PA2_PRODUT)
		   	If	SB1->B1_PROD == "C" // Copia
					If cStaDep <> "C" // Se nao for cancelado
						nQtdC 	:= nQtdC 	+ PA2->PA2_QUANT
						nQtdEst := nQtdEst	+ PA2->PA2_QUANT
					Else
						nQtdC 	:= nQtdC 	+ PA2->PA2_QTDANT   
						nQtdEst := nQtdEst	+ PA2->PA2_QTDANT   
					Endif							
			  	ElseIf	SB1->B1_PROD == "R" // Revelacao
					If cStaDep <> "C" // Se nao for cancelado
	 		   			nQtdR 	:= nQtdR 	+ PA2->PA2_QUANT
	 		   			nQtdEst := nQtdEst	+ PA2->PA2_QUANT
 		 			Else
						nQtdR 	:= nQtdR 	+ PA2->PA2_QTDANT
						nQtdEst := nQtdEst	+ PA2->PA2_QTDANT
					Endif	 				 		
			   	Endif
			Endif				
		ElseIf  cStaAnt == "P" .and. cStaDep == "P" .and. PA2->PA2_QUANT <> PA2->PA2_QTDANT 
			   // Alterando a Precificacao
    		dbSelectArea("SB1")
    		dbSetOrder(1)	// FILIAL + COD
		   	If	dbseek(xFilial("SB1")+PA2->PA2_PRODUT)
   		    	If	SB1->B1_PROD == "C" // Copia
    				If	PA2->PA2_QUANT > PA2->PA2_QTDANT // A Qtde de servico foi maior que o previsto
    					nQtdC 	:= nQtdC 	+ (PA2->PA2_QUANT - PA2->PA2_QTDANT)
   						nQtdEst := nQtdEst	+ (PA2->PA2_QUANT - PA2->PA2_QTDANT)
    				ElseIf PA2->PA2_QUANT < PA2->PA2_QTDANT // A Qtde de servico foi menor que o previsto
    					nQtdC 	:= nQtdC 	- (PA2->PA2_QTDANT - PA2->PA2_QUANT)
    					nQtdEst := nQtdEst	- (PA2->PA2_QTDANT - PA2->PA2_QUANT)
	   				Endif
   				ElseIf	SB1->B1_PROD == "R" // Revelacao
					If	PA2->PA2_QUANT > PA2->PA2_QTDANT // A Qtde de servico foi maior que o previsto
    					nQtdR 	:= nQtdR 	+ (PA2->PA2_QUANT - PA2->PA2_QTDANT)
   						nQtdEst := nQtdEst	+ (PA2->PA2_QUANT - PA2->PA2_QTDANT)
    				ElseIf PA2->PA2_QUANT < PA2->PA2_QTDANT // A Qtde de servico foi menor que o previsto
	   					nQtdR 	:= nQtdR 	- (PA2->PA2_QTDANT - PA2->PA2_QUANT)
	   					nQtdEst := nQtdEst	- (PA2->PA2_QTDANT - PA2->PA2_QUANT)
   					Endif 				    		
    			Endif
			Endif
		Endif
		AADD(aProduts,{SB1->B1_COD,nQtdEst})
		nQtdEst := 0		
	Endif
	dbSelectArea("PA2")
	dbSkip()		
End

DbSelectArea("PB8")
DbSetOrder(1)
If DbSeek(xFilial("PB8")+DTOS(dData)+cNumMaq)
   RecLock("PB8",.F.)
	If	nQtdR	<>	0  // Quando for Reprecificacao de Kit, a qtde de revelacao nao e' alterada.
		If cStaDep <> "C" // Se nao for cancelado
			PB8->PB8_REVELA := PB8->PB8_REVELA + nQtdR
		Else
			PB8->PB8_REVELA := PB8->PB8_REVELA + (nQtdR * (-1))	
		Endif
	Endif
	If cStaDep <> "C" // Se nao for cancelado
	   PB8->PB8_IMPRES := PB8->PB8_IMPRES + nQtdC 
	Else
	   PB8->PB8_IMPRES := PB8->PB8_IMPRES + (nQtdC * (-1))	
	Endif
	dbCommit()
    MsUnlock() 
EndIf 

For I:=1	To	Len(aProduts)
	If cStaDep <> "C" // Se nao for cancelado
    	If	aProduts[I,2]	<>	0
	    	BEstru(aProduts[I,1],aProduts[I,2]*(-1))	//	Efetua baixa no Estoque
		Endif
	Else
    	If	aProduts[I,2]	<>	0
	    	BEstru(aProduts[I,1],aProduts[I,2])			// Efetua Estorno no Estoque
    	Endif
	Endif
Next

RestArea(aArea)

Return(.T.)

/*/           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXA450	³ Autor ³ Kelly Christine Lopes ³ Data ³ 09/01/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Rotina para Atualizacao/Controle do Estoque e dos Contado- ³±±
±±³          ³ res Minilab, executada no Cadastro de Perdas.              ³±±
±±³          ³ Ao Incluir ou Excluir uma Perda, sao efetuados os devidos  ³±±
±±³          ³ tratamentos no SB2 (Saldos Estoque).						  ³±±
±±³          ³ Ao Incluir ou Excluir uma Perda, e este conter Copias ou   ³±±
±±³          ³ Revelacoes, sao efetuados os devidos tratamentos no PB8    ³±±
±±³          ³ (Contadores Minilab).  							          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KODAK		 											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXA455(cCod, nQuant, cMaq, cTipo, dData, lPerda)

Local	cCodProd	:=	cCod
Local	nQtdPerda	:=	nQuant                             
Local	cMaqMin		:=	cMaq
Local	cTipoOper	:=	cTipo		//	I = Inclusao Perda / E = Exclusao Perda
Local	dDtPerda	:=	dData
Local 	nQtdC	   	:=	0
Local 	nQtdR    	:=	0
Local 	aArea    	:=	GetArea()
Local	aProduts	:=	{}
Local	nQtdEst	 	:= 0	//	Qtde a ser baixada do estoque
Local	I

DbSelectArea("PB5")
dbSetOrder(1) 		// FILIAL+CODKIT+CODPRO

If DbSeek(xFilial("PB5")+cCodProd) 	// Se localizer, e' Kit.

  	While !Eof() .and. 	xFilial("PB5") == PB5->PB5_FILIAL  .and. PB5->PB5_CODKIT == cCodProd

		If	PB5->PB5_FIXVAR == "F" // Fixo
		   	dbSelectArea("SB1")
		   	dbSetOrder(1)	// FILIAL+COD
   			If	dbseek(xFilial("SB1")+PB5->PB5_CODPRO)
	  			If	SB1->B1_PROD == "C" // Copia
	  				nQtdC := nQtdC + PB5->PB5_QUANT
	  			ElseIf	SB1->B1_PROD == "R" // Revelacao
    				nQtdR := nQtdR + PB5->PB5_QUANT
   				Endif
   				nQtdEst := nQtdEst + PB5->PB5_QUANT
   			Endif
	 	ElseIf PB5->PB5_FIXVAR == "V" // Variavel
			dbSelectArea("SB1")
			dbSetOrder(1)	// FILIAL+COD
			If	dbseek(xFilial("SB1")+PB5->PB5_CODPRO)
				If	SB1->B1_PROD == "C" // Copia
					nQtdC 	:= nQtdC 	+ (PB5->PB5_QUANT * nQtdPerda)
    			ElseIf	SB1->B1_PROD == "R" // Revelacao
  					nQtdR 	:= nQtdR 	+ (PB5->PB5_QUANT * nQtdPerda)
	  			Endif
				nQtdEst := nQtdEst + (PB5->PB5_QUANT * nQtdPerda)
	  		Endif
  		Endif				                   
		AADD(aProduts,{SB1->B1_COD,nQtdEst})  		
		nQtdEst := 0
	 	dbSelectArea("PB5")
 		dbSkip()   			
	End
Else	// Nao e' Kit		
	dbSelectArea("SB1")
	dbSetOrder(1)	// FILIAL + COD
	If	dbseek(xFilial("SB1")+cCodProd)
	  	If	SB1->B1_PROD == "C" 	// Copia
			nQtdC := nQtdC + nQtdPerda
	  	ElseIf	SB1->B1_PROD == "R" // Revelacao
	  		nQtdR := nQtdR + nQtdPerda
 		Endif	 				 		
	  	If	SB1->B1_PROD == "C" 			// Copia	 		
			AADD(aProduts,{SB1->B1_COD,nQtdC})
	  	ElseIf	SB1->B1_PROD == "R" 	// Revelacao
			AADD(aProduts,{SB1->B1_COD,nQtdR})
		Endif			
	Endif
Endif

DbSelectArea("PB8")
DbSetOrder(1)
If DbSeek(xFilial("PB8")+DTOS(dDtPerda)+cMaqMin)
   RecLock("PB8",.F.)
	If	nQtdR	<>	0  // Quando for Alteracao de Perda, a qtde de revelacao nao e' alterada.
		If cTipoOper <> "E"		// Se nao for Exclusao
			PB8->PB8_REVELA := PB8->PB8_REVELA + nQtdR		// Acrescenta a Perda ao Contador
		Else
			PB8->PB8_REVELA := PB8->PB8_REVELA + (nQtdR * (-1))	//	Diminui a Perda no Contador	
		Endif
	Endif
	If cTipoOper <> "E"			// Se nao for Exclusao
	   PB8->PB8_IMPRES := PB8->PB8_IMPRES + nQtdC 		// Acrescenta a Perda ao Contador
	Else
	   PB8->PB8_IMPRES := PB8->PB8_IMPRES + (nQtdC * (-1))		// Diminui a Perda no Contador
	Endif
	dbCommit()
    MsUnlock() 
EndIf 

For I:=1	To	Len(aProduts)
	If cTipoOper <> "E"		// Se nao for Exclusao
    	If	aProduts[I,2]	<>	0
	    	BEstru(aProduts[I,1],aProduts[I,2]*(-1),lPerda)	//	Efetua baixa no Estoque
		Endif
	Else
    	If	aProduts[I,2]	<>	0
	    	BEstru(aProduts[I,1],aProduts[I,2],lPerda)			// Efetua Estorno no Estoque
    	Endif
	Endif
Next

RestArea(aArea)

Return(.T.)

