#include "GAVM009.ch"
#include "protheus.ch"
#include "fileio.ch"

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Códigos de Condições Financeiras que possuem quebra                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#define _CNDFIQBR "01|04|11|12|08"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tipos de Entidades para primeira posicao da capa de PF (_PFENTIDADE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

#define _EJUNCONTRA	"1" // Juncao de Contratos
#define _ECONTRATO	"2" // Contrato
#define _EJUNASSUN	"3" // Juncao de Assuntos
#define _EASSUNTO	"4" // Assunto
#define _EJVIRTUAL	"5" // Junção de Assuntos Virtual

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posições dos elementos do array com os dados da capa de pré-fatura³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

#define _PFTAMARRAY	25

#define _PFENTIDADE	1 // Ver definicao acima
#define _PFCODENT	2 // Codigo da entidade
#define _PFSEQUEN	3 // Sequencia da pre-fatura
#define _PFCODCLI	4 // Codigo do Cliente
#define _PFLOJA		5 // Loja do Cliente
#define _PFCONTATO	6 // Contato
#define _PFVLRAPON	7 // Valor dos Apontamentos
#define _PFVLRDESP	8 // Valor das Despesas
#define _PFVLREVCO	9 // Valor dos Eventos Contratuais
#define _PFVLRCFIN	10	// Valor obtido na condição financeira
#define _PFSEPARA	11 // Define se separa apontamentos e despesas
#define _PFRECHONO	12 // Array com recnos de apontamento de honorarios
#define _PFRECDESP	13 // Array com recnos de apontamento de despesas
#define _PFRECEVCO	14 // Array com recnos de apontamento de eventos
#define _PFMOEDA	15 // Moeda da pre-fatura
#define _PFCNDPAG	16 // Condiçao de pagamento da pre-fatura
#define _PFDSCCFI	17 // Desconto de Condição Financeira
#define _PFCONTRA	18 // Número do contrato + versao (array no caso de pre-fat. gerada por junção de contratos)
#define _PFDTINI	19 // Data inicial para seleção de apontamentos (array no caso de pre-fat. gerada por junção)
#define _PFDTFIM	20 // Data final para seleção de apontamentos (array no caso de pre-fat. gerada por junção)
#define _PFCUSTOS	21 // "1" - Separa despesas/honorários; "2" - Agrupa todos apontamentos (FSC_CUSTOS)
#define _PFNFAT		22 // .T. se existe contrato não fatura na pré-fatura (para geração de pré zerada)
#define _PFASSUNT	23 // Array com os assuntos que não estão amarrados a nenuma junção (provisório)
#define _PFRECSFS4	24 // Array com os dados para atualização da tabela FS4 (cond. financeiras)
#define _PFVLRREAL	25 // Valor real dos apontamentos (sem retificacoes)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posições dos elementos do array de controle de pre-fatura         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

#define _CTTAMARRAY	19

#define _CTENTIDADE	1 // Ver definicao acima
#define _CTCODENT	2 // Codigo da entidade
#define _CTSEQUEN	3 // Sequencia do registro
#define _CTCONTRATO	4 // Codigo do Contrato
#define _CTASSUNTO	5 // Codigo do Assunto
#define _CTCONTATO	6 // Contato
#define _CTDTINI	7 // Data Inicial do Período
#define _CTDTFIM	8 // Data Final do Período
#define _CTCONDFIN	9 // Condição Financeira
#define _CTVLRAPON	10	// Valor dos Apontamentos
#define _CTVLRDESP	11 // Valor das Despesas
#define _CTVLREVCO	12	// Valor dos Eventos Contratuais
#define _CTVLRCFIN	13 // Valor obtido na condição financeira
#define _CTVLRREFE	14 // Valor de referencia para cálculo de condição financeira
#define _CTDSCCFI	15 // Desconto de Condição Financeira
#define _CTSTATUS	16 // Status do contrato ou do assunto quando da geração da pre-fatura
#define _CTVLRREAL	17 // Valor Real dos apontamentos (sem retificações)
#define _CTHRREAL	18 // Horas reais dos apontamentos
#define _CTHRPFAT	19 // Horas pre-faturadas dos apontamentos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posições dos elementos do array com os dados de impostos		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

#define _ITAMARRAY	6

#define _IIRRF		1 // Elemento com o valor do IRRF
#define _IISS		2 // Elemento com o valor do ISS
#define _IINSS		3 // Elemento com o valor do INSS
#define _ICSLL		4 // Elemento com o valor do CSLL
#define _IPIS		5 // Elemento com o valor do PIS
#define _ICOFINS	6 // Elemento com o valor do COFINS

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posições dos elementos do array com o retorno da cond. financeira ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

#define _CFTAMARRAY	9

#define _CFVLRAPON	1 // Elemento com o valor dos apontamentos de honorarios
#define _CFVLRDESP	2 // Elemento com o valor das despesas
#define _CFVLREVCO	3 // Elemento com o valor dos eventos contratuais
#define _CFRECAPON	4 // Elemento (array) com os recnos,cod.de retificacao e saldo dos apontamentos de honorarios (FSL)
#define _CFRECDESP	5 // Elemento (array) com os recnos das despesas (FSI)
#define _CFRECEVCO	6 // Elemento (array) com os recnos dos eventos contratuais (FSR)
#define _CFASSUNTOS	7 // Elemento (array) com os códigos e valores dos assuntos
#define _CFVLRCFIN	8 // Elemento com o valor da condicao financeira
#define _CFRECSFS4	9 // Elemento (array) com recnos, valores e datas para atualização do FS4 (cond.financ.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posições dos elementos do array com os dados dos assuntos de contr³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

#define _ASTAMARRAY 	9

#define _ASCODIGO	1 // Código do assunto
#define _ASCONTRA	2 // Codigo do contrato
#define _ASVLRAPON	3 // Valor dos apontamentos
#define _ASVLRDESP	4 // Valor das despesas
#define _ASVLREVCO	5 // Valor dos eventos contratuais
#define _ASVLRCFIN	6 // Valor da cond. financeira
#define _ASVLRREAL	7 // Valor real dos apontamentos (sem retificacoes)
#define _ASHRREAL	8 // Qtde de horas reais dos apontamentos (sem retificacoes)
#define _ASHRPFAT	9 // Qtde de horas faturadas (com retificacoes)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posições dos elementos do array com os dados p/atualizar FS4      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

#define _FSTAMARRAY 	4

#define _FS4RECNO	1 // Recno do registro
#define _FS4VLRCFI	2 // Valor dos apontamentos
#define _FS4HORCFI	3 // Quantidade de Horas
#define _FS4DATFAT	4 // Data da fatura

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posições dos elementos do array com os dados de apont./retificac. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#define _RETAMARRAY	6

#define _RERECNO	1 // Recno do apontamento
#define _RERETAUT	2 // Codigo da retificacao automatica
#define _REVLRAUT	3 // Valor da retificacao automatica
#define _RERETDSC	4 // Codigo da retificacao por desc. contratual
#define _REVLRDSC	5 // Valor da retificacao de desc. contratual
#define _REAPPRIM	6 // Define se e apontamento primario

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVM009   ºAutor  ³Alexandre B. Silva  º Data ³  22/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de geração de  pré-faturas.                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVM009

Local aArea := BMKArea("SED")

//Grupo de perguntas iniciais
Local cPerg := "GVM09N"

// Estrutura do arquivo temporario
Local aStruTmp := { 	{ "OK", "C", 2, 0 },;
							{ "ENTIDADE", "C", 18, 0 },;
							{ "CODIGO", "C", TamSX3("FSC_CODIGO")[1], 0 },;
							{ "DESCRICAO", "C", TamSX3("FSC_DESCRI")[1], 0 },;
							{ "CLIENTE", "C", TamSX3("A1_COD")[1], 0 },;
							{ "LOJA", "C", TamSX3("A1_LOJA")[1], 0 },;
							{ "ALIAS", "C", 3, 0 },;
							{ "NUMREC", "N", 12, 0} }
							
// Nomes e descricoes dos campos que vao para o markbrowse
Local aDescTmp	:= { 	{ "OK", "", "" },;
							{ "ENTIDADE", "", STR0044 },; // "Entidade"
							{ "CODIGO", "", STR0045 },; // "Código"
							{ "DESCRICAO", "", STR0046 },; // "Descrição"
							{ "CLIENTE", "", STR0047 },; // "Cliente"
							{ "LOJA", "", STR0048 } } // "Loja"
							
Local cArqTmp	:= "" // Arquivo temporario
Local cIndTmp	:= "" // Indice temporario
Local cQuery	:= "" // Variavel para query

Local lGVM09INI	:= ExistBlock("GVM09INI")
Local lGVM09FIN	:= ExistBlock("GVM09FIN")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina := MenuDef()

PRIVATE cCadastro := STR0005   // // //"Manutenção de Pré-Faturas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o tamanho dos DIALOG's padrões para todas as opções   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize := MsAdvSize( .T. , SetMDIChild() )  // Define e utilização de janela padrão Microsiga

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega variaveis de definicao das naturezas                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cNatHon	:= GetNewPar("MV_GAVNTHO","") // Natureza padrão para honorários
Private cNatDes	:= GetNewPar("MV_GAVNTDE","") // Natureza padrão para despesas

Private cMarcaBrw	:= "" // Marca do browse
Private nTipoHon	:= 0 // Tipo de apontamentos a gerar. Tem que ser private.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se as naturezas estao cadastradas como parametros   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SED->(DbSetOrder(1))

If Empty(cNatHon)
	
	MsgStop(STR0006)  //"O Parâmetro MV_GAVNTHO(Natureza de Honorários) não está cadastrado. A rotina não prosseguirá."
	
ElseIf !SED->(DbSeek(xFilial("SED")+cNatHon))
	
	MsgStop(STR0007 + cNatHon + STR0008)  //"O código "###", informado no parâmetro MV_GAVNTHO (Honorários), não existe no cadastro de Naturezas."
	
ElseIf Empty(cNatDes)
	
	MsgStop(STR0009)  //"O Parâmetro MV_GAVNTDE(Natureza de Despesas) não está cadastrado. A rotina não prosseguirá."
	
ElseIf !SED->(DbSeek(xFilial("SED")+cNatDes))
	
	MsgStop(STR0007 + cNatDes + STR0010)  //"O código "###", informado no parâmetro MV_GAVNTDE (Despesas), não existe no cadastro de Naturezas."
	
ElseIf Pergunte(cPerg,.T.)
	
	If lGVM09INI
		ExecBlock( "GVM09INI",.F.,.F.)
	EndIf

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis utilizadas para parametros                                           ³
³ mv_par01        //  Cliente De                                                 ³
³ mv_par02        //  Loja    De                                                 ³
³ mv_par03        //  Cliente Ate                                                ³
³ mv_par04        //  Loja Ate                                                   ³
³ mv_par05        //  Contrato De                                                ³
³ mv_par06        //  Contrato Ate                                               ³
³ mv_par07        //  Marca Todos: 1 - Sim, 2 - Nao                              ³
³ mv_par08        //  Tipo de Apont.: 1 - Honorários, 2 - Despesas, 3 - Ambos   ³
*/
// Executa query para filtrar os registros de acordo com os parametros
//  	cMoedaP := str(mv_par11,1)
	nTipoHon := mv_par08

	cQuery := "SELECT	DISTINCT "
	cQuery += "			'Junção de Contrato' ENTIDADE, "
	cQuery += "			FTH_CODIGO CODIGO, "
	cQuery += "			FTH_DESCRI DESCRI, "
	cQuery += "			FTH_CODCLI CLIENTE, "
	cQuery += "			FTH_LOJA LOJA, "
	cQuery += "			'FTH' ALIAS, "
	cQuery += "			R_E_C_N_O_ NUMREC "
	cQuery += "  FROM " + RetSqlName("FTH") + " "
	cQuery += " WHERE FTH_FILIAL = '" + xFilial("FTH") + "' "
	cQuery += "   AND FTH_CODCLI BETWEEN '" + mv_par01 + "' AND '" + mv_par03 + "' "
	cQuery += "   AND FTH_LOJA BETWEEN '" + mv_par02 + "' AND '" + mv_par04 + "' "
	cQuery += "   AND FTH_CODIGO IN (SELECT DISTINCT FSH_CODIGO "
	cQuery += "					  			  FROM " + RetSqlName("FSH") + " "
	cQuery += "								  WHERE FSH_FILIAL = '" + xFilial("FSH") + "' "
	cQuery += "				 				    AND FSH_CONTRA BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
	cQuery += "                          AND D_E_L_E_T_ = ' ' ) "
	If nTipoHon != 3 // Somente honorários ou despesas, só pode trazer custos "ISOLADOS"
		cQuery += "   AND FTH_CUSTOS = '1' "
	EndIf
	cQuery += "   AND D_E_L_E_T_ = ' ' "
	cQuery += " UNION "
	cQuery += "SELECT	DISTINCT "
	cQuery += "			'Contrato' ENTIDADE, "
	cQuery += "			FSC_CODIGO CODIGO, "
	cQuery += "			FSC_DESCRI DESCRI, "
	cQuery += "			FSC_CODCLI CLIENTE, "
	cQuery += "			FSC_LOJA LOJA, "
	cQuery += "			'FSC' ALIAS, "
	cQuery += "			R_E_C_N_O_ NUMREC "
	cQuery += "  FROM " + RetSqlName("FSC") + " FSC "
	cQuery += " WHERE FSC.FSC_FILIAL = '" + xFilial("FSC") + "' "
	cQuery += "   AND FSC.FSC_CODIGO BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
	cQuery += "   AND FSC_CODCLI BETWEEN '" + mv_par01 + "' AND '" + mv_par03 + "' "
	cQuery += "   AND FSC_LOJA BETWEEN '" + mv_par02 + "' AND '" + mv_par04 + "' "
	cQuery += "   AND NOT EXISTS (SELECT FSH_CODIGO "
	cQuery += "					  		  FROM " + RetSqlName("FSH") + " "
	cQuery += "						    WHERE FSH_FILIAL = '" + xFilial("FSH") + "' "
	cQuery += "				 			   AND FSH_CONTRA = FSC.FSC_CODIGO "
	cQuery += "                      AND D_E_L_E_T_ = ' ' ) "
	cQuery += "   AND FSC.FSC_SEQ = ' ' "
	If nTipoHon != 3 // Somente honorários ou despesas, só pode trazer custos "ISOLADOS"
		cQuery += "   AND FSC.FSC_CUSTOS = '1' "
	EndIf
 	cQuery += "   AND FSC.FSC_STATUS <> '4' " //Nao trata contratos "Encerrados"
//	cQuery += "   AND FSC.FSC_CONDFI BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' " //Filtra as Cond Financeiras
//	cQuery += "   AND FSC.FSC_MOEDA = '" + cMoedaP + "' "
	cQuery += "   AND D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY ENTIDADE, CODIGO "

	cQuery := ChangeQuery(cQuery)
	
	If Select("TMPQRY") > 0
		TMPQRY->(DbCloseArea())
	EndIf
	
	DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"TMPQRY",.F.,.T.)
	TcSetField("TMPQRY","NUMREC","N",12,0)
	
	// Cria arquivo temporário para markbrowse
	If Select("TMPPFA") > 0
		TMPPFA->(DbCloseArea())
	EndIf
	
	cArqTmp := CriaTrab(aStruTmp,.T.)
	DbUseArea(.T.,,cArqTmp,"TMPPFA")
	cIndTmp := CriaTrab(Nil,.F.)
	IndRegua("TMPPFA",cIndTmp,"ENTIDADE+CODIGO",,.T.,STR0049) // "Gerando arquivo temporário"

	// Alimenta arquivo do markbrowse

	cMarcaBrw := GetMark()

	TMPQRY->(DbGoTop())
	TMPQRY->(DbEval( { || 	TMPPFA->(RecLock("TMPPFA",.T.)),;
									TMPPFA->OK			:= If(mv_par07==1,cMarcaBrw,""),; // Marca todos sim/nao
									TMPPFA->ENTIDADE	:= TMPQRY->ENTIDADE,;
									TMPPFA->CODIGO		:= TMPQRY->CODIGO,;
									TMPPFA->DESCRICAO	:= TMPQRY->DESCRI,;
									TMPPFA->CLIENTE		:= TMPQRY->CLIENTE,;
									TMPPFA->LOJA		:= TMPQRY->LOJA,;
									TMPPFA->ALIAS		:= TMPQRY->ALIAS,;
									TMPPFA->NUMREC		:= TMPQRY->NUMREC,;
									TMPPFA->(MsUnlock()) } ) )
									
	TMPQRY->(DbCloseArea())

	TMPPFA->(DbGoTop())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MarkBrow("TMPPFA","OK",,aDescTmp,,cMarcaBrw,"GVM009MAll()",,,,"GVM009Mark()")

	If lGVM09FIN
		ExecBlock( "GVM09FIN",.F.,.F.)
	EndIf

	TMPPFA->(DbCloseArea())

	If File(cIndTmp+OrdBagExt())
		FErase(cIndTmp+OrdBagExt())
	EndIf

	If File(cArqTmp+".DBF")
		FErase(cArqTmp+".DBF")
	EndIf
	
EndIf

BMKArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM009MAll  ³ Autor ³ Alexandre B. Silva    ³ Data ³ 08/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava marca no campo OK, de todos os registros do Browse      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM003MAll()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Advocaticia                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM009MAll()

Local aAreaTMP	:= TMPPFA->(GetArea())

TMPPFA->(DbGoTop())

While !TMPPFA->(Eof())
	
	GVM009Mark()
	
	TMPPFA->(DbSkip())
	
Enddo

RestArea(aAreaTMP)

MarkBRefresh()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM009Mark  ³ Autor ³ Alexandre B. Silva    ³ Data ³ 08/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava marca no campo OK, do registro atual do Browse          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM009Mark()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Advocaticia                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM009Mark()

Local cMarca 	:= ThisMark()
Local nTamOK	:= TamSX3("FSP_OK")[1]

TMPPFA->(RecLock("TMPPFA",.F.))

If TMPPFA->(IsMark("OK",cMarca))
	
	TMPPFA->OK := Space(nTamOK)
	
Else
	
	TMPPFA->OK := cMarca
	
EndIf

FSP->(MsUnlock())
	
MarkBRefresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009Vis  | Autor ³ Alexandre B. Silva  ³ Data ³08/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualiza entidade geradaora de pre-fatura                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM009Vis()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM009Vis

Local cBkpCad := cCadastro

If TMPPFA->ALIAS == 'FTH' // Juncção de contrato

	// Defines para compatibilização com a funcao de visualizacao
	#DEFINE _OPVISUAL 	nOpc == 2 //Visualização
	#DEFINE _OPINCLUI 	nOpc == 3 //Inclusão
	#DEFINE _OPALTERA 	nOpc == 4 //Alteração
	#DEFINE _OPDELETA 	nOpc == 5 //Exclusão
	
	cCadastro := STR0050 // "Visualização de Junções de Contratos"
	
	FTH->(DbOrderNickName("FTH_CODIGO"))
	FTH->(DbSeek(xFilial("FTH")+TMPPFA->CODIGO))
	
	GVM010Man('FTH',FTH->(Recno()),2)

Else // Contrato

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Logico para definição de chamada de rotina automática        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private lG009Auto := .F.
	Private cTitulo := STR0051 // "Visualização de Contratos"

	cCadastro := STR0051 // "Visualização de Contratos"

	FSC->(DbOrderNickName("FSC_CODIGO"))
	FSC->(DbSeek(xFilial("FSC")+TMPPFA->CODIGO))
	
	GVA009Vis('FSC',FSC->(Recno()),2)	

EndIf

cCadastro := cBkpCad

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009Pesq | Autor ³ Alexandre B. Silva  ³ Data ³28/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz pesquisa no arquivo temporario                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM009Pesq()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM009Pesq

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009Gera   ³Autor ³  Alexandre B. Silva  ³Data³ 23/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela para informacao dos parametros e confirmacao da gerac.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GVM009Gera

Local oProcess
Local lGera		:= .T.
Local aSelecTmp	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definição de variáveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cPerg	 := 'GVM09M' // Pergunta padrão (SX1).
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis utilizadas para parametros                                           ³
³ mv_par01        //  Tipo de Cond.Financeira (Branco=Todas)                     ³
³ mv_par02        //  Aplica Retificacao Autom.  (1=Sim,2=Nao)                   ³
³ mv_par03        //  Data limite para visão de apontamentos (Branco=dDataBase)  ³
³ mv_par04        //  Seleciona Moeda (1=Sim,2=Nao)                              ³
³ mv_par05        //  Moeda a ser utilizada (de 1 a 5), se mv_par10 = 1          ³
³ mv_par06        //  Respeita periodo de faturamento (1=Sim,2=Nao)              ³
³ mv_par07        //  Gera Controle de Etapas    (1=Sim,2=Nao)                   ³
³ mv_par08        //  Etapas p/PF S/Vlr.Financ.  (1=Sim,2=Nao)                   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

// Verifica qtde de registros selecionados
TMPPFA->(DbGoTop())

TMPPFA->(DbEval( 	{ || aAdd(aSelecTmp,{TMPPFA->ALIAS,TMPPFA->CODIGO,TMPPFA->NUMREC}) },;
						{ || TMPPFA->OK == cMarcaBrw } ) )

If Len(aSelecTmp) == 0 // Não selecionou nenhum registro

	MsgStop(STR0052) // "Selecione ao menos um registro para geração da(s) Pré-Fatura(s)"

ElseIf Pergunte(cPerg,.T.)

		oProcess:=	MsNewProcess():New({|| GVM009Proc(oProcess,aSelecTmp) })
		oProcess:Activate()
		
EndIf

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009Proc   ³Autor ³  Alexandre B. Silva  ³Data³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicia processamento dos Contratos Filtrados               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GVM009Proc(oProcess,aSelecTmp)

Local aArea			:= GetArea()
Local aPreFatura	:= {} // Array de capas de pré-fatura
Local aContPFat		:= {} // Array de controle das pre-faturas
Local aVarAux		:= {} // Array auxiliar para algumas rotinas
Local nIndTrb1		:= 0
Local nIndTrb2 		:= 0
Local nIndContra	:= 0 // Indice para array de contratos (só para tratamento de junçoes de contratos)
Local nLenPFat 		:= 0
Local nLenCtPFat	:= 0
Local nLenContra	:= 0 // Var. p/ controle do For para contratos de junçoes
Local nRecFSC		:= 0 // Var. para guardar o recno do contrato atual durante a seleção
Local dDataIni		:= cTod("  /  /  ") // Variável para guardar as datas iniciais dos períodos de faturamento
Local dDataFim		:= cTod("  /  /  ") // Variável apra guardar as datas finais dos períodos de faturamento
Local cSeqEnt		:= "" // Variável para controlar a sequncia de registros de pré-fatura
Local nPosCont		:= 0 // Controle de posicionamento para array de controle de pre-faturas
Local nRecVigen		:= 0
Local cMoeda		:= If(mv_par04==1,Str(mv_par05,1),"12345") // Moedas válidas para seleção de contrato
Local dIniPFat		:= GetNewPar("MV_GAVDTPF",ctod("  /  /  "))
Local lJunAssunt	:= .F. // Variável para definir se o assunto possui ou nao juncao
Local nLoopSelec	:= 0
Local nLenSelec		:= Len(aSelecTmp)

Local cTipEnt		:= ""
Local aTmpAssunt	:= {}
Local aJVirtual		:= {}
Local cSeqAux		:= ""
Local aAreaAux		:= {}
Local cQryFS7		:= ""
Local cQryFSB		:= ""

Local nTentativa	:= 0
Local lContinua		:= .F.

Local lVerSemaf		:= .T. // Variavel de controle para qdo deve avaliar semaforos
Local aArqTrava		:= {} // Array para conter handles e nomes dos arquivos de semaforo para geração simultanea

Local aRecsFS4		:= {} // Array com recnos, valores e datas das condicoes financeiras que precisam ser atualizadas

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega variavel de data limite para visao dos apontamento   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private dDataVisao	:= If(!Empty(mv_par03),mv_par03,dDataBase)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz lock de chave para tratamento inicial de parametros   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While nTentativa++ < 50 .and. !lContinua

	If !(lContinua:=LockByName("GERAPFAT",.T.,.T.))
	
		If !(lContinua := MsgYesNoTimer(STR0053+CRLF+CRLF,; // "A Geração de Pré-Faturas está temporariamente bloqueada. Tenta novamente?"
													STR0054,5000) ) // "Bloqueio Temporário"

		  Exit

		EndIf
		
	EndIf
	
EndDo

If !lContinua

	Return Nil

EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona indices a serem utilizados  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTH->(DbOrderNickName("FTH_CODIGO")) // Cabeçalho de junção de contrato
FSH->(DbOrderNickName("FSH_CODIGO")) // Item de junção de contrato
FSC->(DbOrderNickName("FSC_CODCLI")) // Contrato
FT7->(DbOrderNickName("FT7_CODIGO")) // Cabeçalho de junçao de assunto
FS7->(DbOrderNickName("FS7_ASSUNT")) // Itens de Junção de assuntos
FSB->(DbOrderNickName("FSB_CONTRA")) // Assuntos
SA1->(DbSetOrder(1)) // Clientes

oProcess:SetRegua1(3)
oProcess:IncRegua1(STR0013,0) //"Andamento Global"
oProcess:SetRegua2(nLenSelec)

nIndTrb1 := 0

For nLoopSelec := 1 to nLenSelec

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona as juncoes de contratos ou contratos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	dDataIni := ctod("") // NOVO!
	
	oProcess:IncRegua2(STR0015) //  // //"Processando Contratos."
	
	lVerSemaf := .T.

	If aSelecTmp[nLoopSelec][1] == "FTH" // Junção de contrato
	
		FTH->(DbGoTo(aSelecTmp[nLoopSelec][3]))
					
		// Verifica se junção já foi incluida no array de capa
		If aScan(aPreFatura, { |x| AllTrim(x[_PFENTIDADE])+AllTrim(x[_PFCODENT]) == ;
			_EJUNCONTRA+AllTrim(FTH->FTH_CODIGO) } ) == 0 

			cSeqEnt	:= '000' // Reseta sequencia de pre-faturas 
			
			FSH->(DbSeek(xFilial("FSH")+FTH->FTH_CODIGO))
/*
			// Calcula data inicial de faturamento
			If nTipoHon != 2 // Nao e despesas
			
				dDataIni := GavDtUltPf(FSH->FSH_CONTRA)
				
			EndIf
*/
//			If Empty(dDataIni)
			
				If !Empty(dIniPFat)
				
					dDataIni := If(FTH->FTH_DTCRIA > dIniPFat,FTH->FTH_DTCRIA,dIniPFat)
					
				Else
				
					dDataIni := FTH->FTH_DTCRIA
					
				EndIf
				
//			EndIf

			// Chama função para cálculo da data final do período
			If mv_par06 == 1 // Respeita periodo de faturamento
			
				dDataFim		:= GVM009DatF(dDataIni,FTH->FTH_DIACOR,FTH->FTH_PERFAT)
				
			Else // Emite pre-faturas de tudo que houver em aberto
			
				dDataFim := dDataVisao
				
			EndIf
								
			// Enquanto a data final for menor ou igual à data limite de visão

			While dDataFim <= dDataVisao
			
				If lVerSemaf

					// Verifica semaforo para saber se a juncao nao esta sendo utilizada em outra geracao
					If !SemafOK(xFilial("FTH")+_EJUNCONTRA+FTH->FTH_CODIGO,aArqTrava)
					
						Exit // Nao pode utilizar a juncao, sai do While
						
					Else
					
						lVerSemaf := .F. // Retira a verificacao de semaforo, pois ja foi adicionado
						
					EndIf
					
				EndIf

				// Verificacao do perido atual
  				If mv_par06 == 2 .Or. ; // Nao respeita periodo
  					VerificaPer(_EJUNCONTRA,FTH->FTH_CODIGO,dDataIni,nTipoHon) // Verifica se já houve faturamento no período
		
					cSeqEnt	:= Soma1(cSeqEnt,3)
						
					// Adiciona contrato na capa
					aAdd(aPreFatura,Array(_PFTAMARRAY))
					
					nIndTrb1++
					
					aPreFatura[nIndTrb1][_PFENTIDADE]	:= _EJUNCONTRA
					aPreFatura[nIndTrb1][_PFSEQUEN]		:= cSeqEnt
					aPreFatura[nIndTrb1][_PFCODENT]		:= FTH->FTH_CODIGO
					aPreFatura[nIndTrb1][_PFCODCLI]		:= FTH->FTH_CODCLI
					aPreFatura[nIndTrb1][_PFLOJA]		:= FTH->FTH_LOJA
					aPreFatura[nIndTrb1][_PFCONTATO] 	:= FTH->FTH_CONTATO
					
					// Inicializa totalizadores
					aPreFatura[nIndTrb1][_PFVLRAPON]	:= 0
					aPreFatura[nIndTrb1][_PFVLRDESP]	:= 0
					aPreFatura[nIndTrb1][_PFVLREVCO]	:= 0
					aPreFatura[nIndTrb1][_PFVLRCFIN]	:= 0
					aPreFatura[nIndTrb1][_PFSEPARA]		:= .F.
					aPreFatura[nIndTrb1][_PFCNDPAG] 	:= FTH->FTH_CNDPAG
					aPreFatura[nIndTrb1][_PFRECHONO]	:= {}
					aPreFatura[nIndTrb1][_PFRECDESP]	:= {}
					aPreFatura[nIndTrb1][_PFRECEVCO]	:= {}
					aPreFatura[nIndTrb1][_PFDSCCFI]		:= 0
					aPreFatura[nIndTrb1][_PFCONTRA]		:= {}
					aPreFatura[nIndTrb1][_PFDTINI]		:= dDataIni
					aPreFatura[nIndTrb1][_PFDTFIM]		:= dDataFim
					aPreFatura[nIndTrb1][_PFCUSTOS]		:= FTH->FTH_CUSTOS
					aPreFatura[nIndTrb1][_PFNFAT]		:= .F. // Não faturado
					aPreFatura[nIndTrb1][_PFASSUNT]		:= {}
					aPreFatura[nIndTrb1][_PFRECSFS4]	:= {}
					aPreFatura[nIndTrb1][_PFVLRREAL]	:= 0.00
	
					FSH->(DbOrderNickName("FSH_CODIGO"))
					FSH->(DbSeek(xFilial("FSH")+FTH->FTH_CODIGO))
	
					While !FSH->(Eof()) .and. FSH->FSH_FILIAL+FSH->FSH_CODIGO == xFilial("FSH")+FTH->FTH_CODIGO
	
						nRecVigen := GavContrato(FSH->FSH_CONTRA,dDataFim)
	
						If nRecVigen == 0
						
							MsgStop(STR0016 + FSH->FSH_CONTRA) //"1 - erro contrato "
							Exit
							
						Else
						
							FSC->(DbGoTo(nRecVigen))
							
						EndIf	
						
						aPreFatura[nIndTrb1][_PFMOEDA] 	:= FSC->FSC_MOEDA
						
						// Trata parâmetro de condição financeira e status
						If (Empty(mv_par01) .or. FSC->FSC_CONDFI == mv_par01) .and. ;
							(!FSC->FSC_STATUS $ "1|4") .and. ;// Não trata minuta nem encerrado
							(FSC->FSC_MOEDA $ cMoeda) // Filtra Moedas
	
							aAdd(aPreFatura[nIndTrb1][_PFCONTRA],FSC->FSC_CODIGO + FSC->FSC_SEQ)
							
						EndIf
						
						FSH->(DbSkip())
						
					EndDo
					
				EndIf // Verificacao do periodo

				dDataIni	:= dDataFim + 1
				
				dDataFim	:= GVM009DatF(dDataIni,FTH->FTH_DIACOR,FTH->FTH_PERFAT)					
				
			EndDo
							
		EndIf // Juncao ja incluida ?
		
	Else // Contrato

		FSC->(DbGoTo(aSelecTmp[nLoopSelec][3]))

		// Verifica se o contrato pode emitir pre-faturas separadas por assuntos
		
		If (FSC->FSC_CONDFI $ _CNDFIQBR .or. mv_par02 == 2) .and. ; // Pertence às condições financeiras que possuem quebra
				FSC->FSC_TIPFAT == "1" // Condição "Ap. Reais" e Tipo de faturamento "Simples"
			
			// Percorre assuntos
			
			FSB->(DbSeek(xFilial("FSB")+FSC->FSC_CODIGO))
			
			While !FSB->(Eof()) .and. FSB->FSB_FILIAL + FSB->FSB_CONTRA == xFilial("FSB")+FSC->FSC_CODIGO
				
				// Verifica se o assunto faz parte de junção
				
				lJunAssunt := .F.

				If FS7->(DbSeek(xFilial("FS7")+FSB->FSB_CODIGO))
				
					// Faz a validacao de contrato, para nao termos problema com transferencia de assuntos
					While !FS7->(Eof()) .and. FS7->FS7_FILIAL + FS7->FS7_ASSUNT == xFilial("FS7")+FSB->FSB_CODIGO

						If (lJunAssunt := FS7->FS7_CONTRA == FSC->FSC_CODIGO)
						
							Exit
							
						EndIf
						
						FS7->(DbSkip())

					EndDo

				EndIf

				If lJunAssunt // Encontrou juncao

					// Verifica se junção já foi incluida no array de capa
					If aScan(aPreFatura, { |x| AllTrim(x[_PFENTIDADE])+AllTrim(x[_PFCODENT]) == ;
						_EJUNASSUN+AllTrim(FS7->FS7_CODIGO) } ) <= 0
						
						cSeqEnt	:= '000' // Reseta sequencia de pre-faturas 
