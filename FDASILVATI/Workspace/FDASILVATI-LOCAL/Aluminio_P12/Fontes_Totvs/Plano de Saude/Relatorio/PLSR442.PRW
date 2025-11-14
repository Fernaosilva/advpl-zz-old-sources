#INCLUDE "PLSR442.CH"
#INCLUDE "PROTHEUS.CH"         
#INCLUDE "TopConn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³ PLSR442  ³ Autor ³ Sueli C. Santos       ³ Data ³ 19/09/2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Registros de Eventos e sua Movimentação Financeira           ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPLS                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
FUNCTION PLSR442()

Local oReport

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	MsgAlert(STR0044)
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄ-ÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄ--ÄÄÄÄÄ¿±±±
±±³Funcao    ³ReportDef ³ Autor ³Sueli C. Santos      ³ Data ³ 19/09/2008 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄ--ÄÄÄ´±±±
±±³Descricao ³ Livro II ANS - Registros de Eventos e sua Movimentação     ³±±± 
±±³          ³ Financeira                                                 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR442()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ SIGAPLS                                                    ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function ReportDef()

Local oReport
Local oLIVRO2, oNatureza, oEncerramento,oOcorrencias,oRedePropria,oTerceiros,oTotalGeral, oEPagoHospPJ, oEPagoHospPF, oEPagoOdontPJ,oEPagoOdontPF
Local oTotal1,oTotal2,oTotal3,oTotal4
Local oBreak, oBreak2
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oReport := TReport():New("PLSR442",STR0001,"PLR442",{|oReport| ReportPrint(oReport,oLivro2,oTotal1,oTotal2,oTotal3)},STR0002) 
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria novo SX1...						                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()
Pergunte("PLR442",.F.)  

oLivro2 := TRSection():New(oReport,STR0002,{"TRB"},{STR0005},/*Campos do SX3*/,/*Campos do SIX*/) 
oLivro2:SetTotalInLine(.F.)
oLivro2:SetHeaderBreak(.T.)
oLivro2:SetLineBreak(.T.)

