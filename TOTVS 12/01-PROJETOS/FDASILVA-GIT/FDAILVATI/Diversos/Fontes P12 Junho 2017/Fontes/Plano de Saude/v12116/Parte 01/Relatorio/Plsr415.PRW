#Include "Plsr415.ch"
#Include "PROTHEUS.ch"
#Include "PLSMGER.ch"
#Include "TopConn.ch"  
//
#Define SEPARADOR Space(01)
//
#Define PIC_TAXA   "@E 999.99 "
#Define PIC_QTD    "@E 999,999 "
#Define PIC_VALOR7 "@E 999,999.99 " 
#Define PIC_VALOR8 "@E 9,999,999.99 "
//
#Define COL_ABR  01
#Define COL_SEG  02
#Define COL_EMP  03
#Define COL_QTD1 04
#Define COL_QTD2 05
#Define COL_QTD3 06
#Define COL_QTDM 07
#Define COL_USUA 08
//
#Define TOT_COL1 01
#Define TOT_COL2 02
#Define TOT_COL3 03
#Define TOT_COLM 04
#Define TOT_DESC 05
#Define TOT_VLR  06
#Define TOT_VLTO 07
//
#Define ITE_ATE60 01//Ate 60 ano
#Define ITE_MAI60 02//Menos de 60 anos

Static aTrim := { ;		//	Trimestres a serem considerados conforme RN89
	'12,01,02', ;
	'03,04,05', ;
	'06,07,08', ;
	'09,10,11'}

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSR415 ³ Autor ³ Angelo Sperandio       ³ Data ³ 30/01/04 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Emite relatorio para calculo da taxa de saude              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR415()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PLSR415()

Private cNomeProg   := "PLSR415"
Private nCaracter   := 15
Private cTamanho    := "G"
Private cTitulo     := STR0001 //"Resumo para Taxa de Saude"
Private cDesc1      := STR0002 //"Emite resumo para calculo da taxa de saude."
Private cDesc2      := ""
Private cDesc3      := ""
Private cCabec1     := ""
Private cCabec2     := ""
Private cCabecx     := ""
Private cAlias      := "BA1"
Private cPerg       := "PLR415"
Private wnRel       := "PLSR415"
Private Li          := 99
Private nLi         := 01
Private m_pag       := 1
Private aReturn     := {STR0003, 1,STR0004, 1, 1, 1, "",1 } //"Zebrado"###"Administracao"
Private lAbortPrint := .F.                                                                       
Private aOrdens     := ""
Private lDicion     := .F.
Private lCompres    := .F.
Private lCrystal    := .F.
Private lFiltro     := .T.
Private nTax60      := 0
Private dDatRef     := dDataBase
Private cOper       := ""
Private cEmpIni     := ""
Private cEmpFim     := ""
Private cAbrIni     := ""
Private cAbrFim     := ""
Private cSegIni     := ""
Private cSegFim     := ""
Private lEmpresa    := .F.
Private nTaxa       := 0
Private nImpUsu     := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria novo SX1...						                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lvr1SX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama SetPrint                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnRel := SetPrint(cAlias,wnRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrdens,lCompres,cTamanho,{},lFiltro,lCrystal)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi cancelada a operacao                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLastKey  == 27
	Return
Endif

