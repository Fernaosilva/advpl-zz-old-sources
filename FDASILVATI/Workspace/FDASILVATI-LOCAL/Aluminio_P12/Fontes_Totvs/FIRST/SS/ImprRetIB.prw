#INCLUDE "ImprIB.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ImprRetIB ³ Autor ³ Fernando Machima      ³ Data ³ 16-05-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de impressao dos certificados das retencoes de IB   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP(Loc. Argentina)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ImprRetIB()

Local cTitulo  := STR0001 //"Impressao dos Certificados de Retencao de Ingressos Brutos"
Local cNomeProg:= "IMPRIB"
Local cPerg    := "IMPRIB"
Local Tamanho  := "G"
Local aPerg    := {}

Aadd(aPerg,{cPerg,"01","De Ordem de Pago   ?","De Orden de Pago   ?","From Payment Order ?","mv_ch1","C",6,0,0,"G"," ","mv_par01"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"02","Ate Ordem de Pago  ?","Hasta Orden de Pago?","To Payment Order   ?","mv_ch2","C",6,0,0,"G"," ","mv_par02"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})

CreateSX1(aPerg)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                        ³
//³ mv_par01			//"De Ordem de Pago   ?"                ³
//³ mv_par02			//"Ate Ordem de Pago  ?"                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas Selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnRel:= SetPrint("IMPRIB",cTitulo,cPerg,Tamanho,.F.,.T.)

SetDefault()

RptStatus({|lEnd| ImprIBImp(@lEnd,cTitulo,wnRel,Tamanho,cNomeProg)},cTitulo)

EndPrint()

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ImprIBImp ³ Autor ³ Fernando Machima      ³ Data ³ 16-05-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza a impressao dos certificados de retencao de IB       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImprIBImp(lEnd,cTitulo,wnRel,Tamanho,cNomeProg)

Local nNroCopia
Local nCntItem  := 1
Local nTotalRet := 0
Local nAliq     := 0
Local nValBase  := 0
Local nReten    := 0
Local nTotBase  := 0
Local cOrdPago  := ""
Local cSerie    := ""
Local cNroNF    := ""
Local dDtEmis

Private nLin		:= 80

SetRegua(Val(mv_par02)-Val(mv_par01))

dbSelectArea("SFE")              
dbSetOrder(2)                 
dbSeek(mv_par01+"2",.T.)  //FE_TIPO = "2" -> IB

While !Eof() .And. SFE->FE_ORDPAGO <= mv_par02
   IncRegua()			 
   	 
   If SFE->FE_TIPO != "2"
      dbSkip()
      Loop
   Endif
   
   cOrdPago   := SFE->FE_ORDPAGO
   nTotalRet  := 0
   nTotBase   := 0
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lEnd
 	  @PROW()+1,001 PSAY STR0002 //"CANCELADO PELO OPERADOR"
	  Exit
   Endif

   nNroCopia := 1
     
   While nNroCopia <= 1
      dbSelectArea("SFE")               
      dbSetOrder(2)   
	  dbSeek(cOrdPago+"2",.T.)
	  ImprCab()
	  nCntItem := 1
      cPgTipoAnt := cOrdPago+"2"
	  While !Eof() .And. SFE->FE_ORDPAGO+SFE->FE_TIPO == cPgTipoAnt 

         If lEnd
 	        @PROW()+1,001 PSAY STR0002 //"CANCELADO PELO OPERADOR"
	        Exit
         Endif
         
         If nCntItem > 21
		    ImprRod(nTotalRet,nTotBase)
			ImprCab()
         EndIf
         nAliq    := SFE->FE_ALIQ  
         cSerie   := SFE->FE_SERIE 
         cNroNf   := SFE->FE_NFISCAL 
         nValBase := SFE->FE_VALBASE 
         nReten   := SFE->FE_RETENC  
         dDtEmis  := SFE->FE_EMISSAO
         cOrdPago := SFE->FE_ORDPAGO

		 IncRegua()

         @ nLin,000 PSAY "| "+cSerie
         @ nLin,007 PSAY "| "+cNroNf      
         @ nLin,021 PSAY "|"+Dtoc(dDtEmis)
         @ nLin,031 PSAY STR0003+cOrdPago //"| O.Pago "
         @ nLin,047 PSAY "|"
         @ nLin,048 PSAY nValBase PICTURE "@E 999,999.99"
         @ nLin,058 PSAY "| "
         @ nLin,060 PSAY nAliq PICTURE "@E 99.99"
         @ nLin,065 PSAY "|"
         @ nLin,067 PSAY nReten PICTURE "@E 999,999.99"
         @ nLin,077 PSAY "|"         
         
         nLin := nLin + 1
         nTotalRet := nTotalRet + nReten
         nTotBase := nTotBase + nValBase
         nCntItem := nCntItem + 1

         DbSelectArea("SFE")
         dbSkip()
      EndDo

	  ImprRod(nTotalRet,nTotBase)
      nNroCopia := nNroCopia + 1
   EndDo
