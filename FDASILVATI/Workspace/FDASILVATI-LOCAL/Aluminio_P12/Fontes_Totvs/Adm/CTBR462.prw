#INCLUDE "CTBR462.ch"
#Include "PROTHEUS.Ch"     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTBR462  ³ Autor ³Roberto Rogério Mezzalira ³ Data ³ 24.12.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 1- "PROVEEDORES (CUENTA 42)"                                  ³±±
±±³          ³ 2- "CUENTAS POR PAGAR DIVERSAS (CUENTA 46)"                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTBR462(nOpca)                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Generico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpca 4- Demonstrativo - Contas de Proveedores (CUENTA 42)    ³±±
±±³          ³ nOpca 5- Demonstrativo - Contas diversas por pagar (CUENTA 46) ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ctbr462(nOpca,cCta)
Local CREPORT	:= ""
Local CTITULO	:= ""
Local CDESC		:= ""
Local cPerg		:= "CTR461"			  
Local cPicture	:= ""
Local aCtbMoeda	:= {}
Local lRet		:= .T.

Private aSelFil		:= {}
Private oReport
Private cConta1		:= ""
Private cConta2		:= ""

If Empty(cCta)  
	MsgAlert("Acceso Indebido", "CTBR462")
	Return .F.
EndIf                      
cCONTA1 := cCta
cCONTA2 := cCONTA1 + "zzz"

If CT1->(DbSeek(xFilial("CT1") + cConta1))
	CTITULO := STR0001 //"Livros de inventarios e balanços"
	CDESC := STR0002 + " " + cConta1 + " " + Lower(Alltrim(CT1->CT1_DESC01)) //"Detalhes do Saldo da Conta"
	CREPORT := STR0001 //"Livros de inventarios e balanços"
Endif

/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CtDelSx1 -> Diminuiu a qtd de perguntas para PERU em relacao ao ATUSX .³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/

CtDelSx1("CTR462") // Foi diminuído a qtd de perguntas para PERU .
//CtDelSx1("CTR461",4) // Foi diminuído a qtd de perguntas para PERU .
//CtAjustSx1("CTR461") // CtAjustSx1("CTR463")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01  	      	   Data Inicial                          ³
//³ mv_par02               Data Final                            ³
//³ mv_par03               Moeda?                                ³
//| mv_par04               Seleciona Filiais?					 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !Pergunte( cperg , .T. )
	lRet := .F.
EndIf

IF lRet
 	// seta a moeda
 	aCtbMoeda	:= CtbMoeda(mv_par03)
 	If Empty(aCtbMoeda[1])
 		Help(" ",1,"NOMOEDA")
 		lRet := .F.
 	EndIf	
Endif

If lRet .And. mv_par04 == 1 .And. Len( aSelFil ) <= 0 //SELECIONA FILIAIS
	aSelFil := AdmGetFil()
	If Len( aSelFil ) <= 0
		lRet := .F.
	EndIf
Else
	aSelFil := {cFilAnt} 
EndIf 
	
If !lRet	
	Set Filter To
	Return
EndIf

cMascara := GetMv("MV_MASCARA") 

cPicture := Ctb461Pic(aCtbMoeda[5])

