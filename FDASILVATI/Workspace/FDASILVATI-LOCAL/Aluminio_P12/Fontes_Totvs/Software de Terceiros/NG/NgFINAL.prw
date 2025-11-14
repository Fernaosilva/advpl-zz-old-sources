#INCLUDE "NGFINAL.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGFINAL   ³ Autor ³ Thiago Machado        ³ Data ³ 12/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa a Finalizacao da O.S.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cOS     - Numero da Ordem de Servico                       ³±±
±±³          ³ cPLANO  - Plano de Manutencao                              ³±±
±±³          ³ dINI    - Data Parada Inicio                               ³±±
±±³          ³ hINI    - Hora Parada Inicio.                              ³±±
±±³          ³ dFIM    - Data Parada Fim                                  ³±±
±±³          ³ hFIM    - Hora Parada Fim                                  ³±±
±±³          ³ nPOSCONT- Posicao do Contador                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGFIMOS(cOS,cPLANO,dPRINI,hPRINI,dPRFIM,hPRFIM,nPOSCONT,nPoscon2,cPadrao)

LOCAL dMIN := CtoD("31/12/35")
LOCAL hMIN := "23:59"
LOCAL dMAX := CtoD("  /  /  ")
LOCAL hMAX := "00:01"

LOCAL dMINP := CtoD("31/12/35")
LOCAL hMINP := "23:59"
LOCAL dMAXP := CtoD("  /  /  ")
LOCAL hMAXP := "00:01"

LOCAL nMDO := 0.00
LOCAL nTRO := 0.00
LOCAL nSUB := 0.00
LOCAL nAPO := 0.00
LOCAL nTER := 0.00

//cUSAINT := ALLTRIM(GetMV("MV_MNTUSA"))
cUSAINT1    := AllTrim(GETMv("MV_NGMNTPC"))
cUsaInt2    := AllTrim(GetMv("MV_NGMNTCM"))
cUsaInt3    := AllTrim(GetMv("MV_NGMNTES"))
cUsaInt := AllTrim(cUsaInt1 + cUsaInt2 + cUsaInt3)

cNGERROR := "  " 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica e inclui o parametro MV_NGRETOS                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SX6')
If !DbSeek(xFilial('SX6') + "MV_NGRETOS")
   RecLock('SX6',.T.)
   Replace x6_fil     with xFilial('SX6')
   Replace x6_var     with "MV_NGRETOS"
   Replace x6_tipo    with "N"
   Replace x6_descric with STR0001 //"Determina se ha retorno de O.S. automatica de produtos"
   Replace x6_desc1   with STR0002 //"0)Nao ha retorno, 1)Retorno via SD3"
   Replace x6_conteud with "0"
   MSUNLOCK()
Endif          

If Empty(cPadrao) .Or. cPadrao = Nil
   cPadrao := STR0003 //"Nao"
EndIf    

If cPlano = Nil   
   MsgStop("Plano e obrigatorio")
   Return .f.
ElseIF Empty(cPlano)  	         
   MsgStop("Plano e obrigatorio")
   Return .f.
EndIf   
   	
If cOs = NIL
   Help(" ",1,"NGMINFOS")  //"Nao foi informado a Ordem de Servico"
   Return .f.
ElseIf Empty(cOs)
       Help(" ",1,"NGMINFOS")  //"Nao foi informado a ordem de servico"
       Return .f.
Else
   DbSelectArea("STJ")
   DbSetOrder(1)
   If !DbSeek(xFilial("STJ")+cOs)   
      Help(" ",1,"NGMOSNEXI") //"Ordem de servico enexistente"
      Return .f.
   EndIf  
EndIf


If Len(cOs) > 6
   Help(" ",1,"NGMOSM6CAR") //"Ordem de servico mais 6 caracteres"
   Return .f.
