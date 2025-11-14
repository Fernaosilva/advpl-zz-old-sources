#INCLUDE "finr014.ch"
#INCLUDE "PROTHEUS.CH"   
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINR014   º Autor ³Paulo Augusto       º Data ³  20/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa para imprimir os comprovantes de entrega do talao º±±
±±º          ³ de recibo para o Cobrador                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function FINR014()
 
Local oReport

If cPaisLoc == "BRA"
	//"Nao Disponivel"###"Este relatorio so esta disponivel para outros países."###"Ok"
	Aviso( STR0014, STR0015, {"Ok"} ) 
Else	
	If FindFunction("TRepInUse") .And. TRepInUse()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Interface de impressao                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport	:= ReportDef()
		oReport:PrintDialog()
	Else
		FINR014R3()
	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³Paulo Augusto          ³ Data ³28/06/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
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
Local oReport,oSection1,oSection2
Local cReport := "FINR014"
Local cTitulo := OemToAnsi(STR0003) 
Local cDescri := OemToAnsi(STR0001)+" "+OemToAnsi(STR0002)


Pergunte( "FIR014" , .F. )
                   
oReport  := TReport():New( cReport, cTitulo, "FIR014" , { |oReport| ReportPrint( oReport, "SAQ" ) }, cDescri )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a 1a. secao do relatorio Valores nas Moedas   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1 := TRSection():New( oReport,STR0012 , {"SAQ"} )//"Cobradores"	

