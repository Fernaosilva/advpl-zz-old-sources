#include "PROTHEUS.CH"
#include "GAVXFUN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GavGrpCli ³Autor  ³Alexandre B. Silva  ³ Data ³  04/11/04   º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºDesc.     ³Verifica se dois clientes pertencem ao mesmo grupo.         º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºUso       ³ GAV-Interno                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GavGrpCli( cCliNew, cCliBase )

Local lRet := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os valores default para os argumentos da função       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Default cCliNew	:= ""
Default cCliBase	:= ""

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se os dois clientes pertencem ao mesmo grupo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/ 
If (cCliNew!="") .and. (cCliBase!="") // Verifica se os parametros foram informados

	lRet := Posicione("SA1",1,xFilial("SA1")+cCliNew,"A1_GRPVEN") == Posicione("SA1",1,xFilial("SA1")+cCliBase,"A1_GRPVEN")
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GAVVLUDESPºAutor  ³Alexandre B. Silva  º Data ³  03/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para valorizacao de apontamento de despesas         º±±
±±º          ³ Chamado pelo gatilho do campo FSI->FSI_TIPOD e rotinas     º±±
±±º          ³ internas do SIGAGAV                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±± 
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºParametros³ cAssunto : Codigo do Assunto                               º±±
±±º          ³ cTipDesp : Codigo do Tipo de Despesa                       º±±
±±º          ³ nValDesp : Valor da Despesa para verificacao de faixas     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºRetorno   ³ aDespVal : [1] - Qtde. calculada                           º±±
±±º          ³            [2] - Valor unitário calculado                  º±±
±±º          ³            [3] - Valor unitário real (sem calculo de exc.) º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
// Parâmetro cContrato utilizado apenas na rotina de Exceção às despesas, quando não houver assunto

Function GAVVLUDESP(cAssunto,cTipDesp,nValDesp,dDtApon,cContrato,cMoedaDsp,aTaxas,cTipDoc)

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao das variáveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

Local aArea		:= BMKArea("FSC,FSB,FS1,FT1,FSG")
Local aDespVal	:= {0.00,0.00,0.00,''}
Local cCodExc	:= ""
Local cSeqExc	:= ""
Local nCompara	:= 0.00
Local nRecnoAux	:= 0
Local nVlrUnit	:= 0
Local nQtdDesp	:= 0
Local nTaxaConv	:= 0.00
Local nMoeda		:= 0
Local aCposChave	:= {	{'FSG->','FSG_CODIGO'},;
								{'SA1->','A1_GRPVEN'},;
								{'SA1->','A1_COD'},;
								{'SA1->','A1_LOJA'},;
								{'FSC->','FSC_CODIGO'},;
								{'FSB->','FSB_CODIGO'} }
Local cChaveFT1	:= ''
Local nAux		:= 0
Local nDecimais := TamSX3('FSI_VLRUNI')[2]
                    
Default dDtApon	:= dDataBase
Default cContrato	:= ""
Default cMoedaDsp := "1"
Default aTaxas		:= {0,0,0,0,0} // Array de Taxas de conversao, por default utiliza a do contrato ou a do dia do apontamento
Default cTipDoc	:= "" 

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posicionamento de índices³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

SA1->(DbSetOrder(1))
FT1->(DbOrderNickName("FT1_VALORI"))
FS1->(DbOrderNickName("FS1_CODIGO"))
FSG->(DbOrderNickName("FSG_CODIGO"))
FSB->(DbOrderNickName("FSB_CONTRA"))

If Empty(cContrato)

	If (nRecnoAux := GavRecAssu(cAssunto,dDtApon)[1]) > 0

		FSB->(DbGoTo(nRecnoAux))
		cContrato := FSB->FSB_CONTRA
		
	Else
	
		cContrato := "" //Limpa contrato para nao entrar na valorizacao

	EndIf
	
EndIf

// Verifica se o contrato e valido na data
If !Empty(cContrato) .And. (nRecnoAux := GavContrato(cContrato,dDtApon)) > 0

	// Recupera valor unitario da despesa e calcula quantidade
	FSG->(DbSeek(xFilial("FSG")+cTipDesp))
	nVlrUnit := FSG->FSG_VLRUNI

	//Posiciona contrato
	FSC->(DbGoTo(nRecnoAux))

	//Posiciona assunto
	FSB->(DbSeek(xFilial('FSB')+cContrato+cAssunto))

	//Posiciona cliente
	SA1->(DbSeek(xFilial('SA1')+FSC->FSC_CODCLI+FSC->FSC_LOJA))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o cliente possuir taxa contratada, e nao for passada a taxa de conversao, utiliza³
	//³a do contrato
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aDespVal[4] := FSC->FSC_MOEDDE

	If FSC->FSC_MOEDDE != cMoedaDsp

		If FSC->FSC_MOEDDE != '1' .And. cMoedaDsp != '1'
		
			nValDesp := xMoeda(nValDesp,Val(cMoedaDsp),1,dDtApon,nDecimais)
			nVlrUnit := xMoeda(nVlrUnit,Val(cMoedaDsp),1,dDtApon,nDecimais)
			nMoeda := 1

		Else
		
			nMoeda := Val(cMoedaDsp)
		
		EndIf
		
		nTaxaConv := If(!Empty(aTaxas[Val(FSC->FSC_MOEDDE)]),aTaxas[Val(FSC->FSC_MOEDDE)],FSC->FSC_TXDESP)

		nValDesp := xMoeda(nValDesp,nMoeda,Val(FSC->FSC_MOEDDE),dDtApon,nDecimais,nTaxaConv,nTaxaConv)
		nVlrUnit := xMoeda(nVlrUnit,nMoeda,Val(FSC->FSC_MOEDDE),dDtApon,nDecimais,nTaxaConv,nTaxaConv)

	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³No lancamento de despesas taxa podera ser incluida somente para o tipo 	³
	//³REQUISICAO                            				                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If cTipDoc=="1" //Requisicao
		nQtdDesp		:= (nValDesp+ROUND(nValDesp*FSG->FSG_TXADM/100,2)) / nVlrUnit
	Else
		//nQtdDesp		:= nValDesp / nVlrUnit		
		nQtdDesp		:= (nValDesp+ROUND(nValDesp*FSG->FSG_TXADM/100,2)) / nVlrUnit
	EndIf	
	aDespVal[1] := nQtdDesp
	aDespVal[3] := nVlrUnit // Valor unitario real fica com o valor total passado

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz a pesquisa de exceções com tipo de despesa
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//Seto ponteiro de campos para o ultimo elemento do array
	nAux := Len(aCposChave)
	
	While nAux > 0 // Enquanto houver combinacoes de campos para procurar
	
		cChaveFT1 := xFilial('FT1') //Inicializo a chave com a filial
		
		//Processo o array de campos
		aEval(aCposChave, { | _aCpo, _nInd | ;
									cChaveFT1 += If(_nInd > nAux,; // Se o campo ja foi utilizado em pesquisa
															Space(TamSX3(_aCpo[2])[1]),; //Utilizo espacos
															&(_aCpo[1]+_aCpo[2])) } ) // Senao, utilizo o proprio campo
															
		If FT1->(DbSeek(cChaveFT1)) // Procuro a chave

			cCodExc	:= FT1->FT1_CODIGO // Retorna código da excecao à despesa
			nCompara := If(FT1->FT1_TIPOFX=="1",nQtdDesp,nValDesp) // comparacao por quantidade ou valor
			
			Exit // Saio do loop de busca de excecoes
			
		EndIf
		
		nAux-- //Atualizo ponteiro dos campos utilizados pelo seek

	EndDo
	
	If Empty(cCodExc) // Nao encontrou excecao com tipo de despesa

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faz a pesquisa de exceções sem tipo de despesa
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		//Seto ponteiro de campos para o ultimo elemento do array
		nAux := Len(aCposChave)
		
		While nAux > 0 // Enquanto houver combinacoes de campos para procurar
		
			cChaveFT1 := xFilial('FT1') //Inicializo a chave com a filial
			
			//Processo o array de campos
			aEval(aCposChave, { | _aCpo, _nInd | ;
										cChaveFT1 += If(_nInd > nAux .Or. _nInd == 1,; // Se o campo ja foi utilizado em pesquisa ou se for tipo de despesa
																Space(TamSX3(_aCpo[2])[1]),; //Utilizo espacos
																&(_aCpo[1]+_aCpo[2])) } ) // Senao, utilizo o proprio campo
																
			If FT1->(DbSeek(cChaveFT1)) // Procuro a chave
	
				cCodExc	:= FT1->FT1_CODIGO // Retorna código da excecao à despesa
				nCompara := If(FT1->FT1_TIPOFX=="1",nQtdDesp,nValDesp) // comparacao por quantidade ou valor
				
				Exit // Saio do loop de busca de excecoes
				
			EndIf
			
			nAux-- //Atualizo ponteiro dos campos utilizados pelo seek
	
		EndDo
		
	EndIf

	If !Empty(cCodExc) // Existe excecao
	
		FT1->(DbOrderNickName("FT1_CODIGO"))
		FT1->(DbSeek(xFilial("FT1")+cCodExc))
		
		// Procura por versão da exceção válida na data
		While !FT1->(Eof()) .and. FT1->FT1_FILIAL+FT1->FT1_CODIGO == xFilial("FT1")+cCodExc
		
			If FT1->FT1_VIGINI <= dDtApon
			
				cSeqExc := FT1->FT1_SEQUEN
				
				Exit
				
			EndIf
			
			FT1->(DbSkip())
			
		EndDo
	
		FS1->(DbSeek(xFilial("FS1")+cCodExc+cSeqExc))
		
		While !FS1->(Eof()) .and. FS1->FS1_FILIAL + FS1->FS1_CODIGO + FS1->FS1_SEQUEN == ;
									xFilial("FS1")+cCodExc+cSeqExc // Varre faixas de valores
			
        	If FS1->FS1_VLINI <= nCompara .and. nCompara <= FS1->FS1_VLFIM // Valor na Faixa
         
				If !Empty((nAux := FS1->FS1_VLRCOB)) // Tem valor total a ser cobrado
				
					If aDespVal[4] != '1' // Moeda do contrato diferente da moeda forte
				
						nTaxaConv := If(!Empty(aTaxas[Val(aDespVal[4])]),aTaxas[Val(aDespVal[4])],FSC->FSC_TXDESP)

						nAux := xMoeda(nAux,1,Val(aDespVal[4]),dDtApon,nDecimais,nTaxaConv,nTaxaConv)
						
					EndIf

					aDespVal[2] := nAux / nQtdDesp // Iguala valor unitario ao valor total
					
				Else // Percentual a ser aplicado
				
					aDespVal[2] := Round(nVlrUnit * FS1->FS1_PERCAP / 100,TamSX3('FSI_VLRUNI')[2]) // Calcula valor unitario

				EndIf

        		Exit // Sai do While
         	
        	EndIf
         
        	FS1->(DbSkip())
         
  		EndDo
   	
  	Else // Não existe excecao, traz valor unitário passado como parâmetro

		aDespVal[1] := nQtdDesp
		aDespVal[2] := nVlrUnit // Valor unitário
		aDespVal[3] := aDespVal[2] // Iguala valor real com valor unitario

	EndIf
	
EndIf			

BMKArea(aArea)

Return aDespVal

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GAVVLUEVCOºAutor  ³Alexandre B. Silva  º Data ³  09/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para valorizacao de apontamento de eventos          º±±
±±º          ³ Chamado pelo gatilho do campo FSR->FSR_TIPEVC              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±± 
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºParametros³ ExpC1: Codigo do Tipo de Evento                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºRetorno   ³ ExpA1: Array: Posicção 1: Valor do Evento                  º±±
±±º          ³               Posicção 2: .T. se houver exceção com valor  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GAVVLUEVCO(cTipEvCo, cContra, cAssunto)

Local aArea		:= GetArea()
Local aAreaFSQ := FSQ->(GetArea())
Local aAreaFTQ	:= FTQ->(GetArea())
Local aRet		:= {0.00,.F.}

Default cTipEvCo	:= ""
Default cContra	:= Space(TamSX3("FTQ_CONTRA")[1])
Default cAssunto	:= Space(TamSX3("FTQ_ASSUNT")[1])
                                
FSQ->(DbOrderNickName("FSQ_CODIGO"))
If FSQ->(DbSeek(xFilial("FSQ")+cTipEvCo))

	aRet[1]	:= FSQ->FSQ_VALOR
   
	FTQ->(DbOrderNickName("FTQ_CODEVC"))
	
	If FTQ->(DbSeek(xFilial("FTQ")+cTipEvCo+cContra+cAssunto)) .or. ;
		FTQ->(DbSeek(xFilial("FTQ")+cTipEvCo+cContra+Space(TamSX3("FTQ_ASSUNT")[1])))
	
		aRet[2] := .T.
		aRet[1] := If(!Empty(FTQ->FTQ_VLRCOB),FTQ->FTQ_VLRCOB,aRet[1]*FTQ->FTQ_PERCAP/100)
				
	EndIf

EndIf

RestArea(aAreaFTQ)
RestArea(aAreaFSQ)
RestArea(aArea)

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GAVPOSCLI ºAutor  ³Ricardo C Mattos    º Data ³  04/01/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao especifica para posicionamento no SA1.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±± 
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºParametros³ ExpC1: Codigo do Cliente                                   º±±
±±º          ³ ExpC2: Loja do cliente                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºRetorno   ³ ExpL1: Valor lógico se obteve sucesso no poscionamento     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºManutencao³                                                            º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVPOSCLI( cCod, cLoja )

Local lRet

lRet := SA1->( Dbseek( xFilial( "SA1" ) + cCod + cLoja ) )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GavCTabHon ºAutor  ³Julio Cesar         º Data ³  07/01/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pesquisa a tabela de precos de honarios e retorna o valor   º±± 
±±º          ³ unitario, para valorizacao do apontamento.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAV-Interno                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros:
*/
Function GavCTabHon(cAssunt, dDtaVig, cTimek, cLocali, cAreaPr, cClasse, aTaxas, dDataFSL)

Local cTab      := ""                            
Local aArea		:= BMKArea("FSA,FSB,FSC,FS3,FSO,FT3")
Local nDec      := 0 
Local cMoedaTab := ""
Local cMoedaCont:= ""
Local cCateg    := ""    
Local aRet      := {}
Local cErro     := ""
Local cCodExc	:= ""
Local cSeqExc	:= ""
Local nVlUni 	:= 0
Local nVlUReal	:= 0
Local nTaxaConv := 0.00
Local nMoeda 	:= 0
Local aCodExc	:= {}
Local nLoop		:= 0
Local nVlUniTab := 0
Local nVlReaTab := 0
Local nTxSM2	:= 0 

Default dDtaVig := CToD( ' ' )
Default cTimek  := Space( TamSx3("FSA_CODIGO")[1] )
Default cLocali := Space( TamSx3("FSB_LOCAL")[1] )
Default cAreaPr := Space( TamSx3("FS3_AREAPR")[1] )                    
Default cClasse := "1" // Interno
Default aTaxas	:= { 0,0,0,0,0 } // Array com todas as taxas de moedas zeradas
Default dDataFSL := CToD( ' ' )

FSA->(DbOrderNickName("FSA_CODIGO"))
If FSA->(MsSeek(xFilial("FSA")+cTimek+Space( TamSx3("FSA_SEQ")[1] )))

	If DToS(dDtaVig) >= DToS(FSA->FSA_VIGINI) .And. ( ( DToS(dDtaVig) <= DToS(FSA->FSA_VIGFIN) ) .Or. Empty(FSA->FSA_VIGFIN) )

		cCateg := FSA->FSA_CATEG
		cClasse := FSA->FSA_CLASSE

	Else    

		FSA->(DbSkip())
		While !FSA->(Eof()) .And. (FSA->FSA_CODIGO == cTimek)
		
			If ( DToS(dDtaVig) >= DToS(FSA->FSA_VIGINI) ) .And. ( DToS(dDtaVig) <= DToS(FSA->FSA_VIGFIN) )
			
				cCateg := FSA->FSA_CATEG
				cClasse := FSA->FSA_CLASSE
				Exit
				
			EndIf
		
			FSA->(dbSkip())
		
		EndDo

	EndIf

