#Include "FiveWin.ch"
#Include "Folder.ch"
#Include "KEXA690.ch"
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KEXA690  ³ Autor ³ Ronaldo               ³ Data ³ 15.03.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Configurador de Notas Fiscais							           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KEXA690()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function KEXA690()

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Define Variaveis                                            ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local bExec
Local oDlg
Local oRadio

Local cTES        := GetMv("MV_TESSAI")
Local cImposto    := ""
Local cTipoImp    := ""
Local cTipoDoc    := ""
Local aTesImpInf  := {}
Local nX

Private nOpcf   :=1
Private nRadio  :=1
Private aCabec  :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Private aProd   :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Private aRodape :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Private aImpr   :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Private aServ   :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Private cFile   :=""
Private cType   :=""
Private nBcoHdl :=0
Private aH := {},aD := {},aT := {},aI := {},aSX := {},aHe := {},aDe := {},aTe := {},aIe := {},aSe := {}
/*
 ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 ³ Variaveis do programa de impressao que podem ser utilizadas no Configurador de Notas Fiscais : 		 	 	³
 ³																																				³
 ³    cNotaFiscal    -  variavel que contem o numero da Nota Fiscal que sera impressa							 	³
 ³																																				³
 ³    aDuplicatas    -  matriz que contem os dados do titulo																³
 ³    aDuplicatas[Lin,1] -  Numero do titulo																						³
 ³    aDuplicatas[Lin,2] -  Parcela do titulo																					³
 ³    aDuplicatas[Lin,3] -  Tipo do titulo																					   ³
 ³    aDuplicatas[Lin,4] -  Vencimento Real do titulo  em caracter														³
 ³    aDuplicatas[Lin,5] -  Valor do Titulo em caracter																	   ³
 ³    aDuplicatas[Lin,6] -  Vencimento do Titulo em caracter															   ³
 ³    aDuplicatas[Lin,7] -  Moeda do Titulo                 															   ³
 ³  																																			³
 ³    nBruProd    -  Valor total bruto dos Produtos 																			³
 ³    nLiqProd		-  Valor total liquido dos Produtos 																		³
 ³    nBruServ		-  Valor total bruto dos Servicos 																			³
 ³    nLiqServ		-  Valor total liquido dos Servicos 																		³
 ³    nAliqISS		-  Aliquota de ISS dos servicos da Nota Fiscal															³ 
 ³    nSinalEnv	-  Valor total do sinal dos envelopes na Nota Fiscal                                		³  
 ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ O Folder Parametros contem a seguinte informacao :																³
³ Caso algum dos parametros nao for utilizado, nao e necessario informar o seu conteudo.				³
³																																	³
³ O campo Tamanho define o numero do parametro																		³
³																																	³
³ Col. Servicos   	  -  o conteudo deve conter as colunas onde serao impressos os servicos   		³
³								  separados por ";" quando na nota houver mais de uma coluna para 			³
³								  servicos.Exemplo : 001;040;060	- sendo 001 inicio na coluna 001, 			³
³								  040 inicio na coluna 040 e 060 incio na coluna 060								³						
³ Col. Produtos   	  -  o conteudo deve conter as colunas onde serao impressos os servicos   		³
³								  separados por ";" quando na nota houver mais de uma coluna para 			³
³								  produtos.Exemplo : 001;040;060	- sendo 001 inicio na coluna 001, 			³
³								  040 inicio na coluna 040 e 060 incio na coluna 060								³						
³ Inscricao Municipal  -  o conteudo deve conter a linha, coluna, tamanho e o dado a ser impresso	³
³                         Exemplo : 001;030;010;TRANSFORM(TSD2->D2_TOTAL,"@E 999,999,999.99")			³
³ Valor de ISS			  -  o conteudo deve conter a linha, coluna, tamanho e o dado a ser impresso	³
³                         Exemplo : 001;030;010;TRANSFORM(TSD2->D2_TOTAL,"@E 999,999,999.99")			³
³ Total de Servicos    -  o conteudo deve conter a linha, coluna, tamanho e o dado a ser impresso	³
³                         Exemplo : 001;030;010;TRANSFORM(TSD2->D2_TOTAL,"@E 999,999,999.99")			³
³ Tamanho NF em linhas -  o conteudo define qual o tamanho da nota fiscal em linhas para posi-    	³
³                         cionar a proxima Nota Fiscal.															³
³ Num. de Servicos     -  Informa quantos servicos sao impressos por formulario.							³
³ Num. de Produtos     -  Informa quantos produtos sao impressos por formulario.							³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Arquivo de Conf. Nota   ³
³       Fiscal            ³
³                         ³
³ Memoria de Calculo      ³     ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Registro 1 - USUARIOS   ³     ³Identificadores          ³
³ - Identif    CHR(n)   1 ³     ³ CHR(5)   - Parametros   ³
³ - Descricao do Campo 25 ³     ³ CHR(1)   - Cabecalho    ³
³ - Posicao Inical      3 ³     ³ CHR(2)   - Produtos     ³
³ - Posicao Final       3 ³     ³ CHR(4)   - Servicos     ³
³ - Tamanho             3 ³     ³ CHR(3)   - Rodape       ³
³ - Campo/Conteudo     80 ³	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Padrao para Notas Fiscais de Saida                          ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aH,{OemToAnsi(IIF(cPaisLoc=="SAL",STR0145,STR0042)),"003","081","006","cNotaFiscal"	  	+Space(80-Len("cNotaFiscal"))})   	//"Numero da Nota "
AADD(aH,{OemToAnsi(STR0043),"006","056","001","'X'"					+Space(80-Len("'X'"))})  				//"Marca Saida    "
AADD(aH,{OemToAnsi(STR0044),"010","002","027","SF4->F4_TEXTO"	+Space(80-Len("SF4->F4_TEXTO"))})  //"Nat. Operacao  "
AADD(aH,{OemToAnsi(STR0045),"010","031","006","SF4->F4_CF"		+Space(80-Len("SF4->F4_CF"))}) 		//"CFOP           "
AADD(aH,{OemToAnsi(STR0046),"010","038","014",Space(80)})  														//"Subst. Trib.   "
AADD(aH,{OemToAnsi(STR0047),Space(03),Space(03),Space(03),"SA1->A1_COD+'/'+SA1->A1_LOJA"+Space(80-Len("SA1->A1_COD+'/'+SA1->A1_LOJA"))}) //"Cod. Cliente   "
AADD(aH,{OemToAnsi(STR0048),"013","002","053","SA1->A1_NOME"		+Space(80-Len("SA1->A1_NOME"))})	 	//"Nome           "
AADD(aH,{OemToAnsi(STR0049),"013","056","019","SA1->A1_CGC"		+Space(80-Len("SA1->A1_CGC"))})  	//"CNPJ/CPF       "
AADD(aH,{OemToAnsi(STR0050),"013","076","012","TSF2->F2_EMISSAO"	+Space(80-Len("TSF2->F2_EMISSAO"))})//"Data Emissao   "
AADD(aH,{OemToAnsi(STR0051),"015","002","038","SA1->A1_END"		+Space(80-Len("SA1->A1_END"))})  	//"Endereco       "
AADD(aH,{OemToAnsi(STR0052),"015","041","023","SA1->A1_BAIRRO"	+Space(80-Len("SA1->A1_BAIRRO"))}) //"Bairro         "
AADD(aH,{OemToAnsi(STR0053),"015","065","010","SA1->A1_CEP"		+Space(80-Len("SA1->A1_CEP"))})		//"CEP            "
AADD(aH,{OemToAnsi(STR0054),"015","076","012","DtoC(dDataBase)"	+Space(80-Len("DtoC(dDataBase)"))})  		//"Data Saida     "
AADD(aH,{OemToAnsi(STR0055),"017","002","033","SA1->A1_MUN"		+Space(80-Len("SA1->A1_MUN"))})  	//"Municipio      "
AADD(aH,{OemToAnsi(STR0056),"017","036","015","SA1->A1_TEL"		+Space(80-Len("SA1->A1_TEL"))})	 	//"Fone/Fax       "
AADD(aH,{OemToAnsi(STR0057),"017","052","002","SA1->A1_EST"		+Space(80-Len("SA1->A1_EST"))})		//"Estado         "
AADD(aH,{OemToAnsi(STR0058),"017","056","018","SA1->A1_INSCR"	+Space(80-Len("SA1->A1_INSCR"))})	//"Inscr.Estadual "
AADD(aH,{OemToAnsi(STR0059),Space(03),Space(03),Space(03),"SA1->A1_INSCRM"	+Space(80-Len("SA1->A1_INSCRM"))})	//"Inscr.Municipal"
AADD(aH,{OemToAnsi(STR0060),"017","076","012","TSF2->F2_HORA"		+Space(80-Len("TSF2->F2_HORA"))})  	//"Hora Saida     "
AADD(aH,{OemToAnsi(IIF(cPaisLoc=="SAL",STR0146,STR0061)),"020","009","006","aDuplicatas[1,1]" +Space(80-Len("aDuplicatas[1,1]"))}) //"Fatura 1       "
AADD(aH,{OemToAnsi(STR0062),"020","016","012","aDuplicatas[1,4]" +Space(80-Len("aDuplicatas[1,4]"))}) //"Vencto 1       "
AADD(aH,{OemToAnsi(STR0063),"020","025","012","TRANSFORM(aDuplicatas[1,5],'@E 999,999.99')" +Space(80-Len("TRANSFORM(aDuplicatas[1,5],'@E 999,999.99')"))}) //"Valor 1        "
AADD(aH,{OemToAnsi(IIF(cPaisLoc=="SAL",STR0147,STR0064)),"020","035","006","aDuplicatas[2,1]" +Space(80-Len("aDuplicatas[2,1]"))}) //"Fatura 2       "
AADD(aH,{OemToAnsi(STR0065),"020","042","012","aDuplicatas[2,4]" +Space(80-Len("aDuplicatas[2,4]"))}) //"Vencto 2       "
AADD(aH,{OemToAnsi(STR0066),"020","051","012","TRANSFORM(aDuplicatas[2,5],'@E 999,999.99')" +Space(80-Len("TRANSFORM(aDuplicatas[2,5],'@E 999,999.99')"))})  //"Valor 2        "

AADD(aD,{OemToAnsi(STR0067),"025","002","005","SB1->B1_COD"		+Space(80-Len("SB1->B1_COD"))}) 	 	//"Cod. Produto   "
AADD(aD,{OemToAnsi(STR0068),"025","008","027","SB1->B1_DESC"		+Space(80-Len("SB1->B1_DESC"))})  	//"Descr.Produto  "
AADD(aD,{OemToAnsi(STR0069),"025","036","004","SB1->B1_CLASFIS"	+Space(80-Len("SB1->B1_CLASFIS"))})	 //"Clas. Fiscal   "
AADD(aD,{OemToAnsi(STR0070),"025","041","002","SB1->B1_ORIGEM"	+Space(80-Len("SB1->B1_ORIGEM"))})  //"Sit. Trib.     "
AADD(aD,{OemToAnsi(STR0071),"025","044","002","SB1->B1_UM"		+Space(80-Len("SB1->B1_UM"))})  		//"Unidade Prod.  "
AADD(aD,{OemToAnsi(STR0072),"025","047","005","TRANSFORM(TSD2->D2_QUANT,'@E 9,999.99')"+Space(80-Len("TRANSFORM(TSD2->D2_QUANT,'@E 9,999.99')"))})  	//"Quant. Prod.   "
AADD(aD,{OemToAnsi(STR0073),"025","053","009","TRANSFORM(TSD2->D2_PRCVEN,'@E 99,999.99')"+Space(80-Len("TRANSFORM(TSD2->D2_PRCVEN,'@E 99,999.99')"))}) 	//"Preco Produto  "
AADD(aD,{OemToAnsi(STR0074),"025","063","011","TRANSFORM(TSD2->D2_TOTAL,'@E 999,999.99')"+Space(80-Len("TRANSFORM(TSD2->D2_TOTAL,'@E 999,999.99')"))})  	//"Total Produto  "
AADD(aD,{OemToAnsi(STR0075),"025","075","004","TRANSFORM(TSD2->D2_PICM,'@E 99.99')"+Space(80-Len("TRANSFORM(TSD2->D2_PICM,'@E 99.99')"))}) 	//"% ICMS         "
AADD(aD,{OemToAnsi(STR0076),"025","080","004","TRANSFORM(TSD2->D2_IPI,'@E 99.99')"	+Space(80-Len("TRANSFORM(TSD2->D2_IPI,'@E 99.99')"))}) 		//"% IPI          "
AADD(aD,{OemToAnsi(STR0077),"025","085","009","TRANSFORM(TSD2->D2_VALIPI,'@E 999,999.99')"+Space(80-Len("TRANSFORM(TSD2->D2_VALIPI,'@E 999,999.99')"))})   //"Valor IPI      "

AADD(aT,{OemToAnsi(STR0078),"049","002","015","TRANSFORM(TSF2->F2_BASEICM,'@E 999,999,999.99')"+Space(80-Len("TRANSFORM(TSF2->F2_BASEICM,'@E 999,999,999.99')"))})  //"Base ICMS      "
AADD(aT,{OemToAnsi(STR0079),"049","018","017","TRANSFORM(TSF2->F2_VALICM,'@E 999,999,999.99')"	+Space(80-Len("TRANSFORM(TSF2->F2_VALICM,'@E 999,999,999.99')"))})   //"Valor ICMS     "
AADD(aT,{OemToAnsi(STR0080),"049","036","016",Space(80)})	 														  //"Base ICM Subs. "
AADD(aT,{OemToAnsi(STR0081),"049","053","017",Space(80)})	 														  //"Vl. ICM Subs.  "
AADD(aT,{OemToAnsi(STR0082),"049","071","019","TRANSFORM(TSF2->F2_VALMERC,'@E 999,999,999.99')"+Space(80-Len("TRANSFORM(TSF2->F2_VALMERC,'@E 999,999,999.99')"))})	  //"Vl. Produtos   "
AADD(aT,{OemToAnsi(STR0083),"051","002","015","TRANSFORM(TSF2->F2_FRETE,'@E 999,999,999.99')"	+Space(80-Len("TRANSFORM(TSF2->F2_FRETE,'@E 999,999,999.99')"))})	  //"Valor Frete    "
AADD(aT,{OemToAnsi(STR0084),"051","018","017","TRANSFORM(TSF2->F2_SEGURO,'@E 999,999,999.99')"	+Space(80-Len("TRANSFORM(TSF2->F2_SEGURO,'@E 999,999,999.99')"))})	  //"Valor Seguro   "
AADD(aT,{OemToAnsi(STR0085),"051","036","017","TRANSFORM(TSF2->F2_DESPESA,'@E 999,999,999.99')"+Space(80-Len("TRANSFORM(TSF2->F2_DESPESA,'@E 999,999,999.99')"))})	  //"Outras Despesas"
AADD(aT,{OemToAnsi(STR0086),"051","054","017","TRANSFORM(TSF2->F2_VALIPI,'@E 999,999,999.99')"	+Space(80-Len("TRANSFORM(TSF2->F2_VALIPI,'@E 999,999,999.99')"))})	  //"Vl. Total IPI  "
AADD(aT,{OemToAnsi(IIF(cPaisLoc=="SAL",STR0148,STR0087)),"051","072","019","TRANSFORM(TSF2->F2_VALMERC,'@E 999,999,999.99')"+Space(80-Len("TRANSFORM(TSF2->F2_VALMERC,'@E 999,999,999.99')"))})	  //"Total da Nota  "
AADD(aT,{OemToAnsi(STR0088),"054","002","042","SA4->A4_NOME"		+Space(80-Len("SA4->A4_NOME"))})	     //"Nome Transp.   "
AADD(aT,{OemToAnsi(STR0089),"054","053","001","IIF(Empty(SC5->C5_TPFRETE),'2','1')"+Space(80-Len("IIF(Empty(SC5->C5_TPFRETE),'2','1')"))})	 //"Marca FOB/CIF  "
AADD(aT,{OemToAnsi(STR0090),"054","056","009",Space(80)})														   //"Placa Veiculo  "
AADD(aT,{OemToAnsi(STR0091),"054","066","002",Space(80)})															//"UF - Placa     "
AADD(aT,{OemToAnsi(STR0092),"054","069","019","SA4->A4_CGC"		+Space(80-Len("SA4->A4_CGC"))})	   //"CNPJ/CPF       "
AADD(aT,{OemToAnsi(STR0093),"056","002","042","SA4->A4_END"	 	+Space(80-Len("SA4->A4_END"))})    //"End. Transp.   "
AADD(aT,{OemToAnsi(STR0094),"056","044","021","SA4->A4_MUN"		+Space(80-Len("SA4->A4_MUN"))})	   //"Mun. Transp.   "
AADD(aT,{OemToAnsi(STR0095),"056","066","002","SA4->A4_EST"		+Space(80-Len("SA4->A4_EST"))})	   //"UF             "
AADD(aT,{OemToAnsi(STR0096),"056","069","019","SA4->A4_INSEST"	+Space(80-Len("SA4->A4_INSEST"))})	//"Ins.Est.Transp."
AADD(aT,{OemToAnsi(STR0097),"058","002","006",Space(80)})	 														//"Quantidade     "
AADD(aT,{OemToAnsi(STR0098),"058","009","024","TSF2->F2_ESPECI1"	+Space(80-Len("TSF2->F2_ESPECI1"))}) //"Especie        "
AADD(aT,{OemToAnsi(STR0099),"058","034","013",Space(80)})	 													   //"Marca          "
AADD(aT,{OemToAnsi(STR0100),"058","048","014",Space(80)})															//"Numero         "
AADD(aT,{OemToAnsi(STR0101),"058","063","014","TRANSFORM(TSF2->F2_PBRUTO,'@E 999,999,999.99')"	+Space(80-Len("TRANSFORM(TSF2->F2_PBRUTO,'@E 999,999,999.99')"))})  //"Peso Bruto     "
AADD(aT,{OemToAnsi(STR0102),"058","078","012","TRANSFORM(TSF2->F2_PLIQUI,'@E 9,999,999.99')"+Space(80-Len("TRANSFORM(TSF2->F2_PLIQUI,'@E 9,999,999.99')"))})  //"Peso Liquido   "
AADD(aT,{OemToAnsi(STR0103),"061","002","006","SA1->A1_COD"		+Space(80-Len("SA1->A1_COD"))})     //"Cliente        "
AADD(aT,{OemToAnsi(STR0104),"061","011","009","SA3->A3_COD"		+Space(80-Len("SA3->A3_COD"))})     //"Vendedor       "
AADD(aT,{OemToAnsi(STR0105),"061","021","010","SC5->C5_NUM"		+Space(80-Len("SC5->C5_NUM"))})     //"Pedido         "
AADD(aT,{OemToAnsi(STR0106),"061","032","012","SC5->C5_EMISSAO"	+Space(80-Len("SC5->C5_EMISSAO"))})  //"Data Pedido    "

AADD(aI,{OemToAnsi(STR0110),Space(03),Space(03),"001",Space(80)})		//"Col. Servicos            "
AADD(aI,{OemToAnsi(STR0111),Space(03),Space(03),"002",Space(80)})		//"Col. Produtos            "
AADD(aI,{OemToAnsi(STR0112),Space(03),Space(03),"003",Space(80)})		//"Inscricao Municipal      "
AADD(aI,{OemToAnsi(STR0113),Space(03),Space(03),"004",Space(80)})		//"Valor de ISS             "
AADD(aI,{OemToAnsi(STR0114),Space(03),Space(03),"005",Space(80)})		//"Total de Servicos        "
AADD(aI,{OemToAnsi(STR0115),Space(03),Space(03),"006","070"+Space(80-Len("074"))})		//"Tamanho NF em linhas     "
AADD(aI,{OemToAnsi(STR0116),Space(03),Space(03),"007",Space(80)})		//"Num. de Servicos         "
AADD(aI,{OemToAnsi(STR0117),Space(03),Space(03),"008",Space(80)})		//"Num. de Produtos         "

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Padrao para Notas Fiscais de Entrada                        ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aHe,{OemToAnsi(IIF(cPaisLoc=="SAL",STR0145,STR0042)),"003","081","006","cNotaFiscal"	  	+Space(80-Len("cNotaFiscal"))})  	//"Numero da Nota "
AADD(aHe,{OemToAnsi(STR0107),"006","056","001","'X'"				+Space(80-Len("'X'"))})  				//"Marca Entrada  "
AADD(aHe,{OemToAnsi(STR0044),"010","002","027","SF4->F4_TEXTO"	+Space(80-Len("SF4->F4_TEXTO"))})   //"Nat. Operacao  "
AADD(aHe,{OemToAnsi(STR0045),"010","031","006","SF4->F4_CF"		+Space(80-Len("SF4->F4_CF"))}) 		//"CFOP           "
AADD(aHe,{OemToAnsi(STR0046),"010","038","014",Space(80)}) 															//"Subst. Trib.   "
AADD(aHe,{OemToAnsi(STR0108),Space(03),Space(03),Space(03),"SA2->A2_COD+'/'+SA2->A2_LOJA"+Space(80-Len("SA2->A2_COD+'/'+SA2->A2_LOJA"))})	//"Cod. Fornec.   "
AADD(aHe,{OemToAnsi(STR0048),"013","002","053","SA2->A2_NOME"		+Space(80-Len("SA2->A2_NOME"))})		//"Nome           "
AADD(aHe,{OemToAnsi(STR0049),"013","056","019","SA2->A2_CGC"		+Space(80-Len("SA2->A2_CGC"))})		//"CNPJ/CPF       "
AADD(aHe,{OemToAnsi(STR0050),"013","076","012","TSF1->F1_EMISSAO"	+Space(80-Len("TSF1->F1_EMISSAO"))}) //"Data Emissao   "
AADD(aHe,{OemToAnsi(STR0051),"015","002","038","SA2->A2_END"		+Space(80-Len("SA2->A2_END"))}) 		//"Endereco       "
AADD(aHe,{OemToAnsi(STR0052),"015","041","023","SA2->A2_BAIRRO"	+Space(80-Len("SA2->A2_BAIRRO"))})	//"Bairro         "
AADD(aHe,{OemToAnsi(STR0053),"015","065","010","SA2->A2_CEP"		+Space(80-Len("SA2->A2_CEP"))})  	//"CEP            "
AADD(aHe,{OemToAnsi(STR0054),"015","076","012","DtoC(dDataBase)"	+Space(80-Len("DtoC(dDataBase)"))})  		//"Data Saida     "
AADD(aHe,{OemToAnsi(STR0055),"017","002","033","SA2->A2_MUN"		+Space(80-Len("SA2->A2_MUN"))})		 //"Municipio      "
AADD(aHe,{OemToAnsi(STR0056),"017","036","015","SA2->A2_TEL"		+Space(80-Len("SA2->A2_TEL"))})		//"Fone/Fax       "
AADD(aHe,{OemToAnsi(STR0057),"017","052","002","SA2->A2_EST"		+Space(80-Len("SA2->A2_EST"))})		 //"Estado         "
AADD(aHe,{OemToAnsi(STR0058),"017","056","018","SA2->A2_INSCR"	+Space(80-Len("SA2->A2_INSCR"))})	 //"Inscr.Estadual "
AADD(aHe,{OemToAnsi(STR0059),Space(03),Space(03),Space(03),"SA2->A2_INSCRM"	+Space(80-Len("SA2->A2_INSCRM"))})	 //"Inscr.Municipal"
AADD(aHe,{OemToAnsi(STR0060),"017","076","012","TSF1->F1_HORA"		+Space(80-Len("TSF1->F1_HORA"))})	 	 //"Hora Saida     "
AADD(aHe,{OemToAnsi(IIF(cPaisLoc=="SAL",STR0146,STR0061)),"020","009","006","aDuplicatas[1,1]"+Space(80-Len("aDuplicatas[1,1]"))})  //"Fatura 1       "
AADD(aHe,{OemToAnsi(STR0062),"020","016","012","aDuplicatas[1,4]"+Space(80-Len("aDuplicatas[1,4]"))})  //"Vencto 1       "
AADD(aHe,{OemToAnsi(STR0063),"020","025","012","TRANSFORM(aDuplicatas[1,5],'@E 999,999.99')" +Space(80-Len("TRANSFORM(aDuplicatas[1,5],'@E 999,999.99')"))}) //"Valor 1        "
AADD(aHe,{OemToAnsi(IIF(cPaisLoc=="SAL",STR0147,STR0064)),"020","035","006","aDuplicatas[2,1]"+Space(80-Len("aDuplicatas[2,1]"))})  //"Fatura 2       "
AADD(aHe,{OemToAnsi(STR0065),"020","042","012","aDuplicatas[2,4]"+Space(80-Len("aDuplicatas[2,4]"))})  //"Vencto 2       "
AADD(aHe,{OemToAnsi(STR0066),"020","051","012","TRANSFORM(aDuplicatas[2,5],'@E 999,999.99')" +Space(80-Len("TRANSFORM(aDuplicatas[2,5],'@E 999,999.99')"))})  //"Valor 2        "

AADD(aDe,{OemToAnsi(STR0067),"025","002","005","SB1->B1_COD"		+Space(80-Len("SB1->B1_COD"))}) 		 //"Cod. Produto   "
AADD(aDe,{OemToAnsi(STR0068),"025","008","027","SB1->B1_DESC"	+Space(80-Len("SB1->B1_DESC"))})   	 //"Descr.Produto  "
AADD(aDe,{OemToAnsi(STR0069),"025","036","004","SB1->B1_CLASFIS"+Space(80-Len("SB1->B1_CLASFIS"))}) //"Clas. Fiscal   "
AADD(aDe,{OemToAnsi(STR0070),"025","041","002","SB1->B1_ORIGEM"	+Space(80-Len("SB1->B1_ORIGEM"))})  //"Sit. Trib.     "
AADD(aDe,{OemToAnsi(STR0071),"025","044","002","SB1->B1_UM"		+Space(80-Len("SB1->B1_UM"))})  	   //"Unidade Prod.  "
AADD(aDe,{OemToAnsi(STR0072),"025","047","005","TRANSFORM(TSD1->D1_QUANT,'@E 9,999.99')"+Space(80-Len("TRANSFORM(TSD1->D1_QUANT,'@E 9,999.99')"))})  	//"Quant. Prod.   "
AADD(aDe,{OemToAnsi(STR0073),"025","053","009","TRANSFORM(TSD1->D1_VUNIT,'@E 99,999.99')"+Space(80-Len("TRANSFORM(TSD1->D1_VUNIT,'@E 99,999.99')"))})  //"Preco Produto  "
AADD(aDe,{OemToAnsi(STR0074),"025","063","011","TRANSFORM(TSD1->D1_TOTAL,'@E 999,999.99')"+Space(80-Len("TRANSFORM(TSD1->D1_TOTAL,'@E 999,999.99')"))})  //"Total Produto  "
AADD(aDe,{OemToAnsi(STR0075),"025","075","004","TRANSFORM(TSD1->D1_PICM,'@E 99.99')"+Space(80-Len("TRANSFORM(TSD1->D1_PICM,'@E 99.99')"))}) 	//"% ICMS         "
AADD(aDe,{OemToAnsi(STR0076),"025","080","004","TRANSFORM(TSD1->D1_IPI,'@E 99.99')"+Space(80-Len("TRANSFORM(TSD1->D1_IPI,'@E 99.99')"))}) 		//"% IPI          "
AADD(aDe,{OemToAnsi(STR0077),"025","085","009","TRANSFORM(TSD1->D1_VALIPI,'@E 999,999.99')"	+Space(80-Len("TRANSFORM(TSD1->D1_VALIPI,'@E 999,999.99')"))})   //"Valor IPI      "

AADD(aTe,{OemToAnsi(STR0078),"049","002","015","TRANSFORM(TSF1->F1_BASEICM,'@E 999,999,999.99')"+Space(80-Len("TRANSFORM(TSF1->F1_BASEICM,'@E 999,999,999.99')"))})    //"Base ICMS      "
AADD(aTe,{OemToAnsi(STR0079),"049","018","017","TRANSFORM(TSF1->F1_VALICM,'@E 999,999,999.99')" +Space(80-Len("TRANSFORM(TSF1->F1_VALICM,'@E 999,999,999.99')"))})  	//"Valor ICMS     "
AADD(aTe,{OemToAnsi(STR0080),"049","036","016",Space(80)})	 														  //"Base ICM Subs. "
AADD(aTe,{OemToAnsi(STR0081),"049","053","017",Space(80)})	 														  //"Vl. ICM Subs.  "
AADD(aTe,{OemToAnsi(STR0082),"049","071","019","TRANSFORM(TSF1->F1_VALMERC,'@E 999,999,999.99')"+Space(80-Len("TRANSFORM(TSF1->F1_VALMERC,'@E 999,999,999.99')"))})		//"Vl. Produtos   "
AADD(aTe,{OemToAnsi(STR0083),"051","002","015","TRANSFORM(TSF1->F1_FRETE,'@E 999,999,999.99')"	+Space(80-Len("TRANSFORM(TSF1->F1_FRETE,'@E 999,999,999.99')"))})  		//"Valor Frete    "
AADD(aTe,{OemToAnsi(STR0084),"051","018","017","TRANSFORM(TSF1->F1_SEGURO	,'@E 999,999,999.99')"+Space(80-Len("TRANSFORM(TSF1->F1_SEGURO	,'@E 999,999,999.99')"))}) 		//"Valor Seguro   "
AADD(aTe,{OemToAnsi(STR0085),"051","036","017","TRANSFORM(TSF1->F1_DESPESA,'@E 999,999,999.99')"+Space(80-Len("TRANSFORM(TSF1->F1_DESPESA,'@E 999,999,999.99')"))})		//"Outras Despesas"
AADD(aTe,{OemToAnsi(STR0086),"051","054","017","TRANSFORM(TSF1->F1_VALIPI	,'@E 999,999,999.99')"+Space(80-Len("TRANSFORM(TSF1->F1_VALIPI	,'@E 999,999,999.99')"))})		//"Vl. Total IPI  "
AADD(aTe,{OemToAnsi(IIF(cPaisLoc=="SAL",STR0148,STR0087)),"051","072","019","TRANSFORM(TSF1->F1_VALMERC,'@E 999,999,999.99')"+Space(80-Len("TRANSFORM(TSF1->F1_VALMERC,'@E 999,999,999.99')"))})		//"Total da Nota  "
AADD(aTe,{OemToAnsi(STR0088),"054","002","042","SA4->A4_NOME"	+Space(80-Len("SA4->A4_NOME"))})			//"Nome Transp.   "
AADD(aTe,{OemToAnsi(STR0089),"054","053","001","IIF(TSF1->F1_CIF>0,'2','1')"	+Space(80-Len("IIF(TSF1->F1_CIF>0,'2','1')"))})	//"Marca FOB/CIF  "
AADD(aTe,{OemToAnsi(STR0090),"054","056","009",Space(80)})														   //"Placa Veiculo  "
AADD(aTe,{OemToAnsi(STR0091),"054","066","002",Space(80)})															//"UF - Placa     "
AADD(aTe,{OemToAnsi(STR0092),"054","069","019","SA4->A4_CGC"		+Space(80-Len("SA4->A4_CGC"))})			//"CNPJ/CPF       "
AADD(aTe,{OemToAnsi(STR0093),"056","002","042","SA4->A4_END"	 	+Space(80-Len("SA4->A4_END"))})  	  	//"End. Transp.   "
AADD(aTe,{OemToAnsi(STR0094),"056","044","021","SA4->A4_MUN"		+Space(80-Len("SA4->A4_MUN"))})			//"Mun. Transp.   "
AADD(aTe,{OemToAnsi(STR0095),"056","066","002","SA4->A4_EST"		+Space(80-Len("SA4->A4_EST"))})			//"UF             "
AADD(aTe,{OemToAnsi(STR0096),"056","069","019","SA4->A4_INSEST"	+Space(80-Len("SA4->A4_INSEST"))})		//"Ins.Est.Transp."
AADD(aTe,{OemToAnsi(STR0097),"058","002","006",Space(80)})	 														//"Quantidade     "
AADD(aTe,{OemToAnsi(STR0099),"058","034","013",Space(80)})	 													   //"Marca          "
AADD(aTe,{OemToAnsi(STR0100),"058","048","014",Space(80)})															//"Numero         "
AADD(aTe,{OemToAnsi(STR0102),"058","078","012","TRANSFORM(TSF1->F1_PESOL,'@E 9,999,999.99')"	+Space(80-Len("TRANSFORM(TSF1->F1_PESOL,'@E 9,999,999.99')"))})		//"Peso Liquido   "
AADD(aTe,{OemToAnsi(STR0109),"061","002","006","SA2->A2_COD"		+Space(80-Len("SA2->A2_COD"))})			//"Fornecedor     "

AADD(aIe,{OemToAnsi(STR0110),Space(03),Space(03),"001",Space(80)})     //"Col. Servicos            "
AADD(aIe,{OemToAnsi(STR0111),Space(03),Space(03),"002",Space(80)})		//"Col. Produtos            "
AADD(aIe,{OemToAnsi(STR0112),Space(03),Space(03),"003",Space(80)})		//"Inscricao Municipal      "
AADD(aIe,{OemToAnsi(STR0113),Space(03),Space(03),"004",Space(80)})		//"Valor de ISS             "
AADD(aIe,{OemToAnsi(STR0114),Space(03),Space(03),"005",Space(80)})		//"Total de Servicos        "
AADD(aIe,{OemToAnsi(STR0115),Space(03),Space(03),"006","070"+Space(80-Len("074"))})		//"Tamanho NF em linhas     "
AADD(aIe,{OemToAnsi(STR0116),Space(03),Space(03),"007",Space(80)})		//"Num. de Servicos         "
AADD(aIe,{OemToAnsi(STR0117),Space(03),Space(03),"008",Space(80)})		//"Num. de Produtos         "

If cPaisLoc == "CHI"
   aTesImpInf  := TesImpInf(cTES)
   For nX := 1 to Len(aTesImpInf)
      cImposto  := aTesImpInf[nX][1]  
   Next nX
   If cImposto == "IVA"
      cTipoImp  := STR0137  //"discriminado."
      cTipoDoc  := "FACTURA.NFS"
   Else
      cTipoImp  := STR0138  //"incluido."   
      cTipoDoc  := "BOLETA.NFS"         
   EndIf
   MsgAlert(STR0139+cTipoImp+chr(13)+;  //"Atencao! O tipo de imposto utilizado pelo sistema e o IVA " 	
               STR0140+chr(13)+;  //"O modelo de impressao deve ser configurado para esta forma de calculo."
               STR0141+cTipoDoc)  //"Seguir o modelo "
EndIf   


// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Recupera o desenho padrao de atualizacoes                   ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg FROM  94,1 TO 273,293 TITLE OemToAnsi(IIF(cPaisLoc=="SAL",STR0142,STR0001)) PIXEL //"Configurador de Nota Fiscal"
                                                                 	
@ 10,17 Say OemToAnsi(STR0002) SIZE 150,7 OF oDlg PIXEL  // "Estrutura‡„o dos arquivos de LayOut utilizados"
@ 18,40 Say OemToAnsi(IIF(cPaisLoc=="SAL",STR0143,STR0003)) SIZE 100,7 OF oDlg PIXEL  // "na Emissao da Nota Fiscal"

@ 27,07 TO 58, 139 OF oDlg  PIXEL

@ 35,10 Radio oRadio VAR nRadio ITEMS OemToAnsi(STR0004),OemToAnsi(STR0005) 3D SIZE 100,10 OF oDlg PIXEL ON Change TypeFile() // "Notas de &Saida"   ###    "Notas de &Entrada"

@ 68, 007 Button OemToAnsi(STR0006) SIZE 33, 11 OF oDlg PIXEL   Action(nOpcf:=1,TypeFile(),ChangeFile()   ,If(!Empty(cFile),EditCNAB(oDlg),nOpcf:=0))        Font oDlg:oFont // "Novo"
@ 68, 040 Button OemToAnsi(STR0007) SIZE 33, 11 OF oDlg PIXEL   Action(nOpcf:=2,TypeFile(),ChangeFile()   ,If(!Empty(cFile),RestFile(oDlg),nOpcf:=0))        Font oDlg:oFont // "Restaura"
@ 68, 073 Button OemToAnsi(STR0008) SIZE 33, 11 OF oDlg PIXEL   Action(nOpcf:=3,TypeFile(),ChangeFile()   ,If(!Empty(cFile),RestFile(oDlg,.T.),nOpcf:=0))   Font oDlg:oFont // "Excluir"
@ 68, 106 Button OemToAnsi(STR0009) SIZE 33, 11 OF oDlg PIXEL   Action(nopcf:=4,oDlg:End())                                                                 		Font oDlg:oFont // "Cancelar"

ACTIVATE MSDIALOG oDlg CENTERED

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ChangeFile³ Autor ³ Marcos Patricio       ³ Data ³ 05.02.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Escolhe arquivo ou cria arquivo para padroniza‡Æo CNAB     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ChangeFile()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATCONF                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Last change:  CIA   5 Feb 96    9:44 am
*/
Static Function ChangeFile()