ElseIf !Empty(cPlano)   
	If Len(cPlano) > 6
   	   Help(" ",1,"NGMPMM6CAR") //"Plano de manutencao com mais 6 caracteres"
   	   Return .f.
   	EndIf   
EndIf
      

If !Empty(cOs) .and. Empty(cPlano)
   Help(" ",1,"NGMOSSPLAN") //"Ordem de servico sem Plano"
   Return .f.
ElseIf Empty(cOs) .and. !Empty(cPlano)
   Help(" ",1,"NGMPLANSOS") //"Plano sem ordem de servico"
   Return .f.   
Else
   DbSelectArea("STJ")
   DbSetOrder(1)
   If !DbSeek(xFilial("STJ")+cOs+cPlano)
      MsgStop(STR0010+ cOs + STR0011+ cPlano + STR0012) //"Ordem de Servico "###" Plano "###" nao existem"
      Return .f.  
   Else
     If STJ->TJ_SITUACA != "L" .OR. STJ->TJ_TERMINO != "N"
        Help(" ",1,"NGMOSFIM") //"Ordem de servico ja finalizada"
        Return .f.
     EndIF       
   EndIf         
EndIf                          

cCalend := "   "
dbSelectArea("STF")
DbSetOrder(1)

If DbSeek(xFilial("STF") + STJ->TJ_CODBEM + STJ->TJ_SERVICO + Str(STJ->TJ_SEQUENC,3))
   cCALEND := STF->TF_CALENDA
   aDIAMAN := NG_H7(cCALEND)
Endif

//ÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o existe SD3 para esta OP e incrementa a OS        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("STL")
DbSetOrder(7)

If cUSAINT == 'SSS'
   dbSelectArea("SD3")
   DbSetOrder(1)
   cCOD := cOS+STR0014 //"OS001"

   DbSeek(xFilial("SD3") + cCOD)
   Do While !EOF() .AND. SD3->D3_FILIAL == xFilial("SD3") .and.;
            SD3->D3_OP     == cOS+STR0014 //"OS001"

      If SubStr(SD3->D3_COD,1,3) == "MOD"
         DbSkip()
         Loop
      Endif

      cNUMSEQ := SD3->D3_NUMSEQ
      cCODTER := Trim(GetMv("MV_PRODTER"))


      If GetMv("MV_NGRETOS") == 1           //Retorno Automatico Via SD3
         DbSelectArea("STL")
         If !DbSeek(xFIlial("STL") + cNUMSEQ)
            If Trim(sd3->d3_cod) == cCODTER
               cTipo := "T"
               hFIM  := Space(5)
               dFIM  := CtoD("  /  /  ")
               hINI  := Space(5)

               If !Empty(cCALEND)
                  nSem := If(DOW(sd3->d3_emissao)==1,7,DOW(sd3->d3_emissao)-1)
                  hINI := aDIAMAN[nSEM][01]
                  hFIM := ( HtoM(hINI) + (sd3->d3_quant * 60) )
                  dFIM := sd3->d3_emissao


                  Do while hFIM >= 1440
                     hFIM := hFIM - 1440
                     dFIM++
                  EndDo

                  hFIM := MtoH(hFIM)

               Endif

            Else
               cTipo := "P"
               hFIM  := Space(5)
               dFIM  := CtoD("  /  /  ")
               hINI  := Space(5)

               If !Empty(cCALEND)
                  nSem := If(DOW(sd3->d3_emissao)==1,7,DOW(sd3->d3_emissao)-1)
                  hINI := aDIAMAN[nSEM][01]
               Endif
            Endif


            RecLock("STL",.T.)
            stl->tl_filial   := xFilial("STL")
            stl->tl_ordem    := cOS
            stl->tl_plano    := cPLANO
            stl->tl_sequenc  := 1
            stl->tl_tarefa   := "0"
            stl->tl_tiporeg  := cTIPO
            stl->tl_codigo   := sd3->d3_cod
            stl->tl_quanrec  := 0
            stl->tl_quantid  := sd3->d3_quant
            stl->tl_unidade  := sd3->d3_um
            stl->tl_dtinici  := sd3->d3_emissao
            stl->tl_hoinici  := hINI
            stl->tl_dtfim    := dFIM
            stl->tl_hofim    := hFIM
            stl->tl_custo    := (SD3->D3_CUSTO1 * SD3->D3_QUANT)
            MsUnlock()

         Endif
      Endif


      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Atualiza arquivo de empenhos e B2_QEMP     ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      dbSelectArea("SD4")
      dbSetOrder(2)
      dbSeek(xFilial("SD4")+SD3->D3_OP)
      Do While !EOF() .And. D4_FILIAL+D4_OP==xFilial("SD3")+SD3->D3_OP
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Nao baixa se quantidade empenhada for negativa ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         If D4_QUANT=0 .or. SubStr(D4_COD,1,3)=="MOD"
            dbSkip()
            Loop
         EndIf
          dbSelectArea("SD4")
          RecLock("SD4",.F.)
          Replace D4_QUANT With 0
          Replace D4_QTSEGUM With 0
          MsUnlock("SD4")
          dbSkip()
      EndDo

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Posiciona no arquivo de OP's                       ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      dbSelectArea("SC2")
      dbSetOrder(1)
      IF dbSeek(xFilial("SC2")+SD3->D3_OP)
         RecLock("SC2",.F.)
         Replace C2_DATRF With SD3->D3_EMISSAO
         MsUnlock()
      Endif

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Atualiza o campo totalizador dos empenhos ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      dbSelectArea("SB2")
      dbSeek(xFilial("SB2")+SC2->C2_PRODUTO+SC2->C2_LOCAL)
      If EOF()
         CriaSB2(SC2->C2_PRODUTO,SC2->C2_LOCAL)
         // A FUNCAO ACIMA NAO LIBERA O REGISTRO
         MsUnlock("SB2")
      EndIf

      RecLock("SB2",.F.)
      Replace B2_SALPEDI With B2_SALPEDI - (SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA)
      MsUnlock()

      dbSelectArea("SD3")
      DbSkip()
   EndDo
