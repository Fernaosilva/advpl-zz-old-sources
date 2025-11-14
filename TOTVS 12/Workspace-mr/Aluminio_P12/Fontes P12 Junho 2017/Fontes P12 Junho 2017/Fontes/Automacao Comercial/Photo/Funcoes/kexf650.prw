#INCLUDE "RWMAKE.CH"
#INCLUDE "KEXF650.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXF650  ºAutor  ³Almeida             º Data ³  20/01/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada utilizado apos a Troca para recalculo     º±±
±±º          ³ da Comissao.                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlter.    ³ Fabio Fongaro - 11/07/02                                   º±±
±±º          ³   - Solicitacao do Mexico: Criar um parametro MV_KDEVENV   º±±
±±º          ³ que estando habilitado, permite a devolucao de envelopes   º±±
±±º          ³ retornando ao ultimo status antes do faturamento, permi-   º±±
±±º          ³ tindo que o mesmo possa ser faturado novamente.            º±±
±±º          ³                                                            º±±
±±º          ³ Kelly Christine - 28/10/02                                 º±±
±±º          ³   - Solicitacao do Sergio Morilo - Cliente Retes: Quando   º±±
±±º          ³ ocorrer uma devolucao de uma mercadoria e a respectiva     º±±
±±º          ³ comissao ja tiver sido paga ao Vendedor, deve-se gerar uma º±±
±±º          ³ comissao negativa referente ao valor que foi devolvido.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK 			                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF650()

Local aArea       := GetArea()
Local aNota       := {}

// Variaveis para a devolucao de envelopes
LOCAL _aEnv       := {}
LOCAL _nEnv       := 0
LOCAL _cEnv       := ""
LOCAL _cEnvStatus := ""
LOCAL _lDevEnv    := GetNewPar("MV_KDEVENV",.F.)
Local nMoeda		:= 1
LOCAL nDecs 		:= MsDecimais(nMoeda)
LOCAL _nX, _nY
LOCAL _nMoedaBco  := 1
LOCAL _nValorDev  := 0
LOCAL _nDecs1     := 2
LOCAL nDia, nMes, nAno	  
LOCAL dVencto 		:= CtoD("")
LOCAL nVend			:= 0
LOCAL nCodVend		:= 0
LOCAL aComisVend 	:= {}
LOCAL _aRecnoTit    := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Checa existencia do ponto de entrada de customizacoes (compatibilizacao com o ERP)			³
//³ caso esse ponto exista em algum cliente com ERP, sera necessario renomear o ponto usado	³
//³ no erp para K + ponto padrao. Assim, ele sera executado apos as rotinas do KRMS.			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lKLOJA020 	:= ExistBlock("KLOJA020")
Local aAreaSL2
Local _nVlrFid		:= 0
Local _aColsDev   := aClone(aCols)
Local lFoundNF    := .F.
Local _cMsgDev    := ""
Local _nQtdCanc   := 0
Local _aItensEnvelo  := {}
Local _cSinaProd  := GetMV("MV_SINAPROD")
Local _nQtdItens  := 0
Local _lAtuStatus := .F.
Local _nRecnoSL1   
Local _nVlrSinal  := 0
Local _cSimbMoeda  := AllTrim(GetMv("MV_SIMB1"))
Local _cDescForma := ""
Local yn

Private nVlrLiq   := 0

// Esta matriz contem as notas fiscais criadas durante a devolucao por este motivo 
// esta sendo zerada neste ponto de entrada.
_aNotaDev:={}          
_nRecnoSL1  := SL1->(Recno())
// Esta posicionado no SL1 
// O objetivo deste while e pegar todas as notas fiscais envolvidas no processo para solicitar
// o recalculo das Notas Fiscais.
DbselectArea("SL2")
//Dbsetorder(6)  // Filial + L2_serieL2_DOC + L2_ITEM
DbOrderNickName("KEXSL22")
If Dbseek(xFilial("SL2")+SL1->L1_SERIE+SL1->L1_DOC)
		
	While !Eof() .And. SL2->L2_FILIAL == xFilial("SL2") .And. SL2->L2_NUM == SL1->L1_NUM
			
			//Posiciona no SD2 no item correspondente
			DbSelectArea("SD2")