Local cFileChg
Local cCheck
Local cBack     := cFile

If Empty(cType)
	If nRadio==1
		cType    :=Iif(nOpcf==1,OemToAnsi(STR0010)+'SIGA.NFS',OemToAnsi(STR0010)+'*.NFS') // "Saida | "	### "Saida | "
	Else
		cType   :=Iif(nOpcf==1,OemToAnsi(STR0011)+'SIGA.NFE',OemToAnsi(STR0011)+'*.NFE')   // "Entrada | "  ###   "Entrada | "
	Endif
Endif

cFileChg    :=cGetFile(cType, OemToAnsi(OemToAnsi(STR0012)+Subs(cType,1,7) ) ) // "Selecione arquivo "

If  Empty(cFileChg)
	cFile:=""
	Return
Endif

If  "."$cFileChg
	cFileChg := Substr(cFileChg,1,rat(".", cFileChg)-1)
Endif

cFileChg    := alltrim(cFileChg)
cFile       := Alltrim(cFileChg+Right(cType,4))

If  nOpcf == 1
	If  File(cFile)
		cFile:=""
		Help(" ",1,"AX014EXIST")
		Return
	Endif
Else
	If nRadio==1
		cType := OemToAnsi(STR0010)+cFile	// "Saida | "
	Else
		cType := OemToAnsi(STR0011)+cFile	// "Entrada | "
	Endif
