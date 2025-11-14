#INCLUDE "TMSR180.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR180  ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Analise diaria dos fretes                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR180()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR180R3()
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
±±³Uso       ³ TMSR170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local oFilMan
Local oManifest
Local aOrdem     := {}
Local cAliasQry  := GetNextAlias()
Local cAliasQry2 := GetNextAlias()
Local aAreaSM0   := SM0->(GetArea())
Local lDTX_SERMAN := DTX->(FieldPos("DTX_SERMAN")) > 0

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
oReport:= TReport():New("TMSR180",STR0011,"TMR180", {|oReport| ReportPrint(oReport,cAliasQry,cAliasQry2)},STR0012) // "Analise Diaria dos Fretes" ### "Este programa ira emitir a analise diaria dos fretes de acordo com os parametros escolhidos pelo usuario"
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
Aadd( aOrdem, STR0013 ) // "Fil. Manif. + Manifesto"

oFilMan:= TRSection():New(oReport,STR0024,{"DTX"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Filial Manifesto"
oFilMan:SetTotalInLine(.F.)
TRCell():New(oFilMan,"DTX_FILDCA","DTX",STR0014,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // 'Fil.Destino'
TRCell():New(oFilMan,"DES.FILIAL",""   ,STR0026,""        ,15         ,          , {|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DTX_FILDCA,"M0_FILIAL") }) // 'Descrição'

oManifest:= TRSection():New(oFilMan,STR0025,{"DTX"},/*Array com as Ordens do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Manifesto"
oManifest:SetTotalInLine(.F.)
TRCell():New(oManifest,"DTX_MANIFE","DTX",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
If lDTX_SERMAN
	TRCell():New(oManifest,"DTX_SERMAN","DTX",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
EndIf
TRCell():New(oManifest,"PESPG" ,"",STR0015,PesqPict("DT6","DT6_PESCOB"),TamSx3("DT6_PESCOB")[1]+TamSx3("DT6_PESCOB")[2],/*lPixel*/,/*{|| code-block de impressao }*/) // Peso Pago
TRCell():New(oManifest,"PESAPG","",STR0016,PesqPict("DT6","DT6_PESCOB"),TamSx3("DT6_PESCOB")[1]+TamSx3("DT6_PESCOB")[2],/*lPixel*/,/*{|| code-block de impressao }*/) // Peso Pagar
TRCell():New(oManifest,"PESTOT","",STR0017,PesqPict("DT6","DT6_PESCOB"),TamSx3("DT6_PESCOB")[1]+TamSx3("DT6_PESCOB")[2],/*lPixel*/, {|| (cAliasQry2)->PESPG + (cAliasQry2)->PESAPG }) // Peso Total
TRCell():New(oManifest,"FREPG" ,"",STR0018,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/) // Frete Pago
TRCell():New(oManifest,"IMPPG" ,"",STR0019,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/) // Imposto Pago
TRCell():New(oManifest,"TOTPG" ,"",STR0020,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/, {|| (cAliasQry2)->FREPG + (cAliasQry2)->IMPPG }) // Total Pago
TRCell():New(oManifest,"FREAPG","",STR0021,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/) // Frete Pagar
TRCell():New(oManifest,"IMPAPG","",STR0022,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/) // Imposto Pagar
TRCell():New(oManifest,"TOTAPG","",STR0023,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/, {|| (cAliasQry2)->FREAPG + (cAliasQry2)->IMPAPG }) // Total Pagar

TRFunction():New(oManifest:Cell("PESPG" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
TRFunction():New(oManifest:Cell("PESAPG"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
TRFunction():New(oManifest:Cell("PESTOT"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
TRFunction():New(oManifest:Cell("FREPG" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
TRFunction():New(oManifest:Cell("IMPPG" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
TRFunction():New(oManifest:Cell("TOTPG" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
TRFunction():New(oManifest:Cell("FREAPG"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
TRFunction():New(oManifest:Cell("IMPAPG"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
TRFunction():New(oManifest:Cell("TOTAPG"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)

RestArea(aAreaSM0)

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
Static Function ReportPrint(oReport,cAliasQry,cAliasQry2)

Local lDTX_SERMAN := DTX->(FieldPos("DTX_SERMAN")) > 0

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	 

BeginSql Alias cAliasQry
	SELECT DTX_FILIAL, DTX_FILDCA
		FROM %table:DTX%
		WHERE DTX_FILIAL = %xFilial:DTX% 
  		  AND DTX_FILORI = %Exp:mv_par01%
		  AND DTX_DATMAN = %Exp:DTOS(mv_par02)%
  		  AND %NotDel%
	GROUP BY DTX_FILIAL, DTX_FILDCA
	ORDER BY DTX_FILIAL, DTX_FILDCA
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

	If lDTX_SERMAN
		BeginSql Alias cAliasQry2
			SELECT DTX_FILIAL, DTX_FILMAN, DTX_MANIFE, DTX_SERMAN, SUM(PESPG)  PESPG , SUM(FREPG)  FREPG , SUM(IMPPG) IMPPG ,
			       SUM(PESAPG) PESAPG, SUM(FREAPG) FREAPG, SUM(IMPAPG)IMPAPG
			  FROM (
			  SELECT DTX_FILIAL, DTX_FILMAN, DTX_MANIFE, DTX_SERMAN, 
			  	 (CASE WHEN DT6_TIPFRE = '2' THEN 0 ELSE DT6_PESCOB END) PESPG ,
			    (CASE WHEN DT6_TIPFRE = '2' THEN 0 ELSE DT6_VALFRE END) FREPG ,
			    (CASE WHEN DT6_TIPFRE = '2' THEN 0 ELSE DT6_VALIMP END) IMPPG ,
			    (CASE WHEN DT6_TIPFRE = '1' THEN 0 ELSE DT6_PESCOB END) PESAPG,
			    (CASE WHEN DT6_TIPFRE = '1' THEN 0 ELSE DT6_VALFRE END) FREAPG,
			    (CASE WHEN DT6_TIPFRE = '1' THEN 0 ELSE DT6_VALIMP END) IMPAPG
				FROM %table:DTX% DTX, %table:DUD% DUD, %table:DT6% DT6
				WHERE DTX_FILIAL = %xFilial:DTX%
					AND DTX_FILORI = %Exp:mv_par01%
					AND DTX_DATMAN = %Exp:DTOS(mv_par02)%
					AND DTX.%NotDel%
					AND DUD_FILIAL = %xFilial:DUD%
					AND DUD_VIAGEM = DTX_VIAGEM
			      	AND DUD_FILMAN = DTX_FILMAN
			     	AND DUD_MANIFE = DTX_MANIFE
			      	AND DUD_SERMAN = DTX_SERMAN
					AND DUD_FILDCA = %report_param:(cAliasQry)->DTX_FILDCA%
					AND DUD.%NotDel%
			      AND DT6_FILIAL = %xFilial:DT6%
			      AND DT6_FILDOC = DUD_FILDOC
			      AND DT6_DOC    = DUD_DOC
			      AND DT6_SERIE  = DUD_SERIE
			      AND DT6.%NotDel% ) QUERY
			GROUP BY DTX_FILIAL, DTX_FILMAN, DTX_MANIFE, DTX_SERMAN
			ORDER BY DTX_FILIAL, DTX_FILMAN, DTX_MANIFE, DTX_SERMAN
		EndSql
	Else           
		BeginSql Alias cAliasQry2                                            
			SELECT DTX_FILIAL, DTX_FILMAN, DTX_MANIFE, SUM(PESPG)  PESPG , SUM(FREPG)  FREPG , SUM(IMPPG) IMPPG ,
		       SUM(PESAPG) PESAPG, SUM(FREAPG) FREAPG, SUM(IMPAPG)IMPAPG
			  FROM (
			  SELECT DTX_FILIAL, DTX_FILMAN, DTX_MANIFE, 
			  	 (CASE WHEN DT6_TIPFRE = '2' THEN 0 ELSE DT6_PESCOB END) PESPG ,
			    (CASE WHEN DT6_TIPFRE = '2' THEN 0 ELSE DT6_VALFRE END) FREPG ,
			    (CASE WHEN DT6_TIPFRE = '2' THEN 0 ELSE DT6_VALIMP END) IMPPG ,
			    (CASE WHEN DT6_TIPFRE = '1' THEN 0 ELSE DT6_PESCOB END) PESAPG,
			    (CASE WHEN DT6_TIPFRE = '1' THEN 0 ELSE DT6_VALFRE END) FREAPG,
			    (CASE WHEN DT6_TIPFRE = '1' THEN 0 ELSE DT6_VALIMP END) IMPAPG
				FROM %table:DTX% DTX, %table:DUD% DUD, %table:DT6% DT6
				WHERE DTX_FILIAL = %xFilial:DTX%
					AND DTX_FILORI = %Exp:mv_par01%
					AND DTX_DATMAN = %Exp:DTOS(mv_par02)%
					AND DTX.%NotDel%
					AND DUD_FILIAL = %xFilial:DUD%
					AND DUD_VIAGEM = DTX_VIAGEM
			      AND DUD_FILMAN = DTX_FILMAN
			      AND DUD_MANIFE = DTX_MANIFE
					AND DUD_FILDCA = %report_param:(cAliasQry)->DTX_FILDCA%
					AND DUD.%NotDel%
			      AND DT6_FILIAL = %xFilial:DT6%
			      AND DT6_FILDOC = DUD_FILDOC
			      AND DT6_DOC    = DUD_DOC
			      AND DT6_SERIE  = DUD_SERIE
			      AND DT6.%NotDel% ) QUERY
				GROUP BY DTX_FILIAL, DTX_FILMAN, DTX_MANIFE
				ORDER BY DTX_FILIAL, DTX_FILMAN, DTX_MANIFE
		EndSql
	EndIf
 
End REPORT QUERY oReport:Section(1):Section(1)

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(DTX->(LastRec()))

oReport:Section(1):Print()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMSR180R3 ³ Autor ³ Henry Fila            ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Analise diaria dos fretes                                   ³±±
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR180R3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define Variaveis                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local Titulo  := STR0001 //"Analise Diaria dos Fretes"
Local cDesc1  := STR0002 //"Este programa ira emitir a analise diaria dos fretes"
Local cDesc2  := STR0003 //"de acordo com os parametros escolhidos pelo usuario"
Local cDesc3  := ""

Local cString := "DTX"  // Alias utilizado na Filtragem
Local lDic    := .F. // Habilita/Desabilita Dicionario
Local lComp   := .T. // Habilita/Desabilita o Formato Comprimido/Expandido
Local lFiltro := .T. // Habilita/Desabilita o Filtro
Local wnrel   := "TMSR180"  // Nome do Arquivo utilizado no Spool
Local nomeprog:= "TMSR180"  // nome do programa

Private Tamanho := "M" // P/M/G
Private Limite  := 132 // 80/132/220
Private cPerg   := "TMR180"  // Pergunta do Relatorio
Private aReturn := { STR0004, 1,STR0005, 1, 2, 1, "",1 }   //"Zebrado"###"Administracao"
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as Perguntas Seleciondas                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,,lComp,Tamanho,lFiltro)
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

RptStatus({|lEnd| ImpDet(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

dbSelectArea("DTX")
dbSetOrder(1)
	
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ ImpDet   ³ Autor ³ Henry Fila            ³ Data ³24.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controle de Fluxo do Relatorio.                             ³±±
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

Static Function ImpDet(lEnd,wnrel,cString,nomeprog,Titulo)

Local aStruDTX  := {}
Local aStruDUD  := {}
Local aStruDT6  := {}

Local cQuery    := "" 
Local cCabec1   := ""
Local cCabec2   := ""

Local cIndDTX   := ""
Local cAliasDTX := "DTX"
Local cAliasDUD := "DUD"
Local cAliasDT6 := "DT6"
Local cViagem   := ""
Local cFilMan   := ""
Local cManifes  := ""
Local cFilDoc   := ""
Local cDoc      := ""
Local cSerie    := ""
Local cArqTrb   := ""
Local cFilDca   := ""
Local cCondDTX  := ""
Local cKeyDTX   := ""
Local lQuery    := .F.
Local lSkip     := .F.
Local lGravou   := .F.
Local nx
Local li        := 100 // Contador de Linhas
Local nPesoPago   := 0
Local	nPesoPagar  := 0
Local	nTotalPeso  := 0
Local nFretePago  := 0
Local nImpPago    := 0
Local nFretePagar := 0
Local nImpPagar   := 0
Local nTotDest1   := 0
Local nTotDest2   := 0
Local nTotDest3   := 0
Local nTotDest4   := 0
Local nTotDest5   := 0
Local nTotDest6   := 0
Local nGerDest1   := 0
Local nGerDest2   := 0
Local nGerDest3   := 0
Local nGerDest4   := 0
Local nGerDest5   := 0
Local nGerDest6   := 0
Local cAlias
Local lImpTot     := .F.

aStruDTX  := {}
aStruDUD  := {}
aStruDT6  := {}
cQuery    := "" 
nX        := 0

Tmsr180Trb(@cArqTrb,@cAlias)

dbSelectArea(cString)
dbSetOrder(1)
cIndDTX := CriaTrab(NIL,.F.)

If TcSrvType() != "AS/400"	

	lQuery   := .T.
	
	aStruDTX := DTX->(dbStruct())
	aStruDUD := DUD->(dbStruct())
	aStruDT6 := DT6->(dbStruct())				

	cAliasDTX := GetNextAlias()
	cAliasDUD := cAliasDTX
	cAliasDT6 := cAliasDTX		

	cQuery := "SELECT DTX.*,DUD.*,DT6.*"		
		
	cQuery += " FROM "+ RetSqlName("DTX")+ " DTX, "
	cQuery += RetSqlName("DUD")+ " DUD, "		
	cQuery += RetSqlName("DT6")+ " DT6 "		
	cQuery += " WHERE "
	cQuery += "DTX.DTX_FILIAL = '"+xFilial("DTX")+ "' AND "
	cQuery += "DTX.DTX_FILORI = '"+mv_par01+ "' AND "		
	cQuery += "DTX.DTX_DATMAN ='"+Dtos(mv_par02)+"' AND "
	cQuery += "DTX.D_E_L_E_T_=' ' AND "                      
		
	cQuery += "DUD.DUD_FILIAL = '"+xFilial("DUD")+"' AND "
	cQuery += "DUD.DUD_VIAGEM = DTX.DTX_VIAGEM AND "
	cQuery += "DUD.DUD_FILMAN = DTX.DTX_FILMAN AND "		
	cQuery += "DUD.DUD_MANIFE = DTX.DTX_MANIFE AND "		   
	cQuery += "DUD.D_E_L_E_T_=' ' AND "                      		

	cQuery += "DT6.DT6_FILIAL = '"+xFilial("DT6")+"' AND "
	cQuery += "DT6.DT6_FILDOC = DUD.DUD_FILDOC AND "
	cQuery += "DT6.DT6_DOC    = DUD.DUD_DOC AND "		
	cQuery += "DT6.DT6_SERIE  = DUD.DUD_SERIE AND "		
	cQuery += "DT6.D_E_L_E_T_=' ' "
		
	cQuery += "ORDER BY "+SqlOrder(DTX->(IndexKey()))
			
	cQuery := ChangeQuery(cQuery)
	dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),cAliasDTX,.f.,.t.)		

	For nX := 1 To Len(aStruDTX)
		If aStruDTX[nX][2]!="C"
			TcSetField(cAliasDTX,aStruDTX[nX][1],aStruDTX[nX][2],aStruDTX[nX][3],aStruDTX[nX][4])
     	EndIf
	Next nX			

	For nX := 1 To Len(aStruDUD)
		If aStruDUD[nX][2]!="C"
			TcSetField(cAliasDUD,aStruDUD[nX][1],aStruDUD[nX][2],aStruDUD[nX][3],aStruDUD[nX][4])
     	EndIf
	Next nX			

	For nX := 1 To Len(aStruDT6)
		If aStruDT6[nX][2]!="C"
			TcSetField(cAliasDT6,aStruDT6[nX][1],aStruDT6[nX][2],aStruDT6[nX][3],aStruDT6[nX][4])
     	EndIf
	Next nX			

	dbGotop()
		
Else

	dbSelectArea("DTX")
	dbSetOrder(1)
	cIndDTX := CriaTrab(NIL,.F.)
	cKeyDTX := DTX->(IndexKey())

	cCondDTX += 'DTX_FILIAL == "'+xFilial("DTX")+'" .And.' 
	cCondDTX += 'DTX_FILORI == "'+mv_par01+'" .And.' 		
	cCondDTX += 'Dtos(DTX_DATMAN) == "'+Dtos(mv_par02)+'"'
			
	IndRegua("DTX",cIndDTX,cKeyDTX,,cCondDTX) //"Selecionando Registros ..."    
		
	nIndDTX := RetIndex("DTX")
	dbSetIndex(cIndDTX+OrdBagExT())
	dbSetOrder(nIndDTX+1)       
	dbGotop()

Endif

SetRegua((cAliasDTX)->(LastRec()))

While (cAliasDTX)->(!Eof())

	IncRegua()

	lSkip   := .F.
	lGravou := .F.

	If !lQuery
		(cAliasDUD)->(dbSetOrder(5))
		(cAliasDUD)->(MsSeek(xFilial("DUD")+(cAliasDTX)->DTX_FILORI+(cAliasDTX)->DTX_VIAGEM+(cAliasDTX)->DTX_FILMAN+DTX->DTX_MANIFE))
	Endif

	cViagem := (cAliasDTX)->DTX_VIAGEM
	cFilMan := (cAliasDTX)->DTX_FILMAN
	cManifes:= (cAliasDTX)->DTX_MANIFE
	cFilDca := (cAliasDTX)->DTX_FILDCA
                                                     
	nPesoPago   := 0
	nPesoPagar  := 0
	nTotalPeso  := 0

	nFretePago  := 0
	nImpPago    := 0
					
	nFretePagar := 0
	nImpPagar   := 0
	

	While (cAliasDUD)->(!Eof()).And.(cAliasDUD)->DUD_FILIAL == xFilial("DUD") .And.;
												(cAliasDUD)->DUD_VIAGEM == cViagem .And.;
												(cAliasDUD)->DUD_FILMAN == cFilMan .And.;
												(cAliasDUD)->DUD_MANIFE == cManifes
												
		If !lQuery
			(cAliasDT6)->(dbSetOrder(1))
			(cAliasDT6)->(MsSeek(xFilial("DT6")+(cAliasDUD)->DUD_FILDOC+(cAliasDUD)->DUD_DOC+DUD->DUD_SERIE))
		Endif			

		cFilDoc := (cAliasDUD)->DUD_FILDOC
		cDoc    := (cAliasDUD)->DUD_DOC
		cSerie  := (cAliasDUD)->DUD_SERIE

		While (cAliasDT6)->(!Eof()) .And. (cAliasDT6)->DT6_FILIAL == xFilial("DT6") .And.;
														(cAliasDT6)->DT6_FILDOC == cFilDoc .And.;
														(cAliasDT6)->DT6_DOC == cDoc .And.;
														(cAliasDT6)->DT6_SERIE == cSerie
			lGravou := .T.
		                                                                                     
			Do Case
				Case (cAliasDT6)->DT6_TIPFRE == "1"
					nPesoPago   += (cAliasDT6)->DT6_PESCOB
					nTotalPeso  += nPesoPago					
					
					nFretePago  += (cAliasDT6)->DT6_VALFRE					
					nImpPago    += (cAliasDT6)->DT6_VALIMP

				Case (cAliasDT6)->DT6_TIPFRE == "2"
					nPesoPagar  += (cAliasDT6)->DT6_PESCOB
					nTotalPeso  += nPesoPagar										
					
					nFretePagar += (cAliasDT6)->DT6_VALFRE			
					nImpPagar   += (cAliasDT6)->DT6_VALIMP					
			EndCase	
				
			(cAliasDT6)->(dbSkip())
			lSkip := .T.
				
		EndDo												

		If !lQuery .Or. !lSkip
			(cAliasDUD)->(dbSkip())
		Endif			
	EndDo													

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava TRB caso houve movimentacao        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lGravou

		dbSelectArea(cAlias)
		RecLock(cAlias,.T.)
			(cAlias)->TRB_FILDCA := cFilDca
			(cAlias)->TRB_MANIFE := cManifes
			(cAlias)->TRB_PESO   := nPesoPago
			(cAlias)->TRB_PESOPA := nPesoPagar
			(cAlias)->TRB_FRTPAG := nFretePago
			(cAlias)->TRB_IMPPAG := nImpPago
			(cAlias)->TRB_FRTAPA := nFretePagar
			(cAlias)->TRB_IMPAPA := nImpPagar
		MsUnlock()	

	Endif
	
	If !lQuery .Or. !lSkip       
		(cAliasDTX)->(dbSkip())	
	Endif	
		
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a impressão do relatorio         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea(cAlias)
SetRegua((cAlias)->(LastRec()))
(cAlias)->(dbGoTop())

While (cAlias)->(!Eof())

	IncRegua()
	lImpTot := .T.

	If lEnd
		@ Prow()+1,001 PSAY STR0006 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf

	cCabec1   := STR0007  //"FILIAL   NUMERO    -------- PESO --------   -------------- FRETE PAGO --------------   -------------- FRETE PAGAR --------------"
	cCabec2   := STR0008		 //"DESTINO   MANIF      PAGO   PAGAR   TOTAL           FRETE       IMPOSTO        TOTAL          FRETE        IMPOSTO         TOTAL"

	If ( li > 58 )
		li := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho)
		li++	
		//"          1         2         3         4         5         6         7         8         9         10        11        12        13
		//"01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

		//"FILIAL   NUMERO    -------- PESO --------   -------------- FRETE PAGO --------------   -------------- FRETE PAGAR --------------" 
		//"DESTINO   MANIF      PAGO   PAGAR   TOTAL           FRETE       IMPOSTO        TOTAL          FRETE        IMPOSTO         TOTAL"		
		//"XX       XXXXXX   999,999 999,999 999,999    9,999,999.99  9,999,999.99 9,999,999.99   9,999,999.99   9,999,999.99  9,999,999.99
	EndIf

	cFilDca := (cAlias)->TRB_FILDCA
	
	@ li,000 PSAY (cAlias)->TRB_FILDCA+"-"+paDR(Tabela("M1",(cAlias)->TRB_FILDCA,.F.),3)
	
	While (cAlias)->(!Eof()) .And. (cAlias)->TRB_FILDCA == cFilDca	
		
		@ li,009 PSAY (cAlias)->TRB_MANIFE
		
		@ li,018 PSAY (cAlias)->TRB_PESO Picture "@E 999,999"
		@ li,026 PSAY (cAlias)->TRB_PESOPA Picture "@E 999,999"
		@ li,034 PSAY (cAlias)->TRB_PESO+(cAlias)->TRB_PESOPA Picture "@E 999,999"		
		
	   @ li,045 PSAY (cAlias)->TRB_FRTPAG Picture "@E 9,999,999.99"		
	   @ li,059 PSAY (cAlias)->TRB_IMPPAG Picture "@E 9,999,999.99"			   
	   @ li,072 PSAY (cAlias)->TRB_FRTPAG+(cAlias)->TRB_IMPPAG Picture "@E 9,999,999.99"		        

	   @ li,087 PSAY (cAlias)->TRB_FRTAPA Picture "@E 9,999,999.99"		
	   @ li,102 PSAY (cAlias)->TRB_IMPAPA Picture "@E 9,999,999.99"			   
	   @ li,116 PSAY (cAlias)->TRB_FRTAPA+(cAlias)->TRB_IMPAPA Picture "@E 9,999,999.99"		        

		nTotDest1 += (cAlias)->TRB_PESO
		nTotDest2 += (cAlias)->TRB_PESOPA
		nTotDest3 += (cAlias)->TRB_FRTPAG
		nTotDest4 += (cAlias)->TRB_IMPPAG
		nTotDest5 += (cAlias)->TRB_FRTAPA
		nTotDest6 += (cAlias)->TRB_IMPAPA

		li++
		(cAlias)->(dbSkip())

	Enddo	                          

	@ li,000 PSAY STR0009 //"TOTAL DESTINO"

	@ li,018 PSAY nTotDest1 Picture "@E 999,999"
	@ li,026 PSAY nTotDest2 Picture "@E 999,999"
	@ li,034 PSAY nTotDest1+nTotDest2 Picture "@E 999,999"		
	
   @ li,045 PSAY nTotDest3 Picture "@E 9,999,999.99"		
   @ li,059 PSAY nTotDest4 Picture "@E 9,999,999.99"			   
   @ li,072 PSAY nTotDest3+nTotDest4 Picture "@E 9,999,999.99"		        

   @ li,087 PSAY nTotDest5 Picture "@E 9,999,999.99"		
   @ li,102 PSAY nTotDest6 Picture "@E 9,999,999.99"			   
   @ li,116 PSAY nTotDest5+nTotDest6 Picture "@E 9,999,999.99"		        
   
   nGerDest1 += nTotDest1
   nGerDest2 += nTotDest2
   nGerDest3 += nTotDest3
   nGerDest4 += nTotDest4
   nGerDest5 += nTotDest5
   nGerDest6 += nTotDest6
   
   nTotDest1 := 0
   nTotDest2 := 0
   nTotDest3 := 0
   nTotDest4 := 0
   nTotDest5 := 0
   nTotDest6 := 0

	li++
	@ li,000 PSAY __PrtThinLine()			
	li++

Enddo

If lImpTot	
	@ li,000 PSAY STR0010 //"TOTAL GERAL"

	@ li,018 PSAY nGerDest1 Picture "@E 9999,999"
	@ li,026 PSAY nGerDest2 Picture "@E 9999,999"
	@ li,034 PSAY nGerDest1+nGerDest2 Picture "@E 9999,999"		

	@ li,045 PSAY nGerDest3 Picture "@E 9,999,999.99"		
	@ li,059 PSAY nGerDest4 Picture "@E 9,999,999.99"			   
	@ li,072 PSAY nGerDest3+nGerDest4 Picture "@E 9,999,999.99"		        

	@ li,087 PSAY nGerDest5 Picture "@E 9,999,999.99"		
	@ li,102 PSAY nGerDest6 Picture "@E 9,999,999.99"			   
	@ li,116 PSAY nGerDest5+nGerDest6 Picture "@E 9,999,999.99"		        
Endif  

dbSelectArea((cAlias))
dbCloseArea()
Ferase(cArqTrb+GetDBExtension())
Ferase(cArqTrb+OrdBagExt())
                   
If lQuery
	dbSelectArea(cAliasDTX)
	dbCloseArea()
Else	     
	dbSelectArea("DTX")
	Ferase(cIndDTX+OrdBagExt())
	RetIndex("DTX")
Endif

dbSelectArea("DTX")
dbSetOrder(1)	

Set Device To Screen
Set Printer To
If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OMR010Trb   ºAutor  ³Henry Fila          º Data ³  21/06/01 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria arquivo temporario para tabela de precos              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: Nome do arquivo que sera gerado por referencia       º±±
±±º          ³ExpN2: Ordem dos produtos a serem listados                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5dl                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tmsr180Trb(cArqTrb,cAlias)

Local aCampos := {}
Local cTamMan   := TamSX3("DTX_MANIFE")[1]

AADD(aCampos,{"TRB_FILDCA" ,"C",02,0}) 
AADD(aCampos,{"TRB_MANIFE" ,"C",cTamMan,0}) 
AADD(aCampos,{"TRB_PESO"   ,"N",15,2}) 
AADD(aCampos,{"TRB_PESOPA" ,"N",15,2}) 
AADD(aCampos,{"TRB_FRTPAG" ,"N",12,2}) 
AADD(aCampos,{"TRB_IMPPAG" ,"N",12,2}) 
AADD(aCampos,{"TRB_FRTAPA" ,"N",12,2}) 
AADD(aCampos,{"TRB_IMPAPA" ,"N",12,2}) 

cAlias  := GetNextAlias()
cArqTRB := CriaTrab(aCampos,.T.)

dbUseArea(.T.,,cArqTRB,cAlias,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mesmo em processadores velozes, a CriaTrab nunca provocar  erros:³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

IndRegua(cAlias,cArqTrb,"TRB_FILDCA+TRB_MANIFE")

Return