EndIf               

FSB->(DbGoTo(GavRecAssu(cAssunt,dDtaVig)[1]))

// Caso nao tenha sido informado o local utiliza o do assunto
If Empty(cLocali)
	cLocali := FSB->FSB_LOCAL
EndIf	

// Caso nao tenha sido informada a area de pratica utiliza a do assunto
If Empty(cAreaPr)
	cAreaPr := FSB->FSB_AREAPR
EndIf	

// Posicona no contrato referente ao assunto do apontamento
FSC->(DbGoto(GavContrat(FSB->FSB_CONTRA,dDtaVig)))
cTab   := FSC->FSC_TABHON
cMoedaCont	:= FSC->FSC_MOEDA

FSO->( DbOrderNickName("FSO_TABELA") )
If FSO->( MsSeek(xFilial("FSO")+cTab+cLocali) )
	cTab   := FSO->FSO_TABLOC	
EndIf

cMoedaTab 	:= Posicione("FSY", 1, xFilial("FSY")+cTab, "FSY_MOEDA")
nDec   		:= MsDecimais(Val(cMoedaTab))

FT3->(DbOrderNickName("FT3_CONTRA"))
FS3->(DbOrderNickName("FS3_CODIGO"))

// Verifica excecao pelo contrato e assunto
If FT3->(MsSeek(xFilial("FT3")+FSC->FSC_CODIGO+cAssunt))

	// Percorre todas as excecoes do contrato/assunto
	While !FT3->(Eof()) ;
			.And. FT3->FT3_FILIAL == xFilial("FT3") ;
			.And. FT3->FT3_CONTRA == FSC->FSC_CODIGO ;
			.And. FT3->FT3_ASSUNT == cAssunt
			
	   If aScan(aCodExc,FT3->FT3_CODIGO) == 0
			aAdd(aCodExc,FT3->FT3_CODIGO)
		EndIf
		
		FT3->(DbSkip())
		
	EndDo
	
EndIf

// Verifica excecao somente por contrato	
If FT3->(MsSeek(xFilial("FT3")+FSC->FSC_CODIGO+Space(TamSX3("FSB_CODIGO")[1])))

	// Percorre todas as excecoes do contrato
	While !FT3->(Eof()) ;
			.And. FT3->FT3_FILIAL == xFilial("FT3") ;
			.And. FT3->FT3_CONTRA == FSC->FSC_CODIGO ;
			.And. FT3->FT3_ASSUNT == Space(TamSX3("FSB_CODIGO")[1])
			
	   If aScan(aCodExc,FT3->FT3_CODIGO) == 0
			aAdd(aCodExc,FT3->FT3_CODIGO)
		EndIf
		
		FT3->(DbSkip())
		
	EndDo
	
EndIf

If Len(aCodExc) > 0 // Possui uma ou mais excecoes?

	FT3->(DbOrderNickName("FT3_CODIGO"))

	// Percorre excecoes
	For nLoop := 1 To Len(aCodExc)
	
		FT3->(DbSeek(xFilial("FT3")+aCodExc[nLoop]))
		
		While !FT3->(Eof()) .and. FT3->FT3_FILIAL+FT3->FT3_CODIGO == xFilial("FT3")+aCodExc[nLoop]
	
			// Valida data do apontamento com periodo da versao
			If FT3->FT3_VIGINI <= dDtaVig .And. ( Empty(FT3->FT3_VIGFIN) .Or. FT3->FT3_VIGFIN >= dDtaVig)
			
				cCodExc	:= FT3->FT3_CODIGO
				cSeqExc	:= FT3->FT3_SEQUEN
				
				Exit
				
			EndIf
		
			FT3->(DbSkip())
		
		EndDo
		
		// Verifica se ja encontrou a excecao correta
		If !Empty(cCodExc)
			Exit
		EndIf
		
	Next nLoop

EndIf

If !Empty(cCodExc)

	//pesquisa Excecao com chave = contrato + categoria em branco + area de pratica em branco + timekeeper
	If FS3->(MsSeek(xFilial("FS3")+cCodExc+cSeqExc+cClasse+Space( TamSx3("FS3_CATEG")[1] )+Space( TamSx3("FS3_AREAPR")[1] )+cTimek))
	
		If FS3->FS3_VLRCOB > 0
	
			nVlUni := FS3->FS3_VLRCOB
			// Carrega valor real
			nVlUReal	:= GAVPTabFSY(cAssunt, FSC->FSC_CODIGO, dDtaVig, cTab, cClasse, cAreaPr, cCateg)[1]
	
		Else
	
			aRet   := GAVPTabFSY(cAssunt, FSC->FSC_CODIGO, dDtaVig, cTab, cClasse, cAreaPr, cCateg)
			nVlUni := aRet[1]
			cErro  := aRet[2]		
			nVlUReal := aRet[1]
	
			If nVlUni > 0
				nVlUni := Round(nVlUni * FS3->FS3_PERC / 100, nDec)
			EndIf
	
		EndIf	
		//pesquisa Excecao com chave = contrato + categoria + area de pratica
	ElseIf FS3->(MsSeek(xFilial("FS3")+cCodExc+cSeqExc+cClasse+cCateg+cAreaPr)) 
	
		If FS3->FS3_VLRCOB > 0
	
			nVlUni := FS3->FS3_VLRCOB
			// Carrega valor real
			nVlUReal	:= GAVPTabFSY(cAssunt, FSC->FSC_CODIGO, dDtaVig, cTab, cClasse, cAreaPr, cCateg)[1]
	
		Else
	
			aRet   := GAVPTabFSY(cAssunt, FSC->FSC_CODIGO, dDtaVig, cTab, cClasse, cAreaPr, cCateg)
			nVlUni := aRet[1]
			cErro  := aRet[2]
			nVlUReal := aRet[1]
	
			If nVlUni > 0
				nVlUni := Round(nVlUni * FS3->FS3_PERC / 100, nDec)
			EndIf
	
		EndIf	
		//pesquisa Excecao com chave = contrato + categoria + area de pratica em branco
	ElseIf FS3->(MsSeek(xFilial("FS3")+cCodExc+cSeqExc+cClasse+cCateg+Space( TamSx3("FS3_AREAPR")[1] )))
	
		If FS3->FS3_VLRCOB > 0
	
			nVlUni := FS3->FS3_VLRCOB
			// Carrega valor real
			nVlUReal	:= GAVPTabFSY(cAssunt, FSC->FSC_CODIGO, dDtaVig, cTab, cClasse, cAreaPr, cCateg)[1]
	
		Else
	
			aRet   := GAVPTabFSY(cAssunt, FSC->FSC_CODIGO, dDtaVig, cTab, cClasse, cAreaPr, cCateg)
			nVlUni := aRet[1]
			cErro  := aRet[2]
			nVlUReal := aRet[1]
	
			If nVlUni > 0
				nVlUni := Round(nVlUni * FS3->FS3_PERC / 100, nDec)
			EndIf
	
		EndIf	
		//pesquisa Excecao com chave = contrato + categoria "ALL "
	ElseIf FS3->(MsSeek(xFilial("FS3")+cCodExc+cSeqExc+cClasse+"ALL"+Space( TamSx3("FS3_CATEG")[1] - 3 )))
	
		If FS3->FS3_VLRCOB > 0
	
			nVlUni := FS3->FS3_VLRCOB
			// Carrega valor real
			nVlUReal	:= GAVPTabFSY(cAssunt, FSC->FSC_CODIGO, dDtaVig, cTab, cClasse, cAreaPr, cCateg)[1]
	
		Else
	
			aRet   := GAVPTabFSY(cAssunt, FSC->FSC_CODIGO, dDtaVig, cTab, cClasse, cAreaPr, cCateg)
			nVlUni := aRet[1]
			cErro  := aRet[2]
			nVlUReal := aRet[1]
	
			If nVlUni > 0
				nVlUni := Round(nVlUni * FS3->FS3_PERC / 100, nDec)
			EndIf
	
		EndIf
		
	EndIf

	If FSC->FSC_MOEDA == "2"
		
		DbSelectArea("SM2")
		DbSetOrder(1)
		If DbSeek(dDataFSL) 
		                  
	        nTxSM2 := SM2->M2_MOEDA2
	 		nVlUni := FS3->FS3_VLRCOB/nTxSM2
        
        EndIf

     EndIf
     
EndIf

nVlUniTab := nVlUni
nVlReaTab := nVlUReal

If nVlUni == 0 .and. Empty(cErro) // Não encontrou nenhuma exceção

	aRet   := GAVPTabFSY(cAssunt, FSC->FSC_CODIGO, dDtaVig, cTab, cClasse, cAreaPr, cCateg)

	nVlUni := aRet[1]
	cErro  := aRet[2]
	nVlUReal := aRet[1]
	
	nVlUniTab := nVlUni
	nVlReaTab := nVlUReal

	If cMoedaCont != cMoedaTab // Moeda do contrato diferente da moeda da tabela
	
		If cMoedaCont != '1' .And. cMoedaTab != '1' // Não tem moeda forte, traz primeiro para depois fazer a conversao
		
			nVlUni := xMoeda(nVlUni,Val(cMoedaTab),1,dDtaVig)
			nVlUReal := xMoeda(nVlUReal,Val(cMoedaTab),1,dDtaVig)
			nMoeda := 1
			
		Else
		
			nMoeda := Val(cMoedaTab)
		
		EndIf
		
		nTaxaConv := If(!Empty(aTaxas[Val(cMoedaCont)]),aTaxas[Val(cMoedaCont)],FSC->FSC_TXCONT)

		nVlUni	:= xMoeda(nVlUni,nMoeda,Val(cMoedaCont),dDtaVig,,nTaxaConv,nTaxaConv)
		nVlUReal := xMoeda(nVlUReal,nMoeda,Val(cMoedaCont),dDtaVig,,nTaxaConv,nTaxaConv)
		
	EndIf
	
EndIf

// Restaura area original
BMKArea(aArea)

Return( { nVlUni, cErro, nVlUReal, cMoedaCont, cMoedaTab, nVlUniTab, nVlReaTab } )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVPTabFSY ºAutor  ³Julio Cesar         º Data ³  07/01/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pesquisa o cabecalho da tabela de preco de honorarios no    º±± 
±±º          ³ arquivo FSY.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAV-Interno                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros:
*/
Static Function GAVPTabFSY(cAssunt, cContrato, dDtaVig, cTab, cClasse, cAreaPr, cCateg)

Local lAchFSY   	:= .F.        
Local aArea		 	:= BMKArea("FSY")
Local nVlUni    	:= 0
Local aRet      	:= {}
Local cErro     	:= ""
Local cVersao		:= ""

FSY->(DbOrderNickName("FSY_TABELA"))
If !FSY->(MsSeek( xFilial("FSY")+cTab+Space( TamSx3("FSY_CODIGO")[1] ) ) )

	cErro := "001"+"        "+cTab+"    "+cAssunt+"  "+cContrato+" "+DToC(dDtaVig)+"        "+cAreaPr+"             "+cCateg
	nVlUni := 0

Else

	If (FSY->FSY_VIGINI <= dDtaVig) .And. ( (FSY->FSY_VIGFIN >= dDtaVig) .Or. Empty(FSY->FSY_VIGFIN) )
		// A data de apontamento sendo maior ou igual a datas inicial de vigencia
		//		disponibiliza o codigo de relacionamento entre cabecalho e item
//		dDtaVig := FSY->FSY_VIGINI
		cVersao := FSY->FSY_CODIGO
		lAchFSY := .T.

	Else                           

		FSY->(DbSkip())
		
		While !FSY->(Eof()) .And. FSY->FSY_FILIAL+FSY->FSY_TABELA == xFilial("FSY")+cTab

			If (FSY->FSY_VIGINI <= dDtaVig) .And. (FSY->FSY_VIGFIN >= dDtaVig)

//				dDtaVig := FSY->FSY_VIGINI
				cVersao := FSY->FSY_CODIGO
				lAchFSY := .T.
				Exit

			EndIf
			FSY->(DbSkip())

		End

	EndIf		

	If !lAchFSY          
	
		cErro := "002"+"        "+cTab+"    "+cAssunt+"  "+cContrato+" "+DToC(dDtaVig)+"        "+cAreaPr+"             "+cCateg
		nVlUni := 0

	Else

		aRet := GAVPTabFSZ(cAssunt, cContrato, dDtaVig, cTab, cClasse, cAreaPr, cCateg, cVersao)
		nVlUni := aRet[1]
		cErro  := aRet[2]		

	EndIf	

EndIf           
// Restaura area original
BMKArea(aArea)