BA1->(DbSetOrder(2))
BA3->(DbSetOrder(1))
BI3->(DbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acessa parametros do relatorio...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
dDatRef  := mv_par01
cOper    := mv_par02
cEmpIni  := mv_par03
cEmpFim  := mv_par04
cAbrIni  := mv_par05
cAbrFim  := mv_par06
cSegIni  := mv_par07
cSegFim  := mv_par08
lEmpresa := mv_par09 == 1
nTaxa    := mv_par10
nImpUsu  := mv_par11
cTitulo  += " ** Referência: " + DTOC(dDatRef) + " **" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta cabecalho                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCabecx := STR0005+Space(23)+STR0006
If lEmpresa
	cCabecx += Space(54)+STR0007+Space(25)
Else
	cCabecx += Space(36)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura impressora                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetDefault(aReturn,cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Emite relat¢rio                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsAguarde( {|| IMPR415() }, cTitulo ,"", .T.)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ IMPR415  ³ Autor ³ Angelo Sperandio      ³ Data ³ 30/01/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Imprime detalhe do relatorio...                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function IMPR415()
Local nQtdLin	:= 58
Local nColuna	:= 00
Local nLimite	:= 220
Local nOrdSel	:= aReturn[8] 
Local nValor	:= 0
Local nIdade	:= 0
Local i			:= 1
Local nJ		:= 0
Local nPosQtd	:= 0//Indica em qual coluna de quantidade sera somado o valor QTD1,QTD2,QTD3
Local dDataInc	:= mv_par01
Local dDataCor	:= mv_par01
Local cSQL		:= ""
Local cAliasBA1	:= "BA1QRY"
Local cCabAnt	:= ""
Local cNameBA1	:= RetSQLName("BA1")
Local aBloq		:= {}
Local dChkMes	:= dDataBase
Local nMes		:= 0
Local nAno		:= 0
Local nIntMes	:= 0
Local aTotEmp  := {}
Local aTotSeg  := {}
Local aTotAbr  := {}
Local aTotGer  := {}
Local cMV_COMP := GetMv("MV_COMP")
Local cMV_NORM := GetMv("MV_NORM")
Local cMes01	:= cMes02 := cMes03 := "" 
Local cTrimOri	:= ""
Local nFor		:= 0
Private aTaxa1 := {} //Ate 59 anos
Private aTaxa2 := {} //60 anos ou mais
Private aUsuUti:= {} //usuarios que compoem o relatorio
Private cTrim  := ""

msProcTxt(STR0014) //"Selecionando registros ..."
BeginSql Alias cAliasBA1
	Select BA1_NOMUSR, BA1_CODINT, BA1_CODEMP, BA1_MATRIC, BA1_TIPREG,BA1_DATINC
	  From %table:BA1% BA1
	 Where BA1_FILIAL  = %xFilial:BA1%
	   And BA1_OPEORI  = %Exp:cOper%
	   And BA1_CODINT  = %Exp:cOper%
	   And BA1_CODEMP >= %Exp:cEmpIni%
	   And BA1_CODEMP <= %Exp:cEmpFim%
	   And BA1_DATINC <= %Exp:DtoS(dDatRef)%
	   And BA1_INFANS <> '0'
	   And BA1_LOCSIB <> '0'
	   And BA1_LOCSIB <> '6'
	   //And BA1_MATRIC = '001910' 
	   //And BA1_MATRIC BETWEEN '000001' AND '000010' //PARA TESTE EM BASE QUE TEM MUITOS REGISTROS
	   And BA1.D_E_L_E_T_ <> '*'
	 Order BY BA1_NOMUSR, BA1_CODINT, BA1_CODEMP, BA1_MATRIC, BA1_TIPREG
EndSql

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa BA1 - Usuarios                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! BA1QRY->(eof())
	If Interrupcao(lAbortPrint)
		Exit
	Endif
	msProcTxt("Mat: " + BA1QRY->(BA1_CODINT + "." + BA1_CODEMP + "." + BA1_MATRIC +  "." + BA1_TIPREG + " - " + BA1_NOMUSR)) //"Matricula"

  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Posiciona Usuario...                                                  ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! BA1->(DbSeek(xFilial("BA1")+BA1QRY->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)))
		BA1QRY->(DbSkip())
		Loop
	Endif

  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Posiciona Familia...                                                  ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! BA3->(DbSeek(xFilial("BA3")+BA1QRY->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
		BA1QRY->(DbSkip())
		Loop
	Endif

  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Posiciona Produto...                                                  ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! BI3->(DbSeek(xFilial("BI3")+BA1->(BA1_CODINT+BA1_CODPLA+BA1_VERSAO)))
		If ! BI3->(DbSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)))
			BA1QRY->(DbSkip())
			Loop
		Endif
	Endif
   
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Verifica abrangencia...                                               ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BI3->BI3_ABRANG < cAbrIni .or. BI3->BI3_ABRANG > cAbrFim
		BA1QRY->(DbSkip())
		Loop
	Endif

  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Verifica segmentacao...                                               ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BI3->BI3_CODSEG < cSegIni .or. BI3->BI3_CODSEG > cSegFim
		BA1QRY->(DbSkip())
		Loop
	Endif

  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Verifica se usuario estava bloqueado na data de referencia            ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aBloq 	 := {.F.,.F.,.F.}
	dChkMes := Lastday(dDatRef, 0)
	
	For nFor := 1 To Len(aTrim)
		If Substr(dtos(dChkMes),5,2) $ aTrim[nFor]
			cTrimOri := aTrim[nFor]
			EXIT
		EndIf
	Next
	   
	For nIntMes := 1 To Len(aBloq)
    //Verificacao da data de bloqueio
		aBloq[nIntMes] := VerifAns(dChkMes)

	  //Verificacao da data de inclusao            
		If !	aBloq[nIntMes] .And. Left((cAliasBA1)->BA1_DATINC,6) > Left(DtoS(dChkMes),6)
			aBloq[nIntMes] := .T.
		EndIf
	  
	  //Mes	Anterior
		nMes    := Month(dChkMes)
		nAno    := Year(dChkMes)
		Tira1Mes(@nMes,@nAno)
		If !StrZero(nMes, 2) $ cTrimOri 
			nIntMes++
			If nIntMes < 4
				aBloq[nIntMes] := VerifAns(dChkMes)//.F.
				dChkMes := cToD("01/"+Str(nMes,2)+"/"+Str(nAno,4))
				dChkMes := Lastday(dChkMes,0)
			EndIf
		Else
			dChkMes := cToD("01/"+Str(nMes,2)+"/"+Str(nAno,4))
			dChkMes := Lastday(dChkMes,0)
		EndIf
	Next 
	
	//	Cabeçalho
	cMes01  := PADR(MesExtenso(VAL(  LEFT(cTrimOri, 2)   )), 6)
	cMes02  := PADR(MesExtenso(VAL(SUBSTR(cTrimOri, 4, 2))), 6)
	cMes03  := PADR(MesExtenso(VAL( RIGHT(cTrimOri, 2)   )), 6)
	cCabec1 := cCabecx + STR0008 + Space(02 + IIF(!lEmpresa, 7, 0)) + cMes01 + "  " + cMes02 + "  " + cMes03 + "   " + STR0013 + " M   " + ;
		STR0009 + Space(08) + STR0010 + Space(03) + STR0011 + Space(08) + STR0012
	
  //Se estiver bloqueado nos 3 pula o registro
	If aBloq[1] .And. aBloq[2] .And. aBloq[3]
		BA1QRY->(dbSkip())
		Loop
	EndIf
          
	If lEmpresa
		cCodEmp := BA1->BA1_CODEMP
	Else
		cCodEmp := space(4)
	Endif
   
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Acumula qtd de usuarios                                               ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCodAbr  := BI3->BI3_ABRANG
	cCodSeg  := BI3->BI3_CODSEG
	//nIdade   := DateDiffYear(dDatRef,BA1->BA1_DATNAS)

	nPos := aScan(aTaxa1,{|x| x[COL_ABR] == cCodAbr .and. x[COL_SEG] == cCodSeg .and. x[COL_EMP] == cCodEmp})
	If nPos == 0
		aadd(aTaxa1,{cCodAbr,cCodSeg,cCodEmp,0,0,0,0,{{BA1->BA1_NOMUSR,BA1->BA1_CODINT,BA1->BA1_CODEMP,BA1->BA1_MATRIC,BA1->BA1_TIPREG,BA1->BA1_DIGITO,BA1->BA1_CONEMP,BA1->BA1_SUBCON,BA1->BA1_CODEMP,Iif(Empty(BA1->BA1_CODPLA),BA3->BA3_CODPLA,BA1->BA1_CODPLA)}}})
		aadd(aTaxa2,{cCodAbr,cCodSeg,cCodEmp,0,0,0,0})
		For nIntMes := 1 To Len(aBloq)
			If ! aBloq[nIntMes]
				dChkMes := Lastday(dDatRef, 0)
				nIdade   := DateDiffYear(dChkMes,BA1->BA1_DATNAS)
				If nIdade < 60
					aTail(aTaxa1)[COL_EMP+nIntMes] := 1
				Else
					aTail(aTaxa2)[COL_EMP+nIntMes] := 1
				Endif
			EndIf
			nMes    := Month(dDatRef)
			nAno    := Year(dDatRef)
			Tira1Mes(@nMes,@nAno)
			dChkMes := cToD("01/"+Str(nMes,2)+"/"+Str(nAno,4))
			dChkMes := Lastday(dChkMes,0)
		Next
	Else
		For nIntMes := 1 To Len(aBloq)
			If ! aBloq[nIntMes]
				dChkMes := Lastday(dDatRef, 0)
				nIdade   := DateDiffYear(dChkMes,BA1->BA1_DATNAS)
				If nIdade < 60
					aTaxa1[nPos,COL_EMP+nIntMes] += 1
				Else
					aTaxa2[nPos,COL_EMP+nIntMes] += 1
				Endif
			EndIf
			nMes    := Month(dDatRef)
			nAno    := Year(dDatRef)
			Tira1Mes(@nMes,@nAno)
			dChkMes := cToD("01/"+Str(nMes,2)+"/"+Str(nAno,4))
			dChkMes := Lastday(dChkMes,0)
		Next 
		aadd(aTaxa1[nPos,COL_USUA],{BA1->BA1_NOMUSR,BA1->BA1_CODINT,BA1->BA1_CODEMP,BA1->BA1_MATRIC,BA1->BA1_TIPREG,BA1->BA1_DIGITO,BA1->BA1_CONEMP,BA1->BA1_SUBCON,BA1->BA1_CODEMP,Iif(Empty(BA1->BA1_CODPLA),BA3->BA3_CODPLA,BA1->BA1_CODPLA)})
	Endif
	aadd(aUsuUti,{BA1->BA1_NOMUSR,BA1->BA1_CODINT,BA1->BA1_CODEMP,BA1->BA1_MATRIC,BA1->BA1_TIPREG,BA1->BA1_DIGITO,BA1->BA1_CONEMP,BA1->BA1_SUBCON,BA1->BA1_CODEMP,Iif(Empty(BA1->BA1_CODPLA),BA3->BA3_CODPLA,BA1->BA1_CODPLA)})
	BA1QRY->(dbSkip())
EndDo
BA1QRY->(DbCloseArea())
If len(aTaxa1) == 0
	Msgalert(STR0016) //"Nenhum usuario encontrado"
	Return
Endif

msProcTxt(STR0017+" ...") //"Organizando informacoes"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona uma ocorrencia para tratar o total geral                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aTaxa1,{"ZZ","ZZZ"," ",0,0,0,0})
aadd(aTaxa2,{"ZZ","ZZZ"," ",0,0,0,0})

aSort(aTaxa1,,, { |x,y| x[COL_ABR]+x[COL_SEG]+x[COL_EMP] < y[COL_ABR]+y[COL_SEG]+y[COL_EMP] })
aSort(aTaxa2,,, { |x,y| x[COL_ABR]+x[COL_SEG]+x[COL_EMP] < y[COL_ABR]+y[COL_SEG]+y[COL_EMP] })

While .T.
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Acessa BF7-Abrangencia                                                ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCodAbr := aTaxa1[i,COL_ABR]
	BF7->(dbSeek(xFilial("BF7")+cCodAbr))
	nPerAbr := BF7->BF7_PERDES
	cDesAbr := BF7->BF7_DESORI
	cLinAbr := cCodAbr + Space(01) + cDesAbr + Space(01)

	While aTaxa1[i,COL_ABR] == cCodAbr
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Acessa BI6-Segmentacao                                             ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCodSeg := aTaxa1[i,COL_SEG]
		BI6->(dbSeek(xFilial("BI6")+cCodSeg))
		nPerSeg := BI6->BI6_PERDES
		cDesSeg := BI6->BI6_DESCRI
		cLinSeg := cCodSeg + Space(01) + cDesSeg + Space(01)
      
		While aTaxa1[i,COL_ABR] == cCodAbr .and. aTaxa1[i,COL_SEG] == cCodSeg
			msProcTXT(STR0018+" " + alltrim(str(i)) + " ...")  //"Imprimindo"
			AcumulaTotais(aTotEmp,aTotSeg,aTotAbr,aTotGer,aTaxa1[i],aTaxa2[i],nPerAbr,nPerSeg)
         
     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
     //³ Verifica se deve lista empresa                                  ³
     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lEmpresa

       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Acessa BG9 - Grupo/Empresa                                  ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cCodEmp := aTaxa1[i,COL_EMP]
				BG9->(dbSeek(xFilial("BG9")+cOper+cCodEmp))
				cDesEmp := BG9->BG9_DESCRI

				If Li+3 > nQtdLin
					Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1, cMV_COMP, cMV_NORM))
				Endif

       //Imprime linha de detalhe - Ate 59 anos 
				cLinha := cLinAbr + cLinSeg
				cLinha += cCodEmp + Space(01) + Left(cDesEmp,31) + Space(01)
				PrintLines(lEmpresa,.F.,.F.,STR0019,aTotEmp)

       //Imprime linha de detalhe - Mais de 59 anos³
				cLinha := AlignTitle(lEmpresa,""," ")
				PrintLines(lEmpresa,.F.,.T.,STR0020,aTotEmp)
			 
       //Imprime linha de detalhe - Totalizador
				cLinha := AlignTitle(lEmpresa,""," ")
				PrintLines(lEmpresa,.T.,.T.,STR0012,aTotEmp)
       //
       
				aEval(aTotEmp,{|x| aFill(x,0)}) //Zera o totalizador por empresa.
				cLinAbr := space(34)
				cLinSeg := space(65)
			Endif
			If nImpUsu == 1
				cCabAnt := cCabec1
				cCabec1 := STR0021+"  "+STR0022+"             "+STR0023+"               "+STR0024+"                                                                   "+STR0025 //"Gr.Empresa"###"Contrato"###"SubContrato Matricula"###"Nome"###"Plano"
				//         9999        XXXXXXXXXXXXXXXXXXXX XXXXXXXXX   9999.9999.999999.99-9   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 9999
				@ Li,nColuna pSay cCabec1
				Li ++
				@ Li,00 pSay __PrtThinLine()
				Li++
				aUsuUti := aClone(aTaxa1[i,COL_USUA])
				For nJ := 1 to len(aUsuUti)
					
					If Li+3 > nQtdLin
						Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1, cMV_COMP, cMV_NORM))
					Endif
					
					cLinha  := aUsuUti[nJ,3]+"        "+ PadR(aUsuUti[nJ,7],20)+" "+ aUsuUti[nJ,8] +"   "+ aUsuUti[nJ,2] + "." + aUsuUti[nJ,3] + "." + aUsuUti[nJ,4] + "-" + aUsuUti[nJ,5] + " " + aUsuUti[nJ,6] + " - " + aUsuUti[nJ,1]+" "+aUsuUti[nJ,10]
					@ Li,nColuna pSay cLinha
					Li ++
				Next
				cCabec1 := cCabAnt
				Li++
				@ Li,nColuna pSay cCabec1
				@ Li,nColuna pSay cCabec1
				Li ++
				@ Li,00 PSAY __PrtThinLine()
				Li++
			EndIf
			i++
		EndDo
		If lEmpresa
			cLinha := AlignTitle(lEmpresa,STR0026,".")
		Else
			If Li > nQtdLin
				Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1, cMV_COMP, cMV_NORM))
			Endif
			cLinha := AlignTitle(lEmpresa,cLinAbr+cLinSeg,".",1)
		Endif
		If Li+3 > nQtdLin
			Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1, cMV_COMP, cMV_NORM))
		Endif

    //Imprime total da segmentacao - Ate 59 anos  
		PrintLines(lEmpresa,.F.,.F.,STR0019,aTotSeg)

    //Imprime total da segmentacao - Mais de 59 anos
		cLinha := AlignTitle(lEmpresa," "," ")
		PrintLines(lEmpresa,.F.,.T.,STR0020,aTotSeg)

    //Imprime totalizador da segmentacao
		cLinha := AlignTitle(lEmpresa," "," ")
		PrintLines(lEmpresa,.T.,.T.,STR0012,aTotSeg)
	  //      
		aEval(aTotSeg,{|x| aFill(x,0)}) //Zera o totalizador por segmento.
		cLinAbr    := space(34)
	EndDo

	If Li+3 > nQtdLin
		Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1, cMV_COMP, cMV_NORM))
	Endif

   //Imprime total da abrangencia - Ate 59 anos
	cLinha := AlignTitle(lEmpresa,STR0027+" " + cCodAbr ,".")
	PrintLines(lEmpresa,.F.,.F.,STR0019,aTotAbr)

   //Imprime total da abrangencia - Mais de 59 anos
	cLinha := AlignTitle(lEmpresa," "," ")
	PrintLines(lEmpresa,.F.,.T.,STR0020,aTotAbr)

   //mprime totalizador da abrangencia
	cLinha := AlignTitle(lEmpresa," "," ")
	PrintLines(lEmpresa,.T.,.T.,STR0019,aTotAbr)
	aEval(aTotAbr,{|x| aFill(x,0)}) //Zera o totalizador por abrangencia

	If aTaxa1[i,COL_ABR] == "ZZ"
		Exit
	Endif
