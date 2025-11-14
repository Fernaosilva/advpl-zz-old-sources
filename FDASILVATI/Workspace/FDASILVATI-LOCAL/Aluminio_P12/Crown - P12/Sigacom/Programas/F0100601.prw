#Include 'Protheus.ch'
#Define NLINENT 60

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : F0100601
// Param         : 
// Return        : NIL
// Ponto Entrada : 
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 31/10/15 | Clovis Nunes      | Função principal para montagem de parambox  | 365934
//          | TOTVS             |  e chamdas de funções auxiliares.           | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
User Function F0100601()

	Local cNotaDe	:= CRIAVAR('D1_DOC',.F.) 
	Local cNotaAte 	:= CRIAVAR('D1_DOC',.F.)
	Local cSerieDe	:= CRIAVAR('D1_SERIE',.F.)
	Local cSerieAt	:= CRIAVAR('D1_SERIE',.F.)
	Local cDtEmDe	:= CRIAVAR('D1_EMISSAO',.F.)
	Local cDtEmAt	:= CRIAVAR('D1_EMISSAO',.F.)
	Local cFornDe	:= CRIAVAR('D1_FORNECE',.F.)
	Local cFornAt	:= CRIAVAR('D1_FORNECE',.F.)
	Local cLojaDe	:= CRIAVAR('D1_LOJA',.F.)
	Local cLojaAte	:= CRIAVAR('D1_LOJA',.F.)
	Local aPergs	:= {}  
	Local aRet		:= {}
	Local aCombo 	:= {"1=Sim","2=Nao"}

	Local cQuery 	:= ''
	Local cAlias	:= GetNextAlias()

	aAdd( aPergs ,{1,"Nota De:"						,cNotaDe	,"@!",'.T.'				,''		,'.T.',20,.F.}) // aRet[1]
	aAdd( aPergs ,{1,"Nota Ate:"					,cNotaAte	,"@!",'.T.'				,''		,'.T.',20,.F.})	// aRet[2]
	aAdd( aPergs ,{1,"Serie De:"					,cSerieDe	,"@!",'.T.'				,''		,'.T.',20,.F.})	// aRet[3]
	aAdd( aPergs ,{1,"Serie Ate:"					,cSerieAt	,"@!",'.T.'				,''		,'.T.',20,.F.})	// aRet[4]
	aAdd( aPergs ,{1,"Emissao De:"					,cDtEmDe	,"@!",'.T.'				,''		,'.T.',50,.F.})	// aRet[5]
	aAdd( aPergs ,{1,"Emissão Ate:"					,cDtEmAt	,"@!",'.T.'				,''		,'.T.',50,.F.})	// aRet[6]
	aAdd( aPergs ,{1,"Fornecedor De:"				,cFornDe	,"@!",'.T.'	,'SA2'	,'.T.',20,.F.})	// aRet[7]
	aAdd( aPergs ,{1,"Loja De:"						,cLojaDe	,"@!",'.T.'				,''		,'.T.',20,.F.})	// aRet[8]
	aAdd( aPergs ,{1,"Fornecedor Ate:"				,cFornAt	,"@!",'.T.'	,'SA2'	,'.T.',20,.F.})	// aRet[9]
	aAdd( aPergs ,{1,"Loja Ate:"					,cLojaAte	,"@!",'.T.'				,''		,'.T.',20,.F.})	// aRet[10]
	//aAdd(aPergs	 ,{2,"Quebra Pg por Fornecedor?"	,1			,aCombo,50,"",.F.})								// aRet[11]

	If !ParamBox(aPergs ,"Selecione os Parametros ",aRet,,,,,,,,.T.,.F.)
		Return Nil
	EndIf

	cQuery := " SELECT 	F1_FILIAL,F1_DOC,F1_SERIE,F1_FORNECE,F1_LOJA,F1_TIPO,F1_EMISSAO,F1_CHVNFE, "
	cQuery += "			F1_FRETE,F1_DESCONT,F1_VALIPI,F1_II,F1_VALPIS,F1_VALCOFI,F1_VALBRUT,F1_SEGURO, "
	cQuery += "			F1_BASEICM,F1_VALICM,F1_ICMSRET,F1_PREFIXO,F1_DESPESA,F1_BRICMS "
	cQuery += " FROM " + RetSqlName('SF1') + ' SF1' "
	cQuery += " WHERE  	F1_FILIAL = '"+xFilial('SF1')+ "' AND "
	cQuery += " 		F1_DOC 		BETWEEN		'"+aRet[1]+"' 		AND '"+aRet[2]+"' 			AND "
	cQuery += " 		F1_SERIE 	BETWEEN 	'"+aRet[3]+"' 		AND '"+aRet[4]+"' 			AND "
	cQuery += " 		F1_EMISSAO 	BETWEEN 	'"+DtoS(aRet[5])+"' AND '"+DtoS(aRet[6])+"' 	AND "
	cQuery += " 		F1_FORNECE 	BETWEEN 	'"+aRet[7]+"' 		AND '"+aRet[9]+"' 			AND "
	cQuery += " 		F1_LOJA 	BETWEEN 	'"+aRet[8]+"' 		AND '"+aRet[10]+"' 			AND "
	cQuery += " 		SF1.D_E_L_E_T_ = '' "
	cQuery += " 		ORDER BY F1_FILIAL, F1_FORNECE,F1_LOJA, F1_DOC "
	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T., 'TOPCONN', TcGenQry(,, cQuery), cAlias, .F., .T. )

	If (cAlias)->(!Eof())
		ProcRelat(cAlias)
	Else
		MsgInfo('Não existe dados a serem impressos.')
	EndIf

	(cAlias)->(DbCloseArea())

