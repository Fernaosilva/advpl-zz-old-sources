//#INCLUDE "HSPAHR02.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ DATA   ³ BOPS ³  Programador    ³ALTERACAO                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³30.04.04³xxxxxx³Claudio Monteiro ³Tratamento da Impressao Ficha Ambulatorial     ³±±
±±ÀÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER Function FichAmb()
 
 Local nQImp := 1, cAliasOld := Alias()
 Local nQtdImp := ParamIxb[1]
 Local lInfPrn := ParamIxb[2]
 Local cRegGer := ""     
 Local aVetor  := {} 
 Local nCont   := 0   
 Local nIndGad := 0 
 Local aArea   := ""
 Local nLin    := 0
  
 Private  m_pag	 	:= 0
 Private  cTamanho 	:= "M"           // P/M/G
 Private  nCaracter	:= 15
 Private  Limite   	:= 132            // 80/132/220
 Private  aOrdem   	:= {}            // Ordem do Relatorio
 Private  cTitulo  	:= "Ficha de Atendimento Ambulatorial"
 Private  nLastKey 	:= 0
 Private  cNomProg 	:= "FichAmb" 
 Private  cNomeRel 	:= "FichAmb"
 Private aReturn := {"Zebrado", 2, "Administracao", 1, 4, "LPT1", "", 1} //"Zebrado"###"Administracao"
 
 lInfPrn := IIf(lInfPrn == Nil, .T., lInfPrn)          
 Private  cDrive    := "Epson.drv"
 Private  cNomeImp  := "LPT1"
 Private  cAlias    := "GAD"
 
 If lInfPrn
  cNomeRel := SetPrint(cAlias,cNomeRel,nil ,@cTitulo,"","","",.F.,"",.F.,cTamanho, Nil, Nil, Nil,,/*cNaoMostra*/)

  If nLastKey == 27
   Return(Nil)
  Endif

  SetDefault(aReturn,cAlias)
 
  //IMPRESSOS DE ATENDIMENTO AMBULATORIAL
  Set Printer to &cNomeRel
  Set Printer On
  Set Device  to Printer
 EndIf 

 If nQtdImp > 0                               
  For nQImp := 1 To nQtdImp
   nLin := 0
   @ nLin, 00 PSAY CHR(018)
   @ nLin, 00 PSAY " "
   
   nLin += 2
   
   @ nLin, 00 PSAY "" // Padc(Alltrim(SM0->M0_NOMECOM),80)
   
   nLin += 4
   
   @ nLin, 03 PSAY "Usuario : " + Substr(cUsuario,7,15)
   @ nLin, 55 PSAY "No.Atend.: " + GAD->GAD_REGATE 
  
   // Pocisionamento de arquivos..........
   DbSelectArea("GAE")
   DbSetOrder(1)
   DbSeek(XFILIAL("GAE")+GAD->GAD_CODEMP)

   DbSelectArea("GA9")
   DbSetOrder(1)
   DbSeek(XFILIAL("GA9")+GAD->GAD_CODCON)

   DbSelectArea("GBH")
   DbSetOrder(1)   
   DbSeek(XFILIAL("GBH")+GAD->GAD_REGGER)    

   DbSelectArea("GCM")
   DbSetOrder(2)                    
   DbSeek(XFILIAL("GCM")+GAD->GAD_CODPLA)

   DbSelectArea("SI3")
   DbSetOrder(2)                    
   DbSeek(XFILIAL("SI3")+GAD->GAD_CCUINT)    

   DbSelectArea("SX5")
   DbSetOrder(1)
   DbSeek(xFilial("SX5")+"EM"+GAD->GAD_CODESP)	

   DbSelectArea("SRA")
   DbSetOrder(1)
   DbSeek(xFilial("SRA")+GAD->GAD_CODCRM)	
   
   nLin += 2

   @ nLin, 01 PSAY Chr(27) + Chr(48)
   @ nLin, 03 PSAY ALLTRIM(GAD->GAD_NOME) + Chr(18)
   @ nLin, 45 PSAY SUBSTR(GA9->GA9_NOME,1,35)
     
   nLin += 2

   IF GBH->GBH_SEXO=="0"                             
    @ nLin, 03 PSAY "M" //"Masculino"
   ELSEIF GBH->GBH_SEXO=="1"
    @ nLin, 03 PSAY "F" //"Feminino"
   ELSE
    @ nLin, 03 PSAY " "
   ENDIF
   @ nLin, 15 PSAY Alltrim(str(Calc_anos(GBH->GBH_DTNASC, GAD->GAD_DATATE))) //"Idade...: " 
   @ nLin, 25 PSAY GBH->GBH_DTNASC //"Dt.Nasc.: " 
   @ nLin, 45 PSAY AllTrim(GCM->GCM_DESPLA)// Descricao do Plano
   
   nLin += 2
   
   @ nLin, 03 PSAY GAD->GAD_NRCART // NUMERO DA CARTEIRINHA
   @ nLin, 45 PSAY SUBSTR(GAE->GAE_NOME,1,29)+ALLTRIM(GAD->GAD_CODEMP) // Desc. do Nome da Empresa + Codigo da Empresa
   
   nLin += 2
   
   @ nLin, 03 PSAY GBH->GBH_DTVALI //"Data de Validade da Carteirinha....: "
   @ nLin, 17 PSAY GBH->GBH_DTPGTO //"Data de pagamento....: "
   @ nLin, 30 PSAY GBH->GBH_DTADM //"Data de Admissao....: "
   @ nLin, 45 PSAY AllTrim(GAD->GAD_TITCON) //"TITULAR.....: "
   
   nLin += 2
   
   @ nLin, 03 PSAY Posicione("CTT",01,xFilial("GAD")+GAD->GAD_CCUINT,SUBSTR("CTT_DESC01",1,30))
   @ nLin, 43 PSAY SUBSTR(GBH->GBH_END,1,25)+", "+AllTrim(GBH->GBH_NUM) 
   
   nLin += 2
   
   @ nLin, 45 PSAY GBH->GBH_MUN+SPACE(03)+GBH->GBH_EST+SPACE(02)+AllTrim(GBH->GBH_CEP)

   cRegGer := GAD->GAD_REGGER
		 DbSelectArea("GAD")  // Tabela de Atendimentos.
		 nIndGad := IndexOrd()
		 DbSetOrder(2)             
		 DbGoTop()
		 If (DbSeek(xFilial("GAD") + cRegGer))   //Monta Vetor Para Imprimir a Cid dos 3 ultimos atendimentos
		  While !Eof() .And. cRegGer == GAD_REGGER
		  	AADD(aVetor,{GAD_REGATE,GAD_DATATE,GAD_CIDALT,Posicione("GAS",1,xFilial("GAS")+GAD->GAD_CIDALT,"GAS_PATOLO"),GAD_CIDCMP,Posicione("SRA",1,xFilial("SRA")+GAD->GAD_CODCRM,"RA_NOME")})
	    DBSkip()
		  End
		 EndIf 	
			
		 aSort(aVetor,,,{|x,y| x[2] > y[2]})    // Classifica por Data de Atendimento em ordem decrescente.
   For nCont := 1 To Len(aVetor)
    If nCont > 3
     Exit
    EndIf   
    //@ PROW()+01,00  PSAY aVetor[nCont,2]
    //@ PROW()   ,12  PSAY dDataBase - aVetor[nCont,2]
    //@ PROW()   ,16  PSAY aVetor[nCont,1]
    //@ PROW()   ,25  PSAY Substr(aVetor[nCont,6],1,26)
    //@ PROW()+02,03  PSAY aVetor[nCont,3]             
    //@ PROW()+01,03  PSAY aVetor[nCont,3]             
    //@ PROW()   ,62  PSAY Substr(aVetor[nCont,4],1,30)  
    //@ PROW()   ,92  PSAY "/"
    //@ PROW()   ,93  PSAY Substr(aVetor[nCont,5],1,30)
   Next
   //nCont := 06 - nCont
      
   nLin += 2                     
      
   @ nLin, 45 PSAY GBH->GBH_TEL //"Tel.....: "
   
   nLin += 2
   
   @ nLin, 44 PSAY IIF(empty(GBH->GBH_RG),"CP.   "+GBH->GBH_NUMCP+SPACE(9)+GBH->GBH_SERCP,"RG.   "+GBH->GBH_RG)
   
   nLin += 2
   
   @ nLin, 03 PSAY ALLTRIM(SX5->X5_DESCRI) //"Especialidade do Medico"
   @ nLin, 23 PSAY ALLTRIM(GAD->GAD_CODCRM)+ "-" +Posicione("SRA",11,xFilial("GAD")+GAD->GAD_CODCRM,SUBSTR("RA_NOME",1,15)) //SUBSTR(SRA->RA_NOME,1,23) //"Nome do Medico"
   @ nLin, 66 PSAY ALLTRIM (DTOC(GAD->GAD_DATATE)) + "*"   // Data de Atendimento
   @ nLin, 75 PSAY GAD->GAD_HORATE    PICTURE "99:99" // Hora de Atendimento
  Next
  //Eject
 Endif  
 
 If lInfPrn
  //SetPgEject(.f.)
  Ms_Flush()              
  
  Set Printer to
  Set Device  to Screen
  
  If aReturn[5] == 1
   OurSpool(cNomeRel)
  EndIf  
 EndIf 
 DbSelectArea(cAliasOld)
Return(Nil) 