EndDo

If Li+3 > nQtdLin
	Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1, cMV_COMP, cMV_NORM))
Endif

//Imprime total geral - Ate 59 Anos 
cLinha := AlignTitle(lEmpresa,STR0028,".")
PrintLines(lEmpresa,.F.,.F.,STR0019,aTotGer)

//Imprime total geral - Mais de 59 anos
cLinha := AlignTitle(lEmpresa," "," ")
PrintLines(lEmpresa,.F.,.T.,STR0020,aTotGer)

//Imprime totalizador geral
cLinha := AlignTitle(lEmpresa," "," ")
PrintLines(lEmpresa,.T.,.T.,STR0012,aTotGer)

//Imprime rodape do relatorio...
Roda(0,space(10),cTamanho)

If aReturn[5] == 1
	Set Printer To
	Ourspool(wnRel)
Endif

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³Tira1Mes ³ Autor ³ PLS-Team               ³ Data ³ 25.01.11 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³Faz o contrario da funcao soma 1 mes.                       ³±±±
±±³          ³                                                            ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/                
Static Function Tira1Mes(nMes,nAno)

nMes -= 1
If nMes < 1
	nMes := 12
	nAno -= 1
EndIf
	
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PrintLine³ Autor ³ PLS-Team               ³ Data ³ 25.01.11 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³Faz a impressao das colunas de valores.                     ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PrintLines(lEmpresa,lTotal,lMaior60,cTexto,aTotais)

