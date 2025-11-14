#INCLUDE "PROTHEUS.CH"
#INCLUDE "GTPXFUNC.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} TPVALIDHOR(dViagem,cLocOri,cLocDes,cHorLoc)
Valida se o Horário existe. 

@author Thiago Henrique dos Santos - Consultir
@since 14/04/2014
@version P12
@param 	dViagem Data da Viagem
@param	cLocOri Localidade de Origem da Viagem
@param cLocDes Localidade de Destino da Viagem
@param cHorLoc Horário na Localidade

@return lRet .T. se horário válido, .F. caso contrário
/*/                                                                                                              
//-------------------------------------------------------------------
Function TPVALIDHOR(dViagem,cLocOri,cLocDes,cHorLoc)
Local lRet := .T.


Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} MostraHor(dViagem,cLocOri,cLocDes,cHorLoc)

@author  - Consultir
@since /03/2014
@version P12
@param 	dViagem Data da Viagem
	cLocOri Localidade de Origem da Viagem
        cLocDes Localidade de Destino da Viagem
        cHorLoc Horário na Localidade

@return cHoraVia
/*/
// Mostra os Horários de um trecho
//-------------------------------------------------------------------
/*/{Protheus.doc} TPNomeLinh(cCodLinha)
Recebe o código da Linha e retorna o nome da Linha

@sample GANomeLinh(cCodLinha)

@return cLinha  Nome da Linha

@param  cCodLinha Codigo da linha
 
@author Hilton T. Brandão - Consultir
@since 14/03/2014
@version P12
/*/
//-------------------------------------------------------------------
Function  TPNomeLinh(cCodLinha)
                             
Local cLinha :=""
Local cLocalIni
Local cLocalFim
Local cIni
Local cFim
	
DbSelectArea("GI2") // Tabela de Linhas
GI2->(DbSetOrder(1)) //GI2_FILIAL+GI2_COD
GI2->(DbSeek(xFilial("GI2")+cCodLinha))
If !Found()
	Help( ,, 'Help',"GTP1FUNC", STR0001, 1, 0 )// #Cadastro de Linha não encontrado.
Else	
	// Recebe o código da Localidade de Início e Fim dos campos GI2_LOCINI e GI2_LOCFIM	
	cLocalIni:=POSICIONE("GI2",1,XFILIAL("GI2")+cCodLinha,"GI2_LOCINI")
	cLocalFim:=POSICIONE("GI2",1,XFILIAL("GI2")+cCodLinha,"GI2_LOCFIM")
		
	// Recebe o Nome da Localidade Início e Fim	
	cIni:=POSICIONE("GI1",1,XFILIAL("GI1")+cLocalIni,"GI1_DESCRI")
	cFim:=POSICIONE("GI1",1,XFILIAL("GI1")+cLocalFim,"GI1_DESCRI")
		
	// Concatena a Descrição da Localidade Inicial + Final
	cLinha := ALLTRIM(cIni) + "/" + ALLTRIM(cFim)
Endif
	
Return cLinha


//-----------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TPValidaGII()
Validação de dados

@sample	TPValidaGII(cMov,cCodMtrz,cAgencia,cSerie,cNumIni,cNumFim,dData,cHora,cNumMov,nOperacao)
      
@param 	cMov		Tipo do Movimento
		cCodMtrz	Código da Matriz
		cAgencia	Código da Agência
		cSerie		Série do Bilhete
		cNumIni		Numeração inicial do Bilhete
		cNumFim		Numeração inicial do Bilhete
		dData		Data de Movimentação
		cHora		Hora de Movimentação
		cNumMov		Número do Movimento
		nOperation	Operação realizada no sistema (1=Inclusão;2=Exclusão)
		cCodTer	Código do Terceiro

@return lOk			Lógico de validação da inclusão

@author Alessandro Smaha - Consultir
@since 16/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------------------------------
Function TPValidaGII(cMov,cCodMtrz,cAgencia,cSerie,cNumIni,cNumFim,dData,cHora,cNumMov,nOperacao, cCodTer)

Local lRet := .T.
Default cCodTer := ""