TRCell():New(oLivro2,"SEQ"      ,     ,STR0004,"@E 9999"			         ,04					      ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro2,"NUMEVEN"  ,"BD6",STR0005,"@R XXXXXXXXXXXXXXXXXXXXXX"  ,23						  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro2,"CONTRATO" ,"BD6",STR0006,"@R XXXXXXXXXXXXXXXXXXXXXX"  ,23                      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Zona Franca"
TRCell():New(oLivro2,"DTEMISSAO" ,"BD6",STR0048,"@D 99/99/9999"			     ,13      ,)//Data de emissao
TRCell():New(oLivro2,"VENCCONTR","BD6",STR0015,/*Picture*/				     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro2,"NATUREZA" ,"BD6",STR0007,/*Picture*/				     ,1                  	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro2,"COB" 		 ,"BD6",STR0008,/*Picture*/	                 ,3                       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro2,"CONHEC"   ,"BD6",STR0009,"@D 99/99/9999"			     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro2,"NOMEPR"   ,"BD6",STR0011,/*Picture*/				     ,35	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oLivro2,"CNPJPR"   ,"BD6",STR0012,/*Picture*/				     ,20	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oLivro2,"USUEVEN"  ,"BD6",STR0013,/*Picture*/				     ,35                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oLivro2,"EVENTO"   ,"BD6",STR0014,/*Picture*/				     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro2,"PRESTADOR" ,"BD6",STR0049,			     			 ,30	  ,)//Prestador do servico
TRCell():New(oLivro2,"TIPOTITULO","BD6",STR0045,			     			 ,4	      ,)//Tipo de documento
TRCell():New(oLivro2,"NUMFAT"	  ,"BD6",STR0046,"@R 9999.99999999"			 ,13	  ,)//Numero do documento
TRCell():New(oLivro2,"DTPROV"    ,"BD6",STR0047,"@D 99/99/9999"    			 ,13      ,)//Data da contabilizacao
TRCell():New(oLivro2,"PAGAMEN"  ,"BD7",STR0010,"@D 99/99/9999"			     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro2,"VALOR"    ,"BD6",STR0016,"@E 999,999,999.99"			 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"
TRCell():New(oLivro2,"GLOSA"     ,"BD6",STR0050,"@E 999,999,999.99"	 ,14 	  ,,) //valor da glosa
TRCell():New(oLivro2,"PAGO"      ,"BD6",STR0051, "@E 999,999,999.99"	 ,14 	  ,,) //valor pago
TRCell():New(oLivro2,"MES"      ,"BD7","Mes", /*Picture*/	 ,14 	  ,,) //valor pago

oReport:Section(1):Cell("VALOR"):SetHeaderAlign("RIGHT") 
oReport:Section(1):Cell("GLOSA"):SetHeaderAlign("RIGHT") 
oReport:Section(1):Cell("PAGO"):SetHeaderAlign("RIGHT") 

//Totalizadores 
//oLivro2:SetTotalText(" ")    
oTotal1:= TRFunction():New(oLivro2:Cell("VALOR"),Nil,"SUM",/*oBreak1*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)
oTotal2:= TRFunction():New(oLivro2:Cell("GLOSA"),Nil,"SUM",/*oBreak1*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)
oTotal3:= TRFunction():New(oLivro2:Cell("PAGO"),Nil,"SUM",/*oBreak1*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)


oRedePropria := TRSection():New(oReport,STR0002,{"TRB"},{STR0005},/*Campos do SX3*/,/*Campos do SIX*/) 
oRedePropria:SetTotalInLine(.F.)
oRedePropria:SetHeaderBreak(.T.)
oRedePropria:SetLineBreak(.T.)
TRCell():New(oRedePropria,"SEQ"      ,,STR0041,"@E 9999"			     ,04	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oRedePropria,"NUMEVEN"  ,,"","@R XXXXXXXXXXXXXXXXXXXXXX"   ,23	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oRedePropria,"CONTRATO" ,,"","@R XXXXXXXXXXXXXXXXXXXXXX"   ,23      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Zona Franca"
TRCell():New(oRedePropria,"NATUREZA" ,,"",/*Picture*/		             ,1       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oRedePropria,"COB" 	  ,,"",/*Picture*/	                 ,3       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oRedePropria,"CONHEC"   ,,"","@D 99/99/9999"			     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oRedePropria,"PAGAMEN"  ,,"","@D 99/99/9999"			     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oRedePropria,"NOMEPR"   ,,"",/*Picture*/				     ,35	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oRedePropria,"CNPJPR"   ,,"",/*Picture*/				     ,20	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oRedePropria,"USUEVEN"  ,,"",/*Picture*/				     ,32      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oRedePropria,"EVENTO"   ,,"",/*Picture*/				     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oRedePropria,"VENCCONTR",,"","@D 99/99/9999"			     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oRedePropria,"REDEP"    ,"BD6"," ","@E 999,999,999.99"	 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"

oTerceiros := TRSection():New(oReport,STR0002,{"TRB"},{STR0005},/*Campos do SX3*/,/*Campos do SIX*/) 
oTerceiros:SetTotalInLine(.F.)
oTerceiros:SetHeaderBreak(.T.)
oTerceiros:SetLineBreak(.T.)
TRCell():New(oTerceiros,"SEQ"      ,,STR0042,"@E 9999"			             ,04	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTerceiros,"NUMEVEN"  ,,"     ","@R XXXXXXXXXXXXXXXXXXXXXX"    ,23	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTerceiros,"CONTRATO" ,,"     ","@R XXXXXXXXXXXXXXXXXXXXXX"    ,23      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Zona Franca"
TRCell():New(oTerceiros,"NATUREZA" ,,"     ",/*Picture*/				     ,1       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTerceiros,"COB"      ,,"     ",/*Picture*/	                 ,3       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTerceiros,"CONHEC"   ,,"     ","@D 99/99/9999"			     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTerceiros,"PAGAMEN"  ,,"     ","@D 99/99/9999"			     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTerceiros,"NOMEPR"   ,,"     ",/*Picture*/				     ,35	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oTerceiros,"CNPJPR"   ,,"     ",/*Picture*/				     ,20	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oTerceiros,"USUEVEN"  ,,"     ",/*Picture*/				     ,35      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oTerceiros,"EVENTO"   ,,"     ","@D 99/99/9999"			     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTerceiros,"VENCCONTR",,"     ","@D 99/99/9999"			     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTerceiros,"TERCEIRO" ,"BD6", "    ","@E 999,999,999.99"		 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"

oTotalGeral := TRSection():New(oReport,STR0002,{"TRB"},{STR0005},/*Campos do SX3*/,/*Campos do SIX*/) 
oTotalGeral:SetHeaderBreak(.T.)
oTotalGeral:SetLineBreak(.T.)
TRCell():New(oTotalGeral,"SEQ"      ,     ,STR0043,"@E 9999"			 ,04	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"NUMEVEN"  ,," ","@R XXXXXXXXXXXXXXXXXXXXXX"   ,23	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"CONTRATO" ,," ","@R XXXXXXXXXXXXXXXXXXXXXX"   ,23      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Zona Franca"
TRCell():New(oTotalGeral,"NATUREZA" ,," ",/*Picture*/				     ,1       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"COB" 	     ,," ",/*Picture*/	                 ,3       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"CONHEC"   ,," ","@D 99/99/9999"			     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"PAGAMEN"  ,," ","@D 99/99/9999"			     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"NOMEPR"   ,," ",/*Picture*/				     ,35	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oTotalGeral,"CNPJPR"   ,," ",/*Picture*/				     ,20	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oTotalGeral,"USUEVEN"  ,," ",/*Picture*/				     ,39      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oTotalGeral,"EVENTO"   ,," ","@D 99/99/9999"			     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"VENCCONTR",," ","@D 99/99/9999"			     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"VALORTOT" ,"BD6","","@E 999,999,999.99"		 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"

oEncerramento := TRSection():New(oReport,,{"TRB"},,/*Campos do SX3*/,/*Campos do SIX*/)   
TRCell():New(oEncerramento,"CONREG" ,"TRB"," ", ,500 ,/*lPixel*/,/*{|| code-block de impressao }*/)                                                  

oOcorrencias:= TRSection():New(oReport,,{"TRB"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
TRCell():New(oOcorrencias,"DESC" ,"TRB"	,STR0040,/*Picture*/,500,/*lPixel*/,/*{||  }*/)


//Abaixo segue as secoes referente as 10 maiores contas hospitalar e odontologicas de pessoas juridica e fisica      
oEPagoHospPJ:= TRSection():New(oReport,,{"TRB"},,,)
TRCell():New(oEPagoHospPJ,"NUMEVEN"  ,"TRB",STR0005,"@R XXXXXXXXXXXXXXXXXXXXXX"  ,23	 ,/*lPixel*/,/*{|| }*/)
TRCell():New(oEPagoHospPJ,"CONTRATO" ,"TRB",STR0006,"@R XXXXXXXXXXXXXXXXXXXXXX"  ,23  ,/*lPixel*/,/*{|| }*/) 
TRCell():New(oEPagoHospPJ,"NUMFAT" ,"TRB"	,"Fatura","@R 9999.99999999",15,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoHospPJ,"PREFIXO" ,"TRB"	,"Prefixo",/*Picture*/,5,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoHospPJ,"NUMTIT" ,"TRB"	,"Titulo",/*Picture*/,10,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoHospPJ,"PARCEL" ,"TRB"	,"Parcela",/*Picture*/,3,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoHospPJ,"VLRPAG" ,"TRB"	,"Vlr.Pagto","@E 999,999,999.99",15,/*lPixel*/,/*{||  }*/)


oEPagoHospPF:= TRSection():New(oReport,,{"TRB"},,,)
TRCell():New(oEPagoHospPF,"NUMEVEN"  ,"TRB",STR0005,"@R XXXXXXXXXXXXXXXXXXXXXX"  ,23	 ,/*lPixel*/,/*{|| }*/)
TRCell():New(oEPagoHospPF,"CONTRATO" ,"TRB",STR0006,"@R XXXXXXXXXXXXXXXXXXXXXX"  ,23  ,/*lPixel*/,/*{|| }*/) 
TRCell():New(oEPagoHospPF,"NUMFAT" ,"TRB"	,"Fatura","@R 9999.99999999",15,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoHospPF,"PREFIXO" ,"TRB"	,"Prefixo",/*Picture*/,5,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoHospPF,"NUMTIT" ,"TRB"	,"Titulo",/*Picture*/,10,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoHospPF,"PARCEL" ,"TRB"	,"Parcela",/*Picture*/,3,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoHospPF,"VLRPAG" ,"TRB"	,"Vlr.Pagto","@E 999,999,999.99",15,/*lPixel*/,/*{||  }*/)

oEPagoOdontPJ:= TRSection():New(oReport,,{"TRB"},,,)
TRCell():New(oEPagoOdontPJ,"NUMEVEN"  ,"TRB",STR0005,"@R XXXXXXXXXXXXXXXXXXXXXX"  ,23	 ,/*lPixel*/,/*{|| }*/)
TRCell():New(oEPagoOdontPJ,"CONTRATO" ,"TRB",STR0006,"@R XXXXXXXXXXXXXXXXXXXXXX"  ,23  ,/*lPixel*/,/*{|| }*/) 
TRCell():New(oEPagoOdontPJ,"NUMFAT" ,"TRB"	,"Fatura","@R 9999.99999999",15,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoOdontPJ,"PREFIXO" ,"TRB"	,"Prefixo",/*Picture*/,5,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoOdontPJ,"NUMTIT" ,"TRB"	,"Titulo",/*Picture*/,10,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoOdontPJ,"PARCEL" ,"TRB"	,"Parcela",/*Picture*/,3,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoOdontPJ,"VLRPAG" ,"TRB"	,"Vlr.Pagto","@E 999,999,999.99",15,/*lPixel*/,/*{||  }*/)

oEPagoOdontPF:= TRSection():New(oReport,,{"TRB"},,,)
TRCell():New(oEPagoOdontPF,"NUMEVEN"  ,"TRB",STR0005,"@R XXXXXXXXXXXXXXXXXXXXXX"  ,23	 ,/*lPixel*/,/*{|| }*/)
TRCell():New(oEPagoOdontPF,"CONTRATO" ,"TRB",STR0006,"@R XXXXXXXXXXXXXXXXXXXXXX"  ,23  ,/*lPixel*/,/*{|| }*/) 
TRCell():New(oEPagoOdontPF,"NUMFAT" ,"TRB"	,"Fatura","@R 9999.99999999",15,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoOdontPF,"PREFIXO" ,"TRB"	,"Prefixo",/*Picture*/,5,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoOdontPF,"NUMTIT" ,"TRB"	,"Titulo",/*Picture*/,10,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoOdontPF,"PARCEL" ,"TRB"	,"Parcela",/*Picture*/,3,/*lPixel*/,/*{||  }*/)
TRCell():New(oEPagoOdontPF,"VLRPAG" ,"TRB"	,"Vlr.Pagto","@E 999,999,999.99",15,/*lPixel*/,/*{||  }*/)


Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄ--ÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Sueli C. Santos      ³ Data ³19/09/2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄ--ÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,oLivro2,oTotal1,oTotal2,oTotal3,oTotal4)

Local oBreak, oBreak1,oBreak2, oBreak3
Local oRedePropria	:= oReport:Section(2)
Local oTerceiros	:= oReport:Section(3)
Local oTotalGeral   := oReport:Section(4)
Local oEncerramento	:= oReport:Section(5)
Local oOcorrencias	:= oReport:Section(6)  
Local oEPagoHospPJ:= oReport:Section(7)  
Local oEPagoHospPF:= oReport:Section(8)  
Local oEPagoOdontPJ:= oReport:Section(9)    
Local oEPagoOdontPF:= oReport:Section(10)    


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do relatorio...                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nSeq        := 1
Local dTerCon             //Termino do Contrato
Local cNumEve             //Numero do evento
Local dDatCon             //data do conhecimento do evento
Local dDatEve             //data da ocorrencia do evento
Local cUsuEve             //nome do usuario do evento
Local dDatPag             //data do pagamento do evento
Local cNumCon             //Numero do contrato
Local cUsrPri             //nome do usuario principal
Local cCPF                //cnpj do usuario principal
Local cNaturez            //natureza
Local cCobert             //cobertura
Local nValor      := 0   //valor do evento
Local nTotProEmit := 0
Local nTotCreEmit := 0
Local nTotTotEmit := 0 
Local cChave      := ""
Local cCodCli     := ""
Local cLoja       := ""
Local cTipFat     := ""
Local nTmp 		  := 0       
Local cTexto 
Local cNroLvr     :='0002'
Local cTipoTitulo := "" //tipo de titulo
Local cNumFat     := "" //numero da fatura
Local cPrestador  := ""//prestador
Local dDTProv     //data da provisao
Local dDTEmissao  //data de emissao
Local nGlosa	  := 0
Local nPago 	  := 0
Local cMes 	  	:= ""
Local cSQL		:= ""
Local nCont     := 0
Local cTitulo	:= ""
Local cCampos	:= ""
Local cFilt01	:= ''
Local cFilt02	:= ''
Local cTamNLot	:= Space(Len(BD7->BD7_NUMLOT))
Local cTamE2num	:= Space(Len(SE2->E2_NUM))
Local dDatDe	:= fCalcDat(MV_PAR01,MV_PAR02,1) 
Local dDatAte	:= fCalcDat(MV_PAR01,MV_PAR02,2)

Private cDesc1    := ""
Private cSigaadv  := Upper(AllTrim(GetPvProfString( GetEnvServer(), "StartPath", "", GetADV97() ))) 

If mv_par08 == 1   
	cTitulo := STR0052//"Registo de Eventos a Liquidar e sua Movimentação Financeira"
ElseIf mv_par08 == 2
	cTitulo := STR0053// "Registo de Eventos Pagos e sua Movimentação Financeira"
Else
	cTitulo := 'Registro de Eventos a Liquidar / Pagos e sua Movimentação Financeira'
Endif

cDesc1 := cTitulo

Do Case
   Case mv_par06 == 1 // Imprime somente Livro
        lLivro := .T.
        lLog   := .F.
   Case mv_par06 == 2 // Imprime somente log de ocorrencias
        lLivro := .F.
        lLog   := .T.
   Case mv_par06 == 3 // Imprime ambos
        lLivro := .T.
        lLog   := .T.
EndCase        


cTitulo := alltrim(Upper(STR0001)) + " - Periodo: " + dtoc(dDatDe) + " a " + dtoc(dDatAte)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa vetor com log de ocorrencias                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aLog := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona indices                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA3->(DBSetOrder(1)) // Familia/Usuario
BD1->(DBSetOrder(1)) // Locais de Atendimento
BA1->(DBSetOrder(2)) // Usuarios
BAU->(DBSetOrder(1)) // RDA
BI3->(DBSetOrder(1)) // Produto Saude
BQC->(DBSetOrder(1)) // Sub-Contrato
BT5->(DBSetOrder(1)) // Contrato
BG9->(DBSetOrder(1)) // Grupo/Empresa
SA1->(DBSetOrder(1)) // Cliente
BQU->(DbSetOrder(1)) // Bloqueio Sub-Contrato
BG1->(DbSetOrder(1)) // Bloqueio Familia
BG3->(DbSetOrder(1)) // Bloqueio Usuario
BA0->(DbSetOrder(1)) // Operadora
BQB->(DbSetOrder(1)) // Versoes dos Contratos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona Operadora...					                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA0->(DbSeek(xFilial("BA0")+mv_par03))
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transforma parametros Range em expressao SQL   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MakeSqlExpr(oReport:uParam)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query do relatório da secao 1                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:Section(1):BeginQuery()	

cAliasBD6 := GetNextAlias() 
cOrder := "%BD6_CODOPE, BD6_ANOPAG, BD6_MESPAG, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_SEQUEN, BD7_SEQUEN, BD7_CODUNM%"

If ExistBlock("PLSR442F")
	cFilt01	:= ExecBlock("PLSCT06F", .F. , .F. , 1 )
	cFilt02 := ExecBlock("PLSCT06F", .F. , .F. , 2 )   
EndIf
cFilt01 := IIf(Empty(cFilt01), "('1','2','3','4')", cFilt01 )	// Fases das guias a considerar para eventos a liquidar
cFilt02 := IIf(Empty(cFilt02), "('4')", cFilt02 )				// Fases das guias a considerar para eventos pagos


//Eventos a liquidar
If mv_par08 == 1    
	BeginSql Alias cAliasBD6

	SELECT BD6_CODPEG, BD6_NUMERO, BD6_SEQUEN, BD7_SEQUEN, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG,  
		BD7_DTDIG1, BD6_CODPRO, BD6_CODLOC, BD6_CODLDP,BD6_NOMUSR, BD6_DATPRO, BD6_CODOPE, BD6_CODRDA, BD7_CODUNM, 
		BD7_VLRPAG, BD7_DTGRCP, BD6_TIPTIT,BD6_NUMFAT, BD6_DTPRO, BD6_DTDIGI, BD6_OPEFAT, BD6_VLRGLO, BD6_VLRPAG, 
		BD7_OPELOT, BD7_NUMLOT, BD7_BLOPAG, BAU_CODSA2, BAU_LOJSA2, SE2.E2_BAIXA, SE2.E2_SALDO, SE2.E2_PLOPELT, 
		SE2.E2_PLLOTE, SE2.E2_EMISSAO, BD7_CODRDA, BD7_VLRGLO, BD7_DTPRV, BD7_VLRAPR, BD7_MESPAG

	FROM %table:BD6% BD6 ,%table:BD7% BD7           
	
		LEFT JOIN %table:BAU% BAU ON 
			BAU.BAU_FILIAL = %xFilial:BAU% AND
			BAU.BAU_CODIGO = BD7.BD7_CODRDA AND
			BAU.D_E_L_E_T_ = ' '
		
		LEFT JOIN %table:SE2% SE2 ON
			SE2.E2_FILIAL = %xFilial:SE2% AND
			SE2.E2_FORNECE = BAU.BAU_CODSA2 AND
			SE2.E2_LOJA    = BAU.BAU_LOJSA2 AND
			SE2.E2_PLOPELT = BD7.BD7_OPELOT AND
			SE2.E2_PLLOTE  = BD7.BD7_NUMLOT AND 	
			SE2.%NotDel% 

	WHERE BD6_FILIAL = %xFilial:BD6% 
		AND BD6_CODOPE =  %Exp:mv_par03% 
	   	AND BD6_OPERDA =  %Exp:mv_par03%
	  	AND BD6_CODEMP >= %Exp:mv_par04%
	  	AND BD6_CODEMP <= %Exp:mv_par05%  
	  	AND BD7_DTDIG1 >= %Exp:dtos(dDatDe)% 
	  	AND BD7_DTDIG1 <= %Exp:dtos(dDatAte)% 
	  	AND BD7_FASE IN %Exp:&(cFilt01)% 
		AND BD7_SITUAC = '1'  
		AND BD6_FILIAL = BD7_FILIAL 
		AND BD6_CODOPE = BD7_CODOPE 
		AND BD6_CODLDP = BD7_CODLDP 
		AND BD6_CODPEG = BD7_CODPEG
		AND BD6_NUMERO = BD7_NUMERO 
		AND BD6_SEQUEN = BD7_SEQUEN 
		AND BD6.%NotDel% 		  
		AND BD7.%NotDel%  	 
		AND (  SE2.E2_SALDO > 0 AND SE2.E2_NUM > %Exp:cTamE2Num% )
				
	ORDER BY %Exp:cOrder%

	EndSql  

//Eventos pagos
ElseIf mv_par08 == 2  

	BeginSql Alias cAliasBD6
	
	SELECT BD6_CODPEG, BD6_NUMERO, BD6_SEQUEN, BD7_SEQUEN, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG,  
		BD7_DTDIG1, BD6_CODPRO, BD6_CODLOC, BD6_CODLDP,BD6_NOMUSR, BD6_DATPRO, BD6_CODOPE, BD6_CODRDA, BD7_CODUNM, 
		BD7_VLRPAG, BD7_DTGRCP, BD6_TIPTIT,BD6_NUMFAT, BD6_DTPRO, BD6_DTDIGI, BD6_OPEFAT, BD6_VLRGLO, BD6_VLRPAG, 
		BD7_OPELOT, BD7_NUMLOT, BD7_BLOPAG, BAU_CODSA2, BAU_LOJSA2, SE2.E2_BAIXA, SE2.E2_SALDO, SE2.E2_PLOPELT, 
		SE2.E2_PLLOTE, SE2.E2_EMISSAO, BD7_CODRDA, BD7_VLRGLO, BD7_DTPRV, BD7_VLRAPR, BD7_MESPAG

	FROM %table:BD6% BD6 ,%table:BD7% BD7           

		LEFT JOIN %table:BAU% BAU ON 
			BAU.BAU_FILIAL = %xFilial:BAU% AND
			BAU.BAU_CODIGO = BD7.BD7_CODRDA AND
			BAU.D_E_L_E_T_ = ' '
		
		LEFT JOIN %table:SE2% SE2 ON
			SE2.E2_FILIAL = %xFilial:SE2% AND
			SE2.E2_FORNECE = BAU.BAU_CODSA2 AND
			SE2.E2_LOJA    = BAU.BAU_LOJSA2 AND
			SE2.E2_PLOPELT = BD7.BD7_OPELOT AND
			SE2.E2_PLLOTE  = BD7.BD7_NUMLOT AND 	
			SE2.%NotDel% 

	WHERE BD6_FILIAL = %xFilial:BD6% 
		AND BD6_CODOPE =  %Exp:mv_par03% 
	   	AND BD6_OPERDA =  %Exp:mv_par03%
	  	AND BD6_CODEMP >= %Exp:mv_par04%
	  	AND BD6_CODEMP <= %Exp:mv_par05%
	  	AND BD7_DTDIG1 >= %Exp:dtos(dDatDe)% 
	  	AND BD7_DTDIG1 <= %Exp:dtos(dDatAte)%
	  	AND BD7_VLRPAG > 0 
	  	AND BD7_FASE IN %Exp:&(cFilt02)% 
		AND BD7_SITUAC = '1'  
		AND BD6_FILIAL = BD7_FILIAL 
		AND BD6_CODOPE = BD7_CODOPE 
		AND BD6_CODLDP = BD7_CODLDP 
		AND BD6_CODPEG = BD7_CODPEG
		AND BD6_NUMERO = BD7_NUMERO 
		AND BD6_SEQUEN = BD7_SEQUEN 
		AND BD6.%NotDel%
		AND BD7.%NotDel%
		AND SE2.%NotDel%
		AND (  SE2.E2_SALDO = 0 AND SE2.E2_NUM > %Exp:cTamE2Num% )

	ORDER BY %Exp:cOrder%
	
	EndSql  

// Eventos a Liquidar / Pagos
Else	
	BeginSql Alias cAliasBD6
	
	SELECT BD6_CODPEG, BD6_NUMERO, BD6_SEQUEN, BD7_SEQUEN, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG,  
		BD7_DTDIG1, BD6_CODPRO, BD6_CODLOC, BD6_CODLDP,BD6_NOMUSR, BD6_DATPRO, BD6_CODOPE, BD6_CODRDA, BD7_CODUNM, 
		BD7_VLRPAG, BD7_DTGRCP, BD6_TIPTIT,BD6_NUMFAT, BD6_DTPRO, BD6_DTDIGI, BD6_OPEFAT, BD6_VLRGLO, BD6_VLRPAG, 
		BD7_OPELOT, BD7_NUMLOT, BD7_BLOPAG, BAU_CODSA2, BAU_LOJSA2, SE2.E2_BAIXA, SE2.E2_SALDO, SE2.E2_PLOPELT, 
		SE2.E2_PLLOTE, SE2.E2_EMISSAO, BD7_CODRDA, BD7_VLRGLO, BD7_DTPRV, BD7_VLRAPR, BD7_MESPAG

	FROM %table:BD6% BD6 ,%table:BD7% BD7           

		LEFT JOIN %table:BAU% BAU ON 
			BAU.BAU_FILIAL = %xFilial:BAU% AND
			BAU.BAU_CODIGO = BD7.BD7_CODRDA AND
			BAU.D_E_L_E_T_ = ' '
		
		LEFT JOIN %table:SE2% SE2 ON
			SE2.E2_FILIAL = %xFilial:SE2% AND
			SE2.E2_FORNECE = BAU.BAU_CODSA2 AND
			SE2.E2_LOJA    = BAU.BAU_LOJSA2 AND
			SE2.E2_PLOPELT = BD7.BD7_OPELOT AND
			SE2.E2_PLLOTE  = BD7.BD7_NUMLOT AND 	
			SE2.%NotDel% 

	WHERE BD6_FILIAL = %xFilial:BD6% 
		AND BD6_CODOPE =  %Exp:mv_par03% 
	   	AND BD6_OPERDA =  %Exp:mv_par03%
	  	AND BD6_CODEMP >= %Exp:mv_par04%
	  	AND BD6_CODEMP <= %Exp:mv_par05%
	  	AND BD7_DTDIG1 >= %Exp:dtos(dDatDe)% 
	  	AND BD7_DTDIG1 <= %Exp:dtos(dDatAte)%
	  	AND  ( BD7_FASE IN %Exp:&(cFilt01)% 
	  		or BD7_FASE IN %Exp:&(cFilt02)% )
		AND BD7_SITUAC = '1'  
		AND BD6_FILIAL = BD7_FILIAL 
		AND BD6_CODOPE = BD7_CODOPE 
		AND BD6_CODLDP = BD7_CODLDP 
		AND BD6_CODPEG = BD7_CODPEG
		AND BD6_NUMERO = BD7_NUMERO 
		AND BD6_SEQUEN = BD7_SEQUEN 
		AND BD6.%NotDel%
		AND BD7.%NotDel%
		AND SE2.%NotDel%

	ORDER BY %Exp:cOrder%
	
	EndSql  

Endif
	
cDebug := GetLastQuery()[2]		//Para debugar a query

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Metodo EndQuery ( Classe TRSection )                                    ³
//³                                                                        ³
//³Prepara o relatório para executar o Embedded SQL.                       ³
//³                                                                        ³
//³ExpA1 : Array com os parametros do tipo Range                           ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

TRCell():New(oLivro2,"MES"		," "	,"Mes" ,/*Picture*/,0,/*lPixel*/,/*{||  }*/)
oBreak := TRBreak():New(oLivro2,oLivro2:Cell("MES"),"Totalizador",.F.)

If lLivro 
	If oReport:Page() =1
		oReport:SetTitle(STR0024 + cNroLvr)                                                          
	EndIf
EndIf   

oReport:OnPageBreak({|| oReport:SetTitle(cTitulo),.T.} )	   		

oLivro2:Cell("SEQ")     :SetBlock({|| nSeq }) 
oLivro2:Cell("NUMEVEN")  :SetBlock({|| cNumEve })
oLivro2:Cell("CONTRATO"):SetBlock({|| cNumCon })
oLivro2:Cell("NATUREZA"):SetBlock({|| cNaturez })
oLivro2:Cell("COB")     :SetBlock({|| cCobert })
oLivro2:Cell("CONHEC")  :SetBlock({|| dDatCon })
oLivro2:Cell("PAGAMEN") :SetBlock({|| dDatPag})
oLivro2:Cell("NOMEPR")  :SetBlock({|| cUsrPri })
oLivro2:Cell("CNPJPR")  :SetBlock({|| cCPF })
oLivro2:Cell("USUEVEN") :SetBlock({|| cUsuEve })
oLivro2:Cell("EVENTO")  :SetBlock({|| dDatEve })
oLivro2:Cell("VENCCONTR")  :SetBlock({|| dTerCon })
oLivro2:Cell("VALOR")   :SetBlock({|| nValor })
oLivro2:Cell("TIPOTITULO")   :SetBlock({|| cTipoTitulo })
oLivro2:Cell("NUMFAT")   :SetBlock({|| cNumFat })
oLivro2:Cell("DTPROV")   :SetBlock({|| dDTProv })
oLivro2:Cell("DTEMISSAO")   :SetBlock({|| dDTEmissao })
oLivro2:Cell("PRESTADOR")   :SetBlock({|| cPrestador })		// Padr(Posicione("BA0",1, xFilial("BA0")+cPrestador,"BA0_NOMINT"),30) })
oLivro2:Cell("GLOSA")     :SetBlock({|| nGlosa})
oLivro2:Cell("PAGO")      :SetBlock({|| nPago})
oLivro2:Cell("MES")      :SetBlock({|| cMes})

oRedePropria:Cell("SEQ")     :SetBlock({|| nSeq }) 
oRedePropria:Cell("NUMEVEN")  :SetBlock({|| cNumEve })
oRedePropria:Cell("CONTRATO"):SetBlock({|| cNumCon })
oRedePropria:Cell("NATUREZA"):SetBlock({|| cNaturez })
oRedePropria:Cell("COB")     :SetBlock({|| cCobert })
oRedePropria:Cell("CONHEC")  :SetBlock({|| dDatCon })
oRedePropria:Cell("PAGAMEN") :SetBlock({|| dDatPag })
oRedePropria:Cell("NOMEPR")  :SetBlock({|| cUsrPri })
oRedePropria:Cell("CNPJPR")  :SetBlock({|| cCPF })
oRedePropria:Cell("USUEVEN") :SetBlock({|| cUsuEve })
oRedePropria:Cell("EVENTO")  :SetBlock({|| dDatEve })
oRedePropria:Cell("VENCCONTR")  :SetBlock({|| dTerCon })
oRedePropria:Cell("REDEP")   :SetBlock({|| nTotProEmit })

oTerceiros:Cell("SEQ")     :SetBlock({|| nSeq }) 
oTerceiros:Cell("NUMEVEN")  :SetBlock({|| cNumEve })
oTerceiros:Cell("CONTRATO"):SetBlock({|| cNumCon })
oTerceiros:Cell("NATUREZA"):SetBlock({|| cNaturez })
oTerceiros:Cell("COB")     :SetBlock({|| cCobert })
oTerceiros:Cell("CONHEC")  :SetBlock({|| dDatCon })
oTerceiros:Cell("PAGAMEN") :SetBlock({|| dDatPag})
oTerceiros:Cell("NOMEPR")  :SetBlock({|| cUsrPri })
oTerceiros:Cell("CNPJPR")  :SetBlock({|| cCPF })
oTerceiros:Cell("USUEVEN") :SetBlock({|| cUsuEve })
oTerceiros:Cell("EVENTO")  :SetBlock({|| dDatEve })
oTerceiros:Cell("VENCCONTR")  :SetBlock({|| dTerCon })
oTerceiros:Cell("TERCEIRO"):SetBlock({|| nTotCreEmit })

oTotalGeral:Cell("SEQ")     :SetBlock({|| nSeq }) 
oTotalGeral:Cell("NUMEVEN")  :SetBlock({|| cNumEve })
oTotalGeral:Cell("CONTRATO"):SetBlock({|| cNumCon })
oTotalGeral:Cell("NATUREZA"):SetBlock({|| cNaturez })
oTotalGeral:Cell("COB")     :SetBlock({|| cCobert })
oTotalGeral:Cell("CONHEC")  :SetBlock({|| dDatCon })
oTotalGeral:Cell("PAGAMEN") :SetBlock({|| dDatPag })
oTotalGeral:Cell("NOMEPR")  :SetBlock({|| cUsrPri })
oTotalGeral:Cell("CNPJPR")  :SetBlock({|| cCPF })
oTotalGeral:Cell("USUEVEN") :SetBlock({|| cUsuEve })
oTotalGeral:Cell("EVENTO")  :SetBlock({|| dDatEve })
oTotalGeral:Cell("VENCCONTR")  :SetBlock({|| dTerCon })
oTotalGeral:Cell("VALORTOT")   :SetBlock({|| nTotProEmit+ nTotCreEmit })

oEncerramento:Cell("CONREG"):SetBlock({||cTexto })  
oOcorrencias:Cell("DESC")   :SetBlock({||cLog }) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicio da impressao do fluxo do relatório                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oTotal1:SetBreak(oBreak)
oTotal2:SetBreak(oBreak)
oTotal3:SetBreak(oBreak)

oReport:SetMeter((cAliasBD6)->(LastRec()))
dbSelectArea(cAliasBD6) 
oReport:Section(1):Init()
oReport:PrintText("")       
oReport:SkipLine() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime termo de abertura...		                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! (cAliasBD6)->(Eof())
	If lLivro
		If !File("AbrLvr.ini")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Mensagem quando nao encontra o arquivo                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cMsg := "Arquivo AbrLvr.ini nao foi encontrado favor cria-lo " + chr(13)
			cMsg += "no diretorio  " + cSigaadv + chr(13)								
			cMsg += "de acordo com o padrao da ANS " + chr(13)
			cMsg += "Obs.: Nao sera impresso o termo de abertura e encerramento do Livro " + chr(13)		
			msgalert(cMsg,"AbrLvr.ini nao encontrado")
			lLivro := .F.
		Else
			Abertura(oReport)
		Endif
	Endif


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa BD6-Eventos de Contas Medicas                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !oReport:Cancel() .And. !(cAliasBD6)->(Eof())
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Verifica se foi cancelada a impressao                                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If oReport:Cancel() 
			Exit
		EndIf 
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa BA1-Usuario                                                    ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BA1->(DBSeek(xFilial("BA1")+(cAliasBD6)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))
	       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
	       cMsg += "Usuario: " + (cAliasBD6)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
	       aadd(aLog,cMsg)
	       (cAliasBD6)->(DBSkip())
	       Loop
	   Endif

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa BA3-Familia                                                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If  ! BA3->(DBSeek(xFilial("BA3")+(cAliasBD6)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC)))
	       cMsg := "Familia/Usuario (BA3) nao cadastrado    " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
	       cMsg += "Usuario: " + (cAliasBD6)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC)
	       aadd(aLog,cMsg)
	       (cAliasBD6)->(DBSkip())
	       Loop
	   Endif
	
	   If BA3->BA3_TIPOUS <> "1"
	   
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Acessa Sub-Contrato...			                                     ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If ! BQC->(DbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
		       cMsg := "Sub-Contrato (BQC) nao cadastrado            " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
		       cMsg += "Sub-Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
		       aadd(aLog,cMsg)
		       (cAliasBD6)->(DBSkip())
		       Loop
		   Endif    
		
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Acessa Contrato...			                                         ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If ! BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
		       cMsg := "Contrato (BT5) nao cadastrado            " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
		       cMsg += "Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
		       aadd(aLog,cMsg)
		       (cAliasBD6)->(DBSkip())
		       Loop
		   Endif    
		   
	   Endif	

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa Grupo/Empresa...			                                     ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
	       cMsg := "Grupo/Empresa (BG9) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
	       cMsg += "Grupo/Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
	       aadd(aLog,cMsg)
	       (cAliasBD6)->(DBSkip())
	       Loop
	   Endif    
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa BD1-Local de atendimento									  ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If  ! BD1->(DBSeek(xFilial("BD1")+(cAliasBD6)->BD6_CODOPE+(cAliasBD6)->BD6_CODLOC))
	       cMsg := "Local de Atendimento nao cadastrado     " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
	       cMsg += "Local: " + (cAliasBD6)->BD6_CODLOC
	       aadd(aLog,cMsg)
	       (cAliasBD6)->(DBSkip())
	       Loop
	   Endif
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa BI3-Produto Saude                                              ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If BI3->(DbSeek(xFilial("BI3")+BA1->(BA1_CODINT+BA1_CODPLA)))
	       cNaturez := BI3->BI3_TIPCON
	       cCobert  := BI3->BI3_CODSEG
	   Else		  
		   If BI3->(DbSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA)))
		       cNaturez := BI3->BI3_TIPCON
		       cCobert  := BI3->BI3_CODSEG
		   Else    
		       cMsg := "Produto (BI3) nao cadastrado            " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
		       cMsg += "Produto: " + BA3->(BA3_CODINT+BA3_CODPLA)
		       aadd(aLog,cMsg)
		       (cAliasBD6)->(DBSkip())
		       Loop
		   Endif    
	   Endif
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Inicializa variaveis                                               ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   cNumEve		:= (cAliasBD6)->BD6_CODLDP + "." + (cAliasBD6)->BD6_CODPEG + "." + (cAliasBD6)->BD6_NUMERO
	   dDatCon		:= (cAliasBD6)->BD6_DTDIGI
	   dDatEve		:= (cAliasBD6)->BD6_DATPRO
	   dDTEmissao	:= (cAliasBD6)->E2_EMISSAO 
	   cUsuEve		:= substr((cAliasBD6)->BD6_NOMUSR,1,38)
	   nValor		:= (cAliasBD6)->BD7_VLRAPR
	   cTipoTitulo	:= (cAliasBD6)->BD6_TIPTIT 
	   cNumFat		:= (cAliasBD6)->BD6_NUMFAT
       dDTProv		:= (cAliasBD6)->BD7_DTPRV
       nGlosa		:= (cAliasBD6)->BD7_VLRGLO
       nPago		:= (cAliasBD6)->BD7_VLRPAG
       cMes			:= (cAliasBD6)->BD7_MESPAG

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Identifica tipo de usuario...			                             ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If BG9->BG9_TIPO == "1" // PF
	       cTipFat := "F"
	   Else
	   	   If val(BT5->BT5_TIPOIN) <> val(GetNewPar("MV_PLSCDIE","1"))
	       	   cTipFat := "R" // Repasse
	   	   Else
	       	   If val(BT5->BT5_TIPOIN) <> 0
		   	   	   cTipFat := "E" // Eventual
		       Else
		       	   cTipFat := "J" // PJ
		       Endif
	   	   Endif
	   Endif
	


	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Pocisiona 0peradora...  					                             ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If cTipFat $ "E#R"
		   If ! BA0->(DBSeek(xFilial("BA0")+BA1->BA1_OPEORI))
		       cMsg := "Operadora Origem nao cadastrada    " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
		       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
		       aadd(aLog,cMsg)
	       	   (cAliasBD6)->(DbSkip())
	       	   Loop
		   Endif    
	   Endif
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Posiciona Versao do Contrato...						                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If cTipFat <> "F"
		   If ! BQB->(DBSeek(xFilial("BQB")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
		       cMsg := "Versao do Contrato (BQB) nao cadastrado    " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
		       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
		       aadd(aLog,cMsg)
	       	   (cAliasBD6)->(DbSkip())
	       	   Loop
		   Endif
	   Endif
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Posiciona Cliente...													 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   Do Case
	   	   Case BA3->BA3_COBNIV == "1"
		       cCodCli := BA3->BA3_CODCLI
		       cLoja   := BA3->BA3_LOJA
	   	   Case BQC->BQC_COBNIV == "1" .and. BA3->BA3_TIPOUS <> "1"
		       cCodCli := BQC->BQC_CODCLI
		       cLoja   := BQC->BQC_LOJA
	   	   Case BT5->BT5_COBNIV == "1" .and. BA3->BA3_TIPOUS <> "1"
		       cCodCli := BT5->BT5_CODCLI
		       cLoja   := BT5->BT5_LOJA
		   Otherwise    
		       cCodCli := BG9->BG9_CODCLI
		       cLoja   := BG9->BG9_LOJA
	   EndCase
	       
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Pocisiona SA1...      					                             ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! SA1->(DbSeek(xFilial("SA1")+cCodCli+cLoja))
	       cMsg := "Cliente (SA1) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
	       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
	       aadd(aLog,cMsg)
	       (cAliasBD6)->(DBSkip())
	       Loop
	   Endif    
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Alimenta dados do usuario principal...                                ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   Do Case
	       Case cTipFat == "F"
	       	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_MATRIC + Space(16)
			   cUsrPri := substr(BA1->BA1_NOMUSR,1,38)
			   cCPF    := BA1->BA1_CPFUSR
	       Case cTipFat == "J"	   
	       	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + "." + BA1->BA1_SUBCON
			   cUsrPri := substr(BG9->BG9_DESCRI,1,38)
			   cCPF    := SA1->A1_CGC
	       Otherwise
	           cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + Space(10)
			   cUsrPri := substr(BA0->BA0_NOMINT,1,38)
			   cCPF    := BA0->BA0_CGC
	   EndCase
	
	   If cTipFat == "F" .and. BA1->BA1_TIPREG <> GETMV("MV_PLCDTGP")
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Posiciona no Usuario Titular							                 ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If ! BA1->(DBSeek(xFilial("BA1")+(cAliasBD6)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+GETMV("MV_PLCDTGP"))))
		       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
		       cMsg += "Usuario: " + (cAliasBD6)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+GETMV("MV_PLCDTGP"))
		       aadd(aLog,cMsg)
		       (cAliasBD6)->(DBSkip())
		       Loop
		   Endif
		   
		   cUsrPri := substr(BA1->BA1_NOMUSR,1,38)
	       cCPF    := BA1->BA1_CPFUSR
	       
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Reposiciona o Usuario...	 							                 ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   BA1->(DBSeek(xFilial("BA1")+(cAliasBD6)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))
		   
	   Endif
	   

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Verifica termino do contrato...                                       ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If cTipFat $ "F#J"
		   dTerCon := VerifBloq(BA1->(BA1_CODINT + BA1_CODEMP + BA1_MATRIC),GETMV("MV_PLCDTGP"),dDatAte)
	   Else
		   dTerCon := BQB->BQB_DATFIN
	   Endif
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acumula valores da Guia...                                            ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   cChave := (cAliasBD6)->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD7_CODRDA)
	
	   While ((cAliasBD6)->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD7_CODRDA))==cChave .and. ! (cAliasBD6)->(Eof())
	
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Se nao encontrar a RDA, nao imprime o evento                       ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If  ! BAU->(DBSeek(xFilial("BAU")+(cAliasBD6)->BD7_CODRDA))
		       cMsg := "RDA nao cadastrada                      " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
		       cMsg += "RDA: " + (cAliasBD6)->BD7_CODRDA
		       aadd(aLog,cMsg)
		       (cAliasBD6)->(DBSkip())
		       Loop
		   Else
		   		cPrestador := BAU->BAU_NOME
		   Endif
		  
	       If  BAU->BAU_RECPRO == "1" //Rede Propria
	           nTotProEmit += (cAliasBD6)->BD7_VLRPAG		// nTotProEmit + (cAliasBD6)->BD6_VLRPAG 
	       Else
	           nTotCreEmit += (cAliasBD6)->BD7_VLRPAG		// nTotCreEmit + (cAliasBD6)->BD6_VLRPAG
	       Endif	   
	       
	       dDatPag := (cAliasBD6)->E2_BAIXA		// (cAliasBD6)->BD7_DTGRCP
		   nValor += IIF(!Empty(dDatPag),(cAliasBD6)->BD7_VLRPAG,0) //+ (cAliasBD6)->BD7_VLRPAG
	       (cAliasBD6)->(DBSkip())
	   Enddo
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Verifica se imprime livro                                             ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   		oLivro2:Init()     
			oReport:IncMeter()
			oLivro2:PrintLine()
	    	nSeq++
	       	nTotTotEmit := nTotTotEmit + nValor
	Enddo 



		oReport:Section(1):Finish()
		oReport:SkipLine()
		
		oRedePropria:Init()  
		oRedePropria:Cell("SEQ"):Hide()
		oRedePropria:Cell("NUMEVEN"):Hide()
		oRedePropria:Cell("CONTRATO"):Hide()
		oRedePropria:Cell("NATUREZA"):Hide()
		oRedePropria:Cell("COB"):Hide()
		oRedePropria:Cell("CONHEC"):Hide()
		oRedePropria:Cell("PAGAMEN"):Hide()
		oRedePropria:Cell("NOMEPR"):Hide()
		oRedePropria:Cell("CNPJPR"):Hide() 
		oRedePropria:Cell("USUEVEN"):Hide()
		oRedePropria:Cell("EVENTO"):Hide()
//		oRedePropria:Cell("VENCCONTR"):Hide()
		
		oRedePropria:PrintLine()
		oRedePropria:Finish()
		
		
		oTerceiros:Init()  
		oTerceiros:Cell("SEQ"):Hide()
		oTerceiros:Cell("NUMEVEN"):Hide()
		oTerceiros:Cell("CONTRATO"):Hide()
		oTerceiros:Cell("NATUREZA"):Hide()
		oTerceiros:Cell("COB"):Hide()
		oTerceiros:Cell("CONHEC"):Hide()
		oTerceiros:Cell("PAGAMEN"):Hide()
		oTerceiros:Cell("NOMEPR"):Hide()
		oTerceiros:Cell("CNPJPR"):Hide() 
		oTerceiros:Cell("USUEVEN"):Hide()
		oTerceiros:Cell("EVENTO"):Hide()
//		oTerceiros:Cell("VENCCONTR"):Hide()
	
		oTerceiros:PrintLine()
		oTerceiros:Finish()
		
		oTotalGeral:Init()  
		oTotalGeral:Cell("SEQ"):Hide()
		oTotalGeral:Cell("NUMEVEN"):Hide()
		oTotalGeral:Cell("CONTRATO"):Hide()
		oTotalGeral:Cell("NATUREZA"):Hide()
		oTotalGeral:Cell("COB"):Hide()
		oTotalGeral:Cell("CONHEC"):Hide()
  		oTotalGeral:Cell("PAGAMEN"):Hide()
		oTotalGeral:Cell("NOMEPR"):Hide()
		oTotalGeral:Cell("CNPJPR"):Hide() 
		oTotalGeral:Cell("USUEVEN"):Hide()
		oTotalGeral:Cell("EVENTO"):Hide()
//		oTotalGeral:Cell("VENCCONTR"):Hide()

  		If mv_par07 <>  1

			oEPagoHospPJ:Cell("NUMEVEN"):Hide()
			oEPagoHospPJ:Cell("CONTRATO"):Hide()
			oEPagoHospPJ:Cell("NUMFAT"):Hide()
			oEPagoHospPJ:Cell("PREFIXO"):Hide()
			oEPagoHospPJ:Cell("NUMTIT"):Hide()
			oEPagoHospPJ:Cell("PARCEL"):Hide()
			oEPagoHospPJ:Cell("VLRPAG"):Hide()
			
			oEPagoHospPF:Cell("NUMEVEN"):Hide()
			oEPagoHospPF:Cell("CONTRATO"):Hide()
			oEPagoHospPF:Cell("NUMFAT"):Hide()
			oEPagoHospPF:Cell("PREFIXO"):Hide()
			oEPagoHospPF:Cell("NUMTIT"):Hide()
			oEPagoHospPF:Cell("PARCEL"):Hide()
			oEPagoHospPF:Cell("VLRPAG"):Hide()
			
			oEPagoOdontPJ:Cell("NUMEVEN"):Hide()
			oEPagoOdontPJ:Cell("CONTRATO"):Hide()
			oEPagoOdontPJ:Cell("NUMFAT"):Hide()
			oEPagoOdontPJ:Cell("PREFIXO"):Hide()
			oEPagoOdontPJ:Cell("NUMTIT"):Hide()
			oEPagoOdontPJ:Cell("PARCEL"):Hide()
			oEPagoOdontPJ:Cell("VLRPAG"):Hide()
			                       
			oEPagoOdontPF:Cell("NUMEVEN"):Hide()
			oEPagoOdontPF:Cell("CONTRATO"):Hide()
			oEPagoOdontPF:Cell("NUMFAT"):Hide()
			oEPagoOdontPF:Cell("PREFIXO"):Hide()
			oEPagoOdontPF:Cell("NUMTIT"):Hide()
			oEPagoOdontPF:Cell("PARCEL"):Hide()
			oEPagoOdontPF:Cell("VLRPAG"):Hide()
			
		Endif
		
		oTotalGeral:PrintLine()
		oTotalGeral:Finish()
		oReport:ThinLine()
		         
 		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Legenda...FINALIZANDO O RELATORIO                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	      
	  
	  
		oReport:PrintText(" ")
		oReport:PrintText(STR0029)       
		oReport:PrintText(STR0030) 
		oReport:PrintText(STR0031)       
		oReport:PrintText(STR0032) 
		oReport:PrintText(STR0033)       
		oReport:PrintText(STR0034) 
		oReport:PrintText(STR0035)       
		oReport:PrintText(STR0036) 
		oReport:PrintText(STR0037)       
		oReport:PrintText(STR0038)  
		oReport:PrintText(STR0039)       
		oReport:PrintText("                                                  ")    
		oReport:PrintText("                                                  ")    
	
		oReport:EndPage()
	
	If  lLivro
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime termo de encerramento...	                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !File("EncLvr.ini")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Mensagem quando nao encontra o arquivo                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cMsg := "Arquivo EncLvr.ini nao foi encontrado favor cria-lo " + chr(13)
			cMsg += "no diretorio  " + cSigaadv + chr(13)										
			cMsg += "de acordo com o padrao da ANS " + chr(13)
			cMsg += "Obs.: Nao sera impresso o termo de encerramento do Livro " + chr(13)		
			msgalert(cMsg,"EncLvr.ini nao encontrado")
			lLivro := .F.
		Else
		 	nPagina := oReport:Page() +1   
	 		
			oReport:SetTitle(STR0024 +cNroLvr) 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Criar arquivo trabalho...                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aStru := {}
			aAdd(aStru,{"TipReg" ,"C",003,0})
			aAdd(aStru,{"ConReg" ,"C",500,0})
			cTrb := CriaTrab(aStru,.T.)
			dbUseArea(.T.,,cTrb,"cTrb",.T.,.F.)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizar arquivo trabalho                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("cTrb")
			Append From EncLvr.ini SDF
			
			cTrb->(dbGoTop())
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta vetor                                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aFicha  := {}  
			oEncerramento:PageBreak (.T.)
		 	
			While ! cTrb->(eof())
				If cTrb->TipReg <> "999"
					aadd(aFicha ,cTrb->ConReg)
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Acessa proximo registro                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cTrb->(dbSkip())
			End
			cTrb->(dbCloseArea())
			
			oEncerramento:Init()
			For nTmp:=5 to len(aFicha)
				cTipo =	'01'		
				cTmp := aFicha[nTmp]
				cTexto := &cTmp     
				oEncerramento:PrintLine()
			Next        
	    Endif
	Else
		oEncerramento:Hide()
	Endif
	oEncerramento:Init()
	oEncerramento:PrintLine()
	oEncerramento:Finish() 
	 
	oReport:EndPage()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime log de erros...                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  lLog .and. len(aLog) > 0  
	
		aStru := {}
		aAdd(aStru,{"TipReg" ,"C",003,0})
		aAdd(aStru,{"DESC" ,"C",500,0})
		cTrb := CriaTrab(aStru,.T.)
		dbUseArea(.T.,__LocalDriver,cTrb,"TRB")
		
		For nTmp:=1 to len(aLog)
			RECLOCK("TRB",.T.)
		   		TRB->DESC	:=	aLog[nTmp]
			TRB->(MsUnlock())
		Next 
		
		oOcorrencias:SetMeter(("TRB")->(LastRec()))
		dbSelectArea("TRB") 
		
		TRB->(dbGoTop())
		
		oOcorrencias:PageBreak (.T.)
		 	
		While ! TRB->(eof())
		 	cLog :=  TRB->DESC
			oOcorrencias:Init()
			oOcorrencias:PrintLine()
			
			TRB->(dbSkip())
		End
		
		TRB->(dbCloseArea())
		
		oOcorrencias:Finish()  
	Else
		oOcorrencias:Hide()
	EndIf
	
Endif	

//*~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~*10 MAIORES CONTAS MEDICAS DO PRESTADOR PESSOA JURIDICA*~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~*
If mv_par07 ==  1 .and. mv_par08 == 2

	oReport:Section(7):BeginQuery()	
	
	cMEDPJ := GetNextAlias() 

	cCampos	:= '%BD6_CODPEG, BD6_NUMERO, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DTDIGI, BD6_CODPRO,BD6_VLRPAG,'
	cCampos	+= 'BD6_CODLOC, BD6_CODLDP,BD6_NOMUSR, BD6_DATPRO, BD6_CODOPE, BD6_CODRDA,BD7_VLRPAG, BD7_DTGRCP, BD6_TIPTIT,BD6_NUMFAT,'
	cCampos	+= 'BD6_DTPRO, BD6_DTDIGI, BD6_OPEFAT,BD5_NUMFAT, BD5_PREFIX, BD5_NUMTIT, BD5_PARCEL %'
	
	BeginSql Alias cMEDPJ
	
		SELECT %Exp:cCampos%
		
		 FROM  %table:BD5% BD5, %table:BD6% BD6 ,%table:BD7% BD7                 
		
			WHERE BD6_FILIAL = %xFilial:BD6% 
				AND BD6_CODOPE =  %Exp:mv_par03% 
			   	AND BD6_OPERDA >= %Exp:mv_par03%
			  	AND BD6_CODEMP >= %Exp:mv_par04%
			  	AND BD6_CODEMP <= %Exp:mv_par05%  
			  	AND BD7_DTGRCP >= %Exp:dtos(dDatDe)% 
			  	AND BD7_DTGRCP <= %Exp:dtos(dDatAte)% 
			  	AND BD7_VLRPAG > 0 
			  	AND BD6_FASE IN ('3','4') 
				AND BD6_SITUAC = '1'  
			    AND BD6_TIPGUI NOT IN ('04','05') // 04 - tipo de guia odonto / 05 - tipo de guia reembolso 
				AND BD6_FILIAL = BD7_FILIAL
				AND BD6_CODOPE = BD7_CODOPE 
		        AND BD6_CODLDP = BD7_CODLDP 
		        AND BD6_CODPEG = BD7_CODPEG 
		        AND BD6_NUMERO = BD7_NUMERO 
		        AND BD6_SEQUEN = BD7_SEQUEN 
		        AND BD6.%NotDel% 		  
				AND BD7.%NotDel%  
	        
		   UNION 
		   SELECT BD6_CODPEG, BD6_NUMERO, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DTDIGI, BD6_CODPRO, BD6_VLRPAG, BD6_CODLOC,
		    			BD6_CODLDP, BD6_NOMUSR, BD6_DATPRO, BD6_CODOPE, BD6_CODRDA ,0 BD7_VLRPAG, ' ' BD7_DTGRCP ,BD6_TIPTIT, BD6_NUMFAT, 
		    			BD6_DTPRO,BD6_DTDIGI, BD6_OPEFAT, BD5_NUMFAT, BD5_PREFIX, BD5_NUMTIT, BD5_PARCEL, BD7_DTPRV, BD7_VLRAPR, BD7_MESPAG
		    FROM  %table:BA3% BA3,  %table:BD5% BD5 , %table:BD6% BD6 
		  	WHERE BD6_FILIAL = %xFilial:BD6% 
		 	   AND BD6_CODOPE =  %Exp:mv_par03% 
		 	   AND BD6_OPERDA >= %Exp:mv_par03%
			   AND BD6_CODEMP >= %Exp:mv_par04%
		   	   AND BD6_CODEMP <= %Exp:mv_par05%
			   AND BD6_DTDIGI >= %Exp:Dtos(dDatDe)%
			   AND BD6_DTDIGI <= %Exp:Dtos(dDatAte)%
			   AND BD6_FASE IN ('3','4') 
			   AND BD6_SITUAC = '1' 
 		       AND BD6_TIPGUI NOT IN ('04','05') // 04 - tipo de guia odonto / 05 - tipo de guia reembolso 
			   AND BD6_CODOPE = BD5_CODOPE 
			   AND BD6_CODLDP = BD5_CODLDP 
			   AND BD6_CODPEG = BD5_CODPEG
		       AND BD6_NUMERO = BD5_NUMERO      
			   AND BD5_GUIINT <> ' ' 
		       AND BA3_FILIAL = BD6_FILIAL
		       AND BA3_CODINT = BD6_OPEUSR
		       AND BA3_CODEMP = BD6_CODEMP
		       AND BA3_MATRIC = BD6_MATRIC          
		       AND BA3_TIPOUS = '2'    //tipo de pessoa = juridica
			   AND BA3.%NotDel%   
			   AND BD5.%NotDel%   
			   AND BD6.%NotDel%  
		
		    ORDER BY BD6_VLRPAG DESC
		
	EndSql  
	
	cDebug := GetLastQuery()[2]		//Para debugar a query
	
	oReport:SkipLine() 
	oReport:SkipLine() 	                                                                                                     
	oReport:Section(7):EndQuery(/*Array com os parametros do tipo Range*/)
  	oReport:PageBreak (.T.)            
  	
	oReport:PrintText("*10 MAIORES CONTAS DO PRESTADOR PESSOA JURIDICA:")       
	oReport:FatLine() 	
	
	oEPagoHospPJ:Init()    

	// Alterado para otimizar Loop
	BA1->(DBSetOrder(2)) 
	BG9->(DBSetOrder(1))
  
	While  !(cMEDPJ)->(Eof())  .And. (nCont <= 10)
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Verifica se foi cancelada a impressao                                 ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If oReport:Cancel() 
				Exit
			EndIf   
		
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Inicializa variaveis                                               ³                                                        
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oEPagoHospPJ:Cell("NUMEVEN"):SetBlock({||  (cMEDPJ)->BD6_CODLDP + "." + (cMEDPJ)->BD6_CODPEG + "." + (cMEDPJ)->BD6_NUMERO }) 
	    
		  If BA1->(DBSeek(xFilial("BA1")+(cMEDPJ)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))
		      	If BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
			   		If BG9->BG9_TIPO == "1" // PF
	       				oEPagoHospPJ:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_MATRIC })
			   		Else
			   	 		If val(BT5->BT5_TIPOIN) <> val(GetNewPar("MV_PLSCDIE","1"))
			       	   		oEPagoHospPJ:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP })
			   	        Else
			       	  		 If val(BT5->BT5_TIPOIN) <> 0
				   	   	   		oEPagoHospPJ:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP  })
					         Else
					       	   oEPagoHospPJ:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + "." + BA1->BA1_SUBCON })// PJ
					       	 Endif  
					    Endif
				   	Endif
			    Endif
		  Endif

		oEPagoHospPJ:Cell("NUMFAT"):SetBlock({|| (cMEDPJ)->BD5_NUMFAT }) 
		oEPagoHospPJ:Cell("PREFIXO"):SetBlock({|| (cMEDPJ)->BD5_PREFIX })
		oEPagoHospPJ:Cell("NUMTIT"):SetBlock({|| (cMEDPJ)->BD5_NUMTIT })
		oEPagoHospPJ:Cell("PARCEL"):SetBlock({|| (cMEDPJ)->BD5_PARCEL })  
		oEPagoHospPJ:Cell("VLRPAG"):SetBlock({|| (cMEDPJ)->BD6_VLRPAG })  
		oEPagoHospPJ:PrintLine()
		 (cMEDPJ)->(DBSkip())
		 nCont := nCont + 1
	Enddo
	
	oEPagoHospPJ:Finish() 
	nCont := 0
	//*~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~* 10 MAIORES CONTAS MEDICAS DO PRESTADOR PESSOA FISICA*~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~*
	oReport:Section(8):BeginQuery()	
	
	cMEDPF := GetNextAlias() 
	
		
	BeginSql Alias cMEDPF
	
		// Este select executa os mesmos campos do select acima cMEDPJ que está na variável cCampos
		SELECT %Exp:cCampos%
		
		 FROM  %table:BD5% BD5, %table:BD6% BD6 ,%table:BD7% BD7                 
		
			WHERE BD6_FILIAL = %xFilial:BD6% 
				AND BD6_CODOPE =  %Exp:mv_par03% 
			   	AND BD6_OPERDA >= %Exp:mv_par03%
			  	AND BD6_CODEMP >= %Exp:mv_par04%
			  	AND BD6_CODEMP <= %Exp:mv_par05%  
			  	AND BD7_DTGRCP >= %Exp:dtos(dDatDe)% 
			  	AND BD7_DTGRCP <= %Exp:dtos(dDatAte)% 
			  	AND BD7_VLRPAG > 0 
			  	AND BD6_FASE IN ('3','4') 
				AND BD6_SITUAC = '1'  
				AND BD6_TIPGUI NOT IN ('04','05') // 04 - tipo de guia odonto / 05 - tipo de guia reembolso 
				AND BD6_FILIAL = BD7_FILIAL
				AND BD6_CODOPE = BD7_CODOPE 
		        AND BD6_CODLDP = BD7_CODLDP AND BD6_CODPEG = BD7_CODPEG AND BD6_NUMERO = BD7_NUMERO 
		        AND BD6_SEQUEN = BD7_SEQUEN 
		        AND BD6.%NotDel% 		  
				AND BD7.%NotDel%  
	        
		   UNION 
		   SELECT BD6_CODPEG, BD6_NUMERO, BD6_OPEUSR, BD6_CODEMP,BD6_MATRIC, BD6_TIPREG, BD6_DTDIGI, BD6_CODPRO,BD6_VLRPAG, BD6_CODLOC,
		    			BD6_CODLDP, BD6_NOMUSR, BD6_DATPRO, BD6_CODOPE, BD6_CODRDA ,0 BD7_VLRPAG,' ' BD7_DTGRCP, BD6_TIPTIT, BD6_NUMFAT, 
		    			BD6_DTPRO,BD6_DTDIGI, BD6_OPEFAT, BD5_NUMFAT, BD5_PREFIX, BD5_NUMTIT, BD5_PARCEL, BD7_DTPRV, BD7_VLRAPR, BD7_MESPAG
		    FROM  %table:BA3% BA3,  %table:BD5% BD5 , %table:BD6% BD6 
		  	WHERE BD6_FILIAL = %xFilial:BD6% 
		 	   AND BD6_CODOPE =  %Exp:mv_par03% 
		 	   AND BD6_OPERDA >= %Exp:mv_par03%
			   AND BD6_CODEMP >= %Exp:mv_par04%
		   	   AND BD6_CODEMP <= %Exp:mv_par05%
			   AND BD6_DTDIGI >= %Exp:Dtos(dDatDe)%
			   AND BD6_DTDIGI <= %Exp:Dtos(dDatAte)%
			   AND BD6_FASE IN ('3','4') 
			   AND BD6_SITUAC = '1'
 		       AND BD6_TIPGUI NOT IN ('04','05') // 04 - tipo de guia odonto / 05 - tipo de guia reembolso 
			   AND BD6_CODOPE = BD5_CODOPE 
			   AND BD6_CODLDP = BD5_CODLDP 
			   AND BD6_CODPEG = BD5_CODPEG
		       AND BD6_NUMERO = BD5_NUMERO      
			   AND BD5_GUIINT <> ' ' 
		       AND BA3_FILIAL = BD6_FILIAL
		       AND BA3_CODINT    = BD6_OPEUSR
		       AND BA3_CODEMP   = BD6_CODEMP
		       AND BA3_MATRIC    = BD6_MATRIC          
		       AND BA3_TIPOUS   = '1'    //tipo de pessoa = fisica
			   AND BA3.%NotDel%   
			   AND BD6.%NotDel%  
		
		    ORDER BY BD6_VLRPAG DESC     
		
	EndSql  
	
	cDebug := GetLastQuery()[2]		//Para debugar a query
	
	oReport:SkipLine() 
	oReport:SkipLine() 	                                                                                                     
	oReport:Section(8):EndQuery(/*Array com os parametros do tipo Range*/)
  	oReport:PageBreak (.T.)            
  	
	oReport:PrintText("** 10 MAIORES CONTAS DO PRESTADOR PESSOA FISICA:")       
	oReport:FatLine() 	
	
	oEPagoHospPF:Init()    

	// Alterado posição para otimizar loop
	BA1->(DBSetOrder(2)) 
	BG9->(DBSetOrder(1))
				
	While  !(cMEDPF)->(Eof()) .And. (nCont <= 10)
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Verifica se foi cancelada a impressao                                 ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If oReport:Cancel() 
				Exit
			EndIf   
		
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Inicializa variaveis                                               ³                                                        
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oEPagoHospPF:Cell("NUMEVEN"):SetBlock({||  (cMEDPF)->BD6_CODLDP + "." + (cMEDPF)->BD6_CODPEG + "." + (cMEDPF)->BD6_NUMERO }) 
	    
			If BA1->(DBSeek(xFilial("BA1")+(cMEDPF)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))
		      	If BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
			   		If BG9->BG9_TIPO == "1" // PF
	       				oEPagoHospPF:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_MATRIC })
			   		Else
			   	 		If val(BT5->BT5_TIPOIN) <> val(GetNewPar("MV_PLSCDIE","1"))
			       	   		oEPagoHospPF:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP })
			   	        Else
			       	  		 If val(BT5->BT5_TIPOIN) <> 0
				   	   	   		oEPagoHospPF:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP  })
					         Else
					       	   oEPagoHospPF:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + "." + BA1->BA1_SUBCON })// PJ
					       	 Endif  
					    Endif
				   	Endif
			    Endif
		  Endif

		oEPagoHospPF:Cell("NUMFAT"):SetBlock({|| (cMEDPF)->BD5_NUMFAT }) 
		oEPagoHospPF:Cell("PREFIXO"):SetBlock({|| (cMEDPF)->BD5_PREFIX })
		oEPagoHospPF:Cell("NUMTIT"):SetBlock({|| (cMEDPF)->BD5_NUMTIT })
		oEPagoHospPF:Cell("PARCEL"):SetBlock({|| (cMEDPF)->BD5_PARCEL })  
		oEPagoHospPF:Cell("VLRPAG"):SetBlock({|| (cMEDPF)->BD6_VLRPAG })  
		oEPagoHospPF:PrintLine()
		 (cMEDPF)->(DBSkip()) 
		 nCont := nCont +1 
	Enddo
	
	oEPagoHospPF:Finish() 
	nCont := 0
	
     //*~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~*10 CONTAS ODONTOLOGICAS DO PRESTADOR PESSOA JURIDICA*~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~*
	oReport:Section(9):BeginQuery()	
	
	cODONTPJ := GetNextAlias() 
	
	BeginSql Alias cODONTPJ
	
	
		// Este select executa os mesmos campos do select acima cMEDPJ que está na variável cCampos
		SELECT %Exp:cCampos%
		
		FROM  %table:BD5% BD5, %table:BD6% BD6 ,%table:BD7% BD7                 
		
			WHERE BD6_FILIAL = %xFilial:BD6% 
				AND BD6_CODOPE =  %Exp:mv_par03% 
			   	AND BD6_OPERDA >= %Exp:mv_par03%
			  	AND BD6_CODEMP >= %Exp:mv_par04%
			  	AND BD6_CODEMP <= %Exp:mv_par05%  
			  	AND BD7_DTGRCP >= %Exp:dtos(dDatDe)% 
			  	AND BD7_DTGRCP <= %Exp:dtos(dDatAte)% 
			  	AND BD7_VLRPAG > 0 
			  	AND BD6_FASE IN ('3','4') 
				AND BD6_SITUAC = '1'                              
			    AND BD6_TIPGUI = '04' //tipo de guia odonto
				AND BD6_FILIAL = BD7_FILIAL
				AND BD6_CODOPE = BD7_CODOPE 
		        AND BD6_CODLDP = BD7_CODLDP AND BD6_CODPEG = BD7_CODPEG AND BD6_NUMERO = BD7_NUMERO 
		        AND BD6_SEQUEN = BD7_SEQUEN 
		        AND BD6.%NotDel% 		  
				AND BD7.%NotDel%  
	        
		   UNION 
		   SELECT BD6_CODPEG, BD6_NUMERO, BD6_OPEUSR, BD6_CODEMP,BD6_MATRIC, BD6_TIPREG, BD6_DTDIGI, BD6_CODPRO,BD6_VLRPAG, 
		   		BD6_CODLOC,	BD6_CODLDP, BD6_NOMUSR, BD6_DATPRO, BD6_CODOPE, BD6_CODRDA ,0 BD7_VLRPAG,' ' BD7_DTGRCP,BD6_TIPTIT,BD6_NUMFAT, 
		   		BD6_DTPRO,BD6_DTDIGI, BD6_OPEFAT, BD5_NUMFAT, BD5_PREFIX, BD5_NUMTIT, BD5_PARCEL, BD7_DTPRV, BD7_VLRAPR, BD7_MESPAG
		    FROM  %table:BA3% BA3,  %table:BD5% BD5 , %table:BD6% BD6 
		  	WHERE BD6_FILIAL = %xFilial:BD6% 
		 	   AND BD6_CODOPE =  %Exp:mv_par03% 
		 	   AND BD6_OPERDA >= %Exp:mv_par03%
			   AND BD6_CODEMP >= %Exp:mv_par04%
		   	   AND BD6_CODEMP <= %Exp:mv_par05%
			   AND BD6_DTDIGI >= %Exp:Dtos(dDatDe)%
			   AND BD6_DTDIGI <= %Exp:Dtos(dDatAte)%
			   AND BD6_FASE IN ('3','4') 
			   AND BD6_SITUAC = '1'
			   AND BD6_TIPGUI = '04' //tipo de guia odonto
			   AND BD6_CODOPE = BD5_CODOPE 
			   AND BD6_CODLDP = BD5_CODLDP 
			   AND BD6_CODPEG = BD5_CODPEG
		       AND  BD6_NUMERO = BD5_NUMERO      
			   AND BD5_GUIINT <> ' ' 
		       AND BA3_FILIAL = BD6_FILIAL
		       AND BA3_CODINT    = BD6_OPEUSR
		       AND BA3_CODEMP   = BD6_CODEMP
		       AND BA3_MATRIC    = BD6_MATRIC          
		       AND BA3_TIPOUS   = '2'    //tipo de pessoa = juridica
			   AND BA3.%NotDel%   
			   AND BD6.%NotDel%  
		
		    ORDER BY BD6_VLRPAG DESC     
		
	EndSql  
	
	cDebug := GetLastQuery()[2]		//Para debugar a query
	
	oReport:SkipLine() 
	oReport:SkipLine() 	                                                                                                     
	oReport:Section(9):EndQuery(/*Array com os parametros do tipo Range*/)
  	oReport:PageBreak (.T.)            
  	
	oReport:PrintText("*** 10 MAIORES CONTAS ODONTOLOGICAS DO PRESTADOR PESSOA JURIDICA:")       
	oReport:FatLine() 	
	
	oEPagoOdontPJ:Init()    
	
	// Alterado para otimizar Looping
	BA1->(DBSetOrder(2)) 
	BG9->(DBSetOrder(1))
			
	While  !(cODONTPJ)->(Eof()) .And. (nCont <= 10)
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Verifica se foi cancelada a impressao                                 ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If oReport:Cancel() 
				Exit
			EndIf   
		
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Inicializa variaveis                                               ³                                                        
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oEPagoOdontPJ:Cell("NUMEVEN"):SetBlock({||  (cODONTPJ)->BD6_CODLDP + "." + (cODONTPJ)->BD6_CODPEG + "." + (cODONTPJ)->BD6_NUMERO }) 
	    
		  If BA1->(DBSeek(xFilial("BA1")+(cODONTPJ)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))
		      	If BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
			   		If BG9->BG9_TIPO == "1" // PF
	       				oEPagoOdontPJ:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_MATRIC })
			   		Else
			   	 		If val(BT5->BT5_TIPOIN) <> val(GetNewPar("MV_PLSCDIE","1"))
			       	   		oEPagoOdontPJ:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP })
			   	        Else
			       	  		 If val(BT5->BT5_TIPOIN) <> 0
				   	   	   		oEPagoOdontPJ:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP  })
					         Else
					       	   oEPagoOdontPJ:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + "." + BA1->BA1_SUBCON })// PJ
					       	 Endif  
					    Endif
				   	Endif
			    Endif
		  Endif

		oEPagoOdontPJ:Cell("NUMFAT"):SetBlock({|| (cODONTPJ)->BD5_NUMFAT }) 
		oEPagoOdontPJ:Cell("PREFIXO"):SetBlock({|| (cODONTPJ)->BD5_PREFIX })
		oEPagoOdontPJ:Cell("NUMTIT"):SetBlock({|| (cODONTPJ)->BD5_NUMTIT })
		oEPagoOdontPJ:Cell("PARCEL"):SetBlock({|| (cODONTPJ)->BD5_PARCEL })  
		oEPagoOdontPJ:Cell("VLRPAG"):SetBlock({|| (cODONTPJ)->BD6_VLRPAG })  
		oEPagoOdontPJ:PrintLine()
		 (cODONTPJ)->(DBSkip())             
         nCont := nCont + 1
	Enddo
	
	oEPagoOdontPJ:Finish() 	
    nCont := 0

     //*~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~*10 CONTAS ODONTOLOGICAS DO PRESTADOR PESSOA FISICA*~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~**~*
	oReport:Section(10):BeginQuery()	
	
	cODONTPF := GetNextAlias() 
	
	
	
	BeginSql Alias cODONTPF
	
		SELECT %Exp:cCampos%
		
		FROM  %table:BD5% BD5, %table:BD6% BD6 ,%table:BD7% BD7                 
		
			WHERE BD6_FILIAL = %xFilial:BD6% 
				AND BD6_CODOPE =  %Exp:mv_par03% 
			   	AND BD6_OPERDA >= %Exp:mv_par03%
			  	AND BD6_CODEMP >= %Exp:mv_par04%
			  	AND BD6_CODEMP <= %Exp:mv_par05%  
			  	AND BD7_DTGRCP >= %Exp:dtos(dDatDe)% 
			  	AND BD7_DTGRCP <= %Exp:dtos(dDatAte)% 
			  	AND BD7_VLRPAG > 0 
			  	AND BD6_FASE IN ('3','4') 
				AND BD6_SITUAC = '1'                              
			    AND BD6_TIPGUI = '04' //tipo de guia odonto
				AND BD6_FILIAL = BD7_FILIAL
				AND BD6_CODOPE = BD7_CODOPE 
		        AND BD6_CODLDP = BD7_CODLDP AND BD6_CODPEG = BD7_CODPEG AND BD6_NUMERO = BD7_NUMERO 
		        AND BD6_SEQUEN = BD7_SEQUEN 
		        AND BD6.%NotDel% 		  
				AND BD7.%NotDel%  
	        
		   UNION 
		   SELECT BD6_CODPEG, BD6_NUMERO, BD6_OPEUSR, BD6_CODEMP,BD6_MATRIC, BD6_TIPREG, BD6_DTDIGI, BD6_CODPRO,BD6_VLRPAG, 
		   		BD6_CODLOC, BD6_CODLDP, BD6_NOMUSR, BD6_DATPRO, BD6_CODOPE, BD6_CODRDA ,0 BD7_VLRPAG,' ' BD7_DTGRCP,BD6_TIPTIT,BD6_NUMFAT, 
		   		BD6_DTPRO,BD6_DTDIGI, BD6_OPEFAT, BD5_NUMFAT, BD5_PREFIX, BD5_NUMTIT, BD5_PARCEL, BD7_DTPRV, BD7_VLRAPR, BD7_MESPAG
		    FROM  %table:BA3% BA3,  %table:BD5% BD5 , %table:BD6% BD6 
		  	WHERE BD6_FILIAL = %xFilial:BD6% 
		 	   AND BD6_CODOPE =  %Exp:mv_par03% 
		 	   AND BD6_OPERDA >= %Exp:mv_par03%
			   AND BD6_CODEMP >= %Exp:mv_par04%
		   	   AND BD6_CODEMP <= %Exp:mv_par05%
			   AND BD6_DTDIGI >= %Exp:Dtos(dDatDe)%
			   AND BD6_DTDIGI <= %Exp:Dtos(dDatAte)%
			   AND BD6_FASE IN ('3','4') 
			   AND BD6_SITUAC = '1'
			   AND BD6_TIPGUI = '04' //tipo de guia odonto
			   AND BD6_CODOPE = BD5_CODOPE 
			   AND BD6_CODLDP = BD5_CODLDP 
			   AND BD6_CODPEG = BD5_CODPEG
		       AND  BD6_NUMERO = BD5_NUMERO      
			   AND BD5_GUIINT <> ' ' 
		       AND BA3_FILIAL = BD6_FILIAL
		       AND BA3_CODINT    = BD6_OPEUSR
		       AND BA3_CODEMP   = BD6_CODEMP
		       AND BA3_MATRIC    = BD6_MATRIC          
		       AND BA3_TIPOUS   = '1'    //tipo de pessoa = fisica
			   AND BA3.%NotDel%   
			   AND BD6.%NotDel%  
		
		    ORDER BY BD6_VLRPAG DESC     
		
	EndSql  
	
	cDebug := GetLastQuery()[2]		//Para debugar a query
	
	oReport:SkipLine() 
	oReport:SkipLine() 	                                                                                                     
	oReport:Section(10):EndQuery(/*Array com os parametros do tipo Range*/)
  	oReport:PageBreak (.T.)            
  	
	oReport:PrintText("**** 10 MAIORES CONTAS ODONTOLOGICAS DO PRESTADOR PESSOA FISICA:")       
	oReport:FatLine() 	
	
	oEPagoOdontPF:Init()    
	
	// Alterado para otimizar loop
	 BA1->(DBSetOrder(2)) 
	 BG9->(DBSetOrder(1))	
			
	While  !(cODONTPF)->(Eof()) .And. (nCont <= 10)
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Verifica se foi cancelada a impressao                                 ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If oReport:Cancel() 
				Exit
			EndIf   
		
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Inicializa variaveis                                               ³                                                        
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oEPagoOdontPF:Cell("NUMEVEN"):SetBlock({||  (cODONTPF)->BD6_CODLDP + "." + (cODONTPF)->BD6_CODPEG + "." + (cODONTPF)->BD6_NUMERO }) 
	    
		  If BA1->(DBSeek(xFilial("BA1")+(cODONTPF)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))
		      	If BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
			   		If BG9->BG9_TIPO == "1" // PF
	       				oEPagoOdontPF:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_MATRIC })
			   		Else
			   	 		If val(BT5->BT5_TIPOIN) <> val(GetNewPar("MV_PLSCDIE","1"))
			       	   		oEPagoOdontPF:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP })
			   	        Else
			       	  		 If val(BT5->BT5_TIPOIN) <> 0
				   	   	   		oEPagoOdontPF:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP  })
					         Else
					       	   oEPagoOdontPF:Cell("CONTRATO"):SetBlock({|| BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + "." + BA1->BA1_SUBCON })// PJ
					       	 Endif  
					    Endif
				   	Endif
			    Endif
		  Endif

		oEPagoOdontPF:Cell("NUMFAT"):SetBlock({|| (cODONTPF)->BD5_NUMFAT }) 
		oEPagoOdontPF:Cell("PREFIXO"):SetBlock({|| (cODONTPF)->BD5_PREFIX })
		oEPagoOdontPF:Cell("NUMTIT"):SetBlock({|| (cODONTPF)->BD5_NUMTIT })
		oEPagoOdontPF:Cell("PARCEL"):SetBlock({|| (cODONTPF)->BD5_PARCEL })  
		oEPagoOdontPF:Cell("VLRPAG"):SetBlock({|| (cODONTPF)->BD6_VLRPAG })  
		oEPagoOdontPF:PrintLine()
		 (cODONTPF)->(DBSkip())                             
		 nCont := nCont + 1
	Enddo
	
	oEPagoOdontPF:Finish() 	
    nCont := 0
    
