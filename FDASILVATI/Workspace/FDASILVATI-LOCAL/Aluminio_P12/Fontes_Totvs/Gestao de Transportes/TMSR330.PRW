#INCLUDE "TMSR330.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR330  ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Posicao de Veiculos                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR330()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR330R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR330                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local aOrdem     := {}
Local cAliasQry  := GetNextAlias()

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
oReport:= TReport():New("TMSR330",STR0016,"TMR330", {|oReport| ReportPrint(oReport,cAliasQry)},STR0017) // "Relacao da Posicao de Veiculo" ### "Emite Relacao da Posicao de Veiculo conforme os parametros informados"
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)
Pergunte(oReport:uParam,.F.)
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
Aadd( aOrdem, STR0018 ) // "Veiculos"

oTipVei := TRSection():New(oReport,STR0019,{"DA3","DUT"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Tipo de Veículos"
oTipVei:SetTotalInLine(.F.)
oTipVei:SetTotalText(STR0035) // "Total Tipo de Veículos"
TRCell():New(oTipVei,"DA3_TIPVEI","DA3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTipVei,"DUT_DESCRI","DUT",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oFroVei := TRSection():New(oTipVei,STR0020,{"DA3"},/*Array com as Ordens*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Tipo de Frota"
oFroVei:SetTotalInLine(.F.)
TRCell():New(oFroVei,"DA3_FROVEI","DA3",/*cTitle*/,/*Picture*/,10,/*lPixel*/,/*{|| code-block de impressao }*/)

oVeiculo := TRSection():New(oFroVei,STR0018,{"DA3","DTQ"},/*Array com as Ordens*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Veículos"
oVeiculo:SetTotalInLine(.F.)
oVeiculo:SetTotalText(STR0034) //"Total Frota"
TRCell():New(oVeiculo,"DA3_COD"   ,"DA3",STR0021,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Veiculo"   
TRCell():New(oVeiculo,"DA3_PLACA" ,"DA3",STR0022,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DA3_DESC"  ,"DA3",STR0023,/*Picture*/,25         ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DA3_CAPACM","DA3",STR0024,/*Picture*/,10         ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DTQ_FILORI","DTQ",STR0025,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DTQ_VIAGEM","DTQ",STR0026,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DA3_STATUS","DA3",STR0027,/*Picture*/,15,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DA3_FILATU","DA3",STR0028,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| TMR330Prv((cAliasQry)->DA3_FILVGA,(cAliasQry)->DA3_NUMVGA, (cAliasQry)->DA3_FILATU,(cAliasQry)->DA3_STATUS)[1] })
TRCell():New(oVeiculo,"DTQ_DATFEC","DTQ",STR0029,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DTQ_HORFEC","DTQ",STR0030,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DTW_DATPRE","DTW",STR0031,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| TMR330Prv((cAliasQry)->DA3_FILVGA,(cAliasQry)->DA3_NUMVGA, (cAliasQry)->DA3_FILATU,(cAliasQry)->DA3_STATUS)[2] })
TRCell():New(oVeiculo,"DTW_HORPRE","DTW",STR0032,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| TMR330Prv((cAliasQry)->DA3_FILVGA,(cAliasQry)->DA3_NUMVGA, (cAliasQry)->DA3_FILATU,(cAliasQry)->DA3_STATUS)[3] })
TRCell():New(oVeiculo,"DA4_NOME"  ,"DA4",STR0033,/*Picture*/,35         ,/*lPixel*/,/*{|| code-block de impressao }*/)

oTotaliz:=TRFunction():New(oVeiculo:Cell("DA3_COD"),/*cId*/,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || TMR330Sum((cAliasQry)->DA3_COD+'1') })

oTotaliz:=TRFunction():New(oVeiculo:Cell("DA3_COD"),/*cId*/,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/,oTipVei)
oTotaliz:SetCondition({ || TMR330Sum((cAliasQry)->DA3_COD+'2') })

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR330                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry,cAliasQry2)

Local cTipVei := ''
Local cFroVei := ''
Local cCodVei := ''
Local cQuery  := ''

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

cQuery :="%"
If mv_par03 <> 4
	cQuery += " AND DA3_FROVEI = '"  + StrZero(mv_par03,Len(DA3->DA3_FROVEI))+ "' "
