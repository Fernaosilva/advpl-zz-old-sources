#Include "CTBR165.CH"
#Include "PROTHEUS.Ch"

#DEFINE 	COL_SEPARA1			1
#DEFINE 	COL_CONTA  			2
#DEFINE 	COL_SEPARA2			3
#DEFINE 	COL_DESCRICAO		4
#DEFINE 	COL_SEPARA3			5
#DEFINE 	COL_SALDO_ANT     	6
#DEFINE 	COL_SEPARA4			7
#DEFINE 	COL_VLR_DEBITO    	8
#DEFINE 	COL_SEPARA5			9
#DEFINE 	COL_VLR_CREDITO   	10
#DEFINE 	COL_SEPARA6			11
#DEFINE 	COL_MOVIMENTO 		12
#DEFINE 	COL_SEPARA7			13
#DEFINE 	COL_SALDO_ATU 		14
#DEFINE 	COL_SEPARA8			15



// 17/08/2009 -- Filial com mais de 2 caracteres

//Tradução PTG

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr165	³ Autor ³ Simone Mie Sato   	³ Data ³ 20.05.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Balancete CC ou Item ou Classe de Valor / Entidade Gerencial³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ctbr165()    											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    	 ³ SIGACTB      											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbr165()

Local aSetOfBook
Local aCtbMoeda		:= {}
Local cSayCusto		:= CtbSayApro("CTT")
Local cSayItem		:= CtbSayApro("CTD")
Local cSayClVl		:= CtbSayApro("CTH")
LOCAL cDesc1 		:= STR0001 +  "(" +cSayCusto + "/" +cSayItem+ "/" +cSayClVl+ ")"//"Este programa ira imprimir o Balancete de 1 Entidade    
LOCAL cDesc2 		:= +" / "+STR0021 + STR0002  //"por Entidade Gerencial " "de acordo com os parametros solicitados pelo Usuario"
Local cNomeArq
LOCAL wnrel
LOCAL cString		:= "CT1"
Local titulo 		:= STR0003 + " / "+ STR0021 	//"Balancete de Verificacao Conta / "
Local lRet			:= .T.
Local nDivide		:= 1
Local aPergs 		:= {}
Local cMensagem		:= ""

PRIVATE nLastKey 	:= 0
PRIVATE cPerg	 	:= "CTR165"
PRIVATE aReturn 	:= { STR0015, 1,STR0016, 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE aLinha		:= {}
PRIVATE nomeProg  	:= "CTBR165"
PRIVATE Tamanho		:="M"

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

li 		:= 80
m_pag	:= 1

CTR165SX1()

Pergunte("CTR165",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					  	   	³
//³ mv_par01				// Data Inicial              	       	³
//³ mv_par02				// Data Final                          	³
//³ mv_par03				// Configuracao de Livros			   	³
//³ mv_par04				// Imprime C.Custo/Item/Cl.Valor	   	³
//³ mv_par05				// Da Entidade                         	³
//³ mv_par06				// Ate a Entidade					   	³
//³ mv_par07				// Da Entidade Gerencial               	³
//³ mv_par08				// Ate a Entidade Gerencial			   	³
//³ mv_par09				// Imp.Ent.Gerenc: Sintet/Analit/Ambas	³
//³ mv_par10 				// Saldos Zerados?			     	   	³
//³ mv_par11				// Moeda?          			     	   	³
//³ mv_par12				// Pagina Inicial  		     		   	³
//³ mv_par13				// Imprimir ate o Segmento?			  	³
//³ mv_par14				// Filtra Segmento?					   	³
//³ mv_par15				// Conteudo Inicial Segmento?		   	³
//³ mv_par16				// Conteudo Final Segmento?		       	³
//³ mv_par17				// Conteudo Contido em?				   	³
//³ mv_par18				// Imprime Movimento do Mes            	³
//³ mv_par19				// Pula Pagina                         	³
//³ mv_par20				// Salta linha sintetica ?			    ³
//³ mv_par21				// Imprime valor 0.00    ?			    ³
//³ mv_par22				// Imprimir Codigo? Normal / Reduzido  	³
//³ mv_par23				// Divide por ?                   		³                                                                     
//³ mv_par24 				// Posicao Ant. L/P? Sim / Nao         	³
//³ mv_par25 				// Data Lucros/Perdas?                	³
//³ mv_par26				// Rec./Desp. Anterior Zeradas?			³		
//³ mv_par27				// Grupo Receitas/Despesas?      		³		
//³ mv_par28				// Data de Zeramento Receita/Despesas?	³		
//³ mv_par29				// Filtra Centro de Custo?            	³		
//³ mv_par30				// Do Centro de Custo?                	³		
//³ mv_par31				// Ate o Centro de Custo?             	³		
//³ mv_par32				// Filtra Item?                       	³		
//³ mv_par33				// Do Item?                           	³		
//³ mv_par34				// Ate o Item?                        	³		
//³ mv_par35				// Filtra Classe de Valor?            	³		
//³ mv_par36				// Do Item?                           	³		
//³ mv_par37				// Ate o Item?                        	³		
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel	:= "CTBR165"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,,.F.,"",,Tamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ct040Valid(mv_par03)
	lRet := .F.
Else
   aSetOfBook := CTBSetOf(mv_par03)
Endif

If mv_par23 == 2			// Divide por cem
	nDivide := 100
ElseIf mv_par23 == 3		// Divide por mil
	nDivide := 1000
ElseIf mv_par23 == 4		// Divide por milhao
	nDivide := 1000000
EndIf	

If lRet
	aCtbMoeda  	:= CtbMoeda(mv_par11)
	If Empty(aCtbMoeda[1])                       
      Help(" ",1,"NOMOEDA")
      lRet := .F.
   Endif
Endif

If lRet
	If Empty(mv_par03) 
		cMensagem	:= STR0025	//"Favor preencher a configuracao de livros. Por se tratar de um relatorio de "
		cMensagem	+= STR0026	//"entidades gerenciais, essa pergunta é obrigatória."
		MsgAlert(cMensagem)	
		lRet	:= .F.	
    EndIf
EndIf

If lRet
	If (mv_par26 == 1) .and. ( Empty(mv_par27) .or. Empty(mv_par28) )
		cMensagem	:= STR0027	//"Favor preencher os parametros Grupos Receitas/Despesas e Data Sld Ant. Receitas/Despesas ou "
		cMensagem	+= STR0028	//"deixar o parametro Ignora Sl Ant.Rec/Des = Nao "
		MsgAlert(cMensagem,"Ignora Sl Ant.Rec/Des")	
		lRet    	:= .F.	
    EndIf
EndIf

If !lRet
	Set Filter To
	Return
EndIf

If mv_par18 == 1			// Se imprime coluna movimento -> relatorio 220 colunas
	tamanho := "G"
EndIf

SetDefault(aReturn,cString,,,Tamanho,If(Tamanho="G",2,1))	

If nLastKey == 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| CTR165Imp(@lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,cSayCusto,cSayItem,cSayClVl,nDivide)})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTR165IMP ³ Autor ³ Simone Mie Sato       ³ Data ³ 23.05.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime relatorio -> Balancete Entidade/Entidade Gerencial ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTR165Imp(lEnd,Wnrel,cString,aSetOfBook,aCtbMoeda,cSayCusto,³±±
±±³          ³          cSayItem,cSayClvl,nDivide)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Sigactb                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd       - A‡ao do Codeblock                             ³±±
±±³          ³ wnRel      - Nome do Relatorio                             ³±±
±±³          ³ cString    - Mensagem                                      ³±±
±±³          ³ aSetOfBook - Array de configuracao set of book             ³±±
±±³          ³ aCtbMoeda  - Moeda                                         ³±±
±±³          ³ cSayCusto  - Descricao do c.custo utilizado pelo usuario.  ³±±
±±³          ³ cSayItem   - Descricao do item utilizado pelo usuario.     ³±±
±±³          ³ cSayClVl   - Descricao da cl.valor utilizada pelo usuario. ³±±
±±³          ³ nDivide    - Fator de divisao de valores                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTR165Imp(lEnd,WnRel,cString,aSetOfBook,aCtbMoeda,cSayCusto,cSayItem,cSayClVl,nDivide)

