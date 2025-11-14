#INCLUDE "GAVR016.ch"
#include "protheus.ch"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GAVR015 ³ Autor ³Joeudo Santana Ferreira ³ Data ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de Movimentaçãoes do Caixinha                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/   

Function GAVR016()
Local oReport
Private cPerg := "GVR016"       

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef()
	oReport:PrintDialog()
Else
	GAVR016R3()   
EndIf
Return  
                                      
                                                                 
/*     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ReportDef³Autor  ³Joeudo Santana Ferreira³Data  ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 	Relatorio de Movimentações do Caixinha                  ³±±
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

Local cTitle := STR0001 //"Movimentos do Caixinha"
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
oReport := TReport():New("GAVR016",cTitle,"GVR016",{|oReport| ReportPrint(oReport)},STR0001) //"Movimentos do Caixinha"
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
oSection1:= TRSection():New(oReport,STR0002 ,,/*aOrdem*/)  //'NÚMERO DA PRÉ-FATURA' //"Caixinha"

TRCell():New(oSection1,"TXT","FSR",STR0003 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Caixinha:"
TRCell():New(oSection1,"CODCX",,STR0004 /*Titulo*/,/*Picture*/,120,/*lPixel*/,/*{|| code-block de impressao }*/) //"Código do Caixinha"
TRCell():New(oSection1,"TXTSALDO",,STR0005 /*Titulo*/,/*Picture*/,40,/*lPixel*/,/*{|| code-block de impressao }*/) //"Saldo Inicial:"
TRCell():New(oSection1,"SALDO",,STR0006 /*Titulo*/,PesqPict("FSI","FSI_VLRORI"),TamSx3("FSI_VLRORI")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Saldo"


oSection1:SetHeaderSection(.F.) //Nao imprime o cabeçalho da secao      


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 02                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oSection2:= TRSection():New(oSection1,STR0001,,/*aOrdem*/)  //"Movimentos do Caixinha"

TRCell():New(oSection2,"DTDIG",,STR0008  /*Titulo*/,/*Picture*/,TamSx3("FTJ_DATDIG")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Dt. Lanct."
TRCell():New(oSection2,"HISTOR",,STR0009 /*Titulo*/,/*Picture*/,TamSx3("FTE_HISTOR")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Dt. Docto"
TRCell():New(oSection2,"NUM",,STR0010 /*Titulo*/,/*Picture*/,TamSx3("FTE_NUM")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Nr. Lanct."
TRCell():New(oSection2,"ENTRADA",,STR0011 /*Titulo*/,PesqPict("FSI","FSI_VLRORI"),TamSx3("FSI_VLRORI")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Entrada"
TRCell():New(oSection2,"SAIDA",,STR0012 /*Titulo*/,PesqPict("FSI","FSI_VLRORI"),TamSx3("FSI_VLRORI")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Saída"
TRCell():New(oSection2,"SALDO",,STR0006 /*Titulo*/,PesqPict("FSI","FSI_VLRORI"),TamSx3("FSI_VLRORI")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Saldo"

//Faz o alinhamento do cabecalho das celulas
oSection2:Cell("ENTRADA"  ):SetHeaderAlign("CENTER")
oSection2:Cell("SAIDA"  ):SetHeaderAlign("CENTER")
oSection2:Cell("SALDO"  ):SetHeaderAlign("CENTER")

oSection2:SetHeaderSection() //Define o cabecalho da secao como padrao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 03                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oSection3 := TRSection():New(oSection2, STR0013)  //"Saldo Inicial"

TRCell():New(oSection3,"SLDINIC"	,       , STR0013	,								, 31 ,/*lPixel*/,/*CodeBlock*/) //"Totais"	 //"Saldo Inicial"
TRCell():New(oSection3,"VALOR",,STR0014 /*Titulo*/,PesqPict("FSI","FSI_VLRORI"),TamSx3("FSI_VLRORI")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Valor"

oSection3:SetHeaderSection(.F.)	//Nao imprime o cabeçalho da secao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 04                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection4 := TRSection():New(oSection3, STR0015) //"Totais/Filial" //"Total das Entradas"

TRCell():New(oSection4,"ENTRADAS"	,       , STR0015	,								, 31 ,/*lPixel*/,/*CodeBlock*/) //"Totais"	 //"Total das Entradas"
TRCell():New(oSection4,"VALOR",,STR0014 /*Titulo*/,PesqPict("FSI","FSI_VLRORI"),TamSx3("FSI_VLRORI")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Valor"


oSection4:SetHeaderSection(.F.)	//Nao imprime o cabeçalho da secao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 05                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection5 := TRSection():New(oSection4, STR0016) //"Totais/Filial" //"Total das Saidas"

TRCell():New(oSection5,"SAIDAS"	,       , STR0015	,								, 31 ,/*lPixel*/,/*CodeBlock*/) //"Totais"	 //"Total das Entradas"
TRCell():New(oSection5,"VALOR",,"Valor" /*Titulo*/,PesqPict("FSI","FSI_VLRORI"),TamSx3("FSI_VLRORI")[1],/*lPixel*/,/*{|| code-block de impressao }*/)


oSection5:SetHeaderSection(.F.)	//Nao imprime o cabeçalho da secao


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 06                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection6 := TRSection():New(oSection5, "Saldo Final") //"Totais/Filial"

TRCell():New(oSection6,"SLDFIN"	,       , STR0017	,								, 31 ,/*lPixel*/,/*CodeBlock*/) //"Totais"	 //"Saldo Final"
TRCell():New(oSection6,"VALOR",,STR0014 /*Titulo*/,PesqPict("FSI","FSI_VLRORI"),TamSx3("FSI_VLRORI")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Valor"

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
Local nValEnt	:= 0
Local nSaldo	:= 0
Local nValSai 	:= 0
Local nSldIni	:= 0
Local cIdioma	:= SuperGetMV("MV_GAVIDIP",,"POR")	//	Idioma padrao para descricao das despesas
oSection1:NoUserFilter()
oSection2:NoUserFilter()
oSection3:NoUserFilter()
oSection4:NoUserFilter()
oSection5:NoUserFilter()
oSection6:NoUserFilter()

aCaixas := GavCodCx()	// Alimenta o array aCaixas com os caixas habilitados para o usuario logado no Protheus                                           

If Len(aCaixas) < 1	
	Aviso( STR0018 , STR0019 , { STR0020 } ) //"Verifique os parâmetros do caixinha"###"Os caixas informados nos parâmetros não existem, não estão habilitados para você, ou não há caixinhas vinculados ao seu usuário. O relatório não será emitido"###"OK"
	Return Nil
Endif	

For nX := 1 to Len(aCaixas)	


oSection1:BeginQuery()
	
BeginSql Alias 'QRYTRB'      

SELECT 
FTE_FILIAL AS FILIAL, 
FTE_DTDIG AS DTDIG, 
FTE_HISTOR AS HISTOR, 
FTE_CODCX AS CODCX, 
FTE_NUM AS NUM, 
FTE_TIPO AS TIPO , 
FTE_VALOR AS VALOR, 
R_E_C_N_O_ AS NUMREC, 
'FTE' AS ALIAS 
FROM  %table:FTE% FTE
WHERE
FTE_FILIAL = %xFilial:FTE% AND 
FTE_CODCX = %exp:aCaixas[nX]%  AND 
FTE_CODCX BETWEEN %exp:mv_par03% AND %exp:mv_par04% AND 
FTE_DTDIG BETWEEN %exp:mv_par01% AND %exp:mv_par02% AND 
FTE.%NotDel% 		 
UNION  
SELECT
FTF_FILIAL AS FILIAL,
FTF_DTDIG AS DTDIG, 
FTF_HISTOR AS HISTOR, 
FTF_CODCX AS CODCX, 
FTF_NUM AS NUM, 
FTF_TIPO AS TIPO , 
FTF_VALOR AS VALOR, 
R_E_C_N_O_ AS NUMREC,
'FTF' AS ALIAS 
FROM %table:FTF% FTF
WHERE
FTF_FILIAL =  %xFilial:FTF% AND 
FTF_CODCX = %exp:aCaixas[nX]% AND
FTF_CODCX BETWEEN %exp:mv_par03% AND %exp:mv_par04% AND 
FTF_DTDIG BETWEEN %exp:mv_par01% AND %exp:mv_par02% AND 
FTF.%NotDel%			 
ORDER BY DTDIG,CODCX,ALIAS,NUMREC

EndSql
			                                 				
oSection1:EndQuery() 
oReport:SetTitle(STR0001)    //"Movimentos do Caixinha"

If ('QRYTRB')->(!EOF())
	//Pega o saldo inicial
	nSldIni := GavSldCx(aCaixas[nX], (mv_par01 - 1))
	nSaldo  := nSldIni	                         		          
	oSection1:init() 		  		
	Osection1:Cell("TXT"):SetValue(STR0021)	 //"Caixinha: "
	Osection1:Cell("CODCX"):SetValue(('QRYTRB')->CODCX + STR0022 + Dtoc(mv_par01) + STR0023 + Dtoc(mv_par02) )			 //" - Movimento do periodo: "###" a "
	Osection1:Cell("TXTSALDO"):SetValue(STR0013)			 //"Saldo Inicial"
	Osection1:Cell("SALDO"):SetValue(nSldIni )				
	oSection1:PrintLine()  	
	oSection1:finish()
	cCaixa := ('QRYTRB')->CODCX
				
EndIf    	
	
While   !oReport:Cancel() .And. ('QRYTRB')->(!Eof())
   oSection2:init()   	  
	If nY := (aScan( aCaixas , { |x| AllTrim(x) == Alltrim(('QRYTRB')->CODCX)  } )) > 0 .And. ('QRYTRB')->ALIAS == "FTE"
	      Osection2:Cell("DTDIG"):SetValue(STOD(('QRYTRB')->DTDIG))
	      Osection2:Cell("HISTOR"):SetValue(('QRYTRB')->HISTOR) 
	      Osection2:Cell("NUM"):SetValue(('QRYTRB')->NUM)     
	        	
	  	If ('QRYTRB')->TIPO == "00" .Or. ('QRYTRB')->TIPO == '01' // Reposicao de Saldo = Entradas
	      	Osection2:Cell("ENTRADA"):SetValue(('QRYTRB')->VALOR)     
				nValEnt += ('QRYTRB')->VALOR
				nSaldo  += ('QRYTRB')->VALOR
	  	       
		Else	// Saidas
				FTE->(DbGoTo(('QRYTRB')->NUMREC))			
				If Alltrim(FTE->FTE_CHVSE2) == ""
						
			      Osection2:Cell("SAIDA"):SetValue(FTE->FTE_VALOR - FTE->FTE_VLRADT)     
					nValSai += FTE->FTE_VALOR - FTE->FTE_VLRADT
					nSaldo  -= FTE->FTE_VALOR - FTE->FTE_VLRADT
						
				Else

			      Osection2:Cell("SAIDA"):SetValue(FTE->FTE_VALOR)     
					nValSai += FTE->FTE_VALOR
					nSaldo  -= FTE->FTE_VALOR
						
				EndIf
				
		EndIf
				
      Osection2:Cell("SALDO"):SetValue(nSaldo)     

	Endif			
   
	If nY := (aScan( aCaixas , { |x| AllTrim(x) == Alltrim(('QRYTRB')->CODCX)  } )) > 0 .And. ('QRYTRB')->ALIAS ="FTF"
					
	      Osection2:Cell("DTDIG"):SetValue(STOD(('QRYTRB')->DTDIG))
	      Osection2:Cell("HISTOR"):SetValue(('QRYTRB')->HISTOR) 
	      Osection2:Cell("NUM"):SetValue(('QRYTRB')->NUM)     
	      
	      If ('QRYTRB')->TIPO == "02" // Devolucao de Adiantamentos - Entradas
	
			   Osection2:Cell("ENTRADA"):SetValue(('QRYTRB')->VALOR)     
				nValEnt += ('QRYTRB')->VALOR
				nSaldo  += ('QRYTRB')->VALOR
	
			Else	// Adiantamento (Tipo == 01
	
			   Osection2:Cell("SAIDA"):SetValue(('QRYTRB')->VALOR)     
				nValSai += ('QRYTRB')->VALOR
				nSaldo  -= ('QRYTRB')->VALOR
						
			EndIf
					
      Osection2:Cell("SALDO"):SetValue(nSaldo)     
				
		Endif
		oSection2:PrintLine()
		('QRYTRB')->(DbSkip())		
						
EndDo   	
	oReport:ThinLine()
	oSection2:finish()
	oReport:EndPage()
	If nValEnt <> 0 .Or. nValSai <> 0 .Or. nSaldo <> 0
		oSection3:Init()
	   Osection3:Cell("SLDINIC"):SetValue(STR0005) //"Saldo Inicial:"
	   Osection3:Cell("VALOR"):SetValue(nSldIni) 	
		oSection3:PrintLine()
		oSection3:Finish()
		oReport:ThinLine() 
		oSection4:Init()  
	   Osection4:Cell("ENTRADAS"):SetValue(STR0024) //"Total das Entradas no período:"
	   Osection4:Cell("VALOR"):SetValue(nValEnt) 		
		oSection4:PrintLine()
		oSection4:Finish()
		oReport:ThinLine()
		oSection5:Init()  
	   Osection5:Cell("SAIDAS"):SetValue(STR0025) //"Total das Saídas no período:"
	   Osection5:Cell("VALOR"):SetValue(nValSai) 		
		oSection5:PrintLine()	
		oSection5:Finish()		
		oReport:ThinLine() 
		oSection6:Init() 
		Osection6:Cell("SLDFIN"):SetValue(STR0026)     //"Saldo Final para o período:"
	   Osection6:Cell("VALOR"):SetValue(nSaldo) 		 	       			
		oSection6:PrintLine()
		oSection6:Finish()
		oReport:ThinLine() 		
	Endif	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera acumuladores para proximo loop³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nValEnt	:= 0				// Valor das Entradas
	nValSai	:= 0				// Valor das Saidas
	nSaldo	:= 0				// Saldo conforme movimentacao
	
Next nX           


Return( NIL )     



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GAVR016  º Autor ³ Ronald Piscioneri  º Data ³ 22/12/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Movimentacoes do Caixinha                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV - Gestao Advocaticia                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVR016R3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1         := STR0027 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0028 //"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0001 //"Movimentos do Caixinha"
Local titulo       	:= STR0001 //"Movimentos do Caixinha"
Local nLin         	:= 80
Local Cabec1       	:= ""
Local Cabec2       	:= STR0029 //"Data          Operacao                                 Documento              Entradas                Saidas                   Saldo"
Local imprime      	:= .T.
Local aOrd 				:= {}
Local lquebra       := .F.
Local CodCx         := ""
Private lEnd       	:= .F.
Private lAbortPrint	:= .F.
Private Limite       := 80
Private Tamanho      := "M"
Private NomeProg     := "GAVR016"
Private nTipo        := 18
Private aReturn      := { STR0030, 1, STR0031, 2, 2, 1, "", 1} //"Zebrado"###"Administração"
Private nLastKey     := 0
Private cPerg    		:= "GVR016"
Private cbtxt      	:= Space(10)
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "GAVR016"
Private cString 		:= "FTE"

Pergunte( cPerg , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunRpt(@Cabec1,Cabec2,Titulo,@nLin) },Titulo)
Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ RUNRPT   º Autor ³ Ronad Piscioneri   º Data ³ 22/12/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Impressao do Relatorio, chamado por RptStatus.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVR016 - Movimentos do Caixinha (SIGAGAV)                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunRpt(Cabec1,Cabec2,Titulo,nLin)

Local cQuery			:= ""											// Instrucoes SQL
Local aCaixas			:= {}											// Caixinhas habilitados para o usuario corrente
Local nX					:= 0											// Contador para For-Next
Local nValEnt			:= 0											// Acumulador para valor de Entradas
Local nValSai			:= 0											// Acumulador para valor de Saidas
Local nSaldo			:= 0											// Saldo do Caixa atualizado de acordo com os movimentos
Local nSldIni			:= 0											// Saldo Inicial do Caixa
Local dData 			:= mv_par01									// Guarda a data inicial, para pesquisa nas tabelas FTE e FTF
Local nTFTE_VALOR		:= TamSX3("FTE_VALOR")[1]				// Tamanho do campo FTE_VALOR para uso com TCSetField
Local nDFTE_VALOR		:= TamSX3("FTE_VALOR")[2]				// Decimais do campo FTE_VALOR para uso com TCSetField
Local cPictVal			:= PesqPict("FTE","FTE_VALOR")		// Picture para valores

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se os caixas informados nos parametros estao habilitados para o usuario logado no Protheus³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCaixas := GavCodCx()

If Len(aCaixas) < 1
	Aviso( STR0018 , STR0019 , { STR0020 } ) //"Verifique os parâmetros do caixinha"###"Os caixas informados nos parâmetros não existem, não estão habilitados para você, ou não há caixinhas vinculados ao seu usuário. O relatório não será emitido"###"OK"
	Return Nil
EndIf

For nX := 1 to Len(aCaixas)	
	//Procura Movimentos na tabela FTE
	cQuery := "SELECT "
	cQuery += 	"FTE_FILIAL AS FILIAL, "
	cQuery += 	"FTE_DTDIG AS DTDIG, "
	cQuery += 	"FTE_HISTOR AS HISTOR, "
	cQuery += 	"FTE_CODCX AS CODCX, "
	cQuery +=	"FTE_NUM AS NUM, "
//	cQuery +=	"FTE_ITEM, "
	cQuery +=	"FTE_TIPO AS TIPO , "
	cQuery +=	"FTE_VALOR AS VALOR, "
	cQuery +=	"R_E_C_N_O_ AS NUMREC, "
//	cQuery +=	"FTE_VLRADT, "
//	cQuery +=	"FTE_CHVSE2 "
	cQuery +=	"'FTE' AS ALIAS "
	cQuery += "FROM "
	cQuery +=	RetSqlName("FTE") + " "
	cQuery += "WHERE "
	cQuery +=	"FTE_FILIAL = '" + xFilial("FTE") + "' AND "
	cQuery +=	"FTE_CODCX = '" + aCaixas[nX] + "' AND "
	cQuery +=	"FTE_CODCX BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
	cQuery +=	"FTE_DTDIG BETWEEN '" + DtoS(mv_par01) + "' AND '" + DtoS(mv_par02) + "' AND "
	cQuery +=	"D_E_L_E_T_ <> '*' "
	cQuery +=	"UNION  "           
	cQuery += "SELECT "
	cQuery += 	"FTF_FILIAL AS FILIAL, "
	cQuery += 	"FTF_DTDIG AS DTDIG, "
	cQuery += 	"FTF_HISTOR AS HISTOR, "
	cQuery += 	"FTF_CODCX AS CODCX, "
	cQuery +=	"FTF_NUM AS NUM, "
//	cQuery +=	"FTE_ITEM, "
	cQuery +=	"FTF_TIPO AS TIPO , "
	cQuery +=	"FTF_VALOR AS VALOR, "
	cQuery +=	"R_E_C_N_O_ AS NUMREC, "
//	cQuery +=	"FTE_VLRADT, "
//	cQuery +=	"FTE_CHVSE2 "
	cQuery +=	"'FTF' AS ALIAS "
	cQuery += "FROM "
	cQuery +=	RetSqlName("FTF") + " "
	cQuery += "WHERE "
	cQuery +=	"FTF_FILIAL = '" + xFilial("FTF") + "' AND "
	cQuery +=	"FTF_CODCX = '" + aCaixas[nX] + "' AND "
	cQuery +=	"FTF_CODCX BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
	cQuery +=	"FTF_DTDIG BETWEEN '" + DtoS(mv_par01) + "' AND '" + DtoS(mv_par02) + "' AND "
	cQuery +=	"D_E_L_E_T_ <> '*' "
	cQuery += "ORDER BY DTDIG,CODCX,ALIAS,NUMREC"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
	
	//Ajusta valores de campos que nao sao caracter
	TCSetField("TRB","DTDIG"	,"D", 8 , 0	)
	TCSetField("TRB","VALOR"	,"N", nTFTE_VALOR,	nDFTE_VALOR )
	

	//Cria string para cabecalho
	Cabec1 := STR0021 + aCaixas[nX] + STR0022 + Dtoc(mv_par01) + STR0023 + Dtoc(mv_par02) //"Caixinha: "###" - Movimento do periodo: "###" a "
	
    If TRB->(!EOF())
		//Roda o cabecalho
		Gvr016RCab(Titulo,Cabec1,Cabec2,@nLin)
	
		//Pega o saldo inicial
		nSldIni := GavSldCx(aCaixas[nX], (mv_par01 - 1))
		nSaldo  := nSldIni
		nLin++
		@ nLin, 55 pSay STR0013        //"Saldo Inicial"
		@ nLin,118 pSay Transform(nSaldo,cPictVal)
		nLin := nLin + 2
	Endif		
	
	COUNT TO nCount
	SetRegua(nCount)                                                             
	
	While TRB->(!EOF()) .And. !lAbortPrint 

		If nY := (aScan( aCaixas , { |x| AllTrim(x) == Alltrim(TRB->CODCX)  } )) > 0 .And. TRB->ALIAS == "FTE"
	
			// Verifica se roda o cabecalho e/ou cancelamento da impressao
			Gvr016RCab(Titulo,Cabec1,Cabec2,@nLin)				
				
			@ nLin, 00 pSay Dtoc(TRB->DTDIG)
			@ nLin, 14 pSay TRB->HISTOR
			@ nLin, 55 pSay TRB->NUM
				
			If TRB->TIPO == "00" .Or. TRB->TIPO == '01' // Reposicao de Saldo = Entradas
				
				@ nLin, 70 pSay Transform(TRB->VALOR,cPictVal)
				nValEnt += TRB->VALOR
				nSaldo  += TRB->VALOR
				
			Else	// Saidas
				FTE->(DbGoTo(TRB->NUMREC))			
				If Alltrim(FTE->FTE_CHVSE2) == ""
						
					@ nLin, 94 pSay Transform(FTE->FTE_VALOR - FTE->FTE_VLRADT,cPictVal)
					nValSai += FTE->FTE_VALOR - FTE->FTE_VLRADT
					nSaldo  -= FTE->FTE_VALOR - FTE->FTE_VLRADT
						
				Else
					@ nLin, 94 pSay Transform(FTE->FTE_VALOR,cPictVal)
					nValSai += FTE->FTE_VALOR
					nSaldo  -= FTE->FTE_VALOR
						
				EndIf
				
			EndIf
				
			@ nLin,118 pSay Transform(nSaldo,cPictVal)
			nLin++
		Endif			
		If nY := (aScan( aCaixas , { |x| AllTrim(x) == Alltrim(TRB->CODCX)  } )) > 0 .And. TRB->ALIAS ="FTF"
			// Verifica se roda o cabecalho e/ou cancelamento da impressao
			Gvr016RCab(Titulo,Cabec1,Cabec2,@nLin)
					
			@ nLin, 00 pSay Dtoc(TRB->DTDIG)
			@ nLin, 14 pSay TRB->HISTOR
			@ nLin, 55 pSay TRB->NUM
					
			If TRB->TIPO == "02" // Devolucao de Adiantamentos - Entradas
	
				@ nLin, 70 pSay Transform(TRB->VALOR,cPictVal)
				nValEnt += TRB->VALOR
				nSaldo  += TRB->VALOR
	
			Else	// Adiantamento (Tipo == 01
	
				@ nLin, 94 pSay Transform(TRB->VALOR,cPictVal)
				nValSai += TRB->VALOR
				nSaldo  -= TRB->VALOR
						
			EndIf
					
			@ nLin,118 pSay Transform(nSaldo,cPictVal)
			nLin++
				
		Endif
		
		TRB->(DbSkip())		
		IncRegua()	
					
	EndDo   	

			
	dData := dData + 1		// Incrementa data a pesquisar nas tabelas TFTE e FTF
		

	
	TRB->(dbCloseArea())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime Totais³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nValEnt <> 0 .Or. nValSai <> 0 .Or. nSaldo <> 0
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 10
		@ nLin, 14 pSay STR0013 //"Saldo Inicial"
		@ nLin,118 pSay Transform(nSldIni,cPictVal)
		nLin := nLin + 2
		@ nLin, 14 pSay STR0032 //"Total das ENTRADAS no periodo:"
		@ nLin,118 pSay Transform(nValEnt,cPictVal)
		nLin := nLin + 2
		@ nLin, 14 pSay STR0033 //"Total das SAIDAS no periodo:"
		@ nLin,118 pSay Transform(nValSai,cPictVal)
		nLin := nLin + 2
		@ nLin, 14 pSay STR0034 //"Saldo FINAL para o Periodo:"
		@ nLin,118 pSay Transform(nSaldo,cPictVal)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera acumuladores para proximo loop³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nValEnt	:= 0				// Valor das Entradas
	nValSai	:= 0				// Valor das Saidas
	nSaldo	:= 0				// Saldo conforme movimentacao
	dData		:= mv_par01		// Data Inicial
	nLin		:= 999			// Forca a execucao do cabecalho pela funcao Gvr016RCab
	
Next nx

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

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Gvr016RCabºAutor  ³Ronald Piscioneri   º Data ³ 22/12/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cabecalho do relatorio                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVR016 - Movimentos do Caixinha - SIGAGAV                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Gvr016RCab(Titulo,Cabec1,Cabec2,nLin)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do cabecalho do relatorio. . .                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 8
Endif

If lAbortPrint
	@nLin,00 PSAY STR0035 //"*** CANCELADO PELO OPERADOR ***"
Endif

Return
