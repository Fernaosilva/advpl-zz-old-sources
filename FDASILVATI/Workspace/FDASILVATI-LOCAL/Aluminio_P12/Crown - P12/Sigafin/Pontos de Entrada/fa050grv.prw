#include "rwmake.ch"

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FA050GRV ³ Autor ³ Nilza                         ³ Data ³ 25.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada que atualiza o arq. de divergencias.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake. 		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFin							                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	    ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³Chamado | Motivo da Alteracao				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Serafini   ³30/07/99³        |Na CRW ja tinha o arquivo SZ1, mudei para SZD   ³±±
±±³ Luis I.    ³17/11/99³        |Inclusao dos campos tes e crwcp		          ³±±
±±³ A.Marion   ³15/12/99³        |Tratamento da alteracao de titulos para gravar  ³±±
±±³	           ³        ³        | arquivo de divergencias (SZD) 		          ³±±
±±³ Luis I.    ³16/12/99³        | Equalizacao PPE/CCTP/CCE			              ³±±
±±³ A.Marion   ³04/05/00³        |Gravar o campo ZD_VALOR                         ³±±
±±³ A.Marion   ³11/05/00³        |Gravar o campo ZD_SOLICIT                       ³±±
±±³Katia (JMJ) ³26/03/07³        |Gravar parcela e tipo do titulo na divergencia  ³±±
±±³Alberto     ³23/07/07³        |Utilizar as funcoes getarea() e restarea()      ³±±
±±³Cristiane   ³27/09/07³        |Tirei a condicao do tipo NDF para gerar a div.  ³±±
±±³Alberto     ³11/11/09³ 180104 |Projeto EIC X FINANC X CONT.                    ³±±
±±³	           ³        ³        |Gerar divergencia para os titulos do EIC        ³±±
±±³Allan Bonfim³13/04/10³ 189415 |Correção error.log na Prestação de Contas 	  ³±±
±±³	           ³        ³        |(EICDI500) - Chamado 189415			          ³±±
±±³Katia Bugov ³19/04/10³        |Ignorar qdo a rotina for alufin21         	  ³±±
±±³Fernando    ³23/04/10³ 193369 |Adicionado filtro para não gerar divergencias   ³±±
±±³            ³        ³        |nas naturezas contidas no parametro CE_NATLIB   ³±±
±±³Allan Bonfim³18/05/10³ 197046 |Tipos de títulos do  EIC que não geram divergên-³±±
±±³	           ³        ³        |cia na inclusão manual no financeiro.           ³±±
±±³Fernando    ³30/06/10³ 199366 |Gravação do campo ORIGEM com FINA050 para regis-³±±
±±³	           ³        ³        |tros que não entram no filtro de divergências.  ³±±
±±³Allan Bonfim³06/07/10³ 200009 |Correção na geração dos títulos XXX do EIC para ³±±
±±³	           ³        ³        |pagamento/compensação dos PA's  				  ³±±
±±³Michele     ³29/06/11³ 214687 |Alteracao da gracação da DATABASE do campo      ³±±
±±³	           ³        ³        |ZD_DATA para o ZD_DTVENC                        ³±± 
±±³Cristiane   ³30/09/11³205152  |Alterado para gerar o Titulo em Movimenta Banca ³±±
±±³	           ³        ³        |rio(SE5) para que ocorra a Compensar do Tit sem ³±±
±±³	           ³        ³        |passar pela rotina de geração de cheque         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC  ³08/11/11³ 230776 ³ Gerar divergencia para os tipos de titulo XXX, ³±±
±±³	           ³        ³        ³ sem excecao							          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC  ³26/01/12³ 236426 ³ Nao Gerar divergencia para os titulos PA com   ³±±
±±³	           ³        ³        ³ prefixo EIC ou IMP pois nesse caso sera gerado ³±±
±±³	           ³        ³        ³ um titulo tipo XXX e esse deve ter divergencia ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando    ³07/11/12³ 256491 ³ Substituicao da funcao CUSUARIO por CUSERNAME  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC  ³10/07/13³ 275364 ³ PROJETO A009/13 SEA                            ³±±
±±³	           ³        ³        ³ - Grava o CC e o grupo de aprovacao na SZD     ³±±
±±³	           ³        ³        ³ - Envio de Workflow                            ³±±
±±³	           ³        ³        ³ - Grava 25 posicoes do nome do usuario         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³10/09/13³ 279428 ³Verifica parametros p/ enviar emails de aviso a ³±±
±±³			   ³        ³        ³solicitante, comprador e aprovador              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³17/09/13³ 280061 ³Tratamento de aprovador x fornecedor            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³23/05/14³ 297336 ³ Migracao do envio do WF na inclusao do titulo, ³±±
±±³            ³        ³        ³para o PE FA050FIN para ficar fora da transacao ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³25/06/14³ 299519 ³Grava dados bancarios do fornecedor para        ³±±
±±³            ³        ³        ³Visualização na geracao de bordero              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³05/09/14³ 304569 ³ Grava dados bancarios do fornecedor somente    ³±±
±±³            ³        ³        ³ nas empresas 01 e 03                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano Gued³18/09/14³ 296050 ³ Ajuste para pegar o valor em Reais caso seja   ³±±
±±³            ³        ³        ³ moeda estrangeira                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³01/10/14³ 306333 ³ Corrigido conteudo de variavel valor para      ³±±
±±³            ³        ³        ³ gravacao da PA                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³13/10/14³ 301935 ³PROJETO A025/13 SEA II Para titulo que pertence ³±±
±±³            ³        ³        ³ao RH, o grupo de aprovacao da divergencia sera ³±±
±±³            ³        ³        ³ especifico.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³19/05/15³ 322010 ³ Gravacao do campo de vencimento real na        ³±±
±±³            ³        ³        ³ Divergencia                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³06/08/15³ 324577 ³ EXIBE OPCAO DE IMPRIMIR RELATORIO NA INCLUSAO  ³±±
±±³            ³        ³        ³ DO TITULO DO EIC                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³11/08/15³ 328540 ³ Grava Usuário ao incluir titulo Manual.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³29/09/15³ 331379 ³ Muda tipo documento no SE5 para titulo         ³±±
±±³            ³        ³        ³ "XXX" gerado por PA do EIC					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³30/11/15³ 336275 ³ Muda tipo documento no SE5 para titulo         ³±±
±±³            ³        ³        ³ PA gerado e preenche o campo E5_MOTBX = NOR	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³10/12/15³ 336501 ³ Implementação de uma exceção do envio WF quando³±±
±±³            ³        ³        ³ for despesa de cartão de crédito corporativo	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³28/03/16³ 337263 ³ Muda o tipo de titulo do EIC para IN2          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³19/04/16³ 345284 ³ EXIBE OPCAO DE IMPRIMIR RELATORIO NA INCLUSAO  ³±±
±±³            ³        ³        ³ DO TITULO VIA MODULO EIC                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FA050GRV()

