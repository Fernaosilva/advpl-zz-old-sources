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
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³U_AmbGra1 º Autor ³ ROGERIO FARO      º Data ³Fevereiro/2004º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ficha Ambulatorial Para impressao Lazer / Jato de Tinta    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo Gestao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function fichaamb(nQtdImp)

 LOCAL   nQImp   := 1
 PRIVATE oFont8  := TFont():New("Arial"      ,9,18 ,.T.,.T.,5,.T.,5,.T.,.F.)
 PRIVATE oFont11 := TFont():New("Courier New",10,9 ,.T.,.T.,5,.T.,5,.T.,.F.)
 PRIVATE oFont12 := TFont():New("Courier New",12,-14,.T.,.T.,5,.T.,5,.T.,.F.)
 PRIVATE oFont13 := TFont():New("Courier New",12,-13,.T.,.F.,5,.T.,5,.T.,.F.)

 IF cPreview == "S"
  oPrint:=TMSPrinter():New("Ficha de Atendimento Ambulatorial")
  oPrint:SetPortrait()   			//** Para Imprimir em Formato Retrato
  oPrint:Setup()         			//** Para Configurar Impressora
 Endif

 For nQImp := 1 To nQtdImp
  nlin := 700
  IF cPreview == "N"
   oPrint:=TMSPrinter():New("Ficha de Atendimento Ambulatorial")
  Endif
  oPrint:SetPortrait()   			//** Para Imprimir em Formato Retrato
  oPrint:StartPage()     			//** Inicia uma Nova Pagina
  
  IF File("logo_hsp.bmp")
   oPrint:SayBitmap( 115,70,"logo_hsp.bmp", 600, 200 )
  Else
   oPrint:Say(115,70,"logo_hsp.bmp",oFont10 )
  Endif

  oPrint:Say(0350,0070,PADC(aDadosEmp[2] + " - " + aDadosEmp[4] + "/" + aDadosEmp[5], 80), oFont13) 

  oPrint:Line(0400,0070,0400,2200)
  oPrint:Box(0450,0070,0900,2200)
  oPrint:Line(0450,0800,0900,0800)
  oPrint:Say(0200,1000,"SERVICO DE URGENCIA",oFont8) 

  nLin := 480

  oPrint:Say(nlin,100,"Registro.: " + GAD->GAD_REGATE, oFont12)  
  oPrint:Say(nlin,850,"Paciente.: " + PadR(AllTrim(GAD->GAD_REGGER) + "-" + AllTrim(GAD->GAD_NOME), 39), oFont12) 
  nLin := nLin + 50
 
  oPrint:Say(nlin,100,"Data.....: " + DTOC(GAD->GAD_DATATE), oFont12) 
  oPrint:Say(nlin,850,"Endereço.: " + PadR(AllTrim(POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_END")), 39), oFont12) 
  nLin := nLin + 100
 
  oPrint:Say(nlin,100,"Hora.....: " + GAD->GAD_HORATE, oFont12)
  oPrint:Say(nlin,850,"Segurado.: " + PadR(AllTrim(GAD->GAD_TITCON), 39), oFont12)
  nLin := nLin + 50
 
  oPrint:Say(nlin,100,"Matricula: " + GAD->GAD_NRCART, oFont12) 
  oPrint:Say(nlin,850,"Convênio.: " + PadR(AllTrim(GAD->GAD_CODCON) + "-" + AllTrim(POSICIONE("GA9", 1, XFILIAL("GA9") + GAD->GAD_CODCON, "GA9_NOME")), 39), oFont12) 
  nLin := nLin + 100
   
  oPrint:Say(nlin,100,"Telefone.: " + POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_TEL"), oFont12) 
  oPrint:Say(nlin,850,"Médico...: " + PadR(AllTrim(GAD->GAD_CODCRM) + "-" + AllTrim(POSICIONE("SRA", 11, XFILIAL("SRA") + GAD->GAD_CODCRM,"RA_NOME")), 39), oFont12) 
  nLin := nLin + 50

  oPrint:Say(nlin,100,"Clínica..: " + cClinica, oFont12) 
  oPrint:Say(nlin,850,"Recepção.: " + PadR(AllTrim(Posicione("SX5", 1, xFilial("SX5") + "LA" + GAD->GAD_CODLOC, "X5_DESCRI")), 39), oFont12) 

  nLin := nLin + 100
  oPrint:Box(nLin,0070,nLin+1700,2200)

  nLin := nLin + 30


  IF cPreview == "N"
   oPrint:PRINT()
   oPrint:end()
   Ms_Flush() 
  ENDIF
 Next
Return(Nil)

