#INCLUDE "PLSR444.CH"
#INCLUDE "PROTHEUS.CH"         

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³ PLSR444  ³ Autor ³ Sueli C. Santos       ³ Data ³ 19/09/2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Registros de Eventos Ressarcidos ou Recuperados              ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPLS                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
FUNCTION PLSR444()                                                     

Local oReport

	If FindFunction("TRepInUse") .And. TRepInUse()                                                                                                 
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
±±³Descricao ³ Livro IV ANS - Registros de Eventos Ressarcidos ou         ³±±±  
±±³          ³ Recuperados                                                ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ "PLSR444()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ SIGAPLS                                                    ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function ReportDef()

Local oReport
Local oTotal1, oTotal2, oTotal3, oTotal4, oTotalGeral
Local oBreak, oLivro4RC, oLivro4RE, oNatureza, oEncerramento, oOcorrencias

Private cTitulo    := ""

oReport := TReport():New("PLSR444",cTitulo,"PLR444",{|oReport| ReportPrint(oReport,oLivro4RC,oLivro4RE,oTotal1,oTotal2,oTotal3,oTotal4,oNatureza,oEncerramento,oOcorrencias,oTotalGeral)},STR0002) 
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria novo SX1...						                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()
Pergunte(oReport:uParam,.F.)

oLivro4RC:=TRSection():New(oReport,STR0002,{"TRB"},{STR0005},/*Campos do SX3*/,/*Campos do SIX*/) 
oLivro4RC:SetTotalInLine(.F.)
oLivro4RC:SetHeaderBreak(.T.)
oLivro4RC:SetLineBreak(.T.)