Local aValue   := iIf(lMaior60,aTotais[ITE_MAI60],aTotais[ITE_ATE60])
Local nTax     := iIf(lMaior60,nTax60,nTaxa)
Local nColuna  := 00
	
cLinha += Padl(cTexto,07," ")
cLinha += Space(iIf(! lEmpresa,7,0)) + SEPARADOR
If lTotal
	cLinha += Transform(aTotais[ITE_MAI60,TOT_COL3]+aTotais[ITE_ATE60,TOT_COL3],PIC_QTD) + SEPARADOR
	cLinha += Transform(aTotais[ITE_MAI60,TOT_COL2]+aTotais[ITE_ATE60,TOT_COL2],PIC_QTD) + SEPARADOR
	cLinha += Transform(aTotais[ITE_MAI60,TOT_COL1]+aTotais[ITE_ATE60,TOT_COL1],PIC_QTD) + SEPARADOR
	cLinha += Transform(aTotais[ITE_MAI60,TOT_COLM]+aTotais[ITE_ATE60,TOT_COLM],PIC_QTD) + SEPARADOR
	cLinha += Space(Len(PIC_TAXA)-4) + SEPARADOR//Espaco da TAXA.
	cLinha += Transform(aTotais[ITE_MAI60,TOT_VLR ]+aTotais[ITE_ATE60,TOT_VLR ],PIC_VALOR8)+ SEPARADOR
	cLinha += Transform(aTotais[ITE_MAI60,TOT_DESC]+aTotais[ITE_ATE60,TOT_DESC],PIC_VALOR7)+ SEPARADOR
	cLinha += Transform(aTotais[ITE_MAI60,TOT_VLR ]+aTotais[ITE_ATE60,TOT_VLTO],PIC_VALOR8)+ SEPARADOR
