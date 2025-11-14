
#Include "QIER010.CH"
#Include "PROTHEUS.CH"
#Include "report.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIER010   ºAutor  ³Telso Carneiro      º Data ³  30/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio Da Amarracao Produto X Fornecedor                º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function QIER010()
Local oReport	
Local lRelease:= GetRpoRelease("R1.2")

If FindFunction("TRepInUse") .And. TRepInUse()
	If lRelease
		Pergunte("QER010R",.F.)
	Else
		Pergunte("QER010 ",.F.)
	Endif
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	Return QIER010R3()	// Executa versão anterior do fonte
EndIf

Return


Static Function ReportDef()
Local cTitulo	:= OemToAnsi(STR0003) //"Amarracao Produto x Fornecedor"
Local cDesc1 	:= OemToAnsi(STR0001) //"Serao relacionados os Fornecedores com seus "
Local cDesc2 	:= OemToAnsi(STR0002) //"respectivos Produtos."
Local wnrel  	:= "QIER010"
Local cPerg   	:= If(GetRpoRelease("R1.2"),"QER010R","QER010 ")
Local oReport
Local oSection1 
Local oSection2 
Private cAliasSA5	:="SA5"
Private cAliasQF4	:="QF4"

DEFINE REPORT oReport NAME wnrel TITLE cTitulo PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1+cDesc2)

DEFINE SECTION oSection1 OF oReport TITLE TITSX3("A5_FORNECE")[1] TABLES "SA5","SA2"

DEFINE CELL NAME "A5_FORNECE"  OF oSection1 ALIAS "SA5"
DEFINE CELL NAME "A5_LOJA"     OF oSection1 ALIAS "SA5"
DEFINE CELL NAME "A2_NOME"     OF oSection1 ALIAS "SA2" BLOCK {|| POSICIONE("SA2",1,xFilial("SA2")+(cAliasSA5)->A5_FORNECE+(cAliasSA5)->A5_LOJA,"A2_NOME") }

DEFINE SECTION oSection2 OF oSection1 TITLE TITSX3("A5_PRODUTO")[1] TABLES "SA5","QE6"

DEFINE CELL NAME "A5_PRODUTO"  	OF oSection2 ALIAS "SA5"   BLOCK {|| (cAliasSA5)->A5_PRODUTO+" "+POSICIONE("QE6",1, xFilial("QE6")+(cAliasSA5)->A5_PRODUTO,"QE6_DESCPO") }
DEFINE CELL NAME "A5_SITU"  	OF oSection2 ALIAS "SA5"   BLOCK {|| POSICIONE("QEG",1,xFilial("QEG")+(cAliasSA5)->A5_SITU,"QEG_NIVEL") }
DEFINE CELL NAME "A5_SKPLOT"  	OF oSection2 ALIAS "SA5" SIZE 36 BLOCK {|| POSICIONE("QEF",1,xFilial("QEF")+(cAliasSA5)->A5_SKPLOT,"QEF_DESCRI") }
DEFINE CELL NAME "A5_RIAI"  	OF oSection2 ALIAS "SA5"
DEFINE CELL NAME "A5_VALRIAI"  	OF oSection2 ALIAS "SA5"
DEFINE CELL NAME "A5_CODPRF"  	OF oSection2 ALIAS "SA5"
DEFINE CELL NAME "A5_FABREV"  	OF oSection2 ALIAS "SA5" BLOCK{|| Iif(!Empty((cAliasSA5)->A5_FABREV),Iif((cAliasSA5)->A5_FABREV=='F',STR0010,Iif((cAliasSA5)->A5_FABREV=='R',STR0011,STR0012)),"")} //"FABRIC. "###"REVEND. "###"PERMUTA "
																  

DEFINE CELL NAME "A5_TEMPLIM"  	OF oSection2 ALIAS "SA5"       

DEFINE SECTION oSection3 OF oSection2 TITLE TITSX3("QF4_ENSAIO")[1] TABLES "QF4"

