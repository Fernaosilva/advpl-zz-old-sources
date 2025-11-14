#include "PMSR210.ch"
#include "protheus.ch"


//--------------------------RELEASE 4-------------------------------------------//


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PMSR210R4 ³ Autor ³Paulo Carnelossi       ³ Data ³05/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao do Relatorio para release 4 utilizando obj tReport   ³±±
±±³          ³Relatorio de alocacao de recursos                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³ Manutencao efetuada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PMSR210()
Private oTarefa
Private OITEMTAREFA
Private cTarefa  	:= ""

If PMSBLKINT()
	Return Nil
EndIf

If FindFunction("TRepInUse") .And. TRepInUse()
	PMSR210R4()
Else
	Return PMSR210R3() // Executa versão anterior do fonte
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PMSR210R4 ³ Autor ³Paulo Carnelossi       ³ Data ³05/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao do Relatorio para release 4 utilizando obj tReport   ³±±
±±³          ³Relatorio de alocacao de recursos                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PMSR210R4()
Local aArea		:= GetArea()
Private cAliasAF8 := ""

oReport := ReportDef()

If !Empty(oReport:uParam)
	Pergunte(oReport:uParam,.F.)
EndIf	

oReport:PrintDialog()

RestArea(aArea)
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³Paulo Carnelossi       ³ Data ³04/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local oReport
Local oProjeto
//Local oItemTarefa
Local aOrdem := {}
Local cPerg  := "PMR210"
#IFNDEF TOP
	cAliasAF8 := "AF8"
#ELSE
	cAliasAF8 := GetNextAlias()
#ENDIF

// chamado através da opcao do menu
dbSelectArea("AF8")
dbSetOrder(1)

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

oReport := TReport():New("PMSR210",STR0003, cPerg, ;
			{|oReport| ReportPrint()},;
			STR0001+CRLF+STR0003+CRLF+STR0002 )

//STR0001 //"Este programa tem como objetivo imprimir relatorio "
//STR0002 //"de acordo com os parametros informados pelo usuario."
//STR0003 //"Lista para Cotacao por Projeto"
//STR0003 //"Lista para Cotacao por Projeto"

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
//adiciona ordens do relatorio

oProjeto := TRSection():New(oReport, STR0010,{"AF8", "SA1","AFE"}, aOrdem /*{}*/, .F., .F.) //"Projeto"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRCell():New(oProjeto,	"AF8_PROJET"	,"AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oProjeto,	"AF8_DESCRI"	,"AF8",/*Titulo*/,/*Picture*/,50/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)

TRPosition():New(oProjeto, "SA1", 1, {|| xFilial("SA1") + AF8->AF8_CLIENT})
TRPosition():New(oProjeto, "AFE", 1, {|| xFilial("AFE") + AF8->AF8_PROJET + AF8->AF8_REVISA})

oProjeto:SetLineStyle()

oTarefa := TRSection():New(oProjeto,STR0011,{"AF9"}, aOrdem /*{}*/, .F., .F.)  //"Tarefa"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRCell():New(oTarefa,	"AF9_TAREFA"	,"AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa,	"AF9_DESCRI"	,"AF9",/*Titulo*/,/*Picture*/,50/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)

TRPosition():New(oTarefa, "AF8", 1, {|| xFilial("AF8") + AF9->AF9_PROJET + AF9->AF9_REVISA})
TRPosition():New(oTarefa, "AFE", 1, {|| xFilial("AFE") + AF9->AF9_PROJET + AF9->AF9_REVISA})

oTarefa:SetLineStyle()

oItemTarefa := TRSection():New(oTarefa,STR0012,{"AFA", "AE8", "SB1"}, aOrdem /*{}*/, .F., .F.) //"Item"

TRCell():New(oItemTarefa,	"AFA_PRODUT"	,"AFA",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oItemTarefa,	"AFA_TIPPRO"	,"",STR0015/*Titulo*/,/*Picture*/,8/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oItemTarefa,	"AFA_DESCRI"	,"AFA",/*Titulo*/,/*Picture*/,30/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oItemTarefa,	"AFA_QUANT"		,"AFA",/*Titulo*/,/*Picture*/,30/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oItemTarefa,	"AFA_QUANT1"	,"",STR0013/*Titulo*/,"@E 9,999,999.99"/*Picture*/,12/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oItemTarefa,	"AFA_ANOTAC"	,"",STR0014/*Titulo*/,/*Picture*/,50/*Tamanho*/,/*lPixel*/,{||Repl("_",50)})

TRPosition():New(oItemTarefa, "AE8", 1, {|| xFilial("AE8") + AFA->AFA_RECURS})
//TRPosition():New(oItemTarefa, "SB1", 1, {|| xFilial("SB1") + AFA->AFA_PRODUT})