Else
	cLinha += Transform(aValue[TOT_COL3]  ,PIC_QTD) + SEPARADOR
	cLinha += Transform(aValue[TOT_COL2]  ,PIC_QTD) + SEPARADOR
	cLinha += Transform(aValue[TOT_COL1]  ,PIC_QTD) + SEPARADOR
	cLinha += Transform(aValue[TOT_COLM]  ,PIC_QTD) + SEPARADOR
	cLinha += Transform(nTax  ,PIC_TAXA) + SEPARADOR
	cLinha += Transform(aValue[TOT_VLR ],PIC_VALOR8)+ SEPARADOR
	cLinha += Transform(aValue[TOT_DESC],PIC_VALOR7)+ SEPARADOR
	cLinha += Transform(aValue[TOT_VLTO],PIC_VALOR8)+ SEPARADOR
EndIf
@ Li,nColuna pSay cLinha
Li++
If lTotal
	@ Li,nColuna pSay ""
	Li++
EndIf
	
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³AcumulaTo³ Autor ³ PLS-Team               ³ Data ³ 21.01.11 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³Acumula os totais por abrangencia, segmento e Total geral   ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AcumulaTotais(aTotEmp,aTotSeg,aTotAbr,aTotGer,aTxMen60,aTxMai60,nPerAbr,nPerSeg)