//			DbSetOrder(15)		// Filial + D2_SERIE + D2_DOC + D2_ITEM
			DbOrderNickName("KEXSD27")  //Usa a ordem com o D2_ITEMPV por causa da venda com mais de 100 itens que nao fica correta no D2_ITEM
			If DbSeek(xFilial("SD2")+SL2->L2_SERIE+SL2->L2_DOC+SL2->L2_ITEM)
			
			   If cPaisLoc != "BRA"	 
			      lFoundNF  := .F.
			      While !Eof() .And. xFilial("SD2") == SD2->D2_FILIAL .And. ;
			            SL2->L2_SERIE+SL2->L2_DOC+SL2->L2_ITEM == SD2->D2_SERIE+SD2->D2_DOC+SD2->D2_ITEM ;
			            .And. !lFoundNF 
			         
			         If SD2->D2_TIPODOC != "01"
			            DbSkip()
			            Loop
			         EndIf  
			         
			         lFoundNF  := .T.
			      End
			   EndIf
            // Levantar os envelopes envolvidos no processo para o processo de devolucao do envelope
               If IIf(cPaisLoc == "BRA",.T.,lFoundNF)
                  IF !SD2->(EMPTY(D2_ENVELO)) .And. (Alltrim(SD2->D2_COD) # Alltrim(GetMV("MV_SINAPRO")) .Or. GetMV("MV_IMFISC") == "C") .And. AllTrim(SL2->L2_STATUS) == "D"		//Trata cada item para ver se nao e um sinal
                     _nEnv := ASCAN(_aEnv, {|x| x = SD2->D2_ENVELO+SD2->D2_CLIENTE+SD2->D2_LOJA })
                     IF _nEnv == 0
                        AADD(_aEnv, SD2->D2_ENVELO+SD2->D2_CLIENTE+SD2->D2_LOJA )
                     ENDIF
                  EndIf   
               ENDIF
				
			   DbSelectArea("SF2")
			   DbSetOrder(1)
			   If DbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)

			      If cPaisLoc != "BRA"	 
			         lFoundNF  := .F.
			         While !Eof() .And. xFilial("SF2") == SF2->F2_FILIAL .And. ;
			               SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA == ;
			               SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA ;
			               .And. !lFoundNF 
			         
			            If SF2->F2_TIPODOC != "01"
			               DbSkip()
			               Loop
			            EndIf  
			         
			            lFoundNF  := .T.
			         End
			      EndIf
			      
                  If IIf(cPaisLoc == "BRA",.T.,lFoundNF)			   
					 nNota := Ascan(aNota, { |x| x[1] = SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA } )
					 If !nNota > 0
						Aadd(aNota, {SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA,SD2->D2_DOC,SD2->D2_SERIE,SD2->D2_CLIENTE,SD2->D2_LOJA} )
					 EndIf
			      EndIf					
			   EndIf   
			Endif
			
			DbSelectArea("SL2")
			DbSkip()
	Enddo

EndIf

     // Regresar o status dos envelopes
     IF _lDevEnv
        FOR _nEnv := 1 TO LEN(_aEnv)
            _cEnv := _aEnv[_nEnv]
            PA1->(DBSETORDER(1))
            PA2->(DBSETORDER(1))
            PA5->(DBSETORDER(1))
            IF PA1->(DBSEEK(xFilial("PA1")+_cEnv))
               PA5->(DBSEEK(xFilial("PA5")+_cEnv))
               WHILE !PA5->(EOF())                                   .AND.;
                      PA5->(PA5_ENVELO+PA5_CLIENT+PA5_LOJA) == _cEnv .AND.;
                      PA5->PA5_FILIAL == xFilial("PA5")
                      
                     IF PA5->PA5_STATUS != "F"
                        _cEnvStatus := PA5->PA5_STATUS
                     ENDIF
                     PA5->(DBSKIP())
               ENDDO             
               
               PA2->(DBSEEK(xFilial("PA2")+_cEnv))
               WHILE !PA2->(EOF())                                   .AND.;
                      PA2->(PA2_ENVELO+PA2_CLIENT+PA2_LOJA) == _cEnv .AND.;
                      PA2->PA2_FILIAL == xFilial("PA2")
                      
                      RECLOCK("PA2",.F.)
                      PA2->PA2_NOTA  := PA2->(SPACE(LEN(PA2_NOTA)))
                      PA2->PA2_SERIE := PA2->(SPACE(LEN(PA2_SERIE)))
                      PA2->(MSUNLOCK())  
                      PA2->(DBSKIP())
               ENDDO
               
               RECLOCK("PA1",.F.)
               PA1->PA1_FLGSTA := _cEnvStatus
               PA1->(MSUNLOCK())
                                           
               // Utilizando a funcao padrao para gravar o PA5
               GravaPA5( dDataBase            ,;  // PA5_DATA
                           SUBSTR(_cEnv,1,10)   ,;  // PA5_ENVELO
                           _cEnvStatus           ,; // PA5_STATUS
                           SUBSTR(cUsuario,7,13),;  // PA5_RESPON
                           SUBSTR(_cEnv,11,6)   ,;  // PA5_CLIENT
                           SUBSTR(_cEnv,17,2)   ,;  // PA5_LOJA
                           xFilial("PA5")       ,;  // PA5_FILIAL
                           TIME())                 // PA5_HORA
            ENDIF
        NEXT _nEnv
     ENDIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetuar a delecao de todas as comissoes                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Verifico se ha algum calculo efetuado para o processo cujo o e deleto desde que nao
