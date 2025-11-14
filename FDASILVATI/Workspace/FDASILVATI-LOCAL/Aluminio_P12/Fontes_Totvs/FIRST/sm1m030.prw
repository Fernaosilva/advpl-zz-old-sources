#INCLUDE "sm1m030.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#include "TBICONN.ch"
#include "ISAMQry.ch"
#INCLUDE "FWMVCDEF.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1M030  ³ Autor ³ Marcelo Pimentel      ³ Data ³ 07.01.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao das Movimentacoes Bancarias            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M030(nCallOpcx) // Alessandro em 16/12/2015

Local cPerg := "M1M030"
Local aPerg := {;
{cPerg,"01","Visualiza LP       ?","Visualiza LP       ?","Visualiza LP       ?","mv_ch1","N",1,0,1,"C","","mv_par01","Não","No","No","","","Sim","Sim","Yes","","","","","","","","","","","","","","","","",""},;
{cPerg,"02","LP Default         ?","LP Default         ?","LP Default         ?","mv_ch2","C",3,0,0,"G","Vazio() .Or. (ExistCpo('CVA').And.FValLPAtiv(Mv_Par02,'6'))","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","VA6"}}

Local aRotina 	:= menudef(cPerg)
Local lRet:= .F.
Private lAltera
Private lVisual
Private N       := 1
Private aHeadSDE:= CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")	


if nCallOpcx == 6  // Alessandro em 16/12/2015 - Trata chamada via REST 

	lRet := M030Trans() //Alessandro em 16/12/2015 	

else // Alessandro em 16/12/2015 - Trata chamada via tela 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega campos auxiliares na tabela         			     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	CreateSX1(aPerg)  // Cria um novo registro em uma TEMP-TABLE.
	Pergunte(cPerg,.F.)
	
	bCodeF12 := SetKey( VK_F12 )
	SetKey( VK_F12, { || Pergunte(cPerg,.T.) } )
	
	SetAxPrint("SE5",{{STR0042,{|| Posicione( "SED", 1, SE5->E5_CODCAT, "ED_DESCRI" ) }, 40 }})					
	
	mBrowse("SE5",STR0008,aRotina,,,,,M030Legen()) //"Movimento Bancário"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpa campos auxiliares                     			     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetAxPrint("SE5",{})
	
	SetKey( VK_F12, bCodeF12 )	

endif // Alessandro em 16/12/2015 

Return(lRet)

Static Function menudef(cPerg)
Local aRotina    := {}

Aadd(aRotina,{ STR0001,	"AxPesqui"	 ,1}) //"Pesquisar"
Aadd(aRotina,{ STR0002,	"AxVisual"	 ,2}) //"Visualizar"
Aadd(aRotina,{ STR0043,	"M030Inc"	 ,3}) //"Receber"
Aadd(aRotina,{ STR0044,	"M030Alt"  ,4}) //"Pagar"
Aadd(aRotina,{ STR0045,	"M030Exc"	 ,5}) //"Pagar"
Aadd(aRotina,{ STR0005,	"M030Trans" ,3}) //"Transferência"
Aadd(aRotina,{ STR0046,	"AxPrint"	 ,7}) 
Aadd(aRotina,{ STR0007,	"M030Legen"	,5}) //"Legenda"
Aadd(aRotina,{ STR0053,	{ || Pergunte(cPerg,.T.) },9}) //"Parâmetros"

return aRotina	

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M030Inc   ³ Autor ³ Edson Maricate        ³ Data ³ 11/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para inclusao de Movimento de Caixa               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M030Inc(ExpC1,ExpN1,ExpN2)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³			 ³ ExpN1 = Numero do registro                                 ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM1M030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M030Inc(cAlias,nReg,nOpc)
Local cChave1 := ""
LOCAL cArquivo
LOCAL nTotal	:= 0
LOCAL nHdlPrv	:= 0		
LOCAL cPadrao	:= ""
Local aButtons := {}
Private nOpcx  := nOpc
Aadd( aButtons ,{ "CARGA"  ,{|| M1M030Rte(lAltera,lVisual) } , STR0050 ,STR0050 }) //"Inclui Rateio"###"Rateio"

PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}
PRIVATE cLote    := Posicione("SX5",1,"09FIN","X5_DESCRI")
PRIVATE cCtrcom  := ""

lAltera := .T.//deve ficar assim para enganar a tela de rateio de centro de custo
lVisual := .F.

dbSelectArea( cAlias )
cCtrCom := SmGetSX8("SE5", "E5_CTRCOM", 12)
If AxInclui(cAlias,STR0008+" - "+UPPER(STR0043),,,,'M030TdOk()','If(M->E5_RECPAG=="R",M030GrvRec(),M030GrvPag())',aButtons) > 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para Lan‡amento Contabil 						³
	//³ por Daniel A.M. Moreira em 04/12/08         		³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPadrao:=SE5->E5_LanPad
	If !Empty(cPadrao)	
		nHdlPrv:=HeadProva(cLote,"SM1M030",cUsuario(),@cArquivo)
		nTotal+=DetProva(nHdlPrv,cPadrao,"SM1M030",cLote)
		RodaProva(nHdlPrv,nTotal)
		cChave1 := SE5->(E5_FILIAL + E5_CTRCOM)
		CTB_Incl(cArquivo,nHdlPrv,3,cLote,Iif(Mv_Par01==1,.F.,.T.),.F.,,SE5->E5_DATA,,,,,"FIN",cChave1)
	EndIf
	M1M030Gra(nOpc)
	SE5->( ConfirmSX8() )	
Else
	SE5->( RollBackSx8() )		
EndIf