EndIf
// Verifica se filtra pelo Status do Veiculo
If mv_par06 == 3
	cQuery += " AND (DA3_STATUS = '2' OR DA3_STATUS = '3') "
ElseIf  mv_par06 == 1
	cQuery += " AND DA3_STATUS = '2'  "
ElseIf  mv_par06 == 2
	cQuery += " AND DA3_STATUS = '3'  "
EndIf
cQuery +="%"

BeginSql Alias cAliasQry
	SELECT DA3_FILVGA, DA3_NUMVGA, DA3_TIPVEI, DA3_FROVEI, DA3_COD, DA3_PLACA,
	        DA3_DESC, DA3_CAPACM, DA3_STATUS, DA3_FILATU, DA4_NOME, DA3_FILIAL
		FROM %table:DA3% DA3
	   LEFT JOIN %table:DUP% DUP
	      ON DUP_FILIAL = %xFilial:DUP%
	      AND DUP_FILORI = DA3_FILVGA
	      AND DUP_VIAGEM = DA3_NUMVGA
	      AND DUP_CODVEI = DA3_COD
			AND DUP.%NotDel%	
		LEFT JOIN %table:DA4% DA4
	      ON DA4_FILIAL = %xFilial:DA4%
	      AND DA4_COD = DUP_CODMOT
			AND DA4.%NotDel%	
		WHERE DA3_FILIAL = %xFilial:DA3%
	  	  AND DA3_COD >= %Exp:mv_par01%
		  AND DA3_COD <= %Exp:mv_par02%
		  AND DA3_TIPVEI >= %Exp:mv_par04%
		  AND DA3_TIPVEI <= %Exp:mv_par05%
		  AND DA3.%NotDel%	
		  %Exp:cQuery%
		ORDER BY DA3_FILIAL, DA3_TIPVEI, DA3_FROVEI
EndSql 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Metodo EndQuery ( Classe TRSection )                                    ³
//³                                                                        ³
//³Prepara o relatório para executar o Embedded SQL.                       ³
//³                                                                        ³
//³ExpA1 : Array com os parametros do tipo Range                           ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(DA3->(LastRec()))

TRPosition():New(oReport:Section(1),"DUT",1,{|| xFilial("DUT")+(cAliasQry)->DA3_TIPVEI })
TRPosition():New(oReport:Section(1):Section(1):Section(1),"DTQ",2,{|| xFilial("DTQ")+(cAliasQry)->DA3_FILVGA+(cAliasQry)->DA3_NUMVGA })

//-- Utiliza a query do Pai
oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):Section(1):SetParentQuery()

DbSelectArea(cAliasQry)
If !(cAliasQry)->(Eof())
	While !oReport:Cancel() .And. !(cAliasQry)->(Eof())
		cTipVei := (cAliasQry)->DA3_TIPVEI
		oReport:Section(1):Init()
		oReport:Section(1):PrintLine()
		While !(cAliasQry)->(Eof()) .And. (cAliasQry)->DA3_TIPVEI == cTipVei
			cFroVei := (cAliasQry)->DA3_FROVEI
			cCodVei := ''
			oReport:Section(1):Section(1):Init()
			oReport:Section(1):Section(1):PrintLine()
			While !(cAliasQry)->(Eof()) .And. (cAliasQry)->DA3_TIPVEI == cTipVei .And. (cAliasQry)->DA3_FROVEI == cFroVei
				If cCodVei == (cAliasQry)->DA3_COD
					oReport:Section(1):Section(1):Section(1):Cell("DA3_COD"   ):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("DA3_PLACA" ):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("DA3_DESC"  ):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("DA3_CAPACM"):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("DTQ_FILORI"):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("DTQ_VIAGEM"):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("DA3_STATUS"):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("DA3_FILATU"):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("DTQ_DATFEC"):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("DTQ_HORFEC"):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("DTW_DATPRE"):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("DTW_HORPRE"):Hide()
				Else
					oReport:Section(1):Section(1):Section(1):Cell("DA3_COD"   ):Show()
					oReport:Section(1):Section(1):Section(1):Cell("DA3_PLACA" ):Show()
					oReport:Section(1):Section(1):Section(1):Cell("DA3_DESC"  ):Show()
					oReport:Section(1):Section(1):Section(1):Cell("DA3_CAPACM"):Show()
					oReport:Section(1):Section(1):Section(1):Cell("DTQ_FILORI"):Show()
					oReport:Section(1):Section(1):Section(1):Cell("DTQ_VIAGEM"):Show()
					oReport:Section(1):Section(1):Section(1):Cell("DA3_STATUS"):Show()
					oReport:Section(1):Section(1):Section(1):Cell("DA3_FILATU"):Show()
					oReport:Section(1):Section(1):Section(1):Cell("DTQ_DATFEC"):Show()
					oReport:Section(1):Section(1):Section(1):Cell("DTQ_HORFEC"):Show()
					oReport:Section(1):Section(1):Section(1):Cell("DTW_DATPRE"):Show()
					oReport:Section(1):Section(1):Section(1):Cell("DTW_HORPRE"):Show()
				EndIf
				cCodVei := (cAliasQry)->DA3_COD
				oReport:Section(1):Section(1):Section(1):Init()
				oReport:Section(1):Section(1):Section(1):PrintLine()
				dbSelectArea(cAliasQry)
				dbSkip()
			EndDo
			oReport:Section(1):Section(1):Finish()
			oReport:Section(1):Section(1):Section(1):Finish()
		EndDo
		oReport:IncMeter()
		oReport:Section(1):Finish()
	EndDo
