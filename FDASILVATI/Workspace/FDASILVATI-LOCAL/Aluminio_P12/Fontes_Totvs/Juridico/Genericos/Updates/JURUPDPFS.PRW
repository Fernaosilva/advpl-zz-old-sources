#include "rwmake.ch"
#include "protheus.ch"
#include "JURUPDPFS.CH"

//Data da ultima atualizacao realizada
//====================================
//#define CMP_LAST_UPDATED "18/07/2014"    //-48-"Contratos Sugeridos"
//#define CMP_LAST_UPDATED "01/08/2014"    //-49-"Ajuste na consulta padrão ACY2"
//#define CMP_LAST_UPDATED "29/07/2014"    //-50-"Ajuste no tamanho dos campos de valores no Lançamento Tabelado"
//#define CMP_LAST_UPDATED "04/08/2014"    //-51-"Ajuste de campos na tabela Fatura Adicional Faturamento (NWD)"
//#define CMP_LAST_UPDATED "06/08/2014"    //-52-"Ajuste em campos da tabela Fixo Faturamento (NWE)"
//#define CMP_LAST_UPDATED "18/08/2014"    //-53-"Pasta Geral no Contrato"
//#define CMP_LAST_UPDATED "07/08/2014"    //-54-"Alteração no título do campo NVV_TPRAT"
//#define CMP_LAST_UPDATED "08/08/2014"    //-55-"Disponível a aba Encaminhamento de Fatura na Operação de Pré-fatura"
//#define CMP_LAST_UPDATED "20/08/2014"    //-56-"Cadastro de Tipos de Honorários"
//#define CMP_LAST_UPDATED "28/08/2014"    //-57-"Ajuste para validação dos valores dos casos da Fatura Adicional (NVW)"
//#define CMP_LAST_UPDATED "09/09/2014"    //-58-"Ajuste da validação do campo Usuário Alt (NUE)."
//#define CMP_LAST_UPDATED "24/09/2014"    //-59-"Ajuste da validação do campo Ano-mês no cadastro de Cotações Mensais."
//#define CMP_LAST_UPDATED "15/10/2014"    //-60-"Alteração do campo Cobrar (NVY_COBRAR) do cadastro de Despesas"
//#define CMP_LAST_UPDATED "20/10/2014"    //-61-"Ajustes de gatilhos da NV0 (Exceção na Tab. Honorários por Participante)."
//#define CMP_LAST_UPDATED "22/10/2014"    //-62-"Alteração na forma de edição (X3_WHEN) do campo 'Situação' do adiantamento(Controles de Adiantamentos)."
//#define CMP_LAST_UPDATED "23/10/2014"    //-63-"Alteração do tamanho dos campos de valores nos contratos da pré fatura (NX8)."
//#define CMP_LAST_UPDATED "04/11/2014"    //-64-"Alteração do tamanho dos campos de valores da pré-fatura, fila de emissão e faturas."
//#define CMP_LAST_UPDATED "21/11/2014"    //-65-"Correção do campo Código Cliente Anterior(NVE)."
//#define CMP_LAST_UPDATED "28/11/2014"    //-66-"Ajuste de validação do campo NUE_COBRAR."
//#define CMP_LAST_UPDATED "23/12/2014"    //-67-"Ajuste de relacionamento da tabela de Histórico de Participante no caso."
//#define CMP_LAST_UPDATED "15/01/2015"    //-68-"Ajuste de lançamentos pendentes em faturas ativas."
//#define CMP_LAST_UPDATED "22/01/2015"    //-69-"Ajuste de grupos de campos."
//#define CMP_LAST_UPDATED "26/01/2015"    //-70-"Criação dos campos 'NWE_VALORB', 'NWE_VALORA', 'NWE_DATAIN' e 'NWE_DATAFI'."
//#define CMP_LAST_UPDATED "02/02/2015"    //-71-"Ajuste de campos e criação de gatilhos."
//#define CMP_LAST_UPDATED "27/02/2015"    //-72-"Ajuste de títulos de campos da NT0."
//#define CMP_LAST_UPDATED "06/03/2015"    //-73-"Ajuste de X3_WHEN de campos da NWF."
//#define CMP_LAST_UPDATED "14/04/2015"    //-74-"Ajuste no X3_WHEN do campo NUO_COD."
//#define CMP_LAST_UPDATED "14/04/2015"    //-75-"Ajuste na consulta padrão da NR1."
//#define CMP_LAST_UPDATED "12/06/2015"    //-76-"Alteração no campo NWF_DCASO de real para virtual."
//#define CMP_LAST_UPDATED "16/06/2015"    //-77-"Ajuste no agupamento de campo das tabelas NR0, NVV e NXE nos campos cliente e loja."
//#define CMP_LAST_UPDATED "17/07/2015"    //-78-"Inclusão de campos e filtros na consulta padrão NT0."
//#define CMP_LAST_UPDATED "27/07/2015"    //-79-"Ajuste do indice de ordem 2 na tabela de pagadores."
//#define CMP_LAST_UPDATED "16/12/2015"    //-80-"Integração Legal Desk."
//#define CMP_LAST_UPDATED "18/01/2015"    //-81-"Ajustes de Sigla e Código do Participante"
//#define CMP_LAST_UPDATED "26/02/2016"    //-82-"Integração Legal Desk - Tela de Revisão de Pré-fatura."
//#define CMP_LAST_UPDATED "04/05/2016"    //-83-"E-billing 1998BI - Internacional"
//#define CMP_LAST_UPDATED "09/06/2016"    //-84-"Ajuste de X3_WHEN dos campos NV4_CMOEH, NV4_CMOED e NV4_FINANC e de X3_RESERV dos campos NW4_PRECNF, NW4_CFATUR, NW4_CESCR e NW4_CWO"
//#define CMP_LAST_UPDATED "13/06/2016"    //-85-"Inclusão de pergunta na carga inicial da Fila de Sincronização"
//#define CMP_LAST_UPDATED "27/06/2016"    //-86-"Ajuste de X3_RELACAO e X3_INIBRW dos campos NT1_DCONTR, NT1_CCLIEN, NT1_CLOJA e NT1_CTPHON"
//#define CMP_LAST_UPDATED "20/07/2016"    //-87-"Operações em lançamentos a partir da integração com o Legal Desk"
//#define CMP_LAST_UPDATED "19/08/2016"    //-88-"Ajuste no X3_VALID do campo NUE_CPART2, retirada a função JurIsRest"
//#define CMP_LAST_UPDATED "13/09/2016"    //-89-"Criação do campo NX0_FATURA"
//#define CMP_LAST_UPDATED "30/09/2016"    //-90-"Criação dos campos para Frase de Serviços"
//#define CMP_LAST_UPDATED "05/10/2016"    //-91-"Criação de campo com o link do Contrato no GED"
//#define CMP_LAST_UPDATED "06/10/2016"    //-92-"Ajuste da validação do campo de codigo de retificação do TimeSheet."
//#define CMP_LAST_UPDATED "30/11/2016"    //-93-"Ajuste de gatilho para limpar o campo descrição de grupo de cliente do lançamento tabelado NV4_DGRUPO."
//#define CMP_LAST_UPDATED "01/12/2016"    //-94-"Ajuste do X2_UNICO e campo NT7_CIDIOM da Tabela NT7 - Titulo do Caso por Idioma."
//#define CMP_LAST_UPDATED "27/12/2016"    //-95-"Ajuste do Gatilho do campo de NWF_CLOJAD - Controle de Adiantamento."
//#define CMP_LAST_UPDATED "03/01/2017"    //-96-"Inclusão do campo NVE_SIGLA5 no grupo de campos 073."
//#define CMP_LAST_UPDATED "03/02/2017"    //-97-"Ajuste dos inicializadores padrão da tela de operação de pré-fatura."
//#define CMP_LAST_UPDATED "02/03/2017"    //-98-"Ajuste do campo NX8_CTPHON de Virtual para Real"
//#define CMP_LAST_UPDATED "10/04/2017"    //-99-"Criação de flag para observação obrigatória (NSC_OBDESC) no Tipo de Retorno (NSC)"
#define CMP_LAST_UPDATED "11/05/2017"      //-100-"Carga inicial dos Contatos (SU5) na fila de sincronização"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURUPDPFS
Rotina padrão do SIGAPFS para atualização dos SXs. Baseada na RHUPDGPE.
Contempla todas as alterações de dicionário a partir de 30/06/2014
quanto a versão 11.8.

@author Cristina Cintra
@since 01/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Main Function JURUPDPFS()

Local cMsg      := ""

Private cTitTop := OemToAnsi(STR0001)	//"Atualização de Dados"

cArqEmp := "SigaMat.Emp"

__cInterNet := Nil

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Deleted On

//--ABERTURA DO SIGAMAT
OpenSm0()
DbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Rotina estah sendo executada via Menu                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( Type( "oMainWnd" ) == "O" )
	cMsg := OemToAnsi(STR0002) + CRLF	//"Esta rotina nao Pode ser Executada a Partir do Menu."
	cMsg += CRLF
	cMsg += OemToAnsi(STR0003)	//"Devera ser executada via IDE ou atraves do SIGAADV."
	MsgInfo( OemToAnsi(cMsg) , OemToAnsi(STR0004) )	//"Atencao !"
	MsgAlert(STR0005) //"Por favor, use a função JURUPDMOD!"
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadListPFS
Carrega a lista de atualizações do SIGAPFS. Baseada na LoadListGpe.

@author Cristina Cintra
@since 01/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function LoadListPFS()

STATIC X3_nU      := REPLICATE(CHAR(128),15)					//X3_USADO - Nao usado - Nao obrigatorio - Nao Browse
STATIC X3_nU_R    := REPLICATE(CHAR(128),2)					//X3_RESERV -Nao usado - Nao obrigatorio - Nao Browse
STATIC X3_iUOB    := REPLICATE(CHAR(128),14)+ CHAR(176)		//X3_USADO - campo parte indice -Usado - Obrigatorio - Browse
STATIC X3_iUOB_R  := CHAR(131)+ CHAR(128)						//X3_RESERV -campo parte indice -Usado - Obrigatorio - Browse
STATIC X3_UOB     := REPLICATE(CHAR(128),14)+ CHAR(160)		//X3_USADO
STATIC X3_UOB_R   := CHAR(251) + CHAR(128)					//X3_RESERV-Usado - Obrigatorio     - Browse
STATIC X3_UnOnB_R := CHAR(254) + CHAR(192)					//X3_RESERV-Usado - Nao Obrigatorio - Nao Browse
STATIC X3_UnOB_R  := CHAR(198) + CHAR(128)					//X3_RESERV-Usado - Nao Obrigatorio - Browse

//           Marca - Opção -  Descricao -       Disponibilizado -   Atualizado
Aadd(aLista, { .F.,  "47", OemToAnsi(STR0006) ,Ctod("16/07/2014"), Ctod("//") }) //"Obrigatoriedade dos campos NVV_DESREL e NVV_DESCRT"
Aadd(aLista, { .F.,  "48", OemToAnsi(STR0007) ,Ctod("18/07/2014"), Ctod("//") }) //"Contratos Sugeridos"
Aadd(aLista, { .F.,  "49", OemToAnsi(STR0008) ,Ctod("01/08/2014"), Ctod("//") }) //"Ajuste na consulta padrão ACY2"
Aadd(aLista, { .F.,  "50", OemToAnsi(STR0009) ,Ctod("29/07/2014"), Ctod("//") }) //"Ajuste no tamanho dos campos de valores no Lançamento Tabelado"
Aadd(aLista, { .F.,  "51", OemToAnsi(STR0010) ,Ctod("04/08/2014"), Ctod("//") }) //"Ajuste de campos na tabela Fatura Adicional Faturamento (NWD)"
Aadd(aLista, { .F.,  "52", OemToAnsi(STR0011) ,Ctod("06/08/2014"), Ctod("//") }) //"Ajuste em campos da tabela Fixo Faturamento (NWE)"
Aadd(aLista, { .F.,  "53", OemToAnsi(STR0012) ,Ctod("18/08/2014"), Ctod("//") }) //"Pasta Geral no Contrato"
Aadd(aLista, { .F.,  "54", OemToAnsi(STR0013) ,Ctod("07/08/2014"), Ctod("//") }) //"Alteração no título do campo NVV_TPRAT"
Aadd(aLista, { .F.,  "55", OemToAnsi(STR0014) ,Ctod("08/08/2014"), Ctod("//") }) //"Disponível a aba Encaminhamento de Fatura na Operação de Pré-fatura"
Aadd(aLista, { .F.,  "56", OemToAnsi(STR0015) ,Ctod("20/08/2014"), Ctod("//") }) //"Cadastro de Tipos de Honorários"
Aadd(aLista, { .F.,  "57", OemToAnsi(STR0016) ,Ctod("28/08/2014"), Ctod("//") }) //"Ajuste para validação dos valores dos casos da Fatura Adicional (NVW)"
Aadd(aLista, { .F.,  "58", OemToAnsi(STR0017) ,Ctod("09/09/2014"), Ctod("//") }) //"Ajuste da validação do campo Usuário Alt (NUE)."
Aadd(aLista, { .F.,  "59", OemToAnsi(STR0018) ,Ctod("24/09/2014"), Ctod("//") }) //"Ajuste da validação do campo Ano-mês no cadastro de Cotações Mensais."
Aadd(aLista, { .F.,  "60", OemToAnsi(STR0019) ,Ctod("15/10/2014"), Ctod("//") }) //"Alteração do campo Cobrar (NVY_COBRAR) do cadastro de Despesas"
Aadd(aLista, { .F.,  "61", OemToAnsi(STR0020) ,Ctod("20/10/2014"), Ctod("//") }) //"Ajustes de gatilhos da NV0 (Exceção na Tab. Honorários por Participante)."
Aadd(aLista, { .F.,  "62", OemToAnsi(STR0021) ,Ctod("22/10/2014"), Ctod("//") }) //"Alteração na forma de edição (X3_WHEN) do campo 'Situação' do adiantamento (NWF_SITUAC) - Controles de Adiantamentos."
Aadd(aLista, { .F.,  "63", OemToAnsi(STR0022) ,Ctod("23/10/2014"), Ctod("//") }) //"Alteração do tamanho dos campos de valores nos contratos da pré fatura (NX8)."
Aadd(aLista, { .F.,  "64", OemToAnsi(STR0023) ,Ctod("04/11/2014"), Ctod("//") }) //"Alteração do tamanho dos campos de valores da pré-fatura, fila de emissão e faturas."
Aadd(aLista, { .F.,  "65", OemToAnsi(STR0024) ,Ctod("21/11/2014"), Ctod("//") }) //"Correção do campo Código Cliente Anterior(NVE)."
Aadd(aLista, { .F.,  "66", OemToAnsi(STR0025) ,Ctod("28/11/2014"), Ctod("//") }) //"Ajuste de validação do campo NUE_COBRAR."
Aadd(aLista, { .F.,  "67", OemToAnsi(STR0026) ,Ctod("23/12/2014"), Ctod("//") }) //"Ajuste de relacionamento da tabela de Histórico de Participante no caso."
Aadd(aLista, { .F.,  "68", OemToAnsi(STR0027) ,Ctod("15/01/2015"), Ctod("//") }) //"Ajuste de lançamentos pendentes em faturas ativas."
Aadd(aLista, { .F.,  "69", OemToAnsi(STR0028) ,Ctod("22/01/2015"), Ctod("//") }) //"Ajuste de grupos de campos."
Aadd(aLista, { .F.,  "70", OemToAnsi(STR0029) ,Ctod("22/01/2015"), Ctod("//") }) //"Criação dos campos 'NWE_VALOR' e 'NWE_DATA'."
Aadd(aLista, { .F.,  "71", OemToAnsi(STR0030) ,Ctod("03/02/2015"), Ctod("//") }) //"Ajuste de campos e criação de gatilhos."
Aadd(aLista, { .F.,  "72", OemToAnsi(STR0031) ,Ctod("03/02/2015"), Ctod("//") }) //"Ajuste de títulos de campos da NT0."
Aadd(aLista, { .F.,  "73", OemToAnsi(STR0032) ,Ctod("06/03/2015"), Ctod("//") }) //"Ajuste de X3_WHEN de campos da NWF."
Aadd(aLista, { .F.,  "74", OemToAnsi(STR0033) ,Ctod("14/04/2015"), Ctod("//") }) //"Ajuste no X3_WHEN do campo NUO_COD."
Aadd(aLista, { .F.,  "75", OemToAnsi(STR0034) ,Ctod("16/04/2015"), Ctod("//") }) //"Ajuste na consulta padrão da NR1."
Aadd(aLista, { .F.,  "76", OemToAnsi(STR0035) ,Ctod("12/06/2015"), Ctod("//") }) //"Alteração no campo NWF_DCASO de real para virtual.
Aadd(aLista, { .F.,  "77", OemToAnsi(STR0036) ,Ctod("16/06/2015"), Ctod("//") }) //"Ajuste no agupamento de campo das tabelas NR0, NVV e NXE nos campos cliente e loja."
Aadd(aLista, { .F.,  "78", OemToAnsi(STR0037) ,Ctod("17/07/2015"), Ctod("//") }) //"Inclusão de campo e filtros na consulta padrão NT0."
Aadd(aLista, { .F.,  "79", OemToAnsi(STR0038) ,Ctod("17/07/2015"), Ctod("//") }) //"Ajuste do índice de ordem 2 da tabela de pagadores, adição do campo NXG_CFIXO."
Aadd(aLista, { .F.,  "80", OemToAnsi(STR0039) ,Ctod("16/12/2015"), Ctod("//") }) //"Integração Legal Desk."
Aadd(aLista, { .F.,  "81", OemToAnsi(STR0041) ,Ctod("18/01/2016"), Ctod("//") }) //"Ajustes de Sigla e Código do Participante"
Aadd(aLista, { .F.,  "82", OemToAnsi(STR0040) ,Ctod("26/02/2016"), Ctod("//") }) //"Integração Legal Desk - Tela de Revisão de Pré-fatura."
Aadd(aLista, { .F.,  "83", OemToAnsi(STR0042) ,Ctod("04/05/2016"), Ctod("//") }) //"E-billing 1998BI - Internacional"
Aadd(aLista, { .F.,  "84", OemToAnsi(STR0043) ,Ctod("03/06/2016"), Ctod("//") }) //"Ajuste de X3_WHEN dos campos NV4_CMOEH, NV4_CMOED e NV4_FINANC e de X3_RESERV dos campos NW4_PRECNF, NW4_CFATUR, NW4_CESCR e NW4_CWO"
Aadd(aLista, { .F.,  "85", OemToAnsi(STR0044) ,Ctod("13/06/2016"), Ctod("//") }) //"Inclusão de pergunta na carga inicial da Fila de Sincronização"
Aadd(aLista, { .F.,  "86", OemToAnsi(STR0045) ,Ctod("27/06/2016"), Ctod("//") }) //"Ajuste de X3_RELACAO e X3_INIBRW dos campos NT1_DCONTR, NT1_CCLIEN, NT1_CLOJA e NT1_CTPHON"
Aadd(aLista, { .F.,  "87", OemToAnsi(STR0046) ,Ctod("20/07/2016"), Ctod("//") }) //"Operações em lançamentos a partir da integração com o Legal Desk"
Aadd(aLista, { .F.,  "88", OemToAnsi(STR0047) ,Ctod("19/08/2016"), Ctod("//") }) //"Ajuste no X3_VALID do campo NUE_CPART2, retirada a função JurIsRest"
Aadd(aLista, { .F.,  "89", OemToAnsi(STR0048) ,Ctod("13/09/2016"), Ctod("//") }) //"Criação do campo NX0_FATURA"
Aadd(aLista, { .F.,  "90", OemToAnsi(STR0049) ,Ctod("30/09/2016"), Ctod("//") }) //"Criação dos campos para Frase de Serviços"
//Aadd(aLista, { .F.,  "91", OemToAnsi(STR0050) ,Ctod("05/10/2016"), Ctod("//") }) //"Criação de campo com o link do Contrato no GED"
Aadd(aLista, { .F.,  "92", OemToAnsi(STR0051) ,Ctod("06/10/2016"), Ctod("//") }) //"Ajuste da validação do campo de codigo de retificação do TimeSheet."
Aadd(aLista, { .F.,  "93", OemToAnsi(STR0052) ,Ctod("30/11/2016"), Ctod("//") }) //"Ajuste de gatilho para limpar o campo descrição de grupo de cliente do lançamento tabelado NV4_DGRUPO."
Aadd(aLista, { .F.,  "94", OemToAnsi(STR0053) ,Ctod("02/12/2016"), Ctod("//") }) //"Ajuste do X2_UNICO e campo NT7_CIDIOM da Tabela NT7 - Titulo do Caso por Idioma."
Aadd(aLista, { .F.,  "95", OemToAnsi(STR0054) ,Ctod("27/12/2016"), Ctod("//") }) //"Ajuste do Gatilho do campo de NWF_CLOJAD - Controle de Adiantamento."
Aadd(aLista, { .F.,  "96", OemToAnsi(STR0055) ,Ctod("03/01/2017"), Ctod("//") }) //"Inclusão do campo NVE_SIGLA5 no grupo de campos 073."
Aadd(aLista, { .F.,  "97", OemToAnsi(STR0056) ,Ctod("03/02/2017"), Ctod("//") }) //"Ajuste dos inicializadores padrão da tela de operação de pré-fatura."
Aadd(aLista, { .F.,  "98", OemToAnsi(STR0057) ,Ctod("02/03/2017"), Ctod("//") }) //"Ajuste do campo NX8_CTPHON de Virtual para Real"
Aadd(aLista, { .F.,  "99", OemToAnsi(STR0058) ,Ctod("10/04/2017"), Ctod("//") }) //"Criação de flag para observação obrigatória (NSC_OBDESC) no Tipo de Retorno (NSC)"
Aadd(aLista, { .F., "100", OemToAnsi(STR0059) ,Ctod("11/05/2017"), Ctod("//") }) //"Carga inicial dos Contatos (SU5) na fila de sincronização"

aSort( aLista, , , { | x, y | val(x[2]) < val(y[2]) } )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadUpdPFS
Carrega as atualizações do SIGAPFS. Baseada na LoadUpdGpe.

@Param  cAtu    Id do aLista - Código do update.

@author Cristina Cintra
@since 03/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function LoadUpdPFS( cAtu )
Local nTmpX3Ord := 0
Local nX        := 0

Default cAtu 	:= ""

