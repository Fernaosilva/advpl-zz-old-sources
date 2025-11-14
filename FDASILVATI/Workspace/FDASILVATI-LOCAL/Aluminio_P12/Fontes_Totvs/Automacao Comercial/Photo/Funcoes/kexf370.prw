/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³KEXF370    ³ Autor ³ Fernando Machima      ³ Data ³ 13/12/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Borra la fila del vuelto en el SE5 y actualiza los archivos  ³ ±± 
±±³          ³ SE8 y SA6                                                    ³ ±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 											        ³ ±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Chamada  ³ Ponto de entrada(KEXF670)  							        ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function KEXF370()

Local aArea    := GetArea()
Local aAreaSL1 := SL1->(GetArea())
Local aAreaSL2 := SL2->(GetArea())
Local aAreaSE5 := SE5->(GetArea())
Local aAreaSF2 := SF2->(GetArea())
Local aAreaSE1 := SE1->(GetArea())
Local _aEnvelo := {}       //Contem o numero dos envelopes da venda
Local nX                   //Variavel do loop
Local _lRet    := .F.     //Determina se encontrou os titulos a receber com o numero do envelope
Local _lEncontrou  := .F. //Determina se encontrou os registros no Mov. Bancario
Local lTemSinal   := .F.  //Determina se o envelope selecionado tem sinal
Local cPrefSinal  := ""   //Prefixo do titulo gerado pelo recebimento do sinal
Local cNumSinal   := ""   //Numero do titulo gerado pelo recebimento do sinal

//
// na exclusao de NF grava o campo F3_DTCANC se o registro no F3 existir
// sergio morilo, 23/08/01
/*Ja contemplado pelo padrao
dbSelectArea("SF3")
dbSetOrder(5)
dbSeek(xFilial("SF3") + SL1->L1_SERIE + SL1->L1_DOC)
If Found() .And. Empty(SF3->F3_DTCANC)
   RecLock("SF3",.F.)
   SF3->F3_DTCANC := dDataBase
   MSUnlock()
EndIf
*/

/*Ja contemplado pelo padrao
/*
If cPaisloc <> "BRA" 
  If SL1->L1_TROCO1 > 0 .Or. SL1->L1_TROCO2 > 0
   	 SL1->L1_TROCO3 > 0 .Or. SL1->L1_TROCO4 > 0
	 SL1->L1_TROCO5 > 0
	
	DbSelectArea("SE5")
	DbSetOrder(7)
	If DbSeek(xFilial("SE5")+SL1->L1_SERIE+SL1->L1_DOC)
		While !Eof() .And. (xFilial("SE5")+SL1->L1_SERIE+SL1->L1_DOC) == (SE5->E5_FILIAL+SE5->E5_PREFIXO+SE5->E5_NUMERO)
			   If SE5->E5_RECPAG == "P" .And. SE5->E5_TIPODOC == "VL" .And.;
			      SE5->E5_MOEDA == "TC"
			      AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALOR,"+")
			      RecLock("SE5",.F.)
			      dbDelete()
			      MsUnLock()
			   Endif   
			   DbSkip()
		EndDo
	EndIf
  EndIf
Endif
*/

cNumNota := SL1->L1_DOC                    
cSerNota := SL1->L1_SERIE
	