DEFINE CELL NAME "QF4_ENSAIO"  	OF oSection3 ALIAS "QF4"                   
DEFINE CELL NAME "cPlano"  		OF oSection3 ALIAS "QF4" TITLE OemToAnsi(STR0014) BLOCK {|| QA_Plano((cAliasQF4)->QF4_TIPAMO,.T.) } //"DESCR.PL. AMOSTRAGEM"
DEFINE CELL NAME "QF4_PLAMO"  	OF oSection3 ALIAS "QF4" 
DEFINE CELL NAME "QF4_NQA"  	OF oSection3 ALIAS "QF4"
DEFINE CELL NAME "QF4_NIVEL"  	OF oSection3 ALIAS "QF4"
                                                             
Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrinºAutor  ³Telso Carneiro      º Data ³  19/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatorio Personalizavel                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³QIER010()                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                  
Static Function PrintReport(oReport) 
#IFNDEF TOP  
	Local cFiltro   := "" 
	Local cKey
	Local cIndex1  := CriaTrab(Nil,.F.)
#ENDIF                        
Private lRelease	:= GetRpoRelease("R1.2")

cAliasSA5	:= "SA5"
cAliasQF4	:= "QF4"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtragem do relatório                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao SQL                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr(oReport:uParam) 
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query do relatório da secao 1                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRelease 
		BEGIN REPORT QUERY oReport:Section(1)
		
		cAliasSA5 := GetNextAlias()
		
		BeginSql Alias cAliasSA5
	
		SELECT SA5.A5_FILIAL,SA5.A5_FORNECE,SA5.A5_LOJA,SA5.A5_PRODUTO,SA5.A5_SITU,SA5.A5_SKPLOT,
			SA5.A5_RIAI,SA5.A5_VALRIAI,SA5.A5_CODPRF,SA5.A5_FABREV,SA5.A5_TEMPLIM
		 	
		 	FROM %table:SA5% SA5 
			WHERE SA5.A5_FILIAL = %xFilial:SA5% AND 
			      SA5.%notDel%  		                
	
		ORDER BY A5_FILIAL,A5_FORNECE,A5_LOJA,A5_PRODUTO
				
		EndSql 
		END REPORT QUERY oReport:Section(1) PARAM MV_PAR01
	Else
		BEGIN REPORT QUERY oReport:Section(1)
		
		cAliasSA5 := GetNextAlias()
		
		BeginSql Alias cAliasSA5
	
		SELECT SA5.A5_FILIAL,SA5.A5_FORNECE,SA5.A5_LOJA,SA5.A5_PRODUTO,SA5.A5_SITU,SA5.A5_SKPLOT,
			SA5.A5_RIAI,SA5.A5_VALRIAI,SA5.A5_CODPRF,SA5.A5_FABREV,SA5.A5_TEMPLIM
		 	
		 	FROM %table:SA5% SA5 
			WHERE SA5.A5_FILIAL = %xFilial:SA5% AND 
				SA5.A5_FORNECE BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% AND
				SA5.%notDel%  		                
	
		ORDER BY A5_FILIAL,A5_FORNECE,A5_LOJA,A5_PRODUTO
				
		EndSql 
		END REPORT QUERY oReport:Section(1)
	
	Endif
	
	oReport:Section(1):Section(1):SetParentQuery()	
	oReport:Section(1):Section(1):SetParentFilter( { |cParam| (cAliasSA5)->A5_FILIAL+(cAliasSA5)->A5_FORNECE+(cAliasSA5)->A5_LOJA == cParam },{ || (cAliasSA5)->A5_FILIAL+(cAliasSA5)->A5_FORNECE+(cAliasSA5)->A5_LOJA })

	BEGIN REPORT QUERY oReport:Section(1):Section(1):Section(1)
	
	cAliasQF4 := GetNextAlias()
	
	BeginSql Alias cAliasQF4

	SELECT QF4.QF4_FILIAL,QF4.QF4_PRODUT,QF4.QF4_ENSAIO,QF4.QF4_TIPAMO,QF4.QF4_PLAMO,QF4.QF4_NQA,QF4.QF4_NIVEL
	 	
	 	FROM %table:QF4% QF4 	
		WHERE QF4.QF4_FILIAL = %xFilial:QF4% AND 
			QF4.QF4_FORNEC = %Report_Param:(cAliasSA5)->A5_FORNECE% AND
			QF4.QF4_LOJFOR = %Report_Param:(cAliasSA5)->A5_LOJA% AND
			QF4.QF4_PRODUT = %Report_Param:(cAliasSA5)->A5_PRODUTO% AND
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³SubSelect para garantir a ultima revisao do QE6   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			QF4.QF4_REVI = ( SELECT  MAX(QE6.QE6_REVI) FROM  %table:QE6% QE6
									WHERE QE6.QE6_FILIAL = %xFilial:QE6%   AND
									 QE6.QE6_PRODUT =  QF4.QF4_PRODUT  AND  
									 QE6.QE6_SITREV = '0' AND
									 QE6.QE6_DTINI <= %exp:DTOS(dDatabase)% AND
									 QE6.%notDel%)  AND
			QF4.%notDel%  		                
    ORDER BY QF4_FILIAL,QF4_FORNEC,QF4_LOJFOR,QF4_PRODUT,QF4_REVI,QF4_ENSAIO
			
	EndSql 
	END REPORT QUERY oReport:Section(1):Section(1):Section(1)

	oReport:Section(1):Section(1):Section(1):SetParentFilter( { |cParam| (cAliasQF4)->QF4_PRODUT == cParam },{ || (cAliasSA5)->A5_PRODUTO })
	TRPosition():New(oReport:Section(1):Section(1),"SA2", 1, {|| xFilial("SA2")+(cAliasSA5)->A5_FORNECE+(cAliasSA5)->A5_LOJA})
	TRPosition():New(oReport:Section(1):Section(1):Section(1),"QE6", 1, {|| xFilial("QE6")+(cAliasQF4)->QF4_PRODUT})

