#include "Protheus.ch"
#include "TopConn.ch"
#include "HSPAHR87.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ HSPAHR87 º Autor ³ ROGERIO FARO       º Data ³  02/09/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Fichas de Atendimentos                        º±±
±±º          ³ Para Impressora Laser                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo Gestao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros a incluir no Sistema:                                    ³
//³ * MV_IMPTIPO | Caracter | Parametro que define o tipo de Impressao  ³
//³                         | que sera padrao (Grafico ou Texto)        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//-----------------------------------------------------------------------

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FICHA007 º Autor ³ ROGERIO FARO       º Data ³  04/09/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ficha de Controle e balanço hídrico                        º±±                          
±±º          ³ Para Impressora Laser                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo Gestao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FICHA007(nQtdImp)
 LOCAL nlin := 0, nQImp := 1
 Local lFicha	:= ExistBlock("Ficha007") 
 Local t := 0

 If lFicha
  Execblock("Ficha007",.f.,.f.,nQtdImp)
  Return(Nil)
 Endif       

 For nQImp := 1 To nQtdImp
  nLin := 2800
  IF cPreview == "N"
   oPrint:=TMSPrinter():New(STR0001)
  Endif
  oPrint:SetLandscape()  			//** Para Imprimir em Formato Paisagem
  oPrint:StartPage()     			//** Inicia uma Nova Pagina

  IF File("logo_hsp.bmp")
   oPrint:SayBitmap( 115,70,"logo_hsp.bmp", 600, 200 )
  Else
   oPrint:Say(115,70,"logo_hsp.bmp",oFont10 )
  Endif

  oPrint:Say(0100,0950,aDadosEmp[2]+" - "+aDadosEmp[3]  + STR0007 + aDadosEmp[7] + STR0003 + aDadosEmp[8],oFont8)
  oPrint:Say(0170,1000,STR0004 + aDadosEmp[6] + " - " + aDadosEmp[4] + " - " + aDadosEmp[5] + STR0012 + aDadosEmp[9],oFont8) // "CEP: " // " - CNPJ: "
  oPrint:Say(0230,1100,STR0016,oFont10) // "FOLHA DE CONTROLE E BALANÇO HÍDRICO"
  oPrint:Say(0380,0080,STR0017 + GAD->GAD_REGATE,oFont12)   // "Data da Admissão: ____/____/____                                 Registro: "
  oPrint:Box(0450,0070,1730,3200)
  oPrint:Say(0455,0080,STR0009+GAD->GAD_NOME + STR0015 + GAD->GAD_QUAINT+"/"+GAD->GAD_LEIINT,oFont12)  // "Nome: " // "            Leito: "
  oPrint:Line(0500,0070,0500,3200)  
  oPrint:Line(0550,0470,0550,3200)  
  oPrint:Line(0500,0270,1730,0270)  // 1
  oPrint:Line(0500,0470,1730,0470)  // 2
  oPrint:Line(0550,0640,1730,0640)  // 3
  oPrint:Line(0550,0840,1730,0840)  // 4
  oPrint:Line(0500,1040,1730,1040)  // 5
  oPrint:Line(0630,1040,0630,1770)  // 6
  oPrint:Line(0630,1140,1730,1140)  // 7
  oPrint:Line(0550,1340,1730,1340)  // 8
  oPrint:Line(0630,1500,1730,1500)  // 9
  oPrint:Line(0630,1650,1730,1650)  // 10
  oPrint:Line(0550,1770,1730,1770)  // 11
  oPrint:Line(0500,1950,1730,1950)  // 12

  oPrint:Say(0510,0500,STR0018,oFont6)  // "SANGUE-PLASMA EXPANSORES"
  oPrint:Say(0510,1450,STR0019,oFont6)  //  "ÁGUA"
  oPrint:Say(0510,2500,STR0020,oFont6)  //  "SINAIS VITAIS"
  oPrint:Say(0580,0130,STR0010,oFont7)  // "DATA"
  oPrint:Say(0580,0330,STR0011,oFont7)  // "HORA"
  oPrint:Say(0580,0505,STR0021,oFont7)  // "Admi-"
  oPrint:Say(0580,0700,STR0022,oFont7)  // "Elimi-"
  oPrint:Say(0580,0870,STR0023,oFont7)  // "Balanço"
  oPrint:Say(0620,0495,STR0024,oFont7)  // "nistrado"
  oPrint:Say(0620,0700,STR0025,oFont7)  // "nado"
  oPrint:Say(0570,1070,STR0026,oFont7)  // "Administrada"
  oPrint:Say(0570,1500,STR0027,oFont7)  // "Eliminada"
  oPrint:Say(0580,1790,STR0023,oFont7)  // "Balanço"

  oPrint:Say(0635,1055,STR0029,oFont6)  // "Oral"
  oPrint:Say(0635,1180,STR0030,oFont6)  // "Perenteral"
  oPrint:Say(0635,1355,STR0031,oFont6)  // "Urinária"
  oPrint:Say(0635,1520,STR0032,oFont6)  // "Digest."
  oPrint:Say(0635,1675,STR0033,oFont6)  // "Outras"

  oPrint:Line(0550,2100,1730,2100)       
  oPrint:Line(0550,2200,1730,2200)       
  oPrint:Line(0550,2300,1730,2300)       
  oPrint:Line(0550,2450,1730,2450)       
  oPrint:Line(0550,2550,1730,2550)       
  oPrint:Line(0550,2650,1730,2650)       
  oPrint:Line(0550,2750,1730,2750)       
  oPrint:Line(0550,2850,1730,2850)       
  oPrint:Line(0550,2950,1730,2950)       

  oPrint:Say(0580,1965,STR0034,oFont7)  // "Tempe-"
  oPrint:Say(0620,1970,STR0035,oFont7)  // "ratura"
  oPrint:Say(0580,2110,STR0036,oFont6)  // "Pulso"
  oPrint:Say(0580,2210,STR0037,oFont6)  // "Respi-"
  oPrint:Say(0620,2210,STR0038,oFont6)  // "ração"
  oPrint:Say(0580,2310,STR0039,oFont6)  // "Pressão"
  oPrint:Say(0620,2330,STR0040,oFont6)  // "V.C."
  oPrint:Say(0580,2460,STR0041,oFont6)  // "Peso"
  oPrint:Say(0580,2560,STR0042,oFont6)  // "Altura"
  oPrint:Say(0580,2665,STR0043,oFont6)  // "C.A."
  oPrint:Say(0580,2765,STR0044,oFont6)  // "P.C."
  oPrint:Say(0580,2865,STR0045,oFont6)  // "P.T."
  oPrint:Say(0580,2970,STR0046,oFont6)  // "Hemogli"
  oPrint:Say(0620,2985,STR0047,oFont6)  // "cotest"

  nLin:= 0670
  FOR T = 1 TO 16
   oPrint:Line(nLin,0070,nLin,3200)
   nLin := nLin + 65
  next

  oPrint:Say(1740,1250,STR0048,oFont8)   // "PROCEDIMENTOS ESPECIAIS"
  oPrint:Box(1800,0070,2250,3200)
  nLin:= 1860
  FOR T = 1 TO 6
   oPrint:Line(nLin,0070,nLin,3200)
   nLin := nLin + 65
  next

  nLin:= 350 
  FOR T = 1 TO 9
   oPrint:Line(1800,nLin,2250,nLin)
   nLin := nLin + 310
  next
  oPrint:Say(1810,0080,STR0049,oFont7)  // "Procedimentos"
  oPrint:Say(1875,0080,STR0050,oFont7)  // "Equipo PVC"
  oPrint:Say(1940,0080,STR0051,oFont7)  // "Acess. Resp."
  oPrint:Say(2005,0080,STR0052,oFont7)  // "Acess. Nebul."
  oPrint:Say(2070,0080,STR0053,oFont7)  // "Cat. Nasal"
  oPrint:Say(2135,0080,STR0054,oFont7)  // "Sng/Sne"
  oPrint:Say(2200,0080,STR0055,oFont7)  // "Sonda Vesical"
  oPrint:Say(1810,1605,STR0049,oFont7)  // "Procedimentos"
  oPrint:Say(1875,1605,STR0056,oFont7)  // "Traqueostomia"
  oPrint:Say(1940,1605,STR0057,oFont7)  // "Intra Cath D"
  oPrint:Say(2005,1605,STR0058,oFont7)  // "Intra Cath E"
  oPrint:Say(2070,1605,STR0059,oFont7)  // "Flebotomia"
  oPrint:Say(2135,1605,STR0060,oFont7)  // "Drenotorácico"
  oPrint:Say(2200,1605,STR0061,oFont7)  // "Entub. Traqueal"
  oPrint:Say(1810,0390,STR0163,oFont7)  // "Data Inst."
  oPrint:Say(1810,0700,STR0164,oFont7)  // "Nº. Dias"
  oPrint:Say(1810,1010,STR0165,oFont7)  // "Data Troca"
  oPrint:Say(1810,1320,STR0166,oFont7)  // "Assinatura"
  oPrint:Say(1810,1940,STR0163,oFont7)  // "Data Inst."
  oPrint:Say(1810,2250,STR0164,oFont7)  // "Nº. Dias"
  oPrint:Say(1810,2560,STR0165,oFont7)  // "Data Troca"
  oPrint:Say(1810,2870,STR0166,oFont7)  // "Assinatura"

  oPrint:endpage()
  IF cPreview == "N"
   oPrint:PRINT()
   oPrint:end()
   Ms_Flush() 
  ENDIF

 Next 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FICHA008 º Autor ³ ROGERIO FARO       º Data ³  04/09/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Autorização                                                º±±