Return( {nVlUni, cErro} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVPTabFSZ ºAutor  ³Julio Cesar         º Data ³  07/01/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pesquisa os itens da tabela de preco de honorarios no       º±± 
±±º          ³ arquivo FSZ.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAV-Interno                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros:
*/
Static Function GAVPTabFSZ(cAssunt, cContrato, dDtaVig, cTab, cClasse, cAreaPr, cCateg, cVersao)

Local aArea			:= BMKArea("FSZ")
Local nVlUni   	:= 0
Local cErro    	:= ""

// Funcao para verificar os itens da tabela de honorarios.
FSZ->(DbOrderNickName("FSZ_TABELA"))
//If FSZ->(MsSeek(xFilial("FSZ")+cTab+Space( TamSx3("FSZ_CODIGO")[1] )+cClasse+cCateg+cAreaPr))
If FSZ->(MsSeek(xFilial("FSZ")+cTab+cVersao+cClasse+cCateg+cAreaPr))

	nVlUni := FSZ->FSZ_VLRUNI

//ElseIf FSZ->(MsSeek(xFilial("FSZ")+cTab+Space( TamSx3("FSZ_CODIGO")[1] )+cClasse+cCateg+Space( TamSx3("FSZ_AREAPR")[1] )))
ElseIf FSZ->(MsSeek(xFilial("FSZ")+cTab+cVersao+cClasse+cCateg+Space( TamSx3("FSZ_AREAPR")[1] )))

	nVlUni := FSZ->FSZ_VLRUNI

Else

	cErro := "003"+"        "+cTab+"    "+cAssunt+"  "+cContrato+" "+DToC(dDtaVig)+"        "+cAreaPr+"             "+cCateg
	nVlUni := 0

EndIf
// Restaura area original
BMKArea(aArea)

Return( {nVlUni, cErro} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GAVCalcImpºAutor  ³Alexandre B. Silva  º Data ³  17/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Calcula impostos sobre um valor                             º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAV-Interno                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros: nValBase -> valor base para cálculo
				cNaturez -> Natureza padrão
				cCliente -> Codigo do cliente
				cLoja    -> Loja do cliente
				dVencto  -> Data de Vencto.
*/

Function GAVCALCIMP (nValBase, cNaturez, cCliente, cLoja, dVencto)

Local aImpostos := array(6)
Local dVencReal := cTod("  /  /  ")

DEFAULT cCliente	:= ""
DEFAULT cLoja		:= ""
DEFAULT dVencto	:= cTod("  /  /  ")

Private lF040Auto := .F.
Private lAltera 	:= .F.
Private nIndexSE1	:= ""
Private cIndexSE1	:= ""
PRIVATE aDadosRet := Array(6)
PRIVATE nVlRetPis	:= 0
PRIVATE nVlRetCof := 0
PRIVATE nVlRetCsl	:= 0
PRIVATE nVlRetIRF := 0
PRIVATE nVlOriCof := 0
PRIVATE nVlOriCsl	:= 0
PRIVATE nVlOriPis := 0

If !Empty(dVencto)

	dVencReal := DataValida(dVencto)
	
EndIf

RegToMemory("SE1",.T.,,.T.) // Cria variáveis do SE1 para chamada da rotina padrão

   // Faz a carga de valores para a chamada
	
	SED->(DbSetOrder(1))
	SED->(DbSeek(xFilial("SED")+cNaturez))

	M->E1_NATUREZ	:= cNaturez
	M->E1_MULTNAT	:= "2"                          	
	M->E1_VALOR		:= nValBase
	M->E1_IRRF		:= 0.00
	M->E1_ISS		:= 0.00
	M->E1_INSS		:= 0.00
	M->E1_CSLL		:= 0.00
	M->E1_PIS		:= 0.00
	M->E1_COFINS	:= 0.00
	M->E1_VENCTO	:= dVencto
	M->E1_VENCREA	:= dVencReal
	M->E1_CLIENTE	:= cCliente
	M->E1_LOJA		:= cLoja
		
	FA040Natur()      

	aImpostos[1] := M->E1_IRRF
	aImpostos[2] := M->E1_ISS	
	aImpostos[3] := M->E1_INSS
	aImpostos[4] := M->E1_CSLL
	aImpostos[5] := M->E1_PIS
	aImpostos[6] := M->E1_COFINS
		
Return aImpostos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GAVGrpUsu ºAutor  ³Ricardo Camargo     º Data ³  17/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Seta a consulta padrão para Grupo de Usuarios ou Usuarios   º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAV-Interno                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros cTipo -> 1=Grupo ou 2=Usuario (alfa)
*/                         
Function GAVGrpUsu( cTipo )
	                           
Local cRet

if ConPad1( NIL, NIL, NIL, If( cTipo=="1", "GAVGRP", "GAVUSU") )
	cRet := aCpoRet[ 1 ]
endif

Return cRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GAVRetUsu ºAutor  ³Ricardo Camargo     º Data ³  23/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o nome do usuário ou grupo de acordo com um ID      º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAV-Interno                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros cId  -> Codigo do usuario ou grupo
				-> .F. = Grupo / .T. = Usuario (default)
*/                         
Function GAVRetUsu( cId, lGrpUsu )

Local cRet 		:= ""

Default lGrpUsu	:= .T.

if ! empty( cId )
             
	//Verifica se existe o usuario/Grupo
	if PswSeek( cId, lGrpUsu )
	
		//Retorna o nome reduzido do usuario/grupo
		cRet := PswRet()[1][2]
		
	endif
	
endif

Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GavNCliAss³ Autor ³ Alexandre B. Silva    ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o nome do cliente do assunto da despesa             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GavNCliAss(cAssunto, nTpNome)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parâmetros : cAssunto -> código do assunto a ser pesquisado
             nTpNome -> [1] == Nome; [2] == Nome Reduzido
/*/
Function GavNCliAss(cAssunto,nTpNome)

Local cNomCli 	:= " "
Local aArea		:= GetArea()
Local aAreaFSB	:= FSB->(GetArea())
Local aAreaSA1	:= SA1->(GetArea())
Local nRecnoFSB	:= 0

Default cAssunto	:= ""
Default nTpNome 	:= 1 // O default é o nome completo

// Verifica existência do assunto
if (nRecnoFSB := GavRecAssu(cAssunto)[1]) > 0

	FSB->(DbGoto(nRecnoFSB))

	SA1->(DbSetOrder(1))
	                              
	// Busca nome do cliente
	if SA1->(DbSeek(xFilial("SA1")+FSB->FSB_CODCLI+FSB->FSB_LOJA))
	
		cNomCli := if(nTpNome==1,SA1->A1_NOME,SA1->A1_NREDUZ) // Retorna o nome completo ou o reduzido
		
	endif
	
endif

// Restaura áreas de trabalho
RestArea(aAreaSA1)
RestArea(aAreaFSB)
RestArea(aArea)

Return cNomCli

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GavIdiAss ³ Autor ³ Alexandre B. Silva    ³ Data ³ 28/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a descricao do idioma cadastrado no assunto         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GavIdiAss(cAssunto)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parâmetros : cAssunto -> código do assunto a ser pesquisado
/*/
Function GavIdiAss(cAssunto)

Local cDescIdi	:= ""
Local aAreas	:= BMKArea("FSB,FS2") // Salva áreas
Local nRecnoFSB := 0

Default cAssunto := ""

// Verifica existência do assunto
if (nRecnoFSB := GavRecAssu(cAssunto)[1]) > 0

	FSB->(DbGoto(nRecnoFSB))

	FS2->(DbOrderNickName("FS2_CODIGO"))
	                              
	// Busca nome do cliente
	if FS2->(DbSeek(xFilial("FS2")+FSB->FSB_LINGUA))
	
		cDescIdi :=  FS2->FS2_DESCRI
		
	endif
	
endif

BMKArea(aAreas) // Restaura áreas
                    
Return cDescIdi                  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GavIdioma ³ Autor ³ Alexandre B. Silva    ³ Data ³ 11/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a descricao da entidade no idioma selecionado       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GavIdioma (cEntidade, cCodEnt, cCodIdi, cAssunto)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parâmetros : cEntidade -> Alias da tabela (Ex.: FSQ (Eventos))
				 cCodEnt   -> Codigo do item da entidade
				 cCodIdi   -> Codigo do idioma, se não for informado, utilizara a sequencia 001 ou o idioma padrão.
				 cAssunto  -> Codigo do assunto para verificar o idioma utilizado pelo mesmo
/*/
Function GavIdioma (cEntidade, cCodEnt, cCodIdi, cAssunto)

Local cDescri 	:= ""
Local cChave 	:= ""
Local nRecnoFSB := 0
Local aArea		:= GetArea()
Local aAreaFT2	:= FT2->(GetArea())
Local aAreaFSB := FSB->(GetArea())

Default cEntidade := ""         
Default cCodEnt := ""                        
Default cCodIdi := GetNewPar("MV_GAVIDIP","")
Default cAssunto := ""                        

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for passado assunto, o idioma do mesmo sobrepoe o que foi passado como parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
If !Empty(cAssunto)

	If (nRecnoFSB := GavRecAssu(cAssunto)[1]) > 0

		FSB->(DbGoTo(nRecnoFSB))
	
		cCodIdi	:= FSB->FSB_LINGUA
		
	EndIf
	
EndIf

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a chave de acordo com sequencia ou codigo do idioma,³
//³obedecendo aos parametros informados.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
cChave := xFilial("FT2")+cEntidade+PadR(cCodEnt,TamSX3("FT2_CODENT")[1])+If(Empty(cCodIdi),"001",cCodIdi)

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona o índice de pesquisa obedecendo aos parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

FT2->(DbOrderNickName(If(Empty(cCodIdi),"FT2_ENTSEQ","FT2_ENTIDI")))

If FT2->(DbSeek(cChave))
	
	cDescri := FT2->FT2_DESCRI
	
EndIf


// Restaura áreas de trabalho
RestArea(aAreaFSB)
RestArea(aAreaFT2)
RestArea(aArea)

Return cDescri

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GavDescErrºAutor  ³Fernando Salvatori  º Data ³ 18/03/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime a descricao de erro retornado pela funcao GavCTabHonº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GavDescErr( cErro )
Local cRet   := ""
Local nPos   := 0
Local aErros := {{"001",STR0005},;//"Não existe cabelho para a tabela utilizada pelo apontamento"
				 {"002",STR0006},;//"Não existe tabela válida para a data do apontamento"
				 {"003",STR0007}}//"Não existe valor unitário para a categoria e/ou área de prática"

				 
If !Empty( cErro )
	nPos := aScan(aErros,{|x| x[1] == SubStr(cErro,1,3)} )
	
	If nPos > 0
		MsgStop(aErros[nPos][2],STR0008+aErros[nPos][1])//"Erro numero "
	EndIf
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GavDatMin ³ Autor ³ Alexandre B. Silva    ³ Data ³ 01/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a data de apontamentos de acordo com parametro       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GavDatMin(dDatApon)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parâmetros : dDatApon  -> Data a ser validada                      
/*/
Function GavDatMin(dDatApon)

Local lRet := .T.
Local dDatMin := SuperGetMV("MV_GAVDMIN",.F.,dDataBase)

	if dDatApon < dDatMin
	
		MsgStop(STR0009) // "Data do apontamento inferior à data mínima indicada nos parâmetros de sistema."
		lRet := .F.
	
	endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GavNomLoc ³ Autor ³ Alexandre B. Silva    ³ Data ³ 20/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o nome da localidade passado como parametro         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GavNomLoc(cLocal)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parâmetros : cLocal  -> Localidade a ser pesquisada
/*/                                                
Function GavNomLoc(cLocal)

Local cNomeLoc	:= " "
Local aArea		:= BMKArea("FSE")

Default cLocal := Space(TamSX3("FSE_CODIGO")[1])

FSE->(DbOrderNickName("FSE_CODIGO"))

if FSE->(DbSeek(xFilial("FSE")+cLocal))

	cNomeLoc := FSE->FSE_NOME
	
endif

BMKArea(aArea)

Return cNomeLoc

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GavMoedCon³ Autor ³ Alexandre B. Silva    ³ Data ³ 28/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a moeda e o valor convertido para o contrato        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GavMoedCon(cContrato,cAssunto,nValOri,dDataConv,cMoedaOri,lDesp)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parâmetros : 	cContrato -> código do contrato a ser pesquisado
					cAssunto -> código do assunto a ser pesquisado (mutuamente exclusivo com cContrato)
				 	nValOri	  -> Valor a ser convertido     
				 	dDataConv -> Data a ser utilizada na conversao
				 	cMoedaOri -> Moeda original a ser convertida (default = moeda forte)
				 	lDesp		-> Indica se e valor de despesas
/*/                                                          
Function GavMoedCon(cContrato,cAssunto,nValOri,dDataConv,cMoedaOri,lDesp)

Local nValMoeda := 0.00
Local aAreas	 := BMKArea("FSC,FSB") // Guarda área
Local nRecFSC	 := 0

Local aRet		:= { ' ',0.00}

Default cContrato := ""                
Default cAssunto	:= ""        
Default nValOri	:= 0.00                                 
Default dDataConv	:= dDataBase
Default cMoedaOri	:= "1"
Default lDesp		:= .F.

If Empty(cContrato)

	cContrato := GAVRecAssu(cAssunto,dDataConv,"FSB_CONTRA")[2]
	
EndIf

If (nRecFSC := GavContrato(cContrato,dDataConv)) > 0

	FSC->(DbGoTo(nRecFSC))

	nValMoeda := xMoeda(nValOri,Val(cMoedaOri),Val(If(lDesp,FSC->FSC_MOEDDE,FSC->FSC_MOEDA)),dDataConv)
	
	aRet[1] := If(lDesp,FSC->FSC_MOEDDE,FSC->FSC_MOEDA)
	aRet[2] := nValMoeda
	
endif

BMKArea(aAreas) // Restaura áreas

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GavStatAss³ Autor ³ Alexandre B. Silva    ³ Data ³ 11/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o status do assunto na data passada por parametro   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GavStatAss(cContrato,cAssunto,dStatus)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parâmetros : 	cContrato -> Codigo do contrato ao qual pertence o assunto
					cAssunto	-> Codigo do assunto a ser consultado
				 	dStatus   -> Data a ser utilizada na verificacao do status (Se não for informada, usa data base do sistema)
Retorno		: aStatus  -> Array com dois elementos :
					[1] -> Status do assunto na data ('0' para assunto criado após a data ou não cadastrado)
					[2] -> Flag de encerramento (1 - Permite reabertura, 2 - Não permite)
/*/                                                                    
Function GavStatAss(cContrato,cAssunto,dStatus)

Local aStatus 	:= {'0','1'} // Por padrão, não existente e permite reabertura
Local aArea		:= BMKArea("FSB,FTB")

Default cContrato	:= ""
Default cAssunto 	:= ""
Default dStatus	:= dDataBase

FSB->(DbOrderNickName("FSB_CONTRA"))
FTB->(DbOrderNickName("FTB_ASSUNT"))

// Faz a pesquisa do assunto e verifica se Data de pesquisa foi após a abertura do assunto
If FSB->(DbSeek(xFilial("FSB")+cContrato+cAssunto)) .and. FSB->FSB_DLIMAP <= dStatus 

	FTB->(DbSeek(xFilial("FTB")+cContrato+cAssunto+DtoS(dStatus),.T.)) // Faz pesquisa no arquivo de status, com softseek
	
	If FTB->(Eof()) .or. FTB->FTB_CONTRA+FTB->FTB_ASSUNT != cContrato+cAssunto // Final de arquivo ou outro assunto
	
		FTB->(DbSkip(-1)) // Registro anterior
		
		If FTB->(Bof()) .or. FTB->FTB_CONTRA+FTB->FTB_ASSUNT != cContrato+cAssunto // Não existe controle de status para o assunto
		
			aStatus[1] 	:= FSB->FSB_STATUS // Retorna status do assunto
				
		Else // Encontrou controle de status na segunda tentativa
		
			aStatus[1] 	:= If(FTB->FTB_DTSTAT <= dStatus,FTB->FTB_STNOVO,FTB->FTB_STANTE)  // Retorna status do controle
			aStatus[2]	:= If(FTB->FTB_DTSTAT <= dStatus,FTB->FTB_REABRE,"1")  // Retorna condição de reabertura
			
		EndIf
		
	Else // Encontrou controle de status na primeira tentativa
	
		aStatus[1] 	:= If(FTB->FTB_DTSTAT <= dStatus,FTB->FTB_STNOVO,FTB->FTB_STANTE) // Retorna status do controle
		aStatus[2]	:= If(FTB->FTB_DTSTAT <= dStatus,FTB->FTB_REABRE,"1")  // Retorna condição de reabertura	
				
	EndIf
                                    
Endif                                

BMKArea(aArea) // Restaura áreas de trabalho

Return aStatus

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GavContratºAutor  ³Fernando Salvatori  º Data ³ 01/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o registro do contrato que estiver dentro da       º±±
±±º          ³ vigencia, informado nos parametros abaixo.                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ GavContrato(ExpC1,ExpD2)                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 - Codigo do Contrato                                 º±±
±±º          ³ ExpD2 - Data de vigencia do contrato                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ nRet - Recno() do arquivo FSC                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/         
Function GavContrato( cContrato, dDataVig )
Local nRet     := 0  					//Recno a ser devolvido
Local aArea    := GetArea() 			//Area do sistema
Local aAreaFSC := FSC->( GetArea() ) 	//Area do arquivo FSC
Local cWhile   := ""  					//Var. Cache para melhor desempenho

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciono arquivo de contratos                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("FSC")
FSC->(dbOrderNickName("FSC_CODIGO"))
If FSC->(dbSeek( cWhile := xFilial("FSC") + cContrato ))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Percorro todos os contratos e verifico se esta dentro da vigencia.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do While !FSC->(Eof()) .And. cWhile == FSC->FSC_FILIAL + FSC->FSC_CODIGO
	
		If dDataVig >= FSC->FSC_DTVERS
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se estiver com a sequencia vazia, o mesmo é valido.                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If Empty( FSC->FSC_SEQ )
		
				nRet := Recno()
		
			Else
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se caso esteja dentro da vigencia final, o mesmo é valido                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				If Empty(FSC->FSC_VIGFIN) .or. ( dDataVig <= FSC->FSC_VIGFIN )
		
					nRet := Recno()
		
				EndIf

			EndIf

		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso tenha encontrato um contrato valido, saio da rotina.                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nRet > 0

			Exit

		EndIf		
	
		dbSkip()

	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nao encontrou contrato valido, verifico se a versao ativa é valida        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If nRet == 0
	
		FSC->(dbSeek( cWhile := xFilial("FSC") + cContrato ))	

		If Empty(FSC->FSC_SEQ) .and. (dDataVig >= FSC->FSC_DTVIG)
	
			nRet := Recno()
			
		EndIf

	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Recupero area do sistema.                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aAreaFSC )
RestArea( aArea )
Return nRet
                                          
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GavPermAptºAutor  ³Alexandre B. Silva  º Data ³ 03/01/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se o Timekeeper possui permissao para efetuar     º±±
±±º          ³ apontamentos de um contrato e assunto selecionado          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ GavPermApt(ExpC1,ExpC2,ExpC3)                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 - Codigo do Timekeeper que deseja validar            º±±
±±º          ³ ExpC2 - Codigo do Contrato que deseja verificar            º±±
±±º          ³ ExpC3 - Codigo do Assunto que deseja verificar             º±±
±±º          ³ ExpD4 - Data do Apontamento                                º±±
±±º          ³ ExpC5 - Tipo de Apontamento (1=Honorarios, 2=Despesas)     º±±
±±º          ³ ExpL6 - Flag de exibição de Mensagens de Erro              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ lRet = .T. - Timekeeper pode efetuar apontamento para o    º±±
±±º          ³              contrato e assunto selecionado.               º±±
±±º          ³ lRet = .F. - Timekeeper nao pode efetuar apontamento       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GavPermApt(cTimek,cContrato,cAssunto,dAponta,cTpApon,lMostraErro)

Local lRet			:= .T.					//Retorno da Funcao.
Local aArea			:= BMKArea("FS6,FSA")			//Area do sistema
Local lFoundTmk	:= .F.					//Verifica se encontrou o TimeKeeper no sistema
Local lRestricao	:= .F.					//Nao Encontrou contrato e/ou assunto
Local cMensagem	:= ""
Local lDtApos		:= GetNewPar("MV_GAVLIBA","2") == "1"

DEFAULT dAponta	:= dDataBase
DEFAULT cTpApon	:= "1"
DEFAULT lMostraErro := .T.

FSA->(DbOrderNickName("FSA_CODIGO"))
If FSA->(DbSeek(xFilial("FSA")+cTimek))

	While !FSA->(Eof()) .And. FSA->FSA_FILIAL+FSA->FSA_CODIGO == xFilial("FSA")+cTimek
	
		If FSA->FSA_VIGINI <= dAponta .And. (Empty(FSA->FSA_VIGFIN) .or. FSA->FSA_VIGFIN >= dAponta)
		
			lFoundTmk := .T.
			Exit
			
		EndIf
	
		FSA->(DbSkip())
		
	EndDo
	
	If lFoundTmk  // Encontrou versão do Timekeeper
	
		Do Case

			Case !Empty(FSA->FSA_DTSAI) 
			
				If !(lDtApos .and. FSA->FSA_DTSAI > dAponta)
	
					cMensagem := STR0001 // "Timekeeper desligado da empresa."
					
				EndIf
			
			Case FSA->FSA_PERCUS == "4"
		
				cMensagem := STR0002 // "Timekeeper Suspenso na data do apontamento."
			
			Case cTpApon == "1" .And. FSA->FSA_PERCUS == "2"
			
				cMensagem := STR0003 // "Timekeeper não tem permissão para apontar honorários na data do apontamento."
				
			Case cTpApon == "2" .And. FSA->FSA_PERCUS == "1"
			
				cMensagem := STR0004 // "Timekeeper não tem permissão para apontar despesas na data do apontamento."
				
			OtherWise
			
				FS6->(DbOrderNickName("FS6_CONTRA"))
				
				// Verifica se existe restricoes de apontamento cadastradas para o contrato/assunto
				If FS6->(DbSeek(xFilial("FS6")+cContrato + cAssunto)) 
				
					lRestricao := FS6->(DbSeek(xFilial("FS6")+cContrato + cAssunto + cTimek))
					
				ElseIf FS6->(DbSeek(xFilial("FS6")+cContrato+Space(TamSX3("FS6_ASSUNT")[1])))
				
					lRestricao := FS6->(DbSeek(xFilial("FS6")+cContrato+Space(TamSX3("FS6_ASSUNT")[1])+cTimek))
					
				EndIf
				
				If lRestricao
				
					cMensagem := STR0012 // "Timekeeper não possui permissão para efetuar apontamentos neste contrato/assunto"
					
				EndIf
			
		EndCase

	Else
		
		cMensagem := STR0013 // "O timekeeper não tem cadastro válido na data do apontamento."
		
	EndIf
	
Else // Não existe nenhuma versão do código do Timekeeper

	cMensagem := STR0014 // "Timekeeper não cadastrado."
	
EndIf

If !Empty(cMensagem)

	lRet := .F.
	
	If lMostraErro
	
		MsgStop(cMensagem)
		
	EndIf
	
EndIf

BMKArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GavAPxPreFºAutor  ³Fernando Salvatori  º Data ³ 21/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se existe Pre-Fatura dos apontamentos selecionadosº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ GavAPxPref( ExpC1, cIdent )                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 - Alias do arquivo de apontamento (FSL / FSI )       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ lRet - .T. = Encontrou pre-fatura no apontamento           º±±
±±º          ³        .F. = Apontamento sem pre-fatura                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GavAPxPref( cAlias, cIdent )
Local lRet 		:= .F.				//Retorno da Funcao
Local aArea 	:= GetArea()		//Area do sistema
Local nRecno    := 0					//Recno do Loop do registro
Local cMsIden   := ""				//MsIden

Default cIdent 	:= ""				//Identificacao dos adiamentos

If Empty( cIdent ) //Caso nao haja registro pai.
	dbSelectArea(cAlias)
	dbOrderNickName(cAlias + "_IDPAI")
	cMsIden := (cAlias)->&( cAlias + "_MSIDEN")
	
	If dbSeek( xFilial(cAlias) + cMsIden )
		lRet := GavAPxPref( cAlias, cMsIden )
	EndIf

	RestArea(aArea)
	
	If !lRet 
		lRet := ! Empty( (cAlias)->&( cAlias + "_IDPFAT" ) )
	EndIf		

Else

	Do While (cAlias)->(!Eof()) .And. (cAlias)->&(cAlias + "_FILIAL") + (cAlias)->&(cAlias + "_IDPAI") == xFilial(cAlias) + cIdent
        nRecno  := (cAlias)->( Recno() )
        cMsIden := (cAlias)->&( cAlias + "_MSIDEN")
		If dbSeek( xFilial(cAlias) + cMsIden )
			lRet := GavAPxPref( cAlias, cMsIden )
		EndIf
		
		dbGoto( nRecno )
		
		If ! lRet
			lRet := ! Empty( (cAlias)->&( cAlias + "_IDPFAT" ) )
		EndIf
		
		If lRet
			Exit
		EndIf
	
		dbSkip()
	EndDo
EndIf

RestArea( aArea )
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVStGrDes | Autor ³ Alexandre B. Silva  ³ Data ³16/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o status do grupo de despesas passado como parame- ³±±
±±³          ³ tro                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVStGrDes(cCodGrp)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestão Advocaticia                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVStGrDes(cCodGrp)  

Local cStatus 		:= "3"
Local lTop			:= .F.
Local cQuery		:= ""
Local nQtdDesp		:= 0 // Quantidade total de apontamentos de despesas no grupo
Local nQtdDespF	:= 0 // Quantidade de apontamentos de despesas faturados no grupo
Local cAlias		:= Alias()
Local aArea			:= BMKArea("FSI")

#IFDEF TOP

	lTop := AllTrim(TCSrvType()) != "AS/400" // Não seta query para AS/400
	
#ENDIF

If lTop                            

	cQuery := "SELECT COUNT(*) TOTAL "
	cQuery += "FROM " + RetSqlName("FSI") + " FSI "
	cQuery += "WHERE FSI.FSI_FILIAL = '" + xFilial("FSI") + "' AND "
	cQuery += "      FSI.FSI_REFER = '" + cCodGrp + "' AND "
	cQuery += "      FSI.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)
                                         
	DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"FSITMP",.F.,.T.)

	TcSetField("FSITMP","TOTAL","N",12,0)	

	FSITMP->(DbGoTop())
	nQtdDesp		:= FSITMP->TOTAL

	FSITMP->(DbCloseArea())
	
	cQuery := "SELECT COUNT(*) TOTAL "
	cQuery += "FROM " + RetSqlName("FSI") + " FSI "
	cQuery += "WHERE FSI.FSI_FILIAL = '" + xFilial("FSI") + "' AND "
	cQuery += "      FSI.FSI_REFER = '" + cCodGrp + "' AND "
	cQuery += "      FSI.FSI_IDPFAT != ' ' AND "
	cQuery += "      FSI.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)
                                         
	DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"FSITMP",.F.,.T.)
	
	TcSetField("FSITMP","TOTAL","N",12,0)	
	
	FSITMP->(DbGoTop())

	nQtdDespF	:= FSITMP->TOTAL
	FSITMP->(DbCloseArea())

Else        

	FSI->(DbOrderNickName("FSI_REFER"))
	
	FSI->(DbSeek(xFilial("FSI")+cCodGrp))
	
	FSI->(DbEval( { || If(!Empty(FSI->FSI_IDPFAT),nQtdDespF++,Nil), nQtdDesp++ }, ;
						Nil, ;
						{ || xFilial("FSI")+cCodGrp == FSI->FSI_FILIAL+FSI->FSI_REFER }, ;
						Nil, Nil, .T. ) )

EndIf

If nQtdDespF != 0

	cStatus := If(nQtdDesp=nQtdDespF,"5","4")
	
EndIf

BMKArea(aArea)
DbSelectArea(cAlias)

Return cStatus

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVDelApo  | Autor ³ Alexandre B. Silva  ³ Data ³22/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para exclusão recursiva de apontamentos             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVDelApo(cAlias,nRecno,lDelPai,cTpFilho)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestão Advocaticia                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parâmetros :	cAlias 	-> Alias de apontamento
					nRecno	-> Recno do primeiro apontamento a ser excluído
					lDelPai	-> Identifica se o pai também vai ser excluído ou não
					cTpFilho	-> Identifica que tipo de registros vão ser excluídos "2"=Rateio,"3"=Adiamento
									Se não for informado, exclui todos
*/
Function GAVDelApo(cAlias,nRecno,lDelPai,cTpFilho)

Local aAreaPai	:= BmkArea(cAlias)
Local aRecsApo	:= {} // Array com os recnos dos registros filhos
Local cIdPai	:= ""
Local nRecAux	:= 0 
// Bloco de código para deleção do registro atual (no DbEval ou no caso do registro pai                 
Local bDelApo	:= { || 	(cAlias)->(RecLock(cAlias,.F.)), ; 
								If(!Empty((cAlias)->&(cAlias+"_CODRAT")),MSMM( (cAlias)->&(cAlias+"_CODRAT"),,,,2,,,,,"FTZ" ),Nil),;
								If(!Empty((cAlias)->&(cAlias+"_CODRLI")),MSMM( (cAlias)->&(cAlias+"_CODRLI"),,,,2,,,,,"FTZ" ),Nil),;
								(cAlias)->(DbDelete()), ;
								(cAlias)->(MsUnlock()) }

Default lDelPai	:= .F.
Default cTpFilho	:= ""

If lDelPai // Vai excluir o pai

	cTpFilho	:= "" // Sobrepõe o parâmetro de tipo de filho, pois todos têm que ser excluídos
	
EndIf

Begin Transaction

	(cAlias)->(DbGoTo(nRecno)) // Posiciona no registro passado como parâmetro
	
	cIdPai	:= (cAlias)->&(cAlias+"_MSIDEN") // Armazena Id do apontamento
	
	(cAlias)->(DbOrderNickName(cAlias+"_IDPAI")) // Seta ordem de pesquisa
	
	If (cAlias)->(DbSeek(xFilial(cAlias)+cIdPai)) // Tem Filhos ?
	
		(cAlias)->(DbEval( 	{ || 	aAdd(aRecsApo,(cAlias)->(Recno())), ; // Armazena recno dos filhos
											nRecAux := (cAlias)->(Recno()), ; // Recno auxiliar para controle do DbEval
										 	GAVDelApo(cAlias,nRecAux,.F.,cTpFilho), ; // Chama a si mesma recursivamente
										 	(cAlias)->(DbGoTo(nRecAux)) }, ; // Reposiciona no recno anterior
									{ || Empty(cTpFilho) .or. (cAlias)->&(cAlias+"_STATUS") == cTpFilho }, ;
									{ || xFilial(cAlias)+cIdPai == (cAlias)->&(cAlias+"_FILIAL")+(cAlias)->&(cAlias+"_IDPAI") }, ;
									Nil, Nil, .T. ) )
	
		aEval(aRecsApo, { | _nRec | ; // Varre array de apontamentos filhos
								(cAlias)->(DbGoTo(_nRec)), ; // Posiciona no apontamento
								GavDelReti(cAlias,(cAlias)->&(cAlias+"_MSIDEN")), ; // Chama função de exclusão de retificações
								Eval(bDelApo) } ) // Executa bloco de exclusão
								
		(cAlias)->(FkCommit()) // Libera chaves estrangeiras (integridade referencial)
	
	EndIf               
	
	(cAlias)->(DbGoTo(nRecno))
	
	If lDelPai // Exclui primeiro apontamento
	
		GavDelReti(cAlias,(cAlias)->&(cAlias+"_MSIDEN")) // Chama função de exclusão de retificações
		Eval(bDelApo) // Executa bloco de exclusão
		
		(cAlias)->(FkCommit()) // Libera chaves estrangeiras (integridade referencial)
		
	EndIf
	
End Transaction

BMKArea(aAreaPai)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVDelReti | Autor ³ Alexandre B. Silva  ³ Data ³22/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para exclusão de retificações                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVDelReti(cAlias,cIdPai,aRetSai,aRetFica,lManual,lAtuPai) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestão Advocaticia                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parâmetros :	cAlias 	-> Alias de apontamento
					cIdPai	-> Id do apontamento pai das retificações
					aRetSai	-> Array com os códigos de retificações que deverão ser excluídas. Se for passado vazio
									ou não for passado, excluem-se todas as retificações do apontamento
					aRetFica	-> Array com os códigos de retificações que deverão ser mantidas. Se for passado vazio
									ou não for passado, não se mantém nenhuma.
					lManual	-> Define se vão ser excluídas as retificações manuais ou não (default é sim)
					lAtuPai	-> Define se vai ser atualizado o saldo no apontamento pai ou não (default é não)
Retorno	: Valor total das retificações excluídas
*/
Function GavDelReti(cAlias,cIdPai,aRetSai,aRetFica,lManual,lAtuPai)

Local aRecsFS8	:= {}                   
Local aArea		:= BMKArea(cAlias)                       
Local nVlrTot	:= 0.00

Default aRetSai 	:= {}
Default aRetFica 	:= {}
Default lManual	:= .T.
Default lAtuPai	:= .F.
                                
If lAtuPai

	(cAlias)->(DbOrderNickName(cAlias+"_MSIDEN"))
	(cAlias)->(DbSeek(xFilial(cAlias)+cIdPai)) // Posiciona no registro, para atualização de saldo
	
EndIf

FS8->(DbOrderNickName("FS8_IDPAI")) // Seta ordem de pesquisa
If FS8->(DbSeek(xFilial("FS8")+cAlias+cIdPai)) // Procura por retificações

	FS8->(DbEval( 	{ || 	aAdd(aRecsFS8,FS8->(Recno())) }, ; // Guarda recnos das retificações
						{ || 	(Empty(aRetSai) .or. aScan(aRetSai,FS8->FS8_CODCRI) > 0) .and. ;
								(Empty(aRetFica) .or. aScan(aRetFica,FS8->FS8_CODCRI) == 0) .and. ;
								(lManual .or. !Empty(FS8->FS8_ORIGEM) ) }, ;
						{ || xFilial("FS8")+cAlias+cIdPai == FS8->FS8_FILIAL+FS8->FS8_ALIAS+FS8->FS8_IDPAI }, ;
						Nil, Nil, .T. ) )
						
	Begin Transaction

		aEval(aRecsFS8, { | _nRec | ; // Varre array de retificações
								FS8->(DbGoTo(_nRec)), ; // Posiciona no registro
								If(lAtuPai, ( ; // Se foi solicitado a atualização do registro pai
												(cAlias)->(RecLock(cAlias,.F.)), ; // Trava registro do pai para atualização
												(cAlias)->&(cAlias+"_SALDO") += ;
																FS8->FS8_VLROP * If(FS8->FS8_FATUR=="1",-1,1), ; // Atualiza saldo
												(cAlias)->(MsUnlock()) ),; // Libera registro pai
												Nil ), ;
								nVlrTot += FS8->FS8_VLROP * If(FS8->FS8_FATUR=="1",-1,1), ; // Atualiza valor total de ret.
								FS8->(RecLock("FS8",.F.)), ;
								FS8->(DbDelete()), ; // Exclui registro
								FS8->(MsUnlock()) } ) // Libera lock
								
		FS8->(FkCommit()) // Libera chaves estrangeiras
		
	End Transaction
	
EndIf                            

BMKArea(aArea)

Return nVlrTot


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ GVGetMoedas º Autor  ³ Jose Lucas º Data ³  31/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Obter as moedas utilizadas pelo sistema e disponibiliza-la no combobox da Enchoice    º±±
±±º          ³ Parametros:                                                º±±
±±º          ³ Nenhum                                                     º±±
±±º          ³ Retorno:                                                   º±±
±±º          ³ cOpcBox = Expressão correspondente ao X3_CBOX.  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVA009                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVGetMoedas()
Local aRet     := {}       
Local	aArea    := GetArea()
Local	aAreaSx6 := Sx6->(GetArea())
Local	cFilSx6	:= ""
Local cOpcBox := ""
Local nCount := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa array com as moedas existentes.						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GetMv("MV_MOEDA1")
cFilSx6 := SX6->X6_FIL
While Substr(SX6->X6_VAR,1,8) == "MV_MOEDA" .And. ;
		SX6->(!Eof()) .And. SX6->X6_FIL == cFilSx6
	If Substr(SX6->X6_VAR,9,1) != "P"  // Desconsiderar plural
		Aadd( aRet, GetMV(SX6->X6_VAR))//StrZero(Val(Substr(SX6->X6_VAR,9,2)),2) + " " + GetMv(SX6->X6_VAR) )
	Endif
	SX6->(DbSkip())
EndDo
	
For nCount := 1 To Len(aRet)
	  	cOpcBox += Str(nCount,2)+'='+aRet[nCount]+';'
Next nCount
	
//Retira espacos em branco e ponto-e-virgula final
cOpcBox := Left(cOpcBox,Len(cOpcBox)-1)
cOpcBox := AllTrim(cOpcBox)

Sx6->(RestArea(aAreaSx6))
RestArea(aArea)

Return( cOpcBox )			

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVRecAssu | Autor ³ Alexandre B. Silva  ³ Data ³23/03/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o recno do assunto valido em uma data especifica   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVRecAssu(cAssunto,dDataRef,cCampo)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestão Advocaticia                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parâmetros :	cAssunto -> Assunto a ser pesquisado
					dDataRef -> Data de referencia para o assunto
					cCampo   -> Campo a ser retornado na segunda posição do array (default = FSB_CONTRA)
Retorno	: Array de duas posicoes : 1 - Recno() apropriado do Assunto ; 2 - Conteúdo do campo informado no parametro cCampo
*/
Function GAVRecAssu(cAssunto,dDataRef,cCampo)

Local aRet		:= {0,""}
Local aRecno	:= {}
Local aArea		:= BMKArea("FSB")
Local nLoop		:= 0

DEFAULT cAssunto := ""
DEFAULT dDataRef := ctod("  /  /  ")
DEFAULT cCampo		:= "FSB_CONTRA"

FSB->(DbOrderNickName("FSB_CODIGO"))

If FSB->(DbSeek(xFilial("FSB")+cAssunto))

	// Armazena dados de todos os assuntos com o mesmo código
	FSB->(DbEval( 	{ || aAdd(aRecno,{FSB->(Recno()),FSB->FSB_STATUS,FSB->FSB_DTMOD,FSB->FSB_DTABER,FSB->&cCampo}) }, ;
						Nil, { || FSB->FSB_FILIAL + FSB->FSB_CODIGO == xFilial("FSB")+cAssunto }, Nil, Nil, .T. ))
						
	If Len(aRecno) == 1 // Só existe um assunto com este código
	
		aRet := {aRecno[1][1],aRecno[1][5]}
		
	Else // Mais de um assunto
	
		For nLoop := 1 to Len(aRecno)
		
			If aRecno[nLoop][2] == "6" // Assunto transferido
			
				If aRecno[nLoop][3] > dDataRef // Foi transferido após a data de referencia
			
					aRet := {aRecno[nLoop][1],aRecno[nLoop][5]}
					Exit
					
				EndIf
				
			Else // Assunto não transferido (atual)
			
				If aRecno[nLoop][4] <= dDataRef // foi criado antes da data de referencia
					
					aRet := {aRecno[nLoop][1],aRecno[nLoop][5]}
					Exit
					
				EndIf
				
			EndIf
		
		Next nLoop
	
	EndIf

EndIf

BMKArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVRatApon | Autor ³ Alexandre B. Silva  ³ Data ³30/03/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz o rateio de apontamentosalido em uma data especifica   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVRatApon()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestão Advocaticia                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parâmetros :	nReg 		=> Recno() do registro de apontamento
					nChamado	=> Variável para controle de recursividade (0 = primeira chamada da função)
					lAutomatico => Indica se a chamada vem de uma funcao de rateio automatica ou manual
					cCodRat => Codigo do rateio de apontamentos (para rateio manual)
					cAlias => Alias do apontamento a ser rateado
Retorno	: 
*/
Function GAVRatApon(nReg,nChamado,lAutomatico,cCodRat,cAlias)

Local cSeekWhile 	:= ""     	//Chave de pesquisa
Local nTotHrQt  	:= 0 		//Total de Horas
Local nRateioHr  	:= 0		//Rateio das horas
Local nDecimais  	:= 0  		//Qtd de cadas decimais utilizadas para hora
Local nLoop      	:= 0		//Contador utilizado
Local aRateio    	:= {}		//Rateio das horas
Local nVlUniPai	:= 0.00 // Valor unitário do apontamento pai
Local nVlReaPai	:= 0.00 // Valor real do apontamento pai
Local aDadosPai	:= {} // Array que conterá todos os dados do apontamento pai, para geração dos rateios
Local cTimekPai	:= "" // Timekeeper do apontamento pai
Local cIDPai		:= "" // MSIden do registro original
Local cAreaPai		:= "" // Area de pratica do registro original
Local cAssunPai	:= "" // Assunto original
Local cMoedaPai	:= "" // Moeda original
Local cNarrat		:= "" // Narrativa original
Local cNarrLin		:= "" // Narrativa na lingua
Local aVlrApon		:= {} // Array para retorno da funcao de valorizacao
Local lRecursivo	:= GetNewPar("MV_GAVRTRC","2") == "1" // Se tem recursividade, por default nao
Local cChave		:= ""
Local cTipoCalc	:= ""
Local bValidRat	:= {|| .T. }

Local lGVRATAPO	:= ExistBlock('GVRATAPO')
Local aRecsNovo	:= {}

Local nDifCalc		:= 0
Local nDifCalcD	:= 0
Local nValNovo		:= 0
Local cCpoHrQt		:= ''
Local aArea			:= BMKArea()

Local nValAux		:= 0

DEFAULT nReg 		:= 0
DEFAULT nChamado 	:= 0
DEFAULT lAutomatico := .T.
DEFAULT cCodRat	:= ""
DEFAULT cAlias		:= "FSL"

cCpoHrQt := If(cAlias=='FSL','FSL_HRCENT','FSI_VLRORI')

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retira configuracao de casas decimais.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nDecimais := TamSX3(cCpoHrQt)[2]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena arquivos para pesquisa.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FS5->( DbOrderNickName("FS5_CODIGO") )
FT5->( DbOrderNickName(If(!lAutomatico .And. !Empty(cCodRat),"FT5_CODIGO","FT5_CONTRO")) )
FSA->( DbOrderNickName("FSA_CODIGO") )
FSB->( DbOrderNickName("FSB_CONTRA") )
FTJ->( DbOrderNickName("FTJ_CODIGO") )

//Posiciona arquivo de apontamentos
(cAlias)->(DbGoTo(nReg))

If !lAutomatico .And. !Empty(cCodRat)

	cChave := xFilial("FT5") + cCodRat
	
Else

	cChave := xFilial("FT5") + (cAlias)->&(cAlias+'_CONTRA') + (cAlias)->&(cAlias+'_ASSUNT') + '1' // Procura por automaticos
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz um Rateio de horas caso exista a configuracao de rateio. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((cAlias)->&(cAlias+'_SALDO') == If(cAlias=='FSL',FSL->FSL_HRCENT,FSI->FSI_QUANT)) ; // Verifica se nao tem retificacoes
	.And. ((cAlias)->&(cAlias+'_APPRIM') != '1') ; // Se nao e pai de rateio ou adiamento
	.And. (lRecursivo .Or. Empty((cAlias)->&(cAlias+'_RATEIO'))) ; // Se nao e filho de rateio quando nao existe recursividade
	.And. (FT5->( dbSeek( cChave ) )) ; // Se tem rateio cadastrado
	.And. (FT5->FT5_TPRAT == '1' .Or. !lAutomatico) // E se o rateio e automatico ou se a chamada vem de rotina manual

	If Empty(cCodRat)
		cCodRat := FT5->FT5_CODIGO
	EndIf

	cTipoCalc := If(cAlias=='FSL',FT5->FT5_TPCALC,FT5->FT5_TPCALD)

	nTotHrQt		:= (cAlias)->&(cCpoHrQt)
	nVlUniPai := (cAlias)->&(cAlias+'_VLRUNI')
	nVlReaPai := (cAlias)->&(cAlias+'_VLUREA')
	cTimekPai := (cAlias)->&(cAlias+'_TIMEK')
	cIdPai	 := (cAlias)->&(cAlias+'_MSIDEN')
	cAssunPai := (cAlias)->&(cAlias+'_ASSUNT')
	cMoedaPai := (cAlias)->&(cAlias+'_MOEDA')
	
	cAreaPai	 := If(cAlias=='FSL',FSL->FSL_AREAPR,'')
	
	If !Empty((cAlias)->&(cAlias+'_CODRAT'))

		cNarrat   := MSMM( (cAlias)->&(cAlias+'_CODRAT'),,,,,,,,,"FTZ")

	EndIf
	
	If !Empty((cAlias)->&(cAlias+'_CODRLI'))

		cNarrLin	 := MSMM( (cAlias)->&(cAlias+'_CODRLI'),,,,,,,,,"FTZ")

	EndIf
	
	// Faz carga dos campos do apontamento pai para a memória
	For nLoop := 1 To (cAlias)->(FCount())
	
		aAdd(aDadosPai,(cAlias)->(FieldGet(nLoop)))
		
	Next nLoop

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acumulo todos os assuntos relacionados ao contrato original  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	bValidRat := { || (cAlias == 'FSL' .And. FS5->FS5_TPAPON $ '1|3') .Or. ;
							(cAlias == 'FSI' .And. FS5->FS5_TPAPON $ '2|3') }

	FS5->(dbSeek( cSeekWhile := xFilial("FS5") + FT5->FT5_CODIGO ))
	
	FS5->(DbEval( 	{ || If(Eval(bValidRat),AAdd(aRateio,{FS5->FS5_ASSUND, FS5->FS5_CONTRD, FS5->FS5_PERC, FS5_VALORI } ),Nil) }, ;
						Nil, ;
						{ || cSeekWhile == FS5_FILIAL + FS5_CODIGO }, Nil, Nil, .T. ) )
	
	If Len(aRateio) > 0

		Begin Transaction

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua a gravacao do registro de retificacao automatica      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			FS8->(RecLock("FS8",.T.))
			
			FS8->FS8_FILIAL	:= xFilial("FS8")
			FS8->FS8_DATA		:= dDataBase
			FS8->FS8_CODCRI	:= "014"
			FS8->FS8_FATUR		:= "2"
			FS8->FS8_IDPAI		:= cIdPai
			FS8->FS8_VLROP		:= (cAlias)->&(cAlias+'_SALDO')
			FS8->FS8_ALIAS		:= cAlias
			FS8->FS8_ORIGEM	:= FunName()
			
			FS8->(MsUnlock())
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Elimina saldo do apontamento original                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			(cAlias)->(RecLock(cAlias,.F.))
	
			(cAlias)->&(cAlias+'_SALDO')		:= 0
			(cAlias)->&(cAlias+'_APPRIM')	:= "1"
			(cAlias)->&(cAlias+'_RATEIO')	:= cCodRat // Grava codigo do rateio
			(cAlias)->&(cAlias+'_TIPRAT')	:= If(lAutomatico,"1","2") // Grava tipo de geracao (automatico/manual)		
			
			(cAlias)->(MsUnlock())
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua a gravacao do rateio.                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			For nLoop := 1 to Len( aRateio )
			
				aVlrApon := {0,"",0,""}
	
				FSA->( DbSeek(xFilial("FSA")+cTimekPai) )
				FSB->( DbSeek(xFilial("FSB")+aRateio[nLoop][2]+aRateio[nLoop][1]) )
				
				(cAlias)->(RecLock(cAlias,.T.))
				
				aEval(aDadosPai, { | _Dados,  _Cpo | ;
											If((cAlias)->(FieldName(_Cpo))!=cAlias+"_MSIDEN",(cAlias)->(FieldPut(_Cpo,_Dados)),Nil) } )
	
				(cAlias)->&(cAlias+'_ASSUNT')	:= FSB->FSB_CODIGO
				(cAlias)->&(cAlias+'_CONTRA')	:= FSB->FSB_CONTRA
				(cAlias)->&(cAlias+'_CODCLI')	:= FSB->FSB_CODCLI
				(cAlias)->&(cAlias+'_LOJA')		:= FSB->FSB_LOJA
				
				Do Case
					
					Case cTipoCalc == '1'
					
						(cAlias)->&(cCpoHrQt)	:= NoRound(nTotHrQt * aRateio[nLoop][3] / 100, 2 )
					
					Case cTipoCalc == '2'
					
						(cAlias)->&(cCpoHrQt)	:= Round(nTotHrQt * aRateio[nLoop][3] / 100, 2 )
					
					Case cTipoCalc == '3'
					
						(cAlias)->&(cCpoHrQt)	:= NoRound(nTotHrQt * aRateio[nLoop][3] / 100, 2 )
					
					Case cTipoCalc == '4'
					
						nValNovo := nDifCalc + (nTotHrQt * aRateio[nLoop][3] / 100) // Guarda diferença anterior no novo valor
						nDifCalc := 0.00     // Zera diferença para novo cálculo
						nValNovo := NoRound(nValNovo,2,@nDifCalc,nDecimais) // Calcula novo valor, somando à diferença anterior
						(cAlias)->&(cCpoHrQt)	:= nValNovo
						
				EndCase					
					
				If cAlias == 'FSL' .And. aRateio[nLoop][4] == "2" // Valorizacao no destino
				
					aVlrApon := GavCTabHon(FSB->FSB_CODIGO, FSL->FSL_DATA, FSL->FSL_TIMEK, ;
													FSA->FSA_LOCAL, cAreaPai, FSA->FSA_CLASSE,,FSL->FSL_DATA)
														
				ElseIf cAlias == 'FSI'  // 'FSI'
					
						FTJ->(DbSeek(xFilial('FTJ')+FSI->FSI_CODDOC))

						aVlrApon := GavVluDesp(	If(aRateio[nLoop][4]=='2',FSB->FSB_CODIGO,cAssunPai),FSI->FSI_TIPOD,;
														FSI->FSI_VLRORI,FSI->FSI_DATA,,FTJ->FTJ_MOEDA,,FTJ->FTJ_TIPDOC)
														
						// Inversao de posicoes para evitar problemas
						nValAux := aVlrApon[1]
						aVlrApon[1] := aVlrApon[2]
						aVlrApon[2] := nValAux
						
						FSI->FSI_QUANT := aVlrApon[2]
														
				EndIf

				(cAlias)->&(cAlias+'_SALDO	')		:= If(cAlias=='FSL',FSL->FSL_HRCENT,FSI->FSI_QUANT)
	
				(cAlias)->&(cAlias+'_VLRUNI')	:= If(aRateio[nLoop][4]=="1" .And. cAlias=='FSL', ; // Valorização na origem?
																	nVlUniPai, ; // Utiliza tabela pai      
																	aVlrApon[1])
	
				(cAlias)->&(cAlias+'_VLUREA')	:= If(aRateio[nLoop][4]=="1" .And. cAlias=='FSL', ; // Valorização na origem?
																	nVlReaPai, ; // Utiliza tabela pai      
																	aVlrApon[3])
	
				(cAlias)->&(cAlias+'_MOEDA')		:= If(aRateio[nLoop][4]=="1" .And. cAlias=='FSL', ; // Valorização na origem?
																	cMoedaPai, ; // Utiliza tabela pai      
																	aVlrApon[4])

				(cAlias)->&(cAlias+'_IDPAI')		:= cIdPai
				(cAlias)->&(cAlias+'_STATUS')	:= "2"  // Rateio
				(cAlias)->&(cAlias+'_APPRIM') 	:= "2"
				
				nRateioHr += (cAlias)->&(cCpoHrQt)
	
				If (nLoop == Len( aRateio )) .and. (nRateioHr < nTotHrQt) .And. ;// Ultima linha do rateio e não rateou totalmente
					cTipoCalc $ "3|4"
					
					(cAlias)->&(cCpoHrQt) 	+= (nTotHrQt - nRateioHr)
			  
					If cAlias == 'FSL'
					
						FSL->FSL_SALDO := FSL->FSL_HRCENT
						FSL->FSL_DTREVA := FSL->FSL_DATA
						
					Else
					
						FTJ->(DbSeek(xFilial('FTJ')+FSI->FSI_CODDOC))

						aVlrApon := GavVluDesp(	If(aRateio[nLoop][4]=='2',FSB->FSB_CODIGO,cAssunPai),FSI->FSI_TIPOD,;
														FSI->FSI_VLRORI,FSI->FSI_DATA,,FTJ->FTJ_MOEDA,,FTJ->FTJ_TIPDOC)
														
						// Inversao de posicoes para evitar problemas
						nValAux := aVlrApon[1]
						aVlrApon[1] := aVlrApon[2]
						aVlrApon[2] := nValAux
						
						FSI->FSI_QUANT := aVlrApon[2]
						
					EndIf
	
				EndIf
	
				If !Empty(cNarrat)
				
					MSMM(Nil,TamSx3(cAlias+"_NARRAT")[1],,cNarrat,1,,,cAlias,cAlias+"_CODRAT","FTZ")
					
				EndIf
	
				If !Empty(cNarrLin)
				
					MSMM(Nil,TamSx3(cAlias+"_NARRLI")[1],,cNarrLin,1,,,cAlias,cAlias+"_CODRLI","FTZ")
					
				EndIf
				
				(cAlias)->(MsUnlock())
				
				(cAlias)->(FkCommit())
				
				aAdd(aRecsNovo,(cAlias)->(Recno()))
	
				If lRecursivo .And. aRateio[nLoop][1] != aDadosPai[(cAlias)->(FieldPos(cAlias+"_ASSUNT"))]
	
					GAVRatApon((cAlias)->(Recno()),nChamado+1,lAutomatico,cCodRat,cAlias)
					
				EndIf
				
			Next nLoop
			
		End Transaction
		
		If lGVRATAPO
		
			ExecBlock('GVRATAPO',.F.,.F.,{cAlias,aRecsNovo})
			
		EndIf
		
	EndIf // Len(aRateio) > 0
	
EndIf

BMKArea(aArea)

//Restaura posicionamento da tabela de honorários
(cAlias)->(DbGoTo(nReg))

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVVerApon | Autor ³ Alexandre B. Silva  ³ Data ³05/04/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a validação de apontamentos e seus rateios             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVVerApon(cContrato,cAssunto,dDtApont,cTimek,nChamado,lVerifTrf)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestão Advocaticia                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parâmetros :	cContrato => Contrato a ser validado
					cAssunto  => Assunto a ser validado
					dDtApont	=> Data do apontamento
					cTimek	=> Timekeeper do apontamento
					nChamado	=> Variável para controle de recursividade (0 = primeira chamada da função)
					lVerifTrf => Indica se verifica o status de encerrado por transferencia
Retorno	:  array => Se vazio, não houve problemas; senão, contém 4 elementos: 
							1) Codigo do Contrato;
							2) Codigo do Assunto;
							3) Código de erro :
								1 - Assunto somente aceita despesas na data
								2 - Assunto não aceita apontamentos na data
								3 - Assunto não é válido (não cadastrado)
								4 - Problemas com a valorização do apontamento
								5 - Contrato não cadastrado ou fora da vigência
								6 - Cotação de moeda não cadastrada na data
								7 - Moeda com valor nulo na data
							4) Tipo de erro de valorizacao (apenas no erro 4) ou
							   Status do Assunto (erro 2)
