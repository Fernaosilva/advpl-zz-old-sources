#INCLUDE "FINR865.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "fwcommand.ch"

#DEFINE N_VALSEST		1
#DEFINE N_VALIRRF		2
#DEFINE N_VALISS 		3
#DEFINE N_VALINSS		4
#DEFINE N_VALPIS 		5
#DEFINE N_VALCOF 		6
#DEFINE N_VALCSLL		7

Static lIsIssBx := FindFunction("IsIssBx")
Static nTamCodFor	:= TamSX3("A2_COD")[1]
Static nTamLojFor	:= TamSX3("A2_LOJA")[1]
Static nTamE2Fil	:= TamSX3("E2_FILIAL")[1]
Static aTamNum		:= TamSX3("E2_NUM")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ FINR865	ณ Autor ณ Nilton Pereira        ณ Data ณ 24.03.04 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Relacao de titulos a pagar com rentencao PIS/Cofins/CSLL	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe e ณ FINR865(void)			 								  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณ Generico 												  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function FINR865()

Local oReport                              
Local aArea	:= GetArea()
Local cPerg := PadR( "FIN865", Len( SX1->X1_GRUPO ) )
                                                         
oReport := ReportDef()
oReport:PrintDialog()

RestArea(aArea)  

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ ReportDef บ Autor ณ Marcio Menon		  บ Data ณ  01/09/06  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Definicao do objeto do relatorio personalizavel e das      บฑฑ
ฑฑบ          ณ secoes que serao utilizadas.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPC1 - Grupo de perguntas do relatorio                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ 										                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportDef()

Local oReport
Local oSection1        
Local oSection2
Local oSection3
Local cReport 	:= "FINR865" 				// Nome do relatorio
Local cDescri 	:= STR0001					//"Imprime a relacao dos titulos a pagar que sofreram retencao de Impostos"
Local cTitulo 	:= STR0007 					//"Relacao de Titulos a Pagar com retencao de Impostos"
Local cPerg		:= "FIN865"					// Nome do grupo de perguntas
Local aOrdem	:= {STR0004,STR0005}	 	//"Por Codigo Fornecedor"###"Por Nome Fornecedor"
Local aCodRet	:= {}						// Codigos de retencao selecionados para filtro

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Pergunte("FIN865",.F.)

//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
//ณ Variaveis utilizadas para parametros ณ
//ณ mv_par01		 // Do Fornecedor?     ณ
//ณ mv_par02		 // Ate Fornecedor?    ณ
//ณ mv_par03		 // Da Loja?      	  ณ
//ณ mv_par04		 // Ate Loja?          ณ
//ณ mv_par05		 // Da Emissao?	     ณ
//ณ mv_par06		 // Ate Emissao?       ณ
//ณ mv_par07		 // Do Vencimento?     ณ
//ณ mv_par08		 // Ate Vencimento?    ณ
//ณ mv_par09		 //	Filtra Cod. de Retencao ?     
//ณ mv_par10		 //	Tipo Fornecedor ?             
//ณ mv_par11		 //	Cons.Filiais abaixo ?         
//ณ mv_par12		 //	De Filial ?                   
//ณ mv_par13		 //	Ate Filial ?                  
//ณ mv_par14		 //	Seleciona Filiais
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriacao do componente de impressao                                      ณ
//ณ                                                                        ณ
//ณTReport():New                                                           ณ
//ณExpC1 : Nome do relatorio                                               ณ
//ณExpC2 : Titulo                                                          ณ
//ณExpC3 : Pergunte                                                        ณ
//ณExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ณ
//ณExpC5 : Descricao                                                       ณ
//ณ                                                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oReport := TReport():New(cReport, cTitulo, cPerg, {|oReport|	Iif( mv_par09 == 2 .Or. (mv_par09 == 1 .And. FR865CodRet( @aCodRet )),;
																ReportPrint( oReport, aCodRet ), .F. ) }, cDescri )