±±º          ³ Para Impressora Laser                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo Gestao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FICHA008(nQtdImp)
 LOCAL nlin := 0, nQImp := 1
 Local lFicha	:= ExistBlock("Ficha008") 

 If lFicha
  Execblock("Ficha008",.f.,.f.,nQtdImp)
  Return(Nil)
 Endif       

 For nQImp := 1 To nQtdImp
  nLin := 2800
  IF cPreview == "N"
   oPrint:=TMSPrinter():New(STR0001)
  Endif
  oPrint:SetPortrait()   			//** Para Imprimir em Formato Retrato
  oPrint:StartPage()     			//** Inicia uma Nova Pagina

  IF File("logo_hsp.bmp")
   oPrint:SayBitmap( 115,200,"logo_hsp.bmp", 600, 200 )
  Else
   oPrint:Say(115,200,"logo_hsp.bmp",oFont10 )
  Endif

  oPrint:Line(3100,0100,3100,2200)           
  oPrint:Say(3110,0100,aDadosEmp[2]+" - "+aDadosEmp[3] + STR0007 + aDadosEmp[7] + STR0003 + aDadosEmp[8]+ ; // " - Fone: " // " - Fax: "
                       STR0008 + aDadosEmp[6] + " - " + aDadosEmp[4] + " - " + aDadosEmp[5] + STR0012 + aDadosEmp[9],oFont6) // "- CEP: " // " - CNPJ: "
  oPrint:Say(3150,0500,STR0013,oFont6) // "Certificado Fins Filantrópicos - Processo 44006.002144/97-02 - U PUB.-FED.DEC. 64.412-280469"

  oPrint:Say(0700,1000,STR0062,oFont10 ) // "AUTORIZAÇÃO"

  oPrint:Say(1000,200,STR0063 + PadR(AllTrim(GAD->GAD_NOME), 71, ".") + ",",oFont12) // "Eu, "
  oPrint:Say(1070,200,STR0064 + PadR(AllTrim(aDadosEmp[1]), 55, ".") + STR0065,oFont12) // "Autorizo o " // ", a enviar"
  oPrint:Say(1140,200,STR0066,oFont12) // "cópias de documentos do meu prontuário, a auditoria do convênio,do qual faço"
  oPrint:Say(1210,200,STR0067,oFont12) // "parte  relativas  ao  período  em  que estive internado nesse hospital, para"
  oPrint:Say(1280,200,STR0068,oFont12) // "efeito de análise médico-financeira."

  oPrint:Say(1520,0600,aDadosEmp[4]+", "+strzero(DAY(ddatabase),2,0) + STR0014 + MesExtenso(ddatabase) + STR0014 + strzero(year(ddatabase),4,0),oFont12) // " de "
  oPrint:Say(2000,0600,STR0069,oFont12) // "Nome:_____________________________________"
  oPrint:Say(2100,0600,STR0070,oFont12) // "R.G.:______________________"

  oPrint:endpage()
  IF cPreview == "N"
   oPrint:PRINT()
   oPrint:end()
   Ms_Flush() 
  ENDIF
 NEXT
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FICHA009 º Autor ³ ROGERIO FARO       º Data ³  04/09/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Laudo Médico para Emissão de AIH                           º±±
±±º          ³ Para Impressora Laser                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo Gestao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FICHA009(nQtdImp)
 LOCAL nlin 	:= 380
 LOCAL nQImp 	:= 1
 LOCAL aCoords1	:= {0060,0150,0210,0200}
 LOCAL aCoords2	:= {0110,0100,0160,0250}
 LOCAL oBrush   := TBrush():New("",RGB(0,0,0))
 LOCAL cDirClin	:= AllTrim(GetMv("MV_DIRCLIN")) 
 Local lFicha	:= ExistBlock("Ficha009") 
 Local t := 0

 If lFicha
  Execblock("Ficha009",.f.,.f.,nQtdImp)
  Return(Nil)
 Endif       

 For nQImp := 1 To nQtdImp
  IF cPreview == "N"
   oPrint:=TMSPrinter():New(STR0001)
  Endif
  oPrint:SetPortrait()   			//** Para Imprimir em Formato Retrato
  oPrint:StartPage()     			//** Inicia uma Nova Pagina

  oPrint:Box(0050,0050,1460,2250)
  oPrint:Line(0220,0050,0220,2250)  
  oPrint:Say(0240,0850,STR0167,oFont7)//	"LAUDO MÉDICO PARA EMISSÃO DE AIH"

  oPrint:Line(0300,0050,0300,2250)  
  oPrint:Say(0310,0065,STR0168,oFont0)  //"01-Número do Laudo:"
  oPrint:Say(0310,0815,STR0169,oFont0)  //"02-Número da Autorização - PPI"
  oPrint:Say(0310,1515,STR0170,oFont0) //"03-Número do Pedido de Vaga"

  FOR T = 1 TO 12
   oPrint:Line(nLin,0050,nLin,2250)                
   nlin := nlin + 90
  next
  oPrint:Say(0390,0065,STR0171,oFont0)  //"04-Unidade de Origem:"
  oPrint:Say(0420,0165,aDadosEmp[1],oFont7)  
  oPrint:Say(0390,1215,STR0172,oFont0) //"05-Código"
  oPrint:Say(0390,1515,STR0173,oFont0) //"06-CNPJ Nº.:"
  oPrint:Say(0420,1615,aDadosEmp[9],oFont7)  
  oPrint:Say(0480,0065,STR0174,oFont0) //"07-Unidede de Destino:"
  oPrint:Say(0480,1215,STR0175,oFont0)  //"08-Código"
  oPrint:Say(0480,1515,STR0176,oFont0)  //"09-CNPJ Nº.:"

  oPrint:Say(0570,0065,STR0177,oFont0)  //"10-Nome do Paciente:"
  oPrint:Say(0600,0100,GAD->GAD_REGGER + "-" + GAD->GAD_NOME,oFont7)  

  oPrint:Say(0570,1515,STR0178,oFont0)  //"No. do Atendimento"
  oPrint:Say(0600,1615,GAD->GAD_REGATE,oFont7)  

  oPrint:Say(0660,0065,STR0179,oFont0)  //"Idade:"
  oPrint:Say(0690,0100,str(Calc_anos(GBH->GBH_DTNASC, GAD->GAD_DATATE)),oFont7)  

  oPrint:Say(0660,0915,STR0180,oFont0) //"11-Data do Nascimento:"
  oPrint:Say(0690,0950,DTOC(GBH->GBH_DTNASC),oFont7)  

  oPrint:Say(0660,1615,STR0181,oFont0) //"12-Sexo:"
  oPrint:Say(0690,1650,IIF(POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_SEXO")=="0",STR0005,STR0006),oFont7)  // "Masculino","Feminino"

  oPrint:Say(0750,0065,STR0182,oFont0)  //"13-Endereço:"
  oPrint:Say(0780,0100,POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_END"),oFont7)  
  
  oPrint:Say(0750,1615,STR0183,oFont0)   //"14-Cep:"
  oPrint:Say(0780,1650,TRANSFORM(POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_CEP"), "@R 99999-99"),oFont7)    

  oPrint:Say(0840,0065,STR0184,oFont0)  //"15-Município:"
  oPrint:Say(0870,0100,POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_MUN"),oFont7) 

  oPrint:Say(0840,0915,STR0185,oFont0)  //"Bairro:"
  oPrint:Say(0870,0950,POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_BAIRRO"),oFont7)

  oPrint:Say(0840,1615,STR0186,oFont0)   //"16-UF:"
  oPrint:Say(0870,1650,POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_EST"),oFont7)  

  oPrint:Say(0930,0065,STR0187,oFont0)  //"Tipo Doc.:"

  oPrint:Say(0930,0915,STR0188,oFont0)  //"17-Número do Documento:"
  oPrint:Say(0960,0950,POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_RG"),oFont7)  

  oPrint:Say(1020,0065,STR0189,oFont0)  //"18-Nome do Responsável.:"
  oPrint:Say(1050,0100,GAD->GAD_NOMRES,oFont7)  

  oPrint:Say(1110,0065,STR0190,oFont0)  //"19-CPF Médico Solicitante:"
  oPrint:Say(1110,1140,STR0191,oFont0) //"20-Número do Leito:"
  oPrint:Say(1140,1240,GAD->GAD_QUAINT+"/"+GAD->GAD_LEIINT,oFont7)  
  oPrint:Say(1110,1715,STR0192,oFont0)  //"21-Enfermaria Nº.:"
  oPrint:Say(1200,0065,STR0193,oFont0)  //"22-Caráter da internação:"
  oPrint:Say(1200,0590,STR0194,oFont0)//"23-Data da Internação:"
  oPrint:Say(1230,0690,DTOC(GAD->GAD_DATATE),oFont7)    
  oPrint:Say(1200,1140,STR0195,oFont0)  //"24-CPF Diretor Clínico:"
  oPrint:Say(1230,1240,TRANSFORM(Posicione("SRA", 11, xFilial("SRA") + cDirClin, "RA_CIC" ), "@R 999.999.999-99"),oFont7)    
  oPrint:Say(1290,0065,STR0196,oFont0)  //"25-Funcionário de Contato do Hospital"
  oPrint:Say(1290,1140,STR0197,oFont0)//"26-Caráter da Solicitação"
  oPrint:Say(1330,1140,STR0198,oFont0)//"(  ) Auto Risco    (   ) Isolamento   (   ) U.T.I.   (   ) AIDS   (   ) Outros ___________________"
  oPrint:Say(1380,0120,STR0199,oFont6)  //"Preencher em caso de"
  oPrint:Say(1420,0125,STR0200,oFont6)  //"Acidente de Trânsito"
  oPrint:Say(1380,0515,STR0201,oFont0)  //"27-Causa Externa:"
  oPrint:Say(1380,1350,STR0202,oFont0)  //"28-CNPJ da Seguradora:"
  oPrint:Say(1420,0515,STR0203,oFont0)  //"29-Nº. do Bilhete:"
  oPrint:Say(1420,1350,STR0204,oFont0) //"30-Série:"

  oPrint:FillRect(aCoords1,oBrush)
  oPrint:FillRect(aCoords2,oBrush)
  oPrint:Say(0100,0300,STR0205,oFont8)   //"SUS - SISTEMA ÚNICO DE SAÚDE"
  oPrint:Say(0165,0450,STR0206,oFont12) //"Ministério da Saúde"
  oPrint:Say(0070,1200,STR207 + upper(HS_GETUF(aDadosEmp[5])),oFont8) 
  oPrint:Say(0125,1200,STR0208,oFont12)//"Secretaria Especial de Proteção Social" 
  oPrint:Say(0165,1300,STR0209,oFont12) //"Secretaria Executiva de Saúde"

  oPrint:Line(0050,1125,0220,1125)

  oPrint:Line(0380,1200,0560,1200)
  oPrint:Line(0300,0800,0380,0800)
  oPrint:Line(0300,1500,0650,1500)
  oPrint:Line(0650,1600,0920,1600)
  oPrint:Line(0650,0900,0740,0900)
  oPrint:Line(0830,0900,1010,0900)  
  oPrint:Line(1100,1125,1370,1125)  
  oPrint:Line(1190,0575,1280,0575)  
  oPrint:Line(1100,1700,1190,1700)  
  oPrint:Line(1370,0500,1460,0500)  

  oPrint:Box(1500,0050,3200,2250)
  oPrint:Line(1550,0050,1550,2250)  
  oPrint:Line(2650,0050,2650,2250)  
  oPrint:Line(2800,0050,2800,2250)  
  oPrint:Line(2900,0050,2900,2250)    
  oPrint:Line(3050,0050,3050,2250)  
  oPrint:Line(2800,1125,3200,1125)  
  oPrint:Line(2800,0400,2900,0400)  

  oPrint:Say(1515,0815,STR0210,oFont6)  //"LAUDO TÉCNICO E JUSTIFICATIVA DA INTERNAÇÃO"
  oPrint:Say(1600,0065,STR0211,oFont0)  //"31-Principais Sinais e Sintomas Clínicos"
  oPrint:Say(1900,0065,STR0212,oFont0) //"32-Condições que justificam a Internação"
  oPrint:Say(2200,0065,STR0213,oFont0)  //"33-Principais Resultados de Provas Diagnósticas"
  oPrint:Say(2500,0065,STR0214,oFont0)  //"34-Diagnóstico Inicial:"
  oPrint:Say(2500,1350,STR0215,oFont0)  //"35-CID do Diagnóstico Inicial"
  
  oPrint:Say(2670,0065,STR0216,oFont6)//"36-Clínica:"
  oPrint:Say(2670,0365,STR0217,oFont6)//"1-Cirúrgica  (  )"
  oPrint:Say(2670,0765,STR0218,oFont6)//"2-Obstétrica  (  )"
  oPrint:Say(2670,1165,STR0219,oFont6)//"3-Médica  (  )"
  oPrint:Say(2670,1565,STR0220,oFont6)//"4-F.P.T.  (  )"
  oPrint:Say(2670,1965,STR0221,oFont6)//"5-Psiquiátrica  (  )"
  oPrint:Say(2740,0365,STR0222,oFont6)//"6-Tsiopneumológica  (  )"
  oPrint:Say(2740,0765,STR0223,oFont6)//"7-Pediátrica  (  )"
  oPrint:Say(2740,1165,STR0224,oFont6)//"8-Reabilitação   (  )"
  oPrint:Say(2740,1565,STR0225,oFont6)//"9-Outros   (  )"
 
  
  oPrint:Say(2820,0065,STR0226,oFont6)//"37-Cód. do Procedimento:"
  oPrint:Say(2820,0415,STR0227,oFont6)//"Descrição:"
  oPrint:Say(2820,1140,STR0228,oFont6)//"38-Situação do Laudo"
  oPrint:Say(2860,1340,STR0229,oFont6)//"(   ) Cancelado      (   ) Autorizado     (   ) Mudança de Procedimento"
  oPrint:Say(2920,0065,STR0230,oFont6)//"39-Problema    (   ) Sim     (   ) Não                40-Tipo"
  oPrint:Say(2980,0065,STR0231,oFont6)//"41-Data da Emissão:"
  oPrint:Say(2920,1140,STR0232,oFont6)//"42-Médico Solicitante:"
  oPrint:Say(3070,0065,STR0233,oFont6)//"43-Diretor Clínico:"
  oPrint:Say(3070,1140,STR0234,oFont6)//"44-Médico Supervisor:"

  oPrint:Line(3015,1175,3015,2200)    
  oPrint:Line(3165,0100,3165,1075)    
  oPrint:Line(3165,1175,3165,2200)    

  oPrint:Say(3020,1600,STR0235,oFont0) //"Assinatura/Carimbo:"
  oPrint:Say(3170,0500,STR0235,oFont0) //"Assinatura/Carimbo:"
  oPrint:Say(3170,1600,STR0235,oFont0) //"Assinatura/Carimbo:"  

  oPrint:endpage()
  IF cPreview == "N"
   oPrint:PRINT()
   oPrint:end()
   Ms_Flush() 
  ENDIF
  
 Next 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FICHA010 º Autor ³ ROGERIO FARO       º Data ³  04/09/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Laudo Médico para Emissão de AIH                           º±±
±±º          ³ Para Impressora Laser                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo Gestao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FICHA010(nQtdImp)
 LOCAL nlin 	:= 380
 LOCAL nQImp 	:= 1
 LOCAL aCoords1	:= {0060,0150,0210,0200}
 LOCAL aCoords2	:= {0110,0100,0160,0250}
 LOCAL oBrush   := TBrush():New("",RGB(0,0,0))
 LOCAL cDirClin	:= AllTrim(GetMv("MV_DIRCLIN")) 
 Local lFicha	:= ExistBlock("Ficha010") 
 Local t := 0

 If lFicha
  Execblock("Ficha010",.f.,.f.,nQtdImp)
  Return(Nil)
 Endif       

 For nQImp := 1 To nQtdImp
  IF cPreview == "N"
   oPrint:=TMSPrinter():New(STR0001)
  Endif
  oPrint:SetPortrait()   			//** Para Imprimir em Formato Retrato
  oPrint:StartPage()     			//** Inicia uma Nova Pagina
//  oPrint:Setup()

  oPrint:Box(0050,0050,1460,2250)
  oPrint:Line(0220,0050,0220,2250)  
  oPrint:Say(0240,0850,STR0236,oFont7)//"LAUDO MÉDICO PARA EMISSÃO DE AIH"

  oPrint:Line(0300,0050,0300,2250)  
  oPrint:Say(0310,0065,STR0237,oFont0)  //"01-Número do Laudo:"
  oPrint:Say(0310,0815,STR0238,oFont0)  //"02-Número da Autorização - PPI"
  oPrint:Say(0310,1515,STR0239,oFont0) //"03-Número do Pedido de Vaga"

  FOR T = 1 TO 12
   oPrint:Line(nLin,0050,nLin,2250)                
   nlin := nlin + 90
  next
  oPrint:Say(0390,0065,STR0240,oFont0)  //"04-Unidade de Origem:"
  oPrint:Say(0420,0165,aDadosEmp[1],oFont7)  
  oPrint:Say(0390,1215,STR0241,oFont0) //"05-Código"
  oPrint:Say(0390,1515,STR0242,oFont0) //"06-CNPJ Nº.:"
  oPrint:Say(0420,1615,aDadosEmp[9],oFont7)  
  oPrint:Say(0480,0065,STR0243,oFont0) //"07-Unidede de Destino:"
  oPrint:Say(0480,1215,STR0244,oFont0)  //"08-Código"
  oPrint:Say(0480,1515,STR0245,oFont0)  //"09-CNPJ Nº.:"

  oPrint:Say(0570,0065,STR0246,oFont0)  //"10-Nome do Paciente:"
  oPrint:Say(0600,0100,GAD->GAD_REGGER + "-" + GAD->GAD_NOME,oFont7)  

  oPrint:Say(0570,1515,STR0247,oFont0)  //"No. do Atendimento"
  oPrint:Say(0600,1615,GAD->GAD_REGATE,oFont7)  

  oPrint:Say(0660,0065,STR0248,oFont0)  //"Idade:"
  oPrint:Say(0690,0100,str(Calc_anos(GBH->GBH_DTNASC, GAD->GAD_DATATE)),oFont7)  

  oPrint:Say(0660,0915,STR0249,oFont0) //"11-Data do Nascimento:"
  oPrint:Say(0690,0950,DTOC(GBH->GBH_DTNASC),oFont7)  

  oPrint:Say(0660,1615,STR0250,oFont0) //"12-Sexo:"
  oPrint:Say(0690,1650,IIF(POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_SEXO")=="0",STR0005,STR0006),oFont7)  // "Masculino","Feminino"

  oPrint:Say(0750,0065,STR0251,oFont0)  //"13-Endereço:"
  oPrint:Say(0780,0100,POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_END"),oFont7)  
  
  oPrint:Say(0750,1615,STR0252,oFont0)   //"14-Cep:"
  oPrint:Say(0780,1650,TRANSFORM(POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_CEP"), "@R 99999-99"),oFont7)    

  oPrint:Say(0840,0065,STR0253,oFont0)  //"15-Município:"
  oPrint:Say(0870,0100,POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_MUN"),oFont7) 

  oPrint:Say(0840,0915,STR0254,oFont0)  //"Bairro:"
  oPrint:Say(0870,0950,POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_BAIRRO"),oFont7)

  oPrint:Say(0840,1615,STR0255,oFont0)   //"16-UF:"
  oPrint:Say(0870,1650,POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_EST"),oFont7)  

  oPrint:Say(0930,0065,STR0256,oFont0)  //"Tipo Doc.:"

  oPrint:Say(0930,0915,STR0257,oFont0)  //"17-Número do Documento:"
  oPrint:Say(0960,0950,POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_RG"),oFont7)  

  oPrint:Say(1020,0065,STR0258,oFont0)  //"18-Nome do Responsável.:"
  oPrint:Say(1050,0100,GAD->GAD_NOMRES,oFont7)  

  oPrint:Say(1110,0065,STR0259,oFont0)  //"19-CPF Médico Solicitante:"
  oPrint:Say(1110,1140,STR0260,oFont0) //"20-Número do Leito:"
  oPrint:Say(1140,1240,GAD->GAD_QUAINT+"/"+GAD->GAD_LEIINT,oFont7)  
  oPrint:Say(1110,1715,STR0261,oFont0)  //"21-Enfermaria Nº.:"
  oPrint:Say(1200,0065,STR0262,oFont0)  //"22-Caráter da internação:"
  oPrint:Say(1200,0590,STR0263,oFont0)//"23-Data da Internação:"
  oPrint:Say(1230,0690,DTOC(GAD->GAD_DATATE),oFont7)    
  oPrint:Say(1200,1140,STR0264,oFont0)  //"24-CPF Diretor Clínico:"
  oPrint:Say(1230,1240,TRANSFORM(Posicione("SRA", 11, xFilial("SRA") + cDirClin, "RA_CIC" ), "@R 999.999.999-99"),oFont7)    
  oPrint:Say(1290,0065,STR0265,oFont0)  //"25-Funcionário de Contato do Hospital"
  oPrint:Say(1290,1140,STR0266,oFont0)//"26-Caráter da Solicitação"
  oPrint:Say(1330,1140,STR0267,oFont0)//"(  ) Auto Risco    (   ) Isolamento   (   ) U.T.I.   (   ) AIDS   (   ) Outros ___________________"
  oPrint:Say(1380,0120,STR0268,oFont6)  //"Preencher em caso de"
  oPrint:Say(1420,0125,STR0269,oFont6)  //"Acidente de Trânsito"
  oPrint:Say(1380,0515,STR0270,oFont0)  //"27-Causa Externa:"
  oPrint:Say(1380,1350,STR0271,oFont0)  //"28-CNPJ da Seguradora:"
  oPrint:Say(1420,0515,STR0272,oFont0)  //"29-Nº. do Bilhete:"
  oPrint:Say(1420,1350,STR0273,oFont0)  //"30-Série:"

  oPrint:FillRect(aCoords1,oBrush)
  oPrint:FillRect(aCoords2,oBrush)
  oPrint:Say(0100,0300,STR0274,oFont8)   //"SUS - SISTEMA ÚNICO DE SAÚDE"
  oPrint:Say(0165,0450,STR0275,oFont12) //"Ministério da Saúde"
  oPrint:Say(0070,1200,STR0276 + upper(HS_GETUF(aDadosEmp[5])),oFont8) //"GOVERNO DO ESTADO "
  oPrint:Say(0125,1200,STR0277,oFont12) //"Secretaria Especial de Proteção Social"
  oPrint:Say(0165,1300,STR0278,oFont12) //"Secretaria Executiva de Saúde"

  oPrint:Line(0050,1125,0220,1125)

  oPrint:Line(0380,1200,0560,1200)
  oPrint:Line(0300,0800,0380,0800)
  oPrint:Line(0300,1500,0650,1500)
  oPrint:Line(0650,1600,0920,1600)
  oPrint:Line(0650,0900,0740,0900)
  oPrint:Line(0830,0900,1010,0900)  
  oPrint:Line(1100,1125,1370,1125)  
  oPrint:Line(1190,0575,1280,0575)  
  oPrint:Line(1100,1700,1190,1700)  
  oPrint:Line(1370,0500,1460,0500)  

  oPrint:Box(1530,0050,1600,0300)    /// box 
  oPrint:Line(1550,0130,1600,0130) 
  oPrint:Line(1550,0210,1600,0210) 
  oPrint:Say(1500,0065,STR0136,oFont0)  // "INTERNAÇÃO"
  oPrint:Box(1530,0310,1600,0560)            
  oPrint:Line(1550,0390,1600,0390) 
  oPrint:Line(1550,0470,1600,0470) 
  oPrint:Say(1500,0325,STR0137,oFont0)    // "ALTA"
  oPrint:Box(1530,0570,1600,0870)
  oPrint:Say(1500,0585,STR0138,oFont0)  // "NOVO PROCED."
  oPrint:Box(1530,0880,1600,1180)
  oPrint:Say(1500,0895,STR0139,oFont0)  // "DIAS UTI AUT."
  oPrint:Box(1530,1190,1600,1260)
  oPrint:Say(1500,1205,STR0140,oFont0)  // "AC"
  oPrint:Box(1530,1270,1600,1440)
  oPrint:Say(1500,1285,STR0141,oFont0)    // "PARTO"
  oPrint:Box(1530,1450,1600,1520)
  oPrint:Say(1500,1465,STR0142,oFont0)    // "MO"
  oPrint:Box(1530,1530,1600,1790)
  oPrint:Say(1500,1545,STR0143,oFont0)    // "Material/Medicamento"
  oPrint:Box(1530,1800,1600,2010)
  oPrint:Say(1500,1815,STR0144,oFont0)     // "CID"
  oPrint:Box(1530,2020,1600,2170) 
  oPrint:Say(1500,2035,STR0145,oFont0)    // "CID II"
  oPrint:Box(1530,2180,1600,2250)
  oPrint:Say(1500,2195,STR0146,oFont0)    // "ALA"

  oPrint:Box(1650,0050,2200,2250)
  oPrint:Line(1700,0050,1700,2250)  
  oPrint:Line(1800,0050,1800,2250)  
  oPrint:Line(1900,0050,1900,2250)    
  oPrint:Line(2000,0050,2000,2250)  
  oPrint:Line(2100,0050,2100,2250)  

  oPrint:Say(1670,0065,STR0147,oFont0)  // "TIPO"
  oPrint:Say(1670,0715,STR0147,oFont0)  
  oPrint:Say(1670,1140,STR0147,oFont0)      
  oPrint:Say(1670,1540,STR0147,oFont0)  
  oPrint:Say(1670,1940,STR0147,oFont0)  

  oPrint:Say(1670,0450,STR0148,oFont0)  // "Dias/Procedimento"

  oPrint:Say(1670,0250,STR0149,oFont0)  // "CRM"
  oPrint:Say(1670,0950,STR0149,oFont0)  
  oPrint:Say(1670,1300,STR0149,oFont0)      
  oPrint:Say(1670,1700,STR0149,oFont0)  
  oPrint:Say(1670,2100,STR0149,oFont0)  


  oPrint:Line(1650,0150,2200,0150)  
  oPrint:Line(1650,0400,2200,0400)     
  oPrint:Line(1650,0700,2200,0700)   
  oPrint:Line(1650,0800,2200,0800)   
  oPrint:Line(1650,1125,2200,1125)   
  oPrint:Line(1650,1225,2200,1225)   

  oPrint:Line(1650,1525,2200,1525)   
  oPrint:Line(1650,1625,2200,1625)   
  oPrint:Line(1650,1925,2200,1925)   
  oPrint:Line(1650,2025,2200,2025)   

  oPrint:Box(2220,2000,2300,2250)
  oPrint:Say(2250,1850,STR0150,oFont)   // "SOMA TIPOS"
  
  oPrint:Box(2400,0050,2700,0950)

  oPrint:Box(2400,0975,2700,1275)
  oPrint:Box(2400,1300,2700,1600)
  oPrint:Box(2400,1625,2700,1925)
  oPrint:Box(2400,1950,2700,2250)
                                      
  oPrint:Say(2300,0300,STR0151,oFont7)  // "ÓRTESE E PRÓTESE"
  oPrint:Say(2300,1500,STR0152,oFont7)  // "EXAMES"

  oPrint:Say(2370,0065,STR0153,oFont)  // "SADT"
  oPrint:Say(2370,0200,STR0154,oFont)  // "PROCEDIMENTO"
  oPrint:Say(2370,0465,STR0155,oFont)  // "QTDE"
  oPrint:Say(2370,0600,STR0156,oFont)  // "Nota Fiscal"

  oPrint:Say(2370,0995,STR0157,oFont)  // "COD."
  oPrint:Say(2370,1095,STR0155,oFont)  // "QTDE"
  oPrint:Say(2370,1195,STR0153,oFont)  // "SADT"

  oPrint:Say(2370,1315,STR0157,oFont)  
  oPrint:Say(2370,1415,STR0155,oFont)  
  oPrint:Say(2370,1515,STR0153,oFont)  // "SADT"

  oPrint:Say(2370,1645,STR0157,oFont)  
  oPrint:Say(2370,1745,STR0155,oFont)  
  oPrint:Say(2370,1845,STR0153,oFont)  // "SADT"

  oPrint:Say(2370,1965,STR0157,oFont)  
  oPrint:Say(2370,2065,STR0155,oFont)  
  oPrint:Say(2370,2165,STR0153,oFont)  // "SADT"

  oPrint:Line(2500,0050,2500,0950)   
  oPrint:Line(2600,0050,2600,0950)   
  oPrint:Line(2400,0150,2700,0150)   
  oPrint:Line(2400,0450,2700,0450)   
  oPrint:Line(2400,0550,2700,0550)   

  oPrint:Line(2500,0975,2500,1275)   
  oPrint:Line(2600,0975,2600,1275)   
  oPrint:Line(2400,1075,2700,1075)   
  oPrint:Line(2400,1175,2700,1175)   

  oPrint:Line(2500,1300,2500,1600)   
  oPrint:Line(2600,1300,2600,1600)   
  oPrint:Line(2400,1400,2700,1400)   
  oPrint:Line(2400,1500,2700,1500)   
 
  oPrint:Line(2500,1625,2500,1925)   
  oPrint:Line(2600,1625,2600,1925)   
  oPrint:Line(2400,1725,2700,1725)   
  oPrint:Line(2400,1825,2700,1825)   

  oPrint:Line(2500,1950,2500,2250)   
  oPrint:Line(2600,1950,2600,2250)   
  oPrint:Line(2400,2050,2700,2050)   
  oPrint:Line(2400,2150,2700,2150)   

  oPrint:Box(2750,0250,2830,0350)  
  oPrint:Say(2770,0050,STR0158,oFont6)  // "SOMA SADT"
  
  oPrint:Box(2750,0750,2830,0850)  
  oPrint:Say(2770,0450,STR0159,oFont6)  // "SOMA QUANTIDADE"
  
  oPrint:Box(2750,1250,2830,1450)
  oPrint:Say(2770,1000,STR0160,oFont6)  // "SOMA CÓDIGO"
  
  oPrint:Box(2750,1650,2830,1850)
  oPrint:Say(2770,1500,STR0161,oFont6)  // "SOMA QTD"
  
  oPrint:Box(2750,2050,2830,2250)
  oPrint:Say(2770,1880,STR0162,oFont6)  // "SOMA SADT"

  oPrint:endpage()
  IF cPreview == "N"
   oPrint:PRINT()
   oPrint:end()
   Ms_Flush() 
  ENDIF
Next 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FICHA011 º Autor ³ ROGERIO FARO       º Data ³Novembro/2003º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ficha Atendimento Ambulatorial SUS                         º±±
±±º          ³ Para Impressora Laser                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo Gestao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FICHA011(nQtdImp)
// LOCAL nlin 	:= 380
 LOCAL nQImp 	:= 1
 LOCAL aCoords1	:= {0060,0150,0210,0200}
 LOCAL aCoords2	:= {0110,0100,0160,0250}
 LOCAL oBrush   := TBrush():New("",RGB(0,0,0))
 Local lFicha	:= ExistBlock("Ficha011") 

 If lFicha
  Execblock("Ficha011",.f.,.f.,nQtdImp)
  Return(Nil)
 Endif       

 For nQImp := 1 To nQtdImp
  IF cPreview == "N"
   oPrint:=TMSPrinter():New(STR0001)
  Endif
  oPrint:SetPortrait()   			//** Para Imprimir em Formato Retrato
  oPrint:StartPage()     			//** Inicia uma Nova Pagina

  oPrint:Box(0050,0050,3200,2250)   // Box que circunda pagina
  oPrint:Line(0220,0050,0220,2250)  // Linha que divide Cabecalho
  oPrint:Line(0050,1125,0220,1125)  // linha que divide cabecalho ao meio

  oPrint:Say(0230,0800,STR0279,oFont8) //"Atendimento Medico Ambulatorial"

  oPrint:Line(0290,0050,0290,2250)
  oPrint:Say(0300,0070,STR0280,oFont0) //"Unidade:"
  oPrint:Say(0330,0100,aDadosEmp[1],oFont7)  
  oPrint:Say(0300,1000,STR0281,oFont0)  //"Endereco:"
  oPrint:Say(0330,1030,aDadosEmp[2]+" - "+aDadosEmp[3] + " - " + aDadosEmp[4] + " - " + aDadosEmp[5],oFont7)  

  oPrint:Line(0370,0050,0370,2250)  
  oPrint:Say(0380,0070,STR0282,oFont0) //"Paciente:"
  oPrint:Say(0410,0100,GAD->GAD_NOME,oFont7)  
  oPrint:Say(0380,0900,STR0283,oFont0)  //"Idade:"
  oPrint:Say(0410,0930,Alltrim(str(Calc_anos(GBH->GBH_DTNASC, GAD->GAD_DATATE))),oFont7)  
  oPrint:Say(0380,1400,STR0284,oFont0)  //"Data Nascimento:"
  oPrint:Say(0410,1430,DTOC(GBH->GBH_DTNASC),oFont7)  
  oPrint:Say(0380,1900,STR0285,oFont0)  //"Sexo:"
  oPrint:Say(0410,1930,IIF(POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_SEXO")=="0",STR0005,STR0006),oFont7)  
  oPrint:Say(0450,0070,STR0286,oFont0)  //"Endereco:"
  oPrint:Say(0480,0100,POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_END"),oFont7)  
  oPrint:Say(0450,0900,STR0287,oFont0)  //"Bairro:"
  oPrint:Say(0480,0930,POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_BAIRRO"),oFont7)  
  oPrint:Say(0450,1400,STR0288,oFont0)  //"Municipio:"
  oPrint:Say(0480,1430,AllTrim(POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_MUN")) + "-" + POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_EST"),oFont7)  
  oPrint:Say(0450,1900,STR0289,oFont0)  //"Documento:"
  oPrint:Say(0480,1930,POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_RG"),oFont7)  
  oPrint:Say(0450,0070,STR0290,oFont0)  //"Endereco:"
  oPrint:Say(0480,0100,POSICIONE("GBH",1,XFILIAL("GBH")+GAD->GAD_REGGER,"GBH_END"),oFont7)  
  oPrint:Say(0520,0070,STR0291,oFont0)  //"Medico:"
  oPrint:Say(0550,0100,Alltrim(GAD->GAD_CODCRM) + "-" + POSICIONE("SRA", 11, XFILIAL("SRA") + GAD->GAD_CODCRM,"RA_NOME"),oFont7)  

  oPrint:Line(0600,0050,0600,2250)  
  oPrint:Say(0620,0100,STR0292 + GAD->GAD_REGATE + STR0293 + DTOC(GAD->GAD_DATATE),oFont7)  //"CONTA:   "###"                Data Atendimento: "
  oPrint:Say(0620,1430,STR0294,oFont7)  //"PROCEDIMENTO:"

  oPrint:Line(0670,0050,0670,2250)  
  oPrint:Say(0690,0070,STR0295,oFont0)  //"MOTIVO DO ATENDIMENTO:"
  oPrint:Say(0800,0070,STR0296,oFont0)  //"DESCRICAO SUMARIA DO EXAME CLINICO:"

  oPrint:Line(1000,0050,1000,2250)  
  oPrint:Say(1020,0070,STR0297,oFont7)  //"Diagnostico:"
  oPrint:Say(1020,1800,STR0298,oFont7)  //"CID:"

  oPrint:Line(1070,0050,1070,2250)  
  oPrint:Say(1100,0070,STR0299,oFont12)  //"Natureza do Atendimento:"
  oPrint:Say(1100,0750,STR0300,oFont11)  //"___Clin    ___Ciru   ____Obst  ____Pedi   ___Psiq   ____Tisi   ____Odon"
  oPrint:Say(1170,0750,STR0301,oFont11)  //"___Outro   ___Acidente em geral           ___Acidente de Trabalho"

  oPrint:Line(1230,0050,1230,2250)  
  oPrint:Say(1260,0070,STR0302,oFont12)  //"Medicacao:"
  oPrint:Say(1260,0750,STR0303,oFont11)  //"___Prescrita      ___Aplicada"

  oPrint:Line(1320,0050,1320,2250)  
  oPrint:Say(1350,0070,STR0304,oFont12)  //"Encaminhamento:"
  oPrint:Say(1350,0750,STR0305,oFont11)  //"___P/ Resid   ___P/ Amb.Publico    ___Intern    ___Obito    ___Outros"

  oPrint:Line(1410,0050,1410,2250)  
  oPrint:Box(1410,1950,1710,2250)   // Box para o Polegar
  oPrint:Say(1430,2000,STR0306,oFont11)  //" POLEGAR"

  oPrint:Say(1600,0100,"_____________________________________         ___________________________________",oFont11)  
  oPrint:Say(1650,0100,STR0307,oFont11)  //"   Carimbo e ass. do profissional                 Ass do paciente/responsavel    "

  oPrint:Line(1710,0050,1710,2250)  
  oPrint:Say(1730,0450,STR0308,oFont12)  //"CONTA DO ATENDIMENTO MEDICO AMBULATORIAL DE URGENCIA"
  oPrint:Line(1790,0050,1790,2250)  

  oPrint:Say(1820,0100,STR0309,oFont11)  //"SERVICOS PROFISSIONAIS:        1-Consulta       2-Imobilizacao    3-Curativo"
  oPrint:Say(1870,0100,STR0310,oFont11)  //"                               4-Peq.Sirurgia   5-Outros          6-At.Odontologico"
  oPrint:Say(1940,0100,STR0311,oFont11)  //"Descricao do Procediemnto                                                         "
  oPrint:Say(1990,0100,"______  _________________________________________________________________________________________________",oFont11)  
  oPrint:Say(2040,0100,"______  _________________________________________________________________________________________________",oFont11)  
  oPrint:Say(2090,0100,"______  _________________________________________________________________________________________________",oFont11)  

  oPrint:Say(2150,0100,STR0312,oFont11)  //"RECURSOS COMPLEMENTARES:       1-Exame Lab      2-Raios X         3-Oxigenoterapia"
  oPrint:Say(2200,0100,STR0313,oFont11)  //"                               4-Hemoterapia    5-Rehidratacao    6-Outros         "
  oPrint:Say(2270,0100,STR0314,oFont11)  //"Descricao do Procedimento                 Codigo   |  Descricao do Procedimento                   Codigo "
  oPrint:Say(2320,0100,"____  _________________________________  ________  |  ____  ___________________________________  ________",oFont11)  
  oPrint:Say(2370,0100,"____  _________________________________  ________  |  ____  ___________________________________  ________",oFont11)  
  oPrint:Say(2420,0100,"____  _________________________________  ________  |  ____  ___________________________________  ________",oFont11)  
                                                  
  oPrint:Say(2480,0100,STR0315,oFont11)  //"MATERIAIS E MEDICAMENTOS:      1-Materiais      2-Medicamentos    3-Remocao        "
  oPrint:Say(2530,0100,STR0316,oFont11)  //"                               4-Outros                                            "
  oPrint:Say(2600,0100,STR0317,oFont11)  //"Descricao do Procedimento                   Qtd    |  Descricao do Procedimento                     Qtd  "
  oPrint:Say(2650,0100,"____  ___________________________________  ______  |  ____  _____________________________________  ______",oFont11)  
  oPrint:Say(2700,0100,"____  ___________________________________  ______  |  ____  _____________________________________  ______",oFont11)  
  oPrint:Say(2750,0100,"____  ___________________________________  ______  |  ____  _____________________________________  ______",oFont11)  
  oPrint:Line(2800,0050,2800,2250)  

  oPrint:Say(2950,0100,"__________________________________________                    ___________________________________________",oFont11)  
  oPrint:Say(3000,0100,STR0318,oFont11)  //"     Diretor responsavel p/ informacao                                 Assinatura do responsavel         "
                                                                                                     
  // Inicio Cabecalho
  oPrint:FillRect(aCoords1,oBrush)
  oPrint:FillRect(aCoords2,oBrush)
  oPrint:Say(0100,0300,STR0107,oFont8)  // "SUS - SISTEMA ÚNICO DE SAÚDE"
  oPrint:Say(0165,0450,STR0108,oFont12) // "Ministério da Saúde"
  oPrint:Say(0070,1200,STR0109 + upper(HS_GETUF(aDadosEmp[5])),oFont8) // "GOVERNO DO ESTADO "
  oPrint:Say(0125,1200,STR0110,oFont12) // "Secretaria Especial de Proteção Social"
  oPrint:Say(0165,1300,STR0111,oFont12) // "Secretaria Executiva de Saúde"

  // Texto Rodape
  oPrint:Line(3050,0050,3050,2250)  // Linha que divide Rodape
  oPrint:Say(3070,0065,STR0319,oFont11) //"   Preencha legivelmente todos os campos sob pena de nao ser considerado o atendimento. Assinale com X as"
  oPrint:Say(3100,0065,STR0320,oFont11) //"   quadriculas precedidas de numeros marcando a alternativa. Sao responsaveis pela informacao o medico ou"
  oPrint:Say(3130,0065,STR0321,oFont11) //"   odontologo assistente e os diretores da entidade conveniente ou contratada.  A declaracao  falsa  e/ou"
  oPrint:Say(3160,0065,STR0322,oFont11) //"   fraude sujeita os infratores as sancoes dos artigos 171 e/ou 298 do Codigo Penal"

  oPrint:endpage()
  IF cPreview == "N"
   oPrint:PRINT()
   oPrint:end()
   Ms_Flush() 
  ENDIF
 Next 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FICHA012 º Autor ³ ROGERIO FARO       º Data ³  02/09/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ficha de Prescrião Medica                                  º±±
±±º          ³ Para Impressora Laser                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo Gestao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FICHA012(nQtdImp)
 LOCAL nlinSum := 0, nQImp := 1
 Local lFicha	:= ExistBlock("Ficha012") 
 Local T := 0
 Local L := 0

 If lFicha
  Execblock("Ficha012",.f.,.f.,nQtdImp)
  Return(Nil)
 Endif       

 For nQImp := 1 To nQtdImp
  IF cPreview == "N"
   oPrint:=TMSPrinter():New(STR0001)
   oPrint:Setup()         				//** Para Configurar Impressora
  Endif
  //oPrint:SetPortrait()   		   		//** Para Imprimir em Formato Retrato
  oPrint:SetLandscape()  				//** Para Imprimir em Formato Paisagem
  oPrint:StartPage()     				//** Inicia uma Nova Pagina
  oPrint:Box(0100,0030,2300,3200)   	// Box que circunda a pagina
  IF File("logo_hsp.bmp")
   oPrint:SayBitmap( 115,70,"logo_hsp.bmp", 600, 200 )
  Else
   oPrint:Say(115,70,"logo_hsp.bmp",oFont10 )
  Endif
  oPrint:Say(0200,1100,STR0323,oFont10)//"FORMULÁRIO DE PRESCRIÇÃO MÉDICA"
  
  oPrint:Say(0350,0070,STR0324 + GAD->GAD_REGGER + "-" + GAD->GAD_NOME + STR0325 + GAD->GAD_REGATE,oFont12)//"Paciente.: "###"          Registro.: "
  oPrint:Say(0400,0070,STR0326 + GAD->GAD_CODCON + "-" + POSICIONE("GA9",  1, XFILIAL("GA9") + GAD->GAD_CODCON, "GA9_NREDUZ") + STR0327 + DTOC(GAD->GAD_DATATE) + STR0328 + GAD->GAD_HORATE + STR0329 + GAD->GAD_QUAINT + "/" + GAD->GAD_LEIINT ,oFont12)//"Convenio.: "###"           Data..: "###"           Hora.....: "###"          Leito..: "
  oPrint:Say(0450,0070,STR0330 + GAD->GAD_CODCRM + "-" + POSICIONE("SRA", 11, XFILIAL("SRA") + GAD->GAD_CODCRM,"RA_NOME") ,oFont12)//"Medico...: "
  
  nlinSum := 0500
  FOR T = 1 TO 18
   oPrint:box(nLinSum,0030,nLinSum + 100,3200)
   nLinSum := nLinSum + 100
  next

  nlinSum := 0650
  FOR T = 1 TO 17
   oPrint:line(nLinSum,1800,nLinSum,3000)
   nLinSum := nLinSum + 100
  next                     
  
  nColSum := 1850
  FOR T = 1 TO 23
   oPrint:line(0600,nColSum,2300,nColSum)
   nColSum := nColSum + 50
  next

  nlinSum := 0610
  FOR T = 1 TO 17
   nColSum := 1810
   nHora := 7
   FOR L = 1 TO 24
    oPrint:say(nLinSum,nColSum,strzero(nHora,2,0),oFont6)
    nHora := nHora + 1
    If nHora == 25
     nHora := 1
    endif
    nColSum := nColSum + 50
   next
   nLinSum := nLinSum + 100
  next                     

  oPrint:Line(0330,0030,0330,3200) // IMPRIME LINHA Horizontal
  oPrint:Line(0500,0180,2300,0180) // IMPRIME LINHA Vertical
  oPrint:Line(0500,1800,2300,1800) // IMPRIME LINHA Vertical
  oPrint:Line(0500,3100,2300,3100) // IMPRIME LINHA Vertical
  oPrint:Line(0500,3000,2300,3000) // IMPRIME LINHA Vertical

  oPrint:Say(0530,0050,STR0331,oFont12)//"ITEM"
  oPrint:Say(0530,0800,STR0332,oFont12)//"PRESCRIÇÃO"
  oPrint:Say(0530,2300,STR0333,oFont12)//"HORÁRIO"
  oPrint:Say(0530,3005,STR0334,oFont12)//"UTI"
  oPrint:Say(0530,3115,STR0335,oFont12)//"DEV"
  
  oPrint:endpage()
  IF cPreview == "N"
   oPrint:PRINT()
   oPrint:end()
   Ms_Flush() 
  ENDIF
 next
return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FICHA013 º Autor ³ ROGERIO FARO       º Data ³  02/09/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ formulario para Solicitacao de Procedimentos               º±±
±±º          ³ Para Impressora Laser                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo Gestao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FICHA013(nQtdImp)
 LOCAL nlinSum := 0, nQImp := 1
 Local lFicha	:= ExistBlock("Ficha013") 
 Local T := 0

 If lFicha
  Execblock("Ficha013",.f.,.f.,nQtdImp)
  Return(Nil)
 Endif       

 For nQImp := 1 To nQtdImp
  IF cPreview == "N"
   oPrint:=TMSPrinter():New(STR0001)
   oPrint:Setup()         				//** Para Configurar Impressora
  Endif
  oPrint:SetPortrait()   		   		//** Para Imprimir em Formato Retrato
//  oPrint:SetLandscape()  				//** Para Imprimir em Formato Paisagem
  oPrint:StartPage()     				//** Inicia uma Nova Pagina
  oPrint:Box(0100,0030,3200,2300)   	// Box que circunda a pagina
  IF File("logo_hsp.bmp")
   oPrint:SayBitmap( 115,70,"logo_hsp.bmp", 600, 200 )
  Else
   oPrint:Say(115,70,"logo_hsp.bmp",oFont10 )
  Endif
  oPrint:Say(0150,0920,STR0336,oFont9)//"SOLICITAÇÃO DE PROCEDIMENTOS"
  oPrint:Say(0220,0850,STR0337,oFont9)//"QUE NECESSITAM AUTORIZAÇÃO PRÉVIA"
  
  oPrint:Say(0350,0070,STR0338 + GAD->GAD_REGGER + "-" + GAD->GAD_NOME,oFont12)//"Paciente.: "
  oPrint:Say(0400,0070,STR0339 + GAD->GAD_REGATE       + STR0340 + GAD->GAD_CODCON + "-" + POSICIONE("GA9",  1, XFILIAL("GA9") + GAD->GAD_CODCON, "GA9_NREDUZ"),oFont12)//"Registro.: "###"        Convenio.: "
  oPrint:Say(0450,0070,STR0341 + DTOC(GAD->GAD_DATATE) + STR0342   + GAD->GAD_HORATE + STR0343 + GAD->GAD_QUAINT + "/" + GAD->GAD_LEIINT,oFont12)//"Data.....: "###"      Hora.....: "###"          Leito..: "
  oPrint:Say(0500,0070,STR0344 + GAD->GAD_CODCRM + "-" + POSICIONE("SRA", 11, XFILIAL("SRA") + GAD->GAD_CODCRM,"RA_NOME") ,oFont12)//"Medico...: "

  oPrint:Line(0330,0030,0330,2300) // IMPRIME LINHA Horizontal
  oPrint:Line(0550,0030,0550,2300) // IMPRIME LINHA Horizontal
  oPrint:Say(0580,0070,STR0345,oFont12)//"1-MATERIA (L)(IS) DE ALTO CUSTO - Especificar:"
  oPrint:Line(1100,0030,1100,2300) // IMPRIME LINHA Horizontal
  oPrint:Say(1130,0070,STR0346,oFont12)//"2-MUDANÇA DE PROCEDIMENTO:"
  oPrint:Line(1700,0030,1700,2300) // IMPRIME LINHA Horizontal
  oPrint:Say(1730,0070,STR0347,oFont12)//"3-CONSULTA ESPECIALISTA - Especificar:"
  oPrint:Line(2300,0030,2300,2300) // IMPRIME LINHA Horizontal
  oPrint:Say(2330,0070,STR0348,oFont12)//"4-CONSULTA ESPECIALISTA - Especificar:"
  oPrint:Line(2900,0030,2900,2300) // IMPRIME LINHA Horizontal

  nlinSum := 0580
  FOR T = 1 TO 4
   oPrint:Say(nlinSum +050,0120,STR0349,oFont12)//"Justificativa:"
   oPrint:line(nLinSum+100,0450,nLinSum+100,2250)
   oPrint:line(nLinSum+200,0070,nLinSum+200,2250)
   oPrint:line(nLinSum+300,0070,nLinSum+300,2250)
   oPrint:line(nLinSum+400,0070,nLinSum+400,2250)
   oPrint:Say(nLinSum+450,0070,STR0350,oFont12)//"Data:               Medico Solicitante:                     Auditor:"
   nLinSum := nLinSum + 600
  next                     
  
  oPrint:Say(2950,0070,STR0351,oFont11)//"Para os Convenios abaixo, utilizar formularios proprios"
  oPrint:Say(3000,0070,STR0352,oFont11)//"Amil (Exames Especiais)"
  oPrint:Say(3050,0070,STR0353,oFont11)//"HapVida (Todos os exames e procedimentos)"
  oPrint:Say(3100,0070,STR0354,oFont11)//"Saude Bradesco (Mudanca de Procedimento)"
  oPrint:Say(3150,0070,STR0355,oFont11)//"Petrobras (Procedimentos)"
  
  oPrint:endpage()
  IF cPreview == "N"
   oPrint:PRINT()
   oPrint:end()
   Ms_Flush() 
  ENDIF
 next
return