EndIf

//-- Zera a variavel
TMR330Sum(,.T.)

oReport:Section(1):SetPageBreak(.T.) 

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMR330Vge ³ Autor ³Eduardo de Souza       ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna dados da previsao de chegada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Filial Viagem                                        ³±±
±±³          ³ExpC2: Viagem                                               ³±±
±±³          ³ExpC3: Filial Atual Veiculo                                 ³±±
±±³          ³ExpC4: Status Veiculo                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR330                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMR330Prv(cFilOri,cViagem,cFilAtu,cStatus)

Static cVge      := ''
Static aDados    := {}
Local cAtivChg   := SuperGetMV("MV_ATIVCHG")
Local cAliasQry2 := ''

//-- Qdo mudar a viagem devera zerar as variaveis
If cVge <> cFilOri+cViagem
	cVge   := cFilOri+cViagem
	aDados := {}
EndIf

If Empty(aDados)
	If cStatus == StrZero(2,Len(DA3->DA3_STATUS))
		Aadd( aDados, cFilAtu )
		Aadd( aDados, STOD('') )
		Aadd( aDados, '' )
	ElseIf cStatus == StrZero(3,Len(DA3->DA3_STATUS))
		cAliasQry2 := GetNextAlias()
		BeginSql Alias cAliasQry2
			SELECT DTW_FILATI, DTW_STATUS, DTW_DATPRE, DTW_HORPRE, DTW_FILIAL
			  FROM %table:DTW%
			  WHERE DTW_FILIAL = %xFilial:DTW%
			    AND DTW_FILORI = %Exp:cFilOri%
			    AND DTW_VIAGEM = %Exp:cViagem%
			    AND DTW_ATIVID = %Exp:cAtivChg%
			    AND %NotDel%
			ORDER BY DTW_FILIAL, DTW_SEQUEN DESC
		EndSql
		If (cAliasQry2)->(!Eof())
			Aadd( aDados, (cAliasQry2)->DTW_FILATI )
			Aadd( aDados, STOD((cAliasQry2)->DTW_DATPRE))
			Aadd( aDados, (cAliasQry2)->DTW_HORPRE )
			(cAliasQry2)->(DbSkip())
			While (cAliasQry2)->(!Eof())
				If (cAliasQry2)->DTW_STATUS == StrZero(1,Len(DTW_STATUS)) //-- Em Aberto
					aDados[1] := (cAliasQry2)->DTW_FILATI
					aDados[2] := (cAliasQry2)->DTW_DATPRE
					aDados[3] := (cAliasQry2)->DTW_HORPRE
				EndIf
				(cAliasQry2)->(DbSkip())
			EndDo
		Else
			Aadd( aDados, '' )
			Aadd( aDados, STOD('') )
			Aadd( aDados, '' )
		EndIf
		(cAliasQry2)->(DbCloseArea())
	EndIf
EndIf

