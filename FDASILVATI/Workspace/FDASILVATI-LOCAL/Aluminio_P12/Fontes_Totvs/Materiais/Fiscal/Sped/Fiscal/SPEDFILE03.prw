#INCLUDE "RWMAKE.CH"  
#INCLUDE "TBICONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"

#DEFINE POSARRAY  		04 //Posicao do Array que contem as informacoes do Array do Processso em questao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define posicoes do array de impostos  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE IP_BASIPI		01
#DEFINE IP_BASPISST		02
#DEFINE IP_BASECOFST	03
#DEFINE IP_BASICMST		04
#DEFINE IP_BASICM		05
#DEFINE IP_VLRIPI		06
#DEFINE IP_VLRISS		07
#DEFINE IP_VLRCOFST		08
#DEFINE IP_VLRPISST		09
#DEFINE IP_VLRICMST		10
#DEFINE IP_VLRICM		11
#DEFINE IP_VLRIRRF		12
#DEFINE IP_VLRPIS		13
#DEFINE IP_VLRCOF		14
#DEFINE IP_BASISS		15
#DEFINE IP_ALQIPI		16
#DEFINE IP_ALQISS		17
#DEFINE IP_ALQPISST		18 
#DEFINE IP_ALQCOFST		19
#DEFINE IP_ALQICM		20



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define posicoes do array de cabecalho da NF utilizado no P.E. "MXTOTIT" ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE NF_FRETE 		01 //Valor de referencia TNF->VLRFRT
#DEFINE NF_SEGURO 		02 //Valor de referencia TNF->VLRSEG
#DEFINE NF_DESPESA 		03 //Valor de referencia TNF->VLRDESP
#DEFINE NF_DESCONTO 	04 //Valor de referencia TNF->VLRDESC
#DEFINE NF_VALMERC  	05 //Valor de referencia TNF->VLRMERC
#DEFINE NF_TOTAL   		06 //Valor de referencia TNF->VLRTOTAL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define posicoes do array de Itens da NF utilizado no P.E. "MXTOTIT"     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE DF_ITEMNF  		01  //Item da NF
#DEFINE DF_CFOP  		02  //Valor de referencia TIT->CFOP
#DEFINE DF_CLASFIS  	03  //Valor de referencia TIT->CSTICM
#DEFINE DF_DESCONTO  	04  //Valor de referencia TIT->ITVLRDESC 
#DEFINE DF_VALMERC  	05  //Valor de referencia TIT->ITVLRMERC 
#DEFINE DF_PRCUNI  		06  //Valor de referencia TIT->ITVLRUNIT 
#DEFINE DF_BASEINS  	07  //Valor de referencia TIT->ITBAPREV 
#DEFINE DF_BASEIRR  	08  //Valor de referencia TIT->ITBASEIR 
#DEFINE DF_BASEIPI  	09  //Valor de referencia TIT->ITBASEIPI 
#DEFINE DF_BASEISS  	10  //Valor de referencia TIT->ITBASEISS 
#DEFINE DF_BASEPS3  	11  //Valor de referencia TIT->ITBAPISST 
#DEFINE DF_BASEPS2  	12  //Valor de referencia TIT->ITBASEPIS 
#DEFINE DF_BASECF3  	13  //Valor de referencia TIT->ITBACOFST 
#DEFINE DF_BASECF2  	14  //Valor de referencia TIT->ITBASECOF 
#DEFINE DF_BASESOL  	15  //Valor de referencia TIT->ITBAICMST 
#DEFINE DF_BASEICM  	16  //Valor de referencia TIT->ITBASEICM 
#DEFINE DF_ALIQINS  	17  //Valor de referencia TIT->ALQPREV 
#DEFINE DF_ALIQIRR  	18  //Valor de referencia TIT->ALQIR 
#DEFINE DF_ALIQIPI  	19  //Valor de referencia TIT->ALIQIPI 
#DEFINE DF_ALIQPS3  	20  //Valor de referencia TIT->ALQPISST 
#DEFINE DF_ALIQPS2  	21  //Valor de referencia TIT->ALIQPIS 
#DEFINE DF_ALIQCF2  	22  //Valor de referencia TIT->ALIQCOF 
#DEFINE DF_ALIQCF3  	23  //Valor de referencia TIT->ALQCOFST 
#DEFINE DF_ALIQICM  	24  //Valor de referencia TIT->ALIQICM 
#DEFINE DF_ALIQISS  	25  //Valor de referencia TIT->ALIQISS 
#DEFINE DF_VALINS  		26  //Valor de referencia TIT->ITVALPREV 
#DEFINE DF_VALIRR  		27  //Valor de referencia TIT->ITVALIR 
#DEFINE DF_VALIPI  		28  //Valor de referencia TIT->ITVALIPI 
#DEFINE DF_VALISS  		29  //Valor de referencia TIT->ITVALISS 
#DEFINE DF_VALCF3  		30  //Valor de referencia TIT->ITVLCOFST 
#DEFINE DF_VALCF2  		31  //Valor de referencia TIT->ITVALCOF 
#DEFINE DF_VALPS3  		32  //Valor de referencia TIT->ITVLPISST 
#DEFINE DF_VALPS2  		33  //Valor de referencia TIT->ITVALPIS 
#DEFINE DF_VALSOL  		34  //Valor de referencia TIT->ITVLICMST 
#DEFINE DF_VALICM  		35  //Valor de referencia TIT->ITVALICM 
#DEFINE DF_TOTAL  		36  //Valor de referencia TIT->ITVLRTOT 
#DEFINE DF_CTIPI  		37  //Valor de referencia TIT->CSTIPI 
#DEFINE DF_CSTPIS  		38  //Valor de referencia TIT->CSTPIS 
#DEFINE DF_CSTCOF  		39  //Valor de referencia TIT->CSTCOF 
#DEFINE DF_TEMICM  		40  //Valor de referencia TIT->LFTEMICMTX
#DEFINE DF_CONSUMO  	41  //Valor de referencia TIT->CONSUMO
#DEFINE DF_LFICM  		42  //Valor de referencia TIT->LFICM
#DEFINE DF_REDBICM  	43  //Valor de referencia TIT->ITREDBICM
#DEFINE DF_FECP 		44  //Valor de referencia TIT->TEMFECP
#DEFINE DF_FECP_ST 		45  //Valor de referencia TIT->TEMFECPST
#DEFINE DF_VALFECP  	46  //Valor de referencia TIT->VALFECP
#DEFINE DF_VFECPST  	47  //Valor de referencia TIT->VFECPST
#DEFINE DF_PREDIC 		48  //Valor de referencia TIT->PREDIC
#DEFINE DF_CODTES 		49  //Valor de referencia TIT->TES
#DEFINE DF_LFOUTRICM  	50  //Valor de referencia TIT->LFOUTRICM 
#DEFINE DF_CODCCUS  	51  //Valor de referencia TIT->CODCCUS
#DEFINE DF_ALIQSOL  	52  //Valor de referencia TIT->ALIQSOL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³aRegVld - Contem os registros validos, o tamanho fixo de cada um     ³
//³e os campos que sao de preenchimento obrigatorio para validacao      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
STATIC aRegVld	:= {;
{"0150", 28,{3,"Codigo Participante"}, {4,"Nome"}, {5,"Cod Pais"}, {11,"Endereco"}, {20,"Tipo de Participante"}, {21,"Codigo Participante - Protheus"}},;
{"0175", 6 },;
{"0190", 4, {3,"Codigo da Unidade"}, {4,"Descricao da Unidade"}},;
{"0200", 21,{3,"Codigo do Item"}, {4,"Descricao"}, {6,"Unidade de Medida"}, {7,"Tipo"}, {16,"Armazem Padrao"}},;
{"0205", 6, {3,"Codigo do Item"}, {4,"Descricao"}, {5,"Data Inicial"}, {6,"Data Final"}},;
{"0195", 5, {3,"Codigo do Tipo (SPED)"}, {3,"Codigo do Tipo (Protheus)"}},;
{"0210", 5, {3,"Codigo do Item"}, {4,"Unidade de Medida"}, {5,"Fator de Conversao"}},;
{"0400", 5, {3,"Codigo da Natureza"}, {4,"Descricao"}, {5,"Codigo da TES(Protheus)"}},;
{"0450", 4, {3,"Codigo da Info. Complementar"}, {4,"Descricao"}},;
{"0460", 5, {3,"Codigo da Observacao"}, {4,"Descricao"}, {5,"Codigo do lançamento(Protheus)"}},;
{"0500", 27, {3,"Codigo da Conta"}, {6,"Classe da Conta Contabil"}, {8,"Codigo da Conta"}, {9,"Condicao Normal da Conta Contabil"}},;
{"0600", 11, {3,"Codigo Centro de Custo"}, {4,"Nomenclatura do Centro de Custo"}, {6,"Classe do Centro de Custo"}},;
{"C100", 30,{3,"NFID"}, {4,"Tipo de operacao"}, {7,"ID do participante"}, {8,"Especie do documento"}, {11,"Numero do documento"}, {14,"Data Entrada/Saida"}},;
{"C101", 4, {3,"NFID"}},;
{"C105", 28,{3,"NFID"}, {4,"Numero do Item"}, {5,"Codigo do Item"}, {7,"Quantidade do Item"}, {10,"Valor total do Item"}, {11,"Valor total de Mercadorias"}, {16,"CFOP"}, {17,"Cod. Natureza"}, {28,"Valor Unitario da mercadoria"}},;
{"C106", 5, {3,"NFID"}, {4,"Numero do Item"}},;
{"C110", 9, {3,"NFID"}, {4,"Numero do Item"}, {5,"Tipo do Tributo"}},;
{"C111", 7, {3,"NFID"}, {6,"Origem do Processo"}, {7,"Numero do Processo"}},;
{"C112", 16,{3,"NFID"}, {6,"Modelo do documento de Arrecadacao"}, {8,"Unidade Federativa"}, {10,"Valor do Documento"}, {11,"Data de Vencimento"}, {12,"Data de Pagamento"}, {13,"Inscricao Estadual"}, {14,"Data da Arrecadacao"}, {15,"Banco"}, {16,"Agencia"}},;
{"C113", 13,{3,"NFID"}, {6,"Indicador de Operacao"}, {7,"Tipo de emissao"}, {8,"ID do Participante"}, {9,"Especie do documento"},{12,"Numero do Documento"},{13,"Data de Emissao"}},;
{"C114", 12,{3,"NFID"}, {6,"Especie do documento"}, {7,"Num. de Serie do Equipamento ECF"}, {8,"Num. de Caixa do Equipamento ECF"}, {9,"Numero do Documento"}, {10,"Data do Documento"}, {12,"ID do Participante do Cupom Fiscal"}},;
{"C115", 16,{3,"NFID"}, {6,"Tipo de Transporte"}},;
{"C120", 7, {3,"NFID"}, {4,"Tipo de Documento"}, {5,"Numero do Documento"}},;
{"C140", 8, {3,"NFID"}, {4,"Tipo Emissao"},{5,"Tipo de Titulo"},{6,"Tipo de Pagamento"},{8,"Numero do titulo"}},;
{"C141", 7, {3,"NFID"}, {4,"Numero do titulo"},{5,"Parcela"},{6,"Data de Vencimento"},{7,"Valor da Parcela"}},;
{"C160", 16,{3,"NFID"}, {11,"Quantidade de Volumes"}, {12,"Peso Bruto"}, {13,"Peso Liquido"}, {16,"Numero do Item"}},;
{"C165", 6, {3,"NFID"}, {4,"Numero do Item"}},;
{"C173", 11,{3,"NFID"}, {4,"Numero do Item"}, {5,"Numero do Lote"}, {6,"Quantidade do Lote"}, {7,"Data de Fabricacao"}, {8,"Data de Validade"}, {9,"Tipo de Refrencia da Base"}, {10,"Tipo de Medicamento"}, {11,"Preco de tabela"}},;
{"C174", 7, {3,"NFID"}, {4,"Numero do Item"}, {5,"Tipo de Arma"}, {6,"Numero de Serie"}, {7,"Descricao"}},;
{"C175", 8, {3,"NFID"}, {4,"Numero do Item"}, {5,"Tipo de operacao"}, {8,"Chassi do Veiculo"}},;
{"C176", 12,{3,"NFID"}, {4,"Numero do Item"}, {5,"Especie do documento", {6,"Numero do Documento"}, {8,"Data da ultima Entrada"}, {9,"ID do Participante"}, {10,"Quantidade do item"}, {11,"Valor Unitario"}}},;
{"C177", 6, {3,"NFID"}, {4,"Numero do Item"}, {5,"Codigo do Selo"}, {6,"Quantidade do Selo"}},;
{"C178", 7, {3,"NFID"}, {4,"Numero do Item"}, {5,"Classe de Enquadramento"}, {6,"Valor por Unidade padrao"}, {7,"Quantidade"}},;
{"C179", 9, {3,"NFID"}, {4,"Numero do Item"}, {5,"Base ST Operacoes Interestaduais"}, {6,"Valor do ICMS-ST a Repassar/Deduzir"}},;
{"C195", 14,{3,"NFID"}, {4,"Codigo da Observacao"}, {6,"Codigo do Ajuste"}, {13,"Numero do Item"}, {14,"Numero Sequencial do ajuste"}},;
{"C400", 6, {3,"Codigo Estacao"}, {4,"Nome da estacao"},{5,"Modelo do Equipamento ECF"},{6,"PDV"},{7,"Serie"},{8,"Tamanho COO"},{9,"Serie PDV"}},;
{"C405", 16,{3,"Numero de Caixa"}, {4,"Data da Reducao"}, {5,"Posicao do Contador de reinicio"}, {6,"Posicao do Contador de Reducao"}, {7,"Numero do COO na Reducao Z"}},;
{"C420", 9, {3,"Numero de Caixa"}, {4,"Codigo do totalizador"}, {6,"Data da Reducao"}, {8,"Valor Acumulado do Totalizador"}},;
{"C425", 24,{3,"Numero de Caixa"}, {4,"Data da Reducao"}, {5,"Numero do documento"}, {7,"Situacao Tributaria do ICMS"}, {8,"CFOP"}, {10,"Codigo do item"}, {11,"Quantidade do Item"}, {13,"Unidade de Medida"}},;
{"C450", 10, {3,"Numero de Caixa"}, {4,"Data da Reducao"}, {5,"Codigo do totalizador"}, {6,"Codigo do Municipio de Origem"}},;
{"C500", 9, {3,"NFID"}, {4,"Codigo da Classe de Consumo"}, {6,"Valor total Fornecido/Consumido"}},;
{"C600", 6, {3,"NFID"}, {4,"Codigo da Classe de Consumo"}, {5,"Valor total Fornecido/Consumido"}},;
{"C700", 7, {3,"NFID"}, {4,"Codigo da Classe de Consumo"}},;
{"C750", 10,{3,"NFID"}, {4,"Tipo de Serviço"}, {5,"Daat Inicial"}, {6,"Data Final"}, {7,"Periodo da Prestacao"}, {8,"Cod. Municipio"}, {9,"Codigo da Area"}, {10,"Identificacao do terminal"}},;
{"C790", 7, {3,"NFID"}, {4,"Numero do Item"}, {5,"Tipo de Receita"}, {7,"Codigo de Classificacao do Item"}},;
{"C800", 7, {3,"NFID"}, {5,"Cod. Municipio Origem"}, {6,"Cod. Municipio Destino"}},;
{"C805", 6, {3,"NFID"}, {4,"Chave do CT-e"}, {5,"Tipo do CT-e"}},;
{"C810", 20,{3,"NFID"}, {6,"Tipo de Frete"}, {8,"Cod. Municipio Origem"}, {9,"Cod. Municipio Destino"}, {10,"Valor Liq. do Frete"}},;
{"C820", 16,{3,"NFID"}, {5,"Cod. Municipio Origem"}, {6,"Cod. Municipio Destino"}, {7,"Tipo de Veiculo"}, {9,"Tipo de Navegacao"}, {11,"Valor Liquido do Frete"}, {15,"Valor Bruto do Frete"}},;
{"C830", 13,{3,"NFID"}, {4,"Cod. Municipio Origem"}, {5,"Cod. Municipio Destino"}, {8,"Tipo de Tarifa"}, {9,"Valor do Peso Taxado"}},;
{"C850", 10,{3,"NFID"}, {4,"Numero do Despacho"}, {5,"CNPJ Remetente"}, {7,"Cod. Muncipio Origem"}, {8,"CNPJ Destinatario"}, {10,"Cod. Muncipio Destino"}},;
{"C855", 12,{3,"NFID"}, {4,"Tipo de Trsnaporte"}, {8,"Cod. Municipio Coleta"}, {9,"CNPJ Entrega"}},;
{"C856", 14,{3,"NFID"}, {4,"Especie do documento"}, {6,"Numero do documento"}, {7,"Data de Emissao do documento"}},;
{"C860", 16,{3,"NFID"}, {6,"Cod. Municipio Origem"}, {7,"Cod. Municipio Destino"}, {8,"Registro Operador"}, {9,"Natureza do Frete"}, {10,"Valor Liquido do Frete"}, {14,"Valor do Frete"}},;
{"C865", 19,{3,"NFID"}, {4,"Numero Sequencial do Modal"}, {5,"Tipo do Emitente"}, {6,"CNPJ Emitente"}, {7,"UF do Emitente"}, {8,"Inscricao Estadual do Emitente"}, {9,"Cod Municipio Origem"}, {6,"CNPJ Tomador"}, {7,"UF do Tomador"}, {8,"Inscricao Estadual do Tomador"}, {9,"Cod Municipio Destino"}},;
{"C900", 12,{3,"NFID"}, {4,"Cod Municipio Origem"}, {5,"Valor do Servico"}},;
{"E100", 7, {3,"ID da Apuracao"}, {4,"Tipo de Tributo"}, {6,"Data Inicial"}, {7,"Data Final"}},;
{"E110", 7, {3,"ID da Apuracao"}},;
{"E120", 7, {3,"ID da Apuracao"}, {4,"ID do Ajuste"}, {5,"Codigo do Ajuste"}, {7,"Valor do Ajuste"}},;
{"E150", 6, {3,"ID da Apuracao"}, {4,"Codigo da Info. Adic."}, {5,"Valor ref."}},;
{"E160", 18,{3,"ID da Apuracao"}, {4,"Codigo da Obrigacao a recolher"}, {5,"Valor da Obrigacao a recolher"}, {6,"Data de Vencimento"}, {7,"Codigo da Receita"}},;
{"E190", 8, {3,"ID da Apuracao"}},;
{"E200", 7, {3,"ID da Apuracao"}, {4,"Indicador do Periodo de Apuracao"}, {5,"Data Inicial"}, {6,"Data Final"}},;
{"E210", 9, {3,"ID da Apuracao"}, {4,"Codigo do Ajuste"}, {5,"Descricao do Ajuste"}, {6,"Tipo do Ajuste"}, {7,"Valor do Ajuste"}},;
{"G110", 23,{3,"Codigo do Ativo"}, {4,"Descricao"}, {08,"Data de Entrada da Nota Fiscal de Entrada"}, {09,"Data de Emissao da Nota Fiscal de Entrada"}, {10,"Fornecedor"}, {11,"Loja Fornecedor"}, {12,"Numero da Nota fiscal de Entrada"}, {15,"Formulario Proprio"}, {22,"Valor do Credito de Icms "}},;
{"H010", 12,{3,"Data do Inventario"}, {4,"Codigo do Item"}, {5,"Unidade de Medida"}, {6,"Quantidade"}, {7,"Valor Unitario"}, {8,"Valor Total"}, {9,"Indicador de Propriedade"}},;
{"I100", 13,{3,"Tipo de Documento"}, {4,"Numero do registro de Exportacao"}, {5,"Data da declaracao"}, {6,"Natueza da Exportacao"}, {11,"Data da Averbacao"}, {12,"Tipo de Conhecimento"}, {13,"Codigo do Pais(SISCOMEX)"}},;
{"I105", 11,{3,"Numero da Declaracao"}, {4,"Data Declaracao"}, {5,"NFID"}, {6,"Num Item"}, {7,"Codigo Item"}, {9,"Numero do Memorando"}, {10,"Quantidade"}, {11,"Unidade de Medida"}},;
{"I200", 8, {3,"Codigo do Ajuste"}, {4,"Data Fechamento"}, {5,"Saldo Credor"}, {6,"Total de Credito Apropriado"}, {7,"Total de Credito Recebido"}, {8,"Saldo Credor a Transportar"}},;
{"I210", 8, {3,"Codigo do Ajustes"}, {4,"Data Utilizacao"}, {5,"Numero Sequencial"}, {6,"Tipo de Utilizacao"}, {8,"Total de Credito Utilizado"}},;
{"I300", 10,{3,"Data de Fechamento"}, {4,"Codigo do Item"}, {5,"Numero do Tanque"}},;
{"I310", 15,{3,"Data de Fechamento"}, {4,"Codigo do Item"}, {5,"Numero do Tanque"}},;
{"I350", 5, {3,"Serie da Bomba"}, {5,"Tipo de Medicao"}},;
{"I360", 5, {3,"Serie da Bomba"}},;
{"I370", 6, {3,"Serie da Bomba"}, {4,"Numero Sequencial do Bico"}},;
{"I600", 6, {3,"ID Participante Administradora"}};
}


STATIC aAliqZ 		:= {}
STATIC nLevelLog	:= Val(GetSrvProfString("TSFLevelLog","0"))

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReadFile ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Leitura do arquivo de informacoes fiscais                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cFileLocal -> Nome e endereco do arquivo para processamento ³±±
±±³          ³cTxtLog    -> Variavel para gravacao de mensagens de erro   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Function ImpSpedPrt(cFileMsg,cFileLocal,cFileLog,cTxtLog,cEmpSped,cFilSped,lAutoPRT,cDirLogAuto,cArqProc)

Local	lArqValido	:=	.F.
Local	lMultEmp 	:=	.F.
Local	lOkReg		:=	.F.
Local	lBlock		:=	.F.
Local	nHandle		:=	0
Local	nTam		:=	0
Local	nX			:=	0
Local	nPos1		:=	0
Local	cLinha		:=	""
Local	cMsg		:=	""
Local	cEmpAt		:=	"_"
Local	cFilAt		:=	"_"
Local	aArq		:=	{}
Local 	bError
Local   aCNPJsDife  := {} //CNPJs do SIGAMAT de Clientes (Para os CNPJ's contidos nesta variavel, o sistema se comportara de forma diferenciada)
Local 	lEmpDif 	:= .F.
Local 	nHdlLog 	:= 0
Local   cTxtCabec   := ""
Local	cRaizCnpj	:= "56642960" //Tratamento referente a validacao pela raiz do CNPJ das Lojas CEM(Para as raizes do CNPJ's contidos nesta variavel, o sistema se comportara de forma diferenciada)

PRIVATE aLogSPED	:=	{}
bError 				:= ErrorBlock({|e| ConOut("Totvs Sped Services - Internal error:"+e:errorstack),AADD(aLogSPED,Replicate("-",110)),AADD(aLogSPED,"Processo de importação abortado!!!"),GravaLog(cFileMsg,cTxtLog,cFileLocal,@cMsg,.T.,lAutoPRT),MemoWrite(cFileMsg,"Totvs Sped Services - Internal error:"+e:errorstack + CHR(13)+CHR(10) + cMsg),VerProc(cArqProc,e:errorstack),MS_QUIT()})

PRIVATE aReg		:=	{}
PRIVATE cReg		:=	""
Private nC114Ref	:=	0
Private nD1RefNf	:=	0
Private nD2RefNf	:= 	0
PRIVATE nLinha		:=	0
Private nRefOri		:= 	0
Private nPosD1		:=	0
PRIVATE nTamClF		:= 	0
PRIVATE nTamLoj		:= 	0
PRIVATE nTamSA4		:= 	0
PRIVATE nTamCTB		:= 	0
PRIVATE nTamPRD		:=	0
PRIVATE nTamDoc		:=	0
PRIVATE nTamGuia 	:= 0
PRIVATE nTamAutent 	:= 0
Private nD1ItOri		:= 0
Private nD2ItOri		:= 0
Private nNfRefC114	:= 0
PRIVATE aStruSF2 	:=	{}
PRIVATE aStruSD2 	:=	{}
PRIVATE aCpoEsp 	:= 	{}
PRIVATE lConsidTXT	:= .F.				// .T.=Considera valor do TXT; .F.=Considera o calculo normal Fiscal do Protheus
Private cCliOrig 		:= ""  			// Campo para informar quando a nota de devolução tiver o CNPJ diferente do CNPJ da Compra
Private cLojaOrig		:= ""				// Campo com a informação da Loja da nota de devolução tiver o CNPJ diferente do CNPJ da Compra, 
Private lCliOrig		:= .F.  			// Campo para informar quando a nota de devolução tiver o CNPJ diferente do CNPJ da Compra
Private lRegC500		:= .F.				// Se no arquivo há informação do Registro C500
Private lRegC700		:= .F.				// Se no arquivo há informação do Registro C700
Private lRegC195		:= .F.				// Se no arquivo há informação do Registro C195
Private lRegC176		:= .F.				// Se no arquivo há informação do Registro C176
Private aRegC500		:= {}				// Array com conteúdo dos registos C500 de todo arquivo lido
Private aRegC700		:= {}				// Array com conteúdo dos registos C700 de todo arquivo lido				
Private aRegC195		:= {}				// Array com conteúdo dos registos C195 de todo arquivo lido				
Private aRegC176		:= {}				// Array com conteúdo dos registos C176 de todo arquivo lido

Private c_Enter 	:= CHR(13)+CHR(10)

//Arrays para armazenamento de dados do TXT
Private aTSFClient  := {} //Array de Clientes
Private aTSFFornec  := {} //Array de Fornecedores
Private aTSFTransp  := {} //Array de Transportadoras
Private aTSFContab  := {} //Array de Contabilistas
Private aTSFRg0200  := {} //Array de Produtos (Reg 0200)
Private aTSFRgH010  := {} //Array de Inventario de Produtos (Reg H010)
Private aTSFNFisc   := {} //Array de Notas Fiscais
Private aTSFNFOri	  := {} //Array de Notas fiscais referenciadas - origem (Devolução ou complemento)

//Nome dos diretorios e arquivos de LOG
Private cDirProces 	:= "/FTP/LOGS/"   		//Diretorio padrao do LOG principal de Processamento
Private cLogProces	:= cFileLog 			//Nome do Arquivo Principal do LOG Principal de Processamento
Private cDirArqTemp := "\TSF_Logs\" 		//Diretorio Principal dos LOGs temporarios
Private cDirTMPPrc  := ""
Private cDirLogCli  := "Clientes\" 			//Diretorio de LOG de Clientes
Private cDirLogFor  := "Fornecedores\" 		//Diretorio de LOG de Fornecedores
Private cDirLogTrp  := "Transportadoras\" 	//Diretorio de LOG de Transportadoras
Private cDirLogCtb  := "Contabilistas\" 	//Diretorio de LOG de Contabilistas
Private cDirLogPrd  := "Produtos\" 			//Diretorio de LOG de Produtos
Private cDirLogNF   := "Notas_Fiscais\" 	//Diretorio de LOG de Notas Fiscais

//Inicio - Variaveis para Uso do GRID de processamento
Private lGrid  		:= .F.
Private nQtdLtGrid  := 20 //Qtde. de registros por Lote a ser processado no GRID 
//Fim - Variaveis para Uso do GRID de processamento

//Variaveis para guardar a posicao dos campos do array aStruSF2
Private nF2FILIAL
Private nF2DOC
Private nF2SERIE
Private nF2COND
Private nF2EST
Private nF2TIPO
Private nF2CLIENTE
Private nF2LOJA
Private nF2MOEDA
Private nF2EMISSAO
Private nF2HORA
Private nF2DTDIGIT
Private nF2ESPECIE
Private nF2TXMOEDA
Private nF2FORMUL
Private nF2CHVNFE
Private nF2NFORI
Private nF2SERIORI
Private nF2FRETE
Private nF2DESPESA
Private nF2DESCONT
Private nF2VALMERC
Private nF2TRANSP
Private nF2PBRUTO
Private nF2PLIQUI
Private nF2BASEIPI
Private nF2BASEPS3
Private nF2BASECF3
Private nF2BRICMS
Private nF2BASEICM
Private nF2VALIRRF
Private nF2VALIPI
Private nF2VALISS
Private nF2VALPIS
Private nF2VALCOFI
Private nF2VALPS3
Private nF2VALCF3
Private nF2ICMSRET
Private nF2VALICM
Private nF2VALBRUT
Private nF2TPFRETE
Private nF2ECF
Private nF2PDV
Private nF2SERSAT


//Variaveis para guardar a posicao dos campos do array aStruSD2
Private nD2FILIAL
Private nD2DOC
Private nD2SERIE
Private nD2CLIENTE
Private nD2LOJA
Private nD2EMISSAO
Private nD2TIPO
Private nD2ITEM
Private nD2CF
Private nD2COD
Private nD2UM
Private nD2CONTA
Private nD2CLASFIS
Private nD2QUANT
Private nD2DESCON
Private nD2VALACRS
Private nD2PRCVEN
Private nD2BASEIPI
Private nD2BASEISS
Private nD2BASEPS3
Private nD2BASECF3
Private nD2BRICMS
Private nD2BASEICM
Private nD2IPI
Private nD2ALIQISS
Private nD2ALIQPS3
Private nD2ALIQCF3
Private nD2PICM
Private nD2VALIPI
Private nD2VALISS
Private nD2VALCF3
Private nD2VALPS3
Private nD2ICMSRET
Private nD2VALICM
Private nD2TOTAL
Private nD2LOCAL
Private nD2NFORI
Private nD2SERIORI
Private nD2ITEMORI
Private nD2PDV
Private nD2ORIGLAN
Private nD2TES
Private nD2SITTRIB
Private nD2ALIQSOL  

Default lAutoPRT := .F. //Indica se esta executando a importacao do TXT para o Protheus de forma Automatica por JOB

PUBLIC __LocalDriver:= "DBFCDX"
PUBLIC __TTSINUSE   := .T.
PUBLIC __cLogSiga   :="NNNNNN"
PUBLIC __TTSBREAK   := .f.
PUBLIC __TTSPush    := {}
Public __lFkInUse   := .F.
PUBLIC __TTSCommit
PUBLIC __lACENTO    := .F.
PUBLIC __Language   := 'PORTUGUESE'
PUBLIC lMsFinalAuto := .T.
PUBLIC __LocalDriver:= "DBFCDX"
PUBLIC lNFDuplic:= .F. //Indica se refere-se a uma duplicidade ou não
SET DELETED ON
SET SCOREBOARD OFF
SET DATE BRITISH
SET(4,"DD/MM/YYYY")


if lAutoPRT
	cDirProces := cDirLogAuto
endif

//CNPJ's do SIGAMAT do Cliente: LOJAS CEM
aCNPJsDife := { '00523213000106','01828436000136','09379953000187','48986368000105','48986368000288','56642960000100','56642960000290','56642960000371','56642960000452',;
 				'56642960000533','56642960000614','56642960000703','56642960000886','56642960000967','56642960001009','56642960001181','56642960001262','56642960001343',;
 				'56642960001424','56642960001505','56642960001696','56642960001777','56642960001858','56642960001939','56642960002072','56642960002153','56642960002234',;
 				'56642960002315','56642960002404','56642960002587','56642960002668','56642960002749','56642960002820','56642960002900','56642960003044','56642960003125',;
				'56642960003206','56642960003397','56642960003478','56642960003559','56642960003630','56642960003710','56642960003800','56642960003982','56642960004016',;
				'56642960004105','56642960004288','56642960004369','56642960004440','56642960004520','56642960004601','56642960004792','56642960004873','56642960004954',;
				'56642960005098','56642960005179','56642960005250','56642960005330','56642960005411','56642960005500','56642960005683','56642960005764','56642960005845',;
				'56642960005926','56642960006060','56642960006140','56642960006221','56642960006302','56642960006493','56642960006574','56642960006655','56642960006736',;
				'56642960006817','56642960006906','56642960007031','56642960007112','56642960007201','56642960007384','56642960007465','56642960007546','56642960007627',;
				'56642960007708','56642960007899','56642960007970','56642960008003','56642960008194','56642960008275','56642960008356','56642960008437','56642960008518',;
				'56642960008607','56642960008780','56642960008860','56642960008941','56642960009085','56642960009166','56642960009247','56642960009328','56642960009409',;
				'56642960009590','56642960009670','56642960009751','56642960009832','56642960009913','56642960010091','56642960010172','56642960010253','56642960010334',;
				'56642960010415','56642960010504','56642960010687','56642960010768','56642960010849','56642960010920','56642960011063','56642960011144','56642960011225',;
				'56642960011306','56642960011497','56642960011578','56642960011659','56642960011730','56642960011900','56642960012035','56642960012116','56642960012205',;
				'56642960012388','56642960012469','56642960012540','56642960012620','56642960012701','56642960012892','56642960012973','56642960013007','56642960013198',;
				'56642960013279','56642960013350','56642960013430','56642960013511','56642960013600','56642960013783','56642960013864','56642960013945','56642960014089',;
				'56642960014160','56642960014240','56642960014321','56642960014402','56642960014593','56642960014674','56642960014755','56642960014836','56642960014917',;
				'56642960015050','56642960015131','56642960015212','56642960015301','56642960015484','56642960015565','56642960015646','56642960015727','56642960015808',;
				'56642960015999','56642960016022','56642960016103','56642960016294','56642960016375','56642960016456','56642960016537','56642960016618','56642960016707',;
				'56642960016880','56642960016960','56642960017002','56642960017185','56642960017266','56642960017347','56642960017428','56642960017509','56642960017690',;
				'56642960017770','56642960017851','56642960017932','56642960018076','56642960018157','56642960018238','67358382000109','56642960019048','56642960019129',;
				'56642960018408','56642960018580','56642960018742','56642960018661','56642960018904','56642960018319','56642960018823','56642960019048','56642960019129',;
				'56642960019200'}
				
//CNPJ do Cliente: INGENICO DO BRASIL LTDA
aAdd(aCNPJsDife, '03168814000143')


MemoWrite(cFileMsg,"Preparando ambiente para importação...")

If !Empty(cEmpSped) .And. !Empty(cFilSped)
	If !OpenEnvSPED(cEmpSped,cFilSped,lMultEmp,cFileMsg)
		Return .F.
	EndIf
	nTamClF		:= TamSx3("A1_COD")[1]
	nTamLoj		:= TamSx3("A1_LOJA")[1]
	nTamSA4		:= TamSx3("A4_COD")[1]
	nTamCTB		:= TamSx3("CVB_CODCTB")[1]
	nTamPRD		:= TamSx3("B1_COD")[1]
	nTamDoc		:= TamSx3("F3_NFISCAL")[1]
	nTamGuia 	:= TamSx3("CDC_GUIA")[1]
	nTamAutent 	:= TamSx3("F6_AUTENT")[1]
	aStruSF2 	:= SF2->(dbStruct())
	aStruSD2 	:= SD2->(dbStruct())
	
	//Variaveis para guardar a posicao dos campos do array aStruSF2
	nF2FILIAL 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_FILIAL"})
	nF2DOC 		:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_DOC"})
	nF2SERIE 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_SERIE"})
	nF2COND 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_COND"})
	nF2EST 		:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_EST"})
	nF2TIPO 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TIPO"})
	nF2CLIENTE 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_CLIENTE"})
	nF2LOJA 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_LOJA"})
	nF2MOEDA 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_MOEDA"})
	nF2EMISSAO 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_EMISSAO"})
	nF2HORA 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_HORA"})
	nF2DTDIGIT 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_DTDIGIT"})
	nF2ESPECIE 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_ESPECIE"})
	nF2TXMOEDA 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TXMOEDA"})
	nF2FORMUL 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_FORMUL"})
	nF2CHVNFE 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_CHVNFE"})
	nF2NFORI 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_NFORI"})
	nF2SERIORI 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_SERIORI"})
	nF2FRETE 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_FRETE"})
	nF2DESPESA 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_DESPESA"})
	nF2DESCONT 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_DESCONT"})
	nF2VALMERC 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALMERC"})
	nF2TRANSP 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TRANSP"})
	nF2PBRUTO 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_PBRUTO"})
	nF2PLIQUI 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_PLIQUI"})
	nF2BASEIPI 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_BASEIPI"})
	nF2BASEPS3 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_BASEPS3"})
	nF2BASECF3 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_BASECF3"})
	nF2BRICMS 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_BRICMS"})
	nF2BASEICM 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_BASEICM"})
	nF2VALIRRF 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALIRRF"})
	nF2VALIPI 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALIPI"})
	nF2VALISS 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALISS"})
	nF2VALPIS 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALPIS"})
	nF2VALCOFI 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALCOFI"})
	nF2VALPS3 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALPS3"})
	nF2VALCF3 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALCF3"})
	nF2ICMSRET 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_ICMSRET"})
	nF2VALICM 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALICM"})
	nF2VALBRUT 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALBRUT"})
	nF2TPFRETE 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TPFRETE"})
	nF2ECF 		:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_ECF"})
	nF2PDV 		:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_PDV"})
	nF2SERSAT		:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_SERSAT"})
	
	//Variaveis para guardar a posicao dos campos do array aStruSD2
	nD2FILIAL 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_FILIAL"})
	nD2DOC 		:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_DOC"})
	nD2SERIE 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_SERIE"})
	nD2CLIENTE 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_CLIENTE"})
	nD2LOJA 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_LOJA"})
	nD2EMISSAO 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_EMISSAO"})
	nD2TIPO 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TIPO"})
	nD2ITEM 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ITEM"})
	nD2CF 		:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_CF"})
	nD2COD 		:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_COD"})
	nD2UM 		:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_UM"})
	nD2CONTA 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_CONTA"})
	nD2CLASFIS 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_CLASFIS"})
	nD2QUANT 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_QUANT"})
	nD2DESCON 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_DESCON"})
	nD2VALACRS 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VALACRS"})
	nD2PRCVEN 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_PRCVEN"})
	nD2BASEIPI 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_BASEIPI"})
	nD2BASEISS 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_BASEISS"})
	nD2BASEPS3 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_BASEPS3"})
	nD2BASECF3 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_BASECF3"})
	nD2BRICMS 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_BRICMS"})
	nD2BASEICM 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_BASEICM"})
	nD2IPI 		:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_IPI"})
	nD2ALIQISS 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ALIQISS"})
	nD2ALIQPS3 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ALIQPS3"})
	nD2ALIQCF3 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ALIQCF3"})
	nD2PICM 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_PICM"})
	nD2VALIPI 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VALIPI"})
	nD2VALISS 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VALISS"})
	nD2VALCF3 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VALCF3"})
	nD2VALPS3 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VALPS3"})
	nD2ICMSRET 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ICMSRET"})
	nD2VALICM 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VALICM"})
	nD2TOTAL 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TOTAL"})
	nD2LOCAL 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_LOCAL"})
	nD2NFORI 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_NFORI"})
	nD2SERIORI 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_SERIORI"})
	nD2ITEMORI	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ITEMORI"})
	nD2PDV 		:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_PDV"})
	nD2ORIGLAN 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ORIGLAN"})
	nD2TES 		:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TES"})
	nD2SITTRIB  := Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_SITTRIB"})
	nD2ALIQSOL	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ALIQSOL"})
	
	
	CriaTbls(1, @aArq)
	
	//Cria diretorios para gravacao dos LOGs Temporarios
	TSFDirLog(.T.,cFileLog)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Considera a Reducao do ICMS passado no Arquivo TXT e desconsidera o calculo padrao do Protheus         ³
	//³Desta forma, se o valor estiver incorreto no arquivo TXT, a responsabilidade eh totalmente do Cliente  ³
	//³Conforme termo de responsabilidade assinado entre a TOTVS e o Cliente.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lConsidTXT := ASCAN(aCNPJsDife, SM0->M0_CGC) > 0 .Or. (cRaizCnpj == Substr(SM0->M0_CGC,1,8))
Else
	lMultEmp := .T.
EndIf

/*
nHandle	:=	FOpen(cFileLocal)
nTam	:=	FSeek(nHandle,0,2)
FSeek(nHandle,0,0) 
*/
 

FT_FUse(cFileLocal)
FT_FGotop()
lArqValido := .T.

//Leitura do arquivo
If lArqValido
	//Cria o Arquivo de LOG Principal de processamento da rotina
	nHdlLog	:=	MsFCreate(cDirProces+cLogProces)

	cTxtCabec := space(len(cTxtLog))
	cTxtCabec += "Importacao do arquivo iniciada em: " + Dtoc(Date()) +" - "+ Time() + c_Enter
	cTxtCabec += "Importacao do arquivo concluida em: " + space(10) +" - "+ space(8) + c_Enter
	cTxtCabec += "|------------------------------------ Relatório de importação do arquivo -------------------------------------|" +c_Enter
	cTxtCabec += "|Linha|Reg.|Campo| Mensagem de Erro                                                                           |" +c_Enter
	cTxtCabec += "|-------------------------------------------------------------------------------------------------------------|" +c_Enter
	FWrite(nHdlLog, cTxtCabec)
	FClose(nHdlLog)
	
	cTxtLog += "Importacao do arquivo iniciada em: " + Dtoc(Date()) +" - "+ Time() + c_Enter
	Conout("Iniciando processamento do arquivo: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)
	FT_FGotop()
	While (!FT_FEof())
		aReg	:= {}
		cLinha	:= ""
		cLinha  := Alltrim(FT_FREADLN())
		nLinha++
		If Substr(cLinha,1,1) <> "|" .or. Substr(cLinha,len(cLinha),1) <> "|"
			If nLinha == 1 .And. Substr(cLinha,1,1) <> "|" .And. At("|",cLinha) > 0
				nPos1  := At("|",cLinha)
				cLinha := Substr(cLinha,nPos1,len(cLinha))
			Else
				AADD(aLogSPED,{nLinha,"    ",0,"Registro sem delimitador '|' de abertura/encerramento"})
				FT_FSkip()
				Loop
			EndIf
		EndIf
		cReg	:= SubStr(cLinha,2,4)
		If Empty(cReg) .Or. len(Alltrim(cReg)) <> 4
			AADD(aLogSPED,{nLinha,cReg,0,"Registro invalido encontrado no arquivo"})
			FT_FSkip()
			Loop
		EndIf
		If PTRegToAr(cLinha)
			
			lOkReg   := .F.
			If FindFunction("PTReg"+cReg)
				lOkReg := .T.
				lBlock := .F.
			ElseIf ExistBlock("PTReg"+cReg)
				lOkReg := .T.
				lBlock := .T.
			EndIf
			
			If lOkReg
				If lMultEmp
					cEmpSPED := Substr(aReg[2],1,2)
					cFilSPED := Substr(aReg[2],3,12)
					lEmpDif  := cEmpSPED <> cEmpAt
					
					If lEmpDif .Or. cFilSPED <> cFilAt
						If cEmpAt <> "_"
							
					        lGrid 		:= SuperGetMv( "MV_TSFGRID" , .F. , .F.) //Indica se utiliza o processamento em GRID
							nQtdLtGrid 	:= SuperGetMv( "MV_TSFGDLT" , .F. , 20 ) //Indica o numero de registros a serem processados por Thread no GRID.
							
							//Processa a gravacao na base de dados do Protheus
							if !TSFProcGrv(cEmpAt,cFilAt,cFileMsg,lMultEmp)
								Return .F.
							endif
							
							//Grava Log das mensagens geradas no Array aLogSPED
							GravaLog(cFileMsg,cTxtLog,cFileLocal,@cMsg,.F.,lAutoPRT)
							
							CriaTbls(0, @aArq, .F.)
							
						EndIf
						
						cEmpAt := cEmpSPED
						cFilAt := cFilSPED
						
						//Prepara ambiente para proxima empresa/filial
						If !OpenEnvSPED(cEmpSped,cFilSped,lMultEmp,cFileMsg)
							Return .F.
						EndIf
						
						If lEmpDif
							nTamClF		:= TamSx3("A1_COD")[1]
							nTamLoj		:= TamSx3("A1_LOJA")[1]
							nTamSA4		:= TamSx3("A4_COD")[1]
							nTamCTB		:= TamSx3("CVB_CODCTB")[1]
							nTamPRD		:= TamSx3("B1_COD")[1]
							nTamDoc		:= TamSx3("F3_NFISCAL")[1]
							nTamGuia 	:= TamSx3("CDC_GUIA")[1]
							nTamAutent 	:= TamSx3("F6_AUTENT")[1]
							
							aStruSF2 	:= SF2->(dbStruct())
							aStruSD2 	:= SD2->(dbStruct())
							
							//Variaveis para guardar a posicao dos campos do array aStruSF2
							nF2FILIAL 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_FILIAL"})
							nF2DOC 		:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_DOC"})
							nF2SERIE 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_SERIE"})
							nF2COND 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_COND"})
							nF2EST 		:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_EST"})
							nF2TIPO 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TIPO"})
							nF2CLIENTE 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_CLIENTE"})
							nF2LOJA 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_LOJA"})
							nF2MOEDA 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_MOEDA"})
							nF2EMISSAO 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_EMISSAO"})
							nF2HORA 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_HORA"})
							nF2DTDIGIT 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_DTDIGIT"})
							nF2ESPECIE 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_ESPECIE"})
							nF2TXMOEDA 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TXMOEDA"})
							nF2FORMUL 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_FORMUL"})
							nF2CHVNFE 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_CHVNFE"})
							nF2NFORI 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_NFORI"})
							nF2SERIORI 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_SERIORI"})
							nF2FRETE 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_FRETE"})
							nF2DESPESA 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_DESPESA"})
							nF2DESCONT 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_DESCONT"})
							nF2VALMERC 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALMERC"})
							nF2TRANSP 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TRANSP"})
							nF2PBRUTO 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_PBRUTO"})
							nF2PLIQUI 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_PLIQUI"})
							nF2BASEIPI 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_BASEIPI"})
							nF2BASEPS3 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_BASEPS3"})
							nF2BASECF3 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_BASECF3"})
							nF2BRICMS 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_BRICMS"})
							nF2BASEICM 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_BASEICM"})
							nF2VALIRRF 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALIRRF"})
							nF2VALIPI 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALIPI"})
							nF2VALISS 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALISS"})
							nF2VALPIS 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALPIS"})
							nF2VALCOFI 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALCOFI"})
							nF2VALPS3 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALPS3"})
							nF2VALCF3 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALCF3"})
							nF2ICMSRET 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_ICMSRET"})
							nF2VALICM 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALICM"})
							nF2VALBRUT 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_VALBRUT"})
							nF2TPFRETE 	:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TPFRETE"})
							nF2ECF 		:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_ECF"})
							nF2PDV 		:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_PDV"})
							nF2SERSAT 		:= Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_SERSAT"}) 
							
							//Variaveis para guardar a posicao dos campos do array aStruSD2
							nD2FILIAL 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_FILIAL"})
							nD2DOC 		:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_DOC"})
							nD2SERIE 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_SERIE"})
							nD2CLIENTE 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_CLIENTE"})
							nD2LOJA 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_LOJA"})
							nD2EMISSAO 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_EMISSAO"})
							nD2TIPO 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TIPO"})
							nD2ITEM 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ITEM"})
							nD2CF 		:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_CF"})
							nD2COD 		:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_COD"})
							nD2UM 		:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_UM"})
							nD2CONTA 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_CONTA"})
							nD2CLASFIS 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_CLASFIS"})
							nD2QUANT 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_QUANT"})
							nD2DESCON 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_DESCON"})
							nD2VALACRS 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VALACRS"})
							nD2PRCVEN 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_PRCVEN"})
							nD2BASEIPI 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_BASEIPI"})
							nD2BASEISS 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_BASEISS"})
							nD2BASEPS3 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_BASEPS3"})
							nD2BASECF3 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_BASECF3"})
							nD2BRICMS 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_BRICMS"})
							nD2BASEICM 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_BASEICM"})
							nD2IPI 		:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_IPI"})
							nD2ALIQISS 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ALIQISS"})
							nD2ALIQPS3 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ALIQPS3"})
							nD2ALIQCF3 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ALIQCF3"})
							nD2PICM 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_PICM"})
							nD2VALIPI 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VALIPI"})
							nD2VALISS 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VALISS"})
							nD2VALCF3 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VALCF3"})
							nD2VALPS3 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VALPS3"})
							nD2ICMSRET 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ICMSRET"})
							nD2VALICM 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VALICM"})
							nD2TOTAL 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TOTAL"})
							nD2LOCAL 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_LOCAL"})
							nD2NFORI 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_NFORI"})
							nD2SERIORI 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_SERIORI"})
							nD2ITEMORI  := Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ITEMORI"})
							nD2PDV 		:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_PDV"})
							nD2ORIGLAN 	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ORIGLAN"})
							nD2TES 		:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TES"})
							nD2SITTRIB  := Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_SITTRIB"})
							nD2ALIQSOL	:= Ascan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ALIQSOL"})
							
						endif
						
						CriaTbls(1, @aArq)
						
						//Cria diretorios para gravacao dos LOGs Temporarios
						TSFDirLog(.T.,cFileLog)
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Considera a Reducao do ICMS passado no Arquivo TXT e desconsidera o calculo padrao do Protheus         ³
						//³Desta forma, se o valor estiver incorreto no arquivo TXT, a responsabilidade eh totalmente do Cliente  ³
						//³Conforme termo de responsabilidade assinado entre a TOTVS e o Cliente.                                 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						lConsidTXT := ASCAN(aCNPJsDife, SM0->M0_CGC) > 0 .Or. (cRaizCnpj == Substr(SM0->M0_CGC,1,8))
						
						MemoWrite(cFileMsg,"Lendo Arquivo Texto. Grupo de Empresa: " + cEmpSPED + " Filial: " + cFilSPED)
					EndIf
				Else
					MemoWrite(cFileMsg,"Lendo Arquivo Texto...")
				EndIf
				
				//Chamada da funcao de gravação do registro
				If lBlock
					ExecBlock("PTReg"+cReg, .F., .F., {aReg})
					If nLevelLog >= 1
						AADD(aLogSPED,{nLinha,cReg,0,"Ponto de entrada PTReg"+cReg+" executado"})
					EndIf
				Else
					&('PTReg'+cReg+'()')
				EndIf
			EndIf
			
		EndIf
		FT_FSkip()
	EndDo
EndIf

If Len(aRegC176) > 0 
    aSort(aRegC176, , , { | x,y | x[3] < y[3] } )
EndiF

//Fecha o arquivo
FT_FUse()
//FClose(nHandle)

lGrid 		:= SuperGetMv( "MV_TSFGRID" , .F. , .F.) //Indica se utiliza o processamento em GRID
nQtdLtGrid 	:= SuperGetMv( "MV_TSFGDLT" , .F. , 20 ) //Indica o numero de registros a serem processados por Thread no GRID.

//Processa a gravacao na base de dados do Protheus
if !TSFProcGrv(cEmpSPED,cFilSPED,cFileMsg,lMultEmp)
	Return .F.
endif

CriaTbls(0, @aArq, .T.)

//Apaga os diretorios de gravacao dos LOGs Temporarios
TSFDirLog(.F.,cFileLog)

SET DATE FORMAT "dd/mm/yyyy"

cTxtLog += "Importacao do arquivo concluida em: " + Dtoc(Date()) +" - "+ Time() + c_Enter
Conout("Importacao do arquivo concluida em: " + Dtoc(Date()) +" - "+ Time() + c_Enter)

GravaLog(cFileMsg,cTxtLog,cFileLocal,@cMsg,.T.,lAutoPRT)

MemoWrite(cFileMsg,"Importação Concluida." + cMsg)

If lNFDuplic
	cDuplicLog := cTxtLog+cDuplicLog            
	cLogProces:= StrTran(cLogProces,"_LOADPRT.log","")
	cLogNfDupl := cLogProces+"_NOTAS_DUPLICADAS.log"
	GenGrvLog(cDirProces,cLogNfDupl,cDuplicLog)	
	
	MemoWrite(cFileMsg,"Geração de Log de NF Duplicada Concluida." + cMsg) 	
EndIf	

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PTRegToAr ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Converte STRING separada por pipe (|) em array, para        ³±±
±±³          ³ gravacao no TSF.                                           ³±±
±±³          ³Valida o registro quanto ao tamanho e campos obrigatorios   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lOk -> Resultado da validacao efetuada no registro          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cLinha -> String com campos do registro separados por pipe  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PTRegtoAr(cLinha)

Local lOk		:= .T.
Local lVldObg	:= .T.
Local nX		:= 0
Local nPReg		:= 0
Local nPos1		:= At("|",cLinha)
Local nPos2		:= At("|",SubStr(cLinha,nPos1+1,len(cLinha)))
Local cField	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando array com os campos do registro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While nPos2 > 0
	cField := Alltrim(Substr(cLinha,nPos1+1,nPos2-1))
	AADD(aReg,cField)
	cLinha := Substr(cLinha,nPos2+1,len(cLinha))
	nPos1  := At("|",cLinha)
	nPos2  := At("|",SubStr(cLinha,nPos1+1,len(cLinha)))
EndDo
If AllTrim(aReg[1]) == "C500"
	AADD(aRegC500,aReg)
ElseIf AllTrim(aReg[1]) == "C700"
	AADD(aRegC700,aReg)
ElseIf AllTrim(aReg[1]) == "C195"
	AADD(aRegC195,aReg)
ElseIf AllTrim(aReg[1]) == "C176"
	AADD(aRegC176,aReg)
EndIf

nPReg := aScan (aRegVld, {|aX| Valtype(aX[1])=="C" .And. aX[1]==aReg[1]})

If nPReg > 0
	If !Empty(aReg[2])
		If len(aReg) >= aRegVld[nPReg][2]
			If lVldObg
				For nX := 3 to len(aRegVld[nPReg])
					If Empty(aReg[aRegVld[nPReg][nX][1]])
						AADD(aLogSPED,{nLinha,cReg,aRegVld[nPReg][nX][1],"Campo obrigatorio nao informado: " + aRegVld[nPReg][nX][2]})
						lOk := .F.
					EndIf
				Next
			EndIf
		Else
			AADD(aLogSPED,{nLinha,cReg,0,"Quantidade de campos do registro não confere com layout"})
			lOk := .F.
		EndIf
	Else
		AADD(aLogSPED,{nLinha,cReg,2,"Entidade nao informada"})
		lOk := .F.
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,0,"Registro invalido encontrado no arquivo"})
	lOk := .F.
EndIf

Return lOk

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CriaTbls ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria tabelas temporarias para importacao SPED - Protheus   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CriaTbls(nTipo, aArq, lCloseAll)

Local	aCmp :=	{}
Local	cArq :=	""
Local	nI	 :=	0
Local	nX	 := 0
Local 	aTPI := {{"99","GG"},{"07","MC"},{"00","ME"},{"09","MO"},{"01","MP"},{"04","PA"},{"06","PI"}}

//
If (nTipo==1)

	If Select("TPI")==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela de tipos de item³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmp :=	{}
		cAlias	:=	"TPI"
		aAdd (aCmp, {"CODSPED",	"C", 	002,		0})
		aAdd (aCmp, {"CODPRT",	"C", 	002,		0})
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "CODSPED")
		dbClearIndex()
		dbSetIndex(cArq+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
	   	aAdd (aArq, {cAlias, cArq})
	   	
	   	For nX := 1 to len(aTPI)
			RecLock("TPI", .T.)
			TPI->CODSPED	:= aTPI[nX][1]
			TPI->CODPRT		:= aTPI[nX][2]
			MsUnlock()
	   	Next nX
	EndIf

	If Select("TNT")==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela de Natureza SPED x TES³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmp :=	{}
		cAlias	:=	"TNT"
		aAdd (aCmp, {"CODNAT",	"C", 	015,		0})
		aAdd (aCmp, {"CODTES",	"C", 	003,		0})
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "CODNAT")
		dbClearIndex()
		dbSetIndex(cArq+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
	   	aAdd (aArq, {cAlias, cArq})
	EndIf
   	
	If Select("TPA")==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela de Participantes ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmp :=	{}
		cAlias	:=	"TPA"
		aAdd (aCmp, {"CODPART",	"C", 	060,		0})
		aAdd (aCmp, {"CODPROT",	"C", 	nTamClF,	0})
		aAdd (aCmp, {"LOJAPRT",	"C", 	nTamLoj,	0})
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "CODPART")
		dbClearIndex()
		dbSetIndex(cArq+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
	   	aAdd (aArq, {cAlias, cArq})
	EndIf

	If Select("TCL")==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela de Codigos de lancamento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmp :=	{}
		cAlias	:=	"TCL"
		aAdd (aCmp, {"CODOBS",	"C", 	015,		0})
		aAdd (aCmp, {"CODLAN",	"C", 	022,		0})
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "CODOBS")
		dbClearIndex()
		dbSetIndex(cArq+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
	   	aAdd (aArq, {cAlias, cArq})
	EndIf
    
	If Select("TNF")==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela dos documentos fiscais  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmp :=	{}
		cAlias	:=	"TNF"
		aAdd (aCmp, {"NFID"		,	"C",	060,	0})
		aAdd (aCmp, {"TPOPER"	,	"C",	001,	0})
		aAdd (aCmp, {"EMIT"		,	"C",	001,	0})
		aAdd (aCmp, {"TPPAGTO"	,	"C",	001,	0})
		aAdd (aCmp, {"IDPART"	,	"C",	060,	0})
		aAdd (aCmp, {"MODELO"	,	"C",	002,	0})
		aAdd (aCmp, {"ESPECIE"	,	"C",	005,	0})
		aAdd (aCmp, {"SITUAC"	,	"C",	003,	0})
		aAdd (aCmp, {"SERIE"	,	"C",	003,	0})
		aAdd (aCmp, {"NUMERO"	,	"C",	nTamDoc,0})
		aAdd (aCmp, {"CHVNFE"	,	"C",	044,	0})
		aAdd (aCmp, {"DTEMIS"	,	"D",	008,	0})
		aAdd (aCmp, {"DTES"		,	"D",	008,	0})
		aAdd (aCmp, {"VLRTOTAL"	,	"N",	Max(TamSx3("F1_VALBRUT")[1],TamSx3("F2_VALBRUT")[1]), Max(TamSx3("F1_VALBRUT")[2],TamSx3("F2_VALBRUT")[2])})
		aAdd (aCmp, {"VLRDESC"	,	"N",	Max(TamSx3("F1_DESCONT")[1],TamSx3("F2_DESCONT")[1]), Max(TamSx3("F1_DESCONT")[2],TamSx3("F2_DESCONT")[2])})
		aAdd (aCmp, {"VLRABAT"	,	"N",	018,	2})
		aAdd (aCmp, {"VLRMERC"	,	"N",	Max(TamSx3("F1_VALMERC")[1],TamSx3("F2_VALMERC")[1]), Max(TamSx3("F1_VALMERC")[2],TamSx3("F2_VALMERC")[2])})
		aAdd (aCmp, {"TPFRT"	,	"C",	001,	0})
		aAdd (aCmp, {"VLRFRT"	,	"N",	Max(TamSx3("F1_FRETE")[1],TamSx3("F2_FRETE")[1]), Max(TamSx3("F1_FRETE")[2],TamSx3("F2_FRETE")[2])})
		aAdd (aCmp, {"VLRSEG"	,	"N",	Max(TamSx3("F1_SEGURO")[1],TamSx3("F2_SEGURO")[1]), Max(TamSx3("F1_SEGURO")[2],TamSx3("F2_SEGURO")[2])})
		aAdd (aCmp, {"VLRDESP"	,	"N",	Max(TamSx3("F1_DESPESA")[1],TamSx3("F2_DESPESA")[1]), Max(TamSx3("F1_DESPESA")[2],TamSx3("F2_DESPESA")[2])})
		aAdd (aCmp, {"NFCODOBS"	,	"C",	015,	0})
		aAdd (aCmp, {"CTACONT"	,	"C",	060,	0})
		aAdd (aCmp, {"UF"		,	"C",	002,	0})
		aAdd (aCmp, {"CODCPL"	,	"C",	060,	0})
		aAdd (aCmp, {"TIPODOC"	,	"C",	001,	0})
		aAdd (aCmp, {"CLIFOR"	,	"C",	nTamClF,0})
		aAdd (aCmp, {"LOJA"		,	"C",	nTamLoj,0})
		aAdd (aCmp, {"PDV"		,	"C",	010,	0})
		aAdd (aCmp, {"COND"		,	"C",	003,	0})
		aAdd (aCmp, {"HORA"		,	"C",	005,	0})
		aAdd (aCmp, {"CANCELA",		"C",	001,	0})
		aAdd (aCmp, {"TRANSP",		"C",	nTamClF,0})
		aAdd (aCmp, {"PBRUTO",		"N",	TamSx3("F2_PBRUTO")[1],	TamSx3("F2_PBRUTO")[2]})
		aAdd (aCmp, {"PLIQUI",		"N",	TamSx3("F2_PLIQUI")[1],	TamSx3("F2_PBRUTO")[2]})
		aAdd (aCmp, {"NFORI",		"C",	nTamDoc,0})
		aAdd (aCmp, {"SERIORI",		"C",	003,	0})
		aAdd (aCmp, {"ESP1",		"C",	370,	0})
		aAdd (aCmp, {"ESP2",		"C",	370,	0})
		aAdd (aCmp, {"ESP3",		"C",	370,	0})
		aAdd (aCmp, {"ESP4",		"C",	370,	0})
		aAdd (aCmp, {"ESP5",		"C",	370,	0})
		aAdd (aCmp, {"ITEMORI",		"C",	004,	0})
		aAdd (aCmp, {"SERSAT",		"C",	015,	0})  
				
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "NFID")
		dbClearIndex()
		dbSetIndex(cArq+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
	   	aAdd (aArq, {cAlias, cArq})
	EndIf
    
	If Select("TIT")==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela dos itens dos documentos fiscais  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmp :=	{}
		cAlias	:=	"TIT"
		aAdd (aCmp, {"ITNFID"	,	"C",	060,	0})
		aAdd (aCmp, {"NUMITE"	,	"C",	004,	0})
		aAdd (aCmp, {"CODITE"	,	"C",	nTamPRD,0})
		aAdd (aCmp, {"DESCRC"	,	"C",	060,	0})
		aAdd (aCmp, {"QTD"		,	"N",	Max(TamSx3("D1_QUANT")[1],TamSx3("D2_QUANT")[1]), Max(TamSx3("D1_QUANT")[2],TamSx3("D2_QUANT")[2])})
		aAdd (aCmp, {"QTDCANC"	,	"N",	016,	2})
		aAdd (aCmp, {"UM"		,	"C",	002,	0})
		aAdd (aCmp, {"ITVLRMERC",	"N",	Max(TamSx3("D1_TOTAL")[1],TamSx3("D2_TOTAL")[1]), Max(TamSx3("D1_TOTAL")[2],TamSx3("D2_TOTAL")[2])})
		aAdd (aCmp, {"ITVLRTOT",	"N",	Max(TamSx3("D1_TOTAL")[1],TamSx3("D2_TOTAL")[1]), Max(TamSx3("D1_TOTAL")[2],TamSx3("D2_TOTAL")[2])})
		aAdd (aCmp, {"ITVLRUNIT",	"N",	Max(TamSx3("D1_VUNIT")[1],TamSx3("D2_PRCVEN")[1]), Max(TamSx3("D1_VUNIT")[2],TamSx3("D2_PRCVEN")[2])})
		aAdd (aCmp, {"ITVLRDESC",	"N",	018,	2})
		aAdd (aCmp, {"VLRCANC"	,	"N",	018,	2})
		aAdd (aCmp, {"VLRACR"	,	"N",	018,	2})
		aAdd (aCmp, {"MOVFIS"	,	"C",	001,	0})
		aAdd (aCmp, {"CFOP"		,	"C",	004,	0})
		aAdd (aCmp, {"ITCODNAT"	,	"C",	015,	0})
		aAdd (aCmp, {"LFICM"	,	"C",	001,	0})
		aAdd (aCmp, {"CONSUMO"	,	"C",	001,	0})
		aAdd (aCmp, {"LFTEMICMTX",	"C",	001,	0})
		aAdd (aCmp, {"TES"		,	"C",	003,	0})
		aAdd (aCmp, {"TPAPIPI"	,	"C",	001,	0})
		aAdd (aCmp, {"ENQIPI"	,	"C",	015,	0})
		aAdd (aCmp, {"QTDBSPIS"	,	"N",	018,	2})
		aAdd (aCmp, {"ALPISVLR"	,	"N",	018,	2})
		aAdd (aCmp, {"QTDBSCOF"	,	"N",	018,	2})
		aAdd (aCmp, {"ALCOFVLR"	,	"N",	018,	2})
		aAdd (aCmp, {"OUTVLR"	,	"N",	018,	2})
		aAdd (aCmp, {"ITREDBICM",	"N",	018,	2})
		aAdd (aCmp, {"TEMFECP"	,	"C",	001,	0})
		aAdd (aCmp, {"TEMFECPST",	"C",	001,	0})
		aAdd (aCmp, {"VALFECP"	,	"N",	018,	2})
		aAdd (aCmp, {"VFECPST"	,	"N",	018,	2})
		aAdd (aCmp, {"ITCTACONT",	"C",	060,	0})
		aAdd (aCmp, {"CODMUN"	,	"C",	007,	0})
		aAdd (aCmp, {"ITBASEICM",	"N",	018,	2})
		aAdd (aCmp, {"CSTICM"	,	"C",	003,	0})
		aAdd (aCmp, {"CSTIPI"	,	"C",	002,	0})
		aAdd (aCmp, {"CSTPIS"	,	"C",	002,	0})
		aAdd (aCmp, {"CSTCOF"	,	"C",	002,	0})
		aAdd (aCmp, {"ALIQICM"	,	"N",	006,	2})
		aAdd (aCmp, {"ITVALICM"	,	"N",	018,	2})
		aAdd (aCmp, {"ITBAICMST",	"N",	018,	2})
		aAdd (aCmp, {"ITVLICMST",	"N",	018,	2})
		aAdd (aCmp, {"ITBASEIPI",	"N",	018,	2})
		aAdd (aCmp, {"ALIQIPI"	,	"N",	006,	2})
		aAdd (aCmp, {"ITVALIPI"	,	"N",	018,	2})
		aAdd (aCmp, {"ITBASEISS",	"N",	018,	2})
		aAdd (aCmp, {"ALIQISS"	,	"N",	006,	2})
		aAdd (aCmp, {"ITVALISS"	,	"N",	018,	2})
		aAdd (aCmp, {"ITBASEPIS",	"N",	018,	2})
		aAdd (aCmp, {"ALIQPIS"	,	"N",	006,	2})
		aAdd (aCmp, {"ITVALPIS"	,	"N",	018,	2})
		aAdd (aCmp, {"ITBAPISST",	"N",	018,	2})
		aAdd (aCmp, {"ALQPISST"	,	"N",	006,	2})
		aAdd (aCmp, {"ITVLPISST",	"N",	018,	2})
		aAdd (aCmp, {"ITBASECOF",	"N",	018,	2})
		aAdd (aCmp, {"ALIQCOF"	,	"N",	006,	2})
		aAdd (aCmp, {"ITVALCOF"	,	"N",	018,	2})
		aAdd (aCmp, {"ITBACOFST",	"N",	018,	2})
		aAdd (aCmp, {"ALQCOFST"	,	"N",	006,	2})
		aAdd (aCmp, {"ITVLCOFST",	"N",	018,	2})
		aAdd (aCmp, {"ITBASEIR"	,	"N",	018,	2})
		aAdd (aCmp, {"ALQIR"	,	"N",	006,	2})
		aAdd (aCmp, {"ITVALIR"	,	"N",	018,	2})
		aAdd (aCmp, {"ITBAPREV",	"N",	018,	2})
		aAdd (aCmp, {"ALQPREV"	,	"N",	006,	2})
		aAdd (aCmp, {"ITVALPREV",	"N",	018,	2})
		aAdd (aCmp, {"ITBACSLL",	"N",	018,	2})
		aAdd (aCmp, {"ALQCSLL"	,	"N",	006,	2})
		aAdd (aCmp, {"ITVALCSLL",	"N",	018,	2})
		aAdd (aCmp, {"ESP1",		"C",	370,	0})
		aAdd (aCmp, {"ESP2",		"C",	370,	0})
		aAdd (aCmp, {"ESP3",		"C",	370,	0})
		aAdd (aCmp, {"ESP4",		"C",	370,	0})
		aAdd (aCmp, {"ESP5",		"C",	370,	0})
		aAdd (aCmp, {"CODCCUS",		"C",	060,	0})
		aAdd (aCmp, {"ALIQSOL"	,	"N",	006,	2})
		
		if nD2SITTRIB > 0
			aAdd (aCmp, {"D2SITTRIB",	"C",	TamSx3("D2_SITTRIB")[1], 0})
		endif
		aAdd (aCmp, {"PREDIC",		"N",	005,	2})
		aAdd (aCmp, {"LFOUTRICM",	"N",	018,	2})
		aAdd (aCmp, {"BASNDES"	,	"N",	018,	2})
		aAdd (aCmp, {"ICMNDES"	,	"N",	018,	2})
		
		cArq    := CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq		, "ITNFID+NUMITE")
		IndRegua (cAlias, cArq+"2"	, "ITNFID+CFOP+STR(ALIQICM,6,2)")
		DbClearIndex()
		DbSetIndex(cArq+OrdBagExt())
		DbSetIndex(cArq+"2"+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
		aAdd (aArq, {cAlias, cArq})
	EndIf
	
	If Select("TIP")==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela dos impostos dos documentos fiscais  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmp :=	{}
		cAlias	:=	"TIP"
		aAdd (aCmp, {"IPNFID"	,	"C",	060,	0})
		aAdd (aCmp, {"IPNUMITE"	,	"C",	004,	0})
		aAdd (aCmp, {"TPTRIB"	,	"C",	002,	0})
		aAdd (aCmp, {"CST"		,	"C",	003,	0})
		aAdd (aCmp, {"ALIQ"		,	"N",	006,	2})
		aAdd (aCmp, {"BASE"		,	"N",	018,	2})
		aAdd (aCmp, {"VLR"		,	"N",	018,	2})
		aAdd (aCmp, {"BASNDES"	,	"N",	018,	2})
		aAdd (aCmp, {"ICMNDES"	,	"N",	018,	2})
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "IPNFID+IPNUMITE+TPTRIB")
		dbClearIndex()
		dbSetIndex(cArq+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
	   	aAdd (aArq, {cAlias, cArq})
	EndIf
   	
	If Select("RDZ")==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela de arquivos de redução Z             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmp :=	{}
		cAlias	:=	"RDZ"
		aAdd (aCmp, {"DTMOVTO"	,	"D",	008,	0})
		aAdd (aCmp, {"NUMERO"	,	"C",	006,	0})
		aAdd (aCmp, {"PDV"		,	"C",	010,	0})
		aAdd (aCmp, {"SERPDV"	,	"C",	020,	0})
		aAdd (aCmp, {"NUMREDZ"	,	"C",	005,	0})
		aAdd (aCmp, {"GTINI"	,	"N",	018,	2})
		aAdd (aCmp, {"GTFINAL"	,	"N",	018,	2})
		aAdd (aCmp, {"NUMINI"	,	"C",	nTamDoc,0})
		aAdd (aCmp, {"NUMFIM"	,	"C",	nTamDoc,0})
		aAdd (aCmp, {"CANCEL"	,	"N",	008,	2})
		aAdd (aCmp, {"VALCON"	,	"N",	014,	2})
		aAdd (aCmp, {"SUBTRIB"	,	"N",	014,	2})
		aAdd (aCmp, {"DESC"		,	"N",	014,	2})
		aAdd (aCmp, {"ISENTO"	,	"N",	014,	2})
		aAdd (aCmp, {"NTRIB"	,	"N",	014,	2})
		aAdd (aCmp, {"COO"		,	"C",	006,	0})
		aAdd (aCmp, {"OUTROSR"	,	"N",	014,	2})
		aAdd (aCmp, {"IMPDEBT"	,	"N",	014,	2})
		aAdd (aCmp, {"ISS"		,	"N",	014,	2})
		aAdd (aCmp, {"CRO"		,	"C",	003,	0})
		//Adiciona campos referentes as aliquotas
		dbSelectArea("SX3")
		dbSetOrder(2)
		MsSeek("FI_BAS")
		Do While SubStr(SX3->X3_CAMPO,1,6) == "FI_BAS" .And. !SX3->(Eof())
			cCampo := Alltrim(SubStr(SX3->X3_CAMPO,4,7))
			aAdd(aCmp,{cCampo,	"N",	014,	2})
			aAdd(aAliqZ,cCampo)
			SX3->(dbSkip())
		Enddo
		
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "PDV+DTOS(DTMOVTO)+NUMREDZ")
		dbClearIndex()
		dbSetIndex(cArq+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
	   	aAdd (aArq, {cAlias, cArq})
	EndIf
   	
	If Select("CFR")==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela dos complementos de frete            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmp :=	{}
		cAlias	:=	"CFR"
		aAdd (aCmp, {"FRNFID"	,	"C",	060,	0})
		aAdd (aCmp, {"TIPTRA"	,	"C",	001,	0})
		aAdd (aCmp, {"DEVFRE"	,	"C",	001,	0})
		aAdd (aCmp, {"CODCLREM"	,	"C",	nTamClF,0})
		aAdd (aCmp, {"LOJCLREM"	,	"C",	nTamLoj,0})
		aAdd (aCmp, {"CODCLDES"	,	"C",	nTamClF,0})
		aAdd (aCmp, {"LOJCLDES"	,	"C",	nTamLoj,0})
		aAdd (aCmp, {"CODCLCON"	,	"C",	nTamClF,0})
		aAdd (aCmp, {"LOJCLCON"	,	"C",	nTamLoj,0})
		aAdd (aCmp, {"CODCLDPC"	,	"C",	nTamClF,0})
		aAdd (aCmp, {"LOJCLDPC"	,	"C",	nTamLoj,0})
		aAdd (aCmp, {"CODCLCAL"	,	"C",	nTamClF,0})
		aAdd (aCmp, {"LOJCLCAL"	,	"C",	nTamLoj,0})
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "FRNFID")
		dbClearIndex()
		dbSetIndex(cArq+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
	   	aAdd (aArq, {cAlias, cArq})
	EndIf
	
	If Select("NFC")==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela dos complementos de frete            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmp :=	{}
		cAlias	:=	"NFC"
		aAdd (aCmp, {"NCNFID"	,	"C",	060,	0})
		aAdd (aCmp, {"NCDOC"	,	"C",	nTamDoc,0})
		aAdd (aCmp, {"NCSERIE"	,	"C",	003,	0})
		aAdd (aCmp, {"CODPRO"	,	"C",	nTamPRD,0})
		aAdd (aCmp, {"NCEMIS"	,	"D",	008,	0})
		aAdd (aCmp, {"QTDVOL"	,	"N",	016,	2})
		aAdd (aCmp, {"PESO"		,	"N",	016,	2})
		aAdd (aCmp, {"NCVALOR"	,	"N",	018,	2})
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "NCNFID")
		dbClearIndex()
		dbSetIndex(cArq+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
	   	aAdd (aArq, {cAlias, cArq})
	EndIf
   	
	If Select("TC111")==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela dos PROCESSO REFERENCIADO da NF (Reg. C111)      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmp :=	{}
		cAlias	:=	"TC111"
		aAdd (aCmp, {"C111NFID",	"C",	060,		0})
		aAdd (aCmp, {"CODCOMPL"	,	"C",	006,		0})
		aAdd (aCmp, {"CODCOMPTXT",	"C",	006,		0})
		aAdd (aCmp, {"CODTEXTTXT",	"C",	100,		0})
		aAdd (aCmp, {"INDORI",		"C",	001,		0})
		aAdd (aCmp, {"NUMPROC",		"C",	015,		0})
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "C111NFID")
		dbClearIndex()
		dbSetIndex(cArq+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
	   	aAdd (aArq, {cAlias, cArq})
	EndIf   	
   	
	If Select("TC112")==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela dos Documentos de Arrecadacao da NF (Reg. C112)  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmp :=	{}
		cAlias	:=	"TC112"
		aAdd (aCmp, {"C112NFID",	"C",	060,		0})
		aAdd (aCmp, {"CODCOMPL"	,	"C",	006,		0})
		aAdd (aCmp, {"NUMGUIA"	,	"C",	nTamGuia,	0})
		aAdd (aCmp, {"UF"		,	"C",	002,		0})
		aAdd (aCmp, {"AUTENT"	,	"C",	nTamAutent,	0})
		aAdd (aCmp, {"VALOR"	,	"N",	014,		2})
		aAdd (aCmp, {"DTVENC"	,	"D",	008,		0})
		aAdd (aCmp, {"IE"		,	"C",	014,		0})
		aAdd (aCmp, {"DTARREC"	,	"D",	008,		0})
		aAdd (aCmp, {"BANCO"	,	"C",	003,		0})
		aAdd (aCmp, {"AGENCIA"	,	"C",	005,		0})
		aAdd (aCmp, {"CODCOMPTXT",	"C",	006,		0})
		aAdd (aCmp, {"CODTEXTTXT",	"C",	100,		0})
		aAdd (aCmp, {"NUMCONV",		"C",	030,		0})
		aAdd (aCmp, {"DTPAGTO",		"D",	008,		0})
		aAdd (aCmp, {"TIPOIMP",		"C",	TamSx3("F6_TIPOIMP")[1],		0})
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "C112NFID")
		dbClearIndex()
		dbSetIndex(cArq+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
	   	aAdd (aArq, {cAlias, cArq})
	EndIf
	
	If Select("TC113")==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela dos DOCUMENTO FISCAL REFERENCIADO da NF (Reg. C113)  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmp :=	{}
		cAlias	:=	"TC113"
		aAdd (aCmp, {"C113NFID",		"C",	060,		0})
		aAdd (aCmp, {"CODCOMPL"	,	"C",	006,		0})
		aAdd (aCmp, {"CODCOMPTXT",	"C",	006,		0})
		aAdd (aCmp, {"CODTEXTTXT",	"C",	100,		0})
		aAdd (aCmp, {"DOCREF",		"C",	nTamDoc,	0})
		aAdd (aCmp, {"SERREF",		"C",	003,		0})
		aAdd (aCmp, {"CLIFORREF",	"C",	nTamClF,	0})
		aAdd (aCmp, {"LOJAREF",		"C",	nTamLoj,	0})
		aAdd (aCmp, {"ITEMREF",		"C",	004,   	0})
		aAdd (aCmp, {"CLIORIREF",	"C",	nTamClF,	0})
		aAdd (aCmp, {"ITEMNF",		"C",	004,		0})
		aAdd (aCmp, {"CHVNFE",		"C",	044,		0})
		
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "C113NFID")
		dbClearIndex()
		dbSetIndex(cArq+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
	   	aAdd (aArq, {cAlias, cArq})
	EndIf
	
	If Select("TC114")==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela de CUPOM FISCAL REFERENCIADO da NF (Reg. C114)  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmp :=	{}
		cAlias	:=	"TC114"
		aAdd (aCmp, {"C114NFID",	"C",	060,		0})		
		aAdd (aCmp, {"CODCOMPL"	,	"C",	006,		0})
		aAdd (aCmp, {"CODCOMPTXT",	"C",	006,		0})
		aAdd (aCmp, {"CODTEXTTXT",	"C",	100,		0})
		aAdd (aCmp, {"DOCREF",		"C",	nTamDoc,	0})
		aAdd (aCmp, {"SERREF",		"C",	003,		0})
		aAdd (aCmp, {"CLIFORREF",	"C",	nTamClF,	0})
		aAdd (aCmp, {"LOJAREF",		"C",	nTamLoj,	0})
		aAdd (aCmp, {"ECFFAB",		"C",	020,		0})
		aAdd (aCmp, {"ECFCXA",		"C",	010,		0})
		aAdd (aCmp, {"ITEMREF",		"C",	004,		0})
		aAdd (aCmp, {"ITEMNF",		"C",	004,		0})
		
		
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "C114NFID")
		dbClearIndex()
		dbSetIndex(cArq+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
	   	aAdd (aArq, {cAlias, cArq})
	EndIf
   	
	If Select("TC115")==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela de LOCAL DE COLETA / ENTREGA da NF (Reg. C115)  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmp :=	{}
		cAlias	:=	"TC115"
		aAdd (aCmp, {"C115NFID",	"C",	060,		0})
		aAdd (aCmp, {"CODCOMPL"	,	"C",	006,		0})
		aAdd (aCmp, {"CODCOMPTXT",	"C",	006,		0})
		aAdd (aCmp, {"CODTEXTTXT",	"C",	100,		0})
		aAdd (aCmp, {"TIPTRANSP",	"C",	001,		0})
		aAdd (aCmp, {"CLIFORCOL",	"C",	nTamClF,	0})
		aAdd (aCmp, {"LOJACOL",		"C",	nTamLoj,	0})
		aAdd (aCmp, {"CLIFORENT",	"C",	nTamClF,	0})
		aAdd (aCmp, {"LOJAENT",		"C",	nTamLoj,	0})
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "C115NFID")
		dbClearIndex()
		dbSetIndex(cArq+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
	   	aAdd (aArq, {cAlias, cArq})
	EndIf
	
	if Select("TC805") == 0
		//-----------------------------------------------------------------------------
		//³Tabela - CT-e CONHECIMENTO DE TRANSPORTE ELETRONICO (MODELO 57) (Reg. C805)| 
		//-----------------------------------------------------------------------------
		aCmp :={}
		cAlias := "TC805"
		aAdd (aCmp, {"C805NFID"	,"C",60,0})
		aAdd (aCmp, {"CHVCTE"		,"C",44,0})
		aAdd (aCmp, {"TPCTE"		,"C",01,0})
		aAdd (aCmp, {"CHVCTEREF"	,"C",44,0})
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "C805NFID")
		dbClearIndex()
		dbSetIndex(cArq+OrdBagExt())
		DbSelectArea (cAlias)
		dbSetOrder(1)
	   	aAdd (aArq, {cAlias, cArq})		
	endif
Else
	For nI := 1 To Len (aArq)
		If lCloseAll .Or. (!lCloseAll .And. aArq[nI][1]$"TNF/TIT/TIP/RDZ/CFR/NFC/TC111/TC112/TC113/TC114/TC115")
			DbSelectArea (aArq[nI][1])
			(aArq[nI][1])->(DbCloseArea ())
			Ferase (aArq[nI][2]+GetDBExtension ())
			Ferase (aArq[nI][2]+OrdBagExt ())
			If File(aArq[nI][2]+"2"+OrdBagExt ())
				Ferase (aArq[nI][2]+"2"+OrdBagExt ())
			EndIf
		EndIf
	Next nI
	aArq := {}
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0150  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             IDENTIFICACAO DOS PARTICIPANTES                ³±±
±±³          ³- Leitura do Registro 0150                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTReg0150()

Local cEst		:= ""
Local aCab		:= {}
Local cCliFor 	:= ""
Local cLJCliFor := ""

If !TPA->(dbSeek (Padr(aReg[3],60)))
	//Gravacao Alias temporario para relacionamento
	RecLock("TPA", .T.)
	TPA->CODPART	:= aReg[3]
	TPA->CODPROT	:= aReg[21]
	TPA->LOJAPRT	:= aReg[22]
	MsUnLock()
	
	//Gravacao Protheus
	If aReg[20] $ "01#02" .And. (Empty(aReg[21]) .Or. Empty(aReg[22]))
		AADD(aLogSPED,{nLinha,cReg,21,"Obrigatorio informar codigo/loja para cliente/fornecedor"})
	Else
		cCliFor 	:= PADR(aReg[21],nTamClF)
		cLJCliFor 	:= PADR(aReg[22],nTamLoj)
		
		If aReg[20] == "01"		// Cliente
			
			aadd(aCab,{"A1_COD",cCliFor,Nil})
			aadd(aCab,{"A1_LOJA",cLJCliFor,Nil})
			aadd(aCab,{"A1_NOME",aReg[4],Nil})
			aadd(aCab,{"A1_NREDUZ",IIf(Empty(aReg[24]),Substr(aReg[4],1,20),aReg[24]),Nil})
			aadd(aCab,{"A1_CODPAIS",aReg[5],Nil})
			If (!Empty(aReg[5]) .And. !("1058"$aReg[5])) .Or. (aReg[23] == "X")
				//Se nao for Brasil
				cEst := "EX"
				aadd(aCab,{"A1_EST",cEst,Nil})
				aadd(aCab,{"A1_MUN",aReg[26],Nil})
			Else
				//Verifica codigo de municipio
				If !Empty(aReg[10]) .And. len(aReg[10]) == 7
					cEst := SPEDRetEst(Substr(aReg[10],1,2))
					aadd(aCab,{"A1_EST",cEst,Nil})
					aadd(aCab,{"A1_COD_MUN",Substr(aReg[10],3,5),Nil})
					//aadd(aCab,{"A1_MUN := POSICIONE('CC2',1,xFilial('CC2')+cEst+Substr(aReg[10],3,5),'CC2_MUN')
				ElseIf !Empty(aReg[26])
					aadd(aCab,{"A1_MUN",aReg[26],Nil})
				EndIf
			EndIf
			If Empty(aReg[6])
				aadd(aCab,{"A1_CGC",aReg[7],Nil})
				aadd(aCab,{"A1_PESSOA","F",Nil})
			Else
				aadd(aCab,{"A1_CGC",aReg[6],Nil})
				aadd(aCab,{"A1_PESSOA","J",Nil})
				cCliOrig := aReg[6]
			EndIf
			aadd(aCab,{"A1_INSCR",aReg[8],Nil})
			aadd(aCab,{"A1_SUFRAMA",aReg[9],Nil})
			aadd(aCab,{"A1_END",aReg[11] + IIF(Empty(aReg[12]),", S/N",", "+ aReg[12]),Nil})
			aadd(aCab,{"A1_BAIRRO",aReg[13],Nil})
			aadd(aCab,{"A1_COMPLEM",aReg[14],Nil})
			aadd(aCab,{"A1_CEP",aReg[15],Nil})
			aadd(aCab,{"A1_DDD",Substr(aReg[16],1,2),Nil})
			aadd(aCab,{"A1_TEL",Substr(aReg[16],3,8),Nil})
			aadd(aCab,{"A1_FAX",aReg[17],Nil})
			aadd(aCab,{"A1_EMAIL",aReg[18],Nil})
			aadd(aCab,{"A1_TIPO",aReg[23],Nil})
			If !Empty(aReg[25])
				aadd(aCab,{"A1_NATUREZ",aReg[25],Nil})
			EndIf
			If !Empty(aReg[27])
				aadd(aCab,{"A1_INSCRM",aReg[27],Nil})
			EndIf
			If !Empty(aReg[28])
				aadd(aCab,{"A1_CODMUN",aReg[28],Nil})
			EndIf
			
			aAdd(aTSFClient,{nLinha,cReg,0,aCab})
			
		ElseIf aReg[20] == "02"	// Fornecedor
			
			aadd(aCab,{"A2_COD",cCliFor,Nil})
			aadd(aCab,{"A2_LOJA",cLJCliFor,Nil})
			aadd(aCab,{"A2_NOME",aReg[4],Nil})
			aadd(aCab,{"A2_NREDUZ",IIf(Empty(aReg[24]),Substr(aReg[4],1,20),aReg[24]),Nil})
			aadd(aCab,{"A2_CODPAIS",aReg[5],Nil})
			If (!Empty(aReg[5]) .And. !("1058"$aReg[5]))
				//Se nao for Brasil
				cEst := "EX"
				aadd(aCab,{"A2_EST",cEst,Nil})
				aadd(aCab,{"A2_MUN",aReg[26],Nil})
			Else
				//Verifica codigo de municipio
				If !Empty(aReg[10]) .And. len(aReg[10]) == 7
					cEst := SPEDRetEst(Substr(aReg[10],1,2))
					aadd(aCab,{"A2_EST",cEst,Nil})
					aadd(aCab,{"A2_COD_MUN",Substr(aReg[10],3,5),Nil})
					//aadd(aCab,{"A2_MUN := POSICIONE('CC2',1,xFilial('CC2')+cEst+Substr(aReg[10],3,5),'CC2_MUN')
				ElseIf !Empty(aReg[26])
					aadd(aCab,{"A2_MUN",aReg[26],Nil})
				EndIf
			EndIf
			If Empty(aReg[6])
				aadd(aCab,{"A2_CGC",aReg[7],Nil})
				aadd(aCab,{"A2_TIPO","F",Nil})
			Else
				aadd(aCab,{"A2_CGC",aReg[6],Nil})
				aadd(aCab,{"A2_TIPO","J",Nil})
			EndIf
			aadd(aCab,{"A2_INSCR",aReg[8],Nil})
			aadd(aCab,{"A2_END",aReg[11] + IIF(Empty(aReg[12]),", S/N",", "+ aReg[12]),Nil})
			aadd(aCab,{"A2_BAIRRO",aReg[13],Nil})
			aadd(aCab,{"A2_COMPLEM",aReg[14],Nil})
			aadd(aCab,{"A2_CEP",aReg[15],Nil})
			aadd(aCab,{"A2_DDD",Substr(aReg[16],1,2),Nil})
			aadd(aCab,{"A2_TEL",Substr(aReg[16],3,8),Nil})
			aadd(aCab,{"A2_FAX",aReg[17],Nil})
			aadd(aCab,{"A2_EMAIL",aReg[18],Nil})
			If !Empty(aReg[25])
				aadd(aCab,{"A2_NATUREZ",aReg[25],Nil})
			EndIf
			If !Empty(aReg[27])
				aadd(aCab,{"A2_INSCRM",aReg[27],Nil})
			EndIf
			If !Empty(aReg[28])
				aadd(aCab,{"A2_CODMUN",aReg[28],Nil})
			EndIf

			aAdd(aTSFFornec,{nLinha,cReg,0,aCab})
			
		ElseIf aReg[20] == "03"	// Transportadora
			
			aadd(aCab,{"A4_EMAIL",aReg[18],Nil})
			aadd(aCab,{"A4_COD",PADR(aReg[21],nTamSA4),Nil})
			aadd(aCab,{"A4_NOME",aReg[4],Nil})
			aadd(aCab,{"A4_NREDUZ",IIf(Empty(aReg[24]),Substr(aReg[4],1,20),aReg[24]),Nil})
			aadd(aCab,{"A4_CODPAIS",aReg[5],Nil})
			If Empty(aReg[6])
				aadd(aCab,{"A4_CGC",aReg[7],Nil})
			Else
				aadd(aCab,{"A4_CGC",aReg[6],Nil})
			EndIf
			If (!Empty(aReg[5]) .And. !("1058"$aReg[5]))
				//Se nao for Brasil
				cEst := "EX"
				aadd(aCab,{"A4_EST",cEst,Nil})
				aadd(aCab,{"A4_MUN",aReg[26],Nil})
			Else
				//Verifica codigo de municipio
				If !Empty(aReg[10]) .And. len(aReg[10]) == 7 .And. SA4->(FieldPos("A4_COD_MUN")) > 0
					
					cEst := SPEDRetEst(Substr(aReg[10],1,2))
					aadd(aCab,{"A4_EST",cEst,Nil})
					aadd(aCab,{"A4_COD_MUN",Substr(aReg[10],3,5),Nil})
					aadd(aCab,{"A4_MUN",POSICIONE('CC2',1,xFilial('CC2')+cEst+Substr(aReg[10],3,5),'CC2_MUN'),Nil})
				ElseIf !Empty(aReg[26])
					aadd(aCab,{"A4_MUN",aReg[26],Nil})
				EndIf
			EndIf
			aadd(aCab,{"A4_INSEST",aReg[8],Nil})
			aadd(aCab,{"A4_SUFRAMA",aReg[9],Nil})
			aadd(aCab,{"A4_END",aReg[11] + IIF(Empty(aReg[12]),", S/N",", "+ aReg[12]),Nil})
			aadd(aCab,{"A4_BAIRRO",aReg[13],Nil})
			aadd(aCab,{"A4_COMPLEM",aReg[14],Nil})
			aadd(aCab,{"A4_CEP",aReg[15],Nil})
			aadd(aCab,{"A4_DDD",Substr(aReg[16],1,2),Nil})
			aadd(aCab,{"A4_TEL",Substr(aReg[16],3,8),Nil})
			aadd(aCab,{"A4_EMAIL",aReg[18],Nil})
			
			aAdd(aTSFTransp,{nLinha,cReg,0,aCab})
			
		ElseIf aReg[20] == "04"	// Contabilista
			
			aadd(aCab,{"CVB_CODCTB",PADR(aReg[21],nTamCtb),Nil})
			aadd(aCab,{"CVB_NOME",aReg[4],Nil})
			aadd(aCab,{"CVB_CGC",aReg[6],Nil})
			aadd(aCab,{"CVB_CPF",aReg[7],Nil})
			If !Empty(aReg[10]) .And. CVB->(FieldPos("CVB_CODMUN")) > 0
				cEst := SPEDRetEst(Substr(aReg[10],1,2))
				aadd(aCab,{"CVB_CODMUN",Substr(aReg[10],3,5),Nil})
				aadd(aCab,{"CVB_UF",cEst,Nil})
			EndIf
			aadd(aCab,{"CVB_END	",aReg[11] + IIF(Empty(aReg[12]),", S/N",", "+ aReg[12]),Nil})
			aadd(aCab,{"CVB_BAIRRO",aReg[13],Nil})
			aadd(aCab,{"CVB_COMPL",aReg[14],Nil})
			aadd(aCab,{"CVB_CEP",aReg[15],Nil})
			aadd(aCab,{"CVB_TEL",aReg[16],Nil})
			aadd(aCab,{"CVB_FAX",aReg[17],Nil})
			aadd(aCab,{"CVB_EMAIL",aReg[18],Nil})
			aadd(aCab,{"CVB_CRC",aReg[19],Nil})
			
			aAdd(aTSFContab,{nLinha,cReg,0,aCab})
			
		Else
			AADD(aLogSPED,{nLinha,cReg,20,"Tipo de participante invalido: " + aReg[20]})
		EndIf
	EndIf
	
EndIf

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0190  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³       TABELA DE IDENTIFICACAO DAS UNIDADES DE MEDIDA       ³±±
±±³          ³- Leitura do Registro 0190                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTReg0190()

Local aCab		:= {}
Local cErroAuto	:= ""

If !SAH->(DbSeek(xFilial("SAH")+PADR(aReg[3],2) ))
	aadd(aCab,{"AH_UNIMED",aReg[3],Nil})
	aadd(aCab,{"AH_UMRES",aReg[4],Nil})
	aadd(aCab,{"AH_DESCPO",aReg[4],Nil})
	Begin Transaction
		lMsErroAuto := .F.
		SAH->(QIEA030(aCab))
		If !lMsErroAuto
			AADD(aLogSPED,{nLinha,cReg,0,"Unidade de Medida "+Alltrim(aReg[3])+" sincronizada com sucesso"})
		Else
			//Gravacao do log de erro
			cErroAuto := MostraErro()
			AADD(aLogSPED,{nLinha,cReg,0,"Unidade de Medida "+Alltrim(aReg[3])+" não sincronizada:"})
			AADD(aLogSPED,cErroAuto)
		EndIf
	End Transaction
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0195  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                       TIPOS DE ITEM                        ³±±
±±³          ³- Leitura do Registro 0195                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTReg0195()

If !TPI->(dbSeek(PADR(aReg[3],2)))
	RecLock("TPI", .T.)
	TPI->CODSPED	:= aReg[3]
	TPI->CODPRT		:= aReg[4]
	MsUnLock()
	If !SX5->(dbSeek(xFilial("SX5")+"02"+PADR(aReg[4],6)))
		RecLock("SX5", .T.)
		SX5->X5_FILIAL	:= xFilial("SX5")
		SX5->X5_TABELA	:= "02"
		SX5->X5_CHAVE	:= aReg[4]
		SX5->X5_DESCRI	:= aReg[5]
		SX5->X5_DESCSPA	:= aReg[5]
		SX5->X5_DESCENG	:= aReg[5]
		MsUnLock()
	EndIf
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0200  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             TABELA DE IDENTIFICACAO DO ITEM                ³±±
±±³          ³- Leitura do Registro 0200                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTReg0200()

Local cTipo		:=	Alltrim(aReg[7])
Local aCab		:= {}
Local lInclui	:= .T.
Local lOk   	:= .F.
Local cErroAuto	:= ""
Local aTipo		:=	{ {"ME","00"},;
					  {"MP","01"},;
					  {"PI","06"},;
					  {"PA","04"},;
					  {"MC","07"},;
					  {"MO","09"} }
					  
Local cCodProd 	:= PADR(aReg[3],nTamPRD)
						  
If !TPI->(dbSeek(PADR(cTipo,2)))
	//Ponto de entrada para o usuario relacionar tipos de produto criados
	//com o codigo da tabela de tipos do ATO COTEPE 09/2008 (layout SPED Fiscal)
	If ExistBlock("SPDFIS001")
		aTipo := ExecBlock("SPDFIS001", .F., .F., {aTipo})
	EndIf
	//
	nTipo := ASCAN(aTipo,{|x| x[2]==cTipo})
	If nTipo > 0
		cTipo := aTipo[nTipo][1]
		lOk   := .T.
	EndIf
Else
	cTipo := TPI->CODPRT
	lOk   := .T.
EndIf
	
If lOk
	aReg[7] := cTipo
	aAdd(aTSFRg0200,{nLinha,cReg,0,aReg})
Else
	AADD(aLogSPED,{nLinha,cReg,7,"Tipo nao relacionado no registro 0195: " + cTipo + ". O produto " + Alltrim(cCodProd) + " nao sera importado"})
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0400  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³     TABELA DE IDENTIFICACAO DAS NATUREZAS DE OPERACAO      ³±±
±±³          ³- Leitura do Registro 0400                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTReg0400()

If !TNT->(dbSeek (PADR(aReg[3],15)))
	RecLock("TNT", .T.)
	TNT->CODNAT		:= aReg[3]
	TNT->CODTES		:= aReg[5]
	MsUnLock()
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC400  ³ Autor ³ Cesar A. Bianchi      ³ Data ³ 18/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³     TABELA DE IDENTIFICACAO DAS ESTACOES SIGALOJA	      ³±±
±±³          ³       	         (EQUIPAMENTOS ECF)                       ³±±
±±³          ³- Leitura do Registro C400                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC400()

dbSelectArea('SLG')
SLG->(dbSetOrder(1))

If !SLG->(dbSeek (xFilial('SLG')+PADR(aReg[3],3)))
	RecLock("SLG", .T.)
	SLG->LG_FILIAL		:= xFilial('SLG')
	SLG->LG_CODIGO  	:= aReg[3]
	SLG->LG_NOME		:= aReg[4]	
	SLG->LG_IMPFISC 	:= aReg[5]
	SLG->LG_PDV			:= aReg[6]
	SLG->LG_SERIE		:= aReg[7]
	SLG->LG_TAMSER		:= aReg[8]	
	SLG->LG_PORTIF 		:= "COM1"
	If SLG->(FieldPos('LG_SERPDV')) > 0
		SLG->LG_SERPDV := aReg[9]	
	endif
	SLG->(MsUnLock())	
else
	//Se estacao ja existe, atualiza somente os campos SERIE E TAM COO?
	RecLock("SLG", .F.)
	SLG->LG_SERIE		:= aReg[7]
	SLG->LG_TAMSER		:= aReg[8]		
	SLG->(MsUnLock())	
	
	iF SLG->LG_SERPDV <> aReg[9]	
		AADD(aLogSPED,{nLinha,cReg,09,"Série PDV diferente da base.Valor Arq. "+aReg[9]+" Valor Base " + SLG->LG_SERPDV})
	endif
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0450  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³         INFORMACAO COMPLEMETAR DO DOCUMENTO FISCAL         ³±±
±±³          ³- Leitura do Registro 0450                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTReg0450()

If CCE->(dbSeek (xFilial("CCE")+PADR(aReg[3],6)))
	RecLock("CCE", .F.)
Else
	RecLock("CCE", .T.)
	CCE->CCE_FILIAL		:= xFilial("CCE")
	CCE->CCE_COD		:= aReg[3]
EndIf
CCE->CCE_DESCR		:= aReg[4]
MsUnLock()

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0460  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³              OBSERVACOES DO DOCUMENTO FISCAL               ³±±
±±³          ³- Leitura do Registro 0460                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTReg0460()

If TCL->(dbSeek (PADR(aReg[3],15)))
	RecLock("TCL", .F.)
Else
	RecLock("TCL", .T.)
	TCL->CODOBS		:= aReg[3]
EndIf
TCL->CODLAN		:= aReg[5]
MsUnLock()

Return .T.   


//-----------------------------------------------------------------------
/*/{Protheus.doc} Reg0500
TABELA DE PLANO DE CONTAS CONTABEIS
- Leitura do Registro 0500

@author Simone dos Santos de Oliveira
@since  19.07.2011
@version 1.0 

@obs   		
/*/
//-----------------------------------------------------------------------
Function PTReg0500()

dbSelectArea('CT1')
CT1->(dbSetOrder(1))
                      
If !CT1->(dbSeek (xFilial('CT1')+PADR(aReg[3],60)))
		RecLock("CT1",.T.)
		CT1->CT1_FILIAL		:= xFilial('CT1')
		CT1->CT1_CONTA		:= aReg[3]						
		CT1->CT1_DTEXIS		:= SPConvDate(TSFGrvCad(aReg[4],"01011980"),4)  //0500.DT_ALT
		CT1->CT1_NTSPED		:= aReg[5]     			   		                 //0500.COD_ NAT_CC
		CT1->CT1_CLASSE		:= aReg[6]     			   		                 //0500.IND_CTA
		CT1->CT1_CTASUP		:= aReg[7]     			   	                     //0500.NIVEL (Utilizado para realizar o calculo do nivel)
		CT1->CT1_DESC01		:= aReg[8]     			   		                 //0500.NOME_CTA
		CT1->CT1_NORMAL		:= aReg[9]				   	
	   	CT1->CT1_BLOQ 		:= TSFGrvCad(aReg[10],"2")  		
		CT1->CT1_CVD02		:= TSFGrvCad(aReg[11],"1")
		CT1->CT1_CVD03		:= TSFGrvCad(aReg[12],"1")
		CT1->CT1_CVD04		:= TSFGrvCad(aReg[13],"1")
		CT1->CT1_CVD05		:= TSFGrvCad(aReg[14],"1")
		CT1->CT1_CVC02		:= TSFGrvCad(aReg[15],"1")
		CT1->CT1_CVC03		:= TSFGrvCad(aReg[16],"1")
		CT1->CT1_CVC04		:= TSFGrvCad(aReg[17],"1")
		CT1->CT1_CVC05		:= TSFGrvCad(aReg[18],"1")
		CT1->CT1_ACITEM		:= TSFGrvCad(aReg[19],"1")
		CT1->CT1_ACCUST		:= TSFGrvCad(aReg[20],"1")
		CT1->CT1_ACCLVL		:= TSFGrvCad(aReg[21],"1")
		CT1->CT1_ITOBRG		:= TSFGrvCad(aReg[22],"2")
		CT1->CT1_CCOBRG		:= TSFGrvCad(aReg[23],"2")
		CT1->CT1_CLOBRG		:= TSFGrvCad(aReg[24],"2")
		CT1->CT1_LALUR		:= TSFGrvCad(aReg[25],"0")
		CT1->CT1_LALHIR		:= TSFGrvCad(aReg[26],"2")
		CT1->CT1_AGLSLD		:= TSFGrvCad(aReg[27],"2")
		CT1->CT1_CTLALU		:= aReg[3]				
		MsUnlock()
		AADD(aLogSPED,{nLinha,cReg,0,"Centro de Custo "+Alltrim(aReg[3])+" sincronizado com sucesso"})   
Else
	AADD(aLogSPED,"Codigo da Conta Contabil "+Alltrim(aReg[3])+" ja existente!")
		
EndIf

Return .T.		

//-----------------------------------------------------------------------
/*/{Protheus.doc} Reg0600
TABELA DE CENTRO DE CUSTO
- Leitura do Registro 0600

@author Simone dos Santos de Oliveira
@since  20.07.2011
@version 1.0 

@obs   		
/*/
//-----------------------------------------------------------------------
Function PTReg0600()   

dbSelectArea('CTT')
CTT->(dbSetOrder(1))
                      
If !CTT->(dbSeek (xFilial('CTT')+PADR(aReg[3],60)))
	RecLock("CTT",.T.)
	CTT->CTT_FILIAL		:= xFilial('CTT')
	CTT->CTT_CUSTO		:= aReg[3]						
	CTT->CTT_DESC01		:= aReg[4]						
	CTT->CTT_DTEXIS		:= SPConvDate(TSFGrvCad(aReg[5],"01011980"),5)						
	CTT->CTT_CLASSE		:= TSFGrvCad(aReg[6],"2")						
	CTT->CTT_BLOQ		:= TSFGrvCad(aReg[7],"2")					
	CTT->CTT_ITOBRG		:= TSFGrvCad(aReg[8],"2")						
	CTT->CTT_CLOBRG		:= TSFGrvCad(aReg[9],"2")						
	CTT->CTT_ACITEM		:= TSFGrvCad(aReg[10],"1")					
	CTT->CTT_ACCLVL		:= TSFGrvCad(aReg[11],"1")
	CTT->CTT_CCLP		:= aReg[3]
	MsUnlock()
	AADD(aLogSPED,{nLinha,cReg,0,"Centro de Custo "+Alltrim(aReg[3])+" sincronizado com sucesso"})
Else
	AADD(aLogSPED,"Codigo Centro de Custo "+Alltrim(aReg[3])+" ja existente!")
		
EndIf

Return .T.							
					

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC100  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³              CABECALHO DO DOCUMENTO FISCAL                 ³±±
±±³          ³- Leitura do Registro C100                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC100()

Local cTipoDoc	:= IIF(Empty(aReg[28]),"N",aReg[28])
local nX			:= 0

// acrescenta a quantidade correta de posicoes do registro C100
If len(aReg) < 31 
	For nx := (len(aReg)+1) to 31
		AADD(aReg,"")
	Next nX
EndIF

If TPA->(dbSeek (PADR(aReg[7],60)))
	
	//
	If !TNF->(DBSeek(PADR(aReg[3],60)))
		RecLock("TNF",.T.)
		TNF->NFID		:= aReg[3]
		TNF->TPOPER		:= IIF(aReg[4]=="0","E","S")
		TNF->EMIT		:= aReg[5]
		TNF->TPPAGTO	:= aReg[6]
		TNF->IDPART		:= aReg[7]
		TNF->MODELO		:= aReg[8]
		TNF->ESPECIE	:= SPEDModNot(aReg[8])
		TNF->SITUAC	:= SitDocNFe(aReg[9],aReg[8])
		TNF->SERIE		:= aReg[10]
		TNF->NUMERO		:= aReg[11]
		TNF->CHVNFE		:= aReg[12]
		TNF->DTEMIS		:= SPConvDate(aReg[13],13)
		TNF->DTES		:= SPConvDate(aReg[14],14)
		TNF->VLRTOTAL	:= Val(StrTran(aReg[15],",","."))
		TNF->VLRDESC	:= Val(StrTran(aReg[16],",","."))
		TNF->VLRABAT	:= Val(StrTran(aReg[17],",","."))
		TNF->VLRMERC	:= Val(StrTran(aReg[18],",","."))
		TNF->TPFRT		:= aReg[19]
		TNF->VLRFRT		:= Val(StrTran(aReg[20],",","."))
		TNF->VLRSEG		:= Val(StrTran(aReg[21],",","."))
		TNF->VLRDESP 	:= Val(StrTran(aReg[22],",","."))
		TNF->NFCODOBS	:= aReg[23]
		TNF->CTACONT	:= aReg[24]
		TNF->PDV		:= aReg[25]
		TNF->UF			:= aReg[26]
		TNF->CODCPL		:= aReg[27]
		If !Empty(aReg[29])
			If SE4->(dbSeek(xFilial("SE4")+aReg[29]))
				TNF->COND		:= aReg[29]
			Else
				AADD(aLogSPED,{nLinha,cReg,29,"Condicao de pagamento nao cadastrada: " + Alltrim(aReg[29])})
			EndIf
		EndIf
		TNF->TIPODOC	:= cTipoDoc
		TNF->CLIFOR		:= TPA->CODPROT
		TNF->LOJA		:= TPA->LOJAPRT
		TNF->HORA		:= aReg[30]
		TNF->CANCELA	:= IIF(aReg[9]$"02#03#04#05","S","N")
		TNF->SERSAT	:= aReg[31]
		
		MsUnLock()
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,7,"Participante nao relacionado no registro 0150: " + Alltrim(aReg[7])+". A NF " + Alltrim(aReg[3]) + " nao sera importada"})
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC101  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³       COMPLEMENTO DO CABECALHO DO DOCUMENTO FISCAL         ³±±
±±³          ³- Leitura do Registro C101                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC101()

Local nX	 := 0
Local aField := {}
Local lOk    := .F.

If TNF->(DBSeek(PADR(aReg[3],60)))
	
	RecLock("TNF",.F.)
	For nX := 4 to MIN(8,len(aReg))
		lOk    := .F.
		aField := {}
		If Left(aReg[nX],1) == "{" .And. Right(aReg[nX],1) == "}" .And. ( At('"',aReg[nX])>0 .OR. At("'",aReg[nX])>0 ) .And. len(aReg[nX]) < 370
			aField := &(aReg[nX])
			If ValType(aField) == "A" .And. len(aField) == 2
				&("TNF->ESP"+STR(nX-3,1)) := aReg[nX]
				lOk := .T.
			EndIf
		EndIf
		If !lOk .And. nLevelLog >= 1
			AADD(aLogSPED,{nLinha,cReg,nX,"Inconsistencia no campo especifico"})
		EndIf
	Next
	MsUnLock()
Else
	AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
EndIf

Return .T.


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC105  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³               ITENS DO DOCUMENTO FISCAL                    ³±±
±±³          ³- Leitura do Registro C105                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC105()

Local cCodTes   := ""
Local lContinua := .T.
Local cD2SitTrib:= ""
Local nInd      := 0

If TNF->(DBSeek(PADR(aReg[3],60)))
	
	If TNT->(dbSeek (PADR(aReg[17],15)))
		cCodTes := TNT->CODTES
	EndIf
	
	If Empty(cCodTes)
		If len(Alltrim(aReg[17])) == 3
			cCodTes := Alltrim(aReg[17])
		Else
			AADD(aLogSPED,{nLinha,cReg,17,"Natureza nao encontrada: " + Alltrim(aReg[17]) + ". A NF " + Alltrim(TNF->NFID) + " nao sera importada"})
			lContinua := .F.
		EndIf
	EndIf
	
	If !Empty(cCodTes)
		If !SF4->(dbSeek(xFilial("SF4")+cCodTes))
			AADD(aLogSPED,{nLinha,cReg,17,"TES nao cadastrada: " + cCodTes + ". A NF " + Alltrim(TNF->NFID) + " nao sera importada"})
			lContinua := .F.
		Else
			if lConsidTXT
				if !empty(aReg[25]) .and. !(SF4->F4_LFICM $ "I;O") //I=Isento; O=Outros
					AADD(aLogSPED,{nLinha,cReg,17,"TES " + cCodTes + " nao esta configurada p/ reducao de base do ICMS. A NF " + Alltrim(TNF->NFID) + " nao sera importada"})
					lContinua := .F.
				endif
			endif
		EndIf
	EndIf
	
	
	//Tipo de situacao tributaria que foi enviada para o ECF no registro do item.
	//Esta informacao eh necessaria para a correta geracao do SPED Fiscal.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valores validos:                                                                       ³
	//³                                                                                       ³
	//³F = Substituicao;                                                                      ³
	//³I = Isento;                                                                            ³
	//³N = Nao Tributado;                                                                     ³
	//³Txxxx = Tributado ICMS (xxxx eh o valor da aliquota. No caso de 18%, eh gravado T1800);³
	//³Sxxxx = Servico ISS (xxxx eh o valor da aliquota. No caso de 5%, eh gravado S0500).    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if len(aReg)>=31 .and. !empty(aReg[31]) .and. nD2SITTRIB > 0
		cD2SitTrib := alltrim(aReg[31])
		
		//Valida informacao
		if SubStr(cD2SitTrib,1,1) $ "T|S"
			if len(cD2SitTrib) <> 5
				AADD(aLogSPED,{nLinha,cReg,31,"Situacao tributada ECF invalida. A NF " + Alltrim(TNF->NFID) + " nao sera importada"})
				lContinua := .F.
			else
				for nInd:=2 to len(cD2SitTrib)
					if !( SubStr(cD2SitTrib,nInd,1) $ "0|1|2|3|4|5|6|7|8|9" )
						AADD(aLogSPED,{nLinha,cReg,31,"Situacao tributada ECF invalida. A NF " + Alltrim(TNF->NFID) + " nao sera importada"})
						lContinua := .F.
						exit
					endif
				next nInd
			endif
		elseif !(cD2SitTrib $ "F|I|N|F1|I1|N1")
			AADD(aLogSPED,{nLinha,cReg,31,"Situacao tributada ECF invalida. A NF " + Alltrim(TNF->NFID) + " nao sera importada"})
			lContinua := .F.
		endif
	endif
	
	
	If lContinua
		If !TIT->(dbSeek (PADR(aReg[3],60)+aReg[4]))
			RecLock("TIT", .T.)
			TIT->ITNFID		:= aReg[3]
			TIT->NUMITE		:= STRZERO(Val(aReg[4]),4)
			TIT->CODITE		:= aReg[5]
			TIT->DESCRC		:= aReg[6]
			TIT->QTD		:= Val(StrTran(aReg[7],",","."))
			TIT->QTDCANC	:= Val(StrTran(aReg[8],",","."))
			TIT->UM			:= aReg[9]
			TIT->ITVLRUNIT	:= Val(StrTran(aReg[28],",","."))
			TIT->ITVLRMERC	:= Val(StrTran(aReg[10],",","."))
			TIT->ITVLRTOT	:= Val(StrTran(aReg[11],",","."))
			TIT->ITVLRDESC	:= Val(StrTran(aReg[12],",","."))
			TIT->VLRCANC	:= Val(StrTran(aReg[13],",","."))
			TIT->VLRACR		:= Val(StrTran(aReg[14],",","."))
			TIT->MOVFIS		:= aReg[15]
			TIT->CFOP		:= aReg[16]
			TIT->ITCODNAT	:= aReg[17]
			TIT->TES		:= cCodTes
			TIT->LFICM		:= SF4->F4_LFICM
			TIT->CONSUMO    := SF4->F4_CONSUMO
			TIT->LFTEMICMTX := if(!empty(aReg[25]),"1","2") //1=Sim; 2=Nao
			TIT->TPAPIPI	:= aReg[18]
			TIT->ENQIPI		:= aReg[19]
			TIT->QTDBSPIS	:= Val(StrTran(aReg[20],",","."))
			TIT->ALPISVLR	:= Val(StrTran(aReg[21],",","."))
			TIT->QTDBSCOF	:= Val(StrTran(aReg[22],",","."))
			TIT->ALCOFVLR	:= Val(StrTran(aReg[23],",","."))
			TIT->OUTVLR		:= Val(StrTran(aReg[24],",","."))
			TIT->ITREDBICM	:= Val(StrTran(aReg[25],",","."))
			TIT->ITCTACONT	:= aReg[26]
			TIT->CODMUN		:= aReg[27]
			
			//Campos para controle se ira ou nao grava o FECP informado no TXT
			if len(aReg)>=29 .and. !empty(aReg[29])
				TIT->TEMFECP  	:= "1" //1=Sim; 2=Nao (Apenas para indicar que foi informado valor de FECP no arquivo TXT)
				TIT->VALFECP	:= Val(StrTran(aReg[29],",",".")) //Valor FECP
			else
				TIT->TEMFECP 	:= "2"
			endif
			if len(aReg)>=30 .and. !empty(aReg[30])
				TIT->TEMFECPST 	:= "1" //1=Sim; 2=Nao (Apenas para indicar que foi informado valor de FECP-ST no arquivo TXT)
				TIT->VFECPST	:= Val(StrTran(aReg[30],",",".")) //Valor FECP ST
			else
				TIT->TEMFECPST 	:= "2"
			endif  
		   	If len(aReg)>=32 .and. !empty(aReg[32])
				TIT->CODCCUS	:= aReg[32]
			EndIF 
			
			//Tratamento para que seja informado o percentual de Redução no TXT e seja desconsiderado o percentual informado no TES.
			If len(aReg)>=33 .and. !empty(aReg[33])
				TIT->PREDIC	:= Val(StrTran(aReg[33],",","."))
			EndIF  
			
			If len(aReg)>=34 .and. !empty(aReg[34])
				TIT->LFOUTRICM	:= Val(StrTran(aReg[34],",","."))
			EndIF 
			
			//Situacao tributada ECF (Situacao Tributaria do Item para o SPED Fiscal)
			if nD2SITTRIB > 0
				TIT->D2SITTRIB := cD2SitTrib
			endif
			
			//Valor calculados nos impostos
			TIT->ITBASEICM	:= 0
			TIT->ALIQICM	:= 0
			TIT->ITVALICM	:= 0
			TIT->ITBAICMST	:= 0
			TIT->ITVLICMST	:= 0
			TIT->ITBASEIPI	:= 0
			TIT->ALIQIPI	:= 0
			TIT->ITVALIPI	:= 0
			TIT->ITBASEISS	:= 0
			TIT->ALIQISS	:= 0
			TIT->ITVALISS	:= 0
			TIT->ITBASEPIS	:= 0
			TIT->ALIQPIS	:= 0
			TIT->ITVALPIS	:= 0
			TIT->ITBAPISST	:= 0
			TIT->ALQPISST	:= 0
			TIT->ITVLPISST	:= 0
			TIT->ITBASECOF	:= 0
			TIT->ALIQCOF	:= 0
			TIT->ALQIR		:= 0
			TIT->ALQPREV	:= 0
			TIT->ITVALCOF	:= 0
			TIT->ITBACOFST	:= 0
			TIT->ALQCOFST	:= 0
			TIT->ITVLCOFST	:= 0
			TIT->ITBASEIR	:= 0
			TIT->ITVALIR	:= 0
			TIT->ITBAPREV	:= 0
			TIT->ITVALPREV	:= 0
			TIT->ALIQSOL	:= 0
			MsUnLock()
		EndIf
	Else
		RecLock("TNF",.F.)
		DbDelete()
		MsUnLock()
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC106  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³          COMPLEMENTO DO ITEM DO DOCUMENTO FISCAL           ³±±
±±³          ³- Leitura do Registro C101                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC106()

Local nX	 := 0
Local aField := {}
Local lOk    := .F.

If TIT->(DBSeek( PADR(aReg[3],60) + PADR(aReg[4],4) ))
	RecLock("TIT",.F.)
	For nX := 5 to MIN(9,len(aReg))
		lOk    := .F.
		aField := {}
		If Left(aReg[nX],1) == "{" .And. Right(aReg[nX],1) == "}" .And. ( At('"',aReg[nX])>0 .OR. At("'",aReg[nX])>0 ) .And. len(aReg[nX]) < 370
			aField := &(aReg[nX])
			If ValType(aField) == "A" .And. len(aField) == 2
				&("TIT->ESP"+STR(nX-3,1)) := aReg[nX]
				lOk := .T.
			EndIf
		EndIf
		If !lOk
			AADD(aLogSPED,{nLinha,cReg,nX,"Inconsistencia no campo especifico"})
		EndIf
	Next
	MsUnLock()
Else
	AADD(aLogSPED,{nLinha,cReg,3,"Item do documento fiscal não encontrado: " + Alltrim(aReg[3]) + "/" + Alltrim(aReg[4]) })
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC110  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³              TRIBUTOS DO DOCUMENTO FISCAL                  ³±±
±±³          ³- Leitura do Registro C110                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC110()
Local nY := 0

// acrescenta a quantidade correta de posicoes do registro C195
If len(aReg) < 11 
	For nY := (len(aReg)+1) to 11
		AADD(aReg,"")
	Next nY
EndIF

If !TIP->(dbSeek (PADR(aReg[3],60)+PADR(aReg[4],4)+aReg[5]))
	RecLock("TIP", .T.)
	TIP->IPNFID		:= aReg[3]
	TIP->IPNUMITE	:= STRZERO(Val(aReg[4]),4)
	TIP->TPTRIB		:= aReg[5]
	TIP->CST		:= aReg[6]
	TIP->ALIQ		:= Val(StrTran(aReg[7],",","."))
	TIP->BASE		:= Val(StrTran(aReg[8],",","."))
	TIP->VLR		:= Val(StrTran(aReg[9],",","."))
	TIP->BASNDES	:= Val(StrTran(aReg[10],",","."))
	TIP->ICMNDES	:= Val(StrTran(aReg[11],",","."))
	MsUnLock()
EndIf

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC111  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                  PROCESSOS REFERENCIADOS                   ³±±
±±³          ³- Leitura do Registro C111                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC111()
Local cCodInf := Iif( Empty(aReg[4]) , AllTrim(SuperGetMv("MV_TSFCINF",,"")) , aReg[4] )

If !Empty(cCodInf) .And. (CCE->(dbSeek (xFilial("CCE")+cCodInf)) .Or. !Empty(aReg[4]))
	If TNF->(DBSeek(PADR(aReg[3],60)))

		//Primeiro grava no TRB para depois efetivar a gravacao nas tabelas do Protheus
		RecLock("TC111",.T.)
		TC111->C111NFID		:= TNF->NFID
		TC111->CODCOMPL		:= cCodInf
		TC111->CODCOMPTXT	:= aReg[04]
		TC111->CODTEXTTXT	:= aReg[05]
		TC111->INDORI		:= aReg[06]
		TC111->NUMPROC		:= aReg[07]
		TC111->(MsUnLock())
		
	Else
		AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,4,"Código de Informação complementar não informado"})
EndIf

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC112  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³         DOCUMENTOS DE ARRECADACAO REFERNCIADOS             ³±±
±±³          ³- Leitura do Registro C112                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC112()
Local cCodInf := Iif( Empty(aReg[4]) , AllTrim(SuperGetMv("MV_TSFCINF",,"")) , aReg[4] )
Local dDtArrec:= SPConvDate(aReg[14],14)

If !Empty(cCodInf) .And. (CCE->(dbSeek (xFilial("CCE")+cCodInf)) .Or. !Empty(aReg[4]))
	If TNF->(DBSeek(PADR(aReg[3],60)))
		
		//Primeiro grava no TRB para depois efetivar a gravacao nas tabelas do Protheus
		RecLock("TC112",.T.)
		TC112->C112NFID		:= TNF->NFID
		TC112->CODCOMPL		:= cCodInf
		TC112->NUMGUIA		:= aReg[07]
		TC112->UF			:= aReg[08]
		TC112->AUTENT		:= aReg[09]
		TC112->VALOR		:= Val(StrTran(aReg[10],",","."))
		TC112->DTVENC		:= SPConvDate(aReg[11],11)
		TC112->IE			:= aReg[13]
		TC112->DTARREC		:= dDtArrec
		TC112->BANCO		:= aReg[15]
		TC112->AGENCIA 		:= aReg[16]
		TC112->CODCOMPTXT	:= aReg[04]
		TC112->CODTEXTTXT	:= aReg[05]
		TC112->NUMCONV 		:= If(len(aReg)>=19,aReg[19],"")
		TC112->DTPAGTO		:= SPConvDate(aReg[12],12)
		TC112->TIPOIMP	:= aReg[06]		
		TC112->(MsUnLock())
		
	Else
		AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,4,"Código de Informação complementar não informado"})
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC113  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³            DOCUMENTO FISCAL REFERENCIADO                   ³±±
±±³          ³- Leitura do Registro C113                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC113()
Local cCFRef  	:= ""
Local cLojRef 	:= ""
Local cCodInf 	:= Iif( Empty(aReg[4]) , AllTrim(SuperGetMv("MV_TSFCINF",,"")) , aReg[4] )
Local cD1ItOri	:= iif( len(aReg) >= 14 .and. !empty(aReg[14]), Alltrim(aReg[14]), "")
Local nY			:= 0

if( len(aReg) >= 15 .and. !empty(aReg[15]))
	// Quando for devolucao leva o cCFRef e quando for Complemento leva cCliOrig)  
	If aReg[4] $ "DEVOLU"
		lCliOrig	:= .F.
	Else	
		lCliOrig	:= .T.		
	Endif		
	cLojaOrig	:=	aReg[15]
endif

	// Quando for devolucao de um cliente generico    
if (len(aReg) >= 16 .and. !empty(aReg[16])) .And. (len(aReg) >= 17 .and. !empty(aReg[17])) .And. aReg[4] $ "DEVOLU" .And. 	aReg[6] == "0"
	lCliOrig	:= .T.
	cCliOrig := aReg[16]
	cLojaOrig := aReg[17]
endif

// acrescenta a quantidade correta de posicoes do registro 
If len(aReg) < 18 
	For nY := (len(aReg)+1) to 18
		AADD(aReg,"")
	Next nY
EndIF

If !Empty(cCodInf) .And. (CCE->(dbSeek (xFilial("CCE")+cCodInf)) .Or. !Empty(aReg[4]))
	If TNF->(DBSeek(PADR(aReg[3],60)))

		//Dados nota referenciada.
		Aadd(aTSFNFOri,{aReg[12],aReg[10],cD1ItOri,TNF->NFID,TIT->NUMITE})
		if 	aReg[6] == "0"	
			nD1ItOri ++
		else
			nD2ItOri ++
		endif		
 		
		
		If TPA->(dbSeek (PADR(aReg[8],60))) .or. lCliOrig	
			cCFRef  := TPA->CODPROT
			cLojRef := TPA->LOJAPRT
			
			//Primeiro grava no TRB para depois efetivar a gravacao nas tabelas do Protheus
			RecLock("TC113",.T.)
			TC113->C113NFID		:= TNF->NFID
			TC113->CODCOMPL		:= cCodInf
			TC113->CODCOMPTXT		:= aReg[04]
			TC113->CODTEXTTXT		:= aReg[05]
			TC113->DOCREF 		:= aReg[12]
			TC113->SERREF 		:= aReg[10]
			TC113->CLIFORREF 		:= iif(lCliOrig,cCliOrig,cCFRef)
			TC113->LOJAREF 		:= iif(lCliOrig,cLojaOrig,cLojRef)			
			TC113->ITEMREF 		:= cD1ItOri
			TC113->ITEMNF 		:= TIT->NUMITE
			TC113->CHVNFE			:= aReg[18]
			TC113->(MsUnLock())
			
		Else
			AADD(aLogSPED,{nLinha,cReg,8,"Participante nao relacionado no registro 0150: " + Alltrim(aReg[8])})
		EndIf
	Else
		AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,4,"Código de Informação complementar não informado"})
EndIf

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC114  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             CUPOM FISCAL REFERNCIADO                       ³±±
±±³          ³- Leitura do Registro C114                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC114()
Local cCFRef  	:= ""
Local cLojRef 	:= ""
Local cCodInf 	:= Iif( Empty(aReg[4]) , AllTrim(SuperGetMv("MV_TSFCINF",,"")) , aReg[4] )
Local cCpItOri	:= iif( len(aReg) >= 13 .and. !empty(aReg[13]), Alltrim(aReg[13]), "")

If !Empty(cCodInf) .And. (CCE->(dbSeek (xFilial("CCE")+cCodInf)) .Or. !Empty(aReg[4]))
	If TNF->(DBSeek(PADR(aReg[3],60)))
		
		If TPA->(dbSeek (PADR(aReg[12],60)))
			cCFRef  := TPA->CODPROT
			cLojRef := TPA->LOJAPRT
						
			//Dados cupom referenciado.
			Aadd(aTSFNFOri,{aReg[09],aReg[11],cCpItOri,TNF->NFID,TIT->NUMITE})
			nNfRefC114 ++						

			//Primeiro grava no TRB para depois efetivar a gravacao nas tabelas do Protheus
			RecLock("TC114",.T.)
			TC114->C114NFID		:= TNF->NFID
			TC114->CODCOMPL		:= cCodInf
			TC114->CODCOMPTXT		:= aReg[04]
			TC114->CODTEXTTXT		:= aReg[05]
			TC114->DOCREF 		:= aReg[09]
			TC114->SERREF 		:= aReg[11]
			TC114->CLIFORREF 		:= cCFRef
			TC114->LOJAREF 		:= cLojRef
			TC114->ECFFAB 		:= aReg[7]
			TC114->ECFCXA 		:= aReg[8]
			TC114->ITEMREF 		:= cCpItOri
			TC114->ITEMNF			:= TIT->NUMITE
			TC114->(MsUnLock())
			
		Else
			AADD(aLogSPED,{nLinha,cReg,12,"Participante nao relacionado no registro 0150: " + Alltrim(aReg[12])})
		EndIf
	Else
		AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,4,"Código de Informação complementar não informado"})
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC115  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             LOCAL DE COLETA / ENTREGA                      ³±±
±±³          ³- Leitura do Registro C115                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC115()
Local cCFCol  := ""
Local cLojCol := ""
Local cCFEnt  := ""
Local cLojEnt := ""
Local cCodInf := Iif( Empty(aReg[4]) , AllTrim(SuperGetMv("MV_TSFCINF",,"")) , aReg[4] )

If !Empty(cCodInf) .And. (CCE->(dbSeek (xFilial("CCE")+cCodInf)) .Or. !Empty(aReg[4]))
	If TNF->(DBSeek(PADR(aReg[3],60)))
		
		If TPA->(dbSeek (PADR(aReg[15],60)))
			cCFCol  := TPA->CODPROT
			cLojCol := TPA->LOJAPRT
		Else
			If !(TPA->(dbSeek (PADR(aReg[16],60))))				 
				AADD(aLogSPED,{nLinha,cReg,16,"Local de coleta não encontrado" })
			Endif					
		EndIf
		
		If TPA->(dbSeek (PADR(aReg[16],60)))
			cCFEnt  := TPA->CODPROT
			cLojEnt := TPA->LOJAPRT						
		Else
			If !(TPA->(dbSeek (PADR(aReg[15],60))))
				AADD(aLogSPED,{nLinha,cReg,16,"Local de entrega não encontrado" })
			Endif
		EndIf
		
		//Primeiro grava no TRB para depois efetivar a gravacao nas tabelas do Protheus
		RecLock("TC115",.T.)
		TC115->C115NFID		:= TNF->NFID
		TC115->CODCOMPL		:= cCodInf
		TC115->CODCOMPTXT	:= aReg[04]
		TC115->CODTEXTTXT	:= aReg[05]
		TC115->TIPTRANSP	:= aReg[06]
		TC115->CLIFORCOL 	:= cCFCol
		TC115->LOJACOL 		:= cLojCol
		TC115->CLIFORENT 	:= cCFEnt
		TC115->LOJAENT 		:= cLojEnt
		TC115->(MsUnLock())
	Else
		AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,4,"Código de Informação complementar não informado"})
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC120  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³             COMPLEMENTO DE IMPORTACAO                      ³±±
±±³          ³- Leitura do Registro C120                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC120()

If TNF->(DBSeek(PADR(aReg[3],60)))
	//
	If !CD5->(dbSeek(xFilial("CD5")+TNF->NUMERO+TNF->SERIE+TNF->CLIFOR+TNF->LOJA))
		RecLock("CD5", .T.)
		CD5->CD5_FILIAL		:= xFilial("CD5")
		CD5->CD5_DOC			:= TNF->NUMERO
		CD5->CD5_ESPEC		:= TNF->ESPECIE
		CD5->CD5_SERIE		:= TNF->SERIE
		CD5->CD5_FORNEC		:= TNF->CLIFOR
		CD5->CD5_LOJA			:= TNF->LOJA
		CD5->CD5_TPIMP		:= aReg[4]
		CD5->CD5_DOCIMP		:= aReg[5]
		CD5->CD5_VLPIS		:= Val(StrTran(aReg[6],",","."))
		CD5->CD5_VLCOF		:= Val(StrTran(aReg[7],",","."))
		CD5->CD5_ACDRAW		:= aReg[8]
		MsUnLock()
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
EndIf

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC160  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                   VOLUME TRANSPORTADO                      ³±±
±±³          ³- Leitura do Registro C160                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC160()

Local cNumDoc := ""
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cEspec  := ""
Local cCodPrd := ""
Local cTipMov := ""
Local cItem	  := ""
Local cTransp := ""

If TNF->(DBSeek(PADR(aReg[3],60))) .And. TIT->(DBSeek(PADR(aReg[3],60)+aReg[16]))

	If TPA->(dbSeek (PADR(aReg[4],60)))
		
		cTransp			:= TPA->CODPROT
		
		RecLock("TNF",.F.)
		TNF->TRANSP		:= cTransp
		TNF->PBRUTO		:= Val(StrTran(aReg[12],",","."))
		TNF->PLIQUI		:= Val(StrTran(aReg[13],",","."))
		MsUnLock()
		
		cTipMov := TNF->TPOPER
		cNumDoc := TNF->NUMERO
		cSerie  := TNF->SERIE
		cCliFor := TNF->CLIFOR
		cLoja   := TNF->LOJA
		cItem	:= PADR(aReg[16],4)
		cEspec	:= TNF->ESPECIE
		cCodPrd	:= TIT->CODITE
		//
		If !CD6->(dbSeek(xFilial("CD6")+cTipMov+cSerie+cNumDoc+cCliFor+cLoja+cItem))
			RecLock("CD6", .T.)
			CD6->CD6_FILIAL		:= xFilial("CD6")
			CD6->CD6_TPMOV		:= cTipMov
			CD6->CD6_ESPEC		:= cEspec
			CD6->CD6_DOC		:= cNumDoc
			CD6->CD6_SERIE		:= cSerie
			CD6->CD6_ITEM		:= cItem
			CD6->CD6_CLIFOR		:= cCliFor
			CD6->CD6_LOJA		:= cLoja
			CD6->CD6_COD		:= cCodPrd
			CD6->CD6_TRANSP		:= cTransp
			CD6->CD6_PLACA		:= aReg[5]
			CD6->CD6_SEFAZ		:= aReg[9]
			CD6->CD6_PASSE		:= aReg[10]
			CD6->CD6_HORA		:= aReg[8]
			CD6->CD6_TEMP		:= Val(StrTran(aReg[14],",","."))
			CD6->CD6_VOLUME		:= Val(StrTran(aReg[11],",","."))
			CD6->CD6_PBRUTO		:= Val(StrTran(aReg[12],",","."))
			CD6->CD6_PLIQUI		:= Val(StrTran(aReg[13],",","."))
			CD6->CD6_MOTOR		:= aReg[7]
			CD6->CD6_CPFMOT		:= aReg[6]
			MsUnLock()
		EndIf
	Else
		AADD(aLogSPED,{nLinha,cReg,4,"Participante nao relacionado no registro 0150: " + Alltrim(aReg[4])})
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
EndIf

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC165  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                 OPERACOES COM COMBUSTIVEIS                 ³±±
±±³          ³- Leitura do Registro C165                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC165()

Local cNumDoc := ""
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cEspec  := ""
Local cCodPrd := ""
Local cTipMov := ""
Local cItem	  := ""

If TNF->(DBSeek(PADR(aReg[3],60))) .And. TIT->(DBSeek(PADR(aReg[3],60)+aReg[4]))
	cTipMov := TNF->TPOPER
	cNumDoc := TNF->NUMERO
	cSerie  := TNF->SERIE
	cCliFor := TNF->CLIFOR
	cLoja   := TNF->LOJA
	cItem	:= PADR(aReg[4],4)
	cEspec	:= TNF->ESPECIE
	cCodPrd	:= TIT->CODITE
	
	If CD6->(dbSeek(xFilial("CD6")+cTipMov+cSerie+cNumDoc+cCliFor+cLoja+cItem))
		RecLock("CD6", .F.)
	Else
		RecLock("CD6", .T.)
		CD6->CD6_FILIAL		:= xFilial("CD6")
		CD6->CD6_TPMOV		:= cTipMov
		CD6->CD6_ESPEC		:= cEspec
		CD6->CD6_DOC		:= cNumDoc
		CD6->CD6_SERIE		:= cSerie
		CD6->CD6_ITEM		:= cItem
		CD6->CD6_CLIFOR		:= cCliFor
		CD6->CD6_LOJA		:= cLoja
		CD6->CD6_COD		:= cCodPrd
	EndIf
	CD6->CD6_TANQUE		:= aReg[5]
	CD6->CD6_QTDE		:= Val(StrTran(aReg[6],",","."))
	MsUnLock()
Else
	AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
EndIf

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC173  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³               OPERACOES COM MEDICAMENTOS                   ³±±
±±³          ³- Leitura do Registro C173                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC173()

Local cNumDoc := ""
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cEspec  := ""
Local cCodPrd := ""
Local cTipMov := ""
Local cItem	  := ""

If TNF->(DBSeek(PADR(aReg[3],60))) .And. TIT->(DBSeek(PADR(aReg[3],60)+aReg[4]))
	
	cTipMov := TNF->TPOPER
	cNumDoc := TNF->NUMERO
	cSerie  := TNF->SERIE
	cCliFor := TNF->CLIFOR
	cLoja   := TNF->LOJA
	cItem	:= PADR(aReg[4],4)
	cEspec	:= TNF->ESPECIE
	cCodPrd	:= TIT->CODITE
	
	If !CD7->(dbSeek(xFilial("CD7")+cTipMov+cSerie+cNumDoc+cCliFor+cLoja+cItem))
		RecLock("CD7", .T.)
		CD7->CD7_FILIAL		:= xFilial("CD7")
		CD7->CD7_TPMOV		:= cTipMov
		CD7->CD7_ESPEC		:= cEspec
		CD7->CD7_DOC		:= cNumDoc
		CD7->CD7_SERIE		:= cSerie
		CD7->CD7_ITEM		:= cItem
		CD7->CD7_CLIFOR		:= cCliFor
		CD7->CD7_LOJA		:= cLoja
		CD7->CD7_COD		:= cCodPrd
		CD7->CD7_LOTE		:= aReg[5]
		CD7->CD7_QTDLOT		:= Val(StrTran(aReg[6],",","."))
		CD7->CD7_FABRIC		:= SPConvDate(aReg[7],7)
		CD7->CD7_VALID		:= SPConvDate(aReg[8],8)
		CD7->CD7_REFBAS		:= aReg[9]
		CD7->CD7_TPPROD		:= aReg[10]
		CD7->CD7_PRECO		:= Val(StrTran(aReg[11],",","."))
		MsUnLock()
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
EndIf

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC174  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³               OPERACOES COM ARMAS DE FOGO                  ³±±
±±³          ³- Leitura do Registro C174                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC174()

Local cNumDoc := ""
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cEspec  := ""
Local cCodPrd := ""
Local cTipMov := ""
Local cItem	  := ""

If TNF->(DBSeek(PADR(aReg[3],60))) .And. TIT->(DBSeek(PADR(aReg[3],60)+aReg[4]))
	
	cTipMov := TNF->TPOPER
	cNumDoc := TNF->NUMERO
	cSerie  := TNF->SERIE
	cCliFor := TNF->CLIFOR
	cLoja   := TNF->LOJA
	cItem	:= PADR(aReg[4],4)
	cEspec	:= TNF->ESPECIE
	cCodPrd	:= TIT->CODITE
	
	If !CD8->(dbSeek(xFilial("CD8")+cTipMov+cSerie+cNumDoc+cCliFor+cLoja+cItem))
		RecLock("CD8", .T.)
		CD8->CD8_FILIAL		:= xFilial("CD8")
		CD8->CD8_TPMOV		:= cTipMov
		CD8->CD8_ESPEC		:= cEspec
		CD8->CD8_DOC		:= cNumDoc
		CD8->CD8_SERIE		:= cSerie
		CD8->CD8_ITEM		:= cItem
		CD8->CD8_CLIFOR		:= cCliFor
		CD8->CD8_LOJA		:= cLoja
		CD8->CD8_COD		:= cCodPrd
		CD8->CD8_TPARMA		:= aReg[5]
		CD8->CD8_NUMARM		:= aReg[6]
		CD8->CD8_DESCR		:= aReg[7]
		MsUnLock()
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
EndIf

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC175  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                OPERACOES COM VEICULOS                      ³±±
±±³          ³- Leitura do Registro C175                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC175()

Local cNumDoc := ""
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cEspec  := ""
Local cCodPrd := ""
Local cTipMov := ""
Local cItem	  := ""

If TNF->(DBSeek(PADR(aReg[3],60))) .And. TIT->(DBSeek(PADR(aReg[3],60)+aReg[4]))
	
	cTipMov := TNF->TPOPER
	cNumDoc := TNF->NUMERO
	cSerie  := TNF->SERIE
	cCliFor := TNF->CLIFOR
	cLoja   := TNF->LOJA
	cItem	:= PADR(aReg[4],4)
	cEspec	:= TNF->ESPECIE
	cCodPrd	:= TIT->CODITE
	
	If !CD9->(dbSeek(xFilial("CD9")+cTipMov+cSerie+cNumDoc+cCliFor+cLoja+cItem))
		RecLock("CD9", .T.)
		CD9->CD9_FILIAL		:= xFilial("CD9")
		CD9->CD9_TPMOV		:= cTipMov
		CD9->CD9_ESPEC		:= cEspec
		CD9->CD9_DOC		:= cNumDoc
		CD9->CD9_SERIE		:= cSerie
		CD9->CD9_ITEM		:= cItem
		CD9->CD9_CLIFOR		:= cCliFor
		CD9->CD9_LOJA		:= cLoja
		CD9->CD9_COD		:= cCodPrd
		CD9->CD9_TPOPER		:= aReg[5]
		CD9->CD9_CHASSI		:= aReg[8]
		MsUnLock()
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
EndIf

MsUnLock()

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC176  ³ Autor ³ Fernando Bastos      ³ Data ³ 15/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ RESSARCIMENTO DE ICMS EM OPERAÇÕES COM SUBSTITUIÇÃO        ³±±
±±³          ³- Leitura do Registro C176                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC176(nScan)

Local cNumDoc := ""
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cEspec  := ""
Local cCodPrd := ""
Local cTipMov := ""
Local cItem	:= ""
Local cDocEnt := ""	
Local cSerEnt := ""
local cLojEnt := ""
local cChvNFE := ""
local cIteNFE := ""
local cRESPRE := ""
local cMOTRES := ""
local cCHNFRT := ""
local cPANFRT := ""
local cLJPANF := ""
local cSRNFRT := ""
local cNRNFRT := ""
local cITNFRT := ""
local cCODDA  := ""
local cNUMDA  := ""

Local nQuant	:= 0
local nVunit  := 0
local nValBSt := 0
Local nBSULMT	:= 0
local nVLUNCR	:= 0
local nVLUNOP := 0
local nPICMSE := 0
local nALQSTE := 0
local nVLUNRE := 0
local nY		:= 0

Local dEmissa := CTOD("")

// acrescenta a quantidade correta de posicoes do registro C176
If len(aReg) < 32 
	For nY := (len(aReg)+1) to 32
		AADD(aReg,"")
	Next nY
EndIF

Default nScan := 0

If nScan > 0
	If TNF->(DBSeek(PADR(aRegC176[nScan][3],60))) .And. TIT->(DBSeek(PADR(aRegC176[nScan][3],60)+aRegC176[nScan][4]))			
		cTipMov := TNF->TPOPER
		cNumDoc := TNF->NUMERO
		cSerie  := TNF->SERIE
		cCliFor := TNF->CLIFOR
		cLoja   := TNF->LOJA			
		cItem	 := PADR(IIf(TNF->TPOPER == "S",STRZERO(Val(aRegC176[nScan][4]),2),STRZERO(Val(aRegC176[nScan][4]),4)),4)
		cEspec	 := PADR(SPEDModNot(Alltrim(aRegC176[nScan][5])),5)
		cCodPrd := TIT->CODITE
		cDocEnt := PADR(Alltrim(aRegC176[nScan][06]),9) 	
		cSerEnt := PADL(Alltrim(aRegC176[nScan][07]),3)
		dEmissa := SPConvDate(aRegC176[nScan][08],08)
		nQuant	 := Val(StrTran(aRegC176[nScan][10],",",".")) 
		nVunit  := Val(StrTran(aRegC176[nScan][11],",",".")) 
		nValBSt := Val(StrTran(aRegC176[nScan][12],",",".")) 
		cForne	 := PADR(Alltrim(aRegC176[nScan][13]),6)
		cLojEnt := PADR(Alltrim(aRegC176[nScan][14]),2)
		cChvNFE := aRegC176[nScan][15]
		cIteNFE := aRegC176[nScan][16]
		nVLUNOP := Val(StrTran(aRegC176[nScan][17],",","."))
		nPICMSE := Val(StrTran(aRegC176[nScan][18],",","."))
		nALQSTE := Val(StrTran(aRegC176[nScan][19],",","."))
		nVLUNRE := Val(StrTran(aRegC176[nScan][20],",","."))
		cRESPRE := aRegC176[nScan][21]
		cMOTRES := aRegC176[nScan][22]
		cCHNFRT := aRegC176[nScan][23]
		cPANFRT := aRegC176[nScan][24]
		cLJPANF := aRegC176[nScan][25]
		cSRNFRT := aRegC176[nScan][26]
		cNRNFRT := aRegC176[nScan][27]
		cITNFRT := aRegC176[nScan][28]
		cCODDA  := aRegC176[nScan][29]
		cNUMDA  := aRegC176[nScan][30]
		nBSULMT := Val(StrTran(aRegC176[nScan][31],",","."))
		nVLUNCR := Val(StrTran(aRegC176[nScan][32],",","."))
		dbSelectArea("CD0")
		dbSetOrder(2)
		If !CD0->(dbSeek(xFilial("CD0")+cTipMov+cSerie+cNumDoc+cCliFor+cLoja+cItem+cCodPrd+cDocEnt+cSerEnt+cEspec+cForne+cLojEnt+cIteNFE))
			RecLock("CD0", .T.)
		Else 
			RecLock("CD0", .F.)
		EndIf	
								
		CD0->CD0_FILIAL	:= xFilial("CD0")
		CD0->CD0_TPMOV	:= cTipMov
		CD0->CD0_ESPECI	:= cEspec
		CD0->CD0_DOC		:= cNumDoc
		CD0->CD0_SERIE	:= cSerie
		CD0->CD0_ITEM		:= cItem
		CD0->CD0_CLIFOR	:= cCliFor
		CD0->CD0_LOJA		:= cLoja
		CD0->CD0_COD		:= cCodPrd
		CD0->CD0_QUANT	:= nQuant 
		CD0->CD0_VUNIT	:= nVunit
		CD0->CD0_VALBST	:= nValBSt
		CD0->CD0_DOCENT	:= cDocEnt 	
		CD0->CD0_SERENT	:= cSerEnt	
		CD0->CD0_FORNE	:= cForne
		CD0->CD0_LOJENT	:= cLojEnt
		CD0->CD0_EMISSA	:= dEmissa
		CD0->CD0_CHVNFE	:= cChvNFE 
		CD0->CD0_ITENFE	:= cIteNFE
		CD0->CD0_VLUNOP	:= nVLUNOP
		CD0->CD0_PICMSE	:= nPICMSE
		CD0->CD0_ALQSTE	:= nALQSTE
		CD0->CD0_VLUNRE	:= nVLUNRE
		CD0->CD0_RESPRE	:= cRESPRE
		CD0->CD0_MOTRES	:= cMOTRES 
		CD0->CD0_CHNFRT	:= cCHNFRT
		CD0->CD0_PANFRT	:= cPANFRT
		CD0->CD0_LJPANF	:= cLJPANF
		CD0->CD0_SRNFRT	:= cSRNFRT
		CD0->CD0_NRNFRT	:= cNRNFRT
		CD0->CD0_ITNFRT	:= cITNFRT
		CD0->CD0_CODDA	:= cCODDA
		CD0->CD0_NUMDA	:= cNUMDA
		CD0->CD0_BSULMT	:= nBSULMT 
		CD0->CD0_VLUNCR	:= nVLUNCR
		If FindFunction("FWUUID") .And. CD0->(FieldPos("CD0_ID")) > 0 
			CD0->CD0_ID := FWUUID("MATA926")
		Endif			
		CD0->(MsUnLock())			
	Else
		AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aRegC176[nScan][3])})
	EndIf
Else 
	If TNF->(DBSeek(PADR(aReg[3],60))) .And. TIT->(DBSeek(PADR(aReg[3],60)+aReg[4]))		
		cTipMov := TNF->TPOPER
		cNumDoc := TNF->NUMERO
		cSerie  := TNF->SERIE
		cCliFor := TNF->CLIFOR
		cLoja   := TNF->LOJA
		cItem	 := PADR(Iif(TNF->TPOPER == "S",STRZERO(Val(aReg[4]),2),STRZERO(Val(aReg[4]),4)),4) 
		cEspec	 := PADR(SPEDModNot(Alltrim(aReg[05])),5)   
		cCodPrd := TIT->CODITE
		cDocEnt := PADR(Alltrim(aReg[06]),9)	
		cSerEnt := PADL(Alltrim(aReg[07]),3)
		dEmissa := SPConvDate(aReg[08],08)
		nQuant	 := Val(StrTran(aReg[10],",",".")) 
		nVunit  := Val(StrTran(aReg[11],",",".")) 
		nValBSt := Val(StrTran(aReg[12],",",".")) 
		cForne	 := PADR(Alltrim(aReg[13]),6)
		cLojEnt := PADR(Alltrim(aReg[14]),2)			
		cChvNFE := aReg[15] 
		cIteNFE := aReg[16]
		nVLUNOP := Val(StrTran(aReg[17],",","."))
		nPICMSE := Val(StrTran(aReg[18],",","."))
		nALQSTE := Val(StrTran(aReg[19],",","."))
		nVLUNRE := Val(StrTran(aReg[20],",","."))
		cRESPRE := aReg[21]
		cMOTRES := aReg[22]
		cCHNFRT := aReg[23]
		cPANFRT := aReg[24]
		cLJPANF := aReg[25]
		cSRNFRT := aReg[26]
		cNRNFRT := aReg[27]
		cITNFRT := aReg[28]
		cCODDA  := aReg[29]
		cNUMDA  := aReg[30]
		nBSULMT := Val(StrTran(aReg[31],",","."))
		nVLUNCR := Val(StrTran(aReg[32],",","."))
		
		dbSelectArea("CD0")
		dbSetOrder(2)			
		
		If !CD0->(dbSeek(xFilial("CD0")+cTipMov+cSerie+cNumDoc+cCliFor+cLoja+cItem+cCodPrd+cDocEnt+cSerEnt+cEspec+cForne+cLojEnt+cIteNFE))
			RecLock("CD0", .T.) 
		Else 
			RecLock("CD0", .F.)
		EndIf	
								
		CD0->CD0_FILIAL	:= xFilial("CD0")
		CD0->CD0_TPMOV	:= cTipMov
		CD0->CD0_ESPECI	:= cEspec
		CD0->CD0_DOC		:= cNumDoc
		CD0->CD0_SERIE	:= cSerie
		CD0->CD0_ITEM		:= cItem
		CD0->CD0_CLIFOR	:= cCliFor
		CD0->CD0_LOJA		:= cLoja
		CD0->CD0_COD		:= cCodPrd
		CD0->CD0_QUANT	:= nQuant 
		CD0->CD0_VUNIT	:= nVunit
		CD0->CD0_VALBST	:= nValBSt
		CD0->CD0_DOCENT	:= cDocEnt 	
		CD0->CD0_SERENT	:= cSerEnt	
		CD0->CD0_FORNE	:= cForne
		CD0->CD0_LOJENT	:= cLojEnt
		CD0->CD0_EMISSA	:= dEmissa
		CD0->CD0_CHVNFE	:= cChvNFE 
		CD0->CD0_ITENFE	:= cIteNFE
		CD0->CD0_VLUNOP	:= nVLUNOP
		CD0->CD0_PICMSE	:= nPICMSE
		CD0->CD0_ALQSTE	:= nALQSTE
		CD0->CD0_VLUNRE	:= nVLUNRE
		CD0->CD0_RESPRE	:= cRESPRE
		CD0->CD0_MOTRES	:= cMOTRES  
		CD0->CD0_CHNFRT	:= cCHNFRT
		CD0->CD0_PANFRT	:= cPANFRT
		CD0->CD0_LJPANF	:= cLJPANF
		CD0->CD0_SRNFRT	:= cSRNFRT
		CD0->CD0_NRNFRT	:= cNRNFRT
		CD0->CD0_ITNFRT	:= cITNFRT
		CD0->CD0_CODDA	:= cCODDA
		CD0->CD0_NUMDA	:= cNUMDA
		CD0->CD0_BSULMT	:= nBSULMT
		CD0->CD0_VLUNCR	:= nVLUNCR
		If FindFunction("FWUUID") .And. CD0->(FieldPos("CD0_ID")) > 0 
			CD0->CD0_ID := FWUUID("MATA926")
		Endif			
		lRegC176			:= .T.
		CD0->(MsUnLock())		
		
	Else
		AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
	EndIf
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC195  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³              LANCAMENTOS/AJUSTES DO DOCUMENTO              ³±±
±±³          ³- Leitura do Registro C195                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC195(nScan)

Local cNumDoc := "" 
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cEspec  := ""
Local cTipMov := ""
Local cItem	:= ""
Local cFormul := ""
Local cSeq	  	:= ""
Local cCodObs := ""
Local cTplanc	:= "" 
local nY		:= 0

// acrescenta a quantidade correta de posicoes do registro C195
If len(aReg) < 15 
	For nY := (len(aReg)+1) to 15
		AADD(aReg,"")
	Next nY
EndIF

Default nScan := 0

If nScan > 0
  	If TNF->(DBSeek(PADR(aRegC195[nScan][3],60))) .And. TIT->(DBSeek(PADR(aRegC195[nScan][3],60)+aRegC195[nScan][13]))		
		cTipMov := TNF->TPOPER
		cNumDoc := TNF->NUMERO
		cSerie  := TNF->SERIE
		cCliFor := TNF->CLIFOR
		cLoja   := TNF->LOJA
		cItem	 := PADR(IIf(TNF->TPOPER == "S",STRZERO(Val(aRegC195[nScan][13]),2),STRZERO(Val(aRegC195[nScan][13]),4)),4)
		cEspec	:= TNF->ESPECIE
		cSeq	:= PADR(aRegC195[nScan][14],3)
		cCodObs := Alltrim(aRegC195[nScan][4])
		cFormul := Iif(TNF->EMIT=="0","S"," ")
		cTplanc := Alltrim(aRegC195[nScan][15]) 
		
		If TCL->(dbSeek (PADR(cCodObs,15)))			
			If !CC6->(dbSeek(xFilial("CC6")+TCL->CODLAN))
				AADD(aLogSPED,{nLinha,"0460",5,"Código de Lançamento nao cadastrado no Protheus (tabela CC6): " + Alltrim(TCL->CODLAN)})
			Else			
				dbSelectArea("CDA")
				dbSetOrder(1)
				If !CDA->(dbSeek(xFilial("CDA")+cTipMov+cEspec+cFormul+cNumDoc+cSerie+cCliFor+cLoja+cItem+cSeq))
					RecLock("CDA", .T.)
				Else 
					RecLock("CDA", .F.)
				EndIf				
				CDA->CDA_FILIAL		:= xFilial("CDA")
				CDA->CDA_TPMOVI		:= cTipMov  
				CDA->CDA_ESPECI		:= cEspec
				CDA->CDA_FORMUL		:= cFormul
				CDA->CDA_NUMERO		:= cNumDoc
				CDA->CDA_SERIE		:= cSerie
				CDA->CDA_NUMITE		:= cItem
				CDA->CDA_CLIFOR		:= cCliFor
				CDA->CDA_LOJA			:= cLoja
				CDA->CDA_IFCOMP		:= cCodObs 
				CDA->CDA_SEQ			:= cSeq
				CDA->CDA_CODLAN		:= TCL->CODLAN
				CDA->CDA_CALPRO		:= "2"
				CDA->CDA_BASE			:= Val(StrTran(aRegC195[nScan][9],",","."))
				CDA->CDA_ALIQ			:= Val(StrTran(aRegC195[nScan][10],",","."))
				CDA->CDA_VALOR		:= Val(StrTran(aRegC195[nScan][11],",","."))
				CDA->CDA_TPLANC		:= cTplanc 						
				MsUnLock()								
			EndIf
		Else
			AADD(aLogSPED,{nLinha,cReg,4,"Código de Lançamento nao relacionado no registro 0460: " + Alltrim(aRegC195[nScan][4])})
		EndIf
	Else
		AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aRegC195[nScan][3])})
	EndIf
Else 
	If TNF->(DBSeek(PADR(aReg[3],60))) .And. TIT->(DBSeek(PADR(aReg[3],60)+aReg[13]))		
		cTipMov := TNF->TPOPER
		cNumDoc := TNF->NUMERO
		cSerie  := TNF->SERIE
		cCliFor := TNF->CLIFOR
		cLoja   := TNF->LOJA
		cItem	:= PADR(Iif(TNF->TPOPER == "S",STRZERO(Val(aReg[13]),2),STRZERO(Val(aReg[13]),4)),4)
		cEspec	:= TNF->ESPECIE
		cSeq	:= PADR(aReg[14],3)
		cCodObs := Alltrim(aReg[4])
		cFormul := Iif(TNF->EMIT=="0","S"," ")
		cTplanc := Alltrim(aReg[15])
		
		If TCL->(dbSeek (PADR(cCodObs,15)))			
			If !CC6->(dbSeek(xFilial("CC6")+TCL->CODLAN))
				AADD(aLogSPED,{nLinha,"0460",5,"Código de Lançamento nao cadastrado no Protheus (tabela CC6): " + Alltrim(TCL->CODLAN)})
			Else			
				dbSelectArea("CDA")
				dbSetOrder(1)
				If !CDA->(dbSeek(xFilial("CDA")+cTipMov+cEspec+cFormul+cNumDoc+cSerie+cCliFor+cLoja+cItem+cSeq))
					RecLock("CDA", .T.)
				Else 
					RecLock("CDA", .F.)
				EndIf
				CDA->CDA_FILIAL		:= xFilial("CDA")
				CDA->CDA_TPMOVI		:= cTipMov  
				CDA->CDA_ESPECI		:= cEspec
				CDA->CDA_FORMUL		:= cFormul
				CDA->CDA_NUMERO		:= cNumDoc
				CDA->CDA_SERIE		:= cSerie
				CDA->CDA_NUMITE		:= cItem
				CDA->CDA_CLIFOR		:= cCliFor
				CDA->CDA_LOJA			:= cLoja
				CDA->CDA_IFCOMP		:= cCodObs 
				CDA->CDA_SEQ			:= cSeq
				CDA->CDA_CODLAN		:= TCL->CODLAN
				CDA->CDA_CALPRO		:= "2"
				CDA->CDA_BASE			:= Val(StrTran(aReg[9],",","."))
				CDA->CDA_ALIQ			:= Val(StrTran(aReg[10],",","."))
				CDA->CDA_VALOR		:= Val(StrTran(aReg[11],",","."))
				CDA->CDA_TPLANC		:= cTplanc
				lRegC195				:= .T.
				MsUnLock()
					
			EndIf
		Else
			AADD(aLogSPED,{nLinha,cReg,4,"Código de Lançamento nao relacionado no registro 0460: " + Alltrim(aReg[4])})
		EndIf
	Else
		AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])}) 
	EndIf
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC405  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                       REDUCAO Z                            ³±±
±±³          ³- Leitura do Registro C405                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC405()

Local nX    := 0
Local dData := SPConvDate(aReg[4],4,"D",.T.)

	RecLock("RDZ", .T.)
	RDZ->DTMOVTO	:= SPConvDate(aReg[4],4)
	RDZ->NUMERO		:= aReg[14]
	RDZ->PDV		:= aReg[3]
	RDZ->SERPDV		:= aReg[16]
	RDZ->NUMREDZ	:= aReg[15]
	RDZ->GTINI		:= Val(StrTran(aReg[10],",","."))
	RDZ->GTFINAL	:= Val(StrTran(aReg[8],",","."))
	RDZ->NUMINI		:= aReg[11]
	RDZ->NUMFIM		:= aReg[7]
	RDZ->VALCON		:= Val(StrTran(aReg[9],",","."))
	RDZ->DESC		:= Val(StrTran(aReg[12],",","."))
	RDZ->COO		:= aReg[6]
	RDZ->IMPDEBT	:= Val(StrTran(aReg[13],",","."))
	RDZ->CRO		:= aReg[5]
	RDZ->CANCEL		:= 0
	RDZ->SUBTRIB	:= 0
	RDZ->ISENTO		:= 0
	RDZ->NTRIB		:= 0
	RDZ->OUTROSR	:= 0
	RDZ->ISS		:= 0
	For nX := 1 to len(aAliqZ)
		&("RDZ->"+aAliqZ[nX])	:= 0
	Next
	MsUnLock()

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC420  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                    TOTAIS REDUCAO Z                        ³±±
±±³          ³- Leitura do Registro C420                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC420()

Local nPos  := 0
Local dData := SPConvDate(aReg[6],6,"D",.T.)

If RDZ->(dbSeek (PADR(aReg[3],10)+DTOS(dData)+NUMREDZ))
	RecLock("RDZ", .F.)
	Do Case
		Case Substr(aReg[4],1,1) == "T" .Or. Substr(aReg[4],3,1) == "T"
			cAliq := ALLTRIM(STR(Val(StrTran(aReg[9],",","."))))
			cField := "BAS"+cAliq
			If (nPos := ASCAN(aAliqZ,cField)) > 0
				&("RDZ->"+cField) += Val(StrTran(aReg[8],",","."))
			EndIf
		Case UPPER(Substr(aReg[4],1,3)) == "CAN"
			RDZ->CANCEL += Val(StrTran(aReg[8],",","."))
		Case (Substr(aReg[4],1,1) == "T" .And. Substr(aReg[4],2,1) <> "S") .Or. UPPER(Substr(aReg[4],1,2)) == "F1"
			RDZ->SUBTRIB += Val(StrTran(aReg[8],",","."))
		Case Substr(aReg[4],1,1) == "I" .And. Substr(aReg[4],2,1) <> "S"
			RDZ->ISENTO += Val(StrTran(aReg[8],",","."))
		Case Substr(aReg[4],1,1) == "N" .And. Substr(aReg[4],2,1) <> "S"
			RDZ->NTRIB += Val(StrTran(aReg[8],",","."))
		Case UPPER(Substr(aReg[4],1,4)) == "OPNF"
			RDZ->OUTROSR += Val(StrTran(aReg[8],",","."))
		Case Substr(aReg[4],1,1) == "S" .Or. Substr(aReg[4],3,1) == "S"
			RDZ->ISS += Val(StrTran(aReg[8],",","."))
	EndCase
	MsUnLock()
	
Else
	AADD(aLogSPED,{nLinha,cReg,3,"Nao encontrado registro de reducao (C405) correspondente"})
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GravaRDZ  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                    TOTAIS REDUCAO Z                        ³±±
±±³          ³- Leitura do Registro C420                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GravaRDZ()

Local aCampos		:= {,,,,,,,,,,,,,,,,,}
Local aCamImp		:= {}
Local cLoja		:= ""
Local dDataMovto	:= Date()
Local cCOOIni		:= ""
Local nGTIni		:= 0
Local nImpdebt	:= 0
Local  nX 			:= 0 

RDZ->(dbGoTop())
Do While RDZ->(!EOF())

	cLoja := xFilial("SFI")
	dDataMovto :=  RDZ->DTMOVTO
	cCOOIni := RDZ->NUMINI
	nGTIni := RDZ->GTINI
	nImpdebt := RDZ->IMPDEBT
	
	aCampos[1]  := cLoja  			
	aCampos[2]  := RDZ->PDV  		
	aCampos[3]  := RDZ->SERPDV  	
	aCampos[4]  := RDZ->NUMREDZ  	
	aCampos[5]  := cValToChar(RDZ->GTFINAL) 	
	aCampos[6]  := cCOOIni  			
	aCampos[7]  := RDZ->NUMFIM  	
	aCampos[8]  := cValToChar(RDZ->CANCEL)
	aCampos[9]  := cValToChar(RDZ->VALCON)
	aCampos[10] := cValToChar(RDZ->DESC)  
	aCampos[11] := cValToChar(RDZ->SUBTRIB)
	aCampos[12] := cValToChar(RDZ->ISENTO) 
	aCampos[13] := cValToChar(RDZ->NTRIB) 	
	aCampos[14] := cValToChar(RDZ->ISS)  	
	aCampos[15] := RDZ->COO  		
	aCampos[16] := cValToChar(RDZ->OUTROSR) 
	aCampos[17] := ""					
	aCampos[18] := RDZ->CRO			
	
	For nX := 1 to len(aAliqZ)
		AADD(aCamImp,{ "FI_"+aAliqZ[nX] , &("RDZ->"+aAliqZ[nX]) } )
	Next 
	
	Lj160Grv(dDataMovto,cCOOIni,nGTIni,aCampos,,,aCamImp,nImpdebt,,cLoja)  

	RDZ->(dbSkip())
	
EndDo

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC500  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³            INFORMACOES COMPLEMENTARES NFCEE                ³±±
±±³          ³- Leitura do Registro C500                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC500(lRegDel)

Local cNumDoc := ""
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cEspec  := ""
Local cTipMov := ""
Local cTpLiga := ""
Local nX		:= 0

Default lRegDel := .F.

If lRegDel
	For nX := 1 To Len(aRegC500)
		cTpLiga := aRegC500[nX][10]

		If TNF->(DBSeek(PADR(aRegC500[nX][3],60)))
			cNumDoc := TNF->NUMERO
			cTipMov := TNF->TPOPER
			cSerie  := TNF->SERIE
			cCliFor := TNF->CLIFOR
			cLoja   := TNF->LOJA
			cEspec	:= TNF->ESPECIE
			//
			dbSelectArea("SFU")
			dbSetOrder(1)
			if !SFU->(dbSeek(xFilial("SFU")+cTipMov+cSerie+cNumDoc+cCliFor+cLoja))
				RecLock("SFU", .T.)
			else 
				RecLock("SFU", .F.)
			endif
				
			SFU->FU_FILIAL	:= xFilial("SFU")
			SFU->FU_TIPOMOV	:= cTipMov
			SFU->FU_DOC		:= cNumDoc
			SFU->FU_SERIE		:= cSerie
			SFU->FU_ESPECIE	:= cEspec
			SFU->FU_CLIFOR	:= cCliFor
			SFU->FU_LOJA		:= cLoja
			SFU->FU_ITEM		:= aRegC500[nX][12] // Nova posição 12 do arquivo para identificar o Item 
			SFU->FU_COD		:= aRegC500[nX][13] // Nova posição 13 do arquivo para identificar o Codigo 
			//SFU->FU_TPCLASS	:= aRegC500[nX][14]
			SFU->FU_CLASCON	:= aRegC500[nX][4]
			//SFU->FU_GRPCLAS	:= aRegC500[nX][15]
			//SFU->FU_CLASSIF	:= aRegC500[nX][16]
			SFU->FU_VALTERC	:= Val(StrTran(aRegC500[nX][7],",","."))
			//SFU->FU_TIPOREC	:= aRegC500[nX][17]
			//SFU->FU_RECEP	:= aRegC500[nX][18]
			//SFU->FU_LOJAREC	:= aRegC500[nX][19]
			SFU->FU_CONSTOT	:= Val(aRegC500[nX][5])
			SFU->FU_VLFORN 	:= Val(StrTran(aRegC500[nX][6],",","."))
			SFU->FU_VOL115	:= aRegC500[nX][9]
			SFU->FU_CHV115	:= aRegC500[nX][8]
			SFU->FU_TIPLIGA	:= cTpLiga
			SFU->FU_GRUPT		:= aRegC500[nX][11]
			lRegC500			:= .T.
			MsUnLock()	
		Else
			AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aRegC500[nX][3])})
		EndIf
	Next
Else
	cTpLiga := aReg[10]

	If TNF->(DBSeek(PADR(aReg[3],60)))
		cNumDoc := TNF->NUMERO
		cTipMov := TNF->TPOPER
		cSerie  := TNF->SERIE
		cCliFor := TNF->CLIFOR
		cLoja   := TNF->LOJA
		cEspec	:= TNF->ESPECIE
		//
		dbSelectArea("SFU")
		dbSetOrder(1)
		if !SFU->(dbSeek(xFilial("SFU")+cTipMov+cSerie+cNumDoc+cCliFor+cLoja))
			RecLock("SFU", .T.)
		else 
			RecLock("SFU", .F.)
		endif
			
		SFU->FU_FILIAL	:= xFilial("SFU")
		SFU->FU_TIPOMOV	:= cTipMov
		SFU->FU_DOC		:= cNumDoc
		SFU->FU_SERIE		:= cSerie
		SFU->FU_ESPECIE	:= cEspec
		SFU->FU_CLIFOR	:= cCliFor
		SFU->FU_LOJA		:= cLoja
		SFU->FU_ITEM		:= aReg[12] // Nova posição 12 do arquivo para identificar o Item 
		SFU->FU_COD		:= aReg[13] // Nova posição 13 do arquivo para identificar o Codigo 
		//SFU->FU_TPCLASS	:= aReg[14]
		SFU->FU_CLASCON	:= aReg[4]
		//SFU->FU_GRPCLAS	:= aReg[15]
		//SFU->FU_CLASSIF	:= aReg[16]
		SFU->FU_VALTERC	:= Val(StrTran(aReg[7],",","."))
		//SFU->FU_TIPOREC	:= aReg[17]
		//SFU->FU_RECEP	:= aReg[18]
		//SFU->FU_LOJAREC	:= aReg[19]
		SFU->FU_CONSTOT	:= Val(aReg[5])
		SFU->FU_VLFORN 	:= Val(StrTran(aReg[6],",","."))
		SFU->FU_VOL115	:= aReg[9]
		SFU->FU_CHV115	:= aReg[8]
		SFU->FU_TIPLIGA	:= cTpLiga
		SFU->FU_GRUPT		:= aReg[11]
		lRegC500			:= .T.
		MsUnLock()	
	Else
		AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
	EndIf
EndIf

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC600  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³            INFORMACOES COMPLEMENTARES GAS/AGUA             ³±±
±±³          ³- Leitura do Registro C600                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC600()

Local cNumDoc := ""
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cEspec  := ""
Local cTipMov := ""

If TNF->(DBSeek(PADR(aReg[3],60)))
	cNumDoc := TNF->NUMERO
	cTipMov := TNF->TPOPER
	cSerie  := TNF->SERIE
	cCliFor := TNF->CLIFOR
	cLoja   := TNF->LOJA
	cEspec	:= TNF->ESPECIE
	//
	If cEspec == "NFCFG"
		If !CD3->(dbSeek(xFilial("CD3")+cTipMov+cSerie+cNumDoc+cCliFor+cLoja))
			RecLock("CD3", .T.)
			CD3->CD3_FILIAL	:= xFilial("CD3")
			CD3->CD3_TPMOV	:= cTipMov
			CD3->CD3_DOC		:= cNumDoc
			CD3->CD3_SERIE	:= cSerie
			CD3->CD3_ESPEC	:= cEspec
			CD3->CD3_CLIFOR	:= cCliFor
			CD3->CD3_LOJA	:= cLoja
//			CD3->CD3_TPCLAS	:= ""
			CD3->CD3_CLASCO	:= aReg[4]
			CD3->CD3_VLTERC	:= aReg[6]
//			CD3->CD3_TPREC	:= ""
//			CD3->CD3_RECEP	:= ""
//			CD3->CD3_LOJARE	:= ""
			MsUnLock()
		EndIf
		
	ElseIf cEspec == "NFFA"
		If !CD4->(dbSeek(xFilial("CD4")+cTipMov+cSerie+cNumDoc+cCliFor+cLoja))
			RecLock("CD4", .T.)
			CD4->CD4_FILIAL	:= xFilial("CD4")
			CD4->CD4_TPMOV	:= cTipMov
			CD4->CD4_DOC		:= cNumDoc
			CD4->CD4_SERIE	:= cSerie
			CD4->CD4_ESPEC	:= cEspec
			CD4->CD4_CLIFOR	:= cCliFor
			CD4->CD4_LOJA	:= cLoja
//			CD4->CD4_TPCLAS	:= ""
			CD4->CD4_CLASCO	:= aReg[4]
			CD4->CD4_VLTERC	:= aReg[6]
//			CD4->CD4_TPREC	:= ""
//			CD4->CD4_RECEP	:= ""
//			CD4->CD4_LOJARE	:= ""
			MsUnLock()
		EndIf
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
EndIf

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC700  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³   INFORMACOES COMPLEMENTARES COMUNICACAO/TELECOMUNICACAO   ³±±
±±³          ³- Leitura do Registro C700                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC700(lRegDel)

Local cNumDoc := ""
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cEspec  := ""
Local cTipMov := ""
Local nX		:= 0

Default lRegDel := .F.

If lRegDel
	For nX := 1 To Len(aRegC700)
		If TNF->(DBSeek(PADR(aRegC700[nX][3],60)))
			cNumDoc := TNF->NUMERO
			cTipMov := TNF->TPOPER
			cSerie  := TNF->SERIE
			cCliFor := TNF->CLIFOR
			cLoja   := TNF->LOJA
			cEspec	:= TNF->ESPECIE
			//
			
			dbSelectArea("SFX")
			dbSetOrder(1)
			if !SFX->(dbSeek(xFilial("SFX")+cTipMov+cSerie+cNumDoc+cCliFor+cLoja))
				RecLock("SFX", .T.)
			else 
				RecLock("SFX", .F.)
			endif
			
			
			SFX->FX_FILIAL	:= xFilial("SFX")
			SFX->FX_TIPOMOV	:= cTipMov
			SFX->FX_DOC		:= cNumDoc
			SFX->FX_SERIE	:= cSerie
			SFX->FX_ESPECIE	:= cEspec
			SFX->FX_CLIFOR	:= cCliFor
			SFX->FX_LOJA	:= cLoja
			SFX->FX_ITEM	:= aRegC700[nX][9]
			SFX->FX_COD		:= aRegC700[nX][10]
		//	SFX->FX_TPCLASS	:= 
			SFX->FX_CLASCON	:= aRegC700[nX][4]
		//	SFX->FX_GRPCLAS	:= 
		//	SFX->FX_CLASSIF	:= 
			SFX->FX_VALTERC	:= Val(StrTran(aRegC700[nX][5],",","."))
		//	SFX->FX_TIPOREC	:= 
		//	SFX->FX_RECEP	:= 
		//	SFX->FX_LOJAREC	:= 
			SFX->FX_VOL115	:= aRegC700[nX][6]
			SFX->FX_CHV115	:= aRegC700[nX][7]
			SFX->FX_TPASSIN	:= aRegC700[nX][8]
			lRegC700 := .T.
			MsUnLock()	
		Else
			AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aRegC700[nX][3])})
		EndIf
	Next
Else
	If TNF->(DBSeek(PADR(aReg[3],60)))
		cNumDoc := TNF->NUMERO
		cTipMov := TNF->TPOPER
		cSerie  := TNF->SERIE
		cCliFor := TNF->CLIFOR
		cLoja   := TNF->LOJA
		cEspec	:= TNF->ESPECIE
		//
		
		dbSelectArea("SFX")
		dbSetOrder(1)
		if !SFX->(dbSeek(xFilial("SFX")+cTipMov+cSerie+cNumDoc+cCliFor+cLoja))
			RecLock("SFX", .T.)
		else 
			RecLock("SFX", .F.)
		endif
		
		
		SFX->FX_FILIAL	:= xFilial("SFX")
		SFX->FX_TIPOMOV	:= cTipMov
		SFX->FX_DOC		:= cNumDoc
		SFX->FX_SERIE	:= cSerie
		SFX->FX_ESPECIE	:= cEspec
		SFX->FX_CLIFOR	:= cCliFor
		SFX->FX_LOJA	:= cLoja
		SFX->FX_ITEM	:= aReg[9]
		SFX->FX_COD		:= aReg[10]
	//	SFX->FX_TPCLASS	:= 
		SFX->FX_CLASCON	:= aReg[4]
	//	SFX->FX_GRPCLAS	:= 
	//	SFX->FX_CLASSIF	:= 
		SFX->FX_VALTERC	:= Val(StrTran(aReg[5],",","."))
	//	SFX->FX_TIPOREC	:= 
	//	SFX->FX_RECEP	:= 
	//	SFX->FX_LOJAREC	:= 
		SFX->FX_VOL115	:= aReg[6]
		SFX->FX_CHV115	:= aReg[7]
		SFX->FX_TPASSIN	:= aReg[8]
		lRegC700 := .T.
		MsUnLock()	
	Else
		AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
	EndIf
EndIf

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC750  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³           INFORMACOES SOBRE O TERMINAL FATURADO            ³±±
±±³          ³- Leitura do Registro C750                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC750()

Local cNumDoc := ""
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cEspec  := ""
Local cTipMov := ""

If TNF->(DBSeek(PADR(aReg[3],60)))
	cNumDoc := TNF->NUMERO
	cTipMov := TNF->TPOPER
	cSerie  := TNF->SERIE
	cCliFor := TNF->CLIFOR
	cLoja   := TNF->LOJA
	cEspec	:= TNF->ESPECIE
	//
	If SFX->(dbSeek(xFilial("SFX")+cTipMov+cSerie+cNumDoc+cCliFor+cLoja))
		RecLock("SFX", .F.)
	Else
		RecLock("SFX", .T.)
		SFX->FX_FILIAL	:= xFilial("SFX")
		SFX->FX_TIPOMOV	:= cTipMov
		SFX->FX_DOC		:= cNumDoc
		SFX->FX_SERIE	:= cSerie
		SFX->FX_ESPECIE	:= cEspec
		SFX->FX_CLIFOR	:= cCliFor
		SFX->FX_LOJA	:= cLoja
	EndIf
	SFX->FX_TIPSERV		:= aReg[4]
	SFX->FX_DTINI		:= SPConvDate(aReg[5],5)
	SFX->FX_DTFIM		:= SPConvDate(aReg[6],6)
	SFX->FX_PERFIS		:= aReg[7]
	SFX->FX_AREATER		:= aReg[9]
	SFX->FX_TERMINA		:= aReg[10]
	MsUnLock()
Else
	AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
EndIf

Return .T.

//-----------------------------------------------------------------------
/*/{Protheus.doc} RegC805
CT-e CONHECIMENTO DE TRANSPORTE ELETRONICO (MODELO 57)
- Leitura do Registro C805

@author Eduardo A O Silva
@since 14.04.2014
@version 1.0 

@obs   		
/*/
//-----------------------------------------------------------------------
Function PTRegC805()

if !TC805->(DBSeek(PADR(aReg[3],60)))
	RecLock("TC805", .T.)
	TC805->C805NFID	:= aReg[3]
	TC805->CHVCTE		:= aReg[4]
	if aReg[5] == "0"
		TC805->TPCTE	:= "N"
	elseif aReg[5] == "1"
		TC805->TPCTE	:= "C"
	elseif aReg[5] == "2"
		TC805->TPCTE	:= "A"
	else
		TC805->TPCTE	:= "S"
	endif	
	TC805->CHVCTEREF	:= aReg[6]
	 
	MsUnLock()		
else
	AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
endif

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC810  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                   COMPLEMENTO CTR                          ³±±
±±³          ³- Leitura do Registro C810                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC810()

If TNF->(DBSeek(PADR(aReg[3],60)))
	If !CFR->(dbSeek (PADR(aReg[3],60)))
		RecLock("CFR", .T.)
		CFR->FRNFID		:= aReg[3]
		CFR->TIPTRA		:= "1"
		CFR->DEVFRE 	:= aReg[20]
		If !Empty(aReg[17]) .And. TPA->(dbSeek(PADR(aReg[17],60)))
			CFR->CODCLREM	:= TPA->CODPROT
			CFR->LOJCLREM	:= TPA->LOJAPRT
		EndIf
		If !Empty(aReg[18]) .And. TPA->(dbSeek(PADR(aReg[18],60)))
			CFR->CODCLDES	:= TPA->CODPROT
			CFR->LOJCLDES	:= TPA->LOJAPRT
		EndIf
		If !Empty(aReg[4]) .And. TPA->(dbSeek(PADR(aReg[4],60)))
			CFR->CODCLCON	:= TPA->CODPROT
			CFR->LOJCLCON	:= TPA->LOJAPRT
		EndIf
		If !Empty(aReg[5]) .And. TPA->(dbSeek(PADR(aReg[5],60)))
			CFR->CODCLDPC	:= TPA->CODPROT
			CFR->LOJCLDPC	:= TPA->LOJAPRT
		EndIf
		If !Empty(aReg[19]) .And. TPA->(dbSeek(PADR(aReg[19],60)))
			CFR->CODCLCAL	:= TPA->CODPROT
			CFR->LOJCLCAL	:= TPA->LOJAPRT
		EndIf
		MsUnLock()
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC856  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                   NOTAS DO CLIENTE                         ³±±
±±³          ³- Leitura do Registro C856                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegC856()

If TNF->(DBSeek(PADR(aReg[3],60)))
	If !NFC->(dbSeek (PADR(aReg[3],60)))
		RecLock("NFC", .T.)
		NFC->NCNFID		:= aReg[3]
		NFC->NCDOC		:= aReg[6]
		NFC->NCSERIE	:= aReg[5]
		NFC->CODPRO		:= aReg[14]
		NFC->NCEMIS		:= SPConvDate(aReg[7],7)
		NFC->QTDVOL		:= Val(StrTran(aReg[11],",","."))
		NFC->PESO		:= Val(StrTran(aReg[12],",","."))
		NFC->NCVALOR	:= Val(StrTran(aReg[9],",","."))
		MsUnLock()
	EndIf
Else
	AADD(aLogSPED,{nLinha,cReg,3,"Documento fiscal não encontrado: " + Alltrim(aReg[3])})
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SPGravaNf ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula totais da NF com base no registro de itens         ³±±
±±³          ³  e impostos em seguida prepara arrays para processamento   ³±±
±±³          ³  da rotina automatica. Caso seja um documento de entrada   ³±±
±±³          ³  sera utilizada a rotina do MATA103. Caso seja saida sera  ³±±
±±³          ³  utilizada a função MaNFS2NFS (MATA461)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SPGravaNf(cEmp,cFil)

Local aCabNFE	:= {} //Cabecalho da NF de Entrada
Local aCabNFS	:= {} //Cabecalho da NF de Saida
Local aItemNFE	:= {} //Itens da NF de Entrada
Local aItemNFS	:= {} //Itens da NF de Saida
local aAreaTNF	:= {}
//Array com os valores de impostos acumulado por NF
Local aImp		:= {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
Local cTpOper 	:= ""
Local nREDBICM	:= 0
Local nBASEICM	:= 0
Local nVALICM	:= 0
Local nBASICMST	:= 0
Local nVALICMST	:= 0
Local nBASEIPI	:= 0
Local nVALIPI	:= 0
Local nBASEISS	:= 0
Local nVALISS	:= 0
Local nBASEPIS	:= 0
Local nVALPIS	:= 0
Local nBASPISST	:= 0
Local nVALPISST	:= 0
Local nBASECOF	:= 0
Local nVALCOF	:= 0
Local nBASCOFST	:= 0
Local nVALCOFST	:= 0
Local nBASEIR	:= 0
Local nVALIR	:= 0
Local nBASEPREV	:= 0
Local nVALPREV	:= 0
Local lOkItem	:= .T.
Local aValsPECab:= {}
Local aValsPEIte:= {}

aAreaTNF := TNF->(GetArea())
TNF->(dbGoTop())
Do While TNF->(!EOF())
	
	If (TNF->TPOPER == "E" .And. !(TNF->TIPODOC$"DB")) .Or. (TNF->TPOPER == "S" .And. (TNF->TIPODOC$"DB"))
		if !SA2->(dbSeek(xFilial("SA2")+TNF->CLIFOR+TNF->LOJA))
			AADD(aLogSPED,"Fornecedor nao cadastrado: " + Alltrim(TNF->CLIFOR)+"/"+Alltrim(TNF->LOJA) + ". A NF " + Alltrim(TNF->NFID) + " nao sera importada")
			TNF->(dbSkip())
			Loop
		endif
	Else
		if !SA1->(dbSeek(xFilial("SA1")+TNF->CLIFOR+TNF->LOJA))
			AADD(aLogSPED,"Cliente nao cadastrado: " + Alltrim(TNF->CLIFOR)+"/"+Alltrim(TNF->LOJA) + ". A NF " + Alltrim(TNF->NFID) + " nao sera importada")
			TNF->(dbSkip())
			Loop
		endif
	EndIf
	
	nREDBICM	:= 0
	nBASEICM	:= 0
	nVALICM		:= 0
	nBASICMST	:= 0
	nVALICMST	:= 0
	nBASEIPI	:= 0
	nVALIPI		:= 0
	nBASEISS	:= 0
	nVALISS		:= 0
	nBASEPIS	:= 0
	nVALPIS		:= 0
	nBASPISST	:= 0
	nVALPISST	:= 0
	nBASECOF	:= 0
	nVALCOF		:= 0
	nBASCOFST	:= 0
	nVALCOFST	:= 0
	nBASEIR		:= 0
	nVALIR		:= 0
	nBASEPREV	:= 0
	nVALPREV	:= 0
	cTpOper 	:= TNF->TPOPER
	aCabNFE		:= {}
	aItemNFE	:= {}
	aCabNFS		:= {}
	aItemNFS 	:= {}
	aImp		:= {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
	lOkItem		:= .T.
	aValsPEIte  := {}
	
	TIT->(dbSetOrder(1))
	If TIT->(dbSeek(TNF->NFID))
		Do While TIT->(!EOF()) .And. TNF->NFID == TIT->ITNFID .And. lOkItem
		
			TIP->(dbSeek(TIT->ITNFID+TIT->NUMITE))
			Do While TIP->(!EOF()) .And. TIT->ITNFID == TIP->IPNFID .And. TIT->NUMITE == TIP->IPNUMITE

				
				//Atualiza valores no registro do item
				RecLock("TIT", .F.)
				
				//ICMS
				If TIP->TPTRIB == "01"
					TIT->ITBASEICM		:= TIP->BASE
					TIT->ALIQICM		:= TIP->ALIQ
					TIT->ITVALICM		:= TIP->VLR
					TIT->CSTICM			:= TIP->CST
					aImp[IP_BASICM]		+= TIP->BASE
					aImp[IP_VLRICM]		+= TIP->VLR
					aImp[IP_ALQICM]		:= IIF(aImp[IP_ALQICM]>0,aImp[IP_ALQICM],TIP->ALIQ)
					
				//ICMS-ST
				ElseIf TIP->TPTRIB == "02"
					TIT->ITBAICMST		:= TIP->BASE
					if lConsidTXT
						TIT->ALIQSOL	:= TIP->ALIQ
						TIT->CSTICM		:= TIP->CST
					endif
					TIT->ITVLICMST		:= TIP->VLR
					TIT->BASNDES			:= TIP->BASNDES
					TIT->ICMNDES			:= TIP->ICMNDES
					aImp[IP_BASICMST]	+= TIP->BASE
					aImp[IP_VLRICMST]	+= TIP->VLR
					
				//IPI
				ElseIf TIP->TPTRIB == "03"
					TIT->ITBASEIPI		:= TIP->BASE
					TIT->ALIQIPI		:= TIP->ALIQ
					TIT->ITVALIPI		:= TIP->VLR
					TIT->CSTIPI			:= TIP->CST
					aImp[IP_BASIPI]		+= TIP->BASE
					aImp[IP_VLRIPI]		+= TIP->VLR
					aImp[IP_ALQIPI]		:= IIF(aImp[IP_ALQIPI]>0,aImp[IP_ALQIPI],TIP->ALIQ)
					
				//ISS
				ElseIf TIP->TPTRIB == "04"
					TIT->ITBASEISS		:= TIP->BASE
					TIT->ALIQISS		:= TIP->ALIQ
					TIT->ITVALISS		:= TIP->VLR
					aImp[IP_BASISS]		+= TIP->BASE
					aImp[IP_VLRISS]		+= TIP->VLR
					aImp[IP_ALQISS]		:= IIF(aImp[IP_ALQISS]>0,aImp[IP_ALQISS],TIP->ALIQ)
					
				//PIS
				ElseIf TIP->TPTRIB == "05"
					TIT->ITBASEPIS		:= TIP->BASE
					TIT->ALIQPIS		:= TIP->ALIQ
					TIT->ITVALPIS		:= TIP->VLR
					TIT->CSTPIS			:= TIP->CST
					aImp[IP_VLRPIS]		+= TIP->VLR
					
				//PIS-ST
				ElseIf TIP->TPTRIB == "06"
					TIT->ITBAPISST		:= TIP->BASE
					TIT->ALQPISST		:= TIP->ALIQ
					TIT->ITVLPISST		:= TIP->VLR
					aImp[IP_BASPISST]	+= TIP->BASE
					aImp[IP_VLRPISST]	+= TIP->VLR
					aImp[IP_ALQPISST]	:= IIF(aImp[IP_ALQPISST]>0,aImp[IP_ALQPISST],TIP->ALIQ)
					
				//COFINS
				ElseIf TIP->TPTRIB == "07"
					TIT->ITBASECOF		:= TIP->BASE
					TIT->ALIQCOF		:= TIP->ALIQ
					TIT->ITVALCOF		:= TIP->VLR
					TIT->CSTCOF			:= TIP->CST
					aImp[IP_VLRCOF]		+= TIP->VLR
					
				//COFINS-ST
				ElseIf TIP->TPTRIB == "08"
					TIT->ITBACOFST		:= TIP->BASE
					TIT->ALQCOFST		:= TIP->ALIQ
					TIT->ITVLCOFST		:= TIP->VLR
					aImp[IP_BASECOFST]	+= TIP->BASE
					aImp[IP_VLRCOFST]	+= TIP->VLR
					aImp[IP_ALQCOFST]	:= IIF(aImp[IP_ALQCOFST]>0,aImp[IP_ALQCOFST],TIP->ALIQ)
					
				//IRRF
				ElseIf TIP->TPTRIB == "09"
					TIT->ITBASEIR		:= TIP->BASE
					TIT->ALQIR			:= TIP->ALIQ
					TIT->ITVALIR		:= TIP->VLR
					aImp[IP_VLRIRRF]	+= TIP->VLR
					
				//INSS
				ElseIf TIP->TPTRIB == "10"
					TIT->ITBAPREV		:= TIP->BASE
					TIT->ALQPREV		:= TIP->ALIQ
					TIT->ITVALPREV		:= TIP->VLR
					
				//CSLL
				ElseIf TIP->TPTRIB == "11"
					TIT->ITBACSLL		:= TIP->BASE
					TIT->ALQCSLL		:= TIP->ALIQ
					TIT->ITVALCSLL		:= TIP->VLR
					
				Else
					AADD(aLogSPED,"Referencia de imposto invalida: " + Alltrim(TIP->TPTRIB) + " - NF: " + Alltrim(TNF->NUMERO)+"/"+Alltrim(TNF->SERIE))
				EndIf
				
				TIT->(MsUnLock())
				
				TIP->(dbSkip())
			EndDo
	  		
			//Acrescenta item da NF no Array de Itens para processamento da rotina automatica
			If cTpOper == "S"
				lOkItem := AdItemSD2(@aItemNFS)
			Else
				lOkItem := AdItemSD1(@aItemNFE)
			EndIf
			
			//Acumula valores do cabeçaçho da NF
			nREDBICM	+= TIT->ITREDBICM
			nBASEICM	+= TIT->ITBASEICM
			nVALICM		+= TIT->ITVALICM
			nBASICMST	+= TIT->ITBAICMST
			nVALICMST	+= TIT->ITVLICMST
			nBASEIPI	+= TIT->ITBASEIPI
			nVALIPI		+= TIT->ITVALIPI
			nBASEISS	+= TIT->ITBASEISS
			nVALISS		+= TIT->ITVALISS
			//nBASEPIS	+= TIT->ITBASEPIS
			//nVALPIS		+= TIT->ITVALPIS
			nBASPISST	+= TIT->ITBAPISST
			nVALPISST	+= TIT->ITVLPISST
			//nBASECOF	+= TIT->ITBASECOF
			//nVALCOF		+= TIT->ITVALCOF
			nBASCOFST	+= TIT->ITBACOFST
			nVALCOFST	+= TIT->ITVLCOFST
			nBASEIR		+= TIT->ITBASEIR
			nVALIR		+= TIT->ITVALIR
			nBASEPREV	+= TIT->ITBAPREV
			nVALPREV	+= TIT->ITVALPREV
			
			//Adiciona alguns valores do Item da NF que serao usados posteriormente no P.E. "MXTOTIT"
			aAdd( 	aValsPEIte,	{	TIT->NUMITE,; 		//01
									TIT->CFOP,;			//02
									TIT->CSTICM,;		//03
									TIT->ITVLRDESC,;	//04
									TIT->ITVLRMERC,;	//05
									TIT->ITVLRUNIT,;	//06
									TIT->ITBAPREV,;		//07
									TIT->ITBASEIR,;		//08
									TIT->ITBASEIPI,;	//09
									TIT->ITBASEISS,;	//10
									TIT->ITBAPISST,;	//11
									TIT->ITBASEPIS,;	//12
									TIT->ITBACOFST,;	//13
									TIT->ITBASECOF,;	//14
									TIT->ITBAICMST,;	//15
									TIT->ITBASEICM,;	//16
									TIT->ALQPREV,;		//17
									TIT->ALQIR,;		//18
									TIT->ALIQIPI,;		//19
									TIT->ALQPISST,;		//20
									TIT->ALIQPIS,;		//21
									TIT->ALIQCOF,;		//22
									TIT->ALQCOFST,;		//23
									TIT->ALIQICM,;		//24
									TIT->ALIQISS,;		//25
									TIT->ITVALPREV,;	//26
									TIT->ITVALIR,;		//27
									TIT->ITVALIPI,;		//28
									TIT->ITVALISS,;		//29
									TIT->ITVLCOFST,;	//30
									TIT->ITVALCOF,;		//31
									TIT->ITVLPISST,;	//32
									TIT->ITVALPIS,;		//33
									TIT->ITVLICMST,;	//34
									TIT->ITVALICM,;		//35
									TIT->ITVLRTOT,;		//36
									TIT->CSTIPI,;		//37
									TIT->CSTPIS,;		//38
									TIT->CSTCOF,;		//39
									TIT->LFTEMICMTX,;	//40
									TIT->CONSUMO,;		//41
									TIT->LFICM,;		//42
									TIT->ITREDBICM,;	//43
									TIT->TEMFECP,;		//44
									TIT->TEMFECPST,;	//45
									TIT->VALFECP,;		//46
									TIT->VFECPST,;		//47 
									TIT->PREDIC,;		//48 
									TIT->TES,; 			//49
									TIT->LFOUTRICM,;	//50
									TIT->CODCCUS,;	//51 
									TIT->ALIQSOL} )	//52 
			
			TIT->(dbSkip())
		EndDo
	Else
		AADD(aLogSPED,"NF sem itens: " + Alltrim(TNF->NUMERO)+"/"+Alltrim(TNF->SERIE))
		lOkItem := .F.
	EndIf
	
	If lOkItem
		
		//Adiciona alguns valores do Cabecalho da NF que serao usados posteriormente no P.E. "MXTOTIT"
		aValsPECab := {	TNF->VLRFRT,; 	//01
						TNF->VLRSEG,;	//02
						TNF->VLRDESP,;	//03
						TNF->VLRDESC,;	//04
						TNF->VLRMERC,;	//05
						TNF->VLRTOTAL}	//06
		
		If cTpOper == "S"
			
			If Alltrim(TNF->ESPECIE) == "CA" .Or.;
			   Alltrim(TNF->ESPECIE) == "CTA" .Or.;
			   Alltrim(TNF->ESPECIE) == "CTF" .Or.;
			   Alltrim(TNF->ESPECIE) == "CTR" .Or.;
			   Alltrim(TNF->ESPECIE) == "NFST" .Or.;
			   Alltrim(TNF->ESPECIE) == "CTM"
			   
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Desvio para tratamento dos conhecimentos de frete para o TMS ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			   
				PreRTMSM01(aItemNFS,aImp)
			Else
				If len(aItemNFS) > 0
					aCabNFS := AdNFSF2(nREDBICM, nBASEICM, nVALICM, nBASICMST, nVALICMST, nBASEIPI, nVALIPI, nBASEISS, nVALISS, nBASEPIS, nVALPIS, nBASPISST, nVALPISST, nBASECOF, nVALCOF, nBASCOFST, nVALCOFST, nBASEIR, nVALIR, nBASEPREV, nVALPREV)
					If len(aCabNFS) > 0
						
						//Adiciona no Array para processar depois...
						aAdd(aTSFNFisc, {aCabNFS,aItemNFS,cTpOper,TNF->CANCELA,TNF->NUMERO,TNF->SERIE,TNF->CLIFOR,iif(lCliOrig .And. cLojaOrig $ TNF->LOJA,cLojaOrig,TNF->LOJA),TNF->TIPODOC,TNF->DTEMIS,TNF->ESPECIE,TNF->PDV,aValsPECab,aValsPEIte,TNF->DTEMIS,TNF->SITUAC,TNF->SERSAT,TNF->NFID})
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Função de sincronização NF de Saida         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						//PreNFSaida(aCabNFS,aItemNFS,TNF->CANCELA,TNF->NUMERO,TNF->SERIE,TNF->CLIFOR,TNF->LOJA,TNF->TIPODOC,TNF->DTES,TNF->ESPECIE,TNF->PDV)
					EndIf
				Else
					AADD(aLogSPED,"NF de Saida sem itens: " + Alltrim(TNF->NUMERO)+"/"+Alltrim(TNF->SERIE))
				EndIf
			EndIf
		Else
			If len(aItemNFE) > 0
				aCabNFE := AdNFSF1(nREDBICM, nBASEICM, nVALICM, nBASICMST, nVALICMST, nBASEIPI, nVALIPI, nBASEISS, nVALISS, nBASEPIS, nVALPIS, nBASPISST, nVALPISST, nBASECOF, nVALCOF, nBASCOFST, nVALCOFST, nBASEIR, nVALIR, nBASEPREV, nVALPREV)
				If len(aCabNFE) > 0
					
					//Adiciona no Array para processar depois...
					aAdd(aTSFNFisc, {aCabNFE,aItemNFE,cTpOper,TNF->CANCELA,TNF->NUMERO,TNF->SERIE,TNF->CLIFOR,TNF->LOJA,TNF->TIPODOC,TNF->DTES,TNF->ESPECIE,TNF->PDV,aValsPECab,aValsPEIte,TNF->DTEMIS,TNF->SITUAC,TNF->SERSAT,TNF->NFID})
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Função de sincronização NF de Entrada       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					//PreNFEntra(aCabNFE,aItemNFE,TNF->CANCELA,TNF->NUMERO,TNF->SERIE,TNF->CLIFOR,TNF->LOJA,TNF->TIPODOC,TNF->DTES)
				EndIf
			Else
				AADD(aLogSPED,"NF de Entrada sem itens: " + Alltrim(TNF->NUMERO)+"/"+Alltrim(TNF->SERIE))
			EndIf

		EndIf
		
	EndIf
	
	TNF->(dbSkip())
EndDo
RestArea(aAreaTNF)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa a gravacao de Notas Fiscais      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if len(aTSFNFisc) > 0
	TSFNFiscal(cEmp,cFil)
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AdItemSD1 ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Adiciona no Array os Itens da NF de Entrada - SD1          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AdItemSD1(aItens)

Local uValor
Local nPos	  	:= 0
Local lOk	  	:= .T.
Local cNfOri  	:= ""
Local cSerOri 	:= ""
Local cItemOri 	:= ""
Local aField	:= {}
Local aDField	:= {}
Local nX		:=	0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacoes do item de NF                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(TIT->TES)
	AADD(aLogSPED,"Nao informada TES para o item" + Alltrim(TIT->NUMITE) + " da NF de Entrada " + Alltrim(TNF->NUMERO)+"/"+Alltrim(TNF->SERIE))
	lOk := .F.
EndIf

//Nota de devolucao ou complemento
If TNF->TIPODOC $ "DCIP"
	If !len(aTSFNFOri)> 0
		AADD(aLogSPED,"Documento de origem nao informado, utilizar o registro C113. NF de Entrada " + Alltrim(TNF->NUMERO)+"/"+Alltrim(TNF->SERIE)+", tipo " + TNF->TIPODOC )
		lOk := .F.
	EndIf
EndIf

If lOk
	aAdd(aItens, {})
	nPos := Len(aItens)
	
	aAdd (aItens[nPos],{"D1_DOC",		TNF->NUMERO,	Nil})
	aAdd (aItens[nPos],{"D1_SERIE",		TNF->SERIE,		Nil})
	aAdd (aItens[nPos],{"D1_FORNECE	",	TNF->CLIFOR,	Nil})
	aAdd (aItens[nPos],{"D1_LOJA",		TNF->LOJA,		Nil})
	aAdd (aItens[nPos],{"D1_EMISSAO",	TNF->DTEMIS,	Nil})
	aAdd (aItens[nPos],{"D1_TIPO",		TNF->TIPODOC,	Nil})
	aAdd (aItens[nPos],{"D1_ITEM",		TIT->NUMITE,	Nil})
	aAdd (aItens[nPos],{"D1_CF",		TIT->CFOP,		Nil})
	aAdd (aItens[nPos],{"D1_COD",		TIT->CODITE,	Nil})
	aAdd (aItens[nPos],{"D1_UM",		TIT->UM,		Nil})
	aAdd (aItens[nPos],{"D1_CONTA",		TIT->ITCTACONT,	Nil})
	aAdd (aItens[nPos],{"D1_CC",		TIT->CODCCUS,	Nil})
	aAdd (aItens[nPos],{"D1_CLASFIS",	TIT->CSTICM,	Nil})
	if !TNF->TIPODOC $ "CI" //Se for "I" (I=NF de Compl. ICMS), nao manda no array a QUANTIDADE por causa do valid do campo que faz a critica
		aAdd (aItens[nPos],{"D1_QUANT",		TIT->QTD,  		Nil})
	endif
	aAdd (aItens[nPos],{"D1_VALDESC",	TIT->ITVLRDESC,	Nil})
	aAdd (aItens[nPos],{"D1_VUNIT",		TIT->ITVLRUNIT,	Nil})
	aAdd (aItens[nPos],{"D1_TOTAL",		TIT->ITVLRMERC,	Nil})
	aAdd (aItens[nPos],{"D1_BASEIPI",	TIT->ITBASEIPI,	Nil})
	aAdd (aItens[nPos],{"D1_BASEISS",	TIT->ITBASEISS,	Nil})
	aAdd (aItens[nPos],{"D1_BASEPS3",	TIT->ITBAPISST,	Nil})
	aAdd (aItens[nPos],{"D1_BASECF3",	TIT->ITBACOFST,	Nil})
	aAdd (aItens[nPos],{"D1_BRICMS",	TIT->ITBAICMST,	Nil})
	if TNF->TIPODOC <> "I" //Se for "I" (I=NF de Compl. ICMS), nao manda no array os campos BASEICM e VALICM por causa do valid dos campos que faz a critica
		aAdd (aItens[nPos],{"D1_BASEICM",	TIT->ITBASEICM,	Nil})
		aAdd (aItens[nPos],{"D1_VALICM",	TIT->ITVALICM,	Nil})
	endif
	aAdd (aItens[nPos],{"D1_BASNDES",	TIT->BASNDES,	Nil})
	aAdd (aItens[nPos],{"D1_ICMNDES",	TIT->ICMNDES,	Nil})
	aAdd (aItens[nPos],{"D1_IPI",		TIT->ALIQIPI,	Nil})
	aAdd (aItens[nPos],{"D1_ALIQISS",	TIT->ALIQISS,	Nil})
	aAdd (aItens[nPos],{"D1_ALIQPS3",	TIT->ALQPISST,	Nil})
	aAdd (aItens[nPos],{"D1_ALIQCF3",	TIT->ALQCOFST,	Nil})
	aAdd (aItens[nPos],{"D1_PICM",		TIT->ALIQICM,	Nil})
	aAdd (aItens[nPos],{"D1_VALIPI",	TIT->ITVALIPI,	Nil})
	aAdd (aItens[nPos],{"D1_VALISS",	TIT->ITVALISS,	Nil})
	aAdd (aItens[nPos],{"D1_VALPS3",	TIT->ITVLPISST,	Nil})
	aAdd (aItens[nPos],{"D1_VALCF3",	TIT->ITVLCOFST,	Nil})
	aAdd (aItens[nPos],{"D1_ICMSRET",	TIT->ITVLICMST,	Nil})
	aAdd (aItens[nPos],{"D1_ALIQSOL",	TIT->ALIQSOL,	Nil})
			
	//
	
	If TC113->(dbSeek (PADR(TNF->NFID,60)))
		While TC113->(!EOF()) .And.  TC113->C113NFID == PADR(TNF->NFID,60)
			
			if AllTrim(TC113->ITEMNF) == AllTrim(TIT->NUMITE)
				aAdd (aItens[nPos],{"D1_NFORI",		TC113->DOCREF,	Nil})
				aAdd (aItens[nPos],{"D1_SERIORI",	TC113->SERREF,	Nil})
				aAdd (aItens[nPos],{"D1_ITEMORI",	TC113->ITEMREF,	Nil})
				
			endif
			
			TC113->(Dbskip())
		enddo
	elseif TC114->(dbSeek (PADR(TNF->NFID,60)))
		While TC114->(!EOF()) .And.  TC114->C114NFID == PADR(TNF->NFID,60)
			if AllTrim(TC114->ITEMNF) == AllTrim(TIT->NUMITE)
				aAdd (aItens[nPos],{"D1_NFORI",		TC114->DOCREF,	Nil})
				aAdd (aItens[nPos],{"D1_SERIORI",	TC114->SERREF,	Nil})
				aAdd (aItens[nPos],{"D1_ITEMORI",	TC114->ITEMREF,	Nil})
				
			endif
			TC114->(Dbskip())
		enddo		
	endif
	/*
	If len(aTSFNFOri)> 0
	 	if (nD1ItOri + nD2ItOri + nNfRefC114) <= len(aTSFNFOri) .and. nRefOri <=  len(aTSFNFOri)
			if nD1ItOri > 0 .and. nD1RefNf < nD1ItOri 
				nD1RefNf := 0
				For nX := 1 To Len(aTSFNFOri)
					if AllTrim(aTSFNFOri[nX][4]) == AllTrim(TNF->NFID) .And. AllTrim(aTSFNFOri[nX][5]) == AllTrim(TIT->NUMITE)
						if nRefOri == 0
							nD1RefNf := nX
							Exit
						elseif nRefOri < nX
							nD1RefNf := nX
							Exit					
						endif
					endif
				Next
				if nD1RefNf <= nD1ItOri .and. nD1RefNf > 0
					aAdd (aItens[nPos],{"D1_NFORI",		aTSFNFOri[nD1RefNf][1],	Nil})
					aAdd (aItens[nPos],{"D1_SERIORI",	aTSFNFOri[nD1RefNf][2],	Nil})
					aAdd (aItens[nPos],{"D1_ITEMORI",	aTSFNFOri[nD1RefNf][3],	Nil})
					nRefOri ++
				endif
			elseif nNfRefC114 > 0 .and. nC114Ref < nNfRefC114 
				nC114Ref := 0
				For nX := 1 To Len(aTSFNFOri)
					if AllTrim(aTSFNFOri[nX][4]) == AllTrim(TNF->NFID) .And. AllTrim(aTSFNFOri[nX][5]) == AllTrim(TIT->NUMITE)
						if nRefOri == 0
							nC114Ref := nX
							Exit
						elseif nRefOri < nX
							nC114Ref := nX
							Exit					
						endif
					endif
				Next
				if nC114Ref <= nNfRefC114 .and. nC114Ref > 0
					aAdd (aItens[nPos],{"D1_NFORI",		aTSFNFOri[nC114Ref][1],	Nil})
					aAdd (aItens[nPos],{"D1_SERIORI",	aTSFNFOri[nC114Ref][2],	Nil})
					aAdd (aItens[nPos],{"D1_ITEMORI",	aTSFNFOri[nC114Ref][3],	Nil})
					nRefOri ++
				endif	
			else
				nPosD1 := 0
				For nX := 1 To Len(aTSFNFOri)
					if AllTrim(aTSFNFOri[nX][4]) == AllTrim(TNF->NFID)
						if nRefOri == 0
							nPosD1 := nX
							Exit
						elseif nRefOri < nX
							nPosD1 := nX
							Exit					
						endif
					endif
				Next
				if nPosD1 <= (nNfRefC114 + nD1ItOri + nD2ItOri ) .and. nPosD1 > 0
					aAdd (aItens[nPos],{"D1_NFORI",		aTSFNFOri[nPosD1][1],	Nil})
					aAdd (aItens[nPos],{"D1_SERIORI",	aTSFNFOri[nPosD1][2],	Nil})
					aAdd (aItens[nPos],{"D1_ITEMORI",	aTSFNFOri[nPosD1][3],	Nil})
					nRefOri ++
				endif										
			endif	
		endif
		
	EndIf
	*/
	
	
	
	//Campos de usuario
	For nX := 1 to 5
		If !Empty(&("TIT->ESP"+STR(nX,1)))
			aField  := {}
			aDField := {}
			aField  := &(&("TIT->ESP"+STR(nX,1)))
			aDField := TamSX3(aField[1])
			If len(aDField) > 0
				If aDField[3] == "D"
					uValor := SPConvDate(aField[2])
				ElseIf aDField[3] == "N"
					uValor := Val(aField[2])
				Else
					uValor := aField[2]
				EndIf
				aadd(aItens[nPos],{aField[1],	uValor,	Nil})
			Else
				AADD(aLogSPED,"Campo " + Alltrim(aField[1]) + " não encontrado na estrutura do SD1")
			EndIf
		EndIf
	Next
	//Atualiza TES por ultimo para executar CodeBlock MXTOTIT
	aAdd (aItens[nPos],{"D1_TES",		TIT->TES,		Nil})
	
EndIf

Return lOk

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AdItemSD2 ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Adiciona no Array os Itens da NF de Saida - SD2            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AdItemSD2(aItemOri)

Local uValor
Local nPos	  	:= 0
Local nX	  	:= 0
Local lOk	  	:= .T.
Local cNfOri  	:= ""
Local cSerOri 	:= ""
Local cItemOri 	:= ""
Local aField	:= {}
Local aDField	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacoes do item de NF                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(TIT->TES)
	AADD(aLogSPED,"Nao informada TES para o item" + Alltrim(TIT->NUMITE) + " da NF de Saida " + Alltrim(TNF->NUMERO)+"/"+Alltrim(TNF->SERIE))
	lOk := .F.
EndIf

//Nota de devolucao ou complemento
If TNF->TIPODOC $ "DCIP"
	If !len(aTSFNFOri)> 0
		AADD(aLogSPED,"Documento de origem nao informado, utilizar o registro C113. NF de Saida " + Alltrim(TNF->NUMERO)+"/"+Alltrim(TNF->SERIE)+", tipo " + TNF->TIPODOC )
		lOk := .F.
	EndIf
EndIf

if !SB1->(dbSeek(xFilial("SB1")+TIT->CODITE))
	AADD(aLogSPED,"NF de Saida "+ Alltrim(TNF->NUMERO)+"/"+Alltrim(TNF->SERIE)+" nao foi sincronizada. Produto "+Alltrim(TIT->CODITE)+" informado no item "+Alltrim(TIT->NUMITE)+" da NF não encontrado.")
	lOk := .F.
endif

If lOk
	aAdd(aItemOri, {})
	nPos := Len(aItemOri)
	
	For nX := 1 To Len(aStruSD2)
		If	aStruSD2[nX][2]$"C/M"
			aAdd(aItemOri[nPos],"")
		ElseIf aStruSD2[nX][2]=="D"
			aAdd(aItemOri[nPos],CToD(""))
		ElseIf aStruSD2[nX][2]=="N"
			aAdd(aItemOri[nPos],0)
		ElseIf aStruSD2[nX][2]=="L"
			aAdd(aItemOri[nPos],.T.)
		EndIf
	Next nX
	
	aItemOri[nPos][nD2FILIAL]	:=	xFilial("SD2")
	aItemOri[nPos][nD2DOC]		:=	TNF->NUMERO
	aItemOri[nPos][nD2SERIE]	:=	TNF->SERIE
	aItemOri[nPos][nD2CLIENTE]	:=	TNF->CLIFOR
	aItemOri[nPos][nD2LOJA]		:=	iif(lCliOrig .And. cLojaOrig $ TNF->LOJA,cLojaOrig,TNF->LOJA)
	aItemOri[nPos][nD2EMISSAO]	:=	TNF->DTEMIS
	aItemOri[nPos][nD2TIPO]		:=	TNF->TIPODOC
	aItemOri[nPos][nD2ITEM]		:=	STRZERO(Val(TIT->NUMITE),2)
	aItemOri[nPos][nD2CF]		:=	TIT->CFOP
	aItemOri[nPos][nD2COD]		:=	TIT->CODITE
	aItemOri[nPos][nD2UM]		:=	TIT->UM
	aItemOri[nPos][nD2CONTA]	:=	TIT->ITCTACONT
	aItemOri[nPos][nD2CLASFIS]	:=	TIT->CSTICM
	aItemOri[nPos][nD2QUANT]	:=	TIT->QTD
	aItemOri[nPos][nD2DESCON]	:=	TIT->ITVLRDESC
	aItemOri[nPos][nD2VALACRS]	:=	TIT->VLRACR
	aItemOri[nPos][nD2PRCVEN]	:=	TIT->ITVLRUNIT
	aItemOri[nPos][nD2BASEIPI]	:=	TIT->ITBASEIPI
	aItemOri[nPos][nD2BASEISS]	:=	TIT->ITBASEISS
	aItemOri[nPos][nD2BASEPS3]	:=	TIT->ITBAPISST
	aItemOri[nPos][nD2BASECF3]	:=	TIT->ITBACOFST
	aItemOri[nPos][nD2BRICMS]	:=	TIT->ITBAICMST
	aItemOri[nPos][nD2BASEICM]	:=	TIT->ITBASEICM
	aItemOri[nPos][nD2IPI]		:=	TIT->ALIQIPI
	aItemOri[nPos][nD2ALIQISS]	:=	TIT->ALIQISS
	aItemOri[nPos][nD2ALIQPS3]	:=	TIT->ALQPISST
	aItemOri[nPos][nD2ALIQCF3]	:=	TIT->ALQCOFST
	aItemOri[nPos][nD2PICM]		:=	TIT->ALIQICM
	aItemOri[nPos][nD2VALIPI]	:=	TIT->ITVALIPI
	aItemOri[nPos][nD2VALISS]	:=	TIT->ITVALISS
	aItemOri[nPos][nD2VALCF3]	:=	TIT->ITVLCOFST
	aItemOri[nPos][nD2VALPS3]	:=	TIT->ITVLPISST
	aItemOri[nPos][nD2ICMSRET]	:=	TIT->ITVLICMST
	aItemOri[nPos][nD2VALICM]	:=	TIT->ITVALICM
	aItemOri[nPos][nD2TOTAL]	:=	TIT->ITVLRMERC
	aItemOri[nPos][nD2LOCAL]	:=	SB1->B1_LOCPAD
	aItemOri[nPos][nD2ALIQSOL]	:=	TIT->ALIQSOL 
	if nD2SITTRIB > 0
		aItemOri[nPos][nD2SITTRIB]	:=	TIT->D2SITTRIB
	endif
		
	If TC113->(dbSeek (PADR(TNF->NFID,60)))
		While TC113->(!EOF()) .And.  TC113->C113NFID == PADR(TNF->NFID,60)
			
			if AllTrim(TC113->ITEMNF) == AllTrim(TIT->NUMITE)
				aItemOri[nPos][nD2NFORI]		:=	TC113->DOCREF
				aItemOri[nPos][nD2SERIORI]	:=	TC113->SERREF
				aItemOri[nPos][nD2ITEMORI]	:=	TC113->ITEMREF
			endif
			
			TC113->(Dbskip())
		enddo
	elseif TC114->(dbSeek (PADR(TNF->NFID,60)))
		While TC114->(!EOF()) .And.  TC114->C114NFID == PADR(TNF->NFID,60)
			if AllTrim(TC114->ITEMNF) == AllTrim(TIT->NUMITE)
				aItemOri[nPos][nD2NFORI]		:=	TC114->DOCREF
				aItemOri[nPos][nD2SERIORI]	:=	TC114->SERREF
				aItemOri[nPos][nD2ITEMORI]	:=	TC114->ITEMREF
								
			endif
			TC114->(Dbskip())
		enddo		
	endif
	
	//Campos de usuario
	For nX := 1 to 5
		If !Empty(&("TIT->ESP"+STR(nX,1)))
			aField  := {}
			aDField := {}
			aField  := &(&("TIT->ESP"+STR(nX,1)))
			aDField := TamSX3(aField[1])
			If len(aDField) > 0 .And. Ascan(aStruSD2,{|x| AllTrim(x[1]) == aField[1] }) > 0
				If aDField[3] == "D"
					uValor := SPConvDate(aField[2])
				ElseIf aDField[3] == "N"
					uValor := Val(aField[2])
				Else
					uValor := aField[2]
				EndIf
				aItemOri[nPos][Ascan(aStruSD2,{|x| AllTrim(x[1])	==	aField[1]})]	:= uValor
			Else
				AADD(aLogSPED,"Campo " + Alltrim(aField[1]) + " não encontrado na estrutura do SD2")
			EndIf
		EndIf
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Campos para serem preenchidos no Cupom Fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(TNF->PDV)
		aItemOri[nPos][nD2PDV]		:=	TNF->PDV
		aItemOri[nPos][nD2ORIGLAN]	:=	"LO"
	EndIf
	//Atualiza TES por ultimo para executar CodeBlock MXTOTIT
	aItemOri[nPos][nD2TES]			:=	TIT->TES
	
EndIf

Return lOk
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ AdNFSF1  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta array cabecalho da NF de Entrada.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AdNFSF1(nREDBICM, nBASEICM, nVALICM, nBASICMST, nVALICMST, nBASEIPI, nVALIPI, nBASEISS, nVALISS, nBASEPIS, nVALPIS, nBASPISST, nVALPISST, nBASECOF, nVALCOF, nBASCOFST, nVALCOFST, nBASEIR, nVALIR, nBASEPREV, nVALPREV)

Local nX	:= 0
Local aCab 	:= {}

aadd(aCab,{"F1_VALBRUT",	TNF->VLRTOTAL,	Nil})
aadd(aCab,{"F1_TIPO",		TNF->TIPODOC,	Nil})
aadd(aCab,{"F1_DOC",		TNF->NUMERO,	Nil})
aadd(aCab,{"F1_SERIE",		TNF->SERIE,		Nil})
aadd(aCab,{"F1_FORNECE",	TNF->CLIFOR,	Nil})
aadd(aCab,{"F1_LOJA",		TNF->LOJA,		Nil})
aadd(aCab,{"F1_EMISSAO",	TNF->DTEMIS,	Nil})
aadd(aCab,{"F1_DTDIGIT",	TNF->DTES,		Nil})
aadd(aCab,{"F1_EST",		TNF->UF,  		Nil})
aadd(aCab,{"F1_ESPECIE",	TNF->ESPECIE,	Nil})
aadd(aCab,{"F1_FORMUL",		IIF(TNF->EMIT == "0","S","N"),	Nil})
aadd(aCab,{"F1_CHVNFE",		TNF->CHVNFE,	Nil})
aadd(aCab,{"F1_COND",		TNF->COND,		Nil})
If !Empty(TNF->NFORI)
	aadd(aCab,{"F1_NFORIG",		TNF->NFORI, 	Nil})
	aadd(aCab,{"F1_SERORIG",	TNF->SERIORI,	Nil})
EndIf
aadd(aCab,{"F1_TPCTE",		TC805->TPCTE,	Nil})
aadd(aCab,{"F1_FRETE",		TNF->VLRFRT,	Nil})
aadd(aCab,{"F1_DESPESA",	TNF->VLRDESP,	Nil})
aadd(aCab,{"F1_DESCONT",	TNF->VLRDESC,	Nil})
aadd(aCab,{"F1_VALMERC",	TNF->VLRMERC,	Nil})

aadd(aCab,{"F1_BASEIPI",	nBASEIPI,		Nil})
aadd(aCab,{"F1_BASEPS3",	nBASPISST,		Nil})
aadd(aCab,{"F1_BASECF3",	nBASCOFST,		Nil})
aadd(aCab,{"F1_BRICMS",		nBASICMST,		Nil})
aadd(aCab,{"F1_BASEICM",	nBASEICM,  		Nil})

aadd(aCab,{"F1_IRRF",		nVALIR,			Nil})
aadd(aCab,{"F1_VALIPI",		nVALIPI,		Nil})
aadd(aCab,{"F1_ISS",		nVALISS,		Nil})
aadd(aCab,{"F1_VALPIS",		nVALPIS,		Nil})
aadd(aCab,{"F1_VALCOFI",	nVALCOF,		Nil})
aadd(aCab,{"F1_VALPS3",		nVALPISST,		Nil})
aadd(aCab,{"F1_VALCF3",		nVALCOFST,		Nil})
aadd(aCab,{"F1_ICMSRET",	nVALICMST,		Nil})
aadd(aCab,{"F1_VALICM",		nVALICM,		Nil})

aCpoEsp := {}
If !Empty(TNF->TPFRT) .And. SF1->(FieldPos("F1_TPFRETE")) > 0
	AADD(aCpoEsp,{"F1_TPFRETE",TNF->TPFRT})
EndIf
For nX := 1 to 5
	If !Empty(&("TNF->ESP"+STR(nX,1)))
		aField  := {}
		aDField := {}
		aField  := &(&("TNF->ESP"+STR(nX,1)))
		aDField := TamSX3(aField[1])
		If len(aDField) > 0
			If aDField[3] == "D"
				uValor := SPConvDate(aField[2])
			ElseIf aDField[3] == "N"
				uValor := Val(aField[2])
			Else
				uValor := aField[2]
			EndIf
			AADD(aCpoEsp,{aField[1],uValor})
		Else
			AADD(aLogSPED,"Campo " + Alltrim(aField[1]) + " não encontrado na estrutura do SF1")
		EndIf
	EndIf
Next

Return aCab

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ AdNFSF2  ³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta array cabecalho da NF de Saida.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AdNFSF2(nREDBICM, nBASEICM, nVALICM, nBASICMST, nVALICMST, nBASEIPI, nVALIPI, nBASEISS, nVALISS, nBASEPIS, nVALPIS, nBASPISST, nVALPISST, nBASECOF, nVALCOF, nBASCOFST, nVALCOFST, nBASEIR, nVALIR, nBASEPREV, nVALPREV)

Local uValor
Local aSF2		:= {}
Local aField	:= {}
Local aDField	:= {}
Local nX		:=	0

For nX := 1 To Len(aStruSF2)
	If aStruSF2[nX][2] $ "C/M"
		Aadd(aSF2,"")
	ElseIf aStruSF2[nX][2] == "N"
		Aadd(aSF2,0)
	ElseIf aStruSF2[nX][2] == "D"
		Aadd(aSF2,CtoD("  /  /  "))
	ElseIf aStruSF2[nX][2] == "L"
		Aadd(aSF2,.F.)
	EndIf
Next nX

aSF2[nF2FILIAL]		:= xFilial("SF2")
aSF2[nF2DOC]		:= TNF->NUMERO
aSF2[nF2SERIE]		:= TNF->SERIE
aSF2[nF2COND]		:= TNF->COND
aSF2[nF2EST]		:= TNF->UF
aSF2[nF2TIPO]		:= TNF->TIPODOC
aSF2[nF2CLIENTE]	:= TNF->CLIFOR
aSF2[nF2LOJA]		:= TNF->LOJA
aSF2[nF2MOEDA]		:= 1
aSF2[nF2EMISSAO]	:= TNF->DTEMIS
aSF2[nF2HORA]		:= TNF->HORA
aSF2[nF2DTDIGIT]	:= TNF->DTES
aSF2[nF2ESPECIE]	:= TNF->ESPECIE
aSF2[nF2TXMOEDA]	:= 1
aSF2[nF2FORMUL]		:= IIF(TNF->EMIT == "0","S","N")
aSF2[nF2CHVNFE]		:= TNF->CHVNFE

If !Empty(TNF->NFORI)
	aSF2[nF2NFORI]	:= TNF->NFORI
	aSF2[nF2SERIORI]	:= TNF->SERIORI
EndIf

aSF2[nF2FRETE]		:= TNF->VLRFRT
aSF2[nF2DESPESA]	:= TNF->VLRDESP
aSF2[nF2DESCONT]	:= TNF->VLRDESC
aSF2[nF2VALMERC]	:= TNF->VLRMERC

aSF2[nF2TRANSP]		:= TNF->TRANSP
aSF2[nF2PBRUTO]		:= TNF->PBRUTO
aSF2[nF2PLIQUI]		:= TNF->PLIQUI

aSF2[nF2BASEIPI]	:= nBASEIPI
aSF2[nF2BASEPS3]	:= nBASPISST
aSF2[nF2BASECF3]	:= nBASCOFST
aSF2[nF2BRICMS]		:= nBASICMST
aSF2[nF2BASEICM]	:= nBASEICM

aSF2[nF2VALIRRF]	:= nVALIR
aSF2[nF2VALIPI]		:= nVALIPI
aSF2[nF2VALISS]		:= nVALISS
aSF2[nF2VALPIS]		:= nVALPIS
aSF2[nF2VALCOFI]	:= nVALCOF
aSF2[nF2VALPS3]		:= nVALPISST
aSF2[nF2VALCF3]		:= nVALCOFST
aSF2[nF2ICMSRET]	:= nVALICMST
aSF2[nF2VALICM]		:= nVALICM
aSF2[nF2VALBRUT]	:= TNF->VLRTOTAL

If nF2TPFRETE > 0
	aSF2[nF2TPFRETE]:= TNF->TPFRT
EndIf

For nX := 1 to 5
	If !Empty(&("TNF->ESP"+STR(nX,1)))
		aField  := {}
		aDField := {}
		aField  := &(&("TNF->ESP"+STR(nX,1)))
		aDField := TamSX3(aField[1])
		If len(aDField) > 0 .And. Ascan(aStruSF2,{|x| AllTrim(x[1]) == aField[1] }) > 0
			If aDField[3] == "D"
				uValor := SPConvDate(aField[2])
			ElseIf aDField[3] == "N"
				uValor := Val(aField[2])
			Else
				uValor := aField[2]
			EndIf
			aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1])	==	aField[1]})]	:= uValor
		Else
			AADD(aLogSPED,"Campo " + Alltrim(aField[1]) + " não encontrado na estrutura do SF2")
		EndIf
	EndIf
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos para serem preenchidos no Cupom Fiscal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(TNF->PDV)
	aSF2[nF2ECF]	:= "S"
	aSF2[nF2PDV]	:= TNF->PDV
Else 
	aSF2[nF2ECF]	:= ""
	aSF2[nF2PDV]	:= ""
EndIf
If !Empty(TNF->SERSAT)
	aSF2[nF2SERSAT]	:= ALLTRIM(TNF->SERSAT)
Else
	aSF2[nF2SERSAT]	:= ""
Endif

Return aSF2

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PreNFSaida³ Autor ³ Liber de Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Prepara a chamada da MANFS2NFS                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PreNFSaida(cArqvo,nHdle,c_Enter,nLevelLog,aCabSF2,aItemSD2,cCancelNF,cNumDoc,cSerie,cCliForn,cLjCliForn,cTipDoc,dDtES,cEspecie,cPdv,nD2DOC,nD2SERIE,nD2PDV,nD2ORIGLAN,dDtEmiNF,cSitDocNF,cCodSat,cNFID)

Local aDocOri		:= {} 

Local cTiposDoc 	:= AllTrim( SuperGetMv( 'MV_ESPECIE',,"" ) )
Local cEspReg		:= ""
Local cNumNFImp		:= ""
Local cTextLog 		:= ""
Local cDigSer		:= ""
Local cRefNum	   	:= ""
Local cRefSeri	:= ""
Local cSat			:= ""
Local cCodrSeF	:= "" 

Local lECF        	:= .F.
Local lNoFiscal   	:= .T. 
Local lContinua		:= .T.
Local lValidProc	:= .F.
Local lErrorSD2		:= .F.
Local lImporta 		:= .T.
Local lAchouSF2		:= .F.

Local nX			:= 0
Local nCount		:= 0
Local nPosSign		:= 0
Local nRecSF2		:= 0 
Local nTamSer		:= 0 
Local nCont     	:= 0
Local nItemDev	:= 0
local nScan176	:= 0
local nScan195	:= 0

local aCompNot	:= {} 

DEFAULT cSitDocNF := ""
DEFAULT cCodSat	 := ""
DEFAULT cNFID		 := ""

Private cSerTxt 	:= "" 

Public lNFDuplic   := .F.
Public lAltSer	   := .F.
Public cDuplicLog  := ""

Conout("Iniciando Processamento da Nota fiscal de Saida: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)

If alltrim(cEspecie) == "CF" .OR. alltrim(cEspecie) == "ECF"

	If !Empty(cTiposDoc)
		cTiposDoc := StrTran( cTiposDoc, ";", c_Enter)
		For nCount := 1 TO MLCount( cTiposDoc )
			cEspReg := AllTrim( StrTran( MemoLine( cTiposDoc,, nCount ), CHR(13), CHR(10) ) )
			nPosSign := Rat( "=", cEspReg)
			If nPosSign > 0 .AND. AllTrim( cSerie ) == AllTrim( SubStr( cEspReg, 1, nPosSign - 1 ) )
				If (AllTrim( SubStr( cEspReg, nPosSign + 1, nPosSign - 1 ) ) == "CF") .OR.  (AllTrim( SubStr( cEspReg, nPosSign + 1, nPosSign - 1 ) ) == "ECF")
					lValidProc := .T.
					Exit
				EndIf			
			EndIf
		Next nCount
		If !(lValidProc)
			cTextLog += "|"+PADR("Para a Serie " + alltrim(cSerie) + ", no parametro MV_ESPECIE deve ficar '" + alltrim(cSerie) + "=CF;'",109)+"|"+c_Enter
			lContinua := .F.
		EndIf
	Else
		cTextLog += "|"+PADR("Parametro MV_ESPECIE nao preenchido",109)+"|"+c_Enter
		lContinua := .F.
	EndIf				

	If Empty(cPdv)
		cTextLog += "|"+PADR("O campo F2_PDV deve ser preenchido com o PDV da venda",109)+"|"+c_Enter
		lContinua := .F.
	EndIf
    
    /*TRECHO REMOVIDO POIS ECF PODE SER "RE-INCLUIDO" SE VIA TSF - SIGA3286"
	If !Empty(cNumDoc)
		SF2->( DbSetOrder( 1 ) )
		If SF2->( DbSeek( xFilial( "SF2" ) + cNumDoc + cSerie ) )
			AADD(aLogSPED,"O documento " + cNumDoc + " e serie " + cSerie + " ja existentes no SF2") 
			lContinua := .F.
		EndIf
	EndIf*/
    
	For nCount := 1 To Len(aItemSD2)
		If 	(	aItemSD2[nCount][nD2DOC] 	<> cNumDoc	) .AND. ;
			(	aItemSD2[nCount][nD2SERIE] 	<> cSerie	)
			
			cTextLog += "|"+PADR("O documento e serie dos itens (SD2), devem ser o mesmo do cabeçalho (SF2)",109)+"|"+c_Enter
			lErrorSD2 := .T.
		EndIf
		
		If Empty(aItemSD2[nCount][nD2PDV])
			cTextLog += "|"+PADR("O campo D2_PDV dos itens, devem ser preenchidos com o PDV da venda",109)+"|"+c_Enter
			lErrorSD2 := .T.
		EndIf
	
		If aItemSD2[nCount][nD2ORIGLAN] <> "LO"
			cTextLog += "|"+PADR("O campo D2_ORIGLAN dos itens devem ser preenchidos com o conteúdo 'LO'",109)+"|"+c_Enter
			lErrorSD2 := .T.
		EndIf    

		If lErrorSD2
			lContinua := .F.
			Exit
		EndIf
	
	Next nCount
	
EndIf

if cTipDoc == "D"
	For nItemDev := 1 To Len(aItemSD2)
	
		if	(	aItemSD2[nItemDev][nD2DOC] 	== cNumDoc	) .AND. ;
			(	aItemSD2[nItemDev][nD2SERIE]== cSerie	)
			cRefNum	:= aItemSD2[nItemDev][nD2NFORI]
	 		cRefSeri	:= aItemSD2[nItemDev][nD2SERIORI]
	 		
	 		if !Empty(cRefNum) .And. !Empty(cRefSeri) 
	 			Exit
	 		endif	
	 	endif
	 	
 	Next nItemDev

endif

If lContinua
	
	For nX := 1 to Len(aItemSD2)
		AADD(aDocOri,0)
	Next
	
	If !Empty(dDtES)
		//Altero o valor de dDataBase para geracao de titulos e movimentacao respeitando a data
		dDataBase := dDtES
	EndIf
	
	Begin Transaction
	
		If nLevelLog >= 1
			cTextLog += "|----------------------------------------------- LEVELLOG = "+STRZERO(nLevelLog,2)+" -----------------------------------------------|"+c_Enter
			cTextLog += "|"+PADR("NF de Saida a sincronizar: "+cNumDoc,109)+"|"+c_Enter
			cTextLog += "|"+PADR("Serie da NF de Saida a sincronizar: "+cSerie,109)+"|"+c_Enter
			cTextLog += "|"+PADR("Cliente da NF de Saida a sincronizar: "+cCliForn,109)+"|"+c_Enter
			cTextLog += "|"+PADR("Loja do Cliente da NF de Saida a sincronizar: "+cLjCliForn,109)+"|"+c_Enter
			cTextLog += "|"+PADR("Tipo da NF de Saida a sincronizar: "+cTipDoc,109)+"|"+c_Enter
			
			If nLevelLog >= 2
				cTextLog += "|"+PADR("Ordem posicionada para SF2 = " + Alltrim(STR(SF2->(IndexOrd()))),109)+"|"+c_Enter
				cTextLog += "|"+PADR("Chave do SF2 = " + SF2->(IndexKey()),109)+"|"+c_Enter
				cTextLog += "|"+PADR("Chave para seek SF2 = " + xFilial("SF2")+cNumDoc+cSerie+cCliForn+cLjCliForn+cTipDoc,109)+"|"+c_Enter
			EndIf
		EndIf
						
		//Tratamento para duplicidade de registros para Lojas Cem  
			
		SF2->(DbSetOrder(4))
		
		lAchouSF2 := SF2->(DbSeek(xFilial("SF2")+cSerie+DTOS(dDtES)+cNumDoc+cCliForn+cLjCliForn))
				
		If !lAchouSF2
			SF2->(DbSetOrder(1))
			If SF2->(DbSeek(xFilial("SF2")+cNumDoc+cSerie+cCliForn+cLjCliForn))
				lAltSer:= .T.
			Else
				lAltSer:= .F.
			EndIf
		EndIf
		
		lNFDuplic := lRedICMTXT .And. lAltSer
		
		If lNFDuplic
			cSerTxt := Alltrim(cSerie)  //Variavel utilizada para gravar o campo F3_SERORI após processamento da NF
			                                              
			Do While !SF2->(Eof()) .And. SF2->(DbSeek(xFilial("SF2")+cNumDoc+cSerie+cCliForn+cLjCliForn)) .And. lAltSer
				nCont++
				
				If nCont == 1
					lAltSer := .T.
				ElseIf nCont >= 2
					If DTOS(SF2->F2_EMISSAO) <> DTOS(dDtEmiNF) 
						lAltSer := .T.
					Else
				   		lAltSer := .F.
					EndIf
				EndIf 
				
				If nCont == 1
				   		cDuplicLog += "|------------------------------------------------ NF Duplicada -----------------------------------------------|"+c_Enter 
				   		cDuplicLog += "|"+PADR("Nota Fiscal de Saida a sincronizar: "+cNumDoc,109)+"|"+c_Enter
				   		cDuplicLog += "|"+PADR("Serie Original da NF de Saida a sincronizar: "+cSerie,109)+"|"+c_Enter 
				   		cDuplicLog += "|"+Replicate("-",109)+"|"+c_Enter
				EndIf
				cDuplicLog += "|"+PADR("Nota Fiscal de Saida: "+cNumDoc,58)+PADR("Serie: "+cSerie,25)+"já existe na base de dados|"+c_Enter
	
				
				If lAltSer
				  	cSerie  := Alltrim(cSerie)                            
				   	
				   	nTamSer := Len(cSerie)		 
					If nTamSer == 1
						cSerie:= cSerie+"A "
						cDuplicLog += "|"+PADR("Série alterada para: "+cSerie,109)+"|"+c_Enter
						cDuplicLog += "|"+Replicate("-",109)+"|"+c_Enter
					Else
						If nTamSer == 2
							cDigSer:= SubStr(cSerie,2,1)
						Else 
							cDigSer:= SubStr(cSerie,3,1)
						EndIf
						If !IsDigit(cDigSer)
							If nTamSer == 2
								cSerie:= Soma1(cSerie)+ " "
							Else
								cSerie:= Soma1(cSerie)
							EndIf
							cDuplicLog += "|"+PADR("Série alterada para: "+cSerie,109)+"|"+c_Enter 
							cDuplicLog += "|"+Replicate("-",109)+"|"+c_Enter
						Else
							cSerie:= SubStr(cSerie,1,2)
							cAltDig := StrTran(cDigSer,cDigSer,"A")
						    cSerie+= cAltDig	 
							cDuplicLog += "|"+PADR("Série alterada para: "+cSerie,109)+"|"+c_Enter
							cDuplicLog += "|"+Replicate("-",109)+"|"+c_Enter
						EndIf
					EndIf
				EndIf
			EndDo
		EndIf
				
		SF2->(DbSetOrder(1))
		If SF2->(DbSeek(xFilial("SF2")+cNumDoc+cSerie+cCliForn+cLjCliForn))
			nRecSF2 := SF2->(Recno())
			If cCancelNF == "S"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cancelamento de NF de saida ja existente na base ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nLevelLog >= 1
					cTextLog += "|"+PADR("Cancelamento da NF de Saida " + Alltrim(cNumDoc)+"/"+alltrim(cSerie),109)+"|"+c_Enter
				EndIf
				If NFSCanc( nRecSF2,cEspecie,cNumDoc,cSerie,cCliForn,cLjCliForn )
					cTextLog += "|"+PADR("NF de Saida "+Alltrim(cNumDoc)+"/"+alltrim(cSerie)+" sincronizado com sucesso",109)+"|"+c_Enter
				EndIf
				
				lImporta := .F.
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Reenvio de NF de saida ja existente na base ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("TSF001")
					//PE TSF001 - Verifica se deve permitir o reenvio da NF
					lImporta := Execblock("TSF001",.F.,.F., {"SF2"})
				EndIf
				If lImporta
					If nLevelLog >= 1
						cTextLog += "|"+PADR("Reenvio da NF de Saida " + Alltrim(cNumDoc)+"/"+alltrim(cSerie),109)+"|"+c_Enter
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Cancelamento para reenvio de NF             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !NFSCanc(nRecSF2,cEspecie,cNumDoc,cSerie,cCliForn,cLjCliForn)
						lImporta := .F.
						cTextLog += "|"+PADR("Reenvio da NF " + Alltrim(cNumDoc)+"/"+alltrim(cSerie)+ " Não permitido. Favor cancelar a NF via sistema",109)+"|"+c_Enter
					Else
						//Se a nota foi excluida com sucesso, entao limpa os registros do livro.
						cTextLog += ATUNFSPED("S",4,cNumDoc,cSerie,cCliForn,cLjCliForn,dDtES)
					EndIf
					
				ElseIf nLevelLog >= 1
					cTextLog += "|"+PADR("Reenvio da NF " + Alltrim(cNumDoc)+"/"+alltrim(cSerie)+ " Não permitido (PE TSF001)",109)+"|"+c_Enter
				EndIf
			EndIf
		ElseIf nLevelLog >= 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Envio NF de saida nova           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTextLog += "|"+PADR("Nova NF de Saida: " + Alltrim(cNumDoc)+"/"+alltrim(cSerie),109)+"|"+c_Enter
		EndIf
		If !Empty(cSitDocNF) .Or. !Empty(cCodSat)
			If !Empty(cCodSat)
				cSat :=  cCodSat  
			Else 
				cSat := ""	
			Endif
			If !Empty(cSitDocNF)
				cCodrSeF := cSitDocNF 	
			Else 
				cCodrSeF := ""
			Endif			
			AADD(aCompNot,{"SERSAT" ,Alltrim(cSat)})
			AADD(aCompNot,{"CODRSEF",Alltrim(cCodrSeF)})
		Else
			AADD(aCompNot,{"SERSAT" ,""})
			AADD(aCompNot,{"CODRSEF",""})						
		Endif		 
		If lImporta
			Conout("Iniciando processamento da rotina automatica MaNfs2Nfs-Saida: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Sincroniza NF de saida   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cNumNFImp := MaNfs2Nfs(	""	   	,	""			,	""			,	""			,;
									cSerie		,	NIL			,	NIL			,	NIL			,;
									NIL			,	NIL			,	NIL			,	NIL			,;
									NIL			,	lECF		,	NIL			,	NIL			,;
									NIL			,	NIL			,	aDocOri	,	aItemSD2	,;
									aCabSF2	,	lNoFiscal	,	NIL			,	NIL			,;
									NIL 		,	cNumDoc	,	.T.			,	aCompNot)
			
				If !Empty(cNFID)
					If TNF->(DBSeek(PADR(cNFID,60)))
						If lRegC176 .and. Len(aRegC176) > 0 
							nScan176	:= Ascan(aRegC176,{|x| x[3] == AllTrim(TNF->NFID)})
							If	nScan176 > 0	   
								While aRegC176[nScan176][3] ==  AllTrim(cNFID)
									PTRegC176(nScan176)
									nScan176 ++
									If nScan176 > len(aRegC176)  
										Exit
									EndIf
								EndDo				
							EndIf
						Endif
						If lRegC195 .and. Len(aRegC195) > 0 
							nScan195	:= Ascan(aRegC195,{|x| x[3] == AllTrim(TNF->NFID)})
							If nScan195 > 0		
								While aRegC195[nScan195][3] ==  AllTrim(cNFID)
									PTRegC195(nScan195)
									nScan195 ++
									If nScan195 > len(aRegC195)   
										Exit
									EndIf
								EndDo											
							Endif
						Endif
					Endif
				EndIf

			Conout("Finalizando processamento da rotina automatica MaNfs2Nfs-Saida: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)
			SF2->(DbSetOrder(1))
			If !Empty(cNumNFImp) .And. SF2->(DbSeek(xFilial("SF2")+cNumDoc+cSerie+cCliForn+cLjCliForn))
				If cCancelNF == "S"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Cancelamento de NF de saida nova ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !NFSCanc(SF2->(Recno()),cEspecie,cNumDoc,cSerie,cCliForn,cLjCliForn)
					    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//| Se nao foi possivel cancelar a NF nova executa rollback       |
						//|  para nao ficar com uma NF que nao deveria existir na base    |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DisarmTransaction()
					EndIf
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se a NF foi importada, altero o F3_REPROC para 'N' ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cTextLog += ATUNFSPED("S",2,cNumDoc,cSerie,cCliForn,cLjCliForn,dDtES)
				EndIf
				cTextLog += "|"+PADR("NF de Saida "+Alltrim(cNumDoc)+"/"+AllTrim(cSerie)+" sincronizado com sucesso",109)+"|"+c_Enter
			Else
				cTextLog += "|"+PADR("NF de Saida "+Alltrim(cNumDoc)+"/"+AllTrim(cSerie)+" não sincronizado",109)+"|"+c_Enter
				
				
				if cTipDoc == "D"
					cTextLog += "|"+PADR("Documento de Origem "+AllTrim(cRefNum)+"/ "+AllTrim(cRefSeri)+" não localizado",109)+"|"+c_Enter
					
				endif
			EndIf
		
		EndIf

	End Transaction
	
	dDataBase := date()
	If nLevelLog >= 1
		cTextLog += "|"+Replicate("-",109)+"|"+c_Enter
	EndIf
	
EndIf

//Grava LOG Temporario
if !empty(cTextLog)
	TSFGrvLog(cArqvo, cTextLog, nHdle)
endif

Conout("Finalizando processamento da Nota Fiscal de Saida: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)
RETURN

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PreNFEntra³ Autor ³ Liber de Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Prepara a chamada da rotina automatica MATA103             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PreNFEntra(cArqvo,nHdle,c_Enter,nLevelLog,aCabSF1,aItemSD1,cCancelNF,cNUMERO,cSERIE,cCLIFOR,cLOJA,cTIPODOC,dDtES,dDtEmiNF,cSitDocNF,cNumeroPDV,cNFID)

Local lNova 		:= .T.
Local lImporta		:= .T.
Local nOpcAuto 		:= 3
Local nCont			:= 0
Local nX			:= 0
local nY			:= 0
local nScan176	:= 0
local nScan195	:= 0
Local cErroAuto		:= ""
Local cTextLog   	:= ""
Local cCodlan		:= ""
Local cIten		:= ""

Private lMsErroAuto	:= .F.
Private cSerTxt 	:= ""

Public lNFDuplic   := .F.
Public cDuplicLog  := "" 
Default cNFID := ""

Conout("Iniciando processamento da Nota Fiscal de Entrada: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)

If !Empty(dDtES)
	//Altero o valor de dDataBase para geracao de titulos e movimentacao respeitando a data
	dDataBase := dDtES
EndIf

If nLevelLog >= 1
	cTextLog += "|----------------------------------------------- LEVELLOG = "+STRZERO(nLevelLog,2)+" -----------------------------------------------|"+c_Enter
	cTextLog += "|"+PADR("NF de Entrada a sincronizar: "+cNUMERO,109)+"|"+c_Enter
	cTextLog += "|"+PADR("Serie da NF de Entrada a sincronizar: "+cSERIE,109)+"|"+c_Enter
	cTextLog += "|"+PADR("Fornecedor da NF de Entrada a sincronizar: "+cCLIFOR,109)+"|"+c_Enter
	cTextLog += "|"+PADR("Loja do Fornecedor da NF de Entrada a sincronizar: "+cLOJA,109)+"|"+c_Enter
	cTextLog += "|"+PADR("Tipo da NF de Entrada a sincronizar: "+cTIPODOC,109)+"|"+c_Enter
	If nLevelLog >= 2
		cTextLog += "|"+PADR("Ordem posicionada para SF1 = " + Alltrim(STR(SF1->(IndexOrd()))),109)+"|"+c_Enter
		cTextLog += "|"+PADR("Chave do SF1 = " + SF1->(IndexKey()),109)+"|"+c_Enter
		cTextLog += "|"+PADR("Chave para seek SF1 = " + xFilial("SF1")+cNUMERO+cSERIE+cCLIFOR+cLOJA+cTIPODOC,109)+"|"+c_Enter
	EndIf
EndIf

Begin Transaction
	
		//Tratamento para duplicidade de registros para Lojas Cem  
		
		lAchouSF1 := SF1->(DbSeek(xFilial("SF1")+cNUMERO+cSERIE+cCLIFOR+cLOJA+cTIPODOC))
		
		lAltSer := .F.
		
		If lAchouSF1
			If DTOS(SF1->F1_EMISSAO) <> DTOS(dDtEmiNF) 
				lAltSer := .T.
			Else
			   	lAltSer := .F.
			EndIf
		EndIf
		
		
		lNFDuplic := lRedICMTXT .And. lAltSer
		
		If lNFDuplic
			cSerTxt := Alltrim(cSerie)  //Variavel utilizada para gravar o campo F3_SERORI após processamento da NF
			
			Do While !SF1->(Eof()) .And. SF1->(DbSeek(xFilial("SF1")+cNUMERO+cSERIE+cCLIFOR+cLOJA+cTIPODOC)) .And. lAltSer
				nCont++
				
				If nCont == 1
					lAltSer := .T.
				ElseIf nCont >= 2
					If DTOS(SF1->F1_EMISSAO) <> DTOS(dDtES) 
						lAltSer := .T.
					Else
				   		lAltSer := .F.
					EndIf
				EndIf
				
			   	If lAltSer
				   	If nCont == 1
				   		cDuplicLog := "|------------------------------------------------ NF Duplicada -----------------------------------------------|"+c_Enter 
				   		cDuplicLog += "|"+PADR("Nota Fiscal de Entrada a sincronizar: "+cNUMERO,109)+"|"+c_Enter
				   		cDuplicLog += "|"+PADR("Serie Original da NF de Entrada a sincronizar: "+cSERIE,109)+"|"+c_Enter 
				   		cDuplicLog += "|"+Replicate("-",109)+"|"+c_Enter
				   	EndIf
					cDuplicLog += "|"+PADR("Nota Fiscal de Entrada: "+cNUMERO,58)+PADR("Serie: "+cSerie,25)+"já existe na base de dados|"+c_Enter
	
				   	cSerie  := Alltrim(cSerie)
				   	nTamSer := Len(cSerie)		 
					If nTamSer == 1
						cSerie:= cSerie+"A "
						cDuplicLog += "|"+PADR("Série alterada para: "+cSerie,109)+"|"+c_Enter
						cDuplicLog += "|"+Replicate("-",109)+"|"+c_Enter
					Else
						If nTamSer == 2
							cDigSer:= SubStr(cSerie,2,1)
						Else 
							cDigSer:= SubStr(cSerie,3,1)
						EndIf
						If !IsDigit(cDigSer)
							If nTamSer == 2
								cSerie:= Soma1(cSerie)+ " "
							Else
								cSerie:= Soma1(cSerie)
							EndIf
							cDuplicLog += "|"+PADR("Série alterada para: "+cSerie,109)+"|"+c_Enter 
							cDuplicLog += "|"+Replicate("-",109)+"|"+c_Enter
						Else
							cSerie:= SubStr(cSerie,1,2)
							cAltDig := StrTran(cDigSer,cDigSer,"A")
						    cSerie+= cAltDig	 
							cDuplicLog += "|"+PADR("Série alterada para: "+cSerie,109)+"|"+c_Enter
							cDuplicLog += "|"+Replicate("-",109)+"|"+c_Enter
						EndIf
					EndIf
				EndIf	
			EndDo
		EndIf
	
	If SF1->(DbSeek(xFilial("SF1")+cNUMERO+cSERIE+cCLIFOR+cLOJA+cTIPODOC))
		lNova := .F.
		If cCancelNF == "S"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cancelamento de NF de entrada ja existente na base ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nOpcAuto := 5
			If nLevelLog >= 1
				cTextLog += "|"+PADR("Cancelamento da NF de Entrada " + Alltrim(cNUMERO)+"/"+Alltrim(cSERIE),109)+"|"+c_Enter
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Reenvio de NF de entrada ja existente na base ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("TSF001")
				//PE TSF001 - Verifica se deve permitir o reenvio da NF
				lImporta := Execblock("TSF001",.F.,.F., {"SF1"} )
			EndIf
			
			If lImporta
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cancelamento para reenvio de NF             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lRedICMTXT .And. lNFDuplic
				//Tratamento para considerar a nova Série quando for duplicada
				cSerCab := aCabSF1[4][2]
					If cSerCab <> cSerie 
						aCabSF1[4][2] := cSerie
					EndIf
		            //Tratamento para considerar a nova série para o item 
					For nX:= 1 To Len(aItemSD1)
						cSerItem := aItemSD1[nX][2][2]
						If cSerItem <> cSerie
							aItemSD1[nX][2][2] := cSerie
						EndIf
					Next
				EndIf
				
				Conout("Iniciando processamento da rotina automatica MATA103: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)
				
				SF1->(Mata103(aCabSF1,aItemSD1,5))   
				
				if lRegC500 .and. Len(aRegC500) > 0
					PTRegC500(.T.) 
					lRegC500 := .F.
				endif
				
				if lRegC700 .and. Len(aRegC700) > 0
					PTRegC700(.T.)
					lRegC700 := .F.
				endif		
				
				If !Empty(cNFID)
					If TNF->(DBSeek(PADR(cNFID,60)))
						If lRegC176 .and. Len(aRegC176) > 0 
							nScan176	:= Ascan(aRegC176,{|x| x[3] == AllTrim(TNF->NFID)})
							If nScan195 > 0	   
								While aRegC176[nScan176][3] ==  AllTrim(cNFID)
									PTRegC176(nScan176)
									nScan176 ++
									If nScan176 > len(aRegC176)  
										Exit
									EndIf
								EndDo
							EndIf												
						endif
						If lRegC195 .and. Len(aRegC195) > 0
							nScan195	:= Ascan(aRegC195,{|x| x[3] == AllTrim(TNF->NFID)})					
							If nScan195 > 0
								While aRegC195[nScan195][3] ==  AllTrim(cNFID)
									PTRegC195(nScan195)
									nScan195 ++
									If nScan195 > len(aRegC195)  
										Exit
									EndIf
								EndDo												
							EndIf
						Endif
					Endif
				EndIf

				Conout("Finalizando processamento da rotina automatica MATA103: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)
				
				If !lMsErroAuto
					If nLevelLog >= 1
						cTextLog += "|"+PADR("Reenvio da NF de Entrada " + Alltrim(cNUMERO)+"/"+Alltrim(cSERIE),109)+"|"+c_Enter
					EndIf
					cTextLog += ATUNFSPED("E",4,cNUMERO,cSERIE,cCLIFOR,cLOJA,dDtES)
				Else
					//Gravacao do log de erro
					cErroAuto := MostraErro()
					
					cTextLog += "|"+PADR("Não foi possivel cancelar a NF de Entrada: "+Alltrim(cNUMERO)+"/"+Alltrim(cSERIE),109)+"|"+c_Enter
					cTextLog += cErroAuto+c_Enter
					lImporta := .F.
				EndIf

			ElseIf nLevelLog >= 1
				cTextLog += "|"+PADR("NF de Entrada " + Alltrim(cNUMERO)+"/"+Alltrim(cSERIE) + " não importada (PE TSF001)",109)+"|"+c_Enter
			EndIf
		EndIf
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Envio NF de entrada nova         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLevelLog >= 1
			cTextLog += "|"+PADR("Nova NF de Entrada: " + Alltrim(cNUMERO)+"/"+Alltrim(cSERIE),109)+"|"+c_Enter
		EndIf
	EndIf
	
	If lImporta
		If (lNova .And. cCancelNF == "S") 
			// Tratamento para a loja Cem, importar uma NF de entrada ja cancelada.
			SF1->(Mata103(aCabSF1,aItemSD1,nOpcAuto,,,,,,,cSitDocNF))  
			If !lMsErroAuto
				nOpcAuto := 5 // Deleta a nota					
				SF1->(Mata103(aCabSF1,aItemSD1,nOpcAuto,,,,,,,cSitDocNF))   
				If !lMsErroAuto
					cTextLog += "|"+PADR("NF de Entrada "+Alltrim(cNUMERO)+"/"+Alltrim(cSERIE)+" sincronizado com sucesso",109)+"|"+c_Enter
				Else
					cErroAuto := MostraErro()					
					cTextLog += "|"+PADR("NF de Entrada "+Alltrim(cNUMERO)+"/"+Alltrim(cSERIE)+" não sincronizada:",109)+"|"+c_Enter
					cTextLog += cErroAuto+c_Enter
				EndIf				
			Else
				cErroAuto := MostraErro()				
				cTextLog += "|"+PADR("NF de Entrada "+Alltrim(cNUMERO)+"/"+Alltrim(cSERIE)+" não sincronizada:",109)+"|"+c_Enter
				cTextLog += cErroAuto+c_Enter
			EndIf
			Conout("Finalizando processamento da rotina automatica MATA103: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Sincroniza NF de entrada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRedICMTXT
				//Tratamento para considerar a nova Série quando for duplicada
				cSerCab := aCabSF1[4][2]
				If cSerCab <> cSerie 
					aCabSF1[4][2] := cSerie
				EndIf
	            //Tratamento para considerar a nova série para o item 
				For nX:= 1 To Len(aItemSD1)
					cSerItem := aItemSD1[nX][2][2]
					If cSerItem <> cSerie
						aItemSD1[nX][2][2] := cSerie
					EndIf
				Next
			EndIf
			Conout("Iniciando processamento da rotina automatica MATA103: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)
						
			SF1->(Mata103(aCabSF1,aItemSD1,nOpcAuto))  
			
			Conout("Finalizando processamento da rotina automatica MATA103: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)
			
			If !lMsErroAuto
				If cCancelNF == "N"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se a NF foi importada, altero o F3_REPROC para 'N' ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cTextLog += ATUNFSPED("E",2,cNUMERO,cSERIE,cCLIFOR,cLOJA,dDtES)
				EndIf
				cTextLog += "|"+PADR("NF de Entrada "+Alltrim(cNUMERO)+"/"+Alltrim(cSERIE)+" sincronizado com sucesso",109)+"|"+c_Enter
			Else
				//Gravacao do log de erro
				cErroAuto := MostraErro()
				
				cTextLog += "|"+PADR("NF de Entrada "+Alltrim(cNUMERO)+"/"+Alltrim(cSERIE)+" não sincronizada:",109)+"|"+c_Enter
				cTextLog += cErroAuto+c_Enter
			EndIf
		EndIf
	EndIf
	
End Transaction
//Atuaiza o campo D1_ORIGLAN quando devolucao ,porque a rotina MATA103 Não grava esse campo mesmo passando no aItemSD1    chamado TVIWGS
If aCabSF1[2][2] == "D" .AND. !Empty(aItemSD1)
	For nY:= 1 To Len(aItemSD1)
	
		cNUMERO := aItemSD1[nY][1][2]
		cSERIE  := aItemSD1[nY][2][2]
		cCLIFOR := aItemSD1[nY][3][2]	
		cLOJA	 := aItemSD1[nY][4][2]
		cCodlan := aItemSD1[nY][9][2]
		cIten   := aItemSD1[nY][7][2] 
	
		AtuOrilan (cNUMERO,cSERIE,cCLIFOR,cLOJA,cCodlan,cIten,cNumeroPDV)
		 
	Next nY	
EndIf

dDataBase := date()
If nLevelLog >= 1
	cTextLog += "|"+Replicate("-",109)+"|"+c_Enter
EndIf

//Grava LOG Temporario
if !empty(cTextLog)
	TSFGrvLog(cArqvo, cTextLog, nHdle)
endif       

Conout("Finalizando processamento da Nota Fiscal de Entrada: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)

RETURN

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PreRTMSM01³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Prepara a chamada da RTMSM01Gera                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PreRTMSM01(aItemOri,aImp)

Local lRet 		:= .T.
Local aDTC 		:= {}
Local aDT6 		:= {}
Local aDT8 		:= {}
Local nValImp 	:= IIF(aImp[IP_VLRICM]>0,aImp[IP_VLRICM],aImp[IP_VLRISS])
Local cCodCli 	:= TNF->CLIFOR
Local cLojCli 	:= TNF->LOJA
Local nQtdVol	:= 0
Local nPeso		:= 0
Local cDevFre	:= "1"
Local cTipTra	:= "1"
Local cCodClRem := cCodCli
Local cLojClRem := cLojCli
Local cCodClDes := cCodCli
Local cLojClDes := cLojCli
Local cCodClCon := ""
Local cLojClCon := ""
Local cCodClDpc := ""
Local cLojClDpc := ""
Local cCodClDev := cCodCli
Local cLojClDev := cLojCli
Local cCodClCal := ""
Local cLojClCal := ""
Local cCodPrd	:= ""
Local nTotIte 	:= 0
Local nTotImp 	:= 0
Local nTotPas 	:= 0
Local nX		:= 0

//Busca complementos do frete
If CFR->(dbSeek(PADR(TNF->NFID,60)))
	cTipTra		:= CFR->TIPTRA
	cDevFre		:= CFR->DEVFRE
	cCodClRem	:= CFR->CODCLREM
	cLojClRem	:= CFR->LOJCLREM
	cCodClDes	:= CFR->CODCLDES
	cLojClDes	:= CFR->LOJCLDES
	cCodClCon	:= CFR->CODCLCON
	cLojClCon	:= CFR->LOJCLCON
	cCodClDpc	:= CFR->CODCLDPC
	cLojClDpc	:= CFR->LOJCLDPC
	cCodClCal	:= CFR->CODCLCAL
	cLojClCal	:= CFR->LOJCLCAL
Else
	AADD(aLogSPED,"Nao encontrados complementos de frete para o documento: " + Alltrim(TNF->NFID))
	lRet := .F.
EndIf

If lRet 
	If SPGeraDTC(@aDTC,@nQtdVol,@nPeso,cCodClRem,cLojClRem,cCodClDes,cLojClDes,cCodClDev,cLojClDev,cCodClCal,cLojClCal,cDevFre,cTipTra)
	
		Do Case
			Case cDevFre == "2"
				cCodClDev := cCodClDes
				cLojClDev := cLojClDes
			Case cDevFre == "3"
				cCodClDev := cCodClCon
				cLojClDev := cLojClCon
			Case cDevFre == "4"
				cCodClDev := cCodClDpc
				cLojClDev := cLojClDpc
		EndCase
		
		Aadd( aDT6, { ;
		{ "DT6_FILIAL", xFilial('DT6') },;		// Fixo
		{ "DT6_FILDOC", cFilAnt },;				// Fixo
		{ "DT6_DOC"   , TNF->NUMERO },;			// Necessario
		{ "DT6_SERIE" , TNF->SERIE },;			// Necessario
		{ "DT6_FILDES", cFilAnt },;				// Fixo
		{ "DT6_DATEMI", TNF->DTEMIS },;			// Necessario
		{ "DT6_HOREMI", TNF->HORA },;			// Necessario
		{ "DT6_QTDVOL", nQtdVol },;				// Necessario
		{ "DT6_VOLORI", nQtdVol },;				// Necessario
		{ "DT6_PESO"  , nPeso },;				// Necessario
		{ "DT6_VALMER", TNF->VLRMERC },;		// Necessario
		{ "DT6_TIPFRE", IIF(TNF->TPFRT$"1#2",TNF->TPFRT,"1")},;	// Necessario
		{ "DT6_PRZENT", TNF->DTEMIS },;			// Necessario
		{ "DT6_FILORI", cFilAnt },;				// Fixo
		{ "DT6_LOTNFC", "" },;					// Fixo
		{ "DT6_DOCTMS", "2" },;					// Fixo
		{ "DT6_CLIREM", cCodClRem },;		  	// Necessario
		{ "DT6_LOJREM", cLojClRem },;			// Necessario
		{ "DT6_CLIDES", cCodClDes },;			// Necessario
		{ "DT6_LOJDES", cLojClDes },;			// Necessario
		{ "DT6_CLICON", cCodClCon },;			// Necessario
		{ "DT6_LOJCON", cLojClCon },;			// Necessario
		{ "DT6_CLIDPC", cCodClDpc },;			// Necessario
		{ "DT6_LOJDPC", cLojClDpc },;			// Necessario
		{ "DT6_CLIDEV", cCodClDev },;			// Necessario
		{ "DT6_LOJDEV", cLojClDev },;			// Necessario
		{ "DT6_DEVFRE", cDevFre },;				// Necessario
		{ "DT6_SERTMS", "2" },;					// Fixo
		{ "DT6_TIPTRA", cTipTra },;				// Fixo
		{ "DT6_SERVIC", "" },;					// Fixo
		{ "DT6_STATUS", StrZero(7, Len(DT6->DT6_STATUS)) },;	// Fixo
		{ "DT6_PRIPER", StrZero(2, Len(DT6->DT6_PRIPER)) },;	// Fixo
		{ "DT6_FIMP"  , StrZero(0, Len(DT6->DT6_FIMP)) },;		// Fixo
		{ "DT6_CLICAL", cCodClCal },;			// Necessario
		{ "DT6_LOJCAL", cLojClCal },;			// Necessario
		{ "DT6_CDRORI", "000000" },;			// Fixo
		{ "DT6_CDRDES", "000000" },;			// Fixo
		{ "DT6_CDRCAL", "000000" },;			// Fixo
		{ "DT6_BLQDOC", "2" },;					// Fixo
		{ "DT6_VALFRE", TNF->VLRFRT },;			// Necessario
		{ "DT6_VALIMP", nValImp },;				// Necessario
		{ "DT6_VALTOT", TNF->VLRTOTAL },;		// Necessario
		{ "DT6_CODMSG", "000000" } ;			// Fixo
		} )
		
		//Converte itens de SD2 para DT8
		For nX := 1 to len(aItemOri)
		
			nTotIte := aItemOri[nX][nD2TOTAL]
			nTotImp := aItemOri[nX][nD2VALICM]
			nTotPas := nTotIte - nTotImp
			cCodPrd := ItemOri[nX][nD2COD]
			
			Aadd( aDT8, { ;
			{ "DT8_CODPAS", "01" },;			// Fixo
			{ "DT8_VALPAS", nTotPas },;			// Necessario
			{ "DT8_VALIMP", nTotImp },;			// Necessario
			{ "DT8_VALTOT", nTotIte },;			// Necessario
			{ "DT8_FILORI", "01" },;			// Fixo
			{ "DT8_FILDOC", "01" },;			// Fixo
			{ "DT8_CODPRO", cCodPrd },;			// Necessario
			{ "DT8_DOC"   , TNF->NUMERO },;		// Necessario
			{ "DT8_TABFRE", "9999" },;			// Fixo
			{ "DT8_TIPTAB", "99" },;			// Fixo
			{ "DT8_SERIE" , TNF->SERIE };		// Necessario
			})
		
		Next
		
		If len(aDT8) == 0
			AADD(aLogSPED,"Nao encontradas Itens para este documento: " + Alltrim(TNF->NFID))
			lRet := .F.
		EndIf
		
		If lRet
			//Altero o valor de dDataBase para geracao de titulos e movimentacao respeitando a data
			If !Empty(TNF->DTES)
				dDataBase := TNF->DTES
			EndIf
			RTMSM01Gera( aDTC, aDT6, aDT8, aImp )
			dDataBase := date()
		EndIf
	Else
		AADD(aLogSPED,"Nao encontradas Notas Fiscais relacionadas ao documento: " + Alltrim(TNF->NFID))
		lRet := .F.
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SPGeraDTC ³ Autor ³                       ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Alimenta array para carga no DTC                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SPGeraDTC(aDTC,nQtdVol,nPeso,cCodClRem,cLojClRem,cCodClDes,cLojClDes,cCodClDev,cLojClDev,cCodClCal,cLojClCal,cDevFre,cTipTra)

Local lRet := .F.

lRet := NFC->(dbSeek(PADR(TNF->NFID,60)))
Do While NFC->(!EOF()) .And. TNF->NFID == NFC->NCNFID

	Aadd( aDTC, { { "DTC_FILIAL" ,xFilial("DTC") },;	// Fixo
	              { "DTC_FILORI" ,"01" },;				// Fixo
	              { "DTC_LOTNFC" ,"000006" },;			// Fixo
	              { "DTC_CLIREM" ,cCodClRem },;			// Necessario
	              { "DTC_LOJREM" ,cLojClRem },;			// Necessario
	              { "DTC_DATENT" ,TNF->DTEMIS },;      // Necessario
	              { "DTC_CLIDES" ,cCodClDes },;			// Necessario
	              { "DTC_LOJDES" ,cLojClDes },;			// Necessario
	              { "DTC_CLIDEV" ,cCodClDev },;			// Necessario
	              { "DTC_LOJDEV" ,cLojClDev },;			// Necessario
	              { "DTC_CLICAL" ,cCodClCal },;			// Necessario
	              { "DTC_LOJCAL" ,cLojClCal },;			// Necessario
	              { "DTC_DEVFRE" ,cDevFre },;			// Necessario
	              { "DTC_SERTMS" ,"2" },;				// Fixo
	              { "DTC_TIPTRA" ,cTipTra },;			// Fixo
	              { "DTC_SERVIC" ,"010" },;				// Fixo
	              { "DTC_TIPNFC" ,"0" },;				// Fixo
	              { "DTC_TIPFRE" ,IIF(TNF->TPFRT$"1#2",TNF->TPFRT,"1") },;	// Necessario
	              { "DTC_SELORI" ,"1" },;				// Fixo
	              { "DTC_CDRORI" ,"000000" },;			// Fixo
	              { "DTC_CDRDES" ,"000000" },;			// Fixo
	              { "DTC_CDRCAL" ,"000000" },;			// Fixo
	              { "DTC_DISTIV" ,"2" },;				// Fixo
	              { "DTC_NUMNFC" ,NFC->NCDOC },;		// Necessario
	              { "DTC_SERNFC" ,NFC->NCSERIE },;		// Necessario
	              { "DTC_CODPRO" ,NFC->CODPRO },;		// Necessario
	              { "DTC_CODEMB" ,"CX" },;				// Fixo
	              { "DTC_EMINFC" ,NFC->NCEMIS },;		// Necessario
	              { "DTC_QTDVOL" ,NFC->QTDVOL },;		// Necessario
	              { "DTC_PESO"   ,NFC->PESO },;			// Necessario
	              { "DTC_VALOR"  ,NFC->NCVALOR },;		// Necessario
	              { "DTC_BASSEG" ,0 },;					// Fixo
	              { "DTC_QTDUNI" ,0 },;					// Fixo
	              { "DTC_FILDOC" ,cFilAnt },;			// Fixo
	              { "DTC_DOC"    ,TNF->NUMERO },;		// Necesssario
	              { "DTC_SERIE"  ,TNF->SERIE },;		// Necesssario
	              { "DTC_EDI"    ,"2" } } )				// Fixo
	              
	nQtdVol	+= NFC->QTDVOL
	nPeso	+= NFC->PESO
	
	NFC->(dbSkip())
	
Enddo

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ATUNFSPED ³ Autor ³                       ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza dados das NF's de importacao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cTpOper ->	E = Entrada / S = Saida                       ³±±
±±³          ³nFlagOp ->	1 = Deletar NF's para reenvio                 ³±±
±±³          ³				2 = Atualizar F3_REPROC                       ³±±
±±³          ³				3 = Cancelar NF                               ³±±
±±³          ³				4 = Limpar registros do livro                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ATUNFSPED(cTpOper,nFlagOp,cNFNum,cNFSerie,cNFCliFor,cNFLoja,dDataES)

Local aArea	   := GetArea()
Local cWhere   := ""
Local cSerie
Local cNumero
Local cClieFor
Local cLoja
Local cEspecie
Local cTipo
Local cDupl
Local cPrefixo
Local dDtEmiss
Local cMsgRet  := ""

If cTpOper=="E" //NF de Entrada
	cSerie   := SF1->F1_SERIE
	cNumero  := SF1->F1_DOC
	cClieFor := SF1->F1_FORNECE
	cLoja    := SF1->F1_LOJA
	cEspecie := SF1->F1_ESPECIE
	cTipo    := SF1->F1_TIPO
	cDupl    := SF1->F1_DUPL
	cPrefixo := SF1->F1_PREFIXO
	dDtEmiss := SF1->F1_EMISSAO
Else  //NF de Saida
	cSerie   := SF2->F2_SERIE
	cNumero  := SF2->F2_DOC
	cClieFor := SF2->F2_CLIENTE
	cLoja    := SF2->F2_LOJA
	cEspecie := SF2->F2_ESPECIE
	cTipo    := SF2->F2_TIPO
	cDupl    := SF2->F2_DUPL
	cPrefixo := SF2->F2_PREFIXO
	dDtEmiss := SF2->F2_EMISSAO
EndIf

cPrefixo := IIf(Empty(cPrefixo),&(GetMv("MV_1DUPREF")),cPrefixo)

If nFlagOp == 1 .Or. nFlagOp == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclusao dos registros para reenvio de NF  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cDupl)
		cWhere := "WHERE SE2.E2_FILIAL='"+xFilial("SE2")+"' AND "
		cWhere += "SE2.E2_PREFIXO='"+cPrefixo+"' AND "
		cWhere += "SE2.E2_NUM='"+cDupl+"' AND "
		cWhere += "SE2.E2_FORNECE='"+cClieFor+"' AND "
		cWhere += "SE2.E2_LOJA='"+cLoja+"' AND "
		cWhere += "SE2.D_E_L_E_T_=' ' "
		cMsgRet += AplQuery("SE2",cWhere,,,cNFNum,cNFSerie,dDataES)
		//
		cWhere := "WHERE SE1.E1_FILIAL='"+xFilial("SE1")+"' AND "
		cWhere += "SE1.E1_PREFIXO='"+cPrefixo+"' AND "
		cWhere += "SE1.E1_NUM='"+cDupl+"' AND "
		cWhere += "SE1.E1_CLIENTE='"+cClieFor+"' AND "
		cWhere += "SE1.E1_LOJA='"+cLoja+"' AND "
		cWhere += "SE1.D_E_L_E_T_=' ' "
		cMsgRet += AplQuery("SE1",cWhere,,,cNFNum,cNFSerie,dDataES)
	EndIf
	//
	cWhere := "WHERE SF3.F3_FILIAL='"+xFilial("SF3")+"' AND "
	cWhere += "SF3.F3_SERIE='"+cSerie+"' AND "
	cWhere += "SF3.F3_NFISCAL='"+cNumero+"' AND "
	cWhere += "SF3.F3_CLIEFOR='"+cClieFor+"' AND "
	cWhere += "SF3.F3_LOJA='"+cLoja+"' AND "
	cWhere += "SF3.F3_EMISSAO='"+DTOS(dDtEmiss)+"' AND "
	cWhere += "SF3.D_E_L_E_T_=' ' "
	If nFlagOp == 1
		cMsgRet += AplQuery("SF3",cWhere,,,cNFNum,cNFSerie,dDataES)
	ElseIf nFlagOp == 3
		cMsgRet += AplQuery("SF3",cWhere,,"S",cNFNum,cNFSerie,dDataES)
	EndIf
	//
	cWhere := "WHERE SFT.FT_FILIAL='"+xFilial("SFT")+"' AND "
	cWhere += "SFT.FT_SERIE='"+cSerie+"' AND "
	cWhere += "SFT.FT_NFISCAL='"+cNumero+"' AND "
	cWhere += "SFT.FT_CLIEFOR='"+cClieFor+"' AND "
	cWhere += "SFT.FT_LOJA='"+cLoja+"' AND "
	cWhere += "SFT.FT_EMISSAO='"+DTOS(dDtEmiss)+"' AND "
	cWhere += "SFT.D_E_L_E_T_=' ' "
	If nFlagOp == 1
		cMsgRet += AplQuery("SFT",cWhere,,,cNFNum,cNFSerie,dDataES)
	ElseIf nFlagOp == 3
		cMsgRet += AplQuery("SFT",cWhere,,"S",cNFNum,cNFSerie,dDataES)
	EndIf
	
	If cTpOper == "E"
		cWhere := "WHERE SD1.D1_FILIAL='"+xFilial("SD1")+"' AND "
		cWhere += "SD1.D1_SERIE='"+cSerie+"' AND "
		cWhere += "SD1.D1_DOC='"+cNumero+"' AND "
		cWhere += "SD1.D1_FORNECE='"+cClieFor+"' AND "
		cWhere += "SD1.D1_LOJA='"+cLoja+"' AND "
		cWhere += "SD1.D1_TIPO='"+cTipo+"' AND "
		cWhere += "SD1.D_E_L_E_T_=' ' "
		cMsgRet += AplQuery("SD1",cWhere,,,cNFNum,cNFSerie,dDataES)
		//
		cWhere := "WHERE SF1.F1_FILIAL='"+xFilial("SF1")+"' AND "
		cWhere += "SF1.F1_SERIE='"+cSerie+"' AND "
		cWhere += "SF1.F1_DOC='"+cNumero+"' AND "
		cWhere += "SF1.F1_FORNECE='"+cClieFor+"' AND "
		cWhere += "SF1.F1_LOJA='"+cLoja+"' AND "
		cWhere += "SF1.F1_TIPO='"+cTipo+"' AND "
		cWhere += "SF1.D_E_L_E_T_=' ' "
		cMsgRet += AplQuery("SF1",cWhere,,,cNFNum,cNFSerie,dDataES)
		//
		cWhere := "WHERE CD2.CD2_FILIAL='"+xFilial("CD2")+"' AND "
		cWhere += "CD2.CD2_SERIE='"+cSerie+"' AND "
		cWhere += "CD2.CD2_DOC='"+cNumero+"' AND "
		cWhere += "CD2.CD2_CODCLI='"+cClieFor+"' AND "
		cWhere += "CD2.CD2_LOJCLI='"+cLoja+"' AND "
		cWhere += "CD2.D_E_L_E_T_=' ' "
		cMsgRet += AplQuery("CD2",cWhere,,,cNFNum,cNFSerie,dDataES)
	Else
		cWhere := "WHERE SD2.D2_FILIAL='"+xFilial("SD2")+"' AND "
		cWhere += "SD2.D2_SERIE='"+cSerie+"' AND "
		cWhere += "SD2.D2_DOC='"+cNumero+"' AND "
		cWhere += "SD2.D2_CLIENTE='"+cClieFor+"' AND "
		cWhere += "SD2.D2_LOJA='"+cLoja+"' AND "
		cWhere += "SD2.D2_TIPO='"+cTipo+"' AND "
		cWhere += "SD2.D_E_L_E_T_=' ' "
		cMsgRet += AplQuery("SD2",cWhere,,,cNFNum,cNFSerie,dDataES)
		//
		cWhere := "WHERE SF2.F2_FILIAL='"+xFilial("SF2")+"' AND "
		cWhere += "SF2.F2_SERIE='"+cSerie+"' AND "
		cWhere += "SF2.F2_DOC='"+cNumero+"' AND "
		cWhere += "SF2.F2_CLIENTE='"+cClieFor+"' AND "
		cWhere += "SF2.F2_LOJA='"+cLoja+"' AND "
		cWhere += "SF2.F2_TIPO='"+cTipo+"' AND "
		cWhere += "SF2.D_E_L_E_T_=' ' "
		cMsgRet += AplQuery("SF2",cWhere,,,cNFNum,cNFSerie,dDataES)
		//
		cWhere := "WHERE CD2.CD2_FILIAL='"+xFilial("CD2")+"' AND "
		cWhere += "CD2.CD2_SERIE='"+cSerie+"' AND "
		cWhere += "CD2.CD2_DOC='"+cNumero+"' AND "
		cWhere += "CD2.CD2_CODCLI='"+cClieFor+"' AND "
		cWhere += "CD2.CD2_LOJCLI='"+cLoja+"' AND "
		cWhere += "CD2.D_E_L_E_T_=' ' "
		cMsgRet += AplQuery("CD2",cWhere,,,cNFNum,cNFSerie,dDataES)
	EndIf
	
ElseIf nFlagOp == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza SF3 para nao permitir reprocessamento  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cWhere := "WHERE SF3.F3_FILIAL='"+xFilial("SF3")+"' AND "
	cWhere += "SF3.F3_SERIE='"+cSerie+"' AND "
	cWhere += "SF3.F3_NFISCAL='"+cNumero+"' AND "
	cWhere += "SF3.F3_CLIEFOR='"+cClieFor+"' AND "
	cWhere += "SF3.F3_LOJA='"+cLoja+"' AND "
	cWhere += "SF3.F3_EMISSAO='"+DTOS(dDtEmiss)+"' AND "
	cWhere += "SF3.D_E_L_E_T_=' ' "
	cMsgRet += AplQuery("SF3",cWhere,"N",,cNFNum,cNFSerie,dDataES)

ElseIf nFlagOp == 4
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Limpa registros do livro para reimportacao com mesma numeracao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cWhere := "WHERE SF3.F3_FILIAL='"+xFilial("SF3")+"' AND "
	cWhere += "SF3.F3_SERIE='"+cNFSerie+"' AND "
	cWhere += "SF3.F3_NFISCAL='"+cNFNum+"' AND "
	cWhere += "SF3.F3_CLIEFOR='"+cNFCliFor+"' AND "
	cWhere += "SF3.F3_LOJA='"+cNFLoja+"' AND "
	cWhere += "SF3.D_E_L_E_T_=' ' "
	cMsgRet += AplQuery("SF3",cWhere,,,cNFNum,cNFSerie,dDataES)
	
	cWhere := "WHERE SFT.FT_FILIAL='"+xFilial("SFT")+"' AND "
	cWhere += "SFT.FT_SERIE='"+cNFSerie+"' AND "
	cWhere += "SFT.FT_NFISCAL='"+cNFNum+"' AND "
	cWhere += "SFT.FT_CLIEFOR='"+cNFCliFor+"' AND "
	cWhere += "SFT.FT_LOJA='"+cNFLoja+"' AND "
	cWhere += "SFT.D_E_L_E_T_=' ' "
	cMsgRet += AplQuery("SFT",cWhere,,,cNFNum,cNFSerie,dDataES)
	
EndIf

RestArea(aArea)

Return cMsgRet

Static Function AplQuery(cAliasAt,cWhere,cReproc,cCancela,cNFNum,cNFSerie,dDataES)

Local cAlias 	 := Alias()
Local cAliasCt 	 := ""
Local cQuery	 := ""
Local nQtReg 	 := 0
Local cRetMsg  	 := ""

DEFAULT cReproc  := ""
DEFAULT cCancela := ""

//If nLevelLog >= 1
	cAliasCt := GetNextAlias()
	cQuery   := "SELECT R_E_C_N_O_ FROM "+RetSqlName(cAliasAt)+" " + cAliasAt + " " + cWhere
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCt,.F.,.T.)
	
	//nQtReg := (cAliasCt)->(RecCount()) N funciona
	nQtReg := 0
	While !(cAliasCt)->(EOF())
		nQtReg++
		
		(cAliasAt)->(MsGoto((cAliasCt)->R_E_C_N_O_))
		RecLock(cAliasAt,.F.)
		If cAliasAt == "SF3" .And. !Empty(cReproc)
			(cAliasAt)->F3_REPROC := cReproc
			If Len(cSerTxt) > 0 .And. lConsidTXT .And. SF3->(FieldPos("F3_SERTXT")) > 0// Tratamento para que o campo F3_SERORI seja preenchido com a Serie informada no TXT quando houver duplicidade
				(cAliasAt)->F3_SERTXT := cSerTxt
			EndIf
		ElseIf cAliasAt == "SF3" .And. !Empty(cCancela)
			(cAliasAt)->F3_DTCANC := dDataES
			(cAliasAt)->F3_OBSERV := "NF CANCELADA"
		ElseIf cAliasAt == "SFT" .And. !Empty(cCancela)
			(cAliasAt)->FT_DTCANC := dDataES
			(cAliasAt)->FT_OBSERV := "NF CANCELADA"
		Else
			DbDelete()
		EndIf
		MsUnLock()
		
		(cAliasCt)->(dbSkip())
	EndDo
	If nLevelLog >= 1
		cRetMsg := "|"+PADR("Encontrados " + Alltrim(STR(nQtReg)) +" registros no " + cAliasAt + " para a NF: " + Alltrim(cNFNum)+"/"+Alltrim(cNFSerie),109)+"|"+CHR(13)+CHR(10)
	EndIf
	(cAliasCt)->(dbCloseArea())
//EndIf

//cQuery := " BEGIN TRAN "
//cQuery := " DELETE FROM "+RetSqlName(cAliasAt)+" " + cAliasAt + " " + cWhere
//cQuery += " COMMIT "
//TCSqlExec(cQuery)

DbSelectArea(cAlias)

Return cRetMsg

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AtuOrilan³ Autor ³Fernando Bastos         ³ Data ³ 27/06/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³   Atualiza o campo D1_ORILAN 	 		Chamado  TVIWGS		 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico -> .T.							                         ³±±4
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Codigo da empresa e da filial                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AtuOrilan (cNUMERO,cSERIE,cCLIFOR,cLOJA,cCodlan,cIten,cNumeroPDV) 
 DbSelectArea("SD1")
 DbSetOrder(1)
 If SD1->(dbSeek(xFilial("SD1")+cNUMERO+cSERIE+cCLIFOR+cLOJA+cCodlan+cIten))
	RecLock("SD1", .F.)	
	If Empty(SD1->D1_ORIGLAN) .And. Empty(cNumeroPDV) 		
 		SD1->D1_ORIGLAN	:= "LO"	 
 	Else 
		SD1->D1_ORIGLAN	:= cNumeroPDV
 	Endif
 	SD1->(MsUnLock())
 EndIf
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³OpenEnvSPED³ Autor ³Liber de Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³   ABRE AMBIENTE PARA IMPORTACAO PROTHEUS A PARTIR DO TSF   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico -> Validacao da empresa/filial                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Codigo da empresa e da filial                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OpenEnvSPED(cEmpSped,cFilSped,lMultEmp,cFileMsg)
Local lRet	 := .F.

//Verifica a estrutura do campo FILIAL configurado p/ o Grupo de Empresa em questao
if TSFValidFil(cFileMsg,cEmpSped,@cFilSped,lMultEmp)

	RpcClearEnv()
	RpcSetType(3) 
	
		PREPARE ENVIRONMENT EMPRESA cEmpSped FILIAL cFilSped MODULO "FIS" TABLES ;
			"SA1", "SA2", "SA4", "CVB", "SAH", "SB0", "SB1","CCE", "CDG", "CCF", "CDC", "SF6", "CDD", "CDE", "CD5", "CD6",;
			"CD7", "CD8", "CD9", "CDA", "SFU", "SFX", "CD3","CD4", "CD2", "SD1", "SD2", "SF1", "SF2", "SF3", "SFT",;
			"SF4", "SE4", "SA3", "SE1", "SE2", "CDT"
	
	lRet := EmprOK(cEmpSped+cFilSped)
	
	If lRet
		cEmpAnt := cEmpSPED
		cFilAnt := cFilSPED
	Else
		MemoWrite(cFileMsg,"Totvs Sped Services - Internal error: Não foi possivel abrir o ambiente. Grupo de Empresa: " + cEmpSped + " Filial: " + cFilSped)
	EndIf
	
	//Apos preparar a empresa, destrava o lock criado na inicializacao da thread
	 While .T.
	 	If U_MyUnLock("TSFJOB")
	 		Exit
	 	Else	 		
	 		sleep(1000)
	 	EndIf
	 EndDo
	
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SPEDModNot³ Autor ³ Liber De Esteban      ³ Data ³ 02/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a especie de documento utilizada no Protheus       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SPEDModNot(cModelo)

Local cEspecie := "NF" // Default Nota Fiscal ou Nota Fiscal Fatura

Do Case
	Case Alltrim(cModelo)=="10"		
		cEspecie:="CA" // Conh.Aereo
	Case Alltrim(cModelo)=="09"
		cEspecie:="CTA" // Conh.Transp.Aquaviario
	Case Alltrim(cModelo)=="11" 	
		cEspecie:="CTF" // Conh.Transp.Ferroviario
	Case Alltrim(cModelo)=="08" 	
		cEspecie:="CTR" // Conh.Transp.Rodoviario
	Case Alltrim(cModelo)=="06" 
		cEspecie:="NFCEE" // Conta de Energia Eletrica
	Case Alltrim(cModelo)=="07"
		cEspecie:="NFST" // NF Servico de Transporte
	Case Alltrim(cModelo)=="21" 	
		cEspecie:="NFSC" // NF Servico de Comunicacao
	Case Alltrim(cModelo)=="22"
		cEspecie:="NTST" // NF Servico de Telecomunicacoes
	Case Alltrim(cModelo)=="02" 	
		cEspecie:="NFCF" // NF de venda a Consumidor Final
	Case Alltrim(cModelo)=="04"
		cEspecie:="NFP" // NF de Produtor
	Case Alltrim(cModelo)=="18"
		cEspecie:="RMD" // Resumo Movimento Diario		
	Case Alltrim(cModelo)=="26"
		cEspecie:="CTM" // Conh.Transp.Multimodal
	Case Alltrim(cModelo)=="2D"
		cEspecie:="CF" // Cupon Fiscal gerado pelo SIGALOJA
	Case Alltrim(cModelo)=="55"
		cEspecie:="SPED" // Nota fiscal eletronica do SEFAZ.
	Case Alltrim(cModelo)=="29"
		cEspecie:="NFFA" // Nota fiscal de fornecimento de agua
	Case Alltrim(cModelo)=="28"
		cEspecie:="NFCFG" // Nota fiscal/conta de fornecimento de gas 
	Case Alltrim(cModelo)=="57"
		cEspecie:="CTE" // Conhecimento de Transporte Eletronico
	Case Alltrim(cModelo)=="59"
		cEspecie:="SATCE" // Cupom Fiscal Eletrônico do Sistema Autenticador e Transmissor (CF-e-SAT)			
	Case Alltrim(cModelo)=="01"
		cEspecie:="NF" // Nota fiscal nao eletronica 					
EndCase

Return cEspecie

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³          ³ Autor ³ Fernando Fonseca      ³ Data ³16.02.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RTMSM01Gera( aDTC, aDT6, aDT8, aImp )
Local   lRet    := .T.
Local   cLote   := ""
Local   nA      := 0
Local   aDTP    := {}
Local   aSF2    := {}
Local   aSD2    := {}
Local   aDocOri := {}
Default aDTC    := {}
Default aDT6    := {}
Default aDT8    := {}
Private aErrImp := {}

RTMSM01DTP( @aDTP, Len( aDTC ), @cLote )

//-- Valida os campos obrigatorios e tipos.
If !RTMSM01Vld( aDTP, "DTP") .Or.;
   !RTMSM01Vld( aDTC, "DTC") .Or.;
   !RTMSM01Vld( aDT6, "DT6") .Or.;
   !RTMSM01Vld( aDT8, "DT8")

	TmsMsgErr(aErrImp)	

   Return( .F. )
EndIf

//-- Retorna Nota Fiscal
RTMSM01Nf( @aSF2, @aSD2, @aDocOri, aDT6, aDT8, aImp )

//-- Atualiza o lote de notas
For nA := 1 To Len(aDTC)
	nSeek := Ascan( aDTC[nA], {|x| AllTrim(x[1]) == AllTrim( "DTC_LOTNFC" ) } )
	If nSeek > 0
		aDTC[nA, nSeek, 2] := cLote
	EndIf
Next nA

//-- Atualiza o lote de notas
For nA := 1 To Len(aDT6)
	nSeek := Ascan( aDT6[nA], {|x| AllTrim(x[1]) == AllTrim( "DT6_LOTNFC" ) } )
	If nSeek > 0
		aDT6[nA, nSeek, 2] := cLote
	EndIf
Next nA

//-- Importa conhecimento de frete e seus relacionamentos basicos.
lRet := RTMSM01Grv( aDTP, aDTC, aDT6, aDT8, aSF2, aSD2, aDocOri )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³          ³ Autor ³ Fernando Fonseca      ³ Data ³16.02.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RTMSM01Grv( aDTP, aDTC, aDT6, aDT8, aSF2, aSD2, aDocOri )
Local nA       := 0
Local nB       := 0
Local cNumNota := ""
Local cDocto   := ""

nSeek := Ascan( aDT6[1], {|x| AllTrim(x[1]) == AllTrim( "DT6_DOC" ) } )
If nSeek > 0
	cDocto := aDT6[1, nSeek, 2]
EndIf


Begin Transaction
	//-- Grava Lote
	For nA := 1 To Len( aDTP )
		Reclock("DTP", .T. )
		For nB := 1 To Len( aDTP[nA] )
			DTP->( FieldPut( FieldPos( aDTP[nA,nB,1] ), aDTP[nA,nB,2] ) )
		Next nB
		DTP->(MsUnLock())
		
		If __lSx8
			ConfirmSx8()
		EndIf
	
	Next nA
	
	//-- Grava Notas Fiscais do Cliente
	For nA := 1 To Len( aDTC )
		Reclock("DTC", .T. )
		For nB := 1 To Len( aDTC[nA] )
			DTC->( FieldPut( FieldPos( aDTC[nA,nB,1] ), aDTC[nA,nB,2] ) )
		Next nB
		DTC->(MsUnLock())
	Next nA
	
	//-- Grava CTRC
	For nA := 1 To Len( aDT6 )
		Reclock("DT6", .T. )
		For nB := 1 To Len( aDT6[nA] )
			DT6->( FieldPut( FieldPos( aDT6[nA,nB, 1] ), aDT6[nA,nB,2] ) )
		Next nB
		DT6->(MsUnLock())
	Next nA
	
	//-- Grava Composicao do Frete
	For nA := 1 To Len( aDT8 )
		Reclock("DT8", .T. )
		For nB := 1 To Len( aDT8[nA] )
			DT8->( FieldPut( FieldPos( aDT8[nA,nB, 1] ), aDT8[nA,nB,2] ) )
		Next nB
		DT8->(MsUnLock())
	Next nA
	
	//-- Grava nota fiscal de saida e livro.
	lMudouNum := .T.
	cNumero   := cDocto
	
	cNumNota := MaNfs2Nfs(	""	   		,	""			,	""			,	""				,;
							"UNI"		,	NIL			,	NIL			,	NIL				,;
							NIL			,	NIL			,	NIL			,	NIL				,;
							NIL			,	.F.		    ,	NIL			,	NIL				,;
							NIL			,	NIL			,	aDocOri		,	aSD2    		,;
							aSF2		,	.T.			,	NIL			,	NIL				,;
							NIL 		,	""		)
	
	/*If Empty( cNumNota )
		DisarmTransaction()
	EndIf*/
End Transaction

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³          ³ Autor ³ Fernando Fonseca      ³ Data ³16.02.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RTMSM01DTP( aDTP, nQtdLot, cLote )

cLote := CriaVar("DTP_LOTNFC")

Aadd( aDTP, { { "DTP_FILIAL" , xFilial("DTP") },;
              { "DTP_FILORI" , "01" },;
              { "DTP_LOTNFC" , cLote },;
              { "DTP_DATLOT" , dDataBase },;
              { "DTP_HORLOT" , SubStr(Time(),1,5) },;
              { "DTP_QTDLOT" , nQtdLot },;
              { "DTP_QTDDIG" , nQtdLot },;
              { "DTP_STATUS" , "3" },;
              { "DTP_TIPLOT" , "1" } } )

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³          ³ Autor ³ Fernando Fonseca      ³ Data ³16.02.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RTMSM01Nf( aSF2, aSD2, aDocOri, aDT6, aDT8, aImp )
Local aSD2Aux  := {}
Local aSF2Aux  := {}
Local nA       := 0
Local nB       := 0
Local cCliDev  := ""
Local cLojDev  := ""
Local nQtdVol  := 0
Local nPeso    := 0
Local dDatEmi  := Ctod("")
Local cHorEmi  := ""
Local cUf      := ""
Local nValPas  := 0

nSeek := Ascan( aDT6[1], {|x| AllTrim(x[1]) == AllTrim( "DT6_CLIDEV" ) } )
If nSeek > 0
	cCliDev := aDT6[1, nSeek, 2]
EndIf

nSeek := Ascan( aDT6[1], {|x| AllTrim(x[1]) == AllTrim( "DT6_LOJDEV" ) } )
If nSeek > 0
	cLojDev := aDT6[1, nSeek, 2]
EndIf

nSeek := Ascan( aDT6[1], {|x| AllTrim(x[1]) == AllTrim( "DT6_QTDVOL" ) } )
If nSeek > 0
	nQtdVol := aDT6[1, nSeek, 2]
EndIf

nSeek := Ascan( aDT6[1], {|x| AllTrim(x[1]) == AllTrim( "DT6_PESO" ) } )
If nSeek > 0
	nPeso := aDT6[1, nSeek, 2]
EndIf

nSeek := Ascan( aDT6[1], {|x| AllTrim(x[1]) == AllTrim( "DT6_DATEMI" ) } )
If nSeek > 0
	dDatEmi := aDT6[1, nSeek, 2]
EndIf

nSeek := Ascan( aDT6[1], {|x| AllTrim(x[1]) == AllTrim( "DT6_HOREMI" ) } )
If nSeek > 0
	cHorEmi := aDT6[1, nSeek, 2]
EndIf

If SA1->( MsSeek( xFilial("SA1") + cCliDev + cLojDev ) )
	cUF := SA1->A1_EST
EndIf

Aadd( aSF2Aux, { 'F2_FILIAL'  , xFilial("SF2") 	} )
Aadd( aSF2Aux, { 'F2_CLIENTE' , cCliDev			} )
Aadd( aSF2Aux, { 'F2_LOJA'    , cLojDev			} )
Aadd( aSF2Aux, { 'F2_TIPO'    , "N"        		} )
Aadd( aSF2Aux, { 'F2_TIPOCLI' , "R"             } )
Aadd( aSF2Aux, { 'F2_COND'    , "000"  			} )
Aadd( aSF2Aux, { 'F2_VOLUME1' , nQtdVol        	} )
Aadd( aSF2Aux, { 'F2_PLIQUI'  , nPeso			} )
Aadd( aSF2Aux, { 'F2_PBRUTO'  , nPeso   		} )
Aadd( aSF2Aux, { 'F2_EMISSAO' , dDatEmi 		} )
Aadd( aSF2Aux, { 'F2_HORA'	  , cHorEmi			} )
Aadd( aSF2Aux, { 'F2_REGIAO'  , "000000" 		} )
Aadd( aSF2Aux, { 'F2_EST' 	  , cUF 	   		} )
Aadd( aSF2Aux, { 'F2_NFORI'   , ""              } )
Aadd( aSF2Aux, { 'F2_SERIORI' , ""              } )
Aadd( aSF2Aux, { 'F2_ITEMORI' , ""  		    } )
Aadd( aSF2Aux, { 'F2_BASEIPI' , aImp[IP_BASIPI]   } )
Aadd( aSF2Aux, { 'F2_BASEPS3' , aImp[IP_BASPISST]   } )
Aadd( aSF2Aux, { 'F2_BASECF3' , aImp[IP_BASECOFST]   } )
Aadd( aSF2Aux, { 'F2_BRICMS'  , aImp[IP_BASICMST]   } )
Aadd( aSF2Aux, { 'F2_BASEICM' , aImp[IP_BASICM]   } )
Aadd( aSF2Aux, { 'F2_VALIPI'  , aImp[IP_VLRIPI]   } )
Aadd( aSF2Aux, { 'F2_VALISS'  , aImp[IP_VLRISS]   } )
Aadd( aSF2Aux, { 'F2_VALCF3'  , aImp[IP_VLRCOFST]   } )
Aadd( aSF2Aux, { 'F2_VALPS3'  , aImp[IP_VLRPISST]   } )
Aadd( aSF2Aux, { 'F2_ICMSRET' , aImp[IP_VLRICMST]  } )
Aadd( aSF2Aux, { 'F2_VALICM'  , aImp[IP_VLRICM]  } )
Aadd( aSF2Aux, { 'F2_VALIRRF' , aImp[IP_VLRIRRF]  } )
Aadd( aSF2Aux, { 'F2_VALPIS'  , aImp[IP_VLRPIS]  } )
Aadd( aSF2Aux, { 'F2_VALCOFI' , aImp[IP_VLRCOF]  } )
Aadd( aSF2Aux, { 'F2_VALBRUT' , 1500       		} )

If SF2->(FieldPos('F2_MOEDA')) > 0 
	Aadd( aSF2Aux, { 'F2_MOEDA', 1 } )
EndIf

//-- Alimenta o array contendo o cabecalho da nota fiscal
For nA := 1 To Len(aStruSF2)
	If (nPos := Ascan(aSF2Aux, { |x| AllTrim(x[1]) == AllTrim(aStruSF2[nA][1]) })) > 0
		aadd(aSF2,aSF2Aux[nPos,2])
	Else
		If aStruSF2[nA][2] $ "C/M"
			aadd(aSF2,"")
		ElseIf aStruSF2[nA][2] == "N"
			aadd(aSF2,0)
		ElseIf aStruSF2[nA][2] == "D"
			aadd(aSF2,CtoD("  /  /  "))
		ElseIf aStruSF2[nA][2] == "L"
			aadd(aSF2,.F.)
		EndIf
	EndIf
Next nA
									
nSeek := Ascan( aDT8[1], {|x| AllTrim(x[1]) == AllTrim( "DT8_VALPAS" ) } )
If nSeek > 0
	nValPas := aDT8[1, nSeek, 2]
EndIf

Aadd( aSD2Aux,{ { 'D2_FILIAL'	, xFilial("SD2") },;
                { 'D2_TIPO'	    , "N"			 },;
                { 'D2_CLIENTE'  , cCliDev		 },;
                { 'D2_LOJA'	    , cLojDev		 },;
                { 'D2_ITEM'	    , "01"			 },;
                { 'D2_COD'      , "999999"    	 },;
                { 'D2_TP'    	, "PA"           },;
                { 'D2_UM'		, "CX" 			 },;
                { 'D2_SEGUM'	, ""			 },;
                { 'D2_LOCAL'	, "01"			 },;
                { 'D2_SERVIC'	, "010"			 },;
                { 'D2_QUANT'    , 1         	 },;
                { 'D2_PRCVEN'	, nValPas		 },;
                { 'D2_TOTAL'	, nValPas		 },;
                { 'D2_PRUNIT'	, nValPas		 },;
                { 'D2_EMISSAO'  , dDatEmi	     },;
                { 'D2_EST'	    , cUF		     },;
                { 'D2_TES'	    , "501"			 },;
                { 'D2_ALIQISS'  , 0				 },;
                { 'D2_NFORI' 	, ""             },;
                { 'D2_SERIORI'  , ""             },;
                { 'D2_ITEMORI'  , ""  			 },;
				{ "D2_BASEIPI" ,aImp[IP_BASIPI]	 },;
				{ "D2_BASEPS3" ,aImp[IP_BASPISST]	 },;
				{ "D2_BASECF3" ,aImp[IP_BASECOFST]	 },;
				{ "D2_BRICMS"  ,aImp[IP_BASICMST]     },;
				{ "D2_BASEICM" ,aImp[IP_BASICM]	 },;
				{ "D2_VALIPI"  ,aImp[IP_VLRIPI]	 },;
				{ "D2_VALISS"  ,aImp[IP_VLRISS]     },;
				{ "D2_VALCF3"  ,aImp[IP_VLRCOFST]	 },;
				{ "D2_VALPS3"  ,aImp[IP_VLRPISST]     },;
				{ "D2_ICMSRET" ,aImp[IP_VLRICMST]  	 },;
				{ "D2_VALICM"  ,aImp[IP_VLRICM]  	 },;
				{ "D2_BASEISS" ,aImp[IP_BASISS]  	 },;
				{ "D2_IPI"     ,aImp[IP_ALQIPI]  	 },;
				{ "D2_ALIQISS" ,aImp[IP_ALQISS]  	 },;
				{ "D2_ALIQPS3" ,aImp[IP_ALQPISST]  	 },;
				{ "D2_ALIQCF3" ,aImp[IP_ALQCOFST]  	 },;
				{ "D2_PICM"    ,aImp[IP_ALQICM]  	 },;
				{ "D2_TOTAL"   ,nValPas    		 } } )

For nA := 1 To Len(aSD2Aux)
	Aadd( aDocOri , 0 )
	Aadd( aSD2, {} )
	For nB := 1 To Len(aStruSD2)
		If (nPos := Ascan(aSD2Aux[nA], { |x| AllTrim(x[1]) == AllTrim(aStruSD2[nB][1]) })) > 0
			Aadd(aSD2[nA],aSD2Aux[nA,nPos,2])
		Else
			If aStruSD2[nB][2] $ "C/M"
				aadd(aSD2[nA],"")
			ElseIf aStruSD2[nB][2] == "N"
				aadd(aSD2[nA],0)
			ElseIf aStruSD2[nB][2] == "D"
				aadd(aSD2[nA],CtoD("  /  /  "))
			ElseIf aStruSD2[nB][2] == "L"
				aadd(aSD2[nA],.F.)
			EndIf
		EndIf
	Next nB
Next nA

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³          ³ Autor ³ Fernando Fonseca      ³ Data ³16.02.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RTMSM01Vld( aCampos, cAlias)
Local lCpoObrig := .F.
Local lRet      := .T.
Local nA        := 0

SX3->( DbSetOrder( 1 ) )
SX3->( DbSeek( cAlias ) )

For nA := 1 To Len( aCampos )
	While SX3->( !Eof() ) .And. SX3->X3_ARQUIVO == cAlias
		lCpoObrig := X3Obrigat( SX3->X3_CAMPO )
	
		If lCpoObrig .And. Ascan( aCampos[nA], {|x| AllTrim(x[1]) == AllTrim( SX3->X3_CAMPO ) } ) == 0
			AAdd( aErrImp, { "Campo obrigatório " + AllTrim( SX3->X3_CAMPO ) + " não informado.", "00", "" } )
			lRet := .F.
		Else
			If ( nSeek := Ascan( aCampos[nA], {|x| AllTrim(x[1]) == AllTrim( SX3->X3_CAMPO ) } ) ) > 0
				If ValType(CriaVar(cAlias + "->" + AllTrim(SX3->X3_CAMPO))) != ValType( aCampos[nA,nSeek, 2 ] )
					AAdd( aErrImp,{ "Campo " + AllTrim( SX3->X3_CAMPO ) + " com conteúdo inválido. Linha: " + StrZero(nA, 2), "00", "" } )
					lRet := .F.
				EndIf
			EndIf
		EndIf
		SX3->( dbSkip() )
	EndDo
Next nA

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GravaLog ³ Autor ³ Liber De Esteban      ³ Data ³ 05/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao do arquivo de LOG                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Static Function GravaLog(cFileMsg,cTxtLog,cFileLocal,cMsg,lProcFinal,lAutoPRT)

Local	nHdlLog		:=	0
Local	nX			:=	0
Local   nLenLogs  	:= len(aLogSPED)

MemoWrite(cFileMsg,"Gravando arquivo de LOG.")

nHdlLog := FOpen(cDirProces+cLogProces, FO_READWRITE)

If (nHdlLog>=0)
   //	FWrite (nHdlLog, cTxtLog)
	if lProcFinal //Processamento Finalizado. Grava data e hora final do processamento
		FSeek(nHdlLog,0,FS_SET) //Posiciona no inicio do Arquivo
		FWrite(nHdlLog, cTxtLog)//Grava a data e hora final do processamento
	endif
	FSeek(nHdlLog,0,FS_END) //Posiciona no final do arquivo
	cTxtLog := ""
	If nLenLogs > 0
//		cTxtLog := "|------------------------------------ Relatório de importação do arquivo -------------------------------------|" +CHR(13)+CHR(10)
//		cTxtLog += "|Linha|Reg.|Campo| Mensagem de Erro                                                                           |" +CHR(13)+CHR(10)
//		cTxtLog += "|-------------------------------------------------------------------------------------------------------------|" +CHR(13)+CHR(10)
//		FWrite (nHdlLog, cTxtLog)
		For nX := 1 to nLenLogs
			If Valtype(aLogSPED[nX]) == "A"
				cTxtLog := ""
				cTxtLog += "|"+STRZERO(aLogSPED[nX,1],5)
				cTxtLog += "|"+PADR(aLogSPED[nX,2],4)
				cTxtLog += "|"+STRZERO(aLogSPED[nX,3],5)
				cTxtLog += "|"+PADR(aLogSPED[nX,4],92)
				cTxtLog += "|"+c_Enter
			Else
				If len(aLogSPED[nX])>110
					cTxtLog := "| "+aLogSPED[nX] + c_Enter
				Else
					cTxtLog := "|"+PADR(aLogSPED[nX],109)+"|"+c_Enter
				EndIf
			EndIf
			FWrite (nHdlLog, cTxtLog)
		Next
//		cTxtLog := "|-------------------------------------------------------------------------------------------------------------|" +CHR(13)+CHR(10)
//		cTxtLog += CHR(13)+CHR(10)
	Else
		//cTxtLog := "Arquivo importado com sucesso" +CHR(13)+CHR(10)
	EndIf
	if lProcFinal
		cTxtLog := "|-------------------------------------------------------------------------------------------------------------|" +c_Enter
		cTxtLog += c_Enter
		FWrite (nHdlLog, cTxtLog)
	endif
	FClose (nHdlLog)
EndIf

if lProcFinal
	If File(cDirProces+cLogProces)
		cMsg := c_Enter + "Log do processamento: <log>" + cLogProces + "<log> "
	EndIf
	
	if !lAutoPRT
		Ferase(cFileLocal)
	endif
else
	aLogSPED := {} //Limpa Array
endif

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MXTOTIT  ³ Autor ³ Liber De Esteban      ³ Data ³ 08/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao vinculada ao ponto de entrada MXTOTIT, usado para   ³±±
±±³          ³  restaurar os valores passados no arquivo de importação    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
User Function MXTOTIT
Local nItemAtu := ParamIXB[1]

If nItemAtu > 0
	if Type("aItMXTOTIT") <> "U" .and. len(aItMXTOTIT) > 0 .and. lMXTOTITIt
		InsertVlIt(nItemAtu)
	endif
Else
	if Type("aCbMXTOTIT") <> "U" .and. len(aCbMXTOTIT) > 0 .and. lMXTOTITCb
		InsertVlCb()
	endif
EndIf

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³InsertVlIt³ Autor ³ Liber De Esteban      ³ Data ³ 08/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acerta valores das referencias da MATXFIS                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function InsertVlIt(nItemAtu)

Local aTES	 	:= {}

Local nPos   	:= 0
Local nValor 	:= 0 
Local nValorRet	:= 0

If (nPos := Ascan(aItMXTOTIT,{|x| x[DF_ITEMNF] == STRZERO(nItemAtu,4)})) > 0
	
	//Essa variavel "lMXTOTITIt" deve ficar aqui no inicio da funcao
	lMXTOTITIt := .F. //Atualiza variavel para nao executar o Ponto de Entrada "MXTOTIT" novamente na proxima vez que for chamado pelo fonte MATXFIS
	
	//Atualiza referencia por item
	MafisLoad("IT_CF",aItMXTOTIT[nPos,DF_CFOP],nItemAtu)
	if !empty(aItMXTOTIT[nPos,DF_CLASFIS])
		MafisLoad("IT_CLASFIS",aItMXTOTIT[nPos,DF_CLASFIS],nItemAtu)
	endif
	
	MafisLoad("IT_DESCONTO",aItMXTOTIT[nPos,DF_DESCONTO],nItemAtu)
	MafisLoad("IT_VALMERC",aItMXTOTIT[nPos,DF_VALMERC],nItemAtu)
	MafisLoad("IT_PRCUNI",aItMXTOTIT[nPos,DF_PRCUNI],nItemAtu)
	
	MafisLoad("IT_BASEINS",aItMXTOTIT[nPos,DF_BASEINS],nItemAtu)
	MafisLoad("IT_BASEIRR",aItMXTOTIT[nPos,DF_BASEIRR],nItemAtu)
	MafisLoad("IT_BASEIPI",aItMXTOTIT[nPos,DF_BASEIPI],nItemAtu)
	MafisLoad("IT_BASEISS",aItMXTOTIT[nPos,DF_BASEISS],nItemAtu)
	MafisLoad("IT_BASEPS3",aItMXTOTIT[nPos,DF_BASEPS3],nItemAtu)
	MafisLoad("IT_BASEPS2",aItMXTOTIT[nPos,DF_BASEPS2],nItemAtu)
	MafisLoad("IT_BASECF3",aItMXTOTIT[nPos,DF_BASECF3],nItemAtu)
	MafisLoad("IT_BASECF2",aItMXTOTIT[nPos,DF_BASECF2],nItemAtu)
	MafisLoad("IT_BASESOL",aItMXTOTIT[nPos,DF_BASESOL],nItemAtu)
	MafisLoad("IT_BASEICM",aItMXTOTIT[nPos,DF_BASEICM],nItemAtu)
	
	MafisLoad("IT_ALIQINS",aItMXTOTIT[nPos,DF_ALIQINS],nItemAtu)
	MafisLoad("IT_ALIQIRR",aItMXTOTIT[nPos,DF_ALIQIRR],nItemAtu)
	MafisLoad("IT_ALIQIPI",aItMXTOTIT[nPos,DF_ALIQIPI],nItemAtu)
	MafisLoad("IT_ALIQPS3",aItMXTOTIT[nPos,DF_ALIQPS3],nItemAtu)
	MafisLoad("IT_ALIQPS2",aItMXTOTIT[nPos,DF_ALIQPS2],nItemAtu)
	MafisLoad("IT_ALIQCF2",aItMXTOTIT[nPos,DF_ALIQCF2],nItemAtu)
	MafisLoad("IT_ALIQCF3",aItMXTOTIT[nPos,DF_ALIQCF3],nItemAtu)
	MafisLoad("IT_ALIQICM",aItMXTOTIT[nPos,DF_ALIQICM],nItemAtu)
	MafisLoad("IT_ALIQISS",aItMXTOTIT[nPos,DF_ALIQISS],nItemAtu)
	MafisLoad("IT_ALIQSOL",aItMXTOTIT[nPos,DF_ALIQSOL],nItemAtu)
	
	MafisLoad("IT_VALINS",aItMXTOTIT[nPos,DF_VALINS],nItemAtu)
	MafisLoad("IT_VALIRR",aItMXTOTIT[nPos,DF_VALIRR],nItemAtu)
	MafisLoad("IT_VALIPI",aItMXTOTIT[nPos,DF_VALIPI],nItemAtu)
	MafisLoad("IT_VALISS",aItMXTOTIT[nPos,DF_VALISS],nItemAtu)
	MafisLoad("IT_VALCF3",aItMXTOTIT[nPos,DF_VALCF3],nItemAtu)
	MafisLoad("IT_VALCF2",aItMXTOTIT[nPos,DF_VALCF2],nItemAtu)
	MafisLoad("IT_VALPS3",aItMXTOTIT[nPos,DF_VALPS3],nItemAtu)
	MafisLoad("IT_VALPS2",aItMXTOTIT[nPos,DF_VALPS2],nItemAtu)
	MafisLoad("IT_VALSOL",aItMXTOTIT[nPos,DF_VALSOL],nItemAtu)
	MafisLoad("IT_VALICM",aItMXTOTIT[nPos,DF_VALICM],nItemAtu)
	MafisLoad("IT_TOTAL",aItMXTOTIT[nPos,DF_TOTAL],nItemAtu)
	if !empty(aItMXTOTIT[nPos,DF_PREDIC])
   		MafisLoad("IT_PREDIC",aItMXTOTIT[nPos,DF_PREDIC],nItemAtu)
 	endif
		
	//Atualiza livro do item
	MafisLoad("LF_CFO",aItMXTOTIT[nPos,DF_CFOP],nItemAtu)
	if !empty(aItMXTOTIT[nPos,DF_CLASFIS])
		MafisLoad("LF_CLASFIS",aItMXTOTIT[nPos,DF_CLASFIS],nItemAtu)
	endif
	MafisLoad("LF_CTIPI",aItMXTOTIT[nPos,DF_CTIPI],nItemAtu)
	MafisLoad("LF_CSTPIS",aItMXTOTIT[nPos,DF_CSTPIS],nItemAtu)
	MafisLoad("LF_CSTCOF",aItMXTOTIT[nPos,DF_CSTCOF],nItemAtu)
	MafisLoad("LF_BASEIPI",aItMXTOTIT[nPos,DF_BASEIPI],nItemAtu)
	MafisLoad("LF_BASEPS3",aItMXTOTIT[nPos,DF_BASEPS3],nItemAtu)
	MafisLoad("LF_BASECF3",aItMXTOTIT[nPos,DF_BASECF3],nItemAtu)
	MafisLoad("LF_BASERET",aItMXTOTIT[nPos,DF_BASESOL],nItemAtu)
	MafisLoad("LF_BASEICM",aItMXTOTIT[nPos,DF_BASEICM],nItemAtu)

	MafisLoad("LF_ALIQIPI",aItMXTOTIT[nPos,DF_ALIQIPI],nItemAtu)
	MafisLoad("LF_ALIQPS3",aItMXTOTIT[nPos,DF_ALIQPS3],nItemAtu)
	MafisLoad("LF_ALIQCF3",aItMXTOTIT[nPos,DF_ALIQCF3],nItemAtu)
	MafisLoad("LF_ALIQICMS",aItMXTOTIT[nPos,DF_ALIQICM],nItemAtu)
	//MafisLoad("LF_ALIQSOL",aItMXTOTIT[nPos,DF_ALIQSOL],nItemAtu)
	
	MafisLoad("LF_VALIPI",aItMXTOTIT[nPos,DF_VALIPI],nItemAtu)
	MafisLoad("LF_VALCF3",aItMXTOTIT[nPos,DF_VALCF3],nItemAtu)
	MafisLoad("LF_VALPS3",aItMXTOTIT[nPos,DF_VALPS3],nItemAtu)
	MafisLoad("LF_ICMSRET",aItMXTOTIT[nPos,DF_VALSOL],nItemAtu)
	MafisLoad("LF_VALICM",aItMXTOTIT[nPos,DF_VALICM],nItemAtu)
	
	MafisLoad("LF_VALCONT",aItMXTOTIT[nPos,DF_TOTAL],nItemAtu)
	
	
	if lRedICMTXT //Considera valores contidos no TXT
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava Valores do FECP (RJ) caso exista no TXT, senao considera calculo padrao do Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if aItMXTOTIT[nPos,DF_FECP] == "1" //1=Sim
			MafisLoad("IT_VALFECP",aItMXTOTIT[nPos,DF_VALFECP],nItemAtu) //Atualiza referencia do Item (FECP)
			MafisLoad("LF_VALFECP",aItMXTOTIT[nPos,DF_VALFECP],nItemAtu) //Atualiza livro do Item (FECP)
		endif
		if aItMXTOTIT[nPos,DF_FECP_ST] == "1" //1=Sim
			MafisLoad("IT_VFECPST",aItMXTOTIT[nPos,DF_VFECPST],nItemAtu) //Atualiza referencia do Item (FECP-ST)
			MafisLoad("LF_VFECPST",aItMXTOTIT[nPos,DF_VFECPST],nItemAtu) //Atualiza livro do Item (FECP-ST)
		endif
		
		If ExistBlock("SPDFISTES")
			aTES := ExecBlock("SPDFISTES", .F., .F., {aTES})
		EndIf
		
		If aItMXTOTIT[nPos,DF_TEMICM] == "1" //1=Sim 
			If aItMXTOTIT[nPos,DF_CONSUMO] == "S" //Indica se item eh material de consumo (S=Sim)
				//Faz o calculo pra alimentar ICMS "Isento" e "Outros"
				If aItMXTOTIT[nPos,DF_LFICM] == "I" //I=Isento
					MafisLoad("LF_ISENICM",aItMXTOTIT[nPos,DF_REDBICM],nItemAtu)
					If Len(aTES) > 0
						If ASCAN(aTES,{|x| x[1] == aItMXTOTIT[nPos,DF_CODTES]}) > 0
							nValorRet :=  MaFisRet(nItemAtu,"LF_VALCONT")-MaFisRet(nItemAtu,"LF_ISENICM")
						Else
							nValorRet :=  MaFisRet(nItemAtu,"LF_VALCONT")-MaFisRet(nItemAtu,"LF_ICMSRET")-MaFisRet(nItemAtu,"LF_ISENICM")-MaFisRet(nItemAtu,"LF_VFECPST")
						EndIf 
					Else 
					 	nValorRet :=  MaFisRet(nItemAtu,"LF_VALCONT")-MaFisRet(nItemAtu,"LF_ICMSRET")-MaFisRet(nItemAtu,"LF_ISENICM")-MaFisRet(nItemAtu,"LF_VFECPST")
					EndIf
					nValor := nValorRet
					MafisLoad("LF_OUTRICM",nValor,nItemAtu)
				ElseIf aItMXTOTIT[nPos,DF_LFICM] == "O" //O=Outros
					MafisLoad("LF_OUTRICM",aItMXTOTIT[nPos,DF_REDBICM],nItemAtu)
					If Len(aTES) > 0
						If ASCAN(aTES,{|x| x[1] == aItMXTOTIT[nPos,DF_CODTES]}) > 0
							nValorRet :=  MaFisRet(nItemAtu,"LF_VALCONT")-MaFisRet(nItemAtu,"LF_OUTRICM")
						Else
							nValorRet :=  MaFisRet(nItemAtu,"LF_VALCONT")-MaFisRet(nItemAtu,"LF_ICMSRET")-MaFisRet(nItemAtu,"LF_OUTRICM")-MaFisRet(nItemAtu,"LF_VFECPST")
						EndIf 
					Else 
					 	nValorRet :=  MaFisRet(nItemAtu,"LF_VALCONT")-MaFisRet(nItemAtu,"LF_ICMSRET")-MaFisRet(nItemAtu,"LF_OUTRICM")-MaFisRet(nItemAtu,"LF_VFECPST")
					EndIf
					nValor := nValorRet
					MafisLoad("LF_ISENICM",nValor,nItemAtu)
				EndIf
			Else
				If aItMXTOTIT[nPos,DF_LFICM] == "I" //I=Isento
					MafisLoad("LF_ISENICM",aItMXTOTIT[nPos,DF_REDBICM],nItemAtu)
					MafisLoad("LF_OUTRICM",0,nItemAtu)
				ElseIf aItMXTOTIT[nPos,DF_LFICM] == "O" //O=Outros
					MafisLoad("LF_ISENICM",0,nItemAtu)
					MafisLoad("LF_OUTRICM",aItMXTOTIT[nPos,DF_REDBICM],nItemAtu)
				EndIf
			EndIf
		EndIf
		
		//Tratamento para gravação do valor informado no campo de Outros/Isentos ICMS conforme o valor passado.
		if !Empty(aItMXTOTIT[nPos,DF_LFOUTRICM] )
			if aItMXTOTIT[nPos,DF_LFICM] == "I" //I=Isento
					MafisLoad("LF_ISENICM",aItMXTOTIT[nPos,DF_LFOUTRICM],nItemAtu)
					MafisLoad("LF_OUTRICM",0,nItemAtu)
			elseif aItMXTOTIT[nPos,DF_LFICM] == "O" //O=Outros
					MafisLoad("LF_ISENICM",0,nItemAtu)
					MafisLoad("LF_OUTRICM",aItMXTOTIT[nPos,DF_LFOUTRICM],nItemAtu)
			endif
		endif	
	EndIf
	
	//Essa variavel "lMXTOTITIt" deve ficar aqui no final da funcao
	lMXTOTITIt := .T. //Atualiza variavel para permitir a executacao do Ponto de Entrada "MXTOTIT" na proxima vez que for chamado pelo fonte MATXFIS
EndIf

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³InsertVlCb³ Autor ³ Liber De Esteban      ³ Data ³ 08/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acerta valores das referencias da MATXFIS                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function InsertVlCb()

//Essa variavel "lMXTOTITCb" deve ficar aqui no inicio da funcao
lMXTOTITCb := .F. //Atualiza variavel para nao executar o Ponto de Entrada "MXTOTIT" novamente na proxima vez que for chamado pelo fonte MATXFIS

//Usa MAFISALT para executar o MaFisRateio
MaFisAlt("NF_FRETE" 	,aCbMXTOTIT[NF_FRETE]) 		//Valor de referencia TNF->VLRFRT
MaFisAlt("NF_SEGURO" 	,aCbMXTOTIT[NF_SEGURO]) 	//Valor de referencia TNF->VLRSEG
MaFisAlt("NF_DESPESA" 	,aCbMXTOTIT[NF_DESPESA]) 	//Valor de referencia TNF->VLRDESP
MaFisAlt("NF_DESCONTO" 	,aCbMXTOTIT[NF_DESCONTO]) 	//Valor de referencia TNF->VLRDESC

MaFisLoad("NF_VALMERC"  ,aCbMXTOTIT[NF_VALMERC]) 	//Valor de referencia TNF->VLRMERC
MaFisLoad("NF_TOTAL"   	,aCbMXTOTIT[NF_TOTAL]) 		//Valor de referencia TNF->VLRTOTAL

//Essa variavel "lMXTOTITCb" deve ficar aqui no final da funcao
lMXTOTITCb := .T.  //Atualiza variavel para permitir a executacao do Ponto de Entrada "MXTOTIT" na proxima vez que for chamado pelo fonte MATXFIS

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NFSCanc  ³ Autor ³ Liber De Esteban      ³ Data ³ 10/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cancelamento de NF saida via rotina padrao do SIGAFAT      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function NFSCanc(SF2RecDel,cEspecie,cNDocNF,cNFSerie,cCliCod,cCliLoja)

Local lExclui	 := .F.
Local aRegSD2	 := {}
Local aRegSE1	 := {}
Local aRegSE2	 := {}
Default cEspecie := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se pode cancelar										 ³
//³ Se for Cupom Fiscal, valida atraves da TsfCanDelCF.				 ³
//³ Se for NF, valida atraves da funcao padrao MaCanDelF2 do SIGAFAT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TsfCanDelCF(cEspecie,SF2RecDel,@aRegSD2) .or. MaCanDelF2("SF2",SF2RecDel,@aRegSD2,@aRegSE1,@aRegSE2)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Agroindustria  									               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("OGXUtlOrig") //Encontra a função
		If OGXUtlOrig() //Verifica se existe 
			If FindFunction("OGX165") //Encontra a função
				OGX165() // Executa a função
	   		EndIf
		EndIf
	EndIf


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pontos de Entrada 											   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Existblock("SF2520E")
		ExecBlock("SF2520E",.F.,.F.)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estorna o documento de saida                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SF2->(MaDelNFS(aRegSD2,aRegSE1,aRegSE2,.F.,.F.,.F.,.F.))
EndIf

SF2->(DbSetOrder(1))
lExclui := !(SF2->(DbSeek(xFilial("SF2")+cNDocNF+cNFSerie+cCliCod+cCliLoja)))

Return lExclui

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TsfCanDel ºAutor  ³Cesar A. Bianchi    º Data ³  22/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se pode excluir o Cupom Fiscal.                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³APENAS TSF.                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TsfCanDelCF(cEspecie,nSF2Rec,aRegSD2)
Local lRet := .F.
Local cQuery  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na SF2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SD2')
dbSelectArea("SF2")
MsGoto(nSF2Rec)

if alltrim(cEspecie) == "ECF" .or. alltrim(cEspecie) == "CF" 
	//Se tipo da nota eh ECF, entao coleta os itens da SD2
	cQuery := " SELECT SD2.R_E_C_N_O_ SD2RECNO FROM "
	cQuery += RetSqlName("SD2") + " SD2," 
	cQuery += RetSqlName("SF4") + " SF4 "
	cQuery += " WHERE SD2.D2_FILIAL = '" + xFilial("SD2") + "'"
	cQuery += "		AND SF4.F4_FILIAL = '"+ xFilial("SF4") + "'"
	cQuery += " 	AND SD2.D2_SERIE = '" + SF2->F2_SERIE  + "'"
	cQuery += " 	AND SD2.D2_DOC = '" + SF2->F2_DOC + "'"
	cQuery += "		AND SD2.D2_CLIENTE ='" + SF2->F2_CLIENTE + "'"
	cQuery += "		AND SD2.D2_LOJA = '" + SF2->F2_LOJA + "'"
	cQuery += "		AND SD2.D2_TIPO = '" + SF2->F2_TIPO + "'"
	cQuery += "  	AND SD2.D_E_L_E_T_= ' ' "
	cQuery += " 	AND SF4.F4_CODIGO = SD2.D2_TES "
	cQuery += "		AND SF4.D_E_L_E_T_= ' '"
	cQuery += "ORDER BY " + SqlOrder(SD2->(IndexKey()))
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"_QRYSD2",.T.,.T.)
	While _QRYSD2->(!Eof())
		aadd(aRegSD2,_QRYSD2->SD2RECNO)
    	_QRYSD2->(dbSkip())
    	lRet := .T.
	EndDo
	_QRYSD2->(dbCloseArea())
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFIncC111³ Autor ³ Alberto Deviciente    ³ Data ³05/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetiva a inclusao dos registros C111 na tabela do Protheus³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFIncC111()
Local cTipMov := ""
Local cNumDoc := ""
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cNumProc:= ""
Local cICBrco := Space(TamSX3("CDT_IFCOMP")[1])


TC111->(dbGoTop())
While TC111->(!EOF())
	
	If TNF->(DBSeek(TC111->C111NFID))
		
		cNumProc:= PADR(TC111->NUMPROC,10)
		cTipMov := TNF->TPOPER
		cNumDoc := TNF->NUMERO
		cSerie  := TNF->SERIE
		cCliFor := TNF->CLIFOR
		cLoja   := TNF->LOJA

		If !CDG->(dbSeek(xFilial("CDG")+cTipMov+cNumDoc+cSerie+cCliFor+cLoja+cNumProc+TC111->INDORI))
			RecLock("CDG", .T.)
			CDG->CDG_FILIAL		:= xFilial("CDG")
			CDG->CDG_TPMOV		:= cTipMov
			CDG->CDG_DOC		:= cNumDoc
			CDG->CDG_SERIE		:= cSerie
			CDG->CDG_CLIFOR		:= cCliFor
			CDG->CDG_LOJA		:= cLoja
			CDG->CDG_IFCOMP		:= TC111->CODCOMPL
			CDG->CDG_PROCES		:= cNumProc
			CDG->CDG_TPPROC		:= TC111->INDORI
			MsUnLock()
			
			If !CCF->(dbSeek(xFilial("CCF")+cNumProc+TC111->INDORI))
				RecLock("CCF", .T.)
				CCF->CCF_FILIAL	:= xFilial("CCF")
				CCF->CCF_TIPO	:= TC111->INDORI
				CCF->CCF_NUMERO	:= cNumProc
				MsUnLock()
			EndIf
			
			If !Empty(TC111->CODCOMPTXT) .And. !CCE->(dbSeek (xFilial("CCE")+PADR(TC111->CODCOMPTXT,6)))
				RecLock("CCE", .T.)
				CCE->CCE_FILIAL	:= xFilial("CCE")
				CCE->CCE_COD	:= TC111->CODCOMPTXT
				CCE->CCE_DESCR	:= TC111->CODTEXTTXT
				MsUnLock()
			EndIf
			
			If !CDT->(dbSeek(xFilial("CDT")+cTipMov+cNumDoc+cSerie+cCliFor+cLoja+TC111->CODCOMPL)) .And.;
				!CDT->(dbSeek(xFilial("CDT")+cTipMov+cNumDoc+cSerie+cCliFor+cLoja+cICBrco))
				RecLock("CDT", .T.)
				CDT->CDT_FILIAL		:= xFilial("CDT")
				CDT->CDT_TPMOV		:= cTipMov
				CDT->CDT_DOC		:= cNumDoc
				CDT->CDT_SERIE		:= cSerie
				CDT->CDT_CLIFOR		:= cCliFor
				CDT->CDT_LOJA		:= cLoja
				CDT->CDT_IFCOMP		:= TC111->CODCOMPL
				CDT->(MsUnLock())
			Else
				If empty(CDT->CDT_IFCOMP)
					RecLock("CDT", .F.)
					CDT->CDT_IFCOMP	:= TC111->CODCOMPL
					CDT->(MsUnLock())
				EndIf
			EndIf
			
		EndIf
		
	EndIf
	
	TC111->(dbSkip())
End

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFIncC112³ Autor ³ Alberto Deviciente    ³ Data ³04/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetiva a inclusao dos registros C112 na tabela do Protheus³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFIncC112()
Local cTipMov := ""
Local cNumDoc := ""
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cICBrco := Space(TamSX3("CDT_IFCOMP")[1])

SF6->(dbSetOrder(1)) //F6_FILIAL+F6_EST+F6_NUMERO

TC112->(dbGoTop())
While TC112->(!EOF())
	
	If TNF->(DBSeek(TC112->C112NFID))
		
		cTipMov := TNF->TPOPER
		cNumDoc := TNF->NUMERO
		cSerie  := TNF->SERIE
		cCliFor := TNF->CLIFOR
		cLoja   := TNF->LOJA
	
		If !CDC->(dbSeek(xFilial("CDC")+cTipMov+cNumDoc+cSerie+cCliFor+cLoja+PADR(TC112->NUMGUIA,12)+TC112->UF))
			RecLock("CDC", .T.)
			CDC->CDC_FILIAL		:= xFilial("CDC")
			CDC->CDC_TPMOV		:= cTipMov
			CDC->CDC_DOC		:= cNumDoc
			CDC->CDC_SERIE		:= cSerie
			CDC->CDC_CLIFOR		:= cCliFor
			CDC->CDC_LOJA		:= cLoja
			CDC->CDC_IFCOMP		:= TC112->CODCOMPL
			CDC->CDC_GUIA		:= TC112->NUMGUIA
			CDC->CDC_UF			:= TC112->UF
			CDC->(MsUnLock())
			
			If !SF6->(dbSeek(xFilial("SF6")+TC112->UF+PADR(TC112->NUMGUIA,12)))
				RecLock("SF6", .T.)
				SF6->F6_FILIAL		:= xFilial("SF6")
				SF6->F6_NUMERO		:= TC112->NUMGUIA
				SF6->F6_EST			:= TC112->UF
				SF6->F6_VALOR		:= TC112->VALOR
				SF6->F6_INSC		:= TC112->IE
				SF6->F6_DTARREC		:= TC112->DTARREC
				SF6->F6_DTVENC		:= TC112->DTVENC
				SF6->F6_MESREF		:= Month(TC112->DTARREC)
				SF6->F6_ANOREF		:= Year(TC112->DTARREC)
				SF6->F6_BANCO		:= TC112->BANCO
				SF6->F6_AGENCIA		:= TC112->AGENCIA
				SF6->F6_AUTENT 	 	:= TC112->AUTENT
				SF6->F6_NUMCONV 	:= TC112->NUMCONV
				SF6->F6_DTPAGTO 		:= TC112->DTPAGTO
				SF6->F6_TIPOIMP 		:=TC112->TIPOIMP	
				SF6->(MsUnLock())
			EndIf
			
			If !Empty(TC112->CODCOMPTXT) .And. !CCE->(dbSeek (xFilial("CCE")+PADR(TC112->CODCOMPTXT,6)))
				RecLock("CCE", .T.)
				CCE->CCE_FILIAL	:= xFilial("CCE")
				CCE->CCE_COD	:= TC112->CODCOMPTXT
				CCE->CCE_DESCR	:= TC112->CODTEXTTXT
				CCE->(MsUnLock())
			EndIf
			
			If !CDT->(dbSeek(xFilial("CDT")+cTipMov+cNumDoc+cSerie+cCliFor+cLoja+TC112->CODCOMPL)) .And.;
				!CDT->(dbSeek(xFilial("CDT")+cTipMov+cNumDoc+cSerie+cCliFor+cLoja+cICBrco))
				RecLock("CDT", .T.)
				CDT->CDT_FILIAL		:= xFilial("CDT")
				CDT->CDT_TPMOV		:= cTipMov
				CDT->CDT_DOC		:= cNumDoc
				CDT->CDT_SERIE		:= cSerie
				CDT->CDT_CLIFOR		:= cCliFor
				CDT->CDT_LOJA		:= cLoja
				CDT->CDT_IFCOMP		:= TC112->CODCOMPL
				CDT->(MsUnLock())
			Else
				If empty(CDT->CDT_IFCOMP)
					RecLock("CDT", .F.)
					CDT->CDT_IFCOMP	:= TC112->CODCOMPL
					CDT->(MsUnLock())
				EndIf
			EndIf
			
		EndIf
	
	EndIf
	
	TC112->(dbSkip())
End

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFIncC113³ Autor ³ Alberto Deviciente    ³ Data ³04/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetiva a inclusao dos registros C113 na tabela do Protheus³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFIncC113() 
Local cTipMov := ""
Local cNumDoc := ""
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cICBrco := Space(TamSX3("CDT_IFCOMP")[1])

TC113->(dbGoTop())
While TC113->(!EOF())
	
	If TNF->(DBSeek(TC113->C113NFID))
		
		cTipMov := TNF->TPOPER
		cNumDoc := TNF->NUMERO
		cSerie  := TNF->SERIE
		cCliFor := TNF->CLIFOR
		cLoja   := TNF->LOJA
	
		If !CDD->(dbSeek(xFilial("CDD")+cTipMov+cNumDoc+cSerie+cCliFor+cLoja+PADR(TC113->DOCREF,nTamDoc)+PADR(TC113->SERREF,3)+TC113->CLIFORREF+TC113->LOJAREF))
			RecLock("CDD", .T.)
			CDD->CDD_FILIAL		:= xFilial("CDD")
			CDD->CDD_TPMOV		:= cTipMov
			CDD->CDD_DOC		:= cNumDoc
			CDD->CDD_SERIE		:= cSerie
			CDD->CDD_CLIFOR		:= cCliFor
			CDD->CDD_LOJA		:= cLoja
			CDD->CDD_IFCOMP		:= TC113->CODCOMPL
			CDD->CDD_DOCREF		:= TC113->DOCREF
			CDD->CDD_SERREF		:= TC113->SERREF
			CDD->CDD_PARREF		:= TC113->CLIFORREF
			CDD->CDD_LOJREF		:= TC113->LOJAREF
			CDD->CDD_CHVNFE		:= TC113->CHVNFE
			MsUnLock()
			
			If !Empty(TC113->CODCOMPTXT) .And. !CCE->(dbSeek (xFilial("CCE")+PADR(TC113->CODCOMPTXT,6)))
				RecLock("CCE", .T.)
				CCE->CCE_FILIAL	:= xFilial("CCE")
				CCE->CCE_COD	:= TC113->CODCOMPTXT
				CCE->CCE_DESCR	:= TC113->CODTEXTTXT
				MsUnLock()
			EndIf
			
			If !CDT->(dbSeek(xFilial("CDT")+cTipMov+cNumDoc+cSerie+cCliFor+cLoja+TC113->CODCOMPL)) .And.;
				!CDT->(dbSeek(xFilial("CDT")+cTipMov+cNumDoc+cSerie+cCliFor+cLoja+cICBrco))
				RecLock("CDT", .T.)
				CDT->CDT_FILIAL		:= xFilial("CDT")
				CDT->CDT_TPMOV		:= cTipMov
				CDT->CDT_DOC		:= cNumDoc
				CDT->CDT_SERIE		:= cSerie
				CDT->CDT_CLIFOR		:= cCliFor
				CDT->CDT_LOJA		:= cLoja
				CDT->CDT_IFCOMP		:= TC113->CODCOMPL
				CDT->(MsUnLock())
			Else
				If empty(CDT->CDT_IFCOMP)
					RecLock("CDT", .F.)
					CDT->CDT_IFCOMP	:= TC113->CODCOMPL
					CDT->(MsUnLock())
				EndIf
			EndIf
			
		EndIf
	
	EndIf
	
	TC113->(dbSkip())
End

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFIncC114³ Autor ³ Alberto Deviciente    ³ Data ³04/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetiva a inclusao dos registros C114 na tabela do Protheus³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFIncC114()
Local cTipMov := ""
Local cNumDoc := ""
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cICBrco := Space(TamSX3("CDT_IFCOMP")[1])

TC114->(dbGoTop())
While TC114->(!EOF())
	
	If TNF->(DBSeek(TC114->C114NFID))
		
		cTipMov := TNF->TPOPER
		cNumDoc := TNF->NUMERO
		cSerie  := TNF->SERIE
		cCliFor := TNF->CLIFOR
		cLoja   := TNF->LOJA
		
		SF2->( DbSetOrder( 1 ) )
		If SF2->(DbSeek(xFilial("SF2")+TC114->DOCREF+TC114->SERREF))
			If alltrim(SF2->F2_ESPECIE) == "CF" .or. alltrim(SF2->F2_ESPECIE) == "ECF" .or. alltrim(SF2->F2_ESPECIE) == "SATCE" 
				
				If !CDE->(dbSeek(xFilial("CDE")+cTipMov+cNumDoc+cSerie+cCliFor+cLoja+PADR(TC114->DOCREF,nTamDoc)+PADR(TC114->SERREF,3)+TC114->CLIFORREF+TC114->LOJAREF))
					RecLock("CDE", .T.)
					CDE->CDE_FILIAL		:= xFilial("CDE")
					CDE->CDE_TPMOV		:= cTipMov
					CDE->CDE_DOC		:= cNumDoc
					CDE->CDE_SERIE		:= cSerie
					CDE->CDE_CLIFOR		:= cCliFor
					CDE->CDE_LOJA		:= cLoja
					CDE->CDE_IFCOMP		:= TC114->CODCOMPL
					CDE->CDE_CPREF		:= TC114->DOCREF
					CDE->CDE_SERREF		:= TC114->SERREF
					CDE->CDE_PARREF		:= TC114->CLIFORREF
					CDE->CDE_LOJREF		:= TC114->LOJAREF
					CDE->CDE_ECFFAB		:= TC114->ECFFAB
					CDE->CDE_ECFCX		:= TC114->ECFCXA
					MsUnLock()
					
					If !Empty(TC114->CODCOMPTXT) .And. !CCE->(dbSeek (xFilial("CCE")+PADR(TC114->CODCOMPTXT,6)))
						RecLock("CCE", .T.)
						CCE->CCE_FILIAL	:= xFilial("CCE")
						CCE->CCE_COD	:= TC114->CODCOMPTXT
						CCE->CCE_DESCR	:= TC114->CODTEXTTXT
						MsUnLock()
					EndIf
					
					If !CDT->(dbSeek(xFilial("CDT")+cTipMov+cNumDoc+cSerie+cCliFor+cLoja+TC114->CODCOMPL)) .And.;
						!CDT->(dbSeek(xFilial("CDT")+cTipMov+cNumDoc+cSerie+cCliFor+cLoja+cICBrco))
						RecLock("CDT", .T.)
						CDT->CDT_FILIAL		:= xFilial("CDT")
						CDT->CDT_TPMOV		:= cTipMov
						CDT->CDT_DOC		:= cNumDoc
						CDT->CDT_SERIE		:= cSerie
						CDT->CDT_CLIFOR		:= cCliFor
						CDT->CDT_LOJA		:= cLoja
						CDT->CDT_IFCOMP		:= TC114->CODCOMPL
						CDT->(MsUnLock())
					Else
						If empty(CDT->CDT_IFCOMP)
							RecLock("CDT", .F.)
							CDT->CDT_IFCOMP	:= TC114->CODCOMPL
							CDT->(MsUnLock())
						EndIf
					EndIf
					
				EndIf
				
				//Atualiza SF2
				if SF2->(DbSeek(xFilial("SF2")+TNF->NUMERO+TNF->SERIE+TNF->CLIFOR+TNF->LOJA))				
					RecLock("SF2", .F.)
					SF2->F2_NFCUPOM := TC114->SERREF+TC114->DOCREF
					SF2->(MsUnLock())
				endif
			Else
				AADD(aLogSPED,"O Documento/Serie "+TC114->DOCREF+"/"+TC114->SERREF+" referenciado na NF "+alltrim(TNF->NFID)+" não é um Cupom Fiscal")
			EndIf
		Else
			AADD(aLogSPED,"Cupom/Serie "+TC114->DOCREF+"/"+TC114->SERREF+" referenciado na NF "+alltrim(TNF->NFID)+" não foi encontrado na tabela SF2")
		EndIf
	
	EndIf
	
	TC114->(dbSkip())
End

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFIncC115³ Autor ³ Alberto Deviciente    ³ Data ³04/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetiva a inclusao dos registros C115 na tabela do Protheus³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFIncC115()
Local cTipMov := ""
Local cNumDoc := ""
Local cSerie  := ""
Local cCliFor := ""
Local cLoja   := ""
Local cICBrco := Space(TamSX3("CDT_IFCOMP")[1])

TC115->(dbGoTop())
While TC115->(!EOF())
	
	If TNF->(DBSeek(TC115->C115NFID))
		
		cTipMov := TNF->TPOPER
		cNumDoc := TNF->NUMERO
		cSerie  := TNF->SERIE
		cCliFor := TNF->CLIFOR
		cLoja   := TNF->LOJA
		
		If !CDF->(dbSeek(xFilial("CDF")+cTipMov+cNumDoc+cSerie+cCliFor+cLoja+TC115->CLIFORENT+TC115->LOJAENT))
			RecLock("CDF", .T.)
			CDF->CDF_FILIAL		:= xFilial("CDF")
			CDF->CDF_TPMOV		:= cTipMov
			CDF->CDF_DOC		:= cNumDoc
			CDF->CDF_SERIE		:= cSerie
			CDF->CDF_CLIFOR		:= cCliFor
			CDF->CDF_LOJA		:= cLoja
			CDF->CDF_IFCOMP		:= TC115->CODCOMPL
			CDF->CDF_TPTRAN		:= TC115->TIPTRANSP
			CDF->CDF_COLETA		:= TC115->CLIFORCOL
			CDF->CDF_LOJCOL		:= TC115->LOJACOL
			CDF->CDF_ENTREG		:= TC115->CLIFORENT
			CDF->CDF_LOJENT		:= TC115->LOJAENT
			MsUnLock()
			
			If !Empty(TC115->CODCOMPTXT) .And. !CCE->(dbSeek (xFilial("CCE")+PADR(TC115->CODCOMPTXT,6)))
				RecLock("CCE", .T.)
				CCE->CCE_FILIAL	:= xFilial("CCE")
				CCE->CCE_COD	:= TC115->CODCOMPTXT
				CCE->CCE_DESCR	:= TC115->CODTEXTTXT
				MsUnLock()
			EndIf
			
			If !CDT->(dbSeek(xFilial("CDT")+cTipMov+cNumDoc+cSerie+cCliFor+cLoja+TC115->CODCOMPL)) .And.;
				!CDT->(dbSeek(xFilial("CDT")+cTipMov+cNumDoc+cSerie+cCliFor+cLoja+cICBrco))
				RecLock("CDT", .T.)
				CDT->CDT_FILIAL		:= xFilial("CDT")
				CDT->CDT_TPMOV		:= cTipMov
				CDT->CDT_DOC		:= cNumDoc
				CDT->CDT_SERIE		:= cSerie
				CDT->CDT_CLIFOR		:= cCliFor
				CDT->CDT_LOJA		:= cLoja
				CDT->CDT_IFCOMP		:= TC115->CODCOMPL
				CDT->(MsUnLock())
			Else
				If empty(CDT->CDT_IFCOMP)
					RecLock("CDT", .F.)
					CDT->CDT_IFCOMP	:= TC115->CODCOMPL
					CDT->(MsUnLock())
				EndIf
			EndIf
			
		EndIf
	
	EndIf
	
	TC115->(dbSkip())
End

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFNFCompl³ Autor ³ Alberto Deviciente    ³ Data ³05/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava complementos da NF.                                  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFNFCompl()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui registros PROCESSO REFERENCIADO referente ao registro C111        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TSFIncC111()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui registros de Documentos de Arrecadacao referente ao registro C112 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TSFIncC112()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui registros de DOCUMENTO FISCAL REFERENCIADO referente ao registro C113 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TSFIncC113()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui registros de CUPOM FISCAL REFERENCIADO referente ao registro C114     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TSFIncC114()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui registros de LOCAL DE COLETA / ENTREGA referente ao registro C115     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TSFIncC115()

Return
       
//-----------------------------------------------------------------------
/*/{Protheus.doc} RegG110
Tabela de Manutencao de credito de ICMS DO ATIVO PERMANENTE - CIAP
- Leitura do Registro G110

@author Simone dos Santos de Oliveira
@since 04.07.2011
@version 1.0 

@obs   		
/*/
//-----------------------------------------------------------------------
Function PTRegG110()

Local dDtEntNe:= SPConvDate(aReg[8],8)
Local dDtEmiNe:= SPConvDate(aReg[9],9)
Local dDtEmiNS:= SPConvDate(aReg[20],20)
Local cRotina := "MATA905"

dbSelectArea('SF9')
SF9->(dbSetOrder(1))
                      
If !SF9->(dbSeek (xFilial('SF9')+PADR(aReg[3],6)))
	RecLock("SF9", .T.)
	SF9->F9_FILIAL		:= xFilial('SF9')
	SF9->F9_CODIGO  	:= aReg[3]
	SF9->F9_DESCRI		:= aReg[4]			//0300.DESCR_ITEM  - Descricao do item
	SF9->F9_VIDUTIL		:= Val(aReg[5])		//0305.VIDA_UTIL 
	SF9->F9_FUNCIT		:= aReg[6]			//0305.FUNC - Funcao do Bem
	SF9->F9_QTDPARC		:= Val(aReg[7])    //0300.NR_PARC
	SF9->F9_DTENTNE		:= dDtEntNe
	SF9->F9_DTEMINE		:= dDtEmiNe
	SF9->F9_FORNECE 	:= aReg[10]
	SF9->F9_LOJAFOR		:= aReg[11]
	SF9->F9_DOCNFE		:= aReg[12]
	SF9->F9_SERNFE		:= aReg[13]	
	SF9->F9_ITEMNFE		:= aReg[14]
	SF9->F9_PROPRIO		:= aReg[15]
	SF9->F9_CLIENTE		:= aReg[16]
	SF9->F9_LOJACLI		:= aReg[17]
	SF9->F9_DOCNFS		:= aReg[18]
	SF9->F9_SERNFS		:= aReg[19]
	SF9->F9_DTEMINS		:= dDtEmiNS
	SF9->F9_ITEMNFS		:= aReg[21]
	SF9->F9_VALICMS		:= Val(aReg[22])
	SF9->F9_SLDPARC		:= Val(aReg[23])
	SF9->F9_ROTINA		:= cRotina
	MsUnLock()
	AADD(aLogSPED,{nLinha,cReg,0,"Ativo Permanente "+Alltrim(aReg[3])+" sincronizado com sucesso"})
Else
	AADD(aLogSPED,"Código do Ativo "+SF9->F9_CODIGO+" já existente!")
		
EndIf

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegH010  ³ Autor ³ Alberto Deviciente    ³ Data ³05/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³         INVENTARIO                                         ³±±
±±³          ³- Leitura do Registro H010                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PTRegH010()

If aReg[9] == "0" //Em Poder Proprio
	//Armazena no Array para efetuar a gravacao posteriormente
	aAdd(aTSFRgH010,{nLinha,cReg,0,aReg})
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFGridAMB³ Autor ³ Alberto Deviciente    ³ Data ³27/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Preparacao de ambiente do GRID.                ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TSFGridAMB(aParms)
Local cEmp := aParms[1]
Local cFil := aParms[2]

RPCSetType(3) //Nao utilizar licenca
PREPARE ENVIRONMENT EMPRESA cEmp FILIAL cFil MODULO "FIS"

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TSFGRIDErrºAutor  ³Alberto Deviciente  º Data ³ 03/Mai/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Emite no console os detalhes do Erro ocorrido no GRID.      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFGRIDErr(oGrid)

// Houve algum erro no processamento do Grid. Verifica os arrays de propriedades
If !empty(oGrid:aErrorProc)
	// Houve um ou mais erros fatais que abortaram o processo
	// [1] : Numero sequencial da instrucao enviada que nao foi processada
	// [2] : Parametro enviado para processamento
	// [3] : Identificacao do Agente onde ocorreu o erro
	// [4] : Detalhes da ocorrencia de erro
   //	varinfo('ERR',oGrid:aErrorProc)
Endif

If !empty(oGrid:aSendProc)
	// retorna lista de chamadas que foram enviadas e nao foram executadas
	// [1] Numero sequencial da instrucao
	// [2] Parametro de envio
	// [3] Identificacao do Agente que recebeu a requisicao 
   //	varinfo('PND',oGrid:aSendProc)
Endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TSFDirLog ºAutor  ³Alberto Deviciente  º Data ³ 28/Abr/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria diretorio onde serao armazenados os Logs temporarios   º±±
±±º          ³de processamento do TSF.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFDirLog(lCriaDir,cFileLog)
Local lRet 		:= .T.
Local nInd 		:= 0
Local nX      	:= 0
Local aDirs 	:= {}
Local cDiretorio:= ""
Local aFiles   	:= {}

aAdd(aDirs, cDirLogCli) 	//Diretorio de LOG de Clientes
aAdd(aDirs, cDirLogFor) 	//Diretorio de LOG de Fornecedores
aAdd(aDirs, cDirLogTrp) 	//Diretorio de LOG de Transportadoras
aAdd(aDirs, cDirLogCtb) 	//Diretorio de LOG de Contabilistas
aAdd(aDirs, cDirLogPrd) 	//Diretorio de LOG de Produtos
aAdd(aDirs, cDirLogNF) 		//Diretorio de LOG de Notas Fiscais

cDirTMPPrc  := SubStr(cFileLog,1,len(cFileLog)-len("_LOADPRT.log"))+"\" //Nome do diretorio que serao criados os arquivos de log temporario do arquivo TXT em execucao
cDirTMPPrc  := cDirArqTemp + cDirTMPPrc //Sub-diretorio (diretorio com o mesmo nome do arquivo TXT em processamento)

if lIsDir( cDirArqTemp ) //Verifica a existencia do Diretorio padrao principal de geracao dos arquivos de LOG temporario
	
	if lIsDir( cDirTMPPrc )
		
		//Apaga todos os arquivos dos Diretorios temporarios
		for nInd:=1 to len(aDirs)
			cDiretorio	:= cDirTMPPrc + aDirs[nInd]
			
			if lIsDir( cDiretorio )
				aFiles := {}
				aFiles := Directory(cDiretorio+"*.##R")
				for nX:=1 to len(aFiles)
					if FERASE(cDiretorio+aFiles[nX][1])  == -1
						UserException("Ocorreu erro ao tentar apagar o arquivo: "+cDiretorio+aFiles[nX][1])
					endif
				next nX
				
				//Apaga o Sub-Diretorio onde ficam os arquivos de LOG temporarios
				if !DirRemove( cDiretorio ) //Remove o Sub-diretorio
					UserException("Ocorreu erro ao tentar remover o diretorio: "+cDiretorio+c_Enter+"Verifique se existe algum conteúdo dentro deste diretório.")
				endif
			endif
					
		next nInd
		
		//Apaga o Sub-Diretorio Principal, cujo nome eh o mesmo do arquivo TXT em processamento
		if !DirRemove( alltrim(cDirTMPPrc) ) //Remove o Sub-diretorio onde ficam os diretorio finais dos arquivos de log temporario do arquivo TXT em execucao
			UserException("Ocorreu erro ao tentar remover o diretorio: "+cDirTMPPrc+c_Enter+"Verifique se existe algum conteúdo dentro deste diretório.")
		endif
	
	endif
	
endif

if lCriaDir //Cria os Diretorios

	//Cria o diretorio principal onde sera criado o sub-diretorio com o mesmo nome do arquivo TXT em processamento
	if !lIsDir( alltrim(cDirArqTemp) )
		if MakeDir( cDirArqTemp ) <> 0 //Se ocorreu erro ao tentar criar o diretorio
			UserException("Ocorreu erro ao tentar criar o diretorio: "+cDirArqTemp)
		endif
	endif
	
	//Cria o Sub-diretorio principal onde serao criados os sub-diretorios com o nome de cada processo 
	//onde serao gravados temporariamente os LOGs de processamento para cada processo
	if !lIsDir(alltrim(cDirTMPPrc) )
		if MakeDir(alltrim(cDirTMPPrc) ) <> 0 //Se ocorreu erro ao tentar criar o diretorio
			UserException("Ocorreu erro ao tentar criar o diretorio: "+cDirTMPPrc)
		endif
	endif
	
	//Cria os sub-diretorios para cada processo onde serao gravados os LOGs temporarios
	for nInd:=1 to len(aDirs)
		cDiretorio	:= cDirTMPPrc + aDirs[nInd]
		
		if !lIsDir( cDiretorio )
			if MakeDir( cDiretorio ) <> 0 //Aborta, caso ocorreu erro ao tentar criar o diretorio
				UserException("Ocorreu erro ao tentar criar o diretorio: "+cDiretorio)
			endif
		endif
	next nInd
	
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TSFGrvLog ºAutor  ³Alberto Deviciente  º Data ³ 28/Abr/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava arquivo de Log Temporario.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TSFGrvLog(cArquivo, cTexto, nHdl)
FSeek(nHdl,0,FS_END)
FWrite(nHdl, cTexto)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TSFCopyArqºAutor  ³Alberto Deviciente  º Data ³ 29/Abr/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Copia o conteudo dos arquivos temporarios para dentro do    º±±
±±º          ³arquivo de LOG principal.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TSFCopyArq(cDirPadrao)
Local aArqs   	:= {}
Local nLenArqs  := 0
Local nHndl1    := 0
Local nHndl2    := 0
Local cAqv  	:= ""
Local nTamArq  	:= 0
Local cTextArq  := ""
Local nX   		:= 0
Local lExit 	:= .F.

//Copia informacoes dos Arquivos processados em lotes para o arquivo de LOG principal
while !lExit
	aArqs := Directory(cDirPadrao+"*.##R")
	nLenArqs := len(aArqs)
	lExit := nLenArqs == 0 
	for nX:=1 to nLenArqs
		
		cAqv := cDirPadrao+aArqs[nX][1]
		
		// Abre o arquivo
		nHndl1 := FOpen(cAqv, FO_READ)
		
		if nHndl1 == -1
			UserException("Ocorreu erro ao tentar abrir o arquivo ("+cAqv+") para realizar sua cópia.")
		endif
		
		// Retorna o tamanho do arquivo em bytes
		nTamArq := aArqs[nX][2]
		
		// Le arquivo completo (ate o ultimo byte)
		FRead( nHndl1, @cTextArq, nTamArq )
		
		// Grava todo o conteudo do arquivo de LOG temporario para o LOG Principal
		if ( nHndl2 := FOpen(cDirProces+cLogProces, FO_READWRITE) ) == -1
			UserException("Ocorreu erro ao tentar abrir o arquivo de LOG Principal: "+cDirProces+cLogProces)
		else
			FSeek(nHndl2,0,FS_END)
			FWrite(nHndl2, cTextArq)
			FClose(nHndl2)
		endif
		
		// Fecha o arquivo de LOG temporario
		FClose(nHndl1)
		
		//Apaga o Arquivo de LOG temporario
		if FERASE(cAqv) == -1
			UserException("Ocorreu erro ao tentar apagar o arquivo: "+cAqv)
		endif
	next nX
	
	//Aguarda por alguns segundos e verifica novamente se ainda restou algum arquivo no diretorio,
	//isso porque a Thread do GridAgent pode nao ter finalizado no exato momento do "Terminate"
	if lGrid
		if lExit
			Exit
		endif
		Sleep(3000) //Aguarda 3 segundos 
	else
		lExit := .T.
	endif
end

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFCliente³ Autor ³ Alberto Deviciente    ³ Data ³27/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa a gravacao de Clientes (SA1).                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFCliente(cEmp,cFil)
Local nLenCli   := len(aTSFClient)
Local nPosCdCli := 0
Local nPosLoja  := 0
Local nInd      := 0
Local cDirPadCli:= cDirTMPPrc + cDirLogCli


//Variaveis do GRID
Local lGridOk := .F.
Local oGrid
Local aParStart := {cEmp,cFil}
Local cFnStart 	:= "TSFGridAMB" //Nome da funcao de 'Preparacao de Ambiente' para execucao em GRID
Local cFnExec 	:= "TSFGrvCli"  //Nome da funcao de 'Processamento' para execucao em GRID
Local nCountReg := 0
Local nRegLote  := 0
Local aCall 	:= {}

if nLenCli > 0
	nPosCdCli := Ascan(aTSFClient[1,POSARRAY],{|x| AllTrim(x[1]) == "A1_COD"})
	nPosLoja  := Ascan(aTSFClient[1,POSARRAY],{|x| AllTrim(x[1]) == "A1_LOJA"})
	
	if lGrid //Processamento em Grid
		// Cria o objeto client de interface com o Grid
		oGrid := GridClient():New()
		
		lGridOk := oGrid:Prepare(cFnStart,aParStart,cFnExec)
		
		If !lGridOk
			// Caso o Grid nao tenha sido preparado com sucesso, recupera
			// os detalhes e mensagem de erro atraves do metodo GetError()
			UserException("Erro GRID: Falha de Preparacao:" + c_Enter + oGrid:GetError())
		Endif
		
		//Processa a gravacao em GRID por Lote 
		for nInd:=1 to nLenCli
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Itens a Processar no GRID							       	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nCountReg++
			
			If nCountReg > nQtdLtGrid
			
				nRegLote++
				
				// Envio de dados para processamento no GRID
				lGridOk := oGrid:Execute({cEmp,cFil,cDirPadCli,nRegLote,aCall,POSARRAY,nPosCdCli,nPosLoja})
				If !lGridOk
					//Emite o erro ocorrido na execucao do GRID
					TSFGRIDErr(oGrid)
					
					UserException("Erro GRID: Falha de Execucao:" + c_Enter + oGrid:GetError())
				Endif
			
				
				nCountReg := 1
				aCall := {}
			EndIf
			
			Aadd(aCall, aTSFClient[nInd] )
			
		next nInd
		
		//Processa registros, caso tenha sobrado algum no Array aCall
		if len(aCall) > 0
			nRegLote++
			// Envio de dados para processamento no GRID
			lGridOk := oGrid:Execute({cEmp,cFil,cDirPadCli,nRegLote,aCall,POSARRAY,nPosCdCli,nPosLoja})
			
			If !lGridOk
				//Emite o erro ocorrido na execucao do GRID
				TSFGRIDErr(oGrid)
				
				UserException("Erro GRID: Falha de Execucao:" + c_Enter + oGrid:GetError())
			Endif
		endif
		
		// Finaliza o Grid.
		lGridOk := oGrid:Terminate()
		
		If !lGridOk
			//Emite o erro ocorrido na Finalizacao do GRID
			TSFGRIDErr(oGrid)
			
			UserException("GRID: Falha de Finalizacao:" + c_Enter + oGrid:GetError())
			
		Endif


		// Copia todo o conteudo dos arquivos de LOG temporario para o LOG Principal
		TSFCopyArq(cDirPadCli)
		
	else
		//Processa a gravacao de todos os Clientes
		TSFGrvCli({cEmp,cFil,cDirPadCli,0,aTSFClient,POSARRAY,nPosCdCli,nPosLoja})
		
		// Copia todo o conteudo dos arquivos de LOG temporario para o LOG Principal
		TSFCopyArq(cDirPadCli)
	endif
	
endif

aTSFClient  := {} //Reinicializa Array de Clientes

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFGrvCli ³ Autor ³ Alberto Deviciente    ³ Data ³27/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetiva a gravacao de Clientes (SA1).                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TSFGrvCli(aParams)
Local cEmpr 	:= aParams[1] //Empresa
Local cFili 	:= aParams[2] //Filial
Local cDirLog 	:= aParams[3] //Diretorio para gravacao de LOG
Local nRegLtGrid:= aParams[4] //Numero de Lote do GRID
Local aClients 	:= aParams[5] //Array de Clientes
Local nPosACli  := aParams[6] //Posicao do Array com os dados dos clientes
Local nPosCdCli := aParams[7] //Posicao do Codigo do cliente no Array
Local nPosLoja  := aParams[8] //Posicao da Loja do cliente no Array
Local nLenCli   := len(aClients)
Local cArqv 	:= cDirLog + "Clientes_"+cEmpr+cFili+"_Lote_"+alltrim(str(nRegLtGrid))+".##R"
Local nHdl      := 0
Local cTextLog  := ""
Local nLinTXT   := 0
Local cRegTXT   := ""
Local cCli 		:= ""
Local cLJCli 	:= ""
Local nInd 		:= 0
Local lInclui	:= .T.
Local c_Enter 	:= CHR(13)+CHR(10)
Local cErroAuto := ""

Private lMsErroAuto := .F.

Conout("Iniciando gravacao de Clientes: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)
dbSelectArea("SA1")

//Cria o arquivo
nHdl := FCreate(cArqv)
if nHdl < 0
	UserException("Ocorreu erro ao tentar criar o arquivo: "+cArqv)
endif

for nInd:=1 to nLenCli
	
	nLinTXT := aClients[nInd,1]
	cRegTXT := aClients[nInd,2]
	cCli 	:= aClients[nInd,nPosACli][nPosCdCli][2]
	cLJCli 	:= aClients[nInd,nPosACli][nPosLoja][2]
	
	lInclui := !SA1->(DbSeek(xFilial("SA1")+cCli+cLJCli))
	
	//Chamada Rotina automatica
	Begin Transaction
		
		lMsErroAuto := .F.
		
		If lInclui
			SA1->(Mata030(aClients[nInd,nPosACli],3))
		Else
			SA1->(Mata030(aClients[nInd,nPosACli],4))
		EndIf
		
		cTextLog := "|"+STRZERO(nLinTXT,5)
		cTextLog += "|"+cRegTXT
		cTextLog += "|"+STRZERO(0,5)
		
		If !lMsErroAuto
			
			cTextLog += "|"+PADR("Cliente "+cCli+"/"+cLJCli+" sincronizado com sucesso",92)
			cTextLog += "|"+c_Enter
			
			//Grava LOG Temporario
			TSFGrvLog(cArqv, cTextLog, nHdl)
			
		Else
			//Gravacao do log de erro
			cErroAuto := MostraErro()
			
			cTextLog += "|"+PADR("Cliente "+cCli+"/"+cLJCli+" não sincronizado:",92)
			cTextLog += "|"+c_Enter
			cTextLog += cErroAuto + c_Enter
			
			//Grava LOG Temporario
			TSFGrvLog(cArqv, cTextLog, nHdl)
			
		EndIf
	End Transaction
next nInd

//Fecha o arquivo de LOG Temporario
FClose(nHdl)
Conout("Finalizando gravacao de Clientes: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFFornece³ Autor ³ Alberto Deviciente    ³ Data ³05/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa a gravacao de Fornecedores (SA2).                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFFornece(cEmp,cFil)
Local nLenFor   := len(aTSFFornec)
Local nPosCdFor := 0
Local nPosLoja  := 0
Local nInd      := 0
Local cDirPadFor:= cDirTMPPrc + cDirLogFor


//Variaveis do GRID
Local lGridOk := .F.
Local oGrid
Local aParStart := {cEmp,cFil}
Local cFnStart 	:= "TSFGridAMB" //Nome da funcao de 'Preparacao de Ambiente' para execucao em GRID
Local cFnExec 	:= "TSFGrvForn" //Nome da funcao de 'Processamento' para execucao em GRID
Local nCountReg := 0
Local nRegLote  := 0
Local aCall 	:= {}

if nLenFor > 0
	nPosCdFor := Ascan(aTSFFornec[1,POSARRAY],{|x| AllTrim(x[1]) == "A2_COD"})
	nPosLoja  := Ascan(aTSFFornec[1,POSARRAY],{|x| AllTrim(x[1]) == "A2_LOJA"})
	
	if lGrid //Processamento em Grid
		// Cria o objeto client de interface com o Grid
		oGrid := GridClient():New()
		
		lGridOk := oGrid:Prepare(cFnStart,aParStart,cFnExec)
		
		If !lGridOk
			// Caso o Grid nao tenha sido preparado com sucesso, recupera
			// os detalhes e mensagem de erro atraves do metodo GetError()
			UserException("Erro GRID: Falha de Preparacao:" + c_Enter + oGrid:GetError())
		Endif
		
		//Processa a gravacao em GRID por Lote 
		for nInd:=1 to nLenFor
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Itens a Processar no GRID							       	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nCountReg++
			
			If nCountReg > nQtdLtGrid
			
				nRegLote++
				
				// Envio de dados para processamento no GRID
				lGridOk := oGrid:Execute({cEmp,cFil,cDirPadFor,nRegLote,aCall,POSARRAY,nPosCdFor,nPosLoja})
				If !lGridOk
					//Emite o erro ocorrido na execucao do GRID
					TSFGRIDErr(oGrid)
					
					UserException("Erro GRID: Falha de Execucao:" + c_Enter + oGrid:GetError())
				Endif
			
				
				nCountReg := 1
				aCall := {}
			EndIf
			
			Aadd(aCall, aTSFFornec[nInd] )
			
		next nInd
		
		//Processa registros, caso tenha sobrado algum no Array aCall
		if len(aCall) > 0
			nRegLote++
			// Envio de dados para processamento no GRID
			lGridOk := oGrid:Execute({cEmp,cFil,cDirPadFor,nRegLote,aCall,POSARRAY,nPosCdFor,nPosLoja})
			
			If !lGridOk
				//Emite o erro ocorrido na execucao do GRID
				TSFGRIDErr(oGrid)
				
				UserException("Erro GRID: Falha de Execucao:" + c_Enter + oGrid:GetError())
			Endif
		endif
		
		// Finaliza o Grid.
		lGridOk := oGrid:Terminate()
		
		If !lGridOk
			//Emite o erro ocorrido na Finalizacao do GRID
			TSFGRIDErr(oGrid)
			
			UserException("GRID: Falha de Finalizacao:" + c_Enter + oGrid:GetError())
			
		Endif


		// Copia todo o conteudo dos arquivos de LOG temporario para o LOG Principal
		TSFCopyArq(cDirPadFor)
		
	else
		//Processa a gravacao de todos os Fornecedores
		TSFGrvForn({cEmp,cFil,cDirPadFor,0,aTSFFornec,POSARRAY,nPosCdFor,nPosLoja})
		
		// Copia todo o conteudo dos arquivos de LOG temporario para o LOG Principal
		TSFCopyArq(cDirPadFor)
	endif
	
endif

aTSFFornec  := {} //Reinicializa Array de Fornecedores

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFGrvForn³ Autor ³ Alberto Deviciente    ³ Data ³05/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetiva a gravacao de Fornecedores (SA2).                  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TSFGrvForn(aParams)
Local cEmpr 	:= aParams[1] //Empresa
Local cFili 	:= aParams[2] //Filial
Local cDirLog 	:= aParams[3] //Diretorio para gravacao de LOG
Local nRegLtGrid:= aParams[4] //Numero de Lote do GRID
Local aFornecs 	:= aParams[5] //Array de Fornecedores
Local nPosAForn := aParams[6] //Posicao do Array com os dados dos Fornecedores
Local nPosCdFor := aParams[7] //Posicao do Codigo do Fornecedor no Array
Local nPosLoja  := aParams[8] //Posicao da Loja do Fornecedor no Array
Local nLenFor   := len(aFornecs)
Local cArqv 	:= cDirLog + "Fornecedores_"+cEmpr+cFili+"_Lote_"+alltrim(str(nRegLtGrid))+".##R"
Local nHdl      := 0
Local cTextLog  := ""
Local nLinTXT   := 0
Local cRegTXT   := ""
Local cFornec	:= ""
Local cLJFornec	:= ""
Local nInd 		:= 0
Local lInclui	:= .T.
Local c_Enter 	:= CHR(13)+CHR(10)
Local cErroAuto := ""

Private lMsErroAuto := .F.

Conout("Iniciando gravacao de Fornecedores: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)
dbSelectArea("SA2")

//Cria o arquivo
nHdl := FCreate(cArqv)
if nHdl < 0
	UserException("Ocorreu erro ao tentar criar o arquivo: "+cArqv)
endif

for nInd:=1 to nLenFor
	
	nLinTXT 	:= aFornecs[nInd,1]
	cRegTXT 	:= aFornecs[nInd,2]
	cFornec		:= aFornecs[nInd,nPosAForn][nPosCdFor][2]
	cLJFornec	:= aFornecs[nInd,nPosAForn][nPosLoja][2]
	
	lInclui := !SA2->(Dbseek(xFilial("SA2")+cFornec+cLJFornec))
	
	//Chamada Rotina automatica
	Begin Transaction
		
		lMsErroAuto := .F.
		
		If lInclui
			SA2->(Mata020(aFornecs[nInd,nPosAForn],3))
		Else
			SA2->(Mata020(aFornecs[nInd,nPosAForn],4))
		EndIf
		
		cTextLog := "|"+STRZERO(nLinTXT,5)
		cTextLog += "|"+cRegTXT
		cTextLog += "|"+STRZERO(0,5)
		
		If !lMsErroAuto
			
			cTextLog += "|"+PADR("Fornecedor "+cFornec+"/"+cLJFornec+" sincronizado com sucesso",92)
			cTextLog += "|"+c_Enter
			
			//Grava LOG Temporario
			TSFGrvLog(cArqv, cTextLog, nHdl)
			
		Else
			//Gravacao do log de erro
			cErroAuto := MostraErro()
			
			cTextLog += "|"+PADR("Fornecedor "+cFornec+"/"+cLJFornec+" não sincronizado:",92)
			cTextLog += "|"+c_Enter
			cTextLog += cErroAuto + c_Enter
			
			//Grava LOG Temporario
			TSFGrvLog(cArqv, cTextLog, nHdl)
			
		EndIf
	End Transaction
next nInd

//Fecha o arquivo de LOG Temporario
FClose(nHdl)
Conout("Finalizando gravacao de Fornecedores: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFTranspo³ Autor ³ Alberto Deviciente    ³ Data ³07/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa a gravacao de Transportadoras (SA4).              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFTranspo(cEmp,cFil)
Local nLenTrp   := len(aTSFTransp)
Local nPosCdTrp := 0
Local nInd      := 0
Local cDirPadTrp:= cDirTMPPrc + cDirLogTrp


//Variaveis do GRID
Local lGridOk := .F.
Local oGrid
Local aParStart := {cEmp,cFil}
Local cFnStart 	:= "TSFGridAMB" //Nome da funcao de 'Preparacao de Ambiente' para execucao em GRID
Local cFnExec 	:= "TSFGrvTran" //Nome da funcao de 'Processamento' para execucao em GRID
Local nCountReg := 0
Local nRegLote  := 0
Local aCall 	:= {}

if nLenTrp > 0
	nPosCdTrp := Ascan(aTSFTransp[1,POSARRAY],{|x| AllTrim(x[1]) == "A4_COD"})
	
	if lGrid //Processamento em Grid
		// Cria o objeto client de interface com o Grid
		oGrid := GridClient():New()
		
		lGridOk := oGrid:Prepare(cFnStart,aParStart,cFnExec)
		
		If !lGridOk
			// Caso o Grid nao tenha sido preparado com sucesso, recupera
			// os detalhes e mensagem de erro atraves do metodo GetError()
			UserException("Erro GRID: Falha de Preparacao:" + c_Enter + oGrid:GetError())
		Endif
		
		//Processa a gravacao em GRID por Lote 
		for nInd:=1 to nLenTrp
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Itens a Processar no GRID							       	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nCountReg++
			
			If nCountReg > nQtdLtGrid
			
				nRegLote++
				
				// Envio de dados para processamento no GRID
				lGridOk := oGrid:Execute({cEmp,cFil,cDirPadTrp,nRegLote,aCall,POSARRAY,nPosCdTrp})
				If !lGridOk
					//Emite o erro ocorrido na execucao do GRID
					TSFGRIDErr(oGrid)
					
					UserException("Erro GRID: Falha de Execucao:" + c_Enter + oGrid:GetError())
				Endif
			
				
				nCountReg := 1
				aCall := {}
			EndIf
			
			Aadd(aCall, aTSFTransp[nInd] )
			
		next nInd
		
		//Processa registros, caso tenha sobrado algum no Array aCall
		if len(aCall) > 0
			nRegLote++
			// Envio de dados para processamento no GRID
			lGridOk := oGrid:Execute({cEmp,cFil,cDirPadTrp,nRegLote,aCall,POSARRAY,nPosCdTrp})
			
			If !lGridOk
				//Emite o erro ocorrido na execucao do GRID
				TSFGRIDErr(oGrid)
				
				UserException("Erro GRID: Falha de Execucao:" + c_Enter + oGrid:GetError())
			Endif
		endif
		
		// Finaliza o Grid.
		lGridOk := oGrid:Terminate()
		
		If !lGridOk
			//Emite o erro ocorrido na Finalizacao do GRID
			TSFGRIDErr(oGrid)
			
			UserException("GRID: Falha de Finalizacao:" + c_Enter + oGrid:GetError())
			
		Endif


		// Copia todo o conteudo dos arquivos de LOG temporario para o LOG Principal
		TSFCopyArq(cDirPadTrp)
		
	else
		//Processa a gravacao de todos as Transportadoras
		TSFGrvTran({cEmp,cFil,cDirPadTrp,0,aTSFTransp,POSARRAY,nPosCdTrp})
		
		// Copia todo o conteudo dos arquivos de LOG temporario para o LOG Principal
		TSFCopyArq(cDirPadTrp)
	endif
	
endif

aTSFTransp  := {} //Reinicializa Array de Transportadoras

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFGrvTran³ Autor ³ Alberto Deviciente    ³ Data ³07/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetiva a gravacao de Transportadoras (SA4).               ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TSFGrvTran(aParams)
Local cEmpr 	:= aParams[1] //Empresa
Local cFili 	:= aParams[2] //Filial
Local cDirLog 	:= aParams[3] //Diretorio para gravacao de LOG
Local nRegLtGrid:= aParams[4] //Numero de Lote do GRID
Local aTranspts	:= aParams[5] //Array de Transportadoras
Local nPosATrans:= aParams[6] //Posicao do Array com os dados das Transportadoras
Local nPosCdTrp := aParams[7] //Posicao do Codigo da Transportadora no Array
Local nLenTrp   := len(aTranspts)
Local cArqv 	:= cDirLog + "Transportadoras_"+cEmpr+cFili+"_Lote_"+alltrim(str(nRegLtGrid))+".##R"
Local nHdl      := 0
Local cTextLog  := ""
Local nLinTXT   := 0
Local cRegTXT   := ""
Local cCodTransp:= ""
Local nInd 		:= 0
Local lInclui	:= .T.
Local c_Enter 	:= CHR(13)+CHR(10)
Local cErroAuto := ""

Private lMsErroAuto := .F.

Conout("Iniciando gravacao de Transportadora: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)
dbSelectArea("SA4")

//Cria o arquivo
nHdl := FCreate(cArqv)
if nHdl < 0
	UserException("Ocorreu erro ao tentar criar o arquivo: "+cArqv)
endif

for nInd:=1 to nLenTrp
	
	nLinTXT 	:= aTranspts[nInd,1]
	cRegTXT 	:= aTranspts[nInd,2]
	cCodTransp	:= aTranspts[nInd,nPosATrans][nPosCdTrp][2]
	
	lInclui := !SA4->(Dbseek(xFilial("SA4")+cCodTransp))
	
	//Chamada Rotina automatica
	Begin Transaction
		
		lMsErroAuto := .F.
		
		If lInclui
			SA4->(Mata050(aTranspts[nInd,nPosATrans],3))
		Else
			SA4->(Mata050(aTranspts[nInd,nPosATrans],4))
		EndIf

		cTextLog := "|"+STRZERO(nLinTXT,5)
		cTextLog += "|"+cRegTXT
		cTextLog += "|"+STRZERO(0,5)

		If !lMsErroAuto
			
			cTextLog += "|"+PADR("Transportadora "+cCodTransp+" sincronizado com sucesso",92)
			cTextLog += "|"+c_Enter
			
			//Grava LOG Temporario
			TSFGrvLog(cArqv, cTextLog, nHdl)
			
		Else
			//Gravacao do log de erro
			cErroAuto := MostraErro()
			
			cTextLog += "|"+PADR("Transportadora "+cCodTransp+" não sincronizado:",92)
			cTextLog += "|"+c_Enter
			cTextLog += cErroAuto + c_Enter
			
			//Grava LOG Temporario
			TSFGrvLog(cArqv, cTextLog, nHdl)
			
		EndIf
	End Transaction
next nInd

//Fecha o arquivo de LOG Temporario
FClose(nHdl)
Conout("Finalizando gravacao de Transportadora: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFContabi³ Autor ³ Alberto Deviciente    ³ Data ³07/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa a gravacao de Contabilistas (CVB).                ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFContabi(cEmp,cFil)
Local nLenCtb   := len(aTSFContab)
Local nPosCdCtb := 0
Local nInd      := 0
Local cDirPadCtb:= cDirTMPPrc + cDirLogCtb


//Variaveis do GRID
Local lGridOk := .F.
Local oGrid
Local aParStart := {cEmp,cFil}
Local cFnStart 	:= "TSFGridAMB" //Nome da funcao de 'Preparacao de Ambiente' para execucao em GRID
Local cFnExec 	:= "TSFGrvCtbl" //Nome da funcao de 'Processamento' para execucao em GRID
Local nCountReg := 0
Local nRegLote  := 0
Local aCall 	:= {}

if nLenCtb > 0
	nPosCdCtb := Ascan(aTSFContab[1,POSARRAY],{|x| AllTrim(x[1]) == "CVB_CODCTB"})
	
	if lGrid //Processamento em Grid
		// Cria o objeto client de interface com o Grid
		oGrid := GridClient():New()
		
		lGridOk := oGrid:Prepare(cFnStart,aParStart,cFnExec)
		
		If !lGridOk
			// Caso o Grid nao tenha sido preparado com sucesso, recupera
			// os detalhes e mensagem de erro atraves do metodo GetError()
			UserException("Erro GRID: Falha de Preparacao:" + c_Enter + oGrid:GetError())
		Endif
		
		//Processa a gravacao em GRID por Lote 
		for nInd:=1 to nLenCtb
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Itens a Processar no GRID							       	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nCountReg++
			
			If nCountReg > nQtdLtGrid
			
				nRegLote++
				
				// Envio de dados para processamento no GRID
				lGridOk := oGrid:Execute({cEmp,cFil,cDirPadCtb,nRegLote,aCall,POSARRAY,nPosCdCtb})
				If !lGridOk
					//Emite o erro ocorrido na execucao do GRID
					TSFGRIDErr(oGrid)
					
					UserException("Erro GRID: Falha de Execucao:" + c_Enter + oGrid:GetError())
				Endif
			
				
				nCountReg := 1
				aCall := {}
			EndIf
			
			Aadd(aCall, aTSFContab[nInd] )
			
		next nInd
		
		//Processa registros, caso tenha sobrado algum no Array aCall
		if len(aCall) > 0
			nRegLote++
			// Envio de dados para processamento no GRID
			lGridOk := oGrid:Execute({cEmp,cFil,cDirPadCtb,nRegLote,aCall,POSARRAY,nPosCdCtb})
			
			If !lGridOk
				//Emite o erro ocorrido na execucao do GRID
				TSFGRIDErr(oGrid)
				
				UserException("Erro GRID: Falha de Execucao:" + c_Enter + oGrid:GetError())
			Endif
		endif
		
		// Finaliza o Grid.
		lGridOk := oGrid:Terminate()
		
		If !lGridOk
			//Emite o erro ocorrido na Finalizacao do GRID
			TSFGRIDErr(oGrid)
			
			UserException("GRID: Falha de Finalizacao:" + c_Enter + oGrid:GetError())
			
		Endif


		// Copia todo o conteudo dos arquivos de LOG temporario para o LOG Principal
		TSFCopyArq(cDirPadCtb)
		
	else
		//Processa a gravacao de todos os Contabilistas
		TSFGrvCtbl({cEmp,cFil,cDirPadCtb,0,aTSFContab,POSARRAY,nPosCdCtb})
		
		// Copia todo o conteudo dos arquivos de LOG temporario para o LOG Principal
		TSFCopyArq(cDirPadCtb)
	endif
	
endif

aTSFContab  := {} //Reinicializa Array de Contabilistas

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFGrvCtbl³ Autor ³ Alberto Deviciente    ³ Data ³07/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetiva a gravacao de Contabilistas (CVB).                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TSFGrvCtbl(aParams)
Local cEmpr 	:= aParams[1] //Empresa
Local cFili 	:= aParams[2] //Filial
Local cDirLog 	:= aParams[3] //Diretorio para gravacao de LOG
Local nRegLtGrid:= aParams[4] //Numero de Lote do GRID
Local aContabls	:= aParams[5] //Array de Contabilistas
Local nPosACtbta:= aParams[6] //Posicao do Array com os dados dos Contabilistas
Local nPosCdCtb := aParams[7] //Posicao do Codigo do Contabilista no Array
Local nLenCtb   := len(aContabls)
Local cArqv 	:= cDirLog + "Contabilistas_"+cEmpr+cFili+"_Lote_"+alltrim(str(nRegLtGrid))+".##R"
Local nHdl      := 0
Local cTextLog  := ""
Local nLinTXT   := 0
Local cRegTXT   := ""
Local cCodCtbta := ""
Local nInd 		:= 0
Local lInclui	:= .T.
Local c_Enter 	:= CHR(13)+CHR(10)
Local cErroAuto := ""

Private lMsErroAuto := .F.

Conout("Iniciando gravacao de Contabilistas: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)
dbSelectArea("CVB")

//Cria o arquivo
nHdl := FCreate(cArqv)
if nHdl < 0
	UserException("Ocorreu erro ao tentar criar o arquivo: "+cArqv)
endif

for nInd:=1 to nLenCtb
	
	nLinTXT 	:= aContabls[nInd,1]
	cRegTXT 	:= aContabls[nInd,2]
	cCodCtbta	:= aContabls[nInd,nPosACtbta][nPosCdCtb][2]
	
	lInclui := !CVB->(Dbseek(xFilial("CVB")+cCodCtbta))
	
	//Chamada Rotina automatica
	Begin Transaction
		
		lMsErroAuto := .F.
		
		If lInclui
			CVB->(Ctba015(3,aContabls[nInd,nPosACtbta]))
		Else
			CVB->(Ctba015(4,aContabls[nInd,nPosACtbta]))
		EndIf
		
		cTextLog := "|"+STRZERO(nLinTXT,5)
		cTextLog += "|"+cRegTXT
		cTextLog += "|"+STRZERO(0,5)

		If !lMsErroAuto
			
			cTextLog += "|"+PADR("Contabilista "+cCodCtbta+" sincronizado com sucesso",92)
			cTextLog += "|"+c_Enter
			
			//Grava LOG Temporario
			TSFGrvLog(cArqv, cTextLog, nHdl)
			
		Else
			//Gravacao do log de erro
			cErroAuto := MostraErro()
			
			cTextLog += "|"+PADR("Contabilista "+cCodCtbta+" não sincronizado:",92)
			cTextLog += "|"+c_Enter
			cTextLog += cErroAuto + c_Enter
			
			//Grava LOG Temporario
			TSFGrvLog(cArqv, cTextLog, nHdl)
			
		EndIf
		
	End Transaction
next nInd

//Fecha o arquivo de LOG Temporario
FClose(nHdl)
Conout("Finalizando gravacao de Contabilistas: "+ Dtoc(Date()) +" - "+ Time() + c_Enter)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFReg0150³ Autor ³ Alberto Deviciente    ³ Data ³10/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa a gravacao DOS PARTICIPANTES.                     ³±±
±±³          ³  - Registro 0150                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFReg0150(_cEmpr,_cFil,cFileMsg)

//Processa a gravacao de Clientes (SA1)
if len(aTSFClient) > 0
	MemoWrite(cFileMsg,"Gravando Clientes. Empresa: " + _cEmpr + " Filial: " + _cFil)
	TSFCliente(_cEmpr,_cFil)
endif

//Processa a gravacao de Fornecedores (SA2)
if len(aTSFFornec) > 0
	MemoWrite(cFileMsg,"Gravando Fornecedores. Empresa: " + _cEmpr + " Filial: " + _cFil)
	TSFFornece(_cEmpr,_cFil)
endif

//Processa a gravacao de Transportadoras (SA4)
if len(aTSFTransp) > 0
	MemoWrite(cFileMsg,"Gravando Transportadoras. Empresa: " + _cEmpr + " Filial: " + _cFil)
	TSFTranspo(_cEmpr,_cFil)
endif

//Processa a gravacao de Contabilistas (CVB)
if len(aTSFContab) > 0
	MemoWrite(cFileMsg,"Gravando Contabilistas. Empresa: " + _cEmpr + " Filial: " + _cFil)
	TSFContabi(_cEmpr,_cFil)
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFReg0200³ Autor ³ Alberto Deviciente    ³ Data ³11/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa a gravacao de Produtos (SB1).                     ³±±
±±³          ³ - Registro 0200                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFReg0200(cEmp,cFil,cFileMsg)
Local nLenRg0200 := len(aTSFRg0200)
Local nInd       := 0
Local cDirPadPrd := cDirTMPPrc + cDirLogPrd


//Variaveis do GRID
Local lGridOk := .F.
Local oGrid
Local aParStart := {cEmp,cFil}
Local cFnStart 	:= "TSFGridAMB" //Nome da funcao de 'Preparacao de Ambiente' para execucao em GRID
Local cFnExec 	:= "TSFGrvPrdt" //Nome da funcao de 'Processamento' para execucao em GRID
Local nCountReg := 0
Local nRegLote  := 0
Local aCall 	:= {}

if nLenRg0200 > 0
	
	MemoWrite(cFileMsg,"Gravando Produtos. Empresa: " + cEmp + " Filial: " + cFil)
	
	if lGrid //Processamento em Grid
		// Cria o objeto client de interface com o Grid
		oGrid := GridClient():New()
		
		lGridOk := oGrid:Prepare(cFnStart,aParStart,cFnExec)
		
		If !lGridOk
			// Caso o Grid nao tenha sido preparado com sucesso, recupera
			// os detalhes e mensagem de erro atraves do metodo GetError()
			UserException("Erro GRID: Falha de Preparacao:" + c_Enter + oGrid:GetError())
		Endif
		
		//Processa a gravacao em GRID por Lote 
		for nInd:=1 to nLenRg0200
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Itens a Processar no GRID							       	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nCountReg++
			
			If nCountReg > nQtdLtGrid
			
				nRegLote++
				
				// Envio de dados para processamento no GRID
				lGridOk := oGrid:Execute({cEmp,cFil,cDirPadPrd,nRegLote,aCall,POSARRAY,nTamPRD})
				If !lGridOk
					//Emite o erro ocorrido na execucao do GRID
					TSFGRIDErr(oGrid)
					
					UserException("Erro GRID: Falha de Execucao:" + c_Enter + oGrid:GetError())
				Endif
			
				
				nCountReg := 1
				aCall := {}
			EndIf
			
			Aadd(aCall, aTSFRg0200[nInd] )
			
		next nInd
		
		//Processa registros, caso tenha sobrado algum no Array aCall
		if len(aCall) > 0
			nRegLote++
			// Envio de dados para processamento no GRID
			lGridOk := oGrid:Execute({cEmp,cFil,cDirPadPrd,nRegLote,aCall,POSARRAY,nTamPRD})
			
			If !lGridOk
				//Emite o erro ocorrido na execucao do GRID
				TSFGRIDErr(oGrid)
				
				UserException("Erro GRID: Falha de Execucao:" + c_Enter + oGrid:GetError())
			Endif
		endif
		
		// Finaliza o Grid.
		lGridOk := oGrid:Terminate()
		
		If !lGridOk
			//Emite o erro ocorrido na Finalizacao do GRID
			TSFGRIDErr(oGrid)
			
			UserException("GRID: Falha de Finalizacao:" + c_Enter + oGrid:GetError())
			
		Endif


		// Copia todo o conteudo dos arquivos de LOG temporario para o LOG Principal
		TSFCopyArq(cDirPadPrd)
		
	else
		//Processa a gravacao de todos os Produtos
		TSFGrvPrdt({cEmp,cFil,cDirPadPrd,0,aTSFRg0200,POSARRAY,nTamPRD})
		
		// Copia todo o conteudo dos arquivos de LOG temporario para o LOG Principal
		TSFCopyArq(cDirPadPrd)
	endif
	
endif

aTSFRg0200 := {} //Reinicializa variavel

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFGrvPrdt³ Autor ³ Alberto Deviciente    ³ Data ³11/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetiva a gravacao de Produtos (SB1).                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TSFGrvPrdt(aParams)
Local cEmpr 	:= aParams[1] //Empresa
Local cFili 	:= aParams[2] //Filial
Local cDirLog 	:= aParams[3] //Diretorio para gravacao de LOG
Local nRegLtGrid:= aParams[4] //Numero de Lote do GRID
Local aRegsProds:= aParams[5] //Array de Registros 0200 (Produtos)
Local nPosAProd := aParams[6] //Posicao do Array com os dados dos Produtos
Local nTamCodPrd:= aParams[7] //Tamanho do campo Cod. do Produto (B1_COD)
Local nLenPrds  := len(aRegsProds)
Local cArqv 	:= cDirLog + "Produtos_"+cEmpr+cFili+"_Lote_"+alltrim(str(nRegLtGrid))+".##R"
Local nHdl      := 0
Local cTextLog  := ""
Local nLinTXT   := 0
Local cRegTXT   := ""
Local cCodPrd   := ""
Local nInd 		:= 0
Local lInclui	:= .T.
Local c_Enter 	:= CHR(13)+CHR(10)
Local cErroAuto := ""
Local aCab		:= {}

Private lMsErroAuto := .F.

dbSelectArea("SB0")
dbSelectArea("SB1")

//Cria o arquivo
nHdl := FCreate(cArqv)
if nHdl < 0
	UserException("Ocorreu erro ao tentar criar o arquivo: "+cArqv)
endif

for nInd:=1 to nLenPrds
	
	nLinTXT 	:= aRegsProds[nInd,1]
	cRegTXT 	:= aRegsProds[nInd,2]
	cCodPrd 	:= PADR(aRegsProds[nInd,nPosAProd,3],nTamCodPrd)
	
	aCab := {}
	aadd(aCab,{"B1_COD",cCodPrd,Nil})
	aadd(aCab,{"B1_DESC",aRegsProds[nInd,nPosAProd,4],Nil})
	aadd(aCab,{"B1_CODBAR",aRegsProds[nInd,nPosAProd,5],Nil})
	aadd(aCab,{"B1_UM",aRegsProds[nInd,nPosAProd,6],Nil})
	aadd(aCab,{"B1_TIPO",aRegsProds[nInd,nPosAProd,7],Nil})
	aadd(aCab,{"B1_POSIPI",aRegsProds[nInd,nPosAProd,8],Nil})
	aadd(aCab,{"B1_EX_NCM",aRegsProds[nInd,nPosAProd,9],Nil})
	aadd(aCab,{"B1_CONINI",SPConvDate(aRegsProds[nInd,nPosAProd,10],10),Nil})
	aadd(aCab,{"B1_PICM",Val(StrTran(aRegsProds[nInd,nPosAProd,11],",",".")),Nil})
	aadd(aCab,{"B1_CODISS",aRegsProds[nInd,nPosAProd,12],Nil})
	if !empty(aRegsProds[nInd,nPosAProd,15])
		aadd(aCab,{"B1_CODANT",aRegsProds[nInd,nPosAProd,15],Nil})
	endif
	aadd(aCab,{"B1_LOCPAD",aRegsProds[nInd,nPosAProd,16],Nil})
	aadd(aCab,{"B1_IPI",Val(StrTran(aRegsProds[nInd,nPosAProd,17],",",".")),Nil})
	aadd(aCab,{"B1_ORIGEM",aRegsProds[nInd,nPosAProd,18],Nil})
	aadd(aCab,{"B1_CLASFIS",aRegsProds[nInd,nPosAProd,19],Nil})
	aadd(aCab,{"B1_PICMENT",Val(StrTran(aRegsProds[nInd,nPosAProd,20],",",".")),Nil})
	aadd(aCab,{"B1_PICMRET",Val(StrTran(aRegsProds[nInd,nPosAProd,21],",",".")),Nil})
	If len(aRegsProds[nInd,nPosAProd]) >= 22
		aadd(aCab,{"B1_CNAE",aRegsProds[nInd,nPosAProd,22],Nil})
	EndIf
	If len(aRegsProds[nInd,nPosAProd]) >= 24
		aadd(aCab,{"B1_CEST",aRegsProds[nInd,nPosAProd,24],Nil})
	EndIf
	
	lInclui := !SB1->(dbSeek(xFilial("SB1")+cCodPrd))
	
	//Chamada Rotina automatica
	Begin Transaction
	
		lMsErroAuto := .F.
		
		If lInclui
			SB1->(Mata010(aCab,3))
		Else
			SB1->(Mata010(aCab,4))
		EndIf
		
		cTextLog := "|"+STRZERO(nLinTXT,5)
		cTextLog += "|"+cRegTXT
		cTextLog += "|"+STRZERO(0,5)		
		
		If !lMsErroAuto
			//Faz a inclusao na SB0 (Dados Adicionais - Loja), devido a necessidade de ter essa informacao para gerar o arquivo de saida (EFD) pelo SPED FISCAL
			If len(aRegsProds[nInd,nPosAProd]) >= 23 .and. !empty(aRegsProds[nInd,nPosAProd,23])
				If !SB0->(dbSeek(xFilial("SB0")+cCodPrd))
					RecLock("SB0", .T.)
					SB0->B0_FILIAL  := xFilial("SB0")
					SB0->B0_COD		:= cCodPrd
				Else
					RecLock("SB0", .F.)
				Endif
				SB0->B0_ALIQRED := Val(StrTran(aRegsProds[nInd,nPosAProd,23],",","."))
				MsUnLock()
			EndIf
			
			cTextLog += "|"+PADR("Produto "+cCodPrd+" sincronizado com sucesso",92)
			cTextLog += "|"+c_Enter
			
			//Grava LOG Temporario
			TSFGrvLog(cArqv, cTextLog, nHdl)
			
		Else
		
			//Gravacao do log de erro
			cErroAuto := MostraErro()
			
			cTextLog += "|"+PADR("Produto "+cCodPrd+" não sincronizado:",92)
			cTextLog += "|"+c_Enter
			cTextLog += cErroAuto + c_Enter
			
			//Grava LOG Temporario
			TSFGrvLog(cArqv, cTextLog, nHdl)
			
		EndIf
	End Transaction
	
next nInd

//Fecha o arquivo de LOG Temporario
FClose(nHdl)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFRegH010³ Autor ³ Alberto Deviciente    ³ Data ³11/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa a gravacao de Inventario (SB9).                   ³±±
±±³          ³ - Registro H010                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFRegH010(cEmp,cFil,cFileMsg)
Local nInd 		 := 0
Local nLenInvent := len(aTSFRgH010)
Local nLinTXT 	 := 0
Local cRegTXT 	 := ""
Local dDtInv 	 
Local cMoeCusPad := "1" //Moeda padrao utilizada no preenchimento do valor do Custo Standard (B9_CUSTD)

if nLenInvent > 0
	dbSelectArea("SB1")
	dbSelectArea("SB9")
	
	MemoWrite(cFileMsg,"Gravando Inventario. Empresa: " + cEmp + " Filial: " + cFil)
	
	for nInd:=1 to nLenInvent
		
		dDtInv 	 := SPConvDate(aTSFRgH010[nInd,POSARRAY,3],3,"D",.T.)
		nLinTXT  := aTSFRgH010[nInd,1]
		cRegTXT  := aTSFRgH010[nInd,2]
		
		If SB1->(dbSeek(xFilial("SB1")+PADR(aTSFRgH010[nInd,POSARRAY,4],nTamPRD)))
			If !SB9->(dbSeek(xFilial("SB9")+SB1->B1_COD+SB1->B1_LOCPAD+DTOS(dDtInv)))
				RecLock("SB9", .T.)
				SB9->B9_FILIAL	:= xFilial("SB9")
				SB9->B9_COD		:= SB1->B1_COD
				SB9->B9_LOCAL	:= SB1->B1_LOCPAD
				SB9->B9_DATA 	:= dDtInv
				SB9->B9_QINI 	:= Val(StrTran(aTSFRgH010[nInd,POSARRAY,6],",","."))
				SB9->B9_VINI1 	:= Val(StrTran(aTSFRgH010[nInd,POSARRAY,8],",","."))
				SB9->B9_MCUSTD 	:= cMoeCusPad
				SB9->(MsUnLock())
			Else
				RecLock("SB9", .F.)
				SB9->B9_QINI 	:= Val(StrTran(aTSFRgH010[nInd,POSARRAY,6],",","."))
				SB9->B9_VINI1 	:= Val(StrTran(aTSFRgH010[nInd,POSARRAY,8],",","."))
				SB9->(MsUnLock())
			EndIf
			
			//Atualiza a Conta Analitica Contabil (B1_CONTA) do Produto
			RecLock("SB1", .F.)
			SB1->B1_CONTA 	:= aTSFRgH010[nInd,POSARRAY,12]
			SB1->(MsUnLock())
			
			AADD(aLogSPED,{nLinTXT,cRegTXT,0,"Inventário do produto " + Alltrim(aTSFRgH010[nInd,POSARRAY,4]) + " sincronizado com sucesso"})
		Else
			AADD(aLogSPED,{nLinTXT,cRegTXT,4,"Produto não encontrado: " + Alltrim(aTSFRgH010[nInd,POSARRAY,4])})
		EndIf
	next nInd
	
endif

aTSFRgH010 := {} //Reinicializa variavel

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFNFiscal³ Autor ³ Alberto Deviciente    ³ Data ³13/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa a gravacao de Notas Ficais.                       ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFNFiscal(cEmp,cFil)
Local nLenNF    := len(aTSFNFisc)
Local nInd      := 0
Local cDirPadNF := cDirTMPPrc + cDirLogNF

//Variaveis do GRID
Local lGridOk := .F.
Local oGrid
Local aParStart := {cEmp,cFil}
Local cFnStart 	:= "TSFGridAMB" //Nome da funcao de 'Preparacao de Ambiente' para execucao em GRID
Local cFnExec 	:= "TSFGrvNF"   //Nome da funcao de 'Processamento' para execucao em GRID
Local nCountReg := 0
Local nRegLote  := 0
Local aCall 	:= {}

if nLenNF > 0
	
	if lGrid //Processamento em Grid
		// Cria o objeto client de interface com o Grid
		oGrid := GridClient():New()
		
		lGridOk := oGrid:Prepare(cFnStart,aParStart,cFnExec)
		
		If !lGridOk
			// Caso o Grid nao tenha sido preparado com sucesso, recupera
			// os detalhes e mensagem de erro atraves do metodo GetError()
			UserException("Erro GRID: Falha de Preparacao:" + c_Enter + oGrid:GetError())
		Endif
		
		//Processa a gravacao em GRID por Lote 
		for nInd:=1 to nLenNF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Itens a Processar no GRID							       	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nCountReg++
			
			If nCountReg > nQtdLtGrid
			
				nRegLote++
				
				// Envio de dados para processamento no GRID
				lGridOk := oGrid:Execute({cEmp,cFil,cDirPadNF,nRegLote,aCall,nLevelLog,nD2DOC,nD2SERIE,nD2PDV,nD2ORIGLAN,lConsidTXT})
				If !lGridOk
					//Emite o erro ocorrido na execucao do GRID
					TSFGRIDErr(oGrid)
					
					UserException("Erro GRID: Falha de Execucao:" + c_Enter + oGrid:GetError())
				Endif
			
				
				nCountReg := 1
				aCall := {}
			EndIf
			
			Aadd(aCall, aTSFNFisc[nInd] )
			
		next nInd
		
		//Processa registros, caso tenha sobrado algum no Array aCall
		if len(aCall) > 0
			nRegLote++
			// Envio de dados para processamento no GRID
			lGridOk := oGrid:Execute({cEmp,cFil,cDirPadNF,nRegLote,aCall,nLevelLog,nD2DOC,nD2SERIE,nD2PDV,nD2ORIGLAN,lConsidTXT})
			
			If !lGridOk
				//Emite o erro ocorrido na execucao do GRID
				TSFGRIDErr(oGrid)
				
				UserException("Erro GRID: Falha de Execucao:" + c_Enter + oGrid:GetError())
			Endif
		endif
		
		// Finaliza o Grid.
		lGridOk := oGrid:Terminate()
		
		If !lGridOk
			//Emite o erro ocorrido na Finalizacao do GRID
			TSFGRIDErr(oGrid)
			
			UserException("GRID: Falha de Finalizacao:" + c_Enter + oGrid:GetError())
			
		Endif


		// Copia todo o conteudo dos arquivos de LOG temporario para o LOG Principal
		TSFCopyArq(cDirPadNF)
		
	else
		//Processa a gravacao de todas as Notas Fiscais
		TSFGrvNF({cEmp,cFil,cDirPadNF,0,aTSFNFisc,nLevelLog,nD2DOC,nD2SERIE,nD2PDV,nD2ORIGLAN,lConsidTXT})
		
		// Copia todo o conteudo dos arquivos de LOG temporario para o LOG Principal
		TSFCopyArq(cDirPadNF)
	endif
	
endif

aTSFNFisc  := {} //Reinicializa Array de Notas Fiscais

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TSFGrvNF ³ Autor ³ Alberto Deviciente    ³ Data ³13/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetiva a gravacao de Notas Fiscais.                       ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TSFGrvNF(aParams)
Local cEmpr 	 := aParams[01] //Empresa
Local cFili 	 := aParams[02] //Filial
Local cDirLog 	 := aParams[03] //Diretorio para gravacao de LOG
Local nRegLtGrid := aParams[04] //Numero de Lote do GRID
Local aNFiscais  := aParams[05] //Array de Notas Fiscais
Local nLevelLog  := aParams[06] //Level do Log do TSF
Local nD2DOC 	 := aParams[07] //Posicao do campo D2_DOC no Array
Local nD2SERIE	 := aParams[08] //Posicao do campo D2_SERIE no Array
Local nD2PDV	 := aParams[09] //Posicao do campo D2_PDV no Array
Local nD2ORIGLAN := aParams[10] //Posicao do campo D2_ORIGLAN no Array
Local nLenNF     := len(aNFiscais)
Local cArqv 	 := cDirLog + "NF_"+cEmpr+cFili+"_Lote_"+alltrim(str(nRegLtGrid))+".##R"
Local nHdl       := 0
Local nInd 		 := 0
Local c_Enter 	 := CHR(13)+CHR(10)
Local cSitDocNF	 := ""
local cCodSat		 := ""

Local aCabecNF   := {}
Local aItensNF   := {}
Local cTpOperNF  := "" 	//Tipo de Operacao da NF (Entrada/Saida)
Local cCancelaNF := "" 	//Cancela NF (Sim/Nao)
Local cNumeroNF  := "" 	//Numero da NF
Local cSerieNF   := "" 	//Serie da NF
Local cCliForNF  := "" 	//Cliente/Fornecedor da NF
Local cLojaNF 	 := "" 	//Loja
Local cTipDocNF  := "" 	//Tipo do Documento Fiscal
Local dDtESNF 	  		//Data de Entrada/Saida da NF
Local dDtEmiNF 	  		//Data de Emissão da NF
Local cEspecieNF := "" 	//Especie NF
Local cNumeroPDV := "" 	//Numero do PDV
Local cNFID		:= ""  // Numeo do ID da NF 
//Local cRefNum		:= ""	//Numero do Documento Referenciado 
//Local cRefSeri	:= ""	//Numero da Serie Referenciado 

Private lRedICMTXT := aParams[11] //Valor da variavel lConsidTXT
Private aCbMXTOTIT := {} //Valores a serem utilizados no Ponto de Entrada "MXTOTIT" para Cabecalho da NF
Private aItMXTOTIT := {} //Valores a serem utilizados no Ponto de Entrada "MXTOTIT" para Itens da NF
Private lMXTOTITCb := .T.//Variavel para controle de execucao do Ponto de Entrada "MXTOTIT" (para atualizar campos do cabecalho da NF) para nao executar de forma recursiva causando o erro: "Stack Overflow in function"
Private lMXTOTITIt := .T.//Variavel para controle de execucao do Ponto de Entrada "MXTOTIT" (para atualizar campos do item da NF) para nao executar de forma recursiva causando o erro: "Stack Overflow in function"

//Cria o arquivo
nHdl := FCreate(cArqv)
if nHdl < 0
	UserException("Ocorreu erro ao tentar criar o arquivo: "+cArqv)
endif

for nInd:=1 to nLenNF
	
	aCabecNF		:= aNFiscais[nInd,01]
	aItensNF		:= aNFiscais[nInd,02]
	cTpOperNF		:= aNFiscais[nInd,03]
	cCancelaNF		:= aNFiscais[nInd,04]
	cNumeroNF		:= aNFiscais[nInd,05]
	cSerieNF		:= aNFiscais[nInd,06]
	cCliForNF		:= aNFiscais[nInd,07]
	cLojaNF		:= aNFiscais[nInd,08]
	cTipDocNF		:= aNFiscais[nInd,09]
	dDtESNF		:= aNFiscais[nInd,10]
	cEspecieNF		:= aNFiscais[nInd,11]
	cNumeroPDV		:= aNFiscais[nInd,12]
	aCbMXTOTIT		:= aNFiscais[nInd,13]
	aItMXTOTIT		:= aNFiscais[nInd,14]
	dDtEmiNF		:= aNFiscais[nInd,15]
	cSitDocNF		:= aNFiscais[nInd,16]
	cCodSat		:= aNFiscais[nInd,17]
	cNFID			:= aNFiscais[nInd,18]
	if len (aItensNF[1] ) >= 41 .and. !Empty(aItensNF[1][41])
		Conout(aItensNF[1][41])
	else
		Conout("Posicao da NF referenciada vazia")
	endif	
	
	if len (aItensNF[1] ) >= 42 .and. !Empty(aItensNF[1][42])
		Conout(aItensNF[1][42])	
	else
		Conout("Posicao da Serie referenciada vazia")
	endif
	If cTpOperNF == "S" //NF de Saida
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa NF de Saida         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PreNFSaida(cArqv,nHdl,c_Enter,nLevelLog,aCabecNF,aItensNF,cCancelaNF,cNumeroNF,cSerieNF,cCliForNF,cLojaNF,cTipDocNF,dDtESNF,cEspecieNF,cNumeroPDV,nD2DOC,nD2SERIE,nD2PDV,nD2ORIGLAN,dDtEmiNF,cSitDocNF,cCodSat,cNFID)
		
	Else //NF de Entrada
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa NF de Entrada       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PreNFEntra(cArqv,nHdl,c_Enter,nLevelLog,aCabecNF,aItensNF,cCancelaNF,cNumeroNF,cSerieNF,cCliForNF,cLojaNF,cTipDocNF,dDtESNF,dDtEmiNF,cSitDocNF,cNumeroPDV,cNFID)
		
	EndIf
	
next nInd

//Fecha o arquivo de LOG Temporario
FClose(nHdl)

Return   

//---------------------------------------------------------------------------------
/*/{Protheus.doc} TSFGrvCad
Gravacao de cadastros na Base de dados do Protheus

@author Simone dos Santos de Oliveira
@since  19.07.2011
@version 1.0 

@param  cConteudo 		Conteudo do campo passado pelo TXT
@param  cVDefault		Valor a ser gravado no campo caso o nao seja 
						informado um valor no TXT 

@obs 		Funcao utilizada para verificar se foi informado algum valor no 
			primeiro parametro (atraves do arquivo TXT a ser importado para 
			o Protheus), caso seja informado um valor, o mesmo sera gravado 
			no devido campo, senao  sera levado o valor informado no segundo parametro.  		
/*/
//---------------------------------------------------------------------------------
Function TSFGrvCad(cConteudo,cVDefault) 

Local cValFinal	:= ""

If !Empty(cConteudo)
	cValFinal := cConteudo
Else
	cValFinal := cVDefault
EndIf 
           

Return (cValFinal)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TSFProcGrv³ Autor ³ Alberto Deviciente    ³ Data ³11/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa a gravacao na base de dados do Protheus           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFProcGrv(c_Emp,c_Fil,cFileMsg,lMultEmp)
Local lRet := .T.

//Verifica a estrutura do campo FILIAL configurado p/ o Grupo de Empresa em questao
lRet := TSFValidFil(cFileMsg,c_Emp,@c_Fil,lMultEmp)

if lRet
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processa a gravacao de PARTICIPANTES (Reg 0150) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TSFReg0150(c_Emp,c_Fil,cFileMsg)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processa a gravacao de Produtos (Reg 0200)      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TSFReg0200(c_Emp,c_Fil,cFileMsg)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processa a gravacao de Inventario (Reg H010)    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TSFRegH010(c_Emp,c_Fil,cFileMsg)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava NF e Livro Fiscal ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MemoWrite(cFileMsg,"Gerando Livro Fiscal. Empresa: " + c_Emp + " Filial: " + c_Fil)
	SPGravaNf(c_Emp,c_Fil)
	GravaRDZ()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera complementos das NF's se houver            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TSFNFCompl()
	
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa ³TSFValidFil³ Autor ³ Alberto Deviciente    ³ Data ³10/08/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida a estrutura da filial informada no arquivo TXT.     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFValidFil(cFileMsg,cEmpr,cFil,lMultEmp)
Local lRet 		  := .T.
Local cGpEmpLayOut:= ""
Local nTamFILIAL  := 0
Local nTamLayEmp  := 0
Local nTamLayUni  := 0
Local nTamLayFil  := 0
Local aEstrutFil  := {}
Local aSM0Estrut  := {}
Local cFilAux 	  := ""

//Abre o SM0 caso nao esteja aberto ainda
if Select("SM0") == 0
	MyOpenSm0Ex()
endif

aSM0Estrut := FWLoadSM0()

if lMultEmp
	nTamFILIAL := FWSizeFilial(cEmpr)
	
	if nTamFILIAL > 2
		aEstrutFil := StrTokArr(cFil,";")
		if len(aEstrutFil) <> 3
			MemoWrite(cFileMsg,"Totvs Sped Services - Internal error: Estrutura da Filial: " + cFil + " informada no arquivo é inválida.")
			lRet := .F.
		else
			cGpEmpLayOut := FWSM0Layout(cEmpr)
			nTamLayEmp := At("U",cGpEmpLayOut)-1
			nTamLayUni := At("F",cGpEmpLayOut)-1-nTamLayEmp
			nTamLayFil := nTamFILIAL-nTamLayEmp-nTamLayUni
			
			aEstrutFil[1] := PadR(aEstrutFil[1],nTamLayEmp)
			aEstrutFil[2] := PadR(aEstrutFil[2],nTamLayUni)
			aEstrutFil[3] := PadR(aEstrutFil[3],nTamLayFil)
			
			cFilAux := aEstrutFil[1]+aEstrutFil[2]+aEstrutFil[3]
			
			if Ascan(aSM0Estrut,{|x| x[1]+RTrim(x[2]) == cEmpr+RTrim(cFilAux)}) == 0
				MemoWrite(cFileMsg,"Totvs Sped Services - Internal error: Grupo de Empresa: " + cEmpr + " ou Filial: " + cFil + " não encontrado no arquivo de empresas [SIGAMAT] do ambiente ["+GetEnvServer()+"].")
				lRet := .F.
			else
				cFil := cFilAux
			endif
		endif
	elseif len(cFil) > 2
		MemoWrite(cFileMsg,"Totvs Sped Services - Internal error: Grupo de Empresa: " + cEmpr + " ou Filial: " + cFil + " inválida.")
		lRet := .F.
	endif
else
	if Ascan(aSM0Estrut,{|x| x[1]+RTrim(x[2]) == cEmpr+RTrim(cFil)}) == 0
		MemoWrite(cFileMsg,"Totvs Sped Services - Internal error: Grupo de Empresa: " + cEmpr + " ou Filial: " + cFil + " não encontrado no arquivo de empresas [SIGAMAT] do ambiente ["+GetEnvServer()+"].")
		lRet := .F.
	endif
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³ Alberto Deviciente   ³ Data ³11/Ago/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TSF (Totvs Sped Fiscal)                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyOpenSM0Ex()

dbUseArea(.T.,, "sigamat.emp", "SM0", .T., .F.)
If !Empty(Select("SM0"))
	dbSetIndex("sigamat.ind")
EndIf

//-----------------------------------------------------------------------
/*/{Protheus.doc} GenGrvLog
Grava arquivo de logs Genericos

@param  cDirLog 		Diretorio a ser gravado o arquivo
@param  cArqLog			Nome do arquivo de log a ser criado
@param  cConteudo		Conteudo do log a ser gravado.


@author Simone dos Santos de Oliveira
@since  16.10.2012
@version 1.0 

@obs   		
/*/
//-----------------------------------------------------------------------
Function GenGrvLog(cDirLog,cArqLog,cConteudo)		

Local lContinua		:= .T.
Local nHdl			:= 0


if !( cDirLog == cDirProces )
	if !lIsDir(cDirLog) 
		if MakeDir( cDirLog ) <> 0 //Se ocorreu erro ao tentar criar o diretorio		
			UserException("Ocorreu erro ao tentar criar o diretorio: "+cDirLog)
			lContinua := .f.
		endif
	EndIf               
endif	

if lContinua .And. File(cDirLog+cArqLog)
	//nHdl := FOpen(cDirLog+cArqLog)
	Ferase(cDirLog+cArqLog)
	sleep(2000)
	nHdl := FCreate(cDirLog+cArqLog)
else
	nHdl := FCreate(cDirLog+cArqLog)	
endIf                               

if	nHdl == 0
	UserException("Ocorreu erro ao tentar criar o diretorio: "+cDirLog)
	lContinua := .f.
endif
	                    
if lContinua
	TSFGrvLog(cDirLog+cArqLog, cConteudo, nHdl)
endif

//Fecha o arquivo de LOG
FClose(nHdl)           

Return


Static Function VerProc(cArqProc,cErro)

Local cDirAbort  := "\TSF_AUTOPRT\ABORTED\"	//Diretorio para copiar os arquivos que foram abortados
Local cArqOrig	 := cArqProc
Local cArqDest   := "" 
Local lCopied 	 := .F.                                              
Local nX		 := 1 

Default cArqProc :=""
Default cErro	 :=""

if !ExistDir(cDirAbort)
	if Makedir(cDirAbort) <> 0
		conout("Nao foi possivel criar o diretorio: "+cDirAbort)
		Return
	endif
endif 
       
if "GRIDC0005" $ cErro 
	cArqDest := StrTran(cArqProc,"\TSF_AUTOPRT\PROCESSING\","\TSF_AUTOPRT\LOAD\")	
	Conout("cArqOrig: "+cArqOrig)
	Conout("cArqDest: "+cArqDest)	
else
	cArqDest := StrTran(cArqProc,"\TSF_AUTOPRT\PROCESSING\","\TSF_AUTOPRT\ABORTED\")
endif

if !File(cArqOrig)
	Return
endif 

//Fecha Area do FT_FOpen
FT_FUSE()
sleep(2000)

lCopied := __CopyFile(cArqOrig, cArqDest) 

if lCopied
	
	//Apaga o Arquivo TXT da pasta de Origem
	For nX:= 1 to 3
		if FERASE(cArqOrig) == -1
			conout("Nao foi possivel excluir o arquivo: "+cArqOrig) 
			Conout("Erro na eliminação do arquivo " + STR(FERROR()))			
			Sleep(3000)
		else
			Exit	
		endif                                                       
	Next Nx			
Endif
return

//Funções criadas para não ocorrer erro na utilização de multiplas empresas e liberação do dicionário
User Function MyLock(cNome)
	Local cPath := "\semaforo\"+upper(cNome)+".lck"
	Local lRet := ""
	Local nHdl := 0

	If !File(cPath)
		While nHdl <= 0
			nHdl := FCreate(cPath)
			sleep(500)
			FClose(nHdl)
			sleep(300)
		EndDo
		lRet := .T.
	Else
		lRet := .F.
	EndIf	
Return lRet
           
User Function MyUnLock(cNome)
	Local cPath := "\semaforo\"+upper(cNome)+".lck"
	Local lRet := .T.
	Local nHdl := -1
	
	If File(cPath)
		While nHdl < 0
			nHdl := FErase(cPath)
			Sleep(300)
		EndDo
		lRet := .T.
	Else
		lRet := .T.
	EndIf
	
Return lRet
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SitDocNFe³ Autor ³  Fernando Bastos       ³ Data ³ 29/07/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Situacao da Nota to utilizada no Protheus        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Codigo da Nota                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SitDocNFe(cCodNF,cModNF)

Local 		cSit	 :=	""

DEFAULT	cCodNF	 :=	"00" // Default da Situacao da Nota Fiscal 
DEFAULT 	cModNF	 :=	"55" // Default do modelo da nota 


If cModNF $ "55|65|57|59"
	Do Case
		Case Alltrim(cCodNF)=="00" 
			cSit	:= "100"				//00 Documento regular		
		Case Alltrim(cCodNF)=="01"	
			cSit	:= "100"				//01 Documento regular extemporâneo
		Case Alltrim(cCodNF)=="02"
			cSit	:= "101"				//02 Documento cancelado	
		Case Alltrim(cCodNF)=="03"
			cSit	:= "101"				//Documento cancelado extemporâneo
		Case Alltrim(cCodNF)=="04"
			cSit	:= "302"				//NFe denegada	
		Case Alltrim(cCodNF)=="05"	
			cSit	:= "102"				//Nfe – Numeração inutilizada
		Case Alltrim(cCodNF)=="06"
			cSit	:= "100"				//Documento Fiscal Complementar	
		Case Alltrim(cCodNF)=="07"
			cSit	:= "100"				//Documento Fiscal Complementar extemporâneo
		Case Alltrim(cCodNF)=="08"
			cSit	:= "100"				//Documento Fiscal emitido com base em Regime Especial ou Norma Específica
	EndCase
Else
	cSit	:= ""
Endif

Return cSit