// tenha ja sido pago.
For yn := 1 to len(aNota)
	DbSelectArea("SF2")
	DbSetOrder(1)
	If DbSeek(xFilial("SF2")+aNota[yn,1])
		
		dbSelectArea("SE3")
		dbSetOrder(1)
		If DbSeek(xFilial("SE3")+SF2->F2_SERIE+SF2->F2_DOC,.T.) // Softseek esta ativo
			While !SE3->(Eof()) .and. SE3->E3_FILIAL = xFilial("SE3") .and.;
				SE3->E3_CODCLI  = SF2->F2_CLIENTE .and.	SE3->E3_LOJA    = SF2->F2_LOJA    .and.;
				SE3->E3_PREFIXO = SF2->F2_SERIE   .and.	SE3->E3_NUM     = SF2->F2_DOC
				
				// Se a comissao ainda nao gerou titulo a pagar, a comissao e excluida!
				If Empty(SE3->E3_DATA)
					Reclock("SE3",.F.,.T.)
					SE3->(DBDELETE())
					MsUnLock()
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Ja foi gerado Titulo a Pagar para a respectiva comissao, sendo assim nao e possivel   ³
					//³efetuar a alteracao/exclusao desta comissao. Nestes casos, iremos gerar uma comissao  ³
					//³negativa, para abater este valor do proximo pagamento de comissao ao Vendedor. - Kelly³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		         dbSelectArea("SD2")
		         dbSetOrder(3)            
		         DbSeek(xFilial("SD2")+aNota[yn,1])
		         While !Eof() .and. xFilial("SD2") == SF2->F2_FILIAL .and.;
		         		SD2->D2_DOC == SF2->F2_DOC .and. SD2->D2_SERIE == SF2->F2_SERIE .and.;
		         		SD2->D2_CLIENTE == SF2->F2_CLIENTE .and. SD2->D2_LOJA == SF2->F2_LOJA
		         		
		         		If cPaisLoc != "BRA"	
		         		   If SD2->D2_TIPODOC != "01"
		         		      DbSkip()
		         		      Loop
		         		   EndIf
		         		EndIf
		         		
		         		If !Empty(SD2->D2_QTDEDEV) .and. !Empty(SD2->D2_VALDEV) // Houve Devolucao
		         			For nVend := 1 to 2 // Vend1(Venda) e Vend2(Captacao)
		         				If !Empty(&("SD2->D2_VEND"+AllTrim(Str(nVend))))
		         					nCodVend := Ascan(aComisVend, {|x| x[1] = &("SD2->D2_VEND"+AllTrim(Str(nVend))) })
		         					If !(nCodVend > 0)
		         						AADD(aComisVend, {&("SD2->D2_VEND"+AllTrim(Str(nVend))),;
		         							 ((SD2->D2_VALDEV * &("SD2->D2_COMIS"+AllTrim(Str(nVend))))/100)*(-1),;
		         						     SD2->D2_VALDEV*(-1) })
		         					Else
									  		aComisVend[nCodVend][2] := aComisVend[nCodVend][2] + ((SD2->D2_VALDEV *;
									  		&("SD2->D2_COMIS"+AllTrim(Str(nVend))))/100)*(-1)
									  		aComisVend[nCodVend][3] := aComisVend[nCodVend][3] + (SD2->D2_VALDEV)*(-1)
										Endif
									Endif		         				
		         			Next nVend
		         		Endif
		         			
		         		dbSkip()
		         End
		         
		         For nVend := 1 to Len(aComisVend)
		                                         
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³O SF1 ja esta posicionado, e a comissao negativa sera gerada com base na nota fiscal  ³
						//³de entrada (devolucao). - Kelly.                                                      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		         	
		         	Reclock("SE3",.T.)
		      		//Verifica se o SE3 esta compartilhado
						If Empty(xFilial("SE3"))
							SE3->E3_FILIAL  := xFilial("SE3")
						Else
							SE3->E3_FILIAL  := SF1->F1_FILIAL
						EndIf                
						
						If cPaisLoc <> "BRA"		//Chile e Mexico
							SE3->E3_BASE    := Round(aComisVend[nVend][3],nDecs)    // Valor Base da Comissao
							SE3->E3_COMIS   := Round(aComisVend[nVend][2],nDecs)    // Valor a Pagar ( na Emissao )
						Else			//Brasil
							SE3->E3_BASE    := aComisVend[nVend][3]    // Valor Base da Comissao
							SE3->E3_COMIS   := aComisVend[nVend][2]    // Valor a Pagar ( na Emissao )
						EndIf
					
					   SE3->E3_VEND    := aComisVend[nVend][1]  // C¢d. Vendedor
						SE3->E3_NUM     := SF1->F1_DOC        		// No. T¡tulo
						SE3->E3_SERIE   := SF1->F1_SERIE         // Serie da Nota
						SE3->E3_PORC    := Round(((aComisVend[nVend][2]*100)/aComisVend[nVend][3]),2)	// % da Comissao ( na Emissao )
						SE3->E3_CODCLI  := SF1->F1_FORNECE    		// C¢d. Cliente
						SE3->E3_LOJA    := SF1->F1_LOJA       		// Loja

                  SE3->E3_EMISSAO := SF1->F1_EMISSAO			// Data da emissao da Nota de Devoluçao
                  						
						SE3->E3_PREFIXO := SF1->F1_SERIE      		// Prefixo do T¡tulo
						SE3->E3_BAIEMI  := "E"                 	// Comissao Gerada pela Data de Emissao
						SE3->E3_ORIGEM  := "LOJA020"
					   
					   // Consulta Cadastro de Vendedores
					   dbSelectArea("SA3")
					   dbSetOrder(1)
					   dbSeek(xFilial("SA3")+aComisVend[nVend][1])
					   
						If Empty(SA3->A3_DIA)
							dVencto 	:= SF1->F1_EMISSAO
						Else
							dVencto 	:= Ctod(strzero(SA3->A3_DIA,2)+"/"+ strzero(month(SF1->F1_EMISSAO),2)+"/"+;
						                   strzero( year(SF1->F1_EMISSAO),4),"ddmmyy")
							nDia 		:= SA3->A3_DIA
							
							While Empty(dVencto)
								nDia -= 1
								dVencto := CtoD(strzero(nDia,2)+"/"+strzero(month(SF1->F1_EMISSAO),2)+"/"+;
							                 strzero( year(SF1->F1_EMISSAO),4),"ddmmyy")
							End
						EndIf
					
						If SA3->A3_DDD == "F" .or. dVencto < SF1->F1_EMISSAO		//Fora o mes
							nDia := SA3->A3_DIA
							nMes := month(dVencto) + 1
							nAno := year (dVencto)
							If nMes == 13
								nMes := 01
								nAno := nAno + 1
							Endif
							nDia	  := strzero(nDia,2)
							nMes	  := strzero(nMes,2)
							nAno	  := substr(lTrim(str(nAno)),3,2)
							dVencto := CtoD(nDia+"/"+nMes+"/"+nAno,"ddmmyy")
						Else
							nDia	  := strzero(day(dVencto),2)
							nMes	  := strzero(month(dVencto),2)
							nAno	  := substr(lTrim(str(Year(dVencto))),3,2)
						Endif
					
						While Empty(dVencto)
							nDia := if(Valtype(nDia)=="C",Val(nDia),nDia)
							nDia -= 1
							dVencto := CtoD(strzero(nDia,2)+"/"+nMes+"/"+nAno,"ddmmyy")
							If !Empty(dVencto)
								If dVencto < SF1->F1_EMISSAO
									dVencto += 2
								EndIf
							EndIf
						End
						SE3->E3_VENCTO  := dVencto
					
   					MsUnlock()
               Next nVend
            Endif

				DbSelectArea("SE3")
				SE3->(DbSkip())
			End
		Endif
	Endif