Return aDados

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMR330Sum ³ Autor ³Eduardo de Souza       ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se devera ser somado a linha em questao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Cod. Veiculo                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR330                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMR330Sum(cCodVei,lZeraVar)
Static aCodVei := {}

Local lRet := .F.
Default lZeraVar := .F.

If lZeraVar
	aCodVei := {}
ElseIf Ascan( aCodVei, { |x| x == cCodVei } ) == 0
	Aadd( aCodVei, cCodVei )
	lRet := .T.
Endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR330R3³ Autor ³ Rodrigo Gomes         ³ Data ³29.01.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Posicao de Veiculo			                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR330()	   			                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 												                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR330R3()

Local wnrel    := "TMSR330"			//'Nome do Arquivo utilizado no Spool'
Local cDesc1   := STR0001 //"Relacao da Posicao de Veiculo"
Local cDesc2   := STR0002 //"Emite Relacao da Posicao de Veiculo"
Local cDesc3   := STR0003 //"conforme os parametros informados"
Local cString  := "DA3"	//'Alias utilizado na Filtragem'
Local nomeprog := "TMSR330"
Local Tamanho  := "G" 				// P/M/G
Local Titulo   := STR0001  //"Relacao da Posicao de Veiculo"

Private aReturn  := { STR0004, 1, STR0005, 1, 2, 1, '', 1 } //"Zebrado"###"Administracao"
Private nLastKey := 0	//' Controla o cancelamento da SetPrint e SetDefault'
Private lEnd     := .F.	//'Controle de cancelamento do relatorio'
Private cPerg    := "TMR330"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01  Veiculo De    ?				           |
//³ mv_par02  Veiculo Ate   ?                     |
//| mv_par03  Frota Veic    ? 1- Propria          |
//|					  		  2- Terceiro             |
//|					  		  3- Agregado             |
//|					  		  4- Todas                |
//³ mv_par04  Tipo Veic. De  ?                    ³
//³ mv_par05  Tipo Veic. Ate ?                    |
//| mv_par06  Status Veic.? 1- Em Viagem          |
//|					  		    2- Em Filial          |
//|					  		    3- Ambos              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

// Envia para a SetPrinter
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
EndIf

SetDefault(aReturn,cString)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
EndIf

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMSR330Imp(@lEnd,wnRel,cString,nomeprog,Titulo,Tamanho)},Titulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR330Imp³ Autor ³Rodrigo Gomes          ³ Data ³29/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime a Relacao da Posicao de Veiculo		        	     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR330Imp(lEnd,wnrel,cString,nomeprog,Titulo,Tamanho)

Local nCont
Local lPrtLin     := .F.
Local cSeek1      := ""
Local cSeek2      := ""
Local cChavePosic := ""
Local cDatPre     := ""
Local cHorPre     := ""
Local cDesTipVei  := ""
Local cAtivChg    := GetMV("MV_ATIVCHG")
Local cDescStatus := "" // Descricao do Status
Local cDescFrota  := "" // Descricao da Frota
Local cTipVei     := "" // Quebra por Tipo de Veiculo
Local cFroVei      := "" // Quebra por Frota
Local nFTQtdVei   := 0  // Quantidade de Veiculo por Frota
Local nTPQtdVei   := 0  // Quantidade de Veiculo por Tipo de Veiculo
Local nTotGeral   := 0  // Soma Total da Quantidade de Veiculo
Local cbTxt	      := Space(10)  // Variavel do Rodape
Local cbCont      := 00   // Variavel do Rodape
Local cOrder      := ""
Local cAlias      := ""  // Guarda a o alias podendo ser Top ou CodBase
Local lPassouDTW  := .F. // Verifica se passou pelo Seek do DTW
Local aNome       := {}  // Array contendo os nomes dos motoristas
Local aRetBox1    := {}  // Array contendo dados para pegar a descricao da Frota
Local aRetBox2    := {}  // Array contendo dados para pegar a descricao do Status da Viagem
Local lImpTpVei   := .T.
Local lImpFrota   := .T.

