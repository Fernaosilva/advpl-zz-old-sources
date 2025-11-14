#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ SF1100E	³ Autor ³ Nilza 				³ Data ³ 10.03.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada que exclui divergencias da NF de entrada. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake. 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCOM													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	    ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³Chamado³ Motivo da Alteracao					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Serafini   ³30/07/99³ Na CRW ja tinha o arquivo SZ1, mudei para SZD   ³±±
±±³ Pedro (CPS)³21/12/99³ Alterado Ordem de pesquisa SZD para Ordem (2)   ³±±
±±³ Bianchi    ³17/04/03³ Limpar campos referentes a nota de conhecimento ³±±
±±³            ³        ³ de frete no SF2. Estes campos foraqm gravados   ³±±
±±³            ³        ³ pelo ponto de entrada GQREENTR.                 ³±±
±±³ Luiz Cesar ³19/10/07³ Exclusao de Etiquetas no CB0                    ³±±
±±³ Katia      ³10/08/10³ Exclusao do Titulo TSA                          ³±±
±±³ Katia      ³11/08/10³ Tratamento só Manaus para exclusao TSA          ³±±
±±³ Alberto    ³17/03/11³ Limpar campos referentes as etiquetas da tabela ³±±
±±³            ³        ³ PAH(Projeto PIA)                                ³±±
±±³ Alberto    ³08/04/11³ Alteracao do status da etiqueta do PIA.         ³±±
±±³ Alberto    ³29/04/13³ Chamado 264820-Alterar status etiqueta do PIA   ³±±
±±³            ³        ³ quando se tratar de um faturamento de emergencia³±±
±±³ Alberto    ³02/05/13³ Chamado 264820-Alterar status etiqueta do PIA   ³±±
±±³            ³        ³ qdo se tratar de um faturamento em contingencia ³±±
±±³ Alberto    ³07/05/13³ Chamado 264820-Permitir a atualizacao do status ³±±
±±³            ³        ³ da etiqueta do PIA, qdo a nota excluida for     ³±±
±±³            ³        ³ referente a uma etiqueta faturada em emergencia.³±±
±±³ Alberto    ³23/05/13³ Chamado 264820-Atualizacao do status qdo for    ³±±
±±³            ³        ³ exclusao de uma nota faturada em contingencia.  ³±±
±±³ Alberto    ³27/05/13³ Chamado 264820-Atualizacao do status qdo for    ³±±
±±³            ³        ³ exclusao de uma nota faturada em emergencia.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³09/07/13³275364 ³ PROJETO A009/13 SEA                     ³±±
±±³            ³		³       ³- Envia WF ao solicitante, comprador e   ³±±
±±³            ³		³       ³ aprovador informando a exclusao da NF   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³10/09/13³279428 ³Verifica parametros p/ enviar emails de  ³±±
±±³			   ³        ³       ³aviso a solicitante, comprador e aprova- ³±±
±±³			   ³        ³       ³dor							          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³02/10/13³280605 ³Excluir movimentacao interna gerada no   ³±±
±±³			   ³        ³       ³recebimento do xml para finalizar        ³±±
±±³			   ³        ³       ³processo de emergencia do PIA.Atualizacao³±±
±±³			   ³        ³       ³status etiqueta PAH.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³10/10/13³280605 ³Atualizar o status na exclusao da nota   ³±±
±±³			   ³        ³       ³de contingencia.                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³29/06/14³296131 ³Projeto A026/13. Otimização do fluxo     ³±±
±±³            ³        ³       ³de divergencias. Se houve divergencia de ³±±
±±³            ³        ³       ³valores e gerou NDF, exclui o título NDF.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³05/08/14³301189 ³incluido if na busca do titulo evitando  ³±±
±±³            ³        ³       ³travamento na rotina de exclusão de nota.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Sf1100e()        // incluido pelo assistente de conversao do AP6 IDE em 05/11/02