Next yN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula a comissao durante a Venda Rapida ou Balcao se o parametro COMIKOD  = .T.	 ³
//³Para tanto o SF2 deve estar ponteirado                                 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF GETMV("MV_COMIKOD")
   For yn := 1 to len(aNota)
       DbSelectArea("SF2")
       DbSetOrder(1)
       If DbSeek(xFilial("SF2")+aNota[yn,1])
 			 KxCalcComis()
		 EndIf
	Next yn
Endif				

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Na Troca e Devolucao, o Sigaloja padrao nao grava os campos  E5_PREFIXO, E5_NUMERO  e  E5_PARCELA, ³
//³o que impedia a diferenciacao destas Movimentacoes (SE5), quando da transferencia dos  lancamentos ³
//³das Lojas para a Matriz. Sendo assim, incluo aqui uma numeracao  sequencial para o campo E5_NUMERO.³
//³Isto ocorre tambem nas movimentacoes de Sangria e Troco. Kelly, 30/06/03.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cPaisLoc == "BRA"
   dbSelectArea("SE5")
   // Se for Final de Arquivo, indica que o titulo a receber foi excluido no momento da Devolucao, ja que nao
   // havia nenhum titulo baixado. Sendo assim, nao ha movimentacao bancaria para atualizar!
   If !Eof("SE5") .and. Empty(SE5->E5_NUMERO)                                      
	  Reclock("SE5",.F.)
	  SE5->E5_NUMERO := GetSX8Num("SE5","E5_NUMERO")
	  MsUnlock()
	  ConfirmSX8()
   EndIf	  