Endif

DbSelectArea("STL")
dbSetOrder(1)
IF DbSeek(xFilial("STL") + cOS + cPLANO) .And. STL->TL_SEQUENC != 0
	DbSelectArea("STL")
	Do While !EOF() .AND. STL->TL_FILIAL == xFILIAL("STL") .and.;
	                   STL->TL_ORDEM  == cOS              .and.;
	                   STL->TL_PLANO  == cPLANO
	
	   If stl->tl_sequenc == 0
	      DbSkip()
	      Loop
	   Endif
	
	   If stl->tl_tiporeg == "P"
	      dMIN := MIN(dMIN, stl->tl_dtinici)
	
	      h1 := HtoM(hMINP)
	      h2 := HtoM(stl->tl_hoinici)
	
	      hMINP := MIN(h1 , h2)
	      hMINP := MtoH(hMINP)
	
	      dMAX := MAX(dMAX, stl->tl_dtinici)
	      hMAXP := hMINP
	
	   Else
	
	      dMIN := MIN(dMIN, stl->tl_dtinici)
	
	      h1 := HtoM(hMIN)
	      h2 := HtoM(stl->tl_hoinici)
	
	      hMIN := MIN(h1 , h2)
	      hMIN := MtoH(hMIN)
	
	      dMAX := MAX(dMAX, stl->tl_dtfim)
	
	      h1 := HtoM(hMAX)
	      h2 := HtoM(stl->tl_hofim)
	
	      hMAX := MAX(h1, h2)
	      hMAX := MtoH(hMAX)
	   Endif
	
	   If     STL->TL_TIPOREG == "T"
	             nTER := nTER + stl->tl_custo
	   ElseIf STL->TL_TIPOREG == "P"
	      If     STL->TL_DESTINO == "T"
	             nTRO := nTRO + stl->tl_custo
	      ElseIf STL->TL_DESTINO == "S"
	             nSUB := nSUB + stl->tl_custo
	      Else
	             nAPO := nAPO + stl->tl_custo
	      Endif
	   Else
	             nMDO := nMDO + stl->tl_custo
	   Endif
		
	   RecLock("STL",.F.)
	   stl->tl_repfim := "S"
	   MsUnlock()
	
	   DbSelectArea("STL")
	   DbSkip()
	EndDo