/*		
						// Calcula data inicial de faturamento
						If nTipoHon != 2 // Nao e despesas
						
							dDataIni := GavDtUltPf(FSC->FSC_CODIGO)
							
						EndIf
						
						If Empty(dDataIni)*/
						
							If !Empty(dIniPFat)
							
								dDataIni := If(FSC->FSC_DTVIG > dIniPFat,FSC->FSC_DTVIG,dIniPFat)
								
							Else
							
								dDataIni := FSC->FSC_DTVIG
								
							EndIf
							
//						EndIf

						// Chama função para cálculo da data final do período
						If mv_par06 == 1 // Respeita periodo do contrato
						
							dDataFim		:= GVM009DatF(dDataIni,FSC->FSC_DIACOR,FSC->FSC_PERFAT)
							
						Else // Emite apenas uma pre-fatura de tudo que esta em aberto
						
							dDataFim := dDataVisao
							
						EndIf
											
						// Enquanto a data final for menor ou igual à data limite de visão
		
						While dDataFim <= dDataVisao 
						
							nRecVigen := GavContrato(FSC->FSC_CODIGO,dDataFim)
		
							If nRecVigen == 0
							
								MsgStop(STR0017 + FSC->FSC_CODIGO) //"2 - erro contrato "
								Exit
								
							Else
							
								FSC->(DbGoTo(nRecVigen))
								
							EndIf
							// Trata parâmetro de condição financeira e status
							If (Empty(mv_par01) .or. FSC->FSC_CONDFI == mv_par01) .and. ;
								(!FSC->FSC_STATUS $ "1|4") .and. ;// Não trata minuta nem encerrado
								(FSC->FSC_MOEDA $ cMoeda) // Filtra Moeda do Contrato

								If lVerSemaf
				
									// Verifica semaforo para saber se a juncao nao esta sendo utilizada em outra geracao
									If !SemafOK(xFilial("FSC")+_ECONTRATO+FSC->FSC_CODIGO,aArqTrava)
									
										Exit // Nao pode utilizar a juncao, sai do While
										
									Else
									
										lVerSemaf := .F. // Retira a verificacao de semaforo, pois ja foi adicionado
										
									EndIf
									
								EndIf
								
								// Verificacao do perido atual
				  				If mv_par06 == 2 .Or. ; // Nao respeita periodo
				  					VerificaPer(_ECONTRATO,FSC->FSC_CODIGO,dDataIni,nTipoHon) // Verifica se já houve faturamento no período

									cSeqEnt	:= Soma1(cSeqEnt,3)
								
									// Adiciona junção na capa
									aAdd(aPreFatura,Array(_PFTAMARRAY))
									
									nIndTrb1++
									
									aPreFatura[nIndTrb1][_PFENTIDADE]	:= _EJUNASSUN
									aPreFatura[nIndTrb1][_PFCODENT]		:= FS7->FS7_CODIGO
									aPreFatura[nIndTrb1][_PFSEQUEN]		:= cSeqEnt
																		
									// Traz os dados do cabecalho da juncao
									
									FT7->( dbSeek(xFilial("FT7")+FS7->FS7_CODIGO) )
									
									aPreFatura[nIndTrb1][_PFCODCLI] 	:= FSC->FSC_CODCLI
									aPreFatura[nIndTrb1][_PFLOJA]   	:= FSC->FSC_LOJA
									aPreFatura[nIndTrb1][_PFCONTATO] 	:= FT7->FT7_CONTATO
									
									// Inicializa totalizadores
									aPreFatura[nIndTrb1][_PFVLRAPON]	:= 0
									aPreFatura[nIndTrb1][_PFVLRDESP]	:= 0
									aPreFatura[nIndTrb1][_PFVLREVCO]	:= 0
									aPreFatura[nIndTrb1][_PFVLRCFIN]	:= 0
									aPreFatura[nIndTrb1][_PFSEPARA] 	:= .F.
									aPreFatura[nIndTrb1][_PFMOEDA]  	:= FSC->FSC_MOEDA
									aPreFatura[nIndTrb1][_PFCNDPAG] 	:= FSC->FSC_CNDPAG
									aPreFatura[nIndTrb1][_PFRECHONO]	:= {}
									aPreFatura[nIndTrb1][_PFRECDESP]	:= {}
									aPreFatura[nIndTrb1][_PFRECEVCO]	:= {}
									aPreFatura[nIndTrb1][_PFDSCCFI]		:= 0
									aPreFatura[nIndTrb1][_PFCONTRA]		:= FSC->FSC_CODIGO + FSC->FSC_SEQ
									aPreFatura[nIndTrb1][_PFDTINI]		:= dDataIni
									aPreFatura[nIndTrb1][_PFDTFIM]		:= dDataFim																		
									aPreFatura[nIndTrb1][_PFCUSTOS]		:= FSC->FSC_CUSTOS
									aPreFatura[nIndTrb1][_PFNFAT]		:= FSC->FSC_CONDFI == '04' // Não faturado
									aPreFatura[nIndTrb1][_PFASSUNT]		:= {}
									aPreFatura[nIndTrb1][_PFRECSFS4]	:= {}
									aPreFatura[nIndTrb1][_PFVLRREAL]	:= 0.00
									
								EndIf // Verificacao do periodo
							
							EndIf

							dDataIni	:= dDataFim + 1
							
							dDataFim	:= GVM009DatF(dDataIni,FSC->FSC_DIACOR,FSC->FSC_PERFAT)
							
						EndDo
						
					EndIf // Juncao ja incluida ?
					
				Else // assunto sem junção
					
					// Verifica se o assunto já foi incluido no array de capa
					
					If aScan(aPreFatura, { |x| AllTrim(x[_PFENTIDADE])+AllTrim(x[_PFCODENT])+PadR(x[_PFCONTRA],TamSX3('FSC_CODIGO')[1]) == ;
						_EASSUNTO+AllTrim(FSB->FSB_CODIGO)+PadR(FSB->FSB_CONTRA,TamSX3('FSC_CODIGO')[1]) } ) == 0
						
						cSeqEnt	:= '000' // Reseta sequencia de pre-faturas 
/*		
						// Calcula data inicial de faturamento
						If nTipoHon != 2 // Nao e despesas
						
							dDataIni := GavDtUltPf(FSC->FSC_CODIGO)
							
						EndIf
						
						If Empty(dDataIni)*/
						
							If !Empty(dIniPFat)
							
								dDataIni := If(FSC->FSC_DTVIG > dIniPFat,FSC->FSC_DTVIG,dIniPFat)
								
							Else
							
								dDataIni := FSC->FSC_DTVIG
								
							EndIf
							
//						EndIf
		
						// Chama função para cálculo da data final do período
						If mv_par06 == 1 // Respeita periodo do contrato
						
							dDataFim		:= GVM009DatF(dDataIni,FSC->FSC_DIACOR,FSC->FSC_PERFAT)
							
						Else // Emite apenas uma pre-fatura de tudo que esta em aberto
						
							dDataFim := dDataVisao
							
						EndIf
											
						// Enquanto a data final for menor ou igual à data limite de visão
		
						While dDataFim <= dDataVisao 
						
							nRecVigen := GavContrato(FSC->FSC_CODIGO,dDataFim)
		
							If nRecVigen == 0
							
								MsgStop(STR0018 + FSC->FSC_CODIGO) //"3 - erro contrato "
								Exit
								
							Else
							
								FSC->(DbGoTo(nRecVigen))
								
							EndIf

							// Trata parâmetro de condição financeira e status
							If (Empty(mv_par01) .or. FSC->FSC_CONDFI == mv_par01) .and. ;
								(!FSC->FSC_STATUS $ "1|4") .and. ;// Não trata minuta nem encerrado
								(FSC->FSC_MOEDA $ cMoeda) // Filtra Moeda

								If lVerSemaf
				
									// Verifica semaforo para saber se a juncao nao esta sendo utilizada em outra geracao
									If !SemafOK(xFilial("FSC")+_ECONTRATO+FSC->FSC_CODIGO,aArqTrava)
									
										Exit // Nao pode utilizar a juncao, sai do While
										
									Else
									
										lVerSemaf := .F. // Retira a verificacao de semaforo, pois ja foi adicionado
										
									EndIf
									
								EndIf

								// Verificacao do perido atual
				  				If mv_par06 == 2 .Or. ; // Nao respeita periodo
				  					VerificaPer(_ECONTRATO,FSC->FSC_CODIGO,dDataIni,nTipoHon) // Verifica se já houve faturamento no período

									cSeqEnt	:= Soma1(cSeqEnt,3)
									
									// Adiciona junção na capa
									aAdd(aPreFatura,Array(_PFTAMARRAY))
									
									nIndTrb1++
									
									aPreFatura[nIndTrb1][_PFENTIDADE]	:= _EASSUNTO
									aPreFatura[nIndTrb1][_PFCODENT]		:= FSB->FSB_CODIGO
									aPreFatura[nIndTrb1][_PFSEQUEN]		:= cSeqEnt									
									aPreFatura[nIndTrb1][_PFCODCLI]		:= FSB->FSB_CODCLI
									aPreFatura[nIndTrb1][_PFLOJA]		:= FSB->FSB_LOJA
									aPreFatura[nIndTrb1][_PFCONTATO] 	:= FSB->FSB_CONTAT
									
									// Inicializa totalizadores
									aPreFatura[nIndTrb1][_PFVLRAPON]	:= 0
									aPreFatura[nIndTrb1][_PFVLRDESP]	:= 0
									aPreFatura[nIndTrb1][_PFVLREVCO]	:= 0
									aPreFatura[nIndTrb1][_PFVLRCFIN]	:= 0
									aPreFatura[nIndTrb1][_PFSEPARA]		:= FSC->FSC_CUSTOS == "1"
									aPreFatura[nIndTrb1][_PFMOEDA] 		:= FSC->FSC_MOEDA
									aPreFatura[nIndTrb1][_PFCNDPAG] 	:= FSC->FSC_CNDPAG
									aPreFatura[nIndTrb1][_PFRECHONO]	:= {}
									aPreFatura[nIndTrb1][_PFRECDESP]	:= {}
									aPreFatura[nIndTrb1][_PFRECEVCO]	:= {}
									aPreFatura[nIndTrb1][_PFDSCCFI]		:= 0
									aPreFatura[nIndTrb1][_PFCONTRA]		:= FSC->FSC_CODIGO + FSC->FSC_SEQ
									aPreFatura[nIndTrb1][_PFDTINI]		:= dDataIni
									aPreFatura[nIndTrb1][_PFDTFIM]		:= dDataFim									
									aPreFatura[nIndTrb1][_PFCUSTOS]		:= FSC->FSC_CUSTOS
									aPreFatura[nIndTrb1][_PFNFAT]		:= FSC->FSC_CONDFI == '04' // Não faturado
									aPreFatura[nIndTrb1][_PFASSUNT]		:= {}
									aPreFatura[nIndTrb1][_PFRECSFS4]	:= {}
									aPreFatura[nIndTrb1][_PFVLRREAL]	:= 0.00
									
								EndIf // Verificacao do periodo

							EndIf

							dDataIni	:= dDataFim + 1
							
							dDataFim	:= GVM009DatF(dDataIni,FSC->FSC_DIACOR,FSC->FSC_PERFAT)
						
						EndDo

					EndIf // Assunto ja incluido ?
					
				EndIf // Assunto ou junção
					                           
				FSB->(DbSkip())
				
			EndDo
			
		ElseIf (FSC->FSC_CONDFI $ _CNDFIQBR .or. mv_par02 == 2) .and. ; // Pertence às condições financeiras que possuem quebra
					FSC->FSC_TIPFAT == "2" // Condição "Ap. Reais" e Tipo de faturamento "Grupo por Junção"
			
			// Seleciona junções pertencentes ao contrato

			aAreaAux := GetArea()

			cQryFS7 := "Select FS7.FS7_CODIGO "
			cQryFS7 += "  From " + RetSqlName("FS7") + " FS7, "
			cQryFS7 += RetSqlName("FSB") + " FSB "
			cQryFS7 += " Where FS7.FS7_FILIAL = '" + xFilial("FS7") + "' "
			cQryFS7 += "   And FS7.FS7_ASSUNT = FSB.FSB_CODIGO "
			cQryFS7 += "   And FS7.FS7_CONTRA = FSB.FSB_CONTRA "
			cQryFS7 += "   And FS7.D_E_L_E_T_ = ' ' "
			cQryFS7 += "   And FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "
			cQryFS7 += "   And FSB.FSB_CONTRA = '" + FSC->FSC_CODIGO + "' " 
			cQryFS7 += "   And FSB.D_E_L_E_T_ = ' ' "
			cQryFS7 += " Group By FS7.FS7_CODIGO "
			
			cQryFS7 := ChangeQuery(cQryFS7)
			
			If Select("TMPFS7") > 0
			
				TMPFS7->(DbCloseArea())
				
			EndIf
			
			DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQryFS7),"TMPFS7",.F.,.T.)
			
			TMPFS7->(DbGoTop())
			
			While !TMPFS7->(Eof())
			
				// Verifica se junção já foi incluida no array de capa
				
				If aScan(aPreFatura, { |x| AllTrim(x[_PFENTIDADE])+AllTrim(x[_PFCODENT]) == ;
					_EJUNASSUN+AllTrim(TMPFS7->FS7_CODIGO) } ) <= 0
					
					cSeqEnt	:= '000' // Reseta sequencia de pre-faturas 
	
/*					// Calcula data inicial de faturamento
					If nTipoHon != 2 // Nao e despesas
					
						dDataIni := GavDtUltPf(FSC->FSC_CODIGO)
						
					EndIf
						
					If Empty(dDataIni)*/
					
						If !Empty(dIniPFat)
						
							dDataIni := If(FSC->FSC_DTVIG > dIniPFat,FSC->FSC_DTVIG,dIniPFat)
							
						Else
						
							dDataIni := FSC->FSC_DTVIG
							
						EndIf
						
//					EndIf
									
					// Chama função para cálculo da data final do período
					If mv_par06 == 1 // Respeita periodo do contrato
					
						dDataFim		:= GVM009DatF(dDataIni,FSC->FSC_DIACOR,FSC->FSC_PERFAT)
						
					Else // Emite apenas uma pre-fatura de tudo que esta em aberto
					
						dDataFim := dDataVisao
						
					EndIf										

					// Enquanto a data final for menor ou igual à data limite de visão
	
					While dDataFim <= dDataVisao 
					
						nRecVigen := GavContrato(FSC->FSC_CODIGO,dDataFim)
	
						If nRecVigen == 0
						
							MsgStop(STR0017 + FSC->FSC_CODIGO) //"2 - erro contrato "
							Exit
							
						Else
						
							FSC->(DbGoTo(nRecVigen))
							
						EndIf
						// Trata parâmetro de condição financeira e status
						If (Empty(mv_par01) .or. FSC->FSC_CONDFI == mv_par01) .and. ;
							(!FSC->FSC_STATUS $ "1|4") .and. ;// Não trata minuta nem encerrado
							(FSC->FSC_MOEDA $ cMoeda) // Filtra Moeda

							If lVerSemaf
			
								// Verifica semaforo para saber se a juncao nao esta sendo utilizada em outra geracao
								If !SemafOK(xFilial("FSC")+_ECONTRATO+FSC->FSC_CODIGO,aArqTrava)
								
									Exit // Nao pode utilizar a juncao, sai do While
									
								Else
								
									lVerSemaf := .F. // Retira a verificacao de semaforo, pois ja foi adicionado
									
								EndIf
								
							EndIf

							// Verificacao do perido atual
			  				If mv_par06 == 2 .Or. ; // Nao respeita periodo
			  					VerificaPer(_ECONTRATO,FSC->FSC_CODIGO,dDataIni,nTipoHon) // Verifica se já houve faturamento no período
							cSeqEnt	:= Soma1(cSeqEnt,3)
							
								// Adiciona junção na capa
								aAdd(aPreFatura,Array(_PFTAMARRAY))
								
								nIndTrb1++
								
								aPreFatura[nIndTrb1][_PFENTIDADE]	:= _EJUNASSUN
								aPreFatura[nIndTrb1][_PFCODENT]		:= TMPFS7->FS7_CODIGO
								aPreFatura[nIndTrb1][_PFSEQUEN]		:= cSeqEnt
																	
								// Traz os dados do cabecalho da juncao
								
								FT7->( dbSeek(xFilial("FT7")+TMPFS7->FS7_CODIGO) )
								
								aPreFatura[nIndTrb1][_PFCODCLI] 	:= FSC->FSC_CODCLI
								aPreFatura[nIndTrb1][_PFLOJA]   	:= FSC->FSC_LOJA
								aPreFatura[nIndTrb1][_PFCONTATO] 	:= FT7->FT7_CONTATO
								
								// Inicializa totalizadores
								aPreFatura[nIndTrb1][_PFVLRAPON]	:= 0
								aPreFatura[nIndTrb1][_PFVLRDESP]	:= 0
								aPreFatura[nIndTrb1][_PFVLREVCO]	:= 0
								aPreFatura[nIndTrb1][_PFVLRCFIN]	:= 0
								aPreFatura[nIndTrb1][_PFSEPARA] 	:= .F.
								aPreFatura[nIndTrb1][_PFMOEDA]  	:= FSC->FSC_MOEDA
								aPreFatura[nIndTrb1][_PFCNDPAG] 	:= FSC->FSC_CNDPAG
								aPreFatura[nIndTrb1][_PFRECHONO]	:= {}
								aPreFatura[nIndTrb1][_PFRECDESP]	:= {}
								aPreFatura[nIndTrb1][_PFRECEVCO]	:= {}
								aPreFatura[nIndTrb1][_PFDSCCFI]		:= 0
								aPreFatura[nIndTrb1][_PFCONTRA]		:= FSC->FSC_CODIGO + FSC->FSC_SEQ
								aPreFatura[nIndTrb1][_PFDTINI]		:= dDataIni
								aPreFatura[nIndTrb1][_PFDTFIM]		:= dDataFim																		
								aPreFatura[nIndTrb1][_PFCUSTOS]		:= FSC->FSC_CUSTOS
								aPreFatura[nIndTrb1][_PFNFAT]		:= FSC->FSC_CONDFI == '04' // Não faturado
								aPreFatura[nIndTrb1][_PFASSUNT]		:= {}
								aPreFatura[nIndTrb1][_PFRECSFS4]	:= {}
								aPreFatura[nIndTrb1][_PFVLRREAL]	:= 0.00
								
							EndIf // Verificacao do periodo
						
						EndIf

						dDataIni	:= dDataFim + 1
						
						dDataFim	:= GVM009DatF(dDataIni,FSC->FSC_DIACOR,FSC->FSC_PERFAT)
						
					EndDo
					
				EndIf // Juncao ja incluida ?
						
				TMPFS7->(DbSkip())
				
			EndDo
			
			TMPFS7->(DbCloseArea())
			
			cQryFSB := "Select FSB.FSB_CONTAT, FSB.FSB_CODIGO "
			cQryFSB += "  From " + RetSqlName("FSB") + " FSB "
			cQryFSB += " Where FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "
			cQryFSB += "   And FSB.FSB_CONTRA = '" + FSC->FSC_CODIGO + "' "
			cQryFSB += "   And FSB.D_E_L_E_T_ = ' ' "
			cQryFSB += "   And Not Exists (Select FS7_CODIGO "
			cQryFSB += "                   From " + RetSqlName("FS7") + " FS7 "
			cQryFSB += "                   Where FS7.FS7_ASSUNT = FSB.FSB_CODIGO "
			cQryFSB += "                     And FS7.FS7_CONTRA = FSB.FSB_CONTRA "
			cQryFSB += "                     And FS7.D_E_L_E_T_ = ' ' ) "			
			cQryFSB += " Order By FSB.FSB_CONTAT, FSB.FSB_CODIGO "
			
			cQryFSB := ChangeQuery(cQryFSB)
			
			If Select("TMPFSB") > 0
			
				TMPFSB->(DbCloseArea())
				
			EndIf
			
			DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQryFSB),"TMPFSB",.F.,.T.)
			
			TMPFSB->(DbGoTop())
			
			aTmpAssunt := {}
			
			TMPFSB->(DbEval( { || aAdd(aTmpAssunt,{TMPFSB->FSB_CONTAT, TMPFSB->FSB_CODIGO} ) } ))

			TMPFSB->(DbCloseArea())
			
			cQryFSB := "Select Count(*) TOTAL, FSB.FSB_CONTAT "
			cQryFSB += "  From " + RetSqlName("FSB") + " FSB "
			cQryFSB += " Where FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "
   		cQryFSB += "   And FSB.FSB_CONTRA = '" + FSC->FSC_CODIGO + "' "
   		cQryFSB += "   And FSB.D_E_L_E_T_ = ' ' "
   		cQryFSB += "   And Not Exists (Select FS7_CODIGO "
			cQryFSB += "                     From " + RetSqlName("FS7") + " FS7 "
			cQryFSB += "                    Where FS7.FS7_ASSUNT = FSB.FSB_CODIGO "
			cQryFSB += "                      And FS7.FS7_CONTRA = FSB.FSB_CONTRA "
			cQryFSB += "                      And FS7.D_E_L_E_T_ = ' ' ) "
			cQryFSB += " Group by FSB.FSB_CONTAT "
 			cQryFSB += " Order By TOTAL DESC "
 			
			cQryFSB := ChangeQuery(cQryFSB) 			

			DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQryFSB),"TMPFSB",.F.,.T.)

			TCSetField( "TMPFSB", "TOTAL", "N", 10, 0 )

			TMPFSB->(DbGoTop())

			cSeqaux := "0"

			aJVirtual := {}

			While !TMPFSB->(Eof()) .and. TMPFSB->TOTAL > 1 // Trata as junções virtuais por contatos idênticos

				aAdd(aJVirtual,{_EJVIRTUAL, FSC->FSC_CODIGO + cSeqAux, TMPFSB->FSB_CONTAT, {}})
				aEval(aTmpAssunt,{ | _aAss | ;
										If(_aAss[1]==TMPFSB->FSB_CONTAT, ;
											aAdd(aJVirtual[Len(aJVirtual)][4],_aAss[2]),;
											Nil) } )

				cSeqAux := Soma1(cSeqAux,1)

				TMPFSB->(DbSkip())

			EndDo

			// Faz o tratamento dos assuntos não agrupados para gerar pre-faturas isoladas

			While !TMPFSB->(Eof())

				aAdd(aJVirtual,{_EASSUNTO,"", TMPFSB->FSB_CONTAT, {}})
			
				aEval(aTmpAssunt,{ | _aAss | ;
										If(_aAss[1]==TMPFSB->FSB_CONTAT, ;
											aJVirtual[Len(aJVirtual)][2] := _aAss[2],;
											Nil) } )
				
				TMPFSB->(DbSkip())
				
			EndDo

			TMPFSB->(DbCloseArea())

			RestArea(aAreaAux)

			For nIndTrb2 := 1 to Len(aJVirtual)

				If aScan(aPreFatura, { |x| AllTrim(x[_PFENTIDADE])+AllTrim(x[_PFCODENT])+PadR(x[_PFCONTRA],TamSX3('FSC_CODIGO')[1]) == ;
					aJVirtual[nIndTrb2][1]+AllTrim(aJVirtual[nIndTrb2][2])+PadR(FSB->FSB_CONTRA,TamSX3('FSC_CODIGO')[1]) } ) == 0
				
					cSeqEnt	:= '000' // Reseta sequencia de pre-faturas 
		
/*					// Calcula data inicial de faturamento
					If nTipoHon != 2 // Nao e despesas
					
						dDataIni := GavDtUltPf(FSC->FSC_CODIGO)
						
					EndIf
					
					If Empty(dDataIni)*/

						If !Empty(dIniPFat)
						
							dDataIni := If(FSC->FSC_DTVIG > dIniPFat,FSC->FSC_DTVIG,dIniPFat)
							
						Else
						
							dDataIni := FSC->FSC_DTVIG
							
						EndIf
						
//					EndIf
		
					// Chama função para cálculo da data final do período
					If mv_par06 == 1 // Respeita periodo do contrato
					
						dDataFim		:= GVM009DatF(dDataIni,FSC->FSC_DIACOR,FSC->FSC_PERFAT)
						
					Else // Emite apenas uma pre-fatura de tudo que esta em aberto
					
						dDataFim := dDataVisao
						
					EndIf
																
					// Enquanto a data final for menor ou igual à data limite de visão
		
					While dDataFim <= dDataVisao 
					
						nRecVigen := GavContrato(FSC->FSC_CODIGO,dDataFim)
		
						If nRecVigen == 0
						
							MsgStop(STR0019 + FSC->FSC_CODIGO) //"4 - erro contrato "
							Exit
							
						Else
						
							FSC->(DbGoTo(nRecVigen))
							
						EndIf
		
						// Trata parâmetro de condição financeira e status
						If (Empty(mv_par01) .or. FSC->FSC_CONDFI == mv_par01) .and. ;
							(!FSC->FSC_STATUS $ "1|4") .and. ;// Não trata minuta nem encerrado
							(FSC->FSC_MOEDA $ cMoeda) // Filtra Moeda
		
							If lVerSemaf
			
								// Verifica semaforo para saber se a juncao nao esta sendo utilizada em outra geracao
								If !SemafOK(xFilial("FSC")+_ECONTRATO+FSC->FSC_CODIGO,aArqTrava)
								
									Exit // Nao pode utilizar a juncao, sai do While
									
								Else
								
									lVerSemaf := .F. // Retira a verificacao de semaforo, pois ja foi adicionado
									
								EndIf
								
							EndIf

							// Verificacao do perido atual
			  				If mv_par06 == 2 .Or. ; // Nao respeita periodo
			  					VerificaPer(_ECONTRATO,FSC->FSC_CODIGO,dDataIni,nTipoHon) // Verifica se já houve faturamento no período

								cSeqEnt	:= Soma1(cSeqEnt,3)
									
								// Adiciona contrato na capa
								aAdd(aPreFatura,Array(_PFTAMARRAY))
								
								nIndTrb1++
								
								aPreFatura[nIndTrb1][_PFENTIDADE]	:= aJVirtual[nIndTrb2][1]
								aPreFatura[nIndTrb1][_PFSEQUEN]		:= cSeqEnt
								aPreFatura[nIndTrb1][_PFCODENT]		:= aJVirtual[nIndTrb2][2]
								aPreFatura[nIndTrb1][_PFCODCLI]		:= FSC->FSC_CODCLI
								aPreFatura[nIndTrb1][_PFLOJA]		:= FSC->FSC_LOJA
								aPreFatura[nIndTrb1][_PFCONTATO] 	:= aJVirtual[nIndTrb2][3]
								
								// Inicializa totalizadores
								aPreFatura[nIndTrb1][_PFVLRAPON]	:= 0
								aPreFatura[nIndTrb1][_PFVLRDESP]	:= 0
								aPreFatura[nIndTrb1][_PFVLREVCO]	:= 0
								aPreFatura[nIndTrb1][_PFVLRCFIN]	:= 0
								aPreFatura[nIndTrb1][_PFSEPARA]		:= FSC->FSC_CUSTOS == "1"
								aPreFatura[nIndTrb1][_PFMOEDA] 		:= FSC->FSC_MOEDA
								aPreFatura[nIndTrb1][_PFCNDPAG] 	:= FSC->FSC_CNDPAG
								aPreFatura[nIndTrb1][_PFRECHONO]	:= {}
								aPreFatura[nIndTrb1][_PFRECDESP]	:= {}
								aPreFatura[nIndTrb1][_PFRECEVCO]	:= {}
								aPreFatura[nIndTrb1][_PFDSCCFI]		:= 0
								aPreFatura[nIndTrb1][_PFCONTRA]		:= FSC->FSC_CODIGO + FSC->FSC_SEQ
								aPreFatura[nIndTrb1][_PFDTINI]		:= dDataIni
								aPreFatura[nIndTrb1][_PFDTFIM]		:= dDataFim
								aPreFatura[nIndTrb1][_PFCUSTOS]		:= FSC->FSC_CUSTOS
								aPreFatura[nIndTrb1][_PFNFAT]		:= FSC->FSC_CONDFI == '04' // Não faturado
								aPreFatura[nIndTrb1][_PFASSUNT]		:= aClone(aJVirtual[nIndTrb2][4])
								aPreFatura[nIndTrb1][_PFRECSFS4]	:= {}
								aPreFatura[nIndTrb1][_PFVLRREAL]	:= 0.00
								
							EndIf // Verificacao do periodo
						
						EndIf
		
						dDataIni	:= dDataFim + 1
						
						dDataFim	:= GVM009DatF(dDataIni,FSC->FSC_DIACOR,FSC->FSC_PERFAT)					
						
					EndDo
					
				EndIf // Contrato ja incluido ?
			
			Next nIndTrb2

		// Verifica se o contrato já foi incluido no array de capa, se não for gerar por assunto
			
		ElseIf aScan(aPreFatura, { |x| AllTrim(x[_PFENTIDADE])+AllTrim(x[_PFCODENT]) == ;
			_ECONTRATO+AllTrim(FSC->FSC_CODIGO) } ) == 0
			
			cSeqEnt	:= '000' // Reseta sequencia de pre-faturas 