Endif

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³EditCNAB  ³ Autor ³ Marcos Patricio       ³ Data ³ 05.02.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Edita LayOut do arquivo CNAB                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³EditCnab(oDlg,cFile)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oDlg     - Objeto pai da janela                             ³±±
±±³          ³cFile    - Arquivo a ser Criado/Editado                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATCONF                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Last change:  CIA   5 Feb 96    9:44 am
*/
Static Function EditCNAB(oDlg,lDele)

Local oDlgLayOut
local oGetH
Local oGetD
Local oGetT
Local oLbCabec
Local oLbProd
Local oLbRodape
Local oLbImpr
Local oLbServ
Local oBarCabec
Local oBarProd
Local oBarRodape
Local oBarImpr
Local oBarServ
Local nControl   := 0
Local aTitles    := {}
Local aPages     := {}
Local nCabec     := 0
Local nProd      := 0
Local nRodape    := 0
Local nImpr      := 0
Local nServ      := 0
Local lConfigma  := .T.
Local cTamCols	 := ""
Local i          := 0

lDele   :=IIF(lDele==NIL,.F.,lDele)

If nOpcf == 1 .And. MsgYesNo(OemToAnsi(STR0013), OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014)))		//"Deseja utilizar uma configuracao padrao ?"	###  "LayOut Nota Fiscal"
	If (nRadio == 1  .And. nOpcf==1) 		
		aCabec   :=  Aclone(aH)
		aProd    :=  Aclone(aD)
		aRodape  :=  Aclone(aT)
	ElseIf (nRadio == 2 .And. nOpcf == 1)
		aCabec   :=  Aclone(aHe)
		aProd    :=  Aclone(aDe)
		aRodape  :=  Aclone(aTe)
	Endif