#ELSE
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao Advpl                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeAdvplExpr(oReport:uParam)

	DbSelectarea("SA5")
	DbSetOrder(1)
  	cFiltro:= 'SA5->A5_FILIAL == "'+xFilial("SA5")+'" .And. ' 
	If lRelease 
		cFiltro+= mv_par01                            
	Else
		cFiltro+= 'SA5->A5_FORNECE >= "'+mv_par01+'" .And. SA5->A5_FORNECE <= "'+mv_par02+'" '
	Endif
	
	oReport:Section(1):SetFilter(cFiltro,IndexKey())
		
	oReport:Section(1):Section(1):SetParentQuery()	
	oReport:Section(1):Section(1):SetParentFilter( { |cParam| (cAliasSA5)->A5_FILIAL+(cAliasSA5)->A5_FORNECE+(cAliasSA5)->A5_LOJA == cParam },{ || (cAliasSA5)->A5_FILIAL+(cAliasSA5)->A5_FORNECE+(cAliasSA5)->A5_LOJA })

	DbSelectarea("QF4")
	DbSetOrder(1)
	
	cFiltro:= 'QF4->QF4_FILIAL == "'+xFilial("QF4")+'" .And. '
	If lRelease
		cFiltro+= StrTran ( MV_PAR01 , "A5_FORNECE" , "QF4_FORNEC" ) 
	Else
		cFiltro+= 'QF4->QF4_FORNEC >= "'+mv_par01+'" .And. QF4->QF4_FORNEC <= "'+mv_par02+'" '
	Endif
	
	oReport:Section(1):Section(1):Section(1):SetFilter(cFiltro,IndexKey())
	
	oReport:Section(1):Section(1):Section(1):SetParentFilter( { |cParam| (cAliasQF4)->QF4_PRODUT == cParam },{ || (cAliasSA5)->A5_PRODUTO })					            
	oReport:Section(1):Section(1):Section(1):SetLineCondition({|| (cAliasQF4)->QF4_REVI == QA_UltRevEsp((cAliasSA5)->A5_PRODUTO,dDataBase,.F.,,"QIE") })
	TRPosition():New(oReport:Section(1):Section(1),"SA2", 1, {|| xFilial("SA2")+SA5->A5_FORNECE+SA5->A5_LOJA})
	TRPosition():New(oReport:Section(1):Section(1):Section(1),"QE6", 1, {|| xFilial("QE6")+SA5->A5_PRODUTO})
		
#ENDIF		                          

oReport:Section(1):Print()