Local nVlrAte60 := 0
Local nDesAte60 := 0
Local nTotAte60 := 0
Local nVlrMai60 := 0
Local nDesMai60 := 0
Local nTotMai60 := 0
Local nCol      := 0
 	 
If Len(aTotSeg) == 0
	aTotSeg := Array(2,7)
	aTotAbr := Array(2,7)
	aTotGer := Array(2,7)
	aEval(aTotSeg,{|x| aFill(x,0)}) //Zera o totalizador
	aEval(aTotAbr,{|x| aFill(x,0)}) //Zera o totalizador
	aEval(aTotGer,{|x| aFill(x,0)}) //Zera o totalizador
EndIf
aTotEmp := Array(2,7)
aEval(aTotEmp,{|x| aFill(x,0)}) //Zera o totalizador
	 
//Calculando quantidade media
aTxMai60[COL_QTDM]:= (aTxMai60[COL_QTD1]+aTxMai60[COL_QTD2]+aTxMai60[COL_QTD3])/3
aTxMen60[COL_QTDM]:= (aTxMen60[COL_QTD1]+aTxMen60[COL_QTD2]+aTxMen60[COL_QTD3])/3

//Calcula valores - Ate 59 anos s
nVlrAte60 := aTxMen60[COL_QTDM] * nTaxa
nDesAte60 := noround((nVlrAte60 * (nPerAbr / 100)) + (nVlrAte60 * (nPerSeg / 100)),2)
nTotAte60 := nVlrAte60 - nDesAte60
nTotAte60 := iIF(nTotAte60<0,0,nTotAte60)
	 