Local cCRWPrefixo
Local cCRWNum
Local cCRWPARCELA
Local cCRWFornece
Local cCRWNomfor
Local cCRWVENCTO
Local cCRWVENCREA
Local cCRWVALOR
Local cCRWNATUREZ
Local cCRWLOJA
Local cCRWHIST
Local cCRWSALDO
Local cCRWMOEDA
Local cCRWRATEIO
Local cCRWVLCRUZ
Local cCRWOCORREN
Local cCRWFLUXO
Local cCRWDESDOBR
Local cCRWLGA
Local cCRWLGI
Local cCRWTES
Local _cTipoEic	:= SuperGetMV("CE_TIPOEIC",,"PR/IN2/INV")
Local _cGrpSX6  := GetNewPar("MV_PCAPROV","000001")
Local _cHist := M->E2_HIST+SPACE (250-LEN(M->E2_HIST))
Local _lGeraSZD := .T.
Local _lContAlc := GetNewPar("CE_CONTALC",.T.)
Local _lEnvSoli := GetNewPar("CE_PARWF03",.T.)
Local _lEnvComp := GetNewPar("CE_PARWF04",.T.)
Local _lEnvApro := GetNewPar("CE_PARWF05",.T.)

SetPrvt("AREAANTE,CCRWALIAS,NCRWORDER,NCRWRECNO,NCRWORDERE2,NCRWRECNOE2,NCRWORDEREF,NCRWRECNOEF")
SetPrvt("NCRWORDEREF,NCRWRECNOEF,NCRWORDERZD,NCRWRECNOZD,M->E2_DIVERG,NCRWDIF")

// Salvando areas
_aArea    := GetArea()

DbSelectArea("SE2")
_aAreaSE2   := GetArea()

DbSelectArea("SEF")
_aAreaSEF   := GetArea()

DbSelectArea("SZD")
_aAreaSZD   := GetArea()

//Felipe - 26/01/12 - Nao Gerar divergencia para os titulos PA com prefixo EIC ou IMP
If Alltrim(SE2->E2_TIPO) == 'PA' .AND. SE2->E2_PREFIXO $ 'EIC/IMP'
	_lGeraSZD := .F.
EndIf
                         
// Luiz Cesar - 28/03/16 - Chamado 337263 - tipo de titulo originado pelo EIC devera ser IN2
If Alltrim(SE2->E2_TIPO) = 'INV' .AND. SE2->E2_ORIGEM='SIGAEIC'

   If RecLock("SE2",.F.)
      SE2->E2_TIPO := 'IN2'
      MsUnlock()

      if RecLock("SWB",.F.)
         SWB->WB_TIPOTIT := 'IN2'
         MsUnlock()
      endif   
      MsgInfo("Modificado Tipo INV para IN2!")   
   EndIf                                                 
   
Endif   