*/
Function GavVerApon(cContrato,cAssunto,dDtApont,cTimek,nChamado,lVerifTrf)

Local aRet	:= {}
Local nLoop	:= 0
Local cSeekWhile := ""
Local aRateio := {}
Local cStatAss	:= ""
Local nRecnoFSB := 0
Local nRecnoFSC := 0
Local lTemFilho := .F.
Local aVlrApon	:= {}
Local aArea	:= BMKArea("FSB,FSA")
Local cTpAreaPr	:= GetNewPar("MV_GAVARPR","1")

// Bloco para atribuição de erro e saída do Laço For...Next
Local bRetorno	:= { | _nErro, _cErro | aRet := {aRateio[nLoop][2],aRateio[nLoop][1],_nErro,_cErro} }
Local lRecursivo	:= GetNewPar("MV_GAVRTRC","2") == "1" // Se tem recursividade, por default nao

DEFAULT nChamado := 0
DEFAULT lVerifTrf := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena arquivos para pesquisa.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FS5->( DbOrderNickName("FS5_CODIGO") )
FT5->( DbOrderNickName("FT5_CONTRO") )
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Traz as informacoes de contratos caso exista rateio de apont.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FT5->( dbSeek( xFilial("FT5") + cContrato + cAssunto ) )
				
	FS5->(DbSeek( cSeekWhile := xFilial("FS5") + FT5->FT5_CODIGO ))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acumulo todos os assuntos relacionados ao contrato original  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FS5->(DbEval( 	{ || AAdd(aRateio,{FS5->FS5_ASSUND, FS5->FS5_CONTRD,FS5->FS5_VALORI,FS5->FS5_TPAPON}) }, Nil, ;
						{ || cSeekWhile == FS5->FS5_FILIAL + FS5->FS5_CODIGO }, Nil, Nil, .T.))

	lTemFilho := .T.
	