LOCAL CbTxt			:= Space(10)
Local CbCont		:= 0
LOCAL tamanho		:= "M"
LOCAL limite		:= 132
Local cabec1  		:= ""
Local cabec2		:= ""

Local aColunas

Local cSepara1		:= ""
Local cSepara2		:= ""
Local cPicture
Local cDescMoeda
Local cCodMasc		:= aSetOfBook[1]
Local cMascara1
Local cMascara2
Local cEntidAnt 	:= ""
Local cEntAntRes	:= ""	
Local cSegAte   	:= mv_par13
Local cSegmento		:= mv_par14
Local cSegIni		:= mv_par15
Local cSegFim		:= mv_par16
Local cFiltSegm		:= mv_par17
Local cArqTmp		:= ""
Local cAlias		:= ""
Local cDesc			:= ""
Local cDescEnt		:= ""
Local cHeader		:= ""
Local cContaIni		:= mv_par07 	//Considerar o codigo da entidade gerencial inicial
Local cContaFim		:= mv_par08 	//Considerar o codigo da entidade gerencial final
Local cCustoIni		:= ""
Local cCustoFim		:=  Repl("Z",Len(CriaVar("CTT_CUSTO")))
Local cItemIni		:= ""
Local cItemFim		:=  Repl("Z",Len(CriaVar("CTD_ITEM")))
Local cClVlIni		:= ""
Local cClVlFim		:=  Repl("Z",Len(CriaVar("CTH_CLVL")))
Local cCodigo		:= ""
Local cCodRes		:= ""
Local cTipo         := ""
Local cTipoAnt      := ""

Local dDataLP		:= mv_par25
Local dDataFim		:= mv_par02

Local lFirstPage	:= .T.
Local lPula			:= Iif(mv_par20==1,.T.,.F.)
Local lPulaPag		:= Iif(mv_par19==1,.T.,.F.)
Local lJaPulou		:= .F.
Local l132			:= .T.
Local lImpAntLP		:= Iif(mv_par24==1,.T.,.F.)
Local lVlrZerado	:= Iif(mv_par10==1,.T.,.F.)
Local lPrintZero	:= Iif(mv_par21==1,.T.,.F.)
Local lEntNormal	:= Iif(mv_par22==1,.T.,.F.)
Local lFiltraCC		:= Iif(mv_par29==1,.T.,.F.)
Local lFiltraIt		:= Iif(mv_par32==1,.T.,.F.)
Local lFiltraCV		:= Iif(mv_par35==1,.T.,.F.)

Local nDecimais
Local nTotDeb		:= 0
Local nTotCrd		:= 0
Local nTotMov		:= 0
Local nTamEnt		:= 0
Local nTotEntDeb	:= 0
Local nTotEntCrd	:= 0
Local nPosAte		:= 0
Local nDigitAte		:= 0
Local nPos			:= 0
Local nDigitos		:= 0 

Local lRecDesp0		:= Iif(mv_par26==1,.T.,.F.)
Local cRecDesp		:= mv_par27
Local dDtZeraRD		:= mv_par28

cDescMoeda 	:= aCtbMoeda[2]
nDecimais 	:= DecimalCTB(aSetOfBook,mv_par11)

If mv_par04 == 1		//Balancete C.Custo / Entidade Gerencial
	cAlias 		:= "CT3"     
	cHeader		:= "CTT"
	cCustoIni	:= mv_par05
	cCustoFim	:= mv_par06
	If lFiltraIt
		cItemIni	:= mv_par33
		cItemFim	:= mv_par34
	Endif
	
	If lFiltraCV	
		cClVlIni	:= mv_par36
		cClVlFim	:= mv_par37
	EndIf	

ElseIf mv_par04 == 2	//Balancete Item / Entidade Gerencial
	cAlias		:= "CT4"
	cHeader		:= "CTD"
	cItemIni	:= mv_par05
	cItemFim	:= mv_par06
	If lFiltraCC
		cCustoIni	:= mv_par30
		cCustoFim	:= mv_par31
	EndIf

	If lFiltraCV
		cClVlIni	:= mv_par36
		cClVlFim	:= mv_par37
	EndIf
				
ElseIf mv_par04 == 3	//Balancete Cl.Valor / Entidade Gerencial
	cAlias		:= "CTI"
	cHeader		:= "CTH"   
	cClVlIni	:= mv_par05
	cClVlFim	:= mv_par06
	If lFiltraCC
		cCustoIni	:= mv_par30
		cCustoFim	:= mv_par31
	EndIf
	
	If lFiltraIt
		cItemIni	:= mv_par33
		cItemFim	:= mv_par34
	EndIf
EndIf

//Mascara da Conta
If Empty(aSetOfBook[2])
	cMascara1 := GetMv("MV_MASCARA")
Else
	cMascara1 	:= RetMasCtb(aSetOfBook[2],@cSepara1)
EndIf             
         
If cHeader == "CTT"
	// Mascara do C.Custo
	If Empty(aSetOfBook[6])
		cMascara2 := ""
	Else
		cMascara2 := RetMasCtb(aSetOfBook[7],@cSepara2)
	EndIf
	cDescEnt	:= cSayCusto
	cCodigo		:= "CUSTO"
	cCodRes		:= "CCRES"	
	cDesc		:= "DESCCC"	
	cTipo       := "TIPOCC"
ElseIf cHeader == "CTD"
	// Mascara do Item Contabil
	If Empty(aSetOfBook[7])
		cMascara2 := ""
	Else
		cMascara2 := RetMasCtb(aSetOfBook[7],@cSepara2)
	EndIf
	cDescEnt	:= cSayItem
	cCodigo		:= "ITEM"
	cCodRes		:= "ITEMRES"		
	cDesc		:= "DESCITEM"
	cTipo       := "TIPOITEM"
ElseIf cHeader == "CTH"
	// Mascara da Classe de Valor
	If Empty(aSetOfBook[8])
		cMascara2 := ""
	Else
		cMascara2 := RetMasCtb(aSetOfBook[7],@cSepara2)
	EndIf
	cDescEnt	:= cSayClvl
	cCodigo		:= "CLVL"
	cCodRes		:= "CLVLRES"		
	cDesc		:= "DESCCLVL"	
	cTipo       := "TIPOCLVL"
Endif

cPicture 		:= aSetOfBook[4]

If mv_par18 == 1 // Se imprime saldo movimento do periodo
	cabec1 :=  Iif (cPaisLoc<>"MEX",STR0004,STR0023)  //"|  CODIGO              |   D  E  S  C  R  I  C  A  O    |   SALDO ANTERIOR  |    DEBITO     |    CREDITO   | MOVIMENTO DO PERIODO |   SALDO ATUAL    |"
	tamanho := "G"
	limite	:= 220        
	l132	:= .F.
