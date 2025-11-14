#INCLUDE "APVT100.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'TOPCONN.CH'
      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ CRC090   ³ Autor ³ Ricardo               ³ Data ³ 12/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Exclusao de Nota Fiscais de Saida, a qual vai gerar um mo- ³±±
±±³          ³ vimento de requisicao com localizacao e outro de devolucao ³±±
±±³          ³ sem localizacao, forcando o operador a redistribuir poste- ³±±
±±³          ³ riormente. Ao final ira limpar as informacoes das etiquetas³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³PARAMETROS³ MV_CCTMDEV - TM para devolucao                             ³±±
±±³          ³ MV_CCTMSUC - TM para requisicao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Anderson      ³12062008³ Cabecalhos e identacao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto   ³31/03/11³ Validar se a nota ref.ao operador logistico  ³±±
±±³               ³        ³ pode ser excluida, verificando se existe     ³±±
±±³               ³        ³ etiquetas associadas a nota na tabela PAH.   ³±±
±±³               ³        ³ Revisao projeto PIA.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto   ³04/05/11³ Nao permitir a exclusao se a nota foi gerada ³±±
±±³               ³        ³ pela rotina do PIA(ALUFAT62)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe         ³19/07/11³ Exclui os registros na tabela PAB      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto   ³28/05/13³ Chamado 271322-Nao permitir a exclusao qdo   ³±±
±±³               ³        ³ for uma nota faturada para a KMC             ³±±
±±³               ³        ³ indevidamanete pela rotina de faturamento    ³±±
±±³               ³        ³ do PIA.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto   ³30/08/13³ Chamado 278380-Projeto A019/13-Operacao      ³±±
±±³               ³        ³ triangular eletronica.Exclui a nota ref.     ³±±
±±³               ³        ³ a  operacao triangular atraves do campo      ³±±
±±³               ³        ³ F2_A_DOCTRI e F2_A_SERTRI                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto   ³05/12/13³ Chamado 278380-Atualiza etiquetas op.triang. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³13/03/14³ Chamado 293918. Controle de cancelamento de  ³±±
±±³               ³        ³ Nota Fiscal  	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³02/12/14³ Projeto A010/14 - Chamado: 310632   		  ³±±
±±³               ³        ³ Limpa o campo CB0_A_SEMB que se refere a se- ³±±
±±³               ³        ³ quencia de embarque no CB0 na exclusao da NF ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³09/02/15³ Chamado 314868. Nao deixa excluir a NF de    ³±±
±±³               ³        ³ processo de deposito fechado.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³24/03/16³ Chamado 343949. Limpar a etiqueta no arquivo ³±±
±±³               ³        ³ DETI+Empr+Fil.CDX.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³07/06/16³ Chamado 353494. ajuste para caso nenhuma     ³±±
±±³               ³        ³ Doca esteja em uso.                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³16/12/16³ Chamado 354665. Ajuste quando a exclusao da  ³±±
±±³               ³        ³ NF onde exclui a Ordem de Embarque           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Edson Novaes   ³03/05/18³ Chamado 378740. Ajuste quando a exclusao da  ³±±
±±³               ³        ³ NF para voltar a exibir a Ordem de Embarque  ³±±
±±³               ³        ³ na tela de Monitor de Embarque               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function CRC090()

Private cNumNF
Private cSerie
Private lMsErroAuto := .F.
Private lMSHelpAuto := .t.
Private nOrdEmb		:= 0

CB0->(dbOrderNickName("CB0NFSAI"))

While .T.
	VTClear()
	cNumNF := Space(9)
	cSerie := Space(3)
	@ 0,0  vtSay "Exclusao NF"
	@ 1,0  vtSay "Nota"
	@ 2,0  vtGet cNumNF pict "@!" valid vldNumNF()
	@ 3,0  vtSay "Serie"
	@ 4,0  vtGet cSerie pict "@!" valid vldSerie()
	VtRead
	If vtLastKey() == 27
		Exit
	Endif