oItemTarefa:SetHeaderPage()
Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Paulo Carnelossi      ³ Data ³29/05/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³que faz a chamada desta funcao ReportPrint()                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³ExpO1: Objeto TReport                                       ³±±
±±³          ³ExpC2: Alias da tabela de Planilha Orcamentaria (AK1)       ³±±
±±³          ³ExpC3: Alias da tabela de Contas da Planilha (Ak3)          ³±±
±±³          ³ExpC4: Alias da tabela de Revisoes da Planilha (AKE)        ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(  )
Local oProjeto  	:= oReport:Section(1)
Local oTarefa		:= oReport:Section(1):Section(1)
Local oItemTarefa	:= oReport:Section(1):Section(1):Section(1)
Local aProdutos		:= {}
Local aDescri		:= {}
Local cCondicao 	:= ""
Local lUsaAJT		:= .F.
Local nX, nZ, nColAux

dbSelectArea("AF8")
dbSetOrder(1)

dbSelectArea("AF9")
dbSetOrder(1)

dbSelectArea("AFA")
dbSetOrder(1)

oItemTarefa:Cell("AFA_PRODUT")	:SetBlock( {|| IIF( !Empty(AFA->AFA_PRODUT),AFA->AFA_PRODUT,AFA->AFA_RECURS) } )
oItemTarefa:Cell("AFA_TIPPRO")	:SetBlock( {|| "(" + IIF( !Empty(AFA->AFA_PRODUT), "P", "R" ) + ")" } )
oItemTarefa:Cell("AFA_DESCRI")	:SetBlock( {|| IIF( !Empty(AFA->AFA_PRODUT),SB1->B1_DESC, AE8->AE8_DESCRI ) } )
oItemTarefa:Cell("AFA_QUANT")		:SetBlock( {|| AFA->AFA_QUANT } )
oItemTarefa:Cell("AFA_QUANT1")	:SetBlock( {|| (AFA->AFA_CUSTD*PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT,AF9->AF9_HDURAC)) / PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT,AF9->AF9_HDURAC) } )

#IFDEF TOP

	// transforma parametros Range em expressao SQL
	MakeSqlExpr(oReport:uParam)

	// query do relatorio da secao 1
	oProjeto:BeginQuery()	

	BeginSql Alias cAliasAF8
	SELECT AF8_PROJET, AF8_DESCRI, AF8_REVISA, R_E_C_N_O_

	FROM %table:AF8% AF8
	
	WHERE AF8.AF8_FILIAL = %xFilial:AF8% AND 
		AF8.AF8_PROJET >=%Exp:mv_par01% AND
		AF8.AF8_PROJET <=%Exp:mv_par02% AND 
		AF8.%NotDel%

	ORDER BY %Order:AF8%
			
	EndSql 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Metodo EndQuery ( Classe TRSection )                                    ³
	//³                                                                        ³
	//³Prepara o relatório para executar o Embedded SQL.                       ³
	//³                                                                        ³
	//³ExpA1 : Array com os parametros do tipo Range                           ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oProjeto:EndQuery(/*Array com os parametros do tipo Range*/)
	
#ELSE

	// transforma parametros Range em expressao Advpl
	MakeAdvplExpr(oReport:uParam)

	cCondicao := 'AF8_FILIAL == "'+xFilial("AF8")+'".And.' 
	cCondicao += 'AF8_PROJET >= "'+mv_par01+'".And.AF8_PROJET <="'+mv_par02+'"'

	dbSelectArea(cAliasAF8)                
	dbSetOrder(1)
	
	oProjeto:SetFilter(cCondicao,IndexKey())

#ENDIF		

oReport:SetMeter((cAliasAF8)->(LastRec()))

dbSelectArea(cAliasAF8)
dbGoTop()

oProjeto:Init()

While (cAliasAF8)->(!Eof())

    //se for top posiciona no recno do AF8 
	#IFDEF TOP
      AF8->(dbGoto((cAliasAF8)->R_E_C_N_O_))
	#ENDIF

	If oReport:Cancel()
		oReport:PrintText(STR0016)
		Exit
	EndIf

	aProdutos:= {}
	
	If mv_par10 == 1 .OR. (mv_par10 == 2 .AND. AFA->( dbSeek(xFilial("AFA")+AF8->AF8_PROJET+AF8->AF8_REVISA) ))
		
		If AFA->AFA_PRODUT >= mv_par04 .and. AFA->AFA_PRODUT <= mv_par05 
  		
	   	oProjeto:PrintLine()
    	oReport:SkipLine()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³verifica se o projeto usa composicoes unicas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lUsaAJT := AF8ComAJT( AF8->AF8_PROJET )

		// carrega os produtos do projeto/tarefa
		PMR210PR4(@aProdutos, lUsaAJT )
		oReport:ThinLine()
	EndIf 
EndIf
	
	oReport:IncMeter()	 

	dbSelectArea( cAliasAF8 )
	dbSkip()
	
EndDo

oProjeto:Finish()

Return


//-----------------------------RELEASE 3--------------------------------------------//

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PMSR210R3 ³ Autor ³ Cristiano G. da Cunha ³ Data ³ 21.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Lista para Cotacao (Projeto)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PMSR210R3()
Local cDesc1         := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0003 //"Lista para Cotacao por Projeto"
Local titulo         := STR0003 //"Lista para Cotacao por Projeto"
Local nLin           := 80

