#include "Protheus.ch"
#include "pmsr080.ch"
#include "pmsicons.ch"
#define CHRCOMP If(aReturn[4]==1,15,18)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PMSR080  ³ Autor ³ Edson Maricate        ³ Data ³ 23.04.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do cronograma financeiro previsto do projeto.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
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
Function PmsR080()

If PMSBLKINT()
	Return Nil
EndIf	

If  TRepInUse()
	PmsR080R4()
Else
    Return PmsR080R3()// Executa versão anterior do fonte
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PMSR080R4³ Autor ³ Edson Maricate        ³ Data ³ 23.04.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do cronograma financeiro previsto do projeto.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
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
Function PmsR080R4()
Local aArea		:= GetArea()
Local cPerg := "PMR080"
// verifica as perguntas selecionadas
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto   de ?                                              ³
//³ MV_PAR02 : Projeto  Ate ?                                              ³
//³ MV_PAR03 : Data projeto de                                    		   ³
//³ MV_PAR04 : Data projeto ate                                   		   ³
//³ MV_PAR05 : Versao ?                                                    ³
//³ MV_PAR06 : Nivel ?                                                     ³
//³ MV_PAR07 : Data de previsao de  ?                                      ³
//³ mv_par08 : Data de previsao Ate ?                                      ³
//³ MV_PAR09 : Aglutina - 1:Diario 2:Semanal 3:Mensal                      ³
//³ MV_PAR10 : Projecao do Valor                                           ³
//³ MV_PAR11 : Recurso De ?                                                ³
//³ MV_PAR12 : Recurso Até ?                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
±±³Programa  ³ReportDef ³ Autor ³Paulo Carnelossi       ³ Data ³29/05/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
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
Static Function ReportDef()
Local oReport
Local oProjeto
Local nX     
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
oReport := TReport():New("PMSR080",STR0002,"PMR080", ;
			{|oReport| ReportPrint(oReport)},;
			STR0001)
//STR0001 //"Este relatorio ira imprimir uma relacao dos projetos, sua estrutura e o cronograma financeiro previsto para execucao do projeto."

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
oProjeto := TRSection():New(oReport,STR0006,{"AF8", "SA1", "AFE"}, {}, .F., .F.) //"Projeto"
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
TRCell():New(oProjeto,	"AF8_PROJET"	,"AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| AF8->AF8_PROJET})
TRCell():New(oProjeto,	"AF8_DESCRI"	,"AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| AF8->AF8_DESCRI})
TRCell():New(oProjeto,	"AF8_CLIENT"	,"AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| AF8->AF8_CLIENT})
TRCell():New(oProjeto,	"AF8_LOJA"		,"AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| AF8->AF8_LOJA})
TRCell():New(oProjeto,	"A1_NOME"		,"SA1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| SA1->A1_NOME})
TRCell():New(oProjeto,	"AFE_REVISA"	,"AFE",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| AFE->AFE_REVISA})
TRCell():New(oProjeto,	"AFE_DATAF"		,"AFE",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| AFE->AFE_DATAF})
TRCell():New(oProjeto,	"AFE_HORAF"		,"AFE",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| AFE->AFE_HORAF})

TRPosition():New(oProjeto, "SA1", 1, {|| xFilial("SA1") + AF8->AF8_CLIENT})
TRPosition():New(oProjeto, "AFE", 1, {|| xFilial("AFE") + AF8->AF8_PROJET + AF8->AF8_REVISA})


oProjeto:SetHeaderPage()

oEdtTarefa := TRSection():New(oReport, STR0017,, {}, .F., .F.) //"Detalhe"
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
TRCell():New(oEdtTarefa,	"AF9_TAREFA"	,"AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| }*/)
TRCell():New(oEdtTarefa,	"AF9_DESCRI"	,"AF9",/*Titulo*/,/*Picture*/,50/*Tamanho*/,/*lPixel*/,/*{|| }*/)


For nX := 1 TO 6   // 6 colunas periodos
	TRCell():New(oEdtTarefa,	"AF9_VALOR"+StrZero(nX,2),,STR0015+" "+Str(nX,1)/*Titulo*/,"@E 999,999,999.99"/*Picture*/,13/*Tamanho*/,/*lPixel*/,/*{|| }*/,,,"RIGHT") //"Valor"
	TRCell():New(oEdtTarefa,	"AF9_PERC"+StrZero(nX,2),,STR0016+" "+Str(nX,1)/*Titulo*/,"@E 999.99%"/*Picture*/,7/*Tamanho*/,/*lPixel*/,/*{|| }*/,,,"RIGHT") //"Perc."
Next
oEdtTarefa:Cell("AF9_DESCRI"):SetLineBreak()

oReport:SetLandScape()

Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor  ³Paulo Carnelossi   º Data ³  29/05/06   º±±
7±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)

Local dAuxFim
Local dAuxIni
Local aAuxImp := {}
Local dStart := dDatabase
Local dFinish := dDatabase
Local lLoop := .T.

Local nValPrj	:= 0

oReport:SetMeter(AF8->(RecCount()))

dbSelectArea("AF8")
dbSeek(xFilial()+mv_par01,.T.)
While !Eof() .And. AF8->AF8_PROJET <= mv_par02 .AND. lLoop
	If  AF8->AF8_DATA > mv_par04 .Or. AF8->AF8_DATA < mv_par03
			dbSkip()
			Loop
	EndIf
	
	oReport:IncMeter()
	
	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial()+AF8->AF8_CLIENT+AF8->AF8_LOJA))
	dbSelectArea("AFE")
	dbSetOrder(1)
	dbSeek(xFilial()+AF8->AF8_PROJET)
	While !Eof() .And. AFE->AFE_FILIAL+AFE->AFE_PROJET==xFilial()+AF8->AF8_PROJET .AND. lLoop
		

		// se a data de início for vazia ou anterior a
		// data de início prevista do projeto,
		// considerar a data de início prevista do
		// projeto
		If Empty(mv_par07) .Or. (!Empty(mv_par07) .And. mv_par07 < AF8->AF8_START)
			dStart := AF8->AF8_START
		Else
			dStart := mv_par07
		EndIf

		// se a data de fim for vazia ou posterior a
		// data de fim prevista do projeto,
		// considerar a data de fim prevista do
		// projeto
		If Empty(mv_par08) .Or. (!Empty(mv_par08) .And. mv_par08 > AF8->AF8_FINISH)
			dFinish := AF8->AF8_FINISH
		Else
			dFinish := mv_par08
		EndIf
		aAuxImp  := {}
		dAuxFim	 := Nil
		Do Case
			Case mv_par09==1
				dAuxIni := dStart
			Case mv_par09==2
				dAuxIni := dStart
				If DOW(dAuxIni)<>1
					dAuxIni -= DOW(dAuxIni)-1
				EndIf
			Case mv_par09==3
				dAuxIni := CTOD("01/"+StrZero(MONTH(dStart),2,0)+"/"+StrZero(YEAR(dStart),4,0))-1
		EndCase

		// verifica as versoes a serem impressas
		// se estiver em branco so imprime a ultima versao. (AF8_REVISA)
		If !PmrPertence(AFE->AFE_REVISA,mv_par05).Or.;
			(Empty(mv_par05).And.AFE->AFE_REVISA!=AF8->AF8_REVISA)
			dbSkip()
			Loop
		EndIf
		aHandle	:= PmsIniCOTP(AF8->AF8_PROJET,AFE->AFE_REVISA, PMS_MAX_DATE)
		nValPrj	:= PmsRetCOTP(aHandle,2,Padr(AF8->AF8_PROJET,Len(AFC->AFC_EDT)))[1]
		Pmr080_AFC(AF8->AF8_PROJET,AFE->AFE_REVISA,AF8->AF8_PROJET,aAuxImp,4)
		While dAuxFim==Nil .Or. dAuxFim < dFinish
			Do Case 
				Case mv_par09 == 1
					dAuxFim := dAuxIni+5
				Case mv_par09==2
					dAuxFim := dAuxIni+(5*7)
				Case mv_par09==3
					dAuxFim := dAuxIni+(5*31)
					dAuxFim := CTOD("01/"+StrZero(MONTH(dAuxFim),2,0)+"/"+StrZero(YEAR(dAuxFim),4,0))-1
			EndCase
			dx := dAuxIni
			While dx <= dAuxFim
				aHandle	:= PmsIniCOTP(AF8->AF8_PROJET,AFE->AFE_REVISA,dx)
				Pmr080_AFC(AF8->AF8_PROJET,AFE->AFE_REVISA,AF8->AF8_PROJET,aAuxImp,2)
				Do Case
					Case mv_par09 == 1
						dx++
					Case mv_par09==2
						dx+= 7
					Case mv_par09==3
						dx+= 35
						dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
				EndCase
			EndDo
			dAuxIni := dx
		EndDo
		
		lLoop := Pmr080_Imp(@oReport,aAuxImp,dStart,dFinish)

		dbSelectArea("AFE")
		dbSkip()
	EndDo

	dbSelectArea("AF8")
	dbSkip()