Endif

//Se for o cliente padrao ou o cliente nao participe da Fidelidade nao executa o recalculo da troca/devolucao
If !(SA1->A1_COD == SUBSTR(AllTrim(GetMv("MV_ORCLIPD")),1,6)) .And. SA1->A1_PARTIFI == "1"

	aAreaSL2 := SL2->(GetArea())
	
	aCols := {}
	
	If lDevoluca .Or. lTroca		//Devolucao ou troca

		DbSelectArea("SL2")
		DbSetOrder(1)
		If DbSeek(xFilial("SL2")+SL1->L1_NUM)
			While !SL2->(Eof()) .And. SL2->L2_FILIAL == SL1->L1_FILIAL .And. SL2->L2_NUM == SL1->L1_NUM
			
				If SL2->L2_STATUS == "D" .And. !(Upper(Alltrim(SL2->L2_KTROCA)) == "S")
					AADD(aCols,{SL2->L2_PRODUTO,,SL2->L2_QUANT,,SL2->L2_VLRITEM})
					nVlrLiq := nVlrLiq + SL2->L2_VLRITEM
					RecLock("SL2",.F.)
					SL2->L2_KTROCA := "S"
					MsUnLock()
				EndIf
							
				DbSelectArea("SL2")
				DbSkip()
			End
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica o programa de Fidelidade	  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aFidel := KEXA940(.F.)
		/*  Estrutura da matriz da Fidelidade
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³[1][pos1] -> utilizou premiacao (S/N) 	 										³
		³[1][pos2] -> tipo : P - percentual, V - valor, B - brinde 					³
		³[1][pos3] -> perc. de desconto, valor de desconto, cod. do brinde 		³
		³[1][pos4] -> quantidade do brinde 													³
		³[1][pos5] -> pontos desta premiacao 												³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/
/*		nao considerar a permiacao utilizada na venda quando for troca
		If !Empty(SL1->L1_CODFIDE)
			DbSelectArea("PE1")
			DbSetOrder(1)
			If DbSeek(xFilial("PE1")+SL1->L1_CODFIDE)
				_nVlrFid := PE1->PE1_PONTOS
			Endif
			DbSelectArea("SL1")
			RecLock("SL1",.F.)
			SL1->L1_CODFIDE := Space(6)
			MsUnlock()
		Endif
*/		
		//No cancelamento diminui os pontos do cliente
		_nSomaPto := _nSomaPto * (-1) 		//+ _nVlrFid
		
		//Atualiza dados da Fidelidade
		AtuFide(SL1->L1_SERIE,SL1->L1_DOC)
		
		//zera variavel com total dos itens
		nVlrLiq := 0
		
		//Reinicia variaveis publicas de controle da Fidelidade
		_lAplifid := .F.
		_nSomaPto := 0
		_nPtoUtil := 0
		_cCodFid		:= Space(6)
		
	Endif
	
	aCols := aClone(_aColsDev	)
	
	RestArea(aAreaSL2	)
	