Return (.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M030Alt   ³ Autor ³ Marcelo Pimentel      ³ Data ³ 15/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para inclusao de Movimento de Caixa               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M030Alt(ExpC1,ExpN1,ExpN2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±³			 ³ ExpN1 = Numero do registro 								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM1M030   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M030Alt(cAlias,nReg,nOpc)
Local nValAnt	:= SE5->E5_VALPAG
Local dDataAnt	:= SE5->E5_DATA
Local lAltera   := .F.
Local aButtons  := {}
Local aAreaSE5  := SE5->( GetArea() )
Local lSDEVazio := .F.
PRIVATE aColsSDE := {}
PRIVATE cCtrCom  := ""
Private nOpcx    := nOpc
Aadd( aButtons ,{ "CARGA"  ,{|| M1M030Rte(lAltera,lVisual) } , STR0050 ,STR0050 }) //"Inclui Rateio"###"Rateio"

lAltera := .T.//deve ficar assim para enganar a tela de rateio de centro de custo
lVisual := .F.

dbSelectArea( cAlias )
If Empty(SE5->E5_NUM)
	lSDEVazio := Empty(SE5->E5_CTRCOM)
	If !lSDEVazio
		cCtrCom := SE5->E5_CTRCOM
	EndIf
	If SE5->E5_RECPAG== "R"
		If AxAltera(cAlias,STR0008+" - "+UPPER(STR0044),,,,'M030TdOk("R")','M030GrvRec(.T.,'+STR(nValAnt)+',CTOD("'+DTOC(dDataAnt)+'") )',aButtons) > 0	//"Movimento Bancário"
			lAltera := .T.
		Else
			lAltera := .F.
		EndIf
	ElseIf SE5->E5_RECPAG== "P"
		If AxAltera(cAlias,STR0008+" - "+UPPER(STR0044),,,,'M030TdOk("P")','M030GrvPag(.T.,'+STR(nValAnt)+',CTOD("'+DTOC(dDataAnt)+'") )',aButtons)	> 0//"Movimento Bancário"
			lAltera := .T.
		Else
			lAltera := .F.
		EndIf
	EndIf         
	If lAltera .And. Len(aColsSDE) > 0 .And. lSDEVazio
		SE5->( ConfirmSx8() )
	ElseIf !lAltera .And. lSDEVazio
		SE5->( RollBackSx8() )
	EndIf
	If lAltera .And. Len(aColsSDE) > 0
		M1M030Gra(nOpc)
	EndIf
	
Else
   Help(2,"TITALTER","Esta movimentação não poderá ser alterada pois a mesma foi gerada a partir de uma baixa de titulos.","Verifique a movimentação selecionada ou faça a alteração da baixa através da baixa de titulos a pagar ou receber.")
EndIf
RestArea(aAreaSE5) 
Return (.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M030Alt   ³ Autor ³ Marcelo Pimentel      ³ Data ³ 15/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para inclusao de Movimento de Caixa    			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M030Alt(ExpC1,ExpN1,ExpN2)					              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo						    	      ³±±
±±³			 ³ ExpN1 = Numero do registro 							      ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM1M030   											      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M030Exc(cAlias,nReg,nOpc)
Local nValAnt	:= SE5->E5_VALPAG
Local dDataAnt	:= SE5->E5_DATA
Local lDel      := .F.
Local lTransf		:= .F.

dbSelectArea( cAlias )

If !EMPTY(SE5->E5_CTRTRN)
	lTransf := .T.
	M030DelTrn(cAlias)
EndIf

If !lTransf
	If Empty(SE5->E5_NUM)
		If SE5->E5_RECPAG== "R"
			If AxDeleta(cAlias,STR0008+" - "+UPPER(STR0045),,,,,'M030ExcRec('+STR(nValAnt)+',CTOD("'+DTOC(dDataAnt)+'") )') > 0 //"Movimento Bancário"
				CTB_Del()
				lDel := .T.
			EndIf
		ElseIf SE5->E5_RECPAG== "P"
			If AxDeleta(cAlias,STR0008+" - "+UPPER(STR0045),,,,,'M030ExcPag('+STR(nValAnt)+',CTOD("'+DTOC(dDataAnt)+'") )') > 0	//"Movimento Bancário"
				CTB_Del()
				lDel := .T.
			EndIf
		EndIf         
		If lDel
			M1M030Gra(nOpc)
		EndIf
	Else
	   Help(2,"TITALTER","Esta movimentação não poderá ser excluida pois a mesma foi gerada a partir de uma baixa de titulos.","Verifique a movimentação selecionada ou faça a alteração da baixa através da baixa de titulos a pagar ou receber.")
	EndIf
EndIf

Return (.T.)



/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M030Pag   ³ Autor ³ Marcelo Pimentel      ³ Data ³ 15/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para inclusao de Movimento de Caixa     	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M030Pag(ExpC1,ExpN1,ExpN2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±³			 ³ ExpN1 = Numero do registro 								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM1M030   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M030Pag(cAlias,nReg,nOpc)

dbSelectArea( cAlias )
AxInclui(cAlias,STR0008,,,,'M030TdOk("P")','M030GrvPag()')	//"Movimento Bancário"

Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M030Trans³ Autor ³ Marcelo Pimentel       ³ Data ³ 09-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a Transferencia da Movimentacao Bancaria              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M030                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M030Trans(cAlias,nReg,nOpc,lTela,cMsg,aExt)
Local oDados     := SmRestContent()
Local oDlg               
Local cBcoOrig	:= Criavar("SE5","E5_BANCO")
Local cBcoDest	:= Criavar("SE5","E5_BANCO")
Local cAgenOrig	:= Criavar("SE5","E5_AGENCIA")
Local cAgenDest	:= Criavar("SE5","E5_AGENCIA")
Local cCtaOrig	:= Criavar("SE5","E5_CONTA")
Local cCtaDest	:= Criavar("SE5","E5_CONTA")
Local cCodCatOri:= Criavar("SE5","E5_CODCAT")
Local cCodCatDes:= Criavar("SE5","E5_CODCAT")
Local cTipoTran := Criavar("SE5","E5_TPMOV")
Local cHistor	:= CriaVar("SE5","E5_HISTORI")
Local nVlrTran	:= CriaVar("SE5","E5_VALPAG")
Local cDocTran	:= CriaVar("SE5","E5_NUMCHEQ")
Local dDataMov	:= dDatabase()
Local aCbTpTran	:= StrTokArr(FieldDic("E5_TPMOV", SD_FCOMBOBOX, "SE5"),";")
Local lOk		:= .F.
Local lContinua := .T.

Default lTela := .T.						// .T. abre a tela, .F. os dados vêm de função externa
Default cMsg	:= ""						// Mensagem de erro ou de aviso
Default aExt	:= {}						// Se !lTela, os dados externos virão do aExt 

If cPaisLoc != "BRA"
	SM2->(DbSetOrder(1))
	//Verifica se existe um registro no SM2 com as taxas da moeda do dia
	//Se o parametro MV_MOEDA2 nao estiver preenchido nao estah usando outras moedas
	If !SM2->(DbSeek(xFilial("SM2")+DTOS(dDatabase()))) .And. !Empty(GetMv("MV_MOEDA2"))
		HELP(2,"TAXAMD",STR0033+DTOC(dDatabase()),STR0034) //"As taxas das moedas nao estao cadastradas para o dia "###"Acesse o cadastro de moedas e indique a taxa."
		lContinua  := .F.
	EndIf
EndIf

If lContinua
	if empty(oDados)
			If lTela
				DEFINE MSDIALOG oDlg FROM  32, 72 TO 376,463 TITLE STR0011 + " - " + STR0005 PIXEL //"Movimentacao Bancaria"
			
				@ 20, 17 TO 046, 183 OF oDlg	PIXEL
				@ 58, 17 TO 084, 183 OF oDlg	PIXEL
				@ 96, 17 TO 168, 183 OF oDlg	PIXEL
			
				@  13, 21 SAY STR0012	SIZE 25, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Origem"	
				@  23, 25 SAY STR0013	SIZE 19, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Banco" 
				@  23, 57 SAY STR0014	SIZE 25, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Agencia"
				@  23, 86 SAY STR0016	SIZE 20, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Conta"
				@  23,132 SAY STR0015	SIZE 28, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Categoria"
			
				@  52, 21 SAY STR0017	SIZE 25, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Destino"	
				@  62, 25 SAY STR0013	SIZE 23, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Banco"
				@  62, 57 SAY STR0014	SIZE 27, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Agencia"
				@  62, 86 SAY STR0016	SIZE 18, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Conta"	
				@  62,132 SAY STR0015	SIZE 28, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Categoria"
			
				@  90, 21 SAY STR0018	SIZE 41, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Identificacao"
				@ 100, 25 SAY STR0019	SIZE 31, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Tipo Movimento"
				@ 100,116 SAY STR0020	SIZE 17, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Valor"
				@ 123, 25 SAY STR0021	SIZE 43, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Documento"
				@ 123,116 SAY STR0047	SIZE 44, 9 OF oDlg PIXEL COLOR CLR_HBLUE //"Data Mov."			
		
				@ 146, 25 SAY STR0022	SIZE 28, 7 OF oDlg PIXEL //"Historico"
			
				@  32, 26 MSGET oBcoOrig VAR cBcoOrig Picture "@!"	Valid Vazio(cBcoOrig).Or.(ExistCpo("SA6",cBcoOrig).And. BcoCheck(cBcoDest+cAgenDest+cCtaDest,cBcoOrig+cAgenOrig+cCtaOrig)) SIZE 10, 10 OF oDlg PIXEL
		
				// --------------------------------------------------------------
				// Cria a consulta padrão para o objeto
				// --------------------------------------------------------------
				FstLookUp("SA6", cBcoOrig, oBcoOrig)
		
				@  32, 57 MSGET cAgenOrig			Picture "@!"	Valid Vazio(cAgenOrig).Or.(ExistCpo("SA6",cBcoOrig+cAgenOrig).And. BcoCheck(cBcoDest+cAgenDest+cCtaDest,cBcoOrig+cAgenOrig+cCtaOrig)) SIZE 20, 10 OF oDlg PIXEL HASBUTTON
				@  32, 86 MSGET cCtaOrig			Picture "@!"	Valid Vazio(cCtaOrig).Or.(ExistCpo("SA6",cBcoOrig+cAgenOrig+cCtaOrig).And. BcoCheck(cBcoDest+cAgenDest+cCtaDest,cBcoOrig+cAgenOrig+cCtaOrig)) SIZE 45, 10 OF oDlg PIXEL hasbutton
				@  32,132 MSGET oCodCatOri VAR cCodCatOri F3 "SED" Picture "@!"	Valid ExistCpo("SED", cCodCatOri) .and. ValidCat(cCodCatOri) SIZE 30, 10 OF oDlg PIXEL
			
				// --------------------------------------------------------------
				// Cria a consulta padrão para o objeto
				// --------------------------------------------------------------		
		
				@  70, 26 MSGET oBcoDest VAR cBcoDest Picture "@!"	Valid Vazio(cBcoDest).Or.(ExistCpo("SA6",cBcoDest) .And. BcoCheck(cBcoDest+cAgenDest+cCtaDest,cBcoOrig+cAgenOrig+cCtaOrig)) SIZE 10, 10 OF oDlg PIXEL
		
				// --------------------------------------------------------------
				// Cria a consulta padrão para o objeto
				// --------------------------------------------------------------
				FstLookUp("SA6", cBcoDest, oBcoDest)
		
				@  70, 57 MSGET cAgenDest			Picture "@!"	Valid Vazio(cAgenDest).Or.(ExistCpo("SA6",cBcoDest+cAgenDest).And. BcoCheck(cBcoDest+cAgenDest+cCtaDest,cBcoOrig+cAgenOrig+cCtaOrig)) SIZE 20, 10 OF oDlg PIXEL hasbutton
				@  70, 86 MSGET cCtaDest			Picture "@!"	Valid Vazio(cCtaDest).Or.(ExistCpo("SA6",cBcoDest+cAgenDest+cCtaDest) .And. BcoCheck(cBcoDest+cAgenDest+cCtaDest,cBcoOrig+cAgenOrig+cCtaOrig)) SIZE 45, 10 OF oDlg PIXEL hasbutton
				@  70,132 MSGET oCodCatDes VAR cCodCatDes F3 "SED" Picture "@!"	Valid ExistCpo("SED",@cCodCatDes) .And. ValidCat(cCodCatDes) SIZE 30, 10 OF oDlg PIXEL 
		
				// --------------------------------------------------------------
				// Cria a consulta padrão para o objeto
				// --------------------------------------------------------------		
		
				@ 109, 26 MSCOMBOBOX oCbx 	VAR cTipoTran			ITEMS aCbTpTran SIZE  85, 10 OF oDlg PIXEL
				@ 109,116 MSGET nVlrTran			Picture FieldDic("E5_VALPAG",SD_FPICTURE,"SE5")	Valid POsitivo(nVlrTran) SIZE  63, 10 OF oDlg PIXEL hasbutton
				@ 132, 26 MSGET cDocTran 			Picture "@!"	SIZE  47, 10 OF oDlg PIXEL hasbutton
				@ 132,117 MSGET dDataMov            Picture "@D"    Valid If( dDataMov > CTOD("01/01/80"), .T., Eval( { || HELP(2,"DATMOV",STR0049+DTOC(dDataMov),STR0048), .F. } ) ) SIZE  50, 9  OF oDlg PIXEL HASBUTTON	
				@ 154, 26 MSGET cHistor				Picture "@S22"	SIZE 153, 10 OF oDlg PIXEL hasbutton
			                                          
				//{||lOk:=.T.,If(cBcoDest+cAgenDest+cCtaDest != cBcoOrig+cAgenOrig+cCtaOrig,oDlg:End(),(HELP(2,"BCOINV",STR0035,STR0024),.F.))}
				ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(M1M030TrOk({ cBcoOrig,;
																					 cBcoDest,;
																				 	cCtaOrig,;
																					 cCtaDest,;
																				 	cCodCatOri,;
																					 cCodCatDes,;
																					 cAgenOrig,;
																					 cAgenDest,;
																					 nVlrTran,;								
																					 cDocTran},),(lOk:=.T.,oDlg:End()),Nil) },{||oDlg:End()}) CENTERED
		
			Else
			
				If Len(aExt) >= 13
					cBcoOrig	:= aExt[1]
					cBcoDest	:= aExt[2]
					cAgenOrig	:= aExt[3]
					cAgenDest	:= aExt[4]
					cCtaOrig	:= aExt[5]
					cCtaDest	:= aExt[6]
					cCodCatOri	:= aExt[7]
					cCodCatDes	:= aExt[8]
					cTipoTran	:= aExt[9]
					cHistor	:= aExt[10]
					nVlrTran	:= aExt[11]
					cDocTran	:= aExt[12]
					dDataMov	:= aExt[13]
					lOk := .T.
				Else
					cMsg := "Parâmetros externos inválidos!"
					Help(2,"M030Trans",cMsg,"Verifique se a função que você passou tem todos os parâmetros.")
					lOk := .F.
				EndIf
			
			EndIf
			
	Else
		lOk := .T.
		cBcoOrig	:= SmParentKey(oDados[#"sourceBankId"], "bank")
		If Empty(AllTrim(cBcoOrig[1]))
			lOk := .F.
			SmHelp(2, "BANCOORI", "Id do banco de origem não informado")
		Else
			cAgenOrig	:= cBcoOrig[2]
			cCtaOrig	:= cBcoOrig[3]
			cBcoOrig	:= cBcoOrig[1]
		EndIf
		If Empty(cCodCatOri	:= AllTrim(oDados[#"sourceCategoryId"]))
			lOk := .F.
			SmHelp(2, "CATEGORIA", "Id da categoria financeira de origem não informado")
		EndIf
		cBcoDest	:= SmParentKey(oDados[#"destinationBankId"], "bank")
		If Empty(AllTrim(cBcoDest[1]))
			lOk := .F.
			SmHelp(2, "BANCODEST", "Id do banco de destino não informado")
		Else
			cAgenDest	:= cBcoDest[2]
			cCtaDest	:= cBcoDest[3]
			cBcoDest	:= cBcoDest[1]
		EndIf
		If Empty(cCodCatDes	:= AllTrim(oDados[#"destinationCategoryId"]))
			lOk := .F.
			SmHelp(2, "CATEGORIA", "Id da categoria financeira de destino não informado")
		EndIf
		If Empty(cTipoTran	:= AllTrim(oDados[#"movementType"]))
			lOk := .F.
			SmHelp(2, "TIPOMOV", "Tipo de movimento não informado")
		EndIf
		If Empty(nVlrTran	:= oDados[#"value"])
			lOk := .F.
			SmHelp(2, "VALOR", "Valor do movimento não informado")
		EndIf
		If !Empty(AllTrim(oDados[#"creditDate"]))
			dDataMov	:= stod(oDados[#"creditDate"])
		Else
			lOk := .F.
			SmHelp(2, "DATACRED", "Data de crédito não informada")
		EndIf
		cHistor		:= oDados[#"historic"]
		cDocTran	:= oDados[#"documentClearing"]
	Endif

	If lOk
		If VerifiSald("P",cBcoOrig,cAgenOrig,cCtaOrig,dDataMov,nVlrTran, lTela, @cMsg)
			Begin Transaction
			M030GrvTra(cBcoOrig,cBcoDest,cAgenOrig,cAgenDest,cCtaOrig,cCtaDest,cCodCatOri,;
		            	cCodCatDes,cTipoTran,cHistor,nVlrTran,cDocTran,dDataMov, .T.)
			End Transaction
		Else
			If !lTela
				cMsg := "Saldo insuficiente!"
				Help(2,"M030Trans",cMsg,"Verifique se existe saldo em banco " + Alltrim(cBcoOrig) +;
																		", agência " + Alltrim(cAgenOrig) +;
																		" e conta " + Alltrim(cCtaOrig) +".")
			EndIf															 
			lOk := .F.


		EndIf
	EndIf
EndIf

if !Empty(oDados) .and. lOk
	   smrestresponse('{"msg" : "Transferência realizada com sucesso !"}', .T.) 
endif

Return( lOk )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M030GrvTra³ Autor ³ Marcelo Pimentel  	³ Data ³ 11/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Faz as atualizacoes para transferencia. 					  ³±±
±±³          ³Onde serah gravado dois registros para a Mov Bancaria       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M030GrvTra()   											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SM1M030													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M030GrvTra(cBcoOrig,cBcoDest,cAgenOrig,cAgenDest,cCtaOrig,cCtaDest,cCodCatOri,;
							cCodCatDes,cTipoTran,cHistor,nVlrTran,cDocTran,dDataMov, lTransf)

Local nMoedaOrig  := 1
Local nDecs1      := 2
Local nMoedaDest  := 1
Local nDecs       := 2
Local cCTRTRN		:= ""

DEFAULT lTransf := .F.

If lTransf .AND. !(Empty(cBcoDest+cAgenDest+cCtaDest)) .AND. !(Empty(cBcoOrig+cAgenOrig+cCtaOrig))
	cCTRTRN := SmGetSX8("SE5", "E5_CTRTRN", 15)
EndIf

If !(Empty(cBcoOrig+cAgenOrig+cCtaOrig))
	dbSelectArea( "SA6" )
	dbSeek(xFilial("SA6")+ cBcoOrig + cAgenOrig + cCtaOrig )
	If cPaisLoc != "BRA"
	   nMoedaOrig  := Max(Val(SA6->A6_MOEDA),1)
	   nDecs1      := MsDecimais("1")
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza movimentacao bancaria c/referencia a saida			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Reclock("SE5",.T.)
	SE5->E5_FILIAL		:= xFilial("SE5")
	SE5->E5_DATA		:= dDataMov //dDataBase()
	SE5->E5_BANCO		:= cBcoOrig
	SE5->E5_AGENCIA	:= cAgenOrig
	SE5->E5_CONTA		:= cCtaOrig
	SE5->E5_RECPAG		:= "P"
	SE5->E5_NUMCHEQ	:= cDocTran
	SE5->E5_HISTORI	:= Iif(Empty(cHistor), "Transf para " + POSICIONE("SA6", 1, SA6->(cBcoDest + cAgenDest + cCtaDest), "A6_NOME"), cHistor)
	SE5->E5_TPMOV		:= cTipoTran
	SE5->E5_VALPAG		:= Round(xMoeda(nVlrTran,nMoedaOrig,1,,nDecs1+1),nDecs1)
	SE5->E5_CODCAT		:= cCodCatOri
	SE5->E5_DTDIGIT	:= dDataBase()
	If cPaisLoc != "BRA"
	   SE5->E5_VALBCO	:= nVlrTran
	EndIf
	SE5->E5_FILORIG	:= cFilAnt
	SE5->E5_FLUXO		:= "1" //"Sim"
	SE5->E5_DTCRED	:= dDataMov //dDataBase()
	SE5->E5_CTRTRN	:= cCTRTRN
	MsUnLock()
	If cPaisLoc == "BRA"
	   SmAtuSalBco(cBcoOrig,cAgenOrig,cCtaOrig,dDataBase(),SE5->E5_VALPAG,"-", SE5->E5_DTCRED)
	Else
	   SmAtuSalBco(cBcoOrig,cAgenOrig,cCtaOrig,dDataBase(),SE5->E5_VALBCO,"-", SE5->E5_DTCRED)	
	EndIf   
Endif

If !(Empty(cBcoDest+cAgenDest+cCtaDest))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza movimentacao bancaria c/referencia a entrada        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "SA6" )
	dbSeek(xFilial("SA6")+ cBcoDest + cAgenDest + cCtaDest )
	If cPaisLoc != "BRA"
	   nMoedaDest  := Max(Val(SA6->A6_MOEDA),1)
	   nDecs       := MsDecimais(SA6->A6_MOEDA)
	EndIf	
	Reclock("SE5",.T.)
	SE5->E5_FILIAL 	:= xFilial("SE5")
	SE5->E5_DATA		:= dDataMov //dDataBase()
	SE5->E5_BANCO		:= cBcoDest
	SE5->E5_AGENCIA	:= cAgenDest
	SE5->E5_CONTA		:= cCtaDest
	SE5->E5_RECPAG		:= "R"
	SE5->E5_NUMCHEQ	:= cDocTran
	SE5->E5_HISTORI	:= Iif(Empty(cHistor), "Transf de " + POSICIONE("SA6", 1, SA6->(cBcoOrig + cAgenOrig + cCtaOrig), "A6_NOME"), cHistor)
	SE5->E5_TPMOV		:= cTipoTran
	SE5->E5_VALPAG		:= Round(xMoeda(nVlrTran,nMoedaOrig,1,,nDecs1+1),nDecs1)
	SE5->E5_CODCAT		:= cCodCatDes
	SE5->E5_DTDIGIT	:= dDataBase()
	If cPaisLoc != "BRA"
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Converte o valor da movimentacao da moeda do banco origem para o destino ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   SE5->E5_VALBCO		:= Round(xMoeda(nVlrTran,nMoedaOrig,nMoedaDest,,nDecs+1),nDecs)
	EndIf	
	SE5->E5_FILORIG	:= cFilAnt
	SE5->E5_FLUXO		:= "1" //"Sim"
	SE5->E5_DTCRED	:= dDataMov //dDataBase()
	SE5->E5_CTRTRN	:= cCTRTRN
	SE5->(ConfirmSx8())
	MsUnLock()
	If cPaisLoc == "BRA"
	   SmAtuSalBco(cBcoDest,cAgenDest,cCtaDest,dDataBase(),SE5->E5_VALPAG,"+", SE5->E5_DTCRED)
	Else 
	   SmAtuSalBco(cBcoDest,cAgenDest,cCtaDest,dDataBase(),SE5->E5_VALBCO,"+", SE5->E5_DTCRED)	  
	EndIf
Endif

Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M030Legen   ³ Autor ³ Marcelo Pimentel    ³ Data ³ 11.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1M030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M030Legen(cAlias, nReg, nOpc, nTipo)
Local uRetorno	:= .T.
Local aLegenda	:= {{"BR_AZUL"		, 	"Movimentos de Recebimento Manual"},; 		//1
						{"BR_AMARELO"		, 	"Movimentos de Pagamento Manual"} ,;		//2
						{"BR_VERDE"		,	"Movimentos de Contas a Receber"} ,;		//3
						{"BR_VERMELHO"	,	"Movimentos de Contas a Pagar"},;			//4
						{"BR_PRETO"		,	"Movimentos de Compensação"},;				//5
						{"BR_LARANJA"		,	"Movimentos de Transferência"},;			//6
						{"BR_PINK"			,	"Movimentos de Recebimento Antecipado"},;	//7
						{"BR_MARROM"		, 	"Movimentos de Pagamento Antecipado"},; 	//8
						{"BR_VIOLETA"		,	"Movimentos de Titulos para Desconto"}} 	//9
						
If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
	Aadd(uRetorno, {{ ||SE5->E5_RECPAG == "R".and. Empty(E5_SITUACA) .and. Empty(SE5->E5_PESSOA);
		.and. Empty(SE5->E5_SERIE) .and. Empty(SE5->E5_NUM) .and. Empty(SE5->E5_CTRTRN)}	,aLegenda[1][1] } )
	Aadd(uRetorno, {{ ||SE5->E5_RECPAG == "P".and. Empty(E5_SITUACA) .and. Empty(SE5->E5_PESSOA);
		.and. Empty(SE5->E5_SERIE) .and. Empty(SE5->E5_NUM) .and. Empty(SE5->E5_CTRTRN)}	,aLegenda[2][1] } )
	Aadd(uRetorno, {{ ||SE5->E5_RECPAG == "R".and. Empty(E5_SITUACA) .and. SE5->E5_MOVBCO == '1';
		.and. Empty(SE5->E5_TIPODOC)}	,aLegenda[3][1] } )
	Aadd(uRetorno, {{ ||SE5->E5_RECPAG == "P".and. Empty(E5_SITUACA) .and. SE5->E5_MOVBCO == '1';
		.and. Empty(SE5->E5_TIPODOC)}	,aLegenda[4][1] } )
	Aadd(uRetorno, {{ ||SE5->E5_TIPODOC == "CMP"}	,aLegenda[5][1] } )
	Aadd(uRetorno, {{ ||!Empty(SE5->E5_CTRTRN)}	,aLegenda[6][1] } )
	Aadd(uRetorno, {{ ||SE5->E5_TIPO == "A"}		,aLegenda[7][1] } )
	Aadd(uRetorno, {{ ||SE5->E5_TIPO == "B"}		,aLegenda[8][1] } )
	Aadd(uRetorno, {{ ||SE5->E5_TIPODOC == "TM "}	,aLegenda[9][1] } )
	
Else
	BrwLegenda(STR0008, STR0007, aLegenda) //"Movimento Bancário"###"Legenda"
Endif

uRetorno := SmSubTitle(uRetorno, aLegenda, nTipo)

Return uRetorno            


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M030GrvRecºAutor  ³Paulo Carnelossi    º Data ³  30/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para Gravar Carteira e atualizar saldo bancario      º±±
±±º          ³utilizada pela funcao AXINCLUI                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M030GrvRec(lAltera,nValorAnt,dDataAnt)   
Local cRecPag	:="R"
Local nDecs     := 2
Local nMoedaBco := 1
DEFAULT lAltera := .F.

If cPaisLoc != "BRA"
   SA6->(dbSetOrder(1))
   If SA6->(DbSeek(xFilial("SA6")+SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA))
	   nMoedaBco := Max(Val(SA6->A6_MOEDA),1)
   Endif	   
   nDecs    := MsDecimais("1")	   
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Identificador de <R>ecebimento                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("SE5")
SE5->E5_RECPAG  := cRecPag
SE5->E5_MOVBCO  := "1"
If cPaisLoc != "BRA"	
   SE5->E5_VALPAG  := Round(xMoeda(SE5->E5_VALBCO,nMoedaBco,1,SE5->E5_DATA,nDecs+1),nDecs)
EndIf
If Empty(SE5->E5_CTRCOM)
	SE5->E5_CTRCOM := cCtrCom
EndIf
MsUnlock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Saldo Bancario                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lAltera .Or. nValorAnt <> SE5->E5_VALPAG
	If cPaisLoc == "BRA"
		If lAltera
			SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,dDataAnt,nValorAnt,"-", SE5->E5_DTCRED)
		EndIf
		SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALPAG,"+", SE5->E5_DTCRED)
	Else 
		If lAltera
			SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,dDataAnt,nValorAnt,"-", SE5->E5_DTCRED)
		EndIf
		SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALBCO,"+", SE5->E5_DTCRED)	
	EndIf   
EndIf
	
Return (.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M030ExcRecºAutor  ³Paulo Carnelossi    º Data ³  30/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para Gravar Carteira e atualizar saldo bancario      º±±
±±º          ³utilizada pela funcao AXINCLUI                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M030ExcRec(nValorAnt,dDataAnt)   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Saldo Bancario										        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"
	SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,dDataAnt,nValorAnt,"-",SE5->E5_DTCRED)
Else 
	SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,dDataAnt,nValorAnt,"-",SE5->E5_DTCRED)
EndIf   

Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M030ExcPagºAutor  ³Paulo Carnelossi    º Data ³  30/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para Gravar Carteira e atualizar saldo bancario      º±±
±±º          ³utilizada pela funcao AXINCLUI                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M030ExcPag(nValorAnt,dDataAnt)   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Saldo Bancario										        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"
	SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,dDataAnt,nValorAnt,"+", SE5->E5_DTCRED)
Else 
	SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,dDataAnt,nValorAnt,"+", SE5->E5_DTCRED)
EndIf   

Return (.T.)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M030GrvPagºAutor  ³Paulo Carnelossi    º Data ³  30/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para Gravar Carteira e atualizar saldo bancario      º±±
±±º          ³utilizada pela funcao AXINCLUI                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M030GrvPag(lAltera,nValorAnt,dDataAnt)

Local cRecPag	:="P"
Local nDecs     := 2
Local nMoedaBco := 1

DEFAULT lAltera := .F.
If cPaisLoc != "BRA"
   SA6->(dbSetOrder(1))
   If SA6->(DbSeek(xFilial("SA6")+SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA))
	   nMoedaBco := Max(Val(SA6->A6_MOEDA),1)
	Endif	   
	nDecs    := MsDecimais("1")	   
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Identificador de <P>agamento						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("SE5")
SE5->E5_RECPAG  := cRecPag
SE5->E5_MOVBCO  := "1"
If cPaisLoc != "BRA"	
   SE5->E5_VALPAG  := Round(xMoeda(SE5->E5_VALBCO,nMoedaBco,1,SE5->E5_DATA,nDecs+1),nDecs)
EndIf	
If Empty(SE5->E5_CTRCOM)
	SE5->E5_CTRCOM 		:= cCtrCom
EndIf
MsUnlock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Saldo Bancario										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"
	If lAltera
	   SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,dDataAnt,nValorAnt,"+", SE5->E5_DTCRED)
	EndIf
   SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALPAG,"-", SE5->E5_DTCRED)
Else 
	If lAltera
	   SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,dDataAnt,nValorAnt,"+", SE5->E5_DTCRED)
	EndIf
   SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALBCO,"-", SE5->E5_DTCRED)	
EndIf   	

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M030TdOK  ºAutor  ³Paulo Carnelossi    º Data ³  30/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida Categoria Financeira em AXINCLUI                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M030TdOk(cCart)

Local lRet := .T.
Local cRatObr   := Upper(GetMV("MV_RATOBR"))
Local lRatObr   := Substr(cRatObr,AT("MOVBAN=",cRatObr)+7,1) == "1"
SED->(dbSetOrder(1))
SED->(dbSeek(xFilial("SED")+M->E5_CODCAT))

If M->E5_RECPAG == "R" .And. SED->ED_TPCART == "2"
   Help(2,"CATEG_INV","Tipo de Categoria financeira inválida.","Você esta tentando utilizar uma categoria de despesa para uma movimentação de receita. Verifique a categoria selecionada.")
	lRet := .F.
ElseIf M->E5_RECPAG == "P" .And. SED->ED_TPCART == "1" 
   Help(2,"CATEG_INV","Tipo de Categoria financeira inválida.","Você esta tentando utilizar uma categoria de receita para uma movimentação de despesa. Verifique a categoria selecionada.")
	lRet := .F.
EndIf

If (lRet .And. !(SED->ED_TPCART$"890")) .And. ( Empty(M->E5_BANCO) .Or. Empty(M->E5_AGENCIA).Or.Empty(M->E5_CONTA))
   Help(2,"NO_BANCO","Banco/Agência/Conta informado invalido.","Os campos Banco/Agência/Conta deverão ser preenchidos obrigatóriamente para esta categoria selecionada ( 8=Provisão, 9=Depreciação e 0=Apropriação de Custos ). Verifique os campos informados.")
   lRet := .F.
EndIf

If (lRet .And. (SED->ED_TPCART$"890")) .And. ( !Empty(M->E5_BANCO) .Or. !Empty(M->E5_AGENCIA).Or.!Empty(M->E5_CONTA))
   Help(2,"CHK_BANCO","Banco/Agência/Conta informado invalido.","Os campos Banco/Agência/Conta não deverão ser preenchidos obrigatóriamente para esta categoria selecionada ( 8=Provisão, 9=Depreciação e 0=Apropriação de Custos ). Verifique os campos informados.")
   lRet := .F.
EndIf

If lRet .And. !VerifiSald(M->E5_RECPAG,M->E5_BANCO,M->E5_AGENCIA,M->E5_CONTA,M->E5_DATA,M->E5_VALPAG)
	lRet := .F.
EndIf

If Len(aColsSDE) == 0 .And. M->E5_VALPAG != SE5->E5_VALPAG .Or. lRatObr
	M1M030Rte(.F.,.T.,.F.)
EndIf

If lRet .And. Len(aColsSDE) == 0 .And. lRatObr
	SmHelp(2, "RATEIO", STR0055, STR0056) //Título não possui rateio. ##É necessário informar o rateio.
	lRet := .F.
EndIf

Return lRet

Function M1M030TrOk(aArrayChk)
Local nx
Local lRet := .T.

For nx := 1 to Len(aArrayChk)
	If Empty(aArrayChk[nx])
		Help(2,"M1M030OK",STR0038,STR0039)  //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique os campos obrigatorios."
		lRet := .F.
		Exit
	EndIf
Next

Return lRet

Function BcoCheck(cBco1,cBco2)
Local lRet := .T.

If cBco1==cBco2
	Help(2,"M1M030BCO",STR0040,STR0041) //"A conta destino não poderá ser a mesma conta origem."###"Verifique as contas origem/destino informadas."
	lRet := .F.
EndIf    

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M1M030Rte³ Autor ³Wellington A Santos     ³ Data ³25.05.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chamada para o usuario informar o rateio                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M1M030Rte(ExpN1,ExpL1,ExpL2)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Tipo de operacao                                   ³±±
±±³			 ³ ExpL1 = Parametro logico indicando alteracao               ³±±
±±³			 ³ ExpL2 = Parametro logico indicando visualizacao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1M030Rte(lAltera,lVisual,lTela)

Local lRetorno  := .T.
Local nOpc      := If( lAltera, 4, If( lVisual, 2, 3 ) )
Local cStrChave := ""
Default lTela   := .T.
Default lALtera := .T.
Default lVisual := .F.
Private N		:= 1
Private aCols   := {}
Private aHeader := {}

If VldObrigat("SE5")
	If Empty(cCtrCom) .And. lAltera
		cCtrCom := SmGetSX8("SE5", "E5_CTRCOM", 12)
	EndIf
	cStrChave := cCtrcom+"/"+M->E5_RECPAG+"/"+M->E5_PESSOA

	NfeRatCC(aHeadSDE,aColsSDE,lAltera,,lVisual,nOPc,"SM1M030",cStrChave,.F.,lTela)
EndIf
Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M1M030Gra³ Autor ³Wellington A Santos     ³ Data ³25.05.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gravacao dos dados de rateio                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M1M030Gra(ExpN1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Tipo de operacao                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M030Gra(nOpc)
Local nxI, nxY, nxW, nxZ, nCont := 0
Local lGrvRat := .F.
Local cChaveSDE := xFilial("SD5")+SE5->E5_CTRCOM+Space(Len(SDE->DE_SERIE))+Space(Len(SDE->DE_PESSOA))
Local cAliasAux := Alias()

//se for alteracao, e existir dados gravados, verifico se o conteudo do array possui alguma coisa, 
//para nao deixar apagar tudo sem que o usuario entre no botao de rateio clickando direto no ok
If ( nOPc == 4  .And. Len(aColsSDE) > 0 .And. !Empty(aColsSDE[1][2]) ) .Or. nOPc == 5
	SDE->(DbSetOrder(1))
	If SDE->(dbSeek(cChaveSDE))
		While !SDE->(Eof()) .And. cChaveSDE == SDE->(xFilial("SDE")+DE_DOC+DE_SERIE+DE_PESSOA) .And. AllTrim(SDE->DE_ORIGEM) == "SM1M030"
			If Len(Alltrim(xFilial("SE5"))) != 4 .Or. SE5->E5_FILIAL == SDE->DE_FILORIG	
				RecLock("SDE",.F.)
				SDE->(dbDelete())
				SDE->( MsUnLock() )
			EndIf
			SDE->(dbSkip())
		EndDo	

	EndIf
	M030ExcMov(SE5->E5_FILIAL,SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DTCRED)
EndIf

If nOPc == 3 .Or. nOPc == 4

	If (nxY	:= aScan(aColsSDE,{|x| x[1] == "001"})) > 0
		For nxZ := 1 To Len(aColsSDE[nxY][2])
			If !aColsSDE[nxY][2][nxZ][Len(aHeadSDE)+1] .And. GdFieldGet("DE_PERC",nxZ,NIL,aHeadSDE,ACLONE(aColsSDE[NxY,2])) > 0
				SDE->(DbSetOrder(1))
				RecLock("SDE",.T.)
				nCont += 1
				For nxW := 1 To Len(aHeadSDE)
					If aHeadSDE[nxW][10] <> "V"
						SDE->(FieldPut(FieldPos(aHeadSDE[nxW][2]),aColsSDE[nxY][2][nxZ][nxW]))
					EndIf
				Next nxW
				SDE->DE_FILIAL  := xFilial("SDE")
				SDE->DE_ORIGEM  := "SM1M030"
				SDE->DE_CUSTO1  := (SE5->E5_VALPAG*(SDE->DE_PERC/100))
				SDE->DE_ITEM    := StrZero(nCont,Len(SDE->DE_Item))
				SDE->DE_DOC     := SE5->E5_CTRCOM
				SDE->DE_TIPO    := SE5->E5_TIPO
				SDE->DE_PESSOA  := SE5->E5_PESSOA
				SDE->DE_SERIE   := Space(Len(SDE->DE_SERIE))
				SDE->DE_EMISSAO := dDatabase()
				SDE->DE_CODCAT  := SE5->E5_CODCAT
				SDE->DE_FILORIG := Iif(nOPc == 3,cFilAnt,SE5->E5_FILORIG)
				SDE->( MsUnLock() )
			EndIf
		Next nxZ
	EndIf

EndIf
     
dbSelectArea(cAliasAux)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³VerifiSald³ Autor ³Guilherme Spadaccia    ³ Data ³27.12.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Verifica Saldo Bancario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M1M030Gra(Pagamento,                                        ³±±
±±³       	 ³          Codigo do banco,                                  ³±±
±±³       	 ³          Agencia,                                          ³±±
±±³       	 ³          Conta,                                            ³±±
±±³       	 ³          data da Movimentacao,                             ³±±
±±³       	 ³          Valor da movimentacao)                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerifiSald(cRecpag,cBanco,cAgencia,cConta,dData,nValpag, lTela, cMsg)
Local oDados     := SmRestContent() // Alessandro em 16/12/2015
Local lRet       := .T.

Default lTela := .T.
default cMsg := ""
If cRecpag == "P"
	If SE8->( DbSeek(xFilial("SE8")+cBanco+cAgencia+cConta+DTOS(dData)) )
		If (SE8->E8_VALOR < 0) .Or. (SE8->E8_VALOR - nValpag < 0)
			If empty(oDados) // Alessandro em 16/12/2015
				If lTela
					lRet := MsgYesNo(STR0051,STR0052)//Saldo bancário disponível nesta conta não é suficiente para efetuar o pagamento. Caso prossiga o saldo da conta ficará negativo. Deseja prosseguir?###Saldo Insuficiente
				Else
					lRet := .T.
					cMsg := STR0051 + STR0054 //Saldo bancário disponível nesta conta não é suficiente para efetuar o pagamento. Caso prossiga o saldo da conta ficará negativo. Deseja prosseguir?#[SIM]"				
				EndIf
			else	// Alessandro em 16/12/2015
				lRet := .T. // Alessandro em 16/12/2015
			endif	// Alessandro em 16/12/2015
		EndIf
	EndIf
EndIf

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} M030DelTrn
Realiza a exclusão de Tranferências Bancárias.
@author Mateus Boiani
@since 24/06/2016
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function M030DelTrn(cAlias)

Local nValAnt		:= SE5->E5_VALPAG
Local dDataAnt	:= SE5->E5_DATA
Local cCTRTRN 	:= SE5->E5_CTRTRN
Local nRecno
Local cFunc		:= ""
If MsgYesNo(STR0057)//Este título foi incluido através de uma Transferência entre duas contas. Deseja excluir as duas movimentações ?
	
	If SE5->E5_RECPAG== "P"
		cFunc := "M030ExcPag"
	ElseIf SE5->E5_RECPAG== "R"
		cFunc := "M030ExcRec"
	EndIf
	
	If AxDeleta(cAlias,STR0008+" - "+UPPER(STR0045),,,,,''+cFunc+''+'('+STR(nValAnt)+',CTOD("'+DTOC(dDataAnt)+'") )') > 0	//"Movimento Bancário"
		CTB_Del()
		M1M030Gra(5)
		DbSelectArea(cAlias)
		DbSetOrder(15)
		If DbSeek(xFilial(cAlias)+cCTRTRN)
			nRecno := SE5->(RECNO())
			If cFunc == "M030ExcPag"
				M030ExcRec(SE5->E5_VALPAG,SE5->E5_DATA)
			Else
				M030ExcPag(SE5->E5_VALPAG,SE5->E5_DATA)
			EndIf
			M1M030Gra(5)
			SE5->(DbGoTo(nRecno))
			CTB_Del()
			SE5->(DbGoTo(nRecno))
			RecLock("SE5",.F.)
			SE5->( dbDelete() )
			SE5->( MsUnLock() )
		EndIf
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SmTranSub
Retorna o status do Movimento Bacanrio

@author Janaina de Jesus
@since 22/09/2016
/*/
//-------------------------------------------------------------------
Function SmTranSub(cValor)
Local cRet := ""

If PCount() == 0
	cRet := "(CASE WHEN E5_RECPAG = 'R' and E5_SITUACA = '' and E5_SERIE = '' and E5_NUM = '' and E5_CTRTRN = '' THEN 1 "
	cRet += "WHEN E5_RECPAG = 'P' and E5_SITUACA = '' and E5_SERIE = '' and E5_NUM = '' and E5_CTRTRN = '' THEN 2 "
	cRet += "WHEN E5_RECPAG = 'R' and E5_SITUACA = '' and E5_MOVBCO = '1' and E5_TIPODOC = '' THEN 3 "
	cRet += "WHEN E5_RECPAG = 'P' and E5_SITUACA = '' and E5_MOVBCO = '1' and E5_TIPODOC = '' THEN 4 "
	cRet += "WHEN E5_TIPODOC = 'CMP' THEN 5 "
	cRet += "WHEN E5_CTRTRN != '' THEN 6 "
	cRet += "WHEN E5_TIPO = 'A' THEN 7 "
	cRet += "WHEN E5_TIPO = 'B' THEN 8 "
	cRet += "WHEN E5_TIPODOC = 'TM ' THEN 9 "
	cRet += "END)"
ElseIf cValor == "1"
	cRet := "E5_RECPAG = 'R' and E5_SITUACA = '' and E5_SERIE = '' and E5_NUM = '' and E5_CTRTRN = ''"
ElseIf cValor == "2"
	cRet := "E5_RECPAG = 'P' and E5_SITUACA = '' and E5_SERIE = '' and E5_NUM = '' and E5_CTRTRN = ''"
ElseIf cValor == "3"
	cRet := "E5_RECPAG = 'R' and E5_SITUACA = '' and E5_MOVBCO = '1' and E5_TIPO = '2'"
ElseIf cValor == "4"
	cRet := "E5_RECPAG = 'P' and E5_SITUACA = '' and E5_MOVBCO = '1' and E5_TIPO = '1'"
ElseIf cValor == "5"
	cRet := "E5_TIPODOC = 'CMP'"
ElseIf cValor == "6"
	cRet := "E5_CTRTRN != ''"
ElseIf cValor == "7"
	cRet:=  "E5_TIPO = 'A'"
ElseIf cValor == "8"
	cRet:=  "E5_TIPO = 'B'"
ElseIf cValor == "9"
	cRet:= "E5_TIPODOC = 'TM '"
Else
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido de querystring"
Endif

Return cRet

Static Function SetValue(oModel, oCab, cCampo, uValor)
Local aError

If uValor != nil
	If !oCab:SetValue(cCampo, uValor)
		aError := oModel:GetErrorMessage()
		UserException(aError[6] + ". " + aError[7])
	EndIf
EndIf

Return

Function M030ExcMov(cFil,cBanco,cAgencia,cConta,dData)
Local cChave := cFil+cBanco+cAgencia+cConta+DtoS(dData)
Local aAreaSE5  := GetAreas({"SE5"})

DbSelectArea("SE5")
DbSetOrder(4) //E5_FILIAL+E5_BANCO+E5_AGENCIA+E5_CONTA+DTOS(E5_DATA)+E5_NUM+E5_PARCELA
If !(SmSeek(xFilial("SE5")+cBanco+cAgencia+cConta+DtoS(dData)))

	DbSelectArea("SE8")
	DbSetOrder(1) //E8_FILIAL+E8_BANCO+E8_AGENCIA+E8_CONTA+DTOS(E8_DATA)
	SmSeek(xFilial("SE8")+cBanco+cAgencia+cConta+DtoS(dData))
	While SE8->(!EoF()) .And. SE8->(xFilial("SE8")+E8_BANCO+E8_AGENCIA+E8_CONTA+DTOS(E8_DATA)) == cChave
		RecLock("SE8",.F.)
		DbDelete()
		MsUnLock()
	
		SE8->(DbSkip())
	EndDo
	
EndIf

RestAreas(aAreaSE5)

Return