If Empty(cCodTer)

	If nOperacao == 1 // Inclusão

		DbSelectArea("GI8")
		GI8->(DbSetOrder(1)) // GI8_FILIAL+GI8_TPMOV+GI8_AGENCI+GI8_SERIE+GI8_NUMINI+GI8_NUMFIM  
		If GI8->(DbSeek(xFilial("GI8")+cMov+cAgencia+cSerie+cNumIni+cNumFim))
			Help( ,, 'Help',"GTPA102",STR0002, 1, 0 ) // #Numeração já utilizada para esta série.
			lRet := .F.	
		ElseIf cNumFim >= cNumIni .AND. Val(cNumIni) > 0 .AND. Val(cNumFim) > 0
		
			If cMov == "1" // Entrada
	
				aFaixas := TPBuscaFx( cCodMtrz, cSerie, cNumIni, cNumFim, "", 5 )
			
				If !Empty(aFaixas)
					Help( ,, 'Help',"GTPA102",STR0002, 1, 0 ) // #Numeração já utilizada para esta série.
					lRet := .F.	
				EndIf
			
			ElseIf cMov == "2" // Remessa
		
				If Empty(cAgencia)
					Help( ,, 'Help',"GTPA102",STR0003, 1, 0 ) // #Não é possível lançamento de Remessa sem informar a Agência.
					lRet := .F.
				Else
			
					aFaixas := TPBuscaFx( cCodMtrz, cSerie, cNumIni, cNumFim, "", 2 )
				
					If Empty(aFaixas)
						Help( ,, 'Help',"GTPA102",STR0004, 1, 0 ) // #Faixa informada não disponível na Matriz para esta série.
						lRet := .F.	
					Else
						If cNumIni <> aFaixas[1][3] 
							Help( ,, 'Help',"GTPA102",STR0005, 1, 0 ) // #Número inicial deve ser o primeiro disponível para esta série.
							lRet := .F.	
						ElseIf cNumFim > aFaixas[1][4]
							Help( ,, 'Help',"GTPA102",STR0006, 1, 0 ) // #Número final não pode ser maior que o número final disponível para esta série. 
							lRet := .F.	   
						EndIf
					EndIf
				
				EndIf
				
			ElseIf cMov == "3" // Devolução
		
				aFaixas := TPBuscaFx( cAgencia, cSerie, cNumIni, cNumFim, "", 2 )
			
				If Empty(aFaixas)
					Help( ,, 'Help',"GTPA102",STR0007, 1, 0 ) // #Não foi encontrada a remessa para esta devolução.
					lRet := .F.	
				EndIf			
			EndIf		
		Else
	
			Help( ,, 'Help',"GTPA102",STR0008, 1, 0 ) // #Faixa de Numeração inválida para Entrada.
			lRet:= .F.
		
		EndIf
	
	ElseIf nOperacao == 2 // Estorno

		If cMov == "1" // Estorno de Entrada
	
			aFaixas := TPBuscaFx( cCodMtrz, cSerie, cNumIni, cNumFim, "", 6 )
			
			If ! Empty(aFaixas)
				Help( ,, 'Help',"GTPA102",STR0009, 1, 0 ) // #Entrada não pode ser estornada. Existem remessas/devoluções para esta série.
				lRet := .F.
			EndIf
		
		ElseIf cMov == "2" // Estorno de Remessa
		
			aFaixas := TPBuscaFx( cAgencia, cSerie, cNumIni, cNumFim, "", 2 )
		
			If Empty(aFaixas)		
				Help( ,, 'Help',"GTPA102",STR0010, 1, 0 ) // #Remessa não pode ser estornada. Existem devoluções para esta série.
				lRet := .F.								
			EndIf
		
		ElseIf cMov == "3" // Estorno de Devolução
	
			aFaixas := TPBuscaFx( cCodMtrz, cSerie, cNumIni, cNumFim, "", 7 )
			
			If ! Empty(aFaixas)			
				Help( ,, 'Help',"GTPA102",STR0011, 1, 0 ) // #Devolução não pode ser estornada. Exite remessa para esta devolução.
				lRet := .F.
			Else
		
				aFaixas := TPBuscaFx( cAgencia, cSerie, cNumIni, cNumFim, "", 2 )
			
				If ! Empty(aFaixas)			
					Help( ,, 'Help',"GTPA102",STR0012, 1, 0 ) // #Devolução não pode ser estornada. Faixa não foi encontrada.
					lRet := .F.
				EndIf
			
			EndIf		
		Endif
	Endif
	
Else //transferencia para terceiros


	If nOperacao == 1 // Inclusão
	
		If cMov == "1" // Entrega
	
				aFaixas := TPBuscaFx( cAgencia, cSerie, cNumIni, cNumFim, "", 2 )				
			
				If Empty(aFaixas)
					Help( ,, 'Help',"GTPA102",STR0014, 1, 0 ) // #"Faixa de numeração não está disponível para ser entregue ao terceiro."
					lRet := .F.	
				EndIf
				
		ElseIf cMov == "2" //Devolução
		
			aFaixas := TPBuscaFx( cAgencia, cSerie, cNumIni, cNumFim, "", 2,cCodTer )				
			
				If Empty(aFaixas)
					Help( ,, 'Help',"GTPA102",STR0015, 1, 0 ) // #"Faixa de numeração não está disponível para ser devolvida à agência."
					lRet := .F.	
				EndIf
		
		
		Endif
		
	ElseIf nOperacao == 2 // Estorno
	
		If cMov == "1" //Entrega
		
			aFaixas := TPBuscaFx( cAgencia, cSerie, cNumIni, cNumFim, "", 2,cCodTer )				
			
				If Empty(aFaixas)
					Help( ,, 'Help',"GTPA102",STR0016, 1, 0 ) // #"Faixa de numeração não está disponível para ser devolvido pelo terceiro à agência."
					lRet := .F.	
				EndIf
				
		ElseIf cMov == "2" // Devolução
	
				aFaixas := TPBuscaFx( cAgencia, cSerie, cNumIni, cNumFim, "", 2 )				
			
				If Empty(aFaixas)
					Help( ,, 'Help',"GTPA102",STR0017, 1, 0 ) // #"Faixa de numeração não está mais disponível na agência."
					lRet := .F.	
				EndIf
		Endif
			
	Endif

Endif

Return lRet


//-----------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TPGravaGII()
Gravação de dados
      