Else                                                 
  lPdr := NGCHKRET(cOs,cPlano)
  If UPPER(AllTrim(cPadrao)) = STR0015     //"SIM"
     NGPADRAO(cOs,cPlano)
  Else
	  If lPdr
         cPERGU := PERGUNTE('MNT401',.T.)
	     IF !cPERGU .OR. MV_PAR01 = 2
	        DBSELECTAREA("STJ")
	        RETURN
	     ENDIF
   	  NGPADRAO(cOs,cPlano)
  	  EndIF	  
  EndIf
EndIf  	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega o proximo numero sequencial de movimento      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cUSAINT == 'SSS'
    cNumSeq := ProxNum()

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Grava no SD3 o encerramento da OP gerada                            ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    nTOTAL := (nMDO + nTRO + nSUB + nAPO + nTER )

    cCODPRO := Trim(GetMv("MV_PRODMNT"))
    DbSelectArea("SB1")
    DbSeek(xFilial("SB1") + cCODPRO)

    DbSelectArea("SD3")
    RecLock("SD3",.T.)
    Replace d3_filial   with xFilial("SD3")
    Replace d3_tm       with "999"
    Replace d3_cod      with cCODPRO
    Replace d3_um       with sb1->b1_um
    Replace d3_quant    with 1
    Replace d3_cf       with "PR0"
    Replace d3_conta    with sb1->b1_conta
    Replace d3_op       with stj->tj_ordem+STR0014 //"OS001"
    Replace d3_local    with sb1->b1_locpad
    Replace d3_doc      with stj->tj_ordem
    Replace d3_emissao  with dMAX
    Replace d3_custo1   with nTOTAL
    Replace d3_segum    with sb1->b1_segum
    Replace d3_qtsegum  with ConvUm(SB1->B1_COD,1,0,2)
    Replace d3_tipo     with sb1->b1_tipo
    Replace d3_usuario  with SubStr(cUsuario,7,15)
    Replace d3_numseq   with cNumSeq
    Replace d3_chave    with "0"
    MsUnLock("SD3")

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Posiciona no arquivo de OP's                       ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    dbSelectArea("SC2")
    dbSetOrder(1)
    If dbSeek(xFilial("SC2")+SD3->D3_OP)
       RecLock("SC2",.F.)
       Replace C2_DATRF With SD3->D3_EMISSAO
       MsUnlock("SC2")
    Endif

Endif

****************************************************************************
DbSelectArea("ST9")
DbSeek(xFilial("ST9") + STJ->TJ_CODBEM)

DbSelectArea("STF")
If DbSeek(xFilial("STF") + STJ->TJ_CODBEM + STJ->TJ_SERVICO + STr(STJ->TJ_SEQUENC,3))
   RecLock("STF",.F.)
   STF->TF_QUANTOS := STF->TF_QUANTOS + 1
   If STF->( FieldPos("TF_CONPREV") ) > 0
      STF->TF_CONPREV := STF->TF_CONPREV + STF->TF_INENMAN
   Endif
   MsUnlock('STF')

Endif