/*			// Calcula data inicial de faturamento
			If nTipoHon != 2 // Nao e despesas
			
				dDataIni := GavDtUltPf(FSC->FSC_CODIGO)
				
			EndIf
			
			If Empty(dDataIni)*/

				If !Empty(dIniPFat)
				
					dDataIni := If(FSC->FSC_DTVIG > dIniPFat,FSC->FSC_DTVIG,dIniPFat)
					
				Else
				
					dDataIni := FSC->FSC_DTVIG
					
				EndIf
				
//			EndIf

			// Chama função para cálculo da data final do período
			If mv_par06 == 1 // Respeita periodo do contrato
			
				dDataFim		:= GVM009DatF(dDataIni,FSC->FSC_DIACOR,FSC->FSC_PERFAT)
				
			Else // Emite apenas uma pre-fatura de tudo que esta em aberto
			
				dDataFim := dDataVisao
				
			EndIf
								
			// Enquanto a data final for menor ou igual à data limite de visão

			While dDataFim <= dDataVisao 
			
				nRecVigen := GavContrato(FSC->FSC_CODIGO,dDataFim)

				If nRecVigen == 0
				
					MsgStop(STR0019 + FSC->FSC_CODIGO) //"4 - erro contrato "
					Exit
					
				Else
				
					FSC->(DbGoTo(nRecVigen))
					
				EndIf

				// Trata parâmetro de condição financeira e status
				If (Empty(mv_par01) .or. FSC->FSC_CONDFI == mv_par01) .and. ;
					(!FSC->FSC_STATUS $ "1|4") .and. ;// Não trata minuta nem encerrado
					(FSC->FSC_MOEDA $ cMoeda) // Filtra Moeda

					If lVerSemaf
	
						// Verifica semaforo para saber se a juncao nao esta sendo utilizada em outra geracao
						If !SemafOK(xFilial("FSC")+_ECONTRATO+FSC->FSC_CODIGO,aArqTrava)
						
							Exit // Nao pode utilizar a juncao, sai do While
							
						Else
						
							lVerSemaf := .F. // Retira a verificacao de semaforo, pois ja foi adicionado
							
						EndIf
						
					EndIf
								
					// Verificacao do perido atual
	  				If mv_par06 == 2 .Or. ; // Nao respeita periodo
	  					VerificaPer(_ECONTRATO,FSC->FSC_CODIGO,dDataIni,nTipoHon) // Verifica se já houve faturamento no período

						cSeqEnt	:= Soma1(cSeqEnt,3)
							
						// Adiciona contrato na capa
						aAdd(aPreFatura,Array(_PFTAMARRAY))
						
						nIndTrb1++
						
						aPreFatura[nIndTrb1][_PFENTIDADE]	:= _ECONTRATO
						aPreFatura[nIndTrb1][_PFSEQUEN]		:= cSeqEnt
						aPreFatura[nIndTrb1][_PFCODENT]		:= FSC->FSC_CODIGO
						aPreFatura[nIndTrb1][_PFCODCLI]		:= FSC->FSC_CODCLI
						aPreFatura[nIndTrb1][_PFLOJA]		:= FSC->FSC_LOJA
						aPreFatura[nIndTrb1][_PFCONTATO] 	:= FSC->FSC_CONTATO
						
						// Inicializa totalizadores
						aPreFatura[nIndTrb1][_PFVLRAPON]	:= 0
						aPreFatura[nIndTrb1][_PFVLRDESP]	:= 0
						aPreFatura[nIndTrb1][_PFVLREVCO]	:= 0
						aPreFatura[nIndTrb1][_PFVLRCFIN]	:= 0
						aPreFatura[nIndTrb1][_PFSEPARA]		:= FSC->FSC_CUSTOS == "1"
						aPreFatura[nIndTrb1][_PFMOEDA] 		:= FSC->FSC_MOEDA
						aPreFatura[nIndTrb1][_PFCNDPAG] 	:= FSC->FSC_CNDPAG
						aPreFatura[nIndTrb1][_PFRECHONO]	:= {}
						aPreFatura[nIndTrb1][_PFRECDESP]	:= {}
						aPreFatura[nIndTrb1][_PFRECEVCO]	:= {}
						aPreFatura[nIndTrb1][_PFDSCCFI]		:= 0
						aPreFatura[nIndTrb1][_PFCONTRA]		:= FSC->FSC_CODIGO + FSC->FSC_SEQ
						aPreFatura[nIndTrb1][_PFDTINI]		:= dDataIni
						aPreFatura[nIndTrb1][_PFDTFIM]		:= dDataFim
						aPreFatura[nIndTrb1][_PFCUSTOS]		:= FSC->FSC_CUSTOS
						aPreFatura[nIndTrb1][_PFNFAT]		:= FSC->FSC_CONDFI == '04' // Não faturado
						aPreFatura[nIndTrb1][_PFASSUNT]		:= {}
						aPreFatura[nIndTrb1][_PFRECSFS4]	:= {}
						aPreFatura[nIndTrb1][_PFVLRREAL]	:= 0.00
						
					EndIf // Verificacao do periodo
				
				EndIf

				dDataIni	:= dDataFim + 1
				
				dDataFim	:= GVM009DatF(dDataIni,FSC->FSC_DIACOR,FSC->FSC_PERFAT)					
				
			EndDo
			
		EndIf // Contrato ja incluido ?
		
	EndIf // Contrato ou juncao

Next nLoopSelec	
//EndDo

RestArea(aArea)

// Libera lock temporário para criação de arquivo de controle de geração simultanea
UnLockByName("GERAPFAT",.T.,.T.)

// Ordena o array por tipo de entidade + codigo
aPreFatura := Asort(aPreFatura,,, { |_x,_y| _x[_PFENTIDADE]+_x[_PFCODENT]+_x[_PFSEQUEN]  < ;
															_y[_PFENTIDADE]+_y[_PFCODENT]+_y[_PFSEQUEN] } )

nLenPFat := Len(aPreFatura)

If nLenPFat == 0
	
	MsgStop(STR0014) //"Não existem registros que satisfaçam os parâmetros informados."
	Return NIL
	
EndIf

oProcess:IncRegua1(STR0013,1) //"Andamento Global"
oProcess:SetRegua2(nLenPFat)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre o array de capa para processar as junções / contratos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSH->(DbOrderNickName("FSH_CODIGO"))
FSC->(DbOrderNickName("FSC_CODIGO"))

nIndTrb1 := 0

While ++nIndTrb1 <= nLenPFat .and. aPreFatura[nIndTrb1][_PFENTIDADE] == _EJUNCONTRA // Trata as juncoes de contrato
	
	oProcess:IncRegua2(STR0020 + strzero(nIndTrb1,4)) //"Processando apontamentos para Pré-Fatura "######
	
	nLenContra := Len(aPreFatura[nIndTrb1][_PFCONTRA])
	
	For nIndContra := 1 To nLenContra
		
		// Adiciona elemento ao array de controle de pre-faturas
		
		aAdd(aContPFat,Array(_CTTAMARRAY))
		nPosCont := nLenCtPFat := Len(aContPFat)

		aContPFat[nLenCtPFat][_CTENTIDADE]	:= aPreFatura[nIndTrb1][_PFENTIDADE]
		aContPFat[nLenCtPFat][_CTCODENT]	:= aPreFatura[nIndTrb1][_PFCODENT]
		aContPFat[nLenCtPFat][_CTSEQUEN]	:= aPreFatura[nIndTrb1][_PFSEQUEN]		
		aContPFat[nLenCtPFat][_CTDTINI]		:= aPreFatura[nIndTrb1][_PFDTINI]
		aContPFat[nLenCtPFat][_CTDTFIM]		:= aPreFatura[nIndTrb1][_PFDTFIM]	
		
		// Faz o processamento
		aVarAux := GVM009CFin(aPreFatura[nIndTrb1][_PFCONTRA][nIndContra],;
										aContPFat,Nil,Nil,Nil,aRecsFS4,aPreFatura[nIndTrb1][_PFMOEDA]) // Processa valores do contrato e retorna-os em array
		
		nLenCtPFat := Len(aContPFat)
		
		aPreFatura[nIndTrb1][_PFVLRAPON]	+= aVarAux[_CFVLRAPON] // Valor de honorários
		aPreFatura[nIndTrb1][_PFVLRDESP]	+= aVarAux[_CFVLRDESP] // Valor de despesas
		aPreFatura[nIndTrb1][_PFVLREVCO]	+= aVarAux[_CFVLREVCO] // Valor de eventos contratuais

		If nLenCtPFat != 0

			For nIndTrb2 := nPosCont To nLenCtPFat

				If Empty(aContPFat[nIndTrb2][_CTASSUNTO])

					aPreFatura[nIndTrb1][_PFDSCCFI] += aContPfat[nIndTrb2][_CTDSCCFI]	// Valor do Desc. s/ Condição Financeira
					aPreFatura[nIndTrb1][_PFVLRREAL] += aContPFat[nIndTrb2][_CTVLRREAL] // Valor real de apontamentos

				EndIf

			Next nIndTrb2

		EndIf

		// Processamento dos recnos dos apontamentos
		aEval(aVarAux[_CFRECAPON], { | _aRec | aAdd(aPreFatura[nIndTrb1][_PFRECHONO],aClone(_aRec)) } )

		aEval(aVarAux[_CFRECDESP], { | _aRec | aAdd(aPreFatura[nIndTrb1][_PFRECDESP],aClone(_aRec)) } )

		aEval(aVarAux[_CFRECEVCO], { | _nRec | aAdd(aPreFatura[nIndTrb1][_PFRECEVCO],_nRec) } )

      // Valor de condicao financeira
		aPreFatura[nIndTrb1][_PFVLRCFIN]	+= aVarAux[_CFVLRCFIN]
		// Dados para atualizacao da tabela FS4
		aPreFatura[nIndTrb1][_PFRECSFS4] := aClone(aVarAux[_CFRECSFS4])

	Next nIndContra
	
EndDo // Juncoes

nIndTrb1-- // Ajusta para entrar no proximo While

While ++nIndTrb1 <= nLenPFat .and. aPreFatura[nIndTrb1][_PFENTIDADE] == _ECONTRATO // Trata os contratos
	
	oProcess:IncRegua2(STR0020 + strzero(nIndTrb1,4)) // "Processando apontamentos para pre-fatura " #### // //"Processando apontamentos para Pré-Fatura "
	
	// Adiciona elemento ao array de controle de pre-faturas
	
	aAdd(aContPFat,Array(_CTTAMARRAY))
	
	nPosCont := nLenCtPFat	:= Len(aContPFat)
	
	aContPFat[nLenCtPFat][_CTENTIDADE]	:= aPreFatura[nIndTrb1][_PFENTIDADE]
	aContPFat[nLenCtPFat][_CTCODENT]	:= aPreFatura[nIndTrb1][_PFCODENT]
	aContPFat[nLenCtPFat][_CTSEQUEN]	:= aPreFatura[nIndTrb1][_PFSEQUEN]	
	aContPFat[nLenCtPFat][_CTDTINI]		:= aPreFatura[nIndTrb1][_PFDTINI]
	aContPFat[nLenCtPFat][_CTDTFIM]		:= aPreFatura[nIndTrb1][_PFDTFIM]	
	
	// Faz o processamento
	
	aVarAux := GVM009CFin(aPreFatura[nIndTrb1][_PFCODENT],aContPFat,Nil,Nil,;
									aPreFatura[nIndTrb1][_PFASSUNT],aRecsFS4,aPreFatura[nIndTrb1][_PFMOEDA])
	
	nLenCtPFat	:= Len(aContPFat)
	
	aPreFatura[nIndTrb1][_PFVLRAPON]	:= aVarAux[_CFVLRAPON]
	aPreFatura[nIndTrb1][_PFVLRDESP]	:= aVarAux[_CFVLRDESP]
	aPreFatura[nIndTrb1][_PFVLREVCO]	:= aVarAux[_CFVLREVCO]
	aPreFatura[nIndTrb1][_PFRECHONO]	:= aClone(aVarAux[_CFRECAPON])
	aPreFatura[nIndTrb1][_PFRECDESP]	:= aClone(aVarAux[_CFRECDESP])
	aPreFatura[nIndTrb1][_PFRECEVCO]	:= aClone(aVarAux[_CFRECEVCO])
	aPreFatura[nIndTrb1][_PFVLRCFIN]	:= aVarAux[_CFVLRCFIN]
	
	If nLenCtPFat >= nPosCont
		
		aPreFatura[nIndTrb1][_PFDSCCFI] 	:= aContPFat[nPosCont][_CTDSCCFI]	// Valor do Desc. s/ Condição Financeira
		aPreFatura[nIndTrb1][_PFVLRREAL]	:= aContPFat[nPosCont][_CTVLRREAL] // Valor real dos apontamentos
		
	EndIf
	
	// Dados para atualizacao da tabela FS4
	aPreFatura[nIndTrb1][_PFRECSFS4] := aClone(aVarAux[_CFRECSFS4])

EndDo

nIndTrb1-- // Ajusta para entrar no proximo While

While ++nIndTrb1 <= nLenPFat .and. aPreFatura[nIndTrb1][_PFENTIDADE] == _EJUNASSUN // Trata as junções de assuntos
	
	oProcess:IncRegua2(STR0020 + StrZero(nIndTrb1,4)) // "Processando apontamentos para pre-fatura " #### // //"Processando apontamentos para Pré-Fatura "
	
	// Adiciona elemento ao array de controle de pre-faturas
	
	aAdd(aContPFat,Array(_CTTAMARRAY))
	
	nPosCont := nLenCtPFat	:= Len(aContPFat)
	
	aContPFat[nLenCtPFat][_CTENTIDADE]	:= aPreFatura[nIndTrb1][_PFENTIDADE]
	aContPFat[nLenCtPFat][_CTCODENT]	:= aPreFatura[nIndTrb1][_PFCODENT]
	aContPFat[nLenCtPFat][_CTSEQUEN]	:= aPreFatura[nIndTrb1][_PFSEQUEN]	
	aContPFat[nLenCtPFat][_CTDTINI]		:= aPreFatura[nIndTrb1][_PFDTINI]
	aContPFat[nLenCtPFat][_CTDTFIM]		:= aPreFatura[nIndTrb1][_PFDTFIM]	
		
	// Faz o processamento
	aVarAux := GVM009CFin(aPreFatura[nIndTrb1][_PFCONTRA],aContPFat,_EJUNASSUN,;
									aPreFatura[nIndTrb1][_PFCODENT],Nil,aRecsFS4,aPreFatura[nIndTrb1][_PFMOEDA])
	
	nLenCtPFat	:= Len(aContPFat)
	
	aPreFatura[nIndTrb1][_PFVLRAPON]	:= aVarAux[_CFVLRAPON]
	aPreFatura[nIndTrb1][_PFVLRDESP]	:= aVarAux[_CFVLRDESP]
	aPreFatura[nIndTrb1][_PFVLREVCO]	:= aVarAux[_CFVLREVCO]
	aPreFatura[nIndTrb1][_PFRECHONO]	:= aClone(aVarAux[_CFRECAPON])
	aPreFatura[nIndTrb1][_PFRECDESP]	:= aClone(aVarAux[_CFRECDESP])
	aPreFatura[nIndTrb1][_PFRECEVCO]	:= aClone(aVarAux[_CFRECEVCO])
	aPreFatura[nIndTrb1][_PFVLRCFIN]	:= aVarAux[_CFVLRCFIN]
	
	If nLenCtPFat >= nPosCont
		
		aPreFatura[nIndTrb1][_PFDSCCFI] 	:= aContPFat[nPosCont][_CTDSCCFI]	// Valor do Desc. s/ Condição Financeira
		aPreFatura[nIndTrb1][_PFVLRREAL]	:= aContPFat[nPosCont][_CTVLRREAL] // Valor real dos apontamentos	
		
	EndIf
	
	// Dados para atualizacao da tabela FS4
	aPreFatura[nIndTrb1][_PFRECSFS4] := aClone(aVarAux[_CFRECSFS4])

EndDo

nIndTrb1-- // Ajusta para entrar no proximo While

While ++nIndTrb1 <= nLenPFat .and. aPreFatura[nIndTrb1][_PFENTIDADE] == _EASSUNTO // Trata os assuntos
	
	oProcess:IncRegua2(STR0020 + StrZero(nIndTrb1,4)) // "Processando apontamentos para pre-fatura " #### // //"Processando apontamentos para Pré-Fatura "
	
	// Adiciona elemento ao array de controle de pre-faturas
	aAdd(aContPFat,Array(_CTTAMARRAY))
	
	nPosCont := nLenCtPFat	:= Len(aContPFat)
	
	aContPFat[nLenCtPFat][_CTENTIDADE]	:= aPreFatura[nIndTrb1][_PFENTIDADE]
	aContPFat[nLenCtPFat][_CTCODENT]	:= aPreFatura[nIndTrb1][_PFCODENT]
	aContPFat[nLenCtPFat][_CTSEQUEN]	:= aPreFatura[nIndTrb1][_PFSEQUEN]
	aContPFat[nLenCtPFat][_CTDTINI]		:= aPreFatura[nIndTrb1][_PFDTINI]
	aContPFat[nLenCtPFat][_CTDTFIM]		:= aPreFatura[nIndTrb1][_PFDTFIM]
		
	// Faz o processamento
	
	aVarAux := GVM009CFin(aPreFatura[nIndTrb1][_PFCONTRA],aContPFat,_EASSUNTO,;
									aPreFatura[nIndTrb1][_PFCODENT],Nil,aRecsFS4,aPreFatura[nIndTrb1][_PFMOEDA])
	
	nLenCtPFat	:= Len(aContPFat)
	
	aPreFatura[nIndTrb1][_PFVLRAPON]	:= aVarAux[_CFVLRAPON]
	aPreFatura[nIndTrb1][_PFVLRDESP]	:= aVarAux[_CFVLRDESP]
	aPreFatura[nIndTrb1][_PFVLREVCO]	:= aVarAux[_CFVLREVCO]
	aPreFatura[nIndTrb1][_PFRECHONO]	:= aClone(aVarAux[_CFRECAPON])
	aPreFatura[nIndTrb1][_PFRECDESP]	:= aClone(aVarAux[_CFRECDESP])
	aPreFatura[nIndTrb1][_PFRECEVCO]	:= aClone(aVarAux[_CFRECEVCO])
	aPreFatura[nIndTrb1][_PFVLRCFIN]	:= aVarAux[_CFVLRCFIN]
	
	If nLenCtPFat >= nPosCont
		
		aPreFatura[nIndTrb1][_PFDSCCFI] 	:= aContPFat[nPosCont][_CTDSCCFI]	// Valor do Desc. s/ Condição Financeira
		aPreFatura[nIndTrb1][_PFVLRREAL]	:= aContPFat[nPosCont][_CTVLRREAL] // Valor real dos apontamentos
		
	EndIf
	
	// Dados para atualizacao da tabela FS4
	aPreFatura[nIndTrb1][_PFRECSFS4] := aClone(aVarAux[_CFRECSFS4])

EndDo

nIndTrb1-- // Ajusta para entrar no proximo While

While ++nIndTrb1 <= nLenPFat .and. aPreFatura[nIndTrb1][_PFENTIDADE] == _EJVIRTUAL // Trata os contratos
	
	oProcess:IncRegua2(STR0020 + StrZero(nIndTrb1,4)) // "Processando apontamentos para pre-fatura " #### // //"Processando apontamentos para Pré-Fatura "
	
	// Adiciona elemento ao array de controle de pre-faturas
	
	aAdd(aContPFat,Array(_CTTAMARRAY))
	
	nPosCont := nLenCtPFat	:= Len(aContPFat)
	
	aContPFat[nLenCtPFat][_CTENTIDADE]	:= aPreFatura[nIndTrb1][_PFENTIDADE]
	aContPFat[nLenCtPFat][_CTCODENT]	:= aPreFatura[nIndTrb1][_PFCODENT]
	aContPFat[nLenCtPFat][_CTSEQUEN]	:= aPreFatura[nIndTrb1][_PFSEQUEN]	
	aContPFat[nLenCtPFat][_CTDTINI]		:= aPreFatura[nIndTrb1][_PFDTINI]
	aContPFat[nLenCtPFat][_CTDTFIM]		:= aPreFatura[nIndTrb1][_PFDTFIM]	
	
	// Faz o processamento
	
	aVarAux := GVM009CFin(aPreFatura[nIndTrb1][_PFCONTRA],aContPFat,Nil,Nil,;
									aPreFatura[nIndTrb1][_PFASSUNT],aRecsFS4,aPreFatura[nIndTrb1][_PFMOEDA])
	
	nLenCtPFat	:= Len(aContPFat)
	
	aPreFatura[nIndTrb1][_PFVLRAPON]	:= aVarAux[_CFVLRAPON]
	aPreFatura[nIndTrb1][_PFVLRDESP]	:= aVarAux[_CFVLRDESP]
	aPreFatura[nIndTrb1][_PFVLREVCO]	:= aVarAux[_CFVLREVCO]
	aPreFatura[nIndTrb1][_PFRECHONO]	:= aClone(aVarAux[_CFRECAPON])
	aPreFatura[nIndTrb1][_PFRECDESP]	:= aClone(aVarAux[_CFRECDESP])
	aPreFatura[nIndTrb1][_PFRECEVCO]	:= aClone(aVarAux[_CFRECEVCO])
	aPreFatura[nIndTrb1][_PFVLRCFIN]	:= aVarAux[_CFVLRCFIN]
	
	If nLenCtPFat >= nPosCont
		
		aPreFatura[nIndTrb1][_PFDSCCFI] 	:= aContPFat[nPosCont][_CTDSCCFI]	// Valor do Desc. s/ Condição Financeira
		aPreFatura[nIndTrb1][_PFVLRREAL]	:= aContPFat[nPosCont][_CTVLRREAL] // Valor real dos apontamentos
		
	EndIf
	
	// Dados para atualizacao da tabela FS4
	aPreFatura[nIndTrb1][_PFRECSFS4] := aClone(aVarAux[_CFRECSFS4])

EndDo

oProcess:IncRegua1(STR0013,1) //"Andamento Global"
oProcess:SetRegua2(nLenPFat)

GVM009PFat(aPreFatura,aContPFat,oProcess)

LimpaSemaf(aArqTrava) // Faz a limpeza dos semaforos

oProcess:IncRegua1(STR0013,1) //"Andamento Global"
oProcess:SetRegua2(1)
oProcess:IncRegua2(STR0021,1) //"Concluído"

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009CFin   ³Autor ³  Alexandre B. Silva  ³Data³ 23/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo dos valores para pre-fatura e corte dos apontam.   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parâmetros :   -> cContrato - Código do contrato (Codigo + sequencia - para controle de versoes)
-> aContPFat - Array de para geração do arquivo de controle de pré-faturas
-> cEntidade - Tipo de entidade
-> cCodEnt	 - Código da entidade
-> aAssuntos - Array com os códigos de assunto que fazer parte da geração (apenas para condicoes financeiras geradas por grupo de junção)
-> aRecsFS4	- Array com recnos e valores de condicoes financeiras, para acumulo de saldo (apenas para maximo e limite de horas/valor)
-> cMoedaPF - Moeda da pre-fatura que esta sendo gerada

ATENCAO : -> Não alterar referências à cContrato e FSC_CODIGO. A primeira é formada por Cod.+Seq, e é utilizada onde
é necessária a verificação do controle de versões de contrato.
*/
Static Function GVM009CFin(cContrato,aContPFat,cEntidade,cCodEnt,aAssuntos,aRecsFS4,cMoedaPF)

Local aRetorno	 := {}
Local nValCFin 	 := 0
Local nTotApon 	 := 0
Local nHorApon 	 := 0
Local nPesoApon	 := 0.00 // Valor utilizado para valorizar faixas para tabela progr. de valores/horas
Local nFxFim	 := 0.00 // Valor a ser utilizado como limite superior para faixas progressivas
Local aValFaix 	 := {}
Local aRecFSB	 := {} // Recnos dos assuntos, utilizada pelas tabelas est./progr. de assuntos para atualizacao do vlr. faturado
Local nPerc		 := 0.00
Local nCompara 	 := 0.00
Local nLenContPF := Len(aContPFat)
Local dDtIni	 := cTod("  /  /  ")
Local dDtIniPer	 := aContPFat[nLenContPF][_CTDTINI] // Data inicial do período de faturamento
Local dDtFim	 := aContPFat[nLenContPF][_CTDTFIM] // Data final do período de faturamento
Local nLenAux	 := 0
Local nLoop		 := 0
Local nPercAux	 := 0
Local aVarAux	 := {} // Array temporário para uso generico
Local nTotVlrApo := 0.00 // Variavel auxiliar para acumular valores totais (reais) dos apontamentos (sem retificacoes)
Local nTotHrReal := 0.00 // Acumulador de horas reais de apontamentos
Local nTotHrPFat := 0.00 // Acumulador de horas pre-faturadas de apontamentos
Local cUsaApon	 := ""

DEFAULT aAssuntos := {}
DEFAULT cEntidade := ""
DEFAULT cCodEnt	  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificar porque perde-se os brancos na atribuicao de array ³
//³uma variável - Alexandre ?????????????????                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Adequação dos campos que podem perder tamanhos devido a alltrim interno
cContrato := PadR(cContrato,TamSX3("FSC_CODIGO")[1]+TamSX3("FSC_SEQ")[1]," ")

If cEntidade == _EJUNASSUN .and. !Empty(cCodEnt) // Junção de assunto
	                                 
	cCodEnt := PadR(cCodEnt,TamSX3("FT7_CODIGO")[1]," ")

ElseIf cEntidade == _EASSUNTO .and. !Empty(cCodEnt) // Assunto

	cCodEnt := PadR(cCodEnt,TamSX3("FSB_CODIGO")[1]," ")

EndIf

aContPFat[nLenContPF][_CTDSCCFI] := 0 // Inicializador do campo de desc. de cond. financeira

FSC->(DbOrderNickName("FSC_CODIGO"))
FS4->(DbOrderNickName("FS4_CONTRA"))

FSC->(DbSeek(xFilial("FSC")+cContrato))

// Determina data de início de leitura de apontamentos, se for a primeira passagem, utiliza o início de vigência
dDtIni := If(aContPFat[nLenContPF][_CTSEQUEN]=='001',FSC->FSC_DTVIG,dDtIniPer)