SetPrvt("AREAANTE,")

Private _aArea	  := _aAreaSF2  :={}
Private	_cDoc	  := Space(6)
Private	_cSerie   := space(3)
Private _lContAlc := GetNewPar("CE_CONTALC",.T.)
Private _lEnvSoli := GetNewPar("CE_PARWF03",.T.)
Private _lEnvComp := GetNewPar("CE_PARWF04",.T.)
Private _lEnvApro := GetNewPar("CE_PARWF05",.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva Areas de Trabalho                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_aArea  	:= GetArea ()
_aAreaSF2 	:= SF2 -> (GetArea ())

dbSelectArea("SZD")
dbSetOrder(2)
dbSeek(xFilial("SZD")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
Do While SZD->ZD_NUM	 == SF1->F1_DOC     .and. ;
	SZD->ZD_SERIE	 == SF1->F1_SERIE   .and. ;
	SZD->ZD_FORNECE == SF1->F1_FORNECE .and. ;
	SZD->ZD_LOJA	 == SF1->F1_LOJA
	
	//Felipe - 09/07/13 - Envia WF
	If _lContAlc
		If _lEnvSoli .OR. ( !Empty(SZD->ZD_PEDIDO) .AND. _lEnvComp ) //Felipe - 10/09/13 - Se habilitado o envio para solicitante ou comprador
			U_ALUCOM46(3)
		ElseIf _lEnvApro //Felipe - 10/09/13 - Se habilitado o envio para aprovador
			U_COM44ENC( "100003" , SZD->ZD_A_WFID) //Encerra o processo
			U_COM46APR(3)
		ElseIf !Empty(SZD->ZD_A_WFID)
			U_COM44ENC( "100003" , SZD->ZD_A_WFID) //Encerra o processo
		EndIf
	EndIf
	
	//Alex Borges - Chamado 296131 - 29/06/2014 
	// Verifica se existe um titulo NDF para excluir
	_ASE2EXCL := {}
	_aAreaSE2 := SE2->(GetArea())
	_aAreaSZD := SZD->(GetArea())
	DbSelectArea("SE2")
   	DbSetOrder(6)
   	DbSeek(xFilial("SE2")+ SZD->ZD_FORNECE + SZD->ZD_LOJA + SZD->ZD_PREFNDF + SZD->ZD_NUMNDF)
   	Do While ! SE2->(Eof()) .AND. SZD->ZD_FORNECE = SE2->E2_FORNECE .AND. SZD->ZD_LOJA = SE2->E2_LOJA .AND. SZD->ZD_PREFNDF = SE2->E2_PREFIXO .AND. SZD->ZD_NUMNDF = SE2->E2_NUM .AND. SZD->ZD_PARCNDF = SE2->E2_PARCELA 
   			If  SE2->E2_TIPO = 'NDF'	
	   			_aSE2Excl := {	{"E2_FILIAL" 	,xFilial("SE2")  	,Nil},;
								{"E2_PREFIXO" 	,SE2->E2_PREFIXO	,Nil},;	
								{"E2_NUM"	  	,SE2->E2_NUM 		,Nil},; 
	        			   		{"E2_PARCELA" 	,SE2->E2_PARCELA   	,Nil},;
	         			  		{"E2_TIPO"	  	,SE2->E2_TIPO      	,Nil},;
	        			   		{"E2_FORNECE" 	,SE2->E2_FORNECE	,Nil},;
	         			  		{"E2_LOJA"	  	,SE2->E2_LOJA      	,Nil}}
     		EndIf
     		SE2->(dbSkip())
   		Enddo
	lMsErroAuto := .F.
	If Len(_aSE2Excl) >0
		// Exclui o titulo NDF
		MSExecAuto({|x,y,z| Fina050(x,y,z)},_aSE2Excl,,5) //Exclusao
	EndIf
	RestArea (_aAreaSE2)
	RestArea (_aAreaSZD)
	If lMsErroAuto
		MostraErro()
	Else
		If RecLock("SZD",.f.,.t.)
			SZD->(dbDelete())
			SZD->(MsUnlock())
		Endif
	EndIf
	SZD->(dbSkip())
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa os campos no SF2 referentes a Nota de Conhecimento³
//³de Frete. Estes campos foram gravados pelo ponto de     ³
//³entrada GQREENTR.                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF2")		// Notas Fiscais de Saida
dbSetOrder(1)			// Doc,Serie,Cliente,Loja
For _nI := 1 to 5
	_cDoc	:= &("SF1->F1_SCDOCF"+AllTrim(Str(_nI)))
	_cSerie := &("SF1->F1_SCSERF"+AllTrim(Str(_nI)))
	If !Empty(_cDoc)
		dbSelectArea("SF2")
		dbSeek(xFilial("SF2")+_cDoc+_cSerie)
		If Found()
			RecLock("SF2",.F.)
			Replace F2_SCDOCFR With Space(6)
			Replace F2_SCSERFR With Space(3)
			Replace F2_SCFORFR With Space(6)
			Replace F2_SCLOJFR With Space(2)
			MsUnLock()
		EndIf
	EndIf
Next

/*
Luiz Cesar - 19/10/2007 - exclusao de etiquetas sem enderecamento
*/

if !ISTELNET()
	_aRecCB0 := {}
	CB0->(DbSetOrder(6))
	_cxFilial := xFilial("CB0")
	If CB0->(DbSeek(_cxFilial+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
		
		dbSelectArea("CB0")
		dbsetorder(6)
		While !eof() .and. CB0->CB0_FILIAL  = _cxFilial ;
			.and. CB0->CB0_NFENT   = SF1->F1_DOC ;
			.and. CB0->CB0_SERIEE  = SF1->F1_SERIE ;
			.and. CB0->CB0_FORNEC = SF1->F1_FORNECE ;
			.and. CB0->CB0_LOJAFO  = SF1->F1_LOJA
			
			aadd(_aRecCB0 ,Recno())
			CB0->(dbskip())
		end
		
		For I:= 1 to Len(_aRecCB0)
			Go _aRecCB0[I]
			if Reclock("CB0",.F.)
				CB0->(dbdelete())
				MsUnlock()
			endif
		Next
		
	EndIf
endif

*-----------------------------------------------------*
* Katia (JMJ) - 10/08/10 Excluir títulos TSA          *
* Katia (JMJ) - 11/08/10 Tratamento somente Manaus    *
*-----------------------------------------------------*

If Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL) == '0101'
	
	_cCodSUF  := GetMV("CE_CODSUF")
	_cTpTSA   := GetMV("CE_TPTSA")
	
	If SF1->F1_TIPO = 'N' .and. Alltrim(SF1->F1_ESPECIE) $ _cTpTSA .and. SF1->F1_EST <> 'AM'
		
		dbSelectArea("SE2")
		dbSetOrder(6)
		if dbSeek(xFilial("SE2")+_cCodSuf+'PRO'+SF1->F1_DOC) // Ricardo Lima - 05/08/14 | incluido "if" na busca evitando travamento da exclusao de nota.
		
		 If RecLock("SE2",.f.)
			Delete
			MsUnlock()
		 Endif
		endif
	Endif
	
Endif
*-----------------------------------------------------*

*---------------------------------------------------------*
* Alberto -17/03/11- Limpar etiquetas referentes ao projeto PIA *
*---------------------------------------------------------*
If SF1->F1_TIPO ='B'
	_cOperLog := GetAdvFVal("SA1","A1_A_OPER",XFILIAL("SA1")+SF1->F1_FORNECE+SF1->F1_LOJA,1,"")
	If !empty(_cOperLog)
		Dbselectarea("PAH")
		Dbsetorder(4)
		Dbseek(xfilial("PAH")+SF1->F1_DOC+SF1->F1_SERIE)
		If found()
			_aEtiqPAH := {}
			_cProduto := PAH->PAH_A_PROD
			_cProcesso:= PAH->PAH_A_PRFT
			While !eof() .and. PAH->PAH_FILIAL+PAH_A_NFRT+PAH_A_SRRT  == XFILIAL("PAH")+SF1->F1_DOC+SF1->F1_SERIE
				//Alberto - 07/05/13-Permitir a atualizacao da etiqueta que foi gerada em emergencia
				If PAH->PAH_A_ST <> 'F' .OR. PAH->PAH_A_CONT ='EME'
					aadd(_aEtiqPAH ,PAH->PAH_A_ETIQ)
				Endif
				Dbskip()
			Enddo
			For I:= 1 to Len(_aEtiqPAH)
				Dbsetorder(1)
				If Dbseek(xfilial("PAH")+_aEtiqPAH[I])
					If RecLock("PAH",.f.)
						//		  	       PAH->PAH_A_ST     := "T"
						If PAH_A_CONT='EME' .AND. PAH_A_NFFT<>' '  //Alberto - 27/05/13-Se o faturadamento foi gerado em emergencia o status deve retornar para 'M'
							PAH->PAH_A_ST     := "M"
						Elseif PAH_A_ST ='C' //Alberto - 10/10/13- Atualizacao status etiqueta em contingencia
								PAH->PAH_A_ST     := "E" //Alberto - 08/04/11- Alteracao do status da etiqueta
								PAH->PAH_A_PRFT   := " "
								PAH->PAH_A_CONT   := " "
								PAH->PAH_A_SRCT   := " "
								PAH->PAH_A_NFCT   := " "
								PAH->PAH_A_DTCT   := CTOD("  /  /  ")
                        Else
								PAH->PAH_A_ST     := "E" //Alberto - 08/04/11- Alteracao do status da etiqueta
								PAH->PAH_A_PRFT   := " "
		                        If PAH_A_NFFT = " "  .AND. PAH_A_CONT='EME' //Alberto - 02/10/13 - Atualizacao status etiqueta em emergencia
									PAH->PAH_A_CONT  := " "
		                        Endif 		   
						Endif
						PAH->PAH_A_DTRT   := CTOD("  /  /  ")
						PAH->PAH_A_NFRT   := " "
						PAH->PAH_A_SRRT   := " "
						MsUnlock()
					Endif
				Endif
			Next
			//Alberto - 02/10/13- Excluir a movimentacao interna gerada quando da inclusao do xml para encerrar o processo de emergencia do PIA
			DbSelectArea("SD3")
			DBOrderNickName("D3ORIGEM")
			_cOrigem := XFILIAL("SD3")+SF1->F1_DOC+SUBSTR(SF1->F1_SERIE,1,1)+_cProcesso
			If DbSeek(xFilial("SD3") + _cOrigem)
				While !eof() .and. D3_FILIAL+D3_ORIGEM = XFILIAL("SD3")+_cOrigem
					
					If SD3->D3_ESTORNO = "S"
						dbskip()
						Loop
					Endif
					
					aVetor:= {{"D3_FILIAL"     ,SD3->(xFilial("SD3")),nil},;
					{"D3_DOC"        ,SD3->D3_DOC ,nil},;
					{"D3_COD"        ,SD3->D3_COD ,nil},;
					{"INDEX"         ,2   	    	,nil}}
					
					lMsErroAuto := .F.
					//				aVetor:={ {"D3_ORIGEM",_cOpD1,NIL}}
					MsgRun("Transferencia de Armazem",,{|| MSExecAuto({|x,y| Mata240(x,y)},aVetor,5) })
					Dbskip()
				Enddo
			Endif
		Endif
		
	Endif
Endif
*---------------------------------------------------------*

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura Areas de Trabalho                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RestArea (_aAreaSF2)
RestArea (_aArea)

Return
