#include "protheus.ch"
#include "quicksearch.ch"
#include "LOJQ010.ch"

QSSTRUCT LOJQ010 DESCRIPTION STR0001 MODULE 12 //"Orcamentos em Aberto"

QSMETHOD INIT QSSTRUCT LOJQ010

	QSTABLE "SL1" JOIN "SA1" ON "L1_CLIENTE = A1_COD AND L1_LOJA = A1_LOJA"	
	
	/* 
		Indices para pesquisa
	*/
	QSPARENTFIELD "L1_NUM"             INDEX ORDER 1
	QSPARENTFIELD "A1_COD", "A1_LOJA"  INDEX ORDER 1 SET RELATION TO "L1_CLIENTE","L1_LOJA" LABEL STR0002 //"Codigo Cliente"
	QSPARENTFIELD "A1_NOME"            INDEX ORDER 2 SET RELATION TO "L1_CLIENTE","L1_LOJA" WITH "A1_COD","A1_LOJA" LABEL STR0003 //"Nome Cliente"
	
	/* 
		Campos Apresentados
	*/
	QSFIELD "L1_NUM"  LABEL STR0004 , "L1_VLRTOT","L1_EMISSAO", "L1_DTLIM" //"Orcamento"
	QSFIELD "A1_NOME" LABEL STR0005 // "Nome do Cliente"
	
	/* 
		Acoes Relacionadas
	*/
	QSACTION MENUDEF "LJ7Venda" OPERATION 2 LABEL STR0006 //"Visualizar Orcamento"
	
	/* 
		Filtros
	*/
	QSFILTER STR0007 WHERE "L1_DOC = '' AND L1_EMISSAO = '"+DTOS(Date())+"'      AND L1_DTLIM >= '"+DTOS(Date())+"'" //"Emitidos no Dia Atual"
	QSFILTER STR0008 WHERE "L1_DOC = '' AND L1_EMISSAO > '"+DTOS(Date())+"' - 7  AND L1_DTLIM >= '"+DTOS(Date())+"'" //"Emitidos nos Ultimos 7 dias"
	QSFILTER STR0009 WHERE "L1_DOC = '' AND L1_EMISSAO > '"+DTOS(Date())+"' - 15 AND L1_DTLIM >= '"+DTOS(Date())+"'" //"Emitidos nos Ultimos 15 dias"
	QSFILTER STR0010 WHERE "L1_DOC = '' AND L1_EMISSAO > '"+DTOS(Date())+"' - 30 AND L1_DTLIM >= '"+DTOS(Date())+"'" //"Emitidos nos Ultimos 30 dias"
	
Return




 