TRCell():New(oLivro4RC,"SEQ"      ,     ,STR0004,"@E 9999"			         ,04					      ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro4RC,"NUMEVEN"  ,"BD5",STR0005,"@R XXXXXXXXXXXXXXXXXXXXXX" ,23						  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro4RC,"CONTRATO" ,"BA1",STR0006,"@R XXXXXXXXXXXXXXXXXXXXXX" ,23                      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Zona Franca"
TRCell():New(oLivro4RC,"EMISSAO"  ,"BD5",STR0009,/*Picture*/				 ,10	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro4RC,"CONHEC"   ,"BD5",STR0049,/*Picture*/    			 ,13      ,) // Data conhecimento evento
TRCell():New(oLivro4RC,"VENCCONTR","BD6",STR0015,/*Picture*/			     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/) // Venc contrato
TRCell():New(oLivro4RC,"NATUREZA" ,"BI3",STR0007,/*Picture*/			     ,1                  	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro4RC,"COB" 	  ,"BI3",STR0008,/*Picture*/	             ,3                       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro4RC,"NOMEPR"   ,"BA1",STR0011,/*Picture*/			     ,35	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oLivro4RC,"CNPJPR"   ,"BA1",STR0012,/*Picture*/			     ,20	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oLivro4RC,"USUEVEN"  ,"BD6",STR0013,/*Picture*/			     ,35                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) // Nome usuário evento
TRCell():New(oLivro4RC,"DATA"     ,"BD5",STR0056,/*Picture*/			     ,10                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) // Data Evento
//TRCell():New(oLivro4RC,"DTPROV"   ,"BD6",STR0049,/*Picture*/    			 ,13      ,) // Data conhecimento evento
TRCell():New(oLivro4RC,"MES"      ,"BD6",STR0057,/*Picture*/    			 ,02      ,) // Mes do Conhecimento
TRCell():New(oLivro4RC,"PRESTADOR","BD6",STR0050,			     			 ,30	  ,) // Nome prestador serviços
TRCell():New(oLivro4RC,"TIPOTITULO","BD6",STR0051,			     			 ,4	      ,) // Tipo de documento
TRCell():New(oLivro4RC,"NUMFAT"	  ,"BD6",STR0052,"@R 9999.99999999"			 ,13	  ,)	// Numero documento
TRCell():New(oLivro4RC,"VALOR"    ,"BD5",STR0016                                    ,"@E 999,999,999.99"			 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"
TRCell():New(oLivro4RC,"DTCTGL"   ,"BD6",STR0053,/*Picture*/    			 ,13      ,)	// Data registro contábil glosa
TRCell():New(oLivro4RC,"DTRESSARC","BD7",STR0054,/*Picture*/				     ,10                	  ,/*lPixel*/,/*{|| code-block de impressao }*/)   //"Dt. Ressarc./Recup"
TRCell():New(oLivro4RC,"VLRESSARC","BD7",STR0055,"@E 999,999,999.99"    ,14                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Vl. Ressarc./Recup"
oReport:Section(1):Cell("VALOR"):SetHeaderAlign("RIGHT") 
oReport:Section(1):Cell("VLRESSARC"):SetHeaderAlign("RIGHT") 

//Totalizadores 
//oLivro4RC:SetTotalText("Total")    
oTotal1:= TRFunction():New(oLivro4RC:Cell("VALOR"),Nil,"SUM",/*oBreak*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)
oTotal1:= TRFunction():New(oLivro4RC:Cell("VLRESSARC"),Nil,"SUM",/*oBreak*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)

oLivro4RE := TRSection():New(oReport,STR0002,{"TRB"},{STR0005},/*Campos do SX3*/,/*Campos do SIX*/) 
oLivro4RE:SetTotalInLine(.F.)
oLivro4RE:SetHeaderBreak(.T.)
oLivro4RE:SetLineBreak(.T.)
TRCell():New(oLivro4RE,"SEQ"      ,     ,STR0004,"@E 9999"			         ,04					      ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro4RE,"NUMEVEN"  ,"BD5",STR0005,"@R XXXXXXXXXXXXXXXXXXXXXX"  ,23						  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro4RE,"CONTRATO" ,"BA1",STR0006,"@R XXXXXXXXXXXXXXXXXXXXXX"  ,23                      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Zona Franca"
TRCell():New(oLivro4RE,"EMISSAO"  ,"BD5",STR0009,/*Picture*/				 ,10	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro4RE,"CONHEC"   ,"BD5",STR0049,/*Picture*/    			 ,13      ,) // Data conhecimento evento
TRCell():New(oLivro4RE,"VENCCONTR","BD6",STR0015,/*Picture*/				     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/) // Venc contrato
TRCell():New(oLivro4RE,"NATUREZA" ,"BI3",STR0007,/*Picture*/				     ,1                  	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro4RE,"COB" 	  ,"BI3",STR0008,/*Picture*/	                 ,3                       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro4RE,"NOMEPR"   ,"BA1",STR0011,/*Picture*/				     ,35	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oLivro4RE,"CNPJPR"   ,"BA1",STR0012,/*Picture*/				     ,20	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oLivro4RE,"USUEVEN"  ,"BD6",STR0013,/*Picture*/				     ,35                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) // Nome usuário evento
TRCell():New(oLivro4RE,"DATA"     ,"BD5",STR0056,/*Picture*/				     ,10                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) // Data Evento
//TRCell():New(oLivro4RE,"DTPROV"   ,"BD6",STR0049,/*Picture*/    			 ,13      ,) // Data conhecimento evento
TRCell():New(oLivro4RE,"MES"      ,"BD6",STR0057,/*Picture*/    			 ,13      ,) // Mes do Conhecimento
TRCell():New(oLivro4RE,"PRESTADOR","BD6",STR0050,			     			 ,30	  ,) // Nome prestador serviços
TRCell():New(oLivro4RE,"TIPOTITULO","BD6",STR0051,			     			 ,4	      ,) // Tipo de documento
TRCell():New(oLivro4RE,"NUMFAT"	  ,"BD6",STR0052,"@R 9999.99999999"			 ,13	  ,)	// Numero documento
TRCell():New(oLivro4RE,"VALOR"    ,"BD5",STR0016                                    ,"@E 999,999,999.99"			 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"
TRCell():New(oLivro4RE,"DTCTGL"   ,"BD6",STR0053,/*Picture*/    			 ,13      ,)	// Data registro contábil glosa
TRCell():New(oLivro4RE,"DTRESSARC","BD7",STR0054,/*Picture*/				     ,10                	  ,/*lPixel*/,/*{|| code-block de impressao }*/)   //"Dt. Ressarc./Recup"
TRCell():New(oLivro4RE,"VLRESSARC","BD7",STR0055,"@E 999,999,999.99"    ,14                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Vl. Ressarc./Recup"
oReport:Section(2):Cell("VALOR"):SetHeaderAlign("RIGHT") 
oReport:Section(2):Cell("VLRESSARC"):SetHeaderAlign("RIGHT") 

//Totalizadores 
//oLivro4RE:SetTotalText("Total")    
oTotal2:= TRFunction():New(oLivro4RE:Cell("VALOR"),Nil,"SUM",/*oBreak*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)       
oTotal2:= TRFunction():New(oLivro4RE:Cell("VLRESSARC"),Nil,"SUM",/*oBreak*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)

oTotalGeral:=TRSection():New(oReport,,{"TRB"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oTotalGeral:SetTotalInLine(.F.)
oTotalGeral:SetHeaderBreak(.T.)
oTotalGeral:SetLineBreak(.T.)
TRCell():New(oTotalGeral,"SEQ"      ,     ,STR0004,"@E 9999"			         ,04					      ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"NUMEVEN"  ,"BD5",STR0005,"@R XXXXXXXXXXXXXXXXXXXXXX"  ,23						  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"CONTRATO" ,"BA1",STR0006,"@R XXXXXXXXXXXXXXXXXXXXXX"  ,23                      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Zona Franca"
TRCell():New(oTotalGeral,"EMISSAO"  ,"BD5",STR0009,/*Picture*/				 ,10	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"CONHEC"   ,"BD5",STR0049,/*Picture*/   			 ,13      ,) // Data conhecimento evento
TRCell():New(oTotalGeral,"VENCCONTR","BD6",STR0015,/*Picture*/				     ,13	  ,/*lPixel*/,/*{|| code-block de impressao }*/) // Venc contrato
TRCell():New(oTotalGeral,"NATUREZA" ,"BI3",STR0007,/*Picture*/				     ,1                  	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"COB" 	  ,"BI3",STR0008,/*Picture*/	                 ,3                       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"NOMEPR"   ,"BA1",STR0011,/*Picture*/				     ,35	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oTotalGeral,"CNPJPR"   ,"BA1",STR0012,/*Picture*/				     ,20	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oTotalGeral,"USUEVEN"  ,"BD6",STR0013,/*Picture*/				     ,35                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) // Nome usuário evento
TRCell():New(oTotalGeral,"DATA"     ,"BD5",STR0056,/*Picture*/				     ,10                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) // Data Evento
//TRCell():New(oTotalGeral,"DTPROV"   ,"BD6",STR0049,/*Picture*/    			 ,13      ,) // Data conhecimento evento
TRCell():New(oTotalGeral,"MES"      ,"BD6",STR0057,/*Picture*/    			 ,13      ,) // Mes do Conhecimento
TRCell():New(oTotalGeral,"PRESTADOR","BD6",STR0050,			     			 ,30	  ,) // Nome prestador serviços
TRCell():New(oTotalGeral,"TIPOTITULO","BD6",STR0051,			     			 ,4	      ,) // Tipo de documento
TRCell():New(oTotalGeral,"NUMFAT"	  ,"BD6",STR0052,"@R 9999.99999999"			 ,13	  ,)	// Numero documento
TRCell():New(oTotalGeral,"VALOR"    ,"BD5",STR0016,"@E 999,999,999.99"			 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"
TRCell():New(oTotalGeral,"DTCTGL"   ,"BD6",STR0053,/*Picture*/    			 ,13      ,)	// Data registro contábil glosa
TRCell():New(oTotalGeral,"DTRESSARC","BD7",STR0054,/*Picture*/				     ,10                	  ,/*lPixel*/,/*{|| code-block de impressao }*/)   //"Dt. Ressarc./Recup"
TRCell():New(oTotalGeral,"VLRESSARC","BD7",STR0055,"@E 999,999,999.99"    ,14	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Vl. Ressarc./Recup"
oReport:Section(3):Cell("VALOR"):SetHeaderAlign("RIGHT") 
oReport:Section(3):Cell("VLRESSARC"):SetHeaderAlign("RIGHT") 

//Totalizadores 
oTotal3:= TRFunction():New(oTotalGeral:Cell("VALOR"),Nil,"SUM",/*oBreak*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)       
oTotal3:= TRFunction():New(oTotalGeral:Cell("VLRESSARC"),Nil,"SUM",/*oBreak*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)

oEncerramento := TRSection():New(oReport,,{"TRB"},,/*Campos do SX3*/,/*Campos do SIX*/)   
TRCell():New(oEncerramento,"CONREG" ,"TRB"," ", ,500 ,/*lPixel*/,/*{|| code-block de impressao }*/)                                                  

oOcorrencias:= TRSection():New(oReport,,{"TRB"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
TRCell():New(oOcorrencias,"DESC" ,"TRB"	,STR0040,/*Picture*/,500,/*lPixel*/,/*{||  }*/)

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
Static Function ReportPrint(oReport,oLivro4RC,oLivro4RE,oTotal1,oTotal2,oTotal3,oTotal4,oNatureza,oEncerramento,oOcorrencias,oTotalGeral)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do relatorio...                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oBreak, oBreak1 
Local nSeq      := 1
Local cNumEve             //Numero do evento
Local cNumCon             //Numero do contrato
Local cNaturez            //natureza
Local cCobert             //cobertura
Local cUsrPri             //nome do usuario principal
Local cCPF                //cpf/cnpj do usuario principal
Local nValor    := 0   //valor do evento
Local dDatEve             //data do reembolso ou ressarcimento do evento
Local pMoeda    := "@E 99,999.99"
Local nTotRess  := 0
Local nTotRecu  := 0
Local aStru     := {}
Local cTipo     := "",i 
Local nTmp
Local lImpL		:= .F. 
Local lTotal	:= .F. 
Local cTexto
Local cDtRe //data do ressarcimento ou recuperacao
Local cVlRe //valor do ressarcimento ou recuperacao
Local cTipoTitulo := "" //tipo de titulo
Local cNumFat     := "" //numero da fatura
Local cPrestador  := ""//prestador
Local dDatDe	:= fCalcDat(MV_PAR01,MV_PAR02,1) 
Local dDatAte	:= fCalcDat(MV_PAR01,MV_PAR02,2)
Private cNroLvr := "0004"
Private cDesc1  :=  ""
Private cSigaadv 		:= Upper(AllTrim(GetPvProfString( GetEnvServer(), "StartPath", "", GetADV97() ))) 


If Empty(MV_PAR01) .OR. Empty(MV_PAR02)
	MsgAlert(STR0042,STR0046) //"O período deve ser determinado."//"Atenção"
	Return()
EndIf
If Empty(MV_PAR03)
	MsgAlert(STR0043,STR0046) //"Operadora deve ser informada."//"Atenção"
	Return()
EndIf
If Empty(MV_PAR04+MV_PAR05)
	MsgAlert(STR0044,STR0046) //"Parametros de Empresa devem ser informados."//"Atenção"
	Return()
EndIf

Do Case
   Case mv_par07 = 1
		cTitulo   :=  STR0047//"Registro de Eventos Resarcidos ou Recuperados (glosa)"
	Case mv_par07 = 2
		cTitulo   :=  STR0048//"Registro de Eventos Resarcidos ou Recuperados (coparticipacao)"
	Otherwise
		cTitulo   := STR0001 //"Registro de Eventos Resarcidos ou Recuperados
EndCase 

cDesc1  := cTitulo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario...				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aStru,{"NUMEVE","C",022,0})
aadd(aStru,{"NUMCON","C",032,0})
aadd(aStru,{"DATEMI","C",008,0})
aadd(aStru,{"NATURE","C",001,0})
aadd(aStru,{"COBERT","C",003,0})
aadd(aStru,{"USRPRI","C",050,0})
aadd(aStru,{"CPFUSU","C",014,0})
aadd(aStru,{"VALTOT","N",013,2})
aadd(aStru,{"DATEVE","C",008,0})
aadd(aStru,{"DATCON","C",008,0})
aadd(aStru,{"TIPREG","C",001,0})
aadd(aStru,{"DTRESSARC","C",013,2})
aadd(aStru,{"VLRESSARC","C",008,0})
aadd(aStru,{"PRESTADOR","C",040,0})

cNomArq	 := CriaTrab( aStru, .T. )
DbUseArea(.T.,,cNomArq,"Tmp",.T.)

Tmp->(DbCreateInd(cNomArq,"TIPREG+NUMEVE",{|| TIPREG+NUMEVE }))
Tmp->(DbSetorder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa vetor com log de ocorrencias                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aLog := {} 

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona indices                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->(DBSetOrder(2)) // Usuarios
BA3->(DBSetOrder(1)) // Familia/Usuario
BI3->(DBSetOrder(1)) // Produto Saude
BG9->(DBSetOrder(1)) // Grupo/Empresa
BQC->(DBSetOrder(1)) // Sub-Contrato
BT5->(DBSetOrder(1)) // Contrato
BA0->(DbSetOrder(1)) // Operadora
SA1->(DBSetOrder(1)) // Cliente

BAU->(DBSetOrder(1)) // RDA
BQU->(DbSetOrder(1)) // Bloqueio Sub-Contrato
BG1->(DbSetOrder(1)) // Bloqueio Familia
BG3->(DbSetOrder(1)) // Bloqueio Usuario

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

cAliasBD5 := GetNextAlias() 
cOrder := "%BD5_MESPAG,BD5_OPEUSR,BD5_CODEMP,BD5_MATRIC,BD5_TIPREG%" 	

cCampos := "%BD5_CODOPE, BD5_CODLDP, BD5_CODPEG, BD5_NUMERO, BD5_OPEUSR, BD5_CODEMP, BD5_CODLOC,"
cCampos += "BD5_MATRIC, BD5_TIPREG, BD5_DATPRO, BD5_VLRGLO, BD5_DTDIGI, BD6_DATCOB, BD6_VLRPF," 
cCampos += "BD7_DTPAGT, BD7_VLRGLO, BD7_DTPRV, BD7_CODRDA AS CODRDA, BD5_NOMUSR, BD7_MESPAG%"

Do Case
Case  mv_par07 = 1 // Glosa	    
	BeginSql Alias cAliasBD5
			
		SELECT %Exp:cCampos% 
		FROM %table:BD5% BD5 ,%table:BD6% BD6 ,%table:BD7% BD7               
		
		WHERE BD5_FILIAL = %xFilial:BD5% 
			AND BD5_CODOPE =  %Exp:mv_par03% 
		   	AND BD5_OPERDA >= %Exp:mv_par03%
		  	AND BD5_CODEMP >= %Exp:mv_par04%
		  	AND BD5_CODEMP <= %Exp:mv_par05%  
		  	AND BD5_DTDIGI >= %Exp:dtos(dDatDe)% 
		  	AND BD5_DTDIGI <= %Exp:dtos(dDatAte)% 
		  	AND BD5_FASE IN ('3','4') 
			AND BD5_SITUAC = '1' 
			AND BD7_VLRGLO > 0 
			AND BD5_FILIAL = BD6_FILIAL 	
		    AND BD5_CODOPE = BD6_CODOPE 
		    AND BD5_CODLDP = BD6_CODLDP 
		    AND BD5_CODPEG = BD6_CODPEG
	        AND BD5_NUMERO = BD6_NUMERO      	   		
			AND BD6_FILIAL = BD7_FILIAL 
			AND BD6_CODOPE = BD7_CODOPE 
			AND BD6_CODLDP = BD7_CODLDP 
			AND BD6_CODPEG = BD7_CODPEG
			AND BD6_NUMERO = BD7_NUMERO 
     		AND BD6_SEQUEN = BD7_SEQUEN 
			AND BD5.%NotDel%  
			AND BD6.%NotDel% 		  
			AND BD7.%NotDel% 	
					 
	   ORDER BY %Exp:cOrder%
	
	EndSql 
Case  mv_par07 = 2 // Coparticipacao 

	BeginSql Alias cAliasBD5
			
		SELECT %Exp:cCampos% 

		FROM %table:BD5% BD5 ,%table:BD6% BD6 ,%table:BD7% BD7               
		
		WHERE BD5_FILIAL = %xFilial:BD5% 
			AND BD5_CODOPE =  %Exp:mv_par03% 
		   	AND BD5_OPERDA >= %Exp:mv_par03%
		  	AND BD5_CODEMP >= %Exp:mv_par04%
		  	AND BD5_CODEMP <= %Exp:mv_par05%  
		  	AND BD5_DTDIGI >= %Exp:dtos(dDatDe)% 
		  	AND BD5_DTDIGI <= %Exp:dtos(dDatAte)% 
		  	AND BD5_FASE IN ('3','4') 
			AND BD5_SITUAC = '1' 
			AND BD6_VLRPF > 0 
			AND BD5_FILIAL = BD6_FILIAL 	
		    AND BD5_CODOPE = BD6_CODOPE 
		    AND BD5_CODLDP = BD6_CODLDP 
		    AND BD5_CODPEG = BD6_CODPEG
	        AND BD5_NUMERO = BD6_NUMERO      
			AND BD6_FILIAL = BD7_FILIAL 
			AND BD6_CODOPE = BD7_CODOPE 
			AND BD6_CODLDP = BD7_CODLDP 
			AND BD6_CODPEG = BD7_CODPEG
			AND BD6_NUMERO = BD7_NUMERO 
     		AND BD6_SEQUEN = BD7_SEQUEN 
			AND BD5.%NotDel%  
			AND BD6.%NotDel% 		  
			AND BD7.%NotDel% 	
	
	ORDER BY %Exp:cOrder%
	
	EndSql 

Otherwise 

	BeginSql Alias cAliasBD5
			
		SELECT %Exp:cCampos% 

		FROM %table:BD5% BD5 ,%table:BD6% BD6 ,%table:BD7% BD7               

		WHERE BD5_FILIAL = %xFilial:BD5% 
			AND BD5_CODOPE =  %Exp:mv_par03% 
		   	AND BD5_OPERDA >= %Exp:mv_par03%
		  	AND BD5_CODEMP >= %Exp:mv_par04%
		  	AND BD5_CODEMP <= %Exp:mv_par05%  
		  	AND BD5_DTDIGI >= %Exp:dtos(dDatDe)% 
		  	AND BD5_DTDIGI <= %Exp:dtos(dDatAte)% 
		  	AND BD5_FASE IN ('3','4') 
			AND BD5_SITUAC = '1' 
			AND BD5_VLRGLO > 0 
			AND BD5_FILIAL = BD6_FILIAL 	
		    AND BD5_CODOPE = BD6_CODOPE 
		    AND BD5_CODLDP = BD6_CODLDP 
		    AND BD5_CODPEG = BD6_CODPEG
	        AND BD5_NUMERO = BD6_NUMERO      
			AND BD6_FILIAL = BD7_FILIAL 
			AND BD6_CODOPE = BD7_CODOPE 
			AND BD6_CODLDP = BD7_CODLDP 
			AND BD6_CODPEG = BD7_CODPEG
			AND BD6_NUMERO = BD7_NUMERO 
     		AND BD6_SEQUEN = BD7_SEQUEN 
			AND BD5.%NotDel%  
			AND BD6.%NotDel% 		  
			AND BD7.%NotDel% 	
		
	ORDER BY %Exp:cOrder%
	
	EndSql 

EndCase

cDebug := GetLastQuery()[2]		//Para debugar a query

oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

TRCell():New(oLivro4RC,"MES"		,""	,"" ,/*Picture*/,,/*lPixel*/,/*{||  }*/)
oBreak := TRBreak():New(oLivro4RC,oLivro4RC:Cell("MES"),STR0023,.F.) 

TRCell():New(oLivro4RE,"MES"		,""	,"" ,/*Picture*/,,/*lPixel*/,/*{||  }*/)
oBreak1 := TRBreak():New(oLivro4RE,oLivro4RE:Cell("MES"),STR0028,.F.) 

If lLivro
	If oReport:Page() =1
		oReport:SetTitle(STR0024 + cNroLvr)  
	EndIf
EndIf   

oReport:OnPageBreak({|| oReport:SetTitle(cTitulo),.T.} )	   		

oLivro4RC:Cell("SEQ")     :SetBlock({|| nSeq }) 
oLivro4RC:Cell("NUMEVEN") :SetBlock({|| cNumEve })
oLivro4RC:Cell("CONTRATO"):SetBlock({|| cNumCon })
oLivro4RC:Cell("NATUREZA"):SetBlock({|| cNaturez })
oLivro4RC:Cell("COB")     :SetBlock({|| cCobert })
oLivro4RC:Cell("CONHEC")  :SetBlock({|| dDatCon })
oLivro4RC:Cell("NOMEPR")  :SetBlock({|| cUsrPri })
oLivro4RC:Cell("CNPJPR")  :SetBlock({|| cCPF })
oLivro4RC:Cell("USUEVEN") :SetBlock({|| cUsuEve })
oLivro4RC:Cell("DATA")    :SetBlock({|| dDatEve })
oLivro4RC:Cell("VENCCONTR")  :SetBlock({|| dTerCon })
oLivro4RC:Cell("VALOR")   :SetBlock({|| nValor })
oLivro4RC:Cell("TIPOTITULO")   :SetBlock({|| cTipoTitulo })
oLivro4RC:Cell("NUMFAT")   :SetBlock({|| cNumFat })
//oLivro4RC:Cell("DTPROV")   :SetBlock({|| dDTProv })
oLivro4RC:Cell("PRESTADOR")   :SetBlock({|| cPrestador })		// Padr(Posicione("BA0",1, xFilial("BA0")+cPrestador,"BA0_NOMINT"),30) })
oLivro4RC:Cell("DTRESSARC")   :SetBlock({|| cDtRe })
oLivro4RC:Cell("VLRESSARC")   :SetBlock({|| cVlRe })
oLivro4RC:Cell("MES")      :SetBlock({|| cMes})

oLivro4RE:Cell("SEQ"):SetBlock({|| nSeq }) 
oLivro4RE:Cell("NUMEVEN"):SetBlock({|| cNumEve })
oLivro4RE:Cell("CONTRATO"):SetBlock({|| cNumCon })
oLivro4RE:Cell("NATUREZA"):SetBlock({|| cNaturez })
oLivro4RE:Cell("COB"):SetBlock({|| cCobert })
oLivro4RE:Cell("CONHEC")  :SetBlock({|| dDatCon })
oLivro4RE:Cell("NOMEPR"):SetBlock({|| cUsrPri })
oLivro4RE:Cell("CNPJPR"):SetBlock({|| cCPF })
oLivro4RE:Cell("USUEVEN") :SetBlock({|| cUsuEve })
oLivro4RE:Cell("DATA"):SetBlock({|| dDatEve })
oLivro4RE:Cell("VENCCONTR")  :SetBlock({|| dTerCon })
oLivro4RE:Cell("VALOR"):SetBlock({|| nValor })
oLivro4RE:Cell("TIPOTITULO")   :SetBlock({|| cTipoTitulo })
oLivro4RE:Cell("NUMFAT")   :SetBlock({|| cNumFat })
//oLivro4RE:Cell("DTPROV")   :SetBlock({|| dDTProv })
oLivro4RC:Cell("PRESTADOR")   :SetBlock({|| cPrestador })		// Padr(Posicione("BA0",1, xFilial("BA0")+cPrestador,"BA0_NOMINT"),30) })
oLivro4RE:Cell("DTRESSARC"):SetBlock({|| cDtRe })
oLivro4RE:Cell("VLRESSARC"):SetBlock({|| cVlRe })
oLivro4RE:Cell("MES")      :SetBlock({|| cMes})

oTotalGeral:Cell("VALOR"):SetBlock({|| nTotRess+nTotRecu })

oEncerramento:Cell("CONREG"):SetBlock({||cTexto })  

                                                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicio da impressao do fluxo do relatório                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oTotal1:SetBreak(oBreak)
oTotal2:SetBreak(oBreak1)
    

oReport:SetMeter((cAliasBD5)->(LastRec()))
dbSelectArea(cAliasBD5) 
oReport:Section(1):Init()
oReport:PrintText("")       
oReport:SkipLine()  


If !(cAliasBD5)->(Eof()) 

	lImpL := .T.  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime livro                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  lLivro
    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime termo de abertura...		                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
Else 
	lLivro := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa BD5 - Glosas				                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !oReport:Cancel() .And. !(cAliasBD5)->(Eof())
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se foi cancelada a impressao                                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oReport:Cancel() 
		Exit
	EndIf 
    
  	lTotal:= .T.
  	
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa BA1-Usuario                                                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! BA1->(DBSeek(xFilial("BA1")+(cAliasBD5)->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)))
       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + (cAliasBD5)->BD5_CODLDP + " / " + (cAliasBD5)->BD5_CODPEG + " / " + (cAliasBD5)->BD5_NUMERO + space(3)
       cMsg += "Usuario: " + (cAliasBD5)->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)
       aadd(aLog,cMsg)
       (cAliasBD5)->(DBSkip())
       Loop
   Endif 
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Se nao encontrar a familia, nao imprimo o evento                   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  ! BA3->(DBSeek(xFilial("BA3")+(cAliasBD5)->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC)))
       cMsg := "Familia/Usuario (BA3) nao cadastrado    " + space(3)
       cMsg += "Local/Peg/Numero: " + (cAliasBD5)->BD5_CODLDP + " / " + (cAliasBD5)->BD5_CODPEG + " / " + (cAliasBD5)->BD5_NUMERO + space(3)
       cMsg += "Usuario: " + (cAliasBD5)->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)
       aadd(aLog,cMsg)
       (cAliasBD5)->(DBSkip())
	       Loop
	   Endif
	
	   If BA3->BA3_TIPOUS <> "1"
	   
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Acessa Sub-Contrato...			                                     ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If ! BQC->(DbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
		       cMsg := "Sub-Contrato (BQC) nao cadastrado            " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD5)->BD5_CODLDP + " / " + (cAliasBD5)->BD5_CODPEG + " / " + (cAliasBD5)->BD5_NUMERO + space(3)
		       cMsg += "Sub-Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
		       aadd(aLog,cMsg)
		       (cAliasBD5)->(DBSkip())
		       Loop
		   Endif    
		
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Acessa Contrato...			                                         ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If ! BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
		       cMsg := "Contrato (BT5) nao cadastrado            " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD5)->BD5_CODLDP + " / " + (cAliasBD5)->BD5_CODPEG + " / " + (cAliasBD5)->BD5_NUMERO + space(3)
		       cMsg += "Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
		       aadd(aLog,cMsg)
		       (cAliasBD5)->(DBSkip())
		       Loop
		   Endif    
		   
	   Endif	

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa Grupo/Empresa...			                                     ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
	       cMsg := "Grupo/Empresa (BG9) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBD5)->BD5_CODLDP + " / " + (cAliasBD5)->BD5_CODPEG + " / " + (cAliasBD5)->BD5_NUMERO + space(3)
	       cMsg += "Grupo/Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
	       aadd(aLog,cMsg)
	       (cAliasBD5)->(DBSkip())
	       Loop
	   Endif    
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa BD1-Local de atendimento									  ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If  ! BD1->(DBSeek(xFilial("BD1")+(cAliasBD5)->BD5_CODOPE+(cAliasBD5)->BD5_CODLOC))
	       cMsg := "Local de Atendimento nao cadastrado     " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBD5)->BD5_CODLDP + " / " + (cAliasBD5)->BD5_CODPEG + " / " + (cAliasBD5)->BD5_NUMERO + space(3)
	       cMsg += "Local: " + (cAliasBD5)->BD5_CODLOC
	       aadd(aLog,cMsg)
	       (cAliasBD5)->(DBSkip())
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
	       cMsg += "Local/Peg/Numero: " + (cAliasBD5)->BD5_CODLDP + " / " + (cAliasBD5)->BD5_CODPEG + " / " + (cAliasBD5)->BD5_NUMERO + space(3)
	       cMsg += "Produto: " + BA3->(BA3_CODINT+BA3_CODPLA)
	       aadd(aLog,cMsg)
		       (cAliasBD5)->(DBSkip())
		       Loop
	   Endif    
   Endif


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
	       cMsg += "Local/Peg/Numero: " + (cAliasBD5)->BD5_CODLDP + " / " + (cAliasBD5)->BD5_CODPEG + " / " + (cAliasBD5)->BD5_NUMERO + space(3)
	       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
	       aadd(aLog,cMsg)
	       (cAliasBD5)->(DBSkip())
	       	   Loop
		   Endif    
	   Endif
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Posiciona Versao do Contrato...						                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If cTipFat <> "F"
		   If ! BQB->(DBSeek(xFilial("BQB")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
		       cMsg := "Versao do Contrato (BQB) nao cadastrado    " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD5)->BD5_CODLDP + " / " + (cAliasBD5)->BD5_CODPEG + " / " + (cAliasBD5)->BD5_NUMERO + space(3)
		       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
		       aadd(aLog,cMsg)
	       	   (cAliasBD5)->(DbSkip())
	       Loop
	   Endif    
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Posiciona Cliente...													 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Do Case
   	   Case BA1->BA1_COBNIV == "1"
       	   cCodCli := BA1->BA1_CODCLI
           cLoja   := BA1->BA1_LOJA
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
       cMsg := "Cliente nao Cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + (cAliasBD5)->BD5_CODLDP + " / " + (cAliasBD5)->BD5_CODPEG + " / " + (cAliasBD5)->BD5_NUMERO + space(3)
       cMsg += "Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
       aadd(aLog,cMsg)
       (cAliasBD5)->(DBSkip())
       Loop
   Endif	   
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicializa variaveis                                               ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cNumEve := (cAliasBD5)->BD5_CODLDP + "." + (cAliasBD5)->BD5_CODPEG + "." + (cAliasBD5)->BD5_NUMERO
   nValor  := (cAliasBD5)->BD5_VLRGLO
   dDatEve := (cAliasBD5)->BD5_DATPRO
   dDatCon := (cAliasBD5)->BD5_DTDIGI
//   dDTProv := (cAliasBD5)->BD7_DTPRV
   cUsuEve := substr((cAliasBD5)->BD5_NOMUSR,1,38)
   cMes    := (cAliasBD5)->BD7_MESPAG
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
	   If ! BA1->(DBSeek(xFilial("BA1")+(cAliasBD5)->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+GETMV("MV_PLCDTGP"))))
	       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBD5)->BD5_CODLDP + " / " + (cAliasBD5)->BD5_CODPEG + " / " + (cAliasBD5)->BD5_NUMERO + space(3)
	       cMsg += "Usuario: " + (cAliasBD5)->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+GETMV("MV_PLCDTGP"))
	       aadd(aLog,cMsg)
	       (cAliasBD5)->(DBSkip())
	       Loop
	   Endif 
	   
	   cUsrPri := substr(BA1->BA1_NOMUSR,1,38)
       cCPF    := BA1->BA1_CPFUSR
       
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Reposiciona o Usuario...	 							                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   BA1->(DBSeek(xFilial("BA1")+(cAliasBD5)->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)))
	   
   Endif
   
   cUsrPri := substr( (alltrim(cUsrPri) + space(50 - len(alltrim(cUsrPri)))),1,50 )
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
   nTotRecu := nTotRecu + nValor
       
   	
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Grava Registro	                                                 ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Tmp->(Reclock("Tmp",.T.))
   Tmp->NUMEVE := cNumEve
   Tmp->NUMCON := cNumCon
   Tmp->NATURE := cNaturez
   Tmp->COBERT := cCobert
   Tmp->USRPRI := cUsrPri
   Tmp->CPFUSU := cCPF
   Tmp->VALTOT := nValor
   Tmp->DATEVE := dtos(dDatEve)
   Tmp->DATCON := dtos(dDatCon)
   Tmp->TIPREG := "G"
   Tmp->DTRESSARC := cDtRe
   Tmp->VLRESSARC := cVlRe
   If  !BAU->(DBSeek(xFilial("BAU")+(cAliasBD5)->CODRDA))
		cPrestador	:= "RDA nao cadastrada: " + (cAliasBD5)->CODRDA
   Else
   		cPrestador	:= BAU->BAU_NOME
   Endif
   Tmp->PRESTADOR	:= cPrestador
   Tmp->(MsUnlock())

   (cAliasBD5)->(DBSkip())

   oLivro4RC:Init()     
   oReport:IncMeter()
   oLivro4RC:PrintLine()
   nSeq++

Enddo
           	
oReport:Section(1):BeginQuery()	

cAliasBE4 := GetNextAlias() 
	cOrder := "%BE4_OPEUSR,BE4_CODEMP,BE4_MATRIC,BE4_TIPREG%" 	

BeginSql Alias cAliasBE4
		
	SELECT BE4_CODOPE, BE4_CODLDP, BE4_CODPEG, BE4_NUMERO, BE4_OPEUSR, BE4_CODEMP,  
		BE4_MATRIC, BE4_TIPREG, BE4_DATPRO, BE4_VLRGLO, BE4_DTDIGI
	FROM %table:BE4% BE4        
	
	WHERE BE4_FILIAL = %xFilial:BE4% 
		AND BE4_CODOPE =  %Exp:mv_par03% 
	   	AND BE4_OPERDA >= %Exp:mv_par03%
	  	AND BE4_CODEMP >= %Exp:mv_par04%
	  	AND BE4_CODEMP <= %Exp:mv_par05%  
	  	AND BE4_DTDIGI >= %Exp:dtos(dDatDe)% 
	  	AND BE4_DTDIGI <= %Exp:dtos(dDatAte)% 
	  	AND BE4_FASE IN ('3','4') 
		AND BE4_SITUAC = '1' 
		AND BE4_VLRGLO > 0 
		AND BE4.%NotDel%  
 
   ORDER BY %Exp:cOrder%

EndSql 
cDebug := GetLastQuery()[2]		//Para debugar a query
oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

oReport:SetMeter((cAliasBE4)->(LastRec()))
dbSelectArea(cAliasBE4)   
If lTotal
	oReport:Section(1):Init()
	oReport:PrintText("")       
	oReport:SkipLine() 
EndIf

If !(cAliasBE4)->(Eof()) .And. !lImpL

	lImpL := .T.                      
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime livro                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  lLivro
    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime termo de abertura...		                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa BE4 - Glosas				                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !oReport:Cancel() .And. !(cAliasBE4)->(Eof())
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se foi cancelada a impressao                                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oReport:Cancel() 
		Exit
	EndIf 
    
	lTotal:= .T.
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa BA1-Usuario                                                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! BA1->(DBSeek(xFilial("BA1")+(cAliasBE4)->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)))
       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + (cAliasBE4)->BE4_CODLDP + " / " + (cAliasBE4)->BE4_CODPEG + " / " + (cAliasBE4)->BE4_NUMERO + space(3)
       cMsg += "Usuario: " + (cAliasBE4)->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)
       aadd(aLog,cMsg)
       (cAliasBE4)->(DBSkip())
       Loop
   Endif 
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Se nao encontrar a familia, nao imprimo o evento                   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  ! BA3->(DBSeek(xFilial("BA3")+(cAliasBE4)->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC)))
       cMsg := "Familia/Usuario (BA3) nao cadastrado    " + space(3)
       cMsg += "Local/Peg/Numero: " + (cAliasBE4)->BE4_CODLDP + " / " + (cAliasBE4)->BE4_CODPEG + " / " + (cAliasBE4)->BE4_NUMERO + space(3)
       cMsg += "Usuario: " + (cAliasBE4)->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)
       aadd(aLog,cMsg)
       (cAliasBE4)->(DBSkip())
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
	       cMsg += "Local/Peg/Numero: " + (cAliasBE4)->BE4_CODLDP + " / " + (cAliasBE4)->BE4_CODPEG + " / " + (cAliasBE4)->BE4_NUMERO + space(3)
	       cMsg += "Produto: " + BA3->(BA3_CODINT+BA3_CODPLA)
	       aadd(aLog,cMsg)
	       cNaturez := space(3)
	       cCobert  := space(3)
	   Endif    
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa Grupo/Empresa...			                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
       cMsg := "Grupo/Empresa (BG9) nao cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + (cAliasBE4)->BE4_CODLDP + " / " + (cAliasBE4)->BE4_CODPEG + " / " + (cAliasBE4)->BE4_NUMERO + space(3)
       cMsg += "Grupo/Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
       aadd(aLog,cMsg)
       (cAliasBE4)->(DBSkip())
       Loop
   Endif    

   If  BA3->BA3_TIPOUS <> "1"

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa Contrato...			                                         ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
	       cMsg := "Contrato (BT5) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBE4)->BE4_CODLDP + " / " + (cAliasBE4)->BE4_CODPEG + " / " + (cAliasBE4)->BE4_NUMERO + space(3)
	       cMsg += "Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
	       aadd(aLog,cMsg)
	       (cAliasBE4)->(DBSkip())
	       Loop
	   Endif    
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa Sub-Contrato...			                                     ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BQC->(DbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
	       cMsg := "Sub-Contrato (BQC) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBE4)->BE4_CODLDP + " / " + (cAliasBE4)->BE4_CODPEG + " / " + (cAliasBE4)->BE4_NUMERO + space(3)
	       cMsg += "Sub-Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
	       aadd(aLog,cMsg)
	       (cAliasBE4)->(DBSkip())
	       Loop
	   Endif    
	
   Endif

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
	       cMsg += "Local/Peg/Numero: " + (cAliasBE4)->BE4_CODLDP + " / " + (cAliasBE4)->BE4_CODPEG + " / " + (cAliasBE4)->BE4_NUMERO + space(3)
	       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
	       aadd(aLog,cMsg)
	       (cAliasBE4)->(DBSkip())
	       Loop
	   Endif    
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Posiciona Cliente...													 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Do Case
   	   Case BA1->BA1_COBNIV == "1"
       	   cCodCli := BA1->BA1_CODCLI
           cLoja   := BA1->BA1_LOJA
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
       cMsg := "Cliente nao Cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + (cAliasBE4)->BE4_CODLDP + " / " + (cAliasBE4)->BE4_CODPEG + " / " + (cAliasBE4)->BE4_NUMERO + space(3)
       cMsg += "Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
       aadd(aLog,cMsg)
       (cAliasBE4)->(DBSkip())
       Loop
   Endif	   
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicializa variaveis                                               ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cNumEve := (cAliasBE4)->BE4_CODLDP + "." + (cAliasBE4)->BE4_CODPEG + "." + (cAliasBE4)->BE4_NUMERO
   dDatEve := (cAliasBE4)->BE4_DATPRO
   nValor  := (cAliasBE4)->BE4_VLRGLO
   dDatCon := (cAliasBE4)->BE4_DTDIGI
   
   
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
	   If ! BA1->(DBSeek(xFilial("BA1")+(cAliasBE4)->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+GETMV("MV_PLCDTGP"))))
	       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBE4)->BE4_CODLDP + " / " + (cAliasBE4)->BE4_CODPEG + " / " + (cAliasBE4)->BE4_NUMERO + space(3)
	       cMsg += "Usuario: " + (cAliasBE4)->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+GETMV("MV_PLCDTGP"))
	       aadd(aLog,cMsg)
	       (cAliasBE4)->(DBSkip())
	       Loop
	   Endif 
	   
	   cUsrPri := substr(BA1->BA1_NOMUSR,1,38)
       cCPF    := BA1->BA1_CPFUSR
       
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Reposiciona o Usuario...	 							                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   BA1->(DBSeek(xFilial("BA1")+(cAliasBE4)->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)))
	   
   Endif
   
   cUsrPri := substr( (alltrim(cUsrPri) + space(50 - len(alltrim(cUsrPri)))),1,50 )

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acumula valores da Guia...                                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nTotRecu := nTotRecu + nValor
       
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se imprime livro                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   //If  lLivro
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Grava Registro	                                                 ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   Tmp->(Reclock("Tmp",.T.))
	   Tmp->NUMEVE := cNumEve
	   Tmp->NUMCON := cNumCon
	   Tmp->NATURE := cNaturez
	   Tmp->COBERT := cCobert
	   Tmp->USRPRI := cUsrPri
	   Tmp->CPFUSU := cCPF
	   Tmp->VALTOT := nValor
	   Tmp->DATEVE := dtos(dDatEve)
	   Tmp->DATCON := dtos(dDatCon)
  	   Tmp->TIPREG := "G"
	   Tmp->DTRESSARC := ""
       Tmp->VLRESSARC := ""
	   Tmp->(MsUnlock())
 
   //Endif

   (cAliasBE4)->(DBSkip())

	oLivro4RC:Init()     
	oReport:IncMeter()
	oLivro4RC:PrintLine()
	nSeq++
