#Include "PROTHEUS.CH"
#Include "RGPER12.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RgPer12   ³ Autor ³Alexandre Silva        ³ Data ³ 17/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera o arquivo de exportacao. Para folha de pagamento       ³±±
±±³          ³Uruguai.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³RgPer12()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Liquidacion.                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function RgPer12()

Local nOpca		:= 0
Local aSays		:= {STR0002,STR0003}
					
Local aButtons	:= {{ 5,.T.,{| | Pergunte("RGPR12",.T.)  	}},;
					{ 1,.T.,{|o| nOpca := 1,FechaBatch() 	}},;
					{ 2,.T.,{|o| FechaBatch()			 	}}} 

Private cCadastro 	:= OemToAnsi(STR0001) 

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Verifica as perguntas selecionadas                           ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
AjustaSX1("RGPR12")
Pergunte("RGPR12",.F.)

FormBatch(cCadastro,aSays,aButtons )

If nOpca == 1
	Processa({|lEnd|Gpr12Proc(),STR0001})  //"Gera‡„o de liquido em disquete"
EndIf

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Gpr12Proc    ³Autor ³  Alexandre Silva     ³Data³ 17/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processamento do relatorio.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Gpr12Proc()

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ mv_par01        //  Filial  De                               ³
  ³ mv_par02        //  Filial  Ate                              ³
  ³ mv_par03        //  Centro de Custo De                       ³
  ³ mv_par04        //  Centro de Custo Ate                      ³
  ³ mv_par05        //  Matricula De                             ³
  ³ mv_par06        //  Matricula Ate                            ³
  ³ mv_par07        //  Nome De                                  ³
  ³ mv_par08        //  Nome Ate                                 ³
  ³ mv_par09        //  Banco                                    ³
  ³ mv_par10        //  Agencia                                  ³
  ³ mv_par11        //  Conta                                    ³
  ³ mv_par12        //  Data de referencia                       ³
  ³ mv_par13        //  Situacao                                 ³
  ³ mv_par14        //  Categorias                               ³
  ³ mv_par15        //  Data de credito                          ³
  ³ mv_par16        //  Tipo dos creditos                        ³
  ³ mv_par17        //  Numero da semana.                        ³
  ³ mv_par18        //  Num parc. 13 sal.                        ³
  ³ mv_par19        //  Cod. Empresa no Cofac.                   ³
  ³ mv_par20        //  Tipo conta da empresa.                   ³
  ³ mv_par21        //  Incui semana em branco                   ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

Local aCodFol  	:= {}
Local aOrdBag	 	:= {}
Local cArqMov		:= ""
Local cAliasMov	:= ""
Local cArqSaida	:= ""
Local cVerPag		:= ""
Local cLinha		:= ""
Local cFilAnt		:= "!!"
Local cMesAno		:= ""
Local lArqSaida	:= .T.
Local lOk			:= .F.
Local nArqSaida	:= 0
Local nTotalQ    	:= 0
Local nS				:= 0
Local aStruSra    := {}
Local cAliasSRA 	:= "SRA" 	//Alias da Query

Private cFilDe    	:= mv_par01
Private cFilAte   	:= mv_par02
Private cCcDe     	:= mv_par03
Private cCcate    	:= mv_par04
Private cMatDe    	:= mv_par05
Private cMatAte   	:= mv_par06
Private cNomDe    	:= mv_par07
Private cNomAte   	:= mv_par08
Private cBanco     	:= mv_par09
Private cAgencia    := mv_par10
Private cConta     	:= mv_par11
Private dDataRef  	:= mv_par12
Private cSituacao 	:= mv_par13
Private cCategoria	:= mv_par14
Private dDataCred 	:= mv_par15
Private cTipoCred 	:= Alltrim(LimpaStr(mv_par16))
Private cSemana		:= iiF(Len(Alltrim(mv_par17)) == 1,"0"+Alltrim(mv_par17),mv_par17)
Private nCota13		:= mv_par18
Private cCodCofac 	:= mv_par19
Private nTipoCta  	:= mv_par20
Private lSemBran	:= mv_par21 == 1