oReport:SetLandscape()	//Imprime o relatorio no formato paisagem
oReport:SetTotalInLine(.F.)		//Imprime o total em linha
//Gestao
oReport:SetUseGC(.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ                                                                        ณ
//ณ                      Definicao das Secoes                              ณ
//ณ                                                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Secao 01 (Dados Fornecedor)                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSection1 := TRSection():New(oReport,STR0022, {"TRB","SA2"}, aOrdem)

TRCell():New(oSection1,"CODIGO" ,"TRB",STR0020,/*Picture*/, nTamCodFor ,/*lPixel*/,{ || TRB->CODIGO  } )		//"Codigo"
TRCell():New(oSection1,"LOJA"   ,"TRB",STR0021,/*Picture*/, nTamLojFor ,/*lPixel*/,{ || TRB->LOJA 	  } )		//"Loja"
TRCell():New(oSection1,"NOMEFOR","TRB",STR0022,/*Picture*/, 40 ,/*lPixel*/, )		//"Fornecedor"
TRCell():New(oSection1,"CGC"    ,"TRB",STR0023,/*Picture*/, 25 ,/*lPixel*/,{ || If(!Empty(TRB->CGC), TRB->CGC, ) } )	//"CGC"

oSection1:SetNoFilter("TRB")	// Desabilita Filtro
oSection1:SetNoFilter("SA2")	// Desabilita Filtro
oSection1:SetHeaderSection(.F.)	//Nao imprime o cabe็alho da secao

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Secao 02 (Titulos)                                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSection2 := TRSection():New(oSection1, STR0014, {"TRB","SE2"}, aOrdem)		//"TITULOS"

TRCell():New(oSection2,"PRF"    ,"TRB",STR0024,/*Picture*/, TamSX3("E2_PREFIXO")[1],/*lPixel*/,{ || TRB->PREFIXO } )	//"Prf"
TRCell():New(oSection2,"NUM"    ,"TRB",STR0025,/*Picture*/, aTamNum[1]             ,/*lPixel*/,{ || TRB->NUM     } )	//"Numero"
TRCell():New(oSection2,"PARCELA","TRB",STR0026,/*Picture*/, TamSX3("E2_PARCELA")[1],/*lPixel*/,{ || TRB->PARCELA } )	//"Pc"
TRCell():New(oSection2,"TIPO"   ,"TRB",STR0027,/*Picture*/, TamSX3("E2_TIPO")[1]   ,/*lPixel*/,{ || TRB->TIPO    } )	//"Tipo"
TRCell():New(oSection2,"EMISSAO","TRB",STR0028,/*Picture*/, TamSX3("E2_EMISSAO")[1]+2,/*lPixel*/,/*{ || TRB->EMISSAO }*/ )	//"Emissao"
TRCell():New(oSection2,"VENCTO" ,"TRB",STR0029,/*Picture*/, TamSX3("E2_VENCREA")[1]+2,/*lPixel*/,/*{ || TRB->VENCTO  }*/ )	//"Vencto"
TRCell():New(oSection2,"VALBASE","TRB",STR0030+STR0031,TM(0,15), 15,/*lPixel*/,/*{ || TRB->VALBASE }*/ )		//"Valor "##"Original"
TRCell():New(oSection2,"VACRESC","TRB",STR0030+STR0045,TM(0,15), 15,/*lPixel*/,/*{ || }*/ )	//"Valor "##"Acrescimo"
TRCell():New(oSection2,"VDECRES","TRB",STR0030+STR0046,TM(0,15), 15,/*lPixel*/,/*{ || }*/ )	//"Valor "##"Decrescimo"
TRCell():New(oSection2,"VALSEST","TRB",STR0030+STR0032,TM(0,15), 15,/*lPixel*/,/*{ || }*/ )	//"Valor "##"SEST"
TRCell():New(oSection2,"VALIRRF","TRB",STR0030+STR0033,TM(0,15), 15,/*lPixel*/,/*{ || }*/ )	//"Valor "##"IRRF"
TRCell():New(oSection2,"VALISS" ,"TRB",STR0030+STR0034,TM(0,15), 15,/*lPixel*/,/*{ || }*/ )	//"Valor "##"ISS"
TRCell():New(oSection2,"VALINSS","TRB",STR0030+STR0035,TM(0,15), 15,/*lPixel*/,/*{ || }*/ )	//"Valor "##"INSS"
TRCell():New(oSection2,"VALPIS" ,"TRB",STR0030+STR0036,TM(0,15), 15,/*lPixel*/,/*{ || }*/ )	//"Valor "##"PIS"
TRCell():New(oSection2,"VALCOF" ,"TRB",STR0030+STR0037,TM(0,15), 15,/*lPixel*/,/*{ || }*/ )	//"Valor "##"COFINS"
TRCell():New(oSection2,"VALCSLL","TRB",STR0030+STR0038,TM(0,15), 15,/*lPixel*/,/*{ || }*/ )	//"Valor "##"CSLL"
TRCell():New(oSection2,"VALLIQ" ,"TRB",STR0030+STR0039,TM(0,15), 15,/*lPixel*/,/*{ || If (!lPccBaixa .or. !lContrRet, TRB->VALLIQ, TRB->(VALLIQ-VALPIS-VALCOF-VALCSLL) ) }*/ )	//"Valor "##"Liquido"
TRCell():New(oSection2,"TIPORET",""   ,Substr(STR0017,1,1)+Substr(STR0018,1,1)+Substr(STR0019,1,1),/*Picture*/, 01 ,/*lPixel*/,/*CodeBlock*/)

oSection2:Cell("VALBASE"):SetHeaderAlign("RIGHT")
oSection2:Cell("VALSEST"):SetHeaderAlign("RIGHT")
oSection2:Cell("VACRESC"):SetHeaderAlign("RIGHT")
oSection2:Cell("VDECRES"):SetHeaderAlign("RIGHT")
oSection2:Cell("VALIRRF"):SetHeaderAlign("RIGHT")
oSection2:Cell("VALISS" ):SetHeaderAlign("RIGHT")
oSection2:Cell("VALINSS"):SetHeaderAlign("RIGHT")
oSection2:Cell("VALPIS" ):SetHeaderAlign("RIGHT")
oSection2:Cell("VALCOF" ):SetHeaderAlign("RIGHT")
oSection2:Cell("VALCSLL"):SetHeaderAlign("RIGHT")
oSection2:Cell("VALLIQ" ):SetHeaderAlign("RIGHT")
oSection2:Cell("TIPORET"):HideHeader()	//Oculta o texto do cabe็alho

oSection2:SetNoFilter("TRB")  	// Desabilita Filtro
oSection2:SetHeaderPage()	//Define o cabecalho da secao como padrao
oSection2:SetLineBreak(.T.)		//Quebra a linha quando nใo couber na pแgina
oSection2:SetTotalInLine(.F.)   //Imprime o total em linha

oSection3 := TRSection():New(oSection2, STR0014, {"TRB"}, aOrdem)	//"TITULOS"

TRCell():New(oSection3,"TOTFIL" ,"TRB",,/*Picture*/, 60,/*lPixel*/ )	//"Prf"
TRCell():New(oSection3,"VALBASE","TRB",,TM(0,15), 15,/*lPixel*/ )	//"Valor "##"Original"
TRCell():New(oSection3,"VACRESC","TRB",,TM(0,15), 15,/*lPixel*/ )	//"Valor "##"Acrescimo"
TRCell():New(oSection3,"VDECRES","TRB",,TM(0,15), 15,/*lPixel*/ )	//"Valor "##"Descrescimo"
TRCell():New(oSection3,"VALSEST","TRB",,TM(0,15), 15,/*lPixel*/ )	//"Valor "##"SEST"
TRCell():New(oSection3,"VALIRRF","TRB",,TM(0,15), 15,/*lPixel*/ )	//"Valor "##"IRRF"
TRCell():New(oSection3,"VALISS" ,"TRB",,TM(0,15), 15,/*lPixel*/ )	//"Valor "##"ISS"
TRCell():New(oSection3,"VALINSS","TRB",,TM(0,15), 15,/*lPixel*/ )	//"Valor "##"INSS"
TRCell():New(oSection3,"VALPIS" ,"TRB",,TM(0,15), 15,/*lPixel*/ )	//"Valor "##"PIS"
TRCell():New(oSection3,"VALCOF" ,"TRB",,TM(0,15), 15,/*lPixel*/ )	//"Valor "##"COFINS"
TRCell():New(oSection3,"VALCSLL","TRB",,TM(0,15), 15,/*lPixel*/ )	//"Valor "##"CSLL"
TRCell():New(oSection3,"VALLIQ" ,"TRB",,TM(0,15), 15,/*lPixel*/ )	//"Valor "##"Liquido"

oSection3:SetNoFilter("TRB")  	// Desabilita Filtro
oSection3:SetHeaderSection(.F.)	//Nao imprime o cabe็alho da secao

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัออออออออออออัอออออัออออออออออออออออออออัออออออัอออออออออออออปฑฑ
ฑฑบPrograma   ณReportPrint ณAutorณ Marcio Menon       ณ Data ณ  01/09/06   บฑฑ
ฑฑฬอออออออออออฯออออออออออออฯอออออฯออออออออออออออออออออฯออออออฯอออออออออออออนฑฑ
ฑฑบDescricao  ณ Imprime o objeto oReport definido na funcao ReportDef.     บฑฑ 
ฑฑฬอออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros ณ oReport - Objeto TReport do relatorio                      บฑฑ
ฑฑบ           ณ 				   										   บฑฑ
ฑฑฬอออออออออออุออออออออออออัออออออัออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ   Data    ณ    Autor   ณ BOPS ณ        Manutencao Efetuada             บฑฑ
ฑฑฬอออออออออออุออออออออออออุออออออุออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ06/11/2007 ณPedro P Limaณ134275ณ O relatorio nao considerava o valor    บฑฑ
ฑฑบ           ณ   TI6434   ณ P10  ณ original do titulo, que era impresso   บฑฑ
ฑฑบ           ณ            ณ      ณ com o valor 0,00 e tabem nao           บฑฑ
ฑฑบ           ณ            ณ      ณ considerava o valor do campo valor liq.บฑฑ
ฑฑบ           ณ            ณ      ณ que era impresso incorretamente.       บฑฑ  
ฑฑบ           ณ            ณ      ณ Foi corrigido o trecho onde a variavel บฑฑ
ฑฑบ           ณ            ณ      ณ nValBase recebe o valor original do    บฑฑ
ฑฑบ           ณ            ณ      ณ titulo e o tratamento do valor liquido.บฑฑ 
ฑฑศอออออออออออฯออออออออออออฯออออออฯออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportPrint( oReport, aCodRet )

Local oSection1 := oReport:Section(1) 
Local oSection2 := oReport:Section(1):Section(1)
Local oSection3 := oReport:Section(1):Section(1):Section(1)

Local oTotPis
Local oTotCof
Local oTotCsll

Local cFilterUser := oSection1:GetSqlExp("SE2")

Local oBreak
Local nOrdem		:= oReport:Section(1):GetOrder()
Local nRegEmp   	:= SM0->(RecNo())
Local CbCont
Local CbTxt
Local cCGCAnt
Local cChaveSe2
Local lContinua		:= .T.
Local nTitCli		:= 0
Local nTitRel		:= 0
Local nVlCliOri		:= 0
Local nVlCliIns		:= 0
Local nVlCliLiq		:= 0
Local nVlTotOri		:= 0
Local nVlTotIns		:= 0
Local nVlTotPis		:= 0
Local nVlTotCof		:= 0
Local nVlTotCsl		:= 0
Local nVlTotIrf		:= 0 
Local nVlCliIrf		:= 0
Local nVlTotIss		:= 0 
Local nVlCliIss		:= 0
Local nVlTotSes		:= 0 
Local nVlCliSes		:= 0
Local nVlCliPis		:= 0
Local nVlCliCof		:= 0
Local nVlCliCsl		:= 0
Local nVlTotLiq		:= 0
Local nX            := 0                                
Local cCodFor		:= ""
Local cLojFor		:= ""
Local cNomFor		:= ""                       
Local cNomFil		:= ""
Local cNomFilAnt	:= ""
Local nValBase	 	:= 0
Local nValAcre	 	:= 0
Local nValDecre	 	:= 0
Local nValLiq	 	:= 0
Local lFatura 	 	:= .F.
Local lCalcIssBx 	:=	IIF(lIsIssBx, IsIssBx("P"), SuperGetMv("MV_MRETISS",.F.,"1") == "2" )

Local cFilterSE2 	:= ""
Local cTipoForn		:= Iif( mv_par10 == 1, "F", Iif( mv_par10 == 2, "J", "" ) )	// Tipo de Fornecedor
Local lConsFil		:= ( mv_par11 == 1 )	// Considera Filiais
Local lMultFil   	:= .F.	// Indica que existe mais de uma filial para a empresa
Local nTotFil		:= 0	// Total de filiais da empresa atual
Local nTitFil		:= 0	// Total de titulos processados para filial
Local cCodRet		:= ""
Local nTotValImp	:= ""
Local aValImp		:= {}
Local lFilCRet		:= .F.		// Indica se foram selecionados codigos de retencao para filtro
Local lTitPai		:= .T.
Local lTotPCC		:= .T.		// Indica se deve totalizar colunas de PCC. Deve ser .F. se a coluna TIPORET for igual a "B"
Local lImpFornec	:= .T.
Local lSE2Comp		:= Empty(FwFilial("SE2"))
Local cOrder		:= ""
Local lSelBco 		:= .F.

Local lContRetIRF	:= .T.
Local lDedInss		:= .T.

Local nTotREG		:= 0

Local lIRPFBaixa := .T.
Local lIRPFBxAux  := .F.

//Gestao
Local lGestao   := ( FWSizeFilial() > 2 ) .And. AdmGetGest() 	// Indica se usa Gestao Corporativa
Local lSE2Excl  := Iif( lGestao, FWModeAccess("SE2",1) == "E", FWModeAccess("SE2",3) == "E")
Local lQuery 	:= IfDefTopCTB() // verificar se pode executar query (TOPCONN)
Local aSelFil 	:= {}
Local aSm0		:= {}
Local nLenFil	:= 0 
Local nRegSM0	:= SM0->(Recno())
Local cFilSm0	:= "" 
Local nInc		:= 0

Private lContrRet	:= .T.

Private lPCCBaixa := SuperGetMv("MV_BX10925",.T.,"2") == "1"

//Gestao
If lQuery
	If mv_par14 == 1
		If lGestao
			aSelFil := FwSelectGC()
		Else
			aSelFil := AdmGetFil(.F.,.F.,"SE2")	
		Endif
	EndIf
	If Empty(aSelFil)
		aSelFil := {cFilAnt}
	Endif

	lConsFil := .T.

	SM0->(DbGoTo(nRegSM0))

	aSM0 := FR865AbreSM0(aSelFil)
Else
	aSM0 := AdmAbreSM0()
Endif

oReport:SetTotalText({|| STR0016+"("+ALLTRIM(STR(nTitRel))+" "+IIF(nTitRel > 1,STR0014,STR0015)+")"})
oReport:SetPageFooter(4,{|| If(!oSection2:Printing(),F865Legenda(oReport),"")})

TRPosition():New(oSection1,"SA2",1,{|| xFilial("SA2")+TRB->CODIGO+TRB->LOJA}) 
TRPosition():New(oSection2,"SE2",1,{|| xFilial("SE2")+TRB->PREFIXO+TRB->NUM+TRB->PARCELA+TRB->TIPO+TRB->CODIGO+TRB->LOJA})

oBreak := TRBreak():New(oSection1,{|| TRB->CODIGO+TRB->LOJA},{|| STR0013 + AllTrim(cNomFor) +" ("+AllTrim(STR(nTitCli))+" "+IiF(nTitCli>1,STR0014,STR0015)+")"})
oBreak:OnBreak({|x| cNomFor := SA2->A2_NOME })

TRFunction():New(oSection2:Cell("EMISSAO"),"","TIMESUB",oBreak,,,,.F.,.T.)
TRFunction():New(oSection2:Cell("VENCTO" ),"","TIMESUB",oBreak,,,,.F.,.T.)
TRFunction():New(oSection2:Cell("VALBASE"),"","SUM",oBreak,,,,.F.,.T.)
TRFunction():New(oSection2:Cell("VACRESC"),"","SUM",oBreak,,,,.F.,.T.)
TRFunction():New(oSection2:Cell("VDECRES"),"","SUM",oBreak,,,,.F.,.T.)
TRFunction():New(oSection2:Cell("VALSEST"),"","SUM",oBreak,,,,.F.,.T.)

TRFunction():New(oSection2:Cell("VALIRRF"),"","SUM",oBreak,,,{|| Iif(	TRB->PRETIRF == "1" .Or. aValImp[N_VALIRRF]  == 0, 0, aValImp[N_VALIRRF]  			) },.F.,.T.,.F.,oSection2)
TRFunction():New(oSection2:Cell("VALISS" ),"","SUM",oBreak,,,{|| Iif(	aValImp[N_VALISS]  == 0, 0, aValImp[N_VALISS]  										) },.F.,.T.,.F.,oSection2)
TRFunction():New(oSection2:Cell("VALINSS"),"","SUM",oBreak,,,{|| Iif(	TRB->PRETINS == "1" .Or. aValImp[N_VALINSS]  == 0, 0, aValImp[N_VALINSS]  			) },.F.,.T.,.F.,oSection2)
oTotPis  := TRFunction():New(oSection2:Cell("VALPIS" ),"","SUM",oBreak,,,{|| Iif(	TRB->PRETPIS == "1" .Or. aValImp[N_VALPIS]  == 0, 0, aValImp[N_VALPIS]  ) },.F.,.T.,.F.,oSection2)
oTotCof  := TRFunction():New(oSection2:Cell("VALCOF" ),"","SUM",oBreak,,,{|| Iif(	TRB->PRETCOF == "1" .Or. aValImp[N_VALCOF]  == 0, 0, aValImp[N_VALCOF]  ) },.F.,.T.,.F.,oSection2)
oTotCsll := TRFunction():New(oSection2:Cell("VALCSLL"),"","SUM",oBreak,,,{|| Iif(	TRB->PRETCSL == "1" .Or. aValImp[N_VALCSLL] == 0, 0, aValImp[N_VALCSLL] ) },.F.,.T.,.F.,oSection2)

TRFunction():New(oSection2:Cell("VALLIQ" ),"","SUM",oBreak,,,,.F.,.T.)

//Gestao
// Verifica se existe mais de uma filial para a empresa posicionada
If lQuery
	If Len(aSM0) > 1
		lMultFil := .T.
	Else
		lMultFil := .F.	
	Endif
Else
	SM0->( dbSeek( cEmpAnt ) )
	SM0->( DBEval( { || nTotFil++ },, { || SM0->M0_CODIGO == cEmpAnt } ) )
	lMultFil := ( nTotFil > 1 )
Endif

// Monta string com codigos de retencao selecionadas no filtro
lFilCRet := ( Len( aCodRet ) > 0 )

If lFilCRet
	AEval( aCodRet, { |x| cCodRet += ( x + "/" ) } )
	cCodRet := Left( cCodRet, Len( cCodRet ) - 1 )
	oReport:OnPageBreak( { || FR865ImpCRet( oReport, cCodRet ) } )
EndIf

// Cons. Filiais Abaixo ?
//Gestao
If lQuery
	cFilDe  := aSelFil[1]
	cFilAte := aSelFil[Len(aSelFil)]
Else
	If lConsFil	
		cFilDe  := mv_par12	// De Filial ?
		cFilAte := mv_par13	// Ate Filial ?
	Else
		cFilDe  := cFilAnt
		cFilAte := cFilAnt
	EndIf
Endif



//Gestao
For nInc := 1 To Len( aSM0 )

	cFilSm0 :=	""

	//Gestao
	//Codebase
	If !lQuery 
   		If aSM0[nInc][1] == cEmpAnt 
   			If (aSM0[nInc][2] <= cFilDe .and. aSM0[nInc][2] >= cFilAte)
   				Loop
   			Endif
   		Else
   			Exit	
		Endif
	Endif			


	cFilAnt := aSM0[nInc][2]
	cFilSm0 := aSM0[nInc][2] + ' - ' + aSM0[nInc][7]

	// Inicializa totalizadores por filial se considera filiais e utiliza mais de uma filial
	If lConsFil .And. lMultFil
		nTitFil	  := 0
		nVlFilOri := 0
		nVlFilLiq := 0
		nVlFilIns := 0
		nVlFilPis := 0
		nVlFilCof := 0
		nVlFilCsl := 0
		nVlFilIrf := 0
		nVlFilIss := 0
		nVlFilSes := 0
		nVlFilAcr := 0
		nVlFilDec := 0
	EndIf 

	dbSelectArea("SE2")
	
	cChaveSe2 := IndexKey()
	cFilterSE2 := cFilterUser  
	
	cQuery := "SELECT E2_FORNECE CODIGO, E2_LOJA LOJA, E2_FILIAL FILIAL, E2_PREFIXO PREFIXO, SA2.A2_NOME NOMEFORN, SA2.A2_CGC CGC, "
	
	If nOrdem == 1 
		cOrder := " ORDER BY FILIAL, CODIGO, LOJA"
	Else
		cOrder := " ORDER BY FILIAL, NOMEFORN"
	Endif
	
	cQuery += "E2_NUM NUM,E2_PARCELA PARCELA,E2_TIPO TIPO,E2_EMISSAO EMISSAO,E2_VENCREA VENCTO, E2_IRRF VALIRRF, E2_ISS VALISS, E2_VRETISS VRETISS, "
	cQuery += "E2_INSS VALINSS, E2_VRETINS VRETINS ,E2_FATURA FATURA,E2_NATUREZ NATUREZ, E2_PIS VALPIS,E2_COFINS VALCOF,E2_CSLL VALCSLL, "
		
	//Se controla Retencao
	If lContrRet
		cQuery += "E2_VRETPIS VRETPIS,E2_VRETCOF VRETCOF,E2_VRETCSL VRETCSL,"	
		cQuery += "E2_PRETPIS PRETPIS,E2_PRETCOF PRETCOF,E2_PRETCSL PRETCSL,"	
		cQuery += "(E2_VALOR) VALBASE,"
		cQuery += "E2_SEST VALSEST,"	
	Else
		cQuery += "(E2_VALOR) VALBASE,"
		cQuery += "E2_SEST VALSEST,"
	Endif		

	If lContRetIRF
		cQuery += "E2_VRETIRF VRETIRF, E2_PRETIRF PRETIRF, "
	Endif			

	IF lCalcIssBx
		cQuery += "E2_TRETISS TRETISS, "
	Endif

	cQuery += "E2_VALOR VALLIQ, E2_PARCISS PARCISS, E2_PARCINS PARCINS, E2_PARCIR PARCIR, "
	cQuery += "E2_PARCPIS PARCPIS, E2_PARCCOF PARCCOF, E2_PARCSLL PARCSLL, E2_PARCSES PARCSES, E2_PRETINS PRETINS, "
	cQuery += "E2_ACRESC ACRESC, E2_JUROS JUROS, E2_MULTA MULTA, E2_DECRESC DECRESC, E2_DESCONT DESCONT "
	cQuery += "FROM " + RetSqlName("SE2")+" SE2 "
	
	cQuery 	+= " INNER JOIN " + RetSqlName("SA2")+" SA2 ON SA2.A2_FILIAL = '" + xFilial("SA2") + "'" 
	cQuery 	+= " AND SE2.E2_FORNECE = SA2.A2_COD AND SE2.E2_LOJA	= SA2.A2_LOJA AND SA2.D_E_L_E_T_ = ' ' "
	If !Empty( cTipoForn )
		cQuery += " AND SA2.A2_TIPO = '" + cTipoForn + "'"
	EndIf
	
	cQuery += " WHERE SE2.E2_FILIAL = '" + cFilAnt + "' "
	cQuery += " AND SE2.E2_FORNECE  BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "'"
	cQuery += " AND SE2.E2_LOJA BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "'"
	cQuery += " AND SE2.E2_EMISSAO  <= '" + DTOS(dDataBase) + "'"
	cQuery += " AND (SE2.E2_INSS > 0 "
	cQuery += " OR SE2.E2_ISS > 0 "
	cQuery += " OR SE2.E2_PIS > 0 "
	cQuery += " OR SE2.E2_COFINS > 0 "
	cQuery += " OR SE2.E2_CSLL > 0 "
	cQuery += " OR SE2.E2_SEST > 0 "  

	//Determina como serแ o filtro das filiais
	If lConsFil .And. lSE2Comp
		cQuery += " AND SE2.E2_FILORIG BETWEEN '" + mv_par12 + "' AND '" + mv_par13 + "' "
	Elseif lConsFil .And. !lSE2Comp
		cQuery += " AND SE2.E2_FILIAL BETWEEN '" + mv_par12 + "' AND '" + mv_par13 + "' "		
	Else
		cQuery += " AND SE2.E2_FILIAL = '" + xFilial("SE2") + "'"
	EndIf		

	If lContRetIRF
		cQuery += " OR (SE2.E2_IRRF > 0 OR (SE2.E2_VRETIRF > 0 AND SE2.E2_PRETIRF <> '1' ))) "
	Else 
		cQuery += " OR SE2.E2_IRRF > ) "		
	Endif
	cQuery += " AND SE2.E2_VENCREA  between '" + DTOS(mv_par07)  + "' AND '" + DTOS(mv_par08) + "'"
	cQuery += " AND SE2.E2_EMISSAO  between '" + DTOS(mv_par05)  + "' AND '" + DTOS(mv_par06) + "'"
	cQuery += " AND SE2.E2_EMISSAO  <= '"      + DTOS(dDataBase) + "'"		
	
	
	If !Empty(cFilterSE2)
      	cQuery += " AND " + cFilterSE2
	EndIf
	
	cQuery += " AND SE2.D_E_L_E_T_ = ' ' "
	cQuery += cOrder
	cQuery := ChangeQuery(cQuery)

	dbSelectArea("SE2")
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TRB', .F., .T.)
	TCSetField('TRB',"VENCTO","D",8,0)
	TCSetField('TRB',"EMISSAO","D",8,0)

	dbSelectArea("TRB")
	TRB->(dbGoTop())
	TRB->(dbEval({|| nTotREG++}))
	TRB->(dbGoTop())	
	
	oReport:SetMeter(nTotREG)

	Do While !TRB->(Eof())
	
		nTitCli		:= 0
		nVlCliOri	:= 0
		nVlCliIns	:= 0
		nVlCliLiq	:= 0
		nVlCliPis	:= 0
		nVlCliCof	:= 0
		nVlCliCsl	:= 0
		nVlCliSes	:= 0
		nVlCliIrf	:= 0
		nVlCliIss	:= 0
		nValBase	:= 0
		nValAcre	:= 0
		nValDecre	:= 0
                    
		// Inicializa totais de PIS, COFINS e CSLL que devem ser abatidos do total do fornecedor se coluna TIPORET igual a "B"
		nNTotPis	:= 0
		nNTotCof	:= 0
		nNTotCsl	:= 0
		
		dbSelectArea("SA2")			
		SA2->(dbSetOrder(1))   
		
		cCodFor		:= TRB->CODIGO
		cLojFor		:= TRB->LOJA
		cNomFor		:= TRB->NOMEFORN
		cCGCAnt		:= TRB->CGC
	
		lImpFornec	:= .T.

		Do While TRB->(!EOF()) .AND. cCodFor + cLojFor == TRB->(CODIGO+LOJA)

			
			If SA2->(! dbSeek(xFilial("SA2")+TRB->CODIGO+TRB->LOJA) )
				TRB->( dbSkip() )
				Loop
			EndIf

			lIRPFBAux  := lIRPFBaixa
			If cPaisLoc == "BRA"
				lIRPFBxAux := lIRPFBAux .And. ( SA2->A2_CALCIRF == "2" )
			Else
				lIRPFBxAux := .F.
			EndIf

			// Inicializa vetor com o valor dos impostos do titulo
			// Se valor de PCC jแ retido, considerar os campos de reten็ใo da E2, pois podem haver Juros\Desconto nas parcelas dos impostos (MV_IMPBAIX)
			aValImp := {;
							TRB->VALSEST,;		// Valor SEST
							TRB->VALIRRF,;		// Valor IRRF 	
							TRB->VALISS ,;		// Valor ISS
							TRB->VALINSS,;		// Valor INSS
							TRB->VALPIS	,;		// Valor PIS
							TRB->VALCOF	,;		// Valor COFINS
							TRB->VALCSLL }		// Valor CSLL	
			
			If TRB->PRETIRF <> '1'
				aValImp[2] := TRB->VRETIRF		// Valor retido IRRF
			EndIf	
			If TRB->VRETISS > 0 
				aValImp[3] := TRB->VRETISS		// Valor retido ISS
			EndIf
			If TRB->PRETINS <> '1'
				aValImp[4] := TRB->VRETINS		// Valor retido INSS
			EndIf
			If TRB->PRETPIS <> '1'
				aValImp[5] := TRB->VRETPIS		// Valor retido PIS
			EndIf
			If TRB->PRETCOF <> '1'
				aValImp[6] := TRB->VRETCOF		// Valor retido COFINS
			EndIf
			If TRB->PRETCSL <> '1'
				aValImp[7] := TRB->VRETCSL		// Valor retido CSLL
			EndIf
			           
			// Se utiliza filtro por codigo de retencao, altera os valores do vetor 
			// de acordo com os codigos de retencao selecionados para filtro
			If lFilCRet

				nTotValImp := 0
				FR865FilCRet( @aValImp, aCodRet, lTitPai )
				AEval( aValImp, { |x| nTotValImp += x } )

				// Se todos os impostos estao com valor zero, vai para o proximo titulo
				If nTotValImp == 0
					TRB->(dbSkip())
					Loop     
				EndIf

			EndIf
             
			If lImpFornec
				oSection1:Init()
				oSection1:Cell("CGC"):SetPicture(IIF(Len(Alltrim(cCGCAnt)) == 11 , "@R 999.999.999-99","@R 99.999.999/9999-99"))					
				oSection1:PrintLine()
				oSection2:Init()
				lImpFornec := .F.
			EndIf		
			
			nValAcre := TRB->ACRESC + TRB->MULTA
			nValDecre:= TRB->DECRESC
			If TRB->JUROS > 0
				nValAcre := TRB->JUROS + TRB->MULTA
			EndIf
			If TRB->DESCONT > 0
				nValDecre:= TRB->DESCONT
			EndIf
			
			oSection2:Cell("VACRESC"):SetBlock( { || nValAcre } )
			oSection2:Cell("VDECRES"):SetBlock( { || nValDecre } )
			oSection2:Cell("VALSEST"):SetBlock( { || aValImp[N_VALSEST] } )
			oSection2:Cell("VALIRRF"):SetBlock( { || aValImp[N_VALIRRF] } )
			oSection2:Cell("VALISS" ):SetBlock( { || aValImp[N_VALISS]  } )
			oSection2:Cell("VALINSS"):SetBlock( { || aValImp[N_VALINSS] } )
			oSection2:Cell("VALPIS" ):SetBlock( { || aValImp[N_VALPIS]  } )
			oSection2:Cell("VALCOF" ):SetBlock( { || aValImp[N_VALCOF]  } )
			oSection2:Cell("VALCSLL"):SetBlock( { || aValImp[N_VALCSLL] } )
	
			lFatura := .F.
			lTotPCC	:= .T.
			
		 	If !Empty(TRB->FATURA) .And. TRB->FATURA == 'NOTFAT'
				lFatura := .T.
			EndIf 

			oSection2:Cell("EMISSAO"):SetBlock( { || TRB->EMISSAO } )
			oSection2:Cell("VENCTO" ):SetBlock( { || TRB->VENCTO } )

			If	lContrRet
                
				dbSelectArea("SED")   
				dbsetorder(1)
				dbSeek( xFilial("SED") + TRB->NATUREZ )
				lDedInss:= (SED->ED_DEDINSS == "1")
				nValBase	:= TRB->(VALBASE+If(!lIRPFBxAux,VALIRRF,0)+If(lDedInss,VALINSS,0)+VALISS)
				nValLiq := TRB->VALLIQ                     
				
				If !lPccBaixa
					If (Empty( TRB->PRETPIS) .OR. Empty( TRB->PRETCOF) .OR. Empty( TRB->PRETCSL)) .AND.  TRB->(VALPIS+VALCOF+VALCSLL)  > 0
					//PCC retido na emissao nele mesmo, somar para compor o valor original.
				   		nValBase += TRB->(VRETPIS+VRETCOF+VRETCSL)   
			  		Endif
			  	Endif
			  		
			  	If ( ( TRB->PRETPIS == '2')   .OR.  ( TRB->PRETCOF == '2') .OR. ( TRB->PRETCSL == '2')) .AND. TRB->( VALPIS + VALCOF + VALCSLL ) > 0
					//PCC retido na baixa ou na emissao nao nele mesmo, ou seja, o E2_VALOR nao sofreu abatimento, entao abater o PCC para obter o liquido
					nValLiq -= TRB->(VALPIS+VALCOF+VALCSLL) 
				Endif
				
			   	//Caso o calculo do ISS seja efetuado na baixa do titulo, nao somo o imposto para compor o valor base
				If lCalcIssBx .and. TRB->TRETISS == "2"
					nValBase -= TRB->VALISS
					nValLiq	 -= TRB->VALISS
				Endif
				
				If lIRPFBxAux .and. TRB->PRETIRF $ "1/7/ /4"
					nValLiq	 -= TRB->VALIRRF
				Endif
			
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณNo que esta consolidado nao se pode determinar qual o    ณ
				//ณtipo de retencao de PCC estava em uso e nao se pode usar ณ
				//ณo parametro MV_BX10925 como referencia, entao utilizar   ณ
				//ณapenas os campos PRET para determinar se o PCC deve      ณ
				//ณou nao ser agregado ao valor original do titulo.         ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

				If	!(lPccBaixa .and. ( ( TRB->PRETPIS == '1' .And. TRB->PRETPIS == '1' ) .OR. ( TRB->PRETCOF == '1' .And. TRB->PRETCOF == '1' ) .OR. ( TRB->PRETCSL == '1' .And. TRB->PRETCSL == '1' ) ) .AND. TRB->( VALPIS + VALCOF + VALCSLL ) > 0)
					If	( ( TRB->PRETPIS <> '2' .And. TRB->PRETPIS <> '3' .And. TRB->PRETPIS <> '4' ) .OR. ( TRB->PRETCOF <> '2' .And. TRB->PRETCOF <> '3' .And. TRB->PRETCOF <> '4' ) .OR. ( TRB->PRETCSL <> '2' .And. TRB->PRETCSL <> '3' .And. TRB->PRETCSL <> '4' ) ) .AND. TRB->( VALPIS + VALCOF + VALCSLL ) > 0
						//PCC retido na emissao nele mesmo, somar para compor o valor original.
					    If	( ( TRB->PRETPIS <> '2' .And. TRB->PRETPIS <> '3' ) .OR. ( TRB->PRETCOF <> '2' .And. TRB->PRETCOF <> '3' ) .OR. ( TRB->PRETCSL <> '2' .And. TRB->PRETCSL <> '3' ) ) .AND. TRB->( VALPIS + VALCOF + VALCSLL ) > 0					    		
					   		If nValBase > SuperGetMv( "MV_VL10925", ,5000 ) 
					       		nDescont:= TRB->(VRETPIS+VRETCOF+VRETCSL) - TRB->(VALPIS+VALCOF+VALCSLL) 
							   	nValLiq += nDescont
							   	If !lIRPFBxAux	.and. (!Empty( TRB->PRETPIS) .Or. !Empty( TRB->PRETCOF) .or. !Empty( TRB->PRETCSL))						
							  		nValBase+= nDescont
						  		EndIf
					   	  	Else
					  	 		nDescont:= TRB->(VRETPIS+VRETCOF+VRETCSL) - TRB->(VALPIS+VALCOF+VALCSLL) 
						   		nValLiq += nDescont
						   	EndIf
						EndIf

					Elseif lPccBaixa .and. (( TRB->PRETPIS <> '2') .OR. ( TRB->PRETCOF <> '2') .OR. ( TRB->PRETCSL <> '2' ))
						//PCC retido na baixa ou na emissao nao nele mesmo, ou seja, o E2_VALOR nao sofreu abatimento, entao abater o PCC para obter o liquido
						nValLiq -= TRB->(VRETPIS + VRETCOF + VRETCSL)

					Endif
				ElseIf lPccBaixa // .and. ( nValBase > SuperGetMv( "MV_VL10925", ,5000 ) )  							
					nValLiq-= TRB->( VALPIS + VALCOF + VALCSLL )
				Endif	
			Else

				nValBase := TRB->VALBASE
				nValLiq := TRB->VALLIQ
				
				If lCalcIssBx .and. TRB->TRETISS == "2"
					nValBase -= TRB->VALISS
					nValLiq	 -= TRB->VALISS
				Endif
				
				If lIRPFBxAux .and. TRB->PRETIRF $ "1/7/ /4"
					nValLiq	 -= TRB->VALIRRF
				Endif
			

			Endif
			
			nValBase += aValImp[N_VALSEST]
			nValLiq := nValLiq + nValAcre - nValDecre
			
			oSection2:Cell("VALBASE"):SetBlock( { || nValBase } )
			oSection2:Cell("VALLIQ" ):SetBlock( { || nValLiq } )

			oSection2:Cell("TIPORET"):Hide()
			If lContrRet // Verifica se o sistema esta fazendo controle de retencao de impostos
				If lPccBaixa	// Geracao dos impostos lei 10925 pela baixa
					If TRB->(VALPIS+VALCOF+VALCSLL) > 0  
						If TRB->TIPO $ MVPAGANT 
							If TRB->PRETPIS == "1" .OR. TRB->PRETCOF == "1" .OR. TRB->PRETCSL == "1"
								If TRB->(VRETPIS+VRETCOF+VRETCSL) == 0	   
									oSection2:Cell("TIPORET"):Show()
									oSection2:Cell("TIPORET"):SetBlock( { || "A" } )
								Endif
							Endif			                                               					
						Else
							If TRB->PRETPIS == "3" .OR. TRB->PRETCOF == "3" .OR. TRB->PRETCSL == "3"
								If TRB->(VRETPIS+VRETCOF+VRETCSL) == 0
									oSection2:Cell("TIPORET"):Show()								
									oSection2:Cell("TIPORET"):SetBlock( { || "A" } )
								Endif
							ElseIf TRB->PRETPIS == "1" .OR. TRB->PRETCOF == "1" .OR. TRB->PRETCSL == "1"
								oSection2:Cell("TIPORET"):Show()							
								oSection2:Cell("TIPORET"):SetBlock( { || "B" } )   
								lTotPCC := .F.
							Endif
						Endif
					Endif			
				Else
					If TRB->PRETPIS == "2" .OR. TRB->PRETCOF == "2" .OR. TRB->PRETCSL == "2"
						oSection2:Cell("TIPORET"):Show()					
						oSection2:Cell("TIPORET"):SetBlock( { || "A" } )					
					ElseIf TRB->PRETPIS == "1" .OR. TRB->PRETCOF == "1" .OR. TRB->PRETCSL == "1"
						oSection2:Cell("TIPORET"):Show()					
						oSection2:Cell("TIPORET"):SetBlock( { || "B" } )	
						lTotPCC := .F.
					Endif
				Endif
			Endif
			
		 	If lFatura   
				oSection2:Cell("TIPORET"):Show()		 	
				oSection2:Cell("TIPORET"):SetBlock( { || "C" } )
			EndIf
	
			oSection2:PrintLine()
			
			nTitCli++
	
			If !lFatura
				nVlCliOri += nValBase
			EndIf
	
			nVlCliLiq += nValLiq
			nVlCliIns += aValImp[N_VALINSS]
			nVlCliIrf += aValImp[N_VALIRRF]
			nVlCliIss += aValImp[N_VALISS]
	
		 	If lTotPCC
				nVlCliPis += aValImp[N_VALPIS]
				nVlCliCof += aValImp[N_VALCOF]
				nVlCliCsl += aValImp[N_VALCSLL]
			Else
				nNTotPis  += aValImp[N_VALPIS]
				nNTotCof  += aValImp[N_VALCOF]
				nNTotCsl  += aValImp[N_VALCSLL]
			EndIf
	
			nVlCliSes += aValImp[N_VALSEST]
			    
			If lConsFil .And. lMultFil
				nVlFilLiq += nValLiq
				nVlFilIns += aValImp[N_VALINSS]
				nVlFilIrf += aValImp[N_VALIRRF]
				nVlFilIss += aValImp[N_VALISS]
				nVlFilSes += aValImp[N_VALSEST]
				nVlFilAcr += nValAcre
				nVlFilDec += nValDecre
				
				If !lFatura
			        nVlFilOri += nValBase
			    EndIf 
				If lTotPCC
					nVlFilPis += aValImp[N_VALPIS]
					nVlFilCof += aValImp[N_VALCOF]
					nVlFilCsl += aValImp[N_VALCSLL]
				EndIf	
				
			EndIf
	
			TRB->(dbSkip())
			oReport:IncMeter()
		Enddo	

		oSection2:Finish()
		oSection1:Finish()

		If lConsFil .And. lMultFil
			nTitFil += nTitCli
		EndIf
			
		nTitRel += nTitCli

		oReport:IncMeter()
	Enddo

	dbSelectArea("SE2")
	dbCloseArea()
	ChKFile("SE2")
	dbSelectArea("SE2")
	dbSetOrder(1)
	TRB->(dbCloseArea())

	If lConsFil .And. lMultFil
		lTemCont := If(nTitFil > 0,.T.,.F.)
		
		If lTemCont		
			cNomFil 	:= cFilSM0 + " (" + AllTrim( Str(nTitFil) ) + " " + Iif( nTitFil > 1, STR0014, STR0015 ) + ")"
			cNomFilAnt  := cNomFil
		Else
			cNomFil     := cNomFilAnt  
		Endif        
		If nTitFil > 0
			FR865QuebraFil( nTitFil, nVlFilOri, nVlFilLiq, nVlFilIns, nVlFilPis, nVlFilCof,;
							nVlFilCsl, nVlFilIrf, nVlFilIss, nVlFilSes, oReport, cFilSm0, nVlFilAcr, nVlFilDec )
		EndIf	
	EndIf
Next
	
SM0->( dbGoTo( nRegSM0 ) )
cFilAnt := SM0->M0_CODFIL

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณF865Legendaบ Autor ณ Marcio Menon	      บ Data ณ  09/05/08  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Impressao da legenda de retencao de impostos.		      บฑฑ
ฑฑบ          ณ 								                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ 											                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Finr865								                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function F865Legenda(oReport)

Local lContrRet	:= 	.T.

If lContrRet
	oReport:PrintText(STR0017)		// A = Os valores de Pis,Cofins e Csll deste titulo foram retidos em outro titulo.
	oReport:PrintText(STR0018+STR0041)	// B = Os valores de Pis,Cofins e Csll deste titulo se referem a uma previsao, ainda nao foram retidos.
	oReport:PrintText(STR0019)		// C = Os registros referentes a fatura nใo sใo incluidos nos totalizadores.
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ FR865QuebraFil ณAutor ณ Gustavo Henrique ณ Data ณ 02/07/09 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Imprimir total do relatorio								  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ EXPN1  - Total de titulos da filial                        ณฑฑ
ฑฑณ          ณ EXPN2  - Total de valor original da filial                 ณฑฑ
ฑฑณ          ณ EXPN3  - Total de valor liquido da filial                  ณฑฑ
ฑฑณ          ณ EXPN4  - Total do imposto INSS da filial                   ณฑฑ
ฑฑณ          ณ EXPN5  - Total do imposto PIS  da filial                   ณฑฑ
ฑฑณ          ณ EXPN6  - Total do imposto COFINS da filial                 ณฑฑ
ฑฑณ          ณ EXPN7  - Total do imposto CSLL da filial                   ณฑฑ
ฑฑณ          ณ EXPN8  - Total do imposto IRRF da filial                   ณฑฑ
ฑฑณ          ณ EXPN9  - Total do imposto ISS da filial                    ณฑฑ
ฑฑณ          ณ EXPN10 - Total do imposto SEST da filial                   ณฑฑ
ฑฑณ          ณ EXPN11 - Objeto do relatorio de Retencao de Impostos       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ FINR865 				   									  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC Function FR865QuebraFil( nTitFil, nVlFilOri, nVlFilLiq, nVlFilIns, nVlFilPis, nVlFilCof,;
								nVlFilCsl, nVlFilIrf, nVlFilIss, nVlFilSes, oReport,cFilSm0, nVlFilAcr, nVlFilDec )

Local nTamChave :=	TamSX3("E2_PREFIXO")[1] + TamSX3("E2_NUM")[1]     + TamSX3("E2_PARCELA")[1] +;
					TamSX3("E2_TIPO")[1]    + TamSX3("E2_EMISSAO")[1] + TamSX3("E2_VENCREA")[1]
Local oSection3 := oReport:Section(1):Section(1):Section(1)

oReport:SkipLine()
         
oSection3:Init()

oSection3:Cell("TOTFIL"  ):SetBlock({|| STR0042 + " - " + AllTrim(cFilSm0) + " (" + AllTrim( Str(nTitFil) ) + " " + Iif( nTitFil > 1, STR0014, STR0015 ) + ")" })	// Total Filial###TITULOS ### TITULO
oSection3:Cell("VALBASE" ):SetBlock({|| })
oSection3:Cell("VALLIQ"  ):SetBlock({|| })
oSection3:Cell("VACRESC" ):SetBlock({|| })
oSection3:Cell("VDECRES" ):SetBlock({|| })
oSection3:Cell("VALSEST" ):SetBlock({|| })
oSection3:Cell("VALIRRF" ):SetBlock({|| })
oSection3:Cell("VALISS"  ):SetBlock({|| })
oSection3:Cell("VALINSS" ):SetBlock({|| })
oSection3:Cell("VALPIS"  ):SetBlock({|| })
oSection3:Cell("VALCOF"  ):SetBlock({|| })
oSection3:Cell("VALCSLL" ):SetBlock({|| })

oSection3:PrintLine()

oReport:ThinLine()
                                              
oSection3:Cell("TOTFIL"  ):SetSize(nTamChave+11)
oSection3:Cell("TOTFIL"  ):SetBlock({|| })
oSection3:Cell("VALBASE" ):SetBlock({|| nVlFilOri })
oSection3:Cell("VALLIQ"  ):SetBlock({|| nVlFilLiq })
oSection3:Cell("VACRESC" ):SetBlock({|| nVlFilAcr })
oSection3:Cell("VDECRES" ):SetBlock({|| nVlFilDec })
oSection3:Cell("VALSEST" ):SetBlock({|| nVlFilSes })
oSection3:Cell("VALIRRF" ):SetBlock({|| nVlFilIrf })
oSection3:Cell("VALISS"  ):SetBlock({|| nVlFilIss })
oSection3:Cell("VALINSS" ):SetBlock({|| nVlFilIns })
oSection3:Cell("VALPIS"  ):SetBlock({|| nVlFilPis })
oSection3:Cell("VALCOF"  ):SetBlock({|| nVlFilCof })
oSection3:Cell("VALCSLL" ):SetBlock({|| nVlFilCsl })

oSection3:PrintLine()
oSection3:Finish()

oSection3:Cell("TOTFIL"  ):SetSize(60)

oReport:SkipLine()			

Return                              
                  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหออออออัออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ FR865ImpCRet บAutor ณ Gustavo Henrique บ Data ณ 03/07/09   บฑฑ
ฑฑฬออออออออออุออออออออออออออสออออออฯออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Imprimir os codigos de retencao selecionados no filtro.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Relatorio de Retencao de Impostos                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FR865ImpCRet(oReport, cCodRet)
if oReport:PageWidth() < 2500
	if len(cCodRet) > 130
		oReport:PrintText("C๓digos de Reten็ใo Selecionados: " + substr(cCodRet,1,130))
		oReport:PrintText("                                  " + substr(cCodRet,130,300))		
	Else
		oReport:PrintText("C๓digos de Reten็ใo Selecionados: " + cCodRet)				
	endiF		
Else	
	if len(cCodRet) > 190
		oReport:PrintText("C๓digos de Reten็ใo Selecionados: " + substr(cCodRet,1,190))
		oReport:PrintText("                                  " + substr(cCodRet,190,300))		
	Else
		oReport:PrintText("C๓digos de Reten็ใo Selecionados: " + cCodRet)				
	endiF		
endif 
oReport:ThinLine()
oReport:SkipLine()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ FR865CodRet บ Autor ณ Gustavo Henrique บ Data ณ 01/07/09   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Exibe dialogo para selecao dos codigos de retencao caso    บฑฑ
ฑฑบ          ณ seja informado "Sim" na pergunta "Filtra Cod. Retencao?"   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPA1 - Vetor com os codigos de retencao selecionados para บฑฑ
ฑฑบ          ณ         filtro dos valores de impostos impressos.          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Relatorio de Retencao de Impostos - FINR865                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FR865CodRet( aCodRet )
     
Local aArea		:= GetArea()
Local cTitulo	:= ""                     
Local lRet		:= .T.
Local cTabela	:= "37"		// Tabela 37 - Codigos de retencao
Local aBox		:= {}                        
Local nTam		:= TamSX3("E2_CODRET")[1]
                     
Local MvParDef	:= ""

// Posiciona na Tabela 37 para buscar a descricao da tabela do SX5
If SX5->( MsSeek( xFilial("SX5") + "00" + cTabela ) )
   cTitulo := SX5->( Alltrim( Left( X5Descri(), 20 ) ) )
EndIf

// Monta opcoes para selecao de acordo com os itens da tabela do SX5
If SX5->( MsSeek( xFilial("SX5") + cTabela ) )
	Do While SX5->( !Eof() .And. X5_TABELA == cTabela )
		AAdd( aBox, AllTrim( SX5->X5_CHAVE ) + " - " + Alltrim( SX5->( X5Descri() ) ) )
		MvParDef += AllTrim( SX5->X5_CHAVE )
		SX5->( dbSkip() )
	EndDo
EndIf

Do While lRet

	lRet := f_Opcoes(	@aCodRet,;		// uVarRet
						cTitulo,;		// cTitulo
						@aBox,;			// aOpcoes
						MvParDef,;		// cOpcoes
						,;				// nLin1
						,;				// nCol1
						,;				// l1Elem
						nTam,; 			// nTam
						Len( aBox ),;	// nElemRet
						,;				// lMultSelect
						,;				// lComboBox
						,;				// cCampo
						,;				// lNotOrdena
						,;				// NotPesq
						.T.,;			// ForceRetArr
						 )				// F3
			
	If lRet .And. Len( aCodRet ) == 0
		// Quando for informado "Sim" na pergunta "Filtra C๓digos de Reten็ใo?", deve ser selecionado ao menos um c๓digo de reten็ใo.
		MsgInfo( STR0043 ) 
	Else
		Exit
	EndIf
	
EndDo

RestArea( aArea )

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ FR865FilCRet บ Autor ณ Gustavo Henrique บ Data ณ 01/07/09  บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Realiza filtro por codigo de retencao se informados.       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPA1 - Valores dos impostos do titulo a serem impressos.  บฑฑ
ฑฑบ          ณ EXPA2 - Codigos de retencao selecionados no filtro.        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Relacao de Impostos                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FR865FilCRet( aValImp, aCodRet, lTitPai )
			                               
Local cNatImp := ""			   

// Verifica parcelas dos impostos do titulo principal para saber se tem o imposto			   
If !Empty( TRB->PARCPIS )	// Pis
	cNatImp := SuperGetMV( "MV_PISNAT" )
	// Se o codigo de retencao nao foi selecionado para filtro, grava zero no valor do imposto
	If ! FR865PesqImp( TRB->( PREFIXO + NUM + PARCPIS ), aCodRet, cNatImp, lTitPai )
		aValImp[ N_VALPIS ] := 0
	EndIf	
Else
	aValImp[ N_VALPIS ] := 0             
EndIf

If !Empty( TRB->PARCCOF )	// Cofins
	cNatImp := SuperGetMV( "MV_COFINS" )
	If ! FR865PesqImp( TRB->( PREFIXO + NUM + PARCCOF ), aCodRet, cNatImp, lTitPai )
		aValImp[ N_VALCOF ] := 0   
	EndIf	
Else
	aValImp[ N_VALCOF ] := 0             
EndIf

If !Empty( TRB->PARCSLL )	// Csll
	cNatImp := SuperGetMV( "MV_CSLL" )
	If ! FR865PesqImp( TRB->( PREFIXO + NUM + PARCSLL ), aCodRet, cNatImp, lTitPai )
		aValImp[ N_VALCSLL ] := 0   
	EndIf	
Else
	aValImp[ N_VALCSLL ] := 0             
EndIf

If !Empty( TRB->PARCIR ) .Or. !Empty( TRB->VALIRRF )	// Irrf
	cNatImp := &( SuperGetMV( "MV_IRF" ) )
	If ! FR865PesqImp( TRB->( PREFIXO + NUM + PARCIR ), aCodRet, cNatImp, lTitPai )
		aValImp[ N_VALIRRF ] := 0   
	EndIf	
ELSE 
	aValImp[ N_VALIRRF ] := 0	
EndIf

// ISS nao tem codigo de retencao, tem codigo de recolhimento pois eh uma contribuicao da previdencia 
// social. Por este motivo, nao imprime o imposto se selecionado filtro por codigos de retencao.
If !Empty( TRB->PARCISS ) .Or. !Empty( TRB->VALISS ) // Iss
	aValImp[ N_VALISS ] := 0  
EndIf

// INSS nao tem codigo de retencao, tem codigo de recolhimento pois eh uma contribuicao da previdencia 
// social. Por este motivo, nao imprime o imposto se selecionado filtro por codigos de retencao.
If !Empty( TRB->PARCINS ) .Or. !Empty( TRB->VALINSS )	// Inss
	aValImp[ N_VALINSS ] := 0
EndIf

If !Empty( TRB->PARCSES )	// Sest
	cNatImp := SuperGetMV( "MV_SEST" )
	If ! FR865PesqImp( TRB->( PREFIXO + NUM + PARCSES ), aCodRet, cNatImp, lTitPai )
		// Para o caso de Sest, verifica tambem se existe codigo de rentecao no titulo pai
		SE2->( dbSetOrder( 1 ) )     
		SE2->( MsSeek( xFilial("SE2") + TRB->( PREFIXO + NUM + PARCELA + TIPO + CODIGO + LOJA ) ) )
		If aScan( aCodRet, SE2->E2_CODRET ) == 0
			aValImp[ N_VALSEST ] := 0
		EndIf	
	EndIf	
EndIf
	
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ FR865PesqImp บ Autor ณ Gustavo Henrique บ Data ณ 01/07/09  บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Retornar se o valor do imposto deve ser impresso no        บฑฑ
ฑฑบ          ณ relatorio a partir dos filtros de codigo de retencao       บฑฑ
ฑฑบ          ณ selecionados.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPC1 - Chave parcial do titulo de imposto (Prefixo,       บฑฑ
ฑฑบ          ณ         Numero e Parcela do Imposto)                       บฑฑ
ฑฑบ          ณ EXPA2 - Vetor com os codigos de retencao para filtro       บฑฑ
ฑฑบ          ณ EXPC3 - Natureza do titulo de imposto.                     บฑฑ
ฑฑบ          ณ EXPL4 - Indica se existe o campo E2_TITPAI.                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPL1 - Retorna .T. se deve considerar o valor do imposto  บฑฑ
ฑฑบ          ณ         no relatorio ou .F. caso contrario.                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Relacao de Impostos                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FR865PesqImp( cChaveImp, aCodRet, cNatImp, lTitPai )

Local lRet := .T.

SE2->( dbSetOrder( 1 ) )     
SE2->( MsSeek( xFilial("SE2") + cChaveImp ) )

Do While SE2->( ! Eof() .And. E2_PREFIXO + E2_NUM + E2_PARCELA == cChaveImp )
	// Faz a validacao da chave do titulo pai se existir o campo
	If lTitPai .And. !Empty( SE2->E2_TITPAI )
		If AllTrim( SE2->E2_TITPAI ) == AllTrim( TRB->( PREFIXO + NUM + PARCELA + TIPO + CODIGO + LOJA ) ) 		   	
		   	If 	AllTrim( SE2->E2_NATUREZ ) == AllTrim( cNatImp ) .And. aScan( aCodRet, SE2->E2_CODRET ) == 0		   	
				lRet := .F.
				Exit 
			ElseIf aScan( aCodRet, SE2->E2_CODRET ) == 0                
					lRet := .F.	
				Else			 	                                           			
					lRet := .T.
			EndIf			                                 			
		EndIf                                                                                     
	Else            
		// Caso nao exista o campo ou existe mas esta vazio, verifica a natureza do imposto
		If AllTrim( SE2->E2_NATUREZ ) $ cNatImp .And. aScan( aCodRet, SE2->E2_CODRET ) == 0
			lRet := .F.
			Exit
		EndIf
	EndIf	
	SE2->( dbSkip() )
EndDo                  

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFR865AbreSM0ณ Autor ณ Mauricio Pequim Jr  ณ Data ณ 16/10/13 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณRetorna um array com as informacoes das filias das empresas ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FR865AbreSM0(aSelFil)               

Local aArea			:= SM0->( GetArea() )
Local aRetSM0		:= {}
Local nLaco			:= 0
			
aRetSM0	:= FWLoadSM0()

If Len(aRetSM0) != Len(aSelFil)

	For nLaco := Len(aRetSM0) To 1 Step -1
		cFilx := aRetSm0[nLaco,SM0_CODFIL]
		nPosFil := Ascan(aSelFil,aRetSm0[nLaco,SM0_CODFIL])
	
		If nPosFil == 0 .Or. cEmpAnt != aRetSM0[nLaco,SM0_GRPEMP]
			ADel(aRetSM0,nLaco)
			aSize(aRetSM0, Len(aRetSM0)-1)
		Endif
	Next
Endif

aSort(aRetSm0,,,{ |x,y| x[SM0_CODFIL] < y[SM0_CODFIL] } )
RestArea( aArea )

Return aClone(aRetSM0)