EndDo


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR080_AFC  ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do detalhe AFC.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PMR080AFC()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Pmr080_AFC(cProjeto,cRevisa,cEDT,aAuxImp,nPosArray)
Local aArea    := {} 
Local aArea2   := {} 
Local x        := 0

Local aNodes := {}
Local nNode  := 0

Local cQuery := ""
Local cAlias := ""

Aadd( aArea, AFC->( GetArea() ) )
Aadd( aArea, AF9->( GetArea() ) )
Aadd( aArea, GetArea() ) 
aArea2 := GetArea()

dbSelectArea("AFC")
dbSetOrder(1)
dbSeek(xFilial()+cProjeto+cRevisa+cEDT)
cProjeto	:= AFC->AFC_PROJET
cRevisa		:= AFC->AFC_REVISA
cEDT		:= AFC->AFC_EDT

If PmrPertence(AFC->AFC_NIVEL,mv_par06).And. PmsChkUser(AFC->AFC_PROJET,,AFC->AFC_EDT,AFC->AFC_EDTPAI,1,"ESTRUT",cRevisa)
	nPosAux := aScan(aAuxImp,{|x|x[1]=="AFC" .And. x[2]==AFC->(REcNo()) })
	If nPosAux <= 0
		aAdd(aAuxImp,{"AFC",AFC->(RecNo()),{},Nil,.T.,0})
		nPosAux := Len(aAuxImp)
	EndIf

	nVal	:= PmsRetCOTP(aHandle,2,AFC->AFC_EDT)[1]
	If nPosArray==4
		aAuxImp[nPosAux][4] := nVal	
	Else
		aAdd(aAuxImp[nPosAux][3],{dx,nVal})
	EndIf
EndIf

cAlias := "AF9"
dbSelectArea(cAlias)
dbSetOrder(2)
#IFDEF TOP
	cAlias := "QRYAF9"
	#DEFINE RECALIAS (cAlias)->R_E_C_N_O_
	#DEFINE QRYWHILE (cAlias)->(!Eof())
	cQuery := "SELECT R_E_C_N_O_, AF9.AF9_ORDEM, AF9.AF9_TAREFA "
	cQuery += "FROM " + RetSqlName("AF9") + " AF9 "
	cQuery += "WHERE "
	cQuery += "AF9.AF9_FILIAL = '" + xFilial("AF9") + "' AND "
	cQuery += "AF9.AF9_PROJET = '" + cProjeto + "' AND "
	cQuery += "AF9.AF9_REVISA = '" + cRevisa + "' AND "
	cQuery += "AF9.AF9_EDTPAI = '" + cEDT + "' AND "
	cQuery += "D_E_L_E_T_ = ' '"
	cQuery += "ORDER BY "+SqlOrder(AF9->(IndexKey()))
	
	cQuery := ChangeQuery(cQuery)
	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.F.,.T.)
	dbSelectArea(cAlias)
