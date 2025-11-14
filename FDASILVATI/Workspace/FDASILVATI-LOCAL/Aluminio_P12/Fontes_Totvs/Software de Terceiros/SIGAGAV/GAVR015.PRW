#INCLUDE "GAVR015.ch"
#include "protheus.ch"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GAVR015 ³ Autor ³Joeudo Santana Ferreira ³ Data ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de Despesas do Caixinha     	                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/   

Function GAVR015()
Local oReport
Private cPerg := "GVR015"       

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef()
	oReport:PrintDialog()
Else
	GAVR015R3()   
EndIf
Return  
                                      
                                                                 
/*     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ReportDef³Autor  ³Joeudo Santana Ferreira³Data  ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 	Relatorio de Despesas do Caixinha   		              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ oExpO1: Objeto do relatorio                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                         
Static Function ReportDef()

Local oReport 
Local oSection1    
Local oSection2    
Local oSection3    
Local oCell
Local oBreak

Local cTitle := STR0001 //"Despesas do Caixinha"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                                   ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ mv_par01  //  Armazem De  ?                                            ³
//³ mv_par02  //          Ate ?                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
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
oReport := TReport():New("GAVR015",cTitle,"GVR015",{|oReport| ReportPrint(oReport)},STR0001) //"Despesas do Caixinha"
oReport:SetLandscape()  
oReport:HideParamPage() 
oReport:SetTotalInLine(.F.) 
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                                                                        ³
//³                      Definicao das Secoes                              ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 01                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,STR0002 ,{"FTJ"},/*aOrdem*/)   //"Caixinha"