Endif

	
	//10 CONTAS ODONTOLOGICAS DO PRESTADOR PESSOA FISICA
	

Return 
  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Abertura  ºAutor  ³Sueli C. Santos     º Data ³ 19/09/2008  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |PLSR442                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Abertura(oReport)
Local nTmp

	aStru := {}
	aAdd(aStru,{"TipReg" ,"C",003,0})
	aAdd(aStru,{"ConReg" ,"C",500,0})
	cTrb := CriaTrab(aStru,.T.)
	dbUseArea(.T.,,cTrb,"cTrb",.T.,.F.)  
	nPagina := oReport:Page()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizar arquivo trabalho                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("cTrb")
	Append From AbrLvr.ini SDF
	
	cTrb->(dbGoTop())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta vetor                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aFicha  := {}
	
	While ! cTrb->(eof())
		If cTrb->TipReg <> "999"
			aadd(aFicha ,cTrb->ConReg)
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acessa proximo registro                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTrb->(dbSkip())
	End
	
	cTrb->(dbCloseArea())
	
	For nTmp:=4 to len(aFicha)
		cTmp := aFicha[nTmp]  
		oReport:PrintText("" + &cTmp + "")
	Next
	oReport:PrintText(" ")
	oReport:PrintText(" ")
	oReport:PrintText(" ")  

