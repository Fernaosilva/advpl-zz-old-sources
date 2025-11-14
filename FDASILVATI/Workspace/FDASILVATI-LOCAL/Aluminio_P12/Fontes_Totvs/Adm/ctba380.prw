#INCLUDE "ctba380.ch" 
#Include "PROTHEUS.Ch"


// 17/08/2009 -- Filial com mais de 2 caracteres

Static aFormBatch:={}
Static nQtdEntid
Static _lDefTopCTB	:= IfDefTopCTB()

// TRADUÇÃO RELEASE P10 1.2 - 21/07/08
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CTBA380  ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 22.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo da Variacao Monetaria                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTBA380(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBA380()

Local nOpca 	:= 0
Local aSays 	:= {}, aButtons := {}	
Local aCols		:= {}

Local lCC		:= .T.
Local lIT		:= .T.
Local lCL		:= .T.
Local lEC05 	:= .T.
Local lEC06 	:= .T.
Local lEC07 	:= .T.
Local lEC08 	:= .T.
Local lEC09 	:= .T.
Local aRespEnt 	:= {}

Private cCadastro := STR0001 //"Calculo da Variacao Monetaria"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // Data de Apuracao                                 ³
//³ mv_par02 // Numero do Lote			                         ³
//³ mv_par03 // Numero do SubLote		                         ³
//³ mv_par04 // Numero do Documento                              ³
//³ mv_par05 // Cod. Historico Padrao                            ³
//³ mv_par06 // Da Conta  		        						 ³
//³ mv_par07 // Ate a Conta                             		 ³
//³ mv_par08 // Moedas        			                         ³
//³ mv_par09 // Qual Moeda?                                      ³
//³ mv_par10 // Tipo de Saldo 				                     ³
//³ mv_par11 // Desmembra Lcto ?  			                     ³
//³ mv_par12 // Considera Criterio - Moeda / Plano de Contas     ³
//³ mv_par13 // Considera Centro de Custo               				                     ³
//³ mv_par14 // Considera Item Contábil                   			                     ³
//³ mv_par15 // Considera Classe de Valor                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

CT380AJHlp("CTB380")

Pergunte("CTB380",.T.)

If nQtdEntid == NIL
	nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
EndIf

If CTBMovSaldo("CTT")
	dbSelectArea("CTT")
	If FieldPos("CTT_CCVM") <= 0 .or. FieldPos("CTT_CCRED") <= 0
		MsgAlert(STR0021,STR0022)	//"Verifique a criação dos campos CTT_CCVM e CTT_CCRED !"#"Contate o Administrador."
		lCC := .F.
	EndIf
EndIf
If CTBMovSaldo("CTD")
	dbSelectArea("CTD")
	If FieldPos("CTD_ITVM") <= 0 .or. FieldPos("CTD_ITRED") <= 0
		MsgAlert(STR0023,STR0022)	//"Verifique a criação dos campos CTD_ITVM e CTD_ITRED !"#"Contate o Administrador."
		lIT := .F.
	EndIf
EndIf
If CTBMovSaldo("CTH")
	dbSelectArea("CTH")
	If FieldPos("CTH_CLVM") <= 0 .or. FieldPos("CTH_CLRED") <= 0
		MsgAlert(STR0024,STR0022)	//"Verifique a criação dos campos CTH_CLVM e CTH_CLRED !"#"Contate o Administrador."
		lCL := .F.
	EndIf
EndIf

If nQtdEntid > 4
	dbSelectArea("CV0")
	If FieldPos("CV0_ECVM") <= 0 .or. FieldPos("CV0_ECRED") <= 0
		MsgAlert("Verifique a criação dos campos CVO_ECVM e CV0_ECRED !",STR0022)	//"Verifique a criação dos campos CTH_CLVM e CTH_CLRED !"#"Contate o Administrador."
		lEC05 := .F.
		lEC06 := .F.
		lEC07 := .F.
		lEC08 := .F.
		lEC09 := .F.
	EndIf
EndIf

If nQtdEntid > 4 .And. lEC05
	aRespEnt := Ct380Entid(nQtdEntid-4) //4 entidades bases : Conta / CC / Item / Classe de Valor
EndIf

Ct380Moedas(aCols)
        
AADD(aSays, STR0002) //"O programa objetiva apurar a diferenca cambial (Variacao Monetaria) das moedas fortes."
AADD(aSays, STR0003) //"O Criterio de conversao e informado no cadastro da propria moeda, podendo ser"
AADD(aSays, STR0004) //"confirmado na rotina de acordo com os parametros. Os criterios existentes sao :"
AADD(aSays, STR0005) //"Medio - a taxa simples entre as cotacoes diarias do periodo."
AADD(aSays, STR0006) //"Mensal - a taxa do ultimo dia do mes ou do periodo contabil."
AADD(aSays, STR0007) //"Diario - taxa no dia do efetivo lancamento contabil."
AADD(aSays, STR0008) //"Informado - taxa a ser utilizada e informada."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o log de processamento                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcLogIni( aButtons )

AADD(aButtons, { 5,.T., 	{|| (Pergunte("CTB380",.T. ),If(nQtdEntid > 4 .And. lEC05, Ct380Entid(nQtdEntid-4), NIL),Ct380Moedas(aCols), .T.) } } )
AADD(aButtons, { 18,.T., 	{|| Ct380StMdas(aCols) }, STR0014} ) //"Criterios das moedas"
AADD(aButtons, { 1,.T., 	{|| nOpca:= 1, If( ConaOk(),FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T., 	{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

IF nOpca == 1
	If FindFunction("CTBSERIALI")
		If !CTBSerialI("CTBPROC","OFF")
			Return
		Endif
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogAtu("INICIO")

	Processa({|lEnd| Ct380Proc(aCols,lCC,lIT,lCL,lEC05,lEC06,lEC07,lEC08,lEC09,aRespEnt)})

	If FindFunction("CTBSERIALI")
		CTBSerialF("CTBPROC","OFF")
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogAtu("FIM")

Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ca380Proc ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 22.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Recalculo valor lanc moeda forte                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ca380Proc()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CONA380                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct380Proc(aCols,lCC,lIT,lCL,lEC05,lEC06,lEC07,lEC08,lEC09,aRespEnt)

Local cHistorico 	:= ""
Local cLinha 		:= StrZero( 1, Len(CT2->CT2_LINHA) ) //"001"
Local cSeqLan  		:= StrZero( 0, Len(CT2->CT2_SEQLAN) )  //"000"
Local cDoc			:= ""
Local cTipo			:= ""
Local cMoeda		:= ""
Local cEmpOri		:= cEmpAnt
Local cFilOri		:= cFilAnt
Local cBloq			:= ""
Local cNumManLin 	:= CtbSoma1Li()		//Conteudo do parametro MV_NUMMAN convertido.
Local cAlias		:= ""
Local cFiltro		:= ""
Local cIndex		:= ""
Local cOrder		:= ""
                                                                                 
Local bHistorico                 

Local aValorLanc	:= {}

Local nSaldo, nSal1C, nSalMd, nCols, nCol
Local nInicio, nFim
Local CTF_LOCK		:= 0
Local nValorLanc	:= 0
Local nValor		:= 0
Local nIndex		:= 0
Local nGrava

//Variavel lFirst criada para verificar se eh a primeira vez que esta incluindo o 
//lancam. contabil. Se for a primeira vez (.T.),ira trazer 001 na linha. Se nao for 
//a primeira vez e for para repetir o lancamento anterior, ira atualizar a linha 
Local lFirst 		:= .T. 
Local lRet 			:= .F.
Local lAtSldBase	:= Iif(GetMv("MV_ATUSAL")== "S",.T.,.F.)                     
Local cCriter, nTaxa := 0, aColsOri, aMedias := CtbMedias(mv_par01)
Local __lCusto		:= .T. //CtbMovSaldo("CTT") .and. mv_par13 == 1 .and. lCC
Local __lItem	  	:= .T. //CtbMovSaldo("CTD") .and. mv_par14 == 1 .and. lIT
Local __lCLVL	  	:= .T. //CtbMovSaldo("CTH") .and. mv_par15 == 1 .and. lCL
Local aDatas		:= {}
Local dDataIni		:= CTOD("  /  /  ")
Local dDataFim		:= CTOD("  /  /  ")
Local lPodeGrv		:= .F.
Local aCampos		:={}

Local cArqTMP		:= ""
Local cContaRed		:= ""
Local cContaVM		:= ""
Local cCustoRed		:= ""
Local cCustoVM		:= ""
Local cItemRed		:= ""
Local cItemVM		:= ""
Local cClVlRed		:= ""
Local cClVLVM		:= ""
Local cOrdem		:= "1"

Local cFilCT1		:= ""
Local cFilCTT		:= ""
Local cFilCTD		:= ""
Local cFilCTH		:= ""
Local cFilCT7		:= ""
Local cFilCT3		:= ""
Local cFilCT4		:= ""
Local cFilCTI		:= ""
Local cFilCV0		:= ""
Local bTmpSeek
Local bTmpWhile
//variaveis para contemplar novas entidades contabeis
Local cPlanoEC05,cPlanoEC06,cPlanoEC07,cPlanoEC08,cPlanoEC09
Local cEC05Atu,cEC06Atu,cEC07Atu,cEC08Atu,cEC09Atu
Local cEC05VM,cEC06VM,cEC07VM,cEC08VM,cEC09VM
Local cEC05Red,cEC06Red,cEC07Red,cEC08Red,cEC09Red
Local __lEC05,__lEC06,__lEC07,__lEC08,__lEC09
Local cCodCubo := " "
Local aEntidades, cCodEntid, aOutros
Local nX
Local aEntid := Ctb380OEnt() 


//entidades de custo
DEFAULT lCC 		:= .F.
DEFAULT lIT 		:= .F.
DEFAULT lCL			:= .F.
//novas entidades serao consideradas
DEFAULT lEC05		:= .F.
DEFAULT lEC06		:= .F.
DEFAULT lEC07		:= .F.
DEFAULT lEC08		:= .F.
DEFAULT lEC09		:= .F.
DEFAULT aRespEnt 	:= {}

__lCusto	:= CtbMovSaldo("CTT") .and. mv_par13 == 1 .and. lCC
__lItem	  	:= CtbMovSaldo("CTD") .and. mv_par14 == 1 .and. lIT
__lCLVL	  	:= CtbMovSaldo("CTH") .and. mv_par15 == 1 .and. lCL
//verificar se sera considerado novas entidades contabeis
__lEC05		:= lEC05 .and. ( Len(aRespEnt) >= 1 .And. aRespEnt[1] )
__lEC06		:= lEC06 .and. ( Len(aRespEnt) >= 2 .And. aRespEnt[2] )
__lEC07		:= lEC07 .and. ( Len(aRespEnt) >= 3 .And. aRespEnt[3] )
__lEC08		:= lEC08 .and. ( Len(aRespEnt) >= 4 .And. aRespEnt[4] )
__lEC09		:= lEC09 .and. ( Len(aRespEnt) >= 5 .And. aRespEnt[5] )

If nQtdEntid > 4 .And. (__lEC05 .OR. __lEC06 .OR. __lEC07 .OR. __lEC08 .OR. __lEC09)
	Ct380Plano( @cPlanoEC05,@cPlanoEC06,@cPlanoEC07,@cPlanoEC08,@cPlanoEC09 )
EndIf

// Sub-Lote somente eh informado se estiver em branco
mv_par03 := If(Empty(GetMV("MV_SUBLOTE")), mv_par03, GetMV("MV_SUBLOTE"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Antes de iniciar o processamento, verifico os parametros ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
Case Empty(mv_par01) // Data de referencia nao preenchida.
	Help(" ",1,"NOCTBDTLP")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento com o erro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogAtu("ERRO","NOCTBDTLP",Ap5GetHelp("NOCTBDTLP"))

Case Empty(mv_par02)	// Lote nao preenchido
	Help(" ",1,"NOCT280LOT")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento com o erro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogAtu("ERRO","NOCT280LOT",Ap5GetHelp("NOCT280LOT"))

Case Empty(mv_par03) // Sub Lote nao preenchido
	Help(" ",1,"NOCTSUBLOT")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento com o erro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogAtu("ERRO","NOCTSUBLOT",Ap5GetHelp("NOCTSUBLOT"))

Case Empty(mv_par04)	// Documento nao preenchido.
	Help(" ",1,"NOCT280DOC")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento com o erro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogAtu("ERRO","NOCT280DOC",Ap5GetHelp("NOCT280DOC"))

Case Empty(mv_par05) // Historico Padrao nao preenchido
	Help(" ",1,"CTHPVAZIO")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento com o erro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogAtu("ERRO","CTHPVAZIO",Ap5GetHelp("CTHPVAZIO"))

Case Empty(mv_par06) .And. Empty(mv_par07)// Rateio inicial e final nao preenchidos. 	
	Help(" ",1,"NOCT280RT")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento com o erro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogAtu("ERRO","NOCT280RT",Ap5GetHelp("NOCT280RT"))

Case (mv_par08 == 2 .And. Empty(mv_par09)) .Or. Len(aCols) = 0 // Moeda especifica nao preenchida
	Help(" ",1,"NOCTMOEDA")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento com o erro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogAtu("ERRO","NOCTMOEDA",Ap5GetHelp("NOCTMOEDA"))

Case Empty(mv_par10) // Tipo de saldo nao preenchido
	Help(" ",1,"NO280TPSLD")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento com o erro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogAtu("ERRO","NO280TPSLD",Ap5GetHelp("NO280TPSLD"))

OtherWise
	lRet := .T.	
EndCase	

If lRet	//Verificar se o calendario esta aberto
	lRet	:= CtbValiDt(1,mv_par01,,mv_par10)
EndIf

If lRet // Parametros validos, posiciona o CT8 (Historico padrao)
	dbSelectArea("CT8")
	dbSetOrder(1)
	If !dbSeek(xFilial("CT8")+mv_par05)
		//Historico Padrao nao existe no cadastro.
		Help(" ",1,"CT280NOHP")	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o log de processamento com o erro  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ProcLogAtu("ERRO","CT280NOHP",Ap5GetHelp("CT280NOHP"))

		lRet := .F.
	Else
		cHistorico := ""
		If CT8->CT8_IDENT == 'C'
			cHistorico := Left(CT8->CT8_DESC,32)
			// Bloco para retornar a conta origem no historico
			bHistorico := {	||	Alltrim(cHistorico) + " " + StrZero(Month(mv_par01),2)+"/"+;
								StrZero(Year(mv_par01),4) } 
		Else
		    lRet	:= .F.  
		    Help(" ",1,"CT280NOHIS")	//Nao eh permitido escolher historico inteligente.		    

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o log de processamento com o erro  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcLogAtu("ERRO","CT280NOHIS",Ap5GetHelp("CT280NOHIS"))
			
		Endif	
	Endif                               		
Endif	                                

If lRet	                   
	// Se for moeda especifica e se a moeda for '01'. 
	If mv_par08 == 2 .And. mv_par09 == '01'
		lRet  := .F.
		cMensagem	:= STR0017	//"Moeda nao podera ser '01'
		MsgAlert(cMensagem)
	EndIf
EndIf

If ! lRet
	Return
Endif

CTP->(DbSetOrder(1))

dbSelectArea("CT1")
dbSetOrder(1)
cFilCT1   := xFilial("CT1")
dbSelectArea("CTT")
dbSetOrder(1)
cFilCTT	  := xFilial("CTT")
dbSelectArea("CTD")
dbSetOrder(1)
cFilCTD   := xFilial("CTD")
dbSelectArea("CTH")
dbSetOrder(1)
cFilCTH	  := xFilial("CTH")

dbSelectArea("CT7")
cFilCT7		:= xFilial("CT7")
dbSelectArea("CT3")
cFilCT3		:= xFilial("CT3")
dbSelectArea("CT4")
cFilCT4		:= xFilial("CT4")
dbSelectArea("CTI")
cFilCTI		:= xFilial("CTI")
dbSelectArea("CV0")
cFilCV0		:= xFilial("CV0")

DbSelectArea("CTO")
dbSeek(xFilial()+"01",.T.)

aColsOri := Aclone(aCols)
///////////////////////////////////////////////////////////////////////////////////////
aCampos := {}
//aAdd( aCampos, { SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO,SX3->X3_DECIMAL } )
aAdd( aCampos, { "CONTA", "C", TamSX3("CT1_CONTA")[1],0 } )
aAdd( aCampos, { "CUSTO", "C", TamSX3("CTT_CUSTO")[1],0 } )
aAdd( aCampos, { "ITEM" , "C", TamSX3("CTD_ITEM")[1] ,0 } )
aAdd( aCampos, { "CLVL" , "C", TamSX3("CTH_CLVL")[1] ,0 } )
aAdd( aCampos, { "ORDEM", "C", 1                     ,0 } )
aAdd( aCampos, { "TABELA","C", 3                     ,0 } )
For nCols := 1 to Len(aCols)
	aAdd( aCampos, { "VLR"+aCols[nCols][1], "N", 17                    ,2 } )
Next

cArqTmp		:= CriaTrab( aCampos, .t. )
dbUseArea( .t., __LocalDriver, cArqTmp, "TMP", .f., .f. )

IndRegua( "TMP", cArqTmp, "CONTA+ORDEM+CUSTO+ITEM+CLVL", , , "Indexando Temporario..." )
dbClearIndex()
dbSelectArea( "TMP" )
dbSetIndex(cArqTmp+OrdBagExt())
dbSetOrder(1)

If nQtdEntid > 4 .And. (__lEC05 .OR. __lEC06 .OR. __lEC07 .OR. __lEC08 .OR. __lEC09)
	If __lEC09
		cCodCubo := "09"
	ElseIf __lEC08
		cCodCubo := "08"
	ElseIf __lEC07
		cCodCubo := "07"
	ElseIf __lEC06
		cCodCubo := "06"
	ElseIf __lEC05
		cCodCubo := "05"
	Else
		cCodCubo := " "
	EndIf
EndIf


///////////////////////////////////////////////////////////////////////////////////////
#IFDEF TOP
	If TcSrvType() != "AS/400"
		cAlias	:= "QRYTMP"
 		
 		If Empty(cCodCubo)
			cQuery := " SELECT CT7_CONTA CONTA ,'' CUSTO,'' ITEM,'' CLVL, '4' ORDEM, 'CT7' TABELA "
			//cQuery += " ,CT1_CTAVM CTAVM,CT1_CTARED CTARED " 
			//cQuery += " ,'' CCVM, '' CCRED,'' ITVM,'' ITRED,'' CLVM,'' CLRED" 
			cQuery += " FROM "+RetSqlName("CT7")+" CT7, "+RetSqlName("CT1")+" CT1 "
			cQuery += " WHERE CT7.CT7_FILIAL = '"+xFilial("CT7")+"' "
			cQuery += " AND CT7.CT7_CONTA BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
			If mv_par08 == 2
				cQuery += " AND CT7_MOEDA IN ('01','"+mv_par09+"') "
			EndIf
			cQuery += " AND CT7_DATA <= '"+DTOS(mv_par01)+"' "
			cQuery += " AND CT7_TPSALD = '"+mv_par10+"' "
			cQuery += " AND CT7.D_E_L_E_T_ = '' "
			cQuery += " AND CT1.CT1_FILIAL = '"+xFilial("CT1")+"' "
			cQuery += " AND CT1.CT1_CONTA = CT7.CT7_CONTA "
			cQuery += " AND CT1.CT1_CLASSE = '2' AND CT1.CT1_CTAVM <> '' "
			cQuery += " AND CT1.D_E_L_E_T_ = '' "
			cQuery += " GROUP BY CT7_CONTA"
			//cQuery += " , CT1_CTAVM, CT1_CTARED "
			
			If __lCusto 
				cQuery += " UNION "
				cQuery += " SELECT CT3_CONTA CONTA ,CT3_CUSTO CUSTO,'' ITEM,'' CLVL, '3' ORDEM, 'CT3' TABELA "
				//cQuery += " ,CT1_CTAVM CTAVM,CT1_CTARED CTARED, CTT_CCVM CCVM, CTT_CCRED CCRED " 
				//cQuery += " ,'' ITVM,'' ITRED,'' CLVM,'' CLRED" 
				cQuery += " FROM "+RetSqlName("CT3")+" CT3, "+RetSqlName("CTT")+" CTT, "+RetSqlName("CT1")+" CT1 "
				cQuery += " WHERE CT3.CT3_FILIAL = '"+xFilial("CT3")+"' "
				cQuery += " AND CT3.CT3_CONTA BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
				If mv_par08 == 2
					cQuery += " AND CT3_MOEDA IN ('01','"+mv_par09+"') "
				EndIf
				cQuery += " AND CT3_DATA <= '"+DTOS(mv_par01)+"' "
				cQuery += " AND CT3_TPSALD = '"+mv_par10+"' "
				cQuery += " AND CT3.D_E_L_E_T_ = '' "
				cQuery += " AND CTT.CTT_FILIAL = '"+xFilial("CTT")+"' "
				cQuery += " AND CTT.CTT_CUSTO = CT3.CT3_CUSTO "
				cQuery += " AND CTT.CTT_CLASSE = '2' AND CTT.CTT_CCVM <> '' "
				cQuery += " AND CTT.D_E_L_E_T_ = '' "
				cQuery += " AND CT1.CT1_FILIAL = '"+xFilial("CT1")+"' "
				cQuery += " AND CT1.CT1_CONTA = CT3.CT3_CONTA "
				cQuery += " AND CT1.CT1_CLASSE = '2' AND CT1.CT1_CTAVM <> '' "
				cQuery += " AND CT1.D_E_L_E_T_ = '' "
				cQuery += " GROUP BY CT3_CONTA,CT3_CUSTO "
				//cQuery += " ,CT1_CTAVM,CT1_CTARED,CTT_CCVM,CTT_CCRED" 
			EndIf
			If __lItem
				cQuery += " UNION "
				cQuery += " SELECT CT4_CONTA CONTA ,CT4_CUSTO CUSTO,CT4_ITEM ITEM,'' CLVL,'2' ORDEM, 'CT4' TABELA "
				//cQuery += " ,CT1_CTAVM CTAVM,CT1_CTARED CTARED, CTT_CCVM CCVM, CTT_CCRED CCRED,CTD_ITVM ITVM,CTD_ITRED ITRED" 
				//cQuery += " ,'' CLVM,'' CLRED" 
				cQuery += " FROM "+RetSqlName("CT4")+" CT4, "+RetSqlName("CTD")+" CTD, "+RetSqlName("CTT")+" CTT, "+RetSqlName("CT1")+" CT1 "
				cQuery += " WHERE CT4.CT4_FILIAL = '"+xFilial("CT4")+"' "
				cQuery += " AND CT4.CT4_CONTA BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
				If mv_par08 == 2
					cQuery += " AND CT4_MOEDA IN ('01','"+mv_par09+"') "
				EndIf
				cQuery += " AND CT4_DATA <= '"+DTOS(mv_par01)+"' "
				cQuery += " AND CT4_TPSALD = '"+mv_par10+"' "
				cQuery += " AND CT4.D_E_L_E_T_ = '' "
				cQuery += " AND CTD.CTD_FILIAL = '"+xFilial("CTD")+"' "
				cQuery += " AND CTD.CTD_ITEM = CT4.CT4_ITEM "
				cQuery += " AND CTD.CTD_CLASSE = '2' AND CTD.CTD_ITVM <> '' "
				cQuery += " AND CTD.D_E_L_E_T_ = '' "
				cQuery += " AND CTT.CTT_FILIAL = '"+xFilial("CTT")+"' "
				cQuery += " AND CTT.CTT_CUSTO = CT4.CT4_CUSTO "
				cQuery += " AND CTT.CTT_CLASSE = '2' AND CTT.CTT_CCVM <> '' "
				cQuery += " AND CTT.D_E_L_E_T_ = '' "
				cQuery += " AND CT1.CT1_FILIAL = '"+xFilial("CT1")+"' "
				cQuery += " AND CT1.CT1_CONTA = CT4.CT4_CONTA "
				cQuery += " AND CT1.CT1_CLASSE = '2' AND CT1.CT1_CTAVM <> '' "
				cQuery += " AND CT1.D_E_L_E_T_ = '' "
				cQuery += " GROUP BY CT4_CONTA,CT4_CUSTO, CT4_ITEM "
				//cQuery += " ,CT1_CTAVM,CT1_CTARED,CTT_CCVM,CTT_CCRED,CTD_ITVM,CTD_ITRED" 
			EndIf
			If __lClvl
				cQuery += " UNION "
				cQuery += " SELECT CTI_CONTA CONTA ,CTI_CUSTO CUSTO,CTI_ITEM ITEM,CTI_CLVL CLVL,'1' ORDEM, 'CTI' TABELA "
				//cQuery += " ,CT1_CTAVM CTAVM,CT1_CTARED CTARED, CTT_CCVM CCVM, CTT_CCRED CCRED,CTD_ITVM ITVM,CTD_ITRED ITRED,CTH_CLVM CLVM,CTH_CLRED CLRED" 
				cQuery += " FROM "+RetSqlName("CTI")+" CTI, "+RetSqlName("CTH")+" CTH, "+RetSqlName("CTD")+" CTD, "+RetSqlName("CTT")+" CTT, "+RetSqlName("CT1")+" CT1 "
				cQuery += " WHERE CTI.CTI_FILIAL = '"+xFilial("CTI")+"' "
				cQuery += " AND CTI.CTI_CONTA BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
				If mv_par08 == 2
					cQuery += " AND CTI_MOEDA IN ('01','"+mv_par09+"') "
				EndIf
				cQuery += " AND CTI_DATA <= '"+DTOS(mv_par01)+"' "
				cQuery += " AND CTI_TPSALD = '"+mv_par10+"' "
				cQuery += " AND CTI.D_E_L_E_T_ = '' "
				cQuery += " AND CTH.CTH_FILIAL = '"+xFilial("CTH")+"' "
				cQuery += " AND CTH.CTH_CLVL = CTI.CTI_CLVL "
				cQuery += " AND CTH.CTH_CLASSE = '2' AND CTH.CTH_CLVM <> '' "
				cQuery += " AND CTH.D_E_L_E_T_ = '' "
				cQuery += " AND CTD.CTD_FILIAL = '"+xFilial("CTD")+"' "
				cQuery += " AND CTD.CTD_ITEM = CTI.CTI_ITEM "
				cQuery += " AND CTD.CTD_CLASSE = '2' AND CTD.CTD_ITVM <> '' "
				cQuery += " AND CTD.D_E_L_E_T_ = ''  "
				cQuery += " AND CTT.CTT_FILIAL = '"+xFilial("CTT")+"' "
				cQuery += " AND CTT.CTT_CUSTO = CTI.CTI_CUSTO "
				cQuery += " AND CTT.CTT_CLASSE = '2' AND CTT.CTT_CCVM <> '' "
				cQuery += " AND CTT.D_E_L_E_T_ = '' "
				cQuery += " AND CT1.CT1_FILIAL = '"+xFilial("CT1")+"' "
				cQuery += " AND CT1.CT1_CONTA = CTI.CTI_CONTA "
				cQuery += " AND CT1.CT1_CLASSE = '2' AND CT1.CT1_CTAVM <> '' "
				cQuery += " AND CT1.D_E_L_E_T_ = ''  "
				cQuery += " GROUP BY CTI_CONTA,CTI_CUSTO, CTI_ITEM,CTI_CLVL "
				//cQuery += " ,CT1_CTAVM,CT1_CTARED,CTT_CCVM,CTT_CCRED,CTD_ITVM,CTD_ITRED,CTH_CLVM,CTH_CLRED" 
			EndIf
			
			cQuery += " ORDER BY CONTA,ORDEM,CUSTO,ITEM,CLVL "
			
		Else
			//quando possuir entidades contabeis adicionais
			cQuery := " SELECT DISTINCT CVX_NIV01 CONTA ,CVX_NIV02 CUSTO,CVX_NIV03 ITEM,CVX_NIV04 CLVL, '9' ORDEM, 'CVX' TABELA "
			For nX := 5 To Val(cCodCubo)
				cQuery += ", CVX_NIV"+StrZero(nX,2)+ " EC"+StrZero(nX,2)
			Next
			cQuery += " FROM "+RetSqlName("CVX")+" CVX, "+RetSqlName("CT1")+" CT1 "
	//		cQuery += " , "+RetSqlName("CV0")+" CV0 "

			//AQUI ALTEREI

            If __lEC09
				//--linkar com cadastro de Entidade 09 que tenha entidade de variacao monetaria
				cQuery += ", ( SELECT * FROM "+RetSqlName("CV0")+ " CV0_09 "
				cQuery += "		  WHERE CV0_09.CV0_FILIAL = '"+xFilial("CV0")+"' "
				cQuery += "         AND CV0_09.CV0_PLANO = '09' AND CV0_09.CV0_CLASSE = '2' AND CV0_09.CV0_ECVM <> ' ' "
				cQuery += "         AND CV0_09.D_E_L_E_T_ = ' ' "
				cQuery += "   ) CUBO09 "
			EndIf

            If __lEC08
				//--linkar com cadastro de Entidade 08 que tenha entidade de variacao monetaria
				cQuery += ", ( SELECT * FROM "+RetSqlName("CV0")+ " CV0_08 "
				cQuery += "		  WHERE CV0_08.CV0_FILIAL = '"+xFilial("CV0")+"' "
				cQuery += "         AND CV0_08.CV0_PLANO = '08' AND CV0_08.CV0_CLASSE = '2' AND CV0_08.CV0_ECVM <> ' ' "
				cQuery += "         AND CV0_08.D_E_L_E_T_ = ' ' "
				cQuery += "   ) CUBO08 "
			EndIf
			
            If __lEC07
				//--linkar com cadastro de Entidade 07 que tenha entidade de variacao monetaria
				cQuery += ", ( SELECT * FROM "+RetSqlName("CV0")+ " CV0_07 "
				cQuery += "		  WHERE CV0_07.CV0_FILIAL = '"+xFilial("CV0")+"' "
				cQuery += "         AND CV0_07.CV0_PLANO = '07' AND CV0_07.CV0_CLASSE = '2' AND CV0_07.CV0_ECVM <> ' ' "
				cQuery += "         AND CV0_07.D_E_L_E_T_ = ' ' "
				cQuery += "   ) CUBO07 "
			EndIf
			
			If __lEC06
				//--linkar com cadastro de Entidade 06 que tenha entidade de variacao monetaria
				cQuery += ", ( SELECT * FROM "+RetSqlName("CV0")+ " CV0_06 "
				cQuery += "		  WHERE CV0_06.CV0_FILIAL = '"+xFilial("CV0")+"' "
				cQuery += "         AND CV0_06.CV0_PLANO = '06' AND CV0_06.CV0_CLASSE = '2' AND CV0_06.CV0_ECVM <> ' ' "
				cQuery += "         AND CV0_06.D_E_L_E_T_ = ' ' "
				cQuery += "   ) CUBO06 "
			EndIf
	
			If __lEC05
				//--linkar com cadastro de Entidade 05 que tenha entidade de variacao monetaria
				cQuery += ", ( SELECT * FROM "+RetSqlName("CV0")+ " CV0_05 "
				cQuery += "		  WHERE CV0_05.CV0_FILIAL = '"+xFilial("CV0")+"' "
				cQuery += "         AND CV0_05.CV0_PLANO = '05' AND CV0_05.CV0_CLASSE = '2' AND CV0_05.CV0_ECVM <> ' ' "
				cQuery += "         AND CV0_05.D_E_L_E_T_ = ' ' "
				cQuery += "   ) CUBO05 "
			EndIf
			
			If __lCusto
				cQuery += " ,"+RetSqlName("CTT")+" CTT "
			EndIf	
			If __lItem
				cQuery += " ,"+RetSqlName("CTD")+" CTD "
			EndIf	
			If __lClvl
				cQuery += " ,"+RetSqlName("CTH")+" CTH "
			EndIf
			cQuery += " WHERE CVX.CVX_FILIAL = '"+xFilial("CVX")+"' "
			cQuery += " AND CVX_CONFIG = '"+cCodCubo+"'
			cQuery += " AND CVX.CVX_NIV01 BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
			//If mv_par08 == 2
				//cQuery += " AND CVX_MOEDA IN ('01','"+mv_par09+"') "
			cQuery += " AND CVX_MOEDA = '01' "
			//EndIf
			cQuery += " AND CVX_DATA <= '"+DTOS(mv_par01)+"' "
			cQuery += " AND CVX_TPSALD = '"+mv_par10+"' "
			cQuery += " AND CVX.D_E_L_E_T_ = ' ' "

            If __lEC09
				//--linkar com cadastro de Entidade 09 que tenha entidade de variacao monetaria
				cQuery += " AND ( CUBO09.CV0_CODIGO = CVX_NIV09 OR CVX_NIV09 = ' ' )"
			EndIf

            If __lEC08
				//--linkar com cadastro de Entidade 08 que tenha entidade de variacao monetaria
				cQuery += " AND ( CUBO08.CV0_CODIGO = CVX_NIV08 OR CVX_NIV08 = ' ' )"
			EndIf
			
            If __lEC07
				//--linkar com cadastro de Entidade 07 que tenha entidade de variacao monetaria
				cQuery += " AND ( CUBO07.CV0_CODIGO = CVX_NIV07 OR CVX_NIV07 = ' ' )"
			EndIf
			
			If __lEC06
				//--linkar com cadastro de Entidade 06 que tenha entidade de variacao monetaria
				cQuery += " AND ( CUBO06.CV0_CODIGO = CVX_NIV06 OR CVX_NIV06 = ' ' )"
			EndIf
	
			If __lEC05
				//--linkar com cadastro de Entidade 05 que tenha entidade de variacao monetaria
				cQuery += " AND ( CUBO05.CV0_CODIGO = CVX_NIV05 OR CVX_NIV05 = ' ' )"
			EndIf

			If __lClvl
				//--linkar com cadastro de classe de valor que tenha classe de variacao monetaria
				cQuery += " AND CTH_FILIAL = '"+xFilial("CTH")+"' "
				cQuery += " AND CTH.CTH_CLVL = CVX_NIV04 "
				cQuery += " AND CTH.CTH_CLASSE = '2' AND CTH.CTH_CLVM <> ' ' "
				cQuery += " AND CTH.D_E_L_E_T_ = ' ' "
			EndIf
			
			If __lItem
				//--linkar com cadastro de item contabil que tenha item contabil de variacao monetaria
				cQuery += " AND CTD_FILIAL = '"+xFilial("CTD")+"' "
				cQuery += " AND CTD.CTD_ITEM = CVX_NIV03 "
				cQuery += " AND CTD.CTD_CLASSE = '2' AND CTD.CTD_ITVM <> ' ' "
				cQuery += " AND CTD.D_E_L_E_T_ = ' ' "
			EndIf
			
			If __lCusto
				//--linkar com cadastro de centro de custo que tenha centro de custo de variacao monetaria			
				cQuery += " AND CTT_FILIAL = '"+xFilial("CTT")+"' "
				cQuery += " AND CTT.CTT_CUSTO = CVX_NIV02 "
				cQuery += " AND CTT.CTT_CLASSE = '2' AND CTT.CTT_CCVM <> ' ' "
				cQuery += " AND CTT.D_E_L_E_T_ = ' ' "
			EndIf
			
			//--linkar com Plano de Contas  que tenha conta de variacao monetaria			
			cQuery += " AND CT1_FILIAL = '"+xFilial("CT1")+"' "
			cQuery += " AND CT1.CT1_CONTA = CVX_NIV01 "
			cQuery += " AND CT1.CT1_CLASSE = '2' AND CT1.CT1_CTAVM <> ' ' "
			cQuery += " AND CT1.D_E_L_E_T_ = ' ' "


			cQuery += " ORDER BY CONTA,ORDEM,CUSTO,ITEM,CLVL"
			For nX := 5 To Val(cCodCubo)
				cQuery += ", EC"+StrZero(nX,2)
			Next

		EndIf
		
		cQuery := ChangeQuery(cQuery)
			
		If Select("QRYTMP") > 0
			dbSelectArea("QRYTMP")
			dbCloseArea()
		EndIf
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYTMP",.T.,.T.)						
		
		dbSelectArea("QRYTMP")				
		
	Else
#ENDIF 
	cAlias	:= "TMP"
	dbSelectArea("CT1")
	dbSetOrder(1)
	cOrder	:= IndexKey()	
	dbSetOrder(3)           
	cFiltro	:= "CT1_FILIAL = '"+xFilial("CT1") +"' .AND. "
	cFiltro	+= "CT1_CLASSE = '2' .AND. CT1_CTAVM <> ' ' .AND. "
	cFiltro	+= "CT1_CONTA >= '" + mv_par06+"' .AND. CT1_CONTA <= '" + mv_par07 +"'" 	
	cIndex  := CriaTrab(nil,.f.)		                                     
	IndRegua("CT1",cIndex,cOrder,,cFiltro,/*STR0016*/)		
	nIndex	:= RetIndex("CT1")
	dbSelectArea("CT1")
	dbSetIndex(cIndex+OrdBagExt())	
	dbSetOrder(nIndex+1)
	dbGoTop()			
	
	dbSelectArea("CTT")
	dbSetOrder(1)
	dbSelectArea("CTD")
	dbSetOrder(1)
	dbSelectArea("CTH")
	dbSetOrder(1)

	While CT1->(!Eof()) .and. CT1->CT1_CONTA <= mv_par07
		If __lClVl
			dbSelectArea("CTI")
			dbSetOrder(2)
			If dbSeek(cFilCTI+CT1->CT1_CONTA,.F.)
				cCustoAtu := ""
				cItemAtu  := ""
				cClVlAtu  := ""				
				While CTI->(!Eof()) .and. CTI->CTI_FILIAL == cFilCTI .and. CTI->CTI_CONTA == CT1->CT1_CONTA .and. CTI->CTI_DATA <= mv_par01
					If __lCusto .and. cCustoAtu <> CTI->CTI_CUSTO
						CTT->(dbSeek(cFilCTT+CTI->CTI_CUSTO,.T.))
						If Empty(CTT->CTT_CCVM)
							CTI->(dbSeek(Soma1(CTI_FILIAL+CTI_CONTA+CTI_CUSTO+CTI_ITEM+CTI_CLVL),.T.))
							Loop
						EndIf
						cCustoAtu := CTT->CTT_CUSTO
					EndIf
					If __lItem .and. cItemAtu <> CTI->CTI_ITEM
						CTD->(dbSeek(cFilCTD+CTI->CTI_ITEM,.T.))
						If Empty(CTD->CTD_ITVM)
							CTI->(dbSeek(Soma1(CTI_FILIAL+CTI_CONTA+CTI_CUSTO+CTI_ITEM+CTI_CLVL),.T.))
							Loop
						EndIf
						cITEMAtu := CTD->CTD_ITEM
					EndIf
					If __lClVl .and. cClVlAtu <> CTH->CTH_CLVL
						CTD->(dbSeek(cFilCTH+CTI->CTI_CLVL,.T.))							
						If Empty(CTH->CTH_CLVM)
							CTI->(dbSeek(Soma1(CTI_FILIAL+CTI_CONTA+CTI_CUSTO+CTI_ITEM+CTI_CLVL),.T.))
							Loop
						EndIf
						cCLVLAtu := CTH->CTH_CLVL
					EndIf
					If TMP->(!dbSeek(CTI->(CTI_CONTA+"1"+CTI_CUSTO+CTI_ITEM+CTI_CLVL),.F.))
						RecLock("TMP",.T.)
						CONTA := CTI->CTI_CONTA
						CUSTO := CTI->CTI_CUSTO
						ITEM  := CTI->CTI_ITEM
						CLVL  := CTI->CTI_CLVL
						ORDEM := "1"
						TABELA:= "CTI"
					EndIf										
					CTI->(dbSeek(Soma1(CTI_FILIAL+CTI_CONTA+CTI_CUSTO+CTI_ITEM+CTI_CLVL),.T.))
				EndDo
			EndIf
		EndIf
		If __lItem
			dbSelectArea("CT4")
			dbSetOrder(2)
			If dbSeek(cFilCT4+CT1->CT1_CONTA,.F.)
				cCustoAtu := ""
				cItemAtu  := ""
				While CT4->(!Eof()) .and. CT4->CT4_FILIAL == cFilCT4 .and. CT4->CT4_CONTA == CT1->CT1_CONTA .and. CT4->CT4_DATA <= mv_par01
					If __lCusto .and. cCustoAtu <> CT4->CT4_CUSTO
						CTT->(dbSeek(cFilCTT+CT4->CT4_CUSTO,.T.))							
						If Empty(CTT->CTT_CCVM)
							CT4->(dbSeek(Soma1(CT4_FILIAL+CT4_CONTA+CT4_CUSTO+CT4_ITEM),.T.))
							Loop
						EndIf
						cCustoAtu := CTT->CTT_CUSTO
					EndIf
					If __lItem .and. cItemAtu <> CT4->CT4_ITEM
						CTD->(dbSeek(cFilCTD+CT4->CT4_ITEM,.T.))
						If Empty(CTD->CTD_ITVM)
							CT4->(dbSeek(Soma1(CT4_FILIAL+CT4_CONTA+CT4_CUSTO+CT4_ITEM),.T.))
							Loop
						EndIf
						cITEMAtu := CTD->CTD_ITEM
					EndIf
					If TMP->(!dbSeek(CT4->(CT4_CONTA+"2"+CT4_CUSTO+CT4_ITEM),.F.))
						RecLock("TMP",.T.)
						CONTA := CT4->CT4_CONTA
						CUSTO := CT4->CT4_CUSTO
						ITEM  := CT4->CT4_ITEM
						ORDEM := "2"
						TABELA:= "CT4"
					EndIf										
					CT4->(dbSeek(Soma1(CT4_FILIAL+CT4_CONTA+CT4_CUSTO+CT4_ITEM),.T.))
				EndDo
			EndIf
		EndIf
		If __lCusto
			dbSelectArea("CT3")
			dbSetOrder(2)
			If dbSeek(cFilCT3+CT1->CT1_CONTA,.F.)
				cCustoAtu := ""
				While CT3->(!Eof()) .and. CT3->CT3_FILIAL == cFilCT3 .and. CT3->CT3_CONTA == CT1->CT1_CONTA .and. CT3->CT3_DATA <= mv_par01
					If __lCusto .and. cCustoAtu <> CT3->CT3_CUSTO
						CTT->(dbSeek(cFilCTT+CT3->CT3_CUSTO,.T.))							
						If Empty(CTT->CTT_CCVM)
							CT3->(dbSeek(Soma1(CT3_FILIAL+CT3_CONTA+CT3_CUSTO),.T.))
							Loop
						EndIf
						cCustoAtu := CTT->CTT_CUSTO
					EndIf
					If TMP->(!dbSeek(CT3->(CT3_CONTA+"3"+CT3_CUSTO),.F.))
						RecLock("TMP",.T.)
						CONTA := CT3->CT3_CONTA
						CUSTO := CT3->CT3_CUSTO
						ORDEM := "3"
						TABELA:= "CT3"
					EndIf										
					CT3->(dbSeek(Soma1(CT3_FILIAL+CT3_CONTA+CT3_CUSTO),.T.))
				EndDo
			EndIf
		EndIf
		dbSelectArea("CT7")
		dbSetOrder(2)
		If dbSeek(cFilCT7+CT1->CT1_CONTA,.F.)
			If TMP->(!dbSeek(CT7->CT7_CONTA+"4",.F.))
				RecLock("TMP",.T.)
				CONTA := CT7->CT7_CONTA
				ORDEM := "4"                         
				TABELA:= "CT7"
			EndIf										
		EndIf

    	CT1->(dbSkip())
	EndDo
#IFDEF TOP 
	EndIf
#ENDIF
/*
Completa a array de moedas */
CTO->(DbGoBottom())
aColsTmp := Array(Val(CTO->CTO_MOEDA) - 1)
Afill(aColsTmp,{})
If Len(aColsTmp) > Len(aCols)
	For nCol := 1 To Len(aCols)
		aColsTmp[Val(aCols[nCol,1]) - 1] := aClone(aCols[nCol])
	Next
	aCols := Aclone(aColsTmp)
Endif
	
/*-*/
cContaAtu := ""
cCustoAtu := ""
cItemAtu  := ""
cClvlAtu  := ""
cEC05Atu  := ""
cEC06Atu  := ""
cEC07Atu  := ""
cEC08Atu  := ""
cEC09Atu  := ""

// Adiciono a Moeda 1 pois eh necessario para o laco de gravacao na funcao GravaLanc
// e Depois ordeno a matriz
DbSelectArea(cAlias)
dbGoTop()
While (cAlias)->(!Eof())
            
	nInicio := If(mv_par08 = 1, 2, Val(mv_par09))               	
	
	nFim := Val( aCols[Len(aCols)][1] ) //nInicio
	
	If cContaAtu <> (cAlias)->CONTA .And. CT1->(dbSeek(cFilCT1+(cAlias)->CONTA))
		cContaAtu := (cAlias)->CONTA
		
		If !Empty(CT1->CT1_CTARED)
			cContaRed := CT1->CT1_CTARED
		Else
			cContaRed := CT1->CT1_CONTA
		Endif
		cContaVM	:= CT1->CT1_CTAVM
	EndIf    
	If __lCusto
		If cCustoAtu <> (cAlias)->(CUSTO)
			cCustoAtu := (cAlias)->CUSTO
			If CTT->(dbSeek(cFilCTT+(cAlias)->CUSTO))
				If !Empty(CTT->CTT_CCRED)
					cCustoRed := CTT->CTT_CCRED
				Else
					cCustoRed := CTT->CTT_CUSTO
				Endif
				cCustoVM  := CTT->CTT_CCVM
			EndIf
		EndIf
	Else
		cCustoVM  := ""
		cCustoRed := ""
	EndIf
	If __lItem
		If cItemAtu <> (cAlias)->(ITEM)
			cItemAtu := (cAlias)->ITEM
			If CTD->(dbSeek(cFilCTD+(cAlias)->ITEM))	
				If !Empty(CTD->CTD_ITRED)
					cItemRed := CTD->CTD_ITRED
				Else
					cItemRed := CTD->CTD_ITEM
				Endif
				cItemVM  := CTD->CTD_ITVM
			EndIf
		EndIf
	Else
		cItemVM  := ""
		cItemRed := ""				
	EndIf
	If __lClVl
		If cClVlAtu <> (cAlias)->(CLVL)
			cClVlAtu := (cAlias)->CLVL
			If CTH->(dbSeek(cFilCTH+(cAlias)->CLVL))
				If !Empty(CTH->CTH_CLRED)
					cClVlRed := CTH->CTH_CLRED
				Else
					cClVlRed := CTH->CTH_CLVL
				Endif
				cClVlVM  := CTH->CTH_CLVM
			EndIf
		EndIf
	Else
		cClVlVM  := ""
		cClVlRed := ""				
	EndIf
    If __lEC05 .And. !Empty(cPlanoEC05)
    	If cEC05Atu <> (cAlias)->EC05
			cEC05Atu := (cAlias)->EC05
			If CV0->(dbSeek( cFilCV0+cPlanoEC05+(cAlias)->EC05))
				If !Empty(CV0->CV0_ECRED)
					cEC05Red := CV0->CV0_ECRED
				Else
					cEC05Red := CV0->CV0_CODIGO
				Endif
				cEC05VM  := CV0->CV0_ECVM
			EndIf
		EndIf
	Else
		cEC05VM  := ""
		cEC05Red := ""				
	EndIf
    If __lEC06 .And. !Empty(cPlanoEC06)
		If cEC06Atu <> (cAlias)->EC06
			cEC06Atu := (cAlias)->EC06
			If CV0->(dbSeek( cFilCV0+cPlanoEC06+(cAlias)->EC06))
				If !Empty(CV0->CV0_ECRED)
					cEC06Red := CV0->CV0_ECRED
				Else
					cEC06Red := CV0->CV0_CODIGO
				Endif
				cEC06VM  := CV0->CV0_ECVM
			EndIf
		EndIf
	Else
		cEC06VM  := ""
		cEC06Red := ""				
	EndIf
    If __lEC07 .And. !Empty(cPlanoEC07)
		If cEC07Atu <> (cAlias)->EC07
			cEC07Atu := (cAlias)->EC07
			If CV0->(dbSeek( cFilCV0+cPlanoEC07+(cAlias)->EC07))
				If !Empty(CV0->CV0_ECRED)
					cEC07Red := CV0->CV0_ECRED
				Else
					cEC07Red := CV0->CV0_CODIGO
				Endif
				cEC07VM  := CV0->CV0_ECVM
			EndIf
		EndIf
	Else
		cEC07VM  := ""
		cEC07Red := ""				
	EndIf
    If __lEC08 .And. !Empty(cPlanoEC08)
		If cEC08Atu <> (cAlias)->EC08
			cEC08Atu := (cAlias)->EC08
			If CV0->(dbSeek( cFilCV0+cPlanoEC08+(cAlias)->EC08))			
				If !Empty(CV0->CV0_ECRED)
					cEC08Red := CV0->CV0_ECRED
				Else
					cEC08Red := CV0->CV0_CODIGO
				Endif
				cEC08VM  := CV0->CV0_ECVM
			EndIf
		EndIf
	Else
		cEC08VM  := ""
		cEC08Red := ""				
	EndIf
    If __lEC09 .And. !Empty(cPlanoEC09)
		If cEC09Atu <> (cAlias)->EC09
			cEC09Atu := (cAlias)->EC09
			If CV0->(dbSeek( cFilCV0+cPlanoEC09+(cAlias)->EC09))
				If !Empty(CV0->CV0_ECRED)
					cEC09Red := CV0->CV0_ECRED
				Else
					cEC09Red := CV0->CV0_CODIGO
				Endif
				cEC09VM  := CV0->CV0_ECVM
			EndIf
		EndIf
	Else
		cEC09VM  := ""
		cEC09Red := ""				
	EndIf
	For nGrava := 1 To If(mv_par11 = 1, 2, 1)	
		For nCol := nInicio To nFim
			nCols	:= nCol-1	  //Para pegar a posicao correta do Acols
			cMoeda	:= aCols[nCols][1]

			If mv_par12 = 2   //considera criterio do plano de contas
				If CT1->CT1_NORMAL = "1"  //conta devedora
					cCriter := &("CT1->CT1_CVD" + cMoeda)
					IF cCriter != "A"
						If cCriter = "1" .And. CTP->(DbSeek(xFilial()+DTOS(mv_par01)+cMoeda))
							nTaxa := CTP->CTP_TAXA
						ElseIf cCriter $ "2/8"
							nTaxa := aMedias[nCols+1]
						ElseIf cCriter $ "3/7"
							aDatas 	:= CTBPeriodos(cMoeda,mv_par01,,, .F. )		// Retorna data inicial e final
						dbSelectArea("CTP")
						dbSetOrder(1)
							If MsSeek(xFilial()+DTOS(aDatas[1][2])+cMoeda)
								cBloq := If(cBloq = Nil, CTP->CTP_BLOQ, cBloq)
								If  cBloq <> "1"	// Moeda não bloqueada
								nTaxa := CTP->CTP_TAXA
								EndIf
							EndIf
							dbSelectArea(cAlias)
						Endif
						If cCriter <> "4" .And. nTaxa <> 0
							aCols[nCols][2] := cCriter
							aCols[nCols][6] := nTaxa
						Else
							aCols[nCols][2] := aColsOri[nCols][2]
							aCols[nCols][6] := aColsOri[nCols][6]
						Endif
					Endif
				Else
					//conta credora
					cCriter := &("CT1->CT1_CVC" + cMoeda)
					IF cCriter != "A"
						If cCriter = "1" .And. CTP->(DbSeek(xFilial()+DTOS(mv_par01)+cMoeda))
							nTaxa := CTP->CTP_TAXA
						ElseIf cCriter $ "2/8"
							nTaxa := aMedias[nCols+1]
						ElseIf cCriter $ "3/7" 
							aDatas 	:= CTBPeriodos(cMoeda,mv_par01,,, .F. )		// Retorna data inicial e final	
							dbSelectArea("CTP")
							dbSetOrder(1)                                            
							If MsSeek(xFilial()+DTOS(aDatas[1][2])+cMoeda)
								cBloq := If(cBloq = Nil, CTP->CTP_BLOQ, cBloq)
								If cBloq <> "1"	// Moeda não bloqueada
									nTaxa := CTP->CTP_TAXA 
								EndIf
							EndIf	
							dbSelectArea(cAlias)
						Endif
						If cCriter <> "4" .And. nTaxa <> 0
							aCols[nCols][2] := cCriter
							aCols[nCols][6] := nTaxa
						Else
							aCols[nCols][2] := aColsOri[nCols][2]
							aCols[nCols][6] := aColsOri[nCols][6]
						Endif
					EndIf
				EndIf		
			Endif
	 		
			//Se utilizar criterio de conversao medio, calcula pelo movimento do periodo.
			If cCriter == "8"                       	
				aDatas 	:= CTBPeriodos("01",mv_par01,,, .F. )		// Retorna data inicial e final
				dDataIni:= aDatas[1][1]
				dDataFim:= aDatas[1][2]		
				If __lClVl .and. (cAlias)->TABELA == "CTI"
					nSaldo := MovClass((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,dDataIni,dDataFim,"01",mv_par10,3)
				ElseIf __lItem .and. (cAlias)->TABELA == "CT4"
					nSaldo := MovItem((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,dDataIni,dDataFim,"01",mv_par10,3)
				ElseIf __lCusto .and. (cAlias)->TABELA == "CT3"
					nSaldo := MovCusto((cAlias)->CONTA,(cAlias)->CUSTO,dDataIni,dDataFim,"01",mv_par10,3)
				Else
					nSaldo := MovConta((cAlias)->CONTA,dDataIni,dDataFim,"01",mv_par10,3)
				EndIf
			Else
				If Empty(cCodCubo)  //usa tabelas basicas de saldo CTB	
					//recupera o saldo na moeda 01 na data do calculo da variacao (mv_par01)
					//para o tipo de saldo indicado pelo parametro mv_par10
					If  __lClvl .and. (cAlias)->TABELA == "CTI"
						nSaldo := SaldoCTI((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,mv_par01,"01",mv_par10)[1]
					ElseIf __lItem .and. (cAlias)->TABELA == "CT4"
						nSaldo := SaldoCT4((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,mv_par01,"01",mv_par10)[1]
					ElseIf __lCusto .and.  (cAlias)->TABELA == "CT3"
						nSaldo := SaldoCT3((cAlias)->CONTA,(cAlias)->CUSTO,mv_par01,"01",mv_par10)[1]
					Else
						nSaldo := SaldoCt7((cAlias)->CONTA,mv_par01,"01",MV_PAR10)[1]
					EndIf
				Else
					//recupera saldo a partir do cubo contabil (tabela CVX)
					//recupera o saldo na moeda 01 na data do calculo da variacao (mv_par01)
					aEntidades := {}
					For nX := 1 TO Val(cCodCubo)
						cCodEntid := " "
						If nX == 1
							cCodEntid := (cAlias)->CONTA
						ElseIf nX == 2
							cCodEntid := (cAlias)->CUSTO
						ElseIf nX == 3
							cCodEntid := (cAlias)->ITEM
						ElseIf nX == 4
							cCodEntid := (cAlias)->CLVL
						Else
							cCodEntid := (cAlias)->&( "EC"+StrZero(nX,2) )
						EndIf
						aAdd(aEntidades, cCodEntid)
					Next
                    nSaldo := CtSldCubo(cCodCubo,aEntidades,mv_par01,"01",MV_PAR10) //moeda 01 e tipo de saldo em MV_PAR10                  
				EndIf
			EndIf
			//Converte o saldo pela taxa da moeda contido em aCols[nCols][6]
			nSal1C := Round(NoRound(nSaldo / aCols[nCols][6], 3),2)
			
			If cCriter == "8"     
				aDatas 	:= CTBPeriodos(aCols[nCols][1],mv_par01,,, .F. )		// Retorna data inicial e final
				dDataIni:= aDatas[1][1]
				dDataFim:= aDatas[1][2]		
			
				
				If  __lClvl .and. (cAlias)->TABELA == "CTI"
					nSalMd := MovClass((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,dDataIni,dDataFim,aCols[nCols][1],mv_par10,3)
				ElseIf __lItem .and.  (cAlias)->TABELA == "CT4"
					nSalMd := MovItem((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,dDataIni,dDataFim,aCols[nCols][1],mv_par10,3)
				ElseIf  __lCusto .and. (cAlias)->TABELA == "CT3"
					nSalMd := MovCusto((cAlias)->CONTA,(cAlias)->CUSTO,dDataIni,dDataFim,aCols[nCols][1],mv_par10,3)
				Else
					nSalMd := MovConta((cAlias)->CONTA,dDataIni,dDataFim,aCols[nCols][1],mv_par10,3)
				EndIf
			Else
				//recupera o saldo na moeda contido em aCols[nCols][6] na data do calculo da variacao (mv_par01)
				//para tipo de saldo 
				If Empty(cCodCubo)  //usa tabelas basicas de saldo CTB	
					If  __lClVl .and. (cAlias)->TABELA == "CTI"
						nSalMd := SaldoCTI((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,mv_par01,aCols[nCols][1],mv_par10)[1]
					ElseIf  __lItem .and. (cAlias)->TABELA == "CT4"
						nSalMd := SaldoCT4((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,mv_par01,aCols[nCols][1],mv_par10)[1]
					ElseIf  __lCusto .and. (cAlias)->TABELA == "CT3"
						nSalMd := SaldoCT3((cAlias)->CONTA,(cAlias)->CUSTO,mv_par01,aCols[nCols][1],mv_par10)[1]
					Else
						nSalMd := SaldoCt7((cAlias)->CONTA,mv_par01,aCols[nCols][1],MV_PAR10)[1]
					EndIf
				Else
					//recupera saldo a partir do cubo contabil (tabela CVX)
					//recupera o saldo na moeda aCols[nCols][1] na data do calculo da variacao (mv_par01) 
					aEntidades := {}
					For nX := 1 TO Val(cCodCubo)
						cCodEntid := " "
						If nX == 1
							cCodEntid := (cAlias)->CONTA
						ElseIf nX == 2
							cCodEntid := (cAlias)->CUSTO
						ElseIf nX == 3
							cCodEntid := (cAlias)->ITEM
						ElseIf nX == 4
							cCodEntid := (cAlias)->CLVL
						Else
							cCodEntid := (cAlias)->&( "EC"+StrZero(nX,2) )
						EndIf
						aAdd(aEntidades, cCodEntid)
					Next
                    nSalMd := CtSldCubo(cCodCubo,aEntidades,mv_par01,aCols[nCols][1],MV_PAR10) //moeda aCols[] e tipo de saldo em MV_PAR10
				EndIf
			EndIf
			
			If 	(nGrava == 1 .And. (aCols[nCols][8] .And. aCols[nCols][6] > 0 .And.;
				(nSal1C <> nSalMd))) .Or. nGrava == 2
		
				nValorLanc := nSalMd - nSal1C
				
				cOrdem := (cAlias)->(ORDEM)
				If Empty(cCodCubo)
					If  (__lCusto .or. __lItem .or. __lClVl) .and. cOrdem > "1"
	
						If cOrdem == "2" //item
	
							//pesquisar na ordem da classe valor
							bTmpSeek  := {|| (cAlias)->CONTA + "1" + (cAlias)->CUSTO + (cAlias)->ITEM }
							bTmpWhile := {|| TMP->( !Eof() .and. CONTA = (cAlias)->CONTA .and. ORDEM == "1" .And. CUSTO ==  (cAlias)->CUSTO .And. ITEM == (cAlias)->ITEM ) }
							
							TMP->( dbSeek( Eval(bTmpSeek) ) )
		
						ElseIf cOrdem == "3" //centro de custo
							//pesquisar na ordem item contabil
							bTmpSeek  := {|| (cAlias)->CONTA + "2" + (cAlias)->CUSTO }
	
							If __lItem .And.TMP->( dbSeek( Eval(bTmpSeek) ) )
								//pesquisar na ordem item contabil
								bTmpWhile := {|| TMP->( !Eof() .and. CONTA = (cAlias)->CONTA .and. ORDEM == "2" .And. CUSTO ==  (cAlias)->CUSTO ) }
							Else
								//pesquisar na ordem da classe valor
								bTmpSeek  := {|| (cAlias)->CONTA + "1" + (cAlias)->CUSTO }
								bTmpWhile := {|| TMP->( !Eof() .and. CONTA = (cAlias)->CONTA .and. ORDEM == "1" .And. CUSTO ==  (cAlias)->CUSTO ) }
								
								TMP->( dbSeek( Eval(bTmpSeek) ) )
								
							EndIf						
		
						ElseIf cOrdem == "4"
							bTmpSeek  := {|| (cAlias)->CONTA + "3" }
	
							If __lCusto .And.TMP->( dbSeek( Eval(bTmpSeek) ) )
								//pesquisa na ordem centro de custo
								bTmpWhile := {|| TMP->( !Eof() .and. CONTA = (cAlias)->CONTA .and. ORDEM == "3" ) }
							Else
								bTmpSeek  := {|| (cAlias)->CONTA + "2" }
								If __lItem .And.TMP->( dbSeek( Eval(bTmpSeek) ) )
									//pesquisa na ordem item contabil
									bTmpWhile := {|| TMP->( !Eof() .and. CONTA = (cAlias)->CONTA .and. ORDEM == "2" ) }
								Else
									//pesquisar na ordem da classe valor
									bTmpSeek  := {|| (cAlias)->CONTA + "1"  }
									bTmpWhile := {|| TMP->( !Eof() .and. CONTA = (cAlias)->CONTA .and. ORDEM == "1" ) }
	
									TMP->( dbSeek( Eval(bTmpSeek) ) )
	
								EndIf
							EndIf
						EndIf
	     
						nValJaLanc := 0	
	
						While Eval(bTmpWhile)
							nValJaLanc += &("TMP->VLR"+cMoeda)
							TMP->(dbSkip())
						EndDo
	
						nValorLanc := nValorLanc - nValJaLanc
	
					EndIf
		        EndIf
		        
				If nGrava	== 1
					AADD(aValorLanc,nValorLanc)
				EndIf

				If nGrava == 1		
					aCols[nCols][3] := Abs(nValorLanc)
				ElseIf nGrava == 2  
					If mv_par08 == 2                       //Se for Moeda especifica, a matriz aValorLanc so tera um elemento
						aCols[nCols][3] := Abs(aValorLanc[1])									
					Else						
						aCols[nCols][3] := Abs(aValorLanc[nCol-1])				
					EndIf
				EndIf
				aCols[nCols][4] := "1"

			Else               
				If mv_par11 == 1 .And. nGrava == 1 
					AADD(aValorLanc,0)				
				EndIf				
			Endif

			If aCols[Val(cMoeda)-1][3] <> 0            

				aTravas := {}

				IF !Empty(CT1->CT1_CTAVM)
				   AADD(aTravas,CT1->CT1_CTAVM)
				Endif
				IF !Empty(cContaRed)
				   AADD(aTravas,cContaRed)
				Endif
				
				/// VERIFICA SE O SEMAFORO DE CONTAS PERMITE GRAVAÇÃO DOS LANÇAMENTOS/SALDOS
				If CtbCanGrv(aTravas,@lAtSldBase)

					BEGIN TRANSACTION
		
					If nCol == nInicio	//So ira criar novo documento se for a primeira moeda. 
					  	If lFirst .Or. cLinha > cNumManLin
							Do While !ProxDoc(mv_par01,mv_par02,mv_par03,@cDoc,@CTF_LOCK)
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Caso o N§ do Doc estourou, incrementa o lote         ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								cLote := strzero(Val(cLote)+1,6)
								DbSelectArea("SX5")
								MsSeek(xFilial("SX5")+"09"+If(cModulo=="CTB","CON",cModulo))
								RecLock("SX5")
								SX5->X5_DESCRI := Substr(cLote,3,4)
								MsUnlock()
							Enddo
							lFirst := .F.
							cLinha	:= StrZero( 1, Len(CT2->CT2_LINHA) ) //"001"
						Endif		   	  			
					EndIf
					
					If Empty(cDoc)
						cDoc := "000001"	
					EndIf
			
					cSeqLan := Soma1(cSeqLan)
			            	
		           	cTipo  := If(mv_par11 = 1 .And. nGrava = 1, "1", If(nGrava = 2, "2", "3"))				                			
		
					If nGrava == 2 
						If mv_par08 == 2 //Se for moeda especifica
							nValorLanc	:= aValorLanc[1]				
						Else	
							nValorLanc	:= aValorLanc[nCol-1]
						EndIf
					EndIf	

					aOutros := {}		
				    If __lEC05
				    	aAdd(aOutros,"CT2_EC05DB")
				    	aAdd(aOutros,"CT2_EC05CR")
					EndIf
				    If __lEC06
				    	aAdd(aOutros,"CT2_EC06DB")
				    	aAdd(aOutros,"CT2_EC06CR")
					EndIf
				    If __lEC07
				    	aAdd(aOutros,"CT2_EC07DB")
				    	aAdd(aOutros,"CT2_EC07CR")
					EndIf
				    If __lEC08
				    	aAdd(aOutros,"CT2_EC08DB")
				    	aAdd(aOutros,"CT2_EC08CR")
					EndIf
				    If __lEC09
				    	aAdd(aOutros,"CT2_EC09DB")
				    	aAdd(aOutros,"CT2_EC09CR")
					EndIf

			
					If nValorLanc < 0
					    If __lEC05
					    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM )
							_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
						EndIf
					    If __lEC06
					    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM )
							_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
						EndIf
					    If __lEC07
					    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM )
							_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
						EndIf
					    If __lEC08
					    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM )
							_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
						EndIf
					    If __lEC09
					    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM )
							_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
						EndIf
		  				If nCol = nInicio .And. ((nGrava = 1 .And. cTipo $ "1/3") .Or. (nGrava = 2 .And. cTipo $ '2/3'))
							//Grava lancamento zerado na moeda 01
							GravaLanc(	mv_par01,mv_par02,mv_par03,cDoc,cLinha,cTipo,'01',mv_par05,;
							cContaVM,cContaRed,;
							cCustoVM,cCustoRed,;
							cItemVM,cItemRed,;
							cClVlVM,cClVlRed,0.00,Eval(bHistorico),;
							mv_par10,cLinha,3,lAtSldBase,aCols,cEmpOri,cFilOri, , , , , , "CTBA380",;
							, , aOutros)
						EndIf
					
			  			GravaLanc(	mv_par01,mv_par02,mv_par03,cDoc,cLinha,cTipo,cMoeda,mv_par05,;
									cContaVM,cContaRed,;
									cCustoVM,cCustoRed,;
									cItemVM,cItemRed,;
									cClvlVM,cClVlRed,0.00,Eval(bHistorico),;
		  							mv_par10,cLinha,3,lAtSldBase,aCols,cEmpOri,cFilOri, , , , , , "CTBA380",;
							, , aOutros)
					Else
					    If __lEC05
					    	_SetOwnerPrvt("CT2_EC05DB", cEC05Red )
							_SetOwnerPrvt("CT2_EC05CR", cEC05VM )
						EndIf
					    If __lEC06
					    	_SetOwnerPrvt("CT2_EC06DB", cEC06Red )
							_SetOwnerPrvt("CT2_EC06CR", cEC06VM )
						EndIf
					    If __lEC07
					    	_SetOwnerPrvt("CT2_EC07DB", cEC07Red )
							_SetOwnerPrvt("CT2_EC07CR", cEC07VM )
						EndIf
					    If __lEC08
					    	_SetOwnerPrvt("CT2_EC08DB", cEC08Red )
							_SetOwnerPrvt("CT2_EC08CR", cEC08VM )
						EndIf
					    If __lEC09
					    	_SetOwnerPrvt("CT2_EC09DB", cEC09Red )
							_SetOwnerPrvt("CT2_EC09CR", cEC09VM )
						EndIf
					
						If nCol = nInicio .And. ((nGrava = 1 .And. cTipo $ "1/3") .Or. (nGrava = 2 .And. cTipo $ '2/3'))												
							//Grava lancamento zerado na moeda 01
							GravaLanc(	mv_par01,mv_par02,mv_par03,cDoc,cLinha,cTipo,'01',mv_par05,;
							cContaRed,cContaVM,;
							cCustoRed,cCustoVM,;
							cItemRed,cItemVM,;
							cClVlRed,cClVLVM,0.00,Eval(bHistorico),;
							mv_par10,cLinha,3,lAtSldBase,aCols,cEmpOri,cFilOri, , , , , , "CTBA380",;
							, , aOutros)
						EndIf						
		  					   
						GravaLanc(	mv_par01,mv_par02,mv_par03,cDoc,cLinha,cTipo,cMoeda,mv_par05,;
							cContaRed,cContaVM,;
							cCustoRed,cCustoVM,;
							cItemRed,cItemVM,;
							cClVlRed,cClVLVM,0.00,Eval(bHistorico),;
							mv_par10,cLinha,3,lAtSldBase,aCols,cEmpOri,cFilOri, , , , , , "CTBA380",;
							, , aOutros)
					Endif         
	                
					If Empty(cCodCubo)
						///////////////////////////////////////////////////////////////////////////////////////
						/// GRAVA NO TMP PARA ABATER DO PRÓXIMO NIVEL
						///////////////////////////////////////////////////////////////////////////////////////
						If __lCusto .or. __lItem .or. __lClVl
							If TMP->(!dbSeek((cAlias)->(CONTA+cOrdem+CUSTO+ITEM+CLVL),.F.))											
								RecLock("TMP",.T.)
								CONTA := (cAlias)->CONTA
								CUSTO := (cAlias)->CUSTO
								ITEM  := (cAlias)->ITEM
								CLVL  := (cAlias)->CLVL
								ORDEM := cOrdem
								&("VLR"+cMoeda) := nValorLanc
							Else
								RecLock("TMP",.F.)
								&("VLR"+cMoeda) := nValorLanc
							EndIf
							TMP->(MsUnlock())							
						EndIf
						///////////////////////////////////////////////////////////////////////////////////////		
					EndIf
		
					cSeqLan := CT2->CT2_SEQLAN // Sequencia do lancamento  
		
					If cMoeda = '01'
						nValor	:= CT2->CT2_VALOR
					Else
						nValor	:= CtbVlrMoed(CT2->CT2_DATA,CT2->CT2_LOTE,CT2->CT2_SBLOTE,CT2->CT2_DOC,CT2->CT2_LINHA,CT2->CT2_TPSALD,cMoeda,CT2->CT2_EMPORI,CT2->CT2_FILORI) 				
					EndIf		
					
					Ct380PCub(aEntid)	
					CtbGravSaldo(	CT2->CT2_LOTE,CT2->CT2_SBLOTE,CT2->CT2_DOC,;
									CT2->CT2_DATA,cTipo,cMoeda,;
									CT2->CT2_DEBITO,CT2->CT2_CREDIT,;
									CT2->CT2_CCD,CT2->CT2_CCC,CT2->CT2_ITEMD,CT2->CT2_ITEMC,;
			 						CT2->CT2_CLVLDB,CT2->CT2_CLVLCR,nValor,;
			 						CT2->CT2_TPSALD,3,"","","","","","","","",0," ",;
		 							" ", "  ",  __lCusto,__lItem,__lClVL, 0.00,,,,,,,,,,,,,"+"/*cOperacao*/,;
		 							aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
					END TRANSACTION
                EndIf
	     		
				aCols[nCols][3] := 0.00
				aCols[nCols][4] := "2"
			EndIf
		Next	
	Next
	If nCol >= nFim
		cLinha	:= Soma1(cLinha)
	EndIf
	
	aValorLanc	:= {}
	DbSelectArea(cAlias)
	DbSkip()
EndDo

If CTF_LOCK > 0					/// LIBERA O REGISTRO NO CTF COM A NUMERCAO DO DOC FINAL
	dbSelectArea("CTF")
	dbGoTo(CTF_LOCK)
	CtbDestrava(mv_par01,mv_par02,mv_par03,cDoc,@CTF_LOCK)			
Endif

#IFDEF TOP
	If TcSrvType() != "AS/400"
		dbSelectArea(cAlias)
		dbCloseArea()
	Else
#ENDIF
	dbSelectArea(cAlias)
	Set Filter To
	//RetIndex(cAlias)
	Ferase(cIndex+OrdBagExt())
#IFDEF TOP
	EndIf
#ENDIF

If File(cArqTmp+GetDBExtension())
	TMP->(dbCloseArea())
	FErase(cArqTmp+GetDBExtension())
	FErase(cArqTmp+OrdBagExt())
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ct380Moedas ³ Autor ³ Wagner Mobile Costa ³ Data ³ 22.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega Array com as moedas para calculo de variacao       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct380Moedas(aCols,cMoeda)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Ctba380    			                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array a ser preenchida com moedas para calculo     ³±±
±±³          ³ ExpC1 = Moeda especifica a ser recarregado aCols           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Ct380Moedas(aCols, cMoeda)

Local aMedias	:= CtbMedias(mv_par01)
Local nTaxa		:= 0
Local nPosMoeda	:= 0
Local lAddCols	:= (Len(aCols) == 0)
Local cCriter	:= ""
Local cBloq		:= ""

dbSelectArea("CTO")
dbSetOrder(1)
If cMoeda = Nil
	dbSeek(xFilial())
Else
	dbSeek(xFilial()+cMoeda,.T.)
Endif
CTP->(DbSetOrder(1))

While !Eof() .And. xFilial() == CTO->CTO_FILIAL

    If CTO->CTO_MOEDA = "01"
    	DbSkip()
    	Loop
    Endif
    
	nTaxa 	:= 0.00
	If lAddCols
		cCriter := CTO->CTO_CRITER
	Else
		nPosMoeda := Ascan(aCols,{|colmoeda| colmoeda[1] == CTO->CTO_MOEDA})
		If nPosMoeda > 0
			cCriter := aCols[nPosMoeda][2]
		Else
			lAddCols := .T.
			cCriter := CTO->CTO_CRITER
		Endif
	Endif
	
	If cCriter = "1" .And. CTP->(DbSeek(xFilial()+DTOS(mv_par01)+CTO->CTO_MOEDA))
		nTaxa := CTP->CTP_TAXA
	ElseIf cCriter = "2"
		nTaxa := aMedias[Val(CTO->CTO_MOEDA)]
	ElseIf cCriter = "3" 
		aDatas 	:= CTBPeriodos(CTO->CTO_MOEDA,mv_par01,,, .F. )		// Retorna data inicial e final	
		dbSelectArea("CTP")
		dbSetOrder(1)                                            
		If MsSeek(xFilial()+DTOS(aDatas[1][2])+CTO->CTO_MOEDA)
			cBloq := If(cBloq = Nil, CTP->CTP_BLOQ, cBloq)
			If  cBloq <> "1"	// Moeda não bloqueada
				nTaxa := CTP->CTP_TAXA 
			EndIf
		EndIf	                
		dbSelectArea("CTO")
	ElseIf cCriter = "4"
		nTaxa := If(lAddCols, CTO->CTO_TXINF, aCols[nPosMoeda][6])
	Endif

	If lAddCols
		AADD(aCols, { CTO->CTO_MOEDA, CTO->CTO_CRITER, 0.00, "2", CTO->CTO_BLOQ,nTaxa, CTO->CTO_DESC, CTO->CTO_MOEDA <> "01" } )

	Else
		aCols[nPosMoeda][6] := nTaxa
	Endif
	
	If cMoeda <> Nil
		Exit
	Endif
	
	DbSkip()
EndDo

If cMoeda = Nil .And. Len(aCols) = 0
	DbSelectArea("CTO")
	dbSeek(xFilial()+"01",.T.)
	AADD(aCols, { "01", " ", 0.00, "2", "1", 0.00, CTO->CTO_DESC, .F. } )
Endif

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ct380StMdas ³ Autor ³ Wagner Mobile Costa ³ Data ³ 22.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Edita status das moedas para calculo de variacao       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct380StMdas(aCols)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Ctba380    			                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array com as moedas a serem calculadas             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Ct380StMdas(aCols)

Local nLeftLbx 	:= 05
Local oOk	  	:= LoadBitmap( GetResources(), "LBOK" )	
Local oNo	  	:= LoadBitmap( GetResources(), "LBNO" )
Local nUsado	:= 7
Local cPict		:= PesqPict("CTO","CTO_TXPRJ",TamSx3("CTO_TXPRJ")[1])
Local aColsAux := {}
Local lC380VldTx:= ExistBlock("C380VLDTX")

DEFINE MSDIALOG oDlg FROM 70,1 TO 220,480 TITLE STR0009 Pixel //"Moedas para calculo de variacao"

@ 12,nLeftLbx 	LISTBOX oLbx VAR cVar Fields;
				HEADER "", STR0010, STR0011, STR0012; //"Moeda"###"Criterio"###"Taxa"
				SIZE	((oDlg:nRight - oDlg:nLeft) / 2) - nLeftLbx - 8,;
				 		((oDlg:nBottom - oDlg:nTop) / 2) - 25;
				OF oDlg PIXEL NOSCROLL

oLbx:SetArray(aCols)
oLbx:bLine := { || {	If(	aCols[oLbx:nAt,nUsado + 1],oOk,oNo),;
							aCols[oLbx:nAt,7], aCols[oLbx:nAt,2],;
						Transform(aCols[oLbx:nAt,6],cPict) } }
						
oLbx:bLDblClick := {|| EditVariacao(@oLbx,@aCols,cPict),oLbx:GoRight(),oLbx:GoLeft()}
oLbx:Align := CONTROL_ALIGN_ALLCLIENT


ACTIVATE 	MSDIALOG oDlg Centered;
			ON INIT EnchoiceBar(oDlg,	{|| oDlg:End() },;		// Botao confirma
							  			{||oDlg:End() },,;		// Botao cancelar
					{ 	{ "DBG06"	, { || (aEval(oLbx:aArray, {|e| e[nUsado + 1] :=;
										    ! e[nUsado + 1] }),oLbx:Refresh()) }, STR0013, STR0015  } }) //"Inverte selecao"

aColsAux := AClone(aCols) //Realizo a cópia do aCols no aColsAux
If lC380VldTx
	aCols := ExecBlock("C380VLDTX", .F., .F.,{aCols})
	If ValType(aCols) <> "A" //Valida o retorno do usuário
		aCols :=  AClone(aColsAux)  //Se o retorno do usuário não for valido retorno o conteúdo original do array
     EndIf
EndIf

Return .T.	








Static Function EditVariacao(oLbx,aCols,cPicture)

Local nClick := 0, aCAtual := Aclone(aCols[oLbx:nAt])

nClick := oLbx:nAtCol(4)

If nClick <> 1
	aCols[oLbx:nAt][3] := aCols[oLbx:nAt][2]
	aCols[oLbx:nAt][4] := aCols[oLbx:nAt][6]

	lEditCell(@aCols,oLbx,"",3)
	oLbx:Refresh()

	If ! aCols[oLbx:nAt][3] $ "1234A"
		Help(" ",1,"ERRO_CRITE")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o log de processamento com o erro  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ProcLogAtu("ERRO","ERRO_CRITE",Ap5GetHelp("ERRO_CRITE"))

		aCols[oLbx:nAt][3] := aCAtual[2]
	Endif
	
    If aCols[oLbx:nAt][3] = "4"		// Somente edita se for taxa informada
		lEditCell(@aCols,oLbx,cPicture,4)
	Endif

	aCols[oLbx:nAt][2] := aCols[oLbx:nAt][3]
	aCols[oLbx:nAt][6] := aCols[oLbx:nAt][4]

	aCols[oLbx:nAt][3] := aCAtual[3]
	aCols[oLbx:nAt][4] := aCAtual[4]
	
	Ct380Moedas(aCols, aCols[oLbx:nAt][1])
	
	oLbx:Refresh()
	oLbx:SetFocus()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FormBatch³ Autor ³ Juan Jose Pereira	    ³ Data ³ 04/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta tela generica para processo batch					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FormBatch( cTitle, aSays, aButtons, lOk, bValid )		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ cTitle = Titulo da janela								  ³±±
±±³			 ³ aSays  = Array com Says 									  ³±±
±±³			 ³ aButtons = Array com bottoes								  ³±±
±±³			 ³ aButtons[i,1] = Tipo de botao 							  ³±±
±±³			 ³ aButtons[i,2] = Tipo de enabled							  ³±±
±±³			 ³ aButtons[i,3] = bAction 									  ³±±
±±³			 ³ aButtons[i,4] = Hint do Botao							  ³±±
±±³			 ³ bValid = Bloco de validacao do Form 						  ³±±
±±³			 ³ nAltura= Altura do Form em Pixel (Default 250)			  ³±±
±±³			 ³ nLargura = Largura do Form em Pixel (Default 520)		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
#DEFINE LARGURA_DO_SBUTTON 32

Static Function FormBatch( cTitle, aSays, aButtons, bValid, nAltura, nLargura )

Local nButtons:= Len(aButtons),;
nSays:= Len(aSays),;
oSay,;
i,nTop, nType, lEnabled, oFormPai, oFont, ;
nLarguraBox, nAlturaBox, nLarguraSay, cTextSay

DEFAULT aSays:={}, aButtons:={}
DEFAULT nAltura:= 250, nLargura:= 520

// Numero maximo de linhas //
If( nSays>7 )
	nSays:=7
EndIf

// Numero maximo de botoes //
If( nButtons>5 )
	nButtons:= 5
EndIf

oFormPai:= Atail(aFormBatch)
If( oFormPai==NIL )
	oFormPai:= oMainWnd
EndIf

DEFINE FONT oFont NAME "Arial" SIZE 0, -11

DEFINE MSDIALOG oDlg TITLE cTitle FROM 0,0 TO nAltura,nLargura OF oFormPai PIXEL

AADD(aFormBatch,oDlg)

nAlturaBox:= (nAltura-60)/2
nLarguraBox:= (nLargura-20)/2
@ 10,10 TO nAlturaBox,nLarguraBox OF oDlg PIXEL

//======================================================//
// monta says (bof)												 //
//======================================================//
nTop:=20

nLarguraSay:= nLarguraBox-30
for i:=1 to nSays
	cTextSay:= "{||'"+aSays[i]+"'}"
	oSay := TSay():New( nTop, 20, MontaBlock(cTextSay),oDlg,, oFont, .F., .F., .F., .T.,,, nLarguraSay, 10, .F., .F., .F., .F., .F. )
	nTop+= 10
next
//======================================================//
// monta says (eof)												 //
//======================================================//

//======================================================//
// monta bottoes(bof) 											 //
//======================================================//
nPosIni:= ((nLargura-20)/2) - (nButtons* LARGURA_DO_SBUTTON )
nAlturaButton:= nAlturaBox+10

for i:=1 to nButtons
	nType:= aButtons[i,1]
	lEnabled:= aButtons[i,2]
	
	DEFAULT lEnabled:= .T.
	
	If lEnabled
		If Len(aButtons[i]) > 3 .And. ValType(aButtons[i,4]) == "C"
			SButton():New( nAlturaButton, nPosIni, nType,aButtons[i,3],oDlg,.T.,aButtons[i,4])
		Else
			SButton():New( nAlturaButton, nPosIni, nType,aButtons[i,3],oDlg,.T.,,)
		Endif
	Else
		SButton():New( nAlturaButton, nPosIni, nType,,oDlg,.F.,,)
	EndIf
	
	nPosIni+= LARGURA_DO_SBUTTON
next
//======================================================//
// monta bottoes(bof) 											 //
//======================================================//
oDlg:Activate( ,,,.T.,bValid,,,, )

Return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FechaBatch³ Autor ³ Juan Jose Pereira	    ³ Data ³ 04/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Fecha Ultima tela de batch 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FechaBatch()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FechaBatch()

Local oDlg:= Atail( aFormBatch )

oDlg:End()

ASize( aFormBatch,Len(aFormBatch)-1 )

Return nil        


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT380AJHelpºAutor  ³Microsiga           º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajusta help da rotina                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CT380AJHlp(cPerg)
Local aHelpPor := {}
Local aHelpEsp := {}
Local aHelpEng := {}

aHelpPor := {	"Informe se considera o item"," contabil: SIM ou NÃO"}
aHelpEsp := {	"Introduzca se considera ","Item Contable : SI o NO"}
aHelpEng := {	"Enter if accounting item is"," considered: YES or NO" }
PutHelp("P."+cPerg+"14.",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor := {	"Informe se considera a classe"," de valor: SIM ou NÃO"}
aHelpEsp := {	"Introduzca se considera ","Clase de Valor : SI o NO"}
aHelpEng := {	"Enter if Value Classe is"," considered: YES or NO" }
PutHelp("P."+cPerg+"15.",aHelpPor,aHelpEng,aHelpEsp,.T.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct380EntidºAutor  ³Microsiga           º Data ³  22/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Parametro da rotina se considera entidades adicionais 05-09 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Ct380Entid(nEntAdic)
Local aParam	:= Array(nEntAdic)
Local aPerg	:= {}
Local nX

SaveInter()

For nX :=1 TO nEntAdic
	aAdd(aPerg ,{3		,"Entidade Contabil "+StrZero(nX+4,2)		,1,{"1=Sim","2=Nao"}								,80,"",.T.})
Next

If !ParamBox( aPerg, "Considera no Calculo da Variação Monetaria" ,aParam ) //"Pesquisar Proxima Ocorrencia"###"Pesquisar" // 90
	For nX := 1 TO nEntAdic
		aParam[nX] := .F.
	Next
Else
	For nX := 1 TO nEntAdic
		If aParam[nX] == 1
			aParam[nX] := .T.
		Else
			aParam[nX] := .F.
		EndIf
	Next
EndIf

RestInter()

Return(aParam)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct380PlanoºAutor  ³Microsiga           º Data ³  22/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza as variaveis com plano de cada entidade adicional  º±±
±±º          ³o retorno de cada plano eh por referencia(@)                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Ct380Plano( cPlanoEC05,cPlanoEC06,cPlanoEC07,cPlanoEC08,cPlanoEC09 )
Local aArea := GetArea()

dbSelectArea("CT0")
dbSetOrder(1)

If dbSeek( xFilial("CT0")+"05") .And. CT0->CT0_ALIAS=="CV0"
	cPlanoEC05 := CT0->CT0_ENTIDA
Else
	cPlanoEC05 := " "
EndIf

If dbSeek( xFilial("CT0")+"06") .And. CT0->CT0_ALIAS=="CV0"
	cPlanoEC06 := CT0->CT0_ENTIDA
Else
	cPlanoEC06 := " "
EndIf

If dbSeek( xFilial("CT0")+"07") .And. CT0->CT0_ALIAS=="CV0"
	cPlanoEC07 := CT0->CT0_ENTIDA
Else
	cPlanoEC07 := " "
EndIf

If dbSeek( xFilial("CT0")+"08") .And. CT0->CT0_ALIAS=="CV0"
	cPlanoEC08 := CT0->CT0_ENTIDA
Else
	cPlanoEC08 := " "
EndIf

If dbSeek( xFilial("CT0")+"09") .And. CT0->CT0_ALIAS=="CV0"
	cPlanoEC09 := CT0->CT0_ENTIDA
Else
	cPlanoEC09 := " "
EndIf

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtSldCubo ºAutor  ³Microsiga           º Data ³  22/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o saldo atual para entidades contidas no array      º±±
±±º          ³aEntidades para o cubo na data / moeda /tipo de saldo       º±±
±±º          ³(considera somente saldos diarios CVX)                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtSldCubo(cCodCubo,aEntidades,dDtSaldo,cMoeda,cTpSaldo)
Local nSaldo := 0
Local cQuery := ""
Local nX

cQuery := " SELECT ISNULL( SUM(CVX_SLDCRD-CVX_SLDDEB), 0) SALDO "
cQuery += " FROM " +RetSqlName("CVX")
cQuery += " WHERE "
cQuery += " CVX_FILIAL = '"+xFilial("CVX")+"' "
cQuery += " AND CVX_CONFIG = '"+cCodCubo+"'"
cQuery += " AND CVX_DATA <= '"+DTOS(dDtSaldo)+"'"
cQuery += " AND CVX_MOEDA = '"+cMoeda+"'"
cQuery += " AND CVX_TPSALD = '"+cTpSaldo+"'"
For nX := 1 TO Len(aEntidades)
	cQuery += " AND CVX_NIV"+StrZero(nX,2)+" = '"+If(Empty(aEntidades[nX]),Space(1),aEntidades[nX])+"'"
Next
cQuery += " AND D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
			
If Select("QRYCVX") > 0
	dbSelectArea("QRYCVX")
	dbCloseArea()
EndIf
		
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYCVX",.T.,.T.)						
		
dbSelectArea("QRYCVX")				
If QRYCVX->( ! EOF() )
	nSaldo := QRYCVX->SALDO
EndIf

dbSelectArea("QRYCVX")
dbCloseArea()

Return(nSaldo)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct380PCub ºAutor  ³Microsiga           º Data ³  22/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza o array aEntid para atualizar saldo (CtbGravSaldo) º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ct380PCub(aEntid)
Local nX
Default aEntid := {}

If nQtdEntid == NIL
	nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
EndIf

aEntid := {}
For nX := 5 TO nQtdEntid
	aAdd(aEntid, { CT2->&( "CT2_EC"+StrZero(nX,2)+"DB" ), CT2->&( "CT2_EC"+StrZero(nX,2)+"CR" ) })
Next

Return aEntid

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ctb380OEntºAutor  ³Microsiga           º Data ³  25/03/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna uma array com as demais entidades (cinco em diante) º±±
±±º          ³com conteudo em branco                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ctb380OEnt()
Local aEntid := {}
Local nEntid


If _lDefTopCTB

	If nQtdEntid == NIL
		nQtdEntid:= If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
	EndIf	 
	
	aEntid := {}
	For nEntid := 1 TO ( nQtdEntid - 4 ) //quatro entidades sao padrao Conta /CC / Item / Classe de Valor
		aAdd(aEntid, { "", "" } )
	Next

EndIf

Return( aEntid )