// 11 - DELETA OS RECURSOS DA MICROSIGA (SH9)  - BEM
DbSelectArea("SH9")
DbSetOrder(4)
DbSeek(xFilial('SH9') + "B" + DtoS(stj->tj_dtmpini) )
Do While H9_FILIAL+H9_TIPO+DTOS(H9_DTINI) == xFilial("SH9")+"B"+DtoS(stj->tj_dtmpini)
   cMotivo1 := STR0016 + stj->tj_ordem + STR0017 + stj->tj_plano  //"OS.MANUT."###"PLANO"
   cMotivo2 := STR0018 + stj->tj_ordem  //"OS "

   If Trim(cMOTIVO1) == TRIM(SH9->H9_MOTIVO) .or.;
      Trim(cMOTIVO2) == TRIM(SH9->H9_MOTIVO)
		If AliasInDic("SGT")
      		SGT->(dbSetOrder(1))
      		If SGT->(dbSeek(xFilial("SGT")+SH9->(H9_TIPO+H9_CCUSTO+H9_RECURSO+DTOS(H9_DTINI)+H9_HRINI)))
      			RecLock("SGT",.F.)
      			SGT->(dbDelete())
      			SGT->(MsUnLock())
      		EndIf
      	EndIf
		RecLock("SH9",.F.)
		DbDelete()
		MsUnLock()
   Endif
   DbSkip()
EndDo

// 12 - DELETA OS RECURSOS DA MICROSIGA (SH9)  - FERRAMENTAS
dbSelectArea("SH9")
DbSetOrder(4)
DbSeek(xFilial('SH9') + "F" + DtoS(stj->tj_dtmpini) )
Do While H9_FILIAL+H9_TIPO+DTOS(H9_DTINI) == xFilial("SH9")+"F"+DtoS(stj->tj_dtmpini)
   cMotivo1 := STR0016 + stj->tj_ordem + STR0011 + stj->tj_plano  //"OS.MANUT."###" PLANO "
   cMotivo2 := STR0018 + stj->tj_ordem  //"OS "

   If Trim(cMOTIVO1) == TRIM(SH9->H9_MOTIVO) .or.;
      Trim(cMOTIVO2) == TRIM(SH9->H9_MOTIVO)
		If AliasInDic("SGT")
			SGT->(dbSetOrder(1))
			If SGT->(dbSeek(xFilial("SGT")+SH9->(H9_TIPO+H9_CCUSTO+H9_RECURSO+DTOS(H9_DTINI)+H9_HRINI)))
      			RecLock("SGT",.F.)
      			SGT->(dbDelete())
	      		SGT->(MsUnLock())
    	  	EndIf
      	EndIf
		RecLock("SH9",.F.)
		DbDelete()
		MsUnLock()
   Endif
   DbSkip()
EndDo

If !Empty(nPOSCONT)

//   If NGRETCONTA(dMAX,nPOSCONT,STJ->TJ_CODBEM)

    If OSRETROA(STJ->TJ_PLANO,STJ->TJ_CODBEM,STJ->TJ_SERVICO,STJ->TJ_SEQUENC,dMAX)
	    IF !NGRETCON(STJ->TJ_CODBEM,DMAX,,"C",NPOSCONT,nPOSCON2,,,,,1)
        //If !NGRETCONTA(dMAX,nPOSCONT,STJ->TJ_CODBEM)
   //       Return .f.
        Endif
    Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza as ETAPAS EXECUTADAS para o BEM (TPD)                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("ST9")
DbSetOrder(1)
DbSeek(xFilial("ST9") + STJ->TJ_CODBEM)