Else
	
	AAdd(aRateio,{cAssunto,cContrato,'1','3'})
	
EndIf
			
For nLoop := 1 to Len( aRateio )
	
	// Chama função para verificação de status (verifica primeiro elemento do retorno)
	cStatAss := GavStatAss(aRateio[nLoop][2],aRateio[nLoop][1],dDtApont)[1]

	If (aRateio[nLoop][4] == '1' .And. cStatAss == '3') .Or. ; // Rateio de honorarios e assunto somente despesas
		(aRateio[nLoop][4] == '2' .And. cStatAss == '2') // Rateio de despesas e assunto somente honorarios
	
		Eval(bRetorno,1)
		Exit // For

	ElseIf cStatAss $ If(lVerifTrf,'4|5|6','4|5')
	
		Eval(bRetorno,2,cStatAss)
		Exit // For

	EndIf
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica status do assunto para validar apontamentos para o mesmo.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRecnoFSB := GAVRecAssu(aRateio[nLoop][1],dDtApont)[1]

	If nRecnoFSB == 0
		
		Eval(bRetorno,3)
		Exit // For
		
	Else
	
		FSB->(DbGoTo(nRecnoFSB))
		
	EndIf
		
	If aRateio[nLoop][3] == "2" .And. aRateio[nLoop][4] $ '1|3' // Valorização por destino e rateio de honorarios ou ambos
	
		FSA->(DbOrderNickName("FSA_CODIGO"))
		FSA->(DbSeek(xFilial("FSA")+cTimek))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faz consistencia da valorizacao o valur unitário para o assunto destino.
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aVlrApon := GavCTabHon(	FSB->FSB_CODIGO, dDtApont, FSA->FSA_CODIGO, ;
					  					FSA->FSA_LOCAL, If(cTpAreaPr=="1",FSB->FSB_AREAPR,FSA->FSA_ARPRPR), FSA->FSA_CLASSE,,dDtApont)
					  					
		If !Empty(aVlrApon[2])
	
			Eval(bRetorno,4,aVlrApon[2])
			Exit // For
			
		EndIf
	
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz validacao da moeda cadastrada no contrato                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRecnoFSC := GavContrato( aRateio[nLoop][2] , dDtApont )
	
	If nRecnoFSC == 0

		Eval(bRetorno,5)
		Exit // For

	Else

		FSC->( dbGoto( nRecnoFSC) )

	EndIf
	
	If FSC->FSC_MOEDA != "1" // Não é contrato em reais
		
		SM2->(dbSetOrder(1))
		
		If !SM2->(dbSeek(dDtApont))
			
			Eval(bRetorno,6)
			Exit // For
					
		Elseif SM2->&("M2_MOEDA"+FSC->FSC_MOEDA) == 0 // Moeda com valor nulo
			
			Eval(bRetorno,7)
			Exit // For
					
		EndIf
		
	EndIf
	
	If lRecursivo .And. lTemFilho .And. ;
		aRateio[nLoop][1] != FSB->FSB_CODIGO .And. ;
		!Empty(aRet := GavVerApon(aRateio[nLoop][2],aRateio[nLoop][1],dDtApont,cTimek,nChamado+1))
		
		Exit // For
		
	EndIf