aRelatorio := {{.06,.38,.21,.22,.21,.19,.19},{},{},{},{}}	//tamanho das celulas,detalhe,total,cabec1,cabec2
/* Linha de detalhe */
Aadd(aRelatorio[2],Nil)
Aadd(aRelatorio[2],{"CODIGO",,"LEFT",,"14"})
Aadd(aRelatorio[2],{"DENOM",,"LEFT",,"14"})
Aadd(aRelatorio[2],{"ENTID",,"CENTER",,"14"})
Aadd(aRelatorio[2],{"CONTA",,"LEFT",,"14"})
Aadd(aRelatorio[2],{"MOEDA",,"CENTER",,"14"})
Aadd(aRelatorio[2],{"DEBITO",cPicture,"CENTER",,"134"}) 
Aadd(aRelatorio[2],{"CREDITO",cPicture,"CENTER",,"34"})
/* Linha de total */
Aadd(aRelatorio[3],Nil)
Aadd(aRelatorio[3],{"TOTFIL1",,"CENTER",,""})
Aadd(aRelatorio[3],{"TOTFIL2",,"CENTER",,""})
Aadd(aRelatorio[3],{"TOTFIL3",,"CENTER",,""})
Aadd(aRelatorio[3],{"TOTFIL4",,"RIGHT",{|| ""},""})
Aadd(aRelatorio[3],{"TOTFIL5",,"CENTER",{|| STR0003},""}) //"Totais" 
Aadd(aRelatorio[3],{"TOTDB",cPicture,"CENTER",,"134"}) 
Aadd(aRelatorio[3],{"TOTCR",cPicture,"CENTER",,"34"})  
/* Linha de cabecalho 1 */ 
Aadd(aRelatorio[4],Nil)
Aadd(aRelatorio[4],{"CABFIL1",,"CENTER",,"124"})
Aadd(aRelatorio[4],{"CABFIL2","","CENTER",{|| STR0004},"24"}) //"Conta"
Aadd(aRelatorio[4],{"CABFIL3",,"CENTER",,"124"})
Aadd(aRelatorio[4],{"CABCTA",,"LEFT",{|| STR0005},"24"}) //"Referencia"
Aadd(aRelatorio[4],{"CABFIL4",,"CENTER",,"24"})
Aadd(aRelatorio[4],{"CABVLR1",,"RIGHT",{|| STR0006},"124"}) //"Saldo"
Aadd(aRelatorio[4],{"CABVLR2",,"LEFT",,"234"})
/* Cabecalho 2 */
Aadd(aRelatorio[5],Nil)
Aadd(aRelatorio[5],{"CABTIPO",,"CENTER",{|| STR0007},"14"}) //"Código"
Aadd(aRelatorio[5],{"CABNUM",,"CENTER",{|| STR0008},"14"}) //"Denominação"
Aadd(aRelatorio[5],{"CABNOM",,"CENTER",{|| STR0009},"14"}) //"Entidade"
Aadd(aRelatorio[5],{"CABDOC",,"CENTER",{|| STR0004 },"14"})	//"Conta"
Aadd(aRelatorio[5],{"CABDAT",,"CENTER",{|| STR0010},"14"}) //"Moeda"
Aadd(aRelatorio[5],{"CABVAL1",,"CENTER",{|| STR0011},"134"}) //"Devedor"
Aadd(aRelatorio[5],{"CABVAL2",,"CENTER",{|| STR0012},"34"}) //"Credor"
/**/
oReport := CTB461Def(CREPORT,CTITULO,CPERG,CDESC) 
oReport:SetAction({|oReport| ReportPrint(oReport)})

IF Valtype( oReport ) == 'O'
	If !Empty( oReport:uParam )
		Pergunte( oReport:uParam, .F. )
	EndIf	
	oReport:PrintDialog()      
Endif

oReport := Nil

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³ Roberto Rogério Mezzalira ³ Data ³ 30/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime o relatorio definido pelo usuario de acordo com as       ³±±
±±³          ³secoes/celulas criadas na funcao ReportDef definida acima.       ³±±
±±³          ³Nesta funcao deve ser criada a query das secoes se SQL ou        ³±±
±±³          ³definido o relacionamento e filtros das tabelas em CodeBase.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportPrint(oReport)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³EXPO1: Objeto do relatório                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local cPerg	   		:= "CTR461" // !! NAO SERA' USADO O CTR463!
Local oSection1 	:= oReport:Section(1)
Local lImpLivro		:=.t.
Local lImpTermos	:=.f.
Local i				:= 0
Local nPos			:= 0
Local nMaxLin		:= 55
Local lSalLin 		:= .F. // IIF(mv_par13==1,.T.,.F.)
Local lResetPag		:= .T.
Local m_pag			:= 1 // controle de numeração de pagina
Local l1StQb		:= .T.
Local nPagIni		:= 1
Local nPagFim		:= 99999
Local nReinicia		:= 1
Local nBloco		:= 0
Local nBlCount		:= 1
Local nPaginas      := 999999
Local nToDiaD		:= 0
Local nToMesC		:= 0
Local nToMesD		:= 0
Local nK			:= 0
Local nSaldoDb		:= 0
Local nSaldoCr		:= 0
Local cFilOld	    := cFilAnt
Local aArea			:= GetArea()
Local aAreaSA6		:= SA6->(GetArea())
Local aAreaSM0		:= SM0->(GetArea())
Local aCtas10		:= {}                  
Local titulo		:= ""


