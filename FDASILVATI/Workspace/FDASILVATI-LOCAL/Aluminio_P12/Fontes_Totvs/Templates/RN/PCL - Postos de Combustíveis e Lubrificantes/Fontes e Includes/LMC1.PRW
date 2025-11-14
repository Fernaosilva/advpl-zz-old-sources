#include "PROTHEUS.CH"
#include "lmc1.ch"
#xtranslate bSETGET(<uVar>) => { | u | If( PCount() == 0, <uVar>, <uVar> := u ) }
#include "rwmake.ch"

Static nStqAbert := NIL


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLMC1      บAutor  ณMicrosiga           บ Data ณ  12/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para inclusao manual do Livro de Movimentacao de    บฑฑ
ฑฑบ          ณ Combustiveis - LMC.                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Postos de Combustiveis e Lubrificantes               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function LMC1()     // incluido pelo assistente de conversao do AP5 IDE em 27/04/00
Local	oCbBico := NIL
Local	oCbTanq := NIL
Local	oLbProd := NIL
Local	aTanqs	 := {}
Local	aBicos  := {}
Local  nI		 := 0
Local	cI		 := ""
Local	cVal	 := ""

Private __dData     := dDataBase
Private __cBico     := ""
Private __cTanque   := ""
Private __nAbert    := __nEntrad := __nVolDis :=__nVenDia := __nPrcDia := __nVenTnq := __nAferic := __nAcum := __nTotal:= __nVenTot := 0
Private __cProd     := space(15)
Private __cDescPr   := space(30)
Private __cNota     := ""
Private __cLocal    := ""
Private __nValAcuv  := __nPrcAcuv := __nValAcuf := __nPrPro := 0
Private __cTesAfer  := SuperGetMV("MV_TESAFER",,"")
Private __cAbert    := ""
Private __cTotTq    := ""
Private __cEntTQ    := ""
Private __cVenTQ    := ""
Private __nTanque   := 0


//Variaveis que controla o estoque dos tanques

For nI:= 1 to 20
	cVal := StrZero(nI,2)
	//Variaveis __cAbert
	cI := "__cAbert" + cVal
	&cI:= 0
	
	//Variaveis __cTotTq
	cI := "__cTotTq" + cVal
	&cI:= 0
	
	//Variaveis __cTotTq
	cI := "__cEntTQ" + cVal
	&cI:= 0
	
	//Variaveis __cVenTQ
	cI := "__cVenTQ" + cVal
	&cI:= 0
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CHKTEMPLATE("PCL")

@ 000,000 TO 520,400 DIALOG oDlg1 TITLE STR0001 //"Lancamento de L.M.C"

@ 015,010 Say STR0002 //"Data.:"
@ 015,040 Get __dData     picture "@D" size 50,20

@ 035,010 Say STR0003 //"Produto.:"
__oProd := TGet():New(035,040, bSETGET(__cProd), oDlg1,30,10,"@!"  ,{|| !Empty(__cProd) .AND. VALPROD(@oCbTanq,@oCbBico,@oLbProd)},,,,,,.T.,,,,,,,,,"SB1")

oLbProd := TSay():New(035,075,{||Alltrim(__cDescPr)},oDlg1,,,,,,.T.,CLR_RED,CLR_WHITE,200,20)

@ 055,010 Say STR0018 //"Bico.:"
oCbBico := TComboBox():New(065,010,{|u|if(PCount()>0,__cBico:=u,__cBico)}, aBicos,50,10,oDlg1,,{|| ValBico(oCbBico,@oCbTanq) },,,,.T.,,,,,,,,,'__cBico')

@ 055,100 Say STR0019 //"Tanque.:"
oCbTanq := TComboBox():New(065,100,{|u|if(PCount()>0,__cTanque:=u,__cTanque)},aTanqs,50,10,oDlg1,,{||},,,,.T.,,,,,,,,,'__cTanque')
oCbTanq:lReadOnly := .T.

@ 085,010 Say STR0005 //"Estoque de Abertura.:"
@ 085,070 Get __nAbert    picture "@E 999,999,999,999,999.999" size 100,25 Valid VALEST()