If mv_par02 == 2 // Não gera retificacao automatica, vai tratar como horas livres
	
	aRetorno := GVM009HLiv(FSC->FSC_CODIGO,dDtIni,dDtFim,FSC->FSC_CONDFI,;
									cEntidade,cCodEnt,aAssuntos,cMoedaPF) // Atualiza apontamentos
	aAdd(aRetorno,0.00)
	aAdd(aRetorno,{})
	
Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicio da chamada às funcoes de calculo e corte de acordo com a condicao  ³
	//³financeira do contrato.                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	Do Case
		
		Case FSC->FSC_CONDFI == '01' // Horas Livres
			
			aRetorno := GVM009HLiv(FSC->FSC_CODIGO,dDtIni,dDtFim,FSC->FSC_CONDFI,;
											cEntidade,cCodEnt,aAssuntos,cMoedaPF) // Atualiza Apontamentos
			aAdd(aRetorno,0.00)
			aAdd(aRetorno,{})
			
		Case FSC->FSC_CONDFI == '02' // Maximo de Horas ou Valor
			
			FS4->(DbSeek(xFilial("FS4")+cContrato))
			
			If FS4->FS4_FLGLIM == "2" .and. ; // Máximo por vigência e não terminou a mesma, não faz nada
				FS4->FS4_FATMAX == "2" .and. (Empty(FSC->FSC_VIGFIN) .or. FSC->FSC_VIGFIN > dDtFim)
			
				aRetorno := {0.00,0.00,0.00,{},{},{},{},0.00,{}}
				
			Else                      

				// Verifica se é máximo por vigência e faturado no final da vigência
				If FS4->FS4_FLGLIM == "2" .and. FS4->FS4_FATMAX == "2" 
				
					dDtIni	:= FSC->FSC_DTVIG // Como atingiu a vigência, data inicial passa a ser a do início da vigência
					
				EndIf				
			
				aRetorno := GVM009Max(FSC->FSC_CODIGO,dDtIni,dDtFim,FS4->FS4_LIMITE,;
								FS4->FS4_TPFAIX,FSC->FSC_CONDFI,@nHorApon,aRecsFS4,cMoedaPF,@aContPFat[nLenContPF][_CTDSCCFI])
				
				aAdd(aRetorno,0.00)

				If FS4->FS4_FLGLIM == "2" // Limitado por total da vigência
	
					// Insere array com os dados do FS4
					aAdd(aRetorno,{Array(_FSTAMARRAY)})
					aRetorno[_CFRECSFS4][1][_FS4RECNO]  := FS4->(Recno())
					aRetorno[_CFRECSFS4][1][_FS4VLRCFI] := aRetorno[_CFVLRAPON]
					aRetorno[_CFRECSFS4][1][_FS4HORCFI] := nHorApon
					aRetorno[_CFRECSFS4][1][_FS4DATFAT] := ctod("  /  /  ")
					
					// Acumula saldos para tratamento de contratos posteriores
					If (nCompara := aScan(aRecsFS4,{ | _aRecs | _aRecs[1] == FS4->(Recno()) } ) ) > 0
					
						aRecsFS4[nCompara][_FS4VLRCFI] += aRetorno[_CFVLRAPON]
						aRecsFS4[nCompara][_FS4HORCFI] += nHorApon
						
					Else
					
						aAdd(aRecsFS4,aClone(aRetorno[_CFRECSFS4][1]))
						
					EndIf
					
				Else
				
					aAdd(aRetorno,{})
					
				EndIf

			EndIf
			
			nCompara := 0

		Case FSC->FSC_CONDFI == '03' // Limite de Horas ou Valor
			
			FS4->(DbSeek(xFilial("FS4")+cContrato))
			
			aRetorno := GVM009Limit(FSC->FSC_CODIGO,dDtIni,dDtFim,FS4->FS4_LIMITE,FSC->FSC_CONDFI,;
							@aContPFat[nLenContPF][_CTDSCCFI],@nHorApon,aRecsFS4,cMoedaPF)

			aAdd(aRetorno,0.00)
			
			// Atualiza valor acumulado da faixa se for limitado por total da vigência
			
			If FS4->FS4_FLGLIM == "2" // Limitado por total da vigência
				
				// Insere array com os dados do FS4
				aAdd(aRetorno,{Array(_FSTAMARRAY)})
				aRetorno[_CFRECSFS4][1][_FS4RECNO]  := FS4->(Recno())
				aRetorno[_CFRECSFS4][1][_FS4VLRCFI] := aRetorno[_CFVLRAPON]
				aRetorno[_CFRECSFS4][1][_FS4HORCFI] := nHorApon
				aRetorno[_CFRECSFS4][1][_FS4DATFAT] := ctod("  /  /  ")
				
				// Acumula saldos para tratamento de contratos posteriores
				If (nCompara := aScan(aRecsFS4,{ | _aRecs | _aRecs[1] == FS4->(Recno()) } ) ) > 0
				
					aRecsFS4[nCompara][_FS4VLRCFI] += aRetorno[_CFVLRAPON]
					aRecsFS4[nCompara][_FS4HORCFI] += nHorApon
					
				Else
				
					aAdd(aRecsFS4,aClone(aRetorno[_CFRECSFS4][1]))
					
				EndIf
				
			Else
			
				aAdd(aRetorno,{})
				
			EndIf

			nCompara := 0

		Case FSC->FSC_CONDFI == '04' // Não Faturado
			
			FS4->(DbSeek(xFilial("FS4")+cContrato))

			aRetorno := GVM009NFat(FSC->FSC_CODIGO,dDtIni,dDtFim,FSC->FSC_CONDFI,FS4->FS4_FATDES=="2",;
											cEntidade,cCodEnt,aAssuntos,cMoedaPF)
			aAdd(aRetorno,0.00)
			aAdd(aRetorno,{})
			
		Case FSC->FSC_CONDFI == '05' // Fechado por Valor
			
			nValCFin := 0.00
			aVarAux	:= {}

			FS4->(DbSeek(xFilial("FS4")+cContrato))
			
			cUsaApon := FS4->FS4_APONTA

			If nTipoHon != 2 // Honorarios ou ambos

				While	!FS4->(Eof()) .and. FS4->FS4_FILIAL+FS4->FS4_CONTRA+FS4->FS4_SEQ == xFilial("FS4")+cContrato
					
					If Empty(FS4->FS4_DTPFAT) // Verifica se ainda existe data em aberto para faturamento
						
						If FS4->FS4_DTEMIS >= aContPFat[nLenContPF][_CTDTINI] .and. ;
							FS4->FS4_DTEMIS <= aContPFat[nLenContPF][_CTDTFIM]
							
							nValCFin += FS4->FS4_VLRTIT
							
							aAdd(aVarAux,{FS4->(Recno()),0.00,0.00,dDataBase})
							
						EndIf
						
					EndIf
					
					FS4->(DbSkip())
				
				EndDo

			EndIf

			aRetorno := GVM009Fech(FSC->FSC_CODIGO,dDtIni,dDtFim,FSC->FSC_CONDFI,nValCFin,cUsaApon,cMoedaPF)

			aAdd(aRetorno,nValCFin)
			aAdd(aRetorno,aClone(aVarAux))

		Case FSC->FSC_CONDFI == '06' // Valor Fixo por Periodo
			
			If nTipoHon != 2 // Honorarios ou ambos

				FS4->(DbSeek(xFilial("FS4")+cContrato))
				nValCFin := FS4->FS4_VLRTOT
				
			EndIf
			
			aRetorno := GVM009Fixo(FSC->FSC_CODIGO,dDtIni,dDtFim,FSC->FSC_CONDFI,nValCfin,cMoedaPF)
			aAdd(aRetorno,nValCFin)
			aAdd(aRetorno,{})
						
		Case FSC->FSC_CONDFI == '07' // Tabela Estatica de Horas ou Valor
			
			FS4->(DbSeek(xFilial("FS4")+cContrato))
			
			If nTipoHon != 2 // Honorarios ou ambos

				aValFaix := GVM009TApo(FSC->FSC_CODIGO, dDtIni, dDtFim,cMoedaPF) // Acumula Valores e Horas
				nTotApon := aValFaix[1]
				nHorApon := aValFaix[2]
				
				aContPFat[nLenContPF][_CTDSCCFI] := nTotApon // Guarda total para calculo de desc. s/ cond. financeira
				
				If FS4->FS4_TPFAIX == "1" // Valor
					
					nCompara := nTotApon
					
				Else // Horas
					
					nCompara := nHorApon
					
				EndIf
				
				While !FS4->(Eof()) .and. FS4->FS4_FILIAL+FS4->FS4_CONTRA+FS4->FS4_SEQ == xFilial("FS4")+cContrato
					
					If FS4->FS4_FXINI <= nCompara .and. nCompara <= FS4->FS4_FXFIN // Total dentro da Faixa atual
						
						If !Empty(FS4->FS4_PERC) // Trata por percentual a ser cobrado
							
							nPerc := FS4->FS4_PERC / 100
							
							nValCFin	:= nTotApon * nPerc
							
						Else // Trata por valor
							
							nValCFin := FS4->FS4_VLRTOT
							
							nPerc := nValCFin / nTotApon
													
						EndIf
						
						Exit
						
					EndIf
					
					FS4->(DbSkip())
					
				EndDo
				
				nPercAux := If(nPerc > 1,1,nPerc)
				
			Else
			
				nPerc := 1
				nPercAux := 1
				
			EndIf

			aRetorno := GVM009Faix(FSC->FSC_CODIGO, dDtIni, dDtFim,FSC->FSC_CONDFI,nPercAux,nValCFin,cMoedaPF)
			// Se o valor for maior que os apont., guarda a diferença na cond. financeira, senão zera
			aAdd(aRetorno,If(nPerc > 1,nValCFin -= nTotApon,0.00))
			aAdd(aRetorno,{})	
			
		Case FSC->FSC_CONDFI == '08' // Tabela Progressiva de Horas ou Valor
			
			FS4->(DbSeek(xFilial("FS4")+cContrato))
			
			If nTipoHon != 2 // Honorarios ou ambos
            
				//-- Obtem o Percentual pelo total do contrato
				aValFaix := GVM009TApo(FSC->FSC_CODIGO,dDtIni,dDtFim,cMoedaPF) // Acumula Valores e Horas
				nTotApon := aValFaix[1]
				nHorApon := aValFaix[2]
				
				If FS4->FS4_TPFAIX == "1" // Valor
					
					nCompara 	:= nTotApon // Total dos Apontamentos
					nPesoApon	:= 1 // Peso para cálculo de percentual
					
				Else // Horas
					
					nCompara 	:= nHorApon
					nPesoApon	:= nTotApon / nHorApon // Valor médio para cálculo de percentual
					
				EndIf
				
				While !FS4->(Eof()) .and. FS4->FS4_FILIAL+FS4->FS4_CONTRA+FS4->FS4_SEQ == xFilial("FS4")+cContrato .and. ;
					FS4->FS4_FXINI <= nCompara
					
					nFxFim := If(FS4->FS4_FXFIN <= nCompara,FS4->FS4_FXFIN,nCompara)
					
					If !Empty(FS4->FS4_PERC) // Trata por percentual a ser cobrado
						
						nValCFin += ((nFxFim - FS4->FS4_FXINI + 0.01) * nPesoApon) * (FS4->FS4_PERC / 100)
						
					Else // Trata por valor
						
						nValCFin += FS4->FS4_VLRTOT
						
					EndIf
					
					FS4->(DbSkip())
					
				EndDo
				
				nPerc := nValCFin / nTotApon
	
				nPercAux := If(nPerc > 1,1,nPerc)

				//-- Gera a pré-fatura respeitando junções de contrato.
				aValFaix := GVM009TApo(FSC->FSC_CODIGO,dDtIni,dDtFim,cMoedaPF,cEntidade,cCodEnt,aAssuntos) // Acumula Valores e Horas
				nTotApon := aValFaix[1]
				nHorApon := aValFaix[2]
				nValCFin := nTotApon * nPerc
				
				aContPFat[nLenContPF][_CTDSCCFI] := nTotApon // Guarda total para calculo de desc. s/ cond. financeira

			Else
			
				nPerc := 1
				nPercAux := 1
				
			EndIf
        
			
			aRetorno := GVM009Faix(FSC->FSC_CODIGO,dDtIni, dDtFim,FSC->FSC_CONDFI,nPercAux,nValCFin,cMoedaPF,cEntidade,cCodEnt,aAssuntos)
			aAdd(aRetorno,If(nPerc > 1,nValCFin -= nTotApon,0.00))
			aAdd(aRetorno,{})
			
		Case FSC->FSC_CONDFI == '09' // Tabela Estatica de Assuntos
			
   		If nTipoHon != 2 // Honorarios ou ambos
   		
				nCompara := GVM009TotAs(FSC->FSC_CODIGO,dDtIniPer,dDtFim,aRecFSB)

   			FS4->(DbSeek(xFilial("FS4")+cContrato))
	
				While !FS4->(Eof()) .and. FS4->FS4_FILIAL+FS4->FS4_CONTRA+FS4->FS4_SEQ == xFilial("FS4")+cContrato
					
					If FS4->FS4_FXINI <= nCompara .and. nCompara <= FS4->FS4_FXFIN // Total dentro da Faixa atual
						
						If !Empty(FS4->FS4_VLRUNI) // Trata por valor unitario
							
							nValCFin := nCompara * FS4->FS4_VLRUNI
							
						Else // Trata por valor total
							
							nValCFin := FS4->FS4_VLRTOT
							
						EndIf
						
						Exit
						
					EndIf
					
					FS4->(DbSkip())
					
				EndDo
				
			EndIf
			
			// Reposiciona no primeiro elemento para verificar se considera ou não apontamentos
			FS4->(DbSeek(xFilial("FS4")+cContrato)) 			
			
			aRetorno := GVM009FxAss(FSC->FSC_CODIGO,dDtIni,dDtFim,FSC->FSC_CONDFI,aRecFSB,;
							nValCFin,NoRound(nValCFin / nCompara,2),cMoedaPF)
			aAdd(aRetorno,nValCFin)
			aAdd(aRetorno,{})
			
		Case FSC->FSC_CONDFI == '10' // Tabela Progressiva de Assuntos
			
			If nTipoHon != 2 //Honorarios ou ambos

				nCompara := GVM009TotAs(FSC->FSC_CODIGO,dDtIniPer,dDtFim,aRecFSB)
				
				FS4->(DbSeek(xFilial("FS4")+cContrato))
				
				While !FS4->(Eof()) .and. FS4->FS4_FILIAL+FS4->FS4_CONTRA+FS4->FS4_SEQ == xFilial("FS4")+cContrato
					
					If FS4->FS4_FXFIN < nCompara // Total acima da Faixa atual
						
						If !Empty(FS4->FS4_VLRUNI) // Trata por valor unitario
							
							nValCFin += (FS4->FS4_FXFIN - FS4->FS4_FXINI + 1) * FS4->FS4_VLRUNI
							
						Else // Trata por valor total
							
							nValCFin += FS4->FS4_VLRTOT
							
						EndIf
						
					Else // Total Dentro da Faixa Atual
						
						If !Empty(FS4->FS4_VLRUNI) // Trata por valor unitario
							
							nValCFin += (nCompara - FS4->FS4_FXINI + 1) * FS4->FS4_VLRUNI
							
						Else // Trata por valor total
							
							nValCFin += FS4->FS4_VLRTOT
							
						EndIf
						
						Exit
						
					EndIf
					
					FS4->(DbSkip())
					
				EndDo
				
			EndIf
			
			// Reposiciona no primeiro elemento para verificar se considera ou não apontamentos
			FS4->(DbSeek(xFilial("FS4")+cContrato)) 			
			
			aRetorno := GVM009FxAss(FSC->FSC_CODIGO,dDtIni,dDtFim,FSC->FSC_CONDFI,aRecFSB,nValCFin,;
											NoRound(nValCFin / nCompara,2),cMoedaPF)
			aAdd(aRetorno,nValCFin)
			aAdd(aRetorno,{})
			
		Case FSC->FSC_CONDFI == '11' // Exito na Conclusao
			
			FS4->(DbSeek(xFilial("FS4")+cContrato))
			aRetorno := GVM009Exit(FSC->FSC_CODIGO,dDtIni,dDtFim,FSC->FSC_CONDFI,cEntidade,cCodEnt,aAssuntos,cMoedaPF)
			aAdd(aRetorno,0.00)
			aAdd(aRetorno,{})
			
		Case FSC->FSC_CONDFI == '12' // Por Ato Ocorrido
			
			FS4->(DbSeek(xFilial("FS4")+cContrato))
			aRetorno := GVM009Ato(FSC->FSC_CODIGO,dDtIni,dDtFim,FSC->FSC_CONDFI,cEntidade,cCodEnt,aAssuntos,cMoedaPF)
			aAdd(aRetorno,0.00)
			aAdd(aRetorno,{})
			
		OtherWise
			
			aRetorno := {0.00,0.00,0.00,{},{},{},{},0.00,{}}
			
	EndCase
	
EndIf

// Alimenta array de controle de pre-faturas

aContPFat[nLenContPF][_CTCONTRATO] 	:= FSC->FSC_CODIGO
aContPFat[nLenContPF][_CTASSUNTO]	:= ""
aContPFat[nLenContPF][_CTCONTATO]	:= FSC->FSC_CONTATO
aContPFat[nLenContPF][_CTCONDFIN]	:= If(mv_par02 == 2,'01',FSC->FSC_CONDFI)
aContPFat[nLenContPF][_CTVLRAPON]	:= aRetorno[_CFVLRAPON]
aContPFat[nLenContPF][_CTVLRDESP]	:= aRetorno[_CFVLRDESP]
aContPFat[nLenContPF][_CTVLREVCO]	:= aRetorno[_CFVLREVCO]
aContPFat[nLenContPF][_CTVLRCFIN]	:= aRetorno[_CFVLRCFIN]
aContPFat[nLenContPF][_CTVLRREFE]	:= nCompara

If aContPFat[nLenContPF][_CTDSCCFI] != 0
	
	aContPFat[nLenContPF][_CTDSCCFI]	-= aRetorno[_CFVLRAPON] // Desconto de Cond. Financeira
	
EndIf

If cEntidade == "1" // Junção de contrato

	aContPFat[nLenContPF][_CTSTATUS] := '2'

Else

	aContPFat[nLenContPF][_CTSTATUS]		:= FSC->FSC_STATUS
	
EndIf

// Atualiza data de ultima pre-fatura no contrato, se houver dados para geração
If !Empty(aRetorno[_CFRECAPON]) .or. ;
	!Empty(aRetorno[_CFRECDESP]) .or. ;
	!Empty(aRetorno[_CFRECEVCO]) .or. ;
	!Empty(aRetorno[_CFVLRCFIN])
		
	// Gera linhas de controle para os assuntos
	
	FSB->(DbOrderNickName("FSB_CONTRA"))

	For nLoop := 1 to Len(aRetorno[_CFASSUNTOS])	
		
		aAdd(aContPFat,Array(_CTTAMARRAY))
		nLenAux	:= Len(aContPFat)
		
		FSB->(DbSeek(xFilial("FSB")+aRetorno[_CFASSUNTOS][nLoop][_ASCONTRA]+ aRetorno[_CFASSUNTOS][nLoop][_ASCODIGO]))
		
		aContPFat[nLenAux][_CTENTIDADE]		:= aContPFat[nLenContPF][_CTENTIDADE]
		aContPFat[nLenAux][_CTCODENT]		:= aContPFat[nLenContPF][_CTCODENT]
		aContPFat[nLenAux][_CTSEQUEN]		:= aContPFat[nLenContPF][_CTSEQUEN]
		aContPFat[nLenAux][_CTCONTRATO] 	:= aContPFat[nLenContPF][_CTCONTRATO]
		aContPFat[nLenAux][_CTASSUNTO]		:= aRetorno[_CFASSUNTOS][nLoop][_ASCODIGO]
		aContPFat[nLenAux][_CTCONTATO]		:= FSB->FSB_CONTAT
		aContPFat[nLenAux][_CTDTINI]	 	:= aContPFat[nLenContPF][_CTDTINI]
		aContPFat[nLenAux][_CTDTFIM]	 	:= aContPFat[nLenContPF][_CTDTFIM]		
		aContPFat[nLenAux][_CTCONDFIN]		:= aContPFat[nLenContPF][_CTCONDFIN]
		aContPFat[nLenAux][_CTVLRAPON]		:= aRetorno[_CFASSUNTOS][nLoop][_ASVLRAPON]
		aContPFat[nLenAux][_CTVLRDESP]		:= aRetorno[_CFASSUNTOS][nLoop][_ASVLRDESP]
		aContPFat[nLenAux][_CTVLREVCO]		:= aRetorno[_CFASSUNTOS][nLoop][_ASVLREVCO]
		aContPFat[nLenAux][_CTVLRCFIN]		:= aRetorno[_CFASSUNTOS][nLoop][_ASVLRCFIN]
		aContPFat[nLenAux][_CTVLRREFE]		:= 0.00
		aContPFat[nLenAux][_CTDSCCFI]		:= 0.00
		aContPFat[nLenAux][_CTSTATUS]		:= FSB->FSB_STATUS
		aContPFat[nLenAux][_CTVLRREAL]		:= aRetorno[_CFASSUNTOS][nLoop][_ASVLRREAL]
		aContPFat[nLenAux][_CTHRREAL]		:= aRetorno[_CFASSUNTOS][nLoop][_ASHRREAL]
		aContPFat[nLenAux][_CTHRPFAT]		:= aRetorno[_CFASSUNTOS][nLoop][_ASHRPFAT]
		
		// Acumula valores sem retificacao
		nTotVlrApo += aRetorno[_CFASSUNTOS][nLoop][_ASVLRREAL]
		nTotHrReal += aRetorno[_CFASSUNTOS][nLoop][_ASHRREAL]
		nTotHrPFat += aRetorno[_CFASSUNTOS][nLoop][_ASHRPFAT]

	Next nLoop
	
	// Atualiza controle do contrato com valores totais (sem retificacao)
	aContPFat[nLenContPF][_CTVLRREAL] := nTotVlrApo
	aContPFat[nLenContPF][_CTHRREAL]  := nTotHrReal
	aContPFat[nLenContPF][_CTHRPFAT]  := nTotHrPFat
	
Else
	
	// Elimina Linha do Vetor de Controle de Pre-Faturas
	
	aDel(aContPFat,nLenContPF)
	aSize(aContPFat,nLenContPF - 1)
	
EndIf

Return aRetorno

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009HLiv   ³Autor ³  Alexandre B. Silva  ³Data³ 24/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acumula apontamentos para cond. financeira 'Horas Livres'  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
// Parametros : 	cContrato -> Codigo do Contrato
//				 	dDtIni -> data inicial para selecao
//				 	dDtFim -> data final para selecao
//					cCondFi -> Cod.Cond.Fin.
//				 	cEntidade -> tipo de entidade (somente para junção de assuntos e assuntos)
//              	cCodEnt	  -> Código da entidade (somente para junção de assuntos e assuntos)
//					aAssuntaux -> Array de assuntos (para geração por grupo de junção de assuntos)
//					cMoedaPF -> Moeda da pre-fatura
Static Function GVM009HLiv(cContrato,dDtIni,dDtFim,cCondFi,cEntidade,cCodEnt,aAssuntAux,cMoedaPF)

// Array com os valores de retorno de honorarios, despesas e eventos contratuais + arrays de recnos dos registros
// Elemento 1 (_CFVLRAPON)  - Valor dos apontamentos de honorarios
// Elemento 2 (_CFVLRDESP)  - Valor das despesas
// Elemento 3 (_CFVLREVCO)  - Valor dos eventos contratuais
// Elemento 4 (_CFRECAPON)  - Array com os recnos,cod.de retificacao e saldos dos apontamentos de honorarios (FSL)
// Elemento 5 (_CFRECDESP)  - Array com os recnos das despesas (FSI)
// Elemento 6 (_CFRECEVCO)  - Array com os recnos dos eventos contratuais (FSR)
// Elemento 7 (_CFASSUNTOS) - Array com os códigos e valores de assuntos que fizeram parte da geração
Local aRetorno := { 0.00, 0.00, 0.00, {}, {}, {}, {} }

Local nPosAssunt	:= 0 // Posicao do assunto no array de retorno

Local cSpaceID		:= Space(TamSX3("FSP_IDPFAT")[1]) // Var. para loop de leitura de apontamentos em aberto

Local cChaveIni		:= ""
Local cChaveFim		:= ""

Local nPerDscCon	:= FSC->FSC_DESCON
Local cRetDscCon	:= If(!Empty(nPerDscCon),"015","")
Local nLoop			:= 0
Local nSldApon		:= 0.00 // Variavel auxiliar para calculo do valor liquido do apontamento (em horas)
Local nValUnit		:= 0.00 // Variavel auxiliar para calculo do valor unitario em outra moeda, qdo necessario

Local nLenArr		:= 0 // Variavel auxiliar para ponteiro de final de array

DEFAULT aAssuntAux	:= {}
DEFAULT cEntidade 	:= ""
DEFAULT cCodEnt		:= ""

If Empty(cEntidade)  // Junção de contratos ou contrato
	
	cChaveIni	:= cSpaceID+cContrato+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+cContrato+Dtos(dDtFim)
	FSL->(DbOrderNickName("FSL_IDCONT"))
	FSI->(DbOrderNickName("FSI_IDCONT"))
	FSR->(DbOrderNickName("FSR_IDCONT"))
	
ElseIf cEntidade == _EJUNASSUN // Junção de Assuntos
	
	FS7->(DbOrderNickName("FS7_CODIGO"))
	
	FS7->(DbSeek(xFilial("FS7")+cCodEnt))
	
	FS7->( DbEval( { || aAdd(aAssuntAux,FS7->FS7_ASSUNT) },Nil,;
	{ || FS7->FS7_FILIAL + FS7->FS7_CODIGO == xFilial("FS7")+cCodEnt }, Nil, Nil , .T. ) )
	
	aAssuntAux := Asort(aAssuntAux)

	cChaveIni	:= cSpaceID+aAssuntAux[1]+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+aTail(aAssuntAux)+Dtos(dDtFim)
	
	FSL->(DbOrderNickName("FSL_IDASSU"))
	FSI->(DbOrderNickName("FSI_IDASSU"))
	FSR->(DbOrderNickName("FSR_IDASSU"))
	
Else // Assunto
	
	cChaveIni	:= cSpaceID+cCodEnt+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+cCodEnt+Dtos(dDtFim)
	
	FSL->(DbOrderNickName("FSL_IDASSU"))
	FSI->(DbOrderNickName("FSI_IDASSU"))
	FSR->(DbOrderNickName("FSR_IDASSU"))
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de honorários³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSL->(DbSeek(xFilial("FSL")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSL->(Eof())

	While !FSL->(Eof()) .and. FSL->FSL_FILIAL == xFilial("FSL") .and. ;
		FSL->FSL_IDPFAT + If(Empty(cEntidade),FSL->FSL_CONTRA,FSL->FSL_ASSUNT) + DtoS(FSL->FSL_DATA) <= cChaveFim
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSL->FSL_ASSUNT } ) == 0
		
			FSL->(DbSkip())
			Loop
			
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSL->FSL_DATA >= dDtIni .and. FSL->FSL_DATA <= dDtFim)
		
			FSL->(DbSkip())
			Loop
			
		EndIf
		
      // Verifica o contrato do apontamento (validacao para transferencia)
		
		If FSL->FSL_CONTRA != cContrato
		
			FSL->(DbSkip())
			Loop
			
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSL", nTipoHon)
			
			FSL->(DbSkip())
			Loop
			
		EndIf

		aAdd(aRetorno[_CFRECAPON],{FSL->(Recno()),"",0.00,cRetDscCon,nPerDscCon,FSL->FSL_APPRIM}) // Guarda o Recno(),cod.de retificacao e saldo do registro para posterior processamento
		
		FSL->(DbSkip())
		
	EndDo
	
	aRetorno[_CFVLRAPON] := GVM009Reti("FSL",aRetorno[_CFRECAPON],,cCondFi,,,cMoedaPF) // Chama função de retificacao
	
	// Carrega valores referentes a cada assunto

	For nLoop := 1 To Len(aRetorno[_CFRECAPON])
	
		FSL->(DbGoTo(aRetorno[_CFRECAPON][nLoop][_RERECNO]))

		nSldApon := FSL->FSL_SALDO - aRetorno[_CFRECAPON][nLoop][_REVLRAUT] - aRetorno[_CFRECAPON][nLoop][_REVLRDSC]

		// Calcula valor unitario
		nValUnit := If(FSL->FSL_MOEDA != cMoedaPF,;
								xMoeda(FSL->FSL_VLRUNI,Val(FSL->FSL_MOEDA),Val(cMoedaPF),dDataBase),;
								FSL->FSL_VLRUNI)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSL->FSL_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSL->FSL_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSL->FSL_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= nSldApon * nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= nSldApon

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRAPON]	+= (nSldApon * nValUnit)
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRREAL]	+= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0.00)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]		+= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]		+= nSldApon
						
		EndIf
	
	Next nLoop

EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de despesas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSI->(DbSeek(xFilial("FSI")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSI->(Eof())

	While !FSI->(Eof()) .and. FSI->FSI_FILIAL == xFilial("FSI") .and. ;
		FSI->FSI_IDPFAT + If(Empty(cEntidade),FSI->FSI_CONTRA,FSI->FSI_ASSUNT) + DtoS(FSI->FSI_DATA) <= cChaveFim

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSI->FSI_ASSUNT } ) == 0
		
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSI->FSI_DATA >= dDtIni .and. FSI->FSI_DATA <= dDtFim)
		
			FSI->(DbSkip())
			Loop
			
		EndIf
		
      // Verifica o contrato do apontamento (validacao para transferencia)
		
		If FSI->FSI_CONTRA != cContrato
		
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSI", nTipoHon )
			
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSI->FSI_MOEDA != cMoedaPF,;
								xMoeda(FSI->FSI_VLRUNI,Val(FSI->FSI_MOEDA),Val(cMoedaPF),dDataBase),;
								FSI->FSI_VLRUNI)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere elemento no array de apontamentos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSI->FSI_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSI->FSI_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSI->FSI_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= FSI->FSI_SALDO * nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRDESP] += FSI->FSI_SALDO * nValUnit // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLRDESP]	+= FSI->FSI_SALDO * nValUnit // Valor
		aAdd(aRetorno[_CFRECDESP],{FSI->(Recno()),"",0.00,"",0.00})
		
		FSI->(DbSkip())
		
	EndDo

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de eventos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSR->(DbSeek(xFilial("FSR")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSR->(Eof())

	While !FSR->(Eof()) .and. FSR->FSR_FILIAL == xFilial("FSR") .and. ;
		FSR->FSR_IDPFAT + If(Empty(cEntidade),FSR->FSR_CONTRA,FSR->FSR_ASSUNT) + DtoS(FSR->FSR_DATA) <= cChaveFim
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSR->FSR_ASSUNT } ) == 0
		
			FSR->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSR->FSR_DATA >= dDtIni .and. FSR->FSR_DATA <= dDtFim)
		
			FSR->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSR",nTipoHon)
			
			FSR->(DbSkip())
			Loop
			
		EndIf				

		// Calcula valor unitario
		nValUnit := If(FSR->FSR_MOEDA != cMoedaPF,;
								xMoeda(FSR->FSR_VLREAL,Val(FSR->FSR_MOEDA),Val(cMoedaPF),dDataBase),;
								FSR->FSR_VLREAL)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSR->FSR_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSR->FSR_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSR->FSR_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLREVCO] += nValUnit	 // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLREVCO] += nValUnit  // Valor
		aAdd(aRetorno[_CFRECEVCO],FSR->(Recno()))
		
		FSR->(DbSkip())
		
	EndDo
	
EndIf

Return aRetorno

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009Max    ³Autor ³  Alexandre B. Silva  ³Data³ 28/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acumula apontamentos para cond. financeira 'Maximo Vlr./hr'³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GVM009Max(cContrato,dDtIni,dDtFim,nLimite,cTpLim,cCondFi,nHorApon,aRecsFS4,cMoedaPF,nValDCFI)

// Array com os valores de retorno de honorarios, despesas e eventos contratuais + arrays de recnos dos registros
// Elemento 1 (_CFVLRAPON)  - Valor dos apontamentos de honorarios
// Elemento 2 (_CFVLRDESP)  - Valor das despesas
// Elemento 3 (_CFVLREVCO)  - Valor dos eventos contratuais
// Elemento 4 (_CFRECAPON)  - Array com os recnos dos apontamentos de honorarios (FSL)
// Elemento 5 (_CFRECDESP)  - Array com os recnos das despesas (FSI)
// Elemento 6 (_CFRECEVCO)  - Array com os recnos dos eventos contratuais (FSR)
// Elemento 7 (_CFASSUNTOS) - Array com os códigos de assuntos que fizeram parte da geração
Local aRetorno := {0.00,0.00,0.00,{},{},{},{}}

Local nPosAssunt	:= 0 // Posicao do assunto no array de retorno

Local cSpaceID		:= Space(TamSX3("FSP_IDPFAT")[1]) // Var. para loop de leitura de apontamentos em aberto
Local nPosFS4	 	:= If(cTpLim=="1",_FS4VLRCFI,_FS4HORCFI)
Local nPosSaldo		:= 0
Local nValAdi		:= 0.00 // Variavel para calcular valor a ser acumulado
Local cCampoFS4 	:= If(cTpLim=="1","FS4->FS4_VLRFAT","FS4->FS4_HORFAT")
Local nAcum			:= &cCampoFS4 // Acumulado original no FS4

Local nPerDscCon	:= FSC->FSC_DESCON
Local cRetDscCon	:= If(!Empty(nPerDscCon),"015","")
Local nLoop			:= 0
Local nSldApon		:= 0.00 // Variavel auxiliar para calculo do valor liquido do apontamento (em horas)
Local nValUnit		:= 0.00 // Variavel auxiliar para calculo do valor unitario em outra moeda
Local nValAux		:= 0.00

Local nLenArr		:= 0 // Variavel auxiliar para ponteiro de final de array

Local nHrAdi		:= 0 // Horas para adiantamento, qdo apontamento ultrapassar o limite

If (nPosSaldo := aScan(aRecsFS4,{ | _aRec | _aRec[1] == FS4->(Recno()) } ) ) > 0

	nAcum += aRecsFS4[nPosSaldo][nPosFS4]
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de honorários³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSL->(DbOrderNickName("FSL_IDCONT"))

FSL->(DbSeek(xFilial("FSL")+cSpaceID+cContrato+DtoS(dDtIni),.T.)) // Flag de Pre-Fatura + Contrato + Data Inicial
	
If !FSL->(Eof())

	While !FSL->(Eof()) .and. FSL->FSL_FILIAL == xFilial("FSL") .and. ;
		Empty(FSL->FSL_IDPFAT) .and. ;
		FSL->FSL_CONTRA == cContrato .and. ;
		FSL->FSL_DATA <= dDtFim
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSL", nTipoHon ) 
			
			FSL->(DbSkip())
			Loop
			
		EndIf                                   
		
		// Calcula valor unitario
		nValUnit := If(FSL->FSL_MOEDA != cMoedaPF,;
								xMoeda(FSL->FSL_VLRUNI,Val(FSL->FSL_MOEDA),Val(cMoedaPF),dDataBase),;
								FSL->FSL_VLRUNI)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o valor do apontamento ultrapassa o limite e acumula valores  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		nValDCFI += FSL->FSL_SALDO * nValUnit

		nValAux := If(cTpLim=="1",FSL->FSL_SALDO * nValUnit,FSL->FSL_SALDO)

		If (nAcum + nValAux) > nLimite
			If nHrAdi != 0
				nValAdi 	:= 0.00
				nHrAdi	:= FSL->FSL_SALDO
			Else
				nValAdi 	:= nLimite-nAcum
				nHrAdi	:= FSL->FSL_SALDO-If(cTpLim=="1",NoRound( FSL->FSL_SALDO * (nValAdi/nValAux), 2), nValAdi)
			EndIf
		Else
			nValAdi := nValAux
		EndIf

		nAcum += nValAdi

		// Guarda o Recno(),cod.de retificacao e, se houver adiamento neste caso, data para adiamento e Hrs. Adiamento
		If nValAdi == nValAux
			aAdd(aRetorno[_CFRECAPON],{FSL->(Recno()),"",0,;
												 cRetDscCon,nPerDscCon,FSL->FSL_APPRIM})
		Else
			// Quando for adiamento parcial, coloca data e Qtde Horas a adiar
			aAdd(aRetorno[_CFRECAPON],{FSL->(Recno()),"016",{dDtFim,nHrAdi},;
												 cRetDscCon,nPerDscCon,FSL->FSL_APPRIM})
		EndIf
	
		FSL->(DbSkip())
		
	EndDo
        
	aRetorno[_CFVLRAPON] := GVM009Reti("FSL",aRetorno[_CFRECAPON],,cCondFi,@nHorApon,,cMoedaPF) // Chama função de retificacao
	
	
	// Carrega valores referentes a cada assunto

	For nLoop := 1 To Len(aRetorno[_CFRECAPON])
	
		FSL->(DbGoTo(aRetorno[_CFRECAPON][nLoop][_RERECNO]))

		// Verifica se foi adiado, para nao acumular valor de assunto
		nSldApon := FSL->FSL_SALDO - aRetorno[_CFRECAPON][nLoop][_REVLRDSC] - ;
						If(Empty(aRetorno[_CFRECAPON][nLoop][_RERETAUT]),0,aRetorno[_CFRECAPON][nLoop][_REVLRAUT][2])

		// Calcula valor unitario
		nValUnit := If(FSL->FSL_MOEDA != cMoedaPF,;
								xMoeda(FSL->FSL_VLRUNI,Val(FSL->FSL_MOEDA),Val(cMoedaPF),dDataBase),;
								FSL->FSL_VLRUNI)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSL->FSL_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSL->FSL_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSL->FSL_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= nSldApon * nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= nSldApon

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRAPON] += (nSldApon * nValUnit)
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRREAL] += If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	   += If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	   += nSldApon
						
		EndIf
	
	Next nLoop
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de despesas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSI->(DbOrderNickName("FSI_IDCONT"))