Enddo 

If lTotal   
	oReport:Section(1):Finish()
	oReport:SkipLine()
	oReport:IncMeter()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reembolsos...			                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query do relatório da secao 1                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:Section(2):BeginQuery()	

cAliasBKD := GetNextAlias() 
	cOrder := "%BKD_CODINT,BKD_CODEMP,BKD_MATRIC,BKD_TIPREG%" 	

BeginSql Alias cAliasBKD
		
	SELECT BKD_CODRBS, BKD_CODINT, BKD_CODEMP, BKD_MATRIC, BKD_TIPREG,  
		BKD_DATDIG, BKD_DATA, BKD_VLRREM 
	FROM %table:BKD% BKD        
	
	WHERE BKD_FILIAL = %xFilial:BKD% 
		AND BKD_CODINT =  %Exp:mv_par03% 
	  	AND BKD_CODEMP >= %Exp:mv_par04%
	  	AND BKD_CODEMP <= %Exp:mv_par05%  
	  	AND BKD_DATDIG >= %Exp:dtos(dDatDe)% 
	  	AND BKD_DATDIG <= %Exp:dtos(dDatAte)% 
		AND BKD.%NotDel%  
 
   ORDER BY %Exp:cOrder%

EndSql 
cDebug := GetLastQuery()[2]		//Para debugar a query  