@ 105,010 Say STR0006 //"Entrada de Combustivel.:"
@ 105,070 Get __nEntrad   picture "@E 999,999,999,999,999.999" size 100,25

@ 125,010 Say STR0007 //"Volume Disponivel.:"
@ 125,070 Get __nVolDis   picture "@E 99,999,999,999,999.9999" size 100,25 Valid VALVOL()

@ 145,010 Say STR0008 //"Afericao.:"
@ 145,070 Get __nAferic   picture "@E 99,999,999,999,999.9999" size 100,25 Valid VALAFER()

@ 165,010 Say STR0009 //"Vendas no Bico.:"
@ 165,070 Get __nVenDia   picture "@E 999,999,999.9999" size 100,25

@ 185,010 Say STR0012 //"Acumulado do Mes.:"
@ 185,070 Get __nAcum     picture "@E 999,999,999,999,999.999" size 100,25 Valid ACUMUL()

@ 205,010 Say STR0013 //"Estoque Final:"
@ 205,070 Get __nTotal    picture "@E 99,999,999,999,999.9999" size 100,25 Valid VALTOT()

@ 245,090 BMPBUTTON TYPE 1 ACTION (Conf(@oCbTanq,@oCbBico,@oLbProd),__oProd:SetFocus())
@ 245,140 BMPBUTTON TYPE 2 ACTION Sair()

ACTIVATE DIALOG oDlg1 CENTERED

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณConf      บAutor  ณMicrosiga           บ Data ณ  12/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina executada apos confirmacao do usuario, 			  บฑฑ
ฑฑบ          ณ atribuindo valores para a LF1                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Postos de Combustiveis e Lubrificantes               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Conf(oCbTanq,oCbBico,oLbProd) //Confirma a Inclusao no LMC
Local nPosNota	:= 1                    	// Posicao atual da string __cNota 
Local nTamLF1	:= TamSx3("LF1_NOTA")[1]	// Tamanho do campo de numero de nota fiscal
Local nI	:= 0
Local cI	:= ""
Local cVal	:= ""
Local lRet	:= .T.
Local lAchou := .F.

DbSelectArea("LF1")
LF1->(DbSetOrder(1))
lAchou := LF1->(DbSeek(xFilial("LF1")+__cProd+DTOS(__dData)))