@param 	cMov		Tipo do Movimento
		cCodMtrz	Código da Matriz
		cAgencia	Código da Agência
		cSerie		Série do Bilhete
		cNumIni		Numeração inicial do Bilhete
		cNumFim		Numeração inicial do Bilhete
		dData		Data de Movimentação
		cHora		Hora de Movimentação
		cNumMov		Número do Movimento
		nOperation	Operação realizada no sistema (1=Inclusão;2=Exclusão)
		cCodTer	Código do Terceiro

@return lOk			Lógico de validação da inclusão

@author Alessandro Smaha - Consultir
@since 16/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------------------------------
Function TPGravaGII(cMov,cCodMtrz,cAgencia,cSerie,cNumIni,cNumFim,dData,cHora,cNumMov,nOperation,cCodTer)


Local lOk := .T.
Default cCodTer := ""

cNumIni := StrZero(Val(cNumIni),6)
cNumFim := StrZero(Val(cNumFim),6)



If Empty(cCodTer)

	If nOperation == 1 

		If cMov == "1" // Entrada  

			fAtuGII( 1, cCodMtrz, cSerie, cNumIni, cNumFim, dData, cHora, cNumMov, 1 ) 

		ElseIf cMov == "2" // Remessa

			fAtuGII( 1, cCodMtrz, cSerie, cNumIni, cNumFim, dData, cHora, cNumMov, 2 )

			fAtuGII( 1, cAgencia, cSerie, cNumIni, cNumFim, dData, cHora, cNumMov, 1 ) 
	
		ElseIf cMov == "3"	// Devolução

			fAtuGII( 1, cCodMtrz, cSerie, cNumIni, cNumFim, dData, cHora, cNumMov, 1) 
	
			If GII->(DbSeek(xFilial("GII")+cAgencia+cSerie+cNumIni+cNumFim)) 
	
				fAtuGII( 2, cAgencia, cSerie, cNumIni )
		
			Else
	
				fAtuGII( 1, cAgencia, cSerie, cNumIni, cNumFim, dData, cHora, cNumMov, 2 ) // Req
	
			EndIf
	
		EndIf

	ElseIf nOperation == 2 // Estorno

		If cMov == "1" // Estorno de Entrada	 

			fAtuGII( 2, cCodMtrz, cSerie, cNumIni, cNumFim )				

		ElseIf cMov == "2" // Estorno de Remessa
	
			fAtuGII( 1, cAgencia, cSerie, cNumIni, cNumFim, dData, cHora, cNumMov, 2) // Req
			fAtuGII( 3, cCodMtrz, cSerie, cNumIni, cNumFim, dData, cHora, cNumMov, 1) // Dev
				
		ElseIf cMov == "3" // Estorno de Devolução
	
			fAtuGII( 1, cCodMtrz, cSerie, cNumIni, cNumFim, dData, cHora, cNumMov, 2) // Req
			fAtuGII( 3, cAgencia, cSerie, cNumIni, cNumFim, dData, cHora, cNumMov, 1) // Dev
				
		Endif
	Endif
	
Else

	If nOperation == 1 //inclusao

		If cMov == "1" // Entrega
		
			fAtuGII( 1, cAgencia, cSerie, cNumIni, cNumFim, dData, cHora, cNumMov, 1,cCodTer ) //req
			
		
		ElseIF cMov == "2" // Devolução
		
			fAtuGII( 1, cAgencia, cSerie, cNumIni, cNumFim, dData, cHora, cNumMov, 2,cCodTer) //dev
		
		Endif

	ElseIf nOperation == 2 //estorno

		If cMov == "1" // Entrega
		
			fAtuGII( 3, cAgencia, cSerie, cNumIni, cNumFim, dData, cHora, cNumMov, 1,cCodTer ) //req
			
		
		ElseIF cMov == "2" // Devolução
		
			fAtuGII( 3, cAgencia, cSerie, cNumIni, cNumFim, dData, cHora, cNumMov, 2,cCodTer) //dev
		
		Endif		
	Endif
	
Endif
	

Return lOk


//-----------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} fAtuGII()
Preparação para Gravação de dados
      
@param 	nOperacao	Operação realizada no sistema (1=Inclusão;2=Exclusão;3=Estorno)
		cAgencia	Código da Agência
		cSerie		Série do Bilhete
		cNumIni	Numeração inicial do Bilhete
		cNumFim	Numeração inicial do Bilhete
		dData		Data de Movimentação
		cHora		Hora de Movimentação
		cNumMov	Número do Movimento
		nDevReq 	1 = Devolução, 2 = Requisição, 3 = Estorno. Controle para verificar faixas e atualizar GII.
					
		cCodTer    Código do Terceiro

@author Alessandro Smaha - Consultir
@since 16/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------------------------------
Static Function fAtuGII(nOperacao,cAgencia,cSerie,cNumIni,cNumFim,dData,cHora,cNumMov,nDevReq,cCodTer)

Local nI			:= 0 
Local cNewIni 		:= cNumIni
Local cNewFim 		:= ""
Local aFaixas 		:= {}
Local aFaixaLeft		:= {}
Local aFaixaRight		:= {}
Local lNovoReg		:= .T.

Default nOperacao	:= 0
Default dData		:= CtoD("  /  /  ")
Default cHora		:= ""
Default cNumMov	:= ""
Default nDevReq	:= 0
Default cNumFim	:= ""
Default cCodTer 	:= ""