If SELECT("TPD") > 0
   DbSelectArea("STQ")
   DbSetOrder(1)
   DbSeek( xFilial("STQ") + STJ->TJ_ORDEM + STJ->TJ_PLANO )
   Do While STQ->TQ_FILIAL == xFilial("STQ")      .and. ;
            STQ->TQ_ORDEM  == STJ->TJ_ORDEM       .and. ;
            STQ->TQ_PLANO  == STJ->TJ_PLANO       .and. ;
            !EOF()
      If Empty(STQ->TQ_OK)
         DbSKip()
         Loop
      Endif

      DbSelectArea("TPD")
      If !DbSeek( xFilial("TPD") + STJ->TJ_CODBEM + STQ->TQ_ETAPA )
           RecLock("TPD", .t.)
           TPD->TPD_FILIAL := xFilial("TPD")
           TPD->TPD_CODBEM := STJ->TJ_CODBEM
           TPD->TPD_ETAPA  := STQ->TQ_ETAPA
           TPD->TPD_DTULTM := dMAX
           TPD->TPD_POSCON := ST9->T9_POSCONT
           MsUnlock("TPD")
        Else
           If dMAX > TPD->TPD_DTULTM
              RecLock("TPD", .f.)
              TPD->TPD_DTULTM := dMAX
              TPD->TPD_POSCON := ST9->T9_POSCONT
              MsUnlock("TPD")

           ElseIf dMAX == TPD->TPD_DTULTM .and. ST9->T9_POSCONT > TPD->TPD_POSCON
              RecLock("TPD", .f.)
              TPD->TPD_POSCON := ST9->T9_POSCONT
              MsUnlock("TPD")

           Endif
      Endif

      DbSelectArea("STQ")
      DbSkip()
   EndDo
ENDIF


dD1 := CtoD("31/12/35")
dD2 := CtoD("01/01/80")

If dMIN == dD1 .and. dMAX == dD2
   dMIN := dMINP
   hMIN := hMINP

   dMAX := dMAXP
   hMAX := hMAXP
Endif

nMAX := 999999

If Empty(dMAX)                //PELO PADRAO DE UMA CORRETIVA
   dMIN := STJ->TJ_DTMPINI
   hMIN := STJ->TJ_HOMPINI
   dMAX := STJ->TJ_DTMPINI
   hMAX := STJ->TJ_HOMPINI
Endif

DbSelectArea("STJ")
RecLock("STJ",.F.)
STJ->TJ_CUSTMDO := If(nMDO > nMAX .or. nMDO < 0.00, 0.00, nMDO)
STJ->TJ_CUSTMAT := If(nTRO > nMAX .or. nTRO < 0.00, 0.00, nTRO)
STJ->TJ_CUSTMAA := If(nAPO > nMAX .or. nAPO < 0.00, 0.00, nAPO)
STJ->TJ_CUSTMAS := If(nSUB > nMAX .or. nSUB < 0.00, 0.00, nSUB)
STJ->TJ_CUSTTER := If(nTER > nMAX .or. nTER < 0.00, 0.00, nTER)
STJ->TJ_DTMRINI := dMIN
STJ->TJ_HOMRINI := hMIN
STJ->TJ_DTMRFIM := dMAX
STJ->TJ_HOMRFIM := hMAX
STJ->TJ_TERMINO := "S"
STJ->TJ_POSCONT := ST9->T9_POSCONT
STJ->TJ_COULTMA := ST9->T9_POSCONT
STJ->TJ_DTPRINI := dPRINI
STJ->TJ_HOPRINI := hPRINI
STJ->TJ_DTPRFIM := dPRFIM
STJ->TJ_HOPRFIM := hPRFIM
MsUnlock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa o Ponto de Entrada MNT4002 - Tratamento finalizacao OS      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFile := "MNTA4002" + ExtInt()
If FILE( cFILE )
   ExecBlock("MNTA4002",.f.,.f.)
Endif

Return .t.        

Function NGPADRAO(cOS, cPLANO)

//cUSAINT := ALLTRIM(GetMV("MV_MNTUSA"))
cUSAINT1    := AllTrim(GETMv("MV_NGMNTPC"))
cUsaInt2    := AllTrim(GetMv("MV_NGMNTCM"))
cUsaInt3    := AllTrim(GetMv("MV_NGMNTES"))
cUsaInt := AllTrim(cUsaInt1 + cUsaInt2 + cUsaInt3)

cNGERROR := "  "
nMDO := 0.00
nTRO := 0.00
nSUB := 0.00
nAPO := 0.00
nTER := 0.00

