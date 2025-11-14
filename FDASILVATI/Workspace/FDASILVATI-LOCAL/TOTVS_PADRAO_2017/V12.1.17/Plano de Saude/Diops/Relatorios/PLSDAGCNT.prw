#Include 'Protheus.ch'
//#Include 'PLSDAGCNT.ch'
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define _LF Chr(13)+Chr(10) // Quebra de linha.
#Define _BL 25
#Define __NTAM1  10
#Define __NTAM2  10
#Define __NTAM3  20
#Define __NTAM4  25
#Define __NTAM5  38
#Define __NTAM6  15
#Define __NTAM7  5
#Define __NTAM8  9
#Define __NTAM9  7
#Define __NTAM10 30
#Define __NTAM11 8
#Define Moeda "@E 999,999,999.99"

STATIC oFnt10C 		:= TFont():New("Arial",12,12,,.f., , , , .t., .f.)
STATIC oFnt10N 		:= TFont():New("Arial",12,12,,.T., , , , .t., .f.)
STATIC oFnt11N 		:= TFont():New("Arial",12,12,,.T., , , , .t., .f.)
STATIC oFnt12N 		:= TFont():New("Arial",14,14,,.T., , , , .t., .f.)
STATIC oFnt09C 		:= TFont():New("Arial",9,9,,.f., , , , .t., .f.)
STATIC oFnt14N		:= TFont():New("Arial",18,18,,.t., , , , .t., .f.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSDAGCNT³ Autor ³Roger C 			    ³ Data ³01/10/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geração de Dados - DIOPS Agrupamento de Contratos          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TOTVS - SIGAPLS			                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSDAGCNT()
//Local nOpca			:= 0
Local cCadastro		:= "DIOPS - Agrupamento de Contratos"
Local aResult		:= {}

Private cPerg		:= "PLSDAGCNT"
PRIVATE cTitulo 		:= "DIOPS - Agrupamento de Contratos"
PRIVATE oReport     	:= nil
PRIVATE cFileName		:= "DIOPS_Agrupamento_de_Contratos_"+CriaTrab(NIL,.F.)

DEFAULT lWeb			:= .f.
DEFAULT aParWeb		:= {}
DEFAULT cDirPath		:= lower(getMV("MV_RELT"))
DEFAULT cBenefLog	  	:= ""


If  Pergunte(cPerg,.T.)//nOpca == 1
	If Empty(MV_PAR01)
		MsgInfo("Parâmetro não informado, por favor informar.","DIOPS - Agrupamento de Contratos" ) //"Parâmetro não informado, por favor informar."#"DIOPS - Distribuição dos Saldos de Contas a Pagar"
	else
		Processa( {|| aResult := PLSDAGRP(LastDay(MV_PAR01),.T.)}, "DIOPS - Agrupamento de Contratos") //

		// Se não há dados a apresentar
		If aResult[1]
			MsgAlert('Não há dados a apresentar')
			Return
		EndIf 
		
		oReport := FWMSPrinter():New(cFileName,IMP_PDF,.f.,nil,.t.,nil,@oReport,nil,nil,.f.,.f.,.t.)
		
		oReport:lInJob  	:= lWeb
		oReport:lServer 	:= lWeb
		oReport:cPathPDF	:= cDirPath
		
		oReport:setDevice(IMP_PDF)
		oReport:setResolution(72)
		oReport:SetLandscape()
		oReport:SetPaperSize(9)
		oReport:setMargin(10,10,10,10)
		
		IF !lWeb
			oReport:Setup()  //Tela de configurações
		ENDIF
		
		lRet := PLSRDAGRP(aResult[2]) //Recebe Resultado da Query e Monta Relatório 
		
		if lRet
			aRet := {cFileName+".pdf",""}
		else
			aRet := {"",""}
		endif
		
		IF (lRet)
			oReport:EndPage()
			oReport:Print()
		ENDIF	
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³Checa se o arquivo PDF esta ponto para visualizacao na web 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		if lWeb
			PLSCHKRP(cDirPath, cFileName+".pdf")
		endIf
	endif
endif

Return

//------------------------------------------------------------------
/*/{Protheus.doc} DAGCNTPROC

@description Processa o DIOPS 
@author Roger C
@since 13/10/2017
@version P12
@return Grava arquivo .CSV com as informações

/*/
//------------------------------------------------------------------

Function PLSRDAGRP(aValores)

LOCAL lRet			:= .T.
Local nI			:= 0
Local nVez			:= 0
Local nSom			:= 0
Local cValor 		:= ""
Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro

oReport:StartPage()

//Logotipo ANS
cBMP	:= "lgrl01.bmp"
If File("lgdiopsidr" + FWGrpCompany() + FWCodFil() + ".bmp")
	cBMP :=  "lgdiopsidr" + FWGrpCompany() + FWCodFil() + ".bmp" 
ElseIf File("lgdiopsidr" + FWGrpCompany() + ".bmp")
	cBMP :=  "lgdiopsidr" + FWGrpCompany() + ".bmp" 
EndIf

oReport:box(30, 20, 290, 805 )  //Box principal
oReport:box(30, 20, 100, 805)	//Box Titulo
cStr := "Receita e Despesas dos Contratos Agregados ao Agrupamento (RN Nº 309 de 2012)"
oReport:Say(075, 155, cStr, oFnt14N) 

// Deve ser posterior ao desenho do quadro em que está, senão apaga o bitmap na impressão
oReport:SayBitmap(40, 25, cBMP, , 50,150)

//oReport:box(100, 135, 175 , 580) 
oReport:Say(140, 023, "Cobertura Assistencial com", oFnt12N) 
oReport:Say(155, 023, "Preço Pré depois da Lei", oFnt12N) 

oReport:box(100, 220, 200 , 580)
oReport:Say(120, 225, "Planos Coletivos Adesão", oFnt12N) 

oReport:box(130, 220, 200, 350) 
oReport:Say(155, 225, "Contraprestação", oFnt10c)
oReport:Say(165, 225, "Emitida", oFnt10c) 

oReport:box(130, 350, 200, 480)
oReport:Say(155, 355, "Eventos/Sinistros", oFnt10c) 
oReport:Say(165, 355, "Conhecidos", oFnt10c) 

oReport:box(100, 480, 200 , 805)   
oReport:Say(120, 485, "Planos Coletivos por Empresariais", oFnt12N)

oReport:box(130, 480, 200, 610) 
oReport:Say(155, 485, "Contraprestação", oFnt10c)
oReport:Say(165, 485, "Emitida", oFnt10c) 

oReport:box(130, 610, 200, 805) 
oReport:Say(155, 615, "Eventos/Sinistros", oFnt10c) 
oReport:Say(165, 615, "Conhecidos", oFnt10c) 

oReport:box(200, 20, 215, 805)
oReport:Fillrect( {201, 21, 214, 804 }, oBrush1)		
	
oReport:box(215, 20, 240, 805)
oReport:Say(228, 23, "Contratos Agredados ao Pool de Risco", oFnt10N)

oReport:box(240, 20, 265, 805)
oReport:Say(253, 23, "Demais Contratos", oFnt10N) 

oReport:box(265, 20, 290, 805)
oReport:Fillrect( {266, 21, 289, 804 }, oBrush1)		
oReport:Say(278, 23, "TOTAL", oFnt10N) 

//Line das colunas
nSom := 0
For nI := 1 to 4
	oReport:Line(200, 220 + nSom, 290, 220 + nSom)
	nSom += 130
Next

//****************************
//Impressão dos Valores
//****************************
nSom := 0
For nVez := 1 to 3
	For nI := 1 to 4
		cValor := aValores[nVez][nI]
		oReport:Say(203+(25*nVez), 225 + nSom, cValtoChar(cValor)/*"1234567890123"*/, oFnt11N) 
		nSom += 130
	Next
	nSom := 0
Next

return lRet



Function PLSDAGRP(dDatAte,lExibeTela)
Local cCadastro		:= "DIOPS - Agrupamento de Contratos" //"DIOPS - Distribuição dos Saldos de Contas a Pagar"

Local nCount	:= 0
Local dDatDe	:= CtoD('')
Local cQuery	:= '' 
Local nRecTr1	:= 0
Local nPos		:= 0
Local nVar		:= 0
Local nCta		:= 0
Local cConta	:= ''
Local lResult	:= .F.

Local aRetAgrp	:= 	{;
					{ 0,0,0,0 },;			// Contratos Agregados ao Pool de Risco
					{ 0,0,0,0 },;			// Demais Contratos 
					{ 0,0,0,0 }; 			// Total
					} 

Local aContas	:= {}
Local aProd		:= {}

// Array default das contas do DIOPS
Local aDefDiops	:= {'31111104',;
					'41111104',;
					'31111106',;
					'41111106' }

Local lMsSql	:= "MSSQL" $ Upper(TcGetDb()) 

Default dDatAte		:= LastDay(dDataBase)
Default lExibeTela	:= .T.

dDatDe	:= FirstDay(dDatAte-87)
					
// Loop de colunas para preenchimento do array principal de valores do DIOPS
For nVar := 1 to 4
	cStr	:= GetNewPar('MV_PLAGC'+AllTrim(StrZero(nVar,2)), aDefDiops[nVar] )
	For nPos := 1 to Len(cStr)
		If Subs(cStr,nPos,1) == ','
			aAdd(aContas, { cConta, nVar } )
			cConta := '' 
		Else
			cConta := cConta + Subs(cStr,nPos,1)
		EndIf   		
	Next nPos
	If !Empty(cConta)
		aAdd(aContas, { cConta, nVar } )
		cConta := '' 
	EndIf
Next nVar


// Query principal na Composição dos Itens da Guia
cQuery	+= "SELECT BD7.R_E_C_N_O_ AS RecEve, SE2.R_E_C_N_O_ AS RecTit, BD7_VLRPAG AS VALOR, BII_TIPPLA, BT5_AGR309, 'P' AS TIPO " 

cQuery += " FROM " + PLSSQLNAME("SE2") + " SE2 " + Iif( lMsSql, ' (NOLOCK) ', '' ) 

// Composição dos Itens da Guia		
cQuery += " INNER JOIN " + PLSSQLNAME("BD7") + " BD7 " + Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery += "    ON BD7_FILIAL = '" + xFilial("BD7") + "' "
cQuery += "   AND BD7_CHKSE2 = E2_FILIAL + '|' + E2_PREFIXO + '|' + E2_NUM + '|' + E2_PARCELA + '|' + E2_TIPO + '|' + E2_FORNECE + '|' + E2_LOJA "
cQuery += "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
cQuery += "   AND BD7_DTDIGI  <= '" + DtoS(dDatAte) + "' "
cQuery += "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
cQuery += "   AND BD7.D_E_L_E_T_ = ' ' "

// Contrato
cQuery += "INNER JOIN "+RetSqlName("BT5")+" BT5 "+ Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery += "ON BT5_FILIAL='"+xFilial('BT5')+"' "
cQuery += "  AND BT5_CODINT=BD7.BD7_OPEUSR "
cQuery += "  AND BT5_CODIGO=BD7.BD7_CODEMP "
cQuery += "  AND BT5_NUMCON=BD7.BD7_CONEMP "
cQuery += "  AND BT5_VERSAO=BD7.BD7_VERCON "
cQuery += "  AND BT5_INFANS = '1' "
cQuery += "  AND BT5.D_E_L_E_T_ = '' "

// Tipo de Contrato
cQuery += "INNER JOIN "+RetSqlName("BII")+" BII "+ Iif( lMsSql, '  (NOLOCK) ', '' )
cQuery += "ON BII_FILIAL='"+xFilial('BII')+"' "
cQuery += "  AND BII_CODIGO=BT5.BT5_TIPCON "
cQuery += "  AND BII_TIPPLA IN ('2,3') "			// Deve considerar contratos tipo 2 (Col.Empresarial) e 3 (Col.Adesão)
cQuery += "  AND BII.D_E_L_E_T_ = '' "

cQuery += " WHERE E2_FILIAL  = '" + xFilial("SE2") + "' "	

cQuery += "   AND E2_TIPO NOT IN " + formatIn(MVABATIM+"|"+MVIRABT+"|"+MVINABT,"|") //AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV-//IR-//IN- 
cQuery += "   AND SE2.E2_EMISSAO BETWEEN '" + dtoS(dDatDe) + "' AND '" + dtoS(dDatAte) + "'"
cQuery += "   AND SE2.D_E_L_E_T_ = ' ' "

cQuery += "   AND BD7_FILIAL = '" + xFilial("BD7") + "' "
cQuery += "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
cQuery += "   AND BD7_BLOPAG <> '1' "	// Pagamento liberado 
cQuery += "   AND BD7_DTDIGI  > ' ' "
cQuery += "   AND BD7_DTDIGI  <= '" + DtoS(dDatAte) + "' "
cQuery += "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
cQuery += "   AND BD7.D_E_L_E_T_ = ' ' "

cQuery += "   UNION ALL " 

// Query principal na Composição dos Itens da Guia
cQuery	+= "SELECT BM1.R_E_C_N_O_ AS RecEve, SE1.R_E_C_N_O_ AS RecTit, BM1_VALOR AS VALOR, BII_TIPPLA, BT5_AGR309, 'R' AS TIPO " 

cQuery += " FROM " + PLSSQLNAME("SE1") + " SE1 " + Iif( lMsSql, ' (NOLOCK) ', '' ) 

// Composição da Cobrança 
cQuery += " INNER JOIN " + PLSSQLNAME("BM1") + " BM1 "
cQuery += "    ON BM1_FILIAL =  '" + xFilial("BM1") + "' "
cQuery += "   AND BM1_PLNUCO = E1_PLNUCOB "
cQuery += "   AND BM1_PREFIX = E1_PREFIXO "
cQuery += "   AND BM1_NUMTIT = E1_NUM "
cQuery += "   AND BM1_PARCEL = E1_PARCELA " 
cQuery += "   AND BM1_TIPTIT = E1_TIPO " 
cQuery += "   AND BM1.D_E_L_E_T_ = ' ' "

// Contrato
cQuery += "INNER JOIN "+RetSqlName("BT5")+" BT5 "+ Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery += "ON BT5_FILIAL='"+xFilial('BT5')+"' "
cQuery += "  AND BT5_CODINT=BM1.BM1_CODINT "
cQuery += "  AND BT5_CODIGO=BM1.BM1_CODEMP "
cQuery += "  AND BT5_NUMCON=BM1.BM1_CONEMP "
cQuery += "  AND BT5_VERSAO=BM1.BM1_VERCON "
cQuery += "  AND BT5_INFANS = '1' "
cQuery += "  AND BT5.D_E_L_E_T_='' "

// Tipo de Contrato
cQuery += "INNER JOIN "+RetSqlName("BII")+" BII "+ Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery += "ON BII_FILIAL='"+xFilial('BII')+"' "
cQuery += "  AND BII_CODIGO=BT5.BT5_TIPCON "
cQuery += "  AND BII_TIPPLA IN ('2,3') "			// Deve considerar contratos tipo 2 (Col.Empresarial) e 3 (Col.Adesão)
cQuery += "  AND BII.D_E_L_E_T_ = '' "

cQuery += " WHERE E1_FILIAL  = '" + xFilial("SE1") + "' "	
//AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV- //IR- //IN- //NCC //NDF //RA //PA
cQuery += "   AND E1_TIPO NOT IN " + formatIn(MVABATIM+"|"+MVIRABT+"|"+MVINABT+"|"+MV_CRNEG+"|"+MV_CPNEG+"|"+MVPAGANT+"|"+MVRECANT ,"|") 
cQuery += "   AND E1_TIPO NOT IN ('RA ','PA ',' NCC ',' NDF') "  
cQuery += "   AND SUBSTRING(E1_ORIGEM,1,3) = 'PLS' " 
cQuery += "   AND SE1.E1_EMISSAO BETWEEN '" + dtoS(dDatDe) + "' AND '" + dtoS(dDatAte) + "'"
cQuery += "   AND SE1.D_E_L_E_T_ = ' ' "

cQuery	+= " ORDER BY TIPO, BII_TIPPLA, BT5_AGR309, RecTit, RecEve "

nHandle := FCREATE('QRYDAGR.SQL',0)
FWRITE(nHandle, cQuery)
FCLOSE(nHandle)

MPSysOpenQuery( changeQuery(cQuery), 'TRBAGR' )
TcSetField('TRBAGR' ,"VALOR", "N", 16, 02)

TRBAGR->(dbGotop())
TRBAGR->(dbEval({|| nRecTr1++ }))
TRBAGR->(dbGotop())

If lExibeTela
	ProcRegua(nRecTr1)
EndIf

// Indice para busca: 
BA1->(dbSetOrder(2)) //BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
BA3->(dbSetOrder(1)) //BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB
BI3->(dbSetOrder(5)) //BI3_FILIAL+BI3_CODINT+BI3_CODIGO
CV3->(dbSetOrder(3))	//filial + tabela + reg origem

While TRBAGR->(!Eof())

	nCount += 1
	
	If lExibeTela	
		IncProc("Foram encontrados " + alltrim(str(nRecTr1)) + " registros. Processando registro " + alltrim(str(nCount) ))
	EndIf
	
	// Classifica e armazena os valores, se achou contabilização
	If CV3->(msSeek(xFilial('CV3')+IIf(TRBAGR->TIPO=='P','BD7','BM1')+AllTrim(Str(TRBAGR->RecEve)) ) )

		lCT2Ativo 	:= .F.
		cLastEve 	:= allTrim( str( TRBAGR->RecEve ) )
		CV3->(msSeek(xFilial('CV3')+IIf(TRBAGR->TIPO=='P','BD7','BM1')+AllTrim(Str(TRBAGR->RecEve)) ) )
		While !lCT2Ativo .and. !CV3->(eof()) .and. allTrim(CV3->CV3_RECORI) == cLastEve
			CT2->( msGoTo( val( CV3->CV3_RECDES ) ) )
			if CT2->(deleted())
				CV3->(dbSkip())
				loop
			else
				lCT2Ativo 	:= .t.
				Exit
			endIf
		endDo

		If !lCT2Ativo
			TRBAGR->(dbSkip())
			Loop
		EndIf
		
		nValor := CV3->VALOR01
		// Se não houver valor, vai para o próximo registro.
		If nValor <= 0 
			TRBAGR->(dbSkip())
			Loop
		EndIf		

		// Posiciona no registro para obtenção de dados
		If TRBAGR->TIPO == 'P'
			BD7->(msGoTo(TRBAGR->RecEve))
			cProd := BD7->BD7_OPEUSR + BD7->BD7_CODPLA
		Else
		 	BM1->(msGoTo(TRBAGR->RecEve))
		 	BA1->(msSeek(xFilial('BA1')+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG+BM1_DIGITO) ) )
		 	If !Empty(BA1->BA1_CODPLA)
				cProd := BA1->BA1_CODINT + BA1->BA1_CODPLA
			Else
			 	BA3->(msSeek(xFilial('BA3')+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_CONEMP+BM1_VERCON+BM1_SUBCON+BM1_VERSUB) ) )
				cProd := BA3->BA3_CODINT + BA3->BA3_CODPLA		 					
			EndIf
		EndIf			

		lResult := .F.
		If ( nPos := aScan(aProd, {|x| x[1] == cProd } ) ) == 0
			// Posiciona BI3-Produto Saude                                     
			If BI3->(BI3_FILIAL+BI3_CODINT+BI3_CODIGO) <> xFilial("BI3") + cProd
			    BI3->( msSeek( xFilial("BI3") + cProd ) )
			EndIf
			lResult := BI3->BI3_INFANS == '1' .and. BI3->BI3_MODPAG == '1' .and.  BI3->BI3_APOSRG == '1'	
			aAdd(aProd, { cProd, lResult } )
		Else
			lResult := aProd[nPos , 2]
		EndIf

		// Se retornar falso, é porque deve desconsiderar o registro		
		If !lResult
			TRBAGR->(dbSkip())
			Loop
		EndIf	

		// Se Debito
		If CV3->CV3_DC == '1'
			cConta	:= CV3->CV3_DEBITO
			nVez	:= 1
		// Se Credito
		ElseIf CV3->CV3_DC == '2'
			cConta	:= CV3->CV3_CREDIT
			nVez	:= 1
		// Se Partida Dobrada
		ElseIf CV3->CV3_DC == '3'
			cConta	:= CV3->CV3_DEBITO		
			cConta2	:= CV3->CV3_CREDIT
			nVez	:= 2
		Else
			TRBAGR->(dbSkip())
			Loop
		EndIf

		For nVar := 1 to nVez
		
			cConta	:= AllTrim(IIf(nVar==1,cConta,cConta2))		
			For nCta := Len(cConta) to 1 Step -1
				nPos := aScan(aContas, {|x| x[1] == Subs(cConta,1,nCta)} )
				// Se achou, sai do loop
				If nPos > 0 
					Exit
				EndIf
			Next nCta
			
			// Se nao achou, pula registro
			If nPos == 0
				Loop
			EndIf
	
			// Contratos Agregados ao Pool de Risco
			If TRBAGR->BT5_AGR309 == '1'
				aRetAgrp[ 1, aContas[nPos,2] ] += nValor
			// Demais Contratos
			Else	
				aRetAgrp[ 2, aContas[nPos,2] ] += nValor
			EndIf

			// Adiciona na totalização
			aRetAgrp[ 3,aContas[nPos,2] ] += nValor
		
		Next nVar
		
	EndIf

	TRBAGR->(DbSkip())

EndDo

Return( { nCount>=1 , aRetAgrp } )