Return Nil



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : ProcRelat
// Param         : cAlias, Caracter, Alias com dados da SF1.
// Return        : Nil
// Ponto Entrada : 
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 31/10/15 | Clovis Nunes      | Função principal para processamento do      | 365934
//          | TOTVS             | relatório.                                  | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function ProcRelat(cAlias)

	Local cChvcAli	:= ''
	Local cXml		:= ''
	Local lImpTit	:= .T.
	Local lMudaFor  := .F. 
	Local cChvForn	:= ''
	Local lPrimPg	:= .T.
	Local cSerie	:= ""

	Private oFont1 	:= Nil
	Private oFont2	:= Nil
	Private	oFont3 	:= Nil
	Private oFont4  := Nil
	Private oPrint 	:= Nil
	Private nLin 	:= 20


	oFont1 := TFont():New('Courier new',,12,.T.)
	oFont2 := TFont():New('Courier new',,14,.T.,.T.)
	oFont3 := TFont():New('Courier new',,12,.T.,.T.)
	oFont4 := TFont():New('Courier new',,12,.T.,.T.)

	DbSelectArea(cAlias)

	While (cAlias)->(!Eof())
		cSerie 	:= (cAlias)->F1_SERIE
		cSerie	:= AllTrim(Str(Val(cSerie)))
		cSerie	:= PadR(cSerie, TamSX3("DS_SERIE")[1] )
		SDS->(DbSetOrder(1))
		If !SDS->(DbSeek((cAlias)->(F1_FILIAL+F1_DOC+ cSerie +F1_FORNECE+F1_LOJA)))
			(cAlias)->(DbSkip())
			Loop
		EndIf
		
		If Empty(SDS->DS_XANDAM)
			(cAlias)->(DbSkip())
			Loop
		EndIf
		
		cXml := SDS->DS_ARQUIVO
		
		If lImpTit
			oPrint := TMSPrinter():New("Relatório de ocorrências")  
			
			oPrint:SetPortrait()  
			oPrint:Setup()     
			oPrint:StartPage()                  
			
			oPrint:Say( nLin,30,"Relatório de ocorrências",oFont2,1400,CLR_BLACK )
			
			lImpTit := .F.
		EndIf
		
		If !cChvcAli == (cAlias)->(F1_FILIAL+F1_FORNECE+F1_LOJA+F1_DOC+F1_SERIE)
			cChvcAli := (cAlias)->(F1_FILIAL+F1_FORNECE+F1_LOJA+F1_DOC+F1_SERIE)

			lMudaFor := (cAlias)->(F1_FILIAL+F1_FORNECE+F1_LOJA) <> cChvForn
			
			If !lPrimPg
				oPrint:EndPage()
				nLin := 20
			Else
				nLin += NLINENT  
				lPrimPg := .F.
			EndIf
			
			
			CriaCabFor(cAlias,cXml,lMudaFor)
			CriaCabNf(cAlias)
		EndIf
		
		ImpriItens(cAlias)
		
		nLin += NLINENT
		ImpriDup(cAlias)

		(cAlias)->(DbSkip())

		cChvForn := (cAlias)->(F1_FILIAL+F1_FORNECE+F1_LOJA)

	EndDo


	oPrint:EndPage()       
	oPrint:Preview()
	oPrint:End()