Else	
	cabec1 :=  Iif (cPaisLoc<>"MEX",STR0005,STR0024)  //"|  CODIGO               |   D  E  S  C  R  I  C  A  O    |   SALDO ANTERIOR  |      DEBITO    |      CREDITO   |   SALDO ATUAL     |"
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega titulo do relatorio: Analitico / Sintetico			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF mv_par09 == 1
	Titulo:=	STR0006 + Upper(cDescEnt)+ " / " + Upper(STR0021)	//"BALANCETE ANALITICO DE  / ENTIDADE GERENCIAL"
ElseIf mv_par09 == 2
	Titulo:=	STR0007 + Upper(cDescEnt)+ " / "+ Upper(STR0021)	//"BALANCETE SINTETICO DE  / ENTIDADE GERENCIAL"
ElseIf mv_par09 == 3
	Titulo:=	STR0008 + Upper(cDescEnt)+ " / "+ Upper(STR0021)	//"BALANCETE DE  / ENTIDADE GERENCIAL"
EndIf

Titulo += 	STR0009 + DTOC(mv_par01) + STR0010 + Dtoc(mv_par02) + ;
				STR0011 + cDescMoeda

If nDivide > 1			
	Titulo += " (" + STR0022 + Alltrim(Str(nDivide)) + ")"
EndIf	

If l132
	aColunas := { 000,001, 024, 025, 057,058, 077, 078, 094, 095, 111, , , 112, 131 }
	nTamEnt  := 35
Else
	aColunas := { 000,001, 030, 032, 080,082, 112, 114, 131, 133, 151, 153, 183,185,219}
	nTamEnt  := 40
Endif
      
m_pag := mv_par12

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
				CtGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
				mv_par01,mv_par02,cAlias,"",cContaIni,cContaFim,cCustoIni,cCustoFim,cItemIni,cItemFim,cClVlIni,cClVlFim,mv_par11,;
				MV_PAR38,aSetOfBook,mv_par14,mv_par15,mv_par16,mv_par17, l132,.T.,,cHeader,;
				lImpAntLP,dDataLP,nDivide,lVlrZerado,,,,,,,,,,,,,,,aReturn[7],lRecDesp0,;
				cRecDesp,dDtZeraRD,,.F.,.T.,lFiltraCC,lFiltraIt,lFiltraCV)},;
				STR0014,;  //"Criando Arquivo Tempor rio..."
				STR0003+" / "+STR0021)     //""Balancete de Verificacao de 1 Entidade " "Entidade Gerencial "

// Verifica Se existe filtragem Ate o Segmento
If !Empty(cSegAte)
	nDigitAte := CtbRelDig(cSegAte,cMascara1) 	
EndIf		

If !Empty(cSegmento)
	If Len(aSetOfBook) == 0 .or. Empty(aSetOfBook[1])
		Help("CTN_CODIGO")
		Return
	Endif
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+cCodMasc)
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cCodMasc
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == strzero(val(cSegmento),2)
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)      
				Exit
			EndIf	
			dbSkip()
		EndDo	
	Else
		Help("CTM_CODIGO")
		Return
	EndIf		
EndIf	

dbSelectArea("cArqTmp")
dbSetOrder(1)
dbGoTop()        
                                           
//Se tiver parametrizado com Plano Gerencial, exibe a mensagem que o Plano Gerencial 
//nao esta disponivel e sai da rotina.
If RecCount() == 0 .And. !Empty(aSetOfBook[5])                                       
	dbCloseArea()
//	FErase(cArqTmp+GetDBExtension())
//	FErase("cArqInd"+OrdBagExt())
	Return
Endif

SetRegua(RecCount())

