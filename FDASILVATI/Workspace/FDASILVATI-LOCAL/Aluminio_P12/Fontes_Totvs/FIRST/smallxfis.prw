#INCLUDE "PROTHEUS.CH"
#include "sdic.ch"
#INCLUDE "smxfis.CH"  
#INCLUDE "ISAMQry.CH"

/*/                             
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SmallxFis³ Autor ³ Edson Maricate         ³ Data ³ 18.02.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa de Calculo de Impostos Fiscais e Financeiros      	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Daniel A.M.  ³22/08/08³      ³ Reestruturação para atender o FIRST.     ³±±
±±³ Moreira      ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#DEFINE NF_TIPONF		1  //Tipo : N , I , C , P
#DEFINE NF_OPERNF		2  //E-Entrada | S - Saida
#DEFINE NF_CLIFOR		3  //C-Cliente | F - Fornecedor
#DEFINE NF_TPCLIFOR		4  //Tipo do destinatario R,F,S,X
#DEFINE NF_LINSCR		5  //Indica se o destino não possui inscricao estadual (.F. se possuir, .T. caso contrário)
#DEFINE NF_GRPCLI		6  //Grupo de Tributacao
#DEFINE NF_UFDEST		7  //UF do Destinatario
#DEFINE NF_UFORIGEM		8  //UF de Origem
#DEFINE NF_DESCONTO		10 //Valor Total do Deconto
#DEFINE NF_FRETE		11 //Valor Total do Frete
#DEFINE NF_DESPESA		12 //Valor Total das Despesas Acessorias
#DEFINE NF_SEGURO		13 //Valor Total do Seguro
#DEFINE NF_AUTONOMO 	14 //Valor Total do Frete Autonomo
#DEFINE NF_ICMS			15 //Array contendo os valores de ICMS
#DEFINE NF_BASEICM		15,1 //Valor da Base de ICMS
#DEFINE NF_VALICM		15,2 //Valor do ICMS Normal
#DEFINE NF_BASESOL		15,3 //Base do ICMS Solidario
#DEFINE NF_VALSOL		15,4 //Valor do ICMS Solidario
#DEFINE NF_BICMORI		15,5 //Base do ICMS Original
#DEFINE NF_VALCMP		15,6 //Valor do Icms Complementar
#DEFINE NF_BASEICA		15,7 //Base do ICMS sobre o Frete Autonomo
#DEFINE NF_VALICA 		15,8 //Valor do ICMS sobre o Frete Autonomo
#DEFINE NF_IPI  		16   //Array contendo os valores de IPI
#DEFINE NF_BASEIPI		16,1 //Valor da Base do IPI
#DEFINE NF_VALIPI		16,2 //Valor do IPI
#DEFINE NF_BIPIORI		16,3 //Valor da Base Original do IPI
#DEFINE NF_TOTAL		17	//Valor Total da NF
#DEFINE NF_VALMERC		18 	//Total de Mercadorias
#DEFINE NF_FUNRURAL 	19	//Valor Total do FunRural
#DEFINE NF_CODCLIFOR 	20 //Codigo do Cliente/Fornecedor
#DEFINE NF_LOJA			21	//Loja do Cliente/Fornecedor
#DEFINE NF_LIVRO		22  //Array contendo o Demonstrativo Fiscal
#DEFINE NF_ISS			23	//Array contendo os Valores de ISS
#DEFINE NF_BASEISS		23,1 //Base de Calculo do ISS
#DEFINE NF_VALISS		23,2 //Valor do ISS
#DEFINE NF_IR			24 	//Array contendo os valores do Imposto de renda
#DEFINE NF_BASEIRR		24,1 //Base do Imposto de Renda do item
#DEFINE NF_VALIRR		24,2 //Valor do IR do item
#DEFINE NF_INSS			25 	 //Array contendo os valores de INSS
#DEFINE NF_BASEINS		25,1 //Base de calculo do INSS
#DEFINE NF_VALINS		25,2 //Valor do INSS do item
#DEFINE NF_NATUREZA		26	 //Codigo da natureza a ser gravado nos titulos do Financeiro.
#DEFINE NF_VALEMB		27	 //Valor da Embalagem
#DEFINE NF_RESERV1		28	 //Array contendo as Bases de Impostos ( Argentina,Chile,Etc.)
#DEFINE NF_RESERV2 		29	 //Array contendo os valores de Impostos ( Argentina,Chile,Etc. )
#DEFINE NF_IMPOSTOS		30	 //Array contendo todos os impostos calculados na funcao Fiscal com quebra por impostos+aliquotas

#DEFINE IMP_COD			1	//Codigo do imposto no Array NF_IMPOSTOS
#DEFINE IMP_DESC		2	//Descricao do imposto no Array NF_IMPOSTOS
#DEFINE IMP_BASE		3	//Base de Calculo do Imposto no Array NF_IMPOSTOS
#DEFINE IMP_ALIQ		4	//Aliquota de calculo do imposto
#DEFINE IMP_VAL			5	//Valor do Imposto no Array NF_IMPOSTOS
#DEFINE IMP_NOME		6	//Nome de referencia aos Impostos do cabecalho

#DEFINE NF_BASEDUP		31	//Base de calculo das duplicatas geradas no financeiro
#DEFINE NF_RELIMP		32	//Array contendo a relacao de impostos que podem ser alterados
#DEFINE NF_IMPOSTOS2 	33	//Array contendo todos os impostos calculados na funcao Fiscal com quebras por impostos
#DEFINE NF_DESCZF		34	//Valor Total do desconto da Zona Franca
#DEFINE NF_SUFRAMA		35	// Indica se o Cliente pertence a SUFRAMA
#DEFINE NF_BASEIMP		36	//Array contendo as Bases de Impostos Variaveis
#DEFINE NF_BASEIV1		36,1 //Base de Impostos Variaveis 1
#DEFINE NF_BASEIV2		36,2 //Base de Impostos Variaveis 2
#DEFINE NF_BASEIV3		36,3 //Base de Impostos Variaveis 3
#DEFINE NF_BASEIV4		36,4 //Base de Impostos Variaveis 4
#DEFINE NF_BASEIV5		36,5 //Base de Impostos Variaveis 5
#DEFINE NF_BASEIV6		36,6 //Base de Impostos Variaveis 6
#DEFINE NF_BASEIV7		36,7 //Base de Impostos Variaveis 7
#DEFINE NF_BASEIV8		36,8 //Base de Impostos Variaveis 8
#DEFINE NF_BASEIV9		36,9 //Base de Impostos Variaveis 9
#DEFINE NF_BASEIVA		36,10 //Base de Impostos Variaveis 10
#DEFINE NF_BASEIVB		36,11 //Base de Impostos Variaveis 11
#DEFINE NF_BASEIVC		36,12 //Base de Impostos Variaveis 12
#DEFINE NF_BASEIVD		36,13 //Base de Impostos Variaveis 13
#DEFINE NF_BASEIVE		36,14 //Base de Impostos Variaveis 14
#DEFINE NF_VALIMP		37	//Array contendo os valores de Impostos Agentina/Chile/Etc.
#DEFINE NF_VALIV1		37,1 //Valor do Imposto Variavel 1
#DEFINE NF_VALIV2		37,2 //Valor do Imposto Variavel 2
#DEFINE NF_VALIV3		37,3 //Valor do Imposto Variavel 3
#DEFINE NF_VALIV4		37,4 //Valor do Imposto Variavel 4
#DEFINE NF_VALIV5		37,5 //Valor do Imposto Variavel 5
#DEFINE NF_VALIV6		37,6 //Valor do Imposto Variavel 6
#DEFINE NF_VALIV7		37,7 //Valor do Imposto Variavel 7
#DEFINE NF_VALIV8		37,8 //Valor do Imposto Variavel 8
#DEFINE NF_VALIV9		37,9 //Valor do Imposto Variavel 9
#DEFINE NF_VALIVA		37,10 //Valor do Imposto Variavel 10
#DEFINE NF_VALIVB		37,11 //Valor do Imposto Variavel 11
#DEFINE NF_VALIVC		37,12 //Valor do Imposto Variavel 12
#DEFINE NF_VALIVD		37,13 //Valor do Imposto Variavel 13
#DEFINE NF_VALIVE		37,14 //Valor do Imposto Variavel 14
#DEFINE NF_TPCOMP		38	//Tipo de complemento  - F Frete , D Despesa Imp.
#DEFINE NF_INSIMP		39	//Flag de Controle : Indica se podera inserir Impostos no Rodape.
#DEFINE NF_PESO  		40	//Peso Total das mercadorias da NF
#DEFINE NF_ICMFRETE 	41	//Valor do ICMS relativo ao frete
#DEFINE NF_BSFRETE 		42	//Base do ICMS relativo ao frete
#DEFINE NF_BASECFR 		43	//Base de calculo do COFINS
#DEFINE NF_VALCFR  		44	//Valor do COFINS
#DEFINE NF_BASECSL 		45	//Base de calculo do CSLL
#DEFINE NF_VALCSL 		46	//Valor do CSLL
#DEFINE NF_BASEPSR 		47	//Base de calculo do PIS
#DEFINE NF_VALPSR 		48	//Valor do PIS
#DEFINE NF_ROTINA 		49	//Nome da rotina que esta utilizando a funcao
#DEFINE NF_AUXACUM 		50	//Campo auxiliar para acumulacao no calculo de impostos
#DEFINE NF_ALIQIR      51  //Aliquota de IRF do Cliente
#DEFINE NF_VNAGREG     52	//Valor da Mercadoria nao agregada.
#DEFINE NF_TOTTAX		53	//Valor Total dos impostos incidentes no total da NF

#DEFINE NF_BASEPIS     54	  //Base de calculo do PIS 2
#DEFINE NF_VALPIS      55	  //Valor do PIS 2
#DEFINE NF_BASECOF     56	  //Base de calculo do COFINS 2
#DEFINE NF_VALCOF      57	  //Valor do COFINS 2

#DEFINE NF_RECPIS      58    //Recolhe PIS
#DEFINE NF_RECCOFI     59    //Recolhe CONFINS
#DEFINE NF_RECCSLL     60    //Recolhe CSLL

#DEFINE NF_MOEDA       61    //Moeda da nota
#DEFINE NF_TXMOEDA     62    //Taxa da moeda
#DEFINE NF_MINIMP      63    //Minimo para calcular Impostos Variaveis
#DEFINE NF_MINIV1      63,01 //Minimo para calcular Imposto Variavel 1
#DEFINE NF_MINIV2      63,02 //Minimo para calcular Imposto Variavel 2
#DEFINE NF_MINIV3      63,03 //Minimo para calcular Imposto Variavel 3
#DEFINE NF_MINIV4      63,04 //Minimo para calcular Imposto Variavel 4
#DEFINE NF_MINIV5      63,05 //Minimo para calcular Imposto Variavel 5
#DEFINE NF_MINIV6      63,06 //Minimo para calcular Imposto Variavel 6
#DEFINE NF_MINIV7      63,07 //Minimo para calcular Imposto Variavel 7
#DEFINE NF_MINIV8      63,08 //Minimo para calcular Imposto Variavel 8
#DEFINE NF_MINIV9      63,09 //Minimo para calcular Imposto Variavel 9
#DEFINE NF_MINIVA      63,10 //Minimo para calcular Imposto Variavel 10
#DEFINE NF_MINIVB      63,11 //Minimo para calcular Imposto Variavel 11
#DEFINE NF_MINIVC      63,12 //Minimo para calcular Imposto Variavel 12
#DEFINE NF_MINIVD      63,13 //Minimo para calcular Imposto Variavel 13
#DEFINE NF_MINIVE      63,14 //Minimo para calcular Imposto Variavel 14
#DEFINE NF_ESPECIE     64	 //Especie do Documento
#DEFINE NF_BDUPMERC    65   //Valor base da mercadoria para geracao de duplicatas
#DEFINE NF_VALICSN     66   //Valor do ICMS para empresas optante do simples nacional
#DEFINE NF_BASICSN     67   //Valor do ICMS para empresas optante do simples nacional
#DEFINE NF_SIMPNAC     68    //Define se o Cliente/Fornecedor se enquadra no regime do Simples Nacional
#DEFINE NF_ICMSDIF     69     //Valor do ICMS diferido
#DEFINE NF_DTEMISS     70   //Data de emissão do documento
#DEFINE NF_RECISS		  71  //1 = SIM, 2 = NAO
#DEFINE NF_OUTDESP     72 //Valor de outras despesas que não serão aplicadas para base de calculo

#DEFINE IT_GRPTRIB  	1  //Grupo de Tributacao
#DEFINE IT_EXCECAO  	2  //Array da EXCECAO Fiscal
#DEFINE IT_ALIQICM		3  //Aliquota de ICMS
#DEFINE IT_ICMS 		4  //Array contendo os valores de ICMS
#DEFINE IT_BASEICM		4,1 //Valor da Base de ICMS
#DEFINE IT_VALICM		4,2 //Valor do ICMS Normal
#DEFINE IT_BASESOL		4,3 //Base do ICMS Solidario
#DEFINE IT_ALIQSOL		4,4 //Aliquota do ICMS Solidario
#DEFINE IT_VALSOL		4,5 //Valor do ICMS Solidario
#DEFINE IT_MARGEM		4,6 //Margem de lucro para calculo da Base do ICMS Sol.
#DEFINE IT_BICMORI		4,7 //Valor original da Base de ICMS
#DEFINE IT_ALIQCMP		4,8 //Aliquota para calculo do ICMS Complementar
#DEFINE IT_VALCMP		4,9 //Valor do ICMS Complementar do item
#DEFINE IT_BASEICA 		4,10 //Base do ICMS sobre o frete autonomo
#DEFINE IT_VALICA  		4,11 //Valor do ICMS sobre o frete autonomo
#DEFINE IT_DEDICM       04,12  //Valor do ICMS a ser deduzido
#DEFINE IT_VLCSOL		 4,13  //Valor do ICMS Solidario calculado sem o credito aplicado
#DEFINE IT_PAUTIC       4,14  //Valor da Pauta do ICMS Proprio
#DEFINE IT_PAUTST       4,15  //Valor da Pauta do ICMS-ST
#DEFINE IT_PREDIC       4,16  //%Redução da Base do ICMS
#DEFINE IT_PREDST       4,17  //%Redução da Base do ICMS-ST
#DEFINE IT_MVACMP       4,18  //Margem do complementar
#DEFINE IT_PREDCMP      4,19  //%Redução da Base do ICMS-CMP
#DEFINE IT_ALIQIPI  	5  //Aliquota de IPI
#DEFINE IT_IPI  		6  //Array contendo os valores de IPI
#DEFINE IT_BASEIPI  	6,1 //Valor da Base do IPI
#DEFINE IT_VALIPI		6,2 //Valor do IPI
#DEFINE IT_BIPIORI		6,3 //Valor da Base Original do IPI
#DEFINE IT_NFORI		7  //Numero da NF Original
#DEFINE IT_SERORI		8  //Serie da NF Original
#DEFINE IT_RECORI		9  //RecNo da NF Original (SD1/SD2)
#DEFINE IT_DESCONTO		10 //Valor do Desconto
#DEFINE IT_FRETE		11 //Valor do Frete
#DEFINE IT_DESPESA		12 //Valor das Despesas Acessorias
#DEFINE IT_SEGURO		13 //Valor do Seguro
#DEFINE IT_AUTONOMO		14 //Valor do Frete Autonomo
#DEFINE IT_VALMERC		15 //Valor da mercadoria
#DEFINE IT_PRODUTO		16 //Codigo do Produto
#DEFINE IT_TES			17 //Codigo da TES
#DEFINE IT_TOTAL		18 //Valor Total do Item
#DEFINE IT_CF			19 //Codigo Fiscal de Operacao
#DEFINE IT_FUNRURAL		20 //Aliquota para calculo do Funrural
#DEFINE IT_PERFUN		21 //Valor do Funrural do item
#DEFINE IT_DELETED		22 //Flag de controle para itens deletados
#DEFINE IT_LIVRO		23 //Array contendo o Demonstrativo Fiscal do Item
#DEFINE IT_ISS			24 //Array contendo os valores de ISS
#DEFINE IT_ALIQISS		24,1 //Aliquota de ISS do item
#DEFINE IT_BASEISS  	24,2 //Base de Calculo do ISS
#DEFINE IT_VALISS		24,3 //Valor do ISS do item
#DEFINE IT_CODISS		24,4 //Codigo do ISS
#DEFINE IT_CALCISS		24,5 //Flag de controle para calculo do ISS
#DEFINE IT_IR			25 //Array contendo os valores do Imposto de renda
#DEFINE IT_BASEIRR		25,1 //Base do Imposto de Renda do item
#DEFINE IT_REDIR		25,2 //Percentual de Reducao da Base de calculo do IR
#DEFINE IT_ALIQIRR		25,3 //Aliquota de Calculo do IR do Item
#DEFINE IT_VALIRR		25,4 //Valor do IR do Item
#DEFINE IT_INSS	   		26 //Array contendo os valores de INSS
#DEFINE IT_BASEINS		26,1 //Base de calculo do INSS
#DEFINE IT_REDINSS		26,2 //Percentual de Reducao da Base de Calculo do INSS
#DEFINE IT_ALIQINS		26,3 //Aliquota de Calculo do INSS
#DEFINE IT_VALINS		26,4 //Valor do INSS
#DEFINE IT_VALEMB		27	//Valor da embalagem
#DEFINE IT_BASEIMP		28	//Array contendo as Bases de Impostos Variaveis
#DEFINE IT_BASEIV1		28,1 //Base de Impostos Variaveis 1
#DEFINE IT_BASEIV2		28,2 //Base de Impostos Variaveis 2
#DEFINE IT_BASEIV3		28,3 //Base de Impostos Variaveis 3
#DEFINE IT_BASEIV4		28,4 //Base de Impostos Variaveis 4
#DEFINE IT_BASEIV5		28,5 //Base de Impostos Variaveis 5
#DEFINE IT_BASEIV6		28,6 //Base de Impostos Variaveis 6
#DEFINE IT_BASEIV7		28,7 //Base de Impostos Variaveis 7
#DEFINE IT_BASEIV8		28,8 //Base de Impostos Variaveis 8
#DEFINE IT_BASEIV9		28,9 //Base de Impostos Variaveis 9
#DEFINE IT_BASEIVA		28,10 //Base de Impostos Variaveis 10
#DEFINE IT_BASEIVB		28,11 //Base de Impostos Variaveis 11
#DEFINE IT_BASEIVC		28,12 //Base de Impostos Variaveis 12
#DEFINE IT_BASEIVD		28,13 //Base de Impostos Variaveis 13
#DEFINE IT_BASEIVE		28,14 //Base de Impostos Variaveis 14
#DEFINE IT_ALIQIMP		29	//Array contendo as Aliquotas de Impostos Variaveis
#DEFINE IT_ALIQIV1		29,1 //Aliquota de Impostos Variaveis 1
#DEFINE IT_ALIQIV2		29,2 //Aliquota de Impostos Variaveis 2
#DEFINE IT_ALIQIV3		29,3 //Aliquota de Impostos Variaveis 3
#DEFINE IT_ALIQIV4		29,4 //Aliquota de Impostos Variaveis 4
#DEFINE IT_ALIQIV5		29,5 //Aliquota de Impostos Variaveis 5
#DEFINE IT_ALIQIV6		29,6 //Aliquota de Impostos Variaveis 6
#DEFINE IT_ALIQIV7		29,7 //Aliquota de Impostos Variaveis 7
#DEFINE IT_ALIQIV8		29,8 //Aliquota de Impostos Variaveis 8
#DEFINE IT_ALIQIV9		29,9 //Aliquota de Impostos Variaveis 9
#DEFINE IT_ALIQIVA		29,10 //Aliquota de Impostos Variaveis 10
#DEFINE IT_ALIQIVB		29,11 //Aliquota de Impostos Variaveis 11
#DEFINE IT_ALIQIVC		29,12 //Aliquota de Impostos Variaveis 12
#DEFINE IT_ALIQIVD		29,13 //Aliquota de Impostos Variaveis 13
#DEFINE IT_ALIQIVE		29,14 //Aliquota de Impostos Variaveis 14
#DEFINE IT_VALIMP		30   //Array contendo os valores de Impostos Agentina/Chile/Etc.
#DEFINE IT_VALIV1		30,1 //Valor do Imposto Variavel 1
#DEFINE IT_VALIV2		30,2 //Valor do Imposto Variavel 2
#DEFINE IT_VALIV3		30,3 //Valor do Imposto Variavel 3
#DEFINE IT_VALIV4		30,4 //Valor do Imposto Variavel 4
#DEFINE IT_VALIV5		30,5 //Valor do Imposto Variavel 5
#DEFINE IT_VALIV6		30,6 //Valor do Imposto Variavel 6
#DEFINE IT_VALIV7		30,7 //Valor do Imposto Variavel 7
#DEFINE IT_VALIV8		30,8 //Valor do Imposto Variavel 8
#DEFINE IT_VALIV9		30,9 //Valor do Imposto Variavel 9
#DEFINE IT_VALIVA		30,10 //Valor do Imposto Variavel 10
#DEFINE IT_VALIVB		30,11 //Valor do Imposto Variavel 11
#DEFINE IT_VALIVC		30,12 //Valor do Imposto Variavel 12
#DEFINE IT_VALIVD		30,13 //Valor do Imposto Variavel 13
#DEFINE IT_VALIVE		30,14 //Valor do Imposto Variavel 14
#DEFINE IT_BASEDUP		31	//Base das duplicatas geradas no financeiro
#DEFINE IT_DESCZF		32	//Valor do desconto da Zona Franca do item
#DEFINE IT_DESCIV		33	//Array contendo a descricao dos Impostos Variaveis
#DEFINE IT_DESCIV1		33,1 //Array contendo a Descricao dos IV 1
#DEFINE IT_DESCIV2		33,2 //Array contendo a Descricao dos IV 2
#DEFINE IT_DESCIV3		33,3 //Array contendo a Descricao dos IV 3
#DEFINE IT_DESCIV4		33,4 //Array contendo a Descricao dos IV 4
#DEFINE IT_DESCIV5		33,5 //Array contendo a Descricao dos IV 5
#DEFINE IT_DESCIV6		33,6 //Array contendo a Descricao dos IV 6
#DEFINE IT_DESCIV7		33,7 //Array contendo a Descricao dos IV 7
#DEFINE IT_DESCIV8		33,8 //Array contendo a Descricao dos IV 8
#DEFINE IT_DESCIV9		33,9 //Array contendo a Descricao dos IV 9
#DEFINE IT_DESCIVA		33,10 //Array contendo a Descricao dos IV 10
#DEFINE IT_DESCIVB		33,11 //Array contendo a Descricao dos IV 11
#DEFINE IT_DESCIVC		33,12 //Array contendo a Descricao dos IV 12
#DEFINE IT_DESCIVD		33,13 //Array contendo a Descricao dos IV 13
#DEFINE IT_DESCIVE		33,14 //Array contendo a Descricao dos IV 14
#DEFINE IT_QUANT		34	//Quantidade do Item
#DEFINE IT_PRCUNI		35	//Preco Unitario do Item
#DEFINE IT_VIPIBICM 	36	//Valor do IPI Incidente na Base de ICMS
#DEFINE IT_PESO     	37	//Peso da mercadoria do item
#DEFINE IT_ICMFRETE 	38	//Valor do ICMS Relativo ao Frete
#DEFINE IT_BSFRETE  	39	//Base do ICMS Relativo ao Frete
#DEFINE IT_BASECFR  	40	//Base de calculo do COFINS RETIDO
#DEFINE IT_ALIQCFR  	41	//Aliquota de calculo do COFINS RETIDO
#DEFINE IT_VALCFR   	42	//Valor do COFINS RETIDO
#DEFINE IT_BASECSL  	43 //Base de calculo do CSLL
#DEFINE IT_ALIQCSL  	44 //Aliquota de calculo do CSLL
#DEFINE IT_VALCSL   	45	//Valor do CSLL
#DEFINE IT_BASEPSR  	46	//Base de calculo do PIS RETIDO
#DEFINE IT_ALIQPSR  	47	//Aliquota de calculo do PIS RETIDO
#DEFINE IT_VALPSR   	48	//Valor do PIS RETIDO
#DEFINE IT_RECNOSB1 	49	//RecNo do SB1
#DEFINE IT_RECNOSF4 	50	//RecNo do SF4
#DEFINE IT_VNAGREG     51	//Valor da Mercadoria nao agregada.
#DEFINE IT_TOTTAX      52	//Valor da Total dos Impostos/Taxas Incidentes no Total da NF

#DEFINE IT_BASEPIS     53	  //Base de calculo do PIS APURADO 
#DEFINE IT_ALIQPIS     54	  //Aliquota de calculo do PIS APURADO 
#DEFINE IT_VALPIS      55	  //Valor do PIS APURADO 
#DEFINE IT_BASECOF     56	  //Base de calculo do COFINS APURADO 
#DEFINE IT_ALIQCOF     57	  //Aliquota de calculo do COFINS APURADO 
#DEFINE IT_VALCOF      58	  //Valor do COFINS APURADO 

#DEFINE IT_TIPONF      59    //Tipo da nota fiscal

#DEFINE IT_ITEM        60    //Numero Item

#DEFINE IT_TOTRET      61	//Valor da Total para calculo do base dos impostos que possuem retencao
#DEFINE IT_BDUPMERC    62	//Valor base da mercadoria para geracao de duplicatas
#DEFINE IT_ISSST       63
#DEFINE IT_VALICSN     64  //valor total do icms por item para empresas optante pelo simples nacional
#DEFINE IT_BASICSN     65
#DEFINE IT_CSOSN       66
#DEFINE IT_BASRESI     67,01  //Valor da Base ICMS ST nas operacoes substituidos do MT.
#DEFINE IT_VALRESI     67,02  //Valor do Valor ICMS ST nas operacoes substituidos do MT.
#DEFINE	IT_ALQRESI     67,03  //Valor da Aliquota ICMS ST nas operacoes substituidos do MT.
#DEFINE IT_SPED        68     // Array da tabela CD2 - memoria do imposto
#DEFINE IT_ICMSDIF	   69	  //Valor do ICMS diferido
#DEFINE IT_DESCZFP	   70	  //Valor de desconto de PIS para ZFM
#DEFINE IT_DESCZFC	   71	  //Valor do desconto de COFINS para ZFM
#DEFINE IT_DESCZFI	   72	  //Valor de desconto de ICMS para ZFM
#DEFINE IT_VALII       73    //Valor de II
#DEFINE IT_OUTDESP     74 	//Valor de outras despesas que não serão aplicadas para base de calculo
#DEFINE IT_BSICMDS     75	// Base do ICMS para UF destino
#DEFINE IT_PICMDES     76	// Aliquota do ICMS para UF destino
#DEFINE IT_PERFCP      77	// Percentual de FCP
#DEFINE IT_VICMDES     78	// Valor do ICMS para UF destino
#DEFINE IT_FIRSTTES    79	// Determina se alguma TES já foi processada
#DEFINE IT_NCMCOD      80,1	// Recno do NCM
#DEFINE IT_NCMIBGE     80,2	// Recno do NCM
#DEFINE IT_NCMRECNO    80,3	// Recno do NCM


// Colunas da tabela CD2 - Filhas do array 68
#DEFINE SP_ITEM         01
#DEFINE SP_CODPRO       02
#DEFINE SP_IMP          03
#DEFINE SP_ORIGEM       04
#DEFINE SP_CST          05
#DEFINE SP_MODBC        06    // 0 - Calculo por Margem de Lucro
                               // 1 - Calculo por pauta – Valor unitário inferior ao preço comercializado
                               // 2 - Calculo por PMC – Valor unitário superior ao preço comercializado
                               // 3 - Valor da Operação.
#DEFINE SP_MVA          07
#DEFINE SP_PREDBC       08
#DEFINE SP_BC           09
#DEFINE SP_ALIQ         10
#DEFINE SP_VLTRIB       11
#DEFINE SP_QTRIB        12
#DEFINE SP_PAUTA        13
#DEFINE SP_COD_MN       14
#DEFINE SP_DESCZF       15

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Controle do Tipo de Entrada e Saida                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE TS_CODIGO     1  //Codigo da TES
#DEFINE TS_TIPO       2  //Tipo da TES - S Saida , E Entrada
#DEFINE TS_ICM        3  //Calcula ICMS , S-Sim,N-Nao
#DEFINE TS_IPI        4  //Calcula IPI , S-Sim,N-Nao,R-Comerciante nao Atac.
#DEFINE TS_CREDICM    5  //Credito de ICMS , S-Sim,N-Nao
#DEFINE TS_CREDIPI    6  //Credito de IPI  , S-Sim,N-Nao
#DEFINE TS_DUPLIC     7  //Gera Duplicata , S-Sim,N-Nao
#DEFINE TS_ESTOQUE    8  //Movimenta Estoque , S-Sim,N-Nao
#DEFINE TS_CF         9  //Codigo Fiscal de Operacao
#DEFINE TS_TEXTO      10 //Descricao do TES
#DEFINE TS_BASEICM    11 //Reducao da Base de ICMS
#DEFINE TS_BASEIPI    12 //Reducao da Base de IPI
#DEFINE TS_PODER3     13 //Controla Poder de 3os R-Remessa,D-Devolucao,N-Nao Controla
#DEFINE TS_LFICM      14 //Coluna Livros Fiscais ICM - T-Tributado,I-Isentas,O-Outras,N-Nao,Z-ICMS Zerado
#DEFINE TS_LFIPI      15 //Coluna Livros Fiscais IPI - T-Tributado,I-Isentas,O-Outras,N-Nao,Z-IPI Zerado
#DEFINE TS_DESTACA    16 //Destaca IPI S-Sim,N-Nao
#DEFINE TS_INCIDE     17 //Incide IPI na Base de ICMS , S-Sim,N-Nao
#DEFINE TS_COMPL      18 //Calcula ICMS Complementar , S-Sim,N-NAo
#DEFINE TS_IPIFRET    19 //Calcula IPI sobre Frete S-Sim,N-Nao
#DEFINE TS_ISS        20 //Calcula ISS S-Sim,N-Nao
#DEFINE TS_LFISS      21 //Coluna Livros Fiscais ISS - T=Tributado;I=Isento;O=Outros;N=Nao calcula
#DEFINE TS_NRLIVRO    22 //Numero do Livro
#DEFINE TS_UPRC       23 //Atualiza Ultimo Preco de Compra S-Sim,N-Nao
#DEFINE TS_CONSUMO    24 //Material de Consumo S-Sim,N-Nao
#DEFINE TS_FORMULA    25 //Formula para uso na impressao dos Livros Fiscais
#DEFINE TS_AGREG      26 //Agrega Valor a Mercadoria S-Sim N-Nao
#DEFINE TS_INCSOL     27 //Agrega Valor do ICMS Sol. S-Sim,N-Nao
#DEFINE TS_CIAP       28 //Livro Fiscal CIAP S-Sim,N-Nao
#DEFINE TS_DESPIPI    29 //Calcula IPI sobre Despesas S-Sim,N-Nao
#DEFINE TS_LIVRO      30 //Formula para livro Fiscal
#DEFINE TS_ATUTEC     31 //Atualiza SigaTec S-Sim,N-Nao
#DEFINE TS_ATUATF     32 //Atualiza Ativo Fixo S-Sim,N-Nao
#DEFINE TS_TPIPI      33 //Base do IPI B - Valor Bruto , L - Valor Liquido
#DEFINE TS_SFC        34 //Array contendo os Itens do SFC
#DEFINE TS_LIVRO      35 //Nome do Rdmake de complemento/geracao dos livors Fiscais
#DEFINE TS_STDESC     36 //Define se considera o Desconto no calculo do ICMS Retido.
#DEFINE TS_DESPICM    37 //Define se as Despesas entram na base de Calculo de ICMS
#DEFINE TS_BSICMST    38 //% de Reduco da Base de Calculo do ICMS Solidario
#DEFINE TS_BASEISS    39 //% de Reduco da Base de Calculo do ISS.
#DEFINE TS_IPILICM    40 //O ipi deve ser lancado nas colunas nao tributadas do ICMS
#DEFINE TS_ICMSDIF    41 //ICMS Diferido
#DEFINE TS_PISCRED    42    //Credita/Debita PIS/COFIS
#DEFINE TS_PISCOF     43    //Calcula PIS/COFIS
#DEFINE TS_BASEPIS    44    //Percentual de Reducao do PIS
#DEFINE TS_BASECOF    45    //Percentual de Reducao do PIS
#DEFINE TS_INPISCO    46 //Incide PIS e/ou COFINS na Base de ICMS , S-Sim,N-Nao
#DEFINE TS_RETISS     47 //Se retem o ISS, S-Sim,N-Nao
#DEFINE TS_FRETICM    48 //Se incide frete na base do icms
#DEFINE TS_RETPIS     49 //Se retem o PIS, S-Sim,N-Nao
#DEFINE TS_RETCOF     50 //Se retem o COFINS, S-Sim,N-Nao
#DEFINE TS_RETIRR     51 //Se retem o IRRF, S-Sim,N-Nao
#DEFINE TS_RETINS     52 //Se retem o INSS, S-Sim,N-Nao
#DEFINE TS_RETCSL     53 //Se retem o CSLL, S-Sim,N-Nao
#DEFINE TS_CALIRR     54 //Se calcula o IRRF, S-Sim,N-Nao
#DEFINE TS_CALINS     55 //Se calcula o INSS, S-Sim,N-Nao
#DEFINE TS_CALCSL     56 //Se calcula o CSLL, S-Sim,N-Nao
#DEFINE TS_CONTSOC    57 //Se calcula o FUNRURAL, S-Sim,N-Nao
#DEFINE TS_RETCSOC    58 //Se retem o FUNRURAL, S-Sim,N-Nao
#DEFINE TS_ISSST      59  //Pagamento de imposto,1=Dentro do municipio;2=Fora do municipio
#DEFINE TS_DESCOND    60  //Indica se a operacao tem descondo condicional (1=Sim/2=Nao)
#DEFINE TS_CSOSN      61 //codigo de situacao da operacao no simples nacional
#DEFINE TS_ICMSTMT    62 //Deduzir o valor do ICMS proprio no valor ICMS ST 1-Sim, 2-Não
#DEFINE TS_IPIPC 	  63 //Indica se o valor do IPI deve compor a base de calculo do IR, do PIS ou da COFINS.
#DEFINE TS_PICMDIF    64    //Percentual do ICMS Diferido
#DEFINE TS_SITTRIB    65    //Situação tributário do ICMS ////
#DEFINE TS_SOMAIPI    66    //Situação tributário do ICMS ////
#DEFINE TS_COFDSZF    67 //Determina se é considerado o desconto da ZF na base do COFINS
#DEFINE TS_PISDSZF    68 //Determina se é considerado o desconto da ZF na base do COFINS
#DEFINE TS_INTBSIC    69 //Determina se calcula PIS e COFINS de importação
#DEFINE TS_ICMDSZF    70
#DEFINE TS_NFCRED     71 // Indica se é uma nota de crédito de ICMS
#DEFINE TS_IPIIMP     72 // Indica se II deve compor base do IPI
#DEFINE TS_ICMSIMP    73 // Indica se II deve compor base do ICMS
#DEFINE TS_PSCFST     74 // PIS e COFINS na base de ST
#DEFINE TS_STIMP      75 // Indica se II deve compor base do ICMS Solidario
#DEFINE TS_AGBSST     76 // Indica se II deve compor base do ICMS Solidario
#DEFINE TS_IITOT      77 // Indica se II deve compor total da NF
#DEFINE TS_ALIQICM    78
#DEFINE TS_STINT		 79
#DEFINE TS_SUFBSST	 80
#DEFINE TS_IPIBSIR	 81

#DEFINE TS_LEN        81 //mude estava variavel ao acrescentar novas posicoes na TES 






#DEFINE LF_CFO			01	  // Codigo Fiscal
#DEFINE LF_ALIQICMS 	02	  // Aliquota de ICMS
#DEFINE LF_VALCONT		03	  // Valor Contabil
#DEFINE LF_BASEICM		04	  // Base de ICMS
#DEFINE LF_VALICM		05	  // Valor do ICMS
#DEFINE LF_ISENICM		06	  // ICMS Isento
#DEFINE LF_OUTRICM		07	  // ICMS Outros
#DEFINE LF_BASEIPI		08	  // Base de IPI
#DEFINE LF_VALIPI		09	  // IPI Tributado
#DEFINE LF_ISENIPI		10	  // IPI Isento
#DEFINE LF_OUTRIPI		11	  // IPI Outros
#DEFINE LF_OBSERV		12	  // Observacao
#DEFINE LF_VALOBSE		13 	  // Valor na Observacao
#DEFINE LF_ICMSRET		14	  // Valor ICMS Retido
#DEFINE LF_LANCAM		15	  // Numero do Lancamento
#DEFINE LF_TIPO		    16	  // Tipo de Lancamento
#DEFINE LF_ICMSCOMP 	17 	  // ICMS Complementar
#DEFINE LF_CODISS		18	  // Cod.Serv. ISS
#DEFINE LF_IPIOBS		19	  // IPI na Observacao
#DEFINE LF_NFLIVRO		20	  // Numero do Livro
#DEFINE LF_ICMAUTO		21	  // ICMS Frete Autonomo
#DEFINE LF_BASERET		22	  // Base do ICMS Retido
#DEFINE LF_FORMUL		23	  // Flag de Fom. Proprio
#DEFINE LF_FORMULA		24	  // Formula
#DEFINE LF_DESPESA		25	  // Despesas Acessorias
#DEFINE LF_ICMSDIF		26	  // Icms Diferido
#DEFINE LF_TRFICM	    27	  // Transferencia de Debito e Credito
#DEFINE LF_OBSICM	    28	  // Icms na coluna de observacoes
#DEFINE LF_OBSSOL	    29	  // Solidario na coluna de observacoes
#DEFINE LF_SOLTRIB	    30	  // Valor do ICMS Solidario que possui tributacao com credito de imposto
#DEFINE LF_CFOEXT		31	  // Codigo Fiscal Extendido
#DEFINE LF_ISSST		32	  // Codigo Fiscal Extendido 
#DEFINE LF_RECISS		33	  // Codigo Fiscal Extendido 
#DEFINE LF_ISSSUB       34    // ISS de Sub-empreitada.
#DEFINE LF_ISS_ALIQICMS 35,01 // Aliquota de ICMS
#DEFINE LF_ISS_ISENICM	 35,02 // ICMS Isento
#DEFINE LF_ISS_OUTRICM	 35,03 // ICMS Outros
#DEFINE LF_ISS_ISENIPI	 35,04 // IPI Isento
#DEFINE LF_ISS_OUTRIPI	 35,05 // IPI Outros
#DEFINE LF_CREDST       36    // Credito / Debito Substituição tributária.
#DEFINE LF_CRDEST       37    // Credito Estimulo de Manaus
#DEFINE LF_CRDPRES      38    // Credito Presumido - RJ/PR
#DEFINE LF_SIMPLES      39    // Valor do ICMS para clientes optantes pelo Simples - SC
#DEFINE LF_CRDTRAN      40    // Credito Presumido - RJ - Prestacoes de Servicos de Transporte
#DEFINE LF_CRDZFM       41    // Credito Presumido - Zona Franca de Manaus
#DEFINE LF_CNAE         42    // Codigo da Atividade Economica da Prestacao de Servicos
#DEFINE LF_IDENT        43    // Identificador de gravacao
#DEFINE LF_CLASFIS      44    //Classificacao fiscal de acordo com o F4_SITTRIB + SmProdField("ORIGEM")
#DEFINE LF_CTIPI        45    //Codigo de Situacao tributaria do IPI
#DEFINE LF_ESTOQUE      46    //Movimentacao fisica do estoque 
#DEFINE LF_DESPIPI      47    //IPI sobre despesas acessorias
#DEFINE LF_POSIPI       48    //NCM Produto
#DEFINE LF_OUTRRET      49    //ICMS Retido escriturado coluna Outros
#DEFINE LF_ISENRET      50    //ICMS Retido escriturado coluna Isento
#DEFINE LF_ITEMORI      51   //Numero Item da NF Ori
#DEFINE LF_CFPS         52    //Codigo Fiscal de Prestacao de Servicos
#DEFINE LF_ALIQIPI      53    //Aliquota de IPI
#DEFINE LF_CRPRST       54    //valor Credito Presumido Substituicao Tributaria retido pelo contratante do servico de transporte - Decreto 44.147/2005 (MG)
							   //	- Decreto 44.147/2005 (MG)
							   // 	- Decreto 20.686, Art 111, $6 em diante. (AM)
#DEFINE LF_TRIBRET      55    //ICMS Retido escriturado coluna Tributado
#DEFINE LF_DESCZFR      56    //Desconto Zona Franca de Manaus
#DEFINE LF_BASEPS3      57    //Base PIS Subst. Tributaria    
#DEFINE LF_ALIQPS3      58    //Aliquota do PIS Subst. Tributaria    
#DEFINE LF_VALPS3       59    //Valor do PIS Subst. Tributaria    
#DEFINE LF_BASECF3      60    //Base da Cofins Subst. Tributaria
#DEFINE LF_ALIQCF3      61    //Aliquota da da Cofins Subst. Tributaria
#DEFINE LF_VALCF3       62    //Valor da da Cofins Subst. Tributaria
#DEFINE LF_CRPRELE      63    //Valor Crédito Presumido nas operações de Saída com o ICMS destacado sobre os produtos resultantes da industrialização com componentes, partes e pecas recebidos do exterior, destinados a fabricacao de produtos de informatica, eletronicos e telecomunicacoes, por estabelecimento industrial desses setores. Tratamento conforme Art. 1º do DECRETO 4.316 de 19 de Junho de 1995.(BA)
#DEFINE LF_ISSMAT       64    //Valor da deducao da base de calculo do ISS referente ao material aplicado
#DEFINE LF_VALFDS       65    //Valor do Fundersul - Mato Grosso do Sul
#DEFINE LF_ESTCRED      66    //Valor do Estorno de Credito/Debito
#DEFINE LF_CRPRSIM      67    //Valor Crédito Presumido Simples Nacional - SC, nas aquisições de fornecedores que se enquadram no simples
#DEFINE LF_BASETST      68    //Base do ICMS de transporte Substituicao Tributaria
#DEFINE LF_VALTST    	 69    //Valor do ICMS de transporte Substituicao Tributaria
#DEFINE LF_VALICSN      70    //valor do ICMS para empresas optantes do simples nacional
#DEFINE LF_CSOSN         71    //codigo CSOSN

#DEFINE SFC_SEQ        01 //Sequencia de calculo do Imposto
#DEFINE SFC_IMPOSTO    02 //Codigo do imposto
#DEFINE SFC_INCDUPL    03 //Indica se incide nas Duplicatas
#DEFINE SFC_INCNOTA    04 //Indica se incide no total da NF
#DEFINE SFC_CREDITA    05 //Indica de Credita o Imposto
#DEFINE SFC_INCIMP     06 //Indica se incide na Base de Calculo de Outro imposto
#DEFINE SFC_BASE       07 // %Reducao da base de calculo
#DEFINE SFB_DESCR      08 //Descricao do Imposto
#DEFINE SFB_CPOIMP     09 //Campo de gravacao dos impostos
#DEFINE SFB_FORMENT    10 //Rotina para calculo do imposto na Entrada
#DEFINE SFB_FORMSAI    11 //Rotina para calculo do imposto na Saida
#DEFINE SFC_CALCULO    12 //Tipo de calculo(item ou total)

#DEFINE NMAXIV			14 // Numero maximo de Impostos Variaveis


STATIC aMaster
STATIC aNFCab
STATIC aNFItem
STATIC aItemDec
STATIC bFisRefresh
STATIC bLivroRefresh
STATIC aBrwLF
STATIC aStack
STATIC aRefSD1
STATIC aRefSD2
STATIC aSaveDec
STATIC aAuxOri
STATIC cAliasPROD := "SB1"
STATIC aTesCache
STATIC aDefCache
STATIC aPosCache := {}
STATIC aPostes   := {}
Static lpostExec
STATIC lCanSum := (GetRemoteType() != -1)

STATIC aTES[TS_LEN]
STATIC aItemRef
STATIC aCabRef
STATIC aResRef
STATIC aLFIS

STATIC MV_VL13137
STATIC MV_ALIQISS
STATIC MV_ALIQINSS
STATIC MV_ALIQCSLL
STATIC MV_ALIQIRRF
STATIC MV_ESTADO
STATIC MV_ICMPAD
STATIC MV_NORTE
STATIC MV_ESTICM
STATIC MV_IPIBRUT
STATIC MV_SOLBRUT
STATIC MV_DSZFSOL
STATIC MV_BASERET
STATIC MV_FRETEST
STATIC MV_CONTSOC
STATIC MV_RATDESP
STATIC MV_TPSOLCF
STATIC MV_TIPORET
STATIC MV_SIMPLES
STATIC MV_ALICMSN
STATIC MV_CONSUMO
STATIC MV_REGESIM
STATIC MV_DESCIST
STATIC MV_PERCATM
STATIC MV_STBONIF
STATIC MV_ALIQRED
STATIC MV_VLRETIR
STATIC MV_TXCOFIN
STATIC MV_TXPIS
STATIC MV_VL10925
STATIC MV_DEDBCOF
STATIC MV_DEDBPIS
STATIC MV_ARRITNF
STATIC MV_DEVOLZF
STATIC MV_DESCZF

STATIC lCalcLivro := .F. 
Static lMafisForce := .F. 
//STATIC lInclui    := .T. 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisIni  ³ Autor ³Eduardo/Edson          ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inicializa o Calculo das operacoes Fiscais                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisIni(	cCodCliFor,;	// 1-Codigo da Pessoa
					cCliFor,;	// 2-C:Cliente , F:Fornecedor
					cTipoNF,;	// 3-Tipo da NF
					cTpCliFor,;	// 4-Tipo do Cliente/Fornecedor
					aRelImp,;	// 5-Relacao de Impostos que suportados no arquivo
					cTpComp,;	// 6-Tipo de complemento
					lInsere,;	// 7-Permite Incluir Impostos no Rodape .T./.F.
					cRotina,;	// 8-Nome da rotina que esta utilizando a funcao
	                cEspecie,;  // 9-Especie do documento					
					dDtEmiss)   //10-Data de emissão do documento 

Local aArea    := GetArea()
Local aAreaSA1 := SA1->(GetArea())
Local cOperNf  := ""
Local cGrpCliFor:= "   "
Local cUfDest  := ""
Local cUfOrig  := ""
Local cNatureza:= ""
Local cRecPIS  := "N"
Local cRecCOFI := "N"
Local cRecCSLL := "N"
Local lInclui  := .T.
Local lInscrito:= .F.
Local lSuframa := .F.
Local nAliqIRF := 0
Local cLoja		:= ""
Local cMoeda   := "1"
Local nTxMoeda := 0
Local cSimpNac := ""
Local cRecIss	 := " "	

DEFAULT aRelImp := {}
DEFAULT cTpComp := ""
DEFAULT lInsere := .F.
DEFAULT cEspecie:= ""
DEFAULT dDtEmiss	:= dDataBase()

//Limpar ca
FWFreeObj(aTesCache)
cTpCliFor		 := IIf(cTpCliFor==Nil," ",cTpCliFor)
FWFreeObj(aDefCache)
lCanSum := (GetRemoteType() != -1)
aSize(aPosCache, 0)
aSize(aPostes, 0)

If MaFisFound("NF")
	lInclui := .F.
	cCodCliFor	:= aNfCab[NF_CODCLIFOR]
	cLoja		:= ""
	cCliFor		:= aNfCab[NF_CLIFOR]
	cTipoNF		:= aNfCab[NF_TIPONF]
	cTpCliFor	:= aNfCab[NF_TPCLIFOR]
	aRelImp		:= aNfCab[NF_RELIMP]
	cNatureza	:= aNfCab[NF_NATUREZA]
	cTpComp		:= aNfCab[NF_TPCOMP]
	lInsere		:= aNfCab[NF_INSIMP]
	cRotina		:= aNfCab[NF_ROTINA]
	nAliqIRF    := aNfCab[NF_ALIQIR]
	cMoeda 		:= aNfCab[NF_MOEDA]
	nTxMoeda	:= aNfCab[NF_TXMOEDA]	
	cEspecie	:= aNfCab[NF_ESPECIE]
	cRecIss	:= aNfCab[NF_RECISS]
EndIf


If lInclui
	aNFCab	:= {}
	aNFItem	:= {}
	aItemDec:= {}
	If cPaisLoc == "BRA"
		MV_ALIQISS  := GetMv("MV_ALIQISS")
		MV_ALIQIRRF := GetMv("MV_ALIQIRRF")
		MV_ALIQINSS := GetMv("MV_ALIQINSS")
		MV_ALIQCSLL := GetMv("MV_ALIQCSLL")	   	   	   
		MV_ICMPAD   := GetMv("MV_ICMPAD") 
		MV_SIMPLES  := GetMv("MV_SIMPLES")
		MV_ALICMSN  := GetMv("MV_ALICMSN")
	EndIf   
	MV_ESTADO  := GetMv("MV_ESTADO")	
	MV_NORTE   := "AC/AL/AM/AP/BA/CE/DF/ES/GO/MA/MS/MT/PA/PB/PE/PI/SE/RN/RO/RR/TO" //GetMv("MV_NORTE")
	//MV_ESTICM  := FAlqIcmSt()//"AC17AL17AM17BA17CE17DF17ES17GO17MA17MG18MS17MT17PA17PB17PE17PI17PR17RJ18RN17RO17RR17RS17SC17SE17SP18TO17"//     GetMv("MV_ESTICM")
	MV_ESTICM  := GetMv("MV_ESTICM",,"AC17AL17AM17BA17CE17DF17ES17GO17MA17MG18MS17MT17PA17PB17PE17PI17PR17RJ18RN17RO17RR17RS17SC17SE17SP18TO17")
	MV_IPIBRUT := GetMv("MV_IPIBRUT")
	MV_SOLBRUT := .F. //GetMv("MV_SOLBRUT")
	MV_DSZFSOL := .F. //GetMv("MV_DSZFSOL")
	MV_BASERET := GetMv("MV_BASERET")
	MV_FRETEST := " " // GetMv("MV_FRETEST")
	MV_CONTSOC := GetMv("MV_CONTSOC")
	MV_RATDESP := GetMv("MV_RATDESP")
	MV_TPSOLCF := "14"
	MV_TIPORET := GetMv("MV_TIPORET",, "1")
	MV_REGESIM := GetMv("MV_REGESIM",,.T.)
	MV_DESCIST := GetMv("MV_DESCIST",,.F.)
	MV_STBONIF := GetMV("MV_STBONIF",, .T.)
	MV_ALIQRED := GetMV("MV_ALIQRED",, .F.)
	MV_VL13137 := GetMV("MV_VL13137",, 10)
	MV_VLRETIR := GetMV("MV_VLRETIR",.F.,10)
	MV_TXCOFIN := GetMv("MV_TXCOFIN",, 2)
	MV_TXPIS   := GetMv("MV_TXPIS",, 0.65)
	MV_VL10925 := GetMV("MV_VL10925", .F.,5000)
	MV_DEDBCOF := GetMV("MV_DEDBCOF",, "N")
	MV_DEDBPIS := GetMv("MV_DEDBPIS",, "N")
	MV_ARRITNF := GetMV("MV_ARRITNF", .F., .F.)
	MV_DEVOLZF := GetMv("MV_DEVOLZF",, .F.)
	MV_DESCZF  := GetMv("MV_DESCZF",, .T.)
	MV_PERCATM  := GetMv("MV_DESCZF",, 0)
	//cAliasPROD := "SB1"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona os registros necessarios                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA1")
dbSetOrder(1)
SMSeek(xFilial("SA1")+cCodCliFor)

cOperNf   := IIf((cTipoNf$"DB") == (cCliFor == "C"),"E","S")
	lInscrito := IIf(Empty(SA1->A1_INSCR).Or."ISENT"$SA1->A1_INSCR,.T.,.F.)
	lSuframa  := !Empty(SA1->A1_SUFRAMA) .And. SA1->A1_CALCSUF<>'N'
	cGrpCliFor:= SA1->A1_GRPTRIB

If cOperNf == "E"
	cUfDest   := MV_ESTADO
	cUfOrig   := SA1->A1_EST
	Else
	cUfDest   := SA1->A1_EST
	cUfOrig   := MV_ESTADO
	EndIf

	If lInclui
		cNatureza := ""
		cTpCliFor := IIf(Empty(cTpCliFor),SA1->A1_TIPO,cTpCliFor)
	Else
		cTpCliFor := SA1->A1_TIPO
	EndIf

cRecPIS  := If(SA1->A1_RECPIS=="1", "S", "N")
cRecCOFI := If(SA1->A1_RECCOFI=="1", "S", "N")
cRecCSLL := If(SA1->A1_RECCSLL=="1", "S", "N")
cSimpNac := SA1->A1_SIMPLES

If lInclui
	aNfCab:= 	{	cTipoNF,;		//1
		cOperNF,;		//2
		cCliFor,;		//3
		cTpCliFor,;		//4
		lInscrito,;		//5
		cGrpCliFor,;	//6
		cUFdest,;      //7
		cUfOrig,;		//8
		0,;				//9
		0,;				//10
		0,;				//11
		0,;				//12
		0,;				//13
		0,;				//14
		{0,0,0,0,0,0,0,0,0},;	//15
		{0,0,0},;		//16
		0,;				//17
		0,;				//18 // posição codISS
		0,;				//19
		cCodCliFor,;	//20
		cLoja,;			//21
		{},;			//22
		{0,0},;		//23
		{0,0},;		//24
		{0,0},;		//25
		cNatureza,;		//26
		0,;				//27
		{},;			//28
		{},;			//29
		{{'...','  ',0,0,0,'NEW'}},;	//30
		0,;				//31
		aRelImp,;		//32
		{{'...','  ',0,0,'NEW'}},;//33
		0,;				//34
		lSuframa,;		//35
		{0,0,0,0,0,0,0,0,0,0,0,0,0,0},;//36
		{0,0,0,0,0,0,0,0,0,0,0,0,0,0},;//37
		cTpComp,;		//38
		lInsere,;		//39
		0,;				//40
		0,;				//41
		0,;				//42
		0,;				//43
		0,;				//44
		0,;				//45
		0,;				//46
		0,;				//47
		0,;				//48
		cRotina,;      //49
		0,;				//50
		nAliqIRF,;		//51
		0,;				//52
		0,;    			//53
		0,;				//54
		0,;				//55
		0,;            //56
		0,;            //57
		cRecPIS,;      //58
		cRecCOFI,;     //59
		cRecCSLL,;     //60
		cMoeda,;		//61
		nTxMoeda,;		//62		
		Array(NMAXIV),; //63				
		cEspecie,;       //64		
		0,;              //65
		0,;             //66
		0,;      	//67
		cSimpNac,;				 //68
		0,;				// 69 Valor do ICMS Diferido
		dDtEmiss,;		//70 Date de Emissão do Documento
		cRecIss,;		//71 Recolhe ou não ISS
		0}				//72 Valor de Despesas não incidentes	
Else
	aNfCab	:= {	cTipoNF,;		//1
		cOperNF,;		//2
		cCliFor,;		//3
		cTpCliFor,;		//4
		lInscrito,;		//5
		cGrpCliFor,;	//6
		cUFdest,;	    //7
		cUfOrig,;		//8
		0,;				//9
		0,;				//10
		0,;				//11
		0,;				//12
		0,;				//13
		0,;				//14
		{0,0,0,0,0,0,0,0,0},;		//15
		{0,0,0},;			//16
		0,;	 			//17
		0,;				//18 // codIss
		0,;				//19
		cCodCliFor,;	//20
		cLoja,;			//21
		{},;			//22
		{0,0},;		//23
		{0,0},;		//24
		{0,0},;		//25
		cNatureza,;		//26
		0,;				//27
		{},;			//28
		{},;			//29
		{{"","",0,0,0,""}},;	//30
		0,;				//31
		aRelImp,;		//32
		{{"","",0,0,""}},;	 //33
		0,;				//34
		lSuframa,;		//35
		{0,0,0,0,0,0,0,0,0,0,0,0,0,0},;	 //36
		{0,0,0,0,0,0,0,0,0,0,0,0,0,0},;	 //37
		cTpComp,;			//38
		lInsere,;			//39
		0,;				//40
		0,;				//41
		0,;				//42
		0,;				//43
		0,;				//44
		0,;				//45
		0,;				//46
		0,;				//47
		0,;				//48
		cRotina,;      //49
		0,;				//50
		nAliqIRF,;    	//51
		0,;				//52
		0,;				//53
		0,;				//54
		0,;				//55
		0,;            //56
		0,;            //57
		cRecPIS,;      //58
		cRecCOFI,;     //59
		cRecCSLL,;     //60
		cMoeda,;	   //61
		nTxMoeda,; 	   //62				
		Array(NMAXIV),;//63		
		cEspecie,;     //64				
		0,;            //65
		0,;              //66
		0,;		 //67
		"2",; 		 //68
		0,;				// 69 Valor do ICMS Diferido
		dDtEmiss,;		//70 Date de Emissão do Documento	
		"",;			//71 Recolhe ou não ISS
		0}				//72 Valor de Despesas não incidentes		
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa arrays de impostos variaveis                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aNfCab[NF_BASEIMP]:=Afill(aNfCab[NF_BASEIMP],0)
aNfCab[NF_VALIMP]:=Afill(aNfCab[NF_VALIMP],0)
aNfCab[NF_MINIMP]:=Afill(aNfCab[NF_MINIMP],0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o array de Referencias                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aItemRef == Nil
	MaIniRef()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o array de arredondamentos do item                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aSaveDec == Nil
	aSaveDec := Array(aItemRef:Size)
	aFill(aSaveDec,0)
EndIf
If aAuxOri == Nil
	aAuxOri := {}
EndIf

RestArea(aAreaSA1)
RestArea(aArea)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisAdd  ³ Autor ³ Edson Maricate        ³ Data ³09.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inicializa o Calculo das operacoes Fiscais por item         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array contendo o calculo de impostos do item                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisAdd(cProduto,;   	// 1-Codigo do Produto ( Obrigatorio )
	cTes,;	   	// 2-Codigo do TES ( Opcional )
	nQtd,;	   	// 3-Quantidade ( Obrigatorio )
	nPrcUnit,;   	// 4-Preco Unitario ( Obrigatorio )
	nDesconto,;  	// 5-Valor do Desconto ( Opcional )
	cNFOri,;	   	// 6-Numero da NF Original ( Devolucao/Benef )
	cSEROri,;		// 7-Serie da NF Original ( Devolucao/Benef )
	nRecOri,;		// 8-RecNo da NF Original no arq SD1/SD2
	nFrete,;		// 9-Valor do Frete do Item ( Opcional )
	nDespesa,;	// 10-Valor da Despesa do item ( Opcional )
	nSeguro,;		// 11-Valor do Seguro do item ( Opcional )
	nFretAut,;	// 12-Valor do Frete Autonomo ( Opcional )
	nValMerc,;	// 13-Valor da Mercadoria ( Obrigatorio )
	nValEmb,;		// 14-Valor da Embalagem ( Opiconal )
	nRecSB1,;		// 15-RecNo do SB1
	nRecSF4,;		// 16-RecNo do SF4
	cNItem)

Local aArea    := GetArea()
Local aAreaSB  := &(cAliasPROD+"->(GetArea())")
Local aAreaSF4 := SF4->(GetArea())
Local nItem

DEFAULT nRecSB1 := 0
DEFAULT nRecSF4 := 0
DEFAULT cNItem  := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona os registros necessarios                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAliasPROD)
If nRecSB1 <> 0 .And. cAliasPROD=="SB1"
	dbGoto(nRecSB1)
Else
	dbSetOrder(1)
	SMSeek(xFilial(cAliasPROD)+cProduto)
EndIf

aadd(aNfItem,{"",;			//1 - Grupo de Tributacao
	{},;							//2 - Array contendo as excessoes Fiscais
	0,;							//3 - Aliquota de ICMS
	{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0},;			//4 - Valores de ICMS
	0,;							//5 - Aliquota de IPI
	{0,0,0},;						//6 - Valores de IPI
	cNFOri,;          			//7 - Numero da NF Original
	cSEROri,;						//8 - Serie da NF Original
	nRecOri,;						//9 - RecNo da NF original
	nDesconto,;					//10 - Valor do desconto do item
	nFrete,;						//11 - Valor do Frete
	nDespesa,;					//12 - Valor da despesa
	nSeguro,;						//13 - Valor do seguro
	nFretAut,;					//14 - Valor do frete autonomo
	nValMerc,; 					//15 - Valor da Mercadoria
	cProduto ,;					//16 - Codigo do produto
	cTes	,;						//17 - Codigo da TES
	0 ,;							//18 - Valor Total do item
	"",;							//19 - Codigo FIscal de Operacao
	0 ,;							//20 - Valor do Funrural
	0 ,;              			//21 - Aliquota para calculo do FunRural
	.F.,;							//22 - Flag de controle para itens deletados
	MaFisRetLF() ,;				//23 - Array Contendo o demonstrativo fiscal
	{0,0,0,"",""},;				//24 - Array contendo os valores de ISS
	{0,0,0,0},;					//25 - Array contendo os valores de IR
	{0,0,0,0},;					//26 - Array contendo os valores de INSS
	0,; 							//27 - Valor da Embalagem
	{0,0,0,0,0,0,0,0,0,0,0,0,0,0},;				//28
	{0,0,0,0,0,0,0,0,0,0,0,0,0,0},;				//29
	{0,0,0,0,0,0,0,0,0,0,0,0,0,0},;				//30
	0,;							//31
	0,;							//32
	{{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""}},;	//33
	nQtd ,;						//34
	nPrcUnit,;					//35
	0  ,;							//36
	0  ,;							//37
	0  ,;							//38
	0  ,;							//39
	0,;							//40
	0,;							//41
	0,;							//42
	0,;			  			  	//43
	0,;			  				//44
	0,;			  				//45
	0,;							//46
	0,;							//47
	0,;							//48
	nRecSB1,;					//49
	nRecSF4,;					//50
	0,;							//51
	0,;							//52
	0,;							//53
	0,;							//54
	0,;							//55
	0,;							//56
	0,;							//57
	0,;							//58
	aNfCab[NF_TIPONF],;		    //59
    Iif (aNfCab[NF_OPERNF]=='S', "01", "0001"),;	//60
    0,;							//61
    0,;                    		//62
    "",;						//63
    0,;                         //64
    0,;							//65
    "",;						//66
    {0,0,0},;					//67
    {"","","","","","",0,0,0,0,0,0,0,"",0},;		//68 - Impostos por item					
	0,;							//69 - Valor do ICMS diferido
    0,;							//70 - Desconto de PIS para ZFM 
    0,;							//71 - Desconto de COFINS para ZFM
    0,;							//72 - Desconto de ICMS para ZFM
    0,;							//73 - Valor de II
    0,;							//74 - Valor de Despesas não incidentes
    0,;							//75 - Base do ICMS para UF destino
    0,;							//76 - Aliquota do ICMS para UF destino
    0,;							//77 - Percentual de FCP
    0,;							//78 - Valor do ICMS para UF destino
    .T.,;						//79 - Determina se alguma TES já foi processada
    {"","",0};					//80 - Recno do NCM
	})
If Empty(cNItem)
	If Len(aNfitem) > 1	
		aNfitem[Len(aNfitem)][IT_ITEM] := Soma1(aNfitem[Len(aNfitem)-1][IT_ITEM])
	EndIf
Else
	aNfitem[Len(aNfitem)][IT_ITEM] := cNItem
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa a TES utilizada no calculo de impostos      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MaFisTes(@cTes,nRecSF4,Len(aNfItem))

aAdd(aItemDec,{Nil,Nil})
aItemDec[Len(aItemDec)][1] := Array(aItemRef:Size)
aItemDec[Len(aItemDec)][2] := Array(aItemRef:Size)
aFill(aItemDec[Len(aItemDec)][1],0)
aFill(aItemDec[Len(aItemDec)][2],0)

nItem 	:= Len(aNfItem)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa arrays de impostos variaveis                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aNfItem[nItem][IT_BASEIMP]:=Afill(aNfItem[nItem][IT_BASEIMP],0)
aNfItem[nItem][IT_ALIQIMP]:=Afill(aNfItem[nItem][IT_ALIQIMP],0)
aNfItem[nItem][IT_VALIMP]:=Afill(aNfItem[nItem][IT_VALIMP],0)
aNfItem[nItem][IT_DESCIV]:=Afill(aNfItem[nItem][IT_DESCIV],{"","",""})

MaFisRecal("",nItem)
MaFisAtuCab()

RestArea(aAreaSB)
RestArea(aAreaSF4)
RestArea(aArea)

Return(nItem)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisAlt  ³ Autor ³ Edson Maricate        ³ Data ³09.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Altera os valores de impostos e bases do item.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisAlt(cCampo,nValor,nItem,lNoCabec)

Local nValAnt  := 0
Local aArea    := GetArea()
Local aAreaSB  := &(cAliasPROD+"->(GetArea())")
Local aAreaSF4 := SF4->(GetArea())
Local cPosCpo  := ""

DEFAULT lNoCabec := .F.
Do Case
Case Substr(cCampo,1,2) == "IT"	
	If MaFisFound("IT",nItem)
		cPosCpo := MaFisScan(cCampo)
		If _getIt(nItem, cPosCpo) <> nValor .Or. MafisForce()
			_defined(cCampo, nItem, .T.)
			If !lNocabec
				MaFisSomaIt(nItem,.F.,cCampo)
			EndIf
			cPosCpo	:= MaFisScan(cCampo)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento para os itens.                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//Aplicando proporcionalidade em campos rateados
			If cCampo = "IT_VALMERC" .And. aNfItem[nItem][IT_VALMERC] != 0 .AND. SmIsFatParc()
				aNfItem[nItem][IT_DESCONTO] := Round(aNfItem[nItem][IT_DESCONTO] * nValor / aNfItem[nItem][IT_VALMERC], 2)
				aNfItem[nItem][IT_DESPESA] := Round(aNfItem[nItem][IT_DESPESA] * nValor / aNfItem[nItem][IT_VALMERC], 2)
				aNfItem[nItem][IT_SEGURO] := Round(aNfItem[nItem][IT_SEGURO] * nValor / aNfItem[nItem][IT_VALMERC], 2)
				aNfItem[nItem][IT_FRETE] := Round(aNfItem[nItem][IT_FRETE] * nValor / aNfItem[nItem][IT_VALMERC], 2)
			EndIf
			If ValType(cPosCpo) == "A"
				aNfItem[nItem][cPosCpo[1]][cPosCpo[2]] := nValor
			Else
				aNfItem[nItem][Val(cPosCpo)] := nValor
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento especifico e diferenciado para cada campo.       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaFisRecal(cCampo,nItem)
			If !lNoCabec
				MaFisSomaIt(nItem)
				If bFisRefresh <> Nil
					Eval(bFisRefresh)
				EndIf
				If bLivroRefresh <> Nil
					Eval(bLivroRefresh)
				EndIf
			EndIf
		EndIf
	EndIf
Case Substr(cCampo,1,2) == "NF"
	If MaFisFound("NF")
		cPosCpo	:= MaFisScan(cCampo)
		If _getNF(cPosCpo) <> nValor .Or. MafisForce()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento para o cabecalho.                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ValType(cPosCpo) == "A"
				nValAnt	:= aNfCab[cPosCpo[1]][cPosCpo[2]]
				aNfCab[cPosCpo[1]][cPosCpo[2]] := nValor
			Else
				nValAnt	:= aNfCab[Val(cPosCpo)]
				aNfCab[Val(cPosCpo)] := nValor
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento especifico e diferenciado para cada campo.       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Do Case
			Case AllTrim(cCampo)$"NF_CODCLIFOR/NF_LOJA/NF_TIPONF/NF_OPERNF/NF_CLIFOR/NF_NATUREZA/NF_TPCLIFOR"
				MaFisIni()
				For nItem := 1 To Len(aNfItem)
					aNfItem[nItem, IT_EXCECAO]	:=	{}//daniel
					MaFisRecal(cCampo,nItem)
				Next nItem
				If !lNoCabec
					MaFisAtuCab()
				EndIf
			Case AllTrim(cCampo)$"NF_UFDEST/NF_UFORIGEM/NF_AUXACUM/NF_DTEMISS"
				For nItem := 1 To Len(aNfItem)
					aNfItem[nItem, IT_EXCECAO]	:=	{}//daniel					
					MaFisRecal(,nItem)
				Next nItem
				If !lNoCabec
					MaFisAtuCab()
				EndIf
			Case AllTrim(cCampo)$"NF_RECISS"
				For nItem := 1 To Len(aNfItem)
					aNfItem[nItem, IT_EXCECAO]	:=	{}//daniel					
					MaFisRecal(cCampo,nItem)
				Next nItem
				If !lNoCabec
					MaFisAtuCab()
				EndIf	
			OtherWise
				If nValAnt <> nValor .And. ValType(nValor) == "N" .And. !(AllTrim(cCampo)$"NF_MOEDA/NF_TXMOEDA/NF_FUNRURAL") .And. !'NF_MINIV'$AllTrim(cCampo) .And.!'NF_MINIMP'$AllTrim(cCampo)
					If AllTrim(cCampo)$"NF_FRETE/NF_SEGURO/NF_DESPESA/NF_DESCONTO/NF_VLR_FRT/NF_DESNTRB/NF_TARA/NF_OUTDESP"
						For nItem := 1 To Len(aNfItem)
							aFill(aItemDec[nItem][1],0)
							aFill(aItemDec[nItem][2],0)
						Next nItem
						aFill(aSaveDec,0)
					EndIf				
					MaRateio("IT"+Substr(cCampo,3,Len(cCampo)-2),nValAnt,nValor)
					Private n
					For nItem := 1 To Len(aNfItem)
						n := nItem
						MaFisRecal("IT"+Substr(cCampo,3,Len(cCampo)-2),nItem)
					Next nItem
					If !lNoCabec
						MaFisAtuCab()
					EndIf
				EndIf
			EndCase
		EndIf
	EndIf
Case Substr(cCampo,1,3) == "IMP"
	nValAnt	:= aNfCab[NF_IMPOSTOS][nItem][MaFisScan(Substr(AllTrim(cCampo),1,Len(cCampo)-3))]
	MaFisRatRes("IT"+Substr(cCampo,4,Len(cCampo)-3),nValor,nValAnt,aNfCab[NF_IMPOSTOS][nItem][IMP_ALIQ],'IT_ALIQ'+aNfCab[NF_IMPOSTOS][nItem][IMP_NOME])
	For nItem := 1 to Len(aNfItem)
		MaFisRecal("IT"+Substr(cCampo,4,Len(cCampo)-3),nItem)
	Next nItem
	If !lNoCabec
		MaFisAtuCab()
	EndIf
EndCase
RestArea(aAreaSB)
RestArea(aAreaSF4)
RestArea(aArea)
Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisLoad ³ Autor ³ Edson Maricate        ³ Data ³09.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega os valores de impostos de bases e item.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisLoad(cCampo,nValor,nItem)
Local nValAnt
Local cPosCpo  := MaFisScan(cCampo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Altera o valor do campo no Array aNfCab ou aNfItem          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Substr(cCampo,1,2) == "IT"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamento para os itens.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ValType(cPosCpo) == "A"
		aNfItem[nItem][cPosCpo[1]][cPosCpo[2]] := nValor
	Else
		aNfItem[nItem][Val(cPosCpo)] := nValor
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamento para o cabecalho.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ValType(cPosCpo) == "A"
		nValAnt	:= aNfCab[cPosCpo[1]][cPosCpo[2]]
		aNfCab[cPosCpo[1]][cPosCpo[2]] := nValor
	Else
		nValAnt	:= aNfCab[Val(cPosCpo)]
		aNfCab[Val(cPosCpo)] := nValor
	EndIf
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisWrite³ Autor ³ Edson Maricate        ³ Data ³10.01.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica arredondamentos para iniciar a gravacao.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisWrite(nOpc,cArea,nItem)

Local aAcDif 	:= Array(aItemRef:Size)
Local aNotasOri := {}
Local nX
Local nY := 0
Local nLf := 0

aFill(aAcDif,0)
Do Case
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a gravacao dos campos de impostos.                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case nOpc == 2
	For nX := 1 to Len(aNfCab[NF_RELIMP])
		If (ValType(nItem) == "U" .Or. !aNfItem[nItem][IT_DELETED]) .And. aNfCab[NF_RELIMP][nX][1] == cArea
			dbSelectArea(cArea)
			FieldPut(FieldPos(aNfCab[NF_RELIMP][nX][2]),MaFisRet(nItem,aNfCab[NF_RELIMP][nX][3]))
		EndIf
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a gravacao e fetua a correcao dos arredondamentos.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
OtherWise
	aNfCab[NF_LIVRO]	:= {}
	For nX := 1 to Len(aNfItem)
		If !aNfItem[nX][IT_DELETED]
			For nY := 1 to aItemRef:Size
				If aItemRef:aValues[nY][4]
					If ValType(aItemRef:aValues[nY][2]) == "A"
						nAcDif := aAcDif[nY]
						nValor := aNfItem[nX][aItemRef:aValues[nY][2][1]][aItemRef:aValues[nY][2][2]]
						If nValor > 0
							aNfItem[nX][aItemRef:aValues[nY][2][1]][aItemRef:aValues[nY][2][2]] := NoRound(nValor,2,@nAcDif,10)
							aAcDif[nY] := nAcDif
							If NoRound(aAcDif[nY],2) >= 0.01
								aNfItem[nX][aItemRef:aValues[nY][2][1]][aItemRef:aValues[nY][2][2]] += 0.01
								aAcDif[nY] -= 0.01
							EndIf
						EndIf
					Else
						nAcDif := aAcDif[nY]
						nValor := aNfItem[nX][Val(aItemRef:aValues[nY][2])]
						If nValor > 0
							aNfItem[nX][Val(aItemRef:aValues[nY][2])] := NoRound(nValor,2,@nAcDif,10)
							aAcDif[nY] := nAcDif
							If NoRound(aAcDif[nY],2) >= 0.01
								aNfItem[nX][Val(aItemRef:aValues[nY][2])] += 0.01
								aAcDif[nY] -= 0.01
							EndIf
						EndIf
					EndIf
				EndIf
			Next
			MaFisLFToLivro(nX,@aNotasOri)
		EndIf
	Next
	For nX := 1 to Len(aNfCab)
		If ValType(aNfCab[nX]) == "N"
			aNfCab[nX] := NoRound(aNfCab[nX],2,,10)
		EndIf
	Next
	For nLf := 1 to Len(aNfCab[NF_LIVRO])
		For nY	:= 1 to Len(aNfCab[NF_LIVRO][nLf])
			//If !AllTrim(StrZero(nY,2))$"01#02#12#15#16#18#20#23#24"
			If !AllTrim(StrZero(nY,2))$"01#02#12#15#16#18#20#23#24#31#32#33#35#36#42#43#44#45#46#47#48#51#52#53#58#61#71"
				aNfCab[NF_LIVRO][nLF][nY] := NoRound(aNfCab[NF_LIVRO][nLF][nY],2,,10)
			EndIf
		Next
	Next
EndCase

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaExcecao ³ Autor ³Eduardo/Edson          ³ Data ³09.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calculo das Excecoes fiscais                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: Array da EXCECAO Fiscal                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaExcecao(nItem)

Local aArea	   := GetArea()
Local aAreaSF7 := SF7->(GetArea())
Local aExcecao := {}
Local cGRTrib  := ""
Local nScan    := 0
Local cUfOriDes:=""
	Local cOper		:= ""

// Estrutura do Array aExcecao
// [01] - Aliq. de ICMS Interna
// [02] - Aliq. de ICMS Externa
// [03] - Margem de Lucro Presumida
// [04] - Grupo de Tributacao
// [05] - "S"
// [06] - Aliq. de ICMS Destino
// [07] - Refere-se ao ISS "S/N"
// [08] - Valor do Solidario de Pauta
// [09] - Valor do IPI de Pauta
// [10] - Valor do PIS
// [11] - Valor Cofins
// [12] - Aliquota do PIS
// [13] - Aliquota do Cofins                           
// [14] - Reducao da base de calculo do ICMS 
// [15] - Reducao da base de calculo do IPI 
// [16] - Icms Pauta
// [17] - Aliquota de IPI
// [18] - Reducao da base de calculo do PIS
// [19] - Reducao da base de calculo da COFINS
// [20] - Pauta Produto "S/N"

If Empty( cGrTrib := MaFisRet( nItem, "IT_GRPTRIB" ) ) 
	cGrTrib := PadR(SmProdField("GRTRIB"),Len(SF7->F7_GRTRIB))
EndIf 	

If ( !Empty(cGRTrib) )
	nScan := aScan(aNfItem,{|x| !Empty(x[IT_EXCECAO]) .AND. x[IT_EXCECAO,4]==cGRTrib })
	If ( nScan == 0 )
		dbSelectArea("SF7")
		dbSetOrder(1)
		MsSeek(xFilial("SF7")+cGRTrib+aNFCab[NF_GRPCLI])

		cOper := aNfCab[NF_OPERNF]
	
		While ( !Eof() .AND.SF7->F7_FILIAL == xFilial("SF7") .AND.;
				SF7->F7_GRTRIB == cGRTrib .AND. ;
				SF7->F7_GRPCLI == aNFCab[NF_GRPCLI] )

				// Nota Fiscal de Entrada ou Nota Fiscal de Saída por Devolução
				If SF7->(FieldPos("F7_UFBUSCA")) > 0 .And. (cOper == "E" .Or. (cOper == "S" .And. aNFCab[NF_TIPONF] == "D"))
					
				//"1" = Destino ; "2" = Origem
				cUfOriDes := IIf(SF7->F7_UFBUSCA == "1",aNFCab[NF_UFDEST],aNFCab[NF_UFORIGEM])

			Else
				
				cUfOriDes := aNFCab[NF_UFORIGEM]
					
			EndIf
			
			/*If aNFCab[NF_TIPONF] == "D" .AND.;
					( aNFCab[NF_UFORIGEM] == SF7->F7_EST .OR. AllTrim(SF7->F7_EST) == "") .AND. ;
					(aNfCab[NF_TPCLIFOR] == SF7->F7_TIPOCLI .OR. AllTrim(SF7->F7_TIPOCLI) == "")*/
					
			If aNFCab[NF_TIPONF] == "D" .AND.;
					( cUfOriDes == SF7->F7_EST .OR. SF7->F7_EST == "") .AND. ;
					(aNfCab[NF_TPCLIFOR] == SF7->F7_TIPOCLI .OR. SF7->F7_TIPOCLI == "")		  
				aadd(aExcecao,SF7->F7_ALIQINT)
				aadd(aExcecao,SF7->F7_ALIQEXT)
				aadd(aExcecao,SF7->F7_MARGEM)
				aadd(aExcecao,SF7->F7_GRTRIB)
				aadd(aExcecao,"S")
				aadd(aExcecao,SF7->F7_ALIQDST)
				aadd(aExcecao,SF7->F7_ISS)
				If cPaisLoc == "BRA"
					aadd(aExcecao,SF7->F7_VLR_ICM)
					aadd(aExcecao,SF7->F7_VLR_IPI)
					aadd(aExcecao,SF7->F7_VLR_PIS)
					aadd(aExcecao,SF7->F7_VLR_COF)				
					aadd(aExcecao,SF7->F7_ALIQPIS)
					aadd(aExcecao,SF7->F7_ALIQCOF)				
					aadd(aExcecao,SF7->F7_BASEICM)
					aadd(aExcecao,SF7->F7_BASEIPI)
					aadd(aExcecao,SF7->F7_VLRICMP)						
					aadd(aExcecao,SF7->F7_ALIQIPI)
					aadd(aExcecao,SF7->F7_REDPIS)
					aadd(aExcecao,SF7->F7_REDCOF)
					aadd(aExcecao,SF7->F7_ICMPAUT)
				Else
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)					
				EndIf
			Else
			
			    If SF7->(FieldPos("F7_UFBUSCA")) > 0 .AND. aNfCab[NF_OPERNF] == "E"
					cUfOriDes := IIf(SF7->F7_UFBUSCA == "2",aNFCab[NF_UFORIGEM],aNFCab[NF_UFDEST])
				Else
					cUfOriDes := aNFCab[NF_UFDEST]
				EndIf
				/*If aNFCab[NF_TIPONF] != "D" .And.;
						( aNFCab[NF_UFDEST] == SF7->F7_EST .OR. AllTrim(SF7->F7_EST) == "") .AND. ;
						(aNfCab[NF_TPCLIFOR] == AllTrim(SF7->F7_TIPOCLI) .OR. AllTrim(SF7->F7_TIPOCLI) == "")*/
				If aNFCab[NF_TIPONF] != "D" .And.;
						( cUfOriDes == SF7->F7_EST .OR. SF7->F7_EST == "") .AND. ;
						(aNfCab[NF_TPCLIFOR] == SF7->F7_TIPOCLI .OR. SF7->F7_TIPOCLI == "")			
					aadd(aExcecao,SF7->F7_ALIQINT)
					aadd(aExcecao,SF7->F7_ALIQEXT)
					aadd(aExcecao,SF7->F7_MARGEM)
					aadd(aExcecao,SF7->F7_GRTRIB)
					aadd(aExcecao,"S")
					aadd(aExcecao,SF7->F7_ALIQDST)
					aadd(aExcecao,SF7->F7_ISS)
					If cPaisLoc == "BRA"
						aadd(aExcecao,SF7->F7_VLR_ICM)
						aadd(aExcecao,SF7->F7_VLR_IPI)
						aadd(aExcecao,SF7->F7_VLR_PIS)
						aadd(aExcecao,SF7->F7_VLR_COF)				
						aadd(aExcecao,SF7->F7_ALIQPIS)
						aadd(aExcecao,SF7->F7_ALIQCOF)				
						aadd(aExcecao,SF7->F7_BASEICM)
						aadd(aExcecao,SF7->F7_BASEIPI)
						aadd(aExcecao,SF7->F7_VLRICMP)						
						aadd(aExcecao,SF7->F7_ALIQIPI)
						aadd(aExcecao,SF7->F7_REDPIS)
						aadd(aExcecao,SF7->F7_REDCOF)
						aadd(aExcecao,SF7->F7_ICMPAUT)						
					Else
						aadd(aExcecao,0)
						aadd(aExcecao,0)
						aadd(aExcecao,0)
						aadd(aExcecao,0)
						aadd(aExcecao,0)
						aadd(aExcecao,0)
						aadd(aExcecao,0)
						aadd(aExcecao,0)
						aadd(aExcecao,0)
						aadd(aExcecao,0)
						aadd(aExcecao,0)
						aadd(aExcecao,0)						
						aadd(aExcecao,0)
					EndIf
					Exit
				EndIf
			EndIf
			dbSelectArea("SF7")
			dbSkip()
		End
	Else
		aExcecao := aNfItem[nScan][IT_EXCECAO]
	EndIf
EndIf
aNfItem[nItem][IT_EXCECAO] := aExcecao

RestArea(aAreaSF7)
RestArea(aArea)
	
Return(aExcecao)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MaFisTes ³ Autor ³  Edson Maricate       ³ Data ³03.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializa o codigo da TES utilizada no item.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do TES                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisTes(cTes,nRecSF4,nx)

Local aArea		:= GetArea()           
Local aTmp	    :=	{}
Local nSeq		:= 0
Local nI 	    :=	0                       
Local cDummy	:=	'z'
Local lTotal	:=	.F.
Local cFilCod   := ""
Local nPos

DEFAULT cTes 	:= ""
DEFAULT nRecSF4 := 0

If cTes == Nil .Or. Empty(cTes)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona os registros necessarios                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAliasPROD)
	If aNfItem[nX][IT_RECNOSB1] <> 0 .And. cAliasPROD=="SB1"
		dbGoto(aNfItem[nX][IT_RECNOSB1])
	Else
		dbSetOrder(1)
		SMSeek(xFilial(cAliasPROD)+aNfItem[nX][IT_PRODUTO])
	EndIf
	If aNfCab[NF_OPERNF] == "E"
		If !Empty(SmProdField("TE"))
			cTes := SmProdField("TE")
			aNfItem[nX][IT_TES] := cTes
		EndIf
	Else
		If !Empty(SmProdField("TS"))
			cTes := SmProdField("TS")
			aNfItem[nX][IT_TES] := cTes	
		EndIf
	EndIf
EndIf

If Empty(aTes) .Or. cTes <> aTes[TS_CODIGO]
	If aTesCache == nil
		aTesCache := {}
	ElseIf !MaFisFound("NF")
		FWFreeObj(aTesCache) //Para garantir que não ficou sujeira de outras execuções
	EndIf
	nPos := aScan(aTesCache, {|a| a[1] == cTes})
	If nPos > 0 .AND. !(lCanSum)
		aTes := aTesCache[nPos]
	Else
		If Empty(aTes)
			aTes := Array(TS_LEN)
		EndIf
		aTes[TS_SFC]		:= {}
		dbSelectArea("SF4")
		If nRecSF4 == 0
			dbSetOrder(1)
			SMSeek(xFilial("SF4")+cTes)
		Else
			dbGoto(nRecSF4)
		EndIf
		If Empty(cTes)
			aTes[TS_CODIGO] 	:= CriaVar("SF4","F4_COD")
			aTes[TS_TIPO]		:= aNfCab[NF_OPERNF]
			aTes[TS_ICM]		:= "N"
			aTes[TS_IPI]		:= "N"
			aTes[TS_CREDICM]	:= "S"
			aTes[TS_CREDIPI]	:= "N"
			aTes[TS_DUPLIC]	:= "S"
			aTes[TS_ESTOQUE]	:= "S"
			aTes[TS_TEXTO]		:= ""
			aTes[TS_BASEICM]	:= 0
			aTes[TS_BASEIPI]	:= 0
			aTes[TS_PODER3]		:= "N"
			aTes[TS_LFICM]		:= "1"
			aTes[TS_LFIPI]		:= "1"
			aTes[TS_DESTACA]	:= "N"
			aTes[TS_INCIDE]		:= "N"
			aTes[TS_COMPL]		:= "N"
			aTes[TS_IPIFRET]	:= "N"
			aTes[TS_ISS]		:= " "
			aTes[TS_LFISS]		:= "1"
			aTes[TS_NRLIVRO]	:= " "
			aTes[TS_UPRC]		:= " "
			aTes[TS_CONSUMO]	:= " "
			aTes[TS_FORMULA]	:= " "
			aTes[TS_AGREG]		:= " "
			aTes[TS_INCSOL]		:= " "
			aTes[TS_CIAP]		:= " "
			aTes[TS_DESPIPI]	:= " "
			aTes[TS_LIVRO]		:= " "
			aTes[TS_ATUTEC]		:= " "
			aTes[TS_ATUATF]		:= " "
			aTes[TS_TPIPI]		:= "B"
			aTes[TS_STDESC]		:= " "
			If aNfCab[NF_OPERNF] == "E"
				aTes[TS_CF]			:= "   "
			Else
				aTes[TS_CF]			:= "   "
			EndIf
			aTes[TS_LIVRO]		:= ""
			aTes[TS_DESPICM]	:= "1"
			aTes[TS_BSICMST]	:= 0
			aTes[TS_BASEISS]	:= 0
			aTes[TS_IPILICM]    := "2"
			aTes[TS_ICMSDIF]    := "2"
			aTES[TS_PISCRED]    := "3"
			aTES[TS_PISCOF]     := "4"
			aTes[TS_BASEPIS]    := 0
			aTes[TS_BASECOF]    := 0
			aTes[TS_INPISCO]	:= "N"
			aTes[TS_RETISS]	    := "N"
			aTes[TS_FRETICM]    := "N"
			aTes[TS_CALIRR]		:= "N"
			aTes[TS_CALINS]	    := "N"
			aTes[TS_CALCSL]	    := "N"		
			aTes[TS_CONTSOC]	:= "N"				
			aTes[TS_RETCSOC]	:= "N"						
			aTes[TS_ISSST]	    := ""
			aTes[TS_DESCOND]	:= "2"				
			aTes[TS_ICMSTMT]   := "1"
			aTes[TS_IPIPC]		:= "1"
			aTes[TS_PICMDIF]	:= 0
			aTes[TS_SITTRIB]	:= "  "
			aTes[TS_SOMAIPI]	:= "  "
			aTes[TS_COFDSZF]	:= .F.
			aTes[TS_PISDSZF]	:= .F.
			aTes[TS_ICMDSZF]	:= .F.
			aTes[TS_INTBSIC]	:= "0"
			aTes[TS_NFCRED]		:= " "
			aTes[TS_IPIIMP]		:= " "
			aTes[TS_ICMSIMP]	:= " "
			aTes[TS_PSCFST]		:= " "
			aTes[TS_STIMP]		:= " "
			aTes[TS_AGBSST]		:= " "
			aTes[TS_IITOT]		:= "N"
			aTes[TS_ALIQICM]		:= 0
			aTes[TS_STINT]		:= " "
			aTes[TS_SUFBSST]     := " "
			aTes[TS_IPIBSIR]		:= " "
		Else
			aTes[TS_CODIGO] 	:= SF4->F4_COD
			aTes[TS_TIPO]		:= SmTSTipo() //SF4->F4_TIPO
			aTes[TS_ICM]		:= IIf( cPaisLoc=="BRA",If(SF4->F4_ICM=="1","S","N"),"N")
			aTes[TS_IPI]		:= IIf( cPaisLoc=="BRA",If(SF4->F4_IPI=="1","S","N"),"N")
			aTes[TS_CREDICM]	:= If(SF4->F4_CREDICM=="1","S","N")
			aTes[TS_CREDIPI]	:= If(SF4->F4_CREDIPI=="1","S","N")
			aTes[TS_DUPLIC]	    := If(SF4->F4_DUPLIC=="1","S","N")
			aTes[TS_ESTOQUE]	:= If(SF4->F4_ESTOQUE=="1","S","N")
			aTes[TS_CF]			:= SmTSCFOP()//SF4->F4_CF
			aTes[TS_TEXTO]		:= ""
			aTes[TS_BASEICM]	:= SF4->F4_BASEICM
			aTes[TS_BASEIPI]	:= SF4->F4_BASEIPI
			aTes[TS_PODER3]	    := "N" //SF4->F4_PODER3
			aTes[TS_LFICM]		:= If( Empty( SF4->( FieldPos( "F4_LFICM" ) ) ), "1", SF4->F4_LFICM )
			aTes[TS_LFIPI]		:= If( Empty( SF4->( FieldPos( "F4_LFIPI" ) ) ), "1", SF4->F4_LFIPI ) 
			aTes[TS_DESTACA]	:= "N" // SF4->F4_DESTACA
			aTes[TS_INCIDE]	    := If(SF4->F4_INCIDE=="1","S","N")
			aTes[TS_COMPL]		:= If(SF4->F4_COMPL=="1","S","N")
			aTes[TS_IPIFRET]	:= If(SF4->F4_IPIFRET=="1","S","N")
			aTes[TS_ISS]		:= If(SF4->F4_ISS=="1","S","N")
			aTes[TS_LFISS]		:= If( Empty( SF4->( FieldPos( "F4_LFISS" ) ) ), "1", SF4->F4_LFISS ) 
			aTes[TS_NRLIVRO]	:= " "
			aTes[TS_UPRC]		:= " "
			aTes[TS_CONSUMO]	:= SF4->F4_CONSUMO
			aTes[TS_FORMULA]	:= " "
			aTes[TS_AGREG]		:= SF4->F4_AGREG
			If SF4->F4_INCSOL == "1"
				aTes[TS_INCSOL] := "S"
			ElseIf SF4->F4_INCSOL == "2"
				aTes[TS_INCSOL]	:= "N"
			ElseIf SF4->F4_INCSOL == "3"
				aTes[TS_INCSOL] := "A"
			ElseIf SF4->F4_INCSOL   == "4"
				aTes[TS_INCSOL] := "D"
			ElseIf SF4->F4_INCSOL == "5"
				aTes[TS_INCSOL] := "C"
			EndIf
			aTes[TS_CIAP]		:= "N"
			aTes[TS_DESPIPI]	:= If(SF4->F4_DESPIPI=="1","S","N")
			aTes[TS_LIVRO]		:= " "
			aTes[TS_ATUTEC]		:= "N"
			aTes[TS_ATUATF]		:= "N"
			aTes[TS_TPIPI]		:= SF4->F4_TPIPI
			aTes[TS_LIVRO]		:= ""
			aTes[TS_STDESC]		:= SF4->F4_STDESC
			aTes[TS_DESPICM]	:= SF4->F4_DESPICM
			aTes[TS_BSICMST]	:= SF4->F4_BSICMST
			aTes[TS_BASEISS]	:= SF4->F4_BASEISS
			aTes[TS_IPILICM]    := "2"
			aTes[TS_ICMSDIF]    := SF4->F4_ICMSDIF
			aTES[TS_PICMDIF]  	:= IIF(SF4->(FieldPos("F4_PICMDIF"))>0,SF4->F4_PICMDIF,0)	
			aTES[TS_PISCRED]    := SF4->F4_PISCRED
			aTES[TS_PISCOF]     := SF4->F4_PISCOF
			aTes[TS_BASEPIS]    := SF4->F4_BASEPIS
			aTes[TS_BASECOF]    := SF4->F4_BASECOF
			aTes[TS_SITTRIB]	:= SF4->F4_SITTRIB
			//Manter comportamento padrão de SOMAIPI como SIM para que operação antiga continue fucionando sem mudanças na TES
			aTes[TS_SOMAIPI]	:= If(SF4->F4_SOMAIPI=="2","N","S")
			aTes[TS_COFDSZF]	:= If(SF4->F4_COFDSZF=="1",.T.,.F.)
			aTes[TS_PISDSZF]	:= If(SF4->F4_PISDSZF=="1",.T.,.F.)
			aTes[TS_ICMDSZF]	:= If(SF4->F4_ICMDSZF=="2",.F.,.T.)
			aTes[TS_INTBSIC]    := SF4->F4_INTBSIC
			aTes[TS_INPISCO]  	:= If(SF4->F4_INPISCO=="1","S","N")
			aTes[TS_RETISS]  	:= If(SF4->F4_RETISS=="1","S","N")
			aTes[TS_FRETICM]    := If(SF4->F4_FRETICM=="1","S","N")
			aTes[TS_RETPIS]  	:= If(SF4->F4_RETPIS=="1","S","N")
			aTes[TS_RETCOF]  	:= If(SF4->F4_RETCOF=="1","S","N")
			aTes[TS_RETIRR]  	:= If(SF4->F4_RETIRR=="1","S","N")
			aTes[TS_RETINS]  	:= If(SF4->F4_RETINS=="1","S","N")
			aTes[TS_RETCSL]  	:= If(SF4->F4_RETCSL=="1","S","N")
			aTes[TS_CALIRR]		:= If(SF4->F4_CALCIRR=="1","S","N")
			aTes[TS_CALINS]	    := If(SF4->F4_CALCINS=="1","S","N")
			aTes[TS_CALCSL]	    := If(SF4->F4_CALCCSL=="1","S","N")
			aTes[TS_CONTSOC]	:= If(SF4->F4_CONTSOC=="1","S","N")
			aTes[TS_RETCSOC]	:= If(SF4->F4_RETCSOC=="1","S","N")
			If SF4->( FieldPos("F4_ISSST") ) > 0
				aTes[TS_ISSST]	:= SF4->F4_ISSST
			EndIf
			aTes[TS_DESCOND]	:= IF(SF4->(FieldPos("F4_DESCOND"))>0,SF4->F4_DESCOND,"2")
			aTes[TS_CSOSN]      := IF(SF4->(FieldPos("F4_CSOSN"))>0,SF4->F4_CSOSN,"")    
			aTes[TS_ICMSTMT] 	:= IIF(SF4->(FieldPos("F4_ICMSTMT"))>0 .And. !Empty(SF4->F4_ICMSTMT),SF4->F4_ICMSTMT,"1")
			aTes[TS_IPIPC]     	:= IIF (SF4->(FieldPos ("F4_IPIPC"))>0, SF4->F4_IPIPC, " ")	
			aTes[TS_NFCRED]     := SF4->F4_NFCRED
			aTes[TS_IPIIMP]     := SF4->F4_IPIIMP
			aTes[TS_ICMSIMP]	:= SF4->F4_ICMSIMP
			aTes[TS_PSCFST]		:= SF4->F4_PSCFST
			aTes[TS_STIMP]		:= SF4->F4_STIMP
			aTes[TS_AGBSST]		:= SF4->F4_AGBSST
			aTes[TS_IITOT]		:= If(SF4->F4_IITOT=="1","S","N")
			aTes[TS_ALIQICM]		:= SF4->F4_ALIQICM
			aTes[TS_STINT]		:= SF4->F4_STINT
			aTes[TS_SUFBSST]     := SF4->F4_SUFBSST
			aTes[TS_IPIBSIR]		:= SF4->F4_IPIBSIR
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicializa os impostos variaveis                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If cPaisLoc != "BRA" .And. SMSeek(xFilial()+SF4->F4_COD)
				cFilCod := xFilial("SFC")
				
				dbSelectArea("SFC")
				dbSetOrder(1)
				SMSeek(cFilCod+SF4->F4_COD)
						
				While !Eof() .And. SF4->F4_FILIAL == cFilCod .And. SF4->F4_COD == SFC->FC_COD
					SFB->(dbSetOrder(1))
					SFB->(SMSeek(xFilial("SFB")+SFC->FC_IMPOSTO))
					aAdd(aTes[TS_SFC],Array(12))
					nSeq := Len(aTes[TS_SFC])
					aTes[TS_SFC][nSeq][SFC_SEQ]			:= SFC->FC_ITEM
					aTes[TS_SFC][nSeq][SFC_IMPOSTO]		:= SFC->FC_IMPOSTO
					aTes[TS_SFC][nSeq][SFC_INCDUPL]		:= SFC->FC_INCDUPL
					aTes[TS_SFC][nSeq][SFC_INCNOTA]		:= SFC->FC_INCNOTA
					aTes[TS_SFC][nSeq][SFC_INCIMP]		:= SFC->FC_INCIMP
					aTes[TS_SFC][nSeq][SFC_BASE]		:= SFC->FC_BASE
					aTes[TS_SFC][nSeq][SFB_DESCR]		:= SFB->FB_DESCR
					aTes[TS_SFC][nSeq][SFB_CPOIMP]		:= SFB->FB_CPOIMP
					aTes[TS_SFC][nSeq][SFB_FORMENT]		:= SFB->FB_FORMENT
					aTes[TS_SFC][nSeq][SFB_FORMSAI]		:= SFB->FB_FORMSAI
					aTes[TS_SFC][nSeq][SFC_CALCULO]		:= SFC->FC_CALCULO								
					If aTes[TS_SFC][nSeq][SFC_CALCULO]=="T"
					   lTotal	:=	.T.
					Endif	
					
					dbSkip()
				End
				If cPaisLoc == "ARG" .And. lTotal
				   aSort(aTmp)
				   For nI:= 1 To Len(aTmp)
				      If aTmp[nI] <> nI
					     cDummy	:=	Str(nI,1)
						 Exit
				      Endif	
				   Next nI
				   If cDummy <> 'z' 
				      aSize(aTes[TS_SFC],Len(aTes[TS_SFC])+1)
					  aIns(aTes[TS_SFC],1)
					  aTes[TS_SFC][1]	:=	aClone(aTes[TS_SFC][2])
					  aTes[TS_SFC][1][SFC_SEQ]			:= '00'
					  aTes[TS_SFC][1][SFC_IMPOSTO]		:= 'DUM'
					  aTes[TS_SFC][1][SFC_CALCULO]		:= 'T'
					  aTes[TS_SFC][1][SFB_DESCR]		:= "Dummy"
					  aTes[TS_SFC][1][SFB_CPOIMP]		:= cDummy				  
				      aTes[TS_SFC][1][SFB_FORMENT]		:= "MaFisZero"
					  aTes[TS_SFC][1][SFB_FORMSAI]		:= "MaFisZero"
					  MaFisZero() //PAra evitar erro de compilacao
				   Endif
				Endif			
			Else
				aTes[TS_SFC] := {}
			EndIf
		EndIf
		aAdd(aTesCache, aClone(aTes))
	EndIf
EndIf

cTes := aTes[TS_CODIGO]

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaAliqICM ³ Autor ³Eduardo/Edson          ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calculo da Aliquota para operacoes de ICMS                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Aliquota de ICMS                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaAliqIcms(nItem)
Local nAliquota
Local nAliqDest

If _defined("IT_ALIQICM", nItem)
	Return
EndIf

nAliquota := If ( SmProdField("PICM") == 0 , MV_ICMPAD ,  SmProdField("PICM") )
nAliqDest := EstIcmAli(MV_ESTICM, aNFCab[NF_UFDEST], .F.)

If aTes[TS_ICM] $ "S|N" .Or. aTes[TS_AGBSST] == "1"
	Do Case
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a nota fiscal eh de Conhecimento de Frete       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case aNfCab[NF_TPCOMP] == "F"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o Parametro MV_FRETEST que contem as Aliq. de ICMS/Frete ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(MV_FRETEST)
			If aNfCab[NF_UFDEST]$MV_NORTE.And.!(aNfCab[NF_UFORIGEM]$MV_NORTE)
				nAliquota := 7
			Else
				nALiquota := 12 // Aliquota de Frete Fixa em 12%
			EndIf
		Else
			nAliquota := Val(Substr(MV_FRETEST,(AT(aNfCab[NF_UFORIGEM],MV_FRETEST)+2),2))
			nAliquota := IIf(nAliquota>0,NoRound(nAliquota,2),12)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a nota fiscal eh de Servicos                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case ( aTes[TS_ISS] =="S" )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula a aliquota do ISS                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nAliquota := If ( SmProdField("ALIQISS") == 0 , MV_ALIQISS , SmProdField("ALIQISS") )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica as Excecoes fiscais                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( !Empty(aNFitem[nItem][IT_EXCECAO]) )
			If ( aNFCab[NF_UFORIGEM]==aNFCab[NF_UFDEST])
				If (aNfItem[nItem][IT_EXCECAO][1] > 0)
					nAliquota := aNfItem[nItem][IT_EXCECAO][1] //Aliquota Interna
				EndIf
			Else
				If aNfItem[nItem][IT_EXCECAO][2] > 0
					nAliquota := aNfItem[nItem][IT_EXCECAO][2] //Aliquota Externa
				EndIf
			EndIf
		EndIf
	Case ( aTes[TS_PODER3] =="D" )  //Devolucao de Poder de Terceiros
		If !Empty(aNFItem[nItem][IT_RECORI])
			If aNFCab[NF_OPERNF] == "E"
				dbSelectArea("SD2")
				dbGoto( aNFItem[nItem][IT_RECORI] )
				nAliquota  := SD2->D2_PICM
			Else
				dbSelectArea("SD1")
				dbGoto( aNFItem[nItem][IT_RECORI] )
				nAliquota  := SD1->D1_PICM
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nas devolucoes sempre pega a aliquota da NF original.       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case ( aNFCab[NF_TIPONF] == "D" )
		If !Empty(aNFItem[nItem][IT_RECORI])
			If aNFCab[NF_TIPONF] == "D"
				If ( aNFCab[NF_CLIFOR] == "C" )
					dbSelectArea("SD2")
					dbGoto( aNFItem[nItem][IT_RECORI] )
					nAliquota  := SD2->D2_PICM
				Else
					dbSelectArea("SD1")
					dbGoto( aNFItem[nItem][IT_RECORI] )
					nAliquota  := SD1->D1_PICM
				EndIf
			Else
				If ( aNFCab[NF_CLIFOR] == "C" )
					dbSelectArea("SD1")
					dbGoto( aNFItem[nItem][IT_RECORI] )
					nAliquota  := SD1->D1_PICM
				Else
					dbSelectArea("SD2")
					dbGoto( aNFItem[nItem][IT_RECORI] )
					nAliquota  := SD2->D2_PICM
				EndIf
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a nota fiscal eh de ICMS                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento para Exportacao                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case aNFCab[NF_TPCLIFOR] == "5" .And. aNFCab[NF_OPERNF] == "S"
		If ( aNFCab[NF_CLIFOR]=="C" )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Calculo da Aliquota de ICMS para Exportacao                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nAliquota := 13
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica as Excecoes fiscais                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( !Empty(aNFitem[nItem][IT_EXCECAO]) .And. aNFItem[nItem][IT_EXCECAO][1]>0)
				nAliquota := aNFItem[nItem][IT_EXCECAO][1] //Aliquota Interna
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento para Nao Inscritos e Consumidores Finais         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	Case ( aNFCab[NF_LINSCR] .And. aNFCab[NF_TPCLIFOR]=="1" .And. aNFCab[NF_CLIFOR]=="C")
		nAliquota := IIf(!Empty(SmProdField("PICM")),SmProdField("PICM"),Iif(aTes[TS_ICM] <> "N", MaAliqOrig(nItem), SmAliqIcmCF(nItem)))

		If aNFCab[NF_UFORIGEM] <> aNFCab[NF_UFDEST]
			If ( aNFCab[NF_TIPONF] <> "D" )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calculo da Aliquota de ICMS                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ( aNFCab[NF_UFORIGEM] $ MV_NORTE )
					nAliquota := 12 //MV_ICMTRF
				Else
					nAliquota := IIf( aNFCab[NF_UFDEST] $ MV_NORTE , 7 , 12 ) //MV_ICMTRF
				EndIf
				
				// Abaixo tratamento solicitado pela Norma Técnica da NFe 05/2012 e Resolução do Senado Federal 13/2012.
				If 	!("EX" $ aNFCab[NF_UFORIGEM]+","+aNFCab[NF_UFDEST]) .And. ;
					nAliquota > 4 .And. ;
					!IsConsumo() .And. ;
					IIf( Empty(aNfCab[NF_DTEMISS]), Year(dDataBase), Year(aNfCab[NF_DTEMISS]) ) >= 2013	.And.;
					SmProdField("ORIGEM")$"1/2/3/8"			.And.;
					aTes[TS_SITTRIB]$"00/10/20/70/90"				
					//				
					nAliquota := 4
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica as Excecoes fiscais                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ( !Empty(aNFItem[nItem][IT_EXCECAO]) )
					If ( aNFItem[nItem][IT_EXCECAO][2] ) <> 0
						nAliquota :=  aNFItem[nItem][IT_EXCECAO][2]   //Aliq. de ICMS Externa
					EndIf
				EndIf
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calculo da Aliquota de ICMS                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ( aNFCab[NF_UFORIGEM] $ MV_NORTE )
					nAliquota := IIf( aNFCab[NF_UFORIGEM] $ MV_NORTE , 12 , 7 ) //MV_ICMTRF
				Else
					nAliquota := 12 //MV_ICMTRF
				Endif
			EndIf
		EndIf		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica as Excecoes fiscais                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( !Empty(aNFItem[nItem][IT_EXCECAO]) )
			If ( aNFCab[NF_UFORIGEM] == aNFCab[NF_UFDEST] )
				If ( aNFItem[nItem][IT_EXCECAO][1] ) <> 0
					nAliquota := aNFItem[nItem][IT_EXCECAO][1]  //Aliq. de ICMS Interna
				EndIf
			Else
				If ( !aNFCab[NF_LINSCR] )
					If (aNFItem[nItem][IT_EXCECAO][2] > 0)
						nAliquota :=  aNFItem[nItem][IT_EXCECAO][2]   //Aliq. de ICMS Externa
					EndIf
				Else
					If (aNFItem[nItem][IT_EXCECAO][2] > 0)
						nAliquota :=  aNFItem[nItem][IT_EXCECAO][1]   //Aliq. de ICMS Interna
					EndIf
				EndIf
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento para Operacoes internas com ICMS                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case ( aNFCab[NF_UFORIGEM] == aNFCab[NF_UFDEST] )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica as Excecoes fiscais                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( !Empty(aNFItem[nItem][IT_EXCECAO]) )
			If ( aNFItem[nItem][IT_EXCECAO][1] ) <> 0
				nAliquota :=  aNFItem[nItem][IT_EXCECAO][1]   //Aliq. de ICMS Interna
			EndIf
		EndIf
		//-----------------------------------------------------------------------
		// Tratamento para Operacaoes InterEstaduais com ICMS
		// A operação é Interestadual só as UFs de origem e destino são diferentes
		// e nenhuma delas for EX
		//-----------------------------------------------------------------------
	Case aNFCab[NF_UFORIGEM] <> aNFCab[NF_UFDEST]
		If ( aNFCab[NF_TIPONF] <> "D" )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Calculo da Aliquota de ICMS                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( aNFCab[NF_UFORIGEM] $ MV_NORTE )
				nAliquota := 12 //MV_ICMTRF
			Else
				nAliquota := IIf( aNFCab[NF_UFDEST] $ MV_NORTE , 7 , 12 ) //MV_ICMTRF
			EndIf
			
			// Abaixo tratamento solicitado pela Norma Técnica da NFe 05/2012 e Resolução do Senado Federal 13/2012.
			If 	!("EX" $ aNFCab[NF_UFORIGEM]+","+aNFCab[NF_UFDEST]) .And. ;
				nAliquota > 4 .And. ;
				!IsConsumo() .And. ;
				IIf( Empty(aNfCab[NF_DTEMISS]), Year(dDataBase), Year(aNfCab[NF_DTEMISS]) ) >= 2013	.And.;
				SmProdField("ORIGEM")$"1/2/3/8"			.And.;
				aTes[TS_SITTRIB]$"00/10/20/70/90"				
				//				
				nAliquota := 4
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica as Excecoes fiscais                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( !Empty(aNFItem[nItem][IT_EXCECAO]) )
				If ( aNFItem[nItem][IT_EXCECAO][2] ) <> 0
					nAliquota :=  aNFItem[nItem][IT_EXCECAO][2]   //Aliq. de ICMS Externa
				EndIf
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Calculo da Aliquota de ICMS                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( aNFCab[NF_UFORIGEM] $ MV_NORTE )
				nAliquota := IIf( aNFCab[NF_UFORIGEM] $ MV_NORTE , 12 , 7 ) //MV_ICMTRF
			Else
				nAliquota := 12 //MV_ICMTRF
			Endif
		EndIf
	EndCase
Else
	nAliquota := 0
EndIf

If aTes[TS_NFCRED] == "1"
	nAliquota	:= 0
EndIf	

//------------------------------------------------------------------
//Verifica campo ICMS de pauta no cad. de produto
//---------------------------------------------------------------------
If(SmProdField("VLR_ICM")<>0)
	nAliquota:= 0
EndIf

aNFitem[nItem][IT_PICMDES] := MaAliqDest(nItem)
aNFitem[nItem][IT_ALIQICM] := nAliquota
aNFitem[nItem][IT_TIPONF ] := aNfCab[NF_TIPONF]//cTipoNF

//Aliquota referente ao FCP
If POSICIONE("SB1",1,aNFitem[nItem][IT_PRODUTO],"SmProdField('PERFCP')") > 0
	aNFitem[nItem][IT_PERFCP] := SmProdField("PERFCP")
Else
	aNFitem[nItem][IT_PERFCP] := POSICIONE("SA1",1,aNFCab[NF_CODCLIFOR],"A1_PERFCP")
EndIf

Return(nAliquota)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaAliqDest³ Autor ³Eduardo/Edson          ³ Data ³13.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calculo da Aliquota para operacoes de ICMS                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Aliquota de ICMS                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaAliqDest(nItem)

Local nPerIcm
Local cDestino := aNFCab[NF_UFDEST]

nPerIcm := EstIcmAli(MV_ESTICM, cDestino, .F.) //Val(Subs(MV_ESTICM,AT(cDestino,MV_ESTICM)+2,2))
If ( !Empty(aNFItem[nItem][IT_EXCECAO]) )
	If ( aNFItem[nItem][IT_EXCECAO][6] ) <> 0
		nPerIcm := aNfItem[nItem][IT_EXCECAO][6]
	EndIf
EndIf
Return(nPerIcm)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaAliqIPI ³ Autor ³ Edson Maricate        ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calculo da Aliquota de IPI.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Aliquota de IPI.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaAliqIPI(nItem)
Local nAliquota	:= 0

If _defined("IT_ALIQIPI", nItem)
	Return
EndIf

If aTes[TS_IPI] <> "N"
	nAliquota := SmProdField("IPI")
	Do Case
	Case ( aNFCab[NF_TIPONF] $"DB" ) .Or. aTes[TS_PODER3] =="D"

		If aNFCab[NF_TIPONF] $ "DB"
			If !Empty(aNFItem[nItem][IT_RECORI])
				If ( aNFCab[NF_CLIFOR] == "C" )
					dbSelectArea("SD2")
					dbGoto( aNFItem[nItem][IT_RECORI] )
					nAliquota  := SD2->D2_IPI
				Else
					dbSelectArea("SD1")
					dbGoto( aNFItem[nItem][IT_RECORI] )
					nAliquota  := SD1->D1_IPI
				EndIf
			EndIf
		Else
			If !Empty(aNFItem[nItem][IT_RECORI])
				If ( aNFCab[NF_CLIFOR] == "C" )
					dbSelectArea("SD1")
					dbGoto( aNFItem[nItem][IT_RECORI] )
					nAliquota  := SD1->D1_IPI
				Else
					dbSelectArea("SD2")
					dbGoto( aNFItem[nItem][IT_RECORI] )
					nAliquota  := SD2->D2_IPI
				EndIf
			EndIf
		EndIf

	EndCase
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as Excecoes fiscais                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(Empty(aNFitem[nItem,IT_EXCECAO]))//daniel
	If aNFItem[nItem,IT_EXCECAO,17] <> 0
		nAliquota := aNFItem[nItem,IT_EXCECAO,17]
	Endif
	If aNFItem[nItem,IT_EXCECAO,9] <> 0
		nAliquota := 0
	Endif			
EndIf

//------------------------------------------------------------------
//Verifica campo IPI de pauta no cad. de produto
//---------------------------------------------------------------------
If(SmProdField("VLR_IPI")<>0)
	nAliquota:= 0
EndIf
aNFitem[nItem][IT_ALIQIPI] := nAliquota
aNFitem[nItem][IT_TIPONF ] := aNfCab[NF_TIPONF]//cTipoNF

Return nAliquota

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MaFisRet ³ Autor ³ Edson Maricate        ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os impostos calculados pela MATXFIS.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Valor do imposto.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisRet(nItem,cCampo)
Local nRetorno
Local cPosCpo := MaFisScan(cCampo)
Local cTipo

If !Empty(cPosCpo)
	cTipo := Substr(cCampo,1,2)
	If cTipo == "IT"
		nRetorno := _getIt(nitem, cPosCpo)
	ElseIf cTipo == "LF"
		nRetorno := _getLF(nitem, cPosCpo)	
	Else
		nRetorno := _getNF(cPosCpo)
	EndIf
EndIf	

Return nRetorno

Static Function _getNF(cPosCpo)
Local nRetorno

If ValType(cPosCpo) == "A"
	nRetorno:=aNfCab[cPosCpo[1]][cPosCpo[2]]
Else      
	nRetorno:=aNfCab[Val(cPosCpo)]	
EndIf

Return nRetorno

Static Function _getIt(nitem, cPosCpo)
Local nRetorno

If ValType(cPosCpo) == "A"
	nRetorno := aNfItem[nItem][cPosCpo[1]][cPosCpo[2]]
Else
	nRetorno := aNfItem[nItem][Val(cPosCpo)]
	EndIf

Return nRetorno

Static Function _getLF(nitem, cPosCpo)
Local nRetorno

If ValType(cPosCpo) == "A"
	nRetorno := aNfItem[nItem][NF_LIVRO][cPosCpo]
Else
	nRetorno := aNfItem[nItem][IT_LIVRO][cPosCpo]
EndIf

Return nRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisFound³ Autor ³ Edson Maricate        ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o item ja existe na relacao de itens incluidos. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Valor do imposto.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisFound(cCampo,nItem)
Local lRetorno := .T.

If aNfItem <> Nil
	If cCampo == "IT"
		If nItem > Len(aNfItem)
			lRetorno := .F.
		EndIf
	Else
		If Empty(aNfCab)
			lRetorno := .F.
		EndIf
	EndIf
Else
	lRetorno := .F.
EndIf

Return lRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisScan ³ Autor ³ Edson Maricate        ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a posicao do imposto no array aNfCab ou aNfItem    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Valor do imposto.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisScan(cCampo)
Local cPosCpo,nScan
Local cPref  := Substr(cCampo,1,3)

If aItemRef == Nil
	MaIniRef()
EndIf

If cPref $ "IT_|NF_|LF_|IMP"
	If cPref == "IT_"
		nScan := aItemRef:Get(cCampo)
	ElseIf cPref == "NF_"
		nScan	:= aCabRef:Get(cCampo)
	ElseIf cPref == "LF_"
		nScan	:= aLFis:Get(cCampo)
	ElseIf cPref == "IMP"
		nScan 	:= aResRef:Get(cCampo)
	EndIf

	If nScan != nil
		cPosCpo	:= nScan[2]
	Else
		MsgAlert(STR0001 + cCampo ) //"ERRO MATXFIS - Referencia de imposto invalida : "
		Final(STR0002) //"ERRO MATXFIS - Referencia de imposto invalida "
	EndIf
EndIf

Return cPosCpo
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisBSICA³ Autor ³ Edson Maricate        ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o calculo da Base do ICMS do frete Autonomo.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisBSICA(nX)

If _defined("IT_BASEICA", nX)
	Return
EndIf

aNfItem[nX][IT_BASEICA] := aNfItem[nX][IT_AUTONOMO]

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVlICA³ Autor ³ Edson Maricate        ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o calculo do Valor do ICMS do Frete Autonomo.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisVLICA(nX)

If _defined("IT_VALICA", nX)
	Return
EndIf

If aTes[TS_ICM] <> "N"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calculo do valor do ICMS do frete autonomo do item.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aNfItem[nX][IT_VALICA]	:= aNfItem[nX][IT_BASEICA]*aNfItem[nX][IT_ALIQICM]/100
Else
	aNfItem[nX][IT_VALICA]	:= 0
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisBSICM³ Autor ³ Edson Maricate        ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o calculo da Base do ICMS do Item.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisBSICM(nX,lReproc)
Local nSalvaBase := 0
Local nReduzICMS := 0
Local nBasePauta := 0

If _defined("IT_BASEICM", nX)
	Return
EndIf

lReproc := IIf(lReproc==Nil,.F.,lReproc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva  a base do ICMS no reprocessamento.                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nSalvaBase	:= aNfItem[nX][IT_BASEICM]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calculo da base de ICMS.                                     ³
//À ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ù
If aNfCab[NF_SUFRAMA] .And. TemDescZFM(.T.) .And. aTes[TS_ICM]=="S"
	aNfItem[nX][IT_BICMORI]	:= aNfItem[nX][IT_VALMERC]
Else 
	aNfItem[nX][IT_BICMORI]	:= aNfItem[nX][IT_VALMERC]-aNfItem[nX][IT_DESCONTO]
EndIf

If aTes[TS_FRETICM]=="S"
	aNfItem[nX][IT_BICMORI]	+= aNfItem[nX][IT_FRETE]
EndIf

aNfItem[nX][IT_BSFRETE]	:= aNfItem[nX][IT_FRETE]
If aTes[TS_DESPICM] == "1"
	aNfItem[nX][IT_BICMORI]	+= aNfItem[nX][IT_DESPESA]
	aNfItem[nX][IT_BICMORI]	+= aNfItem[nX][IT_SEGURO]
EndIf

If aTes[TS_INCIDE] == "S" .or. (aTes[TS_INCIDE] == "F" .and. aNFCab[NF_TPCLIFOR] =="1" .and. aNFCab[NF_CLIFOR] =="C")
	aNfItem[nX][IT_BICMORI]	+= aNfItem[nX][IT_VALIPI]
	aNfItem[nX][IT_BSFRETE]	+= aNfItem[nX][IT_VALIPI]
	If aTes[TS_IPILICM] <> "1"
		aNfItem[nX][IT_VIPIBICM]:= (aNfItem[nX][IT_VALIPI])
	Else
		aNfItem[nX][IT_VIPIBICM]:= 	0
	EndIf
EndIf 

//Verifica campo de ICMS pauta no cad. de produto 	
If( SmProdField("VLR_ICM") <> 0 )
	nBasePauta := SmProdField("VLR_ICM") * aNFItem[nX,IT_QUANT]
EndIf

If !(Empty(aNFitem[nX,IT_EXCECAO]))
	If aNFItem[nX,IT_EXCECAO,8] <> 0
		nBasePauta := aNFItem[nX,IT_EXCECAO,8] * aNFItem[nX,IT_QUANT]
	EndIf			
EndIf

If aTes[TS_ICMSIMP] == "1"  // Verifica se e NF de importacao 

	MaFisBsCOF(nX)	// Calcula a Base do COFINS do item
	MaFisVlCOF(nX)	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nX)	// Calcula a Base do PIS do item
	MaFisVlPIS(nX)	// Calcula o Valor do PIS do item.

	aNfItem[nX][IT_BICMORI]	+= aNfItem[nX][IT_VALII]		//Soma II na base de ICMS
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Conforme parecer de nossa Consultora Tributaria:                                                      ³
//³	Recomendo que a configuração quanto ao DESCONTO CONDICIONAL OU INCONDICIONAL no cadastro do TES, seja ³
//³	tambem aplicado ao calculo do ICMS nas operacoes com a ZFM, de tal forma que quando                   ³
//³	haja o desconto do PIS e da COFINS e o calculo do ICMS, que este seja feito segundo a                 ³
//³	configuracao e interpretacao do cliente.                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aTes[TS_DESCOND] == "1"  .And. !(TemDescZFM() .And. aTes[TS_ICM]=="S") //Deve ignorar TS_DESCOND se houver desconto para ZFM
	aNfItem[nX][IT_BICMORI] += aNfItem[nX][IT_DESCONTO]
EndIf

//Cálculo de PIS e COFINS na importação
If aTes[TS_INTBSIC] $ "13"
	aNfItem[nX][IT_BICMORI] += IIF(aTes[TS_INPISCO] == "N", 0, aNfItem[nX,IT_VALPIS])
EndIf

If aTes[TS_INTBSIC] $ "23"
	aNfItem[nX][IT_BICMORI] += IIF(aTes[TS_INPISCO] == "N", 0, aNfItem[nX,IT_VALCOF])
EndIf


If aTes[TS_AGREG]=="I" .Or. aTes[TS_AGREG]=="A"
	If VALTYPE(aTes[TS_ALIQICM]) == 'N' .AND. aTes[TS_ALIQICM] > 0
		aNfItem[nX][IT_BICMORI]	:= aNfItem[nX][IT_BICMORI]/( 1 - (aTes[TS_ALIQICM]/100))
		aNfItem[nX][IT_BSFRETE]	:= aNfItem[nX][IT_BSFRETE]/( 1 - (aTes[TS_ALIQICM]/100))
	Else
		aNfItem[nX][IT_BICMORI]	:= aNfItem[nX][IT_BICMORI]/( 1 - (aNfItem[nX][IT_ALIQICM]/100))
		aNfItem[nX][IT_BSFRETE]	:= aNfItem[nX][IT_BSFRETE]/( 1 - (aNfItem[nX][IT_ALIQICM]/100))
	EndIf
EndIf

If aTes[TS_ICM] <> "N" .And. !aNfCab[NF_TIPONF]$"PI"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva a base de ICMS original e aplica a reducao.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aNfItem[nX][IT_BASEICM]	:= aNfItem[nX][IT_BICMORI]
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega a reducao da base do ICMS                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(aNFitem[nX,IT_EXCECAO]) .AND. aNfItem[nX,IT_EXCECAO,14] > 0 //daniel
		nReduzICMS := aNfItem[nX,IT_EXCECAO,14]
	Else 
		nReduzICMS := aTes[TS_BASEICM]
	EndIf
	
	If aTes[TS_BASEICM] > 0
		aNfItem[nX][IT_BASEICM]	:= NoRound(aNfItem[nX][IT_BASEICM] * aTes[TS_BASEICM] /100,2)
		aNfItem[nX][IT_BSFRETE]	:= NoRound(aNfItem[nX][IT_BSFRETE] * aTes[TS_BASEICM] /100,2)
        //daniel
		//aNfItem[nX][IT_BASEICM]	:= Round(aNfItem[nX][IT_BASEICM]/( 1 - (IIF(nReduzICMS==0,1,nReduzICMS/100))),2)
		//aNfItem[nX][IT_BSFRETE]	:= Round(aNfItem[nX][IT_BSFRETE]/( 1 - (IIF(nReduzICMS==0,1,nReduzICMS/100))),2)
					
		If aTes[TS_INCIDE] == "S"  .or. (aTes[TS_INCIDE] == "F" .and. aNFCab[NF_TPCLIFOR] =="1" .and. aNFCab[NF_CLIFOR] =="C")
			aNfItem[nX][IT_VIPIBICM]	:= NoRound(aNfItem[nX][IT_VIPIBICM]* aTes[TS_BASEICM] /100,2)
		Else
			aNfItem[nX][IT_VIPIBICM]	:= 0
		EndIf
	EndIf

	// A base do ICMS sera somente as despesas acessorias FRETE/SEGURO/DESPESAS usado para tributar o ICMS somente das despesas 
	If aTes[TS_DESPICM] == "5" // Somente Despesas Acessorias
		aNfItem[nX][IT_BICMORI]	:= aNfItem[nX][IT_FRETE] + aNfItem[nX][IT_SEGURO] + aNfItem[nX][IT_DESPESA]
		aNfItem[nX][IT_BASEICM]	:= aNfItem[nX][IT_FRETE] + aNfItem[nX][IT_SEGURO] + aNfItem[nX][IT_DESPESA]
	EndIf

	// Base do ICMS para UF destino deve ser calculado em cima do valor final da base do ICMS
	aNfItem[nX][IT_BSICMDS]	:= aNfItem[nX][IT_BASEICM]
		
	If aTes[TS_AGREG]=="I" .Or. aTes[TS_AGREG]=="A"
		aNfItem[nX][IT_BSICMDS]	:= aNfItem[nX][IT_BSICMDS]/( 1 - ((aNfItem[nX][IT_PICMDES])/100)) //Calculo de ICMS para UF destino
	EndIf
	
	
Else
	aNfItem[nX][IT_BASEICM]	:= 0
	aNfItem[nX][IT_BSFRETE]	:= 0
	aNfItem[nX][IT_BSICMDS] := 0
EndIf
If lReproc
	aNfItem[nX][IT_BASEICM]	:= nSalvaBase
EndIf
If aTes[TS_NFCRED] == "1"
   aNfItem[nX][IT_BASEICM]	:= 0
EndIf	

If nBasePauta > 0
	aNfItem[nX][IT_BASEICM]	:= nBasePauta
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVICMS³ Autor ³ Edson Maricate        ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o calculo do Valor do ICMS  do Item.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisVICMS(nX)
Local lCalcDif	  :=	.F.
Local lDevTotal	  := .F.
Local lDevTot     := .T. 

If _defined("IT_VALICM", nX)
	Return
EndIf

If aTes[TS_ICM] <> "N"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calculo do valor do ICMS do item.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aNfCab[NF_TIPONF] == "I"
		//aNfItem[nX][IT_BASEICM] -= Iif(aTes[TS_DESPICM] == "5" .Or. aTes[TS_FRETICM]=="N",aNfItem[nX][IT_FRETE],0) //Alterado por Daniel Matos
		aNfItem[nX][IT_VALICM] := aNfItem[nX][IT_VALMERC]
		aNfItem[nX][IT_VICMDES] := aNfItem[nX][IT_VALMERC]
		aNfItem[nX][IT_ICMFRETE] := 0
	Else
		//aNfItem[nX][IT_BASEICM] -= Iif(aTes[TS_FRETICM]=="N",aNfItem[nX][IT_FRETE],0) //Alterado por Daniel Matos
		aNfItem[nX][IT_VICMDES] := aNfItem[nX][IT_BSICMDS]*(aNfItem[nX][IT_PICMDES])/100
		aNfItem[nX][IT_VALICM] := aNfItem[nX][IT_BASEICM]*aNfItem[nX][IT_ALIQICM]/100
		aNfItem[nX][IT_ICMFRETE] := aNfItem[nX][IT_BSFRETE]*aNfItem[nX][IT_ALIQICM]/100
	EndIf
	If aNFCab[NF_TIPONF] $ "DB" .OR. aTes[TS_PODER3] =="D"
		If !Empty(aNFItem[nX][IT_RECORI]) .AND. !RetComp(aNFCab[NF_CLIFOR], aNFItem[nX][IT_RECORI])
			If aNFCab[NF_TIPONF] $ "DB"				
				If ( aNFCab[NF_CLIFOR] == "C")
					dbSelectArea("SD2")
					MsGoto(aNFItem[nX][IT_RECORI])
					If (SD2->D2_VALICM > 0 .OR. Abs(aNfItem[nX][IT_VALICM]-SD2->D2_VALICM)<=1) .AND. aNfItem[nX][IT_QUANT] = SD2->D2_QUANT .AND. Iif(!lDevTot , SD2->D2_VALFRE+SD2->D2_SEGURO+SD2->D2_DESPESA==0 , SD2->D2_VALICM >0)
						aNfItem[nX][IT_VALICM]  := SD2->D2_VALICM
						aNfItem[nX][IT_ICMSDIF] := If(SD2->(FieldPos("D2_ICMSDIF"))>0,SD2->D2_ICMSDIF,0)
						lDevTotal	:=	.T.
					Else
						lCalcDif	:=	.T.
					EndIf
				Else
					dbSelectArea("SD1")
					MsGoto(aNFItem[nX][IT_RECORI])
					If (SD1->D1_VALICM > 0 .OR. Abs(aNfItem[nX][IT_VALICM]-SD1->D1_VALICM)<=1) .AND. aNfItem[nX][IT_QUANT] = SD1->D1_QUANT .AND. Iif(!lDevTot , SD1->D1_VALFRE+SD1->D1_SEGURO+SD1->D1_DESPESA==0 , SD1->D1_VALICM >0)
						aNfItem[nX][IT_VALICM] := SD1->D1_VALICM  
						aNfItem[nX][IT_ICMSDIF] := If(SD1->(FieldPos("D1_ICMSDIF"))>0,SD1->D1_ICMSDIF,0)							
						lDevTotal	:=	.T.
					Else
						lCalcDif	:=	.T.
					EndIf
				EndIf
			Else
				If ( aNFCab[NF_CLIFOR] == "C")
					dbSelectArea("SD1")
					MsGoto(aNFItem[nX][IT_RECORI])
					If (SD1->D1_VALICM > 0 .OR. Abs(aNfItem[nX][IT_VALICM]-SD1->D1_VALICM)<=1) .AND. aNfItem[nX][IT_QUANT] = SD1->D1_QUANT .AND. Iif(!lDevTot , SD1->D1_VALFRE+SD1->D1_SEGURO+SD1->D1_DESPESA==0 , SD1->D1_VALICM >0)
						aNfItem[nX][IT_VALICM] := SD1->D1_VALICM
						lDevTotal	:=	.T.
					Else
						lCalcDif	:=	.T.
					EndIf
				Else
					dbSelectArea("SD2")
					MsGoto(aNFItem[nX][IT_RECORI])
					If (SD2->D2_VALICM > 0 .OR. Abs(aNfItem[nX][IT_VALICM]-SD2->D2_VALICM)<=1) .AND. aNfItem[nX][IT_QUANT] = SD2->D2_QUANT .AND. Iif(!lDevTot , SD2->D2_VALFRE+SD2->D2_SEGURO+SD2->D2_DESPESA==0 , SD2->D2_VALICM >0)
						aNfItem[nX][IT_VALICM] := SD2->D2_VALICM
						lDevTotal	:=	.T.
					Else
						lCalcDif	:=	.T.
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf		
Else
	aNfItem[nX][IT_VALICM] := 0
	aNfItem[nX][IT_ICMFRETE] := 0
	aNfItem[nX][IT_VICMDES] := 0
EndIf

If lCalcDif .Or. (!lCalcDif .And. aNFCab[NF_TIPONF] $ "DB" .And. !lDevTotal) .Or. !(aNFCab[NF_TIPONF] $ "DB")

		aNfItem[nX][IT_ICMSDIF] := 0
		If aTes[TS_ICMSDIF]=="1"   
			aNfItem[nX][IT_ICMSDIF] := aNfItem[nX][IT_VALICM]
		EndIf
		If  aTES[TS_PICMDIF]<>0 .AND. aTES[TS_PICMDIF]<>100
			aNfItem[nX][IT_ICMSDIF] := aNfItem[nX][IT_VALICM]*aTes[TS_PICMDIF]/100
			_ItArred(nX,{"IT_ICMSDIF"})
		EndIf
		If aTes[TS_ICMSDIF]=="1" .And. aTES[TS_PICMDIF]==100 .And. aTES[TS_ICM] == "N"
			aNfItem[nX][IT_ICMSDIF] := 0	//MaFisICDif(nX)
		Endif
		If aTes[TS_ICMSDIF]=="3" .Or. aTes[TS_ICMSDIF]=="4"
			aNfItem[nX][IT_VALICM] -= aNfItem[nX][IT_ICMSDIF]
		EndIf
		
		
EndIf

//Tratamento para ICMS de Pauta
If !Empty(aNFitem[nX][IT_EXCECAO]) .AND. aNfItem[nX][IT_EXCECAO][8]<>0 
	aNfItem[nX][IT_VALICM]  := aNfItem[nX][IT_EXCECAO][8] * aNfItem[nX][IT_QUANT]
Else
	If!(Empty(SmProdField("VLR_ICM")))		
		aNfItem[nX][IT_VALICM]  := SmProdField("VLR_ICM") * aNfItem[nX][IT_QUANT]
	EndIf
EndIf

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaFisBSIPI³ Autor ³Edson Maricate         ³ Data ³08.12.1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de calculo da base do imposto sobre produtos industri-³±±
±±³          ³alizacos ( IPI ).                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item do Array ANFItem que deve ser calculado          ³±±
±±³          ³ExpL2: Indica se o calculo nao deve ser efetuado, assim somen³±±
±±³          ³       te as variaveis devem ser inicializadas               ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo calcular a base de IPI conforme³±±
±±³          ³definido no Regulamento do IPI. A base eh calculada para o   ³±±
±±³          ³IPI de pauta e para o IPI Normal.                            ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisBSIPI(nX,lBsOri)
Local nSalvaBase := aNfItem[nX][IT_BASEIPI]
Local nBasePauta := 0
Local nReduzIPI  := 0 
DEFAULT lBsOri := .F.

If _defined("IT_BASEIPI", nX)
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as Excecoes fiscais                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aNFitem[nX,IT_EXCECAO]) .AND. aNfItem[nX,IT_EXCECAO,15] > 0
	nReduzIPI := aNfItem[nX,IT_EXCECAO,15]
Else 
	nReduzIPI := aTes[TS_BASEIPI]
EndIf

//Verifica campo de IPI pauta no cad. de produto 	
If( SmProdField("VLR_IPI") <> 0 )
	nBasePauta := SmProdField("VLR_IPI") * aNFItem[nX,IT_QUANT]
EndIf

If !(Empty(aNFitem[nX,IT_EXCECAO]))
	If aNFItem[nX,IT_EXCECAO,9] <> 0
		nBasePauta := aNFItem[nX,IT_EXCECAO,9] * aNFItem[nX,IT_QUANT]
	EndIf			
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona os registros necessarios                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAliasPROD)
If aNfItem[nX][IT_RECNOSB1] <> 0 .And. cAliasPROD=="SB1"
	dbGoto(aNfItem[nX][IT_RECNOSB1])
Else
	dbSetOrder(1)
	SMSeek(xFilial(cAliasPROD)+aNfItem[nX][IT_PRODUTO])
EndIf
MaFisTes(aNfItem[nX][IT_TES],aNfItem[nX][IT_RECNOSF4],nx)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o IPI deve ser calculado                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( aTes[TS_IPI] <> "N" .And. !aNfCab[NF_TIPONF] $ "PI" )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calculo da base de IPI.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aNfItem[nX][IT_BASEIPI]	:= aNfItem[nX][IT_VALMERC]-aNfItem[nX][IT_DESCONTO]
	If aTes[TS_DESPIPI] <> "N"
		aNfItem[nX][IT_BASEIPI] += aNfItem[nX][IT_DESPESA]
		aNfItem[nX][IT_BASEIPI] += aNfItem[nX][IT_SEGURO]
	EndIf
	If aTes[TS_IPIFRET] <> "N"
		aNfItem[nX][IT_BASEIPI] += aNfItem[nX][IT_FRETE]
	EndIf
	If ( aTes[TS_TPIPI]=="B" .Or. (MV_IPIBRUT=="S" .And. aTes[TS_TPIPI] ==" ") )
		aNfItem[nX][IT_BASEIPI] += aNfItem[nX][IT_DESCONTO]
	EndIf
	If aTes[TS_IPIIMP] == "1"
		aNfItem[nX][IT_BASEIPI] += aNfItem[nX][IT_VALII]
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva a base de IPI original e aplica a reducao.            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aNfItem[nX][IT_BIPIORI]	:= NoRound(aNfItem[nX][IT_BASEIPI],2)
	//If ( aTes[TS_BASEIPI] <> 0 )
	//	aNfItem[nX][IT_BASEIPI] := NoRound(aNfItem[nX][IT_BASEIPI] * aTes[TS_BASEIPI] /100,2)
	//Else
	//	aNfItem[nX][IT_BASEIPI] := NoRound(aNfItem[nX][IT_BASEIPI],2)
	//EndIf
	//Daniel
	If ( nReduzIPI <> 0 )
		aNfItem[nX][IT_BASEIPI] := NoRound(aNfItem[nX][IT_BASEIPI] * nReduzIPI /100,2)
		//aNfItem[nX][IT_PREDIPI] := nReduzIPI
	Else
		aNfItem[nX][IT_BASEIPI] := NoRound(aNfItem[nX][IT_BASEIPI],2)
	EndIf
	
	If nBasePauta > 0
		aNfItem[nX][IT_BASEIPI]	:= nBasePauta
	EndIf
Else
	aNfItem[nX][IT_BASEIPI]	:= 0
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a base de calculo anterior                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lBsOri
	aNfItem[nX][IT_BASEIPI] := nSalvaBase
EndIf
Return(Nil)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaFisBSIPI³ Autor ³Edson Maricate         ³ Data ³08.12.1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de calculo do valor do imposto sobre produtos industri³±±
±±³          ³alizacos ( IPI ).                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item do Array ANFItem que deve ser calculado          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo calcular o valor do IPI confor-³±±
±±³          ³me definido no Regulamento do IPI. O valor eh calculada para ³±±
±±³          ³o IPI de pauta e para o IPI Normal.                          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisVIPI(nX)

If _defined("IT_VALIPI", nX)
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona os registros necessarios                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAliasPROD)
If aNfItem[nX][IT_RECNOSB1] <> 0 .And. cAliasPROD=="SB1"
	dbGoto(aNfItem[nX][IT_RECNOSB1])
Else
	dbSetOrder(1)
	SMSeek(xFilial(cAliasPROD)+aNfItem[nX][IT_PRODUTO])
EndIf
MaFisTes(aNfItem[nX][IT_TES],aNfItem[nX][IT_RECNOSF4],nx)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor do IPI                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( aTes[TS_IPI] <> "N" .And. aNfCab[NF_TIPONF]<>"I" )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calculo do IPI Normal                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aNfCab[NF_TIPONF] == "P"
		aNfItem[nX][IT_VALIPI]  := aNfItem[nX][IT_VALMERC]
	Else	
		//daniel
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calculo do IPI de Pauta para Devolucao                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If !Empty(aNFitem[nX][IT_EXCECAO]) .AND. aNfItem[nX][IT_EXCECAO][9]<>0 
			aNfItem[nX][IT_VALIPI]  := aNfItem[nX][IT_EXCECAO][9] * aNfItem[nX][IT_QUANT]
		Else
			If(Empty(SmProdField("VLR_IPI")))
				aNfItem[nX][IT_VALIPI]  := Round(aNfItem[nX][IT_BASEIPI]*aNfItem[nX][IT_ALIQIPI]/100,2)
			Else
				aNfItem[nX][IT_VALIPI]  := SmProdField("VLR_IPI") * aNfItem[nX][IT_QUANT]
			EndIf
		EndIf
	EndIf
Else
	aNfItem[nX][IT_VALIPI]  :=	0
EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisPRC³ Autor ³ Edson Maricate          ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica o preco unitario do item                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisPRC(nItem)

If aNfCab[NF_TIPONF]$"PIC"
	aNfItem[nItem][IT_PRCUNI]  := aNfItem[nItem][IT_VALMERC]
EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaAliqSol ³ Autor ³ Edson Maricate        ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calculo da Aliquota para operacoes de ICMS Solidario.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Aliquota de ICMS Solidario                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Item                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function MaAliqSoli(nItem)
Local nAliquota

If _defined("IT_ALIQSOL", nItem)
	Return
EndIf

nAliquota := If ( SmProdField("PICM") == 0 , If(aNfCab[NF_OPERNF]=="S",MaAliqDest(nItem),MaAliqOrig(nItem)) ,  SmProdField("PICM") )
If ( aNFCab[NF_UFORIGEM] <> aNFCab[NF_UFDEST] )
	If aNFCab[NF_TIPONF] == "D"
		nAliquota := MaAliqOrig(nItem)
	Else
		nAliquota := MaAliqDest(nItem)
	EndIf
EndIf

//daniel
If ( !Empty(aNFItem[nItem][IT_EXCECAO]) ) 
	If ( aNFItem[nItem][IT_EXCECAO][6] ) <> 0
		nAliquota := aNfItem[nItem][IT_EXCECAO][6]
	EndIf
EndIf

aNFitem[nItem][IT_ALIQSOL] := nAliquota

Return(nAliquota)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MaMargem ³ Autor ³ Edson Maricate        ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calculo da Margem de lucro para calculo do ICMS Solidario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Margem de lucro.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Item                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function MaMargem(nItem)
Local nMargem

If _defined("IT_MARGEM", nItem)
	Return
EndIf

nMargem  := If ( aNfCab[NF_CLIFOR] =='F'  , SmProdField("PICMENT"), SmProdField("PICMRET") )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as Excecoes fiscais                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( !Empty(aNFItem[nItem][IT_EXCECAO]) )
	If ( aNFItem[nItem][IT_EXCECAO][3] ) <> 0
		nMargem :=  aNFItem[nItem][IT_EXCECAO][3]   //Margem de Lucro Presumida
	EndIf
EndIf

aNFitem[nItem][IT_MARGEM] := nMargem

Return(nMargem)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaFisBSSol³ Autor ³Edson Maricate         ³ Data ³08.12.1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de calculo da base do imposto retido/solidario        ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item do Array ANFItem que deve ser calculado          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo calcular a base do solidario   ³±±
±±³          ³conforme definido no regulamento de ICMS.                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATXFIS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisBSSOL(nX)
Local nReduzICMS := 0 
Local lRegESim	
Local lDESCIST
Local lRet		 := .F.
Local nBaseICM	 := 0
Local nPerCaTM
Local nValorIPI  := 0 //Valor do IPI a ser somado na base
Local nValPISCOF := 0 //Valor do PIS/COFINS a ser somado na base
Local nValorII   := 0 //Valor do imposto de importação a ser somado na base

If _defined("IT_BASESOL", nX)
	Return
EndIf

lRegESim	 := MV_REGESIM	
lDESCIST	 := MV_DESCIST //Decreto 20686/99 - Art 11 parágrafo 5°
nPerCaTM	 := MV_PERCATM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega a reducao da base do ICMS                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aNFitem[nX,IT_EXCECAO]) .AND. aNfItem[nX,IT_EXCECAO,14] > 0 //daniel
	nReduzICMS := aNfItem[nX,IT_EXCECAO,14]
EndIf 	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona os registros necessarios                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAliasPROD)
If aNfItem[nX][IT_RECNOSB1] <> 0 .And. cAliasPROD=="SB1"
	dbGoto(aNfItem[nX][IT_RECNOSB1])
Else
	dbSetOrder(1)
	SMSeek(xFilial(cAliasPROD)+aNfItem[nX][IT_PRODUTO])
EndIf
MaFisTes(aNfItem[nX][IT_TES],aNfItem[nX][IT_RECNOSF4],nx)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se deve-se calcular o ICMS solidario               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(aNfCab[NF_TIPONF] $'ICP') .And. aTes[TS_INCSOL] <> "N" .And. (aNFCab[NF_TPCLIFOR] == "4" .Or.(aTes[TS_INCSOL] == "C" .And. aNFCab[NF_TPCLIFOR] == "1"))//IIf(aNfCab[NF_OPERNF]=="S",aNfCab[NF_TPCLIFOR]$MV_TPSOLCF,.T.)

	If aTes[TS_SOMAIPI] == "S" //Se deve somar IPI na base do ICMSST
		nValorIPI := aNfItem[nX][IT_VALIPI]
	EndIf
	If aTes[TS_PSCFST] $ "13" //Se deve somar PIS na base do ICMSST
		nValPISCOF += aNfItem[nX][IT_VALPIS]
	EndIf
	If aTes[TS_PSCFST] $ "23" //Se deve somar COFINS na base do ICMSST
		nValPISCOF += aNfItem[nX][IT_VALCOF]
	EndIf
	If aTes[TS_STIMP] == "1" //Se deve somar o II na base do ICMSST
		nValorII := aNfItem[nX][IT_VALII]
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calculo do Solidario pela Margem de lucro                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aNfItem[nX][IT_MARGEM] > 0
		aNfItem[nX][IT_BASESOL] := aNfItem[nX][IT_VALMERC] + nValorIPI + nValPISCOF + nValorII

		If aTes[TS_DESPICM] <> "2"
			aNfItem[nX][IT_BASESOL] += aNfItem[nX][IT_SEGURO]+aNfItem[nX][IT_DESPESA]+aNfItem[nX][IT_FRETE]
		EndIf
		
		If !MV_DSZFSOL
			aNfItem[nX][IT_BASESOL] -= aNfItem[nX][IT_DESCZF]
		EndIf
		aNfItem[nX][IT_BASESOL] := Round((aNfItem[nX][IT_BASESOL]*(1+(aNfItem[nX][IT_MARGEM]/100))),TamSx3("D2_BRICMS")[2])
		If aTes[TS_BASEICM] > 0 .And. MV_BASERET =="S" .And. aTes[TS_BSICMST] == 0
			aNfItem[nX][IT_BASESOL] := Round(((aNfItem[nX][IT_BASESOL]*aTes[TS_BASEICM])/100),TamSx3("D2_BRICMS")[2])
		EndIf
		If aTes[TS_BSICMST] > 0
			aNfItem[nX][IT_BASESOL] := Round(((aNfItem[nX][IT_BASESOL]*aTes[TS_BSICMST])/100),TamSx3("D2_BRICMS")[2])
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calculo do Solidario pela tabela de Substituição Tributária ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf GetSTInfo(nX)
	    If !Empty(SFZ->FZ_VALOR)
			aNfItem[nX][IT_BASESOL]	:=  Round(( SFZ->FZ_VALOR * aNfItem[nX][IT_QUANT] ),TamSx3("D2_BRICMS")[2])
		Else

			If lDESCIST
				If aTes[TS_DESCOND] != "1" .And. aTes[TS_STDESC] != "2"
					If TemDescZFM()
						MaFisVDescZF(nX,,.T.)
					EndIf
				EndIf
			EndIf
			
			If aTes[TS_DESPICM] <> "2"
				aNfItem[nX][IT_BASESOL]	:= Round(( SFZ->FZ_ALIQUF * ((aNfItem[nX][IT_VALMERC] - ;
				IIF(lDESCIST,aNfItem[nX][IT_DESCZF],0)) + aNfItem[nX][IT_FRETE] + ;
				aNfItem[nX][IT_SEGURO]+aNfItem[nX][IT_DESPESA]+ IIf(aTes[TS_IPI] == 'R',0,nValorIPI) + ;
				nValPISCOF + nValorII + aNfItem[nX][IT_VALEMB]+aNfItem[nX][IT_VALICA] )/100),TamSx3("D2_BRICMS")[2])
			Else
				aNfItem[nX][IT_BASESOL]	:= Round(( SFZ->FZ_ALIQUF * (aNfItem[nX][IT_VALMERC] +  ;
				IIf(aTes[TS_IPI] == 'R',0,nValorIPI) + nValPISCOF + nValorII + aNfItem[nX][IT_VALEMB]+aNfItem[nX][IT_VALICA] )/100),TamSx3("D2_BRICMS")[2])
			EndIf

			If aTes[TS_DESCOND] != "1" .And. aTes[TS_STDESC] != "2"
				If !lDESCIST
						If TemDescZFM()
							MaFisVDescZF(nX,,.T.)
						EndIf
					If aTes[TS_SUFBSST] != "2"
						aNfItem[nX][IT_BASESOL] -= aNfItem[nX][IT_DESCZF]
					EndIf
					aNfItem[nX][IT_BASESOL] -= SFZ->FZ_ALIQUF * ((aNfItem[nX][IT_DESCONTO] - aNfItem[nX][IT_DESCZF])/100)
				Else
					aNfItem[nX][IT_BASESOL] -= SFZ->FZ_ALIQUF * ((aNfItem[nX][IT_DESCONTO] - aNfItem[nX][IT_DESCZF])/100)
					//O desconto livre é aplicado na Base do ICMSSOL após o MVA
				EndIf
			EndIf

		EndIf
		If aTes[TS_BASEICM] > 0 .And. MV_BASERET =="S" .And. aTes[TS_BSICMST] == 0
			aNfItem[nX][IT_BASESOL] := Round(((aNfItem[nX][IT_BASESOL]*aTes[TS_BASEICM])/100),TamSx3("D2_BRICMS")[2])
		EndIf
		If aTes[TS_BSICMST] > 0
			aNfItem[nX][IT_BASESOL] := Round(((aNfItem[nX][IT_BASESOL]*aTes[TS_BSICMST])/100),TamSx3("D2_BRICMS")[2])
		EndIf
	Else
		aNfItem[nX][IT_BASESOL]	:= 0
	EndIf

	//daniel
	If nReduzICMS > 0
		aNfItem[nX][IT_BASESOL] := Round(((aNfItem[nX][IT_BASESOL]*nReduzICMS)/100),TamSx3("D2_BRICMS")[2])
	EndIf
	If !Empty(aNFitem[nX][IT_EXCECAO]) .And. (aNfItem[nX][IT_EXCECAO][8]<>0 .Or. aNfItem[nX][IT_EXCECAO][20]=="2")
		aNfItem[nX][IT_BASESOL] := Round((aNfItem[nX][IT_QUANT]*aNfItem[nX][IT_EXCECAO][8]),TamSx3("D2_BRICMS")[2])
	EndIf
	
	Iif (nReduzICMS > 0, aNfItem[nX][IT_PREDST] := nReduzICMS , Iif (aTes[TS_BASEICM] > 0 .And. MV_BASERET =="S" .And. aTes[TS_BSICMST] == 0,aNfItem[nX][IT_PREDST] := aTes[TS_BASEICM], aNfItem[nX][IT_PREDST] :=  aTes[TS_BSICMST]  ))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Constituir base de calculo com o montante do proprio imposto,³
	//³com base na LEI COMPLEMENTAR Nº 87, DE 13 DE SETEMBRO DE 1996³
	//³Art. 13 Parágrafo 1º (LEI KANDIR)                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aTes[TS_AGBSST] == "1"
		aNfItem[nX][IT_BASESOL] := aNfItem[nX][IT_BASESOL]/( 1 - (aNfItem[nX][IT_ALIQICM]/100))
	EndIf
Else
	aNfItem[nX][IT_BASESOL]	:= 0
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Base de Calculo do ICMS ST nas operacoes substituidos do MT, ³
//³com base no CNAE do Anexo XI e XVI do RICMS/MT de acordo com ³
//³os art. 87-J-6 ao art. 87-J-16 do RICMS/MT e decreto 392/2011³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lRegESim .And. SA1->(FieldPos("A1_REGESIM")) > 0 .And. SA1->(FieldPos("A1_PERCATM")) > 0
	If aTes[TS_PSCFST] $ "13" //Se deve somar PIS na base do ICMSST
		nValPISCOF += aNfItem[nX][IT_VALPIS]
	EndIf
	If aTes[TS_PSCFST] $ "23" //Se deve somar COFINS na base do ICMSST
		nValPISCOF += aNfItem[nX][IT_VALCOF]
	EndIf
	If aTes[TS_STIMP] == "1" //Se deve somar o II na base do ICMSST
		nValorII := aNfItem[nX][IT_VALII]
	EndIf
	//Base Original mais Despesas e IPI.
	nBaseICM := aNfItem[nX][IT_BASEICM]+aNfItem[nX][IT_FRETE]+aNfItem[nX][IT_DESPESA]+aNfItem[nX][IT_SEGURO]+aNfItem[nX][IT_VALIPI] + nValPISCOF + nValorII

	dbSelectArea("SA1")
	dbSetOrder(1)
	MsSeek(xFilial("SA1")+aNFCab[NF_CODCLIFOR])
	If SA1->A1_REGESIM == "1"
		lRet := .T.
	EndIf

	Do Case
		//Saida fora de MT
		Case aNFCab[NF_UFORIGEM] <> "MT" .And. aNFCab[NF_UFDEST] == "MT" .And. lRet
			If aNfCab[NF_OPERNF]=="S" .And. aTes[TS_INCSOL] != "N"
				aNfItem[nX][IT_BASRESI] :=(aNfItem[nX][IT_VALICM]+((nBaseICM*SA1->A1_PERCATM)/100))
				aNfItem[nX][IT_VALRESI] := nBaseICM*(SA1->A1_PERCATM/100)
			ElseIf aNfCab[NF_OPERNF]=="S" //Limpar valor do ST caso eu altere o TES.
				aNfItem[nX][IT_BASRESI] := 0
				aNfItem[nX][IT_VALRESI] := 0
			EndIf
		//Entrada fora MT
		Case aNFCab[NF_UFORIGEM] == "MT" .And. aNFCab[NF_UFDEST] <> "MT" .And. lRet 
			If aNfCab[NF_OPERNF]=="E" .And. aTes[TS_INCSOL] != "N"
				aNfItem[nX][IT_BASRESI] := (aNfItem[nX][IT_VALICM]+((nBaseICM*nPerCaTM)/100))
				aNfItem[nX][IT_VALRESI] := nBaseICM*(nPerCaTM/100)
				aNfItem[nX][IT_ALQRESI] := MV_ICMPAD
			ElseIf aNfCab[NF_OPERNF]=="E" //Limpar valor do ST caso eu altere o TES.
				aNfItem[nX][IT_BASRESI] := 0
				aNfItem[nX][IT_VALRESI] := 0
			EndIf
		//Saida/Entrada MT 
		Case aNFCab[NF_UFORIGEM] == "MT" .And. aNFCab[NF_UFDEST] == "MT" .And. lRet 
			If aNfCab[NF_OPERNF]=="S" .And. aTes[TS_INCSOL] != "N"
				aNfItem[nX][IT_BASRESI] :=(aNfItem[nX][IT_VALICM]+(nBaseICM*(aNfItem[nX][IT_MARGEM]/100))*(SA1->A1_PERCATM/100))
				aNfItem[nX][IT_VALRESI] :=(nBaseICM*(aNfItem[nX][IT_MARGEM]/100))*(SA1->A1_PERCATM/100)
			ElseIf aNfCab[NF_OPERNF]=="E" .And. aTes[TS_INCSOL] != "N"
				aNfItem[nX][IT_BASRESI] :=(aNfItem[nX][IT_VALICM]+(nBaseICM*(aNfItem[nX][IT_MARGEM]/100))*(nPerCaTM/100))
				aNfItem[nX][IT_VALRESI] :=(nBaseICM*(aNfItem[nX][IT_MARGEM]/100))*(nPerCaTM/100)
				aNfItem[nX][IT_ALQRESI] := MV_ICMPAD
			ElseIf aTes[TS_INCSOL] == "N"  //Limpar valor do ST caso eu altere o TES.
				aNfItem[nX][IT_BASRESI] := 0
				aNfItem[nX][IT_VALRESI] := 0
			EndIf	
	EndCase
EndIf

Return(Nil)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaFisVSol ³ Autor ³Edson Maricate         ³ Data ³08.12.1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de calculo do ICMS retido/solidario                   ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item do Array ANFItem que deve ser calculado          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo calcular o valor do ICMS retido³±±
±±³          ³/solidario conforme definido do regulamento de ICMS.         ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATXFIS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisVSOL(nItem)
Local nAliqUF
Local nValDes    := 0
Local lRegESim

_ItArred(nItem,{"IT_VALICM"})

If _defined("IT_VALSOL", nItem)
	Return
EndIf

nAliqUF    := If(aNfCab[NF_OPERNF]=="S",MaAliqDest(nItem),MaAliqOrig(nItem))
lRegESim   := MV_REGESIM

If !(aNfCab[NF_TIPONF] $'ICP')
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o valor desconto na tabela SFZ (Subst. Tributaria) p/ o calculo do ICMS ST³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If GetSTInfo(nItem)
		nValDes := NoRound(aNfItem[nItem][IT_VALMERC] * (SFZ->FZ_DESCONT / 100),2)
	EndIf
	If aNfItem[nItem][IT_BASESOL] > 0
		aNfItem[nItem][IT_VALSOL]	:= ( aNfItem[nItem][IT_BASESOL] * aNfItem[nItem][IT_ALIQSOL]/100 ) 
			//Conforme a legislação Lei 9.480 de 17.12.2010 para o Estado de Mato Grosso,
            //Nao deduzir o valor do ICMS proprio no valor de ICMS ST. 
            cEST:=POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_EST")
			If  aTes[TS_ICMSTMT]=="1"  .Or. !((MV_ESTADO =='MT' .And. cEST <> 'MT') .Or. (MV_ESTADO <>'MT' .And. cEST == 'MT'))
		   		If aTes[TS_STINT] == "1"
		   			aNfItem[nItem][IT_BASESOL] := (aNfItem[nItem][IT_BASEICM] - aNfItem[nItem][IT_VALICM]) / (1-(aNfItem[nItem][IT_ALIQCMP]/100))
					aNfItem[nItem][IT_VALSOL] := (((aNfItem[nItem][IT_BASEICM] - aNfItem[nItem][IT_VALICM]) /;
													 (1-(aNfItem[nItem][IT_ALIQCMP]/100))) *;
													 (aNfItem[nItem][IT_ALIQCMP]/100)) - aNfItem[nItem][IT_VALICM]
			   	EndIf
			   	
			   	If aTes[TS_SUFBSST] != "2"
			   		aNfItem[nItem][IT_VALSOL] -= (IIF(aTes[TS_STINT] == "1",0,aNfItem[nItem][IT_VALICM]) + aNfItem[nItem][IT_DESCZF])+nValDes
			   	Else
		   			aNfItem[nItem][IT_VALSOL] -= (IIF(aTes[TS_STINT] == "1",0,aNfItem[nItem][IT_VALICM]))+nValDes
		   		EndIf
			Endif

    Else
		aNfItem[nItem][IT_VALSOL]	:= 	0
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Base de Calculo do ICMS ST nas operacoes substituidos do MT, ³
//³com base no CNAE do Anexo XI e XVI do RICMS/MT de acordo com ³
//³os art. 87-J-6 ao art. 87-J-16 do RICMS/MT e decreto 392/2011³         		
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRegESim .And. aNfItem[nItem][IT_BASRESI] > 0
	
	If Len(aNfItem[nItem][IT_EXCECAO]) > 0 .And. aNfItem[nItem][IT_EXCECAO][1] > 0
		nAliIter := aNfItem[nItem][IT_EXCECAO][1]		
	Else
		nAliIter := aNfItem[nItem][IT_ALIQSOL]
	EndIf
		
	If aNfCab[NF_OPERNF]=="S"                                  
		_ItArred(nItem,{"IT_BASRESI"}) 
		aNfItem[nItem][IT_BASESOL] := aNfItem[nItem][IT_BASRESI]/(nAliIter/100)
	   	aNfItem[nItem][IT_VALSOL] := aNfItem[nItem][IT_VALRESI]
	   	aNfItem[nItem][IT_ALIQSOL] := nAliIter
	Else
		_ItArred(nItem,{"IT_BASRESI"}) 
		aNfItem[nItem][IT_BASESOL] := aNfItem[nItem][IT_BASRESI]/(nAliIter/100)
		aNfItem[nItem][IT_VALSOL]  := aNfItem[nItem][IT_VALRESI]
		aNfItem[nItem][IT_ALIQSOL] := nAliIter 
	EndIf

EndIf


Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaALIQCMP ³ Autor ³ Edson Maricate        ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o calculo da aliquota do ICMS complementar.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaALIQCMP(nItem)
Local nAliquota	:= aNfItem[nItem][IT_ALIQICM]

If _defined("IT_ALIQCMP", nItem)
	Return
EndIf

If ( aNFCab[NF_UFORIGEM] <> aNFCab[NF_UFDEST] )
	nAliquota := MaAliqDest(nItem) // para ICMS Complementar a aliquota deve ser a Interestadual.

EndIf

aNfItem[nItem][IT_ALIQCMP]	:= nAliquota

Return nAliquota

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVComp³ Autor ³ Edson Maricate        ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o calculo do ICMS Complementar.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisVComp(nItem)

If _defined("IT_VALCMP", nItem)
	Return
EndIf

aNfItem[nItem][IT_VALCMP] := 0

If aTes[TS_COMPL] == "S" .And. ( aNFCab[NF_UFORIGEM] <> aNFCab[NF_UFDEST] )
	If aNfCab[NF_TIPONF] == "I"
		aNfItem[nItem][IT_VALCMP] := aNfItem[nItem][IT_VALMERC]
		aNfItem[nItem][IT_BSICMDS] := aNfItem[nItem][IT_VALMERC]
		aNfItem[nItem][IT_VICMDES] := aNfItem[nItem][IT_BSICMDS] * ((aNFitem[nItem][IT_PICMDES] - aNFitem[nItem][IT_ALIQICM]) / 100)
	Else
		If aTes[TS_STINT] == "1"
			aNfItem[nItem][IT_BSICMDS] := aNfItem[nItem][IT_BASEICM] / (1-(aNfItem[nItem][IT_ALIQCMP]/100))
			aNfItem[nItem][IT_VALCMP] := (((aNfItem[nItem][IT_BASEICM] - aNfItem[nItem][IT_VALICM]) / (1-(aNfItem[nItem][IT_ALIQCMP]/100))) *;
											 (aNfItem[nItem][IT_ALIQCMP]/100)) - aNfItem[nItem][IT_VALICM] 
			aNfItem[nItem][IT_VICMDES] := aNfItem[nItem][IT_VALCMP] + aNfItem[nItem][IT_VALICM]
		Else
			aNfItem[nItem][IT_VALCMP] := (aNfItem[nItem][IT_BASEICM]*(aNfItem[nItem][IT_ALIQCMP]/100)) - aNfItem[nItem][IT_VALICM]
		EndIf
	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaAliqOrig³ Autor ³ Edson Maricate        ³ Data ³13.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calculo da Aliquota para operacoes de ICMS                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Aliquota de ICMS                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Item                                                ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaAliqOrig(nItem)

Local nPerIcm
Local cOrig := aNFCab[NF_UFORIGEM]

nPerIcm := EstIcmAli(MV_ESTICM, cOrig) //Val(Subs(MV_ESTICM,AT(cOrig,MV_ESTICM)+2,2))

Return(nPerIcm)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVDescZF³ Autor ³ Edson Maricate      ³ Data ³08.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o calculo do Valor do Desconto da ZF.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisVDescZF(nItem, nImposto, lBsSolid)
Local nDescZFOld := 0
Local nDescLivre
Local nDescOld := 0
Local oModel
Local nDescZF
Default nImposto := 1
Default lBsSolid := .F.

If _defined("IT_DESCZF", nItem)
	Return
EndIf

nDescLivre := DescLivre(nItem)
If !GetSTInfo(nItem) .OR. aTes[TS_DESCOND] == "1" .OR.;
	 aTes[TS_STDESC] == "2" .OR. aNfCab[NF_TIPONF] $'ICP' .OR.;
	 	 aTes[TS_INCSOL] == "N" .OR. aNFCab[NF_TPCLIFOR] <> "4" .OR.;
	 	 	lBsSolid

	nDescZF := IIF(nImposto == 2, IT_DESCZFP, IIF(nImposto == 3, IT_DESCZFC, IT_DESCZFI))
	
	nDescZFOld := aNfItem[nItem][nDescZF]
	aNfItem[nItem][nDescZF] := 0
	
	nDescZFOld := aNfItem[nItem][IT_DESCZF]

	If TemDescZFM()
		
		If aTes[TS_ICMDSZF]  .And. aTes[TS_ICM]=="S" .And. nImposto == 1
			If !EMPTY(aNfItem[nItem][IT_VALICSN]) .AND. MV_SIMPLES == 'S' .AND.;
					POSICIONE("SA1",1,aNfCab[NF_CODCLIFOR], "A1_SIMPLES") == '1'
				aNfItem[nItem][IT_DESCZFI] := Round(aNfItem[nItem][IT_VALICSN],2) //64
			Else
				aNfItem[nItem][IT_DESCZFI]	:= Round(aNfItem[nItem][IT_VALICM],2) //4,2
			EndIf
			aNfItem[nItem][IT_VALICM]	:= 0
			aNfItem[nItem][IT_BASEICM]	:= 0
		EndIf
	
		If aTes[TS_PISDSZF]  .And. nImposto == 2 //Se aplica desconto de PIS para ZFM.
			aNfItem[nItem][IT_DESCZFP] += Round(aNfItem[nItem][IT_VALPIS],2)
			aNfItem[nItem][IT_VALPIS] := 0
			aNfItem[nItem][IT_BASEPIS] := 0
		EndIf
	
		If aTes[TS_COFDSZF]  .And. nImposto == 3 //Se aplica desconto de COFINS para ZFM.
			aNfItem[nItem][IT_DESCZFC] += Round(aNfItem[nItem][IT_VALCOF],2)
			aNfItem[nItem][IT_VALCOF] := 0
			aNfItem[nItem][IT_BASECOF] := 0
		EndIf
	
	EndIf
	
	If SmIsFat() .AND. lBsSolid
		nDescOld := aNfItem[nItem][IT_DESCONTO]
		aNfItem[nItem][IT_DESCONTO] := nDescLivre
		If TemDescZFM() .AND. nDescOld != aNfItem[nItem][IT_DESCZF]
			aNfItem[nItem][IT_DESCZF] := nDescLivre
		ElseIf nDescOld == aNfItem[nItem][IT_DESCZF]
			aNfItem[nItem][IT_DESCONTO] := nDescOld
		EndIF
	ElseIf !SmIsFat()
		aNfItem[nItem][IT_DESCZF] := aNfItem[NiTEM][IT_DESCZFI] + aNfItem[NiTEM][IT_DESCZFP] + aNfItem[NiTEM][IT_DESCZFC]
		aNfItem[nItem][IT_DESCONTO] := nDescLivre + aNfItem[NiTEM][IT_DESCZF]
	EndIf
	
	If aNfItem[NiTEM][IT_DESCZF] > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mensagem  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
		If aNfItem[nItem][nDescZF]>0 .And. nDescZFOld == 0
			If !IsInCallStack("SM4M090")
				oModel:= FwModelActive()
			
				If oModel:GetId() == "SM4M010"
					If !("DESCONTO SUFRAMA" $ oModel:GetValue("SC5MASTER", "C5_MENNOTA"))
						 oModel:LoadValue("SC5MASTER", "C5_MENNOTA", AllTrim(oModel:GetValue("SC5MASTER", "C5_MENNOTA"))+"DESCONTO SUFRAMA")
					EndIf
				ElseIf oModel:GetId() == "SM4M030"
					If !("DESCONTO SUFRAMA" $ oModel:GetValue("SF2MASTER", "F2_MENNOTA"))
						 oModel:LoadValue("SF2MASTER", "F2_MENNOTA", AllTrim(oModel:GetValue("SF2MASTER", "F2_MENNOTA"))+"DESCONTO SUFRAMA")
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DescontZF ºAutor  ³ Flúvio             º Data ³  12/16/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Não permitir desconto em % quando o sistema estiver        º±±
±±º          ³ utilizando o descoto SURAMA, do ICMS.                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMALLXFIS                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function DescontZF(cITem)
Local lRet:=.T.

If aNfCab[NF_SUFRAMA]
	HELP(2,"SUFRAMA",STR0029,"")
	lRet:=.F.
EndIf

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MaFisCFO ³ Autor ³ Edson Maricate        ³ Data ³13.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Processa o Codigo Fiscal do item especificado               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpC1 := MaFisCFO(ExpN1,ExpC2,[ExpA1])                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item                                                 ³±±
±±³          ³ExpC2: Codigo Fiscal Original ( Opcional )                  ³±±
±±³          ³ExpA1: Array de parametros opcional a ser enviado quando    ³±±
±±³          ³a funcao e chamada de fora da matxfis. Estrutura:           ³±±
±±³          ³  1 - Identificador do parametro ( mnemonico )              ³±±
±±³          ³  2 - Conteudo                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1: Codigo Fiscal de Operacao                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisCFO(nItem,cAuxCF,aDados)
Local cCfo	:= IIf(cAuxCF==Nil,aTes[TS_CF],cAuxCF)
Local cRetCF:= ""

Local cOperNf   := ""
Local cTpCliFor := ""
Local cUfOrigem := ""
Local cUfDest   := ""
Local cTpComp   := ""
Local cMvEstado := ""
Local cInscri   := ""
Local cRestoCfo := ""

Local lInscrito := .T.

Local nLoop     := 0       

If _defined("IT_CF", nItem)
	Return
EndIf

If Empty( cCfo )

	cRetCfo := cCfo 

Else 

	If ValType( aDados ) == "A"
		For nLoop := 1 To Len( aDados )
			Do Case
			Case aDados[ nLoop, 1 ] == "OPERNF"
				cOperNF   := aDados[ nLoop, 2 ]		
			Case aDados[ nLoop, 1 ] == "TPCLIFOR"
				cTpCliFor := aDados[ nLoop, 2 ]				
			Case aDados[ nLoop, 1 ] == "UFORIGEM"
				cUfOrigem := aDados[ nLoop, 2 ]
			Case aDados[ nLoop, 1 ] == "UFDEST"
				cUfDest   := aDados[ nLoop, 2 ]
			Case aDados[ nLoop, 1 ] == "TPCOMP"					
				cTpComp   := aDados[ nLoop, 2 ]	
			Case aDados[ nLoop, 1 ] == "INSCR"
				cInscri   := aDados[ nLoop, 2 ]
				lInscrito := !(Empty(cInscri).Or."ISENT" $ cInscri)
			EndCase	
		Next nLoop
	
		cMvEstado := MV_ESTADO
	Else	
		cOperNf     := aNfCab[NF_OPERNF]
		cTpCliFor   := aNfCab[NF_TPCLIFOR]
		cUfOrigem   := aNfCab[NF_UFORIGEM]
		cUfDest     := aNfCab[NF_UFDEST]
		cTpComp     := aNfCab[NF_TPCOMP]
		cMvEstado   := MV_ESTADO
		lInscrito   := !( aNfCab[NF_LINSCR] ) 	
	EndIf
	
	cRestoCfo := SubStr(cCfo,2,Len(cCfo)-1)
	
	If cPaisLoc=="BRA"
		If SubStr(cCfo,1,3) == "999" .Or. SubStr(cCfo,1,3) == "000" .Or. SubStr(cCfo,1,4) $ "1601#1602#5601#5602"
			cRetCF := cCfo
		Else
			If cOperNf == "E"
				If cUfOrigem == "EX" .Or. cTpCliFor == "5"
					cRetCF := "3"
				Else
					If cUfOrigem == cMvEstado
						cRetCF := "1"
					Else
						cRetCF := "2"
					EndIf
				EndIf
			Else
				If cUfDest == cMvEstado .And. cTpCliFor <> "5"
					cRetCF := "5"
					/*If !(lInscrito)
						If AllTrim( cRestoCfo ) == "102"
							// altera o final do CFO de 102 para 108
							cRestoCfo := "108"
						ElseIf AllTrim( cRestoCfo ) == "101"
							// altera o final do CFO de 101 para 107
							cRestoCfo := "107"
						EndIf
					EndIf*/
				ElseIf cTpCliFor <> "5"
					If SubStr(cCfo,1,1) == "7" //CFOP 7.XXX
						cRetCF := "7"
					Else
						cRetCF := "6"
					EndIf
					If !(lInscrito) .And. (SubStr(cCfo,1,1) <> "7")//CFOP 7.XXX
						If AllTrim( cRestoCfo ) == "102"
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Caso seja operacao interestadual para nao inscritos        ³
							//³ altera o final do CFO de 102 para 108                      ³				
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							cRestoCfo := "108" + Space( Len( cRestoCfo ) - 3 )
						ElseIf AllTrim( cRestoCfo ) == "101"
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Caso seja operacao interestadual para nao inscritos        ³
							//³ altera o final do CFO de 101 para 107                      ³				
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							cRestoCfo := "107" + Space( Len( cRestoCfo ) - 3 )
						EndIf
					EndIf 						
				Else
					cRetCF := "7"
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento para Complemento de Frete                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTpComp == "F"
				//cRetCF += IIf(SubStr(cCfo,2,2)$"61/62/63/64/65",SubStr(cCfo,2,2),"62") CFO Antigo
				cRetCF += IIf(SubStr(cCfo,2,3)$"351/352/353/354/355/356",SubStr(cCfo,2,3),"352")
		
			Else
				cRetCF += cRestoCfo
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajuste do CFO para fora do estado quando for 4 digitos     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Left(cRetCf,4) == "6405"
			cRetCf := "6404"+SubStr(cRetCf,5)
		Endif	
	
	Else
		cRetCF:=Alltrim(cCfo)
	EndIf                   
	
EndIf	
	
If ValType( aDados ) <> "A"
	aNfItem[nItem][IT_CF]	:= PadR(cRetCF,Len(SF4->F4_CF))
Endif	

Return ( cRetCF )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisSomaIt³ Autor ³ Edson Maricate       ³ Data ³13.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Soma o valor do item no cabecalho da NF                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Item                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisSomaIt(nX,lSoma,cCampo)

Local nG
Local nY := 0
DEFAULT lSoma := .T.

If !MaFisCanSum()
	Return
EndIf

If !aNfItem[nX][IT_DELETED]
	If lSoma
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os campos totalizadores.                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		aNfCab[NF_DESCONTO]	+= aNfItem[nX][IT_DESCONTO] 
		aNfCab[NF_FRETE]	+= aNfItem[nX][IT_FRETE]
		aNfCab[NF_DESPESA]	+= aNfItem[nX][IT_DESPESA]
		aNfCab[NF_OUTDESP]	+= aNfItem[nX][IT_OUTDESP]
		aNfCab[NF_SEGURO]	+= aNfItem[nX][IT_SEGURO]
		aNfCab[NF_AUTONOMO]	+= aNfItem[nX][IT_AUTONOMO]
		aNfCab[NF_BASEICM]	+= aNfItem[nX][IT_BASEICM]
		aNfCab[NF_VALICM]	+= aNfItem[nX][IT_VALICM]
		If !EMPTY(aNfItem[nX][IT_TES]) .AND. !(POSICIONE("SF4", 1, aNfItem[nX][IT_TES], "F4_DUPLIC") == "1" .Or. GetMV("MV_STBONIF"))
			aNfCab[NF_BASESOL]	+= 0
			aNfCab[NF_VALSOL]		+= 0
		Else
			aNfCab[NF_BASESOL]	+= aNfItem[nX][IT_BASESOL]
			aNfCab[NF_VALSOL]		+= aNfItem[nX][IT_VALSOL]
		EndIf
		aNfCab[NF_BICMORI]	+= aNfItem[nX][IT_BICMORI]
		aNfCab[NF_VALCMP]	+= aNfItem[nX][IT_VALCMP]
		aNfCab[NF_BASEIPI]	+= aNfItem[nX][IT_BASEIPI]
		aNfCab[NF_BIPIORI]	+= aNfitem[nX][IT_BIPIORI]
		aNfCab[NF_VALIPI]	+= aNfItem[nX][IT_VALIPI]
		aNfCab[NF_TOTAL]	+= aNfItem[nX][IT_TOTAL]
		aNfCab[NF_TOTTAX]	+= aNfItem[nX][IT_TOTTAX]
		aNfCab[NF_VALMERC]	+= aNfItem[nX][IT_VALMERC]-aNfItem[nX][IT_VNAGREG]
		aNfCab[NF_VNAGREG]  += aNfItem[nX][IT_VNAGREG]
		aNfCab[NF_FUNRURAL]	+= aNfItem[nX][IT_FUNRURAL]
		aNfCab[NF_BASEIRR]	+= aNfItem[nX][IT_BASEIRR]
		aNfCab[NF_VALIRR]	+= aNfItem[nX][IT_VALIRR]
		aNfCab[NF_BASEINS]	+= aNfItem[nX][IT_BASEINS]
		aNfCab[NF_VALINS]	+= aNfItem[nX][IT_VALINS]
		aNfCab[NF_BASEISS]	+= aNfItem[nX][IT_BASEISS]
		aNfCab[NF_VALISS]	+= aNfItem[nX][IT_VALISS]
		aNfCab[NF_BASEDUP]	+= aNfItem[nX][IT_BASEDUP]
		aNfCab[NF_DESCZF]	+= aNfItem[nX][IT_DESCZF]
		aNfCab[NF_PESO]		+= aNfItem[nX][IT_PESO]
		aNfCab[NF_ICMFRETE]	+= aNfItem[nX][IT_ICMFRETE]
		aNfCab[NF_BSFRETE]	+= aNfItem[nX][IT_BSFRETE]
		aNfCab[NF_BASEICA]	+= aNfItem[nX][IT_BASEICA]
		aNfCab[NF_VALICA]	+= aNfItem[nX][IT_VALICA]
		aNfCab[NF_BASECFR]	+= aNfItem[nX][IT_BASECFR]
		aNfCab[NF_VALCFR]	+= aNfItem[nX][IT_VALCFR]
		aNfCab[NF_BASEPSR]	+= aNfItem[nX][IT_BASEPSR]
		aNfCab[NF_VALPSR]	+= aNfItem[nX][IT_VALPSR]

		aNfCab[NF_BASEPIS] += aNfItem[nX][IT_BASEPIS]
		aNfCab[NF_VALPIS]  += aNfItem[nX][IT_VALPIS]
		aNfCab[NF_BASECOF] += aNfItem[nX][IT_BASECOF]
		aNfCab[NF_VALCOF]  += aNfItem[nX][IT_VALCOF]
		aNfCab[NF_ICMSDIF] += aNfItem[nX][IT_ICMSDIF]

		aNfCab[NF_BASECSL]	+= aNfItem[nX][IT_BASECSL]
		aNfCab[NF_VALCSL]	+= aNfItem[nX][IT_VALCSL]
		If cPaisLoc != "BRA"
		    For nG:=1 To NMAXIV
			   aNfCab[NF_BASEIMP][nG] += aNfItem[nX][IT_BASEIMP][nG]
			   aNfCab[NF_VALIMP][nG]  += aNfItem[nX][IT_VALIMP][nG]
		    Next nG			
		EndIf
		aNfCab[NF_BDUPMERC] += aNfItem[nX][IT_BDUPMERC]
		aNfCab[NF_VALICSN]  += aNfItem[nX][IT_VALICSN]
		aNfCab[NF_BASICSN]  += aNfItem[nX][IT_BASICSN]
		If aTes[TS_INCSOL] = "A" .Or. aTes[TS_INCSOL] = "D"
			aNfCab[NF_TOTAL] -= aNfItem[nX][IT_VALSOL]
        	aNfCab[NF_BASESOL] = 0  
        	aNfCab[NF_VALSOL]  = 0
		EndIf
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os campos totalizadores.                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aNfCab[NF_DESCONTO]	-= aNfItem[nX][IT_DESCONTO]
		aNfCab[NF_FRETE]	-= aNfItem[nX][IT_FRETE]
		aNfCab[NF_DESPESA]	-= aNfItem[nX][IT_DESPESA]
		aNfCab[NF_OUTDESP]	-= aNfItem[nX][IT_OUTDESP]
		aNfCab[NF_SEGURO]	-= aNfItem[nX][IT_SEGURO]
		aNfCab[NF_AUTONOMO]	-= aNfItem[nX][IT_AUTONOMO]
		aNfCab[NF_BASEICM]	-= aNfItem[nX][IT_BASEICM]
		aNfCab[NF_VALICM]	-= aNfItem[nX][IT_VALICM]
		aNfCab[NF_BASESOL]	-= aNfItem[nX][IT_BASESOL]
		aNfCab[NF_VALSOL]	-= aNfItem[nX][IT_VALSOL]
		aNfCab[NF_BICMORI]	-= aNfItem[nX][IT_BICMORI]
		aNfCab[NF_VALCMP]	-= aNfItem[nX][IT_VALCMP]
		aNfCab[NF_BASEIPI]	-= aNfItem[nX][IT_BASEIPI]
		aNfCab[NF_BIPIORI]	-= aNfitem[nX][IT_BIPIORI]
		aNfCab[NF_VALIPI]	-= aNfItem[nX][IT_VALIPI]
		aNfCab[NF_TOTAL]	-= aNfItem[nX][IT_TOTAL]
		aNfCab[NF_TOTTAX]	-= aNfItem[nX][IT_TOTTAX] 
		aNfCab[NF_VALMERC]	-= aNfItem[nX][IT_VALMERC]-aNfItem[nX][IT_VNAGREG]
		aNfCab[NF_VNAGREG] -= aNfItem[nX][IT_VNAGREG]
		aNfCab[NF_FUNRURAL]	-= aNfItem[nX][IT_FUNRURAL]
		aNfCab[NF_BASEIRR]	-= aNfItem[nX][IT_BASEIRR]
		aNfCab[NF_VALIRR]	-= aNfItem[nX][IT_VALIRR]
		aNfCab[NF_BASEINS]	-= aNfItem[nX][IT_BASEINS]
		aNfCab[NF_VALINS]	-= aNfItem[nX][IT_VALINS]
		aNfCab[NF_BASEISS]	-= aNfItem[nX][IT_BASEISS]
		aNfCab[NF_VALISS]	-= aNfItem[nX][IT_VALISS]
		aNfCab[NF_BASEDUP]	-= aNfItem[nX][IT_BASEDUP]
		aNfCab[NF_DESCZF]	-= aNfItem[nX][IT_DESCZF]
		aNfCab[NF_PESO]		-= aNfItem[nX][IT_PESO]
		aNfCab[NF_ICMFRETE]	-= aNfItem[nX][IT_ICMFRETE]
		aNfCab[NF_BSFRETE]	-= aNfItem[nX][IT_BSFRETE]
		aNfCab[NF_BASEICA]	-= aNfItem[nX][IT_BASEICA]
		aNfCab[NF_VALICA]	-= aNfItem[nX][IT_VALICA]
		aNfCab[NF_BASECFR]	-= aNfItem[nX][IT_BASECFR]
		aNfCab[NF_VALCFR]	-= aNfItem[nX][IT_VALCFR]
		aNfCab[NF_BASEPSR]	-= aNfItem[nX][IT_BASEPSR]
		aNfCab[NF_VALPSR]	-= aNfItem[nX][IT_VALPSR]
		
		aNfCab[NF_BASEPIS] -= aNfItem[nX][IT_BASEPIS]
		aNfCab[NF_VALPIS]  -= aNfItem[nX][IT_VALPIS]		
		aNfCab[NF_BASECOF] -= aNfItem[nX][IT_BASECOF]
		aNfCab[NF_VALCOF]  -= aNfItem[nX][IT_VALCOF]
		aNfCab[NF_ICMSDIF] -= aNfItem[nX][IT_ICMSDIF]		

		aNfCab[NF_BASECSL]	-= aNfItem[nX][IT_BASECSL]
		aNfCab[NF_VALCSL]	-= aNfItem[nX][IT_VALCSL]
		If cPaisLoc != "BRA"
		    For nG:=1 To NMAXIV
			   aNfCab[NF_BASEIMP][nG] -= aNfItem[nX][IT_BASEIMP][nG]
			   aNfCab[NF_VALIMP][nG]  -= aNfItem[nX][IT_VALIMP][nG]
		    Next nG			
		EndIf
		aNfCab[NF_BDUPMERC] -= aNfItem[nX][IT_BDUPMERC]
		aNfCab[NF_VALICSN]  -= aNfItem[nX][IT_VALICSN]
		aNfCab[NF_BASICSN]  -= aNfItem[nX][IT_BASICSN] 
		If aTes[TS_INCSOL] = "A" .Or. aTes[TS_INCSOL] = "A"
			aNfCab[NF_TOTAL] += aNfItem[nX][IT_VALSOL]
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclui a linha para inclusao de Impostos.                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aNfCab[NF_INSIMP]
		If aScan(aNfCab[NF_IMPOSTOS],{|x| x[6] == "NEW"  }) == 0
			aAdd(aNfCab[NF_IMPOSTOS],{'...','  ',0,0,0,'NEW'})
		EndIf
		If aScan(aNfCab[NF_IMPOSTOS2],{|x| x[5] == "NEW"  }) == 0
			aAdd(aNfCab[NF_IMPOSTOS2],{'...','  ',0,0,'NEW'})
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do array NF_IMPOSTOS contando o rodape e todos os impostos calculados³
	//³ ICMS,IPI,INSS,ICMS RETIDO,ICMS COMP,ISS,IR    Impostos Argentina,Chile,Etc    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aNfItem[nX][IT_BASEICM]<>0 .Or. aNfItem[nX][IT_VALICM]<>0
		MaFisResumo(aNfItem[nX][IT_BASEICM],aNfItem[nX][IT_ALIQICM],aNfItem[nX][IT_VALICM],;
			'ICM','I.C.M.S.','ICM',,,lSoma)
	EndIf
	If aNfItem[nX][IT_BASEIPI]<>0 .Or. aNfItem[nX][IT_VALIPI]<>0
		MaFisResumo(aNfItem[nX][IT_BASEIPI],aNfItem[nX][IT_ALIQIPI],aNfItem[nX][IT_VALIPI],;
			'IPI','IPI ','IPI',,,lSoma)
	EndIf
	If aNfItem[nX][IT_BASEICA]<>0 .Or. aNfItem[nX][IT_VALICA]<>0
		MaFisResumo(aNfItem[nX][IT_BASEICA],aNfItem[nX][IT_ALIQICM],aNfItem[nX][IT_VALICA],;
			'ICA','I.C.M.S. ref. Frete Autonomo','ICA',,,lSoma)
	EndIf
	If aNfItem[nX][IT_BASESOL]<>0 .Or. aNfItem[nX][IT_VALSOL]<>0
		MaFisResumo(aNfItem[nX][IT_BASESOL],aNfItem[nX][IT_ALIQSOL],aNfItem[nX][IT_VALSOL],;
			'ICR','ICMS Retido ','SOL',,,lSoma)
	EndIf
	If aNfItem[nX][IT_VALCMP]<>0
		MaFisResumo(aNfItem[nX][IT_BASEICM],aNfItem[nX][IT_ALIQCMP],aNfItem[nX][IT_VALCMP],;
			'ICC','ICMS Complementar ','CMP',,,lSoma)
	EndIf
	If aNfItem[nX][IT_BASEISS]<>0 .Or. aNfItem[nX][IT_VALISS]<>0
		MaFisResumo(aNfItem[nX][IT_BASEISS],aNfItem[nX][IT_ALIQISS],aNfItem[nX][IT_VALISS],;
			'ISS','ISS Imposto sobre servico ','ISS',,,lSoma)
	EndIf
	If aNfItem[nX][IT_BASEIRR]<>0 .Or. aNfItem[nX][IT_VALIRR]<>0
		MaFisResumo(aNfItem[nX][IT_BASEIRR],aNfItem[nX][IT_ALIQIRR],aNfItem[nX][IT_VALIRR],;
			'IRR','IRRF Imposto de renda ','IRR',,,lSoma)
	EndIf
	If aNfItem[nX][IT_BASEINS]<>0 .Or. aNfItem[nX][IT_VALINS]<>0
		MaFisResumo(aNfItem[nX][IT_BASEINS],aNfItem[nX][IT_ALIQINS],aNfItem[nX][IT_VALINS],;
			'INS','INSS ','INS',,,lSoma)
	EndIf
	
//	If aNfItem[nX][IT_BASECFR]<>0 .Or. aNfItem[nX][IT_VALCFR]<>0
//		MaFisResumo(aNfItem[nX][IT_BASECFR],aNfItem[nX][IT_ALIQCFR],aNfItem[nX][IT_VALCFR],;
//			'CFR','COFINS via retencao','CFR',,,lSoma)
//	EndIf
	
	If aNfItem[nX][IT_BASECSL]<>0 .Or. aNfItem[nX][IT_VALCSL]<>0
		MaFisResumo(aNfItem[nX][IT_BASECSL],aNfItem[nX][IT_ALIQCSL],aNfItem[nX][IT_VALCSL],;
			'CSL','CSLL ','CSL',,,lSoma)
	EndIf
	
//	If aNfItem[nX][IT_BASEPSR]<>0 .Or. aNfItem[nX][IT_VALPSR]<>0
//		MaFisResumo(aNfItem[nX][IT_BASEPSR],aNfItem[nX][IT_ALIQPSR],aNfItem[nX][IT_VALPSR],;
//			'PSR','P.I.S. via retencao','PSR',,,lSoma)
//	EndIf
	
	If aNfItem[nX][IT_FUNRURAL]<>0
		MaFisResumo(0,aNfItem[nX][IT_PERFUN],aNfItem[nX][IT_FUNRURAL],;
			'FRU','FUNRURAL ','RUR',.T.,,lSoma)
	EndIf
	If aNfItem[nx][IT_BASEPIS]<>0 .Or. aNfItem[nx][IT_VALPIS]<>0
		MaFisResumo(aNfItem[nx][IT_BASEPIS],aNfItem[nx][IT_ALIQPIS],aNfItem[nx][IT_VALPIS],;
			'PIS','PIS/Pasep','PIS',,,lSoma)
	EndIf
	If aNfItem[nx][IT_BASECOF]<>0 .Or. aNfItem[nx][IT_VALCOF]<>0
		MaFisResumo(aNfItem[nx][IT_BASECOF],aNfItem[nx][IT_ALIQCOF],aNfItem[nx][IT_VALCOF],;
			'COF','COFINS','COF',,,lSoma)
	EndIf

	If aNfItem[nX][IT_BASEICM]> 0 .And. aNfItem[nX][IT_VALICSN]<>0
		MaFisResumo(aNfItem[nX][IT_BASEICM],MV_ALICMSN,aNfItem[nX][IT_VALICSN],;
			'ICSN','ICMS Simples Nacional','ICSN',,,lSoma)
	EndIf
	
	If cPaisLoc != "BRA"
	    For nG:=1 To NMAXIV
		   If aNfItem[nX][IT_BASEIMP][nG]<>0 .Or. aNfItem[nX][IT_VALIMP][nG]<>0
			  MaFisResumo(aNfItem[nX][IT_BASEIMP][nG],aNfItem[nX][IT_ALIQIMP][nG],aNfItem[nX][IT_VALIMP][nG],;
				          aNfItem[nX][IT_DESCIV][nG][1],aNfItem[nX][IT_DESCIV][nG][2],"IV"+NumCpoImpVar(nG),,,lSoma)
		   EndIf
	    Next nG		
	EndIf
	MaFisLFToLivro(nX,@aAuxOri,lSoma)
	If !lSoma
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa a correcao nos arredondamentos.                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY := 1 to aItemRef:Size
			If aItemRef:aValues[nY][4]
				If ValType(aItemRef:aValues[nY][2]) == "A"
					If aItemDec[nX][1][nY]<>0
						aNfItem[nX][aItemRef:aValues[nY][2][1]][aItemRef:aValues[nY][2][2]] -= aItemDec[nX][1][nY]
						If !(!Empty(cCampo) .And. cCampo == aItemRef:aValues[nY][1])
							aSaveDec[nY] += aItemDec[nX][1][nY]
						EndIf
					Else
						aNfItem[nX][aItemRef:aValues[nY][2][1]][aItemRef:aValues[nY][2][2]] += aItemDec[nX][2][nY]
						aSaveDec[nY] -= aItemDec[nX][2][nY]
					EndIf
					aItemDec[nX][1][nY]:= 0
					aItemDec[nX][2][nY]:= 0
				Else
					If aItemDec[nX][1][nY]<>0
						aNfItem[nX][Val(aItemRef:aValues[nY][2])] -= aItemDec[nX][1][nY]
						If !(!Empty(cCampo) .And. cCampo == aItemRef:aValues[nY][1])
							aSaveDec[nY] += aItemDec[nX][1][nY]
						EndIf

					Else
						aNfItem[nX][Val(aItemRef:aValues[nY][2])] += aItemDec[nX][2][nY]
						aSaveDec[nY] -= aItemDec[nX][2][nY]
					EndIf
					aItemDec[nX][1][nY]:= 0
					aItemDec[nX][2][nY]:= 0
				EndIf
			EndIf
		Next nY
	EndIf
EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MaFisAtuCab ³ Autor ³ Edson Maricate        ³ Data ³13.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza os valores totais do cabecalho da NF              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisAtuCab()
Local nX,nY
Local nLF	:= 0

If !MaFisCanSum()
	Return
EndIf

aAuxOri				:= {}
aNfCab[NF_DESCONTO]	:= 0
aNfCab[NF_FRETE]	:= 0
aNfCab[NF_DESPESA]	:= 0
aNfCab[NF_OUTDESP]	:= 0
aNfCab[NF_SEGURO]	:= 0
aNfCab[NF_AUTONOMO]	:= 0
aNfCab[NF_ICMS]		:= {0,0,0,0,0, 0,0,0,0}
aNfCab[NF_IPI]		:= {0,0,0}
aNfCab[NF_TOTAL]	:= 0
aNfCab[NF_TOTTAX]	:= 0
aNfCab[NF_VALMERC]	:= 0
aNfCab[NF_VNAGREG]  :=0
aNfCab[NF_FUNRURAL]	:= 0
aNfCab[NF_LIVRO]	:= {}
aNfCab[NF_BASEIRR]	:= 0
aNfCab[NF_VALIRR]	:= 0
aNfCab[NF_BASEINS] := 0
aNfCab[NF_VALINS]	:= 0
aNfCab[NF_BASEISS] 	:= 0
aNfCab[NF_VALISS]	:= 0
aNfCab[NF_IMPOSTOS]	:= {{'...','  ',0,0,0,'NEW'}}
aNfCab[NF_IMPOSTOS2]:=  {{'...','  ',0,0,'NEW'}}
aNfCab[NF_BASEDUP]	:= 0
aNfCab[NF_DESCZF]	:= 0
aNfCab[NF_BASEIMP]	:= Array(NMAXIV)
aNfCab[NF_BASEIMP]	:= Afill(aNfCab[NF_BASEIMP],0)
aNfCab[NF_VALIMP]	:= Array(NMAXIV)
aNfCab[NF_VALIMP]	:= Afill(aNfCab[NF_VALIMP],0)
aNfCab[NF_PESO]		:= 0
aNfCab[NF_ICMFRETE]	:= 0
aNfCab[NF_BSFRETE]	:= 0
aNfCab[NF_BASEICA]	:= 0
aNfCab[NF_VALICA]	:= 0
aNfCab[NF_BASECFR]	:= 0
aNfCab[NF_VALCFR]	:= 0
aNfCab[NF_BASECSL]	:= 0
aNfCab[NF_VALCSL]	:= 0
aNfCab[NF_BASEPSR]	:= 0
aNfCab[NF_VALPSR]	:= 0

aNfCab[NF_BASEPIS]	:= 0
aNfCab[NF_VALPIS]	:= 0
aNfCab[NF_BASECOF]	:= 0
aNfCab[NF_VALCOF]	:= 0
aNfCab[NF_MINIMP]	:=Array(NMAXIV)
aNfCab[NF_MINIMP]	:=Afill(aNfCab[NF_MINIMP],0)
aNfCab[NF_BDUPMERC]	:= 0
aNfCab[NF_VALICSN] := 0
aNfCab[NF_BASICSN] := 0
aNfCab[NF_ICMSDIF] := 0

For nX	:= 1 to Len(aNfItem)
	MaFisSomaIt(nX)
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa a correcao nos arredondamentos no Cabecalho e Livros Fiscais   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aNfCab)
	If ValType(aNfCab[nX]) == "N"
		aNfCab[nX] := NoRound(aNfCab[nX],2,,10)
	EndIf
Next
For nLf := 1 to Len(aNfCab[NF_LIVRO])
	For nY	:= 1 to Len(aNfCab[NF_LIVRO][nLf])
		If !AllTrim(StrZero(nY,2))$"01#02#12#15#16#18#20#23#24#31#32#33#35#36#42#43#44#45#46#47#48#51#52#53#58#61#71"
			aNfCab[NF_LIVRO][nLF][nY] := NoRound(aNfCab[NF_LIVRO][nLF][nY],2,,10)
		EndIf
	Next
Next

If bFisRefresh <> Nil
	Eval(bFisRefresh)
EndIf

If bLivroRefresh <> Nil
	Eval(bLivroRefresh)
EndIf

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |MaIt3Cab  ºAutor  ³Daniel A.M.Moreira  º Data ³  22/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza os valores totais do cabecalho da NF, sem chamar   º±±
±±º          ³refresh de tela.                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FIRST                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MaIt3Cab()
Local nX,nY
Local nLF	:= 0

aAuxOri				:= {}
aNfCab[NF_DESCONTO]	:= 0
aNfCab[NF_FRETE]	:= 0
aNfCab[NF_DESPESA]	:= 0
aNfCab[NF_OUTDESP]	:= 0
aNfCab[NF_SEGURO]	:= 0
aNfCab[NF_AUTONOMO]	:= 0
aNfCab[NF_ICMS]		:= {0,0,0,0,0, 0,0,0,0}
aNfCab[NF_IPI]		:= {0,0,0}
aNfCab[NF_TOTAL]	:= 0
aNfCab[NF_TOTTAX]	:= 0
aNfCab[NF_VALMERC]	:= 0
aNfCab[NF_VNAGREG]  :=0
aNfCab[NF_FUNRURAL]	:= 0
aNfCab[NF_LIVRO]	:= {}
aNfCab[NF_BASEIRR]	:= 0
aNfCab[NF_VALIRR]	:= 0
aNfCab[NF_BASEINS] := 0
aNfCab[NF_VALINS]	:= 0
aNfCab[NF_BASEISS] 	:= 0
aNfCab[NF_VALISS]	:= 0
aNfCab[NF_IMPOSTOS]	:= {{'...','  ',0,0,0,'NEW'}}
aNfCab[NF_IMPOSTOS2]:=  {{'...','  ',0,0,'NEW'}}
aNfCab[NF_BASEDUP]	:= 0
aNfCab[NF_DESCZF]	:= 0
aNfCab[NF_BASEIMP]	:= Array(NMAXIV)
aNfCab[NF_BASEIMP]	:= Afill(aNfCab[NF_BASEIMP],0)
aNfCab[NF_VALIMP]	:= Array(NMAXIV)
aNfCab[NF_VALIMP]	:= Afill(aNfCab[NF_VALIMP],0)
aNfCab[NF_PESO]		:= 0
aNfCab[NF_ICMFRETE]	:= 0
aNfCab[NF_BSFRETE]	:= 0
aNfCab[NF_BASEICA]	:= 0
aNfCab[NF_VALICA]	:= 0
aNfCab[NF_BASECFR]	:= 0
aNfCab[NF_VALCFR]	:= 0
aNfCab[NF_BASECSL]	:= 0
aNfCab[NF_VALCSL]	:= 0
aNfCab[NF_BASEPSR]	:= 0
aNfCab[NF_VALPSR]	:= 0

aNfCab[NF_BASEPIS]	:= 0
aNfCab[NF_VALPIS]	:= 0
aNfCab[NF_BASECOF]	:= 0
aNfCab[NF_VALCOF]	:= 0
aNfCab[NF_MINIMP]	:=Array(NMAXIV)
aNfCab[NF_MINIMP]	:=Afill(aNfCab[NF_MINIMP],0)

If MaFisCanSum()
	For nX	:= 1 to Len(aNfItem)
		MaFisSomaIt(nX)
	Next
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa a correcao nos arredondamentos no Cabecalho e Livros Fiscais   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aNfCab)
	If ValType(aNfCab[nX]) == "N"
		aNfCab[nX] := NoRound(aNfCab[nX],2,,10)
	EndIf
Next
For nLf := 1 to Len(aNfCab[NF_LIVRO])
	For nY	:= 1 to Len(aNfCab[NF_LIVRO][nLf])
		If !AllTrim(StrZero(nY,2))$"01#02#12#15#16#18#20#23#24#31#32#33#35#36#42#43#44#45#46#47#48#51#52#53#58#61#71"
			aNfCab[NF_LIVRO][nLF][nY] := NoRound(aNfCab[NF_LIVRO][nLF][nY],2,,10)
		EndIf
	Next
Next

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MaFisVTot ³ Autor ³                       ³ Data ³  .  .    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisVTot(nItem)
Local nImp     := 0
Local nImposto := 0
Local nI       := 0
Local nBPis    := 0
Local nBCofins := 0
Local nBCSLL   := 0
Local nPos     := 0
Local nValPCC  := 0
Local lRetemPCC
Local oModel
Local lAliqRed	:= MV_ALIQRED

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor total                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Do Case
Case aNfCab[NF_TIPONF] == "P"

	aNfItem[nItem][IT_TOTAL] := aNfItem[nItem][IT_FRETE] + ;
								aNfItem[nItem][IT_DESPESA] + ;
								aNfItem[nItem][IT_OUTDESP]+ ;
								aNfItem[nItem][IT_SEGURO] + ;
								aNfItem[nItem][IT_VALIPI] + ;
								IIf(aTes[TS_IITOT] =="N",0,aNfItem[nItem][IT_VALII]) + ;
								IIf(aTes[TS_INCSOL] =="N",0,aNfItem[nItem][IT_VALSOL]) - ;
								aNfItem[nItem][IT_DESCONTO] + ;
								aNfItem[nItem][IT_VALEMB] + ;
								aNfItem[nItem][IT_VALICA] - ;
								IIf(aTes[TS_RETISS] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALISS],0),0) - ;
								IIf(aTes[TS_RETPIS] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALPIS],0),0) - ;
								IIf(aTes[TS_RETCOF] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALCOF],0),0) - ;
								IIf(aTes[TS_RETINS] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALINS],0),0) - ;
								IIf(aTes[TS_RETCSL] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALCSL],0),0) - ;
								IIf(aTes[TS_RETCSOC] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_FUNRURAL],0),0) -;
								IIf(aTes[TS_RETIRR] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALIRR],0),0)
	aNfItem[nItem][IT_TOTRET] := aNfItem[nItem][IT_FRETE] + ;
								aNfItem[nItem][IT_DESPESA] + ;
								aNfItem[nItem][IT_OUTDESP]+ ;
								aNfItem[nItem][IT_SEGURO] + ;
								aNfItem[nItem][IT_VALIPI] + ;
								IIf(aTes[TS_INCSOL] =="N",0,aNfItem[nItem][IT_VALSOL]) - ;
								aNfItem[nItem][IT_DESCONTO] + ;
								aNfItem[nItem][IT_VALEMB] + ;
								aNfItem[nItem][IT_VALICA]								
	aNfItem[nItem][IT_TOTTAX] := aNfItem[nItem][IT_VALIPI]+IIf(aTes[TS_INCSOL] =="N",0,aNfItem[nItem][IT_VALSOL])+aNfItem[nItem][IT_VALICA]
	aNfItem[nItem][IT_VNAGREG] := 0 // Valor nao agregado
Case aTes[TS_AGREG] == "N"
	aNfItem[nItem][IT_TOTAL] := aNfItem[nItem][IT_FRETE] + ;
								aNfItem[nItem][IT_DESPESA] + ;
								aNfItem[nItem][IT_OUTDESP]+ ;
								aNfItem[nItem][IT_SEGURO] + ;
								IIf(aTes[TS_IITOT] =="N",0,aNfItem[nItem][IT_VALII]) + ;
								IIf(aTes[TS_IPI] == 'R',0,aNfItem[nItem][IT_VALIPI]) + ;
								IIf(aTes[TS_INCSOL] =="N",0,aNfItem[nItem][IT_VALSOL]) - ;
								aNfItem[nItem][IT_DESCONTO] + ;
								aNfItem[nItem][IT_VALEMB] - ;
								IIf(aTes[TS_RETISS] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALISS],0),0) - ;
								IIf(aTes[TS_RETPIS] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALPIS],0),0) - ;
								IIf(aTes[TS_RETCOF] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALCOF],0),0) - ;
								IIf(aTes[TS_RETINS] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALINS],0),0) - ;
								IIf(aTes[TS_RETCSL] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALCSL],0),0) - ;
								IIf(aTes[TS_RETCSOC] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_FUNRURAL],0),0) - ;
								IIf(aTes[TS_RETIRR] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALIRR],0),0)
	aNfItem[nItem][IT_TOTRET] := aNfItem[nItem][IT_FRETE] + ;
								aNfItem[nItem][IT_DESPESA] + ;
								aNfItem[nItem][IT_OUTDESP]+ ;
								aNfItem[nItem][IT_SEGURO] + ;
								IIf(aTes[TS_IPI] == 'R',0,aNfItem[nItem][IT_VALIPI]) + ;
								IIf(aTes[TS_INCSOL] =="N",0,aNfItem[nItem][IT_VALSOL]) - ;
								aNfItem[nItem][IT_DESCONTO] + ;
								aNfItem[nItem][IT_VALEMB]
	aNfItem[nItem][IT_VNAGREG] := aNfItem[nItem][IT_VALMERC]
	aNfItem[nItem][IT_TOTTAX]	:= IIf(aTes[TS_IPI] == 'R',0,aNfItem[nItem][IT_VALIPI]) + IIf(aTes[TS_INCSOL] =="N",0,aNfItem[nItem][IT_VALSOL])
Case aTes[TS_AGREG] == "I"
	aNfItem[nItem][IT_TOTAL] := aNfItem[nItem][IT_VALMERC] + ; 		//15
								aNfItem[nItem][IT_FRETE] + ;		//11
								aNfItem[nItem][IT_DESPESA] + ;		//12
								aNfItem[nItem][IT_OUTDESP]+ ;      //74
								aNfItem[nItem][IT_SEGURO] + ;		//13
								IIf(aTes[TS_IITOT] =="N",0,aNfItem[nItem][IT_VALII]) + ;
								IIf(aTes[TS_IPI] == 'R',0,aNfItem[nItem][IT_VALIPI]) + ;	//4 - 6,2
								IIf(aTes[TS_INCSOL] =="N",0,aNfItem[nItem][IT_VALSOL]) - ;	//27 - 4,5 
								aNfItem[nItem][IT_DESCONTO] + ;		//10
								aNfItem[nItem][IT_VALICM] + ;   	//4,2
								aNfItem[nItem][IT_VALEMB] + ;		//27
								aNfItem[nItem][IT_VALICA] + ;		//4,11
								IIf(aTes[TS_INPISCO] == 'N',0,aNfItem[nItem][IT_VALPIS]) + ;	//46 - 55
								IIf(aTes[TS_INPISCO] == 'N',0,aNfItem[nItem][IT_VALCOF]) - ;	//46 - 58
								IIf(aTes[TS_RETISS] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALISS],0),0) - ;
								IIf(aTes[TS_RETPIS] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALPIS],0),0) - ;
								IIf(aTes[TS_RETCOF] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALCOF],0),0) - ;
								IIf(aTes[TS_RETINS] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALINS],0),0) - ;
								IIf(aTes[TS_RETCSL] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALCSL],0),0) - ;
								IIf(aTes[TS_RETCSOC] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_FUNRURAL],0),0)	-;
								IIf(aTes[TS_RETIRR] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALIRR],0),0)								
	aNfItem[nItem][IT_TOTRET] := aNfItem[nItem][IT_VALMERC] + ; 		//15
								aNfItem[nItem][IT_FRETE] + ;		//11
								aNfItem[nItem][IT_DESPESA] + ;		//12
								aNfItem[nItem][IT_OUTDESP]+ ;     //74
								aNfItem[nItem][IT_SEGURO] + ;		//13
								IIf(aTes[TS_IPI] == 'R',0,aNfItem[nItem][IT_VALIPI]) + ;	//4 - 6,2
								IIf(aTes[TS_INCSOL] =="N",0,aNfItem[nItem][IT_VALSOL]) - ;	//27 - 4,5 
								aNfItem[nItem][IT_DESCONTO] + ;		//10
								aNfItem[nItem][IT_VALICM] + ;   	//4,2
								aNfItem[nItem][IT_VALEMB] + ;		//27
								aNfItem[nItem][IT_VALICA]
	aNfItem[nItem][IT_TOTTAX]	:= IIf(aTes[TS_IPI] == 'R',0,aNfItem[nItem][IT_VALIPI])+ IIf(aTes[TS_INCSOL] =="N",0,aNfItem[nItem][IT_VALSOL])+	aNfItem[nItem][IT_VALICM]+aNfItem[nItem][IT_VALICA]+;
	IIf(aTes[TS_INPISCO] == 'N',0,aNfItem[nItem][IT_VALPIS])+IIf(aTes[TS_INPISCO] == 'N',0,aNfItem[nItem][IT_VALCOF])		
	aNfItem[nItem][IT_VNAGREG] := 0 // Valor nao agregado
OtherWise		
	aNfItem[nItem][IT_TOTAL] := aNfItem[nItem][IT_VALMERC] + ;
								aNfItem[nItem][IT_FRETE] + ;
								aNfItem[nItem][IT_DESPESA] + ;
								aNfItem[nItem][IT_OUTDESP]+ ;
								aNfItem[nItem][IT_SEGURO]+;
								IIf(aTes[TS_IITOT] =="N",0,aNfItem[nItem][IT_VALII]) + ;
								IIf(aTes[TS_IPI] == 'R',0,aNfItem[nItem][IT_VALIPI]) + ;
								IIf(aTes[TS_INCSOL] =="N",0,aNfItem[nItem][IT_VALSOL]) - ;
								aNfItem[nItem][IT_DESCONTO] + ;
								aNfItem[nItem][IT_VALEMB] + ;
								aNfItem[nItem][IT_VALICA] + ;
								IIf(aTes[TS_INPISCO] == 'N',0,aNfItem[nItem][IT_VALPIS]) + ;
								IIf(aTes[TS_INPISCO] == 'N',0,aNfItem[nItem][IT_VALCOF]) - ;
								IIf(aTes[TS_RETISS] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALISS],0),0) - ;
								IIf(aTes[TS_RETPIS] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALPIS],0),0) - ;
								IIf(aTes[TS_RETCOF] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALCOF],0),0) - ;
								IIf(aTes[TS_RETINS] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALINS],0),0) - ;
								IIf(aTes[TS_RETCSL] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALCSL],0),0) - ;
								IIf(aTes[TS_RETCSOC] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_FUNRURAL],0),0) -;
								IIf(aTes[TS_RETIRR] == "S",Iif(MV_TIPORET == "1",aNfItem[nItem][IT_VALIRR],0),0)
	aNfItem[nItem][IT_TOTRET] := aNfItem[nItem][IT_VALMERC] + ;
								aNfItem[nItem][IT_FRETE] + ;
								aNfItem[nItem][IT_DESPESA] + ;
								aNfItem[nItem][IT_OUTDESP]+ ;
								aNfItem[nItem][IT_SEGURO]+;
								IIf(aTes[TS_IPI] == 'R',0,aNfItem[nItem][IT_VALIPI]) + ;
								IIf(aTes[TS_INCSOL] =="N",0,aNfItem[nItem][IT_VALSOL]) - ;
								aNfItem[nItem][IT_DESCONTO] + ;
								aNfItem[nItem][IT_VALEMB] + ;
								aNfItem[nItem][IT_VALICA]
	aNfItem[nItem][IT_TOTTAX]	:= IIf(aTes[TS_IPI] == 'R',0,aNfItem[nItem][IT_VALIPI])+ IIf(aTes[TS_INCSOL] =="N",0,aNfItem[nItem][IT_VALSOL])+aNfItem[nItem][IT_VALICA]+IIf(aTes[TS_INPISCO] == 'N',0,aNfItem[nItem][IT_VALPIS])+IIf(aTes[TS_INPISCO] == 'N',0,aNfItem[nItem][IT_VALCOF])
	aNfItem[nItem][IT_VNAGREG] := 0 // Valor nao agregado
	If lAliqRed .AND. aTes[TS_RETCSL] == "S" .AND.;
		 MV_TIPORET == "1" .AND. POSICIONE("SB1",1,aNfItem[nItem][IT_PRODUTO], "SmProdField('REDCSLL')") <> 0
		aNfItem[nItem][IT_TOTAL] += aNfItem[nItem][IT_VALCSL]
		aNfItem[nItem][IT_TOTAL] -= ROUND((aNfItem[nItem][IT_BASECSL] *;
			 POSICIONE("SB1",1,aNfItem[nItem][IT_PRODUTO], "SmProdField('REDCSLL')")) / 100, 2)
	EndIf
	If lAliqRed .AND. aTes[TS_RETIRR] == "S" .AND.;
		 MV_TIPORET == "1" .AND. POSICIONE("SB1",1,aNfItem[nItem][IT_PRODUTO], "SmProdField('REDIRRF')") <> 0
		aNfItem[nItem][IT_TOTAL] += aNfItem[nItem][IT_VALIRR]
		aNfItem[nItem][IT_TOTAL] -= ROUND((aNfItem[nItem][IT_BASEIRR] *;
			 POSICIONE("SB1",1,aNfItem[nItem][IT_PRODUTO], "SmProdField('REDIRRF')")) / 100, 2)
	EndIf
EndCase

If aTES[TS_PICMDIF]<>0 .AND. aTes[TS_ICMSDIF]=="4"
	aNfItem[nItem][IT_TOTAL] += aNfItem[nItem][IT_ICMSDIF]
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor base das duplicatas                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aNfItem[nItem][IT_BASEDUP] := 0
aNfItem[nItem][IT_BDUPMERC] := 0
If aTes[TS_DUPLIC] <>"N" .And. aNfCab[NF_TIPONF]<>'B'
	If aNfCab[NF_TIPONF]<>'D'
		aNfItem[nItem][IT_BASEDUP] := aNfItem[nItem][IT_TOTAL]
	EndIf
	If aNFitem[nItem][IT_TIPONF ]=='I'
		aNfItem[nItem][IT_BASEDUP]	-= aNfItem[nItem][IT_VALICM]
	EndIf

	If aTES[TS_PICMDIF]<>0 .AND. aTes[TS_ICMSDIF]$" ,1,2" .And. aTES[TS_ICM] == "S" 
		aNfItem[nItem][IT_BASEDUP]	-= aNfItem[nItem][IT_ICMSDIF]
	EndIf		
	
	If aTes[TS_INCSOL]=="D"
		aNfItem[nItem][IT_BASEDUP]	-= aNfItem[nItem][IT_VALSOL]
	EndIf	

	aNfItem[nItem][IT_BDUPMERC] := aNfItem[nItem][IT_VALMERC]


	If MV_TIPORET == "2"
		nValBaseDUP :=  aNfItem[nItem][IT_BASEDUP]
		
		If !Empty(MV_VL13137) .And. ValType(MV_VL13137)== 'N'
			If aTes[TS_RETPIS] == "S" .AND. aTes[TS_RETCOF] == "S"	.AND. aTes[TS_RETCSL] == "S"
				nValPCC   := (aNfItem[nItem][IT_VALPIS]	 +  aNfItem[nItem][IT_VALCOF] + aNfItem[nItem][IT_VALCSL]) 
				lRetemPCC := nValPCC > MV_VL13137
				
				If lRetemPCC
					aNfItem[nItem][IT_BASEDUP] -= nValPCC
				EndIf
			EndIf
		Else
			If aTes[TS_RETPIS] == "S"
				aNfItem[nItem][IT_BASEDUP] -= aNfItem[nItem][IT_VALPIS]		
			EndIf
			If aTes[TS_RETCOF] == "S"		
				aNfItem[nItem][IT_BASEDUP] -= aNfItem[nItem][IT_VALCOF]
			EndIf
			If aTes[TS_RETCSL] == "S"
				aNfItem[nItem][IT_BASEDUP] -= aNfItem[nItem][IT_VALCSL]
				If lAliqRed .AND. POSICIONE("SB1",1,aNfItem[nItem][IT_PRODUTO], "SmProdField('REDCSLL')") <> 0
					aNfItem[nItem][IT_BASEDUP] += aNfItem[nItem][IT_VALCSL]
					aNfItem[nItem][IT_BASEDUP] -= ROUND((aNfItem[nItem][IT_BASECSL] *;
					 POSICIONE("SB1",1,aNfItem[nItem][IT_PRODUTO], "SmProdField('REDCSLL')")) / 100, 2)
				EndIf
			EndIf
		EndIf
		
		
		If aNfItem[nItem][IT_BASEDUP] < 0
			aNfItem[nItem][IT_BASEDUP] := nValBaseDUP 

			aNfItem[nItem][IT_VALPIS]  := 0
			aNfItem[nItem][IT_VALCOF]  := 0
			aNfItem[nItem][IT_VALCSL]  := 0			
			
			aNfItem[nItem][IT_BASEPIS]  := 0
			aNfItem[nItem][IT_BASECOF]  := 0
			aNfItem[nItem][IT_BASECSL]  := 0			
			
			For nI := 1 to Len(aNFBasRet)
				If Empty(aNFBasRet[nI][8])
					If aNFBasRet[nI][9] == 0  .Or. aNFBasRet[nI][9] == nItem
						aNFBasRet[nI][7] := .F.
						aNFBasRet[nI][9] := 0
					EndIf
				EndIf
			Next nI
			
			If aTes[TS_PISCOF] $ "1|3" .and. aTes[TS_RETPIS] == "S"
				nBPis    := aNfItem[nItem][IT_TOTAL]
			EndIf

			If aTes[TS_PISCOF] $ "2|3" .and. aTes[TS_RETCOF] == "S"		
				nBCofins := aNfItem[nItem][IT_TOTAL]
			EndIf

			If aTes[TS_CALCSL] == "S" .and. aTes[TS_RETCSL] == "S"	
				nBCSLL   := aNfItem[nItem][IT_TOTAL]
			EndIf

			oModel := SmModelActive()

			If (ValType(oModel) == "U" .Or. oModel:GetID() != "SM4M010")
				nPos := aScan(aNFBasRet, {|x| x[1]+x[2]+x[3] == SD2->( D2_FILIAL + D2_DOC + D2_SERIE )})
				
				If nPos == 0
					aAdd(aNFBasRet, {	xFilial("SD2"), ;  //1
										Str(nItem), 	;  //2
										"",	;  //3
										nBPis,;            //4
										nBCofins,;         //5
										nBCSLL,;           //6
										.F.,;              //7
										"",;  //8
										0;                 //9
										})
				Else 
					aNFBasRet[nPos][4] += nBPis
					aNFBasRet[nPos][5] += nBCofins
					aNFBasRet[nPos][6] += nBCSLL						
				EndIf						
			EndIf
			
		EndIf

		If aTes[TS_RETISS] == "S"
			aNfItem[nItem][IT_BASEDUP] -= aNfItem[nItem][IT_VALISS]
		EndIf
		If aTes[TS_RETINS] == "S"						
			aNfItem[nItem][IT_BASEDUP] -= aNfItem[nItem][IT_VALINS]
		EndIf
		
		If aTes[TS_RETIRR] == "S"
			aNfItem[nItem][IT_BASEDUP] -= aNfItem[nItem][IT_VALIRR]
			If lAliqRed .AND. POSICIONE("SB1",1,aNfItem[nItem][IT_PRODUTO], "SmProdField('REDIRRF')") <> 0
				aNfItem[nItem][IT_BASEDUP] += aNfItem[nItem][IT_VALIRR]
				aNfItem[nItem][IT_BASEDUP] -= ROUND((aNfItem[nItem][IT_BASEIRR] *;
				 POSICIONE("SB1",1,aNfItem[nItem][IT_PRODUTO], "SmProdField('REDIRRF')")) / 100, 2)
			EndIf
		EndIf
		
		If aTes[TS_RETCSOC] == "S"										
			aNfItem[nItem][IT_BASEDUP] -= aNfItem[nItem][IT_FUNRURAL]									
		EndIf
	EndIf
ElseIf aNfCab[NF_TIPONF]<>'B'
	If TemDup(aNfItem)
		aNfItem[nItem][IT_BASEDUP] := aNfItem[nItem][IT_FRETE] + aNfItem[nItem][IT_DESPESA] + aNfItem[nItem][IT_OUTDESP]
	EndIf
EndIf

/*
// Rotina refeita abaixo
// Sergio Fuzinaka - 14/09/01
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a TES possui tratamento para Impostos Variaveis  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
If !Empty(aTes[TS_SFC])			// Sergio Fuzinaka - 14/09/01
	For nImposto := 1 to Len(aTes[TS_SFC])
		nImp := NumCpoImpVar(aTes[TS_SFC][nImposto][SFB_CPOIMP])
		If aTes[TS_SFC][nImposto][SFC_INCDUPL] == "1"
			aNfItem[nItem][IT_BASEDUP] += aNfItem[nItem][IT_VALIMP][nImp]
		ElseIf aTes[TS_SFC][nImposto][SFC_INCDUPL] == "2"			
			aNfItem[nItem][IT_BASEDUP] -= aNfItem[nItem][IT_VALIMP][nImp]		
		EndIf
		If aTes[TS_SFC][nImposto][SFC_INCNOTA] == "1"
			aNfItem[nItem][IT_TOTAL] += aNfItem[nItem][IT_VALIMP][nImp]
			aNfItem[nItem][IT_TOTRET] += aNfItem[nItem][IT_VALIMP][nImp]
			aNfItem[nItem][IT_TOTTAX] += aNfItem[nItem][IT_VALIMP][nImp]
		ElseIf aTes[TS_SFC][nImposto][SFC_INCNOTA] == "2"			
			aNfItem[nItem][IT_TOTAL] -= aNfItem[nItem][IT_VALIMP][nImp]		
			aNfItem[nItem][IT_TOTRET] -= aNfItem[nItem][IT_VALIMP][nImp]					
			aNfItem[nItem][IT_TOTTAX] -= aNfItem[nItem][IT_VALIMP][nImp]			
		EndIf
	Next
EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaAliqRur ³ Autor ³ Edson Maricate        ³ Data ³20.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula a aliquota para calculo do Funrural do item.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaAliqRur(nItem)

Local cTipoRur  := ""
Local nAliquota	:= 0
Local nPosPer   := 0
Local aPFunRur  := {}

If !_defined("IT_CSOSN", nItem)
	If aTes[TS_DUPLIC] == "S" .AND. aNfCab[NF_TPCLIFOR] == "2" .And. aTes[TS_CONTSOC]== "S"
		cTipoRur := SA1->A1_TIPORUR
		aPFunRur := FunRur()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³aPFunRur[1]  == "F"³
		//³aPFunRur[2]  == "L"³
		//³aPFunRur[3]  == "J"³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosPer := At(cTipoRur,"FLJ")
		If nPosPer > 0
			nAliquota := Val(aPFunRur[nPosPer])
		Endif
	EndIf
	aNfItem[nItem][IT_PERFUN] := nAliquota
EndIf

Return nAliquota


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MaALIQIRR ³ Autor ³ Edson Maricate        ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a aliquota para calculo do Imposto de Renda.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaALIQIRR(nItem)
Local aArea		:= GetArea()
Local nAliquota

If _defined("IT_ALIQIRR", nItem)
	Return
EndIf

nAliquota	:= If ( SmProdField("PIRRF") == 0 , MV_ALIQIRRF, SmProdField("PIRRF") )
aNfItem[nItem][IT_ALIQIRR]	:= nAliquota

RestArea(aArea)
Return(nAliquota)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaALIQINS³ Autor ³ Edson Maricate        ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a aliquota para calculo do INSS                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaALIQINS(nItem)
Local aArea		:= GetArea()
Local nAliquota

If _defined("IT_ALIQIRR", nItem)
	Return
EndIf

nAliquota	:= If ( SmProdField("PINSS") == 0 , MV_ALIQINSS , SmProdField("PINSS") )
aNfItem[nItem][IT_ALIQINS]	:= nAliquota

RestArea(aArea)

Return(nAliquota)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisRdIR ³ Autor ³ Edson Maricate        ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o Percentual de reducao do IRRF do item.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisRdIR(nItem)

//aNfItem[nItem][IT_REDIR] := SmProdField("REDIRRF")

Return(aNfItem[nItem][IT_REDIR])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisRdINS³ Autor ³ Edson Maricate        ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o Percentual de reducao do INSS do item.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisRdINSS(nItem)

If _defined("IT_REDINSS", nItem)
	Return
EndIf

aNfItem[nItem][IT_REDINSS] := SmProdField("BINSS")

Return(aNfItem[nItem][IT_REDINSS])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisBsIR ³ Autor ³ Edson Maricate        ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o base de Caluculo do IIRF do item                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisBSIR(nItem)

If _defined("IT_BASEIRR", nItem)
	Return
EndIf

If aTes[TS_CALIRR] == "S"
	aNfItem[nItem][IT_BASEIRR] := aNfItem[nItem][IT_VALMERC] - aNfItem[nItem][IT_DESCONTO]

	If aTes[TS_IPIPC]=="1" .OR. aTes[TS_IPIBSIR] == "1"
		aNfItem[nItem][IT_BASEIRR] += aNfItem[nItem][IT_VALIPI]
	Endif
Else
	aNfItem[nItem][IT_BASEIRR] := 0
EndIf


Return(aNfItem[nItem][IT_BASEIRR])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVLIR ³ Autor ³ Edson Maricate        ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o valor do Imposto de Renda do Item.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisVLIR(nItem)
Local oModel
Local nValRetIR
Local nI        := 0
Local nBakBIR

If _defined("IT_VALIRR", nItem)
	Return
EndIf

nValRetIR := MV_VLRETIR
nBakBIR   := aNfItem[nItem][IT_BASEIRR]

//If !lInclui
	aNfItem[nItem][IT_VALIRR] := aNfItem[nItem][IT_BASEIRR] * aNfItem[nItem][IT_ALIQIRR] /100
//EndIf

oModel:= SmModelActive()

If aTes[TS_TIPO] == "2"             
	// Verificar se esta sendo executado por:
	// SM4M010 - PEDIDO DE VENDA
	// SM4M030 - DOCUMENTO DE SAIDA.
	 //
	 If ValType(oModel) == "O" .And. oModel:GetID()$ "SM4M010|SM4M030" .And. Len(aNFVRetIR) > 0
		
		For nI := 1 to Len(aNFVRetIR)			
			aNfItem[nItem][IT_VALIRR] += aNFVRetIR[nI][4] // Val IR
			aNfItem[nItem][IT_BASEIRR]+= aNFVRetIR[nI][6] // Val IR
		Next nI
		
	 EndIf
Else
	nValAbat := 0			
EndIf

If 	aTes[TS_TIPO] == "2" .and. 	aTes[TS_RETIRR] == "S" .and.;
	nValRetIR >= aNfItem[nItem][IT_VALIRR] 
	aNfItem[nItem][IT_VALIRR] := 0
	aNfItem[nItem][IT_BASEIRR]:= nBakBIR
Else
	If aTes[TS_TIPO] == "2" .and. 	aTes[TS_RETIRR] == "S" .and. Len(aNFVRetIR) > 0
		For nI := 1 to Len(aNFVRetIR)
			aNFVRetIR[nI][5] := .T.
		Next nI
	EndIf
EndIf

Return(aNfItem[nItem][IT_VALIRR])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisBsINS³ Autor ³ Edson Maricate        ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o base de Caluculo do INSS do item                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisBSINSS(nItem)

//If SmProdField("INSS") == "S"
If aTes[TS_CALINS] == "S"
	//If !lInclui          
		aNfItem[nItem][IT_BASEINS] := aNfItem[nItem][IT_TOTRET]*IIf(aNfItem[nItem][IT_REDINSS]>0,aNfItem[nItem][IT_REDINSS]/100,1)
	//EndIf
Else
	aNfItem[nItem][IT_BASEINS] := 0
EndIf

Return(aNfItem[nItem][IT_BASEINS])


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVLINS³ Autor ³ Edson Maricate        ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o valor do INSS do item.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisVLINSS(nItem)

If _defined("IT_VALINS", nItem)
	Return
EndIf

//If !lInclui
	aNfItem[nItem][IT_VALINS] := aNfItem[nItem][IT_BASEINS] * aNfItem[nItem][IT_ALIQINS] /100
//EndIf

Return(aNfItem[nItem][IT_VALINS])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVLSN ³ Autor ³Wellington A Santos    ³ Data ³14.12.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o valor do ICMS para o simples nacional             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisVLSN(nItem)
Local nAliq

If _defined("IT_VALICSN", nItem)
	Return
EndIf

If AllTrim(MV_SIMPLES) == "S" .And. !Empty( aTES[TS_CSOSN] )
	//Não há crédito de ICMS no caso de uma entrada, se a UF de origem for Exterior (EX)
	//e no caso de uma saída, se a UF de destino for Exterior (EX) e se for uma devolução.
	IF (aNFCab[NF_OPERNF] = "E" .And. aNFCab[NF_UFORIGEM] == "EX") .Or. ; 
		(aNFCab[NF_OPERNF] = "S" .And. aNFCab[NF_UFDEST] == "EX" .And. aNFCab[NF_TIPONF] == "D")
		//
		nAliq := 0
	Else //Do contrário, assumir a alíquota normal de CSOSN
		nAliq := MV_ALICMSN
	EndIf
	aNfItem[nItem][IT_VALICSN] := aNfItem[nItem][IT_BASEICM] * nAliq /100
	aNfItem[nItem][IT_BASICSN] := aNfItem[nItem][IT_BASEICM]
Else
	aNfItem[nItem][IT_VALICSN] := 0
	aNfItem[nItem][IT_BASICSN] := 0
EndIf

Return(aNfItem[nItem][IT_VALICSN])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVLSN ³ Autor ³Wellington A Santos    ³ Data ³14.12.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o CSOSN                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisCSOSN(nItem)

If !_defined("IT_CSOSN", nItem)
	aNfItem[nItem][IT_CSOSN] := aTES[TS_CSOSN]
EndIf

Return(aNfItem[nItem][IT_CSOSN])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVRur ³ Autor ³ Edson Maricate        ³ Data ³20.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o calculo do Valor do funrural no item especificado.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisVRur(nItem)
Local nItemIni := IIf(nItem==Nil,1,nItem)
Local nItemFim := IIf(nItem==Nil,Len(aNfItem),nItem)
Local nX       := 0

For nX := nItemIni to nItemFim
	If !_defined("IT_DESCZF", nX)
		aNfItem[nX][IT_FUNRURAL]	:= aNfItem[nX][IT_VALMERC] * aNfItem[nX][IT_PERFUN] / 100
	EndIf
Next nX

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisDel  ³ Autor ³ Edson Maricate        ³ Data ³21.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Marca/Desmarca o item especificado como deletado.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1	: Numero do Item.                                     ³±±
±±³          ³ExpL2 : .T. - Deleta o item , .F. - Ativa o item            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisDel(nItem,lDelete)

If MaFisFound("IT",nItem)
	If lDelete
		If !aNfItem[nItem][IT_DELETED]
			aNfItem[nItem][IT_DELETED]	:= .T.
			MaFisAtuCab()
		EndIf
	Else
		If aNfItem[nItem][IT_DELETED]
			aNfItem[nItem][IT_DELETED]	:= .F.
			MaFisAtuCab()
		EndIf
	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisRecal³ Autor ³  Edson Maricate       ³ Data ³20.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Recalcula os valores de impostos do item.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Campo que sofreu alteracao.                          ³±±
±±³          ³ExpN2: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisRecal(cCampo,nItem)
Local nSecs
Default cCampo := ""

If _posterg(nItem, cCampo)
	Return .T.
ElseIf !_roda(nItem, cCampo)
	Return .T.
Endif

nSecs := Seconds()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona os registros necessarios                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAliasPROD)
If aNfItem[nItem][IT_RECNOSB1] <> 0 .And. cAliasPROD=="SB1"
	dbGoto(aNfItem[nItem][IT_RECNOSB1])
Else
	dbSetOrder(1)
	SMSeek(xFilial(cAliasPROD)+aNfItem[nItem][IT_PRODUTO])
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa a TES utilizada no calculo de impostos      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MaFisTes(aNfItem[nItem][IT_TES],aNfItem[nItem][IT_RECNOSF4],nItem)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa a natureza antes de recalcular                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( aNfCab[NF_NATUREZA] )
	SED->( dbSetOrder(1) )
	SED->( SMSeek(xFilial("SED")+aNfCab[NF_NATUREZA] ) )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento especifico e diferenciado para cada campo.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
Case AllTrim(cCampo) == "IT_PRCUNI"
	//Não precisa recalcular nada.
Case AllTrim(cCampo) == "IT_CF"
	_ItArred(nItem)	// Ajusta os arredondamentos
	MaFisLF(nItem)
	MaFisLF2(nItem)		// Verifica se a TES possui RdMake para complemento/geracao dos Livros    
	MaFisLF3(nItem)
Case AllTrim(cCampo) == "IT_VALMERC"
	MaAliqSoli(nItem)	
	MaExcecao(nItem)	// Verifica se o produto possui excecao fiscal
	MaMargem(nItem)
	MaFisPRC(nItem)		// Verifica o preco unitario do item
	MaFisBSIPI(nItem)
	MaFisVIPI(nItem)

	MaFisBsCOF(nItem,"1")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"1")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"1")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"1")	// Calcula o Valor do PIS do item.

	MaFisBSICM(nItem)
	MaFisVICMS(nItem)
	
	MaFisVLSN(nItem)	// calcula o valor do icms para o simples nacional
	
	MaFisVLINSS(nItem) 
	
	MaFisVComp(nItem)
	MaFisBSSol(nItem)
	MaFisVSol(nItem)
	
	MaFisVRur(nItem)	// Calcula o valor do funrural do item.
	If cPaisLoc=="BRA"
		MaFisAliqIV(,nItem)	// Executa o calculo da Aliquota dos IVs
		MaFisBSIV(,nItem)	// Executa o calculo da Base dos IVs
		MaFisVLIV(,nItem)	// Executa o calculo do Valor dos IVs
	Else
		MaFisImpIV(nItem)
	Endif
	MaFisNameIV(,nItem)	// Verifica o Nome dos Impostos Variaveis
	MaFisVTot(nItem)
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaALIQIRR(nItem)	// Calcula a Aliquota do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.  
	
	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do PIS do item.		

	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	If IsInCallStack("GrvOrc") .AND. aTes[TS_ISS] == "S"
	 	/*Deve ser recalculada na rotina de Ordem de Serviço pois, ao
	 	realizar alterações no preço da OS, o sistema faz o recalculo pelo
	 	MaFisRecal passando o campo IT_VALMERC, que, por padrão nas demais rotinas,
	 	não sofre alterações (a aliquota não é recalculada ao alterar o preço de uma mercadoria
	 	no PV, por exemplo)*/
		MaAliqISS(nItem) //Calcula Aliquota do ISS.
	EndIf
	MaFisBsISS(nItem)	// Calcula a Base do ISS do item
	MaFisVLISS(nItem)	// Calcula o valor do ISS do item
	MaFisBsCOF(nItem)	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem)	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem)	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem)	// Calcula o Valor do PIS do item.
	MaFisBsCSL(nItem)	// Calcula a Base do CSLL do item
	MaFisVlCSL(nItem)	// Calcula o Valor do CSLL do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisVTot(nItem)	 
Case AllTrim(cCampo) == "IT_BASEICM"
	MaAliqSoli(nItem)	
	MaALIQCMP(nItem)    // Calcula a Aliquota do ICMS Complementar
	MaExcecao(nItem)	// Verifica se o produto possui excecao fiscal
	MaMargem(nItem)	

	MaFisVICMS(nItem)
	MaFisVComp(nItem)
	MaFisVLSN(nItem)	// calcula o valor do icms para o simples nacional
	MaFisBSSol(nItem)
	MaFisVSol(nItem)      
	MaFisBsCOF(nItem,"1")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"1")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"1")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"1")	// Calcula o Valor do PIS do item.	               
	
	MaFisVTot(nItem)
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item. 
	
	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do PIS do item.		

	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisVTot(nItem)		
	MaFisVDescZF(nItem)	// Calcula o Valor do Desconto da Zona Franca
Case AllTrim(cCampo) == "IT_ALIQICM"
	If aTes[TS_AGREG] $ "I,A"
		MaFisBsICM(nItem)
	Endif
	MaAliqSoli(nItem) 
	MaALIQCMP(nItem)    // Calcula a Aliquota do ICMS Complementar
	MaFisBsCOF(nItem,"1")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"1")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"1")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"1")	// Calcula o Valor do PIS do item.
	
	MaFisVICMS(nItem)
	MaFisVLSN(nItem)	// calcula o valor do icms para o simples nacional
	MaFisVComp(nItem)
	MaFisVSol(nItem)
	MaFisVTot(nItem)
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	
	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do PIS do item.	
	
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal 
	MaFisLF3(nItem)
	MaFisVDescZF(nItem)	// Calcula o Valor do Desconto da Zona Franca
	
Case AllTrim(cCampo) == "IT_ALIQIPI"
	MaAliqSoli(nItem)	
	MaExcecao(nItem)	// Verifica se o produto possui excecao fiscal
	MaMargem(nItem)	
	MaFisVIPI(nItem)
	If aTes[TS_INCIDE]	== "S"  .or. (aTes[TS_INCIDE] == "F" .and. aNFCab[NF_TPCLIFOR] =="1" .and. aNFCab[NF_CLIFOR] =="C")
		MaFisBsICM(nItem)
		MaFisVICMS(nItem)
		MaFisVLSN(nItem)	// calcula o valor do icms para o simples nacional
		MaFisVComp(nItem)
		MaFisBSSol(nItem)
		MaFisVSol(nItem)
	Endif   
	
	MaFisBsCOF(nItem,"1")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"1")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"1")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"1")	// Calcula o Valor do PIS do item.
	
	MaFisVTot(nItem)
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	
	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do PIS do item.		
	
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case AllTrim(cCampo) == "IT_BASEIPI"
		MaAliqSoli(nItem)	
		MaExcecao(nItem)	// Verifica se o produto possui excecao fiscal
		MaMargem(nItem)	
	MaFisVIPI(nItem)
		If aTes[TS_INCIDE]	== "S" .or. (aTes[TS_INCIDE] == "F" .and. aNFCab[NF_TPCLIFOR] =="1" .and. aNFCab[NF_CLIFOR] =="C")
		MaFisBsIcm(nItem)
		MaFisVICMS(nItem)
		MaFisVLSN(nItem)	// calcula o valor do icms para o simples nacional
		MaFisVComp(nItem)
		MaFisBSSol(nItem)
		MaFisVSol(nitem)
	Endif   
	
	MaFisBsCOF(nItem,"1")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"1")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"1")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"1")	// Calcula o Valor do PIS do item.
	MaFisVTot(nItem)
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do PIS do item.		
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)	
Case AllTrim(cCampo) == "IT_VALIPI"
		MaAliqSoli(nItem)	
		MaExcecao(nItem)	// Verifica se o produto possui excecao fiscal
		MaMargem(nItem)
		If aTes[TS_INCIDE]	== "S"  .or. (aTes[TS_INCIDE] == "F" .and. aNFCab[NF_TPCLIFOR] =="1" .and. aNFCab[NF_CLIFOR] =="C")
		MaFisBsIcm(nItem)
		MaFisVICMS(nItem)
		MaFisVLSN(nItem)	// calcula o valor do icms para o simples nacional
		MaFisVComp(nItem)
		MaFisBSSol(nItem)
		MaFisVSol(nItem)
	Endif           
	
	MaFisBsCOF(nItem,"1")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"1")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"1")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"1")	// Calcula o Valor do PIS do item.
	
	MaFisVTot(nItem)
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	
	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do PIS do item.		
	
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)	
Case Alltrim(cCampo) == "IT_BASESOL"
	MaFisVSol(nItem)
	MaFisVTot(nItem)
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)	
Case AllTrim(cCampo) == "IT_ALIQSOL"
	MaFisVSol(nItem)
	MaFisVTot(nItem)
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)	
Case AllTrim(cCampo) == "IT_VALSOL"
	MaFisVTot(nItem)
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)	
Case AllTrim(cCampo) == "IT_MARGEM"
	MaFisBsSol(nItem)
	MaFisVSol(nItem)
	MaFisVTot(nItem)
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)	
Case AllTrim(cCampo) == "IT_ALIQCMP"
	MaFisVComp(nItem)
	MaFisVTot(nItem)
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)	
Case AllTrim(cCampo) == "IT_VALCMP"
	MaFisVTot(nItem)
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case Alltrim(cCampo) == "IT_VALICM"
	MaALIQCMP(nItem)    // Calcula a Aliquota do ICMS Complementar
	MaFisVComp(nItem)   // Calcula o Valor do ICMS Complementar
	MaFisVTot(nItem)
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	
	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do PIS do item.		
	
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisVDescZF(nItem)	// Calcula o Valor do Desconto da Zona Franca
Case AllTrim(cCampo) == "IT_PERFUN"
	MaFisVRur(nItem)	// Calcula o valor do funrural do item.
	MaFisVTot(nItem)
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case AllTrim(cCampo) == "IT_FRETE"   

	MaAliqSoli(nItem)	
	MaALIQCMP(nItem)    // Calcula a Aliquota do ICMS Complementar
	MaExcecao(nItem)	// Verifica se o produto possui excecao fiscal
	MaMargem(nItem)	
	MaFisBSIPI(nItem)	// Calcula a Base de IPI
	MaFisVIPI(nItem)	// Calcula o Valor do IPI
	MaFisBSICM(nItem)	// Calcula a Base de ICMS
	MaFisVICMS(nItem)	// Calcula o Valor do ICMS
	MaFisVLSN(nItem)	// calcula o valor do icms para o simples nacional
	MaFisVComp(nItem)	// Calcula o Valor do ICMS Complementar
	MaFisBSSOL(nItem)	// Calcula o Valor da Base do ICMS Solidario
	MaFisVSOL(nItem)	// Calcula o Valor do ICMS Solidario
	MaFisBsCOF(nItem,"1")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"1")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"1")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"1")	// Calcula o Valor do PIS do item.
	MaFisVDescZF(nItem)	// Calcula o Valor do Desconto da Zona Franca
	MaFisVTot(nItem)
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisBsISS(nItem)	// Calcula a Base do ISS do item
	MaFisVLISS(nItem)	// Calcula o valor do ISS do item
	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item retido
	MaFisVlCOF(nItem,"2",cCampo)	// Calcula o Valor do COFINS do item retido.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do PIS do item retido 
	MaFisVlPIS(nItem,"2",cCampo)	// Calcula o Valor do PIS do item retido .
	MaFisBsCSL(nItem)	// Calcula a Base do CSLL do item
	MaFisVlCSL(nItem)	// Calcula o Valor do CSLL do item.	
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case AllTrim(cCampo) == "IT_DESPESA"

	MaAliqSoli(nItem)
	MaALIQCMP(nItem)    // Calcula a Aliquota do ICMS Complementar	
	MaExcecao(nItem)	// Verifica se o produto possui excecao fiscal
	MaMargem(nItem)	
	MaFisBSIPI(nItem)	// Calcula a Base de IPI
	MaFisVIPI(nItem)	// Calcula o Valor do IPI
	MaFisBSICM(nItem)	// Calcula a Base de ICMS
	MaFisVICMS(nItem)	// Calcula o Valor do ICMS
	MaFisVLSN(nItem)	// calcula o valor do icms para o simples nacional
	MaFisVComp(nItem)	// Calcula o Valor do ICMS Complementar
	MaFisBSSOL(nItem)	// Calcula o Valor da Base do ICMS Solidario
	MaFisVSOL(nItem)	// Calcula o Valor do ICMS Solidario
	MaFisBsCOF(nItem,"1")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"1")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"1")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"1")	// Calcula o Valor do PIS do item.
	MaFisVDescZF(nItem)	// Calcula o Valor do Desconto da Zona Franca
	MaFisVTot(nItem)
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisBsISS(nItem)	// Calcula a Base do ISS do item
	MaFisVLISS(nItem)	// Calcula o valor do ISS do item
	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item retido
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item retido.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do PIS do item retido 
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do PIS do item retido .
	MaFisBsCSL(nItem)	// Calcula a Base do CSLL do item
	MaFisVlCSL(nItem)	// Calcula o Valor do CSLL do item.	
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)

Case AllTrim(cCampo) == "IT_OUTDESP"

	MaAliqSoli(nItem)
	MaALIQCMP(nItem)    // Calcula a Aliquota do ICMS Complementar	
	MaExcecao(nItem)	// Verifica se o produto possui excecao fiscal
	MaMargem(nItem)	
	MaFisBSIPI(nItem)	// Calcula a Base de IPI
	MaFisVIPI(nItem)	// Calcula o Valor do IPI
	MaFisBSICM(nItem)	// Calcula a Base de ICMS
	MaFisVICMS(nItem)	// Calcula o Valor do ICMS
	MaFisVLSN(nItem)	// calcula o valor do icms para o simples nacional
	MaFisVComp(nItem)	// Calcula o Valor do ICMS Complementar
	MaFisBSSOL(nItem)	// Calcula o Valor da Base do ICMS Solidario
	MaFisVSOL(nItem)	// Calcula o Valor do ICMS Solidario
	MaFisBsCOF(nItem,"1")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"1")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"1")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"1")	// Calcula o Valor do PIS do item.
	MaFisVDescZF(nItem)	// Calcula o Valor do Desconto da Zona Franca
	MaFisVTot(nItem)
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisBsISS(nItem)	// Calcula a Base do ISS do item
	MaFisVLISS(nItem)	// Calcula o valor do ISS do item
	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item retido
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item retido.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do PIS do item retido 
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do PIS do item retido .
	MaFisBsCSL(nItem)	// Calcula a Base do CSLL do item
	MaFisVlCSL(nItem)	// Calcula o Valor do CSLL do item.	
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)

Case AllTrim(cCampo) == "IT_SEGURO"

	MaAliqSoli(nItem)	
	MaExcecao(nItem)	// Verifica se o produto possui excecao fiscal
	MaMargem(nItem)	
	MaFisBSIPI(nItem)	// Calcula a Base de IPI
	MaFisVIPI(nItem)	// Calcula o Valor do IPI
	MaFisBSICM(nItem)	// Calcula a Base de ICMS
	MaFisVICMS(nItem)	// Calcula o Valor do ICMS
	MaFisVLSN(nItem)	// calcula o valor do icms para o simples nacional
	MaFisVComp(nItem)	// Calcula o Valor do ICMS Complementar
	MaFisBSSOL(nItem)	// Calcula o Valor da Base do ICMS Solidario
	MaFisVSOL(nItem)	// Calcula o Valor do ICMS Solidario
	MaFisBsCOF(nItem,"1")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"1")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"1")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"1")	// Calcula o Valor do PIS do item.
	MaFisVTot(nItem)
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisBsISS(nItem)	// Calcula a Base do ISS do item
	MaFisVLISS(nItem)	// Calcula o valor do ISS do item
	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item retido
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item retido.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do PIS do item retido 
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do PIS do item retido .
	MaFisBsCSL(nItem)	// Calcula a Base do CSLL do item
	MaFisVlCSL(nItem)	// Calcula o Valor do CSLL do item.	
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case AllTrim(cCampo) == "IT_REDIR"
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case Alltrim(cCampo) == "IT_BASEIRR"
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisVTot(nItem)			
Case AllTrim(cCampo) == "IT_VALIRR"
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisVTot(nItem)
Case AllTrim(cCampo) == "IT_ALIQIRR"
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisVTot(nItem)
Case AllTrim(cCampo) == "IT_REDINSS"
	MaFisVlINSS(nItem)	// Calcula o Valor do IRRF do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case Alltrim(cCampo) == "IT_BASEINS"
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisVTot(nItem)		
Case AllTrim(cCampo) == "IT_VALINS"
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case AllTrim(cCampo) == "IT_ALIQINS"
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case Alltrim(cCampo) == "IT_VALISS"
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)
	MaFisLF3(nItem)
	MaFisVTot(nItem)
Case Alltrim(cCampo) == "IT_BASEISS"
	MaFisVlISS(nItem)
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)                            
	MaFisLF3(nItem)
	MaFisVTot(nItem)			
Case Alltrim(cCampo) == "IT_ALIQISS"
	MaFisVlISS(nItem)
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)
	MaFisLF3(nItem)
	MaFisVTot(nItem)
Case AllTrim(cCampo) == "IT_CODISS"
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)
	MaFisLF3(nItem)
Case Alltrim(cCampo) == "IT_BASECFR"
	MaFisVlCOF(nItem)	// Calcula o Valor do COFINS do item.
	//Cálculo de PIS e COFINS na importação
	If aTes[TS_INTBSIC] $ "123"
		MaFisBSICM(nItem)
		MaFisVICMS(nItem)
	EndIf

	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisVTot(nItem)
Case Alltrim(cCampo) == "IT_ALIQCFR"
	MaFisVlCOF(nItem)	// Calcula o Valor do COFINS do item.
	//Cálculo de PIS e COFINS na importação
	If aTes[TS_INTBSIC] $ "123"
		MaFisBSICM(nItem)
		MaFisVICMS(nItem)
	EndIf
	_ItArred(nItem)	// Ajusta os arredondamentos do item
Case Alltrim(cCampo) == "IT_BASEPSR"
	MaFisVlPIS(nItem)	// Calcula o Valor do PIS do item.
	//Cálculo de PIS e COFINS na importação
	If aTes[TS_INTBSIC] $ "123"
		MaFisBSICM(nItem)
		MaFisVICMS(nItem)
	EndIf
	_ItArred(nItem)	// Ajusta os arredondamentos do item
Case Alltrim(cCampo) == "IT_ALIQPSR"
	MaFisVlPIS(nItem)	// Calcula o Valor do PIS do item.
	//Cálculo de PIS e COFINS na importação
	If aTes[TS_INTBSIC] $ "123"
		MaFisBSICM(nItem)
		MaFisVICMS(nItem)
	EndIf
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)			// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case Alltrim(cCampo) == "IT_BASEPIS"
	MaFisVlPIS(nItem)	// Calcula o Valor do PIS do item.
	MaFisVTot(nItem)	

	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do COFINS do item.

	MaFisBsCSL(nItem)	
	MaFisVlCSL(nItem)	

	//Cálculo de PIS e COFINS na importação
	If aTes[TS_INTBSIC] $ "123"
		MaFisBSICM(nItem)
		MaFisVICMS(nItem)
	EndIf

	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisVTot(nItem)			
Case Alltrim(cCampo) == "IT_BASECOF"
	MaFisVlCOF(nItem)	// Calcula o Valor do COFINS do item.
	MaFisVTot(nItem)	

	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do COFINS do item.

	MaFisBsCSL(nItem)	
	MaFisVlCSL(nItem)	

	//Cálculo de PIS e COFINS na importação
	If aTes[TS_INTBSIC] $ "123"
		MaFisBSICM(nItem)
		MaFisVICMS(nItem)
	EndIf

	_ItArred(nItem)	// Ajusta os arredondamentos do item	 
	MaFisVTot(nItem)
Case Alltrim(cCampo) == "IT_VALII"
	//Cálculo de PIS e COFINS na importação
	If aTes[TS_INTBSIC] $ "123"
		If aTes[TS_INTBSIC] $ "23"
			MaFisBsCOF(nItem)	// Calcula a Base do COFINS do item
			MaFisVlCOF(nItem)	// Calcula o Valor do COFINS do item.
		EndIf
		If aTes[TS_INTBSIC] $ "13"
			MaFisBsPIS(nItem)	// Calcula a Base do COFINS do item
			MaFisVlPIS(nItem)	// Calcula o Valor do COFINS do item.
		EndIf
		MaFisBsCSL(nItem)
		MaFisVlCSL(nItem)
	
		//Cálculo de PIS e COFINS na importação
		If aTes[TS_INTBSIC] $ "123"
			MaFisBSICM(nItem)
			MaFisVICMS(nItem)
		EndIf
	EndIf

	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisVTot(nItem)
	
	MaFisRecal("IT_DESPESA" ,nItem)

	//Cálculo de IPI na importação
	If aTes[TS_IPIIMP] == "1"
		MaFisBsIPI(nItem)
		MaFisVIPI(nItem)
	EndIf
	If aTes[TS_ICMSIMP] == "1"
		MaFisBSICM(nItem)
		MaFisVICMS(nItem)
	EndIf
	If aTes[TS_STIMP] == "1"
		MaAliqSoli(nItem)
		MaFisBSSOL(nItem)	// Calcula o Valor da Base do ICMS Solidario
		MaFisVSOL(nItem)	// Calcula o Valor do ICMS Solidario
	EndIf
Case Alltrim(cCampo) == "IT_ALIQPIS"
	MaFisVlPIS(nItem)	// Calcula o Valor do PIS do item.
	
	MaFisVTot(nItem)	


	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do COFINS do item.

	MaFisBsCSL(nItem)	
	MaFisVlCSL(nItem)	

	//Cálculo de PIS e COFINS na importação
	If aTes[TS_INTBSIC] $ "123"
		MaFisBSICM(nItem)
		MaFisVICMS(nItem)
	EndIf

	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)			// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case Alltrim(cCampo) == "IT_ALIQCOF"
	MaFisVlCOF(nItem)	// Calcula o Valor do COFINS do item.
	MaFisVTot(nItem)	

	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do COFINS do item.

	MaFisBsCSL(nItem)	
	MaFisVlCSL(nItem)	

	//Cálculo de PIS e COFINS na importação
	If aTes[TS_INTBSIC] $ "123"
		MaFisBSICM(nItem)
		MaFisVICMS(nItem)
	EndIf

	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)			// Atualiza os valores do Livro Fiscal	
	MaFisLF3(nItem)
Case Alltrim(cCampo) == "IT_VALPIS"
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisVTot(nItem)	

	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do COFINS do item.

	//Cálculo de PIS e COFINS na importação
	If aTes[TS_INTBSIC] $ "123"
		MaFisBSICM(nItem)
		MaFisVICMS(nItem)
	EndIf

	MaAliqSoli(nItem)
	MaFisBSSOL(nItem)	// Calcula o Valor da Base do ICMS Solidario
	MaFisVSOL(nItem)	// Calcula o Valor do ICMS Solidario
	MaFisBsCSL(nItem)	
	MaFisVlCSL(nItem)	
	MaFisLF(nItem)			// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case Alltrim(cCampo) == "IT_VALCOF"
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisVTot(nItem)	

	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do COFINS do item.

	//Cálculo de PIS e COFINS na importação
	If aTes[TS_INTBSIC] $ "123"
		MaFisBSICM(nItem)
		MaFisVICMS(nItem)
	EndIf

	MaAliqSoli(nItem)
	MaFisBSSOL(nItem)	// Calcula o Valor da Base do ICMS Solidario
	MaFisVSOL(nItem)	// Calcula o Valor do ICMS Solidario
	MaFisBsCSL(nItem)	
	MaFisVlCSL(nItem)	
	MaFisLF(nItem)			// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case Alltrim(cCampo) == "IT_BASECSL"
	If IsInCallStack("SM4M090")
		MaAliqCSL(nItem)	// CalCula a Aliquota do CSLL
		MaFisBSCSL(nItem)
	EndIf
	MaFisVlCSL(nItem)	// Calcula o Valor do CSLL do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)			// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisVTot(nItem)			
Case Alltrim(cCampo) == "IT_ALIQCSL"
	MaFisVlCSL(nItem)	// Calcula o Valor do CSLL do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)			// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case Alltrim(cCampo) == "IT_VALCSL"
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)			// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisVTot(nItem)
Case Alltrim(cCampo) == "IT_VALCFR"
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)			// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case Alltrim(cCampo) == "IT_VALPSR"
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)			// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case AllTrim(cCampo) == "IT_DESCONTO"
	MaAliqSoli(nItem)
	MaALIQCMP(nItem)    // Calcula a Aliquota do ICMS Complementar
	MaExcecao(nItem)	// Verifica se o produto possui excecao fiscal
	MaMargem(nItem)	
	MaFisBSIPI(nItem)	// Calcula a Base de IPI
	MaFisVIPI(nItem)	// Calcula o Valor do IPI
	//Atualiza os campos de ICMS apenas se não for suframa
	MaFisBSICM(nItem)	// Calcula a Base de ICMS
	MaFisVICMS(nItem)	// Calcula o Valor do ICMS
	MaFisVDescZF(nItem) //Desconto de ZFM para ICMS
	MaFisVLSN(nItem)	// calcula o valor do icms para o simples nacional
	MaFisVComp(nItem)	// Calcula o Valor do ICMS Complementar
	MaFisBSSOL(nItem)	// Calcula o Valor da Base do ICMS Solidario
	MaFisVSOL(nItem)	// Calcula o Valor do ICMS Solidario
	If cPaisLoc=="BRA"
		MaFisAliqIV(,nItem)	// Executa o calculo da Aliquota dos IVs
		MaFisBSIV(,nItem)	// Executa o calculo da Base dos IVs
		MaFisVLIV(,nItem)	// Executa o calculo do Valor dos IVs
	Else
		MaFisImpIV(nItem)
	Endif
	MaFisNameIV(,nItem)	// Verifica o Nome dos Impostos Variaveis
	MaFisVTot(nItem)
	MaFisRdIR(nItem)	// Calcula o Percentual de reducao do IRFF do item
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisRdINSS(nItem)	// Calcula o Percentual de reducao do INSS do item
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	MaFisBsISS(nItem)	// Calcula a Base do ISS do item
	MaFisVLISS(nItem)	// Calcula o valor do ISS do item    
	MaFisBsCOF(nItem)	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem)	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem)	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem)	// Calcula o Valor do PIS do item.
	MaFisBsCSL(nItem)	// Calcula a Base do CSLL do item
	MaFisVlCSL(nItem)	// Calcula o Valor do CSLL do item.		
	MaFisVTot(nItem)	
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case Substr(cCampo,1,9) == "IT_BASEIV"
	MaFisVLIV(Ascan(aTes[TS_SFC],{|x| Substr(x[10],10,1) == Substr(cCampo,10,1)}),nItem)	// Executa o calculo do Valor dos IVs
	MaFisVTot(nItem)	// Calcula o valor total do item
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisLF2(nItem)	// Verifica se a TES possui RdMake para complemento/geracao dos Livros		
Case Substr(cCampo,1,8) == "IT_VALIV"
	MaFisVTot(nItem)	// Calcula o valor total do item
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisLF2(nItem)	// Verifica se a TES possui RdMake para complemento/geracao dos Livros

//	MaFisVLIV(1,nItem)		// Executa o calculo do Valor dos IVs
//	MaFisNameIV(1,nItem)	// Verifica o Nome dos Impostos Variaveis
//	_ItArred(nItem)	// Ajusta os arredondamentos do item	
Case AllTrim(cCampo) == "IT_AUTONOMO"
	MaFisBsICA(nItem)		// Calcula o valor da Base do ICMS Autonomo
	MaFisVlICA(nItem)		// Calcula o valor do ICMS Autonomo
	MaFisVTot(nItem)
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)			// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case AllTrim(cCampo) == "IT_BASEICA"
	MaFisVlICA(nItem)		// Calcula o valor do ICMS Autonomo
	MaFisVTot(nItem)
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)			// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisVTot(nItem)	 		
Case AllTrim(cCampo) == "IT_VALICA"
	MaFisVTot(nItem)
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)			// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case AllTrim(cCampo) == "IT_FUNRURAL"
	MaFisVTot(nItem)
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case AllTrim(cCampo) == "NF_NATUREZA"
	MaALIQIRR(nItem)	// Calcula a Aliquota do IRRF do item
	MaALIQINS(nItem)	// CalCula a Aliquota do INSS
	MaAliqISS(nItem)	// CalCula a Aliquota do ISS
	MaAliqCof(nItem)	// CalCula a Aliquota do COFINS
	MaAliqCSL(nItem)	// CalCula a Aliquota do CSLL
	MaAliqPis(nItem)	// CalCula a Aliquota do PIS
	MaFisVTot(nItem)	// Calcula o valor total do item
	MaFisRdIR(nItem)	// Calcula o Percentual de reducao do IRFF do item
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisRdINSS(nItem)	// Calcula o Percentual de reducao do INSS do item
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	MaFisBsISS(nItem)	// Calcula a Base do ISS do item
	MaFisVLISS(nItem)	// Calcula o valor do ISS do item
	MaFisBsCOF(nItem)	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem)	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem)	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem)	// Calcula o Valor do PIS do item.
	MaFisBsCSL(nItem)	// Calcula a Base do CSLL do item
	MaFisVlCSL(nItem)	// Calcula o Valor do CSLL do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
Case AllTrim(cCampo) $ "IT_TES"
	aNFItem[nItem, IT_FIRSTTES] := .F.
	MaExcecao(nItem)	// Verifica se o produto possui excecao fiscal
	MaFisPRC(nItem)		// Verifica o preco unitario do item
	MaFisCFO(nItem)		// Verifica o Codigo Fiscal de Operacao
	MaFisCSOSN(nItem)   // Carrega o csosn da TES
	MaAliqRur(nItem)	// Calcula a Aliquota de calculo do Funrural
	MaAliqIcms(nItem)	// Calcula a Aliquota de ICMS
	If Empty( MaFisRet(nItem,"IT_ALIQIPI") ) .Or. aTes[TS_IPI]=="N"
		MaAliqIPI(nItem)	// Calcula a Aloquota de IPI
	EndIf
	MaALIQCMP(nItem)	// Calcula a Aliquota do ICMS Complementar
	MaAliqSoli(nItem)	// Calcula a Aliquota do ICMS Solidario
	MaALIQIRR(nItem)	// Calcula a Aliquota do IRRF do item
	MaALIQINS(nItem)	// CalCula a Aliquota do INSS
	MaAliqISS(nItem)	// CalCula a Aliquota do ISS
	MaAliqCof(nItem)	// CalCula a Aliquota do COFINS
	MaAliqCSL(nItem)	// CalCula a Aliquota do CSLL
	MaAliqPis(nItem)	// CalCula a Aliquota do PIS
	MaMargem(nItem)		// Calcula o Valor da Margem de lucro
	MaFisBSIPI(nItem)	// Calcula a Base de IPI
	MaFisVIPI(nItem)	// Calcula o Valor do IPI
	MaFisBSICM(nItem)	// Calcula a Base de ICMS
	MaFisVICMS(nItem)	// Calcula o Valor do ICMS
	MaFisVLSN(nItem)	// calcula o valor do icms para o simples nacional
	MaFisVComp(nItem)	// Calcula o Valor do ICMS Complementar
	MaFisBSSOL(nItem)	// Calcula o Valor da Base do ICMS Solidario
	MaFisVSOL(nItem)	// Calcula o Valor do ICMS Solidario
	MaFisBsICA(nItem)	// Calcula o valor da Base do ICMS Autonomo
	MaFisVlICA(nItem)	// Calcula o valor do ICMS Autonomo
	MaFisVDescZF(nItem)	// Calcula o Valor do Desconto da Zona Franca
	MaFisVRur(nItem)	// Calcula o valor do funrural do item.
	If cPaisLoc=="BRA"
		MaFisAliqIV(,nItem)	// Executa o calculo da Aliquota dos IVs
		MaFisBSIV(,nItem)	// Executa o calculo da Base dos IVs
		MaFisVLIV(,nItem)	// Executa o calculo do Valor dos IVs
	Else
		MaFisImpIV(nItem)
	Endif
	MaFisNameIV(,nItem)	// Verifica o Nome dos Impostos Variaveis
	MaFisVTot(nItem)	// Calcula o valor total do item
	MaFisRdIR(nItem)	// Calcula o Percentual de reducao do IRFF do item
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisRdINSS(nItem)	// Calcula o Percentual de reducao do INSS do item
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	MaFisBsISS(nItem)	// Calcula a Base do ISS do item
	MaFisVLISS(nItem)	// Calcula o valor do ISS do item
	MaFisBsCOF(nItem)	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem)	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem)	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem)	// Calcula o Valor do PIS do item.
	MaFisBsCSL(nItem)	// Calcula a Base do CSLL do item
	MaFisVlCSL(nItem)	// Calcula o Valor do CSLL do item.
	//Cálculo de PIS e COFINS na importação influencia no ICMS
	If aTes[TS_INTBSIC] $ "123"
		MaFisBSICM(nItem)
		MaFisVICMS(nItem)
	EndIf
	If aTes[TS_PSCFST] $ "123"
		MaFisBSSOL(nItem)
		MaFisVSOL(nItem)
	EndIf
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisLF2(nItem)		// Verifica se a TES possui RdMake para complemento/geracao dos Livros
	MaFisVTot(nItem)	// Calcula o valor total do item	
Case AllTrim(cCampo) == "IT_VALEMB"
	MaExcecao(nItem)	// Verifica se o produto possui excecao fiscal
	MaFisPRC(nItem)		// Verifica o preco unitario do item
	MaFisCFO(nItem)		// Verifica o Codigo Fiscal de Operacao
	MaFisCSOSN(nItem)   // Carrega o csosn da TES
	MaAliqRur(nItem)	// Calcula a Aliquota de calculo do Funrural
	If Empty( MaFisRet(nItem,"IT_ALIQICM") ) .Or. aTes[TS_ICM]=="N"
		MaAliqIcms(nItem)	// Calcula a Aliquota de ICMS
		MaFisVDescZF(nItem)	// Calcula o Valor do Desconto da Zona Franca
	EndIf
	If Empty( MaFisRet(nItem,"IT_ALIQIPI") ) .Or. aTes[TS_IPI]=="N"
		MaAliqIPI(nItem)	// Calcula a Aloquota de IPI
	EndIf
	MaALIQCMP(nItem)	// Calcula a Aliquota do ICMS Complementar
	MaAliqSoli(nItem)	// Calcula a Aliquota do ICMS Solidario
	MaALIQIRR(nItem)	// Calcula a Aliquota do IRRF do item
	MaALIQINS(nItem)	// CalCula a Aliquota do INSS
	MaAliqISS(nItem)	// CalCula a Aliquota do ISS
	MaAliqCof(nItem)	// CalCula a Aliquota do COFINS
	MaAliqCSL(nItem)	// CalCula a Aliquota do CSLL
	MaAliqPis(nItem)	// CalCula a Aliquota do PIS
	MaMargem(nItem)		// Calcula o Valor da Margem de lucro
	MaFisBSIPI(nItem)	// Calcula a Base de IPI
	MaFisVIPI(nItem)	// Calcula o Valor do IPI
	MaFisBSICM(nItem)	// Calcula a Base de ICMS
	MaFisVICMS(nItem)	// Calcula o Valor do ICMS
	MaFisVLSN(nItem)	// calcula o valor do icms para o simples nacional
	MaFisVComp(nItem)	// Calcula o Valor do ICMS Complementar
	MaFisBSSOL(nItem)	// Calcula o Valor da Base do ICMS Solidario
	MaFisVSOL(nItem)	// Calcula o Valor do ICMS Solidario
	MaFisBsICA(nItem)	// Calcula o valor da Base do ICMS Autonomo
	MaFisVlICA(nItem)	// Calcula o valor do ICMS Autonomo
	MaFisVDescZF(nItem)	// Calcula o Valor do Desconto da Zona Franca
	MaFisVRur(nItem)	// Calcula o valor do funrural do item.
	If cPaisLoc=="BRA"
		MaFisAliqIV(,nItem)	// Executa o calculo da Aliquota dos IVs
		MaFisBSIV(,nItem)	// Executa o calculo da Base dos IVs
		MaFisVLIV(,nItem)	// Executa o calculo do Valor dos IVs
	Else
		MaFisImpIV(nItem)
	Endif
	MaFisNameIV(,nItem)	// Verifica o Nome dos Impostos Variaveis
	MaFisVTot(nItem)	// Calcula o valor total do item
	MaFisRdIR(nItem)	// Calcula o Percentual de reducao do IRFF do item
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisRdINSS(nItem)	// Calcula o Percentual de reducao do INSS do item
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	MaFisBsISS(nItem)	// Calcula a Base do ISS do item
	MaFisVLISS(nItem)	// Calcula o valor do ISS do item
	MaFisBsCOF(nItem)	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem)	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem)	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem)	// Calcula o Valor do PIS do item.
	MaFisBsCSL(nItem)	// Calcula a Base do CSLL do item
	MaFisVlCSL(nItem)	// Calcula o Valor do CSLL do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisLF2(nItem)		// Verifica se a TES possui RdMake para complemento/geracao dos Livros
Case Alltrim(cCampo) == "IT_DESCZF"
	MaFisBSSOL(nItem)	// Calcula o Valor da Base do ICMS Solidario
	MaFisVSOL(nItem)	// Calcula o Valor do ICMS Solidario
	MaFisBsICA(nItem)	// Calcula o valor da Base do ICMS Autonomo
	MaFisVlICA(nItem)	// Calcula o valor do ICMS Autonomo
	MaFisVRur(nItem)	// Calcula o valor do funrural do item.	
	If cPaisLoc=="BRA"
		MaFisAliqIV(,nItem)	// Executa o calculo da Aliquota dos IVs
		MaFisBSIV(,nItem)	// Executa o calculo da Base dos IVs
		MaFisVLIV(,nItem)	// Executa o calculo do Valor dos IVs
	Else
		MaFisImpIV(nItem)
	Endif 	
	MaFisNameIV(,nItem)	// Verifica o Nome dos Impostos Variaveis	
	MaFisVTot(nItem)	// Calcula o valor total do item
	MaFisRdINSS(nItem)	// Calcula o Percentual de reducao do INSS do item
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	MaFisRdIR(nItem)	// Calcula o Percentual de reducao do IRFF do item
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaALIQIRR(nItem)	// Calcula a Aliquota do IRRF do item	
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisBsPIS(nItem,"2")	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem,"2")	// Calcula o Valor do PIS do item.
	MaFisBsCOF(nItem,"2")	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem,"2")	// Calcula o Valor do COFINS do item.
	MaFisBsCSL(nItem)	// Calcula a Base do CSLL do item
	MaFisVlCSL(nItem)	// Calcula o Valor do CSLL do item.
	MaFisBsISS(nItem)	// Calcula a Base do ISS do item
	MaFisVLISS(nItem)	// Calcula o valor do ISS do item	
	MaFisVTot(nItem)	// Calcula o valor total do item para agregar o valor do PIS/COFINS ST
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisLF2(nItem)		// Verifica se a TES possui RdMake para complemento/geracao dos Livros	
	MaFisVDescZF(nItem)	// Calcula o Valor do Desconto da Zona Franca
Case AllTrim(cCampo) == "NF_RECISS"
	MaALIQIRR(nItem)	// Calcula a Aliquota do IRRF do item
	MaALIQINS(nItem)	// CalCula a Aliquota do INSS
	MaAliqISS(nItem)	// CalCula a Aliquota do ISS
	MaAliqCof(nItem)	// CalCula a Aliquota do COFINS
	MaAliqCSL(nItem)	// CalCula a Aliquota do CSLL
	MaAliqPis(nItem)	// CalCula a Aliquota do PIS
	MaFisVTot(nItem)	// Calcula o valor total do item
	MaFisRdIR(nItem)	// Calcula o Percentual de reducao do IRFF do item
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item.
	MaFisRdINSS(nItem)	// Calcula o Percentual de reducao do INSS do item
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item.
	MaFisBsISS(nItem)	// Calcula a Base do ISS do item
	MaFisVLISS(nItem)	// Calcula o valor do ISS do item
	MaFisBsCOF(nItem)	// Calcula a Base do COFINS do item
	MaFisVlCOF(nItem)	// Calcula o Valor do COFINS do item.
	MaFisBsPIS(nItem)	// Calcula a Base do PIS do item
	MaFisVlPIS(nItem)	// Calcula o Valor do PIS do item.
	MaFisBsCSL(nItem)	// Calcula a Base do CSLL do item
	MaFisVlCSL(nItem)	// Calcula o Valor do CSLL do item.
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)	
OtherWise
	MaExcecao(nItem)	// Verifica se o produto possui excecao fiscal
	MaFisPRC(nItem)		// Verifica o preco unitario do item
	MaFisCFO(nItem)		// Verifica o Codigo Fiscal de Operacao
	MaFisCSOSN(nItem)   // Carrega o csosn da TES
	MaAliqRur(nItem)	// Calcula a Aliquota de calculo do Funrural
	MaAliqIcms(nItem)	// Calcula a Aliquota de ICMS
	MaAliqIPI(nItem)	// Calcula a Aloquota de IPI
	MaALIQCMP(nItem)	// Calcula a Aliquota do ICMS Complementar
	MaAliqSoli(nItem)	// Calcula a Aliquota do ICMS Solidario
	MaALIQIRR(nItem)	// Calcula a Aliquota do IRRF do item
	MaALIQINS(nItem)	// CalCula a Aliquota do INSS
	MaAliqISS(nItem)	// CalCula a Aliquota do ISS
	MaAliqCof(nItem)	// CalCula a Aliquota do COFINS
	MaAliqCSL(nItem)	// CalCula a Aliquota do CSLL
	MaAliqPis(nItem)	// CalCula a Aliquota do PIS
	MaMargem(nItem)		// Calcula o Valor da Margem de lucro
	MaFisBSIPI(nItem)	// Calcula a Base de IPI
	MaFisVIPI(nItem)	// Calcula o Valor do IPI okay
	MaFisBSICM(nItem)	// Calcula a Base de ICMS okay
	MaFisVICMS(nItem)	// Calcula o Valor do ICMS okay
	MaFisVLSN(nItem)	// calcula o valor do icms para o simples nacional
	MaFisVComp(nItem)	// Calcula o Valor do ICMS Complementar okay
	MaFisBSSOL(nItem)	// Calcula o Valor da Base do ICMS Solidario okay
	MaFisVSOL(nItem)	// Calcula o Valor do ICMS Solidario okay
	MaFisBsICA(nItem)	// Calcula o valor da Base do ICMS Autonomo okay
	MaFisVlICA(nItem)	// Calcula o valor do ICMS Autonomo okay
	MaFisVDescZF(nItem)	// Calcula o Valor do Desconto da Zona Franca okay
	MaFisVRur(nItem)	// Calcula o valor do funrural do item. okay
	If cPaisLoc=="BRA"
		MaFisAliqIV(,nItem)	// Executa o calculo da Aliquota dos IVs
		MaFisBSIV(,nItem)	// Executa o calculo da Base dos IVs
		MaFisVLIV(,nItem)	// Executa o calculo do Valor dos IVs
	Else
		MaFisImpIV(nItem)
	Endif
	MaFisNameIV(,nItem)	// Verifica o Nome dos Impostos Variaveis
	MaFisVTot(nItem)	// Calcula o valor total do item okay
	MaFisRdIR(nItem)	// Calcula o Percentual de reducao do IRFF do item
	MaFisBsIR(nItem)	// Calcula a Base do IRRF do item okay
	MaFisVlIR(nItem)	// Calcula o Valor do IRRF do item. okay
	MaFisRdINSS(nItem)	// Calcula o Percentual de reducao do INSS do item okay
	MaFisBsINSS(nItem)	// Calcula a Base do INSS do item okay
	MaFisVlINSS(nItem)	// Calcula o Valor do INSS do item. okay
	MaFisBsISS(nItem)	// Calcula a Base do ISS do item okay
	MaFisVLISS(nItem)	// Calcula o valor do ISS do item okay
	MaFisBsCOF(nItem)	// Calcula a Base do COFINS do item okay
	MaFisVlCOF(nItem)	// Calcula o Valor do COFINS do item. okay
	MaFisBsPIS(nItem)	// Calcula a Base do PIS do item okay
	MaFisVlPIS(nItem)	// Calcula o Valor do PIS do item. okay
	MaFisVTot(nItem)	// Calcula o valor total do item okay
	MaFisBsCSL(nItem)	// Calcula a Base do CSLL do item okay
	MaFisVlCSL(nItem)	// Calcula o Valor do CSLL do item.okay
	_ItArred(nItem)	// Ajusta os arredondamentos do item
	MaFisLF(nItem)		// Atualiza os valores do Livro Fiscal
	MaFisLF3(nItem)
	MaFisLF2(nItem)		// Verifica se a TES possui RdMake para complemento/geracao dos Livros
	MaFisVTot(nItem)	// Calcula o valor total do item okay
EndCase

Conout("Recalc on " + cCampo + " linha " + cValToChar(nItem) + ": " + cValToChar(Seconds() - nSecs))

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MaFisLF  ³ Autor ³  Edson Maricate       ³ Data ³20.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza os livros fiscais para o item.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisLF(nItem)

Local lConsumo		:= .F.
Local lConsFinal	:= .F.
Local nRetVCtb		:= 0
Local nDescIpi		:= 0
Local nBICMOri    := 0
Local nBIPIOri    := 0

If lCalcLivro 

	lConsumo		:= MaFisConsumo(nItem)
	lConsFinal	:= MaFisConsFin()
	nRetVCtb		:= IIF(aTes[TS_INCSOL]<>"N",aNfItem[nItem][IT_VALSOL],0)
	nDescIpi		:= IIf(aTes[TS_TPIPI]=="B" .Or. (MV_IPIBRUT =="S" .And. aTes[TS_TPIPI] ==" "),aNfItem[nItem][IT_DESCONTO],0)
	nBICMOri    := aNfItem[nItem][IT_TOTAL]-IIf(aTes[TS_IPILICM] <> "1",aNfItem[nItem][IT_VALIPI],0)-nRetVCtb
	nBIPIOri    := aNfItem[nItem][IT_TOTAL]-IIf(aTes[TS_IPI]<>"R",aNfItem[nItem][IT_VALIPI],0)-nRetVCtb+nDescIPI
	
	aNfItem[nItem][IT_LIVRO]	:= aClone(MaFisRetLF())
	
	//If aTes[TS_LFICM] <> " " .Or. aTes[TS_LFIPI] <> " " .Or. (aNfCab[NF_OPERNF]=="S" .And. aTes[TS_LFISS] $"TIO")
	If aTes[TS_LFICM] <> "4" .OR. aTes[TS_LFIPI] <> "4" .OR. aTes[TS_LFISS] $"123"
		aNfItem[nItem][IT_LIVRO][LF_CFO] 		:= aNfItem[nItem][IT_CF]
		aNfItem[nItem][IT_LIVRO][LF_NFLIVRO]	:= aTes[TS_NRLIVRO]
		aNfItem[nItem][IT_LIVRO][LF_FORMULA]	:= aTes[TS_FORMULA]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o Valor dos Descontos na Observacao.                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aNfItem[nItem][IT_LIVRO][LF_VALOBSE]	:= aNfItem[nItem][IT_DESCONTO]+aNfItem[nItem][IT_DESCZF]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o Valor Contabil.                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aNfCab[NF_TIPONF] <> "I"
			aNfItem[nItem][IT_LIVRO][LF_VALCONT]	:= aNfItem[nItem][IT_TOTAL]
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o valor do ICMS do Frete Autonomo no Livro Fiscal    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aNfItem[nItem][IT_LIVRO][LF_ICMAUTO] := aNfItem[nItem][IT_VALICA]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tipo de Nota Fiscal.                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aNfCab[NF_TIPONF]$"DB"
			aNfItem[nItem][IT_LIVRO][LF_TIPO]	:= aNfCab[NF_TIPONF]
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Livro de ICMS                                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF !(aTes[TS_LFICM]$'4') .And. aTes[TS_ISS]<>"S"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Base do ICMS                                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aNfCab[NF_TIPONF] <> "I"
				If aTes[TS_BASEICM] > 0
					If !lConsumo
						aNfItem[nItem][IT_LIVRO][LF_BASEICM] := aNfItem[nItem][IT_BASEICM]
					Else
						If aTes[TS_LFICM] == "2" // Isentas 
							aNfItem[nItem][IT_LIVRO][LF_ISENICM] := aNfItem[nItem][IT_BASEICM] - aNfItem[nItem][IT_VIPIBICM]
							aNfItem[nItem][IT_LIVRO][LF_OUTRICM] := nBICMOri-aNfItem[nItem][IT_BASEICM]+aNfItem[nItem][IT_VIPIBICM]
						Else
							aNfItem[nItem][IT_LIVRO][LF_ISENICM] := nBICMOri-aNfItem[nItem][IT_BASEICM]+aNfItem[nItem][IT_VIPIBICM]
							aNfItem[nItem][IT_LIVRO][LF_OUTRICM] := aNfItem[nItem][IT_BASEICM]-aNfItem[nItem][IT_VIPIBICM]
						EndIf
					EndIf
				Else
					If aTes[TS_LFICM] == "1" // Tributadas
						aNfItem[nItem][IT_LIVRO][LF_BASEICM] := aNfItem[nItem][IT_BASEICM]
					EndIf

					If aTes[TS_LFICM] == "1" .Or. (aTes[TS_LFICM] == "2" .And. aTes[TS_DESPICM]=="5")
						aNfItem[nItem][IT_LIVRO][LF_BASEICM] := aNfItem[nItem][IT_BASEICM]
					EndIf						
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valor do ICMS Tributado                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aTes[TS_LFICM] =="1" .Or. (aTes[TS_BASEICM]<>0.And.!lConsumo) .Or. (aTes[TS_LFICM] == "2" .And. aTes[TS_DESPICM]=="5") 
				aNfItem[nItem][IT_LIVRO][LF_VALICM] := aNfItem[nItem][IT_VALICM]
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valor do ICMS no simples nacional                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Alltrim(MV_SIMPLES) == "S" .And. !Empty(aTES[TS_CSOSN])
				aNfItem[nItem][IT_LIVRO][LF_VALICSN] := aNfItem[nItem][IT_VALICSN]
				aNfItem[nItem][IT_LIVRO][LF_CSOSN]    := aTES[TS_CSOSN]
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valor da Coluna Isentas e Nao Tributadas                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aTes[TS_LFICM] =="2" // Isentas
				If aTes[TS_BASEICM] > 0
					If !lConsumo
						aNfItem[nItem][IT_LIVRO][LF_ISENICM] := nBICMOri-aNfItem[nItem][IT_BASEICM]+aNfItem[nItem][IT_VIPIBICM]
					EndIf
				Else
					aNfItem[nItem][IT_LIVRO][LF_ISENICM] := nBICMOri
					EndIf
				EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valor da Coluna Outras                                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aTes[TS_LFICM]=="3" // Outras
				If aTes[TS_BASEICM] > 0
					If !lConsumo
						aNfItem[nItem][IT_LIVRO][LF_OUTRICM] := nBICMOri-aNfItem[nItem][IT_BASEICM]+aNfItem[nItem][IT_VIPIBICM]
					EndIf
				Else
					aNfItem[nItem][IT_LIVRO][LF_OUTRICM] := nBICMOri
				EndIf
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ICMS Complementar                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aNfItem[nItem][IT_LIVRO][LF_ICMSCOMP]	:= aNfItem[nItem][IT_VALCMP]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ICMS Diferido                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aTes[TS_ICMSDIF]=="1,3"
			aNfItem[nItem][IT_LIVRO][LF_ICMSDIF]	:= aNfItem[nItem][IT_VALICM]
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ICMS Solidario.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aNfItem[nItem][IT_LIVRO][LF_ICMSRET]	:= aNfItem[nItem][IT_VALSOL]
		aNfItem[nItem][IT_LIVRO][LF_BASERET]	:= aNfItem[nItem][IT_BASESOL]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ICMS Aliquota                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aNfItem[nItem][IT_LIVRO][LF_BASEICM]==0
			aNfItem[nItem][IT_LIVRO][LF_ALIQICMS] := 0
		Else
			aNfItem[nItem][IT_LIVRO][LF_ALIQICMS] := aNfItem[nItem][IT_ALIQICM]
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando o IPI estiver na base do ICMS preencher o valor do IPI na Observ.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aNfItem[nItem][IT_LIVRO][LF_VALICM]==0 .Or. aTes[TS_BASEICM] > 0
			aNfItem[nItem][IT_LIVRO][LF_IPIOBS]   := aNfItem[nItem][IT_VIPIBICM]
		Else
			aNfItem[nItem][IT_LIVRO][LF_IPIOBS]   := 0
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Livro de IPI                                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !aTes[TS_LFIPI]$"4" .And. aTes[TS_ISS]<>"S" .And. aNfCab[NF_TIPONF] <> "I"
			If aTes[TS_BASEIPI] == 0
				Do Case
				Case aTes[TS_LFIPI] == "1" // Tributadas
					aNfItem[nItem][IT_LIVRO][LF_BASEIPI] := aNfItem[nItem][IT_BASEIPI]
					aNfItem[nItem][IT_LIVRO][LF_VALIPI]  := aNfItem[nItem][IT_VALIPI]
				Case aTes[TS_LFIPI] == "2" // Isentas
					aNfItem[nItem][IT_LIVRO][LF_ISENIPI] := nBIPIOri
				Case aTes[TS_LFIPI] == "3" // Outras
					aNfItem[nItem][IT_LIVRO][LF_OUTRIPI] := nBIPIOri
				EndCase
			Else
				If lConsumo
					If aTes[TS_LFIPI]=="2" // Isentas
						aNfItem[nItem][IT_LIVRO][LF_ISENIPI] := aNfItem[nItem][IT_BASEIPI]
						aNfItem[nItem][IT_LIVRO][LF_OUTRIPI] := nBIPIOri-aNfItem[nItem][IT_BASEIPI]
					Else
						aNfItem[nItem][IT_LIVRO][LF_ISENIPI] := nBIPIOri-aNfItem[nItem][IT_BASEIPI]
						aNfItem[nItem][IT_LIVRO][LF_OUTRIPI] := aNfItem[nItem][IT_BASEIPI]
					EndIf
				Else
					aNfItem[nItem][IT_LIVRO][LF_BASEIPI] := aNfItem[nItem][IT_BASEIPI]
					aNfItem[nItem][IT_LIVRO][LF_VALIPI]  := aNfItem[nItem][IT_VALIPI]
					aNfItem[nItem][IT_LIVRO][IIf(aTes[TS_LFIPI]=="2",LF_ISENIPI,LF_OUTRIPI)] := nBIPIOri-aNfItem[nItem][IT_BASEIPI]
				EndIf
			EndIf
		ElseIf aTes[TS_LFIPI] == "4" .And. aTes[TS_ISS] <> "S"
			aNfItem[nItem][IT_LIVRO][LF_IPIOBS]	:= aNfItem[nItem][IT_VALIPI]
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando o IPI possuir uma parte nao tributada, preencher o IPI na Observ.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lConsFinal
			If nBIPIOri<>aNfItem[nItem][IT_LIVRO][LF_BASEIPI] .And. aNfItem[nItem][IT_LIVRO][LF_VALIPI]<>0
				aNfItem[nItem][IT_LIVRO][LF_IPIOBS]   += NoRound((nBIPIOri-aNfItem[nItem][IT_LIVRO][LF_BASEIPI])*aNfItem[nItem][IT_LIVRO][LF_VALIPI]/aNfItem[nItem][IT_LIVRO][LF_BASEIPI],2)
			Else
				If aTes[TS_LFIPI]$"23" .And. aNfItem[nItem][IT_LIVRO][LF_VALIPI]==0
					aNfItem[nItem][IT_LIVRO][LF_IPIOBS]   := aNfItem[nItem][IT_VALIPI]
				EndIf
			EndIf
		EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Livro de ISS                                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aTes[TS_ISS] == "S"
			Do Case
			Case aTes[TS_LFISS] == "1"
				aNfItem[nItem][IT_LIVRO][LF_BASEICM] := aNfItem[nItem][IT_BASEISS]
				aNfItem[nItem][IT_LIVRO][LF_VALICM]  := aNfItem[nItem][IT_VALISS]
			Case aTes[TS_LFISS] == "2"
				aNfItem[nItem][IT_LIVRO][LF_ISENICM] := aNfItem[nItem][IT_BASEISS]
			Case aTes[TS_LFISS] == "3"
				aNfItem[nItem][IT_LIVRO][LF_OUTRICM] := aNfItem[nItem][IT_BASEISS]
			EndCase
			aNfItem[nItem][IT_LIVRO][LF_TIPO] := "S"
			aNfItem[nItem][IT_LIVRO][LF_CODISS] := aNfItem[nItem][IT_CODISS]
			If SF4->( FieldPos("F4_ISSST") ) > 0
				aNfItem[nItem][IT_LIVRO][LF_ISSST] := aTes[TS_ISSST]
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ISS Aliquota                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aNfItem[nItem][IT_LIVRO][LF_BASEICM]==0
				aNfItem[nItem][IT_LIVRO][LF_ALIQICMS] := 0
			Else
				aNfItem[nItem][IT_LIVRO][LF_ALIQICMS] := aNfItem[nItem][IT_ALIQISS]
			EndIf		
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava os Valores de Despesas                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aNfItem[nItem][IT_LIVRO][LF_DESPESA] := aNfItem[nItem][IT_DESPESA]+aNfItem[nItem][IT_FRETE]+aNfItem[nItem][IT_SEGURO]+aNfItem[nItem][IT_OUTDESP]
	EndIf
	
EndIf 	
	
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisRetLF³ Autor ³ Edson Maricate        ³ Data ³03.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna um array com a estrutura inicial do aLivro.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum.                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisRetLF()
//por Daniel Matos - Alteração da estrutura do Array.
//        1  2  3  4   5  6  7  8  9 10 11  12 13 14  15  16 17   18 19  20 21 22  23  24  25 26 27 28 29 30 31  32  33  34 35          36 37 38 39 40 41  42 43   44  45  46  47   48 49 50  51 52   53 54  55 56 57 58 59 60 61 62 63 64 65 66  67 68 69 70  71 
Return {"", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,"", 0, 0, "", "", 0, "", 0, "", 0, 0, "", "", 0, 0, 0, 0, 0, 0, "", "", "", 0,{0,0,0,0,0},"",0, 0, 0, 0, 0, "","", "", "", "", "", "", 0, 0, "", "", 0, 0,  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 , "" }


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaAliqISS ³ Autor ³  Edson Maricate       ³ Data ³03.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a aliquota para calculo do ISS.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaAliqISS(nItem)
Local nAliquota := 0

If _defined("IT_ALIQISS", nItem)
	Return
EndIf

If aTes[TS_ISS] == "S" //.And. aNfCab[NF_OPERNF] == "S"
	nAliquota := If ( SmProdField("ALIQISS") == 0 , MV_ALIQISS , SmProdField("ALIQISS") )
	
	If (SmProdField("CODISS")<>aNfItem[nItem][IT_CODISS])
		aNfItem[nItem][IT_CODISS]	:= SmProdField("CODISS")
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as Excecoes fiscais                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( !Empty(aNFitem[nItem][IT_EXCECAO]) ) .And. aNfItem[nItem][IT_EXCECAO][7] == "S"
		If ( aNFCab[NF_UFORIGEM]==aNFCab[NF_UFDEST] )
			If aNFItem[nItem][IT_EXCECAO][1] > 0
				nAliquota := aNfItem[nItem][IT_EXCECAO][1] //Aliquota Interna
			EndIf
		Else
			If (aNFItem[nItem][IT_EXCECAO][2] > 0)
				nAliquota := aNfItem[nItem][IT_EXCECAO][2] //Aliquota Externa
			EndIf
		EndIf
	EndIf
EndIf

aNfItem[nItem][IT_CALCISS] := aTes[TS_ISS]
aNfItem[nItem][IT_ALIQISS] := nAliquota

Return(nAliquota)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisBsISS³ Autor ³  Edson Maricate       ³ Data ³03.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a base de calculo do ISS                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisBsISS(nItem)
Local nBase := 0

If _defined("IT_BASEISS", nItem)
	Return
EndIf

If aNfItem[nItem][IT_CALCISS] == "S"
	nBase := aNfItem[nItem][IT_VALMERC]-aNfItem[nItem][IT_DESCONTO]
	If aTes[TS_BASEISS] > 0
		nBase := NoRound((nBase*aTes[TS_BASEISS])/100,2)
	EndIf
Else
	nBase := 0
EndIf
 
If aNfCab[NF_RECISS] == "2"
	nBase := 0
EndIf	

aNfItem[nItem][IT_BASEISS] := nBase


Return(nBase)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVLISS³ Autor ³  Edson Maricate       ³ Data ³03.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o valor do ISS do item.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisVLISS(nItem)

If _defined("IT_VALISS", nItem)
	Return
EndIf

If aNfItem[nItem][IT_CALCISS] == "S" //.And. aNfCab[NF_OPERNF] == "S"
	aNfItem[nItem][IT_VALISS] := aNfItem[nItem][IT_BASEISS]*aNfItem[nItem][IT_ALIQISS]/100
Else
	aNfItem[nItem][IT_VALISS] := 0
EndIf

Return(aNfItem[nItem][IT_VALISS])


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisIniLoad³ Autor ³ Edson Maricate      ³ Data ³09.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inicializa a carga dos itens Fiscais                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisIniLoad(nItem,aItemLoad)
Local aNewItem

If !MaFisFound("IT",nItem)
	Default aItemLoad := { ;
		"",;						//1 - Codigo do produto
		"   ",;						//2 - Codigo da TES
		"",;						//3 - ISS
		0,;							//4
		SPACE(LEN(SD1->D1_DOC)),;	//5 - Numero da NF Original
		SPACE(LEN(SD1->D1_SERIE)),;	//6 - Serie da NF Original
		0,;							//7
		0,;							//8
		;							//9 - RecNo da NF original
	}
	aNewItem := {"",;						//1 - Grupo de Tributacao
			{},;						//2 - Array contendo as excessoes Fiscais
			0,;							//3 - Aliquota de ICMS
			{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0},;		//4 - Valores de ICMS
			0,;							//5 - Aliquota de IPI
			{0,0,0},;					//6 - Valores de IPI
			aItemLoad[5],;				//7 - Numero da NF Original
			aItemLoad[6],;   			//8 - Serie da NF Original
			aItemLoad[9],;				//9 - RecNo da NF original
			0,;							//10 - Valor do desconto do item
			0,;							//11 - Valor do Frete
			0,;							//12 - Valor da despesa
			0,;							//13 - Valor do seguro
			0,;							//14 - Valor do frete autonomo
			0,; 						//15 - Valor da Mercadoria
			aItemLoad[1],;				//16 - Codigo do produto
			aItemLoad[2],;				//17 - Codigo da TES
			0 ,;						//18 - Valor Total do item
			"    ",;					//19 - Codigo FIscal de Operacao
			0 ,;						//20 - Valor do Funrural
			0 ,;              			//21 - Aliquota para calculo do FunRural
			.F.,;						//22 - Flag de controle para itens deletados
			MaFisRetLF() ,;				//23 - Array Contendo o demonstrativo fiscal
			{0,0,0,aItemLoad[3],""},;	//24 - Array contendo os valores de ISS
			{0,0,0,0},;					//25 - Array contendo os valores de IR
			{0,0,0,0},;					//26 - Array contendo os valores de INSS
			0 ,;						//27 - Valor da Embalagem
			{0,0,0,0,0,0,0,0,0,0,0,0,0,0},;				//28
			{0,0,0,0,0,0,0,0,0,0,0,0,0,0},;				//29
			{0,0,0,0,0,0,0,0,0,0,0,0,0,0},;				//30
			0,;							//31
			0,;							//32
			{{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""},{"",""}},;	//33
			aItemLoad[4],;				//34
			0,;							//35
			0,;							//36
			0,;							//37
			0,;							//38
			0,;							//39
			0,;							//40
			0,;							//41
			0,;							//42
			0,;			  			  	//43
			0,;			  				//44
			0,;			  				//45
			0,;							//46
			0,;							//47
			0,;							//48
			aItemLoad[7],;				//49
			aItemLoad[8],;				//50
			0,;							//51
			0,;							//52
			0,;							//53
			0,;							//54
			0,;							//55
			0,;							//56
			0,;							//57
			0,;							//58
			aNFCAB[NF_TIPONF],; 		//59
		    Iif (aNfCab[NF_OPERNF]=='S', "01", "0001"),;	//60
		    0,;							//61
			0,;		    				//62
			"",;						//63
			0,;                         //64
			0,;							//65
		    "",;						//66
		    {0,0,0},;					//67
			{"","","","","","",0,0,0,0,0,0,0,"",0},;		//68 - Impostos por item					
			0,;											// 69 - Valor do ICMS Diferido
			0,;							//70 - PIS
			0,;							//71 - PIS
			0,;							//72
			0,;							//73 - Valor de II
			0,;							//74 - Valor de Despesas não incidentes
		    0,;							//75 - Base do ICMS para UF destino
		    0,;							//76 - Aliquota do ICMS para UF destino
		    0,;							//77 - Percentual de FCP
		    0,;							//78 - Valor do ICMS para UF destino
		    .T.,;						//79 - Para sempre recalcular campos se for a primeira vez q tes é processada, para garantir que alíquotas estão preenchidas
		    {"","",0};					//80 - Recno do NCM
			}
	aadd(aNfItem,aNewItem)
	
	If Len(aNfitem) > 1
		aNfitem[Len(aNfitem)][IT_ITEM] := Soma1(aNfitem[Len(aNfitem)-1][IT_ITEM])
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa arrays de impostos variaveis                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aNfItem[nItem][IT_BASEIMP]:=Afill(aNfItem[nItem][IT_BASEIMP],0)
	aNfItem[nItem][IT_ALIQIMP]:=Afill(aNfItem[nItem][IT_ALIQIMP],0)
	aNfItem[nItem][IT_VALIMP]:=Afill(aNfItem[nItem][IT_VALIMP],0)
	aNfItem[nItem][IT_DESCIV]:=Afill(aNfItem[nItem][IT_DESCIV],{"","",""})
		
	aAdd(aItemDec,{Nil,Nil})
	aItemDec[Len(aItemDec)][1] := Array(aItemRef:Size)
	aItemDec[Len(aItemDec)][2] := Array(aItemRef:Size)
	aFill(aItemDec[Len(aItemDec)][1],0)
	aFill(aItemDec[Len(aItemDec)][2],0)
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisEndLoad³ Autor ³ Edson Maricate      ³ Data ³09.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Finaliza a carga dos itens Fiscais                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Item                                                ³±±
±±³          ³ExpN2 : Tipo de atualizacao do Item :                       ³±±
±±³          ³        1-(default) Executa o recalculo de todos os itens   ³±±
±±³          ³                    para efetuar a atualizacao do cabecalho ³±±
±±³          ³        2-Executa a soma do item para atualizacao do cabeca ³±±
±±³          ³                    lho.                                    ³±±
±±³          ³        3-Nao executa a atualizacao do cabecalho.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisEndLoad(nItem,nTipo)
Local aArea    := GetArea()
Local aAreaSB  := &(cAliasPROD+"->(GetArea())")
Local aAreaSF4 := SF4->(GetArea())
DEFAULT nTipo  := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona os registros necessarios                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAliasPROD)
If aNfItem[nItem][IT_RECNOSB1] <> 0 .And. cAliasPROD=="SB1"
	dbGoto(aNfItem[nItem][IT_RECNOSB1])
Else
	dbSetOrder(1)
	SMSeek(xFilial(cAliasPROD)+aNfItem[nItem][IT_PRODUTO])
EndIf
MaFisTes(aNfItem[nItem][IT_TES],aNfItem[nItem][IT_RECNOSF4],nItem)
MaFisNameIV(,nItem)	// Verifica o Nome dos Impostos Variaveis
_ItArred(nItem)	// Ajusta os arredondamentos
MaFisVTot(nItem)

MaFisLF(nItem)

MaFisLF2(nItem)

Do Case
Case nTipo == 1
	MaFisAtuCab()
Case nTipo == 2
	MaFisSomaIt(nItem)
EndCase

If bFisRefresh <> Nil
	Eval(bFisRefresh)
EndIf
If bLivroRefresh <> Nil
	Eval(bLivroRefresh)
EndIf

RestArea(aAreaSB)
RestArea(aAreaSF4)
RestArea(aArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisClear³ Autor ³ Edson Maricate        ³ Data ³09.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Limpa os itens da NF e zera as variaveis do cabecalho.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisClear()

If MaFisFound('NF')
	aNfItem := {}
	aItemDec:= {}
	If aSaveDec<>Nil
		aFill(aSaveDec,0)
	EndIf
	aAuxOri	:= {}
	MaFisAtuCab()
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisResum³ Autor ³ Edson Maricate        ³ Data ³13.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o Array de Resumos da NF.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisResumo(nValBase,nAliquota,nValor,cCodImp,cDescImp,cNomeRef,lForceVlr,lForceBs,lSoma)
Local nRS		:= 0
Local nRS2		:= 0
Local nIndice
DEFAULT lForceVlr	:= .F.
DEFAULT lForceBs	:= .F.
DEFAULT lSoma		:= .T.


If !Empty(aNfCab[NF_IMPOSTOS]).And.aNfCab[NF_IMPOSTOS][1][1]==""
	aNfCab[NF_IMPOSTOS] := {{'...','  ',0,0,0,'NEW'}}
	aNfCab[NF_IMPOSTOS2] := {{'...','  ',0,0,'NEW'}}
Else
	nRS	:= aScan(aNfCab[NF_IMPOSTOS],{|x| x[IMP_COD] ==cCodImp .And.;
		x[IMP_ALIQ]==nAliquota })
	nRS2:= aScan(aNfCab[NF_IMPOSTOS2],{|x| x[IMP_COD] ==cCodImp   })
EndIf

If aNfCab[NF_RELIMP] <> Nil .And. !Empty(aNfCab[NF_RELIMP])
	If cCodImp == "ICSN"
		nValBase 	:= IIf(aScan(aNfCab[NF_RELIMP],{|x|"BAS"+cNomeRef$x[3]})>0.Or.lForceBs,nValBase,0)
	Else
		nValBase 	:= IIf(aScan(aNfCab[NF_RELIMP],{|x|"BASE"+cNomeRef$x[3]})>0.Or.lForceBs,nValBase,0)
	EndIf
	nValor		:= IIf(aScan(aNfCab[NF_RELIMP],{|x|"VAL"+cNomeRef$x[3]})>0.Or.lForceVlr,nValor,0)
EndIf

If lSoma
	If nRS > 0
		aNfCab[NF_IMPOSTOS][nRS][IMP_BASE] 	+= nValBase
		aNfCab[NF_IMPOSTOS][nRS][IMP_VAL]  	+= nValor
	Else
		If cCodImp == "ICC" .And. nAliquota == 0 .And. nValor > 0
			nIndice := aScan(aNfCab[NF_IMPOSTOS],{|x| x[IMP_COD] =="ICM" })
			nAliquota := nValor * 100 / aNfCab[30][nIndice][3] 	//Cáculo de aliq complementar
			nAliquota += aNfCab[30][nIndice][4] 					//Aliq de ICMS compl + Aliq de ICMS
		EndIf
		aAdd(aNfCab[NF_IMPOSTOS],{cCodImp,cDescImp,nValBase,nAliquota,nValor,cNomeRef})
	EndIf

	If nRS2 > 0
		aNfCab[NF_IMPOSTOS2][nRS2][3] 	+= nValBase
		aNfCab[NF_IMPOSTOS2][nRS2][4] 	+= nValor
	Else
		aAdd(aNfCab[NF_IMPOSTOS2],{cCodImp,cDescImp,nValBase,nValor,cNomeRef})
	EndIf
Else
	If nRS > 0
		aNfCab[NF_IMPOSTOS][nRS][IMP_BASE] 	-= nValBase
		aNfCab[NF_IMPOSTOS][nRS][IMP_VAL]  	-= nValor
		If  aNfCab[NF_IMPOSTOS][nRS][IMP_BASE] <= 0 .And.;
				aNfCab[NF_IMPOSTOS][nRS][IMP_VAL]  <= 0
			aDel(aNfCab[NF_IMPOSTOS],nRS)
			aSize(aNfCab[NF_IMPOSTOS],Len(aNfCab[NF_IMPOSTOS])-1)
		EndIf
	EndIf

	If nRS2 > 0
		aNfCab[NF_IMPOSTOS2][nRS2][3] 	-= nValBase
		aNfCab[NF_IMPOSTOS2][nRS2][4] 	-= nValor
		If  aNfCab[NF_IMPOSTOS2][nRS2][3] <= 0 .And.;
				aNfCab[NF_IMPOSTOS2][nRS2][4]  <= 0
			aDel(aNfCab[NF_IMPOSTOS2],nRS2)
			aSize(aNfCab[NF_IMPOSTOS2],Len(aNfCab[NF_IMPOSTOS2])-1)
		EndIf
	EndIf
EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisRodape³ Autor ³ Edson Maricate       ³ Data ³13.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o Array de Resumos da NF.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisRodape(nTipo,;	// Quebra : 1 Imposto+Aliquota,  2-Imposto
					oJanela,;	// Janela onde sera montado
					aImpostos,;	// Relacao de Impostos que deverao aparecer ( Codigo )
					aPos,;		// Array contendo Posicao e Tamanho
					bValidPrg,;	// Validacao executada na Edicao dop Campo
					lVisual)	// So para visualizacao

Local oList
Local aTemp
Local oUser      := SmUserUtil()

If nTipo == 1
	aTemp	:= {{"","",0,0,0}}
	If ! Empty(aNfCab) 
		If ! Empty(aNfCab[NF_IMPOSTOS])
			aTemp	:= aNFCab[NF_IMPOSTOS]
		EndIf
	EndIf
Else
	aTemp	:= {{"","",0,0}}
	If ! Empty(aNfCab) 
		If ! Empty(aNfCab[NF_IMPOSTOS2])
			aTemp	:= aNFCab[NF_IMPOSTOS2]
		EndIf
	EndIf
EndIf

bFisRefresh	:= {|| MaFisRRefresh(oList,nTipo)}

If nTipo == 1
	oList := TWBrowse():New( aPos[1],aPos[2],aPos[3],aPos[4],,{STR0003,STR0004,STR0005,STR0006,STR0007},{30,90,50,30,50},oJanela,,,,,,,,,,,,.F.,,.T.,,.F.,,, ) //"Cod."###"Descricao"###"Base Imposto"###"Aliquota"###"Vlr. Imposto"
Else
	oList := TWBrowse():New( aPos[1],aPos[2],aPos[3],aPos[4],,{STR0003,STR0004,STR0005,STR0007},{30,90,50,50},oJanela,,,,,,,,,,,,.F.,,.T.,,.F.,,, ) //"Cod."###"Descricao"###"Base Imposto"###"Vlr. Imposto"
EndIf

oList:SetArray(aTemp)
If !lVisual
	If oUser:lAdmin .Or. !oUser:IsSellerUsr()
		oList:bLDblClick := {|| MaFisVRodape(oList,bValidPrg,nTipo)}
	EndIf
Endif	
oList:bLine := {|| MaFisLine(oList,aTemp,nTipo) }
oList:lAutoEdit	:= !lVisual
oList:Refresh()

Return oList

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisLine³ Autor ³ Edson Maricate         ³ Data ³13.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a linha de exibicao do ListBox atualizado.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisLine(oList,aTemp,nTipo)
Local aRet

If nTipo == 1
	aRet:= {aTemp[oList:nAt][1],;
		aTemp[oList:nAt][2],;
		IIf(ValType(aTemp[oList:nAt][3])=="N",TransForm(NoRound(aTemp[oList:nAt][3],2),"@E 999,999,999.99"),aTemp[oList:nAt][3]),;
		TransForm(aTemp[oList:nAt][4],"@E 999.99"),;
		IIf(valType(aTemp[oList:nAt][5])=="N",TransForm(NoRound(aTemp[oList:nAt][5],2),"@E 999,999,999.99"),aTemp[oList:nAt][5]) }
Else
	aRet:= {aTemp[oList:nAt][1],;
		aTemp[oList:nAt][2],;
		IIf(ValType(aTemp[oList:nAt][3])=="N",TransForm(NoRound(aTemp[oList:nAt][3]),"@E 999,999,999.99"),aTemp[oList:nAt][3]),;
		IIf(ValType(aTemp[oList:nAt][4])=="N",TransForm(NoRound(aTemp[oList:nAt][4]),"@E 999,999,999.99"),aTemp[oList:nAt][4]) }
EndIf

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVRoda³ Autor ³ Edson Maricate        ³ Data ³13.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o Array de Resumos da NF.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisVRodape(oList,bValidPrg,nTipo)

Local nPos		:= oList:nAT
Local nBaseAnt 	:= 0
Local nBase		:= nBaseAnt
Local nValAnt
Local nVal
Local cIniCpo	:= ''
Local lEditaVal	:= .F.
Local lEditaBas	:= .F.

If MaFisFound("NF") 
	nBaseAnt := IIf(nTipo==1, aNFCab[NF_IMPOSTOS][nPos][3], aNFCab[NF_IMPOSTOS2][nPos][3])
	nBase := nBaseAnt

	lEditaVal := IIf(aScan(aNfCab[NF_RELIMP],{|x|x[3]==AllTrim('IT_VAL'+IIf(nTipo==1,MaFisRet(,'NF_IMPOSTOS')[nPos][6],MaFisRet(,'NF_IMPOSTOS2')[nPos][5]))})>0 ;
				.Or.  aScan(aNfCab[NF_RELIMP],{|x|x[3]==AllTrim('NF_VAL'+IIf(nTipo==1,MaFisRet(,'NF_IMPOSTOS')[nPos][6],MaFisRet(,'NF_IMPOSTOS2')[nPos][5]))})>0 ,.T.,.F.)
	lEditaBas := IIf(aScan(aNfCab[NF_RELIMP],{|x|x[3]==AllTrim('IT_BASE'+IIf(nTipo=1,MaFisRet(,'NF_IMPOSTOS')[nPos][6],MaFisRet(,'NF_IMPOSTOS2')[nPos][5]))})>0 ;
				.Or.  aScan(aNfCab[NF_RELIMP],{|x|x[3]==AllTrim('NF_BASE'+IIf(nTipo=1,MaFisRet(,'NF_IMPOSTOS')[nPos][6],MaFisRet(,'NF_IMPOSTOS2')[nPos][5]))})>0 ,.T.,.F.)
				
				
	If IIf(nTipo==1,MaFisVldAlt(MaFisRet(,'NF_IMPOSTOS')[nPos][6]),MaFisVldAlt(MaFisRet(,'NF_IMPOSTOS')[nPos][5]))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a Edicao da Base do imposto                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lEditaBas
			MaFisEditCell(@nBase,oList,'@E 999,999,999.99',3,'Positivo()')
			If nBaseAnt<>nBase
				If nTipo == 1
					cIniCpo	:= 'IMP_BASE'
					MaFisAlt('IMP_BASE'+MaFisRet(,'NF_IMPOSTOS')[nPos][6],nBaseAnt,nPos)
					If Len(aNFCab[NF_IMPOSTOS]) >= nPos
						aNFCab[NF_IMPOSTOS][nPos][3] := nBase
					Else
						lEditaVal := .F.
					EndIf
				Else
					cIniCpo	:= 'NF_BASE'
					MaFisAlt('NF_BASE'+MaFisRet(,'NF_IMPOSTOS2')[nPos][5],nBase,nPos)
					If Len(aNFCab[NF_IMPOSTOS2]) >= nPos
						aNFCab[NF_IMPOSTOS2][nPos][3] := nBase
					Else
						lEditaVal := .F.
					EndIf
				EndIf
				Eval(bValidPrg)
				MaFisRRefresh(oList,nTipo)
			EndIf
		EndIf
	
	
		If lEditaVal
	
			nValAnt	:= IIf(nTipo==1,aNFCab[NF_IMPOSTOS][nPos][5],aNFCab[NF_IMPOSTOS2][nPos][4])
			nVal	:= nValAnt
	
			MaFisEditCell(@nVal,oList,'@E 999,999,999.99',IIf(nTipo==1,5,4),'Positivo()')
			If nValAnt<>nVal
				If nTipo == 1
					MaFisAlt('IMP_VAL'+MaFisRet(,'NF_IMPOSTOS')[nPos][6], nVal,nPos)
					If Len(aNFCab[NF_IMPOSTOS]) >= nPos
						aNFCab[NF_IMPOSTOS][nPos][5] := nVal
					Endif
				Else
					MaFisAlt('NF_VAL'+MaFisRet(,'NF_IMPOSTOS2')[nPos][5],nVal,nPos)
					If Len(aNFCab[NF_IMPOSTOS2]) >= nPos
						aNFCab[NF_IMPOSTOS2][nPos][4] := nVal
					Endif
				EndIf
				Eval(bValidPrg)
				MaFisRRefresh(oList,nTipo)
			EndIf
		EndIf
	EndIf
EndIf

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisEditCellLine³ Autor ³ Edson Maricate ³ Data ³13.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria um Get para edicao do Imposta no ListBox.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisEditCell(nValor,oBrowse,cPict,nCol,cValidCpo)
Local oDlg
Local oRect
Local oGet1
Local oBtn
Local cMacro := ''
Local nRow   := oBrowse:nAt
Local oOwner := oBrowse:oWnd
Local cValid := IIf(cValidCpo==Nil,'.T.',cValidCpo)+'.And.Eval(bChange)'


bChange := { ||  nValor := &cMacro,oBrowse:aArray[nRow,nCol] := &cMacro }
oRect := tRect():New(0,0,0,0)            // obtem as coordenadas da celula (lugar onde
oBrowse:GetCellRect(nCol,,oRect)   // a janela de edicao deve ficar)
aDim  := {oRect:nTop,oRect:nLeft,oRect:nBottom,oRect:nRight}

DEFINE MSDIALOG oDlg OF oOwner  FROM 0, 0 TO 0, 0 STYLE nOR( WS_VISIBLE, WS_POPUP ) PIXEL

cMacro := "M->CELL"
&cMacro:= nValor
cPict  := cPict

@ 0,0 MSGET oGet1 VAR &(cMacro) SIZE 0,0 OF oDlg FONT oOwner:oFont PICTURE cPict PIXEL HASBUTTON VALID &cValid
oGet1:Move(-2,-2, (aDim[ 4 ] - aDim[ 2 ]) + 4, aDim[ 3 ] - aDim[ 1 ] + 4 )

@ 0,0 BUTTON oBtn PROMPT "ze" SIZE 0,0 OF oDlg
oBtn:bGotFocus := {|| oDlg:nLastKey := VK_RETURN, oDlg:End(0)}

oGet1:cReadVar  := cMacro

ACTIVATE MSDIALOG oDlg ON INIT oDlg:Move(aDim[1],aDim[2],aDim[4]-aDim[2], aDim[3]-aDim[1])

oBrowse:nAt := nRow
SetFocus(oBrowse:hWnd)
oBrowse:Refresh()

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisRRefresh³ Autor ³ Edson Maricate     ³ Data ³13.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o Refresh no ListBox.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MaFisRRefresh(oList,nTipo)

Local aTemp

If nTipo == 1
	aTemp	:= {{"","",0,0,0}}
	If ! Empty(aNfCab) 
		IF ! Empty(aNfCab[NF_IMPOSTOS])
			aTemp	:= aNFCab[NF_IMPOSTOS]
		EndIf
	EndIf
Else    
	aTemp	:= {{"","",0,0}}
	If ! Empty(aNfCab) 
		IF ! Empty(aNfCab[NF_IMPOSTOS2])
			aTemp	:= aNFCab[NF_IMPOSTOS2]
		EndIf
	EndIf
EndIf

oList:SetArray(aTemp)
oList:bLine := {|| MaFisLine(oList,aTemp,nTipo) }
oList:Refresh()

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MaFisRef ³ Autor ³ Edson Maricate        ³ Data ³ 10.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa o calculo dos valores do item da NF.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Referencia                                         ³±±
±±³          ³ ExpC2 = Identificador do arquivo                           ³±±
±±³          ³ ExpC1 = Valor da Referencia                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA100 / MATA910                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisRef(cReferencia,cProg,xValor)
Local aArea	:= GetArea()
Local lRet 	:= .T.
Local nX,nY
Local cValid,cRefCols
Local lRodou := .F.

If MaFisFound('NF')
	If SubStr(cReferencia,1,2)=="NF"
		If lRet := MaFisVldAlt(cReferencia)
			MaFisAlt(cReferencia,xValor)
			If MaFisCanSum()
				For nY := 1 to Len(aCols)
					If MaFisFound("IT",nY)
						If _roda(nY, cReferencia)
							lRodou := .T.
							For nX	:= 1 to Len(aHeader)
								cValid	:= AllTrim(UPPER(aHeader[nX][6]))
								If "MAFISREF"$cValid
									nPosRef := AT('MAFISREF("',cValid) + 10
									cRefCols:=Substr(cValid,nPosRef,AT('","'+cProg+'",',cValid)-nPosRef )
									aCols[nY][nX]:= MaFisRet(nY,cRefCols)
								EndIf
							Next
						EndIf
					EndIf
				Next
			EndIf
		EndIf
		If MaFisCanSum()
			Eval(bRefresh)
		Endif
	Else
		MaFisIniLoad(n)
		If lRet := MaFisVldAlt(cReferencia,n)
			MaFisAlt(cReferencia,xValor,n)
			If MaFisCanSum()
				lRodou := .T.
				For nX	:= 1 to Len(aHeader)
					cValid	:= AllTrim(UPPER(aHeader[nX][6]))
					If "MAFISREF"$cValid
						nPosRef := AT('MAFISREF("',cValid) + 10
						cRefCols:=Substr(cValid,nPosRef,AT('","'+cProg+'",',cValid)-nPosRef )
						aCols[n][nX]:= MaFisRet(n,cRefCols)
					EndIf
				Next
			EndIf
		EndIf 
		
		// Executa o refresh se a rotina estiver sendo executa pelo menu.
		// SM4M010 - PEDIDO DE VENDA
		// SM4M030 - DOCUMENTO DE SAÍDA
		// SM2M030 - PEDIDO DE COMPRA
		// SM2M040 - DOCUMENTO DE ENTRADA
		// SM2M116 - CONHECIMENTO DE FRETE.

  		 //
   		 If MaFisCanSum() .And. lRodou .And. IsInCallStack({ "SM4M010", "SM4M030", "SM2M030", "SM2M040", "SM2M116", "SM1M400", "SMOS", "SM4M400", "SM2A140" })
			Eval(bRefresh)
		 EndIf
	EndIf
EndIf


RestArea(aArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MaIniRef³ Autor ³ Edson Maricate          ³ Data ³ 10.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializa as variaveis utilizadas no Retorno Fiscal       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATXFIS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaIniRef()

Local nX
Local nG
Local lArredBra	:=	(cPaisLoc == "BRA")
Local lCritArr	:=	(cPaisLoc == "BRA")
Local lArredICMS := .F. //
Local lArredIPI := .F.  //MV_RNDIPI
Local lArredDesc := .T.
Local lArredFun := .F.
Local lArredIss	:= .F.
local lAreedIRF := .F.
Local lArredINS	:= .F.
Local lArredCof := .F.
Local lArredCsl := .F.
Local lArredPis	:= .F.
Local lArredPS2 := .F.
aItemRef	:= HashMap():New()
aCabRef		:= HashMap():New()
aLFIs		:= HashMap():New()
aResRef		:= HashMap():New()



aItemRef:Put("IT_GRPTRIB", {"IT_GRPTRIB","1",,.F.,.F.})  	//Grupo de Tributacao
aItemRef:Put("IT_EXCECAO", {"IT_EXCECAO","2",,.F.,.F.})  	//Array da EXCECAO Fiscal
aItemRef:Put("IT_ALIQICM", {"IT_ALIQICM","3",40,.F.,.F.}) 	//Aliquota de ICMS
aItemRef:Put("IT_ICMS", {"IT_ICMS","4",,.F.,.F.})  		//Array contendo os valores de ICMS
aItemRef:Put("IT_BASEICM", {"IT_BASEICM",{4,1},70,lArredBra,lArredICMS})//Valor da Base de ICMS
aItemRef:Put("IT_VALICM", {"IT_VALICM",{4,2},80,lArredBra,lArredICMS})		//Valor do ICMS Normal
aItemRef:Put("IT_BASESOL", {"IT_BASESOL",{4,3},100,lArredBra,lArredICMS})	//Base do ICMS Solidario
aItemRef:Put("IT_ALIQSOL", {"IT_ALIQSOL",{4,4},40,.F.,.F.})	//Aliquota do ICMS Solidario
aItemRef:Put("IT_VALSOL", {"IT_VALSOL",{4,5},110,lArredBra,lArredICMS})	//Valor do ICMS Solidario
aItemRef:Put("IT_MARGEM", {"IT_MARGEM",{4,6},90,.F.,.F.})		//Margem de lucro para calculo da Base do ICMS Sol.
aItemRef:Put("IT_BICMORI", {"IT_BICMORI",{4,7},,lArredBra,lCritArr})	//Valor original da Base de ICMS
aItemRef:Put("IT_ALIQCMP", {"IT_ALIQCMP",{4,8},40,.F.,.F.})	//Aliquota para calculo do ICMS Complementar
aItemRef:Put("IT_VALCMP", {"IT_VALCMP",{4,9},80,lArredBra,lArredICMS})	//Valor do ICMS Complementar
aItemRef:Put("IT_BASEICA", {"IT_BASEICA",{4,10},71,lArredBra,lCritArr}) //Base do ICMS sobre o frete autonomo
aItemRef:Put("IT_VALICA", {"IT_VALICA",{4,11},81,lArredBra,lCritArr})  //Valor do ICMS sobre o frete autonomo
aItemRef:Put("IT_ALIQIPI", {"IT_ALIQIPI","5",40,lArredBra,lCritArr})  	//Aliquota de IPI
aItemRef:Put("IT_IPI", {"IT_IPI","6",,.F.,lCritArr})  		//Array contendo os valores de IPI
aItemRef:Put("IT_BASEIPI", {"IT_BASEIPI",{6,1},50,lArredBra,lCritArr})//Valor da Base do IPI
aItemRef:Put("IT_VALIPI", {"IT_VALIPI",{6,2},60,lArredBra,lArredIPI})	//Valor do IPI
aItemRef:Put("IT_BIPIORI", {"IT_BIPIORI",{6,3},,lArredBra,lCritArr})//Valor da Base Original do IPI
aItemRef:Put("IT_NFORI", {"IT_NFORI","7",20,.F.,.F.})  		//Numero da NF Original
aItemRef:Put("IT_SERORI", {"IT_SERORI","8",20,.F.,.F.})  		//Serie da NF Original
aItemRef:Put("IT_RECORI", {"IT_RECORI","9",20,.F.,.F.})  		//RecNo da NF Original (SD1/SD2)
aItemRef:Put("IT_DESCONTO", {"IT_DESCONTO","10",20,.T.,lArredDesc})	//Valor do Desconto
aItemRef:Put("IT_FRETE", {"IT_FRETE","11",20,.T.,lCritArr}) 		//Valor do Frete
aItemRef:Put("IT_DESPESA", {"IT_DESPESA","12",20,.T.,lCritArr}) 	//Valor das Despesas Acessorias
aItemRef:Put("IT_SEGURO", {"IT_SEGURO","13",20,.T.,lCritArr}) 		//Valor do Seguro
aItemRef:Put("IT_AUTONOMO", {"IT_AUTONOMO","14",20,.T.,lCritArr})	//Valor do Frete Autonomo
aItemRef:Put("IT_VALMERC", {"IT_VALMERC","15",,lArredBra,lCritArr}) 	//Valor da mercadoria
aItemRef:Put("IT_PRODUTO", {"IT_PRODUTO","16",10,.F.,.F.}) 	//Valor da mercadoria
aItemRef:Put("IT_TES", {"IT_TES","17",20,.F.,.F.}) 		//Codigo da TES
aItemRef:Put("IT_TOTAL", {"IT_TOTAL","18",,lArredBra,lCritArr}) 		//Valor Total do Item
aItemRef:Put("IT_CF", {"IT_CF","19",30,.F.,.F.}) 		//Codigo Fiscal de operacao
aItemRef:Put("IT_FUNRURAL", {"IT_FUNRURAL","20",,lArredBra,lArredFun})	//Valor do FunRural do Item
aItemRef:Put("IT_PERFUN", {"IT_PERFUN","21",,.F.,.F.}) 		//Aliquota para calculo do Funrural
aItemRef:Put("IT_DELETED", {"IT_DELETED","22",,.F.,.F.})		//Flag de controle para itens deletados
aItemRef:Put("IT_LIVRO", {"IT_LIVRO","23",,.F.,.F.})		//Array contendo o demonstrativo fiscal
aItemRef:Put("IT_ISS", {"IT_ISS","24",,.F.,.F.})			//Array contendo os valores de ISS
aItemRef:Put("IT_ALIQISS", {"IT_ALIQISS",{24,1},40,.F.,.F.})	//Aliquota de ISS do item
aItemRef:Put("IT_BASEISS", {"IT_BASEISS",{24,2},,lArredBra,lCritArr})	//Base de Calculo do ISS
aItemRef:Put("IT_VALISS", {"IT_VALISS",{24,3},,.T.,lArredIss}) 	//Valor do ISS do item
aItemRef:Put("IT_CODISS", {"IT_CODISS",{24,4},,.F.,.F.}) 	//Codigo Servico do item
aItemRef:Put("IT_IR", {"IT_IR","25",,.F.,.F.})			//Array contendo os valores do Imposto de renda
aItemRef:Put("IT_BASEIRR", {"IT_BASEIRR",{25,1},,.T.,lCritArr})	//Base do Imposto de Renda do item
aItemRef:Put("IT_REDIR", {"IT_REDIR",{25,2},,.F.,.F.}) 	//Percentual de Reducao da Base de calculo do IR
aItemRef:Put("IT_ALIQIRR", {"IT_ALIQIRR",{25,3},40,.F.,.F.}) 	//Percentual de calculo do Imposto de Renda
aItemRef:Put("IT_VALIRR", {"IT_VALIRR",{25,4},,lArredBra,lAreedIRF}) 	//Valor do Imposto de Renda do item
aItemRef:Put("IT_INSS", {"IT_INSS","26",,.F.,.F.})		//Array contendo os valores de INSS
aItemRef:Put("IT_BASEINS", {"IT_BASEINS",{26,1},,lArredBra,lCritArr}) 	//Base de calculo do INSS
aItemRef:Put("IT_REDINSS", {"IT_REDINSS",{26,2},,.F.,.F.})  	//Percentual de Reducao da Base de Calculo do INSS
aItemRef:Put("IT_ALIQINS", {"IT_ALIQINS",{26,3},,.F.,.F.}) 	//Aliquota de calculo do INSS
aItemRef:Put("IT_VALINS", {"IT_VALINS",{26,4},,lArredBra,lArredINS})  	//Valor do INSS do item
aItemRef:Put("IT_VALEMB", {"IT_VALEMB","27",,.T.,lCritArr})  		//Valor da embalagem do item
aItemRef:Put("IT_BASEIMP", {"IT_BASEIMP","28",,.F.,lCritArr})  	 //Bases dos Impostos Variaveis
For nG:=1 To NMAXIV
	aItemRef:Put("IT_BASEIV"+NumCpoImpVar(nG), {"IT_BASEIV"+NumCpoImpVar(nG),{28,nG},,lArredBra,lCritArr})
Next
aItemRef:Put("IT_ALIQIMP", {"IT_ALIQIMP","29",,.F.,.F.})  	 //Aliquotas dos Impostos Variaveis
For nG:=1 To NMAXIV
	aItemRef:Put("IT_ALIQIV"+NumCpoImpVar(nG), {"IT_ALIQIV"+NumCpoImpVar(nG),{29,nG},,.F.,.F.})
Next
aItemRef:Put("IT_VALIMP", {"IT_VALIMP","30",,.F.,.F.})  	 //Valores dos Impostos Variaveis
For nG:=1 To NMAXIV
	aItemRef:Put("IT_VALIV"+NumCpoImpVar(nG), {"IT_VALIV"+NumCpoImpVar(nG),{30,nG},,.T.,.F.})
Next
aItemRef:Put("IT_BASEDUP", {"IT_BASEDUP","31",,lArredBra,lCritArr}) 	//Valor da embalagem do item
aItemRef:Put("IT_DESCZF", {"IT_DESCZF","32",,lArredBra,lCritArr})	//Valor do desconto na ZOna Franca do Item
aItemRef:Put("IT_DESCIV", {"IT_DESCIV","33",,.F.,.F.})  	//Descricao dos Impostos Variaveis
aItemRef:Put("IT_QUANT", {"IT_QUANT","34",,.F.,.F.})	//Quantidade do Item
aItemRef:Put("IT_PRCUNI", {"IT_PRCUNI","35",,.F.,lCritArr})  //Preco Unitario do Item
aItemRef:Put("IT_VIPIBICM", {"IT_VIPIBICM","36",,lArredBra,lCritArr})		//Valor do IPI Incidente na Base de ICMS
aItemRef:Put("IT_PESO", {"IT_PESO","37",,.F.,.F.})			// Peso do Item
aItemRef:Put("IT_ICMFRETE", {"IT_ICMFRETE","38",82,lArredBra,lCritArr})  	//Valor do ICMS Relativo ao Frete
aItemRef:Put("IT_BSFRETE", {"IT_BSFRETE","39",72,lArredBra,lCritArr})		//Base do ICMS Relativo ao Frete
aItemRef:Put("IT_BASECFR", {"IT_BASECFR","40",,lArredBra,lCritArr})		//Base de calculo do COFINS
aItemRef:Put("IT_ALIQCFR", {"IT_ALIQCFR","41",40,.F.,.F.})		//Aliquota de calculo do COFINS
aItemRef:Put("IT_VALCFR", {"IT_VALCFR","42",,.T.,lArredCof})		//Valor do COFINS
aItemRef:Put("IT_BASECSL", {"IT_BASECSL","43",,lArredBra,lCritArr})	 	//Base de calculo do CSLL
aItemRef:Put("IT_ALIQCSL", {"IT_ALIQCSL","44",40,lArredBra,.F.})		//Aliquota de calculo do CSLL
aItemRef:Put("IT_VALCSL", {"IT_VALCSL","45",,.T.,lArredCsl})			//Valor do CSLL
aItemRef:Put("IT_BASEPSR", {"IT_BASEPSR","46",,lArredBra,lCritArr})		//Base de calculo do PIS
aItemRef:Put("IT_ALIQPSR", {"IT_ALIQPSR","47",40,.T.,.F.})		//Aliquota de calculo do PIS
aItemRef:Put("IT_VALPSR", {"IT_VALPSR","48",,lArredBra,lArredPis})			//Valor do PIS
aItemRef:Put("IT_RECNOSB1", {"IT_RECNOSB1","49",,.T.,.F.})		//RecNo SB1
aItemRef:Put("IT_RECNOSF4", {"IT_RECNOSF4","50",,.T.,.F.})		//RecNo SF4
aItemRef:Put("IT_VNAGREG", {"IT_VNAGREG","51",,lArredBra,lArredPis})		//Valor da mercadoria nao agregado ao NF_VALMERC
aItemRef:Put("IT_TOTTAX", {"IT_TOTTAX","52",,.T.,.F.})			//Valor total dos impostos/taxas incidentes no total da NF

aItemRef:Put("IT_BASEPIS", {"IT_BASEPIS","53",,lArredBra,lCritArr})		//Base de calculo do PIS 2
aItemRef:Put("IT_ALIQPIS", {"IT_ALIQPIS","54",40,.F.,.F.})		//Aliquota de calculo do PIS 2
aItemRef:Put("IT_VALPIS", {"IT_VALPIS","55",,.T.,lArredPS2})			//Valor do PIS 2
aItemRef:Put("IT_BASECOF", {"IT_BASECOF","56",,lArredBra,lCritArr})		//Base de calculo do COFINS 2
aItemRef:Put("IT_ALIQCOF", {"IT_ALIQCOF","57",40,.F.,.F.})		//Aliquota de calculo do COFINS 2
aItemRef:Put("IT_VALCOF", {"IT_VALCOF","58",,.T.,.T.})			//Valor do COFINS 2
aItemRef:Put("IT_ITEM", {"IT_ITEM","59",,.F.,.F.})	 					//Numero do Item
aItemRef:Put("IT_TOTRET", {"IT_TOTRET","61",,.F.,.T.})	 					//Total das retencoes
aItemRef:Put("IT_BDUPMERC", {"IT_BDUPMERC","62",,.F.,.T.})	 					//Valor base das mercadorias para geracao das duplicatas
aItemRef:Put("IT_ISSST", {"IT_ISSST","63",,.F.,.T.})
aItemRef:Put("IT_VALICSN", {"IT_VALICSN","64",,.F.,.T.})
aItemRef:Put("IT_BASICSN", {"IT_BASICSN","65",,.F.,.T.})
aItemRef:Put("IT_CSOSN", {"IT_CSOSN","66",,.F.,.T.})
aItemRef:Put("IT_ICMSDIF", {"IT_ICMSDIF","69",,.T.,lArredICMS}) //Valor do ICMS diferido
aItemRef:Put("IT_VALII", {"IT_VALII","73",,.F.,.F.}) //Valor do ICMS diferido
aItemRef:Put("IT_OUTDESP", {"IT_OUTDESP","74",20,.T.,lCritArr}) //Valor de Outras Despesas não aplicadas na base de calculo
aItemRef:Put("IT_BSICMDS", {"IT_BSICMDS","75",,.F.,.T.}) // Base do ICMS para UF destino
aItemRef:Put("IT_PICMDES", {"IT_PICMDES","76",,.F.,.T.}) // Aliquota do ICMS para UF destino
aItemRef:Put("IT_PERFCP", {"IT_PERFCP","77",,.F.,.T.}) // Percentual de FCP
aItemRef:Put("IT_VICMDES", {"IT_VICMDES","78",,.F.,.T.}) // Valor do ICMS para UF destino
aItemRef:Put("IT_FIRSTTES", {"IT_FIRSTTES","79",,.F.,.T.})// Determina se alguma TES já foi processada
aItemRef:Put("IT_NCMCOD", {"IT_NCMCOD",{80,1},,.F.,.T.})	//Código NCM
aItemRef:Put("IT_NCMIBGE", {"IT_NCMIBGE",{80,2},,.F.,.T.})	//IBGE do NCM
aItemRef:Put("IT_NCMCOD", {"IT_NCMCOD",{80,3},,.F.,.T.})	//Recno do NCM

aCabRef:Put("NF_TIPONF", {"NF_TIPONF","1"})
aCabRef:Put("NF_OPERNF", {"NF_OPERNF","2"}) 			//E-Entrada | S - Saida
aCabRef:Put("NF_CLIFOR", {"NF_CLIFOR","3"})  			//C-Cliente | F - Fornecedor
aCabRef:Put("NF_TPCLIFOR", {"NF_TPCLIFOR","4"})  		//Tipo do destinatario R,F,S,X -> 3,1,4,5
aCabRef:Put("NF_LINSCR", {"NF_LINSCR","5"})  			//Indica se o destino possui inscricao estadual
aCabRef:Put("NF_GRPCLI", {"NF_GRPCLI","6"})  			//Grupo de Tributacao
aCabRef:Put("NF_UFDEST", {"NF_UFDEST","7"})  			//UF do Destinatario
aCabRef:Put("NF_UFORIGEM", {"NF_UFORIGEM","8"})  		//UF de Origem
aCabRef:Put("NF_DESCONTO", {"NF_DESCONTO","10"}) 		//Valor Total do Deconto
aCabRef:Put("NF_FRETE", {"NF_FRETE","11"}) 			//Valor Total do Frete
aCabRef:Put("NF_DESPESA", {"NF_DESPESA","12"}) 		//Valor Total das Despesas Acessorias
aCabRef:Put("NF_SEGURO", {"NF_SEGURO","13"}) 			//Valor Total do Seguro
aCabRef:Put("NF_AUTONOMO", {"NF_AUTONOMO","14"})		//Valor Total do Frete Autonomo
aCabRef:Put("NF_ICMS", {"NF_ICMS","15"}) 			//Array contendo os valores de ICMS
aCabRef:Put("NF_BASEICM", {"NF_BASEICM",{15,1}}) 		//Valor da Base de ICMS
aCabRef:Put("NF_VALICM", {"NF_VALICM",{15,2}})		//Valor do ICMS Normal
aCabRef:Put("NF_BASESOL", {"NF_BASESOL",{15,3}})		//Base do ICMS Solidario
aCabRef:Put("NF_VALSOL", {"NF_VALSOL",{15,4}})		//Valor do ICMS Solidario
aCabRef:Put("NF_BICMORI", {"NF_BICMORI",{15,5}})		//Valor do ICMS Complementar
aCabRef:Put("NF_VALCMP", {"NF_VALCMP",{15,6}})		//Valor do ICMS Complementar
aCabRef:Put("NF_BASEICA", {"NF_BASEICA",{15,7}})       //Base do ICMS sobre o Frete Autonomo
aCabRef:Put("NF_VALICA", {"NF_VALICA",{15,8}})        //Valor do ICMS sobre o Frete Autonomo
aCabRef:Put("NF_IPI", {"NF_IPI","16"})  			//Array contendo os valores de IPI
aCabRef:Put("NF_BASEIPI", {"NF_BASEIPI",{16,1}}) 		//Valor da Base do IPI
aCabRef:Put("NF_VALIPI", {"NF_VALIPI",{16,2}})		//Valor do IPI
aCabRef:Put("NF_BIPIORI", {"NF_BIPIORI",{16,3}})		//Valor da Base Original do IPI
aCabRef:Put("NF_TOTAL", {"NF_TOTAL","17"})			//Valor Total da NF
aCabRef:Put("NF_VALMERC", {"NF_VALMERC","18"})			//Valor Total das mercadorias
aCabRef:Put("NF_FUNRURAL", {"NF_FUNRURAL","19"})	 	//Valor Total do Funrural
aCabRef:Put("NF_CODCLIFOR", {"NF_CODCLIFOR","20"})		//Codigo do Cliente/Fornecedor
aCabRef:Put("NF_LOJA", {"NF_LOJA","21"})	        //Loja do Cliente/Fornecedor
aCabRef:Put("NF_LIVRO", {"NF_LIVRO","22"})	    	//Array contendo os demonstrativos fiscais
aCabRef:Put("NF_ISS", {"NF_ISS","23"}) 			//Array contendo os Valores de ISS
aCabRef:Put("NF_BASEISS", {"NF_BASEISS",{23,1}})		//Base de Calculo do ISS
aCabRef:Put("NF_VALISS", {"NF_VALISS",{23,2}})		//Valor do ISS
aCabRef:Put("NF_IR", {"NF_IR","24"})		 		//Array contendo os valores do Imposto de renda
aCabRef:Put("NF_BASEIRR", {"NF_BASEIRR",{24,1}})		//Base do Imposto de Renda do item
aCabRef:Put("NF_VALIRR", {"NF_VALIRR",{24,2}})		//Valor do IR do item
aCabRef:Put("NF_INSS", {"NF_INSS","25"})			//Array contendo os valores de INSS
aCabRef:Put("NF_BASEINS", {"NF_BASEINS",{25,1}})		//Base de calculo do INSS
aCabRef:Put("NF_VALINS", {"NF_VALINS",{25,2}})		//Valor do INSS do item
aCabRef:Put("NF_NATUREZA", {"NF_NATUREZA","26"})		//Natureza utilizada na geracao dos titulos no financeiro.
aCabRef:Put("NF_VALEMB", {"NF_VALEMB","27"})			//Valor da Embalagem
aCabRef:Put("NF_IMPOSTOS", {"NF_IMPOSTOS","30"})		//Array contendo o resumo de Impostos
aCabRef:Put("NF_BASEDUP", {"NF_BASEDUP","31"})		//Array contendo o resumo de Impostos
aCabRef:Put("NF_RELIMP", {"NF_RELIMP","32"})		//Array contendo o resumo de Impostos
aCabRef:Put("NF_IMPOSTOS2", {"NF_IMPOSTOS2","33"})	//Array contendo o resumo de Impostos
aCabRef:Put("NF_DESCZF", {"NF_DESCZF","34"})	//Valor total do Desconto da Zona Franca
aCabRef:Put("NF_BASEIMP", {"NF_BASEIMP","36"})	//Array contendo as Bases de Impostos Variaveis
For nG:=1 To NMAXIV
	aCabRef:Put("NF_BASEIV"+NumCpoImpVar(nG), {"NF_BASEIV"+NumCpoImpVar(nG),{36,nG},.T.})
Next
aCabRef:Put("NF_VALIMP", {"NF_VALIMP","37"})   //Array contendo os valores de Impostos Agentina/Chile/Etc.
For nG:=1 To NMAXIV
	aCabRef:Put("NF_VALIV"+NumCpoImpVar(nG), {"NF_VALIV"+NumCpoImpVar(nG),{37,nG},.T.})
Next
aCabRef:Put("NF_TPCOMP", {"NF_TPCOMP","38"})    //Tipo de complemento  - F Frete , D Despesa Imp.
aCabRef:Put("NF_INSIMP", {"NF_INSIMP","39"})	  //Flag de Controle : Indica se podera inserir Impostos no Rodape.
aCabRef:Put("NF_PESO", {"NF_PESO","40"})      //Peso Total das mercadorias da NF
aCabRef:Put("NF_ICMFRETE", {"NF_ICMFRETE","41"}) //Valor do ICMS relativo ao frete
aCabRef:Put("NF_BSFRETE", {"NF_BSFRETE","42"})   //Base do ICMS relativo ao frete
aCabRef:Put("NF_BASECFR", {"NF_BASECFR","43"})   //Base de calculo do COFINS
aCabRef:Put("NF_VALCFR", {"NF_VALCFR","44"})	  //Valor do COFINS
aCabRef:Put("NF_BASECSL", {"NF_BASECSL","45"})	  //Base de calculo do CSLL
aCabRef:Put("NF_VALCSL", {"NF_VALCSL","46"})	  //Valor do CSLL
aCabRef:Put("NF_BASEPSR", {"NF_BASEPSR","47"})	  //Base de calculo do PIS
aCabRef:Put("NF_VALPSR", {"NF_VALPSR","48"})	  //Valor do PIS
aCabRef:Put("NF_AUXACUM", {"NF_AUXACUM","50"})	  //Acumulador para calculo de impostos
aCabRef:Put("NF_ALIQIR", {"NF_ALIQIR","51"})	  //Aliquota de IRF do Cliente
aCabRef:Put("NF_VNAGREG", {"NF_VNAGREG","52"}) //Valor da mercadoria nao agregado ao NF_VALMERC
aCabRef:Put("NF_TOTTAX", {"NF_TOTTAX","53"}) //Valor total dos impostos/taxas incidentes no total da NF

aCabRef:Put("NF_BASEPIS", {"NF_BASEPIS","54",.T.})	        //Base de calculo do PIS 2
aCabRef:Put("NF_VALPIS", {"NF_VALPIS","55",.T.})	        //Valor do PIS 2
aCabRef:Put("NF_BASECOF", {"NF_BASECOF","56",.T.})	        //Base de calculo do COFINS 2
aCabRef:Put("NF_VALCOF", {"NF_VALCOF","57",.T.})	        //Valor do COFINS 2

aCabRef:Put("NF_MOEDA", {"NF_MOEDA", "61",.T.})	  	    //Moeda da nota fiscal
aCabRef:Put("NF_TXMOEDA", {"NF_TXMOEDA","62",.F.}) 		    //Taxa da moeda para a nota fiscal
aCabRef:Put("NF_MINIMP", {"NF_MINIMP", "63",.F.}) 			//Minimo para calcular impostos variaveis
For nX:=1 To NMAXIV
	aCabRef:Put("NF_MINIV"+NumCpoImpVar(nX), {"NF_MINIV"+NumCpoImpVar(nX),{63,nX},.T.})
Next
aCabRef:Put("NF_ESPECIE", {"NF_ESPECIE","64",.F.})	        //Especie do Documento
aCabRef:Put("NF_BDUPMERC", {"NF_BDUPMERC","65",.F.})	        //Valor base das mercadorias para geracao das duplicatas
aCabRef:Put("NF_VALICSN", {"NF_VALICSN","66",.F.})	        //Valor total do icms de empresa optante pelo simples nacional
aCabRef:Put("NF_BASICSN", {"NF_BASICSN","67",.F.})	        //Base total do icms de empresa optante pelo simples nacional
aCabRef:Put("NF_SIMPNAC", {"NF_SIMPNAC","68",.F.})	        //Indica se opta pelo simples nacional
aCabRef:Put("NF_ICMSDIF", {"NF_ICMSDIF","69",.T.})	        //Valor do ICMS diferido
aCabRef:Put("NF_DTEMISS", {"NF_DTEMISS","70",.T.})	        //Data de emissão do documento
aCabRef:Put("NF_RECISS", {"NF_RECISS","71"})				 //Define se Recolhe ou não ISS
aCabRef:Put("NF_OUTDESP", {"NF_OUTDESP","72"})				 //Valor de Outras Despesas que não se aplicam na base

aResRef:Put("IMP_COD", {"IMP_COD",1})	// Codigo
aResRef:Put("IMP_DESC", {"IMP_DESC",2})	// Descricao
aResRef:Put("IMP_BASE", {"IMP_BASE",3})	// Base
aResRef:Put("IMP_ALIQ", {"IMP_ALIQ",4})	// Aliquota
aResRef:Put("IMP_VAL", {"IMP_VAL",5})	// Valor
aResRef:Put("IMP_NOME", {"IMP_NOME",6})	// Nome

aLFis:Put("LF_CFO", {"LF_CFO",1})		// Codigo Fiscal
aLFis:Put("LF_ALIQICMS", {"LF_ALIQICMS",2})	// Aliquota de ICMS
aLFis:Put("LF_VALCONT", {"LF_VALCONT",3})	// Valor Contabil
aLFis:Put("LF_BASEICM", {"LF_BASEICM",4})	// Base de ICMS
aLFis:Put("LF_VALICM", {"LF_VALICM",5})		// Valor do ICMS
aLFis:Put("LF_ISENICM", {"LF_ISENICM",6})	// ICMS Isento
aLFis:Put("LF_OUTRICM", {"LF_OUTRICM",7})	// ICMS Outros
aLFis:Put("LF_BASEIPI", {"LF_BASEIPI",8})	// Base de IPI
aLFis:Put("LF_VALIPI", {"LF_VALIPI",9})		// IPI Tributado
aLFis:Put("LF_ISENIPI", {"LF_ISENIPI",10})	// IPI Isento
aLFis:Put("LF_OUTRIPI", {"LF_OUTRIPI",11})	// IPI Outros
aLFis:Put("LF_OBSERV", {"LF_OBSERV",12})	// Observacao
aLFis:Put("LF_VALOBSE", {"LF_VALOBSE",13}) 	// Valor na Observacao
aLFis:Put("LF_ICMSRET", {"LF_ICMSRET",14})	// Valor ICMS Retido
aLFis:Put("LF_LANCAM", {"LF_LANCAM",15})	// Numero do Lancamento
aLFis:Put("LF_TIPO", {"LF_TIPO",16})		// Tipo de Lancamento
aLFis:Put("LF_ICMSCOMP", {"LF_ICMSCOMP",17})	// ICMS Complementar
aLFis:Put("LF_CODISS", {"LF_CODISS",18})	// Cod.Serv. ISS
aLFis:Put("LF_IPIOBS", {"LF_IPIOBS",19})	// IPI na Observacao
aLFis:Put("LF_NFLIVRO", {"LF_NFLIVRO",20})	// Numero do Livro
aLFis:Put("LF_ICMAUTO", {"LF_ICMAUTO",21})	// ICMS Frete Autonomo
aLFis:Put("LF_BASERET", {"LF_BASERET",22})	// Base do ICMS Retido
aLFis:Put("LF_FORMUL", {"LF_FORMUL",23})	// Flag de Fom. Proprio
aLFis:Put("LF_FORMULA", {"LF_FORMULA",24})	// Formula
aLFis:Put("LF_DESPESA", {"LF_DESPESA",25})	// Despesas Acessorias
aLFis:Put("LF_ICMSDIF", {"LF_ICMSDIF",26})	// Icms Diferido
aLFis:Put("LF_TRFICM", {"LF_TRFICM",27})					// Icms Transferido
aLFis:Put("LF_OBSICM", {"LF_OBSICM",28})	  // Icms na coluna de observacoes
aLFis:Put("LF_OBSSOL", {"LF_OBSSOL",29})	  // Solidario na coluna de observacoes
aLFis:Put("LF_SOLTRIB", {"LF_SOLTRIB",30})	  // Valor do ICMS Solidario que possui tributacao com credito de imposto
aLFis:Put("LF_CFOEXT", {"LF_CFOEXT",31})	  // Codigo Fiscal Extendido
aLFis:Put("LF_ISSST", {"LF_ISSST",32})	  // Codigo Fiscal Extendido 
aLFis:Put("LF_RECISS", {"LF_RECISS",33})	  // Codigo Fiscal Extendido 
aLFis:Put("LF_ISSSUB", {"LF_ISSSUB",34})    // ISS de Sub-empreitada.
aLFis:Put("LF_CREDST", {"LF_CREDST",36})    // Credito / Debito Substituição tributária.
aLFis:Put("LF_CRDEST", {"LF_CRDEST",37}) 					// Valor do Credito Estimulo Manaus
aLFis:Put("LF_CRDPRES", {"LF_CRDPRES",38})   				// Valor do Credito Presumido
aLFis:Put("LF_SIMPLES", {"LF_SIMPLES",39})  				    // Valor do ICMS para clientes optantes pelo Simples - SC
aLFis:Put("LF_CRDTRAN", {"LF_CRDTRAN",40})  					// Valor do Credito Presumido - RJ - Prestacao de Servico de Transporte
aLFis:Put("LF_CFOEXT", {"LF_CFOEXT",31})  					// CFOP EXTENDIDO
aLFis:Put("LF_CRDZFM", {"LF_CRDZFM",41})   					// Valor do Credito Presumido - Zona Franca de Manaus - Entradas Interestaduais
aLFis:Put("LF_CNAE", {"LF_CNAE",42})   					// Codigo da Atividade Economica da Prestacao de Servicos
aLFis:Put("LF_IDENT", {"LF_IDENT",43})   					// Codigo da Atividade Economica da Prestacao de Servicos
aLFis:Put("LF_CLASFIS", {"LF_CLASFIS",44})                  //Classificacao fiscal (F4_SITTRIB+SmProdField("ORIGEM"))
aLFis:Put("LF_CTIPI", {"LF_CTIPI",45})	                    //Codigo Tributacao IPI
aLFis:Put("LF_ESTOQUE", {"LF_ESTOQUE",46})                  //Movimentacao fisica de estoque
aLFis:Put("LF_DESPIPI", {"LF_DESPIPI",47})                  //IPI sobre despesas acessorias
aLFis:Put("LF_POSIPI", {"LF_POSIPI",48})                   //NCM Produto  
aLFis:Put("LF_OUTRRET", {"LF_OUTRRET",49})   //ICMS Retido escriturado coluna Outros
aLFis:Put("LF_ISENRET", {"LF_ISENRET",50})    //ICMS Retido escriturado coluna Isento
aLFis:Put("LF_ITEMORI", {"LF_ITEMORI",51})    //Item da NF Origem
aLFis:Put("LF_CFPS", {"LF_CFPS",52})    ////Codigo Fiscal de Prestacao de Servico
aLFis:Put("LF_ALIQIPI", {"LF_ALIQIPI",53})    ////Aliquota de IPI
aLFis:Put("LF_CRPRST", {"LF_CRPRST",54})    //valor Credito Presumido Substituicao Tributaria retido pelo contratante do servico de transporte - Decreto 44.147/2005 (MG)
aLFis:Put("LF_TRIBRET", {"LF_TRIBRET",55})   //ICMS Retido escriturado coluna Tributado
aLFis:Put("LF_DESCZFR", {"LF_DESCZFR",56})   //Desconto Zona Franca de Manaus
aLFis:Put("LF_BASEPS3", {"LF_BASEPS3",57})   //Base PIS Subst. Tributaria    
aLFis:Put("LF_ALIQPS3", {"LF_ALIQPS3",58})   //Aliquota do PIS Subst. Tributaria    
aLFis:Put("LF_VALPS3", {"LF_VALPS3",59})    //Valor do PIS Subst. Tributaria    
aLFis:Put("LF_BASECF3", {"LF_BASECF3",60})   //Base da Cofins Subst. Tributaria
aLFis:Put("LF_ALIQCF3", {"LF_ALIQCF3",61})   //Aliquota da da Cofins Subst. Tributaria
aLFis:Put("LF_VALCF3", {"LF_VALCF3",62})    //Valor da da Cofins Subst. Tributaria
aLFis:Put("LF_CRPRELE", {"LF_CRPRELE",63})   //Valor Credito Presumido sobre Saidas de Produtos Industrializados nos termos do Art. 2o, 2o-A e 7o do Decreto 4.316/1995 (BA)
aLFis:Put("LF_ISSMAT", {"LF_ISSMAT",64})    //Valor do abatimento na base de calculo do ISS referente ao material aplicado
aLFis:Put("LF_VALFDS", {"LF_VALFDS",65}) 	//Valor do Fundersul - Mato Grosso do Sul
aLFis:Put("LF_ESTCRED", {"LF_ESTCRED",66}) 	//Valor do Estorno de Credito/Debito
aLFis:Put("LF_CRPRSIM", {"LF_CRPRSIM",67})   //Valor Crédito Presumido Simples Nacional - SC, nas aquisições de fornecedores que se enquadram no simples
aLFis:Put("LF_BASETST", {"LF_BASETST",68})	//Base do ICMS de transporte Substituicao Tributaria
aLFis:Put("LF_VALTST", {"LF_VALTST",69})	//Valor do ICMS de transporte Substituicao Tributaria

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MaFisSave³ Autor ³ Edson Maricate         ³ Data ³ 10.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Salva a NF atual em uma area temporaria.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATXFIS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MaFisSave()

If aMaster == Nil
	aMaster := {}
EndIf

aAdd(aMaster,{aClone(aNfCab),;
	aClone(aSaveDec),;
	aClone(aNfItem),;
	aClone(aItemDec),;
	bFisRefresh,;
	bLivroRefresh,;
	aClone(aBrwLF),;
	aClone(aStack),;
	aClone(aRefSD1),;
	aClone(aRefSD2),;
	aClone(aSaveDec),;
	aClone(aAuxOri),;
	cAliasProd})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MaFisRestore³ Autor ³ Edson Maricate      ³ Data ³ 10.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega a NF salva em uma area temporaia.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATXFIS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisRestore()

Local nUltimo := Len(aMaster)

aNfCab		 := aClone(aMaster[nUltimo][1])
aSaveDec	 := aClone(aMaster[nUltimo][2])
aNfItem		 := aClone(aMaster[nUltimo][3])
aItemDec	 := aClone(aMaster[nUltimo][4])
bFisRefresh  := aMaster[nUltimo][5]
bLivroRefresh:= aMaster[nUltimo][6]
aBrwLF	     := aClone(aMaster[nUltimo][7])
aStack		 := aClone(aMaster[nUltimo][8])
aRefSD1		 := aClone(aMaster[nUltimo][9])
aRefSD2		 := aClone(aMaster[nUltimo][10])
aSaveDev	 := aClone(aMaster[nUltimo][11])
aAuxOri		 := aClone(aMaster[nUltimo][12])
cAliasProd	 := aMaster[nUltimo][13]

aMaster      := aSize(aMaster,nUltimo-1)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MaFisIniPC³ Autor ³ Edson Maricate        ³ Data ³20.05.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializa as funcoes Fiscais com o Pedido de Compras      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MaFisIniPC(ExpC1,ExpC2)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Numero do Pedido                                  ³±±
±±³          ³ ExpC2 := Item do Pedido                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR110,MATR120,Fluxo de Caixa                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MaFisIniPC(cPedido,cItem)

Local aArea		:= GetArea()
Local aAreaSC7	:= SC7->(GetArea())
Local cValid	:= ''
Local nPosRef	:= 0
Local nItem		:= 0
Local cItemDe	:= IIf(cItem==Nil,'',cItem)
Local cItemAte	:= IIf(cItem==Nil,'ZZ',cItem)
Local cRefCols	:= ''
Local cFilCod   := xFilial("SC7")

dbSelectArea("SC7")
dbSetOrder(1)
If	SMSeek(cFilCod+cPedido+cItemDe)
	MaFisEnd()
	MaFisIni(SC7->C7_FORNECE,SC7->C7_LOJA,"F","N","R",{})
	While !Eof() .And. SC7->C7_FILIAL == cFilCod .And. SC7->C7_FILIAL+SC7->C7_NUM == xFilial()+cPedido .And. ;
			SC7->C7_ITEM <= cItemAte
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicia a Carga do item nas funcoes MATXFIS  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nItem++
		MaFisIniLoad(nItem)
		dbSelectArea("SX3")
		SMSeek('SC7')
		While !EOF() .And. (X3_ARQUIVO == 'SC7')
			cValid	:= AllTrim(UPPER(SX3->X3_VALID))
			If "MAFISREF"$cValid
				nPosRef := AT('MAFISREF("',cValid) + 10
				cRefCols:=Substr(cValid,nPosRef,AT('","MT120",',cValid)-nPosRef )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Carrega os valores direto do SC7.           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaFisLoad(cRefCols,&("SC7->"+ SX3->X3_CAMPO),nItem)
			EndIf
			dbSkip()
		End
		MaFisEndLoad(nItem,2)
		dbSelectArea('SC7')
		dbSkip()
	End
EndIf

RestArea(aAreaSC7)
RestArea(aArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MaFisRelImp³ Autor ³ Edson Maricate       ³ Data ³21.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna um array contendo todos os impostos suportados pelos³±±
±±³          ³arquivos passados para a funcao.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : Codigo de referencia ao programa                    ³±±
±±³          ³ExpA2 : Array contendo o Alias dos arquivos                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA103,MATA116,MATA119,MATA150,MATA120,MATA930             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisRelImp(cProg,aAlias)

Local ny
Local nPos
Local aArea		:= GetArea()
Local aRet		:= {}
Local cRefCols	:= ''
Local cValid	:= ''
Local nPosRef	:= 0
Local nX 		:= 0

For nX 	:= 1 to Len(aAlias)
	aCampos := FieldList(aAlias[nx])
	For ny := 1 to Len(aCampos)
		If (nPos := Ascan(aCampos[ny][SD_FVALID],{|x| x[1] == 128})) > 0
			cValid := UPPER(AllTrim(aCampos[ny][SD_FVALID][nPos][2]))
		Else
			cValid := ""
		EndIf
		If "MAFISREF"$AllTrim(UPPER(cValid))
			nPosRef := AT('MAFISREF("',cValid) + 10
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria o Array contendo a relacao Campo x Referencia ³
			//³ [RELIMP] : [1] - Alias                             ³
			//³            [2] - Campo                             ³
			//³            [3] - Referencia                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd(aRet,{aAlias[nX],AllTrim(aCampos[ny][SD_FFIELD]),MaFisGetRF(cValid)[1]})
		EndIf
	Next ny
Next

RestArea(aArea)

Return aRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MaColsToFis³ Autor ³ Edson Maricate       ³ Data ³ 01.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza os valores da funcao Fiscal com o aCols.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaColsToFis(aHeader,aCols,nItem,cProg,lRecalc)

Local nX       := 0
Local nY       := 0
Local cValid   := ""
Local nItemIni := IIf(nItem==Nil,1,nItem)
Local nItemAte := IIf(nItem==Nil,Len(aCols),nItem)

For nY := nItemIni to nItemAte
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a Carga do item nas funcoes MATXFIS  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MaFisIniLoad(nY)
	For nX	:= 1 To Len(aHeader)
		cValid	:= AllTrim(UPPER(aHeader[nX][6]))
		cRefCols := MaFisGetRf(cValid)[1]
		If !Empty(cRefCols) .And. MaFisFound("IT",nY)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Carrega os valores direto do SD1.           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaFisLoad(cRefCols,aCols[nY][nX],nY)
		EndIf
	Next nX
	If lRecalc
		MaFisRecal("IT_",nY)
		For nX	:= 1 To Len(aHeader)
			cValid	:= AllTrim(UPPER(aHeader[nX][6]))
			cRefCols := MaFisGetRf(cValid)[1]
			If !Empty(cRefCols) .And. MaFisFound("IT",nY)
				aCols[nY][nX]:= MaFisRet(nY,cRefCols)
			EndIf
		Next nX
	EndIf
	MaFisEndLoad(nY)
Next nY
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MaFisToCols³ Autor ³ Edson Maricate       ³ Data ³ 01.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza os valores do aCols com os valores da Funcao Fiscal³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisToCols(aHeader,aCols,nItem,cProg)

Local nX        := 0
Local nY        := 0
Local nItemIni	:= IIf(nItem==Nil,1,nItem)
Local nItemAte	:= IIf(nItem==Nil,Len(aCols),nItem)

For nY := nItemIni to nItemAte
	For nX	:= 1 to Len(aHeader)
		cValid	:= AllTrim(UPPER(aHeader[nX][6]))
        cRefCols := MaFisGetRF(cValid)[1]
		If !Empty(cRefCols) .And. MaFisFound("IT",nY)
			aCols[nY][nX]:= MaFisRet(nY,cRefCols)
		EndIf
	Next nX
Next nY
Return .T.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MaFisGet³ Autor ³ Edson Maricate          ³ Data ³ 01.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao utilizada no Pedido de Vendas ( Exclusivamente ) para³±±
±±³          ³criar a referencia do campo no tratamento fiscal.           ³±±
±±³          ³Obs.: nao executa o calculo do imposto, apenas utiliza o    ³±±
±±³          ³      valor informado na preparacao da Nota Fiscal.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA410,MATA461                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisGet(cReferencia)

Return .T.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MaFisOrdem³ Autor ³ Edson Maricate        ³ Data ³ 01.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a ordem utilizada pela rotina de calculo de impostos³±±
±±³          ³da referencia solicitada.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA461, Esta ordem e utilizada na rotina de Geracao de NF  ³±±
±±³          ³         de Saida permitindo que os impostos informados no  ³±±
±±³          ³         SC6 atraves da Funcao MaFisGet() nao sejam recal-  ³±±
±±³          ³         culados pela Funcao Fiscal.                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisOrdem(cReferencia)
Local aPos
Local nOrdem := 10000

If aItemRef == Nil
	MaIniRef()
EndIf


If Substr(cReferencia,1,2) == "IT"
	aPos	:= aItemRef:Get(cReferencia)
	If aPos != nil
		nOrdem	:= aPos[3]
	EndIf
ElseIf Substr(cReferencia,1,2) == "NF"
	aPos	:= aCabRef:Get(cReferencia)
	If aPos != nil .And. Len(aPos) == 3
		nOrdem := aPos[3]
	EndIf
EndIf

Return nOrdem


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisBSIV³ Autor ³ Edson Maricate         ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o calculo da Base dos Impostos Variaveis            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero do Imposto ( 1 a 6 )                          ³±±
±±³          ³ExpN2: Item a ser calculado                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisBSIV(nImposto,nItem)
Local nBaseRet,nImp:=Len(aTes[TS_SFC])
Local nImpde  := IIF(nImposto==Nil,1,nImposto)
Local nImpAte := IIF(nImposto==Nil,nImp,nImposto)
Private aInfo   //Definida como private pois é usada numa macro    := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a TES possui tratamento para Impostos Variaveis  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aTes[TS_SFC])
	For nImposto := nImpDe to nImpAte
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa o calculo atraves da Funcao cadastrada no SFB        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aInfo := {aTes[TS_SFC][nImposto][SFC_IMPOSTO],aTes[TS_SFC][nImposto][SFB_CPOIMP]}
		nImp  := NumCpoImpVar(aInfo[2])
		If aNfCab[NF_OPERNF] == "E"
			If !Empty(aTes[TS_SFC][nImposto][SFB_FORMENT])
			   If cPaisLoc <> "BRA"
			      nBaseRet :=  &(aTes[TS_SFC][nImposto][SFB_FORMENT]+'("B",'+Str(nItem)+',aInfo)')
				  If ValType(nBaseRet) == "N"
				  	 aNfItem[nItem][IT_BASEIMP][nImp]:= nBaseRet
			      EndIf
			   Else
			      aNfItem[nItem][IT_BASEIMP][nImp]:= ExecBlock(aTes[TS_SFC][nImposto][SFB_FORMENT],.F.,.F.,{"B",nItem,aInfo})
			   EndIf
			   aNfItem[nItem][IT_DESCIV][nImp] := {aTes[TS_SFC][nImposto][SFC_IMPOSTO],aTes[TS_SFC][nImposto][SFB_DESCR],aTes[TS_SFC][nImposto][SFC_CALCULO]}			   
		    EndIf
		Else
			If !Empty(aTes[TS_SFC][nImposto][SFB_FORMSAI])
			   If cPaisLoc <> "BRA"
					nBaseRet :=  &(aTes[TS_SFC][nImposto][SFB_FORMSAI]+'("B",'+Str(nItem)+',aInfo)')
					If ValType(nBaseRet) == "N"
						aNfItem[nItem][IT_BASEIMP][nImp]:= nBaseRet
					EndIf
			   Else
					aNfItem[nItem][IT_BASEIMP][nImp]:= ExecBlock(aTes[TS_SFC][nImposto][SFB_FORMSAI],.F.,.F.,{"B",nItem,aInfo})
			   EndIf
			   aNfItem[nItem][IT_DESCIV][nImp] := {aTes[TS_SFC][nImposto][SFC_IMPOSTO],aTes[TS_SFC][nImposto][SFB_DESCR],aTes[TS_SFC][nImposto][SFC_CALCULO]}			   
			EndIf
		EndIf
	Next
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Zera todas as aliquotas.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nImposto := 1 to NMAXIV
		aNFItem[nItem][IT_BASEIMP][nImposto]:= 0
		aNfItem[nItem][IT_DESCIV][nImposto] := {"","",""}
	Next
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVLIV³ Autor ³ Edson Maricate         ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o calculo do Valor dos Impostos Variaveis           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero do Imposto ( 1 a 6 )                          ³±±
±±³          ³ExpN2: Item a ser calculado                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisVLIV(nImposto,nItem)

Local nValImp,nImp:=Len(aTes[TS_SFC])
Local nImpde :=IIF(nImposto==Nil,1,nImposto)
Local nImpAte:=IIF(nImposto==Nil,nImp,nImposto)
Private aInfo   //Definida como private pois é usada numa macro
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a TES possui tratamento para Impostos Variaveis  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aTes[TS_SFC])
	For nImposto := nImpDe to nImpAte
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa o calculo atraves da Funcao cadastrada no SFB        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aInfo := {aTes[TS_SFC][nImposto][SFC_IMPOSTO],aTes[TS_SFC][nImposto][SFB_CPOIMP]}
		nImp:=NumCpoImpVar(aInfo[2])
		If aNfCab[NF_OPERNF] == "E"
			If !Empty(aTes[TS_SFC][nImposto][SFB_FORMENT])
			   If cPaisLoc <> "BRA"
					nValImp :=  &(aTes[TS_SFC][nImposto][SFB_FORMENT]+'("V",'+Str(nItem)+',aInfo)')
					If ValType(nValImp) == "N"
						aNfItem[nItem][IT_VALIMP][nImp]:= nValImp
					EndIf
			   Else
					aNfItem[nItem][IT_VALIMP][nImp]:= ExecBlock(aTes[TS_SFC][nImposto][SFB_FORMENT],.F.,.F.,{"V",nItem,aInfo})
			   EndIf
			EndIf
		Else
			If !Empty(aTes[TS_SFC][nImposto][SFB_FORMSAI])
			   If cPaisLoc <>"BRA"
					nValImp :=  &(aTes[TS_SFC][nImposto][SFB_FORMSAI]+'("V",'+Str(nItem)+',aInfo)')
					If ValType(nValImp) == "N"
						aNfItem[nItem][IT_VALIMP][nImp]:= nValImp
					EndIf
			   Else
			        aNfItem[nItem][IT_VALIMP][nImp]:= ExecBlock(aTes[TS_SFC][nImposto][SFB_FORMSAI],.F.,.F.,{"V",nItem,aInfo})
			   EndIf
			EndIf
		EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica as Propriedades do Imposto                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aTes[TS_SFC][nImposto][SFC_INCDUPL] == "1"
			aNfItem[nItem][IT_BASEDUP] += aNfItem[nItem][IT_VALIMP][nImp]
		EndIf
		If aTes[TS_SFC][nImposto][SFC_INCNOTA] == "1"
			aNfItem[nItem][IT_TOTAL] += aNfItem[nItem][IT_VALIMP][nImp]
		EndIf
	Next
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Zera todas as aliquotas.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nImposto := 1 to NMAXIV
		aNFItem[nItem][IT_VALIMP][nImposto]:= 0
	NExt
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisAliqIV³ Autor ³ Edson Maricate       ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o calculo da Aliquota dos Impostos Variaveis        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero do Imposto ( 1 a 6 )                          ³±±
±±³          ³ExpN2: Item a ser calculado                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisAliqIV(nImposto,nItem)

Local nAliqImp,nImp:=Len(aTes[TS_SFC])
Local nImpde :=IIF(nImposto==Nil,1,nImposto)
Local nImpAte:=IIF(nImposto==Nil,nImp,nImposto)
Private aInfo   //Definida como private pois é usada numa macro
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a TES possui tratamento para Impostos Variaveis  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aTes[TS_SFC])
	For nImposto := nImpDe to nImpAte
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa o calculo atraves da Funcao cadastrada no SFB        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aInfo := {aTes[TS_SFC][nImposto][SFC_IMPOSTO],aTes[TS_SFC][nImposto][SFB_CPOIMP]}
		nImp:=NumCpoImpVar(aInfo[2])
		If aNfCab[NF_OPERNF] == "E"
			If !Empty(aTes[TS_SFC][nImposto][SFB_FORMENT])
			    If cPaisLoc <> "BRA"
					nAliqImp :=  &(aTes[TS_SFC][nImposto][SFB_FORMENT]+'("A",'+Str(nItem)+',aInfo)')
					If ValType(nAliqImp) == "N"
						aNfItem[nItem][IT_ALIQIMP][nImp]:= nAliqImp
					EndIf
			    Else
					aNfItem[nItem][IT_ALIQIMP][nImp]:= ExecBlock(aTes[TS_SFC][nImposto][SFB_FORMENT],.F.,.F.,{"A",nItem,aInfo})
				EndIf
			EndIf
		Else
			If !Empty(aTes[TS_SFC][nImposto][SFB_FORMSAI])
			   If cPaisLoc <>"BRA"
			      nAliqImp :=  &(aTes[TS_SFC][nImposto][SFB_FORMSAI]+'("A",'+Str(nItem)+',aInfo)')
				  If ValType(nAliqImp) == "N"
				     aNfItem[nItem][IT_ALIQIMP][nImp]:= nAliqImp
				  EndIf
			   Else
			      aNfItem[nItem][IT_ALIQIMP][nImp]:= ExecBlock(aTes[TS_SFC][nImposto][SFB_FORMSAI],.F.,.F.,{"A",nItem,aInfo})
			   EndIf
			EndIf
		EndIf
	Next
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Zera todas as aliquotas.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nImposto := 1 to NMAXIV
		aNFItem[nItem][IT_ALIQIMP][nImposto]:= 0
	Next
EndIf
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisNameIV³ Autor ³ Edson Maricate       ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Preeche o nome dos impostos Variaveis                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero do Imposto ( 1 a 6 )                          ³±±
±±³          ³ExpN2: Item a ser calculado                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisNameIV(nImposto,nItem)

Local nImpde := IIf(nImposto==Nil,1,nImposto)
Local nImpAte:= IIF(nImposto==Nil,Len(aTes[TS_SFC]),nImposto)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a TES possui tratamento para Impostos Variaveis  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aTes[TS_SFC])
	For nImposto := nImpDe to nImpAte
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa o calculo atraves da Funcao cadastrada no SFB        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If	aNfCab[NF_OPERNF] == "E"
			If !Empty(aTes[TS_SFC][nImposto][SFB_FORMENT])
				nImp:=NumCpoImpVar(aTes[TS_SFC][nImposto][SFB_CPOIMP])
				aNfItem[nItem][IT_DESCIV][nImp] := {aTes[TS_SFC][nImposto][SFC_IMPOSTO],aTes[TS_SFC][nImposto][SFB_DESCR],aTes[TS_SFC][nImposto][SFC_CALCULO]}				
			EndIf
		Else
			If !Empty(aTes[TS_SFC][nImposto][SFB_FORMSAI])
				nImp:=NumCpoImpVar(aTes[TS_SFC][nImposto][SFB_CPOIMP])
				aNfItem[nItem][IT_DESCIV][nImp] := {aTes[TS_SFC][nImposto][SFC_IMPOSTO],aTes[TS_SFC][nImposto][SFB_DESCR],aTes[TS_SFC][nImposto][SFC_CALCULO]}				
			EndIf
		EndIf
	Next
Else
	For nImposto:=1 to NMAXIV
		aNfItem[nItem][IT_DESCIV][nImposto] := {"","",""}		
	Next
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisLF2³ Autor ³ Edson Maricate          ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o TES possui RdMake para geracao/complemento    ³±±
±±³          ³dos Livros Fiscais                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero do Item                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisLF2(nItem)

If lCalcLivro 

	If !Empty(aTes[TS_LIVRO]) .And. cPaisLoc == "BRA"
		aNfItem[nItem][IT_LIVRO] := ExecBlock(aTes[TS_LIVRO],.F.,.F.,{aNfItem[nItem][IT_LIVRO],nItem})
	EndIf
	
EndIf
	
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaAvalTes³ Autor ³ Edson Maricate         ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o TES pode ser utilizada na operacao.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Tipo de movimentacao - E Entrada ou Saida            ³±±
±±³          ³ExpC2: Codigo da TES                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaAvalTes(cOperacao, cTes, lIgnoreOpe)
Local lRet := .T.

Default lIgnoreOpe := .F.

IF !SmIsFat() .And. !lIgnoreOpe
	Do Case
	Case cOperacao == "E"
		If cTes > "500"
			SmHelp(2,"invalidTESForInflow", STR0022, STR0023)  //"Tipo de Entrada invalido. O codigo do TES de Entrada deve ser menor ou igual a 500."###"Selecione outro codigo."
			lRet := .F.
		EndIf
	Case cOperacao == "S"
		If cTes <= "500"
			SmHelp(2,"invalidTESForOutflow", STR0024, STR0023) //"Tipo de Saida invalido. O codigo do TES de Saida deve ser maior ou igual a 501."###"Selecione outro codigo."
			lRet := .F.
		EndIf
	EndCase
Endif

//Se a flag glocal de controle de estoque estiver desativada, não é permitido usar tes que controla estoque
If lRet .And. SmGlobalPar('XZ_ESTOQUE') == '2' .And. Posicione("SF4", 1, cTes, "F4_ESTOQUE") == "1"
	lRet := .F.
	SmHelp(2,"invalidValue", "Controle de estoque não foi ativo neste ambiente", "Ative o controle de estoque ou utilize um grupo tributário que não movimente estoque")
EndIf

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaRecImp³ Autor ³ Edson Maricate          ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna array com todos os impostos recuperaveis do Item    ³±±
±±³          ³da NF.                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero do Item                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: [1] -                                                ³±±
±±³          ³       [2] -                                                ³±±
±±³          ³       [3] -                                                ³±±
±±³          ³       [4] -                                                ³±±
±±³          ³       [5] -                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaRecImp()

Local aArea		:= GetArea()

dbSelectArea("SF4")
dbSetOrder(1)
SMSeek(xFilial("SF4")+SD1->D1_TES)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica os impostos padroes da NF                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SD1->D1_VALICM <> 0

EndIf





RestArea(aArea)

Return Nil







/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVldAlt³ Autor ³ Edson Maricate       ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica a referencia e se a mesma pode ser alterada.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Referencia                                           ³±±
±±³          ³ExpN2: Item                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisVldAlt(cReferencia,nItem)
Local lRet := .T.

If cPaisLoc == "BRA"
   Do Case
   Case aNfCab[NF_TIPONF] == "I" .And. ;
		Alltrim(cReferencia)$"IT_BASEICM#NF_BASEICM#IT_VALICM#NF_VALICM#IT_QUANT#IT_PRCUNI" .And. ;
		aTes[TS_NFCRED] != "1"
     HELP(2,"COMPICM",STR0027,STR0026)
	  lRet := .F.
   Case aNfCab[NF_TIPONF] == "I" .And. ; //Caso ICMS e ICMS-ST na mesma nota
		Alltrim(cReferencia)$"IT_VALSOL#IT_BASESOL" .And. ;
			 (!Empty(aNfCab[NF_BASEICM]) .OR. !Empty(aNfCab[NF_VALICM]) .OR. ;
			 	!Empty(aNfItem[nItem][IT_VALICM]) .OR. !Empty(aNfItem[nItem][IT_BASEICM]))
		HELP(2,"COMPICM",STR0033,STR0032)
		lRet := .F.
   Case aNfCab[NF_TIPONF] == "I" .And. ; //Caso ICMS e ICMS-ST na mesma nota
		Alltrim(cReferencia) == "IT_TES" .AND. ;
		 (!Empty(aNfCab[NF_VALSOL]) .OR. !Empty(aNfCab[NF_BASESOL]) .OR. ;
		 	!Empty(aNfItem[nItem][IT_BASESOL]) .OR. !Empty(aNfItem[nItem][IT_VALSOL]))
		HELP(2,"COMPICM",STR0033,STR0034)
		lRet := .F.
   Case aNfCab[NF_TIPONF] == "P" .And. ;
		AllTrim(cReferencia)$"IT_BASEIPI#NF_BASEIPI#IT_VALIPI#NF_VALIPI#IT_QUANT#IT_PRCUNI"
     HELP(2,"COMPIPI",STR0028,STR0026)
	  lRet := .F.
   Case aNfCab[NF_TIPONF] == "C" .And. ;
		AllTrim(cReferencia)$"IT_QUANT#IT_PRCUNI"
	   HELP(2,"COMPPRC",STR0025,STR0026)
	  lRet := .F.
	Case aNfCab[NF_TIPONF] == "I" .And. ;
		Alltrim(cReferencia)$"IT_BASEICM#NF_BASEICM#NF_VALICM#IT_QUANT#IT_PRCUNI#IT_VALMERC#IT_BASEIPI#IT_VALIPI" .And. ;
		aTes[TS_NFCRED] == "1"
     	HELP(2,"CREDICM",STR0031,STR0030)
	 	 lRet := .F.  
   EndCase
EndIf

Return lRet



Function SaveInter()

aStack := IIf(aStack==Nil,{},aStack)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona um elemento a pilha                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AAdd( aStack, { IIf(Type("n")=="N",N,Nil),;
	IIf(Type("aHeader")  =="A",AClone( aHeader ),Nil),;
	IIf(Type("aCols")    =="A",AClone( aCols   ),Nil),;
	IIf(Type("aRotina")  =="A",AClone( aRotina ),Nil),;
	IIf(Type("aMemos")   =="A",AClone( aMemos  ),Nil),;
	IIf(Type("cCadastro")=="C",cCadastro        ,Nil),;
	IIf(Type("INCLUI")   =="L",INCLUI           ,Nil),;
	IIf(Type("ALTERA")   =="L",ALTERA           ,Nil),;
	IIf(Type("DELETA")   =="L",DELETA           ,Nil) } )

N := 1

Return( Nil )

Function RestInter()

LOCAL lRet  := .F.
LOCAL nSize

If ValType( aStack ) == "A" .And. !Empty( aStack )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe uma interface armazenada ( array valido )           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	nSize := Len( aStack )

	If aStack[ nSize, 1 ] <> Nil
		n := aStack[ nSize, 1 ]
	EndIf

	If aStack[ nSize, 2 ] <> Nil
		aHeader   := aClone( aStack[ nSize, 2 ] )
	EndIf

	If aStack[ nSize, 3 ] <> Nil
		aCols     := aClone( aStack[ nSize, 3 ] )
	EndIf

	If aStack[ nSize, 4 ] <> Nil
		aRotina   := aClone( aStack[ nSize, 4 ] )
	EndIf

	If aStack[ nSize, 5 ] <> Nil
		aMemo     := aClone( aStack[ nSize, 5 ] )
	EndIf

	If aStack[ nSize, 6 ] <> Nil
		cCadastro := aStack[ nSize, 6 ]
	EndIf

	If aStack[ nSize, 7 ] <> Nil
		INCLUI    := aStack[ nSize, 7 ]
	EndIf

	If aStack[ nSize, 8 ] <> Nil
		ALTERA    := aStack[ nSize, 8 ]
	EndIf

	If aStack[ nSize, 9 ] <> Nil
		DELETA    := aStack[ nSize, 9 ]
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui o ultimo elemento da pilha                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	ASize( aStack, nSize - 1 )

	lRet := .T.

EndIf

Return( lRet )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MaFisLFToLivro³ Autor ³ Edson Maricate    ³ Data ³07.03.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Adiciona o item nos livros fiscais                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATXFIS                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Daniel A.M.  ³23/08/08³      ³ Reestruturação para atender o FIRST.   ³±±
±±³ Moreira      ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FUNCTION MaFisLFToLivro(nItem,aNotasOri,lSoma)
Local nLF
Local nY, nS
DEFAULT lSoma := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem dos Livros Fiscals ( aLivro )                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If 	aNfItem[nItem][IT_LIVRO][3] +;
		aNfItem[nItem][IT_LIVRO][4] +;
		aNfItem[nItem][IT_LIVRO][5] +;
		aNfItem[nItem][IT_LIVRO][6] +;
		aNfItem[nItem][IT_LIVRO][7] +;
		aNfItem[nItem][IT_LIVRO][9] +;
		aNfItem[nItem][IT_LIVRO][10]+;
		aNfItem[nItem][IT_LIVRO][11] <>0 .Or. !Empty(aNfItem[nItem][IT_LIVRO][24])

	If aNfItem[nItem][IT_CALCISS] == "S"
		nLF	:= aScan(aNfCab[NF_LIVRO],{|x|x[LF_CFO]==aNfItem[nItem][IT_LIVRO][LF_CFO] .AND.;
											x[LF_CODISS]==aNfItem[nItem][IT_LIVRO][LF_CODISS] .AND.;
											x[LF_ALIQICMS]==aNfItem[nItem][IT_LIVRO][LF_ALIQICMS] .AND.;
											x[LF_NFLIVRO]==aNfItem[nItem][IT_LIVRO][LF_NFLIVRO] .AND.;
											x[LF_FORMULA]==aNfItem[nItem][IT_LIVRO][LF_FORMULA] .AND.;
											x[LF_CFPS]==aNfItem[nItem][IT_LIVRO][LF_CFPS]})

	Else
		nLF	:= aScan(aNfCab[NF_LIVRO],{|x|x[LF_CFO]==aNfItem[nItem][IT_LIVRO][LF_CFO] .AND. ;
			x[LF_CFOEXT]==aNfItem[nItem][IT_LIVRO][LF_CFOEXT] .AND. x[LF_ALIQICMS]==aNfItem[nItem][IT_LIVRO][LF_ALIQICMS] ;
			.AND. x[LF_NFLIVRO]==aNfItem[nItem][IT_LIVRO][LF_NFLIVRO] .AND. x[LF_FORMULA]==aNfItem[nItem][IT_LIVRO][LF_FORMULA] ;
			.AND. x[LF_CODISS]==aNfItem[nItem][IT_LIVRO][LF_CODISS];
			.AND. x[LF_CFPS]==aNfItem[nItem][IT_LIVRO][LF_CFPS]})
	EndIf

	If nLF == 0
		aNotasOri:= {}
		aadd(aNfCab[NF_LIVRO],MaFisRetLF())
		nLF	:= Len(aNfCab[NF_LIVRO])
		aNfCab[NF_LIVRO][nLF][LF_CFO] 		:= aNfItem[nItem][IT_LIVRO][LF_CFO]
		aNfCab[NF_LIVRO][nLF][LF_CFOEXT]   := aNfItem[nItem][IT_LIVRO][LF_CFOEXT]
		aNfCab[NF_LIVRO][nLF][LF_ALIQICMS] := aNfItem[nItem][IT_LIVRO][LF_ALIQICMS]
		aNfCab[NF_LIVRO][nLF][LF_NFLIVRO] 	:= aNfItem[nItem][IT_LIVRO][LF_NFLIVRO]
		aNfCab[NF_LIVRO][nLF][LF_FORMULA] 	:= aNfItem[nItem][IT_LIVRO][LF_FORMULA]
		aNfCab[NF_LIVRO][nLF][LF_TIPO]		:= aNfItem[nItem][IT_LIVRO][LF_TIPO]
		aNfCab[NF_LIVRO][nLF][LF_CODISS]	:= aNfItem[nItem][IT_LIVRO][LF_CODISS]
		aNfCab[NF_LIVRO][nLF][LF_FORMUL]	:= aNfItem[nItem][IT_LIVRO][LF_FORMUL]
		aNfCab[NF_LIVRO][nLF][LF_ISSST]		:= aNfItem[nItem][IT_LIVRO][LF_ISSST]
		aNfCab[NF_LIVRO][nLF][LF_RECISS]	:= aNfItem[nItem][IT_LIVRO][LF_RECISS]
		aNfcab[NF_LIVRO][nLF][LF_CREDST]   := aNfItem[nItem][IT_LIVRO][LF_CREDST]
		aNfcab[NF_LIVRO][nLF][LF_CNAE]     := aNfItem[nItem][IT_LIVRO][LF_CNAE]
		aNfcab[NF_LIVRO][nLF][LF_IDENT]    := StrZero(nLF,6)
		aNfCab[NF_LIVRO][nLF][LF_CFPS]     := aNfItem[nItem][IT_LIVRO][LF_CFPS]
		aNfCab[NF_LIVRO][nLF][LF_ALIQIPI]  := aNfItem[nItem][IT_LIVRO][LF_ALIQIPI]
		aNfCab[NF_LIVRO][nLF][LF_ALIQCF3]  := aNfItem[nItem][IT_LIVRO][LF_ALIQCF3]
		aNfCab[NF_LIVRO][nLF][LF_ALIQPS3]  := aNfItem[nItem][IT_LIVRO][LF_ALIQPS3]
	EndIf	
	For nY	:= 1 to Len(aNfCab[NF_LIVRO][nLf])
		If !AllTrim(StrZero(nY,2))$"01#02#12#15#16#18#20#23#24#31#32#33#36#42#43#44#45#46#47#48#51#52#53#58#61#71" 
			If lSoma
				If Valtype(aNfItem[nItem][IT_LIVRO][nY])<>"A"
					aNfCab[NF_LIVRO][nLF][nY] += aNfItem[nItem][IT_LIVRO][nY]
				Else
					For nS := 1 To Len(aNfCab[NF_LIVRO][nLF][nY])
						aNfCab[NF_LIVRO][nLF][nY][nS] += aNfItem[nItem][IT_LIVRO][nY][nS]
					Next nS
				EndIf
			Else
				If Valtype(aNfItem[nItem][IT_LIVRO][nY])<>"A"
					aNfCab[NF_LIVRO][nLF][nY] -= aNfItem[nItem][IT_LIVRO][nY]
				Else
					For nS := 1 To Len(aNfCab[NF_LIVRO][nLF][nY])
						aNfCab[NF_LIVRO][nLF][nY][nS] += aNfItem[nItem][IT_LIVRO][nY][nS]
					Next nS
				EndIf
			EndIf			
		EndIf
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Preenche a Observacao dos livros Fiscais                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aNfCab[NF_LIVRO][nLF][LF_OBSERV]   := MaFisObserv(aNfCab[NF_LIVRO][nLF][LF_OBSERV],nItem,@aNotasOri) 
	aNfItem[nItem][IT_LIVRO][LF_OBSERV]   	:= MaFisObserv(aNfCab[NF_LIVRO][nLF][LF_OBSERV],nItem,@aNotasOri) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Zera a coluna outras caso esteja menor que zero            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aNfCab[NF_LIVRO,nLF,LF_OUTRICM] := Max(aNfCab[NF_LIVRO,nLF,LF_OUTRICM],0)	 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Vinculo do item do livro com o cabecalho                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aNfcab[NF_LIVRO][nLF][LF_IDENT]       := StrZero(nLF,6)
	aNfItem[nItem][IT_LIVRO][LF_IDENT]    := StrZero(nLF,6)	

	If 	aNfCab[NF_LIVRO][nLF][3] +;
			aNfCab[NF_LIVRO][nLF][4] +;
			aNfCab[NF_LIVRO][nLF][5] +;
			aNfCab[NF_LIVRO][nLF][6] +;
			aNfCab[NF_LIVRO][nLF][7] +;
			aNfCab[NF_LIVRO][nLF][9] +;
			aNfCab[NF_LIVRO][nLF][10]+;
			aNfCab[NF_LIVRO][nLF][11] == 0 .And. Empty(aNfCab[NF_LIVRO][nLF][LF_FORMULA])
		aDel(aNfCab[NF_LIVRO],nLF)
		aSize(aNfCab[NF_LIVRO],Len(aNfCab[NF_LIVRO])-1)
	EndIf

EndIf

Return .T.
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MaFisConsFin()³ Autor ³ Edson Maricate    ³ Data ³07.03.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o e o destino e um Consumidor Final            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATXFIS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/* -------------------------------- */

Static Function MaFisConsFin()
Local lRet := .F.

If aNfCab[NF_OPERNF] == "S"
	lRet := aNfCab[NF_TPCLIFOR] == "1"
EndIf

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MaFisConsumo()³ Autor ³ Edson Maricate    ³ Data ³07.03.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o e material de consumo.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATXFIS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MaFisConsumo(nItem)
Local lRet := .F.

IF aTes[TS_CONSUMO] == " "
	If (aTes[TS_INCIDE] == "S"  .or. (aTes[TS_INCIDE] == "F" .and. aNFCab[NF_TPCLIFOR] =="1" .and. aNFCab[NF_CLIFOR] =="C")) .And. Substr(aNfItem[nItem][IT_CF],2,2)$"91/92/97"
		lRet := .T.
	Endif
Else
	lRet := aTes[TS_CONSUMO] == "S"
Endif

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MaFisObserv   ³ Autor ³ Edson Maricate    ³ Data ³07.03.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define mensagem de observacao a ser gravada no F3_OBSERV   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATXFIS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FUNCTION MaFisObserv(cObservAnt,nItem,aNotasOri)

Local  cNFOri := IIf(!empty(aNfItem[nItem][IT_NFORI]),aNfItem[nItem][IT_NFORI]+"/"+aNfItem[nItem][IT_SERORI],"")
Local  cMsg   := ""

If !Empty(cNFOri) .And. aScan(aNotasOri,cNFOri)==0
	aADD(aNotasOri,cNFOri)
EndIf

cNFOri := IIf(Len(aNotasOri)>1,STR0009,cNFOri) //"DIVERSAS"

Do Case
Case aNfCab[NF_TIPONF]=="D"
	cMsg:=IIf(!empty(cNFOri),STR0011+cNFOri,"") //"DEVOLUCAO N.F.:"
Case aNfCab[NF_TIPONF]=="C" .And. aNfCab[NF_TPCOMP] == "F"
	cMsg:= STR0012 //"CONHEC. FRETE"
Case aNfCab[NF_TIPONF]=="C" .And. aNfCab[NF_TPCOMP] == "D"
	cMsg:= STR0013 //"NF DESPESA"
Case aNfCab[NF_TIPONF]=="C"
	cMsg:=STR0014+cNFOri //"COMPL.PC.N.F.: "
Case aNfCab[NF_TIPONF]=="B".And.aTes[TS_PODER3]<>"R"
	cMsg:=IIf(!empty(cNFOri),STR0015+cNFOri,"") //"N.F.ORIG.: "
Case aNfCab[NF_TIPONF]=="P"
	cMsg:=STR0016+cNFOri //"COMPL.IPI N.F.: "
Case aNfCab[NF_TIPONF]=="I"
	cMsg:=STR0017+cNFOri //"COMPL.ICMS N.F.: "
Case aNfCab[NF_TPCLIFOR]=="5" .AND. aNfCab[NF_OPERNF]=="S"
	cMsg:=STR0018+cNFOri //"EXPORTACAO-GE No.: "
Case aTes[TS_IPI]=="R"
	cMsg:=STR0019 //"AQUIS.COMERC.NAO-CONTRIB.IPI"
Case aNfCab[NF_TIPONF]=="N".And.aTes[TS_PODER3] == "D"
	cMsg:=Iif(!Empty(cNfOri),(STR0020+cNFOri),"") //"Dev. Benef. N.F.ORIG.: "
Case aNfCab[NF_FUNRURAL]>0
	cMsg:=STR0021+Alltrim(Transform(aNfCab[NF_FUNRURAL],"@E 999,999,999.99")) //"CONT.SEG.SOCIAL: "
EndCase

Return (cMsg)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MaSBCampo()  ³ Autor ³ Cesar Valadao     ³ Data ³11/09/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Conteudo do Campo Dependendo do Alias Informado. ³±±
±±³          ³ O Front Loja Utiliza o Arquivo SBI Como Arq. de Produtos.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATXFIS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MaSBCampo(cNome)
Local cCampo := Right(cAliasPROD,2)+"_"+cNome
Local cAlias := cAliasPROD
Local xValor := 0

If (cAlias)->(FieldPos(cCampo))>0
	xValor := (cAlias)->(FieldGet(FieldPos(cCampo)))
Else
	xValor := SB1->(FieldGet(FieldPos(Right("SB1",2)+"_"+cNome)))
EndIf
Return(xValor)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaALIQCOF³ Autor ³ Edson Maricate         ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a aliquota para calculo do COFINS.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaAliqCof(nItem)
Local aArea
Local aRelImp	 := {}
Local aRelImp2	 := {}

Local nAliquota  := 0  
Local nAliqProd  := 0 
Local nPsAlCOFSa := 0
Local nPsAlCOFEt := 0
Local nScanCOF   := 0
Local nValPauta

Local cCpAlCOFSa := ""
Local cCpAlCOFEt := ""

If _defined("IT_ALIQCOF", nItem)
	Return
EndIf

aArea		 := GetArea()
nValPauta := SmProdField("VLR_COF")
nAliqProd := SmProdField("PCOFINS")
nAliquota := IIf(Empty(nAliqProd),MV_TXCOFIN,nAliqProd)

If ( aNFCab[NF_TIPONF] $"DB" ) 	//.Or. aTes[TS_PODER3] == "D"

	aRelImp  := MaFisRelImp("MT100",{ "SD1" })
	aRelImp2 := MaFisRelImp("MT100",{ "SD2" })	

	If !Empty( nScanCOF := aScan(aRelImp2,{|x| x[1]=="SD2" .And. x[3]=="IT_ALIQCOF"} ) )
		cCpAlCOFSa := aRelImp2[nScanCOF,2]
		nPsAlCOFSa := SD2->( FieldPos( cCpAlCOFSa ) )
	EndIf

	If !Empty( nScanCOF := aScan(aRelImp ,{|x| x[1]=="SD1" .And. x[3]=="IT_ALIQCOF"} ) )
		cCpAlCOFEt := aRelImp[nScanCOF,2]
		nPsAlCOFEt := SD1->( FieldPos( cCpAlCOFEt ) ) 			
	EndIf 	

	If aNFCab[NF_TIPONF] $ "DB"
		If !Empty(aNFItem[nItem][IT_RECORI])
			If ( aNFCab[NF_CLIFOR] == "C" )
				dbSelectArea("SD2")
				dbGoto( aNFItem[nItem][IT_RECORI] )
				If nPsAlCOFSa > 0
					nAliquota  := SD2->( FieldGet( nPsAlCOFSa ) )
				EndIf
			Else
				dbSelectArea("SD1")
				dbGoto( aNFItem[nItem][IT_RECORI] )
				If nPsAlCOFEt > 0					
					nAliquota  := SD1->( FieldGet( nPsAlCOFEt ) )
				EndIf	
			EndIf
		EndIf
	Else
		If !Empty(aNFItem[nItem][IT_RECORI])
			If ( aNFCab[NF_CLIFOR] == "C" )
				dbSelectArea("SD1")
				dbGoto( aNFItem[nItem][IT_RECORI] )
				If nPsAlCOFEt > 0					
					nAliquota  := SD1->( FieldGet( nPsAlCOFEt ) )
				Endif	
			Else
				dbSelectArea("SD2")
				dbGoto( aNFItem[nItem][IT_RECORI] )
				If nPsAlCOFSa > 0
					nAliquota  := SD2->( FieldGet( nPsAlCOFSa ) )
				Endif
			EndIf
		EndIf
	EndIf
EndIf

//daniel

If nValPauta > 0
	nAliquota := 0
EndIf	

If !( Empty(aNFitem[nItem,IT_EXCECAO]))
	If aNFItem[nItem,IT_EXCECAO,13] <> 0 
		nAliquota := aNFItem[nItem,IT_EXCECAO,13]
	Endif	
	If aNFItem[nItem,IT_EXCECAO,11] <> 0
		nAliquota := 0
	Endif	
Endif	

aNfItem[nItem][IT_ALIQCOF]	:= nAliquota

If /*!Empty(aNfCab[NF_NATUREZA]) .And. SED->ED_CALCCOF=="S"*/aTes[TS_PISCOF]$"2;3"
	//If ( Empty(nAliqProd) .And. !Empty( SED->ED_PERCCOF ) ) .Or. GetMV( "MV_TPALCOF" ) == "1" 
	//	nAliquota := SED->ED_PERCCOF
	//EndIf
	aNfItem[nItem][IT_ALIQCFR]	:= nAliquota
Else
	aNfItem[nItem][IT_ALIQCFR]	:= 0
EndIf

RestArea(aArea)
Return(nAliquota)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaALIQCSL³ Autor ³ Edson Maricate         ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a aliquota para calculo do CSLL.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaALIQCSL(nItem)
Local aArea		 := GetArea()
Local nAliquota

If _defined("IT_ALIQCSL", nItem)
	Return
EndIf

nAliquota := If ( SmProdField("PCSLL") == 0 , MV_ALIQCSLL , SmProdField("PCSLL") ) 

aNfItem[nItem][IT_ALIQCSL]	:= nAliquota

RestArea(aArea)

Return(nAliquota)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaALIQPis³ Autor ³ Edson Maricate         ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a aliquota para calculo do PIS.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaAliqPis(nItem)
Local aArea
Local aRelImp	 := {}
Local aRelImp2	 := {}

Local nAliquota  := 0 
Local nAliqProd  := 0 
Local nPsAlPisSa := 0
Local nPsAlPisEt := 0
Local nScanPis   := 0
Local nValPaulta

Local cCpAlPisSa := ""
Local cCpAlPisEt := ""

If _defined("IT_ALIQPIS", nItem)
	Return
EndIf

aArea		 := GetArea()
nValPaulta := SmProdField("VLR_PIS")
nAliqProd := SmProdField("PPIS")
nAliquota := IIf(Empty(nAliqProd), MV_TXPIS,nAliqProd)

If ( aNFCab[NF_TIPONF] $"DB" )       //.Or. aTes[TS_PODER3] == "D"

	aRelImp  := MaFisRelImp("MT100",{ "SD1" })
	aRelImp2 := MaFisRelImp("MT100",{ "SD2" })	

	If !Empty( nScanPis := aScan(aRelImp2,{|x| x[1]=="SD2" .And. x[3]=="IT_ALIQPIS"} ) )
		cCpAlPisSa := aRelImp2[nScanPis,2]
		nPsAlPisSa := SD2->( FieldPos( cCpAlPisSa ) )
	EndIf

	If !Empty( nScanPis := aScan(aRelImp ,{|x| x[1]=="SD1" .And. x[3]=="IT_ALIQPIS"} ) )
		cCpAlPisEt := aRelImp[nScanPis,2]
		nPsAlPisEt := SD1->( FieldPos( cCpAlPisEt ) ) 			
	EndIf 	

	If aNFCab[NF_TIPONF] $ "DB"
		If !Empty(aNFItem[nItem][IT_RECORI])
			If ( aNFCab[NF_CLIFOR] == "C" )
				dbSelectArea("SD2")
				dbGoto( aNFItem[nItem][IT_RECORI] )
				If nPsAlPisSa > 0
					nAliquota  := SD2->( FieldGet( nPsAlPisSa ) )
				Endif
			Else
				dbSelectArea("SD1")
				dbGoto( aNFItem[nItem][IT_RECORI] )
				If nPsAlPisEt > 0					
					nAliquota  := SD1->( FieldGet( nPsAlPisEt ) )
				Endif	
			EndIf
		EndIf
	Else
		If !Empty(aNFItem[nItem][IT_RECORI])
			If ( aNFCab[NF_CLIFOR] == "C" )
				dbSelectArea("SD1")
				dbGoto( aNFItem[nItem][IT_RECORI] )
				If nPsAlPisEt > 0					
					nAliquota  := SD1->( FieldGet( nPsAlPisEt ) )
				Endif	
			Else
				dbSelectArea("SD2")
				dbGoto( aNFItem[nItem][IT_RECORI] )
				If nPsAlPisSa > 0
					nAliquota  := SD2->( FieldGet( nPsAlPisSa ) )
				Endif
			EndIf
		EndIf
	EndIf
Endif

//daniel

If nValPaulta > 0
	nAliquota := 0
EndIf

If !( Empty(aNFitem[nItem,IT_EXCECAO]))
	If aNFItem[nItem,IT_EXCECAO,12] <> 0 
		nAliquota := aNFItem[nItem,IT_EXCECAO,12]
	Endif	
	If aNFItem[nItem,IT_EXCECAO,10] > 0
	    nAliquota := 0
	EndIf
Endif	

aNfItem[nItem][IT_ALIQPIS]	:= nAliquota	

If /*!Empty(aNfCab[NF_NATUREZA]) .And. SED->ED_CALCPIS=="S"*/aTes[TS_PISCOF]$"1;3"
	//If ( Empty(nAliqProd) .And. !Empty( SED->ED_PERCPIS ) ) .Or. GetMV( "MV_TPALPIS" ) == "1" 	
	//	nAliquota := SED->ED_PERCPIS
	//EndIf
	aNfItem[nItem][IT_ALIQPSR]	:= nAliquota	
Else
	aNfItem[nItem][IT_ALIQPSR]	:= 0
EndIf

RestArea(aArea)
Return(nAliquota)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisBsCOF³ Autor ³ Edson Maricate        ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o base de Caluculo do COFINS .                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±³          ³ExpC1: Tipo : 1-Apuracao / 2-Retencao / 3-Ambos ( padrao )  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisBSCOF(nItem,cTipo)
Local oModel
Local nBASECFR	    := 0
Local nRedBsCOF
Local nFatRedCOF    := 1    
Local nValAbat
Local nI            := 0  
Local nValBasAux    := 0
Local nBasePauta    := 0
Local cTipoProd
DEFAULT cTipo      := "3"

If _defined("IT_BASECOF", nItem)
	Return
EndIf

nRedBsCOF	:= SmProdField("REDCOF")
nValAbat    := MV_VL10925
cTipoProd   := POSICIONE("SB1", 1, aNFItem[nItem,IT_PRODUTO], "SmProdField('TIPO')")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso retorne corretamente a reducao, calcula o fator       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT nRedBsCOF := 0
If nRedBsCOF <> 0
	nFatRedCOF	:= If( nRedBsCOF>0,1-nRedBsCOF/100,1)
EndIf
nRedBsCOF := aTES[TS_BASECOF]/100
If nRedBsCOF <> 0
	nFatRedCOF	*= If( nRedBsCOF>0,1-nRedBsCOF,1)
EndIf

// VERIFICA A PAUTA DO COFINS NO CADASTRO DE PRODUTO E EXCEÇÃO
If( SmProdField("VLR_COF") <> 0 )
	nBasePauta := SmProdField("VLR_COF") * aNFItem[nItem,IT_QUANT]
EndIf

If !(Empty(aNFitem[nItem,IT_EXCECAO]))
	If aNFItem[nItem,IT_EXCECAO,11] <> 0
		nBasePauta := aNFItem[nItem,IT_EXCECAO,11] * aNFItem[nItem,IT_QUANT]
	EndIf			
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe reducao na base de calculo pela excecao fiscal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aNFitem[nItem][IT_EXCECAO]) //daniel
	If aNfItem[nItem,IT_EXCECAO,19] > 0
		nRedBsCOF	:= 0
		nFatRedCOF	:= 1   
		nRedBsCOF := aNfItem[nItem,IT_EXCECAO,19] / 100
		If nRedBsCOF <> 0
			nFatRedCOF	*= If( nRedBsCOF>0,1-nRedBsCOF,1)
		EndIf
	Endif                            
Endif

oModel := SmModelActive()

If cTipo $ "13" .And. (ValType(oModel) == "U" .Or. oModel:GetID() != "SM4M010" .Or. !(cTipoProd $ "6|7"))

	If aTES[TS_PISCRED] <> "3" .And. aTES[TS_PISCOF]$"23" .And. !( aNfItem[nItem][IT_TIPONF] $ "I|P" )
		If Empty( aNfItem[nItem][IT_ALIQCOF] )
			nBASECFR := 0
			aNfItem[nItem][IT_BASECOF] := nBASECFR
		Else
			nBASECFR := aNfItem[nItem][IT_VALMERC] 
			If !TemDescZFM() .Or. !aTes[TS_COFDSZF]
				nBASECFR += aNfItem[nItem][IT_DESCZF] - aNfItem[nItem][IT_DESCONTO]
			EndIf

			If aTes[TS_CREDICM] == "S" .And. MV_DEDBCOF $ "S,I"
				nBASECFR -= aNfItem[nItem][IT_VALICM]
			Endif
			
			If aTes[TS_CREDIPI] == "N" .And. MV_DEDBCOF $ "S,P"
				nBASECFR += aNfItem[nItem][IT_VALIPI]
			Endif


			//Cálculo de PIS e COFINS na importação
			If aTes[TS_INTBSIC] $ "23" .And. aTes[TS_ICMSIMP] != "1"
				If EMPTY(aNfItem[nItem, IT_VALII]) .AND. IsInCallStack("M2030Dlg") .AND.;
						 IsInCallStack("A230VFold") .AND. !IsInCallStack("M2M040procPC")
					aNfItem[nItem, IT_VALII] := Posicione("SWN",1,PadR(M->C7_NUMPED,9) + "   " + PadR(M->C7_PESSOA,6) +;
						"1" + STRZERO(nItem,2),"WN_VII")
				EndIf
				nBASECFR -= aNfItem[nItem, IT_VALII]
			Else				
				If Posicione("SF4", 1, aNfItem[nItem][IT_TES], "F4_DESPCOF") <> "2"
					IF SF4->F4_DESPCOF == "1"
						nBaseCFR += aNfItem[nItem][IT_DESPESA] + aNfItem[nItem][IT_SEGURO] + aNfItem[nItem][IT_FRETE]
					ElseIf SF4->F4_DESPCOF == "3"
						nBaseCFR += aNfItem[nItem][IT_FRETE]
					ElseIf SF4->F4_DESPCOF == "4"
						nBaseCFR += aNfItem[nItem][IT_DESPESA] + aNfItem[nItem][IT_SEGURO]
					EndIf
				EndIf
			EndIf
			// Criar funcao para pegar a base de cofins  

			If aTes[TS_TIPO] == "2"
				If Len(aNFBasRet) > 0
					nValBasAux := 0  
					
					For nI := 1 to Len(aNFBasRet)
						If !Empty(aNFBasRet[nI][8])
							nValBasAux += aNFBasRet[nI][5]
						EndIf
					Next nI 
					
					If 	nValBasAux >= nValAbat .or.;
						(Len(aNFBasRet) > 0 .and. aNFBasRet[1][9] > 0  .and. aNFBasRet[1][9] <> nItem)
						nValAbat := 0
					EndIf
					
					For nI := 1 to Len(aNFBasRet)
						If Empty(aNFBasRet[nI][8])
							If aNFBasRet[nI][9] == 0  .Or. aNFBasRet[nI][9] == nItem
								nBASECFR += aNFBasRet[nI][5] // COFINS
							EndIf
						EndIf
					Next nI
				EndIf
			Else
				nValAbat := 0			
			EndIf
			
			nBASECFR *= nFatRedCOF
			//*** WILSON ALTERADO PRA TRATAMENTO DA RETENÇÃO DO COFINS.			
			If  aTes[TS_ISS] == "S" .and. aTes[TS_PISCOF] $ "2;3" .and.  aTes[TS_RETCOF] == "S" .and. nValAbat > nBASECFR
				nBASECFR := 0
			Else
				If  aTes[TS_TIPO] == "2" .and. aTes[TS_ISS] == "S" .and. aTes[TS_PISCOF] $ "2;3" .and.  aTes[TS_RETCOF] == "S" .and. Len(aNFBasRet) > 0 
					For nI := 1 to Len(aNFBasRet)
						If Empty(aNFBasRet[nI][8])
							If aNFBasRet[nI][9] == 0  .Or. aNFBasRet[nI][9] == nItem
								aNFBasRet[nI][7] := .T.
								aNFBasRet[nI][9] := nItem
							EndIf
						EndIf
					Next nI
				EndIf
			EndIf
			
			aNfItem[nItem][IT_BASECOF] := nBASECFR
		EndIf
	Else
		nBASECFR := 0
		aNfItem[nItem][IT_BASECOF] := nBASECFR
	EndIf

	If aTes[TS_IPIPC]=="1"
		aNfItem[nItem][IT_BASECOF] += aNfItem[nItem][IT_VALIPI]
	Endif
EndIf 
	      
If cTipo $ "23" 	
	
	If /*!Empty(aNfCab[NF_NATUREZA]) .And. SED->ED_CALCCOF=="S" .And.*/aTes[TS_PISCOF]$"2;3".And. aNfCab[NF_RECCOFI]=="S" .And. ( SmProdField("COFINS")==Nil .Or. SmProdField("COFINS")=="1" )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A base de calculo da retencao eh o valor da duplicata      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nBASECFR := aNfItem[nItem,IT_BASEDUP] 
		nBASECFR *= nFatRedCOF
		aNfItem[nItem][IT_BASECFR] := nBASECFR
	Else
		aNfItem[nItem][IT_BASECFR] := 0
	EndIf 

EndIf
 
If aTES[TS_PISCOF]$"23" .And. nBasePauta > 0 
	aNfItem[nItem][IT_BASECOF] := nBasePauta
EndIf
	
Return( nBASECFR )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisBsCSL³ Autor ³ Edson Maricate        ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o base de Caluculo do CSL .                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisBSCSL(nItem)                            
Local oModel
Local nValAbat
Local nI         := 0
Local nValBasAux := 0 
Local cTipoProd 

If _defined("IT_BASECSL", nItem)
	Return
EndIf

nValAbat    := MV_VL10925
cTipoProd   := POSICIONE("SB1", 1, aNFItem[nItem,IT_PRODUTO], "SmProdField('TIPO')")

//If /*!Empty(aNfCab[NF_NATUREZA]).And.SED->ED_CALCCSL=="S".And.*/aNfItem[nItem][IT_TIPONF]<>"D" .And.;
//		( aNfCab[NF_RECCSLL]=="S" ) .And. ( SmProdField("CSLL")==Nil .Or. SmProdField("CSLL")=="1" )
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A base de calculo da retencao eh o valor da duplicata      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel := FWModelActive()
If aTes[TS_CALCSL] == "S" .And. (ValType(oModel) == "U" .Or. oModel:GetID() != "SM4M010" .Or. !(cTipoProd $ "6|7"))	
	//If !lInclui	
			// Criar funcao para pegar a base de cofins
		If aTes[TS_TIPO] == "2"
			If Len(aNFBasRet) > 0 
				nValBasAux := 0  
				
				For nI := 1 to Len(aNFBasRet)
					If !Empty(aNFBasRet[nI][8])
						nValBasAux += aNFBasRet[nI][5]
					EndIf
				Next nI 
				
				If 	nValBasAux >= nValAbat .or.;
					(Len(aNFBasRet) > 0 .and. aNFBasRet[1][9] > 0  .and. aNFBasRet[1][9] <> nItem)
					nValAbat := 0
				EndIf
				
				For nI := 1 to Len(aNFBasRet)
					If Empty(aNFBasRet[nI][8])
						If aNFBasRet[nI][9] == 0  .Or. aNFBasRet[nI][9] == nItem
							aNfItem[nItem,IT_TOTRET] += aNFBasRet[nI][6] // CSLL
						EndIF
					EndIf
				Next nI
			EndIf
		Else
			nValAbat := 0
		EndIf
		
		If  aTes[TS_ISS] == "S" .and.  aTes[TS_RETCSL] == "S" .and. nValAbat > aNfItem[nItem,IT_TOTRET]
//		If  nValAbat > aNfItem[nItem,IT_TOTRET]
			aNfItem[nItem][IT_BASECSL] := 0
		Else
			aNfItem[nItem][IT_BASECSL] := aNfItem[nItem,IT_TOTRET]//aNfItem[nItem,IT_BASEDUP]
			
			If aTes[TS_TIPO] == "2" .and. aTes[TS_ISS] == "S" .and.  aTes[TS_RETCSL] == "S" .and. Len(aNFBasRet) > 0 
				For nI := 1 to Len(aNFBasRet)
					If Empty(aNFBasRet[nI][8])
						If aNFBasRet[nI][9] == 0  .Or. aNFBasRet[nI][9] == nItem
							aNFBasRet[nI][7] := .T.
							aNFBasRet[nI][9] := nItem
						EndIf
					EndIf
				Next nI
			EndIf
				//³Indica se o valor do IPI deve compor a base de calculo. 1=Sim (Compoe) e 2=Nao(Nao Compoe)³
				If aTes[TS_IPIPC]=="2"
					aNfItem[nItem][IT_BASECSL] -= aNfItem[nItem][IT_VALIPI]
				Endif
		EndIf
	//EndIf
Else
	aNfItem[nItem][IT_BASECSL] := 0
EndIf

Return(aNfItem[nItem][IT_BASECSL])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisBsPIS³ Autor ³ Edson Maricate        ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o base de Caluculo do PIS .                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±³          ³ExpC1: Tipo : 1-Apuracao / 2-Retencao / 3-Ambos ( padrao )  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisBSPIS(nItem,cTipo)
Local oModel
Local nBASEPSR	 := 0
Local nRedBsPis
Local nFatRedPis := 1      
Local nValAbat
Local nI         := 0
Local nValBasAux := 0  
Local nBasePauta := 0
Local cTipoProd
DEFAULT cTipo    := "3"

If _defined("IT_BASEPIS", nItem)
	Return
EndIf

nRedBsPis  := SmProdField("REDPIS")
nValAbat   := MV_VL10925
cTipoProd   := POSICIONE("SB1", 1, aNFItem[nItem,IT_PRODUTO], "SmProdField('TIPO')")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso retorne corretamente a reducao, calcula o fator       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT nRedBsPIS := 0
If nRedBsPIS <> 0
	nFatRedPis	:= If( nRedBsPis>0,1-nRedBsPis/100,1)
EndIf
nRedBsPis := aTES[TS_BASEPIS]/100
If nRedBsPIS <> 0
	nFatRedPis	*= If( nRedBsPis>0,1-nRedBsPis,1)
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA A PAUTA DO COFINS NO CADASTRO DE PRODUTO E EXCEÇÃO     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If( SmProdField("VLR_PIS") <> 0 )
	nBasePauta := SmProdField("VLR_PIS") * aNFItem[nItem,IT_QUANT]
EndIf

If !(Empty(aNFitem[nItem,IT_EXCECAO]))
	If aNFItem[nItem,IT_EXCECAO,10] <> 0
		nBasePauta := aNFItem[nItem,IT_EXCECAO,10] * aNFItem[nItem,IT_QUANT]
	EndIf			
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe reducao na base de calculo pela excecao fiscal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aNFitem[nItem][IT_EXCECAO])         //daniel
	If aNfItem[nItem,IT_EXCECAO,18] > 0
		nRedBsPis	:= 0
		nFatRedPis	:= 1   
		nRedBsPis	:= aNfItem[nItem,IT_EXCECAO,18] / 100
		If nRedBsPIS <> 0
			nFatRedPis	*= If( nRedBsPis>0,1-nRedBsPis,1)
		EndIf                            
	Endif
Endif
      
oModel := FWModelActive()

If cTipo $ "13" .And. (ValType(oModel) == "U" .Or. oModel:GetID() != "SM4M010" .Or. !(cTipoProd $ "6|7"))
	If aTES[TS_PISCRED] <> "3" .And. aTES[TS_PISCOF]$"13" .And. !( aNfItem[nItem][IT_TIPONF] $ "I|P" )
		If Empty( aNfItem[nItem][IT_ALIQPIS] )
			nBASEPSR := 0
			aNfItem[nItem][IT_BASEPIS] := nBASEPSR
		Else
			nBASEPSR := aNfItem[nItem][IT_VALMERC]
			
			If !TemDescZFM() .Or. !aTes[TS_PISDSZF]
				nBASEPSR += aNfItem[nItem][IT_DESCZF] - aNfItem[nItem][IT_DESCONTO]
			EndIf

			If aTes[TS_CREDICM] == "S" .And. MV_DEDBPIS $ "S,I"
				nBASEPSR -= aNfItem[nItem][IT_VALICM]
			Endif
			If aTes[TS_CREDIPI] == "N" .And. MV_DEDBPIS $ "S,P"
				nBASEPSR += aNfItem[nItem][IT_VALIPI]
			Endif

			//Cálculo de PIS e COFINS na importação
			If aTes[TS_INTBSIC] $ "13" .And. aTes[TS_ICMSIMP] != "1"
				If EMPTY(aNfItem[nItem, IT_VALII]) 
					If IsInCallStack("M2M040procPC") .AND. TYPE("a040Var") == 'A'
						If Len(a040Var) == 10 .AND. Len(a040Var[10]) == 6
							aNfItem[nItem, IT_VALII] := Posicione("SWN",1,PadR(a040Var[10][2],9)+"   "+;
									PadR(oModel:GetModel("TABLESF1"):GetValue("F1_PESSOA"),6) + oModel:GetModel("TABLESF1"):GetValue("F1_TIPO") +;
										STRZERO(nItem,2),"WN_VII")
						EndIf
					ElseIf IsInCallStack("M2030Dlg") .AND. IsInCallStack("A230VFold")
						aNfItem[nItem, IT_VALII] := Posicione("SWN",1,PadR(M->C7_NUMPED,9) + "   " + PadR(M->C7_PESSOA,6) +;
							"1" + STRZERO(nItem,2),"WN_VII")
					EndIf
				EndIf
				nBASEPSR -= aNfItem[nItem, IT_VALII]
			Else
				If Posicione("SF4", 1, aNfItem[nItem][IT_TES], "F4_DESPPIS") <> "2"
					IF SF4->F4_DESPPIS == "1"
						nBasePSR += aNfItem[nItem][IT_DESPESA] + aNfItem[nItem][IT_SEGURO] + aNfItem[nItem][IT_FRETE]
					ElseIf SF4->F4_DESPPIS == "3"
						nBasePSR += aNfItem[nItem][IT_FRETE]
					ElseIf SF4->F4_DESPPIS == "4"
						nBasePSR += aNfItem[nItem][IT_DESPESA] + aNfItem[nItem][IT_SEGURO]
					EndIf
				EndIf
			EndIf

			If aTes[TS_TIPO] == "2" 
				If Len(aNFBasRet) > 0 
					nValBasAux := 0  
					
					For nI := 1 to Len(aNFBasRet)
						If !Empty(aNFBasRet[nI][8]) .and. !aNFBasRet[nI][7]
							nValBasAux += aNFBasRet[nI][5]
						EndIf
					Next nI 
					
					If 	nValBasAux >= nValAbat .or.;
						(Len(aNFBasRet) > 0 .and. aNFBasRet[1][9] > 0  .and. aNFBasRet[1][9] <> nItem)
						nValAbat := 0
					EndIf
	
					For nI := 1 to Len(aNFBasRet)
						If Empty(aNFBasRet[nI][8])
							If aNFBasRet[nI][9] == 0  .Or. aNFBasRet[nI][9] == nItem
								nBASEPSR += aNFBasRet[nI][4] // PIS
							EndIf
						EndIf
					Next nI
				EndIf
			Else
				nValAbat := 0
			EndIf

			nBASEPSR *= nFatRedPis
			// *** WILSON ALTERADO PRA TRATAMENTO DA RETENÇÃO DO COFINS.			
			// Criar funcao para pegar a base de cofins
			If  aTes[TS_ISS] == "S" .and. aTes[TS_PISCOF] $ "1;3" .and.  aTes[TS_RETPIS] == "S" .and. nValAbat > nBASEPSR
				nBASEPSR := 0
			Else
				If aTes[TS_TIPO] == "2" .and. aTes[TS_ISS] == "S" .and. aTes[TS_PISCOF] $ "1;3" .and.  aTes[TS_RETPIS] == "S" .and. Len(aNFBasRet) > 0 
					For nI := 1 to Len(aNFBasRet)
						If Empty(aNFBasRet[nI][8])
							If aNFBasRet[nI][9] == 0  .Or. aNFBasRet[nI][9] == nItem
								aNFBasRet[nI][7] := .T.
								aNFBasRet[nI][9] := nItem
							EndIf
						EndIf
					Next nI
				EndIf
			EndIf
			
			aNfItem[nItem][IT_BASEPIS] := nBASEPSR
		EndIf
	Else
		nBASEPSR := 0
		aNfItem[nItem][IT_BASEPIS] := nBASEPSR
	EndIf

	If aTes[TS_IPIPC]=="1"
		aNfItem[nItem][IT_BASEPIS] += aNfItem[nItem][IT_VALIPI]
	Endif
	
EndIf 

If cTipo $ "23"
	
	If /*!Empty(aNfCab[NF_NATUREZA]) .And. SED->ED_CALCPIS=="S" .And.*/aTes[TS_PISCOF]$"1;3".And.aNfCab[NF_RECPIS]=="S" .And. ( SmProdField("PIS")==Nil .Or. SmProdField("PIS")=="1" )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A base de calculo da retencao eh o valor da duplicata      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nBASEPSR := aNfItem[nItem,IT_BASEDUP]
		nBASEPSR *= nFatRedPis
		aNfItem[nItem][IT_BASEPSR] := nBASEPSR
	Else
		aNfItem[nItem][IT_BASEPSR] := 0
	EndIf
	
EndIf 	

If aTES[TS_PISCOF]$"13" .And. nBasePauta > 0 
	aNfItem[nItem][IT_BASEPIS] := nBasePauta
EndIf

Return( nBASEPSR )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVlCOF³ Autor ³ Edson Maricate        ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o valor  do COFINS                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±³          ³ExpC1: Tipo : 1-Apuracao / 2-Retencao / 3-Ambos ( padrao )  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisVLCOF(nItem,cTipo,cCampo)
Local nVlCOF   := 0
Local aRelImp  := {}
Local aRelImp2 := {}
Local nVlCOFEt := 0
Local nVlCOFSa := 0    
lOCAL nVlPauta := 0  

DEFAULT cTipo  := "3" 
DEFAULT cCampo := ""

If _defined("IT_VALCOF", nItem)
	Return
EndIf

If cTipo $ "13" 


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula o valor do COFINS apurado                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlCof := aNfItem[nItem][IT_BASECOF]*aNfItem[nItem][IT_ALIQCOF]/100

	aNfItem[nItem][IT_VALCOF] := nVlCOF
	If aNFCab[NF_TIPONF] $ "DB"
		aRelImp  := MaFisRelImp("MT100",{ "SD1" })
		aRelImp2 := MaFisRelImp("MT100",{ "SD2" })	
	
		If !Empty(aNFItem[nItem][IT_RECORI])
			If ( aNFCab[NF_CLIFOR] == "C")
				dbSelectArea("SD2")
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Valor do COFINS da nota original                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbGoto(aNFItem[nItem][IT_RECORI])
				If !Empty( nScanCOF := aScan(aRelImp2,{|x| x[1]=="SD2" .And. x[3]=="IT_VALCOF"} ) )
					nVlCOFSa := SD2->( FieldGet(FieldPos( aRelImp2[nScanCOF,2] ) ))
				EndIf   
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿        
				//³ Se a diferenca entre o valor original e o calculado pelo sistema     ³
				//³ for inferior a 1, manter o valor da nota original, pois o valor      ³
				//³ pode ter sido alterado na NF original devido a diferencas de calculo ³								
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Abs(aNfItem[nItem][IT_VALCOF]-nVlCOFSa)<=1 .And. aNfItem[nItem][IT_QUANT] == SD2->D2_QUANT .And. SD2->D2_FRETE+SD2->D2_DESPESA==0
					aNfItem[nItem][IT_VALCOF] := nVlCOFSa
				EndIf
			Else
				dbSelectArea("SD1")
				dbGoto(aNFItem[nItem][IT_RECORI])
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Valor do COFINS da nota original                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty( nScanCOF := aScan(aRelImp ,{|x| x[1]=="SD1" .And. x[3]=="IT_VALCOF"} ) )
					nVlCOFEt := SD1->( FieldGet(FieldPos( aRelImp[nScanCOF,2] ) ) )
				EndIf   
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿        
				//³ Se a diferenca entre o valor original e o calculado pelo sistema     ³
				//³ for inferior a 1, manter o valor da nota original, pois o valor      ³
				//³ pode ter sido alterado na NF original devido a diferencas de calculo ³								
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Abs(aNfItem[nItem][IT_VALCOF]-nVlCOFEt)<=1 .And. aNfItem[nItem][IT_QUANT] == SD1->D1_QUANT .And. SD1->D1_FRETE+SD1->D1_DESPESA==0
					aNfItem[nItem][IT_VALCOF] := nVlCOFEt
				EndIf
			EndIf
		EndIf
		nVlCOF := aNfItem[nItem][IT_VALCOF]
	Else
	
	EndIf		

EndIf 	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor do COFINS apurado de pauta                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aTES[TS_PISCOF]$"23"
	If( SmProdField("VLR_COF") <> 0 )
		nVlPauta := SmProdField("VLR_COF") * aNFItem[nItem,IT_QUANT]
		aNfItem[nItem][IT_VALCOF] := nVlPauta
	EndIf
			
	If ( !Empty(aNFitem[nItem,IT_EXCECAO]) )
		If aNFItem[nItem,IT_EXCECAO,11] > 0
			aNfItem[nItem][IT_VALCOF] := aNfItem[nItem,IT_QUANT] * aNFItem[nItem,IT_EXCECAO,11]
		EndIf
	EndIf
EndIf	
	
If cTipo $ "23"
	//If !Empty(aNfCab[NF_NATUREZA]) .And. SED->ED_CALCCOF=="S"
		nVlCOF := aNfItem[nItem][IT_BASECFR]*aNfItem[nItem][IT_ALIQCFR]/100
		aNfItem[nItem][IT_VALCFR] := nVlCOF
	//Else
	//	aNfItem[nItem][IT_VALCFR] := 0
	//EndIf
EndIf 

If cCampo != "IT_FRETE" .OR. cTipo != "2"
	MaFisVDescZF(nItem, 3, GetSTInfo(nItem)) //Desconto de ZFM para COFINS
EndIf

Return(nVlCOF)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVLCSL³ Autor ³ Edson Maricate        ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o valor do CSLL.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisVLCSL(nItem)

If _defined("IT_VALCSL", nItem)
	Return
EndIf

//If /*!Empty(aNfCab[NF_NATUREZA]).And.SED->ED_CALCCSL=="S".And.*/aNfItem[nItem][IT_TIPONF]<>"D"
//If !lInclui
	aNfItem[nItem][IT_VALCSL] := aNfItem[nItem][IT_BASECSL]*aNfItem[nItem][IT_ALIQCSL]/100
//EndIf
//Else
//	aNfItem[nItem][IT_VALCSL] := 0
//EndIf
Return(aNfItem[nItem][IT_VALCSL])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisVLPIS³ Autor ³ Edson Maricate        ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o valor do PIS .                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Item.                                                ³±±
±±³          ³ExpC1: Tipo : 1-Apuracao / 2-Retencao / 3-Ambos ( padrao )  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisVLPIS(nItem,cTipo,cCampo)
LOCAL nVlPis   := 0
Local aRelImp  := {}
Local aRelImp2 := {}
Local nVlPisEt := 0
Local nVlPisSa := 0 
Local nVlPauta := 0         

DEFAULT cTipo  := "3" 
DEFAULT cCampo := ""

If _defined("IT_VALPIS", nItem)
	Return
EndIf


If cTipo $ "13" 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula o valor do PIS apurado                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlPis := aNfItem[nItem][IT_BASEPIS]*aNfItem[nItem][IT_ALIQPIS]/100

	aNfItem[nItem][IT_VALPIS] := nVlPis
	If aNFCab[NF_TIPONF] $ "DB"
		aRelImp  := MaFisRelImp("MT100",{ "SD1" })
		aRelImp2 := MaFisRelImp("MT100",{ "SD2" })	
	
		If !Empty(aNFItem[nItem][IT_RECORI])
			If ( aNFCab[NF_CLIFOR] == "C")
				dbSelectArea("SD2")
				dbGoto(aNFItem[nItem][IT_RECORI])
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Valor do PIS da nota original                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty( nScanPis := aScan(aRelImp2,{|x| x[1]=="SD2" .And. x[3]=="IT_VALPIS"} ) )
					nVlPisSa := SD2->( FieldGet(FieldPos( aRelImp2[nScanPis,2] ) ))
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿        
				//³ Se a diferenca entre o valor original e o calculado pelo sistema     ³
				//³ for inferior a 1, manter o valor da nota original, pois o valor      ³
				//³ pode ter sido alterado na NF original devido a diferencas de calculo ³								
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Abs(aNfItem[nItem][IT_VALPIS]-nVlPisSa)<=1 .And. aNfItem[nItem][IT_QUANT] == SD2->D2_QUANT .And. SD2->D2_FRETE+SD2->D2_DESPESA==0
					aNfItem[nItem][IT_VALPIS] := nVlPisSa
				EndIf
			Else
				dbSelectArea("SD1")
				dbGoto(aNFItem[nItem][IT_RECORI])
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Valor do PIS da nota original                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty( nScanPis := aScan(aRelImp ,{|x| x[1]=="SD1" .And. x[3]=="IT_VALPIS"} ) )
					nVlPisEt := SD1->( FieldGet(FieldPos( aRelImp[nScanPis,2] ) ) )
				EndIf                                                           
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿        
				//³ Se a diferenca entre o valor original e o calculado pelo sistema     ³
				//³ for inferior a 1, manter o valor da nota original, pois o valor      ³
				//³ pode ter sido alterado na NF original devido a diferencas de calculo ³								
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Abs(aNfItem[nItem][IT_VALPIS]-nVlPisEt)<=1 .And. aNfItem[nItem][IT_QUANT] == SD1->D1_QUANT .And. SD1->D1_FRETE+SD1->D1_DESPESA==0
					aNfItem[nItem][IT_VALPIS] := nVlPisEt
				EndIf
			EndIf
		EndIf
		nVlPis := aNfItem[nItem][IT_VALPIS]
	Else

	EndIf

EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor do PIS de pauta                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aTES[TS_PISCOF]$"13"
	If( SmProdField("VLR_PIS") <> 0 )
		aNfItem[nItem][IT_VALPIS] := SmProdField("VLR_PIS") * aNFItem[nItem,IT_QUANT]
	EndIf		

	If !( Empty(aNFitem[nItem,IT_EXCECAO]) )
		If aNFItem[nItem,IT_EXCECAO,10] > 0
			aNfItem[nItem][IT_VALPIS] := aNfItem[nItem,IT_QUANT] * aNFItem[nItem,IT_EXCECAO,10]
		EndIf				
	EndIf
EndIf
		
If cTipo $ "23" 	
	//If !Empty(aNfCab[NF_NATUREZA]) .And. SED->ED_CALCPIS=="S"
		nVlPis := aNfItem[nItem][IT_BASEPSR]*aNfItem[nItem][IT_ALIQPSR]/100
		aNfItem[nItem][IT_VALPSR] := nVlPis
	//Else
	//	aNfItem[nItem][IT_VALPSR] := 0
	//EndIf
EndIf 

If cCampo != "IT_FRETE" .OR. cTipo != "2"
	MaFisVDescZF(nItem, 2, GetSTInfo(nItem)) //Desconto de ZFM para PIS
EndIf

Return(nVlPis)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ  ÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaRefSD1³ Autor ³ Edson Maricate          ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao otimizada que retorna as referencias de impostos     ³±±
±±³          ³utilizadas no SD1                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaRefSD1()

Local aRet
Local aArea
Local aAreaSX3
Local cRefCols	:= ''
Local cValid	:= ''
Local nPosRef	:= 0

If aRefSD1<>Nil
	aRet := aClone(aRefSD1)
Else
	aRefSD1	:= {}
	aArea	:= GetArea()
	aAreaSX3:= SX3->(GetArea())
	dbSelectArea("SX3")
	SMSeek("SD1")
	While !EOF() .And. (X3_ARQUIVO == "SD1")
		cValid	:= AllTrim(UPPER(SX3->X3_VALID))
		If "MAFISREF"$cValid
			nPosRef := AT('MAFISREF("',cValid) + 10
			cRefCols:=	Substr(cValid,nPosRef,AT('","MT100",',cValid)-nPosRef )
			aAdd(aRefSD1,{AllTrim(SX3->X3_CAMPO),cRefCols})
		EndIf
		dbSkip()
	EndDo
	RestArea(aAreaSX3)
	RestArea(aArea)
	aRet := aClone(aRefSD1)
EndIf

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ  ÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaRefSD2³ Autor ³ Edson Maricate          ³ Data ³04.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao otimizada que retorna as referencias de impostos     ³±±
±±³          ³utilizadas no SD2                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaRefSD2()

Local aRet
Local aArea
Local aAreaSX3
Local cRefCols	:= ''
Local cValid	:= ''
Local nPosRef	:= 0

If aRefSD2<>Nil
	aRet := aClone(aRefSD2)
Else
	aRefSD2	:= {}
	aArea	:= GetArea()
	aAreaSX3:= SX3->(GetArea())
	dbSelectArea("SX3")
	SMSeek("SD2")
	While !EOF() .And. (X3_ARQUIVO == "SD2")
		cValid	:= AllTrim(UPPER(SX3->X3_VALID))
		If "MAFISREF"$cValid
			nPosRef := AT('MAFISREF("',cValid) + 10
			cRefCols:=	Substr(cValid,nPosRef,AT('","MT100",',cValid)-nPosRef )
			aAdd(aRefSD2,{AllTrim(SX3->X3_CAMPO),cRefCols})
		EndIf
		dbSkip()
	EndDo
	RestArea(aAreaSX3)
	RestArea(aArea)
	aRet := aClone(aRefSD2)
EndIf

Return aRet

Function MaFisItArred(oModel)
Local nX, nY
Local cValid, cRefCols
Local nPosRef
Private aHeader := oModel:aHeader
Private aCols := oModel:aCols

For nY := 1 to Len(aCols)
	If MaFisFound("IT",nY)
		_ItArred(nY)
		For nX	:= 1 to Len(aHeader)
			cValid	:= AllTrim(UPPER(aHeader[nX][6]))
			If "MAFISREF"$cValid
				nPosRef := AT('MAFISREF("',cValid) + 10
				cRefCols:=Substr(cValid,nPosRef,AT('","'+"MT100"+'",',cValid)-nPosRef )
				aCols[nY][nX]:= MaFisRet(nY,cRefCols)
			EndIf
		Next
	EndIf
Next

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³_ItArred³ Autor ³ Edson Maricate         ³ Data ³12.04.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa a correcao dos arredondamentos do item             ³±±
±±³          ³ Utiliza o Array aSaveDec para armazenar os centesimos      ³±±
±±³          ³ que foram truncados. ( aSaveDec deve estar inicializado    ³±±
±±³          ³ obrigatoriamente pela MaFisIni() )                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _ItArred(nX) 
Local nY        := 0
Local nDec      := 2
Local nDif      := 0
Local nValor 	:= 0
Local nDifItem	:= 0
Local nMvRndPrec:= 10
Local nRndPrec  := 10
Local lSobra
Local nZ        := 0
Local nDifItDel := 0
Local nAbatISS	:= 0
Local nPos

 If !MaFisCanSum()
 	Return
 EndIf
lSobra 	:= MV_ARRITNF

If aItemRef == Nil
	MaIniRef()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa a correcao nos arredondamentos.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nY := 1 to aItemRef:Size
	If aItemRef:aValues[nY][4]
		nDifItem	:= 0
		nDifItDel := 0
		
		For nZ := 1 To Len(aNfItem) // For para desconsiderar os itens deletados nos arrays de acumulos da sobras qdo o parametro MV_RNDSOBR = .T.
			If aNfItem[nZ][IT_DELETED] .And. lSobra
				If aItemDec[nZ][1][nY] > 0
					nDifItDel += aItemDec[nZ][1][nY] 
					nDifItDel -= (1/10**nDec)  
				Else  
					nDifItDel += aItemDec[nZ][2][nY]
				EndIf
			EndIf 
		Next nZ		
		
		If cPaisLoc<>"BRA"
			nPos:=Ascan(aNfCab[NF_RELIMP],{|x| Trim(x[3])==Trim(aItemRef:aValues[nY][1])})
			If nPos>0
				nDec := FieldDic(ANfCab[NF_RELIMP][nPos][2],SD_FDECIMAL,ANfCab[NF_RELIMP][nPos][1])
			Else
				nDec := 2
			Endif
			nDif:=10**(-nDec)
		Endif
		
		If ValType(aItemRef:aValues[nY][2]) == "A"
			nValor := aNfItem[nX][aItemRef:aValues[nY][2][1]][aItemRef:aValues[nY][2][2]]
			If ValType(nValor) <> "N"
				MsgStop("Erro")
			EndIf
			If nValor <> 0					
				While Int(nValor) <> Int(NoRound(NoRound(nValor,nRndPrec),nDec,nDifItem,10)) .And. nRndPrec > 2
					nRndPrec -= 1
				Enddo
				aNfItem[nX][aItemRef:aValues[nY][2][1]][aItemRef:aValues[nY][2][2]] := NoRound(NoRound(nValor,nRndPrec),nDec,@nDifItem,10)
				If nDifItem <> 0
					aSaveDec[nY] += aItemDec[nX][1][nY]
					aItemDec[nX][1][nY] := 0
					If !aItemRef:aValues[nY][5]
					  aSaveDec[nY] -= aItemDec[nX][2][nY]
					  aItemDec[nX][2][nY]	:= nDifItem
					  aSaveDec[nY]			+= nDifItem
						If lSobra
							   If ( aSaveDec[nY] - nDifItDel )  >= (50/(10**(nDec + 2)))
									aItemDec[nX][1][nY]	:= (1/10**nDec) - nDifItem
									aItemDec[nX][2][nY]	:= 0
									aSaveDec[nY] -= (1/10**nDec)
									aNfItem[nX][aItemRef:aValues[nY][2][1]][aItemRef:aValues[nY][2][2]] += (1/10**nDec)
							   EndIf		
						EndIf
				   ElseIf nDifItem > 0 .AND. aNfItem[nX][aItemRef:aValues[nY][2][1]][aItemRef:aValues[nY][2][2]] > 0
					  aSaveDec[nY] -= aItemDec[nX][2][nY]
					  aItemDec[nX][2][nY]	:= nDifItem
					  aSaveDec[nY]			+= nDifItem

					  If ( aSaveDec[nY] - nDifItDel ) >= (50/(10**(nDec + 2)))
						  If lSobra
							 aItemDec[nX][1][nY]	:= (1/10**nDec) - nDifItem
							 aItemDec[nX][2][nY]	:= 0
							 aSaveDec[nY] -= (1/10**nDec)
						  EndIf
						  aNfItem[nX][aItemRef:aValues[nY][2][1]][aItemRef:aValues[nY][2][2]] += (1/10**nDec)
					  EndIf						  	

				   EndIf
					 If !lSobra
						 aItemDec[nX][1][nY]	:= 0
						 aItemDec[nX][2][nY]	:= 0
						 aSaveDec[nY] 			:= 0
					 Endif 
				EndIf
			EndIf			
		Else
				nValor := aNfItem[nX][Val(aItemRef:aValues[nY][2])]
				If nValor <> 0
				    While Int(nValor) <> Int(NoRound(NoRound(nValor,nRndPrec),nDec,nDifItem,10)) .And. nRndPrec > 2
					    nRndPrec -= 1
				    Enddo
					aNfItem[nX][Val(aItemRef:aValues[nY][2])] := NoRound(NoRound(nValor,nRndPrec),nDec,@nDifItem,10)
					If nDifItem <> 0
       				    aSaveDec[nY] += aItemDec[nX][1][nY]
					    aItemDec[nX][1][nY] := 0
					   If !aItemRef:aValues[nY][5]
							aSaveDec[nY] -= aItemDec[nX][2][nY]						   
							aItemDec[nX][2][nY]	:= nDifItem
							aSaveDec[nY]		    += nDifItem
							If lSobra .And. ( aSaveDec[nY] - nDifItDel ) >= (50/(10**(nDec + 2)))
								aItemDec[nX][1][nY]	:= (1/10**nDec) - nDifItem
								aItemDec[nX][2][nY]	:= 0
								aSaveDec[nY] -= (1/10**nDec)
								aNfItem[nX][Val(aItemRef:aValues[nY][2])] += (1/10**nDec)
							EndIf
					   ElseIf nDifItem > 0 .AND. aNfItem[nX][Val(aItemRef:aValues[nY][2])] > 0
   						  aSaveDec[nY] -= aItemDec[nX][2][nY]   						   
						  aItemDec[nX][2][nY]	:= nDifItem
						  aSaveDec[nY]			+= nDifItem
						  If ( aSaveDec[nY] - nDifItDel ) >= (50/(10**(nDec + 2)))
							 aItemDec[nX][1][nY]	:= (1/10**nDec) - nDifItem
							 aItemDec[nX][2][nY]	:= 0
							 aSaveDec[nY] -= (1/10**nDec)
							 aNfItem[nX][Val(aItemRef:aValues[nY][2])] += (1/10**nDec)
						  EndIf							  
					   EndIf
						If !lSobra
							aItemDec[nX][1][nY]	:= 0
							aItemDec[nX][2][nY]	:= 0
							aSaveDec[nY] 		:= 0
						Endif 
					EndIf
				EndIf
			EndIf			
		EndIf
Next nY
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisTpCon³ Autor ³ Sergio Silveira       ³ Data ³04/07/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte o tipo do fornecedor                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := MaFisTpCon( ExpC2 )                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1 -> Tipo convertido                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC2 : Tipo                                               ³±±
±±³          ³ ExpC2 : Loja do Cliente / Fornecedor                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/* -------------------------------- 
Static Function MaFisTpCon( cCodOri )

LOCAL cCodRet := ""

If cCodOri == "J" .Or. cCodOri == " "
	cCodRet := "R"
Else
	cCodRet := cCodOri
EndIf

Return( cCodRet )
 -------------------------------- */

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaFisIniNF³ Rev.  ³ Eduardo Riera         ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de Inicializacao da funcao fiscal com base nas Notas  ³±±
±±³          ³Fiscais                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Tipo de Nota Fiscal                                   ³±±
±±³          ³       [1] Nota Fiscal de Entrada                            ³±±
±±³          ³       [2] Nota Fiscal de Saida                              ³±±
±±³          ³ExpX2: Numero do Registro do Cabecalho da Nota Fiscal, ou    ³±±
±±³          ³       o Alias da Tabela a ser considerada.                  ³±±
±±³          ³ExpA3: Array para Otimizacao ( Uso Interno deve-se apenas    ³±±
±±³          ³       assegurar que seu valor foi amazenado externamente a  ³±±
±±³          ³       esta rotina)                                          ³±±
±±³          ³ExpC4: Alias da tabela de notas fiscais de entrada      (OPC)³±±
±±³          ³ExpL5: Indica se deve ser recalculada a base dos impostos    ³±±
±±³          ³       Fiscais                                          (OPC)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo atualizar a funcao fiscal com  ³±±
±±³          ³base em uma nota fiscal de entrada ou saida. A Funcao Fiscal ³±±
±±³          ³eh atualizada com base nas referencias do dicionario de dados³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisIniNF(nTipoNF,nRecSF,aOtimizacao,cAlias,lReprocess)

Local aArea		:= GetArea()
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSF1	:= SF1->(GetArea())
Local aAreaSD2	:= SD2->(GetArea())
Local aAreaSF2	:= SF2->(GetArea())
Local cAlias2   := ""
Local lQuery    := .F.
Local lISS      := .F.
Local nX        := 0
Local nY		:= 0
Local nValor    := 0

#IFDEF TOP
	Local aStru     := {}
	Local cQuery    := ""
#ENDIF

DEFAULT lReprocess := .F.

Do Case
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializacao das Notas Fiscais de Entrada                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case nTipoNF == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o Array de otimizacao esta disponivel                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aOtimizacao)
		aOtimizacao := {MaFisSXRef("SF1"),MaFisSxRef("SD1")}
	EndIf
	cAlias2 := "SD1"
	If Empty(cAlias)
		cAlias := "SF1"
		dbSelectArea(cAlias)
		dbGoto(nRecSF)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa cabecalho da funcao fiscal                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MaFisEnd()
	MaFisIni((cAlias)->F1_PESSOA,IIF((cAlias)->F1_TIPO$'DB',"C","F"),(cAlias)->F1_TIPO,"R",,If((cAlias)->F1_TIPO=="C",AllTrim((cAlias)->F1_ORIGLAN),Nil))
	If (cAlias)->F1_TIPO$"DB"
		MaFisAlt("NF_UFDEST",(cAlias)->F1_EST)
	Else
		MaFisAlt("NF_UFORIGEM",(cAlias)->F1_EST)
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a query para otimizacao.                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAlias2)
	dbSetOrder(1)
	#IFDEF TOP
		If TcSrvType()<>"AS/400"
			aStru   := SD1->(dbStruct())
			lQuery  := .T.
			cAlias2 := "MaFisIniNF"
			cQuery  := "SELECT * FROM "+RetSqlName("SD1")+" SD1 "
			cQuery  += "WHERE "
			cQuery  += "SD1.D1_FILIAL = '"+xFilial("SD1")+"' AND "
			cQuery  += "SD1.D1_DOC = '"+(cAlias)->F1_DOC+"' AND "
			cQuery  += "SD1.D1_SERIE = '"+(cAlias)->F1_SERIE+"' AND "
			cQuery  += "SD1.D1_PESSOA = '"+(cAlias)->F1_PESSOA+"' AND "
			cQuery  += "SD1.D1_TIPO= '"+(cAlias)->F1_TIPO+"' AND "
			cQuery  += "SD1.D_E_L_E_T_=' ' "
			cQuery  += "ORDER BY "+SqlOrder(IndexKey())

			cQuery  := ChangeQuery(cQuery)

			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias2,.T.,.T.)
			For nX := 1 To Len(aStru)
				If aStru[nX][2] <> "C"
					TcSetField(cAlias2,aStru[nX][1],aStru[nX][2],aStru[nX][3],aStru[nX][4])
				EndIf
			Next nX
		Else
	#ENDIF
		SMSeek(xFilial("SD1")+(cAlias)->F1_DOC+(cAlias)->F1_SERIE+(cAlias)->F1_PESSOA)
		#IFDEF TOP				
		EndIf
		#ENDIF
	dbSelectArea(cAlias2)
	
	While ( !Eof() .And. (cAlias2)->D1_FILIAL == xFilial("SD1") .And.;
			(cAlias2)->D1_DOC == (cAlias)->F1_DOC .And.;
			(cAlias2)->D1_SERIE == (cAlias)->F1_SERIE .And.;
			(cAlias2)->D1_PESSOA == (cAlias)->F1_PESSOA)
			If (cAlias2)->D1_TIPO == (cAlias)->F1_TIPO

			nY++
			MaFisIniLoad(nY)
			If lReprocess
				MaFisAlt ("IT_ITEM", (cAlias2)->D1_ITEM, nY)
			EndIf			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Busca o codigo do ISS na tabela de produtos. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			(cAliasProd)->(dbSetOrder(1))
			If (cAliasProd)->(SMSeek(xFilial(cAliasProd)+(cAlias2)->D1_CODPROD))
				aNFitem[nY][IT_CODISS]	:=	SmProdField("CODISS")
			Endif
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inicializa os itens da funcao fiscal                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			For nX := 1 To Len(aOtimizacao[2])
				MaFisLoad(aOtimizacao[2][nX][2],FieldGet(FieldPos(aOtimizacao[2][nX][1])),nY)
			Next nX
			MaFisEndLoad(nY,2)
			If lReprocess
				MaFisBSIPI(nY,.T.)	// Calcula a Base de IPI Original
				MaFisBSICM(nY,.T.)	// Calcula a Base de ICMS Original
				MaFisLF(nY)			// Atualiza os valores do Livro Fiscal
				MaFisLF2(nY)		// Verifica se a TES possui RdMake para complemento/geracao dos Livros
			EndIf		
		EndIf		
		dbSelectArea(cAlias2)
		dbSkip()
	EndDo
	If lQuery
		dbSelectArea(cAlias2)
		dbCloseArea()
		dbSelectArea("SD1")
	EndIf
	MaFisAlt("NF_FRETE"    ,(cAlias)->F1_FRETE)
	MaFisAlt("NF_DESPESA"  ,(cAlias)->F1_DESPESA)
	MaFisAlt("NF_FUNRURAL" ,(cAlias)->F1_CONTSOC,)
	MaFisAlt("NF_OUTDESP"  ,(cAlias)->F1_OUTDESP)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializacao das Notas Fiscais de Saida                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
Case nTipoNF == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o Array de otimizacao esta disponivel                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aOtimizacao)
		aOtimizacao := {MaFisSXRef("SF2"),MaFisSxRef("SD2")}
	EndIf
	cAlias2 := "SD2"
	If Empty(cAlias)
		cAlias := "SF2"
		dbSelectArea(cAlias)
		dbGoto(nRecSF)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa cabecalho da funcao fiscal                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MaFisEnd()
	MaFisIni((cAlias)->F2_PESSOA,IIF((cAlias)->F2_TIPO$'2',"F","C"),(cAlias)->F2_TIPO,"",{})
	If (cAlias)->F2_TIPO$"2"
		MaFisAlt("NF_UFORIGEM",(cAlias)->F2_EST)
	Else
		MaFisAlt("NF_UFDEST",(cAlias)->F2_EST)
	EndIf	
	dbSelectArea("SD2")
	dbSetOrder(1)//3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a query para otimizacao.                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFDEF TOP
		If TcSrvType()<>"AS/400"
			aStru   := SD2->(dbStruct())
			lQuery  := .T.
			cAlias2 := "MaFisIniNF"
			cQuery  := "SELECT * FROM "+RetSqlName("SD2")+" SD2 "
			cQuery  += "WHERE "
			cQuery  += "SD2.D2_FILIAL = '"+xFilial("SD2")+"' AND "
			cQuery  += "SD2.D2_DOC = '"+(cAlias)->F2_DOC+"' AND "
			cQuery  += "SD2.D2_SERIE = '"+(cAlias)->F2_SERIE+"' AND "
			cQuery  += "SD2.D2_PESSOA = '"+(cAlias)->F2_PESSOA+"' AND "
			cQuery  += "SD2.D_E_L_E_T_=' ' "
			cQuery  += "ORDER BY "+SqlOrder(SD2->(IndexKey()))

			cQuery := ChangeQuery(cQuery)

			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias2,.T.,.T.)

			For nX := 1 To Len(aStru)
				If aStru[nX][2]<>"C"
					TcSetField(cAlias2,aStru[nX][1],aStru[nX][2],aStru[nX][3],aStru[nX][4])
				EndIf
			Next nX
		Else
	#ENDIF
		SMSeek(xFilial("SD2")+(cAlias)->F2_DOC+(cAlias)->F2_SERIE+(cAlias)->F2_PESSOA)		
		#IFDEF TOP
		EndIf		
		#ENDIF
	dbSelectArea(cAlias)						
	While !Eof().And. (cAlias2)->D2_FILIAL == xFilial("SD2") .And.;
			(cAlias2)->D2_DOC == (cAlias)->F2_DOC .And.;
			(cAlias2)->D2_SERIE == (cAlias)->F2_SERIE .And.;
			(cAlias2)->D2_PESSOA == (cAlias)->F2_PESSOA
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inicializa os itens da funcao fiscal                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nY++
		MaFisIniLoad(nY)
		If !Empty((cAlias2)->D2_ALIQISS)
			lISS := .T.
		EndIf
		For nX := 1 To Len(aOtimizacao[2])
			Do Case
			Case aOtimizacao[2][nX][2] == "IT_VALMERC"
				nValor := (cAlias2)->D2_TOTAL
			Case aOtimizacao[2][nX][2] == "IT_VALISS"
				nValor := IIF(lISS.And.Empty((cAlias2)->D2_VALISS),(cAlias2)->D2_VALICM,(cAlias2)->D2_VALISS)
			Case aOtimizacao[2][nX][2] == "IT_BASEISS"
				nValor := IIF(lISS.And.Empty((cAlias2)->D2_BASEISS),(cAlias2)->D2_BASEICM,(cAlias2)->D2_BASEISS)
			Case aOtimizacao[2][nX][2] == "IT_ALIQISS"
				nValor := IIF(lISS.And.Empty((cAlias2)->D2_ALIQISS),(cAlias2)->D2_PICM,(cAlias2)->D2_ALIQISS)						
			OtherWise
				nValor := (cAlias2)->(FieldGet(FieldPos(aOtimizacao[2][nX][1])))
			EndCase
			MaFisLoad(aOtimizacao[2][nX][2],nValor,nY)
		Next nX
		MaFisEndLoad(nY,2)
		If lReprocess
			MaFisBSIPI(nY,.T.)	// Calcula a Base de IPI Original
			MaFisBSICM(nY,.T.)	// Calcula a Base de ICMS Original
			MaFisLF(nY)			// Atualiza os valores do Livro Fiscal
			MaFisLF2(nY)		// Verifica se a TES possui RdMake para complemento/geracao dos Livros
		EndIf			
		dbSelectArea(cAlias2)
		dbSkip()
	EndDo
	If lQuery
		dbSelectArea(cAlias2)
		dbCloseArea()
		dbSelectArea("SD2")			
	EndIf		
	MaFisAlt("NF_FRETE"    ,(cAlias)->F2_FRETE)
	MaFisAlt("NF_DESPESA"  ,(cAlias)->F2_DESPESA)
	MaFisAlt("NF_OUTDESP"  ,(cAlias)->F2_OUTDESP)
	If !lISS
		MaFisAlt("NF_BASEICM"  ,(cAlias)->F2_BASEICM,)
		MaFisAlt("NF_VALICM"   ,(cAlias)->F2_VALICM,)
		MaFisAlt("NF_BASEIPI"  ,(cAlias)->F2_BASEIPI,)
		MaFisAlt("NF_VALIPI"   ,(cAlias)->F2_VALIPI,)
	EndIf
	//MaFisAlt("NF_VALICA"   ,(cAlias)->F2_ICMAUTO,)
	MaFisAlt("NF_FUNRURAL" ,(cAlias)->F2_CONTSOC,)
	//Acerto dos patchs gerados entre Abril e Maio
	If nRecSF > 0 .And. lReprocess
		SF2->(dbGoto(nRecSF))
		RecLock("SF2")
		SF2->F2_VALBRUT	   := MaFisRet(,"NF_TOTAL")
		MsUnLock()
	EndIf
EndCase
RestArea(aAreaSD2)
RestArea(aAreaSF2)
RestArea(aAreaSD1)
RestArea(aAreaSF1)
RestArea(aArea)
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaFisAtuSF³ Autor ³ Edson Maricate        ³ Data ³21.02.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de atualizacao dos livros fiscais                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Tipo de Operacao                                     ³±±
±±³          ³        [1] Inclusao                                         ³±±
±±³          ³        [2] Exclusao                                         ³±±
±±³          ³ExpC2 : Tipo de Movimento                                    ³±±
±±³          ³        [E] Entrada                                          ³±±
±±³          ³        [S] Saida                                            ³±±
±±³          ³ExpN3 : RecNo do cabecalho da nota fiscal                    ³±±
±±³          ³ExpC4 : Alias do cabecalho da nota fiscal                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo atualizar os livros fiscais com³±±
±±³          ³base em uma nota fiscal de entrada ou saida.                 ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Daniel A.M.  ³22/09/08³      ³ Reestruturação para atender o FIRST.    ³±±
±±³ Moreira      ³        ³      ³                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisAtuSF3(nCaso,cTpOper,nRecNF,cAlias)

Local aArea		:= GetArea()
Local aAreaSF1	:= SF1->(GetArea())
Local aAreaSF2	:= SF2->(GetArea())
Local aLivro	:= {}
Local aFixos 	:= {}
Local aRecSF3	:= {}
Local aRecSFT	:= {}
Local nVlrTotal	:= 0
Local cCliFor	:= ""
Local cLoja		:= ""
Local cNumNF	:= ""
Local cSerie	:= ""
Local dDEmissao	:= ""
Local cEspecie	:= ""
Local cFormul	:= ""
Local cQuery    := ""
Local cAliasSF3 := "SF3"
Local cAliasSFT := "SFT"
Local cAliasCD2 := "CD2"
Local dEntrada	:= Ctod("")
Local lObserv	:= .F.
Local lQuery    := .F.
Local nY 		:= 0
Local nX 		:= 0
Local nZ 		:= 0
Local nA		:= 0
local nArea     :=0
Local lIsenEP := .T.	// Empresa publica ou isenta

Do Case
Case cTpOper=="E"
	If Empty(cAlias)
		cAlias := "SF1"
		dbSelectArea("SF1")
		dbGoto(nRecNF)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona o cabecalho da NF de Entrada                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCliFor		:= (cAlias)->F1_PESSOA
	//cLoja		:= (cAlias)->F1_LOJA
	cNumNF		:= (cAlias)->F1_DOC
	cSerie		:= (cAlias)->F1_SERIE
	dDEmissao	:= (cAlias)->F1_EMISSAO
	cEspecie	:= (cAlias)->F1_ESPECIE
	cFormul		:= IIf((cAlias)->F1_FORMUL=="1","S","N")
	dEntrada	:= (cAlias)->F1_DTDIGIT
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a NF esta carregada nas Funcoes Fiscais.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nCaso == 1 .And. !MaFisFound("NF")
		MaFisIniNF(1,nRecNF)
	EndIf
OtherWise
	If Empty(cAlias)
		cAlias := "SF2"
		dbSelectArea("SF2")
		dbGoto(nRecNF)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona o cabecalho da NF de Saida                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCliFor		:= (cAlias)->F2_PESSOA
	//cLoja		:= (cAlias)->F2_LOJA
	cNumNF		:= (cAlias)->F2_DOC
	cSerie		:= (cAlias)->F2_SERIE
	dDEmissao	:= (cAlias)->F2_EMISSAO
	cEspecie	:= (cAlias)->F2_ESPECIE
	cFormul		:= " "
	dEntrada	:= (cAlias)->F2_EMISSAO
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a NF esta carregada nas Funcoes Fiscais.( Inclusao )  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nCaso == 1 .And. !MaFisFound("NF")
		MaFisIniNF(2,nRecNF)
	EndIf
EndCase
Do Case
Case nCaso == 1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento de recuperacao de registros deletados do SFT                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cPaisLoc=="BRA" .AND. AliasInDic ("SFT"))
		dbSelectArea("SFT")
		dbSetOrder(1)
		SMSeek(xFilial("SFT")+cTpOper+cSerie+SubStr(cNumNF+Space(03),1,9)+IIf(!(cTpOper=="S".OR.cFormul=="S"),cCliFor,""))

		While (!Eof().AND. (cAliasSFT)->FT_FILIAL == xFilial("SFT") .AND.;
			ALLTRIM((cAliasSFT)->FT_NFISCAL) == cNumNF .AND.;
			(cAliasSFT)->FT_SERIE == cSerie .AND.;
			IIf(cTpOper=="S".OR.cFormul=="S",.T.,(cAliasSFT)->FT_CLIEFOR == cCliFor))
			
			If 	(((cAliasSFT)->FT_TIPOMOV=="E" .AND. (cAliasSFT)->FT_FORMUL == "S") .OR.;
			    (cAliasSFT)->FT_TIPOMOV=="S") .AND. !Empty((cAliasSFT)->FT_DTCANC)
				If lQuery
					aadd(aRecSFT,(cAliasSFT)->SFTRECNO)
				Else
					aadd(aRecSFT,RecNo())
				EndIf
			EndIf
			dbSelectArea(cAliasSFT)
			dbSkip()
		End
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carega o Array contendo os Registros Fiscais (SF3)      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF3")
	dbSetOrder(If(cTpOper == "S".Or.cFormul=="S",5,4))
	SMSeek(xFilial("SF3")+IIf(cTpOper=="S".Or.cFormul=="S",cSerie+SubStr(cNumNF+Space(03),1,9),cCliFor+SubStr(cNumNF+Space(03),1,9)+cSerie))

	While (!Eof().And. (cAliasSF3)->F3_FILIAL == xFilial("SF3") .And.;
		ALLTRIM((cAliasSF3)->F3_NFISCAL) == cNumNF .And.;
		(cAliasSF3)->F3_SERIE == cSerie .And.;
		IIf(cTpOper=="S".Or.cFormul=="S",.T.,(cAliasSF3)->F3_CLIEFOR == cCliFor ))
		
		If 	((Substr((cAliasSF3)->F3_CFO,1,1) < "5" .And. (cAliasSF3)->F3_FORMUL == "S") .Or.;
				Substr((cAliasSF3)->F3_CFO,1,1) > "4").And.!Empty((cAliasSF3)->F3_DTCANC)
			If lQuery
				aadd(aRecSF3,(cAliasSF3)->SF3RECNO)
			Else
				aadd(aRecSF3,RecNo())
			EndIf
		EndIf
		dbSelectArea(cAliasSF3)
		dbSkip()
	EndDo
	If lQuery
		dbSelectArea(cAliasSF3)
		dbCloseArea()
		dbSelectArea("SF3")
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava arquivo de Livros Fiscais (SF3)                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aLivro	  := MaFisRet(,"NF_LIVRO")
	aFixos		:= MatxAfixos()
	lObserv		:= .F.
	AEval(aLivro,{ |x| (nVlrTotal+=IIf(x[3]+x[4]+x[5]+x[6]+x[7]+x[9]+x[10]+x[11]>0,x[3]+x[4]+x[5]+x[6]+x[7]+x[9]+x[10]+x[11],0)),((lObserv  := IIf(!Empty(x[24]),.T.,lObserv)))})
	If nVlrTotal > 0.00 .Or. lObserv
	
		For nZ := 1 To Len(aRecSFT)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exclui as tabelas de complementos por item        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			SFT->(MsGoto(aRecSFT[nZ]))
			RecLock("SFT",.F.)
			SFT->(dbDelete())
			MsUnLock()
		Next
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Coloca os lancamentos fiscais em ordem de CFO³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Asort(aLivro,,,{|x,y|x[1]<y[1]})
		For nX:=1 To Len(aLivro)
			If !Empty(aLivro[nX][1])
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Recupera os registros Cancelados.            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nX <= Len(aRecSF3)
						SF3->(dbGoto(aRecSF3[nX]))
						RecLock("SF3",.F.)
					Else
						RecLock("SF3",.T.)
					EndIf
				For nY := 1 to Len(aFixos)
					If FieldPos(aFixos[nY][1]) > 0 
						FieldPut(FieldPos(aFixos[nY][1]),aLivro[nX][nY])
					EndIf
				Next nY
				SF3->F3_FILIAL	:= xFilial("SF3")
				SF3->F3_ENTRADA	:= IIF(empty( dEntrada),dDatabase,dEntrada)
				SF3->F3_NFISCAL	:= cNumNF
				SF3->F3_SERIE  	:= cSerie
				SF3->F3_CLIEFOR	:= cCliFor
				SF3->F3_ESTADO	:= IIF(cTpOper=="E",MaFisRet(,"NF_UFORIGEM"),MaFisRet(,"NF_UFDEST"))
				SF3->F3_EMISSAO	:= dDEmissao
				SF3->F3_FORMUL	:= IIF(cTpOper=="E",cFormul," ")
				SF3->F3_ESPECIE	:= cEspecie
				SF3->F3_DTCANC	:= CTOD("  /  /  ")
				
				If Alltrim(cEspecie) == "RPS"
					SF3->F3_CODISS  := MaRetCodISS(aNfItem[nX][16],1)				
					SF3->F3_TIPO    := cTpOper
				Else
					SF3->F3_CODISS  := MaRetCodISS(aNfItem[nX][16],aNfItem[nX][24,3])
				Endif
				
			EndIf 
					
			If (cPaisLoc=="BRA" .AND. AliasInDic ("CD2"))
				dbSelectArea("CD2")
				dbSetOrder(2)
				#IFDEF TOP
					If TcSrvType()<>"AS/400"
						cAliasCD2 := "MaFisAtuCD2"
						lQuery    := .T.
			
						cQuery := "SELECT CD2_FILIAL,CD2_TPMOV,CD2_DOC,CD2_SERIE,CD2_CODCLI,CD2_LOJCLI,CD2_CODFOR,CD2_LOJFOR,R_E_C_N_O_ CD2RECNO "
						cQuery += "FROM "+RetSqlName("CD2")+" CD2 "
						cQuery += "WHERE CD2.CD2_FILIAL='"+xFilial("CD2")+"' AND "
						cQuery += "CD2.CD2_SERIE='"+cSerie+"' AND "
						cQuery += "CD2.CD2_DOC='"+cNumNF+"' AND "
						cQuery += "CD2.CD2_TPMOV='"+cTpOper+"' AND "
						If (cTpOper=="E" .And. !aNfCab[NF_TIPONF]$"DB")
							If !cFormul=="S"
							cQuery += "CD2.CD2_CODFOR='"+cCliFor+"' AND "
							cQuery += "CD2.CD2_LOJFOR='"+cLoja+"' AND "
							EndIf
						EndIf
						If CD2->(FieldPos("CD2_FORMU")) > 0 .And. cFormul=="S"
							cQuery += "CD2.CD2_FORMU='S' AND "
						EndIf
						cQuery += "CD2.D_E_L_E_T_=' ' "
						cQuery += "ORDER BY "+SqlOrder(CD2->(IndexKey()))
			
						cQuery := ChangeQuery(cQuery)
			
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCD2)
					Else
				#ENDIF
						SMSeek(xFilial("CD2")+cTpOper+cSerie+cNumNF+IIf(!(cTpOper=="S".OR.cFormul=="S"),cCliFor+cLoja,""))
				#IFDEF TOP
					EndIf
				#ENDIF
				While (!Eof() .AND.;
					(cAliasCD2)->CD2_FILIAL == xFilial("CD2") .AND.;
					(cAliasCD2)->CD2_TPMOV  == cTpOper	.AND.;
					(cAliasCD2)->CD2_DOC    == cNumNF  .AND.;
					(cAliasCD2)->CD2_SERIE  == cSerie  .AND.;
					IIf(cTpOper=="S" .OR. (cTpOper=="E" .AND. aNfCab[NF_TIPONF]$"DB") .OR. cFormul=="S",.T.,(cAliasCD2)->CD2_CODFOR == cCliFor .AND. (cAliasCD2)->CD2_LOJFOR == cLoja))			 	

					If lQuery
						CD2->(dbGoto((cAliasCD2)->CD2RECNO))
					EndIf
					
					RecLock("CD2",.F.)
					dbdelete()
					MsUnLock()
					
					dbSelectArea(cAliasCD2)
					dbSkip()
				End
				If lQuery
					dbSelectArea(cAliasCD2)
					dbCloseArea()
					dbSelectArea("CD2")
				EndIf
			EndIf			
			
			If (cPaisLoc=="BRA" .AND. AliasInDic("SFT"))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava arquivo de Livros Fiscais (SFT)                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aWriteSFT := MaFisRelImp("MT100",{"SFT"})
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Recupera os registros cancelados                                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nZ := 1 To Len(aNfItem)
					If (aNfItem[nZ][IT_LIVRO][LF_IDENT]==aLivro[nX][LF_IDENT]) .And. !aNfItem[nZ][IT_DELETED]
						RecLock("SFT",.T.)
						SFT->FT_FILIAL	:= xFilial("SFT")
						SFT->FT_TIPOMOV := cTpOper
						SFT->FT_EMISSAO	:= dDEmissao
						SFT->FT_ENTRADA	:= IIF(Empty(dEntrada),dDatabase,dEntrada)
						SFT->FT_NFISCAL	:= cNumNF
						SFT->FT_SERIE  	:= cSerie
						SFT->FT_CLIEFOR	:= cCliFor
						//SFT->FT_CLIENT 	:= MaFisRet(,"NF_CLIENT")
						//SFT->FT_PDV     := cPDV
						SFT->FT_IDENTF3	:=	aNfItem[nZ][IT_LIVRO][LF_IDENT]
						//If lTMSUFPAG .AND. !Empty(MaFisRet(,"NF_PNF_UF")) .AND. ("CTR"$AllTrim(aNFCab[NF_ESPECIE]).OR."NFST"$AllTrim(aNFCab[NF_ESPECIE]))
						//	SFT->FT_ESTADO	:= MaFisRet(,"NF_PNF_UF")
						//Else
							SFT->FT_ESTADO	:= IIF(cTpOper=="E",MaFisRet(,"NF_UFORIGEM"),MaFisRet(,"NF_UFDEST"))
						//EndIf
						SFT->FT_FORMUL	:= IIF(cTpOper=="E".OR.cPaisLoc<>"BRA",cFormul," ")
						SFT->FT_ESPECIE	:= cEspecie
						SFT->FT_DTCANC	:= CTOD("")
						SFT->FT_TIPO  	:=  aNfItem[nZ][IT_LIVRO][LF_TIPO]
						SFT->FT_POSIPI	:=	aNfItem[nZ][IT_LIVRO][LF_POSIPI]
						SFT->FT_CLASFIS	:=	aNfItem[nZ][IT_LIVRO][LF_CLASFIS]
						SFT->FT_CTIPI	:=	aNfItem[nZ][IT_LIVRO][LF_CTIPI]							
						SFT->FT_ESTOQUE	:=	aNfItem[nZ][IT_LIVRO][LF_ESTOQUE]
						SFT->FT_DESPIPI	:=	aNfItem[nZ][IT_LIVRO][LF_DESPIPI]
						SFT->FT_ISENICM	:=	aNfItem[nZ][IT_LIVRO][LF_ISENICM]-aNfItem[nZ][IT_LIVRO][LF_ISENRET]
						SFT->FT_OUTRICM	:=	aNfItem[nZ][IT_LIVRO][LF_OUTRICM]-aNfItem[nZ][IT_LIVRO][LF_OUTRRET]
						SFT->FT_ICMSRET	:=	aNfItem[nZ][IT_LIVRO][LF_ICMSRET]-(aNfItem[nZ][IT_LIVRO][LF_ISENRET]+aNfItem[nZ][IT_LIVRO][LF_OUTRRET])
						SFT->FT_ITEMORI	:=	aNfItem[nZ][IT_LIVRO][LF_ITEMORI]
						SFT->FT_ALIQIPI	:=	aNfItem[nZ][IT_LIVRO][LF_ALIQIPI]

						SFT->FT_VALINS	:=	aNfItem[nZ][IT_VALINS]
						SFT->FT_ALIQINS	:=	aNfItem[nZ][IT_ALIQINS]
						SFT->FT_BASEINS	:=	aNfItem[nZ][IT_BASEINS]
						SFT->FT_VALINS	:=	aNfItem[nZ][IT_VALINS]
						SFT->FT_ALIQIRR	:=	aNfItem[nZ][IT_ALIQIRR]
						SFT->FT_BASEIRR	:=	aNfItem[nZ][IT_BASEIRR]
						SFT->FT_SEGURO	:=	aNfItem[nZ][IT_SEGURO]
						SFT->FT_FRETE	:=	aNfItem[nZ][IT_FRETE]
						SFT->FT_PRODUTO	:=	aNfItem[nZ][IT_PRODUTO]
						SFT->FT_BASEIRR	:=	aNfItem[nZ][IT_BASEIRR]
						SFT->FT_ALIQIRR	:=	aNfItem[nZ][IT_ALIQIRR]
						SFT->FT_VALIRR	:=	aNfItem[nZ][IT_VALIRR]
						SFT->FT_BASEINS	:=	aNfItem[nZ][IT_BASEINS]
						SFT->FT_ALIQINS	:=	aNfItem[nZ][IT_ALIQINS]
						SFT->FT_VALINS	:=	aNfItem[nZ][IT_VALINS]
						SFT->FT_ITEM	:=	aNfItem[nZ][IT_ITEM]
						SFT->FT_QUANT	:=	aNfItem[nZ][IT_QUANT]
						SFT->FT_PRCUNIT	:=	aNfItem[nZ][IT_PRCUNI]
						SFT->FT_TOTAL	:=	aNfItem[nZ][IT_VALMERC]
						SFT->FT_DESCONT	:=	aNfItem[nZ][IT_DESCONTO]
						SFT->FT_NFORI	:=	aNfItem[nZ][IT_NFORI]
						SFT->FT_SERORI	:=	aNfItem[nZ][IT_SERORI]
						SFT->FT_PESO	:=	aNfItem[nZ][IT_PESO]
						
						// ICMS DIFERIDO						
						SFT->FT_ICMSDIF	:=	aNfItem[nZ][IT_ICMSDIF]
						
						//
						//PIS/PASEP Apuracao
						/*
						SFT->FT_BASEPIS:=	aNfItem[nZ][IT_BASEPS2]
						SFT->FT_ALIQPIS:=	aNfItem[nZ][IT_ALIQPS2]
						SFT->FT_VALPIS	:=	aNfItem[nZ][IT_VALPS2]
						//
						//COFINS Apuracao
						SFT->FT_BASECOF	:=	aNfItem[nZ][IT_BASECF2]
						SFT->FT_ALIQCOF	:=	aNfItem[nZ][IT_ALIQCF2]
						SFT->FT_VALCOF	:=	aNfItem[nZ][IT_VALCF2]
						*/
						//
						//CSLL Apuracao
						SFT->FT_BASECSL	:=	0
						SFT->FT_ALIQCSL	:=	0
						SFT->FT_VALCSL	:=	0
						//
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Nota Fiscal Eletronica de Sao Paulo³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						/*
						If lNFEletr .And. ;
							SFT->(FieldPos("FT_NFELETR")) > 0 .And.;
							SFT->(FieldPos("FT_EMINFE")) > 0 .And.;
							SFT->(FieldPos("FT_HORNFE")) > 0 .And.;
							SFT->(FieldPos("FT_CODNFE")) > 0 .And.;
							SFT->(FieldPos("FT_CREDNFE")) > 0
							SFT->FT_NFELETR	:= aNFEletr[01]
							SFT->FT_EMINFE	:= aNFEletr[02]
							SFT->FT_HORNFE	:= aNFEletr[03]
							SFT->FT_CODNFE	:= aNFEletr[04]
							SFT->FT_CREDNFE	:= aNFEletr[05]
							If SFT->(FieldPos("FT_NUMRPS")) > 0
								SFT->FT_NUMRPS	:= aNFEletr[06]
							Endif
						Endif                         
						*/
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Regime Especial de Substituicao Tributaria - MG³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						//If SFT->(FieldPos("FT_RGESPST")) >0
							//SFT->FT_RGESPST := aNfItem[nZ][IT_RGESPST]
						//Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Fundersul - Mato Grosso do Sul³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						//If SFT->(FieldPos("FT_VALFDS")) > 0
							//SFT->FT_VALFDS := aNfItem[nZ][IT_VALFDS]
						//Endif
						//If SFT->(FieldPos("FT_PRFDSUL")) > 0
							//SFT->FT_PRFDSUL := aNfItem[nZ][IT_PRFDSUL]
						//Endif
						//If SFT->(FieldPos("FT_UFERMS")) > 0
							//SFT->FT_UFERMS := aNfItem[nZ][IT_UFERMS]
						//Endif

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³CODIF - Codigo de autorizacao para operacoes com AEAC - Combustiveis³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						//If SFT->(FieldPos("FT_CODIF")) > 0
							//SFT->FT_CODIF	:=	aNfItem[nZ][IT_CODIF]
						//EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Credito Presumido Simples Nacional - SC                             ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						//If SFT->(FieldPos("FT_CRPRSIM")) > 0
							//SFT->FT_CRPRSIM	:=	aNfItem[nZ][IT_LIVRO][LF_CRPRSIM]
						//Endif
                            
						For nY := 1 to Len(aWriteSFT)
							If !(AllTrim (aWriteSFT[nY][2])$"FT_ISENICM/FT_OUTRICM/FT_ICMSRET/FT_FORMUL")	//SAO GRAVADOS ACIMA
								FieldPut(FieldPos(aWriteSFT[nY][2]),MaFisRet(nZ,aWriteSFT[nY][3]))
							EndIf
						Next nY
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ICMS frete autonomo - Embarcador³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						//If SFT->(FieldPos("FT_BASETST")) > 0 .And. SFT->(FieldPos("FT_ALIQTST")) > 0 .And. SFT->(FieldPos("FT_VALTST")) > 0
							//SFT->FT_BASETST	:= aNfItem[nZ][IT_BASETST]
							//SFT->FT_ALIQTST	:= aNfItem[nZ][IT_ALIQTST]
							//SFT->FT_VALTST 	:= aNfItem[nZ][IT_VALTST]
						//Endif
						
						If AliasInDic("CD2")
							For nA := 1 To Len(aNfItem[nZ][IT_SPED])
								If (aNfItem[nZ][IT_LIVRO][LF_IDENT]==aLivro[nX][LF_IDENT]) .And. !aNfItem[nZ][IT_DELETED] .And. ValType(aNfItem[nZ][IT_SPED][nA]) == "A"
								
									//EMPRESA PÚBLICA E ISENTO
									If /*SA1->A1_TPESSOA$"EP" .And.*/ aNfItem[nZ][IT_SPED][nA][SP_CST] == "40" .And. aNfItem[nZ][IT_SPED][nA][SP_IMP]$"ICM" 
										lIsenEP	:= .T.
									Endif
									
									RecLock("CD2",.T.)
									CD2->CD2_FILIAL := xFilial("CD2")
									CD2->CD2_TPMOV  := cTpOper
									CD2->CD2_SERIE  := cSerie
									CD2->CD2_DOC    := cNumNF
									If (cTpOper == "S" .And. !aNfItem[nZ][IT_LIVRO][LF_TIPO]$"DB") .Or.;
										(cTpOper == "E" .And. aNfItem[nZ][IT_LIVRO][LF_TIPO]$"DB")
										CD2->CD2_CODCLI := cCliFor
										CD2->CD2_LOJCLI := cLoja
									Else
										CD2->CD2_CODFOR := cCliFor
										CD2->CD2_LOJFOR	:= cLoja
									EndIf								
									CD2->CD2_ITEM   := aNfItem[nZ][IT_SPED][nA][SP_ITEM]
									CD2->CD2_CODPRO := aNfItem[nZ][IT_SPED][nA][SP_CODPRO]
									CD2->CD2_IMP    := aNfItem[nZ][IT_SPED][nA][SP_IMP]
									CD2->CD2_ORIGEM := aNfItem[nZ][IT_SPED][nA][SP_ORIGEM]
									CD2->CD2_CST    := aNfItem[nZ][IT_SPED][nA][SP_CST]
									CD2->CD2_MODBC  := aNfItem[nZ][IT_SPED][nA][SP_MODBC]
									CD2->CD2_MVA    := aNfItem[nZ][IT_SPED][nA][SP_MVA]
									CD2->CD2_PREDBC := aNfItem[nZ][IT_SPED][nA][SP_PREDBC]
									CD2->CD2_BC     := Iif(!lIsenEP,aNfItem[nZ][IT_SPED][nA][SP_BC],0)
									CD2->CD2_ALIQ   := Iif(!lIsenEP,aNfItem[nZ][IT_SPED][nA][SP_ALIQ],0)
									CD2->CD2_VLTRIB := Iif(!lIsenEP,aNfItem[nZ][IT_SPED][nA][SP_VLTRIB],0)
									CD2->CD2_QTRIB  := aNfItem[nZ][IT_SPED][nA][SP_QTRIB]
									CD2->CD2_PAUTA  := aNfItem[nZ][IT_SPED][nA][SP_PAUTA]
									CD2->CD2_COD_MN := aNfItem[nZ][IT_SPED][nA][SP_COD_MN]
									If CD2->(FieldPos("CD2_FORMU")) > 0
										CD2->CD2_FORMU  := cFormul
									EndIf
									If CD2->(FieldPos("CD2_DESCZF")) > 0
										CD2->CD2_DESCZF  := aNfItem[nZ][IT_SPED][nA][SP_DESCZF]
									EndIf
									MsUnLock()
								Endif
            				Next nA
						EndIf
					EndIf
				Next nZ
			EndIf
		Next nX
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta os registros fiscais cancelados.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aRecSF3) > Len(aLivro)
		For nX := (Len(aLivro)+1) To Len(aRecSF3)
			dbGoto(aRecSF3[nX])
			RecLock("SF3",.F.,.T.)
			dbDelete()
		Next nX
	EndIf
	If (cPaisLoc=="BRA" .AND. AliasInDic ("SFT"))
		If Len(aRecSFT) > Len(aNfItem)
			For nX := (Len(aNfItem)+1) To Len(aRecSFT)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Exclui as tabelas de complementos por item        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SFT->(dbGoto(aRecSFT[nX]))
				RecLock("SFT",.F.,.T.)
				SFT->(dbDelete())
			Next nX
		EndIf	
	EndIf	
	
OtherWise
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carega o Array contendo os Registros Fiscais (SF3)      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF3")
	dbSetOrder(If(cTpOper == "S".Or.cFormul=="S",5,4))
	SMSeek(xFilial("SF3")+IIf(cTpOper=="S".Or.cFormul=="S",cSerie+SubStr(cNumNF+Space(03),1,9),cCliFor+SubStr(cNumNF+Space(03),1,9)+cSerie))

	While (!Eof().And. (cAliasSF3)->F3_FILIAL == xFilial("SF3") .And.;
		AllTrim((cAliasSF3)->F3_NFISCAL) == cNumNF .And.;
		(cAliasSF3)->F3_SERIE == cSerie .And.;
		IIf(cTpOper=="S".Or.cFormul=="S",.T.,(cAliasSF3)->F3_CLIEFOR == cCliFor))
		
		If ((cTpOper == "E" .And. Substr((cAliasSF3)->F3_CFO,1,1) < "5" .And. (cAliasSF3)->F3_FORMUL == cFormul) .Or.;
			(cTpOper == "S" .And. Substr((cAliasSF3)->F3_CFO,1,1) > "4"))
			If lQuery
				aadd(aRecSF3,(cAliasSF3)->SF3RECNO)
			Else
				aadd(aRecSF3,RecNo())
			EndIf
		EndIf
		dbSelectArea(cAliasSF3)
		dbSkip()
	EndDo
	
	If (cPaisLoc=="BRA" .AND. AliasInDic("SFT"))
		dbSelectArea("SFT")
		dbSetOrder(1)
		SMSeek(xFilial("SFT")+cTpOper+cSerie+SubStr(cNumNF+Space(03),1,9)+IIf(!(cTpOper=="S".OR.cFormul=="S"),cCliFor,""))
		While (!Eof().AND. (cAliasSFT)->FT_FILIAL == xFilial("SFT") .AND.;
			ALLTRIM((cAliasSFT)->FT_NFISCAL) == cNumNF .AND.;
			(cAliasSFT)->FT_SERIE == cSerie .AND.;
			IIf(cTpOper=="S".OR.cFormul=="S",.T.,(cAliasSFT)->FT_CLIEFOR == cCliFor) )
			
			If 	(((cAliasSFT)->FT_TIPOMOV=="E" .AND. (cAliasSFT)->FT_FORMUL==cFormul).OR.(cAliasSFT)->FT_TIPOMOV=="S")
				If lQuery
					aadd(aRecSFT,(cAliasSFT)->SFTRECNO)
				Else
					aadd(aRecSFT,RecNo())
				EndIf
			EndIf
			dbSelectArea(cAliasSFT)
			dbSkip()
		EndDo
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cancelamento dos Livros Fiscais.                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea('SF3')
	For nX := 1 to Len(aRecSF3)
		If nCaso == 3 //cancelamento
			dbGoto(aRecSF3[nX])
			RecLock("SF3",.F.)
			SF3->F3_DTCANC := dDataBase
			SF3->F3_OBSERV := STR0008 //"NF CANCELADA"
			MsUnlock()
		ElseIf nCaso == 2 //exclusao 
			dbGoto(aRecSF3[nX])
			RecLock("SF3",.F.,.T.)
			dbDelete()
			SF3->( MsUnlock() )
		EndIf
	Next
	
	If (cPaisLoc=="BRA" .AND. AliasInDic ("SFT"))
		dbSelectArea("SFT")
		For nX := 1 to Len(aRecSFT)
			If nCaso == 3 //cancelamento
				dbGoto(aRecSFT[nX])
				RecLock("SFT",.F.)
				SFT->FT_DTCANC := dDataBase
				SFT->FT_OBSERV := STR0008 //"NF CANCELADA"
				MsUnlock()
			ElseIf nCaso == 2 //exclusao 
				dbGoto(aRecSFT[nX])
				RecLock("SFT",.F.,.T.)
				dbDelete()
				MsUnlock()
			EndIf
		Next nX
	EndIf
	
	If (cPaisLoc=="BRA" .AND. AliasInDic ("CD2"))
		dbSelectArea("CD2")
		dbSetOrder(2)
		#IFDEF TOP
			If TcSrvType()<>"AS/400"
				cAliasCD2 := "MaFisAtuCD2"
				lQuery    := .T.
	
				cQuery := "SELECT CD2_FILIAL,CD2_TPMOV,CD2_DOC,CD2_SERIE,CD2_CODCLI,CD2_LOJCLI,CD2_CODFOR,CD2_LOJFOR,R_E_C_N_O_ CD2RECNO "
				cQuery += "FROM "+RetSqlName("CD2")+" CD2 "
				cQuery += "WHERE CD2.CD2_FILIAL='"+xFilial("CD2")+"' AND "
				cQuery += "CD2.CD2_SERIE='"+cSerie+"' AND "
				cQuery += "CD2.CD2_DOC='"+cNumNF+"' AND "
				cQuery += "CD2.CD2_TPMOV='"+cTpOper+"' AND "
				If (cTpOper=="E" .And. !aNfCab[NF_TIPONF]$"DB")
					If !cFormul=="S"
					cQuery += "CD2.CD2_CODFOR='"+cCliFor+"' AND "
					cQuery += "CD2.CD2_LOJFOR='"+cLoja+"' AND "
					EndIf
				EndIf
				If CD2->(FieldPos("CD2_FORMU")) > 0 .And. cFormul=="S"
					cQuery += "CD2.CD2_FORMU='S' AND "
				EndIf
				cQuery += "CD2.D_E_L_E_T_=' ' "
				cQuery += "ORDER BY "+SqlOrder(CD2->(IndexKey()))
	
				cQuery := ChangeQuery(cQuery)
	
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCD2)
			Else
		#ENDIF
				SMSeek(xFilial("CD2")+cTpOper+cSerie+cNumNF+IIf(!(cTpOper=="S".OR.cFormul=="S"),cCliFor+cLoja,""))
		#IFDEF TOP
			EndIf
		#ENDIF
		While (!Eof() .AND.;
			(cAliasCD2)->CD2_FILIAL == xFilial("CD2") .AND.;
			(cAliasCD2)->CD2_TPMOV  == cTpOper	.AND.;
			(cAliasCD2)->CD2_DOC    == cNumNF  .AND.;
			(cAliasCD2)->CD2_SERIE  == cSerie  .AND.;
			IIf(cTpOper=="S" .OR. (cTpOper=="E" .AND. aNfCab[NF_TIPONF]$"DB") .OR. cFormul=="S",.T.,(cAliasCD2)->CD2_CODFOR == cCliFor .AND. (cAliasCD2)->CD2_LOJFOR == cLoja))			 	

			If lQuery
				CD2->(dbGoto((cAliasCD2)->CD2RECNO))
			EndIf
			
			RecLock("CD2")
			dbdelete()
			MsUnLock()
			
			dbSelectArea(cAliasCD2)
			dbSkip()
		EnddO
		If lQuery
			dbSelectArea(cAliasCD2)
			dbCloseArea()
			dbSelectArea("CD2")
		EndIf
	EndIf
EndCase

RestArea(aAreaSF1)
RestArea(aAreaSF2)
RestArea(aArea)
Return(.T.)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaFisSXRef³ Autor ³ Eduardo Riera         ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de avalicao das referencias existentes para um deter- ³±±
±±³          ³minada tabela no dicionario de dados                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Tabela do Dicionario de dados                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: Array com as referencias da funcao fiscal             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo verificar e retornar as referen³±±
±±³          ³cias da funcao fiscal com base no dicionario de dados, para  ³±±
±±³          ³recuperar os valores da funcao fiscal                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisSXRef(cAlias)

Local aArea    := GetArea()
Local aRefer   := {}
Local cRefer   := ""
Local cValid   := ""
Local nxZ      := 0

dbSelectArea(cAlias)
For nxZ :=1 TO Fcount()
	
	cCampo := FieldName(nxZ)	      
	cValid := AllTrim(UPPER(FieldFunction(FieldDic(cCampo,SD_FVALID,cAlias),VM_INSERT)))
	If !Empty(cValid)
		cRefer := MaFisGetRF(cValid)[1]
		If !Empty(cRefer)
			AADD( aRefer , { AllTrim(cCampo),cRefer } )
		EndIf
	EndIf
			
Next

RestArea(aArea)
Return(aRefer)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaFisGetRf³ Autor ³ Eduardo Riera         ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de avalicao das referencias existentes em uma         ³±±
±±³          ³expressao string.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Expressao contendo as referencias.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: Array com a seguinte estrutura                        ³±±
±±³          ³       [1] Codigo da Referencia                              ³±±
±±³          ³       [2] Nome do programa vinculado a referencia           ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo verificar e retornar as referen³±±
±±³          ³cias da funcao fiscal com base numa expressao string.        ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisGetRF(cValid)

Local nPRefer := 0
Local cRefer  := ""
Local cProg   := ""

cValid	:= Upper(StrTran(cValid," ",""))

Do Case
Case ( "MAFISREF"$cValid )
	nPRefer := AT('MAFISREF("',cValid) + 10
	cValid  := SubStr(cValid,nPRefer)
	cRefer  := SubStr(cValid,1,AT(',',cValid)-2)
	cValid  := SubStr(cValid,AT(',',cValid)+1)
	cProg   := SubStr(cValid,2,AT(',',cValid)-3)
Case ( "MAFISGET"$cValid )
	nPRefer := AT('MAFISGET("',cValid) + 10
	cValid  := SubStr(cValid,nPRefer)
	cRefer  := SubStr(cValid,1,AT(')',cValid)-2)
EndCase
Return({cRefer,cProg})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MaFisEnd ³ Autor ³ Edson Maricate        ³ Data ³10.01.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Finaliza o uso das funcoes Fiscais.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1: Indica se deve reinicializar o codeblock da funcao  ³±±
±±³          ³        MaFisRodape ( bFisRefresh )                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisEnd(lRodape)

DEFAULT lRodape := .T.
aNfCab	:= Nil
aNfItem	:= Nil
aItemDec:= Nil
aSaveDec:= Nil
aAuxOri	:= Nil
aTes    := Array(TS_LEN)//Alterado por Daniel Matos
FWFreeObj(aDefCache)

bLivroRefresh := Nil
If lRodape
	bFisRefresh := Nil
EndIf
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaRateio  ³ Autor ³Edson Maricate         ³ Data ³20.12.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de rateio das despesas acessorias.                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Nome da Referencia da despesas acessoria              ³±±
±±³          ³ExpN2: Valor atual da despesa acessoria                      ³±±
±±³          ³ExpN3: Novo valor da despesa acessoria                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo efetuar o rateio das despesas  ³±±
±±³          ³acessorias sobre todos os itens da nota fiscal, exceto os    ³±±
±±³          ³que possuirem a referencia ISS.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaRateio(cReferencia,nAnterior,nAtual)

Local nX		 := 0
Local nDiferenca := 0
Local nY		 := 0
Local nSoma 	 := 0
Local aPosCpo	 := MaFisScan(cReferencia)
Local cTpRatDesp := Substr(MV_RATDESP,AT("DESP=",MV_RATDESP)+5,1)
Local cTpRatFrete:= Substr(MV_RATDESP,AT("FR=",MV_RATDESP)+3,1)
Local cTpRatSeg	 := "1" //Substr(MV_RATDESP,AT("SEG=",MV_RATDESP)+4,1) Não utilizado
Local nDec       := 2


If nAnterior > 0
	nDiferenca := (nAtual-nAnterior) / nAnterior
	For nX	:= 1 to Len(aNfItem)
	
	
		If !aNfItem[nX][IT_DELETED] .And. ;
			("FRETE"$cReferencia .OR. "SEGURO"$cReferencia .OR. "DESPESA"$cReferencia .OR. "OUTDESP"$cReferencia .OR. "VLR_FRT"$cReferencia .OR. "DESNTRB"$cReferencia .OR."TARA"$cReferencia  .OR. "DESCONTO"$cReferencia) .And.;
			( (aTes[TS_DUPLIC] == "S".and. aNfItem[nX][IT_BASEDUP]>0 .Or. aNfCab[NF_TIPONF]=='D') .Or. aTes [TS_DUPLIC] == "N")
			nY := nX
			If ValType(aPosCpo) == "A"
				aNfItem[nX][aPosCpo[1]][aPosCpo[2]]	:= NoRound((1+nDiferenca)*aNfItem[nX][aPosCpo[1]][aPosCpo[2]],2)
				nSoma += aNfItem[nX][aPosCpo[1]][aPosCpo[2]]
			Else
				aNfItem[nX][Val(aPosCpo)] := NoRound((1+nDiferenca)*aNfItem[nX][Val(aPosCpo)],nDec)
				nSoma += aNfItem[nX][Val(aPosCpo)]
			EndIf
		EndIf
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a correcao da dizima no primeiro item.          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nY <> 0
		If ValType(aPosCpo) == "A"
			aNfItem[nY][aPosCpo[1]][aPosCpo[2]] += nAtual-nSoma
		Else
			aNfItem[nY][Val(aPosCpo)] += nAtual-nSoma
		EndIf
	EndIf
Else
	For nX	:= 1 to Len(aNfItem)
		If !aNfItem[nX][IT_DELETED]  .And. ;
			("FRETE"$cReferencia .OR."FRETE"$cReferencia .OR. "SEGURO"$cReferencia .OR. "DESPESA"$cReferencia .OR. "VLR_FRT"$cReferencia .OR. "DESNTRB"$cReferencia .OR."TARA"$cReferencia .OR. "DESCONTO"$cReferencia .OR. "OUTDESP"$cReferencia)

			nY := nX
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua o rateio do valor informado nos itens da NF     ³
			//³ O rateio das despesas ( frete/seguro/despesas ) podera ³
			//³ ser efetuado por valor ou peso, de acordo com a config.³
			//³ do parametro MV_RATDESP.                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aNfCab[NF_PESO]<>0.And.((cReferencia=="IT_FRETE".And.cTpRatFrete=="2").Or.;
					(cReferencia=="IT_DESPESA".And.cTpRatDesp=="2").Or.;
					(cReferencia=="IT_OUTDESP".And.cTpRatDesp=="2").Or.;
					(cReferencia=="IT_SEGURO".And.cTpRatSeg=="2"))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Rateio por Peso.    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ValType(aPosCpo) == "A"
					aNfItem[nX][aPosCpo[1]][aPosCpo[2]]	+= NoRound((nAtual-nAnterior)*(aNfItem[nX][IT_PESO]/aNfCab[NF_PESO]),2)
					nSoma += aNfItem[nX][aPosCpo[1]][aPosCpo[2]]
				Else
					aNfItem[nX][Val(aPosCpo)] += NoRound((nAtual-nAnterior)*(aNfItem[nX][IT_PESO]/aNfCab[NF_PESO]),2)
					nSoma += aNfItem[nX][Val(aPosCpo)]
				EndIf
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Rateio por Valor.   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ValType(aPosCpo) == "A"
					aNfItem[nX][aPosCpo[1]][aPosCpo[2]]	+= NoRound((nAtual-nAnterior)*(aNfItem[nX][IT_VALMERC]/(aNfCab[NF_VALMERC]+aNfCab[NF_VNAGREG])),2)
					nSoma += aNfItem[nX][aPosCpo[1]][aPosCpo[2]]
				Else
					aNfItem[nX][Val(aPosCpo)] += NoRound((nAtual-nAnterior)*(aNfItem[nX][IT_VALMERC]/(aNfCab[NF_VALMERC]+aNfCab[NF_VNAGREG])),2)
					nSoma += aNfItem[nX][Val(aPosCpo)]
				EndIf
			EndIf
		EndIf
	Next

	//³ Efetua a correcao da dizima no primeiro item.          ³
	If nY <> 0
		If ValType(aPosCpo) == "A"
			If aNfItem[nY][aPosCpo[1]][aPosCpo[2]] + ( nAtual-nSoma ) >= 0
				aNfItem[nY][aPosCpo[1]][aPosCpo[2]] += nAtual-nSoma
            Else
                For nY :=1 to Len(aNfItem)
					If aNfItem[nY][aPosCpo[1]][aPosCpo[2]] + ( nAtual-nSoma ) >= 0
 						aNfItem[nY][aPosCpo[1]][aPosCpo[2]] += nAtual-nSoma
                        Exit
                    EndIf
                Next nY
            EndIf
		Else
            If aNfItem[nY][Val(aPosCpo)] + ( nAtual-nSoma ) >= 0 
				aNfItem[nY][Val(aPosCpo)] += nAtual-nSoma
            Else
                For nY :=1 to Len(aNfItem)
                	If aNfItem[nY][Val(aPosCpo)] + ( nAtual-nSoma ) >= 0 
						aNfItem[nY][Val(aPosCpo)] += nAtual-nSoma
                        Exit
                    EndIf
                Next nY
            EndIf
		EndIf
	EndIf

EndIf
Return

/*/{Protheus.doc} TemDup
Função que verifica se alguma tes gera duplicata

@aNfItem: Vetor com os itens do pedido
@author Helena Ayumi Amano
@since 29.10.2014
@version 1.00 

/*/
Static Function TemDup(aNfItem)
Local nX   := 0
Local lRet := .F.

For nX := 1 To Len(aNfItem)
	dbSelectArea("SF4")
	DbSetOrder(1) // F4_FILIAL+F4_COD
	SMSeek(xFilial("SF4")+aNfItem[nx][IT_TES])
	If SF4->F4_DUPLIC == "1"	
		lRet := .T.	
		Exit	
	EndIf
Next nX

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaFisBrwLF³ Autor ³Edson Maricate         ³ Data ³13.12.1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Browse demonstrativo dos livros fiscais                      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto ListBox a ser montado                          ³±±
±±³          ³ExpA2: Array com as coordenadas do Objeto                    ³±±
±±³          ³ExpL3: Flag de edicao do livro                               ³±±
±±³          ³       .F. - Editavel                                        ³±±
±±³          ³       .T. - Nao Editavel                                    ³±±
±±³          ³ExpA4: Array contendo os registros do Livro Fiscal           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo criar o objeto de exibicao dos ³±±
±±³          ³livros fiscais                                               ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisBrwLivro(oWnd,aPosWnd,lVisual,aRecSF3)

Local aArea		:= GetArea()
Local aAreaSX3	:= SX3->(GetArea())
Local aItensLF	:= {}
Local aHeadLF	:= {}
Local aTamHead	:= {}
Local nX        := 0
Local nY        := 0
Local oLivro
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os campos fixos do Livro Fiscal                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aBrwLF == Nil
	aBrwLF	:= MaFisHdLF()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o cabecalho com os titulos do SF3.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX	:= 1 To Len(aBrwLF)
	aadd(aHeadLF,aBrwLF[nX][4])
	If aBrwLF[nX][5] > Len(aBrwLF[nX][4])
		aadd(aTamHead,aBrwLF[nX][5]*3)
	Else
		aadd(aTamHead,Len(aBrwLF[nX][4])*3)
	EndIf
Next nX
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os itens de visualizacao da ListBox.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
Case !Empty(aNFCab)
	aItensLF := aClone(aNFCab[NF_LIVRO])
Case !Empty(aRecSF3)
	For nX	:= 1 To Len(aRecSF3)
		dbSelectArea("SF3")
		dbGoto(aRecSF3[nX])
		aadd(aItensLF,Array(Len(aBrwLF)))
		For nY := 1 to Len(aBrwLF)
			aItensLF[nX][nY] := &(aBrwLF[nY][1])
		Next nY
	Next nX
OtherWise
	aadd(aItensLF,Array(Len(aBrwLF)))
	For nX	:= 1 To Len(aBrwLF)
		aItensLF[1][nX] := aBrwLF[nX][2]
	Next nX
EndCase
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o CodeBlock  bLivroRefresh para executar o Refresh do Objeto.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bLivroRefresh   := {|| MaFisLFNew(oLivro)}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o objeto listbox com os dados                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oLivro := TWBrowse():New( aPosWnd[1],aPosWnd[2],aPosWnd[3],aPosWnd[4],,aHeadLF,aTamHead,oWnd,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
oLivro:SetArray(aItensLF)
If Len(aItensLF) > 0
	oLivro:bLine 		:= {||MaFisLFLine(oLivro,aItensLF)}
EndIf
oLivro:lAutoEdit	:= !lVisual

RestArea(aAreaSX3)
RestArea(aArea)

Return ( oLivro )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaFisLFLin³ Autor ³Edson Maricate         ³ Data ³13.12.1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Browse demonstrativo dos livros fiscais                      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto ListBox do Livro Fiscal                        ³±±
±±³          ³ExpA2: Array com os itens do listbox                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: Array com a linha do demonstrativo fiscal             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo preparar a montagem da linha a ³±±
±±³          ³ser exibida no browse do demonstrativo fiscal                ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisLFLine(oLivro,aItensLF)

Local aLinha := aItensLF[oLivro:nAt]
Local aFixos := MatXAFixos()
Local nX     := 0
Local nY     := 0
Local nMax   := Len(aFixos)

For nX := 1 To nMax
	nY := aScan(aBrwLF,{|x| x[1]==aFixos[nX][1]})
	If nY <> 0 .And. ValType(aLinha[nY]) == "N"	
		aLinha[nY]:= TransForm(NoRound(aLinha[nY],2),aBrwLF[nY][3])
	EndIf
Next nX

Return( aLinha )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaFisLFNew³ Autor ³Edson Maricate         ³ Data ³13.12.1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Browse demonstrativo dos livros fiscais                      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto ListBox dos livros fiscais                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo atualizar o array com o demons ³±±
±±³          ³trativo fiscal.                                              ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisLFNew(oLivro)

Local aTemp      := {}
Local aFixos     := MatXAFixos()
Local aLinha     := {}
Local nMaxBrw    := Len(aBrwLF)
Local nX         := 0
Local nY         := 0
Local nZ         := 0
Local nMax1      := 0
Local nMax2      := 0

If Empty(aNFCab)
	aadd(aLinha,Array(nMaxBrw))
	For nX  := 1 To nMaxBrw
		aLinha[1][nX] := aBrwLF[nX][2]
	Next nX
Else
	aTemp	:= aClone(aNFCab[NF_LIVRO])
	nMax1 := Len(aTemp)
	For nX := 1 To nMax1
		nMax2 := Min(Len(aTemp[nX]),Len(aFixos))
		aadd(aLinha,Array(nMaxBrw))
		For nY := 1 To nMax2
			nZ := aScan(aBrwLF,{|x| x[1]==aFixos[nY][1]})
			If nZ <> 0
				aLinha[nX][nZ]:= aTemp[nX][nY]
			EndIf
		Next nY
	Next nX
EndIf

oLivro:SetArray(aLinha)
oLivro:bLine := {|| MaFisLFLine(oLivro,aLinha) }
oLivro:Refresh()

Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaFisHdLF ³ Autor ³Edson Maricate         ³ Data ³13.12.1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Demonstrativo dos Livros Fiscais                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: Array com a seguinte estrutura:                       ³±±
±±³          ³       [1] Nome do Campo da tabela de livros fiscais         ³±±
±±³          ³       [2] Inicializador padrao do campo                     ³±±
±±³          ³       [3] Picture do campo                                  ³±±
±±³          ³       [4] Titulo do campo                                   ³±±
±±³          ³       [5] Tamanho do campo                                  ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo atualizar o array com a estrutu³±±
±±³          ³ra do SF3 necessaria para o calculo dos livros fiscais       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisHdLF()

Local aArea     := GetArea()
Local aAreaSX3  := SX3->(GetArea())
Local aFixos	:= MatXAFixos()
Local aRetorno  := {}
Local nX        := 0

DbSelectArea("SX3")
DbSetOrder(2)
For nX := 1 To Len(aFixos)
	If SX3->(SMSeek(aFixos[nX][1]))
//		If  X3USO(SX3->X3_USADO)
			aadd(aRetorno,{aFixos[nX][1],CriaVar("SF3",aFixos[nX][1]),PesqPict("SF3",aFixos[nX][1]),X3Titulo(),SX3->X3_TAMANHO})
//		EndIf
	EndIf
Next nX

RestArea(aAreaSX3)
RestArea(aArea)
Return (aRetorno)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaFisRatRe³ Autor ³Edson Maricate         ³ Data ³20.12.1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rateio do resumo de impostos                                 ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Nome da Referencia do imposto                         ³±±
±±³          ³ExpN2: Valor anterior da referencia                          ³±±
±±³          ³ExpN3: Valor atual da referencia                             ³±±
±±³          ³ExpN4: Aliquota da referencia alterada                       ³±±
±±³          ³ExpN5: Nome da Referencia Aliquota para este imposto         ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo distribuir o valor da referenci³±±
±±³          ³a alterada, entre os itens de mesma referencia.              ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisRatRes(cReferencia,nAnterior,nAtual,nAliquota,cCpoAliq)

Local nX        := 0
Local nDiferenca:= 0
Local nTotAcum	:= 0
Local nAuxItem	:= 0
Local lAuxItem	:= .T.
Local aPosCpo 	:= MaFisScan(cReferencia)
Local nCpoAliq	:= MaFisScan(cCpoAliq)
Local nAliqItem	:= 0

If nAnterior > 0
	nDiferenca := (nAtual-nAnterior) / nAnterior
	For nX	:= 1 to Len(aNfItem)
		If !aNfItem[nX][IT_DELETED]
			If ValType(nCpoAliq) == "A"
				nAliqItem := aNfItem[nX][nCpoAliq[1]][nCpoAliq[2]]
			Else
				nAliqItem := aNfItem[nX][Val(nCpoAliq)]
			EndIf
			If nAliqItem == nAliquota
				If lAuxItem
					nAuxItem	:= nX
					lAuxItem	:= .F.
				EndIf
				If ValType(aPosCpo) == "A"
					nTotAcum += aNfItem[nX][aPosCpo[1]][aPosCpo[2]]	:= (1+nDiferenca)*aNfItem[nX][aPosCpo[1]][aPosCpo[2]]
				Else
					nTotAcum += aNfItem[nX][Val(aPosCpo)] := (1+nDiferenca)*aNfItem[nX][Val(aPosCpo)]
				EndIf
			EndIf
		EndIf
	Next nX
	If !lAuxItem
		If ValType(aPosCpo) == "A"
			aNfItem[nAuxItem][aPosCpo[1]][aPosCpo[2]] += (nAtual-nTotAcum)
		Else
			aNfItem[nAuxItem][Val(aPosCpo)] += (nAtual-nTotAcum)
		EndIf
	EndIf
Else
	For nX	:= 1 to Len(aNfItem)
		If ValType(nCpoAliq) == "A"
			nAliqItem := aNfItem[nX][nCpoAliq[1]][nCpoAliq[2]]
		Else
			nAliqItem := aNfItem[nX][Val(nCpoAliq)]
		EndIf
		If !aNfItem[nX][IT_DELETED] .And. nAliqItem == nAliquota
			If ValType(aPosCpo) == "A"
				aNfItem[nX][aPosCpo[1]][aPosCpo[2]]	:= nAtual*(aNfItem[nX][IT_VALMERC]/(aNfCab[NF_VALMERC]+aNfCab[NF_VNAGREG]))
			Else
				aNfItem[nX][Val(aPosCpo)] := nAtual*(aNfItem[nX][IT_VALMERC]/(aNfCab[NF_VALMERC]+aNfCab[NF_VNAGREG]))
			EndIf
		EndIf
	Next nX
EndIf
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisImpIV³ Autor ³                        ³ Data ³06.09.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o calculo dos Impostos Variaveis                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero do Imposto ( 1 a 6 )                           ³±±
±±³          ³ExpN2: Item a ser calculado                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaFisImpIV(nItem)
Local nImpAte
Local nX
Local nY
Local nG
Local nAliq,nImposto,nBase,cNumImp,nPosImp,nImpAnt
Local aImpsTotAnt	:=	{}
Local aImpsTot	:=	{}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula os impostos por total e por item                               ³
//³Os impóstos por item devem ser calculados antes dos impostos           ³
//³por total na seguinte sequencia :                                      ³
//³BASE IMPOSTO ITEM                                                      ³
//³ALIQUOTA IMPOSTO ITEM                                                  ³
//³VALOR IMPOSTO ITEM                                                     ³
//³                                                                       ³
//³E os impostos por total devem ser calculados na sequencia :            ³
//³BASE IMPOSTO TOTAL (Todos os itens ate o atual)                        ³
//³ALIQUOTA IMPOSTO TOTAL (Todos os itens ate o atual)                    ³
//³VALOR IMPOSTO TOTAL (Todos os itens ate o atual)                       ³
//³                                                                       ³
//³Isto e porque os impostos por total geralmente sao definidos em base a ³
//³valor minimo de base para poder calcular                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nImpAte:=Len(aTes[TS_SFC])
For nX:=1 to NMAXIV
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificar se com o tes anterior foi calculado algum imposto por total³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aNfItem[nItem][IT_DESCIV][nX][3] == "T"
		Aadd(aImpsTotAnt,{nX,aNfItem[nItem][IT_DESCIV][nX],aNFItem[nItem][IT_ALIQIMP][nX]})   	
	Endif
	aNFItem[nItem][IT_BASEIMP][nX]	:=	0
	aNfItem[nItem][IT_DESCIV][nX]		:=	{"","",""}
	aNFItem[nItem][IT_VALIMP][nX]		:=	0
	aNFItem[nItem][IT_ALIQIMP][nX]	:=	0
Next
For nX := 1 To nImpAte
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificar que impostos por total deverao ser calculados com este TES ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	aTes[TS_SFC][nX][SFC_CALCULO] == "T"
		Aadd(aImpsTot,nX)   	
		nPosAtu	:=	Ascan(aImpsTotAnt,{|x| x[1]==NumCpoImpVar(aTes[TS_SFC][nX][SFB_CPOIMP]) })
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Eliminar do array com o impostos por total calculados com o TES ante-³
		//³rior, se com o novo TES tambem deve ser calculado o imposto.         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPosAtu >0
			aDel(aImpsTotAnt,nPosAtu)
			Asize(aImpsTotAnt,Len(aImpsTotAnt)-1)
		Endif	
	Endif
Next nX
If nImpAte>0
	For nX:=1 to nImpAte
		MaFisBSIV(nX,nItem)		// Executa o calculo da Base dos IVs
		MaFisAliqIV(nX,nItem)	// Executa o calculo da Aliquota dos IVs
		If Ascan(aImpsTot,nX) == 0		
		   MaFisVLIV(nX,nItem)		// Executa o calculo do Valor dos IVs
		EndIf   
	Next
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a base de impostos por total que nao sao    ³
//³mais calculados e menor que o minimo, se for, zera o    ³
//³valor do imposto no total e rateia.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX:=1 To Len(aImpsTotAnt)
	cNumImp	:=	NumCpoImpVar(aImpsTotAnt[nX][1],1)
	If MaFisRet(,'NF_BASEIV'+cNumImp) < MaFisRet(,'NF_MINIV'+cNumImp)
		nImposto	:= 0
		nBase		:=	0
	Else
		nImposto	:=	MaFisRet(,'NF_VALIV'	+cNumImp)
		nBase		:=	MaFisRet(,'NF_BASEIV'+cNumImp)
	Endif		
	nAliq		:=	aImpsTotAnt[nX][3]
	aDesc		:=	aClone(aImpsTotAnt[nX][2])
	If nBase >0
		//Garantir que o imposto exista no array de impostos
		If  (nPosImp	:=	aScan(aNfCab[NF_IMPOSTOS],{|x| x[IMP_COD] ==aDesc[1] .And.	x[IMP_ALIQ]==nAliq })) == 0
			MaFisResumo(0,nAliq,0,aDesc[1],aDesc[2],"IV"+cNumImp,,,.T.)
			nPosImp	:=	aScan(aNfCab[NF_IMPOSTOS],{|x| x[IMP_COD] ==aDesc[1] .And.	x[IMP_ALIQ]==nAliq })
		Endif
		MaFisAlt('IMP_BASEIV'+cNumImp,nBase		,nPosImp,.T.,nItem)
	Endif
	//Garantir que o imposto exista no array de impostos
	If  (nPosImp	:=	aScan(aNfCab[NF_IMPOSTOS],{|x| x[IMP_COD] ==aDesc[1] .And.	x[IMP_ALIQ]==nAliq })) == 0
		MaFisResumo(0,nAliq,0,aDesc[1],aDesc[2],"IV"+cNumImp,,,.T.)
		nPosImp	:=	aScan(aNfCab[NF_IMPOSTOS],{|x| x[IMP_COD] ==aDesc[1] .And.	x[IMP_ALIQ]==nAliq })
	Endif
	MaFisAlt('IMP_VALIV'+cNumImp,nImposto,nPosImp,,nItem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura o TES utilizado no calculo de impostos quando ³
	//³ quando houve calculo de impostos por total, dado que   ³
	//³ foram recalculados os valores para todos os itens.     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MaFisTes(aNfItem[nItem][IT_TES],aNfItem[nItem][IT_RECNOSF4],nItem)
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calculo os impostos por total e rateia em todos os itens³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX:= 1 To Len(aImpsTot)
	cNumImp	:=	aTes[TS_SFC][aImpsTot[nX]][SFB_CPOIMP]
	nImpAnt 	:=	MaFisRet(nItem,'IT_VALIV'	+cNumImp)
	MaFisVLIV(aImpsTot[nX],nItem)			// Executa o calculo do valor dos IVs dos impostos.
	nImposto	:=	MaFisRet(nItem,'IT_VALIV'	+cNumImp)

	If Round(nImposto,3) > 0 .Or. (nImpAnt > 0 .And. Round(nImposto,3) == 0)
		nAliq		:=	MaFisRet(nItem,'IT_ALIQIV'	+cNumImp)
		nBase		:=	MaFisRet(nItem,'IT_BASEIV'	+cNumImp)	+	MaFisRet(,'NF_BASEIV'+cNumImp)
		aDesc		:=	aNfItem[nItem][IT_DESCIV][Val(cNumImp)]
		//Garantir que o imposto exista no array de impostos
		If  (nPosImp	:=	aScan(aNfCab[NF_IMPOSTOS],{|x| x[IMP_COD] ==aDesc[1] .And.	x[IMP_ALIQ]==nAliq })) == 0
			MaFisResumo(0,nAliq,0,aDesc[1],aDesc[2],"IV"+cNumImp,,,.T.)
			nPosImp	:=	aScan(aNfCab[NF_IMPOSTOS],{|x| x[IMP_COD] ==aDesc[1] .And.	x[IMP_ALIQ]==nAliq })
		Endif
		MaFisAlt('IMP_BASEIV'+cNumImp,nBase		,nPosImp,.T.,nItem)
		//Garantir que o imposto exista no array de impostos
		If  (nPosImp	:=	aScan(aNfCab[NF_IMPOSTOS],{|x| x[IMP_COD] ==aDesc[1] .And.	x[IMP_ALIQ]==nAliq })) == 0
			MaFisResumo(0,nAliq,0,aDesc[1],aDesc[2],"IV"+cNumImp,,,.T.)
			nPosImp	:=	aScan(aNfCab[NF_IMPOSTOS],{|x| x[IMP_COD] ==aDesc[1] .And.	x[IMP_ALIQ]==nAliq })
		Endif
		MaFisAlt('IMP_VALIV'	+cNumImp,nImposto	,nPosImp,,nItem)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Restaura o TES utilizado no calculo de impostos quando ³
		//³ quando houve calculo de impostos por total, dado que   ³
		//³ foram recalculados os valores para todos os itens.     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MaFisTes(aNfItem[nItem][IT_TES],aNfItem[nItem][IT_RECNOSF4],nItem)
	Endif
Next

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MaFisReprocess³ Autor ³ Edson Maricate    ³ Data ³20.05.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua o reprocessamento e gera o livro da Nota Fiscal.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MaFisReprocess()                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MaFisReprocess(nOpc)
Local nItem

nOpc := IIF(nOpc==Nil,1,nOpc)

Do Case
Case nOpc == 1
	If MaFisFound('NF')
		For nItem := 1 to len(aNfItem)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona os registros necessarios                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea(cAliasPROD)
			If aNfItem[nItem][IT_RECNOSB1] <> 0 .And. cAliasPROD=="SB1"
				dbGoto(aNfItem[nItem][IT_RECNOSB1])
			Else
				dbSetOrder(1)
				SMSeek(xFilial(cAliasPROD)+aNfItem[nItem][IT_PRODUTO])
			EndIf
			MaFisTes(aNfItem[nItem][IT_TES],aNfItem[nItem][IT_RECNOSF4],nItem)
			MaFisBSIPI(nItem,.T.)	// Calcula a Base de IPI Original
			MaFisBSICM(nItem,.T.)	// Calcula a Base de ICMS Original
			MaFisLF(nItem)			// Atualiza os valores do Livro Fiscal
			MaFisLF2(nItem)			// Verifica se a TES possui RdMake para complemento/geracao dos Livros
		Next
		// Chama atualização de info do cabec sem refresh em tela
		// por Daniel Matos
		MaIt3Cab()
	EndIf
Case nOpc == 2
	If MaFisFound('NF')
		For nItem := 1 to len(aNfItem)
			MaFisRecal(,nItem)
		Next
		// Chama atualização de info do cabec sem refresh em tela
		// por Daniel Matos		
		MaIt3Cab()
	EndIf
EndCase
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisCalAl ³ Autor ³ Bruno Sobieski       ³ Data ³29.08.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o calculo da Aliquota dos Impostos Variaveis        ³±±
±±³          ³Esta funcao foi criada para nao tirar a propriedade de      ³±±
±±³          ³STATIC da funcao MAFISAliqIV                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero do Imposto ( 1 a 6 )                          ³±±
±±³          ³ExpN2: Item a ser calculado                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaFisCalAl(nImposto,nItem)

MaFisAliqIV(nImposto,nItem)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NumCpoImpVar  º Leandro C.G. ³Microsiga º Data ³  14/01/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna valores de impostos referentes a um item de NF que º±±
±±º          ³ incidem no custo, Duplicata, ou Nota                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NumCpoImpVar(xCpoLiv)
Local cCpo,xRet
cCpo:="123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"
xRet:=0
If !Empty(xCpoLiv)
	If ValType(xCpoLiv)=="C"
		xRet:=At(xCpoLiv,cCpo)
	ElseIf ValType(xCpoLiv)=="N"
		If xCpoLiv>0
			xRet:=Substr(cCpo,xCpoLiv,1)
		Endif
	Endif
Endif
Return(xRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MaRetIncIV    º Leandro C.G. ³Microsiga º Data ³  14/01/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna valores de impostos referentes a um item de NF que º±±
±±º          ³ incidem no custo, Duplicata, ou Nota                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
nItem		- Numero do item da Nota Fiscal
cOpc		- 1- Custo
2- Nota
3- Duplicata		

Obs.: Considera que o arquivo de itens da Nota Fiscal ja esta posicionado no registro correto e que
as variaveis de calculo de impostos do programa MatxFis ja estao inicializadas
*/

Function MaRetIncIV(nItem,cOpc)

Local aDescImp 	:=	{}	//Descricao/Codigo de todos os impostos que incidem no item
Local aValImp	:=	{}	//Array com os valores de todos os impostos que incidem no item
Local nImposVar	:=	0	//Valor dos impostos variaveis que incidem no custo
Local aSFC		:=	{} //Array com as propriedades dos impostos do item
Local aRet 		:= {} //Array com os impostos e valores que sao somados ou subtraidos no custo
/*						[1] - Codigo do imposto
[2] - Valor positivio (quando imposto e creditado) e negativo (+/-)
*/
Local nI		:=	0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo parametros³   	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(nItem)
	Return( 0 )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca array com todos os impostos que incidem no item item³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSFC	 :=	MaFisRetSFC(nItem)
aDescImp :=	MaFisRet(nItem,"IT_DESCIV")		//Descricao/Codigo dos impostos
aValImp  :=	MaFisRet(nItem,"IT_VALIMP")		//Valor dos Impostos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Buscando valores referentes aos impostos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to Len(aSFC)
	nPosImp	:=	Ascan(aDescImp,{|x| x[1] == aSFC[nI][SFC_IMPOSTO]})
	If nPosImp > 0
		Do Case
		Case cOpc == '1'
			If aSFC[nI][SFC_CREDITA] <> '3'
				nImposVar	:=	aValImp[nPosImp] * If(aSFC[nI][SFC_CREDITA] == '1', 1 , -1)
				Aadd(aRet, {aSFC[nI][SFC_IMPOSTO], nImposVar})
			Endif
		Case cOpc == '2'	
			If aSFC[nI][SFC_INCNOTA] <> '3'
				nImposVar	+=	aValImp[nPosImp] * If(aSFC[nI][SFC_INCNOTA] == '1', 1 , -1)
			Endif
		Case cOpc == '3'
			If aSFC[nI][SFC_INCDUPL] <> '3'
				nImposVar	+=	aValImp[nPosImp] * If(aSFC[nI][SFC_INCDUPL] == '1', 1 , -1)
			Endif
		EndCase
	Endif
Next nI

Return(IIf(cOpc=="1",aRet,nImposVar))

Static Function MAFisZero()

Return 0.0001 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaFisSetLv³ Autor ³ Sergio Silveira       ³ Data ³08/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Indica que a funcao fiscal devera efetuar o calculo do livro³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function MaFisSetLv( lSet ) 

lCalcLivro := lSet 

Return( .T. ) 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |MatXAfixosºAutor  ³Daniel A.M.Moreira  º Data ³  25/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Array do Livro                                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FIRST                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MatXAfixos()

Local aFixos  := {}
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Estrutura do array aLivro utilizado p/ gerar livros fiscais   ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÂÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Elem. Array ³ Cpo Corres ³Tipo³Tam³Dec³ Finalidade   	        ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÅÄÄÄÅÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ [i][01]     ³ F3_CFO     ³ C  ³ 3 ³ 0 ³ Codigo Fiscal       	³
³ [i][02]     ³ F3_ALIQICM ³ N  ³ 3 ³ 0 ³ Aliquota de ICMS    	³	
³ [i][03]     ³ F3_VALCONT ³ N  ³14 ³ 2 ³ Valor Contabil      	³
³ [i][04]     ³ F3_BASEICM ³ N  ³14 ³ 2 ³ Base de ICMS	        ³
³ [i][05]     ³ F3_VALICM  ³ N  ³14 ³ 2 ³ ICMS Tributado      	³
³ [i][06]     ³ F3_ISENICM ³ N  ³14 ³ 2 ³ ICMS Isento	      	³
³ [i][07]     ³ F3_OUTRICM ³ N  ³14 ³ 2 ³ ICMS Outros	      	³
³ [i][08]     ³ F3_BASEIPI ³ N  ³14 ³ 2 ³ Base de IPI	      	³
³ [i][09]     ³ F3_VALIPI  ³ N  ³14 ³ 2 ³ IPI Tributado	        ³
³ [i][10]     ³ F3_ISENIPI ³ N  ³14 ³ 2 ³ IPI Isento	      	³
³ [i][11]     ³ F3_OUTRIPI ³ N  ³14 ³ 2 ³ IPI Outros	      	³
³ [i][12]     ³ F3_OBSERV  ³ C  ³30 ³ 0 ³ Observacoes	      	³
³ [i][13]     ³ F3_VALOBSE ³ N  ³14 ³ 2 ³ Obs. (Valor)	        ³
³ [i][14]     ³ F3_ICMSRET ³ N  ³14 ³ 2 ³ ICMS Retido	      	³
³ [i][15]     ³ F3_LANCAM  ³ C  ³ 6 ³ 0 ³ Numero do Lancamento	³
³ [i][16]     ³ F3_TIPO    ³ C  ³ 1 ³ 0 ³ Tipo de Lancamento  	³
³ [i][17]     ³ F3_ICMSCOMP³ N  ³14 ³ 2 ³ ICMS Complementar   	³
³ [i][18]     ³ F3_CODISS  ³ C  ³ 6 ³ 0 ³ Cod.Serv.ISS          ³ 
³ [i][19]     ³ F3_IPIOBS  ³ N  ³14 ³ 2 ³Valor Ipi(Observacao)  ³ 
³ [i][20]     ³ F3_NFLIVRO ³ C  ³ 1 ³ 0 ³ Numero do Livro       ³ 
³ [i][21]     ³ F3_ICMAUTO ³ N  ³14 ³ 2 ³ Icms frete autonomo   ³ 
³ [i][22]     ³ F3_BASERET ³ N  ³14 ³ 2 ³ Base do Icms Retido   ³ 
³ [i][23]     ³ F3_FORMUL  ³ C  ³ 1 ³ 0 ³ Flag de Form.Proprio  ³ 
³ [i][24]     ³ F3_FORMULA ³ C  ³ 3 ³ 0 ³ Formula               ³ 
³ [i][25]     ³ F3_DESPESA ³ C  ³ 3 ³ 0 ³ Despesas acessorias   ³
³ [i][26]     ³ F3_ICMSDIF ³ N  ³14 ³ 2 ³ ICMS Diferido         ³ 
³ [i][27]     ³ F3_TRFICM  ³ N  ³14 ³ 2 ³ Transf Deb Cred.	 	³ 
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÁÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
	If cPaisLoc=="BRA" 
		AADD(aFixos,{"F3_CFO",		""})
		AADD(aFixos,{"F3_ALIQICM",	0})
		AADD(aFixos,{"F3_VALCONT",	0})
		AADD(aFixos,{"F3_BASEICM",	0})
		AADD(aFixos,{"F3_VALICM",	0})
		AADD(aFixos,{"F3_ISENICM",	0})
		AADD(aFixos,{"F3_OUTRICM",	0})
		AADD(aFixos,{"F3_BASEIPI",	0})
		AADD(aFixos,{"F3_VALIPI",	0})
		AADD(aFixos,{"F3_ISENIPI",	0})
		AADD(aFixos,{"F3_OUTRIPI",	0})
		AADD(aFixos,{"F3_OBSERV",	""})
		AADD(aFixos,{"F3_VALOBSE",	0})
		AADD(aFixos,{"F3_ICMSRET",	0})
		AADD(aFixos,{"F3_LANCAM",	""})
		AADD(aFixos,{"F3_TIPO",		""})
		AADD(aFixos,{"F3_ICMSCOM",	0})
		AADD(aFixos,{"F3_CODISS",	""})
		AADD(aFixos,{"F3_IPIOBS",	0})
		AADD(aFixos,{"F3_NRLIVRO",	""})
		AADD(aFixos,{"F3_ICMAUTO",	0})
		AADD(aFixos,{"F3_BASERET",	0})
		AADD(aFixos,{"F3_FORMUL",	""})
		AADD(aFixos,{"F3_FORMULA",	""})
		AADD(aFixos,{"F3_DESPESA",	0})
		AADD(aFixos,{"F3_ICMSDIF",	0})     
		AADD(aFixos,{"F3_TRFICM",	0})
		If ( SF3->(FieldPos("F3_OBSICM"))>0 )
			AADD(aFixos,{"F3_OBSICM",0})
		Else
			AADD(aFixos,{"XXX",0})			
		EndIf		
		If ( SF3->(FieldPos("F3_OBSSOL"))>0 )
			AADD(aFixos,{"F3_OBSSOL",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf

		If ( SF3->(FieldPos("F3_SOLTRIB"))>0 )
			AADD(aFixos,{"F3_SOLTRIB",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		If ( SF3->(FieldPos("F3_CFOEXT"))>0 )
			AADD(aFixos,{"F3_CFOEXT",""})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf

		AADD(aFixos,{"F3_ISSST",""})
		
		If ( SF3->(FieldPos("F3_RECISS"))>0 )
			AADD(aFixos,{"F3_RECISS",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		If ( SF3->(FieldPos("F3_ISSSUB"))>0 )
			AADD(aFixos,{"F3_ISSSUB",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		AADD(aFixos,{"XXX",0})//Livro de ISS no ICMS
		If ( SF3->(FieldPos("F3_CREDST"))>0 )
			AADD(aFixos,{"F3_CREDST",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf		    
		If ( SF3->(FieldPos("F3_CRDEST"))>0 ) // Credito Estimulo Manaus
			AADD(aFixos,{"F3_CRDEST",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf		
		If ( SF3->(FieldPos("F3_CRDPRES"))>0 )	//Credito Presumido
			AADD(aFixos,{"F3_CRDPRES",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf		
		If ( SF3->(FieldPos("F3_SIMPLES"))>0 )	//Simples - SC
			AADD(aFixos,{"F3_SIMPLES",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf		
		If ( SF3->(FieldPos("F3_CRDTRAN"))>0 )
			AADD(aFixos,{"F3_CRDTRAN",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf		                  
		If ( SF3->(FieldPos("F3_CRDZFM"))>0 ) // Credito Presumido - Zona Franca de Manaus - Entradas Interestaduais
			AADD(aFixos,{"F3_CRDZFM",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf		
		If ( SF3->(FieldPos("F3_CNAE"))>0 ) // Codigo da Atividade Economica da Prestacao de Servicos
			AADD(aFixos,{"F3_CNAE",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		If ( SF3->(FieldPos("F3_IDENTFT"))>0 ) // Link com o SFT
			AADD(aFixos,{"F3_IDENTFT",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³COMPATIBILIZACAO DE REFERENCIAS QUE NAO SAO GRAVADAS NO SF3 MAS SIM NO SFT³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//LF_CLASFIS    //Classificacao fiscal de acordo com o F4_SITTRIB + SmProdField("ORIGEM")
		AADD(aFixos,{"XXX",""})
		//LF_CTIPI      //Codigo de Situacao tributaria do IPI
		AADD(aFixos,{"XXX",""})
		//LF_ESTOQUE    //Movimentacao fisica do estoque 
		AADD(aFixos,{"XXX",""})
		//LF_DESPIPI    //IPI sobre despesas acessorias
		AADD(aFixos,{"XXX",""})
		//LF_POSIPI     //NCM Produto
		AADD(aFixos,{"XXX",""})
		//LF_OUTRRET    //ICMS Retido escriturado coluna Outros
		AADD(aFixos,{"XXX",0})
		//LF_ISENRET    //ICMS Retido escriturado coluna Isento
		AADD(aFixos,{"XXX",0})
		//LF_ITEMORI    //Item da NF Original
		AADD(aFixos,{"XXX",""})
		If ( SF3->(FieldPos("F3_CFPS"))>0 ) // Codigo Fiscal de Prestacao de Servicos
			AADD(aFixos,{"F3_CFPS",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		//
		//Aliquota de IPI
		If (SF3->(FieldPos("F3_ALIQIPI"))>0 )
			AADD(aFixos,{"F3_ALIQIPI",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		//
		//valor Credito Presumido Substituicao Tributaria retido pelo contratante do servico de transporte - Decreto 44.147/2005 (MG)
		If (SF3->(FieldPos("F3_CRPRST"))>0 )
			AADD(aFixos,{"F3_CRPRST",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf   
		//LF_TRIBRET    // ICMS Retido escriturado coluna Tributado
		AADD(aFixos,{"XXX",0})
		//
		//Desconto Zona Franca de Manaus
		//
		If (SF3->(FieldPos("F3_DESCZFR"))>0 )
			AADD(aFixos,{"F3_DESCZFR",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		// Pis/Cofins Subst. Tributaria
		If (SF3->(FieldPos("F3_BASEPS3"))>0 )
			AADD(aFixos,{"F3_BASEPS3",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		If (SF3->(FieldPos("F3_ALIQPS3"))>0 )
			AADD(aFixos,{"F3_ALIQPS3",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf                   
		If (SF3->(FieldPos("F3_VALPS3"))>0 )
			AADD(aFixos,{"F3_VALPS3",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		If (SF3->(FieldPos("F3_BASECF3"))>0 )
			AADD(aFixos,{"F3_BASECF3",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		If (SF3->(FieldPos("F3_ALIQCF3"))>0 )
			AADD(aFixos,{"F3_ALIQCF3",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf                   
		If (SF3->(FieldPos("F3_VALCF3"))>0 )
			AADD(aFixos,{"F3_VALCF3",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		//Valor Crédito Presumido nas operações de Saída com o ICMS destacado sobre os produtos resultantes da industrialização com componentes, partes e pecas recebidos do exterior, destinados a fabricacao de produtos de informatica, eletronicos e telecomunicacoes, por estabelecimento industrial desses setores. Tratamento conforme Art. 1º do DECRETO 4.316 de 19 de Junho de 1995 (BA).
		If (SF3->(FieldPos("F3_CRPRELE"))>0 )
			AADD(aFixos,{"F3_CRPRELE",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		//Valor do abatimento na base de calculo do ISS referente ao material aplicado
		If (SF3->(FieldPos("F3_ISSMAT"))>0 )
			AADD(aFixos,{"F3_ISSMAT",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		//Valor do Fundersul - Mato Grosso do Sul
		If (SF3->(FieldPos("F3_VALFDS"))>0 )
			AADD(aFixos,{"F3_VALFDS",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		//Valor do Estorno de Credito
		If (SF3->(FieldPos("F3_ESTCRED"))>0 )
			AADD(aFixos,{"F3_ESTCRED",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		//Valor do Credito Presumido - Simples Nacional - SC
		If (SF3->(FieldPos("F3_CRPRSIM"))>0 )
			AADD(aFixos,{"F3_CRPRSIM",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
	Else //VER DANIEL
		/*
		aArea := GetArea()
		dbSelectArea("SX3")
		aSX3:=GetArea()
		dbSetOrder(1)
		MsSeek("SF3")
		While !Eof() .And. SX3->X3_ARQUIVO == "SF3"
			If X3uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
				AAdd(aFixos,{RTrim(SX3->X3_CAMPO),If(SX3->X3_TIPO="N",0,"")})
			EndIf
			dbSelectArea( "SX3" )
			dbSkip()
		EndDo
		RestArea(aSX3)
		RestArea(aArea)
		*/
	EndIf
Return(aFixos)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FisChkDt()   ³Autor ³    Marcos Simidu     ³Data³ 05/06/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Compara database com MV_DTFIS                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FisChkDt(dData,lHelp)
Local lRet:=.T.
lHelp:=(IIf(lHelp==NIL,.T.,lHelp))

If dData <= GetMV("MV_DATAFIS")
	lRet := .F.
	If lHelp
		Help("",1,"MV_DATAFIS")
	Endif
Endif

Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FRetIcmST    ³Autor ³    Rafael Almeida    ³Data³ 16/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o valor da pauta e MVA.                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FRetIcmST(cProduto,cEstado,cTipo,cSimples, cTipoNF, cUFDest, cGrpEst)
/*****************************************
* Retorna valor da pauta e MVA
*
***/ 
Local aAreaOld	:= GetArea()               
Local aAreaSB1  := SB1->( GetArea() )
Local aAreaSFZ  := SFZ->( GetArea() )
Local aIcmsSt := {0,0,0,0}     

Default cProduto	:= ""
Default cEstado		:= ""
Default cTipo		:= ""
Default cUFDest     := "  "

If !Empty(cProduto) .And. !Empty(cTipo) .And. !Empty(cSimples)
    
	dbSelectArea("SB1")
	DbSetOrder(1)
	
	If SMSeek(xFilial("SB1")+cProduto)	.and. SmProdField("ATIVO") == "1" .and. SmProdField("PICMRET") > 0
		aIcmsSt := {Mod(SmProdField("PICMRET")+100,100),0,SmProdField("PICMRET")+100,0}
	EndIf
		
	If aIcmsSt[3] == 0
		If SeekSTInfo(cProduto, cEstado, cTipo, cSimples, cTipoNF, cUFDest, cGrpEst)

			aIcmsSt := {Mod(SFZ->FZ_ALIQUF,100),SFZ->FZ_VALOR,SFZ->FZ_ALIQUF,SFZ->FZ_DESCONT}
			
		EndIf
	EndIf	
EndIf
	
RestArea(aAreaSB1)
RestArea(aAreaSFZ)
RestArea(aAreaOld)

Return aIcmsSt

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAlqIcmSt    ³Autor ³    Rafael Almeida    ³Data³ 16/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a aliquota do ICMS ST.                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FAlqIcmSt(cDestino)

Local cAlqIcmSt := GetMv("MV_ESTICM")
Default cDestino := ""

If !Empty(cDestino)
	cAlqIcmSt  := Subs(cAlqIcmSt,AT(cDestino,cAlqIcmSt)+2,2)
EndIf

Return cAlqIcmSt

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FCalPRedBc   ³Autor ³    Rafael Almeida    ³Data³ 10/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o percentual de redução da base de calculo de ICMS ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FCalPRedBc(nTotal,nBaseIcm)

Local 	nPRedBc		:= 0  
Default nTotal 		:= 0
Default nBaseIcm 	:= 0

If nTotal <> 0 .And. nBaseIcm <> 0
	nPRedBc := 100-((nBaseIcm * 100)/nTotal)
EndIf

Return nPRedBC


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³    FunRur³ Autor ³  Daniel A.M. Moreira  ³ Data ³23.10.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o array contendo os percentuais do FunRural.       ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FunRur()

Local aPFunRur  := {}
Local npRural   := MV_CONTSOC
Local nX 		:= Len(npRural)

While nx > 0
    nX:=At("/",npRural)
	AADD(aPFunRur,IIf(nX > 0,Subs(npRural,1,nX-1),npRural))
	npRural:=Subs(npRural,nX+1,Len(npRural))
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³aPFunRur[1]  == "F"³
//³aPFunRur[2]  == "L"³
//³aPFunRur[3]  == "J"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return (aPFunRur)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GetBasNFS³ Autor ³  WILSON JORGE TEDOKON ³ Data ³21.12.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preenche array com notas do mesmo período para retençao de ³±±
±±³          ³ PIS / COFINS / CSLL                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetBasNFS(cPessoa)
Local dDataIni   := CTOD("  /  /  ")
local dDataFim   := CTOD("  /  /  ")
Local nBPis      := 0
Local nBCofins   := 0
Local nBCSLL     := 0
Local nRetPCC    := GetMv("MV_TPRETPC")
Local aArea      := GetArea()
Local lServ      := .F.
Local lBPis      := .F.
Local lBCofins   := .F.
Local lBCSLL     := .F.
Local lRetIRR    := .F.
Local lRetINS    := .F.
Local lRetISS    := .F.
Local lRet       := .T.
Local cCondPgto  := ""
Local nTotRetDup := 0
Local oModel

//Local aAreaSF2 := SF2->( GetArea() )
//Local aAreaSD2 := SD2->( GetArea() )
//Local aAreaSF4 := SF4->( GetArea() )

aNFBasRet := {}

DbSelectArea("SF2")
DbSetOrder(5) // F2_FILIAL+DTOS(F2_EMISSAO)+F2_TIPO+F2_PESSOA

DbSelectArea("SD2")
DbSetOrder(1) // D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA

DbSelectArea("SF4")
DbSetOrder(1) // F4_FILIAL+F4_COD

DbSelectArea("SE1")
DbSetOrder(11) // E1_FILIAL+DTOS(E1_VENCTO)+E1_PESSOA+E1_SERIE

oModel := SmModelActive()

If (ValType(oModel) == "U" .Or. oModel:GetID() != "SM4M010")
	If nRetPCC == 1
		dDataIni   := FirstDay(dDataBase())
		dDataFim   := LastDay(dDataBase())
		
		If SF2->( SMSeek(xFilial("SF2")+LEFT(DTOS(dDataIni),6)))
	
			While 	!SF2->( Eof()) .and.  SF2->F2_FILIAL == xFilial("SF2") .and. ;
					SF2->F2_EMISSAO >= dDataIni .and.  SF2->F2_EMISSAO <= dDatabase()
				//Verifica se a pessoa do doc é a mesma ou alguma filial dela.
				If IsFilial(cPessoa,1) .and. SF2->F2_STATUS <> "2"
					If SD2->( SMSeek(xFilial("SD2")+SF2->(F2_DOC+F2_SERIE)+SF2->F2_PESSOA) )
						While !SD2->( Eof() ) .and. SD2->(D2_DOC + D2_SERIE) == SF2->(F2_DOC + F2_SERIE) .And. ; 
							xFilial("SD2") == SD2->D2_FILIAL .And. SF2->F2_PESSOA == SD2->D2_PESSOA
							nBPis    := 0
							nBCofins := 0
							nBCSLL   := 0
												
							If SF4->( SMSeek(xFilial("SF4")+SD2->D2_TES)) .and. SF4->F4_ISS == '1'
							
								If SF4->F4_PISCOF $ '1|3' .and. SF4->F4_RETPIS == '1'
									nBPis    := SD2->D2_TOTAL  
								EndIf
	
								If SF4->F4_PISCOF $ '2|3' .and. SF4->F4_RETCOF == '1'
									nBCofins := SD2->D2_TOTAL  
								EndIf
	
								
								If SF4->F4_CALCCSL == '1' .and. SF4->F4_RETCSL == '1'
									nBCSLL   := SD2->D2_TOTAL  
								EndIf
	
								If nBPis > 0 .or. nBCofins > 0 .or. nBCSLL > 0
									nPos := aScan(aNFBasRet, {|x| x[1]+x[2]+x[3] == SD2->( D2_FILIAL + D2_DOC + D2_SERIE )})
									
									If nPos == 0
										aAdd(aNFBasRet, {	SD2->D2_FILIAL, ;  //1
															SD2->D2_DOC, 	;  //2
															SD2->D2_SERIE,	;  //3
															nBPis,;            //4
															nBCofins,;         //5
															nBCSLL,;           //6
															.F.,;              //7
															SF2->F2_NFBAPCC,;  //8
															0;                 //9
															})
									Else 
										aNFBasRet[nPos][4] += nBPis
										aNFBasRet[nPos][5] += nBCofins
										aNFBasRet[nPos][6] += nBCSLL						
									EndIf
								EndIf
							EndIf
							SD2->( DbSkip())
						EndDo
					EndIf
				EndIf
				
				SF2->( DbSkip()) 		
			EndDo
		EndIf
	
	ElseIf nRetPCC == 2
	
		If !Empty(SA1->A1_COND)
			cCondPgto := SA1->A1_COND
		Else			
			If IsInCallStack("SM4M010")
				cCondPgto := SC5->C5_COND
			ElseIf IsInCallStack("SM4M030")
				cCondPgto := SF2->F2_COND
			EndIf
		EndIf
		
		lRet := !Empty(cCondPgto)
		
		If lRet
			//Considera recalculo do vencimento na faturamento do PV
			If IsInCallStack("MDadNFS") .aND. SC5->C5_REVENC == "2" 
				aVencto := aVenc := Condicao(100, cCondPgto,,SC5->C5_EMISSAO)
			Else
				aVencto := aVenc := Condicao(100, cCondPgto,,dDataBase())
			EndIf
			If Len(aVencto) > 0
				dDataIni := aVencto[1][1] 	
			Else
				dDataIni := dDataBase()
			EndIf
			
			dDataIni   := FirstDay(dDataIni)
			dDataFim   := LastDay(dDataIni)
			SF2->(DbSetOrder(1))
			If SE1->( SMSeek(xFilial("SE1")+LEFT(DTOS(dDataIni),6)))
				While 	!SE1->( Eof()) .and.  SE1->E1_FILIAL == xFilial("SE1") .and. ;
						SE1->E1_VENCTO >= dDataIni .and.  SE1->E1_VENCTO <= dDataFim
											
					If IsFilial(cPessoa,2) .And. AllTrim(SE1->E1_ORIGEM) =="SM4M030" 
						If SF2->(SMSeek(xFilial("SF2")+SE1->E1_NUM+SE1->E1_SERIE)) 						    				
							If SD2->( SMSeek(xFilial("SD2")+SF2->(F2_DOC+F2_SERIE)) )
								While !SD2->( Eof() ) .and. SD2->(D2_DOC + D2_SERIE) == SF2->(F2_DOC + F2_SERIE) .And. ;
									xFilial("SD2") == SD2->D2_FILIAL .And. SF2->F2_PESSOA == SD2->D2_PESSOA
									If SF4->( SMSeek(xFilial("SF4")+SD2->D2_TES)) .and. SF4->F4_ISS == '1'
									
										If SF4->F4_PISCOF $ '1|3' .and. SF4->F4_RETPIS == '1'
											lBPis    := .T.									
										EndIf
		
										If SF4->F4_PISCOF $ '2|3' .and. SF4->F4_RETCOF == '1'
											lBCofins := .T.  
										EndIf
										
										If SF4->F4_CALCCSL == '1' .and. SF4->F4_RETCSL == '1'
											lBCSLL   := .T.
										EndIf
										If lBPis .Or. lBCofins .Or. lBCofins
											lRetIRR := Iif (SF4->F4_RETIRR=="1",.T.,.F.)
											lRetINS := Iif (SF4->F4_RETINS=="1",.T.,.F.)
											lRetISS := Iif (SF4->F4_RETISS=="1",.T.,.F.)
											
											If lRetIRR
												nTotRetDup += SF2->F2_IRRF 
											EndIf
											If lRetINS
												nTotRetDup += SF2->F2_INSS 
											EndIf
											If lRetISS
												nTotRetDup += SF2->F2_ISS 
											EndIf
										EndIf
										
									EndIf
									SD2->( DbSkip())
								EndDo
							EndIf
	
							 // Nota que retem PCC gera um título já com dedução então eu adiciono os valores no valor original do título
							If lBPis
								If !Empty(SF2->F2_NFBAPCC)
									nBPis    := SE1->E1_VALOR + SF2->F2_VALCSLL + SF2->F2_VALPIS + SF2->F2_VALCOF+ (SE1->E1_VALOR/SF2->F2_BASEDUP)*nTotRetDup
								Else
									nBPis    := SE1->E1_VALOR + (SE1->E1_VALOR/SF2->F2_BASEDUP)*nTotRetDup
								EndIf
							EndIf
		
							If lBCofins
								If !Empty(SF2->F2_NFBAPCC)
									nBCofins    := SE1->E1_VALOR + SF2->F2_VALCSLL + SF2->F2_VALPIS + SF2->F2_VALCOF+ (SE1->E1_VALOR/SF2->F2_BASEDUP)*nTotRetDup
								Else
									nBCofins    := SE1->E1_VALOR + (SE1->E1_VALOR/SF2->F2_BASEDUP)*nTotRetDup
								EndIf
							EndIf
		
							If lBCSLL
								If !Empty(SF2->F2_NFBAPCC)
									nBCSLL   := SE1->E1_VALOR + SF2->F2_VALCSLL + SF2->F2_VALPIS + SF2->F2_VALCOF+ (SE1->E1_VALOR/SF2->F2_BASEDUP)*nTotRetDup
								Else
									nBCSLL   := SE1->E1_VALOR + (SE1->E1_VALOR/SF2->F2_BASEDUP)*nTotRetDup
								EndIf
							EndIf
							
							//Incializa variaveis utilizada no calculo da retenção do PCC
							lBPis      := .F.
							lBCofins   := .F.
							lBCSLL     := .F.
							lRetIRR    := .F.
							lRetINS    := .F.
							lRetISS    := .F.
							nTotRetDup := 0
							
							If nBPis > 0 .or. nBCofins > 0 .or. nBCSLL > 0
								nPos := aScan(aNFBasRet, {|x| x[1]+x[2]+x[3] == SD2->( D2_FILIAL + D2_DOC + D2_SERIE )})
								
								If nPos == 0
									aAdd(aNFBasRet, {	SF2->F2_FILIAL,;   //1
														SF2->F2_DOC,;      //2
														SF2->F2_SERIE,;    //3
														nBPis,;            //4
														nBCofins,;         //5
														nBCSLL,;           //6
														.F.,;              //7
														SF2->F2_NFBAPCC,;  //8
														0;                 //9
														})
								Else 
									aNFBasRet[nPos][4] += nBPis
									aNFBasRet[nPos][5] += nBCofins
									aNFBasRet[nPos][6] += nBCSLL						
								EndIf			
							EndIf
						EndIf
					EndIf
				SE1->(DbSkip())	
				EndDo
			EndIf	
		EndIf
	EndIf
EndIf
//RestArea( aAreaSF4 )
//RestArea( aAreaSD2 )
//RestArea( aAreaSF2 )
RestArea( aArea )

Return .T.

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MaRetCodISS | Autor ³  Waldir de Oliveira   ³ Data ³28.12.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ retorna o codigo de iss de um produto se o valor do iss > 0  ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

function MaRetCodISS(cProduto,nValor)
	local nArea:=0
	local cCodIss:=""
	If (nValor>0)
		nArea:=getArea()
		dbSelectArea("SB1")
		SB1->(dbSetOrder(1))
		SB1->(SMSeek(xFilial("SB1") + cProduto))
	    cCodIss := SmProdField("CODISS")
		restArea(nArea)
	EndIf
return cCodIss
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GetVRetIR³ Autor ³  WILSON JORGE TEDOKON ³ Data ³21.12.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preenche array com notas para retençao de IRRF             ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetVRetIR(cPessoa)
Local nValIR   := 0
Local nAliqIR  := GetMV("MV_ALIQIRR")
Local aArea    := GetArea()
//Local aAreaSF2 := SF2->( GetArea() )
//Local aAreaSD2 := SD2->( GetArea() )
//Local aAreaSF4 := SF4->( GetArea() )

aNFVRetIR := {}

DbSelectArea("SF2")
DbSetOrder(5) // F2_FILIAL+DTOS(F2_EMISSAO)+F2_TIPO+F2_PESSOA

DbSelectArea("SD2")
DbSetOrder(1) // D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA

DbSelectArea("SF4")
DbSetOrder(1) // F4_FILIAL+F4_COD

DbSelectArea("SB1")
DbSetOrder(1) // SmProdField("FILIAL")+SmProdField("CODIGO")

If SF2->( SMSeek(xFilial("SF2")+DTOS(dDatabase())))

	While 	!SF2->( Eof()) .and.  SF2->F2_FILIAL == xFilial("SF2") .and. SF2->F2_EMISSAO == dDatabase()
	
		If SF2->F2_PESSOA == cPessoa .and. Empty(SF2->F2_NFRETIR) .and. SF2->F2_STATUS <> "2"

			If SD2->( SMSeek(xFilial("SD2")+SF2->(F2_DOC+F2_SERIE)+cPessoa) )

				While !SD2->( Eof() ) .and. SD2->(D2_DOC + D2_SERIE) == SF2->(F2_DOC + F2_SERIE) .And.; 
					cPessoa == SD2->D2_PESSOA .And. xFilial("SD2") == SD2->D2_FILIAL 
					nValIR   := 0
										
					If SF4->( SMSeek(xFilial("SF4")+SD2->D2_TES)) .and. SF4->F4_ISS == '1'
					
						If SF4->F4_CALCIRR ==  '1' .and. SF4->F4_RETIRR == '1'
							If SB1->( SMSeek(xFilial("SB1")+SD2->D2_CODPROD))
								nAliqIR   := IIF(SmProdField("PIRRF") > 0, SmProdField("PIRRF"), nAliqIR)
								If nAliqIR > 0 
									nValIR    := (SD2->D2_TOTAL  * nAliqIR) / 100
								EndIf
							EndIf
						EndIf
	
						If nValIR > 0
							nPos := aScan(aNFVRetIR, {|x| x[1]+x[2]+x[3] == SD2->( D2_FILIAL + D2_DOC + D2_SERIE )})
							
							If nPos == 0
								aAdd(aNFVRetIR, {	SD2->D2_FILIAL, ;
													SD2->D2_DOC, 	;
													SD2->D2_SERIE,	;
													nValIR,;
													.F.,;
													SD2->D2_TOTAL;
													})
							Else 
								aNFVRetIR[nPos][4] += nValIR
							EndIf
						EndIf
					EndIf
					SD2->( DbSkip())
				EndDo

			EndIf
		EndIf
		
		SF2->( DbSkip()) 		
	EndDo
	
EndIf

//RestArea( aAreaSF4 )
//RestArea( aAreaSD2 )
//RestArea( aAreaSF2 )
RestArea( aArea )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³Funcao    ³ MaFisLF3 ³ Autor ³Eduardo Riera          ³ Data ³23.03.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza os livros fiscais para o item.                    ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MaFisLF3(nItem)

Local aImp := {"","","","","","",0,0,0,0,0,0,0,"",0}
Local nImp := 0

Local lLvrICM := .F.
Local lLvrSol := .F.

aNfItem[nItem][IT_SPED]	:= {}

If cPaisLoc == "BRA"
	If ( aTes[TS_ICM] == "N" .And. aTes[TS_LFICM]$'13' .And. aNfItem[nItem][IT_VALICM] == 0 .And. aNfItem[nItem][IT_BASEICM] == 0 )
		lLvrICM := .T.
	EndIf
	
	If ( aTes[TS_ICM] == "N" /*.And. aTes[TS_LFICMST]$'IO'*/ .And. aNfItem[nItem][IT_VALSOL] == 0 .And. aNfItem[nItem][IT_BASESOL] == 0 )
		lLvrSol := .T.
	Elseif ( aTes[TS_ICM] == "N" .And. aTes[TS_LFICM]$'Z' .And. aNfItem[nItem][IT_VALSOL] > 0 .And. aNfItem[nItem][IT_BASESOL] > 0 /*.And. aTes[TS_OBSSOL]=="5"*/)
		lLvrSol := .T.
	EndIf
EndIf

//Verifica o ICMS / ST                                                                    
If aNfItem[nItem][IT_VALSOL] > 0 .Or. aNfItem[nItem][IT_BASESOL] > 0 .Or. lLvrSol

	aadd(aNfItem[nItem][IT_SPED],aClone(aImp))
	nImp++
	aNfItem[nItem][IT_SPED][nImp][SP_ITEM]   := aNfItem[nItem][IT_ITEM]
	aNfItem[nItem][IT_SPED][nImp][SP_CODPRO] := aNfItem[nItem][IT_PRODUTO]
	aNfItem[nItem][IT_SPED][nImp][SP_IMP]    := "SOL"	
	aNfItem[nItem][IT_SPED][nImp][SP_ORIGEM] := substr(str(aNfItem[nItem][LF_CLASFIS]),1,1)	//substr(aNfItem[nItem][IT_CLASFIS],1,1)	
	aNfItem[nItem][IT_SPED][nImp][SP_CST]    := substr(str(aNfItem[nItem][LF_CLASFIS]),2,2) //substr(aNfItem[nItem][IT_CLASFIS],2,2)
	aNfItem[nItem][IT_SPED][nImp][SP_PREDBC] := aNfItem[nItem][IT_PREDST]
	aNfItem[nItem][IT_SPED][nImp][SP_BC]     := aNfItem[nItem][IT_BASESOL]
	aNfItem[nItem][IT_SPED][nImp][SP_ALIQ]   := aNfItem[nItem][IT_ALIQSOL]
	aNfItem[nItem][IT_SPED][nImp][SP_VLTRIB] := aNfItem[nItem][IT_VALSOL]
	/*
	If aNfItem[nItem][IT_PAUTST] > 0
		aNfItem[nItem][IT_SPED][nImp][SP_QTRIB]  := aNfItem[nItem][IT_QUANT]*IIF(!Empty(SuperGetMV("MV_ICMPFAT")),MaSBCampo(SubStr(SuperGetMV("MV_ICMPFAT"),4)),1)
		aNfItem[nItem][IT_SPED][nImp][SP_PAUTA]  := aNfItem[nItem][IT_PAUTST]
		If aNfItem[nItem][IT_SPED][nImp][SP_PAUTA] >= aNfItem[nItem][IT_PRCUNI]
			aNfItem[nItem][IT_SPED][nImp][SP_MODBC]  := "2"
		Else
			aNfItem[nItem][IT_SPED][nImp][SP_MODBC]  := "1"
		EndIf
	Else
	*/
		aNfItem[nItem][IT_SPED][nImp][SP_MVA]    := aNfItem[nItem][IT_MARGEM]
		aNfItem[nItem][IT_SPED][nImp][SP_MODBC]  := "0"
	// EndIf	
	aNfItem[nItem][IT_SPED][nImp][SP_COD_MN] := ""
EndIf

Return .T.


//-----------------------------------------------------------------------
/*/{Protheus.doc} MaFisSX6()
Verifica se existe os parâmetros necessários para processamento da nota para a empresa corrente.
@author Raphael Augusto
@since 15/06/2012
@version 1.0 

@param 

@return Nil
/*/
//-----------------------------------------------------------------------
Function MaFisSX6()

Local cSvAlias	:= Alias()
Local nSvOrder	:= IndexOrd()
Local aArea := GetArea()

DbSelectArea('SX6')
DbSetOrder(1)

// Caso não exista parâmetros para a empresa.
If !SMSeek( xFilial("SX6") )
	CreateSX6()
EndIf


If !Empty(cSvAlias)
	DbSelectArea(cSvAlias)
	DbSetOrder(nSvOrder)
EndIf
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³Funcao     ³RetComp     ³ Autor ³ Raphael Augusto      ³ Data ³ 11.10.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³Retorna os valores da nota fiscal de complemento de ICMS       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³cAlOri   - Defino Alias da tabela pelo tipo (se Cliente/Forn)  ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

Function RetComp(cAlOri, nRecOri)
Local aArea			:= GetArea()
Local cAlias      	:= If(cAlOri == "C","SD2","SD1")
Local cIndex      	:= ""
Local cQuery		:= ""
Local lQuery      	:= .F.   
Local lComplem		:= .F.   
Local lMvxfc    	:= .F. // MV_XFCOMP 

#IFDEF TOP
	Local nX       	:= 0
	Local aStru    	:= {}
#ELSE
	Local cChave	:= ""
#ENDIF

// Verifica o parametro lMvxfc caso esteja .F. nao ir fazer a verificacao de notas complementares de ICMS.
If !lMvxfc
	Return(lComplem)
Endif

DbSelectArea(cAlias)
(cAlias)->(DbSetOrder(1))


#IFDEF TOP
	If ( TcSrvType()!="AS/400" )
		lQuery := .T.
		If !(Alltrim(cAlOri)=="C")
			cAlias := "SD1_COMP"
			aStru  := SD1->(dbStruct())
			cQuery := "SELECT D1_FILIAL, D1_NFORI, D1_SERIORI, D1_ITEMORI, D1_TIPO, "
			cQuery +=         "D1_PICM, D1_BASEICM, D1_VALICM, D1_TES "
			cQuery += "FROM "+RetSqlName("SD1")+" SD1 "
			cQuery += "WHERE D1_FILIAL='"+xFilial("SD1")+"' AND "
			cQuery +=        "D1_PESSOA = '"+SD1->D1_PESSOA+"' AND "
			cQuery +=        "D1_NFORI='"+SD1->D1_DOC+"' AND "
			cQuery +=        "D1_SERIORI='"+SD1->D1_SERIE+"' AND "
			cQuery +=        "D1_ITEMORI='"+SD1->D1_ITEM+"' AND "
			cQuery +=        "D1_TIPO='I' AND "
			cQuery +=        "D_E_L_E_T_=' ' "
			cQuery	:= ChangeQuery(cQuery)                       			
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)   
		Else
			cAlias := "SD2_COMP"
			aStru  := SD2->(dbStruct())
			cQuery := "SELECT D2_FILIAL, D2_NFORI, D2_SERIORI, D2_ITEMORI, D2_TIPO, "
			cQuery +=         "D2_PICM, D2_BASEICM, D2_VALICM, D2_TES "
			cQuery += "FROM "+RetSqlName("SD2")+" SD2 "
			cQuery += "WHERE D2_FILIAL='"+xFilial("SD2")+"' AND "
			cQuery +=        "D2_PESSOA = '"+SD2->D2_PESSOA+"' AND "
			cQuery +=        "D2_NFORI='"+SD2->D2_DOC+"' AND "
			cQuery +=        "D2_SERIORI='"+SD2->D2_SERIE+"' AND "
			cQuery +=        "D2_ITEMORI='"+SD2->D2_ITEM+"' AND "
			cQuery +=        "D2_TIPO='I' AND "
			cQuery +=        "D_E_L_E_T_=' ' "			
			cQuery	:= ChangeQuery(cQuery)                       			
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)   
		Endif
		For nX := 1 To Len(aStru)
			If aStru[nX][2] <> "C" .And. FieldPos(aStru[nX][1])<>0
				TcSetField(cAlias,aStru[nX][1],aStru[nX][2],aStru[nX][3],aStru[nX][4])
			EndIf                                                               		
		Next nX
		dbSelectArea(cAlias)	
	Else
#ENDIF

	cIndex := CriaTrab(NIL,.F.)  
    If !(Alltrim(cAlOri)=="C")
	    cChave := "D1_FILIAL+D1_NFORI+D1_SERIORI+D1_ITEMORI+D1_TIPO"
		cQuery := "D1_FILIAL=='"+xFilial("SD1")+"' .AND. "
		cQuery += "D1_PESSOA=='"+SD1->D1_PESSOA+"' .AND. "
		cQuery += "D1_NFORI=='"+SD1->D1_DOC+"' .AND. "
		cQuery += "D1_SERIORI=='"+SD1->D1_SERIE+"' .AND. "
		cQuery += "D1_ITEMORI=='"+SD1->D1_ITEM+"' .AND. "
		cQuery += "D1_TIPO=='I' "
	Else
	    cChave := "D2_FILIAL+D2_NFORI+D2_SERIORI+D2_ITEMORI+D2_TIPO"
		cQuery := "D2_FILIAL=='"+xFilial("SD2")+"' .AND. "
		cQuery += "D2_PESSOA=='"+SD2->D2_PESSOA+"' .AND. "
		cQuery += "D2_NFORI=='"+SD2->D2_DOC+"' .AND. "
		cQuery += "D2_SERIORI=='"+SD2->D2_SERIE+"' .AND. "
		cQuery += "D2_ITEMORI=='"+SD2->D2_ITEM+"' .AND. "
		cQuery += "D2_TIPO=='I' "
	Endif
    IndRegua(cAlias,cIndex,cChave,,cQuery)
    nIndex := RetIndex(cAlias)
		
	#IFNDEF TOP
		dbSetIndex(cIndex+OrdBagExt())
	#ENDIF    

	If !(Alltrim(cAlOri)=="C")
		dbSelectArea("SD1")
    Else
		dbSelectArea("SD2")    
    Endif
    dbSetOrder(nIndex+1)
    dbSelectArea(cAlias)
   	dbGoTop()
#IFDEF TOP
	Endif                                           
#ENDIF

Do While !(cAlias)->(Eof())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se achei a nota de complemento ja       ³
	//³posso voltar para a funcao original     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lComplem := .T.	
	Exit
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exclui area de trabalho utilizada      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lQuery
	If !(Alltrim(cAlOri)=="C")
		RetIndex("SD1")	
	Else
		RetIndex("SD2")	
	Endif
	dbClearFilter()	
	Ferase(cIndex+OrdBagExt())
Else
	dbSelectArea(cAlias)
	dbCloseArea()
Endif
    
RestArea(aArea)

Return(lComplem)

//-----------------------------------------------------------------------
/*/{Protheus.doc} isFilial()
Verifica se um código de pessoa recebido em parâmetro é igual ao
do Documento de Saída posicionado ou é filial.

@author Felipe Leno
@since 29/10/2012
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function isFilial(cPessoa,nTipo)
Local lRet      := .F.
Local cRadOri   := "" //Radical do CNPJ da pessoa recebida no parâmetro
Local cRadAtu   := "" //Radical do CNPJ da pessoa posicionada
Local aArea     := GetArea()
Local aAreaA1   := SA1->(GetArea())

If nTipo == 1
	If(SF2->F2_PESSOA == cPessoa)
		lRet := .T.
	EndIf
ElseIf nTipo == 2
	If(SE1->E1_PESSOA == cPessoa)
		lRet := .T.
	EndIf
EndIf

//Verifica o radical do cnpj para definir se é filial.
If(!lRet)
	//Posiciona na pessoa recebida no parâmetro
	SA1->(DBSetOrder(1))
	SA1->(SMSeek(xFilial("SA1")+cPessoa))
	
	//Só compara radical se for cnpj
	If(SA1->A1_TPCGC=="J")	
		cRadOri := Substr(SA1->A1_CGC,1,10)
		If nTipo == 1
			SA1->(MsSeek(xFilial("SA1")+SF2->F2_PESSOA))
		ElseIf nTipo == 2
			SA1->(MsSeek(xFilial("SA1")+SE1->E1_PESSOA))
		EndIf
		cRadAtu := Substr(SA1->A1_CGC,1,10)
		
		
		If(cRadAtu == cRadOri)
			lRet := .T.
		EndIf
	EndIf
EndIf

RestArea(aAreaA1)
RestArea(aArea)

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} IsConsumo
Determina se o item atual é para consumo ou não.

@author Thiago Santos
@since 05/06/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function IsConsumo()
Local lRet       := .F.

If MV_CONSUMO == nil
	//Este parâmetro serve para definir se vai usar a regra antiga (1 - olhar para F4_CONSUMO)
	//ou 2 - Regra equivalente à do Protheus
	MV_CONSUMO := GetMV("MV_CONSUMO")
EndIf

If MV_CONSUMO == "2"
	//Regra de acordo com o Protheus
	// - CFOP's de Venda destinada a Nao Contribuinte, ainda que possua IE (X107;X108)
	// - CFOP de operacao registrada em Cupom Fiscal (X929)
	lRet := SubStr(aTes[TS_CF], 2) $ "107|108|929"
Else
	lRet := (aTes[TS_CONSUMO] == "1")
EndIf

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} DescLivre
Retorna o desconto total, sem a parcela de ZFM

@author Thiago Santos
@since 05/06/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function DescLivre(nItem)

Return Max(0, aNfItem[nItem][IT_DESCONTO] - aNfItem[nItem][IT_DESCZF])

//-----------------------------------------------------------------------
/*/{Protheus.doc} TemDescZFM
Define se, nas configurações atuais, o item possui desconto de SUFRAMA

@param lDescICMS, boolean, Indica se desconto SUFRAMA
		 deve incidir na base do ICMS para notas de devolução,
		 considerando as configurações atuais.

@author Thiago Santos
@since 05/06/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function TemDescZFM(lDescICMS)
Local lRet := .F.

Default lDescICMS := .F.

If lDescICMS .AND. (aNfCab[NF_TIPONF] == "D" .AND. aNfCab[NF_OPERNF] != "S")
	lRet := MV_DEVOLZF .and. aNfCab[NF_CLIFOR]=='C'.And.;
			aNfCab[NF_SUFRAMA] .And. !aNfCab[NF_TIPONF]$'B'.And.;
			!aNfCab[NF_LINSCR] .AND. SmProdField("IMPZFRC")$" N" .AND.;
			 aTes[TS_ISS]<>"S" .And.	MV_DESCZF .And. aNfCab[NF_TPCLIFOR] <> "1"
Else
	lRet := aNfCab[NF_CLIFOR]=='C' .And. aNfCab[NF_SUFRAMA] .And.;
			 !aNfCab[NF_TIPONF]$'BD'.And. !aNfCab[NF_LINSCR] .AND.;
			 SmProdField("IMPZFRC")$" N" .AND. aTes[TS_ISS]<>"S" .And.;
			 MV_DESCZF .And. ( aNfCab[NF_OPERNF] == "S" .And. aNfCab[NF_TPCLIFOR] <> "1" )
EndIf

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} GetSTInfo
Determina informações referentes a substituição tributária para o estado atual do item.
Esta função visa otimizar o retorno desta informação evitando pesquisas desnecessárias, de forma que,
enquanto não mudar os fatores determinantes da ST, isto é, o que define qual registro buscar na SFZ,
o retorno sempre será o último resultado obtido para o item.

@param nX Item de aNFItem

@return Determina se foi posicionado ou não no registro correto da SFZ

@author Thiago Santos
@since 05/06/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function GetSTInfo(nX)
Local cTabela    := IIF(aNfCab[NF_OPERNF] == "E", "SD2", "SD1")
Local aAreas     := GetAreas({cTabela, "SA1"})
Local lRet       := .F.
Local cSimples
Local a
Local cGrpTES

If ValType(aNFItem[nX, IT_RECORI]) == "N" .And. aNFItem[nX, IT_RECORI] > 0
	(cTabela)->(dbGoto(aNFItem[nX, IT_RECORI]))
	cGrpTES := Posicione("SF4",1,(cTabela)->(&(SubStr(cTabela, 2)+"_TES")), "F4_GRPTES")
Else
	cGrpTES := Posicione("SF4",1, aNFItem[nX, IT_TES], "F4_GRPTES")
EndIf
cSimples := Posicione("SA1", 1, aNfCab[NF_CODCLIFOR], "A1_SIMPLES")
If Empty(cSimples)
	cSimples := "2"
EndIf
lRet := SeekSTInfo(aNFItem[nX, IT_PRODUTO] ;
				, aNfCab[NF_UFORIGEM] ;
				, aNfCab[NF_OPERNF] ;
				, cSimples ;
				, aNfCab[NF_TIPONF] ;
				, aNfCab[NF_UFDEST] ;
				, cGrpTES ;
				)
RestAreas(aAreas)
Return lRet
/*/{Protheus.doc} SeekSTInfo
Função com a lógica para posicionar no registro correto de substituição tributária

@param cProduto, character, código do produto
@param cEstado, character, Estado de origem
@param cTipo, character, Tipo do movimento: E -Entrada, S - Saída
@param cSimples, character, Se o cliente é simples (S ou N)
@param cTipoNF, character, O Tipo da nota fiscal (N - Normal, D - Devolução, etc..)
@param cUFDest, character, UF de destino

@return Determina se foi posicionado ou não no registro correto da SFZ

@author Thiago Santos
@since 05/06/2013
@version 1.0 
/*/
Function SeekSTInfo(cProduto,cEstado,cTipo,cSimples, cTipoNF, cUFDest, cGrpTES)
Local lRet
Default MV_ESTADO := GetMv("MV_ESTADO")
Default cTipoNF   := "N"
//Este padrão só existe para não ter que alterar, por hora, o cálculo de preço bruto no pedido de venda
//O ideal é que não exista os padrões e que a função dê erro caso seja utilizada de maneira errada
Default cGrpTES   := "  "

If cTipoNF $ "D2" //cTipoNF será uma letra se partir do smallxfis, e um número se partir do nfesefaz
	//Se for devolução, inverter o sentido da operação para buscar a ST da venda
	cTipo := IIF(cTipo = "S", "E", "S")
	lRet := cEstado
	cEstado := cUFDest
	cUFDest := lRet
EndIf

SFZ->( dbSetOrder(1) )
lRet := SFZ->( MsSeek( xFilial("SFZ") + cProduto + cEstado + cTipo  + cSimples + cUFDest + cGrpTES ) )

If !lRet .And. (Empty(cUFDest) .Or. cUFDest == MV_ESTADO)
	lRet := SFZ->( MsSeek( xFilial("SFZ") + cProduto + cEstado + cTipo  + cSimples + IIF(Empty(cUFDest), MV_ESTADO, "  ") + cGrpTES ) )
EndIf

If !lRet .And. (Empty(cEstado) .Or. cEstado == MV_ESTADO)
	lRet := SFZ->( MsSeek( xFilial("SFZ") + cProduto + IIF(Empty(cEstado), MV_ESTADO, "  ") + cTipo  + cSimples + cUFDest + cGrpTES ) )
EndIf

Return lRet

/*/{Protheus.doc} xMaFisRef
Chama o maFisRef forçando a existência de algumas variáveis privadas necessárias

@param cReferencia, character, nome do campo a atualizar
@param cPrograma, character, Programa (geralmente "MT100")
@param uValor, undefined, Valor a atualizar
@param nLine, undefined, Número da linha (N).

@return boolean, se a atualização foi efetuada

@author Thiago Santos
@since 05/12/2013
@version 1.0 
/*/
Function xMaFisRef(cReferencia, cPrograma, uValor, nLine, cIdModel)
Local oModelAct := FwModelActive()
Local uRet

If ValType(oModelAct) == "O" .And. oModelAct:GetId() $ "SM2M030|SM2M040|SM4M010|SM4M030" 
	Private n 		
	Private aHeader
	Private aCols
	
	Default cIdModel:= ""
	
	If EMPTY(cIdModel)	
		If IsInCallStack({"SM2M030"}) .OR. (Type("lReDoAcol") == "L" .AND. lReDoAcol)
			cIdModel	:= "SC8DETAIL"
		ElseIf IsInCallStack({"SM2M040"}) .OR. (Type("lUseRest") == "L" .AND. lUseRest)
			cIdModel	:= "SD1DETAIL"
		EndIf
	EndIf
		
	If EMPTY(cIdModel)
	
		aHeader	:= oGetDados:AHEADER
		aCols 	:= oGetDados:ACOLS
		
		If	ValType(nLine) == "N"
			N	:= nLine
		Else
			N	:= oGetDados:nAt
		Endif	
	
	Else
	
		aHeader	:= oModelAct:GetModel(cIdModel):AHEADER
		aCols 	:= oModelAct:GetModel(cIdModel):ACOLS
		
		If	ValType(nLine) == "N"
			N	:= nLine
		Else
			N	:= oModelAct:GetModel(cIdModel):GetLine()
		Endif	
	
	EndIf
		
	uRet := MaFisRef(cReferencia, cPrograma, uValor)
Else
	uRet := _xMaFisRef(cReferencia, cPrograma, uValor, nLine)
EndIf

Static Function _xMaFisRef(cReferencia, cPrograma, uValor, nLine)
Private n 		:= Iif(ValType(nLine) == "N", nLine, oGetDados:nAt)
Private aHeader := oGetDados:aHeader
Private aCols := oGetDados:aCols

Return MaFisRef(cReferencia, cPrograma, uValor)

/*/{Protheus.doc} SmGetGrpTES
Retorna o grupo da TES para as característica da operação informadas

@param cTipo, character, tipo da nota
@param cTabela, character, tabela do item
@param cTES, character, TES do item
@param cPessoa, character, pessoa da nota
@param cDocori, character, documento de origem
@param cSerori, character, série de origem
@param cItemori, character, item de origem
@param cProduto, character, código do produto

@return character, grupo de tes

@author Thiago Santos
@since 29/03/2014
@version 1.0 
/*/
Function SmGetGrpTES(cTipo, cTabela, cTES, cPessoa, cDocOri, cSerOri, cItemori, cProduto)
Local aAreas := GetAreas({"SF4", "SD2"})
Local cRet

If cTipo $ "12ND" .And. !Empty(cItemOri)
	IF cTabela == "SD2"
		cTES := Posicione("SD1", 2, cProduto+cDocOri+cSerOri+cPessoa+cItemori, "D1_TES")
	Else
		cTES := Posicione("SD2", 2, cProduto+cDocOri+cSerOri+cPessoa+cItemori, "D2_TES")
	Endif
EndIf
cRet := Posicione("SF4",1, cTES, "F4_GRPTES")

RestAreas(aAreas)
Return cRet

/*/{Protheus.doc} SmModelActive
Retorna se o modelo está ativo, se ativo
@return Objeto, modelo ativo

@author Janaina Jesus
@since 17/09/2014
@version 1.0 
/*/
Static Function SmModelActive()
Local oRet:= FwModelActive()

If ValType(oRet) == "O" .And. !oRet:IsActive()
	oRet:= Nil
EndIf

Return oRet

/*/{Protheus.doc} MafisForce
Indica se deve forçar o recálculo, mesmo o valor do campo estando inalterado

@param lValue, boolean, seta se o recálculo deve ser refeito. Se não informado, apenas retornará o valor anterior sem alterar nada

@return boolean, se deve forçar o recálculo

@author thiago.santos
@since 30/10/2015
@version 1.0 
/*/
Function MafisForce(lValue)
Local lAnt := lMafisForce

If ValType(lValue) != "U"
	//Se está forçando gatilhos, limpa cache de execução padrão para executar todos os recálculos
	If lValue
		FWFreeObj(aDefCache)
	EndIf
	lMafisForce := lValue
	MaFisCanSum(lValue)
EndIf

Return lAnt

/*/{Protheus.doc} SmAliqIcmCF
Aliquota do ICMS para operações Interestaduais para não contribuinte.
- 7% nas operações onde os Estados de origem do Sul e Sudeste (exceto ES), 
destinado para os Estados do Norte, Nordeste, Centro-Oeste e Espírito Santo.
- 12% para os demais casos.

@param numerico, nItem

@return numerico, aliquotado ICMS

@author janaina.jesus
@since 06/01/2016
@version 1.0 
/*/
Function SmAliqIcmCF(nItem)
Local nAliquota   := 0

If aNFCab[NF_UFORIGEM] $ "RS|SC|PR|SP|RJ|MG" .And.; 
   aNFCab[NF_UFDEST] $ "AC|AM|RR|RO|PA|AP|TO|MA|PI|CE|RN|PB|PE|AL|SE|BA|DF|GO|MS|MT|ES"
	nAliquota := 7.00 
Else
	nAliquota := 12.00 
EndIf
Return nAliquota

/*/{Protheus.doc} EstIcmAli
Retorna aliquota interna do estado selecionado

@param cAliquotas, caracter, string contendo estados e suas respectivas aliquotas internas. Pegar do parâmetro MV_ESTICM.
@param cEstado, caracter, string contendo a sigla do estado. Caso não seja informado, o retorno da função será um array contendo todos os estados e suas aliquotas

@return retorna a aliquota do estado selecionado, ou um array com todos os estados e suas respectivas aliquotas.

@author paulo.barbosa
@since 30/05/2016
@version 1.0
/*/
Function EstIcmAli(cAliquotas, cEstado, lArray)
Local uRet
Local nX         := 0
Local cAux       := ""
Local cAliq      := ""
Local cEst       := ""
Default lArray   := Empty(cEstado)

If !lArray
	If AT(cEstado,cAliquotas) > 0
		For nX := AT(cEstado,cAliquotas)+2 to len(cAliquotas)
			cAux := Substr(cAliquotas,nx,1)
			If isNumeric(cAux) .Or. cAux == "."
				cAliq += cAux
			Else
				EXIT
			EndIf
		Next nX

		uRet := VAL(cAliq)
	Else
		uRet := 18
	EndIf
Else
	nX := 1
	uRet := {}
	While nX <= len(cAliquotas)
		cAux := Substr(cAliquotas,nx,1)
		While !isNumeric(cAux)
			cEst += cAux
			nX++
			cAux := Substr(cAliquotas,nx,1)
		EndDo
		While isNumeric(cAux) .Or. cAux == "."
			cAliq += cAux
			nX++
			cAux := Substr(cAliquotas,nx,1)
		EndDo

		Aadd(uRet, {cEst, VAL(cAliq)})
		cEst := ""
		cAliq := ""

	EndDo
EndIf

Return uRet

//Não adianta rodar o recálculo se tes, quantidade ou preço unitário estiverem em branco
Static Function _roda(nX, cField)
Local aItem := aNFItem[nX]
//Se não for nota normal, sempre deve rodar o smallxfis, para evitar cálculos errados
Local lRet := (aNFCab[NF_TIPONF] != "N") .Or. MafisForce() .Or. MaFisCanSum()

If !lRet
	lRet := !SmContains(cField, "IT_QUANT,IT_PRODUTO,IT_NFORI,IT_SERORI", ",")

	If lRet
		lRet := !Empty(aItem[IT_TES]) .And. (aItem[IT_FIRSTTES] .Or. (!Empty(aItem[IT_QUANT]) .And. !Empty(aItem[IT_PRCUNI])))
	EndIf
EndIf

Return lRet

//Função auxiliar para rodagem postergada
Static Function _posterg(nItem, cField)
Local nPos
Local aItCache
Local lRet := (GetRemoteType() == -1 ;
	.And. Empty(lpostExec) ;
	.And. aNFItem[nItem, IT_QUANT] > 0 ;
	.And. !(MafisForce() .Or. MaFisCanSum()) ;
	)

If lRet .And. (aScan(aPosTes, nItem) == 0) .And. !Empty(cField)
	If cField == "IT_TES"
		aAdd(aPosTes, nItem)
	Else
		nPos := aScan(aPosCache, {|a| a[1] == nItem})
		If nPos == 0
			aItCache := {cField}
			aAdd(aPosCache, {nItem, aItCache})
		Else
			aItCache := aPosCache[nPos, 2]
			aAdd(aItCache, cField)
		EndIf
	EndIf
EndIf

Return lRet



Static function _defined(cField, n, lDefined)
Local lRet      := .F.
Local nPos

Default n := 1

If !MafisForce() .And. !MaFisCanSum()
	Default aDefCache := {}
	If Len(aDefCache) < n
		aSize(aDefCache, n)
	EndIf
	
	Default aDefCache[n] := {}
	nPos := aScan(aDefCache[n], cField)
	lRet := (nPos > 0)
	
	If !Empty(lDefined)
		aAdd(aDefCache[n], cField)
	EndIf
EndIf

Return lRet

function MaFisCanSum(lSet)
Local lRet := lCanSum

If lSet != nil
	lCanSum := lSet
EndIf

Return lRet

Function _MAFISREF(cReferencia,cProg,xValor)

Return .T.

/*/{Protheus.doc} SmProdField
Retorna o valor de um campo de produto comutando-o com o cadastro de NCM. No caso, se o campo
esteja em branco no produto, é assumido o valor do NCM, se o campo existir no cadastro de NCM

@param cField, caracter, Nome do campo sem o prefixo "B1_"

@return undefined, valor do campo

@author thiago.santos
@since 17/11/2016
@version 1.0
/*/
Function SmProdField(cField)
Local nSelect
Local cNCM    := Alltrim(SB1->B1_NCM)
Local cIBGE   := Alltrim(_ibge())
Local lExists 
Local cSQL
Local uRet

#IFDEF TOP
If SYD->(FieldPos("YD_" + cField)) > 0// Se o campo existir na SYD
	nSelect := Select()
	dbSelectArea("SYD")
	//Isso é para evitar que o mesmo NCM fique sendo pesquisado várias vezes
	lExists := (Type("n") == "N" .And. !Empty(n) .And. !Empty(aNFItem) .And. Len(aNFItem) >= n)
	If !lExists .Or. (aNFItem[n, IT_NCMCOD] != cNCM .And. aNFItem[n, IT_NCMIBGE] != cIBGE)
		//
		If lExists
			aNFItem[n, IT_NCMCOD]  := cNCM
			aNFItem[n, IT_NCMIBGE] := cIBGE
			aNFItem[n, IT_NCMRECNO]  := 0
		EndIf
			//#IFDEF TOP
			cSQL :=	"YD_CODIGO = " + Any2DbStr(SB1->B1_NCM)
			cSQL +=	" and YD_TIPO = " + Any2DbStr(IIF(SB1->B1_TIPO $ "67", "2", "1"))
			cSQL += " and (YD_CODMUN = '' or YD_CODMUN = " + Any2DbStr(cIBGE) + ")"
			If SB1->(Empty(B1_EX_NCM) .Or. B1_EX_NCM == "01")
				cSQL +=	" and (YD_EXTIPI = '' or YD_EXTIPI = '01')"
			Else
				cSQL +=	" and YD_EXTIPI = " + Any2DbStr(SB1->B1_EX_NCM)
			EndIf
			cSQL += " ORDER BY YD_CODMUN DESC, YD_EXTIPI DESC"
			uRet := SmSQLGet("SYD", "R_E_C_N_O_", cSQL)
			/*#ELSE
			cSQL :=	"YD_CODIGO == " + Any2Str(SB1->B1_NCM)
			cSQL +=	" .and. YD_TIPO == '" + IIF(SB1->B1_TIPO $ "67", "2", "1") + "'"
			cSQL += " .and. (YD_CODMUN == '' .or. YD_CODMUN == " + Any2DbStr(cIBGE) + ")"
			If SB1->(Empty(B1_EX_NCM) .Or. B1_EX_NCM == "01")
				cSQL +=	" .and. (YD_EXTIPI == '' .or. YD_EXTIPI == '01')"
			Else
				cSQL +=	" .and. YD_EXTIPI == " + Any2DbStr(SB1->B1_EX_NCM)
			EndIf
			uRet := XSELECT #(Recno()), #(YD_CODMUN+YD_EXTIPI) ;
						FROM (TAB SYD WHERE &cSQL ORDER 1)
	
			If !Empty(uRet)
				aSort(uRet,,, {|a,b| a[2] > b[2]})
				cSQL := uRet[1, 1]
				FWFreeObj(uRet)
				uRet := cSQL
			EndIf
			#ENDIF*/
	Endif
	If !Empty(uRet)
		If lExists
			aNfitem[n, IT_NCMRECNO] := uRet
		EndIf
		If uRet != Recno()
			SYD->(dbGoto(uRet))
		EndIf
		uRet := SmField("YD_" + cField)
	Endif

	dbSelectArea(nSelect)
Endif
#ENDIF
If Empty(uRet)
	uRet := SB1->(SmField("B1_" + cField))
EndIf

Return uRet

Static _cIbge
Static function _ibge()

If _cIbge == nil
	_cIbge := FWFilManut( cFilAnt )[3,1, 16]
EndIf

Return _cIbge

Static Function _empty(cValor, cDef)
Local uRet := cValor

If Empty(uRet)
	uRet := cDef
EndIf

Return uRet

/*/{Protheus.doc} SmTSTipo
Altera o tipo do TES caso esteja sendo utilizado em uma devolução

@author paulo.barbosa
@since 14/03/2017
@version 1.0
/*/
Function SmTSTipo()
Local cRet := SF4->F4_TIPO

If aNfCab[NF_TIPONF] == "D" .And. (aNfCab[NF_OPERNF] == "E" .And. SF4->F4_COD >= "500") .Or. (aNfCab[NF_OPERNF] == "S" .And. SF4->F4_COD < "500")
	cRet := IIF(aNfCab[NF_OPERNF] == "E", "1", "2")
EndIf

Return cRet

/*/{Protheus.doc} SmTSCFOP
Altera o CFOP do TES caso esteja sendo utilizado em uma devolução

@author paulo.barbosa
@since 14/03/2017
@version 1.0
/*/
Function SmTSCFOP()
Local cRet := SF4->F4_CF

If aNfCab[NF_TIPONF] == "D" .And. (aNfCab[NF_OPERNF] == "E" .And. SF4->F4_COD >= "500") .Or. (aNfCab[NF_OPERNF] == "S" .And. SF4->F4_COD < "500")
	cRet := SF4->F4_CFDEVOL
EndIf

Return cRet

/*/{Protheus.doc} maFisPost
Postergar cálculos de linha para o vldLineData

@param cReferencia, character, nome do campo a atualizar
@param cPrograma, character, Programa (geralmente "MT100")
@param uValor, undefined, Valor a atualizar
@param nLine, undefined, Número da linha (N).

@return boolean, se a atualização foi efetuada

@author Thiago Santos
@since 05/12/2013
@version 1.0 
/*/
Function maFisPost(cIdModel, nLine)
Local lRet       := .F.

If _posterg(nLine)
	ConOut("Rodagem postergada linha " + cValToChar(nLine))
	_post(cIdModel, nLine)
	lRet := .T.
Else
	ConOut("Não tem nada postergado " + cValToChar(nLine))
EndIf

Return lRet

Static Function _post(cIdModel, nLine)
Local oModelAct := FwModelActive()
Local oItens    := oModelAct:GetModel(cIdModel)
Local nPostes   := aScan(aPosTes, nLine)
Local aItCache
Local cValid
Local nPosRef
Local cRefCols
Local nX
Default nLine := oItens:GetLine()

Private n       := nLine
Private aHeader := oItens:AHEADER
Private aCols   := oItens:aCols

lpostExec := .T.
If nPostes > 0
	MaFisRecal("IT_TES", n)
	aDel(aPosTes, nPostes)
	aSize(aPosTes, Len(aPosTes) - 1)
	nPosTes := aScan(aPosCache, {|a| a[1] == nLine})
Else
	nPosTes := aScan(aPosCache, {|a| a[1] == nLine})
	If nPosTes > 0
		aItCache := aPosCache[nPostes, 2]
		For nX := 1 To Len(aItCache)
			MaFisRecal(aItCache[nX], n)
		Next
	EndIf
EndIf
lpostExec := .F.

For nX	:= 1 to Len(aHeader)
	cValid	:= AllTrim(UPPER(aHeader[nX][6]))
	If "MAFISREF"$cValid
		nPosRef := AT('MAFISREF("',cValid) + 10
		cRefCols:=Substr(cValid,nPosRef,AT('","MT100",',cValid)-nPosRef )
		aCols[n][nX]:= MaFisRet(n,cRefCols)
	EndIf
Next
If nPosTes > 0
	aDel(aPosCache, nPosTes)
	aSize(aPosCache, Len(aPosCache) - 1)
EndIf

Return

/*/{Protheus.doc} SmFisDup
Carrega dados de duplicata e de totais do item indicado

@param nItem, integer, número do item

@author Thiago Santos
@since 06/06/2017
@version 1.0 
/*/
Function SmFisDup(nItem)
Local nX
Local cRefCols

MaFisTes(aNfItem[nItem][IT_TES])
MaFisAlt("IT_VALMERC", SmTrgTotIt(aNFItem[nItem][IT_QUANT], aNFItem[nItem][IT_PRCUNI], .T.), nItem)
MaFisVTot(nItem)

For nX	:= 1 to Len(aHeader)
	cValid	:= AllTrim(UPPER(aHeader[nX][6]))
	If 'MAFISREF("IT_VALMERC"' $ cValid .Or. 'MAFISREF("IT_BASEDUP"' $ cValid ;
		.Or. 'MAFISREF("IT_TOTRET"' $ cValid .Or. 'MAFISREF("IT_TOTTAX"' $ cValid ;
		.Or. 'MAFISREF("IT_VNAGREG"' $ cValid .Or. 'MAFISREF("IT_VNAGREG"' $ cValid ;
		.Or. 'MAFISREF("IT_BDUPMERC"' $ cValid .Or. 'MAFISREF("IT_VNAGREG"' $ cValid
		//
		nPosRef  := AT('MAFISREF("',cValid) + 10
		cRefCols := Substr(cValid,nPosRef,AT('","MT100",',cValid)-nPosRef )
		aCols[n][nX]:= MaFisRet(n,cRefCols)
	EndIf
Next

Return