cNewFim := cNumFim

DbSelectArea("GII")		// Saldo por Agência 
GII->(DbSetOrder(1)) 	// GII_FILIAL+GII_AGENCI+GII_SERIE+GII_NUMINI+GII_NUMFIM

If Empty(cCodTer)

	If nOperacao == 1 // Inclusão

		aFaixas := TPBuscaFx( cAgencia, cSerie, cNumIni, cNumFim, "", nDevReq )
	
		If Len(aFaixas) > 1 
			
			For nI := 1 to Len(aFaixas)
			
				If aFaixas[nI][3] == cNumFim
			
					cNewIni := cNumIni
				
				EndIf
			
				If aFaixas[nI][4] == cNumIni 
			
					cNewFim := cNumFim
				
				EndIf
			
				fAtuGII(2,cAgencia,cSerie,aFaixas[nI][3]) // Exclui os dois registros encontrados...
			
			Next nI	
		
			fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov)
	
		ElseIf Len(aFaixas) > 0
				
			For nI := 1 to Len(aFaixas)
		
				If nDevReq == 1 // Devolução
			
					cNewIni := StrZero(Val(cNumIni)-1,6)
					cNewFim := StrZero(Val(cNumFim)+1,6)
			
					If aFaixas[1][3] == cNewFim
					
						cNewIni := cNumIni
						cNewFim := aFaixas[1][4]
					
					ElseIf aFaixas[1][4] == cNewIni 
				
						cNewIni := aFaixas[1][3] 
						cNewFim := cNumFim
					
					Else
				
						cNewIni := cNumIni
						cNewFim := cNumFim
					
					EndIf 
				
					fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov)
				
				ElseIf nDevReq == 2	// Requisição
			
					If aFaixas[1][3] == cNumIni .AND. aFaixas[1][4] == cNumFim // para a faixa inteira não inclui novo registro...
						lNovoReg := .F.														
					ElseIf aFaixas[1][3] == cNumIni
					
						cNewIni := StrZero(Val(cNumFim)+1,6)
						cNewFim := aFaixas[1][4]
					
					ElseIf aFaixas[1][4] == cNumFim 
				
						cNewIni := aFaixas[1][3] 
						cNewFim := StrZero(Val(cNumIni)-1,6)
					
					Else // Gera dois registros qndo é faixa do meio
					
						cNewIni := aFaixas[1][3] 
						cNewFim := StrZero(Val(cNumIni)-1,6) 
						
						fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov)
					
						cNewIni := StrZero(Val(cNumFim)+1,6)
						cNewFim := aFaixas[1][4]  
											
					EndIf
				
					If lNovoReg
						fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov)	
					EndIf
				
				EndIf
			
				fAtuGII(2,cAgencia,cSerie,aFaixas[1][3],aFaixas[1][4]) // Exclui o registro encontrado...
			
			Next nI
		
		Else
	
			cNewIni := cNumIni
			cNewFim := cNumFim
		
			fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov)
		
		EndIf
	
	ElseIf nOperacao == 2 // Exclusão

		If GII->(DbSeek(xFilial("GII")+cAgencia+cSerie+cNumIni+cNumFim))
			RecLock("GII",.F.)
			GII->(DbDelete())
			GII->(MsUnlock())			
		EndIf

	ElseIf nOperacao == 3 // Estorno

		aFaixas := TPBuscaFx( cAgencia, cSerie, cNumIni, cNumFim, "", nDevReq )
	
		If Len(aFaixas) > 1 
	
			If nDevReq == 1
				cNumAuxIni := StrZero(Val(cNumIni)-1,6)
				cNumAuxFim := StrZero(Val(cNumFim)+1,6)
			Else
				cNumAuxIni := cNumIni
				cNumAuxFim := cNumFim
			EndIf
			
			For nI := 1 to Len(aFaixas)
		
				If aFaixas[nI][3] == cNumAuxFim
			
					cNewFim := aFaixas[nI][4]
				
				EndIf
			
				If aFaixas[nI][4] == cNumAuxIni 
			
					cNewIni := aFaixas[nI][3]
				
				EndIf
			
				fAtuGII(2,cAgencia,cSerie,aFaixas[nI][3]) // Exclui os dois registros encontrados...
			
			Next nI	
		
			fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov)
	
		ElseIf Len(aFaixas) > 0
				
			For nI := 1 to Len(aFaixas)
		
				If nDevReq == 1 // Devolução
			
					cNewIni := StrZero(Val(cNumIni)-1,6)
					cNewFim := StrZero(Val(cNumFim)+1,6)
			
					If aFaixas[1][3] == cNewFim
					
						cNewIni := cNumIni
						cNewFim := aFaixas[1][4]
					
					ElseIf aFaixas[1][4] == cNewIni 
				
						cNewIni := aFaixas[1][3] 
						cNewFim := cNumFim
					
					Else
				
						cNewIni := cNumIni
						cNewFim := cNumFim
					
					EndIf 
				
					fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov)
				
				ElseIf nDevReq == 2	// Requisição
			
					If aFaixas[1][3] == cNumIni .AND. aFaixas[1][4] == cNumFim // para a faixa inteira não inclui novo registro...
						lNovoReg := .F.														
					ElseIf aFaixas[1][3] == cNumIni
					
						cNewIni := StrZero(Val(cNumFim)+1,6)
						cNewFim := aFaixas[1][4]
					
					ElseIf aFaixas[1][4] == cNumFim 
				
						cNewIni := aFaixas[1][3] 
						cNewFim := StrZero(Val(cNumIni)-1,6)
					
					Else // Gera dois registros qndo é faixa do meio
					
						cNewIni := aFaixas[1][3] 
						cNewFim := StrZero(Val(cNumIni)-1,6) 
						
						fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov)
					
						cNewIni := StrZero(Val(cNumFim)+1,6)
						cNewFim := aFaixas[1][4]  
											
					EndIf
				
					If lNovoReg
						fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov)	
					EndIf
				
				EndIf
			
				fAtuGII(2,cAgencia,cSerie,aFaixas[1][3],aFaixas[1][4]) // Exclui o registro encontrado...
			
			Next nI
		
		Else
	
			cNewIni := cNumIni
			cNewFim := cNumFim
		
			fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov)
		
		EndIf		
	
	EndIf
	