Return()
              
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Sueli C. Santos     º Data ³ 19/09/2008  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta grupo de perguntas                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |PLSR442                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX1()    

Local aHelpP  := {}
Local aHelpE  := {}
Local aHelpS  := {}
Local cPerg	  := "PLR442"

SX1->(dbSetOrder(1))
If SX1->(dbSeek('PLR442'+Space(Len(SX1->X1_GRUPO)-6)+'01',.F.)) .and. AllTrim(SX1->X1_PERGUNT) # 'Ano?'
	While !SX1->(Eof()) .and. AllTrim(SX1->X1_GRUPO) == 'PLR442' 
		RecLock('SX1',.F.)
		SX1->(dbDelete())
		SX1->(msUnlock())
		SX1->(dbSkip())
	EndDo
EndIf

// mv_par01
Aadd( aHelpP, "Informe o ano referência para o       " )
Aadd( aHelpP, "processamento.                        " )
Aadd( aHelpP, "                                      " )
PutSX1(cPerg,"01","Ano?","Ano?","Ano?","mv_ch1","C",4,0,0,"G"," "," "," "," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpP,aHelpP)

aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  
// mv_par02
Aadd( aHelpP, "Informe o trimestre referência para o " )
Aadd( aHelpP, "processamento.                        " )
Aadd( aHelpP, "                                      " )
PutSX1(cPerg,"02","Trimestre?","Trimestre?","Trimestre?","mv_ch2","N",1,0,1,"C"," "," "," "," ","mv_par02","1.o Trimestre"," "," "," ","2.o Trimestre"," "," ","3.o Trimestre"," "," ","4.o Trimestre"," "," "," "," "," ",aHelpP,aHelpP,aHelpP) 

aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  
// mv_par03
Aadd( aHelpP, "Informe a Operadora para o         " )
Aadd( aHelpP, "processamento.                   " )
Aadd( aHelpP, "                                   " )
Aadd( aHelpE, "Informe a Operadora para o         " )
Aadd( aHelpE, "processamento.                   " )
Aadd( aHelpE, "                                   " )
Aadd( aHelpS, "Informe a Operadora para o         " )
Aadd( aHelpS, "processamento.                   " )
Aadd( aHelpS, "                                   " )
PutSX1(cPerg,"03","Operadora?","Operadora?","Operadora?","mv_ch3","C",4,0,0,"G"," "," "," "," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  
// mv_par04
Aadd( aHelpP, "Informe o Grupo Empr. inicial para o   " )
Aadd( aHelpP, "processamento.                       " )
Aadd( aHelpP, "                                       " )
Aadd( aHelpE, "Informe o Grupo Empr. inicial para o   " )
Aadd( aHelpE, "processamento.                       " )
Aadd( aHelpE, "                                       " )
Aadd( aHelpS, "Informe o Grupo Empr. inicial para o   " )
Aadd( aHelpS, "processamento.                       " )
Aadd( aHelpS, "                                       " )
PutSX1(cPerg,"04","Grupo Empr. De?","Grupo Empr. De?","Grupo Empr. De?","mv_ch4","C",4,0,0,"G"," "," "," "," ","mv_par04"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  

// mv_par05
Aadd( aHelpP, "Informe o Grupo Empr. final para o   " )
Aadd( aHelpP, "processamento.                       " )
Aadd( aHelpP, "                                       " )
Aadd( aHelpE, "Informe o Grupo Empr. final para o   " )
Aadd( aHelpE, "processamento.                       " )
Aadd( aHelpE, "                                       " )
Aadd( aHelpS, "Informe o Grupo Empr. final para o     " )
Aadd( aHelpS, "processamento.                       " )
Aadd( aHelpS, "                                       " )
PutSX1(cPerg,"05","Grupo Empr. Ate?","Grupo Empr. Ate?","Grupo Empr. Ate?","mv_ch5","C",4,0,0,"G"," "," "," "," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  

// mv_par06
Aadd( aHelpP, "Informe o tipo de Informacao que " )
Aadd( aHelpP, "sera processada.                " )
Aadd( aHelpP, "                                 " ) 
Aadd( aHelpE, "Informe o tipo de Informacao que " )
Aadd( aHelpE, "sera processada       .          " )
Aadd( aHelpE, "                                 " )
Aadd( aHelpS, "Informe o tipo de Informacao que " )
Aadd( aHelpS, "sera processada       .          " )
Aadd( aHelpS, "                                 " )
PutSX1(cPerg,"06","Imprime?"     , "Imprime?    ","Imprime?"   ,"mv_ch6"  ,"N",1,0,2,"C"," "," "," "," ","mv_par06","Livro"              ,"Livro"                ,"Livro"              ,"Ocorrencias"  ,"Ocorrencias" ,"Ocorrencias","Ambos","Ambos","Ambos"," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  

// mv_par07
Aadd( aHelpP, "Imprime Contas de maior valor   " )
Aadd( aHelpP, "financeiro Hosp. + Odonto  " )
Aadd( aHelpP, "                                       " )
Aadd( aHelpE, "Imprime Contas de maior valor   " )
Aadd( aHelpE, "financeiro Hosp. + Odonto. " )
Aadd( aHelpE, "                                       " )
Aadd( aHelpS, "Imprime Contas de maior valor     " )
Aadd( aHelpS, "financeiro Hosp. + Odonto " )
Aadd( aHelpS, "                                       " )
PutSX1(cPerg,"07","Maiores contas?","Maiores contas?","Maiores contas?" ,"mv_ch7","N",1,0,2,"C"," "," "," "," ","mv_par07" ," Sim"  ,"Sim ","Sim","Não ","Não ","Não "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

// mv_par08
Aadd( aHelpP, "Imprime eventos a Liquidar, " )
Aadd( aHelpP, " Pagos ou Ambos. " )
Aadd( aHelpP, "                                       " )
Aadd( aHelpE, "Imprime eventos a Liquidar  " )
Aadd( aHelpE, " Pagos ou Ambos. " )
Aadd( aHelpE, "                                       " )
Aadd( aHelpS, "Imprime eventos a Liquidar " )
Aadd( aHelpS, " Pagos ou Ambos. " )
Aadd( aHelpS, "                                       " )
PutSX1(cPerg,"08","Eventos?","Eventos?","Eventos?" ,"mv_ch8","N",1,0,3,"C"," "," "," "," ","mv_par08" ," Liquidar","Liquidar","Liquidar","Pagos","Pagos","Pagos","Ambos","Ambos","Ambos"," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

Return()