EndIf

If nRadio == 1 .And. nOpcf == 1 
	aImpr := Aclone(aI)
ElseIf nRadio == 2 .And. nOpcf == 1
	aImpr := Aclone(aIe)	
Endif

AADD(aTitles,OemToAnsi(STR0015))  // "Cabecalho"
AADD(aPages,"HEADER")
nControl++
nCabec := nControl

AADD(aTitles,OemToAnsi(STR0016)) // "Produtos"
AADD(aPages,"DETAIL")
nControl++
nProd := nControl

AADD(aTitles,OemToAnsi(STR0126))  // "Servicos"
AADD(aPages,"SERV")
nControl++
nServ := nControl

AADD(aTitles,OemToAnsi(STR0017))  // "Rodape"
AADD(aPages,"TRAIL")
nControl++
nRodape  := nControl

AADD(aTitles,OemToAnsi(STR0133))  // "Parametros"
AADD(aPages,"IMPR")
nControl++
nImpr := nControl

SETAPILHA()

DEFINE MSDIALOG oDlgLayOut TITLE OemToAnsi(STR0018)+if(nRadio==1,OemToAnsi(STR0019),OemToAnsi(STR0020) )+Space(05)+cFile ;  // "Layout da N.F."   ###  "Saida"   ### "Entrada"
FROM 8.0,0 to 34.5,81 OF oMainWnd

oFolder := TFolder():New(.5,.2,aTitles, aPages,oDlgLayOut,,,, .F., .F.,315,170,)

For i:= 1 to Len(oFolder:aDialogs)
	oFolder:aDialogs[i]:oFont := oDlgLayOut:oFont
Next

oFolder:aPrompts[1] := OemToAnsi(STR0021) // "&Cabecalho"
oFolder:aPrompts[2] := OemToAnsi(STR0022) // "&Produtos"
oFolder:aPrompts[3] := OemToAnsi(STR0127) // "&Servicos"
oFolder:aPrompts[4] := OemToAnsi(STR0023) // "&Rodape"
oFolder:aPrompts[5] := OemToAnsi(STR0129) // "&Parametros"

PUBLIC nLastKey := 0

DEFINE SBUTTON FROM 180,255.5 TYPE 1 ENABLE OF oDlgLayOut ACTION (If(lConfirma:=If(lDele,DeleFile(),If(ValLinha(),SaveFile(),.f.)),oDlgLayout:End(),NIL))
//DEFINE SBUTTON FROM 180,255.5 TYPE 1 ENABLE OF oDlgLayOut ACTION (If(lConfirma:=If(lDele,DeleFile(),SaveFile()),oDlgLayout:End(),NIL))
DEFINE SBUTTON FROM 180,285.5 TYPE 2 ENABLE OF oDlgLayOut ACTION (oDlgLayOut:End())

#IFNDEF PROTHEUS
	@ 1,.2 LISTBOX oLbCabec FIELDS HEADER	 OemToAnsi(STR0024),; // "Descricao"
														OemToAnsi(STR0025),;	//"Linha"
														OemToAnsi(STR0026),;	//"Coluna"
														OemToAnsi(STR0027),;	//"Tamanho"
														OemToAnsi(STR0028);  // "Conteudo"
	COLSIZES 90,60,60,60,60 ;
	SIZE 307,140 OF oFolder:aDialogs[nCabec]  ;
	ON DBLCLICK (LinOut(oLbCabec:nAt,"H",.F.),oLbCabec:Refresh()) // Edi‡Æo

#ELSE
	@ 1,.2 LISTBOX oLbCabec FIELDS HEADER	 OemToAnsi(STR0024),; // "Descricao"
														OemToAnsi(STR0025),;	//"Linha"
														OemToAnsi(STR0026),;	//"Coluna"
														OemToAnsi(STR0027),;	//"Tamanho"
														OemToAnsi(STR0028);  // "Conteudo"
	COLSIZES 50,30,30,30,30 ;
	SIZE 307,140 OF oFolder:aDialogs[nCabec]  ;
	ON DBLCLICK (LinOut(oLbCabec:nAt,"H",.F.),oLbCabec:Refresh()) // Edi‡Æo
#ENDIF

oLbCabec:SetArray(aCabec)
oLbCabec:bLine   := { || { aCabec[oLbCabec:nAt,1] ,;
								 	 aCabec[oLbCabec:nAt,2] ,;
									 aCabec[oLbCabec:nAt,3] ,;
									 aCabec[oLbCabec:nAt,4] ,;
									 aCabec[oLbCabec:nAt,5] } }

#IFNDEF PROTHEUS
	@ 1,.2 LISTBOX oLbProd FIELDS HEADER OemToAnsi(STR0024),; // "Descricao"
														OemToAnsi(STR0025),;	//"Linha"
														OemToAnsi(STR0026),;	//"Coluna"
														OemToAnsi(STR0027),;	//"Tamanho"
														OemToAnsi(STR0028);  // "Conteudo"
	COLSIZES 90,60,60,60,60;
	SIZE 307,140 OF oFolder:aDialogs[nProd] ;
	ON DBLCLICK (LinOut(oLbProd:nAt,"D",.F.),oLbProd:Refresh()) // Edi‡Æo