//transfêrencia para terceiro	
Else

	If nOperacao == 1 .OR. nOperacao == 3	
				
		If nOperacao == 1 .AND. nDevReq == 1 .OR. nOperacao == 3 .AND. nDevReq == 2
		
			aFaixas := TPBuscaFx( cAgencia, cSerie, cNumIni, cNumFim, "", 2 )
		
			If Len(aFaixas) > 0			
			
				cNumMov := aFaixas[1][5]			
			
				If aFaixas[1][3] == cNumIni .AND. aFaixas[1][4] == cNumFim
				
					//imenda esquerda
					aFaixaLeft := TPBuscaFx( cAgencia, cSerie, "", StrZero(Val(cNumIni)-1,6), "", 8,cCodTer )
					
					If len(aFaixaLeft) > 0
					
						cNewIni := aFaixaLeft[1][3]
						fAtuGII(2,cAgencia,cSerie,aFaixaLeft[nI][3]) 
					
					Endif
					
					//imenda direita
					aFaixaRight := TPBuscaFx( cAgencia, cSerie, StrZero(Val(cNumFim)+1,6), "", "", 9,cCodTer )
					
					If len(aFaixaRight) > 0
					
						cNewFim := aFaixaRight[1][4]
						fAtuGII(2,cAgencia,cSerie,aFaixaRight[1][3]) 
					
					Endif
					
					If cNewFim <> cNumFim .OR. cNewIni <> cNumIni
					
						fAtuGII(2,cAgencia,cSerie,aFaixas[1][3])
					
					Endif
				
					fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov,cCodTer)					
					
					
				ElseIf aFaixas[1][3] < cNumIni .AND. aFaixas[1][4] == cNumFim				
				
					fAtuGII(2,cAgencia,cSerie,aFaixas[1][3]) 
					fIncluiGII(cAgencia,cSerie,aFaixas[1][3],StrZero(Val(cNumIni)-1,6),dData,cHora,cNumMov)
					
					//imenda direita
					aFaixaRight := TPBuscaFx( cAgencia, cSerie, StrZero(Val(cNumFim)+1,6), "", "", 9,cCodTer )
					
					If len(aFaixaRight) > 0
					
						cNewFim := aFaixaRight[1][4]
						fAtuGII(2,cAgencia,cSerie,aFaixaRight[1][3]) 
					
					Endif
					
					fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov,cCodTer)
					
				ElseIf aFaixas[1][3] == cNumIni .AND. aFaixas[1][4] > cNumFim
				
					fAtuGII(2,cAgencia,cSerie,aFaixas[1][3])
					fIncluiGII(cAgencia,cSerie,StrZero(Val(cNumFim)+1,6),aFaixas[1][4],dData,cHora,cNumMov)
					
					//imenda esquerda
					aFaixaLeft := TPBuscaFx( cAgencia, cSerie, "", StrZero(Val(cNumIni)-1,6), "", 8,cCodTer )
					
					If len(aFaixaLeft) > 0
					
						cNewIni := aFaixaLeft[1][3]
						fAtuGII(2,cAgencia,cSerie,aFaixaLeft[1][3]) 
					
					Endif					
					
					fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov,cCodTer)
					
					
				ElseIf aFaixas[1][3] < cNumIni .AND. aFaixas[1][4] > cNumFim
				
					fAtuGII(2,cAgencia,cSerie,aFaixas[1][3])
					fIncluiGII(cAgencia,cSerie,aFaixas[1][3],StrZero(Val(cNumIni)-1,6),dData,cHora,cNumMov)
					fIncluiGII(cAgencia,cSerie,cNumIni,cNumFim,dData,cHora,cNumMov,cCodTer)
					fIncluiGII(cAgencia,cSerie,StrZero(Val(cNumFim)+1,6),aFaixas[1][4],dData,cHora,cNumMov)
				
				Endif
				
			Endif		
					
			
		ElseIf nOperacao == 1 .AND. nDevReq == 2 .OR. nOperacao == 3 .AND. nDevReq == 1
		
			aFaixas := TPBuscaFx( cAgencia, cSerie, cNumIni, cNumFim, "", 2,cCodTer )
			
		
			If Len(aFaixas) > 0			
			
				cNumMov := aFaixas[1][5]
			
				If aFaixas[1][3] == cNumIni .AND. aFaixas[1][4] == cNumFim
				
					//imenda esquerda
					aFaixaLeft := TPBuscaFx( cAgencia, cSerie, "", StrZero(Val(cNumIni)-1,6), "", 8)
					
					If len(aFaixaLeft) > 0
					
						cNewIni := aFaixaLeft[1][3]
						fAtuGII(2,cAgencia,cSerie,aFaixaLeft[1][3]) 
					
					Endif
					
					//imenda direita
					aFaixaRight := TPBuscaFx( cAgencia, cSerie, StrZero(Val(cNumFim)+1,6), "", "", 9)
					
					If len(aFaixaRight) > 0
					
						cNewFim := aFaixaRight[1][4]
						fAtuGII(2,cAgencia,cSerie,aFaixaRight[1][3]) 
					
					Endif
					
					If cNewFim <> cNumFim .OR. cNewIni <> cNumIni
					
						fAtuGII(2,cAgencia,cSerie,aFaixas[1][3])
					
					Endif
				
					fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov,"")					
					
					
				ElseIf aFaixas[1][3] < cNumIni .AND. aFaixas[1][4] == cNumFim				
				
					fAtuGII(2,cAgencia,cSerie,aFaixas[1][3]) 
					fIncluiGII(cAgencia,cSerie,aFaixas[1][3],StrZero(Val(cNumIni)-1,6),dData,cHora,cNumMov,cCodTer)
					
					//imenda direita
					aFaixaRight := TPBuscaFx( cAgencia, cSerie, StrZero(Val(cNumFim)+1,6), "", "", 9)
					
					If len(aFaixaRight) > 0
					
						cNewFim := aFaixaRight[1][4]
						fAtuGII(2,cAgencia,cSerie,aFaixaRight[1][3]) 
					
					Endif
					
					fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov,"")
					
				ElseIf aFaixas[1][3] == cNumIni .AND. aFaixas[1][4] > cNumFim
				
					fAtuGII(2,cAgencia,cSerie,aFaixas[1][3])
					fIncluiGII(cAgencia,cSerie,StrZero(Val(cNumFim)+1,6),aFaixas[1][4],dData,cHora,cNumMov,cCodTer)
					
					//imenda esquerda
					aFaixaLeft := TPBuscaFx( cAgencia, cSerie, "", StrZero(Val(cNumIni)-1,6), "", 8)
					
					If len(aFaixaLeft) > 0
					
						cNewIni := aFaixaLeft[1][3]
						fAtuGII(2,cAgencia,cSerie,aFaixaLeft[1][3]) 
					
					Endif					
					
					fIncluiGII(cAgencia,cSerie,cNewIni,cNewFim,dData,cHora,cNumMov,"")
					
					
				ElseIf aFaixas[1][3] < cNumIni .AND. aFaixas[1][4] > cNumFim
				
					fAtuGII(2,cAgencia,cSerie,aFaixas[1][3])
					fIncluiGII(cAgencia,cSerie,aFaixas[1][3],StrZero(Val(cNumIni)-1,6),dData,cHora,cNumMov,cCodTer)
					fIncluiGII(cAgencia,cSerie,cNumIni,cNumFim,dData,cHora,cNumMov,"")
					fIncluiGII(cAgencia,cSerie,StrZero(Val(cNumFim)+1,6),aFaixas[1][4],dData,cHora,cNumMov,cCodTer)
				
				Endif
				
			Endif		
		
		Endif
	
	ElseIf nOperacao == 2 // Exclusão

		If GII->(DbSeek(xFilial("GII")+cAgencia+cSerie+cNumIni+cNumFim))
			RecLock("GII",.F.)
			GII->(DbDelete())
			GII->(MsUnlock())			
		EndIf
	
	Endif