#ELSE
	#DEFINE RECALIAS (cAlias)->(RecNo())
	#DEFINE QRYWHILE (cAlias)->(!Eof()) .And. (cAlias)->(xFilial())+cProjeto+cRevisa+cEDT == (cAlias)->(AF9_FILIAL+AF9_PROJET+AF9_REVISA+AF9_EDTPAI)
	dbSeek(xFilial()+cProjeto+cRevisa+cEDT)
#ENDIF
While QRYWHILE
	aAdd(aNodes, {PMS_TASK, RECALIAS,;
	              If(Empty((cAlias)->AF9_ORDEM), "000", (cAlias)->AF9_ORDEM),;
	              (cAlias)->AF9_TAREFA})
	(cAlias)->(dbSkip())
End
#IFDEF TOP
	dbCloseArea()
#ENDIF

cAlias := "AFC"
dbSelectArea(cAlias)
dbSetOrder(2)

#IFDEF TOP
	cAlias := "QRYAFC"
	#DEFINE RECALIAS (cAlias)->R_E_C_N_O_
	#DEFINE QRYWHILE (cAlias)->(!Eof())
	cQuery := "SELECT R_E_C_N_O_, AFC.AFC_ORDEM, AFC.AFC_EDT "
	cQuery += "FROM " + RetSqlName("AFC") + " AFC "
	cQuery += "WHERE "
	cQuery += "AFC.AFC_FILIAL = '" + xFilial("AFC") + "' AND "
	cQuery += "AFC.AFC_PROJET = '" + cProjeto + "' AND "
	cQuery += "AFC.AFC_REVISA = '" + cRevisa + "' AND "
	cQuery += "AFC.AFC_EDTPAI = '" + cEDT + "' AND "
	cQuery += "D_E_L_E_T_ = ' '"
	cQuery += "ORDER BY "+SqlOrder(AFC->(IndexKey()))

	cQuery := ChangeQuery(cQuery)
	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.F.,.T.)
	dbSelectArea(cAlias)
#ELSE
	#DEFINE RECALIAS (cAlias)->(RecNo())
	#DEFINE QRYWHILE (cAlias)->(!Eof()) .And. (cAlias)->(xFilial())+cProjeto+cRevisa+cEDT == (cAlias)->(AFC_FILIAL+AFC_PROJET+AFC_REVISA+AFC_EDTPAI)
	dbSeek(xFilial()+cProjeto+cRevisa+cEDT)
#ENDIF
While QRYWHILE
	aAdd(aNodes, {PMS_WBS, RECALIAS,;
	              If(Empty((cAlias)->AFC_ORDEM), "000", (cAlias)->AFC_ORDEM),;
	              (cAlias)->AFC_EDT})
	(cAlias)->(dbSkip())
End
#IFDEF TOP
	dbCloseArea()
#ENDIF   

RestArea(aArea2)

aSort(aNodes, , , {|x, y| x[3]+x[4] < y[3]+y[4]})

For nNode := 1 To Len(aNodes)
	If aNodes[nNode][1] == PMS_TASK
		// tarefa
		AF9->(dbGoto(aNodes[nNode][2]))
		Pmr080_AF9(AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, aAuxImp, nPosArray)		

	Else
		// EDT
		AFC->(dbGoto(aNodes[nNode][2]))
		Pmr080_AFC(AFC->AFC_PROJET, AFC->AFC_REVISA, AFC->AFC_EDT, aAuxImp, nPosArray)	
	EndIf
Next

For x := 1 to Len(aArea)
	RestArea(aArea[x])
Next
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR080_AF9   ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do detalhe AF9.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PMR080_AF9()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Pmr080_AF9(cProjeto,cRevisa,cTarefa,aAuxImp,nPosArray)
Local aArea		:= {}
Local x			:= 0

Aadd( aArea, AF9->( GetArea() ) )
Aadd( aArea, GetArea() )

dbSelectArea("AF9")

If PmrPertence(AF9->AF9_NIVEL,mv_par06).And.PmsChkUser(AF9->AF9_PROJET,AF9->AF9_TAREFA,,AF9->AF9_EDTPAI,1,"ESTRUT",cRevisa)
	If PMR080Rec()
		nPosAux := aScan(aAuxImp,{|x|x[1]=="AF9" .And. x[2]==AF9->(REcNo()) })
		If nPosAux <= 0
			aAdd(aAuxImp,{"AF9",AF9->(RecNo()),{},Nil,.T.,0})
			nPosAux := Len(aAuxImp)
		EndIf
		nVal := PmsRetCOTP(aHandle,1,AF9->AF9_TAREFA)[1]
		If nPosArray==4
			aAuxImp[nPosAux][4] := nVal	
		Else
			aAdd(aAuxImp[nPosAux][3],{dx,nVal})
		EndIf
	Endif	
EndIf

For x := 1 to Len(aArea)
	RestArea(aArea[x])
Next	


Return



Function Pmr080_Imp(oReport, aAuxImp, dStart, dFinish)
Local oProjeto := oReport:Section(1)
Local oEdtTarefa := oReport:Section(2)
Local dAuxFim
Local dAuxIni
Local dCabFim
Local nX		:= 0
Local aDtCabec  := {}                       
Local lRet := .T.

oReport:OnPageBreak({||oProjeto:PrintLine(), oReport:ThinLine()})

oProjeto:Init()

Do Case
	Case mv_par09==1
		dAuxIni := dStart
	Case mv_par09==2
		dAuxIni := dStart
		If DOW(dAuxIni)<>1
			dAuxIni -= DOW(dAuxIni)-1
		EndIf
	Case mv_par09==3
		dAuxIni := CTOD("01/"+StrZero(MONTH(dStart),2,0)+"/"+StrZero(YEAR(dStart),4,0))-1