While !Eof()

	If lEnd
		@Prow()+1,0 PSAY STR0017   //"***** CANCELADO PELO OPERADOR *****"
		Exit
	EndIF

	IncRegua()

	******************** "FILTRAGEM" PARA IMPRESSAO *************************
	
	If mv_par09 == 1					// So imprime Sinteticas
		If TIPOCONTA == "2"
			dbSkip()
			Loop
		EndIf
	ElseIf mv_par09 == 2				// So imprime Analiticas
		If TIPOCONTA == "1"
			dbSkip()
			Loop
		EndIf
	EndIf

	//Filtragem ate o Segmento da Conta( antigo nivel do SIGACON)		
	If !Empty(cSegAte)
		If Len(Alltrim(CONTA)) > nDigitAte
			dbSkip()
			Loop
		Endif
	EndIf

	If !Empty(cSegmento)	
		If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
			If  !(Substr(CONTA,nPos,nDigitos) $ (cFiltSegm) ) 
				dbSkip()
				Loop
			EndIf	
		Else
			If Substr(CONTA,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
				Substr(CONTA,nPos,nDigitos) > Alltrim(cSegFim)
				dbSkip()
				Loop
			EndIf	
		Endif	
	EndIf		

	************************* ROTINA DE IMPRESSAO *************************
		
	If cHeader == "CTT"
		cEntidAnt 	:= cArqTmp->CUSTO	
		cEntAntRes 	:= cArqTmp->CCRES		
		cTipoAnt    := cArqTmp->TIPOCC
	ElseIf cHeader == "CTD"
		cEntidAnt 	:= cArqTmp->ITEM		
		cEntAntRes 	:= cArqTmp->ITEMRES		
		cTipoAnt    := cArqTmp->TIPOITEM
	ElseIf cHeader == "CTH"
		cEntidAnt 	:= cArqTmp->CLVL		
		cEntAntRes 	:= cArqTmp->CLVLRES	
		cTipoAnt    := cArqTmp->TIPOCLVL			
	EndIf		

	If li > 58 .Or. lFirstPage .Or. lPulaPag
		If !lFirstPage
			@Prow()+1,00 PSAY	Replicate("-",limite)
		EndIf
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		lFirstPage := .F.
	EndIf	
	
	@ li,000 PSAY REPLICATE("-",limite)
	li++
	@ li,000 PSAY "|"                                
	@ li,001 PSAY Upper(cDescEnt) + " : "
	If lEntNormal .or. &(cTipo) == "1"
		EntidadeCTB(&(cCodigo),li,17,nTamEnt +Len(cSepara2),.F.,cMascara2,cSepara2)					
	Else
		EntidadeCTB(&(cCodRes),li,17,nTamEnt +Len(cSepara2),.F.,cMascara2,cSepara2)		
	Endif                        
	
	If l132
		@ li,aColunas[COL_SEPARA4] PSAY " - " +&(cDesc)
	Else			
		@ li,aColunas[COL_SEPARA3] PSAY " - " +&(cDesc)
	EndIf
	
	@ li,aColunas[COL_SEPARA8] PSAY "|"		                                        
	li++
	@ li,000 PSAY REPLICATE("-",limite)		
	li+=1		                                                    			
   
	While !Eof() .And. cEntidAnt == &(cArqtmp->(cCodigo))
	
		If mv_par09 == 1					// So imprime Sinteticas
			If TIPOCONTA == "2"
				dbSkip()
				Loop
			EndIf
		ElseIf mv_par09 == 2				// So imprime Analiticas
			If TIPOCONTA == "1"
				dbSkip()
				Loop
			EndIf
		EndIf

		//Filtragem ate o Segmento da Conta( antigo nivel do SIGACON)		
		If !Empty(cSegAte)
			If Len(Alltrim(CONTA)) > nDigitAte
				dbSkip()
				Loop
			Endif
		EndIf	

		@ li,aColunas[COL_SEPARA1] PSAY "|"
		If l132
			EntidadeCTB(CONTA,li,aColunas[COL_CONTA],23,.F.,cMascara1,cSepara1)
		Else
			EntidadeCTB(CONTA,li,aColunas[COL_CONTA],29,.F.,cMascara1,cSepara1)
		EndIf
		
		@ li,aColunas[COL_SEPARA2] PSAY "|"
		@ li,aColunas[COL_DESCRICAO] PSAY Substr(DESCCTA,1,31)
		@ li,aColunas[COL_SEPARA3] PSAY "|"
		ValorCTB(SALDOANT,li,aColunas[COL_SALDO_ANT],17,nDecimais,.T.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA4] PSAY "|"
		ValorCTB(SALDODEB,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA5] PSAY "|"
		ValorCTB(SALDOCRD,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA6] PSAY "|"
		If !l132
			ValorCTB(MOVIMENTO,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,NORMAL, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA7] PSAY "|"	
		Endif
		ValorCTB(SALDOATU,li,aColunas[COL_SALDO_ATU],17,nDecimais,.T.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA8] PSAY "|"
		
		lJaPulou := .F.
		If lPula .And. TIPOCONTA == "1"				// Pula linha entre sinteticas
			li++
			@ li,aColunas[COL_SEPARA1] PSAY "|"
			@ li,aColunas[COL_SEPARA2] PSAY "|"
			@ li,aColunas[COL_SEPARA3] PSAY "|"	
			@ li,aColunas[COL_SEPARA4] PSAY "|"
			@ li,aColunas[COL_SEPARA5] PSAY "|"
			@ li,aColunas[COL_SEPARA6] PSAY "|"
			If !l132  
				@ li,aColunas[COL_SEPARA7] PSAY "|"
				@ li,aColunas[COL_SEPARA8] PSAY "|"
			Else
				@ li,aColunas[COL_SEPARA8] PSAY "|"
			EndIf	
			li++
			lJaPulou := .T.
		Else
			li++
		EndIf			   
		
		If mv_par09 == 1					// So imprime Sinteticas - Soma Sinteticas
			If TIPOCONTA == "1"
				If NIVEL1
					nTotDeb += SALDODEB
					nTotCrd += SALDOCRD
					nTotEntDeb += SALDODEB
					nTotEntCrd += SALDOCRD
				EndIf
			EndIf
		Else									// Soma Analiticas
			If Empty(cSegAte)				//Se nao tiver filtragem ate o nivel
				If TIPOCONTA == "2"
					nTotDeb += SALDODEB
					nTotCrd += SALDOCRD
					nTotEntDeb += SALDODEB
					ntotEntCrd += SALDOCRD
				EndIf
			Else							//Se tiver filtragem, somo somente as sinteticas
				If TIPOCONTA == "1"
					If NIVEL1
						nTotDeb += SALDODEB
						nTotCrd += SALDOCRD
						nTotEntDeb += SALDODEB
						nTotEntCrd += SALDOCRD
					EndIf
				EndIf	
	    	Endif			
		EndIf
				
		dbSkip()  
		
		If lPula .And. TIPOCONTA == "1" 			// Pula linha entre sinteticas
			If !lJaPulou
				@ li,aColunas[COL_SEPARA1] PSAY "|"
				@ li,aColunas[COL_SEPARA2] PSAY "|"
				@ li,aColunas[COL_SEPARA3] PSAY "|"	
				@ li,aColunas[COL_SEPARA4] PSAY "|"
				@ li,aColunas[COL_SEPARA5] PSAY "|"
				@ li,aColunas[COL_SEPARA6] PSAY "|"
				If !l132  
					@ li,aColunas[COL_SEPARA7] PSAY "|"
					@ li,aColunas[COL_SEPARA8] PSAY "|"
				Else
					@ li,aColunas[COL_SEPARA8] PSAY "|"
				EndIf	
				li++
			EndIf	
		EndIf

		If li > 58 
			If !lFirstPage
				@Prow()+1,00 PSAY	Replicate("-",limite)
			EndIf		
			CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
			lFirstPage := .F.
		EndIf	
		
    EndDo
    
	// Impressao do Totalizador da Entidade
	@li,00 PSAY	Replicate("-",limite)
	li++
	@li,0 PSAY "|"          			
	@li,01 PSAY STR0020 + Upper(cDescEnt) + ":"//"TOTAIS DO "

	If lEntNormal .or. cTipoAnt == "1"				// Codigo Normal da Entidade ou é sintetica
		EntidadeCTB(cEntidAnt,li,30,nTamEnt+Len(cSepara2),.F.,cMascara2,cSepara2)		
	Else               	
		EntidadeCTB(cEntAntRes,li,30,nTamEnt+Len(cSepara2),.F.,cMascara2,cSepara2)
	EndIf
	@ li,aColunas[COL_SEPARA4] PSAY "|"
	ValorCTB(nTotEntDeb,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,"1", , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA5] PSAY "|"
	ValorCTB(nTotEntCrd,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,"2", , , , , ,lPrintZero)			
	@ li,aColunas[COL_SEPARA6] PSAY "|"
	If !l132
		nTotMov := (nTotEntCrd - nTotEntDeb)
		If Round(NoRound(nTotMov,3),2) < 0
			ValorCTB(nTotMov,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,"1", , , , , ,lPrintZero)
		ElseIf Round(NoRound(nTotMov,3),2) > 0
			ValorCTB(nTotMov,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,"2", , , , , ,lPrintZero)
	    EndIf
		@ li,aColunas[COL_SEPARA7] PSAY "|"	
	Endif
	@ li,aColunas[COL_SEPARA8] PSAY "|"
	nTotEntDeb := 0
	nTotEntCrd := 0                     
	li++
	
	If li > 58  	
		If !lFirstPage
			@Prow()+1,00 PSAY	Replicate("-",limite)
		EndIf
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		lFirstPage := .F.
	EndIf		
EndDO

IF li != 80 .And. !lEnd
//	li++
	@li,00 PSAY REPLICATE("-",limite)
	li++
	@li,0 PSAY "|"          			
	@li, 10 PSAY STR0018  		//"T O T A I S  D O  P E R I O D O : "
	@ li,aColunas[COL_SEPARA4] PSAY "|"	
	ValorCTB(nTotDeb,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,"1", , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA5] PSAY "|"
	ValorCTB(nTotCrd,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,"2", , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA6] PSAY "|"
	@ li,aColunas[COL_SEPARA8] PSAY "|"
	li++
	@li,00 PSAY REPLICATE("-",limite)
	li++
	@li,0 PSAY " "
	If !lExterno
		roda(cbcont,cbtxt,"M")
		Set Filter To
	EndIf		
EndIF

If aReturn[5] = 1
	Set Printer To
	Commit
	Ourspool(wnrel)
EndIf

dbSelectArea("cArqTmp")
Set Filter To
dbCloseArea()
If Select("cArqTmp") == 0
//	Ferase(cArqTmp+GetDBExtension())
//	FErase("cArqInd"+OrdBagExt())
EndIf	
dbselectArea("CT2")

MS_FLUSH()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTR165SX1    ³Autor ³  Simone Mie Sato     ³Data³ 23/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria as perguntas do relatório                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTR165SX1()

Local aArea 		:= GetArea()
Local aTamCusto		:= TAMSX3("CTT_CUSTO")
Local aTamItem		:= TAMSX3("CTD_ITEM")
Local aTamClVl		:= TAMSX3("CTH_CLVL")

Local aPergs		:= {}
Local aHelpPor		:= {}
Local aHelpEng		:= {}
Local aHelpSpa		:= {}

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

aPergs 		:= {}    

Aadd(aPergs,{  "Data Inicial       ?","¨Fecha Inicial     ?","Initial Date       ?","mv_ch1","D",8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR40003."})
Aadd(aPergs,{  "Data Final         ?","¨Fecha Final       ?","Final Date         ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR40004."})
Aadd(aPergs,{	"Cod. Config. Livros?","¨Cod. Config.Libros?","Books Conf. Cod    ?","mv_ch3","C",3,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","CTN","","S",".CTR04006."})                    

Aadd(aHelpPor,"Informe qual a entidade contabil ")			
Aadd(aHelpPor,"que devera ser impressa.")

Aadd(aHelpEng,"Enter the accounting entity") 
Aadd(aHelpEng,"to be printed. ")

Aadd(aHelpSpa,"Informe la entidad contable ")
Aadd(aHelpSpa,"que debera imprimirse.. ")

aAdd(aPergs,{	"Entidade           ?","¨Entidad           ?","Entity             ?","mv_ch4","N",1,0,0,"C","CTBSX1OPC('CTR245',04,05,06,2)","mv_par04","Centro de Custo","Centro de Costo","Cost Center","","","Item Contabil ","Item Contable","Accounting Item","","","Classe de Vlr.","Clase de Valor","Value Class","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe o codigo da entidade a ")			
Aadd(aHelpPor,"partir da qual se deseja imprimir ")
Aadd(aHelpPor,"o relatorio. Caso queira imprimir ")
Aadd(aHelpPor,"todas as entidades,deixe esse campo ")
Aadd(aHelpPor,"em branco.")

Aadd(aHelpEng,"Enter the first entity code ") 
Aadd(aHelpEng,"required in order to print ")
Aadd(aHelpEng,"the report. Leave this field ")
Aadd(aHelpEng,"in blank if you want all the ")
Aadd(aHelpeng,"entities to be printed.")

Aadd(aHelpSpa,"Informe el codigo de la ")
Aadd(aHelpSpa,"entidad a partir de la cual ")
Aadd(aHelpSpa,"se desea imprimir el informe. ")
Aadd(aHelpSpa,"Si desea imprimir todas las ")
Aadd(aHelpSpa,"entidades, deje este campo en ")
Aadd(aHelpSpa,"blanco.")

aAdd(aPergs,{	"Do codigo          ?","¨De codigo         ?","From code          ?","mv_ch5","C",aTamCusto[1],0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe o codigo da entidade  ")			
Aadd(aHelpPor,"ate a qual se deseja imprimir ")
Aadd(aHelpPor,"o relatorio. Caso queira imprimir ")
Aadd(aHelpPor,"todas as entidades,preencha esse ")
Aadd(aHelpPor,"campo com 'ZZZZZZZZZ'")

Aadd(aHelpEng,"Enter the last entity code ") 
Aadd(aHelpEng,"required in order to print ")
Aadd(aHelpEng,"the report. Fill in this field ")
Aadd(aHelpEng,"by 'ZZZZZZZZZ' if you want all ")
Aadd(aHelpeng,"the entities to be printed.")

Aadd(aHelpSpa,"Informe el codigo de la ")
Aadd(aHelpSpa,"entidad hasta la cual se ")
Aadd(aHelpSpa,"desea imprimir el informe. ")
Aadd(aHelpSpa,"Si desea imprimir todas las ")
Aadd(aHelpSpa,"entidades, rellene este campo ")
Aadd(aHelpSpa,"con 'ZZZZZZZZZ'.")                     

aAdd(aPergs,{	"Ate o codigo       ?","¨A codigo          ?","To code            ?","mv_ch6","C",aTamCusto[1],0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})


aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe o codigo da entidade ")
Aadd(aHelpPor,"gerencial a ")			
Aadd(aHelpPor,"partir da qual se deseja imprimir ")
Aadd(aHelpPor,"o relatorio. Caso queira imprimir ")
Aadd(aHelpPor,"todas as entidades,deixe esse campo ")
Aadd(aHelpPor,"em branco.")

Aadd(aHelpEng,"Enter the first managerial ")
Aadd(aHelpEng,"entity code ") 
Aadd(aHelpEng,"required in order to print ")
Aadd(aHelpEng,"the report. Leave this field ")
Aadd(aHelpEng,"in blank if you want all the ")
Aadd(aHelpeng,"entities to be printed.")

Aadd(aHelpSpa,"Informe el codigo de la entidad ")
Aadd(aHelpSpa,"gerencial a partir de la cual ")
Aadd(aHelpSpa,"se desea imprimir el informe. ")
Aadd(aHelpSpa,"Si desea imprimir todas las ")
Aadd(aHelpSpa,"entidades, deje este campo en ")
Aadd(aHelpSpa,"blanco.")

aAdd(aPergs,{	"Da Entid.Gerencial ?","¨De codigo         ?","From code          ?","mv_ch7","C",20,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe o codigo da entidade  ")			
Aadd(aHelpPor,"gerencial ate a qual se   ")			
Aadd(aHelpPor,"deseja imprimir o relatorio. ")
Aadd(aHelpPor,"Caso queora imprimir todas ")
Aadd(aHelpPor," as entidades,preencha esse ")
Aadd(aHelpPor,"campo com 'ZZZZZZZZZ'")

Aadd(aHelpEng,"Enter the last managerial entity ") 
Aadd(aHelpEng,"code required in order to print ")
Aadd(aHelpEng,"the report. Fill in this field ")
Aadd(aHelpEng,"by 'ZZZZZZZZZ' if you want all ")
Aadd(aHelpeng,"the entities to be printed.")

Aadd(aHelpSpa,"Informe el codigo de la ")
Aadd(aHelpSpa,"entidad gerencial hasta la cual ")
Aadd(aHelpSpa,"se desea imprimir el informe. ")
Aadd(aHelpSpa,"Si desea imprimir todas las ")
Aadd(aHelpSpa,"entidades, rellene este campo ")
Aadd(aHelpSpa,"con 'ZZZZZZZZZ'.")                     


aAdd(aPergs,{	"Ate a Entid.Gerenc.?","¨De codigo         ?","From code          ?","mv_ch8","C",20,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","","S","","",aHelpPor,aHelpEng,aHelpSpa})

Aadd(aPergs,{	"Impr. Entid.Gerenc. ?","¨Imprime Entidad   ?","Print Entities     ?","mv_ch9","N",1,0,0,"C","","mv_par09","Sinteticas","Sinteticas","Summarized","","","Analiticas","Analiticas","Detailed","","","Ambas","Ambas","Both","","","","","","","","","","","","","","S",".CTR24011."})

Aadd(aPergs,{	"Saldos Zerados     ?","¨Saldos en Cero    ?","Zeroed Balances    ?","mv_cha","N",1,0,0,"C","","mv_par10","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S",".CTR18009."})

aAdd(aPergs,{	"Moeda              ?","¨Que Moneda        ?","Currency           ?","mv_chb","C",2,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","CTO","","S",".CTR04008."})

Aadd(aPergs,{	"Folha Inicial      ?","¨Pagina Inicial    ?","Initial Page       ?","mv_chc","N",3,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR18011."})

Aadd(aPergs,{	"Imprime ate o seg. ?","¨Imprim. hasta sig.?","Print Until Segment?","mv_chd","C",2,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR18014."})
Aadd(aPergs,{	"Filtra segmento No.?","¨Filtra Segmento No?","Filter Segment Nr. ?","mv_che","C",2,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR18015."})
Aadd(aPergs,{	"Conteudo Ini Segmen?","¨Conten.Ini Segment?","Segm.Init.Contents ?","mv_chf","C",20,0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR18016."})
Aadd(aPergs,{	"Conteudo Fim Segmen?","¨Conten.Fin Segment?","Segm.Final Contents?","mv_chg","C",20,0,0,"G","","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR18017."})
Aadd(aPergs,{	"Conteudo Contido em?","¨Contenido de      ?","Enclosed In        ?","mv_chh","C",30,0,0,"G","","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR18018."})
aAdd(aPergs,{	"Imprime Coluna Mov.?","¨Imprime Column Mov?","Print Mov.Column   ?","mv_chi","N",1,0,0,"C","","mv_par18","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","","","","S",".CTR04016."})
Aadd(aPergs,{  "Pula pagina        ?","¨Salta Linea Sintet?","Skip Line Summary   ?","mv_chj","N",1,0,1,"C","","mv_par19","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S",".CTR18022."})
Aadd(aPergs,{  "Salta Linha Sintet.?","¨Salta Linea Sintet?","Skip Line Summary   ?","mv_chk","N",1,0,1,"C","","mv_par20","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S",".CTR18022."})
Aadd(aPergs,{  "Imprime Valor O,OO ?","¨Imprime Valor O,OO?","Print Value   O,OO  ?","mv_chl","N",1,0,1,"C","","mv_par21","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S",".CTR18023."})
aAdd(aPergs,{	"Imprime Codigo     ?","¨Imprime Codigo    ?","Print Code         ?","mv_chm","N",1,0,0,"C","","mv_par22","Normal","Normal","Normal","","","Reduzido","Reducido","Reduced","","","","","","","","","","","","","","","","","","","S",".CTR18026."})
Aadd(aPergs,{  "Divide Por         ?","¨Divide Por        ?","Divide By          ?","mv_chn","N",1,0,1,"C","","mv_par23","Nao Aplica","No Aplica","Do not Apply","","","Cem     ","Cien    ","One Hundred","","",	"Mil     ",	"Mil    ","Thousand","","","Milhao  ","Millon ","Million ","","","","","","","","","S",".CTR18025."})
aAdd(aPergs,{ 	"Posicao Ant. L/P   ?","Posicao Ant. L/P   ?","P/L Last Position  ?","mv_cho","N",1,0,2,"C","","mv_par24","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S",".CTR18027."})
aAdd(aPergs,{ 	"Data Lucros/Perdas ?","Fech.Gananc/Perdid.?","Profit/Losses Date ?","mv_chp","D",8,0,0,"G","","mv_par25","","","","","","","","","","","","","","","","","","","","","","","","","CTZ","","S",".CTR18028."})              


aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe se deseja ignorar o saldo ")			
Aadd(aHelpPor,"anterior das contas de receitas/despesas ")
Aadd(aHelpPor,"de acordo com o grupo e a data escolhida nas ")
Aadd(aHelpPor,"duas perguntas abaixo.")

Aadd(aHelpEng,"Enter if you want to ignore the prior ")
Aadd(aHelpEng,"balance of  revenue/expense accounts ")
Aadd(aHelpEng,"according to the group and chosen date ")
Aadd(aHelpEng,"in teh two queries below.")

Aadd(aHelpSpa,"Informe si desea ignorar el saldo ")
Aadd(aHelpSpa,"anterior de las cuentas de ingresos/ ")
Aadd(aHelpSpa,"gastos  de acuerdo con el grupo y la ")                             
Aadd(aHelpSpa,"fecha elegida en las dos preguntas ")
Aadd(aHelpSpa,"siguientes.")

Aadd(aPergs,{"Ignora Sl Ant.Rec/Des?","¨Ignora Sl Ant.Ing/Gas?","Ignore Rev/Exp.Pr.Blc?","mv_chq","N",1,0,0,"C","","mv_par26","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S","","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe quais os grupos de receitas/despesas")			
Aadd(aHelpPor,"que deverao ter seus saldos anteriores  ")
Aadd(aHelpPor,"ignorados. Essa pergunta sera considerada ")                                  
Aadd(aHelpPor,"somente se a pergunta ")
Aadd(aHelpPor,"'Ignora Sl Ant.Rec/Des' estiver preenchida com 'Sim'.")                       

Aadd(aHelpEng,"Inform which revenue/expense groups must ")
Aadd(aHelpEng,"hold their prior balances ignored. ")
Aadd(aHelpEng,"This query will only be considered if the one ")
Aadd(aHelpEng,"'Ignore Rev/Exp.Pr.Blc' is filled out with 'Yes'")

Aadd(aHelpSpa,"Informe los grupos de ingresos/gastos que ")
Aadd(aHelpSpa,"deben tener sus saldos anteriores ignorados.")
Aadd(aHelpspa,"Esta pregunta solo se hara en el caso que ")                             
Aadd(aHelpspa,"'¨Ignora Sl Ant.Ing/Gas?' haya sido llenada ")
Aadd(aHelpspa," con 'Si'.")


Aadd(aPergs,{"Grupo Receitas/Desp. ?","¨Grupo Ingres./Gastos?","Revenue/Exp.Group?","mv_chr","C",5,0,0,"G","","mv_par27","","","","","","","","","","","","","","","","","","","","","","","","","","","S","","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe qual a data que as contas de ")			
Aadd(aHelpPor,"receitas/despesas terao seus saldos  ")
Aadd(aHelpPor,"anteriores ignorados.Essa pergunta sera ")
Aadd(aHelpPor,"considerada somente  se a pergunta ")
Aadd(aHelpPor,"'Ignora Sl Ant.Rec/Des' estiver ")
Aadd(aHelpPor,"preenchida com 'Sim'.")

Aadd(aHelpEng,"Inform which date the revenue/expense ")
Aadd(aHelpEng,"accounts will  hold their prior balances ")
Aadd(aHelpEng,"ignored.This query will only be  ")
Aadd(aHelpEng,"considered if the one ")
Aadd(aHelpEng,"'Ignore Rev/Exp.Pr.Blc' is ")
Aadd(aHelpEng,"filled out with 'Yes'.")
                                                                    

Aadd(aHelpSpa,"Informe la fecha en que las cuentas de ")
Aadd(aHelpSpa,"ingresos/gastos tendran sus saldos ")
Aadd(aHelpspa,"anteriores ignorados. Esta pregunta ")                             
Aadd(aHelpSpa,"solo se hara en el caso que '¨Ignora Sl ")
Aadd(aHelpSpa,"Ant. Ing/Gas?' haya sido llenada con 'Si'.")

Aadd(aPergs,{"Data Sld Ant.Rec/Desp?"      ,"¨Fecha Sld Ant.Ing/Gas?","Rev/Exp.Prior Blc.Date?","mv_chs","D",8,0,0,"G","","mv_par28","","","","","","","","","","","","","","","","","","","","","","","","","","","S","","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe se deseja filtrar o centro de  ")			
Aadd(aHelpPor,"custo.Essa pergunta sera considerada   ")			
Aadd(aHelpPor,"somente para o relatorio por item ou   ")
Aadd(aHelpPor,"classe de valor. ")

Aadd(aHelpEng,"Inform if you want to filter the cost  ")
Aadd(aHelpEng,"center. This question will only be     ")
Aadd(aHelpEng,"considered for the report by item or   ")
Aadd(aHelpEng,"value class. ")

Aadd(aHelpSpa,"Informe si desea filtrar el centro de  ")
Aadd(aHelpSpa,"costo. Esta pregunta se considerara    ")
Aadd(aHelpSpa,"solamente para el informe por item  o  ")
Aadd(aHelpSpa,"clase de valor.")

Aadd(aPergs,{"Filtra Centro de Custo?","¨Filtra C. de Costo   ?","Filter Cost Center?","mv_cht","N",1,0,0,"C","","mv_par29","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S","","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe o codigo do c.custo ")			
Aadd(aHelpPor,"inicial que deseja considerar ")
Aadd(aHelpPor,"nos saldos da entidade escolhida.")
Aadd(aHelpPor,"Essa pergunta somente sera ")
Aadd(aHelpPor,"considerada para o relatorio por ") 
Aadd(aHelpPor,"item ou classe de valor.")
Aadd(aHelpPor,"Caso queira considerar todos  ")
Aadd(aHelpPor,"os centros de custo, deixar esse ")
Aadd(aHelpPor,"campo em branco.")

Aadd(aHelpEng,"Enter the initial cost center code ")
Aadd(aHelpEng,"to be considered in the chosen ")
Aadd(aHelpEng,"entity balances. This question ")
Aadd(aHelpEng,"will only be considered for the ")
Aadd(aHelpEng,"report by item or value class. ")
Aadd(aHelpEng,"Leave this field empty, if you ")
Aadd(aHelpEng,"want to consider all the cost ")
Aadd(aHelpEng,"centers.")

Aadd(aHelpSpa,"Informe el codigo del c.custo ")
Aadd(aHelpSpa,"inicial que desea considerar en ")
Aadd(aHelpSpa,"los saldos de la entidad ")
Aadd(aHelpSpa,"seleccionada. Esta pregunta se ")
Aadd(aHelpSpa,"considerara solamente para el ")
Aadd(aHelpSpa,"informe por item o clase de valor.")
Aadd(aHelpSpa,"Si desea considerar todos los centros ")
Aadd(aHelpSpa,"de costo, deje este campo en blanco.")

aAdd(aPergs,{	"C.Custo Inicial    ?","¨C.Costo Inicial   ?","Initial Cost Center?","mv_chu","C",aTamCusto[1],0,0,"G","","mv_par30","","","","","","","","","","","","","","","","","","","","","","","","","CTT","004","S","","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe o codigo do c.custo ")			
Aadd(aHelpPor,"final que deseja considerar ")
Aadd(aHelpPor,"nos saldos da entidade escolhida.")
Aadd(aHelpPor,"Essa pergunta somente sera ")
Aadd(aHelpPor,"considerada para o relatorio por ") 
Aadd(aHelpPor,"item ou classe de valor.")
Aadd(aHelpPor,"Caso queira considerar todos  ")
Aadd(aHelpPor,"os centros de custo, preencher esse ")
Aadd(aHelpPor,"campo com 'ZZZZZZZZZ'")

Aadd(aHelpEng,"Enter the final cost center code ")
Aadd(aHelpEng,"to be considered in the chosen ")
Aadd(aHelpEng,"entity balances. This question ")
Aadd(aHelpEng,"will only be considered for the ")
Aadd(aHelpEng,"report by item or value class. ")
Aadd(aHelpEng,"Fill in this field by 'ZZZZZZZZZ' ")
Aadd(aHelpEng,"if you want all the entities to ")
Aadd(aHelpEng,"be printed.")                                             

Aadd(aHelpSpa,"Informe el codigo del c.custo ")
Aadd(aHelpSpa,"final que desea considerar en ")
Aadd(aHelpSpa,"los saldos de la entidad ")
Aadd(aHelpSpa,"seleccionada. Esta pregunta se ")
Aadd(aHelpSpa,"considerara solamente para el ")
Aadd(aHelpSpa,"informe por item o clase de valor.")
Aadd(aHelpSpa,"Si desea considerar todos los centros ")
Aadd(aHelpSpa,"de costo, rellene este campo ")
Aadd(aHelpSpa,"con 'ZZZZZZZZZ'.")                     


aAdd(aPergs,{	"C.Custo Final 	    ?","¨C.Costo Final     ?","Final Cost Center  ?","mv_chv","C",aTamCusto[1],0,0,"G","","mv_par31","","","","","","","","","","","","","","","","","","","","","","","","","CTT","004","S","","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe se deseja filtrar o item contabil.")			
Aadd(aHelpPor,"Essa pergunta sera considerada somente ")
Aadd(aHelpPor,"para o relatorio por c.custo ou classe de valor. ")

Aadd(aHelpEng,"Inform if you want to filter the account. item")
Aadd(aHelpEng,"This question will only be considered for the ")
Aadd(aHelpEng,"report by cost center or value class. ")

Aadd(aHelpSpa,"Informe si desea filtrar el item contable. ")
Aadd(aHelpSpa,"Esta pregunta se considerara solamente para el ")
Aadd(aHelpSpa,"informe por centro de costo o clase de valor.")

Aadd(aPergs,{"Filtra Item           ?"      ,"¨Filtra item contabil ?","Filter account item?","mv_chw","N",1,0,0,"C","","mv_par32","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S","","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe o codigo do item ")			
Aadd(aHelpPor,"inicial que deseja considerar ")
Aadd(aHelpPor,"nos saldos da entidade escolhida.")
Aadd(aHelpPor,"Essa pergunta somente sera ")
Aadd(aHelpPor,"considerada para o relatorio por ") 
Aadd(aHelpPor,"centro de custo ou classe de valor.")
Aadd(aHelpPor,"Caso queira considerar todos  ")
Aadd(aHelpPor,"os itens, deixar esse campo ")
Aadd(aHelpPor,"em branco.")

Aadd(aHelpEng,"Enter the initial item code ")
Aadd(aHelpEng,"to be considered in the chosen ")
Aadd(aHelpEng,"entity balances. This question ")
Aadd(aHelpEng,"will only be considered for the ")
Aadd(aHelpEng,"report by cost center or value class. ")
Aadd(aHelpEng,"Leave this field empty, if you ")
Aadd(aHelpEng,"want to consider all the itens. ")


Aadd(aHelpSpa,"Informe el codigo del item ")
Aadd(aHelpSpa,"inicial que desea considerar en ")
Aadd(aHelpSpa,"los saldos de la entidad ")
Aadd(aHelpSpa,"seleccionada. Esta pregunta se ")
Aadd(aHelpSpa,"considerara solamente para el ")
Aadd(aHelpSpa,"informe por c.costo or clase de valor.")
Aadd(aHelpSpa,"Si desea considerar todos los itens, ")
Aadd(aHelpSpa,"deje este campo en blanco.")

aAdd(aPergs,{	"Item Inicial       ?","¨Item Inicial      ?","Initial Item       ?","mv_chx","C",aTamItem[1],0,0,"G","","mv_par33","","","","","","","","","","","","","","","","","","","","","","","","","CTD","005","S","","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe o codigo do item ")			
Aadd(aHelpPor,"final que deseja considerar ")
Aadd(aHelpPor,"nos saldos da entidade escolhida.")
Aadd(aHelpPor,"Essa pergunta somente sera ")
Aadd(aHelpPor,"considerada para o relatorio por ") 
Aadd(aHelpPor,"centro de custo ou classe de valor.")
Aadd(aHelpPor,"Caso queira considerar todos  ")
Aadd(aHelpPor,"os itens,preencher esse campo ")
Aadd(aHelpPor,"com 'ZZZZZZZZZ'.")

Aadd(aHelpEng,"Enter the final item code ")
Aadd(aHelpEng,"to be considered in the chosen ")
Aadd(aHelpEng,"entity balances. This question ")
Aadd(aHelpEng,"will only be considered for the ")
Aadd(aHelpEng,"report by cost center or value class. ")
Aadd(aHelpEng,"Fill in this field by 'ZZZZZZZZZ' ")
Aadd(aHelpEng,"if you want to consider alll the  ")
Aadd(aHelpEng,"itens.")                                             

Aadd(aHelpSpa,"Informe el codigo del item ")
Aadd(aHelpSpa,"final que desea considerar en ")
Aadd(aHelpSpa,"los saldos de la entidad ")
Aadd(aHelpSpa,"seleccionada. Esta pregunta se ")
Aadd(aHelpSpa,"considerara solamente para el ")
Aadd(aHelpSpa,"informe por c.costo ou clase de valor.")
Aadd(aHelpSpa,"Si desea considerar todos los ")
Aadd(aHelpSpa,"itens, rellene este campo ")
Aadd(aHelpSpa,"con 'ZZZZZZZZZ'.")                     

aAdd(aPergs,{	"Item Final    	    ?","¨Item Final        ?","Final Item         ?","mv_chy","C",aTamItem[1],0,0,"G","","mv_par34","","","","","","","","","","","","","","","","","","","","","","","","","CTD","005","S","","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}
                                                                    
Aadd(aHelpPor,"Informe se deseja filtrar a classe     ")			
Aadd(aHelpPor,"de valor.Essa pergunta sera considerada")			
Aadd(aHelpPor,"somente para o relatorio por c.custo   ")
Aadd(aHelpPor,"ou item contabil.")

Aadd(aHelpEng,"Inform if you want to filter the value ")
Aadd(aHelpEng,"class. This question will only be ")
Aadd(aHelpEng,"considered for the report by cost center")
Aadd(aHelpEng,"or accounting item.  ")

Aadd(aHelpSpa,"Informe si desea filtrar el clase de ")
Aadd(aHelpSpa,"valor. Esta pregunta se considerara ")
Aadd(aHelpSpa,"solamente para el informe por centro de ")
Aadd(aHelpSpa,"costo o item contable.")

Aadd(aPergs,{"Filtra Classe de Valor?"      ,"¨Filtra Clase de Valor?","Filter Value Class?","mv_chz","N",1,0,0,"C","","mv_par35","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S","","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd(aHelpPor,"Informe o codigo da classe de valor ")			
Aadd(aHelpPor,"inicial que deseja considerar ")
Aadd(aHelpPor,"nos saldos da entidade escolhida.")
Aadd(aHelpPor,"Essa pergunta somente sera ")
Aadd(aHelpPor,"considerada para o relatorio por ") 
Aadd(aHelpPor,"item contabil ou classe de valor.")
Aadd(aHelpPor,"Caso queira considerar todas  as ")
Aadd(aHelpPor,"classes de valor, deixar esse campo ")
Aadd(aHelpPor,"em branco.")

Aadd(aHelpEng,"Enter the initial value class ")
Aadd(aHelpEng,"to be considered in the chosen ")
Aadd(aHelpEng,"entity balances. This question ")
Aadd(aHelpEng,"will only be considered for the ")
Aadd(aHelpEng,"report by cost center or account.item.")
Aadd(aHelpEng,"Leave this field empty, if you ")
Aadd(aHelpEng,"want to consider all the itens. ")


Aadd(aHelpSpa,"Informe el codigo del clase de valor")
Aadd(aHelpSpa,"inicial que desea considerar en ")
Aadd(aHelpSpa,"los saldos de la entidad ")
Aadd(aHelpSpa,"seleccionada. Esta pregunta se ")
Aadd(aHelpSpa,"considerara solamente para el ")
Aadd(aHelpSpa,"informe por c.costo or item.")
Aadd(aHelpSpa,"Si desea considerar todas las clases de")
Aadd(aHelpSpa,"deje este campo en blanco.")


aAdd(aPergs,{"Classe de Valor Inicial ?","¨Clase de Valor Inicial  ?","Initial Value Class ?","mv_chx","C",aTamClVl[1],0,0,"G","","mv_par36","","","","","","","","","","","","","","","","","","","","","","","","","CTH","006","S","","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe o codigo da classe de valor ")			
Aadd(aHelpPor,"final que deseja considerar ")
Aadd(aHelpPor,"nos saldos da entidade escolhida.")
Aadd(aHelpPor,"Essa pergunta somente sera ")
Aadd(aHelpPor,"considerada para o relatorio por ") 
Aadd(aHelpPor,"centro de custo ou item.")
Aadd(aHelpPor,"Caso queira considerar todas  ")
Aadd(aHelpPor,"as classes de valor,preencher esse campo ")
Aadd(aHelpPor,"com 'ZZZZZZZZZ'.")

Aadd(aHelpEng,"Enter the final value class code ")
Aadd(aHelpEng,"to be considered in the chosen ")
Aadd(aHelpEng,"entity balances. This question ")
Aadd(aHelpEng,"will only be considered for the ")
Aadd(aHelpEng,"report by cost center or item. ")
Aadd(aHelpEng,"Fill in this field by 'ZZZZZZZZZ' ")
Aadd(aHelpEng,"if you want to consider alll the  ")
Aadd(aHelpEng,"value class.")                                             

Aadd(aHelpSpa,"Informe el codigo del clase de valor ")
Aadd(aHelpSpa,"final que desea considerar en ")
Aadd(aHelpSpa,"los saldos de la entidad ")
Aadd(aHelpSpa,"seleccionada. Esta pregunta se ")
Aadd(aHelpSpa,"considerara solamente para el ")
Aadd(aHelpSpa,"informe por c.costo ou item.")
Aadd(aHelpSpa,"Si desea considerar todas las ")
Aadd(aHelpSpa,"clases de valor, rellene este campo ")
Aadd(aHelpSpa,"con 'ZZZZZZZZZ'.")                     

aAdd(aPergs,{"Classe de Valor Final ?"	,"¨Clase de Valor Final ?"	,"Final Value Class         ?"	,"mv_chz","C",aTamItem[1],0,0,"G",""			,"mv_par37","","","","","","","","","","","","","","","","","","","","","","","","","CTH","006","S","","",aHelpPor,aHelpEng,aHelpSpa})


aHelpPor :=	{"Tipo de saldo para impressão do demostrativo."}
aHelpSpa :=	{"Tipo de saldo para impressão do demostrativo."}
aHelpEng :=	{"Tipo de saldo para impressão do demostrativo."}

Aadd(aPergs,{"Tipo de Saldo?"			, "Tipo de Saldo?"			, "Tipo de Saldo?" 				,"mv_chz","C",1,0,0,"G"	,"VldTpSald( MV_PAR38 )","mv_par38","","","","","","","","","","","","","","","","","","","","","","","","","SLD","   ","S","","",aHelpPor,aHelpEng,aHelpSpa})

AjustaSx1("CTR165",aPergs)   

RestArea(aArea)

Return