#ELSE
	@ 1,.2 LISTBOX oLbProd FIELDS HEADER OemToAnsi(STR0024),; // "Descricao"
														OemToAnsi(STR0025),;	//"Linha"
														OemToAnsi(STR0026),;	//"Coluna"
														OemToAnsi(STR0027),;	//"Tamanho"
														OemToAnsi(STR0028);  // "Conteudo"
	COLSIZES 50,30,30,30,30;
	SIZE 307,140 OF oFolder:aDialogs[nProd] ;
	ON DBLCLICK (LinOut(oLbProd:nAt,"D",.F.),oLbProd:Refresh()) // Edi‡Æo
#ENDIF

oLbProd:SetArray(aProd)
oLbProd:bLine   := { || { aProd[oLbProd:nAt,1]  ,;
									 aProd[oLbProd:nAt,2]  ,;
									 aProd[oLbProd:nAt,3]  ,;
									 aProd[oLbProd:nAt,4]  ,;
									 aProd[oLbProd:nAt,5]  } }

#IFNDEF PROTHEUS
	@ 1,.2 LISTBOX oLbRodape FIELDS HEADER	 OemToAnsi(STR0024),; // "Descricao"
														OemToAnsi(STR0025),;	//"Linha"
														OemToAnsi(STR0026),;	//"Coluna"
														OemToAnsi(STR0027),;	//"Tamanho"
														OemToAnsi(STR0028);  // "Conteudo"
	COLSIZES 90,60,60,60,60;
	SIZE 307,140 OF oFolder:aDialogs[nRodape] ;
	ON DBLCLICK (LinOut(oLbRodape:nAt,"T",.F.),oLbRodape:Refresh()) // Edi‡Æo
#ELSE
	@ 1,.2 LISTBOX oLbRodape FIELDS HEADER 	OemToAnsi(STR0024),; // "Descricao"
														OemToAnsi(STR0025),;	//"Linha"
														OemToAnsi(STR0026),;	//"Coluna"
														OemToAnsi(STR0027),;	//"Tamanho"
														OemToAnsi(STR0028);  // "Conteudo"
	COLSIZES 50,30,30,30,30;
	SIZE 307,140 OF oFolder:aDialogs[nRodape] ;
	ON DBLCLICK (LinOut(oLbRodape:nAt,"T",.F.),oLbRodape:Refresh()) // Edi‡Æo
#ENDIF

oLbRodape:SetArray(aRodape)
oLbRodape:bLine   := { || { aRodape[oLbRodape:nAt,1] ,;
									aRodape[oLbRodape:nAt,2] ,;
									aRodape[oLbRodape:nAt,3] ,;
									aRodape[oLbRodape:nAt,4] ,;
									aRodape[oLbRodape:nAt,5] } }

#IFNDEF PROTHEUS
	@ 1,.2 LISTBOX oLbImpr FIELDS HEADER	OemToAnsi(STR0024),; // "Descricao"
														OemToAnsi(STR0025),;	//"Linha"
														OemToAnsi(STR0026),;	//"Coluna"
														OemToAnsi(STR0027),;	//"Tamanho"
														OemToAnsi(STR0028);  // "Conteudo"
	COLSIZES 90,60,60,60,60;
	SIZE 307,140 OF oFolder:aDialogs[nImpr] ;
	ON DBLCLICK (LinOut(oLbImpr:nAt,"I",.F.),oLbImpr:Refresh()) // Edi‡Æo
#ELSE
	@ 1,.2 LISTBOX oLbImpr FIELDS HEADER 	OemToAnsi(STR0024),; // "Descricao"
														OemToAnsi(STR0025),;	//"Linha"
														OemToAnsi(STR0026),;	//"Coluna"
														OemToAnsi(STR0027),;	//"Tamanho"
														OemToAnsi(STR0028);  // "Conteudo"
	COLSIZES 50,30,30,30,30;
	SIZE 307,140 OF oFolder:aDialogs[nImpr] ;
	ON DBLCLICK (LinOut(oLbImpr:nAt,"I",.F.),oLbImpr:Refresh()) // Edi‡Æo
#ENDIF

oLbImpr:SetArray(aImpr)
oLbImpr:bLine   := { || { aImpr[oLbImpr:nAt,1] ,;
									aImpr[oLbImpr:nAt,2] ,;
									aImpr[oLbImpr:nAt,3] ,;
									aImpr[oLbImpr:nAt,4] ,;
									aImpr[oLbImpr:nAt,5] } }

#IFNDEF PROTHEUS
	@ 1,.2 LISTBOX oLbServ FIELDS HEADER	OemToAnsi(STR0024),; // "Descricao"
														OemToAnsi(STR0025),;	//"Linha"
														OemToAnsi(STR0026),;	//"Coluna"
														OemToAnsi(STR0027),;	//"Tamanho"
														OemToAnsi(STR0028);  // "Conteudo"
	COLSIZES 90,60,60,60,60;
	SIZE 307,140 OF oFolder:aDialogs[nServ] ;
	ON DBLCLICK (LinOut(oLbServ:nAt,"S",.F.),oLbServ:Refresh()) // Edi‡Æo
#ELSE
	@ 1,.2 LISTBOX oLbServ FIELDS HEADER	OemToAnsi(STR0024),; // "Descricao"
														OemToAnsi(STR0025),;	//"Linha"
														OemToAnsi(STR0026),;	//"Coluna"
														OemToAnsi(STR0027),;	//"Tamanho"
														OemToAnsi(STR0028);  // "Conteudo"
	COLSIZES 50,30,30,30,30;
	SIZE 307,140 OF oFolder:aDialogs[nServ] ;
	ON DBLCLICK (LinOut(oLbServ:nAt,"S",.F.),oLbServ:Refresh()) // Edi‡Æo
#ENDIF

oLbServ:SetArray(aServ)
oLbServ:bLine   := { || { aServ[oLbServ:nAt,1] ,;
									aServ[oLbServ:nAt,2] ,;
									aServ[oLbServ:nAt,3] ,;
									aServ[oLbServ:nAt,4] ,;
									aServ[oLbServ:nAt,5] } }

ACTIVATE DIALOG oDlgLayOut ON INIT(FldTools(oFolder,oLbCabec,oLbProd,oLbRodape,oLbImpr,oLbServ,nCabec,nProd,nRodape,nImpr,nServ))

SETAPILHA()
aCabec  :={}
aProd   :={}
aServ   :={}
aRodape :={}
aImpr   :={}

aCabec  :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
aProd   :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
aServ   :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
aRodape :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
aImpr   :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RestFile ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Restaura arquivos de Comunicacao Bancaria ja Configurados  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³RestFile(cFile,lDele)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cFile    - Arquivo a ser deletado                           ³±±
±±³          ³lDele    -                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RestFile(oDlg,lDele)

Local nTamArq
Local nBytes    :=0
Local xBuffer
Local lSave

lDele   :=IIF(lDele==NIL,.F.,lDele)

If !File(cFile)
	cFile:=""
	Help(" ",1,"AX014BCO")
	Return
Endif

nBcoHdl :=FOPEN(cFile,2+64)
nTamArq :=FSEEK(nBcoHdl,0,2)
FSEEK(nBcoHdl,0,0)

aCabec  :={}
aProd   :={}
aServ   :={}
aRodape :={}
aImpr   :={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preenche os arrays de acordo com a Identificador             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While nBytes < nTamArq
	xBuffer := Space(117)
	FREAD(nBcoHdl,@xBuffer,117)
	If SubStr(xBuffer,1,1) == CHR(1)			//Preenche o cabecalho
		AADD(aCabec,{	SubStr(xBuffer,02,25) ,SubStr(xBuffer,27,03),;
							SubStr(xBuffer,30,03) ,SubStr(xBuffer,33,03),;
							SubStr(xBuffer,36,80 ) } )
	Elseif SubStr(xBuffer,1,1) == CHR(2)		//Preenche os Produtos
		AADD(aProd,{	SubStr(xBuffer,02,25) ,SubStr(xBuffer,27,03),;
							SubStr(xBuffer,30,03) ,SubStr(xBuffer,33,03),;
							SubStr(xBuffer,36,80) } )
	Elseif SubStr(xBuffer,1,1) == CHR(3)		//Preenche o rodape
		AADD(aRodape,{	SubStr(xBuffer,02,25) ,SubStr(xBuffer,27,03),;
							SubStr(xBuffer,30,03) ,SubStr(xBuffer,33,03),;
							SubStr(xBuffer,36,80) } )
	ElseIf SubStr(xBuffer,1,1) == CHR(4)	  //Preenche os servicos					
		AADD(aServ,{	SubStr(xBuffer,02,25) ,SubStr(xBuffer,27,03),;
							SubStr(xBuffer,30,03) ,SubStr(xBuffer,33,03),;
							SubStr(xBuffer,36,80) } )
	Elseif SubStr(xBuffer,1,1) == CHR(5)		//Preenche os parametros para Impressao
		AADD(aImpr,{	SubStr(xBuffer,02,25) ,SubStr(xBuffer,27,03),;
							SubStr(xBuffer,30,03) ,SubStr(xBuffer,33,03),;
							SubStr(xBuffer,36,80) } )
	Endif
	nBytes += 117
Enddo
IF  Len(aCabec)==0 .And. Len(aProd)==0 .And. Len(aRodape)==0 .And. Len(aImpr) == 0 .And. Len(aServ)==0
	Help(" ",1,"AX014BCO")
	Return
ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Iguala Array Original com existente.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
If Len( aProd ) < Len( aD ).And. nRadio == 2
	For i:=Len(aProd)+1 To Len(aD)
		Aadd( aProd, { aD[i,1], Spac(3), Spac(3), Spac(3), Space(80) } )
	Next i
End
*/

If Empty(aCabec)
	aCabec  :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Endif

If Empty(aProd)
	aProd   :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Endif

If Empty(aRodape)
	aRodape :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Endif

If Empty(aImpr)
	aImpr   :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Endif

If Empty(aServ)
	aServ   :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
Endif

EditCNAB(oDlg,lDele)

FCLOSE(nBcoHdl)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SaveFile ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Salva arquivos de Comunicacao Bancaria ja Configurados     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³SaveFle(cFile)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cFile    - Arquivo a ser Criado/Editado                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATCONF                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SaveFile()

LOCAL cReg1
Local i
Local lCreat    :=.F.
Local cRegA
Local cFileback :=cFile

IF nOpcf == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Escolhe o nome do Arquivo a ser salvo                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ChangeFile() 
	If Empty(cFile)
		Return .F.
	Endif
	
	If cFile#cFileBack .AND. File(cFile)
		If !MsgYesNo(OemToAnsi(STR0029),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Arquivo LayOut j  existe grava por cima"   ###  "LayOut Nota Fiscal"
			cFile   :=""
			Return .F.
		Endif
	Endif
Else
	If !MsgYesNo(OemToAnsi(STR0030),OemToAnsi(STR0024)) // "Confirma Grava‡Æo do arquivo LayOut"   ###   "LayOut Nota Fiscal"
		Return .F.
	Endif
EndIF

fClose(nBcoHdl)
nBcoHdl:=MSFCREATE(cFile,0)

FSEEK(nBcoHdl,0,0)

//Grava conforme a ordem de chamada da funcao
x014Form(aImpr  ,5)		//Parametros
x014Form(aCabec ,1)		//Cabecalho
x014Form(aProd  ,2)		//Produtos
x014Form(aServ  ,4)		//Servicos
x014Form(aRodape,3)		//Rodape


FCLOSE(nBcoHdl)

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DeleFile ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Deleta   arquivos de Comunicacao Bancaria ja Configurados  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DeleFile()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DeleFile()

If Len(aCabec) > 0
	If MsgYesNo(OemToAnsi(STR0031),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Deleta arquivo LayOut"  ###  "LayOut Nota Fiscal"
		FCLOSE(nBcoHdl)
		FERASE(cFile)
	Endif
Endif

Return .T.
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LinOut    ³ Autor ³ Marcos Patricio       ³ Data ³ 05.02.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acepta linha do LayOut                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LiOut(nItem,Folder,lProcess)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nItem    - Item do array                                   ³±±
±±³          ³ Folder   - Folder Focado                                   ³±±
±±³          ³ lProcess - Processo InclusÆo ou Altera‡Æo                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATCONF                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Last change:  CIA   5 Feb 96    9:44 am
*/
Static Function  LinOut(nItem,Folder,lProcess)

Local nOpca     :=0
Local cPosBco   :=Space(25)
Local cPosIni   :=Space(03)
Local cPosFin   :=Space(03)
Local cLenDec   :=Space(03)
Local cConteudo :=Space(80)
Local oDlg

If nOpcf==3		//(lProcess .AND. nRadio == 2) .OR. nOpcf==3
	Return
Endif

If !lProcess
	If Folder=="H"			//Cabecalho
		IF Len(aCabec)==1 .AND. (Empty(aCabec[1,1]) .AND. Empty(aCabec[1,2]) .AND. Empty(aCabec[1,3]))
			MsgStop(OemToAnsi(STR0032),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014)))  // "Nao h  dados para altera‡ao"  ###  "LayOut Nota Fiscal"
			Return
		Else
			cPosBco    :=OemToAnsi(aCabec[nItem,1])
			cPosIni    :=aCabec[nItem,2]
			cPosFin    :=aCabec[nItem,3]
			cLenDec    :=aCabec[nItem,4]
			cConteudo  :=OemToAnsi(aCabec[nItem,5])
		Endif
	Elseif Folder =="D"			//Produtos
		IF Len(aProd)==1 .AND. (Empty(aProd[1,1]) .AND. Empty(aProd[1,2]) .AND. Empty(aProd[1,3]) )
			MsgStop(OemToAnsi(STR0032),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014)))  // "Nao h  dados para altera‡ao"  ###  "LayOut Nota Fiscal"
			Return
		Else
			cPosBco    :=OemToAnsi(aProd[nItem,1])
			cPosIni    :=aProd[nItem,2]
			cPosFin    :=aProd[nItem,3]
			cLenDec    :=aProd[nItem,4]
			cConteudo  :=OemToAnsi(aProd[nItem,5])
		Endif
	ElseIf Folder == "T"			//Rodape
		IF Len(aRodape)==1 .AND. ( Empty(aRodape[1,1]) .AND. Empty(aRodape[1,2]) .AND. Empty(aRodape[1,3]) )
			MsgStop(OemToAnsi(STR0032),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014)))  // "Nao h  dados para altera‡ao"  ###   "LayOut Nota Fiscal"
			Return
		Else
			cPosBco    :=OemToAnsi(aRodape[nItem,1])
			cPosIni    :=aRodape[nItem,2]
			cPosFin    :=aRodape[nItem,3]
			cLenDec    :=aRodape[nItem,4]
			cConteudo  :=OemToAnsi(aRodape[nItem,5])
		Endif
	ElseIf Folder == "I" 	//Parametros para Impressao
		IF Len(aImpr)==1 .AND. (Empty(aImpr[1,1]) .AND. Empty(aImpr[1,2]) .AND. Empty(aImpr[1,3]) )
			MsgStop(OemToAnsi(STR0032),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014)))  // "Nao h  dados para altera‡ao"  ###  "LayOut Nota Fiscal"
			Return
		Else
			cPosBco    :=OemToAnsi(aImpr[nItem,1])
			cPosIni    :=aImpr[nItem,2]
			cPosFin    :=aImpr[nItem,3]
			cLenDec    :=aImpr[nItem,4]
			cConteudo  :=OemToAnsi(aImpr[nItem,5])
		Endif
	Else		//Servicos	
		IF Len(aServ)==1 .AND. (Empty(aServ[1,1]) .AND. Empty(aServ[1,2]) .AND. Empty(aServ[1,3]) )
			MsgStop(OemToAnsi(STR0032),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014)))  // "Nao h  dados para altera‡ao"  ###  "LayOut Nota Fiscal"
			Return
		Else
			cPosBco    :=OemToAnsi(aServ[nItem,1])
			cPosIni    :=aServ[nItem,2]
			cPosFin    :=aServ[nItem,3]
			cLenDec    :=aServ[nItem,4]
			cConteudo  :=OemToAnsi(aServ[nItem,5])
		Endif	
	Endif