Public lPrintZero	:= .T. // Iif(mv_par12 == 1,.T.,.F.)

SA6->(DbSetOrder(3))


CTB461Dim(oReport)

For nK := 1 to Len(aSelFil)
	cFilAnt := aSelFil[nK]
	SM0->(DbSeek(cEmpAnt+cFilAnt))
	nToDiaD		:= 0
	nToMesC		:= 0
	nToMesD		:= 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| titulo do relatorio                                          |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If CT1->(DbSeek(xFilial("CT1") + cConta1))
		titulo := STR0002 + " " + cConta1 + " " + Lower(Alltrim(CT1->CT1_DESC01))
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| cabeçalho do relatorio                                       |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:SetCustomText( {|| CTB461CabL(oReport,titulo,MV_PAR01,MV_PAR02,(MV_PAR04 == 1))} )
	
	cAliasqry := GetNextAlias()
	IF Select( cAliasqry ) > 0
		dbSelectArea( cAliasqry )
		dbCloseArea()
	EndIf   

	BeginSql alias cAliasqry
			SELECT CT2_MOEDLC,CT2_DEBITO,CT2_CREDIT,CT2_VALOR,CT2_EC05DB,CT2_EC05CR
			FROM %table:CT2% CT2
			WHERE CT2.%notDel% AND
			CT2_FILIAL = (%exp:XFILIAL('CT2')%) AND
			CT2_TPSALD = '1' AND
			CT2_MOEDLC = (%exp:MV_PAR03%) AND
			(substring(CT2_DEBITO,1,2) = '10' OR substring(CT2_CREDIT,1,2) = '10') AND
			CT2_DATA BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%)
   	EndSql  
	DBGOTOP()             
	DBSelectArea(cAliasqry)
			
	oREPORT:SETMETER(RECCOUNT())
	aCtas10  := {}
		
	DO WHILE (cAliasqry)->(!Eof())
		
		IF oREPORT:CANCEL()
			EXIT
			aCtas10 := {}
		ENDIF
		
		If Substr((cAliasqry)->CT2_DEBITO,1,2) == '10'
			nPos := Ascan(aCtas10,{|cta| cta[1] == (cAliasqry)->CT2_DEBITO .And. cta[2] == (cAliasqry)->CT2_EC05DB})
			If nPos == 0
				Aadd(aCtas10,{(cAliasqry)->CT2_DEBITO,(cAliasqry)->CT2_EC05DB,(cAliasqry)->CT2_EC05CR,0,0,"","","",""})
				nPos := Len(aCtas10)
				//nome da conta
				CT1->(DbSeek(xFilial("CT1") + (cAliasqry)->CT2_DEBITO))
				aCtas10[nPos,7] := Lower(Alltrim(CT1->CT1_DESC01))
				//verificando o codigo da entidade financeira
				If !Empty((cAliasqry)->CT2_EC05DB)
					SA6->(DbSeek(xFilial("SA6")))
					ACHOU:= .F.
					While /* !ACHOU .Or.*/ SA6->(!Eof())
						If (xfilial("SA6")+(cAliasqry)->CT2_EC05DB) == (SA6->A6_FILIAL)+(SA6->A6_EC05DB)								
							aCtas10[nPos,6] := If(SA6->A6_MOEDA > 0,StrZero(SA6->A6_MOEDA,2),"01")
							aCtas10[nPos,8] := SA6->A6_CLASENT
							aCtas10[nPos,9] := SA6->A6_NUMCON		
														
							//ACHOU:= .T.
						EndIf
							SA6->(DBSKIP())	
	                EndDo
				Endif
			Endif
			aCtas10[nPos,4] += (cAliasqry)->CT2_VALOR
			
		Endif
		
		If Substr((cAliasqry)->CT2_CREDIT,1,2) == '10'
			nPos := Ascan(aCtas10,{|cta| cta[1] == (cAliasqry)->CT2_CREDIT .And. cta[3] == (cAliasqry)->CT2_EC05CR})
			If nPos == 0
				Aadd(aCtas10,{(cAliasqry)->CT2_CREDIT,(cAliasqry)->CT2_EC05DB,(cAliasqry)->CT2_EC05CR,0,0,"","","",""})
				nPos := Len(aCtas10)
				//nome da conta
				CT1->(DbSeek(xFilial("CT1") + (cAliasqry)->CT2_CREDIT))
				aCtas10[nPos,7] := Lower(Alltrim(CT1->CT1_DESC01))
				//verificando o codigo da entidade financeira
				If !Empty((cAliasqry)->CT2_EC05CR)
					SA6->(DbSeek(xFilial("SA6")))
					ACHOU:= .F.
					While  !ACHOU .Or. SA6->(!Eof())
						If (xfilial("SA6")+(cAliasqry)->CT2_EC05CR) == (SA6->A6_FILIAL)+(SA6->A6_EC05CR)								
							aCtas10[nPos,6] := If(SA6->A6_MOEDA > 0,StrZero(SA6->A6_MOEDA,2),"01")
							aCtas10[nPos,8] := SA6->A6_CLASENT
							aCtas10[nPos,9] := SA6->A6_NUMCON		
														
							ACHOU:= .T.
						EndIf
							SA6->(DBSKIP())	
	                EndDo                             					
				Endif
			Endif
			aCtas10[nPos,5] += (cAliasqry)->CT2_VALOR
		Endif
		
		
		DBSELECTAREA(cAliasqry)
		DBSKIP()
										
		oREPORT:INCMETER()
		
	ENDDO
	
	oREPORT:SETMETER(Len(aCtas10))
	nSaldoDb := 0
	nSaldoCr := 0
	nPos := 0
	DO WHILE nPos < Len(aCtas10)
		
		nPos++
		IF oREPORT:CANCEL()
			EXIT
		ENDIF
		
		oSECTION1:INIT()
		
		oSection1:Cell("CODIGO"  ):SetBlock( { || aCtas10[nPos,1]} ) 
		oSection1:Cell("DENOM"   ):SetBlock( { || aCtas10[nPos,7]} )
		oSection1:Cell("ENTID"   ):SetBlock( { || aCtas10[nPos,8]} )
		oSection1:Cell("CONTA"   ):SetBlock( { || aCtas10[nPos,9]} )
		oSection1:Cell("MOEDA"   ):SetBlock( { || aCtas10[nPos,6]} )
		oSection1:Cell("DEBITO"  ):SetBlock( { || aCtas10[nPos,4]} )
		oSection1:Cell("CREDITO" ):SetBlock( { || aCtas10[nPos,5]} )
		
		oSECTION1:PRINTLINE()
		nSaldoDb += aCtas10[nPos,4]
		nSaldoCr += aCtas10[nPos,5]
		
		DBSELECTAREA(cAliasqry)
		DBSKIP()
		
		oREPORT:INCMETER()
		
	ENDDO
			
	CTB461Tot({{"TOTDB",nSaldoDb},{"TOTCR",nSaldoCr}})
	oReport:EndPage()
	oReport:SetPageNumber(1)
	
