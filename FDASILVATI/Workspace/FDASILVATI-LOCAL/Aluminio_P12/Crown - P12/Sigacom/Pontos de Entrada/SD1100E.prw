#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ SD1100E  ³ Autor ³ Ricardo Serafini      ³ Data ³ 26.08.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada que cancela transferencia de almoxarifado,³±±
±±³          ³ Especifo Crown Cork Cabreuva                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCOM                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³A. Marion   ³23/05/00³- Tratamento de controle de frete saidas         ³±±
±±³A. Marion   ³22/01/03³- Tratamento de Qtd.entregue                     ³±±
±±³A. Marion   ³16/11/05³- Tratamento de filiais CBV/ARJ                  ³±±
±±³Felipe      ³21/11/05³- Exc. NF dep. fechado nao estorna mov. SDB      ³±±
±±³Felipe      ³14/03/06³- Atualiza SB2 caso encontre registro no SD3     ³±±
±±³Felipe	   ³13/04/06³- Nao executa qdo F4_NFRET estiver em branco     ³±±
±±³Felipe	   ³17/07/06³- Pesquisa SDB utilizando NICKNAME no indice, e  ³±±
±±³      	   ³        ³trata a qtde de caracteres do campo ORIGEM       ³±±
±±³Felipe	   ³19/08/06³- Cria registro SBF caso nao encontre no Dbseek  ³±±
±±³Marion	   ³27/06/07³- Projeto CEMA - Alteracao do codigo do cliente  ³±±
±±³     	   ³        ³Crown (Dep.fechado) de 000015 para 000447.       ³±±
±±³Alberto     ³04/07/07³- Correcao de erro na pesquisa do movimento no   ³±±
±±³     	   ³        ³SD3 para exclusao.                               ³±±
±±³Marion      ³17/07/07³- Projeto CEMA                                   ³±±
±±³Cristiane   ³18/01/08³- No estorno da classificacao limpar a divergencia±±
±±³Valdir      ³30/01/08³- Projeto deposito fechado                        ±±
±±³Katia Bugov ³10/06/08³ Padronizacao da variavel cusuario.               ±±
±±³Luiz Cesar  ³10/06/08³Correcao de saida do ponto de entrada             ±±
±±³Marion      ³27/07/08³- Projeto Aruma                                  ³±±
±±³Alberto     ³22/07/09³ Projeto req.mat.auxiliar via ACD                ³±±
±±³            ³        ³ Incluido tratamento para efetuar transf.        ³±±
±±³        	   ³        ³ automatica das folhas de aluminio para os       ³±±
±±³        	   ³        ³ codigos origem no parametro CE_CODORIG          ³±±
±±³        	   ³        ³ codigo destino no parametro CE_CODDEST          ³±±
±±³Alberto     ³20/10/09³ Projeto on site Jaguariuna. Correcao no estorno ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³22/12/09³ Ponto de entrada criado para o projeto de       ³±±
±±³            ³        ³ integracao EIC X FIN X CONT.                    ³±±
±±³            ³        ³ A primeira nota de importacao gerada            ³±±
±±³            ³        ³ automatimente pelo EIC eh gravada no almox.     ³±±
±±³            ³        ³ de estoque em transito. A segunda nota          ³±±
±±³            ³        ³ incluida manualmente qdo o produto chega ao     ³±±
±±³            ³        ³ estabelecimento,deve requisitar atraves de      ³±±
±±³            ³        ³ mov.interna automatica no SD3 a qtde de         ³±±
±±³            ³        ³ entrada da nota no almox.em transito.           ³±±
±±³            ³        ³ Esse ponto de entrada devera alterar tambem     ³±±
±±³            ³        ³ o tipo do titulos (E2_TIPO) de PR(provisorio)   ³±±
±±³            ³        ³ para IN2(Invoice) dos titulos de INVOICE,       ³±±
±±³            ³        ³ FRETE e SEGURO gerados pelo EIC.                ³±±
±±³            ³        ³ da mov.interna.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	Luiz Cesar ³23/02/10³ Projeto CEMA SUL                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³07/04/11³ Correcao no estorno da mov. do alxox.(Revisao   ³±±
±±³            ³        ³ projeto PIA)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³31/05/11³ Chamada da funcao EST18I() para geracao de mov. ³±±
±±³			   ³	    ³ na tabela PBW-Movimento material embalagem.     ³±±
±±³			   ³	    ³ Chamado 213421 Projeto Controle Mat.de Embalagem³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto³13/06/11³Projeto Controle Material Embalagem.             ³±±
±±³            ³        ³Chamado 213.421. Inclusao do parameto            ³±±
±±³            ³        ³CE_FLAGME para controlar se a filial vai         ³±±
±±³            ³        ³utilizar o novo procedimento de controle de      ³±±
±±³            ³        ³material de embalagem. Essa solicitacao foi      ³±±
±±³            ³        ³feita para que o projeto seja implantado         ³±±
±±³            ³        ³primeiro em Cabreuva e depois em Ponta Grossa    ³±±
±±³            ³        ³e Aruma.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe      ³31/05/12³Projeto Protheus 11 - Substituicao do SetOrder   ³±±
±±³            ³        ³por Nickname                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³02/10/13³280605 ³Utilizar indice 8(D3_DOC+D3_NUMSEQ) da   ³±±
±±³			   ³        ³       ³tabela SD3 no estorno das mov.internas   ³±±
±±³			   ³        ³       ³do armazem, pois com o indice 2(D3_DOC+  ³±±
±±³			   ³        ³       ³D3_COD) utilizado anteriormente o sistema³±±
±±³			   ³        ³       ³entrava em loop quando a nota de entrada ³±±
±±³			   ³        ³       ³havia sido excluida mais de uma vez e o  ³±±
±±³			   ³        ³       ³documento da mov.interna ficava com o    ³±±
±±³			   ³        ³       ³mesmo numero.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano     ³20/01/14³288518 ³A variavel aVetor nao estava correto no  ³±±
±±³Guedes	   ³        ³       ³no Fonte (_aVetor) alterado aVetor       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³11/04/14³294626 ³Desconsiderar a Quantidade               ³±±
±±³            ³		³       ³Entregue do campo Customizado C7_QENTREG. ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³14/09/15³330430 ³Trecho alterado para o P.E. MT116AGR     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre (MRC) ³09/02/17³358797 ³Tratamento para voltar Processo de Dev.  ³±±
±±³            ³        ³       ³ao status pendente de amarração NFe   .  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Andre (MRC) ³10/05/17³364041 ³Corrigido nomenclatura de campo ZA4_CODFOR±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC) ³31/05/17³364345 ³Ajustado codigo para atualizar tabela    ³±±
±±³            ³        ³       ³contendo a nt fiscal de cliente          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³20/02/18³ 362811³ Protheus 12. Mudança Indice tabela SDA  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function SD1100E()

	//Andre (MRC) 06/02/17 - Chamado..: 358797
	//	Descric..: definindo variaveis
	LOCAL nCont			:= 0
	LOCAL cGrupo		:= ""
	LOCAL colD1ARMC		:= Ascan( aHeader, { |x| AllTrim( x[2] ) == "D1_XARMC" } )
	LOCAL colD1PROD		:= AScan( aHeader, { |x| AllTrim( x[2] ) == "D1_COD"} )
	LOCAL colD1TOTAL	:= AScan( aHeader, { |x| AllTrim( x[2] ) == "D1_TOTAL"} )
	LOCAL aMatSE2 		:= {}

	PRIVATE lMsErroAuto := .F.

	//Valdir - 30/01/08
	// Luiz Cesar - 10/06/08

	IF alltrim(Funname())="ALUFAT24" .OR. alltrim(Funname())="ALUFAT25" .OR. alltrim(Funname())="ALUFAT26" .OR. alltrim(Funname())="ALUFAT27" .OR. alltrim(Funname())="ALUFAT28"  .OR. alltrim(Funname())="ALUFAT29"
		Return
	Endif

	AreaAnte := GetArea()
	_xAreaD1 := SD1->(GetArea())
	_xAreaF1 := SF1->(GetArea())
	_D3AREA  := SD3->(GETAREA())
	_cFlagME  := GetMv("CE_FLAGME") //Alberto 14/06/11 - Projeto controle mat.embalagem(parametro que identifica se a rotina sera utilizada na filial)

	//Incluido por Marion em 27/06/07 - Projeto CEMA
	Private _cCliDep := GetMV("CE_CLIDEP")

	// Programa nao utiliza lotes
	IF SB1->B1_RASTRO $ "L/S"
		ALERT("Produto com rastro, não sera feita rotina de transferencia para armazem de terceiros")
		return
	Endif

	//Utilização de Parametros
	//Utilização de Parametros
	_xAlmor := GETMV("MV_X_ALPRO") //(Armazém Padrão)
	_xAlmfo := GETMV("MV_X_AL3FO") // (Armazém Terceiro Fornecedor)-51
	_xAlmcl := GETMV("MV_X_AL3CL") // (Armazém Terceiro Cliente) -52
	_xTmdev := GETMV("MV_X_TMDE") //(Tipo de Movimentação Devolução 3)
	_xTmrev := GETMV("MV_X_TMRE") //(Tipo de Movimentação Remessa 3)
	_xTmren := GETMV("MV_X_TMRV") //(Tipo de Movimentação Remessa Valorizada)
	_xEndter:= GETMV("MV_X_END3") //(Endereço de terceiros -0052)
	_xTmden := GETMV("MV_X_TMNV")  //(Tipo de Movimentação de Sucata - Nao valorizado) -009.

	// Luiz Cesar - 23/02/2010 - Projeto CEMA SUL

	IF SM0->M0_CODIGO+SM0->M0_CODFIL <> "0901"
		//*** Apagar OP gerada pelo ponto de entrada SD1100i ***/
		IF (SD1->D1_TIPO $ "D/B" .AND. SB1->B1_TIPO = "PA")
			IF !Empty(SD1->D1_OP)
				dbSelectArea("SC2")
				dbSetOrder(1)
				IF dbSeek(XFILIAL("SC2")+ALLTRIM(SD1->D1_OP))
					IF SC2->C2_QUJE = 0
						RecLock("SC2", .f.)
						dbDelete()
						MSUnlock()
					ELSE
						Alert("A OP "+SD1->D1_OP+" gerada pela entrada dessa NF não pode ser excluida, por já ter sido apontada e será encerrada.")
						IF EMPTY(SC2->C2_DATRF)
							RecLock("SC2", .f.)
							SC2->C2_DATRF   := dDataBase
							SC2->C2_CRWFINA := "EXCL.NF:"+ALLTRIM(SD1->D1_DOC)
							SC2->C2_CRWQFIN := SC2->C2_CRWQIMP
							SC2->C2_CRWQIMP := SC2->C2_QUANT
							MSUnlock()
						ENDIF
					ENDIF
				ENDIF
			ENDIF
		ENDIF
	Endif

	/*
	//****** Tratamento de quantidade entregue (Marion 22/01/03)
	If !Empty(SD1->D1_PEDIDO)
	dbSelectArea("SC7")
	aAreaSC7 := GetArea()
	dbSetOrder(1)
	dbSeek(xFilial("SC7") + SD1->D1_PEDIDO + SD1->D1_ITEMPC)
	RecLock("SC7", .f.)
	SC7->C7_QENTREG := SC7->C7_QENTREG - SD1->D1_QUANT
	MSUnlock()
	RestArea(aAreaSC7)
	dbSelectArea("SD1")
	EndIf
	*/ //Alex Borges Chamado 294626

	cTesFrete := GetMV("MV_TESFRET")
	cTesNF    := "0" + SubStr(SD1->D1_TES,2,2)
	If cTesNF $ cTesFrete
		cNFSaida:=" "
		cNFSaida := SD1->D1_NFSAIDA
		dbSelectArea("SF2")
		dbSetOrder(1)
		If dbSeek(xFilial()+cNFSaida)
			RecLock("SF2",.f.)
			Replace F2_NFCONHE with " "
			Replace F2_DTCONHE with CtoD("  /  /  ")
			MsUnlock()
		Endif
		dbSelectArea("SD1")
	Endif

	/* Alex Borges - 14/09/15 - Chamado 330430
	If ALLTRIM(FUNNAME()) == "MATA116" //Marion 16/11/05
	DbSelectArea("SC7")
	aAreaSC7 := GetArea()
	DbSetOrder(1)
	If DbSeek(xFilial("SC7") + SD1->D1_PEDIDO + SD1->D1_ITEMPC)
	If RecLock("SC7",.F.)
	SC7->C7_QUJE     := SC7->C7_QUJE    - SD1->D1_TOTAL
	//SC7->C7_QENTREG  := SC7->C7_QENTREG - SD1->D1_TOTAL       //Alex Borges Chamado 294626
	SC7->C7_ENCER    := ""
	MsUnlock()
	Endif
	Endif
	RestArea(aAreaSC7)
	Endif */

	RestArea(AreaAnte)

	/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±³Fun‡„o    ³ SD1100E  ³ Autor ³ Rodrigo Franco        ³ Data ³06/12/04  ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡„o ³Atualizar os dados da NF. (apos cancelamento NF.)           ³±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	/*/
	_cAliasAnt := GetArea()
	DbSelectArea("SD1")
	_cNunNf  := SD1->D1_DOC
	_cSerNf  := SD1->D1_SERIE
	_cCodPro := SD1->D1_COD
	_cLocal  := SD1->D1_LOCAL
	_cItemD1 := SD1->D1_ITEM
	//_cTesD1  := SD1->D1_TESORI
	_cTesD1  := SD1->D1_TES
	_cNfOri  := SD1->D1_NFORI
	_cSerOri := SD1->D1_SERIORI
	_cQtdD1  := SD1->D1_QUANT
	_cOpD1   := xFilial()+_cNunNf+_cSerNf+_cItemD1
	_nCusto1 := SD1->D1_CUSTO
	_cdifor  := SD1->D1_FORNECE
	_cNumDoc := SPACE(6)

	// Luiz Cesar - 23/02/2010 - Projeto CEMA SUL
	IF SM0->M0_CODIGO+SM0->M0_CODFIL <> "0901"

		DbSelectArea("SF4")
		DbSetOrder(1)
		IF DbSeek(xFilial()+_cTesD1)
			//Alberto - 31/05/11 - Projeto Controle Mat.Embalagem
			//1=Nao se aplica;2=Entrada Crown;3=Entrada Crown Saida Cliente;4=Saida Crown Entrada Cliente;5=Saida Crown
			If _cFlagME = "S"  //Alberto - 14/06/11 - Projeto controle Mat.Embalagem
				_cCodCli:= SUBSTR(GetMv("CE_CODEMP"),1,6)
				_cLojCli:= SUBSTR(GetMv("CE_CODEMP"),7,2)
				If SF4->F4_A_MOVEM == '2'
					U_EST18E("PBW",0,5,SD1->D1_COD,_cCodCli,_cLojCli,SD1->D1_DTDIGIT,"E",SD1->D1_SERIE,SD1->D1_DOC)
				Elseif SF4->F4_A_MOVEM == '3'
					U_EST18E("PBW",0,5,SD1->D1_COD,_cCodCli,_cLojCli,SD1->D1_DTDIGIT,"E",SD1->D1_SERIE,SD1->D1_DOC)
					U_EST18E("PBW",0,5,SD1->D1_COD,SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_DTDIGIT,"S",SD1->D1_SERIE,SD1->D1_DOC)
				Elseif SF4->F4_A_MOVEM == '4'
					U_EST18E("PBW",0,5,SD1->D1_COD,_cCodCli,_cLojCli,SD1->D1_DTDIGIT,"S",SD1->D1_SERIE,SD1->D1_DOC)
					U_EST18E("PBW",0,5,SD1->D1_COD,SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_DTDIGIT,"E",SD1->D1_SERIE,SD1->D1_DOC)
				Elseif SF4->F4_A_MOVEM == '5'
					U_EST18E("PBW",0,5,SD1->D1_COD,SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_DTDIGIT,"S",SD1->D1_SERIE,SD1->D1_DOC)
				Endif
			Endif

			//Alberto - 31/05/11 - Fim alteracao Projeto Controle Mat.Embalagem

			DbSelectArea("SF4")
			_cPoder := F4_PODER3
			_cSiRet := F4_NFRET
			_cAtuest:= F4_ESTOQUE
			IF _cSiRet == "N"
				IF _cPoder == "D"


					//* Alberto - 20/10/09
					//* Correcao do estorno da movimentacao interna
					//* Nao estava posicionando no SD3 e a variavel
					//* avetor estava com o conteudo incorreto

					//				lMsErroAuto := .F.
					//				aVetor:={ {"D3_ORIGEM",_cOpD1,NIL}}
					//				MsgRun("Transferencia de Armazem",,{|| MSExecAuto({|x,y| Mata240(x,y)},aVetor,5) })

					//Alberto - 07/04/11- Correcao para identificar o movimento nao estornado

					DbSelectArea("SD3")
					//Felipe Geraldo - 31/05/12 - Projeto Protheus 11 - Substituicao do SetOrder por Nickname
					//DbSetOrder(15)
					SD3->(dbOrderNickName("D3ORIGEM"))
					If DbSeek(xFilial("SD3") + _cOpD1)
						While !eof() .and. XFILIAL("SD3")+D3_ORIGEM = D3_FILIAL+_cOpD1

							If SD3->D3_ESTORNO = "S"
								dbskip()
								Loop
							Endif
							//Alberto - 02/10/13- Utilizar o indice 8(D3_DOC+D3_NUMSEQ) para que a rotina nao entre em loop
							//						aVetor:= {{"D3_FILIAL"     ,SD3->(xFilial("SD3")),nil},;
							//						{"D3_DOC"        ,SD3->D3_DOC ,nil},;
							//						{"D3_COD"        ,SD3->D3_COD ,nil},;
							//						{"INDEX"         ,2   	    	,nil}}
							aVetor:= {{"D3_FILIAL"     ,SD3->(xFilial("SD3")),nil},;
							{"D3_DOC"        ,SD3->D3_DOC ,nil},;
							{"D3_NUMSEQ"     ,SD3->D3_NUMSEQ ,nil},;
							{"INDEX"         ,8   	    	,nil}}

							lMsErroAuto := .F.
							//				aVetor:={ {"D3_ORIGEM",_cOpD1,NIL}}
							MsgRun("Transferencia de Armazem",,{|| MSExecAuto({|x,y| Mata240(x,y)},aVetor,5) })
							Dbskip()
						Enddo
					Endif
					//* Alberto - 20/10/09                              *
					//* Fim Correcao do estorno da movimentacao interna *
				ENDIF
			ELSEIF _cSiRet <> " "
				IF _cSiRet <> "F"

					//* Alberto - 20/10/09                          *
					//* Correcao do estorno da movimentacao interna *
					//* Nao estava posicionando no SD3 e a variavel *
					//* avetor estava com o conteudo incorreto      *

					//				aVetor:={{"D3_ORIGEM",_cOpD1,NIL}}
					//				MSExecAuto({|x,y| mata240(x,y)},aVetor,5) //EXCLUSAO

					If SD1->D1_TP <>'SC' .and. _cAtuest == "S"
						// Estorna a Distribuicao
						DBSELECTAREA("SDB")
						DBSETORDER(1)
						IF DBSEEK(XFILIAL("SDB")+SD1->D1_COD+SD1->D1_LOCAL+SD1->D1_NUMSEQ)

							_cDocSDB:= SDB->DB_DOC
							DBSELECTAREA("SDA")
							//DBSETORDER(2)
							dbOrderNickName("SDADOC") //Alex Borges 20/02/2018 - Chamado 362811 
							IF DBSEEK(XFILIAL("SDA")+SDB->DB_DOC)
								While !Eof() .and. SDA->DA_DOC=SDB->DB_DOC
									DbSelectArea("SDA")
									aCAB  :={{"DA_PRODUTO",SDA->DA_PRODUTO				, nil},;
									{"DA_LOCAL"  ,SDA->DA_LOCAL 				, nil},;
									{"DA_NUMSEQ" ,SDA->DA_NUMSEQ				, nil},;
									{"DA_DOC"    ,SDA->DA_DOC					, nil}}
									DbSelectArea("SDB")
									DbSetOrder(1)
									If Dbseek(xFilial("SDB")+SDA->DA_PRODUTO+SDA->DA_LOCAL+SDA->DA_NUMSEQ)
										aITENS:={{{"DB_ITEM"   ,DB_ITEM   					, nil},;
										{"DB_ESTORNO", "S"                 	, nil},;
										{"DB_LOCALIZ", DB_LOCALIZ                 	, nil},;
										{"DB_QUANT"  ,DB_QUANT           		, nil},;
										{"DB_DATA"   ,dDataBase     				, nil}}}

										lMSHelpAuto := .T.
										lMSErroAuto := .F.
										SX3->(DbSetOrder(1))
										msExecAuto({|x,y,z|mata265(x,y,z)},aCab,aItens,4)
										If lMsErroAuto
											MostraErro()
											Return .F.
										EndIf
									Endif
									DbSelectArea("SDA")
									//DbSetOrder(2)
									dbOrderNickName("SDADOC") //Alex Borges 20/02/2018 - Chamado 362811
									DbSkip()
								End
							Endif
							//Retorna o numero do documento original que havia sido alterado no ponto de entrada SF1100I
							DBSELECTAREA("SDA")
							DBSETORDER(2)
							IF DBSEEK(XFILIAL("SDA")+_cDocSdb)
								RECLOCK("SDA",.F.)
								SDA->DA_DOC   := _cNunNf
								MSUNLOCK()
							ENDIF
						ENDIF
					Endif

					DbSelectArea("SD3")
					//Felipe Geraldo - 31/05/12 - Projeto Protheus 11 - Substituicao do SetOrder por Nickname
					//DbSetOrder(15)
					SD3->(dbOrderNickName("D3ORIGEM"))
					//Alberto - 07/04/11- Correcao para identificar o movimento nao estornado
					If DbSeek(xFilial("SD3") + _cOpD1)
						While !eof() .and. XFILIAL("SD3")+D3_ORIGEM = D3_FILIAL+_cOpD1

							If SD3->D3_ESTORNO = "S"
								dbskip()
								Loop
							Endif

							//Alberto - 02/10/13- Utilizar o indice 8(D3_DOC+D3_NUMSEQ) para que a rotina nao entre em loop
							//						aVetor:= {{"D3_FILIAL"     ,SD3->(xFilial("SD3")),nil},;
							//						{"D3_DOC"        ,SD3->D3_DOC ,nil},;
							//						{"D3_COD"        ,SD3->D3_COD ,nil},;
							//						{"INDEX"         ,2   	    	,nil}}
							aVetor:= {{"D3_FILIAL"     ,SD3->(xFilial("SD3")),nil},;
							{"D3_DOC"        ,SD3->D3_DOC ,nil},;
							{"D3_NUMSEQ"     ,SD3->D3_NUMSEQ ,nil},;
							{"INDEX"         ,8   	    	,nil}}
							lMsErroAuto := .F.

							//				aVetor:={{"D3_ORIGEM",_cOpD1,NIL}}
							MSExecAuto({|x,y| mata240(x,y)},aVetor,5) //EXCLUSAO
							Dbskip()
						Enddo
					Endif
					//* Alberto - 20/10/09
					//* Fim Correcao do estorno da movimentacao interna

				ENDIF
				/*/
				DBSelectArea("SB6")
				DBSetOrder(5)
				IF DbSeek(xFilial()+_cNunNf+_cSerNf+_cCodPro)
				RecLock("SB6",.F.)
				DbDelete()
				MsUnLock()
				ENDIF
				DBSelectArea("SB6")
				DBSetOrder(5)
				IF DbSeek(xFilial()+_cNfOri+_cSerOri+_cCodPro)
				DbSelectArea("SB6")
				Reclock("SB6",.F.)
				SB6->B6_UENT    := ddatabase
				SB6->B6_SALDO   := SB6->B6_SALDO + _cQtdD1
				MsUnlock()
				_xAlmfo         := SB6->B6_LOCAL
				ENDIF
				DBSelectArea("SB2")
				DBSetOrder(1)
				IF DbSeek(xFilial()+_cCodPro+_cLocal)
				cP3B2 := SB2->B2_QNPT
				DbSelectArea("SB2")
				Reclock("SB2",.F.)
				SB2->B2_QNPT  := cP3B2 - _cQtdD1
				MsUnlock()
				ENDIF
				/*/
			ENDIF
		ENDIF

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄu­¿
		//³Exclusao para movimentacao de consolidado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄu­Ù

		//Daniel Inicio Exclusao do Consolidado- Alteracao Agosto/2005
		_xAlias  := GetArea()
		_cNunNf  := SF1->F1_DOC
		_cSerNf  := SF1->F1_SERIE
		_cClien  := SF1->F1_FORNECE
		_cLoja   := SF1->F1_LOJA
		_dEmiss  := SF1->F1_EMISSAO
		_cTesD1  := ""
		_cPoder  := ""
		_cCliDep := ""
		_cAlmox  := ""
		_cUsuar  := Alltrim(cUsername)
		_cCustB2 := 0

		DbSelectArea("SD1")
		DbSetOrder(1)
		//--------------------------------
		//Alterado por Alberto em 04/07/07
		//--------------------------------
		//	DbSeek(xFilial()+_cNunNf+_cSerNf)
		//	While !eof() .and. D1_DOC == _cNunNf .AND. D1_SERIE == _cSerNf  // Seleciona Registros da Nota
		DbSeek(xFilial()+_cNunNf+_cSerNf+_cClien+_cLoja)
		While !eof() .and. D1_DOC == _cNunNf .AND. D1_SERIE == _cSerNf .AND. D1_FORNECE =_cClien .and. D1_LOJA =_cLoja // Seleciona Registros da Nota
			//--------------------------------
			_cTesD1  := SD1->D1_TES
			_cCodPro := SD1->D1_COD
			_cQtdD1  := SD1->D1_QUANT
			_cNfOri  := SD1->D1_NFORI
			_cSerOri := SD1->D1_SERIORI
			_cUnMed  := SD1->D1_UM
			_cTipD1  := SD1->D1_TP
			//--------------------------------
			//Alterado por Alberto em 04/07/07
			//--------------------------------
			//		_cEmiss  := SD1->D1_EMISSAO
			_cEmiss  := SD1->D1_DTDIGIT
			//       _cOrig   := xFilial()+_cNunNf+_cSerNf+_cItemD1
			_cOrig   := xFilial()+_cNunNf+_cSerNf+SD1->D1_ITEM
			//--------------------------------
			_cAlmox  := _xAlmfo

			// Buscar custo da NF Original
			Xasd1 := sd1->(GetArea())
			DbSelectArea("SD1")
			DbSetOrder(1)
			//		DbSeek(xFilial()+_cNfOri+_cSerOri)
			DbSeek(xFilial()+_cNunNf+_cSerNf+_cClien+_cLoja)
			_nValori := SD1->D1_CUSTO
			RestArea(Xasd1)
			//
			DbSelectArea("SF4")
			DbSetOrder(1)
			DbSeek(xFilial()+_cTesD1)
			_cPoder := F4_PODER3
			_cSiRet := F4_NFRET
			_OK := 0

			//Procura se o produto possui codigo de consolicao
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial()+_cCodPro)
			//		IF !EMPTY(SB1->B1_CODRET) .and. _cSiRet == "S"
			IF !EMPTY(SB1->B1_CODRET) .and. _cSiRet == "S"  .AND. SB1->B1_CODRET <> SB1->B1_COD
				_cCodRET := SB1->B1_CODRET

				DBSelectArea("SD3")
				//Felipe Geraldo - 31/05/12 - Projeto Protheus 11 - Substituicao do SetOrder por Nickname
				//DbSetOrder(15)
				SD3->(dbOrderNickName("D3ORIGEM"))
				//--------------------------------
				//Alterado por Alberto em 04/07/07
				//--------------------------------
				//			IF DbSeek(xFilial()+_cOrig+_cCodRET+_xAlmfo+DTOS(_cEmiss))
				IF DbSeek(xFilial()+_cOrig+_cCodRET+_xAlmfo+DTOS(_cEmiss))
					//--------------------------------
					RecLock("SD3",.F.)
					DbDelete()
					MsUnLock()
					DBSELECTAREA("SB2")
					DBSETORDER(1)
					IF DBSEEK(XFILIAL()+_cCodPro+_xAlmfo)
						Reclock("SB2",.F.)
						SB2->B2_QATU  := SB2->B2_QATU + _cQtdD1
						SB2->B2_VATU1 := SB2->B2_VATU1 + _nCusto1
						SB2->B2_CM1   := SB2->B2_VATU1/SB2->B2_QATU
						SB2->B2_QNPT  := SB2->B2_QNPT + _cQtdD1
						MsUnlock()
						DBCLOSEAREA()
					ENDIF

					DBSelectArea("SB6")
					//DBSetOrder(5)Alex Borges - 24/02/18 - Chamado 362811
			     	dbOrderNickName("SB6NFPROD")
					IF DbSeek(xFilial("SB6")+_cNunNf+_cSerNf+_cCodRET)
						RecLock("SB6",.F.)
						DbDelete()
						MsUnLock()
					ENDIF
					DBSelectArea("SB6")
					//DBSetOrder(5)Alex Borges - 24/02/18 - Chamado 362811
				    dbOrderNickName("SB6NFPROD")
					IF DbSeek(xFilial("SB6")+_cNfOri+_cSerOri+_cCodRET)
						DbSelectArea("SB6")
						Reclock("SB6",.F.)
						SB6->B6_UENT    := ddatabase
						SB6->B6_SALDO   := SB6->B6_SALDO + _cQtdD1
						MsUnlock()
					ENDIF
				ENDIF

				DBSelectArea("SDB")

				//*  Alterado por Felipe - 17/07/2006 - Usa NickNamee trata tamanho campo Origem *

				dbOrderNickName("SDB_ORI")
				IF DbSeek(xFilial()+SUBSTR(_cOrig,1,11)+SUBSTR(_cOrig,14,2))

					_cNumDoc := SDB->DB_DOC
					While (xFilial("SDB")+_cNunNf+_cSerNf+SUBSTR(_cItemD1,3,2)) = SDB->DB_X_ORI .AND. _cdifor = SDB->DB_CLIFOR
						RecLock("SDB",.F.)
						DbDelete()
						MsUnLock()

						DBSelectArea("SBF")
						DBSetOrder(1)
						DbGoTop()


						//* Alterado por Felipe - 18/09/2006 - caso nao encontra, cria o registro *
						If !DbSeek(xFilial()+SDB->DB_LOCAL+SDB->DB_LOCALIZ+SDB->DB_PRODUTO)
							RecLock("SBF",.T.)
							SBF->BF_FILIAL  := xFilial("SDB")
							SBF->BF_PRODUTO := SDB->DB_PRODUTO
							SBF->BF_LOCAL   := SDB->DB_LOCAL
							SBF->BF_LOCALIZ := SDB->DB_LOCALIZ
							SBF->BF_QUANT   := 0
							MsUnlock()
						EndIf


						IF SDB->DB_LOCAL = "01"
							RecLock("SBF",.F.)
							SBF->BF_QUANT := SBF->BF_QUANT - SDB->DB_QUANT
							MsUnLock()
						ELSE
							RecLock("SBF",.F.)
							SBF->BF_QUANT := SBF->BF_QUANT + SDB->DB_QUANT
							MsUnLock()
						ENDIF

						DBSelectArea("SDB")
						DbSkip()

					End

					DBSelectArea("SDA")
					DBSetOrder(2)
					IF DbSeek(xFilial()+_cNumDoc)
						RecLock("SDA",.F.)
						DbDelete()
						MsUnLock()
					ENDIF

				ENDIF

				// Alterado por Felipe - 13/04/2006                             *
				// Alterado por Marion em 27/06/07 - Projeto CEMA *
				//ELSEIF !EMPTY(SB1->B1_CODRET) .and. _cSiRet <> "S" .and. _cPoder =="D"  .and. _cdifor <> "000015" .and.  _cSiRet <> " "   //Sucata
			ELSEIF !EMPTY(SB1->B1_CODRET) .and. _cSiRet <> "S" .and. _cPoder =="D"  .and. !_cdifor$_cCliDep .and.  _cSiRet <> " "   //Sucata

				DbSelectArea("SD3")     //Seleciona o Sd3
				_D3AREA := SD3->(GetArea())
				SD3->(DBGOTOP())

				_cCodRET := SB1->B1_CODRET //Codigo de retorno do Produto
				_Ok := 0                   //Identificador

				DBSelectArea("SD3")
				//Felipe Geraldo - 31/05/12 - Projeto Protheus 11 - Substituicao do SetOrder por Nickname
				//DbSetOrder(15)
				SD3->(dbOrderNickName("D3ORIGEM"))
				IF DbSeek(xFilial()+_cOrig+_cCodRET+_xAlmfo+DTOS(_cEmiss))
					RecLock("SD3",.F.)
					DbDelete()
					MsUnLock()

					//*  Alterado por Felipe - 14/03/2006                             *
					DBSELECTAREA("SB2")
					DBSETORDER(1)
					IF DBSEEK(XFILIAL()+_cCodPro+_xAlmfo)
						Reclock("SB2",.F.)
						SB2->B2_QATU  := SB2->B2_QATU + _cQtdD1
						SB2->B2_VATU1 := SB2->B2_VATU1 + _nCusto1
						SB2->B2_CM1   := SB2->B2_VATU1/SB2->B2_QATU
						SB2->B2_QNPT  := SB2->B2_QNPT + _cQtdD1
						MsUnlock()
						DBCLOSEAREA()
					ENDIF

				ENDIF

				//* Alterado por Marion em 27/06/07 - Projeto CEMA *
				//ElseIf _cdifor == "000015"    // Exclusao do deposito fechado
			ElseIf _cdifor $ _cCliDep  // Exclusao do deposito fechado

				DBSelectArea("SD3")
				//Felipe Geraldo - 31/05/12 - Projeto Protheus 11 - Substituicao do SetOrder por Nickname
				//DbSetOrder(15)
				SD3->(dbOrderNickName("D3ORIGEM"))
				DBGOTOP("SD3")
				IF DbSeek(xFilial()+_cOrig+_cCodPro+"08"+DTOS(_cEmiss))
					RecLock("SD3",.F.)
					DbDelete()
					MsUnLock()
				ELSE
					ALERT("Inconsistencia de movimentacao, por favor, verificar tabela SD3")
				ENDIF

				DBSELECTAREA("SB2")
				DBSETORDER(1)
				DBGOTOP("SB2")
				IF DBSEEK(XFILIAL()+_cCodPro+"08")
					Reclock("SB2",.F.)
					SB2->B2_QATU  := SB2->B2_QATU + _cQtdD1
					SB2->B2_VATU1 := SB2->B2_VATU1 + _nCusto1
					SB2->B2_CM1   := SB2->B2_VATU1/SB2->B2_QATU
					SB2->B2_QNPT  := SB2->B2_QNPT + _cQtdD1
					MsUnlock()
					DBCLOSEAREA()
				ENDIF

				DBSelectArea("SDB")
				DBSETORDER(7)
				DBGOTOP("SDB")
				IF DBSEEK(XFILIAL()+_cCodPro+_cNunNf)
					WHILE !eof() .and. _cNunNf = SDB->DB_DOC

						// Alterado por Marion em 27/06/07 - Projeto CEMA *

						//IF (SDB->DB_LOCAL <> "08" .AND. SDB->DB_LOCAL <> "01") .OR. SDB->DB_CLIFOR <> "000015"
						IF (SDB->DB_LOCAL <> "08" .AND. SDB->DB_LOCAL <> "01") .OR. !SDB->DB_CLIFOR $ _cCliDep

							DBSKIP()
						ELSE
							RecLock("SDB",.F.)
							DbDelete()
							MsUnLock()
							DBSKIP()
						ENDIF
					END
				ENDIF

				DBSELECTAREA("SBF")
				DBSETORDER(1)
				DBGOTOP("SBF")
				IF DBSEEK(XFILIAL()+"08"+"0008           "+_cCodPro)
					Reclock("SBF",.F.)
					SBF->BF_QUANT  := SBF->BF_QUANT + _cQtdD1
					MsUnlock()
					DBCLOSEAREA()
				ENDIF

			Endif

			//Alterado por Cristiane em 18/01/08        *
			Reclock("SD1",.F.)
			SD1->D1_DIVERG := SPACE(10)
			MsUnlock()
			SD1->(dbskip())

		END

		RestArea(_xAlias)

	Endif


	//*Alberto - Projeto req.mat.auxiliar via ACD -22/07/09 *
	//*Efetuar transf. automatica das folhas de aluminio     *
	//*codigos origem no parametro CE_CODORIG                *
	//*codigo destino no parametro CE_CODDEST                *

	RestArea(_xAreaD1)
	RestArea(_xAreaF1)
	_cCodOrig   := " "
	If SM0->M0_CODIGO+SM0->M0_CODFIL $ "0101"  //CEMA MANAUS Verifica 3 parametros
		_cCodOri1  := GETMV("CE_CODORI1") //(Codigo origem1)
		_cCodOri2  := GETMV("CE_CODORI2") //(Codigo origem2)
		_cCodOri3  := GETMV("CE_CODORI3") //(Codigo origem3)
		_nSpace    := 15 - LEN(ALLTRIM(GETMV("CE_CODDES1")))
		If ALLTRIM(SD1->D1_COD) $ _cCodOri1
			_cCodOrig   := _cCodOri1
			_cCodDest  := ALLTRIM(GETMV("CE_CODDES1"))+SPACE(_nSpace) //(Codigo destino)
		Elseif  ALLTRIM(SD1->D1_COD) $ _cCodOri2
			_cCodOrig   := _cCodOri2
			_cCodDest  := ALLTRIM(GETMV("CE_CODDES2"))+SPACE(_nSpace) //(Codigo destino)
		Elseif  ALLTRIM(SD1->D1_COD) $ _cCodOri3
			_cCodOrig   := _cCodOri3
			_cCodDest  := ALLTRIM(GETMV("CE_CODDES3"))+SPACE(_nSpace) //(Codigo destino)
		Endif
	Else
		_cCodOrig  := GETMV("CE_CODORI1") //(Codigo origem)
		_nSpace    := 15 - LEN(ALLTRIM(GETMV("CE_CODDES1")))
		_cCodDest  := ALLTRIM(GETMV("CE_CODDES1"))+SPACE(_nSpace) //(Codigo destino)
	Endif
	_cDocOri   := SPACE(6)
	_aTransf   := {}
	DbSelectArea("SF4")
	DbSetOrder(1)
	DbSeek(xFilial()+SD1->D1_TES)
	IF ALLTRIM(SD1->D1_COD) $ ALLTRIM(_cCodOrig).and. SF4->F4_ESTOQUE ='S' .and. SD1->D1_QUANT > 0
		Dbselectarea("SD3")
		DBOrderNickName("D3ORIGEM")
		//Localiza registro de transferencia do codigo origem
		If Dbseek(XFILIAL("SD3")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE)
			_cCodigoO := " "
			_cCodigoD := " "
			While !eof() .and. ALLTRIM(D3_ORIGEM) ==  SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE
				If EMPTY(SD3->D3_ESTORNO) .and. SD3->D3_CF $"RE4/DE4"
					If empty(_cDocOri)
						_cDocOri := SD3->D3_DOC
						_cNumSeq := SD3->D3_NUMSEQ
						_dEmissao:= SD3->D3_EMISSAO
						Aadd(_aTransf ,  {_cDocOri,SD3->D3_EMISSAO})
					Endif
					If  SD3->D3_CF ="RE4"
						If SD3->D3_NUMSEQ=_cNumSeq
							_cNumLoteO:= SD3->D3_NUMLOTE
							_clotectlO:= SD3->D3_LOTECTL
							_cCodigoO := SD3->D3_COD
							_cDescriO := POSICIONE("SB1",1,xFilial("SB1")+SD3->D3_COD,"B1_DESC")
							_cUnidadeO:= SD3->D3_UM
							_cArmazemO:= SD3->D3_LOCAL
							_cLocalizO:= SD3->D3_LOCALIZ
						Endif
					Elseif SD3->D3_CF ="DE4"
						If SD3->D3_NUMSEQ=_cNumSeq
							_cNumLoteD:= SD3->D3_NUMLOTE
							_clotectlD:= SD3->D3_LOTECTL
							_cCodigoD := SD3->D3_COD
							_cDescriD := POSICIONE("SB1",1,xFilial("SB1")+SD3->D3_COD,"B1_DESC")
							_cUnidadeD:= SD3->D3_UM
							_cArmazemD:= SD3->D3_LOCAL
							_cLocalizD:= SD3->D3_LOCALIZ
							_cPotenciD := SD3->D3_POTENCI //potencia do lote
							_nQuantD   := SD3->D3_QUANT
							_nQtsegumD := SD3->D3_QTSEGUM //Qtde2.Un.Medida
							_cLoteCTLD := SD3->D3_LOTECTL //lote
						Endif
					EndIf
					If !empty(_cCodigoO) .and. !empty(_cCodigoD)
						Aadd(_aTransf , {;
						"S",; //Estorno?
						_cCodigoO,;
						_cDescriO ,;
						_cUnidadeO,;
						_cArmazemO,;
						_cLocalizO,;
						_cCodigoD,;
						_cDescriD ,;
						_cUnidadeD,;
						_cArmazemD,;
						_cLocalizD,;
						" ",; //d3_numseri
						_clotectlO,; //lote
						_cNumLoteO,; //sublote
						_dEmissao,;
						_cPotenciD,; //potencia do lote
						_nQuantD,;
						_nQtsegumD,; //Qtde2.Un.Medida
						_cNumSeq,;
						_cLoteCtlD }) //lote

						//			          Aadd(_aTransf , {;
						//			          "S",; //Estorno?
						//			          _cCodigoO,;
						//			          _cDescriO ,;
						//			          _cUnidadeO,;
						//			          _cArmazemO,;
						//			          _cLocalizO,;
						//			          SD3->D3_COD,;
						//			          POSICIONE("SB1",1,xFilial("SB1")+SD3->D3_COD,"B1_DESC") ,;
						//			          SD3->D3_UM,;
						//			          SD3->D3_LOCAL,;
						//			          SD3->D3_LOCALIZ,;
						//			          SD3->D3_NUMSERI,;
						//			          _clotectl,; //lote
						//			          _cNumLote,; //sublote
						//			          SD3->D3_EMISSAO,;
						//			          SD3->D3_POTENCI,; //potencia do lote
						//			          SD3->D3_QUANT,;
						//			          SD3->D3_QTSEGUM,; //Qtde2.Un.Medida
						//			          SD3->D3_NUMSEQ,;
						//			          SD3->D3_LOTECTL }) //lote

						//Efetua estorno da transferencia
						lMSHelpAuto := .T.
						lMSErroAuto := .F.
						MSExecAuto({|x,y| MATA261(x,y)},_aTransf,6)

						If lMsErroAuto
							_cFileLog := ""
							_cPath := ""

							AutoGrLog("INICIANDO O LOG")
							AutoGrLog("---------------")
							AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
							AutoGrLog("DATA...............: "+Dtoc(MsDate()))
							AutoGrLog("HORA...............: "+Time())
							AutoGrLog("PRODUTO............: "+SD1->D1_COD)
							AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
							AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
							AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
							AutoGrLog("VERSÃO.............: "+GetVersao())
							AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
							AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
							AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
							AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
							AutoGrLog("USUÁRIO............: "+SubStr(cUsuario,7,15))

							_cFileLog := NomeAutoLog()

							If _cFileLog <> ""
								MostraErro(_cPath,_cFileLog)
							Endif
						Endif
						_aTransf   := {}
						_cDocOri:=space(6)
					Endif
				Endif
				dbskip()
			Enddo
		Endif
	ENDIF
	//Fim alteracao  Alberto - Projeto req.mat.auxiliar via ACD -22/07/09 *

	//* Alberto - Projeto EIC X FIN X CONT  - 22/12/09        *
	//* Efetuar requisicao automatica almox.em transito  e    *
	//* para os titulos relacionados ao processo alterar o    *
	//* tipo de PR para IN2.                                  *

	_cEmpresas := GETMV("CE_EICTRAN") //(Codigo das empresas que utilizam almox. em transito no EIC)
	_cAlmTran  := GETMV("CE_ALMTRAN") //(Codigo do almoxarifado em transito do EIC)
	_lSE2Alt :=.F.
	_cEstoque := GetAdvFVal("SF4","F4_ESTOQUE",XFILIAL("SF4")+SD1->D1_TES,1,"")
	// Essa condicao identifica que se trata de uma nota de importacao incluida manualmente
	// pois na nota gerada automatica pelo EIC o pedido eh preenchido e na nota manual o pedido fica em branco.
	_cProcEIC := SD1->D1_CONHEC
	If SM0->M0_CODIGO+SM0->M0_CODFIL $ _cEmpresas .and.  SUBSTR(SD1->D1_CF,1,1) ='3' .AND. EMPTY(SD1->D1_PEDIDO) .and. SD1->D1_TIPO ='N'  .and. _cEstoque ='S'
		_cProcEIC := SD1->D1_CONHEC
		Dbselectarea("SD3")
		DBOrderNickName("D3ORIGEM")
		//Localiza registro de requisicao almox em transito
		If Dbseek(XFILIAL("SD3")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE)
			While !eof() .and. ALLTRIM(D3_ORIGEM) ==  SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE
				If EMPTY(SD3->D3_ESTORNO) .and. SD3->D3_LOCAL = _cAlmTran .and. SD3->D3_COD = SD1->D1_COD
					//Alberto - 02/10/13- Utilizar o indice 8(D3_DOC+D3_NUMSEQ) para que a rotina nao entre em loop
					//				aVetor:= {{"D3_FILIAL"     ,SD3->(xFilial("SD3")),nil},;
					//				{"D3_DOC"        ,SD3->D3_DOC ,nil},;
					//				{"D3_COD"        ,SD3->D3_COD ,nil},;
					//				{"INDEX"         ,2   	    	,nil}}
					aVetor:= {{"D3_FILIAL"     ,SD3->(xFilial("SD3")),nil},;
					{"D3_DOC"        ,SD3->D3_DOC ,nil},;
					{"D3_NUMSEQ"     ,SD3->D3_NUMSEQ ,nil},;
					{"INDEX"         ,8   	    	,nil}}

					lMsErroAuto := .F.
					//				aVetor:={ {"D3_ORIGEM",_cOpD1,NIL}}
					//----------------------------------------------------------------------------------------------
					//   Adriano Guedes  , ajustado o nome da variavel aVetor, estava como   _aVetor no Mata240
					//   Chamado  288518   em  20/01/2014
					//----------------------------------------------------------------------------------------------
					MsgRun("Estorno requisicao almox. em transito",,{|| MSExecAuto({|x,y| Mata240(x,y)},aVetor,5) })
					If lMsErroAuto
						cFileLog := ""
						cPath := ""

						AutoGrLog("INICIANDO O LOG")
						AutoGrLog("---------------")
						AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
						AutoGrLog("DATA...............: "+Dtoc(MsDate()))
						AutoGrLog("HORA...............: "+Time())
						AutoGrLog("PRODUTO............: "+SD1->D1_COD)
						AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
						AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
						AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
						AutoGrLog("VERSÃO.............: "+GetVersao())
						AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
						AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
						AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
						AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
						AutoGrLog("USUÁRIO............: "+SubStr(cUsuario,7,15))

						cFileLog := NomeAutoLog()

						If cFileLog <> ""
							MostraErro(cPath,cFileLog)
						Endif
					EndIf

				Endif
				Dbskip()
			Enddo
		Endif


	ENDIF
	RestArea(_xAreaD1)

	If (SM0->M0_CODIGO+SM0->M0_CODFIL $ _cEmpresas .and. SUBSTR(SD1->D1_CF,1,1)='3' .and. empty(SD1->D1_PEDIDO) .AND. SD1->D1_TIPO ='N').OR.; //Condicao para outras empresas
	(!SM0->M0_CODIGO+SM0->M0_CODFIL $ _cEmpresas .and. SUBSTR(SD1->D1_CF,1,1)='3' .and. !empty(SD1->D1_PEDIDO) .AND. SD1->D1_TIPO ='N')    // Condicao para CEMA Manuas

		//		* Alberto - Projeto EIC X FIN X CONT  - 22/12/09        *
		//		* Para os titulos relacionados ao processo de importacao *
		//		* da nota, alterar o tipo do titulo na tabela SE2 de     *
		//		* PR(Provisorio) para IN2(Invoice).                    *

		_cQuery  := "SELECT * FROM " + RetSqlName("SE2")
		_cQuery  += " WHERE E2_FILIAL = '" + xFilial("SE2") + "'"
		_cQuery  += " AND   E2_A_PREIC = '" + _cProcEIC + "'"
		_cQuery  += " AND   E2_TIPO  = 'IN2'"
		_cQuery  += " AND   D_E_L_E_T_ = ' '"
		_cQuery  := ChangeQuery(_cQuery)
		DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSE2", .F., .F. )
		DbSelectArea("TRBSE2")
		Dbgotop()
		Do While !Eof()
			Dbselectarea("SE2")
			Dbsetorder(1) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
			If dbseek(TRBSE2->E2_FILIAL+TRBSE2->E2_PREFIXO+TRBSE2->E2_NUM+TRBSE2->E2_PARCELA+TRBSE2->E2_TIPO+TRBSE2->E2_FORNECE+TRBSE2->E2_LOJA)
				If RecLock("SE2",.F.)
					SE2->E2_TIPO  := "PR "
					MsUnlock()
				Endif
			Endif
			DbSelectArea("TRBSE2")
			Dbskip()
		Enddo
		DbSelectArea("TRBSE2")
		DbCloseArea()

	Endif

	//Fim alteracao  Alberto - Projeto EIC X FIN X CONT

	//Andre (MRC) 06/02/17 - Chamado..: 358797
	//	Descric..: Retorna o Processo de Devolução ao Status pendente de amarração NFe
	If SF1->F1_TIPO == "D" .AND. Alltrim( FunName() ) == "MATA103" .AND. SF1->F1_FORMUL != "S"
		For nCont := 1 TO LEN( aCols )
			cGrupo := GetAdvFVal("SB1", "B1_GRUPO", xFilial("SB1") + aCols[ nCont ][ colD1PROD ], 1, "" )
			dbSelectArea("SBM")
			dbSetOrder( 1 )
			If dbSeek( xFilial("SBM") + cGrupo )
				If SBM->BM_A_TIPO $ "L|T"
					dbSelectArea("ZA4")
					dbSetOrder( 1 )
					If dbSeek( xFilial("ZA4") + aCols[ nCont ][ colD1ARMC ] )
						If RecLock("ZA4", .F.)
							ZA4->ZA4_OKNFE	:= "2"
							ZA4->ZA4_STATUS	:= "4"
							MsUnlock()

							//Andre (MRC) 31/05/17 - Chamado : 364345
							//Atualizando campo que informa que nota fiscal cliente já foi relacionada ao processo de devolução
							dbSelectArea("ZB8")
							dbSetOrder( 2 )
							If dbSeek( xFilial("ZB8") + aCols[ nCont ][ colD1ARMC ] + SF1->F1_DOC )
								If RecLock("ZB8", .F. )
									ZB8->ZB8_OK = "2"				//{1=Nf já utilizada ; 2=Nf não utilizada}
									MsUnLock()
								Endif
							Endif

						Endif

						//Andre (MRC) 10/05/17 - Chamado : 364041
						//Corrigido nomenclatura do campo ZA4->ZA4_CODFOR
						//REALIZA A EXCLUSÃO DA NDF NO FINANCEIRO SOMENTE SE O CAMPO CODIGO FORNECEDOR ESTIVER PREENCHIDO
						If !Empty( ZA4->ZA4_CODFOR )

							//POSICIONANDO NO TITULO A PAGAR PARA PODER EXCLUIR O REGISTRO ATRAVES DO EXECAUTO
							Posicione("SE2", 1, xFilial("SE2") + SF1->F1_SERIE + SF1->F1_DOC + "0", "E2_NUM" )

							lMsErroAuto := .F.
							aMatSE2 := { { "E2_FILIAL"		, xFilial("SE2")	, NIL }, ;
										 { "E2_PREFIXO"		, SE2->E2_PREFIXO	, NIL }, ;
							             { "E2_NUM"			, SE2->E2_NUM		, NIL }, ;
							             { "E2_PARCELA"		, SE2->E2_PARCELA	, NIL }, ;
							             { "E2_TIPO"		, SE2->E2_TIPO		, NIL }, ;
							             { "E2_FORNECE"		, SE2->E2_FORNECE	, NIL }, ;
							             { "E2_LOJA"		, SE2->E2_LOJA		, NIL } }

							MsExecAuto( { |x, y, z| FINA050(x, y, z) }, aMatSE2, , 5)		// 3 - Inclusao, 4 - Alteração, 5 - Exclusão

							If lMsErroAuto
							    MostraErro()
							Endif

						Endif
					Endif
				Endif
			Endif
		Next
	Endif

	RestArea(_D3AREA)
	RestArea(_xAreaD1)
	RestArea(_xAreaF1)
	RestArea(_cAliasAnt)

Return