Endif

Return

//-----------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} fIncluiGII()
Inclusão da GII
      
@param 	cAgencia	Código da Agência
		cSerie		Série do Bilhete
		cNumIni		Numeração inicial do Bilhete
		cNumFim		Numeração inicial do Bilhete
		dData		Data de Movimentação
		cHora		Hora de Movimentação
		cNumMov		Número do Movimento
		cCodTer	Código de Terceiro

@author Alessandro Smaha - Consultir
@since 16/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------------------------------
Static Function fIncluiGII(cAgencia,cSerie,cNumIni,cNumFim,dData,cHora,cNumMov, cCodTer)

Default cCodTer := ""


If ! GII->(DbSeek(xFilial("GII")+cAgencia+cSerie+cNumIni+cNumFim)) 				
	Reclock("GII",.T.)
	GII->GII_AGENCI  := cAgencia
	GII->GII_SERIE   := cSerie					
	GII->GII_NUMINI  := cNumIni
	GII->GII_NUMFIM  := cNumFim
	GII->GII_DATA    := dData
	GII->GII_HORA    := cHora
	GII->GII_NUMMOV  := cNumMov
	GII->GII_CODTER  := cCodTer
	GII->(MsUnLock())
	
Else
	RecLock("GII",.F.)
	GII->GII_CODTER  := cCodTer
	GII->(MsUnLock())	
Endif

Return



//-----------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TPBuscaFx()
Função para buscar informações da faixa na tabela GII.
  