EndDo

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ VldNumNF ³ Autor ³ Ricardo               ³ Data ³ 12/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Efetua validacoes no numero da NF a ser eliminada          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Anderson      ³12062008³ Cabecalhos e identacao                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function vldNumNF()

If Empty(cNumNF)
	Return .F.
Endif

dbSelectArea("SF2")
SF2->(dbSetOrder(1))
If ! SF2->(dbSeek(xFilial("SF2")+cNumNF))
	VtAlert("Nota nao encontrada","Aviso",.T.,4000)
	vtKeyBoard(chr(20))
	Return .F.
Endif

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ VldSerie ³ Autor ³ Ricardo               ³ Data ³ 12/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Validacao da Serie da Nota Fiscal a ser eliminada          ³±±
±±³          ³ Caso esteja correta chama rotina de exclusao da NF         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Anderson      ³12062008³ Cabecalhos e identacao                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function vldSerie()

dbSelectArea("SF2")
SF2->(dbSetOrder(1))
If ! SF2->(dbSeek(xFilial("SF2")+cNumNF+cSerie))
	VtAlert("Nota nao encontrada","Aviso",.T.,4000)
	vtKeyBoard(chr(20))
	Return .F.
Endif

If SF2->F2_EMISSAO # DDATABASE
   VtAlert("DataBase difere da Data de Emissao da Nota, Verifique !!!","Aviso",.T.,4000)
   VtKeyBoard(chr(20))
   Return .F.
Endif

If !VtYesNo("Confirma exclusao da nota "+cNumNf+'-'+cSerie+" ?","Confirmacao",.t.)
	Return .T.
Endif

// Alex Borges - 09/02/15 - Chamado 314868
// Executa o Ponto de entrada da Validação da Nota fiscal de Saida
If !ExecBlock("MS520VLD")
	Return .F.
EndIf

VtMsg("Aguarde...")
lMsErroAuto:= .f.

// Alexandre - InnTecNet - 30/01/2008
// A Funcao desta alteracao tem a finalidade de verificar se existe movimento de estoque pelo ACD nos arquivos PB5 e PB6
*-------------------------------------------*
* Alterado por Cristiane em 12/08/08        *
*-------------------------------------------*