If (lAchou .AND. !(LF1->LF1_BICO == __cBico) .AND. !(LF1->LF1_TANQUE == __cTanque)) .OR. !lAchou 
	VALTOTTQ()

	RECLOCK("LF1",.T.)
	replace LF1->LF1_FILIAL  with xFilial("LF1")
	replace LF1->LF1_DATA    with __dData
	replace LF1->LF1_BICO    with __cBico
	replace LF1->LF1_TANQUE  with __cTanque
	replace LF1->LF1_PRODUT  with __cProd
	replace LF1->LF1_ABERT   with __nAbert
	replace LF1->LF1_ENTRAD  with __nEntrad
	replace LF1->LF1_ENCFIN  with 0  // Nao grava o Encerrante Final, pois o Encerrante e por bico nao por produto
	replace LF1->LF1_ENCINI  with 0  // Nao grava o Encerrante Inicial, pois o Encerrante e por bico nao por produto
	replace LF1->LF1_AFERIC  with __nAferic
	replace LF1->LF1_VENDAS  with __nVenDia
	replace LF1->LF1_VLRITE  with __nPrcDia
	replace LF1->LF1_ESTESC  with __nTotal
	replace LF1->LF1_ESTFEC  with __nTotal
	replace LF1->LF1_VOLDIS  with __nVoldis
	replace LF1->LF1_NOTA    with SUBSTR(__cNota,nPosNota,nTamLF1)
	replace LF1->LF1_NOTA02  with SUBSTR(__cNota,nPosNota+=nTamLF1,nTamLF1)
	replace LF1->LF1_NOTA03  with SUBSTR(__cNota,nPosNota+=nTamLF1,nTamLF1)
	replace LF1->LF1_NOTA04  with SUBSTR(__cNota,nPosNota+=nTamLF1,nTamLF1)
	replace LF1->LF1_NOTA05  with SUBSTR(__cNota,nPosNota+=nTamLF1,nTamLF1)
	replace LF1->LF1_ACUMUL  with __nAcum
	replace LF1->LF1_VTAQ01  with __cTotTq01
	replace LF1->LF1_VTAQ02  with __cTotTq02
	replace LF1->LF1_VTAQ03  with __cTotTq03
	replace LF1->LF1_VTAQ04  with __cTotTq04
	replace LF1->LF1_VTAQ05  with __cTotTq05
	replace LF1->LF1_VTAQ06  with __cTotTq06
	replace LF1->LF1_VTAQ07  with __cTotTq07
	replace LF1->LF1_VTAQ08  with __cTotTq08
	replace LF1->LF1_VTAQ09  with __cTotTq09
	replace LF1->LF1_VTAQ10  with __cTotTq10
	replace LF1->LF1_VTAQ11  with __cTotTq11
	replace LF1->LF1_VTAQ12  with __cTotTq12
	replace LF1->LF1_VTAQ13  with __cTotTq13
	replace LF1->LF1_VTAQ14  with __cTotTq14
	replace LF1->LF1_VTAQ15  with __cTotTq15
	replace LF1->LF1_VTAQ16  with __cTotTq16
	replace LF1->LF1_VTAQ17  with __cTotTq17
	replace LF1->LF1_VTAQ18  with __cTotTq18
	replace LF1->LF1_VTAQ19  with __cTotTq19
	replace LF1->LF1_VTAQ20  with __cTotTq20
	replace LF1->LF1_ESTI01  with __cAbert01
	replace LF1->LF1_ESTI02  with __cAbert02
	replace LF1->LF1_ESTI03  with __cAbert03
	replace LF1->LF1_ESTI04  with __cAbert04
	replace LF1->LF1_ESTI05  with __cAbert05
	replace LF1->LF1_ESTI06  with __cAbert06
	replace LF1->LF1_ESTI07  with __cAbert07
	replace LF1->LF1_ESTI08  with __cAbert08
	replace LF1->LF1_ESTI09  with __cAbert09
	replace LF1->LF1_ESTI10  with __cAbert10
	replace LF1->LF1_ESTI11  with __cAbert11
	replace LF1->LF1_ESTI12  with __cAbert12
	replace LF1->LF1_ESTI13  with __cAbert13
	replace LF1->LF1_ESTI14  with __cAbert14
	replace LF1->LF1_ESTI15  with __cAbert15
	replace LF1->LF1_ESTI16  with __cAbert16
	replace LF1->LF1_ESTI17  with __cAbert17
	replace LF1->LF1_ESTI18  with __cAbert18
	replace LF1->LF1_ESTI19  with __cAbert19
	replace LF1->LF1_ESTI20  with __cAbert20
	
	LF1->(MSUNLOCK())
	
	DbSelectArea("LF1")
	LF1->(DbSetOrder(1))
	
	//Zera todas as variaveis, para novo lancamento
	
	__dData     := dDataBase
	__cBico     := ""
	__cTanque   := ""
	__nAbert    := __nEntrad := __nVolDis := __nVenDia := __nPrcDia := __nVenTnq := __nAferic := __nAcum := __nTotal:= __nVenTot := 0
	__cProd     := space(15)
	__cDescPr   := space(30)
	__cNota     := ""
	__nValAcuv  := __nPrcAcuv := __nValAcuf:= __nPrPro := 0
	__cAbert    := ""
	__cTotTq    := ""
	__cEntTQ    := ""
	__cVenTQ    := ""
	__nTanque   := 0
	
	//Variaveis que controla o estoque dos tanques
	
	For nI:= 1 to 20
		cVal := StrZero(nI,2)
		//Variaveis __cAbert
		cI := "__cAbert" + cVal
		&cI:= 0
		
		//Variaveis __cTotTq
		cI := "__cTotTq" + cVal
		&cI:= 0
		
		//Variaveis __cTotTq
		cI := "__cEntTQ" + cVal
		&cI:= 0
		
		//Variaveis __cVenTQ
		cI := "__cVenTQ" + cVal
		&cI:= 0
	Next nI
	
	oCbTanq:aItems := {""}
	oCbBico:aItems := {""}
	oLbProd:lTransparent := .T.
	
	DbSelectArea("LF1")
	LF1->(DbSetOrder(1))
