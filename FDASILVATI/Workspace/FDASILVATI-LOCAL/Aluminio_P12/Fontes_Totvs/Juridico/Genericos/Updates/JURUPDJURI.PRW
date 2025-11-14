#include "rwmake.ch"
#include "protheus.ch"
#include "JURUPDJURI.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )
 
//Data da ultima atualizacao realizada
//====================================
//#define CMP_LAST_UPDATED "07/07/2014"    //-76-"Flag de integração de garantias no Financeiro"
//#define CMP_LAST_UPDATED "26/08/2014"    //-77-"Exportação Personalizada por tipo de Assunto Jurídico"
//#define CMP_LAST_UPDATED "04/09/2014"    //-78-"Integração Kurier"
//#define CMP_LAST_UPDATED "01/09/2014"    //-79-"Aceleradores e Gerador de Petição"
//#define CMP_LAST_UPDATED "01/09/2014"    //-80-"Restrição de Cadastros Básicos"
//#define CMP_LAST_UPDATED "09/09/2014"    //-81-"Restrição de Escritório e Área"
//#define CMP_LAST_UPDATED "10/09/2014"    //-82-"Histórico Valores Atualizados"
//#define CMP_LAST_UPDATED "17/09/2014"    //-83-"Número de Filial de Origem para geração de relatórios"
//#define CMP_LAST_UPDATED "19/09/2014"    //-84-"Alteração do grid de processos vinculados, incidentes e relacionados."
//#define CMP_LAST_UPDATED "19/09/2014"    //-85-"Cadastro de Sentenças"
//#define CMP_LAST_UPDATED "02/10/2014"    //-86-"Inicializador Padrao Cod e Loja Fornecedor Correspondente"
//#define CMP_LAST_UPDATED "14/10/2014"    //-87-"Ajuste de campos na alteração de Despesas/Honorários do Processo."
//#define CMP_LAST_UPDATED "20/10/2014"    //-88-"Cadastro de Liminar"
//#define CMP_LAST_UPDATED "20/10/2014"    //-89-"Cadastro de Acordos"
//#define CMP_LAST_UPDATED "20/10/2014"    //-90-"Relatório de Auditoria"
//#define CMP_LAST_UPDATED "22/10/2014"    //-91-"Criação de parâmetros MV_JNT4CLI e MV_JNT4FAS"
//#define CMP_LAST_UPDATED "27/10/2014"    //-92-"Ajuste dos gatilhos do campo Loja da aba de Envolvidos em processos."
//#define CMP_LAST_UPDATED "28/10/2014"    //-93-"Ajuste do gatilho do campo Forma de Correção - Juros Primeira Instancia."
//#define CMP_LAST_UPDATED "28/10/2014"    //-94-"Criação do campo NWG_FILORI e alteração de chaves da tabela NWG"
//#define CMP_LAST_UPDATED "17/11/2014"    //-95-"Ajuste de gatilhos da rotina Valores em Discussão"
//#define CMP_LAST_UPDATED "18/11/2014"    //-96-"Ajuste de gatilhos Cliente e Loja da rotina Envolvidos"
//UPD-97 EXCLUIDO-"Alteração no campo NUV_CMOTIV - ALTER. PROCESSOS ENCERRADOS"
//#define CMP_LAST_UPDATED "19/11/2014"    //-98-"Cadastro de Incidentes, Vinculados e Relacionados"
//#define CMP_LAST_UPDATED "12/12/2014"    //-99-"Pergunte do Grafico de processos abertos e encerrados mês a mês"
//#define CMP_LAST_UPDATED "15/12/2014"    //-100-"Atualização Integração Contabil"
//#define CMP_LAST_UPDATED "15/12/2014"    //-101-"Relatório por assunto jurídico"
//#define CMP_LAST_UPDATED "18/12/2014"    //-102-"Ajustes na tabela Tipo de Assunto X Pesquisa"
//#define CMP_LAST_UPDATED "22/12/2014"    //-103-"Cadastro tabelado de envolvidos"
//#define CMP_LAST_UPDATED "29/12/2014"    //-104-"Ajuste Filial de Origem NWB - Geração de Relatorio de Extrato de Garantia"
//[CANCELADO]#define CMP_LAST_UPDATED "20/01/2015"    //-105-"Ajuste nos processos de sequenciamento da aba Envolvidos e Instâncias"
//#define CMP_LAST_UPDATED "22/01/2015"    //-106-"Adaptação da Validação de Empresa/Filial para DJ em Cadastro de Escritórios"
//#define CMP_LAST_UPDATED "26/01/2015"    //-107-"Ajuste nos gatilhos dos campos de Fornecedores na aba Envolvidos"
//#define CMP_LAST_UPDATED "04/02/2015"    //-108-"Ajustes nos campos, relacionamentos, indices e chaves únicas das rotinas de  Relacionados e Vinculados"
//#define CMP_LAST_UPDATED "20/02/2015"    //-109- "Compatibilizar a validação do campo NUZ_CAMPO."
//#define CMP_LAST_UPDATED "23/02/2015"    //-110- "Alteração de tamanho do campo NV3_VALOR"
//#define CMP_LAST_UPDATED "23/02/2015"    //-111- "Alteração de aba do campo descrição de forma de correção"
//#define CMP_LAST_UPDATED "20/03/2015"    //-112- "Contabilização de Levantamentos"
//#define CMP_LAST_UPDATED "02/04/2015"    //-113- "Alteração da descrição do parametro 'MV_JTRFWDR'"
//#define CMP_LAST_UPDATED "06/04/2015"    //-114- "Ajustes nos indices da rotina de Conf.Pesquisa e Campos"
//#define CMP_LAST_UPDATED "09/04/2015"    //-115- "Ajustes do gatilho do campo Cod. Advogado no cadastro de Follow-ups"
//#define CMP_LAST_UPDATED "27/04/2015"    //-116- "Ajustes na consulta padrão de município"
//#define CMP_LAST_UPDATED "28/04/2015"    //-117- "Ajuste no tamanho do campo Descrição do Ato na rotina de cadastro de Tipos de Follow-ups"
//#define CMP_LAST_UPDATED "29/04/2015"    //-118- "Ajustes nos campos da tabela de negociação para que os mesmos sejam configurados"
//#define CMP_LAST_UPDATED "29/04/2015"    //-119- "Ajuste no tamanho do campo da descrição de restrição de pesquisa"
//#define CMP_LAST_UPDATED "05/05/2015"    //-120-"Criação de parâmetros MV_JINSATU"
//#define CMP_LAST_UPDATED "13/05/2015"    //-121-"Validação Código de Entidade Origem na aba de Envolvidos"
//#define CMP_LAST_UPDATED "28/05/2015"    //-122-"Inclusão de filtro na consulta padrão de tipo de movimentação"
//#define CMP_LAST_UPDATED "29/05/2015"    //-123 - "Alteração no Inicializador do campo Descrição do Tipo de Assunto Jurídico"
//#define CMP_LAST_UPDATED "29/05/2015"    //-124 - "Ajuste do gatilho do campo loja de fornecedor no cadastro de garantia do processo."
//#define CMP_LAST_UPDATED "01/06/2015"    //-125 - "Ajuste do gatilho do campo loja de fornecedor no cadastro de despesas do processo."
//#define CMP_LAST_UPDATED "22/06/2015     //-125 - "Ajuste do gatilho do campo Cod Correspondente na aba de Instancias do processo."
//#define CMP_LAST_UPDATED "22/06/2015"    //-127 - "PCREQ-5641 - Exportação personalizada - Fase 02"
//#define CMP_LAST_UPDATED "03/07/2015     //-128 - "Habilita a inclusão de follow pu com data retroativa".
//#define CMP_LAST_UPDATED "07/07/2015"    //-129 - "Ajuste do gatilho Cod e Loja Cliente para verificação do codigo de caso automático"
//#define CMP_LAST_UPDATED "16/07/2015"    //-130 - "Ajuste na validação do campo código de município."
//#define CMP_LAST_UPDATED "17/07/2015"    //-131 - "Ajuste do modo de visualização do campo Codigo de Advogado em Follow Up
//#define CMP_LAST_UPDATED "29/07/2015"    //-132 - "Criação e Atualização de conteúdo e configurações do campo substituto ao campo NYP_DATAAL, campo NYP_DATALT"
//#define CMP_LAST_UPDATED "07/08/2015"    //-133 - "Ajuste na consulta padrão de rito e objeto"
//#define CMP_LAST_UPDATED "11/08/2015"    //-134 - "Criação de gatilho no campo Pólo em Envolvidos para ao alterar seu conteúdo limpar o campo Des Tipo Env"
//#define CMP_LAST_UPDATED "25/08/2015"    //-135 - "Ajuste no tamanho do campo símbolo da moeda de multa de 2ª instância."
//#define CMP_LAST_UPDATED "26/08/2015"    //-136 - "Ajuste na consulta padrão de comarca."
//#define CMP_LAST_UPDATED "27/08/2015"    //-137 - "Ajuste no campo Descrição Usuário aba Relaciona Pesquisa"
//#define CMP_LAST_UPDATED "20/10/2015"    //-138 - "Ajuste na ordem dos campos e a propriedades da NU6 "
//#define CMP_LAST_UPDATED "28/10/2015"    //-139 - "Campo filial de processo na publicação"
//#define CMP_LAST_UPDATED "13/11/2015"    //-140 - "Propriedade do campo NSY_DENVOL"
//#define CMP_LAST_UPDATED "23/11/2015"    //-141 - "Criação de gatilho no campo NT2_FILDES para ao alterar seu conteúdo limpar os campos"
//#define CMP_LAST_UPDATED "13/05/2016"    //-142 - "Criação do parâmetro MV_JTIPREL(Tipo de relatório)"
//#define CMP_LAST_UPDATED "19/05/2016"    //-143 - "Adição do campo filial da entidade externa na tabela de envolvidos"
//#define CMP_LAST_UPDATED "22/06/2016"    //-144 - "Criação de Perguntas para rotina JURA153 - Levantamento automático"
//#define CMP_LAST_UPDATED "23/06/2016"    //-145 - "Mudança de ferramenta de geração de relatórios fase 2"
//#define CMP_LAST_UPDATED "29/06/2016"    //-146 - "Parametro para Exibição da caixa de dialogo dos processos encontrados em outra instância - JURA020"
//#define CMP_LAST_UPDATED "15/07/2016"    //-147 - "Criação dos parâmetros MV_J098IDX, MV_J099IDX, MV_J100IDX e MV_J106IDX, para informar o indice de ordenação desejado"
//#define CMP_LAST_UPDATED "22/07/2016"    //-148 - "Ajuste no tamanho do campo de usuario de encerramento do processo"
//#define CMP_LAST_UPDATED "17/08/2016"    //-149 - "Criação de gatilho para zerar os campos NT2_VCPROV, NT2_VJPROV e NT2_VLRATU ao mudar a forma de correção"
//#define CMP_LAST_UPDATED "19/08/2016"    //-150 - "Ajuste na condição de edição dos campos Cliente? e Fornecedor? na aba de Envolvidos"
//#define CMP_LAST_UPDATED "19/08/2016"    //-151 - "Ajuste na validação dos campos de correção de valor para zerar valores ao serem editados"
//#define CMP_LAST_UPDATED "26/08/2016"    //-152 - "Redefinição das validações dos campos Cliente na rotina de Processos"
//#define CMP_LAST_UPDATED "05/09/2016"    //-153 - "Ajustes na campos, consultas e gatilhos de desdobramento de pagamento de correspondente"
//#define CMP_LAST_UPDATED "12/09/2016"    //-154 - "Ajuste na condição de edição do campo Condição de Pagamento (NT3_CONDPG)"
//#define CMP_LAST_UPDATED "05/10/2016"    //-155 - "Ajuste nos gatilhos de cadastro de Pesquisa"
//#define CMP_LAST_UPDATED "10/10/2016"    //-156 - "Ajuste na ordem dos campos da NT9"
//#define CMP_LAST_UPDATED "25/10/2016"    //-157 - "Remoção da validação da Consulta Padrão SU5JUR"
//#define CMP_LAST_UPDATED "05/12/2016"    //-158 - "Ajuste na consulta padrão e regra dos levantamentos de Garantias"
//#define CMP_LAST_UPDATED "13/01/2017"    //-159 - "Criação do parâmetro MV_JTPTTB (Tipo do título dos valores de tarifas bancárias e impostos)"
//#define CMP_LAST_UPDATED "17/01/2017"    //-160 - "Ajuste no retorno da consulta padrão NT9ENT"
//#define CMP_LAST_UPDATED "14/02/2017"    //-161 - "Ajuste nos campos NVK_CUSER e NVK_DUSER para o campo ser gatilhado e mostrado corretamente no grid"
//#define CMP_LAST_UPDATED "13/03/2017"    //-162 - "Ajuste na descrição do parâmetro adequando o texto a funcionalidade do mesmo."
//=====================================
#define CMP_LAST_UPDATED "29/03/2017"      //-163 - "Ajuste ao limpar campo de Sigla do profissional no assunto jurídico."

//-------------------------------------------------------------------
/*/{Protheus.doc} JURUPDJURI
Rotina padrão do SIGAJURI para atualização dos SXs. Baseada na RHUPDGPE.
Contempla todas as alterações de dicionário a partir de 30/06/2014
quanto a versão 11.8.

@author Cristina Cintra
@since 01/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Main Function JURUPDJURI()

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
/*/{Protheus.doc} LoadListJUR
Carrega a lista de atualizações do SIGAJURI. Baseada na LoadListGpe.

@author Cristina Cintra
@since 01/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function LoadListJUR()

	STATIC X3_nU		:= REPLICATE(CHAR(128),15)				//X3_USADO - Nao usado - Nao obrigatorio - Nao Browse
	STATIC X3_nU_R		:= REPLICATE(CHAR(128),2)				//X3_RESERV -Nao usado - Nao obrigatorio - Nao Browse
	STATIC X3_iUOB		:= REPLICATE(CHAR(128),14)+ CHAR(176)	//X3_USADO - campo parte indice -Usado - Obrigatorio - Browse
	STATIC X3_iUOB_R	:= CHAR(131)+ CHAR(128)					//X3_RESERV -campo parte indice -Usado - Obrigatorio - Browse
	STATIC X3_UOB		:= REPLICATE(CHAR(128),14)+ CHAR(160)	//X3_USADO
	STATIC X3_UOB_R		:= CHAR(251) + CHAR(128)				//X3_RESERV-Usado - Obrigatorio     - Browse
	STATIC X3_UnOnB_R	:= CHAR(254) + CHAR(192) 				//X3_RESERV-Usado - Nao Obrigatorio - Nao Browse
	STATIC X3_UnOB_R	:= CHAR(198) + CHAR(128) 				//X3_RESERV-Usado - Nao Obrigatorio - Browse
	STATIC X3_NUSO	:=REPLICATE(CHAR(128),15)
	//           Marca - Opção -  Descricao -       Disponibilizado -   Atualizado
	Aadd(aLista, { .F.,  "76", OemToAnsi(STR0006) ,Ctod("07/07/2014"), Ctod("//") }) //"Flag de integração de garantias no Financeiro"
	Aadd(aLista, { .F.,  "77", OemToAnsi(STR0007) ,Ctod("26/08/2014"), Ctod("//") }) //"Exportação Personalizada por tipo de Assunto Jurídico"
	Aadd(aLista, { .F.,  "78", OemToAnsi(STR0008) ,Ctod("04/09/2014"), Ctod("//") }) //"Integração Kurier"
	Aadd(aLista, { .F.,  "79", OemToAnsi(STR0009) ,Ctod("01/09/2014"), Ctod("//") }) //"Aceleradores e Gerador de Petição"
	Aadd(aLista, { .F.,  "80", OemToAnsi(STR0010) ,Ctod("01/09/2014"), Ctod("//") }) //"Restrição de Cadastros Básicos"
	Aadd(aLista, { .F.,  "81", OemToAnsi(STR0012) ,Ctod("10/09/2014"), Ctod("//") }) //"Restrição de Escritório e Área"
	Aadd(aLista, { .F.,  "82", OemToAnsi(STR0011) ,Ctod("09/09/2014"), Ctod("//") }) //"Histórico Valores Atualizados"
	Aadd(aLista, { .F.,  "83", OemToAnsi(STR0013) ,Ctod("17/09/2014"), Ctod("//") }) //"Número de Filial de Origem para geração de relatórios"
	Aadd(aLista, { .F.,  "84", OemToAnsi(STR0015) ,Ctod("19/09/2014"), Ctod("//") }) //"Alteração do grid de processos vinculados, incidentes e relacionados."
	Aadd(aLista, { .F.,  "85", OemToAnsi(STR0014) ,Ctod("19/09/2014"), Ctod("//") }) //"Cadastro de Sentenças"
	Aadd(aLista, { .F.,  "86", OemToAnsi(STR0019) ,Ctod("02/10/2014"), Ctod("//") }) //"Inicializador Padrao Cod e Loja Fornecedor Correspondente"
	Aadd(aLista, { .F.,  "87", OemToAnsi(STR0020) ,Ctod("14/10/2014"), Ctod("//") }) //"Ajuste de campos na alteração de Despesas/Honorários do Processo."
	Aadd(aLista, { .F.,  "88", OemToAnsi(STR0016) ,Ctod("20/10/2014"), Ctod("//") }) //"Cadastro de Liminar"
	Aadd(aLista, { .F.,  "89", OemToAnsi(STR0017) ,Ctod("20/10/2014"), Ctod("//") }) //"Cadastro de Acordos"
	Aadd(aLista, { .F.,  "90", OemToAnsi(STR0018) ,Ctod("20/10/2014"), Ctod("//") }) //"Relatório de Auditoria"
	Aadd(aLista, { .F.,  "91", OemToAnsi(STR0021) ,Ctod("22/10/2014"), Ctod("//") }) //"Criação de parâmetros MV_JNT4CLI e MV_JNT4FAS"
	Aadd(aLista, { .F.,  "92", OemToAnsi(STR0022) ,Ctod("22/10/2014"), Ctod("//") }) //"Ajuste dos gatilhos do campo Loja da aba de Envolvidos em processos."
	Aadd(aLista, { .F.,  "93", OemToAnsi(STR0023) ,Ctod("28/10/2014"), Ctod("//") }) //"Ajuste do gatilho do campo Forma de Correção - Juros Primeira Instancia."
	Aadd(aLista, { .F.,  "94", OemToAnsi(STR0024) ,Ctod("28/10/2014"), Ctod("//") }) //"Criação do campo NWG_FILORI e alteração de chaves da tabela NWG"
	Aadd(aLista, { .F.,  "95", OemToAnsi(STR0025) ,Ctod("17/11/2014"), Ctod("//") }) //"Ajuste de gatilhos da da rotina Valores em Discussão"
	Aadd(aLista, { .F.,  "96", OemToAnsi(STR0026) ,Ctod("18/11/2014"), Ctod("//") }) //"Ajuste de gatilhos Cliente e Loja da Aba Envolvidos (Tela de Processo)"
	Aadd(aLista, { .F.,  "98", OemToAnsi(STR0028) ,Ctod("24/11/2014"), Ctod("//") }) //"Cadastro de Incidentes, Vinculados e Relacionados"
	Aadd(aLista, { .F.,  "99", OemToAnsi(STR0029) ,Ctod("27/11/2014"), Ctod("//") }) //"Pergunte do Grafico de processos abertos e encerrados mês a mês
	Aadd(aLista, { .F., "100", OemToAnsi(STR0030) ,Ctod("12/12/2014"), Ctod("//") }) //"Atualizacao Integração Contabil"
	Aadd(aLista, { .F., "101", OemToAnsi(STR0031) ,Ctod("15/12/2014"), Ctod("//") }) //"Relatório por assunto jurídico"
	Aadd(aLista, { .F., "102", OemToAnsi(STR0032) ,Ctod("15/12/2014"), Ctod("//") }) //"Ajustes na tabela Tipo de Assunto X Pesquisa"
	Aadd(aLista, { .F., "103", OemToAnsi(STR0033) ,Ctod("24/12/2014"), Ctod("//") }) //"Cadastro tabelado de envolvidos"
	Aadd(aLista, { .F., "104", OemToAnsi(STR0034) ,Ctod("29/12/2014"), Ctod("//") }) //"Ajuste Filial de Origem NWB - Geração de Relatorio de Extrato de Garantia"
	//[CANCELADO] Aadd(aLista, { .F., "105", OemToAnsi(STR0035) ,Ctod("20/01/2015"), Ctod("//") }) //"Ajuste nos processos de sequenciamento da aba Envolvidos e Instâncias"
	Aadd(aLista, { .F., "106", OemToAnsi(STR0036) ,Ctod("21/01/2015"), Ctod("//") }) //"Ajuste nos processos de sequenciamento da aba Envolvidos e Instâncias"
	Aadd(aLista, { .F., "107", OemToAnsi(STR0037) ,Ctod("26/01/2015"), Ctod("//") }) //"Ajuste nos gatilhos dos campos de Fornecedores na aba Envolvidos"
	Aadd(aLista, { .F., "108", OemToAnsi(STR0038) ,Ctod("04/02/2015"), Ctod("//") }) //"Ajustes nos campos, relacionamentos, indices e chaves únicas das rotinas de  Relacionados e Vinculados"
	Aadd(aLista, { .F., "109", OemToAnsi(STR0039) ,Ctod("20/02/2015"), Ctod("//") }) //"Compatibilizar a validação do campo NUZ_CAMPO."
	Aadd(aLista, { .F., "110", OemToAnsi(STR0040) ,Ctod("23/02/2015"), Ctod("//") }) //"Alteração de tamanho do campo NV3_VALOR"
	Aadd(aLista, { .F., "111", OemToAnsi(STR0041) ,Ctod("23/02/2015"), Ctod("//") }) //"Alteração de aba do campo descrição de forma de correção"
	Aadd(aLista, { .F., "112", OemToAnsi(STR0044) ,Ctod("20/03/2015"), Ctod("//") }) //"Contabilização de levantamentos"
	Aadd(aLista, { .F., "113", OemToAnsi(STR0046) ,Ctod("02/04/2015"), Ctod("//") }) //"Alteração da descrição do parametro 'MV_JTRFWDR' "
	Aadd(aLista, { .F., "114", OemToAnsi(STR0045) ,Ctod("02/04/2015"), Ctod("//") }) //"Ajustes nos indices da rotina de Conf.Pesquisa e Campos"
	Aadd(aLista, { .F., "115", OemToAnsi(STR0047) ,Ctod("09/04/2015"), Ctod("//") }) //"Ajustes do gatilho do campo Cod. Advogado no cadastro de Follow-ups"
	Aadd(aLista, { .F., "116", OemToAnsi(STR0048) ,Ctod("27/04/2015"), Ctod("//") }) //"Ajustes na consulta padrão de município"
	Aadd(aLista, { .F., "117", OemToAnsi(STR0049) ,Ctod("28/04/2015"), Ctod("//") }) //"Ajuste no tamanho do campo Descrição do Ato na rotina de cadastro de Tipos de Follow-ups"
	Aadd(aLista, { .F., "118", OemToAnsi(STR0050) ,Ctod("29/04/2015"), Ctod("//") }) //"Ajustes nos campos da tabela de negociação para que os mesmos sejam configurados"
	Aadd(aLista, { .F., "119", OemToAnsi(STR0051) ,Ctod("29/04/2015"), Ctod("//") }) //"Ajuste no tamanho do campo da descrição de restrição de pesquisa"
	Aadd(aLista, { .F., "120", OemToAnsi(STR0052) ,Ctod("05/05/2015"), Ctod("//") }) //"Criação de parâmetros MV_JINSATU"
	Aadd(aLista, { .F., "121", OemToAnsi(STR0053) ,Ctod("13/05/2015"), Ctod("//") }) //"Validação Código de Entidade Origem na aba de Envolvidos"
	Aadd(aLista, { .F., "122", OemToAnsi(STR0054) ,Ctod("28/05/2015"), Ctod("//") }) //"Inclusão de filtro na consulta padrão de tipo de movimentação"
	Aadd(aLista, { .F., "123", OemToAnsi(STR0055) ,Ctod("28/05/2015"), Ctod("//") }) //"Alteração no Inicializador do campo Descrição do Tipo de Assunto Jurídico"
	Aadd(aLista, { .F., "124", OemToAnsi(STR0056) ,Ctod("29/05/2015"), Ctod("//") }) //"Ajuste do gatilho do campo loja de fornecedor no cadastro de garantia do processo."
	Aadd(aLista, { .F., "125", OemToAnsi(STR0057) ,Ctod("01/06/2015"), Ctod("//") }) //"Ajuste do gatilho do campo loja de fornecedor no cadastro de despesas do processo."
	Aadd(aLista, { .F., "126", OemToAnsi(STR0058) ,Ctod("22/06/2015"), Ctod("//") }) //"Ajuste do gatilho do campo Cod Correspondente na aba de Instancias do processo."
	Aadd(aLista, { .F., "127", OemToAnsi(STR0059) ,Ctod("22/06/2015"), Ctod("//") }) //"PCREQ-5641 - Exportação personalizada - Fase 02."
	Aadd(aLista, { .F., "128", OemToAnsi(STR0060) ,Ctod("03/07/2015"), Ctod("//") }) //"Habilita a inclusão de follow pu com data retroativa".
	Aadd(aLista, { .F., "129", OemToAnsi(STR0061) ,Ctod("07/07/2015"), Ctod("//") }) //"Ajuste do gatilho Cod e Loja Cliente para verificação do codigo de caso automático."
	Aadd(aLista, { .F., "130", OemToAnsi(STR0062) ,Ctod("16/07/2015"), Ctod("//") }) //"Ajuste na validação do campo código de município."
	Aadd(aLista, { .F., "131", OemToAnsi(STR0063) ,Ctod("17/07/2015"), Ctod("//") }) //"Ajuste do modo de visualização do campo Codigo de Advogado em Follow Up"
	Aadd(aLista, { .F., "132", OemToAnsi(STR0065) ,Ctod("29/07/2015"), Ctod("//") }) //"Criação e Atualização de conteúdo e configurações do campo substituto ao campo NYP_DATAAL, campo NYP_DATALT"
	Aadd(aLista, { .F., "133", OemToAnsi(STR0068) ,Ctod("07/08/2015"), Ctod("//") }) //"Ajuste na consulta padrão de rito e objeto"
	Aadd(aLista, { .F., "134", OemToAnsi(STR0069) ,Ctod("11/08/2015"), Ctod("//") }) //"Criação de gatilho no campo Pólo em Envolvidos para ao alterar seu conteúdo limpar o campo Des Tipo Env"
	Aadd(aLista, { .F., "135", OemToAnsi(STR0070) ,Ctod("25/08/2015"), Ctod("//") }) //"Ajuste no tamanho do campo símbolo da moeda de multa de 2ª instância."
	Aadd(aLista, { .F., "136", OemToAnsi(STR0071) ,Ctod("26/08/2015"), Ctod("//") }) //"Ajuste na consulta padrão de comarca."
	Aadd(aLista, { .F., "137", OemToAnsi(STR0072) ,Ctod("27/08/2015"), Ctod("//") }) //"Ajuste no campo Descrição Usuário aba Relaciona Pesquisa"
	Aadd(aLista, { .F., "138", OemToAnsi(STR0073) ,Ctod("20/10/2015"), Ctod("//") }) //"Ajuste na ordem dos campos e a propriedades da NU6"
	Aadd(aLista, { .F., "139", OemToAnsi(STR0074) ,Ctod("28/10/2015"), Ctod("//") }) //"Campo filial de processo na publicação"
	Aadd(aLista, { .F., "140", OemToAnsi(STR0075) ,Ctod("13/11/2015"), Ctod("//") }) //"Propriedade do campo NSY_DENVOL"
	Aadd(aLista, { .F., "141", OemToAnsi(STR0076) ,Ctod("23/11/2015"), Ctod("//") }) //"Criação de gatilho no campo NT2_FILDES para ao alterar seu conteúdo limpar os campos"
	Aadd(aLista, { .F., "142", OemToAnsi(STR0078) ,Ctod("13/05/2016"), Ctod("//") }) //"Criação do parâmetro MV_JTIPREL(Tipo de relatório)"
	Aadd(aLista, { .F., "143", OemToAnsi(STR0079) ,Ctod("19/05/2016"), Ctod("//") }) //"Adição do campo filial da entidade externa na tabela de envolvidos"
	Aadd(aLista, { .F., "144", OemToAnsi(STR0080) ,Ctod("22/06/2016"), Ctod("//") }) //" Criação de Perguntas para rotina JURA153 - Levantamento automático"
	Aadd(aLista, { .F., "145", OemToAnsi(STR0081) ,Ctod("22/06/2016"), Ctod("//") }) //"Mudança de ferramenta de geração de relatórios fase 2"
	Aadd(aLista, { .F., "146", OemToAnsi(STR0082) ,Ctod("29/06/2016"), Ctod("//") }) //"Parametro para Exibição da caixa de dialogo dos processos encontrados em outra instância - JURA020"
	Aadd(aLista, { .F., "147", OemToAnsi(STR0083) ,Ctod("15/07/2016"), Ctod("//") }) //"Criação dos parâmetros MV_J098IDX, MV_J099IDX, MV_J100IDX e MV_J106IDX, para informar o indice de ordenação desejado"
	Aadd(aLista, { .F., "148", OemToAnsi(STR0084) ,Ctod("22/07/2016"), Ctod("//") }) //"Ajuste no tamanho do campo de usuario de encerramento do processo"
	Aadd(aLista, { .F., "149", OemToAnsi(STR0085) ,Ctod("17/08/2016"), Ctod("//") }) //"Criação de gatilho para zerar os campos NT2_VCPROV, NT2_VJPROV e NT2_VLRATU ao mudar a forma de correção"
	Aadd(aLista, { .F., "150", OemToAnsi(STR0086) ,Ctod("19/08/2016"), Ctod("//") }) //"Ajuste na condição de edição dos campos Cliente? e Fornecedor? na aba de Envolvidos"
	Aadd(aLista, { .F., "151", OemToAnsi(STR0087) ,Ctod("19/08/2016"), Ctod("//") }) //"Ajuste na validação dos campos de correção de valor para zerar valores ao serem editados"
	Aadd(aLista, { .F., "152", OemToAnsi(STR0088) ,Ctod("26/08/2016"), Ctod("//") }) //"Redefinição das validações dos campos Cliente na rotina de Processos"
	Aadd(aLista, { .F., "153", OemToAnsi(STR0089) ,Ctod("05/09/2016"), Ctod("//") }) //"Ajustes na campos, consultas e gatilhos de desdobramento de pagamento de correspondente"
	Aadd(aLista, { .F., "154", OemToAnsi(STR0090) ,Ctod("12/09/2016"), Ctod("//") }) //"Ajustes na campos, consultas e gatilhos de desdobramento de pagamento de correspondente"
	Aadd(aLista, { .F., "155", OemToAnsi(STR0091) ,Ctod("05/10/2016"), Ctod("//") }) //"Ajuste nos gatilhos de cadastro de Pesquisa"
	Aadd(aLista, { .F., "156", OemToAnsi(STR0092) ,Ctod("10/10/2016"), Ctod("//") }) //"Ajuste na ordem dos campos da NT9"
	Aadd(aLista, { .F., "157", OemToAnsi(STR0093) ,Ctod("25/10/2016"), Ctod("//") }) //"Remoção da validação da Consulta Padrão SU5JUR"
	Aadd(aLista, { .F., "158", OemToAnsi(STR0094) ,Ctod("25/10/2016"), Ctod("//") }) //"Ajuste na consulta padrão e regra dos levantamentos de Garantias"
	Aadd(aLista, { .F., "159", OemToAnsi(STR0095) ,Ctod("13/01/2017"), Ctod("//") }) //"Criação do parâmetro MV_JTPTTB (Tipo do título dos valores de tarifas bancárias e impostos)"
	Aadd(aLista, { .F., "160", OemToAnsi(STR0096) ,Ctod("17/01/2017"), Ctod("//") }) //"Ajuste no retorno da consulta padrão NT9ENT"
	Aadd(aLista, { .F., "161", OemToAnsi(STR0097) ,Ctod("14/02/2017"), Ctod("//") }) //"Ajuste nos campos NVK_CUSER e NVK_DUSER para o campo ser gatilhado e mostrado corretamente no grid"
	Aadd(aLista, { .F., "162", OemToAnsi(STR0098) ,Ctod("13/03/2017"), Ctod("//") }) //"Ajuste na descrição do parâmetro adequando o texto a funcionalidade do mesmo."
	Aadd(aLista, { .F., "163", OemToAnsi(STR0099) ,Ctod("29/03/2017"), Ctod("//") }) //"Ajuste ao limpar campo de Sigla do profissional no assunto jurídico."	
	aSort( aLista, , , { | x, y | val(x[2]) < val(y[2]) } )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadUpdJUR
Carrega as atualizações do SIGAJURI. Baseada na LoadUpdGpe.

@Param  cAtu    Id do aLista - Código do update.

@author Cristina Cintra
@since 03/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function LoadUpdJUR( cAtu )

	Default cAtu 	:= ""

	If cAtu == "76"       //"Flag de integração de garantias no Financeiro"

		//         "ARQ" , "ORD", "CAMPO"    	,"TIPO","TAM"			,"DEC", "TITULO"	     	,"TITSPA"        ,"TITENG"        	,"DESCRIC"           	      	,"DESCSPA"				             	,"DESCENG"            	       ,"PICTURE"	, "VALID"          , "USADO"		                                                                                                                                                          ,"RELACAO"	,"F3"	 ,"NIVEL","RESERV"               ,"CHECK"	,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX"        , "CBOXSPA"    ,   "CBOXENG" , "PICTVAR","WHEN","INIBRW","GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
		aAdd(aSX3, {'NT2', '61' , 'NT2_INTFIN', 'C'  , 1	       , 0   , 'Integ Financ'	, 'Integ Financ' , 'Integ Financ'  , 'Garantia integra financei' , 'Garantia integra financei' , 'Garantia integra financei'	, ''				, 'Pertence("12")' ,	X3_UOB , ''				, ''	 , 0			, Chr(254) + Chr(192)		, ''     , ''      , 'S'    , 'S'		   , 'A'    ,  'R'     , ''      ,''					 ,'1=Sim;2=Nao'	, '1=Sim;2=Nao', '1=Yes;2=No',  ''				, ''		,  ''			, ''	    , ''				, 'S'	   ,  ''	    , ''     })

	ElseIf cAtu == "77"  //"Exportação Personalizada por tipo de Assunto Jurídico"

		//         "ARQ" , "ORD", "CAMPO"    	,"TIPO","TAM"	, "DEC", "TITULO"	  ,"TITSPA"        ,"TITENG"        	,"DESCRIC"           	      	,"DESCSPA"				             	,"DESCENG"            	       ,"PICTURE"	, "VALID"                                       , "USADO"		                                                                                                                                                          ,"RELACAO"	,"F3"	 ,"NIVEL","RESERV"               ,"CHECK"	,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX" , "CBOXSPA" , "CBOXENG" , "PICTVAR","WHEN","INIBRW","GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
		aAdd(aSX3, {'NQ5', '06' , 'NQ5_CTPASJ', 'C'		,  3		,  0		, 'Cód Tipo'	 , 'Cod Tipo'			, 'Type Code'			, 'Código do tipo de assunto'	, 'Codigo del tipo de asunto'	, 'Subject Type Code'					,  ''				,  "Vazio .Or. ExistCpo('NYB',M->NQ5_CTPASJ,1)"	, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  ,  ''				, ''		, 1			,  Chr(132) + Chr(128)		,  ''			, ''				, ''			, 'N'				, 'A'			, 'R'				, ''				,  ''			 , ''  	,  ''					,  ''					,  ''				,  ''		,  ''			,  ''			,  ''				,  'S'		, ''      , ''})

		//aSiX     IND  ,ORD,"CHAVE"                  , "DESCRICAO"	,"DESCSPA"  ,"DESCENG"  ,"PROPRI","F3"		,"NICKNAME","SHOWPESQ
		aAdd(aSiX,{"NQ5","2","NQ5_FILIAL+NQ5_CTPASJ"	,"Cód Tipo"	  ,"Cod Tipo"	,"Type Code"	,"S"     ,"" 	,""          ,"S"})

		//     		 "X6_FIL"         ,"X6_VAR"     ,"X6_TIPO"  ,"X6_DESCRIC"                                   		  ,"X6_DSCSPA"                                         	,"X6_DSCENG"                                    	,"X6_DESC1"                        ,"X6_DSCSPA1"                 ,"X6_DSCENG1"            ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
		aAdd(aSX6,{xFilial("SX6")   ,"MV_JEXPPTA" ,"C"       ,"Habilita a exportação personalizada por tipo de As"	,"Habilita la exportac. personalizada por tipo de as"	,"Enable a personalized export by type of legal"	,"sunto Jurídico? 1- Sim; 2- Não." ,"unto juridico (1=Si;2=No)"	,"subject (1=Yes;2=No)"	,""        ,""          ,""          ,"1"         ,"1"         ,"1"         ,"S"        ,"S" })

	ElseIf cAtu == "78"  //"Integração Kurier"

		//         "ARQ" , "ORD", "CAMPO"     ,"TIPO","TAM", "DEC", "TITULO"	  ,"TITSPA"       ,"TITENG"       ,"DESCRIC"           	       ,"DESCSPA"				   ,"DESCENG"            	   ,"PICTURE", "VALID", "USADO","RELACAO","F3","NIVEL","RESERV"             ,"CHECK","TRIGGER","PROPRI","BROWSE","VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX" , "CBOXSPA" , "CBOXENG" , "PICTVAR","WHEN","INIBRW","GRPSXG","FOLDER" ,"PYME","CONDSQL","CHKSQL"}
		aAdd(aSX3, {'NR0', '22'	, 'NR0_CCLIEN', 'C'  , 6   ,  0	  , 'Cliente'	  , 'Cliente'	  , 'Client'	  , 'Cliente'				   , 'Cliente'				   , 'Client'				   , ''		 ,  ''	  , X3_UOB , ''		 ,  '',  1	  , Chr(158) + Chr(128)	,  ''	, ''	  , ''	   ,  'S'	,  'A'	  ,  'R'    ,  ''	  ,  ''		,  ''   ,  ''		,  ''		,  ''      ,  ''  ,  ''    ,  '' 	,  ''     , 'S'  , ''      , ''})
		aAdd(aSX3, {'NR0', '23'	, 'NR0_DCLIEN', 'C'  , 40  ,  0	  , 'Desc Cliente', 'Desc Cliente', 'Client Desc.', 'Descrição Cliente'		   , 'Descripcion Cliente'	   , 'Client Description'	   , ''		 ,  ''	  , X3_UOB , ''	     ,  '',  1	  , Chr(158) + Chr(128)	,  ''	, ''	  , ''	   ,  'S'	,  'A'	  ,  'R'	,  ''	  ,  ''		,  ''	,  ''		,  ''		,  ''	   ,  ''  ,  ''	   ,  ''	,  ''	  ,	'S'	 , ''      , ''})
		aAdd(aSX3, {'NR0', '24'	, 'NR0_PROCO' , 'C'  , 10  ,  0	  , 'Proc Origem' , 'Proc Origen' , 'Source Proc.', 'Processo Origem'		   , 'Proceso Origen'		   , 'Source Process'		   , ''		 ,  ''	  , X3_UOB , ''		 ,  '',  1	  , Chr(158) + Chr(128)	,  ''	, ''	  , ''	   ,  'S'	,  'A'	  ,  'R'	,  ''	  ,  ''		,  ''	,  ''		,  ''		,  ''	   ,  ''  ,  ''	   ,  ''	,  ''	  ,	'S'	 , ''      , ''})
		aAdd(aSX3, {'NR0', '25' , 'NR0_DADVOG', 'C'	 , 200 ,  0	  , 'Nome Advogad', 'Nombre Abog.', 'Lawyer Name' , 'Nome Advogado'			   , 'Nombre Abogado'		   , 'Lawyer Name'			   , ''		 ,  ''	  , X3_UOB , ''		 ,  '',  1	  , Chr(158) + Chr(128)	,  ''	, ''	  , ''	   ,  'S'	,  'A'	  ,  'R'	,  ''	  ,  ''		,  ''	,  ''		,  ''		,  ''	   ,  ''  ,  ''	   ,  ''	,  ''	  ,	'S'	 , ''      , ''})
		aAdd(aSX3, {'NR0', '26'	, 'NR0_NOMEPC', 'C'	 , 100 ,  0	  , 'Nome Parte C', 'Nombre Parte', 'Opp Prty Nm' , 'Nome Parte Contrária'	   , 'Nombre Parte Contraria'  , 'Opposite Party Name'	   , ''		 ,  ''	  ,	X3_UOB , ''		 ,  '',  1	  , Chr(158) + Chr(128)	,  ''	, ''	  , ''	   ,  'S'	,  'A'	  ,  'R'	,  ''	  ,  ''		,  ''	,  ''		,  ''		,  ''	   ,  ''  ,  ''	   ,  ''	,  ''	  ,	'S'	 , ''      , ''})
		aAdd(aSX3, {'NR0', '27'	, 'NR0_DADVPC', 'C'	 , 200 ,  0	  , 'Advogado Con', 'Abogado Con' , 'Opp.Prty Lwr', 'Advogado Parte Contrária' , 'Abogado Parte Contraria' , 'Opposite Party Lawyer'   , ''		 ,  ''	  ,	X3_UOB , ''		 ,  '',  1	  , Chr(158) + Chr(128)	,  ''	, ''	  , ''	   ,  'S'	,  'A'	  ,  'R'	,  ''	  ,  ''		,  ''	,  ''		,  ''		,  ''	   ,  ''  ,  ''	   ,  ''	,  ''	  ,	'S'	 , ''      , ''})
		aAdd(aSX3, {'NR0', '28'	, 'NR0_NOMEPI', 'C'	 , 100 ,  0	  , 'Parte Intere', 'Parte Inter.', 'Int. Party'  , 'Parte Interessada'		   , 'Parte Interesada'		   , 'Interested Party'		   , ''		 ,  ''	  , X3_UOB , ''		 ,  '',  1	  , Chr(158) + Chr(128)	,  ''	, ''	  , ''	   ,  'S'	,  'A'	  ,  'R'	,  ''	  ,  ''		,  ''	,  ''		,  ''		,  ''	   ,  ''  ,  ''	   ,  ''	,  ''	  , 'S'	 , ''      , ''})
		aAdd(aSX3, {'NR0', '29'	, 'NR0_FONTE' , 'C'	 , 40  ,  0	  , 'Fonte'		  , 'Fuente'	  , 'Source'	  , 'Fonte dos dados'		   , 'Fuente de los datos'	   , 'Data Source'			   , ''		 ,  ''	  , X3_UOB , ''		 ,  '',  1	  , Chr(158) + Chr(128)	,  ''	, ''	  , ''	   ,  'S'	,  'A'	  ,  'R'	,  ''	  ,  ''		,  ''	,  ''		,  ''		,  ''	   ,  ''  ,  ''	   ,  ''	,  ''	  , 'S'	 , ''      , ''})
		aAdd(aSX3, {'NR0', '30'	, 'NR0_DTCHEG', 'D'	 , 8   ,  0	  , 'Data Chegada', 'Fch. Llegada', 'Arrival Dt'  , 'Data Chegada'			   , 'Fecha Llegada'		   , 'Arrival Date'			   ,  ''	 ,  ''	  , X3_UOB , ''		 ,  '',  1	  , Chr(158) + Chr(128)	,  ''	, ''	  , ''	   ,  'S'	,  'A'	  ,  'R'	,  ''	  ,  ''		,  ''	,  ''		,  ''		,  ''	   ,  ''  ,  ''	   ,  ''	,  ''	  , 'S'	 , ''      , ''})
		aAdd(aSX3, {'NR0', '31'	, 'NR0_CAJURP', 'C'	 , 250 ,  0	  , 'Cajur Provav', 'Cod.As. Jur.', 'Prov. LSCode', 'Cód Assunto Jurídico Prov', 'Cod Asunto Juridico Prob', 'Prov. Legal Subject Code',  ''	 ,  ''	  , X3_UOB , ''		 ,  '',  1	  , Chr(158) + Chr(128)	,  ''	, ''	  , ''	   ,  'S'	,  'A'	  ,  'R'	,  ''	  ,  ''		,  ''	,  ''		,  ''		,  ''	   ,  ''  ,  ''	   ,  ''	,  ''	  , 'S'	 , ''      , ''})
		aAdd(aSX3, {'NR0', '32'	, 'NR0_SIGLA' , 'C'	 , 20  ,  0	  , 'Sigla Advoga', 'Sigla Abogad', 'Lawyer Acr.' , 'Sigla do Advogado'		   , 'Sigla del Abogado'	   , 'Lawyer Acronym'		   ,  ''	 ,  ''	  , X3_UOB , ''		 ,  '',  1	  , Chr(158) + Chr(128)	,  ''	, ''	  , ''	   ,  'S'	,  'A'	  ,  'R'	,  ''	  ,  ''		,  ''	,  ''		,  ''		,  ''	   ,  ''  ,  ''	   ,  ''	,  ''	  , 'S'	 , ''      , ''})

		//    	   "X6_FIL"         ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                   	  ,"X6_DSCSPA"                                         	,"X6_DSCENG"                                    	,"X6_DESC1"                                           ,"X6_DSCSPA1"                                          ,"X6_DSCENG1"                                      ,"X6_DESC2"                              ,"X6_DSCSPA2"                                       ,"X6_DSCENG2"                                           ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
		aAdd(aSX6,{xFilial("SX6")   ,"MV_JINSTST" ,"C"       ,"A publicação importada para o Cadastro de Andament","Indica si la publicacion importada p/ registro de"	,"Indicates whether the publication imported to"	,"o como Sentença, terá o campo Instância preenchido" ,"ejecucion como sentencia tendra campo de instancia"	,"course register as a sentence has instance field"	,"com a Instância atual? 1-Sim; 2-Não."  ,"rellenado con la instancia actual (1=Si;2=No)"    ,"filled out with the current instance (1=Yes;2=No)"    ,"2"         ,"2"         ,"2"         ,"S"        ,"S" })
		aAdd(aSX6,{xFilial("SX6")   ,'MV_JKPASS'  ,'C'		 ,'Defina a senha para conexão com o Webservice da Ku','Defina la contrasena para conexion al webservice'	,'Password to connect Kurier web'					,'rier.'											  ,'de Kurier.' 										,'service.'											,''										 ,''												 ,''													 ,''		  ,''		   ,''			, 'S'		,'S' })
		aAdd(aSX6,{xFilial("SX6")   ,'MV_JKURL'	  ,'C'		 ,'Defina a URL do Webservice da Kurier para efetuar' ,'Defina Url de webservice de Kurier para realizar'	, 'Url of Kurier web service for'					,'a conexão.'										  ,'la conexion.'										,'connection.'					                    ,''										 ,''												 ,''													 ,''		  ,''		   ,''			, 'S'		,'S' })
		aAdd(aSX6,{xFilial("SX6")   ,'MV_JKUSER'  ,'C'		 ,'Defina o usuário na conexão com o Webservice da Ku','Defina el usuario en la conexion con Webservice  d' ,'User to connect Kurier web'						,'rier.'											  ,'e Kurier.'											,'service.'				          					,''										 ,''												 ,''													 ,''		  ,''		   ,''			, 'S'		,'S' })
		aAdd(aSX6,{xFilial("SX6")   ,'MV_JTPIMP'  ,'C'		 ,'Informe o tipo utilizado na importação de arquivos','Tipo de importac. de archivos (1=XML, 2=KURIER,'	, 'Type of file import (1=XML, 2=KURIER,'			,': 1 - XML; 2 - Kurier; 3 - Ambos.'				  ,'3=AMBOS)'											,'3=BOTH)'											,''										 ,''												 ,''													 ,'3'		  ,'3'		   ,'3'			, 'S'		,'S' })

		//          {"XB_ALIAS"	,XB_TIPO,XB_SEQ	,XB_COLUNA	, XB_DESCRI"			 ,   "XB_DESCSPA"         ,			"XB_DESCENG"    , "XB_CONTEM"   }
		aAdd( aSXB, {'NQZ'		, '1'	, '01'	, 'DB'		, 'Publicações Import'	 , 	'Publicaciones Import','Import Publication'		, 'NQZ'			})
		aAdd( aSXB, {'NQZ'		, '2'	, '01'	, '01'		, 'Cód. Imp'			 , 'Cod. Imp'			  ,'Imp. Code'				, ''			})
		aAdd( aSXB, {'NQZ'		, '2'	, '02'	, '02'		, 'Tipo Arq. + Nome Arq' , 'Tipo Arc. + Nomb.Arc' ,'Arq. Type+Arq. Name'	, ''			})
		aAdd( aSXB, {'NQZ'		, '4'	, '01'	, '01'		, 'Cód. Imp'			 , 'Cod. Imp'			  ,'Imp. Code'				, 'NQZ_COD'	    })
		aAdd( aSXB, {'NQZ'		, '4'	, '01'	, '02'		, 'Nome Arq.'			 , 'Nombre Arc.'		  ,'Arq. Name'				, 'NQZ_NOMARQ'  })
		aAdd( aSXB, {'NQZ'		, '4'	, '01'	, '03'		, 'Tipo Arq.'			 , 'Tipo Arc.'			  ,'Arq. Type'				, 'NQZ_TIPARQ'  })
		aAdd( aSXB, {'NQZ'		, '4'	, '02'	, '04'		, 'Cód. Imp'			 , 'Cod. Imp'			  ,'Imp. Code'				, 'NQZ_COD'		})
		aAdd( aSXB, {'NQZ'		, '4'	, '02'	, '05'		, 'Nome Arq.'			 , 'Nombre Arc.'		  ,'Arq. Name'				, 'NQZ_NOMARQ'  })
		aAdd( aSXB, {'NQZ'		, '4'	, '02'	, '06'		, 'Tipo Arq.'			 , 'Tipo Arc.'			  ,'Arq. Type'				, 'NQZ_TIPARQ'  })
		aAdd( aSXB, {'NQZ'		, '5'	, '01'	, ''		, ''					 , ''					  , ''						, 'NQZ->NQZ_COD'})

		//			 X1_GRUPO    ,X1_ORDEM	;X1_PERGUNT				;X1_PERSPA					;X1_PERENG		  ;X1_VARIAVL;X1_TIPO;X1_TAMANHO;X1_DECIMAL ,X1_PRESEL 	, X1_GSC,X1_VALID	, X1_VAR01 	 , X1_DEF01	, X1_DEFSPA1, X1_DEFENG1, X1_CNT01 	, X1_VAR02	, X1_DEF02 		, "X1_DEFSPA2" 	, X1_DEFENG2, X1_CNT02 	,X1_VAR03, X1_DEF03 , X1_DEFSPA3	, X1_DEFENG3,X1_CNT03,X1_VAR04,X1_DEF04,X1_DEFSPA4,X1_DEFENG4,X1_CNT04,X1_VAR05,X1_DEF05, X1_DEFSPA5, X1_DEFENG5,X1_CNT05,X1_F3 ,X1_PYME,X1_GRPSXG, "X1_HELP" , X1_PICTURE
		aAdd( aSX1, {'JURA020A'  , '1'		,'Tipo de Importação ?'	,'¿Tipo de Importacion ?'	,'Import Type ?'  ,	'MV_CH1' , 	'N'	 ,  1		, 0			, 2			, 'C'	, ''		, ''		 , 	'1=XML'	, 	'1=XML'	, 	'1=XML'	, 	''		, 	''	    , '2=Kurier'	, '2=Kurier'	, '2=Kurier', ''		, ''	 ,	''		, ''			, ''		, 	''	 , ''	  , ''	   ,  ''	  ,	''		 , 	''	  ,  ''		, ''	, 	''		, 	''		, 	''	 , 	''	, 	''	,	''	  , ''		  , ''  		} )
		aAdd( aSX1, {'JURA020KUR', '1'		,'Data Inicial ?'		,'¿Fecha Inicial ?'			,'Start Date ?'	  , 'MV_CH1' ,  'D'	 ,  8		, 0			, 0			, 'G'	, ''		, ''		 , 	''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 , 	''		, ''			, ''		, 	''	 , ''	  , ''	   ,  ''	  , ''		 , 	''	  ,  ''		, ''	, 	''		, 	''		, 	''	 , 	''	, 	''	, 	''	  , ''		  , ''			} )
		aAdd( aSX1, {'JURA020KUR', '2'		,'Data Final ?'			,'¿Fecha Final ?'			,'End Date ?'	  , 'MV_CH2' ,	'D'	 , 	8		, 0			, 0			, 'G'	, ''		, ''		 ,  ''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 , 	''		, ''			, ''		, 	''	 , ''	  , ''	   ,  ''	  , ''	     ,  ''	  ,  ''		, ''	, 	''		, 	''		, 	''	 , 	''	, 	''	, 	''	  , ''		  , ''			} )
		aAdd( aSX1, {'JURA020KUR', '3'		,'Palavra-Chave ?'		,'¿Palabra Clave ?'			,'Key Word ?'	  , 'MV_CH3' , 	'C'	 , 	6		, 0			, 0			, 'G'	, ''		, ''		 , 	''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 ,  ''		, ''			, ''		, 	''	 , ''	  , ''	   ,  ''	  , ''		 , 	''	  ,  ''		, ''	, 	''		, 	''		, 	''	 ,'NS8' ,   ''	, 	''	  , ''		  , ''			} )
		aAdd( aSX1, {'JURA020KUR', '4'		,'Cliente ?'			,'¿Cliente ?'				,'Customer ?'	  , 'MV_CH4' , 	'C'	 , 	6		, 0			, 0			, 'G'	, ''		, ''		 , 	''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 , 	''		, ''		    , ''		, 	''	 , ''	  , ''	   ,  ''	  , ''		 , 	''	  ,  ''		, ''	, 	''		, 	''		, 	''	 ,'SA1' , 	''	, 	''	  , ''		  , ''			} )
		aAdd( aSX1, {'JURA020KUR', '5'		,'Loja ?'				,'¿Tienda ?'				,'Store ?'		  , 'MV_CH5' , 	'C'	 , 	2		, 0			, 0			, 'G'	, ''		, ''		 , 	''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 , 	''		, ''			, ''		, 	''	 , ''	  , ''	   ,  ''	  , ''		 , 	''	  ,  ''		, ''	, 	''		, 	''		, 	''	 ,'' 	, 	''	, 	''	  , ''		  , ''			} )
		aAdd( aSX1, {'JURA020KUR', '6'		,'Área ?'				,'¿Area ?'					,'Area ?'		  , 'MV_CH6' , 	'C'	 ,  5		, 0			, 0			, 'G'	, ''		, ''		 , 	''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 ,  ''		, ''			, ''		, 	''	 , ''	  , ''	   ,  ''	  , ''		 , 	''	  ,  ''		, ''	, 	''		, 	''		, 	''	 ,'NRB' , 	''	, 	''	  , ''		  , ''			} )
		aAdd( aSX1, {'JURA020XML', '1'		,'Palavra-Chave ?'		,'¿Palabra Clave ?'			,'Key Word ?'	  , 'MV_CH1' , 	'C'	 , 	6		, 0			, 0			, 'G'	, ''		, ''		 , 	''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 , 	''		, ''			, ''		, 	''	 , ''	  , ''	   ,  ''	  , ''		 , 	''	  ,  ''		, ''	,	''		, 	''		, 	''	 ,'NS8' , 	''	, 	''	  , ''		  , ''			} )
		aAdd( aSX1, {'JURA020XML', '2'		,'Nome do Documento ?'	,'¿Nombre del Documento ?'	,'Document Name ?', 'MV_CH2' , 	'C'	 , 	4		, 0			, 0			, 'G'	, ''		, ''		 , 	''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 , 	''		, ''			, ''		, 	''	 , ''	  , ''	   ,  ''	  , ''		 , 	''	  ,  ''		, ''	, 	''		, 	''		, 	''	 ,'NQZ' ,   ''	, 	''	  ,	''		  , ''			} )

	ElseIf cAtu == "79"  //"Aceleradores e Gerador de Petição"

		//aSXI	    CHAVE	,PATH	 ,ARQUIVO, NOME							                	,NOMESPA							             ,NOMEENG						              ,ROTINA	 ,MODO	,DELET	,TTS	,UNICO							                   ,PYME	,MODOUN	,MODOEMP
		aAdd(aSX2,	{"NYM"	,""	   ,""	    ,"Textos"	                         ,"Textos"		                    ,"Texts"			                    ,""		   ,"C"	,0		  ,""		,"NYM_FILIAL+NYM_NOME"	              ,"S"	,"C"	    ,"C"	})
		aAdd(aSX2,	{"NYN"	,""	   ,""	    ,"Variáveis"	                     ,"Variables"		                  ,"Variable"			                  ,""		   ,"C"	,0		  ,""		,"NYN_FILIAL+NYN_NOME"              	,"S"	,"C"	    ,"C"	})
		aAdd(aSX2,	{"NYO"	,""	   ,""	    ,"Configuração X Variáveis X Txt"	,"ConfiguracionXVariablesX Txt"	,"Configuration x Variable x Txt"	 ,""		   ,"C"	,0		  ,""		,"NYO_FILIAL+NYO_CODCON+NYO_NOMVAR"	,"S"	,"C"	    ,"C"	})

		//         "ARQ" , "ORD", "CAMPO"    	,"TIPO","TAM"	, "DEC", "TITULO"	       ,"TITSPA"        ,"TITENG"        	,"DESCRIC"           	      	,"DESCSPA"				             	,"DESCENG"            	       ,"PICTURE"	       , "VALID"                                                    , "USADO"	,"RELACAO"	                                                                                                                                                                                                             ,"F3"	    ,"NIVEL","RESERV"            ,"CHECK"	,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER" ,"CBOX"                , "CBOXSPA"            , "CBOXENG"          , "PICTVAR","WHEN"   ,"INIBRW"                                                                    ,"GRPSXG"   ,"FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
		aAdd(aSX3, {'NQR', '04'	, 'NQR_EXTENS', 'C'		,  1		,  0		, 'Extensão'				, 'Extension'			, 'Extension'			, 'Extensão do arquivo'				, 'Extension del archivo'			, 'File Extension'							,  ''			       	, 'Pertence("12")'		                                        , X3_UOB		, ''				                                                                                                                                                                                                             , ''		    ,  1		, Chr(135) + Chr(128) , ''			,  ''				,  ''			,  'S'			,  'A'		,  'R'			 ,  ''				,  ''	  		,  '1=RPT;2=DOT'       , '1=RPT;2=DOT'	       ,  '1=RPT;2=DOT'	    ,  ''				,  ''		   ,  ''			                                                                     ,  ''				,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NT9', '47'	, 'NT9_ENDECL', 'C'		,  80		,  0		, 'End Cliente'		, 'Dir Cliente'		, 'Cust. Addr.'		, 'Endereço do Cliente'				, 'Direccion del Cliente'			, 'Customer Address'						,  ''				       ,  ''										                                        , X3_UOB 	, "IF(!INCLUI,POSICIONE('SA1',1,XFILIAL('SA1')+NT9->NT9_CEMPCL+NT9->NT9_LOJACL,'A1_END'),'')"                                                                                                                           , ''		    ,  1		, Chr(158) + Chr(192) , ''			,  ''				,  ''			,  'S'			,  'A'		,  'R'			 ,  ''				,  ''		  	,  ''								      ,  ''							      ,  ''								  ,  ''				,  ''		   , "Posicione('SA1',1,xFilial('SA1')+NT9->NT9_CEMPCL+NT9->NT9_LOJACL,'A1_END')",  ''				,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NT9', '48'	, 'NT9_BAIRRO', 'C'		,  30		,  0		, 'Bairro'					, 'Barrio'					, 'District'				, 'Bairro'												, 'Barrio'                    , 'District'										,  ''				       ,  ''										                                        , X3_UOB		, ''																	                                                                                                                                                                                       , ''		    ,  1		, Chr(134) + Chr(128) , ''			,  ''				,  ''			,  'N'			,  'A'		,  'R'				,  ''				,  ''			  ,  ''							      ,  ''					  	      ,  ''								  ,  ''				,  ''	    	,  ''																	                                             ,  ''				,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NT9', '49'	, 'NT9_ESTADO', 'C'		,  2		,  0		, 'UF'							, 'Est/Prov/Reg'	, 'State'					, 'UF'														, 'Est/Prov/Reg'								, 'State'												,  ''				       ,  'Vazio() .OR. ExistCpo("SX5","12"+M->NT9_ESTADO)'	         , X3_UOB  , ''																	                                                                                                                                                                                       , '12'   	,  1		, Chr(134) + Chr(128) , ''			,  ''				,  ''			,  'N'			,  'A'		,  'R'				,  ''				,  ''			  ,  ''							      ,  ''						        ,  ''								  ,  ''				,  ''	    	,  ''											                                              						,  ''				,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NT9', '50'	, 'NT9_CMUNIC', 'C'		,  5		,  0		, 'Cód. Munic.'		, 'Cod. Munic.'		, 'City Code'			, 'Código do Município'				, 'Codigo del Municipio'				, 'City Code'										,  ''			        	,  'Vazio() .OR. ExistCpo("CC2",M->NT9_ESTADO+M->NT9_CMUNIC)'	, X3_UOB 	, ''																	                                                                                                                                                                                       ,'CC2NT9'	,  1		, Chr(134) + Chr(128)	, ''		,  'S'			,  ''			,  'N'			,  'A'		,  'R'				,  ''				,  ''				,  ''								      ,  ''						        ,  ''								  ,  ''				,  ''		   ,  ''															                                               		,  ''				,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NT9', '51'	, 'NT9_DMUNIC', 'C'		,  60		,  0		, 'Desc. Munic.'	, 'Desc. Munic.'	, 'City Desc'			, 'Descrição do Município'			, 'Descripcion del Município'	, 'City Description'						,  ''		       		,  ''																	                            , X3_UOB 	, 'IF(!INCLUI, POSICIONE( ' + DUPLAS  + 'CC2' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'CC2' + DUPLAS  + ') + NT9->NT9_ESTADO + NT9->NT9_CMUNIC, ' + DUPLAS  + 'CC2_MUN' + DUPLAS  + '), ' + SIMPLES + '' + SIMPLES + ')',  ''			,  1		, Chr(134) + Chr(128)	, ''		,  ''				,  ''			,  'N'			,  'V'		,  'V'				,  ''				,  ''				,  ''								      ,  ''							      ,  ''								  ,  ''				,  ''		   ,  ''															                                              		,  ''				,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NT9', '52'	, 'NT9_CEP'		, 'C'		,  8		,  0		, 'CEP'						, 'CP'							, 'Postal Code'		, 'CEP'													, 'CP'														, 'Postal Code'									, '@R 99999-999'	,  ''														                             			, X3_UOB 	,  ''																	                                                                                                                                                                                       ,  ''			,  1		, Chr(134) + Chr(128)	, ''		,  ''				,  ''			,  'N'			,  'A'		,  'R'				,  ''				,  ''				,  ''								      ,  ''							      ,  ''								  ,  ''				,  ''		   ,  ''												                                              					,  ''				,  ''			,  'S'		,  ''				,  ''    })
		aAdd(aSX3, {'NT9', '77'	, 'NT9_OAB'		, 'C'		,  15		,  0		, 'Núm. da OAB'		, 'Num. de OAB'		, 'OAB Numb.'			, 'Núm. do registro na OAB'		, 'Num. del registro en OAB'	, 'OAB Register Number'				, ''								,  ''														                             			, X3_UOB   , ''                                                                                                                                                                                                                    , ''			,  1		, Chr(134) + Chr(128)	, ''		,  ''				,  ''			,  'N'			,  'A'		,  'R'				,  ''				,  ''				,  ''								      ,  ''							      ,  ''								  ,  ''				,  ''		   ,  ''																	                                             ,  ''				,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NYM', '01' , 'NYM_FILIAL', 'C'		,  2		,  0		, 'Filial'					, 'Sucursal'				, 'Branch'					, 'Filial do Sistema'					, 'Suc. del sistema'						, 'System Branch'								,  ''								,  ''												                            					, X3_nU    , ''		                        														                                                                                                                                                                 	, ''			,  1		, Chr(128) + Chr(128)	, ''		,  ''				,  ''			,  'N'			,  'A'		,  'R'				,  ''				,  ''				,  ''								      ,  ''							      ,  ''								  ,  ''				,  ''	     	,  ''																                                              	, '033'		,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NYM', '02'	, 'NYM_NOME'		, 'C'		,  20		,  0		, 'Nome'						, 'Nombre'					, 'Name'						, 'Descritivo do texto'				, 'Descriptivo del texto'			, 'Text Description'						,  ''								,  ''															                             		, X3_UOB   , ''							                                                                                                                                                                                        										, ''			,  1		, Chr(135) + Chr(128)	, ''		,  ''				,  ''			,  'S'			,  'A'		,  'R'				,  ''				,  ''				,  ''								      ,  ''							      ,  ''								  ,  ''				, 'INCLUI' , ''															                                              		,  ''				,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NYM', '03'	, 'NYM_DESC'		, 'C'		,  50		,  0		, 'Descrição'			, 'Descripcion'		, 'Description'		, 'Descrição do texto'					, 'Descripcion del texto'			, 'Text Description'						,  ''								,  ''													                            				, X3_UOB   , ''                                                      																	                                                                                                                                 ,  ''			,  1		, Chr(135) + Chr(128)	, ''		,  ''				,  ''			,  'S'			,  'A'		,  'R'				,  ''				,  ''				,  ''								      ,  ''							      ,  ''								  ,  ''				,  ''				,  ''															                                              		,  ''				,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NYM', '04'	, 'NYM_TEXTO'	, 'M'		,  10		,  0		, 'Texto'					, 'Texto'					, 'Text'						, 'Texto da petição'						, 'Texto de la peticion'				, 'Petition Text'								,  ''								,  ''														                            			, X3_UOB   , ''		                                                            															                                                                                                                            ,  ''			,  1		, Chr(135) + Chr(128)	, ''		,  ''				,  ''			,  'S'			,  'A'		,  'R'				,  ''				,  ''				,  ''								      ,  ''							      ,  ''								  ,  ''				,  ''				,  ''													                                              				,  ''				,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NYN', '01'	, 'NYN_FILIAL', 'C'		,  2		,  0		, 'Filial'					, 'Sucursal'				, 'Branch'					, 'Filial do Sistema'					, 'Suc. del sistema'						, 'System Branch'								,  ''								,  ''														                             			, X3_nU   , ''															                                                                                                                                                                                        		,  ''			,  1		, Chr(128) + Chr(128)	, ''		,  ''				,  ''			,  'N'			,  'A'		,  'R'				,  ''				,  ''				,  ''								      ,  ''							      ,  ''								  ,  ''				,  ''				,  ''																	                                             , '033'			,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NYN', '02'	, 'NYN_NOME'		, 'C'		,  20		,  0		, 'Nome Var'				, 'Nombre Var'		, 'Var Name'				, 'Nome da variável'						, 'Nombre de la variable'			, 'Variable Name'								,  ''								,  'J167VldNom()'														                     , X3_UOB   , ''                                                                                                                                                                                                                     ,  ''		,  1		, Chr(135) + Chr(128)	, ''		,  ''				,  ''			,  'S'			,  'A'		,  'R'				,  ''				,  ''				,  ''								      ,  ''							      ,  ''								  ,  ''				, 'INCLUI'	,  ''																	                                             ,  ''				,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NYN', '03'	, 'NYN_DESC'		, 'C'		,  50		,  0		, 'Descrição'			, 'Descripcion'		, 'Description'		, 'Descrição da Variável'			, 'Descripcion de Variable'		, 'Variable Description'				,  ''								,  ''																	                            , X3_UOB   , ''	                                                                                                                                                                                                                    ,  ''		,  1		, Chr(135) + Chr(128)	,  ''		,  ''				,  ''			,  'S'			,  'A'		,  'R'				,  ''				,  ''				,  ''								      ,  ''							      ,  ''								  ,  ''				,  ''				,  ''																                                              	,  ''				,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NYN', '04'	, 'NYN_FORM'		, 'C'		,  200	,  0		, 'Fórmula Var'		, 'Formula Var'		, 'Var Formula'		, 'Fórmula da variável'				, 'Formula de la variable'			, 'Variable Formula'						,  ''								,  ''																	                            , X3_UOB   , ''																	                                                                                                                                                                                        ,  ''		,  1		, Chr(135) + Chr(128)	,  ''		,  ''				,  ''			,  'S'			,  'A'		,  'R'				,  ''				,  ''				,  ''								      ,  ''							      ,  ''								  ,  ''				,  ''				,  ''																	                                             ,   ''			,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NYN', '05'	, 'NYN_OBS'		, 'M'		,  10		,  0		, 'Observações'		, 'Observacione'	, 'Notes'					, 'Observações sobre fórmula'	, 'Observac. sobre formula'		, 'Formula Notes'								,  ''								,  ''																	                            , X3_UOB   , ''																                                                                                                                                                                                        	,  ''			,  1		, Chr(134) + Chr(128)	,  ''		,  ''				,  ''			,  'N'			,  'A'		,  'R'				,  ''				,  ''				,  ''								      ,  ''							      ,  ''								  ,  ''				,  ''				,  ''																                                              	,  ''				,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NYO', '01'	, 'NYO_FILIAL', 'C'		,  2	  ,  0		, 'Filial'					, 'Sucursal'				, 'Branch'					, 'Filial do Sistema'					, 'Suc. del sistema'						, 'System Branch'								,  ''								,  ''																	                            , X3_nU   , ''																	                                                                                                                                                                                        ,  ''		,  1		, Chr(128) + Chr(128)	,  ''		,  ''				,  ''			,  'N'			,  'A'		,  'R'				,  ''				,  ''				,  ''								      ,  ''							      ,  ''								  ,  ''				,  ''				,  ''																                                              	,  '033'      , ''	,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NYO', '02'	, 'NYO_CODCON', 'C'		,  3		,  0		, 'Cód. Config.'	, 'Cod. Config.'	, 'Config. Code'	, 'Código da Configuração'			, 'Codigo de Configuracion'		, 'Configuration Code'					,  ''								,  ''																                            	, X3_UOB   , ''                                                                                                                                                                                                                     ,  'NYM'		,  1		, Chr(134) + Chr(128)	,  ''		,  ''				,  ''			,  'N'			,  'A'		,  'R'				,  ''				,  ''				,  ''								      ,  ''							      ,  ''								  ,  ''				,  ''				,  ''																                                              	,  ''				,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NYO', '03'	, 'NYO_NOMVAR', 'C'		,  20		,  0		, 'Variável'				, 'Variable'				, 'Variable'				, 'Variável'											, 'Variable'											, 'Variable'			              ,  ''								,  ''															                             		, X3_UOB   , ''																	                                                                                                                                                                                        ,  ''		,  1   , Chr(134) + Chr(128)	,  ''		,  ''				, 	''		,  'N'			,  'A'		,  'R'				,  ''				,  ''				,  ''								      ,  ''							      ,  ''								  ,  ''				,  ''				,  ''															                                              		,  ''				,  ''			,  'S'		,  ''				,  ''			})
		aAdd(aSX3, {'NYO', '04'	, 'NYO_FLAG'		, 'C'		,  1		,  0		, 'Flag de Tipo'	, 'Flag de Tipo'	, 'Type Flag'			, 'Flag de Tipo'								, 'Flag de Tipo'								, 'Type Flag'										,  ''								,  'Pertence("12")'														                   , X3_UOB   , ''																	                                                                                                                                                                                        ,  ''		,  1		, Chr(134) + Chr(128)	,  ''		,  ''				,  ''			,  'N'			,  'A'		,  'R'				,  ''				,  ''				,  '1=Variável;2=Texto',  '1=Variable;2=Texto', '1=Variable;2=Text',	 ''					,  ''				,  ''																	                                             ,  ''				,  ''			,  'S'		,  ''				,  ''			})

		//aSiX     IND  ,ORD,"CHAVE"                             , "DESCRICAO"	               ,"DESCSPA"                ,"DESCENG"                ,"PROPRI","F3"		,"NICKNAME","SHOWPESQ
		aAdd(aSiX,{"NYM","1","NYM_FILIAL+NYM_NOME"	             ,"Nome"	                    ,"Nombre"	                ,"Name"	                 ,"S"     ,"" 	   ,""          ,"S"})
		aAdd(aSiX,{"NYN","1","NYN_FILIAL+NYN_NOME"	             ,"Nome Var"	                ,"Nombre Var"             ,"Var Name"               ,"S"     ,"" 	   ,""          ,"S"})
		aAdd(aSiX,{"NYO","1","NYO_FILIAL+NYO_CODCON+NYO_NOMVAR"	 ,"Cód. Config. + Variável"	,"Cod. Config. + Variable","Config. Code + Variable" ,"S"     ,"" 	   ,""          ,"S"})

		//         {"X7_CAMPO"  ,"X7_SEQUENC"," X7_REGRA"          ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK" ,"X7_ALIAS"	,"X7_ORDEM","X7_CHAVE",	"X7_CONDIC","X7_PROPRI"}

		aAdd(aSX7, {"NQY_CRPT"  , "001"      , 'NQR->NQR_NOMRPT'   ,"NQY_DRPT"  , "P"	    , "S"      , "NQR"      ,   1      ,  "xFilial('NQR')+M->NQY_CRPT"                  , ""                      ,"S"  })
		aAdd(aSX7, {'NT9_CMUNIC', '001'			 , 'CC2->CC2_MUN'				,'NT9_DMUNIC', 'P'			 , 'S'				, 'CC2'			,   1				,   "xFilial('CC2')+M->NT9_ESTADO+M->NT9_CMUNIC"	 , ''				             		, 'S'})
		aAdd(aSX7, {'NT9_CMUNIC', '002'			 , '""'									,'NT9_DMUNIC', 'P'			 , 'N'				,  ''					,   0				,   ''																		             , 'EMPTY(M->NT9_CMUNIC)'	, 'S'})

		//         {"XB_ALIAS"	,XB_TIPO,XB_SEQ	,XB_COLUNA	, XB_DESCRI"				      ,   "XB_DESCSPA"         ,			"XB_DESCENG"      ,	"XB_CONTEM"}
		aAdd(aSXB, {'CC2NT9'  , '1'	   , '01'  , 'DB'    ,	'Municipios Envolvido',	'Municipios involucra', 'City Involved'       ,	'CC2'                           } )
		aAdd(aSXB, {'CC2NT9'  , '2'	   , '01'  , '02'    ,	'Município'           ,	'Municipio'           , 'City'                ,	''                              } )
		aAdd(aSXB, {'CC2NT9'  , '2'	   , '02'  , '03'    ,	'Estado + Município'  ,	'Est/Prov/Reg + Munic', 'State + City'        ,	''                              } )
		aAdd(aSXB, {'CC2NT9'  , '4'	   , '01'  , '01'    ,	'Município'           ,	'Municipio'           , 'City'                ,	'CC2_MUN'                       } )
		aAdd(aSXB, {'CC2NT9'  , '4'	   , '01'  , '02'    ,	'Código IBGE'         ,	'Codigo IBGE'         , 'IBGE Code'           ,	'CC2_CODMUN'                    } )
		aAdd(aSXB, {'CC2NT9'  , '4'	   , '01'  , '03'    ,	'Estado'              ,	'Est/Prov/Reg'        , 'State'               ,	'CC2_EST'                       } )
		aAdd(aSXB, {'CC2NT9'  , '4'	   , '02'  , '04'    ,	'Município'           ,	'Municipio'           , 'City'                ,	'CC2_MUN'                       } )
		aAdd(aSXB, {'CC2NT9'  , '4'	   , '02'  , '05'    ,	'Código IBGE'         ,	'Codigo IBGE'         , 'IBGE Code'           ,	'CC2_CODMUN'                    } )
		aAdd(aSXB, {'CC2NT9'  , '4'	   , '02'  , '06'    ,	'Estado'              ,	'Est/Prov/Reg'        , 'State'               ,	'CC2_EST'                       } )
		aAdd(aSXB, {'CC2NT9'  , '5'	   , '01'  , ''      ,	''                    ,	''                    , ''                    ,	'CC2->CC2_CODMUN'               } )
		aAdd(aSXB, {'CC2NT9'  , '6'	   , '01'  , ''      ,	''                    ,	''                    , ''                    ,	'CC2->CC2_EST == M->NT9_ESTADO' } )
		aAdd(aSXB, {'NQR'     , '1'	   , '01'  , 'DB'    ,	'Código Relatório'    ,	'Codigo informe'      , 'Report Code'         ,	'NQR'                           } )
		aAdd(aSXB, {'NQR'     , '2'	   , '01'  , '01'    ,	'Código'              ,	'Codigo'              , 'Code'                ,	''                              } )
		aAdd(aSXB, {'NQR'     , '2'	   , '02'  , '02'    ,	'Descrição'           ,	'Descripcion'         , 'Description'         ,	''                              } )
		aAdd(aSXB, {'NQR'     , '3'	   , '01'  , '01'    ,	'Cadastra Novo'       ,	'Incluye Nuevo'       , 'Add New'             ,	'01'                            } )
		aAdd(aSXB, {'NQR'     , '4'	   , '01'  , '01'    ,	'Código'              ,	'Codigo'              , 'Code'                ,	'NQR_COD'                       } )
		aAdd(aSXB, {'NQR'     , '4'	   , '01'  , '02'    ,	'Descrição'           ,	'Descripcion'         , 'Description'         ,	'NQR_NOMRPT'                    } )
		aAdd(aSXB, {'NQR'     , '4'	   , '02'  , '03'    ,	'Código'              ,	'Codigo'              , 'Code'                ,	'NQR_COD'                       } )
		aAdd(aSXB, {'NQR'     , '4'	   , '02'  , '04'    ,	'Descrição'           ,	'Descripcion'         , 'Description'         ,	'NQR_NOMRPT'                    } )
		aAdd(aSXB, {'NQR'     , '5'	   , '01'  , ''      ,	''                    ,	''                    , ''                    ,	'NQR->NQR_COD'                  } )
		aAdd(aSXB, {'NQY'     , '1'	   , '01'  , 'DB'    ,	'Conf Relatório'      ,	'Verif Informe'       , 'Repor Check'         ,	'NQY'                           } )
		aAdd(aSXB, {'NQY'     , '2'	   , '01'  , '01'    ,	'Código'              ,	'Codigo'              , 'Code'                ,	''                              } )
		aAdd(aSXB, {'NQY'     , '3'	   , '01'  , '01'    ,	'Cadastra Novo'       ,	'Incluye Nuevo'       , 'Add New'             ,	'01'                            } )
		aAdd(aSXB, {'NQY'     , '4'	   , '01'  , '01'    ,	'Cód Config'          ,	'Cod Config'          , 'Config Cd'           ,	'NQY_COD'                       } )
		aAdd(aSXB, {'NQY'     , '4'	   , '01'  , '02'    ,	'Desc Config'         ,	'Desc Config'         , 'Config Desc'         ,	'NQY_DESC'                      } )
		aAdd(aSXB, {'NQY'     , '5'	   , '01'  , ''      ,	''                    ,	''                    , ''                    ,	'NQY->NQY_COD'                  } )
		aAdd(aSXB, {'NYM'     , '1'	   , '01'  , 'DB'    ,	'Textos'              ,	'Textos'              , 'Texts'               ,	'NQM'                           } )
		aAdd(aSXB, {'NYM'     , '2'	   , '01'  , '01'    ,	'Nome'                ,	'Nombre'              , 'Name'                ,	''                              } )
		aAdd(aSXB, {'NYM'     , '4'	   , '01'  , '01'    ,	'Nome'                ,	'Nombre'              , 'Name'                ,	'NYM_NOME'                      } )
		aAdd(aSXB, {'NYM'     , '4'	   , '01'  , '02'    ,	'Texto'               ,	'Texto'               , 'Text'                ,	'NYM_TEXTO'                     } )
		aAdd(aSXB, {'NYM'     , '5'	   , '01'  , ''      ,	''                    ,	''                    , ''                    ,	'NYM_NOME'                      } )
		aAdd(aSXB, {'NYN'     , '1'	   , '01'  , 'DB'    ,	'Variáveis'           ,	'Variables'           , 'Variables'           ,	'NYN'                           } )
		aAdd(aSXB, {'NYN'     , '2'	   , '01'  , '01'    ,	'Nome da Variável'    ,	'Nombre de Variable'  , 'Variable Name'       ,	''                              } )
		aAdd(aSXB, {'NYN'     , '4'	   , '01'  , '01'    ,	'Nome da Var'         ,	'Nombre Var'          , 'Var. Name'           ,	'NYN_NOME'                      } )
		aAdd(aSXB, {'NYN'     , '4'	   , '01'  , '02'    ,	'Fórmula Var'         ,	'Formula Var'         , 'Var. Formula'        ,	'NYN_FORM'                      } )
		aAdd(aSXB, {'NYN'     , '5'	   , '01'  , ''      ,	''                    ,	''                    , ''                    ,	'NYN_NOME'                      } )

	ElseIf cAtu == "80"  //"Restrição de Cadastros Básicos"

		CMPUpdField( "SX3", 2, "NVA_CPESQ", "X3_TAMANHO", 3 )
		CMPUpdField( "SX3", 2, "NVA_CPESQ", "X3_VALID", 'Vazio().OR.ExistCPO("NVG",M->NVA_CPESQ)' )
		CMPUpdField( "SX3", 2, "NVA_CPESQ", "X3_USADO", X3_UOB )
		CMPUpdField( "SX3", 2, "NVA_CPESQ", "X3_F3", 'NVGCPE' )
		CMPUpdField( "SX3", 2, "NVA_CPESQ", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NVA_PESQ" , "X3_USADO", X3_UOB )
		CMPUpdField( "SX3", 2, "NVA_PESQ" , "X3_RELACAO", '' )
		CMPUpdField( "SX3", 2, "NVA_PESQ" , "X3_F3", '' )
		CMPUpdField( "SX3", 2, "NVA_PESQ" , "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NVA_PESQ" , "X3_TRIGGER", '' )
		CMPUpdField( "SX3", 2, "NVA_PESQ" , "X3_PROPRI", '' )
		CMPUpdField( "SX3", 2, "NVA_PESQ" , "X3_BROWSE", 'S' )
		CMPUpdField( "SX3", 2, "NVA_PESQ" , "X3_VISUAL", 'V' )
		CMPUpdField( "SX3", 2, "NVA_PESQ" , "X3_CONTEXT", 'R' )
		CMPUpdField( "SX3", 2, "NVA_PESQ" , "X3_OBRIGAT", '' )
		CMPUpdField( "SX3", 2, "NVA_TIPO" , "X3_TAMANHO", 1 )
		CMPUpdField( "SX3", 2, "NVA_TIPO" , "X3_DECIMAL", 0 )
		CMPUpdField( "SX3", 2, "NVA_TIPO" , "X3_VALID", 'Pertence("1234")' )
		CMPUpdField( "SX3", 2, "NVA_TIPO" , "X3_USADO", X3_UOB )
		CMPUpdField( "SX3", 2, "NVA_TIPO" , "X3_BROWSE", 'S' )
		CMPUpdField( "SX3", 2, "NVA_TIPO" , "X3_VISUAL", 'V' )
		CMPUpdField( "SX3", 2, "NVA_TIPO" , "X3_CONTEXT", 'R' )
		CMPUpdField( "SX3", 2, "NVA_TIPO" , "X3_CBOX", '#LstPesq()' )
		CMPUpdField( "SX3", 2, "NVA_TIPO" , "X3_CBOXENG", '#LstPesq()' )
		CMPUpdField( "SX3", 2, "NVA_TIPO" , "X3_CBOXSPA", '#LstPesq()' )

		//         {"X7_CAMPO"   ,"X7_SEQUENC"," X7_REGRA"          ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK" ,"X7_ALIAS"	,"X7_ORDEM",  "X7_CHAVE"                                     ,	"X7_CONDIC"            ,"X7_PROPRI"}
		aAdd(aSX7, {"NVA_CPESQ"  , "001"      , 'NVG->NVG_TPPESQ'   ,"NVA_TIPO"  , "P"	    , "S"      , "NVG"      ,   1      ,  "xFilial('NVG')+M->NVA_CPESQ"                  , ""                      ,"S"  })
		aAdd(aSX7, {'NVA_CPESQ'	 , '002'				, 'NVG->NVG_DESC'			 ,'NVA_PESQ'		, 'P'			, 'N'				 , ''						, 	0				, 	''																		              , ""                      ,"S"  })

	ElseIf cAtu == "81"  //"Restrição de Escritório e Área"

		//aSX2	    CHAVE	,PATH	 ,ARQUIVO, NOME							                	,NOMESPA							             ,NOMEENG						              ,ROTINA	 ,MODO	,DELET	,TTS	,UNICO							                   ,PYME	,MODOUN	,MODOEMP
		aAdd(aSX2,	{"NYK"	,""	   ,""	    ,"Restrição de Escritório"	       ,"Restriccion de oficina"		    ,"Firm Restriction"			         ,""		    ,"C"	 ,0		    ,""	,"NYK_FILIAL+NYK_CCONF+NYK_CESCR"	   ,"S"	,"C"	    ,"C"	})
		aAdd(aSX2,	{"NYL"	,""	   ,""	    ,"Restrição de Área"	              ,"Restriccion de area"		        ,"Area Restriction"			         ,""		    ,"C"	 ,0		    ,""  ,"NYL_FILIAL+NYL_CCONF+NYL_CAREA"   	,"S"	,"C"	    ,"C"	})

		//          "ARQ" , "ORD", "CAMPO"    	,"TIPO","TAM"	, "DEC", "TITULO"	       ,"TITSPA"        ,"TITENG"        	,"DESCRIC"           	      	,"DESCSPA"				             	,"DESCENG"            	       ,"PICTURE"	       , "VALID"                                                    , "USADO"	,"RELACAO"	                                                                   ,"F3"	    ,"NIVEL","RESERV"             ,"CHECK"	,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER" ,"CBOX"                , "CBOXSPA"            , "CBOXENG"          , "PICTVAR","WHEN"   ,"INIBRW"                                                       ,"GRPSXG"   ,"FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
		aAdd(aSX3, {'NYK' ,  '01', 'NYK_FILIAL'	, 'C'		,  2		,  0		, 'Filial'					, 'Sucursal'				, 'Branch'					, 'Filial do Sistema'					, 'Sucursal del Sistema'				, 'System Branch'								,  ''								,  ''																	                            ,	X3_nU	    ,  ''																	                                           ,  ''			,  1			, Chr(128) + Chr(128) ,  ''			,  ''				,  ''			,  'N'			,  ''			 ,  ''			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															      	                            ,  '033'			,  ''			 ,  'S'	,  ''				,  ''			})
		aAdd(aSX3, {'NYK' , '02' , 'NYK_CCONF'	, 'C'		,  9		,  0		, 'Cód. Config'		, 'Cod. Config'		, 'Config. Code'	, 'Código Configuração'				, 'Codigo Configuracion'				, 'Configuration Code'					,  ''								,  "ExistCpo('NVK',M->NYK_CCONF,1)"										         , X3_nU    ,  ''																	                                           ,  ''			,  1			, Chr(132) + Chr(192) ,	 ''			,  ''				,  ''			,  'N'			, 'A'			 ,  'R'		,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																	                               ,   ''	  		,  ''			 ,  'S'	,  ''				,  ''			})
		aAdd(aSX3, {'NYK' , '03' , 'NYK_CESCR'	, 'C'		,  5		,  0		, 'Cód. Escrit'		, 'Cod. Oficina'	, 'Firm Code'			, 'Código Escritório'					, 'Codigo Oficina'							, 'Firm Code'										,  ''								,  "ExistCpo('NS7',M->NYK_CESCR,1)"										         , X3_UOB   , 	''																                                             ,'NS7NUH',  1			, Chr(133) + Chr(128)	,  ''			,  'S'			,  ''			,  'S'			,  'A'		 ,  'R'		,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																	                               ,  ''		  		,  ''				,  'S'	,  ''				,  ''			})
		aAdd(aSX3, {'NYK' , '04' , 'NYK_DESCR'	, 'C'		, 100		,  0		, 'Desc Escrit'		, 'Desc Oficina'	, 'Firm Desc.'		, 'Descricao Escritorio'				, 'Descripcion Oficina'				, 'Firm Description'						,  ''								,  ''																	                            , X3_UOB   , "IF(!INCLUI,POSICIONE('NS7',1,XFILIAL('NS7')+NYK->NYK_CESCR,'NS7_NOME'),'')",  ''			,  1			, Chr(133) + Chr(128)	,  ''			,  ''				,  ''			,  'S'			,  'V'			,  'V'		,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "Posicione('NS7',1,xFilial('NS7')+NYK->NYK_CESCR,'NS7_NOME')"	,  ''					,  ''				,  'S'	,  ''				,  ''			})
		aAdd(aSX3, {'NYL' , '01' , 'NYL_FILIAL'	, 'C'		,  2		,  0		, 'Filial'					, 'Sucursal'				, 'Branch'					, 'Filial do Sistema'					, 'Sucursal del Sistema'				, 'System Branch'								,  ''								,  ''																	                            , X3_nU    , ''																                                               	,  ''			,  1			, Chr(128) + Chr(128)	,  ''			,  ''				,  ''			,  'N'			,  'V'			,  ''			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  '033'			,  ''				,  'S'	,  ''				,  ''			})
		aAdd(aSX3, {'NYL' , '02' , 'NYL_CCONF'	, 'C'		,  9		,  0		, 'Cód. Config'		, 'Cod. Config'		, 'Config. Code'	, 'Codigo Configuracao'				, 'Codigo Configuracion'				, 'Configuration Code'					,  ''								,  "ExistCpo('NVK',M->NYL_CCONF,1)"										         , X3_nU    , ''																	                                              ,  ''		,  1			, Chr(132) + Chr(192)	,  ''			,  ''				,  ''			,  'N'			,  'A'			,  'R'		,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																	                                ,  ''				,  ''				,  'S'	,  ''				,  ''			})
		aAdd(aSX3, {'NYL' , '03' , 'NYL_CAREA'	, 'C'		,  5		,  0		, 'Cód. Área'			, 'Cod. Area'			, 'Area Code'			, 'Código Área'									, 'Codigo Area'									, 'Area Code'										,  ''								,  "ExistCpo('NRB',M->NYL_CAREA,1)"									          	, X3_UOB   , ''																                                               	 , 'NRB'	,  1			, Chr(133) + Chr(128)	,  ''			,  'S'			,  ''			,  'S'			,  'A'			,  'R'		,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																	                                ,  ''				,  ''				,  'S'	,  ''				,  ''			})
		aAdd(aSX3, {'NYL' , '04' , 'NYL_DAREA'	, 'C'		,  50		,  0		, 'Descrição'			, 'Descripcion'		, 'Description'		, 'Descrição da Área'					, 'Descripcion del Area'				, 'Area Description'						,  ''								,  ''																	                            , X3_UOB   , "IF(!INCLUI,POSICIONE('NRB',1,XFILIAL('NRB')+NYL->NYL_CAREA,'NRB_DESC'),'')" ,  ''		,  1			, Chr(133) + Chr(128)	,  ''			,  ''				,  ''			,  'S'			,  'V'			,  'V'		,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  "Posicione('NRB',1,xFilial('NRB')+NYL->NYL_CAREA,'NRB_DESC')"	,  ''					,  ''				,  'S'	,  ''				,  ''			})

		//aSiX     IND  ,ORD,"CHAVE"                            , "DESCRICAO"	               ,"DESCSPA"                     ,"DESCENG"                   ,"PROPRI","F3"		,"NICKNAME","SHOWPESQ
		aAdd(aSiX,{"NYK","1","NYK_FILIAL+NYK_CCONF+NYK_CESCR"   ,"Cód. Config + Cód. Escrit" ,"Cod. Config + Cod. Oficina"	 ,"Config. Code + Firm Code"  ,"S"     ,"" 	   ,""          ,"S"})
		aAdd(aSiX,{"NYL","1","NYL_FILIAL+NYL_CCONF+NYL_CAREA"   ,"Cód. Config + Cód. Area"   ,"Cod. Config + Cod. Area"	     ,"Config. Code + Area Code"  ,"S"     ,"" 	   ,""          ,"S"})

		//         {"X7_CAMPO"  ,"X7_SEQUENC"," X7_REGRA"          ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK" ,"X7_ALIAS"	,"X7_ORDEM","X7_CHAVE"                                        ,	"X7_CONDIC"            ,"X7_PROPRI"}
		aAdd(aSX7, {"NYK_CESCR" , "001"      , 'NS7->NS7_NOME'     ,"NYK_DESCR" , "P"	    , "S"      , "NS7"      ,   1      ,  "xFilial('NS7')+M->NYK_CESCR"                 , ""                      ,"S"  })
		aAdd(aSX7, {"NYL_CAREA" , "001"      , 'NRB->NRB_DESC'     ,"NYL_DAREA" , "P"	    , "S"      , "NRB"      ,   1      ,  "xFilial('NRB')+M->NYL_CAREA"                 , ""                      ,"S"  })

		//         {"XB_ALIAS" ,"XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"      ,"XB_DESCSPA"     ,"XB_DESCENG"     ,"XB_CONTEM"                                      }
		aAdd(aSXB, {'NRBJUR'   ,  '1'    , '01'   , 'DB'      , 'Área jurídica' , 'Area juridica' , 'Legal Area'    , 'NRB'                                           })
		aAdd(aSXB, {'NRBJUR'   ,  '2'    , '01'   , '01'      , 'Código'        , 'Código'        , 'Code'          , ''                                              })
		aAdd(aSXB, {'NRBJUR'   ,  '2'    , '02'   , '02'      , 'Descrição'     , 'Descripcion'   , 'Description'   , ''                                              })
		aAdd(aSXB, {'NRBJUR'   ,  '3'    , '01'   , '01'      , 'Cadastra Novo' , 'Incluye Nuevo' , 'Add New'       , '01'                                            })
		aAdd(aSXB, {'NRBJUR'   ,  '4'    , '01'   , '01'      , 'Código'        , 'Codigo'        , 'Code'          , 'NRB_COD'                                       })
		aAdd(aSXB, {'NRBJUR'   ,  '4'    , '01'   , '02'      , 'Descrição'     , 'Descripcion'   , 'Description'   , 'NRB_DESC'                                      })
		aAdd(aSXB, {'NRBJUR'   ,  '4'    , '02'   , '01'      , 'Código'        , 'Codigo'        , 'Code'          , 'NRB_COD'                                       })
		aAdd(aSXB, {'NRBJUR'   ,  '4'    , '02'   , '02'      , 'Descrição'     , 'Descripcion'   , 'Description'   , 'NRB_DESC'                                      })
		aAdd(aSXB, {'NRBJUR'   ,  '5'    , '01'   , ''        , ''              , ''              , ''              , 'NRB->NRB_COD'                                  })
		aAdd(aSXB, {'NRBJUR'   ,  '6'    , '01'   , ''        , ''              , ''              , ''              , 'J162XBArea(NRB->NRB_COD, NRB->NRB_ATIVO=="1")' })

		//         {"XB_ALIAS" ,"XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"      ,"XB_DESCSPA"     ,"XB_DESCENG"     ,"XB_CONTEM"                  }
		aAdd(aSXB, {'NS7JUR'   ,  '1'    , '01'   , 'DB'      , 'Escritório'    , 'Oficina'       , 'Office'        , 'NS7'                       })
		aAdd(aSXB, {'NS7JUR'   ,  '2'    , '01'   , '01'      , 'Cod Escrit.'   , 'Cod Ofic.'     , 'Off. Code'     , ''                          })
		aAdd(aSXB, {'NS7JUR'   ,  '2'    , '02'   , '02'      , 'Nome'          , 'Nombre'        , 'Name'          , ''                          })
		aAdd(aSXB, {'NS7JUR'   ,  '3'    , '01'   , '01'      , 'Cadastra Novo' , 'Incluye Nuevo' , 'Add New'       , '01'                        })
		aAdd(aSXB, {'NS7JUR'   ,  '4'    , '01'   , '01'      , 'Cod Escrit.'   , 'Cod Ofic.'     , 'Off. Code'     , 'NS7_COD'                   })
		aAdd(aSXB, {'NS7JUR'   ,  '4'    , '01'   , '02'      , 'Nome'          , 'Nombre'        , 'Name'          , 'NS7_NOME'                  })
		aAdd(aSXB, {'NS7JUR'   ,  '4'    , '02'   , '01'      , 'Cod Escrit.'   , 'Cod Ofic.'     , 'Off. Code'     , 'NS7_COD'                   })
		aAdd(aSXB, {'NS7JUR'   ,  '4'    , '02'   , '02'      , 'Nome'          , 'Nombre'        , 'Name'          , 'NS7_NOME'                  })
		aAdd(aSXB, {'NS7JUR'   ,  '5'    , '01'   , ''        , ''              , ''              , ''              , 'NS7->NS7_COD'              })
		aAdd(aSXB, {'NS7JUR'   ,  '6'    , '01'   , ''        , ''              , ''              , ''              , 'J162XBEscri(NS7->NS7_COD)' })

		CMPUpdField( "SX3", 2, "NSZ_CAREAJ", "X3_VALID" , 'Vazio() .OR. (JAVLDCAMPO("NSZMASTER","NSZ_CAREAJ","NRB","NRB_ATIVO","1" ) .And. JurVldRest("NRB",M->NSZ_CAREAJ))' )
		CMPUpdField( "SX3", 2, "NSZ_CAREAJ", "X3_F3"    , 'NRBJUR' )
		CMPUpdField( "SX3", 2, "NSZ_CESCRI", "X3_F3"    , 'NS7JUR' )

	ElseIf cAtu == "82"  //"Histórico Valores Atualizados"

		//aSX2		   CHAVE	,PATH	 ,ARQUIVO, NOME							                	,NOMESPA							              ,NOMEENG						                 ,ROTINA	 ,MODO	,DELET	,TTS	,UNICO							                   ,PYME	,MODOUN	,MODOEMP
		aAdd(aSX2,	{"NYZ"	,""	   ,""	    ,"HISTORICO DE VALORES DE PROCES"	,"HISTORICO DE VALORES DE PROCES"	,"HISTORICO DE VALORES DE PROCES"	 ,	""		 ,"C"	 ,0		    ,""	,"NYZ_FILIAL+NYZ_CAJURI+NYZ_ANOMES"	,"S"	,"C"	    ,"C"	})
		aAdd(aSX2,	{"NZ0"	,""	   ,""	    ,"HISTORICO VALORES DE GARANTIAS"	,"HISTORICO VALORES DE GARANTIAS"	,"HISTORICO VALORES DE GARANTIAS"	 ,	""		 ,"C"	 ,0		    ,""	,"NZ0_FILIAL+NZ0_CGARAN+NZ0_ANOMES"	,"S"	,"C"	    ,"C"	})
		aAdd(aSX2,	{"NZ1"	,""	   ,""	    ,"HISTORICO VALORES EM DISCUSSAO"	,"HISTORICO VALORES EM DISCUSSAO"	,"HISTORICO VALORES EM DISCUSSAO"	 ,	""		 ,"C"	 ,0		    ,""	,"NZ1_FILIAL+NZ1_CVALOR+NZ1_ANOMES"	,"S"	,"C"	    ,"C"	})

		//          "ARQ" , "ORD", "CAMPO"    	,"TIPO","TAM"	, "DEC", "TITULO"	       ,"TITSPA"        ,"TITENG"        	,"DESCRIC"           	      	,"DESCSPA"				             	,"DESCENG"            	       ,"PICTURE"	            , "VALID"                                                    , "USADO"	,"RELACAO"	                                                                   ,"F3"	    ,"NIVEL","RESERV"             ,"CHECK"	,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER" ,"CBOX"                , "CBOXSPA"            , "CBOXENG"          , "PICTVAR","WHEN"    ,"INIBRW"                                                        ,"GRPSXG"   ,"FOLDER" ,"PYME"   ,"CONDSQL","CHKSQL"}
		aAdd(aSX3, {'NW8' , '32' , 'NW8_CAMPH'	, 'C'		, 10		,  0		, 'Campo Histor'	, 'Campo Histor' , 'Campo Histor'		, 'Campo Historico'							, 'Campo Historico'							, 'Campo Historico'							,  ''								     ,  ''																                            	, X3_UOB   ,  ''																	                                           , ''      , 0			, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'N'			,  'A'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''				 ,  ''			,  ''																                                 	,  ''				 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NYZ' , '01' , 'NYZ_FILIAL'	, 'C'		,  8		,  0		, 'Filial'					, 'Sucursal'				, 'Branch'					, 'Filial do Sistema'					, 'Sucursal'											, 'Branch of the System'				,  '@!'						     ,  ''																	                            , X3_nU    ,  ''																	                                           , ''				,  1			, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'N'			,  ''			,  ''				,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  '033'		 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NYZ' , '02' , 'NYZ_CAJURI'	, 'C'		, 10		,  0		, 'Cód Ass Jur'		, 'Cod Ass Jur'		, 'Cod Ass Jur'		, 'Codigo Assunto Juridico'		, 'Codigo Assunto Juridico'		, 'Codigo Assunto Juridico'		,  ''								     ,  ''																                            	, X3_UOB   ,  ''																	                                           , ''				,  0			, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'N'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NYZ' , '03' , 'NYZ_ANOMES'	, 'C'		,  6		,  0		, 'Ano-Mês'				, 'Ano-Mes'				, 'Ano-Mes'				, 'Ano-Mes'											, 'Ano-Mes'											, 'Ano-Mes'											,  ''								     ,  ''																	                            , X3_UOB   ,  ''																                                            	, ''			,  0			, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NYZ' , '04' , 	'NYZ_CFCORR'	, 'C'		,  2		,  0		, 'F.Correção'		, 'F.Correcao'		, 'F.Correcao'		, 'Código forma de correção'	, 'Codigo forma de correcao'	, 'Codigo forma de correcao'	,  ''								     ,  ''																                            	, X3_UOB   ,  ''																	                                            ,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				, 	''			,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															                                		,  ''					,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NYZ' , '05' , 'NYZ_DFCORR' , 'C'	, 10		,  0		, 'Correção'				, 'Correcao'				, 'Correcao'				, 'Descrição forma correção'	, 'Descricao forma correcao'	, 'Descricao forma correcao'	,  ''								     ,  ''																                            	, X3_UOB   , "IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NYZ->NYZ_CFCORR,'NW7_DESC'),'')", ''				,  0		, Chr(254) + Chr(192) , 	 ''			,  ''				,  'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NYZ->NYZ_CFCORR,'NW7_DESC')" ,  ''			 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NYZ' , '06' , 'NYZ_VACAUS'	, 'N'		, 12		,  2		, 'V Caus Atual'	, 'V Caus Atual'	, 'V Caus Atual'	, 'Valor da causa atualizado'	, 'Valor da causa atualizado'	, 'Valor da causa atualizado' , '@E 999,999,999.99'	,  ''																                             	, X3_UOB   , ''                                                                           ,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																	                                , ''				 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NYZ' , '07' , 'NYZ_VAENVO' , 'N'	, 12		,  2		, 'V Env Atual'		, 'V Env Atual'		, 'V Env Atual'		, 'Valor envolvido atualizad' , 'Valor envolvido atualizad' , 'Valor envolvido atualizad' , '@E 999,999,999.99'	,  ''																                            	, X3_UOB   , ''																                                                , ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                 	,  ''				 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NYZ' , '08' , 'NYZ_VAHIST'	, 'N'		, 12		,  2		, 'V Hist Atual'	, 'V Hist Atual'	, 'V Hist Atual'	, 'Valor Histórico Atualizad'	, 'Valor Historico Atualizad'	 , 'Valor Historico Atualizad' , '@E 999,999,999.99'	,  ''																	                            , X3_UOB   , ''																                                               	,  ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			, 	'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 , ''				 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NYZ' , '09' , 'NYZ_VCPROV'	, 'N'		, 12		,  2		, 'V Corre Prov'	, 'V Corre Prov'	, 'V Corre Prov'	, 'Valor da Correção da Prov'	, 'Valor da Correcao da Prov'	 , 'Valor da Correcao da Prov' , '@E 999,999,999.99' ,  ''															                           		,	X3_UOB   ,  ''																	                                           ,   ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NYZ' , '10' , 'NYZ_VJPROV' , 'N'	, 12		,  2		, 'V Juros Prov'	, 'V Juros Prov'	, 'V Juros Prov'	, 'Valor Juros da Provisão'		, 'Valor Juros da Provisao'		 , 'Valor Juros da Provisao'	 , '@E 999,999,999.99' ,  ''															                           		, X3_UOB   , ''																                                              	,  ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															                                 		,  ''				 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NYZ' , '11' , 'NYZ_VAPROV'	, 'N'		, 12		,  2		, 'V Provisao A'	, 'V Provisao A'	, 'V Provisao A'	, 'Valor da Provisao atualiz'	, 'Valor da Provisao atualiz'	 , 'Valor da Provisao atualiz' , '@E 999,999,999.99'	,  ''																                            	, X3_UOB   , ''																                                              	,  ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'A'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															                                 		,  ''				 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ0' , '01' , 'NZ0_FILIAL'	, 'C'		,  8		,  0		, 'Filial'		     , 'Sucursal'				, 'Branch'					, 'Filial do Sistema'					, 'Sucursal'											 , 'Branch of the System'			 ,  '@!'									,  ''														                             			, X3_nU    , ''																                                               	,  ''				, 	1		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'N'			,  ''			,  ''				,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''													                                 				,  '033'		 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ0' , '02' , 'NZ0_CGARAN'	, 'C'	  , 10		,  0		, 'Cód Garantia' , 'Cod Garantia'		, 'Cod Garantia'	, 'Código Garantia'							, 'Codigo Garantia'							 , 'Codigo Garantia'						 ,  ''										,  ''																                            	, X3_UOB   , ''															                                               		,  ''				, 	0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				, 	''										,  ''											,  ''										,  ''					,  ''			,  ''															                                		,  ''				 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ0' , '03' , 'NZ0_ANOMES' , 'C'	,  6		,  0		, 'Ano Mês'			 ,  'Ano Mes'				, 'Ano Mes'				, 'Ano Mês'											, 'Ano Mes'											 , 'Ano Mes'											 ,  '@!'									,  ''														                            			, X3_UOB   , ''														                                              			,  ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															                                		,  ''				 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ0' , '04' , 'NZ0_CCOMON'	, 'C'		,  2		,  0		, 'F. Correção'	 ,  'F. Correcao'	  , 'F. Correcao'	  , 'Código forma de correção'  , 'Codigo forma de correcao'	 , 'Codigo forma de correcao'	 ,  ''										,  ''																	                            , X3_UOB   , ''										                                               							,  ''     ,   0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																	                                ,  ''			 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ0' , '05' , 'NZ0_DCOMON'	, 'C'	  , 10		,  0		, 'Correção'			 ,  'Correcao'			, 'Correcao'				, 'Descrição forma correção'	 , 'Descricao forma correcao'	 , 'Descricao forma correcao'	 ,  ''										,  ''															                             		, X3_UOB   , "IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ0->NZ0_CCOMON,'NW7_DESC'),'')", ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  "POSICIONE('NW7',1,XFILIAL('NW7')+NZ0->NZ0_CCOMON,'NW7_DESC')",  ''			 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ0' , '06' , 'NZ0_VCGARA' , 'N'	, 12		,  2		, 'Vlr Correção' ,  'Vlr Correcao'	, 'Vlr Correcao'	, 'Vlr Correção da garantia'	, 'Vlr Correcao da garantia'	 , 'Vlr Correcao da garantia'	 , '@E 999,999,999.99'	,  ''												                            					, X3_UOB   , ''																	                                              ,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                 	,  ''				 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ0' , '07' , 'NZ0_VJGARA'	, 'N'		, 12		,  2		, 'Valor Juros'	 ,  'Valor Juros'		, 'Valor Juros'   , 'Valor Juros da garantia'		, 'Valor Juros da garantia'		 , 'Valor Juros da garantia'	 , '@E 999,999,999.99'	,  ''													                             				, X3_UOB   , ''																	                                             ,   ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ0' , '08' , 'NZ0_MULATU'	, 'N'		, 12		,  2		, 'Vlr. Mul Atu' ,  'Vlr. Mul Atu' , 'Vlr. Mul Atu'	,  'Valor Multa Atualizado'		, 'Valor Multa Atualizado'			 , 'Valor Multa Atualizado'		 , '@E 999,999,999.99'	,  ''														                            			, X3_UOB   , ''					                              			                									,  ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ0' , '09' , 'NZ0_VLRATU'	, 'N'		, 12		,  2		, 'Valor Atual'	 ,  'Valor Atual'		, 'Valor Atual'		,  'Valor atualizado'					, 'Valor atualizado'						 , 'Valor atualizado'					 , '@E 999,999,999.99'	,  ''																	                            , X3_UOB   , ''																                                               	,  ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '01' , 'NZ1_FILIAL'	, 'C'		,  8		,  0		, 'Filial'				 ,  'Sucursal'			, 'Branch'					, 'Filial do Sistema'					, 'Sucursal'											 , 'Branch of the System'			 , '@!'									,  ''										                            							, X3_nU    ,  ''																	                                            ,  ''			,  1		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'N'			,  ''			,  ''				,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  '033'		 ,  ''			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '02' , 'NZ1_CVALOR' , 'C'	, 10		,  0		, 'Código Valor' , 'Codigo Valor'		, 'Codigo Valor'	, 'Código Valor'								, 'Codigo Valor'								 , 'Codigo Valor'								 ,  ''										,  ''																                            	, X3_UOB   ,  ''																	                                            ,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'N'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '1'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '03' , 'NZ1_ANOMES' , 'C'  ,  6		,  0		, 'Ano Mês'			 ,  'Ano Mes'				, 'Ano Mes'				, 'Ano Mês'											, 'Ano Mes'												, 'Ano Mes'										 ,  '@!'									,  ''													                            				, X3_UOB   ,		''																                                             	,  ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '1'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '04' , 'NZ1_CCOMON'	, 'C'		,  2		,  0		, 'F. Correção'	 , 'F. Correcao'		, 'F. Correcao'		, 'Forma Correção Pedido'			, 'Forma Correcao Pedido'				, 'Forma Correcao Pedido'		 ,  ''										,  ''																                            	, X3_UOB   ,  ''														                                             			,  ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 , 	 '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '05' , 'NZ1_DCOMON'	, 'C'		, 10		,  0		, 'Correção'			 , 'Correcao'				, 'Correcao'				, 'Forma Correção'							, 'Forma Correcao'								, 'Forma Correcao'						 ,  ''										,  ''																                             	, X3_UOB   , "IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CCOMON,'NW7_DESC'),'')",  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CCOMON,'NW7_DESC')"	,  ''				 ,  '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '06' , 'NZ1_CCORPE' , 'N'	, 14		,  2		, 'Correção P'	 , 'Correcao P'			, 'Correcao P'		, 'Correção Pedido'							, 'Correcao Pedido'								, 'Correcao Pedido'						 ,'@E 99,999,999,999.99',  ''														                           			, X3_UOB   ,  ''																                                             	,   ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''													                                				,  ''				 ,  '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '07' , 'NZ1_CJURPE'	, 'N'		, 14		,  2		, 'Juros Atu Pe' , 'Juros Atu Pe'	  , 'Juros Atu Pe'	, 'Juros Atual do Pedido'			, 'Juros Atual do Pedido'				, 'Juros Atual do Pedido'		 ,'@E 99,999,999,999.99',  ''														                           			, X3_UOB   ,  ''																	                                            ,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '08' , 'NZ1_MULATU'	, 'N'		, 14		,  2		, 'Vlr Mt Atu P' , 'Vlr Mt Atu P'		, 'Vlr Mt Atu P'	, 'Valor Multa Atual Pedido'	, 'Valor Multa Atual Pedido'		, 'Valor Multa Atual Pedido' ,'@E 99,999,999,999.99',  ''														                           			, X3_UOB   ,  ''															                                            		,  ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '09' , 'NZ1_PEVLRA' , 'N'	, 14		,  2		, 'Vlr Atual P'	 , 'Vlr Atual P'		, 'Vlr Atual P'		, 'Valor Atual do Pedido'			, 'Valor Atual do Pedido'				, 'Valor Atual do Pedido'		 ,'@E 99,999,999,999.99',  ''														                           			, X3_UOB   ,  ''													                                            				,  ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''														                                			,  ''				 ,  '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '10' , 'NZ1_CFCMUL' , 'C'	,  2		,  0		, 'F. Correção'		, 'F. Correcao'		, 'F. Correcao'		, 'Forma Corr Multa Pedido'		, 'Forma Corr Multa Pedido'			, 'Forma Corr Multa Pedido'	 , ''												,  ''																                           	, X3_UOB   ,  ''																                                            	,  ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '11' , 'NZ1_DFCMUL'	, 'C'		, 10		,  0		, 'Des Correção'	, 'Des Correcao'	, 'Des Correcao'	, 'Correção Multa Pedido'			, 'Correcao Multa Pedido'				, 'Correcao Multa Pedido'		 , ''												,  ''																	                          , X3_UOB   , "IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFCMUL,'NW7_DESC'),'')",  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFCMUL,'NW7_DESC')"	,  ''				 ,  '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '12' , 'NZ1_CCORMP'	, 'N'		, 14		,  2		, 'Corr Mul P'		, 'Corr Mul P'		, 'Corr Mul P'		, 'Valor Correção Multa Ped'	, 'Valor Correcao Multa Ped'		, 'Valor Correcao Multa Ped' , '@E 99,999,999,999.99',  ''										                         							, X3_UOB   , ''										                                               							,  ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''														                                 			,  ''				 ,  '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '13' , 'NZ1_CJURMP'	, 'N'		, 14		,  2		, 'Juros M Ped'		, 'Juros M Ped'		, 'Juros M Ped'		, 'Juros Multa da aba Pedido'	, 'Juros Multa da aba Pedido'		, 'Juros Multa da aba Pedido', '@E 99,999,999,999.99',  ''															                          		, X3_UOB   , ''																	                                             ,  ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '14' , 'NZ1_MUATUA'	, 'N'		, 14		,  2		, 'Vlr Atu Mt P'	, 'Vlr Atu Mt P'	, 'Vlr Atu Mt P'	, 'Vlr Atual da Multa Pedido'	, 'Vlr Atual da Multa Pedido'		, 'Vlr Atual da Multa Pedido', '@E 99,999,999,999.99',  ''														                          			, X3_UOB   , ''																	                                             ,  ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															                               	   ,   ''			 ,  '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '15' , 'NZ1_FCJURO' , 'C'	,  2		,  0		, 'F. Correção'		, 'F. Correcao'		, 'F. Correcao'		, 'Forma Corr Jur Pedido'			, 'Forma Corr Jur Pedido'				, 'Forma Corr Jur Pedido'		 , ''												,  ''																	                          , X3_UOB   , ''										                                              							,  ''				,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '16' , 'NZ1_DFCJUR'	, 'C'		, 10		,  0		, 'Des Correção'	, 'Des Correcao'	, 'Des Correcao'	, 'Forma Correção'							, 'Forma Correcao'								, 'Forma Correcao'						 , ''												,  ''														                           			, X3_UOB   , "IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_FCJURO,'NW7_DESC'),'')",  ''			,  0		, Chr(254) + Chr(192) ,  ''			,	 ''				, 	'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_FCJURO,'NW7_DESC')"	,  ''				 ,  '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '17' , 'NZ1_CCORJP' , 'N'	, 14		,  2		, 'Corr Jur Ped'	, 'Corr Jur Ped'	, 'Corr Jur Ped'	, 'Corr Jur Pedido'							, 'Corr Jur Pedido'								, 'Corr Jur Pedido'						 , '@E 99,999,999,999.99',  ''														                         			, X3_UOB   , ''																                                                	,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																	                                ,  ''			 ,  '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '18' , 'NZ1_CJURJP' , 'N'	, 14		,  2		, 'Juros1 P'				, 'Juros1 P'				, 'Juros1 P'				, 'Juros J Pedido'							, 'Juros J Pedido'								, 'Juros J Pedido'						 , '@E 99,999,999,999.99',  ''															                         		, X3_UOB   , ''																                                                	,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															                                		,  ''				 ,  '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '19' , 'NZ1_JURATU'	, 'N'		, 14		,  2		, 'Vlr At Jur P'	, 'Vlr At Jur P'	, 'Vlr At Jur P'	, 'Valor Atual Juros Pedido'	, 'Valor Atual Juros Pedido'		, 'Valor Atual Juros Pedido' , '@E 99,999,999,999.99',  ''															                         		, X3_UOB   , ''								                           					                      				,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '2'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '20' , 'NZ1_CFCOR1' , 'C'	,  2		,  0		, 'F. Correção'		, 'F. Correcao'		, 'F. Correcao'		, 'Forma Correção 1ª instânc'	, 'Forma Correcao 1ª instanc'		, 'Forma Correcao 1ª instanc', ''												,  ''																                           	, X3_UOB   , ''								                          						                        			,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																	                                ,  ''			 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '21' , 'NZ1_DFCOR1' , 'C'	, 10		,  0		, 'Des Correção'	, 'Des Correcao'	, 'Des Correcao'	, 'Forma Correção'							, 'Forma Correcao'								, 'Forma Correcao'						 , ''												,  ''																	                          , X3_UOB   ,"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFCOR1,'NW7_DESC'),'')"  ,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFCOR1,'NW7_DESC')"	,  ''				 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '22' , 'NZ1_CCORP1'	, 'N'		, 14		,  2		, 'Correção 1'		, 'Correcao 1'		, 'Correcao 1'		, 'Correção 1ª  Instância'			, 'Correcao 1ª  Instancia'				, 'Correcao 1ª  Instancia'		 , '@E 99,999,999,999.99',  ''																                         	, X3_UOB   , ''													                                                				,  ''    ,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															                                 		,  ''				 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '23' , 'NZ1_CJURP1' , 'N'	, 14		,  2		, 'Juros 1 Inst'	, 'Juros 1 Inst'	, 'Juros 1 Inst'	, 'Juros 1ª Instância'					, 'Juros 1ª Instância'						, 'Juros 1ª Instancia'				 , '@E 99,999,999,999.99',  ''														                         			, X3_UOB   , ''															                                                		,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '24' , 'NZ1_MULAT1'	, 'N'		, 14		,  2		, 'Vlr Mt Atu 1'	, 'Vlr Mt Atu 1'	, 'Vlr Mt Atu 1'	, 'Valor At da Multa 1ª Inst'	, 'Valor At da Multa 1ª Inst'		, 'Valor At da Multa 1ª Inst', '@E 99,999,999,999.99',  ''															                          		, X3_UOB   , ''							                             									                    	,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															                                		,  ''				 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '25' , 'NZ1_V1VLRA' , 'N'	, 14		,  2		, 'Vlr Atual 1'		, 'Vlr Atual 1'		, 'Vlr Atual 1'		, 'Valor Atual 1ª Instância'	, 'Valor Atual 1ª Instancia'		, 'Valor Atual 1ª Instancia' , '@E 99,999,999,999.99',  ''																	                        , X3_UOB   ,  ''																                                                	,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '26' , 'NZ1_CFJUR1'	, 'C'		,  2		,  0		, 'F. Correção'		, 'F. Correcao'		, 'F. Correcao'		, 'Forma Corr Mul 1ª instânc'	, 'Forma Corr Mul 1ª instanc'		, 'Forma Corr Mul 1ª instanc', ''												 ,  ''																	                        , X3_UOB   , ''																                                                	,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											, 	''									,  ''					,  ''			,  ''																                                 	,  ''				 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '27' , 'NZ1_DFJUR1' , 'C'	, 10		,  0		, 'Des Correção'	, 'Des Correcao'	, 'Des Correcao'	, 'Forma Correção'							, 'Forma Correcao'								, 'Forma Correcao'						 , ''												 	, ''																	                        , X3_UOB   ,"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFJUR1,'NW7_DESC'),'')"   ,  ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFJUR1,'NW7_DESC')"	,  ''				 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '28' , 'NZ1_CCORM1'	, 'N'		, 14		,  2		, 'Corr Mul 1'		, 'Corr Mul 1'		, 'Corr Mul 1'		, 'Corr Mul 1ª  Instância'			, 'Corr Mul 1ª  Instancia'				, 'Corr Mul 1ª  Instancia'		 , '@E 99,999,999,999.99' ,  ''								            									             , 	X3_UOB   ,''																                                                   ,  ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '29' , 'NZ1_CJURM1'	, 'N'		, 14		,  2		, 'Juros Mul 1'		, 'Juros Mul 1'		, 'Juros Mul 1'		, 'Juros Multa 1ª Instância'	, 'Juros Multa 1ª Instancia'		, 'Juros Multa 1ª Instancia' , '@E 99,999,999,999.99'	,  ''																	                        , X3_UOB   , ''																                                                	,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                 	,  ''				 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '30' , 'NZ1_MUATU1' , 'N'	, 14		,  2		, 'Vlr Mt Atu 1'	, 'Vlr Mt Atu 1'	, 'Vlr Mt Atu 1'	, 'Valor At da Multa 1ª'				, 'Valor At da Multa 1ª'					, 'Valor At da Multa 1ª'			 , '@E 99,999,999,999.99'	,  ''																	                        , X3_UOB   , ''																	                                               ,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '31' , 'NZ1_FCJUR1'	, 'C'		,  2		,  0		, 'F. Correção'		, 'F. Correcao'		, 'F. Correcao'		, 'Forma Corr Jur 1ª instânc'	, 'Forma Corr Jur 1ª instanc'	  , 'Forma Corr Jur 1ª instanc', ''												,  ''																                         	, X3_UOB   , ''																                                                	,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '32' , 'NZ1_DFCJU1'	, 'C'		, 10		,  0		, 'Des Correção'	, 'Des Correcao'	, 'Des Correcao'	, 'Forma Correção'							, 'Forma Correcao'								, 'Forma Correcao'							, ''												,  ''																                          	, X3_UOB   , "IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_FCJUR1,'NW7_DESC'),'')" ,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_FCJUR1,'NW7_DESC')"	,  ''				 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '33' , 'NZ1_CCORJ1'	, 'N'		, 14		,  2		, 'Corr Jur 1'		, 'Corr Jur 1'		, 'Corr Jur 1'		, 'Corr Jur 1ª  Instância'			, 'Corr Jur 1ª  Instancia'				, 'Corr Jur 1ª  Instancia'			, '@E 99,999,999,999.99'	,  ''																	                         , X3_UOB   , ''															                                                		,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '34' , 'NZ1_CJURJ1' , 'N'	, 14		,  2		, 'Juros Mt 1'		, 'Juros Mt 1'		, 'Juros Mt 1'		, 'Juros Multa 1ª Instância'	, 'Juros Multa 1ª Instancia'		, 'Juros Multa 1ª Instancia'	, '@E 99,999,999,999.99' ,  ''																                       	, X3_UOB   ,  ''																	                                             ,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '35' , 'NZ1_JUATU1'	, 'N'		, 14		,  2		, 'Vlr At Jur 1'	, 'Vlr At Jur 1'	, 'Vlr At Jur 1'	, 'Valor Atual Juros 1ª Inst'	, 'Valor Atual Juros 1ª Inst'		, 'Valor Atual Juros 1ª Inst'	, '@E 99,999,999,999.99'	 , ''																	                         , X3_UOB   ,  ''																                                              	,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '3'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '36' , 'NZ1_CFCOR2'	, 'C'		,  2		,  0		, 'F Correção 2'	, 'F Correcao 2'	, 'F Correcao 2'	, 'Forma Correção 2ª instânc'	, 'Forma Correcao 2ª instanc'		, 'Forma Correcao 2ª instanc'	, ''												 , ''																	                         , X3_UOB   ,  ''																                                              	,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''														                                			,  ''				 ,  '4'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '37' , 'NZ1_DFCOR2'	, 'C'		, 10		,  0		, 'Des Correção'	, 'Des Correcao'	, 'Des Correcao'	, 'Forma Correção'							, 'Forma Correcao'								, 'Forma Correcao'							, ''												 , ''																                          	, X3_UOB   , "IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFCOR2,'NW7_DESC'),'')" ,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFCOR2,'NW7_DESC')"	,  ''				 ,  '4'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '38' , 'NZ1_CCORP2'	, 'N'		, 14		,  2		, 'Correção 2'		, 'Correcao 2'		, 'Correcao 2'		, 'Correção 2ª  Instância'			, 'Correcao 2ª  Instancia'				, 'Correcao 2ª  Instancia'			, '@E 99,999,999,999.99'	 , ''																	                         , X3_UOB   ,  ''														                          			                     ,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																	                               ,   ''			 ,  '4'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '39' , 'NZ1_CJURP2' , 'N'	, 14		,  2		, 'Juros 2 Inst'	, 'Juros 2 Inst'	, 'Juros 2 Inst'	, 'Juros 2ª Instância'					, 'Juros 2ª Instancia'						, 'Juros 2ª Instancia'					, '@E 99,999,999,999.99'	 , ''																	                         , X3_UOB   ,  ''															                                               		,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																	                               ,   ''			 ,  '4'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '40' , 'NZ1_MULAT2'	, 'N'		, 14		,  2		, 'Vlr Mt Atu 2'	, 'Vlr Mt Atu 2'	, 'Vlr Mt Atu 2'	, 'Valor At da Multa 2ª'				, 'Valor At da Multa 2ª'					, 'Valor At da Multa 2ª'				, '@E 99,999,999,999.99'	 , ''																                          	, X3_UOB   ,   ''																                                              	,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '4'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '41' , 'NZ1_V2VLRA'	, 'N'		, 14		,  2		, 'Vlr Atual 2'		, 'Vlr Atual 2'		, 'Vlr Atual 2'		, 'Valor Atual 2ª Instância'	, 'Valor Atual 2ª Instancia'		, 'Valor Atual 2ª Instancia'	, '@E 99,999,999,999.99'	 , ''																	                         , X3_UOB   ,   ''																                                             	,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,  ''				 ,  '4'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '42' , 'NZ1_CFMUL2'	, 'C'		,  2		,  0		, 'F. Correção'		, 'F. Correcao'		, 'F. Correcao'		, 'Forma Corr Mul 2ª instânc'	, 'Forma Corr Mul 2ª instanc'		, 'Forma Corr Mul 2ª instanc'	, ''												 , ''																                          	, X3_UOB   ,   ''														                                              			,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																	                                ,  ''			 ,  '4'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '43' , 'NZ1_DFMUL2'	, 'C'		, 10		,  0		, 'Des Correção'	, 'Des Correcao'	, 'Des Correcao'	, 'Forma Correção'							, 'Forma Correcao'								, 'Forma Correcao'							, ''												 , ''															                          		, X3_UOB   , "IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFMUL2,'NW7_DESC'),'')" ,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFMUL2,'NW7_DESC')"	 ,  ''			 ,  '4'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '44' , 'NZ1_CCORM2'	, 'N'		, 14		,  2		, 'Corr Mul 2'		, 'Corr Mul 2'		, 'Corr Mul 2'		, 'Corr Mul 2ª Instância'			, 'Corr Mul 2ª  Instancia'				, 'Corr Mul 2ª  Instancia'			, '@E 99,999,999,999.99'	 , ''																                         	, X3_UOB   ,  ''																	                                              ,  ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                  ,   ''			 ,  '4'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '45' , 'NZ1_CJURM2' , 'N'	, 14		,  2		, 'Juros Mul 2'		, 'Juros Mul 2'		, 'Juros Mul 2'		, 'Juros Multa 2ª Instância'	, 'Juros Multa 2ª Instancia'		, 'Juros Multa 2ª Instancia'	, '@E 99,999,999,999.99'	 , ''																                         	, X3_UOB   ,  ''																                                              	,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                 	,   ''			 ,  '4'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '46' , 'NZ1_MUATU2' , 'N'	, 14		,  2		, 'Vlr Mt Atu 2'	, 'Vlr Mt Atu 2'	, 'Vlr Mt Atu 2'	, 'Valor At da Multa 2ª'				, 'Valor At da Multa 2ª'					, 'Valor At da Multa 2ª'				, '@E 99,999,999,999.99'	 , ''																                          , X3_UOB  ,  ''				                                                                      ,  ''		  ,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''									  ,  ''				,  ''			,  ''																                                 	,   ''			 ,  '4'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '47' , 'NZ1_FCJUR2'	, 'C'		,  2		,  0		, 'F. Correção'		, 'F. Correcao'		, 'F. Correcao'		, 'Forma Corr Jur 2ª instânc'	, 'Forma Corr Jur 2ª instanc'		, 'Forma Corr Jur 2ª instanc' , ''											 	 , ''																                         	, X3_UOB  ,  ''																                                                	,  ''			,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										, 	''				,  ''			,  ''																                                	,   ''			 ,  '4'		 , 	 'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '48' , 'NZ1_DFCJU2' , 'C'	, 10		,  0		, 'Des Correção'	, 'Des Correcao' , 'Des Correcao'		, 'Forma Correção'							, 'Forma Correcao'								, 'Forma Correcao'							, ''												 , ''																	                        , X3_UOB  , "IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_FCJUR2,'NW7_DESC'),'')"   ,  ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		, 	'S'			,  'V'	  ,  'V'			,  ''				,  ''				,  ''									  	,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_FCJUR2,'NW7_DESC')"	,   ''			 ,  '4'		 , 	 'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '49' , 'NZ1_CCORJ2'	, 'N'		, 14		,  2		, 'Corr Juros 2'	, 'Corr Juros 2'	, 'Corr Juros 2'	, 'Corr Jur 2ª Instancia'			, 'Corr Jur 2ª Instancia'				, 'Corr Jur 2ª Instancia'			, '@E 99,999,999,999.99'	 , ''																	                        , X3_UOB  ,  ''                                                                             ,  ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,   ''			 ,  '4'		 , 	 'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '50' , 'NZ1_CJURJ2' , 'N'	, 14		,  2		, 'Juros Mul 2'		, 'Juros Mul 2'		, 'Juros Mul 2'		, 'Juros Multa 2ª Instância'	, 'Juros Multa 2ª Instancia'		, 'Juros Multa 2ª Instancia'	, '@E 99,999,999,999.99'	 , ''															                         		, X3_UOB  ,  ''																                                                 ,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,   ''			 ,  '4'		 , 	 'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '51' , 'NZ1_JUATU2'	, 'N'		, 14		,  2		, 'Vlr Atu Ju 2'	, 'Vlr Atu Ju 2'	, 'Vlr Atu Ju 2'	, 'Valor Atual Juros 2ª Inst'	, 'Valor Atual Juros 2ª Inst'		, 'Valor Atual Juros 2ª Inst'	, '@E 99,999,999,999.99'	 , ''															                         		,  X3_UOB ,  ''															                                                		,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,   ''			 ,  '4'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '52' , 'NZ1_CFCORT' , 'C'	,  2		,  0		, 'F Correção T'	, 'F Correcao T'	, 'F Correcao T'	, 'Forma Correção Tribunal'		, 'Forma Correcao Tribunal'			, 'Forma Correcao Tribunal'		, ''												 , ''																                          	,  X3_UOB , 	 ''															                                                		,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,   ''			 ,  '5'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '53' , 'NZ1_DFCORT'	, 'C'		, 10		,  0		, 'Des Correção'	, 'Des Correcao'	, 'Des Correcao'	, 'Forma Correção'							, 'Forma Correcao'								, 'Forma Correcao'							, ''												 , ''																	                        ,   X3_UOB , "IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFCORT,'NW7_DESC'),'')" ,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFCORT,'NW7_DESC')"	,   ''			 ,  '5'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '54' , 'NZ1_CCORPT'	, 'N'		, 14		,  2		, 'Correção T'		, 'Correcao T'		, 'Correcao T'		, 'Correção Tribunal'					, 'Correcao Tribunal'						, 'Correcao Tribunal'					, '@E 99,999,999,999.99'	 , ''																	                        ,   X3_UOB , ''																	                                               ,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, ''														                                 			,   ''			 ,  '5'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '55' , 'NZ1_CJURPT'	, 'N'		, 14		,  2		, 'Juros Trib'		, 'Juros Trib'		, 'Juros Trib'		, 'Juros Tribunal'							, 'Juros Tribunal'								, 'Juros Tribunal'							, '@E 99,999,999,999.99'	 , ''																                         	,  X3_UOB ,  ''																                                                	,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, ''																                                	,   ''			 ,  '5'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '56' , 'NZ1_VLRMUT'	, 'N'		, 14		,  2		, 'Vlr Mt Atu T'	, 'Vlr Mt Atu T'	, 'Vlr Mt Atu T'	, 'Valor Atu Multa Tribunal'	, 'Valor Atu Multa Tribunal'		, 'Valor Atu Multa Tribunal'	, '@E 99,999,999,999.99'	 , ''																                         	,  X3_UOB ,  ''													                                                  			,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, ''																                                	,   ''			 ,  '5'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '57' , 'NZ1_TRVLRA' , 'N'	, 14		,  2		, 'Vlr Atu Trib'	, 'Vlr Atu Trib'	, 'Vlr Atu Trib'	, 'Valor Atual do Tribunal'		, 'Valor Atual do Tribunal'			, 'Valor Atual do Tribunal'		, '@E 99,999,999,999.99'	 , ''																                         	,  X3_UOB ,  ''															                                                		,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, ''	                                   														,   ''			 ,  '5'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '58' , 'NZ1_CFMULT'	, 'C'		,  2		,  0		, 'F. Correção'		, 'F. Correcao'		, 'F. Correcao'		, 'Forma Corr Multa Tribunal'	, 'Forma Corr Multa Tribunal'		, 'Forma Corr Multa Tribunal'	, ''												 , ''																	                        ,  X3_UOB ,  ''																                                                	,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, ''																                                	,   ''			 ,  '5'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '59' , 'NZ1_DFMULT' , 'C'	, 10		,  0		, 'Des Correção'	, 'Des Correcao'	, 'Des Correcao'	, 'Forma Correção'							, 'Forma Correcao'								, 'Forma Correcao'							, ''												 , ''													                         				, X3_UOB , "IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFMULT,'NW7_DESC'),'')"   ,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFMULT,'NW7_DESC')"	,   ''			 ,  '5'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '60' , 'NZ1_CCORMT'	, 'N'		, 14		,  2		, 'Corr Multa T'	, 'Corr Multa T'	, 'Corr Multa T'	, 'Correção Multa Tribunal'		, 'Correcao Multa Tribunal'			, 'Correcao Multa Tribunal'		, '@E 99,999,999,999.99'	 , ''																                         	, X3_UOB ,  ''														                                                			,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,   ''			 , 	'5'			 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '61' , 'NZ1_CJURMT'	, 'N'		, 14		,  2		, 'Juros Mult T'	, 'Juros Mult T'	, 'Juros Mult T'	, 'Juros Multa aba Tribunal'	, 'Juros Multa aba Tribunal'		, 'Juros Multa aba Tribunal'	, '@E 99,999,999,999.99'	 , ''							                          										, X3_UOB ,  ''												                                                  				,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''			                                         									,   ''			 ,  '5'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '62' , 'NZ1_MUATT'	, 'N'		, 14		,  2		, 'Vlr Atu Mt T'	, 'Vlr Atu Mt T'	, 'Vlr Atu Mt T'	, 'Valor Atu Multa Tribunal'	, 'Valor Atu Multa Tribunal'		, 'Valor Atu Multa Tribunal'	, '@E 99,999,999,999.99'	 , ''																	                         , X3_UOB ,  ''																	                                               ,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															                                		,   ''			 ,  '5'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '63' , 'NZ1_FCJURT'	, 'C'		,  2		,  0		, 'F. Correção'		, 'F. Correcao'		, 'F. Correcao'		, 'Forma Corr Jur Tribunal'		, 'Forma Corr Jur Tribunal'			, 'Forma Corr Jur Tribunal'		, ''												 , ''																	                         , X3_UOB ,  ''															                                                		,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																	                                ,  ''			 ,  '5'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '64' , 'NZ1_DFCJUT' , 'C'	, 10		,  0		, 'Des Correção'	, 'Des Correcao'	, 'Des Correcao'	, 'Forma Correção'							, 'Forma Correcao'								, 'Forma Correcao'							, ''												 , ''																	                         , X3_UOB , "IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_FCJURT,'NW7_DESC'),'')"   ,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_FCJURT,'NW7_DESC')"	,   ''			 ,  '5'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '65' , 'NZ1_CCORJT'	, 'N'	  , 14		,  2		, 'Corr Juros T'	, 'Corr Juros T'	, 'Corr Juros T'	, 'Correção Juros Tribunal'		, 'Correcao Juros Tribunal'			, 'Correcao Juros Tribunal'		, '@E 99,999,999,999.99'	 , ''																                          	, X3_UOB , ''																                                                  	,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															                                 		,   ''			 ,  '5'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '66' , 'NZ1_CJURJT' , 'N'	, 14		,  2		, 'Juros Mult T'	, 'Juros Mult T'	, 'Juros Mult T'	, 'Juros Multa aba Tribunal'	, 'Juros Multa aba Tribunal'		, 'Juros Multa aba Tribunal'	, '@E 99,999,999,999.99'	 , ''																                         	, X3_UOB , ''                                                                              ,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''										                                 							,   ''			 ,  '5'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '67' , 'NZ1_JUATUT' , 'N'	, 14		,  2		, 'Vlr At Ju Tr' ,  'Vlr At Ju Tr'	, 'Vlr At Ju Tr'	, 'Valor Atu Juros Tribunal'	, 'Valor Atu Juros Tribunal'		, 'Valor Atu Juros Tribunal'	, '@E 99,999,999,999.99'	 , ''																	                        , X3_UOB ,  ''																                                                  	,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															                                		,   ''			 ,  '5'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '68' , 'NZ1_CFCORC' , 'C'	,  2		,  0		, 'F. Correção'	 ,  'F. Correcao'		, 'F. Correcao'		, 'F. Correção Contingência'	, 'F. Correcao Contingencia'		, 'F. Correcao Contingencia'	, ''												 , ''																                         	, X3_UOB ,  ''									                                                       				,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,   ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '69' , 'NZ1_DFCORC'	, 'C'		, 10		,  0		, 'Des Correção' , 'Des Correcao'		, 'Des Correcao'	, 'Forma Correção'							, 'Forma Correcao'								, 'Forma Correcao'							, ''												 , ''																	                        , X3_UOB ,  "IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFCORC,'NW7_DESC'),'')"   ,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFCORC,'NW7_DESC')"	,   ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '70' , 'NZ1_CCORPC'	, 'N'		, 14		,  2		, 'Correção C'		, 'Correcao C'		, 'Correcao C'		, 'Correção Contingência'			, 'Correcao Contingencia'				, 'Correcao Contingencia'			, '@E 99,999,999,999.99'	 , ''																                         	, X3_UOB , ''																                                                  	,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		, 	'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,   ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '71' , 'NZ1_CJURPC'	, 'N'		, 14		,  2		, 'Juros Cont'		, 'Juros Cont'		, 'Juros Cont'		, 'Juros da Contingência'			, 'Juros da Contingencia'				, 'Juros da Contingencia'			, '@E 99,999,999,999.99'	 , ''																	                         , X3_UOB , ''		                                                 															,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															                                		,   ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '72' , 'NZ1_MULATC' , 'N'  , 14		,  2		, 'Vlr Atu Mt C'	, 'Vlr Atu Mt C'	, 'Vlr Atu Mt C'	, 'Valor Atual da Multa Cont' , 'Valor Atual da Multa Cont'	  , 'Valor Atual da Multa Cont' , '@E 99,999,999,999.99' , ''																                          	, X3_UOB ,  ''																	                                               ,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                 	,   ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '73' , 'NZ1_VLCONA' , 'N'	, 14		,  2		, 'Vlr Atual C'		, 'Vlr Atual C'		, 'Vlr Atual C'		, 'Valor Atual Contingencia'	, 'Valor Atual Contingencia'		, 'Valor Atual Contingencia'	, '@E 99,999,999,999.99' ,  ''															                        		, X3_UOB ,  ''																                                                	,   ''		,  0		, Chr(254) + Chr(192) , 	 ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															                                		,   ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '74' , 'NZ1_CFMULC'	, 'C'		,  2		,  0		, 'F. Correção'		, 'F. Correcao'		, 'F. Correcao'		, 'Forma Corr Mul Conti'				, 'Forma Corr Mul Conti'					, 'Forma Corr Mul Conti'				, ''												 ,  ''																	                       , X3_UOB ,  ''																	                                               ,   ''		,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                	,   ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '75' , 'NZ1_DFMULC'	, 'C'		, 10		,  0		, 'Des Correção'	, 'Des Correcao'	, 'Des Correcao'	, 'Forma Correção'							, 'Forma Correcao'								, 'Forma Correcao'							, ''												 ,  ''																	                       , X3_UOB , "IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFMULC,'NW7_DESC'),'')"   ,   ''	  ,  0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFMULC,'NW7_DESC')"	,   ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '76' , 'NZ1_CCORMC' , 'N'	, 14		,  2		, 'Corr Multa C'	, 'Corr Multa C'	, 'Corr Multa C'	, 'Corr Multa Contingência'		, 'Corr Multa Contingencia'			, 'Corr Multa Contingencia'		, '@E 99,999,999,999.99'	 ,  ''																	                       , X3_UOB ,  ''																                                                	,   ''		,   0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															                               	  	,   ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '77' , 'NZ1_CJURMC'	, 'N'		, 14		,  2		, 'Juros Mt C'		, 'Juros Mt C'		, 'Juros Mt C'		, 'Juros Multa Contingência'	, 'Juros Multa Contingencia'		, 'Juros Multa Contingencia'	, '@E 99,999,999,999.99'	 ,  ''																                        	, X3_UOB ,  ''														                                                			,   ''		,   0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																                                 	,   ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '78' , 'NZ1_MUATC'	, 'N'		, 14		,  2		, 'Vlr Atu Mt C'	, 'Vlr Atu Mt C'	, 'Vlr Atu Mt C'	, 'Valor Atual Multa Conting' , 'Valor Atual Multa Conting'		, 'Valor Atual Multa Conting'	, '@E 99,999,999,999.99'		, ''																	                       , X3_UOB ,  ''													                                                				,   ''		,   0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''															                                		,   ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '79' , 'NZ1_FCJURC' , 'C'	,  2		,  0		, 'F. Correção'		, 'F. Correcao'		, 'F. Correcao'		, 'Forma Corr Jur Conting'			,  'Forma Corr Jur Conting'			, 'Forma Corr Jur Conting'			, ''													, ''																                       	, X3_UOB ,  ''													                                                				,   ''		,   0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			,  ''																	                                ,  ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '80' , 'NZ1_DFCJUC' , 'C'	, 10		,  0		, 'Des Correção'	, 'Des Correcao'	, 'Des Correcao'	, 'Forma Correção'							,  'Forma Correcao'								, 'Forma Correcao'							, ''													, ''																                       	, X3_UOB , "IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFMULC,'NW7_DESC'),'')"   ,   ''		,   0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'V'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, "POSICIONE('NW7',1,XFILIAL('NW7')+NZ1->NZ1_CFMULC,'NW7_DESC')"	,   ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '81' , 'NZ1_CCORJC' , 'N'	, 14		,  2		, 'Corr Jur C'		, 'Corr Jur C'		, 'Corr Jur C'		, 'Corr Juros Contingencia'		, 'Corr Juros Contingência'			, 'Corr Juros Contingencia'		, '@E 99,999,999,999.99'		, ''																                       	, X3_UOB ,  ''																	                                               ,   ''		,   0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  '€'			,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, ''														                                 			,   ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '82' , 'NZ1_CJURJC'	, 'N'		, 14		,  2		, 'Juros J C'			, 'Juros J C'			, 'Juros J C'			, 'Juros J Contingência'				, 'Juros J Contingencia'					, 'Juros J Contingencia'				, '@E 99,999,999,999.99'		, ''																                       	, X3_UOB ,  ''															                                                		,   ''		,   0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, ''																	                               ,   ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})
		aAdd(aSX3, {'NZ1' , '83' , 'NZ1_JUATUC'	, 'N'		, 14		,  2		, 'Vlr Atu Ju C'	, 'Vlr Atu Ju C'	, 'Vlr Atu Ju C'	, 'Valor Atual Juros Conting' , 'Valor Atual Juros Conting'		, 'Valor Atual Juros Conting' , '@E 99,999,999,999.99'		, ''																	                       , X3_UOB ,  ''														                                                			,   ''		,   0		, Chr(254) + Chr(192) ,  ''			,  ''				,  'S'		,  'S'			,  'V'		,  'R'			,  ''				,  ''				,  ''											,  ''											,  ''										,  ''					,  ''			, ''																                                	,   ''			 ,  '6'		 ,  'S'		,  ''				,  ''		})

		//aSiX     IND  ,ORD,"CHAVE"                             , "DESCRICAO"	               ,"DESCSPA"                     ,"DESCENG"                   ,"PROPRI","F3"		,"NICKNAME"   ,"SHOWPESQ
		aAdd(aSiX,{"NYZ","1","NYZ_FILIAL+NYZ_CAJURI+NYZ_ANOMES" ,"Cajuri +Ano-Mês"           ,"Cajuri +Ano-Mes"	           ,"Cajuri +Ano-Mes"           ,"S"     ,"" 	   ,""          ,"N"})
		aAdd(aSiX,{"NZ0","1","NZ0_FILIAL+NZ0_CGARAN+NZ0_ANOMES" ,"Garantia + Ano-Mês"        ,"Garantia + Ano-Mês"	         ,"Garantia + Ano-Mês"        ,"S"     ,"" 	   ,""          ,"S"})
		aAdd(aSiX,{"NZ1","1","NZ1_FILIAL+NZ1_CVALOR+NZ1_ANOMES" ,"Cód Valor + Ano-mês"       ,"Cód Valor + Ano-mês"	        ,"Cód Valor + Ano-mês"      ,"S"     ,"" 	   ,""          ,"S"})

		//     	  "X6_FIL"         ,"X6_VAR"     ,"X6_TIPO"  ,"X6_DESCRIC"                                   		  ,"X6_DSCSPA"                                         	,"X6_DSCENG"                                    	  ,"X6_DESC1"                        ,"X6_DSCSPA1"                      ,"X6_DSCENG1"                      ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
		aAdd(aSX6,{xFilial("SX6")   ,"MV_JVLHIST" ,"C"       ,"Indica se serão gravados os valores históricos da"	,"Indica se serão gravados os valores históricos da"	,"Indica se serão gravados os valores históricos da"	,"correção monetária(1=Sim,2=Não)" ,"correção monetária(1=Sim,2=Não)"	,"correção monetária(1=Sim,2=Não)"	,""        ,""          ,""          ,"2"         ,"2"         ,"2"         ,"S"        ,"S" })

		aAdd(aSXA,{"NZ1", "1", "Detalhe"           , "Detalhe"          , "Detalhe"          , "S"})
		aAdd(aSXA,{"NZ1", "2", "Pedidos"           , "Pedidos"          , "Pedidos"          , "S"})
		aAdd(aSXA,{"NZ1", "3", "1ª Instância"      , "1ª Instância"     , "1ª Instância"     , "S"})
		aAdd(aSXA,{"NZ1", "4", "2ª Instância"      , "2ª Instância"     , "2ª Instância"     , "S"})
		aAdd(aSXA,{"NZ1", "5", "Tribunal Superior" , "Tribunal Superior", "Tribunal Superior", "S"})
		aAdd(aSXA,{"NZ1", "6", "Contingência"      , "Contingência"     , "Contingência"     , "S"})

		// {"X9_DOM","X9_IDENT","X9_CDOM"	,"X9_EXPDOM","X9_EXPCDOM"	  ,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
		aAdd(aSX9 ,{"NSZ"   ,"015"		  ,"NYZ"		    ,"NSZ_COD"	,"NYZ_CAJURI"		,"S"		     ,"1"		     ,"N"		      ,""		      ,"S"		      ,"S"})

	ElseIf cAtu == "83"  //"Número de Filial de Origem para geração de relatórios"

		CMPUpdField( "SX3", 2, "NQ3_FILORI", "X3_GRPSXG", '033' )

	ElseIf cAtu == "84"  //"Alteração do grid de processos vinculados, incidentes e relacionados."

		//         {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME"                       ,"X2_NOMESPA"                     ,"X2_NOMEENG"             ,"X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO"                        ,"X2_PYME","X2_MODOUN","X2_MODOEMP","X2_SYSOBJ","X2_USROBJ","X2_POSLGT"}
		aAdd(aSX2, {'NYJ'     , ""			 , ""						,'Unidades'	                      ,'Unidades'		                     ,'Units'			              , ''					, 'C'      ,  0      ,	''		 , 'NYJ_FILIAL+NYJ_COD'	            ,  'S'		  , 	'C'     , 'C'        , ''					,   ''				, 	'1'			 })

		CMPSXField("SX2", "NUZ", "X2_UNICO", "NUZ_FILIAL+NUZ_CTAJUR+NUZ_CAMPO")

		//        {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"                 ,"X3_DESCENG"             ,"X3_PICTURE"         ,"X3_VALID"                                                                                                                        ,"X3_USADO","X3_RELACAO"                                                                                   ,"X3_F3"   ,"X3_NIVEL","X3_RESERV"          ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                              ,"X3_CBOXSPA"                                             ,"X3_CBOXENG"                                        ,"X3_PICTVAR"  ,"X3_WHEN"             ,"X3_INIBRW"                                                                    	,"X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}
		aAdd(aSX3, {'NYJ'				,  '01'	  ,'NYJ_FILIAL' ,  'C'			,   2					 ,  0						 ,'Filial'				 ,'Sucursal'			 ,'Branch'				  ,'Filial do Sistema'					,'Sucursal del Sistema'		   ,'System Branch'							,  ''				          	,  ''																	                                                                                                   , X3_nU    , ''																                                                	                ,  ''				,  1			 ,Chr(132) + Chr(128)  ,  ''			,  ''					 ,  'S'			 ,  'N'			 ,  'A'			,  'R'				 ,  ''					,  ''					 ,  ''														                      			,  ''																	                         , ''																	                     , ''					   ,  ''										 ,  ''																	                                             , '033'				,  ''					,  'S'		 ,  ''					,  ''       ,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '02'		,'NYJ_COD'			,  'C'		  ,  10				 ,  0						 ,'Código'				 ,'Codigo'				 ,'Code'						,'Código da Unidade'					, 'Codigo de la Unidad'	   	 ,'Unit Code'									,  ''				          	, "ExistChav('NYJ',M->NYJ_COD,1)"										                                                                                   , X3_UOB	  , 'GETSXENUM("NYJ","NYJ_COD")'										                                	                ,  ''				,  1			 ,Chr(159) + Chr(192)	,  ''				,  ''					 ,  'S'			 ,  'S'			 ,  'V'			,  'R'				 ,  ''					,  ''					 ,  ''															                     		,  ''																                          	,  ''															                     		, ''					   ,  ''										 ,  ''																                                              	, ''					,  ''					,  'S'			,  ''					,  ''       ,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'			  ,  '03'		,'NYJ_CAJURI' ,  'C'			,  10					 ,  0						 ,'Cód Ass Jur'	 ,'Cod.As.Jur.'	 ,'Leg.Sub.Cd.'		,'Cód do Assunto Jurídico'		, 'Cod. del  Asunto Juridico','Legal Subject Code'				,  ''				    	      , "ExistCpo('NSZ', NYJ_CAJURI,1)"									                                                                                   ,  X3_UOB	  , ''																                                                	                ,  ''			  ,  1		   ,Chr(159) + Chr(192)	,  ''				,  ''				   ,  'S'			 ,  'N'			 ,  'V'			,  'R'				 ,  ''					,  ''					 ,  ''													                     				,  ''													                         				,  ''							                     										, ''					   ,  ''										 ,  ''																	                                              , ''					,  ''					,  'S'			,  ''					,  ''       ,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '04'		,'NYJ_UNIDAD'	,  'C'			,   1					 ,  0						 ,'Unidade'			 ,'Unidad'				 ,'Unit'						,'Unidade'										  , 'Unidad'											 ,'Unit'												,  ''				    	      , 'Pertence("12")'													                     	                                                                     ,  X3_UOB	  , ''									                                  					               			                ,  ''				,  1			 ,Chr(133) + Chr(128)	,  ''				,  ''					 ,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , '1=Matriz;2=Filial'									                  	,  '1=Matriz;2=Sucursal'												             	, '1=Head Office;2=Branch'											         	, ''					   ,  ''										 ,  ''																                                	              ,  ''					,  ''					,  'S'			,  ''					,  ''       ,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '05'		,'NYJ_CCLIEN'	,  'C'			,   6					 ,  0						 ,'Cód Cliente'	 ,'Cod. Cliente' ,'Client Code'		,'Código do cliente'					, 'Codigo del cliente'				 ,'Client Code'								,  '@!'		    	      , 'Vazio().Or.ExistCpo("SA1",M->NYJ_CCLIEN,1)'	      						                                                                     ,  X3_UOB	  , ''																                                                	                , 'SA1NYJ'  ,  1			 ,Chr(158) + Chr(192)  ,  ''			,  'S'				 ,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''															                         	,  ''												                         					, ''										                     							, ''					   ,  ''										 ,  ''																                                	              , '001'			,  ''					,  'S'			,  ''					,  ''       ,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '06'		,'NYJ_LCLIEN' ,  'C'			,   2					 ,  0						 ,'Loja Cliente' ,'Tienda Clien' ,'Cust. Store'		,'Loja Cliente'								, 'Tienda Cliente'						 ,'Customer Store'						,  '@!'		    	      , 'Vazio().Or.(ExistCpo("SA1",M->NYJ_CCLIEN+M->NYJ_LCLIEN,1).And.JVldClRst(M->NYJ_CCLIEN,M->NYJ_LCLIEN).And.J95VGCliUn("NYJ"))'    ,  X3_UOB	  , ''															                                                		                , ''				  ,  1			 ,Chr(158) + Chr(192)	,  ''				,  'S'				 ,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''															                        		,  ''																                         	, ''																                     	, ''					   ,  ''										 ,  ''																	                                              , '002'			,  ''					,  'S'			,  ''					,  ''       ,  'N'			 ,  ''				  ,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '07'		,'NYJ_DCLIEN'	,  'C'			,  40					 ,  0						 ,'Razão Soc'		 ,'Razon social'	,'Comp. Name'		,'Razão Social Cliente'			, 'Razon social Cliente'			 ,'Client Company Name'			,  ''				    	      , ''														                               			                                                                     , X3_UOB	  , 'IIF(!INCLUI, POSICIONE("SA1",1,XFILIAL("SA1")+NYJ->NYJ_CCLIEN+NYJ->NYJ_LCLIEN,"A1_NOME"),"")', ''					,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						, 'S'				 , 'S'				 ,  'V'			,  'V'				 ,  ''					,  ''					 , ''															                        		,  ''																	                        ,  ''																                      	, ''					   ,  ''										 ,  'POSICIONE("SA1",1,XFILIAL("SA1")+NYJ->NYJ_CCLIEN+NYJ->NYJ_LCLIEN,"A1_NOME")', ''					,  ''					,  'S'			,  ''					,  ''       ,  'N'			 ,  ''				  ,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '08'		,'NYJ_NOMEFT'	,  'C'			,  20					 ,  0						 ,'Nome Fantas'	 ,'Nomb Fantas'		,'Trade Name'		,'Nome Fantasia'							, 'Nombre Fantasia'						 , 'Trade Name'								,  ''				    	      , ''														                              			                                                                     , X3_UOB	  , ''	                                                  												                     , ''					,  1			 ,Chr(159) + Chr(128)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																                        	,  ''																	                        ,  ''																	                     , ''					   ,  ''										 ,  ''																                                               	, ''					,  ''					,  'S'			,  ''					,  ''       ,  'N'			 ,  ''				  ,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '09'		,'NYJ_TIPOP'		,  'C'			,   1					 ,  0						 ,'Tipo Pessoa'	 ,'T. Persona'		,'Person Type'	,'Tipo Pessoa'								, 'Tipo Persona'							 , 'Person Type'							,  ''				    	      , 'Pertence("12")'														                                                                                          , X3_UOB	  , ''															                                                                		,  ''					,  1			 ,Chr(159) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , '1=Física;2=Jurídica'													           ,  '1=Fisica;2=Juridica'													          , '1=Individual;2=Legal Entity'											     , ''					   ,  ''										 ,  ''														                                                 	, ''					,  ''					,  'S'			,  ''					,  ''       ,  'N'			 ,  ''				  ,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '10'		,'NYJ_CGC'			,  'C'			,  14					 ,  0						 ,'CNPJ/CPF'			 ,'RCPJ/RCPF'			,'CNPJ/CPF'			,'Cnpj/Cpf da Unidade'				, 'RCPJ/RCPF de la Unidad'		 , 'Unit CNPJ/CPF'						,  ''				    	      , 'Vazio() .OR. CGC(M->NYJ_CGC)'									               	                                                                     , X3_UOB	  , ''																                                                               	,  ''					,  1			 ,Chr(159) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																                        	,  ''																                         	, ''															                     		,'JUR95CGCUN()',  ''										 ,  ''															                                              		, ''					,  ''					,  'S'			,  ''					,  ''       ,  'N'			 ,  ''				  ,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '11'		,'NYJ_CTPSOC'	,  'C'			,   2					 ,  0						 ,'Tp Sociedade' ,'Tp Sociedad'		,'Society Tp.'  ,'Tipo de Sociedade'					, 'Tipo de Sociedad'					 , 'Society Type'							,  ''				    	      , 'Vazio() .or. ExistCpo("SX5","J4"+M->NYJ_CTPSOC)'						                                                                       , X3_UOB	  , ''																                                                                	,  'J4'			,  1			 ,Chr(159) + Chr(192)	,  ''				,  'S'					,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''															                          ,  ''																                         	, ''																	                     ,  ''						 ,  ''										 ,  ''																	                                              , ''					,  ''					,  'S'			,  ''					,  ''       ,  'N'			 ,  ''				  ,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '12'		,'NYJ_DTPSOC' ,  'C'			,  60					 ,  0						 ,'D Sociedade'	 , 'Desc. Soc.'		,'Society Desc'	,'Descrição Tipo Sociedade' , 'Descripcion Tipo Sociedad','Society Type Description',  ''					         , ''																	                                                                                                   , X3_UOB	  , 'IIF( !INCLUI, POSICIONE("SX5",1,XFILIAL("SX5")+"J4"+NYJ->NYJ_CTPSOC,"X5_DESCRI"),"")'        ,  ''				  ,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'V'			,  'V'				 ,  ''					,  ''					 , ''																	                      ,   ''																	                       , ''															                      		,  ''						 ,  ''										 ,  'Posicione("SX5",1,xFilial("SX5")+"J4"+NYJ->NYJ_CTPSOC,"X5_DESCRI")'		      , ''					,  ''					,  'S'			,  ''					,  ''       ,  'N'			 ,  ''				  ,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '13'		,'NYJ_DENOM'		,  'M'			,  10					 ,  0						 ,'Denom. Ante.' , 'Denom. Ante.','Prev Denom.'		,'Denominações Anteriores'		, 'Denominaciones Anteriores','Previous Denominations'		,  ''					         , ''															                              		                                                                     , X3_UOB	  , ''									                         		                       						                ,  ''				,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'N'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																                       	,  ''														                          			, ''															                     		,  ''						 ,  ''										 ,  ''																	                                              , ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '14'		,'NYJ_DTCONS'	,  'D'			,   8					 ,  0						 ,'Data Constit' , 'Fecha Consti','Const Date'		,'Data Constituição'					, 'Fecha Constitucion'				 ,'Constitution Date'				,  ''					         , ''																	                                                                                                   , X3_UOB	  , ''																	                                                               ,  ''					,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																                       	,  ''														                         			, ''																                      	,  ''						 ,  ''										 ,  ''																	                                              , ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '15'		,'NYJ_INSEST'	,  'C'			,  30					 ,  0						 ,'Ins Estadual'	, 'Inscr.Estad.','State Reg.'		,'Inscrição Estadual'				, 'Inscripcion Estadual'			 ,'State Registration'				,  ''					         , ''																                                                                                    	               , X3_UOB	  , ''															                                                  	              	,  ''					,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																	                       ,  ''																                       	, ''															 	                     	,  ''						 ,  ''										 ,  ''															                                               		, ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '16'		,'NYJ_INSMUN'	,  'C'			,  30					 ,  0						 ,'In Municipal'	, 'Inscr.Munic.','City Reg.'		,'Inscrição Municipal'				, 'Inscripcion de Municipio' , 'City Registration'				,  ''					         , ''																                                                                                    	               , X3_UOB	  , ''																	                                                               ,  ''					,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''															                        		,  ''																	                         , ''																                     	,  ''						 ,  ''										 ,  ''																                                              	, ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '17'		,'NYJ_NIRE'		,  'C'			,  30					 ,  0						 ,'NIRE'						, 'NIRE'					, 'NIRE'					,'NIRE'												, 'NIRE'												 , 'NIRE'											,  ''					         , ''													                              		                                                      	  	               , X3_UOB	  , ''																	                                                               ,  ''					,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																	                      ,   ''																                         , ''																                       ,  ''					 ,  ''										 ,  ''																	                                              , ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '18'		,'NYJ_ALVARA' ,  'C'			,  20					 ,  0						 ,'Alvará'					, 'Autorizacion', 'Permit'				,'Alvará'											, 'Autorizacion'							 , 'Permit'										,  ''					         , ''																	                                                                                                   , X3_UOB	  , ''																                                                                 ,  ''				,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																	                      ,   ''														                       			,  ''																	                     ,  ''						 ,  ''										 ,  ''																	                                              , ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '19'		,'NYJ_CNAE'		,  'C'			,   9					 ,  0						 ,'CNAE Princ.'		, 'CNAE Princ.'	, 'Main CNAE'		,'CNAE Principal'							, 'Clas.Nac.Act.Econ.Princ.' , 'Main CNAE'								,  ''					         , 'Vazio() .or. ExistCpo("CC3")'										                                                                                   , X3_UOB	  , ''																                                                               	,  'CC3'			,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																	                      ,   ''																                        	,  ''																                      	,  ''						 ,  ''										 ,  ''																	                                              , ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '20'		,'NYJ_LOGRAD' ,  'C'			,  40					 ,  0						 ,'Logradouro'		, 'Direccion'		, 'Public Area'	,'Logradouro'									, 'Direccion'									 , 'Public Area'							,  ''					         , ''															                                                                                    		               , X3_UOB	  , ''																                                                               	,  ''					,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''															                       		,  ''																                          	,  ''														                     			,  ''						 ,  ''										 ,  ''																	                                              , ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '21'		,'NYJ_LOGNUM'	,  'C'			,  10					 , 	0						 ,'Número'					, 'Numero'				, 'Number'				,'Número do Logradouro'			, 'Numero de la Direccion'		 , 'Public Area Number'			,  ''					         , ''																	                                                                                                   , X3_UOB	  , ''																                                                                	,  ''					,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''															                       		,  ''																                         	,  ''																                     	,  ''						 ,  ''										 ,  ''																                                              	,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '22'		,'NYJ_COMPLE'	,  'C'			,  20					 ,  0						 ,'Complemento'		, 'Inf. Compl.' , 'Complement'	,'Complemento Número Lograd', 'Inform. Complem.Dirección', 'Public Area No. Complem.', ''					         , ''																                                                                                     	               , X3_UOB	  , ''																                                                                	,  ''					,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																	                       ,  ''												                       					,  ''																                      	,  ''						 ,  ''										 ,  ''																                                              	,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '23'		,'NYJ_BAIRRO'	,  'C'			,  30					 ,  0						 ,'Bairro'					, 'Barrio'			  , 'District'		,'Bairro'											, 'Barrio'											 , 'District'									,  ''					         , ''																                                                                                     	               , X3_UOB	  , ''																                                                               	,  ''					,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''															                        		,  ''													                         				,  ''															                      		,  ''						 ,  ''										 ,  ''																                                              	,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '24'		,'NYJ_ESTADO' ,  'C'			,   2					 ,  0						 ,'Estado'					, 'Est/Prov/Reg', 'State'				,'Sigla Estado'								, 'Sigla Est/Prov/Reg'				 , 'State Acronym'						,  ''					         , 'Vazio().Or.ExistCpo("SX5","12"+M->NYJ_ESTADO)'					    	                                                                     , X3_UOB	  , ''													                                                               			,  '12'			  ,  1			 ,Chr(158) + Chr(192)	,  ''				,  'S'					,  'S'			 , 	 'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																                        	,  ''																                         	,  ''																	                     ,  ''						 ,  ''										 ,  ''																                                              	,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '25'		,'NYJ_CMUNIC'	,  'C'			,   5					 ,  0						 ,'Cód. Municíp'	, 'Cod.Est/Prov', 'City Code'		,'Código Município'						, 'Codigo Est/Prov/Reg'			 , 'City Code'								,  ''					         , 'Vazio().Or.ExistCpo("CC2",M->NYJ_ESTADO+M->NYJ_CMUNIC)'			                                                                     , X3_UOB	  , ''																                                                               , 'CC2NYJ'		  ,  1			 ,Chr(158) + Chr(192)	,  ''				,  'S'					,  'S'			 ,   'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																                       	,  ''																	                        ,  ''															                     		,  ''						 ,  ''										 ,  ''																                                               	,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '26'		,'NYJ_DMUNIC' ,  'C'			,  60					 ,  0						 ,'Desc Municíp'	, 'Descr.Munic.', 'City Desc'		,'Descrição Município'				, 'Descripcion Est/Prov/Reg' , 'City Description'				,  ''					         , ''																	                                                                                                   , X3_UOB	  ,'IIF(!INCLUI, POSICIONE("CC2",1,XFILIAL("CC2")+NYJ->NYJ_ESTADO+NYJ->NYJ_CMUNIC,"CC2_MUN"), "")', ''					,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''				  	,  'S'			 ,  'S'			 ,  'V'			,  'V'				 ,  ''					,  ''					 , ''																	                       ,  ''																                       	,  ''																                      	,  ''						 ,  ''										 ,  'Posicione("CC2",1,xFilial("CC2")+NYJ->NYJ_ESTADO+NYJ->NYJ_CMUNIC,"CC2_MUN")',  ''				,  ''				  ,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '27'		,'NYJ_CEP'		  ,  'C'			,   8					 ,  0						 ,'CEP'						, 'Cód. Postal'	, 'Postal Code'	,'CEP'													, 'Código postal'							 , 'Postal Code'							,'@R 99999-999'	      , ''															                               	                                                       	               , X3_UOB	  , ''															                                                                  	, ''					,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																	                       ,  ''																	                       ,  ''												                    					,  ''						 ,  ''										 ,  ''																                                              	,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '28'		,'NYJ_OBS'			,  'M'			,  10					 ,  0						 ,'Observações'		, 'Observac.'		, 'Notes'				,'Observações'								, 'Observaciones'							 , 'Notes'											, ''							      , ''																	                                                                                                   , X3_UOB	  , ''																                                                                	, ''					,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'N'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																	                       ,  ''																	                       ,  ''																                     ,  ''						 ,  ''										 ,  ''																	                                             ,  ''				  ,  ''				,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '29'		,'NYJ_DTABER'	,  'D'			,   8					 ,  0						 ,'Data Abertur'	, 'Fecha Apert.', 'Opening Date','Data Abertura'							, 'Fecha Apertura'						 , 'Opening Date'							, ''							      , ''																	                                                                                                   , X3_UOB	  , ''																	                                                               , ''					,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																                        	,  ''													                          				,  ''																                     	,  ''						 ,  ''										 ,  ''																	                                             ,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '30'		,'NYJ_DTENCE' ,  'D'			,   8					 ,  0						 ,'Data Encerra'	, 'Fecha Final.', 'Closing Date','Data Encerramento'					, 'Fecha Finalizacion'				 , 'Closing Date'							, ''							      , ''																                                                                                    	               , X3_UOB	  , ''																                                                                	, ''					,  1			 ,Chr(158) + Chr(192)	,  ''				,  ''						,  'S'			 , 	'S'				 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																	                       ,  ''																	                       ,  ''																	                   ,  ''						 ,  ''										 ,  ''																	                                             ,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '31'		,'NYJ_DTFGTS' ,  'D'			,   8					 ,  0						 ,'Data FGTS'			, 'Fecha FGTS'	, 'FGTS Date'		 ,'Data Inscrição FGTS'			, 'Fecha Inscripcion FGTS'		 , 'FGTS Registration Date'	, ''							      , ''																	                                                                                                   , X3_UOB	  , ''																                                                                	, ''					,  1			 ,Chr(132) + Chr(128)	,  ''				,  ''						,  'S'			 ,  'N'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''															                        		,  ''																                         	,  ''																                      	,  ''						 ,  ''										 ,  ''																                                              	,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '32'		,'NYJ_DTINSS'	,  'D'			,   8					 ,  0						 ,'Data INSS'			, 'Fecha INSS'	, 'INSS Date'		 ,'Data Inscrição INSS'			, 'Fecha Inscripcion INSS'		 , 'INSS Registration Date'	, ''							      , ''																                                                                                     	               , X3_UOB	  , ''															                                                                		, ''					,  1			 ,Chr(132) + Chr(128)	,  ''				,  ''						,  'S'			 ,  'N'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''															                       		,  ''															                          		,  ''												                      					,  ''						 ,  ''										 ,  ''																                                              	,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '33'		,'NYJ_DTNIRE' ,  'D'			,   8					 ,  0						 ,'Data NIRE'			, 'Fecha NIRE'	, 'NIRE Date'		 ,'Data NIRE'									, 'Fecha NIRE'								 , 'NIRE Date'								, ''							      , ''																	                                                                                                   , X3_UOB	  , ''															                                                                		, ''					,  1			 ,Chr(132) + Chr(128)	,  ''				,  ''						,  'S'			 ,  'N'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''														                        			,  ''															                         		,  ''																	                     ,  ''						 ,  ''										 ,  ''																	                                             ,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '34'		,'NYJ_FGTS'		,  'C'			,  30					 ,  0						 ,'Inscr. FGTS'		, 'Inscr. FGTS'	, 'FGTS Reg.'		 ,'Inscrição FGTS'						, 'Inscripcion FGTS'					 , 'FGTS Registration'				, ''							      , ''																	                                                                                                   , X3_UOB	  , ''															                                                                		, ''					,  1			 ,Chr(132) + Chr(128)	,  ''				,  ''						,  'S'			 ,  'N'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																	                       ,  ''																                        	,  ''																                      	,  ''						 ,  ''										 ,  ''																                                              	,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '35'		,'NYJ_INSS'		,  'C'			,  30					 ,  0						 ,'Inscr. INSS'		, 'Inscr. INSS'	, 'INSS Reg.'		 ,'Inscrição INSS'						, 'Inscripcion INSS'					 , 'INSS Registration'				, ''							      , ''																                                                                                                     , X3_UOB	  , ''														                                                               			, ''					,  1			 ,Chr(132) + Chr(128)	,  ''				,  ''						,  'S'			 ,  'N'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''												                        					,  ''																                         	,  ''															                      		,  ''						 ,  ''										 ,  ''																                                              	,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '36'		,'NYJ_DTCAPI'	,  'D'			,   8					 ,  0						 ,'Data Capital'	, 'Fch Capital' , 'Capital Dt'	 ,'Data Capital'							, 'Fecha Capital'							 , 'Capital Date'							, ''							      , ''																	                                                                                                   , X3_UOB	  , ''														                                                               			, ''					,  1			 ,Chr(132) + Chr(128)	,  ''				,  ''						,  'S'			 ,  'S'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''															                        		,  ''																                         	,  ''															                     		,  ''						 ,  ''										 ,  ''																                                              	,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '37'		,'NYJ_CMOCAP'	,  'C'			,   2					 ,  0						 ,'Cód Moed Cap'	, 'Cod Mon Cap'	 ,'Cap Crcy Cd'	 ,'Código Moeda Capital'			, 'Codigo Moneda Capital'		 , 'Capital Currency Code'		, ''							      , "Vazio().OR.(ExistCpo('CTO',M->NYJ_CMOCAP,1).AND.(JAVLDCAMPO('NYJDETAIL', 'NYJ_CMOCAP', 'CTO', 'CTO_BLOQ', '2' )))"               , X3_UOB	  , ''															                                                               		, 'JURCTO'		,  1			 ,Chr(132) + Chr(128)	,  ''				,  'S'					,  'S'			 , 	 'N'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''															                        		,  ''																                          	,  ''																                      	,  ''						 ,  ''										 ,  ''																                                              	,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '38'		,'NYJ_DMOCAP' ,  'C'			,  10					 ,  0						 ,'Des Moed Cap'	, 'Des Mon Cap'	 ,'Cap Crcy Cd'	 ,'Descrição Moeda Capital'	, 'Descripcion MonedaCapital', 'Capital Currency Desc'		, ''							      , ''																	                                                                                                   , X3_UOB	  , "IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NYJ->NYJ_CMOCAP,'CTO_SIMB'),'')"                 , ''					,  1			 ,Chr(132) + Chr(128)	,  ''				,  ''						,  'S'			 ,  'N'			 ,  'V'			,  'V'				 ,  ''					,  ''					 , ''																                        	,  ''																	                        ,  ''																	                     ,  ''						 ,  ''										 ,  ''																                                              	,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})
		aAdd(aSX3, {'NYJ'				,  '39'		,'NYJ_VLCAPI'	,  'N'			,  12					 ,  2						 ,'Vlr Capital'		, 'Vlr Capital'	 ,'Capital Val'	 ,'Valor Capital'							, 'Valor Capital'							 , 'Capital Value'						, '@E 999,999,999.99' , 'Positivo()'													                                                                                	               , X3_UOB	  , ''														                                                               			, ''					,  1			 ,Chr(132) + Chr(128)	,  ''				,  ''						,  'S'			 ,  'N'			 ,  'A'			,  'R'				 ,  ''					,  ''					 , ''																                        	,  ''														                          			,  ''															                     		,  ''						 ,  ''										 ,  ''																                                              	,  ''					,  ''					,  'S'			,  ''					,  '' 				,  'N'			 ,  ''					,  'N'			  , 	 ''			})

		CMPUpdField("SX3", 2, "NUQ_CCLIEN", "X3_VALID", 'Vazio().Or.(ExistCpo("SA1",M->NUQ_CCLIEN,1))')
		CMPUpdField("SX3", 2, "NUQ_LCLIEN", "X3_VALID", 'Vazio().OR.(ExistCpo("SA1",M->NUQ_CCLIEN+M->NUQ_LCLIEN,1).AND.JVldClRst(M->NUQ_CCLIEN,M->NUQ_LCLIEN).AND.J95VGCliUn())')
		CMPUpdField("SX3", 2, "NUQ_ESTADO", "X3_VALID", 'Vazio().Or.ExistCpo("SX5","12"+M->NUQ_ESTADO)')
		CMPUpdField("SX3", 2, "NUQ_CMUNIC", "X3_VALID", 'Vazio().Or.ExistCpo("CC2",M->NUQ_ESTADO+M->NUQ_CMUNIC)')

		//aSiX    IND  ,ORD,"CHAVE"                             , "DESCRICAO"	               ,"DESCSPA"                     ,"DESCENG"                   ,"PROPRI","F3"		,"NICKNAME"   ,"SHOWPESQ
		aAdd( aSIX, {'NYJ'	,'1',	'NYJ_FILIAL+NYJ_CAJURI+NYJ_COD'			 , 'Cód Ass Jur + Código'			 , 'Cod.As.Jur. + Codigo'				 , 'Leg.Sub.Cd. + Code'				, 'S'			, ''		, ''						, 	'S'			} )
		aAdd( aSIX, {'NYJ' ,'2', 'NYJ_FILIAL+NYJ_COD'									 , 'Código'											 , 'Codigo'												 , 'Code'												, 'S'			, ''		, ''						,  'S'			} )

		//          {"X7_CAMPO"  ,"X7_SEQUENC"," X7_REGRA"                          ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK" ,"X7_ALIAS"	,"X7_ORDEM","X7_CHAVE"                                        ,	"X7_CONDIC"            ,"X7_PROPRI"}
		aAdd( aSX7, {'NYJ_CCLIEN', '001'				,  "''"								                 ,'NYJ_LCLIEN',  'P'			,   ''			,  	''				, 	0				 ,  ''																	                 ,   ''												 , 'S'	  		} )
		aAdd( aSX7, {'NYJ_CCLIEN', '002'				,  "''"								                 ,'NYJ_DCLIEN',  'P'			,   ''			,   ''				,   0				 ,  	''																	               	,   	''												, 'S'	  		} )
		aAdd( aSX7, {'NYJ_CCLIEN', '003'				,  "''"								                 ,'NYJ_NOMEFT',  'P'			, 	''			,   ''				,   0				 ,   ''																             		  ,   	''												, 'S'	  		} )
		aAdd( aSX7, {'NYJ_CCLIEN', '004'				,  "''"								                 ,'NYJ_CGC'		,  'P'			,  ''				,   ''				, 	0				 ,  	''																		              ,   	''												, 'S'	  		} )
		aAdd( aSX7, {'NYJ_CCLIEN', '005'				,  "''"								                 ,'NYJ_TIPOP'	,  'P'			,  ''				,   ''				,  	0				 ,   	''																	             	  ,   	''												, 'S'	  		} )
		aAdd( aSX7, {'NYJ_CCLIEN', '006'				, 'SA1->A1_LOJA'			                 ,'NYJ_LCLIEN',  'P'			, 	'S'			, 	'SA1'			, 	1				 , 	'xFilial("SA1") + M->NYJ_CCLIEN'									  ,   	''												, 'S'	  		} )
		aAdd( aSX7, {'NYJ_CMOCAP', '001'				, 'CTO->CTO_SIMB'			                 ,'NYJ_DMOCAP',  'P'			,  'S'			,  'CTO'			,   1				 ,  "xFilial('CTO')+M->NYJ_CMOCAP"										  ,   	''												, 'S'	  		} )
		aAdd( aSX7, {'NYJ_CMUNIC', '001'				, 'CC2->CC2_MUN'			                 ,'NYJ_DMUNIC',  'P'			,  ''				,  'CC2'			,   1				 ,  'xFilial("CC2") + M->NYJ_ESTADO + M->NYJ_CMUNIC' ,			''												, 'S'	  		} )
		aAdd( aSX7, {'NYJ_CTPSOC', '001'				, 'Tabela("J4",M->NYJ_CTPSOC)'	      ,	'NYJ_DTPSOC',  'P'		,  ''				,  ''					,   0				 ,  ''																	                 	,   	''												, 'S'	  		} )
		aAdd( aSX7, {'NYJ_ESTADO', '001'				, "''"															      , 'NYJ_CMUNIC',  'P'			,  ''				,  ''					,  	0				 ,  	''																		              ,   	'Vazio()'								, 'S'	  		} )
		aAdd( aSX7, {'NYJ_ESTADO', '002'				, "''"															      , 'NYJ_DMUNIC',  'P'			, 	''			,  ''					,  	0				 ,  	''														               				,   	'Vazio()'								, 'S'	  		} )
		aAdd( aSX7, {'NYJ_LCLIEN', '001'				, 'SA1->A1_NOME'									      , 'NYJ_DCLIEN',  'P'			, 	''			,  'SA1'			,  1				 , 	'xFilial("SA1") + M->NYJ_CCLIEN + M->NYJ_LCLIEN'	,    ''												, 'S'	  		} )
		aAdd( aSX7, {'NYJ_LCLIEN', '002'				, 'SA1->A1_NREDUZ'								      , 'NYJ_NOMEFT', 	'P'			, 	''			, 	'SA1'			, 	1				 , 	'xFilial("SA1") + M->NYJ_CCLIEN + M->NYJ_LCLIEN'	,    ''												, 'S'	  		} )
		aAdd( aSX7, {'NYJ_LCLIEN', '003'				, 'SA1->A1_CGC'										      , 'NYJ_CGC'		,  'P'			,  ''				, 	'SA1'			, 	1				 , 	'xFilial("SA1") + M->NYJ_CCLIEN + M->NYJ_LCLIEN'	,    ''												, 'S'	  		} )
		aAdd( aSX7, {'NYJ_LCLIEN', '004'				, 'IIF(SA1->A1_PESSOA=="F","1","2")'	 , 'NYJ_TIPOP', 	'P'			,  ''				, 	'SA1'			, 	1				 , 	'xFilial("SA1") + M->NYJ_CCLIEN + M->NYJ_LCLIEN'	,    	''												, 'S'	  		} )
		aAdd( aSX7, {'NYJ_LCLIEN', '005'				, "''"																     ,'NYJ_DCLIEN',  'P'			, 	''			,  ''					, 	0				 ,  ''															                 			,   	'Vazio()'								, 'S'	  		} )
		aAdd( aSX7, {'NYJ_LCLIEN', '006'				, "''"																	   , 'NYJ_NOMEFT', 'P'			,  ''				,  ''					, 	0				 ,  ''																	                 	,   	'Vazio()'								, 'S'	  		} )
		aAdd( aSX7, {'NYJ_LCLIEN', '007'				, "''"																	   , 	'NYJ_CGC'	 , 'P'			,  ''				,  ''					, 	0				 ,  ''														                 				,   	'Vazio()'								, 'S'	  		} )
		aAdd( aSX7, {'NYJ_LCLIEN', '008'				, "''"																	   , 'NYJ_TIPOP' , 'P'			,  ''				,  ''					, 	0				 , 	''																	                	,   	'Vazio()'								, 'S'	  		} )

		//          {"XB_ALIAS"	,XB_TIPO,XB_SEQ	,XB_COLUNA	, XB_DESCRI"				      ,   "XB_DESCSPA"         ,			"XB_DESCENG"      ,	"XB_CONTEM"       	             }
		aAdd( aSXB, {'CC2NYJ'		, 	'1'	 , 	'01'	, 'DB'			, 'Município Unidades'	 , 'Municipio Unidades'		,  'Unit Cities'				, 	'CC2'			       	             } )
		aAdd( aSXB, {'CC2NYJ'		, 	'2'	 , 	'01'	, '02'			, 'Município'						 , 'Municipio'							, 	'City'								,   ''				       	             } )
		aAdd( aSXB, {'CC2NYJ'		, 	'2'	 , 	'02'	, '03'			, 'Cód IBGE'							 , 'Cod IBGE'								,  'IBGE Code'					,   ''				       	             } )
		aAdd( aSXB, {'CC2NYJ'		, 	'4'	 , 	'01'	, '01'			, 'Município'						 , 'Municipio'							,  'City'								, 	'CC2_MUN'       	             } )
		aAdd( aSXB, {'CC2NYJ'		, 	'4'	 , 	'01'	, '02'			, 'Código IBGE'					 , 'Codigo IBGE'						,  'IBGE Code'					, 	'CC2_CODMUN'		   	             } )
		aAdd( aSXB, {'CC2NYJ'		, 	'4'	 , 	'01'	, '03'			, 'Estado'								 , 'Est/Prov/Reg'						,  'State'								, 	'CC2_EST'			   	             } )
		aAdd( aSXB, {'CC2NYJ'		, 	'4'	 , 	'02'	, '04'			, 'Município'						 , 'Municipio'							,  'City'								, 	'CC2_MUN'			   	             } )
		aAdd( aSXB, {'CC2NYJ'		,   '4' , '02'	, '05'			, 'Cód IBGE'							 , 'Cod IBGE'								,  'IBGE Code'					,  'CC2_CODMUN'		   	             } )
		aAdd( aSXB, {'CC2NYJ'		, 	'4'	 , '02'	, '06'			, 'Estado'								 , 'Est/Prov/Reg'						,  'State'								, 	'CC2_EST'			   	             } )
		aAdd( aSXB, {'CC2NYJ'		, 	'5'	 , '01'	, ''				, ''											 , ''													,  ''											, 	'CC2->CC2_CODMUN'	             } )
		aAdd( aSXB, {'CC2NYJ'		, 	'6'	 , '01'	, ''				, ''											 , ''												  , 	''									  ,  'CC2->CC2_EST==M->NYJ_ESTADO'  } )
		aAdd( aSXB, {'CC3'				,   '1' , '01'	, 'DB'			, 'CNAE'									 , 'CNAE'									  ,  'CNAE'								, 	'CC3'															 } )
		aAdd( aSXB, {'CC3'				,   '2' , '01'	, '01'			, 'Código'								 , 'Codigo'									,  'Code'								, 	''																 } )
		aAdd( aSXB, {'CC3'				,   '2' , '02'	, '02'			, 'Descrição'						 , 'Descripcion'						,  'Description'				, 	''																 } )
		aAdd( aSXB, {'CC3'				, 	'3'	 , '01'	, '01'			, 'Cadastra Novo'				 , 'Incluye Nuevo'					,  'Add New'							,   '01'															 } )
		aAdd( aSXB, {'CC3'			  ,  '4'	 , '01'	, '01'			, 'Código'								 , 'Codigo'									,  'Code'								, 	'CC3_COD'												 } )
		aAdd( aSXB, {'CC3'				,  '4'	 , '01'	, '02'			, 'Descrição'						 , 'Descripcion'						,  'Description'				,  	'CC3_DESC'												 } )
		aAdd( aSXB, {'CC3'			  ,  '4'	 , '02'	, '03'			, 'Descrição'						 , 'Descripcion'						,  'Description'				, 	'CC3_DESC'												 } )
		aAdd( aSXB, {'CC3'				,  '4'	 , '02'	, '04'			, 'Código'								 , 'Codigo'									,  'Code'								,  	'CC3_COD'											 	 } )
		aAdd( aSXB, {'CC3'				, 	'5'	 , '01'	, ''				, ''											 , ''													,  ''											,  'CC3_COD'												 	 } )
		aAdd( aSXB, {'JURCTO'		,  '1'	 , '01'	, 'DB'			, 'Moedas do Jurídico'	 , 'Monedas del Juridico'	,'Currencies of Legal'	, 	'CTO'															 } )
		aAdd( aSXB, {'JURCTO'		,  '2'	 , '01'	, '01'			, 'Moeda'								 , 'Moneda'									,'Currency'							,   ''														 		 } )
		aAdd( aSXB, {'JURCTO'		,  '4'	 , '01'	, '01'			, 'Moeda'								 , 'Moneda'									,'Currency'							,  	'CTO_MOEDA'											 } )
		aAdd( aSXB, {'JURCTO'		,  '4'	 , '01'	, '02'			, 'Símbolo'							 , 'Simbolo'									,'Symbol'								, 	'CTO_SIMB'												 } )
		aAdd( aSXB, {'JURCTO'		,  '4'	 , '01'	, '03'			, 'Descrição'						 , 'Descripcion'						,'Description'					, 	'CTO_DESC'												 } )
		aAdd( aSXB, {'JURCTO'		,  '5'	 , '01'	, ''				, ''											 , ''													,''												, 	'CTO->CTO_MOEDA'								 } )
		aAdd( aSXB, {'JURCTO'		,  '6'	 , '01'	, ''				, ''											 , ''													,''												, 	"CTO->CTO_BLOQ == '2'"					 } )
		aAdd( aSXB, {'NYJNT4'		,  '1'	 , '01'	, 'DB'			, 'Unidade'							 , 'Unidad'									, 'Unit'									,  	'NYJ'												 	  	 } )
		aAdd( aSXB, {'NYJNT4'		,  '2'	 , '01'	, '01'			, 'Código'								 , 'Codigo'									, 'Code'									,  	''																 } )
		aAdd( aSXB, {'NYJNT4'		,  '4'	 , '01'	, '01'		  , 'Código'								 , 'Codigo'									, 'Code'									,  	'NYJ_COD'									 	     } )
		aAdd( aSXB, {'NYJNT4'		,  '4'	 , '01'	, '02'			, 'Unidade'							 , 'Unidad'									, 'Unit'									, 	'NYJ_UNIDAD'											 } )
		aAdd( aSXB, {'NYJNT4'		,  '4'	 , '01'	, '03'			, 'Nome Fantasia'				 , 'Nombre Fantasia'				, 'Trade Name'					, 	'NYJ_NOMEFT'											 } )
		aAdd( aSXB, {'NYJNT4'		,  '4'	 , '01'	, '04'			, 'Tipo Sociedade'			 , 'Tipo Sociedad'					, 'Society Type'				,  'Posicione("SX5",1,xFilial("SX5")+"J4"+NYJ->NYJ_CTPSOC,"X5_DESCRI")'	} )
		aAdd( aSXB, {'NYJNT4'		,  '5'	 , '01'	, ''				, ''											 , ''													, ''											,  'NYJ_COD'																} )
		aAdd( aSXB, {'NYJNT4'		,  '6'	 , '01'	, ''				, ''											 , ''													, ''											,  "(NYJ->NYJ_FILIAL==xFilial('NYJ')).And.(NYJ->NYJ_CAJURI==M->NT4_CAJURI)"	} )
		aAdd( aSXB, {'SA1NYJ'		,  '1'	 , '01'	, 'RE'			, 'Cliente da Unidade'	 , 'Cliente da Unidade'		, 'Unit Customer'				,  'SA1'																	} )
		aAdd( aSXB, {'SA1NYJ'		,  '2'	 , '01'	, '01'			, ''											 , ''													, ''											,  'J095CliNYJ()'															} )
		aAdd( aSXB, {'SA1NYJ'		,  '5'	 , '01'	, ''				, ''											 , ''													, ''											,  'SA1->A1_COD'															} )
		aAdd( aSXB, {'SA1NYJ'		,  '5'	 , '02'	, ''				, ''											 , ''													, ''											, 	'SA1->A1_LOJA'														} )

		//					 {"X9_DOM","X9_IDENT","X9_CDOM"	,"X9_EXPDOM","X9_EXPCDOM"	  ,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
		aAdd( aSX9, {	'NYJ'	 , '001'			, 'NT4'		, 'NYJ_COD'	, 'NT4_CUNIDA'	 ,  'S'			,  '1'				,  'N'				 , 	''					,	'S'				 , 	'S'				 })

	ElseIf cAtu == "85"  //"Cadastro de Sentenças"

		//         {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME"                       ,"X2_NOMESPA"                     ,"X2_NOMEENG"             ,"X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO"                        ,"X2_PYME","X2_MODOUN","X2_MODOEMP","X2_SYSOBJ","X2_USROBJ","X2_POSLGT"}
		aAdd(aSX2, {'NRO'     , ""			 , ""						,'Ato Processual'	                      ,'Acto Procesal'		                     ,'Lawsuit act'			              , ''					, 'C'      ,  0      ,	''		 , 'NRO_FILIAL+NRO_COD'	            ,  'S'		  , 	'C'     , 'C'        , 'JURA051'					,   ''				, 	'1'			 })

		//     		 	   "X6_FIL"         ,"X6_VAR"     ,"X6_TIPO"  ,"X6_DESCRIC"                                   		  ,"X6_DSCSPA"                                         	,"X6_DSCENG"                                    	    ,"X6_DESC1"                                           ,"X6_DSCSPA1"                                       ,"X6_DSCENG1"                                        ,"X6_DESC2"                                ,"X6_DSCSPA2"                              ,"X6_DSCENG2"                             ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
		aAdd(aSX6, {xFilial("SX6")  ,	'MV_JTLATVR'	 , 'C'				,'Informe a tela de valores exibida para atualização','Indica si el sistema abrira la pantalla de valores'	,'Indicates whether system opens the screen of value',', ao cadastrar um andamento como sentença. 1-Valor'	,'de proces. o val. en discusion para actualizacion'	,'process in update discusstion when'							    ,'es do Processo; 2-Valores em Discussão.'	,'al registrar un proceso como sentencia'	 ,'registering ongoing sentence.'						 , 	''					,  ''					 ,  ''					,  'S'				, 	'S'		 })
		aAdd(aSX6, {xFilial("SX6")  , 'MV_JTVRSEN' , 'C'				,'O sistema exibe a mensagem de confirmação para atu',	'Indica si el sistema mostrara el mensaje de conf'		,'Indicates whether system displays a message to'		 ,'alização de valores ao cadastrar um Andamento com'	,'irmacion para actual. de valores al registrar'			,'update values when registering a sentence ongoing'	 ,'Sentença? 1 - Sim; 2 - Não.'								, 'un proceso como sentencia (1=Si;2=No)'	 , '(1=Yes;2=No)'															 ,	'1'					, 	'1'				 , 	'1'					, 	'S'				, 	'S'		 })

		//             {"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM","X9_EXPCDOM","X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE","X9_VINFIL","X9_CHVFOR"}
		aAdd(aSX9, {'NUQ'	 ,	'001'			, 	'NT4'	 , 'NUQ_COD'	 ,'NT4_CINSTA', 	'S'				, 	'1'				, 	'N'				 ,  	''			 , 	'S'				 , 	'S'				 , 	'S'				,    'S'    })
		aAdd(aSX9, {'NWU'	 ,  '001'		, 	'NT4'	 , 'NWU_COD'	 ,'NT4_CCONCE',   'S'			,   '1'			,  'N'				 ,		''			 , 	'S'				 , 	'S'				 , 	'S'				,    'S'    })
		aAdd(aSX9, {'NXY'	 ,  '001'		,   'NT4' , 'NXY_COD' ,'NT4_CADITI',  	'S'				,  	'1'				, 	'N'				 ,  	''			 , 	'S'				 , 	'S'				 , 	'S'				,    'S'    })
		aAdd(aSX9, {'NYJ'	 , 	'001'			, 	'NT4'	 , 	'NYJ_COD' ,'NT4_CUNIDA', 	'S'				, 	'1'				, 	'N'				 ,  	''			 , 	'S'				 , 	'S'				 , 	'S'				,    'S'    })

		//             {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"              ,"X3_DESCENG"              ,"X3_PICTURE","X3_VALID"                                                     ,"X3_USADO","X3_RELACAO"                                                                   ,"X3_F3"   ,"X3_NIVEL","X3_RESERV"          ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                              ,"X3_CBOXSPA"                                             ,"X3_CBOXENG"                                        ,"X3_PICTVAR","X3_WHEN"             ,"X3_INIBRW"                                                     	,"X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}
		aAdd(aSX3, {'NT4'				 ,  '45'			,'NT4_CINSTA'	, 'C'			 ,  10					,   0					 ,'Cód Instânci' ,'Cod Instanci' ,'Instance Cod'	,'Código da Instância'	     ,'Código de Instância'	    ,'Instance Code'	          ,  ''					 ,"Vazio().Or.ExistCpo('NUQ',M->NT4_CAJURI+M->NT4_CINSTA,5)"			,  X3_UOB  ,  ''				                                                                    , 'NUQNT4'	,  1				 ,Chr(132) + Chr(128)	,  ''				,   ''				 ,  ''				 ,  'N'			 ,  'A'			,   'R'			 ,   ''				,   ''				 ,   ''		                                              ,  ''					                                            ,    ''				                                        ,   ''				 ,   ''	             	,   ''				                                                     	,  ''					,  ''				 ,   'S'		 ,  ''				 , 	 ''				 , 'N'				 ,   ''				, 	'N'			 ,   ''    })
		aAdd(aSX3, {'NT4'				 ,  '46'			,'NT4_CADITI'	, 'C'			 ,  10					,   0					 ,'Cód Aditivo'		,'Cod Aditivo'	,'Aditive Code'	,'Código do aditivo'		     ,'Codigo de aditivo'		    ,'Aditive Code'		          ,  ''					 ,"Vazio().Or.ExistCpo('NXY',M->NT4_CADITI+M->NT4_CAJURI,2)"			,  X3_UOB  ,  ''				                                                                    , 'NXYNT4'	,  1				 ,Chr(132) + Chr(128)	,  ''				,   ''				 ,  ''		     ,  'N'			 ,  'A'			,   'R'			 ,   ''				,   ''				 ,   ''		                                              ,  ''					                                            ,    ''				                                        ,   ''				 ,   ''		             ,   ''				                                                     	,  ''					,  ''				 ,   'S'		 ,  ''				 ,  ''				 , 'N'				 ,   ''				,  'N'			 ,   ''    })
		aAdd(aSX3, {'NT4'				 ,  '47'			,'NT4_CUNIDA' , 'C'			 ,  10					,   0					 ,'Cód Unidade'		,'Cod Unidad'		,'Unit Code'			,'Código da unidade'		     ,'Codigo de unidad'			    ,'Unit Code'				        ,  ''					 ,"Vazio().Or.ExistCpo('NYJ',M->NT4_CAJURI+M->NT4_CUNIDA,1)"			,  X3_UOB  ,  ''				                                                                    , 'NYJNT4'	,  1				 ,Chr(132) + Chr(128)	,  ''				,   ''				 ,  ''				 , 	 'N'			 ,  'A'			,   'R'			 ,   ''				,   ''				 ,   ''		                                              ,  ''					                                            ,    ''				                                        ,   ''				 ,   ''		             ,   ''				                                                     	,  ''					,  ''				 ,   'S'		 ,  ''				 ,  ''				 , 'N'				 ,   ''				,  'N'			 ,   ''    })
		aAdd(aSX3, {'NT4'				 ,  '48'			,'NT4_CCONCE'	, 'C'			 ,  10					,   0					 ,'Cód Concessa'	,'Cod Conces'		,'Conces Code'	,'Código da concessão'	     ,'Codigo de concesion'	    ,'Concession Code'         ,  ''				   ,"Vazio().Or.ExistCpo('NWU',M->NT4_CAJURI+M->NT4_CCONCE,2)"			,  X3_UOB  ,  ''				                                                                    , 'NWUNT4'	,  1				 ,Chr(132) + Chr(128)	,  ''				,   ''				 ,  ''				 ,  'N'			 ,  'A'			,   'R'			 ,   ''				,   ''				 ,   ''		                                              ,  ''					                                            , 		 ''				                                        ,   ''				 ,   ''		             ,   ''				                                                     	,  ''					,  ''				 ,   'S'		 ,  ''				 ,  ''				 , 'N'				 ,   ''				,  'N'			 ,   ''    })
		aAdd(aSX3, {'NRO'				 ,  '09'			,'NRO_CCLASS' , 'C'			 ,   1				  ,   0				 ,'Classificac.'	,'Clasificac.'	,'Classificat'	,'Classificação do ato'     ,'Clasificacion del acto'	 ,'Act Classification'	     ,  ''					 ,"Vazio().Or.Pertence('123')"											                ,  X3_UOB  ,  ''				                                                                    , ''				,  1				 ,Chr(132) + Chr(128)	,  ''				,   ''				 ,  ''				 ,  'N'			 ,  'A'			,   'R'			 ,   ''				,   ''				 , '1=Favorável;2=Desfavorável;3=Parcialmente Favorável' , '1=Favorable;2=Desfavorable;3=Parcialmente Favorable'	, '1=Favorable;2=Disfavorable;3=Partially Favorable'	 ,   ''				 , "M->NRO_TIPO == '1'" ,  ''				                                                     	,  ''					,  ''				 ,   'S'		 ,  ''				 ,  ''				 , 'N'				 ,   ''				,  'N'			 ,   ''    })
		aAdd(aSX3, {'NRO'				 ,  '10'			,'NRO_CDECIS'	, 'C'			 ,   3					,   0					 ,'Cód Decisão'		,'Cod Decision'	,'Decision Cod'	,'Código da decisão'		     ,'Codigo de la decision'		 ,'Decision Code'				     ,  ''					 ,"Vazio().Or.ExistCpo('NQQ',M->NRO_CDECIS,1)"					        		,  X3_UOB  ,  ''				                                                                    , 'NQQ'			,  1				 ,Chr(132) + Chr(128)	,  ''				,   'S'			 ,  ''				 ,  'N'			 ,  'A'			,   'R'			 ,   ''				,   ''				 ,  ''																                       	, ''																                       	, ''																                     	,  ''					 , "M->NRO_TIPO == '1'" ,  ''			                                                       	,  ''					,  ''				 ,   'S'		 ,  ''				 ,  ''				 , 'N'				 ,   ''				,  'N'			 ,   ''    })
		aAdd(aSX3, {'NRO'				 ,  '11'			,'NRO_DDECIS'	, 'C'			 ,  50					,   0					 ,'Desc Decisão'	,'Desc Decisio'	,'Decision Des' ,'Descrição da decisão'     ,'Descripcion de decision' ,'Decision Description'    ,  ''					 , ''															                                		,  X3_UOB  , "IF(!INCLUI,POSICIONE('NQQ',1,XFILIAL('NQQ')+NRO->NRO_CDECIS,'NQQ_DESC'),'')" , ''				,  1				 ,Chr(132) + Chr(128)	,  ''				,   ''				 ,  ''				 ,  'N'			 ,  'V'			,   'V'			 ,   ''				,   ''				 ,  ''														                        			, ''																                        	, ''																	                     ,  ''					 , ''											 , "Posicione('NQQ',1,xFilial('NQQ')+NRO->NRO_CDECIS,'NQQ_DESC')"	,  ''					,  ''				 ,   'S'		 ,  ''				 ,  ''				 , 'N'				 ,   ''				,  'N'			 ,   ''    })
		aAdd(aSX3, {'NUQ'				 ,  '53'			,'NUQ_CCLASS'	, 'C'			 ,   1					,   0					 ,'Classificac.'	,'Clasificac.'	,'Classificat'	,'Classificação da decisão' ,'Clasificacion de decision','Decision Classification'	,  ''					 ,"Vazio().Or.Pertence('123')"									                		,  X3_UOB  , ''																	                                               , ''				,  1				 ,Chr(132) + Chr(192)  ,  ''			,   ''				 ,  ''				 ,  'N'			 ,  'A'			,   'R'			 ,   ''				,   ''				 ,  '1=Favorável;2=Desfavorável;3=Parcialmente Favorável'	, '1=Favorable;2=Desfavorable;3=Parcialmente Favorable'	, '1=Favorable;2=Disfavorable;3=Partially Favorable'		,  ''					 , ''											 ,  ''																	                               ,   ''				,  ''				 ,   'S'		 ,  ''				 ,  ''				 , 'N'				 ,   ''				,  'N'			 ,   ''    })

		CMPUpdField("SX3", 2, "NT9_CEMPCL", "X3_VALID", 'Vazio() .Or. (J95VldNT9("NT9_CEMPCL") .And. JA105VLCLI())')
		CMPUpdField("SX3", 2, "NT9_LOJACL", "X3_VALID", 'Vazio() .Or. J95VldNT9("NT9_LOJACL")')
		CMPUpdField("SX3", 2, "NUV_CMOTIV", "X3_OBRIGAT", "€" )//UPD 97 EXCLUIDO - "Alteração no campo NUV_CMOTIV - ALTER. PROCESSOS ENCERRADOS"

		//             {"X7_CAMPO"   ,"X7_SEQUENC","X7_REGRA"       ,"X7_CDOMIN"  ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"                      ,"X7_CONDIC","X7_PROPRI"}
		aAdd(aSX7, {'NRO_CDECIS' , '001'				,'NQQ->NQQ_DESC'  ,'NRO_DDECIS'	 , 'P'			, 'S'			 , 'NQQ'			,   1				 , "xFilial('NQQ')+M->NRO_CDECIS"	 , 	''				, 'S'					})

		//             {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"         ,"XB_DESCSPA"           ,"XB_DESCENG"            ,"XB_CONTEM"   }
		aAdd(aSXB, {'NUQNT4'		,  '1'		 , '01'	 , 'DB'			 , 'Instâncias'	    	 , 'Instancias'          , 'Instances'	            , 'NUQ'			                                                                                                                                        	 })
		aAdd(aSXB, {'NUQNT4'		,  '2'		 , '01'	 , '01'			 , 'Código'				     , 'Código'			          , 'Code'				          , 	''			    	                                                                                                                                     	})
		aAdd(aSXB, {'NUQNT4'		,  '4'		 , '01'	 , '01'			 , 'Código'				     , 'Código'			          , 'Code'				          , 'NUQ_COD'   	                                                                                                                                     	})
		aAdd(aSXB, {'NUQNT4'		,  '4'		 , '01'	 , '02'			 , 'Instância Atual'	  , 'Instancia Actual'	   , 'Current Instance'	   , 'NUQ_INSATU'	                                                                                                                                    	 })
		aAdd(aSXB, {'NUQNT4'		,  '4'		 , '01'	 , '03'			 , 'Instância'				  , 'Instância'					   , 'Instance'						   , 'NUQ_INSTAN'	                                                                                                                                    	 })
		aAdd(aSXB, {'NUQNT4'		,  '4'		 , '01'	 , '04'			 , 'Número Processo'	  , 'Numero Proceso'		   , 'Process Number'		   , 'NUQ_NUMPRO'	                                                                                                                                     	})
		aAdd(aSXB, {'NUQNT4'		,  '4'		 , '01'	 , '05'			 , 'Natureza Tipo Acão', 'Modalidad Tp Accion'	, 'Action Type Class'   ,	"Posicione('NQ1',1,xFilial('NQ1')+NUQ->NUQ_CNATUR,'NQ1_DESC')"	                                                                                  	 })
		aAdd(aSXB, {'NUQNT4'		,  '4'		 , '01'	 , '06'			 , 'Descrição Comarca'	, 'Descripcion Comarca'	, 'District Description', 	"Posicione('NQ6',1,xFilial('NQ6')+NUQ->NUQ_CCOMAR,'NQ6_DESC')"	                                                                                   	})
		aAdd(aSXB, {'NUQNT4'		,  '5'		 , '01'	 , ''					 , ''											, ''												, ''												, 'NUQ_COD'														                             	                                                                                   	})
		aAdd(aSXB, {'NUQNT4'		,  '6'		 , '01'	 , ''					 , ''											, ''												, ''												, "(NUQ->NUQ_FILIAL==xFilial('NUQ')).And.(NUQ->NUQ_CAJURI==M->NT4_CAJURI)"	                                                                        	})
		aAdd(aSXB, {'NWUNT4'		,  '1'		 , '01'	 , 'DB'			 , 'Concessões'					, 'Concesiones'						, 'Concessions'						, 'NWU'																                                        	                                                                        	})
		aAdd(aSXB, {'NWUNT4'		,  '2'		 , '01'	 , '01'			 , 'Código'							, 'Codigo'									, 'Code'										, ''															                                         			                                                                        	})
		aAdd(aSXB, {'NWUNT4'		,  '4'		 , '01'	 , '01'			 , 'Código'							, 'Codigo'									, 'Code'										, 'NWU_COD'															                                                                                                               	})
		aAdd(aSXB, {'NWUNT4'		,  '4'		 , '01'	 , '02'			 , 'Gênero'							, 'Genero'									, 'Code'										, 'POSICIONE(' + DUPLAS  + 'NWV' + DUPLAS  + ',1,xFilial(' + SIMPLES + 'NWV' + SIMPLES + ')+NWU->NWU_CGENER,' + DUPLAS  + 'NWV_DESC' + DUPLAS  + ')' })
		aAdd(aSXB, {'NWUNT4'		,  '4'		 , '01'	 , '03'			 , 'Espécie'							, 'Especie'								, 'Type'										, 'POSICIONE(' + DUPLAS  + 'NWX' + DUPLAS  + ',1,xFilial(' + SIMPLES + 'NWX' + SIMPLES + ')+NWU->NWU_CESPEC,' + DUPLAS  + 'NWX_DESC' + DUPLAS  + ')' })
		aAdd(aSXB, {'NWUNT4'		,  '4'		 , '01'	 , '04'			 , 'Área'								, 'Area'										, 'Area'										,	'POSICIONE(' + DUPLAS  + 'NWY' + DUPLAS  + ',1, xFilial(' + SIMPLES + 'NWY' + SIMPLES + ')+NWU->NWU_CAREA,' + DUPLAS  + 'NWY_DESC' + DUPLAS  + ')' })
		aAdd(aSXB, {'NWUNT4'		,  '4'		 , '01'	 , '05'			 , 'Número do Contrato', 'Numero del Contrato'	, 'Contract Number'				, 'NWU_NUM'													                                                                                                               			})
		aAdd(aSXB, {'NWUNT4'		,  '5'		 , '01'	 , ''					 , ''											, ''												, ''												, 'NWU_COD'																                                                                                                              })
		aAdd(aSXB, {'NWUNT4'		,  '6'		 , '01'	 , ''					 , ''											, ''												, ''												, "(NWU->NWU_FILIAL==xFilial('NWU')).And.(NWU->NWU_CAJURI==M->NT4_CAJURI)"	                                                                         })
		aAdd(aSXB, {'NXYNT4'		, 	'1'		 , '01'	 , 'DB'			 , 'Aditivos'						, 'Adicionales'						, 'Amendments'						, 'NXY'																	                                                                                                                })
		aAdd(aSXB, {'NXYNT4'		, 	'2'		 , '01'	 , '01'			 , 'Código'							, 'Codigo'									, 'Code'										, ''															                                                                                                                   			})
		aAdd(aSXB, {'NXYNT4'		,  '4'		 , '01'	 , '01'			 , 'Código'							, 'Codigo'									, 'Code'										, 'NXY_COD'													                                                                                                               			})
		aAdd(aSXB, {'NXYNT4'		,  '4'		 , '01'	 , '02'			 , 'Aditivo'							, 'Adicionales'						, 'Code'										, 'NXY_ADITIV'														                                                                                                              	})
		aAdd(aSXB, {'NXYNT4'		,  '4'		 , '01'	 , '03'			 , 'Tipo do Aditivo'		, 'Tipo de  Adicional'		, 'Amendment Type'				, 'POSICIONE(' + SIMPLES + 'NXZ' + SIMPLES + ',1,XFILIAL(' + DUPLAS  + 'NXZ' + DUPLAS  + ')+NXY->NXY_CTIPO,' + SIMPLES + 'NXZ_DESC' + SIMPLES + ')'  })
		aAdd(aSXB, {'NXYNT4'		,  '4'		 , '01'	 , '04'			 , 'Número do Contrato', 'Numero del Contrato'	, 'Contract Number'				, 'NXY_NUMCON'															                                                                                                             })
		aAdd(aSXB, {'NXYNT4'		,  '5'		 , '01'	 , ''					 , ''											, ''												, ''												, 'NXY_COD'															                                                                                                                })
		aAdd(aSXB, {'NXYNT4'		,  '6'		 , '01'	 , ''					 , ''											, ''												, ''												, "(NXY->NXY_FILIAL==xFilial('NXY')).And.(NXY->NXY_CAJURI==M->NT4_CAJURI)"	                                                                          })
		aAdd(aSXB, {'NYJNT4'		,  '1'		 , '01'	 , 'DB'			 , 'Unidade'							, 'Unidad'									, 'Unit'										, 'NYJ'																                                                                                                                	})
		aAdd(aSXB, {'NYJNT4'		,  '2'		 , '01'	 , '01'			 , 'Código'							, 'Codigo'									, 'Code'										, ''																                                                                                                                   		})
		aAdd(aSXB, {'NYJNT4'		, 	'4'		 , '01'	 , '01'			 , 'Código'							, 'Codigo'									, 'Code'										, 'NYJ_COD'												                                                                                                               				})
		aAdd(aSXB, {'NYJNT4'		,  '4'	 	 , '01'	 , '02'			 , 'Unidade'							, 'Unidad'									, 'Unit'										, 'NYJ_UNIDAD'														                                                                                                              	})
		aAdd(aSXB, {'NYJNT4'		, 	'4'	   , 	'01'	 , '03'			 , 'Nome Fantasia'			, 'Nombre Fantasia'				, 'Trade Name'						, 'NYJ_NOMEFT'											                                                                                                             				})
		aAdd(aSXB, {'NYJNT4'		, 	'4'		 , 	'01'	 , '04'			 , 'Tipo Sociedade'		  , 'Tipo Sociedad'					, 'Society Type'					, 'Posicione("SX5",1,xFilial("SX5")+"J4"+NYJ->NYJ_CTPSOC,"X5_DESCRI")'	                                                                             })
		aAdd(aSXB, {'NYJNT4'		,  '5'		 ,  '01'	 , ''					 , ''											, ''												, ''												, 'NYJ_COD'														                                                                                                               		})
		aAdd(aSXB, {'NYJNT4'		, 	'6'		 , 	'01'	 , ''					 , ''											, ''												, ''												, "(NYJ->NYJ_FILIAL==xFilial('NYJ')).And.(NYJ->NYJ_CAJURI==M->NT4_CAJURI)"	                                                                          })

		//aSiX      IND  , ORD ,"CHAVE"                         ,"DESCRICAO"	         ,"DESCSPA"            ,"DESCENG"            ,"PROPRI","F3","NICKNAME","SHOWPESQ
		aAdd(aSiX,{"NWU" , "2" ,"NWU_FILIAL+NWU_CAJURI+NWU_COD"	,"Cód Ass Jur + Codigo","Cod As Jur + Codigo","Legal Sub.Cd + Code","S"     ,""  ,""        ,"S"})

	ElseIf cAtu == "86"  // "Inicializador Padrao Cod e Loja Fornecedor Correspondente"

		CMPUpdField( "SX3", 2, "NSU_CFORNE", "X3_RELACAO", "IIf(IsInCallStack('JURA162'), M->NUQ_CCORRE,'')" )
		CMPUpdField( "SX3", 2, "NSU_LFORNE", "X3_RELACAO", "IIf(IsInCallStack('JURA162'), M->NUQ_LCORRE,'')" )

	ElseIf cAtu == "87"  // "Ajuste de campos na alteração de Despesas/Honorários do Processo."

		CMPUpdField( "SX3", 2, "NT3_CMOEDA", "X3_WHEN", "JurLAltera('NT3')" )
		CMPUpdField( "SX3", 2, "NT3_CTPDES", "X3_WHEN", "JurLAltera('NT3')" )

	ElseIf cAtu == "88"  //"Cadastro de Liminar"

		//         {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                 ,"X3_DESCSPA"                 ,"X3_DESCENG"                 ,"X3_PICTURE","X3_VALID"                     ,"X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"         ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                              ,"X3_CBOXSPA"                                             ,"X3_CBOXENG"                                        ,"X3_PICTVAR","X3_WHEN"             ,"X3_INIBRW"                                                     	,"X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}
		aAdd(aSX3, {'NRO'       , '12'     ,'NRO_CSTATL' , 'C'     , 1          , 0           , 'Status'      , 'Estatus'     , 'Status'      , 'Status Liminar'            , 'Estatus Fallo Preliminar'  , 'Liminar Status'            , ''         , 'Vazio().Or.Pertence("123")'  , X3_UOB   , ''         , ''    , 1        ,Chr(132) + Chr(128) , ''       , ''					 ,  'S'			,  'N'				,  'A'				,  'R'				 ,  ''					,  ''					, '1=Deferido;2=Revogado;3=Indeferido'									    , '1=Deferido;2=Revocado;3=Denegado'									        , '1=Deferred;2=Revoked;3=Dismissed'								  	,  ''					, "M->NRO_TIPO == '2'"	 ,  ''																                                	,   ''				,  ''					,  'S'		 ,   ''				, ''					,  'N'			 ,  ''					,  'N'				,	 ''     })
		aAdd(aSX3, {'NSZ'       , 'M0'     ,'NSZ_CSTATL' , 'C'     , 1          , 0           , 'Status'      , 'Estatus'     , 'Status'      , 'Status Liminar'            , 'Estatus Fallo Preliminar'  , 'Liminar Status'            , ''         , 'Vazio().Or.Pertence("123")'  , X3_UOB   , ''         , ''    , 1        ,Chr(132) + Chr(192) , ''       , ''					 ,  'S'			,  'N'				,  'A'				,  'R'				 ,  ''					,  ''					, '1=Vigor;2=Revogado;3=Indeferido'										    , '1=Vigor;2=Revocado;3=Denegado'										        , '1=Force;2=Revoked;3=Dismissed'							    			,  ''					,  ''												, ''																	                                ,   ''				,  '4'				,  'S'		 ,   ''				, ''					,  'N'			 ,  ''					,  'N'				,	 ''     })
		aAdd(aSX3, {'NSZ'       , 'M1'     ,'NSZ_CSITUL' , 'C'     , 1          , 0           , 'Situação'    , 'Situación'   , 'Status'      , 'Situação Liminar'          , 'Situacion Fallo Prelimina' , 'Injunction Status'         , ''         , 'Vazio().Or.Pertence("12")'   , X3_UOB   , ''         , ''    , 1        ,Chr(132) + Chr(128) , ''       , ''					 ,  'S'			,  'N'				,  'A'				,  'R'				 ,  ''					,  ''					, '1=Específica;2=Genérica'												         ,  '1=Específica;2=Genérica'												          , '1=Specific;2=Generic'											          	,  ''					,  ''												, ''																                                 	,    ''			,  '4'				,  'S'		 ,   ''				, ''					,  'N'			 ,  ''					,  'N'				,	 ''     })
		aAdd(aSX3, {'NSZ'       , 'M2'     ,'NSZ_DTINLI' , 'D'     , 8          , 0           , 'Dt Início'   , 'Fch Inicio'  , 'Start Date'  , 'Data Início Liminar'       , 'Fecha Inicio Fallo Prelim' , 'Injunction Start Date'     , ''         , ''                            , X3_UOB   , ''         , ''    , 1        ,Chr(132) + Chr(128) , ''       , ''					 ,  'S'			,  'N'				,  'A'				,  'R'				 ,  ''					,  ''					, ''																                        	,  ''																                           	, ''																	                   ,  ''					,  ''												, ''																	                                ,    ''			,  '4'				,  'S'		 ,   ''				, ''					,  'N'			 ,  ''					,  'N'				,	 ''     })
		aAdd(aSX3, {'NSZ'       , 'M3'     ,'NSZ_DTFILI' , 'D'     , 8          , 0           , 'Dt Término'  , 'Fch Termino' , 'End Date'    , 'Dt Término Liminar'        , 'Fch Termino Fallo Prelim'  , 'Injunction End Date'       , ''         , ''                            , X3_UOB   , ''         , ''    , 1        ,Chr(132) + Chr(128) , ''       , ''					 ,  'S'			,  'N'				,  'A'				,  'R'				 ,  ''					,  ''					, ''																                        	,  ''																	                          , ''																	                   ,  ''					,  ''												, ''																	                                ,    ''			,  '4'				,  'S'		 ,   ''				, ''					,  'N'			 ,  ''					,  'N'				,	 ''     })
		aAdd(aSX3, {'NSZ'       , 'M4'     ,'NSZ_OBSLIV' , 'M'     , 10         , 0           , 'Obs Vigor'   , 'Obs Vigor'   , 'Effect. Note', 'Observação Liminar Vigor'  , 'Observ. Fallo Prel. Vigor' , 'Effective Injunction Note' , ''         , ''                            , X3_UOB   , ''         , ''    , 1        ,Chr(132) + Chr(128) , ''       , ''					 ,  'S'			,  'N'				,  'A'				,  'R'				 ,  ''					,  ''					, ''																                       	,  ''																                           	,  ''																	                   ,  ''					,  ''												, ''																	                                ,    ''		  ,  '4'				,  'S'		 ,   ''				, ''					,  'N'			 ,  ''					,  'N'				,	 ''     })
		aAdd(aSX3, {'NSZ'       , 'M5'     ,'NSZ_OBSLIR' , 'M'     , 10         , 0           , 'Obs Revogada', 'Obs Revocada', 'Revoked Note', 'Observac Liminar Revogada' , 'Observ. Fallo Prel. Rev.'  , 'Revoked Injunction Note'   , ''         , ''                            , X3_UOB   , ''         , ''    , 1        ,Chr(132) + Chr(128) , ''       , ''					 ,  'S'			,  'N'				,  'A'				,  'R'				 ,  ''					,  ''					, ''																	                       ,  ''																	                        ,   ''															                  		,  ''					,  ''												, ''																                                 	,    ''			,  '4'				,  'S'		 ,   ''				, ''					,  'N'			 ,  ''					,  'N'				,	 ''     })

		//    		 	 "X6_FIL"         ,"X6_VAR"     ,"X6_TIPO"  ,"X6_DESCRIC"                                   		  ,"X6_DSCSPA"                                         	,"X6_DSCENG"                                    	    ,"X6_DESC1"                                           ,"X6_DSCSPA1"                                       ,"X6_DSCENG1"                                        ,"X6_DESC2"                                ,"X6_DSCSPA2"                                        ,"X6_DSCENG2"                                    ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
		aAdd(aSX6, {xFilial("SX6")   , 'MV_JATLIMI', 	'C'				,'Exibe mensagem para confirmar a atualização dos ca','Indica si el sistema mostrara el mensaje de confir'	,'Indicates if a confirmation message is displayed'	 ,'mpos, ao cadastrar um andamento como liminar? 1-Si'	 ,'mac. para actual. de campos de prelim. al'					,'to update preliminary order fields when registerin','m; 2-Não'																     ,'registrar un proceso como preliminar (1=Si; 2=No)'	,'g a stage as a preliminary order (1=Yes;2=No)'	,	'1'					 ,  ''				, 	''					 , 	'S'				, 	'S'			})

		aAdd(aSXA,{"NSZ", "4", "Liminar"   , "Liminar"   , "Liminar"   , "S"})

		CMPSXField("SX2", "NUZ", "X2_UNICO", "NUZ_FILIAL+NUZ_CTAJUR+NUZ_CAMPO")

	ElseIf cAtu == "89"  //"Cadastro de Acordos"

		//         {"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM"                   ,"X9_EXPCDOM"                       ,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE","X9_VINFIL","X9_CHVFOR"}
		aAdd(aSX9, {'CTO'   , '012'    , 'NYP'   ,'CTO_MOEDA'                   ,'NYP_CMOEDA'                       , 'S'       , '1'       , 'N'        , ''         , 'S'       , 'S'       , 'N'       , 'N'       } )
		aAdd(aSX9, {'NRB'   , '009'    , 'NYL'   ,'NRB_COD'                     ,'NYL_CAREA'                        , 'S'       , '1'       , 'N'        , ''         , 'S'       , 'S'       , 'N'       , 'N'       } )
		aAdd(aSX9, {'NSZ'   , '015'    , 'NYP'   ,'NSZ_COD'                     ,'NYP_CAJURI'                       , 'S'       , '1'       , 'N'        , ''         , 'S'       , 'S'       , 'N'       , 'N'       } )
		aAdd(aSX9, {'NYQ'   , '001'    , 'NYP'   ,'NYQ_COD'                     ,'NYP_CSTATU'                       , 'S'       , '1'       , 'N'        , ''         , 'S'       , 'S'       , 'N'       , 'N'       } )
		aAdd(aSX9, {'SA6'   , '021'    , 'NYP'   ,'A6_COD+A6_AGENCIA+A6_NUMCON' ,'NYP_CBANCO+NYP_CAGENC+NYP_CCONTA' , 'S'       , '1'       , 'N'        , ''         , 'S'       , 'S'       , 'N'       , 'N'       } )
		aAdd(aSX9, {'SE4'   , '009'    , 'NYP'   ,'E4_CODIGO'                   ,'NYP_CONDPG'                       , 'S'       , '1'       , 'N'        , ''         , 'S'       , 'S'       , 'N'       , 'N'       } )
		aAdd(aSX9, {'SU5'   , '012'    , 'NYP'   ,'U5_CODCONT'                  ,'NYP_CCONT'                        , 'S'       , '1'       , 'N'        , ''         , 'S'       , 'S'       , 'N'       , 'N'       } )

		//         {"X7_CAMPO"   ,"X7_SEQUENC"," X7_REGRA"        ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK" ,"X7_ALIAS","X7_ORDEM","X7_CHAVE"                                                  ,"X7_CONDIC" ,"X7_PROPRI"}
		aAdd(aSX7, {'NYP_CAGENC' , '001'      , 'SA6->A6_NOMEAGE' ,'NYP_DAGENC', 'P'     , 'S'      , 'SA6'    , 1        , "xFilial('SA6')+M->NYP_CBANCO+M->NYP_CAGENC"               , ''         , 'S'       })
		aAdd(aSX7, {'NYP_CBANCO' , '001'      , 'SA6->A6_NOME'    ,'NYP_DBANCO', 'P'     , 'S'      , 'SA6'    , 1        , "xFilial('SA6')+M->NYP_CBANCO"                             , ''         , 'S'       })
		aAdd(aSX7, {'NYP_CCONT'  , '001'      , 'SU5->U5_CONTAT'  ,'NYP_DCONT' , 'P'     , 'S'      , 'SU5'    , 1        , "xFilial('SU5')+M->NYP_CCONT"                              , ''         , 'S'       })
		aAdd(aSX7, {'NYP_CCONTA' , '001'      , 'SA6->A6_NOMEAGE' ,'NYP_DAGENC', 'P'     , 'S'      , 'SA6'    , 1        , "xFilial('SA6')+M->NYP_CBANCO+M->NYP_CAGENC+M->NYP_CCONTA" , ''         , 'S'       })
		aAdd(aSX7, {'NYP_CCONTA' , '002'      , 'SA6->A6_NOME'    ,'NYP_DBANCO', 'P'     , 'S'      , 'SA6'    , 1        , "xFilial('SA6')+M->NYP_CBANCO+M->NYP_CAGENC+M->NYP_CCONTA" , ''         , 'S'       })
		aAdd(aSX7, {'NYP_CMOEDA' , '001'      , 'CTO->CTO_SIMB'   ,'NYP_DMOEDA', 'P'     , 'S'      , 'CTO'    , 1        , "xFilial('CTO')+M->NYP_CMOEDA"                             , ''         , 'S'       })
		aAdd(aSX7, {'NYP_CSTATU' , '001'      , 'NYQ->NYQ_DESC'   ,'NYP_DSTATU', 'P'     , 'S'      , 'NYQ'    , 1        , "xFilial('NYQ')+M->NYP_CSTATU"                             , ''         , 'S'       })

		//         "X6_FIL"         ,"X6_VAR"      ,"X6_TIPO" ,"X6_DESCRIC"                                        ,"X6_DSCSPA"                                          ,"X6_DSCENG"                                          ,"X6_DESC1"                                 ,"X6_DSCSPA1"                               ,"X6_DSCENG1"                                   ,"X6_DESC2" ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
		aAdd(aSX6, {xFilial("SX6")  , 'MV_JENCACR' , 'C'      ,'Define o tipo de encerramento do processo ao cadas', 'Indica el tipo de cierre del proceso al registrar' ,'Indicate the type of process closing when'          , 'trar um Acordo. 1-Automático; 2-Manual.' , 'trar un acuerdo (1-Automatico,2-Manual)' ,'registering agreement (1=automatic,2=manual)' , ''        , ''          , ''          , '2'        , '2'        , '2'        , 'S'       , 'S'     })
		aAdd(aSX6, {xFilial("SX6")  , 'MV_JTPENAC' , 'C'      ,'Informe qual código de motivo de encerramento será', 'Indica el codigo del motivo de cierre para sug'    ,'Indicate the reason code of closing for suggestion' , 'sugerido ao cadastrar um novo acordo.'   , 'erencia al registrar un acuerdo.'        ,'to register an agreement.'                    , ''        , ''          , ''          , ''         , ''         , ''         , 'S'       , 'S'     })

		//   aSIX    IND  ,ORD, "CHAVE"                         , "DESCRICAO"            ,"DESCSPA"              ,"DESCENG"             ,"PROPRI","F3","NICKNAME","SHOWPESQ
		aAdd(aSIX, {'NYP' ,'1', 'NYP_FILIAL+NYP_CAJURI+NYP_COD' , 'Cód Ass Jur + Código' ,'Cod Asu Jur + Codigo' ,'Leg.Subj.Cd. + Code' , 'S'    , '' , ''       ,'S'} )
		aAdd(aSIX, {'NYQ' ,'1', 'NYQ_FILIAL+NYQ_COD'            , 'Código'               , 'Codigo'              ,'Code'                , 'S'    , '' , ''       ,'S'} )
		aAdd(aSIX, {'NYQ' ,'2', 'NYQ_FILIAL+NYQ_DESC'           , 'Descrição'            ,'Descripcion'          ,'Description'         , 'S'    , '' , ''       ,'S'} )

		//aSX2      CHAVE  ,PATH ,ARQUIVO, NOME            ,NOMESPA           ,NOMEENG            ,ROTINA ,MODO ,DELET ,TTS ,UNICO                            ,PYME ,MODOUN ,MODOEMP
		aAdd(aSX2, { 'NYP' , ""  , ""    , 'Acordos'       ,'Acuerdos'        ,'Agreements'       , ''    , 'C' , 0    , '' , 'NYP_FILIAL+NYP_CAJURI+NYP_COD' , 'S' ,  'C'  , 'C'   } )
		aAdd(aSX2, { 'NYQ' , ""  , ""    , 'Status Acordo' ,'Estatus Acuerdo' ,'Agreement Status' , ''    , 'C' , 0    , '' , 'NYQ_FILIAL+NYQ_COD'            , 'S' ,  'C'  , 'C'   } )

		//           {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"              ,"X3_DESCENG"              ,"X3_PICTURE"         ,"X3_VALID"  ,"X3_USADO","X3_RELACAO"                                                                                                                                                                                        ,"X3_F3"   ,"X3_NIVEL","X3_RESERV"          ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                              ,"X3_CBOXSPA"                                             ,"X3_CBOXENG"                                        ,"X3_PICTVAR","X3_WHEN"             ,"X3_INIBRW"                                                     	,"X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}
		aAdd(aSX3, { 'NYP'			 ,  '01'			,'NYP_FILIAL'	, 'C'				,  2					,  0						, 'Filial'				 , 'Sucursal'			, 'Branch'				,'Filial'										 ,'Sucursal'									  , 'Branch'										 ,  ''					         ,  ''																                                                                                 , X3_nU   , ''																                                                	                                                                                                                     ,  ''			    ,  1				,Chr(128) + Chr(128)	 ,  ''				,  ''					 ,   'S'			 ,  ''				,  ''					,   ''				 ,	  ''				,   ''				,  ''															                        		,    ''																                      	,   ''																                    	,  ''					,  ''											,  ''															                                  		,  '033'			,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '02'			,'NYP_CAJURI'	, 'C'				,  10					,  0						, 'Cód Ass Jur'	 , 'Cod Asu Jur'	, 'Leg.Subj.Cd.','Código assunto jurídi'		 ,'Codigo asunto juridico'		, 'Legal Subject Code'			 ,  ''					         ,  "ExistCpo('NSZ',M->NYP_CAJURI,1)"									                                                              , X3_nU   , ''																                                                	                                                                                                                     ,  ''				  ,  1				,Chr(132) + Chr(192)	 ,  ''				,  ''					 ,   'S'			 ,  'N'			,  'V'				,   'R'			 ,    ''				,   ''				,  ''																	                       ,    ''																                     	,   ''																                    	,  ''					,  ''											,  ''																	                                 ,  '035'			,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '03'			,'NYP_COD'			, 'C'				,  10					,  0						, 'Código'				 , 'Código'				, 'Code'					, 'Código'										 ,'Codigo'											, 'Code'											 ,  ''					         ,  "ExistChav('NYP', M->NYP_CAJURI+M->NYP_COD,1)"				      		                                                 ,  X3_UOB  , "GETSXENUM('NYP','NYP_COD')"											                                                                                                                                                    ,   ''			,  1				,Chr(133) + Chr(128)	 ,  ''				,  ''					 ,   'S'				, 'N'				,  'V'				,   'R'			 ,   ''				,   ''				,  ''														                        			,    ''																                      	,   ''												                    					,  ''					,  ''										  ,  ''																                                	,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '04'			,'NYP_DATA'		, 'D'				,  8					,  0						, 'Data'					 , 'Fecha'					, 'Date'					, 'Data do acordo'					 ,'Fecha del acuerdo'				, 'Agreement Date'					 ,  ''					         ,  ''																                                	                                               ,  X3_UOB  ,  ''																	                                                                                                                                                                  ,   ''			,  1				,Chr(133) + Chr(128)	 ,  ''				,  ''					 ,   'S'				, 'N'				,  'A'				,   'R'			 ,   ''				,   ''				,  ''															                       		,    ''																                     	,   ''																                    	,  ''					,  ''											,  ''																	                                 ,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '05'			,'NYP_CMOEDA'	, 'C'				,  2					,  0						, 'Moeda'				 , 'Moneda'				, 'Currency'			, 'Moeda Acordo'						 ,'Moneda Acuerdo'						, 'Agreement Currency'			 ,  ''					         ,  "Vazio().Or.(ExistCpo('CTO',M->NYP_CMOEDA,1).AND.(JAVLDCAMPO('NYPDETAIL','NYP_CMOEDA','CTO','CTO_BLOQ','2')))",   X3_UOB  ,  ''														                                              			                                                                                                                     ,'JURCTO'	,  1				,Chr(133) + Chr(128)	 ,  ''				,  'S'				 ,   'S'				, 'N'				,  'A'				,   'R'			 ,   ''				,   ''				,  ''																                        	,    ''													                      				,   ''													                    				,  ''					,  ''											,  ''																	                                 ,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '06'			,'NYP_DMOEDA'	, 'C'				,  10					,  0						, 'Símb Moeda'	 , 'Simb Moneda'	, 'Currency Sym', 'Símbolo da Moeda'				 ,'Simbolo de la Moneda'			, 'Currency Symbol'					 ,  ''					         ,  ''																                                                                                ,  X3_UOB  ,  "IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NYP->NYP_CMOEDA,'CTO_SIMB'),'')"                                                                                                                     ,  ''			  ,  1				,Chr(132) + Chr(128)	 ,  ''				,  ''					 ,   'S'				, 'N'				,  'V'				,   'V'			 ,   ''				,   ''				,  ''														 	                        		,    ''                                                   ,   ''																                    	,  ''					,  ''											,  ''																                                  	,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '07'			,'NYP_VALOR'		, 'N'				,  12					,  2						, 'Valor'				 , 'Valor'					, 'Value'				,  'Valor do acordo'				 ,'Valor del acuerdo'				, 'Agreement Value'					 ,'@E 999,999,999.99'	,	 'Positivo()'															                                                                         ,  X3_UOB  ,  ''																                                               	                                                                                                                     ,  ''			  ,  1				,Chr(133) + Chr(128)	 ,  ''				,  ''					 ,   'S'				, 'N'				,  'A'				,   'R'			 ,   ''				,   ''				,  ''														                        			,    ''																	                     ,   ''													                    				,  ''					,  ''											,  ''																	                                 ,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '08'			,'NYP_CONDPG' , 'C'				,  3					,  0						, 'Cond Pgto'		 , 'Cond Pago'		, 'Paym. Term'	,  'Código Condição Pgto'	 ,'Codigo Condicion Pago'		, 'Payment Term Code'			 ,  ''										,  'Vazio().Or. ExistCpo("SE4")'										                                                                ,  X3_UOB  ,  ''																                                              	                                                                                                                     ,  'SE4'		,  1				,Chr(132) + Chr(128)	 ,  ''				,  ''					 ,   'S'				, 'N'				,  'A'				,   'R'			 ,   ''				,   ''				,  ''																	                       ,    ''																                      	,   ''														                    			,  ''					,  ''											,  ''																	                                 ,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '09'			,'NYP_QTPARC' , 'N'				,  3					,  0						, 'Qtde Parcela' , 'Ctd Cuota'		, 'Amount Inst.',  'Quantidade de parcelas','Cantidad de cuota'				, 'Installment amount'			 ,  '@E 999'							,  ''																                                                                                  ,  X3_UOB  ,  ''																	                                                                                                                                                                   ,  ''			,  1				,Chr(132) + Chr(128)	 ,  ''			  ,  ''				 ,   'S'				, 'N'				,  'A'				,   'R'			 ,   ''				,   ''				,  ''																                        	,    ''													                      				,   ''															                    		,  ''					,  ''											,  ''																	                                 ,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '10'			,'NYP_CBANCO'	, 'C'				,  3					,  0						, 'Cód Banco'		 , 'Cod Banco'		, 'Bank Code'		,  'Código Banco'						 ,'Codigo Banco'							, 'Bank Code'								 ,  '@!'									,  'Vazio().or.ExistCpo("SA6",M->NYP_CBANCO,1)'						                                                         ,  X3_UOB  ,  ''																	                                                                                                                                                                   ,  'SA6'	  ,  1				,Chr(132) + Chr(128)	 ,  ''				,  'S'				 ,   'S'				, 'N'				,  'A'				,   'R'			 ,   ''				,   ''				,  ''														                        			,    ''																	                     ,   ''																	                   ,  ''					,  ''											,  ''																	                                 ,  '007'			,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '11'			,'NYP_CAGENC'	, 'C'				,  5					,  0						, 'Cód Agência'	 , 'Cod Agencia'	, 'Branch Code'	,  'Código Agência'					 ,'Codigo Agencia'						, 'Branch Code'							 ,  '@!'									, 	'Vazio().or.ExistCpo("SA6",M->NYP_CBANCO+M->NYP_CAGENC,1)'			                                               , X3_UOB  ,  ''																                                              	                                                                                                                     ,   ''			,  1				,Chr(132) + Chr(128)	 ,  ''			  ,  'S'				 ,   'S'				, 'N'				,  'A'				,   'R'			 ,   ''				,   ''				,  ''																                        	,    ''													                      				,   ''														                     		,  ''					,  ''											,  ''																	                                 ,  '008'			,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '12'			,'NYP_CCONTA' , 'C'				,  10					,  0						, 'Cód Conta'		 , 'Cod Cuenta'		, 'Account Code',  'Código Conta'						 ,'Codigo Cuenta'							, 'Account Code'						 ,  '@!'									,  'Vazio().or.ExistCpo("SA6",M->NYP_CBANCO+M->NYP_CAGENC+M->NYP_CCONTA,1)'	                                      ,  X3_UOB  ,  ''																                                               	                                                                                                                     ,   ''		   	,  1				,Chr(132) + Chr(128)	 ,  ''				,  'S'				 ,   'S'				,  'N'			,  'A'				,   'R'			 ,   ''				,   ''				,  ''																                       	,    ''																                      	,   ''																                     ,  ''					,  ''											,  ''																	                                 ,  '009'			,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '13'			,'NYP_DBANCO' , 'C'				,  40					,  0						, 'Nome Banco'	 , 'Nombre Banco' , 'Bank Name'		,  'Nome Banco'							 ,'Nombre Banco'							, 'Bank Name'								 ,  ''										,  ''																                                                                                  ,  X3_UOB  ,  'JURSA6(NYP->NYP_CBANCO,NYP->NYP_CAGENC,NYP->NYP_CCONTA,"A6_NOME")'	        	                                                                                                                     ,   ''			,  1				,Chr(132) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'V'				,   'V'			 ,   ''				,   ''				,  ''																                       	,    ''													                     				,   ''																	                   ,  ''					,  ''											,  ''																	                                 ,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '14'			,'NYP_DAGENC'	, 'C'				,  40					,  0						, 'Nome Agência' , 'Nombre Agenc' , 'Branch Name',  'Nome Agência'						 ,'Nombre Agencia'						, 'Branch Name'							 ,  ''										,  ''																                                                                                  ,  X3_UOB  ,  'JURSA6(NYP->NYP_CBANCO,NYP->NYP_CAGENC,NYP->NYP_CCONTA,"A6_NOMEAGE")'	                                                                                                                           ,  ''			  ,  1				,Chr(132) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'V'				,   'V'			 ,   ''				,   ''				,  ''													                        				,    ''																	                     ,   ''																                    	,  ''					,  ''											,  ''																                                  	,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '15'			,'NYP_DATALI'	, 'D'				,  8					,  0						, 'Data Limite'		, 'Fecha Limite' , 'Limit Date' , 'Data Limite'							 ,'Fecha Limite'							, 'Limit Date'							 ,  ''									  ,  ''																                                                                                ,  X3_UOB  ,  ''														                                                		                                                                                                                     ,   ''			,  1				,Chr(133) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'A'				,   'R'			 ,   ''				,   ''				,  ''															                         	,    ''															                     		,   ''																	                   ,   ''				,  ''											,  ''																                                  	,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '16'			,'NYP_TIPO'		, 'C'				,  1					,  0						, 'Tipo'						, 'Tipo'					 , 'Type'				 , 'Tipo Acordo'						 ,'Tipo Acuerdo'							, 'Agreement Type'					 ,  ''										,  "Vazio().Or.Pertence('12')"                                                                               		 ,  X3_UOB  ,  ''															                                               		                                                                                                                     ,   ''			,  1				,Chr(133) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'A'				,   'R'			 ,   ''				,   ''				,  '1=Proposta;2=Contra Proposta'										       ,  '1=Propuesta;2=Contrapropuesta'										       ,  '1=Proposal;2=Counterproposal'										     ,   ''				,  ''											,  ''																                                  	,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '17'			,'NYP_REALIZ'	, 'C'				,  1					,  0						, 'Realizado?'		, 'Realizado'		 , 'Realized?'	 , 'Acordo Realizado?'			 ,'Acuerdo Realizado'				, 'Realized Agreement'			 ,  ''										,  "Vazio().Or.Pertence('12')"									                                                                    , X3_UOB  ,  '"2"'															                                              	                                                                                                                     ,   ''			,  1				,Chr(132) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'A'				,   'R'			 ,   ''				,   ''				,  '1=Sim;2=Não'															              ,  '1=Si;2=No'															                 ,   '1=Yes;2=No'														              	,   ''				,  ''											,  ''																	                                 ,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '18'			,'NYP_OBSERV'	, 'M'				,  10					,  0						, 'Observação'		, 'Observacion'	 , 'Note'				 , 'Observação'							 ,'Observacion'								, 'Note'											 ,  ''										,  ''															                                                                                   	,  X3_UOB  ,  ''															                                              	                                                                                                                       ,   ''			,  1				,Chr(132) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'A'				,   'R'			 ,   ''				,   ''				,   ''																                      	,  ''																	                        ,   ''																	                   ,   ''				,  ''											,  ''																                                  	,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })

		//         {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"              ,"X3_DESCENG"              ,"X3_PICTURE"         ,"X3_VALID"                                                                                                                                                                                                                                           ,"X3_USADO","X3_RELACAO" ,"X3_F3"   ,"X3_NIVEL","X3_RESERV"          ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"  ,"X3_CBOXSPA","X3_CBOXENG" ,"X3_PICTVAR","X3_WHEN"             ,"X3_INIBRW"                                                     	,"X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}
		aAdd(aSX3, { 'NYP'			 ,  '19'			,'NYP_CCONT'		, 'C'				,  6					,  0						, 'Cód Contato'		, 'Cod Contacto' , 'Contract Cd.', 'Código Contato'				 ,'Codigo Contacto'						, 'Contract Code'						 ,  ''										,  'ExistCpo(' + DUPLAS  + 'SU5' + DUPLAS  + ',M->NYP_CCONT) .And. (Posicione(' + SIMPLES + 'SU5' + SIMPLES + ',1,xFilial(' + SIMPLES + 'SU5' + SIMPLES + ')+M->NYP_CCONT,' + SIMPLES + 'U5_ATIVO' + SIMPLES + ') == ' + DUPLAS  + '1' + DUPLAS  + ')',  X3_UOB  ,   ''        ,'SU5JUR'	,  1				,Chr(132) + Chr(128)	 ,  ''				,  'S'				 ,   'S'				,  'N'		  ,  'A'				,   'R'			 ,   ''				,   ''				,   ''				,  ''						,   ''					,   ''				,  ''											,  ''																	                                 ,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })

		//         {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"              ,"X3_DESCENG"              ,"X3_PICTURE"         ,"X3_VALID"                         ,"X3_USADO","X3_RELACAO" ,"X3_F3"   ,"X3_NIVEL","X3_RESERV"          ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                              ,"X3_CBOXSPA"                                             ,"X3_CBOXENG"                                        ,"X3_PICTVAR","X3_WHEN"             ,"X3_INIBRW" ,"X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}
		aAdd(aSX3, { 'NYP'			 ,  '20'			,'NYP_DCONT'		, 'C'				,  30				  ,  0						, 'Nome Contato'	, 'Nomb. Contac'	, 'Contact Name', 'Nome Contato'					 ,'Nombre Contacto'						, 'Contact Name'						 ,  ''									  ,  ''			                         ,  X3_UOB  , 'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SU5' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SU5' + DUPLAS  + ')+NYP->NYP_CCONT,' + DUPLAS  + 'U5_CONTAT' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')'       ,  ''				,  1				,Chr(132) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'V'			  ,   'V'			 ,   ''				,   ''				,   ''																                      	,  ''												                         					,   ''															                     	,   ''				,  ''											,  ''																                                  	,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })

		aAdd(aSX3, { 'NYP'			 ,  '21'			,'NYP_FONE'		, 'C'				,  15					,  0						, 'Telefone'				, 'Telefono'				, 'Phone Number', 'Telefone'							 ,'Telefono'										, 'Phone Number'						 ,  ''										,   ''																                                                      , X3_UOB  ,  ''															                                                                                                                                                                     		,  ''				,  1				,Chr(132) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'A'				,   'R'			 ,   ''				,   ''				,   ''															                      		,  ''																                         	,   ''																                    	,   ''				,  ''											,  ''																	                                 ,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '22'			,'NYP_EMAIL'	  , 'C'			,  40					,  0						, 'E-mail'					, 'E-mail'					, 'E-mail'				, 'E-mail'									 ,'E-mail'											, 'E-mail'										 ,  ''										,   ''															                                                        , X3_UOB  ,  ''																	                                                                                                                                                                     ,  ''			,  1				,Chr(132) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'A'				,   'R'			 ,   ''				,   ''				,   ''																	                     ,  ''																                         	,   ''															                     	,   ''				,  ''											,  ''																                                   ,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '23'			,'NYP_CSTATU'	, 'C'				,  3					,  0						, 'Cód Status'		, 'Cod Estatus'		, 'Status Code'	, 'Código Status'					 ,'Codigo Estatus'						, 'Status Code'							 ,  ''										,  "Vazio().Or.(ExistCpo('NYQ',M->NYP_CSTATU,1) .And.JurVldRest('NYQ',M->NYP_CSTATU))" , X3_UOB  ,  ''																	                                                                                                                                                                     , 'NYQ'		,  1				,Chr(133) + Chr(128)	 ,  ''				,  'S'				 ,   'S'				,  'N'			,  'A'				,   'R'			 ,   ''			  ,   ''			  ,   ''																                      	,  ''																                         	,   ''																                    	,   ''				,  ''											,  ''																                                  	,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '24'			,'NYP_DSTATU'	, 'C'				,  40					,  0						, 'Desc Status'		, 'Desc Estatus'	, 'Status Desc.', 'Descrição Status'			 ,'Descripcion Estatus'			, 'Status Description'			 ,  ''										,   ''																                                                      	, X3_UOB  ,  'IF(!INCLUI,POSICIONE("NYQ",1,XFILIAL("NYQ")+NYP->NYP_CSTATU,"NYQ_DESC"),"")'                                                                                                                       , ''				,  1				,Chr(132) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'V'				,   'V'			 ,   ''				,   ''				,   ''																                      	,  ''																                         	,   ''															                      	,   ''				,  ''											,  ''																                                  	,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '25'			,'NYP_DATAIN' , 'D'				,  8					,  0						, 'Dt Inclusão'		, 'Fch Inclusio'	, 'Inc. Date'		 ,'Data Inclusão'					 ,'Fecha Inclusion'						, 'Inclusion Date'					 ,  ''										,   ''														                                                          , X3_UOB  ,  'DATE()'																                                                                                                                                                                , ''				,  1				,Chr(133) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'V'				,   'R'			 ,   ''				,   ''				,   ''															                      		,  ''														                         			,   ''														                     		,   ''				,  ''											,  ''															                                  		,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '26'			,'NYP_USUIN'		, 'C'				,  15					,  0						, 'Usu Inclusão'	, 'Usu Inclusio'	, 'Inc. User'		 ,'Usuário Inclusão'			 ,'Usuario Inclusion'				, 'Inclusion User'					 ,  ''										,   ''															                                                        , X3_UOB  ,  'USRRETNAME(__CUSERID)'											                                                                                                                                                          ,  ''				,  1				,Chr(133) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'V'				,   'R'			 ,   ''				,   ''				,   ''															 	                      	,  ''																                         	,   ''																                    	,   ''				,  ''											,  ''															                                  		,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '27'		  ,'NYP_DATAAL' , 'D'			,  8					,  0						, 'Dt alteração'	, 'Fch Modific.'	, 'Change Date'	 ,'Data alteração'				 ,'Fecha modificacion'				, 'Change Date'							 ,  ''										,   ''															                                                        , X3_UOB  ,	 'DATE()'																                                                                                                                                                               ,  ''				,  1				,Chr(133) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'V'				,   'R'			 ,   ''				,   ''				,   ''																	                     ,  ''																                         	,   ''														                    			,   ''				,  ''											,  ''															                                  		,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYP'			 ,  '28'			,'NYP_USUAL'	  , 'C'			,  15					,  0						, 'Usu Alteraca'	, 'Usu Modific'		, 'Change User'	 ,'Usuário Alteração'		 ,'Usuario Modificacion'			, 'Change User'							 ,  ''										,   ''														                                                          , X3_UOB  ,  'USRRETNAME(__CUSERID)'											                                                                                                                                                          ,  ''				,  1				,Chr(133) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'V'				,   'R'			 ,   ''				,   ''				,   ''														                      			,  ''														                         			,   ''																	                   ,   ''				,  ''											,  ''																                                  	,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYQ'			 ,  '01'			,'NYQ_FILIAL'	, 'C'				,  2					,  0						, 'Filial'					, 'Sucursal'				, 'Branch'				 ,'Filial do Sistema'		 ,'Suc. del sistema'					, 'System Branch'						 ,  ''										,   ''															                                                        , X3_nU   ,  ''																                                                                                                                                                                     	,  ''				,  1				,Chr(128) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  ''				,  ''					,   ''				 ,   ''				,   ''				,   ''														                          	,  ''																                         	,   ''												                    					,   ''				,  ''											,  ''																                                  	,  '033'			,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYQ'			 ,  '02'			,'NYQ_COD'			, 'C'				,  3					,  0						, 'Código'					, 'Codigo'					, 'Code'					 ,'Código acordo'					 ,'Codigo acuerdo'						, 'Agreement Code'					 ,  ''										,  "ExistChav('NYQ',M->NYQ_COD,1)"									                                      	, X3_UOB  ,  "GETSXENUM('NYQ','NYQ_COD')"							 		                                                                                                                                                     		,  ''				,  1				,Chr(133) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'S'			,  'V'				,   'R'			 ,   ''				,   ''				,   ''														                      			,  ''															                         		,   ''																	                   ,   ''				,  ''											,  ''																	                                 ,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYQ'		   ,  '03'			,'NYQ_DESC'		, 'C'				,  40					,  0						, 'Descrição'			, 'Descripcion'		, 'Description'	 ,'Descrição acordo'			 ,'Descripcion acuerdo'			, 'Agreement Description'	 ,  ''										,  ''																                                                        , X3_UOB  ,  ''																                                                                                                                                                                     	,  ''				,  1				,Chr(133) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'S'			,  'A'				,   'R'			 ,   ''				,   ''				,   ''																	                     ,  ''																                         	,   ''																                    	,   ''				,  ''											,  ''																                                  	,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		aAdd(aSX3, { 'NYQ'			 ,  '04'			,'NYQ_TIPO'		, 'C'				,  1					,  0						, 'Tipo'						, 'Tipo'						, 'Type'					 ,'Tipo Status'						 ,'Tipo Estatus'							, 'Status Type'							 ,  ''										,  'Vazio().Or.Pertence("123")'										                                        	, X3_UOB  ,  ''																	                                                                                                                                                                     ,  ''			,  1				,Chr(133) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'A'				,   'R'			 ,   ''				,   ''				,   '1=Acordo;2=Recusa;3=Proposta'									      	,  '1=Acuerdo;2=Rechazo;3=Propuesta'										     ,   '1=Agreem;2=Refusal;3=Proposal'										   ,   ''				,  ''											,  ''																                                  	,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })

		//         {"XB_ALIAS" ,"XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"      ,"XB_DESCSPA"     ,"XB_DESCENG"     ,"XB_CONTEM"     }
		aAdd(aSXB, {'NYQ'      ,  '1'    , '01'   , 'DB'      , 'Status Acordo' , 'Status Acordo' , 'Status Acordo' , 'NYQ'          })
		aAdd(aSXB, {'NYQ'      ,  '2'    , '01'   , '01'      , 'Código'        , 'Código'        , 'Code'          , ''             })
		aAdd(aSXB, {'NYQ'      ,  '2'    , '02'   , '02'      , 'Descrição'     , 'Descripcion'   , 'Description'   , ''             })
		aAdd(aSXB, {'NYQ'      ,  '3'    , '01'   , '01'      , 'Cadastra Novo' , 'Incluye Nuevo' , 'Add New'       , '01'           })
		aAdd(aSXB, {'NYQ'      ,  '4'    , '01'   , '01'      , 'Código'        , 'Codigo'        , 'Code'          , 'NYQ_COD'      })
		aAdd(aSXB, {'NYQ'      ,  '4'    , '01'   , '02'      , 'Descrição'     , 'Descripcion'   , 'Description'   , 'NYQ_DESC'     })
		aAdd(aSXB, {'NYQ'      ,  '4'    , '01'   , '03'      , 'Tipo'          , 'Tipo'          , 'Type'          , 'NYQ_TIPO'     })
		aAdd(aSXB, {'NYQ'      ,  '4'    , '02'   , '01'      , 'Descrição'     , 'Descripcion'   , 'Description'   , 'NYQ_DESC'     })
		aAdd(aSXB, {'NYQ'      ,  '4'    , '02'   , '02'      , 'Código'        , 'Codigo'        , 'Code'          , 'NYQ_COD'      })
		aAdd(aSXB, {'NYQ'      ,  '4'    , '02'   , '03'      , 'Tipo'          , 'Tipo'          , 'Type'          , 'NYQ_TIPO'     })
		aAdd(aSXB, {'NYQ'      ,  '5'    , '01'   , ''        , ''              , ''              , ''              , 'NYQ->NYQ_COD' })

		//         {"XB_ALIAS" ,"XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"             ,"XB_DESCSPA"            ,"XB_DESCENG"            ,"XB_CONTEM"             }
		aAdd(aSXB, {'SU5JUR'   ,  '1'    , '01'   , 'DB'      , 'Contatos do jurídico' , 'Contatos do jurídico' , 'Contatos do jurídico' , 'SU5'                  })
		aAdd(aSXB, {'SU5JUR'   ,  '2'    , '01'   , '01'      , 'Contato + Id Exchang' , 'Contato + Id Exchang' , 'Contato + Id Exchang' , ''                     })
		aAdd(aSXB, {'SU5JUR'   ,  '2'    , '02'   , '02'      , 'Nome'                 , 'Nombre'               , 'Name'                 , ''                     })
		aAdd(aSXB, {'SU5JUR'   ,  '3'    , '01'   , '01'      , 'Cadastra Novo'        , 'Incluye Nuevo'        , 'Add New'              , '01'                   })
		aAdd(aSXB, {'SU5JUR'   ,  '4'    , '01'   , '01'      , 'Contato'              , 'Contacto'             , 'Contact'              , 'U5_CODCONT'           })
		aAdd(aSXB, {'SU5JUR'   ,  '4'    , '01'   , '02'      , 'Nome'                 , 'Nombre'               , 'Name'                 , 'U5_CONTAT'            })
		aAdd(aSXB, {'SU5JUR'   ,  '4'    , '02'   , '01'      , 'Nome'                 , 'Nombre'               , 'Name'                 , 'U5_CONTAT'            })
		aAdd(aSXB, {'SU5JUR'   ,  '4'    , '02'   , '02'      , 'Contato'              , 'Contacto'             , 'Contact'              , 'U5_CODCONT'           })
		aAdd(aSXB, {'SU5JUR'   ,  '5'    , '01'   , ''        , ''                     , ''                     , ''                     , 'SU5->U5_CODCONT'      })
		aAdd(aSXB, {'SU5JUR'   ,  '6'    , '01'   , ''        , ''                     , ''                     , ''                     , 'SU5->U5_ATIVO == "1"' })

	ElseIf cAtu == "90" //"Relatório de Auditoria"

		//          {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"              ,"X3_DESCENG"              ,"X3_PICTURE"         ,"X3_VALID"                           ,"X3_USADO","X3_RELACAO" ,"X3_F3"   ,"X3_NIVEL","X3_RESERV"          ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                                                                                                     ,"X3_CBOXSPA"                                                                                                                    ,"X3_CBOXENG"                                                                                                           ,"X3_PICTVAR","X3_WHEN"       ,"X3_INIBRW" ,"X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}
		aAdd( aSX3, {'NV3'				 , '09'		 ,'NV3_TIPOL'	 ,   'C'		 ,   1				 ,   0					 , 'Tipo Lan'			, 'Tipo Asto'		, 'Entry Type'	, 'Tipo Lançamento'						,  'Tipo de asiento'				 ,  'Entry Type'							,  ''										 , 'Vazio() .Or. Pertence("12345678")'	 , X3_UOB	 ,   ''				 ,   ''			,   1				, Chr(191) + Chr(192) ,   ''			,   ''				 ,  'S'			 ,  'N'			,  'A'				,   'R'			 ,   ''				,   ''				 ,'1=Provisão;2=Garantia;3=Despesa;4=Provisão Positiva;5=Garantia Positiva;6=Provisão Negativa;7=Garantia Negativa;8=Envolvido','1=Provision;2=Garantia;3=Gasto;4=Provision Positiva;5=Garantia Positiva;6=Provision Negativa;7=Garantia Negativa;8=Involucrado', '1=Provision;2=Guarantee;3=Expense;4=Positive Provision;5=Positive Guarantee;6=Negative Provision;7=Nagative Guarantee',   ''				 ,  ''							 ,   ''				,   ''			 ,   ''			 ,  'S'		 , 	 ''				 ,  ''				 ,   'N'			 ,  ''					,  ''				 ,  'N'		 })
		aAdd( aSX3, {'NSZ'				 , 'M6'		 ,'NSZ_VCENVO' ,   'N'		 ,  12				 ,   2					 , 'V Corre Envo'	, 'V Corre Invo', 'Inv. Crrt. V', 'Valor Correção Envolvido', 'Valor Correccion Involuc','Involved Correction Value','@E 999,999,999.99',  ''																      	,X3_UOB	 ,   ''				 ,   ''			,   1				, Chr(132) + Chr(128) ,   ''			,   ''				 ,  'S'			 ,  'N'			,  'V'				,   'R'			 ,  ''					,   ''				 ,  ''																                                                                                              	, ''															                                                                                                  ,   ''														                                                                                       	  		,  ''				 ,  ''							 ,   ''				,   ''			 ,   '2'			 ,  'S'		 , 	 ''				 ,  ''				 ,   'N'			 ,  ''					,  ''				 ,  'N'		 })
		aAdd( aSX3, {'NSZ'				 , 'M7'		 ,'NSZ_VJENVO' ,   'N'		 ,  12				 ,   2					 , 'V Juros Envo' , 'V Inte Invo'	 , 'Inv. Int. V' , 'Valor Juros Envolvido'	 , 'Valor Interes Involucrado','Involved Interests Value','@E 999,999,999.99',  ''															        	,X3_UOB	 ,    ''				 ,   ''			,   1				, Chr(132) + Chr(128) ,   ''			,   ''				 ,  'S'			 ,  'N'			,  'V'				,   'R'			 ,  ''					,   ''				 ,   ''														                                                                                            			,  ''																                                                                                                	,   ''															                                                                                         		,  ''				 ,  ''							,    ''				,   ''			 ,   '2'			 ,  'S'		 , 	 ''				 ,  ''				 ,   'N'			 ,  ''					,  ''				 ,  'N'		 })

	ElseIf cAtu == "91" //"Criação de parâmetros MV_JNT4CLI e MV_JNT4FAS"

		//         "X6_FIL"      ,"X6_VAR"     ,"X6_TIPO"  ,"X6_DESCRIC"                              ,"X6_DSCSPA" ,"X6_DSCENG" ,  "X6_DESC1"                                ,"X6_DSCSPA1"  ,"X6_DSCENG1"    ,"X6_DESC2"         ,"X6_DSCSPA2"  ,"X6_DSCENG2"   ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG"    ,"X6_PROPRI"  ,"X6_PYME"}
		aAdd(aSX6, {xFilial("SX6")  , 'MV_JNT4CLI'  , 'C'         ,'Andamentos importados atraves de importacao de', ''           ,''            , 'publicacao deverao ser mostrados para cliente?' , ''              ,''                , '(1-Sim / 2-Nao)'    , ''             , ''              , '2'           , '2'           , '2'               , 'S'          , 'S'     })
		aAdd(aSX6, {xFilial("SX6")  , 'MV_JNT4FAS'  , 'C'         ,'Codigo da Fase Processual que sera usado'      , ''           ,''            , 'importacao de publicacao'                       , ''              ,''                , ''                   , ''             , ''              , '001'         , '001'         , '001'             , 'S'          , 'S'     })

	ElseIF cAtu $ "92|96" //"Ajuste de gatilhos Cliente e Loja da rotina Envolvidos"

		//         { "X7_CAMPO" ,"X7_SEQUENC" ," X7_REGRA"                           ,"X7_CDOMIN" ,"X7_TIPO" ,"X7_SEEK" ,"X7_ALIAS" ,"X7_ORDEM" ,"X7_CHAVE"                                                    ,"X7_CONDIC"                       , "X7_PROPRI"}

		aAdd(aSX7, {'NT9_LOJACL' , '001'      , "IIF(SA1->A1_PESSOA == 'F','1','2')" ,'NT9_TIPOP' , 'P'      , 'S'      , 'SA1'    , 1        , "xFilial('SA1')+FWFldGet('NT9_CEMPCL')+FWFldGet('NT9_LOJACL')" , "!EMPTY(FWFldGet('NT9_LOJACL'))" , 'S'       })
		aAdd(aSX7, {'NT9_LOJACL' , '002'      , 'SA1->A1_CGC'                        ,'NT9_CGC'   , 'P'      , 'S'      , 'SA1'    , 1        , "xFilial('SA1')+FWFldGet('NT9_CEMPCL')+FWFldGet('NT9_LOJACL')" , ''                               , 'S'       })
		aAdd(aSX7, {'NT9_LOJACL' , '003'      , 'SA1->A1_NOME'                       ,'NT9_NOME'  , 'P'      , 'S'      , 'SA1'    , 1        , "xFilial('SA1')+FWFldGet('NT9_CEMPCL')+FWFldGet('NT9_LOJACL')" , ''                               , 'S'       })
		aAdd(aSX7, {'NT9_LOJACL' , '004'      , 'SA1->A1_END'                        ,'NT9_ENDECL', 'P'      , 'S'      , 'SA1'    , 1        , "xFilial('SA1')+FWFldGet('NT9_CEMPCL')+FWFldGet('NT9_LOJACL')" , ''                               , 'S'       })
		aAdd(aSX7, {'NT9_LOJACL' , '005'      , 'SA1->A1_EMAIL'                      ,'NT9_EMAICL', 'P'      , 'S'      , 'SA1'    , 1        , "xFilial('SA1')+FWFldGet('NT9_CEMPCL')+FWFldGet('NT9_LOJACL')" , ''                               , 'S'       })
		aAdd(aSX7, {'NT9_LOJACL' , '006'      , 'SA1->A1_TEL'                        ,'NT9_TELECL', 'P'      , 'S'      , 'SA1'    , 1        , "xFilial('SA1')+FWFldGet('NT9_CEMPCL')+FWFldGet('NT9_LOJACL')" , ''                               , 'S'       })
		aAdd(aSX7, {'NT9_LOJACL' , '007'      , 'SA1->A1_DDD'                        ,'NT9_DDDCLI', 'P'      , 'S'      , 'SA1'    , 1        , "xFilial('SA1')+FWFldGet('NT9_CEMPCL')+FWFldGet('NT9_LOJACL')" , ''                               , 'S'       })
		aAdd(aSX7, {'NT9_LOJACL' , '008'      , 'SA1->A1_RG'                         ,'NT9_RG'    , 'P'      , 'S'      , 'SA1'    , 1        , "xFilial('SA1')+FWFldGet('NT9_CEMPCL')+FWFldGet('NT9_LOJACL')" , ''                               , 'S'       })
		aAdd(aSX7, {'NT9_LOJACL' , '009'      , 'SA1->A1_INSCR'                      ,'NT9_INSCR' , 'P'      , 'S'      , 'SA1'    , 1        , "xFilial('SA1')+FWFldGet('NT9_CEMPCL')+FWFldGet('NT9_LOJACL')" , ''                               , 'S'       })
		aAdd(aSX7, {'NT9_LOJACL' , '010'      , 'NUH->NUH_NIRE'                      ,'NT9_NIRE'  , 'P'      , 'S'      , 'NUH'    , 1        , "xFilial('NUH')+FWFldGet('NT9_CEMPCL')+FWFldGet('NT9_LOJACL')" , ''                               , 'S'       })
		aAdd(aSX7, {'NT9_LOJACL' , '011'      , 'SA1->A1_INSCR'                      ,'NT9_INSCR' , 'P'      , 'S'      , 'SA1'    , 1        , "xFilial('SA1')+FWFldGet('NT9_CEMPCL')+FWFldGet('NT9_LOJACL')" , ''                               , 'S'       })
		aAdd(aSX7, {'NT9_LOJACL' , '012'      , 'SA1->A1_INSCRM'                     ,'NT9_INSCRM', 'P'      , 'S'      , 'SA1'    , 1        , "xFilial('SA1')+FWFldGet('NT9_CEMPCL')+FWFldGet('NT9_LOJACL')" , ''                               , 'S'       })

		aAdd(aSX7, {'NT9_CEMPCL' , '001'      , "''"                                 ,'NT9_LOJACL' , 'P'     , 'N'      , ''       , 0        , ''                                                             , "EMPTY(FWFldGet('NT9_CEMPCL'))"  , 'S'       })
		aAdd(aSX7, {'NT9_CEMPCL' , '002'      , "''"                                 ,'NT9_NOME'   , 'P'     , 'N'      , ''       , 0        , ''                                                             , "EMPTY(FWFldGet('NT9_CEMPCL'))"  , 'S'       })
		aAdd(aSX7, {'NT9_CEMPCL' , '003'      , "''"                                 ,'NT9_CGC'    , 'P'     , 'N'      , ''       , 0        , ''                                                             , "EMPTY(FWFldGet('NT9_CEMPCL'))"  , 'S'       })
		aAdd(aSX7, {'NT9_CEMPCL' , '004'      , "''"                                 ,'NT9_RG'     , 'P'     , 'N'      , ''       , 0        , ''                                                             , "EMPTY(FWFldGet('NT9_CEMPCL'))"  , 'S'       })
		aAdd(aSX7, {'NT9_CEMPCL' , '005'      , "''"                                 ,'NT9_TIPOP'  , 'P'     , 'N'      , ''       , 0        , ''                                                             , "EMPTY(FWFldGet('NT9_CEMPCL'))"  , 'S'       })

		aAdd(aSX7, {'NUQ_ESTADO' , '001'      , "''"                                 ,'NUQ_CMUNIC', 'P'      , 'N'      , ''       , 0        , ''                                                             , ''                               , 'S'       })
		aAdd(aSX7, {'NUQ_ESTADO' , '002'      , "''"                                 ,'NUQ_DMUNIC', 'P'      , 'N'      , ''       , 0        , ''                                                             , ''                               , 'S'       })

		aAdd(aSX7, {'NUQ_CMUNIC' , '001'      , 'CC2->CC2_MUN'                       ,'NUQ_DMUNIC', 'P'      , 'S'      , 'CC2'    , 1        , "xFilial('CC2')+FWFldGet('NUQ_ESTADO')+FWFldGet('NUQ_CMUNIC')" , ''                               , 'S'       })
		aAdd(aSX7, {'NUQ_CMUNIC' , '002'      , "''"                                 ,'NUQ_DMUNIC', 'P'      , 'N'      , ''       , 0        , ''                                                             , "EMPTY(FWFldGet('NUQ_CMUNIC'))"  , 'S'       })

		CMPUpdField("SX3", 2, "NUQ_DMUNIC", "X3_RELACAO", "IF(!INCLUI,POSICIONE('CC2',1,xFilial('CC2')+NUQ->NUQ_ESTADO+NUQ->NUQ_CMUNIC,'CC2_MUN'), '')" )
		CMPUpdField("SX3", 2, "NUQ_DMUNIC", "X3_INBRW"  , "POSICIONE('CC2',1,xFilial('CC2')+NUQ->NUQ_ESTADO+NUQ->NUQ_CMUNIC,'CC2_MUN')" )

	ElseIf cAtu == "93" //"Ajuste do gatilho do campo Forma de Correção - Juros Primeira Instancia"

		//Gatilho
		//Alteracao do campo destino do gatilho de forma de correção.

		//        {"X7_CAMPO"  ,"X7_SEQUENC" ," X7_REGRA"     ,"X7_CDOMIN" ,"X7_TIPO" ,"X7_SEEK" ,"X7_ALIAS","X7_ORDEM" ,"X7_CHAVE"                                ,"X7_CONDIC" ,"X7_PROPRI"}
		aAdd( aSX7, {'NSY_CFJUR1' , '001'         , 'NW7->NW7_DESC'   , 'NSY_DFCMU1' , 'P'       , 'S'        , 'NW7'      , 1          , "xFilial('NSY')+M->NSY_CFJUR1"                 , ''           , 'S'} )

	ElseIF cAtu == "94" //"Criação do campo NWG_FILORI e alteração de chaves da tabela NWG"

		//   "X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
		aAdd( aSX3, { 'NWG', '21' , 'NWG_FILORI', 'C' ,  8  , 0 , 'Filial Orig.' , 'Filial Orig.' , 'Filial Orig.', 'Filial Origem'    , 'Filial Origem'    , 'Filial Origem'  , '' , '' , X3_UOB , ''  , ''  , 0 , Chr(254) + Chr(192) , '' , '' , '' , 'N' , 'A' , 'R' , '' , '' , ''           , ''	          , ''          ,  ''  , '' ,  '' ,'033' ,  ''  , 'S' ,  '' , ''  })

		//   aSIX    IND  ,ORD  , "CHAVE"                                              , "DESCRICAO"                                   ,"DESCSPA"                                      ,"DESCENG"                                      ,"PROPRI","F3" ,"NICKNAME","SHOWPESQ
		aAdd( aSIX, { 'NWG' ,  '1' , 'NWG_FILIAL+NWG_FILORI+NWG_CAJURI+DTOS(NWG_DTFLWP)+NWG_HORA' , 'Filial + Fil Origem + Cajuri + Dt Follow-Up + Hora' , 'Filial + Fil Origem + Cajuri + Dt Follow-Up + Hora'	, 'Filial + Fil Origem + Cajuri + Dt Follow-Up + Hora' , 'U'     , 	''	, ''         , 'N' } )
		aAdd( aSIX, { 'NWG'	,  '2' , 'NWG_FILIAL+NWG_FILORI+DTOS(NWG_DTFLWP)+NWG_CAJURI'		  , 'Filial+Filial Origem + Dt Follow-Up + Cajuri'       , 'Filial+Filial Origem + Dt Follow-Up + Cajuri'        , 'Filial+Filial Origem + Dt Follow-Up + Cajuri'      , 'U'     , ''   , ''         , 'N' } )

		//    "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODOUN","X2_MODOEMP","X2_SYSOBJ","X2_USROBJ","X2_POSLGT"}
		aAdd(aSX2, { 'NWG' , "" , "" , 'LISTA DE IMPRESSAO FOLLOW-UP' ,'LISTA DE IMPRESION FOLLOW-UP' ,'FOLLOW-UP PRINT LIST', '' ,	'C' , 0	, '' , 'NWG_FILIAL+NWG_FILORI+NWG_CAJURI+NWG_CODFOL' , "S" , "C" ,"C"	})

	ElseIF cAtu == "95" //"Ajuste de gatilhos da rotina Valores em Discussão"

		CMPUpdField( "SX3", 2, "NSY_CENVOL", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CFCMUL", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CFCOR1", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CFCOR2", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CFCORC", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CFCORT", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CFJUR1", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CFMUL2", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CFMULC", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CFMULT", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CJUIZ" , "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CMOCON", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CMOEJ1", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CMOEJ2", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CMOEJC", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CMOEJT", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CMOEJU", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CMOEM1", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CMOEM2", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CMOEMC", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CMOEMT", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CMOEMU", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CMOIN1", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CMOIN2", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CMOPED", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CMOTRI", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CPEVLR", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_CPROG" , "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_DMOIN2", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_FCJUR1", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_FCJUR2", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_FCJURC", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_FCJURT", "X3_TRIGGER", 'S' )
		CMPUpdField( "SX3", 2, "NSY_FCJURO", "X3_TRIGGER", 'S' )

		//   {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
		aAdd( aSX7, { 'NSY_CENVOL', '001', 'NT9->NT9_NOME', 'NSY_DENVOL', 'P', 'S', 'NT9', 1, "xFilial('NT9')+M->NSY_CENVOL", '', 'S'} )
		aAdd( aSX7, { 'NSY_CFCMUL', '001', 'NW7->NW7_DESC', 'NSY_DFCMUL', 'P', 'S', 'NW7', 1, "xFilial('NW7')+M->NSY_CFCMUL", '', 'S'} )
		aAdd( aSX7, { 'NSY_CFCOR1', '001', 'NW7->NW7_DESC', 'NSY_DFCOR1', 'P', 'S', 'NW7', 1, "xFilial('NW7')+M->NSY_CFCOR1", '', 'S'} )
		aAdd( aSX7, { 'NSY_CFCOR2', '001', 'NW7->NW7_DESC', 'NSY_DFCOR2', 'P', 'S', 'NW7', 1, "xFilial('NW7')+M->NSY_CFCOR2", '', 'S'} )
		aAdd( aSX7, { 'NSY_CFCORC', '001', 'NW7->NW7_DESC', 'NSY_DFCORC', 'P', 'S', 'NW7', 1, "xFilial('NW7')+M->NSY_CFCORC", '', 'S'} )
		aAdd( aSX7, { 'NSY_CFCORT', '001', 'NW7->NW7_DESC', 'NSY_DFCORT', 'P', 'S', 'NW7', 1, "xFilial('NW7')+M->NSY_CFCORT", '', 'S'} )
		aAdd( aSX7, { 'NSY_CFJUR1', '001', 'NW7->NW7_DESC', 'NSY_DFCMU1', 'P', 'S', 'NW7', 1, "xFilial('NW7')+M->NSY_CFJUR1", '', 'S'} )
		aAdd( aSX7, { 'NSY_CFMUL2', '001', 'NW7->NW7_DESC', 'NSY_DFCMU2', 'P', 'S', 'NW7', 1, "xFilial('NW7')+M->NSY_CFMUL2", '', 'S'} )
		aAdd( aSX7, { 'NSY_CFMULC', '001', 'NW7->NW7_DESC', 'NSY_DFCMUC', 'P', 'S', 'NW7', 1, "xFilial('NW7')+M->NSY_CFMULC", '', 'S'} )
		aAdd( aSX7, { 'NSY_CFMULT', '001', 'NW7->NW7_DESC', 'NSY_DFCMUT', 'P', 'S', 'NW7', 1, "xFilial('NW7')+M->NSY_CFMULT", '', 'S'} )
		aAdd( aSX7, { 'NSY_CJUIZ' , '001', 'NQH->NQH_NOME', 'NSY_DJUIZ' , 'P', 'S', 'NQH', 1, "xFilial('NQH')+M->NSY_CJUIZ" , '', 'S'} )
		aAdd( aSX7, { 'NSY_CMOCON', '001', 'CTO->CTO_SIMB', 'NSY_DMOCON', 'P', 'S', 'CTO', 1, "xFilial('CTO')+M->NSY_CMOCON", '', 'S'} )
		aAdd( aSX7, { 'NSY_CMOEJ1', '001', 'CTO->CTO_SIMB', 'NSY_SIMBJ1', 'P', 'S', 'NTO', 1, "xFilial('CTO')+M->NSY_CMOEJ1", '', 'S'} )
		aAdd( aSX7, { 'NSY_CMOEJ2', '001', 'CTO->CTO_SIMB', 'NSY_SIMBJ2', 'P', 'S', 'CTO', 1, "xFilial('CTO')+M->NSY_CMOEJ2", '', 'S'} )
		aAdd( aSX7, { 'NSY_CMOEJC', '001', 'CTO->CTO_SIMB', 'NSY_SIMBJC', 'P', 'S', 'CTO', 1, "xFilial('CTO')+M->NSY_CMOEJC", '', 'S'} )
		aAdd( aSX7, { 'NSY_CMOEJT', '001', 'CTO->CTO_SIMB', 'NSY_SIMBJT', 'P', 'S', 'CTO', 1, "xFilial('CTO')+M->NSY_CMOEJT", '', 'S'} )
		aAdd( aSX7, { 'NSY_CMOEJU', '001', 'CTO->CTO_SIMB', 'NSY_SIMBMJ', 'P', 'S', 'CTO', 1, "xFilial('CTO')+M->NSY_CMOEJU", '', 'S'} )
		aAdd( aSX7, { 'NSY_CMOEM1', '001', 'CTO->CTO_SIMB', 'NSY_SIMBM1', 'P', 'S', 'CTO', 1, "xFilial('CTO')+M->NSY_CMOEM1", '', 'S'} )
		aAdd( aSX7, { 'NSY_CMOEM2', '001', 'CTO->CTO_SIMB', 'NSY_SIMBM2', 'P', 'S', 'CTO', 1, "xFilial('CTO')+M->NSY_CMOEM2", '', 'S'} )
		aAdd( aSX7, { 'NSY_CMOEMC', '001', 'CTO->CTO_SIMB', 'NSY_SIMBMC', 'P', 'S', 'CTO', 1, "xFilial('CTO')+M->NSY_CMOEMC", '', 'S'} )
		aAdd( aSX7, { 'NSY_CMOEMT', '001', 'CTO->CTO_SIMB', 'NSY_SIMBMT', 'P', 'S', 'NW7', 1, "xFilial('CTO')+M->NSY_CMOEMC", '', 'S'} )
		aAdd( aSX7, { 'NSY_CMOEMU', '001', 'CTO->CTO_SIMB', 'NSY_SIMBMM', 'P', 'S', 'CTO', 1, "xFilial('CTO')+M->NSY_CMOEMU", '', 'S'} )
		aAdd( aSX7, { 'NSY_CMOIN1', '001', 'CTO->CTO_SIMB', 'NSY_DMOIN1', 'P', 'S', 'CTO', 1, "xFilial('CTO')+M->NSY_CMOIN1", '', 'S'} )
		aAdd( aSX7, { 'NSY_CMOIN2', '001', 'CTO->CTO_SIMB', 'NSY_DMOIN2', 'P', 'S', 'CTO', 1, "xFilial('CTO')+M->NSY_CMOIN2", '', 'S'} )
		aAdd( aSX7, { 'NSY_CMOPED', '001', 'CTO->CTO_SIMB', 'NSY_DMOPED', 'P', 'S', 'CTO', 1, "xFilial('CTO')+M->NSY_CMOPED", '', 'S'} )
		aAdd( aSX7, { 'NSY_CMOTRI', '001', 'CTO->CTO_SIMB', 'NSY_DMOTRI', 'P', 'S', 'CTO', 1, "xFilial('CTO')+M->NSY_CMOTRI", '', 'S'} )
		aAdd( aSX7, { 'NSY_CPEVLR', '001', 'NSP->NSP_DESC', 'NSY_DPEVLR', 'P', 'S', 'NSP', 1, "xFilial('NSP')+FwFldGet('NSY_CPEVLR')", '', 'S'} )
		aAdd( aSX7, { 'NSY_CPROG',  '001', 'NQ7->NQ7_DESC', 'NSY_DPROG',  'P', 'S', 'NQ7', 1, "xFilial('NQ7')+M->NSY_CPROG", '', 'S'} )
		aAdd( aSX7, { 'NSY_DMOIN2', '001', 'CTO->CTO_SIMB', 'NSY_DMOIN2', 'P', 'S', 'CTO', 1, "xFilial('CTO')+M->NSY_CMOIN2", '', 'S'} )
		aAdd( aSX7, { 'NSY_FCJUR1', '001', 'NW7->NW7_DESC', 'NSY_DFCJU1', 'P', 'S', 'NW7', 1, "xFilial('NW7')+M->NSY_FCJUR1", '', 'S'} )
		aAdd( aSX7, { 'NSY_FCJUR2', '001', 'NW7->NW7_DESC', 'NSY_DFCJU2', 'P', 'S', 'NW7', 1, "xFilial('NW7')+M->NSY_FCJUR2", '', 'S'} )
		aAdd( aSX7, { 'NSY_FCJURC', '001', 'NW7->NW7_DESC', 'NSY_DFCJUC', 'P', 'S', 'NW7', 1, "xFilial('NW7')+M->NSY_FCJURC", '', 'S'} )
		aAdd( aSX7, { 'NSY_FCJURT', '001', 'NW7->NW7_DESC', 'NSY_DFCJUT', 'P', 'S', 'NW7', 1, "xFilial('NW7')+M->NSY_FCJURT", '', 'S'} )
		aAdd( aSX7, { 'NSY_FCJURO', '001', 'NW7->NW7_DESC', 'NSY_DFCJUR', 'P', 'S', 'NW7', 1, "xFilial('NW7')+M->NSY_FCJURO", '', 'S'} )

		//ElseIF cAtu == "96" //As informações do Update 96 estavam sobrepondo com erros o update 92
		//Alinhado com Clovis para unificar é corrigir as alterações de dicionário desse update.

	ElseIF cAtu == "98" //"Cadastro de Incidentes, Vinculados e Relacionados"

		//          {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"              ,"X3_DESCENG"              ,"X3_PICTURE"     ,"X3_VALID"      ,"X3_USADO"                                                                                                                                                          ,"X3_RELACAO" ,"X3_F3"   ,"X3_NIVEL","X3_RESERV"          ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW" ,"X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}
		aAdd( aSX3, {'NSZ'       , '35'     ,'NSZ_FPRORI' ,'C'      ,8           ,0            , 'Fil pro orig', 'Fil pro orig', 'Fil pro orig','Filial Processo Origem'   , 'Filial Processo Origem' , 'FIlial Processo Origem' , ''              , ''             , Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) ,''           , ''       , 0        , Chr(254) + Chr(192) , ''       , ''         , 'U'       , 'S'       , 'A'       , 'R'        , ''         , ''         , ''       , ''         , ''         , ''         , ''      , ''         , '033'        , ''     , ''      , ''         , ''} )
		aAdd( aSX3, {'NVO'       , '02'     ,'NVO_FILORI' ,'C'      ,8           ,0            , 'Cod. Fil Ori', 'Cod. Fil Ori', 'Cod. Fil Ori','Cod. Filial Origem'       , 'Cod. Filial Origem'     , 'Cod. Filial Origem'     , ''              , ''             , Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) ,''           , ''       , 0	     , Chr(254) + Chr(192) , ''       , ''         , 'U'       , 'S'       , 'A'       , 'R'        , ''         , ''         , ''       , ''         , ''         , ''         , ''      , ''         , '033'        , ''     , ''      , ''         , ''} )
		aAdd( aSX3, {'NVO'       , '04'     ,'NVO_FILDES' ,'C'      ,8           ,0            , 'Cod. Fil Des', 'Cod. Fil Des', 'Cod. Fil Des', 'Cod. Filial Destino'     ,'Cod. Filial Destino'     , 'Cod. Filial Destino'    , ''              , ''             , Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , ''          , ''       , 0        , Chr(254) + Chr(192) , ''       , ''         , 'U'       , 'N'       , 'A'       , 'R'        , ''         , ''         , ''       , ''         , ''         , ''         , ''      , ''         , '033'        , ''     , ''      , ''         , ''} )
		aAdd( aSX3, {'NXX'       , '02'     ,'NXX_FILORI' ,'C'      ,8           ,0            , 'Cod Fil Ori' , 'Cod Fil Ori' , 'Cod Fil Ori', 'Cod Filial Origem'        , 'Cod Filial Origem'      , 'Cod Filial Origem'      , ''              , ''             , Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , ''          , ''       , 0	     , Chr(254) + Chr(192) , ''       , ''         , 'U'       , 'S'       , 'A'       , 'R'        , ''         , ''         , ''       , ''         , ''         , ''         , ''      , ''         , '033'        , ''     , ''      , ''         , ''} )
		aAdd( aSX3, {'NXX'       , '04'     ,'NXX_FILDES' ,'C'      ,8           ,0            , 'Cod FIl Des' , 'Cod FIl Des' , 'Cod FIl Des', 'Codigo Filial Destino'    , 'Codigo Filial Destino'  , 'Codigo Filial Destino'  , ''              , ''             , Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , ''          , ''       , 0        , Chr(254) + Chr(192) , ''       , ''         , 'U'       , 'S'       , 'A'       , 'R'        , ''         , ''         , ''       , ''         , ''         , ''         , ''      , ''         , '033'        , ''     , ''      , ''         , ''} )

		//   aSIX    IND  ,ORD  , "CHAVE"                                              , "DESCRICAO"                                   ,"DESCSPA"                                      ,"DESCENG"                                      ,"PROPRI","F3" ,"NICKNAME","SHOWPESQ
		aAdd( aSIX, { 'NVO', '1', 'NVO_FILIAL+NVO_FILORI+NVO_CAJUR1+NVO_FILDES+NVO_CAJUR2', 'Cod. Fil Ori+Cod Ass Jur+Cod. Fil Des+Cod Ass Jur','Cod. Fil Ori+Cod Ass Jur+Cod. Fil Des+Cod Ass Jur','Cod. Fil Ori+Cod Ass Jur+Cod. Fil Des+Cod Ass Jur','U','', '', 'S'} )
		aAdd( aSIX, { 'NXX', '1', 'NXX_FILIAL+NXX_FILORI+NXX_CAJURO+NXX_FILDES+NXX_CAJURD', 'Cod Fil Ori+Cod Origem+Cod FIl Des+Cod Destino', 'Cod Fil Ori+Cod Origen+Cod FIl Des+Cod Destino', 'Cod Fil Ori+Cod Origen+Cod FIl Des+Cod Destino', 'U', '', '', 'S'} )

		// {"X9_DOM","X9_IDENT","X9_CDOM"	,"X9_EXPDOM","X9_EXPCDOM"	  ,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
		aAdd( aSX9, { 'NXX', '001',	'NSZ', 'NXX_FILDES+NXX_CAJURD', 'NSZ_FILIAL+NSZ_COD', 'S', '1', 'N', '', 'S', 'S', 'S', 'S'} )

	ElseIF cAtu == "99" //"Cadastro de Incidentes, Vinculados e Relacionados"

		//				     X1_GRUPO    ,X1_ORDEM	;X1_PERGUNT						   ;X1_PERSPA							      ;X1_PERENG					;X1_VARIAVL;X1_TIPO;X1_TAMANHO	;X1_DECIMAL ,X1_PRESEL 	, X1_GSC,X1_VALID	, X1_VAR01 	 , X1_DEF01	, X1_DEFSPA1, X1_DEFENG1, X1_CNT01 	, X1_VAR02	, X1_DEF02 		, "X1_DEFSPA2" 	, X1_DEFENG2, X1_CNT02 	,X1_VAR03, X1_DEF03 , X1_DEFSPA3	, X1_DEFENG3,X1_CNT03,X1_VAR04,X1_DEF04,X1_DEFSPA4,X1_DEFENG4,X1_CNT04,X1_VAR05,X1_DEF05, X1_DEFSPA5, X1_DEFENG5,X1_CNT05,X1_F3 ,X1_PYME,X1_GRPSXG, "X1_HELP" , X1_PICTURE
		aAdd( aSX1, {'JURG001'  , '05'	, 'Assunto Juridico ?'  , 'Assunto Juridico ?'   , 'Assunto Juridico ?' , 'MV_CH0' , 'C' , 3 ,  0 , 0 , 'G' ,  '' , 'MV_PAR05' , ''      , ''      , ''	     , '001' , '' , ''         , ''         , ''        , ''  , ''  ,  '' ,  '' ,  '' , '' , '' , '' , ''  , ''  , ''  , '' , '' , '' , '' , '' , 'NYB' , '' , '' , '' , '' } )

		aAdd( aSX1, {'JURG002'  , '05'	, 'Assunto Juridico ?'  , 'Assunto Juridico ?'   , 'Assunto Juridico ?' , 'MV_CH0' , 'C' , 3 ,  0 , 0 , 'G' ,  '' , 'MV_PAR05' , ''      , ''      , ''	     , '001' , '' , ''         , ''         , ''        , ''  , ''  ,  '' ,  '' ,  '' , '' , '' , '' , ''  , ''  , ''  , '' , '' , '' , '' , '' , 'NYB' , '' , '' , '' , '' } )

	ElseIf cAtu == "100" //"Atualizacao Integração Contabil"

		// Campos Tabela NV3
		aAdd( aSX3, { 'NV3', '02', 'NV3_FILORI', 'C', 8, 0, 'Filial Ori.', 'Filial Ori.', 'Filial Ori.', 'Filial Origem', 'Filial Origem', 'Filial Origem', '', '', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'', '', 0, Chr(254) + Chr(192), '', '', 'U', 'S', 'A'	, 'R'	, '', '', '', '', '', '', '', '', '033', '', '', '', '', '', 'N', 'N', ''} )

		// Campos Tabela NT2
		aAdd( aSX3, { 'NT2', '02', 'NT2_FILDES', 'C', 8, 0, 'Fil. Destino', 'Fil. Destino', 'Fil. Destino', 'Filial Destino'    , 'Filial Destino'        , 'Filial Destino', '', ''                                           , Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ''                  , 'SM0EMP'   , 0 , Chr(254) + Chr(192),'' ,'','U', 'S','A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', ''} )
		aAdd( aSX3, { 'NT2', '50', 'NT2_CNATUT', 'C', 10,0, 'Natureza'    ,'Modalidad'    ,'Class'        , 'Código da Natureza', 'Codigo de la modalidad', 'Class Code'    , '', 'J98ValNat( .T. ,M->NT2_FILDES) .Or. Vazio()', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETMV("MV_JNATGAR")', 'SEDNT2', 1 , Chr(132) + Chr(192), '','', '', 'N','A', 'R', '', '', '', '', '', '',"JurLAltera('NT2')", '', '', '', '', '', ''} )
		aAdd( aSX3, { 'NT2', '02', 'NT2_FILDES', 'C', 8, 0, 'Fil. Destino', 'Fil. Destino', 'Fil. Destino', 'Filial Destino', 'Filial Destino', 'Filial Destino', '', '', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), '', 'SM0EMP', 0, Chr(254) + Chr(192), '', '', 'U', 'S', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'N', 'N', ''} )
		aAdd( aSX3, { 'NT2', '50', 'NT2_CNATUT', 'C', 10,0, 'Natureza', 'Modalidad', 'Class', 'Código da Natureza', 'Codigo de la modalidad', 'Class Code', '', 'J98ValNat( .T. ,M->NT2_FILDES) .Or. Vazio()', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), 'GETMV("MV_JNATGAR")', 'SEDNT2', 1, Chr(132) + Chr(192), '', '', '', 'N', 'A', 'R', '', '', '', '', '', '', "JurLAltera('NT2')", '', '', '', 'S', '', '', 'N', 'N', 'N', ''} )
		aAdd( aSX3, { 'NT2', '51', 'NT2_CTIPOT', 'C', 3, 0, 'Tipo Título', 'Tipo Titulo', 'Bill Type', 'Código do tipo do título', 'Codigo de tipo de titulo', 'Bill type code', '', 'ExistCpo("SX5","05"+M->NT2_CTIPOT) .Or. Vazio()', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), '', '05', 1, Chr(132) + Chr(192), '', '', '', 'N', 'A', 'R', '', '', '', '', '', '', "JurLAltera('NT2')", '', '', '', 'S', '', '', 'N', '', 'N', ''} )
		aAdd( aSX3, { 'NT2', '52', 'NT2_CFORNT', 'C', 6, 0, 'Fornecedor', 'Proveedor', 'Supplier', 'Código do fornecedor', 'Codigo del proveedor', 'Supplier Code', '@!', 'Vazio() .Or. J98FORVAL()', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), '', 'FORNT2', 1, Chr(132) + Chr(192), '', 'S', '', 'N', 'A', 'R', '', '', '', '', '', '', "JurLAltera('NT2')", '', '001', '', 'S', '', '', 'N', 'N', 'N', ''} )
		aAdd( aSX3, { 'NT2', '53', 'NT2_LFORNT', 'C', 2, 0, 'Loja', 'Tienda', 'Store', 'Loja do fornecedor', 'Tienda del proveedor', 'Supplier Store', '@!', 'Vazio() .Or. J98FORVAL()', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), '', '', 1, Chr(132) + Chr(192), '', 'S', '', 'N', 'A', 'R', '', '', '', '', '', '', "JurLAltera('NT2')", '', '002', '', 'S', '', '', 'N', 'N', 'N', ''} )
		aAdd( aSX3, { 'NT2', '55', 'NT2_CGRUAP', 'C', 6, 0, 'Grupo Aprov', 'Grupo Aprov', 'Grupo Aprov', 'Grupo Aprovacao', 'Grupo Aprovacao', 'Grupo Aprovacao', '', 'Vazio() .Or. J98SALVAL()', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), '', 'SALNT2', 0, Chr(254) + Chr(192), '', '', 'U', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'N', 'N', ''} )

		// Campos Tabela NT3
		aAdd( aSX3, { 'NT3', '02', 'NT3_FILDES', 'C', 8, 0, 'Fil. Destino', 'Fil. Destino', 'Fil. Destino', 'Filial de Destino', 'Filial de Destino', 'Filial de Destino', '', '', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), '', 'SM0EMP', 0, Chr(254) + Chr(192), '', '', 'U', 'S', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'N', 'N', ''} )
		aAdd( aSX3, { 'NT3', '24', 'NT3_CNATUT', 'C', 10,0, 'Natureza', 'Modalidad', 'Class', 'Código da Natureza','Codigo de la modalidad', 'Class Code', '', 'J98ValNat( .T. ,M->NT3_FILDES) .Or. Vazio()', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), '', 'SEDNT3', 1, Chr(132) + Chr(192), '', '', '', 'N', 'A', 'R', '', '', '', '', '', '', "JurLAltera('NT3')", '', '', '', 'S', '', '', 'N', '', 'N', ''} )
		aAdd( aSX3, { 'NT3', '26', 'NT3_CFORNT', 'C', 6, 0, 'Fornecedor', 'Proveedor', 'Supplier', 'Código do fornecedor', 'Codigo del proveedor', 'SupplierCode', '@!', "Vazio() .Or. J98FORVAL('NT3')", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), '', 'FORNT3', 1, Chr(132) + Chr(192), '', 'S', '', 'N', 'A', 'R', '', '', '', '', '', '', "JurLAltera('NT3')", '', '001', '', 'S', '', '', 'N', '', 'N', ''} )
		aAdd( aSX3, { 'NT3', '27', 'NT3_LFORNT', 'C', 2, 0, 'Loja', 'Tienda', 'Store', 'Loja do fornecedor', 'Tienda del proveedor', 'Supplier Store', '@!', "Vazio() .Or. J98FORVAL('NT3')"	, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), '', '', 1, Chr(132) + Chr(192), '', 'S', '', 'N', 'A', 'R', '', '', '', '', '', '', "JurLAltera('NT3')", '', '002', '', 'S', '', '', 'N', '', 'N', ''} )
		aAdd( aSX3, { 'NT3', '29', 'NT3_CONDPG', 'C', 3, 0, 'Cond Pgto', 'Cond Pago', 'Paymt Term', 'Código condição de pgto', 'Codigo condicion de pago', 'Paymt term code', '', 'Vazio() .Or. J98COPVAL()', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), '', 'SE4NT3', 1, Chr(132) + Chr(192), '', '', '', 'N', 'A', 'R', '', '', '', '', '', '', "JurLAltera('NT3')", '', '', '', 'S', '', '', 'N', '', 'N', ''} )
		aAdd( aSX3, { 'NT3', '30', 'NT3_PRODUT', 'C', 15,0, 'Produto', 'Producto', 'Product', 'Código do Produto', 'Codigo del Producto', 'Product Coe', '@!', 'Vazio() .Or. J99PROVAL()', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),  '',  'SB1NT3', 1, Chr(132) + Chr(192), '',  '',  '', 'N', 'A', 'R', '', '', '', '', '', '',  "JurLAltera('NT3')",  '',  '030', '', 'S', '', '', 'N', 'N',  'N',  ''} )

		// Consulta SB1NT3
		aAdd( aSXB, { 'SB1NT3', '1', '01', 'RE', 'Produtos', 'Produtos', 'Produtos', 'SB1'} )
		aAdd( aSXB, { 'SB1NT3', '2', '01', '01', '', '', '', "J99F3SB1('NT3MASTER','NT3_FILDES')"} )
		aAdd( aSXB, { 'SB1NT3', '5', '01', '', '', '', '', 'SB1->B1_COD'} )

		// Consulta SEDNT2
		aAdd( aSXB, { 'SEDNT2', '1', '01', 'RE', 'Natureza por filial.', 'Natureza por filial.', 'Natureza por filial.', 'SED'} )
		aAdd( aSXB, { 'SEDNT2', '2', '01', '01', '', '', '', "J98F3SED('NT2MASTER','NT2_FILDES')"} )
		aAdd( aSXB, { 'SEDNT2', '5', '01', '', '', '', '', 'SED->ED_CODIGO'} )

		// Consulta SEDNT3
		aAdd( aSXB, { 'SEDNT3', '1', '01', 'RE', 'Natureza por Filial.', 'Natureza por Filial.', 'Natureza por Filial.', 'SED'} )
		aAdd( aSXB, { 'SEDNT3', '2', '01', '01', '', '', '', "J98F3SED('NT3MASTER','NT3_FILDES')"} )
		aAdd( aSXB, { 'SEDNT3', '5', '01', '', '', '', '', 'SED->ED_CODIGO'} )

		// Consulta SE4NT3
		aAdd( aSXB, { 'SE4NT3', '1', '01', 'RE', 'Condicao Pagamento', 'Condicao Pagamento', 'Condicao Pagamento', 'SE4'} )
		aAdd( aSXB, { 'SE4NT3', '2', '01', '01', '', '', '', "J99F3SE4('NT3MASTER','NT3_FILDES')"} )
		aAdd( aSXB, { 'SE4NT3', '5', '01', '', '', '', '', 'SE4->E4_CODIGO'} )

		// Consulta FORNT2
		aAdd( aSXB, { 'FORNT2', '1', '01', 'RE', 'Fornecedor / Filial', 'Fornecedor / Filial', 'Fornecedor / Filial', 'NT2'} )
		aAdd( aSXB, { 'FORNT2', '2', '01', '01', '', '', '', "J98F3SA2('NT2MASTER','NT2_FILDES')"} )
		aAdd( aSXB, { 'FORNT2', '4', '01', '02', 'Codigo', 'Codigo', 'Supplier', 'A2_COD'} )
		aAdd( aSXB, { 'FORNT2', '4', '01', '03', 'Loja', 'Tienda', 'Unit', 'A2_LOJA'} )
		aAdd( aSXB, { 'FORNT2', '4', '01', '04', 'Razao Social', 'Razon Social', 'Company Name', 'A2_NOME'} )
		aAdd( aSXB, { 'FORNT2', '4', '02', '01', 'Filial', 'Sucursal', 'Branch', 'A2_FILIAL'} )
		aAdd( aSXB, { 'FORNT2', '4', '02', '02', 'Codigo', 'Codigo', 'Supplier', 'A2_COD'} )
		aAdd( aSXB, { 'FORNT2', '4', '02', '03', 'Loja', 'Tienda', 'Unit', 'A2_LOJA'} )
		aAdd( aSXB, { 'FORNT2', '4', '02', '04', 'Razao Social', 'Razon Social', 'Company Name', 'A2_NOME'} )
		aAdd( aSXB, { 'FORNT2', '5', '01', '', '', '', '', 'SA2->A2_COD'} )
		aAdd( aSXB, { 'FORNT2', '5', '02', '', '', '', '', 'SA2->A2_LOJA'} )

		// Consulta FORNT3
		aAdd( aSXB, { 'FORNT3', '1', '01', 'RE', 'Forncedor / Filial', 'Forncedor / Filial', 'Forncedor / Filial', 'NT3'} )
		aAdd( aSXB, { 'FORNT3', '2', '01', '01', '', '', '', "J98F3SA2('NT3MASTER','NT3_FILDES')"} )
		aAdd( aSXB, { 'FORNT3', '4', '01', '02', 'Codigo', 'Codigo', 'Codigo', 'A2_COD'} )
		aAdd( aSXB, { 'FORNT3', '4', '01', '03', 'Loja', 'Loja', 'Loja', 'A2_LOJA'} )
		aAdd( aSXB, { 'FORNT3', '4', '01', '04', 'Razao Social', 'Razao Social', 'Razao Social', 'A2_NOME'} )
		aAdd( aSXB, { 'FORNT3', '4', '02', '01', 'Filial', 'Filial', 'Filial', 'A2_FILIAL'} )
		aAdd( aSXB, { 'FORNT3', '4', '02', '02', 'Codigo', 'Codigo', 'Codigo', 'A2_COD'} )
		aAdd( aSXB, { 'FORNT3', '4', '02', '03', 'Loja', 'Loja', 'Loja', 'A2_LOJA'} )
		aAdd( aSXB, { 'FORNT3', '4', '02', '04', 'Razao Social', 'Razao Social', 'Razao Social', 'A2_NOME'} )
		aAdd( aSXB, { 'FORNT3', '5', '01', '', '', '', '', 'SA2->A2_COD'} )
		aAdd( aSXB, { 'FORNT3', '5', '02', '', '', '', '', 'SA2->A2_LOJA'} )

		// Consulta SALNT2
		aAdd( aSXB, { 'SALNT2', '1', '01', 'RE', 'Grupo Aprovador     ', 'Grupo Aprovador     ', 'Grupo Aprovador     ', 'SAL'} )
		aAdd( aSXB, { 'SALNT2', '2', '01', '01', '', '', '', "J98F3SAL('NT2MASTER','NT2_FILDES')"} )
		aAdd( aSXB, { 'SALNT2', '5', '01', '', '', '', '', 'SAL->AL_COD'} )

		//{"X7_CAMPO"  ,"X7_SEQUENC"," X7_REGRA"          ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK" ,"X7_ALIAS"	,"X7_ORDEM","X7_CHAVE",	"X7_CONDIC","X7_PROPRI"}
		aAdd( aSX7, { 'NT2_FILDES', '001'       , "''"                ,'NT2_CNATUT', 'P'     , 'N'       ,''          ,0        , ''         ,  "!EMPTY('M->NT2_FILDES')", 'S'} )
		aAdd( aSX7, { 'NT2_FILDES', '002'       , "''"                ,'NT2_CGRUAP', 'P'     , 'N'       ,''          ,0        , ''         ,  "!EMPTY('M->NT2_FILDES')", 'S'} )
		aAdd( aSX7, { 'NT2_CTPGAR', '004'       , "J98GruApro()"      ,'NT2_CGRUAP', 'P'     , 'N'       ,''          ,0        , ''         ,  ""                       , 'S'} )

		//aSiX     IND  ,ORD,"CHAVE"                  , "DESCRICAO"	,"DESCSPA"  ,"DESCENG"  ,"PROPRI","F3"		,"NICKNAME","SHOWPESQ
		aAdd( aSIX, { 'NV3','1','NV3_FILIAL+NV3_COD+NV3_FILORI', 'Código', 'Codigo', 'Code', 'U', '', '', 'N'} )
		aAdd( aSIX, { 'NV3','2','NV3_FILIAL+NV3_CAJURI+NV3_CODLAN+NV3_TIPOL+NV3_TIPOM+NV3_LA+NV3_FILORI','Cod Ass Jur + Cod Movim + Tipo Lan + Tipo Mov + Contabiliza?','Cod As Jur + Cod Movim + Tipo Asto + Tipo Mov + Contabiliza','L. Mat. Code + Trans Code + Entry Type + Trans Type + Account?', 'U', '', '', 'N'} )
		aAdd( aSIX, { 'NV3','3','NV3_FILIAL+DTOS(NV3_DATA)+NV3_CAJURI+NV3_CODLAN+NV3_FILORI', 'Data Movim + Cod Ass Jur + Cod Movim', 'Fecha Mov + Cod As Jur + Cod Movim', 'Trans. Date + L. Mat. Code + Trans Code', 'U', '', '', 'N'} ) //SHOWPESQ
		aAdd( aSIX, { 'NV3','4','NV3_FILIAL+NV3_PEDIDO+NV3_FILORI','Ped. Compra', 'Ped. Compra', 'Purchase Ord', 'U', '', '', 'S'} ) //SHOWPESQ
		aAdd( aSIX, { 'NV3','5','NV3_FILIAL+NV3_CAJURI+NV3_CODLAN+NV3_TIPOM+NV3_TIPOL+NV3_FILORI','Cod Ass Jur + Cod Movim + Tipo Mov + Tipo Lan', 'Cod As Jur + Cod Movim + Tipo Mov + Tipo Asto', 'L. Mat. Code + Trans Code + Trans Type + Entry Type', 'U', '', '', 'S'} ) //SHOWPESQ

		//aSX2
		CMPSXField("SX2", "NV3", "X2_UNICO", "NV3_FILIAL+NV3_COD+NV3_FILORI")

	ElseIf cAtu == "101" //"Relatório por assunto jurídico"

		//          {"XB_ALIAS" ,"XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI" ,"XB_DESCSPA" ,"XB_DESCENG" ,"XB_CONTEM"         }
		aAdd( aSXB, {'NQ9CPO'   ,  '1'    , '01'   , 'RE'      , 'Campos'   , 'Campos'    , 'Campos'    , ''                 })
		aAdd( aSXB, {'NQ9CPO'   ,  '2'    , '01'   , '01'      , ''         , ''          , ''          , 'JA008F3CPO()'     })
		aAdd( aSXB, {'NQ9CPO'   ,  '5'    , '02'   , ''        , ''         , ''          , ''          , 'JURSX3->X3_CAMPO' })

		//          {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"                 ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE"         ,"X3_VALID"                                              ,"X3_USADO" ,"X3_RELACAO" ,"X3_F3"   ,"X3_NIVEL","X3_RESERV"          ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"      ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR","X3_WHEN"  ,"X3_INIBRW" ,"X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}
		aAdd( aSX3, {'NQ9'       , '07'     , 'NQ9_CCAMPO', 'C'     , 10         , 0           , 'Campo Ass Ju' , 'Campo Ass Ju' , 'Campo Ass Ju' , 'Campo Assunto Juridico'    , 'Campo Assunto Juridico'   , 'Campo Assunto Juridico'   , '@'         , 'Vazio() .OR. (JurExistSX3(M->NQ9_CCAMPO) .And. JA008VlCPO())' , X3_UnOB_R , ''          , 'NQ9CPO' , 0        , Chr(254) + Chr(192) , ''       , ''         , 'U'       , 'S'       , 'A'       , 'R'        , ''         , ''         , ''            , ''          , ''          , ''         , ''        , ''         , ''        , ''        , 'S'     , ''         , ''        , ''        , 'N'        , 'N'       , ''      })
		aAdd( aSX3, {'NQY'       , '06'     , 'NQY_CFGJUR', 'C'     , 1          , 0           , 'Usa Ass Jur?' , 'Usa Ass Jur?' , 'Usa Ass Jur?' , 'Utiliza Assunto Juridico'  , 'Utiliza Assunto Juridico' , 'Utiliza Assunto Juridico' , '@'         , "Vazio() .Or. Pertence('12')"                                  , X3_UnOB_R , '1'         , ''       , 0        , Chr(254) + Chr(192) , ''       , ''         , 'U'       , 'S'       , 'A'       , 'R'        , ''         , ''         , '1=Sim;2=Não' , ''          , ''          , ''         , ''        , ''         , ''        , ''        , 'S'     , ''         , ''        , ''        , 'N'        , 'N'       , ''      })

	ElseIf cAtu == "102" //"Ajustes na tabela Tipo de Assunto X Pesquisa"

		//aSiX     IND  ,ORD,"CHAVE"                            , "DESCRICAO"	               ,"DESCSPA"                     ,"DESCENG"                   ,"PROPRI","F3"		,"NICKNAME","SHOWPESQ
		aAdd( aSIX, {'NVJ','1','NVJ_FILIAL+NVJ_CASJUR+NVJ_CPESQ','Cod Assunto + Pesquisa','Cod Tema','Subject Code','U','','','S'} )
		aAdd( aSIX, {'NVJ','2','NVJ_FILIAL+NVJ_CPESQ','Pesquisa','Pesquisa','Pesquisa','U','','','S'} )

		// Exclusão do Indice 3 - Não é mais utilizado pelo sistema
		//--------------------------------------------------------------------------------------------------
		If SIX->(DbSeek('NVJ3'))
			RecLock('SIX', .F.)
			dbDelete()
			MsUnlock()
		EndIf
		//--------------------------------------------------------------------------------------------------

		CMPUpdField( "SX2", 1, "NVJ", "X2_UNICO", "NVJ_FILIAL+NVJ_CASJUR+NVJ_CPESQ" )

		//"ARQ"	,"ORD"	,"CAMPO"		,"TIPO","TAM"	,"D	,"TITULO"	 				,"TITSPA"				,"TITENG"				,"DESCRIC" 					,"DESCSPA"				 		,"DESCENG"	 					,"PICTURE"	, "VALID"																										, "USADO"																																													,"RELACAO"	 																																																				,"F3"		,"NVL"	,"RESERV"				,"CHECK"	,"TRIGGER"	,"PROPRI"	,"BROWSE" 	,"VISUAL" 	,"CONTEXT"	,"OBRIGAT","VLDUSER" ,"CBOX", "CBOXSPA", "CBOXENG", "PICTVAR","WHEN" ,"INIBRW","GRPSXG" ,"FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
		aAdd( aSX3, {'NVJ'	,'01'	,'NVJ_FILIAL'	,'C'	,8		,0	,'Filial'					,'Sucursal'			,'Branch'				,'Filial do Sistema'			,'Sucursal del Sistema'		,'System Branch'				,''			,''																												, Chr(32) + Chr(32) + Chr(32) + Chr(32) + Chr(32) +Chr(32) + Chr(32) + Chr(32) + Chr(32) + Chr(32) +Chr(32) + Chr(32) + Chr(32) + Chr(32) + Chr(32)					,''																																																							,''			,0		,Chr(128) + Chr(128)	,''			,''			,''			,'N'		,'A'		,'R'	,''		,''		,''		,''		,''			,''		,''		,''																		,'033'	,''		,'N'	,'N'	,''		} )
		aAdd( aSX3, {'NVJ'	,'02'	,'NVJ_CASJUR'	,'C'	,3		,0	,'Cod Assunto'			,'Cod Tema'			,'Subject Code'		,'Codigo Tipo de Assunto'	,'Codigo Tipo de Tema'		,'Subject Type Code'			,''			,'Vazio().OR.(ExistCPO("NYB",M->NVJ_CASJUR).AND.ExistChav("NVJ",M->NVJ_CASJUR+M->NVJ_CPESQ,1))'	, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																																																							,'NYB'		,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,''		,''		,''		,''		,''			,''		,''		,''																		,''		,''		,''		,''		,'N'	} )
		aAdd( aSX3, {'NVJ'	,'03'	,'NVJ_DASJUR'	,'C'	,100	,0	,'Desc Assunto'			,'Desc Asunto'		,'Subj. Desc.'		,'Descricao Tipo Assunto'	,'Descripcion Tipo Asunto'	,'Descr. of Subject Type'	,''			,''																												, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NYB' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NYB' + DUPLAS  + ')+NVJ->NVJ_CASJUR,' + DUPLAS  + 'NYB_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')'	,''			,0		,Chr(254) + Chr(192)	,''			,''			,''			,'S'		,'V'		,'V'	,''		,''		,''		,''		,''			,''		,''		,'Posicione("NYB",1,xFilial("NYB")+NVJ->NVJ_CASJUR,"NYB_DESC")',''		,''		,''		,''		,'N'	} )
		aAdd( aSX3, {'NVJ'	,'04'	,'NVJ_CPESQ'	,'C'	,3		,0	,'Cod Pesquisa'			,'Cod Pesquisa'		,'Cod Pesquisa'		,'Codigo Pesquisa'			,'Codigo Pesquisa'			,'Codigo Pesquisa'			,''			,'Vazio().OR.(ExistCPO("NVG",M->NVJ_CPESQ))'																, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																																																							,'NVGCPE'	,0		,Chr(254) + Chr(192)	,''			,'S'		,'U'		,'N'		,'A'		,'R'	,'€'	,''		,''		,''		,''			,''		,''		,''																		,''		,''		,'',''	,''		,''		} )
		aAdd( aSX3, {'NVJ'	,'05'	,'NVJ_PESQUI'	,'C'	,50		,0	,'Pesquisa'				,'Desc Busqued'		,'Search'				,'Descrição Pesquisa'		,'Descripcion Busqueda'		,''								,''			,''																												, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,"IF(!INCLUI,POSICIONE('NVG',1,XFILIAL('NVG')+NVJ->NVJ_CPESQ,'NVG_DESC'),'')"																																	,''			,0		,Chr(151) + Chr(192)	,''			,''			,''			,'N'		,'V'		,'V'	,''		,''		,''		,''		,''			,''		,''		,"POSICIONE('NVG',1,XFILIAL('NVG')+NVJ->NVJ_CPESQ,'NVG_DESC')"	,''		,''		,''		,''		,'N'	} )

		//{"X7_CAMPO"  ,"X7_SEQUENC"," X7_REGRA","X7_CDOMIN" ,"X7_TIPO","X7_SEEK" ,"X7_ALIAS"	,"X7_ORDEM","X7_CHAVE"                                        ,	"X7_CONDIC"            ,"X7_PROPRI"}
		aAdd( aSX7, {'NVJ_CASJUR','001','NYB->NYB_DESC','NVJ_DASJUR','P','N','NYB',0,'','','S'} )
		aAdd( aSX7, {'NVJ_CASJUR','002','""','NVJ_DASJUR','P','N','',0,'EMPTY(NVJ_CASJUR)','EMPTY(NVJ_CASJUR)','S'} )
		aAdd( aSX7, {'NVJ_CPESQ'		, '001'	,'NVG->NVG_DESC'		,'NVJ_PESQUI','P'		,'S'	,'NVG',1	,'xFilial("NVG")+M->NVJ_CPESQ'	,'','S'} )

	ElseIf cAtu == "103" //"Cadastro tabelado de envolvidos"

		aAdd( aSX2, {"NZ2"  ,""    ,""      ,"Parte Contrária"					 ,"Parte Contraria"                 ,"Parte Contraria"						,""        ,"C"	,0        ,""       ,"NZ2_FILIAL+NZ2_COD"				  ,"S"	,"C"	    ,"C"	})

		aAdd( aSX3, {'NZ2'	,'01'	,'NZ2_FILIAL'	,'C'	,2		,0	,'Filial'					,'Sucursal'			,'Branch'				,'Filial do Sistema'			,'Sucursal del Sistema'		,'System Branch'				,''			,''															, Chr(32) + Chr(32) + Chr(32) + Chr(32) + Chr(32) +Chr(32) + Chr(32) + Chr(32) + Chr(32) + Chr(32) +Chr(32) + Chr(32) + Chr(32) + Chr(32) + Chr(32)						,''																								,''			,0		,Chr(128) + Chr(128)	,''			,''			,''			,'N'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,'033'	,''		,'N'	,'N'	,''	} )
		aAdd( aSX3, {'NZ2'	,'02'	,'NZ2_COD'	    ,'C'	,10		,0	,'Código'					,'Codigo'			,'Codigo'				,'Codigo'						,'Codigo'					,'Code'							,''			,'ExistChav("NZ2",M->NZ2_COD,1)'							, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,'GETSXENUM("NZ2","NZ2_COD")'																	,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'V'		,'R'	,'€'	,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NZ2'	,'03'	,'NZ2_NOME'	    ,'C'	,100	,0	,'Nome'						,'Nome'				,'Nome'					,'Nome do Envolvido'			,'Nome do Envolvido'		,'Nome do Envolvido'			,''			,''															, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,'€'	,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NZ2'	,'04'	,'NZ2_TIPOP'    ,'C'	,1		,0	,'Tipo Pessoa'				,'Tipo Pessoa'		,'Tipo Pessoa'			,'Tipo Pessoa'					,'Tipo Pessoa'				,'Tipo Pessoa'					,''			,'Pertence("12")'											, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,'€'	,''		,'1=Fisica;2=Juridica'		,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NZ2'	,'05'	,'NZ2_CGC'	    ,'C'	,14		,0	,'CNPJ/CPF'					,'CNPJ/CPF'			,'CNPJ/CPF'				,'Cnpj/Cpf da Parte'			,'Cnpj/Cpf da Parte'		,'Cnpj/Cpf da Parte'			,''			,'J184VLDCGC(M->NZ2_CGC) .OR. CGC(M->NZ2_CGC)'				, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,'€'	,''		,''							,''		,''			,'JUR184CGC()'	,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NZ2'	,'06'	,'NZ2_RG'	    ,'C'	,15		,0	,'RG'						,'RG'				,'RG'					,'RG da parte'					,'RG da parte'				,'RG da parte'					,''			,''															, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NZ2'	,'07'	,'NZ2_DDD'	    ,'C'	,3		,0	,'DDD'						,'DDD'				,'DDD'					,'Código do DDD'				,'Código do DDD'			,'Código do DDD'				,''			,''															, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NZ2'	,'08'	,'NZ2_TELEFO'   ,'C'	,20		,0	,'Telefone'					,'Telefone'			,'Telefone'				,'Telefone'						,'Telefone'					,'Telefone'						,''			,''															, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NZ2'	,'09'	,'NZ2_EMAIL' 	,'C'	,50		,0	,'E-mail'					,'E-mail'			,'E-mail'				,'E-mail da parte'				,'E-mail da parte'			,'E-mail da parte'				,''			,''															, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NZ2'	,'10'	,'NZ2_ESTADO' 	,'C'	,2		,0	,'Estado'					,'Estado'			,'Estado'				,'Estado'						,'Estado'					,'Estado'						,''			,'ExistCpo("SX5","12"+M->NZ2_ESTADO)'						, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,'12'		,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,'010'	,''		,''		,''		,''	} )
		aAdd( aSX3, {'NZ2'	,'11'	,'NZ2_CMUNIC' 	,'C'	,5		,0	,'Cód. Munic.'				,'Cód. Munic.'		,'Cód. Munic.'			,'Código do Município'			,'Código do Município'		,'Código do Município'			,''			,'Vazio() .OR. ExistCpo("CC2",M->NZ2_ESTADO+M->NZ2_CMUNIC)'	, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,'CC2NZ2'	,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NZ2'	,'12'	,'NZ2_DMUNIC' 	,'C'	,60		,0	,'Desc. Munic.'				,'Desc. Munic.'		,'Desc. Munic.'			,'Descrição do Município'		,'Descrição do Município'	,'Descrição do Município'		,''			,''															, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,'IF(!INCLUI,POSICIONE("CC2",1,XFILIAL("CC2")+NZ2->NZ2_ESTADO+NZ2->NZ2_CMUNIC,"CC2_MUN"),"")'	,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'V'		,'V'	,''		,''		,''							,''		,''			,''				,''		,'Posicione("CC2",1,xFilial("CC2")+NZ2->NZ2_ESTADO+NZ2->NZ2_CMUNIC,"CC2_MUN")'	,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NZ2'	,'13'	,'NZ2_CEP'	 	,'C'	,8		,0	,'CEP'						,'CEP'				,'CEP'					,'CEP'							,'CEP'						,'CEP'							,''			,''															, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NZ2'	,'14'	,'NZ2_ENDE'	 	,'C'	,80		,0	,'Endereço'					,'Endereço'			,'Endereço'				,'Endereço'						,'Endereço'					,'Endereço'						,''			,''															, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NZ2'	,'15'	,'NZ2_BAIRRO'	,'C'	,30		,0	,'Bairro'					,'Bairro'			,'Bairro'				,'Bairro'						,'Bairro'					,'Bairro'						,''			,''															, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NZ2'	,'16'	,'NZ2_CADVPC' 	,'C'	,5		,0	,'Advogado'					,'Advogado'			,'Advogado'				,'Cod Advg Parte Contraria'		,'Cod Advg Parte Contraria'	,'Cod Advg Parte Contraria'		,''			,'Vazio() .OR. ExistCpo("NRS",M->NZ2_CADVPC)'				, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,'NRS'		,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NZ2'	,'17'	,'NZ2_DADVPC' 	,'C'	,200	,0	,'Nome Advg'				,'Nome Advg'		,'Nome Advg'			,'Nome Advg Parte Contrária'	,'Nome Advg Parte Contrária','Nome Advg Parte Contrária'	,''			,'Vazio() .OR. ExistCpo("CC2",M->NZ2_ESTADO+M->NZ2_CMUNIC)'	, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,'IF(!INCLUI,POSICIONE("NRS",1,xFilial("NRS")+NZ2->NZ2_CADVPC,"NRS_DADVPC"),"")'				,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'V'		,'V'	,''		,''		,''							,''		,''			,''				,''		,'POSICIONE("NRS",1,xFilial("NRS")+NZ2->NZ2_CADVPC,"NRS_DADVPC")'				,''		,''		,''		,''		,''	} )

		aAdd( aSX3, {'NRS'	,'04'	,'NRS_OAB'		,'C'	,15		,0	,'Num. da OAB'				,'Num. da OAB'		,'Num. da OAB'			,'Num. do registro na OAB'		,'Num. do registro na OAB'	,'Num. do registro na OAB'		,''			,''															, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NRS'	,'05'	,'NRS_FONE'		,'C'	,15		,0	,'Fone Com'					,'Fone Com'			,'Fone Com'				,'Telefone Comercial'			,'Telefone Comercial'		,'Telefone Comercial'			,''			,''															, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NRS'	,'06'	,'NRS_EMAIL'	,'C'	,40		,0	,'E-mail'					,'E-mail'			,'E-mail'				,'E-mail'						,'E-mail'					,'E-mail'						,''			,''															, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NRS'	,'07'	,'NRS_EST'		,'C'	,2		,0	,'Estado'					,'Estado'			,'Estado'				,'Estado'						,'Estado'					,'Estado'						,''			,'ExistCpo("SX5","12"+M->NRS_EST)'							, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,'12'		,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'S'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,'010'	,''		,''		,''		,''	} )

		aAdd( aSX3, {'NT9'	,'04'	,'NT9_ENTIDA'   ,'C'	,3		,0	,'Entidade Ori'				,'Entidade Ori'		,'Entidade Ori'			,'Entidade Origem'				,'Entidade Origem'			,'Entidade Origem'				,''			,''															, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,'NT9ENT'	,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'N'		,'A'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )
		aAdd( aSX3, {'NT9'	,'05'	,'NT9_CODENT'   ,'C'	,10		,0	,'Cod. Entida'				,'Cod. Entida'		,'Cod. Entida'			,'Cod. Entidade Origem'			,'Cod. Entidade Origem'		,'Cod. Entidade Origem'			,''			,''															, Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,''																								,''			,0		,Chr(254) + Chr(192)	,''			,'S'		,''			,'N'		,'V'		,'R'	,''		,''		,''							,''		,''			,''				,''		,''																				,''		,''		,''		,''		,''	} )

		aAdd( aSiX, {"NZ2","1","NZ2_FILIAL+NZ2_COD"	             ,"Código"	                    ,"Codigo"	                ,"Codigo"	                 ,"S"     ,"" 	   ,""          ,"S"})
		aAdd( aSiX, {"NZ2","2","NZ2_FILIAL+NZ2_NOME"	         ,"Nome"	                    ,"Nome"	                	,"Nome"	   		             ,"S"     ,"" 	   ,""          ,"S"})

		//        { "X7_CAMPO"  ,"X7_SEQUENC" ," X7_REGRA"       , "X7_CDOMIN"     ,"X7_TIPO" ,"X7_SEEK" ,"X7_ALIAS"    ,"X7_ORDEM"     ,"X7_CHAVE"                                   ,"X7_CONDIC" , "X7_PROPRI"}
		aAdd( aSX7, { 'NZ2_CADVPC' , '001'         , 'NRS->NRS_DADVPC'  , 'NZ2_DADVPC'       , 'P'       , 'N'        , 'NRS'           , 1            ,"xFilial('NRS')+M->NZ2_CADVPC"   				, '!EMPTY(M->NZ2_CADVPC)'          , 'S'          } )
		aAdd( aSX7, { 'NZ2_CADVPC' , '002'         , '""'   			, 'NZ2_DADVPC'       , 'P'       , 'N'        , ''            	, 1            ,""							     				, 'EMPTY(M->NZ2_CADVPC)'           , 'S'          } )
		aAdd( aSX7, { 'NZ2_CMUNIC' , '001'         , 'CC2->CC2_MUN'  	, 'NZ2_DMUNIC'       , 'P'       , 'N'        , 'CC2'           , 1            ,"xFilial('CC2')+M->NZ2_ESTADO+M->NZ2_CMUNIC"    , '!EMPTY(M->NZ2_CMUNIC)'          , 'S'          } )
		aAdd( aSX7, { 'NZ2_CMUNIC' , '002'         , '""'  				, 'NZ2_DMUNIC'       , 'P'       , 'N'        , ''		        , 1            ,""											    , 'EMPTY(M->NZ2_CMUNIC)'           , 'S'          } )

		aAdd( aSX7, { 'NT9_CODENT' , '001'         , 'J105LoadE()'  	, 'NT9_CODENT'       , 'P'       , 'N'        , '' 		        , 0            ,""								   				, ''					           , 'S'          } )

		//          {"XB_ALIAS" ,"XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI" ,"XB_DESCSPA" ,"XB_DESCENG" ,"XB_CONTEM"         }
		aAdd( aSXB, {'CC2NZ2'   ,  '1'    , '01'   , 'DB'	, 'Municípios Parte Con'	, 'Municípios Parte Con'    , 'Municípios Parte Con'	, 'CC2' 						})
		aAdd( aSXB, {'CC2NZ2'   ,  '2'    , '01'   , '01'	, 'Estado + Codigo Ibge'	, 'Est/Prov/Reg + Codig'	, 'State + Ibge Code'		, ''     						})
		aAdd( aSXB, {'CC2NZ2'   ,  '4'    , '01'   , '01'	, 'Estado'				    , 'Est/Prov/Reg'			, 'State'					, 'CC2_EST' 					})
		aAdd( aSXB, {'CC2NZ2'   ,  '4'    , '01'   , '02'	, 'Município'			    , 'Município'				, 'City'					, 'CC2_MUN' 					})
		aAdd( aSXB, {'CC2NZ2'   ,  '5'    , '01'   , ''		, ''					    , ''						, ''						, 'CC2->CC2_CODMUN' 			})
		aAdd( aSXB, {'CC2NZ2'   ,  '6'    , '01'   , ''		, ''					    , ''						, ''						, 'CC2->CC2_EST==M->NZ2_ESTADO' })

		aAdd( aSXB, {'NRS'   	,  '1'    , '01'   , 'DB'	, 'Advg. Da Parte Contr'	, 'Abog. De Parte Contr'    , 'Other Part Attorney'		, 'NRS' 						})
		aAdd( aSXB, {'NRS'  	,  '2'    , '01'   , '01'	, 'Cod AdvgPC'				, 'Cod AdvgPC'				, 'Attorney OP Code'		, ''     						})
		aAdd( aSXB, {'NRS'  	,  '2'    , '02'   , '02'	, 'Desc Advgpc'				, 'Desc Abogpc'				, 'Attorney OP Descrip.'	, ''     						})
		aAdd( aSXB, {'NRS'  	,  '3'    , '01'   , '01'	, 'Cadastra Novo'			, 'Incluye Nuevo'			, 'Add New'					, '01'     						})
		aAdd( aSXB, {'NRS'  	,  '4'    , '01'   , '01'	, 'Cod Advogado'			, 'Cod Abogado'				, 'Attorney Code'			, 'NRS_CADVPC'    				})
		aAdd( aSXB, {'NRS'  	,  '4'    , '01'   , '02'	, 'Nome'					, 'Nombre'					, 'Name'					, 'NRS_DADVPC'    				})
		aAdd( aSXB, {'NRS'  	,  '4'    , '02'   , '01'	, 'Cod Advogado'			, 'Cod Abogado'				, 'Attorney Code'			, 'NRS_CADVPC'    				})
		aAdd( aSXB, {'NRS'  	,  '4'    , '02'   , '02'	, 'Nome'					, 'Nombre'					, 'Name'					, 'NRS_DADVPC'    				})
		aAdd( aSXB, {'NRS	'   ,  '5'    , '01'   , ''		, ''					    , ''						, ''						, 'NRS->NRS_CADVPC' 			})

		aAdd( aSXB, {'NZ2'   	,  '1'    , '01'   , 'DB'	, 'Partes Contrárias'		, 'Partes Contrárias'  		, 'Partes Contrárias'		, 'NZ2' 						})
		aAdd( aSXB, {'NZ2'   	,  '2'    , '01'   , '01'	, 'Código'					, 'Codigo'  				, 'Code'					, '' 							})
		aAdd( aSXB, {'NZ2'   	,  '2'    , '02'   , '02'	, 'Descrição'				, 'Descrição'  				, 'Description'				, '' 							})
		aAdd( aSXB, {'NZ2'   	,  '3'    , '01'   , '01'	, 'Cadastra Novo'			, 'Incluye Nuevo' 			, 'Add New'					, '01' 							})
		aAdd( aSXB, {'NZ2'  	,  '4'    , '01'   , '01'	, 'Código'					, 'Código'					, 'Código'					, 'NZ2_COD'    					})
		aAdd( aSXB, {'NZ2'  	,  '4'    , '01'   , '02'	, 'Nome'					, 'Nombre'					, 'Name'					, 'NZ2_NOME'    				})
		aAdd( aSXB, {'NZ2'  	,  '4'    , '02'   , '01'	, 'Código'					, 'Código'					, 'Código'					, 'NZ2_COD'    					})
		aAdd( aSXB, {'NZ2'  	,  '4'    , '02'   , '02'	, 'Nome'					, 'Nombre'					, 'Name'					, 'NZ2_NOME'    				})
		aAdd( aSXB, {'NZ2'  	,  '5'    , '01'   , ''		, ''					    , ''						, ''						, 'NZ2->NZ2_COD' 				})

		aAdd( aSXB, {'NT9ENT'  	,  '1'    , '01'   , 'RE'	, 'Entidades Envolvidos'	, 'Entidades Envolvidos'	, 'Entidades Envolvidos'	, '' 							})
		aAdd( aSXB, {'NT9ENT'  	,  '2'    , '01'   , '01'	, ''					    , ''						, ''						, 'J105SelEnt()' 				})
		aAdd( aSXB, {'NT9ENT'  	,  '5'    , '01'   , ''		, ''					    , ''						, ''						, 'M->NT9_ENTIDA' 				})
		aAdd( aSXB, {'NT9ENT'  	,  '5'    , '02'   , ''		, ''					    , ''						, ''						, 'M->NT9_CODENT' 				})

		// {"X9_DOM","X9_IDENT","X9_CDOM"	,"X9_EXPDOM","X9_EXPCDOM"	  ,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
		aAdd( aSX9 ,{"NZ2"   ,"001"		  ,"NT9"		    ,"'NZ2'+NZ2_COD"	,"NT9_ENTIDA+NT9_CODENT"		,"S"		     ,"1"		     ,"N"		      ,""		      ,"S"		      ,"S"})

		//     		 "X6_FIL"         ,"X6_VAR"     ,"X6_TIPO"  ,"X6_DESCRIC"                                   		  ,"X6_DSCSPA"                                         	,"X6_DSCENG"                                    	,"X6_DESC1"                        ,"X6_DSCSPA1"                 ,"X6_DSCENG1"            ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
		aAdd( aSX6,{xFilial("SX6")   ,"MV_JENVENT" ,"C"       ,"Habilita o cadastro tabelado de envolvidos a parti"	,""	,""	,"r de informações de entidades externas? (1=Sim, 2=" ,""	,""	,"Não)"        ,""          ,""          ,"1"         ,"1"         ,"1"         ,"S"        ,"S" })

		//Libera as ordens que serão utilizadas pelos novos campos. Toda a numeração da tabela é ajustada para frente.
		JurcOrdem("NT9", 4, "NT9_ENTIDA")
		JurcOrdem("NT9", 5, "NT9_CODENT")

	ElseIf cAtu == "104"	//"Ajuste Filial de Origem NWB - Geração de Relatorio de Extrato de Garantia"

		aAdd( aSX2, {'NWB'  , ""   , ""	    , "Extrato Garantia"                  , "Extrato Garantia"              , "Warranty Balance"           , ''      , 'C'   , 0    , ''	,  "NWB_FILIAL+NWB_FILORI+NWB_CAJURI+NWB_ORDEM"     ,"S"	,"C"	    ,"C"	})

		aAdd( aSX3, {'NWB'  , '10'  ,'NWB_FILORI' , 'C'  , 8    , 0   ,'Fil Ori'   , 'Fil Ori'   , 'Fil Ori'   , 'Filial de Origem'    , 'Filial de Origem'   , 'Filial de Origem'     , ''    , ''    , X3_UOB   , ''   , ''    , 1    ,Chr(254) + Chr(192) , ''    , ''    ,  'S'   ,  'N'     ,  'A'        ,  'R'      ,  ''        ,  ''   , ''    , ''      , ''      , ''   , ''     , ''    ,  '033'    , ''     , ''     , ''  , 'N'     ,  'N'  ,  ''   ,  'N'	,  '' })

		aAdd( aSIX, {"NWB", "2" ,"NWB_FILIAL+NWB_FILORI+NWB_CAJURI+NWB_ORDEM" , "Filial Origem + Cod. Ass Jur + Ordem" , "Filial Origem + Cod. Ass Jur + Ordem" ,  "Filial Origem + Cod. Ass Jur + Ordem" , "S" , "" , ""  , "S" } )

	ElseIf cAtu == "105"	//"Ajuste no processo de sequenciamento de Envolvidos e Instância"

		CMPUpdField( "SX3", 2, "NT9_COD", "X3_RELACAO", "" )
		CMPUpdField( "SX3", 2, "NUQ_COD", "X3_RELACAO", "" )

	ElseIf cAtu == "106"	//"Adaptação da Validação de Empresa/Filial para DJ em Cadastro de Escritórios"

		CMPUpdField( "SX3", 2, "NS7_CEMP"	,	"X3_VALID", "Iif(GetMV('MV_JFTJURI') == '1',ExistCpo('SM0',M->NS7_CEMP,1),.T.)" )
		CMPUpdField( "SX3", 2, "NS7_CFILIA", 	"X3_VALID", "Iif(GetMV('MV_JFTJURI')== '1',ExistCpo('SM0',M->NS7_CEMP+M->NS7_CFILIA,1).And. ExistChav('NS7',M->NS7_CFILIA+M->NS7_CEMP,4),.T.)" )

	ElseIf cAtu == "107"	//"Ajuste nos gatilhos dos campos de Fornecedores na aba Envolvidos"

		CMPUpdField( "SX3", 2, "NT9_TFORNE",	"X3_TRIGGER", "S" )

		aAdd ( aSX7,{ 'NT9_TFORNE','001','','NT9_NOME'		,'P','N','',0,'','FWFldGet("NT9_TFORNE")=="2"','S'})
		aAdd ( aSX7,{ 'NT9_TFORNE','002','','NT9_TIPOP'		,'P','N','',0,'','FWFldGet("NT9_TFORNE")=="2"','S'})
		aAdd ( aSX7,{ 'NT9_TFORNE','003','','NT9_CGC'			,'P','N','',0,'','FWFldGet("NT9_TFORNE")=="2"','S'})
		aAdd ( aSX7,{ 'NT9_TFORNE','004','','NT9_ENDECL'		,'P','N','',0,'','FWFldGet("NT9_TFORNE")=="2"','S'})
		aAdd ( aSX7,{ 'NT9_TFORNE','005','','NT9_EMAICL'		,'P','N','',0,'','FWFldGet("NT9_TFORNE")=="2"','S'})
		aAdd ( aSX7,{ 'NT9_TFORNE','006','','NT9_TELECL'		,'P','N','',0,'','FWFldGet("NT9_TFORNE")=="2"','S'})
		aAdd ( aSX7,{ 'NT9_TFORNE','007','','NT9_DDDCLI'		,'P','N','',0,'','FWFldGet("NT9_TFORNE")=="2"','S'})
		aAdd ( aSX7,{ 'NT9_TFORNE','008','','NT9_RG'			,'P','N','',0,'','FWFldGet("NT9_TFORNE")=="2"','S'})
		aAdd ( aSX7,{ 'NT9_TFORNE','009','','NT9_INSCR'		,'P','N','',0,'','FWFldGet("NT9_TFORNE")=="2"','S'})
		aAdd ( aSX7,{ 'NT9_TFORNE','010','','NT9_INSCRM'		,'P','N','',0,'','FWFldGet("NT9_TFORNE")=="2"','S'})
		aAdd ( aSX7,{ 'NT9_TFORNE','011','','NT9_CFORNE'		,'P','N','',0,'','FWFldGet("NT9_TFORNE")=="2"','S'})
		aAdd ( aSX7,{ 'NT9_TFORNE','012','','NT9_LFORNE'		,'P','N','',0,'','FWFldGet("NT9_TFORNE")=="2"','S'})

		aAdd ( aSX7,{ 'NT9_LFORNE','002','IIF(SA2->A2_TIPO == "F","1","2")'		,'NT9_TIPOP'		,'P','S','SA2',1,'xFilial("SA2")+FWFldGet("NT9_CFORNE")+FWFldGet("NT9_LFORNE")','','S'})
		aAdd ( aSX7,{ 'NT9_LFORNE','003','SA2->A2_CGC'								,'NT9_CGC'			,'P','S','SA2',1,'xFilial("SA2")+FWFldGet("NT9_CFORNE")+FWFldGet("NT9_LFORNE")','','S'})
		aAdd ( aSX7,{ 'NT9_LFORNE','004','SA2->A2_END'								,'NT9_ENDECL'		,'P','S','SA2',1,'xFilial("SA2")+FWFldGet("NT9_CFORNE")+FWFldGet("NT9_LFORNE")','','S'})
		aAdd ( aSX7,{ 'NT9_LFORNE','005','SA2->A2_EMAIL'								,'NT9_EMAICL'		,'P','S','SA2',1,'xFilial("SA2")+FWFldGet("NT9_CFORNE")+FWFldGet("NT9_LFORNE")','','S'})
		aAdd ( aSX7,{ 'NT9_LFORNE','006','SA2->A2_TEL'								,'NT9_TELECL'		,'P','S','SA2',1,'xFilial("SA2")+FWFldGet("NT9_CFORNE")+FWFldGet("NT9_LFORNE")','','S'})
		aAdd ( aSX7,{ 'NT9_LFORNE','007','SA2->A2_DDD'								,'NT9_DDDCLI'		,'P','S','SA2',1,'xFilial("SA2")+FWFldGet("NT9_CFORNE")+FWFldGet("NT9_LFORNE")','','S'})
		aAdd ( aSX7,{ 'NT9_LFORNE','008','SA2->A2_PFISICA'							,'NT9_RG'			,'P','S','SA2',1,'xFilial("SA2")+FWFldGet("NT9_CFORNE")+FWFldGet("NT9_LFORNE")','','S'})
		aAdd ( aSX7,{ 'NT9_LFORNE','009','SA2->A2_INSCR'								,'NT9_INSCR'		,'P','S','SA2',1,'xFilial("SA2")+FWFldGet("NT9_CFORNE")+FWFldGet("NT9_LFORNE")','','S'})
		aAdd ( aSX7,{ 'NT9_LFORNE','010','SA2->A2_INSCRM'							,'NT9_INSCRM'		,'P','S','SA2',1,'xFilial("SA2")+FWFldGet("NT9_CFORNE")+FWFldGet("NT9_LFORNE")','','S'})

	ElseIf cAtu == "108"	//"Chamado TRLTYO: Ajustes nos campos, relacionamentos, indices e chaves únicas das rotinas de  Relacionados e Vinculados"

		//NVO - Vinculados

		//aSX2	    CHAVE	,PATH	 ,ARQUIVO, NOME							                	,NOMESPA							             ,NOMEENG						              ,ROTINA	 ,MODO	,DELET		,TTS	,UNICO																			,PYME	,MODOUN	,MODOEMP
		aAdd(aSX2,	{"NVO"	,""	   ,""	    ,"Vinculo Tipo Assunto"	                         ,"Vinculo Tipo Asunto"		                 ,"Subject Type Association"               ,""	        ,"C"	,0		   ,""		,"NVO_FILIAL+NVO_FILORI+NVO_CAJUR1+NVO_FILDES+NVO_CAJUR2"	           ,"S"	,"C"	    ,"C"	})

		//aSiX     IND  ,ORD,"CHAVE"                  , "DESCRICAO"	,"DESCSPA"  ,"DESCENG"  ,"PROPRI","F3"		,"NICKNAME","SHOWPESQ
		aAdd(aSIX,{"NVO","1","NVO_FILIAL+NVO_FILORI+NVO_CAJUR1+NVO_FILDES+NVO_CAJUR2"	,"Cod Fil Ori+Cod Origem+Cod FIl Des+Cod Destino"	  ,"Cod Fil Ori+Cod Origen+Cod FIl Des+Cod Destino"	,"Cod Fil Ori+Cod Origen+Cod FIl Des+Cod Destino"	,"S"     ,"" 	,""          ,"S"})

		// "X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
		aAdd( aSX3 , {'NVO' ,'01' ,'NVO_FILIAL' ,'C' ,8 ,0 ,'Filial' ,'Sucursal' ,'Branch' ,'Filial do Sistema' ,'Sucursal del Sistema' ,'System Branch' ,'' ,'' ,'€€€€€€€€€€€€€€€' ,'' ,'' ,1 ,'ž€' ,'' ,'' ,'' ,'N' ,'A' ,'R' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'033' ,'' ,'N' ,'' ,'' ,'N' ,'N' ,'N' })
		aAdd( aSX3 , {'NVO' ,'02' ,'NVO_CAJUR1' ,'C' ,10 ,0 ,'Cod Ass Jur' ,'Cod As Jur' ,'Leg.Subj.Cd.' ,'Codigo Assunto Juridico' ,'Codigo Asunto Juridico' ,'Legal Subject Code' ,'' ,"ExistCpo('NSZ' ,M->NVO_CAJUR1 ,1).OR.Vazio()" ,'€€€€€€€€€€€€€€ ' ,'' ,'' ,1 ,'ŸÀ' ,'' ,'' ,'' ,'N' ,'A' ,'R' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'N' ,'' ,'' ,'N' ,'N' ,'N' })
		aAdd( aSX3 , {'NVO' ,'03' ,'NVO_CAJUR2' ,'C' ,10 ,0 ,'Cod Ass Jur' ,'Cod As Jur' ,'Leg.Subj.Cd.' ,'Codigo Assunto Juridico' ,'Codigo Asunto Juridico' ,'Legal Subject Code' ,'' ,"ExistCpo('NSZ' ,M->NVO_CAJUR2 ,1).OR.Vazio()" ,'€€€€€€€€€€€€€€ ' ,'' ,'' ,1 ,'ŸÀ' ,'' ,'' ,'' ,'N' ,'A' ,'R' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'N' ,'' ,'' ,'N' ,'N' ,'N' })
		aAdd( aSX3 , {'NVO' ,'04' ,'NVO_FILORI' ,'C' ,8 ,0 ,'Cod. Fil Ori' ,'Cod. Fil Ori' ,'Cod. Fil Ori' ,'Cod. Filial Origem' ,'Cod. Filial Origem' ,'Cod. Filial Origem' ,'' ,'' ,'€€€€€€€€€€€€€€ ' ,'' ,'' ,1 ,'þÀ' ,'' ,'' ,'U' ,'S' ,'A' ,'R' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' })
		aAdd( aSX3 , {'NVO' ,'05' ,'NVO_FILDES' ,'C' ,8 ,0 ,'Cod. Fil Des' ,'Cod. Fil Des' ,'Cod. Fil Des' ,'Cod. Filial Destino' ,'Cod. Filial Destino' ,'Cod. Filial Destino' ,'' ,'' ,'€€€€€€€€€€€€€€ ' ,'' ,'' ,1 ,'þÀ' ,'' ,'' ,'U' ,'N' ,'A' ,'R' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''})

		// {"X9_DOM","X9_IDENT","X9_CDOM"	,"X9_EXPDOM","X9_EXPCDOM"	  ,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
		aAdd( aSX9, { 'NVO', '001',	'NSZ', 'NVO_FILDES+NVO_CAJUR1', 'NSZ_FILIAL+NSZ_COD', 'S', '1', 'N', '', 'S', 'S', 'S', 'S'} )
		aAdd( aSX9, { 'NVO', '002',	'NSZ', 'NVO_FILDES+NVO_CAJUR2', 'NSZ_FILIAL+NSZ_COD', 'S', '1', 'N', '', 'S', 'S', 'S', 'S'} )

		//NXX - Relacionados

		//aSX2	    CHAVE	,PATH	 ,ARQUIVO, NOME							                	,NOMESPA							             ,NOMEENG						              ,ROTINA	 ,MODO	,DELET		,TTS	,UNICO																			,PYME	,MODOUN	,MODOEMP
		aAdd(aSX2,	{"NXX"	,""	   ,""	    ,"Assuntos Relacionados"	                         ,"Asuntos Relacionados"		                 ,"Related Subjects"               ,""	        ,"C"	,0		   ,""		,"NXX_FILIAL+NXX_FILORI+NXX_CAJURO+NXX_FILDES+NXX_CAJURD"	           ,"S"	,"C"	    ,"C"	})

		//aSIX     IND  ,ORD,"CHAVE"                  , "DESCRICAO"	,"DESCSPA"  ,"DESCENG"  ,"PROPRI","F3"		,"NICKNAME","SHOWPESQ
		aAdd(aSIX,{"NXX","1","NXX_FILIAL+NXX_FILORI+NXX_CAJURO+NXX_FILDES+NXX_CAJURD"	,"Cod Fil Ori+Cod Origem+Cod FIl Des+Cod Destino"	  ,"Cod Fil Ori+Cod Origen+Cod FIl Des+Cod Destino"	,"Cod Fil Ori+Cod Origen+Cod FIl Des+Cod Destino"	,"S"     ,"" 	,""          ,"S"})

		//   "X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
		aAdd( aSX3 , {'NXX' ,'01' ,'NXX_FILIAL' ,'C' ,8 ,0 ,'Filial' ,'Sucursal' ,'Branch' ,'Filial do Sistema' ,'Suc. del Sistema' ,'System Branch' ,'' ,'' ,'€€€€€€€€€€€€€€€' ,'' ,'' ,1 ,'„€' ,'' ,'' ,'' ,'N' ,'A' ,'R' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'033' ,'' ,'S' ,'' ,'' ,'N' ,'N' ,'N' })
		aAdd( aSX3 , {'NXX' ,'02' ,'NXX_CAJURO' ,'C' ,10 ,0 ,'Cod Origem' ,'Cod Origen' ,'Src Code' ,'Codigo Origem' ,'Codigo Origen' ,'Source Code' ,'' ,"ExistCpo('NSZ' , NXX_CAJURO ,1)" ,'€€€€€€€€€€€€€€ ' ,'' ,'' ,1 ,'—À' ,'' ,'' ,'' ,'N' ,'A' ,'R' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'S' ,'' ,'' ,'N' ,'' ,'N' })
		aAdd( aSX3 , {'NXX' ,'03' ,'NXX_CAJURD' ,'C' ,10 ,0 ,'Cod Destino' ,'Cod Destino' ,'Target Cd' ,'Codigo Destino' ,'Codigo Destino' ,'Target Code' ,'' ,"ExistCpo('NSZ' , NXX_CAJURD ,1)" ,'€€€€€€€€€€€€€€ ' ,'' ,'' ,1 ,'—À' ,'' ,'' ,'' ,'N' ,'A' ,'R' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'S' ,'' ,'' ,'N' ,'' ,'N' })
		aAdd( aSX3 , {'NXX' ,'04' ,'NXX_FILORI' ,'C' ,8 ,0  ,'Cod Fil Ori' ,'Cod Fil Ori' ,'Cod Fil Ori' ,'Cod Filial Origem' ,'Cod Filial Origem' ,'Cod Filial Origem' ,'' ,'' ,'€€€€€€€€€€€€€€ ' ,'' ,'' ,1 ,'þÀ' ,'' ,'' ,'U' ,'S' ,'A' ,'R' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' })
		aAdd( aSX3 , {'NXX' ,'05' ,'NXX_FILDES' ,'C' ,8 ,0  ,'Cod Fil Des' ,'Cod Fil Des' ,'Cod Fil Des' ,'Cod Filial Destino' ,'Cod Filial Destino' ,'Cod Filial Destino' ,'' ,'' ,'€€€€€€€€€€€€€€ ' ,'' ,'' ,1 ,'þÀ' ,'' ,'' ,'U' ,'S' ,'A' ,'R' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' })

		// {"X9_DOM","X9_IDENT","X9_CDOM"	,"X9_EXPDOM","X9_EXPCDOM"	  ,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
		aAdd( aSX9, { 'NXX', '001',	'NSZ', 'NXX_FILDES+NXX_CAJURO', 'NSZ_FILIAL+NSZ_COD', 'S', '1', 'N', '', 'S', 'S', 'S', 'S'} )
		aAdd( aSX9, { 'NXX', '002',	'NSZ', 'NXX_FILDES+NXX_CAJURD', 'NSZ_FILIAL+NSZ_COD', 'S', '1', 'N', '', 'S', 'S', 'S', 'S'} )

	ElseIf cAtu == "109"	//"Chamado TRQEQA: Compatibilizar a validação do campo NUZ_CAMPO."

		CMPUpdField( "SX3", 2, "NUZ_CAMPO"	,	"X3_VALID", "Vazio().OR.(JA158VlNUZ().AND.J147VALD())" )

	ElseIf cAtu == "110" //"Alteração de tamanho do campo NV3_VALOR"

		CMPUpdField( "SX3", 2, "NV3_VALOR" , "X3_TAMANHO", 16 )
		CMPUpdField( "SX3", 2, "NV3_VALOR" , "X3_DECIMAL", 2 )
		CMPUpdField( "SX3", 2, "NV3_VALOR" , "X3_PICTURE"  , "@E 9,999,999,999,999.99" )

	ElseIf cAtu == "111" //"Alteração de aba do campo descrição de forma de correção"

		CMPUpdField( "SX3", 2, "NSZ_DFCORR" , "X3_FOLDER", '2' )

	ElseIf cAtu == "112" //"Contabilização de Levantamentos"

		//         "XA_ALIAS","XA_ORDEM","XA_DESCRIC"                 ,"XA_DESCSPA"                 ,"XA_DESCENG"                 ,"XA_PROPRI" ,"XA_AGRUP" ,"XA_TIPO"
		aAdd(aSXA,{"NT2"     , "1"      , "Detalhes"                  , "Detalhes"                  , "Detalhes"                  , "S"        , "001"     , "2"     })
		aAdd(aSXA,{"NT2"     , "2"      , "Garantias"                 , "Garantias"                 , "Garantias"                 , "S"        , "002"     , "2"     })
		aAdd(aSXA,{"NT2"     , "3"      , "Dados para Levantamento"   , "Dados para Levantamento"   , "Dados para Levantamento"   , "S"        , "003"     , "2"     })
		aAdd(aSXA,{"NT2"     , "4"      , "Levantamentos"             , "Levantamentos"             , "Levantamentos"             , "S"        , "004"     , "2"     })
		aAdd(aSXA,{"NT2"     , "5"      , "Saldos"                    , "Saldos"                    , "Saldos"                    , "S"        , "005"     , "2"     })
		aAdd(aSXA,{"NT2"     , "6"      , "Financeiro"                , "Financeiro"                , "Financeiro"                , "S"        , "006"     , "2"     })
		aAdd(aSXA,{"NT2"     , "7"      , "Dados do Assunto Jurídico" , "Dados do Assunto Jurídico" , "Dados do Assunto Jurídico" , "S"        , "007"     , "2"     })

		//         "X6_FIL"        ,"X6_VAR"    ,"X6_TIPO","X6_DESCRIC"                                       ,"X6_DSCSPA"                                        ,"X6_DSCENG"                                        ,"X6_DESC1"                                       ,"X6_DSCSPA1"                                     ,"X6_DSCENG1"                                     ,"X6_DESC2"                              ,"X6_DSCSPA2"                            ,"X6_DSCENG2"                            ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"
		aAdd( aSX6,{xFilial("SX6") ,'MV_JCAGENC','C'      ,'Código do agencia bancaria a ser indicado na'     ,'Código do agencia bancaria a ser indicado na'     ,'Código do agencia bancaria a ser indicado na'     ,'criação de levantamento automático com a'       ,'criação de levantamento automático com a'       ,'criação de levantamento automático com a'       ,'integração financeira/contábil ativada','integração financeira/contábil ativada','integração financeira/contábil ativada',''          ,''          ,''          ,'S'        ,'S'       })
		aAdd( aSX6,{xFilial("SX6") ,'MV_JCBANCO','C'      ,'Código do banco a ser indicado na criação de'     ,'Código do banco a ser indicado na criação de'     ,'Código do banco a ser indicado na criação de'     ,'levantamento automático com a integração'       ,'levantamento automático com a integração'       ,'levantamento automático com a integração'       ,'financeira/contábil ativada'           ,'financeira/contábil ativada'           ,'financeira/contábil ativada'           ,''          ,''          ,''          ,'S'        ,'S'       })
		aAdd( aSX6,{xFilial("SX6") ,'MV_JCCONTA','C'      ,'Código do conta corrente a ser indicado'          ,'Código do conta corrente a ser indicado'          ,'Código do conta corrente a ser indicado'          ,'na criação de levantamento automático com a'    ,'na criação de levantamento automático com a'    ,'na criação de levantamento automático com a'    ,'integração financeira/contábil ativada','integração financeira/contábil ativada','integração financeira/contábil ativada',''          ,''          ,''          ,'S'        ,'S'       })
		aAdd( aSX6,{xFilial("SX6") ,'MV_JCFORNT','C'      ,'Código do fornecedor a ser indicado na criação de','Código do fornecedor a ser indicado na criação de','Código do fornecedor a ser indicado na criação de','levantamento automático com a integração '      ,'levantamento automático com a integração '      ,'levantamento automático com a integração '      ,'financeira/contábil ativada'           ,'financeira/contábil ativada'           ,'financeira/contábil ativada'           ,''          ,''          ,''          ,'S'        ,'S'       })
		aAdd( aSX6,{xFilial("SX6") ,'MV_JCNATUT','C'      ,'Natureza financeira dos valores de correção e'    ,'Natureza financeira dos valores de correção e'    ,'Natureza financeira dos valores de correção e'    ,'juros de levantamentos'                         ,'juros de levantamentos'                         ,'juros de levantamentos'                         ,''                                      ,''                                      ,''                                      ,''          ,''          ,''          ,'S'        ,'S'       })
		aAdd( aSX6,{xFilial("SX6") ,'MV_JCTBFIN','C'      ,'Contabilização de levantamentos diretamente via'  ,'Contabilização de levantamentos diretamente via'  ,'Contabilização de levantamentos diretamente via'  ,'contábil ou via módulo financeiro? (1=Contábil;','contábil ou via módulo financeiro? (1=Contábil;','contábil ou via módulo financeiro? (1=Contábil;','2=Financeiro)'                         ,'2=Financeiro)'                         ,'2=Financeiro)'                         ,'1'         ,'1'         ,'1'         ,'S'        ,'S'       })
		aAdd( aSX6,{xFilial("SX6") ,'MV_JCTIPOT','C'      ,'Tipo do título dos valores de correção e juros de','Tipo do título dos valores de correção e juros de','Tipo do título dos valores de correção e juros de','levantamentos'                                  ,'levantamentos'                                  ,'levantamentos'                                  ,''                                      ,''                                      ,''                                      ,'NDF'       ,'NDF'       ,'NDF'       ,'S'        ,'S'       })
		aAdd( aSX6,{xFilial("SX6") ,'MV_JLFORNT','C'      ,'Loja do fornecedor a ser indicado na criação de'  ,'Loja do fornecedor a ser indicado na criação de'  ,'Loja do fornecedor a ser indicado na criação de'  ,'levantamento automático com a integração'       ,'levantamento automático com a integração'       ,'levantamento automático com a integração'       ,'financeira/contábil ativada'           ,'financeira/contábil ativada'           ,'financeira/contábil ativada'           ,''          ,''          ,''          ,'S'        ,'S'       })

		//           "X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"              ,"X3_DESCSPA"              ,"X3_DESCENG"              ,"X3_PICTURE"       ,"X3_VALID","X3_USADO"                                                                                                                                                        ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"        ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
		aAdd( aSX3, {'NT2'       , '22'     ,'NT2_AJUCOR','N'      ,12          ,2           ,'Ajuste Corr'  ,'Ajuste Corr' ,'Ajuste Corr' ,'Ajuste valor de correção','Ajuste valor de correção','Ajuste valor de correção','@E 999,999,999.99',''        ,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''          ,''     ,0         ,Chr(254) + Chr(192),''        ,''          ,'S'        ,'N'        ,'A'        ,'R'         ,''          ,''          ,''       ,''          ,''          ,''          ,''       ,''         ,''         ,''         , 'S'     ,''          ,''         ,''         ,'N'         ,'N'        ,''       })
		aAdd( aSX3, {'NT2'       , '23'     ,'NT2_AJUJUR','N'      ,12          ,2           ,'Ajuste Juros' ,'Ajuste Juros','Ajuste Juros','Ajuste do valor de juros','Ajuste do valor de juros','Ajuste do valor de juros','@E 999,999,999.99',''        ,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''          ,''     ,0         ,Chr(254) + Chr(192),''        ,''          ,'S'        ,'N'        ,'A'        ,'R'         ,''          ,''          ,''       ,''          ,''          ,''          ,''       ,''         ,''         ,''         , 'S'     ,''          ,''         ,''         ,'N'         ,'N'        ,''       })

		CMPUpdField( "SX3", 2, "NV3_TIPOL" , "X3_CBOX"  , '#LstTipoL()' )
		CMPUpdField( "SX3", 2, "NV3_TIPOL" , "X3_VALID" , 'Vazio() .Or. Pertence("123456789AB")' )

		CMPUpdField( "SX3", 2, "NT2_CGARAN" , "X3_VALID", 'Vazio() .Or. (JA098VNT2().And.J098SetVal())' )

		CMPUpdField( "SX3", 2, "NT2_CPMF"   , "X3_USADO" , Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) )
		CMPUpdField( "SX3", 2, "NT2_CPMF"   , "X3_RESERV", Chr(158) + Chr(192) )

		CMPUpdField( "SX3", 2, "NT2_FILDES" , "X3_ORDEM", '02' )
		CMPUpdField( "SX3", 2, "NT2_FILDES" , "X3_AGRUP", '006' )

		CMPUpdField( "SX3", 2, "NT2_MOVFIN" , "X3_ORDEM", '03' )
		CMPUpdField( "SX3", 2, "NT2_MOVFIN" , "X3_AGRUP", '001' )

		CMPUpdField( "SX3", 2, "NT2_CAJURI" , "X3_ORDEM", '04' )
		CMPUpdField( "SX3", 2, "NT2_CAJURI" , "X3_AGRUP", '001' )

		CMPUpdField( "SX3", 2, "NT2_COD"    , "X3_ORDEM", '05' )
		CMPUpdField( "SX3", 2, "NT2_COD"    , "X3_AGRUP", '001' )

		CMPUpdField( "SX3", 2, "NT2_CTPGAR" , "X3_ORDEM", '06' )
		CMPUpdField( "SX3", 2, "NT2_CTPGAR" , "X3_AGRUP", '001' )

		CMPUpdField( "SX3", 2, "NT2_DTPGAR" , "X3_ORDEM", '07' )
		CMPUpdField( "SX3", 2, "NT2_DTPGAR" , "X3_AGRUP", '001' )

		CMPUpdField( "SX3", 2, "NT2_CCOMON" , "X3_ORDEM", '08' )
		CMPUpdField( "SX3", 2, "NT2_CCOMON" , "X3_AGRUP", '002' )

		CMPUpdField( "SX3", 2, "NT2_DCOMON" , "X3_ORDEM", '09' )
		CMPUpdField( "SX3", 2, "NT2_DCOMON" , "X3_AGRUP", '002' )

		CMPUpdField( "SX3", 2, "NT2_DATA"   , "X3_ORDEM", '10' )
		CMPUpdField( "SX3", 2, "NT2_DATA"   , "X3_AGRUP", '001' )

		CMPUpdField( "SX3", 2, "NT2_DTJURO" , "X3_ORDEM", '11' )
		CMPUpdField( "SX3", 2, "NT2_DTJURO" , "X3_AGRUP", '002' )

		CMPUpdField( "SX3", 2, "NT2_CMOEDA" , "X3_ORDEM", '12' )
		CMPUpdField( "SX3", 2, "NT2_CMOEDA" , "X3_AGRUP", '001' )

		CMPUpdField( "SX3", 2, "NT2_DMOEDA" , "X3_ORDEM", '13' )
		CMPUpdField( "SX3", 2, "NT2_DMOEDA" , "X3_AGRUP", '001' )

		CMPUpdField( "SX3", 2, "NT2_DTULAT" , "X3_ORDEM", '14' )
		CMPUpdField( "SX3", 2, "NT2_DTULAT" , "X3_AGRUP", '002' )

		CMPUpdField( "SX3", 2, "NT2_DTMULT" , "X3_ORDEM", '15' )
		CMPUpdField( "SX3", 2, "NT2_DTMULT" , "X3_AGRUP", '002' )

		CMPUpdField( "SX3", 2, "NT2_PERMUL" , "X3_ORDEM", '16' )
		CMPUpdField( "SX3", 2, "NT2_PERMUL" , "X3_AGRUP", '002' )

		CMPUpdField( "SX3", 2, "NT2_MULATU" , "X3_ORDEM", '17' )
		CMPUpdField( "SX3", 2, "NT2_MULATU" , "X3_AGRUP", '002' )

		CMPUpdField( "SX3", 2, "NT2_VALOR" , "X3_ORDEM", '18' )
		CMPUpdField( "SX3", 2, "NT2_VALOR" , "X3_AGRUP", '002' )

		CMPUpdField( "SX3", 2, "NT2_VCPROV" , "X3_ORDEM", '19' )
		CMPUpdField( "SX3", 2, "NT2_VCPROV" , "X3_AGRUP", '002' )

		CMPUpdField( "SX3", 2, "NT2_VJPROV" , "X3_ORDEM", '20' )
		CMPUpdField( "SX3", 2, "NT2_VJPROV" , "X3_AGRUP", '002' )

		CMPUpdField( "SX3", 2, "NT2_VLRATU" , "X3_ORDEM", '21' )
		CMPUpdField( "SX3", 2, "NT2_VLRATU" , "X3_AGRUP", '002' )

		CMPUpdField( "SX3", 2, "NT2_AJUCOR" , "X3_ORDEM", '22' )
		CMPUpdField( "SX3", 2, "NT2_AJUCOR" , "X3_AGRUP", '004' )

		CMPUpdField( "SX3", 2, "NT2_AJUJUR" , "X3_ORDEM", '23' )
		CMPUpdField( "SX3", 2, "NT2_AJUJUR" , "X3_AGRUP", '004' )

		CMPUpdField( "SX3", 2, "NT2_DTFIN"  , "X3_ORDEM", '24' )

		CMPUpdField( "SX3", 2, "NT2_PRAZO"  , "X3_ORDEM", '25' )
		CMPUpdField( "SX3", 2, "NT2_PRAZO"  , "X3_AGRUP", '001' )

		CMPUpdField( "SX3", 2, "NT2_DTVENC" , "X3_ORDEM", '26' )
		CMPUpdField( "SX3", 2, "NT2_DTVENC" , "X3_AGRUP", '001' )

		CMPUpdField( "SX3", 2, "NT2_CENVOL" , "X3_ORDEM", '27' )
		CMPUpdField( "SX3", 2, "NT2_CENVOL" , "X3_AGRUP", '001' )

		CMPUpdField( "SX3", 2, "NT2_DENVOL" , "X3_ORDEM", '28' )
		CMPUpdField( "SX3", 2, "NT2_DENVOL" , "X3_AGRUP", '001' )

		CMPUpdField( "SX3", 2, "NT2_CGARAN" , "X3_ORDEM", '29' )
		CMPUpdField( "SX3", 2, "NT2_CGARAN" , "X3_AGRUP", '003' )

		CMPUpdField( "SX3", 2, "NT2_CPMF"   , "X3_ORDEM" , '30' )

		CMPUpdField( "SX3", 2, "NT2_JUROS"  , "X3_ORDEM", '31' )
		CMPUpdField( "SX3", 2, "NT2_JUROS"  , "X3_AGRUP", '004' )

		CMPUpdField( "SX3", 2, "NT2_IR"     , "X3_ORDEM", '32' )
		CMPUpdField( "SX3", 2, "NT2_IR"     , "X3_AGRUP", '004' )

		CMPUpdField( "SX3", 2, "NT2_TEFBAN" , "X3_ORDEM", '33' )
		CMPUpdField( "SX3", 2, "NT2_TEFBAN" , "X3_AGRUP", '004' )

		CMPUpdField( "SX3", 2, "NT2_CREDIT" , "X3_ORDEM", '34' )

		CMPUpdField( "SX3", 2, "NT2_DEBITO" , "X3_ORDEM", '35' )

		CMPUpdField( "SX3", 2, "NT2_SGARA"  , "X3_ORDEM", '36' )
		CMPUpdField( "SX3", 2, "NT2_SGARA"  , "X3_AGRUP", '005' )

		CMPUpdField( "SX3", 2, "NT2_SAL"    , "X3_ORDEM", '37' )
		CMPUpdField( "SX3", 2, "NT2_SAL"    , "X3_AGRUP", '005' )

		CMPUpdField( "SX3", 2, "NT2_SALLIQ" , "X3_ORDEM", '38' )
		CMPUpdField( "SX3", 2, "NT2_SALLIQ" , "X3_AGRUP", '005' )

		CMPUpdField( "SX3", 2, "NT2_SJUIZ"  , "X3_ORDEM", '39' )
		CMPUpdField( "SX3", 2, "NT2_SJUIZ"  , "X3_AGRUP", '005' )

		CMPUpdField( "SX3", 2, "NT2_SJUIZA" , "X3_ORDEM", '40' )
		CMPUpdField( "SX3", 2, "NT2_SJUIZA" , "X3_AGRUP", '005' )

		CMPUpdField( "SX3", 2, "NT2_DESC"   , "X3_ORDEM", '41' )
		CMPUpdField( "SX3", 2, "NT2_DESC"   , "X3_AGRUP", '001' )

		CMPUpdField( "SX3", 2, "NT2_CCLIEN" , "X3_ORDEM", '42' )
		CMPUpdField( "SX3", 2, "NT2_CCLIEN" , "X3_AGRUP", '007' )

		CMPUpdField( "SX3", 2, "NT2_LCLIEN" , "X3_ORDEM", '43' )
		CMPUpdField( "SX3", 2, "NT2_LCLIEN" , "X3_AGRUP", '007' )

		CMPUpdField( "SX3", 2, "NT2_DCLIEN" , "X3_ORDEM", '44' )
		CMPUpdField( "SX3", 2, "NT2_DCLIEN" , "X3_AGRUP", '007' )

		CMPUpdField( "SX3", 2, "NT2_NUMCAS" , "X3_ORDEM", '45' )
		CMPUpdField( "SX3", 2, "NT2_NUMCAS" , "X3_AGRUP", '007' )

		CMPUpdField( "SX3", 2, "NT2_DCASO"  , "X3_ORDEM", '46' )
		CMPUpdField( "SX3", 2, "NT2_DCASO"  , "X3_AGRUP", '007' )

		CMPUpdField( "SX3", 2, "NT2_PATIVO" , "X3_ORDEM", '47' )
		CMPUpdField( "SX3", 2, "NT2_PATIVO" , "X3_AGRUP", '007' )

		CMPUpdField( "SX3", 2, "NT2_PPASSI" , "X3_ORDEM", '48' )
		CMPUpdField( "SX3", 2, "NT2_PPASSI" , "X3_AGRUP", '007' )

		CMPUpdField( "SX3", 2, "NT2_DSITUA" , "X3_ORDEM", '49' )
		CMPUpdField( "SX3", 2, "NT2_DSITUA" , "X3_AGRUP", '007' )

		CMPUpdField( "SX3", 2, "NT2_NUMPRO" , "X3_ORDEM", '50' )
		CMPUpdField( "SX3", 2, "NT2_NUMPRO" , "X3_AGRUP", '007' )

		CMPUpdField( "SX3", 2, "NT2_DTDIST" , "X3_ORDEM", '51' )
		CMPUpdField( "SX3", 2, "NT2_DTDIST" , "X3_AGRUP", '007' )

		CMPUpdField( "SX3", 2, "NT2_PREFIX" , "X3_ORDEM", '52' )
		CMPUpdField( "SX3", 2, "NT2_PREFIX" , "X3_AGRUP", '006' )

		CMPUpdField( "SX3", 2, "NT2_CNATUT" , "X3_ORDEM", '53' )
		CMPUpdField( "SX3", 2, "NT2_CNATUT" , "X3_AGRUP", '006' )

		CMPUpdField( "SX3", 2, "NT2_CTIPOT" , "X3_ORDEM", '54' )
		CMPUpdField( "SX3", 2, "NT2_CTIPOT" , "X3_AGRUP", '006' )

		CMPUpdField( "SX3", 2, "NT2_CFORNT" , "X3_ORDEM", '55' )
		CMPUpdField( "SX3", 2, "NT2_CFORNT" , "X3_AGRUP", '006' )

		CMPUpdField( "SX3", 2, "NT2_LFORNT" , "X3_ORDEM", '56' )
		CMPUpdField( "SX3", 2, "NT2_LFORNT" , "X3_AGRUP", '006' )

		CMPUpdField( "SX3", 2, "NT2_NOMEFT" , "X3_ORDEM", '57' )
		CMPUpdField( "SX3", 2, "NT2_NOMEFT" , "X3_AGRUP", '006' )

		CMPUpdField( "SX3", 2, "NT2_CGRUAP" , "X3_ORDEM", '58' )
		CMPUpdField( "SX3", 2, "NT2_CGRUAP" , "X3_AGRUP", '006' )

		CMPUpdField( "SX3", 2, "NT2_CBANCO" , "X3_ORDEM", '59' )
		CMPUpdField( "SX3", 2, "NT2_CBANCO" , "X3_AGRUP", '006' )

		CMPUpdField( "SX3", 2, "NT2_CAGENC" , "X3_ORDEM", '60' )
		CMPUpdField( "SX3", 2, "NT2_CAGENC" , "X3_AGRUP", '006' )

		CMPUpdField( "SX3", 2, "NT2_CCONTA" , "X3_ORDEM", '61' )
		CMPUpdField( "SX3", 2, "NT2_CCONTA" , "X3_AGRUP", '006' )

		CMPUpdField( "SX3", 2, "NT2_DBANCO" , "X3_ORDEM", '62' )
		CMPUpdField( "SX3", 2, "NT2_DBANCO" , "X3_AGRUP", '006' )

		CMPUpdField( "SX3", 2, "NT2_DAGENC" , "X3_ORDEM", '63' )
		CMPUpdField( "SX3", 2, "NT2_DAGENC" , "X3_AGRUP", '006' )

		CMPUpdField( "SX3", 2, "NT2_OK"     , "X3_ORDEM", '64' )

		CMPUpdField( "SX3", 2, "NT2_INTFIN" , "X3_ORDEM", '65' )
		CMPUpdField( "SX3", 2, "NT2_INTFIN" , "X3_AGRUP", '006' )

	ElseIf cAtu == "113" //"Alteração da descrição do parametro 'MV_JTRFWDR'"

		aAdd(aSX6,;
		{xFilial("SX6"),;  			// "X6_FIL"
		"MV_JTRFWDR",;				// "X6_VAR"
		"C",;						// "X6_TIPO"
		"Bloqueia a inclusao de follow up com data retroati",;   // "X6_DESCRIC"
		"¿Bloquea la inclusion de follow-up con fecha",;		// "X6_DSCSPA"
		"Blocks the inclusion of follow up with retroactive",;	// "X6_DSCENG"
		"va? (1-Sim / 2- Nao)",;		// "X6_DESC1"
		"retroactiva? (1-Si/ 2-No)",; 	// "X6_DSCSPA1"
		"date? (1-Yes / No 2)",;		// "X6_DSCENG1"
		"",;						// "X6_DESC2"
		"",;						// "X6_DSCSPA2"
		"",;						// "X6_DSCENG2"
		"1",;						// "X6_CONTEUD"
		"1",;						// "X6_CONTSPA"
		"1",;						// "X6_CONTENG"
		"S",;						// "X6_PROPRI"
		"S",;						// "X6_PYME"
		".T."	} )					// "lAtualiza"

	ElseIf cAtu == "114" // Ajustes nos indices da rotina de Conf.Pesquisa e Campos

		//aSiX     IND  ,ORD,"CHAVE"                  , "DESCRICAO"	,"DESCSPA"  ,"DESCENG"  ,"PROPRI","F3"		,"NICKNAME","SHOWPESQ
		aAdd(aSIX,{"NVG","1","NVG_FILIAL+NVG_CPESQ+NVG_CCAMPO"	,"Pesquisa + Cod. Campo"	  ,"Pesquisa + Cod. Campo"	,"Pesquisa + Cod. Campo"	,"S"     ,"" 	,""          ,"S"})
		aAdd(aSIX,{"NVG","2","NVG_FILIAL+NVG_COD+NVG_CPESQ+NVG_CCAMPO"	,"Codigo + Pesquisa + Cod. Campo"	  ,"Codigo + Pesquisa + Cod. Campo"	,"Codigo + Pesquisa + Cod. Campo"	,"S"     ,"" 	,""          ,"S"})
		aAdd(aSIX,{"NVG","3","NVG_FILIAL+NVG_COD+NVG_DESC+NVG_CCAMPO"	,"Codigo + Descricao + Cod. Campo"	  ,"Codigo + Descricao + Cod. Campo"	,"Codigo + Descricao + Cod. Campo"	,"S"     ,"" 	,""          ,"S"})
		aAdd(aSIX,{"NVG","4","NVG_FILIAL+NVG_CPESQ+NVG_COD"	,"Codigo + Pesquisa + Codigo"	  ,"Codigo + Pesquisa + Codigo"	,"Codigo + Pesquisa + Codigo"	,"S"     ,"" 	,""          ,"S"})
		aAdd(aSIX,{"NVG","5","NVG_FILIAL+NVG_COD"	,"Codigo"	  ,"Codigo"	,"Codigo"	,"S"     ,"" 	,""          ,"S"})

		CMPUpdField ("SIX",1,"NVH3","CHAVE","NVH_FILIAL+NVH_CAMPO+NVH_TPPESQ")

	Elseif cAtu == "115" //"Ajustes do gatilho do campo Cod. Advogado no cadastro de Follow-ups"

		//         {"X7_CAMPO"  ,"X7_SEQUENC"," X7_REGRA"          ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK" ,"X7_ALIAS"	,"X7_ORDEM","X7_CHAVE",	"X7_CONDIC","X7_PROPRI"}
		aAdd(aSX7, {"NTA_CADVCR"  , "001"      , "SU5->U5_CONTAT"   ,"NTA_DADVCR"  , "P"	    , "S"      , "SU5"      ,   1      ,  "xFilial('SU5')+FWFLDGET('NTA_CADVCR')"                  , ""                      ,"S"  })

	Elseif cAtu == "116" //"Ajustes da consulta padrão de município"

		aAdd( aSXB, { 'CC2NZ2', '1', '01', 'DB', 'Municípios Parte Con'  , 'Municípios Parte Con'  , 'Municípios Parte Con','CC2'} )
		aAdd( aSXB, { 'CC2NZ2', '2', '01', '01', 'Estado + Codigo Ibge'  , 'Est/Prov/Reg + Codig'  , 'State + Ibge Code'   , ''} )
		aAdd( aSXB, { 'CC2NZ2', '2', '02', '02', 'Município'             , 'Municipio'             , 'City'                , ''} )
		aAdd( aSXB, { 'CC2NZ2', '4', '01', '01', 'Estado'                , 'Est/Prov/Reg'          , 'State'               , 'CC2_EST'} )
		aAdd( aSXB, { 'CC2NZ2', '4', '01', '02', 'Município'             , 'Município'             , 'City'                , 'CC2_MUN'} )
		aAdd( aSXB, { 'CC2NZ2', '4', '02', '01', 'Estado'                , 'Est/Prov/Reg'          , 'State'               , 'CC2_EST'} )
		aAdd( aSXB, { 'CC2NZ2', '4', '02', '02', 'Município'             , 'Municipio'             , 'City'                , 'CC2_MUN'} )
		aAdd( aSXB, { 'CC2NZ2', '5', '01', ''  , ''                      , ''                      , ''                    , 'CC2->CC2_CODMUN'} )
		aAdd( aSXB, { 'CC2NZ2', '6', '01', ''  , ''                      , ''                      , ''                    , 'CC2->CC2_EST==M->NZ2_ESTADO'} )

	Elseif cAtu == "117" //Chamado TSAPB8: "Ajuste no tamanho do campo Descrição do Ato na rotina de cadastro de Tipos de Follow-ups"

		CMPUpdField( "SX3", 2, "NQS_DSUGES", "X3_TAMANHO", 200 )

	Elseif cAtu == "118" //"Ajustes nos campos da tabela de negociação para que os mesmos sejam configurados"

		CMPUpdField( "SX3", 2, "NYP_CAJURI", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_COD", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_DATA", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_CMOEDA", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_DMOEDA", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_VALOR", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_CONDPG", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_QTPARC", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_CBANCO", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_CAGENC", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_CCONTA", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_DBANCO", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_DAGENC", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_DATALI", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_TIPO", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_REALIZ", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_OBSERV", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_CCONT", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_DCONT", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_FONE", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_EMAIL", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_CSTATU", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_DSTATU", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_DATAIN", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_USUIN", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_DATAAL", "X3_RESERV", Chr(150) + Chr(65) )
		CMPUpdField( "SX3", 2, "NYP_USUAL", "X3_RESERV", Chr(150) + Chr(65) )

	Elseif cAtu == "119" //"Ajuste no tamanho do campo da descrição de restrição de pesquisa"

		CMPUpdField( "SX3", 2, "NVC_DESC", "X3_TAMANHO", 100 )

	Elseif cAtu == "120" //"Criação de parâmetros MV_JINSATU"

		//         "X6_FIL"      ,"X6_VAR"     ,"X6_TIPO"  ,"X6_DESCRIC"                              ,"X6_DSCSPA" ,"X6_DSCENG" ,  "X6_DESC1"                                ,"X6_DSCSPA1"  ,"X6_DSCENG1"    ,"X6_DESC2"         ,"X6_DSCSPA2"  ,"X6_DSCENG2"   ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG"    ,"X6_PROPRI"  ,"X6_PYME"}
		aAdd(aSX6, {xFilial("SX6")  , 'MV_JINSATU'  , 'C'         ,'Habilita a exibição dos processos do usuário atul ', ''           ,''            , 'independente da Instancia Atual estar como SIM ou ' , ''              ,''                , 'NÃO (1-Habilita / 2-Desabilita)'    , ''             , ''              , '2'           , '2'           , '2'               , 'S'          , 'S'     })

	Elseif cAtu == "121" //"Validação Código de Entidade Origem na aba de Envolvidos"

		CMPUpdField( "SX3", 2, "NT9_ENTIDA", "X3_VALID", "J95VlCEntO()" )

	Elseif cAtu == "122"

		//{          "XB_ALIAS" ,"XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"       ,"XB_DESCSPA"       ,"XB_DESCENG"         ,"XB_CONTEM"   }
		aAdd( aSXB, {'NQW'      ,'1'      , '01'   ,'DB'       ,'Tipo de Garantia','Tipo de Garantia' , 'Tipo de Garantia'  ,'NQW'	       } )
		aAdd( aSXB, {'NQW'		,'2'	  , '01'   ,'01'       ,'Codigo'          ,'Codigo'		      , 'Code'              ,''		       } )
		aAdd( aSXB, {'NQW'   	,'2'	  , '02'   ,'02'   	   ,'Descrição'       ,'Descripcion'      ,	'Description'       ,''		       } )
		aAdd( aSXB, {'NQW'		,'3'	  ,	'01'   ,'01'	   ,'Cadastra Novo'   ,'Incluye Nuevo'    ,	'Add New'           ,'01'	       } )
		aAdd( aSXB, {'NQW'	    ,'4' 	  ,	'01'   ,'01'	   ,'Codigo'   	      ,'Codigo'     	  ,	'Code'           	,'NQW_COD'     } )
		aAdd( aSXB, {'NQW' 	    ,'4'	  ,	'01'   ,'02'	   ,'Descricao'  	  ,'Descripcion'	  , 'Description'		,'NQW_DESC'    } )
		aAdd( aSXB, {'NQW'   	,'4'      ,	'02'   ,'01' 	   ,'Codigo'		  ,'Codigo'		      ,	'Code'		        ,'NQW_COD'     } )
		aAdd( aSXB, {'NQW'		,'4'	  ,	'02'   ,'02'	   ,'Descricao' 	  ,'Descripcion'	  ,	'Description'  	    ,'NQW_DESC'    } )
		aAdd( aSXB, {'NQW'   	,'5'      ,	'01'   ,''         ,''	              ,	''                ,	''                  ,'NQW->NQW_COD'} )
		aAdd( aSXB, {'NQW'      ,'6'	  ,	'01'   ,''         ,''                ,	''                , ''                  ,'@#JA098NQW()'} )

	Elseif cAtu == "123" // "Alteração no Inicializador do campo Descrição do Tipo de Assunto Jurídico"

		CMPUpdField( "SX3", 2, "NSZ_DTIPAS", "X3_RELACAO", "POSICIONE('NYB', 1, XFILIAL('NYB') + NSZ->NSZ_TIPOAS, 'NYB_DESC')" )

	Elseif cAtu == "124" // "Alteração no Inicializador do campo Descrição do Tipo de Assunto Jurídico"

		// {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
		aAdd( aSX7, { 'NT2_LFORNT', '001', 'SA2->A2_NOME', 'NT2_NOMEFT', 'P', 'S', 'SA2', 1, "J98ChFor()", '', 'S'} )

	Elseif cAtu == "125" // "Ajuste do gatilho do campo loja de fornecedor no cadastro de despesas do processo."

		// {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
		aAdd( aSX7, { 'NT3_LFORNT', '001', 'SA2->A2_NOME', 'NT3_NOMEFT', 'P', 'S', 'SA2', 1, "J99ChFor()", '', 'S'} )

	Elseif cAtu == "126" // "Ajuste do gatilho do campo Cod Correspondente na aba de Instancias do processo."

		// {     "X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC"         ,"X7_PROPRI"}
		aAdd( aSX7, { 'NUQ_CCORRE',; //"X7_CAMPO"
		'003'       ,; //"X7_SEQUENC"
		'""'        ,; //"X7_REGRA"
		'NUQ_LCORRE',; //"X7_CDOMIN"
		'P'         ,; //"X7_TIPO"
		'N'         ,; //"X7_SEEK"
		''          ,; //"X7_ALIAS"
		0         , ; //"X7_ORDEM"
		""        , ; //"X7_CHAVE"
		"EMPTY(M->NUQ_CCORRE)" ,;  //"X7_CONDIC"
		'S'} ) //"X7_PROPRI"

	Elseif cAtu == "127" // "PCREQ-5641 - Exportação personalizada - Fase 02."

		// Tabela NZJ

		//aSX2         CHAVE ,PATH	 ,ARQUIVO  , NOME                   ,NOMESPA                 ,NOMEENG                  ,ROTINA  ,MODO	,DELET	,TTS   ,UNICO                               ,PYME ,MODOUN	,MODOEMP
		aAdd(aSX2,	{"NZJ"	,""     ,""       ,"FORMULAS EXPORTACAO"   ,"FORMULAS EXPORTACAO"   ,"FORMULAS EXPORTACAO"    ,""	     ,"C"	,0     ,""    ,"NZJ_FILIAL+NZJ_CRELAC+NZJ_DESC"    ,"N"	 ,"C"	    ,"C"	})

		// Campos Tabela NZJ
		aAdd( aSX3, {'NZJ', '01', 'NZJ_FILIAL', 'C', 8, 0, 'Filial'      , 'Sucursal'    , 'Branch'      , 'Filial do Sistema'        , 'Sucursal'                 , 'Branch of the System'     , '@!', '', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), '', '', 1, Chr(254) + Chr(192), '', '', 'U', 'N', '', '', '', '', '', '', '', '', '', '', '033', '', '', ''})
		aAdd( aSX3, {'NZJ', '02', 'NZJ_CRELAC', 'C', 6, 0, 'Cod Relacion', 'Cod Relacion', 'Cod Relacion', 'Cod Tabela Relacionamento', 'Cod Tabela Relacionamento', 'Cod Tabela Relacionamento', '@!', '', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), '', '', 1, Chr(254) + Chr(192), '', '', 'U', 'N', 'V', 'R', '€', "ExistCpo('NQ2',M->NZJ_CRELAC,1)", '', '', '', '', '', '', '', '', '',''})

		aAdd( aSX3, {'NZJ', '03', 'NZJ_DESC'  , 'C',40, 0, 'Desc Formula', 'Desc Formula', 'Desc Formula', 'Descricao formula', 'Descricao formula', 'Descricao formula', '', '', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), '', '', 0, Chr(254) + Chr(192), '', '', 'U', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', ''})

		aAdd( aSX3, {'NZJ', '04', 'NZJ_FUNC'  , 'C', 9, 0, 'Func Formula', 'Func Formula', 'Func Formula', 'Function da Formula', 'Function da Formula', 'Function da Formula', '', '', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), '', '', 0, Chr(254) + Chr(192), '', '', 'U', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', ''})

		aAdd( aSX3, {'NZJ', '06', 'NZJ_PARAM' , 'C', 200, 0, 'Par. Formula', 'Par. Formula', 'Par. Formula', 'Parametros Formula', 'Parametros Formula', 'Parametros Formula', '', '', Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), '', '', 0, Chr(254) + Chr(192), '', '', 'U', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', ''})

		// Indices NZJ
		aAdd( aSIX, {'NZJ','1','NZJ_FILIAL+NZJ_CRELAC+NZJ_DESC','FILIAL + Codigo da tabela de Relacionamento + Descricao da formula','FILIAL + Codigo da tabela de Relacionamento + Descricao da formula','FILIAL + Codigo da tabela de Relacionamento + Descricao da formula','U','','','N'})

	Elseif cAtu == "128" // Habilita a inclusão de follow up com data retroativa.

		aAdd(aSX6,;
		{xFilial("SX6"),;  			// "X6_FIL"
		"MV_JTRFWDR",;				// "X6_VAR"
		"C",;						// "X6_TIPO"
		"Habilita a inclusao de follow up com data retroati",;   // "X6_DESCRIC"
		"¿Permite la inclusion de follow-up con fecha",;		// "X6_DSCSPA"
		"Enables the inclusion of follow up with retroactive",;	// "X6_DSCENG"
		"va? (1-Sim / 2- Nao)",;		// "X6_DESC1"
		"retroactiva? (1-Si/ 2-No)",; 	// "X6_DSCSPA1"
		"date? (1-Yes / No 2)",;		// "X6_DSCENG1"
		"",;						// "X6_DESC2"
		"",;						// "X6_DSCSPA2"
		"",;						// "X6_DSCENG2"
		"1",;						// "X6_CONTEUD"
		"1",;						// "X6_CONTSPA"
		"1",;						// "X6_CONTENG"
		"S",;						// "X6_PROPRI"
		"S",;						// "X6_PYME"
		".T."	} )					// "lAtualiza"

	Elseif cAtu == "129"

		// { "X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC"   ,"X7_PROPRI" }

		aAdd( aSX7, { 'NSZ_CCLIEN'  ,; // "X7_CAMPO"
		'003'         ,; // "X7_SEQUENC"
		'""'          ,; // "X7_REGRA"
		'NSZ_NUMCAS'  ,; // "X7_CDOMIN"
		'P'           ,; // "X7_TIPO"
		'N'           ,; // "X7_SEEK"
		''            ,; // "X7_ALIAS"
		0             ,; // "X7_ORDEM"
		""            ,; // "X7_CHAVE"
		"!J95GCASA()" ,; // "X7_CONDIC"
		'S'} )            // "X7_PROPRI"

		aAdd( aSX7, { 'NSZ_LCLIEN'  ,; // "X7_CAMPO"
		'003'         ,; // "X7_SEQUENC"
		'""'          ,; // "X7_REGRA"
		'NSZ_NUMCAS'  ,; // "X7_CDOMIN"
		'P'           ,; // "X7_TIPO"
		'N'           ,; // "X7_SEEK"
		''            ,; // "X7_ALIAS"
		0             ,; // "X7_ORDEM"
		""            ,; // "X7_CHAVE"
		"!J95GCASA()" ,; // "X7_CONDIC"
		'S'} )            // "X7_PROPRI"

	Elseif cAtu == "130" //Ajuste na validação do campo código de município

		CMPUpdField("SX3", 2, "A2_COD_MUN", "X3_VALID" , 'Vazio().Or.ExistCpo("CC2",M->A2_EST+M->A2_COD_MUN)')

	Elseif cAtu == "131" //"Ajuste do modo de visualização do campo Codigo de Advogado em Follow Up"

		CMPUpdField("SX3", 2, "NTA_CADVCR", "X3_WHEN" , "Iif( Empty(fwFldGet('NTA_CAJURI')) , .F. , .T. )" )

	Elseif cAtu == "132" //Chamado TSTEQJ : "Criação de campo substituto ao campo NYP_DATAAL, campo NYP_DATALT"

		aAdd(aSX3, { 'NYP'			 ,  '29'		  ,'NYP_DATALT' , 'D'			,  8					,  0						, 'Dt alteração'	, 'Fch Modific.'	, 'Change Date'	 ,'Data alteração'				 ,'Fecha modificacion'				, 'Change Date'							 ,  ''										,   ''															                                                        , X3_UOB  ,	 'DATE()'																                                                                                                                                                               ,  ''				,  1				,Chr(133) + Chr(128)	 ,  ''				,  ''					 ,   'S'				,  'N'			,  'V'				,   'R'			 ,   ''				,   ''				,   ''																	                     ,  ''																                         	,   ''														                    			,   ''				,  ''											,  ''															                                  		,  ''					,   ''				,  'S'		 ,   ''				,   ''			,   'N'			 ,   ''				,   'N'			,   ''		 })
		CMPUpdField( "SX3", 2, "NYP_DATAAL", "X3_USADO",X3_NUSO)

	Elseif cAtu == "133" //"Ajuste na consulta padrão de rito e objeto"

		//Objeto
		//          {"XB_ALIAS" ,"XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"       ,"XB_DESCSPA"      ,"XB_DESCENG"   ,"XB_CONTEM"      }
		aAdd( aSXB, { 'NQ4'     , '1'     , '01'   , 'DB'      , 'Objeto Juridico', 'Objeto Juridico', 'Legal Object', 'NQ4'           } )
		aAdd( aSXB, { 'NQ4'     , '2'     , '01'   , '01'      , 'Codigo'  		  , 'Codigo'         , 'Code'        , ''              } )
		aAdd( aSXB, { 'NQ4'     , '2'     , '02'   , '02'      , 'Descrição'	  , 'Descripcion'    , 'Description' , ''              } )
		aAdd( aSXB, { 'NQ4'     , '3'     , '01'   , '01'      , 'Cadastra Novo'  , 'Incluye Nuevo'	 , 'Add New'     , '01'            } )
		aAdd( aSXB, { 'NQ4'     , '4'     , '01'   , '01'      , 'Codigo'         , 'Codigo'         , 'Code'        , 'NQ4_COD'       } )
		aAdd( aSXB, { 'NQ4'     , '4'     , '01'   , '02'      , 'Descricao'      , 'Descripcion'    , 'Description' , 'NQ4_DESC'      } )
		aAdd( aSXB, { 'NQ4'     , '4'     , '02'   , '01'      , 'Código'         , 'Codigo'         , 'Code'        , 'NQ4_COD'       } )
		aAdd( aSXB, { 'NQ4'     , '4'     , '02'   , '02'      , 'Descrição'      , 'Descripcion'    , 'Description' , 'NQ4_DESC'      } )
		aAdd( aSXB, { 'NQ4'     , '5'     , '01'   , ''        , ''               , ''               , ''            , 'NQ4->NQ4_COD'  } )

		//Rito
		aAdd( aSXB, { 'NQO'     , '1'     , '01'   , 'DB'      , 'Rito'           , 'Secuencia'      , 'Sequence'    , 'NQO'           } )
		aAdd( aSXB, { 'NQO'     , '2'     , '01'   , '01'      , 'Codigo'         , 'Codigo'         , 'Code'        , ''              } )
		aAdd( aSXB, { 'NQO'     , '2'     , '02'   , '02'      , 'Descrição'      , 'Descripcion'    , 'Description' , ''              } )
		aAdd( aSXB, { 'NQO'     , '3'     , '01'   , '01'      , 'Cadastra Novo'  , 'Incluye Nuevo'  , 'Add New'     , '01'            } )
		aAdd( aSXB, { 'NQO'     , '4'     , '01'   , '01'      , 'Codigo'         , 'Codigo'         , 'Code'        , 'NQO_COD'       } )
		aAdd( aSXB, { 'NQO'     , '4'     , '01'   , '02'      , 'Descricao'      , 'Descripcion'    , 'Description' , 'NQO_DESC'      } )
		aAdd( aSXB, { 'NQO'     , '4'     , '02'   , '01'      , 'Código'         , 'Codigo'         , 'Code'        , 'NQO_COD'       } )
		aAdd( aSXB, { 'NQO'     , '4'     , '02'   , '02'      , 'Descrição'      , 'Descripcion'    , 'Description' , 'NQO_DESC'      } )
		aAdd( aSXB, { 'NQO'     , '5'     , '01'   , ''        , ''               , ''               , ''            , 'NQO->NQO_COD'  } )

	Elseif cAtu == "134" //"Criação de gatilho no campo Pólo em Envolvidos para ao alterar seu conteúdo limpar o campo Des Tipo Env"

		aAdd( aSX7, { 'NT9_TIPOEN' ,;  // "X7_CAMPO"
		'002'        ,;  // "X7_SEQUENC"
		'""'         ,;  // "X7_REGRA"
		'NT9_DTPENV' ,;  // "X7_CDOMIN"
		'P'          ,;  // "X7_TIPO"
		'N'          ,;  // "X7_SEEK"
		''           ,;  // "X7_ALIAS"
		0            ,;  // "X7_ORDEM"
		""           ,;  // "X7_CHAVE"
		'',;             // "X7_CONDIC"
		'S'} )           // "X7_PROPRI"

	Elseif cAtu == "135"  //"Ajuste no tamanho do campo símbolo da moeda de multa de 2ª instância."

		CMPUpdField( "SX3", 2, "NSY_SIMBM2" , "X3_TAMANHO", 10 )

	Elseif cAtu == "136" //"Ajuste na consulta padrão de comarca"

		//          {"ALIAS","TIPO","SEQ","COLUNA","DESCRI"          ,"DESCSPA"      ,"DESCENG"          ,"CONTEM"}
		aAdd( aSXB, {'NQ6'  ,'1'   ,'01' ,'DB'    ,'Comarca Juridica','Jurisdiccion' ,'Judicial District','NQ6'         } )
		aAdd( aSXB, {'NQ6'  ,'2'   ,'01' ,'01'    ,'Código'          ,'Codigo'       ,'Code'             ,''            } )
		aAdd( aSXB, {'NQ6'  ,'2'   ,'02' ,'02'    ,'Descrição'       ,'Descripcion'  ,'Description'      ,''            } )
		aAdd( aSXB, {'NQ6'  ,'3'   ,'01' ,'01'    ,'Cadastra Novo'   ,'Incluye Nuevo','Add New'          ,'01'          } )
		aAdd( aSXB, {'NQ6'  ,'4'   ,'01' ,'01'    ,'Código'          ,'Codigo'       ,'Code'             ,'NQ6_COD'     } )
		aAdd( aSXB, {'NQ6'  ,'4'   ,'01' ,'02'    ,'Descrição'       ,'Descripcion'  ,'Description'      ,'NQ6_DESC'    } )
		aAdd( aSXB, {'NQ6'  ,'4'   ,'02' ,'01'    ,'Código'          ,'Codigo'       ,'Code'             ,'NQ6_COD'     } )
		aAdd( aSXB, {'NQ6'  ,'4'   ,'02' ,'02'    ,'Descrição'       ,'Descripcion'  ,'Description'      ,'NQ6_DESC'    } )
		aAdd( aSXB, {'NQ6'  ,'5'   ,'01' ,''      ,''                ,''             ,''                 ,'NQ6->NQ6_COD'} )

	Elseif cAtu == "137"  //"Ajuste no campo Descrição Usuário aba Relaciona Pesquisa"

		CMPUpdField( "SX3", 2, "NVK_DUSER " , "X3_RELACAO", "IIF(!INCLUI,Posicione('RD0',1,xFilial('RD0')+JurUsuario(NVK->NVK_CUSER),'RD0_NOME'),'')")

		CMPUpdField( "SX3", 2, "NVK_DUSER " , "X3_INIBRW", "Posicione('RD0',1,xFilial('RD0')+JurUsuario(NVK->NVK_CUSER),'RD0_NOME')")

		aAdd( aSX7, { 'NVK_CUSER'  ,; // "X7_CAMPO"
		'001'         ,; // "X7_SEQUENC"
		'RD0->RD0_NOME'          ,; // "X7_REGRA"
		'NVK_DUSER'  ,; // "X7_CDOMIN"
		'P'           ,; // "X7_TIPO"
		'S'           ,; // "X7_SEEK"
		'RD0'            ,; // "X7_ALIAS"
		1             ,; // "X7_ORDEM"
		"xFilial('RD0')+JurUsuario(M->NVK_CUSER)" ,; // "X7_CHAVE"
		"" ,; // "X7_CONDIC"
		'S'} )            // "X7_PROPRI"

	ElseIf cAtu == "138"  //"Ajuste na ordem dos campos e a propriedades da NU6 "

		CMPUpdField( "SX3", 2, "NU6_FILIAL", "X3_ORDEM",'01' ) //Ordem
		CMPUpdField( "SX3", 2, "NU6_COD", "X3_ORDEM", '02' ) //Ordem
		CMPUpdField( "SX3", 2, "NU6_CCLIEN", "X3_VISUAL",'A' ) //visual = Alterae
		CMPUpdField( "SX3", 2, "NU6_CCLIEN", "X3_ORDEM",'03') //Ordem
		CMPUpdField( "SX3", 2, "NU6_LCLIEN", "X3_VISUAL",'A' )//visual = Alterae
		CMPUpdField( "SX3", 2, "NU6_LCLIEN", "X3_ORDEM",'04' ) //Ordem
		CMPUpdField( "SX3", 2, "NU6_NUMCAS", "X3_ORDEM", '05' ) //Ordem
		CMPUpdField( "SX3", 2, "NU6_DCLIEN", "X3_ORDEM", '06' ) //Ordem
		CMPUpdField( "SX3", 2, "NU6_CAJURI", "X3_ORDEM", '07' ) //Ordem
		CMPUpdField( "SX3", 2, "NU6_CNOTA", "X3_ORDEM", '08' ) //Ordem
		CMPUpdField( "SX3", 2, "NU6_VALOR", "X3_ORDEM", '09' ) //Ordem
		CMPUpdField( "SX3", 2, "NU6_NUMPRO", "X3_ORDEM", '10') //Ordem

	ElseIf cAtu == "139"  //"Campo filial de processo na publicação"

		//         ARQUIVO   ORDEM     CAMPO        TIPO TAMANHO DECIMAL TITULO             TITSPA           TITENG         DESCRIC                      DESCSPA                        DESCENG                    PICT  VALID  USADO                                                                                                                                                              RELAC F3    NIVL     RESRV                 CHECK  TRIGGER  PROPRI  BROWSE  VISUAL  CONTEXT OBRIGAT VLDUSER  CBOX  CBOXSPA  CBOXENG PICTVAR  WHEN  INIBRW    GRPSXG  FOLDER PYME CONDSQL  CHKSQL IDXSRV ORTOGRA   IDXFLD
		aAdd( aSX3, {'NR0' , '04'	, 'NR0_FILPRO', 'C'	,	8   , 	0,	 'Filial Proc.',	'Filial Proc.',	'Filial Proc.',	'Filial do Processo'	   , 'Filial do Processo'       ,	'Filial do Processo'      ,	''	,	'',	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),	'',  '',	0	,	Chr(254) + Chr(192)	,	''	,	'' , 	'U' ,   'S' , 	'A' , 	'R' , 	'' , 	'' , 	'' , 	'' , 	'' , 	'' , 	'' , 	'' , 	''   , 	'' ,  'N',  '' , 	'' , 	'N' , 	'N' , 	'N' } )

		CMPUpdField( "SX3", 2, "NR0_CAJURI", "X3_ORDEM",'05' )
		CMPUpdField( "SX3", 2, "NR0_NUMPRO", "X3_ORDEM",'06' )
		CMPUpdField( "SX3", 2, "NR0_DTPUBL", "X3_ORDEM",'07' )
		CMPUpdField( "SX3", 2, "NR0_SITUAC", "X3_ORDEM",'08' )
		CMPUpdField( "SX3", 2, "NR0_OBS"   , "X3_ORDEM",'09' )
		CMPUpdField( "SX3", 2, "NR0_TEORPB", "X3_ORDEM",'10' )
		CMPUpdField( "SX3", 2, "NR0_PAGINA", "X3_ORDEM",'11' )
		CMPUpdField( "SX3", 2, "NR0_CODREL", "X3_ORDEM",'12' )
		CMPUpdField( "SX3", 2, "NR0_NOME"  , "X3_ORDEM",'13' )
		CMPUpdField( "SX3", 2, "NR0_JORNAL", "X3_ORDEM",'14' )
		CMPUpdField( "SX3", 2, "NR0_VARA"  , "X3_ORDEM",'15' )
		CMPUpdField( "SX3", 2, "NR0_CIDADE", "X3_ORDEM",'16' )
		CMPUpdField( "SX3", 2, "NR0_DTALTE", "X3_ORDEM",'17' )
		CMPUpdField( "SX3", 2, "NR0_ORGAO" , "X3_ORDEM",'18' )
		CMPUpdField( "SX3", 2, "NR0_USRALT", "X3_ORDEM",'19' )
		CMPUpdField( "SX3", 2, "NR0_DTEXCL", "X3_ORDEM",'20' )
		CMPUpdField( "SX3", 2, "NR0_USREXC", "X3_ORDEM",'21' )
		CMPUpdField( "SX3", 2, "NR0_SITUAO", "X3_ORDEM",'22' )
		CMPUpdField( "SX3", 2, "NR0_CCLIEN", "X3_ORDEM",'23' )
		CMPUpdField( "SX3", 2, "NR0_DCLIEN", "X3_ORDEM",'24' )
		CMPUpdField( "SX3", 2, "NR0_PROCO" , "X3_ORDEM",'25' )
		CMPUpdField( "SX3", 2, "NR0_DADVOG", "X3_ORDEM",'26' )
		CMPUpdField( "SX3", 2, "NR0_NOMEPC", "X3_ORDEM",'27' )
		CMPUpdField( "SX3", 2, "NR0_DADVPC", "X3_ORDEM",'28' )
		CMPUpdField( "SX3", 2, "NR0_NOMEPI", "X3_ORDEM",'29' )
		CMPUpdField( "SX3", 2, "NR0_FONTE" , "X3_ORDEM",'30' )
		CMPUpdField( "SX3", 2, "NR0_DTCHEG", "X3_ORDEM",'31' )
		CMPUpdField( "SX3", 2, "NR0_CAJURP", "X3_ORDEM",'32' )
		CMPUpdField( "SX3", 2, "NR0_SIGLA" , "X3_ORDEM",'33' )

	ElseIf cAtu == "140"  //"Propriedade do campo NSY_DENVOL"

		CMPUpdField( "SX3", 2, "NSY_DENVOL", "X3_VISUAL",'V' ) //visual = Visualizar

	Elseif cAtu == "141" //"Criação de gatilho no campo NT2_FILDES para ao alterar seu conteúdo limpar os campos"

		CMPUpdField( "SX3", 2, "NT2_FILDES", "X3_TRIGGER", 'S' )

		aAdd( aSX7, { 'NT2_FILDES' ,; 		// "X7_CAMPO"
		'001'        ,;  					// "X7_SEQUENC"
		'""'         ,;  					// "X7_REGRA"
		'NT2_CNATUT' ,; 					// "X7_CDOMIN"
		'P'          ,;  					// "X7_TIPO"
		'N'          ,; 					// "X7_SEEK"
		''           ,;  					// "X7_ALIAS"
		0            ,; 					// "X7_ORDEM"
		""           ,;  					// "X7_CHAVE"
		"",;  // "X7_CONDIC"
		'S'} )           					// "X7_PROPRI"

		aAdd( aSX7, { 'NT2_FILDES' ,; 		// "X7_CAMPO"
		'002'        ,;  					// "X7_SEQUENC"
		'""'         ,;  					// "X7_REGRA"
		'NT2_CGRUAP' ,; 					// "X7_CDOMIN"
		'P'          ,;  					// "X7_TIPO"
		'N'          ,; 					// "X7_SEEK"
		''           ,;  					// "X7_ALIAS"
		0            ,; 					// "X7_ORDEM"
		""           ,;  					// "X7_CHAVE"
		"",;  // "X7_CONDIC"
		'S'} )

		aAdd( aSX7, { 'NT2_FILDES' ,; 		// "X7_CAMPO"
		'003'        ,;  					// "X7_SEQUENC"
		'""'         ,;  					// "X7_REGRA"
		'NT2_LFORNT' ,; 					// "X7_CDOMIN"
		'P'          ,;  					// "X7_TIPO"
		'N'          ,; 					// "X7_SEEK"
		''           ,;  					// "X7_ALIAS"
		0            ,; 					// "X7_ORDEM"
		""           ,;  					// "X7_CHAVE"
		"",;  // "X7_CONDIC"
		'S'} )

		aAdd( aSX7, { 'NT2_FILDES' ,; 		// "X7_CAMPO"
		'004'        ,;  					// "X7_SEQUENC"
		'""'         ,;  					// "X7_REGRA"
		'NT2_CFORNT' ,; 					// "X7_CDOMIN"
		'P'          ,;  					// "X7_TIPO"
		'N'          ,; 					// "X7_SEEK"
		''           ,;  					// "X7_ALIAS"
		0            ,; 					// "X7_ORDEM"
		""           ,;  					// "X7_CHAVE"
		"",;  // "X7_CONDIC"
		'S'} )

	    aAdd( aSX7, { 'NT2_FILDES' ,; 		// "X7_CAMPO"
		'005'        ,;  					// "X7_SEQUENC"
		'""'         ,;  					// "X7_REGRA"
		'NT2_NOMEFT' ,; 					// "X7_CDOMIN"
		'P'          ,;  					// "X7_TIPO"
		'N'          ,; 					// "X7_SEEK"
		''           ,;  					// "X7_ALIAS"
		0            ,; 					// "X7_ORDEM"
		""           ,;  					// "X7_CHAVE"
		"",;  // "X7_CONDIC"
		'S'} )

		aAdd( aSX7, { 'NT2_FILDES' ,; 		// "X7_CAMPO"
		'006'        ,;  					// "X7_SEQUENC"
		'""'         ,;  					// "X7_REGRA"
		'NT2_PREFIX' ,; 					// "X7_CDOMIN"
		'P'          ,;  					// "X7_TIPO"
		'N'          ,; 					// "X7_SEEK"
		''           ,;  					// "X7_ALIAS"
		0            ,; 					// "X7_ORDEM"
		""           ,;  					// "X7_CHAVE"
		"",;  // "X7_CONDIC"
		'S'} )

		aAdd( aSX7, { 'NT2_FILDES' ,; 		// "X7_CAMPO"
		'007'        ,;  					// "X7_SEQUENC"
		'""'         ,;  					// "X7_REGRA"
		'NT2_CTIPOT' ,; 					// "X7_CDOMIN"
		'P'          ,;  					// "X7_TIPO"
		'N'          ,; 					// "X7_SEEK"
		''           ,;  					// "X7_ALIAS"
		0            ,; 					// "X7_ORDEM"
		""           ,;  					// "X7_CHAVE"
		"",;  // "X7_CONDIC"
		'S'} )

		aAdd( aSX7, { 'NT2_FILDES' ,; 		// "X7_CAMPO"
		'008'        ,;  					// "X7_SEQUENC"
		'""'         ,;  					// "X7_REGRA"
		'NT2_CBANCO' ,; 					// "X7_CDOMIN"
		'P'          ,;  					// "X7_TIPO"
		'N'          ,; 					// "X7_SEEK"
		''           ,;  					// "X7_ALIAS"
		0            ,; 					// "X7_ORDEM"
		""           ,;  					// "X7_CHAVE"
		"",;  // "X7_CONDIC"
		'S'} )


		aAdd( aSX7, { 'NT2_FILDES' ,; 		// "X7_CAMPO"
		'009'        ,;  					// "X7_SEQUENC"
		'""'         ,;  					// "X7_REGRA"
		'NT2_CAGENC' ,; 					// "X7_CDOMIN"
		'P'          ,;  					// "X7_TIPO"
		'N'          ,; 					// "X7_SEEK"
		''           ,;  					// "X7_ALIAS"
		0            ,; 					// "X7_ORDEM"
		""           ,;  					// "X7_CHAVE"
		"",;  // "X7_CONDIC"
		'S'} )

		aAdd( aSX7, { 'NT2_FILDES' ,; 		// "X7_CAMPO"
		'010'        ,;  					// "X7_SEQUENC"
		'""'         ,;  					// "X7_REGRA"
		'NT2_CCONTA' ,; 					// "X7_CDOMIN"
		'P'          ,;  					// "X7_TIPO"
		'N'          ,; 					// "X7_SEEK"
		''           ,;  					// "X7_ALIAS"
		0            ,; 					// "X7_ORDEM"
		""           ,;  					// "X7_CHAVE"
		"",;  // "X7_CONDIC"
		'S'} )

		aAdd( aSX7, { 'NT2_FILDES' ,; 		// "X7_CAMPO"
		'011'        ,;  					// "X7_SEQUENC"
		'""'         ,;  					// "X7_REGRA"
		'NT2_DBANCO' ,; 					// "X7_CDOMIN"
		'P'          ,;  					// "X7_TIPO"
		'N'          ,; 					// "X7_SEEK"
		''           ,;  					// "X7_ALIAS"
		0            ,; 					// "X7_ORDEM"
		""           ,;  					// "X7_CHAVE"
		"",;  // "X7_CONDIC"
		'S'} )

		aAdd( aSX7, { 'NT2_FILDES' ,; 		// "X7_CAMPO"
		'012'        ,;  					// "X7_SEQUENC"
		'""'         ,;  					// "X7_REGRA"
		'NT2_DAGENC' ,; 					// "X7_CDOMIN"
		'P'          ,;  					// "X7_TIPO"
		'N'          ,; 					// "X7_SEEK"
		''           ,;  					// "X7_ALIAS"
		0            ,; 					// "X7_ORDEM"
		""           ,;  					// "X7_CHAVE"
		"",;  // "X7_CONDIC"
		'S'} )

	Elseif cAtu == "142" //"Criação do parâmetro MV_JTIPREL(Tipo de relatório)"
		//     	  "X6_FIL"           ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                     ,"X6_DSCSPA" ,"X6_DSCENG"  ,"X6_DESC1"                                      ,"X6_DSCSPA1"   ,"X6_DSCENG1" ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
		aAdd(aSX6,{xFilial("SX6")   ,"MV_JTIPREL" ,"C"       ,"Permite habilitar qual tipo de relatorio sera"	,""	          ,""	         ,"usado 1 = FWMSPrinter ou 2 = Crystal (Padrao)" ,""           	,""	          ,""        ,""          ,""          ,"2"         ,"2"         ,"2"         ,"S"        ,"S" })

	ElseIf cAtu == "143" //"Adição do campo filial da entidade externa na tabela de envolvidos"

		//         ARQUIVO   ORDEM     CAMPO        TIPO TAMANHO DECIMAL TITULO        TITSPA        TITENG        DESCRIC                 DESCSPA                  DESCENG                 PICT  VALID  USADO                                                                                                                                                               RELAC F3    NIVL   RESRV                 CHECK  TRIGGER  PROPRI  BROWSE  VISUAL  CONTEXT OBRIGAT VLDUSER  CBOX  CBOXSPA  CBOXENG PICTVAR  WHEN  INIBRW    GRPSXG  FOLDER PYME CONDSQL  CHKSQL IDXSRV ORTOGRA   IDXFLD
		aAdd( aSX3, {'NT9' , '85'	, 'NT9_ENVFIL', 'C'	,	8   , 	0,	 'Filial Env', 'Filial Env', 'Filial Env', 'Filial do Envolvido',  'Filial do Envolvido' ,	'Filial do Envolvido',	''	, '',	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), '',   '',	 0	,	Chr(254) + Chr(192)	, ''	,	'' ,  'U' ,   'N' , 	'V' , 	'R' , 	'' , 	'' , 	'' , 	'' , 	'' , 	'' , 	'' , 	'' ,   '033' , 	''  ,  'N',  '' , 	'' , 	'N' , 	'N' , 	'N' } )
	ElseIf cAtu == "144" //" Criação de Perguntas para rotina JURA153 - Levantamento automático"


		aAdd( aSX1, {'JURA153', '01'		,RetTitle('NT2_CNATUT')	, RetTitle('NT2_CNATUT')			,RetTitle('NT2_CNATUT'), 'MV_CH1' ,	TamSX3('NT2_CNATUT')[3]	 ,TamSX3('NT2_CNATUT')[1]		, 0			, 0			, 'G'	, ''		, 'MV_PAR01'  , 	''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 , 	''		, ''			, ''		, 	''	 , ''	  , ''	   ,  ''	  , ''		 , 	''	  ,  ''		, ''	, 	''		, 	''		, 	''	 ,'SED'	, 	''	, 	''	  , ''		  , ''			} )
		aAdd( aSX1, {'JURA153', '02'		,RetTitle('NT2_CTIPOT')	, RetTitle('NT2_CTIPOT')			,RetTitle('NT2_CTIPOT'), 'MV_CH2' ,	TamSX3('NT2_CTIPOT')[3]	 ,TamSX3('NT2_CTIPOT')[1]		, 0			, 0			, 'G'	, ''		, 'MV_PAR02'  ,  	''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 , 	''		, ''			, ''		, 	''	 , ''	  , ''	   ,  ''	  , ''	     ,  ''	  ,  ''		, ''	, 	''		, 	''		, 	''	 ,'05'	, 	''	, 	''	  , ''		  , ''			} )
		aAdd( aSX1, {'JURA153', '03'		,RetTitle('NT2_CFORNT')	, RetTitle('NT2_CFORNT')			,RetTitle('NT2_CFORNT'), 'MV_CH3' , 	TamSX3('NT2_CFORNT')[3]	 ,TamSX3('NT2_CFORNT')[1]		, 0			, 0			, 'G'	, ''		, 'MV_PAR03'  , 	''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 ,  ''		, ''			, ''		, 	''	 , ''	  , ''	   ,  ''	  , ''		 , 	''	  ,  ''		, ''	, 	''		, 	''		, 	''	 ,'SA2' ,   ''	, 	''	  , ''		  , ''			} )
		aAdd( aSX1, {'JURA153', '04'		,RetTitle('NT2_LFORNT')	, RetTitle('NT2_LFORNT')			,RetTitle('NT2_LFORNT'), 'MV_CH4' , 	TamSX3('NT2_LFORNT')[3]	 ,TamSX3('NT2_LFORNT')[1]		, 0			, 0			, 'G'	, ''		, 'MV_PAR04'  , 	''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 , 	''		, ''		    , ''		, 	''	 , ''	  , ''	   ,  ''	  , ''		 , 	''	  ,  ''		, ''	, 	''		, 	''		, 	''	 ,'' 	, 	''	, 	''	  , ''		  , ''			} )
		aAdd( aSX1, {'JURA153', '05'		,RetTitle('NT2_CGRUAP')	, RetTitle('NT2_CGRUAP')			,RetTitle('NT2_CGRUAP'), 'MV_CH5' , 	TamSX3('NT2_CGRUAP')[3]	 ,TamSX3('NT2_CGRUAP')[1]		, 0			, 0			, 'G'	, ''		, 'MV_PAR05'  , 	''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 ,  ''		, ''			, ''		, 	''	 , ''	  , ''	   ,  ''	  , ''		 , 	''	  ,  ''		, ''	, 	''		, 	''		, 	''	 ,'SALNT2' , 	''	, 	''	  , ''		  , ''			} )
		aAdd( aSX1, {'JURA153', '06'		,RetTitle('NT2_CBANCO')	, RetTitle('NT2_CBANCO')			,RetTitle('NT2_CBANCO'), 'MV_CH6' , 	TamSX3('NT2_CBANCO')[3]	 ,TamSX3('NT2_CBANCO')[1]		, 0			, 0			, 'G'	, ''		, 'MV_PAR06'  , 	''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 , 	''		, ''			, ''		, 	''	 , ''	  , ''	   ,  ''	  , ''		 , 	''	  ,  ''		, ''	, 	''		, 	''		, 	''	 ,'SA6' , 	''	, 	''	  , ''		  , ''			} )
		aAdd( aSX1, {'JURA153', '07'		,RetTitle('NT2_CAGENC')	, RetTitle('NT2_CAGENC')			,RetTitle('NT2_CAGENC'), 'MV_CH7' , 	TamSX3('NT2_CAGENC')[3]	 ,TamSX3('NT2_CAGENC')[1]		, 0			, 0			, 'G'	, ''		, 'MV_PAR07'  , 	''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 ,  ''		, ''			, ''		, 	''	 , ''	  , ''	   ,  ''	  , ''		 , 	''	  ,  ''		, ''	, 	''		, 	''		, 	''	 ,'' 	, 	''	, 	''	  , ''		  , ''			} )
		aAdd( aSX1, {'JURA153', '08'		,RetTitle('NT2_CCONTA')	, RetTitle('NT2_CCONTA')			,RetTitle('NT2_CCONTA'), 'MV_CH8' , 	TamSX3('NT2_CCONTA')[3]	 ,TamSX3('NT2_CCONTA')[1]		, 0			, 0			, 'G'	, ''		, 'MV_PAR08'  , 	''		, 	''		, 	''		, 	''		, 	''		, ''			, ''			, ''		, ''		, ''	 ,  ''		, ''			, ''		, 	''	 , ''	  , ''	   ,  ''	  , ''		 , 	''	  ,  ''		, ''	, 	''		, 	''		, 	''	 ,'' 	, 	''	, 	''	  , ''		  , ''			} )

	ElseIf cAtu == "145" //"Mudança de ferramenta de geração de relatórios fase 2"

		CMPUpdField( "SX3", 2, "NQR_EXTENS", "X3_CBOX", '1=RPT;2=DOT;3=PRW' )
		CMPUpdField( "SX3", 2, "NQR_EXTENS", "X3_VALID", 'Pertence("123")' )
		CMPUpdField( "SX3", 2, "NQ9_CODRPT", "X3_VALID", 'ExistCpo("NQR",M->NQ9_CODRPT,1) .AND. J008VDTPRE()' )
		CMPUpdField( "SX3", 2, "NQK_CCONF" , "X3_VALID", 'ExistCpo("NQY",M->NQK_CCONF,1) .OR. Vazio() .AND. J007VDTPRE()')
		CMPUpdField( "SX3", 2, "NQY_CFGJUR", "X3_WHEN" , 'J014WHENCF()')
		CMPUpdField( "SX3", 2, "NQY_CFGJUR", "X3_RELACAO", '' )

		//         {"XB_ALIAS",XB_TIPO,XB_SEQ,XB_COLUNA,XB_DESCRI"        ,"XB_DESCSPA"     ,"XB_DESCENG"       ,"XB_CONTEM"}
		aAdd(aSXB, {'NQR'     , '6'   , '01' , ''      ,''                ,''               ,''                 ,'@#J008FTPREL()'})
		aAdd(aSXB, {'NQY'     , '6'   , '01' , ''      ,''                ,''               ,''                 ,'@#J007FTPREL()'})
		aAdd(aSXB, {'NQYNYB'  , '1'   , '01' ,'DB'     ,'Conf por assunto','Conf por asunto','Check. by subject','NQY'           })
		aAdd(aSXB, {'NQYNYB'  , '2'   , '01' ,'01'     ,'Código'          ,'Código'         ,'Code'             ,''              })
		aAdd(aSXB, {'NQYNYB'  , '4'   , '01' ,'01'     ,'Código'          ,'Código'         ,'Code'             ,'NQY_COD'       })
		aAdd(aSXB, {'NQYNYB'  , '4'   , '01' ,'02'     ,'Desc Config'     ,'Desc Config'    ,'Config Desc'      ,'NQY_DESC'      })
		aAdd(aSXB, {'NQYNYB'  , '5'   , '01' ,''       ,''                ,''               ,''                 ,'NQY_COD'       })
		aAdd(aSXB, {'NQYNYB'  , '6'   , '01' ,''       ,''                ,''               ,''                 ,'@#J158FTPREL()'})

		ATUCONFREL() //Atualiza as configurações de relatórios

		//aAdd(aSX2,{CHAVE ,PATH  ,ARQUIVO,NOME                    ,NOMESPA                  ,NOMEENG            ,ROTINA ,MODO,DELET,TTS,UNICO                                                  ,PYME,MODOUN,MODOEMP})
		aAdd(aSX2, {"NZN" ,""    ,""     ,"Exceções de Relatórios" ,"Excepciones de informes","Report Exceptions",""     ,"C" ,0    ,"" ,'NZN_FILIAL+NZN_CFGREL+NZN_TPCONF+NZN_CAMPO+NZN_TIPOAS',"N" ,"C"   ,"C"    })

		//         "ARQ" , "ORD", "CAMPO"     ,"TIPO","TAM","DEC", "TITULO","TITSPA"    ,"TITENG","DESCRIC"          ,"DESCSPA"             	,"DESCENG"         ,"PICTURE", "VALID","USADO","RELACAO","F3","NIVEL","RESERV","CHECK" ,"TRIGGER","PROPRI","BROWSE" ,"VISUAL","CONTEXT","OBRIGAT","VLDUSER","CBOX", "CBOXSPA", "CBOXENG" , "PICTVAR","WHEN","INIBRW","GRPSXG" ,"FOLDER","PYME" ,"CONDSQL","CHKSQL"}
		aAdd(aSX3, {'NZN', '01' , 'NZN_FILIAL', 'C'  , 8	  , 0   , 'Filial', 'Sucursal' ,'Branch','Filial do sistema', 'Sucursal del sistema','Branch of System', ''      , ''     ,X3_nU  ,''       , '' , 1     , X3_nU_R, ''     , ''      , ''     , 'N'     , 'A'    ,  'R'    , ''      ,''       ,''    , ''       , ''        ,  ''      , ''   ,  ''    , '033'   , ''     , 'N'   ,  ''	    , ''     })
		//         "ARQ" , "ORD", "CAMPO"     ,"TIPO","TAM","DEC", "TITULO"	   ,"TITSPA"        ,"TITENG"  ,"DESCRIC"                  ,"DESCSPA"                 ,"DESCENG"             ,"PICTURE","VALID"                  ,"USADO","RELACAO","F3"     ,"NIVEL","RESERV"            ,"CHECK" ,"TRIGGER","PROPRI","BROWSE" ,"VISUAL","CONTEXT","OBRIGAT","VLDUSER","CBOX", "CBOXSPA","CBOXENG", "PICTVAR","WHEN","INIBRW","GRPSXG","FOLDER","PYME" ,"CONDSQL","CHKSQL"}
		aAdd(aSX3, {'NZN', '02' , 'NZN_CFGREL', 'C'  , 3	  , 0   , 'Conf. Relat' , 'Conf. Inform' ,'Rep Conf','Configuração do Relatório','Configuración de informe','Report Configuration', ''      ,'Vazio().Or.J158VLDREL()',X3_UOB ,''       , 'NQYNYB',1      , Chr(151) + Chr(192), ''     , 'S'     , ''     , 'N'     , 'A'    ,  'R'    , ''      ,''       ,''    , ''       ,''       ,  ''      , ''   ,  ''    , ''     , ''     , 'N'   ,  ''	    , ''     })
		//         "ARQ" , "ORD", "CAMPO"     ,"TIPO","TAM","DEC", "TITULO"	   ,"TITSPA"    ,"TITENG"   ,"DESCRIC"                  ,"DESCSPA"                  ,"DESCENG"                  ,"PICTURE","VALID","USADO","RELACAO"                                                                     ,"F3","NIVEL","RESERV"            ,"CHECK" ,"TRIGGER","PROPRI","BROWSE" ,"VISUAL","CONTEXT","OBRIGAT","VLDUSER","CBOX", "CBOXSPA","CBOXENG", "PICTVAR","WHEN","INIBRW","GRPSXG","FOLDER","PYME" ,"CONDSQL","CHKSQL"}
		aAdd(aSX3, {'NZN', '03' , 'NZN_DCFGRE', 'C'  , 50  , 0   , 'Desc Conf.'  ,'Desc Conf.','Conf Desc','Descrição da configuração','Descripción configuración','Configuration Description', ''      ,''     ,X3_UOB ,'IIF(!INCLUI,POSICIONE("NQY",1,XFILIAL("NQY")+NZN->NZN_CFGREL,"NQY_DESC"),"")',''  ,1      , Chr(150) + Chr(192), ''     , ''      , ''     , 'N'     , 'V'    ,  'V'    , ''      ,''       ,''    , ''       ,''       ,  ''      , ''   ,  ''    , ''     , ''     , 'N'   ,  ''	    , ''    })
		//         "ARQ" , "ORD", "CAMPO"     ,"TIPO","TAM","DEC", "TITULO"	  ,"TITSPA"     ,"TITENG"     ,"DESCRIC"                  ,"DESCSPA"         ,"DESCENG"           ,"PICTURE","VALID"                  ,"USADO","RELACAO","F3","NIVEL","RESERV"            ,"CHECK" ,"TRIGGER","PROPRI","BROWSE" ,"VISUAL","CONTEXT","OBRIGAT","VLDUSER","CBOX"          , "CBOXSPA"       ,"CBOXENG"       , "PICTVAR","WHEN","INIBRW","GRPSXG","FOLDER","PYME" ,"CONDSQL","CHKSQL"}
		aAdd(aSX3, {'NZN', '04' , 'NZN_TPCONF', 'C'  , 1   , 0   , 'Tipo config','Tipo Config','Config Type','Tipo de configuração','Tipo de configuración','Configuration Type', ''      ,'Pertence("123456789AB")',X3_UOB ,''       ,''  ,1      , Chr(133) + Chr(128), ''     , ''      , ''     , 'N'     , 'A'    ,  'R'    , ''      ,''       ,'#JA158LSTNZN()', '#JA158LSTNZN()','#JA158LSTNZN()',  ''      , ''   ,  ''    , ''     , ''     , 'N'   ,  ''	    , ''    })
		//         "ARQ" , "ORD", "CAMPO"    ,"TIPO","TAM","DEC", "TITULO"    ,"TITSPA"    ,"TITENG"    ,"DESCRIC"      ,"DESCSPA"         ,"DESCENG"      ,"PICTURE","VALID"       ,"USADO","RELACAO","F3" ,"NIVEL","RESERV"            ,"CHECK" ,"TRIGGER","PROPRI","BROWSE" ,"VISUAL","CONTEXT","OBRIGAT","VLDUSER","CBOX", "CBOXSPA","CBOXENG", "PICTVAR","WHEN","INIBRW","GRPSXG","FOLDER","PYME" ,"CONDSQL","CHKSQL"}
		aAdd(aSX3, {'NZN', '05' , 'NZN_CAMPO', 'C'  , 10  , 0   , 'Nome campo','Nomb Campo','Field Name','Nome do campo','Nombre del campo','Name of Field', '@!'    ,'J158VLDNZN()',X3_UOB ,''       ,'NZN',1      , Chr(133) + Chr(128), ''     , 'S'     , ''     , 'N'     , 'A'    ,  'R'    , ''      ,''       ,''    , ''       ,''       ,  ''      , ''   ,  ''    , ''     , ''     , 'N'   ,  ''	    , ''    })
		//         "ARQ" , "ORD", "CAMPO"     ,"TIPO","TAM","DEC", "TITULO"	   ,"TITSPA"      ,"TITENG"     ,"DESCRIC"        ,"DESCSPA"         ,"DESCENG"    ,"PICTURE","VALID","USADO","RELACAO","F3","NIVEL","RESERV"            ,"CHECK" ,"TRIGGER","PROPRI","BROWSE" ,"VISUAL","CONTEXT","OBRIGAT","VLDUSER","CBOX", "CBOXSPA","CBOXENG", "PICTVAR","WHEN","INIBRW","GRPSXG","FOLDER","PYME" ,"CONDSQL","CHKSQL"}
		aAdd(aSX3, {'NZN', '06' , 'NZN_TITULO', 'C'  , 12  , 0   , 'Titulo campo','Título campo','Field Title','Titulo do campo','Título del campo','Field Title', ''      ,''     ,X3_UOB ,''       ,''  ,1      , Chr(133) + Chr(128), ''     , ''      , ''     , 'N'     , 'A'    ,  'R'    , ''      ,''       ,''    , ''       ,''       ,  ''      , ''   ,  ''    , ''     , ''     , 'N'   ,  ''	    , ''    })
		//         "ARQ" , "ORD", "CAMPO"     ,"TIPO","TAM","DEC", "TITULO"   ,"TITSPA"   ,"TITENG"  ,"DESCRIC"            ,"DESCSPA"          ,"DESCENG"           ,"PICTURE","VALID"         ,"USADO","RELACAO","F3","NIVEL","RESERV"            ,"CHECK" ,"TRIGGER","PROPRI","BROWSE" ,"VISUAL","CONTEXT","OBRIGAT","VLDUSER","CBOX"       , "CBOXSPA"  ,"CBOXENG"   , "PICTVAR","WHEN","INIBRW","GRPSXG","FOLDER","PYME" ,"CONDSQL","CHKSQL"}
		aAdd(aSX3, {'NZN', '07' , 'NZN_VISIVE', 'C'  , 1   , 0   , 'Visivel ?','¿Visible?','Visible?','Visivel sim ou nao?','¿Visible sí o no?','Visible yes or no?', ''      ,'PERTENCE("12")',X3_UOB ,'"1"'    ,''  ,1      , Chr(133) + Chr(128), ''     , ''      , ''     , 'N'     , 'A'    ,  'R'    , ''      ,''       ,'1=Sim;2=Não', '1=Sí;2=No','1=Yes;2=No',  ''      , ''   ,  ''    , ''     , ''     , 'N'   ,  ''	    , ''    })
		//         "ARQ" , "ORD", "CAMPO"     ,"TIPO","TAM","DEC", "TITULO"	   ,"TITSPA"      ,"TITENG"   ,"DESCRIC"                  ,"DESCSPA"              ,"DESCENG"          ,"PICTURE","VALID"                            ,"USADO","RELACAO","F3"     ,"NIVEL","RESERV"            ,"CHECK" ,"TRIGGER","PROPRI","BROWSE" ,"VISUAL","CONTEXT","OBRIGAT","VLDUSER","CBOX", "CBOXSPA","CBOXENG", "PICTVAR","WHEN","INIBRW","GRPSXG","FOLDER","PYME" ,"CONDSQL","CHKSQL"}
		aAdd(aSX3, {'NZN', '08' , 'NZN_TIPOAS', 'C'  , 3	  , 0   , 'Cod Assunto' , 'Cód Asunto' ,'Subj Code','Codigo do tipo de assunto','Código tipo de asunto','Subject Type Code', ''      ,'ExistCPO("NYB", M->NZN_TIPOAS, 1)',X3_UOB ,''       , 'NQYNYB',1      , Chr(132) + Chr(128), ''     , ''      , ''     , 'N'     , 'A'    ,  'R'    , ''      ,''       ,''    , ''       ,''       ,  ''      , ''   ,  ''    , ''     , ''     , 'N'   ,  ''	    , ''     })

		//aSiX     IND  ,ORD,"CHAVE"                                     ,"DESCRICAO"                             ,"DESCSPA"                              ,"DESCENG"                             ,"PROPRI","F3","NICKNAME","SHOWPESQ
		aAdd(aSiX,{"NZN","1","NZN_FILIAL+NZN_TPCONF+NZN_CAMPO+NZN_TIPOAS","Tipo config + Nome campo + Cod Assunto","Tipo Config + Nomb Campo + Cód Asunto","Config Type + Field Name + Subj Code","S"     ,""  ,""        ,"S"})

		aAdd( aSX7, { 'NZN_CFGREL' ,; 	// "X7_CAMPO"
		'001'        ,;  					// "X7_SEQUENC"
		'NQY->NQY_DESC'     ,;  			// "X7_REGRA"
		'NZN_DCFGRE' ,; 					// "X7_CDOMIN"
		'P'          ,;  					// "X7_TIPO"
		'S'          ,; 					// "X7_SEEK"
		'NQY'        ,;  					// "X7_ALIAS"
		1            ,; 					// "X7_ORDEM"
		"XFILIAL('NQY')+M->NZN_CFGREL",;// "X7_CHAVE"
		"",;  // "X7_CONDIC"
		'S'} )

		aAdd( aSX7, { 'NZN_CAMPO' ,; 	// "X7_CAMPO"
		'001'        ,;  					// "X7_SEQUENC"
		'JurGetDados("SX3", 2, M->NZN_CAMPO, "X3_TITULO")' ,; // "X7_REGRA"
		'NZN_TITULO' ,; 					// "X7_CDOMIN"
		'P'          ,;  					// "X7_TIPO"
		'N'          ,; 					// "X7_SEEK"
		''           ,;  					// "X7_ALIAS"
		0            ,; 					// "X7_ORDEM"
		"",;// "X7_CHAVE"
		"",;  // "X7_CONDIC"
		'S'} )

		aAdd( aSX7, { 'NZN_CAMPO' ,; 	// "X7_CAMPO"
		'002'        ,;  					// "X7_SEQUENC"
		''           ,; 		 			// "X7_REGRA"
		'NZN_TITULO' ,; 					// "X7_CDOMIN"
		'P'          ,;  					// "X7_TIPO"
		'N'          ,; 					// "X7_SEEK"
		''        ,;  					// "X7_ALIAS"
		0            ,; 					// "X7_ORDEM"
		"",;// "X7_CHAVE"
		"EMPTY(M->NZN_CAMPO)",;  // "X7_CONDIC"
		'S'} )
		//         {"XB_ALIAS",XB_TIPO,XB_SEQ,XB_COLUNA,XB_DESCRI"           ,"XB_DESCSPA"        ,"XB_DESCENG"   ,"XB_CONTEM"}
		aAdd(aSXB, {'NZN'     , '1'   , '01' ,'RE'     ,'Campos do relatorio','Campos del informe','Report Fields','NQY'             })
		aAdd(aSXB, {'NZN'     , '2'   , '01' ,'01'     ,''                   ,''                  ,''             ,'JA158F3NZN()'    })
		aAdd(aSXB, {'NZN'     , '5'   , '01' ,''       ,''                   ,''                  ,''             ,'JURSX3->X3_CAMPO'})



	ElseIf cAtu == "146" //"Parametro para Exibição da caixa de dialogo dos processos encontrados em outra instância - JURA020"
		//     		 	"X6_FIL"		,"X6_VAR"     ,		"X6_TIPO"	,		"X6_DESCRIC"												,		"X6_DSCSPA"	,	"X6_DSCENG"	,			"X6_DESC1" 												,		"X6_DSCSPA1"					,		"X6_DSCENG1"		,	"X6_DESC2","X6_DSCSPA2"				,"X6_DSCENG2"		,	"X6_CONTEUD"	,		"X6_CONTSPA"	,		"X6_CONTENG"		,		"X6_PROPRI",		"X6_PYME"}
		aAdd(aSX6,{xFilial("SX6"),		"MV_J020INS" ,		"C"			,		"JURA020 - Exibe caixa de dialogo informando que a "	,		""				,	""				,			"o processo foi encontrado em uma instancia        ",		""								,		""					,	"não atual ? 1=Sim ,2= Não"        ,""					,	""				,		"1"				,		"1"         		,		"1"			,		"S"        ,"S" })

	Elseif cAtu == "147" //"Criação dos parâmetros MV_J098IDX, MV_J099IDX, MV_J100IDX e MV_J106IDX, para informar o indice de ordenação desejado"
		//     	  "X6_FIL"           ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                     ,"X6_DSCSPA" ,"X6_DSCENG"  ,"X6_DESC1"                                      ,"X6_DSCSPA1"   ,"X6_DSCENG1" ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

		CMPUpdField("SX3", 2, "NTA_CANDAM" , "X3_RESERV", Chr(158) + Chr(65) )
		CMPUpdField("SX3", 2, "NTA_CANDAM" , "X3_USADO" , X3_UOB)
		CMPUpdField("SX3", 2, "NTA_CANDAM" , "X3_BROWSE", "S")

		CMPUpdField("SX3", 2, "NT4_CFWLP"  , "X3_RESERV", Chr(158) + Chr(65) )
		CMPUpdField("SX3", 2, "NT4_CFWLP"  , "X3_USADO" , X3_UOB)
		CMPUpdField("SX3", 2, "NT4_CFWLP"  , "X3_BROWSE", "S")

		aAdd(aSX6,{xFilial("SX6")   ,"MV_J098IDX" ,"C"       ,"Para ordernar o grid de garantia por dentro do"  ,""	          ,""	         ,"processo diferente da ordenacao padrao            " ,""           	,""	          ,"informe o indice que existente na tabela NT2      "        ,""          ,""          ,"1"         ,"1"         ,"1"         ,"S"        ,"S" })
		aAdd(aSX6,{xFilial("SX6")   ,"MV_J099IDX" ,"C"       ,"Para ordernar o grid de Despesas do"             ,""	          ,""	         ,"processo diferente da ordenacao padrao            " ,""           	,""	          ,"informe o indice que existente na tabela NT3      "        ,""          ,""          ,"1"         ,"1"         ,"1"         ,"S"        ,"S" })
		aAdd(aSX6,{xFilial("SX6")   ,"MV_J100IDX" ,"C"       ,"Para ordernar o grid de Andamentos por dentro do",""	          ,""	         ,"processo diferente da ordenacao padrao            " ,""           	,""	          ,"informe o indice que existente na tabela NT4      "        ,""          ,""          ,"1"         ,"1"         ,"1"         ,"S"        ,"S" })
		aAdd(aSX6,{xFilial("SX6")   ,"MV_J106IDX" ,"C"       ,"Para ordernar o grid de follow-up por dentro do" ,""	          ,""	         ,"processo diferente da ordenacao padrao            " ,""           	,""	          ,"informe o indice que existente na tabela NTA      "        ,""          ,""          ,"1"         ,"1"         ,"1"         ,"S"        ,"S" })

	Elseif cAtu == "148" //"Ajuste no tamanho do campo de usuario de encerramento do processo"
		CMPUpdField( "SX3", 2, "NSZ_USUENC" , "X3_TAMANHO", 25 )

	Elseif cAtu == "149" //"Criação de gatilho para zerar os campos NT2_VCPROV, NT2_VJPROV e NT2_VLRATU ao mudar a forma de correção"

		aAdd( aSX7, { 'NT2_CCOMON' ,;  // "X7_CAMPO"
					  '002'        ,;  // "X7_SEQUENC"
		              '0'          ,;  // "X7_REGRA"
		              'NT2_VCPROV' ,;  // "X7_CDOMIN"
		              'P'          ,;  // "X7_TIPO"
		              'N'          ,;  // "X7_SEEK"
		              ''           ,;  // "X7_ALIAS"
		              0            ,;  // "X7_ORDEM"
		              ""           ,;  // "X7_CHAVE"
		              ''           ,;  // "X7_CONDIC"
		              'S'} )           // "X7_PROPRI"

		aAdd( aSX7, { 'NT2_CCOMON' ,;  // "X7_CAMPO"
					  '003'        ,;  // "X7_SEQUENC"
		              '0'          ,;  // "X7_REGRA"
		              'NT2_VJPROV' ,;  // "X7_CDOMIN"
		              'P'          ,;  // "X7_TIPO"
		              'N'          ,;  // "X7_SEEK"
		              ''           ,;  // "X7_ALIAS"
		              0            ,;  // "X7_ORDEM"
		              ""           ,;  // "X7_CHAVE"
		              ''           ,;  // "X7_CONDIC"
		              'S'} )           // "X7_PROPRI"

		aAdd( aSX7, { 'NT2_CCOMON' ,;  // "X7_CAMPO"
					  '004'        ,;  // "X7_SEQUENC"
		              '0'          ,;  // "X7_REGRA"
		              'NT2_VLRATU' ,;  // "X7_CDOMIN"
		              'P'          ,;  // "X7_TIPO"
		              'N'          ,;  // "X7_SEEK"
		              ''           ,;  // "X7_ALIAS"
		              0            ,;  // "X7_ORDEM"
		              ""           ,;  // "X7_CHAVE"
		              ''           ,;  // "X7_CONDIC"
		              'S'} )           // "X7_PROPRI"
	Elseif cAtu == "150" //"Ajuste na condição de edição dos campos Cliente? e Fornecedor? na aba de Envolvidos"


		CMPUpdField( "SX3", 2, "NT9_TFORNE" , "X3_RELACAO", "2")

		CMPUpdField( "SX3", 2, "NT9_TIPOCL" , "X3_RELACAO", "2")


		CMPUpdField( "SX3", 2, "NT9_TFORNE" , "X3_WHEN", "FwFldGet('NT9_TIPOCL') == '2'")

		CMPUpdField( "SX3", 2, "NT9_TIPOCL" , "X3_WHEN", "FwFldGet('NT9_TFORNE') == '2'")

		CMPUpdField( "SX3", 2,"NSZ_TIPOAS"  ,"X3_RELACAO","J095Incid()")

	Elseif cAtu == "151" //"Ajuste na validação dos campos de correção de valor para zerar valores ao serem editados"

		CMPUpdField( "SX3", 2,"NSY_CCOMON","X3_VALID","(ExistCpo('NW7',M->NSY_CCOMON,1).And.JurValNW7(FwFldGet('NSY_CCOMON'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NSY_CFCOR1","X3_VALID","(ExistCpo('NW7',M->NSY_CFCOR1,1).And.JurValNW7(FwFldGet('NSY_CFCOR1'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NSY_CFCOR2","X3_VALID","(ExistCpo('NW7',M->NSY_CFCOR2,1).And.JurValNW7(FwFldGet('NSY_CFCOR2'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NSY_CFCORT","X3_VALID","(ExistCpo('NW7',M->NSY_CFCORT,1).And.JurValNW7(FwFldGet('NSY_CFCORT'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NSY_CFCORC","X3_VALID","(ExistCpo('NW7',M->NSY_CFCORC,1).And.JurValNW7(FwFldGet('NSY_CFCORC'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NSY_CFCMUL","X3_VALID","(ExistCpo('NW7',M->NSY_CFCMUL,1).And.JurValNW7(FwFldGet('NSY_CFCMUL'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NSY_FCJURO","X3_VALID","(ExistCpo('NW7',M->NSY_FCJURO,1).And.JurValNW7(FwFldGet('NSY_FCJURO'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NSY_CFJUR1","X3_VALID","(ExistCpo('NW7',M->NSY_CFJUR1,1).And.JurValNW7(FwFldGet('NSY_CFJUR1'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NSY_FCJUR1","X3_VALID","(ExistCpo('NW7',M->NSY_FCJUR1,1).And.JurValNW7(FwFldGet('NSY_FCJUR1'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NSY_CFMUL2","X3_VALID","(ExistCpo('NW7',M->NSY_CFMUL2,1).And.JurValNW7(FwFldGet('NSY_CFMUL2'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NSY_FCJUR2","X3_VALID","(ExistCpo('NW7',M->NSY_FCJUR2,1).And.JurValNW7(FwFldGet('NSY_FCJUR2'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NSY_CFMULT","X3_VALID","(ExistCpo('NW7',M->NSY_CFMULT,1).And.JurValNW7(FwFldGet('NSY_CFMULT'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NSY_FCJURT","X3_VALID","(ExistCpo('NW7',M->NSY_FCJURT,1).And.JurValNW7(FwFldGet('NSY_FCJURT'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NSY_CFMULC","X3_VALID","(ExistCpo('NW7',M->NSY_CFMULC,1).And.JurValNW7(FwFldGet('NSY_CFMULC'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NSY_FCJURC","X3_VALID","(ExistCpo('NW7',M->NSY_FCJURC,1).And.JurValNW7(FwFldGet('NSY_FCJURC'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NSZ_CFCORR","X3_VALID","(ExistCpo('NW7',M->NSZ_CFCORR,1).And.JurValNW7(FwFldGet('NSZ_CFCORR'))).OR.(Vazio() .And. J002ClrAtu())")
		CMPUpdField( "SX3", 2,"NT2_CCOMON","X3_VALID","(ExistCpo('NW7',M->NT2_CCOMON,1).And.JurValNW7(FwFldGet('NT2_CCOMON'))).OR.(Vazio() .And. J002ClrAtu())")

	ElseIf cAtu == "152" //"Redefinição das validações dos campos Cliente/Fornecedor na rotina de Processos"

		CMPUpdField( "SX3", 2,"NSZ_CCLIEN","X3_VALID","")
		CMPUpdField( "SX3", 2,"NSZ_LCLIEN","X3_VALID","(ExistCpo('SA1',M->NSZ_CCLIEN+M->NSZ_LCLIEN,1).And.JAATUNT9().And.JVldClRst(M->NSZ_CCLIEN,M->NSZ_LCLIEN))")

		CMPUpdField( "SX3", 2,"NT9_CEMPCL","X3_VALID","Vazio() .Or. JA105VLCLI()")
		CMPUpdField( "SX3", 2,"NT9_LOJACL","X3_VALID","Vazio() .OR. J95VldNT9('SA1')")

		CMPUpdField( "SX3", 2,"NT9_CFORNE","X3_VALID","")
		CMPUpdField( "SX3", 2,"NT9_LFORNE","X3_VALID","Vazio() .OR. J95VldNT9('SA2')")

		CMPUpdField( "SX3", 2,"NSZ_TIPOAS","X3_RELACAO","J095Incid()")

		aAdd( aSX7, { 'NT9_CFORNEN',;  // "X7_CAMPO"
						'001'        ,;  // "X7_SEQUENC"
						'  '         ,;  // "X7_REGRA"
						'NT9_LFORNE' ,;  // "X7_CDOMIN"
						'P'          ,;  // "X7_TIPO"
						'N'          ,;  // "X7_SEEK"
						''           ,;  // "X7_ALIAS"
						0            ,;  // "X7_ORDEM"
						""           ,;  // "X7_CHAVE"
						''           ,;  // "X7_CONDIC"
						'S'   } )        // "X7_PROPRI"


	ElseIf cAtu == "153" //"Ajustes na campos, consultas e gatilhos de desdobramento de pagamento de correspondente"

		CMPUpdField( "SX3", 2,"NSU_DTCONT","X3_CONTEXT","R")

		CMPUpdField( "SX3", 2,"NU4_CMOEDE","X3_WHEN","JA132WHEN('NU4_CMOEDE')")
		CMPUpdField( "SX3", 2,"NU4_VLRDES","X3_WHEN","JA132WHEN('NU4_VLRDES')")

		CMPUpdField( "SX3", 2,"NU4_CMOEHO","X3_WHEN","JA132WHEN('NU4_CMOEHO')")
		CMPUpdField( "SX3", 2,"NU4_VLRHON","X3_WHEN","JA132WHEN('NU4_VLRHON')")





		aAdd( aSX7, { 'NU6_CAJURI',;  // "X7_CAMPO"
						'002'        ,;  // "X7_SEQUENC"
						'NT9->NT9_NOME'         ,;  // "X7_REGRA"
						'NU6_PATIVO' ,;  // "X7_CDOMIN"
						'P'          ,;  // "X7_TIPO"
						'S'          ,;  // "X7_SEEK"
						'NSU'           ,;  // "X7_ALIAS"
						1            ,;  // "X7_ORDEM"
						"xFilial('NT9')+M->NU6_CAJURI+'1'+'1'",;// "X7_CHAVE"
						''           ,;  // "X7_CONDIC"
						'S'   } )     // "X7_PROPRI"



		aAdd( aSX7, { 'NU6_CAJURI',;  // "X7_CAMPO"
						'003'        ,;  // "X7_SEQUENC"
						'NT9->NT9_NOME'         ,;  // "X7_REGRA"
						'NU6_PPASSI' ,;  // "X7_CDOMIN"
						'P'          ,;  // "X7_TIPO"
						'S'          ,;  // "X7_SEEK"
						'NSU'           ,;  // "X7_ALIAS"
						1            ,;  // "X7_ORDEM"
						"xFilial('NT9')+M->NU6_CAJURI+'2'+'1'",;// "X7_CHAVE"
						''           ,;  // "X7_CONDIC"
						'S'   } )     // "X7_PROPRI"


		aAdd( aSX7, { 'NU6_CAJURI',;  // "X7_CAMPO"
						'008'        ,;  // "X7_SEQUENC"
						'NSU->NSU_COD'         ,;  // "X7_REGRA"
						'NU6_CCONTR' ,;  // "X7_CDOMIN"
						'P'          ,;  // "X7_TIPO"
						'S'          ,;  // "X7_SEEK"
						'NSU'           ,;  // "X7_ALIAS"
						1            ,;  // "X7_ORDEM"
						"FwXFilial('NSU')+FwFldGet('NU6_CAJURI')+FwFldGet('A2_COD')+FwFldGet('A2_LOJA')",;// "X7_CHAVE"
						''           ,;  // "X7_CONDIC"
						'S'   } )     // "X7_PROPRI"

		aAdd( aSX7, { 'NU6_CAJURI',;  // "X7_CAMPO"
						'009'        ,;  // "X7_SEQUENC"
						'NSU->NSU_CTCONT',;  // "X7_REGRA"
						'NU6_CTCONT' ,;  // "X7_CDOMIN"
						'P'          ,;  // "X7_TIPO"
						'S'          ,;  // "X7_SEEK"
						'NSU'           ,;  // "X7_ALIAS"
						1            ,;  // "X7_ORDEM"
						"FwXFilial('NSU')+FwFldGet('NU6_CAJURI')+FwFldGet('A2_COD')+FwFldGet('A2_LOJA')",;// "X7_CHAVE"
						''           ,;  // "X7_CONDIC"
						'S'   } )     // "X7_PROPRI"

		aAdd( aSX7, { 'NU6_CAJURI',;  // "X7_CAMPO"
						'010'        ,;  // "X7_SEQUENC"
						'POSICIONE("NSQ",1,XFILIAL("NSU")+NSU->NSU_CTCONT,"NSQ_DESC")',;  // "X7_REGRA"
						'NU6_DTCONT' ,;  // "X7_CDOMIN"
						'P'          ,;  // "X7_TIPO"
						'S'          ,;  // "X7_SEEK"
						'NSU'           ,;  // "X7_ALIAS"
						1            ,;  // "X7_ORDEM"
						'POSICIONE("NSQ",1,XFILIAL("NSQ")+NSU->NSU_CTCONT,"NSQ_DESC")',;// "X7_CHAVE"
						''           ,;  // "X7_CONDIC"
						'S'   } )	     // "X7_PROPRI"
		aAdd( aSX7, { 'NU6_CAJURI',;  // "X7_CAMPO"
						'011'        ,;  // "X7_SEQUENC"
						'NSU->NSU_INIVGN',;  // "X7_REGRA"
						'NU6_INIVGN' ,;  // "X7_CDOMIN"
						'P'          ,;  // "X7_TIPO"
						'S'          ,;  // "X7_SEEK"
						'NSU'           ,;  // "X7_ALIAS"
						1            ,;  // "X7_ORDEM"
						"FwXFilial('NSU')+FwFldGet('NU6_CAJURI')+FwFldGet('A2_COD')+FwFldGet('A2_LOJA')",;// "X7_CHAVE"
						''           ,;  // "X7_CONDIC"
						'S'   } )	     // "X7_PROPRI"

		aAdd( aSX7, { 'NU6_CAJURI',;  // "X7_CAMPO"
						'012'        ,;  // "X7_SEQUENC"
						'NSU->NSU_FIMVGN',;  // "X7_REGRA"
						'NU6_FIMVGN' ,;  // "X7_CDOMIN"
						'P'          ,;  // "X7_TIPO"
						'S'          ,;  // "X7_SEEK"
						'NSU'           ,;  // "X7_ALIAS"
						1            ,;  // "X7_ORDEM"
						"FwXFilial('NSU')+FwFldGet('NU6_CAJURI')+FwFldGet('A2_COD')+FwFldGet('A2_LOJA')",;// "X7_CHAVE"
						''           ,;  // "X7_CONDIC"
						'S'   } )

		aAdd( aSX7, { 'NU6_CAJURI',;  // "X7_CAMPO"
						'013'        ,;  // "X7_SEQUENC"
						"JA132NU6(FwFldGet('NU6_CAJURI'))",;  // "X7_REGRA"
						'NU6_DCLIEN' ,;  // "X7_CDOMIN"
						'P'          ,;  // "X7_TIPO"
						'N'          ,;  // "X7_SEEK"
						''           ,;  // "X7_ALIAS"
						0           ,;  // "X7_ORDEM"
						''           ,;  // "X7_CHAVE"
						''           ,;  // "X7_CONDIC"
						'S'   } )


		aAdd( aSXB, {'NU6NSZ',	'1',	'01',	'RE','Pasta Desdobramento'	,	'Pasta Desdobramento'	,	'Pasta Desdobramento',	'NSZ'			})
		aAdd( aSXB, {'NU6NSZ',	'2',	'01',	'01',	''						,		''						,	''						,	'JA132NSZ()'		})
		aAdd( aSXB, {'NU6NSZ',	'4',	'01',	'02','Código'					,	'Código'					,	'Código'				,	'NSZ_COD'		})
		aAdd( aSXB, {'NU6NSZ',	'4',	'02',	'03','Dt Abertura'			,	'Dt Abertura'				,	'Dt Abertura'			,	'NSZ_DTENTR'	})
		aAdd( aSXB, {'NU6NSZ',	'4',	'03',	'04','Cliente'				,	'Cód Cliente'				,	'Cód Cliente'			,	'NSZ_CCLIEN'	})
		aAdd( aSXB, {'NU6NSZ',	'4',	'04',	'05','Loja'					,	'Loja'					,	'Loja'				,	'NSZ_LCLIEN'	})
		aAdd( aSXB, {'NU6NSZ',	'5',	'01',	''	,	''						,		''						,		''					,	'NSZ->NSZ_COD'	})

		CMPUpdField( "SX3", 2,"NU6_CAJURI","X3_F3"   ,"NU6NSZ")
		CMPUpdField( "SX3", 2,"NU6_COD"   ,"X3_ORDEM",    "07")
		CMPUpdField( "SX3", 2,"NU6_CAJURI","X3_ORDEM",    "01")
		CMPUpdField( "SX3", 2,"NU6_VALOR" ,"X3_VISUAL",    "A")

	ElseIf cAtu == "154" //"Ajuste na condição de edição do campo NT3_CONDPAG"

		CMPUpdField( "SX3", 2,"NT3_CONDPG","X3_WHEN","JurLAltera('NT3') .AND. Empty(FWFldGet('NT3_DTFIN'))")
		CMPUpdField( "SX3", 2,"NT3_DTFIN","X3_WHEN","Empty(FWFldGet('NT3_CONDPG'))")

	ElseIf cAtu == "155" //"Ajuste nos gatilhos de cadastro de Pesquisa"

		aAdd( aSX7, {'NVJ_CASJUR','001','NYB->NYB_DESC','NVJ_DASJUR','P','N','NYB',0,'','','S'} )
		aAdd( aSX7, {'NVJ_CASJUR','002','""','NVJ_DASJUR','P','N','',0,'EMPTY(NVJ_CASJUR)','EMPTY(NVJ_CASJUR)','S'} )
		aAdd( aSX7, {'NVJ_CPESQ'	, '001'	,'NVG->NVG_DESC'		,'NVJ_PESQUI','P'		,'S'	,'NVG',1	,'xFilial("NVG")+M->NVJ_CPESQ'	,'','S'} )

	ElseIf cAtu == "156"

		CMPUpdField( "SX3", 2, "NT9_NOME", "X3_ORDEM", '15' ) //Ordem
		CMPUpdField( "SX3", 2, "NT9_CFORNE", "X3_ORDEM", '16' ) //Ordem
		CMPUpdField( "SX3", 2, "NT9_LFORNE", "X3_ORDEM", '17' ) //Ordem


	ElseIf cAtu = "157" //"Remoção da validação da Consulta Padrão SU5JUR"

		CMPUpdField( "SXB", 1,'SU5JUR601',"XB_CONTEM","")


	ElseIf cAtu = "158" //"Ajuste na consulta padrão e regra dos levantamentos de Garantias"
		aAdd( aSXB, {'NT2NT2',	'1',	'01',	'RE', 'Garantias'	,	'Garantias'	,	'Warranties',	'NT2'			})
		aAdd( aSXB, {'NT2NT2',	'2',	'01',	'01', ''	        ,	''	        ,	''          ,'JA098F3SLD()'		})
		aAdd( aSXB, {'NT2NT2',	'5',	'01',	''  , ''	        ,	''	        ,	''          ,'NT2->NT2_COD'	    })
		
	ElseIf cAtu = "159" //"Criação do parâmetro MV_JTPTTB (Tipo do título dos valores de tarifas bancárias e impostos)"
		//        "X6_FIL"         ,"X6_VAR"    ,"X6_TIPO" ,"X6_DESCRIC"                                        ,"X6_DSCSPA"                                        ,"X6_DSCENG"                                 ,"X6_DESC1" ,"X6_DSCSPA1"           ,"X6_DSCENG1"   ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
		aAdd(aSX6,{xFilial("SX6")  ,"MV_JTPTTB" ,"C"       ,"Tipo do título dos valores de tarifas bancárias e" ,"Tipo de título de las comisiones bancarias y los" ,"Type of title of the bank fee amounts and" ,"impostos" ,"valores de impuestos" ,"taxes"        ,""        ,""          ,""          ,""          ,""          ,""          ,"S"        ,"S" })

		//Exclusão do gatilho do campo NT2_FILDES para o campo NT2_CTIPOT
		//         {"X7_CAMPO"  ,"X7_SEQUENC"," X7_REGRA","X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI","lApaga"}
		aAdd(aSX7, {"NT2_FILDES", "007"      , '""'      ,"NT2_CTIPOT", "P"     , "N"     , ""       , 0        , ""       , ""        ,"S"        ,"__lApaga"})
		

	ElseIf cAtu == "160" //"Ajuste no retorno da consulta padrão NT9ENT"
	
		aAdd( aSXB, {'NT9ENT', '1' , '01' ,  'RE', 'Entidades Envolvidos' , 'Entidades Envolvidos' , 'Entidades Envolvidos' , ''})
		aAdd( aSXB, {'NT9ENT', '2' , '01' ,  '01', ''  , '' , '' , 'J105SelEnt()' })
		aAdd( aSXB, {'NT9ENT', '5' , '01' ,  ''  , ''  , '' , '' , 'J105GEnt()'   })
		aAdd( aSXB, {'NT9ENT', '5' , '02' ,  ''  , ''  , '' , '' , 'J105GChav()'  })
	
	ElseIf cAtu == "161" //"Ajuste nos campos NVK_CUSER e NVK_DUSER para o campo ser gatilhado e mostrado corretamente no grid"
	
		CMPUpdField( "SX3", 2,"NVK_CUSER" ,"X3_VALID", "J163VldUsu()" )
		CMPUpdField( "SX3", 2,"NVK_DUSER" ,"X3_RELACAO", "IF(!INCLUI,USRRETNAME(M->NVK_CUSER),'')" )
		CMPUpdField( "SX3", 2,"NVK_DUSER" ,"X3_INIBRW", "UsrRetName(NVK->NVK_CUSER)" )
		// ajuste no gatilho
		aAdd(aSX7, {'NVK_CUSER' , '001' , 'USRRETNAME(M->NVK_CUSER)' , 'NVK_DUSER' , 'P' , 'N' , '' , 0 , '' , '' , '' })
	
	ElseIf cAtu == "162" //"Alteração da descrição do parametro 'MV_JFTJURI'"

		aAdd(aSX6,;
		{xFilial("SX6"),;  			                             // "X6_FIL"
		"MV_JFTJURI",;				                             // "X6_VAR"
		"C",;						                             // "X6_TIPO"
		"Habilita integração entre os módulos SIGAJURI/SIGA",;   // "X6_DESCRIC"
		"",;		                                             // "X6_DSCSPA"
		"",;	                                                 // "X6_DSCENG"
		"1 = PFS x Juri Integrados - Escritórios;          ",;	 // "X6_DESC1"
		"",; 	                                                 // "X6_DSCSPA1"
		"",;	                                                 // "X6_DSCENG1"
		" 2 = Apenas Juri - Depto. Jurídicos               ",;	 // "X6_DESC2"
		"",;						                             // "X6_DSCSPA2"
		"",;						                             // "X6_DSCENG2"
		"1",;						                             // "X6_CONTEUD"
		"",;						                             // "X6_CONTSPA"
		"",;						                             // "X6_CONTENG"
		"",;						                             // "X6_PROPRI"
		"S",;						                             // "X6_PYME"
		".T."	} )					                             // "lAtualiza"

	Elseif cAtu == "163" //"Ajuste ao limpar campo de Sigla do profissional no assunto jurídico."

		aAdd( aSX7, { 'NSZ_SIGLA1' ,;           // "X7_CAMPO"
					  '004'        ,;           // "X7_SEQUENC"
		              ''           ,;           // "X7_REGRA"
		              'NSZ_CPART1' ,;           // "X7_CDOMIN"
		              'P'          ,;           // "X7_TIPO"
		              'N'          ,;           // "X7_SEEK"
		              ''           ,;           // "X7_ALIAS"
		              0            ,;           // "X7_ORDEM"
		              ""           ,;           // "X7_CHAVE"
		              'EMPTY(M->NSZ_SIGLA1)',;  // "X7_CONDIC"
		              'S'} )                    // "X7_PROPRI"

		aAdd( aSX7, { 'NSZ_SIGLA2' ,;           // "X7_CAMPO"
					  '004'        ,;           // "X7_SEQUENC"
		              ''           ,;           // "X7_REGRA"
		              'NSZ_CPART2' ,;           // "X7_CDOMIN"
		              'P'          ,;           // "X7_TIPO"
		              'N'          ,;           // "X7_SEEK"
		              ''           ,;           // "X7_ALIAS"
		              0            ,;           // "X7_ORDEM"
		              ""           ,;           // "X7_CHAVE"
		              'EMPTY(M->NSZ_SIGLA2)',;  // "X7_CONDIC"
		              'S'} )                    // "X7_PROPRI"

		aAdd( aSX7, { 'NSZ_SIGLA3' ,;           // "X7_CAMPO"
					  '004'        ,;           // "X7_SEQUENC"
		              ''           ,;           // "X7_REGRA"
		              'NSZ_CPART3' ,;           // "X7_CDOMIN"
		              'P'          ,;           // "X7_TIPO"
		              'N'          ,;           // "X7_SEEK"
		              ''           ,;           // "X7_ALIAS"
		              0            ,;           // "X7_ORDEM"
		              ""           ,;           // "X7_CHAVE"
		              'EMPTY(M->NSZ_SIGLA3)' ,; // "X7_CONDIC"
		              'S'} )                    // "X7_PROPRI"
			
	EndIf
Return Nil