oReport:Section(2):EndQuery(/*Array com os parametros do tipo Range*/)

If !(cAliasBKD)->(Eof()) .And. !lImpL

	lImpL := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime livro                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  lLivro
    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime termo de abertura...		                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa BKD - REEMBOLSO			                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !oReport:Cancel() .And. !(cAliasBKD)->(Eof())
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se foi cancelada a impressao                                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	If oReport:Cancel() 
		Exit
	EndIf                      
   
   	lTotal:= .T.
   	
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa BA1-Usuario                                                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! BA1->(DBSeek(xFilial("BA1")+(cAliasBKD)->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)))
       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
       cMsg += "Reembolso: " + (cAliasBKD)->BKD_CODRBS + space(3)
       cMsg += "Usuario: " + (cAliasBKD)->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)
       aadd(aLog,cMsg)
       (cAliasBKD)->(DBSkip())
       Loop
   Endif   
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa BA3-Familia								                  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  ! BA3->(DBSeek(xFilial("BA3")+(cAliasBKD)->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC)))
       cMsg := "Familia/Usuario (BA3) nao cadastrado    " + space(3)
       cMsg += "Reembolso: " + (cAliasBKD)->BKD_CODRBS + space(3)
       cMsg += "Usuario: " + (cAliasBKD)->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)
       aadd(aLog,cMsg)
       (cAliasBKD)->(DBSkip())
       Loop
   Endif    

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa Grupo/Empresa...			                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
       cMsg := "Grupo/Empresa (BG9) nao cadastrado            " + space(3)
       cMsg += "Reembolso: " + (cAliasBKD)->BKD_CODRBS + space(3)
       cMsg += "Grupo/Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
       aadd(aLog,cMsg)
       (cAliasBKD)->(DBSkip())
       Loop
   Endif    
   
   If BA3->BA3_TIPOUS <> "1"
   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa Contrato...			                                         ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
	       cMsg := "Contrato (BT5) nao cadastrado            " + space(3)
	       cMsg += "Reembolso: " + (cAliasBKD)->BKD_CODRBS + space(3)
	       cMsg += "Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
	       aadd(aLog,cMsg)
	       (cAliasBKD)->(DBSkip())
	       Loop
	   Endif    
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa Sub-Contrato...			                                     ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BQC->(DbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
	       cMsg := "Sub-Contrato (BQC) nao cadastrado            " + space(3)
	       cMsg += "Reembolso: " + (cAliasBKD)->BKD_CODRBS + space(3)
	       cMsg += "Sub-Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
	       aadd(aLog,cMsg)
	       (cAliasBKD)->(DBSkip())
	       Loop
	   Endif    

   Endif
   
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
	       cMsg += "Local/Peg/Numero: " + (cAliasBD5)->BD5_CODLDP + " / " + (cAliasBD5)->BD5_CODPEG + " / " + (cAliasBD5)->BD5_NUMERO + space(3)
	       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
	       aadd(aLog,cMsg)
	       (cAliasBKD)->(DBSkip())
	       Loop
	   Endif    
   Endif
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Posiciona Cliente...													 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Do Case
   	   Case BA1->BA1_COBNIV == "1"
       	   cCodCli := BA1->BA1_CODCLI
           cLoja   := BA1->BA1_LOJA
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
   If  ! SA1->(DbSeek(xFilial("SA1")+cCodCli+cLoja))
       cMsg := "Cliente nao Cadastrado            " + space(3)
       cMsg += "Reembolso: " + (cAliasBKD)->BKD_CODRBS + space(3)
       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
       aadd(aLog,cMsg)
       (cAliasBKD)->(DBSkip())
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
	       cMsg += "Reembolso: " + (cAliasBKD)->BKD_CODRBS + space(3)
	       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
	       aadd(aLog,cMsg)
	       (cAliasBKD)->(DBSkip())
	       Loop
	   Endif    
   Endif    
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicializa variaveis                                               ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cNumEve := (cAliasBKD)->BKD_CODRBS
   dDatEve := (cAliasBKD)->BKD_DATA
   nValor  := (cAliasBKD)->BKD_VLRREM
   dDatCon := (cAliasBKD)->BKD_DATDIG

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
	   If ! BA1->(DBSeek(xFilial("BA1")+(cAliasBKD)->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+GETMV("MV_PLCDTGP"))))
	       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
	       cMsg += "Reembolso: " + (cAliasBKD)->BKD_CODRBS + space(3)
	       cMsg += "Usuario: " + (cAliasBKD)->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+GETMV("MV_PLCDTGP"))
	       aadd(aLog,cMsg)
	       (cAliasBKD)->(DBSkip())
	       Loop
	   Endif   
	   
	   cUsrPri := substr(BA1->BA1_NOMUSR,1,38)
       cCPF    := BA1->BA1_CPFUSR
       
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Reposiciona o Usuario...	 							                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   BA1->(DBSeek(xFilial("BA1")+(cAliasBKD)->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)))
	   
   Endif

   cUsrPri := substr( (alltrim(cUsrPri) + space(50 - len(alltrim(cUsrPri)))),1,50 )

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acumula valores da Guia...                                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nTotRess := nTotRess + nValor
       
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se imprime livro                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Grava Registro	                                                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Tmp->(Reclock("Tmp",.T.))
   Tmp->NUMEVE := cNumEve
   Tmp->NUMCON := cNumCon
   Tmp->NATURE := cNaturez
   Tmp->COBERT := cCobert
   Tmp->USRPRI := cUsrPri
   Tmp->CPFUSU := cCPF
   Tmp->VALTOT := nValor
   Tmp->DATEVE := dtos(dDatEve)
   Tmp->DATCON := dtos(dDatCon)
   Tmp->TIPREG := "R"
   Tmp->DTRESSARC := ""
   Tmp->VLRESSARC := ""
   Tmp->(MsUnlock())


   (cAliasBKD)->(DBSkip())

	oLivro4RE:Init()     
	oReport:IncMeter()
	oLivro4RE:PrintLine()
	nSeq++