FSI->(DbSeek(xFilial("FSI")+cSpaceId+cContrato+DtoS(dDtIni),.T.)) // Flag pre-fatura + Contrato + data inicial

If !FSI->(Eof())
	
	While !FSI->(Eof()) 	.and. FSI->FSI_FILIAL == xFilial("FSI") .and. ;
		Empty(FSI->FSI_IDPFAT) .and. ;
		FSI->FSI_CONTRA == cContrato .and. ;
		FSI->FSI_DATA <= dDtFim
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSI", nTipoHon )
			
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSI->FSI_MOEDA != cMoedaPF,;
								xMoeda(FSI->FSI_VLRUNI,Val(FSI->FSI_MOEDA),Val(cMoedaPF),dDataBase),;
								FSI->FSI_VLRUNI)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere elemento no array de apontamentos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSI->FSI_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSI->FSI_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSI->FSI_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= FSI->FSI_SALDO * nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRDESP] += FSI->FSI_SALDO * nValUnit // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLRDESP]	+= FSI->FSI_SALDO * nValUnit // Valor
		aAdd(aRetorno[_CFRECDESP],{FSI->(Recno()),"",0.00,"",0.00})
		
		FSI->(DbSkip())
		
	EndDo
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de eventos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSR->(DbOrderNickName("FSR_IDCONT"))

FSR->(DbSeek(xFilial("FSR")+cSpaceID+cContrato+DtoS(dDtIni),.T.)) // flag pre-fatura + Contrato + data inicial
	                                                
If !FSR->(Eof())	
	
	While !FSR->(Eof()) .and. FSR->FSR_FILIAL == xFilial("FSR") .and. ;
		Empty(FSR->FSR_IDPFAT) .and. ;
		FSR->FSR_CONTRA == cContrato .and.;
		FSR->FSR_DATA <= dDtFim
		
		If !GVM009LibF("FSR",nTipoHon)
			
			FSR->(DbSkip())
			Loop
			
		EndIf				

		// Calcula valor unitario
		nValUnit := If(FSR->FSR_MOEDA != cMoedaPF,;
								xMoeda(FSR->FSR_VLREAL,Val(FSR->FSR_MOEDA),Val(cMoedaPF),dDataBase),;
								FSL->FSL_VLREAL)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSR->FSR_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSR->FSR_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSR->FSR_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLREVCO] += nValUnit	 // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLREVCO] += nValUnit // Valor
		aAdd(aRetorno[_CFRECEVCO],FSR->(Recno()))
		
		FSR->(DbSkip())
		
	EndDo
	
EndIf

Return aRetorno

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009Limit  ³Autor ³  Alexandre B. Silva  ³Data³ 24/05/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acumula apontamentos para cond. financeira 'Limitado'      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GVM009Limit(cContrato, dDtIni, dDtFim, nLimite, cCondFi,nValApon,nHorApon,aRecsFS4,cMoedaPF)

Local nTotAcum 	:= 0.00 // Total acumulado
Local nPosFS4	:= 0 // Campo do FS4 a ser comparado
Local nPosSaldo	:= 0
Local nPerc    	:= 1.00 // Percentual a ser aplicado no criterio de corte parcial
Local nSaldo	:= 0.00
Local nLoop		:= 0
Local cCampoFS4	:= ""

Local nPerDscCon	:= FSC->FSC_DESCON
Local cRetDscCon	:= If(!Empty(nPerDscCon),"015","")
Local nSldApon		:= 0.00 // Variavel auxiliar para calculo do valor liquido do apontamento (em horas)
Local nValUnit		:= 0.00 // Variavel auxiliar para calculo do valor unitario em outra moeda

// Array com os valores de retorno de honorarios, despesas e eventos contratuais + arrays de recnos dos registros
// Elemento 1 (_CFVLRAPON)  - Valor dos apontamentos de honorarios
// Elemento 2 (_CFVLRDESP)  - Valor das despesas
// Elemento 3 (_CFVLREVCO)  - Valor dos eventos contratuais
// Elemento 4 (_CFRECAPON)  - Array com os recnos dos apontamentos de honorarios (FSL)
// Elemento 5 (_CFRECDESP)  - Array com os recnos das despesas (FSI)
// Elemento 6 (_CFRECEVCO)  - Array com os recnos dos eventos contratuais (FSR)
// Elemento 7 (_CFASSUNTOS) - Array com os códigos de assuntos que fizeram parte da geração
Local aRetorno := {0.00,0.00,0.00,{},{},{},{}}

Local nPosAssunt	:= 0 // Posicao do assunto no array de retorno

Local cSpaceID		:= Space(TamSX3("FSP_IDPFAT")[1]) // Var. para loop de leitura de apontamentos em aberto

Local nLenArr		:= 0 // Variavel auxiliar para ponteiro de final de array

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica condição financeira para saber se o limite é por³
//³horas ou valor                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cCampoFS4 := If(FS4->FS4_TPFAIX=="1","FS4->FS4_VLRFAT","FS4->FS4_HORFAT")

nSaldo	:= nLimite - &cCampoFS4

nPosFS4 := If(FS4->FS4_TPFAIX=="1",_FS4VLRCFI,_FS4HORCFI)

If (nPosSaldo := aScan(aRecsFS4,{ | _aRec | _aRec[1] == FS4->(Recno()) } ) ) > 0

	nSaldo -= aRecsFS4[nPosSaldo][nPosFS4]
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de honorários³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSL->(DbOrderNickName("FSL_IDCONT"))

FSL->(DbSeek(xFilial("FSL")+cSpaceId+cContrato+DtoS(dDtIni),.T.)) // Flag de Pre-Fatura + Contrato + data inicial

If !FSL->(Eof())
	
	While !FSL->(Eof()) .and. FSL->FSL_FILIAL == xFilial("FSL") .and. ;
		Empty(FSL->FSL_IDPFAT) .and. ;
		FSL->FSL_CONTRA == cContrato .and. ;
		FSL->FSL_DATA <= dDtFim
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSL", nTipoHon )
			
			FSL->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSL->FSL_MOEDA != cMoedaPF,;
								xMoeda(FSL->FSL_VLRUNI,Val(FSL->FSL_MOEDA),Val(cMoedaPF),dDataBase),;
								FSL->FSL_VLRUNI)

		nTotAcum += If(FS4->FS4_TPFAIX == "1",FSL->FSL_SALDO * nValUnit,FSL->FSL_SALDO)  // Acumula valores
		
		nValApon += FSL->FSL_SALDO * nValUnit

		aAdd(aRetorno[_CFRECAPON],{FSL->(Recno()),"",0.00,cRetDscCon,nPerDscCon,FSL->FSL_APPRIM}) // // Guarda o Recno(),cod.de retificacao e saldo do registro para posterior processamento
		
		FSL->(DbSkip())
		
	EndDo
	
	If nTotAcum > nSaldo
		
		If nSaldo > 0
			
			nPerc	:= nSaldo / nTotAcum
			
		Else
			
			nPerc	:= 0
			
		EndIf
		
	EndIf

	// Executa as retificações necessárias e retorna o valor total de apontamentos

	aRetorno[_CFVLRAPON] := GVM009Reti("FSL",aRetorno[_CFRECAPON],nPerc,cCondFi,@nHorApon,nSaldo,cMoedaPF) // Chama função de retificação
	
	// Carrega valores referentes a cada assunto

	For nLoop := 1 To Len(aRetorno[_CFRECAPON])
	
		FSL->(DbGoTo(aRetorno[_CFRECAPON][nLoop][_RERECNO]))
		
		nSldApon := FSL->FSL_SALDO - aRetorno[_CFRECAPON][nLoop][_REVLRAUT] - aRetorno[_CFRECAPON][nLoop][_REVLRDSC]

		// Calcula valor unitario
		nValUnit := If(FSL->FSL_MOEDA != cMoedaPF,;
								xMoeda(FSL->FSL_VLRUNI,Val(FSL->FSL_MOEDA),Val(cMoedaPF),dDataBase),;
								FSL->FSL_VLRUNI)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSL->FSL_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSL->FSL_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSL->FSL_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= nSldApon * nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= nSldApon

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRAPON] += (nSldApon * nValUnit)
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRREAL] += If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	   += If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	   += nSldApon
						
		EndIf
	
	Next nLoop
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de despesas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSI->(DbOrderNickName("FSI_IDCONT"))

FSI->(DbSeek(xFilial("FSI")+cSpaceId+cContrato+DtoS(dDtIni),.T.)) // Flag pre-fatura + Contrato
	
If !FSI->(Eof())

	While !FSI->(Eof()) 	.and. FSI->FSI_FILIAL == xFilial("FSI") .and. ;
		Empty(FSI->FSI_IDPFAT) .and. ;
		FSI->FSI_CONTRA == cContrato .and. ;
		FSI->FSI_DATA <= dDtFim
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSI", nTipoHon )
			
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSI->FSI_MOEDA != cMoedaPF,;
								xMoeda(FSI->FSI_VLRUNI,Val(FSI->FSI_MOEDA),Val(cMoedaPF),dDataBase),;
								FSI->FSI_VLRUNI)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere elemento no array de apontamentos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSI->FSI_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSI->FSI_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSI->FSI_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= FSI->FSI_SALDO * nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRDESP] += FSI->FSI_SALDO * nValUnit	 // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLRDESP]	+= FSI->FSI_SALDO * nValUnit // Valor
		aAdd(aRetorno[_CFRECDESP],{FSI->(Recno()),"",0.00,"",0.00})
		
		FSI->(DbSkip())
		
	EndDo
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de eventos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSR->(DbOrderNickName("FSR_IDCONT"))

FSR->(DbSeek(xFilial("FSR")+cSpaceId+cContrato+DtoS(dDtIni),.T.)) // flag pre-fatura + Contrato

If !FSR->(Eof())
	
	While !FSR->(Eof()) .and. FSR->FSR_FILIAL == xFilial("FSR") .and. ;
		Empty(FSR->FSR_IDPFAT) .and. ;
		FSR->FSR_CONTRA == cContrato .and.;
		FSR->FSR_DATA <= dDtFim
		
		If !GVM009LibF("FSR",nTipoHon)
			
			FSR->(DbSkip())
			Loop
			
		EndIf				

		// Calcula valor unitario
		nValUnit := If(FSR->FSR_MOEDA != cMoedaPF,;
								xMoeda(FSR->FSR_VLREAL,Val(FSR->FSR_MOEDA),Val(cMoedaPF),dDataBase),;
								FSR->FSR_VLREAL)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSR->FSR_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSR->FSR_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSR->FSR_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLREVCO] += nValUnit	 // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLREVCO] += nValUnit // Valor
		aAdd(aRetorno[_CFRECEVCO],FSR->(Recno()))
		
		FSR->(DbSkip())
		
	EndDo
	
EndIf

Return aRetorno

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009NFat   ³Autor ³  Alexandre B. Silva  ³Data³ 23/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acumula apontamentos para cond. financeira 'Não Faturado'  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GVM009NFat(cContrato, dDtIni, dDtFim, cCondFi, lRetDesp,cEntidade ,cCodEnt, aAssuntAux,cMoedaPF)

// Array com os valores de retorno de honorarios, despesas e eventos contratuais + arrays de recnos dos registros
// Elemento 1 (_CFVLRAPON)  - Valor dos apontamentos de honorarios
// Elemento 2 (_CFVLRDESP)  - Valor das despesas
// Elemento 3 (_CFVLREVCO)  - Valor dos eventos contratuais
// Elemento 4 (_CFRECAPON)  - Array com os recnos dos apontamentos de honorarios (FSL)
// Elemento 5 (_CFRECDESP)  - Array com os recnos das despesas (FSI)
// Elemento 6 (_CFRECEVCO)  - Array com os recnos dos eventos contratuais (FSR)
// Elemento 7 (_CFASSUNTOS) - Array com os códigos de assuntos que fizeram parte da geração
Local aRetorno := {0.00,0.00,0.00,{},{},{},{}}

Local nPosAssunt	:= 0 // Posicao do assunto no array de retorno

Local cSpaceID		:= Space(TamSX3("FSP_IDPFAT")[1]) // Var. para loop de leitura de apontamentos em aberto

Local cChaveIni		:= ""
Local cChaveFim		:= ""

Local nLenArr		:= 0 // Variavel auxiliar para ponteiro de final de array
Local nValUnit		:= 0.00 // Variavel auxiliar para valor unitario em outra moeda

DEFAULT aAssuntAux	:= {}
DEFAULT cEntidade 	:= ""
DEFAULT cCodEnt		:= ""

cCodEnt	:= AllTrim(cCodEnt)

If Empty(cEntidade)  // Junção de contratos ou contrato
	
	cChaveIni	:= cSpaceID+cContrato+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+cContrato+Dtos(dDtFim)
	FSL->(DbOrderNickName("FSL_IDCONT"))
	FSI->(DbOrderNickName("FSI_IDCONT"))
	FSR->(DbOrderNickName("FSR_IDCONT"))
	
ElseIf cEntidade == _EJUNASSUN // Junção de Assuntos
	
	FS7->(DbOrderNickName("FS7_CODIGO"))
	
	FS7->(DbSeek(xFilial("FS7")+cCodEnt))
	
	FS7->( DbEval( { || aAdd(aAssuntAux,FS7->FS7_ASSUNT) },Nil,;
	{ || FS7->FS7_FILIAL + FS7->FS7_CODIGO == xFilial("FS7")+cCodEnt }, Nil, Nil , .T. ) )
	
	aAssuntAux := Asort(aAssuntAux)

	cChaveIni	:= cSpaceID+aAssuntAux[1]+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+aTail(aAssuntAux)+Dtos(dDtFim)
	
	FSL->(DbOrderNickName("FSL_IDASSU"))
	FSI->(DbOrderNickName("FSI_IDASSU"))
	FSR->(DbOrderNickName("FSR_IDASSU"))
	
Else // Assunto
	
	cChaveIni	:= cSpaceID+cCodEnt+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+cCodEnt+Dtos(dDtFim)
	
	FSL->(DbOrderNickName("FSL_IDASSU"))
	FSI->(DbOrderNickName("FSI_IDASSU"))
	FSR->(DbOrderNickName("FSR_IDASSU"))
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de honorários³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSL->(DbSeek(xFilial("FSL")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSL->(Eof())

	While !FSL->(Eof()) .and. FSL->FSL_FILIAL == xFilial("FSL") .and. ;
		FSL->FSL_IDPFAT + If(Empty(cEntidade),FSL->FSL_CONTRA,FSL->FSL_ASSUNT) + DtoS(FSL->FSL_DATA) <= cChaveFim
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSL->FSL_ASSUNT } ) == 0
		
			FSL->(DbSkip())
			Loop
			
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSL->FSL_DATA >= dDtIni .and. FSL->FSL_DATA <= dDtFim)
		
			FSL->(DbSkip())
			Loop
			
		EndIf
		
      // Verifica o contrato do apontamento (validacao para transferencia)
		
		If FSL->FSL_CONTRA != cContrato
		
			FSL->(DbSkip())
			Loop
			
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSL",nTipoHon )
			
			FSL->(DbSkip())
			Loop
			
		EndIf
				
		// Calcula valor unitario
		nValUnit := If(FSL->FSL_MOEDA != cMoedaPF,;
								xMoeda(FSL->FSL_VLRUNI,Val(FSL->FSL_MOEDA),Val(cMoedaPF),dDataBase),;
								FSL->FSL_VLRUNI)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSL->FSL_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSL->FSL_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSL->FSL_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0

		Else
		
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRREAL] += If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]			+= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)

		EndIf
		
		aAdd(aRetorno[_CFRECAPON],{FSL->(Recno()),"",0.00,"",0.00,FSL->FSL_APPRIM}) // Guarda o Recno(),cod.de retificacao e saldo do registro para posterior processamento
		
		FSL->(DbSkip())
		
	EndDo
	
	aRetorno[_CFVLRAPON] := GVM009Reti("FSL",aRetorno[_CFRECAPON],0,cCondFi,,,cMoedaPF) // Chama função de retificação
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de despesas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSI->(DbSeek(xFilial("FSI")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSI->(Eof())

	While !FSI->(Eof()) .and. FSI->FSI_FILIAL == xFilial("FSI") .and. ;
		FSI->FSI_IDPFAT + If(Empty(cEntidade),FSI->FSI_CONTRA,FSI->FSI_ASSUNT) + DtoS(FSI->FSI_DATA) <= cChaveFim

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSI->FSI_ASSUNT } ) == 0
		
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSI->FSI_DATA >= dDtIni .and. FSI->FSI_DATA <= dDtFim)
		
			FSI->(DbSkip())
			Loop
			
		EndIf
		
      // Verifica o contrato do apontamento (validacao para transferencia)
		
		If FSI->FSI_CONTRA != cContrato
		
			FSI->(DbSkip())
			Loop
			
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSI", nTipoHon )
			
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSI->FSI_MOEDA != cMoedaPF,;
								xMoeda(FSI->FSI_VLRUNI,Val(FSI->FSI_MOEDA),Val(cMoedaPF),dDataBase),;
								FSI->FSI_VLRUNI)	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere elemento no array de apontamentos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSI->FSI_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSI->FSI_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSI->FSI_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= If(lRetDesp,0,FSI->FSI_SALDO * nValUnit)
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0

		ElseIf !lRetDesp
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRDESP] += FSI->FSI_SALDO * nValUnit	 // Acrescenta valor às despesas
			
		EndIf
		
		aAdd(aRetorno[_CFRECDESP],{FSI->(Recno()),"",0.00,"",0.00,FSI->FSI_APPRIM})		
		
		FSI->(DbSkip())
		
	EndDo

	aRetorno[_CFVLRDESP] := GVM009Reti("FSI",aRetorno[_CFRECDESP],If(lRetDesp,0,1),cCondFi,,,cMoedaPF) // Chama função de retificação
		
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de eventos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSR->(DbSeek(xFilial("FSR")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSR->(Eof())

	While !FSR->(Eof()) .and. FSR->FSR_FILIAL == xFilial("FSR") .and. ;
		FSR->FSR_IDPFAT + If(Empty(cEntidade),FSR->FSR_CONTRA,FSR->FSR_ASSUNT) + DtoS(FSR->FSR_DATA) <= cChaveFim
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSR->FSR_ASSUNT } ) == 0
		
			FSR->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSR->FSR_DATA >= dDtIni .and. FSR->FSR_DATA <= dDtFim)
		
			FSR->(DbSkip())
			Loop
			
		EndIf
		
		If !GVM009LibF("FSR",nTipoHon)
			
			FSR->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSR->FSR_MOEDA != cMoedaPF,;
								xMoeda(FSR->FSR_VLREAL,Val(FSR->FSR_MOEDA),Val(cMoedaPF),dDataBase),;
								FSR->FSR_VLREAL)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSR->FSR_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSR->FSR_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSR->FSR_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLREVCO] += nValUnit	 // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLREVCO] += nValUnit // Valor
		aAdd(aRetorno[_CFRECEVCO],FSR->(Recno()))
		
		FSR->(DbSkip())
		
	EndDo
	
EndIf

Return aRetorno

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009Fech   ³Autor ³  Alexandre B. Silva  ³Data³ 23/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acumula apontamentos para cond. financeira 'fechada'       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GVM009Fech(cContrato, dDtIni, dDtFim, cCondFi,nValCFin,cUsaApon,cMoedaPF)

// Array com os valores de retorno de honorarios, despesas e eventos contratuais + arrays de recnos dos registros
// Elemento 1 (_CFVLRAPON)  - Valor dos apontamentos de honorarios
// Elemento 2 (_CFVLRDESP)  - Valor das despesas
// Elemento 3 (_CFVLREVCO)  - Valor dos eventos contratuais
// Elemento 4 (_CFRECAPON)  - Array com os recnos dos apontamentos de honorarios (FSL)
// Elemento 5 (_CFRECDESP)  - Array com os recnos das despesas (FSI)
// Elemento 6 (_CFRECEVCO)  - Array com os recnos dos eventos contratuais (FSR)
// Elemento 7 (_CFASSUNTOS) - Array com os códigos de assuntos que fizeram parte da geração
Local aRetorno := {0.00,0.00,0.00,{},{},{},{}}
Local nPosAssunt	:= 0 // Posicao do assunto no array de retorno

Local cSpaceID		:= Space(TamSX3("FSP_IDPFAT")[1]) // Var. para loop de leitura de apontamentos em aberto

Local aRecFSB		:= {} // Array com os assuntos do contrato, para rateio do valor da condicao financeira
Local nValAssunt	:= 0.00 // Valor da rateado por assunto
Local nTotAcum		:= 0.00 // Valor acumulado, para ajuste no ultimo assunto
Local nValUnit		:= 0.00 // Valor unitario em outra moeda

Local nLenArr		:= 0 // Variavel auxiliar para ponteiro de final de array

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega os assuntos do contrato e rateia o valor da cond. financeira entre eles³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GVM009TotAs(cContrato,dDtIni,dDtFim,aRecFSB)

If Len(aRecFSB) != 0
	
	nValAssunt := NoRound(nValCFin / Len(aRecFSB),2)

	aEval( aRecFSB, { | _x | 	FSB->(DbGoTo(_x)), ; // Posiciona tabela de assuntos 
										nTotAcum += nValAssunt, ; // Acumula valor de assunto
										aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY)),;
										nLenArr := Len(aRetorno[_CFASSUNTOS]),;
										aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSB->FSB_CODIGO,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSB->FSB_CONTRA,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= nValAssunt,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0  } )// Cria novo elemento
										
	// Faz ajuste no ultimo assunto
	aRetorno[_CFASSUNTOS][Len(aRetorno[_CFASSUNTOS])][_ASVLRCFIN] += nValCFin - nTotAcum
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de honorários³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSL->(DbOrderNickName("FSL_IDCONT"))

FSL->(DbSeek(xFilial("FSL")+cSpaceID+cContrato+DtoS(dDtIni),.T.)) // Flag de Pre-Fatura + Contrato + dt. inicial
	
If !FSL->(Eof())

	While !FSL->(Eof()) .and. FSL->FSL_FILIAL == xFilial("FSL") .and. ;
		Empty(FSL->FSL_IDPFAT) .and. ;
		FSL->FSL_CONTRA == cContrato .and. ;
		FSL->FSL_DATA <= dDtFim
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSL", nTipoHon )
			
			FSL->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSL->FSL_MOEDA != cMoedaPF,;
								xMoeda(FSL->FSL_VLRUNI,Val(FSL->FSL_MOEDA),Val(cMoedaPF),dDataBase),;
								FSL->FSL_VLRUNI)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSL->FSL_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSL->FSL_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSL->FSL_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= If(cUsaApon=="1",FSL->FSL_SALDO * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= If(cUsaApon=="1",FSL->FSL_SALDO,0)

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRAPON] += If(cUsaApon=="1",FSL->FSL_SALDO * nValUnit,0)
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRREAL] += If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]			+= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]			+= If(cUsaApon=='1',FSL->FSL_SALDO,0)
			
		EndIf
		
		aAdd(aRetorno[_CFRECAPON],{FSL->(Recno()),"",0.00,"",0.00,FSL->FSL_APPRIM}) // Guarda o Recno() do registro para posterior processamento
		
		FSL->(DbSkip())
		
	EndDo
	
	aRetorno[_CFVLRAPON] := GVM009Reti("FSL",aRetorno[_CFRECAPON],If(cUsaApon=="1",1,0),cCondFi,,,cMoedaPF) // Chama função de retificação
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de despesas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSI->(DbOrderNickName("FSI_IDCONT"))

FSI->(DbSeek(xFilial("FSI")+cSpaceId+cContrato+DtoS(dDtIni),.T.)) // Flag pre-fatura + Contrato

If !FSI->(Eof())
	
	While !FSI->(Eof()) 	.and. FSI->FSI_FILIAL == xFilial("FSI") .and. ;
		Empty(FSI->FSI_IDPFAT) .and. ;
		FSI->FSI_CONTRA == cContrato .and. ;
		FSI->FSI_DATA <= dDtFim
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSI", nTipoHon )
			
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSI->FSI_MOEDA != cMoedaPF,;
								xMoeda(FSI->FSI_VLRUNI,Val(FSI->FSI_MOEDA),Val(cMoedaPF),dDataBase),;
								FSI->FSI_VLRUNI)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere elemento no array de apontamentos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSI->FSI_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSI->FSI_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSI->FSI_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= FSI->FSI_SALDO * nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0
						
		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRDESP] += FSI->FSI_SALDO	* nValUnit // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLRDESP]	+= FSI->FSI_SALDO * nValUnit // Valor
		aAdd(aRetorno[_CFRECDESP],{FSI->(Recno()),"",0.00,"",0.00})
		
		FSI->(DbSkip())
		
	EndDo
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de eventos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSR->(DbOrderNickName("FSR_IDCONT"))

FSR->(DbSeek(xFilial("FSR")+cSpaceId+cContrato+DtoS(dDtIni),.T.)) // flag pre-fatura + Contrato
	
If !FSR->(Eof())

	While !FSR->(Eof()) .and. FSR->FSR_FILIAL == xFilial("FSR") .and. ;
		Empty(FSR->FSR_IDPFAT) .and. ;
		FSR->FSR_CONTRA == cContrato .and.;
		FSR->FSR_DATA <= dDtFim
		
		If !GVM009LibF("FSR",nTipoHon)
			
			FSR->(DbSkip())
			Loop
			
		EndIf				

		// Calcula valor unitario
		nValUnit := If(FSR->FSR_MOEDA != cMoedaPF,;
								xMoeda(FSR->FSR_VLREAL,Val(FSR->FSR_MOEDA),Val(cMoedaPF),dDataBase),;
								FSR->FSR_VLREAL)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSR->FSR_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSR->FSR_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSR->FSR_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLREVCO] += nValUnit	 // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLREVCO] += nValUnit // Valor
		aAdd(aRetorno[_CFRECEVCO],FSR->(Recno()))
		
		FSR->(DbSkip())
		
	EndDo
	
EndIf

Return aRetorno

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009Fixo   ³Autor ³  Alexandre B. Silva  ³Data³ 23/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acumula apontamentos para cond. financeira fixo p/periodo  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GVM009Fixo(cContrato, dDtIni, dDtFim, cCondFi, nValCFin, cMoedaPF )

// Array com os valores de retorno de honorarios, despesas e eventos contratuais + arrays de recnos dos registros
// Elemento 1 (_CFVLRAPON)  - Valor dos apontamentos de honorarios
// Elemento 2 (_CFVLRDESP)  - Valor das despesas
// Elemento 3 (_CFVLREVCO)  - Valor dos eventos contratuais
// Elemento 4 (_CFRECAPON)  - Array com os recnos dos apontamentos de honorarios (FSL)
// Elemento 5 (_CFRECDESP)  - Array com os recnos das despesas (FSI)
// Elemento 6 (_CFRECEVCO)  - Array com os recnos dos eventos contratuais (FSR)
// Elemento 7 (_CFASSUNTOS) - Array com os códigos de assuntos que fizeram parte da geração
Local aRetorno := {0.00,0.00,0.00,{},{},{},{}}
Local nPosAssunt	:= 0 // Posicao do assunto no array de retorno

Local cSpaceID		:= Space(TamSX3("FSP_IDPFAT")[1]) // Var. para loop de leitura de apontamentos em aberto

Local aRecFSB		:= {} // Array com os assuntos do contrato, para rateio do valor da condicao financeira
Local nValAssunt	:= 0.00 // Valor da rateado por assunto
Local nTotAcum		:= 0.00 // Valor acumulado, para ajuste no ultimo assunto
Local nValUnit		:= 0.00 // Valor unitario na moeda da pre-fatura

Local nLenArr		:= 0 // Variavel auxiliar para ponteiro de final de array

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega os assuntos do contrato e rateia o valor da cond. financeira entre eles³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GVM009TotAs(cContrato,dDtIni,dDtFim,aRecFSB)

If Len(aRecFSB) != 0
	
	nValAssunt := NoRound(nValCFin / Len(aRecFSB),2)

	aEval( aRecFSB, { | _x | 	FSB->(DbGoTo(_x)), ; // Posiciona tabela de assuntos 
										nTotAcum += nValAssunt, ; // Acumula valor de assunto
										aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY)),;
										nLenArr := Len(aRetorno[_CFASSUNTOS]),;
										aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSB->FSB_CODIGO,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSB->FSB_CONTRA,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= nValAssunt,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0  } )// Cria novo elemento
										
	// Faz ajuste no ultimo assunto
	aRetorno[_CFASSUNTOS][Len(aRetorno[_CFASSUNTOS])][_ASVLRCFIN] += nValCFin - nTotAcum
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de honorários³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSL->(DbOrderNickName("FSL_IDCONT"))

FSL->(DbSeek(xFilial("FSL")+cSpaceID+cContrato+DtoS(dDtIni),.T.)) // Flag de Pre-Fatura + Contrato + dt. inicial
	
If !FSL->(Eof())

	While !FSL->(Eof()) .and. FSL->FSL_FILIAL == xFilial("FSL") .and. ;
		Empty(FSL->FSL_IDPFAT) .and. ;
		FSL->FSL_CONTRA == cContrato .and. ;
		FSL->FSL_DATA <= dDtFim
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSL", nTipoHon )
			
			FSL->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSL->FSL_MOEDA != cMoedaPF,;
								xMoeda(FSL->FSL_VLRUNI,Val(FSL->FSL_MOEDA),Val(cMoedaPF),dDataBase),;
								FSL->FSL_VLRUNI)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSL->FSL_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSL->FSL_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSL->FSL_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= If(FS4->FS4_APONTA=="1",FSL->FSL_SALDO * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= If(FS4->FS4_APONTA=="1",FSL->FSL_SALDO,0)

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRAPON] += If(FS4->FS4_APONTA=="1",FSL->FSL_SALDO * nValUnit,0)
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRREAL] += If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	   += If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	   += If(FS4->FS4_APONTA=="1",FSL->FSL_SALDO,0)

		EndIf
		
		aAdd(aRetorno[_CFRECAPON],{FSL->(Recno()),"",0.00,"",0.00,FSL->FSL_APPRIM}) 	// Guarda Recno(),cod.de retificacao e saldo para processamento posterior
		
		FSL->(DbSkip())
		
	EndDo
	
	aRetorno[_CFVLRAPON] := GVM009Reti("FSL",aRetorno[_CFRECAPON],If(FS4->FS4_APONTA=="1",1,0),cCondFi,,,cMoedaPF) // Chama função de retificação
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de despesas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSI->(DbOrderNickName("FSI_IDCONT"))