Next nLoop

BMKArea(aArea)
			
Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GavNumParcºAutor  ³Alexandre B. Silva  º Data ³  13/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para verificacao da parcela atual e soma para        º±±
±±º          ³retorno da nova parcela.                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GavNumParc(cParcela)

Local cRetPC	:= " "
Local nTamParc	:= TamSX3("E1_PARCELA")[1]

If nTamParc == 1

	Do Case

		Case (cParcela >= "0" .and. cParcela <= "8")
			cRetPC := Str( (Val(cParcela )+1) ,1)

		Case (cParcela >= "A" .and. cParcela <= "Y")
			cRetPC := Chr( (Asc(cParcela)+1) )

		Case (cParcela >= "a" .and. cParcela <= "y")
			cRetPC := Chr( (Asc(cParcela )+1) )

		Case cParcela = "Z"
			cRetPC := "a"

		OtherWise
			cRetPC := "A"

	EndCase

Else

	cRetPC := Soma1(cParcela, nTamParc)

EndIf

Return cRetPC

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GavEtapas ³ Autor ³ Alexandre B. Silva    ³ Data ³26/04/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Int. Parceiros   ³Contato ³ alexandre.bueno@microsiga.com. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Tela de manut. de etapas para contratos, junções e assuntos ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cEntidade : Tipo de Entidade                               ³±±
±±³          ³             1 - Junção de Contrato                         ³±±
±±³          ³             2 - Contrato                                   ³±±
±±³          ³             3 - Junção de Assunto                          ³±±
±±³          ³             4 - Assunto                                    ³±±
±±³          ³ cCodEnt   : Código da Entidade                             ³±±
±±³          ³ nOpc      : Opcao do aRotina                               ³±±
±±³          ³ cTitForm  : Titulo do Formulario (opcional)                ³±±
±±³          ³ cCpoEtapa : Nome do campo a ser atualizado no cadastro     ³±±
±±³          ³             que chamou a função com o codigo das etapas    ³±±
±±³          ³ cCpoDscEt : Nome do campo a ser atualizado no cadastro     ³±±
±±³          ³             que chamou a funcao, com a descricao da etapa  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRet : Array com os dados das etapas:                      ³±±
±±³          ³        [1] - Código do jogo de etapas                      ³±±
±±³          ³        [2] - Descrição do jogo de etapas                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAGAV                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GavEtapas(cEntidade,cCodEnt,nOpc,cTitForm,cCpoEtapa,cCpoDscEt,aCabEAuto,aItemEAuto)

Local aRet	:= {"",""} // Retorno da função (Código e Descrição da Etapa)

Local oDlgEta				// Diálogo principal
Local oPanelEta			// Panel superior para o código e descricao do jogo de etapas
Local oFolderEta			// Folder inferior para GetDados das Etapas

Local nTipGet		:= 0	// Variável de controle de edição da GetDados
Local aColsEta		:= {}	// aCols da GetDados das Etapas
Local aRecsEta		:= {} // Recnos da GetDados das Etapas
Local aHeadEta		:= {}	// aHeader da GetDados das Etapas
Local aTemp			:= {} // Array temporário para carga da GetDados

Local cEtapaAnt	:= Space(TamSX3("FTT_CODETA")[1]) // Variavel auxiliar para guardar etapa anterior
Local oCodEta				// Objeto MsGet do código do jogo de etapas
Local cCodEta		:= Space(TamSX3("FTT_CODETA")[1]) // Variável do MsGet de codigo de jogo de etapas
Local oDescEta				// Objeto MsGet da descricao do jogo de etapas (visual)
Local cDescEta		:= Space(TamSX3("FTT_DESCRI")[1]) // Variavel da descricao do jogo de etapas (visual)

Local nOpca			:= 0	// Variável de controle de confirmacao ou cancelamento do formulario

Local lEtapaAuto := (aItemEAuto <> Nil .And. aCabEAuto <> NIl)
// Bloco de codigo chamado na validacao do campo de codigo de etapa, no painel de selecao dos jogos
Local bVldEta		:= { || If(GvVldCodEt(cCodEta,@cDescEta,oGetEta,cEtapaAnt,lEtapaAuto),;
										(Iif (!lEtapaAuto,oDescEta:Refresh(),Nil),;
										cEtapaAnt := cCodEta,.T.),.F.) }

// Bloco de codigo chamado na confirmacao da enchoicebar, para validacao e gravacao dos dados
Local bGrava		:= { || If(nOpc!=2,GvGrvEtapa(cEntidade,cCodEnt,cCodEta,cDescEta,oGetEta,cCpoEtapa,cCpoDscEt,lEtapaAuto),.T.) }

Local nItemAuto,nCampoAuto

Private oGetEta				// Objeto GetDados das Etapas

