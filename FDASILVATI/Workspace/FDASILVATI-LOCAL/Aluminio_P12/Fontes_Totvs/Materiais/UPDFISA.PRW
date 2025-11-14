#INCLUDE "UPDFIS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#DEFINE X3_USADO_EMUSO          "€€€€€€€€€€€€€€ "   //TORNA USADO POR TODOS OS MODULOS
#DEFINE X3_RESER                "þÀ"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS

/*
³Fun‡…o    ³FISAtuSX1 ³ Autor ³Gustavo G. Rueda       ³ Data ³03/08/2011³
³Descri‡„o ³Funcao de atualizacao do dicionario de perguntas (SX1)      ³
*/
Function FISAtuSX1(oProcess, aResumo, lWizard, cLogName)
Local aSX1   	:= {}
Local aEstrut	:= {}
Local aPHelpPor	:= {}
Local aPHelpEng	:= {}
Local aPHelpSpa	:= {}
Local nI      	:= 0
Local nJ      	:= 0
Local nX		:= 0
Local nTamSx1Grp:= Len(SX1->X1_GRUPO)
Local nTamFilial:= FWSizeFilial()

DEFAULT lWizard	:= .F.                                         
IF !lWizard
	oProcess:IncRegua2( 'Atualizando Grupo de Perguntas (SX1)' )
EndIF

aEstrut:= {	"X1_GRUPO",		"X1_ORDEM",		"X1_PERGUNT",	"X1_PERSPA",	"X1_PERENG",	"X1_VARIAVL",	"X1_TIPO",		"X1_TAMANHO",;
"X1_DECIMAL",	"X1_PRESEL",	"X1_GSC",		"X1_VALID",		"X1_VAR01",		"X1_DEF01",		"X1_DEFSPA1",	"X1_DEFENG1",;
"X1_CNT01",		"X1_VAR02"  ,	"X1_DEF02",		"X1_DEFSPA2",	"X1_DEFENG2",	"X1_CNT02",		"X1_VAR03",		"X1_DEF03",;
"X1_DEFSPA3",	"X1_DEFENG3",	"X1_CNT03",		"X1_VAR04",		"X1_DEF04",		"X1_DEFSPA4",	"X1_DEFENG4",	"X1_CNT04",;
"X1_VAR05" ,	"X1_DEF05"  ,	"X1_DEFSPA5",	"X1_DEFENG5",	"X1_CNT05",		"X1_F3",		"X1_GRPSXG",	"X1_PYME",;
"X1_PICTURE"}

dbSelectArea("SX1")
dbSetOrder(1)

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Inicio das Alteracoes de SX1.")

aPHelpPor := {"Destaca IPI na nota (S/N).",;
			  "OBS: Preencher com (S)",;
			  "somente para nota fiscal",;
			  "de Devolução."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PF4_DESTACA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor,"Informe o nome do arquivo com a apuração do ")
Aadd(aPHelpPor,"ISS do período anterior relativo a apuração atual.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA95406.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe a data do pagamento do ISS nos ")
Aadd(aPHelpPor	,"documentos de entrada.")
Aadd(aPHelpPor	,"Se a data não for informada, o sistema ")
Aadd(aPHelpPor	,"vai utilizar a data de Vencimento ou a ")
Aadd(aPHelpPor	,"de Pagamento se o Titulo estiver pago.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.DSRECI02.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o regime Tributario:")
Aadd(aPHelpPor	,"ME - Micro Empresa")
Aadd(aPHelpPor	,"EPP - Empresa de Pequeno Porte")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA92401.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o Tipo Receita:")
Aadd(aPHelpPor	,"1 - Comércio")
Aadd(aPHelpPor	,"2 - Indústria")
Aadd(aPHelpPor	,"3 - Serviços")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA92412.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe a Data Inicial ")
Aadd(aPHelpPor	,"para a geração do relatório.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA94001.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe a Data Final ")
Aadd(aPHelpPor	,"para a geração do relatório.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA94002.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Escolha a opção que será a finalidade ")
Aadd(aPHelpPor	,"da geração do arquivo magnético.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA94005.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe a sigla da UF.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA94006.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Escolha a opção:")
Aadd(aPHelpPor	,"(Somente a UF) Caso queira listar ")
Aadd(aPHelpPor	,"somente a UF acima.")
Aadd(aPHelpPor	,"(Exceto a UF) Caso queira excluir ")
Aadd(aPHelpPor	,"a UF acima informada.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA94007.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o número do livro ")
Aadd(aPHelpPor	,"a ser impresso.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA94008.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe a descrição ")
Aadd(aPHelpPor	,"do equipamento.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA94009.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Para gerar o registro tipo 74 ")
Aadd(aPHelpPor	,"de Inventario selecione a opção:")
Aadd(aPHelpPor	,"(Sim)")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA94010.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Escolha a movimentação ")
Aadd(aPHelpPor	,"de Notas Fiscais que ")
Aadd(aPHelpPor	,"será considerada na ")
Aadd(aPHelpPor	,"geração do arquivo.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA94011.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o Regime Tributario:")
Aadd(aPHelpPor  ,"- ME  - Micro Empresa.")
Aadd(aPHelpPor  ,"- EPP - Empresa de Pequeno Porte.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA92401.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe a filial ")
Aadd(aPHelpPor  ,"a ser processada.")
Aadd(aPHelpPor  ,"Para selecionar outras ")
Aadd(aPHelpPor  ,"filiais escolha (SIM).")
Aadd(aPHelpPor  ,"E (NÃO) para processar ")
Aadd(aPHelpPor  ,"a filial Corrente.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR94317.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe a Data Inicial.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR91301.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe a Data Final.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR91302.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Para imprimir subtotal ")
Aadd(aPHelpPor	,"por tipo de operação ")
Aadd(aPHelpPor	,"selecione a opção (Sim).")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR94311.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o crédito presumido.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR94313.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o número da página ")
Aadd(aPHelpPor	,"final a ser considerada ")
Aadd(aPHelpPor	,"no relatório.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR99013.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe a quantidade ")
Aadd(aPHelpPor	,"de páginas que constará ")
Aadd(aPHelpPor	,"no livro.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR99014.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Na obrigação da escrituração ")
Aadd(aPHelpPor  ,"do livro de acordo ")
Aadd(aPHelpPor  ,"com o mapa resumo.")
Aadd(aPHelpPor  ,"Somente tem  validade esta ")
Aadd(aPHelpPor  ,"pergunta, se o parâmetro ")
Aadd(aPHelpPor  ,"MV_LJLVFIS for igual a 2.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR99015.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o número do livro ")
Aadd(aPHelpPor	,"a ser utilizado na apuração.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR91403.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Escolha o tipo de período ")
Aadd(aPHelpPor	,"referente a apuração.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR91404.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o número ")
Aadd(aPHelpPor	,"da Guia de Recolhimento ")
Aadd(aPHelpPor	,"do Imposto Próprio.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR91406.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o número ")
Aadd(aPHelpPor	,"da Guia de Recolhimento ")
Aadd(aPHelpPor	,"do Imposto Retido.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR91409.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Na obrigação da escrituração ")
Aadd(aPHelpPor	,"do livro de acordo ")
Aadd(aPHelpPor	,"com o Mapa Resumo.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR91417.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Selecione o modo de impressão:")
Aadd(aPHelpPor	,"Retrato (Impressão Nota a Nota).")
Aadd(aPHelpPor	,"Paisagem (Aglutina Notas Fiscais).")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR91418.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informações que serão ")
Aadd(aPHelpPor	,"impressas no campo ")
Aadd(aPHelpPor	,"Observações do relatório.")
Aadd(aPHelpPor	,"Caso existam notas canceladas, ")
Aadd(aPHelpPor	,"as mesmas serão impressas ")
Aadd(aPHelpPor	,"primeiramente, seguidas das ")
Aadd(aPHelpPor	,"informações digitadas.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR91419.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informações que serão ")
Aadd(aPHelpPor	,"impressas no campo ")
Aadd(aPHelpPor  ,"Observações do relatório.")
Aadd(aPHelpPor  ,"Caso existam notas canceladas ")
Aadd(aPHelpPor	,"as mesmas serão impressas ")
Aadd(aPHelpPor  ,"primeiramente seguidas das ")
Aadd(aPHelpPor  ,"informações digitadas.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR91421.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o nome do ")
Aadd(aPHelpPor	," arquivo modelo com ")
Aadd(aPHelpPor  ," a extensão.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA98202.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Especifique o diretório em que")
Aadd(aPHelpPor	," se encontra o arquivo modelo (DOT) ")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA98203.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o nome do responsável")
Aadd(aPHelpPor	," pelas informações contidas no")
Aadd(aPHelpPor	," documento a ser gerado.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA98204.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o código inicial do")
Aadd(aPHelpPor	," fornecedor a ser considerado")
Aadd(aPHelpPor	," no filtro do Browser.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA98205.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o código final do")
Aadd(aPHelpPor	," fornecedor a ser considerado")
Aadd(aPHelpPor	," no filtro do Browser.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA98206.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe as observações que forem")
Aadd(aPHelpPor	," necessárias para impressão do")
Aadd(aPHelpPor	," rodapé do livro fiscal.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR94810.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o número de páginas que")
Aadd(aPHelpPor	," deverá ser impresso por livro.")
Aadd(aPHelpPor	," Esta informação será apresentada")
Aadd(aPHelpPor	," nos termos de abertura e")
Aadd(aPHelpPor	," encerramento do livro fiscal.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR94812.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o mês de apuração.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR46101.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Produto final a ser considerado")
Aadd(aPHelpPor	," na filtragem do cadastro ")
Aadd(aPHelpPor	," de produtos (SB1).")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR46104.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Indique o modelo de")
Aadd(aPHelpPor	,"impressão do relatório.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR46105.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Indique o modelo de ")
Aadd(aPHelpPor	,"impressão para a apuração.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTR46106.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Sim, para selecionar as ")
Aadd(aPHelpPor	,"filias desejadas.")
Aadd(aPHelpPor	,"Não, para selecionar ")
Aadd(aPHelpPor	,"apenas a filial atual.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA94F01.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Opção (Sim), Gera um ")
Aadd(aPHelpPor	,"unico arquivo para ")
Aadd(aPHelpPor	,"todas as filiais selecionadas, ")
Aadd(aPHelpPor	,"consolidado na filial corrente.")
Aadd(aPHelpPor	,"Opção (Não), será gerado ")
Aadd(aPHelpPor	,"um arquivo para cada filial.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
PutSX1Help("P.MTA94F03.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

SX1->(DbSetOrder (1))

If (SX1->(dbSeek(PadR("FISR013",Len(SX1->X1_GRUPO))+"01")))
	Do while SX1->X1_GRUPO == (PadR("FISR013",Len(SX1->X1_GRUPO)))
		If SX1->X1_TIPO == "N"
			RecLock("SX1",.F.)
			SX1->X1_TAMANHO := 15
			MsUnLock()
		EndIf
		SX1->(DbSkip())
	Enddo
EndIf

aAltPrgX1 :=	{	{	'WSINAL'	,	'02'	,	'SX1->X1_GRPSXG'	,	'001'		,	nTamSx1Grp	}	,;
					{	'WSINAL' 	, 	'02' 	, 	'SX1->X1_VALID' 	, 	''			,	nTamSx1Grp	} 	,;
					{ 	'WSINAL' 	, 	'03' 	, 	'SX1->X1_GRPSXG' 	, 	'002'		,	nTamSx1Grp	} 	,;
					{ 	'WSINAL' 	, 	'03' 	, 	'SX1->X1_VALID' 	, 	'NaoVazio() .And. ExistCPO("SA1",MV_PAR02+MV_PAR03)'	,	nTamSx1Grp } ,;
					{	'MTA918'	,	'03'	,	'SX1->X1_VALID'		,	'Positivo()',	nTamSx1Grp	}	,;
					{	'MTA951'	,	'11'	,	'SX1->X1_F3'		,	'SM0'		,	nTamSx1Grp	}	,;
					{	'MTA951'	,	'12'	,	'SX1->X1_F3'		,	'SM0'		,	nTamSx1Grp	}	,;
					{	'MTA951'	,	'11'	,	'SX1->X1_GRPSXG'	,	'033'		,	nTamSx1Grp	}	,;
					{	'MTA951'	,	'12'	,	'SX1->X1_GRPSXG'	,	'033'		,	nTamSx1Grp	}	,;
					{	'MTA954'	,	'11'	,	'SX1->X1_F3'		,	'SM0'		,	nTamSx1Grp	}	,;
					{	'MTA954'	,	'12'	,	'SX1->X1_F3'		,	'SM0'		,	nTamSx1Grp	}	,;
					{	'MTA954'	,	'11'	,	'SX1->X1_GRPSXG'	,	'033'		,	nTamSx1Grp	}	,;
					{	'MTA954'	,	'12'	,	'SX1->X1_GRPSXG'	,	'033'		,	nTamSx1Grp	}	,;
					{	'MTA952'	,	'11'	,	'SX1->X1_F3'		,	'SM0'		,	nTamSx1Grp	}	,;
					{	'MTA952'	,	'12'	,	'SX1->X1_F3'		,	'SM0'		,	nTamSx1Grp	}	,;
					{	'MTA952'	,	'11'	,	'SX1->X1_GRPSXG'	,	'033'		,	nTamSx1Grp	}	,;
					{	'MTA952'	,	'12'	,	'SX1->X1_GRPSXG'	,	'033'		,	nTamSx1Grp	}	}

XFisAltSX( 'SX1' , 	aAltPrgX1 )				

aPHelpPor	:=	{}
aPHelpEng 	:=	{}
aPHelpSpa 	:=	{}
Aadd(aPHelpPor	,"Para notas de transferência de saldo     ")
Aadd(aPHelpPor	,"entre filiais, serão consideradas notas  ")
Aadd(aPHelpPor	,"emitidas até o dia 9 do mês subseqüente. ")
Aadd(aPHelpPor	,"1 - Sim;                                 ")
Aadd(aPHelpPor	,"2 - Não.                                 ")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd(aSx1, {"MTA972", "20", "NF Transf. Filiais", "NF Transf. Filiais", "NF Transf. Filiais",;
"mv_chl", "N", 1, 0, 2,"C", "", "mv_par20", "Sim", "Si",  "Yes", "",  "", "Não", "No",;
"No", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTA97220.",aPHelpPor,aPHelpEng,aPHelpSpa)

If !SX1->(dbSeek(PadR("MTA975",Len(SX1->X1_GRUPO))+"26"))  
If SX1->(dbSeek(PadR("MTA975",Len(SX1->X1_GRUPO))+"10"))
	Do while SX1->X1_GRUPO == (PadR("MTA975",Len(SX1->X1_GRUPO)))
		RecLock("SX1",.F.)
		SX1->(dbDelete())
		MsUnLock()
		SX1->(DBSKIP())
	Enddo
	EndIf
EndIf

If (SX1->(DbSeek("MTA94A    "+"22")))
	RecLock("SX1",.F.)
	SX1->(dbDelete())
	MsUnLock()
EndIf
SX1->(DbSetOrder (1))

If (SX1->(DbSeek("CAT15")))
	For nX:= 1 To 6
		RecLock("SX1",.F.)
		SX1->(dbDelete())
		MsUnLock()
		SX1->(DBSKIP())		
	Next nX
Endif

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil para ")
Aadd(aPHelpPor	,"Custo dos Bens e Serviços Vendidos - Tipo R04A.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "19", "Cod. Livro Contabil R04A?", "Cod. Livro Contabil R04A?", "Cod. Livro Contabil R04A?",;
"mv_chp", "C", 3, 0, 0,"G", "", "mv_par19", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97519.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil para ")
Aadd(aPHelpPor	,"Despesas Operacionais - Com Atividade Rural - Tipo R05A.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "20", "Cod. Livro Contabil R05A?", "Cod. Livro Contabil R05A?", "Cod. Livro Contabil R05A?",;
"mv_chq", "C", 3, 0, 0,"G", "", "mv_par20", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97520.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil para ")
Aadd(aPHelpPor	,"Demostração de Resultado - Tipo R06A.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "10", "Cod. Livro Contabil R06A?", "Cod. Livro Contabil R06A?", "Cod. Livro Contabil R06A?",;
"mv_chf", "C", 3, 0, 0,"G", "", "mv_par10", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97510.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd (aSx1, {"ISA003", "01", "NF Entrada?", "NF Entrada?", "NF Entrada?",;
"mv_ch1", "C", 1, 0, 0,"C", "", "mv_par01", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Considera as notas fiscais")
Aadd( aPHelpPor	, "de entrada no reprocessamento")
Aadd( aPHelpPor	, "da apuração?")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00301.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA003", "02", "NF Saída?", "NF Saída?", "NF Saída?",;
"mv_ch2", "C", 1, 0, 0,"C", "", "mv_par02", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Considera as notas fiscais")
Aadd( aPHelpPor	, "de saída no reprocessamento")
Aadd( aPHelpPor	, "da apuração?")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00302.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA003", "03", "Tit.Entrada?", "Tit.Entrada?", "Tit.Entrada?",;
"mv_ch3", "C", 1, 0, 0,"C", "", "mv_par03", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Considera as os títulos")
Aadd( aPHelpPor	, "sem vínculo com documento fiscal")
Aadd( aPHelpPor	, "referente as operações com crédito")
Aadd( aPHelpPor	, "no reprocessamento da apuração?")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00303.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA003", "04", "Tit.Saída?", "Tit.Saída?", "Tit.Saída?",;
"mv_ch4", "C", 1, 0, 0,"C", "", "mv_par04", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Considera as os títulos")
Aadd( aPHelpPor	, "sem vínculo com documento fiscal")
Aadd( aPHelpPor	, "referente as operações com receita")
Aadd( aPHelpPor	, "no reprocessamento da apuração?")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00304.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA003", "05", "Ativo Fixo?", "Ativo Fixo?", "Ativo Fixo?",;
"mv_ch5", "C", 1, 0, 0,"C", "", "mv_par05", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Considera as operações de")
Aadd( aPHelpPor	, "de crédito com Ativo Fixo ")
Aadd( aPHelpPor	, "no reprocessamento da apuração?")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00305.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA003", "06", "Cupom Fisc.?", "Cupom Fisc.?", "Cupom Fisc.?",;
"mv_ch6", "C", 1, 0, 0,"C", "", "mv_par06", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Considera as operações de")
Aadd( aPHelpPor	, "Cupom Fiscal no reprocessamento ")
Aadd( aPHelpPor	, "da apuração?")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00306.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA003", "07", "CPRB?", "CPRB?", "CPRB?",;
"mv_ch7", "C", 1, 0, 0,"C", "", "mv_par07", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Considera as operações de CPRB")
Aadd( aPHelpPor	, "no reprocessamento da apuração?")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00307.",aPHelpPor,aPHelpEng,aPHelpSpa)

If (SX1->(dbSeek(PadR("ISA003",Len(SX1->X1_GRUPO))+"01")))
	Do while SX1->X1_GRUPO == (PadR("ISA003",Len(SX1->X1_GRUPO)))
		If SX1->X1_GSC <> "C"
			RecLock("SX1",.F.)
			SX1->X1_GSC := "C"
			MsUnLock()
		EndIf
		SX1->(DbSkip())
	Enddo
EndIf 

If (SX1->(dbSeek(PadR("ISA002",Len(SX1->X1_GRUPO))+"01")))
	Do while SX1->X1_GRUPO == (PadR("ISA002",Len(SX1->X1_GRUPO)))
		If SX1->X1_GSC <> "C"
			RecLock("SX1",.F.)
			SX1->X1_GSC := "C"
			MsUnLock()
		EndIf
		SX1->(DbSkip())
	Enddo
EndIf 

aAdd (aSx1, {"ISA001", "01", "Data Inicial:", "Data Inicial:", "Data Inicial:",;
"mv_ch1", "D", 8, 0, 0,"G", "", "mv_par01", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe a data Inicial para")
Aadd( aPHelpPor	, "Processamento da apuração da")
Aadd( aPHelpPor	, "EFD Contribuições.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00101.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "02", "Data Final:", "Data Final:", "Data Final:",;
"mv_ch2", "D", 8, 0, 0,"G", "", "mv_par02", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe a data Final para")
Aadd( aPHelpPor	, "Processamento da apuração da")
Aadd( aPHelpPor	, "EFD Contribuições.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00102.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "03", "Livro:", "Livro:", "Livro:",;
"mv_ch3", "C", 1, 0, 0,"G", "", "mv_par03", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Livro Selecionado:")
Aadd( aPHelpPor	, "")
Aadd( aPHelpPor	, "")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00103.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "04", "Seleciona Filial?", "Seleciona Filial?", "Seleciona Filial?",;
"mv_ch4", "N", 1, 0, 0,"C", "", "mv_par04", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Seleciona Filial?")
Aadd( aPHelpPor	, "")
Aadd( aPHelpPor	, "")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00104.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "05", "Tributos:", "Tributos:", "Tributos:",;
"mv_ch5", "N", 1, 0, 0,"C", "", "mv_par05", "1-PIS/COFINS", "1-PIS/COFINS",  "1-PIS/COFINS", "", "", "2-Somente CPRB", "2-Somente CPRB", "2-Somente CPRB",;
"", "", "3-PIS/COF+CPRB ", "3-PIS/COF+CPRB ",  "3-PIS/COF+CPRB ", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe quais tributos")
Aadd( aPHelpPor	, "serão processados: ")
Aadd( aPHelpPor	, "1-Somente PIS e COFINS;")
Aadd( aPHelpPor	, "2-Somente CPRB;")
Aadd( aPHelpPor	, "3-PIS/COFINS e CPRB;")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00105.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "06", "Regime PIS/COFINS:", "Regime PIS/COFINS:", "Regime PIS/COFINS:",;
"mv_ch6", "N", 1, 0, 0,"C", "", "mv_par06", "1-N.Cumul.Comp ", "1-N.Cumul.Comp ",  "1-N.Cumul.Comp ", "", "", "2-Cumumlat.Comp", "2-Cumumlat.Comp", "2-Cumumlat.Comp",;
"", "", "3-Cumulat.Caixa", "3-Cumulat.Caixa",  "3-Cumulat.Caixa", "", "", "4-Cumul/N.Cumul", "4-Cumul/N.Cumul", "4-Cumul/N.Cumul", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o regime abaixo:")
Aadd( aPHelpPor	, "1-Não Cumulativo Competência;")
Aadd( aPHelpPor	, "2-Cumulativo Competência;")
Aadd( aPHelpPor	, "3-Cumulativo Caixa;")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00106.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "07", "PIS Folha de Salário?", "PIS Folha de Salário?", "PIS Folha de Salário?",;
"mv_ch7", "N", 1, 0, 0,"C", "", "mv_par07", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se irá processar")
Aadd( aPHelpPor	, "PIS Folha de salário")
Aadd( aPHelpPor	, "1-Não;")
Aadd( aPHelpPor	, "2-Sim;")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00107.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "08", "Sociedade Cooperativa?", "Sociedade Cooperativa?", "Sociedade Cooperativa?",;
"mv_ch8", "N", 1, 0, 0,"C", "", "mv_par08", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "VQ", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se irá processar")
Aadd( aPHelpPor	, "informações de Sociedade")
Aadd( aPHelpPor	, "Cooperativa.")
Aadd( aPHelpPor	, "1-Não;")
Aadd( aPHelpPor	, "2-Sim;")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00108.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "09", "Instituição Financeira?", "Instituição Financeira?", "Instituição Financeira?",;
"mv_ch9", "N", 1, 0, 0,"C", "", "mv_par09", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se irá processar")
Aadd( aPHelpPor	, "informações de Instituição ")
Aadd( aPHelpPor	, "Financeira (bloco I)")
Aadd( aPHelpPor	, "1-Não;")
Aadd( aPHelpPor	, "2-Sim;")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00109.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "10", "Diferimento?", "Diferimento?", "Diferimento?",;
"mv_chA", "N", 1, 0, 0,"C", "", "mv_parA", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se irá processar ")
Aadd( aPHelpPor	, "informações de diferimento de ")
Aadd( aPHelpPor	, "PIS e COFINS")
Aadd( aPHelpPor	, "1-Não;")
Aadd( aPHelpPor	, "2-Sim;")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00110.",aPHelpPor,aPHelpEng,aPHelpSpa)


aAdd (aSx1, {"ISA001", "11", "Cupom Fiscal?", "Cupom Fiscal?", "Cupom Fiscal?",;
"mv_chB", "N", 1, 0, 0,"C", "", "mv_parB", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se irá processar ")
Aadd( aPHelpPor	, "informações de cupom Fiscal ")
Aadd( aPHelpPor	, "1-Não;")
Aadd( aPHelpPor	, "2-Sim;")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00111.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "12", "Detalhamento Regime Caixa", "Detalhamento Regime Caixa", "Detalhamento Regime Caixa",;
"mv_chC", "N", 1, 0, 0,"C", "", "mv_parC", "1-Cliente", "1-Cliente",  "1-Cliente", "", "", "2-Título", "2-Título", "2-Título",;
"", "", "3-N.Fiscal", "3-N.Fiscal", "3-N.Fiscal", "", "", "4-Item Vendido", "4-Item Vendido", "4-Item Vendido", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o indicador de agrupamento ")
Aadd( aPHelpPor	, "para o detalhamento das receitas")
Aadd( aPHelpPor	, "processadas no regime de Caixa:")
Aadd( aPHelpPor	, "1-Cliente:Irá agrupar por CNPJ")
Aadd( aPHelpPor	, "do cliente da operação;")
Aadd( aPHelpPor	, "2-Título:Irá agrupar por número")
Aadd( aPHelpPor	, "do título/duplicata;")
Aadd( aPHelpPor	, "3-N.Fiscal:Irá agrupar por número")
Aadd( aPHelpPor	, "da Nota Fiscal;")
Aadd( aPHelpPor	, "4-Item Vendido:Irá agrupar por código")
Aadd( aPHelpPor	, "de produto ou serviço.")

aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00112.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "13", "Gera Título?", "Gera Título?", "Gera Título?",;
"mv_chD", "N", 1, 0, 0,"C", "", "mv_parD", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se irá gerar")
Aadd( aPHelpPor	, "títulos no contas a pagar  ")
Aadd( aPHelpPor	, "referente o recolhimento dos")
Aadd( aPHelpPor	, "tributos processados.       ")
Aadd( aPHelpPor	, "1-Não;")
Aadd( aPHelpPor	, "2-Sim;")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00113.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "14", "Contabiliza?", "Contabiliza?", "Contabiliza?",;
"mv_chE", "N", 1, 0, 0,"C", "", "mv_parE", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se irá realizar")
Aadd( aPHelpPor	, "contabilização.")
Aadd( aPHelpPor	, "1-Não;")
Aadd( aPHelpPor	, "2-Sim;")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00114.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "15", "Opção Gravação", "Opção Gravação", "Opção Gravação",;
"mv_chF", "N", 1, 0, 0,"C", "", "mv_parF", "1-Agrupada", "1-Agrupada",  "1-Agrupada", "", "", "2-Individualizada", "2-Individualizada", "2-Individualizada",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe a maneira que a")
Aadd( aPHelpPor	, "apuração será gravada quando")
Aadd( aPHelpPor	, "selecionada mais de uma filial")
Aadd( aPHelpPor	, "no processamento.")
Aadd( aPHelpPor	, "1-Irá gravar as informações da matriz e")
Aadd( aPHelpPor	, "filiais de forma consolidada somente na Matriz;")
Aadd( aPHelpPor	, "2-Irá gravar apuração individualizada;")
Aadd( aPHelpPor	, "em cada filial.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00115.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "16", "Cód. Receita Serviço", "Cód. Receita Serviço", "Cód. Receita Serviço",;
"mv_chG", "C", 6, 0, 0,"G", "", "mv_par16", "", "", "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Para geração do bloco P,")
Aadd( aPHelpPor	, "Informe o código da Receita para")
Aadd( aPHelpPor	, "prestação de Serviço")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00116.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "17", "Cód. Receita Demais Operações", "Cód. Receita Demais Operações", "Cód. Receita Demais Operações",;
"mv_chH", "C", 6, 0, 0,"G", "", "mv_par17", "", "", "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Para geração do bloco P,")
Aadd( aPHelpPor	, "Informe o código da Receita para")
Aadd( aPHelpPor	, "demais operações.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00117.",aPHelpPor,aPHelpEng,aPHelpSpa)


aAdd (aSx1, {"ISA001", "18", "Indicador Natureza PJ", "Indicador Natureza PJ", "Indicador Natureza PJ",;
"mv_chI", "C", 2, 0, 0,"G", 'Vazio() .Or. ExistCpo("SX5","VB"+MV_PAR18)', "mv_par18", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "VB", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe qual o indicador da")
Aadd( aPHelpPor	, "natureza da Pessoa jurídica.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00118.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "19", "Processa Retenções - Saídas ?", "Processa Retenções - Saídas ?", "Processa Retenções - Saídas ?",;
"mv_chJ", "N", 1, 0, 1, "C", "", "mv_par19", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Indica se devem ser processadas as ")
Aadd( aPHelpPor	, "retenções das NF's de saída (F600).")
Aadd( aPHelpPor	, "1-Sim;")
Aadd( aPHelpPor	, "2-Não;")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00119.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "20", "Indicador Regime Cumulativo", "Indicador Regime Cumulativo", "Indicador Regime Cumulativo",;
"mv_chk", "N", 1, 0, 1, "C", "", "mv_par20", "1-Consolidado", "1-Consolidado",  "1-Consolidado", "", "", "2-Detalhado", "2-Detalhado", "2-Detalhado",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Indica se será consolidado")
Aadd( aPHelpPor	, " ou detalhado, leva valores ")
Aadd( aPHelpPor	, "diferentes para os registro")
Aadd( aPHelpPor	, "de apuração")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00120.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA001", "21", "Alterar Titulo Gerado ?", "Alterar Titulo Gerado ?", "Alterar Titulo Gerado ?",;
"mv_chl", "N", 1, 0, 1, "C", "", "mv_par21", "1-Não", "1-Não",  "1-Não", "", "", "2-Sim", "2-Sim", "2-Sim",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Indica se irá apresentar")
Aadd( aPHelpPor	, " o titulo para alteração")
Aadd( aPHelpPor	, "ao gravar as informações")
Aadd( aPHelpPor	, "na base")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00121.",aPHelpPor,aPHelpEng,aPHelpSpa)


If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"01"))  .and. SX1->X1_GSC <> 'G'
	RecLock("SX1",.F.)	
	SX1->X1_GSC	:= 'G'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"02"))  .and. SX1->X1_GSC <> 'G'
	RecLock("SX1",.F.)	
	SX1->X1_GSC	:= 'G'
	MsUnLock()
EndIf


If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"03"))  .and. SX1->X1_GSC <> 'G'
	RecLock("SX1",.F.)	
	SX1->X1_GSC	:= 'G'
	MsUnLock()
EndIf


If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"04"))  .and. ( SX1->X1_TIPO <> 'N' .OR. Alltrim(SX1->X1_DEF01) <> '1-Sim' .OR. Alltrim(SX1->X1_DEF02) <> '2-Nao')
	RecLock("SX1",.F.)	
	SX1->X1_DEF01	:= '1-Sim'
	SX1->X1_DEF02	:= '2-Nao'
	SX1->X1_TIPO	:= 'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"05"))  .and. SX1->X1_TIPO <> 'N'
	RecLock("SX1",.F.)	
	SX1->X1_TIPO	:= 'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"06"))  .and. SX1->X1_TIPO <> 'N'
	RecLock("SX1",.F.)	
	SX1->X1_TIPO	:= 'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"07"))  .and. SX1->X1_TIPO <> 'N'
	RecLock("SX1",.F.)	
	SX1->X1_TIPO	:= 'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"08"))  .and. SX1->X1_TIPO <> 'N'
	RecLock("SX1",.F.)	
	SX1->X1_TIPO	:= 'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"09"))  .and. SX1->X1_TIPO <> 'N'
	RecLock("SX1",.F.)	
	SX1->X1_TIPO	:= 'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"10"))  .and. (SX1->X1_VARIAVL	<> 'mv_parA' .or. SX1->X1_TIPO <> 'N')
	RecLock("SX1",.F.)	
	SX1->X1_VARIAVL	:= 'mv_chA'
	SX1->X1_TIPO	:= 'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"11"))  .and. (SX1->X1_VARIAVL	<> 'mv_chB' .or.  SX1->X1_TIPO <> 'N')
	RecLock("SX1",.F.)	
	SX1->X1_VARIAVL	:= 'mv_chB'	
	SX1->X1_TIPO	:= 'N'	
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"12"))  .and. (SX1->X1_VARIAVL	<> 'mv_chC' .or.  SX1->X1_TIPO <> 'N')
	RecLock("SX1",.F.)	
	SX1->X1_VARIAVL	:= 'mv_chC'	
	SX1->X1_TIPO	:= 'N'	
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"13"))  .and. (SX1->X1_VARIAVL	<> 'mv_chD' .or.  SX1->X1_TIPO <> 'N')
	RecLock("SX1",.F.)	
	SX1->X1_VARIAVL	:= 'mv_chD'	
	SX1->X1_TIPO	:= 'N'	
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"14"))  .and. (SX1->X1_VARIAVL	<> 'mv_chE' .or.  SX1->X1_TIPO <> 'N')
	RecLock("SX1",.F.)	
	SX1->X1_VARIAVL	:= 'mv_chE'	
	SX1->X1_TIPO	:= 'N'	
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"15"))  .and. (SX1->X1_VARIAVL	<> 'mv_chF' .or.  SX1->X1_TIPO <> 'N')
	RecLock("SX1",.F.)	
	SX1->X1_VARIAVL	:= 'mv_chF'	
	SX1->X1_TIPO	:= 'N'	
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"16"))  .and.( SX1->X1_VARIAVL	<> 'mv_chG' .or. SX1->X1_GSC <> 'G')
	RecLock("SX1",.F.)	
	SX1->X1_VARIAVL	:= 'mv_chG'	
	SX1->X1_GSC	:= 'G'	
	MsUnLock()
EndIf
If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"17"))  .and. (SX1->X1_VARIAVL	<> 'mv_chH' .or. SX1->X1_GSC <> 'G')
	RecLock("SX1",.F.)	
	SX1->X1_VARIAVL	:= 'mv_chH'	
	SX1->X1_GSC	:= 'G'	
	MsUnLock()
EndIf
If SX1->(dbSeek(PadR("ISA001",Len(SX1->X1_GRUPO))+"18"))  .and.( SX1->X1_VARIAVL	<> 'mv_chI' .OR. Alltrim(SX1->X1_PERGUNT) <> 'Indicador Natureza PJ"' .or. SX1->X1_GSC <> 'G') 
	RecLock("SX1",.F.)	
	SX1->X1_VARIAVL	:= 'mv_chI'	
	SX1->X1_PERGUNT	:= "Indicador Natureza PJ"
	SX1->X1_GSC	:= 'G'
	MsUnLock()
EndIf
//perguntas da consolidação filial->matriz
aAdd (aSx1, {"ISA002", "01", "Data Inicial:", "Data Inicial:", "Data Inicial:",;
"mv_ch1", "D", 8, 0, 0,"C", "", "mv_par01", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe a data Inicial ")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00201.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"ISA002", "02", "Data Final:", "Data Final:", "Data Final:",;
"mv_ch2", "D", 8, 0, 0,"C", "", "mv_par02", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe a data Final")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.ISA00202.",aPHelpPor,aPHelpEng,aPHelpSpa)

//Pergunta do relatório da efd contribuições

aAdd (aSx1, {"FSR101", "01", "Notas Fiscais", "Notas Fiscais", "Notas Fiscais",;
"mv_ch1", "N", 1, 0, 2,"C", "", "mv_par01", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se deseja imprimir")
Aadd( aPHelpPor	, "o detalhamento das notas fiscais")
Aadd( aPHelpPor	, "consideradas no processamento da")
Aadd( aPHelpPor	, "EFD Contribuições")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSR10101.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSR101", "02", "Títulos", "Títulos", "Títulos",;
"mv_ch2", "N", 1, 0, 2,"C", "", "mv_par02", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se deseja imprimir")
Aadd( aPHelpPor	, "o detalhamento das Título e")
Aadd( aPHelpPor	, "e movimentações de Demais Documentos")
Aadd( aPHelpPor	, "consideradas no processamento da")
Aadd( aPHelpPor	, "EFD Contribuições")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSR10102.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSR101", "03", "Ativos", "Ativos", "Ativos",;
"mv_ch3", "N", 1, 0, 2,"C", "", "mv_par03", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se deseja imprimir")
Aadd( aPHelpPor	, "o detalhamento dos créditos")
Aadd( aPHelpPor	, "de Ativo Fixo considerados no")
Aadd( aPHelpPor	, "processamento da EFD Contribuições")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSR10103.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSR101", "04", "Retenções", "Retenções", "Retenções",;
"mv_ch4", "N", 1, 0, 2,"C", "", "mv_par04", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se deseja imprimir")
Aadd( aPHelpPor	, "o detalhamento dos títulos")
Aadd( aPHelpPor	, "que tiveram retenções na fonte")
Aadd( aPHelpPor	, "considerados no processamento da")
Aadd( aPHelpPor	, "EFD Contribuições")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSR10104.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSR101", "05", "Diferimento", "Diferimento", "Diferimento",;
"mv_ch5", "N", 1, 0, 2,"C", "", "mv_par05", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se deseja imprimir")
Aadd( aPHelpPor	, "o detalhamento das ")
Aadd( aPHelpPor	, "movimentações com diferimento de")
Aadd( aPHelpPor	, "PIS e COFINS")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSR10105.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSR101", "06", "CPRB", "CPRB", "CPRB",;
"mv_ch6", "N", 1, 0, 2,"C", "", "mv_par06", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se deseja imprimir")
Aadd( aPHelpPor	, "o detalhamento das movimentações")
Aadd( aPHelpPor	, "da CPRB consideradas no processamento")
Aadd( aPHelpPor	, "da EFD Contribuições")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSR10106.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSR101", "07", "Movto. Reducao Base de Calculo", "Movto. Reducao Base de Calculo", "Movto. Reducao Base de Calculo",;
"mv_ch7", "N", 1, 0, 2,"C", "", "mv_par07", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se deseja imprimir")
Aadd( aPHelpPor	, "as movimentações que reduziram")
Aadd( aPHelpPor	, "base de cálculo no período")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSR10107.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSR101", "08", "Movimentacao Bloco I          ", "Movimentacao Bloco I          ", "Movimentacao Bloco I          ",;
"mv_ch8", "N", 1, 0, 2,"C", "", "mv_par08", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se deseja imprimir")
Aadd( aPHelpPor	, "o detalhamento das movimentações")
Aadd( aPHelpPor	, "do bloco I - Instituição Financeira")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSR10108.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSR101", "09", "Detalhamento Regra Cod.Receita", "Detalhamento Regra Cod.Receita", "Detalhamento Regra Cod.Receita",;
"mv_ch9", "N", 1, 0, 2,"C", "", "mv_par09", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se deseja imprimir")
Aadd( aPHelpPor	, "o detalhamento de valores ")
Aadd( aPHelpPor	, "Referente as regras do Código")
Aadd( aPHelpPor	, "de Receita")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSR10109.",aPHelpPor,aPHelpEng,aPHelpSpa)

//perguntas listagem difal

aAdd (aSx1, {"FSR087", "01", "Data Inicial:", "Data Inicial:", "Data Inicial:",;
"mv_ch1", "D", 8, 0, 0,"G", "", "mv_par01", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe a data Inicial para")
Aadd( aPHelpPor	, "listagem das notas fiscais")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSR08701.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSR087", "02", "Data Final:", "Data Final:", "Data Final:",;
"mv_ch2", "D", 8, 0, 0,"G", "", "mv_par02", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe a data Final para")
Aadd( aPHelpPor	, "listagem das notas fiscais")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSR08702.",aPHelpPor,aPHelpEng,aPHelpSpa)


aAdd (aSx1, {"FSR087", "03", "Tipo de Listagem", "Tipo de Listagem", "Tipo de Listagem",;
"mv_ch3", "N", 1, 0, 0,"C", "", "mv_par03", "1-Todas UF", "1-Todas UF",  "1-Todas UF", "", "", "2-UF com IE", "2-UF com IE", "2-UF com IE",;
"", "", "3-UF sem IE", "3-UF sem IE",  "3-UF sem IE", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Selecione o Tipo de listagem")
Aadd( aPHelpPor	, "de documento fiscal. 1= Documentos")
Aadd( aPHelpPor	, "com difal para todas UF;")
Aadd( aPHelpPor	, "2=Documentos com difal para UF onde")
Aadd( aPHelpPor	, "possui IE;   ")
Aadd( aPHelpPor	, "3=Documentos com difal para UF onde")
Aadd( aPHelpPor	, "não possui IE.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSR08703.",aPHelpPor,aPHelpEng,aPHelpSpa)

//perguntas da rotina de geração do arquivo texto EFD Contribuições:

aAdd (aSx1, {"FSA008", "01", "Data Inicial:", "Data Inicial:", "Data Inicial:",;
"mv_ch1", "D", 8, 0, 0,"G", "", "mv_par01", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe a data Inicial para")
Aadd( aPHelpPor	, "geração do arquivo texto da")
Aadd( aPHelpPor	, "EFD Contribuições.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00801.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "02", "Data Final:", "Data Final:", "Data Final:",;
"mv_ch2", "D", 8, 0, 0,"G", "", "mv_par02", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe a data Final para")
Aadd( aPHelpPor	, "geração do arquivo texto da")
Aadd( aPHelpPor	, "EFD Contribuições.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00802.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "03", "Livro:", "Livro:", "Livro:",;
"mv_ch3", "C", 1, 0, 0,"G", "", "mv_par03", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Livro Selecionado:")
Aadd( aPHelpPor	, "")
Aadd( aPHelpPor	, "")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00803.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "04", "Seleciona Filial?", "Seleciona Filial?", "Seleciona Filial?",;
"mv_ch4", "N", 1, 0, 0,"C", "", "mv_par04", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Seleciona Filial?")
Aadd( aPHelpPor	, "")
Aadd( aPHelpPor	, "")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00804.",aPHelpPor,aPHelpEng,aPHelpSpa)


aAdd (aSx1, {"FSA008", "05", "Diretório", "Diretório", "Diretório",;
"mv_ch5", "C", 50, 0, 0,"G", "", "mv_par05", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe aqui o caminho do diretótio")
Aadd( aPHelpPor	, "onde o arquivo será gerado.")
Aadd( aPHelpPor	, "")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00805.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "06", "Arquivo", "Arquivo", "Arquivo",;
"mv_ch6", "C", 50, 0, 0,"G", "", "mv_par06", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe aqui o nome do arquivo ")
Aadd( aPHelpPor	, "texto a ser gerado.")
Aadd( aPHelpPor	, "")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00806.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "07", "Agrupa por CNPJ?", "Agrupa por CNPJ?", "Agrupa por CNPJ?",;
"mv_ch7", "N", 1, 0, 0,"C", "", "mv_par07", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se as informações")
Aadd( aPHelpPor	, "deverão ser agrupadas por CNPJ.")
Aadd( aPHelpPor	, "")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00807.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "08", "Regime PIS/COFINS", "Regime PIS/COFINS", "Regime PIS/COFINS",;
"mv_ch8", "N", 1, 0, 0,"C", "", "mv_par08", "1-N. Cumulativo", "1-N. Cumulativo",  "1-N. Cumulativo", "", "", "2-Cumulativo", "2-Cumulativo", "2-Cumulativo",;
"", "", "3-Cumul/N.Cumul", "3-Cumul/N.Cumul",  "3-Cumul/N.Cumul", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o regime abaixo:")
Aadd( aPHelpPor	, "1-Exclusivamente Não Cumulativo;")
Aadd( aPHelpPor	, "2-Exclusivamente Cumulativo;")
Aadd( aPHelpPor	, "3-Cumulativo e Não Cumulativo.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00808.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "09", "Tipo Escrituração", "Tipo Escrituração", "Tipo Escrituração",;
"mv_ch9", "N", 1, 0, 0,"C", "", "mv_par09", "0-Original", "0-Original",  "0-Original", "", "", "1-Retificadora", "1-Retificadora", "1-Retificadora",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se a escrituração é")
Aadd( aPHelpPor	, "original ou retificadora.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00809.",aPHelpPor,aPHelpEng,aPHelpSpa)


If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"10")) .and. EMPTY(SX1->X1_F3	)
	RecLock("SX1",.F.)
	
	SX1->X1_DEF01	:=	""
	SX1->X1_DEFSPA1	:=	""
	SX1->X1_DEFENG1	:=	""
	
	SX1->X1_DEF02	:=	""
	SX1->X1_DEFSPA2	:=	""
	SX1->X1_DEFENG2	:=	""
	
	SX1->X1_DEF03	:=	""
	SX1->X1_DEFSPA3	:=	""
	SX1->X1_DEFENG3	:=	""
	
	SX1->X1_DEF04	:=	""
	SX1->X1_DEFSPA4	:=	""
	SX1->X1_DEFENG4	:=	""	

	SX1->X1_DEF05	:=	""
	SX1->X1_DEFSPA5	:=	""
	SX1->X1_DEFENG5	:=	""
	
	SX1->X1_F3	:=	"VV"			
	SX1->X1_VALID:=	'Vazio() .Or. ExistCpo("SX5","VV"+MV_PAR10)                  '	
	
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"01")) .and. SX1->X1_GSC <> 'G'
	RecLock("SX1",.F.)
	SX1->X1_GSC	:=	'G'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"02")) .and. SX1->X1_GSC <> 'G'
	RecLock("SX1",.F.)
	SX1->X1_GSC	:=	'G'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"03")) .and. SX1->X1_GSC <> 'G'
	RecLock("SX1",.F.)
	SX1->X1_GSC	:=	'G'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"04")) .and. SX1->X1_TIPO <> 'N'
	RecLock("SX1",.F.)
	SX1->X1_TIPO	:=	'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"05")) .and. SX1->X1_GSC <> 'G'
	RecLock("SX1",.F.)
	SX1->X1_GSC	:=	'G'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"06")) .and. SX1->X1_GSC <> 'G'
	RecLock("SX1",.F.)
	SX1->X1_GSC	:=	'G'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"07")) .and. SX1->X1_TIPO <> 'N'
	RecLock("SX1",.F.)
	SX1->X1_TIPO	:=	'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"08")) .and. SX1->X1_TIPO <> 'N'
	RecLock("SX1",.F.)
	SX1->X1_TIPO	:=	'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"09")) .and. SX1->X1_TIPO <> 'N'
	RecLock("SX1",.F.)
	SX1->X1_TIPO	:=	'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"10")) .and. SX1->X1_GSC <> 'G'
	RecLock("SX1",.F.)
	SX1->X1_GSC	:=	'G'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"11")) .and. SX1->X1_GSC <> 'G'
	RecLock("SX1",.F.)
	SX1->X1_GSC	:=	'G'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"12")) .and. SX1->X1_GSC <> 'G'
	RecLock("SX1",.F.)
	SX1->X1_GSC	:=	'G'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"13")) .and. SX1->X1_GSC <> 'G'
	RecLock("SX1",.F.)
	SX1->X1_GSC	:=	'G'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"14")) .and. SX1->X1_GSC <> 'G'
	RecLock("SX1",.F.)
	SX1->X1_GSC	:=	'G'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"15")) .and. SX1->X1_TIPO <> 'N'
	RecLock("SX1",.F.)
	SX1->X1_TIPO	:=	'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"16")) .and. SX1->X1_TIPO <> 'N'
	RecLock("SX1",.F.)
	SX1->X1_TIPO	:=	'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"17")) .and. SX1->X1_GSC <> 'G'
	RecLock("SX1",.F.)
	SX1->X1_GSC	:=	'G'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"18")) .and. SX1->X1_TIPO <> 'N'
	RecLock("SX1",.F.)
	SX1->X1_TIPO	:=	'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"19")) .and. SX1->X1_TIPO <> 'N'
	RecLock("SX1",.F.)
	SX1->X1_TIPO	:=	'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"20")) .and. SX1->X1_TIPO <> 'N'
	RecLock("SX1",.F.)
	SX1->X1_TIPO	:=	'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"21")) .and. SX1->X1_TIPO <> 'N'
	RecLock("SX1",.F.)
	SX1->X1_TIPO	:=	'N'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"23"))
	RecLock("SX1",.F.)
	SX1->X1_ORDEM	:=	'21'
	SX1->X1_VARIAVL	:=	'mv_chO'
	MsUnLock()
EndIf

aAdd (aSx1, {"FSA008", "10", "Indicador Situação Especial", "Indicador Situação Especial", "Indicador Situação Especial",;
"mv_chA", "C", 1, 0, 0,"G", 'Vazio() .Or. ExistCpo("SX5","VV"+MV_PAR10)', "mv_par10", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "VV", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o indicador de situação")
Aadd( aPHelpPor	, "especial da escrituração:")
Aadd( aPHelpPor	, "0-Abertura;")
Aadd( aPHelpPor	, "1-Cisão;")
Aadd( aPHelpPor	, "2-Fusão;")
Aadd( aPHelpPor	, "3-Incorporação;")
Aadd( aPHelpPor	, "4-Encerramento")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00810.",aPHelpPor,aPHelpEng,aPHelpSpa)

If SX1->(dbSeek(PadR("FSA008",Len(SX1->X1_GRUPO))+"11")) .AND.  Alltrim(SX1->X1_PERGUNT) <> 'Indicador Natureza PJ"'
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT	:= "Indicador Natureza PJ"
	MsUnLock()
EndIf

aAdd (aSx1, {"FSA008", "11", "Indicador Natureza PJ", "Indicador Natureza PJ", "Indicador Natureza PJ",;
"mv_chB", "C", 2, 0, 0,"G", 'Vazio() .Or. ExistCpo("SX5","VB"+MV_PAR11)', "mv_par11", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "VB", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe qual o indicador da")
Aadd( aPHelpPor	, "natureza da Pessoa jurídica.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00811.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "12", "Atividade Preponderante", "Atividade Preponderante", "Atividade Preponderante",;
"mv_chC", "C", 1, 0, 0,"G", 'Vazio() .Or. ExistCpo("SX5","VL"+MV_PAR12)', "mv_par12", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "VL", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o indicador da atividade")
Aadd( aPHelpPor	, "preponderante exercida pela ")
Aadd( aPHelpPor	, "Pessoa Jurídica.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00812.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "13", "Número do Recibo", "Número do Recibo", "Número do Recibo",;
"mv_chD", "C", 41, 0, 0,"G", "", "mv_par13", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o número do recibo")
Aadd( aPHelpPor	, "da escrituração anterior a  ")
Aadd( aPHelpPor	, "ser retificada. Somente preencher")
Aadd( aPHelpPor	, "esta informação caso necessário ")
Aadd( aPHelpPor	, "retificar alguma escrituração. ")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00813.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "14", "Sociedade Cooperativa", "Sociedade Cooperativa", "Sociedade Cooperativa",;
"mv_chE", "C", 02, 0, 0,"G", 'Vazio() .Or. ExistCpo("SX5","VQ"+MV_PAR14)', "mv_par14", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "VQ", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Indique qual é o indicador")
Aadd( aPHelpPor	, "do tipo de Sociedade Cooperativa. ")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00814.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "15", "Tipo Contribuição", "Tipo Contribuição", "Tipo Contribuição",;
"mv_chF", "N", 1, 0, 0,"C", "", "mv_par15", "1-Alq. Básica", "1-Alq. Básica",  "1-Alq. Básica", "", "", "2-Alq. Espec.", "2-Alq. Espec.", "2-Alq. Espec.",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Indique qual é o tipo da ")
Aadd( aPHelpPor	, "contribuição apurada.")
Aadd( aPHelpPor	, "Se é alíquota básica ou específica.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00815.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "16", "Indicador Regime Cumulativo", "Indicador Regime Cumulativo", "Indicador Regime Cumulativo",;
"mv_chG", "N", 1, 0, 0,"C", "", "mv_par16", "1-Caixa", "1-Caixa",  "1-Caixa", "", "", "2-Consolidado", "2-Consolidado", "2-Consolidado",;
"", "", "9-Detalhado", "9-Detalhado",  "9-Detalhado", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Caso o regime de tributação")
Aadd( aPHelpPor	, "for igual Exclusivamente.")
Aadd( aPHelpPor	, "Cumulativo, informe aqui indicador")
Aadd( aPHelpPor	, "com detalhamento deste regime.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00816.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "17", "Indicador Bloco I", "Indicador Bloco I", "Indicador Bloco I",;
"mv_chH", "C", 2, 0, 0,"G", 'Vazio() .Or. ExistCpo("SX5","VN"+MV_PAR17) ', "mv_par17", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "VN", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Preencher esta indicador caso")
Aadd( aPHelpPor	, "necessário geração do bloco I.")
Aadd( aPHelpPor	, "Informe o Indicador de Atividade")
Aadd( aPHelpPor	, "da Pessoa Jurídica.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00817.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "18", "Indicador NFe/Cupom", "Indicador NFe/Cupom", "Indicador NFe/Cupom",;
"mv_chI", "N", 1, 0, 0,"C", "", "mv_par18", "1-Consolidado", "1-Consolidado",  "1-Consolidado", "", "", "2-Individ.", "2-Individ.", "2-Individ.",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Para geração das informações")
Aadd( aPHelpPor	, "de nota fiscal eletrônica e cupom")
Aadd( aPHelpPor	, "fiscal, indique aqui se deverão ser")
Aadd( aPHelpPor	, "geradas de forma agrupada ou ")
Aadd( aPHelpPor	, "individualizada.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00818.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "19", "Gera Cupom Fiscal?", "Gera Cupom Fiscal?", "Gera Cupom Fiscal?",;
"mv_chJ", "N", 1, 0, 0,"C", "", "mv_par19", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se as operações de cupom")
Aadd( aPHelpPor	, "fiscal deverão ser consideradas")
Aadd( aPHelpPor	, "na geração do arquivo.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00819.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "20", "Gera Bloco P?", "Gera Bloco P?", "Gera Bloco P?",;
"mv_chL", "N", 1, 0, 0,"C", "", "mv_par20", "1-Sim", "1-Sim", "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "3-Somente", "3-Somente",  "3-Somente", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe aqui se deverá gerar")
Aadd( aPHelpPor	, "gerar bloco P.")
Aadd( aPHelpPor	, "1-Sim.")
Aadd( aPHelpPor	, "2-Não.")
Aadd( aPHelpPor	, "3-Somente bloco P.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00820.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "21", "Incidência Tributária (0145)", "Incidência Tributária (0145)", "Incidência Tributária (0145)",;
"mv_chM", "C", 1, 0, 0,"C", "", "mv_par21", "1-Receita Bruta", "1-Receita Bruta",  "1-Receita Bruta", "", "", "2-Rec. Remun.", "2-Rec. Remun.", "2-Rec. Remun.",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o indicador da ")
Aadd( aPHelpPor	, "incidência tributária para geração")
Aadd( aPHelpPor	, "do registro 0145, referente CPRB.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00821.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA008", "22", "Gera Registro 0400?", "Gera Registro 0400?", "Gera Registro 0400?",;
"mv_chN", "N", 1, 0, 1, "C", "", "mv_par22", "1-Sim", "1-Sim", "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe se o registro 0400 ")
Aadd( aPHelpPor	, "deve ser gerado. ")
Aadd( aPHelpPor	, "Esta configuração também afeta o ")
Aadd( aPHelpPor	, "conteúdo do campo 12 do registro ")
Aadd( aPHelpPor	, "C170.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00822.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA004", "01", "Nome", "Nome", "Nome",;
"mv_ch1", "C", 40, 0, 0,"G", "", "mv_par01", "", "", "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "informe o nome do contabilista.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00401.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA004", "02", "CNPJ", "CNPJ ", "CNPJ",;
"mv_ch2", "C", 14, 0, 0,"G", "Vazio() .OR. CGC(mv_par02)", "mv_par02", "", "", "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S","@R 99.999.999/9999-99" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o CNPJ do contabilista")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00402.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA004", "03", "CPF", "CPF", "CPF",;
"mv_ch3", "C", 11, 0, 0,"G", "", "mv_par03", "", "", "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o CPF do contabilista")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00403.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA004", "04", "CRC", "CRC", "CRC",;
"mv_ch4", "C", 11, 0, 0,"G", "", "mv_par04", "", "", "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o CRC do contabilista")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00404.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA004", "05", "CEP", "CEP", "CEP",;
"mv_ch5", "C", 11, 0, 0,"G", "", "mv_par05", "", "", "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o CEP do contabilista")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00405.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA004", "06", "Cód. Município", "Cód. Município", "Cód. Município",;
"mv_ch6", "C", 7, 0, 0,"G", "", "mv_par06", "", "", "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o Código de Município ")
Aadd( aPHelpPor	, "do contabilista ")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00406.",aPHelpPor,aPHelpEng,aPHelpSpa)


aAdd (aSx1, {"FSA004", "07", "Endereço", "Endereço", "Endereço",;
"mv_ch7", "C", 50, 0, 0,"G", "", "mv_par07", "", "", "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o endereço do ")
Aadd( aPHelpPor	, "contabilista ")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00407.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA004", "08", "Número", "Número", "Número",;
"mv_ch8", "C", 5, 0, 0,"G", "", "mv_par08", "", "", "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o número de endereço do ")
Aadd( aPHelpPor	, "contabilista ")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00408.",aPHelpPor,aPHelpEng,aPHelpSpa)


aAdd (aSx1, {"FSA004", "09", "Complemento", "Complemento", "Complemento",;
"mv_ch9", "C", 20, 0, 0,"G", "", "mv_par09", "", "", "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o complemento de ")
Aadd( aPHelpPor	, "endereço do contabilista ")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00409.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA004", "10", "Bairro", "Bairro", "Bairro",;
"mv_chA", "C", 20, 0, 0,"G", "", "mv_par10", "", "", "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o bairro do contabilista ")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00410.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA004", "11", "Telefone", "Telefone", "Telefone",;
"mv_chB", "C", 12, 0, 0,"G", "", "mv_par11", "", "", "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o telefone do contabilista ")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00411.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA004", "12", "Fax", "Fax", "Fax",;
"mv_chC", "C", 12, 0, 0,"G", "", "mv_par12", "", "", "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o fax do contabilista ")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00412.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA004", "13", "Email", "Email", "Email",;
"mv_chD", "C", 50, 0, 0,"G", "", "mv_par13", "", "", "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o email do contabilista ")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA00413.",aPHelpPor,aPHelpEng,aPHelpSpa)

//Fim perguntas efd contribuições
aAdd (aSx1, {"FSA113", "01", "Diretório", "Diretório", "Diretório",;
"mv_ch1", "C", 50, 0, 0,"G", "", "mv_par01", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe aqui o caminho do diretótio")
Aadd( aPHelpPor	, "onde o arquivo será gerado.")
Aadd( aPHelpPor	, "")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA11301.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA113", "02", "Arquivo Ponto de Venda", "Arquivo Ponto de Venda", "Arquivo Ponto de Venda",;
"mv_ch2", "C", 50, 0, 0,"G", "", "mv_par02", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe aqui o nome do arquivo ")
Aadd( aPHelpPor	, "texto a ser gerado, referente ")
Aadd( aPHelpPor	, "informações cadastrais de cada")
Aadd( aPHelpPor	, "ponto de venda (filial).")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA11302.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA113", "03", "Arquivo Prod. Comercializados ", "Arquivo Prod. Comercializados ", "Arquivo Prod. Comercializados ",;
"mv_ch3", "C", 50, 0, 0,"G", "", "mv_par03", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe aqui o nome do arquivo ")
Aadd( aPHelpPor	, "texto a ser gerado, referente ")
Aadd( aPHelpPor	, "informações dos produtos ")
Aadd( aPHelpPor	, "comercializados pelo contribuinte")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA11303.",aPHelpPor,aPHelpEng,aPHelpSpa)
aPHelpEng := aPHelpSpa := aPHelpPor
aAdd (aSx1, {"ASA080", "01", "UF Origem", "UF Origem", "UF Origem",;
"mv_ch1", "C", 2, 0, 0,"C", "", "mv_par01", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "12", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe a UF de origem da operação")
Aadd( aPHelpPor	, "que será considerada para o     ")
Aadd( aPHelpPor	, "processamento do facilitador.")
PutSX1Help("P.ASA08001.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpEng := aPHelpSpa := aPHelpPor
aAdd (aSx1, {"ASA080", "02", "UF Destino", "UF Destino", "UF Destino",;
"mv_ch2", "C", 2, 0, 0,"C", "", "mv_par02", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "12", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe a UF de destino da operação")
Aadd( aPHelpPor	, "que será considerada para o     ")
Aadd( aPHelpPor	, "processamento do facilitador.")
PutSX1Help("P.ASA08002.",aPHelpPor,aPHelpEng,aPHelpSpa)


aPHelpEng := aPHelpSpa := aPHelpPor
aAdd (aSx1, {"ASA080", "03", "NCM De:", "NCM De:", "NCM De:",;
"mv_ch3", "C", 10, 0, 0,"C", "", "mv_par03", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "SYD", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o código inicial da NCM ")
Aadd( aPHelpPor	, "para considerar no filtro do ")
Aadd( aPHelpPor	, "processamento do facilitador.")
PutSX1Help("P.ASA08003.",aPHelpPor,aPHelpEng,aPHelpSpa)


aPHelpEng := aPHelpSpa := aPHelpPor
aAdd (aSx1, {"ASA080", "04", "NCM Até:", "NCM Até:", "NCM Até:",;
"mv_ch4", "C", 10, 0, 0,"C", "", "mv_par04", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "SYD", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o código Final da NCM ")
Aadd( aPHelpPor	, "para considerar no filtro do ")
Aadd( aPHelpPor	, "processamento do facilitador.")
PutSX1Help("P.ASA08004.",aPHelpPor,aPHelpEng,aPHelpSpa)


aPHelpEng := aPHelpSpa := aPHelpPor
aAdd (aSx1, {"ASA080", "05", "Grupo De:", "Grupo De:", "Grupo De:",;
"mv_ch5", "C", 6, 0, 0,"C", "", "mv_par05", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "21", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o código inicial do Grupo")
Aadd( aPHelpPor	, "de Tributação para considerar no ")
Aadd( aPHelpPor	, "filtro do processamento do facilitador.")
PutSX1Help("P.ASA08005.",aPHelpPor,aPHelpEng,aPHelpSpa)


aPHelpEng := aPHelpSpa := aPHelpPor
aAdd (aSx1, {"ASA080", "06", "Grupo Até:", "Grupo Até:", "Grupo Até:",;
"mv_ch6", "C", 6, 0, 0,"C", "", "mv_par06", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "21", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o código final do Grupo")
Aadd( aPHelpPor	, "de Tributação para considerar no ")
Aadd( aPHelpPor	, "filtro do processamento do facilitador.")
PutSX1Help("P.ASA08006.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpEng := aPHelpSpa := aPHelpPor
aAdd (aSx1, {"ASA080", "07", "Produto De:", "Produto De:", "Produto De:",;
"mv_ch7", "C", TAMSX3("B1_COD")[1], 0, 0,"C", "", "mv_par07", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "SB1", "030", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o código de Produto Inicial")
Aadd( aPHelpPor	, "para considerar no filtro do ")
Aadd( aPHelpPor	, "processamento do facilitador.")
PutSX1Help("P.ASA08007.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpEng := aPHelpSpa := aPHelpPor
aAdd (aSx1, {"ASA080", "08", "Produto Até:", "Produto Até:", "Produto Até:",;
"mv_ch8", "C", TAMSX3("B1_COD")[1], 0, 0,"C", "", "mv_par08", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "SB1", "030", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o código de Produto Final")
Aadd( aPHelpPor	, "para considerar no filtro do ")
Aadd( aPHelpPor	, "processamento do facilitador.")
PutSX1Help("P.ASA08008.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpEng := aPHelpSpa := aPHelpPor
aAdd (aSx1, {"ASA080", "09", "Edita?", "Edita?", "Edita?",;
"mv_ch9", "C", 1, 0, 0,"C", "", "mv_par09", "1-Sim", "1-Sim",  "1-Sim", "", "", "2-Não", "2-Não", "2-Não",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Indique se o processamento do")
Aadd( aPHelpPor	, "facilitador irá editar registro")
Aadd( aPHelpPor	, "caso ele já exista.")
PutSX1Help("P.ASA08009.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil  ")
Aadd(aPHelpPor	,"para Demostração de Resultado ")
Aadd(aPHelpPor	,"Critérios em 31.12.2007 - Tipo R07A.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "11", "Cod. Livro Contabil R07A?", "Cod. Livro Contabil R07A?", "Cod. Livro Contabil R07A?",;
"mv_chg", "C", 3, 0, 0,"G", "", "mv_par11", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97511.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil para ")
Aadd(aPHelpPor	,"Demonstração do Lucro Real - Com Atividade Rural - Tipo R09A.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "21", "Cod. Livro Contabil R09A?", "Cod. Livro Contabil R09A?", "Cod. Livro Contabil R09A?",;
"mv_chr", "C", 3, 0, 0,"G", "", "mv_par21", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97521.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil para ")
Aadd(aPHelpPor	,"Cálculo do Imposto de Renda Mensal por Estimativa - Tipo R11.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "22", "Cod. Livro Contabil R11?", "Cod. Livro Contabil R11?", "Cod. Livro Contabil R11?",;
"mv_chs", "C", 3, 0, 0,"G", "", "mv_par22", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97522.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil para ")
Aadd(aPHelpPor	,"Cálculo do Imposto de Renda sobre o Lucro Real - Tipo R12A.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "23", "Cod. Livro Contabil R12A?", "Cod. Livro Contabil R12A?", "Cod. Livro Contabil R12A?",;
"mv_cht", "C", 3, 0, 0,"G", "", "mv_par23", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97523.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil para ")
Aadd(aPHelpPor	,"Apuração do Imposto de Renda sobre o Lucro Presumido - Tipo R14A.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "26", "Cod. Livro Contabil R14A?", "Cod. Livro Contabil R14A?", "Cod. Livro Contabil R14A?",;
"mv_cht", "C", 3, 0, 0,"G", "", "mv_par26", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97526.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil para ")
Aadd(aPHelpPor	,"Cálculo da Contribuição Social sobre o Lucro Líquido Mensal por Estimativa - Tipo R16.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "24", "Cod. Livro Contabil R16?", "Cod. Livro Contabil R16?", "Cod. Livro Contabil R16?",;
"mv_chu", "C", 3, 0, 0,"G", "", "mv_par24", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97524.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil para ")
Aadd(aPHelpPor	,"Cálculo da Contribuição Social sobre o Lucro Líquido - Com Atividade Rural - Tipo R17.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "25", "Cod. Livro Contabil R17?", "Cod. Livro Contabil R17?", "Cod. Livro Contabil R17?",;
"mv_chv", "C", 3, 0, 0,"G", "", "mv_par25", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97525.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil para ")
Aadd(aPHelpPor	,"o Balanço Patrimonial(Ativo)- Tipo R36A. ")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "12", "Cod. Livro Contabil R36A?", "Cod. Livro Contabil R36A?", "Cod. Livro Contabil R36A?",;
"mv_chh", "C", 3, 0, 0,"G", "", "mv_par12", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97512.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil para ")
Aadd(aPHelpPor	,"o Balanço Patrimonial(Passivo)- Tipo R37A. ")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "13", "Cod. Livro Contabil R37A?", "Cod. Livro Contabil R37A?", "Cod. Livro Contabil R37A?",;
"mv_chi", "C", 3, 0, 0,"G", "", "mv_par13", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97513.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil ")
Aadd(aPHelpPor	,"Demonstração dos Lucros ou ")
Aadd(aPHelpPor	,"Prejuízos Acumulados - Tipo R38.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "14", "Cod. Livro Contabil R38?", "Cod. Livro Contabil R38?", "Cod. Livro Contabil R38?",;
"mv_chj", "C", 3, 0, 0,"G", "", "mv_par14", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97514.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil para ")
Aadd(aPHelpPor	,"Demostração de Resultado - Tipo R06A.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "10", "Cod. Livro Contabil R06A?", "Cod. Livro Contabil R06A?", "Cod. Livro Contabil R06A?",;
"mv_chf", "C", 3, 0, 0,"G", "", "mv_par10", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97510.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil  ")
Aadd(aPHelpPor	,"para Demostração de Resultado ")
Aadd(aPHelpPor	,"Critérios em 31.12.2007 - Tipo R07A.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "11", "Cod. Livro Contabil R07A?", "Cod. Livro Contabil R07A?", "Cod. Livro Contabil R07A?",;
"mv_chg", "C", 3, 0, 0,"G", "", "mv_par11", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97511.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil para ")
Aadd(aPHelpPor	,"o Balanço Patrimonial(Ativo)- Tipo R36A. ")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "12", "Cod. Livro Contabil R36A?", "Cod. Livro Contabil R36A?", "Cod. Livro Contabil R36A?",;
"mv_chh", "C", 3, 0, 0,"G", "", "mv_par12", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97512.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil para ")
Aadd(aPHelpPor	,"o Balanço Patrimonial(Passivo)- Tipo R37A. ")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "13", "Cod. Livro Contabil R37A?", "Cod. Livro Contabil R37A?", "Cod. Livro Contabil R37A?",;
"mv_chi", "C", 3, 0, 0,"G", "", "mv_par13", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97513.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil ")
Aadd(aPHelpPor	,"Demonstração dos Lucros ou ")
Aadd(aPHelpPor	,"Prejuízos Acumulados - Tipo R38.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "14", "Cod. Livro Contabil R38?", "Cod. Livro Contabil R38?", "Cod. Livro Contabil R38?",;
"mv_chj", "C", 3, 0, 0,"G", "", "mv_par14", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97514.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil para ")
Aadd(aPHelpPor	,"origem e Aplicação de Recurso(D.O.A.R)")
Aadd(aPHelpPor	,"Tipo R39.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "15", "Cod. Livro Contabil R39?", "Cod. Livro Contabil R39?", "Cod. Livro Contabil R39?",;
"mv_chl", "C", 3, 0, 0,"G", "", "mv_par15", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97515.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil ")
Aadd(aPHelpPor	,"Polo industrial de Manaus e ")
Aadd(aPHelpPor	,"Amazonia Ocidental. Tipo R49.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "16", "Cod. Livro Contabil R49?", "Cod. Livro Contabil R49?", "Cod. Livro Contabil R49?",;
"mv_chm", "C", 3, 0, 0,"G", "", "mv_par16", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97516.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Digite o Cod. Livro Contabil ")
Aadd(aPHelpPor	,"Informações Previdenciárias Tipo R70. ")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "17", "Cod. Livro Contabil R70?", "Cod. Livro Contabil R70?", "Cod. Livro Contabil R70?",;
"mv_chn", "C", 3, 0, 0,"G", "", "mv_par17", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTN", "", "S" })
PutSX1Help("P.MTA97517.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Indica o código da Moeda. Informe sempre ")
Aadd(aPHelpPor	,"um código com 2 dígitos. Utilize  ")
Aadd(aPHelpPor	,"preferencialmente a Moeda 01 como")
Aadd(aPHelpPor	,"moeda principal do sistema.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA975",nTamSx1Grp), "18", "Código da Moeda?", "Código da Moeda?", "Código da Moeda?",;
"mv_cho", "C", 2, 0, 0,"G", "", "mv_par18", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTO", "", "S" })
PutSX1Help("P.MTA97518.",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe se a Guia e de Baixa (Sim/Não).")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {"GUIRSB", "21", "Guia de Baixa", "Guia de Baixa", "Guia de Baixa",;
"mv_chl", "N", 1, 0, 1,"C", "", "mv_par21", "Sim", "Si",  "Yes", "",  "Não", "No", "No",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.GUIRSB21.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Opção para consolidar as filiais com" )
Aadd( aPHelpPor	, " o mesmo CNPJ e mesma IE" )
aPHelpEng := aPHelpSpa := aPHelpPor
aAdd (aSx1, {"DAPIMG", "10", "Cons. Filial?", "Cons. Filial?", "Cons. Filial?",;
"MV_CHA", "N", 1, 0, 2,"C", "", "mv_par10", "Sim", "Si",  "Yes", "", "", "Nao", "No", "No",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTR92013.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o Mês que deverá ser efetuada a apuração." )
aPHelpEng := aPHelpSpa := aPHelpPor
aAdd (aSx1, {"MTA024", "01", "Mês ApuraçÃo", "Mês ApuraçÃo", "Mês ApuraçÃo",;
"mv_ch1", "N", 2, 0, 0,"G", "", "mv_par01", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTA02401.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o Ano que deverá ser efetuada a apuração.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {"MTA024", "02", "Ano ApuraçÃo", "Ano ApuraçÃo", "Ano ApuraçÃo",;
"mv_ch2", "N", 4, 0, 0,"G", "", "mv_par02", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTA02402.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Escolha 'Sim' para considerar as filiais")
Aadd( aPHelpPor	, "da empresa na geração do arquivo caso"   )
Aadd( aPHelpPor	, "contrário escolha a opção 'Não'."        )
aPHelpEng := aPHelpSpa := aPHelpPor
aAdd (aSx1, {"MTA024", "03", "Considera Filiais ?", "Considera Filiais ?", "Considera Filiais ?",;
"mv_ch3", "N", 1, 0, 0,"C", "", "mv_par03", "Sim", "Si",  "Yes", "", "", "Nao", "No", "No",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTA02403.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor ,"Informe o código da filial de início ")
Aadd(aPHelpPor ,"para a geração do arquivo.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {"MTA024", "04", "De filial ?", "De filial ?", "De filial ?",;
"mv_ch4", "C", nTamFilial , 0, 0,"G", "", "mv_par04", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "033", "S" })
PutSX1Help("P.MTA02404.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o código da filial final para a ")
Aadd(aPHelpPor	,"geração do arquivo."                     )
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {"MTA024", "05", "Até filial ?", "Até filial ?", "Até filial ?",;
"mv_ch5", "C", nTamFilial , 0, 0,"G", "", "mv_par05", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "033", "S" })
PutSX1Help("P.MTA02405.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Seleciona as filiais desejadas. ")
Aadd( aPHelpPor	, "Se NÃO apenas a filial corrente ")
Aadd( aPHelpPor	, "sera afetada.")
aPHelpEng := aPHelpSpa := aPHelpPor
aAdd (aSx1, {"MTA024", "06", "Seleciona Filiais ?", "Seleciona Filial", "Seleciona Filial",;
"mv_ch6", "N", 1, 0, 0,"C", "", "mv_par06", "Sim", "Si",  "Yes", "", "", "Nao", "No", "No",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTA02406.",aPHelpPor,aPHelpEng,aPHelpSpa)

If SX1->(dbSeek(PadR("GIAPR",Len(SX1->X1_GRUPO))+"03")) .AND. !Empty(SX1->X1_VALID)
	RecLock("SX1",.F.)
	SX1->X1_VALID	:=	""
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("GIAPR",Len(SX1->X1_GRUPO))+"04")) .AND. !Empty(SX1->X1_VALID)
	RecLock("SX1",.F.)
	SX1->X1_VALID	:=	""
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("MTA906",Len(SX1->X1_GRUPO))+"02")) .And. SX1->X1_TAMANHO<11
	RecLock("SX1",.F.)
	SX1->X1_TAMANHO := 11
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("MTA951",Len(SX1->X1_GRUPO))+"23")) 
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT	:=	'Processa Conv.139/06?'
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("MTA951",Len(SX1->X1_GRUPO))+"24")) 
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT	:=	'GNRE/Titulo Conv.139/06?'
	MsUnLock()
EndIf

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Portaria a ser contemplada para")
Aadd( aHelpPor, " a DIC - SE.")
Aadd( aHelpPor, "")

Aadd( aHelpEng, "Portaria a ser contemplada para")
Aadd( aHelpEng, "a DIC - SE.")
Aadd( aHelpEng, "")

Aadd( aHelpSpa, "Portaria a ser contemplada para")
Aadd( aHelpSpa, "a DIC - SE.")
Aadd( aHelpSpa, "")

PutSx1("MTA94A", "22","DIC - Portaria ?","¿DIC - Resolucion ?","DIC - Resolution ?",;
"MV_CHM","N",1,0,1,"C",,"","","S","MV_PAR22","Port 531/2002","Port 531/2002","Port 531/2002",;
"Port 1453/2003","Port 1505/2002","Port 1505/2002","Port 1505/2002","Port 1453/2003","Port 1453/2003","Port 1453/2003","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

If SX1->(dbSeek(PadR("MTA906",Len(SX1->X1_GRUPO))+"02")) .And. SX1->X1_DECIMAL<8
	RecLock("SX1",.F.)
	SX1->X1_DECIMAL := 8
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("MTA906",Len(SX1->X1_GRUPO))+"03")) .And. SX1->X1_TAMANHO<11
	RecLock("SX1",.F.)
	SX1->X1_TAMANHO := 11
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("MTA906",Len(SX1->X1_GRUPO))+"03")) .And. SX1->X1_DECIMAL<8
	RecLock("SX1",.F.)
	SX1->X1_DECIMAL := 8
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("MTA906",Len(SX1->X1_GRUPO))+"11")) .And. SX1->X1_TAMANHO<11
	RecLock("SX1",.F.)
	SX1->X1_TAMANHO := 11
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("MTA906",Len(SX1->X1_GRUPO))+"11")) .And. SX1->X1_DECIMAL<8
	RecLock("SX1",.F.)
	SX1->X1_DECIMAL := 8
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("MTA996",Len(SX1->X1_GRUPO))+"12")) .And. SX1->X1_TAMANHO<15
	RecLock("SX1",.F.)
	SX1->X1_TAMANHO := 15
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("GUIRSB",Len(SX1->X1_GRUPO))+"09")) .And. SX1->X1_TIPO == "C"
	RecLock("SX1",.F.)
	SX1->(DbDelete())
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("DMSGOI",Len(SX1->X1_GRUPO))+"02"))
	Do while SX1->X1_GRUPO == (PadR("DMSGOI",Len(SX1->X1_GRUPO)))
		RecLock("SX1",.F.)
		SX1->(dbDelete())
		MsUnLock()
		SX1->(DBSKIP())
	Enddo
EndIf

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o Mês do Processamento")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("FSA054",nTamSx1Grp),"01","Processa Mês","Processa Mês","Processa Mês",;
"mv_ch1","N", 2, 0, 0,"G", "", "mv_par01", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.FSA05401.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o Ano do Processamento")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("FSA054",nTamSx1Grp),"02","Ano Apuração","Ano Apuração","Ano Apuração",;
"mv_ch2","N", 4, 0, 0,"G", "", "mv_par02", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.FSA05402.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o Livro do Processamento")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("FSA054",nTamSx1Grp),"03","Livro","Livro","Livro",;
"mv_ch3","C", 1, 0, 0,"G", "", "mv_par03", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.FSA05403.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe a Incidência Tributária no")
Aadd(aPHelpPor	,"Período" )
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("FSA054",nTamSx1Grp),"04","Incidência Trib.","Incidência Trib.","Incidência Trib.",;
"mv_ch4","C", 1, 0, 1,"C","","mv_par04",;
"Não-cumulativo","Não-cumulativo","Não-cumulativo",;
"","",;
"Cumulativo","Cumulativo","Cumulativo",;
"","",;
"Cumul/N-Cumul","Cumul/N-Cumul","Cumul/N-Cumul",;
"","","","","","","","","","","","","","S"})
PutSX1Help("P.FSA05404.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe se deseja selecionar filiais")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("FSA054",nTamSx1Grp),"05","Selec. Filiais","Selec. Filiais","Selec. Filiais",;
"mv_ch5","N", 1, 0, 2,"C", "", "mv_par05", "Sim", "Sim",  "Sim", "",  "", "Nao", "Nao",;
"Nao", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.FSA05405.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe se deseja processar operações de")
Aadd(aPHelpPor	, "Diferimento para Órgão Público"  )
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("FSA054",nTamSx1Grp),"06", "Diferimento?", "Diferimento?", "Diferimento?",;
"mv_ch6","C", 1, 0, 2,"C", "", "mv_par06", "Sim", "Sim",  "Sim", "",  "", "Nao", "Nao",;
"Nao", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.FSA05406.",aPHelpPor,aPHelpEng,aPHelpSpa)  

aPHelpEng :={}
aPHelpSpa :={}
aPHelpPor := {"Indicador da natureza da PJ: ",;
            "00-Soc. emp. geral(Ñ Part. SCP ",;
            "sócia ostensiva)",;
            "01-Soc. coop.(Ñ Part. SCP",;
            "sócia ostensiva) ",;
            "02-Entidade suj. ao PIS/Pasep",;
            "(Fol. de Salários)",;
            "03-Soc. emp. geral(Part. SCP",;
            "sócia ostensiva)",;
            "04-Soc. coop. (Part. SCP sócia ",;
            "ostensiva)",;
            "05-Sociedade em Conta de Participação-SCP"}
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("FSA054",nTamSx1Grp),"07","Indic. da natureza da PJ","Indic. da natureza da PJ","Processa Mês",;
"mv_ch7","C", 2, 0, 0,"G", '', "mv_par07", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.FSA05407.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Indica se irá Gerar RPS:" )
Aadd(aPHelpPor	,"Sim/Não"  )
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("DMSSAL",nTamSx1Grp),"04", "Gerar RPS ?", "Gerar RPS ?", "Gerar RPS ?",;
"mv_ch4","C", 1, 0, 2,"C", "", "mv_par04", "Sim", "Sim",  "Sim", "",  "", "Nao", "Nao",;
"Nao", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.DMSSAL04.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o Mês do Processamento")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("FISR040",nTamSx1Grp),"01","Processa Mês","Processa Mês","Processa Mês","mv_ch1","N", 2, 0, 0,"G", "", "mv_par01", "", "",  "", "",  "", "", "","", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.FISR04001.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Informe o Ano do Processamento")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("FISR040",nTamSx1Grp),"02","Processa Ano","Processa Ano","Processa Ano","mv_ch2","N", 4, 0, 0,"G", "", "mv_par02", "", "",  "", "",  "", "", "","", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.FISR04002.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={"Responsável pela apresentação."}
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("CAT15",nTamSx1Grp),"01","Responsavel","Responsavel","Responsável","mv_ch1","C", 35, 0, 0,"G", "", "mv_par01", "", "",  "", "",  "", "", "","", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.CAT1501.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpEng :={}
aPHelpSpa :={}
aPHelpPor :={"Cargo do responsável pela apresentação."}
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("CAT15",nTamSx1Grp),"02","Cargo","Cargo","Cargo","mv_ch2","C", 20, 0, 0,"G", "", "mv_par02", "", "",  "", "",  "", "", "","", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S"})
PutSX1Help("P.CAT1502.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpEng :={}
aPHelpSpa :={}
aPHelpPor := {"Telefone do responsável pela ",;
            "apresentação. O formato deve ",;
            "ser: 2 Digitos para código ",;
            "de área + 8 ou 9 digitos para ",;
            "telefone. Exemplo: 11988776655."}
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("CAT15",nTamSx1Grp),"03","Telefone","Telefone","Telefone","mv_ch3","C", 12, 0, 0,"G", "", "mv_par03", "", "",  "", "",  "", "", "","", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.CAT1503.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpEng :={}
aPHelpSpa :={}
aPHelpPor :={"E-mail do responsável pela apresentação."}
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("CAT15",nTamSx1Grp),"04","E-mail","E-mail","E-mail","mv_ch4","C", 35, 0, 0,"G", "", "mv_par04", "", "",  "", "",  "", "", "","", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
PutSX1Help("P.CAT1504.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpEng :={}
aPHelpSpa :={}
aPHelpPor :={"Situação do arquivo Normal (N) ",;
"ou Substituto (S)."}
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("CAT15",nTamSx1Grp),"05","Situação","Situação","Situação","mv_ch5","C", 1, 0, 1,"C", "", "mv_par05", "Normal", "",  "", "",  "", "Substituto", "","", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.CAT1505.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
Aadd(aPHelpPor	,"Livro Selecionao.")
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("GIARS",nTamSx1Grp),"17","Livro Selecionado?","Livro Selecionado?","Livro Selecionado?","mv_ch17","C", 1, 0, 0,"G", "", "mv_par17", "", "",  "", "",  "", "", "","", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
PutSX1Help("P.GIARS17.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
aPHelpPor :={"Tipo de arquivo a ser importado",;
" 1=Autodeclaração de venda.",;
" 2=Não Informação de venda."}
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("FSA074",nTamSx1Grp),"01","Tipo de Arquivo?","Tipo de Arquivo?","Tipo de Arquivo?","mv_ch1","C", 1, 0, 0,"C", "", "mv_par01", "Autodeclaração", "",  "", "",  "", "Não Venda", "","", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
PutSX1Help("P.FSA07401.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
aPHelpPor :={"Diretório a partir do RootPath",;
" que contem o arquivo a ser",;
" importado. Ex: \XML\"}
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("FSA074",nTamSx1Grp),"02","Diretório?","Diretório?","Diretório?","mv_ch2","C", 30, 0, 0,"G", "", "mv_par02", "", "",  "", "",  "", "", "","", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
PutSX1Help("P.FSA07402.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
aPHelpPor :={"Nome do arquivo a ser importado",;
" Ex: Importa.xml"}
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("FSA074",nTamSx1Grp),"03","Arquivo?","Arquivo?","Arquivo?","mv_ch3","C", 30, 0, 0,"G", "", "mv_par03", "", "",  "", "",  "", "", "","", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
PutSX1Help("P.FSA07403.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
aPHelpPor :={"Informe o mês de referência."}
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("FISR46",nTamSx1Grp),"01","Mês Referência?","Mês Referência?","Mês Referência?","mv_ch1","C", 2, 0, 0,"G", "", "mv_par01", "", "",  "", "",  "", "", "","", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
PutSX1Help("P.FISR4601.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
aPHelpPor :={"Informe o ano de referência."}
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("FISR46",nTamSx1Grp),"02","Ano Referência?","Ano Referência?","Ano Referência?","mv_ch2","C", 4, 0, 0,"G", "", "mv_par02", "", "",  "", "",  "", "", "","", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
PutSX1Help("P.FISR4602.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
aPHelpPor :={"Tipo de arquivo a ser listado",;
" 1=Autodeclaração de venda.",;
" 2=Não Informação de venda."}
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("FISR46",nTamSx1Grp),"03","Tipo de Arquivo?","Tipo de Arquivo?","Tipo de Arquivo?","mv_ch3","C", 1, 0, 0,"C", "", "mv_par03", "Autodeclaração", "",  "", "",  "", "Não Venda", "","", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
PutSX1Help("P.FISR4603.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor :={}
aPHelpEng :={}
aPHelpSpa :={}
aPHelpPor :={"Informe se deverá ser gerado títulos ",;
"de PIS/COF Importação",;
""}
aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
aAdd (aSx1, {PadR("MTA103",nTamSx1Grp),"23","Gera Titulo PIS/COF Importação?","Gera Titulo PIS/COF Importação?","Gera Titulo PIS/COF Importação?","mv_chm","N", 1, 0, 2,"C", "", "mv_par23", "Sim", "Si",  "Yes", "",  "", "Não", "No","No", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "S", "", "", "", "" })
PutSX1Help("P.MTA10323.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA098", "01", "Meses:","Meses:","Meses:","mv_ch1", "C", 2, 0, 0,"G", "", "mv_par01", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S", "@E 99" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe a quantidade em meses")
Aadd( aPHelpPor	, "para o Processamento.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA09801.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o código de Produto Inicial")
Aadd( aPHelpPor	, "para considerar no filtro do ")
Aadd( aPHelpPor	, "processamento.")
aPHelpEng := aPHelpSpa := aPHelpPor
aAdd(aSx1, {"FSA098", "02", "Produto De:", "Produto De:", "Produto De:","mv_ch2", "C",TAMSX3("B1_COD")[1], 0, 0,"C", "", "MV_PAR02", "", "",  "", "", "", "", "", "","", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "SB1", "030", "S" })
PutSX1Help("P.FSA09802.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o código de Produto Final")
Aadd( aPHelpPor	, "para considerar no filtro do ")
Aadd( aPHelpPor	, "processamento.")
aAdd (aSx1, {"FSA098", "03", "Produto Até:", "Produto Até:", "Produto Até:","mv_ch3", "C", TAMSX3("B1_COD")[1], 0, 0,"C", "", "MV_PAR03", "", "",  "", "", "", "", "", "","", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "SB1", "030", "S" })
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA09803.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o código inicial do Grupo")
Aadd( aPHelpPor	, " de produtos a ser considerado")
Aadd( aPHelpPor	, "no processamento.")
aAdd(aSx1, {"FSA098", "04", "Grupo De:", "Grupo De:", "Grupo De:","mv_ch4", "C", 6, 0, 0,"C", "", "MV_PAR04", "", "",  "", "", "", "", "", "","", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "21", "", "S" })
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA09804.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o código final do Grupo")
Aadd( aPHelpPor	, "de produtos a ser considerado ")
Aadd( aPHelpPor	, "no processamento.")
aAdd (aSx1, {"FSA098", "05", "Grupo Até:", "Grupo Até:", "Grupo Até:","mv_ch5", "C", 6, 0, 0,"C", "", "MV_PAR05", "", "",  "", "", "", "", "", "","", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "21", "", "S" })
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA09805.",aPHelpPor,aPHelpEng,aPHelpSpa)

aPHelpPor:={"Informe se deverá ser gerada uma Guia ",;
"de Recolhimento do ICMS Complementar   ",;
"Para Estado de Destino quando este for ",;
"calculado no documento e a UF de destino ",;
"for diferente da UF que está emitindo o ",;
"documento. O sistema irá apresentar uma ",;
"tela para que as informações            ",;
"necessáriasa geração da Guia sejam      ",;
"preenchidas.                            "}
aAdd(aSx1, {"MT460A", "24", "Gera Guia ICM Compl. UF Dest.?", "Gera Guia ICM Compl. UF Dest.?", "Gera Guia ICM Compl. UF Dest.?","MV_CHP", "N", 1, 0, 2,"C", "", "mv_par24", "Sim", "Si",  "", "", "", "Nao", "No", "","", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MT460A24.",aPHelpPor,aPHelpPor,aPHelpPor)


aPHelpPor:={"Informe se deverá ser gerada uma Guia ",;
"de Recolhimento do valor do ICMS relativo",; 
"ao Fundo de Combate à Pobreza na UF",;
" de destino quando este for ",;
"calculado no documento e a UF de destino ",;
"for diferente da UF que está emitindo o ",;
"documento. O sistema irá apresentar uma ",;
"tela para que as informações            ",;
"necessáriasa geração da Guia sejam      ",;
"preenchidas.                            "}
aAdd(aSx1, {"MT460A", "25", "Gera Guia FECP da UF Destino?", "Gera Guia FECP da UF Destino?", "Gera Guia FECP da UF Destino?","MV_CHQ", "N", 1, 0, 2,"C", "", "mv_par25", "Sim", "Si",  "", "", "", "Nao", "No", "","", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MT460A25.",aPHelpPor,aPHelpPor,aPHelpPor)

//FISA116
aAdd (aSx1, {"FSA116", "01", "Data de Fechamento Iventario", "Data de Fechamento Iventario", "Data de Fechamento Iventario",;
"mv_ch1", "D", 8, 0, 0,"G", "", "mv_par01", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
Aadd( aPHelpPor	, "Informe a Data de Fechamento")
Aadd( aPHelpPor	, "de  Iventario")
PutSX1Help("P.FSA11601.",aPHelpPor,aPHelpPor,aPHelpPor)

aAdd (aSx1, {"FSA116", "02", "Arquivo Dbf a ser importado", "Arquivo Dbf a ser importado", "Arquivo Dbf a ser importado",;
"mv_ch2", "C", 99, 0, 0,"G", "", "mv_par02", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
Aadd( aPHelpPor	, "Informe a local do arquivo ")
Aadd( aPHelpPor	, "Dbf processado pelo relatorio")
Aadd( aPHelpPor	, " P7 (MATR460) a ser importado.")
PutSX1Help("P.FSA11602.",aPHelpPor,aPHelpPor,aPHelpPor)

aAdd (aSx1, {"FSA116", "03", "Regra a ser Aplicada", "Regra a ser Aplicada", "Regra a ser Aplicada","mv_ch3", "C", 1, 0, 1,"C", "", "mv_par03", "1-Md.Pd.ICMS/ST","1-Md.Pd.ICMS/ST","1-Md.Pd.ICMS/ST", "","", "2-Cust.Méd. MVA", "2-Cust.Méd. MVA", "2-Cust.Méd. MVA", "","","3-Pr+Seg+fret–IPI", "3-Pr+Seg+fret–IPI", "3-Pr+Seg+fret–IPI", "","",  "4-Legis. Esp.", "4-Legis. Esp.", "4-Legis. Esp.", "", "", "", "", "", "", "S", "", "", "" })
aPHelpPor	:=	{}
Aadd( aPHelpPor	, "Informe a local do arquivo ")
Aadd( aPHelpPor	, "Dbf processado pelo relatorio")
Aadd( aPHelpPor	, " P7 (MATR460) a ser importado.")
PutSX1Help("P.FSA11603.",aPHelpPor,aPHelpPor,aPHelpPor)

aAdd (aSx1, {"FSA116", "04", "Saldo em Poder 3º ?", "Saldo em Poder 3º ?", "Saldo em Poder 3º ?","mv_ch4", "N", 1, 0, 1,"C", "", "mv_par04", "1-Sim","1-Sim","1-Sim","","", "2-Não", "2-Não", "2-Não", "","","3-De Terceiros", "3-De Terceiros", "3-De Terceiros", "","", "4-Em Terceiros", "4-Em Terceiros", "4-Em Terceiros", "", "", "", "", "", "", "S", "", "", "" })
aPHelpPor	:=	{}
Aadd( aPHelpPor	, "Considera o saldo De/Em poder de")
Aadd( aPHelpPor	, "terceiros.")
Aadd( aPHelpPor	, "OPÇAO 'SIM' :")
Aadd( aPHelpPor	, "Considera o saldo De/Em Terceiros.")
Aadd( aPHelpPor	, "OPÇÃO 'NAO' :")
Aadd( aPHelpPor	, "Não considera o saldo De/Em Terceiros.")
Aadd( aPHelpPor	, "OPÇÃO 'DE TERCEIROS' :")
Aadd( aPHelpPor	, "Considera somente o saldo De terceiros.")
Aadd( aPHelpPor	, "OPÇÃO 'EM TERCEIROS' :")
Aadd( aPHelpPor	, "Considera somente o saldo Em terceiros.")
PutSX1Help("P.FSA11604.",aPHelpPor,aPHelpPor,aPHelpPor)

//FISA116
aAdd (aSx1, {"FISA116", "01", "Data de Fech. inventário", "Data de Fech. inventário", "Data de Fech. inventário","mv_ch1", "D", 8,;
0, 0,"G", "NaoVazio()", "mv_par01", "", "",  "",;
 "", "", "", "", "","", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
Aadd( aPHelpPor	, "Informe a Data de Fechamento")
Aadd( aPHelpPor	, "de  inventário")
PutSX1Help("P.FISA11601.",aPHelpPor,aPHelpPor,aPHelpPor)

aAdd (aSx1, {"FISA116", "02", "Regra a ser Aplicada", "Regra a ser Aplicada", "Regra a ser Aplicada","mv_par02", "C", 1, 0, 1,"C",;
"", "mv_par02", "1-Md.Pd.ICMS/ST","1-Md.Pd.ICMS/ST","1-Md.Pd.ICMS/ST", "","", "2-Cust.Méd. MVA", "2-Cust.Méd. MVA", "2-Cust.Méd. MVA",;
"","","3-Pr+frt+Sg-IPI", "3-Pr+frt+Sg-IPI", "3-Pr+frt+Sg-IPI", "","",  "4-Legis. Esp.", "4-Legis. Esp.", "4-Legis. Esp.", "", "", "", "", "", "", "S", "", "", "" })
aPHelpPor	:=	{}
Aadd( aPHelpPor	, "Regra a ser Aplicada")
Aadd( aPHelpPor	, "para Cálculo importação.")
PutSX1Help("P.FISA11602.",aPHelpPor,aPHelpPor,aPHelpPor)

//FISR116
aAdd (aSx1, {"FSR116", "01", "Data de Fechamento inventário", "Data de Fechamento inventário", "Data de Fechamento inventário",;
"mv_ch1", "D", 8, 0, 0,"G", "", "mv_par01", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
Aadd( aPHelpPor	, "Informe a Data de Fechamento")
Aadd( aPHelpPor	, "de  inventário")
PutSX1Help("P.FSR11601.",aPHelpPor,aPHelpPor,aPHelpPor)

aAdd (aSx1, {"FSA095", "01", "Data Inicial:", "Data Inicial:", "Data Inicial:",;
"mv_ch1", "D", 8, 0, 0,"C", "", "mv_par01", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe a Data Inicial para")
Aadd( aPHelpPor	, "Processamento GNRE via")
Aadd( aPHelpPor	, "Web Service.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA09501.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"FSA095", "02", "Data Final:", "Data Final:", "Data Final:",;
"mv_ch2", "D", 8, 0, 0,"C", "", "mv_par02", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe a Data Final para")
Aadd( aPHelpPor	, "Processamento GNRE via")
Aadd( aPHelpPor	, "Web Service.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA09502.",aPHelpPor,aPHelpEng,aPHelpSpa)


aAdd (aSx1, {"FSA095", "03", "Filtro?", "Filtro?", "Filtro?",;
"mv_ch3", "C", 1, 0, 0,"C", "", "mv_par03", "Sem filtro", "Sem filtro", "Sem filtro", "", "", "Transmitidas", "Transmitidas", "Transmitidas",;
"", "", "Não Transmitida", "Não Transmitida",  "Não Transmitida", "", "", "Autorizadas", "Autorizadas", "Autorizadas", "", "", "Não Autorizadas", "Não Autorizadas", "Não Autorizadas", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Defina o filtro de apresentação")
Aadd( aPHelpPor	, "das GNREs. ")
Aadd( aPHelpPor	, "1 - Sem filtro ")
Aadd( aPHelpPor	, "2 - Transmitidas ")
Aadd( aPHelpPor	, "3 - Não Transmitida")
Aadd( aPHelpPor	, "4 - Autorizadas")
Aadd( aPHelpPor	, "5 - Não Autorizadas")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA09503.",aPHelpPor,aPHelpEng,aPHelpSpa)


aAdd (aSx1, {"FSA095", "04", "Estado:", "Estado:", "Estado:",;
"mv_ch4", "C", 2, 0, 0,"C", 'Vazio() .Or. ExistCpo("SX5","12"+MV_PAR04)', "mv_par04", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "12", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe o Estado destino do recolhimento.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FSA09504.",aPHelpPor,aPHelpEng,aPHelpSpa)



Aadd(aPHelpPor	,'Indica que o campo Sera processado ')
Aadd(aPHelpPor	,'Tipo 12 - Demonstrativo do estoque')
Aadd(aPHelpPor	,' estabelecimentos comerciais')
aAdd(aSx1, {"DMABA1", "13", "Gera Registro 12?", "Gera Registro 12?", "Gera Registro 12?","mv_chD", "N", 1, 0, 2,"C",;
"", "mv_par13", "Sim", "Si",  "", "", "", "Nao", "No", "","", "", "", "","",;
"", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.DMABA13",aPHelpPor,aPHelpPor,aPHelpPor)

aAdd (aSx1, {"DMABA1", "14", "Dt. Fech. Est. Inicial?", "Dt. Fech. Est. Inicial?", "Dt. Fech. Est. Inicial?",;
"mv_chE", "D", 8, 0, 0,"G", "", "mv_par14", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
Aadd( aPHelpPor	, "Informe a Data de Fechamento")
Aadd( aPHelpPor	, "de  Estoque Inicial")
PutSX1Help("P.DMABA14",aPHelpPor,aPHelpPor,aPHelpPor)

aAdd (aSx1, {"DMABA1", "15", "Dt. Fech. Est. Final?", "Dt. Fech. Est. Final?", "Dt. Fech. Est. Final?",;
"mv_chF", "D", 8, 0, 0,"G", "", "mv_par15", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
Aadd( aPHelpPor	, "Informe a Data de Fechamento")
Aadd( aPHelpPor	, "de  Estoque Final")
PutSX1Help("P.DMABA15",aPHelpPor,aPHelpPor,aPHelpPor)

//
aAdd (aSx1, {"APURMG", "01", "Dt. Fech. Estoque?", "Dt. Fech. Estoque?", "Dt. Fech. Estoque?",;
"mv_ch1", "D", 8, 0, 0,"G", "", "mv_par01", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Informe a Data de Fechamento")
Aadd( aPHelpPor	, "do Estoque.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.APURMG01.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd (aSx1, {"APURMG", "02", "Modalidade?", "Modalidade?", "Modalidade?",;
"mv_ch2", "C", 1, 0, 0,"C", "", "mv_par02", "1-Pagamento ST", "1-Pagamento ST", "1-Pagamento ST", "", "",;
"2-Pagamento FEM", "2-Pagamento FEM", "2-Pagamento FEM","", "",;
"3-Aumento Carga", "3-Aumento Carga", "3-Aumento Carga", "", "",;
"4-Restituição", "4-Restituição", "4-Restituição", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Defina a modalidade a ser considerada ")
Aadd( aPHelpPor	, "no arquivo txt. ")
Aadd( aPHelpPor	, "1 - Pagamento ST ")
Aadd( aPHelpPor	, "2 - Pagamento FEM ")
Aadd( aPHelpPor	, "3 - Aumento Carga Trib.")
Aadd( aPHelpPor	, "4 - Restituição")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.APURMG02.",aPHelpPor,aPHelpEng,aPHelpSpa)


aAdd (aSx1, {"FISR133", "01", "Data Inicial", "Data Inicial", "Data Inicial",;
"mv_ch1", "D", 8, 0, 0,"G", "", "mv_par01", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
Aadd( aPHelpPor	, "Informe a Data Inicial de")
Aadd( aPHelpPor	, "Processamento do Relatório.")
PutSX1Help("P.FISR13301.",aPHelpPor,aPHelpPor,aPHelpPor)

aAdd (aSx1, {"FISR133", "02", "Data Final", "Data Final", "Data Final",;
"mv_ch2", "D", 8, 0, 0,"G", "", "mv_par02", "", "",  "", "", "", "", "", "",;
"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
Aadd( aPHelpPor	, "Informe a Data Final de")
Aadd( aPHelpPor	, "Processamento do Relatório.")
PutSX1Help("P.FISR13302.",aPHelpPor,aPHelpPor,aPHelpPor)

Aadd(aPHelpPor	,'Define se seleciona filiais. ')
aAdd(aSx1, {"FISR133", "03", "Seleciona Filiais?", "Seleciona Filiais?", "Seleciona Filiais?","mv_ch3", "N", 1, 0, 0,"C",;
"", "mv_par03", "Sim", "Si",  "", "", "", "Nao", "No", "","", "", "", "","",;
"", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.FISR13303.",aPHelpPor,aPHelpPor,aPHelpPor)


If SX1->(dbSeek(PadR("FSA004",Len(SX1->X1_GRUPO))+"01")) .and. SX1->X1_GSC <> 'G'
	RecLock("SX1",.F.)
	SX1->X1_GSC	:=	'G'
	MsUnLock()

	If SX1->(dbSeek(PadR("FSA004",Len(SX1->X1_GRUPO))+"02")) .and. SX1->X1_GSC <> 'G'
		RecLock("SX1",.F.)
		SX1->X1_GSC	:=	'G'
		MsUnLock()
	EndIf

	If SX1->(dbSeek(PadR("FSA004",Len(SX1->X1_GRUPO))+"03")) .and. SX1->X1_GSC <> 'G'
		RecLock("SX1",.F.)
		SX1->X1_GSC	:=	'G'
		MsUnLock()
	EndIf
	
	If SX1->(dbSeek(PadR("FSA004",Len(SX1->X1_GRUPO))+"04")) .and. SX1->X1_GSC <> 'G'
		RecLock("SX1",.F.)
		SX1->X1_GSC	:=	'G'
		MsUnLock()
	EndIf

	If SX1->(dbSeek(PadR("FSA004",Len(SX1->X1_GRUPO))+"05")) .and. SX1->X1_GSC <> 'G'
		RecLock("SX1",.F.)
		SX1->X1_GSC	:=	'G'
		MsUnLock()
	EndIf
	
	If SX1->(dbSeek(PadR("FSA004",Len(SX1->X1_GRUPO))+"06")) .and. SX1->X1_GSC <> 'G'
		RecLock("SX1",.F.)
		SX1->X1_GSC	:=	'G'
		MsUnLock()
	EndIf
	
	If SX1->(dbSeek(PadR("FSA004",Len(SX1->X1_GRUPO))+"07")) .and. SX1->X1_GSC <> 'G'
		RecLock("SX1",.F.)
		SX1->X1_GSC	:=	'G'
		MsUnLock()
	EndIf

	If SX1->(dbSeek(PadR("FSA004",Len(SX1->X1_GRUPO))+"08")) .and. SX1->X1_GSC <> 'G'
		RecLock("SX1",.F.)
		SX1->X1_GSC	:=	'G'
		MsUnLock()
	EndIf
	
	If SX1->(dbSeek(PadR("FSA004",Len(SX1->X1_GRUPO))+"09")) .and. SX1->X1_GSC <> 'G'
		RecLock("SX1",.F.)
		SX1->X1_GSC	:=	'G'
		MsUnLock()
	EndIf
	
	If SX1->(dbSeek(PadR("FSA004",Len(SX1->X1_GRUPO))+"10")) .and. SX1->X1_GSC <> 'G'
		RecLock("SX1",.F.)
		SX1->X1_GSC	:=	'G'
		MsUnLock()
	EndIf
	
	If SX1->(dbSeek(PadR("FSA004",Len(SX1->X1_GRUPO))+"11")) .and. SX1->X1_GSC <> 'G'
		RecLock("SX1",.F.)
		SX1->X1_GSC	:=	'G'
		MsUnLock()
	EndIf
	
	If SX1->(dbSeek(PadR("FSA004",Len(SX1->X1_GRUPO))+"12")) .and. SX1->X1_GSC <> 'G'
		RecLock("SX1",.F.)
		SX1->X1_GSC	:=	'G'
		MsUnLock()
	EndIf

	If SX1->(dbSeek(PadR("FSA004",Len(SX1->X1_GRUPO))+"13")) .and. SX1->X1_GSC <> 'G'
		RecLock("SX1",.F.)
		SX1->X1_GSC	:=	'G'
		MsUnLock()
	EndIf
EndIf

If SX1->(dbSeek(PadR("FSA004",Len(SX1->X1_GRUPO))+"02")) .And. Empty(SX1->X1_F3)
	RecLock("SX1",.F.)
	SX1->X1_F3 := "CVBCGC"
	MsUnLock()
EndIf

If SX1->(dbSeek(PadR("FSA004",Len(SX1->X1_GRUPO))+"03")) .And. Empty(SX1->X1_F3)
	RecLock("SX1",.F.)
	SX1->X1_F3 := "CVBCPF"
	MsUnLock()
EndIf

aAdd(aSX1, {"FIS009","01",	"Dt Ini Movimento",	"Dt Ini Movimento",	"Dt Ini Movimento",;
"MV_CH1","D",8,0,0,"G","","MV_PAR01", "", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Data Inicio Movimento Contabil.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FIS00901.",aPHelpPor,aPHelpEng,aPHelpSpa)

aAdd(aSX1, {"FIS009","02",	"Dt Fim Movimento",	"Dt Fim Movimento",	"Dt Fim Movimento",;
"MV_CH2","D",8,0,0,"G","","MV_PAR02","", "",  "", "",  "", "", "",;
"", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
aPHelpPor	:=	{}
aPHelpEng	:=	{}
aPHelpSpa	:=	{}
Aadd( aPHelpPor	, "Data Final Movimento Contabil.")
aPHelpEng := aPHelpSpa := aPHelpPor
PutSX1Help("P.FIS00902.",aPHelpPor,aPHelpEng,aPHelpSpa)

For nI:= 1 To Len(aSX1)
	If !Empty(aSX1[nI][1])
		If !dbSeek(PadR(aSX1[nI,1],nTamSx1Grp)+aSX1[nI,2])
			RecLock("SX1",.T.)
			For nJ:=1 To Len(aSX1[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ])))
					FieldPut(FieldPos(aEstrut[nJ]),aSX1[nI,nJ])
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()
			AAdd( aResumo[Len(aResumo)][2], aSX1[nI,1] + '/' + aSX1[nI,2] + ' - ' + aSX1[nI,3] )
		EndIf
	EndIf
Next nI

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Termino das Alteracoes de SX1.")

Return

/*
³Fun‡…o    ³FISAtuSX2 ³ Autor ³Gustavo G. Rueda       ³ Data ³03/08/2011³
³Descri‡„o ³Funcao de atualizacao do dicionario de tabelas (SX2)        ³
*/
Function FISAtuSX2(oProcess, aArqUpd, aResumo, lWizard, cLogName)
Local aSX2   	:= 	{}
Local aEstrut	:= 	{}
Local cPath		:=	""
Local cNome		:=	""                                                   
Local nI      	:= 	0
Local nJ      	:= 	0
DEFAULT lWizard	:= .F.

If !lWizard
	oProcess:IncRegua2( 'Atualizando Tabelas (SX2)' )
EndIF

aEstrut:={"X2_CHAVE" , "X2_NOME" , "X2_NOMESPA" , "X2_NOMEENG" , "X2_MODO" , "X2_ROTINA" , "X2_UNICO" , "X2_MODOUN" , "X2_MODOEMP","X2_DISPLAY"}

dbSelectArea("SX2")
dbSetOrder(1)

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Inicio das Alteracoes de SX2.")

If (SX2->(dbSeek("CC3")) .And. (SX2->X2_UNICO <> 'CC3_FILIAL+CC3_COD+CC3_DESC' .Or. SX2->X2_DISPLAY <> 'CC3_FILIAL+CC3_COD+CC3_DESC'))   
	RecLock("SX2",.F.)
	SX2->X2_UNICO := 'CC3_FILIAL+CC3_COD+CC3_DESC'
	SX2->X2_DISPLAY := 'CC3_FILIAL+CC3_COD+CC3_DESC'
	MsUnLock()
	aAdd(aArqUpd,"CC3")
EndIf

If SX2->(dbSeek("CC5"))
	If Empty(SX2->X2_UNICO) .Or. Alltrim(SX2->X2_UNICO) <> 'CC5_FILIAL+CC5_TIPO+CC5_CODIGO+DTOS(CC5_DTINIC)+DTOS(CC5_DTFINA)'
		RecLock("SX2",.F.)
		SX2->X2_UNICO := 'CC5_FILIAL+CC5_TIPO+CC5_CODIGO+DTOS(CC5_DTINIC)+DTOS(CC5_DTFINA)'
		MsUnLock()
		
		aAdd(aArqUpd,"CC5")
	EndIf
EndIf

If SX2->(dbSeek("CD5"))
	If Empty(SX2->X2_UNICO) .Or. Alltrim(SX2->X2_UNICO) <> 'CD5_FILIAL+CD5_DOC+CD5_SERIE+CD5_FORNEC+CD5_LOJA+CD5_DOCIMP+STR(CD5_ALPIS,5,2)+STR(CD5_ALCOF,5,2)+CD5_NADIC+CD5_ITEM'
		RecLock("SX2",.F.)
		SX2->X2_UNICO := 'CD5_FILIAL+CD5_DOC+CD5_SERIE+CD5_FORNEC+CD5_LOJA+CD5_DOCIMP+STR(CD5_ALPIS,5,2)+STR(CD5_ALCOF,5,2)+CD5_NADIC+CD5_ITEM'
		MsUnLock()
		
		aAdd(aArqUpd,"CD5")
	EndIf
EndIf

If SX2->(dbSeek("CD6"))
	If Empty(SX2->X2_UNICO) .Or. Alltrim(SX2->X2_UNICO) <> 'CD6_FILIAL+CD6_TPMOV+CD6_SERIE+CD6_DOC+CD6_CLIFOR+CD6_LOJA+CD6_ITEM+CD6_COD+CD6_PLACA+CD6_TANQUE'
		RecLock("SX2",.F.)
		SX2->X2_UNICO := 'CD6_FILIAL+CD6_TPMOV+CD6_SERIE+CD6_DOC+CD6_CLIFOR+CD6_LOJA+CD6_ITEM+CD6_COD+CD6_PLACA+CD6_TANQUE'
		MsUnLock()
		aAdd(aArqUpd,"CD6")
	EndIf
EndIf

If SX2->(dbSeek("CLI"))
	If Empty(SX2->X2_UNICO) .Or. Alltrim(SX2->X2_UNICO) <> 'CLI_FILIAL+CLI_TIPO+CLI_UF+CLI_CODMUN+CLI_FORNEC+CLI_LOJAF+CLI_CODISS'
		RecLock("SX2",.F.)
		SX2->X2_UNICO := 'CLI_FILIAL+CLI_TIPO+CLI_UF+CLI_CODMUN+CLI_FORNEC+CLI_LOJAF+CLI_CODISS'
		MsUnLock()
		aAdd(aArqUpd,"CLI")
	EndIf
EndIf
If SX2->(dbSeek("CLY"))
	If Empty(SX2->X2_UNICO) .Or. Alltrim(SX2->X2_UNICO) <> 'CLY_FILIAL+CLY_TIPO+CLY_CLASSE+CLY_COD+CLY_GRUPO'
		RecLock("SX2",.F.)
		SX2->X2_UNICO := 'CLY_FILIAL+CLY_TIPO+CLY_CLASSE+CLY_COD+CLY_GRUPO'
		MsUnLock()
		aAdd(aArqUpd,"CLY")
	EndIf
EndIf
If SX2->(dbSeek("CDM"))
	If Empty(SX2->X2_UNICO) .Or. Alltrim(SX2->X2_UNICO) <> 'CDM_FILIAL+CDM_DOCSAI+CDM_SERIES+CDM_CLIENT+CDM_LJCLI+CDM_ITSAI+CDM_DOCENT+CDM_SERIEE+CDM_FORNEC+CDM_LJFOR+CDM_ITENT+CDM_PRODUT+CDM_NSEQE+CDM_TIPO'
		RecLock("SX2",.F.)
		SX2->X2_UNICO := 'CDM_FILIAL+CDM_DOCSAI+CDM_SERIES+CDM_CLIENT+CDM_LJCLI+CDM_ITSAI+CDM_DOCENT+CDM_SERIEE+CDM_FORNEC+CDM_LJFOR+CDM_ITENT+CDM_PRODUT+CDM_NSEQE+CDM_TIPO'
		MsUnLock()
		aAdd(aArqUpd,"CDM")
	EndIf
EndIf

If SX2->(dbSeek("CDU"))
	If Empty(SX2->X2_UNICO) .Or. Alltrim(SX2->X2_UNICO) <> 'CDU_FILIAL+CDU_PERIOD+CDU_FICHA+CDU_PRODUT'
		RecLock("SX2",.F.)
		SX2->X2_UNICO := 'CDU_FILIAL+CDU_PERIOD+CDU_FICHA+CDU_PRODUT'
		MsUnLock()
		aAdd(aArqUpd,"CDU")
	EndIf
EndIf

If SX2->(dbSeek("CF6"))
	If !Empty(SX2->X2_UNICO) .And. Alltrim(SX2->X2_UNICO) <> 'CF6_FILIAL+CF6_CLIFOR+CF6_LOJA+CF6_SERIE+CF6_NUMDOC+CF6_TIPONF+CF6_ITEM+CF6_CFOP+CF6_NATBCC'
		RecLock("SX2",.F.)
		SX2->X2_UNICO := 'CF6_FILIAL+CF6_CLIFOR+CF6_LOJA+CF6_SERIE+CF6_NUMDOC+CF6_TIPONF+CF6_ITEM+CF6_CFOP+CF6_NATBCC'
		MsUnLock()
		aAdd(aArqUpd,"CF6")
	EndIf
EndIf

If SX2->(dbSeek("SFM"))
	If Empty(SX2->X2_UNICO) .Or. Alltrim(SX2->X2_UNICO) <> 'FM_FILIAL+FM_TIPO+FM_PRODUTO+FM_CLIENTE+FM_LOJACLI+FM_FORNECE+FM_LOJAFOR+FM_EST+FM_GRTRIB+FM_GRPROD+FM_POSIPI+FM_TE+FM_TS+FM_GRPTI+FM_TIPOCLI'
		RecLock("SX2",.F.)
		SX2->X2_UNICO := 'FM_FILIAL+FM_TIPO+FM_PRODUTO+FM_CLIENTE+FM_LOJACLI+FM_FORNECE+FM_LOJAFOR+FM_EST+FM_GRTRIB+FM_GRPROD+FM_POSIPI+FM_TE+FM_TS+FM_GRPTI+FM_TIPOCLI'
		MsUnLock()
		aAdd(aArqUpd,"SFM")
	EndIf
EndIf

If SX2->(dbSeek("SFV")) .And. AllTrim(SX2->X2_NOME)<>"Controle de Retenção de PIS"
	RecLock("SX2",.F.)
	SX2->X2_NOME	:=	"Controle de Retenção de PIS"
	SX2->X2_NOMESPA	:=	"Controle de Retenção de PIS"
	SX2->X2_NOMEENG	:=	"Controle de Retenção de PIS"
	SX2->X2_MODO	:=	"C"
	SX2->X2_ROTINA	:=	""
	SX2->X2_UNICO	:=	""
	SX2->X2_MODOUN	:=	"C"
	SX2->X2_MODOEMP	:=	"C"
	SX2->X2_DISPLAY	:=	""
	MsUnLock()
EndIf

If SX2->(dbSeek("CCY"))
	If Empty(SX2->X2_UNICO) .Or. Alltrim(SX2->X2_UNICO) <> 'CCY_FILIAL+CCY_PERIOD+CCY_ANO+CCY_MES+CCY_COD+CCY_ORICRE+CCY_CNPJ+CCY_CONSOL'
		RecLock("SX2",.F.)
		SX2->X2_UNICO := 'CCY_FILIAL+CCY_PERIOD+CCY_ANO+CCY_MES+CCY_COD+CCY_ORICRE+CCY_CNPJ+CCY_CONSOL'
		MsUnLock()
		aAdd(aArqUpd,"CCY")
	EndIf
EndIf

If SX2->(dbSeek("CCW"))
	If Empty(SX2->X2_UNICO) .Or. Alltrim(SX2->X2_UNICO) <> 'CCW_FILIAL+CCW_PERIOD+CCW_ANO+CCW_MES+CCW_COD+CCW_ORICRE+CCW_CNPJ+CCW_CONSOL'
		RecLock("SX2",.F.)
		SX2->X2_UNICO := 'CCW_FILIAL+CCW_PERIOD+CCW_ANO+CCW_MES+CCW_COD+CCW_ORICRE+CCW_CNPJ+CCW_CONSOL'
		MsUnLock()
		aAdd(aArqUpd,"CCW")
	EndIf
EndIf

If SX2->(dbSeek("CCZ"))
	If Empty(SX2->X2_UNICO) .Or. Alltrim(SX2->X2_UNICO) <> 'CCZ_FILIAL+CCZ_TABELA+CCZ_COD+CCZ_GRUPO+DTOS(CCZ_DTFIM)'
		RecLock("SX2",.F.)
		SX2->X2_UNICO := 'CCZ_FILIAL+CCZ_TABELA+CCZ_COD+CCZ_GRUPO+DTOS(CCZ_DTFIM)'
		MsUnLock()
		aAdd(aArqUpd,"CCZ")
	EndIf
EndIf

If SX2->(dbSeek("CCX"))
	If !Empty(SX2->X2_UNICO)
		RecLock("SX2",.F.)
		SX2->X2_UNICO := ''
		MsUnLock()
		aAdd(aArqUpd,"CCX")
	EndIf
EndIf

If SX2->(dbSeek("CF3"))
	If  Alltrim(SX2->X2_UNICO) <> 'CF3_FILIAL+DTOS(CF3_PERORI)+CF3_PERUTI+CF3_REGIME+CF3_ORIGEM+CF3_NFORI+CF3_NFDEV'
		RecLock("SX2",.F.)
		SX2->X2_UNICO :=  'CF3_FILIAL+DTOS(CF3_PERORI)+CF3_PERUTI+CF3_REGIME+CF3_ORIGEM+CF3_NFORI+CF3_NFDEV'
		MsUnLock()
		aAdd(aArqUpd,"CF3")
	EndIf
EndIf

If SX2->(dbSeek("CDL"))
	If Empty(X2_UNICO) .Or. Alltrim(X2_UNICO) <> "CDL_FILIAL+CDL_DOC+CDL_SERIE+CDL_CLIENT+CDL_LOJA+CDL_NUMDE+CDL_DOCORI+CDL_SERORI+CDL_FORNEC+CDL_LOJFOR+CDL_NRREG+CDL_ITEMNF+CDL_NRMEMO"
		RecLock("SX2",.F.)
		X2_UNICO := "CDL_FILIAL+CDL_DOC+CDL_SERIE+CDL_CLIENT+CDL_LOJA+CDL_NUMDE+CDL_DOCORI+CDL_SERORI+CDL_FORNEC+CDL_LOJFOR+CDL_NRREG+CDL_ITEMNF+CDL_NRMEMO"
		MsUnLock()
		AADD(aArqUpd,"CDL")
	EndIf
EndIf

If SX2->(dbSeek("CF9"))
	If Empty(X2_UNICO) .Or. Alltrim(X2_UNICO) <> "CF9_FILIAL+CF9_CODBCC+DTOS(CF9_PERING)+CF9_CSTPIS+Str(CF9_ALQPIS)+CF9_CSTCOF+Str(CF9_ALQCOF)+CF9_CODCTA"
		RecLock("SX2",.F.)
		X2_UNICO := "CF9_FILIAL+CF9_CODBCC+DTOS(CF9_PERING)+CF9_CSTPIS+Str(CF9_ALQPIS)+CF9_CSTCOF+Str(CF9_ALQCOF)+CF9_CODCTA"
		MsUnLock()
	EndIf
Endif

If SX2->(dbSeek("CF5"))
	If Empty(X2_UNICO) .Or. Alltrim(X2_UNICO) <> "CF5_FILIAL+CF5_CODIGO+CF5_INDAJU+CF5_PISCOF+CF5_CODAJU+DTOS(CF5_DTREF)+CF5_CODCRE"
		RecLock("SX2",.F.)
		X2_UNICO := "CF5_FILIAL+CF5_CODIGO+CF5_INDAJU+CF5_PISCOF+CF5_CODAJU+DTOS(CF5_DTREF)+CF5_CODCRE"
		MsUnLock()
	EndIf
Endif

If SX2->(dbSeek("CFC"))
	If  Alltrim(X2_UNICO) <> "CFC_FILIAL+CFC_UFORIG+CFC_UFDEST+CFC_CODPRD" .OR. Alltrim(X2_NOME) <> "UFxUF" 
		RecLock("SX2",.F.)
		X2_UNICO := "CFC_FILIAL+CFC_UFORIG+CFC_UFDEST+CFC_CODPRD"
		X2_NOME	:= "UFxUF"
		X2_MODO		:= "E"
		X2_MODOUN	:= "E"
		X2_MODOEMP	:= "E"				
		MsUnLock()
		AADD(aArqUpd,"CFC")
	EndIf
Endif

If SX2->(dbSeek("SFV"))
	If Alltrim(SX2->X2_UNICO) <> ''
		RecLock("SX2",.F.)
		SX2->X2_UNICO := ''
		MsUnLock()		
		aAdd(aArqUpd,"SFV")
	EndIf
EndIf

If SX2->(dbSeek("SFW"))
	If Alltrim(SX2->X2_UNICO) <> ''
		RecLock("SX2",.F.)
		SX2->X2_UNICO := ''
		MsUnLock()		
		aAdd(aArqUpd,"SFW")
	EndIf
EndIf

If SX2->(dbSeek("CDV")) .And. Alltrim(SX2->X2_UNICO) <> 'CDV_FILIAL+CDV_PERIOD+CDV_CODAJU+CDV_LIVRO+CDV_DOC+CDV_SERIE+CDV_CLIFOR+CDV_LOJA'
	RecLock("SX2",.F.) 
	SX2->X2_UNICO := 'CDV_FILIAL+CDV_PERIOD+CDV_CODAJU+CDV_LIVRO+CDV_DOC+CDV_SERIE+CDV_CLIFOR+CDV_LOJA'
	MsUnLock()
	aAdd(aArqUpd,"CDV")
EndIf

If SX2->(dbSeek("CCZ")) .And. AllTrim(SX2->X2_MODO) <> "C"
	RecLock("SX2",.F.)
	SX2->X2_MODO :=	"C"
	SX2->X2_MODOUN :=	"C"
	SX2->X2_MODOEMP := "C"
	MsUnlock()
	aAdd(aArqUpd,"CCZ")
EndIf

If SX2->(dbSeek("CKR"))
	If Alltrim(X2_UNICO) <> "CKR_FILIAL+dTos(CKR_PER)+CKR_TRIB+CKR_CONSOL"
		RecLock("SX2",.F.)
		X2_UNICO := "CKR_FILIAL+dTos(CKR_PER)+CKR_TRIB+CKR_CONSOL"
		MsUnLock()
	EndIf
Endif

If SX2->(dbSeek("CF4"))
	If Alltrim(X2_UNICO) <> "CF4_FILIAL+CF4_FLORIG+DTOS(CF4_DATAE)+CF4_TIPMOV+CF4_SERIE+CF4_NOTA+CF4_CLIFOR+CF4_LOJA+CF4_ITEM"
		RecLock("SX2",.F.)
		X2_UNICO := "CF4_FILIAL+CF4_FLORIG+DTOS(CF4_DATAE)+CF4_TIPMOV+CF4_SERIE+CF4_NOTA+CF4_CLIFOR+CF4_LOJA+CF4_ITEM"
		MsUnLock()
	EndIf
Endif
If SX2->(dbSeek("CKS"))
	If Alltrim(X2_UNICO) <> "CKS_FILIAL+DTOS(CKS_PER)+CKS_CHV+CKS_CONSOL"
		RecLock("SX2",.F.)
		X2_UNICO := "CKS_FILIAL+DTOS(CKS_PER)+CKS_CHV+CKS_CONSOL"
		MsUnLock()
	EndIf
Endif

If SX2->(dbSeek("CL8"))
	If Alltrim(X2_UNICO) <> "CL8_FILIAL+DTOS(CL8_PER)+CL8_CHV+CL8_INDCRE+CL8_CODBCC+CL8_CST+CL8_CONSOL"
		RecLock("SX2",.F.)
		X2_UNICO := "CL8_FILIAL+DTOS(CL8_PER)+CL8_CHV+CL8_INDCRE+CL8_CODBCC+CL8_CST+CL8_CONSOL"
		MsUnLock()
	EndIf
Endif

If SX2->(dbSeek("CL9"))
	If Alltrim(X2_UNICO) <> "CL9_FILIAL+DTOS(CL9_PER)+CL9_CHV+CL9_CODBCC+CL9_CST+CL9_PAUTA+CL9_CONSOL"
		RecLock("SX2",.F.)
		X2_UNICO := "CL9_FILIAL+DTOS(CL9_PER)+CL9_CHV+CL9_CODBCC+CL9_CST+CL9_PAUTA+CL9_CONSOL"
		MsUnLock()
	EndIf
Endif

If SX2->(dbSeek("CLA"))
	If Alltrim(X2_UNICO) <> "CLA_FILIAL+CLA_CHV+CLA_TPAJU+CLA_COD+CLA_NUM+DTOS(CLA_DTREF)+CLA_ID+CLA_CONSOL"
		RecLock("SX2",.F.)
		X2_UNICO := "CLA_FILIAL+CLA_CHV+CLA_TPAJU+CLA_COD+CLA_NUM+DTOS(CLA_DTREF)+CLA_ID+CLA_CONSOL"
		MsUnLock()
	EndIf
Endif

If SX2->(dbSeek("CKT"))
	If Alltrim(X2_UNICO) <> "CKT_FILIAL+DTOS(CKT_PER)+CKT_TRIB+CKT_CST+CKT_CODNAT+CKT_CONTA+CKT_CONSOL+CKT_ORIGEM"
		RecLock("SX2",.F.)
		X2_UNICO := "CKT_FILIAL+DTOS(CKT_PER)+CKT_TRIB+CKT_CST+CKT_CODNAT+CKT_CONTA+CKT_CONSOL+CKT_ORIGEM"
		MsUnLock()
	EndIf
Endif


If SX2->(dbSeek("CKV"))
	If Alltrim(X2_UNICO) <> "CKV_FILIAL+DTOS(CKV_PER)+CKV_COD+CKV_CONSOL"
		RecLock("SX2",.F.)
		X2_UNICO := "CKV_FILIAL+DTOS(CKV_PER)+CKV_COD+CKV_CONSOL"
		MsUnLock()
	EndIf
Endif

If SX2->(dbSeek("CKU"))
	If Alltrim(X2_UNICO) <> "CKU_FILIAL+ DTOS(CKU_PER)+CKU_CONSOL+CKU_ORIGEM"
		RecLock("SX2",.F.)
		X2_UNICO := "CKU_FILIAL+ DTOS(CKU_PER)+CKU_CONSOL+CKU_ORIGEM"
		MsUnLock()
	EndIf
Endif


If SX2->(dbSeek("CL0"))
	If Alltrim(X2_UNICO) <> "CL0_FILIAL+ DTOS(CL0_PER)+CL0_CST+CL0_CONSOL+CL0_ORIGEM"
		RecLock("SX2",.F.)
		X2_UNICO := "CL0_FILIAL+ DTOS(CL0_PER)+CL0_CST+CL0_CONSOL+CL0_ORIGEM"
		MsUnLock()
	EndIf
Endif


If SX2->(dbSeek("CL3"))
	If Alltrim(X2_UNICO) <> "CL3_FILIAL+DTOS(CL3_PER)+CL3_TRIB+CL3_CODREC+CL3_CONSOL"
		RecLock("SX2",.F.)
		X2_UNICO := "CL3_FILIAL+DTOS(CL3_PER)+CL3_TRIB+CL3_CODREC+CL3_CONSOL"
		MsUnLock()
	EndIf
Endif


If SX2->(dbSeek("CKZ"))
	If Alltrim(X2_UNICO) <> "CKZ_FILIAL+DTOS(CKZ_PER)+CKZ_ID+CKZ_REGIME+CKZ_CONSOL"
		RecLock("SX2",.F.)
		X2_UNICO := "CKZ_FILIAL+DTOS(CKZ_PER)+CKZ_ID+CKZ_REGIME+CKZ_CONSOL"
		MsUnLock()
	EndIf
Endif


If SX2->(dbSeek("CKV"))
	If Alltrim(X2_UNICO) <> "CKV_FILIAL+DTOS(CKV_PER)+CKV_COD+CKV_CONSOL"
		RecLock("SX2",.F.)
		X2_UNICO := "CKV_FILIAL+DTOS(CKV_PER)+CKV_COD+CKV_CONSOL"
		MsUnLock()
	EndIf
Endif

If SX2->(dbSeek("CKW"))
	If Alltrim(X2_UNICO) <> "CKW_FILIAL+DTOS(CKW_PER)+CKW_TPAJU+CKW_CODREC+CKW_CODAJU+CKW_NUM+DTOS(CKW_DTREF)+CKW_CONSOL"
		RecLock("SX2",.F.)
		X2_UNICO := "CKW_FILIAL+DTOS(CKW_PER)+CKW_TPAJU+CKW_CODREC+CKW_CODAJU+CKW_NUM+DTOS(CKW_DTREF)+CKW_CONSOL"
		MsUnLock()
	EndIf
Endif

If SX2->(dbSeek("CKX"))
	If Alltrim(X2_UNICO) <> "CKX_FILIAL+DTOS(CKX_PER)+CKX_CODATI+CKX_CODREC+STR(CKX_ALIQ)+CKX_SALDO"
		RecLock("SX2",.F.)
		X2_UNICO := "CKX_FILIAL+DTOS(CKX_PER)+CKX_CODATI+CKX_CODREC+STR(CKX_ALIQ)+CKX_SALDO"
		MsUnLock()
	EndIf
Endif


If SX2->(dbSeek("CDN"))
	If Alltrim(X2_UNICO) <> "CDN_FILIAL+CDN_CODISS+CDN_PROD"
		RecLock("SX2",.F.)
		X2_UNICO := "CDN_FILIAL+CDN_CODISS+CDN_PROD"
		MsUnLock()
		aAdd(aArqUpd,"CDN")
	EndIf
Endif


If SX2->(dbSeek("CLZ"))
	If Alltrim(X2_NOME) <> "Tipo de Docto. Interno CAT83"
		RecLock("SX2",.F.)
		X2_NOME := "Tipo de Docto. Interno CAT83"
		MsUnLock()
	EndIf
Endif

If SX2->(dbSeek("CFF"))
	If Alltrim(X2_UNICO) <> "CFF_FILIAL+CFF_NUMDOC+CFF_SERIE+CFF_CLIFOR+CFF_LOJA+CFF_CODLEG+CFF_CODIGO+CFF_ANEXO+CFF_ART+CFF_INC+CFF_ALIN+CFF_PRG+CFF_ITM+CFF_LTR+CFF_ITEMNF"
		RecLock("SX2",.F.)
		X2_UNICO := "CFF_FILIAL+CFF_NUMDOC+CFF_SERIE+CFF_CLIFOR+CFF_LOJA+CFF_CODLEG+CFF_CODIGO+CFF_ANEXO+CFF_ART+CFF_INC+CFF_ALIN+CFF_PRG+CFF_ITM+CFF_LTR+CFF_ITEMNF"
		MsUnLock()
		aAdd(aArqUpd,"CFF")
	EndIf
Endif

If SX2->(dbSeek("CL4")) .AND. Alltrim(X2_UNICO) <> "CL4_FILIAL+CL4_CHV+CL4_ID+CL4_IDCLA"
	RecLock("SX2",.F.)
	X2_UNICO := "CL4_FILIAL+CL4_CHV+CL4_ID+CL4_IDCLA"
	MsUnLock()
	aAdd(aArqUpd,"CL4")
EndIF

If SX2->(dbSeek("F0D")) .AND. Alltrim(X2_UNICO) <> "F0D_FILIAL+F0D_CODPRD+DTOS(F0D_DTINIP)+DTOS(F0D_DTFIMP)"
	RecLock("SX2",.F.)
	X2_UNICO := "F0D_FILIAL+F0D_CODPRD+DTOS(F0D_DTINIP)+DTOS(F0D_DTFIMP)"
	MsUnLock()
	aAdd(aArqUpd,"F0D")
EndIF

If SX2->(dbSeek("CD0")) .AND. Alltrim(X2_UNICO) <> "CD0_FILIAL+CD0_TPMOV+CD0_SERIE+CD0_DOC+CD0_CLIFOR+CD0_LOJA+CD0_ITEM+CD0_COD+CD0_DOCENT+CD0_SERENT+CD0_ESPECI+CD0_FORNE+CD0_LOJENT+CD0_ID"
	RecLock("SX2",.F.)
	X2_UNICO := "CD0_FILIAL+CD0_TPMOV+CD0_SERIE+CD0_DOC+CD0_CLIFOR+CD0_LOJA+CD0_ITEM+CD0_COD+CD0_DOCENT+CD0_SERENT+CD0_ESPECI+CD0_FORNE+CD0_LOJENT+CD0_ID"
	MsUnLock()
	aAdd(aArqUpd,"CD0")
EndIF

If SX2->(dbSeek("F0Q")) .AND. Alltrim(X2_UNICO) <> "F0Q_FILIAL+DTOS(F0Q_DTFECH)+F0Q_CODIGO+F0Q_MOTINV+F0Q_ID"
	RecLock("SX2",.F.)
	X2_UNICO := "F0Q_FILIAL+DTOS(F0Q_DTFECH)+F0Q_CODIGO+F0Q_MOTINV+F0Q_ID"
	MsUnLock()
	aAdd(aArqUpd,"F0Q")
EndIF

AADD(aSX2,{"CE1","ALIQUOTAS DO ISS","ALIQUOTAS DO ISS","ALIQUOTAS DO ISS",														"E","","CE1_FILIAL+CE1_CODISS+CE1_ESTISS+CE1_CMUISS+CE1_PROISS","E","E",""})
AADD(aSX2,{"CE2","ENTRADAS X SAIDAS","ENTRADAS X SAIDAS","ENTRADAS X SAIDAS",													"E","","CE2_FILIAL+CE2_NUMPV+CE2_DOCNF+CE2_SERINF+CE2_ITEMNF+CE2_CODNF+CE2_FORNNF+CE2_LOJANF+CE2_NUMSEQ","E","E",""})
aAdd(aSX2,{"CC6","Ajustes da Apuração de ICMS","Ajustes da Apuração de ICMS","Ajustes da Apuração de ICMS",		   				"E","","","E","E",""})
aAdd(aSX2,{"CC9","Reflexo na Apuração de ICMS","Reflexo na Apuração de ICMS","Reflexo na Apuração de ICMS",						"C","","","C","C",""})
aAdd(aSX2,{"CCA","Tipo de Apuração de ICMS","Tipo de Apuração de ICMS","Tipo de Apuração de ICMS",									"C","","","C","C",""})
aAdd(aSX2,{"CCB","Responsabilidade do ICMS","Responsabilidade do ICMS","Responsabilidade do ICMS",									"C","","","C","C",""})
aAdd(aSX2,{"CCC","Influência no recolhimento","Influência no recolhimento","Influência no recolhimento",							"C","","","C","C",""})
aAdd(aSX2,{"CCD","Origem da tributação","Origem da tributação","Origem da tributação",												"C","","","C","C",""})
aAdd(aSX2,{"CCE","Informações complementares","Informações complementares","Informações complementares",							"E","","","E","E",""})
aAdd(aSX2,{"CCF","Processos referenciados","Processos referenciados","Processos referenciados",					   				"E","","","E","E",""})
aAdd(aSX2,{"CCQ","Codigo do Serviço","Codigo do Serviço","Codigo do Serviço",														"C","","","C","C",""})
aAdd(aSX2,{"CCZ","Natureza da Receita","Natureza da Receita","Natureza da Receita",												"C","","","C","C",""})
aAdd(aSX2,{"CCY","Controle de Credito de PIS","Controle de Credito de PIS","Controle de Credito de PIS",							"C","","","C","C",""})
aAdd(aSX2,{"CCW","Controle de Credito de COF","Controle de Credito de COF","Controle de Credito de COF",							"C","","","C","C",""})
aAdd(aSX2,{"SFV","Controle de Retenção de PIS","Controle de Retenção de PIS","Controle de Retenção de PIS",		   				"C","","","C","C",""})
aAdd(aSX2,{"SFW","Controle de Retenção de COF","Controle de Retenção de COF","Controle de Retenção de COF",						"C","","","C","C",""})
aAdd(aSX2,{"CCX","Apuracao PIS/COFINS","Apuracao PIS/COFINS","Apuracao PIS/COFINS",								   				"E","","","E","E",""})
aAdd(aSX2,{"CD0","Compl. da NF de Ressarcimento","Compl. da NF de Ressarcimento","Compl. da NF de Ressarcimento",					"E","","CD0_FILIAL+CD0_TPMOV+CD0_SERIE+CD0_DOC+CD0_CLIFOR+CD0_LOJA+CD0_ITEM+CD0_COD+CD0_DOCENT+CD0_SERENT+CD0_ESPECI+CD0_FORNE+CD0_LOJENT+CD0_ID","E","E",""})
aAdd(aSX2,{"CC2","Tabela de Municipios IBGE","Archivo de Municipios","Registration of Cities",										"C","","","C","C",""})
aAdd(aSX2,{"CDM","Saldos Credito ICMS Nao Destacado ","Saldos Credito ICMS Nao Destacado","Saldos Credito ICMS Nao Destacado",		"E","","CDM_FILIAL+CDM_DOCENT+CDM_SERIEE+CDM_FORNEC+CDM_LJFOR+CDM_ITENT+CDM_PRODUT+CDM_NSEQE+CDM_TIPO","E","E",""})
aAdd(aSX2,{"CDU","Saldo Cred ICMS CAT83/09","Saldo Cred ICMS CAT83/09","Saldo Cred ICMS CAT83/09",									"E","","CDU_FILIAL+CDU_PERIOD+CDU_FICHA+CDU_PRODUT","E","E",""})
aAdd(aSX2,{"CDZ","Cod. de lancamento Cat83","Cod. de lancamento Cat83","Cod. de lancamento Cat83",									"C","","CDZ_FILIAL+CDZ_CODLAN","C","C",""})
aAdd(aSX2,{"CDW","Apuracao CAT83/09","Apuracao CAT83/09","Apuracao CAT83/09",														"E","","CDW_FILIAL+CDW_PERIOD+CDW_FICHA+CDW_PRODUT+CDW_CODLAN","E","E",""})
aAdd(aSX2,{"CCU","Ficha Cat83","Ficha Cat83","Ficha Cat83",															   			"C","","CCU_FILIAL+CCU_FICHA+CCU_CODLAN","C","C",""})
aAdd(aSX2,{"CCV","Enquadramento Legal(Cat83)","Enquadramento Legal(Cat83)","Enquadramento Legal(Cat83)",							"C","","CCV_FILIAL+CCV_CODLEG","C","C",""})
aAdd(aSX2,{"CDV","Informações adicionais da Apuração","Informações adicionais da Apuração","Informações adicionais da Apuração",	"E","","CDV_FILIAL+CDV_PERIOD+CDV_CODAJU+CDV_LIVRO+CDV_DOC+CDV_SERIE+CDV_CLIFOR+CDV_LOJA","E","E",""})
aAdd(aSX2,{"CDY","Cód.Inf.Adicionais da Apuração","Cód.Inf.Adicionais da Apuração","Cód.Inf.Adicionais da Apuração",   			"E","","CDY_FILIAL+CDY_CODAJU","E","E",""})
aAdd(aSX2,{"CE3","Cabecalho Solicitacao RECOPI","Cabecalho Solicitacao RECOPI","Cabecalho Solicitacao RECOPI",  					"E","","","E","E",""})
aAdd(aSX2,{"CE4","Itens Solicitacao RECOPI","Itens Solicitacao RECOPI","Itens Solicitacao RECOPI",                					"E","","","E","E",""})
aAdd(aSX2,{"CE5","Contr. de Cred. Fiscais","Contr. de Cred. Fiscais","Contr. de Cred. Fiscais",									"E","","","E","E",""})
aAdd(aSX2,{"CE6","Saldo de Cred. Fiscais","Saldo de Cred. Fiscais","Saldo de Cred. Fiscais",										"E","","","E","E",""})
aAdd(aSX2,{"CE7","Tipo de Utiliz. Crédito","Tipo de Utiliz. Crédito","Tipo de Utiliz. Crédito",						   			"C","","","C","C",""})
aAdd(aSX2,{"CE9","EXCLUSOES PIS\COF SOCIE. COOPE","EXCLUSOES PIS\COF SOCIE. COOPE","EXCLUSOES PIS\COF SOCIE. COOPE",				"C","","CE9_FILIAL+CE9_PER+CE9_CODIGO+STR(CE9_ALQPIS)+STR(CE9_ALQCOF)","C","C",""})
aAdd(aSX2,{"CF2","Deduções PIS COFINS","Deduções PIS COFINS","Deduções PIS COFINS",												"E","","CF2_FILIAL+CF2_PER+CF2_ORIDED+CF2_INDNAT+CF2_CNPJ","E","E",""})
aAdd(aSX2,{"CF3","Controle de Deduções PIS COFINS","Controle de Deduções PIS COFINS","Controle de Deduções PIS COFINS",			"C","","CF3_FILIAL+DTOS(CF3_PERORI)+CF3_PERUTI+CF3_REGIME+CF3_ORIGEM+CF3_NFORI+CF3_NFDEV","C","C",""})
aAdd(aSX2,{"CF4","Controle Notas Canceladas","Controle Notas Canceladas","Controle Notas Canceladas",								"C","","CF4_FILIAL+CF4_FLORIG+DTOS(CF4_DATAE)+CF4_TIPMOV+CF4_SERIE+CF4_NOTA+CF4_CLIFOR+CF4_LOJA+CF4_ITEM","C","C",""})
aAdd(aSX2,{"CF5","Ajuste Credito PIS/COFINS","Ajuste Credito PIS/COFINS","Ajuste Credito PIS/COFINS",								"C","","CF5_FILIAL+CF5_CODIGO+CF5_INDAJU+CF5_PISCOF+CF5_CODAJU+DTOS(CF5_DTREF)+CF5_CODCRE","C","C",""})
AADD(aSX2,{"CF6","Credito Exte. PIS/COFINS","Credito Exte. PIS/COFINS","Credito Exte. PIS/COFINS",									"C","","","C","C",""})
AADD(aSX2,{"CF7","Ajustes P.C. Contr/Difer","Ajustes P.C. Contr/Difer","Ajustes P.C. Contr/Difer",									"E","","CF7_FILIAL+CF7_PER+CF7_PROJET+CF7_TPREG","E","E",""})
AADD(aSX2,{"CF8","Demais Docs. PIS COFINS","Demais Docs. PIS COFINS","Demais Docs. PIS COFINS",									"E","","CF8_FILIAL+CF8_CODIGO","E","E",""})
AADD(aSX2,{"CF9","Estoque de Abertura","Estoque de Abertura","Estoque de Abertura",												"E","","CF9_FILIAL+CF9_CODBCC+DTOS(CF9_PERING)+CF9_CSTPIS+Str(CF9_ALQPIS)+CF9_CSTCOF+Str(CF9_ALQCOF)+CF9_CODCTA","E","E",""})
AADD(aSX2,{"CG1","Contribuicao Previdenciaria","Contribuicao Previdenciaria","Contribuicao Previdenciaria",						"E","","CG1_FILIAL+CG1_CODIGO+DtoS(CG1_DTFIM)","C","C",""})
AADD(aSX2,{"CE0","Reflexo Lancamento NF","Reflexo Lancamento NF","Reflexo Lancamento NF",											"E","","CE0_FILIAL+CE0_CODIGO","E","E",""})
AADD(aSX2,{"CG4","Comp/Res PisCofins","Comp/Res PisCofins","Comp/Res PisCofins",												"C","","CG4_FILIAL+CG4_PISCOF+CG4_PER+CG4_PERORI+CG4_COD","C","C",""})
AADD(aSX2,{"CF0","Movimentacao Demais Documentos","Movimentacao Demais Documentos","Movimentacao Demais Documentos",				"E","","CF0_FILIAL+CF0_CODIGO+CF0_SEQ","E","E",""})
AADD(aSX2,{"CFA","Informacoes Adic. Diferimento","Informacoes Adic. Diferimento","Informacoes Adic. Diferimento",					"E","","CFA_FILIAL+CFA_PERAPU+CFA_TPCON+CFA_CODCON+CFA_CNPJ+STR(CFA_ALIQ)+CFA_CODCRE","E","E",""})
AADD(aSX2,{"CFB","Contrib. Diferida Period. Ant.","Contrib. Diferida Period. Ant.","Contrib. Diferida Period. Ant.",				"E","","CFB_FILIAL+CFB_PERAPU+CFB_TPCON+CFB_CODCON+CFB_PERDIF+DTOS(CFB_DTPGTO)+STR(CFB_ALIQ)+CFB_NATCRE","E","E",""})
AADD(aSX2,{"CD1","Natureza da Operacao/Prestacao","Natureza da Operacao/Prestacao","Natureza da Operacao/Prestacao",				"C","","CD1_FILIAL+CD1_CODNAT","C","C",""})
AADD(aSX2,{"CFD","Ficha de Conteudo de Import","Ficha de Conteudo de Import","Ficha de Conteudo de Import",							"E","","CFD_FILIAL+CFD_PERCAL+CFD_PERVEN+CFD_COD+CFD_OP+CFD_FILOP","E","E",""})
AADD(aSX2,{"SA8","Pré-Apuração FCI","Pré-Apuração FCI","Pré-Apuração FCI","E","","A8_FILIAL+A8_COD+A8_PERIOD","E","E",""})
AADD(aSX2,{"CG7","Diferimento Créd. PIS e COFINS","Diferimento Crédito PIS e COFINS","Diferimento Crédito PIS e COFINS","E","","CG7_FILIAL+CG7_PER+CG7_PROJ+CG7_CODCRE+CG7_TRIB+STR(CG7_ALIQ)","E","E",""})
AADD(aSX2,{"CG8","REMAS - Rio de Janeiro","REMAS - Rio de Janeiro","REMAS - Rio de Janeiro",;
"E","","CG8_FILIAL+CG8_NUMDOC+CG8_SERIE+CG8_FORNEC+CG8_LOJA","E","E",""})
AADD(aSX2,{"CG9","Tabela IBPT - LC116","Tabela IBPT - LC116","Tabela IBPT - LC116","C","","CG9_FILIAL+CG9_CODIGO+CG9_EX+DTOS(CG9_VALIDA)","C","C",""})
AADD(aSX2,{"CGA","Carga Tributária","Carga Tributária","Carga Tributária",;
"E","","CGA_FILIAL+CGA_NCM+CGA_EXNCM+CGA_CODISS+CGA_UF+CGA_CODMUN+CGA_CODPRO","E","E","E"})
AADD(aSX2,{"CGB","Percentuais de Tributo","Percentuais de Tributo","Percentuais de Tributo",;
"E","","CGB_FILIAL+CGB_NCM+CGB_EXNCM+CGB_CODISS+CGB_UF+CGB_CODMUN+CGB_CODPRO+CGB_TPTRIB+DTOS(CGB_DTINIV)","E","E","E"})         
AADD(aSX2,{"CFE","Enq. Legal Cred. Acumul.ICM","Enq. Legal Cred. Acumul.ICM","Enq. Legal Cred. Acumul.ICM","E","","CFE_FILIAL+CFE_CODIGO+CFE_CODLEG+CFE_ANEXO+CFE_ART+CFE_INC+CFE_ALIN+CFE_PRG+CFE_ITM+CFE_LTR","E","E",""}) 
AADD(aSX2,{"CFF","Compl. Cred. Acumul.ICM","Compl. Cred. Acumul.ICM","Compl. Cred. Acumul.ICM","E","","CFF_FILIAL+CFF_NUMDOC+CFF_SERIE+CFF_CLIFOR+CFF_LOJA+CFF_CODLEG+CFF_CODIGO+CFF_ANEXO+CFF_ART+CFF_INC+CFF_ALIN+CFF_PRG+CFF_ITM+CFF_LTR+CFF_ITEMNF","E","E",""}) 
AADD(aSX2,{"CFC","UF X UF","UF X UF","UF X UF","E","","CFC_FILIAL+CFC_UFORIG+CFC_UFDEST+CFC_CODPRD","E","E",""})
AADD(aSX2,{"SS9","UF X UF","UF X UF","UF X UF","E","","S9_FILIAL+S9_IDHIST","E","E","E"})
AADD(aSX2,{"CGE","Tabela Receitas Bloco I","Tabela Receitas Bloco I","Tabela Receitas Bloco I","C","","CGE_FILIAL+CGE_COD+DTOS(CGE_DTINI)+DTOS(CGE_DTFIN)","C","C","C"})
AADD(aSX2,{"CGG","Tabela Deducoes Bloco I","Tabela Deducoes Bloco I","Tabela Deducoes Bloco I","C","","CGG_FILIAL+CGG_COD+DTOS(CGG_DTINI)+DTOS(CGG_DTFIN)","C","C","C"})
AADD(aSX2,{"CKN","Per. Disp. EFD-Contrib.","Per. Disp. EFD-Contrib.","Per. Disp. EFD-Contrib.","C","","CKN_FILIAL+CKN_MESEFD+CKN_ANOEFD+CKN_MESDIS+CKN_ANODIS","C","C","C"})
AADD(aSX2,{"CLI","Cadastro Cepom","Cadastro Cepom","Cadastro Cepom.","C","","CLI_FILIAL+CLI_TIPO+CLI_UF+CLI_CODMUN+CLI_FORNEC+CLI_LOJAF+CLI_CODISS","C","C","C"})
AADD(aSX2,{"CLK","Tabela IBPT","Tabela IBPT","Tabela IBPT","C","","CLK_FILIAL+CLK_CODNCM+CLK_EX+CLK_CODNBS+CLK_UF+DTOS(CLK_DTINIV)+DTOS(CLK_DTFIMV)","C","C",""})
AADD(aSX2,{"CLY","Vigencia Classe de Selos","Vigencia Classe de Selos","Vigencia Classe de Selos","C","","CLY_FILIAL+CLY_TIPO+CLY_CLASSE+CLY_COD+CLY_GRUPO","C","C","C"})
aAdd(aSX2,{"F08","Cód. Enquadramento Legal IPI","Cód. Enquadramento Legal IPI","Cód. Enquadramento Legal IPI","C","","F08_FILIAL+F08_CODIGO","C","C",""})
aAdd(aSX2,{"F0U","Itens NT 2015/001","Itens NT 2015/001","Itens NT 2015/001","E","","F0U_FILIAL+F0U_NUMNF+F0U_SER+F0U_ITEM+F0U_PROD+F0U_STATUS+F0U_CHVNFE","E","E",""})
aAdd(aSX2,{"F0V","Histórico NT 2015/001","Histórico NT 2015/001","Histórico NT 2015/001","E","","F0V_FILIAL+F0V_ID","E","E",""})

//Tabelas da apuração da EFD Contribuições:
AADD(aSX2,{"CKR","Apuração EFD Contribuições","Apuração EFD Contribuições","Apuração EFD Contribuições","E","","CKR_FILIAL+dTos(CKR_PER)+CKR_TRIB+CKR_CONSOL","E","E",""})
AADD(aSX2,{"CKS","Débitos PIS/COFINS","Débitos PIS/COFINS","Débitos PIS/COFINS","E","","CKS_FILIAL+DTOS(CKS_PER)+CKS_CHV+CKS_CONSOL","E","E",""})
AADD(aSX2,{"CL8","Crédito PIS/COF Consolidado","Crédito PIS/COF Consolidado","Crédito PIS/COF Consolidado","E","","CL8_FILIAL+DTOS(CL8_PER)+CL8_CHV+CL8_INDCRE+CL8_CODBCC+CL8_CST+CL8_CONSOL","E","E",""})
AADD(aSX2,{"CL9","Crédito PIS/COFIS Detalhado","Crédito PIS/COFIS Detalhado","Crédito PIS/COFIS Detalhado","E","","CL9_FILIAL+DTOS(CL9_PER)+CL9_CHV+CL9_CODBCC+CL9_CST+CL9_PAUTA+CL9_CONSOL","E","E",""})
AADD(aSX2,{"CLA","Ajuste PIS/COFINS","Ajuste PIS/COFINS","Ajuste PIS/COFINS","E","","CLA_FILIAL+CLA_CHV+CLA_TPAJU+CLA_COD+CLA_NUM+DTOS(CLA_DTREF)+CLA_ID+CLA_CONSOL","E","E",""})
AADD(aSX2,{"CKT","Receita PIS/COF Não Tributada","Receita PIS/COF Não Tributada","Receita PIS/COF Não Tributada","E","","CKT_FILIAL+DTOS(CKT_PER)+CKT_TRIB+CKT_CST+CKT_CODNAT+CKT_CONTA+CKT_CONSOL","E","E",""})
AADD(aSX2,{"CKU","Total Receita Bruta","Total Receita Bruta","Total Receita Bruta","E","","CKU_FILIAL+ DTOS(CKU_PER)+CKU_CONSOL","E","E",""})
AADD(aSX2,{"CL0","Resumo por CST","Resumo por CST","Resumo por CST","E","","CL0_FILIAL+ DTOS(CL0_PER)+CL0_CST+CL0_CONSOL","E","E",""})
AADD(aSX2,{"CL3","ResumoxValor Recolher","ResumoxValor Recolher","ResumoxValor Recolher","E","","CL3_FILIAL+DTOS(CL3_PER)+CL3_TRIB+CL3_CODREC+CL3_CONSOL","E","E",""})
AADD(aSX2,{"CKZ","Chave EFD Contribuições","Chave EFD Contribuições","Chave EFD Contribuições","E","","CKZ_FILIAL+DTOS(CKZ_PER)+CKZ_ID+CKZ_REGIME+CKZ_CONSOL","E","E",""})
AADD(aSX2,{"CKV","CPRB Consolidada","CPRB Consolidada","CPRB Consolidada","E","","CKV_FILIAL+DTOS(CKV_PER)+CKV_COD+CKV_CONSOL","E","E",""})
AADD(aSX2,{"CKY","Retenções do Período","Retenções do Período","Retenções do Período","E","","CKY_FILIAL+DTOS(CKY_PER)+CKY_ID","E","E",""})
AADD(aSX2,{"CKW","Ajustes CPRB","Ajustes CPRB","Ajustes CPRB","E","","CKW_FILIAL+DTOS(CKW_PER)+CKW_TPAJU+CKW_CODREC+CKW_CODAJU+CKW_NUM+DTOS(CKW_DTREF)+CKW_CONSOL","E","E",""})
AADD(aSX2,{"CKX","CPRB Detalhada","CPRB Detalhada","CPRB Detalhada","E","","CKX_FILIAL+DTOS(CKX_PER)+CKX_CODATI+CKX_CODREC+CKX_ALIQ+CKX_SALDO","E","E",""})
AADD(aSX2,{"CL1","Regime de Caixa","Regime de Caixa","Regime de Caixa","E","","CL1_FILIAL+DTOS(CL1_PER)+CL1_ID","E","E",""})
AADD(aSX2,{"CL4","Detalhamento do Ajuste","Detalhamento do Ajuste","Detalhamento do Ajuste","E","","CL4_FILIAL+CL4_CHV+CL4_ID+CL4_IDCLA","E","E",""})
AADD(aSX2,{"CL6","Bloco I Detalhado","Bloco I Detalhado","Bloco I Detalhado","E","","CL6_FILIAL+DTOS(CL6_PER)+CL6_CST+STR(CL6_ALQPIS)+STR(CL6_ALQCOF)+CL6_CODIGO+CL6_REG","E","E",""})
AADD(aSX2,{"CL5","Bloco I Consolidado","Bloco I Consolidado","Bloco I Consolidado","E","","CL5_FILIAL+DTOS(CL5_PER)+CL5_CST+STR(CL5_ALQPIS)+STR(CL5_ALQCOF)","E","E",""})
AADD(aSX2,{"CL2","Integrações F100/F120/F130","Integrações F100/F120/F130","Integrações F100/F120/F130","E","","CL2_FILIAL+DTOS(CL2_PER)+CL2_REG+CL2_ID","E","E",""})
AADD(aSX2,{"CL7","Detalhamento Regime Caixa","Detalhamento Regime Caixa","Detalhamento Regime Caixa","E","","CL7_FILIAL+DTOS(CL7_PER)+CL7_CNPJ+CL7_NUMDOC+CL7_CDITEM+CL7_CSTPIS+CL7_CSTCOF+CL7_CODCTA+CL7_INDREC","E","E",""})
AADD(aSX2,{"CLL","ISS - Instituição Financeira","ISS - Instituição Financeira","ISS - Instituição Financeira","E","","CLL_FILIAL+CLL_PERIOD+CLL_CODCTA","E","E",""})
AADD(aSX2,{"CLG","Registro F600 EFD Contrib.","Registro F600","Registro F600","E","","CLG_FILIAL+DTOS(CLG_DTRET)+CLG_CNPJ+CLG_ID","E","E",""})
AADD(aSX2,{"F07","Proc.Refer.Regime Caixa","Proc.Refer.Regime Caixa","Proc.Refer.Regime Caixa","E","","F07_FILIAL+DTOS(F07_PER)+F07_ID+F07_INDPRO+F07_NUMPRO","E","E",""})
AADD(aSX2,{"F09","Relacionamento TES x IPM","Relacionamento TES x IPM","Relacionamento TES x IPM","E","","F09_FILIAL+F09_TES+F09_UF+F09_CODIPM","E","E",""})
AADD(aSX2,{"F0G","Cod. Especificador ST - CEST","Cod. Especificador ST - CEST","Cod. Especificador ST - CEST","C","","F0G_FILIAL+F0G_CEST","C","C",""})
aAdd(aSX2,{"F0X","F800 EFD Contribuições","F800 EFD Contribuições","F800 EFD Contribuições","E","","F0X_FILIAL+F0X_SUCNPJ+F0X_NATEVE+DTOS(F0X_DTEVEN)","E","E",""})
aAdd(aSX2,{"F0W","Outros Créditos de CIAP","Outros Créditos de CIAP","Outros Créditos de CIAP","E","","F0W_FILIAL+F0W_CODIGO+DTOS(F0W_DTINI)+DTOS(F0W_DTFIM)","E","E",""})

//Tabela do INOVAR-AUTO
AADD(aSX2,{"CLJ","Apuração INOVAR-AUTO","Apuração INOVAR-AUTO","Apuração INOVAR-AUTO","E","","CLJ_FILIAL+CLJ_COD+CLJ_PERIOD","E","E",""})
AADD(aSX2,{"F02","Importação INOVAR-AUTO","Importação INOVAR-AUTO","Importação INOVAR-AUTO","E","","F02_FILIAL+F02_EMPCGC+F02_FORCGC+F02_MESREF+F02_ANOREF+F02_TIPO","E","E",""})

AADD(aSX2,{"CLN","Índice de Participação dos Municípios","Índice de Participação dos Municípios","Índice de Participação dos Municípios",;
"C","","CLN_FILIAL+CLN_UF+CLN_CODIPM+DTOS(CLN_DTINIV)+DTOS(CLN_DTFIMV)","C","C",""})

AADD(aSX2,{"CLO","Tabela de Inscrição Estadual","Tabela de Inscrição Estadual","Tabela de Inscrição Estadual",;
"E","","CLO_FILIAL+CLO_UF+CLO_INSCR","E","E",""})

AADD(aSX2,{"F0L","Inscrição Estadual de Difal","Inscrição Estadual de Difal","Inscrição Estadual de Difal",;
"E","","F0L_FILIAL+F0L_UF+F0L_INSCR","E","E",""})

AADD(aSX2,{"F00","CFOP - Motivo de Ajuste","CFOP - Motivo de Ajuste","CFOP - Motivo de Ajuste",;
"E","","F00_FILIAL+F00_UF+F00_CFOP+F00_CODAJU+DTOS(F00_DTINIV)+DTOS(F00_DTFIMV)","E","E",""})

AADD(aSX2,{"F0D","Acumulado Fiscal","Acumulado Fiscal","Acumulado Fiscal","E","","F0D_FILIAL+F0D_CODPRD+DTOS(F0D_DTINIP)+DTOS(F0D_DTFIMP)","E","E",""})

AADD(aSX2,{"F0I","Apuração DIFAL/FECP","Apuração DIFAL/FECP","Apuração DIFAL/FECP","E","","F0I_FILIAL+DTOS(F0I_PER)+F0I_UF+F0I_LIVRO","E","E",""})
AADD(aSX2,{"F0J","Guias/Títulos DIFAL/FECP","Guias/Títulos DIFAL/FECP","Guias/Títulos DIFAL/FECP","E","","F0J_FILIAL+DTOS(F0J_PER)+F0J_LIVRO+F0J_UF+F0J_TPTIT+F0J_NUMTIT+F0J_PRFTIT+F0J_PARC+F0J_FORN+F0J_LOJA+F0J_GNRE+F0J_TIPO","E","E",""})
AADD(aSX2,{"F0K","Código de Lançamento Apuração DIFAL/FECP","Código de Lançamento Apuração DIFAL/FECP","Código de Lançamento Apuração DIFAL/FECP","E","","F0K_FILIAL+DTOS(F0K_PER)+F0K_LIVRO+F0K_UF+F0K_CODAPU+F0K_TPLANC+F0K_DESCR","E","E",""})

AADD(aSX2,{"F0M","Composição dos valores de ICMS","Composição dos valores de ICMS","Composição dos valores de ICMS","E","","F0M_FILIAL+DTOS(F0M_DTFECH)+F0M_CODIGO+F0M_CST+F0M_SITUA+F0M_CLIFOR+F0M_LOJA+F0M_REGRA","E","E",""})
AADD(aSX2,{"F0Q","Motivo de inventário","Motivo de inventário","Motivo de inventário","E","","F0Q_FILIAL+DTOS(F0Q_DTFECH)+F0Q_CODIGO+F0Q_MOTINV+F0Q_ID","E","E",""})
AADD(aSX2,{"F0N","Inf. Extras GNRE WS","Cod. Extras GNRE WS","Inf. Extras GNRE WS","C","","F0N_FILIAL+F0N_UF+F0N_CODREC+F0N_AMBWS+F0N_TITULO","C","C",""})

AADD(aSX2,{"F0R","Índices Econômicos Estado","Índices Econômicos Estado","Índices Econômicos Estado","C","","F0R_FILIAL+F0R_UF+F0R_PERIOD","C","C",""})

AADD(aSX2,{"F0T","Detalhamento Relat.EFD Contrib","Detalhamento Relat.EFD Contrib","Detalhamento Relat.EFD Contrib","E","","F0T_FILIAL+DTOS(F0T_PER)+F0T_CHAVE","E","E",""})

aAdd(aSX2,{'F3F',"Config EFD Contribuições", "Config EFD Contribuições" ,"Config EFD Contribuições","E","","F3F_FILIAL+F3F_ID","E","E",""})

aAdd(aSX2,{'F3G',"Receita EFD Contrib Recolher", "Receita EFD Contrib Recolher" ,"Receita EFD Contrib Recolher","E","","F3G_FILIAL+F3G_TRIBUT+F3G_REGIME+F3G_ID","E","E",""})

aAdd(aSX2,{'F3J',"Valores Cod. Receita", "Valores Cod. Receita" ,"Valores Cod. Receita","E","","F3J_FILIAL+DTOS(F3J_PER)+F3J_CONSOL+F3J_TRIBUT+F3J_CODREC","E","E",""})


//AADD(aArqUpd,"CCY")
//AADD(aArqUpd,"CCW")
//AADD(aArqUpd,"CG1")

SX2->(dbGoTop())
cPath := SX2->X2_PATH
cNome := cEmpAnt+"0"
For nI := 1 To Len(aSX2)
	If !Empty(aSX2[nI][1])
		If !SX2->(dbSeek(aSX2[nI,1]))
			RecLock("SX2",.T.)
			For nJ:=1 To Len(aSX2[nI])
				If SX2->(FieldPos(aEstrut[nJ]))>0
					SX2->(FieldPut(FieldPos(aEstrut[nJ]),aSX2[nI,nJ]))
				EndIf
			Next nJ
			SX2->X2_PATH 	:= 	cPath
			SX2->X2_ARQUIVO	:= 	aSX2[nI,1]+cNome
			SX2->X2_DELET	:=	0
			SX2->X2_TTS		:=	""
			SX2->X2_PYME	:=	"S"
			SX2->X2_MODULO	:=	9
			SX2->(dbCommit())
			SX2->(MsUnLock())
			
			AAdd( aResumo[Len(aResumo)][3], aSX2[nI,1] + ' - ' + aSX2[nI,4] ) //Atualiza informacoes para montagem-do log de processamento:
		EndIf
	EndIf
Next nI

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Termino das Alteracoes de SX2.")

Return

/*
±±³Fun‡…o    ³FISAtuSX5 ³ Autor ³ALexandre Inacio Lemes ³ Data ³10/08/2011³±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
*/
Function FISAtuSX5(oProcess, aResumo, lWizard, cLogName)
Local aSX5   	:= {}
Local aEstrut	:= {}
Local cFilX5	:= xFilial("SX5")
Local nX      	:= 0
Local nY      	:= 0
DEFAULT lWizard	:= .F.

IF !lWizard
	oProcess:IncRegua2( 'Atualizando Tabelas Genericas (SX5)')
EndIF

aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
dbSelectArea("SX5")
dbSetOrder(1)

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Inicio das Alteracoes de SX5.")

If SX5->(dbSeek(cFilX5+'37'+'8045'))
	RecLock("SX5",.F.)
	SX5->(dbDelete())
	MsUnLock()
	AADD(aSx5,{cFilX5,'37','8045','IRRF - OUTROS RENDIMENTOS','IRRF - OUTROS RENDIMENTOS','IRRF - OUTROS RENDIMENTOS'})
Endif
SX5->(dbSetOrder(1))
If SX5->(dbSeek(cFilX5+'SX'+'04'))
	RecLock("SX5",.F.)
	X5_DESCRI	:='Operação Tributável (monofásica - revenda a alíq. zero)'
	X5_DESCSPA 	:='Operação Tributável (monofásica - revenda a alíq. zero)'
	X5_DESCENG 	:='Operação Tributável (monofásica - revenda a alíq. zero)'
	MsUnLock()
EndIf
If SX5->(dbSeek(cFilX5+'S0' + '0' ))
	RecLock("SX5",.F.)
	X5_DESCRI	:='Nacional, exceto as indicadas nos códigos 3, 4, 5 e 8'
	X5_DESCSPA 	:='Nacional, exceto as indicadas nos códigos 3, 4, 5 e 8'
	X5_DESCENG 	:='Nacional, exceto as indicadas nos códigos 3, 4, 5 e 8'
	MsUnLock()
EndIf
If SX5->(dbSeek(cFilX5+'S0' + '3' ))
	RecLock("SX5",.F.)
	X5_DESCRI	:='Nacional-Mer/bem Cont de Import sup 40% e inf/igual 70%'
	X5_DESCSPA 	:='Nacional-Mer/bem Cont de Import sup 40% e inf/igual 70%'
	X5_DESCENG 	:='Nacional-Mer/bem Cont de Import sup 40% e inf/igual 70%'
	MsUnLock()
EndIf

AADD(aSx5,{cFilX5,'42','NFDS ','NOTA FISCAL DIGITAL DE SERVICO','DIGITAL DE LA RECEPCIÓN DE SERVICIO','DIGITAL RECEIPT OF SERVICE'})
If SX5->(dbSeek(cFilX5+'42' + 'NFDS' )) .and. Alltrim(X5_CHAVE) == 'NFDS' .AND. X5_DESCRI <> 'NOTA FISCAL DIGITAL DE SERVICO'
	RecLock("SX5",.F.)
	X5_DESCRI		:='NOTA FISCAL DIGITAL DE SERVICO'
	X5_DESCSPA 	:='DIGITAL DE LA RECEPCIÓN DE SERVICIO'
	X5_DESCENG 	:='DIGITAL RECEIPT OF SERVICE'
	MsUnLock()
EndIf
AADD(aSX5,{cFilX5,'42','NFA','NOTA FISCAL AVULSA','NOTA FISCAL AVULSA','NOTA FISCAL AVULSA'})
AADD(aSX5,{cFilX5,'42','NFCE ','NOTA FISCAL ELETRONICA AO CONSUMIDOR FINAL','NOTA FISCAL ELETRONICA AO CONSUMIDOR FINAL','NOTA FISCAL ELETRONICA AO CONSUMIDOR FINAL'})
AADD(aSX5,{cFilX5,'42','CTM','CONHECIMENTO DE TRANSPORTE MULTIMODAL DE CARGAS','CONHECIMENTO DE TRANSPORTE MULTIMODAL DE CARGAS','CONHECIMENTO DE TRANSPORTE MULTIMODAL DE CARGAS'})

SX5->(dbSetOrder(1))

If SX5->(dbSeek(xFilial("SX5")+'SX'+'01'))
	RecLock("SX5",.F.)
	SX5->X5_DESCRI  := UPPER('Operacao Tributavel (aliquota normal)')
	MsUnLock()
EndIf
If SX5->(dbSeek(xFilial("SX5")+'SX'+'02'))
	RecLock("SX5",.F.)
	SX5->X5_DESCRI  := UPPER('Operacao Tributavel (aliquota diferenciada)')
	MsUnLock()
EndIf
If SX5->(dbSeek(xFilial("SX5")+'SX'+'03'))
	RecLock("SX5",.F.)
	SX5->X5_DESCRI  := UPPER('Operacao Tributavel (aliquota por unidade de produto)')
	MsUnLock()
EndIf
If SX5->(dbSeek(xFilial("SX5")+'SX'+'04'))
	RecLock("SX5",.F.)
	SX5->X5_DESCRI  := UPPER('Operacao Tributavel (monofasica - revenda a aliq. zero)')
	MsUnLock()
EndIf
If SX5->(dbSeek(xFilial("SX5")+'SX'+'05'))
	RecLock("SX5",.F.)
	SX5->X5_DESCRI  := UPPER('Operacao Tributavel (substituicao tributaria)')
	MsUnLock()
EndIf
If SX5->(dbSeek(xFilial("SX5")+'SX'+'06'))
	RecLock("SX5",.F.)
	SX5->X5_DESCRI  := UPPER('Operacao Tributavel (aliquota zero)')
	MsUnLock()
EndIf
If SX5->(dbSeek(xFilial("SX5")+'SX'+'07'))
	RecLock("SX5",.F.)
	SX5->X5_DESCRI  := UPPER('Operacao Isenta da Contribuicao')
	MsUnLock()
EndIf
If SX5->(dbSeek(xFilial("SX5")+'SX'+'08'))
	RecLock("SX5",.F.)
	SX5->X5_DESCRI  := UPPER('Operacao Sem Incidencia da Contribuicao')
	MsUnLock()
EndIf
If SX5->(dbSeek(xFilial("SX5")+'SX'+'09'))
	RecLock("SX5",.F.)
	SX5->X5_DESCRI  := UPPER('Operacao com Suspensao da Contribuicao')
	MsUnLock()
EndIf
If SX5->(dbSeek(xFilial("SX5")+'SX'+'99'))
	RecLock("SX5",.F.)
	SX5->X5_DESCRI  := UPPER('Outras Operacoes')
	MsUnLock()
EndIf

AADD(aSx5,{cFilX5,'53','DIFAL','000000000','000000000','000000000'})
AADD(aSx5,{cFilX5,'53','FMPES','000000','000000','000000'})
AADD(aSx5,{cFilX5,'53','UEA','000000','000000','000000'})
AADD(aSx5,{cFilX5,'53','FTI','000000','000000','000000'})
AADD(aSx5,{cFilX5,'00','SX','Situacao tributaria','Situacao tributaria','Situacao tributaria'})
AADD(aSx5,{cFilX5,'SX','49','OUTRAS OPERACOES DE SAIDA','OUTRAS OPERACOES DE SAIDA','OUTRAS OPERACOES DE SAIDA'})
AADD(aSx5,{cFilX5,'SX','50','OPERACAO DIR A CRED(VINC EXCL A REC TRIB MERC INT)','OPERACAO DIR A CRED(VINC EXCL A REC TRIB MERC INT)','OPERACAO DIR A CRED(VINC EXCL A REC TRIB MERC INT)'})
AADD(aSx5,{cFilX5,'SX','51','OPERACAO DIR A CRED(VINC EXCL A REC NAO TRIB MERC INT)','OPERACAO DIR A CRED(VINC EXCL A REC NAO TRIB MERC INT)','OPERACAO DIR A CRED(VINC EXCL A REC NAO TRIB MERC INT)'})
AADD(aSx5,{cFilX5,'SX','52','OPERACAO DIR A CRED(VINC EXCL A RECEITA DE EXPORTACAO)','OPERACAO DIR A CRED(VINC EXCL A RECEITA DE EXPORTACAO)','OPERACAO DIR A CRED(VINC EXCL A RECEITA DE EXPORTACAO)'})
AADD(aSx5,{cFilX5,'SX','53','OPERACAO DIR A CRED(VINC A REC TRIB/NAO TRIB MERC INT)','OPERACAO DIR A CRED(VINC A REC TRIB/NAO TRIB MERC INT)','OPERACAO DIR A CRED(VINC A REC TRIB/NAO TRIB MERC INT)'})
AADD(aSx5,{cFilX5,'SX','54','OPERACAO DIR A CRED(VINC A REC TRIB NO MERC INT/EXPORT)','OPERACAO DIR A CRED(VINC A REC TRIB NO MERC INT/EXPORT)','OPERACAO DIR A CRED(VINC A REC TRIB NO MERC INT/EXPORT)'})
AADD(aSx5,{cFilX5,'SX','55','OPERACAO DIR A CRED(VINC REC NAO TRIB MERC INT/EXPORT)','OPERACAO DIR A CRED(VINC REC NAO TRIB MERC INT/EXPORT)','OPERACAO DIR A CRED(VINC REC NAO TRIB MERC INT/EXPORT)'})
AADD(aSx5,{cFilX5,'SX','56','OPER DIR A CRED(VINC REC TRIB/NAO TRIB MERC INT/EXPORT)','OPER DIR A CRED(VINC REC TRIB/NAO TRIB MERC INT/EXPORT)','OPER DIR A CRED(VINC REC TRIB/NAO TRIB MERC INT/EXPORT)'})
AADD(aSx5,{cFilX5,'SX','60','CRED PRESUMIDO(OP AQUIS VINC EXCL A REC TRIB MERC INT)','CRED PRESUMIDO(OP AQUIS VINC EXCL A REC TRIB MERC INT)','CRED PRESUMIDO(OP AQUIS VINC EXCL A REC TRIB MERC INT)'})
AADD(aSx5,{cFilX5,'SX','61','CRED PRESUMIDO(OP AQUIS VINC EXCL A REC TRIB MERC INT)','CRED PRESUMIDO(OP AQUIS VINC EXCL A REC TRIB MERC INT)','CRED PRESUMIDO(OP AQUIS VINC EXCL A REC TRIB MERC INT)'})
AADD(aSx5,{cFilX5,'SX','62','CRED PRESUMIDO(OP AQUIS VINC EXCL A RECEITA DE EXPORT)','CRED PRESUMIDO(OP AQUIS VINC EXCL A RECEITA DE EXPORT)','CRED PRESUMIDO(OP AQUIS VINC EXCL A RECEITA DE EXPORT)'})
AADD(aSx5,{cFilX5,'SX','63','CRED PRES(OP AQUIS VINC RECEITA TRIB/NAO TRIB MERC INT)','CRED PRES(OP AQUIS VINC RECEITA TRIB/NAO TRIB MERC INT)','CRED PRES(OP AQUIS VINC RECEITA TRIB/NAO TRIB MERC INT)'})
AADD(aSx5,{cFilX5,'SX','64','CRED PRES(OP AQUIS VINC RECEITA TRIB MERC INT/EXPORT)','CRED PRES(OP AQUIS VINC RECEITA TRIB MERC INT/EXPORT)','CRED PRES(OP AQUIS VINC RECEITA TRIB MERC INT/EXPORT)'})
AADD(aSx5,{cFilX5,'SX','65','CRED PRES(OP AQUIS VINC REC NAO TRIB MERC INT/EXPORT)','CRED PRES(OP AQUIS VINC REC NAO TRIB MERC INT/EXPORT)','CRED PRES(OP AQUIS VINC REC NAO TRIB MERC INT/EXPORT)'})
AADD(aSx5,{cFilX5,'SX','66','CRED PRES(OP AQUIS VINC REC TRIB/NAO TRIB MERC INT/EXP)','CRED PRES(OP AQUIS VINC REC TRIB/NAO TRIB MERC INT/EXP)','CRED PRES(OP AQUIS VINC REC TRIB/NAO TRIB MERC INT/EXP)'})
AADD(aSx5,{cFilX5,'SX','67','CREDITO PRESUMIDO(OUTRAS OPERACOES)','CREDITO PRESUMIDO(OUTRAS OPERACOES)','CREDITO PRESUMIDO(OUTRAS OPERACOES)'})
AADD(aSx5,{cFilX5,'SX','70','OPERACAO AQUISICAO SEM DIREITO A CREDITO','OPERACAO AQUISICAO SEM DIREITO A CREDITO','OPERACAO AQUISICAO SEM DIREITO A CREDITO'})
AADD(aSx5,{cFilX5,'SX','71','OPERACAO AQUISICAO COM ISENCAO','OPERACAO AQUISICAO COM ISENCAO','OPERACAO AQUISICAO COM ISENCAO'})
AADD(aSx5,{cFilX5,'SX','72','OPERACAO AQUISICAO COM SUSPENSAO','OPERACAO AQUISICAO COM SUSPENSAO','OPERACAO AQUISICAO COM SUSPENSAO'})
AADD(aSx5,{cFilX5,'SX','73','OPERACAO AQUISICAO A ALIQUOTA ZERO','OPERACAO AQUISICAO A ALIQUOTA ZERO','OPERACAO AQUISICAO A ALIQUOTA ZERO'})
AADD(aSx5,{cFilX5,'SX','74','OPERACAO AQUISICAO SEM INCIDENCIA DA CONTRIBUICAO','OPERACAO AQUISICAO SEM INCIDENCIA DA CONTRIBUICAO','OPERACAO AQUISICAO SEM INCIDENCIA DA CONTRIBUICAO'})
AADD(aSx5,{cFilX5,'SX','75','OPERACAO AQUISICAO POR SUBSTITUICAO TRIBUTARIA','OPERACAO AQUISICAO POR SUBSTITUICAO TRIBUTARIA','OPERACAO AQUISICAO POR SUBSTITUICAO TRIBUTARIA'})
AADD(aSx5,{cFilX5,'SX','98','OUTRAS OPERACOES DE ENTRADA','OUTRAS OPERACOES DE ENTRADA','OUTRAS OPERACOES DE ENTRADA'})
AADD(aSx5,{cFilX5,'00','SY','Codigo da Cor- DENATRAN','Codigo da Cor- DENATRAN','Codigo da Cor- DENATRAN'})
AADD(aSx5,{cFilX5,'SY','01','Amarelo','Amarelo','Amarelo'})
AADD(aSx5,{cFilX5,'SY','02','Azul','Azul','Azul'})
AADD(aSx5,{cFilX5,'SY','03','Bege','Bege','Bege'})
AADD(aSx5,{cFilX5,'SY','04','Branca','Branca','Branca'})
AADD(aSx5,{cFilX5,'SY','05','Cinza','Cinza','Cinza'})
AADD(aSx5,{cFilX5,'SY','06','Dourada','Dourada','Dourada'})
AADD(aSx5,{cFilX5,'SY','07','Grena','Grena','Grena'})
AADD(aSx5,{cFilX5,'SY','08','Laranja','Laranja','Laranja'})
AADD(aSx5,{cFilX5,'SY','09','Marrom','Marrom','Marrom'})
AADD(aSx5,{cFilX5,'SY','10','Prata','Prata','Prata'})
AADD(aSx5,{cFilX5,'SY','11','Preta','Preta','Preta'})
AADD(aSx5,{cFilX5,'SY','12','Rosa','Rosa','Rosa'})
AADD(aSx5,{cFilX5,'SY','13','Roxa','Roxa','Roxa'})
AADD(aSx5,{cFilX5,'SY','14','Verde','Verde','Verde'})
AADD(aSx5,{cFilX5,'SY','15','Vermelho','Vermelho','Vermelho'})
AADD(aSx5,{cFilX5,'SY','16','Fantasia','Fantasia','Fantasia'})

SX5->(dbSetOrder(1))

If SX5->(dbSeek(xFilial("SX5")+'S8'+'00'))	
	Do while SX5->(dbSeek(xFilial("SX5")+'S8'))
		RecLock("SX5",.F.)
		SX5->(dbDelete())
		MsUnLock()
	Enddo	
EndIf

AADD(aSx5,{cFilX5,'S8','01','A1 Alta Tensão (230kV ou mais)','A1 Alta Tensão (230kV ou mais)','A1 Alta Tensão (230kV ou mais)'})
AADD(aSx5,{cFilX5,'S8','02','A2 Alta Tensão (88 a 138kV)','A2 Alta Tensão (88 a 138kV)','A2 Alta Tensão (88 a 138kV)'})
AADD(aSx5,{cFilX5,'S8','03','A3 Alta Tensão (69kV)','A3 Alta Tensão (69kV)','A3 Alta Tensão (69kV)'})
AADD(aSx5,{cFilX5,'S8','04','A3a Alta Tensão (30kV a 44kV)','A3a Alta Tensão (30kV a 44kV)','A3a Alta Tensão (30kV a 44kV)'})
AADD(aSx5,{cFilX5,'S8','05','A4 Alta Tensão (2,3kV a 25kV)','A4 Alta Tensão (2,3kV a 25kV)','A4 Alta Tensão (2,3kV a 25kV)'})
AADD(aSx5,{cFilX5,'S8','06','AS Alta Tensão Subterrâneo','AS Alta Tensão Subterrâneo','AS Alta Tensão Subterrâneo'})
AADD(aSx5,{cFilX5,'S8','07','B1 Residencial','B1 Residencial','B1 Residencial'})
AADD(aSx5,{cFilX5,'S8','08','B1 Residencial Baixa Renda','B1 Residencial Baixa Renda','B1 Residencial Baixa Renda'})
AADD(aSx5,{cFilX5,'S8','09','B2 Rural','B2 Rural','B2 Rural'})
AADD(aSx5,{cFilX5,'S8','10','B2 Cooperativa de Eletrificação Rural','B2 Cooperativa de Eletrificação Rural','B2 Cooperativa de Eletrificação Rural'})
AADD(aSx5,{cFilX5,'S8','11','B2 Serviço Público de Irrigação','B2 Serviço Público de Irrigação','B2 Serviço Público de Irrigação'})
AADD(aSx5,{cFilX5,'S8','12','B3 Demais Classes','B3 Demais Classes','B3 Demais Classes'})
AADD(aSx5,{cFilX5,'S8','13','B4a Iluminação Pública - Rede de Distribuição','B4a Iluminação Pública - rede de distribuição','B4a Iluminação Pública - rede de distribuição'})
AADD(aSx5,{cFilX5,'S8','14','B4b Iluminação Pública - Bulbo de Lâmpada','B4b Iluminação Pública - bulbo de lâmpada','B4b Iluminação Pública - bulbo de lâmpada'})


AADD(aSx5,{cFilX5,'SV','93','HNAO IATA','HNAO IATA','HNAO IATA'})
AADD(aSx5,{cFilX5,'SG','101','Tributada pelo Simples Nacional com permissão de crédito','Tributada pelo Simples Nacional com permissão de crédito','Tributada pelo Simples Nacional com permissão de crédito'})
AADD(aSx5,{cFilX5,'SG','102','Tributada pelo Simples Nacional sem permissão de crédito','Tributada pelo Simples Nacional sem permissão de crédito','Tributada pelo Simples Nacional sem permissão de crédito'})
AADD(aSx5,{cFilX5,'SG','103','Isenção do ICMS no Simples Nacional para faixa de receita bruta','Isenção do ICMS no Simples Nacional para faixa de receita bruta','Isenção do ICMS no Simples Nacional para faixa de receita bruta'})
AADD(aSx5,{cFilX5,'SG','201','Tributada pelo Simples Nacional com permissão de crédito e com cobrança do ICMS por substituição tributária','Tributada pelo Simples Nacional com permissão de crédito e com cobrança do ICMS por substituição tributária','Tributada pelo Simples Nacional com permissão de crédito e com cobrança do ICMS por substituição tributária'})
AADD(aSx5,{cFilX5,'SG','202','Tributada pelo Simples Nacional sem permissão de crédito e com cobrança do ICMS por substituição tributária','ributada pelo Simples Nacional sem permissão de crédito e com cobrança do ICMS por substituição tributária','ributada pelo Simples Nacional sem permissão de crédito e com cobrança do ICMS por substituição tributária'})
AADD(aSx5,{cFilX5,'SG','203','Isenção do ICMS no Simples Nacional para a faixa de receita bruta e com cobrança do ICMS por substituição tributária','Isenção do ICMS no Simples Nacional para a faixa de receita bruta e com cobrança do ICMS por substituição tributária','Isenção do ICMS no Simples Nacional para a faixa de receita bruta e com cobrança do ICMS por substituição tributária'})
AADD(aSx5,{cFilX5,'SG','300','Imune','Imune','Imune'})
AADD(aSx5,{cFilX5,'SG','400','Não tributada pelo Simples Nacional','Não tributada pelo Simples Nacional','Não tributada pelo Simples Nacional'})
AADD(aSx5,{cFilX5,'SG','500','ICMS cobrado anteriormente por substituição tributária(substituído) ou antecipado','ICMS cobrado anteriormente por substituição tributária(substituído) ou antecipado','ICMS cobrado anteriormente por substituição tributária(substituído) ou antecipado'})
AADD(aSx5,{cFilX5,'SG','900','Outros','Outros','Outros'})
AADD(aSx5,{cFilX5,'00','SS','Tabela de fichas Cat83','Tabela de fichas Cat83','Tabela de fichas Cat83'})
AADD(aSx5,{cFilX5,'SS','11','1A- Controle de Materiais','1A - Controle de Materiais','1A - Controle de Materiais'})
AADD(aSx5,{cFilX5,'SS','12','1B- Contr Vlr Agreg na Indust por Outro Estab','1B - Contr Vlr Agreg na Indust por Outro Estab','1B - Contr Vlr Agreg na Indust por Outro Estab'})
AADD(aSx5,{cFilX5,'SS','13','1C- Controle de Energia Eletrica','1C - Controle de Energia Eletrica','1C - Controle de Energia Eletrica'})
AADD(aSx5,{cFilX5,'SS','14','1D- Controle de Servicos de Comunicacoes','1D - Controle de Servicos de Comunicacoes','1D - Controle de Servicos de Comunicacoes'})
AADD(aSx5,{cFilX5,'SS','15','1E- Contr Aquis Serv Transp Prest mesma Natureza','1E - Contr Aquis Serv Transp Prest mesma Natureza','1E - Contr Aquis Serv Transp Prest mesma Natureza'})
AADD(aSx5,{cFilX5,'SS','21','2A- Prod Elaboracao - Ind no estabelecimento','2A - Prod Elaboracao - Ind no estabelecimento','2A - Prod Elaboracao - Ind no estabelecimento'})
AADD(aSx5,{cFilX5,'SS','22','2B- Prod Elaboracao - Ind em outro estabelecimento','2B - Prod Elaboracao - Ind em outro estabelecimento','2B - Prod Elaboracao - Ind em outro estabelecimento'})
AADD(aSx5,{cFilX5,'SS','23','2C- Prod Elaboracao - Ind para outro estabelecimento','2C - Prod Elaboracao - Ind para outro estabelecimento','2C - Prod Elaboracao - Ind para outro estabelecimento'})
AADD(aSx5,{cFilX5,'SS','24','2D- Apuracao do Custo dos Serviços de Transportes','2D - Apuracao do Custo dos Serviços de Transportes','2D - Apuracao do Custo dos Serviços de Transportes'})
AADD(aSx5,{cFilX5,'SS','25','2E- Gastos Gerais de Fabricacao','2E - Gastos Gerais de Fabricacao','2E - Gastos Gerais de Fabricacao'})
AADD(aSx5,{cFilX5,'SS','26','2F- Distr Custo e ICMS do Insumo Conj - Met Preco Saida','2F- Distr Custo e ICMS do Insumo Conj - Met Preco Saida','2F- Distr Custo e ICMS do Insumo Conj - Met Preco Saida'})
AADD(aSx5,{cFilX5,'SS','27','2G- Prod Elaboracao - Producao Conj - Met Ficha Tecnica','2G- Prod Elaboracao - Producao Conj - Met Ficha Tecnica','2G- Prod Elaboracao - Producao Conj - Met Ficha Tecnica'})
AADD(aSx5,{cFilX5,'SS','31','3A- Controle de Produtos Acabados','3A- Controle de Produtos Acabados','3A- Controle de Produtos Acabados'})
AADD(aSx5,{cFilX5,'SS','32','3B- Controle de Mercadorias de Revenda','3B- Controle de Mercadorias de Revenda','3B- Controle de Mercadorias de Revenda'})
AADD(aSx5,{cFilX5,'SS','33','3C- Contr Custo Agreg Indust para outro estabelecimento','3C- Contr Custo Agreg Indust para outro estabelecimento','3C- Contr Custo Agreg Indust para outro estabelecimento'})
AADD(aSx5,{cFilX5,'00','MX','Tipos de Tributos','Tipos de Tributos','Tipos de Tributos'})
AADD(aSx5,{cFilX5,'MX','ICMS','Imposto de Circulação de Mercadoria e Serviços','Imposto de Circulação de Mercadoria e Serviços','Imposto de Circulação de Mercadoria e Serviços'})
AADD(aSx5,{cFilX5,'MX','IPI','Imposto de Produto Industrializado','Imposto de Produto Industrializado','Imposto de Produto Industrializado'})
AADD(aSx5,{cFilX5,'MX','ISS','Imposto sobre Serviço','Imposto sobre Serviço','Imposto sobre Serviço'})
AADD(aSx5,{cFilX5,'MX','IOF','O Imposto sobre Operações de Crédito, Câmbio e Seguros','O Imposto sobre Operações de Crédito, Câmbio e Seguros','O Imposto sobre Operações de Crédito, Câmbio e Seguros'})
AADD(aSx5,{cFilX5,'MX','PIS','Programa de Integração Social','Programa de Integração Social','Programa de Integração Social'})
AADD(aSx5,{cFilX5,'MX','COFINS','Contribuição para o Financiamento da Seguridade Social','Contribuição para o Financiamento da Seguridade Social','Contribuição para o Financiamento da Seguridade Social'})
AADD(aSx5,{cFilX5,'MX','CIDE','Contribuições de Intervenção no Domínio Econômico','Contribuições de Intervenção no Domínio Econômico','Contribuições de Intervenção no Domínio Econômico'})
AADD(aSx5,{cFilX5,'MX','PISIMP','PIS - Importação','PIS - Importação','PIS - Importação'})
AADD(aSx5,{cFilX5,'MX','COFIMP','COFINS - Importação','COFINS - Importação','COFINS - Importação'})
AADD(aSx5,{cFilX5,'MX','II','Imposto de Importação','Imposto de Importação','Imposto de Importação'})
AADD(aSx5,{cFilX5,'00','MZ','Tabela de codigo de base de calculo de credito','Tabela de codigo de base de calculo de credito','Tabela de codigo de base de calculo de credito'})
AADD(aSx5,{cFilX5,'MZ','01','Aquisicao de bens para revenda','Aquisicao de bens para revenda','Aquisicao de bens para revenda'})
AADD(aSx5,{cFilX5,'MZ','02','Aquisicao de bens utilizados como insumo','Aquisicao de bens utilizados como insumo','Aquisicao de bens utilizados como insumo'})
AADD(aSx5,{cFilX5,'MZ','03','Aquisicao de servicos utilizados como insumo','Aquisicao de servicos utilizados como insumo','Aquisicao de servicos utilizados como insumo'})
AADD(aSx5,{cFilX5,'MZ','04','Energia eletrica e termica, inclusive sob a forma de vapor','Energia eletrica e termica, inclusive sob a forma de vapor','Energia eletrica e termica, inclusive sob a forma de vapor'})
AADD(aSx5,{cFilX5,'MZ','05','Alugueis de predios','Alugueis de predios','Alugueis de predios'})
AADD(aSx5,{cFilX5,'MZ','06','Alugueis de maquinas e equipamentos','Alugueis de maquinas e equipamentos','Alugueis de maquinas e equipamentos'})
AADD(aSx5,{cFilX5,'MZ','07','Armazenagem de mercadoria e frete na operacao de venda','Armazenagem de mercadoria e frete na operacao de venda','Armazenagem de mercadoria e frete na operacao de venda'})
AADD(aSx5,{cFilX5,'MZ','08','Contraprestacao de arrendamento mercantil','Contraprestacao de arrendamento mercantil','Contraprestacao de arrendamento mercantil'})
AADD(aSx5,{cFilX5,'MZ','09','Maquinas, equipamentos e outros bens incorporados ao ativo imobilizado(credito sobre encargos de depreciacao)','Maquinas, equipamentos e outros bens incorporados ao ativo imobilizado(credito sobre encargos de depreciacao)','Maquinas, equipamentos e outros bens incorporados ao ativo imobilizado(credito sobre encargos de depreciacao)'})
AADD(aSx5,{cFilX5,'MZ','10','Maquinas, equipamentos e outros bens incorporados ao ativo imobilizado(credito com base no valor de aquisicao)','Maquinas, equipamentos e outros bens incorporados ao ativo imobilizado(credito com base no valor de aquisicao)','Maquinas, equipamentos e outros bens incorporados ao ativo imobilizado(credito com base no valor de aquisicao)'})
AADD(aSx5,{cFilX5,'MZ','11','Amortizacao e Depreciacao de edificacoes e benfeitorias em imoveis','Amortizacao e Depreciacao de edificacoes e benfeitorias em imoveis','Amortizacao e Depreciacao de edificacoes e benfeitorias em imoveis'})
AADD(aSx5,{cFilX5,'MZ','12','Devolucao de Venas Sujeitas a Incidencia Nao-Cumulativa','Devolucao de Venas Sujeitas a Incidencia Nao-Cumulativa','Devolucao de Venas Sujeitas a Incidencia Nao-Cumulativa'})
AADD(aSx5,{cFilX5,'MZ','13','Outras Operacoes com Direito a Credito','Outras Operacoes com Direito a Credito','Outras Operacoes com Direito a Credito'})
AADD(aSx5,{cFilX5,'MZ','14','Atividade de Transporte de Cargas - Subcontratacao','Atividade de Transporte de Cargas - Subcontratacao','Atividade de Transporte de Cargas - Subcontratacao'})
AADD(aSx5,{cFilX5,'MZ','15','Atividade Imobiliaria - Custo incorrido de Unidade Imobiliaria','Atividade Imobiliaria - Custo incorrido de Unidade Imobiliaria','Atividade Imobiliaria - Custo incorrido de Unidade Imobiliaria'})
AADD(aSx5,{cFilX5,'MZ','16','Atividade Imobiliaria - Custo Orcado de unidade nao concluida','Atividade Imobiliaria - Custo Orcado de unidade nao concluida','Atividade Imobiliaria - Custo Orcado de unidade nao concluida'})
AADD(aSx5,{cFilX5,'MZ','17','Atividade de Prestacao de Servicos de Limpeza, Conservacao e Manutencao - vale-transporte, vale-refeicao ou vale-alimentacao, fardamento ou uniforme','Atividade de Prestacao de Servicos de Limpeza, Conservacao e Manutencao - vale-transporte, vale-refeicao ou vale-alimentacao, fardamento ou uniforme','Atividade de Prestacao de Servicos de Limpeza, Conservacao e Manutencao - vale-transporte, vale-refeicao ou vale-alimentacao, fardamento ou uniforme'})
AADD(aSx5,{cFilX5,'MZ','18','Estoque de abertura de bens','Estoque de abertura de bens','Estoque de abertura de bens'})
AADD(aSx5,{cFilX5,'00','VB','INDICADOR DA NATUREZA DA PESSOA JURIDICA','INDICADOR DA NATUREZA DA PESSOA JURIDICA','INDICADOR DA NATUREZA DA PESSOA JURIDICA'})
AADD(aSx5,{cFilX5,'VB','00','PESSOA JURIDICA EM GERAL(NAO PARTICIPANTE SCP)','PESSOA JURIDICA EM GERAL(NAO PARTICIPANTE SCP)','PESSOA JURIDICA EM GERAL(NAO PARTICIPANTE SCP)'})
AADD(aSx5,{cFilX5,'VB','01','SOCIEDADE COOPERATIVA(NAO PARTICIPANTE SCP)','SOCIEDADE COOPERATIVA(NAO PARTICIPANTE SCP)','SOCIEDADE COOPERATIVA(NAO PARTICIPANTE SCP)'})
AADD(aSx5,{cFilX5,'VB','02','ENTIDADE SUJEITA A PIS SOBRE FOLHA DE SALARIO','ENTIDADE SUJEITA A PIS SOBRE FOLHA DE SALARIO','ENTIDADE SUJEITA A PIS SOBRE FOLHA DE SALARIO'})
AADD(aSx5,{cFilX5,'VB','03','PESSOA JURIDICA EM GERAL PARTICIPANTE DE SCP','PESSOA JURIDICA EM GERAL PARTICIPANTE DE SCP','PESSOA JURIDICA EM GERAL PARTICIPANTE DE SCP'})
AADD(aSx5,{cFilX5,'VB','04','SOCIEDADE COOPERATIVA PARTICIPANTE DE SCP','SOCIEDADE COOPERATIVA PARTICIPANTE DE SCP','SOCIEDADE COOPERATIVA PARTICIPANTE DE SCP'})
AADD(aSx5,{cFilX5,'VB','05','SOCIEDADE EM CONTA PARTICIPACAO SCP','SOCIEDADE EM CONTA PARTICIPACAO SCP','SOCIEDADE EM CONTA PARTICIPACAO SCP'})

AADD(aSx5,{cFilX5,'00','VL','INDICADOR DE ATIVIDADE PREPONDERANTE ','INDICADOR DE ATIVIDADE PREPONDERANTE ','INDICADOR DE ATIVIDADE PREPONDERANTE '})
AADD(aSx5,{cFilX5,'VL','0','INDUSTRIAL OU EQUIPARADO A INDUSTRIAL','INDUSTRIAL OU EQUIPARADO A INDUSTRIAL','INDUSTRIAL OU EQUIPARADO A INDUSTRIAL'})
AADD(aSx5,{cFilX5,'VL','1','PRESTADOR DE SERVICO','PRESTADOR DE SERVICO','PRESTADOR DE SERVICO'})
AADD(aSx5,{cFilX5,'VL','2','ATIVIDADE DE COMERCIO','ATIVIDADE DE COMERCIO','ATIVIDADE DE COMERCIO'})
AADD(aSx5,{cFilX5,'VL','3','PESSOAS JURIDICAS REFERIDAS NO ART 3 DA LEI 9.718 DE 98','PESSOAS JURIDICAS REFERIDAS NO ART 3 DA LEI 9.718 DE 98','PESSOAS JURIDICAS REFERIDAS NO ART 3 DA LEI 9.718 DE 98'})
AADD(aSx5,{cFilX5,'VL','4','ATIVIDADE IMOBILIARIA','ATIVIDADE IMOBILIARIA','ATIVIDADE IMOBILIARIA'})
AADD(aSx5,{cFilX5,'VL','9','OUTROS','OUTROS','OUTROS'})

AADD(aSx5,{cFilX5,'00','VN','INDICADOR DO BLOCO I EFD CONTRIBUICOES ','INDICADOR DO BLOCO I EFD CONTRIBUICOES ','INDICADOR DO BLOCO I EFD CONTRIBUICOES '})
AADD(aSx5,{cFilX5,'VN','01','EXCLUSIVAMENTE INSTITUICAO FINANCEIRA E ASSEMELHADAS   ','EXCLUSIVAMENTE INSTITUICAO FINANCEIRA E ASSEMELHADAS   ','EXCLUSIVAMENTE INSTITUICAO FINANCEIRA E ASSEMELHADAS   '})
AADD(aSx5,{cFilX5,'VN','02','EXCLUSIVAMENTE OPERACOES DE SEGUROS PRIVADOS','EXCLUSIVAMENTE OPERACOES DE SEGUROS PRIVADOS','EXCLUSIVAMENTE OPERACOES DE SEGUROS PRIVADOS'})
AADD(aSx5,{cFilX5,'VN','03','EXCLUSIVAMENTE OPERACOES DE PREVIDENCIA COMPLEMENTAR   ','EXCLUSIVAMENTE OPERACOES DE PREVIDENCIA COMPLEMENTAR   ','EXCLUSIVAMENTE OPERACOES DE PREVIDENCIA COMPLEMENTAR   '})
AADD(aSx5,{cFilX5,'VN','04','EXCLUSIVAMENTE OPERACOES DE CAPITALIZACAO              ','EXCLUSIVAMENTE OPERACOES DE CAPITALIZACAO               ','EXCLUSIVAMENTE OPERACOES DE CAPITALIZACAO              '})
AADD(aSx5,{cFilX5,'VN','05','EXCLUSIVAMENTE DE PLANOS DE ASSISTENCIA A SAUDE','EXCLUSIVAMENTE DE PLANOS DE ASSISTENCIA A SAUDE','EXCLUSIVAMENTE DE PLANOS DE ASSISTENCIA A SAUDE'})
AADD(aSx5,{cFilX5,'VN','06','REALIZOU OPERACOES A MAIS DE UM DOS ITENS ACIMA        ','REALIZOU OPERACOES A MAIS DE UM DOS ITENS ACIMA        ','REALIZOU OPERACOES A MAIS DE UM DOS ITENS ACIMA        '})

AADD(aSx5,{cFilX5,'00','VQ','INDICADOR DO TIPO DE SOCIEDADE COOPERATIVA              ','INDICADOR DO TIPO DE SOCIEDADE COOPERATIVA              ','INDICADOR DO TIPO DE SOCIEDADE COOPERATIVA              '})
AADD(aSx5,{cFilX5,'VQ','01','COOPERATIVA DE PRODUCAO AGROPECUARIA                   ','COOPERATIVA DE PRODUCAO AGROPECUARIA                   ','COOPERATIVA DE PRODUCAO AGROPECUARIA                    '})
AADD(aSx5,{cFilX5,'VQ','02','COOPERATIVA DE CONSUMO                                 ','COOPERATIVA DE CONSUMO                                 ','COOPERATIVA DE CONSUMO                                 '})
AADD(aSx5,{cFilX5,'VQ','03','COOPERATIVA DE CREDITO                                 ','COOPERATIVA DE CREDITO                                 ','COOPERATIVA DE CREDITO                                 '})
AADD(aSx5,{cFilX5,'VQ','04','COOPERATIVA DE ELETRIFICACAO RURAL                     ','COOPERATIVA DE ELETRIFICACAO RURAL                     ','COOPERATIVA DE ELETRIFICACAO RURAL                     '})
AADD(aSx5,{cFilX5,'VQ','05','COOPERATIVA DE TRANSPORTE RODOVIARIO DE CARGAS         ','COOPERATIVA DE TRANSPORTE RODOVIARIO DE CARGAS         ','COOPERATIVA DE TRANSPORTE RODOVIARIO DE CARGAS         '})

AADD(aSx5,{cFilX5,'00','VV','INDICADOR DE SITUACAO ESPECIAL              ','INDICADOR DE SITUACAO ESPECIAL              ','INDICADOR DE SITUACAO ESPECIAL              '})
AADD(aSx5,{cFilX5,'VV','0','ABERTURA','ABERTURA                   ','ABERTURA                    '})
AADD(aSx5,{cFilX5,'VV','1','CISÃO','CISÃO                                ','CISÃO                                 '})
AADD(aSx5,{cFilX5,'VV','2','FUSÃO                                 ','FUSÃO                                 ','FUSÃO                                 '})
AADD(aSx5,{cFilX5,'VV','3','INCORPORAÇÃO','INCORPORAÇÃO                     ','INCORPORAÇÃO                     '})
AADD(aSx5,{cFilX5,'VV','4','ENCERRAMENTO','ENCERRAMENTO         ','ENCERRAMENTO         '})

SX5->(dbSetOrder(1))

If SX5->(dbSeek(cFilX5+'VL'+'5'))
	RecLock("SX5",.F.)
	SX5->(dbDelete())
	MsUnLock()
EndIf
If SX5->(dbSeek(cFilX5+'MZ'+'09'))
	RecLock("SX5",.F.)
	X5_DESCRI	:='Maq/Equip/Outros Bens Incorp. Ativo Imobil(Depreciacao)'
	X5_DESCSPA 	:='Maq/Equip/Outros Bens Incorp. Ativo Imobil(Depreciacao)'
	X5_DESCENG 	:='Maq/Equip/Outros Bens Incorp. Ativo Imobil(Depreciacao)'
	MsUnLock()
EndIf
If SX5->(dbSeek(cFilX5+'MZ'+'10'))
	RecLock("SX5",.F.)
	X5_DESCRI	:='Maq/Equip/Outros Bens Incorp. Ativo Imobil(Aquisicao)'
	X5_DESCSPA 	:='Maq/Equip/Outros Bens Incorp. Ativo Imobil(Aquisicao)'
	X5_DESCENG 	:='Maq/Equip/Outros Bens Incorp. Ativo Imobil(Aquisicao)'
	MsUnLock()
EndIf
If SX5->(dbSeek(cFilX5+'MZ'+'12'))
	RecLock("SX5",.F.)
	X5_DESCRI	:='Devol. de Vendas Sujeitas a Incidencia Nao-Cumulativa'
	X5_DESCSPA 	:='Devol. de Vendas Sujeitas a Incidencia Nao-Cumulativa'
	X5_DESCENG 	:='Devol. de Vendas Sujeitas a Incidencia Nao-Cumulativa'
	MsUnLock()
EndIf
If SX5->(dbSeek(cFilX5+'GQ'+'00'))
	RecLock("SX5",.F.)
	X5_DESCRI		:='Motivo de NÃO Retenção'
	X5_DESCSPA 	:='Motivo de NÃO Retenção'
	X5_DESCENG 	:='Motivo de NÃO Retenção'
	MsUnLock()
EndIf
If SX5->(dbSeek(cFilX5+'GQ'+'03'))
	RecLock("SX5",.F.)
	X5_DESCRI		:='Regime de Estimativa'
	X5_DESCSPA 	:='Regime de Estimativa'
	X5_DESCENG 	:='Regime de Estimativa'
	MsUnLock()
EndIf
If SX5->(dbSeek(cFilX5+'GQ'+'04'))
	RecLock("SX5",.F.)
	X5_DESCRI		:='Isenta do ISSQN'
	X5_DESCSPA 	:='Isenta do ISSQN'
	X5_DESCENG 	:='Isenta do ISSQN'
	MsUnLock()
EndIf
If SX5->(dbSeek(cFilX5+'GQ'+'05'))
	RecLock("SX5",.F.)
	X5_DESCRI		:='Tributação Fora do Municipio'
	X5_DESCSPA 	:='Tributação Fora do Municipio'
	X5_DESCENG 	:='Tributação Fora do Municipio'
	MsUnLock()
EndIf
If SX5->(dbSeek(cFilX5+'GQ'+'07'))
	RecLock("SX5",.F.)
	X5_DESCRI		:='Incentivador Cultural'
	X5_DESCSPA 	:='Incentivador Cultural'
	X5_DESCENG 	:='Incentivador Cultural'
	MsUnLock()
EndIf
If SX5->(dbSeek(cFilX5+'GQ'+'09'))
	RecLock("SX5",.F.)
	X5_DESCRI		:='Profissional Autonomo Inscrito na Prefeitura'
	X5_DESCSPA 	:='Profissional Autonomo Inscrito na Prefeitura'
	X5_DESCENG 	:='Profissional Autonomo Inscrito na Prefeitura'
	MsUnLock()
EndIf


AADD(aSx5,{cFilX5,'00','ZM','ID RECOPI									 ','ID RECOPI                                 ','ID RECOPI                                 '})
AADD(aSx5,{cFilX5,'ZM','01','000000										 ','000000                                    ','000000                                    '})
AADD(aSx5,{cFilX5,'00','ZN','ID SOLICITACAO RECOPI						 ','ID SOLICITACAO RECOPI                     ','ID SOLICITACAO RECOPI                     '})
AADD(aSx5,{cFilX5,'ZN','01','INTERNA									 ','INTERNA                                   ','INTERNA                                   '})
AADD(aSx5,{cFilX5,'ZN','02','IMPORTACAO									 ','IMPORTACAO                                ','IMPORTACAO                                '})
AADD(aSx5,{cFilX5,'ZN','03','REMESSA INTERESTADUAL						 ','REMESSA INTERESTADUAL                     ','REMESSA INTERESTADUAL                     '})
AADD(aSx5,{cFilX5,'ZN','04','ENTRADA INTERESTADUAL						 ','ENTRADA INTERESTADUAL                     ','ENTRADA INTERESTADUAL                     '})
AADD(aSx5,{cFilX5,'ZN','05','INDUSTRIALIZACAO REMESSA INTERNA			 ','INDUSTRIALIZACAO REMESSA INTERNA          ','INDUSTRIALIZACAO REMESSA INTERNA          '})
AADD(aSx5,{cFilX5,'ZN','06','INDUSTRIALIZACAO REMESSA INTERESTADUAL	 	 ','INDUSTRIALIZACAO REMESSA INTERESTADUAL    ','INDUSTRIALIZACAO REMESSA INTERESTADUAL    '})
AADD(aSx5,{cFilX5,'ZN','07','INDUSTRIALIZACAO RECEBIMENTO INTERESTADUAL  ','INDUSTRIALIZACAO RECEBIMENTO INTERESTADUAL','INDUSTRIALIZACAO RECEBIMENTO INTERESTADUAL'})
AADD(aSx5,{cFilX5,'ZN','08','ARMAZEM REMESSA INTERNA                   	 ','ARMAZEM REMESSA INTERNA                   ','ARMAZEM REMESSA INTERNA                   '})
AADD(aSx5,{cFilX5,'ZN','09','ARMAZEM REMESSA INTERESTADUAL             	 ','ARMAZEM REMESSA INTERESTADUAL             ','ARMAZEM REMESSA INTERESTADUAL             '})
AADD(aSx5,{cFilX5,'ZN','10','ARMAZEM RECEBIMENTO INTERESTADUAL 		 	 ','ARMAZEM RECEBIMENTO INTERESTADUAL 		  ','ARMAZEM RECEBIMENTO INTERESTADUAL  	   '})
AADD(aSx5,{cFilX5,'ZN','11','JUDICIAL REMESSA							 ','JUDICIAL REMESSA 						  ','JUDICIAL REMESSA  						   '})
AADD(aSx5,{cFilX5,'ZN','12','JUDICIAL RECEBIMENTO						 ','JUDICIAL RECEBIMENTO				  	  ','JUDICIAL RECEBIMENTO					   '})
AADD(aSx5,{cFilX5,'ZN','13','JUDICIAL ARMAZEM REMESSA					 ','JUDICIAL ARMAZEM REMESSA 		          ','JUDICIAL ARMAZEM REMESSA  		  		   '})
AADD(aSx5,{cFilX5,'ZN','14','JUDICIAL ARMAZEM RECEBIMENTO				 ','JUDICIAL ARMAZEM RECEBIMENTO 		 	  ','JUDICIAL ARMAZEM RECEBIMENTO  		  	   '})
AADD(aSx5,{cFilX5,'ZN','15','JUDICIAL INDUSTRIALIZACAO REMESSA			 ','JUDICIAL INDUSTRIALIZACAO REMESSA 		  ','JUDICIAL INDUSTRIALIZACAO REMESSA  	   '})
AADD(aSx5,{cFilX5,'ZN','16','JUDICIAL INDUSTRIALIZACAO RECEBIMENTO		 ','JUDICIAL INDUSTRIALIZACAO RECEBIMENTO 	  ','JUDICIAL INDUSTRIALIZACAO RECEBIMENTO     '})
AADD(aSx5,{cFilX5,'53','TPDP','000000','000000','000000'})
AADD(aSx5,{cFilX5,'00','ZR','Tipo de Credito PIS/COFINS','Tipo de Credito PIS/COFINS','Tipo de Credito PIS/COFINS'})
AADD(aSx5,{cFilX5,'ZR','101','Tributada no mercado interno – Alíquota Básica','Tributada no mercado interno – Alíquota Básica','Tributada no mercado interno – Alíquota Básica'})
AADD(aSx5,{cFilX5,'ZR','102','Tributada no mercado interno – Alíquotas Diferenciadas','Tributada no mercado interno – Alíquotas Diferenciadas','Tributada no mercado interno – Alíquotas Diferenciadas'})
AADD(aSx5,{cFilX5,'ZR','103','Tributada no mercado interno – Alíq. Unidade de Produto','Tributada no mercado interno – Alíq. Unidade de Produto','Tributada no mercado interno – Alíq. Unidade de Produto'})
AADD(aSx5,{cFilX5,'ZR','104','Tributada no mercado interno – Estoque de Abertura','Tributada no mercado interno – Estoque de Abertura','Tributada no mercado interno – Estoque de Abertura'})
AADD(aSx5,{cFilX5,'ZR','105','Tributada no mercado interno – Aqui. Embalagens para revenda','Tributada no mercado interno – Aqui. Embalagens para revenda','Tributada no mercado interno – Aqui. Embalagens para revenda'})
AADD(aSx5,{cFilX5,'ZR','106','Tributada no mercado interno – Presumido da Agroindústria','Tributada no mercado interno – Presumido da Agroindústria','Tributada no mercado interno – Presumido da Agroindústria'})
AADD(aSx5,{cFilX5,'ZR','108','Tributada no mercado interno – Importação','Tributada no mercado interno – Importação','Tributada no mercado interno – Importação'})
AADD(aSx5,{cFilX5,'ZR','109','Tributada no mercado interno – Atividade Imobiliária','Tributada no mercado interno – Atividade Imobiliária','Tributada no mercado interno – Atividade Imobiliária'})
AADD(aSx5,{cFilX5,'ZR','199','Tributada no mercado interno – Outros','Tributada no mercado interno – Outros','Tributada no mercado interno – Outros'})
AADD(aSx5,{cFilX5,'ZR','201','Não tributada no mer. interno – Alíquota Básica','Não tributada no mer. interno – Alíquota Básica','Não tributada no mer. interno – Alíquota Básica'})
AADD(aSx5,{cFilX5,'ZR','202','Não tributada no mer. interno – Alíquotas Diferenciadas','Não tributada no mer. interno – Alíquotas Diferenciadas','Não tributada no mer. interno – Alíquotas Diferenciadas'})
AADD(aSx5,{cFilX5,'ZR','203','Não tributada no mer. interno – Alíq. Unidade de Produto','Não tributada no mer. interno – Alíq. Unidade de Produto','Não tributada no mer. interno – Alíq. Unidade de Produto'})
AADD(aSx5,{cFilX5,'ZR','204','Não tributada no mer. interno – Estoque de Abertura','Não tributada no mer. interno – Estoque de Abertura','Não tributada no mer. interno – Estoque de Abertura'})
AADD(aSx5,{cFilX5,'ZR','205','Não tributada no mer. interno – Aqui. Embalagens para revenda','Não tributada no mer. interno – Aqui. Embalagens para revenda','Não tributada no mer. interno – Aqui. Embalagens para revenda'})
AADD(aSx5,{cFilX5,'ZR','206','Não tributada no mer. interno – Presumido da Agroindústria','Não tributada no mer. interno – Presumido da Agroindústria','Não tributada no mer. interno – Presumido da Agroindústria'})
AADD(aSx5,{cFilX5,'ZR','208','Não tributada no mer. interno – Importação','Não tributada no mer. interno – Importação','Não tributada no mer. interno – Importação'})
AADD(aSx5,{cFilX5,'ZR','299','Não tributada no mer. interno – Outros','Não tributada no mer. interno – Outros','Não tributada no mer. interno – Outros'})
AADD(aSx5,{cFilX5,'ZR','301','Receita de exportação – Alíquota Básica','Receita de exportação – Alíquota Básica','Receita de exportação – Alíquota Básica'})
AADD(aSx5,{cFilX5,'ZR','302','Receita de exportação – Alíquotas Diferenciadas','Receita de exportação – Alíquotas Diferenciadas','Receita de exportação – Alíquotas Diferenciadas'})
AADD(aSx5,{cFilX5,'ZR','303','Receita de exportação – Alíquota por Unidade de Produto','Receita de exportação – Alíquota por Unidade de Produto','Receita de exportação – Alíquota por Unidade de Produto'})
AADD(aSx5,{cFilX5,'ZR','304','Receita de exportação – Estoque de Abertura','Receita de exportação – Estoque de Abertura','Receita de exportação – Estoque de Abertura'})
AADD(aSx5,{cFilX5,'ZR','305','Receita de exportação – Aquisição Embalagens para revenda','Receita de exportação – Aquisição Embalagens para revenda','Receita de exportação – Aquisição Embalagens para revenda'})
AADD(aSx5,{cFilX5,'ZR','306','Receita de exportação – Presumido da Agroindústria','Receita de exportação – Presumido da Agroindústria','Receita de exportação – Presumido da Agroindústria'})
AADD(aSx5,{cFilX5,'ZR','308','Receita de exportação – Importação','Receita de exportação – Importação','Receita de exportação – Importação'})
AADD(aSx5,{cFilX5,'ZR','399','Receita de exportação – Outros','Receita de exportação – Outros','Receita de exportação – Outros'})

AADD(aSx5,{cFilX5,'00','ZV','Grupo - TES Inteligente','Grupo - TES Inteligente','Grupo - TES Inteligente'})
AADD(aSx5,{cFilX5,'ZV','0001','Grupo TES Inteligente 0001','Grupo TES Inteligente 0001','Grupo TES Inteligente 0001'})

AADD(aSx5,{cFilX5,'00','MY','Código da Contribuição (4.3.5)','Código da Contribuição (4.3.5)','Código da Contribuição (4.3.5)'})
AADD(aSx5,{cFilX5,'MY','01','Contribuição não-cumulativa apurada a alíquota básica','Contribuição não-cumulativa apurada a alíquota básica','Contribuição não-cumulativa apurada a alíquota básica'})
AADD(aSx5,{cFilX5,'MY','02','Contribuição não-cumulativa apurada a alíquotas diferenciadas','Contribuição não-cumulativa apurada a alíquotas diferenciadas','Contribuição não-cumulativa apurada a alíquotas diferenciadas'})
AADD(aSx5,{cFilX5,'MY','03','Contribuição não-cumulativa apurada a alíquota por unidade de medida de produto','Contribuição não-cumulativa apurada a alíquota por unidade de medida de produto','Contribuição não-cumulativa apurada a alíquota por unidade de medida de produto'})
AADD(aSx5,{cFilX5,'MY','04','Contribuição não-cumulativa apurada a alíquota básica - Atividade Imobiliária','Contribuição não-cumulativa apurada a alíquota básica - Atividade Imobiliária','Contribuição não-cumulativa apurada a alíquota básica - Atividade Imobiliária'})
AADD(aSx5,{cFilX5,'MY','31','Contribuição apurada por substituição tributária','Contribuição apurada por substituição tributária','Contribuição apurada por substituição tributária'})
AADD(aSx5,{cFilX5,'MY','32','Contribuição apurada por substituição tributária - Vendas à Zona Franca de Manaus','Contribuição apurada por substituição tributária - Vendas à Zona Franca de Manaus','Contribuição apurada por substituição tributária - Vendas à Zona Franca de Manaus'})
AADD(aSx5,{cFilX5,'MY','51','Contribuição cumulativa apurada a alíquota básica','Contribuição cumulativa apurada a alíquota básica','Contribuição cumulativa apurada a alíquota básica'})
AADD(aSx5,{cFilX5,'MY','52','Contribuição cumulativa apurada a alíquotas diferenciadas','Contribuição cumulativa apurada a alíquotas diferenciadas','Contribuição cumulativa apurada a alíquotas diferenciadas'})
AADD(aSx5,{cFilX5,'MY','53','Contribuição cumulativa apurada a alíquota por unidade de medida de produto','Contribuição cumulativa apurada a alíquota por unidade de medida de produto','Contribuição cumulativa apurada a alíquota por unidade de medida de produto'})
AADD(aSx5,{cFilX5,'MY','54','Contribuição cumulativa apurada a alíquota básica - Atividade Imobiliária','Contribuição cumulativa apurada a alíquota básica - Atividade Imobiliária','Contribuição cumulativa apurada a alíquota básica - Atividade Imobiliária'})
AADD(aSx5,{cFilX5,'MY','70','Contribuição apurada da Atividade Imobiliária - RET','Contribuição apurada da Atividade Imobiliária - RET','Contribuição apurada da Atividade Imobiliária - RET'})
AADD(aSx5,{cFilX5,'MY','71','Contribuição apurada de SCP - Incidência Não Cumulativa','Contribuição apurada de SCP - Incidência Não Cumulativa','Contribuição apurada de SCP - Incidência Não Cumulativa'})
AADD(aSx5,{cFilX5,'MY','72','Contribuição apurada de SCP - Incidência Cumulativa','Contribuição apurada de SCP - Incidência Cumulativa','Contribuição apurada de SCP - Incidência Cumulativa'})
AADD(aSx5,{cFilX5,'MY','99','Contribuição para o PIS/Pasep - Folha de Salários','Contribuição para o PIS/Pasep - Folha de Salários','Contribuição para o PIS/Pasep - Folha de Salários'})
AADD(aSx5,{cFilX5,'00','MW','Tabela Código de Ajustes de Contribuição ou Créditos(4.3.8)','Tabela Código de Ajustes de Contribuição ou Créditos(4.3.8)','Tabela Código de Ajustes de Contribuição ou Créditos(4.3.8)'})
AADD(aSx5,{cFilX5,'MW','01','Ajuste Oriundo de Ação Judicial','Ajuste Oriundo de Ação Judicial','Ajuste Oriundo de Ação Judicial'})
AADD(aSx5,{cFilX5,'MW','02','Ajuste Oriundo de Processo Administrativo','Ajuste Oriundo de Processo Administrativo','Ajuste Oriundo de Processo Administrativo'})
AADD(aSx5,{cFilX5,'MW','03','Ajuste Oriundo da Legislação Tributária','Ajuste Oriundo da Legislação Tributária','Ajuste Oriundo da Legislação Tributária'})
AADD(aSx5,{cFilX5,'MW','04','Ajuste Oriundo Especificamente do RTT','Ajuste Oriundo Especificamente do RTT','Ajuste Oriundo Especificamente do RTT'})
AADD(aSx5,{cFilX5,'MW','05','Ajuste Oriundo de Outras Situações','Ajuste Oriundo de Outras Situações','Ajuste Oriundo de Outras Situações'})
AADD(aSx5,{cFilX5,'MW','06','Estorno','Estorno','Estorno'})
AADD(aSx5,{cFilX5,'00','GQ','Mot de não Ret DESBH','Mot de não Ret DESBH','Mot de não Ret DESBH'})
AADD(aSx5,{cFilX5,'GQ','01','Não Retido','Não Retido','Não Retido'})
AADD(aSx5,{cFilX5,'GQ','02','Imunidade Tributária','Imunidade Tributária','Imunidade Tributária'})
AADD(aSx5,{cFilX5,'GQ','03','Regime de Estimativa em BH','Regime de Estimativa em BH','Regime de Estimativa em BH'})
AADD(aSx5,{cFilX5,'GQ','04','Isenta do ISSQN em BH','Isenta do ISSQN em BH','Isenta do ISSQN em BH'})
AADD(aSx5,{cFilX5,'GQ','05','Tributação fora de BH','Tributação fora de BH','Tributação fora de BH'})
AADD(aSx5,{cFilX5,'GQ','06','SPL - Sociedade de Profissionais Liberais','SPL - Sociedade de Profissionais Liberais','SPL - Sociedade de Profissionais Liberais'})
AADD(aSx5,{cFilX5,'GQ','07','Incentivador Cultural em BH','Incentivador Cultural em BH','Incentivador Cultural em BH'})
AADD(aSx5,{cFilX5,'GQ','08','Exigibilidade do ISSQN Suspensa por Decisão Judicial','Exigibilidade do ISSQN Suspensa por Decisão Judicial','Exigibilidade do ISSQN Suspensa por Decisão Judicial'})
AADD(aSx5,{cFilX5,'GQ','09','Profissional Autonomo Inscrito na PBH','Profissional Autonomo Inscrito na PBH','Profissional Autonomo Inscrito na PBH'})
AADD(aSx5,{cFilX5,'GQ','10','Não Incidência/Reembolso/Repasse','Não Incidência/Reembolso/Repasse','Não Incidência/Reembolso/Repasse'})
AADD(aSx5,{cFilX5,'GQ','11','Não disponível na DES 3.0','Não disponível na DES 3.0','Não disponível na DES 3.0'})
AADD(aSx5,{cFilX5,'GQ','12','Cartórios','Cartórios','Cartórios'})
AADD(aSx5,{cFilX5,'GQ','13','PROEMP','PROEMP','PROEMP'})
AADD(aSx5,{cFilX5,'GQ','14','MEI - Microempreendedor Indivudual','MEI - Microempreendedor Indivudual','MEI - Microempreendedor Indivudual'})
AADD(aSx5,{cFilX5,'GQ','15','Desobrigado Legalmente','Desobrigado Legalmente','Desobrigado Legalmente'})
AADD(aSx5,{cFilX5,'GQ','16','ISSQN Retido','ISSQN Retido','ISSQN Retido'})
AADD(aSx5,{cFilX5,'GQ','17','Exportação','Exportação','Exportação'})
AADD(aSx5,{cFilX5,'GQ','18','Depósito em Juizo','Depósito em Juizo','Depósito em Juizo'})
AADD(aSx5,{cFilX5,'GQ','19','Medida liminar/cautelar','Medida liminar/cautelar','Medida liminar/cautelar'})
AADD(aSx5,{cFilX5,'S0','3','Nacional-Merc/bem Cont de Import sup 40% e inf ou igual 70%','Nacional-Merc/bem Cont de Import sup 40% e inf ou igual 70%','Nacional-Merc/bem Cont de Import sup 40% e inf ou igual 70%'})
AADD(aSx5,{cFilX5,'S0','4','Nacional, prod em conf com os proc produtivos básicos','Nacional, prod em conf com os proc produtivos básicos','Nacional, prod em conf com os proc produtivos básicos'})
AADD(aSx5,{cFilX5,'S0','5','Nacional-Merc/bem com Cont de Import inf ou igual a 40%','Nacional-Merc/bem com Cont de Import inf ou igual a 40%','Nacional-Merc/bem com Cont de Import inf ou igual a 40%'})
AADD(aSx5,{cFilX5,'S0','6','Estr-Import dir,sem similar nac,consta na lista CAMEX','Estr-Import dir,sem similar nac,consta na lista CAMEX','Estr-Import dir,sem similar nac,consta na lista CAMEX'})
AADD(aSx5,{cFilX5,'S0','7','Estr-Adq intern,sem similar nac,consta na lista CAMEX','Estr-Adq intern,sem similar nac,consta na lista CAMEX','Estr-Adq intern,sem similar nac,consta na lista CAMEX'})
AADD(aSx5,{cFilX5,'S0','8','Nacional-Merc/bem com Cont de Import superior a 70%','Nacional-Merc/bem com Cont de Import superior a 70%','Nacional-Merc/bem com Cont de Import superior a 70%'})
AADD(aSx5,{cFilX5,'00','MY','Código da Contribuição (4.3.5)','Código da Contribuição (4.3.5)','Código da Contribuição (4.3.5)'})
AADD(aSx5,{cFilX5,'MY','01','Contribuição não-cumulativa apurada a alíquota básica','Contribuição não-cumulativa apurada a alíquota básica','Contribuição não-cumulativa apurada a alíquota básica'})
AADD(aSx5,{cFilX5,'MY','02','Contribuição não-cumulativa apurada a alíquotas diferenciadas','Contribuição não-cumulativa apurada a alíquotas diferenciadas','Contribuição não-cumulativa apurada a alíquotas diferenciadas'})
AADD(aSx5,{cFilX5,'MY','03','Contribuição não-cumulativa apurada a alíquota por unidade de medida de produto','Contribuição não-cumulativa apurada a alíquota por unidade de medida de produto','Contribuição não-cumulativa apurada a alíquota por unidade de medida de produto'})
AADD(aSx5,{cFilX5,'MY','04','Contribuição não-cumulativa apurada a alíquota básica - Atividade Imobiliária','Contribuição não-cumulativa apurada a alíquota básica - Atividade Imobiliária','Contribuição não-cumulativa apurada a alíquota básica - Atividade Imobiliária'})
AADD(aSx5,{cFilX5,'MY','31','Contribuição apurada por substituição tributária','Contribuição apurada por substituição tributária','Contribuição apurada por substituição tributária'})
AADD(aSx5,{cFilX5,'MY','32','Contribuição apurada por substituição tributária - Vendas à Zona Franca de Manaus','Contribuição apurada por substituição tributária - Vendas à Zona Franca de Manaus','Contribuição apurada por substituição tributária - Vendas à Zona Franca de Manaus'})
AADD(aSx5,{cFilX5,'MY','51','Contribuição cumulativa apurada a alíquota básica','Contribuição cumulativa apurada a alíquota básica','Contribuição cumulativa apurada a alíquota básica'})
AADD(aSx5,{cFilX5,'MY','52','Contribuição cumulativa apurada a alíquotas diferenciadas','Contribuição cumulativa apurada a alíquotas diferenciadas','Contribuição cumulativa apurada a alíquotas diferenciadas'})
AADD(aSx5,{cFilX5,'MY','53','Contribuição cumulativa apurada a alíquota por unidade de medida de produto','Contribuição cumulativa apurada a alíquota por unidade de medida de produto','Contribuição cumulativa apurada a alíquota por unidade de medida de produto'})
AADD(aSx5,{cFilX5,'MY','54','Contribuição cumulativa apurada a alíquota básica - Atividade Imobiliária','Contribuição cumulativa apurada a alíquota básica - Atividade Imobiliária','Contribuição cumulativa apurada a alíquota básica - Atividade Imobiliária'})
AADD(aSx5,{cFilX5,'MY','70','Contribuição apurada da Atividade Imobiliária - RET','Contribuição apurada da Atividade Imobiliária - RET','Contribuição apurada da Atividade Imobiliária - RET'})
AADD(aSx5,{cFilX5,'MY','71','Contribuição apurada de SCP - Incidência Não Cumulativa','Contribuição apurada de SCP - Incidência Não Cumulativa','Contribuição apurada de SCP - Incidência Não Cumulativa'})
AADD(aSx5,{cFilX5,'MY','72','Contribuição apurada de SCP - Incidência Cumulativa','Contribuição apurada de SCP - Incidência Cumulativa','Contribuição apurada de SCP - Incidência Cumulativa'})
AADD(aSx5,{cFilX5,'MY','99','Contribuição para o PIS/Pasep - Folha de Salários','Contribuição para o PIS/Pasep - Folha de Salários','Contribuição para o PIS/Pasep - Folha de Salários'})
AADD(aSx5,{cFilX5,'00','MH','Código da Receita Imposto de Renda Retido','Código da Receita Imposto de Renda Retido','Código da Receita Imposto de Renda Retido'})
AADD(aSx5,{cFilX5,'MH','3208','ALUGUÉIS E ROYALTIES PAGOS A PESSOA FÍSICA','ALUGUÉIS E ROYALTIES PAGOS A PESSOA FÍSICA','ALUGUÉIS E ROYALTIES PAGOS A PESSOA FÍSICA'})
AADD(aSx5,{cFilX5,'MH','9478','ALUGUEL E ARRENDAMENTO - RESIDENTES NO EXTERIOR','ALUGUEL E ARRENDAMENTO - RESIDENTES NO EXTERIOR','ALUGUEL E ARRENDAMENTO - RESIDENTES NO EXTERIOR'})
AADD(aSx5,{cFilX5,'MH','5286','APLICAÇÕES FINANCEIRAS DE RESIDENTES NO EXTERIOR (ART. 81 L. 8981/95)','APLICAÇÕES FINANCEIRAS DE RESIDENTES NO EXTERIOR (ART. 81 L. 8981/95)','APLICAÇÕES FINANCEIRAS DE RESIDENTES NO EXTERIOR (ART. 81 L. 8981/95)'})
AADD(aSx5,{cFilX5,'MH','0490','APLICAÇÕES EM FUNDOS DE INVESTIMENTO DE CONVERSÃO DE DÉBITOS EXTERNOS','APLICAÇÕES EM FUNDOS DE INVESTIMENTO DE CONVERSÃO DE DÉBITOS EXTERNOS','APLICAÇÕES EM FUNDOS DE INVESTIMENTO DE CONVERSÃO DE DÉBITOS EXTERNOS'})
AADD(aSx5,{cFilX5,'MH','6813','FUNDOS DE INVESTIMENTO - AÇÕES','FUNDOS DE INVESTIMENTO - AÇÕES','FUNDOS DE INVESTIMENTO - AÇÕES'})
AADD(aSx5,{cFilX5,'MH','6800','APLICAÇÕES FINANCEIRAS EM FUNDOS DE INVESTIMENTO DE RENDA FIXA','APLICAÇÕES FINANCEIRAS EM FUNDOS DE INVESTIMENTO DE RENDA FIXA','APLICAÇÕES FINANCEIRAS EM FUNDOS DE INVESTIMENTO DE RENDA FIXA'})
AADD(aSx5,{cFilX5,'MH','5232','APLICAÇÕES FINANCEIRAS EM FUNDOS DE INVESTIMENTO IMOBILIÁRIO','APLICAÇÕES FINANCEIRAS EM FUNDOS DE INVESTIMENTO IMOBILIÁRIO','APLICAÇÕES FINANCEIRAS EM FUNDOS DE INVESTIMENTO IMOBILIÁRIO'})
AADD(aSx5,{cFilX5,'MH','8053','APLICAÇÕES FINANCEIRAS DE RENDA FIXA - PESSOA FÍSICA','APLICAÇÕES FINANCEIRAS DE RENDA FIXA - PESSOA FÍSICA','APLICAÇÕES FINANCEIRAS DE RENDA FIXA - PESSOA FÍSICA'})
AADD(aSx5,{cFilX5,'MH','3426','APLICAÇÕES FINANCEIRAS DE RENDA FIXA - PESSOA JURÍDICA','APLICAÇÕES FINANCEIRAS DE RENDA FIXA - PESSOA JURÍDICA','APLICAÇÕES FINANCEIRAS DE RENDA FIXA - PESSOA JURÍDICA'})
AADD(aSx5,{cFilX5,'MH','9466','BENEFÍCIOS E RESGATE DE PREVIDÊNCIA PRIVADA E FAPI - RESIDE','BENEFÍCIOS E RESGATE DE PREVIDÊNCIA PRIVADA E FAPI - RESIDE','BENEFÍCIOS E RESGATE DE PREVIDÊNCIA PRIVADA E FAPI - RESIDE'})
AADD(aSx5,{cFilX5,'MH','8673','BINGOS (DECRETO 3659/2000, ART 14,I )','BINGOS (DECRETO 3659/2000, ART 14,I )','BINGOS (DECRETO 3659/2000, ART 14,I )'})
AADD(aSx5,{cFilX5,'MH','8468','DAY-TRADE OPERAÇÕES EM BOLSA','DAY-TRADE OPERAÇÕES EM BOLSA','DAY-TRADE OPERAÇÕES EM BOLSA'})
AADD(aSx5,{cFilX5,'MH','5928','REND DECOR DECISÃO JUSTIÇA FEDERAL, EXCETO ART 12A L 7713/88','REND DECOR DECISÃO JUSTIÇA FEDERAL, EXCETO ART 12A L 7713/88','REND DECOR DECISÃO JUSTIÇA FEDERAL, EXCETO ART 12A L 7713/88'})
AADD(aSx5,{cFilX5,'MH','0924','DEMAIS RENDIMENTOS CAPITAL','DEMAIS RENDIMENTOS CAPITAL','DEMAIS RENDIMENTOS CAPITAL'})
AADD(aSx5,{cFilX5,'MH','8045','OUTROS RENDIMENTOS','OUTROS RENDIMENTOS','OUTROS RENDIMENTOS'})
AADD(aSx5,{cFilX5,'MH','7769','DEMAIS RENDIMENTOS TRANS NAVIOS','DEMAIS RENDIMENTOS TRANS NAVIOS','DEMAIS RENDIMENTOS TRANS NAVIOS'})
AADD(aSx5,{cFilX5,'MH','7594','DEPOSITO ADMINISTRATIVO','DEPOSITO ADMINISTRATIVO','DEPOSITO ADMINISTRATIVO'})
AADD(aSx5,{cFilX5,'MH','7431','DEPÓSITO JUDICIAL','DEPÓSITO JUDICIAL','DEPÓSITO JUDICIAL'})
AADD(aSx5,{cFilX5,'MH','9412','FRETES INTERNACIONAIS - RESIDENTES NO EXTERIOR','FRETES INTERNACIONAIS - RESIDENTES NO EXTERIOR','FRETES INTERNACIONAIS - RESIDENTES NO EXTERIOR'})
AADD(aSx5,{cFilX5,'MH','5557','GANHOS LÍQUIDOS EM OPERAÇÕES EM BOLSAS E ASSEMELHADOS','GANHOS LÍQUIDOS EM OPERAÇÕES EM BOLSAS E ASSEMELHADOS','GANHOS LÍQUIDOS EM OPERAÇÕES EM BOLSAS E ASSEMELHADOS'})
AADD(aSx5,{cFilX5,'MH','6904','RENDIMENTOS DE INDENIZAÇÃO POR DANOS MORAIS','RENDIMENTOS DE INDENIZAÇÃO POR DANOS MORAIS','RENDIMENTOS DE INDENIZAÇÃO POR DANOS MORAIS'})
AADD(aSx5,{cFilX5,'MH','9453','JUROS SOBRE O CAPITAL PRÓPRIO - RESIDENTES NO EXTERIOR','JUROS SOBRE O CAPITAL PRÓPRIO - RESIDENTES NO EXTERIOR','JUROS SOBRE O CAPITAL PRÓPRIO - RESIDENTES NO EXTERIOR'})
AADD(aSx5,{cFilX5,'MH','0481','JUROS E COMISSÕES EM GERAL - RESIDENTES NO EXTERIOR','JUROS E COMISSÕES EM GERAL - RESIDENTES NO EXTERIOR','JUROS E COMISSÕES EM GERAL - RESIDENTES NO EXTERIOR'})
AADD(aSx5,{cFilX5,'MH','5299','JUROS SOBRE EMPRÉSTIMOS EXTERNOS (DL 2303/86)','JUROS SOBRE EMPRÉSTIMOS EXTERNOS (DL 2303/86)','JUROS SOBRE EMPRÉSTIMOS EXTERNOS (DL 2303/86)'})
AADD(aSx5,{cFilX5,'MH','5204','JUROS INDENIZAÇÕES LUCROS CESSANTES','JUROS INDENIZAÇÕES LUCROS CESSANTES','JUROS INDENIZAÇÕES LUCROS CESSANTES'})
AADD(aSx5,{cFilX5,'MH','5706','JUROS SOBRE O CAPITAL PRÓPRIO','JUROS SOBRE O CAPITAL PRÓPRIO','JUROS SOBRE O CAPITAL PRÓPRIO'})
AADD(aSx5,{cFilX5,'MH','2932','LANÇAMENTO DE OFÍCIO','LANÇAMENTO DE OFÍCIO','LANÇAMENTO DE OFÍCIO'})
AADD(aSx5,{cFilX5,'MH','9385','MULTAS E VANTAGENS','MULTAS E VANTAGENS','MULTAS E VANTAGENS'})
AADD(aSx5,{cFilX5,'MH','5273','OPERAÇÕES DE SWAP (ART. 74 L 8981/95)','OPERAÇÕES DE SWAP (ART. 74 L 8981/95)','OPERAÇÕES DE SWAP (ART. 74 L 8981/95)'})
AADD(aSx5,{cFilX5,'MH','3249','OPERAÇÕES DE SWAP (ART. 74 L 8981/95)','OPERAÇÕES DE SWAP (ART. 74 L 8981/95)','OPERAÇÕES DE SWAP (ART. 74 L 8981/95)'})
AADD(aSx5,{cFilX5,'MH','3576','OUTROS RENDIMENTOS - COBRANÇA','OUTROS RENDIMENTOS - COBRANÇA','OUTROS RENDIMENTOS - COBRANÇA'})
AADD(aSx5,{cFilX5,'MH','5217','PAGAMENTO A BENEFICIÁRIO NÃO IDENTIFICADO','PAGAMENTO A BENEFICIÁRIO NÃO IDENTIFICADO','PAGAMENTO A BENEFICIÁRIO NÃO IDENTIFICADO'})
AADD(aSx5,{cFilX5,'MH','5944','PAGAMENTO DE PJ A PJ POR SERVIÇOS DE FACTORING','PAGAMENTO DE PJ A PJ POR SERVIÇOS DE FACTORING','PAGAMENTO DE PJ A PJ POR SERVIÇOS DE FACTORING'})
AADD(aSx5,{cFilX5,'MH','5565','PLANO DE PREVIDÊNCIA COMPLEMENTAR - TRIBUTAÇÃO EXCLUSIVA','PLANO DE PREVIDÊNCIA COMPLEMENTAR - TRIBUTAÇÃO EXCLUSIVA','PLANO DE PREVIDÊNCIA COMPLEMENTAR - TRIBUTAÇÃO EXCLUSIVA'})
AADD(aSx5,{cFilX5,'MH','0916','PRÊMIOS OBTIDOS EM CONCURSOS SORTEIOS','PRÊMIOS OBTIDOS EM CONCURSOS SORTEIOS','PRÊMIOS OBTIDOS EM CONCURSOS SORTEIOS'})
AADD(aSx5,{cFilX5,'MH','3280','REMUNERAÇÃO SOBRE SERVIÇOS PRESTADOS POR ASSOC. DE COOPERATIVA DE TRABALHO','REMUNERAÇÃO SOBRE SERVIÇOS PRESTADOS POR ASSOC. DE COOPERATIVA DE TRABALHO','REMUNERAÇÃO SOBRE SERVIÇOS PRESTADOS POR ASSOC. DE COOPERATIVA DE TRABALHO'})
AADD(aSx5,{cFilX5,'MH','1708','REMUNERAÇÃO SERVIÇOS PRESTADOS POR PESSOA JURÍDICA','REMUNERAÇÃO SERVIÇOS PRESTADOS POR PESSOA JURÍDICA','REMUNERAÇÃO SERVIÇOS PRESTADOS POR PESSOA JURÍDICA'})
AADD(aSx5,{cFilX5,'MH','9427','REMUNERAÇÃO DE DIREITOS - RESIDENTES NO EXTERIOR','REMUNERAÇÃO DE DIREITOS - RESIDENTES NO EXTERIOR','REMUNERAÇÃO DE DIREITOS - RESIDENTES NO EXTERIOR'})
AADD(aSx5,{cFilX5,'MH','3277','RENDIMENTOS DE PARTES BENEFICIÁRIAS OU DE FUNDADOR','RENDIMENTOS DE PARTES BENEFICIÁRIAS OU DE FUNDADOR','RENDIMENTOS DE PARTES BENEFICIÁRIAS OU DE FUNDADOR'})
AADD(aSx5,{cFilX5,'MH','3550','RENDIMENTO DO TRABALHO - COBRANÇA','RENDIMENTO DO TRABALHO - COBRANÇA','RENDIMENTO DO TRABALHO - COBRANÇA'})
AADD(aSx5,{cFilX5,'MH','0588','RENDIMENTO DO TRABALHO SEM VÍNCULO EMPREGATÍCIO','RENDIMENTO DO TRABALHO SEM VÍNCULO EMPREGATÍCIO','RENDIMENTO DO TRABALHO SEM VÍNCULO EMPREGATÍCIO'})
AADD(aSx5,{cFilX5,'MH','1889','RENDIMENTOS ACUMULADOS - ART. 12-A LEI Nº 7.713/1988','RENDIMENTOS ACUMULADOS - ART. 12-A LEI Nº 7.713/1988','RENDIMENTOS ACUMULADOS - ART. 12-A LEI Nº 7.713/1988'})
AADD(aSx5,{cFilX5,'MH','0561','RENDIMENTO DO TRABALHO ASSALARIADO','RENDIMENTO DO TRABALHO ASSALARIADO','RENDIMENTO DO TRABALHO ASSALARIADO'})
AADD(aSx5,{cFilX5,'MH','0473','RENDIMENTOS DO TRABALHO E DE QUALQUER NATUREZA','RENDIMENTOS DO TRABALHO E DE QUALQUER NATUREZA','RENDIMENTOS DO TRABALHO E DE QUALQUER NATUREZA'})
AADD(aSx5,{cFilX5,'MH','3223','RESGATE DE PREVIDÊNCIA PRIVADA - PF','RESGATE DE PREVIDÊNCIA PRIVADA - PF','RESGATE DE PREVIDÊNCIA PRIVADA - PF'})
AADD(aSx5,{cFilX5,'MH','0422','ROYALTIES E ASSISTÊNCIA TÉCNICA - RESIDENTES EXTERIOR','ROYALTIES E ASSISTÊNCIA TÉCNICA - RESIDENTES EXTERIOR','ROYALTIES E ASSISTÊNCIA TÉCNICA - RESIDENTES EXTERIOR'})
AADD(aSx5,{cFilX5,'MH','2063','TRIBUTAÇÃO EXCLUSIVA SOBRE REMUNERAÇÃO INDIRETA','TRIBUTAÇÃO EXCLUSIVA SOBRE REMUNERAÇÃO INDIRETA','TRIBUTAÇÃO EXCLUSIVA SOBRE REMUNERAÇÃO INDIRETA'})
AADD(aSx5,{cFilX5,'MH','6891','VIDA GERADOR DE BENEFICIO LIVRE - VGBL','VIDA GERADOR DE BENEFICIO LIVRE - VGBL','VIDA GERADOR DE BENEFICIO LIVRE - VGBL'})
AADD(aSx5,{cFilX5,'MH','5936','REND DECOR DEC JUSTIÇA TRABALHO, EXCETO ART 12A L. 7.713/88','REND DECOR DEC JUSTIÇA TRABALHO, EXCETO ART 12A L. 7.713/88','REND DECOR DEC JUSTIÇA TRABALHO, EXCETO ART 12A L. 7.713/88'})
AADD(aSx5,{cFilX5,'MH','1895','REND DECOR DECISÃO JUSTIÇA EST/DF, EXCETO ART 12A L 7713/88','REND DECOR DECISÃO JUSTIÇA EST/DF, EXCETO ART 12A L 7713/88','REND DECOR DECISÃO JUSTIÇA EST/DF, EXCETO ART 12A L 7713/88'})
AADD(aSx5,{cFilX5,'MH','5192','OBRAS AUDIOV CINEM/VIDEOF (LEI 8.685/93) - RES EXT','OBRAS AUDIOV CINEM/VIDEOF (LEI 8.685/93) - RES EXT','OBRAS AUDIOV CINEM/VIDEOF (LEI 8.685/93) - RES EXT'})
AADD(aSx5,{cFilX5,'MH','0610','TRANSPORTE RODOVIARIO INTERN CARGA-PG PJ A PF-PARAGUAI','TRANSPORTE RODOVIARIO INTERN CARGA-PG PJ A PF-PARAGUAI','TRANSPORTE RODOVIARIO INTERN CARGA-PG PJ A PF-PARAGUAI'})
AADD(aSx5,{cFilX5,'MH','6583','JUROS IRRF - (ART. 43 L.9430)','JUROS IRRF - (ART. 43 L.9430)','JUROS IRRF - (ART. 43 L.9430)'})
AADD(aSx5,{cFilX5,'MH','6380','MULTA ISOLADA - IRRF (ART. 43 L.9430)','MULTA ISOLADA - IRRF (ART. 43 L.9430)','MULTA ISOLADA - IRRF (ART. 43 L.9430)'})
AADD(aSx5,{cFilX5,'MH','3251','RENDIMENTOS DE CARDENETA DE POUPANÇA E JUROS DE LETRAS HIPOTECÁRIAS - PESSOA JURÍDICA','RENDIMENTOS DE CARDENETA DE POUPANÇA E JUROS DE LETRAS HIPOTECÁRIAS - PESSOA JURÍDICA','RENDIMENTOS DE CARDENETA DE POUPANÇA E JUROS DE LETRAS HIPOTECÁRIAS - PESSOA JURÍDICA'})
AADD(aSx5,{cFilX5,'MH','6826','FUNDO DE INVESTIMENTO MISTO','FUNDO DE INVESTIMENTO MISTO','FUNDO DE INVESTIMENTO MISTO'})
AADD(aSx5,{cFilX5,'MH','6839','FUNDOS DE INVESTIMENTO','FUNDOS DE INVESTIMENTO','FUNDOS DE INVESTIMENTO'})
AADD(aSx5,{cFilX5,'MH','6147','ALIMENTAÇÃO, ENERGIA ELÉTRICA, TRANSPORTE DE CARGAS, BENS EM GERAL','ALIMENTAÇÃO, ENERGIA ELÉTRICA, TRANSPORTE DE CARGAS, BENS EM GERAL','ALIMENTAÇÃO, ENERGIA ELÉTRICA, TRANSPORTE DE CARGAS, BENS EM GERAL'})
AADD(aSx5,{cFilX5,'MH','6150','COMBUSTÍVEL DERIVADO DE PETRÓLEO, ÁLCOOL ETÍLICO E GÁS NATURAL','COMBUSTÍVEL DERIVADO DE PETRÓLEO, ÁLCOOL ETÍLICO E GÁS NATURAL','COMBUSTÍVEL DERIVADO DE PETRÓLEO, ÁLCOOL ETÍLICO E GÁS NATURAL'})
AADD(aSx5,{cFilX5,'MH','6175','PASSAGENS AÉREAS, RODOVIÁRIAS E DEMAIS SERVIÇOS DE TRANSPORTE DE PASSAGEIROS','PASSAGENS AÉREAS, RODOVIÁRIAS E DEMAIS SERVIÇOS DE TRANSPORTE DE PASSAGEIROS','PASSAGENS AÉREAS, RODOVIÁRIAS E DEMAIS SERVIÇOS DE TRANSPORTE DE PASSAGEIROS'})
AADD(aSx5,{cFilX5,'MH','6188','SERVIÇO BANCÁRIO, CORRETAGEM, E PRESTADOS POR EMPRESAS DE SEGURO PRIVADO','SERVIÇO BANCÁRIO, CORRETAGEM, E PRESTADOS POR EMPRESAS DE SEGURO PRIVADO','SERVIÇO BANCÁRIO, CORRETAGEM, E PRESTADOS POR EMPRESAS DE SEGURO PRIVADO'})
AADD(aSx5,{cFilX5,'MH','6190','ÁGUA, TELEFONE, CORREIOS, VIGILÂNCIA, LIMPEZA, LOCAÇÃO DE MÃO DE OBRA, LOCAÇÃO DE DEMAIS SERVIÇOS','ÁGUA, TELEFONE, CORREIOS, VIGILÂNCIA, LIMPEZA, LOCAÇÃO DE MÃO DE OBRA, LOCAÇÃO DE DEMAIS SERVIÇOS','ÁGUA, TELEFONE, CORREIOS, VIGILÂNCIA, LIMPEZA, LOCAÇÃO DE MÃO DE OBRA, LOCAÇÃO DE DEMAIS SERVIÇOS'})
AADD(aSx5,{cFilX5,'MH','6256','IRPJ-IN/SRF/STN/SFC Nº04/1997','IRPJ-IN/SRF/STN/SFC Nº04/1997','IRPJ-IN/SRF/STN/SFC Nº04/1997'})
AADD(aSx5,{cFilX5,'MH','6875','PNEUS/CÂMARAS DE AR/BORRACHA ADQUIRIDO DO FABRINCANTE','PNEUS/CÂMARAS DE AR/BORRACHA ADQUIRIDO DO FABRINCANTE','PNEUS/CÂMARAS DE AR/BORRACHA ADQUIRIDO DO FABRINCANTE'})
AADD(aSx5,{cFilX5,'MH','6883','MÁQUINAS/TRATORES/VEÍCULOS DE TRANSPORTE DE PASSAGEIROS OU MERCADORIAS','MÁQUINAS/TRATORES/VEÍCULOS DE TRANSPORTE DE PASSAGEIROS OU MERCADORIAS','MÁQUINAS/TRATORES/VEÍCULOS DE TRANSPORTE DE PASSAGEIROS OU MERCADORIAS'})
AADD(aSx5,{cFilX5,'MH','8726','ALCOOL PARA FINS CARBURANTES','ALCOOL PARA FINS CARBURANTES','ALCOOL PARA FINS CARBURANTES'})
AADD(aSx5,{cFilX5,'MH','8739','GASOLINA, ÓLEO DIESEL E GLP','GASOLINA, ÓLEO DIESEL E GLP ','GASOLINA, ÓLEO DIESEL E GLP '})
AADD(aSx5,{cFilX5,'MH','8754','MEDICAMENTO E PROD. DE PERFUMARIA ADQ. IND. OU IMPORT.','MEDICAMENTO E PROD. DE PERFUMARIA ADQ. IND. OU IMPORT.','MEDICAMENTO E PROD. DE PERFUMARIA ADQ. IND. OU IMPORT.'})
AADD(aSx5,{cFilX5,'MH','8767','MEDICAMENTO E PROD. DE PERFUMARIA ADQ. DISTRIB. OU VAREJ.','MEDICAMENTO E PROD. DE PERFUMARIA ADQ. DISTRIB. OU VAREJ.','MEDICAMENTO E PROD. DE PERFUMARIA ADQ. DISTRIB. OU VAREJ.'})
AADD(aSx5,{cFilX5,'MH','8770','DEMAIS COMBUSTÍVEIS DERIVADOS DE PETRÓLEO E GÁS NATURAL','DEMAIS COMBUSTÍVEIS DERIVADOS DE PETRÓLEO E GÁS NATURAL','DEMAIS COMBUSTÍVEIS DERIVADOS DE PETRÓLEO E GÁS NATURAL'})
AADD(aSx5,{cFilX5,'MH','8835','TRANSPORTE INTERNACIONAL DE CARGAS EFETUADOS POR EMPRESAS NACIONAIS','TRANSPORTE INTERNACIONAL DE CARGAS EFETUADOS POR EMPRESAS NACIONAIS','TRANSPORTE INTERNACIONAL DE CARGAS EFETUADOS POR EMPRESAS NACIONAIS'})
AADD(aSx5,{cFilX5,'MH','8848','CONSTRUÇÃO E REPARO DE EMBARCAÇÕES','CONSTRUÇÃO E REPARO DE EMBARCAÇÕES','CONSTRUÇÃO E REPARO DE EMBARCAÇÕES'})
AADD(aSx5,{cFilX5,'MH','8850','TRANSPORTE INTERNACIONAL DE PASSAGEIROS EFETUADOS POR EMPRESAS NACIONAIS','TRANSPORTE INTERNACIONAL DE PASSAGEIROS EFETUADOS POR EMPRESAS NACIONAIS','TRANSPORTE INTERNACIONAL DE PASSAGEIROS EFETUADOS POR EMPRESAS NACIONAIS'})
AADD(aSx5,{cFilX5,'MH','9060','QUEROSENE DE AVIÃO ADQUIRIDO DO PRODUTOR','QUEROSENE DE AVIÃO ADQUIRIDO DO PRODUTOR','QUEROSENE DE AVIÃO ADQUIRIDO DO PRODUTOR'})
AADD(aSx5,{cFilX5,'VZ','OP00','Operação não realizada','Operação não realizada','Operação não realizada'})
AADD(aSx5,{cFilX5,'VZ','EA10','Compra','Compra','Compra'})
AADD(aSx5,{cFilX5,'VZ','EA20','Devolução de venda','Devolução de venda','Devolução de venda'})
AADD(aSx5,{cFilX5,'VZ','EA30','Retorno de remessa','Retorno de remessa','Retorno de remessa'})
AADD(aSx5,{cFilX5,'VZ','EA40','Devolução de remessa','Devolução de remessa','Devolução de remessa'})
AADD(aSx5,{cFilX5,'VZ','EA50','Entrada','Entrada','Entrada'})
AADD(aSx5,{cFilX5,'VZ','EA60','Transferência','Transferência','Transferência'})
AADD(aSx5,{cFilX5,'VZ','EA65','Ajuste de Estoque','Ajuste de Estoque','Ajuste de Estoque'})
AADD(aSx5,{cFilX5,'VZ','EA70','Aquisição de serviço','Aquisição de serviço','Aquisição de serviço'})
AADD(aSx5,{cFilX5,'VZ','EA80','Anulação de valor','Anulação de valor','Anulação de valor'})
AADD(aSx5,{cFilX5,'VZ','EA90','Operação financeira','Operação financeira','Operação financeira'})
AADD(aSx5,{cFilX5,'VZ','EA91','Ressarcimento de valor','Ressarcimento de valor','Ressarcimento de valor'})
AADD(aSx5,{cFilX5,'VZ','EA99','Outras entradas/aquisições','Outras entradas/aquisições','Outras entradas/aquisições'})
AADD(aSx5,{cFilX5,'VZ','SP10','Venda','Venda','Venda'})
AADD(aSx5,{cFilX5,'VZ','SP20','Devolução de compra','Devolução de compra','Devolução de compra'})
AADD(aSx5,{cFilX5,'VZ','SP30','Remessa','Remessa','Remessa'})
AADD(aSx5,{cFilX5,'VZ','SP50','Retorno','Retorno','Retorno'})
AADD(aSx5,{cFilX5,'VZ','SP60','Transferência','Transferência','Transferência'})
AADD(aSx5,{cFilX5,'VZ','SP65','Ajuste de Estoque','Ajuste de Estoque','Ajuste de Estoque'})
AADD(aSx5,{cFilX5,'VZ','SP70','Prestação de serviço','Prestação de serviço','Prestação de serviço'})
AADD(aSx5,{cFilX5,'VZ','SP80','Anulação de valor','Anulação de valor','Anulação de valor'})
AADD(aSx5,{cFilX5,'VZ','SP90','Operação financeira','Operação financeira','Operação financeira'})
AADD(aSx5,{cFilX5,'VZ','SP91','Ressarcimento de valor','Ressarcimento de valor','Ressarcimento de valor'})
AADD(aSx5,{cFilX5,'VZ','SP99','Outras saídas/prestações','Outras saídas/prestações','Outras saídas/prestações'})

AADD(aSx5,{cFilX5,'PD','0101','Barril (Descartável)','Barril (Descartável)','Barril (Descartável)'})
AADD(aSx5,{cFilX5,'PD','0102','Barril (Não Descartável)','Barril (Não Descartável)','Barril (Não Descartável)'})
AADD(aSx5,{cFilX5,'PD','0201','Lata (Descartável)','Lata (Descartável)','Lata (Descartável)'})
AADD(aSx5,{cFilX5,'PD','0202','Lata (Não Descartável)','Lata (Não Descartável)','Lata (Não Descartável)'})
AADD(aSx5,{cFilX5,'PD','0301','Pet (Descrtável)','Pet (Descrtável)','Pet (Descrtável)'})
AADD(aSx5,{cFilX5,'PD','0302','Pet (Não Descrtável)','Pet (Não Descrtável)','Pet (Não Descrtável)'})
AADD(aSx5,{cFilX5,'PD','0401','Vidro (Descartável)','Vidro (Descartável)','Vidro (Descartável)'})
AADD(aSx5,{cFilX5,'PD','0402','Vidro (Não Descartável)','Vidro (Não Descartável)','Vidro (Não Descartável)'})
AADD(aSx5,{cFilX5,'PD','0501','Outro (Descartável)','Outro (Descartável)','Outro (Descartável)'})
AADD(aSx5,{cFilX5,'PD','0512','Outro (Não Descartável)','Outro (Não Descartável)','Outro (Não Descartável)'})

AADD(aSx5,{cFilX5,'PE','0101','Cerveja com Álcool','Cerveja com Álcool','Cerveja com Álcool'})
AADD(aSx5,{cFilX5,'PE','0102','Cerveja sem Álcool','Cerveja sem Álcool','Cerveja sem Álcool'})
AADD(aSx5,{cFilX5,'PE','0201','Chope com Álccol','Chope com Álccol','Chope com Álccol'})
AADD(aSx5,{cFilX5,'PE','0202','Chope sem Álccol','Chope sem Álccol','Chope sem Álccol'})
AADD(aSx5,{cFilX5,'PE','0303','Refrigerante Normal','Refrigerante Normal','Refrigerante Normal'})
AADD(aSx5,{cFilX5,'PE','0304','Refrigerante Light','Refrigerante Light','Refrigerante Light'})
AADD(aSx5,{cFilX5,'PE','0305','Refrigerante Zero','Refrigerante Zero','Refrigerante Zero'})
AADD(aSx5,{cFilX5,'PE','0306','Refrigerante Diet','Refrigerante Diet','Refrigerante Diet'})
AADD(aSx5,{cFilX5,'PE','0407','Água Sem Gás','Água Sem Gás','Água Sem Gás'})
AADD(aSx5,{cFilX5,'PE','0408','Água Com Gás','Água Com Gás','Água Com Gás'})
AADD(aSx5,{cFilX5,'PE','0408','Água Com Gás','Água Com Gás','Água Com Gás'})
AADD(aSx5,{cFilX5,'PE','0500','Isotônico','Isotônico','Isotônico'})
AADD(aSx5,{cFilX5,'PE','0600','Energético','Energético','Energético'})
//-- Excluir tabela S9 - Situacao Trib. ISS (F4_CSTISS) para criar conforme AtuSx (03/10/2014).
SX5->(dbSetOrder(1))
If SX5->(dbSeek(xFilial("SX5")+"S9"))
	Do while SX5->(X5_FILIAL+X5_TABELA) == xFilial("SX5")+"S9"
		If AllTrim(SX5->X5_CHAVE) $ "0/1/2/3/4/5/6/7"
			RecLock("SX5",.F.)
			SX5->(dbDelete())
			MsUnLock()
		EndIf
		SX5->(dbSkip())
	Enddo
EndIf

AADD(aSx5,{cFilX5,'S9','00','Tributado Integralmente'                               ,'Tributado Integralmente'                                ,'Fully Tributed'                               })
AADD(aSx5,{cFilX5,'S9','01','Tributado Integralmente e com ISSQN retido na fonte'   ,'Tributado Integralmente y con ISSQN ret. en la fuente'  ,'Fully taxed and with ISSQN withheld at source'})
AADD(aSx5,{cFilX5,'S9','02','Tributado com redu‡ão da base de c lculo ou al¡quota'  ,'Tributado con reduc. de la base de calculo o alicuota'  ,'Taxed with decrease in calc base or rate'     })
AADD(aSx5,{cFilX5,'S9','03','Trib. redu‡ão da base de calc. ou al¡q. com ISS retido','Trib. reduc. de la base de calc. o alic. con ISS reten.','Tax dec calc base or rate with withheld ISS'  })
AADD(aSx5,{cFilX5,'S9','04','Trib. redu‡ão al¡q. em fun‡ão de regime espc. de trib.','Trib. reduccion alic. en funcion de reg. espc. de trib.','Tax rate decr. due to special tax system'     })
AADD(aSx5,{cFilX5,'S9','05','Tributado por meio do imposto fixo'                    ,'Tributado por medio del impuesto fijo'                  ,'Tributed through fixed tax'                   })
AADD(aSx5,{cFilX5,'S9','06','Isento'                                                ,'Exento'                                                 ,'Exempt'                                       })
AADD(aSx5,{cFilX5,'S9','07','Não-tributado'                                         ,'No tributado'                                           ,'Non-tributed'                                 })
AADD(aSx5,{cFilX5,'S9','08','Imunidade Tributária'                                  ,'Imunidade Tributária'                                   ,'Imunidade Tributária'                         })
AADD(aSx5,{cFilX5,'S9','09','Exigibilidade suspensa por decisão Judicial'           ,'Exigibilidade suspensa por decisão Judicial'            ,'Exigibilidade suspensa por decisão Judicial'  })
AADD(aSx5,{cFilX5,'S9','10','Vendas/Transporte Intermunicipal'                      ,'Vendas/Transporte Intermunicipal'                       ,'Vendas/Transporte Intermunicipal'             })
AADD(aSx5,{cFilX5,'53','PISCOF',Replicate('0',TamSX3("F2_DOC")[1]),Replicate('0',TamSX3("F2_DOC")[1]),Replicate('0',TamSX3("F2_DOC")[1])})

AADD(aSx5,{cFilX5,'00','83','REGIME ESPECIAL DE TRIBUTACAO'							,'REGIME ESPECIAL DE TRIBUTACAO '						  ,'REGIME ESPECIAL DE TRIBUTACAO '						 	})
AADD(aSx5,{cFilX5,'83','1','Microempresa Municipal'                                 ,'Microempresa Municipal'                                 ,'Microempresa Municipal'                                })
AADD(aSx5,{cFilX5,'83','2','Estimativa' 			                                ,'Estimativa' 			                                  ,'Estimativa' 			                               })
AADD(aSx5,{cFilX5,'83','3','Sociedade de Profissionais'                             ,'Sociedade de Profissionais'                             ,'Sociedade de Profissionais'                            })
AADD(aSx5,{cFilX5,'83','4','Cooperativa'           				                    ,'Cooperativa'           				                  ,'Cooperativa'           				                   })
AADD(aSx5,{cFilX5,'83','5','Microempresario Individual (MEI)'                       ,'Microempresario Individual (MEI)'                       ,'Microempresario Individual (MEI)'                      })
AADD(aSx5,{cFilX5,'83','6','Microempresario e Empresa de Pequeno Porte (ME EPP)'    ,'Microempresario e Empresa de Pequeno Porte (ME EPP)'    ,'Microempresario e Empresa de Pequeno Porte (ME EPP)'   })
AADD(aSx5,{cFilX5,'83','7','Tributacao Por Faturamento (Variavel)'                  ,'Tributacao Por Faturamento (Variavel)'                  ,'Tributacao Por Faturamento (Variavel)'                 })
AADD(aSx5,{cFilX5,'83','8','Fixo' 					                                ,'Fixo' 					                              ,'Fixo' 					                               })
AADD(aSx5,{cFilX5,'83','9','Isenção' 				                                ,'Isenção' 				                                  ,'Isenção' 				                               })
AADD(aSx5,{cFilX5,'83','10','Imune'					                                ,'Imune'					                              ,'Imune'					                               })
AADD(aSx5,{cFilX5,'83','11','Exigibilidade Suspensa Por Decisão Judicial'           ,'Exigibilidade Suspensa Por Decisão Judicial'            ,'Exigibilidade Suspensa Por Decisão Judicial'           })
AADD(aSx5,{cFilX5,'83','12','Exigibilidade Suspensa Por Procedimento Administrativo','Exigibilidade Suspensa Por Procedimento Administrativo' ,'Exigibilidade Suspensa Por Procedimento Administrativo'})

AADD(aSx5,{cFilX5,'NU','00','Ampliação','Ampliação','Ampliação'})
AADD(aSx5,{cFilX5,'NU','01','Ampliação com nova linha','Ampliação com nova linha','Ampliação com nova linha'})
AADD(aSx5,{cFilX5,'NU','02','Implantação','Implantação','Implantação'})
AADD(aSx5,{cFilX5,'NU','03','Isonomia','Isonomia','Isonomia'})
AADD(aSx5,{cFilX5,'NU','04','Manutenção','Manutenção','Manutenção'})
AADD(aSx5,{cFilX5,'NU','05','Migração','Migração','Migração'})
AADD(aSx5,{cFilX5,'NU','06','Prorrogação','Prorrogação','Prorrogação'})
AADD(aSx5,{cFilX5,'NU','07','Renovação','Renovação','Renovação'})
AADD(aSx5,{cFilX5,'NU','08','Revitalização','Revitalização','Revitalização'})
AADD(aSx5,{cFilX5,'NU','09','Outro','Outro','Outro'})

AADD(aSx5,{cFilX5,'00','84','TIPOS DE REGISTROS DMA - BAHIA'						 ,'TIPOS DE REGISTROS DMA - BAHIA'								,'TIPOS DE REGISTROS DMA - BAHIA'						 	})
AADD(aSx5,{cFilX5,'84','40','Tipo 40 - Nao Incidencia do ICMS - CFOP 1.99'			 ,'Tipo 40 - Nao Incidencia do ICMS - CFOP 1.99'				,'Tipo 40 - Nao Incidencia do ICMS - CFOP 1.99'			 	})
AADD(aSx5,{cFilX5,'84','41','Tipo 41 - Suspensao do ICMS - CFOP 1.93, 1.94 e 1.99'	 ,'Tipo 41 - Suspensao do ICMS - CFOP 1.93, 1.94 e 1.99'		,'Tipo 41 - Suspensao do ICMS - CFOP 1.93, 1.94 e 1.99'	 	})
AADD(aSx5,{cFilX5,'84','42','Tipo 42 - Suspensao do ICMS - CFOP 1.93, 1.94 e 1.99'	 ,'Tipo 42 - Suspensao do ICMS - CFOP 1.93, 1.94 e 1.99'		,'Tipo 42 - Suspensao do ICMS - CFOP 1.93, 1.94 e 1.99'	 	})
AADD(aSx5,{cFilX5,'84','43','Tipo 43 - Suspensao do ICMS - CFOP 1.93, 1.94 e 1.99'	 ,'Tipo 43 - Suspensao do ICMS - CFOP 1.93, 1.94 e 1.99'		,'Tipo 43 - Suspensao do ICMS - CFOP 1.93, 1.94 e 1.99'	 	})
AADD(aSx5,{cFilX5,'84','44','Tipo 44 - Suspensao do ICMS - CFOP 1.93, 1.94 e 1.99'	 ,'Tipo 44 - Suspensao do ICMS - CFOP 1.93, 1.94 e 1.99'		,'Tipo 44 - Suspensao do ICMS - CFOP 1.93, 1.94 e 1.99'	 	})
AADD(aSx5,{cFilX5,'84','45','Tipo 45 - Remessa/Retorno Mercadorias-CFOP 1.95 e 1.96' ,'Tipo 45 - Remessa/Retorno Mercadorias-CFOP 1.95 e 1.96'		,'Tipo 45 - Remessa/Retorno Mercadorias-CFOP 1.95 e 1.96'	})
AADD(aSx5,{cFilX5,'84','46','Tipo 46 - Remessa/Retorno de Armazem - CFOP 1.99'		 ,'Tipo 46 - Remessa/Retorno de Armazem - CFOP 1.99'			,'Tipo 46 - Remessa/Retorno de Armazem - CFOP 1.99'		 	})
AADD(aSx5,{cFilX5,'84','47','Tipo 47 - Remessa/Retorno de Materiais - CFOP 1.99'	 ,'Tipo 47 - Remessa/Retorno de Materiais - CFOP 1.99'			,'Tipo 47 - Remessa/Retorno de Materiais - CFOP 1.99'	 	})
AADD(aSx5,{cFilX5,'84','48','Tipo 48 - Remessa/Retorno de Materiais - CFOP 1.99'	 ,'Tipo 48 - Outras Operacoes Dedutiveis - CFOP 1.99'			,'Tipo 48 - Outras Operacoes Dedutiveis - CFOP 1.99'	 	})
AADD(aSx5,{cFilX5,'84','49','Tipo 49 - Operacoes Nao Dedutiveis - CFOP 1.99'		 ,'Tipo 49 - Operacoes Nao Dedutiveis - CFOP 1.99'				,'Tipo 49 - Operacoes Nao Dedutiveis - CFOP 1.99'		 	})
AADD(aSx5,{cFilX5,'84','50','Tipo 50 - Nao Incidencia do ICMS - CFOP 2.99'			 ,'Tipo 50 - Nao Incidencia do ICMS - CFOP 2.99'				,'Tipo 50 - Nao Incidencia do ICMS - CFOP 2.99'			 	})
AADD(aSx5,{cFilX5,'84','51','Tipo 51 - Suspensao do ICMS - CFOP 2.93, 2.94 e 2.99'	 ,'Tipo 51 - Suspensao do ICMS - CFOP 2.93, 2.94 e 2.99'		,'Tipo 51 - Suspensao do ICMS - CFOP 2.93, 2.94 e 2.99'		})
AADD(aSx5,{cFilX5,'84','52','Tipo 52 - Suspensao do ICMS - CFOP 2.93, 2.94 e 2.99'	 ,'Tipo 52 - Suspensao do ICMS - CFOP 2.93, 2.94 e 2.99'		,'Tipo 52 - Suspensao do ICMS - CFOP 2.93, 2.94 e 2.99'		})
AADD(aSx5,{cFilX5,'84','53','Tipo 53 - Suspensao do ICMS - CFOP 2.93, 2.94 e 2.99'	 ,'Tipo 53 - Suspensao do ICMS - CFOP 2.93, 2.94 e 2.99'		,'Tipo 53 - Suspensao do ICMS - CFOP 2.93, 2.94 e 2.99'		})
AADD(aSx5,{cFilX5,'84','54','Tipo 54 - Suspensao do ICMS - CFOP 2.93, 2.94 e 2.99'	 ,'Tipo 54 - Suspensao do ICMS - CFOP 2.93, 2.94 e 2.99'		,'Tipo 54 - Suspensao do ICMS - CFOP 2.93, 2.94 e 2.99'		})
AADD(aSx5,{cFilX5,'84','55','Tipo 55 - Remessa/Retorno Mercadoria - CFOP 2.95 e 2.96','Tipo 55 - Remessa/Retorno Mercadoria - CFOP 2.95 e 2.96'		,'Tipo 55 - Remessa/Retorno Mercadoria - CFOP 2.95 e 2.96'	})
AADD(aSx5,{cFilX5,'84','56','Tipo 56 - Remessa/Retorno Armazem - CFOP 2.99'			 ,'Tipo 56 - Remessa/Retorno Armazem - CFOP 2.99'				,'Tipo 56 - Remessa/Retorno Armazem - CFOP 2.99'			})
AADD(aSx5,{cFilX5,'84','57','Tipo 57 - Remessa/Retorno Materiais - CFOP 2.99'		 ,'Tipo 57 - Remessa/Retorno Materiais - CFOP 2.99'				,'Tipo 57 - Remessa/Retorno Materiais - CFOP 2.99'			})
AADD(aSx5,{cFilX5,'84','58','Tipo 58 - Operacoes Dedutiveis - CFOP 2.99'			 ,'Tipo 58 - Operacoes Dedutiveis - CFOP 2.99'					,'Tipo 58 - Operacoes Dedutiveis - CFOP 2.99'				})
AADD(aSx5,{cFilX5,'84','59','Tipo 59 - Operacoes Nao Dedutiveis - CFOP 2.99'		 ,'Tipo 59 - Operacoes Nao Dedutiveis - CFOP 2.99'				,'Tipo 59 - Operacoes Nao Dedutiveis - CFOP 2.99'			})
AADD(aSx5,{cFilX5,'84','60','Tipo 60 - Nao Incidencia do ICMS - CFOP 3.99'			 ,'Tipo 60 - Nao Incidencia do ICMS - CFOP 3.99'				,'Tipo 60 - Nao Incidencia do ICMS - CFOP 3.99'				})
AADD(aSx5,{cFilX5,'84','61','Tipo 61 - Suspensao do ICMS - CFOP 3.99'				 ,'Tipo 61 - Suspensao do ICMS - CFOP 3.99'						,'Tipo 61 - Suspensao do ICMS - CFOP 3.99'					})
AADD(aSx5,{cFilX5,'84','62','Tipo 62 - Suspensao do ICMS - CFOP 3.99'				 ,'Tipo 62 - Suspensao do ICMS - CFOP 3.99'						,'Tipo 62 - Suspensao do ICMS - CFOP 3.99'					})
AADD(aSx5,{cFilX5,'84','63','Tipo 63 - Operacoes Dedutiveis - CFOP 3.99'			 ,'Tipo 63 - Operacoes Dedutiveis - CFOP 3.99'					,'Tipo 63 - Operacoes Dedutiveis - CFOP 3.99'				})
AADD(aSx5,{cFilX5,'84','64','Tipo 64 - Operacoes Nao Dedutiveis - CFOP 3.94 e 3.99'	 ,'Tipo 64 - Operacoes Nao Dedutiveis - CFOP 3.94 e 3.99'		,'Tipo 64 - Operacoes Nao Dedutiveis - CFOP 3.94 e 3.99'	})
AADD(aSx5,{cFilX5,'84','65','Tipo 65 - Venda/Trans/Dev.Ativo - CFOP 5.91,5.92 e 5.95','Tipo 65 - Venda/Trans/Dev.Ativo - CFOP 5.91,5.92 e 5.95'		,'Tipo 65 - Venda/Trans/Dev.Ativo - CFOP 5.91,5.92 e 5.95'	})
AADD(aSx5,{cFilX5,'84','66','Tipo 66 - Nao Incidencia do ICMS - CFOP 5.99'			 ,'Tipo 66 - Nao Incidencia do ICMS - CFOP 5.99'				,'Tipo 66 - Nao Incidencia do ICMS - CFOP 5.99'				})
AADD(aSx5,{cFilX5,'84','67','Tipo 67 - Suspensao do ICMS - CFOP 5.93, 5.94 e 5.99'	 ,'Tipo 67 - Suspensao do ICMS - CFOP 5.93, 5.94 e 5.99'		,'Tipo 67 - Suspensao do ICMS - CFOP 5.93, 5.94 e 5.99'		})
AADD(aSx5,{cFilX5,'84','68','Tipo 68 - Suspensao do ICMS - CFOP 5.93, 5.94 e 5.99'	 ,'Tipo 68 - Suspensao do ICMS - CFOP 5.93, 5.94 e 5.99'		,'Tipo 68 - Suspensao do ICMS - CFOP 5.93, 5.94 e 5.99'		})
AADD(aSx5,{cFilX5,'84','69','Tipo 69 - Suspensao do ICMS - CFOP 5.93, 5.94 e 5.99'	 ,'Tipo 69 - Suspensao do ICMS - CFOP 5.93, 5.94 e 5.99'		,'Tipo 69 - Suspensao do ICMS - CFOP 5.93, 5.94 e 5.99'		})
AADD(aSx5,{cFilX5,'84','70','Tipo 70 - Suspensao do ICMS - CFOP 5.93, 5.94 e 5.99'	 ,'Tipo 70 - Suspensao do ICMS - CFOP 5.93, 5.94 e 5.99'		,'Tipo 70 - Suspensao do ICMS - CFOP 5.93, 5.94 e 5.99'		})
AADD(aSx5,{cFilX5,'84','71','Tipo 71 - Remessa/Retorno Mercadoria - CFOP 5.96 e 5.97','Tipo 71 - Remessa/Retorno Mercadoria - CFOP 5.96 e 5.97'		,'Tipo 71 - Remessa/Retorno Mercadoria - CFOP 5.96 e 5.97'	})
AADD(aSx5,{cFilX5,'84','72','Tipo 72 - Remessa/Retorno Armazem - CFOP 5.99'			 ,'Tipo 72 - Remessa/Retorno Armazem - CFOP 5.99'				,'Tipo 72 - Remessa/Retorno Armazem - CFOP 5.99'			})
AADD(aSx5,{cFilX5,'84','73','Tipo 73 - Remessa/Retorno Materiais - CFOP 5.99'		 ,'Tipo 73 - Remessa/Retorno Materiais - CFOP 5.99'				,'Tipo 73 - Remessa/Retorno Materiais - CFOP 5.99'			})
AADD(aSx5,{cFilX5,'84','74','Tipo 74 - Outras Operacoes Dedutiveis - CFOP 5.99'		 ,'Tipo 74 - Outras Operacoes Dedutiveis - CFOP 5.99'			,'Tipo 74 - Outras Operacoes Dedutiveis - CFOP 5.99'		})
AADD(aSx5,{cFilX5,'84','75','Tipo 75 - Operacoes Nao Dedutiveis - CFOP 5.99'		 ,'Tipo 75 - Operacoes Nao Dedutiveis - CFOP 5.99'				,'Tipo 75 - Operacoes Nao Dedutiveis - CFOP 5.99'			})
AADD(aSx5,{cFilX5,'84','76','Tipo 76 - Venda/Trans/Dev.Ativo - CFOP 6.91,6.92 e 6.95','Tipo 76 - Venda/Trans/Dev.Ativo - CFOP 6.91,6.92 e 6.95'		,'Tipo 76 - Venda/Trans/Dev.Ativo - CFOP 6.91,6.92 e 6.95'	})
AADD(aSx5,{cFilX5,'84','77','Tipo 77 - Nao Incidencia do ICMS - CFOP 6.99'			 ,'Tipo 77 - Nao Incidencia do ICMS - CFOP 6.99'				,'Tipo 77 - Nao Incidencia do ICMS - CFOP 6.99'				})
AADD(aSx5,{cFilX5,'84','78','Tipo 78 - Suspensao do ICMS - CFOP 6.93, 6.94 e 6.99'	 ,'Tipo 78 - Suspensao do ICMS - CFOP 6.93, 6.94 e 6.99'		,'Tipo 78 - Suspensao do ICMS - CFOP 6.93, 6.94 e 6.99'		})
AADD(aSx5,{cFilX5,'84','79','Tipo 79 - Suspensao do ICMS - CFOP 6.93, 6.94 e 6.99'	 ,'Tipo 79 - Suspensao do ICMS - CFOP 6.93, 6.94 e 6.99'		,'Tipo 79 - Suspensao do ICMS - CFOP 6.93, 6.94 e 6.99'		})
AADD(aSx5,{cFilX5,'84','80','Tipo 80 - Suspensao do ICMS - CFOP 6.93, 6.94 e 6.99'	 ,'Tipo 80 - Suspensao do ICMS - CFOP 6.93, 6.94 e 6.99'		,'Tipo 80 - Suspensao do ICMS - CFOP 6.93, 6.94 e 6.99'		})
AADD(aSx5,{cFilX5,'84','81','Tipo 81 - Suspensao do ICMS - CFOP 6.93, 6.94 e 6.99'	 ,'Tipo 81 - Suspensao do ICMS - CFOP 6.93, 6.94 e 6.99'		,'Tipo 81 - Suspensao do ICMS - CFOP 6.93, 6.94 e 6.99'		})
AADD(aSx5,{cFilX5,'84','82','Tipo 82 - Remessa/Retorno Mercadoria - CFOP 6.96 e 6.97','Tipo 82 - Remessa/Retorno Mercadoria - CFOP 6.96 e 6.97'		,'Tipo 82 - Remessa/Retorno Mercadoria - CFOP 6.96 e 6.97'	})
AADD(aSx5,{cFilX5,'84','83','Tipo 83 - Remessa/Retorno Armazem - CFOP 6.99'			 ,'Tipo 83 - Remessa/Retorno Armazem - CFOP 6.99'				,'Tipo 83 - Remessa/Retorno Armazem - CFOP 6.99'			})
AADD(aSx5,{cFilX5,'84','84','Tipo 84 - Remessa/Retorno Materiais - CFOP 6.99'		 ,'Tipo 84 - Remessa/Retorno Materiais - CFOP 6.99'				,'Tipo 84 - Remessa/Retorno Materiais - CFOP 6.99'			})
AADD(aSx5,{cFilX5,'84','85','Tipo 85 - Outras Operacoes Dedutiveis - CFOP 6.99'		 ,'Tipo 85 - Outras Operacoes Dedutiveis - CFOP 6.99'			,'Tipo 85 - Outras Operacoes Dedutiveis - CFOP 6.99'		})
AADD(aSx5,{cFilX5,'84','86','Tipo 86 - Operacoes Nao Dedutiveis - CFOP 6.99'		 ,'Tipo 86 - Operacoes Nao Dedutiveis - CFOP 6.99'				,'Tipo 86 - Operacoes Nao Dedutiveis - CFOP 6.99'			})
AADD(aSx5,{cFilX5,'84','87','Tipo 87 - Venda/Dev. Ativo - CFOP 7.99'				 ,'Tipo 87 - Venda/Dev. Ativo - CFOP 7.99'						,'Tipo 85 - Outras Operacoes Dedutiveis - CFOP 6.99'		})
AADD(aSx5,{cFilX5,'84','88','Tipo 88 - Nao Incidencia ICMS - CFOP 7.99'				 ,'Tipo 88 - Nao Incidencia ICMS - CFOP 7.99'					,'Tipo 88 - Nao Incidencia ICMS - CFOP 7.99'				})
AADD(aSx5,{cFilX5,'84','89','Tipo 89 - Suspensao do ICMS - CFOP 7.99'				 ,'Tipo 89 - Suspensao do ICMS - CFOP 7.99'						,'Tipo 89 - Suspensao do ICMS - CFOP 7.99'					})
AADD(aSx5,{cFilX5,'84','90','Tipo 90 - Suspensao do ICMS - CFOP 7.99'				 ,'Tipo 90 - Suspensao do ICMS - CFOP 7.99'						,'Tipo 90 - Suspensao do ICMS - CFOP 7.99'					})
AADD(aSx5,{cFilX5,'84','91','Tipo 91 - Outras Operacoes Dedutiveis - CFOP 7.99'		 ,'Tipo 91 - Outras Operacoes Dedutiveis - CFOP 7.99'			,'Tipo 91 - Outras Operacoes Dedutiveis - CFOP 7.99'		})
AADD(aSx5,{cFilX5,'84','92','Tipo 92 - Operacoes Nao Dedutiveis - CFOP 7.99'		 ,'Tipo 92 - Operacoes Nao Dedutiveis - CFOP 7.99'				,'Tipo 92 - Operacoes Nao Dedutiveis - CFOP 7.99'			})
AADD(aSx5,{cFilX5,'00','85','TABELA DE AJUSTES DAS OBRIGACOES DO ISS A RECOLHER'	,'TABELA DE AJUSTES DAS OBRIGACOES DO ISS A RECOLHER'	  		,'REGIME ESPECIAL DE TRIBUTACAO '						 	})
AADD(aSx5,{cFilX5,'85','700','ISS Proprio'											,'ISS Próprio'											  		,'ISS Próprio'                                				})
AADD(aSx5,{cFilX5,'85','701','ISS Retido na condicao de tomador.' 			        ,'ISS Retido na condição de tomador.'                     		,'ISS Retido na condição de tomador.' 			            })
AADD(aSx5,{cFilX5,'85','704','ISS da Filial'			                            ,'Sociedade de Profissionais'                             		,'Sociedade de Profissionais'                           	})
AADD(aSx5,{cFilX5,'85','705','ISS da filial que reteve na condicao de tomadora'     ,'ISS da filial que reteve na condição de tomadora'       		,'ISS da filial que reteve na condição de tomadora'     	})
AADD(aSx5,{cFilX5,'85','799','ISS - Outra obrigacao.'								,'ISS - Outra obrigação.'								  		,'ISS - Outra obrigação.'									})

AADD(aSx5,{cFilX5,'00','86','TABELA DE AJUSTES DAS OBRIGACOES DO ICMS A RECOLHER'	,'TABELA DE AJUSTES DAS OBRIGACOES DO ICMS A RECOLHER'	  		,'REGIME ESPECIAL DE TRIBUTACAO '						 	})
AADD(aSx5,{cFilX5,'86','000',"ICMS a recolher","ICMS a recolher","ICMS a recolher"})
AADD(aSx5,{cFilX5,'86','001',"ICMS da substituição tributária pelas entradas","ICMS da substituição tributária pelas entradas","ICMS da substituição tributária pelas entradas"})
AADD(aSx5,{cFilX5,'86','002',"ICMS da substituição tributária pelas saídas para o Estado","ICMS da substituição tributária pelas saídas para o Estado","ICMS da substituição tributária pelas saídas para o Estado"})
AADD(aSx5,{cFilX5,'86','003',"Antecipação do diferencial de alíquotas do ICMS","Antecipação do diferencial de alíquotas do ICMS","Antecipação do diferencial de alíquotas do ICMS"})
AADD(aSx5,{cFilX5,'86','004',"Antecipação do ICMS da importação","Antecipação do ICMS da importação","Antecipação do ICMS da importação"})
AADD(aSx5,{cFilX5,'86','005',"Antecipação tributária","Antecipação tributária","Antecipação tributária"})
AADD(aSx5,{cFilX5,'86','006',"ICMS da alíq. adic. dos itens incluídos no FECP","ICMS da alíq. adic. dos itens incluídos no FECP","ICMS da alíq. adic. dos itens incluídos no FECP"})
AADD(aSx5,{cFilX5,'86','090',"Outras obrigações do ICMS","Outras obrigações do ICMS","Outras obrigações do ICMS"})
AADD(aSx5,{cFilX5,'86','999',"ICMS da substituição tributária pelas saídas para outro Estado","ICMS da substituição tributária pelas saídas para outro Estado","ICMS da substituição tributária pelas saídas para outro Estado"})

AADD(aSx5,{cFilX5,'00','87',"Descrição da Apuração do IPI","Descrição da Apuração do IPI","Descrição da Apuração do IPI"})
AADD(aSx5,{cFilX5,'87','001',"Aquis. de Merc. da Amazônia Ocidental","Aquis. de Merc. da Amazônia Ocidental","Aquis. de Merc. da Amazônia Ocidental"})

AADD(aSx5,{cFilX5,'00','88',"Cód. Inf. Extra Chave GNREON","Cód. Inf. Extra Chave GNREON","Cód. Inf. Extra Chave GNREON"})

AADD(aSx5,{cFilX5,'00','89',"Tipos de Receitas - Simples Nacional","Tipos de Receitas - Simples Nacional","Tipos de Receitas - Simples Nacional"})
AADD(aSx5,{cFilX5,'89','1',"1-Comércio","1-Comércio","1-Comércio"})
AADD(aSx5,{cFilX5,'89','2',"2-Indústria","2-Indústria","2-Indústria"})
AADD(aSx5,{cFilX5,'89','3',"3-Serviço","3-Serviço","3-Serviço"})

AADD(aSx5,{cFilX5,'00','90',"Tipos de Medicamentos","Tipos de Medicamentos","Tipos de Medicamentos"})
AADD(aSx5,{cFilX5,'90','0',"Similar","Similar","Similar"})
AADD(aSx5,{cFilX5,'90','1',"Generico","Generico","Generico"})
AADD(aSx5,{cFilX5,'90','2',"Etico ou de marca","Etico ou de marca","Etico ou de marca"})
AADD(aSx5,{cFilX5,'90','3',"Medicamento","Medicamento","Medicamento"})
AADD(aSx5,{cFilX5,'90','4',"Controlado","Controlado","Controlado"})
AADD(aSx5,{cFilX5,'90','5',"Psicotropico","Psicotropico","Psicotropico"})

AADD(aSx5,{cFilX5,'05','INP',"INSS - Patronal","INSS - Patronal","INSS - Patronal"})

AADD(aSx5,{cFilX5,'13','2505',"Dev. merc. prod. p/ estabel. p/ form. lote exportação","Dev. merc. prod. p/ estabel. p/ form. lote exportação","Dev. merc. prod. p/ estabel. p/ form. lote exportação"})
AADD(aSx5,{cFilX5,'13','2506',"Dev. merc. adq/receb. terc. p/ form. lote exportação","Dev. merc. adq/receb. terc. p/ form. lote exportação","Dev. merc. adq/receb. terc. p/ form. lote exportação"})
AADD(aSx5,{cFilX5,'13','6504',"Remessa merc. prod. p/ estabe. p/ form. lote exportação","Remessa merc. prod. p/ estabe. p/ form. lote exportação","Remessa merc. prod. p/ estabe. p/ form. lote exportação"})
AADD(aSx5,{cFilX5,'13','6505',"Remessa merc. adq/receb. terc. p/ form. lote exportação","Remessa merc. adq/receb. terc. p/ form. lote exportação","Remessa merc. adq/receb. terc. p/ form. lote exportação"})

dbSelectArea("SX5")
dbSetOrder(1)
For nX := 1 To Len(aSX5)
	If !Empty(aSX5[nX][2])
		If !dbSeek(aSX5[nX,1]+aSX5[nX,2]+aSX5[nX,3])
			RecLock("SX5",.T.)
			For nY := 1 To Len(aSX5[nX])
				If !Empty(FieldName(FieldPos(aEstrut[nY])))
					FieldPut(FieldPos(aEstrut[nY]),aSX5[nX,nY])
				EndIf
			Next nY
			dbCommit()
			MsUnLock()
			AAdd( aResumo[Len(aResumo)][6], aSX5[nX,1])
		EndIf
	EndIf
Next nX

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Termino das Alteracoes de SX5.")

Return(.T.)

/*
±±³Fun‡…o    ³FISAtuSX6 ³ Autor ³ALexandre Inacio Lemes ³ Data ³10/08/2011³±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
*/
Function FISAtuSX6(oProcess, aResumo, lWizard, aSM0Aux, cLogName)
Local aSX6   	:= {}
Local aEstrut	:= {}    
Local aDeleta	:= {"MV_FMPES","MV_FTIFOB","MV_FTIFATL","MV_FTIFATD","MV_UEA100","MV_UEA100","MV_UEAFATD","MV_UEAFATA","MV_NATFMP","MV_NATUEA",;
					"MV_RECUEA","MV_NATFTI","MV_DFOIPI","MV_TSIPIST"}
Local cParPFil	:= "MV_FILSCP/MV_DIFALIQ/MV_SGBEBRJ"
Local nX     	:= 0
Local nY     	:= 0

DEFAULT lWizard	:= .F.

IF !lWizard
	oProcess:IncRegua2( 'Atualizando Parametros (SX6)' )
EndIF

aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

dbSelectArea("SX6")
dbSetOrder(1)

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Inicio das Alteracoes de SX6.")

If BuscaParam("MV_IRF2")
	RecLock("SX6")
	SX6->X6_PYME := "S"
	MsUnLock()
Endif
If BuscaParam("MV_IPI2")
	RecLock("SX6")
	SX6->X6_PYME := "S"
	MsUnLock()
Endif
If BuscaParam("MV_IOF")
	RecLock("SX6")
	SX6->X6_PYME := "S"
	MsUnLock()
Endif
If BuscaParam("MV_CSLL2")
	RecLock("SX6")
	SX6->X6_PYME := "S"
	MsUnLock()
Endif
If BuscaParam("MV_PISNAT2")
	RecLock("SX6")
	SX6->X6_PYME := "S"
	MsUnLock()
Endif
If BuscaParam("MV_COFINS2")
	RecLock("SX6")
	SX6->X6_PYME := "S"
	MsUnLock()
Endif
If BuscaParam("MV_CPMF")
	RecLock("SX6")
	SX6->X6_PYME := "S"
	MsUnLock()
Endif
If BuscaParam("MV_CIDE")
	RecLock("SX6")
	SX6->X6_PYME := "S"
	MsUnLock()
Endif
If BuscaParam("MV_RETPAT")
	RecLock("SX6")
	SX6->X6_PYME := "S"
	MsUnLock()
Endif
If BuscaParam("MV_INFWSIN")
	IF Empty(SX6->X6_CONTEUD)
		RecLock("SX6")
		SX6->X6_CONTEUD := '{"",""}'
		SX6->X6_CONTSPA := '{"",""}'
		SX6->X6_CONTENG := '{"",""}'
		MsUnLock()
	EndIF
EndIf        

If BuscaParam("MV_RBACMAN")
	IF Empty(SX6->X6_CONTEUD) .Or. Alltrim(SX6->X6_CONTEUD)$'{0,0}|{,}'
		RecLock("SX6")
		SX6->X6_CONTEUD := '{{12,0},{11,0},{10,0},{9,0},{8,0},{7,0},{6,0},{5,0},{4,0},{3,0},{2,0},{1,0}}'
		SX6->X6_CONTSPA := '{{12,0},{11,0},{10,0},{9,0},{8,0},{7,0},{6,0},{5,0},{4,0},{3,0},{2,0},{1,0}}'
		SX6->X6_CONTENG := '{{12,0},{11,0},{10,0},{9,0},{8,0},{7,0},{6,0},{5,0},{4,0},{3,0},{2,0},{1,0}}'
		MsUnLock()
	EndIF
EndIf        


If BuscaParam("MV_USO271")
	If Empty(SX6->X6_CONTEUD)
		RecLock("SX6")
		SX6->X6_DESCRIC := "Indica campo do Produto onde sera utilizado       "
		SX6->X6_DSCSPA := "Indica campo do Produto onde sera utilizado       "
		SX6->X6_DSCENG := "Indica campo do Produto onde sera utilizado       "
		SX6->X6_DESC1 := "controle do Credito ICMS ST anterior (art.        "
		SX6->X6_DSCSPA1 := "controle do Credito ICMS ST anterior (art.        "
		SX6->X6_DSCENG1 := "controle do Credito ICMS ST anterior (art.        "
		SX6->X6_DESC2 := "271 RICMS/SP)                                     "
		SX6->X6_DSCSPA2 := "271 RICMS/SP)                                     "
		SX6->X6_DSCENG2 := "271 RICMS/SP)                                     "
		MsUnLock()
	EndIf
EndIf
If BuscaParam("MV_C140TIT") .And. !"desconsiderados"$SX6->X6_DESCRIC
	RecLock("SX6")
	SX6->X6_DESCRIC	:=	"Informar tipos de titulos que serão desconsiderados"
	SX6->X6_DSCSPA	:=	"Informar tipos de titulos que serão desconsiderados"
	SX6->X6_DSCENG	:=	"Informar tipos de titulos que serão desconsiderados"
	SX6->X6_DESC1	:=	"na geracao do registro C140 do SPED Fiscal      "
	SX6->X6_DSCSPA1	:=	"na geracao do registro C140 do SPED Fiscal      "
	SX6->X6_DSCENG1	:=	"na geracao do registro C140 do SPED Fiscal      "
	SX6->X6_DESC2	:=	""
	SX6->X6_DSCSPA2	:=	""
	SX6->X6_DSCENG2	:=	""
	MsUnLock()
EndIf
If BuscaParam("MV_SOMAIPI")
	Reclock("SX6")
	SX6->X6_DESC1	:= "sem o valor IPI."
	SX6->X6_DSCSPA1	:= "sem o valor IPI."
	SX6->X6_DSCENG1 := "sem o valor IPI."
	MsUnLock()
EndIf
If BuscaParam("MV_D5ICMS") .And. (!"Consumo"$SX6->X6_DESC2 .Or. Empty(SX6->X6_CONTEUD))
	RecLock("SX6")
	SX6->X6_DESCRIC   := "Campos da tabela SA1 que indicam: Tipo de Assinante"
	SX6->X6_DSCSPA    := "Campos da tabela SA1 que indicam: Tipo de Assinante"
	SX6->X6_DSCENG    := "Campos da tabela SA1 que indicam: Tipo de Assinante"
	SX6->X6_DESC1     := "Tipo de Utilizacao, Grupo de Tensao, Num. Term. ou"
	SX6->X6_DSCSPA1   := "Tipo de Utilizacao, Grupo de Tensao, Num. Term. ou"
	SX6->X6_DSCENG1   := "Tipo de Utilizacao, Grupo de Tensao, Num. Term. ou"
	SX6->X6_DESC2     := "Conta Consumo e Classificacao do Item."
	SX6->X6_DSCSPA2   := "Conta Consumo e Classificacao do Item."
	SX6->X6_DSCENG2   := "Conta Consumo e Classificacao do Item."
	SX6->X6_CONTEUD   := "{}"
	SX6->X6_CONTSPA   := "{}"
	SX6->X6_CONTENG   := "{}"
	MsUnLock()
	
Endif
If BuscaParam("MV_GIAMTO1") .And. SX6->X6_TIPO=="N"
	RecLock("SX6")
	SX6->X6_TIPO := "C"
	MsUnLock()
Endif
If BuscaParam("MV_GIAMTO2") .And. SX6->X6_TIPO=="N"
	RecLock("SX6")
	SX6->X6_TIPO := "C"
	MsUnLock()
Endif
If BuscaParam("MV_SDISSRS") .And. !"OBRA"$SX6->X6_DESC1
	RecLock("SX6")
	SX6->X6_DESC1	:= 'o N.DA OBRA e o valor do imposto pago pelas'
	SX6->X6_DSCSPA1	:= 'o N.DA OBRA e o valor do imposto pago pelas'
	SX6->X6_DSCENG1 := 'o N.DA OBRA e o valor do imposto pago pelas'
	SX6->X6_DESC2	:= 'terceirizadas quando Construção Civil.'
	SX6->X6_DSCSPA2	:= 'terceirizadas quando Construção Civil.'
	SX6->X6_DSCENG2	:= 'terceirizadas quando Construção Civil.'
	SX6->X6_CONTEUD := '{"","",""}'
	MsUnLock()
Endif
If BuscaParam("MV_FCIPRV")
	RecLock("SX6")
	SX6->X6_DESC2	:= "2=B5_FCIPRV; 3=BZ_FCIPRV"
	SX6->X6_DSCSPA2	:= "2=B5_FCIPRV; 3=BZ_FCIPRV"
	SX6->X6_DSCENG2	:= "2=B5_FCIPRV; 3=BZ_FCIPRV"
	MsUnLock()
Endif
If BuscaParam("MV_DBRDIF")
	RecLock("SX6")
	SX6->X6_DESC1 := "qdo o campo F4_AGREG = D ou R , deverá ser sobre o"
	MsUnLock()
Endif

If BuscaParam("MV_TRANSST") .And. "Minas"$SX6->X6_DESC2 
	RecLock("SX6")
	SX6->X6_DESC2 := "serviços de transporte."
	MsUnLock()
Endif

If BuscaParam("MV_ESTICM").And. "AC17AL17AM17AP17BA17CE17DF17ES17GO17MA17MG18MS17MT17PA17PB17PE17PI17PR18RJ18RN17RO17RR17RS17SC18SE17SP18TO17"$SX6->X6_CONTEUD 
	RecLock("SX6")
	SX6->X6_CONTEUD := 'AC17AL17AM17AP17BA17CE17DF17ES17GO17MA17MG18MS17MT17PA17PB17PE17PI17PR18RJ18RN17RO17RR17RS17SC17SE17SP18TO17'
	SX6->X6_CONTSPA := 'AC17AL17AM17AP17BA17CE17DF17ES17GO17MA17MG18MS17MT17PA17PB17PE17PI17PR18RJ18RN17RO17RR17RS17SC17SE17SP18TO17'
	SX6->X6_CONTENG := 'AC17AL17AM17AP17BA17CE17DF17ES17GO17MA17MG18MS17MT17PA17PB17PE17PI17PR18RJ18RN17RO17RR17RS17SC17SE17SP18TO17'
	MsUnLock()
EndIf        

If BuscaParam("MV_DECALIQ")
	RecLock("SX6")
	SX6->X6_DESCRIC := '.T. = Decimais da aba impostos carregará a conf'
	SX6->X6_DESC1 := 'dos campos B1_PPIS e B1_VLRPIS, de acordo com o'
	SX6->X6_DESC2 := 'maior decimal. .F. Carrega padrão 2 de casas dec.'
	MsUnLock()
EndIf  

If BuscaParam("MV_INTTAF")
	RecLock("SX6")
	SX6->X6_DESCRIC := "Habilita a Integração Nativa do Protheus para o "
	SX6->X6_DESC1   := "modulo SIGATAF. Valores validos (S - Habilita,  "
	SX6->X6_DESC2   := "N - Desabilita) "
	SX6->X6_DSCSPA  := "Habilita a Integração Nativa do Protheus para o "
	SX6->X6_DSCSPA1 := "modulo SIGATAF. Valores validos (S - Habilita,  "
	SX6->X6_DSCSPA2 := "N - Desabilita) "
	SX6->X6_DSCENG  := "Habilita a Integração Nativa do Protheus para o "
	SX6->X6_DSCENG1 := "modulo SIGATAF. Valores validos (S - Habilita,  "
	SX6->X6_DSCENG2 := "N - Desabilita) "
	SX6->X6_CONTEUD := 'N'
	SX6->X6_CONTSPA := 'N'
	SX6->X6_CONTENG := 'N'
	MsUnLock()
EndIf    

If BuscaParam("MV_R930SAT") .And. SX6->X6_TIPO=="C"
	RecLock("SX6")
	SX6->X6_TIPO := "L"
	MsUnLock()
EndIf

// Exclui do dicionário parâmetros declarados no array aDeleta{}
For nX := 1 to Len(aDeleta)
	If BuscaParam(aDeleta[nX])
		RecLock("SX6")
		SX6->(dbDelete())	
		MsUnLock()
	Endif
Next nX

AADD(aSx6,{"  ","MV_SOMABEM","L",;
"Indica se o valor do ICMS dos  ",;
"Indica se o valor do ICMS dos  ",;
"Indica se o valor do ICMS dos  ",;
"componentes, não esta somado no ",;
"componentes, não esta somado no ",;
"componentes, não esta somado no ",;
"valor do ICMS do BEM final ",;
"valor do ICMS do BEM final ",;
"valor do ICMS do BEM final",;
".T.",;
".T.",;
".T.",;
"S","S"})

AADD(aSx6,{"  ","MV_LEVANCM","L",;
"Levar os NCM e desconsiderar",;
"Levar os NCM e desconsiderar",;
"Levar os NCM e desconsiderar",;
"a validação do SPED para ",;
"a validação do SPED para ",;
"a validação do SPED para ",;
"Industrial ou equiparado",;
"Industrial ou equiparado",;
"Industrial ou equiparado",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_205HIST","N",;
"Indica quantos meses para trás ",;
"Indica quantos meses para trás ",;
"Indica quantos meses para trás ",;
"será considerado o Historico de",;
"será considerado o Historico de",;
"será considerado o Historico de",;
"alteração dos Itens no Sped    ",;
"alteração dos Itens no Sped    ",;
"alteração dos Itens no Sped    ",;
"0",;
"0",;
"0",;
"S","S"})

AADD(aSx6,{"  ","MV_BEMENT","C",;
"Indica os estados que irão gerar o registro IM",;
"Indica os estados que irão gerar o registro IM",;
"Indica os estados que irão gerar o registro IM",;
"do bloco G125 quando for dado entrada",;
"do bloco G125 quando for dado entrada",;
"do bloco G125 quando for dado entrada",;
"pela nota fiscal.  Sped Fiscal",;
"pela nota fiscal.  Sped Fiscal",;
"pela nota fiscal.  Sped Fiscal",;
"",;
"",;
"",;
"S","S"})


AADD(aSx6,{"  ","MV_C495TRI","L",;
"Indica se irá levar o tributo  ",;
"Indica se irá levar o tributo  ",;
"Indica se irá levar o tributo  ",;
"gravado no (T) livro ou do (F)item ",;
"gravado no (T) livro ou do (F)item ",;
"gravado no (T) livro ou do (F)item ",;
"no registro c495 sped fiscal",;
"no registro c495 sped fiscal",;
"no registro c495 sped fiscal",;
".T.",;
".T.",;
".T.",;
"S","S"})
	
AADD(aSx6,{"  ","MV_APCR927","C",;
"Indica qual a Aliq. PIS/COF considera Rel. MATR927",;
"Indica qual a Aliq. PIS/COF considera Rel. MATR927 ",;
"Indica qual a Aliq. PIS/COF considera Rel. MATR927",;
"Opc.1-Cadastro do Bem /Opc.2- MV_TXPIS/MV_TXCOFIN/",;
"Opc.1-Cadastro do Bem /Opc.2- MV_TXPIS/MV_TXCOFIN/",;
"Opc.1-Cadastro do Bem /Opc.2- MV_TXPIS/MV_TXCOFIN/",;
"Opc.3-Se Aliq. Opc.1=Zero,Consid.Opc.2 / 3-Default",;
"Opc.3-Se Aliq. Opc.1=Zero,Consid.Opc.2 / 3-Default",;
"Opc.3-Se Aliq. Opc.1=Zero,Consid.Opc.2 / 3-Default",;
"3","3","3","S","S"})

AADD(aSx6,{"  ","MV_APRAUTO","L",;
"Na Transferência automática de Títulos ",;
"Na Transferência automática de Títulos ",;
"Na Transferência automática de Títulos ",;
"no Financeiro, selecionar se a aprovação será ",;
"no Financeiro, selecionar se a aprovação será ",;
"no Financeiro, selecionar se a aprovação será ",;
"realizada no momento da Transferência.",;
"realizada no momento da Transferência.",;
"realizada no momento da Transferência.",;
".T.",".T.",".T.","S","S"})

AADD(aSx6,{"  ","MV_SPDGRNF","L",;
"Tratamento de Vendas Fora do ",;
"Tratamento de Vendas Fora do ",;
"Tratamento de Vendas Fora do ",;
"Estabelecimento:",;
"Estabelecimento:",;
"Estabelecimento:",;
".T. = Habilitado e .F. = Desabilitado.",;
".T. = Habilitado e .F. = Desabilitado.",;
".T. = Habilitado e .F. = Desabilitado.",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_PRDDIAT","C",;
"Campo na tabela SB1(Cadastro de Produtos) que",;
"Campo na tabela SB1(Cadastro de Produtos) que",;
"Campo na tabela SB1(Cadastro de Produtos) que",;
"indica se o produto foi importado utilizando ",;
"indica se o produto foi importado utilizando ",;
"indica se o produto foi importado utilizando ",;
"incentivo fiscal - DIAT - SC ",;
"incentivo fiscal - DIAT - SC ",;
"incentivo fiscal - DIAT - SC ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_SPDCSEG","C",;
"Indicar o segmento da empresa para definir  ",;
"Indicar o segmento da empresa para definir  ",;
"Indicar o segmento da empresa para definir  ",;
"o comportamento da rotina SPED CONTRIBUIÇÕES ",;
"o comportamento da rotina SPED CONTRIBUIÇÕES ",;
"o comportamento da rotina SPED CONTRIBUIÇÕES ",;
"2=Varejo; ",;
"2=Varejo; ",;
"2=Varejo; ",;
" ",;
" ",;
" ",;
"S","S"})

AADD(aSx6,{"  ","MV_SPDCQTH","N",;
"Parametro define a quantidade de Threads ",;
"Parametro define a quantidade de Threads ",;
"Parametro define a quantidade de Threads ",;
"que serao utilizadas no proc. MultiThread ",;
"que serao utilizadas no proc. MultiThread ",;
"que serao utilizadas no proc. MultiThread ",;
"da rotina SPED CONTRIB. - Max. = 5 " ,;
"da rotina SPED CONTRIB. - Max. = 5 " ,;
"da rotina SPED CONTRIB. - Max. = 5 " ,;
"0",;
"0",;
"0",;
"S","S"})

AADD(aSx6,{"  ","MV_QTAEC","N",;
"Parametro define a quantidade de Threads ",;
"Parametro define a quantidade de Threads ",;
"Parametro define a quantidade de Threads ",;
"que serao utilizadas no proc. MultiThread ",;
"que serao utilizadas no proc. MultiThread ",;
"que serao utilizadas no proc. MultiThread ",;
"do arquivo da EFD Contribuições " ,;
"do arquivo da EFD Contribuições " ,;
"do arquivo da EFD Contribuições " ,;
"0",;
"0",;
"0",;
"S","S"})
AADD(aSx6,{"  ","MV_SPDCGPC","L",;
"Define se gera informacoes do Produto ",;
"Define se gera informacoes do Produto ",;
"Define se gera informacoes do Produto ",;
"para os registros ref. a cupom fiscal ",;
"para os registros ref. a cupom fiscal ",;
"para os registros ref. a cupom fiscal ",;
"da rotina SPED CONTRIB. - Default .T. " ,;
"da rotina SPED CONTRIB. - Default .T. " ,;
"da rotina SPED CONTRIB. - Default .T. " ,;
".T.",;
".T.",;
".T.",;
"S","S"})

AADD(aSx6,{"  ","MV_SPDCGPP" , "L",;
"Define se gera o codigo de participante para o" ,;
"Define se gera o codigo de participante para o" ,;
"Define se gera o codigo de participante para o" ,;
"registro A100 da EFD Contribuicoes quando se" ,;
"registro A100 da EFD Contribuicoes quando se" ,;
"registro A100 da EFD Contribuicoes quando se" ,;
"tratar de prestacao de servico para Cons. Final" ,;
"tratar de prestacao de servico para Cons. Final" ,;
"tratar de prestacao de servico para Cons. Final" ,;
".T.",;
".T.",;
".T.",;
"S","S"})

AADD(aSx6,{"  ","MV_SPDCTTO","N",;
"Define TimeOut de cada Thread da ",;
"Define TimeOut de cada Thread da ",;
"Define TimeOut de cada Thread da ",;
"rotina SPED CONTRIB. Informar em  ",;
"rotina SPED CONTRIB. Informar em  ",;
"rotina SPED CONTRIB. Informar em  ",;
"milissegundos.Default-190000000ms=52Hr" ,;
"milissegundos.Default-190000000ms=52Hr" ,;
"milissegundos.Default-190000000ms=52Hr" ,;
"190000000",;
"190000000",;
"190000000",;
"S","S"})

AADD(aSx6,{"  ","MV_APICMST","C",;
"Define a natureza a ser utilizada na geracao         ",;
"Define a natureza a ser utilizada na geracao         ",;
"Define a natureza a ser utilizada na geracao      	  ",;
"automatica do titulo com o valor do ICMS ST apurado  ",;
"automatica do titulo com o valor do ICMS ST apurado  ",;
"automatica do titulo com o valor do ICMS ST apurado  ",;
"no periodo pela rotina de apuracao - MATA953.        ",;
"no periodo pela rotina de apuracao - MATA953.        ",;
"no periodo pela rotina de apuracao - MATA953.        ",;
"","","","S","S"})
AADD(aSx6,{"","MV_REGESIM","L",;
"Habilita o Registro Simplificado MT               ",;
"Habilita o Registro Simplificado MT               ",;
"Habilita o Registro Simplificado MT               ",;
"","",;
"","",;
"","",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_PERCATM","N",;
"Percentual da Carga Tributaria Media, do          ",;
"Percentual da Carga Tributaria Media, do          ",;
"Percentual da Carga Tributaria Media, do          ",;
"destinatario MT. Operações de Entrada.            ",;
"destinatario MT. Operações de Entrada.            ",;
"destinatario MT. Operações de Entrada.            ",;
"","",;
"","",;
"","",;
"S","S"})

AADD(aSx6,{"  ","MV_PERFECP","N",;
"Percentual da Carga devida ao Fundo     ",;
"Percentual da Carga devida ao Fundo     ",;
"Percentual da Carga devida ao Fundo     ",;
"de Mato Grosso. Operações de Entrada. 	 ",;
"de Mato Grosso. Operações de Entrada.   ",;
"de Mato Grosso. Operações de Entrada.   ",;
"","",;
"","",;
"","",;
"S","S"})

AADD(aSx6,{"  ","MV_FECPMT","C",;
"Campo na tabela SB1(Cadastro de Produtos) que",;
"Campo na tabela SB1(Cadastro de Produtos) que",;
"Campo na tabela SB1(Cadastro de Produtos) que",;
"indica Valor da aliquota FECP para o Estado  ",;
"indica Valor da aliquota FECP para o Estado  ",;
"indica Valor da aliquota FECP para o Estado  ",;
"do Mato Grosso.",;
"do Mato Grosso.",;
"do Mato Grosso.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_DETGNRE","C",;
"Informe a UF e o Detalhamento da Receita",;
"Informe a UF e o Detalhamento da Receita",;
"Informe a UF e o Detalhamento da Receita",;
"para a GNRE Online.",;
"para a GNRE Online.",;
"para a GNRE Online.",;
"","","","","","",;
"S","S"})

AADD(aSx6,{"  ","MV_DATAPAG","N",;
"Informar o número de dias úteis que será",;
"Informar o número de dias úteis que será",;
"Informar o número de dias úteis que será",;
"utilizado para buscar a Data valida ",;
"utilizado para buscar a Data valida",;
"utilizado para buscar a Data valida",;
"de Pagamento.",;
"de Pagamento.",;
"de Pagamento.",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_GNREREF","C",;
"Informe a UF e o Intervalo de Referencia",;
"Informe a UF e o Intervalo de Referencia",;
"Informe a UF e o Intervalo de Referencia",;
"para a GNRE Online.",;
"para a GNRE Online.",;
"para a GNRE Online.";
,"","","","","","",;
"S","S"})

AADD(aSx6,{"  ","MV_GNRCOM","C",;
"Informe código da receita por Operação. ",;
"Informe código da receita por Operação. ",;
"Informe código da receita por Operação. ",;
"100013 Comunicação",;
"100013 Comunicação",;
"100013 Comunicação",;
"","","","","","",;
"S","S"})
          
AADD(aSx6,{"  ","MV_GNRELE","C",;
"Informe código da receita por Operação. ",;
"Informe código da receita por Operação. ",;
"Informe código da receita por Operação. ",;
"100021 Energia Elétrica",;
"100021 Energia Elétrica",;
"100021 Energia Elétrica",;
"","","","","","",;
"S","S"})

AADD(aSx6,{"  ","MV_GNRTRAN","C",;
"Informe código da receita por Operação. ",;
"Informe código da receita por Operação. ",;
"Informe código da receita por Operação. ",;
"100030 Transporte",;
"100030 Transporte",;
"100030 Transporte",;
"","","","","","",;
"S","S"})
            
AADD(aSx6,{"  ","MV_GNDIFAL","C",;
"Informe código da receita por Operação. ",;
"Informe código da receita por Operação. ",;
"Informe código da receita por Operação. ",;
"100102 ICMS complementar EC 87",;
"100102 ICMS complementar EC 87",;
"100102 ICMS complementar EC 87",;
"","","","","","",;
"S","S"})			

AADD(aSx6,{"  ","MV_GNFPDIF","C",;
"Informe código da receita por Operação. ",;
"Informe código da receita por Operação. ",;
"Informe código da receita por Operação. ",;
"100129 Fundo de Combate Pobreza EC 87",;
"100129 Fundo de Combate Pobreza EC 87",;
"100129 Fundo de Combate Pobreza EC 87",;
"","","","","","",;
"S","S"})            

AADD(aSx6,{"  ","MV_GNDIFUF","C",;
"Informe código da receita por Operação.",;
"Informe código da receita por Operação.",;
"Informe código da receita por Operação.",;
"ICMS complementar EC 87",;
"ICMS complementar EC 87",;
"ICMS complementar EC 87",;
"Por Estado separados por barra '\'.",;
"Por Estado separados por barra '\'.",;
"Por Estado separados por barra '\'.",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_GNFPDUF","C",;
"Informe código da receita por Operação. ",;
"Informe código da receita por Operação. ",;
"Informe código da receita por Operação. ",;
"Fundo de Combate Pobreza EC 87",;
"Fundo de Combate Pobreza EC 87",;
"Fundo de Combate Pobreza EC 87",;
"Por Estado separados por barra '\'.",;
"Por Estado separados por barra '\'.",;
"Por Estado separados por barra '\'.",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_RECEINF","C",;
"Informe código da receita por Operação.",;
"Informe código da receita por Operação.",;
"Informe código da receita por Operação.",;
"","","","","","","","","",;
"S","S"})

AADD(aSx6,{"  ","MV_RECEAPU","C",;
"Informe código da receita por Apuração.",;
"Informe código da receita por Apuração.",;
"Informe código da receita por Apuração.",;
"","","","","","","","","",;
"S","S"})

AADD(aSx6,{"  ","MV_GNREPRO","C",;
"Informe código do Produto para a GNRE.",;
"Informe código do Produto para a GNRE.",;
"Informe código do Produto para a GNRE.";
,"","","","","","","","","",;
"S","S"})

AADD(aSx6,{"  ","MV_ACPPCAG","C",;
"Informar a alíquota de Crédito Presumido de   ",;
"Informar a alíquota de Crédito Presumido de   ",;
"Informar a alíquota de Crédito Presumido de   ",;
"PIS e Cofins, combase na lei 12.058/2009      ",;
"PIS e Cofins, combase na lei 12.058/2009      ",;
"PIS e Cofins, combase na lei 12.058/2009      ",;
"IN RFB nº 977, de 14 novembro de 2009.       ",;
"IN RFB nº 977, de 14 novembro de 2009.       ",;
"IN RFB nº 977, de 14 novembro de 2009.       ",;
'{0.8250,3.8}',;
'{0.8250,3.8}',;
'{0.8250,3.8}',;
"S","S"})

AADD(aSx6,{"  ","MV_DAPCCPA","C",;
"Informar a descrição que será utilizada no    ",;
"Informar a descrição que será utilizada no    ",;
"Informar a descrição que será utilizada no    ",;
"ajuste de crédito presumido da lei 12.058/2009",;
"ajuste de crédito presumido da lei 12.058/2009",;
"ajuste de crédito presumido da lei 12.058/2009",;
"e será utilizado no registro (M110/M510).     ",;
"e será utilizado no registro (M110/M510).     ",;
"e será utilizado no registro (M110/M510).     ",;
'Crédito presumido conforme lei 12.058/2009 e Instrução Normativa RFB nº 977, de 14 de dezembro de 2009',;
'Crédito presumido conforme lei 12.058/2009 e Instrução Normativa RFB nº 977, de 14 de dezembro de 2009',;
'Crédito presumido conforme lei 12.058/2009 e Instrução Normativa RFB nº 977, de 14 de dezembro de 2009',;
"S","S"})

AADD(aSx6,{"  ","MV_CAJCPPC","C",;
"Informar o código que será utilizado no ajuste",;
"Informar o código que será utilizado no ajuste",;
"Informar o código que será utilizado no ajuste",;
"de crédito presumido da lei 12.058/2009 que   ",;
"de crédito presumido da lei 12.058/2009 que   ",;
"de crédito presumido da lei 12.058/2009 que   ",;
"conforme tabela 4.3.8 da RFB.                 ",;
"conforme tabela 4.3.8 da RFB.                 ",;
"conforme tabela 4.3.8 da RFB.                 ",;
'03',;
'03',;
'03',;
"S","S"})

AADD(aSx6,{"  ","MV_GNREDF","C",;
"Indica se as Guias do DIFAL e FECP deverão ser",;
"Indica se as Guias do DIFAL e FECP deverão ser",;
"Indica se as Guias do DIFAL e FECP deverão ser",;
"geradas de forma separada ou em uma única Guia",;
"geradas de forma separada ou em uma única Guia",;
"geradas de forma separada ou em uma única Guia",;
"1=Guias Separadas; 2=Única Guia",;
"1=Guias Separadas; 2=Única Guia",;
"1=Guias Separadas; 2=Única Guia",;
'1',;
'1',;
'1',;
"S","S"})


AADD(aSx6,{"  ","MV_CPPCAGR","L",;
"Indica se irá processar crédito presumido de PIS  ",;
"Indica se irá processar crédito presumido de PIS  ",;
"Indica se irá processar crédito presumido de PIS  ",;
"e Cofins conforme lei 12.058/2009 e Instrução  ",;
"e Cofins conforme lei 12.058/2009 e Instrução  ",;
"e Cofins conforme lei 12.058/2009 e Instrução  ",;
"Normativa RFB nº 977 no SPED PIS COFINS. ",;
"Normativa RFB nº 977 no SPED PIS COFINS. ",;
"Normativa RFB nº 977 no SPED PIS COFINS. ",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_NCMCPPC","C",;
"NCM de exportação que serão utilizados  ",;
"NCM de exportação que serão utilizados  ",;
"NCM de exportação que serão utilizados  ",;
"para a geração do crédito presumido     ",;
"para a geração do crédito presumido     ",;
"para a geração do crédito presumido     ",;
"de PIS e COFINS conforme lei 12.058/2009",;
"de PIS e COFINS conforme lei 12.058/2009",;
"de PIS e COFINS conforme lei 12.058/2009",;
'{"0201","0202","02061000","020620","020621","020629","02102000","05069000","05069000","05100010","1502001"}',;
'{"0201","0202","02061000","020620","020621","020629","02102000","05069000","05069000","05100010","1502001"}',;
'{"0201","0202","02061000","020620","020621","020629","02102000","05069000","05069000","05100010","1502001"}',;
"S","S"})

AADD(aSx6,{"  ","MV_DC5602","C",;
"Informe as NCMs e valores para cálculo de PIS",;
"Informe as NCMs e valores para cálculo de PIS",;
"Informe as NCMs e valores para cálculo de PIS",;
"e COFINS, considerando regras do Decreto 5602",;
"e COFINS, considerando regras do Decreto 5602",;
"e COFINS, considerando regras do Decreto 5602",;
"para redução da alíquota zero",;
"para redução da alíquota zero",;
"para redução da alíquota zero",;
"",;
"",;
"",;
"S","S"})
AADD(aSx6,{"  ","MV_ADIFECP","C",;
"Campo na tabela SB1(Cadastro de Produtos) que",;
"Campo na tabela SB1(Cadastro de Produtos) que",;
"Campo na tabela SB1(Cadastro de Produtos) que",;
"sera somado ao Valor da aliquota do FECP ",;
"sera somado ao Valor da aliquota do FECP ",;
"sera somado ao Valor da aliquota do FECP ",;
"do Estado do Mato Grosso.",;
"do Estado do Mato Grosso.",;
"do Estado do Mato Grosso.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_UFGNRE","C",;
"Apenas as UF's que possuem GNRE Online.",;
"","","","","","","","","","","",;
"S","S"})

AADD(aSx6,{"  ","MV_GNRENF","L",;
"Habilitar o parametro para que não seja gerada a, ",;
"Habilitar o parametro para que não seja gerada a,  ",;
"Habilitar o parametro para que não seja gerada a, ",;
"tela GNRE quando a opção Gera Guia de Recolhimento",;
"tela GNRE quando a opção Gera Guia de Recolhimento",;
"tela GNRE quando a opção Gera Guia de Recolhimento",;
"(MATA460A) estiver como Sim.",;
"(MATA460A) estiver como Sim.",;
"(MATA460A) estiver como Sim.",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_CSER156","C",;
"Campo na tabela SB1(Cadastro de Produtos) que",;
"Campo na tabela SB1(Cadastro de Produtos) que",;
"Campo na tabela SB1(Cadastro de Produtos) que",;
"indica o Código de Servico conforme o Manual",;
"indica o Código de Servico conforme o Manual",;
"indica o Código de Servico conforme o Manual",;
"da Portaria CAT 156/2010.",;
"da Portaria CAT 156/2010.",;
"da Portaria CAT 156/2010.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_GIABCIO","C",;
"Informar CFOPs cuja escrituracao deva ser apenas",;
"Informar CFOPs cuja escrituracao deva ser apenas",;
"Informar CFOPs cuja escrituracao deva ser apenas",;
"nas colunas 'Base Calculo','Isento' e/ou 'Outras',",;
"nas colunas 'Base Calculo','Isento' e/ou 'Outras',",;
"nas colunas 'Base Calculo','Isento' e/ou 'Outras',",;
"de acordo com Tabela de Codigos Fiscais da GIA-RS",;
"de acordo com Tabela de Codigos Fiscais da GIA-RS",;
"de acordo com Tabela de Codigos Fiscais da GIA-RS",;
"1116/1117/2116/2117/5116/5117/6116/6117/",;
"1116/1117/2116/2117/5116/5117/6116/6117/",;
"1116/1117/2116/2117/5116/5117/6116/6117/",;
"S","S"})

AADD(aSx6,{"  ","MV_GIAVCIE","C",;
"Informar CFOPs cuja escrituracao deva ser apenas",;
"Informar CFOPs cuja escrituracao deva ser apenas",;
"Informar CFOPs cuja escrituracao deva ser apenas",;
"nas colunas Val Contábil e Importancias Excluídas",;
"nas colunas Val Contábil e Importancias Excluídas",;
"nas colunas Val Contábil e Importancias Excluídas",;
"de acordo com Tabela de Codigos Fiscais da GIA-RS",;
"de acordo com Tabela de Codigos Fiscais da GIA-RS",;
"de acordo com Tabela de Codigos Fiscais da GIA-RS",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_PRODAGR","C",;
"Indica o campo da tabela SB1 (Cadastro de Produto)",;
"Indica o campo da tabela SB1 (Cadastro de Produto)",;
"Indica o campo da tabela SB1 (Cadastro de Produto)",;
"utilizado nas Atividades Agroindustriais.    	   ",;
"utilizado nas Atividades Agroindustriais.    	   ",;
"utilizado nas Atividades Agroindustriais.         ",;
"","",;
"","",;
"","",;
"S","S"})

AADD(aSx6,{"  ","MV_PRODLEI","C",;
"Indica o campo da tabela SB1 (Cadastro de Produto)",;
"Indica o campo da tabela SB1 (Cadastro de Produto)",;
"Indica o campo da tabela SB1 (Cadastro de Produto)",;
"que deve ser tratado nas operacões de ",;
"que deve ser tratado nas operações de ",;
"que deve ser tratado nas operações de ",;
"industrialização de leite in natura. ",;
"industrialização de leite in natura.",;
"industrialização de leite in natura.",;
"","",;
"","S","S"})

AADD(aSx6,{"","MV_F9SKPNF","L",;
"Tratamento para o bloco G do SPED Fiscal onde os  ",;
"Tratamento para o bloco G do SPED Fiscal onde os  ",;
"Tratamento para o bloco G do SPED Fiscal onde os  ",;
"campos considerados da tabela SF9. F9_VALICMS	   ",;
"campos considerados da tabela SF9. F9_VALICMS     ",;
"campos considerados da tabela SF9. F9_VALICMS     ",;
"MV_F9CC,MV_F9PL,MV_F9FRT,MV_F9ICMST e MV_F9DIF.   ",;
"MV_F9CC,MV_F9PL,MV_F9FRT,MV_F9ICMST e MV_F9DIF.   ",;
"MV_F9CC,MV_F9PL,MV_F9FRT,MV_F9ICMST e MV_F9DIF.   ",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_ICMST23","L",;
"Indica se vai haver o Controle para Restituição do  ",;
"Indica se vai haver o Controle para Restituição do  ",;
"Indica se vai haver o Controle para Restituição do  ",;
"ICMS-ST (Artigo 23, Livro III do RICMS/RS de 1997). ",;
"ICMS-ST (Artigo 23, Livro III do RICMS/RS de 1997). ",;
"ICMS-ST (Artigo 23, Livro III do RICMS/RS de 1997). ",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_UNMAPA","C",;
"Indica a unidade de medida do produto que será    ",;
"Indica a unidade de medida do produto que será    ",;
"Indica a unidade de medida do produto que será    ",;
"valida no relatorio Mapa, caso nao for            ",;
"valida no relatorio Mapa, caso nao for            ",;
"valida no relatorio Mapa, caso nao for            ",;
"preenchido, prevalecera a unid. cadastro produto. ",;
"preenchido, prevalecera a unid. cadastro produto. ",;
"preenchido, prevalecera a unid. cadastro produto. ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_STFRETE","L",;
"Para notas fiscais de serviço o primeiro",;
"Para notas fiscais de serviço o primeiro",;
"Para notas fiscais de serviço o primeiro",;
"caracter do codigo do CST_ICMS(Cod da Sit Trib)",;
"caracter do codigo do CST_ICMS(Cod da Sit Trib) ",;
"caracter do codigo do CST_ICMS(Cod da Sit Trib) ",;
"deverá ser igual a 0 (zero)",;
"deverá ser igual a 0 (zero)",;
"deverá ser igual a 0 (zero)",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_DATAEXP","L",;
"Indica se a Data da Declaração recebe informação ",;
"Indica se a Data da Declaração recebe informação",;
"Indica se a Data da Declaração recebe informação",;
"do campo DTDDE ou da data DTAVRB. Se T ou F",;
"do campo DTDDE ou da data DTAVRB. Se T ou F",;
"do campo DTDDE ou da data DTAVRB. Se T ou F",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_ALQDFB1","C",;
"Indica o campo da tabela SB1 que informa se o     ",;
"Indica o campo da tabela SB1 que informa se o     ",;
"Indica o campo da tabela SB1 que informa se o     ",;
"produto utilizará Exceção Fiscal mesmo que o      ",;
"produto utilizará Exceção Fiscal mesmo que o      ",;
"produto utilizará Exceção Fiscal mesmo que o      ",;
"Contribuinte esteja enquadrado no Simples Nacional",;
"Contribuinte esteja enquadrado no Simples Nacional",;
"Contribuinte esteja enquadrado no Simples Nacional",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_GISSOBR","L",;
"Indica se o contribuinte utilizará os registros ",;
"Indica se o contribuinte utilizará os registros ",;
"Indica se o contribuinte utilizará os registros ",;
"para Nota Fiscais com Obras.",;
"para Nota Fiscais com Obras",;
"para Nota Fiscais com Obras",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_GISSCOD","L",;
"Indica se o contribuinte utilizará os registros ",;
"Indica se o contribuinte utilizará os registros ",;
"Indica se o contribuinte utilizará os registros ",;
"para Nota Fiscais CODESP.",;
"para Nota Fiscais CODESP.",;
"para Nota Fiscais CODESP.",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_GISSPUB","L",;
"Indica se o contribuinte utilizará os registros ",;
"Indica se o contribuinte utilizará os registros ",;
"Indica se o contribuinte utilizará os registros ",;
"para Nota Fiscais - Orgão Público.",;
"para Nota Fiscais - Orgão Público.",;
"para Nota Fiscais - Orgão Público.",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_GISSBAN","L",;
"Indica se o contribuinte utilizará os registros ",;
"Indica se o contribuinte utilizará os registros ",;
"Indica se o contribuinte utilizará os registros ",;
"para Nota Fiscais de Serviço Bancário.",;
"para Nota Fiscais de Serviço Bancário.",;
"para Nota Fiscais de Serviço Bancário.",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_SOMAICM","L",;
"Calcula a base de imposto IPI ",;
"Calcula a base de imposto IPI ",;
"Calcula a base de imposto IPI ",;
"com o valor do imposto do ICMS próprio.",;
"com o valor do imposto do ICMS próprio.",;
"com o valor do imposto do ICMS próprio.",;
"Se .T. ou .F.",;
"Se .T. ou .F.",;
"Se .T. ou .F.",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_SOMAIPI","L",;
"Calcula a base de ICMS-ST",;
"Calcula a base de ICMS-ST",;
"Calcula a base de ICMS-ST",;
"com o valor IPI.",;
"com o valor IPI.",;
"com valor IPI.",;
"Se .T. ou .F.",;
"Se .T. ou .F.",;
"Se .T. ou .F.",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_ARQPROP","L",;
"Se .F.= Considera o parametro MV_ARQPROD,",;
"Se .F.= Considera o parametro MV_ARQPROD,",;
"Se .F.= Considera o parametro MV_ARQPROD,",;
"se .T.= Verifica o preenchimento dos",;
"se .T.= Verifica o preenchimento dos",;
"se .T.= Verifica o preenchimento dos",;
"campos.",;
"campos.",;
"campos.",;
".T.",;
".T.",;
".T.",;
"S","S"})

AADD(aSx6,{"","MV_VALICM","L",;
"Calcula o credito presumido de MG",;
"Calcula o credito presumido de MG",;
"Calcula o credito presumido de MG",;
"nas notas fiscais de saída pelo valor do ICMS",;
"nas notas fiscais de saída pelo valor do ICMS ",;
"nas notas fiscais de saída pelo valor do ICMS",;
"Se .T. ou .F.",;
"Se .T. ou .F.",;
"Se .T. ou .F.",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_REBICM","L",;
"Indica que Somente será aplicada redução depois   ",;
"Indica que Somente será aplicada redução depois   ",;
"Indica que Somente será aplicada redução depois   ",;
"de Calculado ICMS.								   ",;
"de Calculado ICMS.								   ",;
"de Calculado ICMS.								   ",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_ENERGIA","C",;
"Define quais naturezas serao processadas ",;
"Define quais naturezas serao processadas ",;
"Define quais naturezas serao processadas ",;
"na linha 04- Despesas de Energia Eletrica.",;
"na linha 04- Despesas de Energia Eletrica.",;
"na linha 04- Despesas de Energia Eletrica.",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_ALUPRED","C",;
"Define quais naturezas serao processadas ",;
"Define quais naturezas serao processadas ",;
"Define quais naturezas serao processadas ",;
"na linha 05- Despesas de Alugueis de Predios",;
"na linha 05- Despesas de Alugueis de Predios",;
"na linha 05- Despesas de Alugueis de Predios",;
"Locados de Pessoas Jurídicas.",;
"Locados de Pessoas Jurídicas.",;
"Locados de Pessoas Jurídicas.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_ALUMAQU","C",;
"Define quais naturezas serao processadas ",;
"Define quais naturezas serao processadas ",;
"Define quais naturezas serao processadas ",;
"na linha 06- Despesas de Alugueis de Maquinas",;
"na linha 06- Despesas de Alugueis de Maquinas",;
"na linha 06- Despesas de Alugueis de Maquinas",;
"e Equipamentos Locados de Pessoas Juridicas.",;
"e Equipamentos Locados de Pessoas Juridicas.",;
"e Equipamentos Locados de Pessoas Juridicas.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_BARUCAN","C",;
"Indicar o campo na tabela SF3 que contem a descri-",;
"Indicar o campo na tabela SF3 que contem a descri-",;
"Indicar o campo na tabela SF3 que contem a descri-",;
"ção do cancelamento da nota fiscal de ISS de      ",;
"ção do cancelamento da nota fiscal de ISS de      ",;
"ção do cancelamento da nota fiscal de ISS de      ",;
"Barueri - SP                                      ",;
"Barueri - SP                                      ",;
"Barueri - SP                                      ",;
"",;
"",;
"",;
"",""})

AADD(aSx6,{"","MV_ART117","L",;
"Indica se, nos casos do Art 117 serão considerados",;
"Indica se, nos casos do Art 117 serão considerados",;
"Indica se, nos casos do Art 117 serão considerados",;
"os produtos de material de consumo que não tiveram ",;
"os produtos de material de consumo que não tiveram ",;
"os produtos de material de consumo que não tiveram ",;
"calculo de diferencial de aliquota                 ",;
"calculo de diferencial de aliquota                 ",;
"calculo de diferencial de aliquota                 ",;
"T",;
"T",;
"T",;
"S","S"})

AADD(aSx6,{"","MV_CFONECF","C",;
"Indica quais os CFOPs que NÃO deverão gerar o     ",;
"Indica quais os CFOPs que NÃO deverão gerar o     ",;
"Indica quais os CFOPs que NÃO deverão gerar o     ",;
"registro 54 do Sintegra, e gerar os campos 11     ",;
"registro 54 do Sintegra, e gerar os campos 11     ",;
"registro 54 do Sintegra, e gerar os campos 11     ",;
"ao 16 do registro 50 do Sintegra zerados.         ",;
"ao 16 do registro 50 do Sintegra zerados.         ",;
"ao 16 do registro 50 do Sintegra zerados.         ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_PFSENAR","C",;
"Informe o prefixo a ser utilizado na geracao dos  ",;
"Informe o prefixo a ser utilizado na geracao dos  ",;
"Informe o prefixo a ser utilizado na geracao dos  ",;
"titulos a pagar referente ao Senar",;
"titulos a pagar referente ao Senar",;
"titulos a pagar referente ao Senar",;
"",;
"",;
"",;
'"SENAR"',;
'"SENAR"',;
'"SENAR"',;
"S","S"})

AADD(aSx6,{"","MV_APSENAR","C",;
"Informe a natureza a ser utilizada na geracao dos ",;
"Informe a natureza a ser utilizada na geracao dos ",;
"Informe a natureza a ser utilizada na geracao dos ",;
"titulos a pagar referente ao Senar",;
"titulos a pagar referente ao Senar",;
"titulos a pagar referente ao Senar",;
"",;
"",;
"",;
"SENAR",;
"SENAR",;
"SENAR",;
"S","S"})

AADD(aSx6,{"","MV_LOCACAO","C",;
"Informe o grupo do produto de Locacao             ",;
"Informe o grupo do produto de Locacao             ",;
"Informe o grupo do produto de Locacao             ",;
"de Bens Moveis.								   ",;
"de Bens Moveis.								   ",;
"de Bens Moveis.								   ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_DIEFINV","L",;
"Utilizado para definir o preenchimento da situacao",;
"Utilizado para definir o preenchimento da situacao",;
"Utilizado para definir o preenchimento da situacao",;
"do Produto Intermediario no layout de inventario ",;
"do Produto Intermediario no layout de inventario ",;
"do Produto Intermediario no layout de inventario ",;
"da DIEF-CE.",;
"da DIEF-CE.",;
"da DIEF-CE.",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_74ITEM","L",;
"Indica se deve ser gerado o registro de inventario",;
"Indica se deve ser gerado o registro de inventario",;
"Indica se deve ser gerado o registro de inventario",;
"R74-Sintegra Em / De poder de Terceiros           ",;
"R74-Sintegra Em / De poder de Terceiros           ",;
"R74-Sintegra Em / De poder de Terceiros           ",;
"Se .T. ou .F.",;
"Se .T. ou .F.",;
"Se .T. ou .F.",;
".T.",;
".T.",;
".T.",;
"S","S"})

AADD(aSx6,{"  ","MV_DESBASC","C",;
"Define data da execução do serviço no bloco A do  ",;
"Define data da execução do serviço no bloco A do  ",;
"Define data da execução do serviço no bloco A do  ",;
"SPED Contribuições. 1-Data do último dia do mês;",;
"SPED Contribuições. 1-Data do último dia do mês;",;
"SPED Contribuições. 1-Data do último dia do mês;",;
"2-Data de emissão da nota.                         ",;
"2-Data de emissão da nota.                         ",;
"2-Data de emissão da nota.                         ",;
"1",;
"1",;
"1",;
"S","S"})

AADD(aSx6,{"  ","MV_SPEDCSC","L",;
"Informar .T. para considerar operações sem direito",;
"Informar .T. para considerar operações sem direito",;
"Informar .T. para considerar operações sem direito",;
"ao crédito de PIS e da COFINS no SPED             ",;
"ao crédito de PIS e da COFINS no SPED             ",;
"ao crédito de PIS e da COFINS no SPED             ",;
"Contribuições.",;
"Contribuições.",;
"Contribuições.",;
"F",;
"F",;
"F",;
"S","S"})


AADD(aSx6,{"  ","MV_FISCTRB","C",;
"Informar método de consulta do percentual de carga",;
"Informar método de consulta do percentual de carga",;
"Informar método de consulta do percentual de carga",;
"tributária.Informe 1 para tratamento legado ou 2 ",;
"tributária.Informe 1 para tratamento legado ou 2 ",;
"tributária.Informe 1 para tratamento legado ou 2 ",;
"alíquotas da Nota Fiscal e CGA/CGB.",;
"alíquotas da Nota Fiscal e CGA/CGB.",;
"alíquotas da Nota Fiscal e CGA/CGB.",;
"1",;
"1",;
"1",;
"S","S"})

AADD(aSx6,{"  ","MV_FISALCT","C",;
"Informar qual o método de composição da carga",;
"Informar qual o método de composição da carga",;
"Informar qual o método de composição da carga",;
"tributária quando MV_FISCTRB = 2.",;
"tributária quando MV_FISCTRB = 2.",;
"tributária quando MV_FISCTRB = 2.",;
"",;
"",;
"",;
"3",;
"3",;
"3",;
"S","S"})

AADD(aSx6,{"  ","MV_C13906","C",;
"Informar os CFOPs de Notas de Prestação de serviço",;
"Informar os CFOPs de Notas de Prestação de serviço",;
"Informar os CFOPs de Notas de Prestação de serviço",;
"de Comunicação que serão consideradas para o ",;
"de Comunicação que serão consideradas para o ",;
"de Comunicação que serão consideradas para o ",;
"tratamento do Convênio 139/06",;
"tratamento do Convênio 139/06",;
"tratamento do Convênio 139/06",;
"",;
"",;
"",;
"S","S"})  

AADD(aSx6,{"  ","MV_139GNUF","C",;
"Informar as UF que não serão consideradas para ",;
"Informar as UF que não serão consideradas para ",;
"Informar as UF que não serão consideradas para ",;
"geração da GNRE referente as operações do Convênio ",;
"geração da GNRE referente as operações do Convênio ",;
"geração da GNRE referente as operações do Convênio ",;
"139/06 na apuração de ICMS",;
"139/06 na apuração de ICMS",;
"139/06 na apuração de ICMS",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_INTBLCI","C",;
"Indicador das integracoes para processamento",;
"Indicador das integracoes para processamento",;
"Indicador das integracoes para processamento",;
"e geracao do bloco I da EFD Contribuicoes.        ",;
"e geracao do bloco I da EFD Contribuicoes.        ",;
"e geracao do bloco I da EFD Contribuicoes.        ",;
"",;
"",;
"",;
"3",;
"3",;
"3",;
"S","S"})

AADD(aSx6,{"","MV_BLOCPMT","L",;
"Define se  na geração do SPED Contribuições irá",;
"Define se  na geração do SPED Contribuições irá",;
"Define se  na geração do SPED Contribuições irá",;
"processar o bloco P com MultThread.",;
"processar o bloco P com MultThread.",;
"processar o bloco P com MultThread.",;
"",;
"",;
"",;
"F",;
"F",;
"F",;
"S","S"})

AADD(aSx6,{"","MV_GRBLOCM'","L",;
"Define se  na geração do SPED PIS COFINS o bloco  ",;
"Define se  na geração do SPED PIS COFINS o bloco  ",;
"Define se  na geração do SPED PIS COFINS o bloco  ",;
"M será calculado pelo ERP ou não. T o bloco M será",;
"M será calculado pelo ERP ou não. T o bloco M será",;
"M será calculado pelo ERP ou não. T o bloco M será",;
"calculado, F o bloco M não será calculado.",;
"calculado, F o bloco M não será calculado.",;
"calculado, F o bloco M não será calculado.",;
"F",;
"F",;
"F",;
"S","S"})


AADD(aSx6,{"","MV_QTDTAEC","N",;
"Define a quantidade de Threads no processamento   ",;
"Define a quantidade de Threads no processamento   ",;
"Define se  na geração do SPED PIS COFINS o bloco  ",;
"da apuração da EFD Contribuições. Se conteúdo for ",;
"da apuração da EFD Contribuições. Se conteúdo for ",;
"da apuração da EFD Contribuições. Se conteúdo for ",;
"0(zero) a rotina não será processado em MultiThread",;
"0(zero) a rotina não será processado em MultiThread",;
"0(zero) a rotina não será processado em MultiThread",;
"0",;
"0",;
"0",;
"S","S"})

AADD(aSx6,{"","MV_DFCRDPC'","L",;
"Indica se irá processar o tratamento de diferimtno",;
"Indica se irá processar o tratamento de diferimtno",;
"Indica se irá processar o tratamento de diferimtno",;
"do créditos de PIS e COFINS no SPED Contribuições.",;
"do créditos de PIS e COFINS no SPED Contribuições.",;
"do créditos de PIS e COFINS no SPED Contribuições.",;
"",;
"",;
"",;
"F",;
"F",;
"F",;
"S","S"})

AADD(aSx6,{"  ","MV_OCODCSC","C",;
"Órdem dos códigos de créditos da tabela 4.3.6 para",;
"Órdem dos códigos de créditos da tabela 4.3.6 para",;
"Órdem dos códigos de créditos da tabela 4.3.6 para",;
"geração dos valores de créditos de PIS e da COFINS",;
"geração dos valores de créditos de PIS e da COFINS",;
"geração dos valores de créditos de PIS e da COFINS",;
"no SPED Contribuições.                ",;
"no SPED Contribuições.                ",;
"no SPED Contribuições.                ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_B1CPSST","C",;
"Campo da tabela SB1 que indica o percentual que   ",;
"Campo da tabela SB1 que indica o percentual que   ",;
"Campo da tabela SB1 que indica o percentual que   ",;
"será utilizado no cálculo da Substituição         ",;
"será utilizado no cálculo da Substituição         ",;
"será utilizado no cálculo da Substituição         ",;
"tributária de PIS para fabricantes de cigarro.    ",;
"tributária de PIS para fabricantes de cigarro.    ",;
"tributária de PIS para fabricantes de cigarro.    ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_B1CCFST","C",;
"Campo da tabela SB1 que indica o percentual que   ",;
"Campo da tabela SB1 que indica o percentual que   ",;
"Campo da tabela SB1 que indica o percentual que   ",;
"será utilizado no cálculo da Substituição         ",;
"será utilizado no cálculo da Substituição         ",;
"será utilizado no cálculo da Substituição         ",;
"tributária da COFINS para fabricantes de cigarro. ",;
"tributária da COFINS para fabricantes de cigarro. ",;
"tributária da COFINS para fabricantes de cigarro. ",;
"",;
"",;
"",;
"S","S"})


AADD(aSx6,{"  ","MV_UFIPM  ","C",;
"Define quais Estados estao aptos",;
"Define quais Estados estao aptos",;
"Define quais Estados estao aptos",;
"para a geracao do registro 1400 do SPED Fiscal    ",;
"para a geracao do registro 1400 do SPED Fiscal    ",;
"para a geracao do registro 1400 do SPED Fiscal    ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})
AADD(aSx6,{"  ","MV_PUPCCST","C",;
"Campo da tabela SB1 com o preço unitário que será ",;
"Campo da tabela SB1 indicando o preço unitário que",;
"Campo da tabela SB1 indicando o preço unitário que",;
"considerado para valor de venda a varejo no cálculo",;
"será considerado para o preco de varejo no cálculo",;
"será considerado para o preco de varejo no cálculo",;
"PIS/COFINS ST de fabricantes de cigarros",;
"de PIS/COFINS ST para fabricantes de cigarros",;
"de PIS/COFINS ST para fabricantes de cigarros",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_ESTTELE","L",;
"Indica que terá tratamento de serviço prestado    ",;
"Indica que terá tratamento de serviço prestado    ",;
"Indica que terá tratamento de serviço prestado    ",;
"de comunicação ainda não faturado e que será      ",;
"de comunicação ainda não faturado e que será      ",;
"de comunicação ainda não faturado e que será      ",;
"considerado no registro D600 do SPED PIS COFINS.  ",;
"considerado no registro D600 do SPED PIS COFINS.  ",;
"considerado no registro D600 do SPED PIS COFINS.  ",;
"F",;
"F",;
"F",;
"S","S"})

AADD(aSx6,{"  ","MV_CFOTELE","C",;
"Indica os CFOPS considerados para prestação de    ",;
"Indica os CFOPS considerados para prestação de    ",;
"Indica os CFOPS considerados para prestação de    ",;
"serviços de telecomunicação na geração do registro",;
"serviços de telecomunicação na geração do registro",;
"serviços de telecomunicação na geração do registro",;
"D600 do SPED PIS COFINS.                  ",;
"D600 do SPED PIS COFINS.                  ",;
"D600 do SPED PIS COFINS.                  ",;
"5301,6301,7301,5302,6302,5303,6303,5304,6304,5305,6305,5306,6306,5307,6307",;
"5301,6301,7301,5302,6302,5303,6303,5304,6304,5305,6305,5306,6306,5307,6307",;
"5301,6301,7301,5302,6302,5303,6303,5304,6304,5305,6305,5306,6306,5307,6307",;
"S","S"})

AADD(aSx6,{"  ","MV_NMCSPC","N",;
"Informar o número da quantidade de meses que",;
"Informar o número da quantidade de meses que",;
"Informar o número da quantidade de meses que",;
"serão considerados para buscar notas canceladas em",;
"serão considerados para buscar notas canceladas em",;
"serão considerados para buscar notas canceladas em",;
"meses anteriores para a geração do SPED PIS COFINS",;
"meses anteriores para a geração do SPED PIS COFINS",;
"meses anteriores para a geração do SPED PIS COFINS",;
"12",;
"12",;
"12",;
"S","S"})

AADD(aSx6,{"","MV_PERCAPD","C",;
"Informar o percentual para geração do bloco M ",;
"Informar o percentual para geração do bloco M ",;
"Informar o percentual para geração do bloco M ",;
"do SPED PIS COFINS, para CST com receitas em  ",;
"do SPED PIS COFINS, para CST com receitas em  ",;
"do SPED PIS COFINS, para CST com receitas em  ",;
"comum.                                        ",;
"comum.                                        ",;
"comum.                                        ",;
'{0,0,0}',;
'{0,0,0}',;
'{0,0,0}',;
"S","S"})

AADD(aSx6,{"","MV_SPEDAZ","L",;
"Define se  na geração do SPED PIS COFINS, será   ",;
"Define se  na geração do SPED PIS COFINS, será   ",;
"Define se  na geração do SPED PIS COFINS, será   ",;
"feito o tratamento de Alíquota Zero de PIS e     ",;
"feito o tratamento de Alíquota Zero de PIS e     ",;
"feito o tratamento de Alíquota Zero de PIS e     ",;
"COFINS.                                   ",;
"COFINS.                                   ",;
"COFINS.                                   ",;
"F",;
"F",;
"F",;
"S","S"})

AADD(aSx6,{"  ","MV_NRPRBIC","L",;
"Desabilita recalculo da parcela do ICMS referente ",;
"Desabilita recalculo da parcela do ICMS referente ",;
"Desabilita recalculo da parcela do ICMS referente ",;
"redução da base de cálculo no SPED FISCAL,registro",;
"redução da base de cálculo no SPED FISCAL,registro",;
"redução da base de cálculo no SPED FISCAL,registro",;
"C190 .T. para não recalcular .F. para recalcular",;
"C190 .T. para não recalcular .F. para recalcular",;
"C190 .T. para não recalcular .F. para recalcular",;
"F",;
"F",;
"F",;
"S","S"})

AADD(aSx6,{"","MV_CFAREC","C",;
"Informar os CFOPs para serem incluídos, além",;
"Informar os CFOPs para serem incluídos, além",;
"Informar os CFOPs para serem incluídos, além",;
"dos já pré definidos, para considerar como  ",;
"dos já pré definidos, para considerar como  ",;
"dos já pré definidos, para considerar como  ",;
"receitas no registro 0111 do SPED PIS/COFINS.",;
"receitas no registro 0111 do SPED PIS/COFINS.",;
"receitas no registro 0111 do SPED PIS/COFINS.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_CFEREC","C",;
"Informar os CFOPs para não serem considerados",;
"Informar os CFOPs para não serem considerados",;
"Informar os CFOPs para não serem considerados",;
"como receita no registro 0111 do SPED PIS/COFINS.",;
"como receita no registro 0111 do SPED PIS/COFINS.",;
"como receita no registro 0111 do SPED PIS/COFINS.",;
"                                               ",;
"                                               ",;
"                                               ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_CFNREC","C",;
"Informar os CFOPs considerados como receita ",;
"Informar os CFOPs considerados como receita ",;
"Informar os CFOPs considerados como receita ",;
"não operacional para gerar os registros no SPED ",;
"não operacional para gerar os registros no SPED ",;
"não operacional para gerar os registros no SPED ",;
"PIS COFINS, exceto o registro 0111. ",;
"PIS COFINS, exceto o registro 0111. ",;
"PIS COFINS, exceto o registro 0111. ",;
"",;
"",;
"",;
"S","S"})


AADD(aSx6,{"","MV_UFRESPD","C",;
"Define as UF que devem considerar como regime ",;
"Define as UF que devem considerar como regime ",;
"Define as UF que devem considerar como regime ",;
"especial os Clientes/Fornecedores optantes pelo",;
"especial os Clientes/Fornecedores optantes pelo",;
"especial os Clientes/Fornecedores optantes pelo",;
"Simples Nacional no SPED FISCAL ",;
"Simples Nacional no SPED FISCAL ",;
"Simples Nacional no SPED FISCAL ",;
"GO",;
"GO",;
"GO",;
"S","S"})

AADD(aSx6,{"","MV_INFWSIN","C",;
"Array com os campos do SF2 contendo as informacoes",;
"Array com os campos do SF2 contendo as informacoes",;
"Array com os campos do SF2 contendo as informacoes",;
" a serem apresentadas no WSSINAL sobre o frete    ",;
" a serem apresentadas no WSSINAL sobre o frete    ",;
" a serem apresentadas no WSSINAL sobre o frete    ",;
"Ex.: {'TxZero','OptDebito'}                       ",;
"Ex.: {'TxZero','OptDebito'}                       ",;
"Ex.: {'TxZero','OptDebito'}                       ",;
'{"",""}',;
'{"",""}',;
'{"",""}',;
"S","S"})

AADD(aSx6,{"","MV_CODOBR2","C",;
"Informação sobre o campo da tabela SA2",;
"Informação sobre o campo da tabela SA2",;
"Informação sobre o campo da tabela SA2",;
"que contém o campo que será utilizado para ",;
"que contém o campo que será utilizado para ",;
"que contém o campo que será utilizado para ",;
"informar o Código da Obra",;
"informar o Código da Obra",;
"informar o Código da Obra",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_CAMPSO","C",;
"Configuração da Operação a ser apresentada pelos ",;
"Configuração da Operação a ser apresentada pelos ",;
"Configuração da Operação a ser apresentada pelos ",;
"documentos na DMS.                               ",;
"documentos na DMS.                               ",;
"documentos na DMS.                               ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_ENDSER","C",;
"Array contendo o endereço, numero,",;
"Array contendo o endereço, numero,",;
"Array contendo o endereço, numero,",;
"complemento, bairro, cidade, UF e CEP",;
"complemento, bairro, cidade, UF e CEP",;
"complemento, bairro, cidade, UF e CEP",;
"do local do serviços prestados.",;
"do local do serviços prestados.",;
"do local do serviços prestados.",;
'{"","","","","",""}',;
'{"","","","","",""}',;
'{"","","","","",""}',;
"S","S"})

AADD(aSx6,{"","MV_NCMPC","C",;
"Array contendo o NCM e valores para efeito de redu",;
"Array contendo o NCM e valores para efeito de redu",;
"Array contendo o NCM e valores para efeito de redu",;
"cao zero das aliq.para PIS e COFINS.Serao zerados ",;
"cao zero das aliq.para PIS e COFINS.Serao zerados ",;
"cao zero das aliq.para PIS e COFINS.Serao zerados ",;
"senao exceder os valores informados nesse parametro",;
"senao exceder os valores informados nesse parametro",;
"senao exceder os valores informados nesse parametro",;
'{"",0}',;
'{"",0}',;
'{"",0}',;
"S","S"})

AADD(aSx6,{"","MV_RATPROP","L",;
"Desabilita o cálculo do crédito Pis/Cofins feito ",;
"Desabilita o cálculo do crédito Pis/Cofins feito ",;
"Desabilita o cálculo do crédito Pis/Cofins feito ",;
"por Rateio Proporcional. T = Desabilita. ",;
"por Rateio Proporcional. T = Desabilita. ",;
"por Rateio Proporcional. T = Desabilita. ",;
"F = Mantém cálculo por rateio.",;
"F = Mantém cálculo por rateio.",;
"F = Mantém cálculo por rateio.",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_APISSST","L",;
"Gerar o relatório MATR976 com o quadro",;
"Gerar o relatório MATR976 com o quadro",;
"Gerar o relatório MATR976 com o quadro",;
"da apuração do ISS substituto tributário",;
"da apuração do ISS substituto tributário",;
"da apuração do ISS substituto tributário",;
"Se .T. ou .F.",;
"Se .T. ou .F.",;
"Se .T. ou .F.",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_CONFRE","L",;
"Indica o tratamento das notas de conhecimento de  ",;
"Indica o tratamento das notas de conhecimento de  ",;
"Indica o tratamento das notas de conhecimento de  ",;
"frete com diferencial de ICMS interestaduais.     ",;
"frete com diferencial de ICMS interestaduais.     ",;
"frete com diferencial de ICMS interestaduais.     ",;
"(USO CONSUMO / ATIVO IMOBILIZADO).                ",;
"(USO CONSUMO / ATIVO IMOBILIZADO).                ",;
"(USO CONSUMO / ATIVO IMOBILIZADO).                ",;
".T.",;
".T.",;
".T.",;
"S","S"})

AADD(aSx6,{"","MV_USO271","C",;
"Indica campo do Produto onde sera utilizado       ",;
"Indica campo do Produto onde sera utilizado       ",;
"Indica campo do Produto onde sera utilizado       ",;
"controle do Credito ICMS ST anterior (art.        ",;
"controle do Credito ICMS ST anterior (art.        ",;
"controle do Credito ICMS ST anterior (art.        ",;
"271 RICMS/SP)                                     ",;
"271 RICMS/SP)                                     ",;
"271 RICMS/SP)                                     ",;
"SB5",;
"SB5",;
"SB5",;
"S","S"})

AADD(aSx6,{"","MV_CROUTSP","C",;
"Informae o(s) codigo(s) do NCM do(s) produto(s),  ",;
"Informae o(s) codigo(s) do NCM do(s) produto(s),  ",;
"Informae o(s) codigo(s) do NCM do(s) produto(s),  ",;
"que será calculado o Crédito Outorgado 		   ",;
"que será calculado o Crédito Outorgado 		   ",;
"que será calculado o Crédito Outorgado 	       ",;
"para estado de São Paulo.                         ",;
"para estado de São Paulo.                         ",;
"para estado de São Paulo.                         ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_CRPRERJ","L",;
"Indica se o Contribuinte utiliza Valor Contabil (F",;
"Indica se o Contribuinte utiliza Valor Contabil (F",;
"Indica se o Contribuinte utiliza Valor Contabil (F",;
") ou Base de Calculo do ICMS (T) para calcular    ",;
") ou Base de Calculo do ICMS (T) para calcular    ",;
") ou Base de Calculo do ICMS (T) para calcular    ",;
"valor de Credito Presumido                        ",;
"valor de Credito Presumido                        ",;
"valor de Credito Presumido                        ",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_CODBSC","C",;
"Informe o Campo da Tabela SF3 que contém     ",;
"Informe o Campo da Tabela SF3 que contém     ",;
"Informe o Campo da Tabela SF3 que contém     ",;
"o codigo de serviço(Codigo de Serviço/CNAE). ",;
"o codigo de serviço(Codigo de Serviço/CNAE). ",;
"o codigo de serviço(Codigo de Serviço/CNAE). ",;
"                                             ",;
"                                             ",;
"                                             ",;
"F3_CODISS",;
"F3_CODISS",;
"F3_CODISS",;
"S","S"})

AADD(aSx6,{"","MV_SPEDPLC","C",;
"Indica de onde considerar Plano de contas e Centro",;
"Indica de onde considerar Plano de contas e Centro",;
"Indica de onde considerar Plano de contas e Centro",;
"de Custos. 1 para item da nota ou 2 para produto. ",;
"de Custos. 1 para item da nota ou 2 para produto. ",;
"de Custos. 1 para item da nota ou 2 para produto. ",;
"",;
"",;
"",;
"1",;
"1",;
"1",;
"S","S"})

AADD(aSx6,{"","MV_F9ITEM","C",;
"Indica o campo da tabela SF9 (Manutenção Ciap)  ",;
"Indica o campo da tabela SF9 (Manutenção Ciap)  ",;
"Indica o campo da tabela SF9 (Manutenção Ciap)  ",;
"que devera gravar a inf. do item da NF de entrada ",;
"que devera gravar a inf. do item da NF de entrada ",;
"que devera gravar a inf. do item da NF de entrada ",;
"",;
"",;
"",;
"F9_ITEMNFE",;
"F9_ITEMNFE",;
"F9_ITEMNFE",;
"S","S"})

AADD(aSx6,{"","MV_F9CC","C",;
"Indicar o centro de custo ",;
"Indicar o centro de custo ",;
"Indicar o centro de custo ",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_F9PL","C",;
"Indicar o plano de contas ",;
"Indicar o plano de contas ",;
"Indicar o plano de contas ",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_F9PROD","C",;
"Indicar o codigo do produto ",;
"Indicar o codigo do produto ",;
"Indicar o codigo do produto ",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_F9FRT","C",;
"Indica o campo da tabela SF9 (Manutenção Ciap) ",;
"Indica o campo da tabela SF9 (Manutenção Ciap)",;
"Indica o campo da tabela SF9 (Manutenção Ciap)",;
"que deverá gravar o valor do ICMS sobre Frete ",;
"que deverá gravar o valor do ICMS sobre Frete ",;
"que deverá gravar o valor do ICMS sobre Frete ",;
"ou Conhecimento de Transporte na entrada do bem. ",;
"ou Conhecimento de Transporte na entrada do bem. ",;
"ou Conhecimento de Transporte na entrada do bem. ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_F9ICMST","C",;
"Indica o campo da tabela SF9 (Manutenção Ciap) ",;
"Indica o campo da tabela SF9 (Manutenção Ciap) ",;
"Indica o campo da tabela SF9 (Manutenção Ciap) ",;
"que deverá gravar o valor do ICMS da operacao ",;
"que deverá gravar o valor do ICMS da operacao ",;
"que deverá gravar o valor do ICMS da operacao ",;
"por Substituição Tributaria na entrada do bem. ",;
"por Substituição Tributaria na entrada do bem. ",;
"por Substituição Tributaria na entrada do bem. ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_F9DIF","C",;
"Indica o campo da tabela SF9 (Manutenção Ciap) ",;
"Indica o campo da tabela SF9 (Manutenção Ciap) ",;
"Indica o campo da tabela SF9 (Manutenção Ciap) ",;
"que deverá gravar o valor do ICMS Diferencial de ",;
"que deverá gravar o valor do ICMS Diferencial de ",;
"que deverá gravar o valor do ICMS Diferencial de ",;
"Aliquota na entrada do bem. ",;
"Aliquota na entrada do bem. ",;
"Aliquota na entrada do bem. ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_F9ESP","C",;
"Indicar a Especie da nota fiscal ",;
"Indicar a Especie da nota fiscal ",;
"Indicar a Especie da nota fiscal ",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_CAPPROD","L",;
"Indica se o contribuinte ira preencher a  ",;
"Indica se o contribuinte ira preencher a  ",;
"Indica se o contribuinte ira preencher a  ",;
"NCM apenas com o capítulo do código, ou ",;
"NCM apenas com o capítulo do código, ou ",;
"NCM apenas com o capítulo do código, ou ",;
"seja, apenas os dois primeiros dígitos.",;
"seja, apenas os dois primeiros dígitos.",;
"seja, apenas os dois primeiros dígitos.",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_ENVSINC","C",;
"Informe a forma de envio de RPS na rotina ",;
"Informe a forma de envio de RPS na rotina ",;
"Informe a forma de envio de RPS na rotina ",;
"de Nfse. N=Assincrona. S=Sincrona.",;
"de Nfse. N=Assincrona. S=Sincrona.",;
"de Nfse. N=Assincrona. S=Sincrona.",;
"",;
"",;
"",;
"N",;
"N",;
"N",;
"S","S"})

AADD(aSx6,{"","MV_MAXLOTE","C",;
"Informe o numero máximo de lotes que a ",;
"Informe o numero máximo de lotes que a ",;
"Informe o numero máximo de lotes que a ",;
"rotina de Nfse irá permitir que sejam ",;
"rotina de Nfse irá permitir que sejam ",;
"rotina de Nfse irá permitir que sejam ",;
"transmitidos em uma remessa.",;
"transmitidos em uma remessa.",;
"transmitidos em uma remessa.",;
"1",;
"1",;
"1",;
"S","S"})

AADD(aSx6,{"","MV_ITEMAGL","C",;
"Aglutinar ITENS do RPS na geracao do XML  ",;
"Aglutinar ITENS do RPS na geracao do XML  ",;
"Aglutinar ITENS do RPS na geracao do XML  ",;
"da Nfse ABRASF? S=SIM  N=Nao      ",;
"da Nfse ABRASF? S=SIM  N=Nao      ",;
"da Nfse ABRASF? S=SIM  N=Nao      ",;
"",;
"",;
"",;
"N",;
"N",;
"N",;
"S","S"})

AADD(aSx6,{"","MV_NFMISTA","C",;
"Espécie utilizada para a geração da Nota Fiscal    ",;
"Espécie utilizada para a geração da Nota Fiscal    ",;
"Espécie utilizada para a geração da Nota Fiscal    ",;
"mista DMS Corumbá(Produto + Serviço)               ",;
"mista DMS Corumbá(Produto + Serviço)               ",;
"mista DMS Corumbá(Produto + Serviço)               ",;
"                                                   ",;
"                                                   ",;
"                                                   ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_C140TIT","C",;
"Informar tipos de titulos que serão desconsiderados",;
"Informar tipos de titulos que serão desconsiderados",;
"Informar tipos de titulos que serão desconsiderados",;
"na geracao do registro C140 do SPED Fiscal      ",;
"na geracao do registro C140 do SPED Fiscal      ",;
"na geracao do registro C140 do SPED Fiscal      ",;
" ",;
" ",;
" ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_REGSPED","C",;
"Informar os registros que não devem ser gerados ",;
"Informar os registros que não devem ser gerados ",;
"Informar os registros que não devem ser gerados ",;
"no SPED Fiscal                                  ",;
"no SPED Fiscal                                  ",;
"no SPED Fiscal                                  ",;
" ",;
" ",;
" ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_DEISSRC","L",;
"Habilita o registro F, outras receitas",;
"Habilita o registro F, outras receitas",;
"Habilita o registro F, outras receitas",;
"será gerada.                                    ",;
"será gerada.                                    ",;
"será gerada.                                    ",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_NFDURL" ,"C",;
"Endereço de WebService da NFD.               ",;
"Endereço de WebService da NFD.               ",;
"Endereço de WebService da NFD.               ",;
"                                             ",;
"                                             ",;
"                                             ",;
"                                             ",;
"                                             ",;
"                                             ",;
"http://www.issnetonline.com.br/webservice/",;
"http://www.issnetonline.com.br/webservice/",;
"http://www.issnetonline.com.br/webservice/",;
"S","S"})

AADD(aSx6,{"","MV_CODMNFD","C",;
"Codigo de municipio utilizado para NFD.      ",;
"Codigo de municipio utilizado para NFD.      ",;
"Codigo de municipio utilizado para NFD.      ",;
"                                             ",;
"                                             ",;
"                                             ",;
"                                             ",;
"                                             ",;
"                                             ",;
"999",;
"999",;
"999",;
"S","S"})

AADD(aSx6,{"","MV_DIEFSIT","L",;
"Considera o campo B5_SITDIEF para o preenchimento ",;
"Considera o campo B5_SITDIEF para o preenchimento ",;
"Considera o campo B5_SITDIEF para o preenchimento ",;
"do campo codigo da situacao no registro INV do DI",;
"do campo codigo da situacao no registro INV do DI",;
"do campo codigo da situacao no registro INV do DI",;
"EFCE.                                             ",;
"EFCE.                                             ",;
"EFCE.                                             ",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_USASPED","L",;
"Indica uso do SPED - Fiscal",;
"Indica uso do SPED - Fiscal",;
"Indica uso do SPED - Fiscal",;
"","","","","","","T","T","T","S","S"})

AADD(aSx6,{"","MV_OPSEMF","C",;
"Identifica quais os CFOP's, de entrada e saida, ", "Identifica quais os CFOP's, de entrada e saida, ","Identifica quais os CFOP's, de entrada e saida, ",;
"indicam as operações sem frete.","indicam as operações sem frete.","indicam as operações sem frete.",;
"","","","","","","S","S"})

AADD(aSx6,{"","MV_ANFAVEA","C",;
"Grupos de produtos separados por '/' que ", "Grupos de produtos separados por '/' que ","Grupos de produtos separados por '/' que ",;
"identifica Complementos ANFAVEA","identifica Complementos ANFAVEA","identifica Complementos ANFAVEA",;
"","","","","","","S","S"})

AADD(aSx6,{"","MV_ANFPROD","L",;
"Indica se a tag 'item' do xml terá a inf. ", "Indica se a tag 'item' do xml terá a inf. ","Indica se a tag 'item' do xml terá a inf. ",;
"da tab. SB1(Cód. Produto), se definido como ","da tab. SB1(Cód. Produto), se definido como ","da tab. SB1(Cód. Produto), se definido como ",;
".T., ou da tab. CDS (Cód. Item Cliente) ",".T., ou da tab. CDS (Cód. Item Cliente) ",".T., ou da tab. CDS (Cód. Item Cliente) ",;
".T.",".T.",".T.","S","S"})

AADD(aSx6,{"","MV_TIPOB","C",;
"Informar os Estados que deverão realizar",;
"Informar os Estados que deverão realizar",;
"Informar os Estados que deverão realizar",;
"o calculo do ICMS ST, quando for utilizado o tipo",;
"o calculo do ICMS ST, quando for utilizado o tipo",;
"o calculo do ICMS ST, quando for utilizado o tipo",;
"B do TES",;
"B do TES",;
"B do TES",;
"RS/SP/",;
"RS/SP/",;
"RS/SP/",;
"S","S"})

AADD(aSx6,{"","MV_ARASE","C",;
"Configuração da série a ser apresentada pelos     ",;
"Configuração da série a ser apresentada pelos     ",;
"Configuração da série a ser apresentada pelos     ",;
"documentos na DMS no arquivo de Notas Emitidas e  ",;
"documentos na DMS no arquivo de Notas Emitidas e  ",;
"documentos na DMS no arquivo de Notas Emitidas e  ",;
"Notas Recebidas                                   ",;
"Notas Recebidas                                   ",;
"Notas Recebidas                                   ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_ARAMOD","C",;
"Configuração do Modelo a ser apresentada pelos  ",;
"Configuração do Modelo a ser apresentada pelos  ",;
"Configuração do Modelo a ser apresentada pelos  ",;
"documentos na DMS.                              ",;
"documentos na DMS.                              ",;
"documentos na DMS.                              ",;
"                                                ",;
"                                                ",;
"                                                ",;
" ",;
" ",;
" ",;
"S","S"})

AADD(aSx6,{"","MV_RELSSL","L",;
"Define se o envio e recebimento de e-mails na   ",;
"Define se o envio e recebimento de e-mails na   ",;
"Define se o envio e recebimento de e-mails na   ",;
"rotina SPED utilizará conexão segura (SSL).     ",;
"rotina SPED utilizará conexão segura (SSL).     ",;
"rotina SPED utilizará conexão segura (SSL).     ",;
"                                                ",;
"                                                ",;
"                                                ",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_IPOSE","C",;
"Configuração da série a ser apresentada pelos     ",;
"Configuração da série a ser apresentada pelos     ",;
"Configuração da série a ser apresentada pelos     ",;
"documentos na DMS de IPOJUCA                      ",;
"documentos na DMS de IPOJUCA                      ",;
"documentos na DMS de IPOJUCA                      ",;
"                                                  ",;
"                                                  ",;
"                                                  ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_GIMUN2","C",;
"Informar campo da tabela cadastro de fornecedor",;
"Informar campo da tabela cadastro de fornecedor",;
"Informar campo da tabela cadastro de fornecedor",;
"(SA2) com codigo do municipio conforme layout ",;
"(SA2) com codigo do municipio conforme layout ",;
"(SA2) com codigo do municipio conforme layout ",;
"GIMPB.",;
"GIMPB.",;
"GIMPB.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_IMPANF","L",;
"Informar se deseja imprimir o complemento Anfavea ",;
"Informar se deseja imprimir o complemento         ",;
"Informar se deseja imprimir o complemento         ",;
"no DANFE caso exista informacoes .                 ",;
"no DANFE caso exista informacoes.                 ",;
"no DANFE caso exista informacoes.                 ",;
".T.= Sim e .F.= Não.",;
".T.= Sim e .F.= Não.",;
".T.= Sim e .F.= Não.",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_LOCTOSB","C",;
"Informar se o local da prestação de servicos ",;
"Informar se o local da prestação de servicos ",;
"Informar se o local da prestação de servicos ",;
"é para Consumidor Final.Parâmetro usado no arquivo ",;
"é para Consumidor Final.Parâmetro usado no arquivo ",;
"é para Consumidor Final.Parâmetro usado no arquivo ",;
"EISSSBNR para Notas Fiscais de Entrada.",;
"EISSSBNR para Notas Fiscais de Entrada.",;
"EISSSBNR para Notas Fiscais de Entrada.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_RECA1A2","L",;
"Indica se o codigo do participante utilizara o    ",;
"Indica se o codigo do participante utilizara o    ",;
"Indica se o codigo do participante utilizara o    ",;
" RECNO() das tabelas SA1 e SA2 na Norma08655.     ",;
" RECNO() das tabelas SA1 e SA2 na Norma08655.     ",;
" RECNO() das tabelas SA1 e SA2 na Norma08655.     ",;
"                                                  ",;
"                                                  ",;
"                                                  ",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_NFEMSA1","C",;
"Parametro que determina o tratamento do campo A1_MENSAGE",;
"Parametro que determina o tratamento do campo A1_MENSAGE",;
"Parametro que determina o tratamento do campo A1_MENSAGE",;
"para NF-e. C=Inf. Adicionais cliente," ,;
"para NF-e. C=Inf. Adicionais cliente," ,;
"para NF-e. C=Inf. Adicionais cliente," ,;
" F=Inf. Adicicionais Fisco e BRANCO nao considera.  ",;
" F=Inf. Adicicionais Fisco e BRANCO nao considera.  ",;
" F=Inf. Adicicionais Fisco e BRANCO nao considera.  ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_NFEMSF4","C",;
"Parametro que determina o tratamento do campo F4_FORMULA",;
"Parametro que determina o tratamento do campo F4_FORMULA",;
"Parametro que determina o tratamento do campo F4_FORMULA",;
"para NF-e. C=Inf. Adicionais cliente," ,;
"para NF-e. C=Inf. Adicionais cliente," ,;
"para NF-e. C=Inf. Adicionais cliente," ,;
" F=Inf. Adicicionais Fisco e BRANCO nao considera.  ",;
" F=Inf. Adicicionais Fisco e BRANCO nao considera.  ",;
" F=Inf. Adicicionais Fisco e BRANCO nao considera.  ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_REGSOC","C",;
"Array utilizado para preenchimento do registro", "Array utilizado para preenchimento do registro ", "Array utilizado para preenchimento do registro",;
"60 da DIPJ. Consultar boletim tecnico da DIPJ","60 da DIPJ. Consultar boletim tecnico da DIPJ","60 da DIPJ. Consultar boletim tecnico da DIPJ",;
"para preenchimento.","para preenchimento.","para preenchimento.",;
"{}","{}","{}","S","S"})

AADD(aSx6,{"","MV_INDUPF","C",;
"Informe o campo que deve ser utilizado", "Informe o campo que deve ser utilizado", "Informe o campo que deve ser utilizado",;
"da tabela SM2 para informar o indexador","da tabela SM2 para informar o indexador","da tabela SM2 para informar o indexador",;
"UPF/MT. Ex: M2_MOEDA5","UPF/MT. Ex: M2_MOEDA5","UPF/MT. Ex: M2_MOEDA5",;
"","","","S","S"})

AADD(aSx6,{"","MV_CSLDIPJ","C",;
"Define o código da retenção do CSLL para que o",;
"Define o código da retenção do CSLL para que o",;
"Define o código da retenção do CSLL para que o",;
"sistema gere o registro R57 da DIPJ.",;
"sistema gere o registro R57 da DIPJ.",;
"sistema gere o registro R57 da DIPJ.",;
"                                    ",;
"                                    ",;
"                                    ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_IRDIPJ","C",;
"Define o código da retenção do IRPJ para que o",;
"Define o código da retenção do IRPJ para que o",;
"Define o código da retenção do IRPJ para que o",;
"sistema gere o registro R57 da DIPJ.",;
"sistema gere o registro R57 da DIPJ.",;
"sistema gere o registro R57 da DIPJ.",;
"                                    ",;
"                                    ",;
"                                    ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_CSLLEP","C",;
"Define o código da retenção do CSLL para que o",;
"Define o código da retenção do CSLL para que o",;
"Define o código da retenção do CSLL para que o",;
"sistema gere o registro R57 da DIPJ.",;
"sistema gere o registro R57 da DIPJ.",;
"sistema gere o registro R57 da DIPJ.",;
" Somente para empresa pública.      ",;
" Somente para empresa pública.      ",;
" Somente para empresa pública.      ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_IREP","C",;
"Define o código da retenção do IRPJ para que o",;
"Define o código da retenção do IRPJ para que o",;
"Define o código da retenção do IRPJ para que o",;
"sistema gere o registro R57 da DIPJ. Usado",;
"sistema gere o registro R57 da DIPJ.",;
"sistema gere o registro R57 da DIPJ.",;
" Somente para empresa pública.      ",;
" Somente para empresa pública.      ",;
" Somente para empresa pública.      ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_CFDEMST","C",;
"Indica as CFOPs que devem ser desconsideradas", "Indica as CFOPs que devem ser desconsideradas", "Indica as CFOPs que devem ser desconsideradas",;
"no demonstrativo de ICMS ST - MG","no demonstrativo de ICMS ST - MG","no demonstrativo de ICMS ST - MG",;
"","","","","","","S","S"})

AADD(aSx6,{"","MV_TESATMB","C",;
"Informar o TES utilizado para venda de Ativo        ",;
"Informar o TES utilizado para venda de Ativo        ",;
"Informar o TES utilizado para venda de Ativo        ",;
"Imobilizado que deve ser desconsiderado do valor    ",;
"Imobilizado que deve ser desconsiderado do valor    ",;
"Imobilizado que deve ser desconsiderado do valor    ",;
"da receita bruta da apuracao do Simples Nacional.   ",;
"da receita bruta da apuracao do Simples Nacional.   ",;
"da receita bruta da apuracao do Simples Nacional.   ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_QART65","N",;
"Quantidade maxima para dispensa dos produtos ", "Quantidade maxima para dispensa dos produtos ", "Quantidade maxima para dispensa dos produtos ",;
"destacados no artigo 65 do RICMS PR","destacados no artigo 65 do RICMS PR","destacados no artigo 65 do RICMS PR",;
"","","","600","600","600","S","S"})

AADD(aSx6,{"","MV_UNAT65","C",;
"Unidade de medida utilizada para calculo ", "Unidade de medida utilizada para calculo ", "Unidade de medida utilizada para calculo ",;
"do artigo 65 do RICMS PR","do artigo 65 do RICMS PR","do artigo 65 do RICMS PR",;
"","","","KG","KG","KG","S","S"})

AADD(aSx6,{"","MV_COMBPET","L",;
"Define se a empresa emitente da nota fiscal é do ",;
"Define se a empresa emitente da nota fiscal é do ",;
"Define se a empresa emitente da nota fiscal é do ",;
"ramo de atividade de combustiveis e derivados de ",;
"ramo de atividade de combustiveis e derivados de ",;
"ramo de atividade de combustiveis e derivados de ",;
"petróleo",;
"petróleo",;
"petróleo",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_CTRAUTO","L",;
"Define se para NF de compl. frete sera considerado", "Define se para NF de compl. frete sera considerado", "Define se para NF de compl. frete sera considerado",;
"as inf de calculo e reducao de base do IRRF e INSS","as inf de calculo e reducao de base do IRRF e INSS","as inf de calculo e reducao de base do IRRF e INSS",;
"da natureza ou do produto. T= Natureza F=Produto. ","da natureza ou do produto. T= Natureza F=Produto.","da natureza ou do produto. T= Natureza F=Produto.",".F.",".F.",".F.","S","S"})

AADD(aSx6,{"","MV_RECVEN","C",;
"Define quais naturezas serão processadas na",;
"Define quais naturezas serão processadas na",;
"Define quais naturezas serão processadas na",;
"linha 01 'Receita de Vendas e Bens e Servi-",;
"linha 01 'Receita de Vendas e Bens e Servi-",;
"linha 01 'Receita de Vendas e Bens e Servi-",;
"ços' Fichas  07A/17, 08A/18A, 07B/17B.     ",;
"ços' Fichas  07A/17, 08A/18A, 07B/17B.     ",;
"ços' Fichas  07A/17, 08A/18A, 07B/17B.     ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_ICSTDEV","L",;
"Indica se sera gravado no xml o valor e a base", "Indica se sera gravado no xml o valor e a base", "Indica se sera gravado no xml o valor e a base",;
"de calculo do ICMS ST para notas fiscais de ","de calculo do ICMS ST para notas fiscais de ","de calculo do ICMS ST para notas fiscais de ",;
"devolucao. T = Leva F = Nao Leva.","devolucao. T = Leva F = Nao Leva.","devolucao. T = Leva F = Nao Leva.",;
".T.",".T.",".T.","S","S"})

AADD(aSx6,{"","MV_RATPIS","L",;
"Indica se deve ratear o PIS retenção nas parcelas ",;
"Indica se deve ratear o PIS retenção nas parcelas ",;
"Indica se deve ratear o PIS retenção nas parcelas ",;
"do titulo da NFE =.T.(DEFAULT) ou  colocar o valor",;
"do titulo da NFE =.T.(DEFAULT) ou  colocar o valor",;
"do titulo da NFE =.T.(DEFAULT) ou  colocar o valor",;
" integral apenas na primeira parcela = .F.        ",;
" integral apenas na primeira parcela = .F.        ",;
" integral apenas na primeira parcela = .F.        ",;
".T.",;
".T.",;
".T.",;
"S","S"})

AADD(aSx6,{"","MV_RATCOF","L",;
"Indica se deve ratear COFINS retenção nas parcelas",;
"Indica se deve ratear COFINS retenção nas parcelas",;
"Indica se deve ratear COFINS retenção nas parcelas",;
"do titulo da NFE =.T.(DEFAULT) ou  colocar o valor",;
"do titulo da NFE =.T.(DEFAULT) ou  colocar o valor",;
"do titulo da NFE =.T.(DEFAULT) ou  colocar o valor",;
" integral apenas na primeira parcela = .F.        ",;
" integral apenas na primeira parcela = .F.        ",;
" integral apenas na primeira parcela = .F.        ",;
".T.",;
".T.",;
".T.",;
"S","S"})

AADD(aSx6,{"","MV_RATCSLL","L",;
"Indica se deve ratear CSLL  retenção nas parcelas ",;
"Indica se deve ratear CSLL  retenção nas parcelas ",;
"Indica se deve ratear o PIS retenção nas parcelas ",;
"do titulo da NFE =.T.(DEFAULT) ou  colocar o valor",;
"do titulo da NFE =.T.(DEFAULT) ou  colocar o valor",;
"do titulo da NFE =.T.(DEFAULT) ou  colocar o valor",;
" integral apenas na primeira parcela = .F.        ",;
" integral apenas na primeira parcela = .F.        ",;
" integral apenas na primeira parcela = .F.        ",;
".T.",;
".T.",;
".T.",;
"S","S"})

AADD(aSx6,{"","MV_B1FARM","C",;
"Campo na SB1 que indica se o produto e farmaceutic",;
"Campo na SB1 que indica se o produto e farmaceutic",;
"Campo na SB1 que indica se o produto e farmaceutic",;
"o e devera ser considerado no registro 8827 e 8828",;
"o e devera ser considerado no registro 8827 e 8828",;
"o e devera ser considerado no registro 8827 e 8828",;
"da GIMPB.",;
"da GIMPB.",;
"da GIMPB.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_A1HOSP","C",;
"Campo da SA1 que indica se o cliente e um Hospital",;
"Campo da SA1 que indica se o cliente e um Hospital",;
"Campo da SA1 que indica se o cliente e um Hospital",;
" ou estabelecimento congenere, para que seja consi",;
" ou estabelecimento congenere, para que seja consi",;
" ou estabelecimento congenere, para que seja consi",;
"derado nos registros 8827 e 8828 da GIMPB.",;
"derado nos registros 8827 e 8828 da GIMPB.",;
"derado nos registros 8827 e 8828 da GIMPB.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_CAT8309","L",;
"Utiliza portaria CAT83",;
"Utiliza portaria CAT83",;
"Utiliza portaria CAT83",;
"",;
"",;
"",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})                                                                          

AADD(aSx6,{"","MV_GRVSELO","L",;
"Indica se o sistema devera gravar duas ou",;
"Indica se o sistema devera gravar duas ou",;
"Indica se o sistema devera gravar duas ou",;
"mais guias de selo com o mesmo numero",;
"mais guias de selo com o mesmo numero",;
"mais guias de selo com o mesmo numero",;
"e mesma classe",;
"e mesma classe",;
"e mesma classe",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_CRDM001","C",;
"Amarração entre NCM x Tipo de Cliente x Crédito ",;
"Amarração entre NCM x Tipo de Cliente x Crédito ",;
"Amarração entre NCM x Tipo de Cliente x Crédito ",;
" utilizada para o cálculo do 				     ",;
" utilizada para o cálculo do 				     ",;
" utilizada para o cálculo do 				     ",;
" Crédito de Estímulo de Manaus			 	     ",;
" Crédito de Estímulo de Manaus			 	     ",;
" Crédito de Estímulo de Manaus			 	     ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_AGFETHA","L",;
"Aglutina titulos FETHAB, FACS e FABOV             ",;
"Aglutina titulos FETHAB, FACS e FABOV             ",;
"Aglutina titulos FETHAB, FACS e FABOV             ",;
" Informar .T. ou .F.				               ",;
" Informar .T. ou .F.				               ",;
" Informar .T. ou .F.				               ",;
"												   ",;
"												   ",;
"												   ",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_SEF54","C",;
"Indica quais as CFOPs não devem participar do   ",;
"Indica quais as CFOPs não devem participar do   ",;
"Indica quais as CFOPs não devem participar do   ",;
" registro 54 da SEF de Pernambuco 				 ",;
" registro 54 da SEF de Pernambuco 				 ",;
" registro 54 da SEF de Pernambuco 				 ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_P9ABER","C",;
"Arquivo de Termo de Abertura do Livro de Registro ",;
"Arquivo de Termo de Abertura do Livro de Registro ",;
"Arquivo de Termo de Abertura do Livro de Registro ",;
"de Apuracao de ICMS com a informação da Serie",;
"de Apuracao de ICMS com a informação da Serie",;
"de Apuracao de ICMS com a informação da Serie",;
"","","","","","","S","S"})

AADD(aSx6,{"","MV_P2ABER","C",;
"Arquivo de Termo de Abertura do Livro de Registro ",;
"Arquivo de Termo de Abertura do Livro de Registro ",;
"Arquivo de Termo de Abertura do Livro de Registro ",;
"de Saídas com a informação da Serie",;
"de Saídas de ICMS com a informação da Serie",;
"de Saídas de ICMS com a informação da Serie",;
"","","","","","","S","S"})

AADD(aSx6,{"","MV_P1ABER","C",;
"Arquivo de Termo de Abertura do Livro de Registro ",;
"Arquivo de Termo de Abertura do Livro de Registro ",;
"Arquivo de Termo de Abertura do Livro de Registro ",;
"de Entradas de ICMS com a informação da Serie",;
"de Entradas de ICMS com a informação da Serie",;
"de Entradas de ICMS com a informação da Serie",;
"","","","","","","S","S"})

AADD(aSx6,{"","MV_INITES","L",;
".T. = Inicializa os campos referentes ao c´lculo" ,;
".T. = Inicializa os campos referentes ao c´lculo" ,;
".T. = Inicializa os campos referentes ao c´lculo" ,;
"/Livro Fiscal de ICMS e IPI (da TES) como 'N'   "  ,;
"/Livro Fiscal de ICMS e IPI (da TES) como 'N'   "  ,;
"/Livro Fiscal de ICMS e IPI (da TES) como 'N'   "  ,;
" (Não).                                         "  ,;
" (Não).                                         "  ,;
" (Não).                                         "  ,;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_ALIQR50","L",;
".T. = Indica se o sistema irá gerar a aliquota ",;
".T. = Indica se o sistema irá gerar a aliquota ",;
".T. = Indica se o sistema irá gerar a aliquota ",;
"de ICMS no registro 50, mesmo para ",;
"de ICMS no registro 50, mesmo para ",;
"de ICMS no registro 50, mesmo para ",;
"operações isentas." ,;
"operações isentas." ,;
"operações isentas." ,;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_TPCVDNF","C",;
"Campo na tabela SB1 que contém o tipo de       ",;
"Campo na tabela SB1 que contém o tipo de       ",;
"Campo na tabela SB1 que contém o tipo de       ",;
"cálculo a ser realizado para obter o resultado ",;
"cálculo a ser realizado para obter o resultado ",;
"cálculo a ser realizado para obter o resultado ",;
"da conversão da Unidade Estatística para DNF" ,;
"da conversão da Unidade Estatística para DNF" ,;
"da conversão da Unidade Estatística para DNF" ,;
"","","","S","S"})

AADD(aSx6,{"","MV_F9SKPNF","L",;
"Tratamento para o bloco G do SPED Fiscal onde os  ",;
"Tratamento para o bloco G do SPED Fiscal onde os  ",;
"Tratamento para o bloco G do SPED Fiscal onde os  ",;
"campos considerados da tabela SF9. F9_VALICMS	   ",;
"campos considerados da tabela SF9. F9_VALICMS     ",;
"campos considerados da tabela SF9. F9_VALICMS     ",;
"MV_F9CC,MV_F9PL,MV_F9FRT,MV_F9ICMST e MV_F9DIF.   ",;
"MV_F9CC,MV_F9PL,MV_F9FRT,MV_F9ICMST e MV_F9DIF.   ",;
"MV_F9CC,MV_F9PL,MV_F9FRT,MV_F9ICMST e MV_F9DIF.   ",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_CIAPDAC","C",;
"Indica se o frete compoe a base de calculo do ICMS",;
"Indica se o frete compoe a base de calculo do ICMS",;
"Indica se o frete compoe a base de calculo do ICMS",;
"O conteudo deste parametro será utilizado quando  ",;
"O conteudo deste parametro será utilizado quando  ",;
"O conteudo deste parametro será utilizado quando  ",;
"nao existir o documento atrelado ao SF9(S/N)      " ,;
"nao existir o documento atrelado ao SF9(S/N)      " ,;
"nao existir o documento atrelado ao SF9(S/N)      " ,;
"S","S","S","S","S"})

AADD(aSx6,{"","MV_SPEDQTD","N",;
"Parametro utilizado para definir o tratamento da  ",;
"Parametro utilizado para definir o tratamento da  ",;
"Parametro utilizado para definir o tratamento da  ",;
"quantidade quando a mesma for ZERO                ",;
"quantidade quando a mesma for ZERO                ",;
"quantidade quando a mesma for ZERO                ",;
"" ,;
"" ,;
"" ,;
"1","1","1","S","S"})

AADD(aSx6,{"","MV_SFRBCD2","L",;
"Indica se deve calcular a redução de base de calcu",;
"Indica se deve calcular a redução de base de calcu",;
"Indica se deve calcular a redução de base de calcu",;
"lo do ICMS conforme % da tabela CD2. Processamento",;
"lo do ICMS conforme % da tabela CD2. Processamento",;
"lo do ICMS conforme % da tabela CD2. Processamento",;
"do SPED Fiscal.                                   " ,;
"do SPED Fiscal.                                   " ,;
"do SPED Fiscal.                                   " ,;
"T","T","T","S","S"})

AADD(aSx6,{"","MV_F9CHVNF","C",;
"Campo da tabela SF9 que identifica a chave de aces",;
"Campo da tabela SF9 que identifica a chave de aces",;
"Campo da tabela SF9 que identifica a chave de aces",;
"so da NF-e                                        ",;
"so da NF-e                                        ",;
"so da NF-e                                        ",;
"" ,;
"" ,;
"" ,;
"","","","S","S"})

AADD(aSx6,{"","MV_CIAPVST","C",;
"CFOP que tenham a escrituracao usada na coluna    ",;
"CFOP que tenham a escrituracao usada na coluna    ",;
"CFOP que tenham a escrituracao usada na coluna    ",;
"outras para o Icms ST (Recolhimento antecipado)   ",;
"outras para o Icms ST (Recolhimento antecipado)   ",;
"outras para o Icms ST (Recolhimento antecipado)   ",;
"" ,;
"" ,;
"" ,;
"","","","S","S"})

AADD(aSx6,{"","MV_F9CTBCC","C",;
"Parametro utilizado para indicar ao processamento ",;
"Parametro utilizado para indicar ao processamento ",;
"Parametro utilizado para indicar ao processamento ",;
"do SPED FISCAL qual o origem da Conta Contabil e o",;
"do SPED FISCAL qual o origem da Conta Contabil e o",;
"do SPED FISCAL qual o origem da Conta Contabil e o",;
" Centro de custo caso nao exita a NF, 1=Prod, 2=F9" ,;
" Centro de custo caso nao exita a NF, 1=Prod, 2=F9" ,;
" Centro de custo caso nao exita a NF, 1=Prod, 2=F9" ,;
"2","2","2","S","S"})

AADD(aSx6,{"","MV_F9FUNC","C",;
"Indica para o SPED FISCAL qual o campo da tabela  ",;
"Indica para o SPED FISCAL qual o campo da tabela  ",;
"Indica para o SPED FISCAL qual o campo da tabela  ",;
"SF9 que contera a funcao do bem na atividade do   ",;
"SF9 que conterá a descricao da utilizacao do bem  ",;
"SF9 que conterá a descricao da utilizacao do bem  ",;
"estabelecimento, PADRAO=F9_FUNCIT                 " ,;
"estabelecimento, PADRAO=F9_FUNCIT                 " ,;
"estabelecimento, PADRAO=F9_FUNCIT                 " ,;
"F9_FUNCIT","F9_FUNCIT","F9_FUNCIT","S","S"})

AADD(aSx6,{"","MV_F9VLLEG","C",;
"Campo da tabela SF9 que indica o valor CIAP já    ",;
"Campo da tabela SF9 que indica o valor CIAP já    ",;
"Campo da tabela SF9 que indica o valor CIAP já    ",;
"apropriado no sistema legado. O valor que completa",;
"apropriado no sistema legado. O valor que completa",;
"apropriado no sistema legado. O valor que completa",;
"o lancado no F9_VALICMS quando utiliza o QTDPARC  " ,;
"o lancado no F9_VALICMS quando utiliza o QTDPARC  " ,;
"o lancado no F9_VALICMS quando utiliza o QTDPARC  " ,;
"","","","S","S"})

AADD(aSx6,{"","MV_F9GENCC","C",;
"centro de custo generico para quando o fluxo padra",;
"centro de custo generico para quando o fluxo padra",;
"centro de custo generico para quando o fluxo padra",;
"o do sistema não encontrar no cadastro.           ",;
"o do sistema não encontrar no cadastro.           ",;
"o do sistema não encontrar no cadastro.           ",;
"" ,;
"" ,;
"" ,;
"","","","S","S"})

AADD(aSx6,{"","MV_F9GENCT","C",;
"conta contabil  generico para quando o fluxo padra",;
"conta contabil  generico para quando o fluxo padra",;
"conta contabil  generico para quando o fluxo padra",;
"o do sistema não encontrar no cadastro.           ",;
"o do sistema não encontrar no cadastro.           ",;
"o do sistema não encontrar no cadastro.           ",;
"" ,;
"" ,;
"" ,;
"","","","S","S"})

AADD(aSx6,{"","MV_DTINCB1","C",;
"Determina para o SPED Fiscal qual o campo da      ",;
"Determina para o SPED Fiscal qual o campo da      ",;
"Determina para o SPED Fiscal qual o campo da      ",;
"tabela SB1 que contém a data de cadastro(inclusão)",;
"tabela SB1 que contém a data de cadastro(inclusão)",;
"tabela SB1 que contém a data de cadastro(inclusão)",;
"do produto no sistema                             " ,;
"do produto no sistema                             " ,;
"do produto no sistema                             " ,;
"B1_DATREF","B1_DATREF","B1_DATREF","S","S"})

AADD(aSx6,{"","MV_LEGM953","L",;
"Determina se a GNRE na Apuracao de ICMS/ST para o ",;
"Determina se a GNRE na Apuracao de ICMS/ST para o ",;
"Determina se a GNRE na Apuracao de ICMS/ST para o ",;
"mesmo estado do MV_ESTADO seja gerada independente",;
"mesmo estado do MV_ESTADO seja gerada independente",;
"mesmo estado do MV_ESTADO seja gerada independente",;
"do MV_SUBTRIB. .F. = NAO GERA, .T. = GERA         " ,;
"do MV_SUBTRIB. .F. = NAO GERA, .T. = GERA         " ,;
"do MV_SUBTRIB. .F. = NAO GERA, .T. = GERA         " ,;
"F","F","F","S","S"})

AADD(aSx6,{"","MV_F9CDATF","L",;
"Parametro para indicar ao processamento do bloco G",;
"Parametro para indicar ao processamento do bloco G",;
"Parametro para indicar ao processamento do bloco G",;
"do SPED Fiscal, se o código do bem deverá vir da  ",;
"do SPED Fiscal, se o código do bem deverá vir da  ",;
"do SPED Fiscal, se o código do bem deverá vir da  ",;
"tabela SF9 (PADRAO) ou da SN1 caso exista.        " ,;
"tabela SF9 (PADRAO) ou da SN1 caso exista.        " ,;
"tabela SF9 (PADRAO) ou da SN1 caso exista.        " ,;
"F","F","F","S","S"})

AADD(aSx6,{"","MV_APURTIT","C",;
"Tipos de Tìtulos a serem acresentados na apuracao ",;
"Tipos de Tìtulos a serem acresentados na apuracao ",;
"Tipos de Tìtulos a serem acresentados na apuracao ",;
"do Pis e COFINS.",;
"do Pis e COFINS.",;
"do Pis e COFINS.",;
"" ,;
"" ,;
"" ,;
"","","","S","S"})

AADD(aSx6,{"","MV_AGLH010","L",;
"Indica se o SPEDFISCAL deve aglutinar a ",;
"Indica se o SPEDFISCAL deve aglutinar a ",;
"Indica se o SPEDFISCAL deve aglutinar a ",;
"quantidade e saldo dos produtos em ",;
"quantidade e saldo dos produtos em   ",;
"quantidade e saldo dos produtos em   ",;
"estoque de terceiros no reg H010" ,;
"estoque de terceiros no reg H010" ,;
"estoque de terceiros no reg H010" ,;
"F","F","F","S","S"})

AADD(aSx6,{"","MV_EMIENT","L",;
"INDICA SE O FILTRO DO RELATORIO SERA",;
"INDICA SE O FILTRO DO RELATORIO SERA",;
"INDICA SE O FILTRO DO RELATORIO SERA",;
" POR DATA DE ENTRADA OU DE EMISSAO ",;
" POR DATA DE ENTRADA OU DE EMISSAO ",;
" POR DATA DE ENTRADA OU DE EMISSAO ",;
".T. = ENTRADA",;
".T. = ENTRADA",;
".T. = ENTRADA",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_EECSPED","L",;
"Define se os registros de exportacao do SPEDFISCAL ",;
"Define se os registros de exportacao do SPEDFISCAL ",;
"Define se os registros de exportacao do SPEDFISCAL ",;
"serao gerados com dados da integracao SIGAEEC(.T.) ",;
"serao gerados com dados da integracao SIGAEEC(.T.) ",;
"serao gerados com dados da integracao SIGAEEC(.T.) ",;
"ou da tabela CDL (.F.) ",;
"ou da tabela CDL (.F.) ",;
"ou da tabela CDL (.F.) ",;
"T","T","T","S","S"})

AADD(aSx6,{"  ","MV_ISSAJU","C",;
"Informar os códigos de Municípios que serão ",;
"Informar os códigos de Municípios que serão ",;
"Informar os códigos de Municípios que serão ",;
"utilizados no quadro dos Ajustes decorrente ",;
"utilizados no quadro dos Ajustes decorrente ",;
"utilizados no quadro dos Ajustes decorrente ",;
"ao ISQN retido na Fonte. ",;
"ao ISQN retido na Fonte. ",;
"ao ISQN retido na Fonte. ",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_UFPST21","C",;
"Indique as UF's destinatárias para as operações   ",;
"Indique as UF's destinatárias para as operações   ",;
"Indique as UF's destinatárias para as operações   ",;
"enquadradas na Confaz 21/2011                     ",;
"enquadradas na Confaz 21/2011                     ",;
"enquadradas na Confaz 21/2011                     ",;
"",;
"",;
"",;
"AC/AL/AP/BA/CE/DF/ES/GO/MA/MT/PA/PB/PE/PI/SE/RN/RO/RR",;
"AC/AL/AP/BA/CE/DF/ES/GO/MA/MT/PA/PB/PE/PI/SE/RN/RO/RR",;
"AC/AL/AP/BA/CE/DF/ES/GO/MA/MT/PA/PB/PE/PI/SE/RN/RO/RR",;
"S","S"})

AADD(aSx6,{"  ","MV_ALISSB1","C",;
"Campo da tabela SB1 que será usado para indicar   ",;
"Campo da tabela SB1 que será usado para indicar   ",;
"Campo da tabela SB1 que será usado para indicar   ",;
"a alíquota usada na retenção de ISS parcial.      ",;
"a alíquota usada na retenção de ISS parcial.      ",;
"a alíquota usada na retenção de ISS parcial.      ",;
"",;
"",;
"",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_DE996NC","L",;
"Habilita o tratamento para deduções PIS/COF no    ",;
"Habilita o tratamento para deduções PIS/COF no    ",;
"Habilita o tratamento para deduções PIS/COF no    ",;
"regime Não-Cumulativo para títulos que não possuem",;
"regime Não-Cumulativo para títulos que não possuem",;
"regime Não-Cumulativo para títulos que não possuem",;
"notas fiscais.",;
"notas fiscais.",;
"notas fiscais.",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_RSATIVO","L",;
"Habilita o Rastro do Ativo para o calculo do IPI, ",;
"Habilita o Rastro do Ativo para o calculo do IPI, ",;
"Habilita o Rastro do Ativo para o calculo do IPI, ",;
"na primeira saída.","",;
"na primeira saída.","",;
"na primeira saída.","",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_RCSTIPI","C",;
"CST utilizada quando for zerada automaticamente a ",;
"CST utilizada quando for zerada automaticamente a ",;
"CST utilizada quando for zerada automaticamente a ",;
"Base do IPI, por Rastro do ATIVO.","",;
"Base do IPI, por Rastro do ATIVO.","",;
"Base do IPI, por Rastro do ATIVO.","",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_APRCOMP","L",;
"Informe .T. para componente cujo o credito seja   ",;
"Informe .T. para componente cujo o credito seja   ",;
"Informe .T. para componente cujo o credito seja   ",;
"apropriado a partir do periodo que ocorrer a sua  ",;
"apropriado a partir do periodo que ocorrer a sua  ",;
"apropriado a partir do periodo que ocorrer a sua  ",;
"entrada ou consumo no estabelecimento.            ",;
"entrada ou consumo no estabelecimento.            ",;
"entrada ou consumo no estabelecimento.            ",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_STNIEUF","C",;
"Unidades Federativas onde nao e necessario ter IE ",;
"Unidades Federativas onde nao e necessario ter IE ",;
"Unidades Federativas onde nao e necessario ter IE ",;
"para recolhimento do ICMS ST. Preencher com as UF ",;
"para recolhimento do ICMS ST. Preencher com as UF ",;
"para recolhimento do ICMS ST. Preencher com as UF ",;
"Exemplo: MGPR (De MG para PR). Separar por / " ,;
"Exemplo: MGPR (De MG para PR). Separar por / " ,;
"Exemplo: MGPR (De MG para PR). Separar por / " ,;
"","","","S","S"})

AADD(aSx6,{"  ","MV_ESTE113","C",;
"Estados para o Registro E113.                     ",;
"Estados para o Registro E113.                     ",;
"Estados para o Registro E113.                     ",;
"","","","","",	"","","","","S","S"})

AADD(aSX6,{" ","MV_GER0220","L",;
"Indica se deve gerar o registro 0220.",;
"Indica se deve gerar o registro 0220.",;
"Indica se deve gerar o registro 0220.",;
"","","","","","","T","T","T","S","S"})

AADD(aSx6,{"  ","MV_ESTE240","C",;
"Estados para o Registro E240.                     ",;
"Estados para o Registro E240.                     ",;
"Estados para o Registro E240.                     ",;
"","","","","",	"","","","","S","S"})


AADD(aSx6,{"  ","MV_ALITPDP","N",;
"Informe a Alítuota da Taxa de Processamento       ",;
"Informe a Alítuota da Taxa de Processamento       ",;
"Informe a Alítuota da Taxa de Processamento       ",;
"de Despesas Publicas - PB","",;
"de Despesas Publicas - PB","",;
"de Despesas Publicas - PB","",;
"1.5","1.5","1.5",;
"S","S"})

AADD(aSx6,{"  ","MV_APTPDP","C",;
"Informe a Natureza Financeira da TPDP - PB		   ",;
"Informe a Natureza Financeira da TPDP - PB		   ",;
"Informe a Natureza Financeira da TPDP - PB		   ",;
"","",;
"","",;
"","",;
"TPDP","TPDP","TPDP",;
"S","S"})

AADD(aSx6,{"  ","MV_ALINSB1","C",;
"Indique o campo na tabela SB1 que irá conter a    ",;
"Indique o campo na tabela SB1 que irá conter a    ",;
"Indique o campo na tabela SB1 que irá conter a    ",;
"alíquota adicional do INSS para Condições         ",;
"alíquota adicional do INSS para Condições         ",;
"alíquota adicional do INSS para Condições         ",;
"Especiais. Exemplo: B1_ALINSAD                    ",;
"Especiais. Exemplo: B1_ALINSAD                    ",;
"Especiais. Exemplo: B1_ALINSAD                    ",;
"","","",;
"S","S"})

AADD(aSx6,{"","MV_RNTPDP","L",;
"Controle de arrendondamento da Taxa de Processa-",;
"Controle de arrendondamento da Taxa de Processa-",;
"Controle de arrendondamento da Taxa de Processa-",;
"  mento para o Estado da Paraiba.				 ",;
"  mento para o Estado da Paraiba.				 ",;
"  mento para o Estado da Paraiba.				 ",;
"","","",;
".F.",".F.",".F.",;
"S","S"})

AADD(aSx6,{" ","MV_STNIEUF","C",;
"Unidades Federativas onde nao e necessario ter IE ",;
"Unidades Federativas onde nao e necessario ter IE ",;
"Unidades Federativas onde nao e necessario ter IE ",;
"para recolhimento do ICMS ST. Preencher com as UF ",;
"para recolhimento do ICMS ST. Preencher com as UF ",;
"para recolhimento do ICMS ST. Preencher com as UF ",;
"Exemplo: MGPR (De MG para PR). Separar por / " ,;
"Exemplo: MGPR (De MG para PR). Separar por / " ,;
"Exemplo: MGPR (De MG para PR). Separar por / " ,;
"","","","S","S"})

AADD(aSx6,{"  ","MV_DIEFTMS","L",;
"Desconsidera registros do módulo TMS para geração  ",;
"Desconsidera registros do módulo TMS para geração  ",;
"Desconsidera registros do módulo TMS para geração  ",;
"da DIEF-CE, mesmo se o parametro MV_INTTMS estiver ",;
"da DIEF-CE, mesmo se o parametro MV_INTTMS estiver ",;
"da DIEF-CE, mesmo se o parametro MV_INTTMS estiver ",;
"como .T..                                          ",;
"como .T..                                          ",;
"como .T..                                          ",;
".F.",".F.",".F.","S","S"})

AADD(aSx6,{	"  ","MV_DCOMPRO","L",;
"Deduz valor do Icms Complementar do Icms Proprio  ",;
"Deduz valor do Icms Complementar do Icms Proprio  ",;
"Deduz valor do Icms Complementar do Icms Proprio  ",;
"na geracao da GNRE via apuracao                   ",;
"na geracao da GNRE via apuracao                   ",;
"na geracao da GNRE via apuracao                   ",;
"",;
"",;
"",;
"F",;
"F",;
"F",;
"S","S"})

AADD(aSx6,{	"  ","MV_MTR461T","L",;
"Imprime MATR461(CAT 17) Em TReport",;
"Imprime MATR461(CAT 17) Em TReport",;
"Imprime MATR461(CAT 17) Em TReport",;
"",;
"",;
"",;
"",;
"",;
"",;
"F",;
"F",;
"F",;
"S","S"})

AADD(aSx6,{     "  ","MV_GESTCRE","L",;
"Permite que o Estorno de Credito seja realizado de",;
"Permite que o Estorno de Credito seja realizado de",;
"Permite que o Estorno de Credito seja realizado de",;
"forma automatica na apuracao de ICMS para empresas",;
"forma automatica na apuracao de ICMS para empresas",;
"forma automatica na apuracao de ICMS para empresas",;
"localizadas no DF.                                ",;
"localizadas no DF.                                ",;
"localizadas no DF.                                ",;
"T",;
"T",;
"T",;
"S","S"})

AADD(aSx6,{"  ","MV_SKPENC","L",;
"Informar se deve realizar o mesmo tratamento do   ",;
"Informar se deve realizar o mesmo tratamento do   ",;
"Informar se deve realizar o mesmo tratamento do   ",;
"registro C100 para os demais registros de Notas Fi",;
"registro C100 para os demais registros de Notas Fi",;
"registro C100 para os demais registros de Notas Fi",;
"scais ignorando as entradas que não geram crédito ",;
"scais ignorando as entradas que não geram crédito ",;
"scais ignorando as entradas que não geram crédito ",;
"F",;
"F",;
"F",;
"S","S"})

AADD(aSx6,{	"  ","MV_DACIAP","C",;
"Utilizado para calc. ICMS no CIAP. Se S= Considera",;
"Utilizado para calc. ICMS no CIAP. Se S= Considera",;
"Utilizado para calc. ICMS no CIAP. Se S= Considera",;
"valor de ICMS Complementar se N= Nao considera.   ",;
"valor de ICMS Complementar se N= Nao considera.   ",;
"valor de ICMS Complementar se N= Nao considera.   ",;
"","","","","","",;
"S","S"})

AADD(aSx6,{	"  ","MV_STCIAP","C",;
"Utilizado para calc. ICMS no CIAP. Se S= Considera",;
"Utilizado para calc. ICMS no CIAP. Se S= Considera",;
"Utilizado para calc. ICMS no CIAP. Se S= Considera",;
"valor de ICMS ST se N= Nao considera.             ",;
"valor de ICMS ST se N= Nao considera.             ",;
"valor de ICMS ST se N= Nao considera.             ",;
"","","","","","",;
"S","S"})

If BuscaParam("MV_FTCIAP")
	RecLock("SX6")
	SX6->X6_DESCRIC   := 'Utilizado para cálc. ICMS no CIAP.'
	SX6->X6_DSCSPA    := 'Utilizado para cálc. ICMS no CIAP.'
	SX6->X6_DSCENG    := 'Utilizado para cálc. ICMS no CIAP.'
	SX6->X6_DESC1     := 'Se S = Considera valor de ICMS sobre o Frete'
	SX6->X6_DSCSPA1   := 'Se S = Considera valor de ICMS sobre o Frete'
	SX6->X6_DSCENG1   := 'Se S = Considera valor de ICMS sobre o Frete'
	SX6->X6_DESC2     := 'se N = Não considera o ICMS sobre o Frete.'
	SX6->X6_DSCSPA2   := 'se N = Não considera o ICMS sobre o Frete.'
	SX6->X6_DSCENG2   := 'se N = Não considera o ICMS sobre o Frete.'
	MsUnLock()
Else
	AADD(aSx6,{	"  ","MV_FTCIAP","C",;
	"Utilizado para cálc. ICMS no CIAP.",;
	"Utilizado para cálc. ICMS no CIAP.",;
	"Utilizado para cálc. ICMS no CIAP.",;
	"Se S = Considera valor de ICMS sobre o Frete",;
	"Se S = Considera valor de ICMS sobre o Frete",;
	"Se S = Considera valor de ICMS sobre o Frete",;
	"se N = Não considera o ICMS sobre o Frete.",;
	"se N = Não considera o ICMS sobre o Frete.",;
	"se N = Não considera o ICMS sobre o Frete.",;
	"","","",;
	"S","S"})
EndIf

AADD(aSx6,{	"  ","MV_ANCIAP","C",;
"Utilizado para calc. ICMS no CIAP. Se S= Considera",;
"Utilizado para calc. ICMS no CIAP. Se S= Considera",;
"Utilizado para calc. ICMS no CIAP. Se S= Considera",;
"valor de ICMS ST anterior se N= Nao considera.    ",;
"valor de ICMS ST anterior se N= Nao considera.    ",;
"valor de ICMS ST anterior se N= Nao considera.    ",;
"","","","N","N","N",;
"S","S"})

If BuscaParam("MV_FSNCIAP")
	RecLock("SX6")
	SX6->X6_DESCRIC   := 'Tipo de numeração do código de sequencia do CIAP:'
	SX6->X6_DSCSPA    := 'Tipo de numeração do código de sequencia do CIAP:'
	SX6->X6_DSCENG    := 'Tipo de numeração do código de sequencia do CIAP:'
	SX6->X6_DESC1     := '1=Código gravado no momento do lançamento do bem,'
	SX6->X6_DSCSPA1   := '1=Código gravado no momento do lançamento do bem,'
	SX6->X6_DSCENG1   := '1=Código gravado no momento do lançamento do bem,'
	SX6->X6_DESC2     := '2=Código no formato 9999/99.'
	SX6->X6_DSCSPA2   := '2=Código no formato 9999/99.'
	SX6->X6_DSCENG2   := '2=Código no formato 9999/99.'
	MsUnLock()
Else
	AADD(aSx6,{"  ","MV_FSNCIAP","C",;
	"Tipo de numeração do código de sequencia do CIAP:",;
	"Tipo de numeração do código de sequencia do CIAP:",;
	"Tipo de numeração do código de sequencia do CIAP:",;
	"1=Código gravado no momento do lançamento do bem,",;
	"1=Código gravado no momento do lançamento do bem,",;
	"1=Código gravado no momento do lançamento do bem,",;
	"2=Código no formato 9999/99.",;
	"2=Código no formato 9999/99.",;
	"2=Código no formato 9999/99.",;
	"","","",;
	"S","S"})
	
EndIf

If BuscaParam("MV_CIAPVST")
	RecLock("SX6")
	SX6->X6_DESCRIC   := "CFOP que tenham a escrituracao usada na coluna    "
	SX6->X6_DSCSPA    := "CFOP que tenham a escrituracao usada na coluna    "
	SX6->X6_DSCENG    := "CFOP que tenham a escrituracao usada na coluna    "
	SX6->X6_DESC1     := "Outras para o Icms ST (Recolhimento antecipado)   "
	SX6->X6_DSCSPA1   := "Outras para o Icms ST (Recolhimento antecipado)   "
	SX6->X6_DSCENG1   := "Outras para o Icms ST (Recolhimento antecipado)   "
	SX6->X6_DESC2     := ""
	SX6->X6_DSCSPA2   := ""
	SX6->X6_DSCENG2   := ""
	MsUnLock()
Else
	AADD(aSx6,{"  ","MV_CIAPVST","C",;
	"CFOP que tenham a escrituracao usada na coluna    ",;
	"CFOP que tenham a escrituracao usada na coluna    ",;
	"CFOP que tenham a escrituracao usada na coluna    ",;
	"Outras para o Icms ST (Recolhimento antecipado)   ",;
	"Outras para o Icms ST (Recolhimento antecipado)   ",;
	"Outras para o Icms ST (Recolhimento antecipado)   ",;
	"" ,;
	"" ,;
	"" ,;
	"","","","S","S"})
EndIf

AADD(aSx6,{"  ","MV_APUSEP","C",;
"Informar o número dos livros que indicam as       ",;
"Informar o número dos livros que indicam as       ",;
"Informar o número dos livros que indicam as       ",;
"Apurações Separadas para gerar os registros 1900  ",;
"Apurações Separadas para gerar os registros 1900  ",;
"Apurações Separadas para gerar os registros 1900  ",;
"e filhos no SPEDFISCAL. Exemplo: 1/2/3            ",;
"e filhos no SPEDFISCAL. Exemplo: 1/2/3            ",;
"e filhos no SPEDFISCAL. Exemplo: 1/2/3            ",;
"","","",;
"S","S"})

//Codigos DCTF para Debitos SCP
AADD(aSx6,{"  ","MV_SCP000","C",;
"Codigos de retencao que pertencem ao debito SCP, R10 DCTF",;
"Codigos de retencao que pertencem ao debito SCP, R10 DCTF",;
"Codigos de retencao que pertencem ao debito SCP, R10 DCTF",;
"","","","","",	"","","","","S","S"})

//Codigos DCTF para Debitos INC
AADD(aSx6,{"  ","MV_INC000","C",;
"Codigos de retencao que pertencem ao debito INC, R10 DCTF",;
"Codigos de retencao que pertencem ao debito INC, R10 DCTF",;
"Codigos de retencao que pertencem ao debito INC, R10 DCTF",;
"","","","","",	"","","","","S","S"})

//DCTF Naturezas para CPSSS
AADD(aSx6,{"  ","MV_CPSSS","C",;
"Natureza das Contribuicoes do Plano de Seguridade ",;
"Natureza das Contribuicoes do Plano de Seguridade ",;
"Natureza das Contribuicoes do Plano de Seguridade ",;
"do Servidor Publico, R10 DCTF",;
"do Servidor Publico, R10 DCTF",;
"do Servidor Publico, R10 DCTF",;
"","","","","","","S","S"})

//DCTF Codigos de retencao para CPSSS
AADD(aSx6,{"  ","MV_M978CPS","C",;
"Codigos de retencao das Contribuicoes do Plano de ",;
"Codigos de retencao das Contribuicoes do Plano de ",;
"Codigos de retencao das Contribuicoes do Plano de ",;
"Seguridade Socias do Servidor Publico, R10 DCTF   ",;
"Seguridade Socias do Servidor Publico, R10 DCTF   ",;
"Seguridade Socias do Servidor Publico, R10 DCTF   ",;
"","","","","","","S","S"})

AADD(aSx6,{"  ","MV_USAXX8","L",;
"Utiliza as informacoes da Tabela XX8 para gerar o",;
"Utiliza as informacoes da Tabela XX8 para gerar o",;
"Utiliza as informacoes da Tabela XX8 para gerar o",;
"Registro 0005 do SPED.",;
"Registro 0005 do SPED.",;
"Registro 0005 do SPED.",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_USACF7","L",;
"Habilita o tratamento de Ajustes e Diferimento    ",;
"Habilita o tratamento de Ajustes e Diferimento    ",;
"Habilita o tratamento de Ajustes e Diferimento    ",;
"utilizando a Rotina FISA047, e desabilitando o    ",;
"utilizando a Rotina FISA047, e desabilitando o    ",;
"utilizando a Rotina FISA047, e desabilitando o    ",;
"o tratamento original de Diferimento Órgão Publico",;
"o tratamento original de Diferimento Órgão Publico",;
"o tratamento original de Diferimento Órgão Publico",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_RECBNAT","C",;
"Indica as naturezas utilizadas em operacoes       ",;
"Indica as naturezas utilizadas em operacoes       ",;
"Indica as naturezas utilizadas em operacoes       ",;
"que nao deverao ser consideradas na Receita 	   ",;
"que nao deverao ser consideradas na Receita	   ",;
"que nao deverao ser consideradas na Receita	   ",;
"Bruta do Registro 0111 - SPED Pis/Cofins  		   ",;
"Bruta do Registro 0111 - SPED Pis/Cofins  		   ",;
"Bruta do Registro 0111 - SPED Pis/Cofins  		   ",;
"{}",;
"{}",;
"{}",;
"S","S"})

AADD(aSx6,{	"  ","MV_VSEMENT","L",;
"Define se o relatório de ISS modelo 56 vai exibir",;
"Define se o relatório de ISS modelo 56 vai exibir",;
"Define se o relatório de ISS modelo 56 vai exibir",;
"a data de emissão ou entrada da nota fiscal na",;
"a data de emissão ou entrada da nota fiscal na",;
"a data de emissão ou entrada da nota fiscal na",;
"coluna 'Dia' (.T. = Entrada, .F. = Emissão)",;
"coluna 'Dia' (.T. = Entrada, .F. = Emissão)",;
"coluna 'Dia' (.T. = Entrada, .F. = Emissão)",;
".T.",;
".T.",;
".T.",;
"S","S"})

AADD(aSx6,{	"  ","MV_CDATPL","C",;
"Define se tipo de lancamento vazio na",;
"Define se tipo de lancamento vazio na",;
"Define se tipo de lancamento vazio na",;
" tabela CDA sera para lancamento de  ",;
" tabela CDA sera para lancamento de  ",;
" tabela CDA sera para lancamento de  ",;
" apuracao (1) ou nota fiscal (2)     ",;
" apuracao (1) ou nota fiscal (2)     ",;
" apuracao (1) ou nota fiscal (2)     ",;
"2","2","2","S","S"})

AADD(aSx6,{	"  ","MV_STPTPER","C",;
"Estado(CC) e Percentual (CCCC) para o",;
"Estado(CC) e Percentual (CCCC) para o",;
"Estado(CC) e Percentual (CCCC) para o",;
" calculo automático da utilização da",;
" calculo automático da utilização da",;
" calculo automático da utilização da",;
" Base de Calculo (Pauta X Valor) ICMS-ST.",;
" Base de Calculo (Pauta X Valor) ICMS-ST.",;
" Base de Calculo (Pauta X Valor) ICMS-ST.",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_SPCBPRH","L",;
"Indica se busca as informações de Contribuição   ",;
"Indica se busca as informações de Contribuição   ",;
"Indica se busca as informações de Contribuição   ",;
"Previdenciária do Bloco P do SPED-PISCOFINS      ",;
"Previdenciária do Bloco P do SPED-PISCOFINS      ",;
"Previdenciária do Bloco P do SPED-PISCOFINS      ",;
"no módulo de RH                                  ",;
"no módulo de RH                                  ",;
"no módulo de RH                                  ",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_SPCBPSE","C",;
"Indica quais os códigos da tabela 5.1.1 se       ",;
"Indica quais os códigos da tabela 5.1.1 se       ",;
"Indica quais os códigos da tabela 5.1.1 se       ",;
"referem a prestação de serviços                  ",;
"referem a prestação de serviços                  ",;
"referem a prestação de serviços                  ",;
"",;
"",;
"",;
"00000010;00000011;00000020;00000021;00000030",;
"00000010;00000011;00000020;00000021;00000030",;
"00000010;00000011;00000020;00000021;00000030",;
"S","S"})

AADD(aSx6,{"  ","MV_B1ECRED","C",;
"Campo da tabela SB1 para informar o nome do campo",;
"Campo da tabela SB1 para informar o nome do campo",;
"Campo da tabela SB1 para informar o nome do campo",;
" que conterá o código do produto para geração do",;
" que conterá o código do produto para geração do",;
" que conterá o código do produto para geração do",;
" arquivo magnético E-Credrural.",;
" arquivo magnético E-Credrural.",;
" arquivo magnético E-Credrural.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_A1ECRED","C",;
"Campo da tabela SA1 para informar o nome do campo",;
"Campo da tabela SA1 para informar o nome do campo",;
"Campo da tabela SA1 para informar o nome do campo",;
" que conterá o código do cliente para geração do",;
" que conterá o código do cliente para geração do",;
" que conterá o código do cliente para geração do",;
" arquivo magnético E-Credrural.",;
" arquivo magnético E-Credrural.",;
" arquivo magnético E-Credrural.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_A2ECRED","C",;
"Campo da tabela SA2 para informar o nome do campo",;
"Campo da tabela SA2 para informar o nome do campo",;
"Campo da tabela SA2 para informar o nome do campo",;
" que conterá o código do fornecedor para geração ",;
" que conterá o código do fornecedor para geração ",;
" que conterá o código do fornecedor para geração ",;
" do arquivo magnético E-Credrural.",;
" do arquivo magnético E-Credrural.",;
" do arquivo magnético E-Credrural.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_ALFECMG","C",;
"Campo da tabela SB1 para informar a alíquota     ",;
"Campo da tabela SB1 para informar a alíquota     ",;
"Campo da tabela SB1 para informar a alíquota     ",;
"do FECP para o Estado de Minas Gerais.           ",;
"do FECP para o Estado de Minas Gerais.          ",;
"do FECP para o Estado de Minas Gerais.          ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_PEREINT","N",;
"Percentual para o cálculo do valor de Reintegra. ",;
"Percentual para o cálculo do valor de Reintegra. ",;
"Percentual para o cálculo do valor de Reintegra. ",;
"",;
"",;
"",;
"",;
"",;
"",;
"3.00",;
"3.00",;
"3.00",;
"S","S"})

AADD(aSx6,{"  ","MV_CFC195","C",;
"CFOP's que serao desconsiderados na geracao dos  ",;
"Percentual para o cálculo do valor de Reintegra. ",;
"Percentual para o cálculo do valor de Reintegra. ",;
"registros C195/0460 quando a TES estiver configur",;
"registros C195/0460 quando a TES estiver configur",;
"registros C195/0460 quando a TES estiver configur",;
"ada com o campo F4_CODOBSE.",;
"ada com o campo F4_CODOBSE.",;
"ada com o campo F4_CODOBSE.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_CCPB1MT","C",;
"Campo SB1 que identifica se o produto se enquadra ",;
"Campo SB1 que identifica se o produto se enquadra ",;
"Campo SB1 que identifica se o produto se enquadra ",;
"no credito presumido Decreto 1006/24 do Estado do ",;
"no credito presumido Decreto 1006/24 do Estado do ",;
"no credito presumido Decreto 1006/24 do Estado do ",;
"Mato Grosso                                       ",;
"Mato Grosso                                       ",;
"Mato Grosso                                       ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_B1PTST","C",;
"Campo da tabela de cadastro de produto que indica",;
"Campo da tabela de cadastro de produto que indica",;
"Campo da tabela de cadastro de produto que indica",;
"o percentual a ser utilizado para definir o calcu",;
"o percentual a ser utilizado para definir o calcu",;
"o percentual a ser utilizado para definir o calcu",;
"lo do ICMS-ST, se utiliza pauta ou margem.       ",;
"lo do ICMS-ST, se utiliza pauta ou margem.       ",;
"lo do ICMS-ST, se utiliza pauta ou margem.       ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_LOGRPS","C",;
"Informe o caminho e o nome do logotipo a ser ",;
"Informe o caminho e o nome do logotipo a ser ",;
"Informe o caminho e o nome do logotipo a ser ",;
"utilizado exclusivamente na impressão do RPS ",;
"utilizado exclusivamente na impressão do RPS ",;
"utilizado exclusivamente na impressão do RPS ",;
"gráfico (MATR968) formato 350x340.",;
"gráfico (MATR968) formato 350x340.",;
"gráfico (MATR968) formato 350x340.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_CODTPCR","C",;
"Códigos de crédito da tabela 4.3.6 da Receita ",;
"Códigos de crédito da tabela 4.3.6 da Receita ",;
"Códigos de crédito da tabela 4.3.6 da Receita ",;
"Federal que serão considerados para Ressarcimento ",;
"Federal que serão considerados para Ressarcimento ",;
"Federal que serão considerados para Ressarcimento ",;
"",;
"",;
"",;
"201/202/203/204/208/301/302/304/307/308",;
"201/202/203/204/208/301/302/304/307/308",;
"201/202/203/204/208/301/302/304/307/308",;
"S","S"})

AADD(aSx6,{"  ","MV_CODTPCC","C",;
"Códigos de crédito da tabela 4.3.6 da Receita ",;
"Códigos de crédito da tabela 4.3.6 da Receita ",;
"Códigos de crédito da tabela 4.3.6 da Receita ",;
"Federal que serão considerados para Compensação ",;
"Federal que serão considerados para Compensação ",;
"Federal que serão considerados para Compensação ",;
"",;
"",;
"",;
"301/302/304/307/308",;
"301/302/304/307/308",;
"301/302/304/307/308",;
"S","S"})

AADD(aSx6,{"  ","MV_ESPNRIO","C",;
"Contem tipos de documentos fiscais utilizados ",;
"Contem tipos de documentos fiscais utilizados ",;
"Contem tipos de documentos fiscais utilizados ",;
"na NFERIO para o Registro Tipo 40.",;
"na NFERIO para o Registro Tipo 40.",;
"na NFERIO para o Registro Tipo 40.",;
"",;
"",;
"",;
"",""})

AADD(aSx6,{"  ","MV_CVCGISS","L",;
"Informe se deve considerar o valor contabil " ,;
"Informe se deve considerar o valor contabil ",;
"Informe se deve considerar o valor contabil ",;
"da NF (.T.) para geracao do arquivo magnetico ",;
"da NF (.T.) para geracao do arquivo magnetico ",;
"da NF (.T.) para geracao do arquivo magnetico ",;
"GISSAMAT ou o valor da Base Calculo ICMS (.F.)",;
"GISSAMAT ou o valor da Base Calculo ICMS (.F.)",;
"GISSAMAT ou o valor da Base Calculo ICMS (.F.)",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_ISSXMUN","L",;
"Tratamento de ISS por Município:",;
"Tratamento de ISS por Município:",;
"Tratamento de ISS por Município:",;
".T. = Habilitado e .F. = Desabilitado.",;
".T. = Habilitado e .F. = Desabilitado.",;
".T. = Habilitado e .F. = Desabilitado.",;
"","","",;
".T.",".T.",".T.","S","S"})

AADD(aSx6,{"  ","MV_TABABAT","C",;
"Tabela de buscas das informações",;
"Tabela de buscas das informações",;
"Tabela de buscas das informações",;
" dos Abatimentos, SD1 - NF de Entrada",;
" dos Abatimentos, SD1 - NF de Entrada",;
" dos Abatimentos, SD1 - NF de Entrada",;
" e SD3 - Requisições de Estoque.",;
" e SD3 - Requisições de Estoque.",;
" e SD3 - Requisições de Estoque.",;
"SD3","SD3","SD3","S","S"})

AADD(aSx6,{"  ","MV_SPDAJCA","D",;
"Contém a data de corte a partir da qual o    ",;
"Contém a data de corte a partir da qual o    ",;
"Contém a data de corte a partir da qual o    ",;
"EFD-Contribuições não irá gerar ajuste de    ",;
"EFD-Contribuições não irá gerar ajuste de    ",;
"EFD-Contribuições não irá gerar ajuste de    ",;
"Notas Fiscais canceladas de outros períodos",;
"Notas Fiscais canceladas de outros períodos",;
"Notas Fiscais canceladas de outros períodos",;
"01/01/2011",;
"01/01/2011",;
"01/01/2011",;
"S","S"})

AADD(aSx6,{"  ","MV_CODSERV","C",;
"Codigo de Servicos gerados no CPOM-SP",;
"Codigo de Servicos gerados no CPOM-SP",;
"Codigo de Servicos gerados no CPOM-SP",;
"",;
"",;
"",;
"",;
"",;
"",;
"07161/07170/07331/07366/07390/07412/07439/07447/07455/07471/07498/07510/07528/07536",;
"07161/07170/07331/07366/07390/07412/07439/07447/07455/07471/07498/07510/07528/07536",;
"07161/07170/07331/07366/07390/07412/07439/07447/07455/07471/07498/07510/07528/07536",;
"S","S"})

AADD(aSx6,{"  ","MV_BENEFRJ","C",;
"Informe nome do campo criado manualmente na  ",;
"Informe nome do campo criado manualmente na  ",;
"Informe nome do campo criado manualmente na  ",;
"tabela SF4 (TES) que contém o código do      ",;
"tabela SF4 (TES) que contém o código do      ",;
"tabela SF4 (TES) que contém o código do      ",;
"Benefício Fiscal para a NFS-e Rio de Janeiro",;
"Benefício Fiscal para a NFS-e Rio de Janeiro",;
"Benefício Fiscal para a NFS-e Rio de Janeiro",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_RF3THRE","L",;
"Habilita o processamento da RESUMEF3 via   ",;
"Habilita o processamento da RESUMEF3 via   ",;
"Habilita o processamento da RESUMEF3 via   ",;
"multi-thread. Default .F.                  ",;
"multi-thread. Default .F.                  ",;
"multi-thread. Default .F.                  ",;
"",;
"",;
"",;
"F",;
"F",;
"F",;
"S","S"})

AADD(aSx6,{"  ","MV_RF3THR","N",;
"Define o número de Threads a serem utiliza-",;
"Define o número de Threads a serem utiliza-",;
"Define o número de Threads a serem utiliza-",;
"das no processamento da rotina. Default 3  ",;
"das no processamento da rotina. Default 3  ",;
"das no processamento da rotina. Default 3  ",;
"",;
"",;
"",;
"3",;
"3",;
"3",;
"S","S"})

AADD(aSx6,{"  ","MV_RF3MXT","N",;
"Define o máximo de threads suportadas pela ",;
"Define o máximo de threads suportadas pela ",;
"Define o máximo de threads suportadas pela ",;
"rotina. Default 5                          ",;
"rotina. Default 5                          ",;
"rotina. Default 5                          ",;
"",;
"",;
"",;
"5",;
"5",;
"5",;
"S","S"})

AADD(aSx6,{"  ","MV_RF3LOG","L",;
"Habilita ou não a gravação do log de proces",;
"Habilita ou não a gravação do log de proces",;
"Habilita ou não a gravação do log de proces",;
"samento no console.log. Padrão .F.         ",;
"samento no console.log. Padrão .F.         ",;
"samento no console.log. Padrão .F.         ",;
"",;
"",;
"",;
"F",;
"F",;
"F",;
"S","S"})

AADD(aSx6,{"  ","MV_EMPTRAN","L",;
"Define se a empresa é de Produtos Quimicos ",;
"Define se a empresa é de Produtos Quimicos ",;
"Define se a empresa é de Produtos Quimicos ",;
"com atividade de Transporte.",;
"com atividade de Transporte.",;
"com atividade de Transporte.",;
"Valores .T. ou .F. ",;
"Valores .T. ou .F. ",;
"Valores .T. ou .F. ",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_B1CATRI","C",;
"Campo da tabela SB1 que contém a o percentual da  ",;
"Campo da tabela SB1 que contém a o percentual da  ",;
"Campo da tabela SB1 que contém a o percentual da  ",;
"carga tributária, que será atingida utilizando o  ",;
"carga tributária, que será atingida utilizando o  ",;
"carga tributária, que será atingida utilizando o  ",;
"crédito presumido. Exemplo: decreto 42649 do RJ   ",;
"crédito presumido. Exemplo: decreto 42649 do RJ   ",;
"crédito presumido. Exemplo: decreto 42649 do RJ   ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{	"  ","MV_CPCATRI","L",;
"Define se deve calcular o crédito presumido pela ",;
"Define se deve calcular o crédito presumido pela ",;
"Define se deve calcular o crédito presumido pela ",;
"carga tributária informada no produto nacional   ",;
"carga tributária informada no produto nacional   ",;
"carga tributária informada no produto nacional   ",;
"para saídas internas                             ",;
"para saídas internas                             ",;
"para saídas internas                             ",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_B1CALTR","C",;
"Campo da tabela SB1 que define se calcula o      ",;
"Campo da tabela SB1 que define se calcula o      ",;
"Campo da tabela SB1 que define se calcula o      ",;
"Crédito Presumido pela carga tributária          ",;
"Crédito Presumido pela carga tributária          ",;
"Crédito Presumido pela carga tributária          ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_AICVALT","L",;
"Define se as validações do código de ajuste     ",;
"Define se as validações do código de ajuste     ",;
"Define se as validações do código de ajuste     ",;
"serão efetuadas apenas ao confirmar a apuração  ",;
"serão efetuadas apenas ao confirmar a apuração  ",;
"serão efetuadas apenas ao confirmar a apuração  ",;
" não fazendo mais linha a linha",;
" não fazendo mais linha a linha",;
" não fazendo mais linha a linha",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_ARMCT17","C",;
"Define armazens que não devem ser     ",;
"Define armazens que não devem ser     ",;
"Define armazens que não devem ser     ",;
"processados na CAT17  ",;
"processados na CAT17  ",;
"processados na CAT17  ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_CANOAS","C",;
"Informe o código da cidade de Canoas 				",;
"Informe o código da cidade de Canoas				",;
"Informe o código da cidade de Canoas				",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_APURPIS","L",;
"Define se a alíquota de PIS deve  ",;
"Define se a alíquota de PIS deve  ",;
"Define se a alíquota de PIS deve  ",;
"permanecer o padrão ou utilizar o conteúdo ",;
"permanecer o padrão ou utilizar o conteúdo ",;
"permanecer o padrão ou utilizar o conteúdo ",;
"do parâmetro MV_TXPIS para Apuração",;
"do parâmetro MV_TXPIS para Apuração",;
"do parâmetro MV_TXPIS para Apuração",;
"F",;
"F",;
"F",;
"S","S"})
AADD(aSx6,{"  ","MV_APURCOF","L",;
"Define se a alíquota de COFINS deve ",;
"Define se a alíquota de COFINS deve ",;
"Define se a alíquota de COFINS deve ",;
"permanecer o padrão ou utilizar o conteúdo  ",;
"permanecer o padrão ou utilizar o   ",;
"permanecer o padrão ou utilizar o   ",;
"do parâmetro MV_TXCOFIN para Apuração",;
"do parâmetro MV_TXCOFIN para Apuração",;
"do parâmetro MV_TXCOFIN para Apuração",;
"F",;
"F",;
"F",;
"S","S"})

AADD(aSx6,{"  ","MV_88MINEI","C",;
"Campo da tabela SF4 (TES) que define se a",;
"Campo da tabela SF4 (TES) que define se a",;
"Campo da tabela SF4 (TES) que define se a",;
"operação deve ser considerada para gerar",;
"operação deve ser considerada para gerar",;
"operação deve ser considerada para gerar",;
"o registro 88MINEIRAO (SINTEGRA MG).",;
"o registro 88MINEIRAO (SINTEGRA MG).",;
"o registro 88MINEIRAO (SINTEGRA MG).",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_OBSCFO","C",;
"Informe a CFOP utilizada na operação ",;
"Informe a CFOP utilizada na operação ",;
"Informe a CFOP utilizada na operação ",;
"em que o L.Fiscal ICM esteja igual a ",;
"em que o L.Fiscal ICM esteja igual a ",;
"em que o L.Fiscal ICM esteja igual a ",;
"observação",;
"oservação",;
"observação",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{	"  ","MV_FILSCP","L",;
"Identifica se a filial é uma SCP - ",;
"Identifica se a filial é uma SCP - ",;
"Identifica se a filial é uma SCP - ",;
"Sociedade em Conta de Participação",;
"Sociedade em Conta de Participação",;
"Sociedade em Conta de Participação",;
"",;
"",;
"",;
"F",;
"F",;
"F",;
"S","S"})

AADD(aSx6,{	"  ","MV_SGBEBRJ","C",;
"Identifica o segmento do ponto de venda",;
"Identifica o segmento do ponto de venda",;
"Identifica o segmento do ponto de venda",;
"de bebidas no Estado do Rio de Janeiro",;
"de bebidas no Estado do Rio de Janeiro",;
"de bebidas no Estado do Rio de Janeiro",;
"conforme resolução SEFAZ/RJ 821/2014",;
"conforme resolução SEFAZ/RJ 821/2014",;
"conforme resolução SEFAZ/RJ 821/2014",;
"",;
"",;
"",;
"S","S"})
AADD(aSx6,{"  ","MV_IMPZNFC","L",;
"Imprime nos Livros Fiscais o valor da NF",;
"Imprime nos Livros Fiscais o valor da NF",;
"Imprime nos Livros Fiscais o valor da NF",;
"Cancelada com Zeros (.T.) ou Brancos (.F.)",;
"Cancelada com Zeros (.T.) ou Brancos (.F.)",;
"Cancelada com Zeros (.T.) ou Brancos (.F.)",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_USAFI9","L",;
"Indica se a ficha R11 da DCTF   ",;
"Indica se a ficha R11 da DCTF   ",;
"Indica se a ficha R11 da DCTF   ",;
"deve ser gerada com base na     ",;
"deve ser gerada com base na     ",;
"deve ser gerada com base na     ",;
"tabela FI9 - Controle de DARF.  ",;
"tabela FI9 - Controle de DARF.  ",;
"tabela FI9 - Controle de DARF.  ",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_CONTZF","L",;
"Enviar o Val Cont nos campos VL_BC_PIS e  ",;
"Enviar o Val Cont nos campos VL_BC_PIS e  ",;
"Enviar o Val Cont nos campos VL_BC_PIS e",;
"VL_BC_COFINS no reg C170 do sped PIS/Cof, ",;
"VL_BC_COFINS no reg C170 do sped PIS/Cof, ",;
"VL_BC_COFINS no reg C170 do sped PIS/Cof, ",;
"quando for venda para ZF e alq PIS/Cof for zero.",;
"quando for venda para ZF e alq PIS/Cof for zero. ",;
"quando for venda para ZF e alq PIS/Cof for zero.",;
".F.",;
".F.",;
".F.",;
"S","S"}) 

AADD(aSx6,{"  ","MV_UNIAO","C",;
"Utilizado para identificar o codigo dado a  secre   ",;
"Utilizado para identificar o codigo dado a  secre   ",;
"Utilizado para identificar o codigo dado a  secre   ",;
"taria da Receita Federal para pagamento do Imposto     ",;
"taria da Receita Federal para pagamento do Imposto     ",;
"taria da Receita Federal para pagamento do Imposto     ",;
"de Renda.  ",;
"de Renda.  ",;
"de Renda.  ",;
"UNIAO",;
"UNIAO",;
"UNIAO",;
"S","S"})

If BuscaParam("MV_SPDIFC")
	RecLock("SX6")
	SX6->X6_DESCRIC	:= "Impressao do campo TXT_COMPL do Reg. C110: "
	SX6->X6_DSCSPA	:= "Impressao do campo TXT_COMPL do Reg. C110: "
	SX6->X6_DSCENG 	:= "Impressao do campo TXT_COMPL do Reg. C110: "
	SX6->X6_DESC1 	:= "0-Campo CCE_DESCR; 1-Campo CDT_DCCOMP; "
	SX6->X6_DSCSPA1 	:= "0-Campo CCE_DESCR; 1-Campo CDT_DCCOMP; "
	SX6->X6_DSCENG1 	:= "0-Campo CCE_DESCR; 1-Campo CDT_DCCOMP; "
	SX6->X6_DESC2 	:= "2-Campo F1/F2_MENNOTA; 3-Campo F4_FORINFC"
	SX6->X6_DSCSPA2 	:= "2-Campo F1/F2_MENNOTA; 3-Campo F4_FORINFC"
	SX6->X6_DSCENG2 	:= "2-Campo F1/F2_MENNOTA; 3-Campo F4_FORINFC"
	MsUnLock()
Else
	AADD(aSx6,{"  ","MV_SPDIFC","N",;
	"Impressao do campo TXT_COMPL do Reg. C110: ",;
	"Impressao do campo TXT_COMPL do Reg. C110: ",;
	"Impressao do campo TXT_COMPL do Reg. C110: ",;
	"0-Campo CCE_DESCR; 1-Campo CDT_DCCOMP; ",;
	"0-Campo CCE_DESCR; 1-Campo CDT_DCCOMP; ",;
	"0-Campo CCE_DESCR; 1-Campo CDT_DCCOMP; ",;
	"2-Campo F1/F2_MENNOTA; 3-Campo F4_FORINFC",;
	"2-Campo F1/F2_MENNOTA; 3-Campo F4_FORINFC",;
	"2-Campo F1/F2_MENNOTA; 3-Campo F4_FORINFC",;
	"0",;
	"0",;
	"0",;
	"S","S"})
EndIf	

AADD(aSx6,{"  ","MV_TMVSD3","C",;
"Codigos dos tipos de movimentos na tabela SD3 a   ",;
"Codigos dos tipos de movimentos na tabela SD3 a   ",;
"Codigos dos tipos de movimentos na tabela SD3 a   ",;
"considerar na coluna 11 do relatorio CAT17        ",;
"considerar na coluna 11 do relatorio CAT17        ",;
"considerar na coluna 11 do relatorio CAT17        ",;
"","","","","","","S","S"})

AADD(aSx6,{"  ","MV_FCITR","C",;
"Define quais CFOP's serão verificados no ",;
"Define quais CFOP's serão verificados no ",;
"Define quais CFOP's serão verificados no ",;
"processamento da FCI para identificação ",;
"processamento da FCI para identificação ",;
"processamento da FCI para identificação ",;
"de uma operação de transferência",;
"de uma operação de transferência",;
"de uma operação de transferência",;
"1151,1152,1408,1409,2151,2152,2408,2409" ,;
"1151,1152,1408,1409,2151,2152,2408,2409" ,;
"1151,1152,1408,1409,2151,2152,2408,2409" ,;
"S","S"})

AADD(aSx6,{"  ","MV_FCICL","C",;
"Utilizado para indicar quais os códigos de",;
"Utilizado para indicar quais os códigos de",;
"Utilizado para indicar quais os códigos de",;
"classificação fiscal que serão ",;
"classificação fiscal que serão ",;
"classificação fiscal que serão ",;
"considerados no processamento da FCI",;
"considerados no processamento da FCI",;
"considerados no processamento da FCI",;
"100,110,120,170,190,200,210,220,270,290,300,310,320,370,390,800,810,820,870,890" ,;
"100,110,120,170,190,200,210,220,270,290,300,310,320,370,390,800,810,820,870,890" ,;
"100,110,120,170,190,200,210,220,270,290,300,310,320,370,390,800,810,820,870,890" ,;
"S","S"})

AADD(aSx6,{"  ","MV_FCIALIQ","C",;
"Utilizado para indicar quais as alíquotas ",;
"Utilizado para indicar quais as alíquotas ",;
"Utilizado para indicar quais as alíquotas ",;
"na venda que serão consideradas",;
"na venda que serão consideradas",;
"na venda que serão consideradas",;
"no processamento da FCI",;
"no processamento da FCI",;
"no processamento da FCI",;
"4,17,18" ,;
"4,17,18" ,;
"4,17,18" ,;
"S","S"})

AADD(aSx6,{"  ","MV_FCIVE","C",;
"Utilizado para indicar os CFOP's de venda",;
"Utilizado para indicar os CFOP's de venda",;
"Utilizado para indicar os CFOP's de venda",;
"que serão considerados no processamento ",;
"que serão considerados no processamento ",;
"que serão considerados no processamento ",;
"da FCI",;
"da FCI",;
"da FCI",;
"6107,6101,6103,6105,6109,6111,6113,6116,6118,6122,6124,6125,6401,6402,6403,6404" ,;
"6107,6101,6103,6105,6109,6111,6113,6116,6118,6122,6124,6125,6401,6402,6403,6404" ,;
"6107,6101,6103,6105,6109,6111,6113,6116,6118,6122,6124,6125,6401,6402,6403,6404" ,;
"S","S"})

AADD(aSx6,{"  ","MV_FCIVI","C",;
"Utilizado para indicar os CFOP's de venda",;
"Utilizado para indicar os CFOP's de venda",;
"Utilizado para indicar os CFOP's de venda",;
"interna que serão considerados no ",;
"interna que serão considerados no ",;
"interna que serão considerados no ",;
"processamento da FCI",;
"processamento da FCI",;
"processamento da FCI",;
"5107,5101,5103,5105,5109,5111,5113,5116,5118,5122,5124,5125,5401,5402,5403,5404" ,;
"5107,5101,5103,5105,5109,5111,5113,5116,5118,5122,5124,5125,5401,5402,5403,5404" ,;
"5107,5101,5103,5105,5109,5111,5113,5116,5118,5122,5124,5125,5401,5402,5403,5404" ,;
"S","S"})

AADD(aSx6,{"  ","MV_SEFELE","C",;
"Informe os CFOPs a serem considerados como ",;
"Informe os CFOPs a serem considerados como ",;
"Informe os CFOPs a serem considerados como ",;
"energia elétrica modelo 55 ou 01 que irão ",;
"energia elétrica modelo 55 ou 01 que irão ",;
"energia elétrica modelo 55 ou 01 que irão ",;
"ser demonstrados no bloco E100 da SEF",;
"ser demonstrados no bloco E100 da SEF",;
"ser demonstrados no bloco E100 da SEF",;
"5261/6251/2251/1251/6252/5251/6253/5252" ,;
"5261/6251/2251/1251/6252/5251/6253/5252" ,;
"5261/6251/2251/1251/6252/5251/6253/5252" ,;
"S","S"})

AADD(aSx6,{"  ","MV_FCIMOD","C",;
"Indica quais especies de documento serao",;
"Indica quais especies de documento serao",;
"Indica quais especies de documento serao",;
"considerados para utilizacao do codigo da",;
"considerados para utilizacao do codigo da",;
"considerados para utilizacao do codigo da",;
"FCI no faturamento de notas fiscais",;
"FCI no faturamento de notas fiscais",;
"FCI no faturamento de notas fiscais",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_FCIMI","C",;
"Utilizado para indicar os códigos",;
"Utilizado para indicar os códigos",;
"Utilizado para indicar os códigos",;
"de movimentos de requisição serão ",;
"de movimentos de requisição serão ",;
"de movimentos de requisição serão ",;
"considerados no processamento da FCI",;
"considerados no processamento da FCI",;
"considerados no processamento da FCI",;
"RE1" ,;
"RE1" ,;
"RE1" ,;
"S","S"})

AADD(aSx6,{"  ","MV_FCIGTIN","C",;
"Indique qual campo da tabela SB1 sera" ,;
"Indique qual campo da tabela SB1 sera" ,;
"Indique qual campo da tabela SB1 sera" ,;
"utilizado para preenchimento do " ,;
"utilizado para preenchimento do " ,;
"utilizado para preenchimento do " ,;
"Codigo GTIN para o arquivo da FCI." ,;
"Codigo GTIN para o arquivo da FCI." ,;
"Codigo GTIN para o arquivo da FCI." ,;
"B1_CODBAR",;
"B1_CODBAR",;
"B1_CODBAR",;
"S","S"})

AADD(aSx6,{"  ","MV_FCICALC", "N" ,;
"Indique o método para cálculo e " ,;
"Indique o método para cálculo e " ,;
"Indique o método para cálculo e " ,;
"Apuração do Conteúdo de Importação." ,;
"Apuração do Conteúdo de Importação." ,;
"Apuração do Conteúdo de Importação." ,;
"" ,;
"" ,;
"" ,;
"2" ,;
"2" ,;
"2" ,;
"S","S" })  

AADD(aSx6,{"  ","MV_FCINWPR" , "C" ,;
"Indique as Unidades da Federacao que " ,;
"Indique as Unidades da Federacao que " ,;
"Indique as Unidades da Federacao que " ,;
"devem realizar os calculos de Parcela" ,;
"devem realizar os calculos de Parcela" ,;
"devem realizar os calculos de Parcela" ,;
"Importada para Produtos Novos" ,;
"Importada para Produtos Novos" ,;
"Importada para Produtos Novos" ,;
"SP" ,;
"SP" ,;
"SP" ,;
"S","S" })

AADD(aSx6 , {"  ", "MV_FCIPRV" , "N" ,;
"Indique como sera apurado o valor estimado " ,;
"Indique como sera apurado o valor estimado " ,;
"Indique como sera apurado o valor estimado " ,;
"de venda de novos produtos. 1=B1_PRV1;" ,;
"de venda de novos produtos. 1=B1_PRV1;" ,;
"de venda de novos produtos. 1=B1_PRV1;" ,;
"2=B5_FCIPRV; 3=BZ_FCIPRV" ,;
"2=B5_FCIPRV; 3=BZ_FCIPRV" ,;
"2=B5_FCIPRV; 3=BZ_FCIPRV" ,;
"1" ,;
"1" ,;
"1" ,;
"S","S" })

AADD(aSx6 , {"  ", "MV_FCICPY" , "L" ,;
"Indique na copia do pedido de venda, " ,;
"Indique na copia do pedido de venda, " ,;
"Indique na copia do pedido de venda, " ,;
"o conteudo do campo C6_FCICOD deve ser " ,;
"o conteudo do campo C6_FCICOD deve ser " ,;
"o conteudo do campo C6_FCICOD deve ser " ,;
"copiado .T. = Sim; .F. = Nao. " ,;
"copiado .T. = Sim; .F. = Nao. " ,;
"copiado .T. = Sim; .F. = Nao. " ,;
".F." ,;
".F." ,;
".F." ,;
"S","S" })   

AADD(aSx6,{"  ","MV_UFPAUTA","C",;
"Definir UFs, para quando valor da op. prop. prat.",;
"Definir UFs, para quando valor da op. prop. prat.",;
"Definir UFs, para quando valor da op. prop. prat.",;
"pelo rem.,com frete,seguro e imp.,seja superior",;
"pelo rem.,com frete,seguro e imp.,seja superior",;
"pelo rem.,com frete,seguro e imp.,seja superior",;
"a 75% do PMPF,sera util. o MVA para o cál. da ST.",;
"a 75% do PMPF,sera util. o MVA para o cál. da ST.",;
"a 75% do PMPF,sera util. o MVA para o cál. da ST.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{	"  ","MV_DESENV","C",;
"Configurações para processamento e calculo",;
"Configurações para processamento e calculo",;
"Configurações para processamento e calculo",;
"das operações enquadradas no Incentivo ",;
"das operações enquadradas no Incentivo ",;
"das operações enquadradas no Incentivo ",;
"Fiscal: Desenvolve / BA",;
"Fiscal: Desenvolve / BA",;
"Fiscal: Desenvolve / BA",;
"{}",;
"{}",;
"{}",;
"S","S"})

If BuscaParam("MV_DSVIC")
	RecLock("SX6")
	SX6->X6_DESCRIC   := "CFOP's que serão considerados como créditos "
	SX6->X6_DSCSPA    := "CFOP's que serão considerados como créditos "
	SX6->X6_DSCENG    := "CFOP's que serão considerados como créditos "
	SX6->X6_DESC1     := 'não vinculados ao Desenvolve. '
	SX6->X6_DSCSPA1   := 'não vinculados ao Desenvolve. '
	SX6->X6_DSCENG1   := 'não vinculados ao Desenvolve. '
	SX6->X6_DESC2     := ''
	SX6->X6_DSCSPA2   := ''
	SX6->X6_DSCENG2   := ''
	MsUnLock()
Else
	AADD(aSx6,{	"  ","MV_DSVIC","C",;
	"CFOP's que serão considerados como créditos ",;
	"CFOP's que serão considerados como créditos ",;
	"CFOP's que serão considerados como créditos ",;
	"não vinculados ao Desenvolve.",;
	"não vinculados ao Desenvolve.",;
	"não vinculados ao Desenvolve.",;
	"",;
	"",;
	"",;
	"",;
	"",;
	"",;
	"S","S"})
Endif

If BuscaParam("MV_DSVEC")
	RecLock("SX6")
	SX6->X6_DESCRIC   := "CFOP's que serão considerados como débitos "
	SX6->X6_DSCSPA    := "CFOP's que serão considerados como débitos "
	SX6->X6_DSCENG    := "CFOP's que serão considerados como débitos "
	SX6->X6_DESC1     := 'não vinculados ao Desenvolve.'
	SX6->X6_DSCSPA1   := 'não vinculados ao Desenvolve. '
	SX6->X6_DSCENG1   := 'não vinculados ao Desenvolve. '
	SX6->X6_DESC2     := ''
	SX6->X6_DSCSPA2   := ''
	SX6->X6_DSCENG2   := ''
	MsUnLock()
Else
	AADD(aSx6,{	"  ","MV_DSVEC","C",;
	"CFOP's que serão considerados como débitos ",;
	"CFOP's que serão considerados como débitos ",;
	"CFOP's que serão considerados como débitos ",;
	"não vinculados ao Desenvolve.",;
	"não vinculados ao Desenvolve.",;
	"não vinculados ao Desenvolve.",;
	"",;
	"",;
	"",;
	"",;
	"",;
	"",;
	"S","S"})
Endif

AADD(aSx6,{	"  ","MV_DSVIND","C",;
"CFOP’s considerados como industrialização",;
"CFOP’s considerados como industrialização",;
"CFOP’s considerados como industrialização",;
"de terceiros (cálculo do fator para ",;
"de terceiros (cálculo do fator para ",;
"de terceiros (cálculo do fator para ",;
"Desenvolve / BA)",;
"Desenvolve / BA)",;
"Desenvolve / BA)",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{	"  ","MV_INVEST","C",;
"Configurações para processamento e calculo",;
"Configurações para processamento e calculo",;
"Configurações para processamento e calculo",;
"das operações enquadradas no Incentivo ",;
"das operações enquadradas no Incentivo ",;
"das operações enquadradas no Incentivo ",;
"Fiscal: Invest /ES",;
"Fiscal: Invest /ES",;
"Fiscal: Invest /ES",;
"{}",;
"{}",;
"{}",;
"S","S"})

AADD(aSx6,{	"  ","MV_INVETES","C",;
"Relacao de Codigos de Tipos de Entrada e ",;
"Relacao de Codigos de Tipos de Entrada e ",;
"Relacao de Codigos de Tipos de Entrada e ",;
"Saida (TES) que serao considerados na",;
"Saida (TES) que serao considerados na",;
"Saida (TES) que serao considerados na",;
"proporcao para Reducao de Base de Calculo",;
"proporcao para Reducao de Base de Calculo",;
"proporcao para Reducao de Base de Calculo",;
"{}",;
"{}",;
"{}",;
"S","S"})

AADD(aSx6,{	"  ","MV_SPDTC95","C",;
"Preenchimento do campo complementar do " ,;
"Preenchimento do campo complementar do " ,;
"Preenchimento do campo complementar do " ,;
"codigo de observacao: 1 = SFT/CCE;     " ,;
"codigo de observacao: 1 = SFT/CCE;     " ,;
"codigo de observacao: 1 = SFT/CCE;     " ,;
"2 = CCE; 3 = SFT; 4 = vazio.           " ,;
"2 = CCE; 3 = SFT; 4 = vazio.           " ,;
"2 = CCE; 3 = SFT; 4 = vazio.           " ,;
"1" ,;
"1" ,;
"1" ,;
"S","S"})

If BuscaParam("MV_SFUFGNR")
	RecLock("SX6")
	SX6->X6_DESC2		:= "E116/E250 com a Classe de Vencimento."
	SX6->X6_DSCSPA2   := "E116/E250 com a Classe de Vencimento."
	SX6->X6_DSCENG2   := "E116/E250 com a Classe de Vencimento."
	MsUnLock()
Else
	AADD(aSx6,{"  ","MV_SFUFGNR","C",;
	"Indica as Unidades da Federacao que ",;
	"Indica as Unidades da Federacao que ",;
	"Indica as Unidades da Federacao que ",;
	"devem gerar o campo 05-COD_REC do registro",;
	"devem gerar o campo 05-COD_REC do registro",;
	"devem gerar o campo 05-COD_REC do registro",;
	"E116/E250 com a Classe de Vencimento.",;
	"E116/E250 com a Classe de Vencimento.",;
	"E116/E250 com a Classe de Vencimento.",;
	"",;
	"",;
	"",;
	"S","S"})
Endif	

AADD(aSx6,{"  ","MV_DIFALIQ","N",;
"Informe a aliquota especifica a ser" ,;
"Informe a aliquota especifica a ser",;
"Informe a aliquota especifica a ser",;
"utilizada no calculo do" ,;
"utilizada no calculo do" ,;
"utilizada no calculo do" ,;
"ICMS Complementar." ,;
"ICMS Complementar." ,;
"ICMS Complementar." ,;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_CDRETIR","C",;
"Campo da tabela SE1 (Contas a Receber) ",;
"Campo da tabela SE1 (Contas a Receber) ",;
"Campo da tabela SE1 (Contas a Receber) ",;
"para informar o Código de Retenção ",;
"para informar o Código de Retenção ",;
"para informar o Código de Retenção ",;
"do IR.",;
"do IR.",;
"do IR.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_CDRETCS","C",;
"Campo da tabela SE1 (Contas a Receber) ",;
"Campo da tabela SE1 (Contas a Receber) ",;
"Campo da tabela SE1 (Contas a Receber) ",;
"para informar o Código de Retenção ",;
"para informar o Código de Retenção ",;
"para informar o Código de Retenção ",;
"do CSLL.",;
"do CSLL.",;
"do CSLL.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_FISCPES","C",;
"Configurações para processamento e cálculo",;
"Configurações para processamento e cálculo",;
"Configurações para processamento e cálculo",;
"das operações enquadradas no Incentivo",;
"das operações enquadradas no Incentivo",;
"das operações enquadradas no Incentivo",;
"Fiscal: Termo de Acordo Cred.Pres./ES",;
"Fiscal: Termo de Acordo Cred.Pres./ES",;
"Fiscal: Termo de Acordo Cred.Pres./ES",;
"{}",;
"{}",;
"{}",;
"S","S"})

AADD(aSx6,{	"  ","MV_FISPRDC","C",;
"Configurações para processamento e calculo",;
"Configurações para processamento e calculo",;
"Configurações para processamento e calculo",;
"das operações enquadradas no Incentivo ",;
"das operações enquadradas no Incentivo ",;
"das operações enquadradas no Incentivo ",;
"Fiscal: Prodec / SC" ,;
"Fiscal: Prodec / SC" ,;
"Fiscal: Prodec / SC" ,;
"{}",;
"{}",;
"{}",;
"S","S"})

AADD(aSx6,{"","MV_REMASRJ","L",;
"Indica se irá processar informações do REMAS",;
"Indica se irá processar informações do REMAS",;
"Indica se irá processar informações do REMAS",;
"do município do Rio de Janeiro.                   ",;
"do município do Rio de Janeiro.                   ",;
"do município do Rio de Janeiro.                   ",;
"",;
"",;
"",;
"F",;
"F",;
"F",;
"S","S"})

AADD(aSx6,{"","MV_DESTENT","L",;
"Informe .T. para desconsiderar débitos de ICMS ST ",;
"Informe .T. para desconsiderar débitos de ICMS ST ",;
"Informe .T. para desconsiderar débitos de ICMS ST ",;
"das notas fiscais de entrada para geração da Guia ",;
"das notas fiscais de entrada para geração da Guia ",;
"das notas fiscais de entrada para geração da Guia ",;
"na apuração de ICMS.Válido para operações internas",;
"na apuração de ICMS.Válido para operações internas",;
"na apuração de ICMS.Válido para operações internas",;
"F",;
"F",;
"F",;
"S","S"})

AADD(aSx6,{"  ","MV_VEICICM","L",;
"Tratamento para cálculo da base ",;
"Tratamento para cálculo da base ",;
"Tratamento para cálculo da base ",;
"de ICMS para Veículos Usados. 	 ",;
"de ICMS para Veículos Usados. 	 ",;
"de ICMS para Veículos Usados. 	 ",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{	"  ","MV_UFIRCE","C",;
"Posição 1: Qtd máxima de UFIRCEs. ",;
"Posição 1: Qtd máxima de UFIRCEs. ",;
"Posição 1: Qtd máxima de UFIRCEs. ",;
"Posição 2: Valor unitário da UFIRCE. ",;
"Posição 2: Valor unitário da UFIRCE. ",;
"Posição 2: Valor unitário da UFIRCE. ",;
"Referente ao Estado do Ceará" ,;
"Referente ao Estado do Ceará" ,;
"Referente ao Estado do Ceará" ,;
"{500,3.0407}",;
"{500,3.0407}",;
"{500,3.0407}",;
"S","S"})

AADD(aSx6,{"  ","MV_FISFRAS" , "L",;
"Indica se utilizara a rastreabilidade no" ,;
"Indica se utilizara a rastreabilidade no" ,;
"Indica se utilizara a rastreabilidade no" ,;
"faturamento para preenchimento dos campos",;
"faturamento para preenchimento dos campos",;
"faturamento para preenchimento dos campos",;
"que necessitam desta funcionalidade" ,;
"que necessitam desta funcionalidade" ,;
"que necessitam desta funcionalidade" ,;
".T.",;
".T.",;
".T.",;
"S","S"})

AADD(aSx6,{"  ","MV_FISAUCF" , "L",;
"Habilita a classificação automática da " ,;
"Habilita a classificação automática da " ,;
"Habilita a classificação automática da " ,;
"origem para os produtos vendidos." ,;
"origem para os produtos vendidos." ,;
"origem para os produtos vendidos." ,;
"" ,;
"" ,;
"" ,;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_RESC6","C",;
"Informe o campo do arquivo SC6, ",;
"Informe o campo do arquivo SC6, ",;
"Informe o campo do arquivo SC6, ",;
"que irá receber o numero do ",;
"que irá receber o numero do ",;
"que irá receber o numero do ",;
"Registro de Exportação.",;
"Registro de Exportação.",;
"Registro de Exportação.",;
"",;
"",;
"",;
"S","S"})    

AADD(aSx6,{"  ","MV_INSCPAR","L",;
		"Informa se o Codigo do Participante ",;
		"Informa se o Codigo do Participante ",;
		"Informa se o Codigo do Participante ",;
		"deve ser gerado com a Inscrição Estadual. ",;
		"deve ser gerado com a Inscrição Estadual. ",;
		"deve ser gerado com a Inscrição Estadual.",;
		"Válido para o registro 0150 do Sped Fiscal.",;
		"Válido para o registro 0150 do Sped Fiscal.",;
		"Válido para o registro 0150 do Sped Fiscal.",;
		".F.",;
		".F.",;
		".F.",;
		"S","S"}) 
		
        
AADD(aSx6,{"  ","MV_RLCSPD","C",;
		"Relação dos Livros do Parâmetro MV_APUSEP ",;
		"Relação dos Livros do Parâmetro MV_APUSEP ",;
		"Relação dos Livros do Parâmetro MV_APUSEP ",;
		"com os livros do Sped Fiscal. Usado  ",;
		"com os livros do Sped Fiscal. Usado  ",;
		"com os livros do Sped Fiscal. Usado ",;
		"para gerar reg. 1900.",;
		"para gerar reg. 1900.",;
		"para gerar reg. 1900.",;
		"{{'','',''}, {'','',''}, {'','',''}}",;
		"{{'','',''}, {'','',''}, {'','',''}}",;
		"{{'','',''}, {'','',''}, {'','',''}}",;
		"S","S"}) 	
			

AADD(aSx6,{"  ","MV_DSPREIN" , "L",;
"Informa se o valor do frete, seguro e outras " ,;
"Informa se o valor do frete, seguro e outras " ,;
"Informa se o valor do frete, seguro e outras " ,;
"despesas integram a base de calculo do REINTEGRA." ,;
"despesas integram a base de calculo do REINTEGRA." ,;
"despesas integram a base de calculo do REINTEGRA." ,;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_MASKDEC" , "N",;
"Composicao da mascara (picture): 1-Tamanho do" ,;
"Composicao da mascara (picture): 1-Tamanho do" ,;
"Composicao da mascara (picture): 1-Tamanho do" ,;
"campo apenas;2-Tam.campo+decimal; 3-Tam.campo" ,;
"campo apenas;2-Tam.campo+decimal; 3-Tam.campo" ,;
"campo apenas;2-Tam.campo+decimal; 3-Tam.campo" ,;
"-decimal" ,;
"-decimal" ,;
"-decimal" ,;
"1" ,;
"1" ,;
"1" ,;
"S","S"})

AADD(aSx6,{"  ","MV_VALEXCL" ,"L",;
"Indica se deve ser levado o Valor " ,;
"Indica se deve ser levado o Valor " ,;
"Indica se deve ser levado o Valor " ,;
"da exclusao de Pis e Cofins, " ,;
"da exclusao de Pis e Cofins, " ,;
"da exclusao de Pis e Cofins, " ,;
"para o registro F550." ,;
"para o registro F550." ,;
"para o registro F550." ,;
"" ,"" ,"" ,"S","S"})

AADD(aSx6,{"  ","MV_GIAPR63","C",;
"Informa quais linhas da apuração de ICMS ",;
"Informa quais linhas da apuração de ICMS ",;
"Informa quais linhas da apuração de ICMS ",;
"serão desconsideradas na geração do reg. 63 ",;
"serão desconsideradas na geração do reg. 63 ",;
"serão desconsideradas na geração do reg. 63 ",;
"da GIA-PR.",;
"da GIA-PR.",;
"da GIA-PR.",;
"",;
"",;
"",;
"S","S"})     

AADD(aSx6,{"  ","MV_TRANSPC","N",;
"Define qual porcentagem aplicada no metodo PRL. ",;
"Define qual porcentagem aplicada no metodo PRL. ",;
"Define qual porcentagem aplicada no metodo PRL. ",;
"Relatório Transfer Pricing.",;
"Relatório Transfer Pricing.",;
"Relatório Transfer Pricing.",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_PISCOFP" , "L",;
"Define se será usada a segunda unidade de" ,;
"Define se será usada a segunda unidade de" ,;
"Define se será usada a segunda unidade de" ,;
"medida no cálculo do PIS/COFINS por Pauta" ,;
"medida no cálculo do PIS/COFINS por Pauta" ,;
"medida no cálculo do PIS/COFINS por Pauta" ,;
".F.=Primeira unidade - .T.=Segunda unidade" ,;
".F.=Primeira unidade - .T.=Segunda unidade" ,;
".F.=Primeira unidade - .T.=Segunda unidade" ,;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_IPI2UNI" , "L",;
"Define se será usada a segunda unidade de" ,;
"Define se será usada a segunda unidade de" ,;
"Define se será usada a segunda unidade de" ,;
"medida no cálculo do IPI por Pauta" ,;
"medida no cálculo do IPI por Pauta" ,;
"medida no cálculo do IPI por Pauta" ,;
".F.=Primeira unidade - .T.=Segunda unidade" ,;
".F.=Primeira unidade - .T.=Segunda unidade" ,;
".F.=Primeira unidade - .T.=Segunda unidade" ,;
".F.",;
".F.",;
".F.",;
"S","S"})
AADD(aSx6,{"  ","MV_FISXMVA" , "L" , ;
"Define a utilização da fórmula do MVA" ,;
"Define a utilização da fórmula do MVA" ,;
"Define a utilização da fórmula do MVA" ,;
"Ajustado automaticamente na emissão de" ,;
"Ajustado automaticamente na emissão de" ,;
"Ajustado automaticamente na emissão de" ,;
"documentos fiscais." ,;
"documentos fiscais." ,;
"documentos fiscais." ,;
".F.",;
".F.",;
".F.",;
"S","S"})   

AADD(aSx6,{"  ","MV_DTINISI","C",;
"Informa a data Inicial de uso do Sistema. ",;
"Informa a data Inicial de uso do Sistema. ",;
"Informa a data Inicial de uso do Sistema. ",;
"Utilizado na rotina Simples Nacional.",;
"Utilizado na rotina Simples Nacional.",;
"Utilizado na rotina Simples Nacional.",;
"",;
"",;
"",;
"",""})

AADD(aSx6,{"  ","MV_CFEMTRF","C",;
"Indica os CFOP’s que serão considerados" ,;
"Indica os CFOP’s que serão considerados" ,;
"Indica os CFOP’s que serão considerados" ,;
"como transferência na impressão da CFEM" ,;
"como transferência na impressão da CFEM" ,;
"como transferência na impressão da CFEM" ,;
"",;
"",;
"",;
"",""})

AADD(aSx6,{"  ","MV_CFEMENT","C",;
"Indica os CFOP’s que serão considerados" ,;
"Indica os CFOP’s que serão considerados" ,;
"Indica os CFOP’s que serão considerados" ,;
"para a impressao mesmo que esteja confi" ,;
"para a impressao mesmo que esteja confi" ,;
"para a impressao mesmo que esteja confi" ,;
"gurado para não gerar duplicata na TES." ,;
"gurado para não gerar duplicata na TES." ,;
"gurado para não gerar duplicata na TES." ,;
"",""})

AADD(aSx6,{"  ","MV_CFEMSAI","C",;
"Indica os CFOP’s que serão desconsiderados" ,;
"Indica os CFOP’s que serão desconsiderados" ,;
"Indica os CFOP’s que serão desconsiderados" ,;
"para a impressao mesmo que esteja configura" ,;
"para a impressao mesmo que esteja configura" ,;
"para a impressao mesmo que esteja configura" ,;
"do para gerar duplicata na TES." ,;
"do para gerar duplicata na TES." ,;
"do para gerar duplicata na TES." ,;
"",""})

AADD(aSx6,{"  ","MV_914ICM","L",;
"Indica se a MATR914 rotina de impressão do " ,;
"Indica se a MATR914 rotina de impressão do " ,;
"Indica se a MATR914 rotina de impressão do " ,;
"Registro de Apuração de ISS, mostrará " ,;
"Registro de Apuração de ISS, mostrará " ,;
"Registro de Apuração de ISS, mostrará " ,;
"também os registros com apuração de ICMS.",;
"também os registros com apuração de ICMS.",;
"também os registros com apuração de ICMS.",;
".F.",;
".F.",;
".F.",;
"S","S"})   

AADD(aSx6,{"  ","MV_VLCTBZL","C",;
"Indique os CFOP's que terão os seus" ,;
"Indique os CFOP's que terão os seus" ,;
"Indique os CFOP's que terão os seus" ,;
"Valores Contábeis Zerados no Livros de" ,;
"Valores Contábeis Zerados no Livros de" ,;
"Valores Contábeis Zerados no Livros de" ,;
"Entrada/Saída. Ex.:1117/2117/5117/6117",;
"Entrada/Saída. Ex.:1117/2117/5117/6117",;
"Entrada/Saída. Ex.:1117/2117/5117/6117",;
"",""})

AADD(aSx6,{"  ","MV_CMGIARS","C",;                                        
"Campo da tabela SA1 que indica" ,;
"Campo da tabela SA1 que indica" ,;
"Campo da tabela SA1 que indica" ,;
"o codigo do municipio do cliente," ,;
"o codigo do municipio do cliente," ,;
"o codigo do municipio do cliente," ,;
"utilizado na GIARS - Anexo XVI",;
"utilizado na GIARS - Anexo XVI",;
"utilizado na GIARS - Anexo XVI",;
"",""})  

AADD(aSx6,{"  ","MV_GIACHP","C",;                                      
"Informe a Carta de Habilitação" ,;
"Informe a Carta de Habilitação" ,;
"Informe a Carta de Habilitação" ,;
"de Patrocínio. Utilizado na GIARS," ,;
"de Patrocínio. Utilizado na GIARS," ,;
"de Patrocínio. Utilizado na GIARS," ,;
"Anexo III para Código 20.",;
"Anexo III para Código 20.",;
"Anexo III para Código 20.",;
"",""}) 

AADD(aSx6,{"  ","MV_RNDSEST","L",;                                      
"Informe o criterio de arredondamento do SEST/SENAR" ,;
"Informe el criterio de redondeo del SEST/SENAR" ,;
"Enter the round up criterion of SEST/SENAR" ,;
"As opcoes validas sao : .T. Arredonda e .F. Trunca" ,;
"Opciones validas son : .T. Redondea y .F. Recorta" ,;
"The valid options are: .T. Rounds up / .F. Cut off" ,;
".F.",;
".F.",;
".F.",;
"S","S"})      

AADD(aSx6,{"  ","MV_PARICMS" , "L",;
"Informe .T. para parcelar o valor do diferencial  ",;
"Informe .T. para parcelar o valor do diferencial  ",;
"Informe .T. para parcelar o valor do diferencial  ",;
"de aliquota de ICMS ref. a aquisicao de mercadoria",;
"de aliquota de ICMS ref. a aquisicao de mercadoria",;
"de aliquota de ICMS ref. a aquisicao de mercadoria",;
"para o ativo imobilizado conforme credito do CIAP.",;
"para o ativo imobilizado conforme credito do CIAP.",;
"para o ativo imobilizado conforme credito do CIAP.",;
".F.",;
".F.",;
".F.",;
"S","S"})                     

AADD(aSx6,{"  ","MV_ESTCRPR" , "L",;
"Informe .T. para calcular o Estorno do Credito ",;
"Informe .T. para calcular o Estorno do Credito ",;
"Informe .T. para calcular o Estorno do Credito ",;
"Presumido ou .F. para nao calcular.",;
"Presumido ou .F. para nao calcular.",;
"Presumido ou .F. para nao calcular.",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})             

AADD(aSx6,{"  ","MV_PZRECST" , "C",;
"Informe o periodo(Mes/Dia) para Vencimento da Guia ",;
"Informe o periodo(Mes/Dia) para Vencimento da Guia ",;
"Informe o periodo(Mes/Dia) para Vencimento da Guia ",;
"de ICMS-ST. Utilizado para produtos enquadrados no",;
"de ICMS-ST. Utilizado para produtos enquadrados no",;
"de ICMS-ST. Utilizado para produtos enquadrados no",;
"Decreto nº 59.967. Exemplo: {{02,31}}",;
"Decreto nº 59.967. Exemplo: {{02,31}}",;
"Decreto nº 59.967. Exemplo: {{02,31}}",;
"{{02,31}}",;
"{{02,31}}",;
"{{02,31}}",;
"S","S"})   

AADD(aSx6,{"  " , "MV_INOVSCH" , "C" ,;
"Informe o diretório que será utilizado (a partir do",;
"Informe o diretório que será utilizado (a partir do",;
"Informe o diretório que será utilizado (a partir do",;
"RootPath) para armazenar o Schema para validação",;
"RootPath) para armazenar o Schema para validação",;
"RootPath) para armazenar o Schema para validação",;
"do arquivo XML do Inovar Auto.",;
"do arquivo XML do Inovar Auto.",;
"do arquivo XML do Inovar Auto.",;
"Schemas\InovarAuto\",;
"Schemas\InovarAuto\",;
"Schemas\InovarAuto\",;
"S","S"})

AADD(aSx6,{"  " , "MV_INOVXSF" , "C" ,;
"Informe o nome do arquivo de Schema (.XSD) que será",;
"Informe o nome do arquivo de Schema (.XSD) que será",;
"Informe o nome do arquivo de Schema (.XSD) que será",;
"utilizado para validação do arquivo XML do",;
"utilizado para validação do arquivo XML do",;
"utilizado para validação do arquivo XML do",;
"Fornecedor do Inovar Auto (sem extensão).",;
"Fornecedor do Inovar Auto (sem extensão).",;
"Fornecedor do Inovar Auto (sem extensão).",;
"inovar_auto_forn",;
"inovar_auto_forn",;
"inovar_auto_forn",;
"S","S"}) 

AADD(aSx6,{"  " , "MV_INOVXSC" , "C" ,;
"Informe o nome do arquivo de Schema (.XSD)que será",;
"Informe o nome do arquivo de Schema (.XSD)que será",;
"Informe o nome do arquivo de Schema (.XSD)que será",;
"utilizado para validação do arquivo XML do",;
"utilizado para validação do arquivo XML do",;
"utilizado para validação do arquivo XML do",;
"Convite ao Fornecedor do Inovar Auto(sem extensao)",;
"Convite ao Fornecedor do Inovar Auto(sem extensao)",;
"Convite ao Fornecedor do Inovar Auto(sem extensao)",;
"inovar_auto_conv",;
"inovar_auto_conv",;
"inovar_auto_conv",;
"S","S"}) 

AADD(aSx6,{"  " , "MV_INOVXSA" , "C" ,;
"Informe o nome do arquivo de Schema (.XSD)que será",;
"Informe o nome do arquivo de Schema (.XSD)que será",;
"Informe o nome do arquivo de Schema (.XSD)que será",;
"utilizado para validação do arquivo XML do",;
"utilizado para validação do arquivo XML do",;
"utilizado para validação do arquivo XML do",;
"Aquisicao de Fornecedor Inovar Auto(sem extensao)",;
"Aquisicao de Fornecedor Inovar Auto(sem extensao)",;
"Aquisicao de Fornecedor Inovar Auto(sem extensao)",;
"inovar_auto_aquis",;
"inovar_auto_aquis",;
"inovar_auto_aquis",;
"S","S"}) 

AADD(aSx6,{"  ","MV_PROSTCE" , "N",;
"Informe 1 para utilizar as 14 primeiras posições ",;
"Informe 1 para utilizar as 14 primeiras posições ",;
"Informe 1 para utilizar as 14 primeiras posições ",;
"do Código do Produto. E informe 2 para utilizar as",;
"do Código do Produto. E informe 2 para utilizar as",;
"do Código do Produto. E informe 2 para utilizar as",;
"14 Ultimas posições do Códido do Produto.",;
"14 Ultimas posições do Códido do Produto.",;
"14 Ultimas posições do Códido do Produto.",;
"1",;
"1",;
"1",;
"S","S"})   
       
AADD(aSx6,{"  ","MV_RPCBIZF" , "L",;
"Indica se deve ser retirado da base de cálculo ",;
"Indica se deve ser retirado da base de cálculo  ",;
"Indica se deve ser retirado da base de cálculo  ",;
"do ICMS o desconto de PIS/Cofins para ZF Manaus.",;
"do ICMS o desconto de PIS/Cofins para ZF Manaus.",;
"do ICMS o desconto de PIS/Cofins para ZF Manaus.",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_RPCBIUF" , "C",;
"Define as UF que deve ser retirado da base de ",;
"Define as UF que deve ser retirado da base de ",;
"Define as UF que deve ser retirado da base de ",;
"calculo ICMS o desconto de PIS/Cofins para ZF ",;
"calculo ICMS o desconto de PIS/Cofins para ZF ",;
"calculo ICMS o desconto de PIS/Cofins para ZF ",;
"de Manaus.",;
"de Manaus.",;
"de Manaus.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_CODREC","C",;
		"Informar o código da receita referente à ",;
		"Informar o código da receita referente à ",;
		"Informar o código da receita referente à ",;
		"contribuição apurados no regime cumulativo",;
		"contribuição apurados no regime cumulativo",;
		"contribuição apurados no regime cumulativo",;
		" e nao cumulativo.   ",;
		" e nao cumulativo.   ",;
		" e nao cumulativo.   ",;
		"{'810902','691201','217201','585601'}",;
		"{'810902','691201','217201','585601'}",;
		"{'810902','691201','217201','585601'}",;
		"S","S"})     

AADD(aSx6,{"  ","MV_OTICLI","C",;
		"Informe a ordem de prioridade dos campos ",;
		"Informe a ordem de prioridade dos campos ",;
		"Informe a ordem de prioridade dos campos ",;
		"do cadastro de TES Inteligente nas ",;
		"do cadastro de TES Inteligente nas ",;
		"do cadastro de TES Inteligente nas ",;
		"operações vinculadas com Clientes",;
		"operações vinculadas com Clientes",;
		"operações vinculadas com Clientes",;
		"{1,2,3,4,5,6,7,8,9,10,11}",;
		"{1,2,3,4,5,6,7,8,9,10,11}",;
		"{1,2,3,4,5,6,7,8,9,10,11}",;
		"S","S"})  

AADD(aSx6,{"  ","MV_OTIFOR","C",;
		"Informe a ordem de prioridade dos campos ",;
		"Informe a ordem de prioridade dos campos ",;
		"Informe a ordem de prioridade dos campos ",;
		"do cadastro de TES Inteligente nas ",;
		"do cadastro de TES Inteligente nas ",;
		"do cadastro de TES Inteligente nas ",;
		"operações vinculadas com Fornecedores",;
		"operações vinculadas com Fornecedores",;
		"operações vinculadas com Fornecedores",;
		"{1,2,3,4,5,6,7,8,9}",;
		"{1,2,3,4,5,6,7,8,9}",;
		"{1,2,3,4,5,6,7,8,9}",;
		"S","S"})		

AADD(aSx6,{"  ","MV_STINTER" , "L",;
"Indica se deve ser demonstrado na Apuração de",;
"Indica se deve ser demonstrado na Apuração de",;
"Indica se deve ser demonstrado na Apuração de",;
"ICMS-ST apenas as Operações Internas.",;
"ICMS-ST apenas as Operações Internas.",;
"ICMS-ST apenas as Operações Internas.",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})   
            
AADD(aSx6,{"  ","MV_CDRCEC","C",;
		"Informar os Códigos de Receita a serem",;
		"Informar os Códigos de Receita a serem",;
		"Informar os Códigos de Receita a serem",;
		"considerados na Apuração da EFD Contribuições",;
		"considerados na Apuração da EFD Contribuições",;
		"considerados na Apuração da EFD Contribuições",;
		"para geração dos registros M205 e M605",;
		"para geração dos registros M205 e M605",;
		"para geração dos registros M205 e M605",;
		"{'','','',''}",;
		"{'','','',''}",;
		"{'','','',''}",;
		"S","S"})               
            
AADD(aSx6,{"  ","MV_CFOZER","C",;
"Indica quais CFOP não mostrar no resumo CFO matr930",;
"Indica quais CFOP não mostrar no resumo CFO matr930",;
"Indica quais CFOP não mostrar no resumo CFO matr930",;
"",;
"",;
"",;
"",;
"",;
"",;
"1904/2904/5415/5904/6904",;
"1904/2904/5415/5904/6904",;
"1904/2904/5415/5904/6904",;
"S","S"})
AADD(aSx6,{"  ","MV_PROTEGE","C",;
		"Natureza do Titulo do Fundo de Proteção ",;
		"Natureza do Titulo do Fundo de Proteção ",;
		"Natureza do Titulo do Fundo de Proteção ",;
		"Social de Goiás – PROTEGE.",;
		"Social de Goiás – PROTEGE.",;
		"Social de Goiás – PROTEGE.",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
"S","S"})
		
AADD(aSx6,{"  ","MV_A2INSRU" , "C",;  
"Indica o campo da tabela SA2 que contém o",;
"Indica o campo da tabela SA2 que contém o",;
"Indica o campo da tabela SA2 que contém o",;
"número da Inscrição do Produtor Rural",;
"número da Inscrição do Produtor Rural",;
"número da Inscrição do Produtor Rural",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_VAUT920","L",;
"Habilita(.T.) ou desabilita(.F.) a validação dos ",;
"Habilita(.T.) ou desabilita(.F.) a validação dos ",;
"Habilita(.T.) ou desabilita(.F.) a validação dos ",;
"campos ao executar a rotina MATA920 via rotina ",;
"campos ao executar a rotina MATA920 via rotina ",;
"campos ao executar a rotina MATA920 via rotina ",;
"automática.",;
"automática.",;
"automática.",;
".T.",;
".T.",;
".T.",;
"S","S"})  


AADD(aSx6,{"  ","MV_RG48001" , "C",;  
"CFOPs a serem considerados no Reg 48 da",;
"CFOPs a serem considerados no Reg 48 da",;
"",;
"DIMESC, com o Tipo 001.",;
"DIMESC, com o Tipo 001.",;
"DIMESC, com o Tipo 001.",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})


AADD(aSx6,{"  ","MV_RG48002" , "C",;  
"CFOPs a serem considerados no Reg 48 da",;
"CFOPs a serem considerados no Reg 48 da",;
"",;
"DIMESC, com o Tipo 002.",;
"DIMESC, com o Tipo 002.",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_RG48003" , "C",;  
"CFOPs a serem considerados no Reg 48 da",;
"CFOPs a serem considerados no Reg 48 da",;
"",;
"DIMESC, com o Tipo 003.",;
"DIMESC, com o Tipo 003.",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_RG48004" , "C",;  
"CFOPs a serem considerados no Reg 48 da",;
"CFOPs a serem considerados no Reg 48 da",;
"",;
"DIMESC, com o Tipo 004.",;
"DIMESC, com o Tipo 004.",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_RG48005" , "C",;  
"CFOPs a serem considerados no Reg 48 da",;
"CFOPs a serem considerados no Reg 48 da",;
"",;
"DIMESC, com o Tipo 005.",;
"DIMESC, com o Tipo 005.",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_RG48006" , "C",;  
"CFOPs a serem considerados no Reg 48 da",;
"CFOPs a serem considerados no Reg 48 da",;
"",;
"DIMESC, com o Tipo 006.",;
"DIMESC, com o Tipo 006.",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_RG48007" , "C",;  
"CFOPs a serem considerados no Reg 48 da",;
"CFOPs a serem considerados no Reg 48 da",;
"",;
"DIMESC, com o Tipo 007.",;
"DIMESC, com o Tipo 007.",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_RG48008" , "C",;  
"CFOPs a serem considerados no Reg 48 da",;
"CFOPs a serem considerados no Reg 48 da",;
"",;
"DIMESC, com o Tipo 008.",;
"DIMESC, com o Tipo 008.",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_RG48501" , "C",;  
"CFOPs a serem considerados no Reg 48 da",;
"CFOPs a serem considerados no Reg 48 da",;
"",;
"DIMESC, com o Tipo 501.",;
"DIMESC, com o Tipo 501.",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})


AADD(aSx6,{"  ","MV_RG48502" , "C",;  
"CFOPs a serem considerados no Reg 48 da",;
"CFOPs a serem considerados no Reg 48 da",;
"",;
"DIMESC, com o Tipo 502.",;
"DIMESC, com o Tipo 502.",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_DOTMNEM" , "C",;  
"Cód. Município Contribuinte – ",;
"",;
"",;
"DOT/GI-ICMS",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_SOLDT5" , "C",;  
"Campo da tabela DT5 contendo o ",;
"",;
"",;
"código+loja do solicitante da coleta ",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_D310MUN" , "C",;  
"Informar o campo da tabela SD2 que  ",;
"Informar o campo da tabela SD2 que  ",;
"Informar o campo da tabela SD2 que  ",;
"contém o código do município origem ",;
"contém o código do município origem ",;
"contém o código do município origem ",;
"do serviço apresentado Reg. D310.   ",;
"do serviço apresentado Reg. D310.   ",;
"do serviço apresentado Reg. D310.   ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_FPADISS" , "C",;  
"Fornecedor padrão a ser considerado  ",;
"Fornecedor padrão a ser considerado  ",;
"Fornecedor padrão a ser considerado  ",;
"na apuracao de ISS por municipio ",;
"na apuracao de ISS por municipio ",;
"na apuracao de ISS por municipio ",;
"caso não seja possivel obte-lo da tabela CE1.",;
"caso não seja possivel obte-lo da tabela CE1.",;
"caso não seja possivel obte-lo da tabela CE1.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_MUNICSC" , "C",;  
"Informe o código do Municipio",;
"Informe o código do Municipio",;
"Informe o código do Municipio",;
"utilizado no Reg. 48 da DIMESC.",;
"utilizado no Reg. 48 da DIMESC.",;
"utilizado no Reg. 48 da DIMESC.",;
"Apenas para Transportadoras.",;
"Apenas para Transportadoras.",;
"Apenas para Transportadoras.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_MUNDUE" , "C",;  
"Informe o campo para informar a ",;
"Informe o campo para informar a ",;
"Informe o campo para informar a ",;
"UF|Cód. Municipio que será utilizado .",;
"UF|Cód. Municipio que será utilizado ",;
"UF|Cód. Municipio que será utilizado ",;
"no Reg. 48 da DIMESC, para a tabela DUE",;
"no Reg. 48 da DIMESC, para a tabela DUE",;
"no Reg. 48 da DIMESC, para a tabela DUE",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_MUNDUL" , "C",;  
"Informe o campo para informar a ",;
"Informe o campo para informar a ",;
"UF|Cód. Municipio que será utilizado .",;
"UF|Cód. Municipio que será utilizado ",;
"UF|Cód. Municipio que será utilizado ",;
"no Reg. 48 da DIMESC, para a tabela DUL",;
"no Reg. 48 da DIMESC, para a tabela DUL",;
"no Reg. 48 da DIMESC, para a tabela DUL",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_REPFIS" , "C",;  
"Informe os CFOPs a serem considerados",;
"Informe os CFOPs a serem considerados",;
"Informe os CFOPs a serem considerados",;
"como 'Sem repercussão fiscal'.",;
"como 'Sem repercussão fiscal'.",;
"como 'Sem repercussão fiscal'.",;
"Utilizado na SEFII.",;
"Utilizado na SEFII.",;
"Utilizado na SEFII.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_SUBTBAS" , "C",;  
"Informe as NATUREZAS a serem consideradas",;
"Informe as NATUREZAS a serem consideradas",;
"Informe as NATUREZAS a serem consideradas",;
"a não abater na base do PIS/COFINS",;
"a não abater na base do PIS/COFINS",;
"a não abater na base do PIS/COFINS",;
"Utilizado na DACON.",;
"Utilizado na DACON.",;
"Utilizado na DACON.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_TITEXC","L",;
"Indica se os Titulos Excluídos serão considerados ",;
"Indica se os Titulos Excluídos serão considerados ",;
"Indica se os Titulos Excluídos serão considerados ",;
"na Instrução Normativa 86. 421CONTSE1 e 421CONTSE2. ",;
"na Instrução Normativa 86. 421CONTSE1 e 421CONTSE2. ",;
"na Instrução Normativa 86. 421CONTSE1 e 421CONTSE2. ",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_SPDFQTC","N",;
"Define a quantidade de Threads que são utilizadas ",;
"Define a quantidade de Threads que são utilizadas ",;
"Define a quantidade de Threads que são utilizadas ",;
"no processamento MultiThread da rotina SPED FISCAL",;
"no processamento MultiThread da rotina SPED FISCAL",;
"no processamento MultiThread da rotina SPED FISCAL",;
"para geração dos registros C460 e C470.",;
"para geração dos registros C460 e C470.",;
"para geração dos registros C460 e C470.",;
"10",;
"10",;
"10",;
"S","S"})

AADD(aSx6,{"  ","MV_PREFPIS" , "C",;  
"Informe o prefixo a ser utilizado",;
"Informe o prefixo a ser utilizado",;
"Informe o prefixo a ser utilizado",;
"em Titulos de PIS.Três posições.",;
"em Titulos de PIS.Três posições.",;
"em Titulos de PIS.Três posições.",;
"",;
"",;
"",;
"",""})

AADD(aSx6,{"  ","MV_PREFCOF" , "C",;  
"Informe o prefixo a ser utilizado",;
"Informe o prefixo a ser utilizado",;
"Informe o prefixo a ser utilizado",;
"em Titulos de COFINS.Três posições.",;
"em Titulos de COFINS.Três posições.",;
"em Titulos de COFINS.Três posições.",;
"",;
"",;
"",;
"",""})

AADD(aSx6,{"  ","MV_PAUTFOB" , "C",;  
"Informar campo especifico da tabela SB1 usado para",;
"Informar campo especifico da tabela SB1 usado para",;
"Informar campo especifico da tabela SB1 usado para",;
"calc. ICMS conforme Pauta para frete FOB.         ",;
"calc. ICMS conforme Pauta para frete FOB.         ",;
"calc. ICMS conforme Pauta para frete FOB.         ",;
"Em complemento ao campo Pauta ICMS (B1_INT_ICM).  ",;
"Em complemento ao campo Pauta ICMS (B1_INT_ICM).  ",;
"Em complemento ao campo Pauta ICMS (B1_INT_ICM).  ",;
"",""})
AADD(aSx6,{"  ","MV_REMVFUT","C",;
"Informar os CFOPs de Notas de Remessa",;
"Informar os CFOPs de Notas de Remessa",;
"Informar os CFOPs de Notas de Remessa",;
"originada de encomenda para entrega futura.",;
"originada de encomenda para entrega futura.",;
"originada de encomenda para entrega futura.",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"}) 

AADD(aSx6,{"  ","MV_TITSEP","L",;
"Informa de os títulos de Fecp referente a ",;
"Informa de os títulos de Fecp referente a ",;
"Informa de os títulos de Fecp referente a ",;
"Antecipação em Notas de Entrada devem ser gerados ",;
"Antecipação em Notas de Entrada devem ser gerados ",;
"Antecipação em Notas de Entrada devem ser gerados ",;
"separados do título referente ao ST.",;
"separados do título referente ao ST.",;
"separados do título referente ao ST.",;
".F.",;
".F.",;
".F.",;
"S","S"})  

AADD(aSx6,{"","MV_ENTETRB","L",;
"Indica se os percentuais da Lei 12.741 serão  ",;
"Indica se os percentuais da Lei 12.741 serão ",;
"Indica se os percentuais da Lei 12.741 serão ",;
"apresentados por ente de tributação (Federal / ",;
"apresentados por ente de tributação (Federal / ",;
"apresentados por ente de tributação (Federal / ",;
"Estadual ou Municipal). T= Sim; F= Não",;
"Estadual ou Municipal). T= Sim; F= Não",;
"Estadual ou Municipal). T= Sim; F= Não",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_ISSUB35","L",;
"Define se trata as notas substituidas de serviço",;
"Define se trata as notas substituidas de serviço",;
"Define se trata as notas substituidas de serviço",;
"no cotepe 35 ",;
"no cotepe 35 ",;
"no cotepe 35 ",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_PROIND","C",;
		"Relação dos Livros e Sub-Apurações ",;
		"Relação dos Livros e Sub-Apurações ",;
		"Relação dos Livros e Sub-Apurações ",;
		"Usado para o Bloco 8 - Prodepe SEFII.",;
		"Usado para o Bloco 8 - Prodepe SEFII.",;
		"Usado para o Bloco 8 - Prodepe SEFII.",;
		"Posição 1 - Livro / 2 - Sub-Apuração.",;
		"Posição 1 - Livro / 2 - Sub-Apuração.",;
		"Posição 1 - Livro / 2 - Sub-Apuração.",;
		"{{'',''}, {'',''}, {'',''}}",;
		"{{'',''}, {'',''}, {'',''}}",;
		"{{'',''}, {'',''}, {'',''}}",;
		"S","S"})
		
AADD(aSx6,{"","MV_NFCOMPL","L",;
"Imprime Notas Fiscais de Complemento ",;
"Imprime Notas Fiscais de Complemento ",;
"Imprime Notas Fiscais de Complemento ",;
"de ICMS e IPI ?",;
"de ICMS e IPI ?",;
"de ICMS e IPI ?",;
"",;
"",;
"",;
".T.",;
".T.",;
".T.",;
"S","S"})

AADD(aSx6,{"","MV_REDIMPO","L",;
"Indica se o calculo da base de ICMS considera",;
"Indica se o calculo da base de ICMS considera",;
"Indica se o calculo da base de ICMS considera",;
"a reducao de base nas notas de importacao.",;
"a reducao de base nas notas de importacao.",;
"a reducao de base nas notas de importacao.",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})
		
AADD(aSx6,{"","MV_B350CLL","L",;
"Gera Registro B350 a partir da rotina",;
"Gera Registro B350 a partir da rotina",;
"Gera Registro B350 a partir da rotina",;
"FISA093 ?",;
"FISA093 ?",;
"FISA093 ?",;
"",;
"",;
"",;
".F.",;
".F.",;
".F.",;
"S","S"})


AADD(aSx6,{"","MV_SCANC12","N",;
"Informar o percentual de Diesel  ",;
"Informar o percentual de Diesel  ",;
"Informar o percentual de Diesel  ",;
"(Campo 20 do registro tipo ",;
"(Campo 20 do registro tipo ",;
"(Campo 20 do registro tipo ",;
"40 do manual do SCANC.)",;
"40 do manual do SCANC.)",;
"40 do manual do SCANC.)",;
"",;
"",;
"",;
"S","S"})


AADD(aSx6,{"","MV_PROGASA","C",;
"Informar o código do produto Gasolina A ",;
"Informar o código do produto Gasolina A ",;
"Informar o código do produto Gasolina A ",;
"de acordo com a tabela 4.1 do ",;
"de acordo com a tabela 4.1 do ",;
"de acordo com a tabela 4.1 do ",;
"manual - Scanc.",;
"manual - Scanc.",;
"manual - Scanc.",;
"",;
"",;
"",;
"S","S"})


AADD(aSx6,{"","MV_PRODIE","C",;
"Informar o código do produto Diesel ",;
"Informar o código do produto Diesel ",;
"Informar o código do produto Diesel ",;
"de acordo com a tabela 4.1 do ",;
"de acordo com a tabela 4.1 do ",;
"de acordo com a tabela 4.1 do ",;
"manual - Scanc.",;
"manual - Scanc.",;
"manual - Scanc.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_SNEFCFO","L",;
"Aplica o tratamento do ajuste SINIEF 5/2009 para o",;
"Aplica o tratamento do ajuste SINIEF 5/2009 para o",;
"Aplica o tratamento do ajuste SINIEF 5/2009 para o",;
" CFOP 5667 Venda de Combustivel ou Lubrificante par",;
" CFOP 5667 Venda de Combustivel ou Lubrificante par",;
" CFOP 5667 Venda de Combustivel ou Lubrificante par",;
"a consumidor final (DEFAULT .F.)                   ",;
"a consumidor final (DEFAULT .F.)                   ",;
"a consumidor final (DEFAULT .F.)                   ",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"","MV_INVCFD1","C",;
"Informe os CFOP’s de entrada que não devem ser",;
"Informe os CFOP’s de entrada que não devem ser",;
"Informe os CFOP’s de entrada que não devem ser",;
"considerados na apuracão do Inovar Auto a",;
"considerados na apuracão do Inovar Auto a",;
"considerados na apuracão do Inovar Auto a",;
"separacao deve ser por apostrofo (‘) e virgula.   ",;
"separacao deve ser por apostrofo (‘) e virgula.   ",;
"separacao deve ser por apostrofo (‘) e virgula.   ",;
" ",;
" ",;
" ",;
"S","S"})

//-- Codigo Enquadramento Legal Apuracao Credito Acumulado ICMS / CAT207.
AADD(aSx6,{"","MV_ENQLEG","C",;
"Definir Código Enq. Legal para cada UF conforme ",;
"Definir Código Enq. Legal para cada UF conforme ",;
"Definir Código Enq. Legal para cada UF conforme ",;
"alíquota (estadual ou interestadual). ",;
"alíquota (estadual ou interestadual). ",;
"alíquota (estadual ou interestadual). ",;
"Exemplo de uso: SP01MG02RJ02 ",;
"Exemplo de uso: SP01MG02RJ02 ",;
"Exemplo de uso: SP01MG02RJ02 ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_CODRSEF","C",;
"Definir o(s) Código(s) de Retorno da NF-e",;
"Definir o(s) Código(s) de Retorno da NF-e",;
"Definir o(s) Código(s) de Retorno da NF-e",;
"que devem ser considerados na Apuração de ICMS.",;
"que devem ser considerados na Apuração de ICMS.",;
"que devem ser considerados na Apuração de ICMS.",;
"Ex: '100'",;
"Ex: '100'",;
"Ex: '100'",;
"'','100'",;
"'','100'",;
"'','100'",;
"S","S"})


AADD(aSx6,{"","MV_NCMNG","C",;
"Informar quais os NCMs não serão considerados ",;
"Informar quais os NCMs não serão considerados ",;
"Informar quais os NCMs não serão considerados ",;
"no arquivo magnético. ",;
"no arquivo magnético. ",;
"no arquivo magnético. ",;
"Separar por / (barra).",;
"Separar por / (barra).",;
"Separar por / (barra).",;
"",;
"",;
"",;
"S","S"})


AADD(aSx6,{"","MV_PRTYSER","C",;
"Informar a série que será considerada no  ",;
"Informar a série que será considerada no ",;
"Informar a série que será considerada no ",;
"arquivo magnético de Paraty. ",;
"arquivo magnético de Paraty. ",;
"arquivo magnético de Paraty.",;
" ",;
" ",;
" ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_ESTCIMP","L",;
"Informe .T. para calcular o Estorno do Credito de ",;
"Informe .T. para calcular o Estorno do Credito de ",;
"",;
"ICMS de importacao na apuracao.",;
"ICMS de importacao na apuracao.",;
"",;
" ",;
" ",;
" ",;
".F.",;
".F.",;
".F.",;
"S","S"})

If BuscaParam("MV_AGRPERC")
	RecLock("SX6")
	SX6->X6_DESCRIC	:= "Agrega percentual à Base do ICMS conf. a Região."
	SX6->X6_DESC1		:= "Região Norte, Nordeste e ES ou Região Sul e"
	SX6->X6_DESC2		:= "Sudeste Exceto ES ou Mercadoria Importada."
	SX6->X6_CONTEUDO	:= "{6.03,12.05,17.07}"
	MsUnLock()
Else
	AADD(aSx6,{"  ","MV_AGRPERC","C",;
		"Agrega percentual à Base do ICMS conf. a Região.",;
		"Agrega percentual à Base do ICMS conf. a Região.",;
		"Agrega percentual à Base do ICMS conf. a Região.",;
		"Região Norte, Nordeste e ES ou Região Sul e",;
		"Região Norte, Nordeste e ES ou Região Sul e",;
		"Região Norte, Nordeste e ES ou Região Sul e",;
		"Sudeste Exceto ES ou Mercadoria Importada.",;
		"Sudeste Exceto ES ou Mercadoria Importada.",;
		"Sudeste Exceto ES ou Mercadoria Importada.",;
		"{6.03,12.05,17.07}",;
		"{6.03,12.05,17.07}",;
		"{6.03,12.05,17.07}",;
		"S","S"})     
Endif

AADD(aSx6,{"  ","MV_MUNDMA","C",;
       "Array com os campos das tabelas SA1 e SA2",;
		"Array com os campos das tabelas SA1 e SA2",;
		"Array com os campos das tabelas SA1 e SA2",;
		"que contém o código do município do ",;
		"que contém o código do município do ",;
		"que contém o código do município do ",;
		"cliente / fornecedor.               ",;
		"cliente / fornecedor.               ",;
		"cliente / fornecedor.               ",;
		'{"SA1->A1_COD_MUN","SA2->A2_COD_MUN"}',;	
		'{"SA1->A1_COD_MUN","SA2->A2_COD_MUN"}',;
		'{"SA1->A1_COD_MUN","SA2->A2_COD_MUN"}',;
		"S","S"})
AADD(aSx6,{"","MV_MVAFRP","C",;
"Informe o campo referente ao ",;
"Informe o campo referente ao ",;
"Informe o campo referente ao ",;
"MVA de operação com Frete. Criado ",;
"MVA de operação com Frete. Criado ",;
"MVA de operação com Frete. Criado ",;
"no cadastro de Produto. Op. Saída",;
"no cadastro de Produto. Op. Saída",;
"no cadastro de Produto. Op. Saída",;
"","","","S","S"})

AADD(aSx6,{"","MV_MVAFRE","C",;
"Informe o campo referente ao ",;
"Informe o campo referente ao ",;
"Informe o campo referente ao ",;
"MVA de operação com Frete. Criado ",;
"MVA de operação com Frete. Criado ",;
"MVA de operação com Frete. Criado ",;
"na Exceção Fiscal.",;
"na Exceção Fiscal.",;
"na Exceção Fiscal.",;
"","","","S","S"})

AADD(aSx6,{"","MV_MVAFRU","C",;
"Informe o campo referente ao ",;
"Informe o campo referente ao ",;
"Informe o campo referente ao ",;
"MVA de operação com Frete. Criado ",;
"MVA de operação com Frete. Criado ",;
"MVA de operação com Frete. Criado ",;
"no cadastro de UFxUF",; 
"no cadastro de UFxUF",;
"no cadastro de UFxUF",;
"","","","S","S"})

AADD(aSx6,{"","MV_MVAFRC","C",;
"Informe o campo referente ao ",;
"Informe o campo referente ao ",;
"Informe o campo referente ao ",;
"MVA de operação com Frete. Criado ",;
"MVA de operação com Frete. Criado ",;
"MVA de operação com Frete. Criado ",;
"no cadastro de Produto. Op. Entrada",;
"no cadastro de Produto. Op. Entrada",;
"no cadastro de Produto. Op. Entrada",;
"","","","S","S"})

AADD(aSx6,{"","MV_ESPSERV","C",;
"Informar as Especies separadas por | ou \ que",;
"Informar as Especies separadas por | ou \ que",;
"Informar as Especies separadas por | ou \ que",;
"que serao desconsideradas quando o fornecedor",;
"que serao desconsideradas quando o fornecedor",;
"que serao desconsideradas quando o fornecedor",;
"for do mesmo municipio do contribuinte.",;
"for do mesmo municipio do contribuinte.",;
"for do mesmo municipio do contribuinte.",;
"RPS",;
"RPS",;
"RPS",;
"S","S"})

AADD(aSx6,{"","MV_EXTQTHR","N",;
"Quantidade de Threads que serão utilizadas no",;
"Cantidad de Threads que se utilizarán en el",;
"Amount of Threads that will be used on the",;
"extrator fiscal",;
"extractor fiscal",;
"tax extractor",;
"",;
"",;
"",;
"0",;
"0",;
"0",;
"S","S"})

AADD(aSx6,{"  ","MV_CSTORI","L",;
"Indica se irá considerar o CST informado  ",;
"Indica se irá considerar o CST informado  ",;
"Indica se irá considerar o CST informado  ",;
"no documento de origem (.T.) ou no ",;
"no documento de origem (.T.) ou no ",;
"no documento de origem (.T.) ou no ",;
"TES de devolução (.F.).",;
"TES de devolução (.F.).",;
"TES de devolução (.F.).",;
".T.",;
".T.",;
".T.",;
"S","S"})		

AADD(aSx6	,{"  ";
		 	,"MV_INTTAF";
		 	,"C";
		 	,"Habilita a Integração Nativa do Protheus para o ";
			,"Habilita a Integração Nativa do Protheus para o ";
			,"Habilita a Integração Nativa do Protheus para o ";
			,"modulo SIGATAF. Valores validos (S - Habilita,  ";
			,"modulo SIGATAF. Valores validos (S - Habilita,  ";
			,"modulo SIGATAF. Valores validos (S - Habilita,  ";
			,"N - Desabilita) ";
			,"N - Desabilita) ";
			,"N - Desabilita) ";
			,"N";
			,"N";
			,"N";
			,"S";
			,"S"})

AADD(aSx6	,{"  ";
		 	,"MV_SCANEP2";
		 	,"C";
		 	,"Campo da tabela DA3 a ser utilizado para";
			,"Campo da tabela DA3 a ser utilizado para";
			,"Campo da tabela DA3 a ser utilizado para";
			,"compor campo 15 - Segunda Placa no registro 40";
			,"compor campo 15 - Segunda Placa no registro 40";
			,"compor campo 15 - Segunda Placa no registro 40";
			,"para notas de entrada no arquivo SCANC";
			,"para notas de entrada no arquivo SCANC";
			,"para notas de entrada no arquivo SCANC";
			,"";
			,"";
			,"";
			,"S","S"})				


AADD(aSx6	,{"  ";
		 	,"MV_SCANEP3";
		 	,"C";
		 	,"Campo da tabela DA3 a ser utilizado para";
			,"Campo da tabela DA3 a ser utilizado para";
			,"Campo da tabela DA3 a ser utilizado para";
			,"compor campo 16 - Terceira Placa no registro 40";
			,"compor campo 16 - Terceira Placa no registro 40";
			,"compor campo 16 - Terceira Placa no registro 40";
			,"para notas de entrada no arquivo SCANC";
			,"para notas de entrada no arquivo SCANC";
			,"para notas de entrada no arquivo SCANC";
			,"";
			,"";
			,"";
			,"S","S"})


AADD(aSx6	,{"  ";
		 	,"MV_SCANSP1";
		 	,"C";
		 	,"Campo da tabela SC5 a ser utilizado para compor";
			,"Campo da tabela SC5 a ser utilizado para compor";
			,"Campo da tabela SC5 a ser utilizado para compor";
			,"campo 14 Primeira Placa no registro 40";
			,"campo 14 Primeira Placa no registro 40";
			,"campo 14 Primeira Placa no registro 40";
			,"para notas de entrada no arquivo SCANC";
			,"para notas de entrada no arquivo SCANC";
			,"para notas de entrada no arquivo SCANC";
			,"";
			,"";
			,"";
			,"S","S"})			

AADD(aSx6	,{"  ";
		 	,"MV_SCANSP2";
		 	,"C";
		 	,"Campo da tabela SC5 a ser utilizado para compor";
			,"Campo da tabela SC5 a ser utilizado para compor";
			,"Campo da tabela SC5 a ser utilizado para compor";
			,"campo 15 Segunda Placa no registro 40";
			,"campo 15 Segunda Placa no registro 40";
			,"campo 15 Segunda Placa no registro 40";
			,"para notas de entrada no arquivo SCANC";
			,"para notas de entrada no arquivo SCANC";
			,"para notas de entrada no arquivo SCANC";
			,"";
			,"";
			,"";
			,"S","S"})	
			
AADD(aSx6	,{"  ";
		 	,"MV_SCANSP3";
		 	,"C";
		 	,"Campo da tabela SC5 a ser utilizado para compor";
			,"Campo da tabela SC5 a ser utilizado para compor";
			,"Campo da tabela SC5 a ser utilizado para compor";
			,"campo 16 Terceira Placa no registro 40";
			,"campo 16 Terceira Placa no registro 40";
			,"campo 16 Terceira Placa no registro 40";
			,"para notas de entrada no arquivo SCANC";
			,"para notas de entrada no arquivo SCANC";
			,"para notas de entrada no arquivo SCANC";
			,"";
			,"";
			,"";
			,"S","S"})
			
aAdd(aSx6,{"  ","MV_FCINTHD","N",;
"Quantidade de Threads que serão utilizadas no",;
"Quantidade de Threads que serão utilizadas no",;
"Quantidade de Threads que serão utilizadas no",;
"processamento da FCI.",;
"processamento da FCI.",;
"processamento da FCI.",;
"",;
"",;
"",;
"0",;
"0",;
"0",;
"S","S"})

aAdd(aSx6,{"  ","MV_FCITOUT","N",;
"Define TimeOut de cada Thread da ",;
"Define TimeOut de cada Thread da ",;
"Define TimeOut de cada Thread da ",;
"FCI. Informar em milissegundos.",;
"FCI. Informar em milissegundos.",;
"FCI. Informar em milissegundos.",;
"Default-190000000ms=52Hr",;
"Default-190000000ms=52Hr",;
"Default-190000000ms=52Hr",;
"190000000",;
"190000000",;
"190000000",;
"S","S"})	
			
AADD(aSx6	,{"  ";
		 	,"MV_PISIMP";
		 	,"C";
		 	,"Natureza para titulos referentes ao PIS";
			,"Naturaleza para Titulos relacionados al PIS";
			,"Class for bills related to PIS.";
			,"Importacao";
			,"";
			,"";
			,"";
			,"";
			,"";
			,"";
			,"";
			,"";
			,"S","S"})	
			
AADD(aSx6	,{"  ";
		 	,"MV_COFIMP";
		 	,"C";
		 	,"Natureza para titulos referentes ao COFINS";
			,"Naturaleza para Titulos relacionados al COFINS";
			,"Class for bills related to COFINS.";
			,"Importacao";
			,"";
			,"";
			,"";
			,"";
			,"";
			,"";
			,"";
			,"";
			,"S","S"})		
			
AADD(aSx6	,{"  ";
		 	,"MV_UFSTZF";
		 	,"C";
		 	,"Informe as UF's que não deverão fazer a soma do ";
			,"";
			,"";
			,"Desconto de PIS e COFINS da ZF na Base de ICMSST";
			,"";
			,"";
			,"";
			,"";
			,"";
			,"";
			,"";
			,"";
			,"S","S"})
			
AADD(aSx6	,{"  ";
		 	,"MV_R930SAT";
		 	,"L";
		 	,"Define se .T.,imprime a série CF-e SAT na ";
			,"";
			,"";
			,"coluna Série ou se .F., na coluna Observações";
			,"";
			,"";
			,"";
			,"";
			,"";
			,".F.";
			,".F.";
			,".F.";
			,"S","S"})			
			
AADD(aSx6,{"  ","MV_ISSZERO","L",;
"Indica se irá levar valor zero Para NFSe",;
"Indica se irá levar valor zero Para NFSe",;
"Indica se irá levar valor zero Para NFSe",;
"quando Natureza da Operação imune, isento",;
"quando Natureza da Operação imune, isento",;
"quando Natureza da Operação imune, isento",;
"ou por Exigibilidade suspensa",;
"ou por Exigibilidade suspensa",;
"ou por Exigibilidade suspensa",;
".F.",".F.",".F.","S","S"})	

//Paramatro criado com o conteudo F para atender ao legado do sistema pois na 
//implementação apenas era verificado o fornecedor de origem.
AADD(aSx6	,{"  ";
		 	,"MV_M116FOR";
		 	,"L";
		 	,"Define a origem dos impostos para gerar a nota de";
			,"";
			,"";
			,"conhecimento de frete T=fornecedor do frete ,";
			,"";
			,"";
			,"F= fornecedor da nota de origem.";
			,"";
			,"";
			,".F.";
			,".F.";
			,".F.";
			,"S","S"})		

AADD(aSx6,{"  ","MV_CPRBNF","L",;
"Define se a CPRB deverá ser calculada através do ",;
"Define se a CPRB deverá ser calculada através do ",;
"Define se a CPRB deverá ser calculada através do ",;
"Documento Fiscal. (.T. calcula .F. não calcula)",;
"Documento Fiscal. (.T. calcula .F. não calcula)",;
"Documento Fiscal. (.T. calcula .F. não calcula)",;
"","","","","","","S","S"})

AADD(aSx6,{"  ","MV_CPRBATV","C",;
"Indica qual o código de Atividade da CPRB deverá",;
"Indica qual o código de Atividade da CPRB deverá",;
"Indica qual o código de Atividade da CPRB deverá",;
"ser utilizado no hipótese da desoneração por CNAE.",;
"ser utilizado no hipótese da desoneração por CNAE.",;
"ser utilizado no hipótese da desoneração por CNAE.",;
"Caso não seja desonerado, deixar vazio.",;
"Caso não seja desonerado, deixar vazio.",;
"Caso não seja desonerado, deixar vazio.",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_NCMESTC","C",;
"Indica quais NCM's serão considerados no",;
"Indica quais NCM's serão considerados no",;
"Indica quais NCM's serão considerados no",;
"Estorno de Crédito. Ex.: '05040012','05040013'",;
"Estorno de Crédito. Ex.: '05040012','05040013'",;
"Estorno de Crédito. Ex.: '05040012','05040013'",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_PRETISS","L",;
"Indica se recolhimento do ISS pelo prestador ",;
"",;
"",;
"se inferior ao limite (MV_MRETISS) para ",;
"",;
"",;
"município de Porto Alegre/RS.",;
"",;
"",;
".F.",".F.",".F.","S","S"})
		
AADD(aSx6,{"  ","MV_PPDIFAL","C",;
"Informar ano, alíquota de destino e alíquota",;
"Informar ano, alíquota de destino e alíquota",;
"Informar ano, alíquota de destino e alíquota",;
"de origem para calculo do DIFAL para ",;
"de origem para calculo do DIFAL para ",;
"de origem para calculo do DIFAL para ",;
"atender a Emenda_Constitucional 87/2015.",;
"atender a Emenda_Constitucional 87/2015.",;
"atender a Emenda_Constitucional 87/2015.",;
'{{2016,40,60},{2017,60,40},{2018,80,20},{2019,100,0}}',;
'{{2016,40,60},{2017,60,40},{2018,80,20},{2019,100,0}}',;
'{{2016,40,60},{2017,60,40},{2018,80,20},{2019,100,0}}',;
"S","S"})	

AADD(aSx6,{"  ","MV_BASDUPL","L",;
"Define no Calculo do Diferencial de Aliquota ",;
"Define no Calculo do Diferencial de Aliquota ",;
"Define no Calculo do Diferencial de Aliquota ",;
"Base de Calculo Unica ou Utiliza Base do Destinatario",;
"Base de Calculo Unica ou Utiliza Base do Destinatario",;
"Base de Calculo Unica ou Utiliza Base do Destinatario",;
"Diferente. (.T. Diferente - .F. Unica)",;
"Diferente. (.T. Diferente - .F. Unica)",;
"Diferente. (.T. Diferente - .F. Unica)",;
".F.",;
".F.",;
".F.",;
"S","S"})	
		
AADD(aSx6,{"  ","MV_SOMAGNR","C",;
"Define UFs que Guia de recolhimento sera",;
"Define UFs que Guia de recolhimento sera",;
"Define UFs que Guia de recolhimento sera",;
"Somado Difal + FECP do estado de destino",;
"Somado Difal + FECP do estado de destino",;
"Somado Difal + FECP do estado de destino",;
"Separar UF por '/'",;
"Separar UF por '/'",;
"Separar UF por '/'",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_CSTPRES","C",;
"CST que sera escriturado no registro F100 para o",;
"CST que sera escriturado no registro F100 para o",;
"CST que sera escriturado no registro F100 para o",;
"calculo de credito presumido conforme lei 12.058/2",;
"calculo de credito presumido conforme lei 12.058/2",;
"calculo de credito presumido conforme lei 12.058/2",;
"",;
"",;
"",;
"62",;
"62",;
"62",;
"S","S"})

AADD(aSx6,{"  ","MV_ZRSTNEG","L",;
"Define se a base e a alíquota de ICMS-ST ",;
"Define se a base e a alíquota de ICMS-ST  ",;
"Define se a base e a alíquota de ICMS-ST  ",;
"também deverão ser zeradas quando o valor de ST ",;
"também deverão ser zeradas quando o valor de ST ",;
"também deverão ser zeradas quando o valor de ST ",;
"for negativo. (.T. Zera - .F. Não Zera) ",;
"for negativo. (.T. Zera - .F. Não Zera) ",;
"for negativo. (.T. Zera - .F. Não Zera) ",;
".T.",;
".T.",;
".T.",;
"S","S"})

AADD(aSx6,{"  ","MV_BASDENT","C",;
"Define UFs que terão calculo da base",;
"Define UFs que terão calculo da base",;
"Define UFs que terão calculo da base",;
"do destino em operações de Difal",;
"do destino em operações de Difal",;
"do destino em operações de Difal",;
"de entrada para contribuinte do ICMS",;
"de entrada para contribuinte do ICMS",;
"de entrada para contribuinte do ICMS",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_BASDANT","L",;
"Define se aplica cálculo da base do ICMS",;
"Define se aplica cálculo da base do ICMS",;
"Define se aplica cálculo da base do ICMS",;
"Do destino em operações de entrada para",;
"Do destino em operações de entrada para",;
"Do destino em operações de entrada para",;
"Contribuinte nas operações de Antecipação",;
"Contribuinte nas operações de Antecipação",;
"Contribuinte nas operações de Antecipação",;
".T.",;
".T.",;
".T.",;
"S","S"})

AADD(aSx6,{"  ","MV_BASDEGO","C",;
"Define UFs que terão calculo da base",;
"Define UFs que terão calculo da base",;
"Define UFs que terão calculo da base",;
"do destino em operações de entrada para",;
"do destino em operações de entrada para",;
"do destino em operações de entrada para",;
"contribuinte sem Subtrair ICMS",;
"contribuinte sem Subtrair ICMS",;
"contribuinte sem Subtrair ICMS",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_BASDSER","C",;
"Define UFs que terão cálculo da base",;
"Define UFs que terão cálculo da base",;
"Define UFs que terão cálculo da base",;
"do destino em operações de entrada para",;
"do destino em operações de entrada para",;
"do destino em operações de entrada para",;
"Port. SEFAZ SE 367/2016; Art. 22 e 23",;
"Port. SEFAZ SE 367/2016; Art. 22 e 23",;
"Port. SEFAZ SE 367/2016; Art. 22 e 23",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_BASDSSE","C",;
"Define UFs que terão cálculo da base",;
"Define UFs que terão cálculo da base",;
"Define UFs que terão cálculo da base",;
"do destino em operações de Saída para",;
"do destino em operações de Saída para",;
"do destino em operações de Saída para",;
"Port. SEFAZ SE 367/2016; Art. 22 e 23",;
"Port. SEFAZ SE 367/2016; Art. 22 e 23",;
"Port. SEFAZ SE 367/2016; Art. 22 e 23",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_DATAVNC","C",;
"Informar o número de dias úteis que será",;
"Informar o número de dias úteis que será",;
"Informar o número de dias úteis que será",;
"utilizado para buscar a Data valida de",;
"utilizado para buscar a Data valida de",;
"utilizado para buscar a Data valida de",;
"vencimento da GNRE de Difal e ICMS ST.",;
"vencimento da GNRE de Difal e ICMS ST.",;
"vencimento da GNRE de Difal e ICMS ST.",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_EFDELET","C",;
"Lista de CFOP's de aquisicao de energia eletrica ",;
"Lista de CFOP's de aquisicao de energia eletrica ",;
"Lista de CFOP's de aquisicao de energia eletrica ",;
"para revenda que devem ser considerados no       ",;
"para revenda que devem ser considerados no       ",;
"para revenda que devem ser considerados no       ",;
"registro C100 do ECF contribuicoes.              ",;
"registro C100 do ECF contribuicoes.              ",;
"registro C100 do ECF contribuicoes.              ",;
" ",;
" ",;
" ",;
"S","S"})	

AADD(aSx6,{"  ","MV_TPOIN86","C",;
"Informar o Conteúdo do campo E5_MOTBX que",;
"Informar o Conteúdo do campo E5_MOTBX que",;
"Informar o Conteúdo do campo E5_MOTBX que",;
"sera Convertido para 'B' (outras baixas)",;
"sera Convertido para 'B' (outras baixas)",;
"sera Convertido para 'B' (outras baixas)",;
"na instrução Normativa 86.",;
"na instrução Normativa 86.",;
"na instrução Normativa 86.",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_DTCOREC","D",;
"Informar a Data de Corte para considerar",;
"Informar a Data de Corte para considerar",;
"Informar a Data de Corte para considerar",;
"as Notas Fiscais de Entrada no estorno",;
"as Notas Fiscais de Entrada no estorno",;
"as Notas Fiscais de Entrada no estorno",;
"de Crédito. Ex: 20160101",;
"de Crédito. Ex: 20160101",;
"de Crédito. Ex: 20160101",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_ISSRETC","L",;
"Informar se responsabilidade de recolhimento",;
"Informar se responsabilidade de recolhimento",;
"Informar se responsabilidade de recolhimento",;
"do ISSQN dividida entre tomador e prestador",;
"do ISSQN dividida entre tomador e prestador",;
"do ISSQN dividida entre tomador e prestador",;
"do servico de construcao civil (cotepe 35).",;
"do servico de construcao civil (cotepe 35).",;
"do servico de construcao civil (cotepe 35).",;
".F.",".F.",".F.","S","S"})

AADD(aSx6,{"  ","MV_TXTH020","C",;
"Informe texto complementar para compor campo ",;
"Informe texto complementar para compor campo ",;
"Informe texto complementar para compor campo ",;
"09-TXT_COMPL do registro H010 quando existir",;
"09-TXT_COMPL do registro H010 quando existir",;
"09-TXT_COMPL do registro H010 quando existir",;
"Registro H020 correspondente",;
"Registro H020 correspondente",;
"Registro H020 correspondente",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_CFTR930","C",;
"Informar os CFOPs que deverao ser desconsiderados",;
"Informar os CFOPs que deverao ser desconsiderados",;
"Informar os CFOPs que deverao ser desconsiderados",;
"nos livros de entrada e saida - MATR930 - Exemplo",;
"nos livros de entrada e saida - MATR930 - Exemplo",;
"nos livros de entrada e saida - MATR930 - Exemplo",;
"de preenchimento: '1605', '5605'",;
"de preenchimento: '1605', '5605'",;
"de preenchimento: '1605', '5605'",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_C100CAN","L",;
"Controle para escrituracao ou nao de notas",;
"Controle para escrituracao ou nao de notas",;
"Controle para escrituracao ou nao de notas",;
"Canceladas, SITDOC 02 ou 03, no registro C100 do",;
"Canceladas, SITDOC 02 ou 03, no registro C100 do",;
"Canceladas, SITDOC 02 ou 03, no registro C100 do",;
"SPED Pis/Cof.  .T. escritura, .F. nao escritura.",;
"SPED Pis/Cof.  .T. escritura, .F. nao escritura.",;
"SPED Pis/Cof.  .T. escritura, .F. nao escritura.",;
".T.",".T.",".T.","S","S"})

AADD(aSx6,{"  ","MV_DESCPR","C",;
"Informe o campo que contem a desc.prod que devera",;
"Informe o campo que contem a desc.prod que devera",;
"Informe o campo que contem a desc.prod que devera",;
"constar no registro PR, quando MV_AGLUTPR=.T. e  ",;
"constar no registro PR, quando MV_AGLUTPR=.T. e  ",;
"constar no registro PR, quando MV_AGLUTPR=.T. e  ",;
"NCM iguais, porem B1_DESC diferentes no arq. mapas",;
"NCM iguais, porem B1_DESC diferentes no arq. mapas",;
"NCM iguais, porem B1_DESC diferentes no arq. mapas",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_AGR1900","L",;
"Apenas para tipo de doc. diferente de 01,1b,04,06,",;
"Apenas para tipo de doc. diferente de 01,1b,04,06,",;
"Apenas para tipo de doc. diferente de 01,1b,04,06,",;
"55 e 59. Se .T. agrupa por tipo de documento,",;
"55 e 59. Se .T. agrupa por tipo de documento,",;
"55 e 59. Se .T. agrupa por tipo de documento,",;
"não gerando os campos 09 ao 13 do registro 1900",;
"não gerando os campos 09 ao 13 do registro 1900",;
"não gerando os campos 09 ao 13 do registro 1900",;
".F.",".F.",".F.","S","S"})

AADD(aSx6,{"  ","MV_CPOMAPA","C",;
"Informe os campos da tabela SB5 que deverão conter",;
"Informe os campos da tabela SB5 que deverão conter",;
"Informe os campos da tabela SB5 que deverão conter",;
"Unid.Med, Fator Conv, Tp. Conv  que sera valida no",;
"Unid.Med, Fator Conv, Tp. Conv  que sera valida no",;
"Unid.Med, Fator Conv, Tp. Conv  que sera valida no",;
"Mapa Prod Quim Ex: B5_CONVMAP/B5_UNMAPA/B5_TCONVMA",;
"Mapa Prod Quim Ex: B5_CONVMAP/B5_UNMAPA/B5_TCONVMA",;
"Mapa Prod Quim Ex: B5_CONVMAP/B5_UNMAPA/B5_TCONVMA",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_ESTE310","C",;
"Define UFs que não serão apuradas",;
"Define UFs que não serão apuradas",;
"Define UFs que não serão apuradas",;
"na apuração de Difal",;
"na apuração de Difal",;
"na apuração de Difal",;
"UF do remetente",;
"UF do remetente",;
"UF do remetente",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"","MV_EMAILGN","C",;
"Informe email que será enviado  ",;
"Informe email que será enviado  ",;
"Informe email que será enviado  ",;
"na GNRE Web Service.  ",;
"na GNRE Web Service.  ",;
"na GNRE Web Service.  ",;
"",;
"",;
"",;
"","","","S","S"})

AADD(aSx6,{"","MV_AMBGNRE","C",;
"Ambiente de Transmissão  ",;
"Ambiente de Transmissão  ",;
"Ambiente de Transmissão  ",;
"GNRE WS. 1-Produção e ",;
"GNRE WS. 1-Produção e ",;
"GNRE WS. 1-Produção e  ",;
"2-Homologação.",;
"2-Homologação.",;
"2-Homologação.",;
"","","","S","S"})

AADD(aSx6,{"","MV_NWCODGN","C",;
"Novo código interno da   ",;
"Novo código interno da   ",;
"Novo código interno da   ",;
"GNRE WS. Informar o novo ",;
"GNRE WS. Informar o novo ",;
"GNRE WS. Informar o novo  ",;
" código + campo da SF6",;
" código + campo da SF6",;
" código + campo da SF6",;
"","","","S","S"})

AADD(aSx6,{"","MV_UFGNWS","C",;
"UF que contém tratamento ",;
"UF que contém tratamento ",;
"UF que contém tratamento ",;
"para transmissão da GNRE ",;
"para transmissão da GNRE ",;
"para transmissão da GNRE ",;
"via Web Service.          ",;
"via Web Service.          ",;
"via Web Service.          ",;
"AC/AL/AM/AP/BA/CE/DF/GO/MA/MG/MS/MT/PA/PB/PE/PI/PR/RJ/RN/RO/RR/RS/SC/SE/TO","","","S","S"})

AADD(aSx6,{"  ","MV_NCMCREP ","C",;
"NCM dos prod. agropec. utilizados c/ insumos na",;
"NCM dos prod. agropec. utilizados c/ insumos na",;
"NCM dos prod. agropec. utilizados c/ insumos na",;
"fabricacao de prod. destinado a alimentacao humana",;
"fabricacao de prod. destinado a alimentacao humana",;
"fabricacao de prod. destinado a alimentacao humana",;
"ou animal lei 12.058/2009. Vinculo com MV_NCMCPPC.",;
"ou animal lei 12.058/2009. Vinculo com MV_NCMCPPC.",;
"ou animal lei 12.058/2009. Vinculo com MV_NCMCPPC.",;
'{"10059010","10081090","23040090","23099090"}',;
'{"10059010","10081090","23040090","23099090"}',;
'{"10059010","10081090","23040090","23099090"}',;
"S","S"})

AADD(aSx6,{"  ","MV_RATAGRE ","L",;
"Indica se itens com F4_AGREG igual a Não",;
"Indica se itens com F4_AGREG igual a Não",;
"Indica se itens com F4_AGREG igual a Não",;
"serão desconsiderados no rateio de",;
"serão desconsiderados no rateio de",;
"serão desconsiderados no rateio de",;
"desconto, frete e despesas.",;
"desconto, frete e despesas.",;
"desconto, frete e despesas.",;
".F.",".F.",".F.","S","S"})

AADD(aSx6,{"  ","MV_IMANAT","C",;
"Indica a natureza para o tributo IMA ",;
"Indica a natureza para o tributo IMA ",;
"Indica a natureza para o tributo IMA ",;
"para o Estado do Mato Grosso. Ex.IMAMT",;
"para o Estado do Mato Grosso. Ex.IMAMT",;
"para o Estado do Mato Grosso. Ex.IMAMT",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_FASENAT","C",;
"Indica a natureza para o tributo FASE ",;
"Indica a natureza para o tributo FASE ",;
"Indica a natureza para o tributo FASE ",;
"para o Estado do Mato Grosso. Ex.FASEMT",;
"para o Estado do Mato Grosso. Ex.FASEMT",;
"para o Estado do Mato Grosso. Ex.FASEMT",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_FUNDNAT","C",;
"Indica a natureza para o tributo FUNDESA ",;
"Indica a natureza para o tributo FUNDESA ",;
"Indica a natureza para o tributo FUNDESA ",;
"para o Estado do Mato Grosso. Ex.FUNDESA",;
"para o Estado do Mato Grosso. Ex.FUNDESA",;
"para o Estado do Mato Grosso. Ex.FUNDESA",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_COOPERA","C",;
"Nome do campo da tabela SA1 que ira indicar se o",;
"Nome do campo da tabela SA1 que ira indicar se o",;
"Nome do campo da tabela SA1 que ira indicar se o",;
"cliente e cooperado ou nao. EX: A1_COOPERA",;
"cliente e cooperado ou nao. EX: A1_COOPERA",;
"cliente e cooperado ou nao. EX: A1_COOPERA",;
"",;
"",;
"",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_PRCMEDP","C",;
"Campo da tabela SC6 que sera utilizado como preco ",;
"Campo da tabela SC6 que sera utilizado como preco ",;
"Campo da tabela SC6 que sera utilizado como preco ",;
"medio ponderado do produto nas notas fiscais de ",;
"medio ponderado do produto nas notas fiscais de ",;
"medio ponderado do produto nas notas fiscais de ",;
"trans. que sera a base do ICMS ST Ex:C6_PRCMEDP ",;
"trans. que sera a base do ICMS ST Ex:C6_PRCMEDP ",;
"trans. que sera a base do ICMS ST Ex:C6_PRCMEDP ",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_CDIFBEN","L",;
"Indica se notas tipo B - Beneficiamento ",;
"Indica se notas tipo B - Beneficiamento ",;
"Indica se notas tipo B - Beneficiamento ",;
"e emissão própria deverão ser consideradas como  ",;
"e emissão própria deverão ser consideradas como  ",;
"e emissão própria deverão ser consideradas como  ",;
"crédito na apuração do DIFAL. ",;
"crédito na apuração do DIFAL. ",;
"crédito na apuração do DIFAL. ",;
".F.",".F.",".F.","S","S"})

AADD(aSx6,{"  ","MV_RECTRIM","C",;
"Informe os códigos de Retenção Trimestral. ",;
"Informe os códigos de Retenção Trimestral. ",;
"Informe os códigos de Retenção Trimestral. ",;
"Ex.: 0220,2089,2030,2110",;
"Ex.: 0220,2089,2030,2110",;
"Ex.: 0220,2089,2030,2110",;
"","","","","","","S","S"})

AADD(aSx6,{"  ","MV_UFBDST","C",;
"Informe os estados que devem ter base. ",;
"Informe os estados que devem ter base.  ",;
"Informe os estados que devem ter base.  ",;
"dupla de ST. Válido apenas quando a venda for ",;
"dupla de ST. Válido apenas quando a venda for ",;
"dupla de ST. Válido apenas quando a venda for ",;
"destinada a consumo e entre estados distintos",;
"destinada a consumo e entre estados distintos ",;
"destinada a consumo e entre estados distintos",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_UFBSTGO","C",;
"Informe os estados que devem ter base dupla de ST.",;
"Informe os estados que devem ter base dupla de ST.",;
"Informe os estados que devem ter base dupla de ST.",;
"Conforme art. 65 do RCTE/GO. Para Operações",;
"Conforme art. 65 do RCTE/GO. Para Operações",;
"Conforme art. 65 do RCTE/GO. Para Operações",;
"destinada a consumo e entre estados distintos",;
"destinada a consumo e entre estados distintos ",;
"destinada a consumo e entre estados distintos",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_UFSTALQ","C",;
"Define se cálculo de ICMS ST com base dupla",;
"Define se cálculo de ICMS ST com base dupla",;
"Define se cálculo de ICMS ST com base dupla",;
"será calculado entre diferença entre as",;
"será calculado entre diferença entre as",;
"será calculado entre diferença entre as",;
"Alíquotas ST e ICMS interestaduais",;
"Alíquotas ST e ICMS interestaduais",;
"Alíquotas ST e ICMS interestaduais",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_ANTICMS","L",;
"Indica se valor da antecipacao das operacoes ",;
"Indica se valor da antecipacao das operacoes ",;
"Indica se valor da antecipacao das operacoes ",;
"proprias sera deduzido no valor do ICMS ST   ",;
"proprias sera deduzido no valor do ICMS ST   ",;
"proprias sera deduzido no valor do ICMS ST   ",;
"subsequentes.",;
"subsequentes.",;
"subsequentes.",;
".F.",".F.",".F.","S","S"})

AADD(aSx6,{"  ","MV_CIAPVPA","C",;
"Informe o numero de parcela e valor. Caso o valor ",;
"Informe o numero de parcela e valor. Caso o valor ",;
"Informe o numero de parcela e valor. Caso o valor ",;
"da apropriacao CIAP seja de ate o preenchido sera ",;
"da apropriacao CIAP seja de ate o preenchido sera ",;
"da apropriacao CIAP seja de ate o preenchido sera ",;
"utilizado essa quantidade de parcela. Ex: {1,1000}",;
"utilizado essa quantidade de parcela. Ex: {1,1000}",;
"utilizado essa quantidade de parcela. Ex: {1,1000}",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_F130GRP","L",;
"Informe se deve ser aplicado agrupamento do ",;
"Informe se deve ser aplicado agrupamento do ",;
"Informe se deve ser aplicado agrupamento do ",;
"Registro F130",;
"Registro F130",;
"Registro F130",;
"",;
"",;
"",;
".F.",".F.",".F.","S","S"})

AADD(aSx6,{"","MV_DCODRSE","C",;
"Definir o(s) Código(s) de Retorno Denegado",;
"Definir o(s) Código(s) de Retorno Denegado",;
"Definir o(s) Código(s) de Retorno Denegado",;
"que não devem ser considerados na Apuração.",;
"que não devem ser considerados na Apuração.",;
"que não devem ser considerados na Apuração.",;
"Ex: '110'",;
"Ex: '110'",;
"Ex: '110'",;
"'110'",;
"'110'",;
"'110'",;
"S","S"})

AADD(aSx6,{"","MV_CRPRESC","C",;
"Contém as alíquotas para cálculo do DIAT-SC.",;
"Contém as alíquotas para cálculo do DIAT-SC.",;
"Contém as alíquotas para cálculo do DIAT-SC.",;
"Array Ex:{{7,74.286},{12,85}} Onde Primeira Pos.",;
"Array Ex:{{7,74.286},{12,85}} Onde Primeira Pos.",;
"Array Ex:{{7,74.286},{12,85}} Onde Primeira Pos.",;
"é a alíq. da operacão. Segun. perc. do DIATSC",;
"é a alíq. da operacão. Segun. perc. do DIATSC",;
"é a alíq. da operacão. Segun. perc. do DIATSC",;
"{{7,74.286},{12,85},{17,87.412},{4,55}}",;
"{{7,74.286},{12,85},{17,87.412},{4,55}}",;
"{{7,74.286},{12,85},{17,87.412},{4,55}}",;
"S","S"})

AADD(aSx6,{"","MV_ORIGNG","C",;
"Informar as origens de produtos que devem ser",;
"Informar as origens de produtos que devem ser",;
"Informar as origens de produtos que devem ser",;
"desconsiderados do arquivo magnético.",;
"desconsiderados do arquivo magnético.",;
"desconsiderados do arquivo magnético.",;
"Sem separador",;
"Sem separador",;
"Sem separador",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_PROPERC","C",;
"Define percentual de incentivo por livro",;
"Define percentual de incentivo por livro",;
"Define percentual de incentivo por livro",;
"do Prodepe para compor registro 8525.",;
"do Prodepe para compor registro 8525.",;
"do Prodepe para compor registro 8525.",;
"",;
"",;
"",;
"{{'',''}, {'',''}, {'',''}}",;
"{{'',''}, {'',''}, {'',''}}",;
"{{'',''}, {'',''}, {'',''}}",;
"S","S"}) 

AADD(aSx6,{"  ","MV_EISSXM","C",;
"Em conjunto com o parâmetro MV_ISSXMUN, define se ",;
"Em conjunto com o parâmetro MV_ISSXMUN, define se ",;
"Em conjunto com o parâmetro MV_ISSXMUN, define se ",;
"nas entradas o município a ser considerado é ",;
"nas entradas o município a ser considerado é ",;
"nas entradas o município a ser considerado é ",;
"sempre o do tomador. 1=Sim e 2=Não.",;
"sempre o do tomador. 1=Sim e 2=Não.",;
"sempre o do tomador. 1=Sim e 2=Não.",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_DBSTCLR","C",;
"Indica o tratamento para retirada do valor do icms ",;
"Indica o tratamento para retirada do valor do icms ",;
"Indica o tratamento para retirada do valor do icms ",;
"solidario na base do CSLL.",;
"solidario na base do CSLL.",;
"solidario na base do CSLL.",;
"",;
"",;
"",;
"","","","S","S"})

AADD(aSx6,{"  ","MV_TXPISST","N",;
"Define alíquota de PIS ",;
"Define alíquota de PIS ",;
"Define alíquota de PIS ",;
"Para operações de substituição  ",;
"Para operações de substituição  ",;
"Para operações de substituição  ",;
"Tributaria",;
"Tributaria",;
"Tributaria",;
"0",;
"0",;
"0",;
"S","S"})

AADD(aSx6,{"  ","MV_TXCOFST","N",;
"Define alíquota de COFINS ",;
"Define alíquota de COFINS ",;
"Define alíquota de COFINS ",;
"Para operações de substituição  ",;
"Para operações de substituição  ",;
"Para operações de substituição ",;
"Tributaria",;
"Tributaria",;
"Tributaria",;
"0",;
"0",;
"0",;
"S","S"})

AADD(aSx6,{"  ","MV_B1PISST","C",;
"Campo da tabela SB1 que indica Aliquota que será",;
"Campo da tabela SB1 que indica Aliquota que será",;
"Campo da tabela SB1 que indica Aliquota que será",;
"utilizado no cálculo da Substituição tributária de",;
"utilizado no cálculo da Substituição tributária de",;
"utilizado no cálculo da Substituição tributária de",;
"PIS para fab. de motocicletas e máq. agrícolas.",;
"PIS para fab. de motocicletas e máq. agrícolas.",;
"PIS para fab. de motocicletas e máq. agrícolas.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_B1COFST","C",;
"Campo da tabela SB1 que indica Aliquota que será",;
"Campo da tabela SB1 que indica Aliquota que será",;
"Campo da tabela SB1 que indica Aliquota que será",;
"utilizado no cálculo da Substituição tributária de",;
"utilizado no cálculo da Substituição tributária de",;
"utilizado no cálculo da Substituição tributária de",;
"COFINS para fab. de motocicletas e máq. agrícolas.",;
"COFINS para fab. de motocicletas e máq. agrícolas.",;
"COFINS para fab. de motocicletas e máq. agrícolas.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_CFOTES","C",;
"Define quais CFOPs não sofrerão tratamento ",;
"Define quais CFOPs não sofrerão tratamento ",;
"Define quais CFOPs não sofrerão tratamento ",;
"na função do MaFisCFO do MATXFIS. ",;
"na função do MaFisCFO do MATXFIS. ",;
"na função do MaFisCFO do MATXFIS. ",;
"Será considerado CFOP cadastrado no TES.",;
"Será considerado CFOP cadastrado no TES.",;
"Será considerado CFOP cadastrado no TES.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_CMPALIQ","L",;
"Define se calculo de ICMS Complementar",;
"Define se calculo de ICMS Complementar",;
"Define se calculo de ICMS Complementar",;
"sera calculado entre diferença entre as",;
"sera calculado entre diferença entre as",;
"sera calculado entre diferença entre as",;
"Aliquotas complementar e ICMS interestaduais",;
"Aliquotas complementar e ICMS interestaduais",;
"Aliquotas complementar e ICMS interestaduais",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_VLCTST","C",;
"CFOPs que devem ter o valor contabil escriturado",;
"CFOPs que devem ter o valor contabil escriturado",;
"CFOPs que devem ter o valor contabil escriturado",;
"no campo 'F' SUBSTITUICAO TRIBUTARIA dos itens",;
"no campo 'F' SUBSTITUICAO TRIBUTARIA dos itens",;
"no campo 'F' SUBSTITUICAO TRIBUTARIA dos itens",;
"4.1, 4.2, 11 e 12 do arquivo GIAMTO ",;
"4.1, 4.2, 11 e 12 do arquivo GIAMTO ",;
"4.1, 4.2, 11 e 12 do arquivo GIAMTO ",;
"1403/2403",;
"1403/2403",;
"1403/2403",;
"S","S"})

AADD(aSx6,{"  ","MV_UFECSEP	","C",;
"Apenas saidas. UFs destino com calculo de FECP-ST",;
"Apenas saidas. UFs destino com calculo de FECP-ST",;
"Apenas saidas. UFs destino com calculo de FECP-ST",;
"para a GNRE e título serem gerados separadamente",;
"para a GNRE e título serem gerados separadamente",;
"para a GNRE e título serem gerados separadamente",;
"da GNRE e título do ICMS-ST via apuração.",;
"da GNRE e título do ICMS-ST via apuração.",;
"da GNRE e título do ICMS-ST via apuração.",;
"MG|AL|CE|DF|ES|MA|MS|PB|PE|PI|SE|RS",;
"MG|AL|CE|DF|ES|MA|MS|PB|PE|PI|SE|RS",;
"MG|AL|CE|DF|ES|MA|MS|PB|PE|PI|SE|RS",;
"S","S"})

AADD(aSx6,{"  ","MV_UFICSEP","C",;
"Permite definir UF p/ total separado dos valores ",;
"Permite definir UF p/ total separado dos valores ",;
"Permite definir UF p/ total separado dos valores ",;
"de AMPARA e FECP para vendas dentro do estado/UF ",;
"de AMPARA e FECP para vendas dentro do estado/UF ",;
"de AMPARA e FECP para vendas dentro do estado/UF ",;
"na apuração e EFD ICMS.",;
"na apuração e EFD ICMS.",;
"na apuração e EFD ICMS.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_CODRESS","C",;
"Informe os Códigos de Lançamento referente ao",;
"Informe os Códigos de Lançamento referente ao",;
"Informe os Códigos de Lançamento referente ao",;
"Valor do Ressarcimento e Valor do Crédito",;
"Valor do Ressarcimento e Valor do Crédito",;
"Valor do Ressarcimento e Valor do Crédito",;
"","","",;
'{"SP10090719","SP10090721"}',;
'{"SP10090719","SP10090721"}',;
'{"SP10090719","SP10090721"}',;
"S","S"})

AADD(aSx6,{"  ","MV_DEVRESS","C",;
"Informe os Códigos de Lançamento referente a",;
"Informe os Códigos de Lançamento referente a",;
"Informe os Códigos de Lançamento referente a",;
"Devolução do Valor do Ressarcimento para ",;
"Devolução do Valor do Ressarcimento para ",;
"Devolução do Valor do Ressarcimento para ",;
"CAT158/2015 de São Paulo",;
"CAT158/2015 de São Paulo",;
"CAT158/2015 de São Paulo",;
'{"SP50000319"}',;
'{"SP50000319"}',;
'{"SP50000319"}',;
"S","S"})

AADD(aSx6,{"  ","MV_TPRESS","L",;
"Define o método de busca das notas de Entrada para",;
"Define o método de busca das notas de Entrada para",;
"Define o método de busca das notas de Entrada para",;
" CAT158.  (.F.)= Utiliza sempre ultima entrada",;
" CAT158.  (.F.)= Utiliza sempre ultima entrada",;
" CAT158.  (.F.)= Utiliza sempre ultima entrada",;
"(.T.) = Busca notas de entrada não utilizadas",;
"(.T.) = Busca notas de entrada não utilizadas",;
"(.T.) = Busca notas de entrada não utilizadas",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_GNFECP","C",;
"Informe o código de receita referente ",;
"Informe o código de receita referente ",;
"Informe o código de receita referente ",;
"ao FECP do ICMS ST, separado por barra '\' Ex:",;
"ao FECP do ICMS ST, separado por barra '\' Ex:",;
"ao FECP do ICMS ST, separado por barra '\' Ex:",;
"SP100129\RJ100130\PR10031",;
"SP100129\RJ100130\PR10031",;
"SP100129\RJ100130\PR10031",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_GERPROT","L",;
"Define o método de busca da alíquota do PROTEGE-GO",;
"Define o método de busca da alíquota do PROTEGE-GO",;
"Define o método de busca da alíquota do PROTEGE-GO",;
"Ex: .T. =(Alíquota definida por NF) ",;
"Ex: .T. =(Alíquota definida por NF) ",;
"Ex: .T. =(Alíquota definida por NF) ",;
".F. = (Alíquota definida pela apuração)  ",;
".F. = (Alíquota definida pela apuração)  ",;
".F. = (Alíquota definida pela apuração)  ",;
".F.",;
".F.",;
".F.",;
"S","S"})

AADD(aSx6,{"  ","MV_UFICDED	","C",;
"Permite definir UFs que possuem lancamentos de ",;
"Permite definir UFs que possuem lancamentos de ",;
"Permite definir UFs que possuem lancamentos de ",;
"estorno e nao deduz lancamentos debitos especiais",;
"estorno e nao deduz lancamentos debitos especiais",;
"estorno e nao deduz lancamentos debitos especiais",;
"de outros debitos na apuracao ICMS.",;
"de outros debitos na apuracao ICMS.",;
"de outros debitos na apuracao ICMS.",;
"MG|AL|CE|DF|ES|MA|MS|PB|PE|PI|SE|RS|AM|PA",;
"MG|AL|CE|DF|ES|MA|MS|PB|PE|PI|SE|RS|AM|PA",;
"MG|AL|CE|DF|ES|MA|MS|PB|PE|PI|SE|RS|AM|PA",;
"S","S"})


AADD(aSx6,{"  ","MV_FEEFRJ","C",;
		"Natureza do Titulo do FEEF-RJ. ",;
		"Natureza do Titulo do FEEF-RJ. ",;
		"Natureza do Titulo do FEEF-RJ. ",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
"S","S"})

AADD(aSx6,{"  ","MV_BASDPUF","C",;
"Define UFs que terão calculo da base",;
"Define UFs que terão calculo da base",;
"Define UFs que terão calculo da base",;
"do destino em operações de Difal",;
"do destino em operações de Difal",;
"do destino em operações de Difal",;
"de aquisicao de transporte.",;
"de aquisicao de transporte.",;
"de aquisicao de transporte.",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{"  ","MV_ICCODAJ","C",;
"Código de Ajuste de ICMS de Documentos Fiscais",;
"Código de Ajuste de ICMS de Documentos Fiscais",;  
"Código de Ajuste de ICMS de Documentos Fiscais",;
"cujo valor será desconsiderado na guia de Apuração do ICMS próprio",;
"cujo valor será desconsiderado na guia de Apuração do ICMS próprio",;
"cujo valor será desconsiderado na guia de Apuração do ICMS próprio",;
"e na guia de ICMS Complementar.",;
"e na guia de ICMS Complementar.",;
"e na guia de ICMS Complementar.",;
"MT40010404",;
"MT40010404",;
"MT40010404",;
"S","S"})

AADD(aSx6,{"  ","MV_IBGE886","L",;
"Indica se o arredondamento de ISS respeitará a ",;
"Indica se o arredondamento de ISS respeitará a ",;  
"Indica se o arredondamento de ISS respeitará a ",;
"resoluc. 886/66 do IBGE, sendo o numero 5 a ser ",;
"resoluc. 886/66 do IBGE, sendo o numero 5 a ser ",;
"resoluc. 886/66 do IBGE, sendo o numero 5 a ser ",;
"arredondado se o antecessor for impar.",;
"arredondado se o antecessor for impar.",;
"arredondado se o antecessor for impar.",;
".F.",;
".F.",;
".F.",;
"S","S"})

dbSelectArea("SX6")
dbSetOrder(1)
For nX:= 1 To Len(aSX6)
	If !Empty(aSX6[nX][2])
		
		If Empty(aSX6[nX,1])
			aSX6[nX,1]:=Space(FWGETTAMFILIAL) //Verifica o tamanho da Filial com 3 ou 7 digitos
		EndIf
		
		//Funcao FisSX6PFil() utilizada para criacao de parametros multi-filiais
		//Os parametros criados com esta caracteristica deverao ser declarados na variavel cParPFil
		If aSX6[nX,2] $ cParPFil
			FisSX6PFil(aSX6[nX],aEstrut,aSM0Aux,@aResumo)
		Else
			
			If !SX6->(dbSeek(aSX6[nX,1]+aSX6[nX,2]))
				RecLock("SX6",.T.)
				For nY:=1 To Len(aSX6[nX])
					If !Empty(FieldName(FieldPos(aEstrut[nY])))
						FieldPut(FieldPos(aEstrut[nY]),aSX6[nX,nY])
					EndIf
				Next nY
				dbCommit()
				MsUnLock()
				AAdd( aResumo[Len(aResumo)][7], aSX6[nX,2])	 //Atualiza informacoes para montagem do log de processamento:
			EndIf
		Endif
		
	EndIf
Next nX

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Termino das Alteracoes de SX6.")

Return


/*
±±³Fun‡…o    ³FISAtuSX7 ³ Autor ³ALexandre Inacio Lemes ³ Data ³10/08/2011³±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
*/
Function FISAtuSX7(oProcess, aResumo, lWizard, cLogName)
Local aSX7   := {}
Local aEstrut:= {}
Local aClient:= {}
Local cCampo := ""
Local nX     := 0
Local nY     := 0
Local nPos   := 0
DEFAULT lWizard	:= .F.

IF !lWizard
	oProcess:IncRegua2('Atualizando Gatilhos (SX7)' )
EndIF  

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
dbSelectArea("SX7")
dbSetOrder(1)

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Inicio das Alteracoes de SX7.")

If SX7->(dbSeek("FN_TIPO   002")) .And. Alltrim(SX7->X7_REGRA) == 'IIF(M->FN_TIPO==?N?, " ", M->FN_GUIAORI)'
	RecLock("SX7",.F.)
	SX7->X7_REGRA := 'IIF(M->FN_TIPO=="N"," ",M->FN_GUIAORI)'
	MsUnLock()
Endif
If SX7->(dbSeek("CDV_CODAJU001")) .And.;
	( Alltrim(SX7->X7_REGRA) <> 'M->CDV_DESCR :=CDY->CDY_DESCR')
	RecLock("SX7",.F.)
	SX7->X7_REGRA := 'M->CDV_DESCR :=CDY->CDY_DESCR'
	SX7->X7_ALIAS := 'CDY'
	SX7->X7_CHAVE := 'xFilial("CDY")+M->CDV_CODAJU'
	MsUnLock()
Endif
If SX7->(dbSeek("C6_TES    001")) .And.;
	( Alltrim(SX7->X7_REGRA) == 'IIF(GETMV("MV_ARQPROD")=="SBZ",SBZ->BZ_ORIGEM,SB1->B1_ORIGEM)+SF4->F4_SITTRIB' .Or.;
	Alltrim(SX7->X7_REGRA) == 'Subs(M->C6_CLASFIS,1,1)+SF4->F4_SITTRIB' )
	RecLock("SX7",.F.)
	SX7->X7_REGRA := 'CodSitTri()'
	MsUnLock()
Endif
If SX7->(dbSeek("C6_OPER   002")) .And.;
	( Alltrim(SX7->X7_REGRA) == 'IIF(GETMV("MV_ARQPROD")=="SBZ",SBZ->BZ_ORIGEM,SB1->B1_ORIGEM)+SF4->F4_SITTRIB' .Or.;
	Alltrim(SX7->X7_REGRA) == 'Subs(SB1->B1_ORIGEM,1,1)+SF4->F4_SITTRIB')
	RecLock("SX7",.F.)
	SX7->X7_REGRA := 'CodSitTri()'
	MsUnLock()
Endif
If SX7->(dbSeek("CF8_BASCOF002"))
	RecLock("SX7",.F.)
	SX7->(dbDelete())
	MsUnLock()
Endif
If SX7->(dbSeek("CF8_ALQCOF002"))
	RecLock("SX7",.F.)
	SX7->(dbDelete())
	MsUnLock()
Endif
If SX7->(dbSeek("C5_MUNPRES001"))  .AND. SX7->X7_REGRA <> '(xFilial("CC2")+M->C5_ESTPRES+M->C5_MUNPRES)'
	RecLock("SX7",.F.)
	SX7->(dbDelete())
	MsUnLock()
Endif 
If SX7->(dbSeek("F6_BANCO  001")) .And. !Alltrim(SX7->X7_CHAVE)=='xFilial("SA6")+M->F6_BANCO'
	RecLock("SX7",.F.)
	SX7->X7_SEEK := "S"
	SX7->X7_ALIAS := "SA6"
	SX7->X7_ORDEM := 1
	SX7->X7_CHAVE := 'xFilial("SA6")+M->F6_BANCO'
	MsUnLock()
Endif    
If SX7->(dbSeek("CF8_TNATRE001")) .And. AllTrim(SX7->X7_CHAVE)==""
	RecLock("SX7",.F.)
	SX7->X7_CHAVE := "CCZ_FILIAL+CCZ_TABELA+CCZ_COD+CCZ_GRUPO+DTOS(CCZ_DTFIM)" 
	MsUnlock()	
EndIf 
If SX7->(dbSeek("CF8_TNATRE002")) .And. AllTrim(SX7->X7_CHAVE)==""
	RecLock("SX7",.F.)
	SX7->X7_CHAVE := "CCZ_FILIAL+CCZ_TABELA+CCZ_COD+CCZ_GRUPO+DTOS(CCZ_DTFIM)" 
	MsUnlock()	
EndIf

If SX7->( dbSeek( "CFC_CODPRD001" ) )
	RecLock("SX7",.F.)
	SX7->X7_SEEK	:= "S"
	SX7->X7_ALIAS	:= "SB1"
	SX7->X7_CHAVE	:= "xFilial('SB1') + M->CFC_CODPRD" 
	MsUnlock()	
EndIf

If SX7->(dbSeek("F4_TNATREC003")) .And. (Alltrim(SX7->X7_REGRA) <> 'Iif(EMPTY(ALLTRIM(M->F4_TNATREC)),"",CCZ->CCZ_COD)' .Or. AllTrim(SX7->X7_CDOMIN) <> "F4_CNATREC")
	RecLock("SX7",.F.)
	SX7->X7_CDOMIN := "F4_CNATREC"
	SX7->X7_REGRA := 'Iif(EMPTY(ALLTRIM(M->F4_TNATREC)),"",CCZ->CCZ_COD)'
	MsUnLock()
Endif

If SX7->(dbSeek("D2_COD    003"))
	RecLock("SX7",.F.)
	SX7->X7_CONDIC := 'GETMV("MV_ARQPROP") == .T.'
	MsUnLock()
Endif

If SX7->(dbSeek("D2_COD    002"))
	RecLock("SX7",.F.)
	SX7->X7_CONDIC := 'GETMV("MV_ARQPROP") == .T.'
	MsUnLock()
Endif

AADD(aSX7,{"CE1_PROISS","001","SB1->B1_DESC","CE1_DESPRO","P","S","SB1",1,'xFilial("SB1")+M->CE1_PROISS',"S",""})
AADD(aSX7,{"CE1_CMUISS","001","CC2->CC2_MUN","CE1_MUNISS","P","S","CC2",1,'xFilial("CC2")+M->CE1_ESTISS+M->CE1_CMUISS',"S",""})
AADD(aSX7,{"CE1_FORISS","001","SA2->A2_LOJA","CE1_LOJISS","P","S","SA2",1,'xFilial("SA2")+M->CE1_FORISS+IIF(SA2->A2_COD==M->CE1_FORISS,SA2->A2_LOJA,"")',"S",""})
AADD(aSX7,{"CC7_CODLAN","001","M->CC7_DESCR:=CC6->CC6_DESCR","CC7_DESCR","P","S","CC6",1,'xFilial("CC6")+M->CC7_CODLAN',"S","!EMPTY(M->CC7_CODLAN)"})//->USASPED
AADD(aSX7,{"CC7_CODLAN","002","M->CC7_CLANAP:=' '","CC7_CLANAP","P","N","",0,"","S",""})
AADD(aSX7,{"CC7_CLANAP","001","M->CC7_DESCR:=CDO->CDO_DESCR","CC7_DESCR","P","S","CDO",1,'xFilial("CDO")+M->CC7_CLANAP',"S","!EMPTY(M->CC7_CLANAP)"})
AADD(aSX7,{"CC7_CLANAP","002","M->CC7_CODLAN:=' '","CC7_CODLAN","P","N","",0,"","S",""})
aAdd(aSX7,{"A1_COD_MUN","001","CC2->CC2_MUN","A1_MUN","P","S","CC2",1,"xFilial('CC2')+M->A1_EST+M->A1_COD_MUN","S",""})
aAdd(aSX7,{"A2_COD_MUN","001","CC2->CC2_MUN","A2_MUN","P","S","CC2",1,"xFilial('CC2')+M->A2_EST+M->A2_COD_MUN","S",""})
aAdd(aSX7,{"CDV_CODAJU","001","M->CDV_DESCR :=CDY->CDY_DESCR","CDV_DESCR","P","S","CDY",1,"xFilial('CDY')+M->CDV_CODAJU","S","!EMPTY(M->CDV_CODAJU)"})
AADD(aSX7,{"CD6_VALIQ" ,"001","(M->CD6_BCCIDE*(M->CD6_VALIQ/100))","CD6_VCIDE","P","N","",0,"","S",""})
aAdd(aSX7,{"A1_EST    ","001","CriaVar('A1_COD_MUN',.F.)","A1_COD_MUN","P","N","",0,"","S",""})
aAdd(aSX7,{"A2_EST    ","001","CriaVar('A2_COD_MUN',.F.)","A2_COD_MUN","P","N","",0,"","S",""})
aAdd(aSX7,{"D1_COD    ","002","A103CAT83()","D1_CODLAN","P","N","",0,"","S",""})
aAdd(aSX7,{"D1_TES    ","003","A103CAT83()","D1_CODLAN","P","N","",0,"","S",""})
aAdd(aSX7,{"D3_COD    ","001","A240CAT83()","D3_CODLAN","P","N","",0,"","S","IIF(IsInCallStack('MATA261'),.F.,.T.)"})
aAdd(aSX7,{"D3_TM     ","001","A240CAT83()","D1_CODLAN","P","N","",0,"","S",""})
aAdd(aSX7,{"D4_COD    ","001","A380CAT83()","D4_CODLAN","P","N","",0,"","S",""})
AADD(aSX7,{"C5_MUNPRES","001","CC2->CC2_MUN","C5_DESCMUN","P","S","CC2",1,'(xFilial("CC2")+M->C5_ESTPRES+M->C5_MUNPRES)',"S",""})
aAdd(aSX7,{"F7_TNATREC","001","CCZ->CCZ_GRUPO","F7_GRUPONC","P","N","CCZ",1,"","S",""})
aAdd(aSX7,{"F7_TNATREC","002","CCZ->CCZ_DTFIM","F7_DTFIMNT","P","N","CCZ",1,"","S",""})
aAdd(aSX7,{"F7_TNATREC","003","CCZ->CCZ_ALQPIS","F7_ALIQPIS","P","N","CCZ",1,"","S","!(GDFIELDGET('F7_TNATREC')$'4311')"})
aAdd(aSX7,{"F7_TNATREC","004","CCZ->CCZ_ALQCOF","F7_ALIQCOF","P","N","CCZ",1,"","S","!(GDFIELDGET('F7_TNATREC')$'4311')"})
aAdd(aSX7,{"F7_TNATREC","005","0"              ,"F7_VLR_PIS","P","N","CCZ",1,"","S","!(GDFIELDGET('F7_TNATREC')$'4311')"})
aAdd(aSX7,{"F7_TNATREC","006","0"              ,"F7_VLR_COF","P","N","CCZ",1,"","S","!(GDFIELDGET('F7_TNATREC')$'4311')"})
aAdd(aSX7,{"F7_TNATREC","007","CCZ->CCZ_ALQPIS","F7_VLR_PIS","P","N","CCZ",1,"","S","GDFIELDGET('F7_TNATREC')$'4311'"})
aAdd(aSX7,{"F7_TNATREC","008","CCZ->CCZ_ALQCOF","F7_VLR_COF","P","N","CCZ",1,"","S","GDFIELDGET('F7_TNATREC')$'4311'"})
aAdd(aSX7,{"F7_TNATREC","009","0"              ,"F7_ALIQPIS","P","N","CCZ",1,"","S","GDFIELDGET('F7_TNATREC')$'4311'"})
aAdd(aSX7,{"F7_TNATREC","010","0"              ,"F7_ALIQCOF","P","N","CCZ",1,"","S","GDFIELDGET('F7_TNATREC')$'4311'"})
aAdd(aSX7,{"F9_FORNECE","001","SA2->A2_LOJA","F9_LOJAFOR","P","S","SA2",1,"xFilial('SA2')+M->(F9_FORNECE)","S","EMPTY(M->(F9_LOJAFOR))"})
aAdd(aSX7,{"B1_TNATREC","001","CCZ->CCZ_GRUPO","B1_GRPNATRF","P","N","CCZ",1,"","S",""})
aAdd(aSX7,{"B1_TNATREC","002","CCZ->CCZ_DTFIM","B1_DTFIMNT","P","N","CCZ",1,"","S",""})
aAdd(aSX7,{"B1_TNATREC","003",'Iif(EMPTY(ALLTRIM(M->B1_TNATREC)),"",CCZ->CCZ_COD)',"B1_CNATREC","P","N","CCZ",1,"","S",""})
aAdd(aSX7,{"F4_TNATREC","001","CCZ->CCZ_GRUPO","F4_GRPNATRF","P","N","CCZ",1,"","S",""})
aAdd(aSX7,{"F4_TNATREC","002","CCZ->CCZ_DTFIM","F4_DTFIMNT","P","N","CCZ",1,"","S",""})
aAdd(aSX7,{"F4_TNATREC","003",'Iif(EMPTY(ALLTRIM(M->F4_TNATREC)),"",CCZ->CCZ_COD)',"F4_CNATREC","P","N","CCZ",1,"","S",""})
aAdd(aSX7,{"CF8_TNATRE","001","CCZ->CCZ_GRUPO","CF8_GRPNC","P","N","CCZ",1,"CCZ_FILIAL+CCZ_TABELA+CCZ_COD+CCZ_GRUPO+DTOS(CCZ_DTFIM)","S",""})
aAdd(aSX7,{"CF8_TNATRE","002","CCZ->CCZ_DTFIM","CF8_DTFIMN","P","N","CCZ",1,"CCZ_FILIAL+CCZ_TABELA+CCZ_COD+CCZ_GRUPO+DTOS(CCZ_DTFIM)","S",""})
aAdd(aSX7,{"CF8_TPREG","001","A048Trg(1)","CF8_ALQPIS","P","N","",1,"","S",""})
aAdd(aSX7,{"CF8_TPREG","002","A048Trg(2)","CF8_ALQCOF","P","N","",1,"","S",""})
aAdd(aSX7,{"CF8_VLOPER","001","A048Trg()","CF8_BASPIS","P","N","",1,"","S",""})
aAdd(aSX7,{"CF8_VLOPER","002","A048Trg()","CF8_BASCOF","P","N","",1,"","S",""})
aAdd(aSX7,{"CF8_ALQPIS","001","A048Trg()","CF8_VALPIS","P","N","",1,"","S",""})
aAdd(aSX7,{"CF8_ALQCOF","001","A048Trg()","CF8_VALCOF","P","N","",1,"","S",""})
aAdd(aSX7,{"CF8_BASPIS","001","A048Trg()","CF8_VALPIS","P","N","",1,"","S",""})
aAdd(aSX7,{"CF8_BASCOF","001","A048Trg()","CF8_VALCOF","P","N","",1,"","S",""})
aAdd(aSX7,{"CF8_INDOPE","001",'IIF(CF8_INDOPE $ "0","2","1")',"CF8_PART","P","N","",1,"","S",""})
aAdd(aSX7,{"CFC_CODPRD","001",'SB1->B1_DESC',"CFC_DESCR1","P","S","SB1",1,"xFilial('SB1') + M->CFC_CODPRD","S",""})
aAdd(aSX7,{"CF0_RECVLR","001","M->CF0_RECVLR","CF0_RECBAS","P","N","",1,"","S",""})
AADD(aSX7,{"CD5_CODEXP","001","SA2->A2_LOJA","CD5_LOJEXP","P","N","",0,"","S",""})
AADD(aSX7,{"CD5_CODFAB","001","SA2->A2_LOJA","CD5_LOJFAB","P","N","",0,"","S",""})
aAdd(aSX7,{"CF9_ALQCOF","001","M->CF9_VALCOF:=  (M->CF9_ALQCOF * M->CF9_BASMES)/100","CF9_VALCOF","P","N","",1,"","S",""})
aAdd(aSX7,{"CF9_ALQPIS","001","M->CF9_VALPIS := (M->CF9_ALQPIS * M->CF9_BASMES)/100","CF9_VALPIS","P","N","",1,"","S",""})
aAdd(aSX7,{"CF9_BASMES","001","M->CF9_VALPIS :=  (M->CF9_ALQPIS * M->CF9_BASMES)/100","CF9_VALPIS","P","N","",1,"","S",""})
aAdd(aSX7,{"CF9_BASMES","002","M->CF9_VALCOF:=  (M->CF9_ALQCOF * M->CF9_BASMES)/100","CF9_VALCOF","P","N","",1,"","S",""})
aAdd(aSX7,{"CF9_CODBCC","001","0.65","CF9_ALQPIS","P","N","",1,"","S",""})
aAdd(aSX7,{"CF9_CODBCC","002","3","CF9_ALQCOF","P","N","",1,"","S",""})
aAdd(aSX7,{"CF9_SCRED","001","M->CF9_BASCAL :=M->CF9_VLTEST - M->CF9_SCRED","CF9_BASCAL","P","N","",1,"","S",""})
aAdd(aSX7,{"CF9_SCRED","002","M->CF9_BASMES:= (M->CF9_VLTEST - M->CF9_SCRED)/12","CF9_BASMES","P","N","",1,"","S",""})
aAdd(aSX7,{"CF9_VLTEST","001","M->CF9_BASCAL :=M->CF9_VLTEST - M->CF9_SCRED","CF9_BASCAL","P","N","",1,"","S",""})
aAdd(aSX7,{"CF9_VLTEST","002","M->CF9_BASMES:= (M->CF9_VLTEST - M->CF9_SCRED)/12","CF9_BASMES","P","N","",1,"","S",""})
aAdd(aSX7,{"CDL_PRDORI","001","SD1->D1_ITEM","CDL_ITEORI","P","N","SD1",0,"","S",""})
aAdd(aSX7,{"CDL_PRODNF","001","SD2->D2_ITEM","CDL_ITEMNF","P","N","SD2",0,"","S",""})
AADD(aSX7,{"CE0_PROPRI","001","M->CE0_CODIGO:=Substr(M->CE0_CODIGO,2,6)+M->CE0_PROPRI","CE0_CODIGO","P","N","",0,"","S",""})
AADD(aSX7,{"CF6_ALQPIS","001","(M->CF6_BASPIS*(M->CF6_ALQPIS/100))","CF6_VALPIS","P","N","",0,"","S",""})
AADD(aSX7,{"CF6_ALQCOF","001","(M->CF6_BASCOF*(M->CF6_ALQCOF/100))","CF6_VALCOF","P","N","",0,"","S",""})
AADD(aSX7,{"CF6_BASPIS","001","(M->CF6_BASPIS*(M->CF6_ALQPIS/100))","CF6_VALPIS","P","N","",0,"","S",""})
AADD(aSX7,{"CF6_BASCOF","001","(M->CF6_BASCOF*(M->CF6_ALQCOF/100))","CF6_VALCOF","P","N","",0,"","S",""})
aAdd(aSX7,{"CGA_CODPRO","001","Iif( CGA_TPREG == '1' , SB1->B1_POSIPI , '' )","CGA_NCM","P","N","",0,"","S",""})
aAdd(aSX7,{"CGA_CODPRO","002","Iif( CGA_TPREG == '1' , SB1->B1_EX_NCM , '' )","CGA_EXNCM","P","N","",0,"","S",""})
aAdd(aSX7,{"CGA_CODPRO","003","Iif( CGA_TPREG == '2' , SB1->B1_CODISS , '' )","CGA_CODISS","P","N","",0,"","S",""})
aAdd(aSX7,{"CGA_UF","001",'CriaVar("CGA_CODMUN")',"CGA_CODMUN","P","N","",0,"","S",""})
aAdd(aSX7,{"CGA_TPREG","001",'CriaVar("CGA_NCM")',"CGA_NCM","P","N","",0,"","S",""})
aAdd(aSX7,{"CGA_TPREG","002",'CriaVar("CGA_EXNCM")',"CGA_EXNCM","P","N","",0,"","S",""})
aAdd(aSX7,{"CGA_TPREG","003",'CriaVar("CGA_CODISS")',"CGA_CODISS","P","N","",0,"","S",""})
aAdd(aSX7,{"CGA_TPREG","004",'CriaVar("CGA_CODPRO")',"CGA_CODPRO","P","N","",0,"","S",""})
aAdd(aSX7,{"CLI_CODMUN","001","CC2->CC2_MUN","CLI_MUNIC","P","S","CC2",1,"xFilial('CC2')+M->CLI_UF+M->CLI_CODMUN","S",""})
aAdd(aSX7,{"CLI_FORNEC","001","SA2->A2_NOME","CLI_NFORNE","P","N","SA2",1,"xFilial('SA2')+M->CLI_FORNEC+M->CLI_LOJAF","S",""})
aAdd(aSX7,{"CLI_FORNEC","002","SA2->A2_LOJA","CLI_LOJAF","P","N","SA2",0,"xFilial('SA2')+M->CLI_FORNEC+M->CLI_LOJAF","S",""})
aAdd(aSX7,{"CLL_CODCTA","001","CT1_DESC01","CLL_NCONTA","P","S","CT1",1,"xFilial('CT1')+M->CLL_CODCTA","S",""})
aAdd(aSX7,{"CLY_COD","001","SB1->B1_DESC","CLY_PRODUT","P","S","SB1",1,"xFilial('SB1')+M->CLY_COD","S",""})
aAdd(aSX7,{"F6_CODMUN","001","CC2->CC2_MUN","F6_MUN","P","S","CC2",1,"xFilial('CC2')+M->F6_EST+M->F6_CODMUN","S",""})
aAdd(aSX7,{"B1_GRPTI","001",'X5DESCRI()',"B1_GRPTIDC","P","S","SX5",1,'xFilial("SX5")+"ZV"+M->B1_GRPTI',"S",""})
aAdd(aSX7,{"FM_GRPTI  ","001",'X5DESCRI()',"FM_GRPTIDC","P","S","SX5",1,'xFilial("SX5")+"ZV"+M->FM_GRPTI',"S",""})
aAdd(aSX7,{"CC5_TIPO","001","Iif( CC5_TIPO == '5' , CC5->CC5_CONSUM , '' )","CC5_CONSUM","P","N","",0,"","S",""})

aAdd(aSX7,{"F09_UF","001","CriaVar('F09_CODIPM',.F.)","F09_CODIPM","P","N","",0,"","S",""})
aAdd(aSX7,{"F09_UF","002","CriaVar('F09_DSCIPM',.F.)","F09_DSCIPM","P","N","",0,"","S",""})
aAdd(aSX7,{"F09_CODIPM","001","CLN->CLN_DSCIPM","F09_DSCIPM","P","S","CLN",1,'XFILIAL("CLN")+M->F09_UF+M->F09_CODIPM',"S",""})

aAdd(aSX7,{"F0M_BASICM","001","(M->F0M_BASICM * (M->F0M_ALIQ/100))","F0M_VALICM","P","N","",0,'',"",""})
aAdd(aSX7,{"F0M_MVA","001","((M->F0M_VALCMD*(1+M->F0M_MVA))/M->F0M_QUANT)","F0M_BASICM","P","N","",0,'',"",""})
aAdd(aSX7,{"F0M_VALICM","001","(M->F0M_VALICM * M->F0M_QUANT)","F0M_TOTICM","P","N","",0,'',"",""})

aAdd(aSX7,{"F0W_VTOTAL","001","(M->F0W_VLTRIB / M->F0W_VTOTAL)","F0W_INDPAR","P","N","F0W",1,"xFilial('F0W')+F0W_CODIGO+DTOS(F0W_DTINI)+DTOS(F0W_DTFIM)","",""})

If SX7->( DbSeek( "A1_COD_MUN002" ) ) .And. SX7->X7_CDOMIN $ "A1_CODSIAF" .And. SX7->X7_PROPRI $ "S"
	RecLock("SX7",.F.)
	SX7->(dbDelete())
	MsUnLock()
Endif
If SX3->( FieldPos( "CC2->CC2_CDSIAF" ) ) > 0
	AADD(aSX7,{"A1_COD_MUN","002","CC2->CC2_CDSIAF","A1_CODSIAF","P","S","CC2",1,"xFilial('CC2')+M->A1_EST+M->A1_COD_MUN","S","IIF(TYPE('M->A1_CODSIAF')=='C',.T.,.F.)"})
Endif
If SX7->(dbSeek("A1_COD_MUN002")) .And. X7_ORDEM <> 1
	RecLock("SX7",.F.)
	SX7->X7_ORDEM := 1
	MsUnLock()
Endif
dbSelectArea("SX7")
dbSetOrder(1)
For nX:= 1 To Len(aSX7)
	If !Empty(aSX7[nX][1])
		If dbSeek(PADR(aSX7[nX,1],len(SX7->X7_CAMPO))+aSX7[nX,2]) .And. SX7->X7_PROPRI == "N"
			AADD(aClient,{SX7->X7_CAMPO,SX7->X7_SEQUENC,SX7->X7_REGRA,SX7->X7_CDOMIN,SX7->X7_TIPO,SX7->X7_SEEK,SX7->X7_ALIAS,SX7->X7_ORDEM,SX7->X7_CHAVE,SX7->X7_PROPRI,SX7->X7_CONDIC})
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			MsUnLock()
		EndIf
		If !dbSeek(PADR(aSX7[nX,1],len(SX7->X7_CAMPO))+aSX7[nX,2])
			RecLock("SX7",.T.)
			
			For nY:=1 To Len(aSX7[nX])
				If !Empty(FieldName(FieldPos(aEstrut[nY])))
					FieldPut(FieldPos(aEstrut[nY]),aSX7[nX,nY])
				EndIf
			Next nY
			dbCommit()
			MsUnLock()
			
			AAdd( aResumo[Len(aResumo)][8], aSX7[nX,1]+' - '+aSX7[nX,4])
			
			dbSelectArea("SX3")
			dbSetOrder(2)
			If MsSeek(aSX7[nX,1])
				RecLock("SX3")
				SX3->X3_TRIGGER := "S"
				dbCommit()
				MsUnLock()
			EndIf
			dbSelectArea("SX3")
			dbSetOrder(1)
		EndIf
	EndIf
	dbSelectArea("SX7")
Next nX
If Len(aClient) > 0
	SX7->(dbGoTop())
	While !SX7->(Eof())
		cCampo := SX7->X7_CAMPO
		While SX7->X7_CAMPO == cCampo .And. !SX7->(Eof())
			nPos := Val(SX7->X7_SEQUENC)
			dbSkip()
		EndDo
		nPos++
		For nX := 1 To Len(aClient)
			If aClient[nX,1] == cCampo
				aClient[nX,2] := StrZero(nPos,3)
				nPos++
			EndIf
		Next nX
		nPos := 0
	EndDo
	For nX:= 1 To Len(aClient)
		RecLock("SX7",.T.)
		For nY:=1 To Len(aClient[nX])
			If !Empty(FieldName(FieldPos(aEstrut[nY])))
				FieldPut(FieldPos(aEstrut[nY]),aClient[nX,nY])
			EndIf
		Next nY
		dbCommit()
		MsUnLock()
		
		dbSelectArea("SX3")
		dbSetOrder(2)
		If MsSeek(aClient[nX,1])
			RecLock("SX3")
			SX3->X3_TRIGGER := "S"
			dbCommit()
			MsUnLock()
		EndIf
		dbSelectArea("SX3")
		dbSetOrder(1)
		
		dbSelectArea("SX7")
		dbSetOrder(1)
		
	Next nX
EndIf

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Termino das Alteracoes de SX7.")

Return


/*
±±³Fun‡…o    ³FISAtuSXA ³ Autor ³ALexandre Inacio Lemes ³ Data ³10/08/2011³±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                 ³±±
*/
Function FISAtuSXA(oProcess, aResumo, lWizard, cLogName)
Local aSXA   := {}
Local aEstrut:= {}
Local nX     := 0
Local nY     := 0

DEFAULT lWizard	:= .F.
IF !lWizard
	oProcess:IncRegua2('Atualizando Folders (SXA)' )
EndIF   

aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
AADD(aSXA,{"CC2","1","Cadastrais","Cadastrais","Cadastrais","S"})
AADD(aSXA,{"CC2","2","Fiscal","Fiscal","Fiscal","S"})
AADD(aSXA,{"SBZ","2","Fiscal","Fiscal","Fiscal","S"})
AADD(aSXA,{"SN1","7","Fiscal","Fiscal","Fiscal","S"})

dbSelectArea("SXA")
dbSetOrder(1)

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Inicio das Alteracoes de SXA.")

If SXA->(dbSeek("CF8"+"1"))
	RecLock("SXA",.F.)
	SXA->(dbDelete())
	MsUnLock()
EndIf
If SXA->(dbSeek("CF8"+"2"))
	RecLock("SXA",.F.)
	SXA->(dbDelete())
	MsUnLock()
EndIf
For nX := 1 To Len(aSXA)
	If !Empty(aSXA[nX][1])
		If !dbSeek(aSXA[nX,1]+aSXA[nX,2])
			RecLock("SXA",.T.)
			For nY:=1 To Len(aSXA[nX])
				If !Empty(FieldName(FieldPos(aEstrut[nY])))
					FieldPut(FieldPos(aEstrut[nY]),aSXA[nX,nY])
				EndIf
			Next nY
			dbCommit()
			MsUnLock()
			AAdd( aResumo[Len(aResumo)][9], aSXA[nX,1] + ' - ' + aSXA[nX,3])
		EndIf
	EndIf
Next nX

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Termino das Alteracoes de SXA.")

Return(.T.)

/*
±±³Fun‡…o    ³FISAtuSXB ³ Autor ³ALexandre Inacio Lemes ³ Data ³10/08/2011³±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
*/
Function FISAtuSXB(oProcess, aResumo, lWizard, cLogName)
Local aSXB   	:= {}
Local aEstrut	:= {}
Local nX      	:= 0
Local nY      	:= 0
Local aAltXB	:= {}

DEFAULT lWizard	:= .F.

IF !lWizard
	oProcess:IncRegua2('Atualizando Consultas Padroes (SXB)' )
EndIF

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

//---------------------------------------- ATUALIZACOES/CORRECOES -------------------------------------------
dbselectarea("SXB")
SXB->(dbSetOrder(1))

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Inicio das Alteracoes de SXB.")

If SXB->(dbSeek("BENT"))
	While !SXB->(Eof()) .and. SXB->XB_ALIAS ="BENT"
		RecLock("SXB",.F.)
		SXB->(dbDelete())
		SXB->(MsUnLock())
		SXB->(dbSkip())
	EndDo
EndIf

aAltXB	:=		{	{	3	,	'CCZ'		,	'SXB->XB_ALIAS'	,	AvKey( 'CCZ'   , "XB_ALIAS" )	}	,;
					{	3	,	'CDY'		,	'SXB->XB_ALIAS'	,	AvKey( 'CDY'   , "XB_ALIAS" )	}	,;
					{	3	,	'CC8'		,	'SXB->XB_ALIAS'	,	AvKey( 'CC8'   , "XB_ALIAS" )	}	,;
					{	3	,	'CCQ'		,	'SXB->XB_ALIAS'	,	AvKey( 'CCQ'   , "XB_ALIAS" )	}	,;
					{	3	,	'SF6AP'		,	'SXB->XB_ALIAS'	,	AvKey( 'SF6AP' , "XB_ALIAS" )	}	,;
					{	3	,	'CC2SA1'	,	'SXB->XB_ALIAS'	,	AvKey( 'CC2SA1', "XB_ALIAS" )	}	,;
					{	3	,	'CC2SA2'	,	'SXB->XB_ALIAS'	,	AvKey( 'CC2SA2', "XB_ALIAS" )	}	,;
					{	3	,	'CDZ'		,	'SXB->XB_ALIAS'	,	AvKey( 'CDZ'   , "XB_ALIAS" )	}	,;
					{	4	,	'CC5   502'															}	,;
					{	4	,	'CC2SA1502'															}	,;
					{	4	,	'CC2SA2502'															}	,;
					{	4	,	'CC2SA4502'															}	,;
					{	3	,	'CODMUN'	,	'SXB->XB_ALIAS'	,	AvKey(	'CODMUN'	,	"XB_ALIAS"	)	}	}

XFisAltSX( 'SXB' , aAltXB )

Aadd(aSXB,{"CCZ","1","01","DB","Natureza Receita","Natureza Receita","Natureza Receita","CCZ"})
Aadd(aSXB,{"CCZ","2","01","01","CODIGO","CODIGO","CODIGO",""})
Aadd(aSXB,{"CCZ","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
Aadd(aSXB,{"CCZ","4","01","01","Tabela","Tabela","Tabela","CCZ_TABELA"})
Aadd(aSXB,{"CCZ","4","01","02","Codigo","Codigo","Codigo","CCZ_COD"})
Aadd(aSXB,{"CCZ","4","01","03","Grupo","Grupo","Group","CCZ_GRUPO"})
Aadd(aSXB,{"CCZ","4","01","04","Descricao","Descripcion","Description","CCZ_DESC"})
Aadd(aSXB,{"CCZ","4","01","05","Aliq.PIS","Aliq.PIS","Aliq.PIS","CCZ_ALQPIS"})
Aadd(aSXB,{"CCZ","4","01","06","Aliq.COF","Aliq.COF","Aliq.COF","CCZ_ALQCOF"})
Aadd(aSXB,{"CCZ","4","01","07","Dt.Fim","Dt.Fim","Dt.Fim","CCZ_DTFIM"})
Aadd(aSXB,{"CCZ","5","01","","","","","CCZ->CCZ_TABELA"})
Aadd(aSXB,{"CCZ","5","02","","","","","CCZ->CCZ_COD"})
If FindFunction("XFUNFiltNR")
	Aadd(aSXB,{"CCZ","5","03","","","","","CCZ->CCZ_GRUPO"})
	Aadd(aSXB,{"CCZ","5","04","","","","","CCZ->CCZ_DTFIM"})
	Aadd(aSXB,{"CCZ","6","01","","","","","@#XFUNFiltNR()"})
Endif
Aadd(aSXB,{"CDY","1","01","DB","Inf.Adic Apuracao","Inf.Adic Apuracao","Inf.Adic Apuracao","CDY"})
Aadd(aSXB,{"CDY","2","01","01","CODIGO","CODIGO","CODE",""})
Aadd(aSXB,{"CDY","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
Aadd(aSXB,{"CDY","4","01","01","CODIGO","CODIGO","CODE","CDY_CODAJU"})
Aadd(aSXB,{"CDY","4","01","02","DESCRICAO","DESCRIPCION","DESCRIPTION","CDY_DESCR"})
Aadd(aSXB,{"CDY","5","01","","","","","CDY->CDY_CODAJU"})
Aadd(aSXB,{"CC8","1","01","DB","AJUSTES APURACAO ICM","AJUSTES CALCULO ICM","ICMS CALC.ADJST.","CC8"})
Aadd(aSXB,{"CC8","2","01","02","CODIGO","CODIGO","CODE",""})
Aadd(aSXB,{"CC8","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"CC8","4","01","01","CODIGO","CODIGO","CODE","CC8_CODIGO"})
Aadd(aSXB,{"CC8","4","01","02","UF","UF","UF","CC8_UF"})
Aadd(aSXB,{"CC8","4","01","03","DESCRICAO","DESCRIPCION","DESCRIPTION","CC8_DESCR"})
Aadd(aSXB,{"CC8","5","01","","","","","CC8_CODIGO"})
Aadd(aSXB,{"CCQ","1","01","DB","Codigo Serviço","Codigo Serviço","Codigo Serviço","CCQ"})
Aadd(aSXB,{"CCQ","2","01","01","Cod. Servico","Cod. Servico","Cod. Servico",""})
Aadd(aSXB,{"CCQ","4","01","01","Cod. Servico","Cod. Servico","Cod. Servico","CCQ_CODIGO"})
Aadd(aSXB,{"CCQ","4","01","02","Desc. Serv.","Desc. Serv.","Desc. Serv.","CCQ_DESC"})
Aadd(aSXB,{"CCQ","5","01","","","","","CCQ->CCQ_CODIGO"})
Aadd(aSXB,{"SF6AP","1","01","DB","Guias Recolhim. Apur","Guias Recolhim. Apur","Guias Recolhim. Apur","SF6"})
Aadd(aSXB,{"SF6AP","2","01","01","Estado + Numero","Prov.imp.ret + Numer","State + Number",""})
Aadd(aSXB,{"SF6AP","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"SF6AP","4","01","01","Numero","Numero","Number","F6_NUMERO"})
Aadd(aSXB,{"SF6AP","4","01","02","Estado","Prov.Imp.Ret","State","F6_EST"})
Aadd(aSXB,{"SF6AP","4","01","03","Valor da GNR","Valor de GNR","GNR Value","F6_VALOR"})
Aadd(aSXB,{"SF6AP","4","01","04","Insc.Est.","Insc. Provi.","St. Reg. Nr.","F6_INSC"})
Aadd(aSXB,{"SF6AP","4","01","05","Mes ref.","Mes Referen.","Ref.Month","F6_MESREF"})
Aadd(aSXB,{"SF6AP","4","01","06","Ano de Ref.","Ano de Ref.","Ref.Year","F6_ANOREF"})
Aadd(aSXB,{"SF6AP","5","01","","","","","SF6->F6_NUMERO"})
Aadd(aSXB,{"SF6AP","5","02","","","","","SF6->F6_CLAVENC"})
Aadd(aSXB,{"CC1TIP","1","01","DB","Tipo de Vinculo","Tipo de Vinculo","Tipo de Vinculo","CC1"})
Aadd(aSXB,{"CC1TIP","2","01","01","Código","Código","Código","CC1"})
Aadd(aSXB,{"CC1TIP","3","01","01","Cadastra Novo","Cadastra Novo","Cadastra Novo","01"})
Aadd(aSXB,{"CC1TIP","4","01","01","Código","Código","Código","CC1_CODIGO"})
Aadd(aSXB,{"CC1TIP","4","01","02","Descrição","Descrição","Descrição","CC1_DESCRI"})
Aadd(aSXB,{"CC1TIP","5","01","","","","","CC1->CC1_CODIGO"})
Aadd(aSXB,{"CC2SA1","1","01","DB","Municipios clientes","Municipios clientes","Municipios clientes","CC2"})
Aadd(aSXB,{"CC2SA1","2","01","03","Codigo Ibge","Codigo Ibge","Codigo Ibge",""})
Aadd(aSXB,{"CC2SA1","4","01","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2SA1","4","01","02","Cod.IBGE","Cod.IBGE","Cod.IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2SA1","4","01","03","Municipio","Municipio","Municipio","CC2_MUN"})
Aadd(aSXB,{"CC2SA1","5","01","","","","","CC2->CC2_CODMUN"})
Aadd(aSXB,{"CC2SA1","6","01","","","","","CC2->CC2_EST==M->A1_EST"})
Aadd(aSXB,{"CC2SA1","1","02","DB","Municipios clientes","Municipios clientes","Municipios clientes","CC2"})
Aadd(aSXB,{"CC2SA1","2","02","01","Estado+cod.ibge","Estado+cod.ibge","Estado+cod.ibge",""})
Aadd(aSXB,{"CC2SA1","4","02","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2SA1","4","02","02","Cod.IBGE","Cod.IBGE","Cod.IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2SA1","4","02","03","Municipio","Municipio","Municipio","CC2_MUN"})
Aadd(aSXB,{"CC2SA1","5","02","","","","","CC2->CC2_CODMUN"})
Aadd(aSXB,{"CC2SA1","6","02","","","","","CC2->CC2_EST==M->A1_EST"})
Aadd(aSXB,{"CC2SA1","1","03","DB","Municipios clientes","Municipios clientes","Municipios clientes","CC2"})
Aadd(aSXB,{"CC2SA1","2","03","02","Municipio","Municipio","Municipio",""})
Aadd(aSXB,{"CC2SA1","4","03","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2SA1","4","03","02","Cod.IBGE","Cod.IBGE","Cod.IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2SA1","4","03","03","Municipio","Municipio","Municipio","CC2_MUN"})
Aadd(aSXB,{"CC2SA1","6","03","","","","","CC2->CC2_EST==M->A1_EST"})
Aadd(aSXB,{"CC2SA2","1","01","DB","Municipios Forneced.","Municipios Forneced.","Municipios Forneced.","CC2"})
Aadd(aSXB,{"CC2SA2","2","01","03","Codigo Ibge","Codigo Ibge","Codigo Ibge",""})
Aadd(aSXB,{"CC2SA2","4","01","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2SA2","4","01","02","Cod.IBGE","Cod.IBGE","Cod.IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2SA2","4","01","03","Municipio","Municipio","Municipio","CC2_MUN"})
Aadd(aSXB,{"CC2SA2","5","01","","","","","CC2->CC2_CODMUN"})
Aadd(aSXB,{"CC2SA2","6","01","","","","","CC2->CC2_EST==M->A2_EST"})
Aadd(aSXB,{"CC2SA2","1","02","DB","Municipios Forneced.","Municipios Forneced.","Municipios Forneced.","CC2"})
Aadd(aSXB,{"CC2SA2","2","02","01","Estado+cod.ibge","Estado+cod.ib","Estado+cod.ibge",""})
Aadd(aSXB,{"CC2SA2","4","02","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2SA2","4","02","02","Cod.IBGE","Cod.IBGE","Cod.IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2SA2","4","02","03","Municipio","Municipio","Municipio","CC2_MUN"})
Aadd(aSXB,{"CC2SA2","5","02","","","","","CC2->CC2_CODMUN"})
Aadd(aSXB,{"CC2SA2","6","02","","","","","CC2->CC2_EST==M->A2_EST"})
Aadd(aSXB,{"CC2SA2","1","03","DB","Municipios Forneced.","Municipios Forneced.","Municipios Forneced.","CC2"})
Aadd(aSXB,{"CC2SA2","2","03","02","Municipio","Municipio","Municipio",""})
Aadd(aSXB,{"CC2SA2","4","03","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2SA2","4","03","02","Cod.IBGE","Cod.IBGE","Cod.IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2SA2","4","03","03","Municipio","Municipio","Municipio","CC2_MUN"})
Aadd(aSXB,{"CC2SA2","6","03","","","","","CC2->CC2_EST==M->A2_EST"})
Aadd(aSXB,{"CDZ","1","01","DB","Cod.Lcto CAT83","Cod.Lcto CAT83","Cod.Lcto CAT83","CDZ"})
Aadd(aSXB,{"CDZ","2","01","01","Codigo","Codigo","Code",""})
Aadd(aSXB,{"CDZ","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"CDZ","4","01","01","Codigo","Codigo","Code","CDZ_CODLAN"})
Aadd(aSXB,{"CDZ","4","01","02","Descricao","Descripcion","Description","CDZ_DESCR"})
Aadd(aSXB,{"CDZ","4","02","03","Descricao","Descripcion","Description","CDZ_DESCR"})
Aadd(aSXB,{"CDZ","4","02","04","Codigo","Codigo","Code","CDZ_CODLAN"})
Aadd(aSXB,{"CDZ","5","01","","","","","CDZ->CDZ_CODLAN"})
Aadd(aSXB,{"CCV1","1","01","DB","Cod.Enq.Legal Cat83","Cod.Enq.Legal Cat83","Cod.Enq.Legal Cat83","CCV"})
Aadd(aSXB,{"CCV1","2","01","01","Codigo","Codigo","Codigo",""})
Aadd(aSXB,{"CCV1","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"CCV1","4","01","01","Cod.Legal","Cod.Legal","Cod.Legal","CCV_CODLEG"})
Aadd(aSXB,{"CCV1","4","01","02","Cod.Desc","Cod.Desc","Cod.Desc","CCV_CODDES"})
Aadd(aSXB,{"CCV1","4","01","03","Anexo","Anexo","Anexo","CCV_ANEXO"})
Aadd(aSXB,{"CCV1","4","01","04","Artigo","Artigo","Artigo","CCV_ARTIG"})
Aadd(aSXB,{"CCV1","4","01","05","Inciso","Inciso","Inciso","CCV_INCIS"})
Aadd(aSXB,{"CCV1","4","01","06","Alinea","Alinea","Alinea","CCV_ALIN"})
Aadd(aSXB,{"CCV1","4","01","07","Paragr.","Paragr.","Paragr.","CCV_PARAG"})
Aadd(aSXB,{"CCV1","4","01","08","Item","Item","Item","CCV_ITEM"})
Aadd(aSXB,{"CCV1","4","01","09","Letra","Letra","Letra","CCV_LETRA"})
Aadd(aSXB,{"CCV1","4","01","10","Observ.","Observ.","Observ.","CCV_OBSER"})
Aadd(aSXB,{"CCV1","5","01","","","","","CCV->CCV_CODLEG"})
Aadd(aSXB,{"CE7","1","01","DB","Códigos de Util.","Códigos de Util.","Códigos de Util.","CE7"})
Aadd(aSXB,{"CE7","2","01","01","Codigo","Codigo","Codigo",""})
Aadd(aSXB,{"CE7","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
Aadd(aSXB,{"CE7","4","01","01","Codigo","Codigo","Codigo","CE7_CODUTI"})
Aadd(aSXB,{"CE7","4","01","02","Descricao","Descricao","Descricao","CE7_DESCR"})
Aadd(aSXB,{"CE7","5","01","","","","","CE7->CE7_CODUTI"})
Aadd(aSXB,{"CD5","1","01","DB","Cod. Exportador","Cod. Exportador","Cod. Exportador","SA2"})
Aadd(aSXB,{"CD5","2","01","01","Codigo","Codigo","Codigo",""})
Aadd(aSXB,{"CD5","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
Aadd(aSXB,{"CD5","4","01","01","Codigo","Codigo","Codigo","SA2->A2_COD"})
Aadd(aSXB,{"CD5","4","01","02","Nome","Nome","Nome","SA2->A2_NOME"})
Aadd(aSXB,{"CD5","5","01","","","","","SA2->A2_COD"})
Aadd(aSXB,{"AF82","1","01","DB","Projeto x Cliente","Projeto x Cliente","Projeto x Cliente","AF8"})
Aadd(aSXB,{"AF82","2","01","01","Projeto + Descricao","Proyecto + Descripci","Project + Descriptio",""})
Aadd(aSXB,{"AF82","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"AF82","4","01","01","Projeto","Proyecto","Project","AF8_PROJET"})
Aadd(aSXB,{"AF82","4","01","02","Descricao","Descripcion","Description","AF8_DESCRI"})
Aadd(aSXB,{"AF82","5","01","","","","","AF8->AF8_PROJET"})
Aadd(aSXB,{"AF82","5","02","","","","","AF8->AF8_DESCRI"})
Aadd(aSXB,{"AF82","5","03","","","","","' '"})
Aadd(aSXB,{"AF82","5","04","","","","","AF8->AF8_CLIENT"})
Aadd(aSXB,{"AF82","5","05","","","","","AF8->AF8_LOJA"})
Aadd(aSXB,{"AF82","5","06","","","","","Iif (SA1->(MsSeek (xFilial ('SA1')+AF8->AF8_CLIENT+AF8->AF8_LOJA)),SA1->A1_CGC,'')"})
Aadd(aSXB,{"A1A2F8","1","01","DB","Cliente/Fornecedor","Cliente/Fornecedor","Cliente/Fornecedor","SA1"})
Aadd(aSXB,{"A1A2F8","2","01","01","Codigo + Loja","Codigo + Tienda","Code + Unit",""})
Aadd(aSXB,{"A1A2F8","4","01","01","Filial","Sucursal","Branch","A1_FILIAL"})
Aadd(aSXB,{"A1A2F8","4","01","02","Codigo","Codigo","Code","A1_COD"})
Aadd(aSXB,{"A1A2F8","4","01","03","Loja","Tienda","Unit","A1_LOJA"})
Aadd(aSXB,{"A1A2F8","4","01","04","Nome","Nome","Nome","A1_NOME"})
Aadd(aSXB,{"A1A2F8","5","01","","","","","A1_COD"})
Aadd(aSXB,{"A1A2F8","5","02","","","","","A1_LOJA"})
Aadd(aSXB,{"CC2CGA","1","01","DB","Municípios","Municípios","Municípios","CC2"})
Aadd(aSXB,{"CC2CGA","2","01","01","Estado + Codigo Ibge","Estado + Codigo Ibge","Estado + Codigo Ibge",""})
Aadd(aSXB,{"CC2CGA","2","02","02","Município","Município","Município",""})
Aadd(aSXB,{"CC2CGA","4","01","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2CGA","4","01","02","Código IBGE","Código IBGE","Código IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2CGA","4","01","03","Município","Município","Município","CC2_MUN"})
Aadd(aSXB,{"CC2CGA","4","02","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2CGA","4","02","02","Código IBGE","Código IBGE","Código IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2CGA","4","02","03","Município","Município","Município","CC2_MUN"})
Aadd(aSXB,{"CC2CGA","5","01","","","","","CC2->CC2_CODMUN"})
Aadd(aSXB,{"CC2CGA","6","01","","","","","CC2->CC2_EST==M->CGA_UF"})
Aadd(aSXB,{"SYDCGA","1","01","DB","NCM","NCM","NCM","SYD"})
Aadd(aSXB,{"SYDCGA","2","01","01","Código","Código","Código",""})
Aadd(aSXB,{"SYDCGA","2","02","02","Descrição","Descrição","Descrição",""})
Aadd(aSXB,{"SYDCGA","4","01","01","Código","Código","Código","YD_TEC"})
Aadd(aSXB,{"SYDCGA","4","01","02","Descrição","Descrição","Descrição","YD_DESC_P"})
Aadd(aSXB,{"SYDCGA","4","01","03","Ex-NCM","Ex-NCM","Ex-NCM","YD_EX_NCM"})
Aadd(aSXB,{"SYDCGA","2","02","02","Descrição","Descrição","Descrição","YD_DESC_P"})
Aadd(aSXB,{"SYDCGA","4","02","01","Código","Código","Código","YD_TEC"})
Aadd(aSXB,{"SYDCGA","4","02","03","Ex-NCM","Ex-NCM","Ex-NCM","YD_EX_NCM"})
Aadd(aSXB,{"SYDCGA","5","01","","","","","SYD->YD_TEC"})
Aadd(aSXB,{"SYDCGA","5","02","","","","","SYD->YD_EX_NCM"})
Aadd(aSXB,{"CF8A1","1","01","DB","Cliente","Cliente","Cliente","SA1"})
Aadd(aSXB,{"CF8A1","2","01","01","Codigo + Loja","Codigo + Tienda","Code + Unit",""})
Aadd(aSXB,{"CF8A1","4","01","01","Filial","Sucursal","Branch","A1_FILIAL"})
Aadd(aSXB,{"CF8A1","4","01","02","Codigo","Codigo","Code","A1_COD"})
Aadd(aSXB,{"CF8A1","4","01","03","Loja","Tienda","Unit","A1_LOJA"})
Aadd(aSXB,{"CF8A1","4","01","04","Nome","Nome","Nome","A1_NOME"})
Aadd(aSXB,{"CF8A1","5","01","","","","","A1_COD"})
Aadd(aSXB,{"CF8A1","5","02","","","","","A1_LOJA"})
Aadd(aSXB,{"CF8A2","1","01","DB","Fornecedor","Fornecedor","Fornecedor","SA2"})
Aadd(aSXB,{"CF8A2","2","01","01","Codigo + Loja","Codigo + Tienda","Code + Unit",""})
Aadd(aSXB,{"CF8A2","4","01","01","Filial","Sucursal","Branch","A2_FILIAL"})
Aadd(aSXB,{"CF8A2","4","01","02","Codigo","Codigo","Code","A2_COD"})
Aadd(aSXB,{"CF8A2","4","01","03","Loja","Tienda","Unit","A2_LOJA"})
Aadd(aSXB,{"CF8A2","4","01","04","Nome","Nome","Nome","A2_NOME"})
Aadd(aSXB,{"CF8A2","5","01","","","","","A2_COD"})
Aadd(aSXB,{"CF8A2","5","02","","","","","A2_LOJA"})
Aadd(aSXB,{"CF6","1","01","DB","CNPJ","CNPJ","CNPJ","SM0"})
Aadd(aSXB,{"CF6","2","01","01","Filial+CNPJ","Filial+CNPJ","Filial+CNPJ",""})
Aadd(aSXB,{"CF6","4","01","01","Filial","Filial","Filial","M0_CODFIL"})
Aadd(aSXB,{"CF6","4","01","02","CNPJ","CNPJ","CNPJ","M0_CGC"})
Aadd(aSXB,{"CF6","5","01","","","","","SM0->M0_CGC"})
Aadd(aSXB,{"CGE","1","01","DB","Tabela 7.1.3 Receitas","Tabela 7.1.3 Receitas","Tabela 7.1.3 Receitas","CGE"})
Aadd(aSXB,{"CGE","2","01","01","Codigo","Codigo","Codigo",""})
Aadd(aSXB,{"CGE","4","01","01","Codigo","Codigo","Codigo","CGE_COD"})
Aadd(aSXB,{"CGE","4","01","02","Descrição","Descrição","Descrição","CGE_DESCR"})
Aadd(aSXB,{"CGE","4","01","03","Dt.Ini.","Dt.Ini.","Dt.Ini.","CGE_DTINI"})
Aadd(aSXB,{"CGE","4","01","04","Dt.Fin.","Dt.Fin.","Dt.Fin.","CGE_DTFIN"})
Aadd(aSXB,{"CGE","5","01","","","","","CGE->CGE_COD"})

Aadd(aSXB,{"CGG","1","01","DB","Tabela 7.1.4 Dedução","Tabela 7.1.3 Dedução","Tabela 7.1.3 Dedução","CGG"})
Aadd(aSXB,{"CGG","2","01","01","Codigo","Codigo","Codigo",""})
Aadd(aSXB,{"CGG","4","01","01","Codigo","Codigo","Codigo","CGG_COD"})
Aadd(aSXB,{"CGG","4","01","02","Descrição","Descrição","Descrição","CGG_DESCR"})
Aadd(aSXB,{"CGG","4","01","03","Dt.Ini.","Dt.Ini.","Dt.Ini.","CGG_DTINI"})
Aadd(aSXB,{"CGG","4","01","04","Dt.Fin.","Dt.Fin.","Dt.Fin.","CGG_DTFIN"})
Aadd(aSXB,{"CGG","5","01","","","","","CGG->CGG_COD"})
If (SXB->(DbSeek("CG1")))
	While !SXB->(Eof()) .and. SXB->XB_ALIAS == AvKey("CG1","XB_ALIAS")
		RecLock("SXB",.F.)
		SXB->(dbDelete())
		MsUnLock()
		SXB->(DbSkip())
	EndDo
Endif
Aadd(aSXB,{"CG1","1","01","DB","Contribuicao Previdenciaria","Contribuicao Previdenciaria","Contribuicao Previdenciaria","CG1"})
Aadd(aSXB,{"CG1","2","01","01","Codigo","Codigo","Codigo",""})
Aadd(aSXB,{"CG1","4","01","01","Codigo","Codigo","Codigo","CG1_CODIGO"})
Aadd(aSXB,{"CG1","4","01","02","Descrição","Descrição","Descrição","CG1_DESCRI"})
Aadd(aSXB,{"CG1","4","01","03","Dt Inicial","Dt Inicial","Dt Inicial","CG1_DTINI"})
Aadd(aSXB,{"CG1","4","01","04","Dt Final","Dt Final","Dt Final","CG1_DTFIM"})
Aadd(aSXB,{"CG1","5","01","","","","","CG1_CODIGO"})
Aadd(aSXB,{"SD1PRD","1","01","DB","Documento de Entrada","Documento de Entrada","Documento de Entrada","SD1"})
Aadd(aSXB,{"SD1PRD","2","01","01","Documento + Serie","Documento + Serie","Documento + Serie",""})
Aadd(aSXB,{"SD1PRD","4","01","01","Item NF","Item NF","Item NF","D1_ITEM"})
Aadd(aSXB,{"SD1PRD","4","01","02","Produto","Produto","Produto","D1_COD"})
Aadd(aSXB,{"SD1PRD","5","","","","","","SD1->D1_COD"})
Aadd(aSXB,{"SD1PRD","6","","","","","",'@#A926VldPrd("SD1")'})
Aadd(aSXB,{"SD2PRD","1","01","DB","Documento de Saída","Documento de Saída","Documento de Saída","SD2"})
Aadd(aSXB,{"SD2PRD","2","01","01","Num. Docto. + Serie","Num. Docto. + Serie ","Num. Docto. + Serie ",""})
Aadd(aSXB,{"SD2PRD","4","01","01","Item","Item","Item","D2_ITEM"})
Aadd(aSXB,{"SD2PRD","4","01","02","Produto","Produto","Produto","D2_COD"})
Aadd(aSXB,{"SD2PRD","5","","","","","","SD2->D2_COD"})
Aadd(aSXB,{"SD2PRD","6","","","","","",'@#A926VldPrd("SD2")'})
Aadd(aSXB,{"CE0","1","01","DB","Reflexo NF","Reflexo NF","Reflexo NF","CE0"})
Aadd(aSXB,{"CE0","2","01","01","Codigo","Codigo","Codigo",""})
Aadd(aSXB,{"CE0","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"CE0","4","01","01","Filial","Sucursal","Branch","CE0_FILIALCE0_CODIGOCE0_DESCRI"})
Aadd(aSXB,{"CE0","4","01","02","Codigo","Codigo","Codigo","CE0_CODIGO"})
Aadd(aSXB,{"CE0","4","01","03","Descricao","Descricao","Descricao","CE0_DESCRI"})
Aadd(aSXB,{"CE0","5","01","","","","","CE0->CE0_CODIGO"})
Aadd(aSXB,{"CC2CE1","1","01","DB","Municipios clientes","Municipios clientes","Municipios clientes","CC2"})
Aadd(aSXB,{"CC2CE1","2","01","01","Estado+cod.ibge","Estado+cod.ibge","Estado+cod.ibge",""})
Aadd(aSXB,{"CC2CE1","4","01","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2CE1","4","01","02","Cod.IBGE","Cod.IBGE","Cod.IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2CE1","4","01","03","Municipio","Municipio","Municipio","CC2_MUN"})
Aadd(aSXB,{"CC2CE1","5","01","","","","","CC2->CC2_CODMUN"})
Aadd(aSXB,{"CC2CE1","6","01","","","","","CC2->CC2_EST==M->CE1_ESTISS"})
Aadd(aSXB,{"CC2CE1","1","02","DB","Municipios clientes","Municipios clientes","Municipios clientes","CC2"})
Aadd(aSXB,{"CC2CE1","2","02","02","Municipio","Municipio","Municipio",""})
Aadd(aSXB,{"CC2CE1","4","02","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2CE1","4","02","02","Cod.IBGE","Cod.IBGE","Cod.IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2CE1","4","02","03","Municipio","Municipio","Municipio","CC2_MUN"})
Aadd(aSXB,{"CC2CE1","6","02","","","","","CC2->CC2_EST==M->CE1_ESTISS"})
Aadd(aSXB,{"CC2SC5","1","01","DB","Municipios clientes","Municipios clientes","Municipios clientes","CC2"})
Aadd(aSXB,{"CC2SC5","2","01","01","Estado+cod.ibge","Estado+cod.ibge","Estado+cod.ibge",""})
Aadd(aSXB,{"CC2SC5","4","01","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2SC5","4","01","02","Cod.IBGE","Cod.IBGE","Cod.IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2SC5","4","01","03","Municipio","Municipio","Municipio","CC2_MUN"})
Aadd(aSXB,{"CC2SC5","5","01","","","","","CC2->CC2_CODMUN"})
Aadd(aSXB,{"CC2SC5","6","01","","","","","CC2->CC2_EST==M->C5_ESTPRES"})
Aadd(aSXB,{"CC2SC5","1","02","DB","Municipios clientes","Municipios clientes","Municipios clientes","CC2"})
Aadd(aSXB,{"CC2SC5","2","02","02","Municipio","Municipio","Municipio",""})
Aadd(aSXB,{"CC2SC5","4","02","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2SC5","4","02","02","Cod.IBGE","Cod.IBGE","Cod.IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2SC5","4","02","03","Municipio","Municipio","Municipio","CC2_MUN"})
Aadd(aSXB,{"CC2SC5","6","02","","","","","CC2->CC2_EST==M->C5_ESTPRES"})
Aadd(aSXB,{"CD1","1","01","DB","Cod. Natureza","Cod. Natureza","Cod. Natureza","CD1"})
Aadd(aSXB,{"CD1","2","01","01","Codigo","Codigo","Codigo",""})
Aadd(aSXB,{"CD1","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
Aadd(aSXB,{"CD1","4","01","01","Codigo","Codigo","Codigo","CD1_CODNAT"})
Aadd(aSXB,{"CD1","4","01","02","Descricao","Descricao","Descricao","CD1_DESCR"})
Aadd(aSXB,{"CD1","5","01","","","","","CD1->CD1_CODNAT"})
Aadd(aSXB,{"BENT","1","01","DB","Doctos. de Entrada","Doctos. de Entrada","Doctos. de Entrada","SF1"})
Aadd(aSXB,{"BENT","2","01","01","Documento + Serie + Fornecedor + Loja + Especie","Especie + Documento + Serie + Fornecedor + Loja + Especie","Especie + Documento + Serie + Fornecedor + Loja + Especie",""})
Aadd(aSXB,{"BENT","4","01","01","Documento","Documento","Documento","SF1->F1_DOC"})
Aadd(aSXB,{"BENT","4","01","02","Serie","Serie","Serie","SF1->F1_SERIE"})
Aadd(aSXB,{"BENT","4","01","03","Fornecedor","Fornecedor","Fornecedor","SF1->F1_FORNECE"})
Aadd(aSXB,{"BENT","4","01","04","Loja","Loja","Loja","SF1->F1_LOJA"})
Aadd(aSXB,{"BENT","4","01","05","Especie","Documento","Documento","SF1->F1_ESPECIE"})
Aadd(aSXB,{"BENT","5","01","01","","","","SF1->F1_DOC"})
Aadd(aSXB,{"BENT","5","02","02","","","","SF1->F1_SERIE"})
Aadd(aSXB,{"BENT","5","03","03","","","","SF1->F1_FORNECE"})
Aadd(aSXB,{"BENT","5","04","04","","","","SF1->F1_LOJA"})
Aadd(aSXB,{"BENT","5","05","05","","","","SF1->F1_ESPECIE"})
Aadd(aSXB,{"BENT","6","01","","","","","Alltrim(SF1->F1_ESPECIE)$'NF/SPED'"})
Aadd(aSXB,{"CC2SIA","1","01","DB","Cod. SIAFI","Cod. SIAFI","Cod. SIAFI","CC2"})
Aadd(aSXB,{"CC2SIA","2","01","01","Estado + Codigo Ibge","Estado + Codigo Ibge","State + Ibge Code",""})
Aadd(aSXB,{"CC2SIA","2","02","02","Municipio","Municipio","City",""})
Aadd(aSXB,{"CC2SIA","4","01","01","Estado","Estado","State","CC2_EST"})
Aadd(aSXB,{"CC2SIA","4","01","02","Cod SIAFI","Cod SIAFI","Cod SIAFI","CC2_CDSIAF"})
Aadd(aSXB,{"CC2SIA","4","01","03","Municipio","Municipio","City","CC2_MUN"})
Aadd(aSXB,{"CC2SIA","4","02","01","Cod SIAFI","Cod SIAFI","Cod SIAFI","CC2_CDSIAF"})
Aadd(aSXB,{"CC2SIA","5","01","","","","","CC2->CC2_CDSIAF"})
Aadd(aSXB,{"CC2SIA","6","01","","","","",""})    
Aadd(aSXB,{"CFE","1","01","DB","Enq. legal cred. acumul.Icm","Enq. legal cred. acumul.Icm","Enq. legal cred. acumul.Icm","CFE"})
Aadd(aSXB,{"CFE","2","01","01","Filial+Codigo+C Legal","Filial+Codigo+C Legal","Filial+Codigo+C Legal",""})  
Aadd(aSXB,{"CFE","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})  
Aadd(aSXB,{"CFE","4","01","01","Codigo","Codigo","Codigo","CFE_CODIGO"})
Aadd(aSXB,{"CFE","4","01","02","Enq. Legal","Enq. Legal","Enq. Legal","CFE_CODLEG"})
Aadd(aSXB,{"CFE","4","01","03","Anexo","Anexo","Anexo","CFE_ANEXO"})
Aadd(aSXB,{"CFE","4","01","04","Artigo","Artigo","Artigo","CFE_ART"})
Aadd(aSXB,{"CFE","4","01","05","Inciso","Inciso","Inciso","CFE_INC"})
Aadd(aSXB,{"CFE","4","01","06","Alinea","Alinea","Alinea","CFE_ALIN"})  
Aadd(aSXB,{"CFE","4","01","07","Paragrafo","Paragrafo","Paragrafo","CFE_PRG"})
Aadd(aSXB,{"CFE","4","01","08","Item","Item","Item","CFE_ITM"})  
Aadd(aSXB,{"CFE","4","01","09","Letra","Letra","Letra","CFE_LTR"})  
Aadd(aSXB,{"CFE","4","01","10","Observacao","Observacao","Observacao","CFE_OBS"})
Aadd(aSXB,{"CFE","5","01","","","","","CFE->CFE_CODIGO"})   
Aadd(aSXB,{"CFE","5","02","","","","","CFE->CFE_CODLEG"})   
Aadd(aSXB,{"CFE","5","03","","","","","CFE->CFE_ANEXO"})   
Aadd(aSXB,{"CFE","5","04","","","","","CFE->CFE_ART"})   
Aadd(aSXB,{"CFE","5","05","","","","","CFE->CFE_INC"})   
Aadd(aSXB,{"CFE","5","06","","","","","CFE->CFE_ALIN"})   
Aadd(aSXB,{"CFE","5","07","","","","","CFE->CFE_PRG"})   
Aadd(aSXB,{"CFE","5","08","","","","","CFE->CFE_ITM"})   
Aadd(aSXB,{"CFE","5","09","","","","","CFE->CFE_LTR"})   
Aadd(aSXB,{"CFE","5","10","","","","","CFE->CFE_OBS"})
Aadd(aSXB,{"CFE2","1","01","DB","Enq. legal cred. acumul.Icm","Enq. legal cred. acumul.Icm","Enq. legal cred. acumul.Icm","CFE"})
Aadd(aSXB,{"CFE2","2","01","01","Filial+Codigo+C Legal","Filial+Codigo+C Legal","Filial+Codigo+C Legal",""})  
Aadd(aSXB,{"CFE2","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})  
Aadd(aSXB,{"CFE2","4","01","01","Codigo","Codigo","Codigo","CFE_CODIGO"})
Aadd(aSXB,{"CFE2","4","01","02","Enq. Legal","Enq. Legal","Enq. Legal","CFE_CODLEG"})
Aadd(aSXB,{"CFE2","4","01","03","Anexo","Anexo","Anexo","CFE_ANEXO"})
Aadd(aSXB,{"CFE2","4","01","04","Artigo","Artigo","Artigo","CFE_ART"})
Aadd(aSXB,{"CFE2","4","01","05","Inciso","Inciso","Inciso","CFE_INC"})
Aadd(aSXB,{"CFE2","4","01","06","Alinea","Alinea","Alinea","CFE_ALIN"})  
Aadd(aSXB,{"CFE2","4","01","07","Paragrafo","Paragrafo","Paragrafo","CFE_PRG"})
Aadd(aSXB,{"CFE2","4","01","08","Item","Item","Item","CFE_ITM"})  
Aadd(aSXB,{"CFE2","4","01","09","Letra","Letra","Letra","CFE_LTR"})  
Aadd(aSXB,{"CFE2","4","01","10","Observacao","Observacao","Observacao","CFE_OBS"})
Aadd(aSXB,{"CFE2","5","01","","","","","CFE->CFE_CODIGO"})
Aadd(aSXB,{"CC2SF1","1","01","DB","Municipios clientes","Municipios clientes","Municipios clientes","CC2"})
Aadd(aSXB,{"CC2SF1","2","01","01","Estado+cod.ibge","Estado+cod.ibge","Estado+cod.ibge",""})
Aadd(aSXB,{"CC2SF1","4","01","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2SF1","4","01","02","Cod.IBGE","Cod.IBGE","Cod.IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2SF1","4","01","03","Municipio","Municipio","Municipio","CC2_MUN"})
Aadd(aSXB,{"CC2SF1","5","01","","","","","CC2->CC2_CODMUN"})
Aadd(aSXB,{"CC2SF1","6","01","","","","","CC2->CC2_EST==M->F1_ESTPRES"})
Aadd(aSXB,{"CC2SF1","1","02","DB","Municipios clientes","Municipios clientes","Municipios clientes","CC2"})
Aadd(aSXB,{"CC2SF1","2","02","02","Municipio","Municipio","Municipio",""})
Aadd(aSXB,{"CC2SF1","4","02","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2SF1","4","02","02","Cod.IBGE","Cod.IBGE","Cod.IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2SF1","4","02","03","Municipio","Municipio","Municipio","CC2_MUN"})
Aadd(aSXB,{"CC2SF1","6","02","","","","","CC2->CC2_EST==M->F1_ESTPRES"}) 

Aadd(aSXB,{"CKZ","1","01","DB","Chave EFD","Chave EFD","Chave EFD","CKZ"})
Aadd(aSXB,{"CKZ","2","01","02","Filial+dtos(periodo)","Filial+dtos(periodo)","Filial+dtos(periodo)",""})
Aadd(aSXB,{"CKZ","4","01","02","Tributo","Tributo","Tributo","CKZ_TRIB"})
Aadd(aSXB,{"CKZ","4","01","03","Alíquota","Alíquota","Alíquota","CKZ_ALIQ"})
Aadd(aSXB,{"CKZ","4","01","04","Código","Código","Código","CKZ_COD"})
Aadd(aSXB,{"CKZ","4","01","05","Regime","Regime","Regime","CKZ_REGIME"})
Aadd(aSXB,{"CKZ","4","01","06","Origem","Origem","Origem","CKZ_ORIGEM"})
Aadd(aSXB,{"CKZ","5","01","","","","","CKZ->CKZ_ID"})
Aadd(aSXB,{"CKZ","6","01","","","","","CKZ_PER >= MV_PAR01 .and. CKZ_PER <= MV_PAR01 .and. CKZ_TRIB == ASA002CKZ()[1] .AND. CKZ_REGIME == ASA002CKZ()[2] .AND. CKZ_DEBCRD == ASA002CKZ()[5] .AND. CKZ_CONSOL == ASA002CKZ()[7]"})


Aadd(aSXB,{"CKZ2","1","01","DB","Chave EFD","Chave EFD","Chave EFD","CKZ"})
Aadd(aSXB,{"CKZ2","2","01","02","Filial+dtos(periodo)","Filial+dtos(periodo)","Filial+dtos(periodo)",""})
Aadd(aSXB,{"CKZ2","4","01","01","Tributo","Tributo","Tributo","CKZ_TRIB"})
Aadd(aSXB,{"CKZ2","4","01","02","Alíquota","Alíquota","Alíquota","CKZ_ALIQ"})
Aadd(aSXB,{"CKZ2","4","01","03","Código","Código","Código","CKZ_COD"})
Aadd(aSXB,{"CKZ2","4","01","04","Regime","Regime","Regime","CKZ_REGIME"})
Aadd(aSXB,{"CKZ2","4","01","05","Origem","Origem","Origem","CKZ_ORIGEM"})
Aadd(aSXB,{"CKZ2","5","01","","","","",""})
Aadd(aSXB,{"CKZ2","6","01","","","","","CKZ_ID == CL8_CHV"})

Aadd(aSXB,{"CKZ3","1","01","DB","Chave EFD","Chave EFD","Chave EFD","CKZ"})
Aadd(aSXB,{"CKZ3","2","01","02","Filial+dtos(periodo)","Filial+dtos(periodo)","Filial+dtos(periodo)",""})
Aadd(aSXB,{"CKZ3","4","01","01","Tributo","Tributo","Tributo","CKZ_TRIB"})
Aadd(aSXB,{"CKZ3","4","01","02","Alíquota","Alíquota","Alíquota","CKZ_ALIQ"})
Aadd(aSXB,{"CKZ3","4","01","03","Código","Código","Código","CKZ_COD"})
Aadd(aSXB,{"CKZ3","4","01","04","Regime","Regime","Regime","CKZ_REGIME"})
Aadd(aSXB,{"CKZ3","4","01","05","Origem","Origem","Origem","CKZ_ORIGEM"})
Aadd(aSXB,{"CKZ3","5","01","","","","",""})
Aadd(aSXB,{"CKZ3","6","01","","","","","CKZ_ID == CKS_CHV"})

Aadd(aSXB,{"CODMUN","1","01","DB","Codigo Municipio","Codigo Municipio","City Code","CC2"})
Aadd(aSXB,{"CODMUN","2","01","03","Codigo Ibge","Codigo Ibge","Code Ibge",""})
Aadd(aSXB,{"CODMUN","2","02","02","Descricao","Descripcion","Description",""})
Aadd(aSXB,{"CODMUN","4","01","01","Codigo","Codigo","Code","CC2_CODMUN"})
Aadd(aSXB,{"CODMUN","4","01","02","Descricao","Descripcion","Description","CC2_MUN"})
Aadd(aSXB,{"CODMUN","4","02","01","Descricao","Descripcion","Description","CC2_MUN"})
Aadd(aSXB,{"CODMUN","4","02","02","Codigo","Codigo","Code","CC2_CODMUN"})
Aadd(aSXB,{"CODMUN","5","01","","","","","CC2_CODMUN"})
Aadd(aSXB,{"CODMUN","6","01","","","","","CC2->CC2_EST==M->A1_ESTE"})

Aadd(aSXB,{"CC2CLI","1","01","DB","Municipios Cepom","Municipios Cepom","Municipios Cepom","CC2"})
Aadd(aSXB,{"CC2CLI","2","01","01","Estado+Codigo Ibge","Est/Prov/Reg + Codig","State + Ibge Code",""})
Aadd(aSXB,{"CC2CLI","2","02","02","Municipio","Municipio","City",""})
Aadd(aSXB,{"CC2CLI","4","01","01","Estado","Est/Prov/Reg","State","CC2_EST"})
Aadd(aSXB,{"CC2CLI","4","01","02","Codigo IBGE","Codigo IBGE","IBGE Code","CC2_CODMUN"})
Aadd(aSXB,{"CC2CLI","4","01","03","Municipio","Municipio","City","CC2_MUN"})
Aadd(aSXB,{"CC2CLI","4","02","01","Estado","Est/Prov/Reg","State","CC2_EST"})
Aadd(aSXB,{"CC2CLI","4","02","02","Codigo IBGE","Codigo IBGE","IBGE Code","CC2_CODMUN"})
Aadd(aSXB,{"CC2CLI","4","02","03","Municipio","Municipio","City","CC2_MUN"})
Aadd(aSXB,{"CC2CLI","5","01","","","","","CC2->CC2_CODMUN"})
Aadd(aSXB,{"CC2CLI","6","01","","","","","CC2->CC2_EST==M->CLI_UF"})

Aadd(aSXB,{"CLN","1","01","DB","Ind.Partic.Munic.","Ind.Partic.Munic.","Ind.Partic.Munic.","CLN"})
Aadd(aSXB,{"CLN","2","01","01","Filial+estado+codigo","Filial+estado+codigo","Filial+estado+codigo",""})
Aadd(aSXB,{"CLN","2","02","02","Estado","Estado","Estado",""})
Aadd(aSXB,{"CLN","4","01","01","Estado","Estado","Estado","CLN_UF"})
Aadd(aSXB,{"CLN","4","01","02","Codigo IPM","Codigo IPM","Codigo IPM","CLN_CODIPM"})
Aadd(aSXB,{"CLN","4","01","03","Dt.Inicio","Dt.Inicio","Dt.Inicio","CLN_DTINIV"})
Aadd(aSXB,{"CLN","4","02","01","Dt.Final","Dt.Final","Dt.Final","CLN_DTFIMV"})
Aadd(aSXB,{"CLN","5","01","","","","","CLN->CLN_CODIPM"})
Aadd(aSXB,{"CLN","6","01","","","","","Empty(CLN->CLN_DTFIMV)"})

Aadd(aSXB,{"CLN2","1","01","DB","Ind.Partic.Munic.","Ind.Partic.Munic.","Ind.Partic.Munic.","CLN"})
Aadd(aSXB,{"CLN2","2","01","01","Filial+estado+codigo","Filial+estado+codigo","Filial+estado+codigo",""})
Aadd(aSXB,{"CLN2","2","02","02","Estado","Estado","Estado",""})
Aadd(aSXB,{"CLN2","4","01","01","Estado","Estado","Estado","CLN_UF"})
Aadd(aSXB,{"CLN2","4","01","02","Codigo IPM","Codigo IPM","Codigo IPM","CLN_CODIPM"})
Aadd(aSXB,{"CLN2","4","01","03","Dt.Inicio","Dt.Inicio","Dt.Inicio","CLN_DTINIV"})
Aadd(aSXB,{"CLN2","4","02","01","Dt.Final","Dt.Final","Dt.Final","CLN_DTFIMV"})
Aadd(aSXB,{"CLN2","5","01","","","","","CLN->CLN_CODIPM"})
Aadd(aSXB,{"CLN2","6","01","","","","","CLN->CLN_UF == GDFieldGet('F09_UF')"})
Aadd(aSXB,{"CVN","1","01","DB","Conta Cosif","Conta Cosif","Conta Cosif","CVN"})
Aadd(aSXB,{"CVN","2","01","01","Plano Ref. + Linha","Plano Ref. + Linha","Plano Ref. + Linha",""})
Aadd(aSXB,{"CVN","4","01","01","Conta Ref.","Conta Ref.","Conta Ref.","CVN_CTAREF"})
Aadd(aSXB,{"CVN","4","01","02","Descr.C.Ref.","Descr.C.Ref.","Descr.C.Ref.","CVN_DSCCTA"})
Aadd(aSXB,{"CVN","5","01","","","","","CVN->CVN_CTAREF"})

Aadd(aSXB,{"F600IN","1","01","RE","Ind. Ret. F600","Ind. Ret. F600","Ind. Ret. F600","FR0"})
Aadd(aSXB,{"F600IN","2","01","01","","","","FR0CONS('001')"})
Aadd(aSXB,{"F600IN","5","01","","","","","FR0->FR0_CHAVE"})

Aadd(aSXB,{"CC2SF6","1","01","DB","Codigo do Municipio","Codigo do Municipio","Codigo do Municipio","CC2"})
Aadd(aSXB,{"CC2SF6","2","01","01","Estado + Codigo Ibge","Est/Prov/Reg + Codig","State + Ibge Code",""})
Aadd(aSXB,{"CC2SF6","2","02","02","Municipio","Municipio","City",""})
Aadd(aSXB,{"CC2SF6","4","01","01","Estado","Est/Prov/Reg","State","CC2_EST"})
Aadd(aSXB,{"CC2SF6","4","01","02","Codigo IBGE","Codigo IBGE","IBGE Code","CC2_CODMUN"})
Aadd(aSXB,{"CC2SF6","4","01","03","Municipio","Municipio","City","CC2_MUN"})
Aadd(aSXB,{"CC2SF6","4","02","01","Estado","Est/Prov/Reg","State","CC2_EST"})
Aadd(aSXB,{"CC2SF6","4","02","02","Codigo IBGE","Codigo IBGE","IBGE Code","CC2_CODMUN"})
Aadd(aSXB,{"CC2SF6","4","02","03","Municipio","Municipio","City","CC2_MUN"})
Aadd(aSXB,{"CC2SF6","5","01","","","","","CC2->CC2_CODMUN"})
Aadd(aSXB,{"CC2SF6","6","01","","","","","CC2->CC2_EST==M->F6_EST"})

Aadd(aSXB,{"CC52","1","01","DB","Classe de consumo - SEF","Clase de consumo - SEF","Consumption Class - SEF","CC5"})
Aadd(aSXB,{"CC52","2","01","01","Código","Código","Código",""})
Aadd(aSXB,{"CC52","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
Aadd(aSXB,{"CC52","4","01","01","Código","Código","Código","CC5_CODIGO"})
Aadd(aSXB,{"CC52","4","01","02","Consumidor","Consumidor","Consumidor","CC5_CONSUM"})
Aadd(aSXB,{"CC52","4","01","03","Descriçâo","Descriçâo","Descriçâo","CC5_DESCRI"})
Aadd(aSXB,{"CC52","5","01","","","","","CC5->CC5_CODIGO"})
Aadd(aSXB,{"CC52","6","01","","","","",'SpedClas("FU_CLCOSEF")'})

Aadd(aSXB,{"F08","1","01","DB","Enquadramento IPI","Enquadramento IPI","Enquadramento IPI","F08"})
Aadd(aSXB,{"F08","2","01","01","Código","Código","Código",""})
Aadd(aSXB,{"F08","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"F08","4","01","01","Código","Código","Código","F08_CODIGO"})
Aadd(aSXB,{"F08","4","01","02","Grupo CST","Grupo CST","Grupo CST","F08_GRPCST"})
Aadd(aSXB,{"F08","4","01","03","Descrição","Descrição","Descrição","MSMM(F08_DESCR2)"})
Aadd(aSXB,{"F08","5","01","","","","","F08->F08_CODIGO"})

Aadd(aSXB,{"F0G","1","01","DB","CEST","CEST","CEST","F0G"})
Aadd(aSXB,{"F0G","2","01","01","Código","Código","Código",""})
Aadd(aSXB,{"F0G","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"F0G","4","01","01","CEST","CEST","CEST","F0G_CEST"})
Aadd(aSXB,{"F0G","4","01","02","Descricao","Descricao","Descricao","MSMM(F0G_DESCR2)"})
Aadd(aSXB,{"F0G","5","01","","","","","F0G->F0G_CEST"})

Aadd(aSXB,{"SF6DIF","1","01","DB","GNRE APUR DIFAL     ","GNRE APUR DIFAL     ","GNRE APUR DIFAL     ","SF6"})
Aadd(aSXB,{"SF6DIF","2","01","01","Estado + Numero     ","Estado + Numero     ","Estado + Numero     ",""})

Aadd(aSXB,{"SF6DIF","4","01","01","Numero              ","Numero              ","Numero              ","F6_NUMERO"})
Aadd(aSXB,{"SF6DIF","4","01","02","Estado              ","Estado              ","Estado              ","F6_EST"})
Aadd(aSXB,{"SF6DIF","4","01","03","Valor da GNR              ","Valor da GNR              ","Valor da GNR              ","F6_VALOR"})
Aadd(aSXB,{"SF6DIF","4","01","04","Insc.Est.           ","Insc.Est.           ","Insc.Est.           ","F6_INSC"})
Aadd(aSXB,{"SF6DIF","4","01","05","Mes ref.            ","Mes ref.            ","Mes ref.            ","F6_MESREF "})
Aadd(aSXB,{"SF6DIF","4","01","06","Ano de Ref.         ","Ano de Ref.         ","Ano de Ref.         ","F6_ANOREF  "})
Aadd(aSXB,{"SF6DIF","5","01","","","","","SF6->F6_NUMERO"})

Aadd(aSXB,{"CC2CCF","1","01","DB","Municipios","Municipios","Municipios","CC2"})
Aadd(aSXB,{"CC2CCF","2","01","01","Estado+cod.ibge","Estado+cod.ibge","Estado+cod.ibge",""})
Aadd(aSXB,{"CC2CCF","4","01","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2CCF","4","01","02","Cod.IBGE","Cod.IBGE","Cod.IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2CCF","4","01","03","Municipio","Municipio","Municipio","CC2_MUN"})
Aadd(aSXB,{"CC2CCF","5","01","","","","","CC2->CC2_CODMUN"})
Aadd(aSXB,{"CC2CCF","6","01","","","","","CC2->CC2_EST==M->CCF_UF"})

Aadd(aSXB,{"CCZ3","1","01","DB","Natureza da Receita","Natureza da Receita","Natureza da Receita","CCZ"})
Aadd(aSXB,{"CCZ3","2","01","01","Tabela + Codigo + Gr","Tabela + Codigo + Gr","Tabela + Codigo + Gr",""})
Aadd(aSXB,{"CCZ3","3","01","01","Cadastra Novo","Cadastra Novo","Cadastra Novo","01"})
Aadd(aSXB,{"CCZ3","4","01","01","Tabela","Tabela","Tabela","CCZ_TABELA"})
Aadd(aSXB,{"CCZ3","4","01","02","Código","Código","Código","CCZ_COD"})
Aadd(aSXB,{"CCZ3","4","01","03","Grupo","GRupo","Grupo","CCZ_GRUPO"})
Aadd(aSXB,{"CCZ3","4","01","04","Descrição","Descrição","Descrição","CCZ_DESC"})
Aadd(aSXB,{"CCZ3","4","01","05","Aliq. PIS","Aliq. PIS","Aliq. PIS","CCZ_ALQPIS"})
Aadd(aSXB,{"CCZ3","4","01","06","Aliq. COFINS","Aliq. COFINS","Aliq. COFINS","CCZ_ALQCOF"})
Aadd(aSXB,{"CCZ3","4","01","07","Data Final","Data Final","Data Final","CCZ_DTFIM"})
Aadd(aSXB,{"CCZ3","5","01","","","","","CCZ->CCZ_TABELA"})
Aadd(aSXB,{"CCZ3","5","02","","","","","CCZ->CCZ_COD"})
Aadd(aSXB,{"CCZ3","6","01","","","","","@#XFUNFiltNR()"})

Aadd(aSXB,{"CVBCGC","1","01","DB","Contabilista","Contabilista","Contabilista","CVB"})
Aadd(aSXB,{"CVBCGC","2","01","01","CNPJ","CNPJ","CNPJ",""})
Aadd(aSXB,{"CVBCGC","4","01","01","CNPJ","CNPJ","CNPJ","CVB_CGC"})
Aadd(aSXB,{"CVBCGC","4","01","02","Nome Contabilista","Nome Contabilista","Nome Contabilista","CVB_NOME"})
Aadd(aSXB,{"CVBCGC","4","01","03","CRC","CRC","CRC","CVB_CRC"})
Aadd(aSXB,{"CVBCGC","5","01","","","","","CVB->CVB_CGC"})
Aadd(aSXB,{"CVBCGC","6","01","","","","","!EMPTY(CVB->CVB_CGC)"})

Aadd(aSXB,{"CVBCPF","1","01","DB","Contabilista","Contabilista","Contabilista","CVB"})
Aadd(aSXB,{"CVBCPF","2","01","01","CPF","CPF","CPF",""})
Aadd(aSXB,{"CVBCPF","4","01","01","CPF","CPF","CPF","CVB_CPF"})
Aadd(aSXB,{"CVBCPF","4","01","02","Nome Contabilista","Nome Contabilista","Nome Contabilista","CVB_NOME"})
Aadd(aSXB,{"CVBCPF","4","01","03","CRC","CRC","CRC","CVB_CRC"})
Aadd(aSXB,{"CVBCPF","5","01","","","","","CVB->CVB_CPF"})
Aadd(aSXB,{"CVBCPF","6","01","","","","","!EMPTY(CVB->CVB_CPF)"})

dbSelectArea("SXB")
dbSetOrder(1)

If SXB->(dbSeek(PADR("CE0",6)+"5"+"01")) .And. SXB->XB_CONTEM <> "CE0->CE0_CODIGO"
   RecLock("SXB",.F.)
   SXB->XB_CONTEM := "CE0->CE0_CODIGO"
   MsUnLock()
EndIf

If SXB->(dbSeek(PADR("CCH",6)+"5"+"01")) .And. SXB->XB_CONTEM <> "CCH->CCH_CODIGO"
   RecLock("SXB",.F.)
   SXB->XB_CONTEM := "CCH->CCH_CODIGO"
   MsUnLock()
EndIf

If SXB->(dbSeek(PADR("CC2",6)+"2"+"01")) .And. Empty(SXB->XB_CONTEM) 
	RecLock("SXB",.F.)
	SXB->XB_DESCRI  := "Estado+cod.ibge"
	SXB->XB_DESCSPA := "Estado+cod.ibge"
	SXB->XB_DESCENG := "State+Ibge cod."
	MsUnLock()
EndIf


For nX := 1 To Len(aSXB)
	If !Empty(aSXB[nX][1])
		If !dbSeek(PADR(aSXB[nX,1],Len(SXB->XB_ALIAS))+aSXB[nX,2]+aSXB[nX,3]+aSXB[nX,4])
			RecLock("SXB",.T.)
			For nY :=1 To Len(aSXB[nX])
				If !Empty(FieldName(FieldPos(aEstrut[nY])))
					FieldPut(FieldPos(aEstrut[nY]),aSXB[nX,nY])
				EndIf
			Next nY
			dbCommit()
			MsUnLock()
			
			If aScan(aResumo[Len(aResumo)][10],aSXB[nX,1])==0
				aAdd( aResumo[Len(aResumo)][10], aSXB[nX,1]) //Atualiza informacoes para montagem do log de processamento:
			EndIf
		EndIf
	EndIf
Next nX

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Termino das Alteracoes de SXB.")

Return(.T.)

/*
±±ºPrograma  ³BuscaParamºAutor  ³Cecilia Carvalho    º Data ³  23/03/12   º±±
±±ºDesc.     ³ Busca o campo enviado por parametro cParam em SX6,         º±±
±±º          ³ primeiro utilizando o xFilal e depois com a filial         º±±
±±º          ³ em branco                                                  º±±
*/ 
Function BuscaParam(cParam)
Local lRet := .F.

If dbSeek(xFilial("SX6")+cParam)
	lRet := .T.
ElseIf dbSeek(Space(FWSizeFilial())+cParam)
	lRet := .T.
EndIf
Return lRet

/*/{Protheus.doc} FisSX6PFil
Criacao de parametros multi-filiais
@author Luccas Curcio
/*/
Static Function FisSX6PFil(aSX6,aStruct,aEmpr,aResumo)
Local	aAreaSM0:=	SM0->(GetArea ())
Local	nX		:=	0
Local	lGravou	:=	.F.

While !SM0->(Eof()) .And. aEmpr[1] == SM0->M0_CODIGO
	aSX6[1] := FWGETCODFILIAL                                                        	
	If !SX6->(dbSeek(aSX6[1]+aSX6[2]))
		RecLock("SX6",.T.)
		For nX := 1 To Len(aSX6)
			If !Empty(FieldName(FieldPos(aStruct[nX])))
				FieldPut(FieldPos(aStruct[nX]),aSX6[nX])
			EndIf
		Next nX
		lGravou	:=	.T.
		dbCommit()
		MsUnLock()
	Endif
	SM0->(DbSkip())
Enddo
If lGravou
	AAdd( aResumo[Len(aResumo)][7], aSX6[2])
Endif
RestArea(aAreaSM0)
Return

/*
±±³Fun‡…o    ³FISAtuSXG ³ Autor ³Mauro A, Gonçalves ³ Data ³26/06/2014³±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SXG              ³±±
*/
Function FisAtuSXG(oProcess, aResumo, lWizard, cLogName)
Local aSXG		:= {}
Local aEstrut	:= {"XG_GRUPO","XG_DESCRI","XG_DESSPA","XG_DESENG","XG_SIZEMAX","XG_SIZEMIN","XG_SIZE","XG_PICTURE"}
Local nX 		:= 0
Local nY 		:= 0

DEFAULT lWizard := .F.

IF !lWizard
    oProcess:IncRegua2( 'Atualizando Grupos de Campos (SXG)' )
EndIF

dbSelectArea("SXG")
dbSetOrder(1)

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Inicio das Alteracoes de SXG.")

//---------------------------------------- ATUALIZACOES/CORRECOES -------------------------------------------
Aadd(aSXG,{"088","Processo Referenciado","Processo Referenciado","Processo Referenciado",15,10,10,""})
Aadd(aSXG,{"124","Numero Nota Fiscal Eletronica","Numero Nota Fiscal Eletronica","Numero Nota Fiscal Eletronica",20,06,20,""})

For nX := 1 To Len(aSXG)
	If !Empty(aSXG[nX][1])
		If !dbSeek(aSXG[nX,1])
			RecLock("SXG",.T.)
			For nY := 1 To Len(aSXG[nX])
				If !Empty(FieldName(FieldPos(aEstrut[nY])))
					FieldPut(FieldPos(aEstrut[nY]),aSXG[nX,nY])
				EndIf
			Next 
			dbCommit()
			MsUnLock()			
			aAdd(aResumo[Len(aResumo)][11], aSXG[nX,1]+aSXG[nX,2]) //Atualiza informacoes para montagem do log de processamento:
		EndIf
	EndIf
Next

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Termino das Alteracoes de SXG.")

Return
/*
±±³Fun‡…o    ³FISAtuSX9 ³ Autor ³Marcio Nunes ³ Data ³13/02/2015³±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX9       ³±±
*/
Function FISAtuSX9(oProcess, aResumo, lWizard, cLogName)

DEFAULT lWizard	:= .F.

IF !lWizard
	oProcess:IncRegua2('Processando Relacionamentos (SX9)' )
EndIF   
      
dbSelectArea("SX9")
SX9->(dbSetOrder(1))

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Inicio das Alteracoes de SX9.")

SX9->(MsSeek("CC2"))
While !SX9->(Eof())
	If Alltrim(SX9->X9_EXPDOM) == "CC2_CDSIAF"
		SX9->( RecLock("SX9",.F.) )
		SX9->( dbDelete() )
		SX9->( MsUnlock() )                   
	EndIf
	SX9->( dbSkip() )                
EndDo

SX9->(dbSetOrder(2))
SX9->(MsSeek("CC2"+"SX5"))
While !SX9->(Eof())
	If Alltrim(SX9->X9_EXPCDOM) == "'12'+CC2_COD"
		SX9->( RecLock("SX9",.F.) )
		SX9->( dbDelete() )
		SX9->( MsUnlock() )
	EndIf
	SX9->( dbSkip() )
EndDo

xUPDGrvLog(cLogName, dToC(Date()) + " - " + Time() + " - Termino das Alteracoes de SX9.")
                                                                                       
Return

Function UpdFisaTFx()

aRet	:= {"D1_ALIQII",   "FA_TXUPF",     "FA_FATPRO",    "FA_TOTTRIB",   "FA_TOTSAI",    "FK_SALDO",     "FK_TRFENT" ,;
"FK_TRFSAI",    "FN_NRFINAL",   "FT_CRDPRES",   "FT_ESTCRED",   "FT_CHVNFE",    "FT_MARGEM",    "FU_CLASSIT",;
"FU_TIPLIGA",   "FA_BAIXAPR",   "F9_BAIXAPR",   "F4_INTBSIC",   "F4_CRICMS",    "F4_CODDET",    "F4_TIPODUB",;
"F4_BENDUB",    "F4_NUMDUB",    "F4_DBSTCSL",   "F4_DBSTIRR",   "F4_CROUTGO",   "FT_CSTISS",    "F4_REFATAN",;
"F4_DUPLIST",   "F7_UFBUSCA",   "CDM_ITSAI",    "CDM_PRODUT",   "CDM_QTDVDS",   "CDM_BSSAI",    "F7_GRTRIB" ,;
"F7_SEQUEN",    "F7_EST",       "F7_TIPOCLI",   "F7_ALIQINT",   "F7_ALIQEXT",   "F7_MARGEM",    "F7_ALIQDST",;
"F7_GRPCLI",    "F7_ISS",       "F7_IMPOSTO",   "CDM_ICMSAI",   "CDZ_FILIAL",   "F7_FILIAL",    "CDY_FILIAL",;
"B1_REGRISS",   "CDM_ALQSAI",   "CDM_UFSAI",    "CDM_DTSAI",    "CCO_FILIAL",   "CCP_FILIAL",   "CCS_FILIAL",;
"CCT_FILIAL",   "CCU_FILIAL",   "CCX_FILIAL",   "CD0_FILIAL",   "CDU_FILIAL",   "CDW_FILIAL",;
"AIF_FILIAL",   "AIF_FILTAB",   "AIF_TABELA",   "AIF_CAMPO",    "AIF_CONTEU",   "AIF_DATA",     "AIF_HORA",;
"AIF_CODPRO",   "AIF_CODIGO",   "AIF_TRANSP",   "CC1_FILIAL",   "CC1_CODIGO",   "CCE_FILIAL",   "CCE_COD",;
"CCE_DESCR",    "CCF_FILIAL",   "CCF_TIPO",     "CCF_NUMERO",   "CCH_FILIAL",   "CCH_CODIGO",   "CCH_PAIS",;
"CCK_FILIAL",   "CCK_CODAJU",   "CCK_DESCR",    "CCK_DESCD",    "CCK_DESCR2",   "CCK_VERSAO",   "CCK_TPUTI",;
"CCK_SEQUEN",   "CD2_FILIAL",   "CD2_TPMOV",    "CD2_DOC",      "CD2_SERIE",    "CD2_CODCLI",   "CD2_LOJCLI",;
"CD2_CODFOR",   "CD2_LOJFOR",   "CD2_ITEM",     "CD2_CODPRO",   "CD2_IMP",      "CD2_CST",      "CD2_ORIGEM",;
"CD2_MODBC",    "CD2_MVA",      "CD2_PREDBC",   "CD2_BC",       "CD2_ALIQ",     "CD2_VLTRIB",   "CD2_QTRIB",;
"CD2_PAUTA",    "CD2_COD_MN",   "CD2_FORMU",    "CD3_CLIFOR",   "CD3_LOJA",     "CD3_ITEM",     "CD3_COD",;
"CD3_TPCLAS",   "CD4_COD",      "CD5_TPIMP",    "CD5_DOCIMP",   "CD6_COD",      "CD6_TANQUE",   "CD7_COD",;
"CD7_LOTE",     "CD7_QTDLOT",   "CD7_FABRIC",   "CD7_VALID",    "CD7_REFBAS",   "CD7_TPPROD",   "CD7_PRECO",;
"CD8_COD",      "CD8_TPARMA",   "CD8_NUMARM",   "CD8_DESCR",    "CD9_COD",      "CD9_TPOPER",   "CD9_CHASSI",;
"CD9_TPCOMB",   "CD9_CONVIN",   "CDB_FILIAL",   "CDB_TPMOV",    "CDB_DOC",      "CDB_SERIE",    "CDB_ESPEC",;
"CDB_CLIFOR",   "CDB_LOJA",     "CDB_ITEM",     "CDB_COD",      "CDB_COMPL",    "CDC_FILIAL",   "CDC_TPMOV",;
"CDC_DOC",      "CDC_SERIE",    "CDC_CLIFOR",   "CDC_LOJA",     "CDC_GUIA",     "CDE_FILIAL",   "CDE_TPMOV",;
"CDE_DOC",      "CDE_SERIE",    "CDE_CLIFOR",   "CDE_LOJA",     "CDE_SERREF",   "CDE_IFCOMP",   "CDE_ECFFAB",;
"CDE_ECFCX",    "CDF_FILIAL",   "CDF_TPMOV",    "CDF_DOC",      "CDF_SERIE",    "CDF_CLIFOR",   "CDF_LOJA",;
"CDF_TPTRAN",   "CDF_COLETA",   "CDF_LOJCOL",   "CDF_ENTREG",   "CDF_LOJENT",   "CDF_IFCOMP",   "CDG_FILIAL",;
"CDG_TPMOV",    "CDG_DOC",      "CDG_SERIE",    "CDG_CLIFOR",   "CDG_LOJA",     "CDG_IFCOMP",   "CDG_PROCES",;
"CDG_TPPROC",   "CDH_FILIAL",   "CDH_TIPOIP",   "CDH_TIPOPR",   "CDH_PERIOD",   "CDH_LIVRO",    "CDH_SEQUEN",;
"CDH_DTINI",    "CDH_DTFIM",    "CDH_CONSO",    "CDH_FILDE",    "CDH_FILATE",   "CDH_LINHA",    "CDH_SUBITE",;
"CDH_CODLAN",   "CDH_DESC",     "CDH_VALOR",    "CDH_CLVENC",   "CDH_ESTGNR",   "CDH_GNRE",     "CDH_PRETIT",;
"CDH_NUMTIT",   "CDH_PARTIT",   "CDH_TPTIT",    "CDH_FORTIT",   "CDH_LOJTIT",   "CDH_GNREF3",   "CDL_FILIAL",;
"CDL_DOC",      "CDL_SERIE",    "CDL_ESPEC",    "CDL_CLIENT",   "CDL_LOJA",     "CDL_INDDOC",   "CDL_NUMDE",;
"CDL_DTDE",     "CDL_NATEXP",   "CDL_NRREG",    "CDL_DTREG",    "CDL_CHCEMB",   "CDL_DTCHC",    "CDL_DTAVB",;
"CDL_TPCHC",    "CDL_PAIS",     "CDL_NRMEMO",   "CDL_NFEXP",    "CDL_SEREXP",   "CDL_ESPEXP",   "CDL_EMIEXP",;
"CDL_CHVEXP",   "CDL_QTDEXP",   "CDM_NSEQS",    "CDM_DOCENT",   "CDM_SERIEE",   "CDM_DTENT",    "CDM_DTDGEN",;
"CDM_FORNEC",   "CDM_LJFOR",    "CDM_ITENT",    "CDM_QTDENT",   "CDM_BSENT",    "CDM_ICMENT",   "CDM_ALQENT",;
"CDM_UFENT",    "CDM_NSEQE",    "CDM_SALDO",    "CDM_TIPO",     "CDM_BASMAN",   "CDM_ICMMAN",   "CDM_ESTORN",;
"CDM_BSERET",   "CDM_BSSRET",   "CDM_CFENT",    "CDM_CFSAI",    "CDM_TIPODB",   "CDM_TES",      "CDN_DESCR",;
"CDN_FILIAL",   "CDN_CODISS",   "CDN_CODLST",   "CDO_FILIAL",   "CDO_CODAJU",   "CDO_UF",       "CDO_TPAPUR",;
"CDO_UTILI",    "CDO_SEQUEN",   "CDO_DESCR",    "CDO_DESCR2",   "CDO_VERSAO",   "CDO_DESCD",    "CDP_FILIAL",;
"CDP_TIPOIP",   "CDP_TIPOPR",   "CDP_PERIOD",   "CDP_LIVRO",    "CDP_SEQUEN",   "CDP_DTINI",    "CDP_DTFIM",;
"CDP_CONSF",    "CDP_FILDE",    "CDP_FILATE",   "CDP_LINHA",    "CDP_CODLAN",   "CDP_SEQLIN",   "CDP_DESC",;
"CDP_VALOR",    "CDP_NUMDOC",   "CDP_INDDOC",   "CDP_PRETIT",   "CDP_NUMTIT",   "CDP_PARTIT",   "CDP_TPTIT",;
"CDQ_DTREC",    "CDQ_DOC",      "CDQ_CLIENT",   "CDR_FILIAL",   "CDR_NMTRAN",   "CDR_CDRECP",   "CDR_NMRECP",;
"CDR_CDENT",    "CDR_DTENT",    "CDR_NUMINV",   "CDR_TPMOV",    "CDR_DOC",      "CDR_SERIE",    "CDR_ESPEC",;
"CDR_CLIFOR",   "CDR_LOJA",     "CDR_VERSAO",   "CDR_CDTRAN",   "CDS_FILIAL",   "CDS_PEDCOM",   "CDS_SGLPED",;
"CDS_SEPPEN",   "CDS_TPFORN",   "CDS_UM",       "CDS_DTVALI",   "CDS_PEDREV",   "CDS_CDPAIS",   "CDS_PBRUTO",;
"CDS_PLIQUI",   "CDS_TPMOV",    "CDS_TPCHAM",   "CDS_NUMCHA",   "CDS_DTCHAM",   "CDS_QTDEMB",   "CDS_QTDIT",;
"CDS_LOCENT",   "CDS_PTUSO",    "CDS_TPTRAN",   "CDS_LOTE",     "CDS_CPI",      "CDS_DOC",      "CDS_NFEMB",;
"CDS_SEREMB",   "CDS_CDEMB",    "CDS_AUTFAT",   "CDS_CDITEM",   "CDS_SERIE",    "CDS_ESPEC",    "CDS_CLIFOR",;
"CDS_LOJA",     "CDS_ITEM",     "CDS_PRODUT",   "CDT_FILIAL",   "CDT_TPMOV",    "CDT_SERIE",    "CDT_CLIFOR",;
"CDT_IFCOMP",   "CDT_INDFRT",   "A1_CODLOC",    "A1_VINCULO",   "A1_DTINIV",    "A1_DTFIMV",    "A1_REGPB",;
"A1_ENDNOT",    "A1_CODSIAF",   "A1_FOMEZER",   "A1_RECFET",    "A1_INCULT",    "A1_CONTRIB",   "A2_VINCULO",;
"A2_DTINIV",    "A2_DTFIMV",    "A2_PRSTSER",   "A2_RECFET",    "A2_CODSIAF",   "B1_CODISS",    "B1_PCOFINS",;
"B1_PPIS",      "B1_ESCRIPI",   "B1_FUSTF",     "B1_PIS",       "B1_IVAAJU",    "B1_PRFDSUL",   "B1_CSLL",;
"B1_CODANT",    "B1_COFINS",    "B4_CODISS",    "B5_CODTP",     "BZ_VLR_ICM",   "BZ_INT_ICM",   "BZ_PICMRET",;
"BZ_PICMENT",   "BZ_IPI",       "BZ_VLR_IPI",   "BZ_REDPIS",    "BZ_REDCOF",    "BZ_IRRF",      "BZ_GRTRIB",;
"C5_TPFRETE",   "C5_RECFAUT",   "C6_CODISS",    "C6_CLASFIS",   "C9_CODISS",    "C9_RETOPER",   "D1_II",;
"D1_CLASFIS",   "D1_ABATISS",   "D1_CODISS",    "D1_SLDDEP",    "D1_MARGEM",    "D1_VALANTI",   "D1_ABATMAT",;
"D1_ESTCRED",   "D1_VALFDS",    "D1_ICMNDES",   "D1_RGESPST",   "D1_UFERMS",    "D1_PRFDSUL",   "D1_BASNDES",;
"D2_CODISS",    "D2_CLASFIS",   "D2_VALFDS",    "D2_BASEIRR",   "D2_ESTCRED",   "D2_UFERMS",    "D2_PRFDSUL",;
"D2_MARGEM",    "D3_DTVALID",   "DH_DOC",       "E1_APLVLMN",   "E2_VARIAC",    "F1_II",        "F1_NFELETR",;
"F1_HORNFE",    "F1_CODNFE",    "F1_CHVNFE",    "F1_ESTCRED",   "F1_VALFDS",    "F1_VERBAFO",   "F1_DOCFOL",;
"F1_TPFRETE",   "F2_RECFAUT",   "F2_ESTCRED",   "F2_HORNFE",    "F2_TPFRETE",   "F2_BASEIRR",   "F2_NFELETR",;
"F2_CHVNFE",    "F2_CODNFE",    "F2_VALFDS",    "F3_CODISS",    "F3_MDCAT79",   "F3_CFOEXT",    "F3_CODRSEF",;
"F3_VFECPST",   "F3_CNAE",      "F3_CREDACU",   "F3_CODNFE",    "F3_ANTICMS",   "F3_VALANTI",   "F3_NFELETR",;
"F3_HORNFE",    "F3_ESTCRED",   "F3_CRPREPR",   "F3_CAT102",    "F3_VALFDS",    "F4_TEXTO",     "F4_LFIPI",;
"F4_CONSUMO",   "F4_AGREG",     "F4_DESPICM",   "F4_OBSSOL",    "F4_ISSST",     "F4_IPIPC",     "F4_CRPRST",;
"F4_AGRCOF",    "F4_TPREG",     "F4_CTIPI",     "F4_BCRDCOF",   "F4_AGRPIS",    "F4_CRPRELE",   "F4_CRDPRES",;
"F4_BCRDPIS",   "F4_CRDEST",    "F4_ANTICMS",   "F4_APLIRED",   "F4_ATACVAR",   "F4_APLIIVA",   "F4_CFPS",;
"F4_REDANT",    "F4_ESTCRED",   "F4_BSRURAL",   "F4_PSCFST",    "F4_APLREDP",   "F4_CSTCOF",    "F4_BCPCST",;
"F4_CSTPIS",    "F4_CLFDSUL",   "F4_CALCFET",   "F4_RGESPST",   "F4_PAUTICM",;
"F4_PCREDAC",   "F6_NUMERO",    "F6_EST",       "F6_TIPOIMP",   "F6_VALOR",     "F6_INSC",      "F6_NUMCONV",;
"F6_BANCO",     "F6_AGENCIA",   "F6_DOC",       "F6_SERIE",     "F6_CLIFOR",    "F6_LOJA",      "F6_OPERNF",;
"F6_ACORDO",    "F6_NUMPROC",   "F6_INDPROC",   "F6_DESCOMP",   "F7_ALIQIPI",   "F7_ALIQPIS",   "F7_ALIQCOF",;
"F9_FORNECE",   "F9_NLRE",      "F9_FLRE",      "F9_MOTIVO",    "F9_QTDPARC",   "F9_SLDPARC",   "FM_LOJAFOR",;
"FM_EST",       "FN_NUMERO",    "FO_SERIE",     "FQ_NUMORI",    "FQ_NUMDES",    "FS_FILIAL",;
"FS_AIDF",      "FS_MODELO",    "FS_NUMINI",    "FS_TPIMPR",    "FT_CODISS",    "FT_QUANT",     "FT_ALIQPIS",;
"FT_ALIQCOF",   "FT_NFELETR",   "FT_HORNFE",    "FT_CODNFE",    "FT_RECISS",    "FT_ISSMAT",    "FT_RGESPST",;
"FT_VALFDS",    "FT_PRFDSUL",   "FT_UFERMS",    "FT_ANTICMS",   "FT_BASETST",   "FT_ALIQTST",;
"FT_VALTST",    "FT_VALANTI",   "FT_CSTPIS",    "FT_CSTCOF",    "FT_ALQFECP",   "FT_PAUTST",    "FT_PAUTPIS",;
"FT_VFECPST",   "FT_PAUTIC",    "FT_PAUTIPI",   "FT_PAUTCOF",   "FT_ALIQSOL",   "FT_CRPRRON",   "FT_CRPREPE",;
"FT_CRPRSIM",   "FT_CRPRERO",   "FT_CRPREPR",   "FT_CRPRELE",   "FT_CRDZFM",    "FU_FILIAL",    "FU_TIPOMOV",;
"FU_DOC",       "FU_SERIE",     "FU_ESPECIE",   "FU_CLIFOR",    "FU_LOJA",      "FU_ITEM",      "FU_COD",;
"FU_TPCLASS",   "FU_CLASCON",   "FU_GRPCLAS",   "FU_CLASSIF",   "FU_VALTERC",   "FU_TIPOREC",   "FU_RECEP",;
"FU_LOJAREC",   "FU_CONSTOT",   "FU_VOL115",    "FU_CHV115",    "FU_GRUPT",;
"FX_FILIAL",    "FX_TIPOMOV",   "FX_DOC",       "FX_SERIE",     "FX_ESPECIE",   "FX_CLIFOR",    "FX_LOJA",;
"FX_ITEM",      "FX_COD",       "FX_TPCLASS",   "FX_CLASCON",   "FX_GRPCLAS",   "FX_CLASSIF",   "FX_VALTERC",;
"FX_TIPOREC",   "FX_RECEP",     "FX_LOJAREC",   "FX_TIPSERV",   "FX_DTINI",     "FX_DTFIM",     "FX_PERFIS",;
"FX_AREATER",   "FX_TERMINA",   "FX_VOL115",    "FX_CHV115",    "FX_TPASSIN",   "US_CONTRIB",   "F4_CSOSN",;
"FT_CODBCC",    "FT_INDNTFR",   "CCZ_FILIAL",   "CCZ_TABELA",   "CCZ_COD",      "CCZ_DESC",     "CCF_TPCOMP",;
"CCF_IDSEJU",   "CCF_IDVARA",   "CCF_NATJU",    "CCF_DESCJU",   "CCF_DTSENT",   "CCF_NATAC",    "CCF_DTADM",;
"CD5_DTPPIS",   "CD5_DTPCOF",   "CD5_LOCAL",    "CD5_NDI",      "CD5_DTDI",     "CD5_LOCDES",   "CD5_UFDES",;
"CD5_DTDES",    "CD5_CODEXP",   "CD5_NADIC",    "CD5_SQADIC",   "CD5_CODFAB",   "CD5_VDESDI",   "CDU_PERIOD",;
"CDU_FICHA",    "CDU_PRODUT",   "F4_CODBCC",    "F4_INDNTFR",   "D1_ABATINS",   "A1_PRSTSER",   "A1_ALIFIXA",;
"A1_ENTID",     "F4_AGREGCP",   "CCY_FILIAL",   "CCY_PERIOD",   "CCY_COD",      "CCY_TOTCRD",   "CCY_CREDUT",;
"CCY_CRDISP",   "CCW_FILIAL",   "CCW_PERIOD",   "CCW_COD",      "CCW_TOTCRD",   "CCW_CREDUT",   "CCW_CRDISP",;
"FV_FILIAL",    "FV_NATRET",    "FV_PER",       "FV_TOTRET",    "FV_VLDISP",    "FV_TPREG",     "FV_APURPER",    "FV_MESANO",;
"FW_FILIAL",    "FW_NATRET",    "FW_PER",       "FW_TOTRET",    "FW_VLDISP",    "FW_TPREG",     "FW_APURPER",    "FW_MESANO",;
"CE3_TPOPER",   "F9_TIPO","F9_CODBAIX", "F4_COMPONE",   "D1_CODBAIX",   "CCY_UTIANT",   "CCY_UTIANT",   "CCY_ANO",      "CCY_MES",;
"CCW_ANO",      "CCW_MES"}

Return aRet
CLASS UPDGEN
    //Variaveis da classe
    Data aSX3       As Array HIDDEN
    Data cTabela    As String HIDDEN
    Data cOrdem     As String HIDDEN
    Data cCampo     As String HIDDEN
    Data cTipo      As String HIDDEN
    Data nTamanho   As Integer HIDDEN
    Data nDecimal   As Integer HIDDEN
    Data cTitulo    As String HIDDEN
    Data cDescr     As String HIDDEN
    Data cPicture   As String HIDDEN
    Data cValid     As String HIDDEN
    Data cUsado     As String HIDDEN
    Data cRelac     As String HIDDEN
    Data cF3        As String HIDDEN
    Data nNivel     As Intger HIDDEN
    Data cReserv    As String HIDDEN
    Data cCheck     As String HIDDEN
    Data cTriger    As String HIDDEN
    Data cPropri    As String HIDDEN
    Data cBrowse    As String HIDDEN
    Data cVisual    As String HIDDEN
    Data cContext   As String HIDDEN
    Data cObrigat   As String HIDDEN
    Data cVldUser   As String HIDDEN
    Data cBox       As String HIDDEN
    Data cPictVar   As String HIDDEN
    Data cWhen      As String HIDDEN
    Data cIniBrw    As String HIDDEN
    Data cGrpSXG    As String HIDDEN
    Data cFolder    As String HIDDEN
    Data cPyme      As String HIDDEN
    
    //Métodos classe
    Method New()
    Method Ini()
    Method Add()
    Method ASX3(Value)
    Method Campo(Value)
    Method Tipo(Value)    
    Method Tit(Value)        
    Method Vld(Value)
    Method Usa(Value)
    Method Rlc(Value)
    Method F3(Value)
    Method Nvl(Value)
    Method Rsv(Value)
    Method Chk(Value)
    Method Trg(Value)
    Method Prop(Value)
    Method Brw(Value)
    Method Vsu(Value)
    Method Cntx(Value)
    Method Obr(Value)
    Method VlUser(Value)
    Method Box(Value)
    Method PicVar(Value)
    Method When(Value)
    Method IniBrw(Value)
    Method GRP(Value)
    Method Fld(Value)
    Method Pyme(Value)
    Method SX3(Value)
    Method Hlp(Value)
    
ENDCLASS


//-------------------------------------------------------------------
/*/{Protheus.doc}Método New da Classe


@author Erick G. /Dias
@since 18/02/2015
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD New() Class UPDGEN
    
    Self:Ini()
    
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} Ini()

Método que irá iniciar todas as propriedades da classe para uma nova inclusão.

@author Erick G. /Dias
@since 18/02/2015
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD Ini() Class UPDGEN
    
    Self:cTabela    := ''
    Self:cOrdem     := ''
    Self:cCampo     := ''
    Self:cTipo      := ''
    Self:nTamanho   := 0
    Self:nDecimal   := 0
    Self:cTitulo    := ''
    Self:cDescr     := ''
    Self:cPicture   := ''
    Self:cValid     := ''
    Self:cUsado     := X3_USADO_EMUSO
    Self:cRelac     := ''
    Self:cF3        := ''
    Self:nNivel     := 1
    Self:cReserv    := X3_RESER
    Self:cCheck     := ''
    Self:cTriger    := ''
    Self:cPropri    := 'S'
    Self:cBrowse    := 'S'
    Self:cVisual    := 'A'
    Self:cContext   := 'R'
    Self:cObrigat   := ''
    Self:cVldUser   := ''
    Self:cBox       := ''
    Self:cPictVar   := ''
    Self:cWhen      := ''
    Self:cIniBrw    := ''
    Self:cGrpSXG    := ''
    Self:cFolder    := ''
    Self:cPyme      := 'S'
    
Return

Method Campo(cTab,cCmp,cOrd) Class UPDGEN
	DEFAULT cOrd	:= ''
    Self:cTabela    := cTab
    Self:cCampo     := cCmp
    Self:cOrdem     := cOrd
Return

Method Tipo(cTipo, nTam, nDec, cPic) Class UPDGEN
    Self:cTipo      := cTipo
    Self:nTamanho   := nTam
    Self:nDecimal   := nDec
    Self:cPicture   := cPic
Return

Method Tit(cTitulo, cDescr) Class UPDGEN
    Self:cTitulo    := cTitulo
    Self:cDescr     := cDescr
Return

Method Vld(Value) Class UPDGEN
    Self:cValid     := Value
Return

Method Usa(Value) Class UPDGEN
    Self:cUsado     := Value
Return

Method Rlc(Value) Class UPDGEN
    Self:cRelac     := Value
Return

Method F3(Value) Class UPDGEN
    Self:cF3        := Value
Return

Method Nvl(Value) Class UPDGEN
    Self:nNivel     := Value
Return

Method Rsv(Value) Class UPDGEN
    Self:cReserv    := Value
Return

Method Chk(Value) Class UPDGEN
    Self:cCheck     := Value
Return

Method Trg(Value) Class UPDGEN
    Self:cTriger    := Value
Return

Method Prop(Value) Class UPDGEN
    Self:cPropri    := Value
Return

Method Brw(Value) Class UPDGEN
    Self:cBrowse    := Value
Return

Method Vsu(Value) Class UPDGEN
    Self:cVisual    := Value
Return

Method Cntx(Value) Class UPDGEN
    Self:cContext   := Value
Return

Method Obr(Value) Class UPDGEN
    Self:cObrigat   := Value
Return

Method VlUser(Value) Class UPDGEN
    Self:cVldUser   := Value
Return

Method Box(Value) Class UPDGEN
    Self:cBox       := Value
Return

Method PicVar(Value) Class UPDGEN
    Self:cPictVar   := Value
Return

Method When(Value) Class UPDGEN
    Self:cWhen      := Value
Return

Method IniBrw(Value) Class UPDGEN
    Self:cIniBrw    := Value
Return

Method GRP(Value) Class UPDGEN
    Self:cGrpSXG    := Value
Return

Method Fld(Value) Class UPDGEN
    Self:cFolder    := Value
Return

Method Pyme(Value) Class UPDGEN
    Self:cPyme      := Value
Return

Method SX3(Value) Class UPDGEN
    Self:aSX3       := Value
Return

Method Hlp(Value) Class UPDGEN
    PutHelp('P'+Self:cCampo,Value,Value,Value,.T.)
    Self:Add()
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Add()

Método que adiciona novo item no array da SX3.

@author 
@since 
@version 
/*/
//-------------------------------------------------------------------
METHOD Add() Class UPDGEN
    
    AADD(Self:aSX3,{;
    Self:cTabela,;    //01-X3_ARQUIVO
    Self:cOrdem,;     //02-X3_ORDEM
    Self:cCampo,;     //03-X3_CAMPO
    Self:cTipo,;      //04-X3_TIPO
    Self:nTamanho,;   //05-X3_TAMANHO
    Self:nDecimal,;   //06-X3_DECIMAL
    Self:cTitulo,;    //07-X3_TITULO
    Self:cTitulo,;    //08-X3_TITSPA
    Self:cTitulo,;    //09-X3_TITENG
    Self:cDescr,;     //10-X3_DESCRIC
    Self:cDescr,;     //11-X3_DESCSPA
    Self:cDescr,;     //12-X3_DESCENG
    Self:cPicture,;   //13-X3_PICTURE
    Self:cValid,;     //14-X3_VALID
    Self:cUsado,;     //15-X3_USADO
    Self:cRelac,;     //16-X3_RELACAO
    Self:cF3,;        //17-X3_F3
    Self:nNivel,;     //18-X3_NIVEL
    Self:cReserv,;    //19-X3_RESERV
    Self:cCheck,;     //20-X3_CHECK
    Self:cTriger,;    //21-X3_TRIGGER
    Self:cPropri,;    //22-X3_PROPRI
    Self:cBrowse,;    //23-X3_BROWSE
    Self:cVisual,;    //24-X3_VISUAL
    Self:cContext,;   //25-X3_CONTEXT
    Self:cObrigat,;   //26-X3_OBRIGAT
    Self:cVldUser,;   //27-X3_VLDUSER
    Self:cBox,;       //28-X3_CBOX
    Self:cBox,;       //29-X3_CBOXSPA
    Self:cBox,;       //30-X3_CBOXENG
    Self:cPictVar,;   //31-X3_PICTVAR
    Self:cWhen,;      //32-X3_WHEN
    Self:cIniBrw,;    //33-X3_INIBRW
    Self:cGrpSXG,;    //34-X3_GRPSXG
    Self:cFolder,;    //35-X3_FOLDER
    Self:cPyme})      //36-X3_PYME
    Self:Ini()
    
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} xUPDGrvLog(cFile, cText)

Realiza a escrita do conteudo de cText no arquivo de LOG cFile

@param cFile -> Nome do arquivo a ser criado/editado.
@param cText -> Conteudo a ser gravado.

@owner	SIGAFIS - Livros Fiscais

@author Joao Pellegrini 
@since 11/10/2016
@version 11.0

/*/

//-------------------------------------------------------------------
Function xUPDGrvLog(cFile, cText)
 
Local nHandle := 0 

If !File(cFile)
	nHandle := fCreate(cFile)
Else
	nHandle := fOpen(cFile,FO_READWRITE)
	fSeek(nHandle, 0, FS_END)
EndIF

If nHandle <> -1
	fWrite(nHandle, cText + Chr(13) + Chr(10)) 
	fClose(nHandle)
EndIf

// Saida tambem no console para acompanhamento.
ConOut(cText)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} xUPDLogName

Retorna o caminho e o nome do arquivo de LOG.

@param cEmpresa -> Codigo da Empresa.

@owner	SIGAFIS - Livros Fiscais

@author Joao Pellegrini 
@since 11/10/2016
@version 11.0

/*/

//-------------------------------------------------------------------
Function xUPDLogName(cEmpresa)

Local nRemType := GetRemoteType()
Local cDirLog := GetSrvProfString("StartPath","")
Local cArquivo := ""

//Tratamento para Linux onde a barra e invertida
If nRemType == 2 // REMOTE_LINUX
	If (SubStr(cDirLog, Len(cDirLog), 1) <> "/")
		cDirLog += "/"
	EndIf
Else
	If (SubStr(cDirLog, Len(cDirLog), 1) <> "\")
		cDirLog += "\"
	EndIf
EndIf

cDirLog += + "log_updfis\"

// Cria o diretorio no qual serao gravados os arquivos de LOG.
If Len(Directory(cDirLog + "*.*", "D")) == 0
	MakeDir(cDirLog)
EndIf

cArquivo := cDirLog + "UPDFIS" + "_" + cEmpresa + "_" + DtoS(Date()) + ".txt"

// Grava um arquivo por empresa/data de execucao.
// Caso nao consiga excluir o arquivo anterior, cria um novo adicionando o horario no nome.
If File(cArquivo)
	If FErase(cArquivo) == -1
		cArquivo := cDirLog + "UPDFIS" + "_" + cEmpresa + "_" + DtoS(Date()) + StrTran(Time(),":","") + ".txt"
	EndIf	
EndIf

Return cArquivo
