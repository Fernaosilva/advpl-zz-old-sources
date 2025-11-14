//#INCLUDE "HSPAHR02.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ HSPAHR02 º Autor ³ ROGERIO FARO       º Data ³  10/09/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Fichas de Atendimentos                        º±±
±±º          ³ Para Impressora Laser, Jato de Tinta e Matricial           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo Gestao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ DATA   ³ BOPS ³  Programador    ³ALTERACAO                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³26.04.04³xxxxxx³Claudio Monteiro ³Tratamento da Impressao Ficha Ambulatorial     ³±±
±±ÀÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FichAmb  º Autor ³ ROGERIO FARO       º Data ³Novembro/2003º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Fichas atendimento ambulatorial                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo Gestao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function FichAmb(nQtdImp, lInfPrn)
 Local nQImp := 1, cAliasOld := Alias()
 Local lFicha	:= ExistBlock("FichAmb") 
 
 Private  m_pag	 	:= 0
 Private  cTamanho 	:= "G"           // P/M/G
 Private  nCaracter	:= 15
 Private  Limite   	:= 80            // 80/132/220
 Private  aOrdem   	:= {}            // Ordem do Relatorio
 Private  cTitulo  	:= "Ficha de Atendimento Ambulatorial"
 Private  nLastKey 	:= 0
 
 lInfPrn := IIf(lInfPrn == Nil, .T., lInfPrn)          
 
 If lInfPrn
  Private aReturn := {"Zebrado", 2, "Administracao", 1, 4, "LPT1", "", 1} //"Zebrado"###"Administracao"
  Private  cNomProg 	:= "FichAmb"
  Private  cNomeRel 	:= "FichAmb"
 EndIf
  
 Private  cDrive    := "Epson.drv"
 Private  cNomeImp  := "LPT1"
 Private  cAlias    := "GAD"
 Private  M->DesEmp := space(30)

 If lFicha
  Execblock("FichAmb",.f.,.f.,{nQtdImp, lInfPrn})
  Return(Nil)
 Endif       
 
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

 //SETPRC(0,0)

 If nQtdImp > 0                               
  For nQImp := 1 To nQtdImp
   @         0,00  PSAY ""
   @ PROW()+02,00  PSAY Padc(Alltrim(SM0->M0_NOMECOM),80)
   @ PROW()   ,00  PSAY Padc(Alltrim(SM0->M0_NOMECOM),80)

   @ PROW()+02,00  PSAY Padc("FICHA DE ATENDIMENTO AMBULATORIAL",80) //"FICHA DE ATENDIMENTO AMBULATORIAL"
   @ PROW()   ,00  PSAY Padc("FICHA DE ATENDIMENTO AMBULATORIAL",80) //"FICHA DE ATENDIMENTO AMBULATORIAL"
   @ PROW()+01,00  PSAY REPLICATE("-",80)

   @ PROW()+01,00  PSAY "No.Atend.: "  + GAD->GAD_REGATE  //"No.Atend.: " 
   @ PROW()   ,65 	PSAY "Tipo:" //"Tipo:"
   
   If HS_FUrgAmb(GAD->GAD_REGATE)
    @ PROW(),PCOL()+01 PSAY "Urgencia" //"Urgencia"
   ELSE  
    IF GAD->GAD_ATENDI $ " /1 "
     @ PROW(),PCOL()+01 PSAY "Consulta" //"Consulta"
    ELSEIF GAD->GAD_ATENDI=="2"
     @ PROW(),PCOL()+01 PSAY "Exame" //"Exame"
    ELSEIF GAD->GAD_ATENDI=="3"
     @ PROW(),PCOL()+01 PSAY "Retorno" //"Retorno"
    ELSEIF GAD->GAD_ATENDI=="4"
     @ PROW(),PCOL()+01 PSAY "Procedi" //"Procedi"
    ELSE
     @ PROW(),PCOL()+01 PSAY " "          
    ENDIF    
   ENDIF
   
   @ PROW()+01,00 PSAY "Medico...: " + GAD->GAD_CODCRM + "-" + POSICIONE("SRA", 11, XFILIAL("SRA") + GAD->GAD_CODCRM,"RA_NOME") //"Medico...: "
   @ PROW()   ,65 PSAY "Data:" //"Data:"
   @ PROW()   ,71 PSAY GAD->GAD_DATATE
 
   @ PROW()+01,00 PSAY "Convenio.: " + GAD->GAD_CODCON + "-" + POSICIONE("GA9", 1, XFILIAL("GA9") + GAD->GAD_CODCON, "GA9_NOME") //"Convenio.: "
   @ PROW()   ,65 PSAY "Hora:" //"Hora:"
   @ PROW()   ,71 PSAY GAD->GAD_HORATE    PICTURE "99:99"
 
   @ PROW()+01,00  PSAY REPLICATE("-",80)
   @ PROW()+01,00  PSAY "Paciente........: " + GAD->GAD_REGGER + "-" + LEFT(GAD->GAD_NOME,35) //"Paciente.: "
   @ PROW()   ,56  PSAY "Dt.Nasc.: "  + DTOC(GBH->GBH_DTNASC) //"Dt.Nasc.: "
   @ PROW()+01,00  PSAY "Resp.....: " + GAD->GAD_NOMRES //"Resp.....: "
   @ PROW()   ,56  PSAY "Idade...: "  + Alltrim(str(Calc_anos(GBH->GBH_DTNASC, GAD->GAD_DATATE))) //"Idade...: "
   @ PROW()+01,00  PSAY "Endereco.: "  + POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_END") //"Endereco.: "
   @ PROW()   ,56  PSAY "Sexo....: "   //"Sexo....: "
                 
   IF GBH->GBH_SEXO=="0"                             
    @ PROW()   ,66 PSAY "Masculino" //"Masculino"
   ELSEIF GBH->GBH_SEXO=="1"
    @ PROW()   ,66 PSAY "Feminino" //"Feminino"
   ELSE
    @ PROW()   ,66 PSAY "         "
   ENDIF
 
   @ PROW()+01,00  PSAY "Bairro...: " + POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_BAIRRO") //"Bairro...: "
   @ PROW()   ,56  PSAY "Tel.....: " + POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_TEL") //"Tel.....: "
 
   @ PROW()+01,00  PSAY "Cidade/UF: " + AllTrim(POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_MUN")) + "/" + POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_EST") //"Cidade/UF: "
   @ PROW()   ,56  PSAY "No. Doc.: " + POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_RG") //"No. Doc.: "
   @ PROW()+01,00  PSAY REPLICATE("-",80)
 
   @ PROW()+01,00  PSAY "   Data      Dias   Conta   Medico                      CID   Descricao" //"   Data      Dias   Conta   Medico                      CID   Descricao"

   @ PROW()+06,00  PSAY "Queixa Principal" //"Queixa Principal"

   @ PROW()+08,00  PSAY "Exame Fisico" //"Exame Fisico"

   @ PROW()+08,00  PSAY "Prescricao Medica" //"Prescricao Medica"

   @ PROW()+13,00  PSAY "Declaro para os devidos fins que realizei a consulta medica acima" //"Declaro para os devidos fins que realizei a consulta medica acima"

   @ PROW()+05,00  PSAY "________CLAUDIO______________                    _____________________________"
   @ PROW()+01,00  PSAY "   Assinatura do Responsavel                           Assinatura do Medico"
  Next
  Eject
 Endif  
 
 If lInfPrn 
  Ms_Flush()              
  
  Set Printer to
  Set Device  to Screen
  
  If aReturn[5] == 1
   OurSpool(cNomeRel)
  EndIf  
 EndIf 
 DbSelectArea(cAliasOld)
Return(Nil)