Endif

DEFINE MSDIALOG oDlg FROM  15,6 TO 196,366 TITLE OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014)) PIXEL // "LayOut Nota Fiscal"

@ -2, 2 TO 74, 179 OF oDlg  PIXEL

@ 08,05 SAY     OemToAnsi(STR0024)    SIZE 31, 07 OF oDlg PIXEL // "Descricao"
@ 07,53 MSGET   cPosBco Picture "@X"   When  IIF(Folder=="I",.F.,.T.) SIZE 70, 10 OF oDlg PIXEL

@ 21,05 SAY     OemToAnsi(STR0025) 	 SIZE 46, 07 OF oDlg PIXEL // "Linha"
@ 20,53 MSGET   cPosIni  Picture "999" When  IIF(Folder=="I",.F.,.T.) Valid ChkLi014(cPosIni,cPosFin,nItem,Folder,lProcess) SIZE 21, 10 OF oDlg PIXEL	

@ 34,05 SAY     OemToAnsi(STR0026)   	SIZE 41, 07 OF oDlg PIXEL // "Coluna"
@ 33,53 MSGET   cPosFin  Picture "999" When  IIF(Folder=="I",.F.,.T.) Valid ChkCo014(cPosIni,cPosFin,nItem,Folder,lProcess) .And. Val(cPosFin) >= 0  SIZE 21, 10 OF oDlg PIXEL		

@ 47,05 SAY     OemToAnsi(STR0027)   	SIZE 028,07 OF oDlg PIXEL // "Tamanho"
@ 46,53 MSGET   cLenDec  Picture "999"  When  IIF(Folder=="I",.F.,.T.)  Valid Val(cLenDec) >= 0 SIZE 011,10 OF oDlg PIXEL

@ 60,05 SAY     OemToAnsi(STR0028)   	SIZE 031,07 OF oDlg PIXEL // "Conte£do"
@ 59,53 MSGET   cConteudo             Valid ChkTex014(cLenDec,nItem,cConteudo,Folder,lProcess)  SIZE 123,10 OF oDlg PIXEL		

//DEFINE SBUTTON FROM 77,124 TYPE 1 ENABLE OF oDlg ACTION ( TypeFile(),  nOpca:=1, If( (ChkLi014(cPosIni,nItem,Folder,lProcess).AND.ChkLf014(cPosIni,cPosFin,nItem,Folder) ) ,oDlg:End(),nOpca:=0))
DEFINE SBUTTON FROM 77,124 TYPE 1 ENABLE OF oDlg ACTION ( TypeFile(),  nOpca:=1, if(ValTudo(cPosIni,cPosFin,cLenDec,cConteudo,nItem,Folder,lProcess),oDlg:End(),nOpca:= 0)  )
//DEFINE SBUTTON FROM 77,124 TYPE 1 ENABLE OF oDlg ACTION ( TypeFile(),  nOpca:=1, if( (ChkLi014(cPosIni,cPosFin,nItem,Folder,lProcess).AND.ChkCo014(cPosIni,cPosFin,nItem,Folder,lProcess).AND.ChkTex014(cLenDec,nItem,cConteudo,Folder,lProcess)),oDlg:End(),nOpca:= 0))
DEFINE SBUTTON FROM 77,152 TYPE 2 ENABLE OF oDlg ACTION oDlg:End()

ACTIVATE MSDIALOG oDlg CENTERED

If  nOpca == 1
	If  lProcess		//nRadio=1 .AND. lProcess
		If Folder=="H"
			IF Len(aCabec)==1 .AND. ( Empty(aCabec[1,1]) .AND. Empty(aCabec[1,2]) .AND. Empty(aCabec[1,3]) )
				aCabec[1]   :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}
			Else
				Aadd(aCabec,{cPosBco,cPosIni,cPosFin,cLenDec,cConteudo} )
			Endif
		Elseif Folder =="D"
			IF Len(aProd)==1 .AND. ( Empty(aProd[1,1]) .AND. Empty(aProd[1,2]) .AND. Empty(aProd[1,3]) )
				aProd[1]   :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}
			Else
				Aadd(aProd,{cPosBco,cPosIni,cPosFin,cLenDec,cConteudo} )
			Endif
		ElseIf Folder == "T"
			IF Len(aRodape)==1 .AND. ( Empty(aRodape[1,1]) .AND. Empty(aRodape[1,2]) .AND. Empty(aRodape[1,3]) )
				aRodape[1]   :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}
			Else
				Aadd(aRodape,{cPosBco,cPosIni,cPosFin,cLenDec,cConteudo} )
			Endif
		ElseIf Folder == "I"
			IF Len(aImpr)==1 .AND. ( Empty(aImpr[1,1]) .AND. Empty(aImpr[1,2]) .AND. Empty(aImpr[1,3]) )
				aImpr[1]   :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}
			Else
				Aadd(aImpr,{cPosBco,cPosIni,cPosFin,cLenDec,cConteudo} )
			Endif			
		Else	
			IF Len(aServ)==1 .AND. ( Empty(aServ[1,1]) .AND. Empty(aServ[1,2]) .AND. Empty(aServ[1,3]) )
				aServ[1]   :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}
			Else
				Aadd(aServ,{cPosBco,cPosIni,cPosFin,cLenDec,cConteudo} )
			Endif					
		Endif
	Else
		If Folder=="H"
			aCabec[nItem]  :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}
		Elseif Folder =="D"
			aProd[nItem]   :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}
		ElseIf Folder == "T"
			aRodape[nItem] :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}
		ElseIf Folder == "I"
			aImpr[nItem]   :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}
		Else
			aServ[nItem]   :={cPosBco,cPosIni,cPosFin,cLenDec,cConteudo}			
		Endif
	Endif

Endif

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LinDel   ³ Autor ³ Marcos Patricio       ³ Data ³ 05.02.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Deleta linha do LayOut                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LiDel(nItem,Folder,oLbCabec,oLbProd,oLbRodape)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nItem        - Item do array                               ³±±
±±³          ³ Folder       - Pasta Focada                                ³±±
±±³          ³ oLbCabec     - Objeto ListBox do Cabec                     ³±±
±±³          ³ oLbProd      - Objeto ListBox do Prod                      ³±±
±±³          ³ oLbRodape    - Objeto ListBox do Rodape                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATCONF                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Last change:  CIA   5 Feb 96    9:44 am
*/
Static Function LinDel(nItem,Folder,oLbCabec,oLbProd,oLbServ,oLbRodape,oLbImpr)

If  nOpcf==3
	Return
Endif