EndCase
dCabIni := dAuxIni

Do Case 
	Case mv_par09 == 1
		dCabFim := dCabIni+5
	Case mv_par09==2
		dCabFim := dCabIni+(5*7)
	Case mv_par09==3
		dCabFim := dCabIni+(5*31)
		dCabFim := CTOD("01/"+StrZero(MONTH(dCabFim),2,0)+"/"+StrZero(YEAR(dCabFim),4,0))-1
EndCase

dx := dCabIni
While dx <= dCabFim
	aAdd(aDtCabec, DTOC(dx))
	Do Case
		Case mv_par09 == 1
			dx++
		Case mv_par09==2
			dx+= 7
		Case mv_par09==3
			dx+= 35
			dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
	EndCase
End

For nX := 1 TO 6 // 6 COLUNAS DE PERIODOS
    
	If Len(aDtCabec) >= nX
		oEdtTarefa:Cell("AF9_VALOR"+StrZero(nX,2)):SetTitle(aDtCabec[nX]+CRLF+STR0015) //"Valor"
	Else	
		oEdtTarefa:Cell("AF9_VALOR"+StrZero(nX,2)):SetTitle(CRLF+STR0015) //"Valor"
	EndIf
	oEdtTarefa:Cell("AF9_PERC"+StrZero(nX,2)):SetTitle(CRLF+STR0016) //"Perc."

Next

While (dAuxFim==Nil .Or. dAuxFim < dFinish) .AND. !oReport:Cancel()

	Do Case 
		Case mv_par09 == 1
			dAuxFim := dAuxIni+5
		Case mv_par09==2
			dAuxFim := dAuxIni+(5*7)
		Case mv_par09==3
			dAuxFim := dAuxIni+(5*31)
			dAuxFim := CTOD("01/"+StrZero(MONTH(dAuxFim),2,0)+"/"+StrZero(YEAR(dAuxFim),4,0))-1
	EndCase

	oEdtTarefa:Init()

	For nx := 1 to Len(aAuxImp)
	
		If aAuxImp[nx][1]=="AFC"
			AFC->(dbGoto(aAuxImp[nx,2]))
		Else
			AF9->(dbGoto(aAuxImp[nx,2]))
		EndIf
	
		oEdtTarefa:Cell("AF9_TAREFA"):SetValue(Eval({||If(aAuxImp[nx][1]=="AFC", ;
													AFC->AFC_EDT, AF9->AF9_TAREFA)}))
		oEdtTarefa:Cell("AF9_DESCRI"):SetValue(Eval({||If(aAuxImp[nx][1]=="AFC", ;
														  Repli(".",Val(AFC->AFC_NIVEL)-1)+AFC->AFC_DESCRI, ;
													      Repli(".",Val(AF9->AF9_NIVEL)-1)+AF9->AF9_DESCRI)}))
		nColuna := 0
		dx := dAuxIni
		While dx <= dAuxFim
			If !Empty(aAuxImp[nx,3])
				nPos := aScan(aAuxImp[nx][3],{|x|x[1]==dx})
				If nPos > 0 .And. aAuxImp[nx,5]
					oEdtTarefa:Cell("AF9_VALOR"+StrZero(nColuna+1,2)):SetValue(Eval({||If(mv_par10==1,aAuxImp[nx,3,npos,2],aAuxImp[nx,3,npos,2]-aAuxImp[nx,6])}))
					oEdtTarefa:Cell("AF9_PERC"+StrZero(nColuna+1,2)):SetValue(Eval({||If(mv_par10==1,aAuxImp[nx,3,npos,2],aAuxImp[nx,3,npos,2]-aAuxImp[nx,6])/aAuxImp[nx,4]*100}))
					aAuxImp[nx][6] := aAuxImp[nx,3,npos,2]
					If (aAuxImp[nx,3,npos,2]/aAuxImp[nx,4]*100) >= 100
						aAuxImp[nx,5] := .F.
					EndIf
				Else
					oEdtTarefa:Cell("AF9_VALOR"+StrZero(nColuna+1,2)):SetValue(0)//Block({||0})
					oEdtTarefa:Cell("AF9_PERC"+StrZero(nColuna+1,2)):SetValue(0)//Block({||0})
				EndIf
			EndIf
			Do Case
				Case mv_par09 == 1
					dx++
				Case mv_par09==2
					dx+= 7
				Case mv_par09==3
					dx+= 35
					dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
			EndCase
			nColuna++
		End
		
		oEdtTarefa:PrintLine()
		
	Next
    
    oEdtTarefa:Finish()
    
	dAuxIni := dx
	dCabIni := dx
	Do Case 
		Case mv_par09 == 1
			dCabFim := dCabIni+5
		Case mv_par09==2
			dCabFim := dCabIni+(5*7)
		Case mv_par09==3
			dCabFim := dCabIni+(5*31)
			dCabFim := CTOD("01/"+StrZero(MONTH(dCabFim),2,0)+"/"+StrZero(YEAR(dCabFim),4,0))-1
	EndCase
	dx := dCabIni
	aDtCabec := {}
	While dx <= dCabFim
		aAdd(aDtCabec, DTOC(dx))
		Do Case
			Case mv_par09 == 1
				dx++
			Case mv_par09==2
				dx+= 7
			Case mv_par09==3
				dx+= 35
				dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
		EndCase
	End

	For nX := 1 TO 6 // 6 COLUNAS DE PERIODOS
		If Len(aDtCabec) >= nX
			oEdtTarefa:Cell("AF9_VALOR"+StrZero(nX,2)):SetTitle(aDtCabec[nX]+CRLF+STR0015) //"Valor"
		Else	
			oEdtTarefa:Cell("AF9_VALOR"+StrZero(nX,2)):SetTitle(CRLF+STR0015) //"Valor"
		EndIf
		oEdtTarefa:Cell("AF9_PERC"+StrZero(nX,2)):SetTitle(CRLF+STR0016) //"Perc."
	Next