IF (SM0->M0_CODIGO+SM0->M0_CODFIL <> "0901")
    _lExclui :=.t.

    BeginTran()

	//Felipe - 19/07/2011 - Valida se ha etiquetas na tabela PAB e se os registros podem ser deletados
	If _lExclui .AND. SM0->M0_CODIGO + SM0->M0_CODFIL == "0101"
		dbSelectArea("PAB")
		dbSetOrder(3)
		If dbSeek( xFilial("PAB") + SF2->F2_CLIENTE + SF2->F2_LOJA + SF2->F2_SERIE + SF2->F2_DOC )
			While PAB->(!Eof()) .AND. PAB->PAB_FILIAL + PAB->PAB_A_ARM + PAB->PAB_A_SERO + PAB->PAB_A_NFOR == xFilial("PAB") + SF2->F2_CLIENTE + ;
				SF2->F2_LOJA + SF2->F2_SERIE + SF2->F2_DOC
				If AllTrim(PAB->PAB_A_ST) <> "T"
					Vtalert("Esta nota nao pode ser excluida, por existir movimentacao de estoque no deposito externo - PAB","CRC090")
	                _lExclui :=.f.
	                Exit
				EndIf
				PAB->(dbSkip())
			End
		EndIf
	EndIf

	dbSelectArea("PB5")
	dbSetOrder(2)
	dbSeek(xFilial("PB5")+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_DOC+SF2->F2_SERIE)
	While !Eof() .And. (PB5->PB5_CODONS+PB5->PB5_NFORI+PB5->PB5_SERORI) == (SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_DOC+SF2->F2_SERIE)

		If AllTrim(PB5->PB5_STATUS) <> "T"
			If Alltrim(PB5->PB5_STATUS) <> "D"
				Vtalert("Esta nota nao pode ser excluida, por existir movimentacao de estoque no on site","CRC090")
                _lExclui :=.f.
			EndIf
		EndIf

		dbSelectArea("PB6")
		dbSetOrder(1)
		dbSeek(xFilial("PB6")+PB5->PB5_CODONS+PB5->PB5_CODETI+PB5->PB5_CODPRO )

		If !Eof()

			If AllTrim(PB6->PB6_ORIGEM) == "W"
				Vtalert("Esta nota nao pode ser excluida, por existir movimentacao de estoque no on site", "CRC090")
                _lExclui := .F.
			EndIf

			If AllTrim(PB6->PB6_DESTIN) == "W"
				Vtalert("Esta nota nao pode ser excluida, por existir movimentacao de estoque no on site", "CRC090")
			    _lExclui := .F.
			EndIf
		EndIf

		dbSelectArea("PB5")
		dbSkip()

	Enddo

    If _lExclui
		dbSelectArea("PB5")
		dbSetOrder(2)
		dbSeek(xFilial("PB5")+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_DOC+SF2->F2_SERIE)

		While !Eof() .And. (PB5->PB5_CODONS+PB5->PB5_NFORI+PB5->PB5_SERORI) == (SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_DOC+SF2->F2_SERIE)
			RecLock("PB5",.F.)
	        _cSeek:=(xFilial("PB6")+SF2->F2_DOC+PB5->PB5_CODONS+PB5->PB5_CODETI+PB5_CODPRO)
    	    delete
			MsUnLock()
			dbSkip()
    	    dbSelectArea("PB6")
        	dbSetOrder(2)
	        While dbSeek(_cSeek)
					RecLock("PB6", .F.)
        	        delete
		    	    MsUnLock()
		        	dbSkip()
	        Enddo
			DbSelectArea("PB5")
		Enddo
    Endif

	*--------------------------------------------------*
	* Alterado por Alberto em 31/03/11                 *
	* Se o cliente for um operador loigistico verifica *
	* se nao existem etiquetas utilizadas na tabela PAH*
	*--------------------------------------------------*
	If SF2->F2_TIPO ='N' .and. _lExclui
		_cOperLog := GetAdvFVal("SA1","A1_A_OPER",XFILIAL("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA,1,"")
		IF !empty(_cOperLog)

			dbSelectArea("PAH")
			dbSetOrder(2)
			dbSeek(xFilial("PAH")+SF2->F2_DOC+SF2->F2_SERIE)
            _cEtiq:=" "
			While !Eof() .And. (PAH->PAH_FILIAL+PAH->PAH_A_NFOR+PAH->PAH_A_SERO) == (XFILIAL("PAH")+SF2->F2_DOC+SF2->F2_SERIE)

				If !EMPTY(PAH->PAH_A_NFRT) .OR. !EMPTY(PAH->PAH_A_NFFT)
                    _cEtiq += ALLTRIM(PAH->PAH_A_ETIQ)+";"
	                _lExclui := .F.
				EndIf

				dbSkip()
			End
    	    If !empty(_cEtiq)
				Vtalert("Esta nota nao pode ser excluida, porque as etiquetas "+_cEtiq+" ja retornaram do operador logistico","CRC090")
            Else
                //Alberto - 28/05/13- chamado 271322-Nao permitir a exclusao qdo a nota foi gerada pela rotina do PIA (ALUFAT62)
				dbSelectArea("PAH")
				dbSetOrder(5)
				If dbSeek(xFilial("PAH")+SF2->F2_DOC+SF2->F2_SERIE)
					Vtalert("Nota nao pode ser excluida, pois foi gerada pelo PIA.Utilizar o programa de exclusao de nota do PIA no faturamento.","CRC090")
                	_lExclui := .F.
                Else
					dbSelectArea("PAH")
					dbSetOrder(2)
					dbSeek(xFilial("PAH")+SF2->F2_DOC+SF2->F2_SERIE)

					While !Eof() .And. (PAH->PAH_FILIAL+PAH->PAH_A_NFOR+PAH->PAH_A_SERO) == (XFILIAL("PAH")+SF2->F2_DOC+SF2->F2_SERIE)
						RecLock("PAH", .F.)
			        	DBDelete()
						MsUnLock()
						dbSkip()
					End
	            Endif
		    Endif
        Else //Alberto - 04/05/11- Nao permite a exclusao se a nota foi gerada pela rotina do PIA(ALUFAT62)
			dbSelectArea("PAH")
			dbSetOrder(5)
			If dbSeek(xFilial("PAH")+SF2->F2_DOC+SF2->F2_SERIE)
				Vtalert("Nota nao pode ser excluida, pois foi gerada pelo PIA.Utilizar o programa de exclusao de nota do PIA no faturamento.","CRC090")
                _lExclui :=.f.
            Endif
    	Endif
	Endif

	//Felipe - 19/07/2011 - Exclui os registros na tabela PAB
	If _lExclui .AND. SM0->M0_CODIGO + SM0->M0_CODFIL == "0101"
		dbSelectArea("PAB")
		dbSetOrder(3)
		If dbSeek( xFilial("PAB") + SF2->F2_CLIENTE + SF2->F2_LOJA + SF2->F2_SERIE + SF2->F2_DOC )
			While PAB->(!Eof()) .AND. PAB->PAB_FILIAL + PAB->PAB_A_ARM + PAB->PAB_A_SERO + PAB->PAB_A_NFOR == xFilial("PAB") + SF2->F2_CLIENTE + ;
				SF2->F2_LOJA + SF2->F2_SERIE + SF2->F2_DOC
				PAB->(Reclock("PAB",.F.))
				PAB->(dbDelete())
				PAB->(Msunlock())
				PAB->(dbSkip())
			Enddo
		EndIf
	EndIf

	// Alex Borges  - Chamado 293918
    If _lExclui
		If !ExcluiNF()
			_lExclui := .F.
		EndIf
    Endif

   	If _lExclui
		EndTran()
	Else
		DisarmTransaction()
		MsUnlockAll()
	EndIf

Else
    //// Alex Borges  - Chamado 293918
    BeginTran()
   	If !ExcluiNF()
		DisarmTransaction()
		MsUnlockAll()
	Else
		EndTran()
	EndIf

Endif

If lMsErroAuto
	VTDispFile(NomeAutoLog())
EndIf

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ExcluiNF   ³ Autor ³ Ricardo             ³ Data ³ 12/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclui NF de saida                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaACD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe     ³08/06/06³ Foi substituida a rotina MATA520 pela MATA521,  ³±±
±±³            ³        ³ pois nao funcionava mais apos migracao Release 3³±±
±±³ Felipe     ³21/07/06³ So efetua a exclusao se a rotina de validacao   ³±±
±±³            ³        ³ retornar .T.                                    ³±±
±±³ Katia (JMJ)³16/10/06³ Retirado toda a parte de implementacao dos      ³±±
±±³            ³        ³ vetores aRegSd2,aRegSE1, aRegSE2                ³±±
±±³            ³        ³ pois a funcao MaDelNfs() ja carrega os vetores. ³±±
±±³            ³        ³ Sendo assim o PE MSD2520, era executado duas    ³±±
±±³            ³        ³ vezes                                           ³±±
±±³ Luiz Cesar ³24/04/07³ Documentado flags que sao passados por parametro³±±
±±³            ³        ³ na funcao MaDelNFS, e o parametro pedido em     ³±±
±±³            ³        ³ carteira modificado para .T., pois o estorno da ³±±
±±³            ³        ³ liberacao nao estava sendo executado            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ExcluiNF()

Local aRegSD2 := {}
Local aRegSE1 := {}
Local aRegSE2 := {}
Local _lMostraCTB := .F. 	// Mostra Lancamento Contabil
Local _lAglCTB    := .F. 	// Aglutina Lancamento Contabil
Local _lContab    := .T. 	// Contabilizacao Online
Local _lCarteira  := .T. 	// Retornar Pedido de Venda para Carteira
							// (Se indicar .F. a opcao seria apto a faturar, retornando registros no SC9 e SDC
							// e desta forma gerando empenho para o produto movimentado.
//Alberto - 30/08/13-Chamado  278380-Projeto operacao triangular
Local _cDocTri    := " "    //Nota operacao triangula
Local _cSerTri    := " "    //Serie operacao triangula
Local lRet        := .T.    // Alex Borges Chamado 293918

If !EMPTY(SF2->F2_A_DOCTRI)
   _cDocTri := SF2->F2_A_DOCTRI
   _cSerTri := SF2->F2_A_SERTRI
Endif


If MaCanDelF2("SF2",SF2->(RecNo()),@aRegSD2,@aRegSE1,@aRegSE2)
	// Estorna o documento de saida
	SF2->(MaDelNFS(aRegSD2,aRegSE1,aRegSE2,_lMostraCTB,_lAglCTB,_lContab,_lCarteira))

 	// Alex Borges Chamado 293918
 	SF2->(dbSetOrder(1))
	IF SF2->(dbSeek(xFilial("SF2")+cNumNF+cSerie))
	    VtAlert("Erro no estorno da NF: "+cvaltochar(cNumNF)+" da Serie "+cvaltochar(cSerie)+" verifique.","Aviso",.T.,4000)
		vtKeyBoard(chr(20))
		lRet := .F.
	Endif

	dbSelectArea("SD2")
	SD2->(dbSetOrder(12))
	IF SD2->(dbSeek(xFilial("SD2")+cNumNF+cSerie))
	   	VtAlert("Erro no estorno da NF: "+cvaltochar(cNumNF)+" da Serie "+cvaltochar(cSerie)+" verifique.","Aviso",.T.,4000)
	   	vtKeyBoard(chr(20))
		lRet := .F.
	Endif

	If lRet
		// ATUALIZA CB0
		AtuCb0(cNumNF,cSerie)
	EndIf

    //Alberto - 30/08/13-Chamado  278380-Projeto operacao triangular
    If !Empty(_cDocTri)
		aRegSD2 := {}
		aRegSE1 := {}
		aRegSE2 := {}
		dbSelectArea("SF2")
		SF2->(dbSetOrder(1))
		If SF2->(dbSeek(xFilial("SF2")+_cDocTri+_cSerTri))
			If MaCanDelF2("SF2",SF2->(RecNo()),@aRegSD2,@aRegSE1,@aRegSE2)
				// Estorna o documento de saida
				SF2->(MaDelNFS(aRegSD2,aRegSE1,aRegSE2,_lMostraCTB,_lAglCTB,_lContab,_lCarteira))
				//Alex Borges Chamado 293918
				SF2->(dbSetOrder(1))
				IF SF2->(dbSeek(xFilial("SF2")+_cDocTri+_cSerTri))
					VtAlert("Erro no estorno da NF Triangular: "+cvaltochar(cNumNF)+" da Serie "+cvaltochar(cSerie)+" verifique.","Aviso",.T.,4000)
					vtKeyBoard(chr(20))
					lRet := .F.
				Endif
				SD2->(dbSetOrder(12))
				IF SD2->(dbSeek(xFilial("SD2")+_cDocTri+_cSerTri))
				   	VtAlert("Erro no estorno da NF Triangular: "+cvaltochar(cNumNF)+" da Serie "+cvaltochar(cSerie)+" verifique.","Aviso",.T.,4000)
				   	vtKeyBoard(chr(20))
					lRet := .F.
				EndIf

                // Chamado 357671
				If lRet
					// ATUALIZA CB0
					AtuCb0(_cDocTri, _cSerTri)
				EndIf
			ELSE
				VtAlert("Falha na exclusao da Nota","Aviso",.T.,4000)
				vtKeyBoard(chr(20))
				lRet := .F.
    	    Endif
	    Endif
	Endif
ELSE
	VtAlert("Falha na exclusao da Nota","Aviso",.T.,4000)
	vtKeyBoard(chr(20))
	lRet := .F.
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ AtuCB0     ³ Autor ³ Ricardo             ³ Data ³ 12/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Limpa os dados da nota nas etiquetas do CB0                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Anderson      ³12062008³ Cabecalhos e identacao                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³16/12/16³ Chamado 354665. Ajuste quando a exclusao da  ³±±
±±³               ³        ³ NF onde exclui a Ordem de Embarque           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function AtuCb0(cNota, cSerie)

LOCAL cQuery := ""

cQuery := ""
cQuery += " UPDATE " + RetSQLName("CB0")
cQuery += " SET "
cQuery += "     CB0_NFSAI  = '" + SPACE(09) + "', "
cQuery += "     CB0_SERIES = '" + SPACE(03) + "', "
cQuery += "     CB0_CLI    = '" + SPACE(06) + "', "
cQuery += "     CB0_LOJACL = '" + SPACE(02) + "', "
cQuery += "     CB0_A_SEMB = 0 "
cQuery += " WHERE "
cQuery += "     CB0_FILIAL = '" + xFilial("CB0") + "'"
cQuery += " AND CB0_NFSAI  = '" + cNota + "'"
cQuery += " AND CB0_SERIES = '" + cSerie + "'"
cQuery += " AND D_E_L_E_T_ = ' ' "

If TCSQLExec( cQuery ) != 0
	VTAlert("Falha na atualizacao das etiquetas" + TCSQLERROR(), "Aviso", .T., 4000 )
Else
	TCSqlExec( "COMMIT" )

	//Andre (MRC) 04/10/16
	//	Chamado..: 354665
	//	Projeto..: A003/15 Carteira de Pedido
	//	Descric..: Liberando Ordem de Embarque para novo carregamento
	dbSelectArea("ZZJ")
	dbSetOrder( 6 )
	If dbSeek( xFilial("ZZJ") + cNota + cSerie )
		nOrdEmb := ZZJ->ZZJ_A_OE

		If RecLock("ZZJ", .F.)
			//Edson Novaes (MRC) 20/04/2018
			//	Chamado..: 378740
			//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
			//	Descric..: Ajuste para liberar informações dos itens das DT na tela de monitor de embarque, quando excluir a NF
			//ZZJ->ZZJ_A_NF	:= SPACE(09)
			//ZZJ->ZZJ_A_SER:= SPACE(03)
			ZZJ->ZZJ_A_NF	:= CriaVar("ZZJ_A_NF",.F.)
			ZZJ->ZZJ_A_SER	:= CriaVar("ZZJ_A_SER",.F.)
			ZZJ->ZZJ_PRFT	:= CriaVar("ZZJ_PRFT",.F.)
			ZZJ->ZZJ_QUJE	:= 0
			MsUnLock()
		Endif

		dbSelectArea("ZZC")
		dbSetOrder( 1 )
		If dbSeek( xFilial("ZZC") + Alltrim( STR( nOrdEmb ) ) )
			If RecLock("ZZC", .F.)
				ZZC->ZZC_A_DTEX := CTOD("  /  /  ")
				ZZC->ZZC_A_HREX	:= ""
				//Edson Novaes (MRC) 20/04/2018
				//	Chamado..: 378740
				//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
				//	Descric..: Ajuste para exibir a DT na tela de monitor de embarque, quando excluir a NF
				//ZZC->ZZC_A_STCA := "1"
				ZZC->ZZC_A_STCA := "0"
				MsUnLock()
			Endif
		Endif
	Endif

EndIf

dbSelectArea("CB0")
dbSetOrder( 1 )

RETURN