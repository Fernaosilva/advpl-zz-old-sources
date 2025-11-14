#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data   ³ FNC            ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Leandro Dr.  ³08/12/13³M12RH01         ³Unificacao das Folhas. Projeto Versao 12  ³±±
±±³             ³        ³REQ.: 001973    ³Criacao do Fon"te. Funcoes de calculo      ³±±
±±³             ³        ³                ³utilizadas na rescisao do Brasil          ³±±
±±³Flavio C.    ³09/06/14³TPUOTR     	  ³REPLICA V11 Ajuste p/ tratar nova opcao   ³±±
±±³             ³        ³           	  ³preenchimento do campo X14_RECFAT.	     ³±±  
±±³Raquel Hager ³25/06/14³TPUQVJ     	  ³Replica V11 - Ajuste campo RD_DATPGT e na ³±±
±±³             ³        ³           	  ³funcao fPagMultConEx.	 			     ³±±
±±³Wagner Mobile³23/01/15³TQQXD5     	  ³Calculo de multa por quebra de contrato p/³±±
±±³             ³        ³           	  ³tempo determinado    	 			     ³±±
±±³Allyson M    ³15/10/15³TTJMBX     	  ³Tratamento para abater da garantia de     ³±±
±±³             ³        ³           	  ³comissao as medias de ferias, 13o. e      ³±±
±±³             ³        ³           	  ³aviso previo.                             ³±±
±±³Gustavo M    ³01/12/15³PCDEF-86054  	  ³Correção da busca por pagamentos de 13    ³±±
±±³Allyson M    ³07/12/15³TTYQ63     	  ³Correção da busca por pagamentos de 13    ³±±
±±|Allyson M    |08/12/15|TTQKD1     	  |Tratamento para nao gerar valor negativo  ³±±
±±|             |        |           	  |na rescisao complementar					 ³±±
±±|M. Silveira  |10/12/15|TTXUZU     	  |Correcao na validacao os itens do aPd sem ³±±
±±|             |        |           	  |valor na funcao fAbatPago.                ³±±
±±³Cícero Alves ³28/12/15³TUBXVA          ³Correção nas chamadas da função fGetCodFol³±±
±±³             ³        ³                ³      				     ³±±
±±³Cícero Alves ³28/12/15³TUBQGB          ³Ajuste p/ gerar o valor da 1o. parcela do ³±±
±±³             ³        ³                ³13o. calculada no mesmo mes da rescisao.  ³±±
±±³Allyson M    ³29/12/15³TUCRG2     	  ³Ajuste em fCaraPdR() p/ carregar as verbas³±±
±±³             ³        ³           	  ³dos Ids 0106 e 0107 que estejam no roteiro³±±
±±³             ³        ³           	  ³ADI no calculo de rescisao                ³±±
±±³Allyson M    ³05/01/16³TUCUTQ     	  ³Ajuste em fCal13o() p/ calculo do ID 0114 ³±±
±±³             ³        ³           	  ³p/ nao somar os adicionais do funcionario.³±±
±±³             ³        ³           	  ³Somente ira considerar o Salario ou SalMes³±±
±±³Allyson M    ³14/01/16³TUFEU0     	  ³Ajuste em fCaraPdR() p/ carregar as verbas³±±
±±³             ³        ³           	  ³dos Ids 0106 e 0107 que estejam na SRD e  ³±±
±±³             ³        ³           	  ³no roteiro ADI e no calculo de rescisao   ³±±
±±³Allyson M    ³05/02/16³TUJCHW     	  ³Ajuste em fCaraPdR() p/ carregar as verbas³±±
±±³             ³        ³           	  ³dos Ids 0009 e 0010 que estejam na SRD/RGB³±±
±±³             ³        ³           	  ³e no roteiro ADI p/ o calculo de rescisao.³±±
±±³             ³        ³           	  ³Tambem foi efetuado ajuste p/ trazer as   ³±±
±±³             ³        ³           	  ³mesmas verbas quando estiverem na SRC, ou ³±±
±±³             ³        ³           	  ³seja, adiantamento calculado mas sem ter  ³±±
±±³             ³        ³           	  ³sido feito o fechamento.  				 ³±±
±±³             ³        ³           	  ³Ajuste em fCal13o() p/ calculo do ID 0115 ³±±
±±³             ³        ³           	  ³p/ nao somar os adicionais do funcionario.³±±
±±³             ³        ³           	  ³Somente ira considerar o Salario ou SalMes³±±
±±³Claudinei S.³18/02/2016³TUCD45         ³Incluido novo controle para o Aviso Previo³±±
±±³            ³          ³               ³Trabalhado e Indenizado.                  ³±±
±±³Claudinei S.³29/02/2016³TUCD45         ³Incluido tratamento para gravacao do novo ³±±
±±³            ³          ³               ³campo RG_DTPROAV.                         ³±±
±±³Claudinei S.³07/03/2016³TUCD45         ³Ajuste para nao projetar a data quando o  ³±±
±±³            ³          ³               ³tipo do aviso for N ou D.                 ³±±
±±³Claudinei S.³16/03/2016³TURBCB         ³Ajuste em fAtAvProj() para considerar os  ³±±
±±³            ³          ³               ³dias de aviso para a projeção quando o    ³±±
±±³            ³          ³               ³tempo de casa mais 30 dias completar 1 ano³±±
±±ºClaudinei S.³18/03/2016³TUSEC0         ³Ajustada a fAvProj para não projetar os   ³±±
±±º            ³          ³               ³dias do aviso quando o tipo do aviso na   ³±±
±±º            ³          ³               ³S043 for "N".                             ³±±
±±ºClaudinei S.³21/03/2016³TUUEUC         ³fAvProj para não projetar os dias do aviso³±±
±±º            ³          ³               ³quando o tipo do aviso na S043 = "N" e    ³±±
±±º            ³          ³               ³Projeta Aviso = "N", limpar as variaveis  ³±±
±±º            ³          ³               ³do aviso antes de iniciar outro calculo.  ³±±
±±ºRenan Borges³06/04/2016³TUPGC9         ³Ajuste para levar o FGTS do mes anterior  ³±±
±±º            ³          ³               ³na rescisão quando o tipo de rescisão pos-³±±
±±º            ³          ³               ³suir "S" para o campo "FGTS Mes Ant".     ³±±
±±ºRenan Borges³12/04/2016³TUTXB8         ³Ajuste para carregar campo de data aviso e³±±
±±º            ³          ³               ³numeros de aviso corretamente.            ³±±
±±ºRaquel Hager³20/04/2016³TV0922         ³Ajuste para levar Desconto de Ins Saldo   ³±±
±±º            ³          ³               ³(ID 046) informado da Rescisao Original.  ³±±
±±º            ³          ³               ³Ajuste para não considerar para abatimento³±±
±±º            ³          ³               ³verbas informadas.                        ³±±
±±ºAllyson M.  ³13/06/2016³TVBL05         ³Ajuste em fAtDCump() pois a funcao somente³±±
±±º            ³          ³               ³recebera o parametro lIndeniz e recalcular³±±
±±º            ³          ³               ³as ferias devido mudança nos dias de aviso³±±
±±º            ³          ³               ³previo indenizado						 ³±±
±±º            ³          ³TVJSRJ         ³Ajuste quando carregar os lançamentos da  ³±±
±±º            ³          ³               ³RGB p/ so verificar sequencia quando verba³±±
±±º            ³          ³               ³for do tipo horas						 ³±±
±±³Marcia Moura³06/07/2016³TVMEN0         ³Criacao do controle para RA_HOJORVA, onde   ³±±
±±³            ³         ³                ³sera utilizada media de horas como sal. base³±±
±±³Allyson M   ³08/07/2016³TVPHAJ     	  ³Ajuste em fCal13o() p/ calculo do ID 0115 ³±±
±±³            ³          ³           	  ³p/ somar os adicionais do funcionario	 ³±±
±±³Allyson M   ³18/07/2016³TVNTNE     	  ³Ajuste p/ não checar validação de data de ³±±
±±³            ³          ³           	  ³demissão ao preencher os dias de aviso    ³±±
±±³            ³          ³           	  ³devido ao conceito de poder alterar os    ³±±
±±³            ³          ³           	  ³dias de aviso.    						 ³±±
±±³Allyson M   ³02/08/2016³TVSZUF    	  ³Ajuste em fCaraPdR() p/ considerar dados  ³±±
±±³            ³          ³           	  ³da RGB do período seguinte	 			 ³±±
±±|Claudinei S.|05/08/2016|TVQQXK         |Incluida a função fSdSalHoVa() para tratar|±±
±±|            |          |               |as verbas do grupo 0 (RV_GRPVERB) lançadas|±±
±±|            |          |               |na rescisão, as horas dessas verbas serão |±±
±±|            |          |               |as horas do saldo de salário.             |±±
±±³Allyson M   ³29/08/2016³TVWPD8     	  ³Ajuste em fCaraPdR() p/ considerar dados  ³±±
±±³            ³          ³           	  ³da RGB do período seguinte	 			 ³±±
±±³Allyson M   ³19/09/2016³TVVTPR     	  ³Ajuste p/ recalcular os dias de férias ao ³±±
±±³            ³          ³           	  ³alterar os dias de aviso cumprido		 ³±±
±±³Cícero Alves³29/09/2016³TVAZX2     	  ³Ajuste para considerar os dias informados ³±±
±±³            ³          ³           	  ³no cadastro do sindicato para o aviso pre-³±±
±±³            ³          ³           	  ³vio, mesmo com memos de um ano de casa	 ³±±
±±³Allyson M   ³26/10/2016³TWHDNC     	  ³Ajuste em fCaraPdR() p/ também verificar  ³±±
±±³            ³          ³           	  ³os lançamentos no roteiro de PLR		 	 ³±±
±±³Allyson M   ³08/11/2016³TWIMTS     	  ³Ajuste em fSdSalHoVa() p/ não gerar error ³±±
±±³            ³          ³           	  ³log quando a verba de Id 0033 está na RGB ³±±
±±|Claudinei S.|30/11/2016|MRH-1469       |Ajustada fCal13o() para gerar a verba 1385|±±
±±|            |          |TUQEAR         |para empresas que deixaram a desoneração. |±±
±±ºRenan Borges³13/12/2016³MRH-2409       ³Ajuste para gerar saldo de salario correta³±±
±±º            ³          ³               ³mente quando verbas lançadas estiverem ra-³±±
±±º            ³          ³               ³teadas por centro de custo.               ³±±
±±ºRaquel Hager³17/01/2017³MRH-4934       ³Ajuste na função fAtAvProj para calcular  ³±±
±±º            ³          ³               ³anos de casa com projeção de acordo com o ³±±
±±º            ³          ³               ³mnemônico P_CAVPPROJ.                     ³±±
±±ºRenan Borges³29/03/2017³MRH-8998       ³Ajuste para quando realizar o cancelamento³±±
±±º            ³          ³               ³ da integração da rescisão seja retornado ³±±
±±º            ³          ³               ³aos roteiros originais as verbas integra- ³±±
±±º            ³          ³               ³das. Para a efetivação da correção é neces³±±
±±º            ³          ³               ³sário a integração e cancelamento dos da- ³±±
±±º            ³          ³               ³dos novamente.                            ³±±
±±|Claudinei S.|28/04/2017|MRH-482        |Implementado o cálculo para funcionários  |±±
±±|            |          |               |com regime parcial. fAtAvProj()           |±±
±±|Jônatas A.  |16/05/2017|DRHPAG-396     |Ajustes para correta apuração da garantia |±±
±±|            |          |               |de comissão sobre verbas rescisórias,     |±±
±±|            |          |               |desconsiderando as médias de horas extras.|±±
±±³Eduardo K.  ³06/07/2017³MPRIMESP-10549 ³Ajuste em fCaraPdR() p/ considerar dados  ³±±
±±³            ³          ³           	  ³da RGB do período seguinte	 			 ³±±
±±³Jaqueline L.³21/12/2017³DRHPAG-10333   ³Declaração da varíavel LMETFALV para funci³±±
±±³            ³          ³           	  ³onar igual ao fonte gpem040 na FATAVPROJ	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function fCaraPdR(lSemAnt,aPdCarr)

	Local cCodPd		:= ""
	Local cFilMat		:= SRA->( RA_FILIAL + RA_MAT )
	Local cRGBSeek		:= SRA->( RA_FILIAL + RA_PROCES + RA_MAT )
	Local cSRCSeek		:= ""
	Local cSRDSeek		:= ""
	Local cRotRGB		:= fGetRotOrdinar() + "*" + fGetCalcRot("4") + "*" + fGetCalcRot("2") + "*" + fGetCalcRot("F") //FOL*RES*ADI*PLR
	Local cRotAdi		:= fGetCalcRot("2") //ADI
	Local cRotFol		:= fGetRotOrdinar()
	Local cRotRes		:= fGetCalcRot("4") //RES
	Local cRot132		:= fGetCalcRot("6") //132
	Local cTipo2		:= ""
	Local cPerAtu		:= M->RG_PERIODO + M->RG_SEMANA
	Local cPerSeg		:= SomaMesAno(M->RG_PERIODO) + M->RG_SEMANA
	Local cSeqAux		:= ""
	Local cVerbSalSem	:= ( fGetCodFol( "0031", .F. ) + '*' + fGetCodFol( "0032", .F. ) + '*' + fGetCodFol( "0033", .F. ) )
	Local cVerbasNoDel	:= Iif(cPaisLoc=="ARG", "", (fGetCodFol("0022", .F.)+'*'+fGetCodFol("0023", .F.)) )	//# Verbas de 13.Salario
	Local dDataFer		:= CtoD("")
	Local dDataRef		:= CtoD("//")
	Local lNoRescMes	:= !( cAnoMes == AnoMes(dDataDem) )
	Local lExistParc	:= .F.
	Local lPagSem		:= ( SRA->RA_TIPOPGT == "S" )
	Local lCarrData		:= .F.
	Local nFgtSemAnt	:= 0
	Local nVFgtSemAnt	:= 0
	Local nVCsSemAnt	:= 0
	Local nPosPd		:= 0.00
	Local nPosFer		:= 0
	Local nValAboMs		:= 0.00
	Local nValFerMs		:= 0.00
	Local aAreaRGB		:= {}
	Local aPdAtu		:= {}
	Local aPerAtu		:= {}
	Local aCodFolTran	:= {}
	Local nCont			:= 0
	Local cChaveCodPd	:= ""
	Local nPosLiq		:= 0
	Local nPos			:= 0
	Local nSalDev		:= 0
	Local nHorAux		:= 0

	DEFAULT lSemAnt		:= .T.
	DEFAULT aPdCarr		:= {}

	aPd 				:= aPdCarr
	aPdSemAnt			:= {}		//-- Matriz que armazena lancamentos das semanas anteriors ao pagamento

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega o array aCodFolTran com os codigos de verbas de ferias³
	//³do mes e do mes seguinte que devem ser modificados conforme   ³
	//³fechamento mensal. Sera utilizado quando a rescisao for no mes³
	//³seguinte ao mes em aberto.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	fCargaTrans(@aCodFolTran,aCodFol)


	//CAREGA AS VERBAS INFORMADAS NA RESCISAO ANTRERIOR, QUANDO COMPLEMENTAR
	If cCompl == "S"

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Verifica se a verba de desconto de insuficiencia de saldo (id 46) ja ³
		³foi descontada em alguma rescisao.	Se sim, armazenar este valor para ³
		³nao desconta-lo novament.						                      ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		nPos := aScan(aPdResc,{ |x| x[1] == aCodFol[046,1] .and. x[9] # "D" }) 
		IF nPos > 0                                                            
			nSalDev := aPdResc[nPos,5] 
		EndIF	

		For nCont := 1 to Len(aPdResc)
			If (!(AllTrim(aPdResc[nCont,7]) $ "P*S*A*K*C*R*V*F") .and. aPdResc[nCont,5] <> 0) .Or. aPdResc[nCont,1] == aCodfol[045,1] //045 = insuficiencia de saldo

				// Desconto Insuficiencia de Saldo Informada
				If aPdResc[nCont,1] == aCodfol[046,1] 
					If aPdResc[nCont,7] == "I" .and. aPdResc[nCont,5]-nSalDev > 0
						fIncide(aPdResc[nCont,1]) //Carrega verb no aPDV
						aAdd(aPd,aClone(aPdResc[nCont]))
					EndIf
				Else	
					//insuficiencia de saldo		
					If aPdResc[nCont,1] == aCodfol[045,1] 
						aPdResc[nCont,1] := aCodfol[046,1]
						aPdResc[nCont,5] := aPdResc[nCont,5] - nSalDev
						aPdResc[nCont,7] := "I"
					EndIf			
					fIncide(aPdResc[nCont,1]) //Carrega verb no aPDV
					aAdd(aPd,aClone(aPdResc[nCont]))
				EndIf
			EndIf
		Next nCont
	EndIf

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Posiciona no Funcionario e carrega as Verbas do Movimento em³
	³aPd														 ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	DbSelectARea("RGB")
	DbSetOrder(RetOrder("RGB","RGB_FILIAL+RGB_PROCES+RGB_MAT+RGB_PERIOD+RGB_SEMANA+RGB_ROTEIR+RGB_PD+RGB_CC+RGB_SEQ+DTOS(RGB_DTREF)"))

	If RGB->( DbSeek( cRGBSeek ) )

		While RGB->( !Eof() .and. cRGBSeek == RGB_FILIAL + RGB_PROCES + RGB_MAT )

			If RGB->( ! (RGB_PERIOD + RGB_SEMANA == cPerAtu) .And. ! (RGB_PERIOD + RGB_SEMANA == cPerSeg))
				RGB->(DbSkip())
				Loop
			EndIf

			If RGB->RGB_ROTEIR == cRot132
				If !Empty( aCodFol[290,1] ) .and. aCodFol[290,1] == RGB->RGB_PD
					RGB->( fMatriz(RGB_PD,RGB_VALOR,RGB_HORAS,Space(02),RGB_CC,RGB_TIPO1,RGB_TIPO2,0.00,"",RGB_DTREF ) )
				ElseIf !Empty( aCodFol[291,1] ) .and. aCodFol[291,1] == RGB->RGB_PD
					RGB->( fMatriz(RGB_PD,RGB_VALOR,RGB_HORAS,Space(02),RGB_CC,RGB_TIPO1,RGB_TIPO2,0.00,"",RGB_DTREF ) )
				EndIf

				If aIncres[5] == "S"
					If !Empty( aCodFol[109,1] ) .and. aCodFol[109,1] == RGB->RGB_PD 		//-- Vlr FGTS 13 Salario
						RGB->( fMatriz(RGB_PD,RGB_VALOR,RGB_HORAS,Space(02),RGB_CC,RGB_TIPO1,RGB_TIPO2,0.00,"D",RGB_DTREF ) ) 
					ElseIf !Empty( aCodFol[299,1] ) .and. aCodFol[299,1] == SRI->RI_PD 	//-- Vlr Contr.Social 13 Salario
						RGB->( fMatriz(RGB_PD,RGB_VALOR,RGB_HORAS,Space(02),RGB_CC,RGB_TIPO1,RGB_TIPO2,0.00,"D",RGB_DTREF ) )
					EndIf
				EndIf	
			EndIf

			If !(RGB->RGB_ROTEIR $ cRotRGB)
				RGB->(DbSkip())
				Loop
			EndIf

			If RGB->RGB_ROTEIR == cRotAdi .And. !(RGB->RGB_PD $ aCodFol[106,1] + "/" + aCodFol[107,1])//Rend. Bruto Ir. Anter.##Desc. Ir. Anterior
				RGB->(DbSkip())
				Loop
			EndIf

			//Caso seja roteiro RES e verba importada do Ponto, verifica se existe lançamento de ponto no roteiro FOL, que foi efetuada pelo processo de integração PON x GPE.
			//Caso exista, a verba do roteiro RES será desprezada do cálculo
			If RGB->RGB_ROTEIR == cRotRes .And. RGB->RGB_ROTORI == "PON"
				aAreaRGB := RGB->( GetArea() )
				nHorAux := RGB->RGB_HORAS
				RGB->( DbSetOrder(RetOrder("RGB","RGB_FILIAL+RGB_MAT+RGB_PERIOD+RGB_ROTEIR+RGB_SEMANA+RGB_PD")) )			
				If RGB->( dbSeek( RGB->RGB_FILIAL + RGB->RGB_MAT + RGB->RGB_PERIOD + cRotFol + RGB->RGB_SEMANA + RGB->RGB_PD ) ) .and. RGB->RGB_HORAS == nHorAux
					RestArea( aAreaRGB )
					RGB->(DbSkip())
					Loop
				EndIf			
				RestArea( aAreaRGB )
			EndIf

			aRGBSalv	:= {}
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Inicializa cDel                                             ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			cDel := " "

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Quando Rescisao for Posterior ao Mes em Aberto nao Carregar³
			³ verbas cuja Data de Pagamento seja inferior ao Mes/Ano   da³
			³ Demissao													 ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			If ( RGB->RGB_PERIOD < AnoMes(dDataDem) )
				cDel := "D"
			EndIf

			cCodPd	:= RGB->RGB_PD
			cTipo2	:= RGB->RGB_TIPO2
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para as verbas de ferias do mes seguinte.                           ³
			//³Devem permanecer no movimento quando ocorrer uma rescisao para o proximo mes   ³
			//³sempre que o mes aberto for diferente do mes da rescisao.                      ³
			//³Serao trocados os codigos das verbas do mes seguinte para os codigos das verbas³
			//³de ferias do mes.                                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lNoRescMes
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Despreza as verbas de ferias normais / Base de Ir e Ir mes anterior.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If RGB->RGB_PD $	aCodFol[072,1]+","+aCodFol[075,1]+","+aCodFol[343,1]+","+;
				aCodFol[345,1]+","+aCodFol[077,1]+","+aCodFol[080,1]+","+;
				aCodFol[082,1]+","+aCodFol[159,1]+","+aCodFol[074,1]+","+;
				aCodFol[079,1]+","+aCodFol[084,1]+","+aCodFol[168,1]+","+;
				aCodFol[410,1]+","+aCodFol[016,1]+","+aCodFol[104,1]+","+;
				aCodFol[106,1]+","+aCodFol[107,1]+","+aCodFol[044,1]+","+;
				aCodFol[046,1]
					RGB->(dbskip())
					Loop
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Ajusta a verba de 1a parcela do 13o salario³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cCodPd == aCodFol[022,1]
					cDel		:= " "
					cTipo2		:= "V"
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Ajusta as que tem parcela 99 para que nao  ³
				//³sejam excluidas do movimento.              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If RGB->RGB_PARCEL == 99 .And. RGB->RGB_TIPO2 $"E*G*I"
					cDel		:= " "
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Pesquisa as verbas de ferias e troca os codigos³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
				If (nPosFer := Ascan(aCodFolTran,{|X| x[1] == cCodPd .And. x[3] == "F"})) > 0
					If cCodPd <> aCodFol[232,1]  // Nao somar valor do INSS erias mes seguinte, pois verba e gerada separadamente.
						cCodPd		:= aCodFolTran[nPosFer,2]
						nValFerMs	+= RGB->RGB_VALOR
						cDel		:= " "
						dDataFer	:= RGB->RGB_DTREF
						cTipo2		:= "V"
					EndIf	
				ElseIf (nPosFer := Ascan(aCodFolTran,{|X| x[1] == cCodPd .And. x[3] == "A"})) > 0
					cCodPd		:= aCodFolTran[nPosFer,2]
					nValAboMs	+= RGB->RGB_VALOR
					cDel		:= " "
					dDataFer	:= RGB->RGB_DTREF
					cTipo2		:= "V"
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Pesquisa as verbas de Base de Ir e Ir s/folha  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
				If (nPosFer		:= Ascan(aCodFolTran,{|X| x[1] == cCodPd .and. x[1]$aCodFol[015,1]+","+aCodFol[066,1]+","+aCodFol[043,1]+","+aCodFol[045,1] })) > 0
					cCodPd		:= aCodFolTran[nPosFer,2]
					cDel		:= " "
					dDataFer	:= RGB->RGB_DTREF
					cTipo2		:= "V"
				EndIf
			EndIf

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Se nao Existir a Verba para o Centro de Custo em aPd Carrega³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			cSeqAux := RGB->RGB_SEQ
			While .T.
				If RGB->( ( nPosPd := aScan(aPd,{ |x| x[01] + x[02] + x[03] == cCodPd + RGB_CC + RGB_SEMANA .And. If( RGB->RGB_TIPO1 == "H", x[11] == cSeqAux, .T. ) } ) ) == 0 )

					/*
					ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					³Verifica se Existe Parcelas								 ³
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					lExistParc := RGB->( RGB_PARCEL > 0 .and. RGB_PARCEL < 99 )

					/*
					ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					³Verifica se deve Carregar a Data. Nos Casos em que o Tipo de³
					³Pagamento for igual a "S" as Datas das Semanas Anteriores de³
					³verao ser Carregadas para que as Bases de Imposto de Renda e³
					³INSS sejam Montadas corretamente. Nos Casos de Verba  Deleta³
					³da em aPd nao carregar a Data pois consideraremos que o  efe³
					³tivo pagamento se dara na Rescisao caso o usuario  desmarque³
					³a Delecao													 ³
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					lCarrData := ( ( lPagSem .and. RGB->RGB_SEMANA < cSemana ) .or. ( cDel # "D" ) )

					/*
					ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					³Carrega a verba em aPD utilizando fMatriz					 ³
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					RGB->(;
					fMatriz(;
					cCodPd,;
					IF(lExistParc,RGB_VALOR*RGB_PARCEL,RGB_VALOR),;
					IF(lExistParc,RGB_HORAS*RGB_PARCEL,RGB_HORAS),;
					RGB_SEMANA,;
					RGB_CC,;
					RGB_TIPO1,;
					cTIPO2,;
					RGB_PARCEL,;
					cDel,;
					IF(lCarrData,RGB_DTREF,NIL),;
					,;
					cSeqAux,;
					Nil,;
					Nil,;
					Nil,;
					Nil,;
					Nil,;
					RGB_IDCMPL;
					);
					)                
					If Len(aPd) > 0
						For nCont:= 1 to Len(aPd[1])
							If nCont = 1
								cChaveCodPd	:= aPd[Len(aPd)][nCont]
							EndIf
						Next 
					EndIf
					Exit
				Else
					If RGB->RGB_TIPO1 <> "H"
						aPd[ nPosPd, 04 ]+= RGB->RGB_HORAS
						aPd[ nPosPd, 05 ]+= RGB->RGB_VALOR
						Exit
					Else
						cSeqAux := Soma1(cSeqAux)
					EndIf
				EndIf
			EndDo

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Proximo Registro da RGB                                    ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			RGB->( dbSkip() )

		EndDo

	EndIf

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Somar os Salarios Ja Pagos nas Semanas Anteriores          ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If ( SRA->RA_TIPOPGT = "S" )
		DbSelectArea("SRD")
		DbSetOrder(RetOrder("SRD","RD_FILIAL+RD_MAT+RD_PROCES+RD_ROTEIR+RD_PERIODO+RD_SEMANA"))

		cSRDSeek := SRA->RA_FILIAL + SRA->RA_MAT + SRA->RA_PROCES + fGetRotOrdinar() + cPeriodo

		If DbSeek( cSRDSeek )

			While SRD->(!Eof() .and. RD_FILIAL + RD_MAT + RD_PROCES + RD_ROTEIR + RD_PERIODO == cSRDSeek )

				If ( cCodPd $ cVerbSalSem ) .And. If( SRA->RA_CATFUNC == "S", ( SRD->RD_SEMANA == cSemana ), .T. )
					nSalPgto += SRD->RD_VALOR
				EndIf

				If !Empty(aCodFol[649,1]) .And. SRD->RD_PD == aCodFol[017,1] .And. SRD->RD_SEMANA < cSemana
					nFgtSemAnt	+= SRD->RD_VALOR
				EndIf

				If !Empty(aCodfol[650,1]) .And. SRD->RD_PD == aCodFol[018,1] .And. SRD->RD_SEMANA < cSemana
					nVFgtSemAnt += SRD->RD_VALOR
				EndIf

				If !Empty(aCodfol[651,1]) .And. SRD->RD_PD == aCodFol[298,1] .And. SRD->RD_SEMANA < cSemana
					nVCsSemAnt += SRD->RD_VALOR
				EndIf

				SRD->(DbSkip())
			EndDo
		EndIf
	EndIf

	//Procura o roteiro do adiantamento que foi calculado referente ao periodo de calculo da rescisao
	DbSelectArea("SRC")
	DbSetOrder(RetOrder("SRC","RC_FILIAL+RC_MAT+RC_PROCES+RC_ROTEIR+RC_PERIODO+RC_SEMANA"))

	cSRCSeek := SRA->RA_FILIAL + SRA->RA_MAT + SRA->RA_PROCES + cRotAdi + M->RG_PERIODO + M->RG_SEMANA
	If DbSeek( cSRCSeek )	
		While SRC->(!Eof() .and. RC_FILIAL + RC_MAT + RC_PROCES + RC_ROTEIR + RC_PERIODO + RC_SEMANA == cSRCSeek )
			//Rend. Bruto Ir. Anter.##Desc. Ir. Anterior##IR Adto##Base Adto##Pagto do Adiantamento
			If SRC->RC_PD $ aCodFol[106,1] + "/" + aCodFol[107,1] + "/" + aCodFol[009,1] + "/" + aCodFol[010,1] + "/" + aCodFol[006,1] + "/" + aCodFol[1329,1]
				fMatriz( If( SRC->RC_PD == aCodFol[006,1], aCodFol[007,1], If( SRC->RC_PD == aCodFol[009,1], aCodFol[012,1], SRC->RC_PD ) ), SRC->RC_VALOR, SRC->RC_HORAS, SRC->RC_SEMANA, SRC->RC_CC, SRC->RC_TIPO1, SRC->RC_TIPO2, Nil, Nil, SRC->RC_DATA, Nil, SRC->RC_SEQ )
			EndIf		
			SRC->(DbSkip())
		EndDo
	EndIf

	//Procura o roteiro do adiantamento que ja foi fechado referente ao periodo de calculo da rescisao
	DbSelectArea("SRD")
	DbSetOrder(RetOrder("SRD","RD_FILIAL+RD_MAT+RD_PROCES+RD_ROTEIR+RD_PERIODO+RD_SEMANA"))

	cSRDSeek := SRA->RA_FILIAL + SRA->RA_MAT + SRA->RA_PROCES + cRotAdi + M->RG_PERIODO + M->RG_SEMANA
	If DbSeek( cSRDSeek )	
		While SRD->(!Eof() .and. RD_FILIAL + RD_MAT + RD_PROCES + RD_ROTEIR + RD_PERIODO + RD_SEMANA == cSRDSeek )
			//Rend. Bruto Ir. Anter.##Desc. Ir. Anterior##IR Adto##Base Adto##Desc do Adiantamento
			If SRD->RD_PD $ aCodFol[106,1] + "/" + aCodFol[107,1] + "/" + aCodFol[012,1] + "/" + aCodFol[010,1] + "/" + aCodFol[007,1]  + "/" + aCodFol[1329,1]
				fMatriz( SRD->RD_PD, SRD->RD_VALOR, SRD->RD_HORAS, SRD->RD_SEMANA, SRD->RD_CC, SRD->RD_TIPO1, SRD->RD_TIPO2, Nil, Nil, SRD->RD_DATPGT, Nil, SRD->RD_SEQ )
			ElseIf SRD->RD_PD == aCodFol[006,1] .And. ( ( nPosPd := aScan(aPd,{ |x| x[01] == aCodFol[007,1] } ) ) == 0 )  
				fMatriz( aCodFol[007,1], SRD->RD_VALOR, SRD->RD_HORAS, SRD->RD_SEMANA, SRD->RD_CC, SRD->RD_TIPO1, SRD->RD_TIPO2, Nil, Nil, SRD->RD_DATPGT, Nil, SRD->RD_SEQ )				
			EndIf	
			SRD->(DbSkip())
		EndDo
	EndIf

	//Procura o roteiro de folha pelo IR quando rescisao calculada em periodo seguinte ao em aberto
	DbSelectArea("SRC")
	DbSetOrder(RetOrder("SRC","RC_FILIAL+RC_MAT+RC_PROCES+RC_ROTEIR+RC_PERIODO+RC_SEMANA"))

	If fGetPerAtual( @aPerAtu, xFilial("RCH",SRA->RA_FILIAL), SRA->RA_PROCES, fGetRotOrdinar() ) .And. M->RG_PERIODO > aPerAtu[1, 1]
		cSRCSeek := SRA->RA_FILIAL + SRA->RA_MAT + SRA->RA_PROCES + fGetRotOrdinar() + aPerAtu[1, 1] + M->RG_SEMANA
		If DbSeek( cSRCSeek )	
			While SRC->(!Eof() .and. RC_FILIAL + RC_MAT + RC_PROCES + RC_ROTEIR + RC_PERIODO + RC_SEMANA == cSRCSeek )
				//Base Imposto de Renda##I.R.
				If SRC->RC_PD $ aCodFol[015,1] + "/" + aCodFol[066,1]
					fMatriz( If( SRC->RC_PD == aCodFol[015,1], aCodFol[106,1], aCodFol[107,1] ), SRC->RC_VALOR, SRC->RC_HORAS, SRC->RC_SEMANA, SRC->RC_CC, SRC->RC_TIPO1, "F", Nil, Nil, SRC->RC_DATA, Nil, SRC->RC_SEQ )
				ElseIf SRC->RC_PD $ aCodFol[17,1] + "/" + aCodFol[18,1] + "/" + aCodFol[109,1] + "/" + aCodfol[117,1] + "/" + aCodFol[118,1]
					fMatriz( SRC->RC_PD, SRC->RC_VALOR, SRC->RC_HORAS, SRC->RC_SEMANA, SRC->RC_CC, SRC->RC_TIPO1, "F", Nil, "D", SRC->RC_DATA, Nil, SRC->RC_SEQ )
				EndIf		
				SRC->(DbSkip())
			EndDo
		EndIf
	EndIf

	//Procura o roteiro de folha pelo FGTS mes anterior
	DbSelectArea("SRD")
	DbSetOrder(RetOrder("SRD","RD_FILIAL+RD_MAT+RD_PROCES+RD_ROTEIR+RD_PERIODO+RD_SEMANA"))

	If fGetPerAtual( @aPerAtu, xFilial("RCH",SRA->RA_FILIAL), SRA->RA_PROCES, "RES" )
		cSRDSeek := SRA->RA_FILIAL + SRA->RA_MAT + SRA->RA_PROCES + fGetRotOrdinar() + SubMesAno(aPerAtu[Len(aPerAtu), 1]) + M->RG_SEMANA
		If DbSeek( cSRDSeek )	
			While SRD->(!Eof() .and. RD_FILIAL + RD_MAT + RD_PROCES + RD_ROTEIR + RD_PERIODO + RD_SEMANA == cSRDSeek )
				If SRD->RD_PD $ aCodFol[17,1] + "/" + aCodFol[18,1] + "/" + aCodFol[109,1] + "/" + aCodfol[117,1] + "/" + aCodFol[118,1]
					fMatriz( SRD->RD_PD, SRD->RD_VALOR, SRD->RD_HORAS, SRD->RD_SEMANA, SRD->RD_CC, SRD->RD_TIPO1, "F", Nil, "D", SRD->RD_DATPGT, Nil, SRD->RD_SEQ )
				EndIf		
				SRD->(DbSkip())
			EndDo
		EndIf
	EndIf

	//-- Geracao da verba de ferias pagas no mes anterior
	If lNoRescMes
		If nValFerMs > 0
			fMatriz(aCodFol[164,1],nValFerMs,,,,,"V",,,dDataFer,,,)
		EndIf
		If nValAboMs > 0
			fMatriz(aCodFol[1449,1],nValAboMs,,,,,"V",,,dDataFer,,,)
		EndIf		
	EndIf

	//-- Se pagamento Semanal e deve separar a semana, esta opcao ocorre no calculo de 
	//--rescisao inidividual, na rescisao coletiva não deve seprar a semana
	If ( lPagSem )  .And. !(lSemAnt)

		Aeval(aPd,{ |x| If ( x[3] < cSemana, Aadd(aPdSemAnt,aClone(x)),Aadd(aPdAtu,Aclone(x)) ) })
		//-- Limpar Marca de Deletado do Array Anterior.
		//--	Aeval(aPdSemAnt,{ |x|  x[9] := " " })

		//-- Salavar a Matriz com as verbas da semana de calculo.
		aPd := aClone(aPdAtu)	
		If !Empty(aCodFol[649,1]) .And. nFgtSemAnt > 0
			fMatriz(aCodFol[649,1],nFgtSemAnt,,,,,"V",,,,,,)
		EndIf
		If !Empty(aCodfol[650,1]) .And. nVFgtSemAnt > 0
			fMatriz(aCodFol[650,1],nVFgtSemAnt,,,,,"V",,,,,,)
		EndIf
		If !Empty(aCodfol[651,1]) .And. nVCsSemAnt > 0
			fMatriz(aCodFol[651,1],nVCsSemAnt,,,,,"V",,,,,,)
		EndIf

	EndIf

Return( NIL )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fCarFgtsR ³ Autor ³ Equipe RH             ³ Data ³25/07/2000³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Busca FGTS Depositado e FGTS Mes Anterior                   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fCarFgtsR()                                                 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ Generico                                                   ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fCarFgtsR()

	Local cNom		:= ""                 
	Local cAnoMes	:= ""
	Local dDataD 	:= If (Type("dDataDem1") # "U" , dDataDem1, dDataDem) 
	Local nFgtsDep 	:= 0
	Local nPos		:= 0
	Local nVFGTSant	:= 0
	Local nBFGTSant	:= 0 
	Local nCont		:= 0

	//--Montagem da data de Busca do Saldo sempre um mes antes da data da rescisao.
	If Month(dDataD) = 1
		cAnoMes	:= StrZero(Year(dDataD)-1,4)+"11"
	ElseIf Month(dDataD) = 2
		cAnoMes	:= StrZero(Year(dDataD)-1,4)+"12"
	Else	
		cAnoMes	:= StrZero(Year(dDataD),4)+StrZero(Month(dDataD)-2,2)
	EndIf	

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Busca no Arquivo SRS - Saldos FGTS o FGTS Depositado       ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If aIncRes[7] == "S"
		cNom := Alias()
		dbSelectArea("SRS")
		If aCodfol[118,1] # Space(3)
			SRS->( MsSeek( SRA->RA_FILIAL + SRA->RA_MAT + cAnoMes , .T.) )
			While !Eof() .and. SRA->RA_FILIAL + SRA->RA_MAT == SRS->RS_FILIAL + SRS->RS_MAT
				If SRS->RS_ANO+SRS->RS_MES <= MesAno(dDataDem1)
					nFgtsDep := SRS->RS_SALATU
				EndIf
				dbSelectArea("SRS")					
				dbSkip()
			EndDo
		EndIf
		If nFgtsDep > 0
			If aScan(aPd,{ |X| X[1] = aCodFol[118,1] .and. X[9] # "D" .And. X[7] # 'I' } ) = 0
				fMatriz(aCodFol[118,1],nFgtsDep, ,cSemana, ,"V","R")
			EndIf
		EndIf
		dbSelectArea(cNom)
	EndIf

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Fgts Mes Anterior e Fgts mes 13 salario                    ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If aIncRes[5] == "S"

		If ( nPos :=  aScan(aPd,{ |X| X[1] == aCodFol[18,1]  } ) ) > 0 		//-- Vlr FGTS Deposito
			nVFGTSant	+= aPd[nPos,5]

		ElseIf ( nPos :=  aScan(aPd,{ |X| X[1] == aCodFol[17,1]  } ) ) > 0 	//?- Base FGTS Deposito
			If SRA->RA_PERFGTS > 0
				nPFgts 	:= (SRA->RA_PERFGTS / 100)
			Else
				nPFgts 	:= If (SRA->RA_TPCONTR$ " *1", aInssEmp[4,1] , aInssEmp[4,2])
			EndIf
			nVFGTSant	+= NoRound((aPd[nPos,5] * nPFgts),2)
		EndIf
		If (nPos:=  aScan(aPd,{ |X| X[1] == aCodFol[109,1]  } )	) > 0 		//-- Vlr FGTS 13§ Salario
			nVFGTSant	+= aPd[nPos,5]
		EndIf	

		If nVFGTSant > 0  .and. aCodfol[117,1] # Space(3)					//-- Vlr FGTS Mes Anterior
			fMatriz(aCodFol[117,1],nVFGTSant )
		EndIf
	EndIf

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao   ³DiasTrabResºAutor  ³RH                  º Data ³  04/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.    ³ Verifica se a demissao ocorreu no mesmo mes/ano da admissao º±±
±±º         ³ e retorna os dias trabalhados.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso      ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function DiasTrabRes(DiasTrab)

	Local aDiasPer	:= {}
	Local lBissexto := ( Mod( Year(dDatadem), 4 ) == 0 )
	Local bUltDia	:= { || If( lBissexto, 29, 28 ) }
	Local nCount	:= 0
	Local nDiasSem 	:= 0

	If (SRA->RA_CATFUNC $ "M*C*E" .Or. (SRA->RA_TIPOPGT == "M" .And. SRA->RA_CATFUNC $"I*J") .Or.;
	(SRA->RA_CATFUNC == "T" .And. SRA->RA_TIPOPGT == "M" .And. cDiasMes == "N") ) .And. ;
	(Day(dDatadem) > 30 .Or. (Month(dDataDem) == 2 .And. Day(dDataDem)>=Eval(bUltDia)))
		If MesAno(SRA->RA_ADMISSA) == MesAno(dDatadem) .and. DAY(SRA->RA_ADMISSA) # 1
			DiasTrab := nDiasP
		Else
			DiasTrab := nDiasC
		EndIf
	ElseIf (SRA->RA_CATFUNC $ "S*T" .And. SRA->RA_TIPOPGT == "S" )

		If nPosSem > 0

			aDiasPer	:= aClone( aPeriodo[ nPosSem, 5 ] )		//Informacoes dos Dias do Periodo selecionado
			nDiasSem 	:= Len( aPeriodo[ nPosSem, 5 ] )		//Qtde. total de dias da semana

			For nCount := 1 To nDiasSem

				If ( ( Day( aPeriodo[ nPosSem, 3 ] ) + nCount -1 ) <= Day( dDataDem ) ) .And.;
				( If( MesAno( SRA->RA_ADMISSA ) == MesAno( dDataDem ), ( ( Day( aPeriodo[ nPosSem, 3 ] ) + nCount -1 ) >= Day( SRA->RA_ADMISSA ) ), .T. ) )
					If aDiasPer[ nCount, 2 ] == "1"
						DiasTrab += 1
					ElseIf aDiasPer[ nCount, 2 ] $ "3*4"
						DiasDsr += 1
					EndIf
				EndIf
			Next nCount
		Else
			DiasTrab := Day(dDataDem)
		EndIf
	Else
		DiasTrab := Day(dDataDem)
	EndIf

Return

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³BuscaMed 	³ Autor ³ Equipe Advanced RH  ³ Data ³04/03/2002³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Buscar os Valores de Medias Geradas Pela GpexMed()   		³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³BuscaMed(nMedFerv,nMedFerp,nMed13o,nMedAviso,nDesc13)		³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL 														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³GPEM040   												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function BuscaMed(nMedFerv,nMedFerp,nMed13o,nMedAviso,nDesc13,nMedDobra)

	Local nDsrm_fv := nDsrm_fp := nDsrm_av := nDsrm_13 := 0.00
	Local nMedPer  := nMedIns  := nBasePer := nBasIns  := 0.00
	Local cTipMed,nPosDsr,k
	Local nDiasFer	  := aTabFer[3]
	Local nAnos	   	  :=	0
	Local cMesAnoRef  := cAnoMes // Mnemonico com o Mes/Ano Referencia
	Local nDsrHrsAtiv := 0
	Local nPosSemana  := 0
	Local nPosValor   := 0
	Local nPosMed	  := 0
	Local nMedAux	  := 0
	Local lCalInV	  := ( cPaisLoc == "BRA" .And. SRA->RA_ADCINS $ "2*3*4" .and. Posicione("RCE",1,xFilial("RCE")+SRA->RA_SINDICA,"RCE_BCALIN") == "3")
	Local lCalPerV	  := cPaisLoc == "BRA" .And. SRA->RA_ADCPERI == "2" .and. Posicione("RCE",1,xFilial("RCE")+SRA->RA_SINDICA,"RCE_BCALPE") == "2"
	Local nMedFp	  := 0

	//Calcula adicionais sobre medias quando configuracao do sindicato e Salario + Verbas	
	P_ADISMED := If( Type("P_ADISMED") == "U", .T., P_ADISMED )

	If cPaisLoc == "PAR"
		IF Year(dDataBase) - Year(SRA->RA_NASC) <= 17  .Or. ;
		(Year(dDataBase) - Year(SRA->RA_NASC) == 18 .And.;
		Substr(Dtos(dDataBase),5,4) <=Substr(Dtos(SRA->RA_NASC),5,4))
			nDiasFer	:=	aTabFer[3]
		Else		
			nAnos	:= (Year(dDataBase) - Year(SRA->RA_ADMISSA)) - If(Substr(Dtos(dDataBase),5,4) <= Substr(Dtos(SRA->RA_ADMISSA),5,4),1,0 )
			Do Case
				Case nAnos > 10
				nDiasFer	:=	aTabFer[3]
				Case nAnos > 5 .And. nAnos <= 10
				nDiasFer	:=	18
				Case nAnos <= 5
				nDiasFer	:=	12
			EndCase					
		EndIf
	ElseIf cPaisLoc == "CHI"
		nAnos	:= (Year(dDataBase) - Year(SRA->RA_ADMISSA)) - If(Substr(Dtos(dDataBase),5,4) <= Substr(Dtos(SRA->RA_ADMISSA),5,4),1,0 )
		nDiasFer	:=	15
		If nAnos >= 13
			nDiasFer	+=	Int((nAnos-10)/3)
		EndIf
	EndIf	

	dbSelectArea("TRP")
	If dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + "3" + "997" + "9598" )
		nDesc13 := TRP->RP_VALATU
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a rescisao for no mes seguinte ao mes que esta aberto  ³
	//³soma o valor da 1a parcela paga nas ferias na variavel de ³
	//³desconto da 1a parcela do 13o salario e exclui a verba de ³
	//³1a parcela que esta no aPd quando esta verba foi gerada   ³
	//³pelo sistema ("V").                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !( cMesAnoRef == MesAno( dDataDem ) ) .And. !lRecRes
		If Type("oSrr") == "U"
			Aeval(aPd,{|x| nDesc13 += If(x[1] == aCodFol[022,1] .And. x[3] == cSemana,x[5],0)})
			Aeval(aPd,{|x| x[9] := If(x[1] == aCodFol[022,1] .And. x[3] == cSemana .And. x[7] == "V","D",x[9])})
		Else
			nDesc13 := FO_SOMAALLREGS(@&cObjeto,cCpoValor,{cCpoPd,cCpoNPagto},{FGETCODFOL("0022"),cSemana})
		EndIf
	ElseIf !( cMesAnoRef == MesAno( dDataDem ) ) .And. lRecRes .And. Type("aCols") == "A" .And. nDesc13 == 0
		nPosSemana	:= GdFieldPos("RR_SEMANA")
		nPosValor 	:= GdFieldPos("RR_VALOR")
		Aeval(aCols,{|x| nDesc13 += If(x[1] == aCodFol[116,1] .And. x[nPosSemana] == cSemana,x[nPosValor],0)})
		Aeval(aCols,{|x| nDesc13 += If(x[1] == aCodFol[183,1] .And. x[nPosSemana] == cSemana,x[nPosValor],0)})
	EndIf

	dbSelectArea("TRP")
	If dbSeek( SRA->RA_FILIAL + SRA->RA_MAT )
		While ! Eof() .and. SRA->RA_FILIAL+SRA->RA_MAT = TRP->RP_FILIAL+TRP->RP_MAT
			IF TRP->RP_PD > "900"
				dbSkip( 1 )
				Loop
			EndIf
			IF TRP->RP_TIPO $ "156789" .and. TRP->RP_DATARQ = "99MD"
				nDsrm_fv += TRP->RP_VALATU				
			ElseIf TRP->Rp_TIPO $ "2" .and. TRP->RP_DATARQ = "9999"
				nDsrm_fp += TRP->RP_VALATU
			ElseIf TRP->RP_TIPO $ "3" .and. TRP->RP_DATARQ = "9999"
				nDsrm_13 += TRP->RP_VALATU
			ElseIf TRP->RP_TIPO $ "4" .and. TRP->RP_DATARQ = "9999"
				nDsrm_av += TRP->RP_VALATU
			EndIf
			dbSkip(1)
		EndDo

		If cPaisLoc == "ARG"
			lFerVen := ( FTABELA("S012",VAL(CTIPRES),9) == "S" )
			lFerPro := lFerVen
			l13Sal  := ( FTABELA("S012",VAL(CTIPRES),10) == "S" )
			lAviso  := ( FTABELA("S012",VAL(CTIPRES),7) == "S" )
		ElseIf !Empty(aIncRes)
			lFerVen := ( aIncRes[8] = "S" )
			lFerPro := lFerVen
			l13Sal  := ( aIncRes[9] = "S" )
			lAviso  := ( aIncRes[10] = "S" )
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calculo do Dsr s/ Medias                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nDsrm_fv := IF(nDsrm_fv > 0.00 .and. lFerVen,(nDsrm_fv * Descanso) / Normal,0.00)
		nDsrm_fp := IF(nDsrm_fp > 0.00 .and. lFerPro,(nDsrm_fp * Descanso) / Normal,0.00)
		nDsrm_13 := IF(nDsrm_13 > 0.00 .and. l13Sal	 ,(nDsrm_13 * Descanso) / Normal,0.00)
		nDsrm_av := IF(nDsrm_av > 0.00 .and. lAviso ,(nDsrm_av * Descanso) / Normal,0.00)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Media de Ferias Vencidas (Tratamento de Mais de Um Periodo)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For k := 1 To 6
			cTipMed	:= Str( IF(k ==1, 1,k+3), 1)
			IF dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + cTipMed + "999" + "99MD" )
				nMedAux  := TRP->RP_VALATU + IF(k = 1,nDsrm_fv,0) + fDsrHrsAtiv(cTipMed,aCodFol)
				nMedFerv += nMedAux
				If Type("aPerMedia") != "U" .and. ( nPosMed := aScan(aPerMedia, {|x| x[1] = cTipMed}) ) > 0
					aPerMedia[nPosMed,4] += nMedAux
				EndIf			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calcula Peric./Insalub Sobre Verba de Medias  incidencia   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nMedPer := nMedIns := 0.00
				FMedPerIns(@nMedPer,@nMedIns,cTipMed,SalHora,Val_BInsal,aCodFol,,,,P_ADISMED)
				nMedFerv += (nMedPer+nMedIns)
				//-- Iguala a media do primeiro periodo para pagamento da Dobra se houver
				If K = 1
					nMedDobra := nMedFerv
				EndIf	
				If nGComisFv > 0
					nGComisFv := If(nMedFerv > nGComisFv, 0, nGComisFv - nMedFerv)
					If dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + cTipMed + "999" + "98MD" )
						If lMesAtu
							nGComisFv += TRP->RP_VALATU + IF(k = 1,nDsrm_fv,0)
						EndIf
					EndIf
				Endif
			EndIf
		Next k
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Media de Ferias Proporcionais                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("TRP")
		If dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + "2" + "999" + "9999" )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Salva Registro da Media                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nRecFerp := Recno()
			nMedPer := nMedIns := 0.00

			If lCalInV .or. lCalPerV

				nBasPer := nBasIns := 0.00

				If lCalInV //Insalubridade sobre verbas

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Soma Para Ferias Verbas Devem Ser Somadas Per. S/ Media    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Type("oSrr") == "U"
						aEval( aPd ,{ |X| SomaInc(X,10,@nBasIns,8,"S", , , , ,aCodFol) })
					Else
						nBasIns := FO_SOMAINCSRV(@&cObjeto,cCpoValor,{"RV_INSALUB","RV_MEDFER"},{"S","S"})
					EndIf
					nBasIns  := (nBasIns /  12 )
				EndIf

				If lCalPerV //Periculosidade sobre verbas
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Soma Para Ferias Verbas Devem Ser Somadas Per. S/ Media    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Type("oSrr") == "U"
						aEval( aPd ,{ |X| SomaInc(X, 9,@nBasPer,8,"S", , , , ,aCodFol) })
					Else
						nBasPer := FO_SOMAINCSRV(@&cObjeto,cCpoValor,{"RV_PERICUL","RV_MEDFER"},{"S","S"})
					EndIf
					nBasPer  := (nBasePer / 12)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calcula Peric./Insalub Verba de Medias Tem Incidencia      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nMedPer := nMedIns := 0.00
				FMedPerIns(@nMedPer,@nMedIns,"2",SalHora,Val_BInsal,aCodFol,'9999',nBasPer,nBasIns,P_ADISMED)
				dbGoto(nRecFerp)
			EndIf

			nDsrHrsAtiv := fDsrHrsAtiv("2",aCodFol,"9999") //Calculo do DSR / Horas Atividade de professores

			lDFerAvi := !(SRG->RG_DFERAVI == 0 .and. nDiasAv > 0 .and. cCompl == "S")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ A rotina de media gera os periodos de acordo com a data de demissao sem   ³
			//³ o aviso previo e o periodo para media pode ser proporcional e com o aviso ³
			//³ as ferias mudou de proporcional para vencidas e a media ficou gravada no  ³
			//³ periodo proporcional, nessa situacao utilizar media proporcional para o   ³
			//³ calculo das ferias vencidas.                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lDFerAvi
				If ( (nDFerV == 0 .And. nMedFerv = 0) .Or. (nDFerV > 0 .And. (nDFerA + nDFerInd ) == aTabFer[3]) ) .And. nDFerA > 0 .And. nDFerVen > 0
					nMedFerv := TRP->RP_VALATU + nDsrm_fp + nMedPer + nMedIns + nDsrHrsAtiv
				ElseIf cMedDir == "S"
					nMedFerp := ( TRP->RP_VALATU + nDsrm_fp + nMedIns + nMedPer + nDsrHrsAtiv )
				Else
					nMedFerp := (( (TRP->RP_VALATU + nDsrm_fp + nMedPer + nMedIns + nDsrHrsAtiv) * M->RG_DFERPRO ) / nDiasFer )
				EndIf
			Else
				IF cMedDir == "S"
					nMedFerp := ( TRP->RP_VALATU + nDsrm_fp + nMedIns + nMedPer + nDsrHrsAtiv )
				Else 
					//Para o calculo da media, devemos considerar os dias de aviso, limitando a 30 dias
					nMedFp := ( (TRP->RP_VALATU + nDsrm_fp + nMedPer + nMedIns + nDsrHrsAtiv) * M->RG_DFERPRO ) / nDiasFer
					nMedFerp := (( (TRP->RP_VALATU + nDsrm_fp + nMedPer + nMedIns + nDsrHrsAtiv) * Min(M->RG_DFERPRO + M->RG_DFERAVI,30) ) / nDiasFer )
				EndIf
			EndIf	
			If nGComisFp > 0
				nGComisFp := If(nMedFp > nGComisFp, 0, nGComisFp - nMedFp)
				If dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + "2" + "999" + "9899" )
					If lMesAtu
						nGComisFp += TRP->RP_VALATU
					EndIf
				EndIf
			Endif
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Media de 13§ Salario                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("TRP")
		IF dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + "3" + "999" + "9999" )
			nRec13 := Recno()
			nMedPer := nMedIns := 0.00
			If lCalInV .or. lCalPerV
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Soma Para 13§ Verbas Devem Ser Somadas Para Per. S/ Media  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nBasPer := nBasIns := 0.00

				If lCalInV
					If Type("oSrr") == "U"
						aEval( aPd ,{ |X| SomaInc(X,10,@nBasIns,7,"S", , , , ,aCodFol) })
					Else
						nBasIns := FO_SOMAINCSRV(@&cObjeto,cCpoValor,{"RV_INSALUB","RV_MED13"},{"S","S"})
					EndIf
					nBasIns := (nBasIns /  12 )
				EndIf
				If lCalPerV
					If Type("oSrr") == "U"
						aEval( aPd ,{ |X| SomaInc(X, 9,@nBasPer,7,"S", , , , ,aCodFol) })
					Else
						nBasPer := FO_SOMAINCSRV(@&cObjeto,cCpoValor,{"RV_PERICUL","RV_MED13"},{"S","S"})
					EndIf
					nBasPer  := (nBasePer / 12)
				EndIf			

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calcula Peric./Insalub Verba de Medias Que Tem Incidencia  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FMedPerIns(@nMedPer,@nMedIns,"3",SalHora,Val_BInsal,aCodFol,'9999',nBasPer,nBasIns,P_ADISMED)
				dbGoto(nRec13)
			EndIf
			nMed13o := TRP->RP_VALATU + nDsrm_13 + nMedPer + nMedIns + fDsrHrsAtiv("3",aCodFol,"9999")
			If nGComis13 > 0
				nGComis13 := If(nMed13o > nGComis13, 0, nGComis13 - nMed13o)
				If dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + "3" + "999" + "9899" )
					If lMesAtu
						nGComis13 += TRP->RP_VALATU
					EndIF
				EndIf
			Endif
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faltas 13§ Salario                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("TRP")
		IF dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + "3" + "998" + "9998" )
			nAvosFal13  := TRP->RP_HORAS
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Media Aviso Previo                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("TRP")
		IF dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + "4" + "999" + "9999" )
			nRecAv  := Recno()
			nMedPer := nMedIns := 0.00
			If lCalInV .or. lCalPerV
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Soma Para Aviso Verbas Devem Ser Somadas Para Per. S/ Media³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nBasPer := nBasIns := 0.00
				If dDataDem - SRA->RA_ADMISSA < 365
					If lCalInV
						If Type("oSrr") == "U"
							aEval( aPd ,{ |X| SomaInc(X,10,@nBasIns,23,"S", , , , ,aCodFol) })
						Else
							nBasIns := FO_SOMAINCSRV(@&cObjeto,cCpoValor,{"RV_INSALUB","RV_MEDAVI"},{"S","S"})
						EndIf
						nBasIns  := (nBasIns /  12 )
					EndIf
					If lCalPerV
						If Type("oSrr") == "U"
							aEval( aPd ,{ |X| SomaInc(X, 9,@nBasPer,23,"S", , , , ,aCodFol) })
						Else
							nBasPer := FO_SOMAINCSRV(@&cObjeto,cCpoValor,{"RV_PERICUL","RV_MEDAVI"},{"S","S"})
						EndIf
						nBasPer  := (nBasePer / 12)
					EndIf

				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calcula Peric./Insalub Verba de Medias Que Tem Incidencia  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nMedPer := nMedIns := 0.00
				FMedPerIns(@nMedPer,@nMedIns,"4",SalHora,Val_BInsal,aCodFol,'9999',nBasPer,nBasIns,P_ADISMED)
				dbGoto(nRecAv)
			EndIf
			nMedAviso   := TRP->RP_VALATU + nDsrm_av + nMedPer + nMedIns + fDsrHrsAtiv("4",aCodFol,"9999")
			If nGComisAv > 0
				nGComisAv := If(nMedAviso > nGComisAv, 0, nGComisAv - nMedAviso)
				If dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + "4" + "999" + "9899" )
					nGComisAv += TRP->RP_VALATU
				EndIf
			Endif
		EndIf
	EndIf

Return( NIL )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³fCal13o 	³ Autor ³ Equipe Advanced RH  ³ Data ³04/03/2002³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Apurar os Valores de 13o. na Rescisao						³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fCal13o(aPd,aCodfol,nMed13o)								³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL 														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³GPEM040   												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fCal13o( aPd , aCodfol , nMed13o )

	Local aAfastD	:= {}
	Local aAfastO	:= {}
	Local aCodBenef	:= {}
	Local aPdBkp	:= {}
	Local aCodBen131:= {}
	Local aTabS033	:= {}
	Local cAnoRef	:= Val(SubStr(cAnoMes,1,4))
	Local cMesRef	:= Val(substr(cAnoMes,5,2))
	Local cAnoDemi  := Year(dDataDem)
	Local cDesFol	:= GetMvRH("MV_DESFOL",,"")
	Local cOneFol	:= If (Type("P_FDESFOL") # "U", P_FDESFOL, "")
	Local cRecFatEmp:= ""
	Local cSRCKey	:= ""
	Local cSRDKey	:= ""
	Local dDataAux	:= CtoD('01/01/'+StrZero(Year(dDataDem)) , "DDMMYY")
	Local dDataDes	:= CtoD("//")
	Local dDataOne	:= CtoD("//")
	Local dDtPago13	:= CtoD("//")
	Local n132Pago	:= 0.00
	Local n131Pago	:= 0.00
	Local n13oMed	:= 0.00
	Local n13oMedM	:= 0.00
	Local n13oVal	:= 0.00
	Local n13oValM	:= 0.00
	Local nAvosAv	:= 0.00
	Local nAvosAf	:= 0.00
	Local nAvosAfD	:= 0.00
	Local nAvosAfO	:= 0.00
	Local nAvosDes	:= 0.00
	Local nAvosOne	:= 0.00
	Local nAvosDesc	:= 0.00
	Local nAvosF13D := 0.00
	Local nAvosF13O	:= 0.00
	Local nFalADes	:= 0.00
	Local nFalAOne	:= 0.00
	Local nFgts2Pa	:= 0
	Local nPosSB	:= 0
	Local nMed13Av	:= nMed13o
	Local nMed13Des	:= nMed13o
	Local nMed13One	:= nMed13o
	Local nMed13oM	:= nMed13o
	Local nVal13	:= 0.00
	Local nVal13M	:= 0.00
	Local nVal13Des	:= 0.00
	Local nVal13One	:= 0.00
	Local nVal1aP	:= 0
	Local nUltDOne	:= 0
	Local nValAux	:= 0
	Local nBase13	:= 0
	Local lProj		:= .T.
	Local AuxSal	:= 0
	Local AuxSal1	:= 0
	Local lIntermite:= SRA->RA_TPCONTR == "3" // Contrato intermitente
	Local LVB13MAT	:= ( Len( aCodfol ) >= 1447 .And. !Empty(aCodFol[1446,1]) .And. !Empty(aCodFol[1447,1])  )
	Local nBaseAux	:= 0
	Local nI		:= 0
	Local nX		:= 0
	Local Aconvoc	:= {}
	Local lExecXMED	:= .F.
	
	If Type( "nAvosFal13" ) == "U"
		Private nAvosFal13 := 0.00
	EndIf

	If RCE->(ColumnPos( "RCE_PRJAVT")) > 0
		If (fDesc( "RCE", SRA->RA_SINDICA, "RCE_PRJAVT" )) == "2"
			lProj := .F.
		Endif
	Else
		lProj := .T.
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpa a variavel do numero de avos e array dos afastados   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nAvos  	:= 0.00
	nAvosDes:= 0.00
	nAvosOne:= 0.00
	aAfast 	:= {}
	nInssP 	:= 0  
	nBAtLim	:= 0
	nBAcLim	:= 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Funcao que Retorna os Avos do Funcionario                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	fAvos13(@nAvos,dDataDem,@nAvosFal13,nFalAtuD,,dDataDem)
	
	If cPaisLoc == "BRA"
		If ! lIntermite
			cRecFatEmp := If( SRA->RA_TPCONTR $ " *1", aInssEmp[27,1] , aInssEmp[27,2] )
			If ( SubStr ( cOneFol, 1, 4 ) ==  StrZero( cAnoRef,4 )) .And. ( StrZero ( cMesRef,2) >= SubStr ( cOneFol, 5, 2 ) )
				fCarrTab( @aTabS033, "S033", dDataDem )
				dDataOne := cToD( "01/" + SubStr( cOneFol, 5, 2 ) + "/" + SubStr( cOneFol, 1, 4 ) )
				nUltDOne := F_ULTDIA(dDataOne)
				dDataOne := cToD( Str(nUltDOne,2) + "/" + SubStr( cOneFol, 5, 2 ) + "/" + SubStr( cOneFol, 1, 4 ) )
				dDataOne := If( dDataOne > dDataDem, dDataDem, dDataOne )
				fAvos13(@nAvosOne,dDataOne,@nAvosF13O,nFalAtuD,,dDataDem)
				fRetAfas(dDataAux,dDataOne,"13",@nAvosAfO,,,@aAfastO,,,,,.T.,nFalAOne)
				nAvosOne := Max( nAvosOne - nAvosAfO , 0 ) //Abater Afastamentos	
			ElseIf ( StrZero(cAnoRef,4) <=  SubStr( cDesFol, 1, 4 )) .And.  cRecFatEmp $ "S*M*C" 
				dDataDes := cToD( "01/" + SubStr( cDesFol, 5, 2 ) + "/" + SubStr( cDesFol, 1, 4 ) )	
				dDataDes := If( dDataDes > dDataDem, dDataDem, dDataDes )
				fAvos13(@nAvosDes,dDataDes,@nAvosF13D,nFalAtuD,,dDataDes)
				fRetAfas(dDataAux,dDataDes,"13",@nAvosAfD,,,@aAfastD,,,,,.T.,nFalADes)
				nAvosDes := Max( nAvosDes - nAvosAfD , 0 ) //Abater Afastamentos	
			EndIf
			if ( SRA->RA_CATFUNC == "H" .AND. LHOJORVA )
				AuxSal := salario
				AuxSal1 := SalMes
				salario := nSalMes13
				SalMes := nSalMes13
			Endif
		Else
			// Os avos não serão usados no cálculo quando o contrato for intermitente, irá aparecer apenas como referência
			nAvos := 1
		EndIf 
		
	EndIf

	If ! lIntermite
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retornar os Avos de Afastamento do Funcionario             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF cAbatAfas # "N" .Or. cPgSalMat == "N"
			fRetAfas(dDataAux,dDataDem,"13",@nAvosAf,,,@aAfast,,,,,.T.,nFalAtuD)
			nAvos := Max( nAvos - nAvosAf , 0 ) //Abater Afastamentos
		EndIf
	
		If !LVB13MAT
			nAvos	 += nAvosMat
			nAvosMat := 0
		EndIf
	
		//Caso a verba do ID 1446 esteja cadastrada e não exista no calculo original
		//refaz o calculo do 13º indenizado e media de 13º
		If LVB13MAT .And. cCompl == "S" .And. lProxMes .And. aScan( aPdResc, { |x| x[1] == aCodFol[1446,1] } ) == 0
			aPdBkp	:= aClone(aPd)
			aPd		:= {}
			For nX := 1 To Len(aPdResc)
				If aPdResc[nX, 1] $ aCodFol[114,1]
					n13oVal += aPdResc[nX, 5] 
				ElseIf aPdResc[nX, 1] $ aCodFol[251,1]
					n13oMed += aPdResc[nX, 5]
				EndIf
			Next nX
			aEval( aPdResc, { |x| If(x[1] $ aCodFol[114,1]+"/"+aCodFol[251,1] , x[9] := "D", Nil) } )
			n13oValM := n13oVal / (nAvos+nAvosMat) * nAvosMat
			n13oMedM := n13oMed / (nAvos+nAvosMat) * nAvosMat
			n13oVal  := n13oVal / (nAvos+nAvosMat) * nAvos
			n13oMed  := n13oMed / (nAvos+nAvosMat) * nAvos			
			fMatriz(aCodfol[114,1],Round(n13oVal,2),Int(nAvos)+0.12, , ,"V","R")
			fMatriz(aCodfol[251,1],Round(n13oMed,2),Int(nAvos)+0.12, , ,"V","R")
			fMatriz(aCodfol[1446,1],Round(n13oValM,2),Int(nAvosMat)+0.12, , ,"V","R")
			fMatriz(aCodfol[1447,1],Round(n13oMedM,2),Int(nAvosMat)+0.12, , ,"V","R")
			For nX := 1 To Len(aPd) 
				aAdd( aPdResc, aClone(aPd[nX]) )
			Next nX
			aPd := aClone(aPdBkp)
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Soma o Mnemonico nA13oIndP ref. indenizacao do Professor   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Type( "nA13oIndP" ) == "N" .And. ( SRA->RA_CATFUNC $ "I*J" .And. Type("cCodPgInd")=="C" .And. cTipRes $ cCodPgInd )
			nAvos += nA13oIndP
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Zera array de pensoes descontadas na 2a. parcela do 13o.	   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Type("aValP132") == "A"
			aValP132 := {}
		EndIf
	EndIf

	If cPaisLoc == "BRA"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ 13o  Indenizado                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aIncRes[3] = "S" .and. aCodfol[114,1] # "   "
			nMed13o  := IF(cMedDir = "S" .and. nAvos > 0, nMed13o / (nAvos+nAvosMat) * nAvos, NoRound(( nMed13o / 12 ) * nAvos, MsDecimais(1) ) )
			nMed13oM := IF(cMedDir = "S" .and. nAvos > 0, nMed13oM / (nAvos+nAvosMat) * nAvosMat, NoRound(( nMed13oM / 12 ) * nAvosMat, MsDecimais(1) ) )
			If aCodFol[251,1] == Space(03) //Media 13o. Salario Rescisao
				If aScan(aPd,{ |X| X[1] = aCodfol[114,1] .and. X[9] # "D" } ) == 0
					If ! lIntermite
						If PosSrv(aCodfol[114,1],SRA->RA_FILIAL,"RV_BASCAL") <> "2"
							nVal13 	:= (((Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13) / 12) * nAvos ) + nMed13o
							nVal13M := (((Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13) / 12) * nAvosMat ) + nMed13oM
							nBase13 := Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13
						Else
							If PosSrv( cCodAdt, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nAdtServ
							EndIf
							If PosSrv( cCodConf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nAdcConf
							EndIf
							If PosSrv( cCodIns, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nInsalub
							EndIf					
							If PosSrv( cCodPer, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nPeric
							EndIf
							If PosSrv( cCodTrf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nAdcTrf
							EndIf
							nVal13  := (((SalMes + nValAux + nGComis13 + nGTaref13) / 12) * nAvos ) + nMed13o
							nVal13M := (((SalMes + nValAux + nGComis13 + nGTaref13) / 12) * nAvosMat ) + nMed13oM
							nBase13 := SalMes + nValAux + nGComis13 + nGTaref13
						EndIf
					Else
						// Para contrato intemitente o cálculo será realizado apenas sobre o valor recebido em cada convocação
						nBase13 := 0
						nVal13 := 0
						Aconvoc := BuscaConv( ,GetMemVar("RG_DATADEM"))
						For nI := 1 To Len(Aconvoc)
							nBase13 += Aconvoc[nI][7] * Aconvoc[nI][5] * Aconvoc[nI][4]
							nBaseAux := Aconvoc[nI][7] * Aconvoc[nI][5] * Aconvoc[nI][4]
							nVal13 += ( nBaseAux / 12 / ( Aconvoc[nI][7] * NDIASC ) * Aconvoc[nI][7] * Aconvoc[nI][5] )
						Next
					EndIf
					
					If ( nPosSB := aScan(aSalBase, { |X| X[1] == aCodfol[114,1] } ) ) == 0
						nOrdGrPd++
						aAdd(aSalBase,{aCodfol[114,1],nBase13,nOrdGrPd})
					Else
						aSalBase[nPosSB,2] := nBase13
						aSalBase[nPosSB,3] := nOrdGrPd
					EndIf					
					fMatriz(aCodfol[114,1],Round(nVal13,2),Int(nAvos)+0.12, , ,"V","R")					
					If LVB13MAT
						If ( nPosSB := aScan(aSalBase, { |X| X[1] == aCodfol[1446,1] } ) ) == 0
							nOrdGrPd++
							aAdd(aSalBase,{aCodfol[1446,1],nBase13,nOrdGrPd})
						Else
							aSalBase[nPosSB,2] := nBase13
							aSalBase[nPosSB,3] := nOrdGrPd
						EndIf	
						fMatriz(aCodfol[1446,1],Round(nVal13M,2),Int(nAvosMat)+0.12, , ,"V","R")	
					EndIf
				EndIf
				If cRecFatEmp $ "S*M*C" .And. nAvosDes > 0 .And. ( SubStr ( cOneFol, 5, 2 ) > StrZero ( cMesRef,2) .Or. Empty(cOneFol) )
					If aScan(aPd,{ |X| X[1] = aCodfol[991,1] .and. X[9] # "D" } ) == 0
						If ! lIntermite
							If PosSrv(aCodfol[991,1],SRA->RA_FILIAL,"RV_BASCAL") <> "2"
								nVal13Des := (((Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13) / 12) * nAvosDes ) + nMed13o
								nBase13 := Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13
							Else
								If PosSrv( cCodAdt, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nAdtServ
								EndIf
								If PosSrv( cCodConf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nAdcConf
								EndIf
								If PosSrv( cCodIns, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nInsalub
								EndIf					
								If PosSrv( cCodPer, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nPeric
								EndIf
								If PosSrv( cCodTrf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nAdcTrf
								EndIf								
								nVal13Des := (((SalMes + nValAux + nGComis13 + nGTaref13) / 12) * nAvosDes ) + nMed13o
								nBase13 := SalMes + nValAux + nGComis13 + nGTaref13								
							EndIf
						Else
							// Para contrato intemitente o cálculo será realizado apenas sobre o valor recebido em cada convocação
							nBase13 := 0
							nVal13Des := 0
							Aconvoc := BuscaConv( ,GetMemVar("RG_DATADEM"))
							For nI := 1 To Len(Aconvoc)
								nBase13 += Aconvoc[nI][7] * Aconvoc[nI][5] * Aconvoc[nI][4]
								nBaseAux := Aconvoc[nI][7] * Aconvoc[nI][5] * Aconvoc[nI][4]
								nVal13Des += ( nBaseAux / 12 / ( Aconvoc[nI][7] * NDIASC ) * Aconvoc[nI][7] * Aconvoc[nI][5] )
							Next
						EndIf
						
						If ( nPosSB := aScan(aSalBase, { |X| X[1] == aCodfol[991,1] } ) ) == 0
							nOrdGrPd++
							aAdd(aSalBase,{aCodfol[991,1],nBase13,nOrdGrPd})
						Else
							aSalBase[nPosSB,2] := nBase13
							aSalBase[nPosSB,3] := nOrdGrPd
						EndIf						
						fMatriz(aCodfol[991,1],Round(nVal13Des,2),Int(nAvosDes)+0.12, , ,"V","R")
					EndIf
				ElseIf (nAvosOne > 0 ) .And. ( SubStr ( cOneFol, 1, 4 ) ==  StrZero( cAnoRef,4 )) .And. ( StrZero ( cMesRef,2) > SubStr ( cOneFol, 5, 2 ) ) .And. Len(aTabS033) > 1
					If aScan(aPd,{ |X| X[1] = aCodfol[1385,1] .and. X[9] # "D" } ) == 0
						If ! lIntermite
							If PosSrv(aCodfol[1385,1],SRA->RA_FILIAL,"RV_BASCAL") <> "2"
								nVal13One := (((Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13) / 12) * nAvosOne ) + nMed13o
								nBase13 := Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13
							Else
								If PosSrv( cCodAdt, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nAdtServ
								EndIf
								If PosSrv( cCodConf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nAdcConf
								EndIf
								If PosSrv( cCodIns, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nInsalub
								EndIf					
								If PosSrv( cCodPer, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nPeric
								EndIf
								If PosSrv( cCodTrf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nAdcTrf
								EndIf
								nVal13One := (((SalMes + nValAux + nGComis13 + nGTaref13) / 12) * nAvosOne ) + nMed13o
								nBase13 := SalMes + nValAux + nGComis13 + nGTaref13
							EndIf
						Else
							// Para contrato intemitente o cálculo será realizado apenas sobre o valor recebido em cada convocação
							nBase13 := 0
							nVal13One := 0
							Aconvoc := BuscaConv( ,GetMemVar("RG_DATADEM"))
							For nI := 1 To Len(Aconvoc)
								nBase13 += Aconvoc[nI][7] * Aconvoc[nI][5] * Aconvoc[nI][4]
								nBaseAux := Aconvoc[nI][7] * Aconvoc[nI][5] * Aconvoc[nI][4]
								nVal13One += ( nBaseAux / 12 / ( Aconvoc[nI][7] * NDIASC ) * Aconvoc[nI][7] * Aconvoc[nI][5] )
							Next
						EndIf
						
						If ( nPosSB := aScan(aSalBase, { |X| X[1] == aCodfol[1385,1] } ) ) == 0
							nOrdGrPd++
							aAdd(aSalBase,{aCodfol[1385,1],nBase13,nOrdGrPd})
						Else
							aSalBase[nPosSB,2] := nBase13
							aSalBase[nPosSB,3] := nOrdGrPd
						EndIf
						fMatriz(aCodfol[1385,1],Round(nVal13One,2),Int(nAvosOne)+0.12, , ,"V","R")
					EndIf
				EndIf
				
			Else
				nVal13  := (((SalMes + nGComis13 + nGTaref13) / 12) * nAvos )
				nVal13M := (((SalMes + nGComis13 + nGTaref13) / 12) * nAvosMat )
				If aScan(aPd,{ |X| X[1] = aCodfol[114,1] .and. X[9] # "D" } ) = 0
					If ! lIntermite
						If PosSrv(aCodfol[114,1],SRA->RA_FILIAL,"RV_BASCAL") <> "2"
							nVal13  := (((Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13) / 12) * nAvos )
							nVal13M := (((Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13) / 12) * nAvosMat )
							nBase13 := Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13
						Else
							If PosSrv( cCodAdt, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nAdtServ
							EndIf
							If PosSrv( cCodConf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nAdcConf
							EndIf
							If PosSrv( cCodIns, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nInsalub
							EndIf					
							If PosSrv( cCodPer, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nPeric
							EndIf
							If PosSrv( cCodTrf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nAdcTrf
							EndIf
							nVal13  := (((SalMes + nValAux + nGComis13 + nGTaref13) / 12) * nAvos )
							nVal13M := (((SalMes + nValAux + nGComis13 + nGTaref13) / 12) * nAvosMat )
							nBase13 := SalMes + nValAux + nGComis13 + nGTaref13
						EndIf
					Else
						// Para contrato intemitente o cálculo será realizado apenas sobre o valor recebido em cada convocação
						nBase13 := 0
						nVal13 := 0
						Aconvoc := BuscaConv( ,GetMemVar("RG_DATADEM"))
						For nI := 1 To Len(Aconvoc)
							nBase13 += Aconvoc[nI][7] * Aconvoc[nI][5] * Aconvoc[nI][4]
							nBaseAux := Aconvoc[nI][7] * Aconvoc[nI][5] * Aconvoc[nI][4]
							nVal13 += ( nBaseAux / 12 / ( Aconvoc[nI][7] * NDIASC ) * Aconvoc[nI][7] * Aconvoc[nI][5] )
						Next
					EndIf
					
					If ( nPosSB := aScan(aSalBase, { |X| X[1] == aCodfol[114,1] } ) ) == 0
						nOrdGrPd++
						aAdd(aSalBase,{aCodfol[114,1],nBase13,nOrdGrPd})
					Else
						aSalBase[nPosSB,2] := nBase13
						aSalBase[nPosSB,3] := nOrdGrPd
					EndIf
					fMatriz(aCodfol[114,1],Round(nVal13,2),Int(nAvos)+0.12, , ,"V","R")
					If LVB13MAT
						If ( nPosSB := aScan(aSalBase, { |X| X[1] == aCodfol[1446,1] } ) ) == 0
							nOrdGrPd++
							aAdd(aSalBase,{aCodfol[1446,1],nBase13,nOrdGrPd})
						Else
							aSalBase[nPosSB,2] := nBase13
							aSalBase[nPosSB,3] := nOrdGrPd
						EndIf
						fMatriz(aCodfol[1446,1],Round(nVal13M,2),Int(nAvosMat)+0.12, , ,"V","R")
					EndIf
				EndIf
				If aScan(aPd,{ |X| X[1] = aCodfol[251,1] .and. X[9] # "D" } ) = 0
					fMatriz(aCodfol[251,1],Round(nMed13o,2),Int(nAvos)+0.12, , ,"V","R")
				EndIf
				If LVB13MAT .And. aScan(aPd,{ |X| X[1] = aCodfol[1447,1] .and. X[9] # "D" } ) == 0
					fMatriz(aCodfol[1447,1],Round(nMed13oM,2),Int(nAvosMat)+0.12, , ,"V","R")
				EndIf 
				If (cRecFatEmp $ "S*M*C" .And. nAvosDes > 0) .And. ( SubStr ( cOneFol, 5, 2 ) > StrZero ( cMesRef,2) .Or. Empty(cOneFol) )
					If aScan(aPd,{ |X| X[1] = aCodfol[991,1] .and. X[9] # "D" } ) == 0
						If ! lIntermite
							If PosSrv(aCodfol[991,1],SRA->RA_FILIAL,"RV_BASCAL") <> "2"
								nVal13Des := (((Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13) / 12) * nAvosDes )
								nBase13 := Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13
							Else
								If PosSrv( cCodAdt, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nAdtServ
								EndIf
								If PosSrv( cCodConf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nAdcConf
								EndIf
								If PosSrv( cCodIns, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nInsalub
								EndIf					
								If PosSrv( cCodPer, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nPeric
								EndIf
								If PosSrv( cCodTrf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nAdcTrf
								EndIf
								nVal13Des := (((SalMes + nValAux + nGComis13 + nGTaref13) / 12) * nAvosDes )
								nBase13 := SalMes + nValAux + nGComis13 + nGTaref13
							EndIf
						Else
							// Para contrato intemitente o cálculo será realizado apenas sobre o valor recebido em cada convocação
							nBase13 := 0
							nVal13Des := 0
							Aconvoc := BuscaConv( ,GetMemVar("RG_DATADEM"))
							For nI := 1 To Len(Aconvoc)
								nBase13 += Aconvoc[nI][7] * Aconvoc[nI][5] * Aconvoc[nI][4]
								nBaseAux := Aconvoc[nI][7] * Aconvoc[nI][5] * Aconvoc[nI][4]
								nVal13Des += ( nBaseAux / 12 / ( Aconvoc[nI][7] * NDIASC ) * Aconvoc[nI][7] * Aconvoc[nI][5] )
							Next
						EndIf
						nMed13Des := IF(cMedDir = "S" .and. nAvos > 0, nMed13Des , ( nMed13Des / 12 ) * nAvosDes )	
						If ( nPosSB := aScan(aSalBase, { |X| X[1] == aCodfol[991,1] } ) ) == 0
							nOrdGrPd++
							aAdd(aSalBase,{aCodfol[991,1],nBase13,nOrdGrPd})
						Else
							aSalBase[nPosSB,2] := nBase13
							aSalBase[nPosSB,3] := nOrdGrPd
						EndIf
						fMatriz(aCodfol[991,1],Round(nVal13Des+nMed13Des,2),Int(nAvosDes)+0.12, , ,"V","R")
					EndIf
				ElseIf nAvosOne > 0 .And. ( SubStr ( cOneFol, 1, 4 ) ==  StrZero( cAnoRef,4 )) .And. ( StrZero ( cMesRef,2) > SubStr ( cOneFol, 5, 2 ) )
					If aScan(aPd,{ |X| X[1] = aCodfol[1385,1] .and. X[9] # "D" } ) == 0
						If ! lIntermite
							If PosSrv(aCodfol[1385,1],SRA->RA_FILIAL,"RV_BASCAL") <> "2"
								nVal13One := (((Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13) / 12) * nAvosOne )
								nBase13 := Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13
							Else
								If PosSrv( cCodAdt, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nAdtServ
								EndIf
								If PosSrv( cCodConf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nAdcConf
								EndIf
								If PosSrv( cCodIns, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nInsalub
								EndIf					
								If PosSrv( cCodPer, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nPeric
								EndIf
								If PosSrv( cCodTrf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
									nValAux += nAdcTrf
								EndIf
								nVal13One := (((SalMes + nValAux + nGComis13 + nGTaref13) / 12) * nAvosOne )
								nBase13 := SalMes + nValAux + nGComis13 + nGTaref13
							EndIf
						Else
							// Para contrato intemitente o cálculo será realizado apenas sobre o valor recebido em cada convocação
							nBase13 := 0
							nVal13One := 0
							Aconvoc := BuscaConv( ,GetMemVar("RG_DATADEM"))
							For nI := 1 To Len(Aconvoc)
								nBase13 += Aconvoc[nI][7] * Aconvoc[nI][5] * Aconvoc[nI][4]
								nBaseAux := Aconvoc[nI][7] * Aconvoc[nI][5] * Aconvoc[nI][4]
								nVal13One += ( nBaseAux / 12 / ( Aconvoc[nI][7] * NDIASC ) * Aconvoc[nI][7] * Aconvoc[nI][5] )
							Next
						EndIf
						nMed13One := IF(cMedDir = "S" .and. nAvos > 0, nMed13One , ( nMed13One / 12 ) * nAvosOne )	
						If ( nPosSB := aScan(aSalBase, { |X| X[1] == aCodfol[1385,1] } ) ) == 0
							nOrdGrPd++
							aAdd(aSalBase,{aCodfol[1385,1],nBase13,nOrdGrPd})
						Else
							aSalBase[nPosSB,2] := nBase13
							aSalBase[nPosSB,3] := nOrdGrPd
						EndIf
						fMatriz(aCodfol[1385,1],Round(nVal13One+nMed13One,2),Int(nAvosOne)+0.12, , ,"V","R")
					EndIf
				EndIf
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desconta 13o ja Pago                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		fBusCadBenef( @aCodBenef, fGetCalcRot("6") )
		fBusCadBenef( @aCodBen131, fGetCalcRot("5") )
		
		dbSelectArea("SRC")
		DbSetOrder(RetOrder("SRC","RC_FILIAL+RC_MAT+RC_PROCES+RC_ROTEIR+RC_PERIODO+RC_SEMANA"))
		
		dbSelectArea("SRD")
		DbSetOrder(RetOrder("SRD","RD_FILIAL+RD_MAT+RD_PROCES+RD_ROTEIR+RD_PERIODO+RD_SEMANA"))
		
		cSRCKey := cSRDKey := SRA->RA_FILIAL + SRA->RA_MAT + SRA->RA_PROCES + fGetCalcRot("6") + AllTrim(Str(cAnoDemi)) //Inclusao do ano de referencia para procurar somente em periodos do ano atual
		cSRC131Key := SRA->RA_FILIAL + SRA->RA_MAT + SRA->RA_PROCES + fGetCalcRot("5") + AllTrim(Str(cAnoDemi)) //Inclusao do ano de referencia para procurar somente em periodos do ano atual
		cSRD131Key := SRA->RA_FILIAL + SRA->RA_MAT + SRA->RA_PROCES + fGetCalcRot("5") + AllTrim(Str(cAnoDemi)) //Inclusao do ano de referencia para procurar somente em periodos do ano atual
		
		If ( cAnoRef >= cAnoDemi ) .and. SRD->( MsSeek( cSRDKey ) )
			While SRD->(!Eof() .and. cSRDKey == RD_FILIAL + RD_MAT + RD_PROCES + RD_ROTEIR + SubStr(RD_PERIODO,1,4))
				If !(Year(SRD->RD_DATPGT) == cAnoDemi)
					SRD->(DbSkip())
					Loop
				EndIf
				
				//--Soma valores de 13o. na Segunda Parcela
				If PosSrv(SRD->RD_PD,SRA->RA_FILIAL,"RV_TIPOCOD") == "1" //Provento
					n132Pago += SRD->RD_VALOR
				EndIf
				//--Grava o Desconto da Antecipacao da 1a. Parcela
				If SRD->RD_PD == aCodFol[183,1]
					n132Pago -= SRD->RD_VALOR //Subtrai Antecipacao
					If aScan(aPd,{ |x| x[1] = aCodfol[183,1] .and. x[9] # "D" } ) = 0
						fMatriz(aCodfol[183,1],SRD->RD_VALOR, , , ,"V","R")
					EndIf
				EndIf
				//--Inns ja Descontado na 2a. Parcela
				If SRD->RD_PD == aCodFol[070,1]
					nInssP += SRD->RD_VALOR
				EndIf

				//--Base do Inns Ate Limite ja Descontado na 2a. Parcela
				If SRD->RD_PD == aCodFol[019,1]
					nBAtLim += SRD->RD_VALOR
				EndIf
				//--Base do Inns Acima Limite ja Descontado na 2a. Parcela
				If SRD->RD_PD == aCodFol[020,1]
					nBAcLim += SRD->RD_VALOR
				EndIf
				//--Valor do Irrf ja Descontado na 2a. Parcela
				If SRD->RD_PD == aCodFol[071,1]
					nIr13P += SRD->RD_VALOR
				EndIf

				//--FGTS Calculado na 2a. Parcela
				If SRD->RD_PD == aCodFol[109,1]
					nFgts2Pa	:= SRD->RD_VALOR     
					dDtPago13   := SRD->RD_DATPGT
				EndIf

				//--Verifica se Teve Inusf. Saldo no 13o.
				If SRD->RD_PD == aCodFol[030,1]
					nInsAnt := 0
					nPos := aScan(aPd,{ |x| x[1] == aCodFol[046,1] .and. x[9] # "D" })
					If nPos > 0
						nInsAnt := aPd[nPos,5]
					EndIf	
					fMatriz(aCodFol[046,1],SRD->RD_VALOR+nInsAnt,,,,,,,,,.T.)
				EndIf	
				//--Valor de pensao alimenticia descontado na 2a. parcela
				If Len(aCodBenef) > 0 .And. Type("aValP132") == "A" .And. Ascan(aCodBenef,{ |x| x[1] == SRD->RD_PD }) > 0
					aAdd( aValP132, { SRD->RD_PD, SRD->RD_VALOR })
				EndIf
				SRD->(dbSkip())
			EndDo

			//--Grava o Bruto da 2a. Parcela ja subtraida a antecipacao
			If n132Pago > 0 .and. !Empty(aCodfol[247,1])
				If aScan(aPd,{ |x| x[1] == aCodfol[247,1] .and. x[9] # "D" } ) == 0
					fMatriz(aCodfol[247,1],n132Pago, , , ,"V","R", , , , , , , , , , , ,dDtPago13)
				EndIf
			EndIf

			//--Gravar o valor do FGTS 2.Parcela do 13.Sal, caso tenha gerado a verba id 247
			If aScan(aPd,{ |x| x[1] = aCodfol[247,1] .and. x[9] # "D" } ) > 0 .and. nFgts2Pa > 0 
				fMatriz(aCodfol[722,1],nFgts2Pa, , , ,"V","R")
			EndIf
		ElseIf ( cAnoRef == cAnoDemi ) .and. SRC->( MsSeek( cSRCKey ) )
			While SRC->(!Eof() .and. cSRCKey == RC_FILIAL + RC_MAT + RC_PROCES + RC_ROTEIR + SubStr(RC_PERIODO,1,4))
				If !(Year(SRC->RC_DATA) == cAnoDemi)
					SRC->(DbSkip())
					Loop
				EndIf

				//--Soma valores de 13o. na Segunda Parcela
				If PosSrv(SRC->RC_PD,SRA->RA_FILIAL,"RV_TIPOCOD") == "1" //Provento
					n132Pago += SRC->RC_VALOR
				EndIf
				//--Grava o Desconto da Antecipacao da 1a. Parcela
				If SRC->RC_PD == aCodFol[183,1]
					n132Pago -= SRC->RC_VALOR //Subtrai Antecipacao
					If aScan(aPd,{ |x| x[1] = aCodfol[183,1] .and. x[9] # "D" } ) = 0
						fMatriz(aCodfol[183,1],SRC->RC_VALOR, , , ,"V","R")
					EndIf
				EndIf
				//--Inns ja Descontado na 2a. Parcela
				If SRC->RC_PD == aCodFol[070,1]
					nInssP += SRC->RC_VALOR
				EndIf

				//--Base do Inns Ate Limite ja Descontado na 2a. Parcela
				If SRC->RC_PD == aCodFol[019,1]
					nBAtLim += SRC->RC_VALOR
				EndIf
				//--Base do Inns Acima Limite ja Descontado na 2a. Parcela
				If SRC->RC_PD == aCodFol[020,1]
					nBAcLim += SRC->RC_VALOR
				EndIf
				//--Valor do Irrf ja Descontado na 2a. Parcela
				If SRC->RC_PD == aCodFol[071,1]
					nIr13P += SRC->RC_VALOR
				EndIf

				//--FGTS Calculado na 2a. Parcela
				If SRC->RC_PD == aCodFol[109,1]
					nFgts2Pa	:= SRC->RC_VALOR     
				EndIf

				If SRC->RC_PD $ aCodFol[109,1]+"*"+aCodFol[22,1]
					dDtPago13   := SRC->RC_DATA
				EndIf

				//--Verifica se Teve Inusf. Saldo no 13o.
				If SRC->RC_PD == aCodFol[030,1]
					nInsAnt := 0
					nPos := aScan(aPd,{ |x| x[1] == aCodFol[046,1] .and. x[9] # "D" })
					If nPos > 0
						nInsAnt := aPd[nPos,5]
					EndIf	
					fMatriz(aCodFol[046,1],SRC->RC_VALOR+nInsAnt,,,,,,,,,.T.)
				EndIf	
				//--Valor de pensao alimenticia descontado na 2a. parcela
				If Len(aCodBenef) > 0 .And. Type("aValP132") == "A" .And. Ascan(aCodBenef,{ |x| x[1] == SRC->RC_PD }) > 0
					aAdd( aValP132, { SRC->RC_PD, SRC->RC_VALOR })
				EndIf
				SRC->(dbSkip())
			EndDo

			//--Grava o Bruto da 2a. Parcela ja subtraida a antecipacao
			If n132Pago > 0 .and. !Empty(aCodfol[247,1])
				If aScan(aPd,{ |x| x[1] == aCodfol[247,1] .and. x[9] # "D" } ) == 0
					fMatriz(aCodfol[247,1],n132Pago, , , ,"V","R", , , , , , , , , , , ,dDtPago13)
				EndIf
			EndIf

			//--Gravar o valor do FGTS 2.Parcela do 13.Sal, caso tenha gerado a verba id 247
			If aScan(aPd,{ |x| x[1] = aCodfol[247,1] .and. x[9] # "D" } ) > 0 .and. nFgts2Pa > 0 
				fMatriz(aCodfol[722,1],nFgts2Pa, , , ,"V","R")
			EndIf

		ElseIf ( cAnoRef == cAnoDemi ) .and. SRD->( MsSeek( cSRD131Key ) )
			While SRD->(!Eof() .and. cSRD131Key == RD_FILIAL + RD_MAT + RD_PROCES + RD_ROTEIR + SubStr(RD_PERIODO,1,4))
				If !(Year(SRD->RD_DATPGT) == cAnoDemi)
					SRD->(DbSkip())
					Loop
				EndIf

				//--Soma valores de 13o. na Primeira Parcela
				If PosSrv(SRD->RD_PD,SRA->RA_FILIAL,"RV_TIPOCOD") == "1" //Provento
					n131Pago += SRD->RD_VALOR
				EndIf

				//--FGTS Calculado na 1a. Parcela
				If SRD->RD_PD == aCodFol[109,1]
					nFgts2Pa	:= SRD->RD_VALOR     
					dDtPago13   := SRD->RD_DATPGT
				EndIf

				//--Verifica se Teve Inusf. Saldo no 13o.
				If SRD->RD_PD == aCodFol[030,1]
					nInsAnt := 0
					nPos := aScan(aPd,{ |x| x[1] == aCodFol[046,1] .and. x[9] # "D" })
					If nPos > 0
						nInsAnt := aPd[nPos,5]
					EndIf	
					fMatriz(aCodFol[046,1],SRD->RD_VALOR+nInsAnt,,,,,,,,,.T.)
				EndIf	
				//--Valor de pensao alimenticia descontado na 1a. parcela
				If Len(aCodBen131) > 0 .And. Type("aValP132") == "A" .And. Ascan(aCodBen131,{ |x| x[1] == SRD->RD_PD }) > 0
					fMatriz(SRD->RD_PD,SRD->RD_VALOR, , , ,"V","R")
				EndIf
				SRD->(dbSkip())
			EndDo

			//--Grava o Valor da 1a. Parcela paga no mes da demissao
			If n131Pago > 0 .And. !(cCompl == "S" .And. lProxMes)
				If AnoMes(dDtPago13) == AnoMes(dDataDem)
					If aScan(aPd,{ |X| X[1] = aCodfol[1415,1] .and. X[9] # "D" } ) = 0
						fMatriz(aCodfol[1415,1],n131Pago, , , ,"V","R")
					EndIf
				Else
					If aScan(aPd,{ |X| X[1] = aCodfol[116,1] .and. X[9] # "D" } ) = 0
						fMatriz(aCodfol[116,1],n131Pago, , , ,"V","R")
					EndIf			
				EndIf
			EndIf
			//--Gravar o valor do FGTS 2.Parcela do 13.Sal, caso tenha gerado a verba id 247
			If aScan(aPd,{ |x| x[1] = aCodfol[247,1] .and. x[9] # "D" } ) > 0 .and. nFgts2Pa > 0 
				fMatriz(aCodfol[722,1],nFgts2Pa, , , ,"V","R")
			EndIf
		ElseIf ( cAnoRef == cAnoDemi ) .and. SRC->( MsSeek( cSRC131Key ) )
			While SRC->(!Eof() .and. cSRC131Key == RC_FILIAL + RC_MAT + RC_PROCES + RC_ROTEIR + SubStr(RC_PERIODO,1,4))
				If !(Year(SRC->RC_DATA) == cAnoDemi)
					SRC->(DbSkip())
					Loop
				EndIf

				//--Soma valores de 13o. na Primeira Parcela
				If PosSrv(SRC->RC_PD,SRA->RA_FILIAL,"RV_TIPOCOD") == "1" //Provento
					n131Pago += SRC->RC_VALOR
				EndIf

				//--FGTS Calculado na 1a. Parcela
				If SRC->RC_PD == aCodFol[109,1]
					nFgts2Pa	:= SRC->RC_VALOR     
				EndIf

				If SRC->RC_PD $ aCodFol[109,1]+"*"+aCodFol[22,1]
					dDtPago13   := SRC->RC_DATA
				EndIf

				//--Verifica se Teve Inusf. Saldo no 13o.
				If SRC->RC_PD == aCodFol[030,1]
					nInsAnt := 0
					nPos := aScan(aPd,{ |x| x[1] == aCodFol[046,1] .and. x[9] # "D" })
					If nPos > 0
						nInsAnt := aPd[nPos,5]
					EndIf	
					fMatriz(aCodFol[046,1],SRC->RC_VALOR+nInsAnt,,,,,,,,,.T.)
				EndIf	
				//--Valor de pensao alimenticia descontado na 1a. parcela
				If Len(aCodBen131) > 0 .And. Type("aValP132") == "A" .And. Ascan(aCodBen131,{ |x| x[1] == SRC->RC_PD }) > 0
					fMatriz(SRC->RC_PD,SRC->RC_VALOR, , , ,"V","R")
				EndIf
				SRC->(dbSkip())
			EndDo

			//--Grava o Valor da 1a. Parcela paga no mes da demissao
			If n131Pago > 0 .And. !(cCompl == "S" .And. lProxMes)
				If AnoMes(dDtPago13) == AnoMes(dDataDem)
					If aScan(aPd,{ |X| X[1] = aCodfol[1415,1] .and. X[9] # "D" } ) = 0
						fMatriz(aCodfol[1415,1],n131Pago, , , ,"V","R")
					EndIf
				Else
					If aScan(aPd,{ |X| X[1] = aCodfol[116,1] .and. X[9] # "D" } ) = 0
						fMatriz(aCodfol[116,1],n131Pago, , , ,"V","R")
					EndIf
				EndIf
			EndIf
			//--Gravar o valor do FGTS 2.Parcela do 13.Sal, caso tenha gerado a verba id 247
			If aScan(aPd,{ |x| x[1] = aCodfol[247,1] .and. x[9] # "D" } ) > 0 .and. nFgts2Pa > 0 
				fMatriz(aCodfol[722,1],nFgts2Pa, , , ,"V","R")
			EndIf

		ElseIf nDesc13 > 0 .And. !Empty(aCodFol[116,1]) .And. !Empty(aCodFol[183,1]) .And. cCompl # "S"
			If Month(dDataDem) = 12 //Quando Demissao em Dezembro, gerar no Id. 183
				If aScan(aPd,{ |x| x[1] = aCodfol[183,1] .and. x[9] # "D" } ) = 0
					fMatriz(aCodfol[183,1],nDesc13, , , ,"V","R")
				EndIf
			Else					//Caso contrario, gerar no Id. 116
				//--Desconto o 13o. Pago em Meses Anteriores, senao for rescisao complementar
				If cCompl # "S" .and. ( nPos := aScan(aPd,{ |X| X[1] = aCodfol[22,1] .and. X[9] # "D" } ) ) > 0 // Soma a 1a. parcela paga no mes
					nVal1aP	:= aPd[nPos,5]
				EndIf
				If aScan(aPd,{ |X| X[1] = aCodfol[116,1] .and. X[9] # "D" } ) = 0
					fMatriz(aCodfol[116,1],nDesc13+nVal1aP, , , ,"V","R")
				EndIf
			EndIf	

		ElseIf !Empty(aCodFol[116,1]) .and. !Empty(aCodFol[183,1])
			//--VerIFica se o 13o. Foi Antecipado no Mes e Efetua o Desconto
			If Month(dDataDem) = 12 //Quando Demissao em Dezembro, gerar no Id. 183
				If ( nPos := aScan(aPd,{ |X| X[1] = aCodfol[22,1] .and. X[9] # "D" } ) ) > 0
					fMatriz(aCodfol[183,1],aPd[nPos,5], , , ,"V","R")
				EndIf
			Else					//Caso contrario, gerar no Id. 116
				If ( nPos := aScan(aPd,{ |X| X[1] = aCodfol[22,1] .and. X[9] # "D" } ) ) > 0
					fMatriz(aCodfol[116,1],aPd[nPos,5], , , ,"V","R")
				EndIf	
			EndIf	
		EndIf

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ 13o. Ind. Av. Previo                                       ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If aIncRes[3] = "S" .and. aCodfol[115,1] # "   " .and. (aIncRes[2]$ "SIA" .Or. ;
		(aIncRes[17] == "S" .And. lProj .And. aIncRes[2] == "T") )  
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Funcao que Retorna os Avos Com Av. Previo do Funcionario   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			//-- Quando o aviso previo for indenizado, as faltas ja foram consideradas para calculo
			//-- do abatimento de avos (n13MenosAvos) no GPEXMED e, portanto, nao iremos considerar
			//-- na verificacao do avo referente ao mes acrescido com os dias do aviso previo
			If ! lIntermite
				//TODO recalcula avos de 13° de acordo com nova data projetada
				If aIncRes[2]$ "T"
					dDataPro := dDataDem + nDiaInde
				Else
					dDataPro := dDataDem1 + nDiasAv
				EndIf
				
				If nAvosFal13 > 0 .And. cCompl != "S"
					lExecXMED := .T.
					nAvosFal13 := 0
					GPEXMED(SRF->RF_DATABAS, , dDataPro, dDataPro, dDataPro, SALHORA, VAL_BINSAL, ACODFOL, .T., .T.)
					BuscaMed(@NMEDFERV, @NMEDFERP,@NMED13O, @NMEDAVISO, @NDESC13, @NMEDDOBRA)
				EndIf
				
				If aIncRes[2]$ "T"
					fAvos13(@nAvosAv, dDataPro, , Iif( Empty(nDiaInde), nFalAtuD, 0), , dDataDem)
				Else
					fAvos13(@nAvosAv, dDataPro, nAvosFal13, Iif( Empty(nDiasAv), nFalAtuD, 0), , dDataDem)
				Endif
				
				If lExecXMED
					// Chama novamente o GPEXMED para retornar os valores originais
					nAvosFal13 := 0
					GPEXMED(SRF->RF_DATABAS , , dDataDem , dDataDem, dDataDem, SALHORA, VAL_BINSAL, ACODFOL,LMESATU,.T.)
					BuscaMed(@NMEDFERV, @NMEDFERP, @NMED13O, @NMEDAVISO, @NDESC13, @NMEDDOBRA)
				EndIf
	
				If cAbatAfas #  "N" .or. cPgSalMat == "N"
					If aIncRes[2]$ "T"
						fRetAfas(dDataAux,dDataDem+nDiaInde,"13",@nAvosDesc,,,@aAfast,,,,,.T.,nFalAtuD)
					Else		
						fRetAfas(dDataAux,dDataDem+nDiasAv,"13",@nAvosDesc,,,@aAfast,,,,,.T.,nFalAtuD)
					Endif	
	
					fRetAfas(dDataAux,dDataDem+nDiasAv,"13",@nAvosDesc,,,@aAfast,,,,,.T.,nFalAtuD)
					nAvosAv :=  Max( ( ( nAvosAv - nAvosDesc + nAvosMat) - nAvos - If(LVB13MAT, nAvosMat, 0) ) , 0 ) //Abater Afastamentos
				Else
					nAvosAv -= nAvos
				EndIf
			Else
				// Os avos não serão usados no cálculo quando o contrato for intermitente, irá aparecer apenas como referência
				nAvosAv := 1
			EndIf

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Quando avos de 13o for Zero e houver avos indenizados apurar media pelo avos indenizado ³
			³caso contratio apura media do avo indenizado sobre a media paga no 13o.				 ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			If nAvos = 0 .And. nAvosAv > 0
				nMed13oA := If(cMedDir = "S", nMed13Av/nAvosAv , nMed13Av / 12 )
			Else
				nMed13oA := If (nAvos > 0,nMed13o / nAvos,0)
			EndIf	

			nValAux := 0

			If aCodFol[253,1] == Space(03) //Media 13o. Salario Sobre Aviso Indenizado Rescisao
				If aScan(aPd,{ |X| X[1] = aCodfol[115,1] .and. X[9] # "D" } ) == 0
					If ! lIntermite
						If PosSrv(aCodfol[115,1],SRA->RA_FILIAL,"RV_BASCAL") <> "2"
							nVal13av := ((((Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13) / 12 ) + nMed13oA)  * nAvosAv)
							nBase13 := Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13
						Else
							If PosSrv( cCodAdt, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nAdtServ
							EndIf
							If PosSrv( cCodConf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nAdcConf
							EndIf
							If PosSrv( cCodIns, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nInsalub
							EndIf					
							If PosSrv( cCodPer, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nPeric
							EndIf
							If PosSrv( cCodTrf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nAdcTrf
							EndIf
							nVal13av := ((((SalMes + nValAux + nGComis13 + nGTaref13) / 12 ) + nMed13oA)  * nAvosAv)
							nBase13 := SalMes + nValAux + nGComis13 + nGTaref13
						EndIf
					Else
						nBase13 := Salario / NDIASC * NDIASAV
						nVal13av := nBase13 / 12
					EndIf
					
					If ( nPosSB := aScan(aSalBase, { |X| X[1] == aCodfol[115,1] } ) ) == 0
						nOrdGrPd++
						aAdd(aSalBase,{aCodfol[115,1],nBase13,nOrdGrPd})
					Else
						aSalBase[nPosSB,2] := nBase13
						aSalBase[nPosSB,3] := nOrdGrPd
					EndIf
					fMatriz(aCodfol[115,1],Round(nVal13av,2),Int(nAvosAv)+0.12, , ,"V","R")
				EndIf
			Else
				nMed13oA := nMed13oA * nAvosAv
				If aScan(aPd,{ |X| X[1] = aCodfol[115,1] .and. X[9] # "D" } ) = 0
					If ! lIntermite
						If PosSrv(aCodfol[115,1],SRA->RA_FILIAL,"RV_BASCAL") <> "2"
							nVal13av := (((Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13) / 12 ) * nAvosAv)
							nBase13 := Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf + nGComis13 + nGTaref13
						Else
							If PosSrv( cCodAdt, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nAdtServ
							EndIf
							If PosSrv( cCodConf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nAdcConf
							EndIf
							If PosSrv( cCodIns, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nInsalub
							EndIf					
							If PosSrv( cCodPer, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nPeric
							EndIf
							If PosSrv( cCodTrf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
								nValAux += nAdcTrf
							EndIf
							nVal13av := (((SalMes + nValAux + nGComis13 + nGTaref13) / 12 ) * nAvosAv)
							nBase13 := SalMes + nValAux + nGComis13 + nGTaref13
						EndIf
					Else
						nBase13 := Salario / NDIASC * NDIASAV
						nVal13av := nBase13 / 12
					EndIf
					If ( nPosSB := aScan(aSalBase, { |X| X[1] == aCodfol[115,1] } ) ) == 0
						nOrdGrPd++
						aAdd(aSalBase,{aCodfol[115,1],nBase13,nOrdGrPd})
					Else
						aSalBase[nPosSB,2] := nBase13
						aSalBase[nPosSB,3] := nOrdGrPd
					EndIf
					fMatriz(aCodfol[115,1],Round(nVal13av,2),Int(nAvosAv)+0.12 , , ,"V","R")
				EndIf
				If aScan(aPd,{ |X| X[1] = aCodfol[253,1] .and. X[9] # "D" } ) = 0 
					fMatriz(aCodfol[253,1],Round(nMed13oA,2),Int(nAvosAv)+0.12, , ,"V","R")
				EndIf
			EndIf
		EndIf
	EndIf

	if ( SRA->RA_CATFUNC == "H" .AND. LHOJORVA )
		salario := AuxSal
		SalMes := AuxSal1
	Endif

Return( NIL )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³fCalAvi 	³ Autor ³ Equipe Advanced RH  ³ Data ³04/03/2002³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Apurar os Valores de Aviso Previo na Rescisao				³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fCalAvi( aPd , aCodfol , nMedAviso )						³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL 														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³GPEM040   												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fCalAvi( aPd , aCodfol , nMedAviso )

	Local nValAv	:= nValAvd :=  0.00
	Local nMeses	:= 0
	Local nSalAux	:= 0
	Local nValAux	:= 0
	Local nPos		:= 0

	//--Achar o Numero de Meses Trabalhados
	nMeses := ( Year(dDatadem) - Year(SRA->RA_ADMISSA) ) * 12
	nMeses += ( Month(dDataDem) - Month(SRA->RA_ADMISSA) )
	nMeses := IF (nMeses > 12 , 12 , nMeses )


	If cPaisLoc == "BRA"
		If aIncRes[2]$ "SIA" .Or. (aIncRes[2]$ "T" .And. nDiaInde>0) 
			If aIncRes[2]$ "T" .And. nDiaInde>0	
				nBkpAv:= nDiasAv
				nDiasAv := nDiaInde
			Endif
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Soma das Verbas Mensais c/ Inc. para Media Av.Previo       ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			If PosSrv(aCodfol[111,1],SRA->RA_FILIAL,"RV_BASCAL") <> "2"
				nSalAux := Salario + nAdtServ + nPeric + nInsalub + nAdcConf + nAdcTrf 
			Else
				If PosSrv( cCodAdt, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
					nValAux += nAdtServ
				EndIf
				If PosSrv( cCodConf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
					nValAux += nAdcConf
				EndIf
				If PosSrv( cCodIns, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
					nValAux += nInsalub
				EndIf					
				If PosSrv( cCodPer, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
					nValAux += nPeric
				EndIf
				If PosSrv( cCodTrf, SRA->RA_FILIAL, "RV_INCORP" ) != "S"
					nValAux += nAdcTrf
				EndIf
				nSalAux := SalMes + nValAux
			EndIf
			If Empty(aCodFol[250,1])//Media Aviso Previo Rescisao
				If !Empty(aCodfol[111,1]) .and. nDiasAv > 0 .and. aScan(aPd,{ |X| X[1] = aCodfol[111,1] .and. X[9] # "D" } ) == 0
					// Nao considerar a verba de Periculosidade (ID 036) se estiver como Incorpora no Salario
					// na composicao do Aviso Indenizado devido este valor ja estar somado no SALMES.
					nValAv := (nSalAux + nGComisAv + nMedAviso + nGTarefAv ) / 30 * nDiasAv
					fMatriz(aCodfol[111,1],Round(nValav,2),nDiasAv, , ,'V',"R")
				EndIf
			Else
				If !Empty(aCodfol[111,1]) .and. nDiasAv > 0

					// Nao considerar a verba de Periculosidade (ID 036) se estiver como Incorpora no Salario
					// na composicao do Aviso Indenizado devido este valor ja estar somado no SALMES.
					nPos := Ascan( aPD, { |x| x[1] == aCodfol[036,1] } )

					// Nao considerar a verba de Periculosidade (ID 036) se estiver como Incorpora no Salario
					nValAv	:= ( nSalAux + nAdtServ + nPeric + nInsalub + nGComisAv + nGTarefAv + nAdcConf + nAdcTrf) / 30 * nDiasAv

					nMedAviso	:= ( (nMedAviso / 30 ) * nDiasAv )
				EndIf
				If aScan(aPd,{ |X| X[1] = aCodfol[111,1] .and. X[9] # "D" } ) == 0
					fMatriz(aCodfol[111,1],Round(nValav,2),nDiasAv, , ,'V',"R")
				EndIf
				If aScan(aPd,{ |X| X[1] = aCodfol[250,1] .and. X[9] # "D" } ) == 0
					fMatriz(aCodfol[250,1],Round(nMedAviso,2),nDiasAv, , ,'V',"R")
				EndIf
			EndIf
			If aIncRes[2]$ "T" .And. nDiaInde>0	 // vai calcular agora os dias trabalhados
				nDiasAv := nBkpAv
				fCalAPTrab(aPd , aCodfol , nMedAviso) // Calcula dias de aviso Previo trabalhado
			Endif
		ElseIf aIncRes[2]$ "T" .and. ( !Empty(M->RG_DTAVISO) .or. nDiasAv > 0 ) .and. aCodfol[112,1] # Space(3) .and. nDiasAv <> fComplAvP(dDatadem1,nAnosCasa)
			fCalAPTrab(aPd , aCodfol , nMedAviso) // Calcula dias de aviso Previo trabalhado

		ElseIf aIncRes[2]$ "D" .and. nDiasAv > 0 .and. aCodfol[113,1] # Space(3)

			If PosSrv(aCodfol[113,1],SRA->RA_FILIAL,"RV_BASCAL") <> "2"
				nValAvd  := ( Salario / 30 ) * nDiasAv
			Else
				nValAvd  := ( SalMes / 30 ) * nDiasAv
			EndIf

			// Geracao da Verba de Desconto para Media do Aviso Previo //
			If P_DESCMEDA == "S"
				nMedAviso	:= ( (nMedAviso / 30 ) * nDiasAv )
				If aCodfol[972,1] # "   " .and. nDiasAv > 0
					If aScan(aPd,{ |X| X[1] = aCodfol[972,1] .and. X[9] # "D" } ) = 0
						fMatriz(aCodfol[972,1],Round(nMedAviso,2),nDiasAv, , ,'V',"R")
					EndIf
				ElseIf nDiasAv > 0
					nValAvd += nMedAviso
				EndIf
			EndIf

			If aScan(aPd,{ |X| X[1] = aCodfol[113,1] .and. X[9] # "D" } ) = 0
				fMatriz(aCodfol[113,1],Round(nValavd,2),nDiasAv, , ,'V',"R")
			EndIf
		EndIf
	EndIf

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³fPagMultConEx ³ Autor ³ Allyson M 	³ Data ³ 19.05.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera a verba de multa de contrato de experiencia e para 	  ³±±
±±³          ³ para contratos determinados artigos 479 e 480 da CLT.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEM040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±/*/
Function fPagMultConEx( nTpMulta, lMulDeterm )

	Local dVctoExp := CtoD("")
	Local nBase	   := 0
	Local nComis   := 0
	Local nGComis  := 0
	Local nMedCom  := 0
	Local nMeses   := 0
	Local nPos     := 0      
	Local nAdic	   := 0   
	Local cCodPd   := 0
	Local nPosPd   := 0

	Default nTpMulta 	:= 1
	Default lMulDeterm	:= .F.


	If SRA->RA_CATFUNC == "C" .And. SRA->RA_SALARIO == 0
		//Garantia de comissao do sindicato do funcionario
		nGComis := fDesc("RCE", SRA->RA_SINDICA, "RCE_GCOMISS", Nil, SRA->RA_FILIAL)
		//Numero de meses para media
		nMeses 	:= DateDiffMonth( SRA->RA_ADMISSA , dDataDem ) + 1
		//Busca o valor das verbas de comissao e garantia de comissao no acumulado desde a admissao ate a data de demissao
		nComis 	:= fBuscaAcm(aCodfol[121,1]+"/"+aCodfol[122,1]+"/"+aCodfol[165,1]+"/"+aCodfol[166,1]+"/"+aCodfol[347,1],,SRA->RA_ADMISSA,dDataDem,"V")
		//Se considerar o mes atual para as medias, busca o valor das verbas geradas no calculo da rescisao
		If lMesAtu
			aEval( aPd ,{ |aPd| IF(aPd[1] $ aCodfol[121,1]+"/"+aCodfol[122,1]+"/"+aCodfol[165,1]+"/"+aCodfol[166,1]+"/"+aCodfol[347,1] .And. aPd[3] = cSemana .And. aPd[9] # "D", nComis += aPd[5], Nil) } )	
		EndIf
		//Divide o total da comissao pelo numero de meses trabalhados
		nMedCom := nComis / nMeses
		//Caso a media seja menor do que a garantia de comissao utiliza a garantia de comissao
		nBase := If( nMedCom < nGComis , nGComis, nMedCom)
	Else
		If PosSrv(aCodfol[176,1],SRA->RA_FILIAL,"RV_BASCAL") <> "2"
			nBase := Salario
		Else
			nBase := SalMes
		EndIf
	EndIf

	dVctoExp := If( nTpMulta == 1, SRA->RA_VCTOEXP, SRA->RA_VCTEXP2 )
	dVctoExp := If( lMulDeterm, SRA->RA_DTFIMCT, dVctoExp )

	If P_ADIMULEX
		nAdic := NPERIC + NINSALUB + VAL_ANU + VAL_BIE + VAL_TRI + VAL_QUA + VAL_QUI + NADCCONF + NADCTRF + NADTSERV  
		// Atualiza valor de base de calculo
		nOrdGrPd++    
		cCodPd	:= aCodfol[176,1]
		If ( nPosPd := aScan(aSalBase, { |X| X[1] == cCodPd } ) ) == 0
			aAdd(aSalBase,{cCodPd,nBase + nAdic,nOrdGrPd})
		Else
			aSalBase[nPosPd,2] := nBase + nAdic
			aSalBase[nPosPd,3] := nOrdGrPd
		EndIf		
		If !lMulDeterm
			fGeraVerba(aCodfol[176,1],Round( ( ( ( nBase + nAdic ) / nDiasC) * (dVctoExp - dDatadem1) ) / 2,2))
		Else
			fGeraVerba(aIncRes[19],Round( ( ( ( nBase + nAdic ) / nDiasC) * (dVctoExp - dDatadem1) ) / 2,2))
		Endif		
	Else	
		If !lMulDeterm
			fGeraVerba(aCodfol[176,1],Round( ( (nBase / nDiasC) * (dVctoExp - dDatadem1) ) / 2,2))
		Else
			fGeraVerba(aIncRes[19],Round( ( (nBase / nDiasC) * (dVctoExp - dDatadem1) ) / 2,2))	
		Endif
	EndIf

Return

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³fAbatPago 	³ Autor ³ Equipe Advanced RH  ³ Data ³04/03/2002³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Se For Complementar e depois da Valoriza Subtrair o Valor ja³
³          ³pago na Rescisao Anterior guardado na Matriz aPdResc		³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fAbatPago()													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL 														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³GPEM040   												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fAbatPago()

	Local cRefFer		:= GetMvRH("MV_REFFER",NIL,"A")
	Local aPdAux		:= {}
	Local nPos			:= 0.00
	Local nX			:= 0.00
	Local nLenaPd		:= 0
	Local nLenoObj		:= 0
	Local nPosPeriodo	:= 0
	Local nPosObjPd		:= 0
	Local nPosObjHoras	:= 0
	Local nPosObjValor	:= 0
	Local nPosObjTipo2	:= 0
	Local nPosPd		:= 0
	Local nPosHoras		:= 0
	Local nPosValor		:= 0
	Local nPosTipo2		:= 0
	Local nPosDelet		:= 0
	Local nValAux		:= 0

	Local cComplSind 	:= ""
	Local cDtIniBus		:= ""
	Local cDtFimBus		:= ""
	Local cPDAviso		:= ( aCodFol[111,1] + "_" + aCodFol[115,1] + "_" + aCodFol[230,1] + "_" + aCodFol[231,1] + "_";
	+ aCodFol[252,1] + "_" + aCodFol[250,1] + "_" + aCodFol[253,1])
	Local cPDRescis		:= aCodFol[048,1]
	Local dDataDiss		:= CtoD("//")
	Local lDissApos		:= .F.					  

	If lRescDis .And. SRG->(ColumnPos("RG_PDRESC")) > 0
		cComplSind := M->RG_PDRESC
		cDtIniBus := Alltrim(STR(Year(SRG->RG_DATADEM)) + STRZERO(Month(SRG->RG_DATADEM),2) + STRZERO(Day(SRG->RG_DATADEM)+1,2))
		cDtFimBus := Alltrim(STR(Year(SRG->RG_DATADEM)+10) + STRZERO(Month(SRG->RG_DATADEM),2) + STRZERO(Day(SRG->RG_DATADEM)+1,2))

		//Verifica se possui reajuste por dissídio e se ele foi dado após a data de demissão.
		lDissApos:= fAumentSal(SRG->RG_FILIAL, SRG->RG_MAT, cDtIniBus,cDtFimBus,@dDataDiss)
	EndIf

	//Tratamento para FASE 4 que utiliza objeto
	If Type("oSrr") == "U"
		nLenaPd := Len( aPdResc )
		aPdAux := aClone(aPdResc)

		For nX := 1 To nLenaPD
			IF aPdResc[nX, 9] != "D" .And. ( ( nPos := aScan(aPd,{ |x| x[1]+x[11] == aPdAux[nX,1] + aPdAux[nX,11] .And. x[9] # "D" .And. x[5] > 0 .And. !( x[1] == aCodFol[046,1] ) } ) ) > 0.00;
			.Or. ( nPos := aScan(aPd,{ |x| x[1] == aPdAux[nX,1] .And. x[9] # "D" .And. x[5] > 0 .And. !( x[1] == aCodFol[046,1] ) .And. x[7] # "G" } ) ) > 0.00 )

				/*
				ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				³ Se nao for Verbas de Insalubridade.                        ³
				ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				IF !( aPD[nPos,1] $ ( aCodFol[037,1] + "_" + aCodFol[038,1] + "_" + aCodFol[039,1] ) )
					//-- Trata verbas indenizadas calculadas para um unico periodo. (Legado)
					If ( aPdAux[nX,1]$ aCodFol[086,1]+"."+ aCodFol[248,1]) .and. ( ( cRefFer == "A" .and. Int(aPdAux[nX,4] ) > 12 ) .or. (cRefFer == "D" .and. Int(aPdAux[nX,4] ) > 30))
						//- Se apresenta mais de um periodo de ferias sob um unico lancamento
						//-- Deve apurar a diferencia proporcionalmente
						aPd[nPos,5] -= ( Int( aPd[nPos,4] ) *  aPdAux[nX,5] ) / ( Int( aPdAux[nX,4] ) )
					Else
						nValAux := aPd[nPos,5]
						aPd[nPos,5] := aPd[nPos,5] - aPdAux[nX,5]
						aPdAux[nX,5] -= nValAux
					EndIf

					If aPd[nPos,5] <= 0
						aPd[nPos,9] := "D"
					EndIf

					/*
					ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					³ Caso Contrario, verifica se o novo Valor e Menor que o   An³
					³ teriormente Calculado e: Se nao For Valor do Ponto Eletroni³
					³ co, Gerado ou Informado, Deleta de aPd Caso Contrario  zera³
					³ o Valor													 ³
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				ElseIf aPd[nPos,5] < aPdAux[nX,5]
					IF aPd[nPos,7] $ "EGI"
						aPd[nPos,5] := 0.00
					Else
						aPd[nPos,9] := "D"
					EndIf	
					/*
					ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					³ Se nao, apura a Diferenca.                                 ³
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				Else
					//-- Trata verbas indenizadas calculadas para um unico periodo. (Legado)
					If (aPdAux[nX,1]$ aCodFol[086,1]+"."+ aCodFol[248,1]) .and. ( Int(aPdAux[nX,4] ) > 12 )
						//- Se apresenta mais de um periodo de ferias sob um unico lancamento
						//-- Deve apurar a diferencia proporcionalmente
						aPd[nPos,5] -= ( Int( aPd[nPos,4] ) *  aPdAux[nX,5] ) / ( Int( aPdAux[nX,4] ) )
					Else
						nValAux := aPd[nPos,5]
						aPd[nPos,5] := aPd[nPos,5] - aPdAux[nX,5]
						aPdAux[nX,5] -= nValAux
					EndIf	
				EndIf
				If aPd[nPos,5] == 0 //Se valor for zerado, marca a verba como deletada para não interferir no calculo do FGTS.
					aPd[nPos,9] := "D"
				EndIf

				//Se for rescisão complementar por dissídio, com dissídio concedido e data de reajuste após a data de demissão
				//Considera o campo RCE_PDRESC do sindicato para o calculo das diferenças.
				If lRescDis .And. lDissApos .And. !Empty(cComplSind)
					//Se no sindicato o RCE_PDRESC estiver "2" = aviso, considera somente as verbas de aviso e
					//faz a proporção dos dias de aviso do mês da rescisão.
					If cComplSind == "2"
						nBaseDias := Day(SRG->RG_DTAVISO + NDIASAV)
						//Se a data do reajuste por dissídio for maior que a data final do aviso, nenhuma verba é considerada.
						If	(SRG->RG_DTAVISO + NDIASAV) < dDataDiss
							aPd[nPos,9] := "D"
							aPd[nPos,5] := 0.00
							//Se a data do reajuste por dissídio estiver dentro da data do aviso, considera somente as verbas de aviso.
						Else
							//Se não for uma verba de aviso, não será considerada
							If !( aPD[nPos,1] $ cPDAviso )
								aPd[nPos,9] := "D"
								aPd[nPos,5] := 0.00
							Else
								If aPd[nPos,4] == NDIASAV
									aPd[nPos,4] := nBaseDias
								Endif
								//Faz a proporção do valor com os dias de aviso do mês.
								aPd[nPos,5] := (aPd[nPos,5] / NDIASAV * nBaseDias)
							Endif
						Endif
						//Se no sindicato o RCE_PDRESC estiver "3" = verbas rescisórias + aviso, não considera o saldo de salário.
					ElseIf cComplSind == "3"
						//Não considera o saldo de salário
						If ( aPD[nPos,1] $ cPDRescis )
							aPd[nPos,9] := "D"
							aPd[nPos,5] := 0.00
						Endif
					Endif
				Endif


			EndIf


		Next nX

		nPos := aScan(aPdAux,{ |x| x[1] == aCodFol[177,1] .and. x[9] # "D" }) 

		If nPos > 0
			nVlMultaPg := aPdAux[nPos,5]
		EndIf	
	Else
		nPosPeriodo		:= GdFieldPos( "RR_PERIODO", oSrr:aHeader )
		nPosObjPd		:= GdFieldPos( "RR_PD", oSrr:aHeader )
		nPosObjHoras	:= GdFieldPos( "RR_HORAS", oSrr:aHeader )
		nPosObjValor	:= GdFieldPos( "RR_VALOR", oSrr:aHeader )
		nPosObjTipo2	:= GdFieldPos( "RR_TIPO2", oSrr:aHeader )
		nPosPd			:= GdFieldPos( "RR_PD", aSrrHeader )
		nPosHoras		:= GdFieldPos( "RR_HORAS", aSrrHeader )
		nPosValor		:= GdFieldPos( "RR_VALOR", aSrrHeader )
		nPosTipo2		:= GdFieldPos( "RR_TIPO2", aSrrHeader )
		nPosDelet		:= Len( aSrrHeader )+1
		nLenoObj		:= Len( oSrr:aCols )

		For nX := 1 To nLenoObj           

			If ( nPos := aScan( aColsResc, { |x| x[ nPosPd ] == oSrr:aCols[ nX, nPosObjPd ] .and. !x[nPosDelet] }) ) > 0.00

				/*                          
				ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				³ Se nao for Verbas de Insalubridade.                        ³   
				ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				If !( oSrr:aCols[nX, nPosObjPd] $ ( fGetCodFol( "0037", .F. ) + "_" + fGetCodFol( "0038", .F. ) + "_" + fGetCodFol( "0039", .F. )) ) .Or.;
				( cPaisLoc $ "COL|BOL|PER|EQU" .And. !(oSrr:aCols[nX, nPosObjPd] $ ( fGetCodFol( "0037", .F. ) + "_" + fGetCodFol( "0038", .F. ) + "_" + fGetCodFol( "0039", .F. ) + "_" + fGetCodFol( "0126", .F. ))) )

					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					³ Resc. Anterior³ Resc. Atual ³ Esperado  ³
					³    Calculada  ³	Calculada   ³ subtracao ³
					³    Informada  ³	Calculada   ³ Zera      ³
					³    Informada  ³	Informada	³ Ignora    ³
					³    Calculada  ³	Informada   ³ Ignora    ³                              
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					If aColsResc[nPos, nPosTipo2] == "I" .and. oSrr:aCols[nX, nPosObjTipo2] # "I" 
						oSrr:aCols[nX, nPosObjHoras] := 0.00
						oSrr:aCols[nX, nPosObjValor] := 0.00  
					Else
						/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						³ Se ambas as verbas forem calculadas, ou ambas informadas e que sejam  ³
						³ do mesmo periodo, realiza a subtracao.                                ³
						ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
						If  ( oSrr:aCols[nX, nPosObjTipo2] # "I" .And. aColsResc[nPos, nPosTipo2] # "I") .Or. ;
						( oSrr:aCols[nX, nPosObjTipo2] = "I" .And. aColsResc[nPos, nPosTipo2] == "I" .And. oSrr:aCols[nX, nPosPeriodo]  == aColsResc[nPos, 10] )
							oSrr:aCols[nX, nPosObjHoras] := Round(oSrr:aCols[nX, nPosObjHoras],X3DECIMAL("RR_HORAS")) - Round(aColsResc[nPos, nPosHoras],X3DECIMAL("RR_HORAS"))
							oSrr:aCols[nX, nPosObjHoras] := IIF(oSrr:aCols[nX, nPosObjHoras] < 0, 0, oSrr:aCols[nX, nPosObjHoras])
							oSrr:aCols[nX, nPosObjValor] := Round(oSrr:aCols[nX, nPosObjValor],X3DECIMAL("RR_VALOR")) - Round(aColsResc[nPos, nPosValor],X3DECIMAL("RR_VALOR"))
							oSrr:aCols[nX, nPosObjValor] := IIF(oSrr:aCols[nX, nPosObjValor] < 0, 0, oSrr:aCols[nX, nPosObjValor])
						Endif  
					Endif	

					/*
					ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					³ Caso Contrario, verifica se o novo Valor e Menor que o   An³                          
					³ teriormente Calculado e: Se nao For Valor do Ponto Eletroni³
					³ co, Gerado ou Informado, Deleta de aPd Caso Contrario  zera³
					³ o Valor													 ³
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				ElseIf oSrr:aCols[nX, nPosObjValor] < aColsResc[nPos, nPosValor]
					If oSrr:aCols[nX, nPosObjTipo2] $ "EG"
						oSrr:aCols[nX, nPosObjValor] := 0.00
					Else
						oSrr:aCols[nX, nPosDelet] := .T. 
					EndIf

					/*
					ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					³ Se nao, apura a Diferenca.                                 ³
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				Else
					oSrr:aCols[nX, nPosObjHoras] := Round(oSrr:aCols[nX, nPosObjHoras],X3DECIMAL("RR_HORAS")) - Round(aColsResc[nPos, nPosHoras],X3DECIMAL("RR_HORAS"))
					oSrr:aCols[nX, nPosObjHoras] := IIF(oSrr:aCols[nX, nPosObjHoras] < 0, 0, oSrr:aCols[nX, nPosObjHoras])
					oSrr:aCols[nX, nPosObjValor] := Round(oSrr:aCols[nX, nPosObjValor],X3DECIMAL("RR_VALOR")) - Round(aColsResc[nPos, nPosValor],X3DECIMAL("RR_VALOR"))
					oSrr:aCols[nX, nPosObjValor] := IIF(oSrr:aCols[nX, nPosObjValor] < 0, 0, oSrr:aCols[nX, nPosObjValor])
				EndIf
			EndIf
		Next nX	
	EndIf

Return( .T. )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³fFgtsRes 	³ Autor ³ Equipe Advanced RH  ³ Data ³04/03/2002³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Apurar os Valores de FGTS a serem pagos na Rescisao			³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fFgtsRes()													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL 														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³GPEM040   												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fFgtsRes()

	Local nFgtsRec 	:= 0
	Local nPercRec 	:= 0
	Local nPerFgts
	Local nPos	   	:= 0
	Local nFgtsRec1	:= 0
	Local nBsFGTSDis:= 0
	Local nRegAnt	:= 0
	Local nPos247	:= 0

	lRescDis	:= If( Type("lRescDis")=="U",.F.,lRescDis)//Rescisao Complementar por Dissidio

	//--Verifica Qual Percentual de FGTS deve Aplicar
	IF Type("SRA->RA_PERFGTS") # "U" .and. SRA->RA_PERFGTS > 0.00
		nPerFgts := SRA->RA_PERFGTS / 100
	Else
		nPerFgts := IF (SRA->RA_TPCONTR$ " *1",nFgtsCt1,nFgtsCt2)
	EndIf

	If lRescDis .and. !lProxMes
		nRegAnt	:= SRG->(Recno())
		SRG->(DbGoTo(nRegSrg))
		SRR->(DbSetOrder(1)) //RR_FILIAL+RR_MAT+RR_TIPO3+DTOS(RR_DATA)+RR_PD+RR_CC
	EndIf		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  CALCULO DO FGTS                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nFgts_b := nFgts13_b := 0.00

	If aIncRes[6] = "S" 

		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Tratamento da incidencia Verba 247 - Desc. Liquido 13o. 2a. Parc. Rescisao    ³ 
		³ Recolhimento do FGTS 13.Salario para "DISPENSA PELO EMPREGADOR" sera realizado³
		³ GRFC, por e por isso a verba 247 NAO devera possuir incidencia para FGTS      ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */
		nPos	:= aScan(apdv,{|X| X[1] == aCodFol[247,1]})
		nPos247 := aScan(apd,{|X| X[1] == aCodFol[247,1]})

		If nPos > 0
			//Se a segunda parcela do 13º tiver sido paga no periodo ANTERIOR a rescisão, 
			//o recolhimento do FGTS já foi feito na folha de pagamento do período anterior, 
			//portanto não deve considerar a base cheia e a incidencia de FGTS permance com "S"
			If nPos247 == 0 .or. AnoMes(aPd[npos247,18]) == cPeriodo 
				aPdv[nPos,6]	:= "N"
			EndIf 
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CALCULO DO FGTS SALARIO                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF aScan(aPd,{ |X| X[1] = aCodfol[119,1] .and. X[9] # "D" } ) = 0
			fCFgts(aCodfol,@nfgts_b,,,'R')	// FGTS DO MES

			//--Tratamento Fgts salario negativo
			If nFgts_b < 0	  
				nFgts_b 	:= nFgts_b * (-1)
				nFgtsRec1 	:= NoRound(nFgts_b * nPerFgts,2)
				If !Empty(aCodfol[823,1]) // se tiver identificador de fgts a recuperar salario
					//--Carrega o Percentual da Verba para aplicar no valor a recuperar
					nPercRec := PosSrv(aCodFol[823,1],SRA->RA_FILIAL,"RV_PERC")/100
					nFgtsRec1:= nFgtsRec1 * nPercRec
					fMatriz(aCodfol[823,1], nFgtsRec1  , , , , ,"R" )
				EndIf	
				nFgts_b := 0.00
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ CALCULO DO FGTS 13o .                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			fCFgts13(aCodfol,@nfgts13_b,,,'R')

			//--Tratamento Fgts 13o negativo por deposito antecipado em ferias
			IF nFgts13_b < 0
				nFgts13_b 	:= nFgts13_b * (-1)
				nFgtsRec	:= 	NoRound(nfgts13_b * nPerFgts,2)
				IF aCodfol[292,1] # Space(3)
					//--Carrega o Percentual da Verba para aplicar no valor a recuperar
					nPercRec := PosSrv(aCodFol[292,1],SRA->RA_FILIAL,"RV_PERC")/100
					nFgtsRec := nFgtsRec * nPercRec
					fMatriz(aCodfol[292,1], nFgtsRec   , , , , ,"R" )
				EndIf	
				nFgts13_b 	:=	0.00
			EndIf	     	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava no codigo de Pagto. de Rescisao                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//--Tratamento Fgts Salario negativo 
			If nFgts_b > 0	  
				If lRescDis  
					If lProxMes
						fMatriz(aCodfol[339,1], NoRound(nfgts_b * nPerFgts,2) , , , , ,"R" )		
						//--Base Fgts
						fMatriz(aCodfol[337,1], nfgts_b   , , , , ,"R" )
					Else
						If SRR->(DbSeek(SRG->RG_FILIAL + SRG->RG_MAT + "R" + DtoS(SRG->RG_DTGERAR) + aCodFol[293,1] )) //Base FGTS Dissidio
							fMatriz(aCodfol[337,1], Max(nfgts_b-SRR->RR_VALOR,0) , , , , ,"R" )		

							fMatriz(aCodfol[293,1], SRR->RR_VALOR , , , , ,"R" ) //--Base Fgts
							nBsFGTSDis := Max(nfgts_b-SRR->RR_VALOR,0)

							If SRR->(DbSeek(SRG->RG_FILIAL + SRG->RG_MAT + "R" + DtoS(SRG->RG_DTGERAR) + aCodFol[119,1] )) //--FGTS rescisao
								fMatriz(aCodfol[119,1],SRR->RR_VALOR , , , , ,"R" )		
							EndIf    		
							fMatriz(aCodfol[339,1], NoRound(nBsFGTSDis * nPerFgts,2) , , , , ,"R" )//--FGTS Dissidio		
						EndIf
					EndIf	
				Else
					fMatriz(aCodfol[119,1], NoRound(nfgts_b * nPerFgts,2) , , , , ,"R" )		
					//--Base Fgts
					fMatriz(aCodfol[293,1], nfgts_b   , , , , ,"R" )
				EndIf	
			EndIf

			IF nFgts13_b > 0
				If lRescDis 
					If lProxMes
						//--Fgts 13o
						fMatriz(aCodfol[400,1], NoRound(nfgts13_b * nPerFgts,2) , , , , ,"R" )		
						//Base fgts 13o
						fMatriz(aCodfol[398,1], nfgts13_b , , , , ,"R" )
					Else 
						If SRR->(DbSeek(SRG->RG_FILIAL + SRG->RG_MAT + "R" + DtoS(SRG->RG_DTGERAR) + aCodFol[294,1] ))
							fMatriz(aCodfol[398,1], Max(nfgts13_b-SRR->RR_VALOR,0 ) , , , , ,"R" )//--Base Fgts 13o Dissidio

							fMatriz(aCodfol[294,1], SRR->RR_VALOR , , , , ,"R" ) //--Base Fgts 13o Dissidio

							nBsFGTSDis := Max(nfgts13_b-SRR->RR_VALOR,0)

							If SRR->(DbSeek(SRG->RG_FILIAL + SRG->RG_MAT + "R" + DtoS(SRG->RG_DTGERAR) + aCodFol[214,1] )) //FGTS 13o
								fMatriz(aCodfol[214,1],  SRR->RR_VALOR , , , , ,"R" )		
							EndIf	
							fMatriz(aCodfol[400,1], NoRound( nBsFGTSDis * nPerFgts,2) , , , , ,"R" )//--Fgts 13o Dissidio				
						EndIf
					EndIf	
				Else
					//--Fgts 13o
					fMatriz(aCodfol[214,1], NoRound(nfgts13_b * nPerFgts,2) , , , , ,"R" )		
					//Base fgts 13o
					fMatriz(aCodfol[294,1], nfgts13_b , , , , ,"R" )
				EndIf	
			EndIf			

		EndIf
	Else
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Tratamento da incidencia Verba 247 - Desc. Liquido 13o. 2a. Parc. Rescisao    ³ 
		³ Recolhimento do FGTS 13.Salario para "PEDIDO DE DEMISSAO"sera realizado na    ³
		³ SEFIP, por e por isso a verba 247 devera possuir incidencia para FGTS         ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */
		nPos	:= aScan(apdv,{|X| X[1] == aCodFol[247,1]})
		If nPos > 0 
			apdv[nPos,6]	:= "S" 
		EndIf

		//#######################################################################################
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CALCULO DO FGTS SALARIO                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava no Codigo de Deposito Mensal                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
		If lRescDis  
			fCFgts(aCodfol,@nfgts_b,,nAfasFgts,"R")
			fCFgts13(aCodfol,@nfgts13_b,,,"R")
		Else
			fCFgts(aCodfol,@nfgts_b,"S",nAfasFgts,"R")
			fCFgts13(aCodfol,@nfgts13_b,"S",,"R")
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava no codigo de Pagto. de Rescisao                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF nFgts_b > 0	  
			If lRescDis  
				If lProxMes
					fMatriz(aCodfol[339,1], NoRound(nfgts_b * nPerFgts,2) , , , , ,"R" )		
					//--Base Fgts
					fMatriz(aCodfol[337,1], nfgts_b   , , , , ,"R" )
				Else
					If SRR->(DbSeek(SRG->RG_FILIAL + SRG->RG_MAT + "R" + DtoS(SRG->RG_DTGERAR) + aCodFol[17,1] )) //BASE FGTS DISSIDIO
						fMatriz(aCodfol[337,1], Max(nfgts_b-SRR->RR_VALOR,0) , , , , ,"R" )		
						fMatriz(aCodfol[017,1], SRR->RR_VALOR , , , , ,"R" ) //--Base Fgts
						nBsFGTSDis := Max(nfgts_b-SRR->RR_VALOR,0)
						fMatriz(aCodfol[339,1], NoRound(nBsFGTSDis * nPerFgts,2) , , , , ,"R" )//--FGTS Dissidio		
					EndIf
				EndIf	
			EndIf	
		EndIf

		IF nFgts13_b > 0
			If lRescDis 
				If lProxMes
					//--Fgts 13o
					fMatriz(aCodfol[400,1], NoRound(nfgts13_b * nPerFgts,2) , , , , ,"R" )		
					//Base fgts 13o
					fMatriz(aCodfol[398,1], nfgts13_b , , , , ,"R" )
				Else 
					If SRR->(DbSeek(SRG->RG_FILIAL + SRG->RG_MAT + "R" + DtoS(SRG->RG_DTGERAR) + aCodFol[108,1] ))
						fMatriz(aCodfol[398,1], Max(nfgts13_b-SRR->RR_VALOR,0 ) , , , , ,"R" )//--Base Fgts 13o Dissidio
						fMatriz(aCodfol[108,1], SRR->RR_VALOR , , , , ,"R" ) //--Base Fgts 13o Dissidio
						nBsFGTSDis := Max(nfgts13_b-SRR->RR_VALOR,0)
						fMatriz(aCodfol[400,1], NoRound( nBsFGTSDis * nPerFgts,2) , , , , ,"R" )//--Fgts 13o Dissidio				
					EndIf
				EndIf	
			EndIf	
		EndIf			

	EndIf

	If !Empty(nRegAnt)
		SRG->(DbGoTo(nRegAnt))
	EndIf

Return( .T. )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³fFgtsMulta 	³ Autor ³ Equipe Advanced RH  ³ Data ³04/03/2002³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Apurar os Valores de Multa FGTS a serem pagos na Rescisao	³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fFgtsMulta( nContrMul )										³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL 														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³GPEM040   												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fFgtsMulta( nContrMul, nCtrMulDis )

	Local NvMul40 	:= 0
	Local nPerFgts
	Local nFgtSemAnt:= 0
	Local nFgtsDiss := 0
	Local nVMulDiss := 0
	Local nRegAnt	:= 0
	Static cFilCtr
	Static nPCtr
	Static nPCtrDis

	//--Verifica Qual Percentual de FGTS deve Aplicar
	IF Type("SRA->RA_PERFGTS") # "U" .and. SRA->RA_PERFGTS > 0.00
		nPerFgts := SRA->RA_PERFGTS / 100
	Else
		nPerFgts := IF (SRA->RA_TPCONTR$ " *1",nFgtsCt1,nFgtsCt2)
	EndIf

	If lRescDis .and. !lProxMes
		nRegAnt	:= SRG->(Recno())
		SRG->(DbGoTo(nRegSrg))
		SRR->(DbSetOrder(1)) //RR_FILIAL+RR_MAT+RR_TIPO3+DTOS(RR_DATA)+RR_PD+RR_CC
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calculo da Multa 40 %                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF aIncRes[7] = "S"
		nValDep := 0.00
		nPos := aScan(aPd,{ |X| X[1] = aCodfol[118,1] .and. X[9] # "D" } )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera Multa qdo for complementar                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF nPos > 0
			nValDep := aPd[nPos,5]
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ FGTS Mes Anterior                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPos := aScan(aPd,{ |X| X[1] = aCodfol[117,1] .and. X[9] # "D" } )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera Vlr multa qdo for complementar                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF nPos > 0
			nValDep += aPd[nPos,5]
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ FGTS Semanas Anteriores                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SRA->RA_TIPOPGT == "S"
			nPos := aScan(aPd,{ |X| X[1] = aCodfol[649,1] .and. X[9] # "D" } )
			IF nPos > 0
				nFgtSemAnt += aPd[nPos,5]
			EndIf
		EndIf

		aEval(aPd, {|aPd| If( aPd[1] == aCodfol[337,1] .and. aPd[9] # "D", nFgts_b += aPd[5], ) } )
		aEval(aPd, {|aPd| If( aPd[1] == aCodfol[398,1] .and. aPd[9] # "D", nFgts13_b += aPd[5], ) } )
		//Em caso de total do Saldo for par, soma 1 centavo para igualar ao sistema Concectividade da Caixa. 
		//Necessário pois o sistema da Caixa realiza o cálculo direto, multiplicando por 50%, enquanto gravamos 40% + 10%.
		nVMul40 := (nValDep + (NoRound((nFgts13_b * nPerFgts),2) + NoRound((nFgts_b * nPerFgts),2) + NoRound((nFgtSemAnt * nPerFgts),2)))
		If nVMul40 != 0 .And. Mod(nVMul40*100,2) == 0
			nVMul40 := NoRound(nVMul40 * nPercFgts, 2) + 0.01
		Else
			nVMul40 := NoRound(nVMul40 * nPercFgts, 2)
		EndIf

		If !lRescDis  	
			fMatriz(aCodfol[120,1],nVMul40, , , , ,"R")
		ElseIf lRescDis .and. !lProxMes
			If SRR->(DbSeek(SRG->RG_FILIAL + SRG->RG_MAT + "R" + DtoS(SRG->RG_DTGERAR) + aCodFol[120,1] ))
				fMatriz(aCodfol[120,1],SRR->RR_VALOR, , , , ,"R")
			EndIf
		EndIf	

		If lRescDis
			aEval(aPd, {|aPd| If( aPd[1] == aCodfol[337,1] .and. aPd[9] # "D", nFgtsDiss += aPd[5], ) } )
			aEval(aPd, {|aPd| If( aPd[1] == aCodfol[398,1] .and. aPd[9] # "D", nFgtsDiss += aPd[5], ) } )

			nVMulDiss := NoRound( ( nValDep + NoRound( nFgtsDiss * nPerFgts, 2 ) ) * nPercFgts, 2 )
			fMatriz(aCodfol[712,1],nVMulDiss, , , , ,"R")
		EndIf

		IF aIncRes[2] <> "A" .And. (aCodFol[297,1] # Space(3) .Or. aCodFol[727,1] # Space(3))
			//--Carregar o % da contribuicao sobre Fgts
			IF cFilCtr = Nil .or. cFilCtr # SRA->RA_FILIAL
				cFilCtr := SRA->RA_FILIAL
				If aCodFol[297,1] # Space(3)	
					nPCtr	:= PosSrv(aCodFol[297,1],SRA->RA_FILIAL,"RV_PERC") /100
				EndIf
				IF aCodFol[727,1] # Space(3)
					nPCtrDis	:= PosSrv(aCodFol[727,1],SRA->RA_FILIAL,"RV_PERC") /100
				EndIf
			EndIf	
			IF ValType( nPCtr ) == "N" .And. nPCtr > 0	
				If !lRescDis	
					nContrMul := NoRound((nValDep + (NoRound((nFgts13_b * nPerFgts),2) + NoRound((nFgts_b * nPerFgts),2) + NoRound((nFgtSemAnt * nPerFgts),2))) * nPCtr, 2)
				ElseIf lRescDis .and. !lProxMes
					If SRR->(DbSeek(SRG->RG_FILIAL + SRG->RG_MAT + "R" + DtoS(SRG->RG_DTGERAR) + aCodFol[297,1] ))
						fMatriz(aCodfol[297,1],SRR->RR_VALOR, , , , ,"R")
					EndIf
				EndIf	
			EndIf	
			IF lRescDis .And. ValType( nPCtrDis ) == "N" .And. nPCtrDis > 0	
				nCtrMulDis := NoRound( ( nValDep + NoRound(nFgtsDiss * nPerFgts, 2 ) ) * nPCtrDis, 2 )
			EndIf
		EndIf	
	EndIf

	If !Empty(nRegAnt)
		SRG->(DbGoTo(nRegAnt))
	EndIf

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³fDesMultConEx ³ Autor ³ Allyson M 	    ³ Data ³ 22.07.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera a verba de multa de contrato de experiencia       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEM040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±/*/
Function fDesMultConEx( nTpMulta )

	Local dVctoExp := cTod("")
	Local nBase	   := 0
	Local nComis   := 0
	Local nGComis  := 0
	Local nMedCom  := 0
	Local nMeses   := 0
	Local nPos     := 0     
	Local nAdic	   := 0

	Default nTpMulta := 1

	If SRA->RA_CATFUNC == "C" .And. SRA->RA_SALARIO == 0
		//Garantia de comissao do sindicato do funcionario
		nGComis := fDesc("RCE", SRA->RA_SINDICA, "RCE_GCOMISS", Nil, SRA->RA_FILIAL)
		//Numero de meses para media
		nMeses 	:= DateDiffMonth( SRA->RA_ADMISSA , dDataDem ) + 1
		//Busca o valor das verbas de comissao e garantia de comissao no acumulado desde a admissao ate a data de demissao
		nComis 	:= fBuscaAcm(aCodfol[121,1]+"/"+aCodfol[122,1]+"/"+aCodfol[165,1]+"/"+aCodfol[166,1]+"/"+aCodfol[347,1],,SRA->RA_ADMISSA,dDataDem,"V")
		//Se considerar o mes atual para as medias, busca o valor das verbas geradas no calculo da rescisao
		If lMesAtu
			aEval( aPd ,{ |aPd| IF(aPd[1] $ aCodfol[121,1]+"/"+aCodfol[122,1]+"/"+aCodfol[165,1]+"/"+aCodfol[166,1]+"/"+aCodfol[347,1] .And. aPd[3] = cSemana .And. aPd[9] # "D", nComis += aPd[5], Nil) } )	
		EndIf
		//Divide o total da comissao pelo numero de meses trabalhados
		nMedCom := nComis / nMeses
		//Caso a media seja menor do que a garantia de comissao utiliza a garantia de comissao
		nBase := If( nMedCom < nGComis , nGComis, nMedCom)
	Else
		If PosSrv(aCodfol[177,1],SRA->RA_FILIAL,"RV_BASCAL") <> "2"
			nBase := Salario
		Else
			nBase := SalMes
		EndIf
	EndIf

	dVctoExp := If( nTpMulta == 1, SRA->RA_VCTOEXP, SRA->RA_VCTEXP2 )

	If P_ADIMULEX         
		nAdic := NPERIC + NINSALUB + VAL_ANU + VAL_BIE + VAL_TRI + VAL_QUA + VAL_QUI + NADCCONF + NADCTRF + NADTSERV
		nMulta := Round( ( ( ( nBase + nAdic ) / nDiasC) * (dVctoExp - dDatadem) ) / 2, 2)
	Else	
		nMulta := Round( ( (nBase / nDiasC) * (dVctoExp - dDatadem) ) / 2, 2)
	EndIf

Return(nMulta)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fIntegraRes³ Autor ³ Marcelo Silveira	    ³ Data ³ 29/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Integracao do calculo de rescisao				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fIntegraRes(cFilFun,cMatFun,cProcesso,cRotDe,cRotPara,cPerDe,cPerPara,cNPagDe,cNPagPara)
	Local aArea		:= GetArea()
	Local cEfetiva	:= ""
	Local dDataAux	:= CtoD("")
	Local lRet		:= .T.

	DbSelectArea("SRG")
	DbSetOrder(1) //RG_FILIAL+RG_MAT+DTOS(RG_DTGERAR)

	If DbSeek(cFilFun+cMatFun)
		While SRG->(!Eof() .and. RG_FILIAL + RG_MAT == cFilFun + cMatFun)
			If SRG->RG_PROCES == cProcesso .and. SRG->RG_PERIODO == cPerDe
				cEfetiva := SRG->RG_EFETIVA
				dDataAux := SRG->RG_DTGERAR
			EndIf
			SRG->(DbSkip())
		EndDo

		DbSelectArea("SRR")
		DbSetOrder(RetOrder("SRR","RR_FILIAL+RR_MAT+RR_PERIODO+RR_ROTEIR+RR_SEMANA+RR_PD+RR_CC+RR_SEQ+DTOS(RR_DATA)"))

		If DbSeek(cFilFun+cMatFun+cPerDe+cRotDe+cNPagDe)
			fAtuRGB(cFilFun,cMatFun,cProcesso,cPerPara,cNPagPara)
			While SRR->(!Eof() .and. RR_FILIAL+RR_MAT+RR_PERIODO+RR_ROTEIR+RR_SEMANA == cFilFun+cMatFun+cPerDe+cRotDe+cNPagDe)
				If cEfetiva == "S" .And. SRR->RR_DATA == dDataAux
					RGB->( RecLock( "RGB" , .T. ) )

					RGB->RGB_FILIAL	:= SRR->RR_FILIAL
					RGB->RGB_MAT 	:= SRR->RR_MAT
					RGB->RGB_CC		:= SRR->RR_CC
					RGB->RGB_PD		:= SRR->RR_PD
					RGB->RGB_HORAS	:= SRR->RR_HORAS
					RGB->RGB_DTREF	:= SRR->RR_DATAPAG
					RGB->RGB_TIPO1	:= SRR->RR_TIPO1
					RGB->RGB_TIPO2	:= "G"
					RGB->RGB_VALOR	:= SRR->RR_VALOR
					RGB->RGB_PARCEL	:= 0
					RGB->RGB_SEQ	:= SRR->RR_SEQ
					RGB->RGB_ITEM 	:= SRR->RR_ITEM
					RGB->RGB_CLVL 	:= SRR->RR_CLVL
					RGB->RGB_PROCES	:= cProcesso
					RGB->RGB_PERIOD	:= cPerPara
					RGB->RGB_ROTEIR	:= cRotPara
					RGB->RGB_SEMANA	:= cNPagPara
					RGB->RGB_ROTORI	:= cRotDe
					If cPaisLoc == "BRA"
						RGB->RGB_IDCMPL	:= SRR->RR_IDCMPL
					EndIf

					RGB->(MsUnLock())
				EndIf

				SRR->(DbSkip())
			EndDo
		EndIf
	EndIf

	RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³BuscaTRP   ³ Autor ³ Leandro Drumond	    ³ Data ³ 09/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca registros na tabela temporaria TRP			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BuscaTRP(cChave,nHoras)
	Local aArea	:= GetArea()
	Local lRet 	:= .F.

	If TRP->(DbSeek(cChave))
		lRet   := .T.
		nHoras := TRP->RP_HORAS
	EndIf

	RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fComplAvP ºAutor  ³ Mauricio MR        º Data ³  20/10/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Complementa aviso previo conforme anos de casa, a partir deº±±
±±º          ³ 13.10.11 para o Brasil.									  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM040 / GPEM630                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function fComplAvP(dDatadem1,nAnosCasa,cTipoAviso,lFormula,cTpAvRFY)
	//--Lei do Aviso Prévio Proporcional no. 12.506, de 11.10.2011 - DOU de 13.10.2011  
	//-- 30 dias de aviso para ate 1 ano de serviço na mesma empresa. Acrescido de 3 dias por ano de serviço prestado na mesma empresa
	//-- ate o maximo de 60 (sessenta) dias, perfazendo um total de até 90 (noventa) dias.
	Local nOri			:= 0
	Local lProj 		:= .F.
	Local lProjeta		:= .F.
	Local nAnosAfas     := 0
	Private nDiasAv		:= 30

	Default lFormula	:= .F.
	Default cTpAvRFY	:= ""

	If !lFormula
		nDiasAv:= (fDesc( "RCE", SRA->RA_SINDICA, "RCE_DIASAV" ))
		If nDiasAv == 0
			nDiasAv:= 30
		Endif
	Endif

	P_ANOAVPRO := Max(P_ANOAVPRO,1) 

	If Type("P_CAVPPROJ") <> "U" .And. P_CAVPPROJ == "S"
		lProjeta := .T.
	Endif


	If RCE->(ColumnPos( "RCE_PRJAVT")) > 0
		If (fDesc( "RCE", SRA->RA_SINDICA, "RCE_PRJAVT" )) == "1"
			lProj := .T.
		Endif
	Else
		lProj := .F.
	Endif

	lProJav := If(Type("lProJav") <> "L", .F., lProJav)

	If nDiasAv == 0 .and. !lProJav
		nDiasAv := 30
	Endif

	If cPaisLoc=="BRA" .And. ( dDatadem1 >= CtoD('13/10/11')) .And. lProJav .And. nAnosCasa >= P_ANOAVPRO .And. (( lProj .And. cTipoAviso == "T") .Or. cTipoAviso <> "T")
		fAnosAfas(@nAnosAfas, dDatadem1 )
		nDiasAv := 30 +  Min(Int( ( ( nAnosCasa - nAnosAfas ) - ( P_ANOAVPRO - 1 ) ) ) * 3, 60 ) 
	EndIf

	If lProj .And. lProJav .And. lProjeta .And. (( lProj .And. cTipoAviso == "T") .Or. cTipoAviso <> "T") // Se projeta o aviso prévio no tipo de rescisão e no sindicato
		nOri := 1
		fAvProj(dDatadem1,nAnosCasa,dDatadem1,cTipoAviso,nOri,,,cTpAvRFY,@nDiasAv)
	Endif

	If lFormula .And. nDiasAv == 30
		nDiasAv := 0
	Endif

Return nDiasAv

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fIncResc  ³ Autor ³ Equipe RH             ³ Data ³25/07/2000³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³ Carrega Incidencia do 32 - Tipos de Rescisao               ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ fIncRes(cExp1,cExp2,aExp3,nExp4,cExp5,cExp6,cExp7)			³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ cExp1 - Filial para Pesquisa                               ³
³          ³ cExp2 - Codigo do Tipo de Rescisao                         ³
³          ³ aExp3 - Array com as Incidendias      (Referencia)         ³
³          ³ nExp4 - % do FGTS                     (Referencia)         ³
³          ³ cExp5 - Codigo de Rescisao da Rais    (Referencia)         ³
³          ³ cExp6 - Codigo de Afastamento do FGTS (Referencia)         ³
³          ³ cExp7 - Codigo AM                     (Referencia)         ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³ .T. Se Encontrou Codigo, Caso contrario .F.                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ Generico                                                   ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fIncRes( cExp1 , cExp2 , aExp3 , nExp4 , cExp5 , cExp6 ,cExp7 )

	Local aTabS043	:= {}
	Local cTab		:= "S043"
	Local cFilAux	:= ""
	Local lRet 		:= .F.
	Local nPosTab	:= 0
	Local nTamTab	:= 0

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Inicializando os Parametros                                 ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	DEFAULT cExp1 := SRA->RA_FILIAL
	DEFAULT cExp2 := ""

	aExp3 := {}
	nExp4 := 0.00
	cExp5 := ""
	cExp6 := ""
	cExp7 := ""

	cFilAux := cExp1

	GpIniTab()

	If cPaisLoc == "BOL"
		cTab := "S013"
	EndIf

	If Empty(cExp2)
		fCarrTab( @aTabS043, cTab, , .T. )
		nTamTab := Len(aTabS043)

		nPosTab := fPosTab( cTab,cFilAux,"=",1)

		If nPosTab == 0
			cFilAux := Space(FWGetTamFilial)
			nPosTab := fPosTab( cTab,cFilAux,"=",1)
		EndIf
	Else
		nPosTab := fPosTab( cTab,cFilAux,"=",1,cExp2,"=",4)

		If nPosTab == 0
			cFilAux := Space(FWGetTamFilial)
			nPosTab := fPosTab( cTab,cFilAux,"=",1,cExp2,"=",4)
		EndIf
		nTamTab := nPosTab
	EndIf

	If nPosTab > 0

		For nPosTab := nPosTab to nTamTab
			lRet := .T.

			If cPaisLoc == "BRA"
				aAdd(aExp3,fTabela(cTab,nPosTab,6))  			// 01 Indenizacao
				aAdd(aExp3,fTabela(cTab,nPosTab,7))  			// 02 Aviso Previo
				aAdd(aExp3,fTabela(cTab,nPosTab,8))  			// 03 13o. Sal Resc.
				aAdd(aExp3,fTabela(cTab,nPosTab,9))  			// 04 Ferias Proporcional
				aAdd(aExp3,fTabela(cTab,nPosTab,10))  			// 05 Fgts Mes Anterior
				aAdd(aExp3,fTabela(cTab,nPosTab,11))  			// 06 Fgts Mes Rescisao
				aAdd(aExp3,fTabela(cTab,nPosTab,12))  			// 07 Fgts Multa 40%
				aAdd(aExp3,fTabela(cTab,nPosTab,13))  			// 08 Dsr s/ Med. Ferias
				aAdd(aExp3,fTabela(cTab,nPosTab,14))  			// 09 Dsr s/ Med 13o.
				aAdd(aExp3,fTabela(cTab,nPosTab,15))  			// 10 Dsr s/ Med Av. Previo
				aAdd(aExp3,"")  				        // 11 Desconto de Ass.Medica - NAO USADO
				aAdd(aExp3,fTabela(cTab,nPosTab,20))  			// 12 Pagto. Multa Contr. Exp.
				aAdd(aExp3,fTabela(cTab,nPosTab,21))  			// 13 Desc. Multa Contr. Exp.
				aAdd(aExp3,fTabela(cTab,nPosTab,22))  			// 14 Multa Disp Antes Dissidio
				aAdd(aExp3,fTabela(cTab,nPosTab,23))  			// 15 Saldo de Salario
				aAdd(aExp3,fTabela(cTab,nPosTab,26))  			// 16 Mot. eSocial
				aAdd(aExp3,fTabela(cTab,nPosTab,27))  			// 17 Projeta Aviso?
				aAdd(aExp3,fTabela(cTab,nPosTab,28))  			// 18 Tipo Rescisão Diretor - NAO USADO
				aAdd(aExp3,fTabela(cTab,nPosTab,29))  			// 19 Pagamento Multa Contrato Tempo Determinado
				aAdd(aExp3,fTabela(cTab,nPosTab,30))  			// 20 Ferias Vencidas
				nExp4	:= fTabela(cTab,nPosTab,16)/100			// % do FGTS
				cExp5	:= fTabela(cTab,nPosTab,17)            // Codigo de Rescisao RaIS
				cExp6	:= fTabela(cTab,nPosTab,18)            // Codigo Afastamento FGTS
				cExp7	:= fTabela(cTab,nPosTab,19)				// Codigo para AM
			ElseIf cPaisLoc == "PAR"   //Compatibilizar
				aAdd(aExp3  ,Subs(SRX->RX_TXT,31,1))  // 01 Ferias Proporcional
				aAdd(aExp3  ,Subs(SRX->RX_TXT,32,1))  // 02 13ro Proporcional
				aAdd(aExp3  ,Subs(SRX->RX_TXT,33,1))  // 03 Pagar Indemnizacao
				aAdd(aExp3  ,Subs(SRX->RX_TXT,34,1))  // 04 Desc. Indemnizacao
				aAdd(aExp3  ,Subs(SRX->RX_TXT,35,1))  // 05 Pagar Pre-Aviso
				aAdd(aExp3  ,Subs(SRX->RX_TXT,36,1))  // 06 Desc. Pre-Aviso
				aAdd(aExp3  ,"")  						  // 07 Compatibilidade GPE BRASIL
				aAdd(aExp3  ,"")  						  // 08 Compatibilidade GPE BRASIL
				aAdd(aExp3  ,"")  						  // 09 Compatibilidade GPE BRASIL
				aAdd(aExp3  ,"")  						  // 10 Compatibilidade GPE BRASIL
				aAdd(aExp3  ,"")  						  // 11 Compatibilidade GPE BRASIL
				aAdd(aExp3  ,"")  						  // 12 Compatibilidade GPE BRASIL
				aAdd(aExp3  ,"")  						  // 13 Compatibilidade GPE BRASIL
				aAdd(aExp3  ,"")  						  // 14 Compatibilidade GPE BRASIL
				aAdd(aExp3  ,"S")  						  // 15 Saldo de Salario
				aAdd(aExp3  ,"")  						  // 16 eSocial
				aAdd(aExp3  ,"N")  						  // 17 Projeta Aviso
				aAdd(aExp3  ,"  ")  		                    	          // 18 Tipo Rescisão Diretor - NAO USADO
				aAdd(aExp3  ,"   ")  			                          // 19 Pagamento Multa Contrato Tempo Determinado
				nExp4  	:= 0
				cExp5  	:= ""
				cExp6  	:= ""
				cExp7  	:= ""
			ElseIf cPaisLoc == "CHI" //Compatibilizar
				aAdd(aExp3  ,Subs(SRX->RX_TXT,31,1))  // 01 Ferias Proporcional
				aAdd(aExp3  ,Subs(SRX->RX_TXT,32,1))  // 02 Pagar Pre-Aviso
				aAdd(aExp3  ,Subs(SRX->RX_TXT,34,1))  // 03 Pagar Indemnizacao
				aAdd(aExp3  ,Subs(SRX->RX_TXT,35,3))  // 04 Anos Limite Ind 1981
				aAdd(aExp3  ,Subs(SRX->RX_TXT,38,3))  // 05 Limite en UFs Ind 1981
				aAdd(aExp3  ,Subs(SRX->RX_TXT,41,3)) // 06 Anos Limite Ind. 1989     
				aAdd(aExp3  ,Subs(SRX->RX_TXT,44,3)) // 07 Limite en UFs Ind 1989    
				aAdd(aExp3  ,"")  						  // 08 Compatibilidade GPE BRASIL
				aAdd(aExp3  ,"")  						  // 09 Compatibilidade GPE BRASIL
				aAdd(aExp3  ,"")  						  // 10 Compatibilidade GPE BRASIL
				aAdd(aExp3  ,"")  						  // 11 Compatibilidade GPE BRASIL
				aAdd(aExp3  ,"")  						  // 12 Compatibilidade GPE BRASIL
				aAdd(aExp3  ,"")  						  // 13 Compatibilidade GPE BRASIL
				aAdd(aExp3  ,"")  						  // 14 Compatibilidade GPE BRASIL
				aAdd(aExp3  ,Subs(SRX->RX_TXT,33,1)) 	  // 15 Saldo de Salario
				aAdd(aExp3  ,"")  						  // 16 eSocial
				aAdd(aExp3  ,"N")  						  // 17 Projeta Aviso
				aAdd(aExp3  ,"  ")  		                    	          // 18 Tipo Rescisão Diretor - NAO USADO
				aAdd(aExp3  ,"   ")  			                          // 19 Pagamento Multa Contrato Tempo Determinado
				nExp4  		:= 0
				cExp5  	:= ""
				cExp6  	:= ""
				cExp7  	:= ""
			ElseIf cPaisLoc == "URU" //Compatibilizar
				Aadd(aExp3  ,Subs(SRX->RX_TXT,31,1))  // 01 Ferias Proporcional
				Aadd(aExp3  ,Subs(SRX->RX_TXT,32,1))  // 02 13ro Proporcional
				Aadd(aExp3  ,Subs(SRX->RX_TXT,33,1))  // 03 Pagar Indemnizacao
				Aadd(aExp3  ,Subs(SRX->RX_TXT,34,5))  // 04 Minimo de Jornadas
				Aadd(aExp3  ,Subs(SRX->RX_TXT,40,1))  // 05 IPD - Aguinaldo
				Aadd(aExp3  ,Subs(SRX->RX_TXT,41,1))  // 06 IPD - Vacaciones
				Aadd(aExp3  ,Subs(SRX->RX_TXT,42,1))  // 07 IPD - Salario Vacacional
				Aadd(aExp3  ,Subs(SRX->RX_TXT,43,1))  // 08 IPD - Quantidade
				Aadd(aExp3  ,Subs(SRX->RX_TXT,44,1))  // 09 Indenizacao Maternidade
				Aadd(aExp3  ,"")  						  // 10 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 11 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 12 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 13 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 14 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,Subs(SRX->RX_TXT,39,1))     // 15 Saldo de Salario
				aAdd(aExp3  ,"")  						  // 16 eSocial
				aAdd(aExp3  ,"N")  						  // 17 Projeta Aviso
				aAdd(aExp3  ,"  ")  		                    	          // 18 Tipo Rescisão Diretor - NAO USADO
				aAdd(aExp3  ,"   ")  			                          // 19 Pagamento Multa Contrato Tempo Determinado
				nExp4  		:= 0
				cExp5  	:= ""
				cExp6  	:= ""
				cExp7  	:= ""
			ElseIf cPaisLoc == "ARG" //Compatibilizar
				aAdd(aExp3,Subs(SRX->RX_TXT,31,1))  			// 01 Indenizacao
				aAdd(aExp3,Subs(SRX->RX_TXT,32,1))  			// 02 Aviso Previo Pago
				aAdd(aExp3,Subs(SRX->RX_TXT,33,1))  			// 03 Aviso Previo Desc.
				aAdd(aExp3,Subs(SRX->RX_TXT,34,1))  			// 04 SAC Sal Resc.
				aAdd(aExp3,Subs(SRX->RX_TXT,35,1))  			// 05 Ferias Proporcional
				Aadd(aExp3,Subs(SRX->RX_TXT,36,1))  		   // 06 Composicion del mes
				Aadd(aExp3,Subs(SRX->RX_TXT,37,1))  		   // 07 Aviso Previo Trabalhado
				Aadd(aExp3  ,"")  						  // 08 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 09 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 10 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 11 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 12 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 13 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 14 Compatibilidade GPE BRASIL
				aAdd(aExp3,Subs(SRX->RX_TXT,38,1))  	  // 15 Saldo de Salario
				aAdd(aExp3  ,"")  						  // 16 eSocial
				aAdd(aExp3  ,"N")  						  // 17 Projeta Aviso
				aAdd(aExp3  ,"  ")  		                    	          // 18 Tipo Rescisão Diretor - NAO USADO
				aAdd(aExp3  ,"   ")  			                          // 19 Pagamento Multa Contrato Tempo Determinado
				nExp4	:= 0
				cExp5	:= ""
				cExp6	:= ""
				cExp7	:= ""
			ElseIf cPaisLoc == "DOM"  //Compatibilizar
				aAdd(aExp3	,Subs(SRX->RX_TXT,31,1))  // 01 Indenizacao
				aAdd(aExp3	,Subs(SRX->RX_TXT,32,1))  // 02 Aviso Previo
				aAdd(aExp3	,Subs(SRX->RX_TXT,33,1))  // 03 13o. Sal Resc.
				aAdd(aExp3	,Subs(SRX->RX_TXT,34,1))  // 04 Ferias Proporcional
				aAdd(aExp3	,Subs(SRX->RX_TXT,35,1))  // 05 Desc. Aviso Previo
				Aadd(aExp3  ,Subs(SRX->RX_TXT,36,1))  // 06 Indemnizacao Morte Invalidez
				Aadd(aExp3  ,Subs(SRX->RX_TXT,37,1))  // 07 Liquidacion Anual
				Aadd(aExp3  ,"")  						  // 08 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 09 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 10 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 11 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 12 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 13 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,"")  						  // 14 Compatibilidade GPE BRASIL
				Aadd(aExp3  ,Subs(SRX->RX_TXT,38,1))     // 15 Saldo de Salario
				aAdd(aExp3  ,"")  						  // 16 eSocial
				aAdd(aExp3  ,"N")  						  // 17 Projeta Aviso
				aAdd(aExp3  ,"  ")  		                    	          // 18 Tipo Rescisão Diretor - NAO USADO
				aAdd(aExp3  ,"   ")  			                          // 19 Pagamento Multa Contrato Tempo Determinado
				nExp4  		:= 0
				cExp5  	:= ""
				cExp6  	:= ""
				cExp7  	:= ""
			ElseIf cPaisLoc == "BOL" //Compatibilizar
				aAdd(aExp3, fTabela(cTab, nPosTab, 7))			// 01 Aguinaldo
				aAdd(aExp3, fTabela(cTab, nPosTab, 8))			// 02 Vacaciones
				aAdd(aExp3, fTabela(cTab, nPosTab, 9))			// 03 Desahucio
				aAdd(aExp3, fTabela(cTab, nPosTab, 10))			// 04 Indenizacao
				aAdd(aExp3, fTabela(cTab, nPosTab, 11))			// 05 Prima Anual
				aAdd(aExp3, "")									// 06 Compatibilidade GPE BRASIL
				aAdd(aExp3, "")									// 07 Compatibilidade GPE BRASIL
				aAdd(aExp3, "")									// 08 Compatibilidade GPE BRASIL
				aAdd(aExp3, "")									// 09 Compatibilidade GPE BRASIL
				aAdd(aExp3, "")									// 10 Compatibilidade GPE BRASIL
				aAdd(aExp3, "")									// 11 Compatibilidade GPE BRASIL
				aAdd(aExp3, "")									// 12 Compatibilidade GPE BRASIL
				aAdd(aExp3, "")									// 13 Compatibilidade GPE BRASIL
				aAdd(aExp3, "")									// 14 Compatibilidade GPE BRASIL
				aAdd(aExp3, "")									// 15 Compatibilidade GPE BRASIL
				aAdd(aExp3, "")									// 16 Compatibilidade GPE BRASIL
				aAdd(aExp3, fTabela(cTab, nPosTab, 6))			// 17 Saldo de Salario
				aAdd(aExp3, "")									// 18 Compatibilidade GPE BRASIL
				aAdd(aExp3, "")									// 19 Compatibilidade GPE BRASIL
				nExp4 := ""
				cExp5 := ""
				cExp6 := ""
				cExp7 := ""
			EndIf

		Next nPosTab

	EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAtAvProj ºAutor  ³ Leandro Drumond    º Data ³  14/12/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza e projeta os dias de aviso previo.				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM040 / Valid RG_DTAVISO                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fAtAvProj(lDiasAvis)

	Local dDtAvi	:= &(ReadVar())
	Local dDataAv 	:= CtoD("")
	Local oModel
	Local cTpAviso	:= ""
	Local lRet		:= .T.
	Local lProjeta	:= .T.

	lMetFalV	:= If( Type("lMetFalV") == "U", .F., lMetFalV)

	DEFAULT nDferven  := 0
	DEFAULT nDferave  := 0
	DEFAULT nFaltasv  := 0
	DEFAULT nFaltasp  := 0
	DEFAULT lDiasAvis := .F.

	lTemRFY := If(Type("lTemRFY") == "U", .F., lTemRFY)

	If RCE->(ColumnPos( "RCE_PRJAVT")) > 0
		If (fDesc( "RCE", SRA->RA_SINDICA, "RCE_PRJAVT" )) == "2"
			lProj := .F.
		Endif
	Else
		lProj := .T.
	Endif

	If Type("P_CAVPPROJ") <> "U" .And. P_CAVPPROJ == "N"
		lProjeta := .F.
	Endif

	cTpRes := M->RG_TIPORES
	oModel := FWModelActive()

	If !lDiasAvis
		dDataAvis := dDtAvi
	Else
		dDtAvi := dDataAvis
	Endif

	If !lTemRFY .And. cPaisLoc == "BRA"
		nDiasCum := 0
		nDiaInde := 0
		nDiasAV  := 0
		dDtProje := CTOD("//")
		fIncRes(SRA->RA_FILIAL,cTpRes,@aIncRes,@nPercFgts,@cRescrais,@cAfasfgts,@Cod_Am)
		cTpAviso := aIncRes[2]  
		nAnosCasa := fAnosCasa( If(lProjeta, dDtAvi+30, dDtAvi)  , SRA->RA_ADMISSA )
		If lProjav .and. ( (lProj .And. cTpAviso == "T") .Or. cTpAviso <> "T" )  
			If cTpAviso $ 'T|I|D|N|A|'
				nDiasAv := fAvProj(dDtAvi,nAnosCasa,@dDatadem1,cTpAviso,,@nDiasCum,@nDiaInde)
			EndIf
		Else
			nDiasAv:= (fDesc( "RCE", SRA->RA_SINDICA, "RCE_DIASAV" ))
			If nDiasAv == 0
				nDiasAv:= 30
			Endif
			dDatadem1		:= DaySum( dDtAvi , nDiasAv )		
			If cTpAviso == "T"
				nDiasCum := nDiasAv 
				dDatadem1:= dDtAvi + nDiasCum
			Else
				dDatadem1:= dDtAvi
			EndIf
			If cTpAviso $ "N|D"
				dDtProje := CTOD("//")
				If cTpAviso == "N"
					nDiasAv := 0
				Endif
			Else
				dDtProje := dDtAvi + nDiasAv
			EndIf
		EndIf
		oModel:LoadValue("GPEM040_MSRG","RG_DAVISO",nDiasAV)
		If SRG->(ColumnPos( "RG_DAVCUM")) > 0
			oModel:LoadValue("GPEM040_MSRG","RG_DAVCUM",nDiasCum)
			oModel:LoadValue("GPEM040_MSRG","RG_DAVIND",nDiaInde)
			oModel:LoadValue("GPEM040_MSRG","RG_DTPROAV",dDtProje)
		EndIf
		oModel:LoadValue("GPEM040_MSRG","RG_DATADEM",dDataDem1)
		oModel:LoadValue("GPEM040_MSRG","RG_DTGERAR",dDataDem1)
	EndIf

	If lRet .And. cPaisLoc == "BRA"
		//Calcula dias de ferias
		aPerFerias := {}
		fdFerRes(.T.,dDataDem1)

		oModel:LoadValue("GPEM040_MSRG","RG_DFERVEN", If(!lMetFalv, If(!lTempoParc, nDferven - nFaltasv, 0), nDferven / 2))
		oModel:LoadValue("GPEM040_MSRG","RG_DFERPRO", If(!lMetFalp, If(!lTempoParc, nDferave - nFaltasp, 0), nDferave / 2))
		If SRA->RA_TPCONTR == "3"
			nDferInd := 2.5	// Intermitente sempre será 1 avo
		EndIf
		oModel:LoadValue("GPEM040_MSRG","RG_DFERAVI",nDferInd)
	Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAvProj 	ºAutor  ³ Gustavo M.         º Data ³  26/08/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para projetar os dias de aviso previo				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM040 			                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fAvProj(dDtAvi,nAnosCasa,dDatadem1,cTpAviso,nOri,nDiascum,nDiaInde,cTpAvRFY)
	//--Lei do Aviso Prévio Proporcional no. 12.506, de 11.10.2011 - DOU de 13.10.2011  
	//-- 30 dias de aviso para ate 1 ano de serviço na mesma empresa. Acrescido de 3 dias por ano de serviço prestado na mesma empresa
	//-- ate o maximo de 60 (sessenta) dias, perfazendo um total de até 90 (noventa) dias.

	Local lFirst 	:= .F.
	Local dProjAv	:= CtoD("")
	Local dAdmissa	:= CtoD("")
	Local lProj		:= .T.
	Local lProjeta	:= .F.
	Local nDiasAv2	:= 0
	Local nDAviso	:= 0
	Local nAnosAfas := 0
	Local nDiaCump2	:= 30
	Local oModel	

	Private cAvPrev := ""

	DEFAULT cTpAviso	:= ""
	DEFAULT cTpAvRFY	:= ""
	DEFAULT nDiasCum	:= 30
	DEFAULT nOri		:= 0

	cAvPrev := cTpAviso

	nDAviso:= (fDesc( "RCE", SRA->RA_SINDICA, "RCE_DIASAV" ))
	If nDAviso == 0
		nDAviso := 30
	Endif

	nDiasAv2 := nDAviso

	If nOri <> 1
		nDiaCump2	:= IIf(nDiaCump2 > 0, nDiaCump2, nDiasCum)
	Endif

	P_ANOAVPRO := Max(P_ANOAVPRO,1) 

	If Type("P_CAVPPROJ") <> "U" .And. P_CAVPPROJ == "S"
		lProjeta := .T.
	Endif

	If RCE->(ColumnPos( "RCE_PRJAVT")) > 0
		If (fDesc( "RCE", SRA->RA_SINDICA, "RCE_PRJAVT" )) == "2"
			lProj := .F.
		Endif
	Else
		lProj := .T.
	Endif

	If  cPaisLoc=="BRA" .and. ( dDtAvi >= CtoD('13/10/11')) .and. nAnosCasa >= P_ANOAVPRO
		fAnosAfas(@nAnosAfas, dDtAvi )
		If MesDia(SRA->RA_ADMISSA) <> MesDia(dDtAvi) .and. lProjeta
			dProjAv:= dDtAvi + Min( Int( ( ( nAnosCasa - nAnosAfas ) - ( P_ANOAVPRO - 1 ) ) ) * 3,60) + 30
		Else
			dProjAv:= dDtAvi
			If nAnosCasa > 1
				lFirst:= .T.
			EndIf
		EndIf
		dAdmissa := YearSum( SRA->RA_ADMISSA, ( nAnosCasa - nAnosAfas ) + 1 )
		If dProjAv >= dAdmissa .And. ( DateDiffDay ( dProjAv , dAdmissa ) <=  ( 30 + ( ( nAnosCasa - 1 ) * 3) + 2 ) ) .And. !lFirst
			nAnosCasa++
			nDiasAv2:= nDAviso +  Min(Int( ( ( nAnosCasa - nAnosAfas ) - ( P_ANOAVPRO - 1 ) ) ) * 3,60)
		Else
			If nAnosCasa <> 1 .Or. (DateDiffDay(dProjAv,dAdmissa) <> 0 )
				If !lFirst .And.(DateDiffDay(dProjAv,dAdmissa) <> 0 ) 
					nDiasAv2:= nDAviso +  Min(Int( ( ( nAnosCasa - nAnosAfas ) - ( P_ANOAVPRO - 1 ) ) ) * 3,60)
				ElseIf lFirst
					nDiasAv2:= nDAviso +  Min(Int( ( nAnosCasa - nAnosAfas ) ) * 3,60)  
				EndIf
			EndIf 
		EndIf
	EndIf        

	If cTpAviso == 'I' 
		nDiaInde := nDiasAv2
		nDiasCum := 0                       
	ElseIf cTpAviso == 'A' 
		nDiaInde := nDiasAv2 / 2
		nDiasCum := 0                       
	Elseif  cTpAviso == 'D'       
		nDiasAv :=  nDiasAv2  
		nDiasCum := 0
		nDiaInde := 0
	Elseif cTpAviso == 'T' 
		nDiaInde := nDiasAv2 - nDiaCump2
		nDiasCum := nDiaCump2
	Elseif cTPAviso == 'N'
		nDiascum:=0
		nDiaInde:=0 
		dDatadem1:= dDtAvi
	Elseif !Empty(cTpAviso)
		nDiaInde := nDiasAv2 - 30
		nDiasCum := 30
	Endif

	nDiasAv := iif(nDiasAv > 0, nDiasAv, nDiasAv2)

	If nOri == 1 .Or. ( ( (lProj .And. cTpAviso == "T") .Or. cTpAviso <> "T") .And. lProjav .And. FunName() $ "GPEM040" )
		nDiasAv :=  Max(nDiasAv2,nDiasAv)
	Endif

	If cTpAviso == 'A'
		nDiasAv  := nDiaInde
	EndIf

	If cTpAvRFY == "4" .And. FunName() $ "GPEA925"
		nDiasAv := nDAviso
		nDiasCum := nDiasAv
	Endif

	//--Chamada Execblock Dias de Aviso
	IF ExistBlock("GPDAV040")
		Execblock("GPDAV040",.F.,.F.)
	EndIF	

	If cTpAviso == "T"
		dDatadem1:= dDtAvi + nDiasCum
	Else
		dDatadem1:= dDtAvi
	EndIf	 


	If cTpAviso $ "N|D"
		dDtProje := CTOD("//")
		If cTpAviso == "N"
			nDiasAv := 0
		Endif
	Else
		dDtProje := dDtAvi + nDiasAv
	EndIf

Return nDiasAv

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³fInitMnenem	³ Autor ³ Mauricio T. Takakura³ Data ³14/03/2005³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Inicializador dos Mnemonicos               					³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fInitMnenem													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL 														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³Generico  												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fInitMnenem() 

	Local cFilRCA		:= xFilial( "RCA" )

	Begin Sequence

		cProcesso	:= SRA->RA_PROCES							// Codigo do periodo
		If cPaisLoc $ "BRA/COL"
			cRot	:= fGetCalcRot('4')
		Else
			cRot	:= GetMvRH("MV_ROTEIRO",, Space( GetSx3Cache("RY_CALCULO", "X3_TAMANHO") ))				// Roteiro de Calculo
		EndIf
		cDiasMes	:= GetMvRH("MV_DIASMES")						// Utilizar Dias do Mes para Calculo dos HO
		cMedDir		:= GetMvRH("MV_MEDDIRE")						// Indica se serao pagas medias de direito 
		cAboAnt		:= GetMvRH("MV_ABOPEC")						// Parametro para abono antes das ferias
		cAbatAfas   := GetMvRH("MV_ABATAFA") 						// Abater Afastamento no 13§
		cPgSalMat   := GetMvRH("MV_PGSALMA")						// Abater Afastamento Aux. Maternidade no 13§
		cRefFer		:= GetMvRH("MV_REFFER",,"A")					// Gravar Ref. Ferias/13 Avos ou dias
		cTafaFer    := GetMvRH("MV_TAFAFER" )      				// Trata Perda de Periodo Para Afastados

		GETSRR( @OSRR, "1 = 0" )								// Objeto do Arquivo de Rescisao - SRR

		aTarefas	:= GetContMnemon( cFilRCA, "aTarefas" )		// Utilizada em fFiltrApd
		aSalProf	:= GetContMnemon( cFilRCA, "aSalProf" )		// Utilizada em fFiltrApd
		aTabFer		:= GetContMnemon( cFilRCA, "aTabFer" )		// array com os peridos de ferias
		aIncRes		:= GetContMnemon( cFilRCA, "aIncRes" )		// Incidencia de Rescisao
		aCodFol		:= GetContMnemon( cFilRCA, "aCodFol" )		// Codigo de Identificadores de Calculo
		aPdProfRec	:= GetContMnemon( cFilRCA, "aPdProfRec" )	// Array com movimento professores para recalculo rescisao
		aPeriodo	:= GetContMnemon( cFilRCA, "aPeriodo" )		// Array com as semanas para calculo
		cPeriodo	:= GetContMnemon( cFilRCA, "cPeriodo" )		// Codigo do Periodo
		cNumPag		:= GetContMnemon( cFilRCA, "cNumPag" )		// Numero de Pagamento
		cCompl 		:= GetContMnemon( cFilRCA, "cCompl" )		// Se eh uma rescisao complementar ou nao
		cFolMes		:= GetContMnemon( cFilRCA, "cFolMes" )		// Ano e Mes de Calculo da Folha
		cTipRes		:= GetContMnemon( cFilRCA, "cTipRes" )		// Tipo de Rescisao
		cRescRais	:= GetContMnemon( cFilRCA, "cRescRais" )	// Codigo da Rescisao na Rais
		cAfasfgts	:= GetContMnemon( cFilRCA, "cAfasfgts" )	// Codigo de Afastamento FGTS
		cMedAtu		:= GetContMnemon( cFilRCA, "cMedAtu" )		// Media Atualizada
		Cod_Am		:= GetContMnemon( cFilRCA, "Cod_Am" )		// Codigo de Autorizacao do Movimento FGTS
		dDataDem	:= GetContMnemon( cFilRCA, "dDataDem" )		// Data da Demissao
		dDataAv		:= GetContMnemon( cFilRCA, "dDataAv" )		// Data do Aviso Previo
		dDtTarDe 	:= GetContMnemon( cFilRCA, "dDtTarDe" )		// Data para Tarefeiro De:
		dDtTarAte   := GetContMnemon( cFilRCA, "dDtTarAte" )	// Data para Tarefeiro Ate:
		dDtGerar 	:= GetContMnemon( cFilRCA, "dDtGerar" )		// Data da geracao da rescisao
		lMesAtu		:= GetContMnemon( cFilRCA, "lMesAtu" )		// Considera o Mes para Media por Sindicato 
		lProxMes	:= GetContMnemon( cFilRCA, "lProxMes" )		// Se a Rescisão sera para o proximo mes
		lUltSemana	:= GetContMnemon( cFilRCA, "lUltSemana" )	// Ultima Semana Mes, Variavel Logica  
		nPosSem		:= GetContMnemon( cFilRCA, "nPosSem" )		// Posicao da Semana
		nDiasAv		:= GetContMnemon( cFilRCA, "nDiasAv" )		// Numero de Dias do Aviso
		nDferave 	:= GetContMnemon( cFilRCA, "nDFerAve" )		// Nro. Dias Ferias a Vencer
		nDferV		:= GetContMnemon( cFilRCA, "nDFerV" )		// Nro. Dias Ferias Vencidas
		nDFerA		:= GetContMnemon( cFilRCA, "nDFerA" )		// Nro. Dias Ferias a Vencer
		nPercFgts	:= GetContMnemon( cFilRCA, "nPercFgts" )	// Percentagem da Multa FGTS
		nDFerInd	:= GetContMnemon( cFilRCA, "nDFerInd" )		// Dias de Ferias Indenizadas
		nDFerVen	:= GetContMnemon( cFilRCA, "nDFerVen" )		// Dias Ferias Vencidas
		nFaltasv	:= GetContMnemon( cFilRCA, "nFaltasv" )		// Dias Faltas Vencidas - Tab. Faltas
		nFaltasp	:= GetContMnemon( cFilRCA, "nFaltasp" )		// Dias de Faltas a Vencer - Tab. Faltas
		ndDobro		:= GetContMnemon( cFilRCA, "ndDobro" )		// Dias de Ferias em Dobro
		nDsr_hrex	:= GetContMnemon( cFilRCA, "nDsr_hrex" )	// DSR sobre Horas Extras-RES
		nFalAtuD	:= GetContMnemon( cFilRCA, "nFalAtuD" )		// Nro de Dias Faltas
		nSalPgto	:= GetContMnemon( cFilRCA, "nSalPgto" )		// Soma valores dos semanalistas
		nDiasSalAv	:= GetContMnemon( cFilRCA, "nDiasSalAv" )	// Nro de Dias Aviso Previo
		Dsr_hhex 	:= GetContMnemon( cFilRCA, "Dsr_hhex" )		// HRS Horas DSR s/ Horas Extras
		nMedFerv 	:= GetContMnemon( cFilRCA, "nMedFerv" )		// Media de Ferias Vencidas  
		nMedFerp 	:= GetContMnemon( cFilRCA, "nMedFerp" )		// Media de Ferias Proporcionais  
		nMed13o 	:= GetContMnemon( cFilRCA, "nMed13o" )		// Media de 13o
		nMed13oA 	:= GetContMnemon( cFilRCA, "nMed13oA" )		// Media de 13o. Salario
		nMedAviso 	:= GetContMnemon( cFilRCA, "nMedAviso" )	// Media de Aviso Previo
		nDesc13 	:= GetContMnemon( cFilRCA, "nDesc13" )		// Vlr Desc. 13o Pago Meses Anteriores.-RES 
		nMedDobra 	:= GetContMnemon( cFilRCA, "nMedDobra" )	// Valor da Media para a dobra de ferias
		nSal_fami 	:= GetContMnemon( cFilRCA, "nSal_fami" )	// Salario-Familia
		nContri 	:= GetContMnemon( cFilRCA, "nContri" )		// Contribuicao Sindical
		nSeguro	 	:= GetContMnemon( cFilRCA, "nSeguro" )		// Vlr Seguro
		nSegEmp  	:= GetContMnemon( cFilRCA, "nSegEmp" )		// Vlr Seguro Empresa
		Seguro_B 	:= GetContMnemon( cFilRCA, "Seguro_B" )		// Base Seguro Saude
		nValProv 	:= GetContMnemon( cFilRCA, "nValProv" ) 	// Vlr Total Verbas Proventos
		nValDesc 	:= GetContMnemon( cFilRCA, "nValDesc" )	 	// Vlr Total Verbas Descontos
		nAnosCasa	:= GetContMnemon( cFilRCA, "nAnosCasa" )	// Anos de Casa do Funcionario
		SalMes		:= GetContMnemon( cFilRCA, "SalMes" )		// Salario Composto pelas verbas Incorporadas
		SalDia		:= GetContMnemon( cFilRCA, "SalDia" )		// Salario Dia Composto
		SalHora		:= GetContMnemon( cFilRCA, "SalHora" )		// Salario Hora Composto
		Normal		:= GetContMnemon( cFilRCA, "Normal" )		// Horas Normais do Funcionario
		Descanso	:= GetContMnemon( cFilRCA, "Descanso" )		// Horas de Descanso do Funcionario

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Verbas que nao devem ser deletadas no recalculo.           ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		cVerbaNDel  	:= 	fGetCodFol( "0118", .F. ) + "_" +; // Saldo Fgts para calculop da Multa
		fGetCodFol( "0303", .F. )          // Liquido rescisao anterior

	End Sequence

Return( Nil )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³ fChamaRot ³ Autor ³ Microsiga            ³ Data ³06/17/03   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Funcao para tratamento de chamada de rotina com get dados	 ³
³          ³de outros programas.										 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³                              							     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL 														 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³             										         ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fChamaRot(cRotina, cAlias, cOpcao)

	Local aArea			:= GetArea()
	Local aRotSv		:= aClone(aRotina)
	Local aColsSv		:= aClone(oGet:aCols)
	Local aHeaderSv		:= aClone(aSrrHeader)

	Local cCadSv		:= cCadastro

	Local nSv			:= oGet:nAt
	Local nReg			:= (cAlias)->( Recno())

	Local oGetSv		:= oGet

	nOpcao 				:= If ( cOpcao = "I", 3, If (cOpcao = "A", 4, 2))

	aRotina := { {"Visualizar", cRotina , 0 , 1},; 	//"Pesquisa"
	{"Visualizar", cRotina , 0 , 2}} 	//"Visualizar"

	cRoda := cRotina + "(" +"'"+cAlias+"'"+","+AllTrim(Str((cAlias)->(Recno())))+","+Alltrim(Str(nOpcao))+")"
	xRet  := Eval( { || &( cRoda ) } ) 

	//--Restaura as configuracoes originais	
	RestArea(aArea)
	oGet:aCols		:= aColsSv
	oGet:aHeader 	:= aHeaderSv
	oGet:nAt		:= nSv
	oget			:= oGetSv
	cCadastro 		:= cCadSv
	aRotina 		:= aClone(aRotSv)

Return

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³fConvHoras  ³ Autor ³ Microsiga           ³ Data ³07/01/2002³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Funcao conversao de horas conforme parametro digitacao, em	³
³          ³minutos ou centesimal.                                    	³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ nHoras = Horas a serem convertidas							³
³          ³ cTipo  = "1" - Centesimal para Hexagesimal					³
³          ³          "2" - Hexagesimal para Centesimal					³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL 														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³GPEM040   												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fConvHoras( nHoras, cTipo )

	Local cDigHoras := Upper( AllTrim( GetMvRH( "MV_HORASDE" ) ) )

	Local nHor2 	 := nHoras

	If cDigHoras == "S" .And. cTipo == "1" 
		nHor2 := nHoras - Int(nHoras)
		nHor2 := ( nHor2 / 100 ) * 60
		nHor2 := Round( Int(nHoras) + nHor2 , 2 )
	ElseIf cDigHoras == "S" .And. cTipo == "2" 
		nHor2 := nHoras - Int(nHoras)
		nHor2 := ( nHor2 / 60 ) * 100
		nHor2 := Round( Int(nHoras) + nHor2 , 2 )
	EndIf

Return( nHor2 )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³fInsertCols ³ Autor ³ Mauricio T. Takakura³ Data ³15/02/2005³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Inserir linhas no aCols seguindo estrutura do aHeader     	³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ Vide Parametros                               				³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL 														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³GPEM040   												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fInsertCols(aCols,aHeader,cCod,nValor,nHoras,cSem,cCct,cTip1,cTip2,cMes,cPeriodo,cRoteiro,lDel,dData,nValInfo,nHorInfo,cSeq,cNumID,cCodFunc,cItem,cCLVL,cMesMed)

	Local aCols1

	Local nReg
	Local lItemClVl   := GetMvRH( "MV_ITMCLVL", .F., "2" ) $ "1*3" // Define se utiliza Item Contabil e Classe de Valor

	DEFAULT cSem	:= ""
	DEFAULT cCct	:= SRA->RA_CC
	DEFAULT cTip1	:= "V"
	DEFAULT cTip2 	:= "C"
	DEFAULT cMes	:= CtoD("//")
	DEFAULT cPeriodo:= ""
	DEFAULT cRoteiro:= ""
	DEFAULT nValor  := 0.00
	DEFAULT nHoras 	:= 0.00
	DEFAULT nValInfo:= 0.00
	DEFAULT nHorInfo:= 0.00
	DEFAULT lDel	:= .F.
	DEFAULT cSeq	:= ""
	DEFAULT cNumID	:= ""
	DEFAULT cItem	:= If(lItemClvl,SRA->RA_ITEM,Nil)
	DEFAULT cCLVL	:= If(lItemClvl,SRA->RA_CLVL,Nil)

	aCols1 := GdRmkaCols( aHeader, .F., .T., .F.)	// Gerar uma linha do aCols

	aAdd( aCols, aClone( aCols1[1] ) )

	nReg := Len( aCols )
	If nReg>0 
		If ValType(aCols[1][1])<>"L"
			If dData==Nil
				dData:=Ctod("  /  /  ")	
			EndIf
			aCols[ nReg, GdFieldPos( "RR_PD"		, aHeader ) ] 	:= cCod
			aCols[ nReg, GdFieldPos( "RR_DESCPD"	, aHeader ) ] 	:= DescPd( cCod )
			aCols[ nReg, GdFieldPos( "RR_VALOR"		, aHeader ) ] 	:= nValor
			aCols[ nReg, GdFieldPos( "RR_HORAS"		, aHeader ) ] 	:= nHoras
			aCols[ nReg, GdFieldPos( "RR_SEMANA"	, aHeader ) ] 	:= cSem
			aCols[ nReg, GdFieldPos( "RR_CC"		, aHeader ) ] 	:= cCct
			aCols[ nReg, GdFieldPos( "RR_TIPO1"		, aHeader ) ] 	:= cTip1
			aCols[ nReg, GdFieldPos( "RR_TIPO2"		, aHeader ) ] 	:= cTip2
			aCols[ nReg, GdFieldPos( "RR_DATAPAG"	, aHeader ) ] 	:= cMes
			aCols[ nReg, GdFieldPos( "RR_PERIODO"	, aHeader ) ] 	:= cPeriodo
			aCols[ nReg, GdFieldPos( "RR_ROTEIR"	, aHeader ) ] 	:= cRoteiro
			aCols[ nReg, GdFieldPos( "RR_DATA"		, aHeader ) ] 	:= dData
			aCols[ nReg, GdFieldPos( "RR_HORINFO"	, aHeader ) ] 	:= nHorInfo
			aCols[ nReg, GdFieldPos( "RR_VALINFO"	, aHeader ) ] 	:= nValInfo
			aCols[ nReg, GdFieldPos( "RR_SEQ"		, aHeader ) ] 	:= cSeq
			aCols[ nReg, GdFieldPos( "RR_NUMID"		, aHeader ) ] 	:= cNumID
			If GdFieldPos( "RR_CODFUNC", aHeader ) > 0 .And. cCodFunc <> Nil
				aCols[ nReg, GdFieldPos( "RR_CODFUNC"	, aHeader ) ] 	:= cCodFunc
			EndIf
			aCols[ nReg, Len(aHeader)+1 ] 							:= lDel
			If Empty( aCols[ nReg, GdFieldPos( "RR_PROCES" , aHeader ) ] )
				If ValType(cProcesso) != "U"
					aCols[ nReg, GdFieldPos( "RR_PROCES" , aHeader ) ] := cProcesso
				EndIf
			EndIf
			If lItemClvl
				aCols[ nReg, GdFieldPos( "RR_ITEM"		, aHeader ) ] 	:= cItem
				aCols[ nReg, GdFieldPos( "RR_CLVL"		, aHeader ) ] 	:= cCLVL
			EndIf
			If GdFieldPos( "RR_MESMED", aHeader ) > 0 .And. cMesMed <> Nil
				aCols[ nReg, GdFieldPos( "RR_MESMED"	, aHeader ) ] 	:= cMesMed
			EndIf
		EndIf
	EndIf
Return( Nil )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fAnosCasa ³ Autor ³ Marinaldo             ³ Data ³25/07/2000³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Verifica o Tempo de Casa do Funcionario                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fAnosCasa( dDataFim , dDataIni )                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³No. Anos                                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ Generico                                                   ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fAnosCasa( dDataFim , dDataIni )

Return( Int( NoRound( ( Val( Dtos( dDataFim ) ) - Val( Dtos( dDataIni ) ) ) / 10000 ) ) )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³SRGDESCTP  ³ Autor ³ Mauricio T. Takakura ³ Data ³15/09/2005³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Retornar a Descricao do Tipo de Rescisao         			³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL 														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³Relacao do SRG									    		³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function SRGDESCTP( cTipRes, cChave )

	Local cDescRes	:= ""
	Local nSpace	:= 30

	DEFAULT cTipRes		:= ""
	DEFAULT cChave		:= If( cPaisLoc $ "BRA","32",If(cPaisLoc=="ARG","68","61" ))

	cDescRes := Substr( fDesc("SRX",cChave+cTipRes,"RX_TXT",,SRA->RA_FILIAL) , 1 , nSpace )

Return( cDescRes )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GpTipoRes  |Autor  ³ Leandro Drumond	    ³ Data ³ 05/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria consulta padrão da tabela S043 - Tipo de Rescisao.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                           								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Conversao                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GpTipoRes(cCons)
	Local cRet		:= .F.
	Local cCpoRet	:=  "TIPORESC"
	Local nCpn		:= 0

	DEFAULT cCons := "S043"

	If Type('n') =="N"
		nCpn := n
	EndIf

	xRet := Gp310SXB(cCons, cCpoRet, {|| .T. } )

	If ValType(xRet)<> "L" .or. (ValType(xRet)== "L"  .and. !xRet)
		VAR_IXB := &__READVAR
	EndIf

	If nCpn > 0
		n := nCpn
	EndIf

	If ValType(xRet) <> "L"
		xRet := .F.
	EndIf

Return( xRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAtuRGB    ºAutor  ³Leandro Drumond    º Data ³  12/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza incidencias para roteiro rescisao      			  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fAtuRGB(cFil,cMat,cProcesso,cPeriodo,cNumPag)
	Local aArea		:= GetArea()
	Local cKeyRGB	:= cFil + cProcesso + cMat + cPeriodo + cNumPag
	Local cKeyAtu	:= ""
	Local cDataAux	:= ""
	Local cRotRES	:= fGetCalcRot("4")
	Local cSeqAux	:= "1"
	Local nRecRGB	:= 0
	Local lAtuRGB	:= .T.

	DbSelectArea("RGB")
	DbSetOrder(RetOrder("RGB","RGB_FILIAL+RGB_PROCES+RGB_MAT+RGB_PERIOD+RGB_SEMANA+RGB_ROTEIR+RGB_PD+RGB_CC+RGB_ITEM+RGB_CLVL+RGB_SEQ+DTOS(RGB_DTREF)"))

	If DbSeek(cKeyRGB)
		While RGB->( !Eof() .and. RGB_FILIAL + RGB_PROCES + RGB_MAT + RGB_PERIOD + RGB_SEMANA == cKeyRGB )
			If RGB->RGB_ROTEIR == cRotRES
				RGB->(DbSkip())
				Loop
			EndIf

			lAtuRGB := .T.
			nRecRGB := Recno()
			cKeyAtu := cKeyRGB + cRotRES + RGB_PD + RGB_CC + RGB_ITEM + RGB_CLVL
			cDataAux:= DtoS(RGB_DTREF)
			cSeqAux	:= "1"

			While lAtuRGB
				If DbSeek(cKeyAtu + cSeqAux	+ cDataAux)
					cSeqAux := Soma1(cSeqAux)
				Else
					lAtuRGB := .F.
				EndIf			
			EndDo

			DbGoTo(nRecRGB)

			RecLock("RGB",.F.)
			RGB_ROTORI := RGB_ROTEIR
			RGB_ROTEIR := cRotRes
			RGB_SEQ	   := cSeqAux
			MsUnLock()

			DbSeek(cKeyRGB)
		EndDo
	EndIf

	RestArea(aArea)

Return Nil

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³fGLiqRescA 	³ Autor ³ Equipe Advanced RH  ³ Data ³04/03/2002³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Gera liquido pago na rescisao anterior.                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fGLiqRescA()												³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL 														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³GPEM040   												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fGLiqRescA()
	Local aArea			:= GetArea()
	Local nValor		:= 0
	Local cMesAnoGer	:= ""	
	Local cVerba		:= aCodFol[126,1] 

	If lProxMes
		cMesAnoGer := cPeriodo
	Else
		DbSelectArea("SRG")
		DbGoTo(nRegSRG)
		cMesAnoGer :=  MesAno( SRG->RG_DTGERAR )
	EndIf
	SRR->(DbSetOrder(3))

	If SRG->(dbSeek(xFilial("SRG",SRA->RA_FILIAL)+SRA->RA_MAT))
		While SRG->(!Eof() .and. RG_FILIAL + RG_MAT == xFilial("SRG",SRA->RA_FILIAL) + SRA->RA_MAT )
			If MesAno( SRG->RG_DTGERAR ) == cMesAnoGer .And.  SRG->RG_EFETIVA == "S"
				If SRR->( dbSeek( SRG->RG_FILIAL + SRG->RG_MAT + "R" + DtoS( SRG->RG_DTGERAR ) + cVerba) )
					nValor +=SRR->RR_VALOR
				EndIf
			EndIf
			SRG->(dbSkip())
		EndDo
	EndIf

	If nValor > 0
		fGeraVerba(aCodfol[303,1],nValor)
	EndIf

	RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAtDCump  ºAutor  ³ Gustavo M.   - P11 º Data ³  26/08/2013 º±±
±±º          ³          º       ³ Claudinei S. - P12 º Data ³  24/11/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza e projeta os dias de aviso Cumprido				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM040 / 		                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fAtDCump(lIndeniz,lModel,dDtAvAux)

	Local lRet			:= .T.
	Local nBkpAvi		:= nDiaInde
	Local nBkpCum		:= nDiascum
	
	DEFAULT lIndeniz 	:= .F.
	DEFAULT lModel 		:= .T. //Define se deve carregar as informações no model

	If lModel
		dDataAvi := M->RG_DTAVISO
		If !lIndeniz
			nDiascum := &(ReadVar())
		Else
			nDiaInde := &(ReadVar())
		EndIf
	Else
		dDataAvi := dDtAvAux
	EndIf

	lTemRFY := If(Type("lTemRFY") == "U", .F., lTemRFY)

	If !lTemRFY
		cAvPrev := aIncRes[2]
		If cAvPrev == 'T'
			If nDiascum == 0
				nDiascum := 30
			EndIf
		Endif   
		If  nDiascum > nDiasAv
			Return .F.
		Endif

		If !lIndeniz
			nDiaInde := 0 
			If cAvPrev == 'T' .OR. cAvPrev == 'I'  
				nDiaInde := nDiasAv - nDiascum
			ElseIf cAvPrev == 'A'       
				nDiaInde := (nBkpCum+nBkpAvi) - nDiascum
			Endif
		Else
			If cAvPrev == 'T' .OR. cAvPrev == 'I'      
				nDiasCum := nDiasAv - nDiaInde
			ElseIf cAvPrev == 'A'      
				nDiasCum := nBkpAvi - nDiaInde
			Endif
		Endif	

		If cAvPrev <> 'D'
			If nDiaInde > 0
				dDatadem1:= dDataAvi + (nDiasAv - nDiaInde)
			Else
				dDatadem1:= dDataAvi + nDiasAv 
			Endif	
		Endif

		If lModel
			oModel := FWModelActive()
			oModel:LoadValue("GPEM040_MSRG","RG_DAVISO",nDiasAV)
			If SRG->(ColumnPos( "RG_DAVCUM")) > 0
				oModel:LoadValue("GPEM040_MSRG","RG_DAVCUM",nDiasCum)
				oModel:LoadValue("GPEM040_MSRG","RG_DAVIND",nDiaInde)
			EndIf	
			oModel:LoadValue("GPEM040_MSRG","RG_DATADEM",dDataDem1)
			oModel:LoadValue("GPEM040_MSRG","RG_DTGERAR",dDataDem1)
		EndIf
		
		If lModel 
			//Calcula dias de ferias
			aPerFerias := {}
			dDataDem   := dDataDem1
			fdFerRes(.T.,dDataDem1)
	
			If !SRA->RA_CATFUNC $ "E*G" //Se for estagiario não calcula férias
				oModel:LoadValue("GPEM040_MSRG","RG_DFERVEN", nDferven - nFaltasv)
				oModel:LoadValue("GPEM040_MSRG","RG_DFERPRO", nDferave - nFaltasp)
				oModel:LoadValue("GPEM040_MSRG","RG_DFERAVI", nDferInd)
			EndIf
		EndIf
	EndIf	

Return lRet

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³fCalAPTrab 	³ Autor ³ Marcia Moura    ³ Data ³29/07/2015³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Calcular aviso trabalhado                   				³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fCalAvi( aPd , aCodfol , nMedAviso )						³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL 														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³GPEM040   												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fCalAPTrab( aPd , aCodfol , nMedAviso )

	Local nBkpAv	:= 0
	Local nValAv	:= nValAvd :=  0.00

	If aIncRes[15]$ "N" 
		nBkpAv  := nDiasAv
		nDiasAv := DiasTrab

		If PosSrv(aCodfol[112,1],SRA->RA_FILIAL,"RV_BASCAL") <> "2"
			nSalAux := Salario
		Else
			nSalAux := SalMes
		EndIf

		IF nDiasAv > 0
			nValAv  := ( nSalAux / 30 ) * nDiasAv
		Else
			nValAv  := ((dDatadem - M->RG_DTAVISO)+1) * ( nSalAux / 30 )
			nDiasAv := ((dDatadem - M->RG_DTAVISO)+1)
		EndIF

		IF aScan(aPd,{ |X| X[1] = aCodfol[112,1] .and. X[9] # "D" } ) = 0
			fMatriz(aCodfol[112,1],Round(nValav,2),nDiasAv, , ,'V',"R")
		EndIF
		nDiasAv := nBkpAv
	EndIf

Return( NIL )

/*/{Protheus.doc} fSdSalHoVa
Verifica se no APD existem verbas lançadas que devem compor o saldo de salário (Horista com Jornada Variável)
1. Identifica quais são as verbas que estão no grupo 0 e portanto farão média salarial.
2. Verifica se alguma verba do grupo 0 esta no APD, se sim soma ou subtrai as suas horas.
3. Atribui o total de horas para a verba de saldo de salário e exclui as verbas do grupo 0 do APD para evitar duplicidade

@type function

@author Claudinei Soares
@since 05/08/2015
@version P12.1.7

@param APD, array, verbas lançadas
@param APDV, array, incidencias das verbas lançadas

@return Nil
/*/
Function fSdSalHoVa(aPd, aPdv)

	Local cFil			:= xFilial ("SRV")
	Local cVerbas_Aux	:= ""
	Local cTipoPd		:= ""
	Local nPd			:= 0
	Local nPosPd		:= 0
	Local nValPd		:= 0
	Local nPosAPD		:= 0
	Local nPosAPDV	:= 0
	Local aPdRat		:= {}
	Local nPdCc 		:= 0
	Local nPdSeq		:= 0
	Local cPdCC 		:= ""
	Local nY			:= 0
	Local lSeq			:= .F.
	LOCAL lSDHOVGR	:= .T.
	LOCAL lMdMesRes := If( Type("P_SDHOVGR") # "U", P_SDHOVGR, .T. ) 

	IF lMdMesRes
		gp140GrpVerb(cFil,@cVerbas_Aux,"0")
	else
		cVerbas_Aux := aCodFol[32,1]
	Endif

	If Len(cVerbas_Aux) > 0 .And. ASCAN(APD,{ |X| X[1] $ cVerbas_Aux .And. x[1] <> aCodFol[33,1] .And. X[9] # "D"}) > 0 
		For nPd := 1 To Len(APD)
			nValPd := 0
			If APD[nPd,1] $ cVerbas_Aux .And. APD[nPd,1] <> aCodFol[33,1]
				nPosPd := ASCAN(APDV,{ |X| X[1] = APD[nPd,1]  .AND. X[9] # "D" })
				cTipVerba := APDV[nPosPd,27]
				If cTipVerba == "1"
					nValPd += APD[nPd,4]	
				Else
					nValPd -= APD[nPd,4]	
				EndIf
				cPdCC := APD[nPd,2]	
				If (nPdCc := ASCAN(aPdRat,{ |X| X[1] == cPdCC })) == 0
					aAdd(aPdRat,{cPdCC,{{nValPd,nPd,nPosPd,APD[nPd,1],APD[nPd,11]}}}) // Verba que irei modificar
				Else
					lSeq := Empty(APD[nPd,11])
					If (nPdSeq := ASCAN(aPdRat[nPdCc,2],{ |X| If(lSeq,X[5] == "1",X[5] == APD[nPd,11] )})) == 0
						aAdd(aPdRat[nPdCc,2],{nValPd,nPd,nPosPd,APD[nPd,1],APD[nPd,11]}) //Verba de sequencia que modificarei
					Else
						aPdRat[nPdCc,2,nPdSeq,1] += nValPd
						If aPdRat[nPdCc,2,nPdSeq,4] <> APD[nPd,1] //Não é a verba que irei modificar
							Apd[nPd,9] := "D"
							Apdv[nPosPd,9] := "D"
						EndIf
					EndIf
				Endif
			EndIf
		Next nPD

		For nPd := 1 To Len(aPdRat)
			For nY := 1 to Len(aPdRat[nPd,2])
				If APD[aPdRat[nPd,2,ny,2],9] # "D" .And. aPdRat[nPd,2,ny,1] > 0
					APD[aPdRat[nPd,2,ny,2],4] := aPdRat[nPd,2,ny,1]
					APD[aPdRat[nPd,2,ny,2],1] := aCodfol[048,1]
					APDV[aPdRat[nPd,2,ny,3],1] := aCodfol[048,1]
				EndIF
			Next nY
		Next nPd
	EndIf

Return
/*/{Protheus.doc} fAumentSal
Busca os reajustes salariais por dissídio do funcionário.
@type function

@author Claudinei Soares
@since 08/08/2016
@version P11

@param cFil, caracter, filial do funcionario
@param cMatr, caracter, matricula do funcionario
@param cDataIni, caracter, data do Inicio do intervalo a ser pesquisado
@param cDataFim, caracter, data do Fim do intervalo a ser pesquisado
@param dDataDiss, data, data do reajuste por dissídio

@return lógico, Se encontrou algum reajuste por dissídio
/*/
Function fAumentSal(cFil, cMatr, cDataIni, cDataFim, dDataDiss)

	Local aArea			:= GetArea()
	Local cAliasQry 	:=	GetNextAlias()   
	Local cChavePesq	:=	""  
	Local lRet			:= .F. 

	DEFAULT dDataDiss	:= CtoD("//")

	//-- Query que apura as alteracoes salariais ocorridas no mes.
	BeginSql alias cAliasQry
		SELECT SR3.R3_FILIAL, SR3.R3_MAT, SR3.R3_DATA, SR3.R3_TIPO, SR3.R3_VALOR, SR3.R3_SEQ
		FROM %table:SR3% SR3
		WHERE SR3.%notDel% AND SR3.R3_PD = '000' 
		AND SR3.R3_DATA BETWEEN %exp:cDataIni% AND %exp:cDataFim%
		AND SR3.R3_TIPO = '003'
		AND SR3.R3_MAT = %exp:cMatr%
		ORDER BY SR3.R3_FILIAL, SR3.R3_MAT, SR3.R3_DATA DESC, SR3.R3_SEQ DESC, SR3.R3_TIPO
	EndSql

	//-- Ajusta o campo de data da alteracao salarial
	TCSetField(cAliasQry, "R3_DATA", "D", 8, 0)

	//-- Abre a area dos historicos salariais para pesquisar o penultimo valor antes do aumento
	Dbselectarea("SR3")
	//-- Apura os valores e percentuais das diferencas salarias
	Dbselectarea(cAliasQry)
	While !(cAliasQry)->(eof())
		cChavePesq	:= (cAliasQry)->(cFil+cMatr)
		SR3->(DbSetOrder(2))
		If SR3->( Dbseek(cChavePesq+DTOS((cAliasQry)->(R3_DATA))+(cAliasQry)->(R3_SEQ)+(cAliasQry)->(R3_TIPO))) .And. !lRet
			lRet := .T.
			dDataDiss := (cAliasQry)->(R3_DATA)
		Endif          
		(cAliasQry)->(dbskip())
	Enddo    

	(cAliasQry)->(DbCloseArea())
	RestArea(aArea)
Return lRet

/*/{Protheus.doc} MedSalInte
Realiza o cálculo da média dos últimos 12 meses das convocações de um funcionário com contrato intermitente para o cálculo do aviso prévio
@author cicero.pereira
@since 27/12/2017
@version 12.1.17
/*/
Function MedSalInte()

	Local cAliasSRD	:= GetNextAlias()
	Local CodPd		:= fGetCodFol( "0318", .F. )
	Local nMeses	:= 0
	Local nValPago	:= 0
	Local nSaldo	:= 0
	Local DatarqAux	:= ""

	BeginSql Alias cAliasSRD

		SELECT RD_VALOR, RD_DATARQ

		FROM %Table:SRD% SRD

		WHERE SRD.RD_FILIAL = %Exp:SRA->RA_FILIAL%
		AND SRD.RD_MAT = %Exp:SRA->RA_MAT%
		AND SRD.RD_DATARQ BETWEEN %Exp:MesAno(YearSub(dDataDem, 1))% AND %Exp:MesAno(dDataDem, 1)%
		AND RD_PD = %Exp:CodPd%
		AND SRD.%NotDel%

		ORDER BY RD_DATARQ

	EndSql

	While ! (cAliasSRD)->(Eof())

		nValPago += (cAliasSRD)->RD_VALOR

		If ! (cAliasSRD)->RD_DATARQ == DatarqAux
			DatarqAux := (cAliasSRD)->RD_DATARQ
			nMeses ++
		EndIf

		(cAliasSRD)->(dbSkip())
	EndDo

	(cAliasSRD)->(dbCloseArea())

	// Busca Convocações no mês da rescisão
	calcConvoc(@nSaldo)

	If nSaldo > 0
		nValPago += nSaldo
		nMeses ++
	EndIf

	If nMeses > 0 
		ACONVOCACAO[4] := nValPago / nMeses
	EndIf

Return

/*/{Protheus.doc} calcConvoc
Realiza o cálculo das convocações no mês da rescisão (Saldo de salário)
@author cicero.pereira
@since 27/12/2017
@version 12.1.17
/*/
Function calcConvoc(NSALDOSAL, DIASTRAB)
	
	Local aConvoc	:= BuscaConv( , GetMemVar("RG_DATADEM"))
	Local nI
	
	NSALDOSAL := 0
	DIASTRAB := 0
	
	For nI := 1 To Len(aConvoc)
		NSALDOSAL += aConvoc[nI][5] * aConvoc[nI][7] * aConvoc[nI][4]
		DIASTRAB += aConvoc[nI][5] * aConvoc[nI][7]
	Next
	
	NSALDOSAL := Round(NSALDOSAL, MSDECIMAIS(1))
	
Return

/*/{Protheus.doc} fAnosAfas
Retorna os anos de afastamento do funcionário, para a contagem e abatimento da indenização do aviso prévio.
@author henrique.ferreira
@since 07/05/2018
@version 12.1.17
/*/
Function fAnosAfas( nAnos, dDataAv )

Local DtAdm 		:= SRA->RA_ADMISSA
Local aAfastam  	:= {}
Local nCntAfast 	:= 0
DEFAULT nAnos 	    := 0
DEFAULT dDataAv     := dDataBase

 //Busco os afastamentos do funcionário, somente de acordo com os tipos contidos no mnemonico.
 fBuscaAfast(SRA->RA_ADMISSA,dDataAv,@aAfastam)
 If Len(aAfastam) > 0
 	For nCntAfast := 1 to Len(aAfastam)
	// Verifca se existe data de término do afastamento preenchida. Caso não esteja preenchida, não será possível fazer a demissão.
		If	!Empty(aAfastam[nCntAfast,2])
			nAnos += DateDiffYear(aAfastam[nCntAfast,2], aAfastam[nCntAfast,1])
		EndIf
 	Next nCntAfast
 EndIf
	
Return