Next nK

If cPaisloc == "PER"
	If MV_PAR05 == 1           
		IF MSGYESNO(STR0016)   			
			Processa({|| GerArq(AllTrim(MV_PAR06),aCtas10)},,STR0017)
		Endif   
	EndIf
EndIf	

cFilAnt := cFilOld
RestArea(aAreaSM0)
RestArea(aAreaSA6)
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtDelSx1  ºAutor  ³Microsiga           º Data ³  04/15/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Excluir perguntas do SX1 se for acima da quantidade -nQtd1 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ cPERGSX1( cx1_grupo , nQtd1)                               º±±
±±º          ³ cx1_grupo -> Código da Pergunta no SX1                     º±±
±±º          ³ nQtd1 ->  nova quantidade de perguntas                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtDelSx1(cPERGSX1,nQtd1)
Local aArea1 := Getarea()

Default nQtd1	:= 0

cPERGSX1	:= UPPER(ALLTRIM(cPERGSX1))
DBSELECTAREA("SX1")
DBSETORDER1(1)
If dbSeek( cPERGSX1 )
   nREG:= SX1->(RECNO())
   COUNT TO nI1 WHILE (UPPER(ALLTRIM(SX1->X1_GRUPO)) == cPERGSX1) .AND. SX1->(!EOF())
   IF nI1 <> 0 .AND. nI1 > nQtd1 
      DBGOTO(nREG)
		Do While SX1->(!EOF()) .And. (UPPER(ALLTRIM(SX1->X1_GRUPO)) == cPERGSX1)
			RecLock("SX1",.F.)
			SX1->(DbDelete())
			SX1->(MsUnlock())
			SX1->(dbSkip())
		EndDo
	Endif	