Default cEntidade := ""
Default cCodEnt	:= ""
Default nOpc		:= 2
Default cTitForm 	:= STR0015 // "Etapas de Pré-Faturas"
Default cCpoEtapa	:= ""
Default cCpoDscEt	:= ""

cCodEnt := Padr(cCodEnt,TamSX3("FSW_CODENT")[1]) // Para adequar o tamanho da variavel ao do campo

If nOpc != 5 // Exclusão da entidade
    If !lEtapaAuto
		// Carrega variáveis para o panel
		If !Empty(&(cCpoEtapa))
	
			FTT->(DbOrderNickName("FTT_CODETA"))
			FTT->(DbSeek(xFilial("FTT")+&(cCpoEtapa)))
			
			cCodEta := FTT->FTT_CODETA
			cDescEta := FTT->FTT_DESCRI
			
			cEtapaAnt := cCodEta // para armazenar mudanças
			
			nOpc := If(nOpc==3,4,nOpc)
	
		EndIf
	
		DEFINE MSDIALOG oDlgEta TITLE cTitForm FROM C(220),C(01) TO C(590),C(800) of oMainWnd PIXEL

		// Painel para conter o código do jogo de etapas e a descricao
		oPanelEta  := TPanel():New(,,,oDlgEta, NIL, .T., .F., NIL, NIL, , , .T., .F. )
		
		@ C(10),C(10) SAY STR0016 OF oPanelEta PIXEL // "Código"
		@ C(10),C(60) SAY STR0017 OF oPanelEta PIXEL // "Descriçao"
	
		@ C(20),C(10) MSGET oCodEta VAR cCodEta F3 "FTT" VALID Eval(bVldEta) SIZE 20,10 WHEN nOpc != 2 OF oPanelEta PIXEL
		@ C(20),C(60) MSGET oDescEta VAR cDescEta SIZE 150,10 WHEN .F. OF oPanelEta PIXEL
		
		// Folder para conter a GetDados
		oFolderEta := TFolder():New(,,{STR0018},{"HEADER"},oDlgEta,,,, .T., .F.,1,316,) // "Etapas"
		
		// Verifica se a GetDados será atualizavel ou nao (apenas em inclusao e alteracao)
		nTipGet	:= If(nOpc==3 .or. nOpc==4,GD_UPDATE,0)
	Endif			
	// Carga do aHeader da GetDados
	aHeadEta := aClone(ApBuildHeader("FSW",{"FSW_ENTIDA","FSW_CODENT" } ) )
	
	// Carga dos Dados e dos Recnos da GetDados
	aTemp		:= GavMaCols("FSW", aHeadEta, nOpc, 1, xFilial("FSW")+cEntidade+cCodEnt, ;	
					{|| FSW->FSW_FILIAL + FSW->FSW_ENTIDA + FSW->FSW_CODENT == xFilial("FSW")+cEntidade+cCodEnt},;
					Nil,Nil)	
					
	aColsEta := aClone(aTemp[1])
	aRecsEta := aClone(aTemp[2])
	
	If !lEtapaAuto		
		oGetEta := MsNewGetDados():New(1,2,3,200,nTipGet,,,"",,,9999,,,,oFolderEta:aDialogs[1],aHeadEta,aColsEta)
		
		oGetEta:cFieldOK := "GvEtapaFOk(oGetEta)"
	
		AlignObject( oFolderEta:aDialogs[1], { oGetEta:oBrowse  }, 1, 1, {100} )
		AlignObject( oDlgEta , {oPanelEta,oFolderEta},1,2,{100,200} )
	
		ACTIVATE MSDIALOG oDlgEta CENTERED ON INIT EnchoiceBar( oDlgEta, 	{ || If(Eval(bGrava),oDlgEta:End(),Nil)},;
																							{ || oDlgEta:End() } )
    Else //Rotina Automatica
		oGetEta := ClsSimNwGet():New(aHeadEta,aColsEta) //Instancia uma Simulacao da GetDados
		nPosAuto := aScan (aCabEAuto,{|x| x[1] == "AUT_ETAPA"})
		If nPosAuto == 0 
			AutoGRLog(STR0024+Dtoc(MsDate())+' '+Time() ) // "Tabela FSW -  "
			AutoGRLog(STR0025) // "Campo AUT_ETAPA nao informado no cabeçalho do ExecAuto"
			Return aRet
		Endif
		cCodEta := aCabEAuto[nPosAuto][2]
		If !Eval(bVldEta)
			Return aRet		
		Endif                                      		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificamos aqui se foi enviado a mesmo quantidade de linhas³
		//³para a Etapa escolhida.                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If Len (oGetEta:aCols) <> Len (aItemEAuto) 
			AutoGRLog(STR0024+Dtoc(MsDate())+' '+Time() ) // "Tabela FSW -  "
			AutoGRLog(STR0026 + cCodEta + STR0027 + Alltrim(Str(Len (oGetEta:aCols))) + STR0028) // "A etapa "###"contÉm "###" sequÊncias"
			AutoGRLog(STR0029 + Alltrim(Str(Len (aItemEAuto) )) + STR0030)
			Return aRet		
		Endif    

		For nItemAuto := 1 To Len (aItemEAuto)
			For nCampoAuto := 1 to Len(aItemEAuto[nItemAuto])
				nPosAuto :=aScan(oGetEta:aHeader, { | _aHead | AllTrim(_aHead[2]) == Alltrim(aItemEAuto[nItemAuto][nCampoAuto][1])} )
				oGetEta:oBrowse:nAt := nItemAuto
				If nPosAuto > 0
					If Alltrim(aItemEAuto[nItemAuto][nCampoAuto][1]) == "FSW_CODDES"
						__ReadVar := "M->FSW_CODDES"
						M->FSW_CODDES := aItemEAuto[nItemAuto][nCampoAuto][2]
						If !GvEtapaFOk(oGetEta,lEtapaAuto)
							Return aRet					
						Endif
					Endif
					oGetEta:aCols[nItemAuto][nPosAuto] := aItemEAuto[nItemAuto][nCampoAuto][2]	
				Else
					AutoGRLog(STR0024+Dtoc(MsDate())+' '+Time() ) // "Tabela FSW -  "
					AutoGRLog(STR0031 + aItemEAuto[nItemAuto][nCampoAuto][1] + STR0032)	//"Campo "###" <--- não encontrado no Acols da ETAPA"
					Return aRet
				Endif								
			Next nCampoAuto
		Next nItemAuto
		//Grava a Tabela          
		Eval(bGrava)
    Endif
ElseIf !lEtapaAuto // nOpc != 5

	GvExcEtapa(cEntidade,cCodEnt)

EndIf // nOpc != 5

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³GvEtapaFOkºAutor  ³Alexandre B. Silva  º Data ³  27/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para validação de campos da getdados       na função º±±
±±º          ³GavEtapas                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GvEtapaFOk(oGetEta,lEtapaAuto)

Local lRet 			:= .T.
Local nPosTpDes	:= aScan(oGetEta:aHeader, { | _aHead | AllTrim(_aHead[2]) == "FSW_DESTIN" } )
Local nPosNomDes	:= aScan(oGetEta:aHeader, { | _aHead | AllTrim(_aHead[2]) == "FSW_NOMDES" } )
Local cDestino		:= If(nPosTpDes>0,oGetEta:aCols[oGetEta:oBrowse:nAt][nPosTpDes],"2")
Default lEtapaAuto := .F.

If ReadVar() == "M->FSW_CODDES"

	PswOrder(1) // Posiciona índice por código
	
	lRet := PswSeek(M->FSW_CODDES,cDestino=="2") // Faz o seek (2=usuário)
	
	If !lRet
	    If !lEtapaAuto
			MsgStop(STR0019) // "Destinatário não cadastrado."
		Else
			AutoGRLog(STR0024+Dtoc(MsDate())+' '+Time() )	// "Tabela FSW - "
			AutoGRLog(STR0033 + M->FSW_CODDES + " <---- " + STR0019 ) // "Campo FSW_CODDES:"
		Endif
		
	ElseIf nPosNomDes > 0
	
		//Retorna o nome reduzido do usuario/grupo
		oGetEta:aCols[oGetEta:oBrowse:nAt][nPosNomDes] := PswRet()[1][2]
		oGetEta:oBrowse:Refresh()

	EndIf
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³GvVldCodEtºAutor  ³Alexandre B. Silva  º Data ³  27/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para validação do campo de código de etapa na função º±±
±±º          ³GavEtapas                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GvVldCodEt(cCodEta,cDescEta,oGetEta,cEtapaAnt,lEtapaAuto)

Local lRet		:= .T.
Local aTemp		:= {}
Local aHeadTmp	:= {}
Local aColsTmp	:= {}
Local aRecsTmp	:= {}
Local aArea		:= BmkArea("FTT,FST,SX3")
Local nLoop1	:= 0
Local nLoop2	:= 0
Local nPosTmp	:= 0
Local nLenGet	:= 0
Local lSaveInc	:= INCLUI // Guarda o valor da variavel inclui
Local nPosID	:= GDFieldPos("FSW_IDPAI",oGetEta:aHeader) // Localização do ID Pai

Private aTela[0][0]
Private aGets[0]        

If Empty(cCodEta) .And. !lEtapaAuto // Etapa em branco, vai limpar

	cDescEta := Space(TamSX3("FTT_DESCRI")[1])
	oGetEta:aCols := aClone(GavMaCols("FSW",oGetEta:aHeader,3,1)[1])
	oGetEta:oBrowse:Refresh()

ElseIf cCodEta != cEtapaAnt // Empty(cCodEta)

	INCLUI := .F. // Tira do modo de inclusão, para evitar problemas no GavMaCols
	
	FTT->(DbOrderNickName("FTT_CODETA"))
	
	// Verifica se o codigo da etapa e valido
	If (lRet := FTT->(DbSeek(xFilial("FTT")+cCodEta)))
	                              
		cDescEta	:= FTT->FTT_DESCRI
		
		// Carrega dados temporários da tabela FTT
	
		aHeadTmp	:= aClone(ApBuildHeader("FST",{"FST_CODIGO"}))
	
		aTemp := aClone(	GavMaCols("FST", aHeadTmp, 2, 1, xFilial("FST")+FTT->FTT_CODETA, ;	
									{|| FST->FST_FILIAL + FST->FST_CODIGO == xFilial("FST")+FTT->FTT_CODETA},;
									Nil,Nil))
									
		aColsTmp := aTemp[1]
		aRecsTmp := aTemp[2]

		oGetEta:aCols := {}
		
		// Alimenta acols da getdados
	
		For nLoop1 := 1 To Len(aColsTmp)
		
			aAdd(oGetEta:aCols,Array(Len(oGetEta:aHeader)+1))
			
			nLenGet := Len(oGetEta:aCols)
	
			// Cria todas as variaveis do acols, para posterior lançamento
			aEval(oGetEta:aHeader,{ | _aH, _nI | oGetEta:aCols[nLenGet][_nI] := CriaVar(_aH[2]) } )

			For nLoop2 := 1 to Len(aColsTmp[nLoop1]) - 1
	
				If (nPosTmp := ;
						aScan(oGetEta:aHeader, ;
								{ | _aHead | _aHead[2] == "FSW_" + Substr(aHeadTmp[nLoop2][2],5) })) > 0
								
					oGetEta:aCols[nLenGet][nPosTmp] := aColsTmp[nLoop1][nLoop2]
								
				EndIf
				
			Next nLoop2
			
			If nPosID > 0
			
				FST->(DbGoTo(aRecsTmp[nLoop1]))
				oGetEta:aCols[nLenGet][nPosID] := FST->FST_MSIDEN
			
			EndIf
			
			oGetEta:aCols[nLenGet][Len(oGetEta:aCols[1])] := .F.
			
		Next nLoop1
		
		oGetEta:oBrowse:Refresh()
		
	Else
		If !lEtapaAuto	
			MsgStop(STR0020) // "Etapa de Pré-Fatura não Cadastrada"
		Else
			AutoGRLog(STR0034+Alias()+" "+Dtoc(MsDate())+' '+Time() ) // "Tabela "
			AutoGRLog(cCodEta + " - " + STR0020)
		Endif	
	EndIf
	
	INCLUI := lSaveInc
	
EndIf

BMKArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³GvGrvEtapaºAutor  ³Alexandre B. Silva  º Data ³  27/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para gravacao do relacionamento entidade x etapas    º±±
±±º          ³(utilizada pela função GAVETAPAS)                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GvGrvEtapa(cEntidade,cCodEnt,cCodEta,cDescEta,oGetEta,cCpoEtapa,cCpoDscEt,lEtapaAuto)

Local lRet			:= .T.
Local cEtapaAnt	
Local bBloco		:= { || 	FSW->FSW_FILIAL := xFilial("FSW"), ;
									FSW->FSW_ENTIDA := cEntidade, ;
									FSW->FSW_CODENT := cCodEnt,;
									FSW->FSW_JOGOET := cCodEta }
Local aSaveMemo	:= Nil
Local nPosDest		:= aScan(oGetEta:aHeader, { | _Head | AllTrim(_Head[2]) == "FSW_CODDES" } )
Local nLoop			:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso seja execAuto nao tem porque perguntar se o usuario³
//³quer trocar realmente de Etapa.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lEtapaAuto
	cEtapaAnt	:= &(cCpoEtapa)
Endif

Private aMemosGGAV := Nil

If !Empty(cCodEta) .and. nPosDest > 0

	For nLoop := 1 to Len(oGetEta:aCols)
	
		If Empty(oGetEta:aCols[nLoop][nPosDest])
			If !lEtapaAuto
				MsgStop(STR0021 + AllTrim(Str(nLoop))) // "É obrigatório informar o destinatário. Linha: "
			Else
				AutoGRLog(STR0024+Dtoc(MsDate())+' '+Time() )	// "Tabela FSW -  "
				AutoGRLog(STR0031 + oGetEta:aHeader[nPosDest][2] + " <--- " + STR0021 + AllTrim(Str(nLoop))) // "Campo "
			Endif
			lRet := .F.
			Exit // For
			
		EndIf
		
	Next nLoop

EndIf

If lRet .and. cCodEta != cEtapaAnt .And. !lEtapaAuto

	lRet := MsgNoYes(STR0022) // "O código informado difere do já vinculado à entidade. Confirma a alteração?"
	
EndIf

If lRet
/*
	// Limpeza da variavel aMemosGGAV para evitar erros com a GavGaCols
	If Type("aMemosGGAV") == "A"
	
		aSaveMemo := aMemosGGAV
		aMemosGGAV := Nil
		
	EndIf
*/
	GvExcEtapa(cEntidade,cCodEnt)

	If !Empty(cCodEta)

		Begin Transaction
		
			GavGaCols(oGetEta:aCols,oGetEta:aHeader,{},"FSW",bBloco,Nil,3)
			
		End Transaction
		
	EndIf
/*	
	If Type("aSaveMemo")=="A"
	
		aMemosGGAV := aClone(aSaveMemo)
		
	EndIf
	*/
	// Atualiza campos da enchoice de origem

	&(cCpoEtapa) := cCodEta

  		If !Empty(cCpoDscEt)
	
		&(cCpoDscEt) := cDescEta
	
	EndIf
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³GvExcEtapaºAutor  ³Alexandre B. Silva  º Data ³  27/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para exclusão do relacionamento entidade x etapas    º±±
±±º          ³(utilizada pela função GAVETAPAS)                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GvExcEtapa(cEntidade,cCodEnt)

Local aRecFSW	:= {}

Default cEntidade := ""
Default cCodEnt	:= ""

cCodEnt := Padr(cCodEnt,TamSX3("FSW_CODENT")[1]) // Para adequar o tamanho da variavel ao do campo

FSW->(DbOrderNickName("FSW_ENTIDA"))