Else
	MsgAlert(STR0014 + Dtoc(__dData) + STR0015 + __cProd + " !!!" , STR0016) //"Jแ existe lan็amento de LMC na data "###" , para o produto "###"Aten็ใo"
	lRet := .F.
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณSair      บAutor  ณMicrosiga           บ Data ณ  04/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSai da tela de lancamento do LMC								 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Postos de Combustiveis e Lubrificantes               บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Sair()

Close(oDlg1)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณVALPROD   บAutor  ณMicrosiga           บ Data ณ  04/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para imprimir o nome do Produto							 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Postos de Combustiveis e Lubrificantes               บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function VALPROD(oCbTanq,oCbBico,oLbProd)
Local lRet		:= .T.
Local cFilLEI	:= ""
Local cTanq	:= ""
Local cBico	:= ""

If lRet
	DbSelectArea("LEI")
	cFilLEI := xFilial("LEI")
	LEI->(DbSetOrder(3))	
	If LEI->(DbSeek(cFilLEI+__cProd))
		__cDescPr := LEI->LEI_DESCPR
		
		// Gravacao de todos os codigos de Tanque e codigos de Bicos
		While LEI->(!EOF()) .and. cFilLEI+__cProd == LEI->LEI_FILIAL+LEI->LEI_PROD
			// Verifica se ja existe o Tanque
			cTanq	+= LEI->LEI_TANQUE + "/"
			
			// Verifica se ja existe o Bico
			cBico   += LEI->LEI_BICO + "/"
			
			LEI->(DbSkip())
		Enddo
		
		// Para apagar a ultima barra		
		cTanq := SUBSTR(cTanq,1,Len(cTanq)-1)
		cBico := SUBSTR(cBico,1,Len(cBico)-1)
		
		oCbTanq:aItems := StrTokArr(cTanq,'/')
		oCbBico:aItems := StrTokArr(cBico,'/')
		
	Else
		MsgAlert(STR0017,STR0016) //"C๓digo de Bico Invแlido !!!"###"Aten็ใo"
		lRet := .F.
	Endif
	
	If lRet	
		oLbProd:lTransparent := .F.
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณVALEST	   บAutor  ณMicrosiga           บ Data ณ  04/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que valida o Estoque de Abertura						 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Postos de Combustiveis e Lubrificantes               บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function VALEST()
Local cFilSb2		:= ""
Local lRet			:= .T.
Local __nLTanque	:= 0

If !nStqAbert == NIL .AND. nStqAbert == __nAbert
	lRet := .F.
EndIf

If lRet

	ENTRAD() // Funcao que valida a entrada de combustiveis no tanque
	VALVEN()// Funcao que valida a venda de combustivel no tanque
	
	DbSelectArea("LF1")
	LF1->(DbSetOrder(1))
	
	If LF1->(DbSeek(xFilial("LF1") + __cProd + DTOS(__dData - 1)))
		// Estoque de Abertura Total
		__nAbert := LF1->LF1_ESTFEC
		
		For __nLTanque := 1 to 20
			
			// Gravar o Codigo do Tanque
			__cAbert  := "__cAbert"      + StrZero(__nLTanque,2)
			__cTotTq  := "LF1->LF1_VTAQ" + StrZero(__nLTanque,2)
			
			// Estoque de Abertura por Tanque
			&__cAbert  := &__cTotTq
		Next __nLTanque
		
	Else
		
		SB2->(DbSetOrder(1))
		cFilSb2 := xFilial("SB2")
		SB2->(DbSeek(cFilSb2+__cProd))
		
		While SB2->(!EOF()) .and. cFilSb2+__cProd == SB2->B2_FILIAL + SB2->B2_COD
			
			// Estoque de Abertura por Tanque + Vendas do Tanque
			__cAbert  := "__cAbert" + SB2->B2_LOCAL     
			__cVenTQ  := "__cVenTQ" + SB2->B2_LOCAL     
			__cEntTQ  := "__cEntTQ" + SB2->B2_LOCAL
	
			&__cAbert := SB2->B2_QATU  - &__cEntTQ + &__cVenTQ
			
			// Estoque de Abertura Total
			__nAbert  += SB2->B2_QATU
			
			SB2->(DbSkip())
			
		Enddo
		
		__nAbert := __nAbert - __nEntrad + __nVenDia
		
	EndIf
	
	nStqAbert:= __nAbert 