EndDo

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ImprCab   ³ Autor ³ Fernando Machima      ³ Data ³ 16-05-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza a impressao do cabecalho dos certificados de retencao³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImprCab()

Local cNome     
Local cCEP      
Local cEndereco 
Local cMun      
Local cEstado  
Local cCGC     
Local cNroIb   
Local cNomeCGC := FieldDic("A1_CGC",SD_FTITLE,"SA1")
Local cNroCert  := Trim(SFE->FE_NROCERT)     
Local cCompany  := CompanyInfo("Company")
Local cCNPJComp := CompanyInfo("M0_CNPJ")

dbSelectArea("SA1")
DbSetOrder(1)
dbSeek(SFE->FE_PESSOA) 

cNome     := SA1->A1_NOME
cCEP      := SA1->A1_CEP
cEndereco := SA1->A1_END
cMun      := SA1->A1_MUN
cEstado   := SA1->A1_EST
cCGC      := SA1->A1_CGC
cNroIb    := SA1->A1_NROIB 
        
@ 02,000 PSAY Replicate("-",78)
@ 03,000 PSAY STR0018 //"1 |                      IMPOSTO SOBRE INGRESSOS BRUTOS"
@ 04,000 PSAY STR0019 //"                             Comprovante de Retencao"
@ 05,000 PSAY Replicate("-",78)
@ 06,000 PSAY STR0020+cNroCert //"                              Nro. 0000 00"
@ 07,000 PSAY Replicate("-",78)

@ 08,000 PSAY STR0004 //"2 | Agente de retencao"
@ 09,000 PSAY Replicate("-",78)
@ 10,003 PSAY STR0005+cNomeCGC //"Numero de "
@ 11,014 PSAY cCNPJComp
@ 12,003 PSAY STR0007 //"Razao Social"
@ 13,014 PSAY cCompany
@ 14,000 PSAY Replicate("-",78)
@ 15,000 PSAY STR0008 //"3 | Dados do Contribuinte Sujeito a Retencao"
@ 16,000 PSAY Replicate("-",78)
@ 17,003 PSAY STR0009+cNomeCGC //"Nro de "
@ 18,014 PSAY Substr(cCGC,1,2)+"-"+Substr(cCGC,3,8)+"-"+Substr(cCGC,11,1)
@ 19,003 PSAY STR0010 //"Nro de Inscricao a Ingressos Brutos : "
@ 20,014 PSAY cNroIb PICTURE FieldDic("A1_NROIB",SD_FPICTURE,"SA1")
@ 21,003 PSAY STR0011 //"Razao Social : "
@ 22,014 PSAY cNome
@ 23,003 PSAY STR0012 //"Domicilio : "
@ 24,014 PSAY Substr(cEndereco,1,25) + "   ("+ Trim(cCEP) + ")  - " +Substr(cMun,1,20)+" - "+cEstado
@ 25,000 PSAY Replicate("-",78)
@ 26,000 PSAY STR0013 //"4 | Datos da Operacao"
@ 27,000 PSAY Replicate("-",78)
@ 28,000 PSAY STR0014 //"| Tipo |   Nro de    | Data de  | N.Comprov.que  |  Base    | Aliq.|Retencao |"
@ 29,000 PSAY STR0017 //"| Comp.| Comprovante | Operacao | Orig. a Reten  |Tributavel|      |         |"
@ 30,000 PSAY Replicate("-",78)
nLin := 31

DbSelectArea("SFE")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ImprRod   ³ Autor ³ Fernando Machima      ³ Data ³ 16-05-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza a impressao do cabecalho dos certificados de retencao³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImprRod(nTotalRet,nTotBase)

@ nLin,000 PSAY STR0021 //"|                                                                            |"
nLin  :=  nLin+1
@ nLin,000 PSAY STR0022+Str(nTotBase,18,2) //"|                                 Total "
@ nLin,067 PSAY nTotalRet PICTURE "@E 999,999.99"
@ nLin,077 PSAY "|"
nLin:=nLin+1
@ nLin,000 PSAY Replicate("-",78)
@ nLin+1,000 PSAY STR0015 //"5 | Observacoes"
@ nLin+2,000 PSAY Replicate("-",78)
@ nLin+7,000 PSAY Replicate("-",78)
@ nLin+8,000 PSAY "6 |"
@ nLin+9,000 PSAY Replicate("-",78)
@ nLin+16,004 PSAY Replicate("-",22) 
@ nLin+16,045 PSAY Replicate("-",30)
@ nLin+17,007 PSAY STR0016 //"Local e Data                               Assinatura e Carimbo     "
@ nLin+18,000 PSAY Replicate("-",78)

DbSelectArea("SFE")

Return