End

// verifica o cancelamento pelo usuario..
If oReport:Cancel()	
	oReport:SkipLine()
	oReport:PrintText(STR0018) //"*** CANCELADO PELO OPERADOR ***"
	lRet := .F.
EndIf

oProjeto:Finish()

oReport:EndPage()

Return lRet

//-------------------------------------RELEASE 3-----------------------------//

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PMSR080R3³ Autor ³ Edson Maricate        ³ Data ³ 23.04.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do cronograma financeiro previsto do projeto.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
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

Function PMSR080R3()

// define variáveis
Local cDesc1   := STR0001 //"Este relatorio ira imprimir uma relacao dos projetos, sua estrutura e o cronograma financeiro previsto para execucao do projeto."
Local cDesc2   := ""
Local cDesc3   := ""
Local cString  := "AF8"
Local lDic     := .F.
Local lComp    := .T.
Local lFiltro  := .T.
Local wnrel    := "PMSR080"

Private nomeprog 	:= "PMSR080"


// caso ultrapasse, utiliza o tamanho grande de Lay-Out
Private Titulo  := STR0002 //"Cronograma Financeiro Previsto"
Private Tamanho := "G"   // P/M/G
Private Limite  := 220 // 80/132/220
Private nli     := 100 // Contador de Linhas
Private aOrdem  := {}  // Ordem do Relatorio
Private cPerg   := "PMR080"  // Pergunta do Relatorio
Private aReturn := { STR0003, 1,STR0004, 1, 2, 1, "",1 } //"Zebrado"###"Administracao"
						//[1] Reservado para Formulario
						//[2] Reservado para N§ de Vias
						//[3] Destinatario
						//[4] Formato => 1-Comprimido 2-Normal
						//[5] Midia   => 1-Disco 2-Impressora
						//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
						//[7] Expressao do Filtro
						//[8] Ordem a ser selecionada
						//[9]..[10]..[n] Campos a Processar (se houver)

Private lEnd    := .F.// Controle de cancelamento do relatorio
Private m_pag   := 1  // Contador de Paginas
Private nLastKey:= 0  // Controla o cancelamento da SetPrint e SetDefault

// verifica as perguntas selecionadas
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto   de ?                                              ³
//³ MV_PAR02 : Projeto  Ate ?                                              ³
//³ MV_PAR03 : Data projeto de                                    		   ³
//³ MV_PAR04 : Data projeto ate                                   		   ³
//³ MV_PAR05 : Versao ?                                                    ³
//³ MV_PAR06 : Nivel ?                                                     ³
//³ MV_PAR07 : Data de previsao de  ?                                      ³
//³ mv_par08 : Data de previsao Ate ?                                      ³
//³ MV_PAR09 : Aglutina - 1:Diario 2:Semanal 3:Mensal                      ³
//³ MV_PAR10 : Projecao do Valor                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)


wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,aOrdem,lComp,Tamanho,lFiltro)
If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter() //Set Filter to
	Return
Endif
SetDefault(aReturn,cString)
If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter() //Set Filter to
	Return
Endif