If Inclui .and.  !ALLTRIM(FUNNAME())$ ALLTRIM(GetMv("CE_PROGIMP")) // Katia
	CONOUT("CRIA TITULO NDF : Funname="+ALLTRIM(FUNNAME())+"Procname="+ALLTRIM(FUNNAME()))
	AreaAnte := Alias()
	_cCodSuf := GETMV("CE_CODSUF")
	
	If Alltrim(SE2->E2_FORNECE+SE2->E2_LOJA) $ _cCodSuf .AND. Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL) == "0101"
		Return()
	Endif
	
	If !SE2->E2_TIPO $ _cTipoEic  //Alberto - 11/11/2009 - Nao gerar divergencia para INVOICE do EIC

		//Fernando - 23/04/2010 - Não gerar diverg. p/ naturezas contidas no parametro
		//Felipe - 26/01/12 - Nao Gerar divergencia para os titulos PA com prefixo EIC ou IMP 
		If !ALLTRIM(SE2->E2_NATUREZ) $ ALLTRIM(GetMv("CE_NATLIB")) .AND. _lGeraSZD

			If RecLock("SZD",.t.)
				SZD->ZD_FILIAL  := xFilial("SZD")
				SZD->ZD_NUM     := SE2->E2_NUM
				SZD->ZD_SERIE   := SE2->E2_PREFIXO
				SZD->ZD_FORNECE := SE2->E2_FORNECE
				SZD->ZD_LOJA    := SE2->E2_LOJA
				SZD->ZD_NREDUZ  := SE2->E2_NOMFOR
				SZD->ZD_DIVERG  := "6"
			// Adriao Guedes em 17/06/2014  chamado 296050---------------------------------------
			//SZD->ZD_VALOR   := SE2->E2_VALOR
				SZD->ZD_VALOR   := IIF(SE2->E2_MOEDA <> 1 ,SE2->E2_VLCRUZ,SE2->E2_VALOR)  // VERIFICA SE É MOEDA ESTRANGEIRA, PARA PEGAR O  VALOR EM REAIS
		    //-----------------------------------------------------------------------------------	
				SZD->ZD_SOLICIT := ALLTRIM(SubStr(CUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12
				SZD->ZD_DATA    := dDataBase
				SZD->ZD_DTVENC  := dDataBase             //MICHELE - 29/06/11
				SZD->ZD_USUAR   := ALLTRIM(SubStr(CUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12
				SZD->ZD_SOLUCAO := ltrim(SE2->E2_HIST)
				SZD->ZD_CRWCONF := SE2->E2_CRWCONF
				SZD->ZD_PARCELA := SE2->E2_PARCELA
				SZD->ZD_TIPO    := SE2->E2_TIPO
				SZD->ZD_A_CC    := SE2->E2_A_CC //Felipe - 10/07/13 - Grava CC
				If SE2->E2_A_RH = 'S' // Alex Borges 13/10/2014 - Chamado 301935
				  	SZD->ZD_A_GAPR  := GETMV("CE_GRPRH") 
				Else
					//Alex Borges - 10/12/15 - Chamado 336501
					cCCCorp   := Alltrim(GETMV("CE_CCCORPO"))
					cFornCorp := Alltrim(GETMV("CE_BBRASIL"))
					cNatCorp  := Alltrim(GETMV("CE_NATCORP"))
					
					If Alltrim(SE2->E2_A_CC) $ cCCCorp .AND. Alltrim(SE2->E2_FORNECE) $ cFornCorp .AND. Alltrim(SE2->E2_NATUREZ) $ cNatCorp
						SZD->ZD_A_GAPR := Alltrim(GETMV("CE_GRPCORP"))
					Else
						SZD->ZD_A_GAPR  := U_GetGrpAp("",SE2->E2_A_CC,"") //Felipe - 07/07/13 - Grupo de Aprovacao
					EndIf
				EndIf
				SZD->ZD_VENCREA := SE2->E2_VENCREA  //  RICARDO LIMA - 19/05/15
				SZD->(MsUnlock())

				//Felipe - 07/07/13 - Envio do WF
				//Felipe - 23/05/14 - Retirada do envio do WF na inclusao
				//If _lContAlc .AND. Alltrim(_cGrpSX6) <> Alltrim(SZD->ZD_A_GAPR)
				//	If _lEnvSoli //Felipe - 10/09/13 - Se habilitado o envio para solicitante
				//		U_ALUCOM46(1)
				//	Else
				//		//Felipe - 17/09/13 - Parametro que indica que o processo ainda nao foi criado para evitar error.log
				//		U_COM46APR(1,"01",,,,,.F.) //Envia WF direto ao aprovador
				//	EndIf
				//EndIf
				
			Endif
			
			If RecLock("SE2",.F.)
				SE2->E2_DIVERG  := "S"
				SE2->(MsUnlock())
			Endif
			
			MsgInfo("Foi gerada uma divergência." , "Divergência" )

			dbSelectArea(AreaAnte)
		
		EndIf
		
	Endif
	
	If ALLTRIM(SE2->E2_TIPO) ='PR' .AND. SE2->E2_ORIGEM ='SIGAEIC' .AND. EMPTY(SE2->E2_A_PREIC)
		If RecLock("SE2",.F.)
			SE2->E2_A_PREIC  := SW6->W6_HAWB
			SE2->E2_ORIGEM   := 'FINA050'
			SE2->(MsUnlock())
		Endif
	Endif
	
	If SE2->E2_CRWNF == "S"  // GERA PA AUTOMATICO
		
		cCRWPrefixo := SE2->E2_PREFIXO
		cCRWNum     := SE2->E2_NUM
		cCRWPARCELA := SE2->E2_PARCELA
		cCRWFornece := SE2->E2_FORNECE
		cCRWNomfor  := SE2->E2_NOMFOR
		cCRWVENCTO  := SE2->E2_VENCTO
		cCRWVENCREA := SE2->E2_VENCREA
		// Ricardo Lima - 01/10/14
		cCRWVALOR   := SE2->E2_VALOR
		// 
		cCRWNATUREZ := SE2->E2_NATUREZ
		cCRWLOJA    := SE2->E2_LOJA
		cCRWHIST    := SE2->E2_HIST
		cCRWSALDO   := SE2->E2_VALOR
		cCRWMOEDA   := SE2->E2_MOEDA
		cCRWRATEIO  := SE2->E2_RATEIO
		cCRWVLCRUZ  := SE2->E2_VLCRUZ
		cCRWOCORREN := SE2->E2_OCORREN
		cCRWFLUXO   := SE2->E2_FLUXO
		cCRWDESDOBR := SE2->E2_DESDOBR
		cCRWLGA     := SE2->E2_USERLGA
		cCRWLGI     := SE2->E2_USERLGI
		
		DbSelectArea("SE2")
		DbSetOrder(1)
		DbGoTop()
		If DbSeek(xFilial("SE2")+cCRWPREFIXO+cCRWNUM+cCRWPARCELA+"PA "+cCRWFORNECE+cCRWLOJA)
			ALERT("Ja existe PA. Favor verificar.")
		Else
			If RecLock("SE2",.t.)
				SE2->E2_FILIAL  := xFilial("SE2")
				SE2->E2_PREFIXO := cCRWPREFIXO
				SE2->E2_NUM     := cCRWNUM     
				SE2->E2_FORNECE := cCRWFORNECE
				SE2->E2_NOMFOR  := cCRWNOMFOR
				SE2->E2_VENCTO  := cCRWVENCTO
				SE2->E2_VENCREA := cCRWVENCREA
				SE2->E2_VALOR   := cCRWVALOR
				SE2->E2_TIPO    := "PA"
				SE2->E2_NATUREZ := cCRWNATUREZ
				SE2->E2_LOJA    := cCRWLOJA
				SE2->E2_DATAENT := DDATABASE
				SE2->E2_EMISSAO := DDATABASE
				SE2->E2_EMIS1   := DDATABASE
				SE2->E2_HIST    := cCRWHIST
				SE2->E2_LA      := "N"
				SE2->E2_SALDO   := cCRWVALOR
				SE2->E2_VENCORI := DDATABASE
				SE2->E2_MOEDA   := cCRWMOEDA
				SE2->E2_RATEIO  := cCRWRATEIO
				SE2->E2_VLCRUZ  := cCRWVLCRUZ
				SE2->E2_OCORREN := cCRWOCORREN
				SE2->E2_ORIGEM  := "FINA050"
				SE2->E2_FLUXO   := cCRWFLUXO
				SE2->E2_DESDOBR := cCRWDESDOBR
				SE2->E2_USERLGA := cCRWLGA
				SE2->E2_USERLGI := cCRWLGI
				SE2->E2_DIVERG  := "N"
  			    MsUnlock()      
			Endif
			ALERT("Foi gerada uma PA.")   

			//=====================
			//Cristiane 30/09/2011
			//=====================
			If RecLock("SE5",.t.)
				E5_FILIAL  := xFilial("SE5")  
				E5_DATA    := DDATABASE
				E5_TIPO    := "PA"         
				E5_VALOR   := cCRWVALOR  
				E5_NATUREZ := cCRWNATUREZ  
				E5_BANCO   := "000"
				E5_AGENCIA := "00000"    
				E5_CONTA   := "0000000000"  
				E5_RECPAG  := "P" 
				E5_BENF    := cCRWNOMFOR
				E5_TIPODOC := "PA"  // RICARDO LIMA - 30/11/15
				E5_MOTBX   := "NOR" // RICARDO LIMA - 30/11/15
				E5_VLMOED2 := cCRWVALOR
				E5_PREFIXO := cCRWPREFIXO
				E5_NUMERO  := cCRWNUM
				E5_CLIFOR  := cCRWFORNECE    
				E5_LOJA    := cCRWLOJA   
				E5_DTDIGIT := DDATABASE
				E5_DTDISPO := DDATABASE
				MsUnlock()
			Endif   
		Endif
	Endif
Endif

/*----------------------------------------------------------------------------------*
 * Incluido por Alberto - 11/11/2009 -Chamado 180104(Integracao EIC X FINAN.X CONT. *
 *                       Gerar divergencia para os titulos gerados pelo SIGAEIC     *
 *----------------------------------------------------------------------------------*/
If Altera
	
	If ALLTRIM(SE2->E2_TIPO) ='PR' .AND. SE2->E2_ORIGEM ='SIGAEIC' .AND. EMPTY(SE2->E2_A_PREIC)
		If RecLock("SE2",.F.)
			SE2->E2_A_PREIC  := SW6->W6_HAWB
			SE2->E2_ORIGEM   := 'FINA050'
			SE2->(MsUnlock())
		Endif
	Endif

	//Verifica se valor foi alterado
	//Felipe - 26/01/12 - Nao Gerar divergencia para os titulos PA com prefixo EIC ou IMP 
	If M->E2_VALOR <> SE2->E2_VALOR  .AND. _lGeraSZD
		
		DbSelectArea("SZD")
		DbSetOrder(3)
		If DbSeek(xFilial("SZD") + M->E2_NUM + M->E2_PREFIXO + M->E2_PARCELA + M->E2_TIPO + M->E2_FORNECE + M->E2_LOJA)
			RecLock("SZD",.f.)
			SZD->ZD_DIVERG  := "3"
			SZD->ZD_LIBERA  := Space(01)
			SZD->ZD_LIBFIN  := Space(01)
			SZD->ZD_USULIBF := ""
			SZD->ZD_USULIB  := ""
			SZD->ZD_VENCREA := M->E2_VENCREA  //  RICARDO LIMA - 19/05/15
			If Alltrim(SE2->E2_A_CC) <> Alltrim(M->E2_A_CC)
				RecLock("SZD",.F.)
				SZD->ZD_A_CC   := M->E2_A_CC //Felipe - 10/07/13 - Grava CC
				If SE2->E2_A_RH = 'S' // Alex Borges 13/10/2014 - Chamado 301935
				  	SZD->ZD_A_GAPR  := GETMV("CE_GRPRH") 
				Else
					//Alex Borges - 10/12/15 - Chamado 336501
					cCCCorp   := Alltrim(GETMV("CE_CCCORPO"))
					cFornCorp := Alltrim(GETMV("CE_BBRASIL"))
					cNatCorp  := Alltrim(GETMV("CE_NATCORP"))
					
					If Alltrim(M->E2_A_CC) $ cCCCorp .AND. Alltrim(M->E2_FORNECE) $ cFornCorp .AND. Alltrim(M->E2_NATUREZ) $ cNatCorp
						SZD->ZD_A_GAPR := Alltrim(GETMV("CE_GRPCORP"))
					Else
						SZD->ZD_A_GAPR  := U_GetGrpAp("",M->E2_A_CC,"") //Felipe - 07/07/13 - Grupo de Aprovacao
					EndIf
					
				EndIf
				//SZD->ZD_A_GAPR := U_GetGrpAp("",M->E2_A_CC,"") //Felipe - 10/07/13 - Grupo de Aprovacao
				SZD->(MsUnlock())
			EndIf
			SZD->(MsUnlock())
			
			//Felipe - 07/07/13 - Envio do WF
			If _lContAlc .AND. Alltrim(_cGrpSX6) <> Alltrim(SZD->ZD_A_GAPR)
				If _lEnvSoli .OR. _lEnvComp  //Felipe - 10/09/13 - Se habilitado o envio para solicitante ou comprador
					U_ALUCOM46(2)
				Else
					If !Empty(SZD->ZD_A_WFID)
						U_COM44ENC( "100003" , SZD->ZD_A_WFID) //Encerra o processo
					EndIf
					//Felipe - 17/09/13 - Parametro que indica que o processo ainda nao foi criado para evitar error.log
					U_COM46APR(2,"01",,,,,.F.) //Envia WF direto ao aprovador
				EndIf
			EndIf

		Else
		
			RecLock("SZD",.T.)
			SZD->ZD_FILIAL  := xFilial("SZD")
			SZD->ZD_NUM     := M->E2_NUM
			SZD->ZD_SERIE   := M->E2_PREFIXO
			SZD->ZD_FORNECE := M->E2_FORNECE
			SZD->ZD_LOJA    := M->E2_LOJA
			SZD->ZD_NREDUZ  := M->E2_NOMFOR
			SZD->ZD_DIVERG  := "3"
			SZD->ZD_DTVENC  := M->E2_EMISSAO   //MICHELE - 29/06/11
			SZD->ZD_PARCELA := M->E2_PARCELA
			SZD->ZD_TIPO    := "S"
			SZD->ZD_A_CC    := M->E2_A_CC //Felipe - 10/07/13 - Grava CC
			If M->E2_A_RH = 'S' // Alex Borges 13/10/2014 - Chamado 301935
			  	SZD->ZD_A_GAPR  := GETMV("CE_GRPRH") 
			Else
				//Alex Borges - 10/12/15 - Chamado 336501
				cCCCorp   := Alltrim(GETMV("CE_CCCORPO"))
				cFornCorp := Alltrim(GETMV("CE_BBRASIL"))
				cNatCorp  := Alltrim(GETMV("CE_NATCORP"))
					
				If Alltrim(M->E2_A_CC) $ cCCCorp .AND. Alltrim(M->E2_FORNECE) $ cFornCorp .AND. Alltrim(M->E2_NATUREZ) $ cNatCorp
					SZD->ZD_A_GAPR := Alltrim(GETMV("CE_GRPCORP"))
				Else
					SZD->ZD_A_GAPR  := U_GetGrpAp("",M->E2_A_CC,"") //Felipe - 07/07/13 - Grupo de Aprovacao
				EndIf
				
			EndIf
			//SZD->ZD_A_GAPR  := U_GetGrpAp("",M->E2_A_CC,"") //Felipe - 10/07/13 - Grupo de Aprovacao			
			SZD->(MsUnlock())
			
			//Felipe - 07/07/13 - Envio do WF
			If _lContAlc .AND. Alltrim(_cGrpSX6) <> Alltrim(SZD->ZD_A_GAPR)			
				If _lEnvSoli .OR. _lEnvComp  //Felipe - 10/09/13 - Se habilitado o envio para solicitante ou comprador
					U_ALUCOM46(1)
				Else
					//Felipe - 17/09/13 - Parametro que indica que o processo ainda nao foi criado para evitar error.log
					U_COM46APR(1,"01",,,,,.F.) //Envia WF direto ao aprovador
				EndIf
			EndIf

		Endif
	
	Endif
	
	//Alterado por Fernando - 23/04/2010 - Chamado 193369
	//Felipe - 26/01/12 - Nao Gerar divergencia para os titulos PA com prefixo EIC ou IMP 
	If (SE2->E2_PREFIXO = 'EIC') .and. !ALLTRIM(SE2->E2_NATUREZ) $ ALLTRIM(GetMv("CE_NATLIB")) .AND. _lGeraSZD

		DbSelectArea('SZD')
		DbSetOrder(3)
		If ! DbSeek(xFilial('SZD')+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA) // Katia (JMJ) 15/12/2005
			RecLock("SZD",.t.)
			SZD->ZD_FILIAL  := xFilial("SZD")
			SZD->ZD_NUM     := SE2->E2_NUM
			SZD->ZD_SERIE   := SE2->E2_PREFIXO
			SZD->ZD_FORNECE := SE2->E2_FORNECE
			SZD->ZD_LOJA    := SE2->E2_LOJA
			SZD->ZD_NREDUZ  := SE2->E2_NOMFOR
			SZD->ZD_DIVERG  := "6"
			If _cHist <> NIL
				SZD->ZD_SOLUCAO := _cHist  // Variavel public criada no alufin17
			Endif
			//         SZD->ZD_SOLUCAO := SE2->E2_HIST   //Ativar logo apos resolucao do chamado 78703 na Average(projeto EIC x FIN X CONT
			//Esse campo esta ficando desabilitado para que o usuario possa entrar na solucao de
			//divergencia e preencher o historico completo. Pelo EIC esse historico fica truncado
			SZD->ZD_PARCELA := SE2->E2_PARCELA
			// Adriao Guedes em 17/06/2014  chamado 296050---------------------------------------
			//SZD->ZD_VALOR   := SE2->E2_VALOR
				SZD->ZD_VALOR   := IIF(SE2->E2_MOEDA <> 1 ,SE2->E2_VLCRUZ,SE2->E2_VALOR)  // VERIFICA SE É MOEDA ESTRANGEIRA, PARA PEGAR O  VALOR EM REAIS
		    //-----------------------------------------------------------------------------------
			SZD->ZD_DATA    := M->E2_EMISSAO       //Manter...
			SZD->ZD_DTVENC  := SE2->E2_EMISSAO     //MICHELE - 29/06/11
			SZD->ZD_SOLICIT := ALLTRIM(Substr(cUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12
			SZD->ZD_USUAR   := ALLTRIM(SubStr(CUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12			
			SZD->ZD_CRWCONF := SE2->E2_CRWCONF
			SZD->ZD_TIPO    := SE2->E2_TIPO
			SZD->ZD_A_CC    := SE2->E2_A_CC //Felipe - 10/07/13 - Grava CC
			If SE2->E2_A_RH = 'S' // Alex Borges 13/10/2014 - Chamado 301935
			  	SZD->ZD_A_GAPR  := GETMV("CE_GRPRH") 
			Else
				//Alex Borges - 10/12/15 - Chamado 336501
				cCCCorp   := Alltrim(GETMV("CE_CCCORPO"))
				cFornCorp := Alltrim(GETMV("CE_BBRASIL"))
				cNatCorp  := Alltrim(GETMV("CE_NATCORP"))
					
				If Alltrim(SE2->E2_A_CC) $ cCCCorp .AND. Alltrim(SE2->E2_FORNECE) $ cFornCorp .AND. Alltrim(SE2->E2_NATUREZ) $ cNatCorp
					SZD->ZD_A_GAPR := Alltrim(GETMV("CE_GRPCORP"))
				Else
					SZD->ZD_A_GAPR  := U_GetGrpAp("",SE2->E2_A_CC,"") //Felipe - 07/07/13 - Grupo de Aprovacao
				EndIf
				
			EndIf
			//SZD->ZD_A_GAPR  := U_GetGrpAp("",SE2->E2_A_CC,"") //Felipe - 07/07/13 - Grupo de Aprovacao			
			SZD->ZD_VENCREA := SE2->E2_VENCREA  //  RICARDO LIMA - 19/05/15
			SZD->(MsUnlock())

			//Felipe - 07/07/13 - Envio do WF
			If _lContAlc .AND. Alltrim(_cGrpSX6) <> Alltrim(SZD->ZD_A_GAPR)			
				If _lEnvSoli .OR. _lEnvComp  //Felipe - 10/09/13 - Se habilitado o envio para solicitante ou comprador
					U_ALUCOM46(1)
				Else
					//Felipe - 17/09/13 - Parametro que indica que o processo ainda nao foi criado para evitar error.log
					U_COM46APR(1,"01",,,,,.F.) //Envia WF direto ao aprovador
				EndIf				
			EndIf

			Reclock("SE2",.f.)
			SE2->E2_DIVERG := "S"
			SE2->(MsUnlock())

			ALERT("Foi gerada uma divergencia.")

		Else

			RecLock("SZD",.f.)
			SZD->ZD_DIVERG  := "6"
		// Adriao Guedes em 17/06/2014  chamado 296050---------------------------------------
		//SZD->ZD_VALOR   := SE2->E2_VALOR
			SZD->ZD_VALOR   := IIF(SE2->E2_MOEDA <> 1 ,SE2->E2_VLCRUZ,SE2->E2_VALOR)  // VERIFICA SE É MOEDA ESTRANGEIRA, PARA PEGAR O  VALOR EM REAIS
		//-----------------------------------------------------------------------------------
			SZD->ZD_LIBERA  := Space(01)
			SZD->ZD_LIBFIN  := Space(01)
			SZD->ZD_USULIBF := ""
			SZD->ZD_USULIB  := ""
			SZD->ZD_VENCREA := M->E2_VENCREA  //  RICARDO LIMA - 19/05/15
			If Alltrim(SE2->E2_A_CC) <> Alltrim(M->E2_A_CC)
				RecLock("SZD",.F.)
				SZD->ZD_A_CC   := M->E2_A_CC //Felipe - 10/07/13 - Grava CC
				If M->E2_A_RH = 'S' // Alex Borges 13/10/2014 - Chamado 301935
				  	SZD->ZD_A_GAPR  := GETMV("CE_GRPRH") 
				Else
					//Alex Borges - 10/12/15 - Chamado 336501
					cCCCorp   := Alltrim(GETMV("CE_CCCORPO"))
					cFornCorp := Alltrim(GETMV("CE_BBRASIL"))
					cNatCorp  := Alltrim(GETMV("CE_NATCORP"))
					
					If Alltrim(M->E2_A_CC) $ cCCCorp .AND. Alltrim(M->E2_FORNECE) $ cFornCorp .AND. Alltrim(M->E2_NATUREZ) $ cNatCorp
						SZD->ZD_A_GAPR := Alltrim(GETMV("CE_GRPCORP"))
					Else
						SZD->ZD_A_GAPR  := U_GetGrpAp("",M->E2_A_CC,"") //Felipe - 07/07/13 - Grupo de Aprovacao
					EndIf
				
				EndIf
				//SZD->ZD_A_GAPR := U_GetGrpAp("",M->E2_A_CC,"") //Felipe - 10/07/13 - Grupo de Aprovacao
				SZD->(MsUnlock())
			EndIf			
			SZD->(MsUnlock())
			
			//Felipe - 07/07/13 - Envio do WF
			If _lContAlc .AND. Alltrim(_cGrpSX6) <> Alltrim(SZD->ZD_A_GAPR)			
				If _lEnvSoli .OR. _lEnvComp  //Felipe - 10/09/13 - Se habilitado o envio para solicitante ou comprador
					U_ALUCOM46(2)
				Else
					If !Empty(SZD->ZD_A_WFID)
						U_COM44ENC( "100003" , SZD->ZD_A_WFID) //Encerra o processo
					EndIf
					//Felipe - 17/09/13 - Parametro que indica que o processo ainda nao foi criado para evitar error.log
					U_COM46APR(2,"01",,,,,.F.) //Envia WF direto ao aprovador
				EndIf				
			EndIf
			
			Reclock("SE2",.f.)
			SE2->E2_DIVERG := "S"
			SE2->(MsUnlock())
			
			ALERT("Foi gerada uma divergencia.")
			
		Endif
	Endif
Endif

//Alterado por Fernando - 30/06/2010 - Chamado 199366
If SE2->E2_TIPO = 'PA' .AND. SE2->E2_PREFIXO = 'EIC' .and. ALLTRIM(SE2->E2_NATUREZ) $ ALLTRIM(GetMv("CE_NATLIB"))
	If RecLock("SE2",.F.)
		SE2->E2_ORIGEM := 'FINA050'
		MsUnlock()
	Endif
Endif

//Alterado por Allan Bonfim - 06/07/2010 - Chamado 200009
If Alltrim(SE2->E2_TIPO) == 'PA' .AND. SE2->E2_PREFIXO $ 'EIC/IMP'
	_cEICPrefixo := SE2->E2_PREFIXO
	_cEICNum     := SE2->E2_NUM
	_cEICPARCELA := SE2->E2_PARCELA
	_cEICTipo    := GetMv("CE_TIPOPA")
	_cEICFornece := SE2->E2_FORNECE
	_cEICNomfor  := SE2->E2_NOMFOR
	_cEICVENCTO  := SE2->E2_VENCTO
	_cEICVENCREA := SE2->E2_VENCREA
	_nEICVALOR   := SE2->E2_VALOR
	_cEICNATUREZ := SE2->E2_NATUREZ
	_cEICLOJA    := SE2->E2_LOJA
	_cEICHIST    := ALLTRIM(SE2->E2_HIST)
	_nEICSALDO   := SE2->E2_VALOR
	_cEICMOEDA   := SE2->E2_MOEDA
	_cEICRATEIO  := SE2->E2_RATEIO
	_nEICVLCRUZ  := SE2->E2_VLCRUZ
	_cEICOCORREN := SE2->E2_OCORREN
	_cEICFLUXO   := SE2->E2_FLUXO
	_cEICDESDOBR := SE2->E2_DESDOBR
	_cEICLGA     := SE2->E2_USERLGA
	_cEICLGI     := SE2->E2_USERLGI
	_cEICCc      := Alltrim(SE2->E2_A_CC)
	
	DbSelectArea("SE2")
	DbSetOrder(6)
	DbGoTop()
	If DbSeek(xFilial("SE2")+_cEICFORNECE+_cEICLOJA+_cEICPREFIXO+_cEICNUM+_cEICPARCELA+_cEICTipo)
		ALERT("Ja existe titulo -"+ALLTRIM(GetMv("CE_TIPOPA"))+"- para este adiantamento -PA-. Favor verificar.")
	Else
		If RecLock("SE2",.t.)            
			E2_FILIAL  := xFilial("SE2")
			E2_PREFIXO := _cEICPREFIXO
			E2_NUM     := _cEICNUM
			E2_PARCELA := _cEICPARCELA
			E2_FORNECE := _cEICFORNECE
			E2_LOJA    := _cEICLOJA
			E2_NOMFOR  := _cEICNOMFOR
			E2_VENCTO  := _cEICVENCTO
			E2_VENCREA := _cEICVENCREA
			E2_VALOR   := _nEICVALOR
			E2_TIPO    := _cEICTipo
			E2_NATUREZ := _cEICNATUREZ
			E2_EMISSAO := DDATABASE
			E2_EMIS1   := DDATABASE
			E2_HIST    := _cEICHIST
			E2_LA      := "N"
			E2_SALDO   := _nEICVALOR
			E2_VENCORI := DDATABASE
			E2_MOEDA   := _cEICMOEDA
			E2_RATEIO  := _cEICRATEIO
			E2_VLCRUZ  := _nEICVLCRUZ
			E2_OCORREN := _cEICOCORREN
			E2_ORIGEM  := "FINA050"
			E2_FLUXO   := _cEICFLUXO
			E2_DESDOBR := _cEICDESDOBR
			E2_USERLGA := _cEICLGA
			E2_USERLGI := _cEICLGI
			E2_DIVERG  := "S" //Felipe - 26/01/12 - Titulo tipo XXX gerado pela inclusao de uma PA prefixo EIC ou IMP deve ter divergencia
			E2_A_CC    := _cEICCc
			SE2->(MsUnlock())
		Endif
		MsgInfo("Foi gerado um Titulo -" + ALLTRIM(GetMv("CE_TIPOPA")) + "-, com divergência, para pagamento ao despachante.")

		//Cristiane 30/09/2011
		If RecLock("SE5",.t.)
			  E5_FILIAL  := xFilial("SE5")  
              E5_DATA    := DDATABASE
			  E5_TIPO    := _cEICTipo  //"PA"  // Ricardo Lima - 29/09/15         
  			  E5_VALOR   := _nEICVALOR  
 			  E5_NATUREZ := _cEICNATUREZ
 			  E5_BANCO   := "000"
			  E5_AGENCIA := "00000"    
			  E5_CONTA   := "0000000000"  
		      E5_RECPAG  := "P" 
		      E5_BENF    := _cEICNOMFOR
		      E5_TIPODOC := "VL"
		      E5_VLMOED2 := _nEICVALOR
	          E5_PREFIXO := _cEICPREFIXO
     		  E5_NUMERO  := _cEICNUM  
     		  E5_PARCELA := _cEICPARCELA
			  E5_CLIFOR  := _cEICFORNECE
  			  E5_LOJA    := _cEICLOJA
  			  E5_DTDIGIT := DDATABASE
   			  E5_DTDISPO := DDATABASE
			  MsUnlock()
        Endif     

		//Felipe - 26/01/12 - Titulo tipo XXX gerado pela inclusao de uma PA prefixo EIC ou IMP deve ter divergencia
		If RecLock("SZD",.t.)
			SZD->ZD_FILIAL  := xFilial("SZD")
			SZD->ZD_NUM     := _cEICNUM
			SZD->ZD_SERIE   := _cEICPREFIXO
			SZD->ZD_FORNECE := _cEICFORNECE
			SZD->ZD_LOJA    := _cEICLOJA
			SZD->ZD_NREDUZ  := _cEICNOMFOR
			SZD->ZD_DIVERG  := "6"
			If _cHist <> NIL
				SZD->ZD_SOLUCAO := _cHist  // Variavel public criada no alufin17 
				SZD->ZD_USUAR   := ALLTRIM(SubStr(CUSERNAME,1,25)) //Alex Borges 11/08/2015 - Chamado 328540
			Endif
			SZD->ZD_PARCELA := _cEICPARCELA
			SZD->ZD_VALOR   := _nEICVALOR
			SZD->ZD_DATA	:= dDataBase 
			SZD->ZD_DTVENC  := DDATABASE
			SZD->ZD_SOLICIT := ALLTRIM(Substr(cUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12			
			SZD->ZD_TIPO    := _cEICTipo
			SZD->ZD_A_CC    := _cEICCc //Felipe - 10/07/13 - Grava CC
			SZD->ZD_A_GAPR  := U_GetGrpAp("",_cEICCc,"") //Felipe - 07/07/13 - Grupo de Aprovacao			
			SZD->ZD_VENCREA := _cEICVENCREA  //  RICARDO LIMA - 19/05/15
			MsUnlock()
			
			//Felipe - 07/07/13 - Envio do WF
			If _lContAlc .AND. Alltrim(_cGrpSX6) <> Alltrim(SZD->ZD_A_GAPR)			
				If _lEnvSoli .OR. _lEnvComp  //Felipe - 10/09/13 - Se habilitado o envio para solicitante ou comprador
					U_ALUCOM46(1)
				Else
					//Felipe - 17/09/13 - Parametro que indica que o processo ainda nao foi criado para evitar error.log
					U_COM46APR(1,"01",,,,,.F.) //Envia WF direto ao aprovador
				EndIf				
			EndIf
			
		Endif

	Endif
EndIf

//Fim alteracao Alberto - 11/11/2009 - Chamado 180104(Integracao EIC X FINAN.X CONT.

DbSelectArea("SZD")
RestArea(_aAreaSZD)

DbSelectArea("SE2")
RestArea(_aAreaSE2)

DbSelectArea("SEF")
RestArea(_aAreaSEF)

RestArea(_aArea)

//Allan Bonfim 13/04/10
If Substr(ALLTRIM(FUNNAME()),1,5)$"EICDI"
	If aCores==NIL
		aCores:={}
	EndIf
EndIf

// Ricardo Lima - 05/09/14
if cEmpAnt $ "01|03"

 // Ricardo Lima - 25/06/14 - Chamado: 299519 
 If Altera .OR. Inclui
  DbSelectArea("SA2")
  DbSetOrder(1)
  if DbSeek(xFilial("SA2") + M->E2_FORNECE + M->E2_LOJA )
   RecLock("SE2",.F.)  
    SE2->E2_A_BCFOR := SA2->A2_BANCO 
    SE2->E2_A_AGFOR := SA2->A2_AGENCIA
    SE2->E2_A_CTFOR := SA2->A2_NUMCON
   MsUnlock() 
  ENDIF
 endif
 // Fim - Chamado: 299519

endif

//RICARDO LIMA - 06/08/2015
If Inclui .OR. ( Alltrim(FUNNAME()) == "FI400GERPA" .AND. (Inclui .OR. Altera ) ) //Felipe - 19/04/16 - Chamado 345284 - Chama relatorio tb via EIC
	If M->E2_PREFIXO = "EIC"
		If MsgYesNo("Deseja Imprimir o Adiantamento de Numerario ?" ,"AVISO")
			U_ALUFIN42(.T.,"",M->E2_TIPO,"","","")
		EndIf
	EndIf
EndIf

Return()