Private cBcoAgeSel	:= Left(cBanco,3) + Left(cAgencia,5)
Private cSitQuery	:= ""
Private cCatQuery	:= ""
Private nTotPago	:= 0.00
Private nTotReg		:= 0
Private cAnoMes 	:= ""

cMesAno		:= StrZero(Month(dDataRef),2) + StrZero(Year(dDataRef),4)

SA6->(dbSetOrder(1))
If ! SA6->(dbSeek(xFiliaL("SA6")+cBcoAgeSel+cConta))
	Aviso(STR0004,STR0005,{"Ok"})	 
	Return .F.
EndIf

If cTipoCred == "3"
	cAnoMes	:= StrZero(Year(dDataRef),4) + "13" 
	cMesAno	:= "13" + StrZero(Year(dDataRef),4) 
Else
	cAnoMes	:= StrZero(Year(dDataRef),4) + StrZero(Month(dDataRef),2) 
	cMesAno	:= StrZero(Month(dDataRef),2)+ StrZero(Year(dDataRef),4)  
EndIf

For nS:=1 to Len(cSituacao)
	cSitQuery += "'"+Subs(cSituacao,nS,1)+"'"
	If (nS+1) <= Len(cSituacao)
		cSitQuery += ","
	EndIf
Next

For nS:=1 to Len(cCategoria)
	cCatQuery += "'"+Subs(cCategoria,nS,1)+"'"
	If ( nS+1) <= Len(cCategoria)
		cCatQuery += ","
	EndIf
Next nS

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Verifica se existe o arquivo de fechamento do mes informado  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !OpenSrc(cMesAno, @cAliasMov, @aOrdBag, @cArqMov, dDataBase )
	Return .f.
Endif

dbSelectArea("SRA")
dbSetOrder(1)
ProcRegua(SRA->(RecCount()))

#IfDEF TOP
	If TcSrvType() != "AS/400"
		cQuery := " SELECT COUNT(*) TOTAL "
		cQuery += " FROM "+	RetSqlName("SRA")
		cQuery += " WHERE RA_FILIAL between '" + cFilDe + "' AND '" + cFilAte + "'"
		cQuery += " AND RA_MAT     between '" + cMatDe + "' AND '" + cMatAte + "'"
		cQuery += " AND RA_NOME    between '" + cNomDe + "' AND '" + cNomAte + "'"
		cQuery += " AND RA_CC      between '" + cCcDe  + "' AND '" + cCcate  + "'"
		cQuery += " AND RA_CATFUNC IN (" + Upper(cCatQuery) + ")"
		cQuery += " AND RA_SITFOLH IN (" + Upper(cSitQuery) + ")"
		cQuery += " AND D_E_L_E_T_ <> '*' "		
	Else
		cQuery := " SELECT COUNT(*) TOTAL "
		cQuery += " FROM "+	RetSqlName("SRA")
		cQuery += " WHERE RA_FILIAL  >= '" + cFilDe + "' AND RA_FILIAL  <= '" + cFilAte + "'"
		cQuery += " AND RA_MAT     >= '" + cMatDe + "' AND RA_MAT     <= '" + cMatAte + "'"
		cQuery += " AND RA_NOME    >= '" + cNomDe + "' AND RA_NOME    <= '" + cNomAte + "'"
		cQuery += " AND RA_CC      >= '" + cCcDe  + "' AND RA_CC      <= '" + cCcate  + "'"
		cQuery += " AND @DELETED@ <> '*' "		
	EndIf		
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'QUERY', .F., .T.)
	dbSelectArea("QUERY")
	nTotalQ := QUERY->TOTAL
	ProcRegua(nTotalQ)		// Total de Elementos da regua	
	dbCloseArea("QUERY")
	dbSelectArea("SRA")		
	
	If TcSrvType() != "AS/400"
		cQuery := " SELECT * "		
		cQuery += " FROM "+	RetSqlName("SRA")
		cQuery += " WHERE RA_FILIAL between '" + cFilDe + "' AND '" + cFilAte + "'"
		cQuery += " AND RA_MAT      between '" + cMatDe + "' AND '" + cMatAte + "'"
		cQuery += " AND RA_NOME     between '" + cNomDe + "' AND '" + cNomAte + "'"
		cQuery += " AND RA_CC       between '" + cCcDe  + "' AND '" + cCcate  + "'"
		cQuery += " AND RA_CATFUNC IN (" + Upper(cCatQuery) + ")"
		cQuery += " AND RA_SITFOLH IN (" + Upper(cSitQuery) + ")"
		cQuery += " AND D_E_L_E_T_ <> '*' "		
	Else
		cQuery := "SELECT * "
		cQuery += " FROM "+	RetSqlName("SRA")
		cQuery += " WHERE RA_FILIAL>= '" + cFilDe + "' AND RA_FILIAL  <= '" + cFilAte + "'"
		cQuery += " AND RA_MAT     >= '" + cMatDe + "' AND RA_MAT     <= '" + cMatAte + "'"
		cQuery += " AND RA_NOME    >= '" + cNomDe + "' AND RA_NOME    <= '" + cNomAte + "'"
		cQuery += " AND RA_CC      >= '" + cCcDe  + "' AND RA_CC      <= '" + cCcate  + "'"
		cQuery += " AND @DELETED@ <> '*' "		
	EndIf		
	cQuery   += " ORDER BY RA_FILIAL, RA_MAT"
	aStruSRA := SRA->(dbStruct())
	dbCloseArea("SRA")
	dbSelectArea("SRC")
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SRA', .F., .T.)
	For nX := 1 To Len(aStruSRA)
		If ( aStruSRA[nX][2] <> "C" )
			TcSetField(cAliasSRA,aStruSRA[nX][1],aStruSRA[nX][2],aStruSRA[nX][3],aStruSRA[nX][4])
		EndIf
	Next nX