RptStatus({|lEnd| PMRDet080(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

Set Device To Screen
Set Printer To
If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMRDet080   ³ Autor ³ Edson Maricate      ³ Data ³28.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do detalhe da estrutura e do cronograma.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PmrDet080(cPar1, nPar1, aPar1, lPar1)                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PmrDet080(lEnd,wnRel,cString,NomeProg,Titulo)
Local dAuxFim
Local dAuxIni
Local aAuxImp := {}
Local dStart, dFinish

PRIVATE nValPrj	:= 0
Private Cabec1 		:= ""
Private Cabec2 		:= ""
Private lIniData	:= Empty(mv_par07).Or.empty(mv_par08)

If Empty(aReturn[7])
	aReturn[7] := ".T."
EndIf

PmsNewProc()

dbSelectArea("AF8")
dbSeek(xFilial()+mv_par01,.T.)
While !Eof() .And. AF8->AF8_PROJET <= mv_par02 .AND. !lAbortPrint
	If  AF8->AF8_DATA > mv_par04 .Or. AF8->AF8_DATA < mv_par03 .Or.;
		!&( aReturn[7] )
			dbSkip()
			Loop
	EndIf
	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial()+AF8->AF8_CLIENT+AF8->AF8_LOJA))
	dbSelectArea("AFE")
	dbSetOrder(1)
	dbSeek(xFilial()+AF8->AF8_PROJET)
	While !Eof() .And. AFE->AFE_FILIAL+AFE->AFE_PROJET==xFilial()+AF8->AF8_PROJET
		
		If Empty(mv_par07) .Or. (!Empty(mv_par07) .And. mv_par07 < AF8->AF8_START)
			dStart := AF8->AF8_START
		Else
			dStart := mv_par07
		EndIf
		
		If Empty(mv_par08) .Or. (!Empty(mv_par08) .And. mv_par08 > AF8->AF8_FINISH)
			dFinish := AF8->AF8_FINISH
		Else
			dFinish := mv_par08
		EndIf
		aAuxImp  := {}
		dAuxFim	 := Nil
		Do Case
			Case mv_par09==1
				dAuxIni := dStart
			Case mv_par09==2
				dAuxIni := dStart
				If DOW(dAuxIni)<>1
					dAuxIni -= DOW(dAuxIni)-1
				EndIf
			Case mv_par09==3
				dAuxIni := CTOD("01/"+StrZero(MONTH(dStart),2,0)+"/"+StrZero(YEAR(dStart),4,0))-1
		EndCase

		// verifica as versoes a serem impressas
		// se estiver em branco so imprime a ultima versao. (AF8_REVISA)
		If !PmrPertence(AFE->AFE_REVISA,mv_par05).Or.;
			(Empty(mv_par05).And.AFE->AFE_REVISA!=AF8->AF8_REVISA)
			dbSkip()
			Loop
		EndIf
		aHandle	:= PmsIniCOTP(AF8->AF8_PROJET,AFE->AFE_REVISA,PMS_MAX_DATE)
		nValPrj	:= PmsRetCOTP(aHandle,2,Padr(AF8->AF8_PROJET,Len(AFC->AFC_EDT)))[1]
		Pmr080AFC(AF8->AF8_PROJET,AFE->AFE_REVISA,AF8->AF8_PROJET,aAuxImp,4)
		While dAuxFim==Nil .Or. dAuxFim < dFinish
			Do Case 
				Case mv_par09 == 1
					dAuxFim := dAuxIni+5
				Case mv_par09==2
					dAuxFim := dAuxIni+(5*7)
				Case mv_par09==3
					dAuxFim := dAuxIni+(5*31)
					dAuxFim := CTOD("01/"+StrZero(MONTH(dAuxFim),2,0)+"/"+StrZero(YEAR(dAuxFim),4,0))-1
			EndCase
			dx := dAuxIni
			While dx <= dAuxFim
				aHandle	:= PmsIniCOTP(AF8->AF8_PROJET,AFE->AFE_REVISA,dx)
				Pmr080AFC(AF8->AF8_PROJET,AFE->AFE_REVISA,AF8->AF8_PROJET,aAuxImp,2)
				Do Case
					Case mv_par09 == 1
						dx++
					Case mv_par09==2
						dx+= 7
					Case mv_par09==3
						dx+= 35
						dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
				EndCase
			EndDo
			dAuxIni := dx
		EndDo
		
		Pmr080Imp(aAuxImp, dStart, dFinish)
		Roda(0,"",Tamanho)
		dbSelectArea("AFE")
		dbSkip()
	EndDo
	dbSelectArea("AF8")
	dbSkip()
EndDo

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR080AFC   ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do detalhe AFC.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PMR080AFC()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Pmr080AFC(cProjeto,cRevisa,cEDT,aAuxImp,nPosArray)
Local aArea    := {}
Local x        := 0

Local aNodes := {}
Local nNode  := 0

Local cQuery := ""
Local cAlias := ""

Aadd( aArea, AFC->( GetArea() ) )
Aadd( aArea, AF9->( GetArea() ) )
Aadd( aArea, GetArea() )

dbSelectArea("AFC")
dbSetOrder(1)
dbSeek(xFilial()+cProjeto+cRevisa+cEDT)
cProjeto	:= AFC->AFC_PROJET
cRevisa		:= AFC->AFC_REVISA
cEDT		:= AFC->AFC_EDT

If PmrPertence(AFC->AFC_NIVEL,mv_par06).And. PmsChkUser(AFC->AFC_PROJET,,AFC->AFC_EDT,AFC->AFC_EDTPAI,1,"ESTRUT",cRevisa)
	nPosAux := aScan(aAuxImp,{|x|x[1]=="AFC" .And. x[2]==AFC->(REcNo()) })
	If nPosAux <= 0
		aAdd(aAuxImp,{"AFC",AFC->(RecNo()),{},Nil,.T.,0})
		nPosAux := Len(aAuxImp)
	EndIf
	PmsIncProc()
	nVal	:= PmsRetCOTP(aHandle,2,AFC->AFC_EDT)[1]
	If nPosArray==4
		aAuxImp[nPosAux][4] := nVal	
	Else
		aAdd(aAuxImp[nPosAux][3],{dx,nVal})
	EndIf
EndIf

cAlias := "AF9"
dbSelectArea(cAlias)
dbSetOrder(2)
#IFDEF TOP
	cAlias := "QRYAF9"
	#DEFINE RECALIAS (cAlias)->R_E_C_N_O_
	#DEFINE QRYWHILE (cAlias)->(!Eof())
	cQuery := "SELECT R_E_C_N_O_, AF9.AF9_ORDEM, AF9.AF9_TAREFA "
	cQuery += "FROM " + RetSqlName("AF9") + " AF9 "
	cQuery += "WHERE "
	cQuery += "AF9.AF9_FILIAL = '" + xFilial("AF9") + "' AND "
	cQuery += "AF9.AF9_PROJET = '" + cProjeto + "' AND "
	cQuery += "AF9.AF9_REVISA = '" + cRevisa + "' AND "
	cQuery += "AF9.AF9_EDTPAI = '" + cEDT + "' AND "
	cQuery += "D_E_L_E_T_ = ' '"
	cQuery += "ORDER BY "+SqlOrder(AF9->(IndexKey()))
	
	cQuery := ChangeQuery(cQuery)
	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.F.,.T.)
	dbSelectArea(cAlias)
#ELSE
	#DEFINE RECALIAS (cAlias)->(RecNo())
	#DEFINE QRYWHILE (cAlias)->(!Eof()) .And. (cAlias)->(xFilial())+cProjeto+cRevisa+cEDT == (cAlias)->(AF9_FILIAL+AF9_PROJET+AF9_REVISA+AF9_EDTPAI)
	dbSeek(xFilial()+cProjeto+cRevisa+cEDT)
#ENDIF
While QRYWHILE
	aAdd(aNodes, {PMS_TASK, RECALIAS,;
	              If(Empty((cAlias)->AF9_ORDEM), "000", (cAlias)->AF9_ORDEM),;
	              (cAlias)->AF9_TAREFA})
	(cAlias)->(dbSkip())
End
#IFDEF TOP
	dbCloseArea()
#ENDIF

cAlias := "AFC"
dbSelectArea(cAlias)
dbSetOrder(2)