dbSelectArea("SF2")
dbSetOrder(1)
If	dbSeek(xFilial("SF2")+cNumNota+cSerNota)

	While !Eof() 	.and. xFilial("SF2") == SF2->F2_FILIAL .and.;
				  	cNumNota == SF2->F2_DOC .and.;
				  	cSerNota == SF2->F2_SERIE 
	
		dbSelectArea("SE3")
		dbSetOrder(1)
		If dbSeek(xFilial("SE3")+cSerNota+cNumNota)
			
			If !Empty(SE3->E3_DATA)
				Help( " ",1,"A140COMIS")
			Else
				RecLock("SE3",.F.,.T.)
				dbDelete()			
				MsUnlock()
			EndIf
		Endif

		cNumNota := SF2->F2_NEXTDOC
				
		dbSelectArea("SF2")
		dbskip()
		
    Enddo
	dbCommitAll()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restitui o saldo da Nota de Credito gerada pelo sinal para permitir que seja utilizada novamente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetMV("MV_IMFISC") == "C" .And. !Empty(SL1->L1_DOC)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Busca os titulos do sinal pelo n. do envelope porque nao tem a referencia destes titulos na venda³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   _aEnvelo  := {}
   dbSelectArea( "SL2" )
   dbSetOrder(1)
   dbSeek( xFilial("SL2")+SL1->L1_NUM )
   While !Eof( ) .and. xFilial("SL2") == SL2->L2_FILIAL .And. SL2->L2_NUM == SL1->L1_NUM
      If !Empty(SL2->L2_ENVELO)
         lTemSinal  := .F.
         If Ascan(_aEnvelo,SL2->L2_ENVELO) > 0
            DbSkip()
            Loop
         EndIf
         PA1->(DbSetOrder(1))
         If PA1->(DbSeek(xFilial("PA1")+SL2->L2_ENVELO+SL2->L2_CLIENV+SL2->L2_LOJENV))
            lTemSinal  := PA1->PA1_SINAL > 0   
         EndIf
         If lTemSinal
            Aadd(_aEnvelo,SL2->L2_ENVELO)
         EndIf   
      EndIf
      
      DbSkip()   
   End

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Busca as notas de credito(sinal) com os dados do titulo gerado pelo recebimento do sinal³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
   For nX := 1 to Len(_aEnvelo)
      DbSelectArea("SE1")           
      DbOrderNickName("KEXSE13")      
      If DbSeek(xFilial("SE1")+_aEnvelo[nX])        
         cPrefSinal  := SE1->E1_PREFIXO   
         cNumSinal   := SE1->E1_NUM
         _lRet       := .F.
         DbSetOrder(2)
         DbSeek(xFilial("SE1")+SL1->L1_CLIENTE+SL1->L1_LOJA+cPrefSinal+cNumSinal)            
         While !Eof() .And. xFilial("SE1")+SL1->L1_CLIENTE+SL1->L1_LOJA+cPrefSinal+cNumSinal == ;
             SE1->E1_FILIAL+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM .And. !_lRet  
                   
            If SE1->E1_TIPO != "NCC" .Or. SE1->E1_SALDO > 0
               DbSkip()
               Loop
            EndIf

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³Atualiza o saldo da Nota de Credito do sinal para permitir nova compensacao³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
            RecLock("SE1",.F.)
            SE1->E1_SALDO   := SE1->E1_VALOR
            SE1->E1_STATUS  := "A"
            MsUnlock()                  
         
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³Exclui o registro da NCC no Mov. Bancario gerado pela compensacao   ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
            _lEncontrou  := .F.
            DbSelectArea("SE5")
            DbSetOrder(7)
            DbSeek(xFilial("SE5")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+"NCC"+SE1->E1_CLIENTE+SE1->E1_LOJA)         
            While !Eof() .And. xFilial("SE5")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+"NCC"+SE1->E1_CLIENTE+SE1->E1_LOJA == ;
               SE5->E5_FILIAL+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA .And. !_lEncontrou
            
               If SE5->E5_RECPAG != "R" .Or. SE5->E5_MOTBX != "CMP"
                  DbSkip()
                  Loop
               EndIf
            
               RecLock("SE5",.F.)
               DbDelete()
               MsUnLock()
            
               _lEncontrou  := .T.   
            End
         
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³Exclui o registro da CR no Mov. Bancario gerado pela compensacao    ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
            _lEncontrou  := .F.
            DbSelectArea("SE5")
            DbSetOrder(7)
            DbSeek(xFilial("SE5")+SL1->L1_SERIE+SL1->L1_DOC)         
            While !Eof() .And. xFilial("SE5")+SL1->L1_SERIE+SL1->L1_DOC == SE5->E5_FILIAL+SE5->E5_PREFIXO+SE5->E5_NUMERO ;
               .And. !_lEncontrou

               If SE5->E5_CLIFOR+SE5->E5_LOJA != SL1->L1_CLIENTE+SL1->L1_LOJA
                  DbSkip()
                  Loop
               EndIf
            
               If AllTrim(SE5->E5_TIPO) != "CR" .Or. SE5->E5_RECPAG != "R" .Or. SE5->E5_MOTBX != "CMP"
                  DbSkip()
                  Loop
               EndIf
            
               RecLock("SE5",.F.)
               DbDelete()
               MsUnLock()
            
               _lEncontrou  := .T.   
            End
         
            _lRet  := .T.
         End
      EndIf   
   Next nX   
EndIf

RestArea(aAreaSL1)
RestArea(aAreaSL2)
RestArea(aAreaSE5)
RestArea(aAreaSE1)
RestArea(aAreaSF2)
RestArea(aArea)
	
Return (.T.)