EndIf

Return __nAbert


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณENTRAD	   บAutor  ณMicrosiga           บ Data ณ  04/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que valida a entrada de combustivel					 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Postos de Combustiveis e Lubrificantes               บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ENTRAD()
Local cFilSD1 := xFilial("SD1")

SD1->(DbSetOrder(6))
If SD1->(DbSeek(cFilSD1+DTOS(__dData)))
	Do While !SD1->(Eof()) .And. SD1->D1_FILIAL+DTOS(SD1->D1_DTDIGIT) == cFilSD1+DTOS(__dData)
		If SD1->D1_COD == __cProd
			
			// Verifica se a Nota Fiscal, ja nao foi armazenada
			If AT(SD1->D1_DOC,__cNota) == 0
				__cNota	+= SD1->D1_DOC
			EndIf
			
			__nEntrad   += SD1->D1_QUANT
			
			// Entrada de Combustivel por Tanque
			__cEntTQ    := "__cEntTQ" + SD1->D1_LOCAL
			&__cEntTQ   := SD1->D1_QUANT
			
		EndIf
		SD1->(DbSkip())
	EndDo
EndIf

Return __nEntrad

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณVALVOL	   บAutor  ณMicrosiga           บ Data ณ  04/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que soma o Estoque de Abertura							 บฑฑ
ฑฑบ			  ณ	 com alguma entrada de Combustivel								 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Postos de Combustiveis e Lubrificantes               บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function VALVOL()

__nVolDis  := __nAbert + __nEntrad

Return __nVolDis

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณVALAFER   บAutor  ณMicrosiga           บ Data ณ  04/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que calcula todos os valores de    					 บฑฑ
ฑฑบ			  ณ	 Afericao por Produto x Bico       							 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Postos de Combustiveis e Lubrificantes               บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function VALAFER()  
Local cFilTab := ""
Local nAfer	:= 0
 
SL2->(DbSetOrder(2))
cFilTab := xFilial("SL2")
If SL2->(DbSeek(cFilTab + __cProd + Dtos(__dData)))
	Do While !SL2->(Eof()) .AND. (cFilTab + __cProd + Dtos(__dData)) == (SL2->L2_FILIAL + SL2->L2_PRODUTO + Dtos(SL2->L2_EMISSAO))
		If  __cTesAfer == SL2->L2_TES
			__nValAcuF := __nValAcuF + SL2->L2_QUANT  // pegar o somatorio somente se o bico for igual
		Endif
		SL2->(DbSkip())
	Enddo
Endif

DbSelectArea("LEG")
LEG->(DbSetOrder( 3 )) //Filial + Data + Cod Bico Ab
cFilTab := xFilial("LEG")
LEG->(DbSeek(cFilTab+Dtos(__dData)))
While !LEG->(Eof()) .AND. (LEG->LEG_FILIAL + Dtos(LEG->LEG_DATACO)) == (cFilTab + Dtos(__dData))
	If	AllTrim(LEG->LEG_CODBIA) == AllTrim(__cBico) .AND. AllTrim(LEG->LEG_TANQUE) == AllTrim(__cTanque) .AND.;
		AllTrim(LEG->LEG_NUM) == "0"
		
		nAfer :=	Val(LEG->LEG_LITABA)/1000
		__nValAcuF := __nValAcuF + nAfer
		
	EndIf
	LEG->(DbSkip())