#IFDEF TOP
	cAlias := "QRYAFC"
	#DEFINE RECALIAS (cAlias)->R_E_C_N_O_
	#DEFINE QRYWHILE (cAlias)->(!Eof())
	cQuery := "SELECT R_E_C_N_O_, AFC.AFC_ORDEM, AFC.AFC_EDT "
	cQuery += "FROM " + RetSqlName("AFC") + " AFC "
	cQuery += "WHERE "
	cQuery += "AFC.AFC_FILIAL = '" + xFilial("AFC") + "' AND "
	cQuery += "AFC.AFC_PROJET = '" + cProjeto + "' AND "
	cQuery += "AFC.AFC_REVISA = '" + cRevisa + "' AND "
	cQuery += "AFC.AFC_EDTPAI = '" + cEDT + "' AND "
	cQuery += "D_E_L_E_T_ = ' '"
	cQuery += "ORDER BY "+SqlOrder(AFC->(IndexKey()))

	cQuery := ChangeQuery(cQuery)
	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.F.,.T.)
	dbSelectArea(cAlias)
#ELSE
	#DEFINE RECALIAS (cAlias)->(RecNo())
	#DEFINE QRYWHILE (cAlias)->(!Eof()) .And. (cAlias)->(xFilial())+cProjeto+cRevisa+cEDT == (cAlias)->(AFC_FILIAL+AFC_PROJET+AFC_REVISA+AFC_EDTPAI)
	dbSeek(xFilial()+cProjeto+cRevisa+cEDT)
#ENDIF
While QRYWHILE
	aAdd(aNodes, {PMS_WBS, RECALIAS,;
	              If(Empty((cAlias)->AFC_ORDEM), "000", (cAlias)->AFC_ORDEM),;
	              (cAlias)->AFC_EDT})
	(cAlias)->(dbSkip())
End
#IFDEF TOP
	dbCloseArea()
#ENDIF

aSort(aNodes, , , {|x, y| x[3]+x[4] < y[3]+y[4]})

For nNode := 1 To Len(aNodes)
	If aNodes[nNode][1] == PMS_TASK
		// tarefa
		AF9->(dbGoto(aNodes[nNode][2]))
		Pmr080AF9(AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, aAuxImp, nPosArray)		

	Else
		// EDT
		AFC->(dbGoto(aNodes[nNode][2]))
		Pmr080AFC(AFC->AFC_PROJET, AFC->AFC_REVISA, AFC->AFC_EDT, aAuxImp, nPosArray)	
	EndIf
Next

For x := 1 to Len(aArea)
	RestArea(aArea[x])
Next
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR080AF9   ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do detalhe AF9.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PMR080AF9()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Pmr080AF9(cProjeto,cRevisa,cTarefa,aAuxImp,nPosArray)
Local aArea		:= {}
Local x			:= 0

Aadd( aArea, AF9->( GetArea() ) )
Aadd( aArea, GetArea() )

dbSelectArea("AF9")
If PmrPertence(AF9->AF9_NIVEL,mv_par06).And.PmsChkUser(AF9->AF9_PROJET,AF9->AF9_TAREFA,,AF9->AF9_EDTPAI,1,"ESTRUT",cRevisa)
	If PMR080Rec()
		nPosAux := aScan(aAuxImp,{|x|x[1]=="AF9" .And. x[2]==AF9->(REcNo()) })
		If nPosAux <= 0
			aAdd(aAuxImp,{"AF9",AF9->(RecNo()),{},Nil,.T.,0})
			nPosAux := Len(aAuxImp)
		EndIf
		nVal := PmsRetCOTP(aHandle,1,AF9->AF9_TAREFA)[1]
		If nPosArray==4
			aAuxImp[nPosAux][4] := nVal	
		Else
			aAdd(aAuxImp[nPosAux][3],{dx,nVal})
		EndIf
	Endif	
EndIf

For x := 1 to Len(aArea)
	RestArea(aArea[x])
Next	


Return



Function Pmr080Imp(aAuxImp, dStart, dFinish)

Local dAuxFim
Local dAuxIni
Local dCabFim
Local nX		:= 0
                         
//                 EDT/TAREFA                      |          01/01/2002       |          01/01/2002       |          01/01/2002       |          01/01/2002       |          01/01/2002       |          01/01/2002       |
//                                                 |       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|
//23456789012 123456789012345678901234567890123456 | 999,999,999,999.99 | 999% | 999,999,999,999.99 | 999% | 999,999,999,999.99 | 999% | 999,999,999,999.99 | 999% | 999,999,999,999.99 | 999% | 999,999,999,999.99 | 999% |

Cabec1 := STR0012 //"                  EDT/TAREFA                      |"
Cabec2 := STR0013 //"                                                  |       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|"
Do Case
	Case mv_par09==1
		dAuxIni := dStart
	Case mv_par09==2
		dAuxIni := dStart
		If DOW(dAuxIni)<>1
			dAuxIni -= DOW(dAuxIni)-1
		EndIf
	Case mv_par09==3
		dAuxIni := CTOD("01/"+StrZero(MONTH(dStart),2,0)+"/"+StrZero(YEAR(dStart),4,0))-1
EndCase
dCabIni := dAuxIni

Do Case 
	Case mv_par09 == 1
		dCabFim := dCabIni+5
	Case mv_par09==2
		dCabFim := dCabIni+(5*7)
	Case mv_par09==3
		dCabFim := dCabIni+(5*31)
		dCabFim := CTOD("01/"+StrZero(MONTH(dCabFim),2,0)+"/"+StrZero(YEAR(dCabFim),4,0))-1
EndCase

dx := dCabIni
While dx <= dCabFim
	Cabec1 += SPACE(10)+DTOC(dx)+SPACE(17-Len(DTOC(dx)))+"|"
	Do Case
		Case mv_par09 == 1
			dx++
		Case mv_par09==2
			dx+= 7
		Case mv_par09==3
			dx+= 35
			dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
	EndCase