TRCell():New( oSection1, "AQ_COD" ,"SAQ" ,/*X3Titulo*/  ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{code-block de impressao}*/)
TRCell():New( oSection1, "AQ_NOME","SAQ" ,/*X3Titulo*/ ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{code-block de impressao}*/)	


 
oSection2 := TRSection():New( oSection1, STR0013 , {"SEY"} )//"Taloes"

 
TRCell():New( oSection2, "TALAO" 	    ,   	, STR0010  ,/*Picture*/,3,/*lPixel*/,{|| 1})
TRCell():New( oSection2, "EY_COBRAD" 	,"SEY"	, /*X3Titulo*/  ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||code-block de impressao}*/)	
TRCell():New( oSection2, "EY_TALAO" 	,"SEY"	, /*X3Titulo*/  ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao}*/)	
TRCell():New( oSection2, "EY_DATA"   	,"SEY"	, /*X3Titulo()*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||code-block de impressao }*/)	
TRCell():New( oSection2, "TIPO"      	,		, /*X3Titulo()*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{||  If (EY_TIPOREC="1",STR0008,STR0009) })	
TRCell():New( oSection2, "EY_SERIE"		,"SEY" 	, /*X3Titulo()*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oSection2, "EY_RECINI" 	,"SEY" 	, /*X3Titulo()*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oSection2, "EY_RECFIN" 	,"SEY" 	, /*X3Titulo()*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oSection2, "EY_RECPEND" 	,"SEY" 	, /*X3Titulo()*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
  
Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor  ³Paulo Augusto       º Data ³  27/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Query de impressao do relatorio                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportPrint( oReport )
Local oSection1 := oReport:Section(1)
Local oSection2  := oSection1:Section(1)
Local cAlias := GetNextAlias()
Local oBreak1

#IFDEF TOP


MakeSqlExpr("FIR014")
oSection1:BeginQuery()
 	BeginSql alias cAlias
		SELECT EY_COBRAD,EY_STATUS,EY_RECPEND,EY_TALAO, EY_DATA ,EY_TIPOREC,EY_SERIE,EY_RECINI,EY_RECFIN,EY_RECPEND,AQ_COD,AQ_NOME 	FROM %table:SAQ% SAQ, %table:SEY% SEY
		WHERE	SAQ.AQ_FILIAL = %xfilial:SAQ%  AND
				SAQ.AQ_COD  >= %Exp:mv_par01% AND 
				SAQ.AQ_COD <= %Exp:mv_par02% AND
				SAQ.AQ_FILIAL = %xfilial:SAQ%  AND
				SAQ.AQ_COD = SEY.EY_COBRAD  AND
				SAQ.%notDel% AND
				SEY.EY_STATUS <>'2' AND 
				SEY.EY_RECPEND > 0 AND
				SEY.%notDel% 
				
		ORDER BY AQ_COD,EY_DATA 
  	EndSql

	
	oSection2:SetParentQuery()
	oSection2:SetParentFilter({|cParam| (cAlias)->EY_COBRAD == cParam},{|| (cAlias)->AQ_COD})

oSection1:EndQuery()

#ELSE

	TRPosition():New(oSection1,"SEY",1,{|| xFilial("SEY")+SAQ->AQ_COD})
	oSection1:SetLineCondition({|| SEY->EY_COBRAD >= MV_PAR01 .And. SEY->EY_COBRAD <= MV_PAR02 .And.;
									SEY->EY_STATUS <>"2" .And. SEY->EY_RECPEND > 0 })

	oSection2:SetRelation({|| xFilial("SEY")+SAQ->AQ_COD},"SEY",1,.T.)

	oSection2:SetLineCondition({|| SEY->EY_COBRAD >= MV_PAR01 .And. SEY->EY_COBRAD <= MV_PAR02 .And.;
									SEY->EY_STATUS <>"2" .And. SEY->EY_RECPEND > 0 })

	oSection2:SetParentFilter({|cParam| SEY->EY_COBRAD == cParam },{||SAQ->AQ_COD})

#ENDIF
 
oBreak1 := TRBreak():New( oSection1,oSection1:Cell("AQ_COD") ,STR0010)


TRFunction():New(oSection2:Cell("EY_RECPEND")	, , "SUM"  , oBreak1, , , , .F. ,  )
TRFunction():New(oSection2:Cell("TALAO")	, , "COUNT", oBreak1, , , , .F. ,  )

oSection1:Print()

Return Nil


Function FINR014R3()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1 		:= STR0001 //"Este programa tem como objetivo"
Local cDesc2 		:= STR0002 //"imprimir a qtd. de recibos pendentes"
Local cDesc3  		:= ""
Local aOrd 			:= {} 
Local cPerg			:="FIR014"
Private titulo 		:= STR0003 //"Relatorio de quantidade de Recibos Pendentes por Cobrador"
Private tamanho	:= "P"
Private nomeprog	:= "FINR014"
Private nTipo		:= 15
Private aReturn	:= { STR0004, 1,STR0005, 2, 2, 1, "", 1}    //"Zebrado"###"Administracao"
Private nLastKey	:= 0
Private wnrel		:= "FINR014" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString	:= "SAQ"
Private cCabec1	:= STR0006 //"Talao      DATA       TIPO          Numero Inicial   Numero Final      Qtd.Pend"
//						    12345678901234567890123456789012345678901234567890123456789012345678901234567890
//                             1         2         3         4         5         6         7         8   
Private cCabec2 	:= " "
Private nLin 		:=0
Private lPrim 		:=.t.
Private m_pag :=1
Private cTitCod	:= RTrim(RetTitle("AQ_COD"))  //Retorna o titulo do campo
Private cTitCob	:= RTrim(RetTitle("AQ_NOME"))
Private cAlias:=""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte(cperg,.f.)
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| f014Imp()},Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³f013Imp   º Autor ³ Paulo Augusto      º Data ³  20/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao de impressao do relatorio                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINR013                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function f014Imp()  
Local nTalao:= 0
Local nQtdPend:=0
Local cQuery :=""  
Local nLoop := 0

nLin:=61
cQuery:=""
nLoop:=0

#IFDEF TOP
	dbSelectArea("SEY")
	aStru := SEY->(dbStruct())
				
	cQuery := "SELECT * FROM " + RetSQLname("SEY")
	cQuery += " WHERE D_E_L_E_T_ <> '*'"
	cQuery += " AND EY_FILIAL  = '"  + xFilial("SEY") + "'"
	cQuery += " AND EY_COBRAD BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "'"
	cQuery += " AND EY_STATUS <> '2' AND EY_RECPEND >0"
	cQuery += " ORDER BY EY_COBRAD, EY_DATA"   
	cQuery := ChangeQuery(cQuery)
				
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)

	For nLoop := 1 to Len(aStru)                                                                 
		If aStru[nLoop,2] <> "C"
			TCSetField("TRB", aStru[nLoop,1], aStru[nLoop,2],;
			aStru[nLoop,3], aStru[nLoop,4])
		Endif
	Next
   cAlias:="TRB"
	dbSelectArea(cAlias)
#ELSE
	
	dbSelectArea("SEY") 
	cArqTrab	:= Criatrab(NIL,.F.)
	cFiltro		:= 'EY_FILIAL == "'+xFilial("SEY")+'" .AND. '
	cFiltro		+= 'EY_COBRAD >= "'+mv_par01+'" .AND. EY_COBRAD <= "'+mv_par02+'" .AND. '
	cFiltro		+= 'EY_STATUS<>"2" .and. EY_RECPEND >0'
	cIndice		:= 'EY_COBRAD+DTOS(EY_DATA)+EY_RECINI'

	IndRegua("SEY",cArqTrab,cIndice,,cFiltro,STR0007)   //"Selecionando Registros..."
	dbCommit()
	nIndex		:= RetIndex("SEY")
	cAlias:="SEY"
	dbSelectArea(cAlias)
	dbSetIndex(cArqTrab+OrdBagExt())
	dbSetOrder(nIndex+1)
	dbGoTop()
#ENDIF

While !EOF() 
	If nLastKey == 27
     	Return
	Endif
	cCobrad:=EY_COBRAD
	SAQ->(dbSetOrder(1))
	SAQ->(DbSeek(xfilial("SAQ") + cCobrad))
	cNome		:=	SAQ->AQ_NOME 
	cEnd		:=	SAQ->AQ_END
	cCGC		:=	SAQ->AQ_CGC
	cCobrad 	:=	SAQ->AQ_COD
	If nLin >55
		nLin:=Cabec(titulo,cCabec1,cCabec2,nomeprog,tamanho,ntipo)
		nLin:=nLin +1
	EndIf
	@nLin,01 PSAY cTitCod + " : " + cCobrad + "  " + cTitCob + " : " + cNome
	nLin:= nLin +2
		
	While !EOF() .and. EY_COBRAD == cCobrad
		If nLastKey == 27
  	 		Return
		Endif
		
		If nLin >55
			nLin:=Cabec(titulo,cCabec1,cCabec2,nomeprog,tamanho,ntipo)
			nLin:=nLin +1
			@nLin,01 PSAY cTitCod + " : " + cCobrad + "  " + cTitCob + " : " + cNome
			nLin:= nLin +2
		EndIf
		@nLin,01 PSAY EY_TALAO
		@nLin,08 PSAY EY_DATA
		@nLin,20 PSAY If (EY_TIPOREC="1",STR0008,STR0009) //"OFICIAL"###"PROVISORIO"
		If !Empty(EY_SERIE)
			@nLin,32 PSAY EY_SERIE + " - "
		Endif
		@nLin,38 PSAY EY_RECINI
		@nLin,55 PSAY EY_RECFIN
		@nLin,72 PSAY EY_RECPEND	
	  	nTalao	:=	nTalao +1
	   nQtdPend	:=	nQtdPend+EY_RECPEND	
	   nLin		:=	nLin+1
	   dbSelectArea(cAlias)
	   dbSkip()
	Enddo 
	
	If nQtdPend >0
		If nLin >55
	 		nLin:=Cabec(titulo,cCabec1,cCabec2,nomeprog,tamanho,ntipo)
			nLin:=nLin +1
			@nLin,01 PSAY cTitCod + " : " + cCobrad + "  " + cTitCob + " : " + cNome
			nLin:= nLin +2
		EndIf
		@nLin,01 PSAY STR0010+":"+Alltrim(STR(ntalao)) //"QTD de Taloes : "
		nLin:=nLin+1
		@nLin,01 PSAY STR0011+":"+Alltrim(STR(nQtdPend)) //"QTD de Recibos Pendentes: "
		nLin:=nLin+1
		@ nLin, 00  PSAY __PrtThinLine()
		nLin:=nLin+1
	EndIf
	nTalao:= 0
  	nQtdPend:=0 
  	
Enddo	

dbSelectArea(cAlias)
dbCloseArea()
#IFDEF TOP
	ChkFile(cAlias)
#ELSE
	Ferase(cArqTrab+OrdBagExt())
#ENDIF



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return