If FSW->(DbSeek(xFilial("FSW")+cEntidade+cCodEnt))

	// Armazena os recnos da tabela

	FSW->(DbEval(	{ || aAdd(aRecFSW,FSW->(Recno())) }, Nil,;
						{ || FSW->FSW_FILIAL+FSW->FSW_ENTIDA+FSW->FSW_CODENT == xFilial("FSW")+cEntidade+cCodEnt},;
						Nil,Nil,.T.))
						
	Begin Transaction
	
		// Exclui os registros
		aEval(aRecFSW, { | _nRec | ;
								FSW->(DbGoTo(_nRec)),; 
								FSW->(RecLock("FSW",.F.)),;
								FSW->(DbDelete()),;
								FSW->(MsUnlock()) } )
							
		FSW->(FkCommit())
		
	End Transaction

EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVDTULTPF | Autor ³ Alexandre B. Silva  ³ Data ³24/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Traz a data da ultima pre-fatura de um determinado contrato³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GavDtUltPF(cContrato)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GavDtUltPf(cContrato)

Local dDtUltPFat	:= cTod("  /  /  ")
Local aAreaAtu		:= GetArea()
Local aArea			:= BMKArea("FSP,FTP,FSC")
Local cQuery		:= ""

If Select("QRYFTP") > 0

	QRYFTP->(DbCloseArea())
	
EndIf

cQuery := "Select Max(FSP_DATA) FSP_DTULPF "
cQuery += "  From " + RetSqlName("FTP") + " FTP, " + RetSqlName("FSP") + " FSP "
cQuery += " Where FTP.FTP_FILIAL = '" + xFilial("FTP") + "' "
cQuery += "   And FTP.FTP_CONTRA = '" + cContrato + "' "
cQuery += "   And FTP.FTP_ASSUNT = ' ' "
cQuery += "   And FTP.D_E_L_E_T_ = ' ' "
cQuery += "   And FSP.FSP_FILIAL = '" + xFilial("FSP") + "' "
cQuery += "   And FSP.FSP_IDPFAT = FTP.FTP_IDPFAT "
cQuery += "   And FSP.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),'QRYFTP',.T.,.T.)

TCSetField('QRYFTP','FSP_DTULPF','D',8,0)

QRYFTP->(DbGoTop())

If !QRYFTP->(Eof()) // existem pre-faturas para o contrato

	dDtUltPFat := QRYFTP->FSP_DTULPF
	
EndIf

QRYFTP->(DbCloseArea())

BMKArea(aArea)
RestArea(aAreaAtu)

Return dDtUltPFat

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVHORTMK  | Autor ³ Alexandre B. Silva  ³ Data ³03/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o total de horas de um timekeeper em uma data      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GavHorTmk(cTimek,dDtApon,nRecnoFSL)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GavHorTmk(cTimek,dDtApon,nRecnoFSL)

Local nTotHora := 0.00
Local aArea := GetArea()
Local cAdia	:= GetNewPar("MV_GAVHRAD","1") // Se considera apontamentos filhos de adiamento(1=sim,2=nao)

DEFAULT cTimek		:= ""
DEFAULT dDtApon	:= dDataBase
DEFAULT nRecnoFSL := 0

If Select("ZFSL") > 0
	
	ZFSL->(dbCloseArea())
	
Endif

cQuery := "SELECT SUM(FSL_HRCENT) TOTAL "
cQuery += "  FROM "+RetSqlName("FSL") + " FSL "
cQuery += " WHERE FSL.FSL_FILIAL = '"+xFilial("FSL")+"'"
cQuery += "       AND FSL.FSL_TIMEK = '" + cTimek + "'"
cQuery += "       AND FSL.FSL_DATA = '" + DtoS(dDtApon) + "'"
// Validacao de pai de rateio
cQuery += "       AND NOT EXISTS (SELECT FSL_FILIAL "
cQuery += "                         FROM " + RetSqlName("FSL") + " FSL2 "
cQuery += "                        WHERE FSL2.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "                          AND FSL2.FSL_IDPAI = FSL.FSL_MSIDEN "
cQuery += "                          AND FSL2.FSL_STATUS = '2' "
cQuery += "                          AND FSL2.D_E_L_E_T_ = ' ') "
// Fim da validacao de rateio
If nRecnoFSL != 0 // se for alteracao ignora registro atual
	cQuery += "   AND FSL.R_E_C_N_O_ != " + AllTrim(Str( nRecnoFSL )) + " "
EndIf
If cAdia == '2' // Nao considera apontamentos adiados
	cQuery += "   AND FSL.FSL_STATUS != '3' "
EndIf
cQuery += "       AND FSL.D_E_L_E_T_ = ' ' "					

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"ZFSL",.T.,.T.)

TcSetField("ZFSL","TOTAL","N",12,2)

ZFSL->(dbGotop())

If !ZFSL->(Eof())
	nTotHora := ZFSL->TOTAL
Endif

ZFSL->(DbCloseArea())

RestArea(aArea)

Return nTotHora

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVIDIPAD  | Autor ³ Alexandre B. Silva  ³ Data ³31/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o idioma padrao do modulo ja esta configurado. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GavIdiPad(lMostraErr)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametro: lMostraErr => Indica se exibe mensagem de erro quando o idioma nao estiver configurado (padrao=.T.)
*/
Function GavIdiPad(lMostraErr)

Local lRet := !Empty(GetNewPar("MV_GAVIDIP"," "))

DEFAULT lMostraErr := .T.

If !lRet .And. lMostraErr

	MsgStop(STR0023) // "Idioma padrão não configurado. Utilize o cadastro de idiomas para definir o Idioma Padrão."

EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()   ³ Autores ³ Norbert/Ernani/Mansano ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolucao horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function C(nTam)                                                         
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor     
	If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)  
		nTam *= 0.8                                                                
	ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600                
		nTam *= 1                                                                  
	Else	// Resolucao 1024x768 e acima                                           
		nTam *= 1.28                                                               
	EndIf                                                                         
                                                                                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                               
	//³Tratamento para tema "Flat"³                                               
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                               
	If "MP8" $ oApp:cVersion
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
			nTam *= 0.90                                                            
		EndIf                                                                      
	EndIf                                                                         
Return Int(nTam)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ BMKHeader  | Autor ³ Alexandre B. Silva  ³ Data ³26/05/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria aHeader de um alias especifico, com as colunas        ³±±
±±³          ³ solicitadas                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ BMKHeader(cAlias,aCpos)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BMKHeader(cAlias,aCpos)

Local aHeaderTmp	:= aClone(ApBuildHeader(cAlias))
Local nLoop			:= 0
Local nPosCpo		:= 0

Local aHead := {}

For nLoop := 1 to Len(aCpos)

	If (nPosCpo := GdFieldPos(aCpos[nLoop],aHeaderTmp)) > 0
	
		aAdd(aHead,aClone(aHeaderTmp[nPosCpo]))
		
	EndIf
	
Next nLoop

Return aHead



//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³ GAVSLDCX  ºAutor  ³Ronald Piscioneri   º Data ³ 22/12/2006  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³ Calcula o saldo do caixinha na data informada. Tem por fina-º±±
//±±º          ³ lidade retornar o saldo inicial do caixinha na data informa-º±±
//±±º          ³ da. Toda a movimentacao do caixinha e' pesquisada ate' a da-º±±
//±±º          ³ ta informada.                                               º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºParametros³ ExpC1 = Codigo do Caixinha (se nao informado, retorna zero) º±±
//±±º          ³ ExpD2 = Data para o Saldo (se nao informada, usa data atual)º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºRetorno   ³ ExpN1 = Valor do Saldo do Caixinha                          º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ SIGAGAV - Gestao Advocaticia                                º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Function GavSldCx(cCodCx,dData)
Local nSaldo	:= 0						// Acumulador para o saldo a ser retornado
Local aAreaFTE	:= FTE->(GetArea())	// Guarda a area de trabalho atual da tabela FTE
Local aAreaFTF	:= FTF->(GetArea())	// Guarda a area de trabalho atual da tabela FTF

Default cCodCx	:= ""						// Codigo do caixinha
Default dData	:= dDataBase			// Saldo calculado ate' esta data

If cCodCx <> ""

	dbSelectArea("FTE")
	dbSetOrder(6)	//	FTE_FILIAL + FTE_CODCX + DTOS(FTE_DTDIG)
	FTE->(dbGoTop())
	If (dbSeek(xFilial("FTE")+cCodCx))
		If FTE->FTE_DTDIG <= dData
			While FTE->(!EOF()) .And. FTE->FTE_FILIAL == xFilial("FTE") .And. FTE->FTE_CODCX == cCodCx .And. FTE->FTE_DTDIG <= dData
				If FTE->FTE_TIPO == "00" .Or. FTE->FTE_TIPO == "01" // Reposicao de Saldo - Entrada
					nSaldo += FTE->FTE_VALOR
				Else // Saidas
					If Alltrim(FTE->FTE_CHVSE2) == ""
						nSaldo  -= FTE->FTE_VALOR - FTE->FTE_VLRADT
					Else
						//Se possui chave, gerou um titulo e um aporte, e o valor a ser somado deve ser o bruto
						nSaldo  -= FTE->FTE_VALOR
					EndIf
				EndIf
			   FTE->(dbSkip())
			EndDo
		EndIf
	EndIf
		   
	dbSelectArea("FTF")
	dbSetOrder(8)	//	FTF_FILIAL + FTF_CODCX + DTOS(FTF_DTDIG)
	FTF->(dbGoTop())
	If (dbSeek(xFilial("FTF")+cCodCx))
		If FTF->FTF_DTDIG <= dData
			While FTF->(!EOF()) .And. FTF->FTF_FILIAL == xFilial("FTF") .And. FTF->FTF_CODCX == cCodCx .And. FTF->FTF_DTDIG <= dData
				If FTF->FTF_TIPO == "02" // Devolucao de Adiantamento - Entrada
					nSaldo += FTF->FTF_VALOR
				Else
					nSaldo -= FTF->FTF_VALOR
				EndIf
			   FTF->(dbSkip())
			EndDo
		EndIf
	EndIf

EndIf

RestArea(aAreaFTE)
RestArea(aAreaFTF)

Return nSaldo

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³ GAVCODCX  ºAutor  ³Ronald Piscioneri   º Data ³ 22/12/2006  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³ Retorna array com os codigos de caixinha habilitados para o-º±±
//±±º          ³ usuario corrente.                                           º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºParametros³ ExpC1 = Cod. caixinha inicial a ser pesquisado (opcional)   º±±
//±±º          ³ ExpD2 = Cod. caixinha final a ser pesquisado (opcional)     º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºObservacao³ Se nenhum parametro informado, TODOS os caixinhas sao pes-  º±±
//±±º          ³ quisados                                                    º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºRetorno   ³ ExpA1 = Array com os codigos dos caixinhas habilitados      º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ SIGAGAV - Gestao Advocaticia                                º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Function GavCodCx(cCodIni,cCodFim)
Local cFilFTK		:= xFilial("FTK")		//Guarda filial da tabela FTK
Local aAreaFTK		:= FTK->(GetArea())	//Guarda area atual da tabela FTK para retorno ao final da funcao
Local aCxFTK	 	:= {}						//Array unidimensional contendo os caixinha habilitados para o usuario corrente

Default cCodIni	:= ""   					//Caixa Inicial a ser pesquisado
Default cCodFim	:= "ZZZ"					//Caixa Final a ser pesquisado

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os caixas habilitados para o usuario corrente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("FTK")
dbSetOrder(1) //FTK_FILIAL+FTK_CDUSER
If (dbSeek(cFilFTK+__cUserID))
	While FTK->(!EOF()) .And. FTK->FTK_FILIAL == cFilFTK .And. FTK->FTK_CDUSER == __cUserID
      If FTK->FTK_CODCX >= cCodIni
      	If FTK->FTK_CODCX <= cCodFim
				aAdd(aCxFTK, FTK->FTK_CODCX )
			EndIf
		EndIf
		FTK->(dbSkip())
	EndDo
EndIf

RestArea(aAreaFTK)

Return aCxFTK

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³ GAVPALRES ºAutor  ³Alexandre B. Silva  º Data ³ 21/11/2007  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³ Retorna string correspondente ao codigo de palavra reservadaº±±
//±±º          ³ no idioma solicitado.                                       º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºParametros³ ExpC1 = Cod. palavra reservada                              º±±
//±±º          ³ ExpC2 = Idioma a ser pesquisado                             º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºObservacao³ Se o codigo nao for encontrado, retorna ele proprio         º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºRetorno   ³ ExpC1 = Transcricao da palavra reservada                    º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ SIGAGAV - Gestao Advocaticia                                º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Function GavPalRes(cPalavra,cIdioma)

Local aArea := GetArea()

FS0->(DbSetOrder(1))

If FS0->(DbSeek(xFilial('FS0')+PadR(cPalavra,TamSX3('FS0_CODIGO')[1])+cIdioma))

	cPalavra := MSMM(FS0->FS0_CODDES,80,,,3,,,'FS0','FS0_DESCRI',"FTZ")

EndIf

RestArea(aArea)

Return cPalavra

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³ GAVTMKAT  ºAutor  ³Alexandre B. Silva  º Data ³ 11/03/2008  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³ Retorna recno da versao de timekeeper ativo na data informa-º±±
//±±º          ³ da                                                          º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºParametros³ ExpC1 = Codigo do Timekeeper                                º±±
//±±º          ³ ExpD2 = Data a ser consultada                               º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºRetorno   ³ ExpN1 = Recno do registro selecionado                       º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ SIGAGAV - Gestao Advocaticia                                º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Function GavTmkAt(cCodTimek,dDataCons)

Local aArea			:= GetArea()
Local nRet			:= 0
Local cQuery		:= ''
Local cAliasQry	:= GetNextAlias()

DEFAULT cCodTimek := ''
DEFAULT dDataCons := ctod('')

cQuery := "Select R_E_C_N_O_ NUMREC "
cQuery += "  From " + RetSqlName('FSA') + " FSA "
cQuery += " Where FSA_FILIAL = '" + xFilial('FSA') + "' "
cQuery += "   And FSA_CODIGO = '" + cCodTimek + "' "
cQuery += "   And FSA_VIGINI <= '" + DtoS(dDataCons) + "' "
cQuery += "   And ( FSA_VIGFIN = ' ' "
cQuery += "         Or FSA_VIGFIN >= '" +DtoS(dDataCons) + "' ) "
cQuery += "   And D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasQry,.F.,.T.)

TcSetField(cAliasQry,"NUMREC","N",12,0)	

If !(cAliasQry)->(Eof())

	nRet := (cAliasQry)->NUMREC

EndIf

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return nRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Classe    ³ ClsSimNwGet ³ Autor ³ Rodrigo Antonio    ³ Data ³ 27/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÂÄÄÁÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Fabr.Tradicional ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ha Classe ClsSimNwGet tem por funcao simular uma NwGetDados³±±
±±³			 ³no que se diz respeito a sua Acols e a Header, permitindo   ³±±
±±³			 ³ultilizar as funcoes que usaram a NwGetDados:aCols para     ³±±
±±³			 ³processar informacao										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Class ClsSimNwGet
Data aCols
Data aHeader
Data oBrowse
Data nAt
Method Refresh()
MeThod New(aH,aC) 
EndClass         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Method New         ³
//³Inicializa o Objeto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MeThod New(aH,aC,lCriaBrowse) Class ClsSimNwGet 
Default lCriaBrowse := .T.
	::aCols := aC
	::aHeader := AH
	If lCriaBrowse
		::oBrowse := ClsSimNwGet():New(aH,aC,.F.)
	Endif
Return Self
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Method Refresh                           ³
//³Aqui apenas para simular a acao da funcao³
//³equivalente na NwGetDados.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Method Refresh() Class CLsSimNwGet
Return