FSI->(DbSeek(xFilial("FSI")+cSpaceId+cContrato+DtoS(dDtIni),.T.)) // Flag pre-fatura + Contrato
	
If !FSI->(Eof())

	While !FSI->(Eof()) 	.and. FSI->FSI_FILIAL == xFilial("FSI") .and. ;
		Empty(FSI->FSI_IDPFAT) .and. ;
		FSI->FSI_CONTRA == cContrato .and. ;
		FSI->FSI_DATA <= dDtFim
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSI", nTipoHon )
			
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSI->FSI_MOEDA != cMoedaPF,;
								xMoeda(FSI->FSI_VLRUNI,Val(FSI->FSI_MOEDA),Val(cMoedaPF),dDataBase),;
								FSI->FSI_VLRUNI)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere elemento no array de apontamentos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSI->FSI_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSI->FSI_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSI->FSI_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= FSI->FSI_SALDO * nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0
			
		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRDESP] += FSI->FSI_SALDO	* nValUnit // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLRDESP]	+= FSI->FSI_SALDO * nValUnit // Valor
		aAdd(aRetorno[_CFRECDESP],{FSI->(Recno()),"",0.00,"",0.00})
		
		FSI->(DbSkip())
		
	EndDo
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de eventos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSR->(DbOrderNickName("FSR_IDCONT"))

FSR->(DbSeek(xFilial("FSR")+cSpaceId+cContrato+DtoS(dDtIni),.T.)) // flag pre-fatura + Contrato
	
If !FSR->(Eof())

	While !FSR->(Eof()) .and. FSR->FSR_FILIAL == xFilial("FSR") .and. ;
		Empty(FSR->FSR_IDPFAT) .and. ;
		FSR->FSR_CONTRA == cContrato .and.;
		FSR->FSR_DATA <= dDtFim
		
		If !GVM009LibF("FSR",nTipoHon)
			
			FSR->(DbSkip())
			Loop
			
		EndIf				

		// Calcula valor unitario
		nValUnit := If(FSR->FSR_MOEDA != cMoedaPF,;
								xMoeda(FSR->FSR_VLREAL,Val(FSR->FSR_MOEDA),Val(cMoedaPF),dDataBase),;
								FSR->FSR_VLREAL)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSR->FSR_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSR->FSR_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSR->FSR_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLREVCO] += nValUnit	 // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLREVCO] += nValUnit // Valor
		aAdd(aRetorno[_CFRECEVCO],FSR->(Recno()))
		
		FSR->(DbSkip())
		
	EndDo
	
EndIf

Return aRetorno

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009Faix   ³Autor ³  Alexandre B. Silva  ³Data³ 24/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acumula apont. para cond. financ. por faixa estatica H/Vlr.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GVM009Faix(cContrato,dDtIni,dDtFim,cCondFi,nPerc,nValFaixa,cMoedaPF,cEntidade,cCodEnt,aAssuntAux)

// Array com os valores de retorno de honorarios, despesas e eventos contratuais + arrays de recnos dos registros
// Elemento 1 (_CFVLRAPON)  - Valor dos apontamentos de honorarios
// Elemento 2 (_CFVLRDESP)  - Valor das despesas
// Elemento 3 (_CFVLREVCO)  - Valor dos eventos contratuais
// Elemento 4 (_CFRECAPON)  - Array com os recnos dos apontamentos de honorarios (FSL)
// Elemento 5 (_CFRECDESP)  - Array com os recnos das despesas (FSI)
// Elemento 6 (_CFRECEVCO)  - Array com os recnos dos eventos contratuais (FSR)
// Elemento 7 (_CFASSUNTOS) - Array com os códigos de assuntos que fizeram parte da geração
Local aRetorno := {0.00,0.00,0.00,{},{},{},{}}

Local nLoop			:= 0
Local nPosAssunt	:= 0 // Posicao do assunto no array de retorno
Local nSldApon		:= 0.00
Local cSpaceID		:= Space(TamSX3("FSP_IDPFAT")[1]) // Var. para loop de leitura de apontamentos em aberto

Local cChaveIni		:= ""
Local cChaveFim		:= ""

Local nLenArr		:= 0 // Variavel auxiliar para ponteiro de final de array

Local nValUnit		:= 0 // Valor unitario na moeda da pre-fatura

DEFAULT aAssuntAux	:= {}
DEFAULT cEntidade 	:= ""
DEFAULT cCodEnt		:= ""

If Empty(cEntidade)  // Junção de contratos ou contrato
	
	cChaveIni	:= cSpaceID+cContrato+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+cContrato+Dtos(dDtFim)
	FSL->(DbOrderNickName("FSL_IDCONT"))
	FSI->(DbOrderNickName("FSI_IDCONT"))
	FSR->(DbOrderNickName("FSR_IDCONT"))
	
ElseIf cEntidade == _EJUNASSUN // Junção de Assuntos
	
	FS7->(DbOrderNickName("FS7_CODIGO"))
	
	FS7->(DbSeek(xFilial("FS7")+cCodEnt))
	
	FS7->( DbEval( { || aAdd(aAssuntAux,FS7->FS7_ASSUNT) },Nil,;
	{ || FS7->FS7_FILIAL + FS7->FS7_CODIGO == xFilial("FS7")+cCodEnt }, Nil, Nil , .T. ) )
	
	aAssuntAux := Asort(aAssuntAux)

	cChaveIni	:= cSpaceID+aAssuntAux[1]+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+aTail(aAssuntAux)+Dtos(dDtFim)
	
	FSL->(DbOrderNickName("FSL_IDASSU"))
	FSI->(DbOrderNickName("FSI_IDASSU"))
	FSR->(DbOrderNickName("FSR_IDASSU"))
	
Else // Assunto
	
	cChaveIni	:= cSpaceID+cCodEnt+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+cCodEnt+Dtos(dDtFim)
	
	FSL->(DbOrderNickName("FSL_IDASSU"))
	FSI->(DbOrderNickName("FSI_IDASSU"))
	FSR->(DbOrderNickName("FSR_IDASSU"))
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de honorários³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSL->(DbSeek(xFilial("FSL")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSL->(Eof())

	While !FSL->(Eof()) .and. FSL->FSL_FILIAL == xFilial("FSL") .and. ;
		FSL->FSL_IDPFAT + If(Empty(cEntidade),FSL->FSL_CONTRA,FSL->FSL_ASSUNT) + DtoS(FSL->FSL_DATA) <= cChaveFim
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSL->FSL_ASSUNT } ) == 0
		
			FSL->(DbSkip())
			Loop
			
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSL->FSL_DATA >= dDtIni .and. FSL->FSL_DATA <= dDtFim)
		
			FSL->(DbSkip())
			Loop
			
		EndIf
		
      // Verifica o contrato do apontamento (validacao para transferencia)
		
		If FSL->FSL_CONTRA != cContrato
		
			FSL->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSL", nTipoHon )
			
			FSL->(DbSkip())
			Loop
			
		EndIf

		aAdd(aRetorno[_CFRECAPON],{FSL->(Recno()),"",0.00,"",0.00,FSL->FSL_APPRIM}) // Guarda o Recno(),cod.de retificacao e saldo
		
		FSL->(DbSkip())
		
	EndDo
		
	aRetorno[_CFVLRAPON] := GVM009Reti("FSL",aRetorno[_CFRECAPON],nPerc,cCondFi,,nValFaixa,cMoedaPF) // Chama funcao de retificacao
	
	// Carrega valores referentes a cada assunto

	For nLoop := 1 To Len(aRetorno[_CFRECAPON])
	
		FSL->(DbGoTo(aRetorno[_CFRECAPON][nLoop][_RERECNO]))

		nSldApon := FSL->FSL_SALDO - aRetorno[_CFRECAPON][nLoop][_REVLRAUT] - aRetorno[_CFRECAPON][nLoop][_REVLRDSC]

		// Calcula valor unitario
		nValUnit := If(FSL->FSL_MOEDA != cMoedaPF,;
								xMoeda(FSL->FSL_VLRUNI,Val(FSL->FSL_MOEDA),Val(cMoedaPF),dDataBase),;
								FSL->FSL_VLRUNI)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSL->FSL_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSL->FSL_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSL->FSL_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= nSldApon * nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= nSldApon

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRAPON] 	+= (nSldApon * nValUnit)
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRREAL] 	+= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]		+= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]		+= nSldApon
						
		EndIf
	
	Next nLoop

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de despesas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSI->(DbSeek(xFilial("FSI")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSI->(Eof())

	While !FSI->(Eof()) .and. FSI->FSI_FILIAL == xFilial("FSI") .and. ;
		FSI->FSI_IDPFAT + If(Empty(cEntidade),FSI->FSI_CONTRA,FSI->FSI_ASSUNT) + DtoS(FSI->FSI_DATA) <= cChaveFim

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSI->FSI_ASSUNT } ) == 0
		
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSI->FSI_DATA >= dDtIni .and. FSI->FSI_DATA <= dDtFim)
		
			FSI->(DbSkip())
			Loop
			
		EndIf
		
      // Verifica o contrato do apontamento (validacao para transferencia)
		
		If FSI->FSI_CONTRA != cContrato
		
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSI", nTipoHon )
			
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSI->FSI_MOEDA != cMoedaPF,;
								xMoeda(FSI->FSI_VLRUNI,Val(FSI->FSI_MOEDA),Val(cMoedaPF),dDataBase),;
								FSI->FSI_VLRUNI)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere elemento no array de apontamentos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSI->FSI_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSI->FSI_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSI->FSI_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= FSI->FSI_SALDO * nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0
			
		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRDESP] += FSI->FSI_SALDO	* nValUnit // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLRDESP]	+= FSI->FSI_SALDO * nValUnit // Valor
		aAdd(aRetorno[_CFRECDESP],{FSI->(Recno()),"",0.00,"",0.00})
		
		FSI->(DbSkip())
		
	EndDo
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de eventos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSR->(DbSeek(xFilial("FSR")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSR->(Eof())

	While !FSR->(Eof()) .and. FSR->FSR_FILIAL == xFilial("FSR") .and. ;
		FSR->FSR_IDPFAT + If(Empty(cEntidade),FSR->FSR_CONTRA,FSR->FSR_ASSUNT) + DtoS(FSR->FSR_DATA) <= cChaveFim
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSR->FSR_ASSUNT } ) == 0
		
			FSR->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSR->FSR_DATA >= dDtIni .and. FSR->FSR_DATA <= dDtFim)
		
			FSR->(DbSkip())
			Loop
			
		EndIf
		
		If !GVM009LibF("FSR",nTipoHon)
			
			FSR->(DbSkip())
			Loop
			
		EndIf				

		// Calcula valor unitario
		nValUnit := If(FSR->FSR_MOEDA != cMoedaPF,;
								xMoeda(FSR->FSR_VLREAL,Val(FSR->FSR_MOEDA),Val(cMoedaPF),dDataBase),;
								FSR->FSR_VLREAL)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSR->FSR_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSR->FSR_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSR->FSR_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0
			
		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLREVCO] += nValUnit	 // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLREVCO] += nValUnit // Valor
		aAdd(aRetorno[_CFRECEVCO],FSR->(Recno()))
		
		FSR->(DbSkip())
		
	EndDo
	
EndIf

Return aRetorno

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009FxAss  ³Autor ³  Alexandre B. Silva  ³Data³ 24/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acumula apont.para cond. financeira 'Por faixa de assuntos ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GVM009FxAss(cContrato, dDtIni, dDtFim, cCondFi, aRecFSB, nValCFin, nValAssunt, cMoedaPF)

// Array com os valores de retorno de honorarios, despesas e eventos contratuais + arrays de recnos dos registros
// Elemento 1 (_CFVLRAPON)  - Valor dos apontamentos de honorarios
// Elemento 2 (_CFVLRDESP)  - Valor das despesas
// Elemento 3 (_CFVLREVCO)  - Valor dos eventos contratuais
// Elemento 4 (_CFRECAPON)  - Array com os recnos dos apontamentos de honorarios (FSL)
// Elemento 5 (_CFRECDESP)  - Array com os recnos das despesas (FSI)
// Elemento 6 (_CFRECEVCO)  - Array com os recnos dos eventos contratuais (FSR)
// Elemento 7 (_CFASSUNTOS) - Array com os códigos de assuntos que fizeram parte da geração
Local aRetorno := {0.00,0.00,0.00,{},{},{},{}}

Local nPosAssunt	:= 0 // Posicao do assunto no array de retorno
Local nQtdAssunt	:= Len(aRecFSB)
Local nLoop			:= 0
Local cSpaceID		:= Space(TamSX3("FSP_IDPFAT")[1]) // Var. para loop de leitura de apontamentos em aberto
Local nTotAcum		:= 0.00
Local nValUnit		:= 0.00 // Valor unitario na moeda da pre-fatura

Local nLenArr		:= 0 // Variavel auxiliar para ponteiro de final de array

If Len(aRecFSB) != 0
	
	aEval( aRecFSB, { | _x | 	FSB->(DbGoTo(_x)), ; // Posiciona tabela de assuntos 
										nTotAcum += nValAssunt, ; // Acumula valor de assunto
										aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY)),;
										nLenArr := Len(aRetorno[_CFASSUNTOS]),;
										aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSB->FSB_CODIGO,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSB->FSB_CONTRA,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= nValAssunt,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0,;
										aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0  } )// Cria novo elemento
										
	aRetorno[_CFASSUNTOS][Len(aRetorno[_CFASSUNTOS])][_ASVLRCFIN] += nValCFin - nTotAcum
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de honorários³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSL->(DbOrderNickName("FSL_IDCONT"))

FSL->(DbSeek(xFilial("FSL")+cSpaceId+cContrato+DtoS(dDtIni),.T.)) // Flag de Pre-Fatura + Contrato + dt.inicial
	
If !FSL->(Eof())

	While !FSL->(Eof()) .and. FSL->FSL_FILIAL == xFilial("FSL") .and. ;
		Empty(FSL->FSL_IDPFAT) .and. ;
		FSL->FSL_CONTRA == cContrato .and. ;
		FSL->FSL_DATA <= dDtFim
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSL", nTipoHon )
			
			FSL->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSL->FSL_MOEDA != cMoedaPF,;
								xMoeda(FSL->FSL_VLRUNI,Val(FSL->FSL_MOEDA),Val(cMoedaPF),dDataBase),;
								FSL->FSL_VLRUNI)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSL->FSL_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSL->FSL_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSL->FSL_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= If(FS4->FS4_APONTA=="1",nValUnit * FSL->FSL_SALDO,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= If(FS4->FS4_APONTA=="1",FSL->FSL_SALDO,0)

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRAPON] += If(FS4->FS4_APONTA=="1",nValUnit * FSL->FSL_SALDO,0)
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRREAL] += If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	   += If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	   += If(FS4->FS4_APONTA=="1",FSL->FSL_SALDO,0)
			
		EndIf
		
		aAdd(aRetorno[_CFRECAPON],{FSL->(Recno()),"",0.00,"",0.00,FSL->FSL_APPRIM}) // Guarda Recno()
		
		FSL->(DbSkip())
		
	EndDo
	
	aRetorno[_CFVLRAPON] := GVM009Reti("FSL",aRetorno[_CFRECAPON],If(FS4->FS4_APONTA=="1",1,0),cCondFi,,,cMoedaPF) // Chama função de retificação
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de despesas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSI->(DbOrderNickName("FSI_IDCONT"))

FSI->(DbSeek(xFilial("FSI")+cSpaceId+cContrato+DtoS(dDtIni),.T.)) // Flag pre-fatura + Contrato
	
If !FSI->(Eof())

	While !FSI->(Eof()) 	.and. FSI->FSI_FILIAL == xFilial("FSI") .and. ;
		Empty(FSI->FSI_IDPFAT) .and. ;
		FSI->FSI_CONTRA == cContrato .and. ;
		FSI->FSI_DATA <= dDtFim
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSI", nTipoHon )
			
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSI->FSI_MOEDA != cMoedaPF,;
								xMoeda(FSI->FSI_VLRUNI,Val(FSI->FSI_MOEDA),Val(cMoedaPF),dDataBase),;
								FSI->FSI_VLRUNI)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere elemento no array de apontamentos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSI->FSI_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSI->FSI_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSI->FSI_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= FSI->FSI_SALDO * nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRDESP] += FSI->FSI_SALDO	* nValUnit // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLRDESP]	+= FSI->FSI_SALDO * nValUnit // Valor
		aAdd(aRetorno[_CFRECDESP],{FSI->(Recno()),"",0.00,"",0.00})
		
		FSI->(DbSkip())
		
	EndDo
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de eventos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSR->(DbOrderNickName("FSR_IDCONT"))

FSR->(DbSeek(xFilial("FSR")+cSpaceId+cContrato+DtoS(dDtIni),.T.)) // flag pre-fatura + Contrato + dt. inicial
	
If !FSR->(Eof())

	While !FSR->(Eof()) .and. FSR->FSR_FILIAL == xFilial("FSR") .and. ;
		Empty(FSR->FSR_IDPFAT) .and. ;
		FSR->FSR_CONTRA == cContrato .and.;
		FSR->FSR_DATA <= dDtFim
		
		If !GVM009LibF("FSR",nTipoHon)
			
			FSR->(DbSkip())
			Loop
			
		EndIf				

		// Calcula valor unitario
		nValUnit := If(FSR->FSR_MOEDA != cMoedaPF,;
								xMoeda(FSR->FSR_VLREAL,Val(FSR->FSR_MOEDA),Val(cMoedaPF),dDataBase),;
								FSR->FSR_VLREAL)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSR->FSR_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSR->FSR_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSR->FSR_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLREVCO] += nValUnit	 // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLREVCO] += nValUnit // Valor
		aAdd(aRetorno[_CFRECEVCO],FSR->(Recno()))
		
		FSR->(DbSkip())
		
	EndDo
	
EndIf

Return aRetorno

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009Exit   ³Autor ³  Alexandre B. Silva  ³Data³ 24/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acumula apontamentos para cond. financeira 'Exito'         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GVM009Exit(cContrato,dDtIni,dDtFim,cCondFi,cEntidade,cCodEnt,aAssuntAux,cMoedaPF)

// Array com os valores de retorno de honorarios, despesas e eventos contratuais + arrays de recnos dos registros
// Elemento 1 (_CFVLRAPON)  - Valor dos apontamentos de honorarios
// Elemento 2 (_CFVLRDESP)  - Valor das despesas
// Elemento 3 (_CFVLREVCO)  - Valor dos eventos contratuais
// Elemento 4 (_CFRECAPON)  - Array com os recnos dos apontamentos de honorarios (FSL)
// Elemento 5 (_CFRECDESP)  - Array com os recnos das despesas (FSI)
// Elemento 6 (_CFRECEVCO)  - Array com os recnos dos eventos contratuais (FSR)
// Elemento 7 (_CFASSUNTOS) - Array com os códigos de assuntos que fizeram parte da geração
Local aRetorno := {0.00,0.00,0.00,{},{},{},{}}
Local nPosAssunt	:= 0 // Posicao do assunto no array de retorno

Local cSpaceID		:= Space(TamSX3("FSP_IDPFAT")[1]) // Var. para loop de leitura de apontamentos em aberto

Local cChaveIni	:= ""
Local cChaveFim	:= ""

Local nLenArr		:= 0 // Variavel auxiliar para ponteiro de final de array
Local nValUnit		:= 0.00 // Valor unitario na moeda da pre-fatura

DEFAULT aAssuntAux	:= {}
DEFAULT cEntidade := ""
DEFAULT cCodEnt	:= ""

cCodEnt	:= AllTrim(cCodEnt)

If Empty(cEntidade)  // Junção de contratos ou contrato
	
	cChaveIni	:= cSpaceID+cContrato+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+cContrato+Dtos(dDtFim)
	FSL->(DbOrderNickName("FSL_IDCONT"))
	FSI->(DbOrderNickName("FSI_IDCONT"))
	FSR->(DbOrderNickName("FSR_IDCONT"))
	
ElseIf cEntidade == _EJUNASSUN // Junção de Assuntos
	
	FS7->(DbOrderNickName("FS7_CODIGO"))
	
	FS7->(DbSeek(xFilial("FS7")+cCodEnt))
	
	FS7->( DbEval( { || aAdd(aAssuntAux,FS7->FS7_ASSUNT) },Nil,;
	{ || FS7->FS7_FILIAL + FS7->FS7_CODIGO == xFilial("FS7")+cCodEnt }, Nil, Nil , .T. ) )
	
	aAssuntAux := Asort(aAssuntAux)

	cChaveIni	:= cSpaceID+aAssuntAux[1]+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+aTail(aAssuntAux)+Dtos(dDtFim)
	
	FSL->(DbOrderNickName("FSL_IDASSU"))
	FSI->(DbOrderNickName("FSI_IDASSU"))
	FSR->(DbOrderNickName("FSR_IDASSU"))
	
Else // Assunto
	
	cChaveIni	:= cSpaceID+cCodEnt+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+cCodEnt+Dtos(dDtFim)
	
	FSL->(DbOrderNickName("FSL_IDASSU"))
	FSI->(DbOrderNickName("FSI_IDASSU"))
	FSR->(DbOrderNickName("FSR_IDASSU"))
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de honorários³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSL->(DbSeek(xFilial("FSL")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSL->(Eof())

	While !FSL->(Eof()) .and. FSL->FSL_FILIAL == xFilial("FSL") .and. ;
		FSL->FSL_IDPFAT + If(Empty(cEntidade),FSL->FSL_CONTRA,FSL->FSL_ASSUNT) + DtoS(FSL->FSL_DATA) <= cChaveFim
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSL->FSL_ASSUNT } ) == 0
		
			FSL->(DbSkip())
			Loop
			
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSL->FSL_DATA >= dDtIni .and. FSL->FSL_DATA <= dDtFim)
		
			FSL->(DbSkip())
			Loop
			
		EndIf
		
      // Verifica o contrato do apontamento (validacao para transferencia)
		
		If FSL->FSL_CONTRA != cContrato
		
			FSL->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSL", nTipoHon )
			
			FSL->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSL->FSL_MOEDA != cMoedaPF,;
								xMoeda(FSL->FSL_VLRUNI,Val(FSL->FSL_MOEDA),Val(cMoedaPF),dDataBase),;
								FSL->FSL_VLRUNI)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSL->FSL_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSL->FSL_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSL->FSL_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= If(FS4->FS4_APONTA=="1",nValUnit * FSL->FSL_SALDO,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= If(FS4->FS4_APONTA=="1",FSL->FSL_SALDO,0)

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRAPON] += If(FS4->FS4_APONTA=="1",nValUnit * FSL->FSL_SALDO,0)
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRREAL] += If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	   += If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	   += If(FS4->FS4_APONTA=="1",FSL->FSL_SALDO,0)

		EndIf
		
		aAdd(aRetorno[_CFRECAPON],{FSL->(Recno()),"",0.00,"",0.00,FSL->FSL_APPRIM}) // Guarda o Recno(),cod.de retificacao e saldo
		
		FSL->(DbSkip())
		
	EndDo
	
	aRetorno[_CFVLRAPON] := GVM009Reti("FSL",aRetorno[_CFRECAPON],If(FS4->FS4_APONTA=="1",1,0),cCondFi,,,cMoedaPF) // Chama função de retificação
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de despesas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSI->(DbSeek(xFilial("FSI")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSI->(Eof())

	While !FSI->(Eof()) .and. FSI->FSI_FILIAL == xFilial("FSI") .and. ;
		FSI->FSI_IDPFAT + If(Empty(cEntidade),FSI->FSI_CONTRA,FSI->FSI_ASSUNT) + DtoS(FSI->FSI_DATA) <= cChaveFim

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSI->FSI_ASSUNT } ) == 0
		
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSI->FSI_DATA >= dDtIni .and. FSI->FSI_DATA <= dDtFim)
		
			FSI->(DbSkip())
			Loop
			
		EndIf
		
      // Verifica o contrato do apontamento (validacao para transferencia)
		
		If FSI->FSI_CONTRA != cContrato
		
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSI", nTipoHon )
			
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSI->FSI_MOEDA != cMoedaPF,;
								xMoeda(FSI->FSI_VLRUNI,Val(FSI->FSI_MOEDA),Val(cMoedaPF),dDataBase),;
								FSI->FSI_VLRUNI)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere elemento no array de apontamentos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSI->FSI_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSI->FSI_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSI->FSI_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= FSI->FSI_SALDO * nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0
			
		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRDESP] += FSI->FSI_SALDO	* nValUnit // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLRDESP]	+= FSI->FSI_SALDO * nValUnit // Valor
		aAdd(aRetorno[_CFRECDESP],{FSI->(Recno()),"",0.00,"",0.00})
		
		FSI->(DbSkip())
		
	EndDo
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de eventos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSR->(DbSeek(xFilial("FSR")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSR->(Eof())

	While !FSR->(Eof()) .and. FSR->FSR_FILIAL == xFilial("FSR") .and. ;
		FSR->FSR_IDPFAT + If(Empty(cEntidade),FSR->FSR_CONTRA,FSR->FSR_ASSUNT) + DtoS(FSR->FSR_DATA) <= cChaveFim
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSR->FSR_ASSUNT } ) == 0
		
			FSR->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSR->FSR_DATA >= dDtIni .and. FSR->FSR_DATA <= dDtFim)
		
			FSR->(DbSkip())
			Loop
			
		EndIf		
		
		If !GVM009LibF("FSR",nTipoHon)
			
			FSR->(DbSkip())
			Loop
			
		EndIf				

		// Calcula valor unitario
		nValUnit := If(FSR->FSR_MOEDA != cMoedaPF,;
								xMoeda(FSR->FSR_VLREAL,Val(FSR->FSR_MOEDA),Val(cMoedaPF),dDataBase),;
								FSR->FSR_VLREAL)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSR->FSR_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSR->FSR_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSR->FSR_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0
			
		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLREVCO] += nValUnit	 // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLREVCO] += nValUnit // Valor
		aAdd(aRetorno[_CFRECEVCO],FSR->(Recno()))
		
		FSR->(DbSkip())
		
	EndDo
	
EndIf

Return aRetorno

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009Ato    ³Autor ³  Alexandre B. Silva  ³Data³ 24/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acumula apontamentos para cond. financeira 'Ato'           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GVM009Ato(cContrato,dDtIni, dDtFim, cCondFi,cEntidade,cCodEnt,aAssuntAux,cMoedaPF)

// Array com os valores de retorno de honorarios, despesas e eventos contratuais + arrays de recnos dos registros
// Elemento 1 (_CFVLRAPON)  - Valor dos apontamentos de honorarios
// Elemento 2 (_CFVLRDESP)  - Valor das despesas
// Elemento 3 (_CFVLREVCO)  - Valor dos eventos contratuais
// Elemento 4 (_CFRECAPON)  - Array com os recnos dos apontamentos de honorarios (FSL)
// Elemento 5 (_CFRECDESP)  - Array com os recnos das despesas (FSI)
// Elemento 6 (_CFRECEVCO)  - Array com os recnos dos eventos contratuais (FSR)
// Elemento 7 (_CFASSUNTOS) - Array com os códigos de assuntos que fizeram parte da geração
Local aRetorno := {0.00,0.00,0.00,{},{},{},{}}
Local nPosAssunt	:= 0 // Posicao do assunto no array de retorno

Local cSpaceID		:= Space(TamSX3("FSP_IDPFAT")[1]) // Var. para loop de leitura de apontamentos em aberto

Local cChaveIni	:= ""
Local cChaveFim	:= ""

Local nLenArr		:= 0 // Variavel auxiliar para ponteiro de final de array
Local nValUnit		:= 0.00 // Valor unitario na moeda da pre-fatura

DEFAULT aAssuntAux	:= {}
DEFAULT cEntidade := ""
DEFAULT cCodEnt	:= ""

cCodEnt	:= AllTrim(cCodEnt)

If Empty(cEntidade)  // Junção de contratos ou contrato
	
	cChaveIni	:= cSpaceID+cContrato+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+cContrato+Dtos(dDtFim)
	FSL->(DbOrderNickName("FSL_IDCONT"))
	FSI->(DbOrderNickName("FSI_IDCONT"))
	FSR->(DbOrderNickName("FSR_IDCONT"))
	
ElseIf cEntidade == _EJUNASSUN // Junção de Assuntos
	
	FS7->(DbOrderNickName("FS7_CODIGO"))
	
	FS7->(DbSeek(xFilial("FS7")+cCodEnt))
	
	FS7->( DbEval( { || aAdd(aAssuntAux,FS7->FS7_ASSUNT) },Nil,;
	{ || FS7->FS7_FILIAL + FS7->FS7_CODIGO == xFilial("FS7")+cCodEnt }, Nil, Nil , .T. ) )
	
	aAssuntAux := Asort(aAssuntAux)

	cChaveIni	:= cSpaceID+aAssuntAux[1]+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+aTail(aAssuntAux)+Dtos(dDtFim)
	
	FSL->(DbOrderNickName("FSL_IDASSU"))
	FSI->(DbOrderNickName("FSI_IDASSU"))
	FSR->(DbOrderNickName("FSR_IDASSU"))
	