If  Folder=="H"
	IF  Len(aCabec)==1 .AND. (Empty(aCabec[1,1]) .AND. Empty(aCabec[1,2]) .AND. Empty(aCabec[1,3]))
		MsgStop(OemToAnsi(STR0033),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Nao h  dados para dele‡ao"  ### "LayOut Nota Fiscal"
		Return
	Else
		If  MsgYesNo(OemToAnsi(STR0034),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Confirma dele‡ao"  ###  "LayOut Nota Fiscal"
			ADEL(aCabec,nItem)
			ASIZE(aCabec,Len(aCabec)-1)
		Endif
	Endif
	If  Len(aCabec) == 0
		aCabec :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
	Endif
	oLbCabec:SetArray(aCabec)
	oLbCabec:bLine   := { || { aCabec[oLbCabec:nAt,1] ,;
	aCabec[oLbCabec:nAt,2] ,;
	aCabec[oLbCabec:nAt,3] ,;
	aCabec[oLbCabec:nAt,4] ,;
	aCabec[oLbCabec:nAt,5] } }
	oLbCabec:Refresh(.f.)
	
Elseif Folder =="D"
	IF  Len(aProd)==1 .AND. (Empty(aProd[1,1]) .AND. Empty(aProd[1,2]) .AND. Empty(aProd[1,3]) )
		MsgStop(OemToAnsi(STR0033),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Nao h  dados para dele‡ao"  ###  "LayOut Nota Fiscal"
		Return
	Else
		If MsgYesNo(OemToAnsi(STR0034),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Confirma dele‡ao"  ###  "LayOut Nota Fiscal"
			ADEL(aProd,nItem)
			ASIZE(aProd,Len(aProd)-1)
		Endif
	Endif
	If  Len(aProd) == 0
		aProd :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
	Endif
	oLbProd:SetArray(aProd)
	oLbProd:bLine := { || { 	aProd[oLbProd:nAt,1] ,;
	aProd[oLbProd:nAt,2] ,;
	aProd[oLbProd:nAt,3] ,;
	aProd[oLbProd:nAt,4] ,;
	aProd[oLbProd:nAt,5] } }
	oLbProd:Refresh(.f.)
	
ElseIf Folder == "T"
	IF  Len(aRodape)==1 .AND. (Empty(aRodape[1,1]) .AND.  Empty(aRodape[1,2]) .AND. Empty(aProd[1,3]) )
		MsgStop(OemToAnsi(STR0033),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Nao h  dados para dele‡ao"  ###   "LayOut Nota Fiscal"
		Return
	Else
		If  MsgYesNo(OemToAnsi(STR0034),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Confirma dele‡ao"  ###  "LayOut Nota Fiscal"
			ADEL(aRodape,nItem)
			ASIZE(aRodape,Len(aRodape)-1)
		Endif
	Endif
	If  Len(aRodape) == 0
		aRodape :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
	Endif
	oLbRodape:SetArray(aRodape)
	oLbRodape:bLine   := { || { aRodape[oLbRodape:nAt,1] ,;
	aRodape[oLbRodape:nAt,2] ,;
	aRodape[oLbRodape:nAt,3] ,;
	aRodape[oLbRodape:nAt,4] ,;
	aRodape[oLbRodape:nAt,5] } }
	oLbRodape:Refresh(.f.)
	
ElseIf Folder == "I"
	IF  Len(aImpr)==1 .AND. (Empty(aImpr[1,1]) .AND.  Empty(aImpr[1,2]) .AND. Empty(aProd[1,3]) )
		MsgStop(OemToAnsi(STR0033),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Nao h  dados para dele‡ao"  ###   "LayOut Nota Fiscal"
		Return
	Else
		If  MsgYesNo(OemToAnsi(STR0034),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Confirma dele‡ao"  ###  "LayOut Nota Fiscal"
			ADEL(aImpr,nItem)
			ASIZE(aImpr,Len(aImpr)-1)
		Endif
	Endif
	If  Len(aImpr) == 0
		aImpr :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
	Endif
	oLbImpr:SetArray(aImpr)
	oLbImpr:bLine   := { || { aImpr[oLbImpr:nAt,1] ,;
	aImpr[oLbImpr:nAt,2] ,;
	aImpr[oLbImpr:nAt,3] ,;
	aImpr[oLbImpr:nAt,4] ,;
	aImpr[oLbImpr:nAt,5] } }
	oLbImpr:Refresh(.f.)

Else
	IF  Len(aServ)==1 .AND. (Empty(aServ[1,1]) .AND.  Empty(aServ[1,2]) .AND. Empty(aProd[1,3]) )
		MsgStop(OemToAnsi(STR0033),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Nao h  dados para dele‡ao"  ###   "LayOut Nota Fiscal"
		Return
	Else
		If  MsgYesNo(OemToAnsi(STR0034),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Confirma dele‡ao"  ###  "LayOut Nota Fiscal"
			ADEL(aServ,nItem)
			ASIZE(aServ,Len(aServ)-1)
		Endif
	Endif
	If  Len(aServ) == 0
		aServ :={{Space(25),Space(03),Space(03),Space(03),Space(80)}}
	Endif
	oLbServ:SetArray(aServ)
	oLbServ:bLine   := { || { aServ[oLbServ:nAt,1] ,;
	aServ[oLbServ:nAt,2] ,;
	aServ[oLbServ:nAt,3] ,;
	aServ[oLbServ:nAt,4] ,;
	aServ[oLbServ:nAt,5] } }
	oLbServ:Refresh(.f.)
	
Endif

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TypeFile ³ Autor ³ Marcos Patricio       ³ Data ³ 05.02.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Seta o tipo de arqruivo em uso                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TypeFile()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATCONF                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Last change:  CIA   5 Feb 96    9:44 am
*/
Static Function TypeFile()

If  nRadio==1
	cType    :=Iif(nOpcf==1,OemToAnsi(STR0010)+'SIGA.NFS',OemToAnsi(STR0010)+'*.NFS') // "Saida | "  ###   "Saida | "
Else
	cType   :=Iif(nOpcf==1,OemToAnsi(STR0011)+'SIGA.NFE',OemToAnsi(STR0011)+'*.NFE') //"Entrada | "  ###   "Entrada | "
Endif

Return Nil
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FldTools ³ Autor ³ Marcos Patricio                 ³ Data ³ 05.02.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Barra de botäes das pastas                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FldTools(oFld,oLbCabec,oLbProd,oLbRodape,nCabec,nProd,nRodape)   		³±±                                       
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oFld         - Objeto do Folder                                      ³±±
±±³          ³ oLbCabec    - Objeto ListBox do Cabec                              	³±±
±±³          ³ oLbProd    - Objeto ListBox do Prod                              		³±±
±±³          ³ oLbRodape     - Objeto ListBox do Rodape                             ³±±
±±³          ³ nCabec      - Referencia da pasta do Objeto Folder                  	³±±
±±³          ³ nProd      - Referencia da pasta do Objeto Folder                  	³±±
±±³          ³ nRodape       - Referencia da pasta do Objeto Folder                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATCONF                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static FUNCTION FldTools(oFld,oLbCabec,oLbProd,oLbRodape,oLbImpr,oLbServ,nCabec,nProd,nRodape,nImpr,nServ)

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ As barras de botäes utilizados nos folders tˆm que ser dife-³
// ³ devido ao tratamento PIXEL feito no Protheus                ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFNDEF PROTHEUS

	@ .1,02 BUTTON OemToAnsi(STR0035) SIZE 50,20 OF oFld:aDialogs[nCabec] ACTION (LinOut(oLbCabec:nAt,"H",.T.),oLbCabec:Refresh())  //"Incluir"
	@ .1,15 BUTTON OemToAnsi(STR0036) SIZE 50,20 OF oFld:aDialogs[nCabec] ACTION (LinDel(oLbCabec:nAt,"H",oLbCabec),oLbCabec:Refresh())  //"Excluir"
	@ .1,28 BUTTON OemToAnsi(STR0037) SIZE 50,20 OF oFld:aDialogs[nCabec] ACTION (LinOut(oLbCabec:nAt,"H",.F.),oLbCabec:Refresh()) //"Editar"

	@ .1,02 BUTTON OemToAnsi(STR0035) SIZE 50,20 OF oFld:aDialogs[nProd] ACTION (LinOut(olbProd:nAt,"D",.T.),oLbProd:Refresh())  //"Incluir"
	@ .1,15 BUTTON OemToAnsi(STR0036) SIZE 50,20 OF oFld:aDialogs[nProd] ACTION (LinDel(oLbProd:nAt,"D",oLbCabec,oLbProd),oLbProd:Refresh())  //"Excluir"
	@ .1,28 BUTTON OemToAnsi(STR0037) SIZE 50,20 OF oFld:aDialogs[nProd] ACTION (LinOut(oLbProd:nAt,"D",.F.),oLbProd:Refresh()) //"Editar"

	@ .1,02 BUTTON OemToAnsi(STR0035) SIZE 50,20 OF oFld:aDialogs[nServ] ACTION (LinOut(olbServ:nAt,"S",.T.),oLbServ:Refresh())  //"Incluir"
	@ .1,15 BUTTON OemToAnsi(STR0036) SIZE 50,20 OF oFld:aDialogs[nServ] ACTION (LinDel(oLbServ:nAt,"S",oLbCabec,oLbProd,oLbServ),oLbServ:Refresh())  //"Excluir"
	@ .1,28 BUTTON OemToAnsi(STR0037) SIZE 50,20 OF oFld:aDialogs[nServ] ACTION (LinOut(oLbServ:nAt,"S",.F.),oLbServ:Refresh()) //"Editar"

	@ .1,02 BUTTON OemToAnsi(STR0035) SIZE 50,20 OF oFld:aDialogs[nRodape] ACTION (LinOut(oLbRodape:nAt,"T",.T.),oLbRodape:Refresh())  //"Incluir"
	@ .1,15 BUTTON OemToAnsi(STR0036) SIZE 50,20 OF oFld:aDialogs[nRodape] ACTION (LinDel(oLbRodape:nAt,"T",oLbCabec,oLbProd,oLbServ,oLbRodape),oLbRodape:Refresh())  //"Excluir"
	@ .1,28 BUTTON OemToAnsi(STR0037) SIZE 50,20 OF oFld:aDialogs[nRodape] ACTION (LinOut(oLbRodape:nAt,"T",.F.),oLbRodape:Refresh()) //"Editar"

//	@ .1,02 BUTTON OemToAnsi(STR0035) SIZE 50,20 OF oFld:aDialogs[nImpr] ACTION (LinOut(oLbImpr:nAt,"I",.T.),oLbImp:Refresh())  //"Incluir"
//	@ .1,15 BUTTON OemToAnsi(STR0036) SIZE 50,20 OF oFld:aDialogs[nImpr] ACTION (LinDel(oLbImpr:nAt,"I",oLbCabec,oLbProd,oLbServ,oLbRodape,oLbImpr),oLbImpr:Refresh())  //"Excluir"
	@ .1,28 BUTTON OemToAnsi(STR0037) SIZE 50,20 OF oFld:aDialogs[nImpr] ACTION (LinOut(oLbImpr:nAt,"I",.F.),oLbImpr:Refresh()) //"Editar"
	
#ELSE

	@ .8,02 BUTTON OemToAnsi(STR0035) SIZE 25,10 PIXEL OF oFld:aDialogs[nCabec] ACTION (LinOut(oLbCabec:nAt,"H",.T.),oLbCabec:Refresh())  //"Incluir"
	@ .8,28 BUTTON OemToAnsi(STR0036) SIZE 25,10 PIXEL OF oFld:aDialogs[nCabec] ACTION (LinDel(oLbCabec:nAt,"H",oLbCabec),oLbCabec:Refresh())  //"Excluir"
	@ .8,54 BUTTON OemToAnsi(STR0037) SIZE 25,10 PIXEL OF oFld:aDialogs[nCabec] ACTION (LinOut(oLbCabec:nAt,"H",.F.),oLbCabec:Refresh()) //"Editar"

	@ .8,02 BUTTON OemToAnsi(STR0035) SIZE 25,10 PIXEL OF oFld:aDialogs[nProd] ACTION (LinOut(olbProd:nAt,"D",.T.),oLbProd:Refresh())  //"Incluir"
	@ .8,28 BUTTON OemToAnsi(STR0036) SIZE 25,10 PIXEL OF oFld:aDialogs[nProd] ACTION (LinDel(oLbProd:nAt,"D",oLbCabec,oLbProd),oLbProd:Refresh())  //"Excluir"
	@ .8,54 BUTTON OemToAnsi(STR0037) SIZE 25,10 PIXEL OF oFld:aDialogs[nProd] ACTION (LinOut(oLbProd:nAt,"D",.F.),oLbProd:Refresh()) //"Editar"

	@ .8,02 BUTTON OemToAnsi(STR0035) SIZE 25,10 PIXEL OF oFld:aDialogs[nServ] ACTION (LinOut(olbServ:nAt,"S",.T.),oLbServ:Refresh())  //"Incluir"
	@ .8,28 BUTTON OemToAnsi(STR0036) SIZE 25,10 PIXEL OF oFld:aDialogs[nServ] ACTION (LinDel(oLbServ:nAt,"S",oLbCabec,oLbProd,oLbServ),oLbServ:Refresh())  //"Excluir"
	@ .8,54 BUTTON OemToAnsi(STR0037) SIZE 25,10 PIXEL OF oFld:aDialogs[nServ] ACTION (LinOut(oLbServ:nAt,"S",.F.),oLbServ:Refresh()) //"Editar"

	@ .8,02 BUTTON OemToAnsi(STR0035) SIZE 25,10 PIXEL OF oFld:aDialogs[nRodape] ACTION (LinOut(oLbRodape:nAt,"T",.T.),oLbRodape:Refresh())  //"Incluir"
	@ .8,28 BUTTON OemToAnsi(STR0036) SIZE 25,10 PIXEL OF oFld:aDialogs[nRodape] ACTION (LinDel(oLbRodape:nAt,"T",oLbCabec,oLbProd,oLbServ,oLbRodape),oLbRodape:Refresh())  //"Excluir"
	@ .8,54 BUTTON OemToAnsi(STR0037) SIZE 25,10 PIXEL OF oFld:aDialogs[nRodape] ACTION (LinOut(oLbRodape:nAt,"T",.F.),oLbRodape:Refresh()) //"Editar"

//	@ .8,02 BUTTON OemToAnsi(STR0035) SIZE 25,10 PIXEL OF oFld:aDialogs[nImpr] ACTION (LinOut(oLbImpr:nAt,"I",.T.),oLbImpr:Refresh())  //"Incluir"
//	@ .8,28 BUTTON OemToAnsi(STR0036) SIZE 25,10 PIXEL OF oFld:aDialogs[nImpr] ACTION (LinDel(oLbImpr:nAt,"I",oLbCabec,oLbProd,oLbServ,oLbRodape,oLbImpr),oLbImpr:Refresh())  //"Excluir"
	@ .8,54 BUTTON OemToAnsi(STR0037) SIZE 25,10 PIXEL OF oFld:aDialogs[nImpr] ACTION (LinOut(oLbImpr:nAt,"I",.F.),oLbImpr:Refresh()) //"Editar"

#ENDIF
    
RETURN NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ X014Form ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava um Array no Novo Arquivo de Comunicao Bancaria       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FuncTion x014Form(aComun,nIdent)

Local i
Local cReg1
Local cRegA

For i:=1 To Len(aComun)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a linha esta em branco                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cReg1:= aComun[i][1]+aComun[i][2]+;
		aComun[i][3]+aComun[i][4]+aComun[i][5]
	IF !Empty(cReg1)
		cRegA:= CHR(nIdent)+cReg1
		FWRITE(nBcoHdl,cRegA+CHR(13)+CHR(10),117)   //grava nova linha
	EndIF
Next i

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ChkLi014 ³ Autor ³ Ronaldo Ricardo       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de validacao da posicao Linha                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FuncTion ChkLi014(cPosI,cPosF,nItem,Folder,lProcess)

LOCAL lRet      := .F.
Local cPosChk   := "000"

If lProcess
	If Folder =="H"
		cPosChk := If(Len(aCabec)==1,"000",	aCabec[Len(aCabec),2])
	ElseIf Folder == "D"
		cPosChk :=	If(Len(aProd)==1,"000",aProd[Len(aProd),2])
		If Len(aProd) == 1
			If Val(cPosI) <= Val(aCabec[Len(aCabec),2])
				MsgStop(OemToAnsi(STR0038+aCabec[Len(aCabec),2]),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Linha inicial invalida!"+CHR(13)+"Ultima linha do Cabecalho : "  ###  "LayOut Nota Fiscal"
	         Return(.F.)
			EndIf
		EndIf
	ElseIf Folder == "S"
		cPosChk :=	If(Len(aServ)==1,"000",aServ[Len(aServ),2])
		If Len(aServ) == 1
			If Val(aProd[Len(aProd),2]) > 0		
				If Val(cPosI) <= Val(aProd[Len(aProd),2])
					MsgStop(OemToAnsi(STR0130+aProd[Len(aProd),2]),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Linha inicial invalida!"+CHR(13)+"Ultima linha dos Produtos : "  ###  "LayOut Nota Fiscal"
		         Return(.F.)
				EndIf
			Else
				If Val(cPosI) <= Val(aCabec[Len(aCabec),2])
					MsgStop(OemToAnsi(STR0038+aCabec[Len(aCabec),2]),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Linha inicial invalida!"+CHR(13)+"Ultima linha do Cabecalho : "  ###  "LayOut Nota Fiscal"
		         Return(.F.)
				EndIf
			EndIf		
		EndIf	
	ElseIf Folder == "T"
		cPosChk :=	If(Len(aRodape)==1,"000",aRodape[Len(aRodape),2])
		If Len(aRodape) == 1
		   If Val(aServ[Len(aServ),2]) > 0
				If Val(cPosI) <= Val(aServ[Len(aServ),2])
					MsgStop(OemToAnsi(STR0128+aServ[Len(aServ),2]),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Linha inicial invalida!"+CHR(13)+"Ultima linha dos Servicos : "  ###  "LayOut Nota Fiscal"
		         Return(.F.)
				EndIf				   
		   Else
				If Val(cPosI) <= Val(aProd[Len(aProd),2])
					MsgStop(OemToAnsi(STR0041+aProd[Len(aProd),2]),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Linha inicial invalida!"+CHR(13)+"Ultima linha dos Produtos : "  ###  "LayOut Nota Fiscal"
		         Return(.F.)
				EndIf		
			EndIf
		EndIf
	ElseIf Folder == "I"
		lRet := .T.	
		Return(lRet)		
	EndIf
EndIf

If Val(cPosI) >= Val(cPosChk)
	lRet := .T.
EndIf

if  !lRet
	MsgStop(OemToAnsi(STR0039),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Linha Invalida!"  ###  "LayOut Nota Fiscal"
endif

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ChkCo014 ³ Autor ³ Ronaldo Ricardo       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de validacao da posicao Coluna                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FuncTion ChkCo014(cPosI,cPosF,nItem,Folder,lProcess)

LOCAL lRet      := .F.
Local cPosChk   := "000"
Local cPosAnt   := "000"

If lProcess
	If Folder =="H"
		cPosChk :=	StrZero(Val(aCabec[Len(aCabec),3])+Val(aCabec[Len(aCabec),4]),3)
		cPosAnt := aCabec[Len(aCabec),2]
	ElseIf Folder == "D"
		cPosChk :=	StrZero(Val(aProd[Len(aProd),3])+Val(aProd[Len(aProd),4]),3)
		cPosAnt := aProd[Len(aProd),2]		
	ElseIf Folder == "S"
		cPosChk :=	StrZero(Val(aServ[Len(aServ),3])+Val(aServ[Len(aServ),4]),3)
		cPosAnt := aServ[Len(aServ),2]		
	ElseIf Folder == "T"
		cPosChk :=	StrZero(Val(aRodape[Len(aRodape),3])+Val(aRodape[Len(aRodape),4]),3)
		cPosAnt := aRodape[Len(aRodape),2]		
	ElseIf Folder == "I"
		lRet := .T.	
		Return(lRet)
	EndIf
EndIf

If Val(cPosF) >= Val(cPosChk)  .Or. Val(cPosI) > Val(cPosAnt)
	lRet := .T.
EndIf

if  !lRet
	MsgStop(OemToAnsi(STR0040),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) // "Coluna Invalida!"  ###  "LayOut Nota Fiscal"
endif

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ChkTex014 ³ Autor ³ Ronaldo Ricardo       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de validacao do conteudo                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ChkTex014(cTamanho,nItem,cConteudo,Folder,lProcess)

LOCAL lRet      := .T.
Local nY,nX


If Folder == "I"
	If !Empty(Alltrim(cConteudo)) .And. (cTamanho == "003" .Or. cTamanho == "004" .Or. cTamanho == "005" )
		
		For nY := 1 to Len(alltrim(cConteudo))
			Do Case
				Case nY == 4
					lRet := IIf(SubStr(cConteudo,4,1)#";",.F., .T. )
				Case nY == 8
					lRet := IIf(SubStr(cConteudo,8,1)#";",.F., .T. )
				Case nY == 12
					lRet := IIf(SubStr(cConteudo,12,1)#";",.F., .T. )
			EndCase
			If !lRet
				MsgStop(OemToAnsi(STR0131)+CHR(13)+OemToAnsi(STR0132),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) 
				// "Este campo deve conter a seguinte informacao" + CHR(13) + "linha;coluna;tamanho;conteudo"  ###  "Sendo linha,coluna e tamanho com 3 espacos" ###  "LayOut Nota Fiscal"				
				Return(lRet)
			EndIf
		Next nY
		
	ElseIf !Empty(cConteudo) .And. (cTamanho == "001" .Or. cTamanho == "002")
	
		 //Falta validacao para os parametros 001 e 002
		 
	EndIf
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValLinha  ³ Autor ³ Ronaldo Ricardo       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para validar o parametro tamanho da Nota Fiscal.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValLinha()

Local lRet := .T.

//Parametro que define o tamanho da nota fiscal em linhas
If Empty(aImpr[6,5]) 
	MsgStop(OemToAnsi(IIF(cPaisLoc=="SAL",STR0149,STR0134)),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) 
	// "Falta informacao sobre o tamanho da Nota Fiscal na pasta Parametros"  ###  "LayOut Nota Fiscal"				
	lRet := .F.
EndIf

//Parametro que define o numero de Servicos e o numero de Produtos do Formulario
If Empty(aImpr[7,5]) .And. Empty(aImpr[8,5]) 
	MsgStop(OemToAnsi(STR0136),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) 	
	// "Faltam informacoes sobre o Numero de Servicos/Produtos na pasta Parametros"  ###  "LayOut Nota Fiscal"				
	lRet := .F.
EndIf

Return(lRet)

*******************
Static Function ValTudo(cPosIni,cPosFim,cLenDec,cConteudo,nItem,Folder,lProcess)

Local lRet := .T.

If Val(cPosIni) <= 0 .And. Val(cPosFim) <= 0 .And. Val(cLenDec) <= 0
	MsgStop(OemToAnsi(STR0135),OemToAnsi(IIF(cPaisLoc=="SAL",STR0144,STR0014))) 	//"Existem dados incompletos. Verifique!"  ###  "LayOut Nota Fiscal"				
	lRet := .F.	
EndIf

Return(lRet)