Return Nil



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : CriaCabFor
// Param         : cAlias, Caracter, Alias com dados da SF1.
//               : cXml, Caracter, Nome do arquivo XML
//               : lMudaFor, Logico
// Return        : Nil
// Ponto Entrada : 
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 15/01/16 | Clovis Nunes      | Imprime cabeçalho do relatório              | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function CriaCabFor(cAlias,cXml,lMudaFor)

	Local cNomForn	:= POSICIONE( 'SA2', 1, xFilial('SA2')+(cAlias)->(F1_FORNECE+F1_LOJA), 'A2_NOME' )
	Local aAreaSD1	:= SD1->(GetArea()) 

	SD1->(DbSetOrder(1))
	SD1->(DbSeek((cAlias)->(F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)))
	If lMudaFor
		oPrint:Say( nLin,30,"Cod.Forn:",oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,270,(cAlias)->F1_FORNECE,oFont1,1400,CLR_BLACK )
		
		oPrint:Say( nLin,460,"Loja:",oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,590,(cAlias)->F1_LOJA,oFont1,1400,CLR_BLACK )
		
		oPrint:Say( nLin,700,"Fornecedor:",oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,1010,cNomForn,oFont1,1400,CLR_BLACK )
		
		nLin += NLINENT
	EndIf

	oPrint:Say( nLin,30,"Filial:",oFont1,1400,CLR_BLACK )
	oPrint:Say( nLin,230,(cAlias)->F1_FILIAL,oFont1,1400,CLR_BLACK )

	oPrint:Say( nLin,300,"Doc:",oFont1,1400,CLR_BLACK )
	oPrint:Say( nLin,420,(cAlias)->F1_DOC,oFont1,1400,CLR_BLACK )

	oPrint:Say( nLin,700,"Série:",oFont1,1400,CLR_BLACK )
	oPrint:Say( nLin,870,(cAlias)->F1_SERIE,oFont1,1400,CLR_BLACK )

	oPrint:Say( nLin,970,"Chave:",oFont1,1400,CLR_BLACK )
	oPrint:Say( nLin,1130,(cAlias)->F1_CHVNFE,oFont1,1400,CLR_BLACK )

	nLin += NLINENT

	oPrint:Say( nLin,30,"Arquivo XML:",oFont1,1400,CLR_BLACK )
	oPrint:Say( nLin,360,cXml,oFont1,1400,CLR_BLACK )

	nLin += NLINENT * 2

	RestArea(aAreaSD1)