Else // Assunto
	
	cChaveIni	:= cSpaceID+cCodEnt+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+cCodEnt+Dtos(dDtFim)
	
	FSL->(DbOrderNickName("FSL_IDASSU"))
	FSI->(DbOrderNickName("FSI_IDASSU"))
	FSR->(DbOrderNickName("FSR_IDASSU"))
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de honorários³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSL->(DbSeek(xFilial("FSL")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSL->(Eof())

	While !FSL->(Eof()) .and. FSL->FSL_FILIAL == xFilial("FSL") .and. ;
		FSL->FSL_IDPFAT + If(Empty(cEntidade),FSL->FSL_CONTRA,FSL->FSL_ASSUNT) + DtoS(FSL->FSL_DATA) <= cChaveFim
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSL->FSL_ASSUNT } ) == 0
		
			FSL->(DbSkip())
			Loop
			
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSL->FSL_DATA >= dDtIni .and. FSL->FSL_DATA <= dDtFim)
		
			FSL->(DbSkip())
			Loop
			
		EndIf
		
      // Verifica o contrato do apontamento (validacao para transferencia)
		
		If FSL->FSL_CONTRA != cContrato
		
			FSL->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSL", nTipoHon )
			
			FSL->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSL->FSL_MOEDA != cMoedaPF,;
								xMoeda(FSL->FSL_VLRUNI,Val(FSL->FSL_MOEDA),Val(cMoedaPF),dDataBase),;
								FSL->FSL_VLRUNI)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSL->FSL_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSL->FSL_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSL->FSL_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= If(FS4->FS4_APONTA=="1",nValUnit * FSL->FSL_SALDO,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= If(FS4->FS4_APONTA=="1",FSL->FSL_SALDO,0)

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRAPON] += If(FS4->FS4_APONTA=="1",nValUnit * FSL->FSL_SALDO,0)
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRREAL] += If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT * nValUnit,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	   += If(FSL->FSL_APPRIM=="2",FSL->FSL_HRCENT,0)
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	   += If(FS4->FS4_APONTA=="1",FSL->FSL_SALDO,0)

		EndIf
		
		aAdd(aRetorno[_CFRECAPON],{FSL->(Recno()),"",0.00,"",0.00,FSL->FSL_APPRIM}) // Guarda o Recno(),cod.de retificacao e saldo
		
		FSL->(DbSkip())
		
	EndDo
	
	aRetorno[_CFVLRAPON] := GVM009Reti("FSL",aRetorno[_CFRECAPON],If(FS4->FS4_APONTA=="1",1,0),cCondFi,,,cMoedaPF) // Chama função de retificação
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de despesas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSI->(DbSeek(xFilial("FSI")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSI->(Eof())

	While !FSI->(Eof()) .and. FSI->FSI_FILIAL == xFilial("FSI") .and. ;
		FSI->FSI_IDPFAT + If(Empty(cEntidade),FSI->FSI_CONTRA,FSI->FSI_ASSUNT) + DtoS(FSI->FSI_DATA) <= cChaveFim

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSI->FSI_ASSUNT } ) == 0
		
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSI->FSI_DATA >= dDtIni .and. FSI->FSI_DATA <= dDtFim)
		
			FSI->(DbSkip())
			Loop
			
		EndIf
		
      // Verifica o contrato do apontamento (validacao para transferencia)
		
		If FSI->FSI_CONTRA != cContrato
		
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSI", nTipoHon )
			
			FSI->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSI->FSI_MOEDA != cMoedaPF,;
								xMoeda(FSI->FSI_VLRUNI,Val(FSI->FSI_MOEDA),Val(cMoedaPF),dDataBase),;
								FSI->FSI_VLRUNI)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere elemento no array de apontamentos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSI->FSI_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSI->FSI_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSI->FSI_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= FSI->FSI_SALDO * nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLRDESP] += FSI->FSI_SALDO	* nValUnit // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLRDESP]	+= FSI->FSI_SALDO * nValUnit // Valor
		aAdd(aRetorno[_CFRECDESP],{FSI->(Recno()),"",0.00,"",0.00})
		
		FSI->(DbSkip())
		
	EndDo
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de eventos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSR->(DbSeek(xFilial("FSR")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSR->(Eof())

	While !FSR->(Eof()) .and. FSR->FSR_FILIAL == xFilial("FSR") .and. ;
		FSR->FSR_IDPFAT + If(Empty(cEntidade),FSR->FSR_CONTRA,FSR->FSR_ASSUNT) + DtoS(FSR->FSR_DATA) <= cChaveFim
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSR->FSR_ASSUNT } ) == 0
		
			FSR->(DbSkip())
			Loop
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSR->FSR_DATA >= dDtIni .and. FSR->FSR_DATA <= dDtFim)
		
			FSR->(DbSkip())
			Loop
			
		EndIf
		
		If !GVM009LibF("FSR",nTipoHon)
			
			FSR->(DbSkip())
			Loop
			
		EndIf				
		
		// Calcula valor unitario
		nValUnit := If(FSR->FSR_MOEDA != cMoedaPF,;
								xMoeda(FSR->FSR_VLREAL,Val(FSR->FSR_MOEDA),Val(cMoedaPF),dDataBase),;
								FSR->FSR_VLREAL)

		If (nPosAssunt := aScan(aRetorno[_CFASSUNTOS],{ |_x| _x[_ASCODIGO] == FSR->FSR_ASSUNT})) == 0 // Verifica se o assunto já consta da relação
			
			aAdd(aRetorno[_CFASSUNTOS],Array(_ASTAMARRAY))
			nLenArr := Len(aRetorno[_CFASSUNTOS])

			aRetorno[_CFASSUNTOS][nLenArr][_ASCODIGO]	:= FSR->FSR_ASSUNT
			aRetorno[_CFASSUNTOS][nLenArr][_ASCONTRA]	:= FSR->FSR_CONTRA
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRAPON]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRDESP]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLREVCO]	:= nValUnit
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRCFIN]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASVLRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRREAL]	:= 0
			aRetorno[_CFASSUNTOS][nLenArr][_ASHRPFAT]	:= 0

		Else
			
			aRetorno[_CFASSUNTOS][nPosAssunt][_ASVLREVCO] += nValUnit	 // Acrescenta valor às despesas
			
		EndIf
		
		aRetorno[_CFVLREVCO] += nValUnit // Valor
		aAdd(aRetorno[_CFRECEVCO],FSR->(Recno()))
		
		FSR->(DbSkip())
		
	EndDo
	
EndIf

Return aRetorno

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009PFat   ³Autor ³  Alexandre B. Silva  ³Data³ 25/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geração de pré-faturas                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GVM009PFat(aPreFatura,aContPFat,oProcess)

Local nLenPFat		:= Len(aPreFatura)
Local nPosCtPFat	:= 0
Local nLenCtPFat	:= Len(aContPFat)
Local nIndTrb		:= 0
Local cIdPFat		:= ""
Local cNumPFat		:= ""
Local aImpostos		:= {}
Local nIndAux  		:= 0
Local nIndSplit		:= 0
Local aSplitPF		:= {} // Array auxiliar para "explodir" a pre-fatura qdo tiver naturezas diferentes e/ou
// estiver assim definido no contrato
Local aCodFTI		:= {} // Array com os codigos do FTI para atualizacao do status, caso todas as despesas estejam faturadas
Local lTotFat		:= .T. // Flag para verificacao de faturamento total do grupo de despesas
Local aNumPFat		:= {} // Array com os números das pre-faturas geradas, para geração de etapas
Local cNatHonLoc	:= "" // Natureza de Honorários Local (para cada cliente)
Local nQtdAssunt	:= 0  // Variavel auxiliar para verificar qtos assuntos fazem parte de junção virtual
Local lGVM009NT		:= ExistBlock("GVM009NT")
Local cGVM009NT		:= Space(TamSX3("E1_NATUREZ")[1])
Local lGVM09FSP		:= ExistBlock("GVM09FSP")
Local aIDPFat		:= {}

FSC->(DbOrderNickName("FSC_CODIGO")) // Define índice para FSC (Contratos)

FTI->(DbOrderNickName("FTI_CODIGO")) // Define índice para FTI (Grupos de Despesas)

SA1->(DbSetOrder(1)) // Defini índice para cadastro de clientes

// Ordena o array de controle de pre-fatura por tipo de entidade + codigo
aContPFat := Asort(aContPFat,,, { |_x,_y| ;
						_x[_CTENTIDADE]+_x[_CTCODENT]+_x[_CTSEQUEN]+_x[_CTCONTRATO]+_x[_CTASSUNTO] < ;
						_y[_CTENTIDADE]+_y[_CTCODENT]+_y[_CTSEQUEN]+_y[_CTCONTRATO]+_y[_CTASSUNTO] } )

oProcess:SetRegua2(nLenPFat)

// Seleciona indice para codigos de retificacao
FSK->(DbOrderNickName("FSK_CODIGO"))

For nIndTrb := 1 to nLenPFat
	
	oProcess:IncRegua2(STR0022) //  // //"Gravando Pre-Fatura(s)"
	
	// Faz a verificação de natureza no cliente
	SA1->(DbSeek(xFilial("SA1")+aPreFatura[nIndTrb][_PFCODCLI]+aPreFatura[nIndTrb][_PFLOJA]))
	
	cNatHonLoc	:= If(!Empty(SA1->A1_NATUREZ),SA1->A1_NATUREZ,cNatHon)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para tratamento da natureza financeira ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lGVM009NT
		cGVM009NT := ExecBlock( "GVM009NT",.F.,.F.,{cNatHonLoc, aClone(aPreFatura), nIndTrb} )
		If ValType(cGVM009NT) == "C" .and. !Empty(cGVM009NT)
			cGVM009NT := PadR(cGVM009NT, TAMSX3("ED_CODIGO")[1])
			SED->( dbSetOrder(1) )
			If SED->( MSSeek(xFilial("SED")+cGVM009NT) )
				cNatHonLoc := cGVM009NT
			EndIf
		EndIf
	EndIf

	If !Empty(aPreFatura[nIndTrb][_PFRECHONO]) .or. ;
		!Empty(aPreFatura[nIndTrb][_PFRECDESP]) .or. ;
		!Empty(aPreFatura[nIndTrb][_PFRECEVCO]) .or. ;
		!Empty(aPreFatura[nIndTrb][_PFVLRCFIN])

		If aPreFatura[nIndTrb][_PFCUSTOS] == "2"// Verifica se as despesas devem ou não ser separadas
			
			aSplitPF := {"1|2"} // Gera pré-fatura única
			
		Else
			
			aSplitPF := {}
			
			// Existem valores de honorários, eventos ou condição financeira
			If !Empty(aPreFatura[nIndTrb][_PFRECHONO]) .or. ;
				!Empty(aPreFatura[nIndTrb][_PFRECEVCO]) .or. ;
				!Empty(aPreFatura[nIndTrb][_PFVLRCFIN]) //.or. ;
				
				aAdd(aSplitPF,"1")
				
			EndIf
			
			If !Empty(aPreFatura[nIndTrb][_PFRECDESP]) // Existem valores de despesas
				
				aAdd(aSplitPF,"2")
				
			EndIf
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calculo dos Impostos        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		aImpostos := {}
		
		If cNatHonLoc != cNatDes .or. Len(aSplitPF) == 2 // Naturezas diferentes, faz calculo para honorarios e despesas

			// Honorários, Eventos e Condição financeira utilizam a mesma natureza e fazem parte da base total.
			aAdd(aImpostos,GavCalcImp(	aPreFatura[nIndTrb][_PFVLRAPON]+;
												aPreFatura[nIndTrb][_PFVLREVCO]+;
												aPreFatura[nIndTrb][_PFVLRCFIN], ;
												cNatHonLoc,aPreFatura[nIndTrb][_PFCODCLI],;
												aPreFatura[nIndTrb][_PFLOJA],dDataBase))
			// Impostos sobre despesas
			aAdd(aImpostos,GavCalcImp(aPreFatura[nIndTrb][_PFVLRDESP],cNatDes,;
					aPreFatura[nIndTrb][_PFCODCLI],aPreFatura[nIndTrb][_PFLOJA],dDataBase))
			
		Else // Todos os valores fazem parte de natureza e base de cálculo únicas
		
			aAdd(aImpostos,GavCalcImp(	aPreFatura[nIndTrb][_PFVLRAPON]+;
												aPreFatura[nIndTrb][_PFVLREVCO]+;
												aPreFatura[nIndTrb][_PFVLRCFIN]+;
												aPreFatura[nIndTrb][_PFVLRDESP],;
												cNatHonLoc,aPreFatura[nIndTrb][_PFCODCLI],;
												aPreFatura[nIndTrb][_PFLOJA],dDataBase))

			aAdd(aImpostos,GavCalcImp(0.00,cNatDes,aPreFatura[nIndTrb][_PFCODCLI],;
					aPreFatura[nIndTrb][_PFLOJA],dDataBase)) // Somente para compatibilização do tamanho do array
															
		EndIf
		
		aIDPFat := {}

		Begin Transaction
		
			For nIndSplit := 1 to Len(aSplitPF)
				
				// Numeracao e ID da pre-fatura
				
				cNumPFat	:= GVM009NRPF()
				cIdPFat	:= GVM009IDPF()
				
				aAdd(aNumPFat,cNumPFat)
				aAdd(aIDPFat,cIDPFat)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava registro de pré-fatura³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				RecLock("FSP",.T.)
				
				FSP->FSP_FILIAL	:= xFilial("FSP")
				FSP->FSP_NUMPFA	:= cNumPFat
				FSP->FSP_CODCLI	:= aPreFatura[nIndTrb][_PFCODCLI]
				FSP->FSP_LOJA		:= aPreFatura[nIndTrb][_PFLOJA]

				If aPreFatura[nIndTrb][_PFENTIDADE] == _EJVIRTUAL
				
					// Verifica quantos assuntos efetivamente fizeram parte da pre-fatura
					nQtdAssunt := 0
					aEval(aContPFat, { | _aCont | ;
												If(_aCont[_CTENTIDADE] == aPreFatura[nIndTrb][_PFENTIDADE] .and. ;
													_aCont[_CTCODENT] == aPreFatura[nIndTrb][_PFCODENT] .and. ;
													_aCont[_CTSEQUEN] == aPreFatura[nIndTrb][_PFSEQUEN] .and. ;
													!Empty(_aCont[_CTASSUNTO]),nQtdAssunt++,Nil) } )
													
					If nQtdAssunt == 1 // Apenas um assunto, a entidade passa a ser assunto
					
						FSP->FSP_ENTIDA := _EASSUNTO
						nPosCtPFat := aScan(aContPFat,{ |_x| 	_x[_CTENTIDADE] == aPreFatura[nIndTrb][_PFENTIDADE] .and. ;
																	_x[_CTCODENT] == aPreFatura[nIndTrb][_PFCODENT] .and. ;
																	_x[_CTSEQUEN] == aPreFatura[nIndTrb][_PFSEQUEN] } ) + 1
						FSP->FSP_CODENT := aContPFat[nPosCtPFat][_CTASSUNTO]
						
					Else // Entidade continua sendo junção de assuntos virtual
					
						FSP->FSP_ENTIDA := _EJVIRTUAL
						FSP->FSP_CODENT := Left(aPreFatura[nIndTrb][_PFCODENT],TamSX3("FSC_CODIGO")[1])
						
					EndIf

				Else // Não é junção virtual, trata normalmente

					FSP->FSP_ENTIDA	:= aPreFatura[nIndTrb][_PFENTIDADE]
					FSP->FSP_CODENT	:= aPreFatura[nIndTrb][_PFCODENT]
				
				EndIf

				FSP->FSP_DATA	:= dDataBase
				FSP->FSP_DATVIS	:= dDataVisao
				FSP->FSP_MOEDA	:= aPreFatura[nIndTrb][_PFMOEDA]
				FSP->FSP_CONTAT	:= aPreFatura[nIndTrb][_PFCONTATO]
				FSP->FSP_VLREAL	:= If("1"$aSplitPF[nIndSplit],aPreFatura[nIndTrb][_PFVLRREAL],0.00)
				FSP->FSP_VLRHON	:= If("1"$aSplitPF[nIndSplit],aPreFatura[nIndTrb][_PFVLRAPON],0.00)
				FSP->FSP_VLDESP	:= If("2"$aSplitPF[nIndSplit],aPreFatura[nIndTrb][_PFVLRDESP],0.00)
				FSP->FSP_VLEVCO	:= If("1"$aSplitPF[nIndSplit],aPreFatura[nIndTrb][_PFVLREVCO],0.00)
				FSP->FSP_VLRCFI	:= If("1"$aSplitPF[nIndSplit],aPreFatura[nIndTrb][_PFVLRCFIN],0.00)
				FSP->FSP_CNDPAG	:= aPreFatura[nIndTrb][_PFCNDPAG]
				FSP->FSP_DSCCFI	:= If("1"$aSplitPF[nIndSplit],aPreFatura[nIndTrb][_PFDSCCFI],0.00)
				FSP->FSP_IDPFAT	:= cIdPFat
				FSP->FSP_RETAUT	:= Str(mv_par02,1) // Retificacao automatica sim/nao
				FSP->FSP_NATHON := If("1"$aSplitPF[nIndSplit],cNatHonLoc,"")
				FSP->FSP_NATDES := If("2"$aSplitPF[nIndSplit],cNatDes,"")
				FSP->FSP_ORIGEM	:= "GAVM009"
				FSP->FSP_PERIOD	:= Str(mv_par06,1) // Respeita periodo sim/nao
				FSP->FSP_TIPOPF	:= AllTrim(Str(nTipoHon)) // Tipo de Geração
								
				// Gravação de status

				If FSP->FSP_VLRHON+FSP->FSP_VLDESP+FSP->FSP_VLEVCO+FSP->FSP_VLRCFI!=0 // Tem Valor Financeiro
				
					If mv_par07 == 1 // Gera Etapas, vai iniciar em aberto
					
						FSP->FSP_STATUS := "1"
						
					Else // Não gera Etapas, inicia liberada para faturamento
					
						FSP->FSP_STATUS := "2"
						
					EndIf
					
				Else // Pré-fatura sem valor financeiro
				
					FSP->FSP_STATUS := "4"
					
				EndIf
					
				// Gravação dos impostos
				
				If "1"$aSplitPF[nIndSplit] // Honorários ,Eventos e Cond. Financeira
					
					FSP->FSP_IRRF	+= aImpostos[1][_IIRRF]
					FSP->FSP_ISS	+= aImpostos[1][_IISS]
					FSP->FSP_INSS	+= aImpostos[1][_IINSS]
					FSP->FSP_CSLL	+= aImpostos[1][_ICSLL]
					FSP->FSP_PIS	+= aImpostos[1][_IPIS]
					FSP->FSP_COFINS	+= aImpostos[1][_ICOFINS]
					
				EndIf
				
				If "2"$aSplitPF[nIndSplit] // Despesas
					
					FSP->FSP_IRRF	+= aImpostos[2][_IIRRF]
					FSP->FSP_ISS	+= aImpostos[2][_IISS]
					FSP->FSP_INSS	+= aImpostos[2][_IINSS]
					FSP->FSP_CSLL	+= aImpostos[2][_ICSLL]
					FSP->FSP_PIS	+= aImpostos[2][_IPIS]
					FSP->FSP_COFINS	+= aImpostos[2][_ICOFINS]
					
				EndIf
				
				FSP->(MsUnlock())
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ponto de entrada para gravacoes adicionais ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lGVM09FSP
					ExecBlock("GVM09FSP", .F., .F., {aClone(aPreFatura), nIndTrb})
				EndIf
				
				FSP->(FKCommit())
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Geracao dos registros de controle de pre-fatura      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				nPosCtPFat := aScan(aContPFat,{ |_x| 	_x[_CTENTIDADE] == aPreFatura[nIndTrb][_PFENTIDADE] .and. ;
																	_x[_CTCODENT] == aPreFatura[nIndTrb][_PFCODENT] .and. ;
																	_x[_CTSEQUEN] == aPreFatura[nIndTrb][_PFSEQUEN] } )
																	
				// Geracao do registro de controle de periodos
				
				FTC->(RecLock("FTC",.T.))
				
				FTC->FTC_FILIAL := xFilial("FTC")

				If aPreFatura[nIndTrb][_PFENTIDADE] == _EJUNCONTRA // Juncao de contrato
				
					FTC->FTC_ENTIDA := _EJUNCONTRA
					FTC->FTC_CODIGO := aPreFatura[nIndTrb][_PFCODENT]
					
				Else
				
					FTC->FTC_ENTIDA := _ECONTRATO
					FTC->FTC_CODIGO := aContPFat[nPosCtPFat][_CTCONTRATO]
					
				EndIf
				
				FTC->FTC_DATINI := aContPFat[nPosCtPFat][_CTDTINI]
				FTC->FTC_DATFIN := aContPFat[nPosCtPFat][_CTDTFIM]

				// Gravacao do tipo de apontamento
				If "1"$aSplitPF[nIndSplit] .And. "2"$aSplitPF[nIndSplit] // Honorarios e despesas
					FTC->FTC_TIPOPF := '3' // Ambos
				ElseIf "1"$aSplitPF[nIndSplit] // Somente honorarios,eventos e cond.financeira
					FTC->FTC_TIPOPF := '1' // Honorarios
				Else // Somente despesas
					FTC->FTC_TIPOPF := '2' // Despesas
				EndIf
	
				FTC->FTC_IDPFAT := cIdPFat
				
				FTC->(MsUnlock())
				
				While nPosCtPFat <= nLenCtPFat .and. ;
					aContPFat[nPosCtPFat][_CTENTIDADE] == aPreFatura[nIndTrb][_PFENTIDADE] .and. ;
					aContPFat[nPosCtPFat][_CTCODENT] == aPreFatura[nIndTrb][_PFCODENT] .and. ;
					aContPFat[nPosCtPFat][_CTSEQUEN] == aPreFatura[nIndTrb][_PFSEQUEN]				
					
					If ("1"$aSplitPF[nIndSplit] .and. ;
						 	aContPFat[nPosCtPFat][_CTVLRAPON] + ;
						 	aContPFat[nPosCtPFat][_CTVLREVCO] + ;
						 	aContPFat[nPosCtPFat][_CTVLRCFIN] > 0 ) .or. ;
						 ("2"$aSplitPF[nIndSplit] .and. aContPFat[nPosCtPFat][_CTVLRDESP] > 0 )

						FTP->(RecLock("FTP",.T.))
						
						FTP->FTP_FILIAL := xFilial("FTP")
						FTP->FTP_IDPFAT := cIdPFat
						FTP->FTP_CONTRA	:= aContPFat[nPosCtPFat][_CTCONTRATO]
						FTP->FTP_ASSUNT	:= aContPFat[nPosCtPFat][_CTASSUNTO]
						FTP->FTP_CONTAT	:= aContPFat[nPosCtPFat][_CTCONTATO]
						FTP->FTP_DATINI	:= aContPFat[nPosCtPFat][_CTDTINI]
						FTP->FTP_DATFIM	:= aContPFat[nPosCtPFat][_CTDTFIM]
						FTP->FTP_CNDFIN	:= aContPFat[nPosCtPFat][_CTCONDFIN]
						FTP->FTP_VLREAL	:= If("1"$aSplitPF[nIndSplit],aContPFat[nPosCtPFat][_CTVLRREAL],0.00)
						FTP->FTP_VLHONO	:= If("1"$aSplitPF[nIndSplit],aContPFat[nPosCtPFat][_CTVLRAPON],0.00)
						FTP->FTP_VLDESP	:= If("2"$aSplitPF[nIndSplit],aContPFat[nPosCtPFat][_CTVLRDESP],0.00)
						FTP->FTP_VLEVCO	:= If("1"$aSplitPF[nIndSplit],aContPFat[nPosCtPFat][_CTVLREVCO],0.00)
						FTP->FTP_VLCFIN	:= If("1"$aSplitPF[nIndSplit],aContPFat[nPosCtPFat][_CTVLRCFIN],0.00)
						FTP->FTP_VLRREF	:= aContPFat[nPosCtPFat][_CTVLRREFE]
						FTP->FTP_DSCCFI	:= aContPFat[nPosCtPFat][_CTDSCCFI]
						FTP->FTP_STATUS	:= aContPFat[nPosCtPFat][_CTSTATUS]
						FTP->FTP_HRREAL	:= If("1"$aSplitPF[nIndSplit],aContPFat[nPosCtPFat][_CTHRREAL],0.00)
						FTP->FTP_HRPFAT	:= If("1"$aSplitPF[nIndSplit],aContPFat[nPosCtPFat][_CTHRPFAT],0.00)
						
						FTP->(MsUnlock())
						
						FTP->(FKCommit())
					
					EndIf
					
					nPosCtPFat++
					
				EndDo
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os apontamentos geradores da pre-fatura     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				If "1"$aSplitPF[nIndSplit] // Honorários
					
					For nIndAux := 1 to Len(aPreFatura[nIndTrb][_PFRECHONO])
						
						FSL->(DbGoto(aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_RERECNO]))

						If aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_REAPPRIM] != "1" // Nao pode ser apontamento primario

							// Se tiver retificacao, gera registro no FS8
							If !Empty(aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_RERETAUT]) 
	
								If aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_RERETAUT] != "016" // Não é adiamento
	
									FSK->(DbSeek(xFilial("FSK")+aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_RERETAUT]))
									
									RecLock("FS8",.T.)
									FS8->FS8_FILIAL	:= xFilial("FS8")
									FS8->FS8_DATA	:= dDataBase
									FS8->FS8_CODCRI	:= FSK->FSK_CODIGO
									FS8->FS8_FATUR	:= FSK->FSK_FATUR
									FS8->FS8_IDPAI	:= FSL->FSL_MSIDEN
									FS8->FS8_VLROP	:= aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_REVLRAUT]
									FS8->FS8_ALIAS	:= "FSL"
									FS8->FS8_ORIGEM	:= "GAVM009"
									
									FS8->(MsUnlock())
									
								Else 
									// Chama rotina de adiamento, neste caso, a terceira posição contém array com a data final da pre-fatura 
									// e a Qtde de horas adiada.
									GVM009Adi(	aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_RERECNO],;
													aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_REVLRAUT][1],;
													cIdPFat,;
													aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_REVLRAUT][2],;
													aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_RERETDSC],;
													aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_REVLRDSC])
								
								EndIf
		
							EndIf
							
							// Se tiver desconto contratual, gera registro no FS8
							If !Empty(aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_RERETDSC]) .And. ;
								aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_RERETAUT] != "016" // Nao pode ser adiamento
	
								FSK->(DbSeek(xFilial("FSK")+aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_RERETDSC]))
									
								RecLock("FS8",.T.)
								FS8->FS8_FILIAL	:= xFilial("FS8")
								FS8->FS8_DATA	:= dDataBase
								FS8->FS8_CODCRI	:= FSK->FSK_CODIGO
								FS8->FS8_FATUR	:= FSK->FSK_FATUR
								FS8->FS8_IDPAI	:= FSL->FSL_MSIDEN
								FS8->FS8_VLROP	:= aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_REVLRDSC]
								FS8->FS8_ALIAS	:= "FSL"
								FS8->FS8_ORIGEM	:= "GAVM009"
								
								FS8->(MsUnlock())
								
							EndIf
	
							If aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_RERETAUT] != "016" // O Adiamento já efetua as atualizacoes
	
								RecLock("FSL",.F.)
								
								FSL->FSL_IDPFAT := cIdPFat
		
								// Se tiver retificacao, grava novo valor de saldo
								FSL->FSL_SALDO  -= (aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_REVLRAUT] + ;
															aPreFatura[nIndTrb][_PFRECHONO][nIndAux][_REVLRDSC] )
		
								FSL->(MsUnlock())
								
							EndIf
							
						Else // Apontamento primario, atualiza somente id da pre-fatura
						
							RecLock('FSL',.F.)
							
							FSL->FSL_IDPFAT := cIdPFat
							
						EndIf
						
					Next nIndAux
					
				EndIf
				
				If "2"$aSplitPF[nIndSplit] // Despesas
					
					For nIndAux := 1 to Len(aPreFatura[nIndTrb][_PFRECDESP])

						FSI->(DbGoto(aPreFatura[nIndTrb][_PFRECDESP][nIndAux][1]))

						// Se tiver retificacao, gera registro no FS8
						If !Empty(aPreFatura[nIndTrb][_PFRECDESP][nIndAux][2])

							FSK->(DbSeek(xFilial("FSK")+aPreFatura[nIndTrb][_PFRECDESP][nIndAux][2]))
							
							RecLock("FS8",.T.)
							FS8->FS8_FILIAL	:= xFilial("FS8")
							FS8->FS8_DATA	:= dDataBase
							FS8->FS8_CODCRI	:= FSK->FSK_CODIGO
							FS8->FS8_FATUR	:= FSK->FSK_FATUR
							FS8->FS8_IDPAI	:= FSI->FSI_MSIDEN
							FS8->FS8_VLROP	:= FSI->FSI_SALDO - aPreFatura[nIndTrb][_PFRECDESP][nIndAux][3]
							FS8->FS8_ALIAS	:= "FSI"
							FS8->FS8_ORIGEM	:= "GAVM009"
							
							FS8->(MsUnlock())

						EndIf

						RecLock("FSI",.F.)
						
						FSI->FSI_IDPFAT := cIdPFat
						// Se tiver retificacao, grava novo valor de saldo
						FSI->FSI_SALDO  := If(!Empty(aPreFatura[nIndTrb][_PFRECDESP][nIndAux][2]),;
														aPreFatura[nIndTrb][_PFRECDESP][nIndAux][3],;
														FSI->FSI_SALDO)
						FSI->(MsUnlock())
						
						// Adiciona codigo do grupo de despesas, para verificaçao de faturamento total
						
						If aScan(aCodFTI,FSI->FSI_REFER) == 0
							
							aAdd(aCodFTI,FSI->FSI_REFER)
							
						EndIf

					Next nIndAux

				EndIf
				
				If "1"$aSplitPF[nIndSplit] // Eventos Contratuais (Junto com Honorários)
					
					For nIndAux := 1 to Len(aPreFatura[nIndTrb][_PFRECEVCO])
						
						FSR->(DbGoto(aPreFatura[nIndTrb][_PFRECEVCO][nIndAux]))
						RecLock("FSR",.F.)
						
						FSR->FSR_IDPFAT := cIdPFat
						
						FSR->(MsUnlock())
						
					Next nIndAux
					
				EndIf
				
				If '1'$aSplitPF[nIndSplit] // Honorários

					// Atualiza FS4
					aEval(aPreFatura[nIndTrb][_PFRECSFS4], ;
							{ | _aRecs |;
								FS4->(DbGoTo(_aRecs[_FS4RECNO])),;
								FS4->(RecLock("FS4",.F.)),;
								FS4->FS4_VLRFAT += _aRecs[_FS4VLRCFI],;
								FS4->FS4_HORFAT += _aRecs[_FS4HORCFI],;
								FS4->FS4_DTPFAT := _aRecs[_FS4DATFAT],;
								FS4->FS4_NUMPFA := cNumPFat,;
								FS4->(MsUnlock()) } )
								
				EndIf

			Next nIndSplit
			
		End Transaction
		
		// Libera Locks de ID
		aEval(aIDPFat,{ | _cID | UnlockByName("FSPID"+_cID,.T.,.T.) } )
		
	EndIf
	
Next nIndTrb

// Libera Locks de Numeracao
aEval(aNumPFat,{ | _cNum | UnlockByName("FSPNR"+_cNum,.T.,.T.) } )

// Geração de Etapas de Pré-Faturas
If mv_par07 == 1 .and. Len(aNumPFat) > 0
	 // Primeiro e último números das pre-faturas geradas e se gera ou não para sem valor financeiro	
	GAVM013(aNumPFat[1], aTail(aNumPFat),mv_par08==1)
	
EndIf

// Atualiza grupos de despesas que estejam completamente faturados
For nIndAux := 1 to Len(aCodFTI)
	
	FTI->(DbSeek(xFilial("FTI")+aCodFTI[nIndAux]))
	FTI->(RecLock("FTI",.F.))
	FTI->FTI_STATUS := GAVStGrDes(aCodFTI[nIndAux])
	FTI->(MsUnlock())
	
Next nIndAux

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM009TApo    ³Autor ³  Alexandre B. Silva  ³Data³ 24/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Totaliza valores apontadas para  a rotina de cond.  financ.³±±
±±³          ³ 'Por Faixa'                                               .³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GVM009TApo(cContrato, dDtIni, dDtFim, cMoedaPF,cEntidade,cCodEnt,aAssuntAux)

Local aRet	 := {0.00, 0.00}
Local cSpaceId	:= Space(TamSX3("FSL_IDPFAT")[1])
Local nValUnit	:= 0.00 // Valor unitario na moeda da pre-fatura

Local cChaveIni		:= ""
Local cChaveFim		:= ""

DEFAULT aAssuntAux	:= {}
DEFAULT cEntidade 	:= ""
DEFAULT cCodEnt		:= ""

If Empty(cEntidade)  // Junção de contratos ou contrato
	
	cChaveIni	:= cSpaceID+cContrato+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+cContrato+Dtos(dDtFim)
	FSL->(DbOrderNickName("FSL_IDCONT"))
	