EndIf
RestArea(aArea1)		
return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao     ³ GerArq   ³ Autor ³                     ³ Data ³ 03.05.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao  ³ 3.2 LIBRO DE INVENTARIOS Y BALANCES       .                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cDir - Diretorio de criacao do arquivo.                    ³±±
±±³            ³ cArq - Nome do arquivo com extensao do arquivo.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno    ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Fiscal Peru                  - Arquivo Magnetico           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GerArq(cDir,aCtas10)

Local nHdl    := 0
Local cLin    := ""
Local cSep    := "|"
Local nCont   := 0
Local cArq    := ""
Local nPos    := 0

FOR nCont:=LEN(ALLTRIM(cDir)) TO 1 STEP -1
	IF SUBSTR(cDir,nCont,1)=='\'
		cDir:=Substr(cDir,1,nCont)
		EXIT
	ENDIF	
NEXT

cArq += "LE"                                  // Fixo  'LE'
cArq +=  AllTrim(SM0->M0_CGC)                 // Ruc
cArq +=  AllTrim(Str(Year(MV_PAR02)))         // Ano
cArq +=  AllTrim(Strzero(Month(MV_PAR02),2))  // Mes
cArq +=  AllTrim(Strzero(Day(MV_PAR02),2))    // Dia
cArq += "030200"                              // Fixo '030200' CONTA10
cArq += "01"                                  // Al 31 de diciembre                       
cArq += "1"
cArq += "1"
cArq += "1"
cArq += "1"
cArq += ".TXT" // Extensao

nHdl := fCreate(cDir+cArq)
If nHdl <= 0
	ApMsgStop(STR0018)
Else
	
	DO WHILE nPos < Len(aCtas10)		
		nPos++
		
		cLin := ""
		
		//01 - Periodo
		cLin += SubStr(DTOS(mv_par02),1,8)
		cLin += cSep
		
		//02 - Código de la cuenta contable desagregado en subcuentas al nivel máximo de dígitos utilizado, según la estructura 5.3
		cLin += AllTrim(aCtas10[nPos,1])
		cLin += cSep		
		
		//03 - Código de la Entidad financiera a la que corresponde la cuenta TABLA 3
		If Empty(AllTrim(aCtas10[nPos,8]))
			cLin += "99"
		Else	
			cLin += AllTrim(aCtas10[nPos,8])
		EndIf
		cLin += cSep		
		
		//04 - Número de la cuenta de la Entidad Financiera
		If AllTrim(aCtas10[nPos,9]) == "99"
			cLin += "-"
		Else
			cLin += AllTrim(aCtas10[nPos,9])
		EndIf
		cLin += cSep		
						
		//05 - Tipo de moneda correspondiente a la cuenta  - TABLA 4 SUNAT
	    SYF->(DbSetOrder(1))
	    If SYF->(Dbseek(xFilial("SYF")+(GetMV("MV_SIMB"+AllTrim(STR(VAL(CT2->CT2_MOEDLC))))))) .And. !Empty(AllTrim(SYF->YF_ISO))			
	    	cLin += AllTrim(SYF->YF_ISO)
		EndIf					   				       
		cLin += cSep 		
				
		//06 - Saldo deudor de la cuenta
		cLin +=	AllTrim(StrTran(Transform(aCtas10[nPos,4],"@E 999999999.99"),",","."))
		cLin += cSep		
		
		//07 - Saldo acreedor de la cuenta
		cLin += AllTrim(StrTran(Transform(aCtas10[nPos,5],"@E 999999999.99"),",","."))
		cLin += cSep		
		
		//08 - Indica el estado de la operación 		
		cLin += "1"
		cLin += cSep
								
		cLin += chr(13)+chr(10)		
		fWrite(nHdl,cLin)
	
	EndDo
	fClose(nHdl)
	MsgAlert(STR0017)
	EndIf

Return Nil