Return Nil



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : CriaCabNf
// Param         : cAlias, Caracter, Alias com dados da SF1.
// Return        : Nil
// Ponto Entrada : 
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 18/01/16 | Clovis Nunes      | Imprime informações do cabeçalho da NF      | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function CriaCabNf(cAlias)

	Local aAreaSDS := SDS->(GetArea())
	Local cSerie 	:= (cAlias)->F1_SERIE

	cSerie	:= AllTrim(Str(Val(cSerie)))
	cSerie	:= PadR(cSerie, TamSX3("DS_SERIE")[1] )	
	SDS->(DbSetOrder(1))
	SDS->(DbSeek((cAlias)->(F1_FILIAL+F1_DOC+ cSerie +F1_FORNECE+F1_LOJA)))

	oPrint:Say( nLin,30,"Cabeçalho:",oFont3,1400,CLR_BLACK )

	nLin += NLINENT

	oPrint:Say( nLin,360,'Detalhe',oFont4,1400,CLR_BLACK )
	oPrint:Say( nLin,1570,'XML',oFont4,1400,CLR_BLACK )
	oPrint:Say( nLin,2058,'Nota Fiscal',oFont4,1400,CLR_BLACK )

	nLin += NLINENT

	oPrint:Say( nLin,360,'Valor do Frete',oFont1,1400,CLR_BLACK )
	If !SDS->DS_FRETE == (cAlias)->F1_FRETE
		oPrint:Say( nLin,1280,Transform(SDS->DS_FRETE,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_FRETE,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
	Else
		oPrint:Say( nLin,1280,Transform(SDS->DS_FRETE,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_FRETE,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
	EndIf

	nLin += NLINENT

	oPrint:Say( nLin,360,'Valor Total do Seguro',oFont1,1400,CLR_BLACK )
	If !SDS->DS_SEGURO == (cAlias)->F1_SEGURO
		oPrint:Say( nLin,1280,Transform(SDS->DS_SEGURO,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_SEGURO,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
	Else
		oPrint:Say( nLin,1280,Transform(SDS->DS_SEGURO,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_SEGURO,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
	EndIf

	nLin += NLINENT

	oPrint:Say( nLin,360,'Valor Total do Desconto',oFont1,1400,CLR_BLACK )
	If !SDS->DS_DESCONT == (cAlias)->F1_DESCONT
		oPrint:Say( nLin,1280,Transform(SDS->DS_DESCONT,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_DESCONT,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
	Else
		oPrint:Say( nLin,1280,Transform(SDS->DS_DESCONT,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_DESCONT,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
	EndIf

	nLin += NLINENT

	oPrint:Say( nLin,360,'Valor Total do II',oFont1,1400,CLR_BLACK )
	If !SDS->DS_XVII == (cAlias)->F1_II
		oPrint:Say( nLin,1280,Transform(SDS->DS_XVII,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_II,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
	Else
		oPrint:Say( nLin,1280,Transform(SDS->DS_XVII,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_II,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
	EndIf

	nLin += NLINENT

	oPrint:Say( nLin,360,'Valor Total do IPI',oFont1,1400,CLR_BLACK )
	If !SDS->DS_XVII == (cAlias)->F1_VALIPI
		oPrint:Say( nLin,1280,Transform(SDS->DS_XVALIPI,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_VALIPI,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
	Else
		oPrint:Say( nLin,1280,Transform(SDS->DS_XVALIPI,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_VALIPI,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
	EndIf

	nLin += NLINENT

	oPrint:Say( nLin,360,'Valor do PIS',oFont1,1400,CLR_BLACK )
	If !SDS->DS_XVALPIS == (cAlias)->F1_VALPIS
		oPrint:Say( nLin,1280,Transform(SDS->DS_XVALPIS,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_VALPIS,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
	Else
		oPrint:Say( nLin,1280,Transform(SDS->DS_XVALPIS,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_VALPIS,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
	EndIf

	nLin += NLINENT

	oPrint:Say( nLin,360,'Valor do COFINS',oFont1,1400,CLR_BLACK )
	If !SDS->DS_XVALCOF == (cAlias)->F1_VALCOFI
		oPrint:Say( nLin,1280,Transform(SDS->DS_XVALCOF,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_VALCOFI,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
	Else
		oPrint:Say( nLin,1280,Transform(SDS->DS_XVALCOF,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_VALCOFI,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
	EndIf

	nLin += NLINENT

	oPrint:Say( nLin,360,'Base de Cálculo do ICMS',oFont1,1400,CLR_BLACK )
	If !SDS->DS_XBSICM == (cAlias)->F1_BASEICM
		oPrint:Say( nLin,1280,Transform(SDS->DS_XBSICM,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_BASEICM,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
	Else
		oPrint:Say( nLin,1280,Transform(SDS->DS_XBSICM,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_BASEICM,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
	EndIf

	nLin += NLINENT

	oPrint:Say( nLin,360,'Valor Total do ICMS',oFont1,1400,CLR_BLACK )
	If !SDS->DS_XVALICM == (cAlias)->F1_VALICM
		oPrint:Say( nLin,1280,Transform(SDS->DS_XVALICM,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_VALICM,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
	Else
		oPrint:Say( nLin,1280,Transform(SDS->DS_XVALICM,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_VALICM,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
	EndIf

	nLin += NLINENT
	oPrint:Say( nLin,360,'Base de Cálculo do ICMS ST',oFont1,1400,CLR_BLACK )
	If !SDS->DS_XBSSOL == (cAlias)->F1_BRICMS
		oPrint:Say( nLin,1280,Transform(SDS->DS_XBSSOL,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_BRICMS,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
	Else
		oPrint:Say( nLin,1280,Transform(SDS->DS_XBSSOL,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_BRICMS,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
	EndIf

	nLin += NLINENT
	oPrint:Say( nLin,360,'Valor Total do ICMS ST',oFont1,1400,CLR_BLACK )
	If !SDS->DS_XVALSOL == (cAlias)->F1_ICMSRET
		oPrint:Say( nLin,1280,Transform(SDS->DS_XVALSOL,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_ICMSRET,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
	Else
		oPrint:Say( nLin,1280,Transform(SDS->DS_XVALSOL,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_ICMSRET,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
	EndIf

	nLin += NLINENT
	oPrint:Say( nLin,360,'Outras Despesas',oFont1,1400,CLR_BLACK )
	If !SDS->DS_DESPESA == (cAlias)->F1_DESPESA
		oPrint:Say( nLin,1280,Transform(SDS->DS_DESPESA,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_DESPESA,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
	Else
		oPrint:Say( nLin,1280,Transform(SDS->DS_DESPESA,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_DESPESA,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
	EndIf

	nLin += NLINENT
	//-->Verificar o campo da F1
	oPrint:Say( nLin,360,'Valor Total da NF',oFont1,1400,CLR_BLACK )
	If !SDS->DS_XTOTAL == (cAlias)->F1_VALBRUT
		oPrint:Say( nLin,1280,Transform(SDS->DS_XTOTAL,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_VALBRUT,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
	Else
		oPrint:Say( nLin,1280,Transform(SDS->DS_XTOTAL,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,1970,Transform((cAlias)->F1_VALBRUT,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
	EndIf


	/*
	D1_BRICMS
	F1_ICMSRET


	DS_XBSSOL //Vbcst 
	DS_XVALSOL //Vst 
	*/

	RestArea(aAreaSDS)

Return 



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : ImpriItens
// Param         : cAlias, Caracter, Alias com dados da SF1
// Return        : Nil
// Ponto Entrada : 
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 18/01/16 | Clovis Nunes      | Imprime itens da Nota Fiscal                | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function ImpriItens(cAlias)

	Local cChvSD1 	:= ''
	Local cDescr	:= ''
	Local cDescAux	:= ''
	Local nX		:= 0
	Local cNCM		:= ''
	Local aAreaSD1  := SD1->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())
	Local cSerie 	:= ""



	oPrint:Say( nLin,30,"Item(s):",oFont3,1400,CLR_BLACK )

	nLin += NLINENT

	SD1->(DbSetOrder(1))
	SD1->(DbSeek((cAlias)->(F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)))

	cChvSD1 := (cAlias)->(F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)

	While SD1->(!Eof()) .And. cChvSD1 == SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA)
		cSerie 	:= SD1->D1_SERIE
		cSerie	:= AllTrim(Str(Val(cSerie)))
		cSerie	:= PadR(cSerie, TamSX3("DS_SERIE")[1] )	
		SDT->(DbSetOrder(3))
		SDT->(DbSeek(SD1->(D1_FILIAL+D1_FORNECE+D1_LOJA+D1_DOC) + cSerie + SD1->(D1_COD)))
		
		nLin += NLINENT
		
		If nLin > 3400
			oPrint:StartPage()
			nLin := 20		 
		EndIf
		
		oPrint:Say( nLin,360,'Item:',oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,500,SD1->D1_ITEM,oFont1,1400,CLR_BLACK )
		
		oPrint:Say( nLin,660,'Produto:',oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,890,SD1->D1_COD,oFont1,1400,CLR_BLACK )
		
		nLin += NLINENT
		
		If nLin > 3160
			oPrint:EndPage()
			nLin := 20		 
		EndIf
			
		cDescr	:= POSICIONE( 'SB1',1, xFilial('SB1')+SD1->D1_COD, 'B1_DESC' )
		oPrint:Say( nLin,360,'Descrição:',oFont1,1400,CLR_BLACK )

		While !Empty(cDescr)
			//--> Colocar controle de pagina
			cDescAux := PadR(cDescr,70)
			cDescr 	 := SubStr(cDescr,70,Len(cDescr)) 
			oPrint:Say( nLin,620,cDescAux,oFont1,1400,CLR_BLACK )
			nLin += NLINENT
		EndDo
		
		If nLin > 3400
			oPrint:EndPage()
			nLin := 20		 
		EndIf
			
		oPrint:Say( nLin,360,'NCM:',oFont1,1400,CLR_BLACK )
		If !AllTrim((SD1->D1_A_NCM)) == AllTrim(SDT->DT_XNCM)
			oPrint:Say( nLin,1530,SD1->D1_A_NCM,oFont4,1400,CLR_HRED )
			oPrint:Say( nLin,2120,SDT->DT_XNCM,oFont4,1400,CLR_HRED )
		Else
			oPrint:Say( nLin,1530,SD1->D1_A_NCM,oFont1,1400,CLR_BLACK )
			oPrint:Say( nLin,2120,SDT->DT_XNCM,oFont1,1400,CLR_BLACK )
		EndIf
		
		nLin += NLINENT
		
		If nLin > 3400
			oPrint:EndPage()
			nLin := 20		 
		EndIf
			
		oPrint:Say( nLin,360,'CFOP:',oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,1530,SD1->D1_CF,oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,2120,SDT->DT_XCFOP,oFont1,1400,CLR_BLACK )
		
		nLin += NLINENT
		
		If nLin > 3400
			oPrint:EndPage()
			nLin := 20		 
		EndIf
		
		oPrint:Say( nLin,360,'Valor Unitário do Item:',oFont1,1400,CLR_BLACK )
		If !SDT->DT_VUNIT == SD1->D1_VUNIT
			oPrint:Say( nLin,1280,Transform(SDT->DT_VUNIT,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
			oPrint:Say( nLin,1970,Transform(SD1->D1_VUNIT,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		Else
			oPrint:Say( nLin,1280,Transform(SDT->DT_VUNIT,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
			oPrint:Say( nLin,1970,Transform(SD1->D1_VUNIT,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
		EndIf

		nLin += NLINENT
		
		If nLin > 3400
			oPrint:EndPage()
			nLin := 20		 
		EndIf
		
		oPrint:Say( nLin,360,'Quantidade do Item:',oFont1,1400,CLR_BLACK )
		If !SDT->DT_VUNIT == SD1->D1_VUNIT
			oPrint:Say( nLin,1280,Transform(SDT->DT_QUANT,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
			oPrint:Say( nLin,1970,Transform(SD1->D1_QUANT,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		Else
			oPrint:Say( nLin,1280,Transform(SDT->DT_QUANT,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
			oPrint:Say( nLin,1970,Transform(SD1->D1_QUANT,'@E 999,999,999.99'),oFont1,1400,CLR_BLACK )
		EndIf
		
		
		SD1->(DbSkip()) 
	EndDo

	RestArea(aAreaSDT)
	RestArea(aAreaSD1)

Return Nil



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : ImpriDup
// Param         : cAlias, Caracter, Alias com dados da SF1.
// Return        : Nil
// Ponto Entrada : 
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 21/01/16 | Clovis Nunes      | Imprime itens da Nota Fiscal                | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function ImpriDup(cAlias)

	Local aAreaSE2  := SE2->(GetArea())
	Local cChavSE2	:= ""
	Local cChavZA0	:= ""
	Local aDupZA0	:= {}
	Local nCntPZA0	:= 1
	Local nVlrZA0	:= 0
	Local dDtZA0	:= ''

	If nLin > 3400
		oPrint:EndPage()
		nLin := 20		 
	EndIf

	oPrint:Say( nLin,30,"Duplicata(s):",oFont3,1400,CLR_BLACK )
	nLin += NLINENT

	If nLin > 3400
		oPrint:EndPage()
		nLin := 20		 
	EndIf

	SE2->(DbSetOrder(6))
	If !SE2->(DbSeek(xFilial('SE2')+(cAlias)->(F1_FORNECE+F1_LOJA+F1_PREFIXO+F1_DOC)))
		RestArea(aAreaSE2)
		Return Nil
	EndIf

	oPrint:Say( nLin,360,'Numero:',oFont1,1400,CLR_BLACK )
	oPrint:Say( nLin,550,SE2->E2_NUM,oFont1,1400,CLR_BLACK )

	oPrint:Say( nLin,830,'Prefixo:',oFont1,1400,CLR_BLACK )
	oPrint:Say( nLin,1070,SE2->E2_PREFIXO,oFont1,1400,CLR_BLACK )

	ZA0->(DbSetOrder(1))
	ZA0->(DbSeek(xFilial("ZA0")+(cAlias)->(F1_CHVNFE)))

	cChavZA0 := ZA0->(ZA0_FILIAL+ZA0_XCHAVE+ZA0_XPARCE)

	While ZA0->(!Eof()) .And. cChavZA0 == ZA0->(ZA0_FILIAL+ZA0_XCHAVE+ZA0_XPARCE)
		AADD(aDupZA0,{ZA0->ZA0_XDTVEN,ZA0->ZA0_XVDUPL,ZA0->ZA0_XPARCE})
		ZA0->(DbSkip())
	EndDo

	cChavSE2 := SE2->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM)

	While SE2->(!Eof()) .And. cChavSE2 == SE2->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM)
		nLin += NLINENT
		If nLin > 3400
			oPrint:EndPage()
			nLin := 20		 
		EndIf
		oPrint:Say( nLin,360,'Parcela:',oFont1,1400,CLR_BLACK )
		oPrint:Say( nLin,580,SE2->E2_PARCELA,oFont1,1400,CLR_BLACK )
		
		nLin += NLINENT
		If nLin > 3400
			oPrint:EndPage()
			nLin := 20		 
		EndIf
		
		dDtZA0 := CtoD("  /  /    ")
		nVlrZA0:= 0
		If Len(aDupZA0) >=  nCntPZA0
			dDtZA0	:= aDupZA0[nCntPZA0,1] 
			nVlrZA0	:= aDupZA0[nCntPZA0,2]
		EndIf 
		
		oPrint:Say( nLin,830,'Valor Duplicata:',oFont1,1400,CLR_BLACK )
		If !nVlrZA0 == SE2->E2_VALOR
			oPrint:Say( nLin,1280,Transform(SE2->E2_VALOR,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
			oPrint:Say( nLin,1970,Transform(nVlrZA0,'@E 999,999,999.99'),oFont4,1400,CLR_HRED )
		Else
			oPrint:Say( nLin,1280,Transform(SE2->E2_VALOR,'@E 999,999,999.99'),oFont4,1400,CLR_BLACK )
			oPrint:Say( nLin,1970,Transform(nVlrZA0,'@E 999,999,999.99'),oFont4,1400,CLR_BLACK )
		EndIf
			
		nLin += NLINENT
		If nLin > 3400
			oPrint:EndPage()
			nLin := 20		 
		EndIf
		
		oPrint:Say( nLin,830,'Data de Vencimento:',oFont1,1400,CLR_BLACK )
		If !dDtZA0 == SE2->E2_VENCTO
			oPrint:Say( nLin,1530,DtoC(SE2->E2_VENCTO),oFont4,1400,CLR_HRED )
			oPrint:Say( nLin,2070,DtoC(dDtZA0),oFont4,1400,CLR_HRED )
		Else
			oPrint:Say( nLin,1530,DtoC(SE2->E2_VENCTO),oFont4,1400,CLR_BLACK )
			oPrint:Say( nLin,2070,DtoC(dDtZA0),oFont4,1400,CLR_BLACK )
		EndIf
			
		nCntPZA0++
		
		SE2->(DbSkip())
	EndDo

	RestArea(aAreaSE2)

Return Nil

/*
cQuery += "			D1_ITEM,D1_COD,D1_CF,D1_VUNIT,D1_TOTAL,D1_QUANT,D1_BASEICM,D1_VALICM, "
cQuery += "			E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_VENCTO,E1_VALOR, "
cQuery += "			DS_XBSICM,DS_XVALICM,DS_XBSSOL,DS_XVALSOL,DS_XTOTAL,DS_XVII,DS_XVALIPI,DS_XVALPIS,DS_XVALCOF,DS_XTOTNFE						 
					DT_XNCM,DT_XCFOP
*/

//vFrete
//vOutro