TRCell():New(oSection1,"TXT","FSR",STR0003 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Caixinha:"
TRCell():New(oSection1,"CODCX",,STR0004 /*Titulo*/,/*Picture*/,120,/*lPixel*/,/*{|| code-block de impressao }*/) //"Código do Caixinha"

oSection1:SetHeaderSection(.F.) //Nao imprime o cabeçalho da secao      


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 02                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oSection2:= TRSection():New(oSection1,STR0001,{"FTJ"},/*aOrdem*/)   //"Despesas do Caixinha"

TRCell():New(oSection2,"DATADIG",,STR0006  /*Titulo*/,/*Picture*/,TamSx3("FTJ_DATDIG")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Dt. Lanct."
TRCell():New(oSection2,"DATADOC",,STR0007 /*Titulo*/,/*Picture*/,TamSx3("FTJ_DATA")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Dt. Docto"
TRCell():New(oSection2,"NUMDOC",,STR0008 /*Titulo*/,/*Picture*/,TamSx3("FTE_NUM")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Nr. Lanct."
TRCell():New(oSection2,"ASSUNTO",,STR0009 /*Titulo*/,/*Picture*/,TamSx3("FSI_ASSUNT")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Assunto/Cli"
TRCell():New(oSection2,"DESCRI",,STR0010 /*Titulo*/,/*Picture*/,TamSx3("FSI_TIMEK")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Timekeeper-Nome Adot."
TRCell():New(oSection2,"TIPODESP",,STR0011 /*Titulo*/,/*Picture*/,TamSx3("FSI_TIPOD")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"T. Desp"
TRCell():New(oSection2,"CODNARRAT",,STR0012 /*Titulo*/,,60,/*lPixel*/,/*{|| code-block de impressao }*/)// //"Narrativa"
TRCell():New(oSection2,"VALOR",,STR0013 /*Titulo*/,PesqPict("FSI","FSI_VLRORI"),TamSx3("FSI_VLRORI")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Valor"

//Faz o alinhamento do cabecalho das celulas
oSection2:Cell("VALOR"  ):SetHeaderAlign("CENTER")

oSection2:SetHeaderSection() //Define o cabecalho da secao como padrao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 03                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oSection3 := TRSection():New(oSection2, STR0014)  //"TOTAL"

TRCell():New(oSection3,"TXTTOTAL"	,       , STR0014	,								, 31 ,/*lPixel*/,/*CodeBlock*/) //"Totais"	 //"Total"
//TRCell():New(oSection3,"DATADIG",,"Dt. Lanct."  /*Titulo*/,/*Picture*/,TamSx3("FTJ_DATDIG")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection3,"DATADOC",,"Dt. Docto" /*Titulo*/,/*Picture*/,TamSx3("FTJ_DATA")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection3,"NUMDOC",,"Nr. Lanct." /*Titulo*/,/*Picture*/,TamSx3("FTE_NUM")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"ASSUNTO",,STR0009 /*Titulo*/,/*Picture*/,TamSx3("FSI_ASSUNT")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Assunto/Cli"
TRCell():New(oSection3,"DESCRI",,STR0010 /*Titulo*/,/*Picture*/,TamSx3("FSI_TIMEK")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Timekeeper-Nome Adot."
TRCell():New(oSection3,"TIPODESP",,STR0011 /*Titulo*/,/*Picture*/,TamSx3("FSI_TIPOD")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"T. Desp"
TRCell():New(oSection3,"CODNARRAT",,STR0012 /*Titulo*/,,60,/*lPixel*/,/*{|| code-block de impressao }*/)// //"Narrativa"
TRCell():New(oSection3,"VALOR",,STR0013 /*Titulo*/,PesqPict("FSI","FSI_VLRORI"),TamSx3("FSI_VLRORI")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Valor"

//Oculta as celulas
oSection3:Cell("ASSUNTO"  ):Hide()
oSection3:Cell("DESCRI"  ):Hide()
oSection3:Cell("TIPODESP"  ):Hide()
oSection3:Cell("CODNARRAT"  ):Hide()

oSection3:SetHeaderSection(.F.)	//Nao imprime o cabeçalho da secao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 04                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection4 := TRSection():New(oSection3, STR0015) //"Totais/Filial" //"Resumo"

TRCell():New(oSection4,STR0015	,       , STR0015	,								, 17 ,/*lPixel*/,/*CodeBlock*/) //"Totais"	 //"RESUMO"###"RESUMO"

oSection4:SetHeaderSection(.F.)	//Nao imprime o cabeçalho da secao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 05                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection5 := TRSection():New(oSection4, STR0015)  //"Resumo"

TRCell():New(oSection5,"TPDESCR",,STR0016 /*Titulo*/,/*Picture*/,TamSx3("FSA_APELID")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Timekeeper"
TRCell():New(oSection5,"VLTP"	,		  , STR0017 , PesqPict("FSI","FSI_VLRORI") , TamSx3("FSI_VLRORI")[1] ,/*lPixel*/,/*CodeBlock*/)// //"Valor Original"

oSection5:SetHeaderSection(.F.)	//Nao imprime o cabeçalho da secao


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 06                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection6 := TRSection():New(oSection5, STR0014) //"Totais/Filial" //"Total"

TRCell():New(oSection6,STR0015	,       , STR0015	,								, 31 ,/*lPixel*/,/*CodeBlock*/) //"Totais"	 //"RESUMO"###"RESUMO"
TRCell():New(oSection6,STR0014,,STR0014 /*Titulo*/,PesqPict("FSI","FSI_VLRORI"),TamSx3("FSI_VLRORI")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"TOTAL"###"TOTAL"


oSection6:SetHeaderSection(.F.)	//Nao imprime o cabeçalho da secao



Return(oReport) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³ReportPrint ºAutor  | Joeudo Santana Ferreira ºData  ³ 09/28/06    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Funcao para exibição dos dados utilizados no relatorio           º±±
±±º          ³  Imprime cabecalho e corpo.                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/       
Static Function ReportPrint(oReport)
                                           
Local oSection1  := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1) 
Local oSection3 := oReport:Section(1):Section(1):Section(1)                        
Local oSection4 := oReport:Section(1):Section(1):Section(1):Section(1)                        
Local oSection5 := oReport:Section(1):Section(1):Section(1):Section(1):Section(1)                        
Local oSection6 := oReport:Section(1):Section(1):Section(1):Section(1):Section(1):Section(1)                        
Local nTot1:=0,nTot2:=0
Local nTotG1:=0,nTotG2:=0
Local cCaixa	:= ""   
Local nLinha	:= 0    
Local nVlrUni  := 0
Local nVlreal	:= 0
Local mNarrat                              
Local aCaixas  := {}
Local nY			:= 0
Local nX			:= 0
Local aResumo  := {}
Local nTotDesp := 0
Local cIdioma		:= SuperGetMV("MV_GAVIDIP",,"POR")	//	Idioma padrao para descricao das despesas
Local cFilter := "%%"
If !Empty(AllTrim(oReport:Section(1):GetSqlExp("FTJ")))
	cFilter := "%AND " + oReport:Section(1):GetSqlExp("FTJ")+"%"
Endif

aCaixas := GavCodCx()	// Alimenta o array aCaixas com os caixas habilitados para o usuario logado no Protheus                                           

If Len(aCaixas) == 0
	
	Aviso( STR0018 , STR0019 , { STR0020 } )  //"Verifique os parâmetros do caixinha"###"Os caixas informados nos parâmetros não existem, não estão habilitados para você, ou não há caixinhas vinculados ao seu usuário. O relatório não será emitido"###"OK"
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definicoes da secao 3.	(Totais por assunto)		    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSection3:Cell("TXTTOTAL"):SetBlock( { || STR0021 } )	//"Totais : " ### "TOTAL GERAL : " //"TOTAL :"
	oSection3:Cell("VALOR" ):SetBlock( { || nTot1 } )
	
	oSection3:Cell("VALOR"	 ):Picture( TM(nTot1,17,2))
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definicoes da secao 3.	(Total Geral)		    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSection4:Cell(STR0015):SetBlock( { || STR0015 } )	//"Totais : " ### "TOTAL GERAL : " //"RESUMO"###"RESUMO"


	oSection6:Cell(STR0015 ):SetBlock( { || STR0014 } ) //"RESUMO"###"TOTAL"
	oSection5:Cell("VLTP" ):SetBlock( { || nTotG2 } )
	
	oSection5:Cell("VLTP"):Picture( TM(nTotG1,17,2))
	
	
	
		oSection1:BeginQuery()
	
		BeginSql Alias 'QRYTRB'      
			SELECT DISTINCT 
 					 FTJ.FTJ_DATDIG  AS DATADIG,
					 FTJ.FTJ_DATA    AS DATADOC, 
					 FTE.FTE_NUM     AS NUMDOC, 
					 FTE.FTE_CODCX   AS CODCX, 
					 FSI.FSI_ASSUNT  AS ASSUNTO, 
					 FSI.FSI_TIMEK   AS TIMEK, 
					 FSI.FSI_TIPOD   AS TIPODESP, 
			       FSI.FSI_CODRAT  AS CODNARRAT, 
					 FSI.FSI_VLRORI  AS VALOR 
			FROM %table:FTJ% FTJ, %table:FTE% FTE,%table:FSI% FSI
			WHERE FTJ_FILIAL = %xFilial:FTJ%   
			 AND FTE_FILIAL = %xFilial:FTE% 
			 AND FSI_FILIAL = %xFilial:FSI% 
			 AND FTJ_DATDIG   BETWEEN %exp:MV_PAR01% AND %exp:MV_PAR02% 
			 AND FTJ_DATA  BETWEEN %exp:MV_PAR03% AND %exp:MV_PAR04%
			 AND FTE_CODCX  BETWEEN %exp:MV_PAR05% AND %exp:MV_PAR06% 
			 AND FTE.FTE_DTDIG = FTJ.FTJ_DATDIG
			 AND FSI.FSI_DATDIG = FTJ.FTJ_DATDIG			 
			 AND FTE.FTE_NUM + FTE.FTE_ITEM = FTJ.FTJ_CHAVE 
			 AND FSI.FSI_CODDOC = FTJ.FTJ_CODIGO
			 AND FTJ.%NotDel% %exp:cFilter%		 
			 AND FTE.%NotDel%
			 AND FSI.%NotDel%			 
			 ORDER BY FTE.FTE_CODCX,FTJ.FTJ_DATA,FTJ.FTJ_DATDIG
	
		EndSql
			                                 				
		oSection1:EndQuery() 
	
	While   !oReport:Cancel() .And. ('QRYTRB')->(!Eof())
	  
	  	oReport:SetTitle(STR0001)   //"Despesas do Caixinha"
	  	       
			//"Pula" informacoes que sao de caixinhas de outros usuarios			

		If nY := (aScan( aCaixas , { |x| AllTrim(x) == Alltrim(('QRYTRB')->CODCX)  } )) <= 0
			('QRYTRB')->(dbSkip())
			Loop
		EndIf


	
		
		If cCaixa != ('QRYTRB')->CODCX
	                         		          
			oSection1:init() 	
	  		
			Osection1:Cell("TXT"):SetValue(STR0022)	 //"Caixinha: "
			Osection1:Cell("CODCX"):SetValue(('QRYTRB')->CODCX )			
	  		oSection1:PrintLine()  	
	  		oSection1:finish()
			cCaixa := ('QRYTRB')->CODCX
	
		  				
		EndIf    	
	            	
		Do While  !oReport:Cancel() .And. ('QRYTRB')->(!Eof()) .And. cCaixa ==  ('QRYTRB')->CODCX                                                                             
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Para assuntos diferentes, faz a impressao.                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	      oSection2:init()        
	      Osection2:Cell("DATADIG"):SetValue(STOD(('QRYTRB')->DATADIG))
	      Osection2:Cell("DATADOC"):SetValue(STOD(('QRYTRB')->DATADOC))
	      Osection2:Cell("NUMDOC"):SetValue(('QRYTRB')->NUMDOC) 
	      Osection2:Cell("ASSUNTO"):SetValue(('QRYTRB')->ASSUNTO)     
		   Osection2:Cell("DESCRI"):SetValue(SubStr( ('QRYTRB')->TIMEK + "-" + (Posicione("FSA",1,xFilial("FSA")+('QRYTRB')->TIMEK,"FSA_NOME")), 1 , 24 ))  		   
	      Osection2:Cell("TIPODESP"):SetValue(('QRYTRB')->TIPODESP)     		   
		 		
			mNarrat   := MSMM( ('QRYTRB')->CODNARRAT,,,,,,,,,"FTZ")
	          
	      If !Empty( mNarrat )
		      Osection2:Cell("CODNARRAT"):SetValue(mNarrat)     	      
	      EndIf
	
		 	oReport:IncMeter()          		
	
	 		If (oReport:row()+oReport:lineheight()* nLinha) > oReport:PageHeight()
	 			oReport:EndPage()   
	 			nLinha:= 0                                                      
	 		EndIf  
	
	      Osection2:Cell("VALOR"):SetValue(('QRYTRB')->VALOR)     	       		

		 	oSection2:PrintLine()
		 	nTot1+=('QRYTRB')->VALOR
		 	
			If ( nX := aScan( aResumo , { |x| AllTrim( x[1] ) == ('QRYTRB')->TIPODESP  } ) ) > 0
				aResumo[nX,2] += ('QRYTRB')->VALOR
			Else
				aAdd(aResumo,{ ('QRYTRB')->TIPODESP , ('QRYTRB')->VALOR })
			EndIf		 	

		 	('QRYTRB')->(dbSkip())  
	
	
		EndDo	
		oReport:ThinLine()
		oSection2:finish()
		oSection3:Init()
		oSection3:PrintLine()
		oSection3:Finish()
		oReport:ThinLine() 
		nTot1:=0

	EndDo                      
Endif
	oReport:EndPage()
	oSection4:Init()  
	oSection4:PrintLine()
	oSection4:Finish()
	oReport:ThinLine()
	oSection5:Init()  
	
	aResumo  := aSort(aResumo)
	nTotDesp	:= 0	
	FT2->(dbSetorder(2))		//	FT2_FILIAL+FT2_ENTIDA+FT2_CODENT+FT2_IDIOMA
	For nX := 1 to Len(aResumo)
		If ( FT2->(dbSeek( xFilial("FT2") + "FSG" + aResumo[nX,1] + " " + cIdioma )) )
		   Osection5:Cell("TPDESCR"):SetValue(aResumo[nX,1] + "-" + FT2->FT2_DESCRI)     	       			
		Else
		   Osection5:Cell("TPDESCR"):SetValue(aResumo[nX,1])     	       			
		EndIf
	   Osection5:Cell("VLTP"):SetValue(aResumo[nX,2])     	       			
		nTotDesp += aResumo[nX,2]
		oSection5:PrintLine()
	Next nX           
oSection5:Finish()	
oReport:ThinLine()
oSection6:Init() 
Osection6:Cell("TOTAL"):SetValue(nTotDesp)     	       			
oSection6:PrintLine()
oSection6:Finish()
oReport:ThinLine()
Return( NIL )     


//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³ GAVR015  º Autor ³ Ronald Piscioneri  º Data ³ 15/12/2006  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³ Relatorio de Despesas do Caixinha                          º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ SIGAGAV - Gestao Advocaticia                               º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Function GAVR015R3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1         := STR0023 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0024 //"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0001 //"Despesas do Caixinha"
Local cPict          := ""
Local titulo       	:= STR0001 //"Despesas do Caixinha"
Local nLin         	:= 80
Local Cabec1       	:= ""
Local Cabec2       	:= STR0025 //"Dt.Lanct  Dt.Docto   Nr.Lanct.   Assunto/Cli. Timekeeper-Nome Adot.  T.Desp                   Narrativa                        Valor"
Local Imprime      	:= .T.
Local cString			:= "FTJ"
Local aOrd 				:= {}

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 132
Private tamanho      := "M"
Private nomeprog     := "GAVR015"
Private nTipo        := 18
Private aReturn      := { STR0026, 1, STR0027 , 2, 2, 1, "", 1}  //"Zebrado"###"Administração"
Private nLastKey     := 0
Private cPerg       	:= "GVR015"
Private cbtxt      	:= Space(10)
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "GAVR015"


Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.T.)

If nLastKey == 27
	Return Nil
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return Nil
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Execucao do relatorio e da Query ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunRpt( @Cabec1 , @Cabec2 , @Titulo , @nLin ) },Titulo)

Return Nil



//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºFun‡„o    ³ RUNRPT   º Autor ³Ronald Piscioneri   º Data ³ 15/12/2006  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
//±±º          ³ monta a janela com a regua de processamento.               º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ Programa principal                                         º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function RunRpt( Cabec1 , Cabec2 , Titulo , nLin )

Local cQuery		:= ""											//	Sentenca SQL
Local cNarrat 		:= ""											//	Guarda strings das narrativas
Local cFilFTE		:= xFilial("FTE")							// Filial da tabela FTE
Local cFilFTJ		:= xFilial("FTJ")							// Filial da tabela FTJ
Local cFilFSI		:= xFilial("FSI")							// Filial da tabela FSI
Local cFilFSA		:= xFilial("FSA")							// Filial da tabela FSA
Local cPictVal		:= PesqPict("FSI","FSI_VLRORI")		//	Picture para valores
Local cIdioma		:= SuperGetMV("MV_GAVIDIP",,"POR")	//	Idioma padrao para descricao das despesas
Local nX				:= 0											//	Guarda posicao de um elemento de um array, ou contador para For-Next
Local nY				:= 0											//	Contador para For-Next aninhado
Local nTotDesp 	:= 0											//	Totaliza as Despesas para impressao ao termino do relatorio
Local aResumo		:=	{}											//	Resumo por Tipo de Despesa - a ser impresso na ultima pagina
Local aAreaFT2 	:=	{}											//	Guarda area de trabalho da tabela FT2
Local aTextMemo	:=	{}											//	Guarda em array as strings das narrativas
Local aCaixas		:=	{}											// Caixinhas habilitados para o usuario corrente
Local cCxAnt       := ""



aCaixas := GavCodCx()	// Alimenta o array aCaixas com os caixas habilitados para o usuario logado no Protheus

If Len(aCaixas) == 0
	
	Aviso( STR0018 , STR0019 , { STR0020 } )  //"Verifique os parâmetros do caixinha"###"Os caixas informados nos parâmetros não existem, não estão habilitados para você, ou não há caixinhas vinculados ao seu usuário. O relatório não será emitido"###"OK"
	
Else
	
	//	For nY := 1 to Len(aCaixas)
	
	//		Cabec1 := 	STR0017 + aCaixas[nY] //"Caixinha: "
	
	cQuery +="SELECT DISTINCT "
	cQuery += 	"FTJ.FTJ_DATDIG  AS DATADIG, "
	cQuery += 	"FTJ.FTJ_DATA    AS DATADOC, "
	cQuery += 	"FTE.FTE_NUM     AS NUMDOC, "
	cQuery += 	"FTE.FTE_CODCX   AS CODCX, "
	cQuery += 	"FSI.FSI_ASSUNT  AS ASSUNTO, "
	cQuery += 	"FSI.FSI_TIMEK   AS TIMEK, "
	cQuery += 	"FSI.FSI_TIPOD   AS TIPODESP, "
	cQuery += 	"FSI.FSI_CODRAT  AS CODNARRAT, "
	cQuery += 	"FSI.FSI_VLRORI  AS VALOR "
	cQuery +="FROM "
	cQuery +=   RetSqlName("FTJ") + " FTJ, "
	cQuery +=   RetSqlName("FTE") + " FTE, "
	cQuery +=   RetSqlName("FSI") + " FSI "
	cQuery +="WHERE "
	cQuery +=	"FTJ.FTJ_FILIAL = '" + cFilFTJ + "' AND "
	cQuery +=	"FTE.FTE_FILIAL = '" + cFilFTE + "' AND "
	cQuery +=	"FSI.FSI_FILIAL = '" + cFilFSI + "' AND "
	cQuery +=	"FTJ.FTJ_DATDIG BETWEEN '" + DtoS(mv_par01) + "' AND '" + DtoS(mv_par02) + "' AND "
	cQuery +=	"FTJ.FTJ_DATA   BETWEEN '" + DtoS(mv_par03) + "' AND '" + DtoS(mv_par04) + "' AND "
	cQuery +=   "FTE.FTE_CODCX  BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' AND "
	cQuery +=	"FTE.FTE_DTDIG = FTJ.FTJ_DATDIG AND "
	cQuery +=	"FSI.FSI_DATDIG = FTJ.FTJ_DATDIG AND "
	cQuery +=	"FTE.FTE_NUM + FTE.FTE_ITEM = FTJ.FTJ_CHAVE AND "
	cQuery +=	"FSI.FSI_CODDOC = FTJ.FTJ_CODIGO AND "
	cQuery +=	"FTJ.D_E_L_E_T_ <> '*' AND "
	cQuery +=	"FTE.D_E_L_E_T_ <> '*' AND "
	cQuery +=	"FSI.D_E_L_E_T_ <> '*' "
	cQuery +=   "ORDER BY FTE.FTE_CODCX,FTJ.FTJ_DATA,FTJ.FTJ_DATDIG "
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ajusta valores de campos que nao sao caracter³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetField("TRB","DATADIG"	,"D", 8 , 0	)
	TCSetField("TRB","DATADOC"	,"D", 8 , 0	)
	TCSetField("TRB","VALOR"	,"N",TamSX3("FSI_VLRORI")[1]	, TamSX3("FSI_VLRORI")[2]	)
	
	TRB->(dbGoTop())
	
	If TRB->(!EOF()) // Se houver informacoes a imprimir
		
		SetRegua(0)
		
		While TRB->(!EOF()) .And. !lAbortPrint
			
			//"Pula" informacoes que sao de caixinhas de outros usuarios
			
			//				If TRB->CODCX <> aCaixas[nY]
			If nY := (aScan( aCaixas , { |x| AllTrim(x) == Alltrim(TRB->CODCX)  } )) <= 0
				TRB->(dbSkip())
				Loop
			EndIf
			
			//Verifica o cancelamento pelo usuario
			If lAbortPrint
				@ nLin , 00 PSAY STR0028 //"*** CANCELADO PELO OPERADOR ***"
				lAbortPrint := .T.
			Endif
			Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.T.)
			nLin++
			//				Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.T.)
			
			IncRegua()
			
			@ nLin , 00 pSay DtoC( TRB->DATADIG )
			@ nLin , 10 pSay DtoC( TRB->DATADOC )
			@ nLin , 21 pSay TRB->NUMDOC
			@ nLin , 32 pSay TRB->ASSUNTO
			@ nLin , 45 pSay SubStr( TRB->TIMEK + "-" + (Posicione("FSA",1,cFilFSA+TRB->TIMEK,"FSA_NOME")), 1 , 24 )
			@ nLin , 71 pSay TRB->TIPODESP
			
			cNarrat := MSMM( TRB->CODNARRAT,,,,,,,,,"FTZ")
			cCxAnt := TRB->CODCX			
			
			Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.T.)
			If !Empty( cNarrat )
				aTextMemo := aClone( BMKMem2Arr( cNarrat, 40) )
				If Len( aTextMemo ) > 1
					Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.T.)
					@ nLin , 118 pSay Transform(TRB->VALOR,cPictVal)
					For nX := 1 to Len( aTextMemo )
						Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.T.)
						@nLin,77 PSAY aTextMemo[nX]
						nLin += 1
						Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.T.)
					Next nX
				Else
					Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.T.)
					@nLin,77 PSAY aTextMemo[1]
					@ nLin , 119 pSay Transform(TRB->VALOR,cPictVal)
				EndIf
			Else
				Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.T.)
				@ nLin , 119 pSay Transform(TRB->VALOR,cPictVal)
				Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.T.)
			EndIf
			
			nTotDesp += TRB->VALOR

			If ( nX := aScan( aResumo , { |x| AllTrim( x[1] ) == TRB->TIPODESP  } ) ) > 0
				aResumo[nX,2] += TRB->VALOR
			Else
				aAdd(aResumo,{TRB->TIPODESP , TRB->VALOR })
			EndIf		 	
			

			
			nLin := nLin + 1
			Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.T.)
			TRB->(dbSkip())
			
		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime Total do Relatorio³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLin +=  2
		
		Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.F.)
		@ nLin , 77 pSay STR0029 //"TOTAL:"
		@ nLin , 118 pSay Transform(nTotDesp,cPictVal)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime Resumo por Tipo de Despesa³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9

		@ nLin, 71 pSay STR0030 //"R E S U M 0"
		aResumo  := aSort(aResumo)
		nTotDesp	:= 0
		Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.F.)
		nLin 		+= 2
		Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.F.)
		
		dbSelectArea("FT2")
		aAreaFT2 := FT2->(GetArea())
		FT2->(dbSetorder(2))		//	FT2_FILIAL+FT2_ENTIDA+FT2_CODENT+FT2_IDIOMA
		
		For nX := 1 to Len(aResumo)
			Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.F.)
			If ( dbSeek( xFilial("FT2") + "FSG" + aResumo[nX,1] + " " + cIdioma ) )
				@ nLin, 71 pSay aResumo[nX,1] + "-" + FT2->FT2_DESCRI
			Else
				@ nLin, 71 pSay aResumo[nX,1]
			EndIf
			@ nLin, 119 pSay Transform(aResumo[nX,2],cPictVal)
			nTotDesp += aResumo[nX,2]
			nLin++
			Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.F.)
		Next nX
		nLin++
		Gvr015Cab(Titulo,Cabec1,Cabec2,@nLin,cCxAnt,TRB->CODCX,.F.)
		@ nLin, 71 pSay STR0029 //"TOTAL:"
		@ nLin, 118 pSay Transform(nTotDesp,cPictVal)
		
		RestArea(aAreaFT2)
		
	EndIf
	
	TRB->(dbCloseArea())
	
	//	Next nY
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return Nil

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³Gvr015Cab ºAutor  ³Ronald Piscioneri   º Data ³ 10/01/2007  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³Cabecalho do Relatorio. Usado a cada incremento de linha    º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³GAVR015 - Rel.Despesas do Caixinha / SIGAGAV                º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function Gvr015Cab(Titulo,Cabec1,Cabec2,nLin,cCxAnt,cCxAtu,lret )
If nLin > 60 .or. ( Alltrim(cCxAnt) <> Alltrim(cCxAtu) .And. lret )
	Cabec1 := 	STR0022 + cCxAtu //"Caixinha: "
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 9
Endif
Return(nLin)