dbSelectArea("STJ")
dbSetOrder(1)
If !DbSeek(xFilial("STJ") + cOS + cPLANO)
   cNGERROR := STR0002 //"ORDEM/PLANO  DE MANUTENCAO NAO EXISTE"
   Return .f.
Endif

dbSelectArea("STL")
dbSetOrder(1)
DbSeek(xFilial("STL") + cOS + cPLANO)

aDBF := DbStruct()
cArqTrab := CriaTrab(aDBF)
Use (cArqTrab) NEW Exclusive Alias TRB

DbSelectArea("STL")
Do While !EOF() .AND. STL->TL_FILIAL == xFILIAL("STL") .and.;
                    STL->TL_ORDEM  == cOS              .and.;
                    STL->TL_PLANO  == cPLANO

   If stl->tl_sequenc == 0
      TRB->(DbAppend())
      TRB->tl_ordem     := stl->tl_ordem
      TRB->tl_plano     := stl->tl_plano
      TRB->tl_tarefa    := stl->tl_tarefa
      TRB->tl_tiporeg   := stl->tl_tiporeg
      TRB->tl_codigo    := stl->tl_codigo
      TRB->tl_quanrec   := stl->tl_quanrec
      TRB->tl_quantid   := stl->tl_quantid
      TRB->tl_unidade   := stl->tl_unidade
      TRB->tl_destino   := stl->tl_destino
      TRB->tl_dtinici   := stl->tl_dtinici
      TRB->tl_hoinici   := stl->tl_hoinici
      TRB->tl_dtfim     := stl->tl_dtfim
      TRB->tl_hofim     := stl->tl_hofim
   Endif

   DbSelectArea("STL")
   DbSkip()
EndDo

dbSelectArea("TRB")
DbGoTop()
If EOF()
   dbSelectArea("STL")
   cNGERROR := STR0003 //"DETALHE DA ORDEM SERVICO NAO EXISTE"
   dbSelectArea("TRB")
   Use
   Return .f.
Endif

Do While !EOF()
   DbSelectArea("STL")
   RecLock("STL",.T.)
   stl->tl_filial   := xfilial("STL")
   stl->tl_ordem    := trb->tl_ordem
   stl->tl_plano    := trb->tl_plano
   stl->tl_sequenc  := 1
   stl->tl_tarefa   := trb->tl_tarefa
   stl->tl_tiporeg  := trb->tl_tiporeg
   stl->tl_codigo   := trb->tl_codigo
   stl->tl_quanrec  := trb->tl_quanrec
   stl->tl_quantid  := trb->tl_quantid
   stl->tl_unidade  := trb->tl_unidade
   stl->tl_destino  := trb->tl_destino
   stl->tl_dtinici  := trb->tl_dtinici
   stl->tl_hoinici  := trb->tl_hoinici
   stl->tl_dtfim    := trb->tl_dtfim
   stl->tl_hofim    := trb->tl_hofim
   msunlock()

   IF cUSAINT == 'SSS'
      cNUMSEQ          := MNTGERAD3("RE1")

      RecLock("STL",.F.)
      stl->tl_custo    := (SD3->D3_CUSTO1 * STL->TL_QUANTID)
      stl->tl_numseq   := cNUMSEQ
      msunlock()
   Endif

   If     STL->TL_TIPOREG == "T"
             nTER := nTER + stl->tl_custo
   ElseIf STL->TL_TIPOREG == "P"
      If     STL->TL_DESTINO == "T"
             nTRO := nTRO + stl->tl_custo
      ElseIf STL->TL_DESTINO == "S"
             nSUB := nSUB + stl->tl_custo
      Else
             nAPO := nAPO + stl->tl_custo
      Endif
   Else
             nMDO := nMDO + stl->tl_custo

   Endif

   DbSelectArea("TRB")
   DbSkip()
EndDo

dbSelectArea("TRB")
Use

DbSelectArea("STJ")
Return .t.