If cAtu == "47"  //"Obrigatoriedade dos campos NVV_DESREL e NVV_DESCRT"

	//NVV_DESREL
	CMPUpdField( "SX3", 2, "NVV_DESREL", "X3_USADO", X3_UOB	)
	CMPUpdField( "SX3", 2, "NVV_DESREL", "X3_RESERV", Chr(158) + Chr(65) )
	CMPUpdField( "SX3", 2, "NVV_DESREL", "X3_OBRIGAT", "€" )
	//NVV_DESCRT
	CMPUpdField( "SX3", 2, "NVV_DESCRT", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NVV_DESCRT", "X3_RESERV", Chr(158) + Chr(65) )
	CMPUpdField( "SX3", 2, "NVV_DESCRT", "X3_OBRIGAT", "€" )

ElseIf cAtu == "48" //"Contratos Sugeridos"

	CMPUpdField( "SX3", 2, "NW2_CCONSU", "X3_F3", "NT0NW2" )
	CMPUpdField( "SX3", 2, "NW2_CCONSU", "X3_WHEN", 'JA056VLDVC("NW2_CCONSU")' )
	CMPUpdField( "SX3", 2, "NW3_CCONTR", "X3_F3", "NT0" )

	//         {"XB_ALIAS"	,XB_TIPO,XB_SEQ	,XB_COLUNA	,XB_DESCRI"				      ,"XB_DESCSPA"         ,			"XB_DESCENG"      ,	"XB_CONTEM"}
	aAdd(aSXB, {'NT0'     , '1'	   , '01'  , 'DB'    ,	'Contratos do Faturam',	'Contratos de Fact', 'Invoicing Contracts',	'NT0'} )
	aAdd(aSXB, {'NT0'     ,	'2'    , '01' , '01'    ,	'Código'              , 'Codigo'            , 'Code'              ,	''} )
	aAdd(aSXB, {'NT0'     ,	'2'    ,	'02' , '02'    ,	'Descrição'           , 'Descripcion'       ,	'Description'       ,	''} )
	aAdd(aSXB, {'NT0'     ,	'4'    ,	'01' ,	'01'    ,	 'Codigo'             ,	'Codigo'            ,	'Code'            ,	'NT0_COD'} )
	aAdd(aSXB, {'NT0'     ,	'4'    ,	'01' , '02'    , 'Descrição'           ,	'Descripcion'        ,	'Description'       ,	'NT0_NOME'	} )
	aAdd(aSXB, {'NT0'     ,	'4'    ,	'01' ,	'03'    ,	'Cód honor'           ,	'Cod honor'        ,	'Fee code'          ,	'NT0_CTPHON'} )
	aAdd(aSXB, {'NT0'     ,	'4'    ,	'01' ,	'04'    ,	'Desc Honor'          ,	'Desc Honor'       ,	'Fee desc'          , 'POSICIONE("NRA",1,XFILIAL("NRA")+NT0->NT0_CTPHON,"NRA_DESC")'} )
	aAdd(aSXB, {'NT0'     ,	'4'    ,	'02' ,	'05'    ,	'Codigo'              , 'Codigo'           ,	'Code'              , 'NT0_COD'} )
	aAdd(aSXB, {'NT0'     ,	'4'    ,	'02' ,	'06'    ,	'Descrição'           ,	'Descripcion'      ,	'Description'       ,	'NT0_NOME'} )
	aAdd(aSXB, {'NT0'     ,	'4'    , '02',	'07'    , 'Cód honor'            ,	'Cod honor'        , 'Fee Code'          , 'NT0_CTPHON'} )
	aAdd(aSXB, {'NT0'     , '4'    , '02', '08'     , 	'Desc Honor'           ,	'Desc Honor'       , 'Fee Des'           , 'POSICIONE("NRA",1,XFILIAL("NRA")+NT0->NT0_CTPHON,"NRA_DESC")'} )
	aAdd(aSXB, {'NT0'     , '5'    , '01', ''       , 	''                     , ''                 , ''                 , 'NT0->NT0_COD'} )

	aAdd(aSXB, {'NT0NW2'  , 	'1'  , '01', 'RE'     , 'Contrato sem Junção'   , 'Contrato sin union', 'Contrct w/out Junctn', 'NT0'} )
	aAdd(aSXB, {'NT0NW2'  , 	'2'  , '01', '01'     , ''                      , ''                  , ''                    , 	"JA056F3NT0('NT0',.T.)"} )
	aAdd(aSXB, {'NT0NW2'  , 	'5'  , '01', ''       , ''                      , ''                  , ''                    ,	'NT0->NT0_COD' } )

ElseIf cAtu == "49" //"Ajuste na consulta padrão ACY2"

	//         {"XB_ALIAS"	,XB_TIPO,XB_SEQ	,XB_COLUNA	,XB_DESCRI"				      ,"XB_DESCSPA"          ,			"XB_DESCENG" ,	"XB_CONTEM"}
	aAdd(aSXB, {'ACY2'    , '1'   , '01'  , 'DB'     , 'GRUPO DE CLIENTES 2', 'GRUPO DE CLIENTES 2', 'CUSTOMER GROUP2', 'ACY'} )
	aAdd(aSXB, {'ACY2'    , '2'   , '01'  , '02'     , 'Descricao'          , 	'Descripcion'       , 'Decription'     , ''} )
	aAdd(aSXB, {'ACY2'    , '2'   , '02'  , '01'     , 'Codigo + Loja'      , 'Codigo + Tienda'    , 'Code + Store'   , ''} )
	aAdd(aSXB, {'ACY2'    , '3'   , '01'  , '01'     , 'Cadastra Novo'      , 'Incluye Nuevo'      , 	'Add New'       , '01'} )
	aAdd(aSXB, {'ACY2'    , '4'   , '01'  , '01'     , 'Descricao'          , 	'Descripcion'       , 'Description'    , 'ACY_DESCRI'} )
	aAdd(aSXB, {'ACY2'    , '4'   , '01'  , '02'     , 'Grupo'              , 'Grupo'              , 'Group'          , 'ACY_GRPVEN'} )
	aAdd(aSXB, {'ACY2'    , '4'   , '02'  , '03'     , 'Descricao'          , 	'Descripcion'       , 'Description'    , 'ACY_DESCRI'} )
	aAdd(aSXB, {'ACY2'    , '4'   , '02'  , '04'     , 'Grupo'              , 'Grupo'              , 'Group'          , 	'ACY_GRPVEN'} )
	aAdd(aSXB, {'ACY2'    , '5'   , '01'  , ''       , ''                   , ''                   , 	''               , 'ACY->ACY_GRPVEN'} )

ElseIf cAtu == "50" //"Ajuste no tamanho dos campos de valores no Lançamento Tabelado"

	CMPUpdField( "SX3", 2, "NV4_VLHFAT", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NV4_VLHFAT", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NV4_VLHFAT", "X3_PICTURE", '@E 9,999,999,999,999.99' )
	CMPUpdField( "SX3", 2, "NV4_VLHTAB", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NV4_VLHTAB", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NV4_VLHTAB", "X3_PICTURE", '@E 9,999,999,999,999.99' )
	CMPUpdField( "SX3", 2, "NV4_VLDFAT", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NV4_VLDFAT", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NV4_VLDFAT", "X3_PICTURE", '@E 9,999,999,999,999.99' )
	CMPUpdField( "SX3", 2, "NV4_VLDTAB", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NV4_VLDTAB", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NV4_VLDTAB", "X3_PICTURE", '@E 9,999,999,999,999.99' )

ElseIf cAtu == "51" //"Ajuste de campos na tabela Fatura Adicional Faturamento (NWD)"

	CMPUpdField( "SX3", 2, "NWD_CMOE1", "X3_USADO", X3_nU )
	CMPUpdField( "SX3", 2, "NWD_CMOE1", "X3_RESERV", Chr(134) + Chr(65) )
	CMPUpdField( "SX3", 2, "NWD_DMOE1", "X3_USADO", X3_nU )
	CMPUpdField( "SX3", 2, "NWD_DMOE1", "X3_RESERV", Chr(134) + Chr(65) )
	CMPUpdField( "SX3", 2, "NWD_DTFIMD", "X3_VALID", "" )
	CMPUpdField( "SX3", 2, "NWD_DTFIMD", "X3_RELACAO", "IF(!INCLUI,JANWDDESCS(),'')" )
	CMPUpdField( "SX3", 2, "NWD_DTFIMD", "X3_RESERV", Chr(134) + Chr(65) )
	CMPUpdField( "SX3", 2, "NWD_CMOE2", "X3_USADO", X3_nU )
	CMPUpdField( "SX3", 2, "NWD_CMOE2", "X3_RESERV", Chr(134) + Chr(65) )
	CMPUpdField( "SX3", 2, "NWD_DMOE2", "X3_USADO", X3_nU)
	CMPUpdField( "SX3", 2, "NWD_DMOE2", "X3_RESERV", Chr(134) + Chr(65) )
	CMPUpdField( "SX3", 2, "NWD_VALORT", "X3_USADO", X3_nU )
	CMPUpdField( "SX3", 2, "NWD_VALORT", "X3_RESERV", Chr(134) + Chr(65) )

ElseIf cAtu == "52" //"Ajuste em campos da tabela Fixo Faturamento (NWE)"

	CMPUpdField( "SX3", 2, "NWE_VALORB", "X3_CONTEXT", 'R' )
	CMPUpdField( "SX3", 2, "NWE_VALORB", "X3_RELACAO", '' )
	CMPUpdField( "SX3", 2, "NWE_VALORB", "X3_INIBRW", '' )
	CMPUpdField( "SX3", 2, "NWE_VALORB", "X3_TIPO", 'N' )
	CMPUpdField( "SX3", 2, "NWE_VALORB", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NWE_VALORB", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NWE_VALORB", "X3_PICTURE", "@E 9,999,999,999,999.99" )
	CMPUpdField( "SX3", 2, "NWE_VALORA", "X3_CONTEXT", 'R' )
	CMPUpdField( "SX3", 2, "NWE_VALORA", "X3_RELACAO", '' )
	CMPUpdField( "SX3", 2, "NWE_VALORA", "X3_INIBRW", '' )
	CMPUpdField( "SX3", 2, "NWE_VALORA", "X3_TIPO", 'N' )
	CMPUpdField( "SX3", 2, "NWE_VALORA", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NWE_VALORA", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NWE_VALORA", "X3_PICTURE", "@E 9,999,999,999,999.99" )
	CMPUpdField( "SX3", 2, "NWE_DATAIN", "X3_CONTEXT", 'R' )
	CMPUpdField( "SX3", 2, "NWE_DATAIN", "X3_RELACAO", '' )
	CMPUpdField( "SX3", 2, "NWE_DATAIN", "X3_INIBRW", '' )
	CMPUpdField( "SX3", 2, "NWE_DATAFI", "X3_CONTEXT", 'R' )
	CMPUpdField( "SX3", 2, "NWE_DATAFI", "X3_RELACAO", '' )
	CMPUpdField( "SX3", 2, "NWE_DATAFI", "X3_INIBRW", '' )

ElseIf cAtu == "53" //"Pasta Geral no Contrato"

	CMPSXField("SX2", "NT0", "X2_SYSOBJ", "JURA096")

	CMPUpdField("SX3", 2, "NT0_FILIAL", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_COD"   , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_NOME"  , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_CGRPCL", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DGRPCL", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_CCLIEN", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_CLOJA" , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DCLIEN", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_SIGLA1", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_CPART1", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DPART1", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_CMOE"  , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DMOE"  , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_CESCR" , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DESCR" , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_CRELAT", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DRELAT", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_CIDIO" , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DIDIO" , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DTINC" , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_USRINC", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_CTPHON", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DTPHON", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DESPES", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_SERTAB", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_ENCH"  , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_ENCD"  , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_ENCT"  , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_CONTR" , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_SIT"   , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_REV"   , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_COPFAT", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DESPAD", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_TPERCD", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DIAEMI", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DISCAS", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_TITFAT", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DTENC" , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DTENC" , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_ATIVO" , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_TPVDIV", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_VALDIV", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_OBS"   , "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_CEXCVL", "X3_FOLDER", '1')
	CMPUpdField("SX3", 2, "NT0_CTIPOF", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DTIPOF", "X3_FOLDER", '4')
	CMPUpdField("SX3", 2, "NT0_DTENC" , "X3_FOLDER", '4')

	aAdd( aSXA,	{"NT0", "4", "Geral", "General", "General", "S"})

	//         {"XB_ALIAS"	,XB_TIPO,XB_SEQ	,XB_COLUNA	,XB_DESCRI"				      ,"XB_DESCSPA"           ,			"XB_DESCENG"      ,	"XB_CONTEM"}
	aAdd(aSXB, {'NT0NVV'  , '1'   , '01'  , 'DB'    , 'Filtra Grp/Clien/Loj', 'Filtra Grp/Clien/Tie', 'Filter GRP/Cust/Stor', 'NT0'})
	aAdd(aSXB, {'NT0NVV'  , '2'   , '01'  , '01'    , 'Código'              , 'Codigo'              , 'Code'                , ''} )
	aAdd(aSXB, {'NT0NVV'  , '2'   , '02'  , '02'    , 'Descrição'           , 'Descripcion'         , 'Description'         , ''} )
	aAdd(aSXB, {'NT0NVV'  , '3'   , '01'  , '01'    , 'Cadastra Novo'       , 'Incluye Nuevo'       , 'Add New'             , '01#JURA096'} )
	aAdd(aSXB, {'NT0NVV'  , '4'   , '01'  , '01'    , 'Código'              , 'Codigo'              , 'Code'                , 'NT0_COD'} )
	aAdd(aSXB, {'NT0NVV'  , '4'   , '01'  , '02'    , 'Nome'                , 'Nombre'              , 'Name'                , 'NT0_NOME'} )
	aAdd(aSXB, {'NT0NVV'  , '4'   , '01'  , '03'    , 'Cód Grp Cli'         , 'Cod Grp Cli'         , 'Cod Grp Cus'         , 'NT0_CGRPCL'} )
	aAdd(aSXB, {'NT0NVV'  , '4'   , '01'  , '04'    , 'Cl Principal'        , 'Cl Principal'        , 'Main Cust'           , 'NT0_CCLIEN'} )
	aAdd(aSXB, {'NT0NVV'  , '4'   , '01'  , '05'    , 'Cód Loja'            , 'Cod Tienda'          , 'Store Code'          , 'NT0_CLOJA'} )
	aAdd(aSXB, {'NT0NVV'  , '4'   , '02'  , '06'    , 'Código'              , 'Codigo'              , 'Code'                , 'NT0_COD'} )
	aAdd(aSXB, {'NT0NVV'  , '4'   , '02'  , '07'    , 'Nome'                , 'Nombre'              , 'Name'                , 'NT0_NOME'} )
	aAdd(aSXB, {'NT0NVV'  , '4'   , '02'  , '08'    , 'Cód Grp Cli'         , 'Cod Grp Cli'         , 'Cust Group Code'     , 'NT0_CGRPCL'} )
	aAdd(aSXB, {'NT0NVV'  , '4'   , '02'  , '09'    , 'Cl Principal'        , 'Cl Principal'        , 'Main Cust'           ,	'NT0_CCLIEN'} )
	aAdd(aSXB, {'NT0NVV'  , '4'   , '02'  , '10'    , 'Cód Loja'            , 'Cod Tienda'          , 'Store Code'          , 'NT0_CLOJA'} )
	aAdd(aSXB, {'NT0NVV'  , '5'   , '01'  , ''      , ''                    , 	''                   , ''                    , 'NT0->NT0_COD'} )
	aAdd(aSXB, {'NT0NVV'  , '6'   , '01'  , ''      , ''                    , ''                    , ''                    , '@#JA033F3NT0()'} )

ElseIf cAtu == "54" //"Alteração no título do campo NVV_TPRAT"

	CMPUpdField("SX3", 2, "NVV_TPRAT", "X3_TITULO", 'Rateio em:')

ElseIf cAtu == "55" //"Disponível a aba Encaminhamento de Fatura na Operação de Pré-fatura"

	//         "ARQ","ORD","CAMPO"    	,"TIPO","TAM"			,"DEC","TITULO"	     	,"TITSPA"        ,"TITENG"        	,"DESCRIC"           		,"DESCSPA"				             	,"DESCENG"            	,"PICTURE"						,"VALID"													,"USADO"	,"RELACAO"			,"F3"		,"NIVEL","RESERV"               ,"CHECK"	,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX",        "CBOXSPA",   "CBOXENG",    "PICTVAR","WHEN","INIBRW","GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
	aAdd(aSX3,{"NVN","05","NVN_CPREFT"	,"C"   ,8	       ,0    ,"Cód Pré-Fat" ,"Cod Fact Pre"  	,"Pre-Inv Code"  	,"Código da Pré-Fatura"	,"Codigo de la factura prev"	,"Pre-Invoicing Code"	,""     							,''          										,X3_UOB	,""           ,""  		, 1     ,Chr(214) + Chr(128)    ,""     	,""       ,""      ,"N"      ,"V"      ,"R"      ,""     ,""       ,""            ,""          ,""		   	,""       ,""    ,""      ,"071"   	,""        ,"S"   ,""       ,""})

	CMPSXField("SX2", "NVN", "X2_UNICO", "NVN_FILIAL+NVN_CJCONT+NVN_CCONTR+NVN_CFATAD+NVN_COD+NVN_CLIPG+NVN_LOJPG+NVN_CPREFT")

	//aSiX     IND  ,ORD,"CHAVE"                                     	, "DESCRICAO"                        			,"DESCSPA"                            		  	,"DESCENG"                        			  		,"PROPRI","F3"		,"NICKNAME","SHOWPESQ
	aAdd(aSiX,{"NVN","7","NVN_FILIAL+NVN_CPREFT+NVN_CLIPG+NVN_LOJPG"	,"Cód Pré-Fat + Clie Pagador + Loja Pagador"	,"Cod Fact Pre + Cli. Pagador + Tda. Pagador"	,"Pre-Inv Code + PayingCustmr + Payer Store"	,"S"     ,"" 	,""     ,"S"})

ElseIf cAtu == "56" //"Cadastro de Tipos de Honorários"

	//        {"X7_CAMPO","X7_SEQUENC"," X7_REGRA"  ,"X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS"	,"X7_ORDEM","X7_CHAVE",	"X7_CONDIC","X7_PROPRI"}
	aAdd(aSX7,{"NV4_CONC", "001"      , 'JA027GAT()',"NV4_DTCONC" , "P"	  , "N"     , ""        ,   0      ,  ""      , ""         ,"S" })

ElseIf cAtu == "57" //"Ajuste para validação dos valores dos casos da Fatura Adicional (NVW)"

	CMPUpdField("SX3", 2, "NVW_VALORH", "X3_VALID", 'J033ValCpo()')
	CMPUpdField("SX3", 2, "NVW_VALORT", "X3_VALID", 'J033ValCpo()')
	CMPUpdField("SX3", 2, "NVW_VALORD", "X3_VALID", 'J033ValCpo()')

ElseIf cAtu == "58" //"Ajuste da validação do campo Usuário Alt (NUE)."

	CMPUpdField("SX3", 2, "NUE_CUSERA", "X3_VALID", 'Vazio() .OR. ExistCpo("RD0", FWFLDGET("NUE_CUSERA"), 1)')

ElseIf cAtu == "59" //"Ajuste da validação do campo Ano-mês no cadastro de Cotações Mensais."

	CMPUpdField("SX3", 2, "NXQ_ANOMES", "X3_VALID", "Vazio().Or.(ExistChav('NXQ',M->NXQ_ANOMES+M->NXQ_CMOEDA).And.JVldAnoMes(M->NXQ_ANOMES))" )
	CMPUpdField("SX3", 2, "NXQ_CMOEDA", "X3_VALID", "Vazio().Or.(ExistChav('NXQ',M->NXQ_ANOMES+M->NXQ_CMOEDA).And.ExistCpo('CTO',M->NXQ_CMOEDA,1))" )

ElseIf cAtu == "60" //"Alteração do campo Cobrar (NVY_COBRAR) do cadastro de Despesas"

	CMPUpdField("SX3", 2, "NVY_COBRAR", "X3_RELACAO", '"1"')

ElseIf cAtu == "61" //"Ajustes de gatilhos da NV0 (Exceção na Tab. Honorários por Participante)."

	//         {"X7_CAMPO","X7_SEQUENC"," X7_REGRA"           ,"X7_CDOMIN"   ,"X7_TIPO","X7_SEEK","X7_ALIAS"	,"X7_ORDEM","X7_CHAVE",	"X7_CONDIC","X7_PROPRI"}
	aAdd(aSX7, {'NV0_CCAT', '002'				, 'J70VLRAJUST("NV0")'	,	'NV0_VALOR3'		,	'P'			 , 'N'			, ''					, 	0				,	''				 ,  ''         ,	'S'				})

ElseIf cAtu == "62" // "Alteração na forma de edição (X3_WHEN) do campo 'Situação' do adiantamento(Controles de Adiantamentos)."

	CMPUpdField( "SX3", 2, "NWF_SITUAC", "X3_WHEN", "J069WHEN('NWF_SITUAC')" )

ElseIf cAtu == "63" //"Alteração do tamanho dos campos de valores nos contratos da pré fatura (NX8)."

	CMPUpdField( "SX3", 2, "NX8_VEXLIM", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX8_VEXLIM", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX8_VEXLIM", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX8_VSLDPX", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX8_VSLDPX", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX8_VSLDPX", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX8_VEXFX", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX8_VEXFX", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX8_VEXFX", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX8_VEXHR", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX8_VEXHR", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX8_VEXHR", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX8_VFXFAT", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX8_VFXFAT", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX8_VFXFAT", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX8_VUTFAT", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX8_VUTFAT", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX8_VUTFAT", "X3_PICTURE", "@E 9,999,999,999,999.99" )

ElseIf cAtu == "64" //"Alteração do tamanho dos campos de valores da pré-fatura, fila de emissão e faturas."

	CMPUpdField( "SX3", 2, "NX0_VLFATH", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX0_VLFATH", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX0_VLFATH", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX0_VLFATD", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX0_VLFATD", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX0_VLFATD", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX0_DESCON", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX0_DESCON", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX0_DESCON", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX0_DESCH",  "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX0_DESCH",  "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX0_DESCH",  "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX0_VDESCT", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX0_VDESCT", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX0_VDESCT", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX0_ACRESH", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX0_ACRESH", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX0_ACRESH", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX0_VTS",    "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX0_VTS",    "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX0_VTS",    "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX0_VTSANT", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX0_VTSANT", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX0_VTSANT", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX0_VLRHFA", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX0_VLRHFA", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX0_VLRHFA", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX0_VLRDFA", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX0_VLRDFA", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX0_VLRDFA", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX8_VEXLIM", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX8_VEXLIM", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX8_VEXLIM", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX8_VSLDPX", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX8_VSLDPX", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX8_VSLDPX", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX8_VEXFX", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX8_VEXFX", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX8_VEXFX", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX8_VEXHR", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX8_VEXHR", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX8_VEXHR", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX8_VFXFAT", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX8_VFXFAT", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX8_VFXFAT", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX8_VUTFAT", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX8_VUTFAT", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX8_VUTFAT", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX5_DESCH",  "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX5_DESCH",  "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX5_DESCH",  "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX5_ACRESH", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX5_ACRESH", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX5_ACRESH", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX5_VLFATH", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX5_VLFATH", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX5_VLFATH", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX5_VLFATD", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX5_VLFATD", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX5_VLFATD", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX5_VLADIA", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX5_VLADIA", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX5_VLADIA", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX1_VEXITO", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX1_VEXITO", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX1_VEXITO", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX1_VEXLIM", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX1_VEXLIM", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX1_VEXLIM", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX1_VEXFX", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX1_VEXFX", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX1_VEXFX", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX1_VEXHR", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX1_VEXHR", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX1_VEXHR", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX1_VFXFAT", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX1_VFXFAT", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX1_VFXFAT", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX1_VUTFAT", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX1_VUTFAT", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX1_VUTFAT", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX1_VSLDPX", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX1_VSLDPX", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX1_VSLDPX", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NX2_UTCLI",  "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX2_UTCLI",  "X3_DECIMAL", 8 )
	CMPUpdField( "SX3", 2, "NX2_UTCLI",  "X3_PICTURE", "@E 9,999,999.99999999" )

	CMPUpdField( "SX3", 2, "NX2_HRCLI",  "X3_TAMANHO", 7 )
	CMPUpdField( "SX3", 2, "NX2_HRCLI",  "X3_DECIMAL", 0 )
	CMPUpdField( "SX3", 2, "NX2_HRCLI",  "X3_PICTURE", "9999:99" )

	CMPUpdField( "SX3", 2, "NX2_HFCLI",  "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX2_HFCLI",  "X3_DECIMAL", 8 )
	CMPUpdField( "SX3", 2, "NX2_HFCLI",  "X3_PICTURE", "@E 9,999,999.99999999" )

	CMPUpdField( "SX3", 2, "NX2_UTLANC", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX2_UTLANC", "X3_DECIMAL", 8 )
	CMPUpdField( "SX3", 2, "NX2_UTLANC", "X3_PICTURE", "@E 9,999,999.99999999"  )

	CMPUpdField( "SX3", 2, "NX2_HRLANC", "X3_TAMANHO", 7 )
	CMPUpdField( "SX3", 2, "NX2_HRLANC", "X3_DECIMAL", 0 )
	CMPUpdField( "SX3", 2, "NX2_HRLANC", "X3_PICTURE", "9999:99" )

	CMPUpdField( "SX3", 2, "NX2_HFLANC", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX2_HFLANC", "X3_DECIMAL", 8 )
	CMPUpdField( "SX3", 2, "NX2_HFLANC", "X3_PICTURE", "@E 9,999,999.99999999"  )

	CMPUpdField( "SX3", 2, "NX2_UTR",    "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX2_UTR",    "X3_DECIMAL", 8 )
	CMPUpdField( "SX3", 2, "NX2_UTR",    "X3_PICTURE", "@E 9,999,999.99999999"  )

	CMPUpdField( "SX3", 2, "NX2_HORAR",  "X3_TAMANHO", 7 )
	CMPUpdField( "SX3", 2, "NX2_HORAR",  "X3_DECIMAL", 0 )
	CMPUpdField( "SX3", 2, "NX2_HORAR",  "X3_PICTURE", "9999:99" )

	CMPUpdField( "SX3", 2, "NX2_TEMPOR", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX2_TEMPOR", "X3_DECIMAL", 8 )
	CMPUpdField( "SX3", 2, "NX2_TEMPOR", "X3_PICTURE", "@E 9,999,999.99999999"  )

	CMPUpdField( "SX3", 2, "NX2_VALOR1", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NX2_VALOR1", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NX2_VALOR1", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXD_UTCLI",  "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXD_UTCLI",  "X3_DECIMAL", 8 )
	CMPUpdField( "SX3", 2, "NXD_UTCLI",  "X3_PICTURE", "@E 9,999,999.99999999" )

	CMPUpdField( "SX3", 2, "NXD_HRCLI",  "X3_TAMANHO", 7 )
	CMPUpdField( "SX3", 2, "NXD_HRCLI",  "X3_DECIMAL", 0 )
	CMPUpdField( "SX3", 2, "NXD_HRCLI",  "X3_PICTURE", "9999:99" )

	CMPUpdField( "SX3", 2, "NXD_HFCLI", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXD_HFCLI", "X3_DECIMAL", 8 )
	CMPUpdField( "SX3", 2, "NXD_HFCLI", "X3_PICTURE", "@E 9,999,999.99999999" )

	CMPUpdField( "SX3", 2, "NXD_HFLANC", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXD_HFLANC", "X3_DECIMAL", 8 )
	CMPUpdField( "SX3", 2, "NXD_HFLANC", "X3_PICTURE", "@E 9,999,999.99999999" )

	CMPUpdField( "SX3", 2, "NXD_HRLANC", "X3_TAMANHO", 7 )
	CMPUpdField( "SX3", 2, "NXD_HRLANC", "X3_DECIMAL", 0 )
	CMPUpdField( "SX3", 2, "NXD_HRLANC", "X3_PICTURE", "9999:99" )

	CMPUpdField( "SX3", 2, "NXD_UTLANC", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXD_UTLANC", "X3_DECIMAL", 8 )
	CMPUpdField( "SX3", 2, "NXD_UTLANC", "X3_PICTURE", "@E 9,999,999.99999999" )

	CMPUpdField( "SX3", 2, "NXD_UTREV",  "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXD_UTREV",  "X3_DECIMAL", 8 )
	CMPUpdField( "SX3", 2, "NXD_UTREV",  "X3_PICTURE", "@E 9,999,999.99999999" )

	CMPUpdField( "SX3", 2, "NXD_HRREV",  "X3_TAMANHO", 7 )
	CMPUpdField( "SX3", 2, "NXD_HRREV",  "X3_DECIMAL", 0 )
	CMPUpdField( "SX3", 2, "NXD_HRREV",  "X3_PICTURE", "9999:99" )

	CMPUpdField( "SX3", 2, "NXD_HFREV",  "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXD_HFREV",  "X3_DECIMAL", 8 )
	CMPUpdField( "SX3", 2, "NXD_HFREV",  "X3_PICTURE", "@E 9,999,999.99999999" )

	CMPUpdField( "SX3", 2, "NXD_VLHORA", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXD_VLHORA", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXD_VLHORA", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXD_VLCORR", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXD_VLCORR", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXD_VLCORR", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXD_VLADVG", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXD_VLADVG", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXD_VLADVG", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXD_DESCTO", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXD_DESCTO", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXD_DESCTO", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXD_ACRESC", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXD_ACRESC", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXD_ACRESC", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXC_VLHFV",  "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXC_VLHFV",  "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXC_VLHFV",  "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXB_SLDANT", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXB_SLDANT", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXB_SLDANT", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXB_SLDPRO", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXB_SLDPRO", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXB_SLDPRO", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXB_DVLLIM", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXB_DVLLIM", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXB_DVLLIM", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXB_SLDLF",  "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXB_SLDLF",  "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXB_SLDLF",  "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXB_VLHFV",  "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXB_VLHFV",  "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXB_VLHFV",  "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXB_VEXFX",  "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXB_VEXFX",  "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXB_VEXFX",  "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXB_VEXHR",  "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXB_VEXHR",  "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXB_VEXHR",  "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_VALLIQ", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_VALLIQ", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_VALLIQ", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_VLFATH", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_VLFATH", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_VLFATH", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_VLFATD", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_VLFATD", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_VLFATD", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_VLDESC", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_VLDESC", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_VLDESC", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_VLACRE", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_VLACRE", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_VLACRE", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_VLDSCL", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_VLDSCL", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_VLDSCL", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_VLDSCE", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_VLDSCE", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_VLDSCE", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_VLDSCP", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_VLDSCP", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_VLDSCP", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_VLORIH", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_VLORIH", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_VLORIH", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_VLORID", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_VLORID", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_VLORID", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_VUADIA", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_VUADIA", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_VUADIA", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_VSADIA", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_VSADIA", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_VSADIA", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_VLIQMN", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_VLIQMN", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_VLIQMN", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_FATHMN", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_FATHMN", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_FATHMN", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_FATDMN", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_FATDMN", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_FATDMN", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_DESCMN", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_DESCMN", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_DESCMN", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXA_ACREMN", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXA_ACREMN", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXA_ACREMN", "X3_PICTURE", "@E 9,999,999,999,999.99" )

	CMPUpdField( "SX3", 2, "NXE_VLDESP", "X3_TAMANHO", 16 )
	CMPUpdField( "SX3", 2, "NXE_VLDESP", "X3_DECIMAL", 2 )
	CMPUpdField( "SX3", 2, "NXE_VLDESP", "X3_PICTURE", "@E 9,999,999,999,999.99" )

ElseIf cAtu == "65" //"Correção do campo Código Cliente Anterior(NVE)."

	CMPUpdField( "SX3", 2, "NVE_CCLIAN", "X3_VISUAL" , "V" )
	CMPUpdField( "SX3", 2, "NVE_CCLIAN", "X3_BROWSE" , "N" )
	CMPUpdField( "SX3", 2, "NVE_CCLIAN", "X3_CONTEXT", "R" )

	CMPUpdField( "SX3", 2, "NVE_CCLINV", "X3_FOLDER" , "1" )
	CMPUpdField( "SX3", 2, "NVE_CLJNV" , "X3_FOLDER" , "1" )
	CMPUpdField( "SX3", 2, "NVE_CCASNV", "X3_FOLDER" , "1" )
	CMPUpdField( "SX3", 2, "NVE_CCLIAN", "X3_FOLDER" , "1" )
	CMPUpdField( "SX3", 2, "NVE_CLOJAN", "X3_FOLDER" , "1" )
	CMPUpdField( "SX3", 2, "NVE_CCASAN", "X3_FOLDER" , "1" )
	CMPUpdField( "SX3", 2, "NVE_REVISA", "X3_FOLDER" , "1" )
	CMPUpdField( "SX3", 2, "NVE_DTREVI", "X3_FOLDER" , "1" )
	CMPUpdField( "SX3", 2, "NVE_SGLREV", "X3_FOLDER" , "1" )
	CMPUpdField( "SX3", 2, "NVE_CPARTR", "X3_FOLDER" , "1" )
	CMPUpdField( "SX3", 2, "NVE_DPARTR", "X3_FOLDER" , "1" )
	CMPUpdField( "SX3", 2, "NVE_OBSREV", "X3_FOLDER" , "1" )

ElseIf cAtu == "66" //"Ajuste de validação do campo NUE_COBRAR."

	CMPUpdField( "SX3", 2, "NUE_COBRAR", "X3_VALID", 'Pertence("12") .AND. JA202VAL("NUE_COBRAR")' )

ElseIf cAtu == "67" //"Ajuste de relacionamento da tabela de Histórico de Participante no caso."

	aAdd(aSX9 ,{ "NUK" , "001" , "NVF" , , , , , , , , , , , "__lApaga" })
	aAdd(aSX9 ,{ "NU9" , "001" , "NUD" , , , , , , , , , , , "__lApaga" })

	CMPUpdField( "SX3", 2, "NVF_COD", "X3_RELACAO" , 'GETSXENUM("NVF","NVF_COD")' )

ElseIf cAtu == "68" //"Ajuste de lançamentos pendentes em faturas ativas."

	// Somente Ajuste de base ver JURUPDMOD
	aAdd(aSiX, {"","","","","","","","","",""})

ElseIf cAtu == "69" //"Ajuste de grupos de campos."

	CMPUpdField( "SX3", 2, "NXR_CPREFT", "X3_GRPSXG" , '071' )

ElseIf cAtu == "70" //70-"Criação dos campos 'NWE_VALORB', 'NWE_VALORA', 'NWE_DATAIN' e 'NWE_DATAFI'."

	/* Seek para buscar o último número da ordem
		Motivo: Tabela não esta corrigindo a ordem dos campos, mesmo não colocando a ordem de campos (campo X3_Ordem vazio)
		Teste em conjunto com o Analista de QA Robson.
	*/

	nTmpX3Ord := 0

	DbSelectArea("SX3")
	SX3->(dbSetOrder(1))
	SX3->(dbSeek('NWE'))

	While !SX3->(Eof()) .And. X3_ARQUIVO == 'NWE'
		nTmpX3Ord := X3_ORDEM
	 SX3->( DbSkip() )
	Enddo

	nTmpX3Ord := Alltrim( Str(Val(nTmpX3Ord) + 1) )
		//      X3_ARQ,	X3_ORD   ,     X3_CAMPO ,	X3_TIPO ,	X3_TAMANHO ,	X3_DECIMAL	 ,	X3_TITULO ,	X3_TITSPA ,	X3_TITENG ,	X3_DESCRIC ,	X3_DESCSPA ,	X3_DESCENG , 	X3_PICTURE ,	X3_VALID ,	X3_USADO ,	X3_RELACAO ,  X3_F3 ,	X3_NIVEL ,	X3_RESERV           ,	X3_CHECK ,	X3_TRIGG ,	X3_PROPRI ,	X3_BROWSE ,	X3_VISUAL ,	X3_CONTEXT , X3_OBRI ,	X3_VLDUSER , X3_CBOX ,	X3_CBOXSPA , X3_CBOXENG , X3_PICTVAR ,	X3_WHEN , X3_INIBRW , X3_GRPSXG , X3_FOLD ,	X3_PYME , X3_CONDSQL ,	X3_CHKSQL ,	X3_IDXSRV ,	X3_ORT , X3_IDXFLD , X3_TELA
	aAdd( aSX3, { 'NWE', nTmpX3Ord  , 'NWE_VALORB' , 'N'  	, 16	,  2	,  'Valor Base' ,  'Valor Base' ,  'Base Value' , 'Valor Base' ,  'Valor Base' ,  'Base Value' , '@E 9,999,999,999,999.99', ''	   ,  X3_UOB ,  ''	       ,  ''	,  0	     ,  Chr(254) + Chr(192) ,''        	 ,  ''	      ,  ''	      ,  'S'	  , 'V'	      ,  'R'	   , ''	     , ''	       ,  ''	 ,  ''	       ,  ''	    ,  ''	     , ''	    ,  ''	    , ''	    ,  ''	  ,  ''	    ,  ''	     ,  ''	      ,  '' 	 , 'N'	   ,  'N'	   , ''     } )

	nTmpX3Ord := Alltrim(str(Val(nTmpX3Ord) + 1))
			//   X3_ARQ , X3_ORDEM    , X3_CAMPO     ,	X3_TIPO , X3_TAMANHO ,	X3_DECIMAL , X3_TITULO      , X3_TITSPA      ,	X3_TITENG    ,	X3_DESCRIC       ,	X3_DESCSPA     ,	X3_DESCENG    , 	X3_PICTURE 			  ,	X3_VALID ,	X3_USADO ,	X3_RELACAO , X3_F3 , X3_NIVEL ,	X3_RESERV            ,	X3_CHECK ,	X3_TRIGGER ,	X3_PROPRI ,	X3_BROWSE ,	X3_VISUAL ,	X3_CONTEXT , X3_OBRIGAT , X3_VLDUSER ,	X3_CBOX , X3_CBOXSPA ,	X3_CBOXENG , X3_PICTVAR , X3_WHEN ,	X3_INIBRW ,	X3_GRPSXG ,	X3_FOLDER ,	X3_PYME , X3_CONDSQL , X3_CHKSQL ,	X3_IDXSRV ,	X3_ORTOGRA , X3_IDXFLD , X3_TELA
	aAdd( aSX3, { 'NWE' ,  nTmpX3Ord  , 'NWE_VALORA' , 'N'	    , 16	     ,  2	       ,  'Valor Atual' , 'Valor Actual' , 'Updated VL' , 'Valor Atualizado' ,  'Valor Actual' ,  'Updated Value' , '@E 9,999,999,999,999.99' , ''	     ,  X3_UOB   ,  ''	       ,  ''   ,  0	      ,  Chr(254) + Chr(192) , ''	     ,  ''	       ,  ''	      ,  'S'	  , 'V'	      ,  'R'	   ,  ''	    ,  ''	     ,  ''	    ,  ''	     ,   ''	       ,  ''	    , ''      ,  ''  	  , ''    	  ,  ''	      ,  ''	    ,  ''	     ,  ''	     ,  '' 	      , 'N'	       ,  'N'	   , ''  } )

	nTmpX3Ord := Alltrim( Str(Val(nTmpX3Ord) + 1) )
			//   X3_ARQ , X3_ORD   , X3_CAMPO     , X3_TIPO , X3_TAM , X3_DEC , X3_TITULO     ,  X3_TITSPA     ,	X3_TITENG   ,	X3_DESCRIC       ,	X3_DESCSPA         ,	X3_DESCENG         , X3_PICTURE  ,	X3_VALID ,	X3_USADO ,	X3_REL , X3_F3 , X3_NIVEL ,	X3_RESERV         ,	X3_CHECK ,	X3_TRIGGER , X3_PROPRI , X3_BROWSE , X3_VISUAL , X3_CONT , X3_OBRIGAT , X3_VLDUSER , X3_CBOX , X3_CBOXSPA ,	X3_CBOXENG , X3_PICT , X3_WHEN , X3_INI , X3_GRPSXG , X3_FOLD ,	X3_PYME , X3_CONDSQL , X3_CHKSQL ,	X3_IDXSRV ,	X3_ORTOGRA , X3_IDXFLD , X3_TELA
	aAdd( aSX3, { 'NWE', nTmpX3Ord , 'NWE_DATAIN' , 'D' 	  ,  8	   ,  0   	, 'Data Inicial', 'Fecha Inicia' , 'Start Date' , 'Data Ref Inicial' , 'Fecha Ref Inicial' , 'Start Reference Date', ''          , ''	     ,  X3_UOB   ,  ''	   , ''	   ,  0	      , CHR(190)+CHR(192) , ''	     , ''	       ,  ''	   ,  'S'	   ,  'V'	   , 'R'	 , ''	     ,  ''	       , ''	     , ''	      ,  ''	       ,  ''	 , ''	  , ''	    , ''	    ,  ''	  , ''	    , ''	     , ''	     ,  ''  	  , 'N '	   , 'N'	   , ''  } )

	nTmpX3Ord := Alltrim( STR( Val(nTmpX3Ord) + 1) )
		//       X3_ARQ , X3_ORD  , X3_CAMPO     , X3_TIPO , X3_TAM , X3_DEC , X3_TITULO  ,  X3_TITSPA  , X3_TITENG   ,	X3_DESCRIC       ,	X3_DESCSPA       ,	X3_DESCENG         , X3_PIC , X3_VALID , X3_USADO ,	X3_REL , X3_F3 , X3_NIVEL ,	X3_RESERV         ,	X3_CHECK ,	X3_TRIGG , X3_PROPRI , X3_BROWSE , X3_VISUAL , X3_CONT , X3_OBRIGAT , X3_VLDUSER , X3_CBOX , X3_CBOXSPA , X3_CBOXENG , X3_PICT , X3_WHEN , X3_INI , X3_GRPSXG , X3_FOLD , X3_PYME , X3_CONDSQL , X3_CHKSQL , X3_IDXSRV ,  X3_ORTOGRA , X3_IDXFLD , X3_TELA
	aAdd( aSX3,{ 'NWE'  , nTmpX3Ord, 'NWE_DATAFI' , 'D'	  ,  8	   ,  0	    ,'Data Fim'  , 'Fecha Fin' ,  'End Date' , 'Data Ref Final'  , 'Fecha Ref Final' , 'End Reference Date', ''     , ''	   , X3_UOB   ,  ''	   , ''	   , 0	      , CHR(190)+CHR(192) ,  ''	     , ''	     , ''	     , 'S'   	 , 'V'	     , 'R'  	, ''	    , ''	     , ''	   , ''	        , ''	     , ''	   , ''	     , ''	  , ''	      , ''	    , ''	  , ''  	   ,''     	   ,  ''  	   ,  'N'	     ,  'N'  	, ''	   })

ElseIf cAtu == "71" //-71-"Ajuste de campos e criação de gatilhos."

aAdd(aSX7,{"NWF_CGRPCL", "001", "ACY->ACY_DESCRI","NWF_DGRPCL", "P", "S", "ACY", 3, "xFilial('ACY')+FWFldGet('NWF_CGRPCL')", "                             ", "S"})
aAdd(aSX7,{"NWF_CGRPCL", "002", "''"             ,"NWF_CCLIEN", "P", "N", ""   , 0, "                                     ", "                             ", "S"})
aAdd(aSX7,{"NWF_CGRPCL", "003", "''"             ,"NWF_CLOJA" , "P", "N", ""   , 0, "                                     ", "                             ", "S"})
aAdd(aSX7,{"NWF_CGRPCL", "004", "''"             ,"NWF_CCASO" , "P", "N", ""   , 0, "                                     ", "                             ", "S"})
aAdd(aSX7,{"NWF_CGRPCL", "005", "''"             ,"NWF_DCASO" , "P", "N", ""   , 0, "                                     ", "                             ", "S"})

aAdd(aSX7,{"NWF_CCLIEN", "002", "''"             ,"NWF_CLOJA" , "P", "N", ""   , 0, "                                     ", "Empty(FWFldGet('NWF_CCLIEN'))", "S"})
aAdd(aSX7,{"NWF_CCLIEN", "003", "''"             ,"NWF_CCASO" , "P", "N", ""   , 0, "                                     ", "                             ", "S"})
aAdd(aSX7,{"NWF_CCLIEN", "004", "''"             ,"NWF_DCASO" , "P", "N", ""   , 0, "                                     ", "                             ", "S"})

aAdd(aSX7,{"NWF_CLOJA", "003" , "''"             ,"NWF_CCASO" , "P", "N", ""   , 0, "                                     ", "                             ", "S"})
aAdd(aSX7,{"NWF_CLOJA", "004" , "''"             ,"NWF_DCASO" , "P", "N", ""   , 0, "                                     ", "                             ", "S"})

aAdd(aSX7,{"NUE_CGRPCL", "001", "ACY->ACY_DESCRI","NUE_DGRPCL", "P", "S", "ACY", 3, "xFilial('ACY')+FWFldGet('NUE_CGRPCL')", "                             ", "S"})
aAdd(aSX7,{"NUE_CGRPCL", "002", "''"             ,"NUE_CCLIEN", "P", "N", ""   , 0, "                                     ", "                             ", "S"})
aAdd(aSX7,{"NUE_CGRPCL", "003", "''"             ,"NUE_CLOJA" , "P", "N", ""   , 0, "                                     ", "                             ", "S"})
aAdd(aSX7,{"NUE_CGRPCL", "004", "''"             ,"NUE_CCASO" , "P", "N", ""   , 0, "                                     ", "                             ", "S"})
aAdd(aSX7,{"NUE_CGRPCL", "005", "''"             ,"NUE_DCASO" , "P", "N", ""   , 0, "                                     ", "                             ", "S"})

CMPUpdField( "SX3", 2, "NWF_CCASO" , "X3_WHEN"  , 'JRVLCLC("NWF", "NWF_CCASO")' )

CMPUpdField( "SX3", 2, "NUE_CGRPCL", "X3_VALID" , 'JA144VLCLI("NUE_CGRPCL")'    )

ElseIf cAtu == "72" //72-"Ajuste de títulos de campos da NT0."

CMPUpdField( "SX3", 2, "NT0_DESPAR", "X3_TITULO" , 'Cod Desc Parcela')
CMPUpdField( "SX3", 2, "NT0_DECPAR", "X3_TITULO" , 'Desc Parcela')

ElseIf cAtu == "73" //73-"Ajuste de X3_WHEN de campos da NWF."

CMPUpdField( "SX3", 2, "NWF_DATAIN", "X3_WHEN" , 'J069WHEN("NWF_DATAIN")')
CMPUpdField( "SX3", 2, "NWF_CGRPCL", "X3_WHEN" , 'J069WHEN("NWF_CGRPCL")')
CMPUpdField( "SX3", 2, "NWF_CCLIEN", "X3_WHEN" , 'J069WHEN("NWF_CCLIEN")')
CMPUpdField( "SX3", 2, "NWF_CLOJA ", "X3_WHEN" , 'J069WHEN("NWF_CLOJA") ')
CMPUpdField( "SX3", 2, "NWF_CCLIAD", "X3_WHEN" , 'J069WHEN("NWF_CCLIAD")')
CMPUpdField( "SX3", 2, "NWF_CLOJAD", "X3_WHEN" , 'J069WHEN("NWF_CLOJAD")')
CMPUpdField( "SX3", 2, "NWF_TPADI ", "X3_WHEN" , 'J069WHEN("NWF_TPADI") ')
CMPUpdField( "SX3", 2, "NWF_CMOE  ", "X3_WHEN" , 'J069WHEN("NWF_CMOE")  ')
CMPUpdField( "SX3", 2, "NWF_VALOR ", "X3_WHEN" , 'J069WHEN("NWF_VALOR") ')
CMPUpdField( "SX3", 2, "NWF_HIST  ", "X3_WHEN" , 'J069WHEN("NWF_HIST")  ')
CMPUpdField( "SX3", 2, "NWF_VENCTO", "X3_WHEN" , 'J069WHEN("NWF_VENCTO")')
CMPUpdField( "SX3", 2, "NWF_BANCO ", "X3_WHEN" , 'J069WHEN("NWF_BANCO") ')
CMPUpdField( "SX3", 2, "NWF_AGENCI", "X3_WHEN" , 'J069WHEN("NWF_AGENCI")')
CMPUpdField( "SX3", 2, "NWF_CONTA ", "X3_WHEN" , 'J069WHEN("NWF_CONTA") ')
CMPUpdField( "SX3", 2, "NWF_CESCR ", "X3_WHEN" , 'J069WHEN("NWF_CESCR") ')

ElseIf cAtu == "74" //74-"Ajuste no X3_WHEN do campo NUO_COD."

CMPUpdField( "SX3", 2, "NUO_COD", "X3_WHEN" , 'Inclui')

ElseIf cAtu == "75" //75-"Ajuste na consulta padrão da NR1."

//         {"XB_ALIAS", XB_TIPO, XB_SEQ, XB_COLUNA, XB_DESCRI" , "XB_DESCSPA","XB_DESCENG", "XB_CONTEM"}
aAdd(aSXB, {'NR1'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA029'} )

ElseIf cAtu == "76" //76-"Alteração no campo NWF_DCASO de real para virtual."

CMPUpdField( "SX3", 2, "NWF_DCASO ", "X3_CONTEXT" , 'V')

ElseIf cAtu == "77" //77-"Ajuste no agupamento de campo das tabelas NR0, NVV e NXE nos campos cliente e loja."

CMPUpdField( "SX3", 2, "NR0_CCLIEN", "X3_GRPSXG" , '001')

CMPUpdField( "SX3", 2, "NVV_CCLIEN", "X3_GRPSXG" , '001')
CMPUpdField( "SX3", 2, "NVV_CLOJA" , "X3_GRPSXG" , '002')

CMPUpdField( "SX3", 2, "NXE_CCLIEN ", "X3_GRPSXG" , '001')
CMPUpdField( "SX3", 2, "NXE_CLOJA " , "X3_GRPSXG" , '002')

ElseIf cAtu == "78" //78-"Inclusão de campos e filtros na consulta padrão NT0."

	//         {XB_ALIAS,XB_TIPO ,XB_SEQ ,XB_COLUNA,XB_DESCRI" ,"XB_DESCSPA"        ,"XB_DESCENG"          , "XB_CONTEM"}
	aAdd(aSXB, {'NT0' ,'2' ,'03' ,'05' ,'Cl Principal + Cod L' ,'Cl Principal + Cod T' ,'MainCustomer + Unit'  ,''                                                              } )
	aAdd(aSXB, {'NT0' ,'2' ,'04' ,'06' ,'Cod Grp Cli + Cl Pri' ,'Cod Grp Cli + Cl Pri' ,'CustGrpCode + Maincu' ,''                                                              } )

	aAdd(aSXB, {'NT0' ,'4' ,'01' ,'03' ,'Cod Grp Cli'          ,'Cod Grp Cli'          ,'CustGrpCode'          ,'NT0_CGRPCL'                                                    } )
	aAdd(aSXB, {'NT0' ,'4' ,'01' ,'04' ,'Desc Grp Cli'         ,'Desc Grp Cli'         ,'Cust Grp Des'         ,'POSICIONE("ACY",1,XFILIAL("ACY")+NT0->NT0_CGRPCL,"ACY_DESCRI")'} )
	aAdd(aSXB, {'NT0' ,'4' ,'01' ,'05' ,'Cl Principal'         ,'Cl Principal'         ,'MainCustomer'         ,'NT0_CCLIEN'                                                    } )
	aAdd(aSXB, {'NT0' ,'4' ,'01' ,'06' ,'Cod Loja'             ,'Cod Tienda'           ,'Unit Code'            ,'NT0_CLOJA'                                                     } )
	aAdd(aSXB, {'NT0' ,'4' ,'01' ,'07' ,'Nome cliente'         ,'Nombre clien'         ,'Cust. Name'           ,'POSICIONE("SA1",1,XFILIAL("SA1")+NT0->NT0_COD,"A1_NOME")'      } )
	aAdd(aSXB, {'NT0' ,'4' ,'01' ,'08' ,'Cod honor'            ,'Cod honor'            ,'Fee code'             ,'NT0_CTPHON'                                                    } )
	aAdd(aSXB, {'NT0' ,'4' ,'01' ,'09' ,'Desc Honor'           ,'Desc Honor'           ,'Fee desc'             ,'POSICIONE("NRA",1,XFILIAL("NRA")+NT0->NT0_CTPHON,"NRA_DESC")'  } )

	aAdd(aSXB, {'NT0' ,'4' ,'02' ,'03' ,'Cod Grp Cli'          ,'Cod Grp Cli'          ,'CustGrpCode'          ,'NT0_CGRPCL'                                                    } )
	aAdd(aSXB, {'NT0' ,'4' ,'02' ,'04' ,'Desc Grp Cli'         ,'Desc Grp Cli'         ,'Cust Grp Des'         ,'POSICIONE("ACY",1,XFILIAL("ACY")+NT0->NT0_CGRPCL,"ACY_DESCRI")'} )
	aAdd(aSXB, {'NT0' ,'4' ,'02' ,'05' ,'Cl Principal'         ,'Cl Principal'         ,'MainCustomer'         ,'NT0_CCLIEN'                                                    } )
	aAdd(aSXB, {'NT0' ,'4' ,'02' ,'06' ,'Cod Loja'             ,'Cod Tienda'           ,'Unit Code'            ,'NT0_CLOJA'                                                     } )
	aAdd(aSXB, {'NT0' ,'4' ,'02' ,'07' ,'Nome cliente'         ,'Nombre clien'         ,'Cust. Name'           ,'POSICIONE("SA1",1,XFILIAL("SA1")+NT0->NT0_COD,"A1_NOME")'      } )
	aAdd(aSXB, {'NT0' ,'4' ,'02' ,'08' ,'Cod honor'            ,'Cod honor'            ,'Fee code'             ,'NT0_CTPHON'                                                    } )
	aAdd(aSXB, {'NT0' ,'4' ,'02' ,'09' ,'Desc Honor'           ,'Desc Honor'           ,'Fee desc'             ,'POSICIONE("NRA",1,XFILIAL("NRA")+NT0->NT0_CTPHON,"NRA_DESC")'  } )

	aAdd(aSXB, {'NT0' ,'4' ,'03' ,'01' ,'Codigo'               ,'Codigo'               ,'Code'                 ,'NT0_COD'                                                       } )
	aAdd(aSXB, {'NT0' ,'4' ,'03' ,'02' ,'Descrição'            ,'Descripcion'          ,'Description'          ,'NT0_NOME'                                                      } )
	aAdd(aSXB, {'NT0' ,'4' ,'03' ,'03' ,'Cod Grp Cli'          ,'Cod Grp Cli'          ,'CustGrpCode'          ,'NT0_CGRPCL'                                                    } )
	aAdd(aSXB, {'NT0' ,'4' ,'03' ,'04' ,'Desc Grp Cli'         ,'Desc Grp Cli'         ,'Cust Grp Des'         ,'POSICIONE("ACY",1,XFILIAL("ACY")+NT0->NT0_CGRPCL,"ACY_DESCRI")'} )
	aAdd(aSXB, {'NT0' ,'4' ,'03' ,'05' ,'Cl Principal'         ,'Cl Principal'         ,'MainCustomer'         ,'NT0_CCLIEN'                                                    } )
	aAdd(aSXB, {'NT0' ,'4' ,'03' ,'06' ,'Cod Loja'             ,'Cod Tienda'           ,'Unit Code'            ,'NT0_CLOJA'                                                     } )
	aAdd(aSXB, {'NT0' ,'4' ,'03' ,'07' ,'Nome cliente'         ,'Nombre clien'         ,'Cust. Name'           ,'POSICIONE("SA1",1,XFILIAL("SA1")+NT0->NT0_COD,"A1_NOME")'      } )
	aAdd(aSXB, {'NT0' ,'4' ,'03' ,'08' ,'Cod honor'            ,'Cod honor'            ,'Fee code'             ,'NT0_CTPHON'                                                    } )
	aAdd(aSXB, {'NT0' ,'4' ,'03' ,'09' ,'Desc Honor'           ,'Desc Honor'           ,'Fee desc'             ,'POSICIONE("NRA",1,XFILIAL("NRA")+NT0->NT0_CTPHON,"NRA_DESC")'  } )

	aAdd(aSXB, {'NT0' ,'4' ,'04' ,'01' ,'Codigo'               ,'Codigo'               ,'Code'                 ,'NT0_COD'                                                       } )
	aAdd(aSXB, {'NT0' ,'4' ,'04' ,'02' ,'Descrição'            ,'Descripcion'          ,'Description'          ,'NT0_NOME'                                                      } )
	aAdd(aSXB, {'NT0' ,'4' ,'04' ,'03' ,'Cod Grp Cli'          ,'Cod Grp Cli'          ,'CustGrpCode'          ,'NT0_CGRPCL'                                                    } )
	aAdd(aSXB, {'NT0' ,'4' ,'04' ,'04' ,'Desc Grp Cli'         ,'Desc Grp Cli'         ,'Cust Grp Des'         ,'POSICIONE("ACY",1,XFILIAL("ACY")+NT0->NT0_CGRPCL,"ACY_DESCRI")'} )
	aAdd(aSXB, {'NT0' ,'4' ,'04' ,'05' ,'Cl Principal'         ,'Cl Principal'         ,'MainCustomer'         ,'NT0_CCLIEN'                                                    } )
	aAdd(aSXB, {'NT0' ,'4' ,'04' ,'06' ,'Cod Loja'             ,'Cod Tienda'           ,'Unit Code'            ,'NT0_CLOJA'                                                     } )
	aAdd(aSXB, {'NT0' ,'4' ,'04' ,'07' ,'Nome cliente'         ,'Nombre clien'         ,'Cust. Name'           ,'POSICIONE("SA1",1,XFILIAL("SA1")+NT0->NT0_COD,"A1_NOME")'      } )
	aAdd(aSXB, {'NT0' ,'4' ,'04' ,'08' ,'Cod honor'            ,'Cod honor'            ,'Fee code'             ,'NT0_CTPHON'                                                    } )
	aAdd(aSXB, {'NT0' ,'4' ,'04' ,'09' ,'Desc Honor'           ,'Desc Honor'           ,'Fee desc'             ,'POSICIONE("NRA",1,XFILIAL("NRA")+NT0->NT0_CTPHON,"NRA_DESC")'  } )

ElseIf cAtu == "79" //"Ajuste do índice de ordem 2 da tabela de pagadores, adição do campo NXG_CFIXO."

	aAdd(aSIX,{"NXG","2","NXG_FILIAL+NXG_CPREFT+NXG_CLIPG+NXG_LOJAPG+NXG_CFATAD+NXG_CFIXO" ,"Pre-fatura + Cod Cli Paga + Cod Loja Pag + Cod Fat Adic + Cod Par Fixo" ,"Pre-factura + Cod Cli Paga + Cod Tienda P + Cod Fact Ad. + Cod Cuota F","Pro Forma In + Pay Cli Cd + Payer St. Cd + Add Inv Cd + Fixed Inst C" ,"S" ,"" ,"" ,"N" })

ElseIf cAtu == "80" //"Integração Legal Desk."

	//aSX2	    CHAVE ,PATH   ,ARQUIVO, NOME                         ,NOMESPA                      ,NOMEENG                        ,ROTINA     ,MODO ,DELET ,TTS  ,UNICO                               ,PYME,MODOUN ,MODOEMP
	aAdd(aSX2, {"NYR",""     , ""    ,"Parâmetros Sincronização"    ,"Parametros Sincronizacion"  , "Synchronization Parameters"  , ""        , "C" ,0     ,""   ,"NYR_FILIAL+NYR_PARAM"              ,"S" ,"C"    ,"C" })
	aAdd(aSX2, {"NYS",""     , ""    ,"Fila de Sincronização"       ,"Fila de Sincronizacion"     , 'Synchronization Queue'       , ""        , "C" ,0     ,""   ,"NYS_FILIAL+NYS_CODIGO"             ,"S" ,"C"    ,"C" })

	//         "ARQ","ORD","CAMPO"    	,"TIPO","TAM"			,"DEC","TITULO"	     	,"TITSPA"        ,"TITENG"        	,"DESCRIC"           		,"DESCSPA"				             	,"DESCENG"            	,"PICTURE"						,"VALID"													,"USADO"	,"RELACAO"                                  ,"F3"      ,"NIVEL","RESERV"               ,"CHECK"	,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX"                   , "CBOXSPA"                 ,   "CBOXENG"                 ,    "PICTVAR","WHEN","INIBRW"                    ,"GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
	aAdd(aSX3,{'NYR','01' ,'NYR_FILIAL','C'   , 2           , 0   ,'Filial'         ,'Sucursal'      ,'Branch'         ,'Filial do Sistema'        ,'Sucursal del Sistema'            ,'System Branch'         ,''                         , ''                                                 ,X3_nU    , ''                                        , ''       , 1     , Chr(158) + Chr(128)   , ''      , ''      , ''     , 'N'     , 'A'     , 'R'     , ''      , ''      , ''                       , ''                        ,   ''                        ,    ''       , ''   , ''                          , '033'  , ''      , 'S'    , ''      ,'' })
	aAdd(aSX3,{'NYR','02' ,'NYR_PARAM' ,'C'   , 10          , 0   ,'Parâmetro'      ,'Parametro'     ,'Parameter'      ,'Parâmetro'                ,'Parametro'                       ,'Parameter'             ,''                         , ''                                                 ,X3_UOB   , ''                                        , ''       , 1     , Chr(159) + Chr(128)   , ''      , 'S'     , ''     , 'S'     , 'A'     , 'R'     , ''      , ''      , ''                       , ''                        ,   ''                        ,    ''       , ''   , ''                          , ''     , ''      , 'S'    , ''      ,'' })
	aAdd(aSX3,{'NYR','03' ,'NYR_DESCRI','C'   , 250         , 0   ,'Descrição'      ,'Descripcion'   ,'Description'    ,'Descrição Parâmetro'      ,'Descripcion Parametro'           ,'Parameter Description' ,''                         , ''                                                 ,X3_UOB   , "IF(!INCLUI,J171PDESC(NYR->NYR_PARAM),'')", ''       , 1     , Chr(158) + Chr(128)   , ''      , ''      , ''     , 'S'     , 'V'     , 'V'     , ''      , ''      , ''                       , ''                        ,   ''                        ,    ''       , ''   , 'J171PDesc(NYR->NYR_PARAM)' , ''     , ''      , 'S'    , ''      ,'' })
	aAdd(aSX3,{'NYR','04' ,'NYR_CONTEU','C'   , 250         , 0   ,'Conteúdo'       ,'Contenido'     ,'Content'        ,'Conteúdo Parâmetro'       ,'Contenido Parametro'             ,'Parameter Content'     ,''                         , ''                                                 ,X3_UOB   , "IF(!INCLUI,J171PCONTE(NYR->NYR_PARAM),'')",''       , 1     , Chr(158) + Chr(128)   , ''      , ''      , ''     , 'S'     , 'V'     , 'V'     , ''      , ''      , ''                       , ''                        ,   ''                        ,    ''       , ''   , 'J171PConte(NYR->NYR_PARAM)', ''     , ''      , 'S'    , ''      ,'' })
	aAdd(aSX3,{'NYR','05' ,'NYR_TIPO'  ,'C'   , 1           , 0   ,'Tipo'           ,'Tipo'          ,'Type'           ,'Tipo do Parâmetro'        ,'Tipo de Parametro'               ,'Parameter Type'        ,''                         , ''                                                 ,X3_UOB   , "IF(!INCLUI,J171PTIPO(NYR->NYR_PARAM),'')" ,''       , 1     , Chr(158) + Chr(128)   , ''      , ''      , ''     , 'S'     , 'V'     , 'V'     , ''      , ''      , ''                       , ''                        ,   ''                        ,    ''       , ''   , 'J171PTipo(NYR->NYR_PARAM)' , ''     , ''      , 'S'    , ''      ,'' })

	aAdd(aSX3,{'NYS','01','NYS_FILIAL' ,'C'   , 2           , 0   ,'Filial'         ,'Sucursal'      ,'Branch'         ,'Filial do Sistema'        ,'Sucursal del sistema'            ,'System Branch'         ,''                         , ''                                                 ,X3_nU    , ''                                         ,''       , 1     , Chr(158) + Chr(128)   , ''      , ''      , ''     , 'N'     , 'A'     , 'R'     , ''      , ''      , ''                       , ''                        ,   ''                        ,    ''       , ''   , ''                          , '033'  , ''      , 'S'    , ''      ,'' })
	aAdd(aSX3,{'NYS','02','NYS_CODIGO' ,'C'   , 8           , 0   ,'Código'         ,'Codigo'        ,'Code'           ,'Código Sequencial'        ,'Codigo Secuencial'               ,'Sequential Code'       ,'@!'                       , "ExistChav('NYS',M->NYS_CODIGO,1)"                 ,X3_UOB   , 'GetSXENum("NYS","NYS_CODIGO")'            ,''       , 1     , Chr(159) + Chr(128)   , ''      , ''      , ''     , 'S'     , 'V'     , 'R'     , ''      , ''      , ''                       , ''                        ,   ''                        ,    ''       , ''   , ''                          , ''     , ''      , 'S'    , ''      ,'' })
	aAdd(aSX3,{'NYS','03','NYS_MODELO' ,'C'   , 10          , 0   ,'Modelo'         ,'Modelo'        ,'Model'          ,'Modelo Origem'            ,'Modelo Origen'                   ,'Source Model'          ,''                         , ''                                                 ,X3_UOB   , ''                                         ,''       , 1     , Chr(159) + Chr(128)   , ''      , ''      , ''     , 'S'     , 'A'     , 'R'     , ''      , ''      , ''                       , ''                        ,   ''                        ,    ''       , ''   , ''                          , ''     , ''      , 'S'    , ''      ,'' })
	aAdd(aSX3,{'NYS','04','NYS_CHAVE'  ,'C'   , 160         , 0   ,'Chave'          ,'Clave'         ,'Key'            ,'Chave Tabela'             ,'Clave Tabla'                     ,'Table Key'             ,''                         , ''                                                 ,X3_UOB   , ''                                         ,''       , 1     , Chr(159) + Chr(128)   , ''      , ''      , ''     , 'S'     , 'A'     , 'R'     , ''      , ''      , ''                       , ''                        ,   ''                        ,    ''       , ''   , ''                          , ''     , ''      , 'S'    , ''      ,'' })
	aAdd(aSX3,{'NYS','05','NYS_OPERAT' ,'C'   , 1           , 0   ,'Operação'       ,'Operacion'     ,'Operation'      ,'Operação Realizada'       ,'Operacion Realizada'             ,'Operation Performed'   ,''                         , ''                                                 ,X3_UOB   , ''                                         ,''       , 1     , Chr(159) + Chr(128)   , ''      , ''      , ''     , 'S'     , 'A'     , 'R'     , ''      , ''      , ''                       , ''                        ,   ''                        ,    ''       , ''   , ''                          , ''     , ''      , 'S'    , ''      ,'' })
	aAdd(aSX3,{'NYS','06','NYS_TSTAMP' ,'C'   , 17          , 0   ,'TimeStamp'      ,'TimeStamp'     ,'TimeStamp'      ,'TimeStamp operação'       ,'TimeStamp operacion'             ,'TimeStamp Operation'   ,''                         , ''                                                 ,X3_UOB   , 'JurTime(.T.,.F.)'                         ,''       , 1     , Chr(159) + Chr(128)   , ''      , ''      , ''     , 'S'     , 'A'     , 'R'     , ''      , ''      , ''                       , ''                        ,   ''                        ,    ''       , ''   , ''                          , ''     , ''      , 'S'    , ''      ,'' })
	aAdd(aSX3,{'NYS','07','NYS_STATUS' ,'C'   , 1           , 0   ,'Status'         ,'Estatus'       ,'Status'         ,'Status Sincronização'     ,'Estatus Sincronizacion'          ,'Synchronization Status',''                         , ''                                                 ,X3_UOB   , "'1'"                                      ,''       , 1     , Chr(159) + Chr(128)   , ''      , ''      , ''     , 'S'     , 'A'     , 'R'     , ''      , ''      , '1=Pendente;2=Concluído' , '1=Pendiente;2=Concluido' , '1=Pending;2=Completed'     ,    ''       , ''   , ''                          , ''     , ''      , 'S'    , ''      ,'' })

	//aSIX     IND  ,ORD,"CHAVE"                                      , "DESCRICAO"               ,"DESCSPA"                  ,"DESCENG"              ,"PROPRI","F3"		,"NICKNAME","SHOWPESQ
	aAdd(aSIX,{'NYR','1','NYR_FILIAL+NYR_PARAM'                       , 'Parâmetro'               ,'Parametro'                ,'Parameter'            ,'S'    ,''      ,''        , 'S' } )
	aAdd(aSIX,{'NYS','1','NYS_FILIAL+NYS_CODIGO'                      , 'Código'                  ,'Codigo'                   ,'Code'                 ,'S'    ,''      ,''        , 'S' } )
	aAdd(aSIX,{'NYS','2','NYS_FILIAL+NYS_MODELO+NYS_CHAVE+NYS_STATUS' , 'Modelo + Chave + Status' ,'Modelo + Clave + Estatus' ,'Model + Key + Status' ,'S'    ,''      ,''        , 'S' } )

	//     	"X6_FIL"         ,"X6_VAR"     ,"X6_TIPO"  ,"X6_DESCRIC"                                   		  ,"X6_DSCSPA"                                         	,"X6_DSCENG"                                    	,"X6_DESC1"                          ,"X6_DSCSPA1"                     ,"X6_DSCENG1"                     ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
	aAdd(aSX6,{xFilial("SX6"),'MV_JFSINC'  ,'C'        ,'Habilita a fila de sincronização para integração c'    ,'Habilita la fila de sincronizacion para integrac.'  ,'Enables synchronization queue for integration' ,'om outros sistemas? 1- Sim; 2- Não.','con otros sistemas (1=Si;2=No)','with other systems (1=Yes;2=No)' ,''       , ''         ,''          , '2'        , ''         , ''         , ''         , 'S'		})

	//         {"X7_CAMPO"  ,"X7_SEQUENC"," X7_REGRA"              ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK" ,"X7_ALIAS"	,"X7_ORDEM","X7_CHAVE",	"X7_CONDIC","X7_PROPRI"}
	aAdd(aSX7,{'NYR_PARAM'  ,'001'       ,'J171PDESC(M->NYR_PARAM)','NYR_DESCRI','P'      ,'2'       ,''        , 0        , ''       ,''           , 'S'       } )
	aAdd(aSX7,{'NYR_PARAM'  ,'002'       ,'J171PCONTE(M->NYR_PARAM)','NYR_CONTEU','P'     ,'2'       ,''        , 0        , ''       ,''           , 'S'       } )
	aAdd(aSX7,{'NYR_PARAM'  ,'003'       ,'J171PTipo(M->NYR_PARAM)' ,'NYR_TIPO'  ,'P'     ,'2'       ,''        , 0        , ''       ,''           , 'S'       } )

	//			 X1_GRUPO    ,X1_ORDEM	;X1_PERGUNT				        ;X1_PERSPA					     ;X1_PERENG		                ;X1_VARIAVL;X1_TIPO;X1_TAMANHO;X1_DECIMAL ,X1_PRESEL 	, X1_GSC,X1_VALID	, X1_VAR01 	 , X1_DEF01	, X1_DEFSPA1, X1_DEFENG1, X1_CNT01 	, X1_VAR02	, X1_DEF02 		, "X1_DEFSPA2" 	, X1_DEFENG2, X1_CNT02 	,X1_VAR03, X1_DEF03 , X1_DEFSPA3	, X1_DEFENG3,X1_CNT03,X1_VAR04,X1_DEF04,X1_DEFSPA4,X1_DEFENG4,X1_CNT04,X1_VAR05,X1_DEF05, X1_DEFSPA5, X1_DEFENG5,X1_CNT05,X1_F3 ,X1_PYME,X1_GRPSXG, "X1_HELP" , X1_PICTURE
	aAdd(aSX1,{'JURA170'   , '01'      ,'TODOS os modelos ?'           ,'¿TODOS los modelos ?'          ,'ALL modules ?'               ,'MV_CH1'  ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR01'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '02'      ,'JURA027 - Lanç Tabelado ?'    ,'¿JURA027 - Reg. Estipulado ?'  ,'JURA027 - Fixed Entry ?'     ,'MV_CH2'  ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR02'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '03'      ,'JURA029 - Idioma Faturament ?','¿JURA029 - Idioma Facuración ?','JURA029 - Invoice Language ?','MV_CH3'  ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR03'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '04'      ,'JURA030 - Fecham Período ?'   ,'¿JURA030 - Cierre Período ?'   ,'JURA030 - Period Closing ?'  ,'MV_CH4'  ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR04'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '05'      ,'JURA037 - Tipo de Honorário ?','¿JURA037 - Tipo de Honorario ?','JURA037 - Fee Type ?'        ,'MV_CH5'  ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR05'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '06'      ,'JURA038 - Área Jurídica ?'    ,'¿JURA038 - Área jurídica ?'    ,'JURA038 - Legal Area ?'      ,'MV_CH6'  ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR06'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '07'      ,'JURA039 - Tipos de Atividade ?','¿JURA039 - Tipos de actividad','JURA039 - Types of Activity ?','MV_CH7' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR07'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '08'      ,'JURA040 - Serv Tabelados ?'    ,'¿JURA040 - Serv. Estipulado ?','JURA040 - Fixed Serv ?'       ,'MV_CH8' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR08'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '09'      ,'JURA041 - Tab de Serviços ?'   ,'¿JURA041 - Tab de Servicios ?','JURA041 - Serv Tab ?'         ,'MV_CH9' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR09'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '10'      ,'JURA044 - Tipos de Despesas ?' ,'¿JURA044 - Tipo de gastos ?'  ,'JURA044 - Expense Types ?'    ,'MV_CHA' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR10'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '11'      ,'JURA045 - Tp de Originação ?'  ,'¿JURA045 - Tipo de origen ?'  ,	'JURA045 - Origin Type ?'     ,'MV_CHB' , 'C'   , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR11'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '12'      ,'JURA047 - Tp Tab Serviços ?' ,'¿JURA047 - Tp Tab Servicios ?'  ,'JURA047 - Serv Tab Tp'       ,'MV_CHC' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR12'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '13'      ,'JURA048 - Subárea Jurídica ?' ,'¿JURA048 - Subárea jurídica ?'  ,'JURA048 - Leg Subarea ?'    ,'MV_CHD' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR13'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '14'      ,'JURA049 - Despesa ?'          ,'¿JURA049 - Gastos ?'            ,'JURA049 - Expenses ?'       ,'MV_CHE' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR14'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '15'      ,'JURA050 - Categ Particip ?'    ,'¿JURA050 - Categ Particip. ?'  ,'JURA050 - Particip Categ ?' ,'MV_CHF' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR15'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '16'      ,'JURA057- Docs E-billing ?'     ,'¿JURA057- Docs E-billing ?'    ,'JURA057- Docs E-billing ?' ,'MV_CHG' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR16'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '17'      ,'JURA058- Empresas E-billing ?' ,'¿JURA058- Empresas E-billing ?','JURA058- Comp E-billing ?' ,'MV_CHH' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR17'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '18'      ,'JURA068 - Escritórios ?'       ,'¿JURA068 - Oficinas ?'         ,'JURA068 - Offfices ?'       ,'MV_CHI' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR18'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '19'      ,'JURA070 - Casos ?'             ,'¿JURA070 - Casos ?'            ,'JURA070 - Cases ?'          ,'MV_CHJ' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR19'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '20'      ,'JURA078 - Feriados ?'          ,'¿JURA078 - Feriados ?'          ,'JURA078 - Holidays ?'      ,'MV_CHK' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR20'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '21'      ,'JURA096 - Contratos ?'         ,'¿JURA096 - Contratos ?'         ,'JURA096 - Contracts ?'      ,'MV_CHL' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR21'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '22'      ,'JURA111- Cotações Mensais ?'   ,'¿JURA111- Cotizaciones Mens. ?' ,'JURA111- Monthly Quotation ?','MV_CHM' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR22'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '23'      ,'JURA123 - Localidades ?'       ,'¿JURA123 - Localidades ?'       ,'JURA123 - Location ?'        ,'MV_CHN' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR23'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '24'      ,'JURA144 - Time Sheet ?'       ,'¿JURA144 - Time Sheet ?'        ,'JURA144 - Time Sheet ?'       ,'MV_CHO' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR24'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '25'      ,'JURA148 - Clientes ?'         ,'¿JURA148 - Clientes ?'          ,'JURA148 - Customers ?'        ,'MV_CHP' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR25'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '26'      ,'JURA159 - Participantes ?'    ,'¿JURA159 - Participantes ?'     ,'JURA159 - Participants ?'     ,'MV_CHQ' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR26'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '27'      ,'JURA164 - Tp Prestação Cta ?'  ,'¿JURA164 - Tp Rend. Cta. ?'     ,'JURA164 - Tp Rend Accounts ?','MV_CHR' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR27'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '28'      ,'JURA202 - Pré-faturas ?'      ,'¿JURA202 - Facturas previas ?'   ,'JURA202 - Proforma Invoice ?','MV_CHS' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR28'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '29'      ,'JURA204 - Faturas ?'          ,'¿JURA204 - Facturas ?'           ,'JURA204 - Invoices ?'        ,'MV_CHT' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR29'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '30'      ,'CTBA140 - Moedas ?'           ,'¿CTBA140 - Monedas ?'            ,'CTBA140 - Currencies ?'      ,'MV_CHU' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR30'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '31'      ,'CTBA030 - Grupos Jurídicos ?' ,'¿CTBA030 - Grupos jurídicos ?'   ,'CTBA030 - Legal Groups ?'    ,'MV_CHV' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR31'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '32'      ,'FISA010 - Municípios ?'       ,'¿FISA010 - Municipios ?'         ,'FISA010 - Cities ?'          ,'MV_CHX' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR32'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '33'      ,'JURA194 - Países ?'           ,'¿JURA194 - Países ?'             ,'JURA194 - Countries ?'       ,'MV_CHZ' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR33'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })

	//         {"XB_ALIAS", XB_TIPO, XB_SEQ, XB_COLUNA, XB_DESCRI" , "XB_DESCSPA","XB_DESCENG", "XB_CONTEM"}
	aAdd(aSXB, {'NRK'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA047'} )
	aAdd(aSXB, {'NR1'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA029'} )
	aAdd(aSXB, {'NRA'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA037'} )
	aAdd(aSXB, {'NRB'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA038'} )
	aAdd(aSXB, {'NRB2'    , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA038'} )
	aAdd(aSXB, {'NRBJUR'  , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA038'} )
	aAdd(aSXB, {'NRCCTR'  , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA039'} )
	aAdd(aSXB, {'NRD'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA040'} )
	aAdd(aSXB, {'NRD1'    , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA040'} )
	aAdd(aSXB, {'NRD2'    , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA040'} )
	aAdd(aSXB, {'NRE'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA041'} )
	aAdd(aSXB, {'NRF'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA042'} )
	aAdd(aSXB, {'NRG'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA043'} )
	aAdd(aSXB, {'NR1'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA029'} )
	aAdd(aSXB, {'NRH3'    , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA044'} )
	aAdd(aSXB, {'NRJCTR'  , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA046'} )
	aAdd(aSXB, {'NRN'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA050'} )
	aAdd(aSXB, {'NRN1'    , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA050'} )
	aAdd(aSXB, {'NRX'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA058'} )
	aAdd(aSXB, {'NS7'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA068'} )
	aAdd(aSXB, {'NS7JUR'  , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA068'} )
	aAdd(aSXB, {'NSA'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA071'} )
	aAdd(aSXB, {'NSB'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA072'} )
	aAdd(aSXB, {'NSC'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA073'} )
	aAdd(aSXB, {'NSO'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA084'} )
	aAdd(aSXB, {'NT0NVV'  , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA096'} )
	aAdd(aSXB, {'NTM'     , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA120'} )
	aAdd(aSXB, {'NVENUE'  , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA070'} )
	aAdd(aSXB, {'NVENV4'  , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA070'} )
	aAdd(aSXB, {'NVENVV'  , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA070'} )
	aAdd(aSXB, {'NVENVY'  , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA070'} )
	aAdd(aSXB, {'NVENWF'  , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA070'} )
	aAdd(aSXB, {'JURNRC'  , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA039'} )
	aAdd(aSXB, {'JURNVE'  , '9'    , '01'  , 'AC'     , ' '        , ' '         , ' '        , 'JURA070'} )

ElseIf cAtu == "81" //"Ajustes de Sigla e Código do Participante"

	//aSiX     IND  ,ORD,"CHAVE"                       , "DESCRICAO"	             ,"DESCSPA"          ,"DESCENG"            ,"PROPRI","F3"   ,"NICKNAME","SHOWPESQ
	aAdd(aSIX,{"NRL","1","NRL_FILIAL+NRL_COD+NRL_CAREA", "Código + Cód área"       ,"Codigo + Cod area","Code + Segment Code","S"     ,""      ,""          ,"S"})

	//SX7
	//          {"X7_CAMPO" ,"X7_SEQUENC"," X7_REGRA"       ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS" ,"X7_ORDEM","X7_CHAVE"                      , "X7_CONDIC"           ,"X7_PROPRI"}
	aAdd( aSX7, {'NR6_SIGLA', '002'      , '""'             ,'NR6_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NR6_SIGLA)' , 'S'})
	aAdd( aSX7, {'NR6_SIGLA', '003'      , 'RD0->RD0_CODIGO','NR6_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NR6_SIGLA' , '!EMPTY(M->NR6_SIGLA)', 'S'})
	aAdd( aSX7, {'NR6_SIGLA', '004'      , 'RD0->RD0_NOME'  ,'NR6_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NR6_SIGLA' , '!EMPTY(M->NR6_SIGLA)', 'S'})
	aAdd( aSX7, {'NSD_SIGLA', '002'      , '""'             ,'NSD_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NSD_SIGLA)' , 'S'})
	aAdd( aSX7, {'NSD_SIGLA', '003'      , 'RD0->RD0_CODIGO','NSD_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NSD_SIGLA' , '!EMPTY(M->NSD_SIGLA)', 'S'})
	aAdd( aSX7, {'NSD_SIGLA', '004'      , 'RD0->RD0_NOME'  ,'NSD_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NSD_SIGLA' , '!EMPTY(M->NSD_SIGLA)', 'S'})
	aAdd( aSX7, {'NSD_SIGLA', '005'      , '""'             ,'NSD_CCAT'  , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NSD_SIGLA)' , 'S'})
	aAdd( aSX7, {'NSD_SIGLA', '006'      , '""'             ,'NSD_DCAT'  , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NSD_SIGLA)' , 'S'})
	aAdd( aSX7, {'NT0_SIGLA1','002'      , '""'             ,'NT0_CPART1', 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NT0_SIGLA1)', 'S'})
	aAdd( aSX7, {'NT0_SIGLA1','003'      , 'RD0->RD0_CODIGO','NT0_CPART1', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NT0_SIGLA1', '!EMPTY(M->NT0_SIGLA1)','S'})
	aAdd( aSX7, {'NT0_SIGLA1','004'      , 'RD0->RD0_NOME'  ,'NT0_DPART1', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NT0_SIGLA1', '!EMPTY(M->NT0_SIGLA1)','S'})
	aAdd( aSX7, {'NTL_SIGLA' ,'002'      , '""'             ,'NTL_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NTL_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NTL_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NTL_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NTL_SIGLA' , '!EMPTY(M->NTL_SIGLA)' ,'S'})
	aAdd( aSX7, {'NTL_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NTL_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NTL_SIGLA' , '!EMPTY(M->NTL_SIGLA)' ,'S'})
	aAdd( aSX7, {'NTO_SIGLA' ,'002'      , '""'             ,'NTO_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NTO_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NTO_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NTO_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NTO_SIGLA' , '!EMPTY(M->NTO_SIGLA)' ,'S'})
	aAdd( aSX7, {'NTO_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NTO_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NTO_SIGLA' , '!EMPTY(M->NTO_SIGLA)' ,'S'})
	aAdd( aSX7, {'NTO_SIGLA2','002'      , '""'             ,'NTO_CPART2', 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NTO_SIGLA2)' ,'S'})
	aAdd( aSX7, {'NTO_SIGLA2','003'      , 'RD0->RD0_CODIGO','NTO_CPART2', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NTO_SIGLA2', '!EMPTY(M->NTO_SIGLA2)','S'})
	aAdd( aSX7, {'NTO_SIGLA2','004'      , 'RD0->RD0_NOME'  ,'NTO_DPART2', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NTO_SIGLA2', '!EMPTY(M->NTO_SIGLA2)','S'})
	aAdd( aSX7, {'NTT_SIGLA' ,'002'      , '""'             ,'NTT_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NTT_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NTT_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NTT_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NTT_SIGLA' , '!EMPTY(M->NTT_SIGLA)' ,'S'})
	aAdd( aSX7, {'NTT_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NTT_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NTT_SIGLA' , '!EMPTY(M->NTT_SIGLA)' ,'S'})
	aAdd( aSX7, {'NU9_SIGLA' ,'002'      , '""'             ,'NU9_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NU9_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NU9_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NU9_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NU9_SIGLA' , '!EMPTY(M->NU9_SIGLA)' ,'S'})
	aAdd( aSX7, {'NU9_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NU9_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NU9_SIGLA' , '!EMPTY(M->NU9_SIGLA)' ,'S'})
	aAdd( aSX7, {'NUD_SIGLA' ,'002'      , '""'             ,'NUD_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NUD_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NUD_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NUD_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NUD_SIGLA' , '!EMPTY(M->NUD_SIGLA)' ,'S'})
	aAdd( aSX7, {'NUD_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NUD_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NUD_SIGLA' , '!EMPTY(M->NUD_SIGLA)' ,'S'})
	aAdd( aSX7, {'NUE_SIGLA1','002'      , '""'             ,'NUE_CPART1', 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NUE_SIGLA1)' ,'S'})
	aAdd( aSX7, {'NUE_SIGLA1','003'      , 'RD0->RD0_CODIGO','NUE_CPART1', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NUE_SIGLA1', '!EMPTY(M->NUE_SIGLA1)','S'})
	aAdd( aSX7, {'NUE_SIGLA1','004'      , 'RD0->RD0_NOME'  ,'NUE_DPART1', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NUE_SIGLA1', '!EMPTY(M->NUE_SIGLA1)','S'})
	aAdd( aSX7, {'NUE_SIGLA1','005'      , 'M->NUE_SIGLA1'  ,'NUE_SIGLA2', 'P'     , 'N'     , ''        , 0        ,  ''                            , '!EMPTY(M->NUE_SIGLA1)','S'})
	aAdd( aSX7, {'NUE_SIGLA2','002'      , '""'             ,'NUE_CPART2', 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NUE_SIGLA2)' ,'S'})
	aAdd( aSX7, {'NUE_SIGLA2','003'      , 'RD0->RD0_CODIGO','NUE_CPART2', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NUE_SIGLA2', '!EMPTY(M->NUE_SIGLA2)','S'})
	aAdd( aSX7, {'NUE_SIGLA2','004'      , 'RD0->RD0_NOME'  ,'NUE_DPART2', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NUE_SIGLA2', '!EMPTY(M->NUE_SIGLA2)','S'})
	aAdd( aSX7, {'NUE_SIGLA2','005'      , 'JLimpa()'       ,'NUE_CMOEDA', 'P'     , 'N'     , ''        , 0        ,  ''                            , 'Empty(M->NUE_SIGLA2)' ,'S'})
	aAdd( aSX7, {'NUH_SIGLA' ,'002'      , '""'             ,'NUH_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NUH_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NUH_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NUH_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NUH_SIGLA' , '!EMPTY(M->NUH_SIGLA)' ,'S'})
	aAdd( aSX7, {'NUH_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NUH_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NUH_SIGLA' , '!EMPTY(M->NUH_SIGLA)' ,'S'})
	aAdd( aSX7, {'NUK_SIGLA' ,'002'      , '""'             ,'NUK_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NUK_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NUK_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NUK_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NUK_SIGLA' , '!EMPTY(M->NUK_SIGLA)' ,'S'})
	aAdd( aSX7, {'NUK_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NUK_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NUK_SIGLA' , '!EMPTY(M->NUK_SIGLA)' ,'S'})
	aAdd( aSX7, {'NV0_SIGLA' ,'002'      , '""'             ,'NV0_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NV0_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NV0_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NV0_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NV0_SIGLA' , '!EMPTY(M->NV0_SIGLA)' ,'S'})
	aAdd( aSX7, {'NV0_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NV0_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NV0_SIGLA' , '!EMPTY(M->NV0_SIGLA)' ,'S'})
	aAdd( aSX7, {'NV0_SIGLA' ,'005'      , '""'             ,'NV0_DCAT1' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NV0_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NV0_SIGLA' ,'006'      , '""'             ,'NV0_VALOR1', 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NV0_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NV2_SIGLA' ,'002'      , '""'             ,'NV2_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NV2_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NV2_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NV2_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NV2_SIGLA' , '!EMPTY(M->NV2_SIGLA)' ,'S'})
	aAdd( aSX7, {'NV2_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NV2_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NV2_SIGLA' , '!EMPTY(M->NV2_SIGLA)' ,'S'})
	aAdd( aSX7, {'NV2_SIGLA' ,'005'      , '""'             ,'NV2_DCAT1' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NV2_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NV2_SIGLA' ,'006'      , '""'             ,'NV2_VALOR1', 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NV2_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NV2_SIGLA' ,'007'      , "JURA070VL0('NV2')",'NV2_VALOR1','P'    , 'N'     , ''        , 0        ,  ''                            , ''                     ,'S'})
	aAdd( aSX7, {'NV2_SIGLA' ,'008'      , 'J70GATDCAT("NV2")','NV2_DCAT1', 'P'    , 'N'     , ''        , 0        ,  ''                            , ''                     ,'S'})
	aAdd( aSX7, {'NV4_SIGLA' ,'002'      , '""'             ,'NV4_CPART' ,  'P'    , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NV4_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NV4_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NV4_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NV4_SIGLA' , '!EMPTY(M->NV4_SIGLA)' ,'S'})
	aAdd( aSX7, {'NV4_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NV4_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NV4_SIGLA' , '!EMPTY(M->NV4_SIGLA)' ,'S'})
	aAdd( aSX7, {'NVE_SIGLA1','002'      , '""'             ,'NVE_CPART1', 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NVE_SIGLA1)' ,'S'})
	aAdd( aSX7, {'NVE_SIGLA1','003'      , 'RD0->RD0_CODIGO','NVE_CPART1', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NVE_SIGLA1', '!EMPTY(M->NVE_SIGLA1)','S'})
	aAdd( aSX7, {'NVE_SIGLA1','004'      , 'RD0->RD0_NOME'  ,'NVE_DPART1', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NVE_SIGLA1', '!EMPTY(M->NVE_SIGLA1)','S'})
	aAdd( aSX7, {'NVE_SIGLA2','002'      , '""'             ,'NVE_CPART2', 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NVE_SIGLA2)' ,'S'})
	aAdd( aSX7, {'NVE_SIGLA2','003'      , 'RD0->RD0_CODIGO','NVE_CPART2', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NVE_SIGLA2', '!EMPTY(M->NVE_SIGLA2)','S'})
	aAdd( aSX7, {'NVE_SIGLA2','004'      , 'RD0->RD0_NOME'  ,'NVE_DPART2', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NVE_SIGLA2', '!EMPTY(M->NVE_SIGLA2)','S'})
	aAdd( aSX7, {'NVE_SIGLA3','002'      , '""'             ,'NVE_CPART3', 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NVE_SIGLA3)' ,'S'})
	aAdd( aSX7, {'NVE_SIGLA3','003'      , 'RD0->RD0_CODIGO','NVE_CPART3', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NVE_SIGLA3', '!EMPTY(M->NVE_SIGLA3)','S'})
	aAdd( aSX7, {'NVE_SIGLA3','004'      , 'RD0->RD0_NOME'  ,'NVE_DPART3', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NVE_SIGLA3', '!EMPTY(M->NVE_SIGLA3)','S'})
	aAdd( aSX7, {'NVE_SIGLA4','002'      , '""'             ,'NVE_CPART4', 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NVE_SIGLA4)' ,'S'})
	aAdd( aSX7, {'NVE_SIGLA4','003'      , 'RD0->RD0_CODIGO','NVE_CPART4', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NVE_SIGLA4', '!EMPTY(M->NVE_SIGLA4)','S'})
	aAdd( aSX7, {'NVE_SIGLA4','004'      , 'RD0->RD0_NOME'  ,'NVE_DPART4', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NVE_SIGLA4', '!EMPTY(M->NVE_SIGLA4)','S'})
	aAdd( aSX7, {'NVF_SIGLA' ,'002'      , '""'             ,'NVF_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NVF_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NVF_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NVF_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NVF_SIGLA' , '!EMPTY(M->NVF_SIGLA)' ,'S'})
	aAdd( aSX7, {'NVF_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NVF_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NVF_SIGLA' , '!EMPTY(M->NVF_SIGLA)' ,'S'})
	aAdd( aSX7, {'NVV_SIGLA1','002'      , '""'             ,'NVV_CPART1', 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NVV_SIGLA1)' ,'S'})
	aAdd( aSX7, {'NVV_SIGLA1','003'      , 'RD0->RD0_CODIGO','NVV_CPART1', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NVV_SIGLA1', '!EMPTY(M->NVV_SIGLA1)','S'})
	aAdd( aSX7, {'NVV_SIGLA1','004'      , 'RD0->RD0_NOME'  ,'NVV_DPART1', 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NVV_SIGLA1', '!EMPTY(M->NVV_SIGLA1)','S'})
	aAdd( aSX7, {'NVY_SIGLA' ,'002'      , '""'             ,'NVY_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NVY_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NVY_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NVY_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NVY_SIGLA' , '!EMPTY(M->NVY_SIGLA)' ,'S'})
	aAdd( aSX7, {'NVY_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NVY_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NVY_SIGLA' , '!EMPTY(M->NVY_SIGLA)' ,'S'})
	aAdd( aSX7, {'NW2_SIGLA' ,'002'      , '""'             ,'NW2_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NW2_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NW2_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NW2_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NW2_SIGLA' , '!EMPTY(M->NW2_SIGLA)' ,'S'})
	aAdd( aSX7, {'NW2_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NW2_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NW2_SIGLA' , '!EMPTY(M->NW2_SIGLA)' ,'S'})
	aAdd( aSX7, {'NWM_SIGLA' ,'002'      , '""'             ,'NWM_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NWM_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NWM_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NWM_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NWM_SIGLA' , '!EMPTY(M->NWM_SIGLA)' ,'S'})
	aAdd( aSX7, {'NWM_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NWM_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NWM_SIGLA' , '!EMPTY(M->NWM_SIGLA)' ,'S'})
	aAdd( aSX7, {'NWN_SIGLA' ,'002'      , '""'             ,'NWN_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NWN_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NWN_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NWN_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NWN_SIGLA' , '!EMPTY(M->NWN_SIGLA)' ,'S'})
	aAdd( aSX7, {'NWN_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NWN_SIGLA' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NWN_SIGLA' , '!EMPTY(M->NWN_SIGLA)' ,'S'})
	aAdd( aSX7, {'NX0_SIGLA' ,'002'      , '""'             ,'NX0_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NX0_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NX0_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NX0_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NX0_SIGLA' , '!EMPTY(M->NX0_SIGLA)' ,'S'})
	aAdd( aSX7, {'NX0_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NX0_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NX0_SIGLA' , '!EMPTY(M->NX0_SIGLA)' ,'S'})
	aAdd( aSX7, {'NX1_SIGLA' ,'002'      , '""'             ,'NX1_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NX1_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NX1_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NX1_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NX1_SIGLA' , '!EMPTY(M->NX1_SIGLA)' ,'S'})
	aAdd( aSX7, {'NX1_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NX1_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NX1_SIGLA' , '!EMPTY(M->NX1_SIGLA)' ,'S'})
	aAdd( aSX7, {'NX4_SIGLA' ,'002'      , '""'             ,'NX4_CPART' , 'P'     , 'N'     , ''        , 0        ,  ''                            , 'EMPTY(M->NX4_SIGLA)'  ,'S'})
	aAdd( aSX7, {'NX4_SIGLA' ,'003'      , 'RD0->RD0_CODIGO','NX4_CPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NX4_SIGLA' , '!EMPTY(M->NX4_SIGLA)' ,'S'})
	aAdd( aSX7, {'NX4_SIGLA' ,'004'      , 'RD0->RD0_NOME'  ,'NX4_DPART' , 'P'     , 'S'     , 'RD0'     , 9        ,  'xFilial("RD0")+M->NX4_SIGLA' , '!EMPTY(M->NX4_SIGLA)' ,'S'})

	//SX3
	CMPUpdField( "SX3", 2, "NR6_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NR6_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NR6_SIGLA'),9).And.JURRD0('NR6MASTER','NR6_SIGLA','1',.T.))")
	CMPUpdField( "SX3", 2, "NR6_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NR6_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NR6_CPART", "X3_RESERV", Chr(158) + Chr(128) )
	CMPUpdField( "SX3", 2, "NR6_CPART", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NR6_CPART'),1).And.JURRD0('NR6MASTER','NR6_CPART','1')),.T.)")
	CMPUpdField( "SX3", 2, "NR6_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NR6_CPART", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NR6_DPART", "X3_RESERV", Chr(158) + Chr(65) )
	CMPUpdField( "SX3", 2, "NR6_DPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NR6_DPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NSD_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NSD_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NSD_SIGLA'),9).And.JURRD0('NSDDETAIL','NSD_SIGLA','1',.T.))")
	CMPUpdField( "SX3", 2, "NSD_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NSD_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NSD_CPART", "X3_RESERV", Chr(150) + Chr(128) )
	CMPUpdField( "SX3", 2, "NSD_CPART", "X3_VALID" , "JurVldPart('NSD_CPART')")
	CMPUpdField( "SX3", 2, "NSD_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NSD_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NT0_SIGLA1", "X3_RESERV", Chr(134) + Chr(128) )
	CMPUpdField( "SX3", 2, "NT0_SIGLA1", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NT0_SIGLA1'),9).And.JURRD0('NT0MASTER','NT0_SIGLA1','3',.T.))")
	CMPUpdField( "SX3", 2, "NT0_SIGLA1", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NT0_SIGLA1", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NT0_CPART1", "X3_RESERV", Chr(158) + Chr(128) )
	CMPUpdField( "SX3", 2, "NT0_CPART1", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NT0_CPART1'),1).And.JURRD0('NT0MASTER','NT0_CPART1','3')),.T.)")
	CMPUpdField( "SX3", 2, "NT0_CPART1", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NT0_CPART1", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NTL_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NTL_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NTL_SIGLA'),9).And.JURRD0('NTLMASTER','NTL_SIGLA','1',.T.))")
	CMPUpdField( "SX3", 2, "NTL_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NTL_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NTL_CPART", "X3_RESERV", Chr(150) + Chr(128) )
	CMPUpdField( "SX3", 2, "NTL_CPART", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NTL_CPART'),1).And.JURRD0('NTLMASTER','NTL_CPART','1')),.T.)")
	CMPUpdField( "SX3", 2, "NTL_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NTL_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NTO_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NTO_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NTO_SIGLA'),9).And.JURRD0('NTOMASTER','NTO_SIGLA','1',.T.))")
	CMPUpdField( "SX3", 2, "NTO_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NTO_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NTO_CPART", "X3_RESERV", Chr(150) + Chr(128) )
	CMPUpdField( "SX3", 2, "NTO_CPART", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NTO_CPART'),1).And.JURRD0('NTOMASTER','NTO_CPART','1')),.T.)")
	CMPUpdField( "SX3", 2, "NTO_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NTO_CPART", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NTO_SIGLA2", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NTO_SIGLA2", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NTO_SIGLA2'),9).And.JURRD0('NTOMASTER','NTO_SIGLA2','1',.T.))")
	CMPUpdField( "SX3", 2, "NTO_SIGLA2", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NTO_SIGLA2", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NTO_CPART2", "X3_RESERV", Chr(150) + Chr(128) )
	CMPUpdField( "SX3", 2, "NTO_CPART2", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NTO_CPART2'),1).And.JURRD0('NTOMASTER','NTO_CPART2','1')),.T.)")
	CMPUpdField( "SX3", 2, "NTO_CPART2", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NTO_CPART2", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NTT_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NTT_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NTT_SIGLA'),9).And.JURRD0('NTTDETAIL','NTT_SIGLA','1',.T.))")
	CMPUpdField( "SX3", 2, "NTT_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NTT_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NTT_CPART", "X3_RESERV", Chr(150) + Chr(128) )
	CMPUpdField( "SX3", 2, "NTT_CPART", "X3_VALID" , "JurVldPart('NTT_CPART')")
	CMPUpdField( "SX3", 2, "NTT_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NTT_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NU9_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NU9_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NU9_SIGLA'),9).And.JURRD0('NU9DETAIL','NU9_SIGLA',JA148TPORI(),.T.))")
	CMPUpdField( "SX3", 2, "NU9_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NU9_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NU9_CPART", "X3_RESERV", Chr(150) + Chr(128) )
	CMPUpdField( "SX3", 2, "NU9_CPART", "X3_VALID" , "JurVldPart('NU9_CPART')")
	CMPUpdField( "SX3", 2, "NU9_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NU9_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NUD_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NUD_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NUD_SIGLA'),9).And.JURRD0('NUDDETAIL','NUD_SIGLA','1',.T.))")
	CMPUpdField( "SX3", 2, "NUD_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NUD_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NUD_CPART", "X3_RESERV", Chr(150) + Chr(128) )
	CMPUpdField( "SX3", 2, "NUD_CPART", "X3_VALID" , "JurVldPart('NUD_CPART')")
	CMPUpdField( "SX3", 2, "NUD_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NUD_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NUE_SIGLA1", "X3_RESERV", Chr(134) + Chr(128) )
	CMPUpdField( "SX3", 2, "NUE_SIGLA1", "X3_VALID" , 'Vazio().Or.JurVldPart("NUE_SIGLA1")')
	CMPUpdField( "SX3", 2, "NUE_SIGLA1", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NUE_SIGLA1", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NUE_CPART1", "X3_RESERV", Chr(158) + Chr(128) )
	CMPUpdField( "SX3", 2, "NUE_CPART1", "X3_VALID" , 'Vazio().Or.Iif(JurIsRest(),(JA144VLCPO("NUE_CPART1").And.JurVldPart("NUE_CPART1")), .T.)')
	CMPUpdField( "SX3", 2, "NUE_CPART1", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NUE_CPART1", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NUE_SIGLA2", "X3_RESERV", Chr(134) + Chr(128) )
	CMPUpdField( "SX3", 2, "NUE_SIGLA2", "X3_VALID" , 'Vazio().Or.JurVldPart("NUE_SIGLA2")')
	CMPUpdField( "SX3", 2, "NUE_SIGLA2", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NUE_SIGLA2", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NUE_CPART2", "X3_RESERV", Chr(158) + Chr(128) )
	CMPUpdField( "SX3", 2, "NUE_CPART2", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(JA144VLCPO('NUE_CPART2').AND.JA202VAL('NUE_CPART2').And.JurVldPart('NUE_CPART2')), .T.)")
	CMPUpdField( "SX3", 2, "NUE_CPART2", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NUE_CPART2", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NUH_SIGLA", "X3_RESERV", Chr(134) + Chr(128) )
	CMPUpdField( "SX3", 2, "NUH_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NUH_SIGLA'),9).And.JURRD0('NUHMASTER','NUH_SIGLA','3',.T.))")
	CMPUpdField( "SX3", 2, "NUH_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NUH_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NUH_CPART", "X3_RESERV", Chr(150) + Chr(128) )
	CMPUpdField( "SX3", 2, "NUH_CPART", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NUH_CPART'),1).And.JURRD0('NUHMASTER','NUH_CPART','3')),.T.)")
	CMPUpdField( "SX3", 2, "NUH_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NUH_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NUK_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NUK_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NUK_SIGLA'),9).And.JURRD0('NUKDETAIL','NUK_SIGLA','1',.T.))")
	CMPUpdField( "SX3", 2, "NUK_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NUK_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NUK_CPART", "X3_RESERV", Chr(150) + Chr(128) )
	CMPUpdField( "SX3", 2, "NUK_CPART", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NUK_CPART'),1).And.JURRD0('NUKDETAIL','NUK_CPART','1')), .T.)")
	CMPUpdField( "SX3", 2, "NUK_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NUK_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NV0_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NV0_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NV0_SIGLA'),9).And.JURRD0('NV0DETAIL','NV0_SIGLA','1',.T.))")
	CMPUpdField( "SX3", 2, "NV0_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NV0_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NV0_CPART", "X3_RESERV", Chr(150) + Chr(128) )
	CMPUpdField( "SX3", 2, "NV0_CPART", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NV0_CPART'),1).And.JURRD0('NV0DETAIL','NV0_CPART','1')), .T.)")
	CMPUpdField( "SX3", 2, "NV0_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NV0_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NV2_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NV2_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NV2_SIGLA'),9).And.JURRD0('NV2DETAIL','NV2_SIGLA','1',.T.))")
	CMPUpdField( "SX3", 2, "NV2_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NV2_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NV2_CPART", "X3_RESERV", Chr(150) + Chr(128) )
	CMPUpdField( "SX3", 2, "NV2_CPART", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NV2_CPART'),1).And.JURRD0('NV2DETAIL','NV2_CPART','1')), .T.)")
	CMPUpdField( "SX3", 2, "NV2_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NV2_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NV4_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NV4_SIGLA", "X3_VALID" , 'Vazio().OR.JurVldPart("NV4_SIGLA")')
	CMPUpdField( "SX3", 2, "NV4_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NV4_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NV4_CPART", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NV4_CPART", "X3_VALID" , 'Vazio().Or.Iif(JurIsRest(),JurVldPart("NV4_CPART"), .T.)')
	CMPUpdField( "SX3", 2, "NV4_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NV4_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NVE_SIGLA1", "X3_RESERV", Chr(134) + Chr(128) )
	CMPUpdField( "SX3", 2, "NVE_SIGLA1", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NVE_SIGLA1'),9).And.JURRD0('NVEMASTER','NVE_SIGLA1','3',.T.))")
	CMPUpdField( "SX3", 2, "NVE_SIGLA1", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NVE_SIGLA1", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NVE_CPART1", "X3_RESERV", Chr(150) + Chr(128) )
	CMPUpdField( "SX3", 2, "NVE_CPART1", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NVE_CPART1'),1).And.JURRD0('NVEMASTER','NVE_CPART1','3')),.T.)")
	CMPUpdField( "SX3", 2, "NVE_CPART1", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NVE_CPART1", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NVE_SIGLA2", "X3_RESERV", Chr(134) + Chr(128) )
	CMPUpdField( "SX3", 2, "NVE_SIGLA2", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',M->NVE_SIGLA2,9).AND.JURRD0('NVEMASTER','NVE_SIGLA2','1',.T.))")
	CMPUpdField( "SX3", 2, "NVE_SIGLA2", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NVE_SIGLA2", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NVE_CPART2", "X3_RESERV", Chr(150) + Chr(128) )
	CMPUpdField( "SX3", 2, "NVE_CPART2", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',M->NVE_CPART2,1).AND.JURRD0('NVEMASTER','NVE_CPART2','1')),.T.)")
	CMPUpdField( "SX3", 2, "NVE_CPART2", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NVE_CPART2", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NVE_SIGLA3", "X3_RESERV", Chr(134) + Chr(128) )
	CMPUpdField( "SX3", 2, "NVE_SIGLA3", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NVE_SIGLA3'),9).And.Posicione('RD0',9,xFilial('RD0')+M->NVE_SIGLA3,'RD0_TPJUR')=='1')")
	CMPUpdField( "SX3", 2, "NVE_SIGLA3", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NVE_SIGLA3", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NVE_CPART3", "X3_RESERV", Chr(150) + Chr(128) )
	CMPUpdField( "SX3", 2, "NVE_CPART3", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',M->NVE_CPART3,1).AND.Posicione('RD0',1,xFilial('RD0')+M->NVE_CPART3,'RD0_TPJUR')=='1')")
	CMPUpdField( "SX3", 2, "NVE_CPART3", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NVE_CPART3", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NVE_SIGLA4", "X3_RESERV", Chr(134) + Chr(128) )
	CMPUpdField( "SX3", 2, "NVE_SIGLA4", "X3_VALID" , "Vazio().OR.(ExistCpo('RD0',FWFLDGET('NVE_SIGLA4'),9).AND.Posicione('RD0',9,xFilial('RD0')+M->NVE_SIGLA4,'RD0_TPJUR')=='1')")
	CMPUpdField( "SX3", 2, "NVE_SIGLA4", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NVE_SIGLA4", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NVE_CPART4", "X3_RESERV", Chr(150) + Chr(128) )
	CMPUpdField( "SX3", 2, "NVE_CPART4", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',M->NVE_CPART4,1).AND.Posicione('RD0',1,xFilial('RD0')+M->NVE_CPART4,'RD0_TPJUR')=='1')")
	CMPUpdField( "SX3", 2, "NVE_CPART4", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NVE_CPART4", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NVF_SIGLA", "X3_RESERV", Chr(132) + Chr(65) )
	CMPUpdField( "SX3", 2, "NVF_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NVF_SIGLA'),9).And.JURRD0('NVFDETAIL','NVF_SIGLA','1',.T.))")
	CMPUpdField( "SX3", 2, "NVF_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NVF_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NVF_CPART", "X3_RESERV", Chr(150) + Chr(65) )
	CMPUpdField( "SX3", 2, "NVF_CPART", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NVF_CPART'),1).And.JURRD0('NVFDETAIL','NVF_CPART','1')), .T.)")
	CMPUpdField( "SX3", 2, "NVF_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NVF_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NVV_SIGLA1", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NVV_SIGLA1", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NVV_SIGLA1'),9).And.JURRD0('NVVMASTERCAB','NVV_SIGLA1','3',.T.))")
	CMPUpdField( "SX3", 2, "NVV_SIGLA1", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NVV_SIGLA1", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NVV_CPART1", "X3_RESERV", Chr(158) + Chr(128) )
	CMPUpdField( "SX3", 2, "NVV_CPART1", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NVV_CPART1'),1).And.JURRD0('NVVMASTERCAB','NVV_CPART1','3')),.T.)")
	CMPUpdField( "SX3", 2, "NVV_CPART1", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NVV_CPART1", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NVY_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NVY_SIGLA", "X3_VALID" , 'Vazio().OR.JurVldPart("NVY_SIGLA")')
	CMPUpdField( "SX3", 2, "NVY_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NVY_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NVY_CPART", "X3_RESERV", Chr(158) + Chr(128) )
	CMPUpdField( "SX3", 2, "NVY_CPART", "X3_VALID" , 'Vazio().Or.Iif(JurIsRest(),JurVldPart("NVY_CPART"), .T.)')
	CMPUpdField( "SX3", 2, "NVY_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NVY_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NW2_SIGLA", "X3_RESERV", Chr(134) + Chr(128) )
	CMPUpdField( "SX3", 2, "NW2_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NW2_SIGLA'),9).And.JURRD0('NW2MASTER','NW2_SIGLA','3',.T.))")
	CMPUpdField( "SX3", 2, "NW2_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NW2_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NW2_CPART", "X3_RESERV", Chr(134) + Chr(128) )
	CMPUpdField( "SX3", 2, "NW2_CPART", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NW2_CPART'),1).And.JURRD0('NW2MASTER','NW2_CPART','3')), .T.)")
	CMPUpdField( "SX3", 2, "NW2_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NW2_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NWM_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NWM_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NWM_SIGLA'),9).And.JURRD0('NWMMASTER','NWM_SIGLA','1',.T.))")
	CMPUpdField( "SX3", 2, "NWM_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NWM_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NWM_CPART", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NWM_CPART", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NWM_CPART'),1).And.JURRD0('NWMMASTER','NWM_CPART','1')), .T.)")
	CMPUpdField( "SX3", 2, "NWM_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NWM_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NWN_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NWN_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NWN_SIGLA'),9).And.JURRD0('NWNDETAIL','NWN_SIGLA','1',.T.))")
	CMPUpdField( "SX3", 2, "NWN_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NWN_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NWN_CPART", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NWN_CPART", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NWN_CPART'),1).And.JURRD0('NWNDETAIL','NWN_CPART','1')), .T.)")
	CMPUpdField( "SX3", 2, "NWN_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NWN_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NX0_SIGLA", "X3_RESERV", Chr(134) + Chr(65) )
	CMPUpdField( "SX3", 2, "NX0_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NX0_SIGLA'),9).And.JURRD0('NX0MASTER','NX0_SIGLA','1',.T.))")
	CMPUpdField( "SX3", 2, "NX0_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NX0_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NX0_CPART", "X3_RESERV", Chr(158) + Chr(65) )
	CMPUpdField( "SX3", 2, "NX0_CPART", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NX0_CPART'),1).And.JURRD0('NX0MASTER','NX0_CPART','1')), .T.)")
	CMPUpdField( "SX3", 2, "NX0_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NX0_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NX1_SIGLA", "X3_RESERV", Chr(134) + Chr(128) )
	CMPUpdField( "SX3", 2, "NX1_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NX1_SIGLA'),9).And.JURRD0('NX1DETAIL','NX1_SIGLA','3',.T.))")
	CMPUpdField( "SX3", 2, "NX1_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NX1_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NX1_CPART", "X3_RESERV", Chr(158) + Chr(128) )
	CMPUpdField( "SX3", 2, "NX1_CPART", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NX1_CPART'),1).And.JURRD0('NX1DETAIL','NX1_CPART','3')),.T.)")
	CMPUpdField( "SX3", 2, "NX1_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NX1_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NX2_SIGLA", "X3_RESERV", Chr(134) + Chr(128) )
	CMPUpdField( "SX3", 2, "NX2_SIGLA", "X3_VALID" , "")
	CMPUpdField( "SX3", 2, "NX2_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NX2_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NX2_CPART", "X3_RESERV", Chr(159) + Chr(192) )
	CMPUpdField( "SX3", 2, "NX2_CPART", "X3_VALID" , "")
	CMPUpdField( "SX3", 2, "NX2_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NX2_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NX4_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NX4_SIGLA", "X3_VALID" , "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NX4_SIGLA'),9).And.JURRD0('NX4DETAIL','NX4_SIGLA','3',.T.))")
	CMPUpdField( "SX3", 2, "NX4_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NX4_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NX4_CPART", "X3_RESERV", Chr(158) + Chr(128) )
	CMPUpdField( "SX3", 2, "NX4_CPART", "X3_VALID" , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NX4_CPART'),1).And.JURRD0('NX4DETAIL','NX4_CPART','3')), .T.)")
	CMPUpdField( "SX3", 2, "NX4_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NX4_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NXA_SIGLA", "X3_RESERV", Chr(134) + Chr(65) )
	CMPUpdField( "SX3", 2, "NXA_SIGLA", "X3_VALID" , "")
	CMPUpdField( "SX3", 2, "NXA_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NXA_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NXA_CPART", "X3_RESERV", Chr(159) + Chr(192) )
	CMPUpdField( "SX3", 2, "NXA_CPART", "X3_VALID" , "")
	CMPUpdField( "SX3", 2, "NXA_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NXA_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NXD_SIGLA", "X3_RESERV", Chr(132) + Chr(128) )
	CMPUpdField( "SX3", 2, "NXD_SIGLA", "X3_VALID" , "Vazio().OR.(ExistCpo('RD0',FWFLDGET('NXD_SIGLA'),9).AND.Posicione('RD0',9,xFilial('RD0')+M->NXD_SIGLA,'RD0_TPJUR')=='1')")
	CMPUpdField( "SX3", 2, "NXD_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NXD_SIGLA", "X3_USADO", X3_UOB )
	CMPUpdField( "SX3", 2, "NXD_CPART", "X3_RESERV", Chr(159) + Chr(128) )
	CMPUpdField( "SX3", 2, "NXD_CPART", "X3_VALID" , "Vazio().OR.(ExistCpo('RD0',FWFLDGET('NXD_CPART'),1).AND.Posicione('RD0',1,xFilial('RD0')+M->NXD_CPART,'RD0_TPJUR')=='1')")
	CMPUpdField( "SX3", 2, "NXD_CPART", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NXD_CPART", "X3_USADO", X3_UOB )

	CMPUpdField( "SX3", 2, "NW2_SIGLA", "X3_RELACAO", "IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NW2->NW2_CPART,'RD0_SIGLA'),'')" )
	CMPUpdField( "SX3", 2, "NW2_SIGLA", "X3_OBRIGAT", "" )
	CMPUpdField( "SX3", 2, "NW2_SIGLA", "X3_USADO", X3_UOB )

ElseIf cAtu == "82" //"Integração Legal Desk - Tela de Revisão de Pré-fatura."

	//         "X6_FIL"         ,"X6_VAR"     ,"X6_TIPO"  ,"X6_DESCRIC"                                   		  ,"X6_DSCSPA"                                         	,"X6_DSCENG"                                    	,"X6_DESC1"                                                ,"X6_DSCSPA1"                     ,"X6_DSCENG1"                     ,"X6_DESC2"                      ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
	aAdd(aSX6,{xFilial("SX6")  ,'MV_JREVILD' ,'C'         ,'Utiliza a tela de Revisão de Pré-fatura do sistema'    ,''                                                    ,''                                             ,' Legal Desk? (1-Sim; 2-Não)'                             ,''                                , ''                              ,''                             , ''         , ''        , '2'         , ''        , ''          , 'S'       , 'S'     })
	aAdd(aSX6,{xFilial("SX6")  ,'MV_JDESCMX' ,'N'         ,'Percentual máximo de desconto por caso.'               ,''                                                    ,''                                             ,''                                                        ,''                                , ''                              ,''                             , ''         , ''        , ''          , ''        , ''          , 'S'       , 'S'     })
	aAdd(aSX6,{xFilial("SX6")  ,'MV_JPFORIG' ,'C'         ,'Indica se deve ser armazenado um arquivo .pdf da '     ,''                                                    ,''                                             ,'pré-fatura no momento da emissão e este não será'        ,''                                , ''                              ,' substituído. (1-Sim; 2-Não)' , ''         , ''        , '2'         , ''        , ''          , 'S'       , 'S'     })

	//			 X1_GRUPO    ,X1_ORDEM	;X1_PERGUNT				        ;X1_PERSPA					     ;X1_PERENG		                ;X1_VARIAVL;X1_TIPO;X1_TAMANHO;X1_DECIMAL ,X1_PRESEL 	, X1_GSC,X1_VALID	, X1_VAR01 	 , X1_DEF01	, X1_DEFSPA1, X1_DEFENG1, X1_CNT01 	, X1_VAR02	, X1_DEF02 		, "X1_DEFSPA2" 	, X1_DEFENG2, X1_CNT02 	,X1_VAR03, X1_DEF03 , X1_DEFSPA3	, X1_DEFENG3,X1_CNT03,X1_VAR04,X1_DEF04,X1_DEFSPA4,X1_DEFENG4,X1_CNT04,X1_VAR05,X1_DEF05, X1_DEFSPA5, X1_DEFENG5,X1_CNT05,X1_F3 ,X1_PYME,X1_GRPSXG, "X1_HELP" , X1_PICTURE
	aAdd(aSX1,{'JURA170'   , '34'      ,'JURA073 - Tp Retorno?'         ,'JURA073 - Tp Retorno?'       ,'JURA073 - Tp Retorno?'       ,'MV_CHW' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR34'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })

	// SX3      "ARQ","ORD","CAMPO"     ,"TIPO","TAM"  ,"DEC","TITULO"     ,"TITSPA" ,"TITENG"  ,"DESCRIC"                      ,"DESCSPA"  ,"DESCENG"   ,"PICTURE"   ,"VALID"                                                                                                                ,"USADO"   ,"RELACAO"                                                                           ,"F3"      ,"NIVEL","RESERV"    ,"CHECK"	,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX"                                                                                                                  , "CBOXSPA"                 ,   "CBOXENG"                 ,    "PICTVAR","WHEN","INIBRW"                                                          ,"GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
	aAdd(aSX3, {'NSC','04' ,'NSC_RESTRI','C'   , 1    , 0   ,'Restrição?' ,''       ,''        ,'Restrição?'                   ,''         ,''          ,''          , 'Pertence("12")'                                                                                                      ,X3_UOB    , '"2"'                                                                              , ''       , 1     , X3_UnOB_R  , ''        , ''      , 'S'   , 'N'     , 'A'      , 'R'     , ''      , ''      , '1=Sim;2=Não'                                                                                                         , ''                        ,   ''                        ,    ''       , ''   , ""                                                              , ''     , ''       , 'S'    , ''      ,'' })
	aAdd(aSX3, {'NVE','21' ,'NVE_SIGLA5','C'   , 5    , 0   ,'Sig Sócio'  ,''       ,''        ,'Sigla Sócio Responsável'      ,''         ,''          ,''          , "Vazio().Or.(ExistCpo('RD0',M->NVE_SIGLA5,9).AND.JURRD0('NVEMASTER','NVE_SIGLA5','3',.T.))"                           ,X3_UOB    , "IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NVE->NVE_CPART5,'RD0_SIGLA'),'')"     , 'RD0REV' , 1     , X3_nU_R    , ''        , 'S'     , 'S'   , 'S'     , 'A'      , 'V'     , ''      , ''      , ''                                                                                                                    , ''                        ,   ''                        ,    ''       , ''   , "Posicione('RD0',1,xFilial('RD0')+NVE->NVE_CPART5,'RD0_SIGLA')" , '073'  , '1'      , 'S'    , ''      ,'' })
	aAdd(aSX3, {'NVE','22' ,'NVE_CPART5','C'   , 6    , 0   ,'Cód Sócio'  ,''       ,''        ,'Código Sócio Responsável'     ,''         ,''          ,''          , "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NVE_CPART5'),1).And.JURRD0('NVEMASTER','NVE_CPART5','3')),.T.)" ,X3_UOB    , ''                                                                                 , 'RD0REV' , 1     , X3_UnOB_R  , ''        , 'S'     , 'S'   , 'S'     , 'A'      , 'R'     , ''      , ''      , ''                                                                                                                    , ''                        ,   ''                        ,    ''       , ''   , "Posicione('RD0',1,xFilial('RD0')+NVE->NVE_CPART5,'RD0_SIGLA')" , ''     , '1'      , 'S'    , ''      ,'' })
	aAdd(aSX3, {'NVE','23' ,'NVE_DPART5','C'   , 30   , 0   ,'Nome Sócio' ,''       ,''        ,'Nome do Sócio Responsável'    ,''         ,''          ,''          , ''                                                                                                                    ,X3_UOB    , 'IF(!INCLUI,GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+NVE->NVE_CPART5,1,"")  ,"")', ''       , 1     , X3_UnOB_R  , ''        , 'S'     , 'S'   , 'S'     , 'V'      , 'V'     , ''      , ''      , ''                                                                                                                    , ''                        ,   ''                        ,    ''       , ''   , "GETADVFVAL('RD0','RD0_NOME',  xFilial('RD0')+NVE->NVE_CPART5)" , ''     , '1'      , 'S'    , ''      ,'' })
	aAdd(aSX3, {'NX1','11' ,'NX1_SITREV','C'   , 1    , 0   ,'Revisado?'   ,''      ,''        ,'Caso Revisado?'               ,''         ,''          ,''          , 'Pertence("123")'                                                                                                     ,X3_UOB    , '"2"'                                                                              , ''       , 1     , X3_UnOB_R  , ''        , 'S'     , 'S'   , 'S'     , 'A'      , 'R'     , ''      , ''      , '1=Sim;2=Não;3=Parcialmente'                                                                                          , ''                        ,   ''                        ,    ''       , ''   , ""                                                              , ''     , ''       , 'S'    , ''      ,'' })
	aAdd(aSX3, {'NX1','15' ,'NX1_RETREV','C'   , 4    , 0   ,'Retorno Revi',''      ,''        ,'Retorno da Revisão'           ,''         ,''          ,''          , "Vazio().Or.ExistCpo('NSC',FWFLDGET('NX1_RETREV'),1)"                                                                 ,X3_UOB    , ''                                                                                 , 'NSC'    , 1     , X3_UnOB_R  , ''        , 'S'     , 'S'   , 'S'     , 'V'      , 'R'     , ''      , ''      , ''                                                                                                                    , ''                        ,   ''                        ,    ''       , ''   , ""                                                              , ''     , ''       , 'S'    , ''      ,'' })
	aAdd(aSX3, {'NX1','16' ,'NX1_DRETRV','C'   , 50   , 0   ,'Desc Ret Rev',''      ,''        ,'Desc Retorno da Revisão'      ,''         ,''          ,''          , ''                                                                                                                    ,X3_UOB    , "If(!INCLUI,JA202DESCS('NX1_DRETRV'),'')"                                          , ''       , 1     , X3_UnOB_R  , ''        , ''      , 'S'   , 'S'     , 'V'      , 'V'     , ''      , ''      , ''                                                                                                                    , ''                        ,   ''                        ,    ''       , ''   , 'JA202DESCS("NX1_DRETRV")'                                      , ''     , ''       , 'S'    , ''      ,'' })
	aAdd(aSX3, {'NX1','17' ,'NX1_INSREV','M'   , 10   , 0   ,'Inst Revisão',''      ,''        ,'Instruções da Revisão'        ,''         ,''          ,''          , ''                                                                                                                    ,X3_UOB    , ''                                                                                 , ''       , 1     , X3_UnOB_R  , ''        , ''      , 'S'   , 'S'     , 'V'      , 'R'     , ''      , ''      , ''                                                                                                                    , ''                        ,   ''                        ,    ''       , ''   , ""                                                              , ''     , ''       , 'S'    , ''      ,'' })
	aAdd(aSX3, {'NX1','18' ,'NX1_INSFAT','M'   , 10   , 0   ,'Inst Faturam',''      ,''        ,'Instruções do Faturamento'    ,''         ,''          ,''          , ''                                                                                                                    ,X3_UOB    , ''                                                                                 , ''       , 1     , X3_UnOB_R  , ''        , ''      , 'S'   , 'S'     , 'A'      , 'R'     , ''      , ''      , ''                                                                                                                    , ''                        ,   ''                        ,    ''       , ''   , ""                                                              , ''     , ''       , 'S'    , ''      ,'' })
	aAdd(aSX3, {'NX1','19' ,'NX1_DESCEX','C'   , 1    , 0   ,'Desc Excede' ,''      ,''        ,'Desc Excedido?'               ,''         ,''          ,''          , 'Pertence("12")'                                                                                                      ,X3_UOB    , '"2"'                                                                              , ''       , 1     , X3_UnOB_R  , ''        , ''      , 'S'   , 'S'     , 'V'      , 'R'     , ''      , ''      , '1=Sim;2=Não'                                                                                                         , ''                        ,   ''                        ,    ''       , ''   , ""                                                              , ''     , ''       , 'S'    , ''      ,'' })
	aAdd(aSX3, {'NX4','15' ,'NX4_TIPO'  ,'C'   , 1    , 0   ,'Tipo de Hist',''      ,''        ,'Tipo do histórico'            ,''         ,''          ,''          , 'Pertence("1234567")'                                                                                                 ,X3_UOB    , '"7"'                                                                              , ''       , 1     , X3_UnOB_R  , ''        , ''      , 'S'   , 'S'     , 'V'      , 'R'     , ''      , ''      , '1=Emissão;2=Envio p/ revisão;3=Alter. revisor;4=Revisão concluída;5=Cancelam./Subst.;6=Fatura emitida;7=Outras alt.' , ''                        ,   ''                        ,    ''       , ''   , ""                                                              , ''     , ''       , 'S'    , ''      ,'' })
	aAdd(aSX3, {'NX4','16' ,'NX4_AUTO'  ,'C'   , 1    , 0   ,'Automático?' ,''      ,''        ,'Hist Automático?'             ,''         ,''          ,''          , 'Pertence("12")'                                                                                                      ,X3_UOB    , '"2"'                                                                              , ''       , 1     , X3_UnOB_R  , ''        , ''      , 'S'   , 'S'     , 'V'      , 'R'     , ''      , ''      , '1=Sim;2=Não'                                                                                                         , ''                        ,   ''                        ,    ''       , ''   , ""                                                              , ''     , ''       , 'S'    , ''      ,'' })

	CMPUpdField( "SX3", 2, "NX1_SIGLA"  , "X3_ORDEM", '12' )
	CMPUpdField( "SX3", 2, "NX1_SIGLA"  , "X3_VALID", "Vazio().Or.(ExistCpo('RD0',FWFLDGET('NX1_SIGLA'),9).And.JURRD0('NX1DETAIL','NX1_SIGLA','1',.T.))" )
	CMPUpdField( "SX3", 2, "NX1_CPART"  , "X3_ORDEM", '13' )
	CMPUpdField( "SX3", 2, "NX1_CPART"  , "X3_VALID", "Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NX1_CPART'),1).And.JURRD0('NX1DETAIL','NX1_CPART','1')),.T.)" )
	CMPUpdField( "SX3", 2, "NX1_DPART"  , "X3_ORDEM", '14' )
	CMPUpdField( "SX3", 2, "NX1_PCDESC" , "X3_ORDEM", '20' )
	CMPUpdField( "SX3", 2, "NX1_VDESCT" , "X3_ORDEM", '21' )
	CMPUpdField( "SX3", 2, "NX1_PDESCH" , "X3_ORDEM", '22' )
	CMPUpdField( "SX3", 2, "NX1_CJCONT" , "X3_ORDEM", '23' )
	CMPUpdField( "SX3", 2, "NX1_DJCONT" , "X3_ORDEM", '24' )
	CMPUpdField( "SX3", 2, "NX1_VDESP"  , "X3_ORDEM", '25' )
	CMPUpdField( "SX3", 2, "NX1_VTAB"   , "X3_ORDEM", '26' )
	CMPUpdField( "SX3", 2, "NX1_VLDESC" , "X3_ORDEM", '27' )
	CMPUpdField( "SX3", 2, "NX1_VDESCO" , "X3_ORDEM", '28' )
	CMPUpdField( "SX3", 2, "NX1_VEXITO" , "X3_ORDEM", '29' )
	CMPUpdField( "SX3", 2, "NX1_VFIXO"  , "X3_ORDEM", '30' )
	CMPUpdField( "SX3", 2, "NX1_VTS"    , "X3_ORDEM", '31' )
	CMPUpdField( "SX3", 2, "NX1_VTSTAB" , "X3_ORDEM", '32' )
	CMPUpdField( "SX3", 2, "NX1_VTSANT" , "X3_ORDEM", '33' )
	CMPUpdField( "SX3", 2, "NX1_VTSVIN" , "X3_ORDEM", '34' )
	CMPUpdField( "SX3", 2, "NX1_CMOETH" , "X3_ORDEM", '35' )
	CMPUpdField( "SX3", 2, "NX1_DMOETH" , "X3_ORDEM", '36' )
	CMPUpdField( "SX3", 2, "NX1_REDAC"  , "X3_ORDEM", '37' )
	CMPUpdField( "SX3", 2, "NX1_TSREV"  , "X3_ORDEM", '38' )
	CMPUpdField( "SX3", 2, "NX1_DSPREV" , "X3_ORDEM", '39' )
	CMPUpdField( "SX3", 2, "NX1_TABREV" , "X3_ORDEM", '40' )
	CMPUpdField( "SX3", 2, "NX1_CPAREX" , "X3_ORDEM", '41' )
	CMPUpdField( "SX3", 2, "NX1_CODEXI" , "X3_ORDEM", '42' )
	CMPUpdField( "SX3", 2, "NX1_TS"     , "X3_ORDEM", '43' )
	CMPUpdField( "SX3", 2, "NX1_DESP"   , "X3_ORDEM", '44' )
	CMPUpdField( "SX3", 2, "NX1_DTPREL" , "X3_ORDEM", '45' )
	CMPUpdField( "SX3", 2, "NX1_LANTAB" , "X3_ORDEM", '46' )
	CMPUpdField( "SX3", 2, "NX1_VHON"   , "X3_ORDEM", '47' )
	CMPUpdField( "SX3", 2, "NX1_VEXLIM" , "X3_ORDEM", '48' )
	CMPUpdField( "SX3", 2, "NX1_VFXFAT" , "X3_ORDEM", '49' )
	CMPUpdField( "SX3", 2, "NX1_VUTFAT" , "X3_ORDEM", '50' )
	CMPUpdField( "SX3", 2, "NX1_VSLDPX" , "X3_ORDEM", '51' )
	CMPUpdField( "SX3", 2, "NX1_CTPREL" , "X3_ORDEM", '52' )
	CMPUpdField( "SX3", 2, "NSC_ATIVO"  , "X3_ORDEM", '05' )
	CMPUpdField( "SX3", 2, "NVE_SITUAC" , "X3_ORDEM", '24' )
	CMPUpdField( "SX3", 2, "NVE_DTENTR" , "X3_ORDEM", '25' )
	CMPUpdField( "SX3", 2, "NVE_DTENCE" , "X3_ORDEM", '26' )
	CMPUpdField( "SX3", 2, "NVE_DETENC" , "X3_ORDEM", '27' )
	CMPUpdField( "SX3", 2, "NVE_SIGLA3" , "X3_ORDEM", '28' )
	CMPUpdField( "SX3", 2, "NVE_CPART3" , "X3_ORDEM", '29' )
	CMPUpdField( "SX3", 2, "NVE_DPART3" , "X3_ORDEM", '30' )
	CMPUpdField( "SX3", 2, "NVE_DTREAB" , "X3_ORDEM", '31' )
	CMPUpdField( "SX3", 2, "NVE_DETREA" , "X3_ORDEM", '32' )
	CMPUpdField( "SX3", 2, "NVE_SIGLA4" , "X3_ORDEM", '33' )
	CMPUpdField( "SX3", 2, "NVE_CPART4" , "X3_ORDEM", '34' )
	CMPUpdField( "SX3", 2, "NVE_DPART4" , "X3_ORDEM", '35' )
	CMPUpdField( "SX3", 2, "NVE_USUINC" , "X3_ORDEM", '36' )
	CMPUpdField( "SX3", 2, "NVE_TPHORA" , "X3_ORDEM", '37' )
	CMPUpdField( "SX3", 2, "NVE_VLHORA" , "X3_ORDEM", '38' )
	CMPUpdField( "SX3", 2, "NVE_CTABH"  , "X3_ORDEM", '39' )
	CMPUpdField( "SX3", 2, "NVE_DTABH"  , "X3_ORDEM", '40' )
	CMPUpdField( "SX3", 2, "NVE_CTABS"  , "X3_ORDEM", '41' )
	CMPUpdField( "SX3", 2, "NVE_DTABS"  , "X3_ORDEM", '42' )
	CMPUpdField( "SX3", 2, "NVE_DSPDIS" , "X3_ORDEM", '43' )
	CMPUpdField( "SX3", 2, "NVE_TPERCD" , "X3_ORDEM", '44' )
	CMPUpdField( "SX3", 2, "NVE_DESPAD" , "X3_ORDEM", '45' )
	CMPUpdField( "SX3", 2, "NVE_CIDIO"  , "X3_ORDEM", '46' )
	CMPUpdField( "SX3", 2, "NVE_DIDIO"  , "X3_ORDEM", '47' )
	CMPUpdField( "SX3", 2, "NVE_ENCHON" , "X3_ORDEM", '48' )
	CMPUpdField( "SX3", 2, "NVE_ENCDES" , "X3_ORDEM", '49' )
	CMPUpdField( "SX3", 2, "NVE_ENCTAB" , "X3_ORDEM", '50' )
	CMPUpdField( "SX3", 2, "NVE_EXITO"  , "X3_ORDEM", '51' )
	CMPUpdField( "SX3", 2, "NVE_VIRTUA" , "X3_ORDEM", '52' )
	CMPUpdField( "SX3", 2, "NVE_LITIS"  , "X3_ORDEM", '53' )
	CMPUpdField( "SX3", 2, "NVE_LANTS"  , "X3_ORDEM", '54' )
	CMPUpdField( "SX3", 2, "NVE_LANDSP" , "X3_ORDEM", '55' )
	CMPUpdField( "SX3", 2, "NVE_LANTAB" , "X3_ORDEM", '56' )
	CMPUpdField( "SX3", 2, "NVE_CCLINV" , "X3_ORDEM", '57' )
	CMPUpdField( "SX3", 2, "NVE_CLJNV"  , "X3_ORDEM", '58' )
	CMPUpdField( "SX3", 2, "NVE_CCASNV" , "X3_ORDEM", '59' )
	CMPUpdField( "SX3", 2, "NVE_OBSCAD" , "X3_ORDEM", '60' )
	CMPUpdField( "SX3", 2, "NVE_CCLIAN" , "X3_ORDEM", '61' )
	CMPUpdField( "SX3", 2, "NVE_CLOJAN" , "X3_ORDEM", '62' )
	CMPUpdField( "SX3", 2, "NVE_CCASAN" , "X3_ORDEM", '63' )
	CMPUpdField( "SX3", 2, "NVE_COBRAV" , "X3_ORDEM", '64' )
	CMPUpdField( "SX3", 2, "NVE_PESO"   , "X3_ORDEM", '65' )
	CMPUpdField( "SX3", 2, "NVE_VTSFAT" , "X3_ORDEM", '66' )
	CMPUpdField( "SX3", 2, "NVE_VTSAFT" , "X3_ORDEM", '67' )
	CMPUpdField( "SX3", 2, "NVE_VLTFAT" , "X3_ORDEM", '68' )
	CMPUpdField( "SX3", 2, "NVE_VLTAFT" , "X3_ORDEM", '69' )
	CMPUpdField( "SX3", 2, "NVE_VFXFAT" , "X3_ORDEM", '70' )
	CMPUpdField( "SX3", 2, "NVE_VFXAFT" , "X3_ORDEM", '71' )
	CMPUpdField( "SX3", 2, "NVE_HONFAT" , "X3_ORDEM", '72' )
	CMPUpdField( "SX3", 2, "NVE_HONAFT" , "X3_ORDEM", '73' )
	CMPUpdField( "SX3", 2, "NVE_VDPFAT" , "X3_ORDEM", '74' )
	CMPUpdField( "SX3", 2, "NVE_VDPAFT" , "X3_ORDEM", '75' )
	CMPUpdField( "SX3", 2, "NVE_OBSFAT" , "X3_ORDEM", '76' )
	CMPUpdField( "SX3", 2, "NVE_REVISA" , "X3_ORDEM", '77' )
	CMPUpdField( "SX3", 2, "NVE_DTREVI" , "X3_ORDEM", '78' )
	CMPUpdField( "SX3", 2, "NVE_SGLREV" , "X3_ORDEM", '79' )
	CMPUpdField( "SX3", 2, "NVE_CPARTR" , "X3_ORDEM", '80' )
	CMPUpdField( "SX3", 2, "NVE_DPARTR" , "X3_ORDEM", '81' )
	CMPUpdField( "SX3", 2, "NVE_OBSREV" , "X3_ORDEM", '82' )
	CMPUpdField( "SX3", 2, "NVE_REDFAT" , "X3_ORDEM", '83' )
	CMPUpdField( "SX3", 2, "NVE_OK"     , "X3_ORDEM", '84' )
	CMPUpdField( "SX3", 2, "NVE_MATTER" , "X3_ORDEM", '85' )
	CMPUpdField( "SX3", 2, "NVE_CPGEBI" , "X3_ORDEM", '86' )
	CMPUpdField( "SX3", 2, "NVE_TITEBI" , "X3_ORDEM", '87' )
	CMPUpdField( "SX3", 2, "NVE_NBS"    , "X3_ORDEM", '88' )
	CMPUpdField( "SX3", 2, "NVE_MODO"   , "X3_ORDEM", '89' )

	// SX7      {"X7_CAMPO"  ,"X7_SEQUENC"," X7_REGRA"      ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS"   ,"X7_ORDEM","X7_CHAVE"                     ,"X7_CONDIC"            ,"X7_PROPRI"}
	aAdd( aSX7, {'NVE_CPART5','001'       ,'RD0->RD0_NOME'  ,'NVE_DPART5', 'P'     ,'S'      ,'RD0'        , 1        ,'xFilial("RD0")+M->NVE_CPART5' , ''                    , 'S'       })
	aAdd( aSX7, {'NVE_SIGLA5','001'       ,'""'             ,'NVE_DPART5', 'P'     ,'N'      ,''           , 0        ,''                             ,'EMPTY(M->NVE_SIGLA5)' , 'S'       })
	aAdd( aSX7, {'NVE_SIGLA5','002'       ,'""'             ,'NVE_CPART5', 'P'     ,'N'      ,''           , 0        ,''                             ,'EMPTY(M->NVE_SIGLA5)' , 'S'       })
	aAdd( aSX7, {'NVE_SIGLA5','003'       ,'RD0->RD0_CODIGO','NVE_CPART5', 'P'     ,'S'      ,'RD0'        , 9        ,'xFilial("RD0")+M->NVE_SIGLA5' ,'!EMPTY(M->NVE_SIGLA5)', 'S'       })
	aAdd( aSX7, {'NVE_SIGLA5','004'       ,'RD0->RD0_NOME'  ,'NVE_DPART5', 'P'     ,'S'      ,'RD0'        , 9        ,'xFilial("RD0")+M->NVE_SIGLA5' ,'!EMPTY(M->NVE_SIGLA5)', 'S'       })
	aAdd( aSX7, {'NX1_SITREV','001'       ,'""'             ,'NX1_RETREV', 'P'     ,'N'      ,''           , 0        ,''                             ,'M->NX1_SITREV=="2"'   , 'S'       })
	aAdd( aSX7, {'NX1_SITREV','002'       ,'""'             ,'NX1_DRETRV', 'P'     ,'N'      ,''           , 0        ,''                             ,'M->NX1_SITREV=="2"'   , 'S'       })
	aAdd( aSX7, {'NX1_RETREV','001'       ,'NSC->NSC_DESC'  ,'NX1_DRETRV', 'P'     ,'S'      ,'NSC'        , 1        ,'xFilial("NSC")+M->NX1_RETREV' ,''                     , 'S'       })

	         //{"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM","X9_EXPCDOM" ,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE","X9_VINFIL","X9_CHVFOR"}
	aAdd(aSX9 ,{"NSC"   ,"002"     ,"NX1"    ,"NSC_COD"  ,"NX1_RETREV" ,"S"        ,"1"         ,"N"        ,""        ,"S"          ,"S"        ,"2"          ,"2"})

	// SX5 - Criação de novas situações de pré-fatura na tabela JS
	aSX5 := {}
	//            X5_CHAVE , X5_DESCRI
	aAdd( aSX5, { "C"      , "Em Revisão"               } )
	aAdd( aSX5, { "D"      , "Revisada"                 } )
	aAdd( aSX5, { "E"      , "Revisada com Restrições"  } )
	aAdd( aSX5, { "F"      , "Aguardando Sincronização" } )

	aArea := GetArea()

	dbSelectArea("SX5")
	SX5->(dbSetOrder( 1 ))
	For nX := 1 to Len(aSX5)
		If !SX5->( dbSeek(xFilial("SX5") + "JS" + aSX5[nX][1]) )
			lUpdSX5 := .T.   // Variavel utilizada para indicar que ocorreu atualizacao no SX5
			SX5->(RecLock("SX5", .T.))
			SX5->X5_FILIAL  := xFilial("SX5")
			SX5->X5_TABELA  := "JS"
			SX5->X5_CHAVE   := aSX5[nX][1]
			SX5->X5_DESCRI  := aSX5[nX][2]
			SX5->(MsUnlock())
		EndIf
	Next nX

	RestArea(aArea)

	// NUY - Acrescentando novos campos no agrupamento de Casos
	aNUY := {}

	aAdd( aNUY, { "NVE_SIGLA5" } )
	aAdd( aNUY, { "NVE_CPART5" } )
	aAdd( aNUY, { "NVE_DPART5" } )

	aArea := GetArea()

	dbSelectArea("NUY")
	NUY->(dbSetOrder( 1 )) //NUY_FILIAL+NUY_TABELA+NUY_FUNCAO+NUY_CODGRP+NUY_CAMPO

	For nX := 1 to Len(aNUY)
		If !(NUY->( dbSeek(xFilial("NUY") + "NVE          001" + aNUY[nX][1] ) ))
			NUY->(RecLock("NUY", .T.))
			NUY->NUY_FILIAL  := xFilial("NUY")
			NUY->NUY_TABELA  := "NVE"
			NUY->NUY_FUNCAO  := ""
			NUY->NUY_CODGRP  := "001"
			NUY->NUY_CAMPO   := aNUY[nX][1]
			NUY->(MsUnlock())
		EndIf
	Next nX

	RestArea(aArea)

ElseIf cAtu == "83" //"E-billing 1998BI - Internacional"

		// SX3      "ARQ","ORD","CAMPO"  ,"TIPO","TAM"  ,"DEC","TITULO"     ,"TITSPA"   ,"TITENG"   ,"DESCRIC"                      ,"DESCSPA"               ,"DESCENG"                 ,"PICTURE"   ,"VALID"           ,"USADO"   ,"RELACAO"  ,"F3"      ,"NIVEL","RESERV"    ,"CHECK"	,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX" , "CBOXSPA" , "CBOXENG"  , "PICTVAR","WHEN","INIBRW" ,"GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
	aAdd( aSX3, {'NT0','82' ,'NT0_PONUMB','C'   , 100  , 0   ,'PO Number'  ,'PO Number','PO Number','PO Number E-bill 1998BI'      ,'PO Number E-bill 1998BI','PO Number E-bill 1998BI',''          , ''               ,X3_UOB    , ''        , ''       , 1     , X3_UnOnB_R , ''       , ''     , 'S'     , 'N'    , 'A'     , 'R'     , ''      , ''      , ''    , ''        ,  ''        , ''       , ''    , ''     , ''     , '4'     , 'S'   , ''       , '' })
	aAdd( aSX3, {'NW2','42' ,'NW2_PONUMB','C'   , 100  , 0   ,'PO Number'  ,'PO Number','PO Number','PO Number E-bill 1998BI'      ,'PO Number E-bill 1998BI','PO Number E-bill 1998BI',''          , ''               ,X3_UOB    , ''        , ''       , 1     , X3_UnOnB_R , ''       , ''     , 'S'     , 'N'    , 'A'     , 'R'     , ''      , ''      , ''    , ''        ,  ''        , ''       , ''    , ''     , ''     , ''      , 'S'   , ''       , '' })
	aAdd( aSX3, {'NX0','79' ,'NX0_PONUMB','C'   , 100  , 0   ,'PO Number'  ,'PO Number','PO Number','PO Number E-bill 1998BI'      ,'PO Number E-bill 1998BI','PO Number E-bill 1998BI',''          , ''               ,X3_UOB    , ''        , ''       , 1     , X3_UnOnB_R , ''       , ''     , 'S'     , 'N'    , 'A'     , 'R'     , ''      , ''      , ''    , ''        ,  ''        , ''       , ''    , ''     , ''     , ''      , 'S'   , ''       , '' })
	aAdd( aSX3, {'NXA','D6' ,'NXA_PONUMB','C'   , 100  , 0   ,'PO Number'  ,'PO Number','PO Number','PO Number E-bill 1998BI'      ,'PO Number E-bill 1998BI','PO Number E-bill 1998BI',''          , ''               ,X3_UOB    , ''        , ''       , 1     , X3_UnOnB_R , ''       , ''     , 'S'     , 'N'    , 'A'     , 'R'     , ''      , ''      , ''    , ''        ,  ''        , ''       , ''    , ''     , ''     , ''      , 'S'   , ''       , '' })

ElseIf cAtu == "84" //"Ajuste de X3_WHEN dos campos NV4_CMOEH, NV4_CMOED e NV4_FINANC e de X3_RESERV dos campos NW4_PRECNF, NW4_CFATUR, NW4_CESCR e NW4_CWO"
	CMPUpdField( "SX3", 2, "NV4_CMOEH", "X3_WHEN", 'FwFldGet("NV4_SITUAC") == "1".AND.JA027VLCLC("NV4_CMOEH")' )
	CMPUpdField( "SX3", 2, "NV4_CMOED", "X3_WHEN", 'FwFldGet("NV4_SITUAC") == "1".AND.JA027VLCLC("NV4_CMOED")' )
	CMPUpdField( "SX3", 2, "NV4_FINANC", "X3_WHEN", 'FwFldGet("NV4_SITUAC") == "1".AND.J027CPW()' )

	CMPUpdField( "SX3", 2, "NW4_PRECNF", "X3_RESERV", Chr(158) + Chr(65) )
	CMPUpdField( "SX3", 2, "NW4_CFATUR", "X3_RESERV", Chr(158) + Chr(65) )
	CMPUpdField( "SX3", 2, "NW4_CESCR", "X3_RESERV", Chr(158) + Chr(65) )
	CMPUpdField( "SX3", 2, "NW4_CWO", "X3_RESERV", Chr(158) + Chr(65) )

ElseIf cAtu == "85" //"Inclusão de pergunta na carga inicial da Fila de Sincronização"

	//			 X1_GRUPO    ,X1_ORDEM	;X1_PERGUNT				        ;X1_PERSPA					     ;X1_PERENG		                ;X1_VARIAVL;X1_TIPO;X1_TAMANHO;X1_DECIMAL ,X1_PRESEL 	, X1_GSC,X1_VALID	, X1_VAR01 	 , X1_DEF01	, X1_DEFSPA1, X1_DEFENG1, X1_CNT01 	, X1_VAR02	, X1_DEF02 		, "X1_DEFSPA2" 	, X1_DEFENG2, X1_CNT02 	,X1_VAR03, X1_DEF03 , X1_DEFSPA3	, X1_DEFENG3,X1_CNT03,X1_VAR04,X1_DEF04,X1_DEFSPA4,X1_DEFENG4,X1_CNT04,X1_VAR05,X1_DEF05, X1_DEFSPA5, X1_DEFENG5,X1_CNT05,X1_F3 ,X1_PYME,X1_GRPSXG, "X1_HELP" , X1_PICTURE
	aAdd(aSX1,{'JURA170'   , '35'      ,'FATA110 - Grupo Clientes ?  ' ,'FATA110 - Grupo Clientes ?  ' ,'FATA110 - Grupo Clientes ?  ' ,'MV_CHY'  ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR35'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })

	// SX3      "ARQ","ORD","CAMPO"     ,"TIPO","TAM"  ,"DEC","TITULO"     ,"TITSPA"     ,"TITENG"     ,"DESCRIC"                 ,"DESCSPA"                 ,"DESCENG"                 ,"PICTURE"   ,"VALID"  ,"USADO"   ,"RELACAO"                                    ,"F3"      ,"NIVEL","RESERV"    ,"CHECK"	,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX"  , "CBOXSPA"  ,  "CBOXENG" ,  "PICTVAR","WHEN","INIBRW"                   ,"GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
	aAdd(aSX3,{'NX8' , '51','NX8_CTPHON', 'C'  , 3     , 0   ,'Tipo de Hon','Tipo de Hon','Tipo de Hon','Tipo de Honorários'      ,'Tipo de Honorários'      ,'Tipo de Honorários'      , ''         , ''      ,X3_UOB    ,"IF(!INCLUI,JA202DESCS('NX8_CTPHON'),'')"    , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''    , 'S'     , 'V'     , 'V'     , ''      , ''      , ''     , ''         ,  ''        ,  ''       , ''   ,'JA202DESCS("NX8_CTPHON")' , ''     , ''      , 'S'    , ''      ,''     })
	aAdd(aSX3,{'NX8' , '52','NX8_DTPHON', 'C'  , 100   , 0   ,'Desc Tp Hon','Desc Tp Hon','Desc Tp Hon','Descrição do Tipo de Hon','Descrição do Tipo de Hon','Descrição do Tipo de Hon', ''         , ''      ,X3_UOB    ,"IF(!INCLUI,JA202DESCS('NX8_DTPHON'),'')"    , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''    , 'S'     , 'V'     , 'V'     , ''      , ''      , ''     , ''         ,  ''        ,  ''       , ''   ,'JA202DESCS("NX8_DTPHON")' , ''     , ''      , 'S'    , ''      ,''     })

ElseIf cAtu == "86" //"Ajuste de X3_RELACAO e X3_INIBRW dos campos NT1_DCONTR, NT1_CCLIEN, NT1_CLOJA e NT1_CTPHON"
	CMPUpdField( "SX3", 2, "NT1_DCONTR", "X3_RELACAO", "IF(!INCLUI,POSICIONE('NT0', 1, XFilial('NT0')+NT1->NT1_CCONTR, 'NT0_NOME'),'')" )
	CMPUpdField( "SX3", 2, "NT1_CCLIEN", "X3_RELACAO", "IF(!INCLUI,POSICIONE('NT0', 1, XFILIAL('NT0')+NT1->NT1_CCONTR, 'NT0_CCLIEN'),'')" )
	CMPUpdField( "SX3", 2, "NT1_CLOJA", "X3_RELACAO", "IF(!INCLUI,POSICIONE('NT0', 1, XFILIAL('NT0')+NT1->NT1_CCONTR, 'NT0_CLOJA'),'')" )
	CMPUpdField( "SX3", 2, "NT1_CTPHON", "X3_RELACAO", "IF(!INCLUI,POSICIONE('NT0', 1, XFILIAL('NT0')+NT1->NT1_CCONTR, 'NT0_CTPHON'),'')" )

	CMPUpdField( "SX3", 2, "NT1_DCONTR", "X3_INIBRW", "POSICIONE('NT0', 1, XFilial('NT0')+NT1->NT1_CCONTR, 'NT0_NOME')" )
	CMPUpdField( "SX3", 2, "NT1_CCLIEN", "X3_INIBRW", "POSICIONE('NT0', 1, XFILIAL('NT0')+NT1->NT1_CCONTR, 'NT0_CCLIEN')" )
	CMPUpdField( "SX3", 2, "NT1_CLOJA", "X3_INIBRW", "POSICIONE('NT0', 1, XFILIAL('NT0')+NT1->NT1_CCONTR, 'NT0_CLOJA')" )
	CMPUpdField( "SX3", 2, "NT1_CTPHON", "X3_INIBRW", "POSICIONE('NT0', 1, XFILIAL('NT0')+NT1->NT1_CCONTR, 'NT0_CTPHON')" )

ElseIf cAtu == "87" //"Operações em lançamentos a partir da integração com o Legal Desk"

	// SX3       "ARQ","ORD","CAMPO"     ,"TIPO","TAM"  ,"DEC","TITULO"      ,"TITSPA"      ,"TITENG"      ,"DESCRIC"                 ,"DESCSPA"                  ,"DESCENG"                  ,"PICTURE"   ,"VALID"                                                                          ,"USADO"   ,"RELACAO"                                    ,"F3"      ,"NIVEL","RESERV"    ,"CHECK"	,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX"                                             , "CBOXSPA"  ,  "CBOXENG" ,  "PICTVAR","WHEN","INIBRW"                   ,"GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
	aAdd( aSX3, {'NUE','62' ,'NUE_ACAOLD', 'C'  , 1     , 0   ,'Ações LD'    ,'Ações LD'    ,'Ações LD'    ,'Ações no LegalDesk'      ,'Ações no LegalDesk'       ,'Ações no LegalDesk'       , ''         , 'Vazio().Or.Pertence("1234")'                                                   , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    ,'1=Retirar;2=Transferir;3=WO;4=Lançamento Indevido' , ''         ,   ''       ,  ''       ,  ''  , ''                        , ''     , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NUE','63' ,'NUE_CCLILD', 'C'  , 6     , 0   ,'Cl Transf LD','Cl Transf LD','Cl Transf LD','Cliente da transf. no LD','Cliente da transf. no LD' ,'Cliente da transf. no LD' , ''         , 'Vazio().Or.(JA144EXECP("NUE_CCLILD").AND.JA144VLCLI("NUE_CCLILD"))'            , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , '001'  , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NUE','64' ,'NUE_CLJLD' , 'C'  , 2     , 0   ,'Lj Transf LD','Lj Transf LD','Lj Transf LD','Loja da transf. no LD'   ,'Loja da transf. no LD'    ,'Loja da transf. no LD'    , ''         , 'Vazio().Or.(JA144EXECP("NUE_CLJLD").AND.JA144VLCLI("NUE_CLJLD"))'              , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , '002'  , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NUE','65' ,'NUE_CCSLD' , 'C'  , 6     , 0   ,'Caso Tsf LD' ,'Caso Tsf LD' ,'Caso Tsf LD' ,'Caso da transf. no LD'   ,'Caso da transf. no LD'    ,'Caso da transf. no LD'    , ''         , 'Vazio().Or.(JA144EXECP("NUE_CCSLD").and.JA144VLCLI("NUE_CCSLD"))'              , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , '036'  , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NUE','66' ,'NUE_PARTLD', 'C'  , 6     , 0   ,'Part Ação LD','Part Ação LD','Part Ação LD','Cd Partic WO/Transf no LD','Cd Partic WO/Transf no LD','Cd Partic WO/Transf no LD', ''        , "Vazio().Or.ExistCpo('RD0',FWFLDGET('NUE_PARTLD'),1)"                           , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , ''     , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NUE','67' ,'NUE_CMOTWO', 'C'  , 3     , 0   ,'Cd Mot WO LD','Cd Mot WO LD','Cd Mot WO LD','Cód Motivo de WO no LD'   ,'Cód Motivo de WO no LD'  ,'Cód Motivo de WO no LD'   ,  ''        , 'Vazio().Or.JurVldMot("4",.T.,.F.,"NXVEMI")'                                    , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , ''     , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NUE','68' ,'NUE_OBSWO' , 'M'  , 10    , 0   ,'Observ WO LD','Observ WO LD','Observ WO LD','Observação de WO no LD'   ,'Observação de WO no LD'  ,'Observação de WO no LD'   ,  ''        , ''                                                                              , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , ''     , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NUE','69' ,'NUE_CDWOLD', 'C'  , 50    , 0   ,'Cód WO no LD','Cód WO no LD','Cód WO no LD','Código do WO no LD'       ,'Código do WO no LD'      ,'Código do WO no LD'       ,  ''        , ''                                                                              , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , ''     , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NV4','40' ,'NV4_ACAOLD', 'C'  , 1     , 0   ,'Ações LD'    ,'Ações LD'    ,'Ações LD'    ,'Ações no LegalDesk'       ,'Ações no LegalDesk'      ,'Ações no LegalDesk'       ,  ''        , 'Vazio().Or.Pertence("123")'                                                    , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , '1=Retirar;2=Transferir;3=WO'                      , ''         ,   ''       ,  ''       ,  ''  , ''                        , ''     , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NV4','41' ,'NV4_CCLILD', 'C'  , 6     , 0   ,'Cl Transf LD','Cl Transf LD','Cl Transf LD','Cliente da transf. no LD' ,'Cliente da transf. no LD','Cliente da transf. no LD' ,  ''        , 'Vazio() .Or. J027ValCpo()'                                                     , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , '001'  , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NV4','42' ,'NV4_CLJLD' , 'C'  , 2     , 0   ,'Lj Transf LD','Lj Transf LD','Lj Transf LD','Loja da transf. no LD'    ,'Loja da transf. no LD'   ,'Loja da transf. no LD'    ,  ''        , 'Vazio() .Or. J027ValCpo()'                                                     , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , '002'  , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NV4','43' ,'NV4_CCSLD' , 'C'  , 6     , 0   ,'Caso Tsf LD' ,'Caso Tsf LD' ,'Caso Tsf LD' ,'Caso da transf. no LD'    ,'Caso da transf. no LD'   ,'Caso da transf. no LD'    ,  ''        , 'Vazio() .Or. J027ValCpo()'                                                     , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , '036'  , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NV4','44' ,'NV4_PARTLD', 'C'  , 6     , 0   ,'Part Ação LD','Part Ação LD','Part Ação LD','Cd Partic WO/Transf no LD','Cd Partic WO/Transf no LD','Cd Partic WO/Transf no LD', ''        , "Vazio().Or.ExistCpo('RD0',FWFLDGET('NV4_PARTLD'),1)"                           , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , ''     , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NV4','45' ,'NV4_CMOTWO', 'C'  , 3     , 0   ,'Cd Mot WO LD','Cd Mot WO LD','Cd Mot WO LD','Cód Motivo de WO no LD'   ,'Cód Motivo de WO no LD'   ,'Cód Motivo de WO no LD'  ,  ''        , 'Vazio().Or.JurVldMot("4",.T.,.F.,"NXVEMI")'                                    , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , ''     , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NV4','46' ,'NV4_OBSWO' , 'M'  , 10    , 0   ,'Observ WO LD','Observ WO LD','Observ WO LD','Observação de WO no LD'   ,'Observação de WO no LD'   ,'Observação de WO no LD'  ,  ''        , ''                                                                              , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , ''     , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NV4','47' ,'NV4_CDWOLD', 'C'  , 50    , 0   ,'Cód WO no LD','Cód WO no LD','Cód WO no LD','Código do WO no LD'       ,'Código do WO no LD'       ,'Código do WO no LD'      ,  ''        , ''                                                                              , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , ''     , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NVY','38' ,'NVY_ACAOLD', 'C'  , 1     , 0   ,'Ações LD'    ,'Ações LD'    ,'Ações LD'    ,'Ações no LegalDesk'       ,'Ações no LegalDesk'       ,'Ações no LegalDesk'      ,  ''        , 'Vazio().Or.Pertence("123")'                                                    , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , '1=Retirar;2=Transferir;3=WO'                      , ''         ,   ''       ,  ''       ,  ''  , ''                        , ''     , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NVY','39' ,'NVY_CCLILD', 'C'  , 6     , 0   ,'Cl Transf LD','Cl Transf LD','Cl Transf LD','Cliente da transf. no LD' ,'Cliente da transf. no LD' ,'Cliente da transf. no LD',  ''        , 'Vazio().Or.JA049VALC()'                                                        , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , '001'  , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NVY','40' ,'NVY_CLJLD' , 'C'  , 2     , 0   ,'Lj Transf LD','Lj Transf LD','Lj Transf LD','Loja da transf. no LD'    ,'Loja da transf. no LD'    ,'Loja da transf. no LD'   ,  ''        , 'Vazio().Or.(JA049VALC().AND.JA049VLD("NVY_CLJLD"))'                            , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , '002'  , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NVY','41' ,'NVY_CCSLD' , 'C'  , 6     , 0   ,'Caso Tsf LD' ,'Caso Tsf LD' ,'Caso Tsf LD' ,'Caso da transf. no LD'    ,'Caso da transf. no LD'    ,'Caso da transf. no LD'   ,  ''        , 'VAZIO().OR.(JA049VALC().AND.JA049VLD("NVY_CCSLD").AND.JA049VLCLI("NVY_CCSLD"))', X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , '036'  , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NVY','42' ,'NVY_PARTLD', 'C'  , 6     , 0   ,'Part Ação LD','Part Ação LD','Part Ação LD','Cd Partic WO/Transf no LD','Cd Partic WO/Transf no LD','Cd Partic WO/Transf no LD', ''        , "Vazio().Or.ExistCpo('RD0',FWFLDGET('NVY_PARTLD'),1)"                           , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , ''     , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NVY','43' ,'NVY_CMOTWO', 'C'  , 3     , 0   ,'Cd Mot WO LD','Cd Mot WO LD','Cd Mot WO LD','Cód Motivo de WO no LD'   ,'Cód Motivo de WO no LD'   ,'Cód Motivo de WO no LD'  ,  ''        , 'Vazio().Or.JurVldMot("4",.T.,.F.,"NXVEMI")'                                    , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , ''     , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NVY','44' ,'NVY_OBSWO' , 'M'  , 10    , 0   ,'Observ WO LD','Observ WO LD','Observ WO LD','Observação de WO no LD'   ,'Observação de WO no LD'   ,'Observação de WO no LD'  ,  ''        , ''                                                                              , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , ''     , ''      , 'S'   , ''      ,''     })
	aAdd( aSX3, {'NVY','45' ,'NVY_CDWOLD', 'C'  , 50    , 0   ,'Cód WO no LD','Cód WO no LD','Cód WO no LD','Código do WO no LD'       ,'Código do WO no LD'       ,'Código do WO no LD'      ,  ''        , ''                                                                              , X3_UOB   , ''                                          , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    , ''                                                 , ''         ,   ''       ,  ''       ,  ''  , ''                        , ''     , ''      , 'S'   , ''      ,''     })

	aAdd( aSX7, {'NVE_CPART5','002'       ,'RD0->RD0_SIGLA' ,'NVE_SIGLA5', 'P'     ,'N'      ,''           , 1        ,''                             , ''                    , 'S'       })

	//			 X1_GRUPO    ,X1_ORDEM	;X1_PERGUNT				        ;X1_PERSPA					     ;X1_PERENG		                ;X1_VARIAVL;X1_TIPO;X1_TAMANHO;X1_DECIMAL ,X1_PRESEL 	, X1_GSC,X1_VALID	, X1_VAR01 	 , X1_DEF01	, X1_DEFSPA1, X1_DEFENG1, X1_CNT01 	, X1_VAR02	, X1_DEF02 		, "X1_DEFSPA2" 	, X1_DEFENG2, X1_CNT02 	,X1_VAR03, X1_DEF03 , X1_DEFSPA3	, X1_DEFENG3,X1_CNT03,X1_VAR04,X1_DEF04,X1_DEFSPA4,X1_DEFENG4,X1_CNT04,X1_VAR05,X1_DEF05, X1_DEFSPA5, X1_DEFENG5,X1_CNT05,X1_F3 ,X1_PYME,X1_GRPSXG, "X1_HELP" , X1_PICTURE
	aAdd(aSX1,{'JURA170'   , '36'      ,'MATA360 - Cond Pagto ?'        ,'MATA360 - Cond Pagto ?'      ,'MATA360 - Cond Pagto ?'       ,'MV_CI1' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR36'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })
	aAdd(aSX1,{'JURA170'   , '37'      ,'JURA140 - Motivo WO ?'         ,'JURA140 - Motivo WO ?'       ,'JURA140 - Motivo WO ?'        ,'MV_CI2' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR37'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })

	//         "X6_FIL"         ,"X6_VAR"     ,"X6_TIPO"  ,"X6_DESCRIC"                                   		  ,"X6_DSCSPA"                                         	,"X6_DSCENG"                                    	,"X6_DESC1"                                                ,"X6_DSCSPA1"                     ,"X6_DSCENG1"                     ,"X6_DESC2"                      ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
	aAdd(aSX6,{xFilial("SX6")  ,'MV_JMDLSIN' ,'C'         ,'Indica quais modelos NÃO devem ser sincronizados  '    ,''                                                    ,''                                             ,'com o Legal Desk. EX.: JURA204, JURA202'                ,''                                , ''                              ,''                             , ''         , ''        , ''          , ''        , ''          , 'S'       , 'S'     })

ElseIf cAtu == "88" //"Ajuste no X3_VALID do campo NUE_CPART2, retirada a função JurIsRest"

	CMPUpdField( "SX3", 2, "NUE_CPART2", "X3_VALID" , 'Vazio().Or.(JA144VLCPO("NUE_CPART2").AND.JA202VAL("NUE_CPART2").And.JurVldPart("NUE_CPART2"))')

ElseIf cAtu == "89" //"Criação do campo NX0_FATURA"

	// SX3       "ARQ","ORD","CAMPO"     ,"TIPO","TAM"  ,"DEC","TITULO"      ,"TITSPA"      ,"TITENG"      ,"DESCRIC"                 ,"DESCSPA"                  ,"DESCENG"                  ,"PICTURE"   ,"VALID"                                                                          ,"USADO"   ,"RELACAO"                                    ,"F3"      ,"NIVEL","RESERV"    ,"CHECK"	,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX"                                             , "CBOXSPA"  ,  "CBOXENG" ,  "PICTVAR","WHEN","INIBRW"                   ,"GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
	aAdd( aSX3, {'NX0','80' ,'NX0_FATURA', 'C'  , 1     , 0   ,'PF Faturada?','PF Faturada?','PF Faturada?','Pré-fatura Faturada?'    ,'Pré-fatura Faturada?'     ,'Pré-fatura Faturada?'     , ''         , 'Vazio().Or.Pertence("12")'                                                    , X3_UOB   , '"2"'                                         , ''       , 0     ,X3_UnOnB_R  , ''       , ''      , ''     , 'S'     ,  'V'    , 'R'     ,  ''     , ''    ,'1=Sim;2=Não'                                       , ''           ,  ''       , ''        , ''    , ''                       ,''      , ''      , 'S'  , ''      ,''     })

ElseIf cAtu == "90" //"Criação dos campos para Frase de Serviços"

	// SX3       "ARQ","ORD","CAMPO"     ,"TIPO","TAM"  ,"DEC","TITULO"      ,"TITSPA"      ,"TITENG"      ,"DESCRIC"                 ,"DESCSPA"                  ,"DESCENG"                  ,"PICTURE"   ,"VALID"  ,"USADO"   ,"RELACAO" ,"F3"      ,"NIVEL","RESERV"    ,"CHECK"	,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX" , "CBOXSPA"  ,  "CBOXENG" ,  "PICTVAR","WHEN","INIBRW" ,"GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
	aAdd( aSX3, {'NT0','83' ,'NT0_SERVIC', 'M'  , 10    , 0   ,'Frase Servic','Frase Servic','Frase Servic','Frase de Serviços'       , 'Frase de Serviços'       ,'Frase de Serviços'        , ''         , ''      , X3_UOB   , ''       , ''       ,  1    , X3_UnOnB_R ,  ''     , ''      ,  ''     , 'N'     ,  'A'    , 'R'     ,  ''     , ''    ,''      , ''           ,  ''      , ''        , ''   , ''      ,''      , '4'     , 'S'  , ''      ,''     })
	aAdd( aSX3, {'NW2','43' ,'NW2_SERVIC', 'M'  , 10    , 0   ,'Frase Servic' ,'Frase Servic','Frase Servic','Frase de Serviços'      , 'Frase de Serviços'       ,'Frase de Serviços'        , ''         , ''      , X3_UOB   , ''       , ''       ,  1    , X3_UnOnB_R ,  ''     , ''      ,  ''     , 'N'     ,  'A'    , 'R'     ,  ''     , ''    ,''      , ''           ,  ''      , ''        , ''   , ''      ,''      , ''      , 'S'  , ''      ,''     })
	aAdd( aSX3, {'NX0','81' ,'NX0_SERVIC', 'M'  , 10    , 0   ,'Frase Servic' ,'Frase Servic','Frase Servic','Frase de Serviços'      , 'Frase de Serviços'       ,'Frase de Serviços'        , ''         , ''      , X3_UOB   , ''       , ''       ,  1    , X3_UnOnB_R ,  ''     , ''      ,  ''     , 'N'     ,  'A'    , 'R'     ,  ''     , ''    ,''      , ''           ,  ''      , ''        , ''   , ''      ,''      , ''      , 'S'  , ''      ,''     })
	aAdd( aSX3, {'NXA','D7' ,'NXA_SERVIC', 'M'  , 10    , 0   ,'Frase Servic' ,'Frase Servic','Frase Servic','Frase de Serviços'      , 'Frase de Serviços'       ,'Frase de Serviços'        , ''         , ''      , X3_UOB   , ''       , ''       ,  1    , X3_UnOnB_R ,  ''     , ''      ,  ''     , 'N'     ,  'A'    , 'R'     ,  ''     , ''    ,''      , ''           ,  ''      , ''        , ''   , ''      ,''      , ''      , 'S'  , ''      ,''     })

ElseIf cAtu == "91" //"Criação de campo com o link do Contrato no GED"

	// SX3       "ARQ","ORD","CAMPO"     ,"TIPO","TAM"  ,"DEC","TITULO"      ,"TITSPA"      ,"TITENG"      ,"DESCRIC"                 ,"DESCSPA"                  ,"DESCENG"                  ,"PICTURE"   ,"VALID"  ,"USADO"   ,"RELACAO" ,"F3"      ,"NIVEL","RESERV"    ,"CHECK"	,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX" , "CBOXSPA"  ,  "CBOXENG" ,  "PICTVAR","WHEN","INIBRW" ,"GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
	aAdd( aSX3, {'NT0','84' ,'NT0_LINKGD', 'C'  , 254   , 0   ,'Link GED'    ,'Link GED'    ,'Link GED'    ,'Link Contrato no GED'    ,'Link Contrato no GED'     ,'Link Contrato no GED'     , ''         , ''      ,  X3_UOB  , ''       , ''       ,  1    , X3_UnOnB_R ,  ''     , ''      ,  ''     , 'S'    ,  'A'    , 'R'     ,  ''     , ''    ,''      , ''           ,  ''      , ''        , ''   , ''      ,''      , '4'      , 'S'  , ''      ,''     })

ElseIf cAtu == "92" //"Ajuste da validação do campo de codigo de retificação do TimeSheet."

	CMPUpdField( "SX3", 2, "NUE_CRETIF", "X3_VALID" , "Vazio().Or.(ExistCpo('NSB',FWFLDGET('NUE_CRETIF'),1).And.JA144VLCPO('NUE_CRETIF'))" )

ElseIf cAtu == "93" //"Ajuste de gatilho para limpar o campo descrição de grupo de cliente do lançamento tabelado NV4_DGRUPO."

	// SX7      {"X7_CAMPO"  ,"X7_SEQUENC"," X7_REGRA"      ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS"   ,"X7_ORDEM","X7_CHAVE"                     ,"X7_CONDIC"            ,"X7_PROPRI"}
	aAdd( aSX7, {'NV4_CGRUPO','006'       ,'""'             ,'NV4_DGRUPO', 'P'     ,'N'      ,''           , 0        ,''                             ,"EMPTY(FWFLDGET('NV4_CGRUPO'))", 'S'       })

ElseIf cAtu == "94" //"Ajuste do X2_UNICO e campo NT7_CIDIOM da Tabela NT7 - Titulo do Caso por Idioma."

	aSX2Estr := {"X2_CHAVE","X2_UNICO"}
	aAdd(aSX2, {"NT7" ,""})

	CMPUpdField("SX3", 2, "NT7_CIDIOM", "X3_RESERV", X3_UOB_R )
	CMPUpdField("SX3", 2, "NT7_CIDIOM", "X3_VALID", "Vazio().Or.ExistCpo('NR1',FWFLDGET('NT7_CIDIOM'),1)" )

ElseIf cAtu == "95" //"Ajuste do Gatilho do campo de NWF_CLOJAD - Controle de Adiantamento."

	CMPUpdField("SX7", 1, "NWF_CLOJA "+"002", "X7_CAMPO" , "NWF_CLOJAD")
	CMPUpdField("SX7", 1, "NWF_CLOJAD"+"002", "X7_CHAVE" , "xFilial('NUH')+M->NWF_CCLIAD+M->NWF_CLOJAD")
	CMPUpdField("SX7", 1, "NWF_CLOJAD"+"002", "X7_CONDIC", "M->NWF_SITUAC=='2'")

ElseIf cAtu == "96" //"Inclusão do campo NVE_SIGLA5 no grupo de campos 073."

	CMPUpdField("SX3", 2, "NVE_SIGLA5", "X3_GRPSXG" , "073")


ElseIf cAtu == "97" //"Ajuste dos inicializadores padrão da tela de operação de pré-fatura."

	//NUE
	CMPUpdField("SX3", 2, "NUE_SIGLA1", "X3_RELACAO", "IF(!INCLUI,JA202DPART('1',NUE->NUE_CPART1),'')")
	CMPUpdField("SX3", 2, "NUE_SIGLA1", "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NUE->NUE_CPART1,'RD0_SIGLA')")

	CMPUpdField("SX3", 2, "NUE_DPART1", "X3_RELACAO", "IF(!INCLUI,JA202DPART('2',NUE->NUE_CPART1),'')")
	CMPUpdField("SX3", 2, "NUE_DPART1", "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NUE->NUE_CPART1,'RD0_NOME')")

	CMPUpdField("SX3", 2, "NUE_SIGLA2", "X3_RELACAO", "IF(!INCLUI,JA202DPART('1',NUE->NUE_CPART2),'')")
	CMPUpdField("SX3", 2, "NUE_SIGLA2", "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NUE->NUE_CPART2,'RD0_SIGLA')")

	CMPUpdField("SX3", 2, "NUE_DPART2", "X3_RELACAO", "IF(!INCLUI,JA202DPART('2',NUE->NUE_CPART2),'')")
	CMPUpdField("SX3", 2, "NUE_DPART2", "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NUE->NUE_CPART2,'RD0_NOME')")

	CMPUpdField("SX3", 2, "NUE_SIGLAA", "X3_RELACAO", "IF(!INCLUI,JA202DPART('1',NUE->NUE_CUSERA),'')")
	CMPUpdField("SX3", 2, "NUE_SIGLAA", "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NUE->NUE_CUSERA,'RD0_SIGLA')")

	CMPUpdField("SX3", 2, "NUE_DUSERA", "X3_RELACAO", "IF(!INCLUI,JA202DPART('2',NUE->NUE_CUSERA),'')")
	CMPUpdField("SX3", 2, "NUE_DUSERA", "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NUE->NUE_CUSERA,'RD0_NOME')")

	CMPUpdField("SX3", 2, "NUE_DGRPCL", "X3_RELACAO", "IF(!INCLUI,JA144DESCS('NUE_DGRPCL'),'')")
	CMPUpdField("SX3", 2, "NUE_DGRPCL", "X3_INIBRW",  "POSICIONE('ACY',1,xFilial('ACY')+NUE->NUE_CGRPCL,'ACY_DESCRI')")

	CMPUpdField("SX3", 2, "NUE_DCLIEN", "X3_RELACAO", "IF(!INCLUI,JA144DESCS('NUE_DCLIEN'),'')")
	CMPUpdField("SX3", 2, "NUE_DCLIEN", "X3_INIBRW",  "POSICIONE('SA1',1,xFilial('SA1')+NUE->NUE_CCLIEN+NUE->NUE_CLOJA,'A1_NOME')")

	CMPUpdField("SX3", 2, "NUE_DCASO" , "X3_RELACAO", "IF(!INCLUI,JA144DESCS('NUE_DCASO'),'')")
	CMPUpdField("SX3", 2, "NUE_DCASO" , "X3_INIBRW",  "JA144DESCS('NUE_DCASO')")

	CMPUpdField("SX3", 2, "NUE_DATIVI", "X3_RELACAO", "IF(!INCLUI,POSICIONE('NRC',1,xFilial('NRC')+NUE->NUE_CATIVI,'NRC_DESC'),'')")
	CMPUpdField("SX3", 2, "NUE_DATIVI", "X3_INIBRW",  "POSICIONE('NRC',1,xFilial('NRC')+NUE->NUE_CATIVI,'NRC_DESC')")

	CMPUpdField("SX3", 2, "NUE_DRETIF", "X3_RELACAO", "IF(!INCLUI,JA144DESCS('NUE_DRETIF'),'')")
	CMPUpdField("SX3", 2, "NUE_DRETIF", "X3_INIBRW",  "POSICIONE('NSB',1,xFilial('NSB')+NUE->NUE_CRETIF,'NSB_DESC')")

	CMPUpdField("SX3", 2, "NUE_DLTAB" , "X3_RELACAO", "IF(!INCLUI,JA144DESCS('NUE_DLTAB'),'')")
	CMPUpdField("SX3", 2, "NUE_DLTAB" , "X3_INIBRW",  "JA144DESCS('NUE_DLTAB')")

	CMPUpdField("SX3", 2, "NUE_DFASE" , "X3_RELACAO", "IF(!INCLUI,JA144DESCS('NUE_DFASE'),'')")

	CMPUpdField("SX3", 2, "NUE_DTAREB", "X3_RELACAO", "IF(!INCLUI,JA144DESCS('NUE_DTAREB'),'')")

	CMPUpdField("SX3", 2, "NUE_DTAREF", "X3_RELACAO", "IF(!INCLUI,JA144DESCS('NUE_DTAREF'),'')")

	CMPUpdField("SX3", 2, "NUE_DMOEDA", "X3_RELACAO", "IF(!INCLUI,JA202DMOED(NUE->NUE_CMOEDA),'')")

	CMPUpdField("SX3", 2, "NUE_DMOED1", "X3_RELACAO", "IF(!INCLUI,JA144DESCS('NUE_DMOED1'),'')")


	//NVY
	CMPUpdField("SX3", 2, "NVY_SIGLA", "X3_RELACAO", "IF(!INCLUI,JA202DPART('1',NVY->NVY_CPART),'')")
	CMPUpdField("SX3", 2, "NVY_SIGLA", "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NVY->NVY_CPART,'RD0_SIGLA')")

	CMPUpdField("SX3", 2, "NVY_DPART", "X3_RELACAO", "IF(!INCLUI,JA202DPART('2',NVY->NVY_CPART),'')")
	CMPUpdField("SX3", 2, "NVY_DPART", "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NVY->NVY_CPART,'RD0_NOME')")

	CMPUpdField("SX3", 2, "NVY_DCLIEN", "X3_RELACAO", "IF(!INCLUI,JA049DESC('NVY_DCLIEN'),'')")
	CMPUpdField("SX3", 2, "NVY_DCLIEN", "X3_INIBRW",  "POSICIONE('SA1',1,xFilial('SA1')+NVY->NVY_CCLIEN+NVY->NVY_CLOJA,'A1_NOME')")

	CMPUpdField("SX3", 2, "NVY_DCASO" , "X3_RELACAO", "IF(!INCLUI,JA049DESC('NVY_DCASO'),'')")
	CMPUpdField("SX3", 2, "NVY_DCASO" , "X3_INIBRW",  "JA049DESC('NVY_DCASO')")

	CMPUpdField("SX3", 2, "NVY_DGRUPO", "X3_RELACAO", "IF(!INCLUI,JA049DESC('NVY_DGRUPO'),'')")
	CMPUpdField("SX3", 2, "NVY_DGRUPO", "X3_INIBRW",  "POSICIONE('ACY',1,xFilial('ACY')+NVY->NVY_CGRUPO,'ACY_DESCRI')")

	CMPUpdField("SX3", 2, "NVY_DMOEDA", "X3_RELACAO", "IF(!INCLUI,JA202DMOED(NVY->NVY_CMOEDA),'')")
	CMPUpdField("SX3", 2, "NVY_DMOEDA", "X3_INIBRW",  "POSICIONE('CTO',1,xFilial('CTO')+NVY->NVY_CMOEDA,'CTO_SIMB')")

	CMPUpdField("SX3", 2, "NVY_TPCOB", "X3_INIBRW",  "POSICIONE('NRH',1,xFilial('NRH')+NVY->NVY_CTPDSP,'NRH_COBRAR')")

	//NV4
	CMPUpdField("SX3", 2, "NV4_SIGLA", "X3_RELACAO", "IF(!INCLUI,JA202DPART('1',NV4->NV4_CPART),'')")
	CMPUpdField("SX3", 2, "NV4_SIGLA", "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NV4->NV4_CPART,'RD0_SIGLA')")

	CMPUpdField("SX3", 2, "NV4_DPART", "X3_RELACAO", "IF(!INCLUI,JA202DPART('2',NV4->NV4_CPART),'')")
	CMPUpdField("SX3", 2, "NV4_DPART", "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NV4->NV4_CPART,'RD0_NOME')")

	CMPUpdField("SX3", 2, "NV4_DCLIEN", "X3_RELACAO", "IF(!INCLUI,JA027DESCS('NV4_DCLIEN'),'')")
	CMPUpdField("SX3", 2, "NV4_DCLIEN", "X3_INIBRW",  "POSICIONE('SA1',1,xFilial('SA1')+NV4->NV4_CCLIEN+NV4->NV4_CLOJA,'A1_NOME')")

	CMPUpdField("SX3", 2, "NV4_DCASO" , "X3_RELACAO", "IF(!INCLUI,JA027DESCS('NV4_DCASO'),'')")
	CMPUpdField("SX3", 2, "NV4_DCASO" , "X3_INIBRW",  "JA027DESCS('NV4_DCASO')")

	CMPUpdField("SX3", 2, "NV4_DGRUPO", "X3_RELACAO", "IF(!INCLUI,JA027DESCS('NV4_DGRUPO'),'')")
	CMPUpdField("SX3", 2, "NV4_DGRUPO", "X3_INIBRW",  "POSICIONE('ACY',1,xFilial('ACY')+NV4->NV4_CGRUPO,'ACY_DESCRI')")

	CMPUpdField("SX3", 2, "NV4_DMOEH", "X3_RELACAO", "IF(!INCLUI,JA202DMOED(NV4->NV4_CMOEH),'')")
	CMPUpdField("SX3", 2, "NV4_DMOEH", "X3_INIBRW",   "POSICIONE('CTO',1,xFilial('CTO')+NV4->NV4_CMOEH,'CTO_SIMB')")

	CMPUpdField("SX3", 2, "NV4_DMOED", "X3_RELACAO", "IF(!INCLUI,JA202DMOED(NV4->NV4_CMOED),'')")
	CMPUpdField("SX3", 2, "NV4_DMOED", "X3_INIBRW",   "POSICIONE('CTO',1,xFilial('CTO')+NV4->NV4_CMOED,'CTO_SIMB')")

	//NX2
	CMPUpdField("SX3", 2, "NX2_TKRET", "X3_VALID", "J202TKTDS('NX2')")

	CMPUpdField("SX3", 2, "NX2_CLTAB" , "X3_TAMANHO",  6)

	CMPUpdField("SX3", 2, "NX2_SIGLA" , "X3_RELACAO", "IF(!INCLUI,JA202DPART('1',NX2->NX2_CPART),'')")
	CMPUpdField("SX3", 2, "NX2_SIGLA" , "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NX2->NX2_CPART,'RD0_SIGLA')")

	CMPUpdField("SX3", 2, "NX2_DPART" , "X3_RELACAO", "IF(!INCLUI,JA202DPART('2',NX2->NX2_CPART),'')")
	CMPUpdField("SX3", 2, "NX2_DPART" , "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NX2->NX2_CPART,'RD0_NOME')")

	CMPUpdField("SX3", 2, "NX2_DCLIEN", "X3_RELACAO", "IF(!INCLUI,JA202DESCS('NX2_DCLIEN'),'')")
	CMPUpdField("SX3", 2, "NX2_DCLIEN", "X3_INIBRW",  "POSICIONE('SA1',1,xFilial('SA1')+NX2->NX2_CCLIEN+NX2->NX2_CLOJA,'A1_NOME')")

	CMPUpdField("SX3", 2, "NX2_DCONTR", "X3_RELACAO", "IF(!INCLUI,JA202DESCS('NX2_DCONTR'),'')")
	CMPUpdField("SX3", 2, "NX2_DCONTR", "X3_INIBRW",  "POSICIONE('NT0',1,xFilial('NT0')+NX2->NX2_CCONTR ,'NT0_NOME')")

	CMPUpdField("SX3", 2, "NX2_DCASO", "X3_RELACAO", "IF(!INCLUI,JA202DESCS('NX2_DCASO'),'')")
	CMPUpdField("SX3", 2, "NX2_DCASO", "X3_INIBRW",  "JA202DESCS('NX2_DCASO')")

	CMPUpdField("SX3", 2, "NX2_DMOPRE", "X3_RELACAO", "IF(!INCLUI,JA202DESCS('NX2_DMOPRE'),'')")
	CMPUpdField("SX3", 2, "NX2_DMOPRE", "X3_INIBRW",  "POSICIONE('CTO',1,xFilial('CTO')+NX2->NX2_CMOPRE,'CTO_SIMB')")

	CMPUpdField("SX3", 2, "NX2_DMOTBH", "X3_RELACAO", "IF(!INCLUI,JA202DMOED(NX2->NX2_CMOTBH),'')")
	CMPUpdField("SX3", 2, "NX2_DMOTBH", "X3_INIBRW",  "POSICIONE('CTO',1,xFilial('CTO')+NX2->NX2_CMOTBH,'CTO_SIMB')")

	//NX1
	// SX3      "ARQ","ORD","CAMPO"     ,"TIPO","TAM"                  ,"DEC" ,"TITULO"             ,"TITSPA" ,"TITENG"  ,"DESCRIC"                 ,"DESCSPA"  ,"DESCENG"   ,"PICTURE"       ,"VALID"                                                                                                                ,"USADO"   ,"RELACAO"                                                                           ,"F3"      ,"NIVEL","RESERV"     ,"CHECK"  ,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER" ,"CBOX"                   , "CBOXSPA"                 ,   "CBOXENG"                 ,"PICTVAR"    ,"WHEN","INIBRW"                                                          ,"GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
	aAdd(aSX3, {'NX1','53' ,'NX1_CONTTS','N'   , 10                    , 0   ,'Time Sheets'         ,''      ,''        ,'Time Sheets do caso'      ,''         ,''          ,'@E 99,999,999' , ''                                                                                                                    ,X3_UOB    , "J202LdNX1('NX1_CONTTS')"                                                          , ''       , 1     , X3_UnOnB_R  , ''      , ''      , 'S'    , 'N'     , 'V'      ,'V'     , ''      , ''       , ''                      , ''                        ,   ''                        ,    ''       , ''   ,''                                                               , ''     , ''      , 'S'   , ''      ,'' })
	aAdd(aSX3, {'NX1','54' ,'NX1_CONTDP','N'   , 10                    , 0   ,'Despesas'            ,''      ,''        ,'Despesas do caso'         ,''         ,''          ,'@E 99,999,999' , ''                                                                                                                    ,X3_UOB    , "J202LdNX1('NX1_CONTDP')"                                                          , ''       , 1     , X3_UnOnB_R  , ''      , ''      , 'S'    , 'N'     , 'V'      ,'V'     , ''      , ''       , ''                      , ''                        ,   ''                        ,    ''       , ''   ,''                                                               , ''     , ''      , 'S'   , ''      ,'' })
	aAdd(aSX3, {'NX1','55' ,'NX1_CONTLT','N'   , 10                    , 0   ,'Lanc. Tab.'          ,''      ,''        ,'Lanc. Tabelado do caso'   ,''         ,''          ,'@E 99,999,999' , ''                                                                                                                    ,X3_UOB    , "J202LdNX1('NX1_CONTLT')"                                                          , ''       , 1     , X3_UnOnB_R  , ''      , ''      , 'S'    , 'N'     , 'V'      ,'V'     , ''      , ''       , ''                      , ''                        ,   ''                        ,    ''       , ''   ,''                                                               , ''     , ''      , 'S'   , ''      ,'' })

	aAdd(aSX3, {'NX1','56' ,'NX1_CEMP'  ,'C'   , TamSx3('NUH_CEMP')[1] , 0   ,'Emp e-billing'       ,''      ,''        ,'Empresa e-billing'        ,''         ,''          ,''              , ''                                                                                                                    ,X3_UOB    , "J202LdNX1('NX1_CEMP')"                                                            , ''       , 1     , X3_UnOnB_R  , ''      , ''      , 'S'    , 'N'     , 'V'      ,'V'     , ''      , ''       , ''                      , ''                        ,   ''                        ,    ''       , ''   ,''                                                               , ''     , ''      , 'S'   , ''      ,'' })
	aAdd(aSX3, {'NX1','57' ,'NX1_CDOC'  ,'C'   , TamSx3('NRX_CDOC')[1] , 0   ,'Doc e-billing'       ,''      ,''        ,'Documento e-billing'      ,''         ,''          ,''              , ''                                                                                                                    ,X3_UOB    , "J202LdNX1('NX1_CDOC')"                                                            , ''       , 1     , X3_UnOnB_R  , ''      , ''      , 'S'    , 'N'     , 'V'      ,'V'     , ''      , ''       , ''                      , ''                        ,   ''                        ,    ''       , ''   ,''                                                               , ''     , ''      , 'S'   , ''      ,'' })

	aAdd(aSX3, {'NX1','58' ,'NX1_CIDIO' ,'C'   , TamSx3('NVE_CIDIO')[1], 0   ,'Cod. Idioma'         ,''      ,''        ,'Código de Idimoa do Caso' ,''         ,''          ,''              , ''                                                                                                                    ,X3_UOB    , "J202LdNX1('NX1_CIDIO')"                                                           , ''       , 1     , X3_UnOnB_R  , ''      , ''      , 'S'    , 'N'     , 'V'      ,'V'     , ''      , ''       , ''                      , ''                        ,   ''                        ,    ''       , ''   ,''                                                               , ''     , ''      , 'S'   , ''      ,'' })


	CMPUpdField("SX3", 2, "NX1_TKRET", "X3_VALID", "J202TKTDS('NX1')")

	CMPUpdField("SX3", 2, "NX1_DCLIEN", "X3_RELACAO", "POSICIONE('SA1',1,xFilial('SA1')+NX1->NX1_CCLIEN+NX1->NX1_CLOJA,'A1_NOME')")
	CMPUpdField("SX3", 2, "NX1_DCLIEN", "X3_INIBRW",  "POSICIONE('SA1',1,xFilial('SA1')+NX1->NX1_CCLIEN+NX1->NX1_CLOJA,'A1_NOME')")

	CMPUpdField("SX3", 2, "NX1_DCONTR", "X3_RELACAO", "POSICIONE('NT0',1,xFilial('NT0')+NX1->NX1_CCONTR,'NT0_NOME')")
	CMPUpdField("SX3", 2, "NX1_DCONTR", "X3_INIBRW",  "POSICIONE('NT0',1,xFilial('NT0')+NX1->NX1_CCONTR,'NT0_NOME')")

	CMPUpdField("SX3", 2, "NX1_DCASO",  "X3_RELACAO", "POSICIONE('NVE',1,xFilial('NVE')+NX1->(NX1_CCLIEN+NX1_CLOJA+NX1_CCASO),'NVE_TITULO')")
	CMPUpdField("SX3", 2, "NX1_DCASO",  "X3_INIBRW",  "JA202DESCS('NX1_DCASO')")

	CMPUpdField("SX3", 2, "NX1_DJCONT", "X3_RELACAO", "JA202DESCS('NX1_DJCONT')")
	CMPUpdField("SX3", 2, "NX1_DJCONT", "X3_INIBRW",  "POSICIONE('NW2',1,xFilial('NW2')+NX1->NX1_CJCONT,'NW2_DESC')")

	CMPUpdField("SX3", 2, "NX1_SIGLA",  "X3_RELACAO", "JA202DPART('1',NX2->NX2_CPART)")
	CMPUpdField("SX3", 2, "NX1_SIGLA", " X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NX1->NX1_CPART,'RD0_SIGLA')")

	CMPUpdField("SX3", 2, "NX1_DPART",  "X3_RELACAO", "JA202DPART('2',NX2->NX2_CPART)")
	CMPUpdField("SX3", 2, "NX1_DPART",  "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NX1->NX1_CPART,'RD0_NOME')")

	CMPUpdField("SX3", 2, "NX1_DMOETH", "X3_RELACAO", "JA202DMOED(NX1->NX1_CMOETH)")
	CMPUpdField("SX3", 2, "NX1_DMOETH", "X3_INIBRW",  "POSICIONE('CTO',1,xFilial('CTO')+NX1->NX1_CMOETH,'CTO_SIMB')")

	CMPUpdField("SX3", 2, "NX1_DTPREL", "X3_RELACAO", "JA202DESCS('NX1_DTPREL')")
	CMPUpdField("SX3", 2, "NX1_DTPREL", "X3_INIBRW",  "POSICIONE('NRJ',1,xFilial('NRJ')+NX1->NX1_CTPREL,'NRJ_DESC')")

	CMPUpdField("SX3", 2, "NX1_DRETRV", "X3_RELACAO", "JA202DESCS('NX1_DRETRV')")
	CMPUpdField("SX3", 2, "NX1_DRETRV", "X3_INIBRW",  "POSICIONE('NSC',1,xFilial('NSC')+NX1->NX1_RETREV,'NSC_DESC')")

	//NX8
	CMPUpdField("SX3", 2, "NX8_TKRET", "X3_VALID", "J202TKTDS('NX8')")

	CMPUpdField("SX3", 2, "NX8_DCLIEN" ,"X3_RELACAO", "POSICIONE('SA1',1,xFilial('SA1')+NX8->NX8_CCLIEN+NX8->NX8_CLOJA,'A1_NOME')")
	CMPUpdField("SX3", 2, "NX8_DCLIEN" ,"X3_INIBRW",  "POSICIONE('SA1',1,xFilial('SA1')+NX8->NX8_CCLIEN+NX8->NX8_CLOJA,'A1_NOME')")

	CMPUpdField("SX3", 2, "NX8_DCONTR", "X3_RELACAO", "POSICIONE('NT0',1,xFilial('NT0')+NX8->NX8_CCONTR,'NT0_NOME')")
	CMPUpdField("SX3", 2, "NX8_DCONTR", "X3_INIBRW",  "POSICIONE('NT0',1,xFilial('NT0')+NX8->NX8_CCONTR,'NT0_NOME')")

	CMPUpdField("SX3", 2, "NX8_DJCONT", "X3_RELACAO", "POSICIONE('NW2',1,xFilial('NW2')+NX8->NX8_CJCONT,'NW2_DESC')")
	CMPUpdField("SX3", 2, "NX8_DJCONT", "X3_INIBRW",  "POSICIONE('NW2',1,xFilial('NW2')+NX8->NX8_CJCONT,'NW2_DESC')")

	CMPUpdField("SX3", 2, "NX8_DTPREL", "X3_USADO", X3_nU)

	CMPUpdField("SX3", 2, "NX8_DMOETH", "X3_RELACAO", "JA202DMOED(NX8->NX8_CMOETH)")
	CMPUpdField("SX3", 2, "NX8_DMOETH", "X3_INIBRW",  "POSICIONE('CTO',1,xFilial('CTO')+NX8->NX8_CMOETH,'CTO_SIMB')")

	CMPUpdField("SX3", 2, "NX8_DPART", "X3_RELACAO", "JA202DPART('2',NX8->NX8_CPART)")
	CMPUpdField("SX3", 2, "NX8_DPART", "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NX8->NX8_CPART,'RD0_NOME')")

	CMPUpdField("SX3", 2, "NX8_SIGLA", "X3_RELACAO", "JA202DPART('1',NX8->NX8_CPART)")
	CMPUpdField("SX3", 2, "NX8_SIGLA", "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NX8->NX8_CPART,'RD0_SIGLA')")

	CMPUpdField("SX3", 2, "NX8_TPCOBH", "X3_RELACAO", "JA202DESCS('NX8_TPCOBH')")
	CMPUpdField("SX3", 2, "NX8_TPCOBH", "X3_INIBRW",  "JA202DESCS('NX8_TPCOBH')")

	CMPUpdField("SX3", 2, "NX8_TPCOBF", "X3_RELACAO", "JA202DESCS('NX8_TPCOBF')")
	CMPUpdField("SX3", 2, "NX8_TPCOBF", "X3_INIBRW",  "JA202DESCS('NX8_TPCOBF')")

	CMPUpdField("SX3", 2, "NX8_TPNCOB", "X3_RELACAO", "JA202DESCS('NX8_TPNCOB')")
	CMPUpdField("SX3", 2, "NX8_TPNCOB", "X3_INIBRW",  "JA202DESCS('NX8_TPNCOB')")

	CMPUpdField("SX3", 2, "NX8_CTPHON", "X3_RELACAO", "POSICIONE('NT0',1,xFilial('NT0')+NX8->NX8_CCONTR, 'NT0_CTPHON')")
	CMPUpdField("SX3", 2, "NX8_CTPHON", "X3_INIBRW",  "POSICIONE('NT0',1,xFilial('NT0')+NX8->NX8_CCONTR, 'NT0_CTPHON')")

	CMPUpdField("SX3", 2, "NX8_DTPHON", "X3_RELACAO", "JA202DESCS('NX8_DTPHON')")
	CMPUpdField("SX3", 2, "NX8_DTPHON", "X3_INIBRW",  "JA202DESCS('NX8_DTPHON')")

	//NX4
	CMPUpdField("SX3", 2, "NX4_DPART" , "X3_RELACAO", "JA202DPART('2',NX4->NX4_CPART)")
	CMPUpdField("SX3", 2, "NX4_DPART" , "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NX4->NX4_CPART,'RD0_NOME')")

	//NX0
	CMPUpdField("SX3", 2, "NX0_DMOEDA", "X3_RELACAO", "JA202DMOED(NX0->NX0_CMOEDA)")
	CMPUpdField("SX3", 2, "NX0_DMOEDA", "X3_INIBRW",  "POSICIONE('CTO',1,xFilial('CTO')+NX0->NX0_CMOEDA,'CTO_SIMB')")

	CMPUpdField("SX3", 2, "NX0_DESCR" , "X3_RELACAO", "POSICIONE('NS7',1,xFilial('NS7')+NX0->NX0_CESCR,'NS7_NOME')")
	CMPUpdField("SX3", 2, "NX0_DESCR" , "X3_INIBRW",  "POSICIONE('NS7',1,xFilial('NS7')+NX0->NX0_CESCR,'NS7_NOME')")

	CMPUpdField("SX3", 2, "NX0_DCONTR", "X3_RELACAO", "POSICIONE('NT0',1,xFilial('NT0')+NX0->NX0_CCONTR,'NT0_NOME')")
	CMPUpdField("SX3", 2, "NX0_DCONTR", "X3_INIBRW",  "POSICIONE('NT0',1,xFilial('NT0')+NX0->NX0_CCONTR,'NT0_NOME')")

	CMPUpdField("SX3", 2, "NX0_CTPHON", "X3_RELACAO", "POSICIONE('NT0',1,xFilial('NT0')+NX0->NX0_CCONTR, 'NT0_CTPHON')")
	CMPUpdField("SX3", 2, "NX0_CTPHON", "X3_INIBRW",  "POSICIONE('NT0',1,xFilial('NT0')+NX0->NX0_CCONTR, 'NT0_CTPHON')")

	CMPUpdField("SX3", 2, "NX0_DTPHON", "X3_RELACAO", "JA202DESCS('NX0_DTPHON')")
	CMPUpdField("SX3", 2, "NX0_DTPHON", "X3_INIBRW",  "JA202DESCS('NX0_DTPHON')")

	CMPUpdField("SX3", 2, "NX0_SIGLA" , "X3_RELACAO", "JA202DPART('1', NX0->NX0_CPART)")
	CMPUpdField("SX3", 2, "NX0_SIGLA" , "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NX0->NX0_CPART,'RD0_SIGLA')")

	CMPUpdField("SX3", 2, "NX0_DPART" , "X3_RELACAO", "JA202DPART('2', NX0->NX0_CPART)")
	CMPUpdField("SX3", 2, "NX0_DPART" , "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NX0->NX0_CPART,'RD0_NOME')")

	CMPUpdField("SX3", 2, "NX0_DGRUPO", "X3_RELACAO", "POSICIONE('ACY',1,xFilial('ACY')+NX0->NX0_CGRUPO,'ACY_DESCRI')")
	CMPUpdField("SX3", 2, "NX0_DGRUPO", "X3_INIBRW",  "POSICIONE('ACY',1,xFilial('ACY')+NX0->NX0_CGRUPO,'ACY_DESCRI')")

	CMPUpdField("SX3", 2, "NX0_DCLIEN" ,"X3_RELACAO", "POSICIONE('SA1',1,xFilial('SA1')+NX0->NX0_CCLIEN+NX0->NX0_CLOJA,'A1_NOME')")
	CMPUpdField("SX3", 2, "NX0_DCLIEN" ,"X3_INIBRW",  "POSICIONE('SA1',1,xFilial('SA1')+NX0->NX0_CCLIEN+NX0->NX0_CLOJA,'A1_NOME')")

	CMPUpdField("SX3", 2, "NX0_DCONTA", "X3_RELACAO", "POSICIONE('SU5',1,xFilial('SU5')+NX0->NX0_CCONTA,'U5_CONTAT')")
	CMPUpdField("SX3", 2, "NX0_DCONTA", "X3_INIBRW",  "POSICIONE('SU5',1,xFilial('SU5')+NX0->NX0_CCONTA,'U5_CONTAT')")

	CMPUpdField("SX3", 2, "NX0_DSITCB", "X3_RELACAO", "POSICIONE('NSC',1,xFilial('NSC')+NX0->NX0_SITCB,'NSC_DESC')")
	CMPUpdField("SX3", 2, "NX0_DSITCB", "X3_INIBRW",  "POSICIONE('NSC',1,xFilial('NSC')+NX0->NX0_SITCB,'NSC_DESC')")

	CMPUpdField("SX3", 2, "NX0_DIDIO" , "X3_RELACAO", "POSICIONE('NR1',1,xFilial('NR1')+NX0->NX0_CIDIO,'NR1_DESC')")
	CMPUpdField("SX3", 2, "NX0_DIDIO" , "X3_INIBRW",  "POSICIONE('NR1',1,xFilial('NR1')+NX0->NX0_CIDIO,'NR1_DESC')")

	CMPUpdField("SX3", 2, "NX0_DUSUEM", "X3_RELACAO", "JA202DPART('2',NX0->NX0_USUEMI)")
	CMPUpdField("SX3", 2, "NX0_DUSUEM", "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NX0->NX0_USUEMI,'RD0_NOME')")

	CMPUpdField("SX3", 2, "NX0_DUSRAL", "X3_RELACAO", "JA202DPART('2',NX0->NX0_USRALT)")
	CMPUpdField("SX3", 2, "NX0_DUSRAL", "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NX0->NX0_USRALT,'RD0_NOME')")

	CMPUpdField("SX3", 2, "NX0_DUSRCA", "X3_RELACAO", "JA202DPART('2',NX0->NX0_USRCAN)")
	CMPUpdField("SX3", 2, "NX0_DUSRCA", "X3_INIBRW",  "POSICIONE('RD0',1,xFilial('RD0')+NX0->NX0_USRCAN,'RD0_NOME')")

ElseIf cAtu == "98" //"Ajuste do campo NX8_CTPHON de Virtual para Real"

	CMPUpdField( "SX3", 2, "NX8_CTPHON", "X3_CONTEXT", 'R' )
	CMPUpdField( "SX3", 2, "NX8_CTPHON", "X3_RELACAO", '' )
	CMPUpdField( "SX3", 2, "NX8_CTPHON", "X3_INIBRW", '' )

ElseIf cAtu == "99" //"Criação de flag para observação obrigatória (NSC_OBDESC) no Tipo de Retorno (NSC)"

	// SX3       "ARQ","ORD","CAMPO"     ,"TIPO","TAM"  ,"DEC","TITULO"      ,"TITSPA"      ,"TITENG"      ,"DESCRIC"                 ,"DESCSPA"                  ,"DESCENG"                  ,"PICTURE" ,"VALID"           ,"USADO"  ,"RELACAO" ,"F3"      ,"NIVEL","RESERV"    ,"CHECK"	,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX"        , "CBOXSPA"  ,  "CBOXENG" ,  "PICTVAR","WHEN","INIBRW" ,"GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
	aAdd( aSX3, {'NSC','06' ,'NSC_OBDESC', 'C'  , 1     , 0   ,'Obs Obrig?'  ,'Obs Obrig?'  ,'Obs Obrig?'  ,'Observação obrigatória?' ,'Observação obrigatória?'  ,'Observação obrigatória?'  , ''       , 'Pertence("12")' , X3_UOB  , '"2"'    , ''       ,  1    , X3_UnOnB_R ,  ''     , ''      ,  ''     , 'N'     ,  'A'    , 'R'     ,  ''     , ''      ,'1=Sim;2=Não' , ''         ,  ''        , ''        , ''   , ''      ,''      , ''      , 'S'  , ''      ,''     })

ElseIf cAtu == "100" //"Carga inicial dos Contatos (SU5) na fila de sincronização"

	aAdd(aSX1,{'JURA170'   , '38'      ,'JURA232 - Contatos ?'           ,'JURA232 - Contatos ?'             ,'JURA232 - Contatos ?'       ,'MV_CI3' ,'C'    , 1        , 0         ,  2        ,'C'    , ''     ,'MV_PAR38'    , 'Sim'      , 'Sí'      , 'Yes'     , ''           ,''        , 'Não'          , 'No'           , 'No'      , ''         , ''     , ''       , ''           , ''        , ''     , ''     , ''     , ''       ,  ''      , ''     , ''     , ''     , ''        ,  ''       , ''     , ''   , 'S'   , ''      , ''        , '' })

EndIf


Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ProxSX3  ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a próxima ordem disponivel no SX3 para o ALIAS     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxSX3(cAlias,cCpo)
Local aArea 	:= GetArea()
Local aAreaSX3 	:= SX3->(GetArea())
Local nOrdem	:= 0
Local nPosOrdem	:= 0

Static aOrdem	:= {}

Default cCpo	:= ""

IF !Empty(cCpo)
	SX3->(DbSetOrder(2))
	IF SX3->(MsSeek(cCpo))
		nOrdem := Val(RetAsc(SX3->X3_ORDEM,3,.F.))
	ENDIF
ENDIF

IF Empty(cCpo) .OR. nOrdem == 0

	IF (nPosOrdem := aScan(aOrdem, {|aLinha| aLinha[1] == cAlias})) == 0

		SX3->(dbSetOrder(1))
		SX3->(MsSeek(cAlias))
		WHILE SX3->(!EOF()) .AND. SX3->X3_ARQUIVO == cAlias
			nOrdem++
			SX3->(dbSkip())
		END
		nOrdem++
		AADD(aOrdem,{cAlias,nOrdem})

	ELSE
    	aOrdem[nPosOrdem][2]++
		nOrdem := aOrdem[nPosOrdem][2]

    ENDIF

ENDIF

RestArea(aAreaSX3)
RestArea(aArea)

Return RetAsc(Str(nOrdem),2,.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PoeOrdem ³ Autor ³ Mauricio MR			³ Data ³ 23/05/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Reordena os campos das tabelas passadas como parametro	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RHUPDGPE                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PoeOrdem(aAlias)
Local aArea		:= GetArea()
Local aSX3Area	:= Sx3->(GetArea())
Local nSX3Ord	:= 0
Local nAlias	:= 0
Local nCampos	:= 0
Local aOrdem	:= {}
Local nOrd		:= 0
Local cOrd		:= ''

//-- Corre todas as tabelas passadas
For nAlias := 1 To Len( aAlias )

	nOrd	:= 0
	cOrd	:= ''
	aOrdem	:= {}

	nSX3Ord	:= SX3->(DbSetOrder(1))

	SX3->( dbSeek( aAlias[ nAlias ] ) )

	//-- Obtem as novas ordens sem risco de perder a sequencia de alteracao
	Do While SX3->( ! EoF() ) .And. SX3->X3_ARQUIVO == aAlias[ nAlias ]
        nOrd ++
		cOrd := RetAsc(Str(nOrd),2,.T.)

		If SX3->X3_ORDEM <> cOrd
			AAdd(aOrdem, {"SX3",2,SX3->X3_CAMPO,"X3_ORDEM", cOrd} )
		EndIf

		SX3->(DbSetOrder(nSX3Ord))

		SX3->( dbSkip() )

	EndDo

	//-- Realiza a alteracao efetiva da ordem
	For nCampos:=1 To Len(aOrdem)
		CMPUpdField(;
					aOrdem[nCampos][1],; //01 - Alias
					aOrdem[nCampos][2],; //02 - Ordem
					aOrdem[nCampos][3],; //03 - Campo
					aOrdem[nCampos][4],; //04 - Coluna do campo
					aOrdem[nCampos][5];  //05 - Conteudo
		 )
	Next nCampos

Next nAlias

RestArea(aSX3Area)
RestArea(aArea)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±±±
±±³Fun‡…o    ³ PegaTamCpo   ³ Autor ³ José da Cunha Borges ³ Data ³ 14/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o tamanho de campo , pesquisando na SXG               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PegaTamCpo(cAlias,cCpo)
Local aArea     := GetArea()
Local aAreaSX3  := SX3->(GetArea())

Default cCpo	    := ""
Static  cTamCpo := ""

IF !Empty(cCpo)
	SXG->(DbSetOrder(1))
	IF SXG->(MsSeek(cCpo))
		cTamCpo:=SXG->XG_SIZE
	ENDIF
ENDIF

RestArea(aAreaSX3)
RestArea(aArea)

Return(cTamCpo)