@param cAgencia Código da Agencia
		cSerie   Série do Bilhete
		cNumIni  Número inicial do bilhete
		cNumFim  Numero final do bilhete
		cNumMov  Código do movimento
		nTipo    Tipo da consulta. 1 = Faixa Exata; 2 = faixa entre; 3 = numero do movimento
				  4 = numero inicial ou final dentro da faixa; 5 = Totalmente fora da faixa
				  6 = união de GII com GI8; 7 = faixa entre para agência difefente da consultada.
				  8 = pelo numero inicial; 9 = pelo número final 
		cCodTer  Código do Terceiro
      
@return aFaixas Retorna um array com informações dos bilhetes

@author Alessandro Smaha
@since 09/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------------------------------
Function TPBuscaFx( cAgencia, cSerie, cNumIni, cNumFim, cNumMov, nTipo,cCodTer )
	
	Local aFaixas  := {}
	Local cAliasGII  := GetNextAlias()
	Default cCodTer := Space(TamSx3("GII_CODTER")[1])
	
	If nTipo == 1
	
		cNumIni := StrZero(Val(cNumIni)-1,6)
		cNumFim := StrZero(Val(cNumFim)+1,6)
	
		BeginSql Alias cAliasGII
				
			SELECT GII_FILIAL FILIAL, GII_AGENCI AGENCI, GII_SERIE SERIE, GII_NUMINI NUMINI, GII_NUMFIM NUMFIM, GII_NUMMOV NUMMOV       
			FROM %Table:GII% GII
			WHERE 
				GII.GII_FILIAL = %xFilial:GII% 
				AND GII_AGENCI = %Exp:cAgencia%
				AND GII_SERIE  = %Exp:cSerie%
				AND GII_SERIE  = %Exp:cSerie%
				AND GII_CODTER  = %Exp:cCodTer%				
				AND (GII_NUMINI = %Exp:cNumFim% OR GII_NUMFIM = %Exp:cNumIni%)
				AND GII.%NotDel%
			ORDER BY GII_FILIAL, GII_AGENCI, GII_SERIE, GII_NUMINI 
			
		EndSql
		
	ElseIf nTipo == 2

		BeginSql Alias cAliasGII
				
			SELECT GII_FILIAL FILIAL, GII_AGENCI AGENCI, GII_SERIE SERIE, GII_NUMINI NUMINI, GII_NUMFIM NUMFIM, GII_NUMMOV NUMMOV      
			FROM %Table:GII% GII
			WHERE 
				GII.GII_FILIAL = %xFilial:GII% 
				AND GII_AGENCI = %Exp:cAgencia%
			 	AND GII_SERIE  = %Exp:cSerie%
			 	AND GII_CODTER  = %Exp:cCodTer%
			 	AND ( 	%Exp:cNumIni% BETWEEN GII_NUMINI AND GII_NUMFIM 
			  			AND %Exp:cNumFim% BETWEEN GII_NUMINI AND GII_NUMFIM)
			 	AND %NotDel%
			ORDER BY GII_FILIAL, GII_AGENCI, GII_SERIE, GII_NUMINI 
			
		EndSql
		
	ElseIf nTipo == 3

		BeginSql Alias cAliasGII
				
			SELECT GII_FILIAL FILIAL, GII_AGENCI AGENCI, GII_SERIE SERIE, GII_NUMINI NUMINI, GII_NUMFIM NUMFIM, GII_NUMMOV NUMMOV       
			FROM %Table:GII% GII
			WHERE 
				GII.GII_FILIAL = %xFilial:GII% 
				AND GII_AGENCI = %Exp:cAgencia%
				AND GII_SERIE  = %Exp:cSerie%
				AND GII_NUMMOV = %Exp:cNumMov%
				AND GII.%NotDel%
			ORDER BY GII_FILIAL, GII_AGENCI, GII_SERIE, GII_NUMINI 
			
		EndSql
	
	ElseIf nTipo == 4

		BeginSql Alias cAliasGII
				
			SELECT GII_FILIAL FILIAL, GII_AGENCI AGENCI, GII_SERIE SERIE, GII_NUMINI NUMINI, GII_NUMFIM NUMFIM, GII_NUMMOV NUMMOV       
			FROM %Table:GII% GII
			WHERE 
				GII.GII_FILIAL = %xFilial:GII% 
				AND GII_AGENCI = %Exp:cAgencia%
			 	AND GII_SERIE  = %Exp:cSerie%
			 	AND GII_CODTER  = %Exp:cCodTer%
			 	AND ( 	%Exp:cNumIni% BETWEEN GII_NUMINI AND GII_NUMFIM 
			  			OR %Exp:cNumFim% BETWEEN GII_NUMINI AND GII_NUMFIM)
			 	AND %NotDel%
			ORDER BY GII_FILIAL, GII_AGENCI, GII_SERIE, GII_NUMINI 
			
		EndSql
		
	ElseIf nTipo == 5

		BeginSql Alias cAliasGII
				
			SELECT GI8_FILIAL FILIAL, GI8_AGENCI AGENCI, GI8_SERIE SERIE, GI8_NUMINI NUMINI, GI8_NUMFIM NUMFIM, GI8_NUMMOV NUMMOV      
			FROM %Table:GI8% GI8
			WHERE 
				GI8_FILIAL = %xFilial:GI8% 
				AND GI8_AGENCI = %Exp:cAgencia%
			 	AND GI8_SERIE  = %Exp:cSerie%
			 	AND ( 	%Exp:cNumIni% BETWEEN GI8_NUMINI AND GI8_NUMFIM 
			  			OR %Exp:cNumFim% BETWEEN GI8_NUMINI AND GI8_NUMFIM
			  			OR (%Exp:cNumIni% < GI8_NUMINI AND %Exp:cNumFim% > GI8_NUMFIM  )  			
			  			)
			 	AND %NotDel%
			ORDER BY GI8_FILIAL, GI8_AGENCI, GI8_SERIE, GI8_NUMINI 
			
		EndSql
		
	ElseIf nTipo == 6

		BeginSql Alias cAliasGII
				
			SELECT GII_AGENCI AGENCI,GII_SERIE SERIE, GII_NUMINI NUMINI, GII_NUMFIM NUMFIM, GII_NUMMOV NUMMOV
			FROM %Table:GII% GII
			WHERE
				GII_FILIAL = %xFilial:GII% 
				AND GII_AGENCI <> %Exp:cAgencia%
				AND GII_SERIE  = %Exp:cSerie%
				AND GII_CODTER  = %Exp:cCodTer%
				AND GII.%NotDel%
			UNION ALL
			SELECT GI8_AGENCI AGENCI,GI8_SERIE SERIE, GI8_NUMINI NUMINI, GI8_NUMFIM NUMFIM, GI8_NUMMOV NUMMOV
			FROM %Table:GI8% GI8
			WHERE
				GI8_FILIAL = %xFilial:GI8% 
				AND GI8_AGENCI <> %Exp:cAgencia%
				AND GI8_SERIE  = %Exp:cSerie%
				AND GI8.%NotDel%
			ORDER BY GII_AGENCI, GII_SERIE, GII_NUMINI
			
		EndSql
		
	ElseIf nTipo == 7

		BeginSql Alias cAliasGII
				
			SELECT GII_FILIAL FILIAL, GII_AGENCI AGENCI, GII_SERIE SERIE, GII_NUMINI NUMINI, GII_NUMFIM NUMFIM, GII_NUMMOV NUMMOV      
			FROM %Table:GII% GII
			WHERE 
				GII.GII_FILIAL = %xFilial:GII% 
				AND GII_AGENCI <> %Exp:cAgencia%
			 	AND GII_SERIE  = %Exp:cSerie%
			 	AND GII_CODTER  = %Exp:cCodTer%
			 	AND ( 	%Exp:cNumIni% BETWEEN GII_NUMINI AND GII_NUMFIM 
			  			AND %Exp:cNumFim% BETWEEN GII_NUMINI AND GII_NUMFIM)
			 	AND %NotDel%
			ORDER BY GII_FILIAL, GII_AGENCI, GII_SERIE, GII_NUMINI 
			
		EndSql
		
		
	ElseIf nTipo == 8

		BeginSql Alias cAliasGII
				
			SELECT GII_FILIAL FILIAL, GII_AGENCI AGENCI, GII_SERIE SERIE, GII_NUMINI NUMINI, GII_NUMFIM NUMFIM, GII_NUMMOV NUMMOV      
			FROM %Table:GII% GII
			WHERE 
				GII.GII_FILIAL = %xFilial:GII% 
				AND GII_AGENCI = %Exp:cAgencia%
			 	AND GII_SERIE  = %Exp:cSerie%
			 	AND GII_CODTER  = %Exp:cCodTer%
			 	AND GII_NUMFIM = %Exp:cNumFim%			  			
			 	AND %NotDel%
			ORDER BY GII_FILIAL, GII_AGENCI, GII_SERIE, GII_NUMINI 
			
		EndSql
		
	ElseIf nTipo == 9

		BeginSql Alias cAliasGII
				
			SELECT GII_FILIAL FILIAL, GII_AGENCI AGENCI, GII_SERIE SERIE, GII_NUMINI NUMINI, GII_NUMFIM NUMFIM, GII_NUMMOV NUMMOV      
			FROM %Table:GII% GII
			WHERE 
				GII.GII_FILIAL = %xFilial:GII% 
				AND GII_AGENCI = %Exp:cAgencia%
			 	AND GII_SERIE  = %Exp:cSerie%
			 	AND GII_CODTER  = %Exp:cCodTer%
			 	AND GII_NUMINI = %Exp:cNumIni%			  			
			 	AND %NotDel%
			ORDER BY GII_FILIAL, GII_AGENCI, GII_SERIE, GII_NUMINI 
			
		EndSql
					
	EndIf
	
	DbSelectArea(cAliasGII)
	(cAliasGII)->(DbGoTop())
	
	If !(cAliasGII)->(EOF())
	
		While !(cAliasGII)->(EOF()) 
		   
			AAdd(aFaixas, { 	(cAliasGII)->AGENCI,;
								(cAliasGII)->SERIE,;
								(cAliasGII)->NUMINI,;
								(cAliasGII)->NUMFIM,;
								(cAliasGII)->NUMMOV })
		
			(cAliasGII)->(DbSkip())
				
		EndDo
			
	EndIf
		
	(cAliasGII)->(DbCloseArea())

Return aFaixas