EndIf

//Para devolucao total, atualiza o status do orcamento do sinal para "D"
/*
////////////////////////////////////////////////////////////////////////////////////////////////////
// Apos conversar com o Ronaldo (Kodak), foi determinado que o trecho abaixo seria retirado,      //
// pois o cliente estava solicitando que o orcamento referente ao sinal permanecesse disponivel   //
// para futura reutilizacao.                                                                      //
// Julio Cesar => 21/07/04                                                                        //
////////////////////////////////////////////////////////////////////////////////////////////////////
If cPaisLoc != "BRA" .And. GetMV("MV_IMFISC") == "F"
	//Para Dev. Parcial, se devolver todos os itens da venda original, deve atualizar o status
	//do orcamento do sinal
	If lParcial .Or. (lTroca .And. !lTrocaOut)
		SL1->(DbGoto(_nRecnoSL1))
		_lAtuStatus  := AllTrim(SL1->L1_STATUS) == "D"
	EndIf
	If lTotal .Or. _lAtuStatus
		//Com base nos produtos devolvidos, busca todos os envelopes finalizados pela venda
		//Armazena em _aItensEnvelo os dados dos envelopes cujos produtos nao sejam sinal
		DbSelectArea("SL2")
		DbSetOrder(3)
		If DbSeek(xFilial("SL2")+SL1->L1_SERIE+SL1->L1_DOC)
			While !Eof() .And. xFilial("SL1")+SL1->L1_SERIE+SL1->L1_DOC == xFilial("SL2")+;
				SL2->L2_SERIE+SL2->L2_DOC
				
				//Nao considerar se o produto for sinal
				If AllTrim(SL2->L2_PRODUTO) == AllTrim(_cSinaProd)
					//Atualizar o status do produto sinal, que eh gravado negativo na venda do envelope
					If SL2->L2_VLRITEM < 0
						RecLock("SL2",.F.)
						SL2->L2_STATUS := "D"
						MsUnlock()
					EndIf
					
					DbSkip()
					Loop
				EndIf
				
				If Empty(SL2->L2_ENVELO+SL2->L2_CLIENV+SL2->L2_LOJENV)
					DbSkip()
					Loop
				EndIf
				
				If Ascan(_aItensEnvelo, {|x| Trim(x) = SL2->L2_ENVELO+SL2->L2_CLIENV+SL2->L2_LOJENV }) == 0
					Aadd(_aItensEnvelo,SL2->L2_ENVELO+SL2->L2_CLIENV+SL2->L2_LOJENV)
				EndIf
				
				DbSkip()
			EndDo
		EndIf
		
		//Para todos os envelopes da venda verifica se tem sinal. Caso sinal > 0, atualiza
		//o status do produto sinal no orcamento do sinal
		_nVlrSinal  := 0
		For _nX := 1 to Len(_aItensEnvelo)
			DbSelectArea("PA1")
			DbSetOrder(1)
			If DbSeek(xFilial("PA1")+_aItensEnvelo[_nX])
				//Verifica se o envelope tem sinal
				If PA1->PA1_SINAL > 0 .And. !Empty(PA1->PA1_NUM)
					DbSelectArea("SL2")
					DbSetOrder(1)
					_nQtdItens  := 0
					//Setar o status do produto sinal para "D" no orcamento do sinal
					If DbSeek(xFilial("SL2")+PA1->PA1_NUM)
						While !Eof() .And. xFilial("SL2")+PA1->PA1_NUM == SL2->L2_FILIAL+SL2->L2_NUM
							If AllTrim(SL2->L2_PRODUTO) != AllTrim(_cSinaProd)
								_nQtdItens++
								DbSkip()
								Loop
							EndIf
						    
						    //Filtrar a situacao em que varios sinais fazem parte de um mesmo orcamento(tecla <F11> na captacao sem itens) 
							If AllTrim(SL2->L2_ENVELO) != AllTrim(PA1->PA1_ENVELO)
								_nQtdItens++
								DbSkip()
								Loop
							EndIf
							
							RecLock("SL2",.F.)
							SL2->L2_STATUS := "D"
							MsUnlock()
							_nQtdItens++
							_nVlrSinal += SL2->L2_VLRITEM
							
							SD2->(DbSetOrder(3))
							If SD2->(DbSeek(xFilial("SD2")+SL2->L2_DOC+SL2->L2_SERIE+PA1->PA1_CODCLI+;
								PA1->PA1_LOJA+SL2->L2_PRODUTO+SL2->L2_ITEM))
								RecLock("SD2",.F.)
								SD2->D2_QTDEDEV += SL2->L2_QUANT
								SD2->D2_VALDEV  += SL2->L2_VLRITEM
								MsUnlock()
							EndIf
							
							DbSelectArea("SL2")
							DbSkip()
						End
						//No orcamento do sinal, se o unico produto for o proprio sinal, atualizar
						//o status do orcamento do sinal para "D"
						If _nQtdItens == 1
							DbSelectArea("SL1")
							DbSetOrder(1)
							If DbSeek(xFilial("SL1")+PA1->PA1_NUM)
								RecLock("SL1",.F.)
								SL1->L1_STATUS := "D"
								MsUnlock()
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
		Next _nX
		If _nVlrSinal > 0
		   //Se for Devolucao Total, deve mostrar a tela de sangria para dar saida do valor do
		   //sinal do servico. O padrao gera a saida no SE5 sem considerar o sinal.
		   If lTotal
              xNumCaixa()
              _cDescForma  := Posicione("SX5",1,xFilial("SX5")+"24"+_cSimbMoeda,"X5Descri()")
	          Kx261Sang(_nVlrSinal,.F.,SA6->A6_COD,SA6->A6_AGENCIA,,,_cSimbMoeda,_cDescForma,Space(6),;
	                      CriaVar("X5_DESCRI"),dDatabase)		
	       EndIf               
		   //"Foi registrada a devolucao de "###" (valor do sinal)" 								
		   MsgInfo(STR0007+GetMV("MV_SIMB1")+Transform(_nVlrSinal,PesqPict("SE1","E1_VALOR")) + STR0008 )
		EndIf		
	EndIf
EndIf
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Guatemala - Se houve Devolucao ou Troca, envia	³
//³um e-mail para o escritorio central.  	         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "GUA"  .And. (lParcial .or. lTotal .Or. lTroca)  //Devolucao ou troca
   //Verifica se e venda conta corrente
   If SL1->L1_CORRENT = "S"
	   msgAlert(OemToAnsi(STR0009)+Alltrim(GetMv("MV_SIMB1"))+" "+Transform(SL1->L1_VLRTOT,PesqPict("SL1","L1_VLRTOT"))+;
	   OemToansi(STR0010)) //
   Endif   
Endif

RestArea(aArea)

If lKLOJA020
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³o ponto de entrada de customizacoes de erp sera	³
   //³ executado. 												³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  KLOJA020()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Lj020GeraSE5  ³ Autor ³ Fernando Machima ³ Data ³ 02.10.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera Mov. Bancario para o sinal                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Lj020GeraSE5(_nValorDev) 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 := Lj020GeraSE5()  								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KEXF650(KRMS)    										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj020GeraSE5(_nValorDev,_cCliente,_cLoja)
        
RecLock("SE5",.T.)
Replace E5_FILIAL  	With xFilial("SE5")
Replace E5_DATA	 	With dDataBase
Replace E5_CLIFOR  	With _cCliente
Replace E5_LOJA	 	With _cLoja
Replace E5_AGENCIA 	With "."
Replace E5_TIPODOC 	With "LJ"
Replace E5_TIPO	 	With GetMv("MV_SIMB1")
Replace E5_VALOR	With _nValorDev
Replace E5_DTDIGIT 	With dDataBase
Replace E5_DTDISPO 	With SE5->E5_DATA
Replace E5_BANCO	With xNumCaixa()
Replace E5_CONTA	With "."
Replace E5_VENCTO  	With dDataBase
Replace E5_RECPAG  	With "P"
Replace E5_MOTBX	With "NOR"
Replace E5_BENEF	With Substr(cUsuario,7,15)
Replace E5_VLMOED2 	With _nValorDev
Replace E5_HISTOR  	With STR0005  //"DEVOLUCAO DO SINAL"
Replace E5_NATUREZ  With STR0006  //"DEVOLUCAO"
MsUnLock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza saldo do BANCO Caixa ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DTDISPO,SE5->E5_VALOR,"-")

Return .T.