//Calcula valores - Mais de 59 anos                               
nVlrMai60 := aTxMai60[COL_QTDM] * nTax60
nDesMai60 := noround((nVlrMai60 * (nPerAbr / 100)) + (nVlrMai60 * (nPerSeg / 100)),2)
nTotMai60 := nVlrMai60 - nDesMai60
nTotMai60 := iIF(nTotMai60<0,0,nTotMai60)

//Acumulador para idade menor sdo que 60s
aTotEmp[ITE_ATE60,TOT_COL1] += aTxMen60[COL_QTD1]
aTotEmp[ITE_ATE60,TOT_COL2] += aTxMen60[COL_QTD2]
aTotEmp[ITE_ATE60,TOT_COL3] += aTxMen60[COL_QTD3]
aTotEmp[ITE_ATE60,TOT_COLM] += aTxMen60[COL_QTDM]
aTotEmp[ITE_ATE60,TOT_DESC] += nDesAte60
aTotEmp[ITE_ATE60,TOT_VLR ] += nVlrAte60
aTotEmp[ITE_ATE60,TOT_VLTO] += nTotAte60

//Acumulador para idade maior do que 60
aTotEmp[ITE_MAI60,TOT_COL1] += aTxMai60[COL_QTD1]
aTotEmp[ITE_MAI60,TOT_COL2] += aTxMai60[COL_QTD2]
aTotEmp[ITE_MAI60,TOT_COL3] += aTxMai60[COL_QTD3]
aTotEmp[ITE_MAI60,TOT_COLM] += aTxMai60[COL_QTDM]
aTotEmp[ITE_MAI60,TOT_DESC] += nDesMai60
aTotEmp[ITE_MAI60,TOT_VLR ] += nVlrMai60
aTotEmp[ITE_MAI60,TOT_VLTO] += nTotMai60
     
//Acumulando os valores para o segmento,abrangencia e total geral.
For nCol := 1 To Len(aTotEmp[ITE_ATE60])
	
	//Segmento
	aTotSeg[ITE_ATE60,nCol] += aTotEmp[ITE_ATE60,nCol]
	aTotSeg[ITE_MAI60,nCol] += aTotEmp[ITE_MAI60,nCol]
	
	//Abrangecia
	aTotAbr[ITE_ATE60,nCol] += aTotEmp[ITE_ATE60,nCol]
	aTotAbr[ITE_MAI60,nCol] += aTotEmp[ITE_MAI60,nCol]
	
	//Total Geral
	aTotGer[ITE_ATE60,nCol] += aTotEmp[ITE_ATE60,nCol]
	aTotGer[ITE_MAI60,nCol] += aTotEmp[ITE_MAI60,nCol]
Next 

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³AlignTitl³ Autor ³ PLS-Team               ³ Data ³ 21.01.11 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³Alinha as margens de totais.                                ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AlignTitle(lEmpresa,cTexto,cSep,nX)

Local cTextAlign := Space(34)
Local nLimite    := 102

Default nX 		 := 0

If lEmpresa
	cTextAlign += PadR(Alltrim(cTexto),nLimite,cSep)
ElseIf nX == 0
	nLimite    -= 50
	cTextAlign += PadR(Alltrim(cTexto),nLimite,cSep)
Else
	nLimite    -= 16
	cTextAlign := PadR(Alltrim(cTexto),nLimite,cSep)
EndIf

Return cTextAlign

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³VerifAns ³ Autor ³ Angelo                 ³ Data ³ 28.06.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica se o usuario esta ativo para a ANS                ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VerifAns(dDatRef)
Local lBloq := .F.
Local lPer := .F.
Local nFor := 0
Local cAliasBCA := "BCAQRY"
Local cMatricula := BA1->BA1_CODINT + BA1->BA1_CODEMP + BA1->BA1_MATRIC
Local dDatVer:= Lastday(dDatRef, 0)

FOR nFor := 1 TO LEN(aTrim)
	IF Substr(dtos(dDatVer),5,2) $ aTrim[nFor]
		cTrim := aTrim[nFor]
		EXIT
	ENDIF
NEXT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se no fim do periodo o beneficiario estava bloqueado         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BeginSql Alias cAliasBCA
	Select BCA_TIPO, BCA_DATA, BCA_MOTBLO, BCA_NIVBLQ
	  From %table:BCA% BCA
	 Where BCA_FILIAL = %xFilial:BCA%
	   And BCA_MATRIC = %Exp:cMatricula%
	   And BCA_TIPREG = %Exp:BA1->BA1_TIPREG%
	   And BCA_DATA  <= %Exp:dtos(dDatVer)%
	   And BCA.D_E_L_E_T_ = ' '
	 Order By BCA_MATRIC, R_E_C_N_O_ DESC
EndSql