DbSelectArea("DTQ")
DbSetOrder(2)
DbSelectArea("DTW")
DbSetOrder(7)
DbSelectArea("DA4")
DbSetOrder(1)
DbSelectArea("DUP")
DbSetOrder(1)
DbSelectArea("DUT")
DbSetOrder(1)
DbSelectArea("DA8")
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTipo  := IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))
Private m_pag  := 1
Private Cabec1 := ""
Private Cabec2 := ""
Private li := 80

// Monta o cabecalho da pagina

//                   1         2         3         4         5         6         7         8         90        100       110       120
//         01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
Cabec1 := STR0006 //"                                                                             * LIBERACAO *  ** CHEGADA **"                    
Cabec2 := STR0007 //"VEICULO  PLACA   DESCRICAO                 CAPACIDADE STATUS    FIL.ATUAL  DATA     HORA  DATA     HORA  MOTORISTA                           FIL.ORIGEM VIAGEM ROTA"                   
//         X---8--X X--7--X X----------25-----------X 999,999.99 X---9---X XX     99/99/99 99:99 99/99/99 99:99 X--------------35-----------------X


cAlias := "TMP"
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a query, que sera utilizada para gravar no DBF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrder := "DA3_TIPVEI, DA3_FROVEI" // Essa variavel sera utilizada pelo ORDER BY

cQuery := "SELECT DA3_FILVGA, DA3_NUMVGA, DA3_TIPVEI, DA3_FROVEI, DA3_COD, DA3_PLACA, "
cQuery += "DA3_DESC, DA3_CAPACM, DA3_STATUS, DA3_FILATU FROM " + RetSQLName("DA3") + " DA3 "
	
// Faz o filtro baseado nos parametros estabelecidos pelo usuario
cQuery += "WHERE DA3_FILIAL = '" + xFilial("DA3") + "'And "
cQuery += "DA3_NUMVGA <> '" + Space(Len(DA3->DA3_NUMVGA)) + "'And "
cQuery += "DA3_COD >= '" + mv_par01 + "' And DA3_COD <= '" + mv_par02 + "' "
	
// Verifica se filtra pelo Tipo da Frota
If mv_par03 != 4
	cQuery += " And DA3_FROVEI = '"  + StrZero(mv_par03,Len(DA3->DA3_FROVEI))+ "' "
EndIf
	
// Verifica se filtra pelo Status do Veiculo
If mv_par06 == 3
	cQuery += " And (DA3_STATUS = '2' OR DA3_STATUS = '3') "
Else
	cQuery += " And DA3_STATUS = '" + StrZero(mv_par06 + 1,Len(DA3->DA3_STATUS))+ "' "
EndIf
	
cQuery += " And DA3_TIPVEI >= '" + mv_par04 + "' And DA3_TIPVEI <= '" + mv_par05 + "' And "
	