End
nLi	:= 0
nli := cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
nLi++
@ nLi,000 PSAY STR0006+" : "+AF8->AF8_PROJET + "  "+AF8->AF8_DESCRI  //"Projeto : "
nLi++
@ nLi,000 PSAY STR0007+AF8->AF8_CLIENT+"/"+AF8->AF8_LOJA+" - "+SA1->A1_NOME  //"Cliente : "
nLi++
@ nLi,000 PSAY STR0008+AFE->AFE_REVISA+"  "+STR0009+DTOC(AFE->AFE_DATAF) + "-" + AFE->AFE_HORAF  //"Versao :"###"Data : "
nLi++
nLi++
While dAuxFim==Nil .Or. dAuxFim < dFinish
	// verifica o cancelamento pelo usuario..
	If lAbortPrint
		@nLi,01 PSAY STR0018 //"*** Cancelado pelo Usuario ***"
		Exit
	Endif
 
	Do Case 
		Case mv_par09 == 1
			dAuxFim := dAuxIni+5
		Case mv_par09==2
			dAuxFim := dAuxIni+(5*7)
		Case mv_par09==3
			dAuxFim := dAuxIni+(5*31)
			dAuxFim := CTOD("01/"+StrZero(MONTH(dAuxFim),2,0)+"/"+StrZero(YEAR(dAuxFim),4,0))-1
	EndCase
	For nx := 1 to Len(aAuxImp)
		If nli > 58
			nLi	:= 0
			nli := cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
			nLi++
		EndIf
		If aAuxImp[nx][1]=="AFC"
			AFC->(dbGoto(aAuxImp[nx,2]))
			@ nli,000 PSAY AFC->AFC_EDT
			
			If Len(AFC->AFC_EDT) > 12
				nLi++
			EndIf
			
			@ nli,013 PSAY Repli(".",Val(AFC->AFC_NIVEL)-1)+Substr(AFC->AFC_DESCRI,1,36-Val(AFC->AFC_NIVEL)-1)
		Else
			AF9->(dbGoto(aAuxImp[nx,2]))
			@ nli,000 PSAY AF9->AF9_TAREFA
			
			If Len(AF9->AF9_TAREFA) > 12
				nLi++
			EndIf
			
			@ nli,013 PSAY Repli(".",Val(AF9->AF9_NIVEL)-1)+Substr(AF9->AF9_DESCRI,1,36-Val(AFC->AFC_NIVEL)-1)
		EndIf
		nColuna := 0
		dx := dAuxIni
		While dx <= dAuxFim
			If !Empty(aAuxImp[nx,3])
				nPos := aScan(aAuxImp[nx][3],{|x|x[1]==dx})
				If nPos > 0 .And. aAuxImp[nx,5]
					@ nli,050+(nColuna*28) PSAY "|"
					@ nli,052+(nColuna*28) PSAY If(mv_par10==1,aAuxImp[nx,3,npos,2],aAuxImp[nx,3,npos,2]-aAuxImp[nx,6]) Picture "@E 999,999,999,999.99"
					@ nli,071+(nColuna*28) PSAY "|"	
					@ nli,073+(nColuna*28) PSAY If(mv_par10==1,aAuxImp[nx,3,npos,2],aAuxImp[nx,3,npos,2]-aAuxImp[nx,6])/aAuxImp[nx,4]*100 Picture "@E 999%"
					aAuxImp[nx][6] := aAuxImp[nx,3,npos,2]
					If (aAuxImp[nx,3,npos,2]/aAuxImp[nx,4]*100) >= 100
						aAuxImp[nx,5] := .F.
					EndIf
				Else
					@ nli,050+(nColuna*28) PSAY "|"
					@ nli,052+(nColuna*28) PSAY 0 Picture "@E 999,999,999,999.99"
					@ nli,071+(nColuna*28) PSAY "|"
					@ nli,073+(nColuna*28) PSAY 0 Picture "@E 999%"
				EndIf
				If nColuna == 5
					@ nli,078+(nColuna*28) PSAY "|"					
				EndIf
			EndIf
			Do Case
				Case mv_par09 == 1
					dx++
				Case mv_par09==2
					dx+= 7
				Case mv_par09==3
					dx+= 35
					dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
			EndCase
			nColuna++
		End
		nLi++
	Next
	dAuxIni := dx
	Cabec1 := STR0012 //"                  EDT/TAREFA                      |"
	dCabIni := dx
	Do Case 
		Case mv_par09 == 1
			dCabFim := dCabIni+5
		Case mv_par09==2
			dCabFim := dCabIni+(5*7)
		Case mv_par09==3
			dCabFim := dCabIni+(5*31)
			dCabFim := CTOD("01/"+StrZero(MONTH(dCabFim),2,0)+"/"+StrZero(YEAR(dCabFim),4,0))-1
	EndCase
	dx := dCabIni
	While dx <= dCabFim
		Cabec1 += SPACE(10)+DTOC(dx)+SPACE(17-Len(DTOC(dx)))+"|"
		Do Case
			Case mv_par09 == 1
				dx++
			Case mv_par09==2
				dx+= 7
			Case mv_par09==3
				dx+= 35
				dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
		EndCase
	End
	If dAuxFim < dFinish
		nLi	:= 0
		nli := cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
		nLi++
	EndIf
End

Return


Static Function PMR080Rec()
Local lRet		:=	.F. 
If !Empty(mv_par11) .Or. mv_par12 <> Replicate('z',TamSx3('AFA_RECURS')[1])
	DbSelectArea('AFA')
  	DbSetOrder(5)
  	DbSeek(xFilial()+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA+MV_PAR11,.T.)
  	If AFA_FILIAL+AFA_PROJET+AFA_REVISA+AFA_TAREFA == xFilial()+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA .And.;
  		AFA_RECURS <= MV_PAR12   
  		lRet	:=	.T.
	Endif
Else
	lRet	:=	.T.   	
Endif
Return lRet