ElseIf cEntidade == _EJUNASSUN // Junção de Assuntos
	
	FS7->(DbOrderNickName("FS7_CODIGO"))
	
	FS7->(DbSeek(xFilial("FS7")+cCodEnt))
	
	FS7->( DbEval( { || aAdd(aAssuntAux,FS7->FS7_ASSUNT) },Nil,;
	{ || FS7->FS7_FILIAL + FS7->FS7_CODIGO == xFilial("FS7")+cCodEnt }, Nil, Nil , .T. ) )
	
	aAssuntAux := Asort(aAssuntAux)

	cChaveIni	:= cSpaceID+aAssuntAux[1]+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+aTail(aAssuntAux)+Dtos(dDtFim)
	
	FSL->(DbOrderNickName("FSL_IDASSU"))
	
Else // Assunto
	
	cChaveIni	:= cSpaceID+cCodEnt+Dtos(dDtIni)
	cChaveFim	:= cSpaceID+cCodEnt+Dtos(dDtFim)
	
	FSL->(DbOrderNickName("FSL_IDASSU"))
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre apontamentos de honorários³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSL->(DbSeek(xFilial("FSL")+cChaveIni,.T.)) // Flag de pre-fatura
	
If !FSL->(Eof())

	While !FSL->(Eof()) .and. FSL->FSL_FILIAL == xFilial("FSL") .and. ;
		FSL->FSL_IDPFAT + If(Empty(cEntidade),FSL->FSL_CONTRA,FSL->FSL_ASSUNT) + DtoS(FSL->FSL_DATA) <= cChaveFim
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há seleção de assuntos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aAssuntAux) > 0 .and. aScan(aAssuntAux, { | _Ass | _Ass == FSL->FSL_ASSUNT } ) == 0
		
			FSL->(DbSkip())
			Loop
			
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data está de acordo com a seleção³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(FSL->FSL_DATA >= dDtIni .and. FSL->FSL_DATA <= dDtFim)
		
			FSL->(DbSkip())
			Loop
			
		EndIf
		
      // Verifica o contrato do apontamento (validacao para transferencia)
		
		If FSL->FSL_CONTRA != cContrato
		
			FSL->(DbSkip())
			Loop
			
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica criterio de retificacao para verificar se é faturavel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !GVM009LibF("FSL", nTipoHon )
			
			FSL->(DbSkip())
			Loop
			
		EndIf
		
		// Calcula valor unitario
		nValUnit := If(FSL->FSL_MOEDA != cMoedaPF,;
								xMoeda(FSL->FSL_VLRUNI,Val(FSL->FSL_MOEDA),Val(cMoedaPF),dDataBase),;
								FSL->FSL_VLRUNI)

		aRet[1] += FSL->FSL_SALDO * nValUnit  // Acumula valores
		aRet[2] += FSL->FSL_SALDO
		
		FSL->(DbSkip())
		
	EndDo
	
EndIf

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM009TotAs   ³Autor ³  Alexandre B. Silva  ³Data³ 26/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Totaliza qtde. de assuntos para a rotina de condicao financ.³±±
±±³          ³'Por Faixa'                                                .³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GVM009TotAs(cContrato,dDtIniPer,dDtFimPer,aRecFSB)

Local nTotal := 0.00
Local cStatus	:= GetNewPar("MV_GAVSTAS","") // Status de assuntos que deverão ser ignorados
Local lAbrange	:= GetNewPar("MV_GAVABST",.F.) // Define se os status ignorados serão contados dentro da abrangência
Local lValido	:= .T.

Default cContrato := ""
Default dDtFimPer	:= dDataBase
Default aRecFSB	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz o tratamento de assuntos                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSB->(DbOrderNickName("FSB_CONTRA")) // Contrato
FSB->(DbSeek(xFilial("FSB")+cContrato))

FTB->(DbOrderNickName("FTB_ASSUNT"))

While !FSB->(Eof()) .and. FSB->FSB_FILIAL == xFilial("FSB") .and. FSB->FSB_CONTRA == cContrato

	lValido	:= .T.
	
	If FSB->FSB_DTABER > dDtFimPer
	
		lValido	:= .F.
		
	Else
	
		FTB->(DbSeek(xFilial("FTB")+FSB->FSB_CONTRA+FSB->FSB_CODIGO+DtoS(dDtIniPer),.T.)) // Faz pesquisa no arquivo de status, com softseek
		
		If FTB->(Eof()) .or. FTB->FTB_CONTRA+FTB->FTB_ASSUNT != FSB->FSB_CONTRA+FSB->FSB_CODIGO // Final de arquivo ou outro assunto
		
			lValido	:= !FSB->FSB_STATUS$cStatus // Verifica se está no parâmetro de status excluiídos
						
		ElseIf FTB->FTB_DTSTAT > dDtFimPer // Assunto possui alterações de status posteriores ao fim do período
		
			lValido	:= !FTB->FTB_STANTE$cStatus		
		
		Else // Assunto possui alterações de status anteriores ao fim do período

			// Percorre tabela de status do assunto, enquanto estiver dentro do período de vigência		
			While !FTB->(Eof()) .and. FTB->FTB_FILIAL + FTB->FTB_CONTRA + FTB->FTB_ASSUNT + DtoS(FTB->FTB_DTSTAT) <= ;
												xFilial("FTB") + FSB->FSB_CONTRA + FSB->FSB_CODIGO + DtoS(dDtFimPer)
												
				lValido	:= !FTB->FTB_STNOVO$cStatus

				If !lValido // Não validou, status excluído
				
					lValido	:= If(lAbrange,!lValido,lValido) // Se conta na abrangência, inverte o valor para entrar no cálculo
					
				EndIf

				FTB->(DbSkip())
				
			EndDo
					
		EndIf
	
	EndIf

	If lValido

		nTotal++   // Acumula valores
		
		aAdd(aRecFSB,FSB->(Recno()))
	
	EndIf
	
	FSB->(DbSkip())
	
EndDo

Return nTotal

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009LibF   ³Autor ³  Alexandre B. Silva  ³Data³ 23/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o apontamento está liberado para faturamento   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GVM009LibF(cAlias,nTipoH,lAdianta)

Local lRet		:= .T.
Local lLibSemCP	:= GetNewPar("MV_GAVLBCP","2") == "1" // Verifica se libera despesas sem baixa no contas a pagar
Local lGVM009AP	:= ExistBlock("GVM009AP") // Bloco para liberação de apontamentos
Local lRetPE	:= .T.

DEFAULT lAdianta := .F. // Se permite eventos de adiantamento

// Verifica o tipo de apontamentos a serem gerados para selecionar ou  nao
If (nTipoH == 1 .And. cAlias == "FSI") .Or.;  // Selecionou honorarios e é despesas
	(nTipoH == 2 .And. cAlias != "FSI") // Selecionou despesas e é honorário ou evento

	lRet := .F.
	
EndIf

If lRet

	If cAlias == "FSI" // Despesas
		
		FTI->(DbOrderNickName("FTI_CODIGO"))
		FTI->(DbSeek(xFilial("FTI")+FSI->FSI_REFER)) // Busca o grupo de despesas

		If (lRet := FTI->FTI_STATUS $ "3|4") .And. ;// Verifica se o grupo está liberado para faturamento ou parcialmente faturado
			!lLibSemCP // Se nao liberar despesas sem baixa, verifica status do Contas a Pagar
		
			FTJ->(DbOrderNickName("FTJ_CODIGO"))
			
			FTJ->(DbSeek(xFilial("FTJ")+FSI->FSI_CODDOC))
			
			lRet := FTJ->FTJ_STATCP == "4" // Verifica se a despesa já tem baixa no Contas a Pagar
		
		EndIf
		
	ElseIf cAlias == "FSR" .And. !lAdianta // Eventos
	
		lRet := (FSR->FSR_ANTREC == "2" .And. FSR->FSR_TPAPON == '1') // Verifica se o tipo de evento é de antecipação de recebimento
	
	EndIf
	
	// Verifica ponto de entrada de liberação de apontamento
	If lRet .And. lGVM009AP .And. ;
		ValType(lRetPE := ExecBlock("GVM009AP",.F.,.F.,{cAlias,(cAlias)->(Recno())})) == "L"
		
		lRet := lRetPE
			
	EndIf
	
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009Reti   ³Autor ³  Alexandre B. Silva  ³Data³ 12/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz retificacao dos apontamentos de honorarios             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM009Reti(cAlias,aRecnos,nPerc,cCodRet,nQuant)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parâmetros 	:  
cAlias	-> Alias da tabela a ser retificada
aRecnos 	-> array com os recnos,cod.de retificacao e saldo da tabela  a serem retificados
nPerc		-> Percentual a ser COBRADO (não cortado) dos apontamentos
cCondFi 	-> Condição Financeira a ser transformada em crit. de retificação
nQuant	-> Quantidade total (passado por referencia, utilizado para limite por vigencia)
nSaldo	-> Saldo limite para apontamentos (utilizado para limite - período e vigencia)
cMoedaPF -> Moeda da pre-fatura
Retorno		: nVlrTot 	-> Valor Total dos Apontamentos
*/
Static Function GVM009Reti(cAlias,aRecnos,nPerc,cCondFi,nQuant, nSaldo,cMoedaPF)

Local nVlrTot	:= 0.00
Local nLoop 	:= 0
Local nLenRec	:= 0 
Local cCriRet	:= ""
Local nDifCalc	:= 0.00
Local nValOri 	:= 0.00
Local nValNovo	:= 0.00
Local nValUnit	:= 0.00 // Variavel auxiliar para calculo em outra moeda, se necessario

DEFAULT aRecnos 	:= {}
DEFAULT nPerc	 	:= 1
DEFAULT cCondFi 	:= "00"
DEFAULT nQuant		:= 0.00
DEFAULT nSaldo		:= 0.00

nLenRec	:= Len(aRecnos)

cCriRet := StrZero(Val(cCondFi),3)

If nPerc != 1 // Há retificações

	For nLoop := 1 to nLenRec
		
		If aRecnos[nLoop][_REAPPRIM] != '1' // Nao trata apontamentos primarios

			(cAlias)->(DbGoTo(aRecnos[nLoop][_RERECNO]))
								
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Altera saldo de horas do apontamento original³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			nValOri	:= (cAlias)->&(cAlias+"_SALDO")
				
			nValNovo := nDifCalc + (nValOri * nPerc) // Guarda diferença anterior no novo valor
			nDifCalc := 0.00     // Zera diferença para novo cálculo
			nValNovo := NoRound(nValNovo,2,@nDifCalc,7) // Calcula novo valor, somando a diferença anterior
			
			// Calcula valor unitario
			nValUnit := If( (cAlias)->&(cAlias+'_MOEDA') != cMoedaPF,;
									xMoeda((cAlias)->&(cAlias+'_VLRUNI'),Val((cAlias)->&(cAlias+'_MOEDA')),;
												Val(cMoedaPF),dDataBase),;
									(cAlias)->&(cAlias+'_VLRUNI'))
	
			If nLoop == nLenrec // último elemento sendo calculado, faz ajuste final
			
				If cCondFi == "03" .and. nSaldo != 0.00  // Limite
	
					If FS4->FS4_TPFAIX == "1" // Limite por valor, calcula qtde. de horas
					
						nValNovo := (nSaldo - nVlrTot) / nValUnit
										
					Else
					
						nValNovo := nSaldo - nQuant
					
					EndIf
					
					If nValNovo < 0.00
					
						nValNovo := 0.00
						
					EndIf
				
				ElseIf cCondFi $ "07|08" // Tabelas de valor/hora
				
					nValNovo := If(nSaldo>nVlrTot,(nSaldo - nVlrTot) / nValUnit,0.00)
	
				EndIf
			
			EndIf
					
			// Armazena criterio e valor de retificacao no array com os recnos do apontamento
			aRecnos[nLoop][_RERETAUT] := cCriRet
			aRecnos[nLoop][_REVLRAUT] := nValOri - nValNovo
			
			nVlrTot += nValNovo * nValUnit
			
			nQuant += nValNovo
		
		EndIf

	Next nLoop
	
Else // Não há retificações, apenas acumular valor e horas
     
	aEval(aRecnos, { |_aRec | ;
			(cAlias)->(DbGoTo(_aRec[_RERECNO])), ;
			nValUnit := If((cAlias)->&(cAlias+'_MOEDA') != cMoedaPF,; 
									xMoeda((cAlias)->&(cAlias+'_VLRUNI'),Val((cAlias)->&(cAlias+'_MOEDA')),;
												Val(cMoedaPF),dDataBase),;
									(cAlias)->&(cAlias+'_VLRUNI')),;
			nVlrTot += If(cCondFi != "02",;
								If(Empty(_aRec[_RERETAUT]),(cAlias)->&(cAlias+"_SALDO") * nValUnit,0.00),;
								If(_aRec[_RERETAUT]!="016",;
									(cAlias)->&(cAlias+"_SALDO") * nValUnit,;
									((cAlias)->&(cAlias+"_SALDO")-_aRec[_REVLRAUT][2]) * nValUnit)), ;
			nQuant += If(cCondFi != "02",;
								If(Empty(_aRec[_RERETAUT]),(cAlias)->&(cAlias+"_SALDO"),0.00),;
								If(_aRec[_RERETAUT]!="016",;
									(cAlias)->&(cAlias+"_SALDO"),;
									(cAlias)->&(cAlias+"_SALDO")-_aRec[_REVLRAUT][2] ))     } )

EndIf

If nLenRec > 0 .And. !Empty(aRecnos[1][_RERETDSC]) // Verifica se tem desconto contratual (todos os elementos contem o codigo de retificacao

	// Retificacao por desconto contratual
	For nLoop := 1 to nLenRec
	
		If aRecnos[nLoop][_REAPPRIM] != '1' // Nao trata apontamentos primarios

			(cAlias)->(DbGoTo(aRecnos[nLoop][_RERECNO]))

			If aRecnos[nLoop][_RERETAUT] != "016"  // Nao e adiamento
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Altera saldo de horas do apontamento original³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				nValOri	:= (cAlias)->&(cAlias+"_SALDO") - aRecnos[nLoop][_REVLRAUT]
					
				nValNovo := nValOri - (nValOri * aRecnos[nLoop][_REVLRDSC] / 100) // Calcula valor do desconto
				
				aRecnos[nLoop][_REVLRDSC] := nValOri - nValNovo // Altera percentual por valor
						
				// Calcula valor unitario
				nValUnit := If((cAlias)->&(cAlias+'_MOEDA') != cMoedaPF,;
										xMoeda((cAlias)->&(cAlias+'_VLRUNI'),Val((cAlias)->&(cAlias+'_MOEDA')),;
													Val(cMoedaPF),dDataBase),;
										(cAlias)->&(cAlias+'_VLRUNI'))
	
				// Debita do valor e quantidade totais
				nVlrTot -= aRecnos[nLoop][_REVLRDSC] * nValUnit
				nQuant -= aRecnos[nLoop][_REVLRDSC]              
				
			// Nao e adiamento Total (Condicao 02 possui parcial)				
			ElseIf cCondFi == "02" .And. aRecnos[nLoop][_RERETAUT] == "016" .And. aRecnos[nLoop][_REVLRAUT][2] != (cAlias)->&(cAlias+"_SALDO") 

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Altera saldo de horas do apontamento original³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				nValOri	:= (cAlias)->&(cAlias+"_SALDO") - aRecnos[nLoop][_REVLRAUT][2]
					
				nValNovo := nValOri - (nValOri * aRecnos[nLoop][_REVLRDSC] / 100) // Calcula valor do desconto
				
				aRecnos[nLoop][_REVLRDSC] := nValOri - nValNovo // Altera percentual por valor
						
				// Calcula valor unitario
				nValUnit := If((cAlias)->&(cAlias+'_MOEDA') != cMoedaPF,;
										xMoeda((cAlias)->&(cAlias+'_VLRUNI'),Val((cAlias)->&(cAlias+'_MOEDA')),;
													Val(cMoedaPF),dDataBase),;
										(cAlias)->&(cAlias+'_VLRUNI'))
	
				// Debita do valor e quantidade totais
				nVlrTot -= aRecnos[nLoop][_REVLRDSC] * nValUnit
				nQuant -= aRecnos[nLoop][_REVLRDSC]              

			Else
			
				aRecnos[nLoop][_REVLRDSC] := 0.00
				
			EndIf
			
		EndIf
	
	Next nLoop

EndIf

Return nVlrTot

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009Adi    ³Autor ³  Alexandre B. Silva  ³Data³ 27/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz adiamento dos apontamentos de honorarios               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM009Adi(nRecno)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM009Adi(nRecno,dDtFim,cIdPFat,nSaldoAdi,cCodReti,nValReti)

Local cIdPai	:= ""
Local aArea		:= BMKArea("FSL,FS8,FSK")
// Bloco de atualização dos campos no apontamento Adiado - Saldo adiado: Sem pre-fatura
Local bBlocoGrv	:= { || 	FSL->FSL_SALDO		:= If(!Empty(nSaldoAdi),nSaldoAdi,FSL->FSL_SALDO),; 
									FSL->FSL_HRCENT	:= If(!Empty(nSaldoAdi),nSaldoAdi,FSL->FSL_SALDO),; // Horas centesimais (FSL)
									FSL->FSL_IDPAI	 	:=	cIdPai, ; // Id. do apontamento original
									FSL->FSL_STATUS 	:= "3", ;   // 3 == Adiado
									FSL->FSL_DATA		:= dDtFim + 1,; // Data de adiamento
									FSL->FSL_APPRIM	:= "2" } 

// Bloco de atualização dos campos no apontamento filho - Saldo em Pre-fatura
Local bBlocoGrvPf	:= { || 	FSL->FSL_IDPFAT 	:= cIdPFat,;
									FSL->FSL_SALDO		:= FSL->FSL_SALDO - nSaldoAdi - nValReti,; 
									FSL->FSL_HRCENT	:= FSL->FSL_HRCENT - nSaldoAdi - nValReti,; // Horas centesimais (FSL)
									FSL->FSL_IDPAI	 	:=	cIdPai, ; // Id. do apontamento original
									FSL->FSL_STATUS 	:= "3", ;   // 3 == Adiado
									FSL->FSL_APPRIM	:= "2" } 

Local lBckInclui := INCLUI									
Local lGVM09Adi	:= ExistBlock("GVM09ADI") // Ponto de entrada para adiamento

Default nSaldoAdi := 0
Default cCodReti  := ""
Default nValReti  := 0

// Variável private para efeito de gravação de campos memos virtuais									
Private aMemosGAV := {{"FSL_CODRAT","FSL_NARRAT","FTZ"},{"FSL_CODRLI","FSL_NARRLI","FTZ"}}

FSL->(DbGoTo(nRecno)) // Posiciona FSL

cIdPai	:= FSL->FSL_MSIDEN // Guarda Id do registro pai

INCLUI := .F. // para regtomemory

RegToMemory("FSL") // Carrega o registro em memória

INCLUI := lBckInclui // Restaura INCLUI

M->FSL_NARRAT += If(lGVM09ADI,ExecBlock("GVM09ADI",.F.,.F.,{"FSL",100.00}),"")

GavGrvEnc("FSL",3,bBlocoGrv) // Chama a função de gravação para o registro filho

FSL->(DbGoTo(nRecno)) // Posiciona FSL
//-- Se for adiamento parcial, gera o saldo na Pre-Fatura
If !Empty(nSaldoAdi) .And. nSaldoAdi < FSL->FSL_SALDO 
	
	cIdPai	:= FSL->FSL_MSIDEN // Guarda Id do registro pai
	
	INCLUI := .F. // para regtomemory
	
	RegToMemory("FSL") // Carrega o registro em memória
	
	INCLUI := lBckInclui // Restaura INCLUI
	
	M->FSL_NARRAT += If(lGVM09ADI,ExecBlock("GVM09ADI",.F.,.F.,{"FSL",100.00}),"")
	
	GavGrvEnc("FSL",3,bBlocoGrvPf) // Chama a função de gravação para o registro filho
	
	// Se tiver desconto contratual, gera registro no FS8
	If !Empty(cCodReti)  // Nao pode ser adiamento

		// Seleciona indice para codigos de retificacao
		FSK->(DbOrderNickName("FSK_CODIGO"))
		If FSK->(DbSeek(xFilial("FSK")+cCodReti))
			RecLock("FS8",.T.)
			FS8->FS8_FILIAL	:= xFilial("FS8")
			FS8->FS8_DATA	:= dDataBase
			FS8->FS8_CODCRI	:= FSK->FSK_CODIGO
			FS8->FS8_FATUR	:= FSK->FSK_FATUR
			FS8->FS8_IDPAI	:= FSL->FSL_MSIDEN
			FS8->FS8_VLROP	:= nValReti
			FS8->FS8_ALIAS	:= "FSL"
			FS8->FS8_ORIGEM	:= "GAVM009"
			
			FS8->(MsUnlock())
		Else
			Final("Problema ao localizar código de retificação "+cCodReti)
			DisarmTransaction()
			Break
		EndIf		
	EndIf

	FSL->(DbGoTo(nRecno)) // Reposiciona FSL
EndIf

// Gera registro de retificação (adiamento)
FS8->(RecLock("FS8",.T.)) 

FS8->FS8_FILIAL := xFilial("FS8")
FS8->FS8_DATA	:= dDataBase
FS8->FS8_CODCRI	:= "016" // Adiamento
FS8->FS8_FATUR	:= "3"
FS8->FS8_IDPAI	:= cIdPai
FS8->FS8_VLROP	:= FSL->FSL_SALDO
FS8->FS8_ALIAS	:= "FSL"
FS8->FS8_ORIGEM	:= "GAVM009"

FS8->(MsUnlock())
FS8->(FkCommit())

// Atualiza apontamento pai
FSL->(RecLock("FSL",.F.))

FSL->FSL_SALDO  := 0
FSL->FSL_IDPFAT := cIdPFat
FSL->FSL_APPRIM := "1"

FSL->(MsUnlock())

// Restaura áreas
BMKArea(aArea)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009DatF   ³Autor ³  Alexandre B. Silva  ³Data³ 29/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz calculo da data final do periodo de apuração da pre-ft.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM009DatF(dDataIniPF,cDiaCorte,nPerFat)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM009DatF(dDataIniPF,cDiaCorte,nPerFat)

Local nReduz	:= 0

Local nDiaFim	:= 0
Local nMesFim	:= 0
Local nAnoFim	:= 0
Local dDataFim	:= CtoD("  /  /  ")

If nPerFat == 30 // Período Mensal

	If Day(dDataIniPF) < Val(cDiaCorte) // menor que o dia de corte
	
		nReduz := 1 // Redução no número de meses
		
	EndIf             
	
	nMesFim	:= Month(dDataIniPF)+Int(Round(nPerFat/30,0))-nReduz
	
	If nMesFim > 12
	
		nMesFim 	-= 12
		nAnoFim	:= Year(dDataIniPF)+1
		
	Else
	
		nAnoFim	:= Year(dDataIniPF)
		
	EndIf       
	
	If Val(cDiaCorte) < (nDiaFim := Day(LastDay(CtoD('01/'+StrZero(nMesFim,2)+'/'+StrZero(nAnoFim,4)))))
	
		If Val(cDiaCorte) == 1
		
			nDiaFim  := Day(LastDay(dDataIniPF))
			nMesFim	:= Month(dDataIniPF)
			nAnoFim	:= Year(dDataIniPF)
			
		Else

			nDiaFim	:= Val(cDiaCorte) - 1
			
		EndIf
		
	EndIf					
	
	dDataFim	:= CtoD(StrZero(nDiaFim,2) + "/" + StrZero(nMesFim,2) + "/" + StrZero(nAnoFim,4))
	
Else // Período não mensal, não considera dia de corte

	dDataFim := dDataIniPF + nPerFat

EndIf

Return dDataFim

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SemafOk    | Autor ³ Alexandre B. Silva  ³ Data ³19/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica e cria semaforos para geracao simultanea de       ³±±
±±³          ³ pre-faturas                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SemafOk(cArq,aArqTrava)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SemafOk(cArq,aArqTrava)

Local lRet			:= .T.
Local cPathTrava	:= GetPathSemaforo() // path para criacao de arquivos de semaforo
Local cExtTrava	:= ".PFA" // extensao dos arquivos de semaforo
Local nHandle		:= 0 // Variavel temporaria para guardar o handle na tentativa de criacao de arquivos de semaforo

If lRet := (nHandle := FCreate(cPathTrava+cArq+cExtTrava)) >= 0 // Conseguiu criar ou truncar o arquivo

	FClose(nHandle) // Fecha o arquivo
	nHandle := FOpen(cPathTrava+cArq+cExtTrava,FO_READ+FO_EXCLUSIVE) // Abre o arquivo em modo exclusivo
	aAdd(aArqTrava,{nHandle,cPathTrava+cArq+cExtTrava}) // Adiciona handle e nome completo do arquivo no array de semaforos

EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LimpaSemaf | Autor ³ Alexandre B. Silva  ³ Data ³19/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpa semaforos criados para controle de geracao simultanea³±±
±±³          ³ de pre-faturas                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LimpaSemaf(aArqTrava)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LimpaSemaf(aArqTrava)

aEval(aArqTrava, { | _aArq | FClose(_aArq[1]),FErase(_aArq[2]) } ) 

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009NRPF | Autor ³ Alexandre B. Silva  ³ Data ³23/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Traz proximo numero de pre-fatura                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM009NRPF()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM009NRPF

Local cProxNR	:= Replicate("0",TamSX3("FSP_NUMPFA")[1])
Local cQuery	:= ""
Local aArea		:= GetArea()
Local cAliasQry	:= GetNextAlias()

cQuery := "Select Max(FSP_NUMPFA) ULTNUM "
//cQuery += "  From " + RetSqlName("FSP") + " FSP " + " With (NOLOCK) "
cQuery += "  From " + RetSqlName("FSP") + " FSP " //Retirada do With (NOLOCK) e Descomentar a ChangeQuery para rodar em ORACLE
cQuery += " Where FSP.FSP_FILIAL = '" + xFilial("FSP") + "' "
cQuery := ChangeQuery(cQuery)
//cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	                           
EndIf
cAliasQry	:= GetNextAlias()

dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasQry, .F., .T. )

If ValType((cAliasQry)->ULTNUM) == "C" .And. !Empty((cAliasQry)->ULTNUM)

	cProxNR := Soma1((cAliasQry)->ULTNUM,TamSX3("FSP_NUMPFA")[1])

Else // Nao existem registros ainda, vai somar em 000000

	cProxNR := Soma1(cProxNR,TamSX3("FSP_NUMPFA")[1])
	
EndIf
	
(cAliasQry)->(DbCloseArea())

While !LockByName( "FSPNR"+cProxNR,.T.,.T.)  //verifica se esta na memoria, sendo usado
	// busca o proximo numero disponivel 
	cProxNR := Soma1(cProxNR,TamSX3("FSP_NUMPFA")[1])
EndDo

RestArea(aArea)

Return cProxNR


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009IDPF | Autor ³ Alexandre B. Silva  ³ Data ³14/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Traz proximo ID de pre-fatura                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM009IDPF()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM009IDPF

Local cProxID	:= Replicate("0",TamSX3("FSP_IDPFAT")[1])
Local cQuery	:= ""
Local aArea		:= GetArea()
Local cAliasQry	:= GetNextAlias()

cQuery := "Select Max(FSP_IDPFAT) ULTNUM "
//cQuery += "  From " + RetSqlName("FSP") + " FSP " + " With (NOLOCK) "
cQuery += "  From " + RetSqlName("FSP") + " FSP " //Retirada do With (NOLOCK) e Descomentar a ChangeQuery para rodar em ORACLE
cQuery += " Where FSP.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
//cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	                           
EndIf
cAliasQry	:= GetNextAlias()

dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasQry, .F., .T. )

If ValType((cAliasQry)->ULTNUM) == "C" .And. !Empty((cAliasQry)->ULTNUM)

	cProxID := Soma1((cAliasQry)->ULTNUM,TamSX3("FSP_IDPFAT")[1])

Else // Nao existem registros ainda, vai somar em 000000

	cProxID := Soma1(cProxID,TamSX3("FSP_IDPFAT")[1])
	
EndIf
	
(cAliasQry)->(DbCloseArea())

While !LockByName( "FSPID"+cProxId,.T.,.T.)  //verifica se esta na memoria, sendo usado
	// busca o proximo numero disponivel 
	cProxID := Soma1(cProxID,TamSX3("FSP_IDPFAT")[1])
EndDo

RestArea(aArea)

Return cProxID

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VerificaPer| Autor ³ Alexandre B. Silva  ³ Data ³14/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica periodo de faturamento                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VerificaPer                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VerificaPer(cEntidade,cCodigo,dDataIni,nTipoHon)

Local lRet 		:= .T.
Local aArea		:= GetArea()
Local cTipoPF 	:= AllTrim(Str(nTipoHon)) // Pega sempre ambos
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local lQuebra	:= .F. // Condicoes financeiras de quebra, pode reemitir no periodo

DbSelectArea("FTC") // Somente para ter certeza da criacao da tabela

cQuery := "Select Count(*) QUANT "
cQuery += "  From " + RetSqlName("FTC") + " FTC " 
cQuery += " Where FTC.FTC_FILIAL = '" + xFilial("FTC") + "' "
cQuery += "   And FTC.FTC_ENTIDA = '" + cEntidade + "' "
cQuery += "   And FTC.FTC_CODIGO = '" + AllTrim(cCodigo) + "' "
cQuery += "   And FTC.FTC_DATINI = '" + DtoS(dDataIni) + "' "
cQuery += "   And FTC.FTC_TIPOPF In ('" + If(cTipoPF!='3', cTipoPF + "','3') ","1','2','3')")
cQuery += "   And FTC.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0
	(cAliasQry)->(DbCloseArea())
EndIf

DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasQry,.F.,.T.)
TcSetField(cAliasQry,"QUANT","N",12,0)

If cEntidade == _ECONTRATO
	FSC->(DbGoTo(GavContrato(cCodigo,dDataIni)))
	lQuebra := FSC->FSC_CONDFI $ _CNDFIQBR
EndIf

lRet := (lQuebra .or. (cAliasQry)->QUANT == 0)

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef    | Autor ³ Alexandre B. Silva  ³ Data ³14/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu funcional                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef

Local aRotina := 	{ 	{ STR0001, "GVM009Pesq",	0,	1, 0 },;		//"Pesquisar"
						{ STR0002, "GVM009Vis",		0,	2, 0 },;		//"Visualizar"
						{ STR0003, "GVM009Gera",  	0,	3, 0 } }		//"Gerar"
								
Return aRotina

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX1    ³Autor ³  Lucas  			  ³Data³ 05/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta perguntas do SX1                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
/*Static Function AjustaSX1(cPerg)

Local aArea := GetArea()

PutSx1( cPerg, "09","Tipo de Cond. Financeira De?"	,"Tipo de Cond. Financeira De?" 	,"Tipo de Cond. Financeira De?"  	,"mv_ch9","C",TamSx3("FTX_CODIGO")[1]	,0,0,"G","","FTX","","","mv_par09"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( cPerg, "10","Tipo de Cond. Financeira Ate?" ,"Tipo de Cond. Financeira Ate?"	,"Tipo de Cond. Financeira Ate?" 	,"mv_cha","C",TamSx3("FTX_CODIGO")[1]	,0,0,"G","","FTX","","","mv_par10"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( cPerg, "11","Moeda                       ?" ,"Moeda                       ?"	,"Moeda                       ?" 	,"mv_chb","N",1                      	,0,0,"C",""," "  ,"","","mv_par11","Real"," "," "," "," ","Dolar"," "," "," "," ","Euro"," "," "," "," ","Marco Al"," "," "," "," ","Iene"," "," "," "," ","","","")

RestArea(aArea)

Return