cQuery += "DA3.D_E_L_E_T_ = ' ' "
cQuery += "ORDER BY " + cOrder
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abrir a Query ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias, .F., .T.)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao do Relatorio tanto Top quanto CDX usAndo a³
//³area cAlias estabelecidos no processamento          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAlias)
SetRegua(RecCount())
While !Eof()
	
	//-- Verifica se a viagem informada no cadastro de motorista existe
	If !DTQ->(MsSeek(xFilial("DTQ")+(cAlias)->DA3_FILVGA+(cAlias)->DA3_NUMVGA))
		(cAlias)->(DbSkip())
		Loop
	EndIf

	// Pega o codigo do Tipo de Veiculo para efetuar a quebra
	cTipVei   := (cAlias)->DA3_TIPVEI
	lImpTpVei := .T.
	
	// Zera a Variavel quAndo mudar o  Tipo de Veiculo
	nTPQtdVei := 0
	
	If li > 59
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Este While pega todos os Veiculos com o mesmo Tipo e ³
	//³efetua a quebra por Tipo de Veiculo                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof() .And. (cAlias)->DA3_TIPVEI == cTipVei
		
		// Zera a Variavel quAndo mudar de Frota
		nFTQtdVei := 0
		
		// Pega a Frota
		cFroVei := (cAlias)->DA3_FROVEI
		
		If li > 59
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		EndIf
		
		// ********** Descricao do Frete ********** \\
		// Esse array traz todas as descricoes existentes no ComboBox do campo DA3_FROVEI
		aRetBox1   := RetSx3Box( Posicione('SX3', 2, 'DA3_FROVEI', 'X3CBox()' ),,, 1 )
		// Pega do array a descricao do status que foi varrido acima
		cDescFrota := AllTrim( aRetBox1[ Ascan( aRetBox1, { |x| x[ 2 ] == (cAlias)->DA3_FROVEI} ), 3 ])		
		lImpFrota  := .T.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Este While pega totos os veiculos que estiverem com o mesmo³
		//³tipo de veiculo e na mesma frota                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While !Eof() .And. (cAlias)->DA3_TIPVEI == cTipVei .And. (cAlias)->DA3_FROVEI == cFroVei
			
			If li > 59
				Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
			EndIf
			
			IncRegua()
			If lEnd
				li++
				@ PROW()+1,001 PSAY STR0011 //"CANCELADO PELO OPERADOR"
				Exit
			EndIf
			
			// Chave para Posicionamento
			cChavePosic := (cAlias)->DA3_FILVGA + (cAlias)->DA3_NUMVGA
			
			aNome := {} // Zera o Array contendo os Nomes dos Motoristas
			
			If DUP->(MsSeek (cSeek1 := xFilial("DUP") + cChavePosic ))
				
				// Imprime a descricao do tipo do veiculo
				If lImpTpVei
					lImpTpVei  := .F.
					cDesTipVei := Posicione( 'DUT', 1, xFilial( 'DUT' ) + cTipVei, 'DUT_DESCRI' )
					@ li, 000 PSay STR0009 + Upper(cDesTipVei)  //"TIPO DE VEICULO: "
					li += 2
				EndIf
	
				// Imprime a descricao da Frota
				If lImpFrota
					lImpFrota := .F.
					@ li, 000 PSay STR0010 + Upper(cDescFrota)  //"FROTA: "
					li += 2
				EndIf

				// Enquanto o registro estiver na mesma filial, Filial de origem e numero da viagem
				While DUP->(!Eof() .And. xFilial("DUP") + DUP->DUP_FILORI + DUP->DUP_VIAGEM == cSeek1 )
					
					// Posicionamento do arquivo DA4 para obter o nome do motorista atraves do Codigo do Motorista
					If DA4->(MsSeek(xFilial("DA4") + DUP->DUP_CODMOT ))
						AADD(aNome,{(cAlias)->DA3_NUMVGA, DA4->DA4_NOME })
					EndIf
					DUP->(dbSkip())
				EndDo
							
				For nCont := 1 To Len(aNome)
					
					cDatPre := ""
					cHorPre := ""
					lPassouDTW := .F.
					
					// Verifica se existe mais de um Motorista para a Viagem. Caso tenha so imprima o Nome.
					If nCont >= 2
						@ li, 101 PSay Left(aNome [nCont][2], 35)
					Else
						// ********** Impressao dos campos  ********** \\
						@ li, 000 PSay (cAlias)->DA3_COD
						@ li, 009 PSay (cAlias)->DA3_PLACA
						@ li, 017 PSay Left((cAlias)->DA3_DESC, 25)
						@ li, 043 PSay Transform((cAlias)->DA3_CAPACM, PesqPict("DA3", "DA3_CAPACM", 10 ))
						
						// ******** Descricao do Status do Veiculo ********* \\
						// Esse array traz todas as descricoes existentes no ComboBox do campo DA3_STATUS
						aRetBox2   := RetSx3Box( Posicione('SX3', 2, 'DA3_STATUS', 'X3CBox()' ),,, 1 )
						// Pega do array a descricao do status que foi varrido acima
						cDescStatus := AllTrim( aRetBox2[ Ascan( aRetBox2, { |x| x[ 2 ] == (cAlias)->DA3_STATUS} ), 3 ])
						@ li, 054 PSay cDescStatus
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica o Status da Viagem. Caso o Status seja Em Filial ³
						//³pegar o dado no campo DA3_FILATU. Caso o Status seja      ³
						//³Em Viagem, posicionar no arquivo DTW e pegar o dado       ³
						//³no campo DTW-FILATI.                                      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If (cAlias)->DA3_STATUS == StrZero(2,Len(DA3_STATUS))
							@ li, 064 PSay (cAlias)->DA3_FILATU
						ElseIf (cAlias)->DA3_STATUS == StrZero(3,Len(DA3_STATUS))
							
							//Posicionamento do DTW
							DTW->(MsSeek (xFilial("DTW") + cChavePosic + ;
							cAtivChg + "ZZZZZZ", .T. ))
							DTW->(DbSkip(-1))
							cSeek2 := xFilial("DTW") + cChavePosic + cAtivChg
							
							// Verifica se o Registro posicionado apos o DbSkip e valido ou nao
							If xFilial("DTW") + DTW->DTW_FILORI + DTW->DTW_VIAGEM + DTW->DTW_ATIVID == cSeek2
								lPassouDTW := .T.
								@ li, 064 PSay DTW->DTW_FILATI
								cDatPre := DTW->DTW_DATPRE
								cHorPre := Transform(DTW->DTW_HORPRE, PesqPict("DTW", "DTW_HORPRE"))
							EndIf
						EndIf
						
						// Posicionamento do DTQ
						If DTQ->(MsSeek (xFilial("DTQ") + cChavePosic ))
							@ li, 075 PSay DTQ->DTQ_DATFEC
							@ li, 084 PSay Transform(DTQ->DTQ_HORFEC, PesqPict("DTQ", "DTQ_HORFEC"))
							@ li, 159 PSay DTQ->DTQ_ROTA
							If DA8->(MsSeek (xFilial("DA8") + DTQ->DTQ_ROTA ))
								@ li, 165 PSay " - " + DA8->DA8_DESC
							EndIf
						EndIf
						
						// Verifica se Passou ou nao pelo Seek do DTW
						If lPassouDTW
							@ li, 091 PSay cDatPre
							@ li, 100 PSay cHorPre
						EndIf
						@ li, 106 PSay Left(aNome [nCont][2], 35)
						@ li, 142 PSay (cAlias)->DA3_FILVGA
						@ li, 153 PSay (cAlias)->DA3_NUMVGA
					EndIf
					li++
				Next nCont				
				nFTQtdVei += 1 // Faz a soma da quantidade de Veiculo por Frota
				nTPQtdVei += 1 // Faz a soma da quantidade de Veiculo por Tipo de Veiculo
				nTotGeral += 1 // Total Geral da Quantidade de Veiculo			
			EndIf
			(cAlias)->(dbSkip())
			
		EndDo
		
		// Impressao dos totais por frota
		If li > 59
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		EndIf
		
		li++

		If nFTQtdVei > 0
			@ li, 000 PSay STR0012 + Alltrim(Upper(cDescFrota)) + STR0013 //"TOTAL DE VEICULO DA FROTA ( "###" ) ===> "
			@ li, 045 PSay Transform( nFTQtdVei , "999999")
			li += 2
		EndIf
		
	EndDo
	
	If li > 59
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
	EndIf
	
	If nTPQtdVei > 0
		@ li, 000 PSay STR0014 + Alltrim(Upper(cDesTipVei)) + STR0013 //"TOTAL DE VEICULO DO TIPO ( "###" ) ===> "
		@ li, 045 PSay Transform( nTPQtdVei , "999999")
		li ++ // Pula uma linha
		@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
		li += 2
	EndIf
	
EndDo

If Li != 80
	
	If li > 59
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		li ++ // Pula uma linha
		@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
		li += 2
	EndIf
	
	// ************ Total Geral do Relatorio ************* \\
	If nTotGeral > 0
		li--
		@ li, 000 PSay STR0015 //"TOTAL GERAL DA QUANTIDADE DE VEICULO ===> "
		@ li, 045 PSay Transform(nTotGeral, "999999")
		li ++ // Pula uma linha
		@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	EndIf
	li += 2
	
	roda(CbCont,cbtxt,Tamanho)// Rodape do relatorio
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	SET PRINTER TO
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios e os indeices		             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "DTQ" )
RetIndex("DTQ" )
DbSelectArea( "DTW" )
RetIndex("DTW" )
DbSelectArea( "DA4" )
RetIndex("DA4" )
DbSelectArea( "DUP" )
RetIndex("DUP" )
DbSelectArea( "DUT" )
RetIndex("DUT" )
DbSelectArea( "DA8" )
RetIndex("DA8" )

// Fecha area de trabalho
DbSelectArea( cAlias )
DbCloseArea()

Return Nil
