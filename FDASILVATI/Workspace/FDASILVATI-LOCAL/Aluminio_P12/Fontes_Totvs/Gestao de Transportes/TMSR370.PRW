#INCLUDE "TMSR370.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR370  ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime a Relacao Datas de Entrega em Aberto     	        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR370()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR370R3()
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
±±³Uso       ³ TMSR370                                                    ³±±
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
oReport:= TReport():New("TMSR370",STR0010,"TMR370", {|oReport| ReportPrint(oReport,cAliasQry)},STR0011) // "Relacao Datas de Entrega em Aberto" ### "Emite a Relacao Datas de Entrega em Aberto conforme os parametros informados"
oReport:SetLandscape() 
oReport:SetTotalInLine(.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Filial Origem De ?   	                       ³
//³ mv_par02	 // Filial Origem Ate ?                           ³
//³ mv_par03	 // Filial Destino De ?                           ³
//³ mv_par04	 // Filial Destino Ate ?                          ³
//³ mv_par05	 // Cliente Remetente De ?                        ³
//³ mv_par06	 // Loja Remetente Ate ?                          ³
//³ mv_par07	 // Cliente Remetente Ate ?                       ³
//³ mv_par08	 // Loja Remetente Ate ?                          ³
//³ mv_par09	 // Data Emissao De ?   	                       ³
//³ mv_par10	 // Data Emissao Ate ?                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
Aadd( aOrdem, STR0012 ) // "Fil. Docto + Documento + Serie"

oDocto:= TRSection():New(oReport,STR0013,{"DT6","DUY","DUA","DT2"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Documento"
oDocto:SetTotalInLine(.F.)
oDocto:SetLineBreak(.T.) //Pular linha quando execeder o numero de campos em uma linha
TRCell():New(oDocto,"DT6_FILDOC","DT6",STR0014,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_DOC"   ,"DT6",STR0013,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_SERIE" ,"DT6",STR0015,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_DATEMI","DT6",STR0016,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_HOREMI","DT6",STR0017,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_CLIREM","DT6",STR0018,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_LOJREM","DT6",STR0019,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"NOMREM"    ," "  ,STR0020,/*Picture*/,TamSx3("A1_NREDUZ")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_CLIDES","DT6",STR0021,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_LOJDES","DT6",STR0019,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"NOMDES"    ," "  ,STR0020,/*Picture*/,TamSx3("A1_NREDUZ")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_CDRDES","DT6",STR0022,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DUY_DESCRI","DUY",STR0023,/*Picture*/,20         ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DUY_EST"   ,"DUY",STR0024,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_PRZENT","DT6",STR0025,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"ATRASO"    ,""   ,STR0026,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| IIf( dDataBase > (cAliasQry)->DT6_PRZENT, dDataBase - (cAliasQry)->DT6_PRZENT,0 ) } )
TRCell():New(oDocto,"DT6_FILDES","DT6",STR0027,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DUA_DATOCO","DUA",STR0028,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DUA_SEQOCO","DUA",STR0029,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DUA_CODOCO","DUA",STR0030,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT2_DESCRI","DT2",STR0023,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oNotas:= TRSection():New(oDocto,STR0031,{"DTC"},/*Ordem do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Documento"
oNotas:SetTotalInLine(.F.)
TRCell():New(oNotas,"DTC_NUMNFC","DTC",STR0031,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oNotas,"DTC_SERNFC","DTC",STR0015,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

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
±±³Uso       ³ TMSR170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry)

Local cAliasQry2 := GetNextAlias()
Private cFilDoc  := '' 
Private cDocto   := '' 
Private cSerie   := '' 

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

BeginSql Alias cAliasQry
	SELECT DT6_FILDOC, DT6_DOC, DT6_SERIE, DT6_DATEMI, DT6_HOREMI, DT6_CLIREM, DT6_LOJREM,
			 SA1A.A1_NREDUZ NOMREM, DT6_CLIDES, DT6_LOJDES, SA1B.A1_NREDUZ NOMDES, DT6_CDRDES,
			 DUY_DESCRI, DUY_EST, DT6_PRZENT, DT6_FILDES, DUA_DATOCO, DUA_CODOCO, 
			 DUA_SEQOCO, DT2_DESCRI, DT6_FILIAL
		FROM %table:DT6% DT6
		JOIN %table:SA1% SA1A
			ON  SA1A.A1_FILIAL = %xFilial:SA1%
			AND SA1A.A1_COD  = DT6_CLIREM
			AND SA1A.A1_LOJA = DT6_LOJREM
			AND SA1A.%NotDel%
		JOIN %table:SA1% SA1B
			ON  SA1B.A1_FILIAL = %xFilial:SA1%
			AND SA1B.A1_COD = DT6_CLIDES
			AND SA1B.A1_LOJA = DT6_LOJDES
			AND SA1B.%NotDel%
		JOIN %table:DUY% DUY
			ON  DUY_FILIAL = %xFilial:DUY%
			AND DUY_GRPVEN = DT6_CDRDES
			AND DUY.%NotDel%
		LEFT JOIN %table:DUA% DUA
			ON  DUA_FILIAL = %xFilial:DUA%
			AND DUA_FILDOC = DT6_FILDOC
			AND DUA_DOC    = DT6_DOC
			AND DUA_SERIE  = DT6_SERIE
			AND DUA.%NotDel%
		LEFT JOIN %table:DT2% DT2
			ON  DT2_FILIAL = %xFilial:DT2%
			AND DT2_CODOCO = DUA_CODOCO
			AND DT2.%NotDel%
		WHERE DT6_FILIAL = %xFilial:DT6%
			AND DT6_FILORI BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
			AND DT6_FILDES BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
			AND DT6_CLIREM BETWEEN %Exp:mv_par05% AND %Exp:mv_par07%
			AND DT6_LOJREM BETWEEN %Exp:mv_par06% AND %Exp:mv_par08%
			AND DT6_DATEMI BETWEEN %Exp:Dtos(mv_par09)% AND %Exp:Dtos(mv_par10)%
			AND DT6_STATUS <> %Exp:StrZero(7,Len(DT6->DT6_STATUS))% // Status diferente de Entregue
			AND DT6_SERTMS IN (%Exp:StrZero(2,Len(DT6->DT6_SERTMS))%,%Exp:StrZero(3,Len(DT6->DT6_SERTMS))%)
			AND DT6_SERIE  <> 'PED'
			AND DT6_PRZENT < %Exp:Dtos(dDataBase)%
			AND DT6.%NotDel%
	ORDER BY DT6_FILIAL, DT6_FILDOC, DT6_DOC, DT6_SERIE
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

Begin REPORT QUERY oReport:Section(1):Section(1)
BeginSql Alias cAliasQry2
	SELECT DTC_NUMNFC
		FROM %table:DTC%
		WHERE DTC_FILIAL = %xFilial:DTC%
		  AND DTC_FILDOC = %report_param:cFilDoc%
		  AND DTC_DOC    = %report_param:cDocto%
		  AND DTC_SERIE  = %report_param:cSerie%
		  AND %NotDel%
	UNION
	SELECT DY4_NUMNFC
		FROM %table:DY4%
		WHERE DY4_FILIAL = %xFilial:DY4%
		  AND DY4_FILDOC = %report_param:cFilDoc%
		  AND DY4_DOC    = %report_param:cDocto%
		  AND DY4_SERIE  = %report_param:cSerie%
		  AND %NotDel%
	 	  		  
EndSql 
End REPORT QUERY oReport:Section(1):Section(1)

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(DT6->(LastRec()))

DbSelectArea(cAliasQry)
If !(cAliasQry)->(Eof())
	While !oReport:Cancel() .And. !(cAliasQry)->(Eof())
		cFilDoc := (cAliasQry)->DT6_FILDOC
		cDocto  := (cAliasQry)->DT6_DOC
		cSerie  := (cAliasQry)->DT6_SERIE
		oReport:Section(1):Init()
		oReport:Section(1):PrintLine()
		(cAliasQry)->(DbSkip())
		While !(cAliasQry)->(Eof()) .And. 	(cAliasQry)->DT6_FILDOC == cFilDoc .And. ;
														(cAliasQry)->DT6_DOC    == cDocto  .And. ;
														(cAliasQry)->DT6_SERIE  == cSerie
			oReport:Section(1):Cell("DT6_FILDOC"):Hide()
			oReport:Section(1):Cell("DT6_DOC"   ):Hide()
			oReport:Section(1):Cell("DT6_SERIE" ):Hide()
			oReport:Section(1):Cell("DT6_DATEMI"):Hide()
			oReport:Section(1):Cell("DT6_HOREMI"):Hide()
			oReport:Section(1):Cell("DT6_CLIREM"):Hide()
			oReport:Section(1):Cell("DT6_LOJREM"):Hide()
			oReport:Section(1):Cell("NOMREM"    ):Hide()
			oReport:Section(1):Cell("DT6_CLIDES"):Hide()
			oReport:Section(1):Cell("DT6_LOJDES"):Hide()
			oReport:Section(1):Cell("NOMDES"    ):Hide()
			oReport:Section(1):Cell("DT6_CDRDES"):Hide()
			oReport:Section(1):Cell("DUY_DESCRI"):Hide()
			oReport:Section(1):Cell("DUY_EST"   ):Hide()
			oReport:Section(1):Cell("DT6_PRZENT"):Hide()
			oReport:Section(1):Cell("ATRASO"    ):Hide()
			oReport:Section(1):Cell("DT6_FILDES"):Hide()
			oReport:Section(1):PrintLine()
			(cAliasQry)->(DbSkip())
		EndDo
		oReport:Section(1):Cell("DT6_FILDOC"):Show()
		oReport:Section(1):Cell("DT6_DOC"   ):Show()
		oReport:Section(1):Cell("DT6_SERIE" ):Show()
		oReport:Section(1):Cell("DT6_DATEMI"):Show()
		oReport:Section(1):Cell("DT6_HOREMI"):Show()
		oReport:Section(1):Cell("DT6_CLIREM"):Show()
		oReport:Section(1):Cell("DT6_LOJREM"):Show()
		oReport:Section(1):Cell("NOMREM"    ):Show()
		oReport:Section(1):Cell("DT6_CLIDES"):Show()
		oReport:Section(1):Cell("DT6_LOJDES"):Show()
		oReport:Section(1):Cell("NOMDES"    ):Show()
		oReport:Section(1):Cell("DT6_CDRDES"):Show()
		oReport:Section(1):Cell("DUY_DESCRI"):Show()
		oReport:Section(1):Cell("DUY_EST"   ):Show()
		oReport:Section(1):Cell("DT6_PRZENT"):Show()
		oReport:Section(1):Cell("ATRASO"    ):Show()
		oReport:Section(1):Cell("DT6_FILDES"):Show()
		oReport:Section(1):Finish()
		//-- Imprime notas fiscais
		oReport:Section(1):Section(1):ExecSQL()
		If !(cAliasQry2)->(Eof())
			oReport:Section(1):Section(1):Init()
			While !(cAliasQry2)->(Eof())
				oReport:Section(1):Section(1):PrintLine()
				(cAliasQry2)->(DbSkip())
			EndDo
			oReport:Section(1):Section(1):Finish()
		EndIf
	EndDo
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR370R3³ Autor ³ Rodrigo Gomes         ³ Data ³12/02/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime a Relacao Datas de Entrega em Aberto     	        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR370()	   			                   	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 								     	               		        ³±±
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
Function TMSR370R3()

Local wnrel   := "TMSR370"			//'Nome do Arquivo utilizado no Spool'
Local cDesc1  := STR0001 //"Relacao Datas de Entrega em Aberto"
Local cDesc2  := STR0002 //"Emite a Relacao Datas de Entrega em Aberto"
Local cDesc3  := STR0003 //"conforme os parametros informados"
Local Tamanho := "G" 				// P/M/G
Local cString := "DT6" 	//'Alias utilizado na Filtragem'
Local Titulo  := STR0001 //"Relacao Datas de Entrega em Aberto"
Local lEnd    := .F.	//'Controle de cancelamento do relatorio'
Local nomeprog:= "TMSR370"

Private cPerg   := "TMR370"
Private aReturn := { STR0004, 1, STR0005, 1, 2, 1, '', 1 } //"Zebrado"###"Administracao"
Private nLastKey:= 0  //' Controla o cancelamento da SetPrint e SetDefault'Private cPerg   := "TMR370"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Filial Origem De ?   	    ³
//³ mv_par02	 // Filial Origem Ate ?        |
//³ mv_par03	 // Filial Destino De ?   	    ³
//³ mv_par04	 // Filial Destino Ate ?       |
//³ mv_par05	 // Cliente Remetente De ?   	 ³
//³ mv_par06	 // Loja Remetente Ate ?       |
//³ mv_par07	 // Cliente Remetente Ate ?    ³
//³ mv_par08	 // Loja Remetente Ate ?       |
//³ mv_par09	 // Data Emissao De ?   	    ³
//³ mv_par10	 // Data Emissao Ate ?       	 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

// Envia para a SetPrinter
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
Endif

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMSR370Imp(@lEnd,wnRel,cString,nomeprog,Titulo,Tamanho,)},Titulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR370Imp³ Autor ³Rodrigo Gomes          ³ Data ³12/02/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime a Relacao Datas de Entrega em Aberto               ³±±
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
Static Function TMSR370Imp(lEnd,wnrel,cString,nomeprog,Titulo,Tamanho)

Local cChaveDT6  := "" // Filial de Origem
Local cOcorre    := "" // Concatena o Destinatario
Local cbTxt	     := Space(10)  // Variavel do Rodape
Local cbCont     := 00 // Variavel do Rodape
Local cOrder     := ""
Local cRemete 	  := ""
Local cDestinat  := ""
Local cAlias     := "" // Guarda a o alias podendo ser Top ou CodBase
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³aOcorrencia[x][1] // Data da Ocorrencia     ³
//³aOcorrencia[x][2] // Sequencia da Ocorrencia³
//³aOcorrencia[x][3] // Ocorrencia             ³
//³Onde x sao as linhas                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aOcorrencia := {}

Local aNotas := {}
Local nCol := 0 // Controla em que linha vai imprimir as notas
Local na,nb


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTipo  := IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))
Private m_pag  := 1
Private Cabec1 := ""
Private Cabec2 := ""
Private li := 80

// Monta o cabecalho da pagina
			 //                   1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
			 //         01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Cabec1 := STR0006 //"FIL.ORI. DOCTO   SERIE EMISSAO    HORA  REMETENTE                                DESTINATARIO                             REGIAO DESTINO                   UF  PREVISAO    ATRASO FIL.DES."
			 //         XX     XXXXXXXXX  XXX  99/99/9999 99:99 X--------------------40----------------X X---------------------40---------------X X---------------32-------------X XX  99/99/9999   9999    XX    "
Cabec2 := STR0032 //"      DAT.OCORR.   SEQ.  OCORRENCIA.  "
			 //			99/99/9999   XX    X--------------30------------X
			 
cAlias := "TMP"
	
cOrder := "DT6_FILDOC, DT6_DOC, DT6_SERIE"
	
cQuery := "SELECT  * FROM " + RetSQLName("DT6") + " DT6 "
	
// Filtro especificado pelo usuario
cQuery += "Where DT6_FILIAL = '" + xFilial("DT6")+ "' And "
cQuery += "DT6_FILORI >= '" + mv_par01 + "' And DT6_FILORI <= '" + mv_par02 + "' And "
cQuery += "DT6_FILDES >= '" + mv_par03 + "' And DT6_FILDES <= '" + mv_par04 + "' And "
cQuery += "DT6_CLIREM >= '" + mv_par05 + "' And DT6_CLIREM <= '" + mv_par07 + "' And "
cQuery += "DT6_LOJREM >= '" + mv_par06 + "' And DT6_LOJREM <= '" + mv_par08 + "' And "
cQuery += "DT6_DATEMI >= '" + Dtos(mv_par09) + "' And DT6_DATEMI <= '" + Dtos(mv_par10) + "' And "
cQuery += "DT6_STATUS <> '" + StrZero(7,Len(DT6->DT6_STATUS)) + "' And " // Status diferente de Entregue
cQuery += "DT6_SERTMS IN ( '" + StrZero(2,Len(DT6->DT6_SERTMS)) + "','" + StrZero(3,Len(DT6->DT6_SERTMS)) + "') And "
cQuery += "DT6_SERIE  <> 'PED' And "
cQuery += "DT6_PRZENT < '" + Dtos(dDataBase) + "' And "
	
cQuery += "DT6.D_E_L_E_T_ <> '*' "
cQuery += "Order by " + cOrder
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abrir a Query ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias, .F., .T.)
	
// Modifica as estruturas da resultante da query
TcSetField(cAlias,"DT6_DATEMI","D",8,0)
TcSetField(cAlias,"DT6_PRZENT","D",8,0)
	
// Ordena as Tabelas para eventuais buscas
DbSelectArea("DUA")
DbSetOrder(7)
DbSelectArea("DTC")
DbSetOrder(3)
DbSelectArea("DT2")
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao do Relatorio tanto Top quanto CDX usando a³
//³area cAlias estabelecidos no processamento          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAlias)
SetRegua(RecCount())
While !Eof()
	
	If li > 59
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
	EndIf
	
	IncRegua()
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0008 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	cChaveDT6 := (cAlias)->DT6_FILDOC + (cAlias)->DT6_DOC + (cAlias)->DT6_SERIE
	
	// Posiciona na Tabela DUA - Registro de Ocorrencia
	DUA->(MsSeek (xFilial("DUA") + cChaveDT6 + "ZZ", .T. ))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Usando esse MsSeek com o SoftSeek ligado o                ³
	//³posicionamento do registro sera o proximo registro,       ³
	//³logos apos o posicionamento e dado um DbSkip()            ³
	//³para posicionar exatamente no ultima sequencia            ³
	//³do registro que satisfaca a chave de busca, esse          ³
	//³processo e feito para pegar os (4 Ultimas) sequencias.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DUA->(DbSkip(-1))
	aOcorrencia := {}
	// Este While Pega as ultimas 4 ocorrencia caso tenha e grava num Array
	While !DUA->(Bof()) .And. DUA->DUA_FILDOC + DUA->DUA_DOC + DUA->DUA_SERIE  == cChaveDT6
		
		cOcorre := DUA->DUA_CODOCO + "-" + Posicione("DT2",1,xFilial("DT2") + DUA->DUA_CODOCO, "DT2_DESCRI")
		
		Aadd( aOcorrencia, { DUA->DUA_DATOCO, DUA->DUA_SEQOCO, cOcorre  } )
		
		// Se ja tem 4 ocorrencia no Array sai do While
		If Len(aOcorrencia) == 4
			Exit
		EndIf
		
		DUA->(DbSkip(-1))
	EndDo	
	
	If !FindFunction("TmsPsqDY4") .Or. !TmsPsqDY4((cAlias)->DT6_FILDOC,(cAlias)->DT6_DOC,(cAlias)->DT6_SERIE)		
		// Posiciona na Tabela DTC - Nostas Fiscais do Cliente
		If DTC->(MsSeek (xFilial("DTC") + cChaveDT6 ))			
			// Este While pega todas as notas fiscais contidas no documento e joga num Array
			While !Eof() .And. DTC->DTC_FILDOC + DTC->DTC_DOC + DTC->DTC_SERIE  == cChaveDT6
				Aadd( aNotas, DTC->DTC_NUMNFC + "/" + DTC->DTC_SERNFC )
				DTC->(DbSkip())
			EndDo								
		EndIf
	Else
		DbSelectArea("DY4")
		DY4->(DbSetOrder(1)) //Filial + Fil.Docto. + No.Docto. + Serie Docto. + Doc.Cliente + Serie Dc.Cli + Produto			
		If DY4->( dbSeek( FwxFilial("DY4")+ cChaveDT6 ) ) 
			// Este While pega todas as notas fiscais com base na DY4 e joga num Array
			While !Eof() .And. DY4->DY4_FILDOC + DY4->DY4_DOC + DY4->DY4_SERIE  == cChaveDT6
				Aadd( aNotas, DY4->DY4_NUMNFC + "/" + DY4->DY4_SERNFC )
				DY4->(DbSkip())
			EndDo
		Endif								
	Endif	
	
	// Monta a String contendo o Remetente
	cRemete   := (cAlias)->DT6_CLIREM + "/" + (cAlias)->DT6_LOJREM + "-" + ;
	Left(Posicione("SA1",1, xFilial("SA1") + (cAlias)->DT6_CLIREM + (cAlias)->DT6_LOJREM, "A1_NOME"),30)
	
	// Monta a String contendo o Destinatario
	cDestinat := (cAlias)->DT6_CLIDES + "/" + (cAlias)->DT6_LOJDES + "-" + ;
	Left(Posicione("SA1",1, xFilial("SA1") + (cAlias)->DT6_CLIDES + (cAlias)->DT6_LOJDES, "A1_NOME"),30)
	
	// Impressao dos campos
	@ li, 000 PSay (cAlias)->DT6_FILDOC
	@ li, 006 PSay (cAlias)->DT6_DOC
	@ li, 017 PSay (cAlias)->DT6_SERIE
	@ li, 022 PSay (cAlias)->DT6_DATEMI
	@ li, 034 PSay Transform((cAlias)->DT6_HOREMI, PesqPict("DT6", "DT6_HOREMI"))
	@ li, 040 PSay cRemete
	@ li, 081 PSay cDestinat
	@ li, 122 PSay (cAlias)->DT6_CDRDES + "-" + Left(Posicione("DUY",1,xFilial("DUY") + (cAlias)->DT6_CDRDES,"DUY_DESCRI"),25)
	@ li, 155 PSay Posicione("DUY",1,xFilial("DUY") + (cAlias)->DT6_CDRDES,"DUY_EST")
	@ li, 159 PSay (cAlias)->DT6_PRZENT
	@ li, 173 PSay IIf( dDataBase > (cAlias)->DT6_PRZENT, dDataBase - (cAlias)->DT6_PRZENT,0 )
	@ li, 178 PSay (cAlias)->DT6_FILDES
	
	li++ // Pula uma linha
	// Este For varre e imprime o Array contendo a(s) ocorrencia(s)
	For nA := 1 To Len(aOcorrencia)
		// Imprime a(s) Ocorrencia(s)
		@ Li, 006 PSay aOcorrencia[nA][1] // Data da Ocorrencia
		@ Li, 019 PSay aOcorrencia[nA][2] // Sequencia da Ocorrencia
		@ Li, 025 PSay Left(aOcorrencia[nA][3],25) // Ocorrencia
		
		// Verifica se existe mais de uma ocorrencia para pular linha
		If Len(aOcorrencia) > nA
			li ++
		EndIf
	Next nA

	// Este For varre e imprime o Array contendo as Notas Fiscais
	For nB := 1 To Len(aNotas)
		// Imprime a(s) Notas Fiscais
		// Na primeira passagem pelo for ou a linha foi excedida (Pula uma linha e imprime o Registro) 
		If nB == 1  .Or. Pcol() > 200  
	  		nCol := 06 // Controla a Linha em que vao ser impressos as notas
	  		li++
	  		@ Li, nCol PSay STR0009 + IIf( Len(aNotas) > nB, aNotas[nB] + ", ", aNotas[nB] )  // Numero da Nota //"Nota(s): "
	  	   nCol += Len(STR0009) + 1 //"Nota(s): "
	  	Else
	  	   // Este If verifica se imprime ou naum dependendo se a coluna foi excedida
	  	   If (nCol + Len(IIf( Len(aNotas) > nB, aNotas[nB] + ",", aNotas[nB] )) )  < 210
	  	   	@ Li, nCol PSay IIf( Len(aNotas) > nB, aNotas[nB] + ", ", aNotas[nB] )  // Numero da Nota
	  	   EndIf
	  	EndIf		
		
		nCol += Len(IIf( Len(aNotas) > nB, aNotas[nB] + ",", aNotas[nB] )) // Controla em que posicionamento da tela ira imprimir  
		
	Next nB

	li := li + 2 // Pula duas linha	

	(cAlias)->(DbSkip())
	
EndDo

If (cAlias)->(!Eof())
	roda(CbCont,cbtxt,Tamanho) // Chama a funcao que gera o rodape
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios e os indeices	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Fecha area de trabalho
DbSelectArea( cAlias )
DbCloseArea()

Return Nil