Local Cabec1         := ""
Local Cabec2         := ""
Local aOrd           := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 132
Private tamanho      := "M"
Private nomeprog     := "PMSR210" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { STR0004, 1, STR0005, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cPerg        := "PMR210"
Private CbTxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "PMSR210" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "AF8"


//          1         2         3         4         5         6         7         8         9         0         1         2         3
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
//Produto               Descricao do Produto                   Quantidade       Custo Standard                    Anotacoes
//123456789012345       123456789012345678901234567890       999.999,9999         9.999.999,99        ________________________________

Cabec1 := STR0006 //"Produto               Descricao do Produto                   Quantidade       Custo Standard                    Anotacoes"

dbSelectArea("AF8")
dbSetOrder(1)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto  de ?                                               ³
//³ MV_PAR02 : Projeto ate ?                                               ³
//³ MV_PAR03 : Nivel ?													   ³
//³ MV_PAR04 : Produto  de ?											   ³
//³ MV_PAR05 : Produto ate ?                                               ³
//³ MV_PAR06 : Grupo  de ?                                                 ³
//³ MV_PAR07 : Grupo ate ?                                                 ³
//³ MV_PAR08 : Imprime ?  1-Todos/2-Com Custo/3-Sem Custo                  ³
//³ MV_PAR09 : Detalhe ?  1-Por Projeto/2-Por Tarefa                       ³
//³ MV_PAR10 : Imprimir recursos sem prod.?  1-sim / 2-nao  /	 			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| Pmr210Imp(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Pmr210Imp ³ Autor ³ Cristiano G. da Cunha ³ Data ³ 21.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao da lista para cotacao dos projetos                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Pmr210Imp(Cabec1,Cabec2,Titulo,nLin)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Pmr210Imp(Cabec1,Cabec2,Titulo,nLin)
Local aProdutos	:= {}
Local nX	   	:= 0
Local cTarefa  	:= ""
Local lUsaAJT	:= .F.

Local aDescri, nZ


dbSelectArea("AF8")
dbSetOrder(1)

dbSelectArea("AF9")
dbSetOrder(1)

dbSelectArea("AFA")
dbSetOrder(1)

dbSelectArea("AF8")
SetRegua(RecCount())
dbSeek(xFilial("AF8")+mv_par01,.T.)
While !Eof() .And. AF8->AF8_FILIAL == xFilial("AF8") .and. AF8->AF8_PROJET <= mv_par02
	
	// verifica o cancelamento pelo usuario
	If lAbortPrint
		@nLin,00 PSAY STR0007 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	// impressao do cabecalho do relatorio
	If nLin > 58
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif
	
	@nLin,00 PSAY __PrtThinLine()
	nLin++
	
	@nLin,00 PSAY STR0008 + AF8->AF8_PROJET + "   : " + AF8->AF8_DESCRI //"PROJETO - "
	nLin++
	
	@nLin,00 PSAY __PrtThinLine()
	nLin++
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³verifica se o projeto usa composicoes unicas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lUsaAJT := AF8ComAJT( AF8->AF8_PROJET )

	// carrega os produtos do projeto/tarefa
	PMR210Produtos( @aProdutos, lUsaAJT )
	
	For nX:= 1 To Len(aProdutos)
		If nLin > 60
			nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin++
		EndIf
		
		// verifica se a impressao e por projeto ou por tarefa
		If (mv_par09 == 2) .And. (cTarefa <> aProdutos[nX,1])
			cTarefa:= aProdutos[nX,1]
			AF9->(dbSetOrder(1))
			AF9->(MsSeek(xFilial("AF9") + AF8->AF8_PROJET + AF8->AF8_REVISA + cTarefa))
			
			If nLin > 57
				nLin:= Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin++
			EndIf
			
			@nLin,00 PSAY __PrtThinLine()
			nLin++
			
			@ nLin,00 PSAY STR0009 + Substr(AF9->AF9_TAREFA, 1, 12) + " : " + AF9->AF9_DESCRI //"Tarefa    - "
			nLin++
			
			@nLin,00 PSAY __PrtThinLine()
			nLin++
			
		EndIf
		
		aDescri := aClone(aProdutos[nX,6])

		@ nLin,00  PSAY ALLTRIM(aProdutos[nX,2])+" ("+aProdutos[nX,5]+")"
		@ nLin,22  PSAY ALLTRIM(aDescri[1])                                                  
		@ nLin,59  PSAY PadL(Transform(aProdutos[nX,3], X3Picture("AFA_QUANT")), 12)
		@ nLin,80  PSAY aProdutos[nX,4]/aProdutos[nX,3] PICTURE "@E 9,999,999.99"
		nLin++

		//imprime o resto da descricao do produto
		For nZ := 2 TO Len(aDescri)
			@ nLin,22  PSAY aDescri[nZ]
			nLin++
		Next nZ
				
	Next nX
	
	aProdutos:= {}
	dbSelectArea("AF8")
	dbSkip() // Avanca o ponteiro do registro no arquivo
	IncRegua()
EndDo

// finaliza a execucao do relatorio
SET DEVICE TO SCREEN

// se impressao em disco, chama o gerenciador de impressao
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PMR210Produtos³ Autor ³Fabio Rogerio Pereira  ³ Data ³ 16.10.02³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Selecao dos produtos que serao impressos					     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PMR210Produtos(aProdutos)                           			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PMR210Produtos( aProdutos, lUsaAJT )
Local nPos	   := 0
Local nQuantAFA:= 0
Local cGrupAFA := ""

dbSelectArea("AF9")
dbGoTop()
dbSeek(xFilial("AF9")+AF8->AF8_PROJET+AF8->AF8_REVISA)
While !AF9->(Eof()) .And. (xFilial("AF9")+AF8->AF8_PROJET+AF8->AF8_REVISA == AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA)
	If !PmrPertence(AF9->AF9_NIVEL,mv_par03)
		dbSelectArea("AF9")
		dbSkip()
		Loop
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³tratamento para projetos que usam composicao unica³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUsaAJT
		DbSelecTArea( "AEL" )
		AEL->( DbSetOrder( 1 ) )
		AEL->( DbSeek( xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
		While AEL->( !Eof() ) .AND. AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA ) == xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA )
			DbSelectArea( "AJY" )
			AJY->( DbSetOrder( 1 ) )
			If AJY->( DbSeek( xFilial( "AJY" ) + AEL->( AEL_PROJET + AEL_REVISA + AEL_INSUMO ) ) )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³filtra o produto conforme os parametros³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If AJY->AJY_PRODUT < mv_par04 .OR. AJY->AJY_PRODUT > mv_par05 .OR. Empty( AJY->AJY_PRODUT )
					AEL->( DbSkip() )
					Loop
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³filtra o grupo do produto ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cGrupAFA := Posicione( "SB1", 1, xFilial( "SB1" ) + AJY->AJY_PRODUT, "B1_GRUPO" )
				If cGrupAFA < mv_par06 .OR. cGrupAFA > mv_par07
					AEL->( DbSkip() )
					Loop
				EndIf

				If (mv_par08 == 2 .AND. AJY->AJY_CUSTD == 0) .OR. (mv_par08 == 3 .AND. AJY->AJY_CUSTD <> 0)
					AEL->( DbSkip() )
					Loop
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica a quantidade da tarefa.³                        
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				// Obtem a quantidade
				If ExistTemplate( "CCTAF3QUANT" ) .AND. ( GetMV( "MV_PMSCCT" ) == "2" )
					nQuantAFA := ExecTemplate( "CCTAFAQUANT",.F.,.F.,{AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA,AJY->AJY_PRODUT,AF9->AF9_QUANT,AEL->AEL_QUANT})
				Else
					nQuantAFA := IIf( GetMV( "MV_PMSCCT" ) == "1", AEL->AEL_QUANT, AEL->AEL_QUANT * AF9->AF9_QUANT )
				EndIf

				If Mv_Par09 == 2 //Imprime por tarefa
					nPos:= aScan(aProdutos,{|x| x[1]+x[2] == AF9->AF9_TAREFA+AJY->AJY_PRODUT	.And. x[5] =="I"})
					If (nPos > 0)
						aProdutos[nPos,3]+= nQuantAFA
						aProdutos[nPos,4]+= nQuantAFA * AJY->AJY_CUSTD
					Else
						aAdd(aProdutos,{AJY->AJY_TAREFA,AJY->AJY_PRODUT,nQuantAFA,AJY->AJY_CUSTD*nQuantAFA,"I",QbTexto(AJY->AJY_DESC, 030, " ")})
					EndIf
				Else
					nPos:= aScan(aProdutos,{|x| x[2] == AJY->AJY_PRODUT	.And. x[5] =="I" })
					If (nPos > 0)
						aProdutos[nPos,3]+= nQuantAFA
						aProdutos[nPos,4]+= nQuantAFA * AJY->AJY_CUSTD
					Else
						aAdd(aProdutos,{"",AJY->AJY_PRODUT,nQuantAFA,AJY->AJY_CUSTD*nQuantAFA,"I",QbTexto(AJY->AJY_DESC, 030, " ")})
					Endif
				EndIf
			EndIf

			AEL->( DbSkip() )
		End

		DbSelectArea( "AEN" )
		AEN->( DbSetOrder( 1 ) )
		AEN->( DbSeek( xFilial( "AEN" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
		Do While !AEN->( Eof() ) .And. AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AEN->( AEN_PROJET + AEN_REVISA + AEN_TAREFA )

			If AF9->AF9_TIPO<>'1' .And. "E" $ PmsTPPrdE( AF9->AF9_TPPRDE )
				nProduc := AF9->AF9_PRODUC
			Else
				nProduc := 1
			EndIf

			ExplodeCU(AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, AEN->AEN_SUBCOM, AF9->AF9_QUANT * AEN->AEN_QUANT, nProduc, @aProdutos)

			AEN->( DbSkip() )
		EndDo

	Else
		// pesquisa os produtos da tarefa
		dbSelectArea("AFA")
		dbSetOrder(1)
		If dbSeek(xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
			While !AFA->(Eof()) .And. (xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA)
				If (mv_par08 == 2 .and. AFA->AFA_CUSTD == 0) .Or. (mv_par08 == 3 .and. AFA->AFA_CUSTD <> 0)
					dbSkip()
					Loop
				EndIf
				
				cGrupAFA := Posicione("SB1",1,xFilial("SB1")+AFA->AFA_PRODUT,"B1_GRUPO")
				If AFA->AFA_PRODUT >= mv_par04 .and. AFA->AFA_PRODUT <= mv_par05 .and. cGrupAFA >= mv_par06 .and. cGrupAFA <= mv_par07
					
					nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT,AF9->AF9_HDURAC)
					
					If Mv_Par09 == 2 //Imprime por tarefa
						
						If mv_par10 == 1 .Or. !Empty(AFA->AFA_PRODUT)
							If !Empty(AFA->AFA_PRODUT)
								nPos:= aScan(aProdutos,{|x| x[1]+x[2] == AFA->AFA_TAREFA+AFA->AFA_PRODUT	.And. x[5] =="P"})
							Else
								nPos:= aScan(aProdutos,{|x| x[1]+x[2] == AFA->AFA_TAREFA+AFA->AFA_RECURS	.And. x[5] =="R" })
							Endif							
							If (nPos > 0)
								aProdutos[nPos,3]+= nQuantAFA
								aProdutos[nPos,4]+= nQuantAFA * AFA->AFA_CUSTD
							Else
								If !Empty(AFA->AFA_PRODUT)
									aAdd(aProdutos,{AFA->AFA_TAREFA,AFA->AFA_PRODUT,nQuantAFA,AFA->AFA_CUSTD*nQuantAFA,"P",QbTexto(Posicione("SB1",1,xFilial("SB1")+AFA->AFA_PRODUT,"B1_DESC"), 030, " ")})
								Else
									aAdd(aProdutos,{AFA->AFA_TAREFA,AFA->AFA_RECURS,nQuantAFA,AFA->AFA_CUSTD*nQuantAFA,"R",QbTexto(Posicione("AE8",1,xFilial("AE8")+AFA->AFA_RECURS,"AE8_DESCRI"), 030, " ")})
	   						Endif
							EndIf
						EndIf
					Else
						If mv_par10 == 1 .Or. !Empty(AFA->AFA_PRODUT)
							If !Empty(AFA->AFA_PRODUT)
								nPos:= aScan(aProdutos,{|x| x[2] == AFA->AFA_PRODUT	.And. x[5] =="P" })
							Else
								nPos:= aScan(aProdutos,{|x| x[2] == AFA->AFA_RECURS	.And. x[5] =="R" })
							Endif							
							If (nPos > 0)
								aProdutos[nPos,3]+= nQuantAFA
								aProdutos[nPos,4]+= nQuantAFA * AFA->AFA_CUSTD
							Else
								If !Empty(AFA->AFA_PRODUT)
									aAdd(aProdutos,{"",AFA->AFA_PRODUT,nQuantAFA,AFA->AFA_CUSTD*nQuantAFA,"P",QbTexto(Posicione("SB1",1,xFilial("SB1")+AFA->AFA_PRODUT,"B1_DESC"), 030, " ")})
								Else
									aAdd(aProdutos,{"",AFA->AFA_RECURS,nQuantAFA,AFA->AFA_CUSTD*nQuantAFA,"R",QbTexto(Posicione("AE8",1,xFilial("AE8")+AFA->AFA_RECURS,"AE8_DESCRI"), 030, " ")})
								Endif
							Endif
						Endif
					EndIf
				EndIf
				
				dbSelectArea("AFA")
				dbSkip()
			End
		EndIf
	EndIf

	AF9->( dbSkip() )
End


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ExplodeCU³ Autor ³ Marcelo Akama                 ³ Data ³12/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Explode a composicao auxiliar para impressao dos recursos          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ExplodeCU(cProjet, cRevisa, cTarefa, cCompun, nQtd, nProdEqp, aProdutos)
Local aArea		:= GetArea()
Local aAreaAJT	:= AJT->(GetArea())
Local aAreaAJX	:= AJX->(GetArea())
Local nQuantAFA	:= 0
Local nProduc	:= 0
Local nDecCst	:= TamSX3("AF9_CUSTO")[2]
Local nCustD
Local cGrupAFA
Local nPos

DbSelectArea( "AJT" )
AJT->( DbSetOrder( 2 ) ) //AJT_FILIAL+AJT_PROJET+AJT_REVISA+AJT_COMPUN
If AJT->( DbSeek( xFilial( "AJT" ) + cProjet + cRevisa + cCompun ) )
	Do While !AJT->( Eof() ) .And. AJT->( AJT_FILIAL+AJT_PROJET+AJT_REVISA+AJT_COMPUN == xFilial( "AJT" ) + cProjet + cRevisa + cCompun )
		// Verifica os insumos e recursos da composicao aux
		DbSelecTArea( "AJU" ) //AJU_FILIAL+AJU_PROJET+AJU_REVISA+AJU_COMPUN+AJU_ITEM
		AJU->( DbSetOrder( 2 ) )
		AJU->( DbSeek( xFilial( "AJU" ) + cProjet + cRevisa + cCompun ) )
		Do While !AJU->( Eof() ) .And. AJU->( AJU_FILIAL + AJU_PROJET + AJU_REVISA + AJU_COMPUN ) == xFilial( "AJU" ) + cProjet + cRevisa + cCompun
			DbSelectArea( "AJY" )
			AJY->( DbSetOrder( 1 ) )
			If AJY->( DbSeek( xFilial( "AJY" ) + AJU->( AJU_PROJET + AJU_REVISA + AJU_INSUMO ) ) )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³filtra o produto conforme os parametros³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If AJY->AJY_PRODUT < mv_par04 .OR. AJY->AJY_PRODUT > mv_par05 .OR. Empty( AJY->AJY_PRODUT )
					AJU->( DbSkip() )
					Loop
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³filtra o grupo do produto ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cGrupAFA := Posicione( "SB1", 1, xFilial( "SB1" ) + AJY->AJY_PRODUT, "B1_GRUPO" )
				If cGrupAFA < mv_par06 .OR. cGrupAFA > mv_par07
					AJU->( DbSkip() )
					Loop
				EndIf

				If (mv_par08 == 2 .AND. AJY->AJY_CUSTD == 0) .OR. (mv_par08 == 3 .AND. AJY->AJY_CUSTD <> 0)
					AJU->( DbSkip() )
					Loop
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica a quantidade da tarefa.³                        
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				// Obtem a quantidade
				nProduc := nProdEqp
				If AJT->AJT_TIPO<>'1' .And. AJU->AJU_GRORGA $ PmsTPPrdE( AJT->AJT_TPPRDE )
					nProduc := AJT->AJT_PRODUC / nProduc
				EndIf

				nQuantAFA	:= AJU->AJU_QUANT
				nQuantAFA	:= pmsTrunca( "2", nQuantAFA/nProduc, nDecCst )
				nQuantAFA	:= pmsTrunca( "2", nQuantAFA * nQtd, nDecCst )

				If Mv_Par09 == 2 //Imprime por tarefa
					nPos:= aScan(aProdutos,{|x| x[1]+x[2] == cTarefa+AJY->AJY_PRODUT	.And. x[5] =="I"})
					If (nPos > 0)
						aProdutos[nPos,3]+= nQuantAFA
						aProdutos[nPos,4]+= nQuantAFA * AJY->AJY_CUSTD
					Else
						aAdd(aProdutos,{AJY->AJY_TAREFA,AJY->AJY_PRODUT,nQuantAFA,AJY->AJY_CUSTD*nQuantAFA,"I",QbTexto(AJY->AJY_DESC, 030, " ")})
					EndIf
				Else
					nPos:= aScan(aProdutos,{|x| x[2] == AJY->AJY_PRODUT	.And. x[5] =="I" })
					If (nPos > 0)
						aProdutos[nPos,3]+= nQuantAFA
						aProdutos[nPos,4]+= nQuantAFA * AJY->AJY_CUSTD
					Else
						aAdd(aProdutos,{"",AJY->AJY_PRODUT,nQuantAFA,AJY->AJY_CUSTD*nQuantAFA,"I",QbTexto(AJY->AJY_DESC, 030, " ")})
					Endif
				EndIf
			EndIf

			AJU->( DbSkip() )

		EndDo

		// Verifica as subcomposicoes da composicao aux
		DbSelectArea( "AJX" )
		AJX->( DbSetOrder( 2 ) )
		AJX->( DbSeek( xFilial( "AJX" ) + cProjet + cRevisa + cCompun ) )
		Do While !AJX->( Eof() ) .And. cProjet + cRevisa + cCompun == AJX->( AJX_PROJET + AJX_REVISA + AJX_COMPUN )

			nProduc := nProdEqp
			If AJT->AJT_TIPO<>'1' .And. "E" $ PmsTPPrdE( AJT->AJT_TPPRDE )
				nProduc := nProduc / AJT->AJT_PRODUC
			EndIf
					
			ExplodeCU(cProjet, cRevisa, cTarefa, AJX->AJX_SUBCOM, AJX->AJX_QUANT * nQtd, nProduc, @aProdutos)

			AJX->( DbSkip() )
		EndDo

		AJT->( DbSkip() )
		
	EndDo
	
EndIf

RestArea(aAreaAJT)
RestArea(aAreaAJX)
RestArea(aArea)

Return

//Função especifica para R4
Static Function PMR210PR4(aProdutos, lUsaAJT)
Local nPos	   := 0
Local nQuantAFA:= 0
Local cGrupAFA := ""
Local nRecAF8  := AF8->(recno())

dbSelectArea("AF9")
dbGoTop()
dbSeek(xFilial("AF9")+AF8->AF8_PROJET+AF8->AF8_REVISA) 
  		
While !AF9->(Eof()) .And. (xFilial("AF9")+AF8->AF8_PROJET+AF8->AF8_REVISA == AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA)
	If !PmrPertence(AF9->AF9_NIVEL,mv_par03)
		dbSelectArea("AF9")
		dbSkip()
		Loop
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³tratamento para projetos que usam composicao unica³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUsaAJT
		DbSelecTArea( "AEL" )
		AEL->( DbSetOrder( 1 ) )
		AEL->( DbSeek( xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
		While AEL->( !Eof() ) .AND. AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA ) == xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA )
			DbSelectArea( "AJY" )
			AJY->( DbSetOrder( 1 ) )
			If AJY->( DbSeek( xFilial( "AJY" ) + AEL->( AEL_PROJET + AEL_REVISA + AEL_INSUMO ) ) )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³filtra o produto conforme os parametros³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If AJY->AJY_PRODUT < mv_par04 .OR. AJY->AJY_PRODUT > mv_par05 .OR. Empty( AJY->AJY_PRODUT )
					AEL->( DbSkip() )
					Loop
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³filtra o grupo do produto ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cGrupAFA := Posicione( "SB1", 1, xFilial( "SB1" ) + AJY->AJY_PRODUT, "B1_GRUPO" )
				If cGrupAFA < mv_par06 .OR. cGrupAFA > mv_par07
					AEL->( DbSkip() )
					Loop
				EndIf

				If (mv_par08 == 2 .AND. AJY->AJY_CUSTD == 0) .OR. (mv_par08 == 3 .AND. AJY->AJY_CUSTD <> 0)
					AEL->( DbSkip() )
					Loop
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica a quantidade da tarefa.³                        
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				// Obtem a quantidade
				If ExistTemplate( "CCTAF3QUANT" ) .AND. ( GetMV( "MV_PMSCCT" ) == "2" )
					nQuantAFA := ExecTemplate( "CCTAFAQUANT",.F.,.F.,{AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA,AJY->AJY_PRODUT,AF9->AF9_QUANT,AEL->AEL_QUANT})
				Else
					nQuantAFA := IIf( GetMV( "MV_PMSCCT" ) == "1", AEL->AEL_QUANT, AEL->AEL_QUANT * AF9->AF9_QUANT )
				EndIf

				If Mv_Par09 == 2 //Imprime por tarefa
					nPos:= aScan(aProdutos,{|x| x[1]+x[2] == AF9->AF9_TAREFA+AJY->AJY_PRODUT	.And. x[5] =="I"})
					If (nPos > 0)
						aProdutos[nPos,3]+= nQuantAFA
						aProdutos[nPos,4]+= nQuantAFA * AJY->AJY_CUSTD
					Else
						aAdd(aProdutos,{AJY->AJY_TAREFA,AJY->AJY_PRODUT,nQuantAFA,AJY->AJY_CUSTD*nQuantAFA,"I",QbTexto(AJY->AJY_DESC, 030, " ")})
					EndIf
				Else
					nPos:= aScan(aProdutos,{|x| x[2] == AJY->AJY_PRODUT	.And. x[5] =="I" })
					If (nPos > 0)
						aProdutos[nPos,3]+= nQuantAFA
						aProdutos[nPos,4]+= nQuantAFA * AJY->AJY_CUSTD
					Else
						aAdd(aProdutos,{"",AJY->AJY_PRODUT,nQuantAFA,AJY->AJY_CUSTD*nQuantAFA,"I",QbTexto(AJY->AJY_DESC, 030, " ")})
					Endif
				EndIf
			EndIf

			AEL->( DbSkip() )
		End

		DbSelectArea( "AEN" )
		AEN->( DbSetOrder( 1 ) )
		AEN->( DbSeek( xFilial( "AEN" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
		Do While !AEN->( Eof() ) .And. AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AEN->( AEN_PROJET + AEN_REVISA + AEN_TAREFA )

			If AF9->AF9_TIPO<>'1' .And. "E" $ PmsTPPrdE( AF9->AF9_TPPRDE )
				nProduc := AF9->AF9_PRODUC
			Else
				nProduc := 1
			EndIf

			ExplodeCU(AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, AEN->AEN_SUBCOM, AF9->AF9_QUANT * AEN->AEN_QUANT, nProduc, @aProdutos)

			AEN->( DbSkip() )
		EndDo

	Else 
		// pesquisa os produtos da tarefa
		dbSelectArea("AFA")
		dbSetOrder(1)  
					
		If dbSeek(xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
			While !AFA->(Eof()) .And. (xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA)
				If (mv_par08 == 2 .and. AFA->AFA_CUSTD == 0) .Or. (mv_par08 == 3 .and. AFA->AFA_CUSTD <> 0)
					dbSkip()
					Loop
				EndIf 
				
				cGrupAFA := Posicione("SB1",1,xFilial("SB1")+AFA->AFA_PRODUT,"B1_GRUPO")
				If AFA->AFA_PRODUT >= mv_par04 .and. AFA->AFA_PRODUT <= mv_par05 .and. cGrupAFA >= mv_par06 .and. cGrupAFA <= mv_par07
					
					nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT,AF9->AF9_HDURAC)
					
					If Mv_Par09 == 2 //Imprime por tarefa
					
						If	Empty(AFA->AFA_PRODUT)
							dbSkip()
					   		Loop					
				   		Endif 
						
						If mv_par10 == 1 .Or. !Empty(AFA->AFA_PRODUT)
							If !Empty(AFA->AFA_PRODUT)
								nPos:= aScan(aProdutos,{|x| x[1]+x[2] == AFA->AFA_TAREFA+AFA->AFA_PRODUT	.And. x[5] =="P"})
							Else
								nPos:= aScan(aProdutos,{|x| x[1]+x[2] == AFA->AFA_TAREFA+AFA->AFA_RECURS	.And. x[5] =="R" })
							Endif							
							If (nPos > 0)
								aProdutos[nPos,3]+= nQuantAFA
								aProdutos[nPos,4]+= nQuantAFA * AFA->AFA_CUSTD
							Elseif AFA->AFA_PRODUT >= mv_par04 .and. AFA->AFA_PRODUT <= mv_par05
								If !Empty(AFA->AFA_PRODUT)
									aAdd(aProdutos,{AFA->AFA_TAREFA,AFA->AFA_PRODUT,nQuantAFA,AFA->AFA_CUSTD*nQuantAFA,"P",QbTexto(Posicione("SB1",1,xFilial("SB1")+AFA->AFA_PRODUT,"B1_DESC"), 030, " ")})
								Else
									aAdd(aProdutos,{AFA->AFA_TAREFA,AFA->AFA_RECURS,nQuantAFA,AFA->AFA_CUSTD*nQuantAFA,"R",QbTexto(Posicione("AE8",1,xFilial("AE8")+AFA->AFA_RECURS,"AE8_DESCRI"), 030, " ")})
	   						Endif
							EndIf
						EndIf
					Else 
						If mv_par10 == 1 .Or. !Empty(AFA->AFA_PRODUT)  
							If !Empty(AFA->AFA_PRODUT)
								nPos:= aScan(aProdutos,{|x| x[2] == AFA->AFA_PRODUT	.And. x[5] =="P" })
							Else
								nPos:= aScan(aProdutos,{|x| x[2] == AFA->AFA_RECURS	.And. x[5] =="R" })
							Endif							
							If (nPos > 0)
								aProdutos[nPos,3]+= nQuantAFA
								aProdutos[nPos,4]+= nQuantAFA * AFA->AFA_CUSTD
							Elseif AFA->AFA_PRODUT >= mv_par04 .and. AFA->AFA_PRODUT <= mv_par05
								If  !Empty(AFA->AFA_PRODUT)
									aAdd(aProdutos,{"",AFA->AFA_PRODUT,nQuantAFA,AFA->AFA_CUSTD*nQuantAFA,"P",QbTexto(Posicione("SB1",1,xFilial("SB1")+AFA->AFA_PRODUT,"B1_DESC"), 030, " ")})
								Else
									aAdd(aProdutos,{"",AFA->AFA_RECURS,nQuantAFA,AFA->AFA_CUSTD*nQuantAFA,"R",QbTexto(Posicione("AE8",1,xFilial("AE8")+AFA->AFA_RECURS,"AE8_DESCRI"), 030, " ")})
								Endif
							Endif
						Endif
					EndIf
					//Valida se a opção de imprimir recursos sem produto seja 2(nao) no mv_par10  
					//e se na tabela AFA o recurso está sem produto na coluna AFA_PRODUT
				   	If mv_par10 == 2 .And. Empty(AFA->AFA_PRODUT) 
						dbSkip()
						Loop					
					Endif		   
				EndIf

				//////////////////////////  R4

				oItemTarefa:Init()
				// finaliza a sessao se mudar de tarefa
				If oTarefa:lPrinting .And. (mv_par09 == 2) .And. (cTarefa <> AFA->AFA_TAREFA )
					oTarefa:Finish()
				EndIf

				// verifica se a impressao e por projeto ou por tarefa
				If (mv_par09 == 2) .And. (cTarefa <> AFA->AFA_TAREFA)
					cTarefa:= AFA->AFA_TAREFA
					AF9->(dbSetOrder(1))
					AF9->(MsSeek(xFilial("AF9") + (cAliasAF8)->AF8_PROJET + (cAliasAF8)->AF8_REVISA + cTarefa))

					oReport:ThinLine()

					If ! oTarefa:lPrinting
						oTarefa:Init()
						oTarefa:PrintLine()
					EndIf

					oReport:ThinLine()

	        EndIf    
	        
	        
				
				IF !Empty(AFA->AFA_PRODUT)
					
					dbSelectArea("SB1")
					dbSetOrder(1)
					SB1->(dbseek(xFilial("SB1")+ AFA->AFA_PRODUT ))
					
			  	ELSE
					
					dbSelectArea("AE8")
					dbSetOrder(1)
					AE8->(dbseek(xFilial("AE8")+ AFA->AFA_RECURS )) 					
									
				ENDIF
                
                dbSelectArea("AFA")
                
				If AFA->AFA_PRODUT >= mv_par04 .and. AFA->AFA_PRODUT <= mv_par05
					oItemTarefa:PrintLine()
                EndIf
                
				If oTarefa:lPrinting
					oTarefa:Finish()
				EndIf
				
				dbSkip()
				
			End
		EndIf
	EndIf
	AF8->(DbGoTo(nRecAF8))
	dbSelectArea("AF9")
	AF9->( dbSkip() )
End

Return