BQU->(DbSetOrder(1))
BG1->(DbSetOrder(1))
BG3->(DbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao existe historico de bloqueio do Usuario e                      ³
//³    a data de bloqueio do usuario eh anterior ao periodo do SIB        ³
//³    -> despreza o usuario                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! BCAQRY->(Eof())
	If BCAQRY->BCA_TIPO == '0'
		lPer := ((Substr(BCAQRY->BCA_DATA,5,2) $ cTrim) .Or. (BCAQRY->BCA_DATA <= Dtos(dDatVer))) 
		Do Case
		Case BCAQRY->BCA_NIVBLQ == 'U' // Nivel de Usuario
			If BG3->(MsSeek(xFilial("BG3")+BCAQRY->BCA_MOTBLO))
				If ! Empty(BG3->BG3_BLQANS) .And. lPer
					lBloq := .T.
				Endif
			Endif
		Case BCAQRY->BCA_NIVBLQ == 'F' // Nivel de Familia
			If BG1->(MsSeek(xFilial("BG1")+BCAQRY->BCA_MOTBLO))
				If ! Empty(BG1->BG1_BLQANS) .And. lPer
					lBloq := .T.
				Endif
			Endif
		Case BCAQRY->BCA_NIVBLQ == 'S' // Nivel de Sub-Contrato
			If BQU->(MsSeek(xFilial("BQU")+BCAQRY->BCA_MOTBLO))
				If ! Empty(BQU->BQU_BLQANS) .And. lPer
					lBloq := .T.
				Endif
			Endif
		EndCase
	Else
		lBloq := .F.
	EndIf
	Exit
EndDo
BCAQRY->(DbCloseArea())

Return(lBloq)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lvr1SX1   ºAutor  ³Microsiga PLS        º Data ³  29/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria o pergunte padrao                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Lvr1SX1()

Local aRegs	:=	{}
Local cPerg := padr("PLR415",Len(SX1->X1_GRUPO))

//Verifica versao e corrige o pergunte
If PlsGetVersao() >= 8
	If SX1->(msSeek(cPerg+"02"))
		If Alltrim(SX1->X1_F3) == "B89"
			If SX1->(msSeek(cPerg+"11"))
				SX1->(RecLock("SX1",.F.))
				SX1->(dbDelete())
				SX1->(msUnLock())
			Endif
		Endif
	Endif
Endif
//VEFIRICA ALTERACAO DO SX1 E DELETA A ULTIMA PERGUNTA PARA QUE SEJA CRIADO NOVAMENTE
If SX1->(msSeek(cPerg+"10"))
	If SX1->X1_DECIMAL = 0
		If SX1->(msSeek(cPerg+"11"))
			SX1->(RecLock("SX1",.F.))
			SX1->(dbDelete())
			SX1->(msUnLock())
		Endif
	Endif
Endif
If ! SX1->(msSeek(cPerg+"11"))
	While .T.
		If SX1->(msSeek(cPerg))
			SX1->(RecLock("SX1",.F.))
			SX1->(dbDelete())
			SX1->(msUnLock())
		Else
			Exit
		Endif
	Enddo
Endif
aadd(aRegs,{cPerg,"01","Data de Referencia ?","","","mv_ch1","D", 8,0,0,"G","","mv_par01",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{cPerg,"02","Operadora          ?","","","mv_ch2","C", 4,0,0,"G","","mv_par02",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B89PLS","B89"),""})
aadd(aRegs,{cPerg,"03","Grupo Empr. De     ?","","","mv_ch3","C", 4,0,0,"G","","mv_par03",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"04","Grupo Empr. Ate    ?","","","mv_ch4","C", 4,0,0,"G","","mv_par04",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"05","Abrangencia De     ?","","","mv_ch5","C", 2,0,0,"G","","mv_par05",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BD9PLS","BD9"),""})
aadd(aRegs,{cPerg,"06","Abrangencia Ate    ?","","","mv_ch6","C", 2,0,0,"G","","mv_par06",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BD9PLS","BD9"),""})
aadd(aRegs,{cPerg,"07","Segmentacao De     ?","","","mv_ch7","C", 3,0,0,"G","","mv_par07",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B52PLS","B52"),""})
aadd(aRegs,{cPerg,"08","Segmentacao Ate    ?","","","mv_ch8","C", 3,0,3,"G","","mv_par08",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B52PLS","B52"),""})
aadd(aRegs,{cPerg,"09","Imprime Grupo Empr.?","","","mv_ch9","N", 1,0,0,"C","","mv_par09","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{cPerg,"10","Taxa               ?","","","mv_cha","N",10,2,0,"G","","mv_par10",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{cPerg,"11","Imprime Usuarios   ?","","","mv_chb","N", 1,0,0,"C","","mv_par11","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
PlsVldPerg( aRegs )

Return .T.