EndDo

__nAferic  := __nValAcuF
__nValAcuF := 0

Return __nAferic

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณVALVEN    บAutor  ณMicrosiga           บ Data ณ  04/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que procura no SL2 (Itens de Orcamento), todas as 	 บฑฑ
			   ณ Entradas de Combustivel(Quantidade), para aquele dia	    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Postos de Combustiveis e Lubrificantes               บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function VALVEN()
Local cFilSL2 := ""

SL2->(DbSetorder(2))
cFilSL2 := xFilial("SL2")
If SL2->(DbSeek(cFilSL2+ __cProd + Dtos(__dData)))
	Do While !SL2->(Eof()) .and. (cFilSL2+ __cProd + Dtos(__dData) == SL2->L2_FILIAL + SL2->L2_PRODUTO + Dtos(SL2->L2_EMISSAO))
		__nVenTot += SL2->L2_QUANT
		If  __cTesAfer <> SL2->L2_TES .and. SL2->L2_VENDIDO == "S"
			__nValAcuV += SL2->L2_QUANT
			__nPrcAcuV += SL2->L2_VLRITEM   // PEGAR O SOMATORIO DE VALORES DE VENDA NO DIA
			
			// Venda de Combustivel por Tanque
			__cVenTQ   := "__cVenTQ" + SL2->L2_LOCAL
			&__cVenTQ  += SL2->L2_QUANT
			
		Endif
		SL2->(DbSkip())
	EndDo
EndIf

__nVenDia  := __nValAcuV
__nPrcDia  := __nPrcAcuV
__nValAcuV := 0
__nPrcAcuV := 0

Return __nVenDia

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณACUMUL	   บAutor  ณMicrosiga           บ Data ณ  04/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Faz o Acumulado do Dia										 	 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Postos de Combustiveis e Lubrificantes               บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ACUMUL()

DbSelectArea("LF1")
LF1->(DbSetOrder(1))  // produt + data
If Day(__dData) == 1
	__nAcum := __nPrcDia
ElseIf LF1->(DbSeek(xFilial("LF1")+ __cProd + Dtos(__dData - 1)))
	__nAcum := LF1->LF1_ACUMUL + __nPrcDia
Else
	__nAcum := __nPrcDia
Endif

Return __nAcum

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณVALTOT	   บAutor  ณMicrosiga           บ Data ณ  04/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Faz o Total do Dia, pega todas as entrada e subtrai 		บฑฑ
			   ณ de toda a saida de Combustivel								บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Postos de Combustiveis e Lubrificantes               บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function VALTOT()

__nTotal := __nVolDis - __nVenDia

Return __nTotal

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณVALTOTTQ  บAutor  ณMicrosiga           บ Data ณ  04/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao que valida o Total de Tanques							 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Postos de Combustiveis e Lubrificantes               บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function VALTOTTQ()
Local	nI	:= 0
Local	cI	:= "" 

For nI := 1 to 20
	cI := StrZero(nI,2)
	
	// Gravar o Codigo do Tanque
	__cAbert  := "__cAbert" + cI
	__cTotTQ  := "__cTotTq" + cI
	__cEntTQ  := "__cEntTQ" + cI
	__cVenTQ  := "__cVenTQ" + cI
	
	// Estoque de Abertura por Tanque
	__cAbert  := &__cAbert
	__cEntTQ  := &__cEntTQ
	__cVenTQ  := &__cVenTQ
	
	// Estoque de Fechamento por Tanque
	&__cTotTq := (__cAbert + __cEntTQ) - __cVenTQ	
	
Next nI

Return .T.


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณValBico  บAutor  ณMicrosiga           บ Data ณ  23/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao que valida o bico e poe o tanque relacionado			 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Postos de Combustiveis e Lubrificantes               บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValBico(oCbBico,oCbTanq)
Local lRet := .T.

//Deve ter o tanque relacionado ao bico cadastrado na LEI
oCbTanq:nAt := oCbBico:nAt

Return lRet