Enddo 
 
If 	lTotal
	oReport:Section(2):Finish()
	oReport:SkipLine()
	oReport:IncMeter()

	oTotalGeral:Init()
	oTotalGeral:Cell("SEQ"):Hide()
	oTotalGeral:Cell("NUMEVEN"):Hide()
	oTotalGeral:Cell("CONTRATO"):Hide()
	oTotalGeral:Cell("EMISSAO"):Hide()
	oTotalGeral:Cell("NATUREZA"):Hide()
	oTotalGeral:Cell("COB"):Hide()
	oTotalGeral:Cell("NOMEPR"):Hide()
	oTotalGeral:Cell("CNPJPR"):Hide()
	oTotalGeral:Cell("DATA"):Hide()
   
	oTotalGeral:PrintLine()
	oTotalGeral:Finish()
	oReport:SkipLine()
	oReport:ThinLine()
	oReport:IncMeter()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime Legenda...					                                     ³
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
	oEncerramento:Finish() 
	 
	oReport:EndPage()                               
	
	
	oOcorrencias:Cell("DESC")   :SetBlock({||cLog })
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

  
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAliasBKD)->(dbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo temporario...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMP->(dbCloseArea()) 

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Abertura  ºAutor  ³Sueli C. Santos     º Data ³ 19/09/2008  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |PLSR444                                                     º±±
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
±±ºUso       |PLSR444                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX1()    

Local aHelpP  := {}
Local aHelpE  := {}
Local aHelpS  := {}   
Local cPerg	  := "PLR444"

SX1->(dbSetOrder(1))
If SX1->(dbSeek('PLR444    '+'01',.F.)) .and. AllTrim(SX1->X1_PERGUNT) # 'Ano?'
	RecLock('SX1',.F.)
	SX1->(dbDelete())
	SX1->(msUnlock())
EndIf

If SX1->(dbSeek('PLR444    '+'02',.F.)) .and. AllTrim(SX1->X1_PERGUNT) # 'Trimestre?'
	RecLock('SX1',.F.)
	SX1->(dbDelete())
	SX1->(msUnlock())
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
Aadd( aHelpP, "Informe a trimestre referência para o " )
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
PutSX1(cPerg,"03","Operadora ?","Operadora ?","Operadora ?","mv_ch3","C",4,0,0,"G"," "," "," "," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 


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
PutSX1(cPerg,"04","Grupo Empr. De ?","Grupo Empr. De ?","Grupo Empr. De ?","mv_ch4","C",4,0,0,"G"," "," "," "," ","mv_par04"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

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
PutSX1(cPerg,"05","Grupo Empr. Ate ?","Grupo Empr. Ate ?","Grupo Empr. Ate ?","mv_ch5","C",4,0,0,"G"," "," "," "," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 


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
PutSX1(cPerg,"06","Imprime ?","Imprime ?","Imprime ?","mv_ch6","N",1,0,1,"C"," "," "," "," ","mv_par06","Livro","Livro","Livro","Ocorrencias","Ocorrencias","Ocorrencias","Ambos","Ambos","Ambos"," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 


// mv_par07
Aadd( aHelpP, "Informe o tipo de Evento que " )
Aadd( aHelpP, "sera processada.                " )
Aadd( aHelpP, "                                 " ) 
Aadd( aHelpE, "Informe o tipo de Evento que " )
Aadd( aHelpE, "sera processada       .          " )
Aadd( aHelpE, "                                 " )
Aadd( aHelpS, "Informe o tipo de Evento que " )
Aadd( aHelpS, "sera processada       .          " )
Aadd( aHelpS, "                                 " )
PutSX1(cPerg,"07","Evento?","Evento?","Evento ?","mv_ch7","N",1,0,1,"C"," "," "," "," ","mv_par07","Glosa","Glosa","Glosa","Coparticipacao","Coparticipacao","Coparticipacao","Ambos","Ambos","Ambos"," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 


Return()