Return NIL


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIER010  ³ Autor ³ Vera Lucia S. Simoes  ³ Data ³ 21.01.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emiss„o da Amarracao Produto X Fornecedor                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIER010(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Vera        ³19/04/99³------³ Inclusao da Loja do Fornecedor           ³±±
±±³Paulo Emidio³21/09/00³------³Retirada dos comentarios no Plano de Amost³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QIER010R3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL wnrel
LOCAL cDesc1  := STR0001	//"Serao relacionados os Fornecedores com seus "
LOCAL cDesc2  := STR0002	//"respectivos Produtos."
LOCAL cDesc3  := ""
LOCAL cString := "SA5" 
LOCAL lRet    := .t.

PRIVATE titulo   := STR0003	//"Amarracao Produto x Fornecedor"
PRIVATE ctamanho := "M"
PRIVATE cPerg    := "QER010 "
PRIVATE aReturn  := { STR0004, 1,STR0005, 1, 2, 1, "",1 }		//"Zebrado"###"Administracao"
PRIVATE nomeprog := "QIER010",nLastKey := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "QIER010"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("QER010",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01             // Fornecedor De           	         ³
//³ mv_par02             // Fornecedor Ate                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.T.,cTamanho)

	If nLastKey == 27
		Set Filter To
		lRet := .f.
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Considera a configuracao do usuario                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		SetDefault(aReturn,cString)

		If nLastKey == 27
			Set Filter To
			lRet := .f.
		Endif

		If lRet
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se ha' dados a imprimir c/ a opcao selecionada      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SA5")
			dbSetOrder(1)
			dbSeek(xFilial("SA5")+mv_par01,.t.)
			if eof() .or. A5_FILIAL+A5_FORNECE > xFilial("SA5")+mv_par02
		      Help(" ",1,"QA_NAOIMP")
				lRet := .f.
			EndIf

			If lRet
				RptStatus({|lEnd| R010Imp(@lEnd,wnrel,cString)},Titulo)
			EndIf
		EndIf
	EndIf
EndIf
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R010IMP  ³ Autor ³ Vera Lucia S. Simoes  ³ Data ³ 21.01.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIER010			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R010Imp(lEnd,wnrel,cString)
Local CbTxt
Local cbCont  := 00
Local nCount  := 0
Local limite  := 132
Local cForAnt := " "
Local lFirst  := .T.
Local cUltRev := " "
Local cPlano  := ''  

//							   		 1			  2			3			 4			  5			6			 7			  8			9    	   10			 11        12        
//                   0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
cabec1:= STR0006 // "CODIGO PRODUTO  SITUACAO        SKIP-LOTE                           RIAI     VAL.RIAI"
cabec2:= STR0007 // "DESCRICAO DO PRODUTO            REFERENCIA FORNECEDOR               F/R/P    TEMPO LIM."

cbtxt := SPACE(10)

Li    := 80
m_pag := 01

nTipo := IF(aReturn[04]==1,15,18)

dbSelectArea("SA5")
dbSetOrder(1)
dbSeek(xFilial("SA5")+mv_par01,.t.)

SetRegua(RecCount())

While !Eof() .and. A5_FILIAL+A5_FORNECE <= xFilial("SA5")+mv_par02

	If lEnd
		@PROW()+1,001 PSAY STR0008	//"CANCELADO PELO OPERADOR"		
		Exit
	Endif

	IncRegua()

	If m_pag <> 01	// Na 1a. vez imprime depois do cabecalho
		SA2->(dbSetOrder(1))
		SA2->(dbSeek(xFilial("SA2")+SA5->A5_FORNECE+SA5->A5_LOJA))
		@Li , 00 PSAY STR0009 + AllTrim(SA5->A5_FORNECE) + " - " + AllTrim(SA5->A5_LOJA) +;	// "FORNECEDOR: "
				 " - " + SA2->A2_NOME
		Li+=2
	EndIf

	nCount  := 0
	cForAnt := A5_FORNECE+A5_LOJA

	dbSelectArea("SA5")
	While !eof() .and. A5_FILIAL+A5_FORNECE+A5_LOJA == xFilial("SA5")+cForAnt
	
		If lEnd
			@PROW()+1,001 PSAY STR0008	//"CANCELADO PELO OPERADOR"
			Exit
		Endif

		If Li > 60
			cabec(titulo,cabec1,cabec2,nomeprog,ctamanho,nTipo)
		
			SA2->(dbSetOrder(1))
			SA2->(dbSeek(xFilial("SA2")+SA5->A5_FORNECE+SA5->A5_LOJA))
			@Li , 00 PSAY STR0009 + AllTrim(SA5->A5_FORNECE) + " - " + AllTrim(SA5->A5_LOJA) +;	// "FORNECEDOR: "
					 " - " + SA2->A2_NOME
			Li+=2
		Endif

		@Li , 00 PSAY A5_PRODUTO

		// Situacao
		QEG->(dbSetOrder(1))
		QEG->(dbseek(xFilial("QEG") + SA5->A5_SITU))
		@Li , 31 PSAY QEG->QEG_NIVEL

		// Skip-Lote
		QEF->(dbSetOrder(1))
		QEF->(dbseek(xFilial("QEF") + SA5->A5_SKPLOT))
		@Li , 47 PSAY QEF->QEF_DESCRI

		dbSelectArea("SA5")
		@Li , 83 PSAY A5_RIAI
		@Li , 100 PSAY A5_VALRIAI

		Li++
		// Descricao Produto
		QE6->(dbSetOrder(1))
		QE6->(dbseek(xFilial("QE6") + SA5->A5_PRODUTO))
 		@Li , 00 PSAY Left(QE6->QE6_DESCPO,30)

 		@Li , 32 PSAY A5_CODPRF
		@Li , 68 PSAY Iif(!Empty(A5_FABREV),Iif(A5_FABREV=='F',STR0010,Iif(A5_FABREV=='R',STR0011,STR0012)),"")//"FABRIC. "###"REVEND. "###"PERMUTA "
		@Li , 85 PSAY A5_TEMPLIM
		Li++         
		
		lFirst  := .T.
		cUltRev	:= QA_UltRevEsp(SA5->A5_PRODUTO,dDataBase,.F.,,"QIE")
		
		QF4->(dbSetOrder(1))
		QF4->(dbSeek(xFilial("QF4")+SA5->A5_FORNECE+SA5->A5_LOJA+SA5->A5_PRODUTO+cUltRev,.T.))
		While QF4->(!Eof()) .And. xFilial("QF4") == QF4->QF4_FILIAL .And.;
			(QF4->QF4_FORNEC+QF4->QF4_LOJFOR+QF4->QF4_PRODUT+QF4->QF4_REVI) ==;
			(SA5->A5_FORNECE+SA5->A5_LOJA+SA5->A5_PRODUTO+cUltRev)
            
            //Descricao do plano de Amostragem	
			cPlano := QA_Plano(QF4->QF4_TIPAMO,.T.)

			If lFirst                     
				Li++
				@Li , 00 PSAY STR0013	//"ENSAIO"
				@Li , 11 PSAY STR0014	//"DESCR.PL. AMOSTRAGEM"
				@Li , 36 PSAY STR0015	//"PLANO AMOSTRAGEM"
				@Li , 56 PSAY STR0016	//"NQA"
				@Li , 65 PSAY STR0017	//"NIVEL"
			  	Li++
				@Li , 00 PSAY Repl("-",Len(STR0013))	
				@Li , 11 PSAY Repl("-",Len(STR0014))	
				@Li , 36 PSAY Repl("-",Len(STR0015))	
				@Li , 56 PSAY Repl("-",Len(STR0016))	
				@Li , 65 PSAY Repl("-",Len(STR0017))	
				Li++
				lFirst := .F.
			EndIf
			
			@Li, 00 PSAY QF4->QF4_ENSAIO
			@Li, 11 PSAY cPlano
			@Li, 36 PSAY QF4->QF4_PLAMO
			@Li, 56 PSAY QF4->QF4_NQA
			@Li, 65 PSAY QF4->QF4_NIVEL
			Li++
			QF4->(dbSkip())
		EndDo

		Li+=2
		nCount++
		dbSkip()
	EndDo

	If nCount > 0
		@Li , 00 PSAY Replicate("-",Limite)
		Li++
	Endif

EndDo

If Li != 80
	roda(CbCont,cbtxt)
EnDif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SA5")
Set Filter To
dbSetOrder(1)

Set device to Screen

If aReturn[5] == 1
	Set Printer To 
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A010RVFor  ³ Autor ³ Vera Lucia S. Simoes  ³ Data ³ 22/01/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o Fornecedor e' valido                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIER010 - Chamada no X1_VALID na pergunte QER010.            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A010RVFor(cPar)
Local lRet := .t.

If !Empty(cPar) .And. cPar <> Repl("Z",Len(cPar))
	SA2->(dbSetOrder(1))
   If ! SA2->(DbSeek(xFilial("SA2") + cPar))
      Help(" ",1,"A010FORINV")
      lRet := .f.
   EndIf
EndIf
Return(lRet)