#ELSE
	dbSetOrder(1)
	dbSeek( cFilDe + cMatDe , .T. )
#ENDIf

While ! Eof() .And. SRA->RA_FILIAL + SRA->RA_MAT <= cFilAte + cMatAte
	
	IncProc(STR0001) 
	
	If SRA->RA_FILIAL # cFilAnt 
		If !Fp_CodFol(@aCodFol,SRA->RA_FILIAL)
			Exit
		EndIf

		cFilAnt := SRA->RA_FILIAL  

		Do Case
			Case cTipoCred == "1"
				cVerPag	:= aCodFol[047,01] //Sueldo
			Case cTipoCred == "2"
				cVerPag	:= aCodFol[007,01] //Adelanto
			Case cTipoCred == "3"
				cVerPag	:= aCodFol[021,01] //Aguinaldo
			Case cTipoCred == "4"
				cVerPag	:= aCodFol[102,01] // Ferias
			Otherwise
				Aviso(STR0004,STR0006,{"Ok"})	 
				Exit
		EndCase
	EndIf
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Consiste Parametrizacao do Intervalo de Impressao            ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If  (SRA->RA_NOME    < cNomDe) .Or. (SRA->RA_NOME    > cNomAte) .Or. ;
		(SRA->RA_MAT     < cMatDe) .Or. (SRA->RA_MAT     > cMatAte) .Or. ;
		(SRA->RA_CC      < cCcDe)  .Or. (SRA->RA_CC      > cCcate)

		SRA->(dbSkip(1))
		Loop
	EndIf
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Consiste parametros de banco e conta.						 ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If Left(SRA->RA_BCDEPSA,3) <> Left(cBanco,3) .Or.  Empty(SRA->RA_CTDEPSA)
		SRA->(dbSkip(1))
		Loop
	EndIf

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Testa Situacao e Categoria.							         ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If !( SRA->RA_SITFOLH $ cSituacao ) .Or. !(SRA->RA_CATFUNC $ cCategoria) 
		SRA->(dbSkip(1))
		Loop
	EndIf

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  |        Fim Consistencia da Parametrizacao do Intervalo de Impressao   		   |
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If Empty(cArqSaida) .And. lArqSaida
		cArqSaida := cGetFile(STR0007,STR0008,,"C:\",.T.,GETF_LOCALHARD) 
		nArqSaida := fOpen(cArqSaida,1)
		If nArqSaida == -1 .And. !Empty(cArqSaida)
			nArqSaida := fCreate(cArqSaida)
			If nArqSaida != 0 
				GravaTxt(nArqSaida,Space(60))//Reserva espaco para o cabecalho.
			EndIf			
		Else
			lArqSaida := .F.		
		Endif
	EndIf

	If nArqSaida != 0 
		cLinha	:= GeraLin(cVerPag)
		If ! Empty(cLinha)		
			GravaTxt(nArqSaida,cLinha)
		    LOk	:= .T.
		EndIf			
	EndIf			
	
	dbSelectArea("SRA")
	dbSkip()
Enddo                    

If lOk	
	MsgInfo(STR0009) //Geracao do arquivo concluida.
Else
	MsgInfo(STR0011)
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona arq. defaut do Siga caso Imp. Mov. Anteriores      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( cAliasMov )
	fFimArqMov( cAliasMov , aOrdBag , cArqMov )
EndIf

If nArqSaida != 0 
	GeraCab(nArqSaida)
	fClose(nArqSaida)
EndIf	

dbSelectArea("SRA")

dbCloseArea()
ChkFile("SRA")     

dbSelectArea( "SRI" )
dbSelectArea( "SRA" )

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GeraCab   ³ Autor ³Alexandre Silva        ³ Data ³ 21/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a geracao da linha de cabecalho.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GeraCab(nArqSaida,cLinha)  							      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RgPer12                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GeraCab(nArqSaida)

Local nTotDolar	:= 0.00 //Total em dolar
Local cContaEmp   
Local cAcentos := "-"

IF ( nAt := At(cAcentos,SA6->A6_NUMCON)) > 0
	cContaEmp := Padl(Trim(SubStr( SA6->A6_NUMCON,1,nAt-1)),5,"0")
Else
	cContaEmp := Padl(Trim(SA6->A6_NUMCON),5,"0")
Endif	
cLinha	:=	Left(cCodCofac,4)								 	//01-04 Empresa
cLinha	+=	Right(Dtos(dDataCred),6)							//05-10 Data de credito
cLinha	+=	TipoCred(cTipoCred)									//11-12 Tipo do credito
cLinha	+=	StrTran(LimpaStr(Str(nTotPago ,14,2))," ","0")		//13-25 Total em pesos
cLinha	+=	StrTran(LimpaStr(Str(nTotDolar,14,2))," ","0")		//26-38 Total em dolar * Nao implementado
cLinha	+=	StrTran(Str(nTotReg,5)," ","0")						//39-43 Quantid. Recibos
cLinha	+=	Padl(Trim(SA6->A6_AGENCIA),3,"0")					//44-46 Agencia
cLinha	+=	LTrim(Str(nTipoCta))								//47-47 Tipo da Conta
cLinha	+=	Replicate("0",7)									//48-54 Relleno
cLinha	+=	cContaEmp					//55-59 Num da conta corrente
cLinha	+=	"0" 												//60-60 Sub-Conta

If nArqSaida != 0 
	fSeek(nArqSaida,0)
	fWrite(nArqSaida,cLinha+chr(13)+chr(10)) 
EndIf			

Return cLinha

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GeraLin   ³ Autor ³Alexandre Silva        ³ Data ³ 21/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a geracao da linha de detalhe.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GeraLin() 											      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RgPer12                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GeraLin(cVerPag)

Local cValor := Gp12Calc(cVerPag)
Local cLinha := ""
Local cTipCta:= iiF(empty(SRA->RA_TPCTDEP),"X",SRA->RA_TPCTDEP)

If ! Empty(cValor)

	cLinha	:=	Padl(Trim(Left(Right(SRA->RA_BCDEPSA,5),3)),3,"0")	//Filial	1-3*Agencia
	cLinha	+=	Padl(Trim(Left(SRA->RA_CTDEPSA,5)),5,"0")	//Socio		4-8*Conta
	cLinha	+=	iiF(SRA->RA_TIPODOC == "1","01","11")		//Tipo-Doc	9-10
	cLinha	+=	Padl(RTrim(LimpaSTR(SRA->RA_RG)),15,"0")	//Docuement	11-25
	cLinha	+=	LTrim(cTipCta)								//Tipo-Cta	26-26
	cLinha	+=	"0" 										//Sub-cuent 27-27
	cLinha	+=	Replicate("0",7)							//Filler	28-34	
	cLinha	+=	"0"											//Moneda	35-35 Sempre Peso.
	cLinha	+=	cValor										//Importe	36-48

	nTotReg++      
	
EndIf	

Return cLinha
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TipoCred  ³ Autor ³Alexandre Silva        ³ Data ³ 02/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o codigo de credito.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TipoCred(cCredSel)		  							      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RgPer12                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TipoCred(cCredSel)

Local cCredNum	:= ""

Do Case
Case cCredSel == "1"
	cCredNum	:= "01"
Case cCredSel == "2"
	cCredNum	:= "02"
Case cCredSel == "3"
	cCredNum	:= "03"
Case cCredSel == "4"
	cCredNum	:= "04"
Case cCredSel == "5"
	cCredNum	:= "05"
Case cCredSel == "6"
	cCredNum	:= "06"
Case cCredSel == "7"
	cCredNum	:= "07"
Case cCredSel == "8"
	cCredNum	:= "08"
Case cCredSel == "9"
	cCredNum	:= "09"
Case cCredSel == "A"
	cCredNum	:= "10"
Case cCredSel == "B"
	cCredNum	:= "11"
Case cCredSel == "C"
	cCredNum	:= "12"
Case cCredSel == "D"
	cCredNum	:= "13"
Case cCredSel == "E"
	cCredNum	:= "14"
Case cCredSel == "F"
	cCredNum	:= "15"
Case cCredSel == "G"
	cCredNum	:= "16"
Case cCredSel == "H"
	cCredNum	:= "17"
Otherwise
	cCredNum	:= "0"
EndCase

Return cCredNum
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GeraLin   ³ Autor ³Alexandre Silva        ³ Data ³ 21/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a geracao da linha de cabecalho.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GeraLin() 											      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RgPer12                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function LimpaSTR(cTexto)
Local cTmpCar	:= ""
Local cCarac	:= "-.;/\*,:*"
Local nItem		:= 1

For nItem := 1 to len(cCarac)
	cTmpCar	:= Substr(cCarac,nItem,1)
	cTexto	:= StrTran(cTexto,cTmpCar)
Next nItem	

Return cTexto
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gp12Calc  ³ Autor ³Alexandre Silva        ³ Data ³ 21/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a geracao da linha de cabecalho.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Gp12Calc() 											      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Liquidacion Uruguay                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Gp12Calc(cVerPag)   

Local cValor 	:= ""
Local cParc13	:= iiF(nCota13 == 1,"P","S")
Local nValor 	:= 0
Local lSalario	:= cTipoCred == "1"  
Local lCalc13	:= cTipoCred == "3"  
Local aArea		:= GetArea()

If lCalc13
	dbSelectArea("SRI")
	dbSetOrder(1)
Else
	dbSelectArea("SRC")
	dbSetOrder(1)
EndIf	

If dbSeek(SRA->RA_FILIAL+SRA->RA_MAT+cVerPag)
	If lCalc13 
		Do While SRA->RA_FILIAL+SRA->RA_MAT+cVerPag == SRI->RI_FILIAL+SRI->RI_MAT+SRI->RI_PD
			If Trim(SRI->RI_TIPO2) == Trim(cParc13)
				nValor := SRI->RI_VALOR				
				Exit
			EndIf
			SRI->(dbSkip())
		EndDo							
	ElseIf lSalario 
		Do While SRA->RA_FILIAL+SRA->RA_MAT+cVerPag == SRC->(RC_FILIAL+RC_MAT+RC_PD)
			If (Trim(cSemana) == Trim(SRC->RC_SEMANA)) .Or. (lSemBran .And. Empty(SRC->RC_SEMANA))
				nValor := SRC->RC_VALOR				
				Exit
			EndIf
			SRC->(dbSkip())
		EndDo							
	EndIf
EndIf
If cTipoCred == "4"	.And. nValor = 0
	dbSelectArea("SRR")
	dbSetOrder(1)                           
	IF dbSeek(SRA->RA_FILIAL + SRA->RA_MAT +"F"+DToS(mv_par12)+cVerPag )
		nValor := SRR->RR_VALOR
	Endif
Endif	
	
If nValor <> 0
	cValor	:= StrTran(StrTran(Str(nValor,14,2),"." )," ","0")
	nTotPago+= nValor
EndIf	

RestArea(aArea)

Return cValor
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GravaTxt  ³ Autor ³Alexandre Silva        ³ Data ³ 21/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a geracao do arquivo de exportacao.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GravaTxt(nArqSaida,cLinha)							      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³RgPer12                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GravaTxt(nArqSaida,cLinha)

If nArqSaida != -1
	fSeek(nArqSaida,0,2)
	fWrite(nArqSaida,cLinha+chr(13)+chr(10)) 
EndIf

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fTipoAcred³ Autor ³Alexandre Silva        ³ Data ³ 20/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Selecao dos creditos para geracao do arquivo de exportacao  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³fTipoAcred()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fTipoAcred()

Local MvParDef	:= "0123456789ABCDEFGH"
Local MvPar		:= &(Alltrim(ReadVar()))		 // Carrega Nome da Variavel do Get em Questao
Local MvRet		:= Alltrim(ReadVar())			 // Iguala Nome da Variavel ao Nome variavel de Retorno
Local aAreaAnt	:= GetArea()

Private aTipCred	:={	"0 - Invalida",;	//"Mensalista"
						"1 - Sueldo",;
						"2 - Adelanto",;
						"3 - Aguinaldo",;
						"4 - Sal. vacacional",;
						"5 - Reliquidacion",;
						"6 - Pasividad",;
						"7 - Viaticos",;
						"8 - 1er. quincena",;
						"9 - 2da. quincena",;
						"A - Productividad",;
						"B - Ret. judiciales",;
						"C - Otros - Debita prestamos",;
						"D - Otros - No debita prestamos",;
						"E - Complemento 1",;
						"F - Complemento 2",;
						"G - Complemento 3",;
						"H - Rentas";
					   }  	
					
If f_Opcoes(@MvPar,STR0010,aTipCred,MvParDef,12,49,.T.)// Chama funcao f_Opcoes
	&MvRet := MvPar									
EndIf

RestArea(aAreaAnt)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX1    ³Autor ³  Alexandre Silva     ³Data³ 17/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta perguntas do SX1                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AjustaSX1(cPerg)

Local aArea := GetArea()
Local aHelp	:= {}

Aadd(aHelp,{{"Informe o numero da filial."		},	{"Inform the branch  number." 		},{"Informe el numero de la sucursal.	"	}})	
Aadd(aHelp,{{"Informe o cento de custo.	"		},	{"Inform the cost center."	  		},{"Infome el Centro Costo."				}})
Aadd(aHelp,{{"Informe a matricula."				},	{"Inform the registration."	  		},{"Infome el matricula."					}})	
Aadd(aHelp,{{"Informe o nome."					},	{"Inform the name"         	  		},{"Infome el nombre."   					}})	
Aadd(aHelp,{{"Informe o banco."					},	{"Inform the bank." 		  		},{"Infome el banco."   					}})	
Aadd(aHelp,{{"Informe a agencia."				},	{"Inform the branch." 		  		},{"Infome la agencia."   					}})	
Aadd(aHelp,{{"Informe a conta."					},	{"Inform the account bank."  		},{"Infome el cuenta."   					}})	
Aadd(aHelp,{{"Informe a data de refencia."		},	{"Inform the reference date."  		},{"Infome la fecha de referencia."  		}})	
Aadd(aHelp,{{"Informe a situacao."				},	{"Inform the situations."     		},{"Infome la situacione."   				}})	
Aadd(aHelp,{{"Informe a categorias."			},	{"Inform the categories"	  		},{"Infome la categorie."   				}})	
Aadd(aHelp,{{"Date de credito."					},	{"Inform the credits date."	  		},{"Informe le fecha del credito."			}})	
Aadd(aHelp,{{"Tabela de creditos."				},	{"Table credits.           "  		},{"Tabla de tipos de creditacion" 		}})	
Aadd(aHelp,{{"Informe a semana."				},	{"Inform the weeek.       "  		},{"Informe la semana."				 		}})	
Aadd(aHelp,{{"Informe num. parc. 13o. salario."	},	{"Inform the num instal.13th Sal."	},{"Informe lo num. cuota aguinaldo."		}})	
Aadd(aHelp,{{"Informe o cod. da emp. (Cofac) ."	},	{"Inform the Cofac code.         "	},{"Informe lo cod. de la empresa (Cofac)."	}})	
Aadd(aHelp,{{"Informe o tipo da conta.        "	},	{"Inform the account type.       "	},{"Informe lo tipo de la cuenta.  ."		}})	
Aadd(aHelp,{{"Inclui semana branco.           "	},	{"Inclui Semana blanco.          "	},{"Include white week.  ."		}})	

PutSx1(cPerg, "01","Filial de          		","De sucursal              ","From branch        	","mv_ch1","C",02,0,0,"G","NaoVazio"  	, "SM0",""," ","mv_par01"," "," "," ","","","","","","","","","","","",""," ",aHelp[1][1],aHelp[1][2],aHelp[1][3])
PutSx1(cPerg, "02","Filial ate         		","A sucursal               ","To branch          	","mv_ch2","C",02,0,0,"G","NaoVazio"  	, "SM0",""," ","mv_par02"," "," "," ","","","","","","","","","","","",""," ",aHelp[1][1],aHelp[1][2],aHelp[1][3])
PutSx1(cPerg, "03","Centro de Custo de 		","De centro costo          ","From cost center   	","mv_ch3","C",09,0,0,"G","NaoVazio"  	, "SI3",""," ","mv_par03"," "," "," ","","","","","","","","","","","",""," ",aHelp[2][1],aHelp[2][2],aHelp[2][3])
PutSx1(cPerg, "04","Centro de Custo ate 	","A centro costo           ","To cost center     	","mv_ch4","C",09,0,0,"G","NaoVazio"  	, "SI3",""," ","mv_par04"," "," "," ","","","","","","","","","","","",""," ",aHelp[2][1],aHelp[2][2],aHelp[2][3])
PutSx1(cPerg, "05","Matricula de       		","De matricula             ","From registration  	","mv_ch5","C",06,0,0,"G","NaoVazio"  	, "SRA",""," ","mv_par05"," "," "," ","","","","","","","","","","","",""," ",aHelp[3][1],aHelp[3][2],aHelp[3][3])
PutSx1(cPerg, "06","Matricula ate      		","A matricula              ","To registration    	","mv_ch6","C",06,0,0,"G","NaoVazio"  	, "SRA",""," ","mv_par06"," "," "," ","","","","","","","","","","","",""," ",aHelp[3][1],aHelp[3][2],aHelp[3][3])
PutSx1(cPerg, "07","Nome de           		","De nombre                ","From name          	","mv_ch7","C",30,0,0,"G","        "  	, "   ",""," ","mv_par07"," "," "," ","","","","","","","","","","","",""," ",aHelp[4][1],aHelp[4][2],aHelp[4][3])
PutSx1(cPerg, "08","Nome Ate           		","A nombre                 ","To name            	","mv_ch8","C",30,0,0,"G","        "  	, "   ",""," ","mv_par08"," "," "," ","","","","","","","","","","","",""," ",aHelp[4][1],aHelp[4][2],aHelp[4][3])
PutSx1(cPerg, "09","Banco		      		","Banco                    ","Bank 	   			","mv_ch9","C",08,0,0,"G","        "	, "SA6","","S","mv_par09","","","","","","","","","","","","","","","","",aHelp[5][1],aHelp[5][2],aHelp[5][3])
PutSx1(cPerg, "10","Agencia      			","Agencia                  ","Branch 	   			","mv_cha","C",08,0,0,"G","        "	, "   ","","S","mv_par10","","","","","","","","","","","","","","","","",aHelp[6][1],aHelp[6][2],aHelp[6][3])
PutSx1(cPerg, "11","Conta bancaria    		","Cuenta bancaria          ","Bank account 	   	","mv_chb","C",08,0,0,"G","        "	, "   ","","S","mv_par11","","","","","","","","","","","","","","","","",aHelp[7][1],aHelp[7][2],aHelp[7][3])
PutSx1(cPerg, "12","Data de  referencia		","Fecha de referencia      ","Referance date   	","mv_chc","D",08,0,0,"G","NaoVazio"	, "   ",""," ","mv_par12","","","","","","","","","","","","","","","","",aHelp[8][1],aHelp[8][2],aHelp[8][3])
PutSx1(cPerg, "13","Situacoes          		","Situaciones              ","Situations         	","mv_chd","C",05,0,0,"G","fSituacao" 	, "   ",""," ","mv_par13"," "," "," ","","","","","","","","","","","",""," ",aHelp[9][1],aHelp[9][2],aHelp[9][3])
PutSx1(cPerg, "14","Categorias         		","Categorias               ","Categories         	","mv_che","C",10,0,0,"G","fCategoria"	, "   ",""," ","mv_par14"," "," "," ","","","","","","","","","","","",""," ",aHelp[10][1],aHelp[10][2],aHelp[10][3])
PutSx1(cPerg, "15","Data do credito    		","Fecha del credito        ","Date of credits    	","mv_chf","D",08,0,0,"G","NaoVazio"  	, "   ",""," ","mv_par15"," "," "," ","","","","","","","","","","","",""," ",aHelp[11][1],aHelp[11][2],aHelp[11][3])
PutSx1(cPerg, "16","Tipo de creditos   		","Tipos de creditacion    ","Credits type       	","mv_chg","C",18,0,0,"G","fTipoAcred()","   ",""," ","mv_par16"," "," "," ","","","","","","","","","","","",""," ",aHelp[12][1],aHelp[12][2],aHelp[12][3])
PutSx1(cPerg, "17","Numero da Semana   		","Num de la Semana         ","Week Number          ","mv_chh","C",02,0,0,"G","           ","   ",""," ","mv_par17","","","","","","","","","","","","","","","","",aHelp[13][1],aHelp[13][2],aHelp[13][3])
PutSx1(cPerg, "18","Num. Parc. 13o. Salario ","Num. cuota aguinaldo     ","Num Instal.13th Sal  ","mv_chi","N",01,0,0,"C","            ","   ",""," ","mv_par18","1o.Parc","1a. Cuota","1st Instal","","2o.Parc","2a. Cuota","2st Instal","","","","","","","","","",aHelp[14][1],aHelp[14][2],aHelp[14][3])
PutSx1(cPerg, "19","Cod. empresa (Cofac)    ","Cod. empresa (Cofac)     ","Cofac code			","mv_chj","C",10,0,0,"G","            ","   ","","S","mv_par19","","","","","","","","","","","","","","","","",aHelp[15][1],aHelp[15][2],aHelp[15][3])
PutSx1(cPerg, "20","Tipo da Conta           ","Tipo de la cuenta         ","Accout type          ","mv_chk","N",01,0,0,"C","          ","   ","","S","mv_par20","1-Conta poupanca","1-Caja de ahorros","1-Savings account","","2-Conta Corrente","2-Cuenta Corriente","2-Current account","3-Conta conjunta","3-Cuenta familia","3-Joint account","4-Poupanca em U$","4-Caj.ahor. U$","4-Sav account U$","5-Conta Cor.U$","5-Cuen Cor. U$","5-Cur account U$",aHelp[16][1],aHelp[16][2],aHelp[16][3])
PutSx1(cPerg, "21","Inclui semana branco    ","Inclui Semana blanco 	","Include white week  ","mv_chi","N",01,0,0,"C","            ","   ",""," ","mv_par18","Sim","Sy","Yes","","Nao","No","No","","","","","","","","","",aHelp[16][1],aHelp[16][2],aHelp[16][3])

RestArea(aArea)

Return .T.
