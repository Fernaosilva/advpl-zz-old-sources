#include "plsxfun.ch"
#include "PLSMGER.CH"
#include "PROTHEUS.CH"
#include "set.ch"
#include "ap5mail.ch"
#Include "COLORS.CH"
#Include "TOPCONN.CH"
#Include "PPLMFUN.CH"

STATIC __aCritGlosas := {}
STATIC __cLastDesc   := ""
STATIC __aMatCom	 := {}
STATIC __cOpeUsr     := {}
STATIC __aGuiJur	 := {.F.,.F.} // Guia Juridica: Autorizado a prosseguir ? ## Deve mandar pra Auditoria ?
STATIC __aNBypFas	 := {}

#define __aCdCri186 {"09L",OemToAnsi(STR0072) }//"Procedimento existente no pacote. ( Participações )."
#define __aCdCri178 {"09E",OemToAnsi(STR0073) }//"Bloqueio de pagamento ou exclusao da composicao ao negar sub-item."
#define __aCdCri179 {"09F",OemToAnsi(STR0074) }//"Bloqueio de pagamento, composicao nao autorizada no Atendimento."
#define __aCdCri09Z {"09Z","Guia Juridica - Esta guia não será submetida aos critérios de validação do sistema!"}

/*/{Protheus.doc} PLSRetTit
Retorna um titulo de acordo com um alias.
@author PLS
@param cAlias, caracter, alias
@return caracter, alias
/*/
Function PLSRetTit(cAlias)

Local cRet    := ""
Local cFilSX2 := NIL
LOCAL _cFilX2 := SX2->(DbFilter())
DbSelectArea(cAlias)
DbSelectArea("SX2")
SX2->(DbClearFilter())
DbSetOrder(1)
MsSeek(cAlias)
cRet := AllTrim(X2NOME())
Set Filter To &_cFilX2

Return cRet

/*/{Protheus.doc} PLSGravErr
Grava erros em um formato padrao para uso externo
@author Tulio Cesar
@since 28.08.2001
@param cTipo, characters
@param uValor, undefined
@param aMsgErro, array
/*/
Function PLSGravErr(cTipo,uValor,aMsgErro)

If cTipo == "T" // Texto Simples
	aadd(aMsgErro,{"T",uValor})
ElseIf cTipo == "H" // Help padrao (funcao help)
	aadd(aMsgErro,{"H",uValor})
Endif

Return(aMsgErro)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSINTVLD  ³ Autor ³ Tulio Cesar          ³ Data ³ 28.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna se a Operadora   e valida para o operador...          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSINTVLD(cCodInt,cCodOpe)
LOCAL lRet      := .T.
DEFAULT cCodInt := &(ReadVar())
DEFAULT cCodOpe := RETCODUSR()

If ! cCodInt $ PLSINTAUT()
   HELP("",1,"PLSINTVLD")
   lRet := .F.
Endif

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSVLDINT  ³ Autor ³ Tulio Cesar          ³ Data ³ 28.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o conteudo da uma Operadora  ...                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVldInt(cCodInt,lPlsServer)
LOCAL lRet     		:= .T.
LOCAL lForcou 		:= .F.
DEFAULT lPlsServer 	:= PLSSERVER()
DEFAULT cCodInt    	:= PLSINTPAD()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estou sempre retornando .T. talvez nao seja necessario fazer a consistencia	 ³
//³ no usuario protheus x operadora....											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(__cOpeUsr)
   __cOpeUsr := PLSINTAUT()
EndIf

lRet := ( cCodInt $ __cOpeUsr )
//alguns campos nao faz sentido fazer com que o usuario cadastre o operador do sistema com base na operadora
//por exemplo.: Campo Operadora na rotina Debito/Credito -> nesta rotina o campo operadora serve para identificara operadora para o qual sera feito o debito/credito
If ReadVar() $ "M->BSQ_CODINT" .Or. GetNewPar("MV_PLSUNI","0") == "1"
	lRet 	:= .T.
	lForcou := .T.
Endif

If !lForcou
	If ! lRet
	   If ! lPlsServer
	      HELP("",1,"PLSINTVLD")
	   EndIf
	EndIf

	If lRet
	   	__cOpePad := cCodInt
	Else
		lRet := Empty(__cOpeUsr)
	EndIf
Else
	__cOpePad := PlsIntPad()
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSNAODISP ³ Autor ³ Tulio Cesar          ³ Data ³ 28.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna uma mensagem informando rotina nao disponivel...      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSNAODISP(cFuncao)
	MsgInfo(OemtoAnsi(STR0003)+Chr(13)+Chr(13)+OemtoAnsi(STR0004)+cFuncao) //"Funcao ainda nao disponibilizada pelo departamento de sistemas"###"Codigo da Funcao "
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSISAUTO  ³ Autor ³ Tulio Cesar          ³ Data ³ 28.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna se esta em modo automatico ou nao...                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSISAUTO()
Return(If(__cInterNet=="AUTOMATICO",.T.,.F.))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSOBRIGAT ³ Autor ³ Tulio Cesar          ³ Data ³ 28.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Mesma coisa do Obrigatorio mais o parametro lHelp             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION PLSObrigat(aGets,aTela,tObg,lPlsServer,aMsgErro)
Local i,n,bCampo,x,y, cText := "", cByte
#ifdef ENGLISH
	Local aPos := {"First","Second","Third","Fourth","FIfth","Sixth","Seventh","Eigth","Nineth","Last"}
	Local cFold := "Folder"
#else
	#ifdef SPANISH
		Local aPos := {"Primera","Segunda","Tercera","Quarta","Quinta","Sexta","Septima","Octava","Novena","Ultima"}
		Local cFold := "Carpeta"
	#else
		Local aPos := {"Primeira","Segunda","Terceira","Quarta","Quinta","Sexta","Setima","Oitava","Nona","Ultima"}
		Local cFold := "Pasta"
	#endif
#endif
DEFAULT lPlsServer := PLSSERVER()
bCampo := {|nCPO| Field(nCPO) }
tObg:=""
FOR i:=1 TO LEN(aGETS)
	If SubStr(aGETS[i],22,1) == "T" .AND. Empty(M->&(SubStr(aGETS[i],9,10)))
		AchaATELA(@x,@y,i,aTela)
		If x*y > 0
			tObg:=tObg+aTELA[x][y]
			If Empty(ctext)
				cByte := Subs(aGets[i],24,1)
				If cByte == " "
					cText := Subs(aTela[x,y],1,18)
				ElseIf cByte$"123456789"
					cText := Subs(aTela[x,y],1,18)+" -> "+aPos[Val(cByte)]+" "+cFold
				Else
					cText := Subs(aTela[x,y],1,18)+" -> "+aPos[10]+" "+cFold
				EndIf
			EndIf
		Else
			tObg := "VV"
		EndIf
	EndIf

NEXT i

cText := cText + Space(50-Len(cText))

If LEN(tObg) > 0
	If ! lPlsServer
   	Help(1," ","OBRIGAT",,cText,3,0)
  Endif
  PLSGravErr("H","OBRIGAT",@aMsgErro)
	Return(IF(!lPlsServer,.F.,{.F.,aMsgErro}))
EndIf
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSINTAUT  ³ Autor ³ Tulio Cesar          ³ Data ³ 28.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Lista as Operadoras   autorizadas para um operador...         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSINTAUT(cCodOpe)
LOCAL cRet      := ""
DEFAULT cCodOpe := PLSRtCdUsr()

BX4->(DbSetOrder(1))
If BX4->(MsSeek(xFilial("BX4")+cCodOpe))
   While ! BX4->(Eof()) .And. BX4->(BX4_FILIAL+BX4_CODOPE) == xFilial("BX4")+cCodOpe
         cRet += BX4->BX4_CODINT+","
   BX4->(DbSkip())
   Enddo
Endif

Return(cRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSINTPAD  ³ Autor ³ Tulio Cesar          ³ Data ³ 28.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a Operadora   padrao para um operador...              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSINTPAD()

If Type("__cOpePad") <> "C"
   Public __cOpePad := PLSINICIA()
Endif


If Empty(GetNewPar("MV_PLGEPAD",""))
	If Empty(__cOpePad)
	   Aviso( OemtoAnsi(STR0005), ; //"Parametrizacao Operadora"
	     OemtoAnsi(STR0006)+AllTrim(PLRETOPE())+OemtoAnsi(STR0007),; //"O Usuario '"###"' esta sem parametrizacao para uma ou mais Operadoras. Isso deve ser feito antes de utilizar esta e outras opcoes do sistema"
	     { OemtoAnsi(STR0008) }, 2 ) 	                                                                     //"Ok"
	Endif
Else
	__cOpePad := GetNewPar("MV_PLGEPAD","")
Endif
Return(__cOpePad)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSRTMASPR ³ Autor ³ Tulio Cesar          ³ Data ³ 29.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna procedimento com sua mascara padrao...                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRTMASPR(cCodPad,cCodPSA)
LOCAL   cMascara   := "@R "

BA8->(DbSetOrder(3))
If BA8->(MsSeek(xFilial("BA8")+cCodPad+cCodPSA))

   BF8->(DbSetOrder(1))
   If BF8->(MsSeek(xFilial("BF8")+BA8->BA8_CODTAB))

      While ! BF8->(Eof()) .And. BF8->(BF8_FILIAL+BF8_CODINT+BF8_CODIGO) == xFilial("BF8")+BA8->BA8_CODTAB
            cMascara += Replicate("!",Val(BF8->BF8_DIGITO))+BF8->BF8_SEPARA
      BF8->(DbSkip())
      Enddo
   Endif
Endif

Return(TransForm(cCodPSA,cMascara))




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PlsSinc    ³ Autor ³ Eduardo Motta        ³ Data ³ 02.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para replicao de campos de uma tabela para outra       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cProg   - Codigo do programa para referencia na sincronizacao ³±±
±±³          ³ cAlias1 - Alias de origem dos campos                          ³±±
±±³          ³ cAlias2 - Alias de destino dos campos                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsSinc(cProg,cAlias1,cAlias2,lEmpty)
Local aArea := GetArea()
Local lOK1  := .F.
Local lOK2  := .F.
Default lEmpty		:=.F.

cProg := PadR(cProg,10)
BBL->(DbSetOrder(2))

If BBL->(MsSeek(xFilial()+cProg+cAlias1+cAlias2))

	While !BBL->(Eof()) .and. cProg == BBL->BBL_PROGRA .and. BBL->BBL_ALIAS1 == cAlias1 .and. BBL->BBL_ALIAS2 == cAlias2

		lOK1 := .T.
		lOK2 := .T.

		DbSelectArea(BBL->BBL_ALIAS2)
		lOK1 := FieldPos(BBL->BBL_CAMPO2) > 0

   		If ! lOK1
    	   Conout("SIGAPLS - "+STR0031+STR0032+" ["+BBL->BBL_ALIAS2+"] "+STR0033+" ["+AllTrim(BBL->BBL_CAMPO2)+"] . "+STR0034+" PLSM160.") //"Tabela de Sincronismo invalida. "###"Tabela"###"campo"###"Efetuar a manutenção no cadastro através do programa"
    	Endif

		DbSelectArea(BBL->BBL_ALIAS1)
		lOK2 := FieldPos(BBL->BBL_CAMPO1) > 0

		If lOK2
        	lOK2 := Type("M->"+AllTrim(BBL->BBL_CAMPO1)) <> "U"
  		Endif

        If ! lOK2
           Conout("SIGAPLS - "+STR0031+STR0033+" [M->"+AllTrim(BBL->BBL_CAMPO1)+"] . "+STR0034+" PLSM160.")         //"Tabela de Sincronismo invalida. "###"campo"###"Efetuar a manutenção no cadastro através do programa"
        Endif

   		If lOK1 .And. lOK2
   			If AllTrim(BBL->BBL_CAMPO2) == "A2_COD_MUN"
   				SA2->A2_COD_MUN := SubStr(&("M->"+AllTrim(BBL->BBL_CAMPO1)),3)
   				cCodMun := SubStr(BID->BID_CODMUN,3)
   				cCodEst	:= BID->BID_EST
				SA2->A2_MUN := BID->BID_DESCRI
   			ElseIf lEmpty  // Verifica se Estiver Vazio o Campo antes para não Limpar na integração
   					If !Empty(&("M->"+AllTrim(BBL->BBL_CAMPO1)))
   						&(BBL->BBL_ALIAS2+"->"+AllTrim(BBL->BBL_CAMPO2)) := &("M->"+AllTrim(BBL->BBL_CAMPO1))
   					Endif
   			Else
   				&(BBL->BBL_ALIAS2+"->"+AllTrim(BBL->BBL_CAMPO2)) := &("M->"+AllTrim(BBL->BBL_CAMPO1))
   			Endif
   		Endif

		BBL->(DbSkip())
	EndDo
Else
	If GetNewPar("MV_PLSMSGS","1") == "1"
   	   MsgAlert(OemtoAnsi(STR0009)+cAlias1+" x "+cAlias2+OemtoAnsi(STR0010))	 //"Arquivo de sincronismo entre "###" nao esta integro. Verifique!"
   	Endif
endif

RestArea(aArea)
Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PlsDigi    ³ Autor ³ Eduardo Motta        ³ Data ³ 02.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de calculo do digito verificador                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodigo - Codigo que sera gerado o digito verificador         ³±±
±±³          ³ nModulo - Modulo para calculo do digito (11=DEFAULT)          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsDigi(cCodigo,nModulo)
DEFAULT nModulo := 11
cRet := SubStr(Str(Mod(Val(cCodigo),nModulo),2),2,1)
Return cRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PlsZero    ³ Autor ³ Eduardo Motta        ³ Data ³ 04.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Preenche com zeros a esquerda o campo ou variavel             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cVar - nome do campo (DEVE SER PASSADO ENTRE ASPAS)           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsZero(cVar,nTam)
Local nI
Local lPode := .T.
Local cPar := SuperGetMv("MV_PLSUNI")//verifica o parametro, caso 1-unimed, passar pelo if
DEFAULT cVar := ReadVar()
DEFAULT nTam := Iif(!Empty(cVar),Len(&cVar),0)

// protege para que a digitação do campo numero do impresso não possa ultrapassar
// o tamanho de 11 posições previsto nas normas do PTU

If cVar $ "M->BE1_NUMIMP|M->BE4_NUMIMP|M->BD5_NUMIMP" .AND. cPar == "1"
	nTam :=11
EndIF

//fim verificaçao

If Empty(&cVar)
    Return .T.
Endif

For nI := 1 to nTam
   If !(SubStr(&cVar,nI,1) $ " 0123456789")
      lPode := .F.
      Exit
   EndIf
Next
If lPode
    &cVar := StrZero(Val(Substr(&cVar,1,nTam)),nTam)
EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PlsIguala  ³ Autor ³ Eduardo Motta        ³ Data ³ 06.11.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Iguala variavel PRIVATE de acordo com valor fornecido         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cVar - nome da variavel                                       ³±±
±±³          ³ uVal - valor a igualar                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsIguala(cVar,uVal)
&cVar := uVal
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSXUSRBLO ³ Autor ³ Tulio Cesar          ³ Data ³ 05.03.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna usuario bloqueado ou nao...                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSXUsrBlo(cAno,cMes,dDatBlo,cMotBlo)
LOCAL lRet := .T.

If ! Empty(cMotBlo)
   If cAno+cMes >= Subs(dtos(dDatBlo),1,6)
      lRet := .F.
   Endif
Endif

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSRETGLO  ³ Autor ³ Tulio Cesar          ³ Data ³ 28.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna descricao da glosa...                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRETGLO(cCodOpe,cCodGlo)
LOCAL cRet

BCT->(DbSetOrder(1))
If BCT->(MsSeek(xFilial("BCT")+cCodOpe+cCodGlo))
   cRet := BCT->BCT_DESCRI
Else
   cRet := Space(Len(BCT->BCT_DESCRI))
Endif

Return(cRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSCHKCRI  ³ Autor ³ Microsiga			 ³ Data ³ 27.07.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Checa se a critica tem excecao no nivel correspondente		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSCHKCRI(aDadPar)
LOCAL lRet		:= .T.
LOCAL nTamanho	:= 0
LOCAL aArea    	:= GetArea()
LOCAL cCodOpe	:= PlsIntPad()
LOCAL cTabela	:= Iif( Len(aDadPar) >= 1,aDadPar[1],"" )
LOCAL cChave 	:= Iif( Len(aDadPar) >= 2,aDadPar[2],"" )
LOCAL cCodCri	:= Iif( Len(aDadPar) >= 3,aDadPar[3],"" )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se a critica foi informada											³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If PLSALIASEX("BCF") .And. !Empty(cCodCri) .And. !Empty(cChave)
	nTamanho := TamSX3("BCF_CHAVE")[1]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta o tamanho da chave											³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChave := cChave + Space( nTamanho - Len(cChave) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida conforme o nivel												³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BCF->( DbSetOrder(1) )
	lRet := !BCF->( MsSeek( xFilial("BCF")+cCodOpe+cTabela+cChave+cCodCri ) )
EndIf

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSPOSGLO  ³ Autor ³ Tulio Cesar          ³ Data ³ 28.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Posiciona em uma determinada glosa...                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSPOSGLO(cCodOpe,cCodGlo,cDescri,cLocalExec,cAtivo,cTpLocExec,cAudito,lAnaAmbos)
LOCAL nPos			:= 0
LOCAL cPropri		:= ""
LOCAL cLocAna		:= ""
LOCAL cProt			:= ""
LOCAL cPos			:= ""
LOCAL cWeb			:= ""
LOCAL lFieldExist   := BCT->( FieldPos("BCT_PROT") ) > 0 .And. BCT->( FieldPos("BCT_POS") ) > 0 .And. BCT->( FieldPos("BCT_WEB") ) > 0
LOCAL lFieldEnv		:= BCT->(FieldPos('BCT_ENVCOX')) > 0
LOCAL lRet			:= .T.
Local cEnvCox		:= ""
Local cFilBCT       := xFilial("BCT")
LOCAL lBypGlo		:= GetNewPar("MV_PLBYGLO", .F.) 

DEFAULT cDescri    	:= ""
DEFAULT cLocalExec 	:= "1"
DEFAULT cAtivo     	:= "1"
DEFAULT cTpLocExec  := "" //"1" Remote Protheus  "2" WEB  "3" POS "4" ---- "5" XML
DEFAULT cAudito		:= ""
DEFAULT lAnaAmbos   := .F.


If Funname()=="RPC" // esse item se faz necessario devido as varias chamadas do PLSPOSGLO com o parametro cTpLocExec em branco e vindo da web, e assim não respeitando o campo BCT_WEB
	If Empty(cTpLocExec)
		cTpLocExec:= "2"
	Endif	
Endif

nPos := Ascan(__aCritGlosas,{ |x| x[1] == cFilBCT+cCodOpe+cCodGlo })

If nPos == 0
	BCT->( DbSetOrder(1) )
	If !BCT->( MsSeek(xFilial("BCT")+cCodOpe+cCodGlo) )
		BCT->( RecLock("BCT",.T.) )
		BCT->BCT_FILIAL  := xFilial("BCT")
		BCT->BCT_CODOPE  := cCodOpe
		BCT->BCT_PROPRI  := Subs(cCodGlo,1,1)
		BCT->BCT_CODGLO  := Subs(cCodGlo,2,2)
		BCT->BCT_DESCRI  := cDescri
		BCT->BCT_TIPO    := "1"
		BCT->BCT_USO     := "3"
		BCT->BCT_ATIVO   := cAtivo
		BCT->BCT_RESOBR  := "0"
		BCT->BCT_NIVEL   := "2"
		BCT->BCT_PERFOR  := "0"
		If cCodGlo $ "063"
			BCT->BCT_LOCANA  := "2"
		Else
			BCT->BCT_LOCANA  := "3"
		EndIf
		If BCT->( FieldPos("BCT_AUDITO") ) > 0
			BCT->BCT_AUDITO  := cAudito
		EndIf
		If lFieldExist
			BCT->BCT_PROT := "1"
			BCT->BCT_POS  := "1"
			BCT->BCT_WEB  := "1"
		EndIf
		BCT->( MsUnLock() )
	EndIf

	AaDd(__aCritGlosas,{BCT->(BCT_FILIAL+BCT_CODOPE+BCT_PROPRI+BCT_CODGLO),;
						BCT->BCT_PROPRI,;
						BCT->BCT_ATIVO,;
						Iif(lAnaAmbos,"3",BCT->BCT_LOCANA),;
						Iif(lFieldExist,BCT->BCT_PROT,""),;
						Iif(lFieldExist,BCT->BCT_POS,""),;
						Iif(lFieldExist,BCT->BCT_WEB,""),;
						BCT->BCT_DESCRI,;
						Iif(lFieldEnv,BCT->BCT_ENVCOX,'')})
	nPos := Len(__aCritGlosas)


Else

	If BCT->( MsSeek(xFilial("BCT")+cCodOpe+cCodGlo) )
		__aCritGlosas[nPos,2]:= BCT->BCT_PROPRI
		__aCritGlosas[nPos,3]:= BCT->BCT_ATIVO
		__aCritGlosas[nPos,4]:= Iif(lAnaAmbos,"3",BCT->BCT_LOCANA)
		__aCritGlosas[nPos,5]:= Iif(lFieldExist,BCT->BCT_PROT,"")
		__aCritGlosas[nPos,6]:= Iif(lFieldExist,BCT->BCT_POS,"")
		__aCritGlosas[nPos,7]:= Iif(lFieldExist,BCT->BCT_WEB,"")
		__aCritGlosas[nPos,8]:= BCT->BCT_DESCRI
		__aCritGlosas[nPos,9]:= Iif(lFieldEnv,BCT->BCT_ENVCOX,'')
	Endif

EndIf

cPropri     := __aCritGlosas[nPos,2]
cAtivo      := __aCritGlosas[nPos,3]
cLocAna     := __aCritGlosas[nPos,4]
cProt       := __aCritGlosas[nPos,5]
cPos        := __aCritGlosas[nPos,6]
cWeb        := __aCritGlosas[nPos,7]
__cLastDesc := __aCritGlosas[nPos,8]
cEnvCox	    := __aCritGlosas[nPos,9]


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ De sistema sempre critica...										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPropri $ "5,X"
	If cAtivo == "1"
		lRet := .T.
	Else
		lRet := .F.
	EndIf
ElseIf ( cPropri $ "0,7,9" ) .And. ( ( cLocAna $ " ,3" ) .Or. ( cLocAna == cLocalExec ) ) .And. ( cAtivo == "1" )

	If Empty(cTpLocExec) .Or. !lFieldExist
		lRet := .T.
	ElseIf lFieldExist .And. !Empty(cTpLocExec)
		If cTpLocExec $ "1,4"
			If cProt $ " ,1" //Protheus
				lRet := .T.
			Else
				lRet := .F.
			EndIf
		ElseIf cTpLocExec == "2"
			If cWeb $ " ,1" //Web
				lRet := .T.
			Else
				lRet := .F.
			Endif
		ElseIf cTpLocExec == "3"
			If cPos $ " ,1" //Pos
				lRet := .T.
			Else
				lRet := .F.
			EndIf
		Else
			lRet := .T.
		EndIf
	Else
		lRet := .T.
	EndIf
Else
	lRet := .F.
EndIf

//se a critica esta inativa, estou na validacao do xml e o campo para envio de
//guia para conferencia esta habilitado o sistema habilita a critica
If !lRet .and. cLocalExec == '5' .and.  lFieldEnv  .and. cEnvCox == '1'
	lRet := .T.
Endif

/*Se veio da geração da Guia de Recurso de glosa não haverá nenhum
tipo de crítica.
Essa nova guia serve apenas para pagamento e o seu valor é acordado entre
a operadora e o prestador, por isso nada pode ser criticado.*/

If IsInCallStack("PLSA498GUI")
	lRet := .F.
EndIf

//Tratamento para verificar eventos pre-autorizados na guia de liberacao/internacao
If lRet .And. lBypGlo
	PlsBypFas(cCodGlo,@lRet)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSBCTDESC ³ Autor ³ Tulio Cesar          ³ Data ³ 28.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a descricao de uma glosas                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBCTDESC()

//no futuro vamos implementar aqui um IFDEF espanhol e ingles

Return(__cLastDesc)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsCodSup ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 05.06.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera Codigo da Natureza Superior                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PlsCodSup(cCodigo,cGruGen)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cCod                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo da Natureza                                 ³±±
±±³          ³ ExpC2 = Grupo Gerencial                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsCodSup(cCodigo,cGruGen)

Local aArea, aAmbBF0
Local cCod  := "" , nCont, nPos := 1

cCodigo		:= Alltrim(cCodigo)
aArea    	:= GetArea()
aAmbBF0  	:= BF0->(GetArea())

dbSelectArea("BF0") ; dbSetOrder(1)

For nCont := Len(cCodigo) to 1 Step - 1
	cCod  := padr(Left(cCodigo,Len(cCodigo)-nPos),20)
	nPos ++
	If MsSeek(xFilial()+cGruGen+cCod,.f.)
		cCod := BF0->BF0_CODIGO
		Exit
	Endif
Next

M->BF0_CODSUP := cCod
BF0->(RestArea(aAmbBf0))
RestArea(aArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³PlsCodSup ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 05.06.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Codigo Superior na inclusao da natureza de Saude    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PlsCodSup(cCod)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo da Natureza Superior                        ³±±
±±³          ³ ExpC2 = Grupo Gerencial                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsVldSup(cCodigo, cGruGen)

Local aSaveArea	:= GetArea()
Local lRet		:= .T.

dbSelectArea("BF0")
dbSetOrder(1)

If ! Empty(cCodigo)
	If !MsSeek(xFilial()+cGruGen+cCodigo)	//A natureza deve existir nas Naturezas de Saude
		Help("  ", 1, "NOCADBF0SU")
		lRet := .F.
	EndIf
	If lRet
		If BF0->BF0_CLASSE != "1"			//A Natureza superior deve ser sintetica.
			Help(" ",1,"NOBF0SINTE")
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aSaveArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PLSPROAM ³ Autor ³ Tulio Cesar           ³ Data ³ 17.09.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acumula 1 mes em um mes e ano passado                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico.                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSPROAM(cAno,cMes)

If cMes == "12"
   cAno := StrZero(Val(cAno)+1,4)
   cMes := "01"
Else
   cMes := StrZero(Val(cMes)+1,2)
Endif

Return({cAno,cMes})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSSXBSRAºAutor  ³Pedro Eloy          º Data ³  18/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pesquisa SXB customizada para exibir o cadastro            º±±
±±º          ³ tabela SRA, onde a pesquisa customizada.                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7  - Generica                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSSXBSRA()
Local oDlg, oBtOk, oBtCancel, oOrder, oChave, oSelect
Local nOpc  := 0
Local cOrder := OemtoAnsi(STR0011) //"Matrícula"
Local cChave := PadR( &( ReadVar() ), TamSX3("RA_NOME")[1] )
Local aOrders := {}
Local aCpoBrw := {}
Local cFilter := ""
Local cTitle := OemtoAnsi(STR0012) //"Seleção de Funcionário"
Local aIndexSRA := {}
Local bFiltraBrw
Local nPosSRA
Local nTamFil := FWSIZEFILIAL()
Aadd(aOrders,OemtoAnsi(STR0011)) //"Matrícula"
Aadd(aOrders,OemtoAnsi(STR0013)) //"Centro Custo"
Aadd(aOrders,OemtoAnsi(STR0014)) //"Nome"

aAdd( aCpoBrw, { GetSx3Cache("RA_FILIAL","X3_CAMPO"),, GetSx3Cache("RA_FILIAL","X3_TITULO") , GetSx3Cache("RA_FILIAL","X3_PICTURE")} )
aAdd( aCpoBrw, { GetSx3Cache("RA_MAT","X3_CAMPO"),, GetSx3Cache("RA_MAT","X3_TITULO") , GetSx3Cache("RA_MAT","X3_PICTURE")} )
aAdd( aCpoBrw, { GetSx3Cache("RA_NOME","X3_CAMPO"),, GetSx3Cache("RA_NOME","X3_TITULO") , GetSx3Cache("RA_NOME","X3_PICTURE")} )
aAdd( aCpoBrw, { GetSx3Cache("RA_CC","X3_CAMPO"),, GetSx3Cache("RA_CC","X3_TITULO") , GetSx3Cache("RA_CC","X3_PICTURE")} )

Define msDialog oDlg title cTitle from 000,000 to 300,500 pixel

bFiltraBrw	:= { || FilBrowse( "SRA" , @aIndexSRA , "RA_SITFOLH <> 'D'" ) }
Eval( bFiltraBrw )

oSelect := MsSelect():New("SRA",,,aCpoBrw,,,{ 003, 003, 117, 220 },"PLFilFil('"+Space(nTamfil)+"')","PLFilFil('"+Replicate('Z',nTamFil)+"')",oDlg)
oSelect:bAval := {|| nOpc := 1, oDlg:End() }
oSelect:oBrowse:Refresh()

@ 125,004 say OemtoAnsi(STR0015) size 40,08 of oDlg pixel //"Ordenar por:" //"Ordenar por:"
@ 125,042 combobox oOrder var cOrder items aOrders size 125,08 of oDlg pixel valid PLFindSRA(aIndexSra,oOrder:nAt,,bFiltraBrw,oSelect)
@ 137,004 say OemtoAnsi(STR0016) size 40,08 of oDlg pixel //"Localizar:" //"Localizar:"
@ 137,042 get oChave var cChave size 125,08 of oDlg pixel valid PLFindSRA(aIndexSra,oOrder:nAt,cChave,bFiltraBrw,oSelect)
define sbutton oBtOk     from 003,220 type 1 enable action ( nOpc := 1, oDlg:End() ) of oDlg pixel
define sbutton oBtCancel from 017,220 type 2 enable action ( nOpc := 0, oDlg:End() ) of oDlg pixel

Activate MsDialog oDlg Centered

nPosSRA := SRA->(RecNo())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndFilBrw("SRA",aIndexSra)

SRA->(dbGoTo(nPosSRA))

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLFindSRA ºAutor  ³Pedro Eloy Jr.      º Data ³  20/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para tratar a busca na escolha da MsSelect.         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLFindSRA(aIndexSra,nAt,cChave,bFiltraBrw,oSelect)
Local lFind :=.f.
Local nCont
Local aEmpresas	  := AdmAbreSM0()
Local nTamFil     := FWSIZEFILIAL()
EndFilBrw("SRA",aIndexSra)
SRA->( dbSetOrder( nAt ) )

If cChave <> NIL
	cChave := Alltrim(cChave)
	nCont := Ascan(aEmpresas,{|x| Substr(x[1],1,2) == FWGrpCompany() } )

	If nCont > 0
		For nCont:= nCont to Len(aEmpresas)
			If FWGrpCompany() <> Alltrim(aEmpresas[nCont,1])
				Exit
			EndIF

			lFind:= SRA->( MsSeek( Substr(aEmpresas[nCont,2],1,nTamFil)+cChave , .F. ) )
			If lFind
			   Exit
			Endif
		Next
	Else
			lFind:= SRA->( MsSeek(cChave, .F. ))
	Endif



	If !lFind
	 	Alert(OemtoAnsi(STR0017)) //"Funcionario nao encontrado"
	Endif
Endif

Eval( bFiltraBrw)
oSelect:oBrowse:Refresh()
Return .t.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao necessaria de retorno, para buscar as filiais.³
//³pois onde ela eh chamada nao aceita informar direto  ³
//³o conteudo. Tem que chamar uma funcao.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function PLFilFil(cRet)
Return(cRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSendMailºAutor  ³Pedro Eloy Junior   º Data ³  20/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para tratar o envio do e-mail                       º±±
±±º          ³ após a geracao via oPrinter.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP  - Generico                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSendMail(oPrinta,lDireto)

Private aUsuario    := "", oDlgMail, nOp:=0
Private aFiles 		   := {}, lDiret:=lDireto, oPrint:=oPrinta
Private cFrom       := ""
Private cServer     := AllTrim(GetNewPar("MV_RELSERV"," "))//servidor de email
Private cAccount    := AllTrim(GetNewPar("MV_RELACNT"," ")) // conta
Private cPassword   := AllTrim(GetNewPar("MV_RELPSW" ," ")) // senha
Private nTimeOut    := GetMv("MV_RELTIME",,120) //Tempo de Espera antes de abortar a Conexão
Private lAutentica  := GetMv("MV_RELAUTH",,.F.) //Determina se o Servidor de Email necessita de Autenticação
Private cUserAut    := Alltrim(GetMv("MV_RELAUSR",,cAccount)) //Usuário para Autenticação no Servidor de Email
Private cPassAut    := Alltrim(GetMv("MV_RELAPSW",,cPassword)) //Senha para Autenticação no Servidor de Email
Private cTo         := space(200)
Private cCC         := space(200)
Private cSubject    := space(250)
Private cDocument   := oPrint:cDocument, cDiretorio:="", x:=1

If !lDiret
  PswOrder(1)
  PswSeek(__CUSERID,.T.)
  aUsuario := PswRet(1)
  cFrom := cUserName
  cCC := cCC + SPACE(200)
  DEFINE MSDIALOG oDlgMail OF oMainWnd FROM 0,0 TO 200,544 PIXEL TITLE OemtoAnsi(STR0018)   //"Envio de Email"
  		@ 5,4  To 079,268   OF oDlgMail PIXEL
  		@ 18,8  Say OemtoAnsi(STR0019)   Size 12,8             OF oDlgMail PIXEL //"De: "
  		@ 33,8  Say OemtoAnsi(STR0020)  Size 16,8             OF oDlgMail PIXEL //"Para:"
  		@ 48,8  Say OemtoAnsi(STR0021)    Size 16,8             OF oDlgMail PIXEL //"CC:"
  		@ 63,8  Say OemtoAnsi(STR0022) Size 21,8           OF oDlgMail PIXEL //"Assunto:"

  		@ 18,33  MSGet cFrom    Size 233,10  When .F. OF oDlgMail PIXEL
  		@ 33,33  MSGet cTo      Size 233,10  F3 "_EM" OF oDlgMail PIXEL
  		@ 48,33  MSGet cCC      Size 233,10  F3 "_EM" OF oDlgMail PIXEL
  		@ 63,33  MSGet cSubject Size 233,10           OF oDlgMail PIXEL
    DEFINE SBUTTON FROM 85,100 TYPE 1 ACTION (If(!Empty(cTo),If(oDlgMail:End(),nOp:=1,),Help("",1,"AVG0001054"))) ENABLE OF oDlgMail PIXEL
    DEFINE SBUTTON FROM 85,140 TYPE 2 ACTION (oDlgMail:End()) ENABLE OF oDlgMail PIXEL

  ACTIVATE MSDIALOG oDlgMail CENTERED
Else
  nOp:=1
EndIf

If nOp = 1
   MsAguarde({||PLGeraMail()},OemtoAnsi(STR0023),OemtoAnsi(STR0024))      //"Aguarde......."###" Enviando Email"
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLGeraMailºAutor  ³Pedro Eloy          º Data ³  20/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLGeraMail()
Local cSequencia	:= "", X
Local cAnexos     	:= ""
Local lOk       	:= .T.
Private cBody:=""

cDiretorio	:= GetSrvProfString("Startpath","")

cSequencia := substr(time(),1,2)+substr(time(),4,2)+substr(time(),7,2)

SetMV("MV_SEQAVP",cSequencia)

If ! oPrint:SaveAllAsJPEG( cDiretorio+Alltrim(cSequencia),1120,840,140) // Passar o diretório abaixo do root path + as 3 primeiras letras do nome do arquivo a ser gerado
	Help("",1,"AVG0001055")
   	Return .F.
EndIf

If !lDiret
   MsProcTxt(OemtoAnsi(STR0025)) //"Processando"
   cBody  := OemtoAnsi(STR0026) + cDocument //"Arquivo "

   aFiles := Directory( cDiretorio+Alltrim(cSequencia)+"*.jpg" )

   For X:= 1 to Len(aFiles)
     	cAnexos += cDiretorio+aFiles[X,1] + "; "
   Next X

   cTo := PLLeGrpMail(cTo)
   cCC := PLLeGrpMail(cCC)

   CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword TIMEOUT nTimeOut Result lOk
   If lOk
      If lAutentica
         If !MailAuth(cUserAut,cPassAut)
            MSGINFO(OemtoAnsi(STR0027),OemtoAnsi(STR0028)) //"Falha na Autenticação do Usuário"###"Atenção"
            DISCONNECT SMTP SERVER RESULT lOk
            IF !lOk
               GET MAIL ERROR cErrorMsg
               MSGINFO(OemtoAnsi(STR0029)+cErrorMsg,OemtoAnsi(STR0028)) //"Erro na Desconexão: "###"Atenção"
            ENDIF
            Return .F.
         EndIf
      EndIf
      If !Empty(cCC)
         SEND MAIL FROM cFrom TO cTo CC cCC SUBJECT cSubject BODY cBody ATTACHMENT cAnexos Result lOk
      Else
         SEND MAIL FROM cFrom TO cTo SUBJECT cSubject BODY cBody ATTACHMENT cAnexos Result lOk
      EndIf
      If !lOk
         GET MAIL ERROR cErrorMsg
         Help("",1,"AVG0001056",,"Error: "+cErrorMsg,2,0)
      EndIf
   Else
      GET MAIL ERROR cErrorMsg
      Help("",1,"AVG0001057",,"Error: "+cErrorMsg,2,0)
   EndIf
   DISCONNECT SMTP SERVER RESULT lOk
   IF !lOk
      GET MAIL ERROR cErrorMsg
      MSGINFO(OemtoAnsi(STR0029)+cErrorMsg,OemtoAnsi(STR0028)) //"Erro na Desconexão: "###"Atenção"
   ENDIF

   For X:= 1 to Len(aFiles)
       FErase(cDiretorio+aFiles[X,1])
   Next X

EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLLeGrpMailºAutor  ³Pedro Eloy          º Data ³  20/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Leitura do grupo de e-mail.                                 º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLLeGrpMail(cEmail)
Local  cPart,nAt,cSend:=""
IF Empty(cEmail)
   Return cEmail
EndIf
cEmail := Alltrim(cEmail)
IF RIGHT(cEmail,1) # ";"
    cEmail += ";"
ENDIF
DO While (nAt := AT(";",cEmail)) > 0
   cPart := Subs(cEmail,1,nAT-1)
   If !Empty(cPart)
      If !Empty(cSend)
         cSend += ";"
      EndIf
      If !("@"$cPart)
         cSend += Lower(Alltrim(RetProfDef(cUserName,"AP5WAB","GROUP",cPart)))
      Else
         cSend += Lower(cPart)
      EndIf
   Endif
   cEmail := Subs(cEmail,nAT+1)
EndDO
RETURN cSend
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLRELRDA  ºAutor  ³Angelo Sperandio    º Data ³  04/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna array com prestadores cadastrados para utilizar     º±±
±±º          ³ determinado equipamento (pos/cpu)                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLRELRDA(cCodUsr)
LOCAL cRegAte 	:= ""
LOCAL cSql 	  	:= ""
LOCAL aRet    	:= {}
LOCAL aMatEsp 	:= {}
Local aArea   	:= GetArea()
Local dBloqueio	:=	FsDateConv(dDataBase,"YYYYMMDD")
Local nPos		:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indices																   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BAX->( DbSetOrder(1) ) //BAX_FILIAL + BAX_CODIGO + BAX_CODINT + BAX_CODLOC + BAX_CODESP + BAX_CODSUB
BAQ->( DbSetOrder(1) ) //BAQ_FILIAL + BAQ_CODINT + BAQ_CODESP
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nome das Tabelas													   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBSO := BSO->(RetSQLName("BSO"))
cBAU := BAU->(RetSQLName("BAU"))
cBB8 := BB8->(RetSQLName("BB8"))
cBC1 := BC1->(RetSQLName("BC1"))
cBAX := BAX->(RetSQLName("BAX"))

cSql := " SELECT BSO_CODINT,BSO_CODLOC,BSO_CODIGO,BSO_CODLOC, "
cSql += "		 BAU_TIPPRE,BAU_SIGLCR,BAU_CONREG,BAU_ESTCR,BAU_TIPPE,BAU_CODBB0, "
cSql += "		 BAU_CODIGO,BAU_NOME,BAU_TIPPRE,BAU_CPFCGC, "
cSql += IiF(BAU->(FieldPos("BAU_TISVER"))>0,"BAU_TISVER","''")    +" AS BAU_TISVER, "
cSql += IiF(BB8->(FieldPos("BB8_CNES"))>0,"BB8_CNES","''")    +" AS BB8_CNES, "
cSql += IiF(BB8->(FieldPos("BB8_TIPLOG"))>0,"BB8_TIPLOG","''")+" AS BB8_TIPLOG, "
cSql += IiF(BB8->(FieldPos("BB8_NR_END"))>0,"BB8_NR_END","''")+" AS BB8_NR_END, "
cSql += IiF(BB8->(FieldPos("BB8_COMEND"))>0,"BB8_COMEND","''")+" AS BB8_COMEND, "
cSql += IiF(BB8->(FieldPos("BB8_CARSOL"))>0,"BB8_CARSOL","''")+" AS BB8_CARSOL, "
cSql += "		 BB8_END,BB8_CODMUN,BB8_BAIRRO,BB8_EST,BB8_CODMUN,BB8_CEP,BB8_TEL "
cSql += "  FROM "+cBSO+","+cBAU+","+cBB8
cSql += " WHERE BSO_FILIAL = '"+xFilial("BSO")+"' "
cSql += "  	AND BSO_CODUSR = '"+cCodUsr+"' "
cSql += "	AND "+cBSO+".D_E_L_E_T_ = ' ' "

cSql += "	AND BAU_FILIAL = BSO_FILIAL "
cSql += "	AND BAU_CODIGO = BSO_CODIGO "
cSql += "	AND (BAU_CODBLO = '' Or '" + dBloqueio + "' < BAU_DATBLO )"

cSql += "	AND "+cBAU+".D_E_L_E_T_ = ' ' "

cSql += "	AND BB8_FILIAL = BSO_FILIAL "
cSql += "	AND BB8_CODIGO = BSO_CODIGO "
cSql += "	AND BB8_CODINT = BSO_CODINT "
cSql += "	AND BB8_CODLOC = BSO_CODLOC "
cSql += "	AND (BB8_DATBLO = '' Or '" + dBloqueio + "' < BB8_DATBLO )"
cSql += "	AND "+cBB8+".D_E_L_E_T_ = ' ' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Execute
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRBBE",.F.,.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta matriz de retorno												   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !TRBBE->( Eof() )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a matriz de especialidade										   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BAX->( MsSeek( xFilial("BAX")+TRBBE->(BSO_CODIGO+BSO_CODINT+BSO_CODLOC) ) )
		aMatEsp := {}
		While !BAX->( Eof() ) .And. BAX->(BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC) == xFilial("BAX")+TRBBE->(BSO_CODIGO+BSO_CODINT+BSO_CODLOC)
			If GetNewPar("MV_PLSPRFS",.T.) 
				If BAQ->( MsSeek( xFilial("BAQ")+BAX->(BAX_CODINT+BAX_CODESP) ) ) .And. (Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO)
					If !Empty(BAQ->BAQ_CBOS)
						AaDd( aMatEsp,{BAQ->BAQ_CODESP,;
										BAQ->BAQ_DESCRI,;
										BAQ->BAQ_CBOS,;
										BAQ->BAQ_DESCBO } )
					EndIf
				EndIf
			Else
				If BAQ->( MsSeek( xFilial("BAQ")+BAX->BAX_CODINT) ) .And. (Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO)
					While !BAQ->( Eof() )
						If !Empty(BAQ->BAQ_CBOS)
							nPos := AScan( aMatEsp, {|x|AllTrim(x[4]) == AllTrim(BAQ->BAQ_DESCBO)})
							If nPos == 0
								AaDd( aMatEsp,{BAQ->BAQ_CODESP,;
												BAQ->BAQ_DESCRI,;
												BAQ->BAQ_CBOS,;
												BAQ->BAQ_DESCBO } )
							EndIf
						EndIf
						BAQ->( DbSkip() )
					EndDo
				EndIf
			EndIf
			BAX->( DbSkip() )
		EndDo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pega as especialidades do corpo clinico								   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If GetNewPar("MV_PLESPCL","1") == "1
			cSql := " SELECT DISTINCT BAX_CODESP "
			cSql += "  FROM "+cBC1+","+cBAX
			cSql += " WHERE BC1_FILIAL = '"+xFilial("BC1")+"' "
			cSql += "   AND BC1_CODIGO = '"+TRBBE->BSO_CODIGO+"' "
			cSql += "   AND BC1_CODLOC = '"+TRBBE->BSO_CODLOC+"' "
			cSql += "	AND "+cBC1+".D_E_L_E_T_ = ' ' "
			cSql += "   AND BAX_FILIAL = BC1_FILIAL "
			cSql += "   AND BAX_CODIGO = BC1_CODRDA "
			cSql += "   AND BAX_CODINT = BC1_CODINT "
			cSql += "   AND BAX_DATBLO = '"+Space( TamSx3("BAX_DATBLO")[1] )+"' "
			cSql += "	AND "+cBAX+".D_E_L_E_T_ = ' ' "
			PLSQuery(cSql,"TRBECC")

			While !TRBECC->( Eof() )
				If BAQ->( MsSeek( xFilial("BAQ")+TRBBE->BSO_CODINT+TRBECC->BAX_CODESP ) )
					If !Empty(BAQ->BAQ_CBOS) .And. Ascan(aMatEsp,{|x| x[1] == BAQ->BAQ_CODESP } ) == 0
						AaDd( aMatEsp,{	BAQ->BAQ_CODESP,;
									BAQ->BAQ_DESCRI,;
									BAQ->BAQ_CBOS,;
									BAQ->BAQ_DESCBO } )
					EndIf
				EndIf
				TRBECC->( DbSkip() )
			EndDo
			TRBECC->( DbCloseArea() )
		EndIf
	EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Tipo de Regime														  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cRegAte := Iif(PLSRgAtWeb(dDataBase,StrTran(SubStr(Time(),1,5),":",""),TRBBE->BAU_TIPPRE) == '1','NORMAL','EMERGENCIA')
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Matriz																  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   AaDd( aRet,{	TRBBE->BAU_CODIGO,;														//1
   				TRBBE->BAU_NOME,;														//2
   				cRegAte,;																//3
   				TRBBE->BAU_TIPPRE,;														//4
   				TRBBE->BAU_CPFCGC,;														//5
   				TRBBE->BB8_CNES,;														//6
   				TRBBE->BB8_TIPLOG,;														//7
   				AllTrim(TRBBE->BB8_END),;												//8
   				TRBBE->BB8_NR_END,;														//9
   				AllTrim(TRBBE->BB8_COMEND),;											//10
   				Posicione("BID",1,xFilial("BID")+TRBBE->BB8_CODMUN,"BID_DESCRI"),;		//11 MUNICIPIO
   				TRBBE->BB8_BAIRRO,;														//12
   				TRBBE->BB8_EST,;														//13
   				TRBBE->BB8_CODMUN,;														//14 IBGE
   				TRBBE->BB8_CEP,;														//15
   				Posicione("BA0",1,xFilial("BA0")+TRBBE->BSO_CODINT,"BA0_SUSEP"),;		//16
   				TRBBE->BB8_TEL,;														//17
   				TRBBE->BAU_SIGLCR,;														//18
   				TRBBE->BAU_CONREG,;														//19
   				TRBBE->BAU_ESTCR,;														//20
   				TRBBE->BAU_TIPPE,;														//21
   				TRBBE->BAU_CODBB0,;														//22
   				TRBBE->BSO_CODINT,;														//23
   				TRBBE->BSO_CODLOC,;														//24
			  	Posicione("BB8",1,xFilial("BB8")+TRBBE->(BSO_CODIGO+BSO_CODINT+BSO_CODLOC),"BB8_DESLOC"),;//25
   				aMatEsp,;                                                            	//26
   				AllTrim(TRBBE->BB8_COMEND),; 										 	//27
   				AllTrim(TRBBE->BB8_CARSOL),; 											//28
   				AllTrim(IiF(BAU->(FieldPos("BAU_TISVER"))>0,TRBBE->BAU_TISVER,'') )} ) 	//29
	TRBBE->( DbSkip() )
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fechamento da area de trabalho										   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBBE->( DbCloseArea() )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna area corrente												   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLRELCOS  ºAutor  ³Totvs				  º Data ³  04/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna array com contrato subcontrato para usuario web     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLRELCOS(cCodUsr)
LOCAL cSql 	  	:= ""
LOCAL aRetOpe   := {}
LOCAL aRetEmp   := {}
LOCAL aRetCon   := {}
LOCAL aRetSub   := {}
LOCAL aRetBen   := {}
LOCAL aArea   	:= GetArea()
LOCAL dBloqueio	:=	FsDateConv(dDataBase,"YYYYMMDD")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indices																   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
B40->( DbSetOrder(1) ) //B40_FILIAL + B40_CODUSR + B40_CODEMP + B40_NUMCON + B40_VERCON + B40_SUBCON + B40_VERSUB + B40_CODINT
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nome das Tabelas													   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cB40 := B40->(RetSQLName("B40"))
cBA0 := BA0->(RetSQLName("BA0"))
cBG9 := BG9->(RetSQLName("BG9"))
cBT5 := BT5->(RetSQLName("BT5"))
cBQC := BQC->(RetSQLName("BQC"))

cSql := " SELECT B40_CODUSR,B40_CODINT,B40_CODEMP,B40_NUMCON,B40_VERCON,B40_SUBCON,B40_VERSUB, "
cSql += "		 BA0_NOMINT, "
cSql += "		 BG9_DESCRI, "
cSql += "		 BT5_CODIGO,BT5_NUMCON,BT5_VERSAO,BT5_NOME,BT5_DATCON,BT5_TIPCON, "
cSql += "		 BQC_SUBCON,BQC_VERSUB,BQC_DESCRI,BQC_VALID "
cSql += "  FROM "+cB40+","+cBA0+","+cBG9+","+cBT5+","+cBQC
cSql += " WHERE B40_FILIAL = '"+xFilial("B40")+"' "
cSql += "  	AND B40_CODUSR = '"+cCodUsr+"' "
cSql += "	AND "+cB40+".D_E_L_E_T_ = ' ' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Operadora
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql += "	AND BA0_FILIAL = B40_FILIAL "
cSql += "	AND BA0_CODIDE||BA0_CODINT = B40_CODINT "
cSql += "	AND "+cBA0+".D_E_L_E_T_ = ' ' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Empresa
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql += "	AND BG9_FILIAL = B40_FILIAL "
cSql += "	AND BG9_CODINT = B40_CODINT "
cSql += "	AND BG9_CODIGO = B40_CODEMP "
cSql += "	AND "+cBG9+".D_E_L_E_T_ = ' ' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Contrato
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql += "	AND BT5_FILIAL = B40_FILIAL "
cSql += "	AND BT5_CODINT = B40_CODINT "
cSql += "	AND BT5_CODIGO = B40_CODEMP "
cSql += "	AND BT5_NUMCON = B40_NUMCON "
cSql += "	AND BT5_VERSAO = B40_VERCON "
cSql += "	AND "+cBT5+".D_E_L_E_T_ = ' ' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ SubContrato
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql += "	AND BQC_CODIGO = BT5_CODINT||BT5_CODIGO "
cSql += "	AND BQC_NUMCON = BT5_NUMCON "
cSql += "	AND BQC_VERCON = BT5_VERSAO "
cSql += "	AND (BQC_CODBLO = '' Or '" + dBloqueio + "' < BQC_DATBLO )"
cSql += "	AND "+cBQC+".D_E_L_E_T_ = ' ' "
cSql += "   AND (B40_SUBCON = '"+Space( TamSx3("B40_SUBCON")[1] )+"' OR ( B40_SUBCON <> '"+Space( TamSx3("B40_SUBCON")[1] )+"' AND B40_SUBCON = BQC_SUBCON AND B40_VERSUB = BQC_VERSUB )) "

cSql += "	ORDER BY B40_CODINT,B40_CODEMP,B40_NUMCON,B40_VERCON,B40_SUBCON,B40_VERSUB "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Execute
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRBBE",.F.,.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta matriz de retorno												   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !TRBBE->( Eof() )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Verifica se o registro da query existe na B40
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	B40->( MsSeek( xFilial("B40") + TRBBE->(B40_CODUSR + B40_CODINT + BT5_CODIGO + BT5_NUMCON + BT5_VERSAO + B40_SUBCON + B40_VERSUB) ) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Somente registros validos operadora, empresa, contrato, subcontrato ou todos
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If B40->( Found() )
	   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   	//³ Matriz Operadora
	   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   	If Len(aRetOpe)==0 .Or. Ascan( aRetOpe, {|x| x[2] == TRBBE->B40_CODINT } ) == 0

			aRetEmp := {}
			aRetCon := {}
			aRetSub := {}
	   		AaDd(aRetOpe,{	{},;
	   						TRBBE->B40_CODINT,;
	   					 	TRBBE->BA0_NOMINT } )
	   	EndIf
	   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   	//³ Matriz Empresa
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If Len(aRetEmp)==0 .Or. Ascan( aRetEmp, {|x| x[2] == TRBBE->(B40_CODINT+B40_CODEMP) } ) == 0

			aRetCon := {}
			aRetSub := {}
	   		AaDd(aRetEmp,{	{},;
	   						TRBBE->(B40_CODINT+B40_CODEMP),;
	   					 	TRBBE->BG9_DESCRI })
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Matriz Contrato
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If Len(aRetCon)==0 .Or. Ascan( aRetCon, {|x| x[2] == TRBBE->(B40_CODINT+B40_CODEMP+BT5_NUMCON+BT5_VERSAO) } ) == 0

			aRetSub := {}
	   		AaDd(aRetCon,{	{},;
	   					 	TRBBE->(B40_CODINT+B40_CODEMP+BT5_NUMCON+BT5_VERSAO),;		//Para montagem do combo no portal
	   					 	TRBBE->B40_CODINT+"."+TRBBE->B40_CODEMP+" ( "+TRBBE->BT5_NUMCON+"-"+TRBBE->BT5_VERSAO+" )",; 					//Para montagem do combo no portal
	   					 	TRBBE->BT5_TIPCON,;
	   					 	TRBBE->BT5_NUMCON,;
		   				 	TRBBE->BT5_VERSAO,;
		   				 	AllTrim(TRBBE->BT5_NOME),;
		   				 	CtoD(TRBBE->BT5_DATCON) })

		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Matriz SubContrato
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If Len(aRetSub)==0 .Or. Ascan( aRetSub, {|x| x[2] == TRBBE->(B40_CODINT+B40_CODEMP+BT5_NUMCON+BT5_VERSAO+BQC_SUBCON+BQC_VERSUB) } ) == 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Familia implementacao futura
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			AaDd(aRetSub,{	{},;
							TRBBE->(B40_CODINT+B40_CODEMP+BT5_NUMCON+BT5_VERSAO+BQC_SUBCON+BQC_VERSUB),;			//Para montagem do combo no portal
							TRBBE->B40_CODINT+"."+TRBBE->B40_CODEMP+"."+TRBBE->BT5_NUMCON+"-"+TRBBE->BT5_VERSAO+" ( "+TRBBE->BQC_SUBCON+"-"+TRBBE->BQC_VERSUB+" ) ",; //Para montagem do combo no portal
							TRBBE->BQC_SUBCON,;
							TRBBE->BQC_VERSUB,;
							AllTrim(TRBBE->BQC_DESCRI),;
							CtoD(TRBBE->BQC_VALID) })
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Amarra subcontrato, contrato e empresa a operadora
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   		aRetCon[Len(aRetCon),1] := aClone(aRetSub)
   		aRetEmp[Len(aRetEmp),1] := aClone(aRetCon)
   		aRetOpe[Len(aRetOpe),1] := aClone(aRetEmp)

	EndIf
TRBBE->( DbSkip() )
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fechamento da area de trabalho										   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBBE->( DbCloseArea() )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna area corrente												   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRetOpe)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLRELBEN  ºAutor  ³Totvs				  º Data ³  04/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna array com beneficiario para usuario web     		   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLRELBEN(cCodUsr)
LOCAL cSql 	  	:= ""
LOCAL cCodPla 	:= ""
LOCAL cVerPla 	:= ""
LOCAL cDesPla 	:= ""
LOCAL aRetOpe   := {}
LOCAL aRetEmp   := {}
LOCAL aRetCon   := {}
LOCAL aRetSub   := {}
LOCAL aRetBen   := {}
LOCAL aArea   	:= GetArea()
LOCAL dBloqueio	:= FsDateConv(dDataBase,"YYYYMMDD")
LOCAL lJuridico := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Nome das Tabelas
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cB49 := B49->(RetSQLName("B49"))
cBA1 := BA1->(RetSQLName("BA1"))
cBA3 := BA1->(RetSQLName("BA3"))
cBA0 := BA0->(RetSQLName("BA0"))
cBG9 := BG9->(RetSQLName("BG9"))
cBT5 := BT5->(RetSQLName("BT5"))
cBQC := BQC->(RetSQLName("BQC"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se e pessoa fisica ou juridica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
BA1->( DbSetOrder(2) ) //BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
B49->( DbSetOrder(1) ) //B49_FILIAL + B49_CODUSR + B49_BENEFI

If B49->( MsSeek( xFilial("B49") + cCodUsr) )
	lJuridico := BA1->( MsSeek( xFilial("BA1") + B49->B49_BENEFI ) ) .And. !Empty(BA1->BA1_CONEMP)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT B49_CODUSR,B49_BENEFI, "
cSql += "		 BA1_CODINT,BA1_CODEMP,BA1_MATRIC,BA1_TIPREG,BA1_DIGITO,BA1_CONEMP,BA1_VERCON,BA1_SUBCON,BA1_VERSUB, "
cSql += "		 BA1_NOMUSR,BA1_DATNAS,BA1_SEXO,BA1_TIPUSU,BA1_ESTCIV,BA1_GRAUPA,BA1_DATINC, "
cSql += "		 BA1_CODPLA,BA1_VERSAO,BA1_DATCAR, "
cSql += "		 BA3_CODPLA,BA3_VERSAO, "
cSql += "		 BA0_NOMINT, "
cSql += "		 BG9_DESCRI, "

If lJuridico
	cSql += "		 BT5_NOME,BT5_DATCON,BT5_TIPCON, "
	cSql += "		 BQC_DESCRI,BQC_VALID "
Else
	cSql += "		 '' AS BT5_NOME,'' AS BT5_DATCON,'' AS BT5_TIPCON, "
	cSql += "		 '' AS BQC_DESCRI,'' AS BQC_VALID "
EndIf

cSql += "  FROM "+cB49+","+cBA1+","+cBA3+","+cBA0+","+cBG9

If lJuridico
	cSql += ","+cBT5+","+cBQC
EndIf

cSql += " WHERE B49_FILIAL = '"+xFilial("B49")+"' "
cSql += "  	AND	B49_CODUSR = '"+cCodUsr+"' "
cSql += "	AND "+cB49+".D_E_L_E_T_ = ' ' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Beneficiario
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql += "	AND BA1_FILIAL = B49_FILIAL "
cSql += "	AND BA1_CODINT||BA1_CODEMP||BA1_MATRIC||BA1_TIPREG||BA1_DIGITO = B49_BENEFI "
cSql += "	AND (BA1_MOTBLO = '' Or '" + dBloqueio + "' < BA1_DATBLO )"
cSql += "	AND "+cBA1+".D_E_L_E_T_ = ' ' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Familia
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql += "	AND BA3_FILIAL = BA1_FILIAL "
cSql += "	AND BA3_CODINT = BA1_CODINT "
cSql += "	AND BA3_CODEMP = BA1_CODEMP "
cSql += "	AND BA3_MATRIC = BA1_MATRIC "
cSql += "	AND (BA3_MOTBLO = '' Or '" + dBloqueio + "' < BA3_DATBLO )"
cSql += "	AND "+cBA3+".D_E_L_E_T_ = ' ' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Operadora
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql += "	AND BA0_FILIAL = BA1_FILIAL "
cSql += "	AND BA0_CODIDE||BA0_CODINT = BA1_CODINT "
cSql += "	AND "+cBA0+".D_E_L_E_T_ = ' ' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Empresa
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql += "	AND BG9_FILIAL = BA1_FILIAL "
cSql += "	AND BG9_CODINT = BA1_CODINT "
cSql += "	AND BG9_CODIGO = BA1_CODEMP "
cSql += "	AND "+cBG9+".D_E_L_E_T_ = ' ' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se e fisica ou juridica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If lJuridico
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Contrato
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	cSql += "	AND BT5_FILIAL = BA1_FILIAL "
	cSql += "	AND BT5_CODINT = BA1_CODINT "
	cSql += "	AND BT5_CODIGO = BA1_CODEMP "
	cSql += "	AND BT5_NUMCON = BA1_CONEMP "
	cSql += "	AND BT5_VERSAO = BA1_VERCON "
	cSql += "	AND "+cBT5+".D_E_L_E_T_ = ' ' "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ SubContrato
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	cSql += "	AND BQC_CODIGO = BA1_CODINT||BA1_CODEMP "
	cSql += "	AND BQC_NUMCON = BA1_CONEMP "
	cSql += "	AND BQC_VERCON = BA1_VERCON "
	cSql += "	AND BQC_SUBCON = BA1_SUBCON "
	cSql += "	AND BQC_VERSUB = BA1_VERSUB "
	cSql += "	AND (BQC_CODBLO = '' Or '" + dBloqueio + "' < BQC_DATBLO )"
	cSql += "	AND "+cBQC+".D_E_L_E_T_ = ' ' "
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Order
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql += " ORDER BY B49_BENEFI "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Execute
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRBBE",.F.,.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta matriz de retorno												   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !TRBBE->( Eof() )
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   	//³ Matriz Operadora
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   	If Len(aRetOpe)==0 .Or. Ascan( aRetOpe, {|x| x[2] == TRBBE->BA1_CODINT } ) == 0

		aRetEmp := {}
		aRetCon := {}
		aRetSub := {}
   		AaDd(aRetOpe,{	{},;
   						TRBBE->BA1_CODINT,;
   					 	TRBBE->BA0_NOMINT } )
   	EndIf
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   	//³ Matriz Empresa
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If Len(aRetEmp)==0 .Or. Ascan( aRetEmp, {|x| x[2] == TRBBE->(BA1_CODINT+BA1_CODEMP) } ) == 0

		aRetCon := {}
		aRetSub := {}
   		AaDd(aRetEmp,{	{},;
   						TRBBE->(BA1_CODINT+BA1_CODEMP),;
   					 	TRBBE->BG9_DESCRI })
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Matriz Contrato
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If Len(aRetCon)==0 .Or. Ascan( aRetCon, {|x| x[2] == TRBBE->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON) } ) == 0

		aRetSub := {}
   		AaDd(aRetCon,{	{},;
   					 	TRBBE->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON),;		//Para montagem do combo no portal
   					 	TRBBE->BA1_CODINT+"."+TRBBE->BA1_CODEMP+" ( "+TRBBE->BA1_CONEMP+"-"+TRBBE->BA1_VERCON+" )",; 					//Para montagem do combo no portal
   					 	TRBBE->BT5_TIPCON,;
   					 	TRBBE->BA1_CONEMP,;
	   				 	TRBBE->BA1_VERCON,;
	   				 	AllTrim(TRBBE->BT5_NOME),;
	   				 	CtoD(TRBBE->BT5_DATCON) })

	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Matriz SubContrato
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If Len(aRetSub)==0 .Or. Ascan( aRetSub, {|x| x[2] == TRBBE->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB) } ) == 0

		AaDd(aRetSub,{	{},;
						TRBBE->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB),;			//Para montagem do combo no portal
						TRBBE->BA1_CODINT+"."+TRBBE->BA1_CODEMP+"."+TRBBE->BA1_CONEMP+"-"+TRBBE->BA1_VERCON+" ( "+TRBBE->BA1_SUBCON+"-"+TRBBE->BA1_VERSUB+" ) ",; //Para montagem do combo no portal
						TRBBE->BA1_SUBCON,;
						TRBBE->BA1_VERSUB,;
						AllTrim(TRBBE->BQC_DESCRI),;
						CtoD(TRBBE->BQC_VALID) })
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Matriz Familia
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If Len(aRetBen)==0 .Or. Ascan( aRetBen, {|x| x[2] == TRBBE->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) } ) == 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Se pega da familia ou do usuario
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		cCodPla := Iif(Empty(TRBBE->BA3_CODPLA),TRBBE->BA1_CODPLA,TRBBE->BA3_CODPLA)
		cVerPla := Iif(Empty(TRBBE->BA3_VERSAO),TRBBE->BA1_VERSAO,TRBBE->BA3_VERSAO)
		cDesPla := AllTrim( Posicione("BI3",1,xFilial("BI3")+TRBBE->(BA1_CODINT) + cCodPla + cVerPla,"BI3_DESCRI") )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Matriz de Familia
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		AaDd(aRetBen,{	TRBBE->B49_BENEFI,;							//01
		   				AllTrim(TRBBE->BA1_NOMUSR),;				//02
		   				TRBBE->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC),;//03
		   				CtoD(TRBBE->BA1_DATNAS),;					//04
		   				cValToChar(Calc_Idade(dDataBase,BA1->BA1_DATNAS)),;//05
		   				TRBBE->BA1_SEXO,;							//06
		   				TRBBE->BA1_TIPUSU,;							//07
		   				AllTrim(Posicione("BIH",1,xFilial("BIH")+TRBBE->BA1_TIPUSU,"BIH_DESCRI")),;//08
		   				TRBBE->BA1_ESTCIV,;							//09
		   				TRBBE->BA1_GRAUPA,;							//10
		   				CtoD(TRBBE->BA1_DATINC),;					//11
		   				cCodPla,;									//12
		   				cDesPla,;									//13
		   				cVerPla,;									//14
		   				CtoD(TRBBE->BA1_DATCAR)} )					//15
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Amarra Familia, subcontrato, contrato e empresa a operadora
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	aRetSub[Len(aRetSub),1] := aClone(aRetBen)
	aRetCon[Len(aRetCon),1] := aClone(aRetSub)
	aRetEmp[Len(aRetEmp),1] := aClone(aRetCon)
	aRetOpe[Len(aRetOpe),1] := aClone(aRetEmp)

TRBBE->( DbSkip() )
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fechamento da area de trabalho										   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBBE->( DbCloseArea() )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna area corrente												   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRetOpe)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLPROFSAUDºAutor  ³Alexander 		  º Data ³  01/03/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna array com profissionais de saude					   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLPROFSAUD(cCodRda,cCodLoc,cBusca,nTp)
LOCAL nII		:= 0
LOCAL aRet      := {}
LOCAL cSQL      := ""
LOCAL cNameBC1  := BC1->(RetSQLName("BC1"))
LOCAL cNameBB0  := BB0->(RetSQLName("BB0"))
LOCAL cOldAlias := Alias()
LOCAL nOrdBAU   := BAU->(IndexOrd())
LOCAL nRecBAU   := BAU->(Recno())
LOCAL nOrdBB0   := BB0->(IndexOrd())
LOCAL nRecBB0   := BB0->(Recno())
LOCAL bRest     := { || BAU->(DbGoTo(nRecBAU)), BAU->(DbSetOrder(nOrdBAU)) }
LOCAL bRestBB0  := { || BB0->(DbGoTo(nRecBB0)), BB0->(DbSetOrder(nOrdBB0)) }
LOCAL cCodProf  := ""
LOCAL cTipoRda  := ""
LOCAL lFiltPRF  := GetNewPar("MV_PLSPRFS",.T.)// .T. filtra - .F.  lista todos
LOCAL nQtdProf  := GetNewPar("MV_PLSQTPF",50)
LOCAL aEspeci   := {}
LOCAL nPos		 := 0
LOCAL lEspExe  := GetNewPar("MV_PLESPEX",.F.)
DEFAULT cCodLoc := ""
DEFAULT cCodRda := ""
DEFAULT cBusca	:= ""
DEFAULT nTp		:= 1

AaDd( aRet,{"","","","","","","","","","","",aEspeci})

If BAU->BAU_CODIGO <> cCodRda
   BAU->(DbSetOrder(1))
   BAU->(DbSeek(xFilial("BAU")+cCodRda))
   cTipoRda := BAU->BAU_TIPPE
   cCodProf := BAU->BAU_CODBB0
   Eval(bRest)
Else
   cTipoRda := BAU->BAU_TIPPE
   cCodProf := BAU->BAU_CODBB0
Endif

If cTipoRda == "J"

	lFiltPRF := IIf((nTp == 2 .AND. GetNewPar("MV_PLSPRFX",.T.)), .T., IIf(nTp == 1 .AND. GetNewPar("MV_PLSPRFS",.T.), .T., .F.))
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pega os profissionais de saude que nao estao bloqueados				  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   if lFiltPRF
		   cSQL := " SELECT DISTINCT BB0_FILIAL,BB0_NOME NOME,BB0_CGC CGC,BB0_CODOPE CODOPE,BC1_CODPRF CODPRF,BC1_SIGLCR SIGLCR,BC1_NUMCR NUMCR ,BC1_ESTCR ESTCR"
		   cSQL += " FROM "+cNameBB0+","+cNameBC1
		   cSQL += " WHERE BC1_FILIAL = '"+xFilial("BC1")+"' "
		   cSQL += " AND BC1_CODIGO = '"+cCodRda+"' "
	
		   If ! Empty(cCodLoc)
		       cSQL += " AND BC1_CODLOC = '"+cCodLoc+"' "
		   EndIf
	
	       cSQL += " AND BC1_CODINT = '"+PlsIntPad()+"' "
		   cSQL += " AND BB0_FILIAL = '"+xFilial("BB0")+"' "
		   cSQL += " AND BB0_CODIGO = BC1_CODPRF "
	
		   If BC1->(FieldPos("BC1_DATBLO")) > 0
		       cSQL += " AND (BC1_DATBLO = ''  OR BC1_DATBLO > '"+dtos(dDataBase)+"' ) "
		   EndIf
	
		   cSQL += " AND "+cNameBB0+".D_E_L_E_T_ = ' ' "
		   cSQL += " AND "+cNameBC1+".D_E_L_E_T_ = ' ' "
	
		   If ExistBlock("PLFILBC1")
	           cSQl += ExecBlock("PLFILBC1",.F.,.F.)
	   	   EndIf
	
		   If !Empty(cBusca)
				cSQL += " AND BB0_NOME LIKE '" + Upper(cBusca) + "%' "
	       EndIf
	
		   cSQL += " ORDER BY BB0_NOME "
   else

       cSQL := " SELECT DISTINCT BB0_FILIAL,BB0_NOME NOME,BB0_CGC CGC,BB0_CODOPE CODOPE,BB0_CODIGO CODPRF,BB0_CODSIG SIGLCR ,BB0_NUMCR NUMCR,BB0_ESTADO ESTCR "
	   cSQL += " FROM "+RetSqlName("BB0")+"  "
	   cSQL += " WHERE BB0_FILIAL = '"+xFilial("BB0")+"' "
	   cSQL += " AND D_E_L_E_T_ = ' ' "

	   If !Empty(cBusca)
			cSQL += " AND BB0_NOME LIKE '" + Upper(cBusca) + "%' "	
       EndIf
       
	   cSQL += " ORDER BY BB0_NOME "
   endIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   //³ Verifica se tem query a ser executada
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   If !Empty(cSQL)

	   PLSQuery(cSQL,"TrbBC1Prof")

	   While ! TrbBC1Prof->(Eof())
		     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		     //³ Checa se esta bloqueado
		     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	         If A090CHEBLO(TrbBC1Prof->CODPRF,dDataBase,.F.)  .And. !Empty(TrbBC1Prof->CODPRF)

				 	nII++
			     	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			     	//³ Controla a quantidade de registro que deve ser retornado
			    	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					 If nQtdProf > 0 .And. nII > nQtdProf
					 	Exit
					 EndIf

				 	aEspeci := {}

				 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			     	//³ Verifica se pega as especialidades do RDA ou a do Corpo clinico
			    	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				 	BAX->( DbSetOrder(1) ) //BAX_FILIAL + BAX_CODIGO + BAX_CODINT + BAX_CODLOC + BAX_CODESP + BAX_CODSUB
					BAQ->( DbSetOrder(1) ) //BAQ_FILIAL + BAQ_CODINT + BAQ_CODESP

					If lFiltPRF
						If PlsAliasExi("BQ1")
							   	BQ1->(DbSetORder(1))
							   	If BQ1->(MsSeek(xFilial("BQ1")+TrbBC1Prof->CODPRF))
							   	     While !BQ1->(Eof()) .and. alltrim(xFilial("BQ1")+TrbBC1Prof->CODPRF) == alltrim(BQ1->(BQ1_FILIAL+BQ1_CODIGO))
							   	     	If BAQ->(MsSeek(xFilial("BAQ")+BQ1->BQ1_CODINT+BQ1->BQ1_CODESP))
								   	     	nPos := AScan(aEspeci, {|x|AllTrim(x[2]) == PLSDelTra(BAQ->BAQ_DESCBO)})
								   	     	If nPos == 0
								   	     		
								   	     		//lEspExe define se eu vou carregar para os executantes apenas as especialidades que ele possui mas que a rda possui também
								   	   			//então verifico se é executante (nTp = 2)
								   	   			//se a especialidade que ele tem, a rda também tem, e se a especialidade não está bloqueada na rda
								   	     		if (nTp == 1) .or. (nTp == 2 .and. !lEspExe) .or.;
								   	     		   (nTp == 2 .and. lEspExe .and. BAX->( MsSeek( xFilial("BAX")+ cCodRda + plsIntpad()+ cCodLoc + AllTrim(BAQ->BAQ_CODESP) ) ) .And. (Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO) )								   	     		
								   	     			
								   	     				aadd(aEspeci,{BAQ->BAQ_CODESP,PLSDelTra(BAQ->BAQ_DESCBO)})
								   	     		endIf
								   	     		
								   	     	EndIf
								   	     EndIf
							   	     	BQ1->(DbSkip())
							   	     Enddo
							   	Endif
						Endif
						
						nPos := 0
							
						If BAX->( MsSeek( xFilial("BAX")+ cCodRda + plsIntpad()+ cCodLoc ) )
							While !BAX->( Eof() ) .And. BAX->(BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC) == xFilial("BAX")+cCodRda + plsIntpad()+ cCodLoc
								
								nPos := AScan(aEspeci, {|x|AllTrim(x[1]) == AllTrim(BAX->BAX_CODESP)})
								//verifica se a especialidade bloqueada está no array e removo se estiver
								if !(Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO) .and. nPos > 0
									ADel( aEspeci, nPos )
									ASize( aEspeci, (len(aEspeci)-1) )
								elseif BAQ->( MsSeek( xFilial("BAQ")+BAX->(BAX_CODINT+BAX_CODESP) ) ) .And. (Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO)
									nPos := AScan(aEspeci, {|x|AllTrim(x[2]) == PLSDelTra(BAQ->BAQ_DESCBO)})
									If nPos == 0
										//se o lEspExe estiver true significa que eu só devo carregar as especialidades do executante que são comuns com a rda
										//como não achou essa especialidade no ascan, significa que não é uma especialidade do executante portanto não devo carregar
										if !(nTp == 2 .AND. lEspExe)
											AaDd( aEspeci,{BAQ->BAQ_CODESP, PLSDelTra(BAQ->BAQ_DESCBO)} )
										endIf
									EndIf
								EndIf
								
 								BAX->( DbSkip() )
							EndDo
						Endif	
															
					Else
						 If PlsAliasExi("BQ1")
						   	BQ1->(DbSetORder(1))
						   	If BQ1->(MsSeek(xFilial("BQ1")+TrbBC1Prof->CODPRF))
						   	     While !BQ1->(Eof()) .and. alltrim(xFilial("BQ1")+TrbBC1Prof->CODPRF) == alltrim(BQ1->(BQ1_FILIAL+BQ1_CODIGO))
						   	        If BAQ->(MsSeek(xFilial("BAQ")+BQ1->BQ1_CODINT+BQ1->BQ1_CODESP))
						   	        
									   	nPos := AScan(aEspeci, {|x|AllTrim(x[2]) == PLSDelTra(BAQ->BAQ_DESCBO)})
								   	   
										If nPos == 0
								   	     		
								   	    	//lEspExe define se eu vou carregar para os executantes apenas as especialidades que ele possui mas que a rda possui também
								   	   		//então verifico se é executante (nTp = 2)
								   	   		//se a especialidade que ele tem, a rda também tem, e se a especialidade não está bloqueada na rda
								   	     	if (nTp == 1) .or. (nTp == 2 .and. !lEspExe) .or.;
								   	     	   (nTp == 2 .and. lEspExe .and. BAX->( MsSeek( xFilial("BAX")+ cCodRda + plsIntpad()+ cCodLoc + AllTrim(BAQ->BAQ_CODESP) ) ) .And. (Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO) )								   	     		
								   	     			
								   	     			aadd(aEspeci,{BAQ->BAQ_CODESP,PLSDelTra(BAQ->BAQ_DESCBO)})
								   	    	endIf
								   	     		
								   	    EndIf

						   	        Endif
						   	     	BQ1->(DbSkip())
						   	     Enddo
						   	Endif
						 Endif
						 
						If BAX->( MsSeek( xFilial("BAX")+ cCodRda + plsIntpad()+ cCodLoc ) )
							
							nPos := AScan(aEspeci, {|x|AllTrim(x[1]) == AllTrim(BAX->BAX_CODESP)})

							if !(Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO) .and. nPos > 0
									ADel( aEspeci, nPos )
									ASize( aEspeci, (len(aEspeci)-1) ) 
							elseIf BAQ->( MsSeek( xFilial("BAQ")+BAX->BAX_CODINT) ) .And. (Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO)
								While !BAQ->( Eof() )
									If !Empty(BAQ->BAQ_CBOS)
										nPos := AScan( aEspeci, {|x|AllTrim(x[2]) == PLSDelTra(BAQ->BAQ_DESCBO)})
										If nPos == 0
											//se o lEspExe estiver true significa que eu só devo carregar as especialidades do executante que são comuns com a rda
											//como não achou essa especialidade no ascan, significa que não é uma especialidade do executante portanto não devo carregar
											if !(nTp == 2 .AND. lEspExe)
												AaDd(aEspeci,{BAQ->BAQ_CODESP,PLSDelTra(BAQ->BAQ_DESCBO)})
											EndIf
										EndIf
									EndIf
									BAQ->( DbSkip() )
								EndDo
							EndIf
						 EndIf
						//Endif
					Endif
					 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			     //³ Monta array de retorno
			     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	             AaDd( aRet,{ 	TrbBC1Prof->CODPRF,;
	            			  	TrbBC1Prof->NOME,;
	            			  	TrbBC1Prof->SIGLCR,;
	                        	TrbBC1Prof->NUMCR,;
	                          	TrbBC1Prof->ESTCR,;
	                          	TrbBC1Prof->CGC,;
	                          	TrbBC1Prof->CODOPE,;
	                          	BAU->BAU_CODIGO,;
							  	BAU->BAU_NREDUZ,;
							  	BAU->BAU_CPFCGC,;
							  	BAU->BAU_CNES,;
							  	aEspeci} )
	         EndIf
	   TrbBC1Prof->( DbSkip() )
	   EndDo
	   TrbBC1Prof->( DbCloseArea() )
   EndIf

   If ! Empty(cOldAlias)
      DbSelectArea(cOldAlias)
   Endif
Else
	   If cCodProf <> BB0->BB0_CODIGO
	      BB0->( DbSetOrder(1) )
	      BB0->( DbSeek(xFilial("BB0")+cCodProf) )
	      If Empty(BB0->BB0_CODIGO)
	         PlsLogFil(STR0050+cCodProf+STR0051+cCodRda,"profsaude.txt") //"Prof. de Saude não encontrado ->"###" Rda -> "
	      EndIf
	   Endif
   aEspeci := {}
   If PlsAliasExi("BQ1")
   		BQ1->(DbSetORder(1))
   		If BQ1->(MsSeek(xFilial("BQ1")+BB0->BB0_CODIGO))
   		     While !BQ1->(Eof()) .and. alltrim(xFilial("BQ1")+BB0->BB0_CODIGO) == alltrim(BQ1->(BQ1_FILIAL+BQ1_CODIGO))
   		        aadd(aEspeci,{BQ1->BQ1_CODESP,BQ1->BQ1_DESCRI})
   		     	BQ1->(DbSkip())
   		     Enddo
   		Endif
   Endif
   AaDd( aRet,{   BB0->BB0_CODIGO,;
	   			  BB0->BB0_NOME,;
	   			  BB0->BB0_CODSIG,;
	              BB0->BB0_NUMCR,;
	              BB0->BB0_ESTADO,;
	              BB0->BB0_CGC,;
	              BB0->BB0_CODOPE,;
	              BAU->BAU_CODIGO,;
				  BAU->BAU_NREDUZ,;
				  BAU->BAU_CPFCGC,;
				  BAU->BAU_CNES,;
			      aEspeci} )
   Eval(bRestBB0)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PROFALL	ºAutor  ³Daher		 		  º Data ³  30/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna array com profissionais de saude					   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PROFALL(cBusca)
LOCAL nII		:= 0
LOCAL aRet      := {}
LOCAL cSQL      := ""
LOCAL cOldAlias := Alias()
LOCAL nOrdBAU   := BAU->(IndexOrd())
LOCAL nRecBAU   := BAU->(Recno())
LOCAL nOrdBB0   := BB0->(IndexOrd())
LOCAL nRecBB0   := BB0->(Recno())
LOCAL cCodProf  := ""
LOCAL cTipoRda  := ""
LOCAL nQtdProf  := GetNewPar("MV_PLSQTPF",50)
LOCAL aEspeci   := {}
DEFAULT cBusca	:= ""


   cSQL := " SELECT DISTINCT BB0_FILIAL,BB0_NOME NOME,BB0_CGC CGC,BB0_CODOPE CODOPE,BB0_CODIGO CODPRF,BB0_CODSIG SIGLCR ,BB0_NUMCR NUMCR,BB0_ESTADO ESTCR "
   cSQL += " FROM "+RetSqlName("BB0")+"  "
   cSQL += " WHERE BB0_FILIAL = '"+xFilial("BB0")+"' "
   cSQL += " AND D_E_L_E_T_ = ' ' "

   If !Empty(cBusca)
		cSQL += " AND BB0_NOME LIKE '" + Upper(cBusca) + "%' "
   EndIf
   cSQL += " ORDER BY BB0_FILIAL, BB0_NOME "
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   //³ Verifica se tem query a ser executada
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   If !Empty(cSQL)

	   PLSQuery(cSQL,"TrbBC1Prof")

	   While ! TrbBC1Prof->(Eof())
		     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		     //³ Checa se esta bloqueado
		     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	         If A090CHEBLO(TrbBC1Prof->CODPRF,dDataBase,.F.)  .And. !Empty(TrbBC1Prof->CODPRF)

				 nII++
			     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			     //³ Controla a quantidade de registro que deve ser retornado
			     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				 If nQtdProf > 0 .And. nII > nQtdProf
				 	Exit
				 EndIf

				 aEspeci := {}
				 If PlsAliasExi("BQ1")
				   	BQ1->(DbSetORder(1))
				   	If BQ1->(MsSeek(xFilial("BQ1")+TrbBC1Prof->CODPRF))
				   	     While !BQ1->(Eof()) .and. alltrim(xFilial("BQ1")+TrbBC1Prof->CODPRF) == alltrim(BQ1->(BQ1_FILIAL+BQ1_CODIGO))
				   	        aadd(aEspeci,{BQ1->BQ1_CODESP,BQ1->BQ1_DESCRI})
				   	     	BQ1->(DbSkip())
				   	     Enddo
				   	Endif
				 Endif
				 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			     //³ Monta array de retorno
			     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	             AaDd( aRet,{ TrbBC1Prof->CODPRF,;
	            			  TrbBC1Prof->NOME,;
	            			  TrbBC1Prof->SIGLCR,;
	                          TrbBC1Prof->NUMCR,;
	                          TrbBC1Prof->ESTCR,;
	                          TrbBC1Prof->CGC,;
	                          TrbBC1Prof->CODOPE,;
	                          BAU->BAU_CODIGO,;
							  BAU->BAU_NREDUZ,;
							  BAU->BAU_CPFCGC,;
							  BAU->BAU_CNES,;
							  aEspeci} )
	         EndIf
	   TrbBC1Prof->( DbSkip() )
	   EndDo
	   TrbBC1Prof->( DbCloseArea() )
   EndIf

   If ! Empty(cOldAlias)
      DbSelectArea(cOldAlias)
   Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLVLDREQ  ºAutor  ³Angelo Sperandio    º Data ³  04/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o REQUISITANTE                                       º±±
±±º          ³ Verifica se o requisitante esta cadastrado em               º±±
±±º          ³ BB0-Profissionais de Saude                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLVLDREQ(cNumReq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                              	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL lRet := .T.
LOCAL cMsg := ""
LOCAL cNom := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica parametro recebido                                       	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  cNumReq == nil
    cMsg := STR0038 //"Requisitante nao informado"
    lRet := .F.
Else
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Ponto de entrada para validacao do requisitante                   	   ³
    //³ Regra especifica do cliente                                       	   ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If  ExistBlock("PLVLDREQ")
     	Return(ExecBlock("PLVLDREQ",.F.,.F.,cNumReq))
    Else
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Valida Equipamento x Local x RDA                                   	   ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        BB0->(dbSetOrder(5)) // CODIGO ORIGINAL (ANTERIOR)
        If  ! BB0->(MsSeek(xFilial("BB0")+cNumReq))
            cMsg := STR0039 //"Requisitante nao cadastrado"
            lRet := .F.
        Else
            cNom := BB0->BB0_NOME
            If BB0->(FieldPos("BB0_CODBLO")) > 0
			    lRet := A090CHEBLO(BB0->BB0_CODIGO,Date(),.F.)
			    If ! lRet
			    	cMsg := STR0040 //"Requisitante Bloqueado"
		    	EndIf
		  	EndIf
        EndIf
    Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return({lRet,cMsg,cNom})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLVLDUSRW ºAutor  ³Angelo Sperandio    º Data ³  04/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o usuario web                                        º±±
±±º          ³ Verifica se o usuario/senha informados estao corretos       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLVLDUSRW(cLogUsr,cSenhaPLS)
LOCAL aArea		:= getArea()
LOCAL lRet    	:= .T.
LOCAL cMsg    	:= ""
LOCAL nTam    	:= TamSx3("BSW_LOGUSR")[1]
LOCAL nIndDat 	:= GetNewPar("MV_INTDAT",30)
LOCAL nTp		:= 1
LOCAL cCodUsr 	:= ""
LOCAL cCodAce 	:= ""
LOCAL cEMail  	:= ""
LOCAL cTipCar 	:= "0"
LOCAL cBiomet	:= "0"
LOCAL cBioCad	:= "0|"+GetNewPar("MV_BIOVMD","0")
LOCAL lTret		:= .F.
LOCAL cModBio	:= GetNewPar("MV_BIOVLDR","1") //1=NitGen / 2=BioTouch / 3=DigitalPersona / 4=Griaule
LOCAL aRet	  	 := {}
LOCAL aAtalhos := {}
LOCAL cCaminho
LOCAL cCodMnu
LOCAL aAreaAnt
LOCAL lAchou := .F.
LOCAL cCodPor
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tipo de Drive conforme parametro											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case cModBio == '1'
		cModBio = "NITGEN"
	Case cModBio == '2'
		cModBio = "BIOTOUCH"
	Case cModBio == '3'
		cModBio = "DIGITALPERSONA"
	Case cModBio == '3'
		cModBio = "GRIAULE"
EndCase
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Como nao e garantido que o usuario efetue o logoff limpo as sessoes no login ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
HttpFreeSession()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criptograva a senha													   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("PLSCRIDEC")
	cSenhaPLS := PLSCRIDEC(1,AllTrim(cSenhaPLS))
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Ponto de entrada para tratamento do login diferenciado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If ExistBlock("PLLOGDIF")
	cLogUsr := ExecBlock("PLLOGDIF",.F.,.F.,cLogUsr)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribui valor														   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLogUsr := AllTrim(cLogUsr)
cLogUsr := cLogUsr + Space( nTam - Len(cLogUsr) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida usuario/senha                                               	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BSW->( DbSetOrder(1) ) //BSW_FILIAL + BSW_LOGUSR
If  BSW->(MsSeek(xFilial("BSW")+cLogUsr))
	cCodUsr := BSW->BSW_CODUSR
	// Verifica se a Senha gravada utiliza Hash MD5
    If Len(AllTrim(BSW->BSW_SENHA)) = 32
       cSenhaBSW := BSW->BSW_SENHA
    Else
    	cSenhaBSW := PLSCRIDEC(2,AllTrim(BSW->BSW_SENHA))
    Endif
    If AllTrim(cSenhaBSW) == Alltrim(cSenhaPLS)
    	lRet := .T.
    	If BX1->(FieldPos("BX1_QTACES")) > 0 .AND. BSW->(FieldPos("BSW_DTSEN")) > 0
	    	aRetSen := PLVLDSDT()
	   		If aRetSen[1]
	   			cMsg := "Senha expirada, favor procurar o administrador do sistema para cadastrar uma nova senha"
	   			lRet := .F.
	   		Else
	   			lTret	:= PLSVlTNT()
	   			IF 	lTret
					cMsg	:= "Tentativa de login ultrapassou o limite permitido, favor tentar após 5 minutos...!!!"
					lRet    := .F.
				Else
	   				lRet := .T.
	   			EndIf
	   		EndIf
	   	EndIf
    Endif
    If  !(AllTrim(cSenhaBSW) == Alltrim(cSenhaPLS))

       	If BX1->(FieldPos("BX1_CODUSR")) > 0 .AND. BX1->(FieldPos("BX1_QTACES")) > 0 .AND. BSW->(FieldPos("BSW_DTSEN")) > 0
    		lTret	:= PLSVlTNT()
    	Else
    		lTret	:= .F.
    	Endif

		IF 	lTret
			cMsg	:= "Tentativa de login ultrapassou o limite permitido, favor tentar após 5 minutos...!!!"
			lRet    := .F.
		Else
			cMsg    := STR0041 //"Senha invalida"
			lRet    := .F.
		EndIf

    ElseIf BSW->(FieldPos("BSW_CODACE")) > 0 .And. Empty(BSW->BSW_CODACE)

       	If BX1->(FieldPos("BX1_CODUSR")) > 0 .AND. BX1->(FieldPos("BX1_QTACES")) > 0 .AND. BSW->(FieldPos("BSW_DTSEN")) > 0
    		lTret	:= PLSVlTNT()
    	Else
    		lTret	:= .F.
    	Endif

		IF 	lTret
			cMsg	:= "Tentativa de login ultrapassou o limite permitido, favor tentar após 5 minutos...!!!"
			lRet    := .F.
		Else
			cMsg    := STR0050 //"Não foi definido direito para este usuário"
	       lRet    := .F.
 		EndIf
    Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Codigo do usuario													   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    cCodUsr := BSW->BSW_CODUSR
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Codigo de acesso para montar menus									   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If BSW->(FieldPos("BSW_CODACE")) > 0
	       cCodAce := BSW->BSW_CODACE
	    EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ E-mail para o caso de esquecer a senha								   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If BSW->(FieldPos("BSW_EMAIL")) > 0
	        cEMail := BSW->BSW_EMAIL
	    EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tipo de acesso Cartao ou Matricula									   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If BSW->( FieldPos("BSW_TIPCAR") ) > 0
	        cTipCar := BSW->BSW_TIPCAR
	    EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Validacao Biometrica												   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If BSW->( FieldPos("BSW_BIOMET") ) > 0
	        cBiomet := BSW->BSW_BIOMET
	    EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Permite cadastrar biometria via portal								   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If BSW->( FieldPos("BSW_BIOCAD") ) > 0
	        cBioCad :=  StrTran(cBioCad,SubStr(cBioCad,0,1),BSW->BSW_BIOCAD,1,1)
	    EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Verifica o tipo do portal
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	    If BSW->( FieldPos("BSW_TPPOR") ) > 0
	    	nTp := Val(BSW->BSW_TPPOR)
	    EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Monta retorno conforme o tipo do portal
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	    Do Case
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Verifica se tem algum prestador para o usuario
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	    	Case nTp == 1
			    aRet := PLRELRDA(cCodUsr)
			    If Empty(aRet)
				   cMsg := STR0051 //"Não encontrado prestador para este usuário"
				   lRet := .F.
			    EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Verifica se tem operadora empresa contrato subcontrato para o usuario
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	    	Case nTp == 2
			    aRet := PLRELCOS(cCodUsr)
			    If Empty(aRet)
				   cMsg := "Não encontrado contrato/sub-contrato para este usuário"
				   lRet := .F.
			    EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Verifica se tem algum beneficiario para o usuario
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	    	Case nTp == 3
			    aRet := PLRELBEN(cCodUsr)
			    If Empty(aRet)
				   cMsg := "Não encontrado beneficiário para este usuário"
				   lRet := .F.
			    EndIf
	    EndCase
    EndIf
Else
    cMsg := STR0052 //"Usuário não cadastrado"
    lRet := .F.
EndIf

If lRet .AND. PLSALIASEX("B95")

   dbSelectArea("B95")
   B95->( DbSetOrder(1) )
   B95->(DBGoTop())

	While (B95->(!Eof()))

     	If(B95->B95_CODUSR == cCodUsr)

         	cCaminho := AllTrim(B95->B95_IMG)
         	cCodMnu := B95->B95_CODMNU
          cCodPor := B95->B95_CODPOR
         	aAreaAnt:= GETAREA()

         	dbSelectArea("AI8")
         	AI8->(DBGoTop())

         	While (AI8->(!Eof()) .AND. lAchou == .F.)

            	If(AI8->AI8_CODMNU == cCodMnu .AND. AI8->AI8_PORTAL == cCodPor)
                	Aadd(aAtalhos, { B95->B95_CODMNU, B95->B95_DESCRI, cCaminho, AI8->AI8_WEBSRV, AI8_ROTINA })
                	lAchou := .T.
            	EndIf
            	AI8->(dbSkip())
         	EndDo

         	lAchou := .F.

         RESTAREA(aAreaAnt)

       EndIf
       B95->(dbSkip())
	EndDo

	B95->(dbCloseArea())

EndIf

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( {lRet,cCodUsr,cMsg,cCodAce,cEMail,aRet,nIndDat,cTipCar,cBiomet,cModBio,nTp, aAtalhos, lTRet, cBioCad} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSVlTNT  ºAutor  ³Ronaldo Dantas      º Data ³  16/10/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o numero de tentativa de acesso ao portal            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSVlTNT ()
Local nQtds		:= 0
Local lTret		:= .F.
Local nTent		:= SuperGetMv("MV_PLSTENT",,5)
Local cSQL      := ""

SIX->(DbSetOrder(1))
If !SIX->( MsSeek("BX16") )
	Return(lTret)
EndIf

cSQL := "SELECT MAX(R_E_C_N_O_) BX1_RECNO"
cSQL += " FROM " + RetSqlName("BX1")
cSQL += " WHERE BX1_FILIAL = '" + xFilial("BX1") + "' "
cSQL += " AND BX1_CODUSR = '" + BSW->BSW_CODUSR + "' "
cSQL += " AND BX1_ALIAS = 'BSW' "
cSQL += " AND D_E_L_E_T_ = ' '"
cSQL := ChangeQuery(cSQL)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"BX1MAX",.F.,.T.)

If BX1MAX->(!EOF()) .And. BX1MAX->BX1_RECNO > 0
    BX1->(dbGoTo(BX1MAX->BX1_RECNO))
    If BX1->BX1_QTACES < nTent
		nQtds := BX1->BX1_QTACES+1
	  	BX1->(RecLock("BX1",.F.))
		BX1->BX1_DATA     := Date()
		BX1->BX1_HORA     := Time()
		BX1->BX1_QTACES	  := nQtds
		BX1->(MsUnLock())
	Endif
	If  BX1->BX1_QTACES >= nTent
		lTret := .T.
		nTime := Time()
		nResulHs	:= ELAPTIME(BX1->BX1_HORA,nTime)
		IF nResulHs >= "00:05:00"
			cSeq := PLBX1NEW()
		  	BX1->(RecLock("BX1",.T.))
	   		BX1->BX1_FILIAL   := xFilial("BX1")
	   		BX1->BX1_SEQUEN   := cSeq
	   		BX1->BX1_ALIAS    := "BSW"
	   		BX1->BX1_RECNO    := StrZero(Recno(),Len(BX1->BX1_RECNO))
	   		BX1->BX1_TIPO     := "W"
	   		BX1->BX1_USUARI   := BSW->BSW_CODUSR
	   		BX1->BX1_DATA     := Date()
	   		BX1->BX1_HORA     := Time()
			BX1->BX1_ESTTRB   := GetComputerName()
			If BX1->(FieldPos("BX1_ROTINA")) > 0
				BX1->BX1_ROTINA := 'PRTLOGIN'
		   	Endif
			BX1->BX1_CODUSR		:= BSW->BSW_CODUSR
			BX1->BX1_QTACES		:= 1
			BX1->(MsUnLock())
			lTret := .F.
		EndIf
	Else
		lTret := .F.
	EndIf
Endif

BX1MAX->(DbCloseArea())

Return (lTret)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLVLDSDT  ºAutor  ³Ronaldo Dantas      º Data ³  15/10/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida a data da criacao de acesso ao portal                º±±
±±º          ³ Verifica se o usuario esta sem trocar a senha a quase 1 ano º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLVLDSDT ()
Local nMaxDias  := SuperGetMV("MV_PLMDSEN",,365)// Quantidade dias para troca senha
Local nDiasAvis := SuperGetMV("MV_PLDASEN",,30) // Quantidade de dias para Aviso Expiracao Senha
Local cData		:= DATE()
Local nDtResult	:= 1
Local lBloq     := .F.
Local lMens     := .F.
Local ndiaRes   := 0 // Dias restante

If cData > BSW->BSW_DTSEN
	nDtResult := cData - BSW->BSW_DTSEN
EndIf
// Usuario Bloqueado
If nDtResult >= nMaxDias
	lBloq := .T.
Endif
// Usuario envia Mensagem
If !lBloq .And. (nDtResult >=(nMaxDias-nDiasAvis) .And. nDtResult < nMaxDias)
	lMens := .T.
	ndiaRes := nMaxDias- nDtResult
 EndIf

Return ({lBloq,lMens,ndiaRes})
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLVLDUSRP ºAutor  ³Angelo Sperandio    º Data ³  04/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o usuario do plano de saude (BA1)                    º±±
±±º          ³ Verifica se o usuario esta cadastrado no BA1                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLVLDUSRP(cCodUsr,cViaCar,cNomeCar,cLocalExec,cAreaAbr,cTpLocExec,cTipo, cTipAtd)
LOCAL nI			:= 0
LOCAL lIntercambio	:= .F.
LOCAL lRet     		:= .T.
LOCAL cMatric   	:= ""
LOCAL cMsg    		:= ""
LOCAL cCodCon 		:= ""
LOCAL dData 	    := dDataBase
LOCAL aMatUsu		:= {}
LOCAL aRetFun 		:= {}
LOCAL aRetCri  		:= {}
LOCAL aCodUsuario	:= {}
local aRet			:= {}
LOCAL cAlias 		:= ""
DEFAULT cNomeCar    := ""
DEFAULT cLocalExec  := ""
DEFAULT cAreaAbr	:= ""
DEFAULT cTpLocExec  := ""
DEFAULT cTipo		:= "0"
DEFAULT cTipAtd 	:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ ponto de entrada para manipular dados antes da validacao da carteirinha no portal
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if existBlock("PLSRDUSR")
	aRet 		:= execBlock("PLSRDUSR",.f.,.f.,{cCodUsr,cViaCar,cNomeCar,cLocalExec,cAreaAbr,cTpLocExec,cTipo,cTipAtd})
	cCodUsr 	:= aRet[1]
	cViaCar 	:= aRet[2]
	cNomeCar 	:= aRet[3]
	cLocalExec	:= aRet[4]
	cAreaAbr 	:= aRet[5]
	cTpLocExec	:= aRet[6]
	cTipo 		:= aRet[7]
	cTipAtd 	:= aRet[8]
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Valida usuario/senha
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
BA1->( DbSetOrder(2) ) //BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
If  !BA1->( MsSeek( xFilial("BA1")+AllTrim(cCodUsr) ) )
    BA1->( DbSetOrder(5) )//BA1_FILIAL + BA1_MATANT + BA1_TIPANT
    If !BA1->( MsSeek( xFilial("BA1")+AllTrim(cCodUsr) ) )
        If  SubStr(cCodUsr,1,4) <> PLSINTPAD() .And. !Empty(cNomeCar)
            lIntercambio := .T.
        Else
            If SubStr(cCodUsr,1,4) <> PLSINTPAD() .And. AllTrim( GETNEWPAR("MV_PLSUNI","0") ) == "1"
	            cMsg := STR0057 //"Usuario de intercambio nao cadastrado"
            Else
	            cMsg := STR0043 //"Usuario nao cadastrado"
            EndIf
            lRet := .F.
        Endif
    Endif
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se achou o usuario													   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Matricula															   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMatric := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
	If Empty(cMatric)
	   cMatric := cCodUsr
    Else
       lIntercambio := PLSINTPAD()<>BA1->BA1_OPEORI
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Se nao for de intercambio pega a data de nascimento do usuario		  ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If !lIntercambio
		   dData := BA1->BA1_DATNAS
	   EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para identificar se o usuario e de intercambio		   ³
	//³ O BA1 tem que estar posicionado										   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If  ExistBlock("PLSUSUINT")
     	lIntercambio := ExecBlock("PLSUSUINT",.F.,.F.,cCodUsr)
		If !lIntercambio
			dData := BA1->BA1_DATNAS
		EndIf
    EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Checa Intercambio													   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lIntercambio
		BA3->(DbSetOrder(01)) //BA3_FILIAL + BA3_CODINT + BA3_CODEMP + BA3_MATRIC + BA3_CONEMP + BA3_VERCON + BA3_SUBCON + BA3_VERSUB
		If !BA3->( MsSeek( xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC) ) )
		   cMsg := STR0047 //"Familia nao cadastrada"
	       lRet := .F.
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PE para identificar se o usuario digitou o cogido corretamente         ³
	//³ O BA1 tem que estar posicionado										   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If  ExistBlock("PLSUSUCOD")
     	aCodUsuario := ExecBlock("PLSUSUCOD",.F.,.F.,cCodUsr)
     	If Valtype(aCodUsuario)="A"
	     	lRet:=aCodUsuario[1]
	     	cMsg:=aCodUsuario[2]
	     	cMatric:=aCodUsuario[3]
	    Endif
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se ok																   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Regras e inclui usuario de intercambio se nao existir				  ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If lIntercambio .And. len(cNomeCar) > 1 .And. Substr(cNomeCar,1,1) == "%"
	       cNomeCar := Substr(cNomeCar,2,len(cNomeCar))
	   EndIf
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Validação de atendimento pelo produto do beneficiário  				  ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	  	If  cTipAtd == "1" .OR. cTipAtd == "2"
	  		  cAlias = "BE1"

	   	ElseIf cTipAtd == "3"
	   		cAlias = "BE4"

	   ElseIf cTipAtd == "4"
	   		cAlias = "B01"

	   Else
	   		cAlias = "BE1"
	   EndIf

	   aRetFun := PLSA090USR(cMatric,dDataBase,SubStr(Time(),1,5),cAlias,.F.,.T.,Nil,cLocalExec,Nil,Nil,cViaCar,"1",.T.,cNomeCar,dData,lIntercambio,nil,nil,nil,nil,cTpLocExec)

	   If Len(aRetFun) == 5 .and. !aRetFun[5]
		   		If cTipAtd == "4"
			   		lRet := .F.
			   		cMsg := "O beneficiário não possui plano odontológico, verifique a segmentação do produto do beneficiário."
		   		ElseIf cTipAtd == "1" .OR. cTipAtd == "2" .OR. cTipAtd == "3"
		   			lRet := .F.
			   		cMsg := "O beneficiário não possui plano médico, verifique a segmentação do produto do beneficiário."
		   		EndIf
		ElseIf Len(aRetFun) == 2 //Quando não encontra o registro, ele retorna um array de 2
					lRet := .F.
					If lIntercambio
						cMsg := STR0057 //"Usuario de intercambio nao cadastrado"
					Else
						cMsg := STR0043 //"Usuario nao cadastrado"
					EndIf
	   	EndIf

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Retorno																  ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If !aRetFun[1]
	      aRetCri := aClone(aRetFun[2])
	   EndIf
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Dados do usuario													      ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   aDadUsr := PLSGETUSR()
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Verifica carencia para consulta									   ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If cTipo == '1'
           cCodCon := GETMV("MV_PLSCDCO")
		   aRetFun := PLSAUTP(	Date(),;
								StrTran(Time(),":",""),;
								Subs(cCodCon,1,2),;
								Subs(cCodCon,3,16),;
								1,;
								aDadUsr,;
								0,;
								{},;
								"1",;
								.F.,;
								"",;
								.T.,;
								"1",;
								.F.,;
								"",;
								"",;
								Subs(dtoc(Date()),1,4),;
								Subs(dtoc(Date()),5,2))
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Verifica se tem criticas													|
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If !aRetFun[1]
            	If Len(aRetCri)==0
					aRetCri := aClone(aRetFun[2])
				Else
					For nI:=1 To Len(aRetFun[2])
						AaDd(aRetCri, aRetFun[2,nI] )
					Next
				EndIf
				lRet:=.F.
            EndIf
	   EndIf
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Tratamento da abrangencia										   	    |
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   PLSABRANG(cAreaAbr,cLocalExec,cTpLocExec,"","",aDadUsr,{},@aRetCri)
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Matriz com informações do usuarios									  ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   AaDd(aMatUsu,{Iif(Len(aDadUsr)>=2,aDadUsr[2],cMatric),;			//01-Numero do cartao
					 Iif(Len(aDadUsr)>=3,aDadUsr[3],""),;			    //02-Matricula Antiga
	   				 Iif(Len(aDadUsr)>=6,aDadUsr[6],""),;				//03-Nome do usuario
	   				 lIntercambio,;										//04-se e de intercambio
	   				 Iif(Len(aDadUsr)>=45,aDadUsr[45],PlsIntPad()),;	//05-Operadora origem
	   				 Iif(Len(aDadUsr)>=73,aDadUsr[73],""),;			//06-Nome do produto do usuario
	   				 Iif(Len(aDadUsr)>=74,aDadUsr[74],StoD("")),;		//07-Data da Validade Carteir.
	   				 Iif(Len(aDadUsr)>=77,aDadUsr[77],""),;	 		//08-Nr Cartao Nacional Saude
					 Iif(Len(aDadUsr)>=53,aDadUsr[53],0),;				//09-Via do cartao
					 Iif(Len(aDadUsr)>=65,aDadUsr[65],""),;    		//10-Local de Cobranca
					 Iif(Len(aDadUsr)>=65,aDadUsr[65],""),;			//11-Abrangencia
					 Iif(Len(aDadUsr)>=45,aDadUsr[45],""),;			//12-Naturesa juridica
					 Iif(Len(aDadUsr)>=79,aDadUsr[79],""),;			//13-Telefone do Usuario
					 Iif(Len(aDadUsr)>=40,aDadUsr[40],""),;			//14-Nome Titular
					 Iif(Len(aDadUsr)>=7,aDadUsr[7],""),;				//15-Nome Empresa
					 Iif(Len(aDadUsr)>=5,aDadUsr[5],""),;				//16-Vida do Usuario
					 Iif(Len(aDadUsr)>=80,aDadUsr[80],""),;			//17-String Biometrica 1
					 Iif(Len(aDadUsr)>=81,aDadUsr[81],""),;			//18-String Biometrica 2
					 Iif(Len(aDadUsr)>=17,aDadUsr[17],""),;			//19-Tipo de Acomodacao
					 Iif(Len(aDadUsr)>=20,aDadUsr[20],""),;			//20-Padrao de Conforto
					 Iif(Len(aDadUsr)>=21,aDadUsr[21],""),;			//21-Descricao do Tipo de Acomodacao
					 Iif(Len(aDadUsr)>=88,aDadUsr[88],"")} )         //22-Data de bloqueio
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( { lRet,cMsg,aMatUsu,aRetCri } )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLIMPWEB  ºAutor  ³Angelo Sperandio    º Data ³  29/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para impressao de guias via web                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLIMPWEB(lImpGui,cGuia)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros de entrada                                             	   ³
//³ 1) lImpGui                                                        	   ³
//³    .T. = indica que deve gerar relatorio em disco                 	   ³
//³    .F. = indica que dever retornar array com dados da guia        	   ³
//³ 2) cGuia (numero da guia)                                         	   ³
//³    Se estiver informado, indica que eh para processar apenas este 	   ³
//³    numero de guia informada                                       	   ³
//³    Se nao estiver informado, devera ser aberto uma janela de perguntas ³
//³    solicitando os parametros para processamento                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros de saida                                               	   ³
//³ 1) Status                                                         	   ³
//³    .T. = processamento ok   .F. = houve algum erro                	   ³
//³ 2) Mensagem de erro                                               	   ³
//³    Caso o parametro 1 seja .F., havera mensagem de erro           	   ³
//³ 3) Array com dados da guia                                        	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                              	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aRetorno := {.F.,STR0044,{}} //"Programa de impressao nao encontrado"
Default lImpGui  := .F.
Default cGuia    := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama ponto de entrada impressao                                  	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  ExistBlock("PLIMPWEB")
	aRetorno := ExecBlock("PLIMPWEB",.F.,.F.,{lImpGui,cGuia})
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PlsUsrBkp³ Autor ³ Eduardo Motta          ³ Data ³ 03.05.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Funcao para armazenar dados dos usuarios em diversas tab.  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PlsUsrBkp(cMatricula,dData,aTabelas)                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus 5.08                                     ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsUsrBkp(cMatricula,dData,aTabelas)
Local aArea := sGetArea()
Local nI
Local cAlias
Local cWhile
Local nJ
Local nSeqReg
Local nSeqCam
Local cVal
Local cHora := time()
For nI := 1 to Len(aTabelas)
   sGetArea(aArea,aTabelas[nI,1])
Next
For nI := 1 to Len(aTabelas)
   cAlias := aTabelas[nI,1]
   cWhile := aTabelas[nI,4]
   DbSelectArea(cAlias)
   DbSetOrder(aTabelas[nI,3])
   msSeek(xFilial()+cMatricula)
   nSeqReg := 0
   While (cAlias)->(!Eof()) .and. xFilial(cAlias) == (cAlias)->&(cAlias+"_FILIAL") .and. cMatricula == (cAlias)->&cWhile
      nSeqReg++
      nSeqCam := 0
      For nJ := 1 to FCount()
         cVal := ConvDad((cAlias)->(FieldGet(nJ)))
         If  ! empty(cVal)
             nSeqCam++
             BQY->(RecLock("BQY",.T.))
             BQY->BQY_FILIAL := xFilial("BQY")
             BQY->BQY_MATRIC := cMatricula
             BQY->BQY_DATA   := dData
             BQY->BQY_HORA   := cHora
             BQY->BQY_ALIAS  := cAlias
             BQY->BQY_SEQUEN := StrZero(nSeqReg,4)+StrZero(nSeqCam,3)
             BQY->BQY_CAMPO  := (cAlias)->(FieldName(nJ))
             BQY->BQY_CONTEU := cVal
             BQY->(MsUnlock())
         Endif
      Next
      (cAlias)->(DbSkip())
   EndDo
Next
sRestArea(aArea)
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ ConvDad ³ Autor ³ Eduardo Motta          ³ Data ³ 03.05.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Funcao que converte qualquer tipo de variavel p/ caracter  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConvDad(uVal)
Local cVal := ""

If     ValType(uVal)=="C"
       cVal := uVal
ElseIf ValType(uVal)=="N"
       If  uVal == 0
           cVal := ""
       Else
           cVal := AllTrim(cValToChar(uVal))
       Endif
ElseIf ValType(uVal)=="D"
       If  empty(uVal)
           cVal := ""
       Else
           cVal := DtoS(uVal)
       Endif
EndIf
If  Len(cVal) > 250
    cVal := PadR(cVal,250)
EndIf

Return cVal

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSHISPAG³ Autor ³ Angelo Sperandio      ³ Data ³ 26.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Grava historico de processamento                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSHISGRV(cIdeRot,cCodCha,cSeq,cHistor,lHist)

DEFAULT lHist := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava registro              						         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  PLSALIASEX("B03")
    B03->(dbSetOrder(1))
    If lHist
	    If  B03->(msSeek(xFilial("B03")+cIdeRot+cCodCha+cSeq))
	        B03->(RecLock("B03",.F.))
	    Else
	        B03->(RecLock("B03",.T.))
	        B03->B03_FILIAL := xFilial("B03")
	        B03->B03_ROTINA := cIdeRot
	        B03->B03_CHAVE  := cCodCha
	        B03->B03_SEQ    := cSeq
	    Endif
	    B03->B03_HISTOR := cHistor
	    B03->(msUnLock())
    EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao               						         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSHISDEL³ Autor ³ Angelo Sperandio      ³ Data ³ 26.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Exclui historico de processamento                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSHISDEL(cIdeRot,cCodCha)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava registro              						         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  PLSALIASEX("B03")
    B03->(dbSetOrder(1))
    While B03->(msSeek(xFilial("B03")+cIdeRot+cCodCha))
       B03->(RecLock("B03",.F.))
       B03->(dbDelete())
       B03->(msUnLock())
    Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao               						         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSHISCON³ Autor ³ Angelo Sperandio      ³ Data ³ 26.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Consulta historico de processamento                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSHISCON(cIdeRot,cCodCha,cTitulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aHistorico := {}
Local aCabec     := { {"Seq","@!",20},{STR0045,"@!",200} } //"Descricao"
Local nTamanho
cCodCha  := alltrim(cCodCha)
nTamanho := len(cCodCha)
If  ! PLSALIASEX("B03")
    Return()
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta array com historico de processamento                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
B03->(dbSetOrder(1))
B03->(msSeek(xFilial("B03")+cIdeRot+cCodCha))
While ! B03->(eof()) .and. B03->B03_FILIAL+B03->B03_ROTINA+substr(B03->B03_CHAVE,1,nTamanho) == ;
                           xFilial("B03")+cIdeRot+cCodCha
   aadd(aHistorico,{B03->B03_SEQ,B03->B03_HISTOR})
   B03->(dbSkip())
Enddo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe tela com inconsistencias encontradas durante o processo...    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  Len(aHistorico) > 0
	PlsCriGen(aHistorico, aCabec, cTitulo,,,,,,,,,,,,,,,,,,,,TFont():New("Courier New",7,14,,.F.,,,,.F.,.F.))
Else
    msgAlert(STR0046 + cIdeRot + " " + alltrim(cCodCha)) //"Nao existe historico para esta chave: "
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLVLDPFS ³ Autor ³ xxxx				     ³ Data ³ 26.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Valida pessoa fisica									   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLVLDPFS(cAlias, cChave, nOrdem, dDatPro)
LOCAL lRet

If ReadVar() $ "M->BE4_SIGLA" .or. ReadVar() $ "M->BE4_REGSOL" 
	If len(M->BE4_SIGLA) == 3
		M->BE4_SIGLA := M->BE4_SIGLA + Space(4)
	EndIf
	cChave := M->BE4_ESTSOL+M->BE4_REGSOL+M->BE4_SIGLA+M->BE4_OPESOL
EndIf

&(cAlias + "->(DbSetOrder(" + Str(nOrdem) + "))")

lRet := &(cAlias + '->(DbSeek(xFilial("BB0")+"' + cChave + '"))')

If ReadVar() $ "M->BE4_SIGLA"
		M->BE4_REGSOL := PADR("",Len(BE4_REGSOL))
		M->BE4_NOMSOL := PADR("",Len(BE4_NOMSOL))
		lRet = .T.
	EndIf

	If ReadVar() $ "M->BE4_REGSOL"
		If lRet
			M->BE4_SIGLA := alltrim(BB0->BB0_CODSIG)
			M->BE4_NOMSOL := BB0->BB0_NOME
			M->BE4_CDPFSO := BB0->BB0_CODIGO
			lRet := .T.
		Else
			M->BE4_REGSOL := PADR("",Len(BE4_REGSOL))
			M->BE4_NOMSOL := PADR("",Len(BE4_NOMSOL))
			M->BE4_CDPFSO := PADR("",Len(BE4_CDPFSO))
			lRet := .F.
		EndIf
	EndIf

If !lRet .AND. cAlias == 'BB0' .AND. ReadVar() $ "M->BD5_REGEXE,M->BD7_REGPRE"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Para este caso iremos preencher o estado como gatilho e validar corretamente.		³
	//³ Nao basta inserir no (SX7) pois o gatilho preenche o campo apenas após a validação.	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BB0->( DbSetOrder(7) )

	If ReadVar() $ "M->BD5_REGEXE"
		lRet := BB0->( MsSeek(xFilial("BB0")+M->BD5_REGEXE) )
		If lRet
       		M->BD5_ESTEXE := BB0->BB0_ESTADO
       		cChave := M->BD5_ESTEXE+M->BD5_REGEXE+M->BD5_SIGEXE
    	EndIf
  	ElseIf ReadVar() $ "M->BD7_REGPRE"
	  	lRet := BB0->( MsSeek(xFilial("BB0")+M->BD7_REGPRE) )
  		If lRet
       		M->BD7_ESTPRE := BB0->BB0_ESTADO
       		cChave := M->BD7_ESTPRE+M->BD7_REGPRE+IIf(Empty(M->BD7_SIGLA),Iif(BCL->BCL_ALIAS='BD5',M->BD5_SIGLA,M->BE4_SIGLA),M->BD7_SIGLA)
  		EndIf
  	EndIf

  	BB0->( DbSetOrder(nOrdem) )
  	lRet := BB0->( MsSeek(xFilial("BB0")+cChave) )

EndIf

If ! lRet
   Help("",1,"REGNOIS")
Else
    If BB0->(FieldPos("BB0_CODBLO")) > 0
	    lRet := A090CHEBLO(BB0->BB0_CODIGO,dDatPro)
	EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLVLDPRE ³ Autor ³ Alexander Santos	     ³ Data ³ 2.05.07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Inclusao do pre-atendimento								   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLVLDPRE(aMat,cTpAca)
LOCAL nCont	    := 0
LOCAL nPeriod   := 0
LOCAL cCodCon   := ""
LOCAL cMsg 		:= ""
LOCAL lAtu 		:= .T.
LOCAL lCritPer 	:= .T.
LOCAL lJaTaPre 	:= .F.
LOCAL aRetFun  	:= {}
LOCAL aRetPer	:= {}
LOCAL aRet 		:= {}
LOCAL aDadUsr	:= {}
LOCAL cCritXAUT	:= ""
LOCAL lPLSPREAT := ExistBlock("PLSPREAT")
LOCAL lContinua := .T.
LOCAL lAbrang := ""

If cTpAca == 'I'
	lAbrang := PLSA090LOC(aMat[4],aMat[5],aMat[7],dDataBase,"PORTAL")

	If !lAbrang
		cMsg := "O produto do beneficiário não atende a esta cidade ou estado, verifique a área de abrangência do plano."

		AaDd(aRet,{"","","","","",ctod(""),""} )

		Return( {cMsg,aRet} )
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica tabela														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("BZI") == 0
   aArea := GetArea()
   DbSelectArea("BZI")
   RestArea(aArea)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao for informado a rda mostra todos conforme usuario			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpAca <> 'M'
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Na inclusao Verifica se o usuario ja esta no pre-atendimento		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BZI->( DbSetOrder(2) ) //BZI_FILIAL + BZI_CODINT + BZI_CODEMP + BZI_MATRIC + BZI_TIPREG + BZI_DIGITO + BZI_CODRDA + BZI_CODLOC + BZI_HORTER
	If cTpAca == 'I'

		cSQL := " SELECT R_E_C_N_O_ REC FROM "+RetSQLName("BZI")
		cSQL += " WHERE BZI_FILIAL = '"+xFilial("BZI")+"' "
		cSQL += "   AND BZI_CODINT = '"+substr(aMat[1],1,4)+"' "
		cSQL += "   AND BZI_CODEMP = '"+substr(aMat[1],5,4)+"' "
		cSQL += "   AND BZI_MATRIC = '"+substr(aMat[1],9,6)+"' "
		cSQL += "   AND BZI_TIPREG = '"+substr(aMat[1],15,2)+"' "
		cSQL += "   AND BZI_DIGITO = '"+substr(aMat[1],17,1)+"' "
		cSQL += "   AND BZI_CODRDA = '"+aMat[5]+"' "
		cSQL += "   AND BZI_CODLOC = '"+aMat[7]+"' "
		cSQL += "   AND BZI_HORTER = ' ' "
		cSQL += "   AND BZI_DATCHE >= '"+dtos(dDataBase-GetNewPar("MV_PLDTPRE",365))+"' "//1 ano
		cSQL += "   AND "+RetSQLName("BZI")+".D_E_L_E_T_ = ' ' "
		cSQL += " ORDER BY BZI_FILIAL,BZI_DATCHE,BZI_HORCHE "
		PLSQuery(cSQL,"TrbBZI")

		If !TrbBZI->(Eof())
		  BZI->(DbGoTo(TrbBZI->REC))
	      cMsg := 'Usuario já esta no Pré-atendimento'
	    Else
	    	aRetFun := PLSDADUSR(aMat[1],"1",.F.,dDataBase)
			If ! aRetFun[1]
				aRetFun := PLSDADUSR(aMat[1],"2",.F.,dDataBase)
				If ! aRetFun[1]
					cMsg := "Matricula do beneficiário não reconhecida pela operadora nesta data"
				Endif
			Endif
			If aRetFun[1]
		    	aDadUsr    	:= PLSGETUsr()
		    	PLSDADRDA(aMat[4],aMat[5],nil,dDataBase,aMat[7])
		    	aRetRDA := PLSVLDRDA()

				If !aRetRDA[1]
					cMsg := '038 - Produto do usuario nao permite atendimento por esta Rede de Atendimento.'
				Endif
	    	Endif
	    EndIf

	    TrbBZI->(DbCloseArea())
	Else
	    If cTpAca == 'C'
			If !BZI->( MsSeek( xFilial("BZI")+aMat[1]+aMat[5]+aMat[7]+'     ') )
		      cMsg := 'Usuario não esta no Pré-atendimento'
		    EndIf
		Else
			BZI->( DbSetOrder(5) ) //BZI_FILIAL + BZI_CODINT + BZI_CODEMP + BZI_MATRIC + BZI_TIPREG + BZI_DIGITO + BZI_CODUSR + BZI_HORTER
			If !BZI->( MsSeek( xFilial("BZI")+aMat[1]+aMat[2]+'     ') )
		      cMsg := 'Usuario não esta no Pré-atendimento'
		    EndIf
		EndIf
	    lAtu := .F.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Testa periodicidade ou nao                            				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpAca == 'I' .And. Empty(cMsg) .and. GetNewPar('MV_PLVDTPO','1') == '1'
	   aRetFun := PLSA090USR(aMat[1],Date(),StrTran(Time(),":",""),"BE1",.F.,.T.)
	   aDadUsr := PLSGETUSR()
	   If ValType(aDadUsr) == "A" .And. Len(aDadUsr) >= 1 .And. aDadUsr[1]
	      If Len(aDadUsr) > 0 .And. aDadUsr[1]
             cCodCon := GETMV("MV_PLSCDCO")
             nPeriod := GetMV("MV_PLDSCAG")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o codigo da consulta										³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
             If !Empty(cCodCon)
				 BR8->( DbSetOrder(1) )
		         BR8->( MsSeek( xFilial("BR8")+cCodCon ) )
		     Else
				 Conout(STR0056) //"Conteudo não informado MV_PLSCDCO"
		     EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Checa algumas regras												³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            aRetPer := PLSAUTP(Date(),;
                                StrTran(Time(),":",""),;
	                            Subs(cCodCon,1,2),;
	                            Subs(cCodCon,3,16),;
	                            1,;
	                            aDadUsr,;
	                            0,;
	                            {},;
	                            "1",;
	                            .F.,;
	                            "",;
	                            .T.,;
	                            "1",;
	                            .F.,;
	                            "",;
	                            "",;
	                            subs(dtoc(Date()),1,4),;
	                            subs(dtoc(Date()),5,2))

            lCritPer := aRetPer[1]
            If ! lCritPer
                aAuxCri := aRetPer[2]
                For nCont := 1 To Len(aAuxCri)
                    cCritXAUT += "  "+aAuxCri[nCont,1]+" - "+aAuxCri[nCont,2]+" - "+aAuxCri[nCont,3]+CRLF+"  "
                Next
             Endif
	      Endif
	   Endif
       If lPLSPREAT .And. cTpAca == "I"
          aRetPtoEnt := ExecBlock("PLSPREAT",.F.,.F.,{cCritXAUT,aMat[1],aMat[5],aMat[7]})
          cMsgEsp    := aRetPtoEnt[1]
          lContinua  := aRetPtoEnt[2]

          If ! lContinua
             cCritXAUT := cMsgEsp
             cMsg      := cMsgEsp
          Endif
   	   Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava ou atualiza													³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(cMsg)
	   BZI->( RecLock("BZI",lAtu) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inclusao															³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If cTpAca == 'I'
			BZI->BZI_FILIAL := xFilial("BZI")
			BZI->BZI_CODINT := SubStr(aMat[1],1,4)
			BZI->BZI_CODEMP := SubStr(aMat[1],5,4)
			BZI->BZI_MATRIC := SubStr(aMat[1],9,6)
			BZI->BZI_TIPREG := SubStr(aMat[1],15,2)
			BZI->BZI_DIGITO := SubStr(aMat[1],17,1)
			BZI->BZI_CODUSR := aMat[2]
			BZI->BZI_NOMUSR := aMat[3]
			BZI->BZI_OPERDA := aMat[4]
			BZI->BZI_CODRDA := aMat[5]
			BZI->BZI_NOMRDA := aMat[6]
			BZI->BZI_CODLOC := aMat[7]
			If BZI->( FieldPos("BZI_TRILHA") ) > 0
				BZI->BZI_TRILHA := aMat[8]
			EndIf
			BZI->BZI_DATCHE := Date()
			BZI->BZI_HORCHE := SubStr(Time(),1,5)
			If !lCritPer
			   cMsg := cCritXAUT
			Endif
         	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         	//³ Ponto de entrada para validar regras especificas no pre-atendimento	³
        	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lPLSPREAT .And. lContinua
			   cMsg := cMsgEsp
			Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Alterar																³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf cTpAca == 'A'
			BZI->BZI_OPERDA := aMat[4]
			BZI->BZI_CODRDA := aMat[5]
			BZI->BZI_NOMRDA := aMat[6]
			BZI->BZI_CODLOC := aMat[7]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Concluir															³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf cTpAca == 'C'
			BZI->BZI_HORTER := SubStr(Time(),1,5)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Excluir																³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf cTpAca == 'E'
		    BZI->( DbDelete() )
		EndIf
	   BZI->( MsUnLock() )
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta pre-atendimento												   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " SELECT * FROM "+RetSQLName("BZI")
cSQL += " WHERE BZI_FILIAL = '"+xFilial("BZI")+"' "
If (cTpAca == 'M' .And. !Empty(aMat[5])) .or. (cTpAca == 'I' .And. Len(aMat) >=5 .and. !Empty(aMat[5]) .and. !Empty(aMat[7]) .and. lJaTaPre)
	cSQL += "   AND BZI_CODRDA = '"+aMat[5]+"' "
	cSQL += "   AND BZI_CODLOC = '"+aMat[7]+"' "
Else
	If !Empty(aMat[5]) .and. getNewPar("MV_PLSBZIA","0") == "1"
		cSQL += " AND (BZI_CODUSR = '"+aMat[2]+"' "
		cSQL += "  OR (BZI_CODRDA = '"+aMat[5]+"' AND BZI_CODLOC = '"+aMat[7]+"') ) "
    else
		cSQL += " AND BZI_CODUSR = '"+aMat[2]+"' "
	endIf
EndIf
cSQL += "   AND BZI_HORTER = '' "
cSQL += "   AND BZI_DATCHE >= '"+dtos(dDataBase-GetNewPar("MV_PLDTPRE",365))+"' "//3 anos
cSQL += "   AND "+RetSQLName("BZI")+".D_E_L_E_T_ = ' ' "
cSQL += " ORDER BY BZI_FILIAL,BZI_DATCHE,BZI_HORCHE "
PLSQuery(cSQL,"TrbBZI")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta retorno													    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do While !TrbBZI->( Eof() )
	AaDd(aRet,{	TrbBZI->(BZI_CODINT+BZI_CODEMP+BZI_MATRIC+BZI_TIPREG+BZI_DIGITO),;//Matricula
				TrbBZI->BZI_NOMUSR,;//Nome usuario
				TrbBZI->BZI_CODRDA,;//Codigo da Rda
				TrbBZI->BZI_NOMRDA,;//Nome da Rda
				TrbBZI->BZI_CODLOC,;//Local de Atendimento
				TrbBZI->BZI_DATCHE,;//Data de Chegada
				TrbBZI->BZI_HORCHE} )//Hora de Chegada
	TrbBZI->( DbSkip() )
EndDo

If ! Empty(cMsg) .And. Len(aRet) == 0
   AaDd(aRet,{	"",;
				"",;
				"",;
				"",;
				"",;
				ctod(""),;
				""} )
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha area															³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TrbBZI->( DbCloseArea() )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( {cMsg,aRet} )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSATUSS ³ Autor ³ Alexander Santos	     ³ Data ³ 09.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza saldo e stalib									   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSATUSS(notImplemented,lSaldo,lStaLib,nSaldo,cStaLib,lInter,cChkLib,nIdx,lChkBE2,nRecno,nIdxBe2,nIncre,cCodPad,cCodPro)
LOCAL aAreaBD6 		:= BD6->(GetArea())
LOCAL aAreaBE2 		:= BE2->(GetArea())
DEFAULT lSaldo 		:= .T.
DEFAULT lStaLib		:= .T.
DEFAULT lInter		:= .F.
DEFAULT lChkBE2 	:= .F.
DEFAULT nSaldo 		:= 0
DEFAULT cStaLib 	:= "2"
DEFAULT nIdx		:= 1
DEFAULT cChkLib		:= ""
DEFAULT nRecno		:= 0
DEFAULT nIdxBe2		:= nIdx
DEFAULT nIncre		:= 0
DEFAULT cCodPro		:= ''
DEFAULT cCodPad     := ''
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Ajusta o Item
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If BEA->( FieldPos("BEA_STALIB") ) > 0 .And. BE2->( FieldPos("BE2_STALIB") ) > 0 .And. !lInter

	//neste if aqui a variavel cChkLib vem sem o Sequen
	//o tratamento do saldo tem q ser sempre pelo codpro e codpad
	//igual esta definido aqui embaixo - daher 23/04/2013
	If !Empty(cCodPro) .and. !Empty(cCodPad)

		BE2->( DbSetOrder(1) ) //BE2_FILIAL+BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT+BE2_SEQUEN
		BD6->( dbSetOrder(1) ) //BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO

		If BE2->( MsSeek( xFilial("BE2")+substr(cChkLib,1,18) ) )

			While !BE2->(Eof()) .and. xFilial("BE2")+substr(cChkLib,1,18) == BE2->(BE2_FILIAL + BE2_OPEMOV + BE2_ANOAUT + BE2_MESAUT + BE2_NUMAUT)

			        If alltrim(cCodPad+cCodPro) == alltrim(BE2->(BE2_CODPAD + BE2_CODPRO))

						BE2->( RecLock("BE2",.F.) )

							If lSaldo
								//se ele entrar aqui significa que existem duas ou mais vezes o mesmo procedimento na guia
								If nSaldo > BE2->BE2_SALDO
									BE2->BE2_QTDPRO := BE2->BE2_SALDO
									nSaldo -= BE2->BE2_SALDO
									BE2->BE2_SALDO  := 0
									BE2->BE2_STALIB := '2'//finalizada
								Else
									BE2->BE2_QTDPRO := BE2->BE2_SALDO
									BE2->BE2_SALDO  := nSaldo
									lSaldo := .F.
									If BE2->BE2_SALDO == 0
										BE2->BE2_STALIB := '2'//finalizada
									Endif
								Endif
							EndIf

							If nIncre > 0
								BE2->BE2_SALDO  += nIncre
								nIncre := 0
								If BE2->BE2_SALDO >= 0
									BE2->BE2_STALIB := '1'//em aberto
								Endif
							Endif
						BE2->( MsUnLock() )

							if ( BD6->( msSeek( xFilial("BD6") + BE2->(BE2_OPEMOV+BE2_CODLDP+BE2_CODPEG+BE2_NUMERO) + BEA->BEA_ORIMOV + BE2->(BE2_SEQUEN+BE2_CODPAD+BE2_CODPRO) ) ) )

								BD6->( RecLock("BD6",.F.) )
									BD6->BD6_SALDO  := BE2->BE2_SALDO

									/* atencao, nao se pode mecher no situac de uma guia, so porque ela tem saldo
									esse bloco de codigo causou extremo problema em clinetes pois ele estava permitindo
									consolidar uma guia de liberacao que estava bloqueada... nao descomentar isso por favor
									if BD6->BD6_SALDO >= 0
										BD6->BD6_SITUAC := '1'//em aberto
									endif*/
								BD6->( msUnLock() )

							endIf

					Endif
				BE2->(DbSkip())
			Enddo
		Endif
	Else
		If !Empty(cChkLib)
			BE2->( DbSetOrder(nIdxBe2) )
			BE2->( MsSeek( xFilial("BE2")+cChkLib ) )
		EndIf

		If BE2->( Found() ) .Or. BE2->( Recno() ) == nRecno
			BE2->( RecLock("BE2",.F.) )
				If lStaLib
					BE2->BE2_STALIB := cStaLib
				EndIf
				If lSaldo
					BE2->BE2_SALDO  := nSaldo
				EndIf
				If nIncre > 0
					BE2->BE2_SALDO  += nIncre
				Endif
				BE2->BE2_QTDPRO -= nIncre	
			BE2->( MsUnLock() )

			BD6->( dbSetOrder(1) ) //BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
			if ( BD6->( msSeek( xFilial("BD6") + BE2->(BE2_OPEMOV+BE2_CODLDP+BE2_CODPEG+BE2_NUMERO) + BEA->BEA_ORIMOV + BE2->(BE2_SEQUEN+BE2_CODPAD+BE2_CODPRO) ) ) )

				BD6->( RecLock("BD6",.F.) )
					if lSaldo
						BD6->BD6_SALDO := nSaldo
					endIf
					if nIncre > 0
						BD6->BD6_SALDO  += nIncre
					endif
					/*atencao, nao se pode mecher no situac de uma guia, so porque ela tem saldo
					esse bloco de codigo causou extremo problema em clinetes pois ele estava permitindo
					consolidar uma guia de liberacao que estava bloqueada... nao descomentar isso por favor
					if BD6->BD6_SALDO >= 0
						BD6->BD6_SITUAC := '1'//em aberto
					endif*/
				BD6->( msUnLock() )

			endIf

		EndIf
	Endif
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Volta o recno
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
BE2->( RestArea(aAreaBE2) )
BD6->( RestArea(aAreaBD6) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSATUCS ³ Autor ³ Alexander Santos	     ³ Data ³ 09.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza stalib do cabecalho							   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSATUCS(cStaLib,cAliCab)
LOCAL nRecBD5 	:= BD5->( Recno() )
DEFAULT cStaLib := "2"
DEFAULT cAliCab := "BEA"

If &( cAliCab+"->( FieldPos('"+cAliCab+"_STALIB') )" ) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta cabecalho da guia BEA											 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	&(cAliCab+"->(RecLock('"+cAliCab+"',.F.))")
	   &(cAliCab+"->"+cAliCab+"_STALIB") := cStaLib
	&( cAliCab+"->( MsUnlock() )" )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta cabecalho da guia BE5											 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAliCab == "BEA"
		If BD5->( IndexOrd() ) <> 1
			BD5->( DbSetOrder(1) ) //BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_SITUAC + BD5_FASE + dtos(BD5_DATPRO) + BD5_OPERDA + BD5_CODRDA
		EndIf
		If BD5->( MsSeek(xFilial("BD5")+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI) ) )
			BD5->( RecLock("BD5",.F.) )
				BD5->BD5_STALIB := cStaLib
			BD5->( MsUnLock() )
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Volta o recno															 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BD5->( DbGoTo(nRecBD5) )
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLIDSALD ³ Autor ³ Microsiga       	     ³ Data ³ 03.06.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna Saldo de COntas Para Idade de Saldo DIOPS          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLIDSALD(dDatsld,cTpProc)
Local cQuery, cForn, cIndex, cLog, cTitulo
Local nVenc, nCateg, nData, nSaldo, nVez, nVlrBM1, nPos
Local lPassivo	:= .T.
Local lAtivo	:= .T.
Local aVlrBM1, aVlrAt	:= {}
Local cCod1	:= '104,127,134,137,138,139,140,141,142,143,144,145,116,121,124,147,148,149,150,151,152,153,154,155'		// Lancamentos de Custo Operacional
Local cCod2	:= '117,122,125,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177'	// Lancamento de Faturamento de Taxa Administrativa
Local lDiold:= GetNewPar('MV_PLDIOLD', .F.)
Local cDir  := Alltrim(MV_PAR16)
/*
Array aRetAtivo:

Vencimento      				   							Creditos de Operações com Planos de Saúde																																																		Outros Créditos Não Relacionados com Planos
Financeiro
PF Preco Pre				PF Preco Pos 					PJ Preco Pre				PJ Preco Pos				Convenios			Tx Adm				Participacao				Crd.Operadoras				Outros Crd Plano			Outros Crd Nao Planos

[1,1]	  0 (a Vencer)										[1,2]						[1,3]							[1,4]						[1,5]						[1,6]				[1,7]				[1,8]						[1,9]						[1,10]						[1,11]
[2,1]	 30 (Vencidos de 1 a 30 dias)
[3,1]	 60 (Vencidos de 31 a 60 dias)
[4,1]	 90 (Vencidos de 61 a 90 dias)
[5,1]	999 (Vencidos a mais de 90 dias)
*/


Local aRetAtivo		:= {{000,0,0,0,0,0,0,0,0,0,0},;
{030,0,0,0,0,0,0,0,0,0,0},;
{060,0,0,0,0,0,0,0,0,0,0},;
{090,0,0,0,0,0,0,0,0,0,0},;
{999,0,0,0,0,0,0,0,0,0,0},;
{120,0,0,0,0,0,0,0,0,0,0},;
{365,0,0,0,0,0,0,0,0,0,0}}


/*
Array aRetPassivo:

Vencimento      				   				Débitos de Operações com Planos de Saúde																																									Outros Débitos Não Relacionados com Planos
Financeiro
Eventos/ Sinistros a Liquidar		Comercialização sobre Operações			Débitos com Operadoras			Outros Débitos de Operações com Planos		Dep.Beneficiario Contrap/Seg.Recebidos				Prestadores de Serv. de Assistência a Sáude			Deb.Aquisicao Carteira				Outros Débitos a Pagar

[1,1]	  0 (a Vencer)							[1,2]								[1,3]									[1,4]							[1,5]										[1,6]												[1,7]												[1,8]								[1,9]
[2,1]	 30 (Vencidos de 1 a 30 dias)
[3,1]	 60 (Vencidos de 31 a 60 dias)
[4,1]	 90 (Vencidos de 61 a 90 dias)
[5,1]	120 (Vencidos de 91 a 120 dias)
[6,1]	365 (Vencidos a mais de 120 dias)
*/
Local aRetPassivo	:= {{  0,0,0,0,0,0,0,0,0,0,0 },;
{ 30,0,0,0,0,0,0,0,0,0,0,0},;
{ 60,0,0,0,0,0,0,0,0,0,0,0},;
{ 90,0,0,0,0,0,0,0,0,0,0,0},;
{120,0,0,0,0,0,0,0,0,0,0,0},;
{999,0,0,0,0,0,0,0,0,0,0,0},;
{-30,0,0,0,0,0,0,0,0,0,0,0},;
{-60,0,0,0,0,0,0,0,0,0,0,0}}


Local cxFilial   := nil
Local cProcedure := 'FIN002'
Local cTiPoData  := "0"
Local cAliasTit
Local nHandle	 := 0

Local lPCCBaixa := SuperGetMv("MV_BX10925",.T.,"2") == "1"  .and. (!Empty( SE5->( FieldPos( "E5_VRETPIS" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_VRETCOF" ) ) ) .And. ;
!Empty( SE5->( FieldPos( "E5_VRETCSL" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETPIS" ) ) ) .And. ;
!Empty( SE5->( FieldPos( "E5_PRETCOF" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETCSL" ) ) ) .And. ;
!Empty( SE2->( FieldPos( "E2_SEQBX"   ) ) ) .And. !Empty( SFQ->( FieldPos( "FQ_SEQDES"  ) ) ) )

Local cPCCBaixa   := iif(lPCCBaixa,"1","0")
Local cAdiant	:= ''
Local nVlrDes		:= 0
Local	nVlrDesA	:= 0

Local	nVlrPAA		:= 0
Local	nVlrPA 		:= 0
Local	nVlrJd 		:= 0
Local	nVlrBx 		:= 0
Local	nVlrAberto	:= 0
Local	nVlrBxAnt	:= 0
Local	nVlrPAAnt	:= 0
Local	nVlrJdAnt	:= 0
Local	dDatBxAnt	:= cTod('')
Local	nDtBx		:= cTod('')
Local	nVlrbxPar	:= 0
Local	nVlrPAPar 	:= 0
Local	nVlrJdPar 	:= 0
Local cBanco := Alltrim(Upper(TCGetDb()))

// Checa se existe variável para log
If ValType(MV_PAR17) == 'U'
	MV_PAR17	:= 2
EndIf


nTxMoeda := 0

// Tipo de Processamento: 0 - Nao processa, 1 - Ativo, 2 - Passivo
Default cTpProc	:= '0'

If cTpProc == '1'
	//	lAtivo		:= .T.
ElseIf cTpProc == '2'
	lPassivo	:= .T.
EndIf



// PASSIVO
If lPassivo

	// Seleciona todos os titulos que poderiam estar abertos na data final da apuracao da DIOPS
	cQuery	:= "SELECT SE2.R_E_C_N_O_ REGNUM, E2_FILIAL, E2_VENCREA, E2_FORNECE, E2_LOJA, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_VALOR, E2_SALDO SALDO, "
	cQuery	+= "SE2.E2_VALOR+SE2.E2_ISS+SE2.E2_IRRF+SE2.E2_COFINS+SE2.E2_PIS+SE2.E2_CSLL+SE2.E2_INSS VALBRUT FROM "
	cQuery	+= RetSqlName("SE2")+" SE2, "+RetSqlName("SA2")+" SA2 "

	// Nova query conforme instruções da Caberj - Produção
	cQuery	+= "WHERE SE2.E2_FILIAL = '"+Xfilial("SE2")+"' AND SA2.A2_FILIAL = '"+xFilial("SA2")+"' AND "
	cQuery	+= "SE2.E2_CODRDA <> ' ' AND "
	cQuery	+= "SE2.E2_FORNECE = SA2.A2_COD AND SE2.E2_LOJA = SA2.A2_LOJA AND "
	cQuery	+= "( SE2.E2_BAIXA = ' ' OR SE2.E2_BAIXA > '"+DTOS(MV_PAR03)+"' ) AND "
	cQuery	+= "(SE2.E2_ANOBASE || SE2.E2_MESBASE) >= ' ' AND (SE2.E2_ANOBASE || SE2.E2_MESBASE) <= '"+STRZERO(YEAR(MV_PAR03),4)+STRZERO(MONTH(MV_PAR03),2)+"' AND "
	cQuery	+= "SE2.E2_ORIGEM = 'PLSMPAG' AND "
	// Desconsiderar estes tipos de titulos
	// MVABATIM   AB-|FB-|FC-|IR-|IN-|IS-|PI-|CF-|CS-|FU-|FE-
	// MVPROVIS   PR
	// MVPAGANT   PA
	// MV_CPNEG   NDF
	//	cQuery	+= "SE2.E2_TIPO NOT IN ('AB-','FB-','FC-','IR-','IN-','IS-','PI-','CF-','CS-','FU-','FE-','PR ','PA ','NDF','TX ','TXA','ISS','INS') AND "
	cQuery	+= "SE2.E2_TIPO NOT IN ('AB-','FB-','FC-','IR-','IN-','IS-','PI-','CF-','CS-','FU-','FE-','PR ','PA ','NDF','TXA') AND "
	cQuery	+= "SE2.D_E_L_E_T_ = ' ' AND "
	cQuery	+= "SA2.D_E_L_E_T_ = ' ' "
	//	cQuery	+= "ORDER BY E2_FILIAL, E2_FORNECE, E2_LOJA, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO "


	// Nova query conforme instruções da Caberj - OPME
	cQuery	+= "UNION "

	cQuery	+= "SELECT SE2.R_E_C_N_O_ REGNUM, E2_FILIAL, E2_VENCREA, E2_FORNECE, E2_LOJA, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_VALOR, E2_SALDO SALDO, "
	cQuery	+= "SE2.E2_VALOR+SE2.E2_ISS+SE2.E2_IRRF+SE2.E2_COFINS+SE2.E2_PIS+SE2.E2_CSLL+SE2.E2_INSS VALBRUT "
	cQuery	+= "FROM "+RetSqlName("SE2")+" SE2,"+RetSqlName("SF1")+" SF1,"+RetSqlName("SA2")+" SA2 WHERE "
	cQuery	+= "SE2.E2_FILIAL = '"+xFilial("SE2")+"' AND "
	cQuery	+= "SF1.F1_FILIAL = '"+xFilial("SF1")+"' AND "
	cQuery	+= "SA2.A2_FILIAL = '"+xFilial("SA2")+"' AND "
	cQuery	+= "SF1.F1_SERIE = SE2.E2_PREFIXO AND "
	cQuery	+= "SF1.F1_DOC = SE2.E2_NUM AND "
	cQuery	+= "SF1.F1_FORNECE = SE2.E2_FORNECE AND "
	//	--OPME
	cQuery	+= "SE2.E2_NATUREZ = 'OPME' AND "
	cQuery	+= "SE2.E2_FORNECE = SA2.A2_COD AND "
	cQuery	+= "SE2.E2_LOJA = SA2.A2_LOJA AND "
	If cBanco=="ORACLE"
		cQuery	+= "SUBSTR(SE2.E2_EMISSAO, 1, 6) <= '"+STRZERO(YEAR(MV_PAR03),4)+STRZERO(MONTH(MV_PAR03),2)+"' AND "
	Else
		cQuery	+= "SUBSTRING(SE2.E2_EMISSAO, 1, 6) <= '"+STRZERO(YEAR(MV_PAR03),4)+STRZERO(MONTH(MV_PAR03),2)+"' AND "
	Endif
	cQuery	+= "( SE2.E2_BAIXA = ' ' OR SE2.E2_BAIXA > '"+DTOS(MV_PAR03)+"' ) AND "
	// Desconsiderar estes tipos de titulos
	// MVABATIM   AB-|FB-|FC-|IR-|IN-|IS-|PI-|CF-|CS-|FU-|FE-
	// MVPROVIS   PR
	// MVPAGANT   PA
	// MV_CPNEG   NDF
	//	cQuery	+= "SE2.E2_TIPO NOT IN ('AB-','FB-','FC-','IR-','IN-','IS-','PI-','CF-','CS-','FU-','FE-','PR ','PA ','NDF','TX ','TXA','ISS','INS') AND "
	cQuery	+= "SE2.E2_TIPO NOT IN ('AB-','FB-','FC-','IR-','IN-','IS-','PI-','CF-','CS-','FU-','FE-','PR ','PA ','NDF','TXA') AND "
	cQuery	+= "SE2.D_E_L_E_T_ = ' ' AND "
	cQuery	+= "SF1.D_E_L_E_T_ = ' ' AND "
	cQuery	+= "SA2.D_E_L_E_T_ = ' ' "
	//	cQuery	+= "ORDER BY E2_FILIAL, E2_FORNECE, E2_LOJA, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO "

	// Nova query conforme instruções da Caberj - Reembolso
	cQuery	+= "UNION "

	cQuery	+= "SELECT SE2.R_E_C_N_O_ REGNUM, E2_FILIAL, E2_VENCREA, E2_FORNECE, E2_LOJA, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_VALOR, E2_SALDO SALDO, "
	cQuery	+= "SE2.E2_VALOR+SE2.E2_ISS+SE2.E2_IRRF+SE2.E2_COFINS+SE2.E2_PIS+SE2.E2_CSLL+SE2.E2_INSS VALBRUT "
	cQuery	+= "FROM "+RetSqlName("SE2")+" SE2,"+RetSqlName("SE1")+" SE1 WHERE "
	cQuery	+= "SE2.E2_FILIAL = '"+xFilial("SE2")+"' AND "
	cQuery	+= "SE1.E1_FILIAL = '"+xFilial("SE1")+"' AND "
	cQuery	+= "SE2.E2_PREFIXO = 'RLE' AND "
	cQuery	+= "SE1.E1_PREFIXO = SE2.E2_PREFIXO AND "
	cQuery	+= "SE1.E1_TIPO = 'NCC' AND "
	cQuery	+= "SE1.E1_NUM = SE2.E2_NUM AND "
	If cBanco=="ORACLE"
		cQuery	+= "SUBSTR(SE1.E1_EMISSAO,1,6) >= ' ' AND SUBSTR(SE1.E1_EMISSAO,1,6) <= '"+STRZERO(YEAR(MV_PAR03),4)+STRZERO(MONTH(MV_PAR03),2)+"' AND "
	Else
		cQuery	+= "SUBSTRING(SE1.E1_EMISSAO,1,6) >= ' ' AND SUBSTRING(SE1.E1_EMISSAO,1,6) <= '"+STRZERO(YEAR(MV_PAR03),4)+STRZERO(MONTH(MV_PAR03),2)+"' AND "
	Endif
	//	cQuery	+= "( SE2.E2_BAIXA = ' ' OR SE2.E2_BAIXA > '"+DTOS(MV_PAR03)+"' ) AND "
	// Desconsiderar estes tipos de titulos
	// MVABATIM   AB-|FB-|FC-|IR-|IN-|IS-|PI-|CF-|CS-|FU-|FE-
	// MVPROVIS   PR
	// MVPAGANT   PA
	// MV_CPNEG   NDF
	//	cQuery	+= "SE2.E2_TIPO NOT IN ('AB-','FB-','FC-','IR-','IN-','IS-','PI-','CF-','CS-','FU-','FE-','PR ','PA ','NDF','TX ','TXA','ISS','INS') AND "
	cQuery	+= "SE2.E2_TIPO NOT IN ('AB-','FB-','FC-','IR-','IN-','IS-','PI-','CF-','CS-','FU-','FE-','PR ','PA ','NDF','TXA') AND "
	cQuery	+= "SE1.D_E_L_E_T_ = ' ' AND "
	cQuery	+= "SE2.D_E_L_E_T_ = ' ' "
	//ORDER BY E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO

	cQuery	+= "ORDER BY E2_FILIAL, E2_FORNECE, E2_LOJA, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO "

	cAlias	:= "TRBPAS"
	cQuery	:= ChangeQuery(cQuery)
	If Select(cAlias) > 0
		TRBPAS->(dbCloseArea())
	EndIf

	nHandle := FCREATE("\QRYDIOP.SQL")
	If nHandle = -1
		conout("Erro ao criar arquivo - logquery " + Str(Ferror()))
	Else
		FWrite(nHandle, cQuery + CRLF)
		FClose(nHandle)
	EndIf

	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.T.,.F.)
	//	cIndex	:= CriaTrab(NIL,.F.)
	//	IndRegua(cAlias, cIndex, "E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO", , , , .T. )
	//	IndRegua(cAlias, cIndex, , , , , .T. )

	If TRBPAS->(Eof())
		TRBPAS->(dbCloseArea())
		lPassivo	:= .F.
	Else
		// Se deve gerar o arquivo espeolho
			If MV_PAR15 == 1
				// criar arquivo texto vazio a partir do root path no servidor
				nHandle := FCREATE(cDir+"\TRBPAS.txt")
				If nHandle = -1
					conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
				EndIf
				//			Copy To 'TRBPAS'
				//			dbUseArea(.T.,"DBFCDX",'TRBPAS',"TRBPS2",.F.,.F.)
			EndIf
	EndIf

	If lPassivo
		SA2->(dbSetOrder(1))

		TRBPAS->(dbGoTop())
		While TRBPAS->(!Eof())
			cForn	:= TRBPAS->(E2_FORNECE+E2_LOJA)
			While TRBPAS->(!Eof()) .and. cForn == TRBPAS->(E2_FORNECE+E2_LOJA)
				SE2->(dbGoTo(TRBPAS->REGNUM))
				If SA2->(dbSeek(xFilial("SA2")+TRBPAS->(E2_FORNECE+E2_LOJA), .F.))
					/*
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Nao devera considerar titulos provisorios, abatimentos, pagamento antecipado ou|
					//³ pagamento com o tipo NDF  (MV_CPNEG)                                           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IF SE2->E2_TIPO $ MVABATIM .Or. SE2->E2_TIPO $ MVPROVIS .Or. SE2->E2_TIPO $ MVPAGANT .Or. SE2->E2_TIPO $ MV_CPNEG
					TRBPAS->(dbSkip())
					Loop
					EndIF

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Nao considera titulos com emissao futura...			 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If SE2->E2_EMISSAO > MV_PAR03
					TRBPAS->(dbSkip())
					Loop
					Endif

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifico se o titulo esta totalmente baixado, e  se a baixa³
					//³foi realizada antes da data de competencia do diops        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IF !Empty(SE2->E2_BAIXA) .and. (SE2->E2_SALDO == 0 .and. SE2->E2_BAIXA <= MV_PAR03)
					TRBPAS->(dbSkip())
					Loop
					EndIF
					*/

					// Executa classificação padrão
					// 2- Eventos/ Sinistros a Liquidar - Contas 2111791 / 2111792 / 2112791 / 2112792
					If (SA2->(Fieldpos("A2_CLASDIO"))> 0 .AND. SA2->A2_CLASDIO=='02').OR. lDiold .and. Subs(SA2->A2_CONTA,1,7) $ '2111791/2111792/2112791/2112792'
						nCateg	:= 2
						// 3- Comercialização sobre Operações - Conta 2134
					ElseIf (SA2->(Fieldpos("A2_CLASDIO"))> 0 .AND. SA2->A2_CLASDIO=='03') .OR. lDiold .and. Subs(SA2->A2_CONTA,1,4) $ '2134'
						nCateg	:= 3
						// 4- Débitos com Operadoras - Conta 2135
					ElseIf (SA2->(Fieldpos("A2_CLASDIO"))> 0 .AND. SA2->A2_CLASDIO=='04') .OR. lDiold .and. Subs(SA2->A2_CONTA,1,4) $ '2135'
						nCateg	:= 4
						// 5- Outros Débitos de Operações com Planos - Contas 2131 / 2133 / 2138
					ElseIf (SA2->(Fieldpos("A2_CLASDIO"))> 0 .AND. SA2->A2_CLASDIO=='05') .OR. lDiold .and. Subs(SA2->A2_CONTA,1,4) $ '2131/2133/2138'
						nCateg	:= 5

						// 6 - Depósitos de Beneficiários - Contraprest/ Seguros Recebidos - Conta 218519310
					ElseIf (SA2->(Fieldpos("A2_CLASDIO"))> 0 .AND. SA2->A2_CLASDIO=='06') .OR. lDiold .and. Subs(SA2->A2_CONTA,1,9) $ '218519310'
						nCateg	:= 6

						// 7- Prestadores de Serv. de Assistência a Sáude - Subgrupo 214
					ElseIf (SA2->(Fieldpos("A2_CLASDIO"))> 0 .AND. SA2->A2_CLASDIO=='07') .OR. lDiold .and. Subs(SA2->A2_CONTA,1,3) $ '214'
						nCateg	:= 7

						// 8- Débitos com Aquisição de Carteira - Conta 2186
					ElseIf (SA2->(Fieldpos("A2_CLASDIO"))> 0 .AND. SA2->A2_CLASDIO=='08') .OR. lDiold .and. Subs(SA2->A2_CONTA,1,4) $ '2186'
						nCateg	:= 8
						// 10 - Eventos Sinistros a liquidar Sus
					ElseIf (SA2->(Fieldpos("A2_CLASDIO"))> 0 .AND. SA2->A2_CLASDIO=='09') .OR. lDiold .and. Subs(SA2->A2_CONTA,1,7) $ '2111902/21112902'
						nCateg	:= 10
						//11- Tributos e encargos
					ElseIf  SE2->E2_TIPO $ MVISS+"/"+MVTAXA+"/"+MVTXA+"/"+MVINSS+"/"+"SES"+"/"+"CID" //SE2->E2_TIPO $"INS/ISS/TX "
						nCateg	:= 11
					Else
						nCateg	:= 9
						If  PLSALIASEX("BB1") .and. SIX->(dbSeek("BB11",.F.))
							PlGrvlog('Conta do Fornecedor '+SA2->A2_COD+'/'+SA2->A2_LOJA+' nao atendeu a classificacao do DIOPS. Verifique.', 'DIOPS-IDSLD-P')
						EndIf
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Ponto de entrada para regra especifica do usuario na ³
					//³classificacao do Passivo no DIOPS                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If  ExistBlock("PLDIOP01")
						nNewCat:= ExecBlock("PLDIOP01",.F.,.F.,{TRBPAS->REGNUM, TRBPAS->(E2_FORNECE+E2_LOJA), nCateg } )
						nCateg := IIf(nNewCat >= 2 .and. nNewCat <= 9, nNewCat, nCateg)
					Endif

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Analisa data de vencimento do titulo em relacao a    ³
					//³competencia emitida para classificar na linha correta³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nData	:= ( MV_PAR03 - IIf(MV_PAR08==1, SE2->E2_VENCTO, SE2->E2_VENCREA) )
					If nData <= 0
						nVenc	:= 1		// Se ainda não venceu
						/*
						If nData >= -30 .and. nData <=-1
						nVenc:= 7
						ElseIf nData >= -60 .and. nData <=-31
						nVenc:= 8
						Endif
						*/
					ElseIf nData <= 30 .and. nData >= 1
						nVenc	:= 2		// Vencidos de 1 a 30 dias
					ElseIf nData <= 60 .and. nData >= 31
						nVenc	:= 3		// Vencidos de 31 a 60 dias
					ElseIf nData <= 90 .and. nData >= 61
						nVenc	:= 4		// Vencidos de 61 a 90 dias
					ElseIf nData <= 120 .and. nData >= 91
						nVenc	:= 5		// Vencidos de 91 a 120 dias
					ElseIf nData >= 121
						nVenc 	:= 6		// Vencidos a mais de 120 dias
					EndIf

					// COLOCAR TRATAMENTO PARA SALDO DO TITULO CFE RELATÓRIO

					nVlrDes		:= 0
					nVlrDesA	:= 0

					nVlrPAA		:= 0
					nVlrPA 		:= 0
					nVlrJd 		:= 0
					nVlrBx 		:= 0
					nVlrAberto	:= 0
					nVlrBxAnt	:= 0
					nVlrPAAnt	:= 0
					nVlrJdAnt	:= 0
					dDatBxAnt	:= cTod('')
					nDtBx		:= cTod('')
					nVlrbxPar	:= 0
					nVlrPAPar 	:= 0
					nVlrJdPar 	:= 0


					If SE5->( MsSeek(xFilial("SE5")+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA) )

						While !SE5->( Eof() ) .and. SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA ==;
							SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA

							// Ignora descontos, juros, cancelamentos, recebimentos e outros tipos...
							If SE5->E5_RECPAG == 'R' .or.;
								SE5->E5_SITUACA == 'C' .or. (SE5->E5_TIPODOC $ "D2, JR, J2, TL, MT, M2, CM, C2, TR, TE")
								//	SE5->E5_MOTBX == GetNewPar("MV_PLMOTBC","CAN") .or.;  EM 06/09/2009 ATENDER AO TITULO 2719 BAXADO POR CAN
								//(SE5->E5_TIPODOC $ "DC, D2, JR, J2, TL, MT, M2, CM, C2, TR, TE") EM 06/09/2009

								SE5->( dbSkip() )
								Loop
							Endif

							// Processa os estornos das baixas... se houverem.
							cQuery := "SELECT Sum(E5_VALOR) ESTORNO FROM "+RetSqlName("SE5")+" WHERE "
							cQuery += "E5_FILIAL='"+xFilial("SE5")+"' AND "
							cQuery += "E5_PREFIXO='"+SE5->E5_PREFIXO+"' AND "
							cQuery += "E5_NUMERO='"+SE5->E5_NUMERO+"' AND "
							cQuery += "E5_PARCELA='"+SE5->E5_PARCELA+"' AND "
							cQuery += "E5_TIPO='"+SE5->E5_TIPO+"' AND "
							cQuery += "E5_CLIFOR='"+SE5->E5_CLIFOR+"' AND "
							cQuery += "E5_LOJA='"+SE5->E5_LOJA+"' AND "
							cQuery += "E5_SEQ='"+SE5->E5_SEQ+"' AND "
							cQuery += "E5_TIPODOC='ES' AND "
							cQuery += "E5_DATA < '"+DtoS(dDataAte)+"' AND "
							cQuery += "D_E_L_E_T_<>'*'"

							cQuery:=ChangeQuery(cQuery)

							dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"EST",.T.,.F.)

							nVlrEst := EST->ESTORNO

							EST->( dbCloseArea() )

							// Filtra datas dos parametros...
							If !(dTos(SE5->E5_DATA) >=  dTos(dDataDe) .and. dTos(SE5->E5_DATA) <=  dTos(dDataAte))

								// Se a data da baixa for posterior a data final do relatorio, o titulo sera considerado como em aberto.
								If SE5->E5_DATA > dDataAte //.and. SE2->E2_EMISSAO <= dDataAte
									nVlrAberto += SE5->E5_VALOR
									nVlrAberto -= nVlrEst
								Endif


								//Jean - Criado novo trecho para permitir obter valores anteriores as datas
								// Se for PA, acumular na matriz neste ponto e descarregar depois...
								If SE5->E5_DATA < dDataDe
									If Alltrim(SE5->E5_TIPODOC) == 'CP' .and. Alltrim(SE5->E5_MOTBX) == 'CMP'
										nVlrPAAnt += SE5->E5_VALOR
										nVlrPAAnt -= nVlrEst // Diminui o valor do estorno se houver
										nVlrPA    += SE5->E5_VALOR
										//Somar valor desconto  parcial, caso ocorra...
									Elseif Alltrim(SE5->E5_TIPODOC) == 'DC'
										nVlrDesA += SE5->E5_VALOR
										nVlrDesA -= nVlrEst //' Diminui o valor do estorno se houve
										nVlrDes  += SE5->E5_VALOR
										// Desconto por motivo judicial..
									Elseif Alltrim(SE5->E5_MOTBX) == 'DPJ'
										nVlrJdAnt += SE5->E5_VALOR
										nVlrJdAnt -= nVlrEst //' Diminui o valor do estorno se houver
										nVlrJd    += SE5->E5_VALOR
										//Somar valor desconto  parcial, caso ocorra...
									Elseif Alltrim(SE5->E5_MOTBX) == 'DC'
										nVlrDesA += SE5->E5_VALOR
										nVlrDesA -= nVlrEst //' Diminui o valor do estorno se houve
										nVlrDes  += SE5->E5_VALOR
										//Somar valor baixado parcial, caso ocorra...
									Else
										nVlrBxAnt += SE5->E5_VALOR
										nVlrBxAnt -= nVlrEst
										dDatBxAnt := Iif(dDatBxAnt <= SE5->E5_DATA .And. SE5->E5_DATA <= dDataAte,SE5->E5_DATA,dDatBxAnt)
										nVlrBx    += SE5->E5_VALOR
									Endif
								Endif

								SE5->( dbSkip() )
								nVlrEst:=0
								Loop

							Endif

							// Se for PA, acumular na matriz neste ponto e descarregar depois...
							If Alltrim(SE5->E5_TIPODOC) == 'CP' .and. Alltrim(SE5->E5_MOTBX) == 'CMP'
								nVlrPA += SE5->E5_VALOR
								nVlrPA -= nVlrEst // Diminui o valor do estorno se houver
							Elseif Alltrim(SE5->E5_TIPODOC) == 'DC'
								nVlrDes += SE5->E5_VALOR
								nVlrDes -= nVlrEst //' Diminui o valor do estorno se houve
								// Desconto por motivo judicial..
							Elseif Alltrim(SE5->E5_MOTBX) == 'DPJ'
								nVlrJd += SE5->E5_VALOR
								nVlrJd -= nVlrEst // Diminui o valor do estorno se houver
							Else
								nVlrBx += SE5->E5_VALOR
								nVlrBx -= nVlrEst // Diminui o valor do estorno se houver
							Endif
							if (nVlrBx <> 0 .or. nVlrJd <> 0 .or. nVlrPA <> 0 ) .AND. ;
								((Alltrim(SE5->E5_TIPODOC) <> 'CP'  .or. Alltrim(SE5->E5_TIPODOC) <> 'DC')  .and.;
								Alltrim(SE5->E5_MOTBX) <> 'CMP' .and. ;
								Alltrim(SE5->E5_MOTBX)   <> 'BNF' .and. Alltrim(SE5->E5_MOTBX) <> 'DPJ')
								nDtBx := SE5->E5_DATA
								// FGravaTrb()
								nVlrBx := (nVlrBx + nVlrJd + nVlrPA + nVlrDes )
								if  (nVlrBx + SE2->E2_DECRESC) < se2->e2_valor
									nVlrPA := (nVlrBx - nVlrJd )
									nVlrBx := 0
									nVlrAberto := 0
								endif
							Endif
							SE5->( dbSkip() )
							nVlrEst:=0
						Enddo

					Else

						nVlrAberto += SE2->(E2_VALOR)


					Endif
					nSaldo:=nVlrAberto


					/*

					// Busca o saldo do titulo na data da competencia da DIOPS
					nSaldo	:= SaldoTit( SE2->E2_PREFIXO, SE2->E2_NUM, SE2->E2_PARCELA, SE2->E2_TIPO, SE2->E2_NATUREZ, 'P', SE2->E2_FORNECE, 1, ,;
					MV_PAR03,SE2->E2_LOJA,,Nil,1)

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Subtrai Decrescimo para recompor o saldo na data escolhida ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Str(SE2->E2_VALOR,17,2) == Str(nSaldo,17,2) .And. SE2->E2_DECRESC > 0 .And. SE2->E2_SDDECRE == 0
					nSAldo -= SE2->E2_DECRESC
					Endif

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Soma Acrescimo para recompor o saldo na data escolhida.    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Str(SE2->E2_VALOR,17,2) == Str(nSaldo,17,2) .And. SE2->E2_ACRESC > 0 .And. SE2->E2_SDACRES == 0
					nSAldo += SE2->E2_ACRESC
					Endif
					*/
					//TRIBUTOS E ENCARGOS (VALOR DOS IMPOSTOS)


					nSaldo := TRBPAS->VALBRUT
					If nSaldo > 0
						aRetPassivo[nVenc,nCateg] += nSaldo
					EndIf


					// Se deve atualizar o arquivo
					If MV_PAR15 == 1 .and. nHandle > 0
						cStr := Str(TRBPAS->REGNUM,20,0)+';'+TRBPAS->E2_FILIAL+';'+TRBPAS->E2_VENCREA+';'+TRBPAS->E2_FORNECE+';'+TRBPAS->E2_LOJA+';'+TRBPAS->E2_PREFIXO+';'
						cStr += TRBPAS->E2_NUM+';'+TRBPAS->E2_PARCELA+';'+TRBPAS->E2_TIPO+';'+Str(TRBPAS->E2_VALOR,20,2)+';'+Str(nCateg,20,0)+';'+Str(nVenc,20,0)+';'+Str(nSaldo,20,2)
						FWrite(nHandle, cStr + CRLF)
						/*
						RecLock('TRBPS2',.F.)
						TRBPS2->CATEG	:= nCateg
						TRBPS2->VENC	:= nVenc
						TRBPS2->SALDO	:= nSaldo
						TRBPS2->(msUnlock())
						TRBPS2->(dbSkip())
						*/
					EndIf

				EndIf
				TRBPAS->(dbSkip())
			EndDo
		EndDo
		TRBPAS->(dbCloseArea())
		// Se optou por gerar o arquivo espelho
		If MV_PAR15 == 1 .and. nHandle > 0
			FClose(nHandle)
			//			TRBPS2->(dbCloseArea())
		EndIf
	EndIf
EndIf



// ATIVO
If lAtivo

	// Seleciona todos os titulos que poderiam estar abertos na data final da apuração da DIOPS
	If "ORACLE" $ AllTrim(TCGetDB())
		cQuery	:= "SELECT /*+ INDEX_ASC(SE1 "+RetSqlName('SE1')+"7)*/ SE1.R_E_C_N_O_ REGNUM, SE1.E1_FILIAL, SE1.E1_VENCREA, SE1.E1_CLIENTE, SE1.E1_LOJA,  "
	Else
		cQuery	:= "SELECT SE1.R_E_C_N_O_ REGNUM, SE1.E1_FILIAL, SE1.E1_VENCREA, SE1.E1_CLIENTE, SE1.E1_LOJA, "
	EndIf
	cQuery	+= "SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_ORIGEM, SE1.E1_VALOR FROM "+RetSqlName('SE1')+" SE1 WHERE "
	cQuery	+= "SE1.D_E_L_E_T_ <> '*' AND ( SE1.E1_SALDO > 0 OR SE1.E1_BAIXA >= '"+DTOS(MV_PAR02)+"' ) AND "
	// Filtro da emissao
	cQuery  += "SE1.E1_EMISSAO <= '"+ DTOS(MV_PAR03)+"' AND "
	// Se considera o vencimento nominal do titulo
	If MV_PAR08 == 1
		cQuery	+= "SE1.E1_VENCTO >= '"+  DTOS(MV_PAR09)+"' AND "
	Else
		cQuery	+= "SE1.E1_VENCREA >= '"+ DTOS(MV_PAR09)+"' AND "
	EndIf
	cQuery	+= "SE1.E1_FILIAL = '"+xFilial('SE1')+"' "
	cQuery	+= "ORDER BY E1_FILIAL, E1_CLIENTE, E1_LOJA, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO "

	cAlias	:= "TRBATV"
	cQuery	:= ChangeQuery(cQuery)
	If Select(cAlias) > 0
		TRBATV->(dbCloseArea())
	EndIf
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.T.,.F.)
	//cIndex	:= CriaTrab(NIL,.F.)
	//IndRegua(cAlias, cIndex, "E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO", , , , .T. )

	If TRBATV->(Eof())
		TRBATV->(dbCloseArea())
		lAtivo	:= .F.
	Else
		If MV_PAR15 == 1
			// criar arquivo texto vazio a partir do root path no servidor
			nHandle := FCREATE(cDir+"\TRBATF.txt")
			If nHandle = -1
				conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
			EndIf
			//			Copy To 'TRBATV'
		EndIf
	EndIf

	SA1->(dbSetOrder(1))
	BM1->(dbSetOrder(4))
	BI3->(dbSetOrder(1))

	If lAtivo
		TRBATV->(dbGoTop())
		While TRBATV->(!Eof())
			cForn	:= TRBATV->(E1_CLIENTE+E1_LOJA)
			If SA1->(dbSeek(xFilial("SA1")+cForn, .F.))

				While TRBATV->(!Eof()) .and. cForn == TRBATV->(E1_CLIENTE+E1_LOJA)

					SE1->(dbGoTo(TRBATV->REGNUM))
					cAdiant		:= IIF( (SE1->E1_TIPO $ MVRECANT+"/"+MVPAGANT+"/"+MV_CRNEG+"/"+MV_CPNEG), "1","0")

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Nao considera titulos com emissao futura...			 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If SE1->E1_EMISSAO > MV_PAR03
						TRBATV->(dbSkip())
						Loop
					Endif

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifico se o titulo esta totalmente baixado, e  se a baixa³
					//³foi realizada antes da data de competencia do diops        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IF !Empty(SE1->E1_BAIXA) .and. (SE1->E1_SALDO == 0 .and. SE1->E1_BAIXA <= MV_PAR03)
						TRBATV->(dbSkip())
						Loop
					EndIF


					// Busca o saldo do titulo na data da competencia da DIOPS
					// nSaldo	:= SaldoTit( SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_NATUREZ, 'R', SE1->E1_CLIENTE, 1, ,MV_PAR03,SE1->E1_LOJA,,Nil,1)
					// Chamada da funcao SaldoTiT() resultou problema de performance, modificado para execucao do conteudo da funcao na rotina
					// Function SaldoTit(cPrefixo,cNumero,cParcela,cTipo,cNatureza,cCart,cCliFor,nMoeda,dData,dDataBaixa,cLoja,cFilTit,nTxMoeda,nTipoData)
					cPrefixo	:= SE1->E1_PREFIXO
					cNumero		:= SE1->E1_NUM
					cParcela	:= SE1->E1_PARCELA
					cTipo		:= SE1->E1_TIPO
					cNatureza	:= SE1->E1_NATUREZ
					cCart		:= 'R'
					cCliFor		:= SE1->E1_CLIENTE
					nMoeda		:= 1
					dData       := dDataBase
					dDataBaixa	:= MV_PAR03
					cLoja		:= SE1->E1_LOJA
					// cFilTit		:=
					// nTxMoeda	:=
					nTipoData	:= 1
					nSaldo     := 0

					If nTipoData == 1
						cTipoData := "0"  // E5_DATA
					ElseIf nTipodata == 2
						cTipoData := "1"  // E5_DTDISPO
					Else
						cTipoData := "2"  // E5_DTDIGIT
					Endif


					If ExistProc( cProcedure, VerIDProc() ) .and. ( TcSrvType() <> "AS/400" )
						aResult := {}

						cAliasTit := "SE1"
						dbSelectArea("SE1")
						nSaldo    := SE1->E1_VALOR+SE1->E1_SDACRES-SE1->E1_SDDECRE
						nMoedaTit := SE1->E1_MOEDA
						cCliFor   := Iif(Empty(cCliFor),SE1->E1_CLIENTE,cCliFor)
						cLoja     := Iif(Empty(cLoja  ),SE1->E1_LOJA,cLoja)

						nMoeda    := ((nMoeda+1.00)-1.00)
						nMoedaTit := ((nMoedaTit+1.00)-1.00)

						aResult := TCSPEXEC( xProcedures(cProcedure),;
						cPrefixo,                cNumero,;
						cParcela,                cTipo,;
						cCliFor,                 DTOS(dData),;
						DTOS(dDataBaixa),        cLoja,;
						DTOS(dDataBase),         cFilAnt,;
						nSaldo,                  nMoedaTit,;
						cPaisLoc,                cTipoData,;
						cPCCBaixa,               cCart, cAdiant )

						nSaldo := aResult[1]
						// Zera o Saldo devido problema de arredondamento nos juros, ou seja, o valor dos juros que eh gravado com
						// 2 casas decimais, gera diferena na recomposicao do saldo no titulo
						// Exemplo: Titulo com valor de 24.450, com E1_PORCJUR de 0.13 e tres dias de atraso, grava em E5_JUROS o valor
						// de 95.36, sendo que o valor dos juros seria 95.355
						// Movimentacao no SE5:
						//	      Baixa	Juros	       Saldo
						//		 		            24.450,00
						//-------------------------------
						//		4.001,04	95,36 	20.544,32 3 dias apos vencto.
						//		2.100,95		      18.443,37 mesma data
						//		3.474,23		      14.969,14 mesma data
						//		6.000,00		       8.969,14 5 dias apos vencto
						//		5.060,00		       3.909,14 10 dias apos vencto
						//		3.919,29	10,16	        0,01 12 dias apos vencto
						If Empty(SE1->E1_SALDO) .And. Abs(nSaldo) <= 0.009
							nSaldo := 0
						EndIf
					Elseif ExistProc( cProcedure, VerIDProc() ) .and. ( TcSrvType() == "AS/400" )
						aResult := {}
						cxFilial := BuildStrFil("SE5")

						dbSelectArea("SE1")
						nSaldo    := SE1->E1_VALOR+SE1->E1_SDACRES-SE1->E1_SDDECRE
						nMoedaTit := SE1->E1_MOEDA

						nMoeda    := ((nMoeda+1.00)-1.00)
						nMoedaTit := ((nMoedaTit+1.00)-1.00)

						aResult := TCSPEXEC( xProcedures(cProcedure), cxFilial,;
						cPrefixo,                cNumero,;
						cParcela,                cTipo,;
						cNatureza,               cCart,;
						cCliFor,                 nMoeda,;
						DTOS(dData),             DTOS(dDataBaixa),;
						cLoja,                   DTOS(dDataBase),;
						cFilAnt,                 '',;
						nSaldo,                  nMoedaTit, cTipoData)

						nSaldo := aResult[1]
						// Zera o Saldo devido problema de arredondamento nos juros, ou seja, o valor dos juros que eh gravado com
						// 2 casas decimais, gera diferena na recomposicao do saldo no titulo
						// Exemplo: Titulo com valor de 24.450, com E1_PORCJUR de 0.13 e tres dias de atraso, grava em E5_JUROS o valor
						// de 95.36, sendo que o valor dos juros seria 95.355
						// Movimentacao no SE5:
						//	      Baixa	Juros	       Saldo
						//		 		            24.450,00
						//-------------------------------
						//		4.001,04	95,36 	20.544,32 3 dias apos vencto.
						//		2.100,95		      18.443,37 mesma data
						//		3.474,23		      14.969,14 mesma data
						//		6.000,00		       8.969,14 5 dias apos vencto
						//		5.060,00		       3.909,14 10 dias apos vencto
						//		3.919,29	10,16	        0,01 12 dias apos vencto
						If Empty(SE1->E1_SALDO) .And. Abs(nSaldo) <= 0.009
							nSaldo := 0
						Endif
					Else
						nSaldo	:= xSaldoTit( SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_NATUREZ, 'R', SE1->E1_CLIENTE, 1, ,MV_PAR03,SE1->E1_LOJA,,Nil,1)
					Endif

					// Final da Funcao SaldoTIT()
					If nSaldo > 0
						aVlrAt	:= {}
						aVlrBM1	:= {}
						nVlrBM1	:= 0

						/*
						CLASSIFICACAO DAS CATEGORIAS CONFORME DIVISAO ABAIXO
						+-----------------------------------------------------------+-----------------------------------------------------------+
						|									Contraprestacao Pecuniaria/Premios a Receber                                        |
						|									Mensalidades/Faturas/Seguros a Receber												|
						+-----------------------------------------------------------+-----------------------------------------------------------+
						|Planos Individuais/Familiares Mensalidades (Pess. Fisica)	|	Planos Coletivos Faturas (Pessoa Juridica)				|
						+---------------------------+-------------------------------+-------------------------------+---------------------------+
						|2-Preco Pre-estabelecido	| 3-Preço Pos-estabelecido		|	4- Preco Pre-estabelecido	| 5- Preco Pos-estabelecido	|
						+-----------------------------------------------------------+-----------------------------------------------------------+

						+-----------------------------------------------------------------------------------------------------------------------+
						|6-Convenios a Receber / Outras                                        													|
						+-----------------------------------------------------------------------------------------------------------------------+
						+-----------------------------------------------------------------------------------------------------------------------+
						|7-Créditos de Operações de Administração de Benefícios		            												|
						+-----------------------------------------------------------------------------------------------------------------------+
						+-----------------------------------------------------------------------------------------------------------------------+
						|8-Participacao dos beneficiarios em eventos / sinistros                      											|
						+-----------------------------------------------------------------------------------------------------------------------+
						+-----------------------------------------------------------------------------------------------------------------------+
						|9-Creditos de Operadoras	                                        													|
						+-----------------------------------------------------------------------------------------------------------------------+
						+-----------------------------------------------------------------------------------------------------------------------+
						|10-Outros Creditos de Operacoes com Planos                                        										|
						+-----------------------------------------------------------------------------------------------------------------------+
						+-----------------------------------------------------------------------------------------------------------------------+
						|11-Outros Creditos Nao Relacionados com Planos                                        									|
						+-----------------------------------------------------------------------------------------------------------------------+
						*/

						// 11- Outros Creditos nao Relacionados com Planos
						// E1_ORIGEM sem preenchimento em compras de procedimentos pagas no ato via PLS
						If !Subs(TRBATV->E1_ORIGEM,1,3) $ 'PLS' .and. !Empty(TRBATV->E1_ORIGEM)
							nCateg	:= 11
							aAdd( aVlrAt, { nCateg, nSaldo } )
							nVlrBM1	+= nSaldo

						Else

							If BM1->(dbSeek(xFilial('BM1')+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO),.F.))

								cTitulo := SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)
								While !BM1->(Eof()) .and. BM1->(BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT) == cTitulo

									If !(BM1->BM1_TIPO == '1')
										BM1->(dbSkip())
										Loop
									EndIf
									nVlrBM1	+= BM1->BM1_VALOR

									// Mensalidade / Opcionais / Cartao / Taxa Inscricao
									If AllTrim(BM1->BM1_CODTIP) $ '101,103,107,110,118,102,133,146'

										BI3->(dbSeek(xFilial('BI3')+PLSINTPAD()+BM1->BM1_CODEVE))
										// Preco Pre-Estabelecido
										If BI3->BI3_MODPAG == '1'
											// 2- Preco Pre-estabelecido - Plano Familiar
											If !Empty(BM1->BM1_MATUSU) .and. Empty(BM1->(BM1_CONEMP+BM1_VERCON+BM1_SUBCON+BM1_VERSUB))
												nCateg	:= 2
												// 4- Preco Pre-estabelecido - Plano Coletivo
											Else
												nCateg	:= 4
											EndIf
											// Preco Pos-Estabelecido
										Else
											// 3- Preco Pos-estabelecido - Plano Familiar
											If !Empty(BM1->BM1_MATUSU) .and. Empty(BM1->(BM1_CONEMP+BM1_VERCON+BM1_SUBCON+BM1_VERSUB))
												nCateg	:= 3
												// 5- Preco Pos-estabelecido - Plano Coletivo
											Else
												nCateg	:= 5
											EndIf
										EndIf

										// 6- Convenios a Receber / Outras
									ElseIf AllTrim(BM1->BM1_CODTIP) $ ''
										nCateg	:= 6
										// 7- Taxa de administracao de Planos
									ElseIf AllTrim(BM1->BM1_CODTIP) $ cCod2
										nCateg	:= 7
										// 8- Participacao dos beneficiarios em eventos / sinistros
									ElseIf AllTrim(BM1->BM1_CODTIP) $ cCod1
										nCateg	:= 8
										// 10- Outros Creditos de Operacoes com Planos
									ElseIf AllTrim(BM1->BM1_CODTIP) $ '111,113,128,129,130,131,132,135,136,180'  .or. Subs(BM1->BM1_CODTIP,1,1) = '9'
										nCateg	:= 10

										// 9- Creditos de Operadoras
									ElseIf 1==2
										nCateg	:= 9
										// Se nao achou, classifica em 10- Outros Creditos de Operacoes com Planos
									Else
										nCateg	:= 10
										If  PLSALIASEX("BB1") .and. SIX->(dbSeek("BB11",.F.))
											cLog	:= 'Cliente '+TRBATV->E1_CLIENTE+'/'+TRBATV->E1_LOJA+'- Composicao do Titulo'+TRBATV->E1_PREFIXO+'-'
											cLog	+= TRBATV->E1_NUM+'-'+TRBATV->E1_PARCELA+'-'+TRBATV->E1_TIPO+' com erro na classificacao. Verifique.'
											PlGrvlog(cLog, 'DIOPS-IDSLD-A')
										EndIf
									EndIf

									nPos := Ascan( aVlrAt, { |x| x[1] == nCateg } )
									If nPos > 0
										aVlrAt[nPos,2] += BM1->BM1_VALOR
									Else
										aAdd(aVlrAt, { nCateg, BM1->BM1_VALOR } )
									EndIf

									BM1->(dbSkip())
								EndDo

							Else
								nCateg	:= 10
								If  PLSALIASEX("BB1") .and. SIX->(dbSeek("BB11",.F.))
									cLog	:= 'Cliente '+TRBATV->E1_CLIENTE+'/'+TRBATV->E1_LOJA+'- Composicao do Titulo'+TRBATV->E1_PREFIXO+'-'
									cLog	+= TRBATV->E1_NUM+'-'+TRBATV->E1_PARCELA+'-'+TRBATV->E1_TIPO+' nao encontrado. Verifique.'
									PlGrvlog(cLog, 'DIOPS-IDSLD-A')
								EndIf
								aAdd( aVlrAt, { nCateg, nSaldo } )
								nVlrBM1	+= nSaldo

							EndIf

						EndIf

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Ponto de entrada para regra especifica do usuario na ³
						//³classificacao do Ativo no DIOPS                      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If  ExistBlock("PLDIOP02")
							aVlrAt := ExecBlock("PLDIOP02",.F.,.F.,{TRBATV->REGNUM, TRBATV->(E1_CLIENTE+E1_LOJA), nCateg, aVlrAt } )
							If !Valtype('aVlrAt') == 'A'
								ConOut('Retorno invalido no ponto de entrada PLDIOP02, causando erro no valor do DIOPS.')
								aVlrAt	:= { 11, nSaldo }
								If  PLSALIASEX("BB1") .and. SIX->(dbSeek("BB11",.F.))
									cLog	:= 'Cliente '+TRBATV->E1_CLIENTE+'/'+TRBATV->E1_LOJA+'- Titulo'+TRBATV->E1_PREFIXO+'-'
									cLog	+= TRBATV->E1_NUM+'-'+TRBATV->E1_PARCELA+'-'+TRBATV->E1_TIPO+' - Retorno Invalido P.E. PLDIOP02. Verifique.'
									PlGrvlog(cLog, 'DIOPS-IDSLD-A')
								EndIf
							Else
								For nVez:= 1 to Len(aVlrAt)
									If aVlrAt[nVez,1] < 2 .or. aVlrAt[nVez,1] > 11
										aVlrAt[nVez,1] := 11
										If  PLSALIASEX("BB1") .and. SIX->(dbSeek("BB11",.F.))
											cLog	:= 'Cliente '+TRBATV->E1_CLIENTE+'/'+TRBATV->E1_LOJA+'- Titulo'+TRBATV->E1_PREFIXO+'-'
											cLog	+= TRBATV->E1_NUM+'-'+TRBATV->E1_PARCELA+'-'+TRBATV->E1_TIPO+' - Retorno Invalido P.E. PLDIOP02. Verifique.'
											PlGrvlog(cLog, 'DIOPS-IDSLD-A')
										EndIf
									EndIf
								Next
							EndIf
						Endif

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Analisa data de vencimento do titulo em relacao a    ³
						//³competencia emitida para classificar na linha correta³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nData	:= ( MV_PAR03 - IIf(MV_PAR08==1, SE1->E1_VENCTO, SE1->E1_VENCREA) )
						If nData <= 0
							nVenc	:= 1		// Se ainda não venceu
						ElseIf nData <= 30 .and. nData >= 1
							nVenc	:= 2		// Vencidos de 1 a 30 dias
						ElseIf nData <= 60 .and. nData >= 31
							nVenc	:= 3		// Vencidos de 31 a 60 dias
						ElseIf nData <= 90 .and. nData >= 61
							nVenc	:= 4		// Vencidos de 61 a 90 dias
						ElseIf nData >= 91.and. ndata <= 120
							nVenc	:= 6		// Vencidos de 91 a 120  dias
						ElseIf nData >= 121.and. nData <= 365
							nVenc	:= 7		// Vencidos a 121 a 365 dias
						ElseIf nData >= 365//.and. nData <= 365
							nVenc   := 5

						EndIf

						For nVez := 1 to Len(aVlrAt)
							aRetAtivo[ nVenc, aVlrAt[nVez,1] ] += ( ( aVlrAt[nVez,2] / nVlrBM1 ) * nSaldo )
						Next

					EndIf

					// Se deve atualizar o arquivo
					If MV_PAR15 == 1 .and. nHandle > 0
						cStr := Str(TRBATV->REGNUM,20,0)+';'+TRBATV->E1_FILIAL+';'+TRBATV->E1_VENCREA+';'+TRBATV->E1_CLIENTE+';'+TRBATV->E1_LOJA+';'+TRBATV->E1_PREFIXO+';'
						cStr += TRBATV->E1_NUM+';'+TRBATV->E1_PARCELA+';'+TRBATV->E1_TIPO+';'+Str(TRBATV->E1_VALOR,20,2)+';'+Str(nCateg,20,0)+';'+Str(nVenc,20,0)+';'+Str(nSaldo,20,2)
						FWrite(nHandle, cStr + CRLF)
					EndIf

					TRBATV->(dbSkip())
				EndDo

			Else
				If  PLSALIASEX("BB1") .and. SIX->(dbSeek("BB11",.F.))
					PlGrvlog('Codigo do cliente '+TRBATV->E1_CLIENTE+'/'+TRBATV->E1_LOJA+' nao encontrado. Verifique.', 'DIOPS-IDSLD-A')
				EndIf

				TRBATV->(dbSkip())
			EndIf
		EndDo
		TRBATV->(dbCloseArea())

		// Se optou por gerar o arquivo espelho
		If MV_PAR15 == 1 .and. nHandle > 0
			FClose(nHandle)
		EndIf

	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ ponto de entrada para manipular dados do Saldo de contas para geração do DIOPS
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if existBlock("PLSIDSALDO")
	aRet 			:= execBlock("PLSIDSALDO",.f.,.f.,{aRetPassivo,aRetAtivo})
	aRetPassivo 	:= aRet[1]
	aRetAtivo 		:= aRet[2]
endIf
Return({aRetPassivo,aRetAtivo})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSSolv  ³ Autor ³ Microsiga       	     ³ Data ³ 03.06.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna Margem de Solvencia DIOPS					       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSSolv(cCodInt,dDatsld)
Local nFor 		:= 0
Local aCPLPre 	:= {"311111","311121","311181","311191","311311","311321","311381","311391","311411","311421",;
					"311481","311491","311511","311521","311531","311541","311581","311591","311611","311621",;
				 	"311631","311641","311681","311691","311711","311721","311731","311781","311791","311811",;
				 	"311821","311831","311881","311891","311911","311921","311931","311951","311961","311971",;
				 	"311991"}
Local aCPLPos 	:= {"311112","311122","311182","311192","311312","311322","311382","311392","311412","311422",;
					"311482","311492","311512","311522","311532","311542","311582","311592","311612","311622",;
				 	"311632","311642","311682","311692","311712","311722","311732","311782","311792","311812",;
				 	"311822","311832","311882","311892","311912","311922","311932","311952","311962","311972",;
				 	"311992"}
Local aEILPre	:= {"411111","411121","411131","411141","411151","411161","411171","411181","411191","411211",;
					"411221","411231","411261","411271","411281","411291","411311","411361","411371","411381",;
					"411391","411411","411461","411471","411481","411491","411511","411521","411531","411541",;
					"411551","411561","411571","411581","411591","411611","411621","411631","411661","411671",;
					"411681","411691","411711","411761","411771","411781","411791","411811","411861","411871",;
					"411881","411891","412111","412112","412121","412131","412141","412151","412161","412171",;
					"412181","412191","412211","412221","412231","412261","412271","412281","412291","412311",;
					"412321","412331","412341","412351","412361","412371","412381","412391","412411","412421",;
					"412431","412461","412471","412481","412491","412511","412521","412531","412541","412551",;
					"412561","412571","412581","412591","412611","412621","412631","412661","412671","412681",;
					"412691","412711","412721","412731","412741","412751","412761","412771","412781","412791",;
					"412811","412821","412831","412861","412871","412881","412891","413111","413171","413181",;
					"413191","413211","413271","413281","413291","413811","413891","413911","413991"}
Local aEILPos	:= {"411112","411122","411132","411142","411152","411162","411172","411182","411192","411212",;
					"411222","411232","411262","411272","411282","411292","411312","411362","411372","411382",;
					"411392","411412","411462","411472","411482","411492","411512","411522","411532","411542",;
					"411552","411562","411572","411582","411592","411612","411622","411632","411662","411672",;
					"411682","411692","411712","411762","411772","411782","411792","411812","411862","411872",;
					"411882","411892","412112","412112","412122","412132","412142","412152","412162","412172",;
					"412182","412192","412212","412222","412232","412262","412272","412282","412292","412312",;
					"412322","412332","412342","412352","412362","412372","412382","412392","412412","412422",;
					"412432","412462","412472","412482","412492","412512","412522","412532","412542","412552",;
					"412562","412572","412582","412592","412612","412622","412632","412662","412672","412682",;
					"412692","412712","412722","412732","412742","412752","412762","412772","412782","412792",;
					"412812","412822","412832","412862","412872","412882","412892","413112","413172","413182",;
					"413192","413212","413272","413282","413292","413812","413892","413912","413992"}
Local nSoma 	:= 0
DEFAULT dDatsld	:= dDataBase
DEFAULT cCodInt := ""

For nFor := 1 to Len(aCPLPre)
	nSoma += SaldoConta(aCPLPre[nFor],dDatsld,"01")
Next
aCPLPre := nSoma

nSoma := 0
For nFor := 1 to Len(aCPLPos)
	nSoma += SaldoConta(aCPLPos[nFor],dDatsld,"01")
Next
aCPLPos := nSoma

nSoma := 0
For nFor := 1 to Len(aEILPre)
	nSoma += SaldoConta(aEILPre[nFor],dDatsld,"01")
Next
aEILPre := nSoma

nSoma := 0
For nFor := 1 to Len(aEILPos)
	nSoma += SaldoConta(aEILPos[nFor],dDatsld,"01")
Next
aEILPos := nSoma

Return({aCPLPre,aCPLPos,aEILPre,aEILPos})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSTrbDiop ³ Autor ³ Microsiga     	     ³ Data ³ 03.06.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna Alias de trabalho DIOPS					       	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSTrbDiop(cTipo,cCodInt)
Local cSQL 		:= ""
Local aStru		:= {}
Local cArqTemp	:= ""
DEFAULT cTipo	:= ""
DEFAULT cCodInt := ""

If cTipo = "1"
	cSQL := "SELECT SUM(B07_VLRPAR) VLRPAR FROM "+RetSQLName("B07")+" "
Else
	cSQL := "SELECT B07_NUMDOC NUMDOC, B07_VLRPAR VLRPAR FROM "+RetSQLName("B07")+" "
EndIf
cSQL += "WHERE B07_FILIAL = '"+xFilial("B07")+"' AND "
cSQL += "B07_CODINT = '"+cCodInt+"' AND "
cSQL += "B07_TIPO = '3' AND D_E_L_E_T_ = ' '"

cSQL := ChangeQuery(cSQL)

If Select("TRB") > 0
	TRB->(dbCloseArea())
EndIf

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRB",.F.,.T.)

dbSelectArea("TRB")
TRB->(dbGoTop())

// Caso a query não retorne valor preencho as tags com valor DEFAULT
If TRB->(Eof())  // .And. cTipo == "2"

	TRB->(dbCloseArea())

	aadd(aStru,{"Chave" ,"C",001,0})
	aadd(aStru,{"NUMDOC","C",014,0})
	aadd(aStru,{"VLRPAR","N",013,0})

	cArqTemp := CriaTrab( aStru, .T. )
	DbUseArea(.T.,,cArqTemp,"TRB",.T.)
	TRB->(DbCreateInd(cArqTemp, "Chave",{|| Chave }))
	DbSelectArea("TRB")
	TRB->(DbSetorder(1))
	TRB->(RecLock("TRB",.T.))
		TRB->NUMDOC := "00000000000000"
		TRB->VLRPAR := 0
	TRB->(MsUnlock())

EndIF

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³MaskDiops ³ Autor ³ Microsiga     	     ³ Data ³ 03.06.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna o Valor com a mascara definida pela ANS     	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaskDiops(cVlr)
Local cVlrInt	:= ""
Local cVlrDec	:= ""
Local lNegat    := .F.
DEFAULT cVlr 	:= 0

cVlr 	:= AllTrim(cVlr)
//cVlr    := Val(cVlr)

If Val(cVlr) < 0
	cVlr:=Alltrim(Str(Val(cVlr)*(-1)))
	lNegat := .T.
Endif

cVlrInt := AllTrim(Str(Int(Val(cVlr))))


If cVlrInt == cVlr
	cVlr += ".0"
Else
	cVlrDec := Substr(cVlr,Len(cVlrInt)+2,2)
	If SubStr(cVlrDec,2,1) == "0"
		cVlr := cVlrInt +"."+ Substr(cVlrDec,1,1)
	Else
		cVlr := cVlrInt +"."+ cVlrDec
	EndIf
EndIf

If lNegat
	cVlr:= Val(cVlr)
	cVlr:= cVlr*(-1)
	cVlr:= Alltrim(Str(cVlr))
Endif
Return(cVlr)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLGRVLOG  ºAutor  ³Microsiga           º Data ³  28/01/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava log contabil                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Protheus 10                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlGrvlog(cMsg,cTpLog)

Local cLog, cLog1
Default cMsg	:= ''
Default cTpLog	:= ''
If !Empty(cMsg) .and. !Empty(cTpLog)
	cLog	:= Subs(cTpLog+'|'+cMsg,001,254)
	cLog1	:= Subs(cTpLog+'|'+cMsg,255,254)

	RecLock('BB1',.T.)
	BB1->BB1_FILIAL	:= xFilial('BB1')
	BB1->BB1_DATA	:= Date()
	BB1->BB1_HORA	:= Subs(AllTrim(Time()),1,8)
	BB1->BB1_LOG	:= cLog
	BB1->BB1_LOG1	:= cLog1
	msUnlock()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLGRVLGB  ºAutor  ³Microsiga           º Data ³  13/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava log contabil                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Protheus 10                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlGrvlgB(cMsg,cTpLog)

Local cLog, cLog1
Default cMsg	:= ''
Default cTpLog	:= ''
If !Empty(cMsg) .and. !Empty(cTpLog)
	cLog	:= Subs(cTpLog+'|'+cMsg,001,254)
	cLog1	:= Subs(cTpLog+'|'+cMsg,255,254)
	RecLock('BAD',.T.)
	BAD->BAD_FILIAL	:= xFilial('BAD')
	BAD->BAD_DATA	:= Date()
	BAD->BAD_HORA	:= Subs(AllTrim(Time()),1,8)
	BAD->BAD_LOG	:= cLog
	BAD->BAD_LOG1	:= cLog1
	msUnlock()
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLRELRDA  ºAutor  ³Alexander Santos    º Data ³  20/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna rda por tipo (BAU_TIPRE)							   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLRDATP()
LOCAL cSql	:= ""
LOCAL cTpPre:= GetNewPar("MV_PLSTPPR","HOS")
LOCAL aRet	:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega as especialidades do corpo clinico								   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := " SELECT BAU_CODIGO,BAU_CPFCGC,BAU_NOME,BAU_CNES,BAU_CODBB0, BAU_CODOPE"
cSql += "   FROM "+BAU->( RetSQLName("BAU") )
cSql += "  WHERE BAU_FILIAL = '"+xFilial("BAU")+"' "
cSql += "    AND BAU_CODBLO = '"+Space( TamSx3("BAU_CODBLO")[1] )+"' "
cSql += "    AND BAU_TIPPRE IN('"+cTpPre+"') "
cSql += "	 AND D_E_L_E_T_ = ' ' "
PLSQuery(cSql,"TRBBAU")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta matriz de retorno												   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !TRBBAU->( Eof() )
	AaDd( aRet,{TRBBAU->BAU_CODIGO,TRBBAU->BAU_NOME,TRBBAU->BAU_CPFCGC,TRBBAU->BAU_CNES,TRBBAU->BAU_CODBB0,Iif( Empty(TRBBAU->BAU_CODOPE),PlsIntPad(),TRBBAU->BAU_CODOPE) } )
	TRBBAU->( DbSkip() )
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fechamento da area de trabalho										   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBBAU->( DbCloseArea() )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSCARBD6  ³ Autor ³ Alexander Santos     ³ Data ³ 14.03.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Carrega dados do bd6											 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSCARBD6(cNumPeg)
LOCAL lFindBD7	:= .F.
LOCAL aMatBd6 	:= {}
LOCAL aUnMed  	:= PLSXBKC()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega dados do bd6													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BD7->( DbSetOrder(1) ) //BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN + BD7_CODUNM + BD7_NLANC
BD6->( DbSetOrder(6) ) //BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_CODPAD + BD6_CODPRO
BD6->( MsSeek(xFilial("BD6")+cNumPeg+"2") )
While !BD6->( Eof() ) .And. xFilial("BD6")+cNumPeg+"2" == xFilial("BD6")+BD6->( BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Procura participacao disponiviel										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lFindBD7 := .F.
	BD7->( MsSeek( xFilial("BD7")+cNumPeg+"2"+BD6->BD6_SEQUEN ) )
	While !BD7->( Eof() ) .And. xFilial("BD7")+cNumPeg+"2"+BD7->BD7_SEQUEN == xFilial("BD6")+cNumPeg+"2"+BD6->BD6_SEQUEN

	    If ( Empty(BD7->BD7_CODTPA) .Or. ( BD7->(FieldPos("BD7_SALDO")) > 0 .And. BD7->BD7_SALDO > 0) ) .And. Ascan( aUnMed,{ |x| AllTrim(x[2]) == AllTrim(BD7->BD7_CODUNM) } ) > 0
			lFindBD7 := .T.
			Exit
		EndIf 

	BD7->( DbSkip() )
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se existir participacao													 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFindBD7
		AaDd(aMatBd6,{"",BD6->BD6_SEQUEN,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_QTDPRO,;
						BD6->BD6_ORIMOV,BD6->BD6_PROCCI,BD6->( Recno() ),BD6->BD6_DENREG,;
		      			BD6->BD6_FADENT,BD6->BD6_DATPRO })
	EndIf

BD6->( DbSkip() )
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return aMatBd6
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSXBKC    ³ Autor ³ Alexander			³ Data ³ 08.11.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Carga inicial de dados					                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSXBKC()
LOCAL nFor
LOCAL nAux
LOCAL aUnidades := {}
LOCAL aLista    := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quando for importacao Xml, carrega tambem, Taxas e Diarias				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If IsInCallStack("PLSA973")
	aUnidades := { {"AUX","AUR"},{"HM ","HMR","PPM","RCC","CIR"},{"PA ","PAP","PAR"},{"DOP,CRR,INC"},{"VDI","VTX","COP"} }
Else
	aUnidades := { {"AUX","AUR"},{"HM ","HMR","PPM","RCC","CIR"},{"PA ","PAP","PAR"},{"DOP,CRR,INC"} }
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ For																		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BKC->(DbSetOrder(1)) //BKC_FILIAL+BKC_CODIGO+BKC_CODOPE+BKC_CODPAR
For nFor := 1 To Len(aUnidades)
    For nAux := 1 To Len(aUnidades[nFor])
        If BKC->(DbSeek(xFilial("BKC")+aUnidades[nFor,nAux]+PLSINTPAD()))
           While ! BKC->(Eof()) .And. BKC->(BKC_FILIAL+BKC_CODIGO+BKC_CODOPE) == xFilial("BKC")+aUnidades[nFor,nAux]+PLSINTPAD()
                 AaDd(aLista,{ AllTrim(BKC->BKC_CODIGO)+AllTrim(BKC->BKC_CODPAR),AllTrim(BKC->BKC_CODIGO) } )
           BKC->(DbSkip())
           Enddo
        Endif
    Next
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aLista)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSNEGCOM  ³ Autor ³ Alexander			³ Data ³ 24.08.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Exclui composicao do procedimento (posibilita negar parte   ³±±
±±³ 		  ³ da composicao do procedimento)								³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSNEGCOM(cSequen,cCodPad,cCodPro,cStatus,dDatPro,nOpc,cChave,lVisItens,cCodRda,cCodEsp,cCodLocal,cMatrUs,cAlias,lTela,lBD7)
LOCAL nPos,nPos2	:= 0
LOCAL nY			:= 0
LOCAL nI			:= 0
LOCAL bString		:= ""
LOCAL cCodpla       := ""
LOCAL cTipPre       := ""
LOCAL aComEve		:= {}
LOCAL aVetTab 		:= {}
LOCAL aMatCol		:= {}
LOCAL aMatLin  		:= {}
LOCAL aRet			:= {}
LOCAL oGEN			:= NIL
LOCAL nLinSelect	:= 0
DEFAULT nOpc		:= K_Incluir
DEFAULT cChave		:= ""
DEFAULT lVisItens	:= .F.// Somente Visual
DEFAULT cCodRda     := ""
DEFAULT cCodEsp     := ""
DEFAULT cCodLocal   := ""
DEFAULT cMatrUs   	:= ""
DEFAULT cAlias		:= ""
DEFAULT lTela		:= .T.
DEFAULT lBD7		:= .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Colunas																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AaDd(aMatCol,{STR0068,'@!',80})//"Participação"
AaDd(aMatCol,{STR0065,'@!',30})//'Unidade'
AaDd(aMatCol,{STR0066,'@!',40})//"Descrição"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o procedimento foi autorizado								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cStatus == '0'
	lVisItens := .T.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Devolve a composicao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aComEve	:= PLSRETCP( cMatrUs,cCodRda,cCodPad,cCodPro,dDatPro,Subs(cMatrUs,1,4),cCodLocal,cCodEsp)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se tem composicao												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aComEve) == 0 .And. lTela
	Aviso( 	STR0063,;//"Procedimento"
			STR0064,;//"Não é possivel mostrar a composição do procedimento informado."
			{ "Ok" }, 2 )
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta matriz de linhas conforme as colunas								 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nY:= 1 To Len(aComEve)
		bString := "AaDd(aMatLin,{"
		bString += "'" + AllTrim(Posicione("BWT",1,xFilial("BWT") + Subs(cMatrUs,1,4) + aComEve[nY,16],"BWT_CODEDI")) + " - " + AllTrim(BWT->BWT_DESCRI) + "',"

		For nI:=1 To Len(aMatCol)

			Do Case
				Case ValType(aComEve[nY,nI])=='N'
					bString += "'" + AllTrim( Str(aComEve[nY,nI]) ) + "',"
				Case ValType(aComEve[nY,nI])=='D'
					bString += "'" + DToS(aComEve[nY,nI]) + "',"
				OtherWise
					bString += "'" + OemToAnsi( aComEve[nY,nI] ) + "',"
			EndCase
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Descricao apos coluna selecionada										 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nI == 1
				bString += "'" + OemToAnsi( Posicione("BD3",1,xFilial("BD3")+aComEve[nY,nI],"BD3_DESCRI") ) + "',"
				nI++
			EndIf
		Next
		bString := "{||" + bString + ".F.}) }"
		Eval( &bString )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona os itens marcados anteriormente							 	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(__aMatCom) > 0
			If (nPos := Ascan(__aMatCom,{|x| x[1] == cSequen+cCodPad+cCodPro}) ) > 0

				If (nPos2 := Ascan( __aMatCom[nPos,2],{|x| x[2] + AllTrim( Left( x[1], At('-',x[1]) -1) ) == aMatLin[Len(aMatLin),2] + AllTrim(Left(aMatLin[Len(aMatLin),1],At('-',aMatLin[Len(aMatLin),1])-1)) } ) ) > 0
					aMatLin[ Len(aMatLin),Len( aMatLin[Len(aMatLin)] ) ] := __aMatCom[nPos,2,nPos2,Len(__aMatCom[nPos,2,nPos2])]
				EndIf
			EndIf
		ElseIf !Empty(cAlias) .And. (cAlias)->( FieldPos(cAlias+"_COMPAR") ) > 0 .And. Type(cAlias+"_COMPAR") <> "U"

			If !Empty( M->&(cAlias+"_COMPAR") )
				oGEN := PLSCONTR():New()
				aRet := oGEN:Split(',', M->&( cAlias+"_COMPAR" ) )
				oGEN:Destroy()

				If Ascan( aRet,{|x| StrTran(x,'-','') == aMatLin[Len(aMatLin),2] + AllTrim(Left(aMatLin[Len(aMatLin),1],At('-',aMatLin[Len(aMatLin),1])-1)) } ) == 0
					aMatLin[ Len(aMatLin),Len( aMatLin[Len(aMatLin)] ) ] := .T.
				EndIf

			EndIf
		EndIf
	Next
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra a composicao														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (!Empty(cChave) .And.  nOpc != K_Incluir) .Or. ( lBD7 .And. !Empty(cChave) )

	BD7->( DbSetOrder(1) ) //BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN + BD7_CODUNM + BD7_NLANC
	If BD7->( MsSeek( cChave ) )

		aMatLin := {}

		While !BD7->( Eof() ) .And. cChave == BD7->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN)
			AaDd(aMatLin,{BD7->BD7_CODTPA + " - " + OemToAnsi( AllTrim(Posicione("BWT",1,xFilial("BWT")+ Subs(cMatrUs,1,4) + BD7->BD7_CODTPA,"BWT_DESCRI") ) ) ,BD7->BD7_CODUNM,OemToAnsi( AllTrim(Posicione("BD3",1,xFilial("BD3")+BD7->BD7_CODUNM,"BD3_DESCRI")) ), (BD7->BD7_BLOPAG == '1') })
		BD7->( DbSkip() )
		EndDo
	Else
		If ( nPos := Ascan(__aMatCom,{|x| x[1] == cSequen+cCodPad+cCodPro} ) ) > 0

			aMatLin := {}

			For nI:=1 To Len(__aMatCom[nPos,2])
				If !__aMatCom[nPos,2,nI,Len(__aMatCom[nPos,2,nI])]
					AaDd(aMatLin,{__aMatCom[nPos,2,nI,1],__aMatCom[nPos,2,nI,2],__aMatCom[nPos,2,nI,3],.F.})
				EndIf
			Next
		EndIf
    EndIf

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta tela																 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aMatLin) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta tela e pega o retorno da composicao								 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTela
		PLSSELOPT(STR0061,STR0062,aMatLin,aMatCol,nOpc,.T.,NIL,lVisItens,,,,,,@nLinSelect) //"Composição do procedimento" //"Marca e Desmarca todos"
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta matriz para envio da composicao									 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( nPos := Ascan(__aMatCom,{|x| x[1] == cSequen+cCodPad+cCodPro} ) ) == 0
		AaDd(__aMatCom,{ cSequen+cCodPad+cCodPro, aMatLin } )
	Else
		__aMatCom[nPos,2] := aMatLin
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se foi informado o alias de gravacao e o campo existe grava a composicao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cAlias) .And. (cAlias)->( FieldPos(cAlias+"_COMPAR") ) > 0 .And. Type(cAlias+"_COMPAR") <> "U"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Monta composicao autorizada
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
    cComPar := ""
	For nI:=1 To Len(aMatLin)
		If !aMatLin[nI,5] .and. nI == nLinSelect
			cComPar += aMatLin[nI,2] + "-" + AllTrim(Left(aMatLin[nI,1],At('-',aMatLin[nI,1])-1))+","
		EndIf
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ alimenta o M para gravacao
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

	If !Empty(M->&(cAlias+"_COMPAR"))
		If MsgYesNo(STR0084) //"Existem participações negadas já inclusas, deseja incluir este selecionado aos demais."
			M->&(cAlias+"_COMPAR") := Alltrim(M->&(cAlias+"_COMPAR"))+","+Left(cComPar,Len(cComPar)-1)
		Else
			M->&(cAlias+"_COMPAR") := Left(cComPar,Len(cComPar)-1)
		EndIf
	Else
		M->&(cAlias+"_COMPAR") := Left(cComPar,Len(cComPar)-1)
	Endif


EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( __aMatCom )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSSELOPT  ³ Autor ³ Alexander         ³ Data ³ 24.08.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Mostra linhas com possibilidade de selecionar itens		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSSELOPT(cTexTit,cTexChk,aMatLin,aMatCol,nOpc,lChkQt,lMosMt,lVisItens,oDlgTB,nLinI,nColI,nLinF,nColF,nLinSelect)
LOCAL nI		 := 0
LOCAL nOpca      := 0
LOCAL nPosChk	 := 0
LOCAL cTipoPes	 := ""
LOCAL cChave	 := space(100)
LOCAL bCol		 := ""
LOCAL bOK        := {|| lOk :=.t.,oDlgTB:end(),nLinSelect	:=oObjGrid:nAt }
LOCAL bCancel    := {|| lOk :=.f.,oDlgTB:end()}
LOCAL lOk		 := .f.
LOCAL lCheck	 := .f.
LOCAL lPes		 := .f.
LOCAL lDlg		 := .f.
LOCAL aPesOrd  	 := {}
LOCAL oPes		 := nil
LOCAL oCheck	 := nil
LOCAL oObjGrid	 := nil
DEFAULT oDlgTB	 := nil
DEFAULT nLinI	 := 0
DEFAULT nColI	 := 0
DEFAULT nLinF	 := 0
DEFAULT nColF	 := 0
DEFAULT cTexTit  := STR0059	//"Titulo"
DEFAULT cTexChk	 := STR0060	//"Marca e Desmarca todos"
DEFAULT lMosMt	 := .f.
DEFAULT lChkQt	 := .f.
DEFAULT lVisItens:= .f. 	//Somente Visual
DEFAULT nLinSelect:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ para nao abrir a tela varias vezes quando for k_incluir
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
inclui := .f.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ verifica se foi definido na matriz de coluna itens para pesquisa
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if len(aMatCol[1])>=4
	for nI:=1 to len(aMatCol)
		 if aMatCol[nI,4]
			aadd(aPesOrd,aMatCol[nI,1])
			lPes := .t.
		endIf
	next
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Somente Visualizar os Itens
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if lVisItens
	lMosMt := .f.
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia controle a ultima posicao sempre deve ser um valor logico		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if len(aMatLin)>0
	nPosChk := len(aMatLin[1])
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a ultima posicao e um logico e aborta caso nao seja			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if valType(aMatLin[1,nPosChk]) <> 'L'
		msgAlert(STR0058) //"Matriz com conteudo de linhas não contem a ultima posição correta (valor logico)"
		return({})
	endIf
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³se a definicao de tela foi na propria funcao ou nao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if valType(oDlgTB) <> 'O'
	DEFINE MSDIALOG oDlgTB TITLE cTexTit FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault()
	nLinI := ndLinIni
	nColI := ndColIni
	nLinF := ndLinFin
	nColF := ndColFin
	lDlg  := .t.
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Marca/Desmarca															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lMosMt
	@ nLinI+10,nColI-iIf(lDlg,6,5) CHECKBOX oCheck VAR lCheck PROMPT cTexChk OF oDlgTB SIZE 100,8
	oCheck:bChange := {|| msAguarde( {|| PLSMD(aMatLin,lCheck) ,oObjGrid:Refresh() } ) }
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa generica														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lPes
	@ nLinI+7,140 COMBOBOX oTipoPes var cTipoPes ITEMS aPesOrd SIZE 070,010 OF oDlgTB PIXEL COLOR CLR_HBLUE
	@ nLinI+7,210 get oPes var cChave size 145,08 of oDlgTB pixel valid {|| PLSPE(oObjGrid,aMatLin,cChave,aMatCol,cTipoPes), cChave := space(100) }
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Tabelas
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
oObjGrid 			:= tcBrowse():new(nLinI+20-(iIf(lMosMt,0,7)),nColI-6,iIf(lDlg,nColF*3.5,nColF),iIf(lDlg,nLinF*4.8+(iIf(lMosMt,0,7)),nLinF),,,,oDlgTB,,,,,,,,,,,,.f.,,.t.,,.f.)
oObjGrid:lHScroll 	:= .t.
oObjGrid:lVScroll 	:= .t.

oObjGrid:addColumn(tcColumn():new(" ",Iif(lMosMt,{|| loadBitmap( GetResources(), Iif(aMatLin[oObjGrid:nAt,nPosChk],"LBOK","LBNO") ) },{||}),"@c",nil,nil,nil,010,.T.,.T.,nil,nil,nil,.T.,nil))

for nI:=1 to len(aMatCol)
	bCol :=  "{|| oObjGrid:addColumn(tcColumn():New(aMatCol["+allTrim(str(nI))+",1],{||OemToAnsi( aMatLin[oObjGrid:nAt,"+AllTrim(Str(nI))+"] )},+aMatCol["+AllTrim(Str(nI))+",2],nil,nil,nil,aMatCol["+AllTrim(Str(nI))+",3],.F.,.F.,nil,nil,nil,.F.,nil) ) }"
	eval( &bCol )
next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ atualiza browse
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PLSSELATU(oObjGrid,aMatLin)

if lMosMt
	oObjGrid:bLDblClick := {|| PLSCHKBOX(aMatLin,oObjGrid:nAt) }
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³se a definicao de tela foi na propria funcao ou nao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Len(aMatLin) == 0  //Caso nao tenha dados desabilita as funcionalidades do Obj para nao ocorrer errorlog
	oObjGrid:Disable()
EndIf
if lDlg
	ACTIVATE MSDIALOG oDlgTB CENTERED ON INIT enChoiceBar(oDlgTB,bOK,bCancel,.F.,{})
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Fim da funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(iIf(lDlg,lOk,oObjGrid))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCHKBOX ºAutor  ³Totvs			     º Data ³  21/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca e desmarca linha									  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function PLSCHKBOX(aMatLin,nLin)
LOCAL nPos := 0

If Len(aMatLin) == 0
	Return()
EndIf
nPos := len(aMatLin[1])
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ verifica se e registro valido para selecao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if aMatLin[nLin,nPos]
	aMatLin[nLin,nPos] := .f.
else
	aMatLin[nLin,nPos] := .t.
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(nil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSSELATU  ³ Autor ³ Alexander         ³ Data ³ 24.08.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza o browse										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSSELATU(oObjGrid,aMatLin)

oObjGrid:setArray(aMatLin)
oObjGrid:goTop()
oObjGrid:refresh()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Fim da funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(nil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSLIMSTA  ³ Autor ³ Alexander         ³ Data ³ 24.08.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Limpa matriz statica										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSLIMSTA(cChave)
DEFAULT cChave 	:= Space(100)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Zera matriz statica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Empty(cChave)
	__aMatCom := {}
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fim da funcao														   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSMD	  ³ Autor ³ Alexander         ³ Data ³ 24.08.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca campos selecionados								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSMD(aMat,lCheck)
LOCAL nI 	:= 0
LOCAL nTam	:= Iif( Len(aMat)>0 , Len(aMat[1]) ,0)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Marca linhas															   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 To Len(aMat)
    If aMat[nI,nTam] != lCheck
		aMat[nI,nTam] := lCheck
	EndIf
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fim da funcao														   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSPE	  ³ Autor ³ Alexander         ³ Data ³ 02.05.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa do Browse										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSPE(oObjGrid,aMatLin,cChave,aMatCol,cTipoPes)
LOCAL nPos 		:= 0
LOCAL nPesCol 	:= ascan(aMatCol,{|x| x[1] == cTipoPes})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Marca os itens ja selecionados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if (nPos := ascan(aMatLin,{|x| upper(allTrim(x[nPesCol])) == upper(allTrim(cChave))}))>0
	aMatLin[nPos,len(aMatLin[nPos])] := .t.

	oObjGrid:nAt := nPos
	oObjGrid:refresh()
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Fim da funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSGrauUM  ³ Autor ³ Alexander         ³ Data ³ 24.08.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca campos selecionados								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSGrauUM(cCdPadP,cCodPro,cCodigo,cDatPro,cTipo)
LOCAL aArea 	:= GetArea()
LOCAL lRet		:= .F.
LOCAL cRet		:= ""
LOCAL aVetTab 	:= {}
LOCAL cCodTab	:= ""
DEFAULT cCdPadP	:= ""
DEFAULT cCodPro := ""
DEFAULT cCodigo := ""
DEFAULT cTipo	:= ""

//cTipo == "1" - Informa BD4_CODTPA e retorna BD4_CODIGO
//cTipo == "2" - Informa BD4_CODIGO e retorna BD4_CODTPA

aVetTab := PLSRETTAB(cCdPadP,cCodPro,cDatPro,PLSINTPAD(),"","","","")

If aVetTab[1]
	cCodTab := aVetTab[3]
EndIf

If cTipo == "1"
	BD4->(dbSetOrder(3)) //BD4_FILIAL + BD4_CODTAB + BD4_CDPADP + BD4_CODPRO + BD4_CODTPA
	If BD4->(dbSeek(xFilial("BD4")+PLSINTPAD()+cCodTab+cCdPadP+cCodPro+cCodigo))
		cRet := BD4->BD4_CODIGO
		lRet := .T.
	EndIf
Else
	BD4->(dbSetOrder(1)) //BD4_FILIAL + BD4_CODTAB + BD4_CDPADP + BD4_CODPRO + BD4_CODIGO + DTOS(BD4_VIGINI)
	If BD4->(dbSeek(xFilial("BD4")+PLSINTPAD()+cCodTab+cCdPadP+cCodPro+cCodigo))
		cRet := BD4->BD4_CODTPA
		lRet := .T.
	EndIf
EndIf

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fim da funcao														   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return {lRet,cRet}
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSTXTSX3  ³ Autor ³ Totvs			  ³ Data ³ 20.02.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o texto do item do sx3							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSTXTSX3(cCampo,cConteudo)
LOCAL nPos	 := 0
LOCAL cTexto := ""
LOCAL aRet 	 := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Monta matriz com conteudo do sx3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aRet := RetSx3Box( X3CBox( Posicione('SX3',2,cCampo,'X3_CBOX') ),,,1 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Alimenta a estrutura
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Len(aRet) > 0
	If ( nPos := Ascan(aRet,{ |x| x[2] == cConteudo }) ) > 0
		cTexto := AllTrim(aRet[nPos,3])
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return OemtoAnsi(cTexto)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PLSHTML  ³ Autor ³ Totvs                 ³ Data ³ 08/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna um texto no formato html							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSHTML(cTexto,cTamanho,cColor,cType)
DEFAULT cTamanho := '4'
DEFAULT cColor   := 'black'
DEFAULT cType	 := 'Courier new'

cRet := '<font Style="font-size:'+cTamanho+'px; font-family:'+cType+'; color:'+cColor+'; font-weight: bold" >'+cTexto+'</font>'

Return cRet

Function B72Limpa()
M->B72_OBS := ""
Return .T.
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PLSAJUMAT³ Autor ³ Totvs                 ³ Data ³ 08/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta matriz de criticas na gravacao					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSAJUMAT(aCabCri,aDadCri,cCampo)
LOCAL nI		:=	1
LOCAL nPos		:= 0
LOCAL aMatAux 	:= {}
LOCAL cAlias	:= SubStr(cCampo,1,3)
LOCAL cCodGlo	:= ""
LOCAL cCodAux	:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Verifica matriz
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
For nI := 1 To Len(aDadCri)

	If !Empty( aDadCri[ nI,PLRETPOS( cCampo,aCabCri ) ] )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³Verifica se o campo existe
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If (nPos := PLRETPOS( cAlias + "_TIPO",aCabCri ) ) > 0

			cCodGlo := aDadCri[ nI,PLRETPOS( cAlias + "_CODGLO",aCabCri ) ]

			If cCodAux <> cCodGlo
				If Empty(cCodGlo)
					cCodGlo := cCodAux
				Else
					cCodAux := cCodGlo
				EndIf
			EndIf

			aDadCri[nI,nPos] := Posicione("BCT",1, xFilial("BCT") + PlsIntPad() + cCodGlo ,"BCT_TIPO")
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³Matriz ajustada
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		AaDd( aMatAux, aDadCri[nI] )
	EndIf

Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Ajusta a matriz
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aDadCri := aClone(aMatAux)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Fim da funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSRETCP  ºAutor  ³Totvs				 º Data ³  03/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a composicao de um procedimento					  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSRETCP(cMatrUs,cCodRda,cCodPad,cCodPro,dDatPro,cCodInt,cCodLocal,cCodEsp,lAneste)
LOCAL cCodPla := ""
LOCAL cTipPre := ""
LOCAL aVetTab := {}
LOCAL aComEve := {}
DEFAULT lAneste := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o produto do usuario											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cMatrUs)
	BA1->(DbSetOrder(2))//BA1_FILIAL, BA1_CODINT, BA1_CODEMP, BA1_MATRIC, BA1_TIPREG, BA1_DIGITO
	BA3->(DbSetOrder(1))//BA3_FILIAL, BA3_CODINT, BA3_CODEMP, BA3_MATRIC, BA3_CONEMP, BA3_VERCON, BA3_SUBCON, BA3_VERSUB
	If BA1->(MsSeek(xFilial("BA1")+cMatrUs)) .And. !Empty(BA1->BA1_CODPLA)
		cCodpla := BA1->BA1_CODPLA
	ElseIf BA3->(MsSeek(xFilial("BA3")+Substr(cMatrUs,1,14))).And. !Empty(BA3->BA3_CODPLA)
		cCodpla := BA3->BA3_CODPLA
    Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o Tipo do Prestador											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cCodRda)
	BAU->(DbSetOrder(1))//BAU_FILIAL, BAU_CODIGO
	If BAU->(MsSeek(xFilial("BAU")+cCodRda))
		cTipPre := BAU->BAU_TIPPRE
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabela																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cCodPro)
	aVetTab := PLSRETTAB(cCodPad,cCodPro,dDatPro,cCodInt,cCodRda,cCodEsp,"",cCodLocal,dDatPro,"1",cCodInt,cCodpla,,,,cTipPre)
	If aVetTab[1]
		aComEve	:= PLSCOMEVE(aVetTab[3],cCodPad,cCodPro,cCodInt,dDatPro,,,,,,,,,,lAneste)
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(aComEve)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCHKPAC ºAutor  ³Totvs				 º Data ³  03/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a tabela e se o procedimento principal esta no PAC º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSCHKPAC(cAliasIte,cCodRda,dDatPro)
LOCAL aArea 	 := GetArea()
LOCAL cCodPad	 := &( "M->"+cAliasIte+"_CODPAD" )
LOCAL cCodPro 	 := ""
LOCAL cCPAux	 := ""
LOCAL nPos		 := 0
LOCAL lExisPac 	 := .F.
LOCAL lRet		 := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Six
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
SIX->( DbSetOrder(1) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Checa se deve procurar no pacote
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If SIX->( MsSeek("BR88") )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Verifica se o procedimento informado e pacote
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BR8->( DbSetOrder(8) ) //BR8_FILIAL + BR8_CODPSA + BR8_TPPROC + BR8_CODPAD
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Antes de verificar se existe pacote
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	cCodPro := &("M->"+cAliasIte+"_CODPRO")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Nao faz a procura de pacote no reembolso e no honorario
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If !PLSRetAut()[1] $ "04,03"
		lRet := BR8->( MsSeek( xFilial("BR8") + cCodPro + '6' + AllTrim(cCodPad) ) )
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Verifica se o procedimento de pacotes esta na composicao de pacote
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Monta a composicao do pacote
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		aItensPac := PlRetPac(PLSINTPAD(),cCodRda,BR8->BR8_CODPAD,BR8->BR8_CODPSA,nil,dDatPro)

		If Len(aItensPac) > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Tabela do pacote
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			cCodPad := BR8->BR8_CODPAD
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Verfica qual procedimento deve ser inserido automaticamente
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			lExisPac := ( nPos := Ascan( aItensPac,{ |x| x[2] == BR8->BR8_CODPSA } ) ) > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Nao esta no pacote
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If lExisPac
				cCPAux := aItensPac[nPos,1]
			EndIf
		Else
			lRet := .F.
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Se nao achou procura na br8
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If !lRet .And. Empty(cCodPad)
		lRet := BR8->( MsSeek( xFilial("BR8") + cCodPro ) )
		If lRet
			cCodPad := IiF( !Empty(cCodPad) , cCodPad , BR8->BR8_CODPAD )
		EndIf
	EndIf

	If Empty(cCPAux)
		cCPAux := cCodPad
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Coloca o codpad no campo
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
EndIf

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cCPAux + AllTrim(cCodPro), cCodPad } )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSVLDINP ³ Autor ³ Totvs				³ Data ³ 11.04.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inclui procedimento nao relacionado no pacote			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function PLSVLDINP(__cTipo,cCodPP,oEncA,oBrwP,oBrwC,cAliasCab,cAliasIte,cAliasCri,aDadB43,aCabB43,aTrbB43)
LOCAL nI         := 1
LOCAL nPosII	 := 1
LOCAL nQtdCon  	 := 1
LOCAL nPosLinDel := 0
LOCAL nPosCodPad := 0
LOCAL nPosCodPro := 0
LOCAL cSequen	 := ""
LOCAL cCodPad  	 := ""
LOCAL cCodPro  	 := ""
LOCAL lNegProPac := .F.
LOCAL lExisBrw 	 := .F.
LOCAL aCodCri	 := {}

PRIVATE aGets
PRIVATE aTela

DEFAULT cAliasCab := "BE1"
DEFAULT cAliasIte := "BE2"
DEFAULT cAliasCri := "BEG"
DEFAULT cCodPP    := cPadPro
DEFAULT aDadB43	  := {}
DEFAULT aCabB43	  := {}
DEFAULT aTrbB43	  := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Posicao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
nPosLinDel := Len(oBrwP:aHeader)+1
nPosCodPad := Ascan( oBrwP:aHeader,{ |x| x[2] == cAliasIte+"_CODPAD"} )
nPosCodPro := Ascan( oBrwP:aHeader,{ |x| x[2] == cAliasIte+"_CODPRO"} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Tabela e o procedimento
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSequen := StrZero( Len(oBrwP:aCols)+1,3 )
cCodPad := Subs(cCodPP,1,2)
cCodPro := Subs(cCodPP,3,16)
cCodPro := cCodPro + Space( 16-Len(cCodPro) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica a tabela e se o procedimento principal esta no pacote
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
lExisBrw := ( nPosII := Ascan( oBrwP:aCols ,{ |x| x[nPosCodPro] == cCodPro .And. x[nPosCodPad] == cCodPad .And. !x[nPosLinDel] } ) ) > 0

If lExisBrw
	cSequen	:= oBrwP:FieldGet(cAliasIte+"_SEQUEN",nPosII)
EndIf

lNegProPac 	:= PLSCHKPRI(cSequen,cCodPad,cCodPro,cAliasIte,oBrwP,cAliasCri,oBrwC,&("M->"+cAliasCab+"_CODRDA"),&("M->" + cAliasCab + Iif(cAliasCab=="BE4","_DTDIGI","_DATPRO") ),&("M->"+cAliasCab+"_USUARI"),&("M->"+cAliasCab+"_CODESP"),&("M->"+cAliasCab+"_CODLOC") )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Ja existe no browse e deve ser negado pois o pacote foi informado depois
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If lNegProPac .And. lExisBrw
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Fica com .F. para nao checar novamente no 090aut
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	lNegProPac := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Sequencia e Procedimento
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	cCodPad := oBrwP:FieldGet(cAliasIte+"_CODPAD",nPosII)

	PLSPOSGLO(PLSINTPAD(),__aCdCri186[1],__aCdCri186[2],,"0")
	AaDd(aCodCri,{__aCdCri186[1],PLSBCTDESC(), cCodPad + "-" + cCodPro,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro} )

	// Alias e caminho da critica.
	PLSCOMPCRI(aCodCri,cAliasCri)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Ajusta procedimento ja autorizado
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	oBrwP:FieldPut(cAliasIte+"_STATUS","0",nPosII)
	oBrwP:FieldPut(cAliasIte+"_IMGSTA","DISABLE",nPosII)
	oBrwP:FieldPut(cAliasIte+"_AUDITO",BCT->BCT_AUDITO,nPosII)
	oBrwP:FieldPut(cAliasIte+"_NIVCRI","BLY",nPosII)
	oBrwP:FieldPut(cAliasIte+"_CHVNIV",cSequen+cCodPad+cCodPro,nPosII)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Critica o procedimento ja autorizado
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	PLSA090ACR(,,,aCodCri,oBrwC,cSequen,cAliasCri,oBrwP)

	oBrwP:lAtuSVCOL := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se for inclusao de pacote onde o procedimento e negado ajusta para .f. para nao considerar na 090aut
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
ElseIf lNegProPac .And. !lExisBrw .And. cCodPad <> M->&( cAliasIte+"_CODPAD" )
	lNegProPac := .F.

ElseIf lNegProPac .And. lExisBrw .And. cCodPad == M->&( cAliasIte+"_CODPAD" )
	lNegProPac := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se vai incluir procedimento nao composto no pacote
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
ElseIf !lNegProPac .And. !lExisBrw .And. cCodPad <> M->&( cAliasIte+"_CODPAD" )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Inclui a linha
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	aGets := aClone(oEncA:aGets)
	aTela := aClone(oEncA:aTela)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Procedimento
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	oBrwP:AddBlank()
	oBrwP:ForceRefresh(oBrwP)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Criticas
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	oBrwC:AddBlank()
	oBrwC:ForceRefresh(oBrwC)

	oBrwC:SetPos( Len(oBrwC:aCols) )
	oBrwP:SetPos( Len(oBrwP:aCols) )

	cSequen	:= oBrwP:FieldGet(cAliasIte+"_SEQUEN" )
	oBrwP:FieldPut(cAliasIte+"_SEQUEN",cSequen )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Se Ok
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BR8->( DbSetOrder(1) )
	BR8->( MsSeek( xFilial("BR8")+cCodPad+cCodPro ) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Valida o procedimento
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If cAliasCab <> "BE4"
		lRet := PLSA090Aut(cSequen,cCodPad,cCodPro,nQtdCon,"2",;
							cAliasIte,cAliasCab,cAliasCri,oBrwP,oBrwC,&("M->"+cAliasCab+"_CDPFRE"),nil,nil,nil,nil,nil,;
							nil,nil,nil,aDadB43,aCabB43,aTrbB43,NIL,If(__cTipo=="2","S","E"),;
							nil,nil,.F.)
	Else
		lRet := PLSA092Aut(cSequen,cCodPad,cCodPro,nQtdCon,"2",cAliasIte,cAliasCab,cAliasCri,,.F.)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Verficacao final
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Trigger
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		RunTrigger(1)
		SX7->( DbSetOrder(1) )
		If SX7->( MsSeek( cAliasIte+"_CODPRO" ) )

			While ! SX7->(Eof()) .And. SX7->X7_CAMPO == cAliasIte+"_CODPRO"

				If oBrwP:FieldPos(SX7->X7_CDOMIN) > 0 .And. Type("M->"+SX7->X7_CDOMIN) <> "U"
					oBrwP:FieldPut(SX7->X7_CDOMIN,&("M->"+SX7->X7_CDOMIN))
				EndIf

			SX7->( DbSkip() )
			EndDo
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Atualiza
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		oBrwP:Refresh()
		oBrwC:Atualiza()
		oBrwP:Atualiza()
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( lNegProPac )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCHKPRI ºAutor  ³Totvs				 º Data ³  03/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a tabela e se o procedimento principal esta no     º±±
±±º          ³pacote 													  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSCHKPRI(cSequen,cCodPad,cCodPro,cAliasIte,oBrwPro,cAliasCri,oBrwCri,cCodRda,dDatPro,cMatrUs,cCodEsp,cCodLocal)
LOCAL aArea   	  	:= GetArea()
LOCAL nPos		  	:= 0
LOCAL nPosII	  	:= 0
LOCAL nI		  	:= 1
LOCAL lRet 	  	  	:= .F.
LOCAL lExisPac	  	:= .F.
LOCAL lExisPacBrw  	:= .F.
LOCAL lParAut		:= .F.
LOCAL lNegProPac	:= .F.
LOCAL cComPar	  	:= ""
LOCAL cCodPadDig    := ""
LOCAL nPosLinDel  	:= Len(oBrwPro:aHeader)+1
LOCAL nPosCodPad  	:= Ascan(oBrwPro:aHeader,{ |x| x[2] == cAliasIte+"_CODPAD"})
LOCAL nPosCodPro  	:= Ascan(oBrwPro:aHeader,{ |x| x[2] == cAliasIte+"_CODPRO"})
LOCAL aItensPac	  	:= {}
LOCAL aMatCom 	  	:= {}
LOCAL aRet		  	:= {}
LOCAL aCodCri		:= {}
LOCAL oGEN		  	:= NIL
DEFAULT cMatrUs	  	:= ""
DEFAULT cCodRda	  	:= ""
DEFAULT cCodEsp	  	:= ""
DEFAULT cCodLocal 	:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se ja existe um procedimento de pacote no browse
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
lExisPacBrw := ( nPosII := Ascan( oBrwPro:aCols ,{ |x| x[nPosCodPro] == cCodPro .And. x[nPosCodPad] <> cCodPad .And. !x[nPosLinDel] } ) ) > 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se existe pega do browse
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If lExisPacBrw
	cCodPadDig := oBrwPro:FieldGet(cAliasIte+"_CODPAD",nPosII)
Else
	cCodPadDig := M->&( cAliasIte+"_CODPAD" )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Checa se o procedimento encontrado e um pacote
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aItensPac := PlRetPac(PLSINTPAD(),cCodRda,cCodPadDig,cCodPro,nil,dDatPro)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se tem composicao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Len(aItensPac) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Se o procedimento de pacote esta na composicao do pacote
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	lExisPac := ( nPos := Ascan( aItensPac,{ |x| x[2] == cCodPro } ) ) > 0

	If lExisPac
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Pega a participacao do procedimento dentro do pacote
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		cComPar := aItensPac[nPos,9]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Participacao do procedimento informado na getdados
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		aMatCom := PLSNEGCOM(cSequen,cCodPad,cCodPro,'0',dDatPro,K_Incluir,"",.T.,cCodRda,cCodEsp,cCodLocal,cMatrUs,"",.F.)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Se o procedimento tem composicao
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If !Empty(cComPar) .And. Len(aMatCom) > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Matriz da composicao do procedimento do pacote
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			oGEN := PLSCONTR():New()
			aRet := oGEN:Split(',', cComPar )
			oGEN:Destroy()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Posiciona no procedimento
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If ( nPos := Ascan(aMatCom,{|x| x[1] == cSequen+cCodPad+cCodPro} ) ) > 0

				For nI:=1 To Len(aMatCom[nPos,2])
					If !aMatCom[nPos,2,nI,5]
						aMatCom[nPos,2,nI,5] := AsCan( aRet,{|x| StrTran(x,'-','') == aMatCom[nPos,2,nI,2] + AllTrim(Left(aMatCom[nPos,2,nI,1],At('-',aMatCom[nPos,2,nI,1])-1)) } ) > 0
					EndIf
				Next

			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Se existe ao menos uma participacao liberada
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			lParAut := AsCan( aMatCom[nPos,2],{|x| !x[5] } ) > 0
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Se existe ao menos uma participacao liberada
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If !lParAut
   			lNegProPac := .T.
		EndIf
	EndIf
EndIf

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( lNegProPac )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSNACOM  ºAutor  ³Totvs				 º Data ³  03/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Negar a composicao do procedimento					      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSNACOM(cSequen,cCodPad,cCodPro,cStatus,dDatPro,nOpc,cChave,cCodRDA,lBD7,cMatrUs)
LOCAL aArea		:= GetArea()
LOCAL nY		:= 0
LOCAL nPos		:= 0
LOCAL nPos2		:= 0
LOCAL aMatCom 	:= {}
DEFAULT cMatrUs	:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se a critica esta ativa e se eh permitida para a rda
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If PLSPOSGLO( PLSINTPAD(),__aCdCri178[1],__aCdCri178[2] ) .And. PLSCHKCRI( {'BAU',cCodRDA,__aCdCri178[1]} )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Seta o idx
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BD7->( DbSetOrder(1) ) //BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN + BD7_CODUNM + BD7_NLANC
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Negar a participacao
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	aMatCom := PLSNEGCOM(cSequen,cCodPad,cCodPro,cStatus,dDatPro,nOpc,cChave,,cCodRDA,,,cMatrUs,,,lBD7)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Posiciona no procedimento correto
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If ( nPos := Ascan(aMatCom,{|x| x[1] == cSequen+cCodPad+cCodPro } ) ) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Verifica todas as participacoes
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	    For nY:=1 To Len(aMatCom[nPos,2])
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Posiciona no bd7 correspondente e bloqueia a Participacao
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If BD7->( MsSeek( xFilial("B53") + B53->(B53_CODOPE + B53_CODLDP + B53_CODPEG + B53_NUMERO + B53_ORIMOV + cSequen + aMatCom[nPos,2,nY,2] ) ) )

		         If BD7->( FieldPos("BD7_BLOPAG") ) > 0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					//³ Se esta negada ou nao
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					BD7->( RecLock("BD7",.F.) )

			            If aMatCom[nPos,2,nY,Len(aMatCom[nPos,2,nY])]
							PLSPOSGLO(PLSINTPAD(),__aCdCri179[1],__aCdCri179[2])
							BD7->BD7_BLOPAG := "1"
							BD7->BD7_MOTBLO := __aCdCri179[1]
							BD7->BD7_DESBLO := PLSBCTDESC()
						Else
							BD7->BD7_BLOPAG := "0"
							BD7->BD7_MOTBLO := ""
							BD7->BD7_DESBLO := ""
						EndIf

					BD7->( MsUnLock() )
		         EndIf

	        EndIf
	    Next
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Rest nas linhas do browse e na area
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
RestArea( aArea )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(aMatCom)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSSALDO	ºAutor  ³Totvs				 º Data ³  03/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se ainda tem saldo no bd7						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSSALDO(cChave,cChavLib)
LOCAL aArea	:= GetArea()
LOCAL lSaldo:= .F.
DEFAULT cChavLib := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Posiciona no primeiro item e verifica se ainda tem saldo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cChavLib)
	BE2->( DbSetOrder(1) )//BE2_FILIAL + BE2_OPEMOV + BE2_ANOAUT + BE2_MESAUT + BE2_NUMAUT + BE2_SEQUEN
	If BE2->(MsSeek(xFilial("BE2")+ cChavLib))
		While !BE2->(Eof()) .and. xFilial("BE2")+cChavLib == BE2->(BE2_FILIAL+BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT)
			If BE2->BE2_SALDO > 0
				lSaldo := .T.
				Exit
			EndIf
			BE2->(DbSkip())
		Enddo
	EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno a Area															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aArea )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(lSaldo)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PLSGETCRI  ³ Autor ³ Totvs               ³ Data ³ 11/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna critica validada na autorizacao					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSGETCRI(cAliasCab,cChavGui,cSequen,cCodPad,cCodPro,nQtdPro)
LOCAL aArea		:= GetArea()
LOCAL aAreaCab	:= {}
LOCAL aAreaCri	:= {}
LOCAL cChave	:= ""
LOCAL cOpeMov	:= ""
LOCAL cCodCri 	:= ""
LOCAL cDesCri 	:= ""
LOCAL cInfCri 	:= ""
LOCAL cAliasCri := ""
LOCAL cCodTpa	:= ""
LOCAL aCodCri 	:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Satd - Cobranca (Consulta ou Exame)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if cAliasCab == 'BEA'
	cAliasCri := 'BEG'

	aAreaCab  := (cAliasCab)->(GetArea())
	aAreaCri  := (cAliasCri)->(GetArea())

	BEA->( DbSetOrder(12) ) //BEA_FILIAL + BEA_OPEMOV + BEA_CODLDP + BEA_CODPEG + BEA_NUMGUI + BEA_ORIMOV
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Honorario
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
ElseIf cAliasCab == 'B0D'
	cAliasCri := 'B2D'

	aAreaCab  := (cAliasCab)->(GetArea())
	aAreaCri  := (cAliasCri)->(GetArea())

	B0D->( DbSetOrder(5) ) //B0D_FILIAL + B0D_OPEMOV + B0D_CODLDP + B0D_CODPEG + B0D_NUMGUI

	SIX->(DbSetOrder(1))
	If !SIX->( MsSeek("B0D5") )
		CoNout("Indice nao encontrado [5] alias ["+cAliasCab+"]")
		Return(aCodCri)
    EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Resumo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
ElseIf cAliasCab == 'B0I'
	cAliasCri := 'B0L'

	aAreaCab  := (cAliasCab)->(GetArea())
	aAreaCri  := (cAliasCri)->(GetArea())

	B0I->( DbSetOrder(3) ) //B0I_FILIAL + B0I_OPEMOV + B0I_CODLDP + B0I_CODPEG + B0I_NUMGUI
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Posiciona no cabecalho para montar a chave da critica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if !empty(cAliasCri)
	if (cAliasCab)->( msSeek(xFilial(cAliasCab) + cChavGui ) )
		cChave := &(cAliasCab+"->("+cAliasCab+"_OPEMOV+"+cAliasCab+"_ANOAUT+"+cAliasCab+"_MESAUT+"+cAliasCab+"_NUMAUT)")
	endIf
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Posiciona na critica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cChave)

	(cAliasCri)->( DbSetOrder(1) ) //???_FILIAL + ???_OPEMOV + ???_ANOAUT + ???_MESAUT + ???_NUMAUT + ???_SEQUEN
	If (cAliasCri)->( MsSeek(xFilial(cAliasCri)+cChave+cSequen) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ While de critica conforme chave
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		While !(cAliasCri)->(eof()) .And. &(cAliasCri+"->("+cAliasCri+"_OPEMOV+"+cAliasCri+"_ANOAUT+"+cAliasCri+"_MESAUT+"+cAliasCri+"_NUMAUT+"+cAliasCri+"_SEQUEN)") == cChave+cSequen
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Dados da critica
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			cOpeMov	:= (cAliasCri)->&(cAliasCri+"_OPEMOV")
			cCodCri := (cAliasCri)->&(cAliasCri+"_CODGLO")
			cDesCri := (cAliasCri)->&(cAliasCri+"_DESGLO")
			cInfCri := (cAliasCri)->&(cAliasCri+"_INFGLO")
			cCodTpa := (cAliasCri)->&(cAliasCri+"_PARTIC")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Posiciona na tabela de critica
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If !Empty(cCodCri)
				BCT->(DbSetOrder(1)) //BCT_FILIAL + BCT_CODOPE + BCT_PROPRI + BCT_CODGLO
				If BCT->(MsSeek( xFilial("BCT") + cOpeMov + cCodCri ) )
					AaDd(aCodCri,{cCodCri,cDesCri,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro,cSequen,cCodTpa,nQtdPro,0,"1"})
		        EndIf
		    Else
				AaDd(aCodCri,{"",cDesCri,cInfCri,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro,cSequen})
		    EndIf

		(cAliasCri)->(DbSkip())
		EndDo
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno a Area															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aArea )

(cAliasCab)->( RestArea( aAreaCab ) )
(cAliasCri)->( RestArea( aAreaCri ) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(aCodCri)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PLSORDFIE  ³ Autor ³ Totvs               ³ Data ³ 11/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Matriz de campos ordenados para uso na msget ou plsbrw     ³±±
±±³          ³ A matriz acampos pode ter o conteudo da bcm por exemplo    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSORDFIE(cAlias,aCampos,aCamposEdt,lFolder,lCopyGui)
LOCAL aArea   := GetArea()
LOCAL lMsMat  := GetNewPar("MV_PLSLSX3",.F.)
LOCAL nI	  := 1
LOCAL aFields := NIL
LOCAL aFolders:= NIL
LOCAL cDFolder:=""
DEFAULT lFolder := .T.
DEFAULT lCopyGui := .F.     // oriundas de rotinas de copas de guias
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se monta a msmget por sx3 ou matriz
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If lMsMat .or. lCopyGui
	SX3->( DbSetOrder(2) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ For de campos
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	aFields := {}
	For nI:= 1 To Len(aCampos)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Posiciona no registro
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If SX3->( MsSeek( aCampos[nI] ) )
		    /*
			cSufixo		:= SubStr(SX3->X3_CAMPO,At("_",SX3->X3_CAMPO),10)
			lObrigat	:= VerByte(X3_RESERV,7) .OR. (Subs(Bin2Str(X3_OBRIGAT),1,1) == "x")
			lCondicao	:= (cNivel >= X3_NIVEL) .OR. lObrigat
			lRemove		:= IsInCallStack("FATA530A") .AND. (cSufixo $ cCposNao)

			If !X3Uso(SX3->X3_USADO) .OR. !lCondicao  .OR. lRemove
				SX3->(DbSkip())
				Loop
			EndIf

			lChave	:= Subs(FirstBitOff(Bin2Str(SX3->X3_USADO)),101,1) == "x"
			lNAltera:= Subs(FirstBitOff(Bin2Str(SX3->X3_USADO)),102,1) == "x"

			lObrigat	   			,;
			lChave		   			,;
			SX3->X3_PICTVAR			})
			*/
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Monta matriz de campos
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If X3Uso(SX3->X3_USADO)
			   	AaDd( aFields, {SX3->X3_TITULO,;		//01
								SX3->X3_CAMPO,;			//02
								SX3->X3_TIPO,;			//03
								SX3->X3_TAMANHO,;		//04
								SX3->X3_DECIMAL,;		//05
								SX3->X3_PICTURE,;		//06
								If(!Empty(SX3->X3_VALID),&("{||"+SX3->X3_VALID+"}"),""),;//07
								X3Obrigat(SX3->X3_CAMPO),;	//08
								SX3->X3_NIVEL,;				//09
								SX3->X3_RELACAO,;			//10
								SX3->X3_F3,;				//11
								If(!Empty(SX3->X3_WHEN),&("{||"+SX3->X3_WHEN+"}"),""),;			//12
								If(AsCan(aCamposEdt,aCampos[nI])>0,.F.,SX3->X3_VISUAL == "V"),;	//13
								.F.,; //lChave								//14
								SX3->X3_CBOX,; // tem que validar paises.	//15
								VAL(SX3->X3_FOLDER),; // nFolder			//16
								.F.,;//lNAltera								//17
								SX3->X3_PICTVAR,;//lPictVar  				//18
								SX3->X3_TRIGGER,;//Gatilho					//19
								nI} )//Ordem								//20

								If lCopyGui .and. Funname()=="PLSA094B"// copiando uma liberação devemo habilitar somente o campo solicitação o campo relaizado não, pois ainda não foi realizado nada
									If Alltrim(SX3->X3_CAMPO) == "BE2_QTDPRO"
										SX3->( MsSeek("BE2_QTDSOL"))
										aFields[Len(aFields),1]:=SX3->X3_TITULO
											If lCopyGui
												aFields[Len(aFields),10]:= ''
											Endif
									Elseif Alltrim(SX3->X3_CAMPO) == "BE2_QTDSOL"
										SX3->( MsSeek("BE2_QTDPRO") )
										aFields[Len(aFields),1]:=SX3->X3_TITULO
										aFields[Len(aFields),13]:=.T.
										If lCopyGui
											aFields[Len(aFields),10]:= ''
										Endif
									Endif
								Endif
			EndIf
	    EndIf
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Order de campo e folder
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If lFolder
		aFields := aSort(aFields,,,{|x,y| x[20]+x[16] < y[20]+y[16] } )
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Monta folder
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If Len(aFields)>0
		SXA->(DbSetOrder(1))
		If SXA->(MsSeek(cAlias)) .And. lFolder
			aFolders := {}
			While !SXA->(Eof()) .And. (SXA->XA_ALIAS == cAlias)
				#IFDEF SPANISH
					cDFolder := SXA->XA_DESCSPA
				#ELSE
					#IFDEF ENGLISH
						cDFolder := SXA->XA_DESCENG
					#ELSE
						cDFolder := SXA->XA_DESCRIC
					#ENDIF
				#ENDIF
				AaDd(aFolders,Capital(AllTrim(cDFolder)))
			SXA->(DbSkip())
			EndDo
		Else
			aFolders := NIL
		EndIf
	Else
		aFields := NIL
	EndIf
EndIf

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//| Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {aFields,aFolders} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSXB11	 ³ Autor ³ Microsiga            | Data ³ 06/05/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualiza sequen ou valida qtd								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Function PLSXB11(nTp)
LOCAL xRet

If Type('oBrwBD6')=='O'
	n := oBrwBD6:linha()

	If nTp == 1
		xRet := oBrwBD6:aCols[n,PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)]
	Else
		xRet := M->B11_QTDGLO <= oBrwBD6:aCols[n,PLRETPOS("BD6_QTDPRO",oBrwBD6:aHeader)]
	EndIf
Else
	If nTp == 1
		xRet := '001'
	Else
		xRet := M->B11_QTDGLO <= 1
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//| Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return xRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSVLDGP	 ³ Autor ³ Microsiga            | Data ³ 06/05/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Verifica se o numero da guia principal do BD5 E BE4 e valido³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Function PLSVLDGP(cNumero,nTp)
LOCAL aArea := BEA->(GetArea())
LOCAL lRet  := .T.
DEFAULT nTp	:= 2
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//| Verifica se a guia de autorizacao existe (sadt ou internacao)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cNumero)
	If nTp == 1
		BEA->(DbSetOrder(1))//BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO
		If !BEA->( MsSeek(xFilial("BEA")+cNumero) )
			BEA->(DbSetOrder(6))//BEA_FILIAL + BEA_OPEINT + BEA_ANOINT + BEA_MESINT + BEA_NUMINT + DTOS(BEA_DATPRO) + BEA_HORPRO
			If !BEA->(MsSeek(xFilial("BEA")+cNumero))
				lRet := .F.
			EndIf
		EndIf
	Else
		BEA->(DbSetOrder(6))//BEA_FILIAL + BEA_OPEINT + BEA_ANOINT + BEA_MESINT + BEA_NUMINT + DTOS(BEA_DATPRO) + BEA_HORPRO
		If !BEA->(MsSeek(xFilial("BEA")+cNumero))
			lRet := .F.
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//| Verifica se encontrou
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !lRet
	Aviso( 	"Atenção",;
			"Não existe esta guia de autorização",;
			{ "Ok" }, 2 )
EndIf

BEA->(RestArea(aArea))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//| Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSHISGLO³ Autor ³ Totvs				 ³ Data ³ 26.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ historico de glosas		                       			   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSHISGLO(cAlias)
LOCAL nI		 := 1
LOCAL cChaveGui	 := ( cAlias )->&( cAlias + "_CODOPE" ) + ( cAlias )->&( cAlias + "_CODLDP" ) + ( cAlias )->&( cAlias + "_CODPEG" ) + ( cAlias )->&( cAlias + "_NUMERO" ) + ( cAlias )->&( cAlias + "_ORIMOV" )
LOCAL aHistorico := {}
LOCAL aTitCampo  := {}
LOCAL aCabec     := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Array de campos
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
AaDd(aTitCampo,'BDX_ACAO')  //01
AaDd(aTitCampo,'BDX_TIPGLO')//02
AaDd(aTitCampo,'BDX_DTACAO')//03
AaDd(aTitCampo,'BDX_CODTPA')//04
AaDd(aTitCampo,'BDX_CODGLO')//05
AaDd(aTitCampo,'BDX_DESGLO')//06
AaDd(aTitCampo,'BDX_VLRMAN')//07
AaDd(aTitCampo,'BDX_VLRPAG')//08
AaDd(aTitCampo,'BDX_VLRGLO')//09
AaDd(aTitCampo,'BDX_PERGL2')//10
AaDd(aTitCampo,'BDX_QTDREC')//11
AaDd(aTitCampo,'BDX_VLRREC')//12
AaDd(aTitCampo,'BDX_VLRINF')//13
AaDd(aTitCampo,'BDX_QTDINF')//14
AaDd(aTitCampo,'BDX_RESPAL')//15
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//| Monta matriz de historico
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
BDX->(dbSetOrder(1))//BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN+BDX_CODGLO
If BDX->( MsSeek( xFilial("BDX")+cChaveGui) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//| Pega o titulo dos campos
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	SX3->( DbSetOrder(2) )
	For nI:=1 To Len(aTitCampo)
		If SX3->( MsSeek( aTitCampo[nI] ) )
			AaDd(aCabec,{ AllTrim(SX3->X3_TITULO),SX3->X3_PICTURE,SX3->X3_TAMANHO } )
		EndIf
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//| Monta matriz de historico
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	While ! BDX->(eof()) .And. BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV) == xFilial("BDX")+cChaveGui
		If BDX->BDX_TIPREG == '1' .And. !Empty(BDX->BDX_ACAO)
			AaDd(aHistorico,{Iif(BDX->BDX_ACAO=="1","Glosar","Reconsiderar"),Iif(BDX->BDX_TIPGLO=="1","Eletronica","Manual"),DtoC(BDX->BDX_DTACAO),AllTrim(BDX->BDX_CODTPA),AllTrim(BDX->BDX_CODGLO),AllTrim(BDX->BDX_DESGLO),;
							 BDX->BDX_VLRMAN,BDX->BDX_VLRPAG,BDX->BDX_VLRGLO,BDX->BDX_PERGL2,BDX->BDX_QTDREC,BDX->BDX_VLRREC,BDX->BDX_VLRINF,BDX->BDX_QTDINF,AllTrim(BDX->BDX_RESPAL)})
	    EndIf
	BDX->( DbSkip() )
	Enddo
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Exibe tela
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Len(aHistorico) > 0
	PlsCriGen(aHistorico, aCabec,"Glosas",,,,,,,,,,,,,,,,,,,,TFont():New("Courier New",7,14,,.F.,,,,.F.,.F.))
Else
    Aviso( "Atenção","Não existem glosas para esta guia",{ 'Ok' } )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSVLCOC ³ Autor ³ Totvs				 ³ Data ³ 26.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Valida se o procedimento e de consulta					   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVLCOC(cCodPad,cCodPro)
LOCAL aArea := GetArea()
LOCAL lRet	:=.T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o procedimento e uma consulta                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BR8->( FieldPos(BR8->BR8_CONSUL) ) > 0
	BR8->(DbSetOrder(1))
	If BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) )

	   If BR8->BR8_CONSUL<>"1"
		   	lRet := .F.
	   EndIf

	EndIf
EndIf

RestArea(aArea)

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSVINTS ³ Autor ³ Totvs		 		 ³ Data ³ 26.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Valida se e possivel alterar o observacao da interna saude ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVINTS()
LOCAL aArea 	:= GetArea()
LOCAL lRet		:=.T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se tem resposta do auditor para o questionamento da int saude
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
B73->( DbSetOrder(1) )//B73_FILIAL + B73_ALIMOV + B73_RECMOV + B73_SEQPRO + B73_CODGLO + B73_SEQUEN
lRet := B73->( MsSeek( xFilial("B73") + B72->( B72_ALIMOV + B72_RECMOV + B72_SEQPRO + B72_CODGLO ) ) )

RestArea(aArea)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSCLSOP ³ Autor ³ Totvs		 		 ³ Data ³ 26.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Limpa __cOpeUsr se for necessario para forcar uma na saude ³±±
±±³Descricao  ³ reinicizalizaçao                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSCLSOP()
__cOpeUsr := ""
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSJAVA    ³ Autor ³ Vinicius Ledesma	³ Data ³ 10.08.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Executa .Jar externo via linha de comando.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSJAVA(cPath, cJarName, aParms, cLib)

LOCAL cComando
LOCAL cResposta
LOCAL nX

cComando := "javaw -jar "

If ExistDir(cPath)
	cComando += '"' + cPath
Else
	Return(STR0069 + Chr(13) + Chr(10) + cPath)//"Erro: Caminho não existe!"
EndIf

If File(cPath+"\"+cJarName)
	cComando += '\' + cJarName + '"'
Else
	Return(STR0070 + Chr(13) + Chr(10) + cPath+"\"+cJarName)//"Erro: Arquivo .jar não encontrado!"
EndIf

If ValType(cLib) == "C" .And. !Empty(cLib) .And. !File(cPath+"\"+cLib)
	Return(STR0071 + Chr(13) + Chr(10) + cPath+"\"+cLib)//"Erro: Arquivo de biblioteca do .jar não encontrado!"
EndIf

If ValType(aParms) == "A"

	For nX := 1 To Len(aParms)

		cComando += ' "' + aParms[nX] + '"'

	Next

EndIf

cComando := strtran(cComando,'"','')
cResposta := WinExec(cComando)

If ValType(cResposta) == "N"
	cResposta := CValToChar(cResposta)
EndIf

Return(cResposta)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSBAUOPE  ³ Autor ³ Vinicius Ledesma	³ Data ³ 10.08.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Valida Rda x Operadora										³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBAUOPE(cRda)
Return(ExistCpo("BAU",cRda,1) .And. ExistCpo("BAW",cRda + PLSINTPAD(),1) )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSRSUB    ³ Autor ³ Totvs				³ Data ³ 04.02.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Retorna conteudo do relacao									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRSUB(nTp)
LOCAL cRet:= ""

If nTp == 1
	cRet := If(Inclui,"",Posicione("BT5",1,xFilial("BT5")+PLSINTPAD()+B40->(B40_CODEMP+B40_NUMCON+B40_VERCON),"BT5_NOME"))
ElseIf nTp == 2
	cRet := If(Inclui,"",Posicione("BQC",1,xFilial("BQC")+PLSINTPAD()+B40->(B40_CODEMP+B40_NUMCON+B40_VERCON+B40_SUBCON+B40_VERSUB),"BQC_DESCRI"))
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(cRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSINCRI   ³ Autor ³ Totvs				³ Data ³ 04.02.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Inclui novas criticas na matriz de criticas					³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSINCRI(aCodCri,aRet)
LOCAL nFor := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclui novas criticas na matric static de critica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
For nFor:=1 To Len(aRet)
	If Ascan(aCodCri,{|x| x[1] == aRet[nFor,1] } ) == 0
		AaDd(aCodCri,aRet[nFor])
	EndIf
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSDPTUSS  ³ Autor ³ Totvs				³ Data ³ 04.02.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ De/Para tabela tuss 									    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSDPTUSS(cTp,cCodPad,cCodPro)
LOCAL cRetCPad := cCodPad
LOCAL cRetCPro := cCodPro
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Somente se informado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cCodPad+cCodPro)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Verifica se a ordem foi alterada
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Do Case
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Entrada
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		Case cTp == 'E'
			If BW0->( IndexOrd() ) <> 1
				BW0->( DbSetOrder(1) ) //BW0_FILIAL + BW0_CODPD1 + BW0_CODPR1 + BW0_CODPD2 + BW0_CODPR2
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ De/para de entrada
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If BW0->( MsSeek( xFilial("BW0") + cCodPad + cCodPro ) )
				cRetCPad := BW0->BW0_CODPD2
				cRetCPro := BW0->BW0_CODPR2
			Else
				If BW0->( MsSeek( xFilial("BW0") + cCodPad + space(Len(BW0->BW0_CODPR2)) ) )
					cRetCPad := BW0->BW0_CODPD2
					BR8->( DbSetOrder(1) )
				    If BR8->( MsSeek( xFilial("BR8") + BW0->BW0_CODPD2 + cCodPro ) )
						cRetCPad := BW0->BW0_CODPD2
						cRetCPro := cCodPro
		            EndIf
				EndIf
		    EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Saida
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		Case cTp == 'S'
			If BW0->( IndexOrd() ) <> 2
				BW0->( DbSetOrder(2) ) //BW0_FILIAL + BW0_CODPD2 + BW0_CODPR2 + BW0_CODPD1 + BW0_CODPR1
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ De/para de entrada
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If BW0->( MsSeek( xFilial("BW0")+cCodPad+cCodPro ) )
				cRetCPad := BW0->BW0_CODPD1
				cRetCPro := BW0->BW0_CODPR1
			Else
				If BW0->( MsSeek( xFilial("BW0")+cCodPad+space(Len(BW0->BW0_CODPR2)) ) )
					cRetCPad := BW0->BW0_CODPD1
					BR8->( DbSetOrder(1) )
				    If BR8->( MsSeek( xFilial("BR8") + BW0->BW0_CODPD1 + cCodPro ) )
						cRetCPad := BW0->BW0_CODPD1
						cRetCPro := cCodPro
					EndIf
				EndIf
		    EndIf
	EndCase
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( { cRetCPad,cRetCPro } )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSFTel    ³ Autor ³ Totvs				³ Data ³ 04.02.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Formata numero de telefone									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSFTel(cTel)

cTel := AllTrim( StrTran(StrTran(StrTran(cTel,"-",""),')',""),"(","") )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Formata Numero de telefone
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Len( AllTrim(cTel) ) == 10
	cTel := "("+Left(cTel,2)+") " + SubStr(cTel,3,4) + "-" + SubStr(cTel,7,4)
ElseIf Len( AllTrim(cTel) ) == 8
	cTel := SubStr(cTel,1,4) + "-" +  SubStr(cTel,5,4)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(cTel)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSCOMPCRI ³ Autor ³ Totvs				³ Data ³ 04.02.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Inclui nivel e caminho da critica.							³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSCOMPCRI(___aCodCri,cAlias,cChvNiv)
Local nX	:= 0
LOCAL iX	:= 0
DEFAULT cChvNiv := ""

// Adiciona uma nova linha com o alias e o caminho da critica.
If Valtype(___aCodCri) == "A" .and. Len(___aCodCri) > 0
	If Valtype(___aCodCri[1]) == "A" .and. Len(___aCodCri[1]) > 0

		Aadd(___aCodCri, Array(Len(___aCodCri[1])) )
		iX := Len(___aCodCri)

		For nX := 1 To Len(___aCodCri[iX])
			If nX == 1
				___aCodCri[iX][nX] := " "
			Elseif nX == 2
				___aCodCri[iX][nX] := "Nível: " + cAlias + " - "+Posicione('SX2' , 1 , cAlias , 'X2_NOME')
			Elseif nX == 3
				___aCodCri[iX][nX] := StrZero(iX, 2) + " - " + PLSRETNCRI(cAlias)
			Elseif nX == 4
				If !Empty(cChvNiv)
					___aCodCri[iX][nX] := "Chave: " + cChvNiv
				Endif
			else
				___aCodCri[iX][nX] := ""
			Endif
		Next

	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(___aCodCri)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlVlMatM  ºAutor 	³IP 				   º Data ³ 13/06/11  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc. 	 ³Verifica se procedimento eh Material ou Medicamento e se a  º±±
±±º 		 ³Rda de pagamento recebeu um procedimento. 				  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlVlMatM(cCtpl06)
LOCAL aRegBD7 	:= BD7->(GetArea())
LOCAL cCodPad 	:= BD7->BD7_CODPAD
LOCAL cCodPro 	:= BD7->BD7_CODPRO
LOCAL cChaGui 	:= ""
LOCAL cClasse 	:= ''
LOCAL cTpProc 	:= ''
LOCAL lConsulta := .F.
DEFAULT cCtpl06 := ''

cChaGui := BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)
BD7->(DbSetOrder(1))
BD7->(MsSeek(xFilial("BD7")+cChaGui))
While BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)==cChaGui .and. !BD7->(Eof())

	If BD7->BD7_BLOPAG <> "1"
		If Select('TRBBR8') > 0
			TRBBR8->(dbCloseArea())
		EndIf
		cSqlBR8 := "SELECT BR8_CLASSE, BR8_TPPROC FROM "+RetSqlName('BR8')+" WHERE BR8_FILIAL = '"
		cSqlBR8 += xFilial('BR8')+"' AND BR8_CODPAD = '"+BD7->BD7_CODPAD+"' AND "
		csqlBR8 += "BR8_CODPSA = '"+BD7->BD7_CODPRO+"' AND D_E_L_E_T_ = ' ' "

		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlBR8),'TRBBR8',.T.,.F.)

		cTpProc := TRBBR8->BR8_TPPROC
		cClasse := TRBBR8->BR8_CLASSE
		TRBBR8->(dbCloseArea())

		cCodPad := BD7->BD7_CODPAD
		cCodPro := BD7->BD7_CODPRO
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Se não for Mat/Med/Txas
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If !cTpProc $ '1/2/3/4/5/7/8'
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Se for Consulta
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If Alltrim(BD7->BD7_CODPRO) $ cCtPl06
				lConsulta := .T.
			Else
				lConsulta := .F.
				Exit
			Endif
		Endif
	Endif
	BD7->(DbSkip())
EndDo
BD7->(RestArea(aRegBD7))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return ({cCodPad,cCodPro,lConsulta,cClasse,cTpProc})
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSBIGRELA ³ Autor ³ Totvs		     		   ³ Data ³ 25.05.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função Generica para Inic. Pad. de campo maiores que o  X3_RELACAO³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLSBIGRELA()                                               		 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBIGRELA(cCampo)
LOCAL xRet 		:= Nil
DEFAULT	cCampo 	:= ""

DO CASE

	CASE cCampo == "BCD_DESESP"
		xRet := Posicione("BAQ",1,xFilial("BAQ")+IIf(Type("M->BAX_CODINT")<>"U" .And. Inclui,M->(BAX_CODINT+BAX_CODESP),BCD->(BCD_CODINT+BCD_CODESP)),"BAQ_DESCRI")

ENDCASE

Return (xRet)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DO SERVICO                                                     ³
//³Este campo analisa condicoes para classificar o tipo de servico,    ³
//³conforme segue:                                                     ³
//³1 - AMBULATORIAL													   ³
//³No caso de guias ambulatoriais, deve-se localizar o procedimento ou ³
//³o seu grupo no cadastro de Natureza de Saude.					   ³
//³2 - INTERNACAO													   ³
//³No caso de guias de internacao, deve-se obedecer as regras abaixo:  ³
//³- Honorario Medico: Todo procedimento pago a Rda PF.				   ³
//³- Exames: Procedimentos classificados cfme natureza de saude		   ³
//³- Terapias: Procedimentos classificados cfme natureza de saude      ³
//³- Material: Procedimentos do grupo '7'							   ³
//³- Medicamento: Procedimentos do grupo '9'						   ³
//³- Outros: Caso nao se enquadre em nenhuma das combinacoes anteriores³
//³                                                                    ³
//³Obs.: Caso o material ou medicamento seja pago para um rda que foi  ³
//³      pago um procedimento, o material ou medicamento deve ser con- ³
//³      tabilizado na mesma conta do procedimento. Regra valida para  ³
//³      guias Ambulatoriais e guias de Internacao.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function PlTpServ(cBusca,cCodPad,cCodPro)

Local cTmp 		:= ""
Local aCodPro 	:= {}
Local aNivPro 	:= {}
Local nTmp		:= 0
Local cSqlBR8	:= ''
Local lAchou	:= .F.

Local cCtpl06 := GetNewPar('MV_PLCT06','00010014')
Local cCtpl11 := GetNewPar('MV_PLCT11','000004')
Local cGruGen	:= GetNewPar('MV_PLSCTGR','0001')

Private cClasse    := ""

Default cBusca 	:= ""
Default cCodPad 	:= BD7->BD7_CODPAD
Default cCodPro 	:= BD7->BD7_CODPRO

If Select('TRBBR8') > 0
	TRBBR8->(dbCloseArea())
EndIf
cSqlBR8	:= "SELECT BR8_CLASSE, BR8_TPPROC FROM "+RetSqlName('BR8')+" WHERE BR8_FILIAL = '"
cSqlBR8	+= xFilial('BR8')+"' AND BR8_CODPAD = '"+cCodPad+"' AND "
csqlBR8	+= "BR8_CODPSA = '"+cCodPro+"' AND D_E_L_E_T_ = ' ' "
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlBR8),"TRBBR8",.T.,.F.)

cClasse	:= TRBBR8->BR8_CLASSE
cTpProc	:= TRBBR8->BR8_TPPROC
TRBBR8->(dbCloseArea())


If BD7->BD7_ORIMOV == "1" //Guias Ambulatoriais

	// Se for Mat/Med/Taxas
	If cTpProc $ '1/2/3/4/5/7/8'
		aCodPro		:= PlVlMatM(cCtpl06)
		cCodPad		:= aCodPro[1]
		cCodPro		:= aCodPro[2]
		lConsulta	:= aCodPro[3]
		cClasse		:= aCodPro[4]
		cTpProc		:= aCodPro[5]
	EndIf

	// Se for Mat/Med/Txas e Consulta
	If cTpProc $ '1/2/3/4/5/7/8' .and. lConsulta
		cBusca += "12" //Outros Atendimento Ambulatoriais
	Else
		If BFA->(MsSeek(xFilial("BFA")+cCodPro+cGruGen))
			If BF0->(MsSeek(xFilial("BF0")+cGruGen+BFA->BFA_CODIGO))
				cBusca += BF0->BF0_TPUNIM
			Else
				cBusca += Space(2)
			Endif
		Else
			lAchou  := .F.
			aNivPro := PLSESPNIV(cCodPad)
			For nTmp := 1 to aNivPro[1]
				cTmp := substr(cCodPro,aNivPro[2][nTmp][1],aNivPro[2][nTmp][2])
				cTmp += Replicate("0",(7 - aNivPro[2][nTmp][2]))
				If BFA->(MsSeek(xFilial("BFA")+cTmp+cGruGen))
					If BF0->(MsSeek(xFilial("BF0")+cGruGen+BFA->BFA_CODIGO))
						cBusca += BF0->BF0_TPUNIM
						lAchou := .T.
						Exit
					Endif
				Endif
			Next
			If ! lAchou
				cBusca += "13" //Demais despesas
			Endif
		Endif
	Endif

Else //Guias de Internacao

	lAchou  := .F.
	If AllTrim(cClasse) $ cCtpl11			// Classe de Procedimentos para HM
		cBusca += "06" //Honorario Medico
		lAchou  := .T.
	Endif

	If ! lAchou
		If BFA->(MsSeek(xFilial("BFA")+cCodPro+cGruGen))
			If BF0->(MsSeek(xFilial("BF0")+cGruGen+BFA->BFA_CODIGO))
				If substr(BF0->BF0_CODIGO,1,3) == "1.2"
					cBusca += "07" //Exames
					lAchou := .T.
				ElseIf substr(BF0->BF0_CODIGO,1,3) == "1.3"
					cBusca += "08" //Terapias
					lAchou := .T.
					//Inserida em 19/02/08 para contemplar personalização
				ElseIf !Empty(BF0->BF0_TPUNIM)
					cBusca += BF0->BF0_TPUNIM
					lAchou := .T.
				Endif
			Endif
		Endif

		If ! lAchou
			aNivPro := PLSESPNIV(cCodPad)
			For nTmp := 1 to aNivPro[1]
				cTmp := substr(cCodPro,aNivPro[2][nTmp][1],aNivPro[2][nTmp][2])
				cTmp += Replicate("0",(7 - aNivPro[2][nTmp][2]))
				If BFA->(MsSeek(xFilial("BFA")+cTmp+cGruGen))
					If BF0->(MsSeek(xFilial("BF0")+cGruGen+BFA->BFA_CODIGO))
						If substr(BF0->BF0_CODIGO,1,3) == "1.2"
							cBusca += "07" //Exames
							lAchou := .T.
							Exit
						ElseIf substr(BF0->BF0_CODIGO,1,3) == "1.3"
							cBusca += "08" //Terapias
							lAchou := .T.
							Exit
							//Inserida em 19/02/08 para contemplar personalização
						ElseIf !Empty(BF0->BF0_TPUNIM)
							cBusca += BF0->BF0_TPUNIM
							lAchou := .T.
							Exit
						Endif
					Endif
				Endif
			Next
		Endif

	Endif

	If ! lAchou
		Do Case
			Case cTpProc $ '1/5/7'
				cBusca += "09" //Materiais Medicos
			Case cTpProc $ '2'
				cBusca += "10" //Medicamentos
			Otherwise
				cBusca += "11" //Outras Despesas
		EndCase
	Endif

Endif

Return(cBusca)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSREFAUA  ³ Autor ³ Totvs		     		   ³ Data ³ 25.05.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se a unidade pode aceitar referencia maior que 1         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSREFAUA(cUnidade,nRef)
local lRet := .t.
local oHelp := nil
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se foi informado a unidade
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if upper(cUnidade) == 'AUA'
	if 	nRef > 1
		lRet := .f.
		PLShelp("Não é permitido digitar referência maior que 1 para a unidade AUA")
	endIf
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSFILDAD  ³ Autor ³ Totvs			     ³ Data ³ 17.07.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtro de dados com browse de exibiçao						 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSFILDAD(cPerg)
LOCAL nI		 := 0
LOCAL cIniPad 	 := ""
LOCAL cBox 		 := ""
LOCAL cPicture 	 := ""
LOCAL bCol		 := ""
LOCAL aCoors  	 := FWGetDialogSize( oMainWnd )
LOCAL aCampos	 := {}
LOCAL aHeader	 := {}
LOCAL aCols		 := {}
LOCAL aMatLin	 := {}
LOCAL aMatCol	 := {}
LOCAL aField	 := {}
LOCAL oDlg		 := nil
LOCAL oGetDad	 := nil
LOCAL oObjGrid	 := nil
LOCAL oCheck	 := nil
LOCAL oTop 		 := nil
LOCAL oDown		 := nil
LOCAL oFWLayer	 := nil
LOCAL lCheck	 := .f.
PRIVATE _lChkAll := .f.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ pergunte relacionado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
pergunte(cPerg,.f.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ monta afield conforme sx1
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
SX1->(dbSetOrder(1))
if SX1->(dbSeek(cPerg))

	nI := 1
	while !SX1->(eof()) .and. allTrim(SX1->X1_GRUPO) == allTrim(cPerg)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ se o mv existir
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		if type('mv_par'+strZero(nI,2)) <> "U"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ se nao informada a picture defini como padrao
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			cIniPad := &('mv_par'+strZero(nI,2))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ verifica se e box
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			if upper(SX1->X1_GSC) == "C"
				if !empty(SX1->X1_DEF01)
					cBox := "1="+SX1->X1_DEF01
				endIf
				if !empty(SX1->X1_DEF02)
					cBox += ";2="+SX1->X1_DEF02
				endIf
				if !empty(SX1->X1_DEF03)
					cBox += ";3="+SX1->X1_DEF03
				endIf
				if !empty(SX1->X1_DEF04)
					cBox += ";4="+SX1->X1_DEF04
				endIf
				if !empty(SX1->X1_DEF05)
					cBox += ";5="+SX1->X1_DEF05
				endIf
			endIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ se nao informada a picture defini como padrao
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			if empty(SX1->X1_PICTURE)
				if upper(SX1->X1_TIPO) == 'C'
					cPicture := "@!"
				elseif upper(SX1->X1_TIPO) == 'D'
					cPicture := "@D"
				elseif upper(SX1->X1_TIPO) == 'N'
					cPicture := "@"+replicate("9",SX1->X1_TAMANHO)
				endIf
			endIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ monta a field's
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			aadd(aField,{SX1->X1_PERGUNT,SX1->X1_VAR01,SX1->X1_TIPO,SX1->X1_TAMANHO,SX1->X1_DECIMAL,cPicture,SX1->X1_VALID,.f.,1,cIniPad,SX1->X1_F3,,.f.,.f.,cBox,,.f.,,})
		endIf
	nI++
	SX1->(dbSkip())
	endDo
else
	aviso( "Atenção","Pergunta não localizado no SX1",{ "OK" }, 2 )
	return
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ MsDialog
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
oDlg := MSDialog():New(aCoors[1],aCoors[2],aCoors[3]-100,aCoors[4]-350,"Filtro de dados",,,,,,,,,.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Cria o conteiner onde serão colocados browse's
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
oFWLayer := FWLayer():New()
oFWLayer:init( oDlg, .f.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Divisao da tela em duas linhas de 50%
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
oFWLayer:addLine('Top'	,50,.f.)
oFWLayer:addLine('Down'	,100,.f.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ layer top e down
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
oTop  := oFWLayer:getLinePanel('Top')
oDown := oFWLayer:getLinePanel('Down')
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ mget
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
oGetDad 				:= msMGet():new(/*cAlias*/,0,3,/*uPar4*/,/*uPar5*/,/*uPar6*/,/*aCampos*/,{oTop:nTop,oTop:nLeft,oTop:nBottom,oTop:nRight/2},/*aCampos*/,/*nModelo*/,/*uPar11*/,/*uPar12*/,/*uPar13*/,oTop,/*lF3*/,/*lMemoria*/,.f.,/*caTela*/,/*lNoFolder*/,.t.,aField,/*aFolder*/,.t.,/*lNoMDIStretch*/,/*uPar25*/)
oGetDad:oBox:align 	:= CONTROL_ALIGN_ALLCLIENT
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ botoes
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
tButton():New(007,358, "Executar"	,oDown,{|| PLSEXEFIL(1,cPerg,oObjGrid,aMatCol,aMatLin) }, 040, 010,,,,.t.)
tButton():New(007,399, "Cancelar"	,oDown,{|| aMatLin := {}, PLSSELATU(oObjGrid,aMatLin) }, 040, 010,,,,.t.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ primeira pesquisa e monta header do grid
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PLSEXEFIL(0,cPerg,oObjGrid,aMatCol,aMatLin)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Browse
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
oObjGrid := PLSSELOPT("","Marca e Desmarca todos",aMatLin,aMatCol,K_Incluir,.t.,.t.,.f.,oDown,000,006,oDown:nHeight/4.7,oDown:nWidth/2)

oDlg:lCentered	:= .T.
oDlg:activate()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(nil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSEXEFIL  ³ Autor ³ Totvs			     ³ Data ³ 17.07.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa filtro de dados para selecao							 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSEXEFIL(nTp,cPerg,oObjGrid,aMatCol,aMatLin)
LOCAL cSql := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Monta query confirme cada filtro
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
do case
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ pagamento
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	case cPerg == "PLA470"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ define o nome de cada coluna
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		if nTp == 0
			aadd(aMatCol,{"Ope + Local + PEG"	,'@!',050,.t.} )
			aadd(aMatCol,{"Cod. Rda"			,'@!',040,.t.} )
			aadd(aMatCol,{"Nome da Rda"			,'@!',200,.t.} )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ query
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		else
			cSql := " SELECT BCI_CODOPE+BCI_CODLDP+BCI_CODPEG AS PEG,BCI_CODRDA,BCI_NOMRDA "
			cSql += "   FROM "+BCI->(retSQLName("BCI"))
			cSql += "  WHERE BCI_FILIAL = '"+xFilial("BCI")+"' "
			cSql += "    AND BCI_CODRDA BETWEEN '"+MV_PAR29+"' AND '"+MV_PAR30+"' "
			cSql += "    AND D_E_L_E_T_ = ' ' "
			cSql += " ORDER BY BCI_CODRDA "
		endIf
endCase
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ executa query
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if !empty(cSQL)
	cSQL := changeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRBFIL",.F.,.T.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ monta dados
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	aMatLin := {}
	while !TRBFIL->(eof())
		aadd(aMatLin,{TRBFIL->PEG,TRBFIL->BCI_CODRDA,TRBFIL->BCI_NOMRDA,.F.})
	TRBFIL->(dbSkip())
	endDo
	TRBFIL->(dbclosearea())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ atualiza browse
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	if len(aMatLin)>0
		PLSSELATU(oObjGrid,aMatLin)
	endIf
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(nil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSRETROT  ³ Autor ³ Totvs			     ³ Data ³ 17.07.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retona da aRotina a opcao de comportacao do menu				 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSRETROT(nOpc)
return(iIf(!empty(aRotina) .and. len(aRotina[1])>=4,aRotina[nOpc,4],0))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA090OD ºAutor  ³Microsiga           º Data ³  12/25/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSGUIJUR(cMenVar,lDireto)
LOCAL aCritJur 	:= {}
LOCAL lForcar  	:= .F.
local cVar  	:= ""
local lRet	    := .T.
DEFAULT lDireto := .F.

// Reinicia o registrador.
__aGuiJur := {.F.,.F.}

If cMenVar == "BE1_GUIJUR"
	If Type("M->BE1_GUIJUR")=="C"
		cVar := M->BE1_GUIJUR
	Endif

Elseif cMenVar == "B01_GUIJUR"
	If Type("M->B01_GUIJUR")=="C"
		cVar := M->B01_GUIJUR
	Endif

Elseif cMenVar == "BE4_GUIJUR"
	If Type("M->BE4_GUIJUR")=="C"
		cVar := M->BE4_GUIJUR
	Endif

Endif

If !Empty(cVar)
	If cVar == "1"
		If PLSPOSGLO(PLSINTPAD(),__aCdCri09Z[1],__aCdCri09Z[2],"1")

			If !BCT->( MsSeek(xFilial("BCT")+PlsIntPad()+__aCdCri09Z[1]) )
				If !lDireto
					MsgAlert("A critica não foi localizada: as regras da guia juridica não serão consideradas.")
				Endif

				// Registra que nao permitiu seguir em frente com a guia juridica.
				__aGuiJur[1] := .f.
				__aGuiJur[2] := .f.

				// Não permite continuar com guia = SIM.
				lRet := .F.
			Else
				AaDd(aCritJur,{__aCdCri09Z[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"",""})

				// Se definiu Auditoria, avisa que os procedimentos irao para auditoria
				If BCT->BCT_AUDITO == "1"
					AaDd(aCritJur,{""   ,"A guia será enviada para auditoria, conforme definição da crítica.","","","","",""}) //"Quantidade/Valor do procedimento"
				Endif

				// Permite forcar ?
				If !lDireto
					lForcar := BCT->BCT_PERFOR=="1"
					lForcou := PLSMOVCRI("1",{"","","",""},aCritJur,lForcar)
				Endif

				If lForcar .and. !lForcou
					If !lDireto
						MsgAlert("A critica não foi forçada: as regras da guia juridica não serão consideradas.")
					Endif
					// Registra que nao permitiu seguir em frente com a guia juridica.
					__aGuiJur[1] := .f.
					__aGuiJur[2] := .f.

					// Não permite continuar com guia = SIM.
					lRet := .F.
				Else
					// Registra que permitiu seguir em frente com a guia juridica.
					__aGuiJur[1] := .T.

					If BCT->BCT_AUDITO == "1"
						// Registra que deve mandar a guia pra auditoria.
						__aGuiJur[2] := .T.
					Endif
				Endif
			Endif
		Else
			If !lDireto
			    help("",1,"PLSGUIJU1")
			Endif

			// A critica nao esta ativa: registra que nao podera seguir em frente.
			__aGuiJur[1] := .f.
			__aGuiJur[2] := .f.

			// Não permite continuar com guia = SIM.
			lRet := .F.
		EndIf
	Else
		// Informou nao: registra que nao podera seguir em frente.
		__aGuiJur[1] := .f.
		__aGuiJur[2] := .f.
	Endif
EndIf


Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSXFUN   ºAutor  ³Microsiga           º Data ³  12/26/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsGetJur()
Return(__aGuiJur)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSTrbGer³ Autor ³ Microsiga     	     ³ Data ³ 03.06.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna Alias de trabalho DIOPS					       	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSTrbGer(cTipo)
Local aStru		:= {}
Local cArqTemp	:= ""
Local _aTotal
If cTipo=='1'

	_aTotal:= GetSldPlGer( MV_PAR13, MV_PAR02, MV_PAR03, "01", 10 , .T.,.T. ,'1', , , .F., , .T., "01", , , .T. )
Else

	_aTotal:= GetSldPlGer( MV_PAR12, MV_PAR02, MV_PAR03, "01", 10 , .T.,.T. ,'1', , , .F., , .T., "01", , , .T. )

Endif
//cTipo : 1=Intercambio ; 2=Corresponsabilidade
DEFAULT cTipo	:= ""

If Select("TRB") > 0
	TRB->(dbCloseArea())
EndIf

// Caso a query não retorne valor preencho as tags com valor DEFAULT

aadd(aStru,{"SALDO1" ,"N",016,2})
aadd(aStru,{"SALDO2" ,"N",016,2})
aadd(aStru,{"SALDO3" ,"N",016,2})
aadd(aStru,{"SALDO4" ,"N",016,2})

cArqTemp := CriaTrab( aStru, .T. )
DbUseArea(.T.,,cArqTemp,"TRB",.T.)
If _aTotal[1,4]+_aTotal[2,4]+_aTotal[3,4]+_aTotal[4,4] +_aTotal[6,4]+_aTotal[7,4]> 0

	DbSelectArea("TRB")
	TRB->(RecLock("TRB",.T.))
	TRB->SALDO1 := Iif(cTipo=="1",_aTotal[3,4],_aTotal[1,4])
	TRB->SALDO2 := Iif(cTipo=="1",_aTotal[4,4],_aTotal[2,4])
	TRB->SALDO3 := Iif(cTipo=="1",_aTotal[6,4],0)
	TRB->SALDO4 := Iif(cTipo=="1",_aTotal[7,4],0)

	TRB->(MsUnlock())
Endif


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSXFUN   ºAutor  ³Microsiga           º Data ³  05/28/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSPISCOF(ddataini,ddatafim,cAlias)

Local cQuery:=" "
Local cModo 	:= GetNewPar("MV_PLEFDCO","1")		// Metodo de cálculo: 1-pelas NF´s - 2-pelas contas contábeis
DEFAULT ddataini:=ddatabase
DEFAULT ddatafim:=ddatabase
DEFAULT cAlias := "TRB"

If cModo == '2'		// Modo 2 - cálculo pelas contas contábeis
	cQuery:=" SELECT B0I_BLOCOI CLASS, B0I_CONTA CONTA, B0I_INFO INFO, "
	If AllTrim(TCGetDB()) <> "MSSQL"
		cQuery += " DECODE(B0I_IDCMP,'1',B0I_VALOR, DECODE(B0I_IDCMP,'2',B0I_VDEGER,B0I_VDEESP) ) VALOR, "
	Else
		cQuery += " CASE B0I_IDCMP WHEN '1' THEN B0I_VALOR ELSE CASE B0I_IDCMP WHEN '2' THEN B0I_VDEGER ELSE B0I_VDEESP END END VALOR, "
	Endif
	cQuery+=" 'XXXXXXXXX' NOTA, 'XXX' SERIE, B0I_CST CSTPIS, 'XXXXXX' CLIENTE,"
	cQuery+=" 'XX' LOJA, B0I_NATREC NATREC, B0I_CNATRE CNATREC, B0I_GRPNAT GRUPONC, B0I_DTFIMN DTFIMNT, "
	cQuery+=" B0I_ALQPIS ALIQPIS, B0I_ALQCOF ALIQCOF  "
	cQuery+=" FROM "+RetSqlName("B0I") + " B0I "
	cQuery+=" WHERE B0I_TPREG = '3'  AND  "
	cQuery+=" B0I.D_E_L_E_T_= ' '  "

Else				// Modo 1 - cálculo pelas NF´s emitidas

	If BFQ->(FieldPos("BFQ_BLOCOI"))<= 0
		Return(.F.)
	Endif
	//FT_FILIAL+FT_TIPOMOV+FT_SERIE+FT_NFISCAL+FT_CLIEFOR+FT_LOJA+FT_ITEM+FT_PRODUTO
	cQuery:= " SELECT BFQ_BLOCOI CLASS, BM1_TIPO TIPO , BM1_VALOR VALOR , BM1_PREFIX PREFIXO, BM1_NUMTIT NUMERO, BM1_TIPTIT TIPTIT, BM1_CODTES TES,"
	cQuery+=" BM1_DOCSF2 NOTA,BM1_SERSF2 SERIE, BM1_CSTCOF CSTCOF, BM1_CSTPIS CSTPIS, BM1_NATURE NATUREZA,D2_CLIENTE CLIENTE, D2_LOJA LOJA, "
	cQuery+=" FT_TNATREC NATREC, FT_CNATREC CNATREC, FT_GRUPONC GRUPONC,FT_DTFIMNT DTFIMNT, FT_ALIQPIS ALIQPIS, FT_ALIQCOF ALIQCOF,  "
	cQuery+=" '' CONTA, '' INFO FROM "+RetSqlName("BM1") + " BM1 "
	cQuery+=" INNER JOIN " +RetSqlName("BFQ")+" BFQ  ON   BFQ_FILIAL ='"+Xfilial('BFQ')+"' AND  BFQ_CODINT=BM1_CODINT  AND BFQ_PROPRI||BFQ_CODLAN=BM1_CODTIP AND  "
	cQuery+=" BFQ.D_E_L_E_T_=' '  "
	cQuery+=" LEFT JOIN " +RetSqlName("SD2")+" SD2  ON   D2_FILIAL ='"+Xfilial('SD2')+"' AND  D2_NUMSEQ=BM1_SEQSD2 AND "
	cQuery+=" SD2.D_E_L_E_T_=' '  "
	cQuery+=" LEFT JOIN " +RetSqlName("SFT")+" SFT  ON   FT_FILIAL ='"+Xfilial('SFT')+"' AND FT_SERIE=BM1_SERSF2 AND FT_NFISCAL=BM1_DOCSF2 AND "
	cQuery+=" FT_CLIEFOR=D2_CLIENTE AND FT_LOJA=D2_LOJA AND FT_PRODUTO=D2_COD AND FT_ITEM= D2_ITEM AND FT_TIPOMOV='S' AND "
	cQuery+=" SFT.D_E_L_E_T_=' '  "
	cQuery+=" WHERE  BM1_MES BETWEEN '"+Substr(dtos(ddataini),5,2)+"' AND '"+Substr(dtos(ddatafim),5,2)+"' AND  "
	cQuery+=" BM1_ANO  BETWEEN '"+Substr(dtos(ddataini),1,4)+"' AND '"+Substr(dtos(ddatafim),1,4)+"' AND  "
	cQuery+=" BM1_DOCSF2 <> ' '  AND  "
	cQuery+=" BM1.D_E_L_E_T_= ' '  "

	cQuery+= " UNION "

	cQuery+= " SELECT BFQ_BLOCOI CLASS, BM1_TIPO   TIPO,  BM1_VALOR  VALOR, BM1_PREFIX PREFIXO, BM1_NUMTIT NUMERO,  BM1_TIPTIT TIPTIT, BM1_CODTES TES,"
	cQuery+="  BM1_DOCSF2 NOTA, BM1_SERSF2 SERIE, BM1_CSTCOF CSTCOF, BM1_CSTPIS CSTPIS, BM1_NATURE NATUREZA, E1_CLIENTE CLIENTE, E1_LOJA    LOJA, "
	cQuery+="  ED_TABCCZ NATREC, ED_CODCCZ CNATREC, ED_GRUCCZ GRUPONC, ED_DTFCCZ DTFIMNT,ED_PCAPPIS ALIQPIS, ED_PCAPCOF ALIQCOF, "
	cQuery+="  '' CONTA, '' INFO FROM  "+RetSqlName("BM1")+" BM1"
	cQuery+="  INNER JOIN "+RetSqlName("BFQ")+" BFQ  ON BFQ_FILIAL = '"+Xfilial("BFQ")+"' AND BFQ_CODINT = BM1_CODINT  AND BFQ_PROPRI|| BFQ_CODLAN = BM1_CODTIP AND"
	cQuery+="  BFQ.D_E_L_E_T_ = ' ' "
	cQuery+="  LEFT JOIN "+RetSqlName("SE1")+" SE1 ON E1_FILIAL = '"+xFilial("SE1")+"'   AND E1_PREFIXO = BM1_PREFIX AND E1_NUM = BM1_NUMTIT AND E1_TIPO = BM1_TIPTIT 	AND"
	cQuery+="  E1_PARCELA = BM1_PARCEL AND "
	cQuery+="  SE1.D_E_L_E_T_ = ' ' "
	cQuery+="  LEFT JOIN "+RetSqlName("SED")+" SED ON ED_FILIAL = '"+xFilial("SED")+"'  AND ED_CODIGO = E1_NATUREZ  AND SED.D_E_L_E_T_ = ' ' "
	cQuery+=" WHERE  BM1_MES BETWEEN '"+Substr(dtos(ddataini),5,2)+"' AND '"+Substr(dtos(ddatafim),5,2)+"' AND  "
	cQuery+=" BM1_ANO  BETWEEN '"+Substr(dtos(ddataini),1,4)+"' AND '"+Substr(dtos(ddatafim),1,4)+"' AND  "
	cQuery+=" BM1_DOCSF2 = ' '  AND  "
	cQuery+=" BM1.D_E_L_E_T_= ' '  "

EndIf

cQuery := ChangeQuery(cQuery)
If Select(cAlias) > 0
	&(cAlias+"->")(dbCloseArea())
EndIf
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.F.,.T.)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLQDOAUX  ºAutor  ³Microsiga           º Data ³  07/22/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna informação para o Quadro Auxiliar de Eventos- DIOPS º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Function PLQDOAUX(ddataIni,dDatafim)

Local cSqlTmp:= " "
Local cSql := " "
Local cSqlRee:= " "
Local cCtpl14 := GetNewPar('MV_PLCT14','OPE')
Local cAnoIni :=Alltrim(Str(year(ddataIni)))
Local cMesIni :='01'
Local cAnoFin :=Alltrim(Str(year(ddatafim)))
Local cMesFin :=Alltrim(Strzero(Month(ddatafim),2))
Local cClas,cModPag,cBi3ApoSrg,cBi3TipCon,cBi3Tipo,cBi3CodSeg,cBi3ModPag,cTpPlan, cLei
LOCAL cDataBase := ""
Local nHandle  := 0
Local nHandle1 := 0
Local nHandle2 := 0
Local nHandle3 := 0

//Individual familiar
Local _bIndalei		:= {{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0}}
Local _aIndalei		:= {{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0}}
Local _bIndplei		:= {{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0}}
Local _aIndplei		:= {{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0}}


//Coletivo por adesão
Local _bColalei		:= {{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0}}
Local _aColalei		:= {{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0}}
Local _bColplei		:= {{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0}}
Local _aColplei		:= {{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0}}

// Coletivo empresarial

Local _bEmpalei		:= {{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0}}
Local _aEmpalei		:= {{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0}}
Local _bEmpplei		:= {{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0}}
Local _aEmpplei		:= {{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0},;
{0,0,0,0,0,0}}

Local aRet:={}
Local cDir := ALLTRIM(MV_PAR16)

/*/
cSQL := "SELECT BD7_CODPLA, BD7_CODPAD, BD7_CODPRO,BD7_ORIMOV, (BD7_VLRPAG-BD7_VLRTPF) VALORCUSTO, R_E_C_N_O_ RECBD7 FROM "+RetSQLName("BD7")+"  WHERE "
cSQL += "BD7_FILIAL = '"+xFilial("BD7")+"' AND "
cSQL += "BD7_NUMLOT >= '" + cAnoIni  + cMesIni  + "0000' AND BD7_NUMLOT <= '" + cAnoFin  + cMesFin+"9999' AND "
cSQL += "BD7.BD7_BLOPAG <> '1' AND "
cSQL += RetSQLName("BD7")+".D_E_L_E_T_ = ''"
/*/
cDataBase := AllTrim(TCGetDB())
cSQL := "SELECT 'GUI' ALIAS, BD7_CODOPE CODOPE,BD7_CODEMP CODEMP,BD7_MATRIC MATRIC,BD7_TIPREG TIPREG,  BD7_CODPAD CODPAD, BD7_CODPRO CODPRO,BD7_ORIMOV ORIMOV, '' TPUNIM, "
cSQL += "BD7_CODRDA CODRDA, (BD7_VLRPAG-BD7_VLRTPF) VALORCUSTO, R_E_C_N_O_ NUMREG  FROM "+RetSqlName('BD7')+" WHERE "
cSQL += " BD7_FILIAL = '"+xFilial('BD7')+"'  "
cSQL += " AND BD7_NUMLOT >= '" + cAnoIni  + cMesIni  + "0000' AND BD7_NUMLOT <= '" + cAnoFin  + cMesFin+"9999' "
cSQL += " AND BD7_BLOPAG <> '1'  "
cSQL += "AND D_E_L_E_T_ = '' "

cSQL += " UNION "

cSQL += " SELECT 'BGQ' ALIAS, BGQ_CODOPE CODOPE,BGQ_CODEMP CODEMP,BGQ_MATRIC MATRIC, BGQ_CODLAN TIPREG, '' CODPAD, ' ' CODPRO, ' ' ORIMOV, BGQ_TPUNIM TPUNIM, "
If cDataBase <> "MSSQL"
	cSQL += " BGQ_CODIGO CODRDA, SUM(DECODE(BBB_TIPSER,1,-1*BGQ_VALOR,BGQ_VALOR)) VALORCUSTO, 0 NUMREG "
Else
	cSQL += " BGQ_CODIGO CODRDA, SUM(CASE BBB_TIPSER WHEN 1 THEN -1*BGQ_VALOR ELSE BGQ_VALOR END) VALORCUSTO, 0 NUMREG "
Endif
cSQL += " FROM "+RetSqlName('BGQ')+" BGQ, "+RetSqlName('BBB')+" BBB "
//cSQL += " WHERE BGQ.BGQ_CODLAN <> '050' "  especifico CABERJ
cSQL += " WHERE BBB.BBB_FILIAL = '"+xFilial("BBB")+"' "
cSQL += " AND BBB.BBB_CODSER = BGQ.BGQ_CODLAN "
cSQL += " AND BGQ.BGQ_NUMLOT >= '" + cAnoIni  + cMesIni  + "0000' AND BGQ.BGQ_NUMLOT <= '" + cAnoFin  + cMesFin+"9999'  "
cSQL += " AND BGQ.BGQ_TPUNIM <> '"+SPACE(len(BGQ->BGQ_TPUNIM))+"' "
cSQL += " AND BGQ.D_E_L_E_T_ = ' ' "
cSQL += " AND BBB.D_E_L_E_T_ = ' ' "
If Existblock("PLQDFILBGQ")
	cSql +=Execblock("PLQDFILBGQ",.F.,.F.) //BGQ.BGQ_CODLAN <> '050' "  especifico CABERJ
Endif
cSQL += "GROUP BY BGQ_CODOPE,BGQ_CODEMP ,BGQ_MATRIC,BGQ_CODLAN, BGQ_CODIGO, BGQ_TPUNIM "

cSQL+= "UNION "

cSQL+= "SELECT 'OPM' ALIAS, BD6_CODOPE CODOPE,BD6_CODEMP CODEMP,BD6_MATRIC MATRIC,BD6_TIPREG TIPREG , BD6_CODPAD CODPAD, BD6_CODPRO CODPRO,'' ORIMOV, '' TPUNIM, "
cSQL+= "BD6_CODRDA CODRDA, SUM((D1_TOTAL -D1_VALDESC - BD6_VLRPF))  VALORCUSTO, 0 NUMREG "
cSQL+= "FROM "+RetSqlName('B19')+" B19, "+RetSqlName('SD1')+" SD1,"+RetSqlName('SF1')+" SF1, "+RetSqlName('BD6')+" BD6 "
cSQL+= "WHERE  "
cSQL+= "SF1.F1_EMISSAO BETWEEN '"+DTOS(DDATAINI)+"' AND '"+DTOS(DDATAFIM)+"' "
cSQL+= " AND SD1.D1_DOC = SF1.F1_DOC "
cSQL+= " AND B19.B19_DOC = SD1.D1_DOC "
cSQL+= " AND SD1.D1_ITEM = B19.B19_ITEM "
cSQL+= " AND BD6.BD6_FILIAL = '"+xFilial('BD6')+"' "
If cDataBase <> "MSSQL"
	cSQL+= " AND BD6_CODOPE = SubStr(B19_GUIA,01,04) "
	cSQL+= " AND BD6_CODLDP = SubStr(B19_GUIA,05,04) "
	cSQL+= " AND BD6_CODPEG = SubStr(B19_GUIA,09,08) "
	cSQL+= " AND BD6_NUMERO = SubStr(B19_GUIA,17,08) "
	cSQL+= " AND BD6_ORIMOV = SubStr(B19_GUIA,25,01) "
	cSQL+= " AND BD6_SEQUEN = SubStr(B19_GUIA,26,03) "
Else
	cSQL+= " AND BD6_CODOPE = SubString(B19_GUIA,01,04) "
	cSQL+= " AND BD6_CODLDP = SubString(B19_GUIA,05,04) "
	cSQL+= " AND BD6_CODPEG = SubString(B19_GUIA,09,08) "
	cSQL+= " AND BD6_NUMERO = SubString(B19_GUIA,17,08) "
	cSQL+= " AND BD6_ORIMOV = SubString(B19_GUIA,25,01) "
	cSQL+= " AND BD6_SEQUEN = SubString(B19_GUIA,26,03) "
Endif
cSQL+= " AND BD6_FASE IN (3,4) "
cSQL+= " AND B19.D_E_L_E_T_ = ' ' "
cSQL+= " AND SD1.D_E_L_E_T_ = ' ' "
cSQL+= " AND SF1.D_E_L_E_T_ = ' ' "
cSQL+= " AND BD6.D_E_L_E_T_ = ' ' "
cSQL+= " GROUP BY BD6_CODOPE,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG,BD6_CODPAD, BD6_CODPRO,BD6_CODRDA  "

cSQL+= "UNION "


cSQL+= " SELECT 'REE' ALIAS, B44_OPEUSR CODOPE, B44_CODEMP CODEMP, B44_MATRIC MATRIC, B44_TIPREG TIPREG, B45_CODPAD CODPAD, B45_CODPRO CODPRO, ' ' ORIMOV, '' TPUNIM, "
cSQL+= " '' CODRDA, SUM(B45_VLRPAG) VALORCUSTO, 0 NUMREG "
cSQL+= " FROM "+RetSqlName('B44')+" B44," +RetSqlName('B45')+" B45, "+RetSqlName('SE1')+" SE1 "
cSQL+= " WHERE B45_FILIAL='"+xFilial('B45')+"'  "
cSQL+= " AND B44_FILIAL='"+xFilial('B44')+"' "
cSQL+= " AND E1_FILIAL='"+xFilial('SE1')+"' "

If Existblock("PLQDFILREE")
	cSql +=Execblock("PLQDFILREE",.F.,.F.)    ////cSQL+= " AND E1_PREFIXO='RLE' "
Endif
cSQL+= " AND B44_CODLDP=B45_CODLDP "
cSQL+= " AND B44_CODPEG=B45_CODPEG "
cSQL+= " AND B44_NUMAUT=B45_NUMAUT "
cSQL+= " AND B44_PREFIX =E1_PREFIXO "
cSQL+= " AND B44_NUM=E1_NUM "
cSQL+= " AND B44.D_E_L_E_T_ = ' ' "
cSQL+= " AND B45.D_E_L_E_T_=' ' "
cSQL+= " AND SE1.D_E_L_E_T_=' '  "
cSql+="  AND E1_EMISSAO BETWEEN '"+dtos(ddataini)+"' AND '"+dtos(ddatafim)+"' "
cSQL+= " GROUP BY  B44_OPEUSR, B44_CODEMP,B44_MATRIC, B44_TIPREG, B45_CODPAD, B45_CODPRO "

cSQL+= " ORDER BY ALIAS "


cSQL := ChangeQuery(cSql)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"PLQDOAUX",.T.,.F.)
TcSetField("PLQDOAUX", 'VALORCUSTO', 'N', 18, 2)


If PLQDOAUX->(!EOF())
	If MV_PAR15 == 1
		// criar arquivo texto vazio a partir do root path no servidor
		nHandle := FCREATE(cDir+"\TRBGUIAS.txt")
		If nHandle = -1
			conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
		EndIf
		nHandle1 := FCREATE(cDir+"\TRBRREMB.txt")
		If nHandle1 = -1
			conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
		EndIf
		nHandle2 := FCREATE(cDir+"\TRBOPME.txt")
		If nHandle2 = -1
			conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
		EndIf
		nHandle3 := FCREATE(cDir+"\TRBBGQ.txt")
		If nHandle3 = -1
			conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
		EndIf

	EndIf
Endif


While PLQDOAUX->(!EOF())
	//BD7->(DBGOTO(PLQDOAUX->RECBD7))

	BA1->(DbSetOrder(2))
	If BA1->(Dbseek(xFilial("BA1")+ PLQDOAUX->(CODOPE+CODEMP+MATRIC+TIPREG))) //BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO

		BA3->(Dbseek(xFilial("BA3")+ PLQDOAUX->(CODOPE+CODEMP+MATRIC))) //BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³POSICIONAR PRODUTO - BUSCAR BI3           		³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(BA1->BA1_CODPLA)
			cPlano	:= BA3->BA3_CODPLA+BA3->BA3_VERSAO
			cCodPla := BA3->BA3_CODPLA
			cOpeOri := BA3->BA3_CODINT
		Else
			cPlano	:= BA1->BA1_CODPLA+BA1->BA1_VERSAO
			cCodPla := BA1->BA1_CODPLA
			cOpeOri := BA1->BA1_OPEORI
		EndIf
	Else
		cPlano	:= ""
		cCodPla := ""
	Endif

	If Select('TRBBI3') > 0
		TRBBI3->(dbCloseArea())
	EndIf
	cSqlTmp	:= "SELECT BI3_MODPAG, BI3_APOSRG, BI3_TIPCON, BI3_TIPO, BI3_CODSEG, BI3_TPBEN FROM "
	cSqlTmp += RetSqlName('BI3')+" WHERE BI3_FILIAL = '"
	cSqlTmp	+= xFilial('BI3')+"' AND BI3_CODINT = '"+PLSINTPAD()+"' AND "
	csqlTmp	+= "BI3_CODIGO = '"+cCodPla+"' AND BI3_VERSAO = '"+SUBS(cPlano, Len(cCodPla)+1 )
	cSqlTmp	+= "' AND D_E_L_E_T_ = ' ' "
	cSqlTmp	:= ChangeQuery(cSqlTmp)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSqlTmp),"TRBBI3",.T.,.F.)

	If TRBBI3->(!EOF())

		cBi3ApoSrg := TRBBI3->BI3_APOSRG
		cBi3TipCon := TRBBI3->BI3_TIPCON
		cBi3Tipo   := TRBBI3->BI3_TIPO
		cBi3CodSeg := TRBBI3->BI3_CODSEG
		cBi3ModPag := TRBBI3->BI3_MODPAG
	Endif

	TRBBI3->(dbCloseArea())

	cModPag	:= IIf( AllTrim(cBi3ModPag) $'1', '1', '2' )   // 1- preço pre estabelecido / 2- preço pos estabelecido


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tipo de Plano:       ³
	//³Individual/familiar; ³
	//³Coletivo por Adesão; ³
	//³Coletivo empresarial.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If cBi3Tipo == "1"	//BI3_TIPO => 1=Pessoa Fisica;2=Pessoa Juridica;3=Ambas
		cTpPlan := "ind"	// 1 - Individual / Familiar
	Else
		/*/	BII->(dbSeek(xFilial("BII")+cBi3TipCon))
		If Select('TRBBII') > 0
			TRBBII->(dbCloseArea())
		EndIf
		cSqlTmp := "SELECT BII_TIPPLA FROM "
		cSqlTmp += RetSqlName('BII')+" WHERE BII_FILIAL = '"
		cSqlTmp	+= xFilial('BII')+"' AND BII_CODIGO = '"+cBi3TipCon
		cSqlTmp	+= "' AND D_E_L_E_T_ = ' ' "
		cSqlTmp	:= ChangeQuery(cSqlTmp)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSqlTmp),"TRBBII",.T.,.F.)
        /*/


		cTpPlan	:= IIF(cBi3TipCon=='2',"Col","Emp")		// 1=Individual/familiar;2=Coletivo Empresarial;3=Coletivo Adesao

		//TRBBII->(dbCloseArea())
	Endif



	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Antes da Lei (Não regulamentado);³
	//³Após Lei (Regulamentado)         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	clei	:= IIf( cBi3ApoSrg == '1', 'plei', 'alei' )


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Classificação do procedimento:³
	//³Consulta Médica;              ³
	//³Exames;                       ³
	//³Terapias;                     ³
	//³Internações;                  ³
	//³Outros atendimentos;          ³
	//³Demais despesas.              ³
	//³                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cClas := IIF(PLQDOAUX->ALIAS =='BGQ',PLQDOAUX->TPUNIM, IIF(!EMPTY(PLQDOAUX->CODPRO),PlTpServ(,PLQDOAUX->CODPAD,PLQDOAUX->CODPRO),""))

	If cClas $ "01" // consulta
		nCategoria := 1
	ElseIf cClas $ "02/03"//exames
		nCategoria := 2
	ElseIf cClas $ "04/05"  //terapias
		nCategoria := 3
	ElseIf cClas $ "06/07/08/09/10/11" .OR. PLQDOAUX->ALIAS ='OPM' //internações
		nCategoria := 4
	ElseIf cClas ="12"
		nCategoria := 5
	Else
		nCategoria := 6
	Endif

	IF PLQDOAUX->ALIAS =='GUI'
		BD7->(dbGoto(PLQDOAUX->NUMREG))
		//BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_SITUAC + BD5_FASE + dtos(BD5_DATPRO) + BD5_OPERDA + BD5_CODRDA
		If BD7->BD7_TIPGUI <>'03'
			If BD5->(DbSeek(Xfilial("BD5")+BD7->BD7_CODOPE+BD7->BD7_CODLDP+BD7->BD7_CODPEG+BD7->BD7_NUMERO )) .and. !Empty(BD5->BD5_GUIINT)
				nCategoria := 4
			Endif
		Endif
	ENDIF

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ¿
	//³Tipo de Rede :      ³
	//³Rede Própria        ³
	//³Rede Contratada     ³
	//³Reembolso           ³
	//³Intercâmbio Eventual³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ù

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REDE DE ATENDIMENTO  -   BUSCAR DO BAU           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Select('TRBBAU') > 0
		TRBBAU->(dbCloseArea())
	EndIf
	cSqlTmp := "SELECT BAU_EST, BAU_TIPPRE, BAU_COPCRE, BAU_RECPRO FROM "
	cSqlTmp += RetSqlName('BAU')+" WHERE BAU_FILIAL = '"
	cSqlTmp	+= xFilial('BAU')+"' AND BAU_CODIGO = '"+ PLQDOAUX->CODRDA
	cSqlTmp	+= "' AND D_E_L_E_T_ = ' ' "

    cSqlTmp:=ChangeQuery(cSqlTmp)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSqlTmp),"TRBBAU",.T.,.F.)



	cBauEst		:= TRBBAU->BAU_EST
	cBauTipPre	:= TRBBAU->BAU_TIPPRE
	cBauCopCre	:= TRBBAU->BAU_COPCRE
	cBauRecPro	:= TRBBAU->BAU_RECPRO

	TRBBAU->(dbCloseArea())


	Do Case

		Case PLQDOAUX->ALIAS ='REE'
			nTpRede:= 3 // reembolso

		Case cBauCopCre $ '1/3'  .or. ( cBauCopCre $ '2' .and. cBauRecPro $ '1' )
			nTpRede:= 1        // rede própria

		Case cBauCopCre == '2'
			nTpRede:= 2  //rede conveniada

			// Nao Cooperados - Todas as classes...

		Case cBauTipPre $ cCtpl14
			nTpRede:= 4 // intercambio
			// Outras opcoes
		OtherWise
			nTpRede	:= 0

	EndCase

	If cModPag == "1"   //pre pagamento

		bExec := &("{|| _b"+Alltrim(cTpPLan)+Alltrim(cLei)+"[nTpRede][nCategoria] += PLQDOAUX->VALORCUSTO }")
        Eval(bExec)
    Else
		bExec := &("{|| _a"+Alltrim(cTpPLan)+Alltrim(cLei)+"[nTpRede][nCategoria] += PLQDOAUX->VALORCUSTO }")
        Eval(bExec)
	Endif

	If MV_PAR15 == 1 .and. nHandle > 0 .and. PLQDOAUX->ALIAS=="GUI"
		cStr := Str(PLQDOAUX->NUMREG,20,0)+';'+PLQDOAUX->ALIAS+';'+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)+";"+BD7->BD7_SEQUEN+";"+BD7->BD7_CODPAD+";"
		cStr += BD7->BD7_CODPRO+";"+BD7->BD7_CODUNM+";"+Str(PLQDOAUX->VALORCUSTO,20,2)
		FWrite(nHandle, cStr + CRLF)
	EndIf

	If MV_PAR15 == 1 .and. nHandle1 > 0 .and. PLQDOAUX->ALIAS=="REE"
		cStr:= Str(PLQDOAUX->NUMREG,20,0)+";"+ PLQDOAUX->ALIAS+";"+PLQDOAUX->CODOPE+";"+PLQDOAUX->CODEMP+";"+PLQDOAUX->MATRIC+";"+PLQDOAUX->TIPREG+";"
		cStr+= PLQDOAUX->CODPAD+";"+PLQDOAUX->CODPRO+";"+Str(PLQDOAUX->VALORCUSTO,20,2)
		FWrite(nHandle1, cStr + CRLF)
	EndIf

	If MV_PAR15 == 1 .and. nHandle2 > 0 .and. PLQDOAUX->ALIAS=="OPM"
		cStr:= Str(PLQDOAUX->NUMREG,20,0)+";"+PLQDOAUX->ALIAS+";"+ PLQDOAUX->CODOPE+";"+PLQDOAUX->CODEMP+";"+PLQDOAUX->MATRIC+";"
		cStr+= PLQDOAUX->TIPREG+";"+PLQDOAUX->CODPAD+";"+PLQDOAUX->CODPRO+";"+PLQDOAUX->CODRDA+";"+Str(PLQDOAUX->VALORCUSTO,20,2)
		FWrite(nHandle2, cStr + CRLF)
	EndIf

	If MV_PAR15 == 1 .and. nHandle3 > 0 .and. PLQDOAUX->ALIAS=="BGQ"
		cStr :=Str(PLQDOAUX->NUMREG,20,0)+';'+PLQDOAUX->ALIAS+';'+PLQDOAUX->CODOPE+";"+PLQDOAUX->CODEMP+";"+PLQDOAUX->MATRIC+";"
		cStr+=  PLQDOAUX->TIPREG+";"+PLQDOAUX->TPUNIM+";"+PLQDOAUX->CODRDA+";"+Str(PLQDOAUX->VALORCUSTO,20,2)
		FWrite(nHandle3, cStr + CRLF)
	EndIf

	PLQDOAUX->(Dbskip())
Enddo
PLQDOAUX->(DbCloseArea())

If MV_PAR15 == 1 .and. nHandle > 0
	FClose(nHandle)
EndIf

If MV_PAR15 == 1 .and. nHandle1 > 0
	FClose(nHandle1)
EndIf
If MV_PAR15 == 1 .and. nHandle2 > 0
	FClose(nHandle2)
EndIf

If MV_PAR15 == 1 .and. nHandle3 > 0
	FClose(nHandle3)
EndIf

aRet:={_bIndalei, _aIndalei,_bIndplei,_aIndplei,_bColalei,_aColalei,_bColplei,_aColplei,_bEmpalei,_aEmpalei,_bEmpplei,_aEmpplei}
//BGQ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ ponto de entrada para manipular dados  do Quadro Auxiliar de Eventos- DIOPS
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if ExistBlock("PLSQDROEVE")
	aRetItens:=aClone(aRet)
	aRet 		:= ExecBlock("PLSQDROEVE",.f.,.f.,{aRet})
	If Len(aRet)>0 .and. Valtype(aRet)="A"
		aRet:=aClone(aRetItens)
	Endif
endIf
Return(aRet )

/*/{Protheus.doc} PLSAMSKTB
Monta mascara virtualmente. Utilizado no campo BR8_CODPRO

@author Totvs
@since 11/02/14
@version 1.0
/*/
function PLSAMSKTB(cTipo,cCodTabPro,cOri)
local	cMascara	:= "@R "
local	cRet		:= ''
local	nRecBF8	:= BF8->(Recno())

default cCodTabPro	:= if(cTipo=="B",BR8->BR8_CODPAD,BR8->BR8_CODPSA)
default cOri       := "G"

BF8->(dbClearFilter())
BF8->(dbSetOrder(1))

if ! BF8->(msSeek(xFilial("BF8")+cCodTabPro))
	if cOri == "G"
		cRet := "@!"+"%C"
	else
		cRet := "@!"
	endIf
	return(cRet)
endIf

while ! BF8->(Eof()) .And. BF8->(BF8_FILIAL+BF8_CODINT+BF8_CODIGO) == xFilial("BF8")+cCodTabPro
	cMascara += replicate("!",val(BF8->BF8_DIGITO))+BF8->BF8_SEPARA
	BF8->(dbSkip())
endDo

BF8->(dbGoTo(nRecBF8))

if cOri == "G"
	cRet := cMascara+"%C"
else
	cRet := cMascara
endIf

return(cRet)

/*/{Protheus.doc} PLBA8VLDP
Valida o codigo do procedimento da TDE.
(Executada no valido do campo BA8_CODPRO)

@author Totvs
@since 11/02/14
@version 1.0
/*/
function PLBA8VLDP()

local lRet 	:= .T.
local cChar	:= ""
local nInd	:= 0
local _nTamCod := PLSRETCT()
Local _nTamSDg := Len(allTrim(M->BA8_CODPRO))
Local _nTamField := TamSX3("BA8_CODPRO")[1]
Local cTmp := ""
LOCAL nOrdBA8 := BA8->(INDEXORD())

IF lRet

	//*******
	//_nTamCod variavel private definida no PLSABA8V
	//*******
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Verifico se todos os caracteres sao numeros
	//³ Apenas caso o tipo de tabela tenha digito verificador
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If  lTemDig
		For nInd := 1 to len(rtrim(M->BA8_CODPRO))
			cChar := subStr(M->BA8_CODPRO,nInd,1)
			If isAlpha(cChar)
				Help(" ", 1, "ONLYNUM")
				lRet 	:= .F.
				EXIT
			EndIf
		Next
		IF lRet
			If _nTamSDg <> _nTamCod

				//Valida se codigo digitado + digito atinge o tamanho pre-determinado.
				If _nTamSDg+1 <> _nTamCod
					If Alltrim(FunName())=="PLSA140"
						MsgAlert("Tamanho do Codigo Maior ou Menor que o parametrizado na estrutura")//"Tamanho do Codigo Maior ou Menor que o parametrizado na estrutura"
					Endif
					lRet 	:= .F.
				Else

					If Val(GetVersao(.F.)) >= 12 //Valida versão 12
						M->BA8_CODPRO := subs(allTrim(M->BA8_CODPRO),1,_nTamCod) + modulo11(M->BA8_CODPRO)
					Else

						If Alltrim(FunName())=="PLSA140"
							cTmp := (substr(allTrim(M->BA8_CODPRO),1,_nTamCod) + modulo11(M->BA8_CODPRO))
							M->BA8_CODPRO := cTmp+Space(_nTamField-Len(cTmp))
						Else
							//Rotinas em MVC nao suportam atribuicao direta. Modificar diretamente o Model.
							oModel := FWModelActive()
							oModel:SetValue( 'PLSABA8MMD', 'BA8_CODPRO', (substr(allTrim(M->BA8_CODPRO),1,_nTamCod) + modulo11(M->BA8_CODPRO)))

						Endif
					Endif
				ENDIF
			Endif
		Else
			If substr(allTrim(M->BA8_CODPRO),_nTamSDg,1) <> Alltrim(modulo11(substr(allTrim(M->BA8_CODPRO),1,_nTamCod-1)))
				If Alltrim(FunName())=="PLSA140"
					MsgAlert("Digito verificador informado inválido")//"Digito verificador informado inválido"
				Endif
				lRet 	:= .F.
			Else
				If Alltrim(FunName())<>"PLSA140"
					//Rotinas em MVC nao suportam atribuicao direta. Modificar diretamente o Model.
					oModel := FWModelActive()
					oModel:SetValue( 'PLSABA8MMD', 'BA8_CODPRO', allTrim(M->BA8_CODPRO))
				Endif
			Endif
		Endif

	else
		If _nTamSDg <> _nTamCod
			If Alltrim(FunName())=="PLSA140"
				MsgAlert("Tamanho do Codigo Maior ou Menor que o parametrizado na estrutura")//"Tamanho do Codigo Maior ou Menor que o parametrizado na estrutura"
			Endif
			lRet 	:= .F.
		EndIf
	EndIf
ENDIF
IF lRet
	BA8->(DBSETORDER(4))
	IF BA8->(DBSEEK(XFILIAL("BA8")+M->(BA8_CODPRO+BA8_CODTAB)))
		ALERT("Não é permitido incluir Procedimento já cadastrado !")
		lRet 	:= .F.
	ENDIF
	IF nOrdBA8 <> 4
		BA8->(DBSETORDER(nOrdBA8))
	ENDIF
ENDIF

return(lRet)

/*/{Protheus.doc} PLBA8VldVi
Verifica se a vigencia informada e inferior a data final de,
uma vigencia ja informada.
(Executada no valido do campo BD4_VIGINI e BD4_VIGFIM)

@author Totvs
@since 11/02/14
@version 1.0
/*/
function PLBA8VldVi(dData,cUnidade,cOpe)
local lRet		:= .t.
local aArea 		:= BD4->(getArea())
local nRecBD4		:= iif(inclui,0,BD4->(recno()))

default dData   	:= ""
default cUnidade	:= ""
default cOpe    := ""

if empty(cUnidade)
    PLShelp(STR0076)//"Informe a Unidade de Medida"
    lRet := .f.
endIf

if lRet .and. cOpe == "I" .and. !empty(dData) .and. !empty(M->BD4_VIGFIM) .and. dData > M->BD4_VIGFIM
    PLShelp(STR0077)//"A data da Vigência Início informada é superior a data da Vigência Fim"
    lRet := .f.
elseIf lRet .and. cOpe == "F" .and. !empty(M->BD4_VIGINI) .and. !empty(dData) .and. dData < M->BD4_VIGINI
    PLShelp(STR0078)//"A data da Vigência Fim informada é inferior a data da Vigência Início"
    lRet := .f.
endIf

if lRet
	BD4->(dbSetOrder(1))//BD4_FILIAL+BD4_CODTAB+BD4_CDPADP+BD4_CODPRO+BD4_CODIGO+DTOS(BD4_VIGINI)
	if BD4->(msSeek(xFilial('BD4')+BA8->(BA8_CODTAB+BA8_CDPADP+BA8_CODPRO)+M->BD4_CODIGO))

		while !BD4->(eof()) .and. xFilial('BD4')+BA8->(BA8_CODTAB+BA8_CDPADP+BA8_CODPRO)+M->BD4_CODIGO == BD4->(BD4_FILIAL+BD4_CODTAB+BD4_CDPADP+BD4_CODPRO+BD4_CODIGO)

			if BD4->(recno()) <> nRecBD4
				if PLSINTVAL("BD4","BD4_VIGINI","BD4_VIGFIM",dData,M->BD4_VIGINI,M->BD4_VIGFIM)
					PLShelp(STR0079)//"A data informada está entre um intervalo de vigências já utilizado"
					lRet := .f.
					exit
				endIf
			endIf

		BD4->(dbSkip())
		endDo
	endIf

endIf

BD4->(restArea(aArea))

return(lRet)

/*/{Protheus.doc} PLShelp
Exibe mensagem como HELP

@author Totvs
@since 11/02/14
@version 1.0
/*/
function PLShelp(cMsg)

help(,,'HELP',,cMsg,1,0)

return

/*/{Protheus.doc} PLBF8VLC
Validacao do campo BF8_CODIGO

@author Totvs
@since 11/02/14
@version 1.0
/*/
function PLBF8VLC(cCodInt)
local nRet    := 0
local nOrdBF8 := BF8->(IndexOrd())

BF8->(dbSetOrder(1))

BF8->(dbSeek(xFilial("BF8")+cCodInt+Replicate("9",Len(BF8->BF8_CODIGO)),.T.))
BF8->(dbSkip(-1))

if BF8->(BF8_FILIAL+BF8_CODINT) <> xFilial("BF8")+cCodInt
   nRet := StrZero(1,3)
else
   nRet := StrZero(Val(BF8->BF8_CODIGO)+1,3)
endif

BF8->(DbSetOrder(nOrdBF8))

return(nRet)



/*/{Protheus.doc} PLGETUNIC
Retorna o X2_UNICO ou primeiro indice da tabela

@author Totvs
@since 11/02/14
@version 1.0
/*/
function PLGETUNIC(cTable)
local cUnico := ''
local cChave	:= ''
local nIdx	:= 1
Local cAlias := cTable

dbSelectArea(cTable)

SX2->(dbSetOrder(1))
if SX2->(msSeek(cTable))
	cUnico := allTrim(strTran(SX2->X2_UNICO,' ',''))
endIf

SIX->(dbSetOrder(1))

if SIX->(msSeek(cTable))
	nIdx 	:= val(SIX->ORDEM)
	cChave 	:= allTrim(strTran(SIX->CHAVE,' ',''))
	
	while !SIX->(eof()) .And. SIX->INDICE == cTable
		
		//Veririca se existe algum indice igual a chave unica da tabela e utiliza ele.
		if cUnico == cChave .or. empty(cUnico)
			nIdx := val(SIX->ORDEM)
			cChave := allTrim(strTran(SIX->CHAVE,' ',''))
			exit
		endIf

		SIX->(dbSkip())
	endDo

endIf

return( {nIdx,cChave} )

/*/{Protheus.doc} PLSRETNP
Retorna o nivel do procedimento BR4

@author Alexander Santos
@since 11/02/14
@version 1.0
/*/
function PLSRETNP(cCodPro,lTipo)
local nTam 	:= 1
local nReg := BR4->(recno())
local nOrd := BR4->(indexOrd())
local cRet := ''
local aNivel := {}
default lTipo := .f.

BR4->(dbSetOrder(1))
if BR4->(msSeek(xFilial("BR4")+BF8->BF8_CODPAD))

   while !BR4->(eof()) .and. BR4->(BR4_FILIAL+BR4_CODPAD) == xFilial("BR4")+BF8->BF8_CODPAD

		if BR4->BR4_DIGVER $ "0, "
			aadd(aNivel,{BR4->BR4_CODNIV,subStr(cCodPro,nTam,val(BR4->BR4_DIGITO))})
		endIf

		nTam += val(BR4->BR4_DIGITO)

   BR4->(dbSkip())
   endDo
   for nTam:=1 to len(aNivel)
		if val(aNivel[nTam,2])>0
			cRet := aNivel[nTam,1]

			//verificando se e 1=Analitico;2=Sintetico
		   if lTipo
		   		cRet := '2'
		   		if len(aNivel) == nTam
		   			cRet := '1'
		endIf
		   endIf
		endIf
   next
   if empty(cRet)
		cRet := '1'
   endIf
endIf

BR4->(dbGoTo(nReg))
BR4->(dbSetOrder(nOrd))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(cRet)

/*/{Protheus.doc} PLSRETCT
Retorna tamanho do codigo TDE.

@author Alexander Santos
@since 11/02/14
@version 1.0
/*/
function PLSRETCT()
local nTam := 0
local nReg := BR4->(recno())
local nOrd := BR4->(indexOrd())

BR4->(dbSetOrder(1))
if BR4->(msSeek(xFilial("BR4")+BF8->BF8_CODPAD))

   while !BR4->(eof()) .And. BR4->(BR4_FILIAL+BR4_CODPAD) == xFilial("BR4")+BF8->BF8_CODPAD

		nTam += val(BR4->BR4_DIGITO)
		lTemDig := BR4->BR4_DIGVER = "1"

   BR4->(dbSkip())
   endDo
endIf

BR4->(dbGoTo(nReg))
BR4->(dbSetOrder(nOrd))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(nTam)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLGRVDIAG  ºAutor  ³Rogerio Tabosa     º Data ³  15/02/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ FUNCAO GENERICA PARA MONTAGEM DE TELA COM GRID             º±±
±±ºDesc.     ³Recebe um alias e campo para gravaçao de uma tabela qualquerº±±
±±º          ³atraves de uma DiaLog de tamanho menor da tela Generica     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLGRVDIAG(cAliUso,cTitulo,cFiltro, cCpoID, xDadoId, nInd, cCmpsInd, aCampos, nOpcGD, cFunPosOK, nAltDiag, nLargDiag, aButAR, lCpoSequen, lB7D, cFunDel, cCpoExb, lOnlyShow,cOrder)
LOCAL aArea := GetArea()

LOCAL nX := 0
LOCAL nPos := 0
LOCAL aHead 			:= {}, nI := 0, nU := 0

LOCAL aIndAux			:= StrToArray( cCmpsInd , '+' ) // Pega o indice e separa os campos
LOCAL aIndUso			:=	{} // aqui irão os campos do indice + a expressao macro para pegar o dado no grid
LOCAL cVarInd			:= "" //Conteudo do indice apos a execucao da macro
LOCAL lAchou			:= .F.
LOCAL nI
Local aCpo :={}
Private oGDPri
Private aColsGen 		:= {}
Private nCGen 		:= 0
Private nOpca := 0
Default nAltDiag 		:= 540 // Altura da Dialog
Default nLargDiag 	:= 700 // Largura da Dialog
Default cCpoID 		:= "" //Campo principal de identificaçao dos registros editados (normalmente o mesmo do filtro)
Default cFiltro 		:= "" // Filtro passado para a tabela
Default nOpcGD		:= GD_INSERT + GD_UPDATE + GD_DELETE // Permissoes no GRID
Default cFunPosOK		:= "" // Funçao para execuçao ao clicar em OK e antes de gravar
Default aButAR		:= {} // Botoes no açoes relacionadas
Default aCampos		:= {} // Campos que serao exibidos
Default lCpoSequen	:= .T. // Se houver campo sequencial confirma a utilizaçao do sequencial
Default lB7D			:= .F. // se a rotina for chamada utilizando a B7D uma tela para inclusão de observação sera visualizada.
Default cFunDel		:= "" // Bloco de codigo executado na delecao do Grid
Default cCpoExb		:= "ALL" // Campos que serao exibidos no grid
Default lOnlyShow		:= .F. // Campos que serao exibidos no grid
Default cOrder  		:= "" //Ordenação pelos Campos

SX2->(DbSetOrder(1))
SX2->(MsSeek(cAliUso))
Default cTitulo := "Manutenção " + Alltrim(SX2->X2_DESCRI)

HS_BDados(cAliUso, @aHead, @aColsGen,@nU, 1,, cFiltro,,,cCpoExb,,,,,,.T.,/*aLeg*/,,,,, /*aCpo*/, /*aJoin*/,,cOrder)

nCodID := Ascan(aHead,{|x|AllTrim(x[2])==cCpoID})

For nX := 1 To Len(aIndAux)
	If 	"_FILIAL" $ Alltrim(aIndAux[nX])
		Loop
	ElseIf 	Alltrim(aIndAux[nX]) == Alltrim(cCpoID) // Se for o campo passado dentro do indice joga a variavel do dado pra ser executada macro
		AADD(aIndUso, { aIndAux[nX] , "xDadoId" } )
	Else // Caso contrario jogo a macro da posição no aCols encontrada
		nPos := Ascan(aHead,{|x| AllTrim(x[2])==aIndAux[nX]})
		If nPos == 0
			Exit
		EndIf
		AADD(aIndUso, { aIndAux[nX] , "aColsGen[nCGen," + Alltrim(Str(nPos)) + "]" } )
	EndIf

Next nX

DEFINE MSDIALOG oDlgGen TITLE cTitulo From 000, 000 To 480, 650 Of oMainWnd Pixel   //000 000 400 600

oGDPri := MsNewGetDados():New(015, 005, 230, 320,nOpcGD,,,,,,,,,, oDlgGen, aHead, aColsGen)    // 000 000 300 500

//Se excluir uma receita, executa a rotina ExiMotExc.
If !Empty(cFunDel)
	oGDPri:BDelOk := {|| &(cFunDel) }//{|| ExiMotExc(oGDPri) }
EndIf

ACTIVATE MSDIALOG oDlgGen CENTERED ON INIT EnchoiceBar(oDlgGen,{ || nOpca := 1, oDlgGen:End() },{|| nOpca := 0, oDlgGen:End()})

If nOpca == 1 .AND. !lOnlyShow

	If !Empty(cFunPosOK)
		&(cFunPosOK)
	EndIf
	dbSelectArea(cAliUso)
	&(cAliUso)->(DbSetOrder(nInd))
	If !Empty(oGDPri:aCols)
		aColsGen := aClone(oGDPri:aCols)
		For nI := 1 to Len(aColsGen)
			cVarInd := ""
			nCGen := nI
			For nX := 1 To Len(aIndUso)
				cVarInd += &(aIndUso[nX,2])
			Next nX
			lAchou := IIf( !Empty( cVarInd ),   &(cAliUso)->(MsSeek(xFilial(cAliUso) + cVarInd)),.F.)
			If aColsGen[nI][Len(oGDPri:aHeader) + 1]  .And. lAchou // ITEM DELETADO NA GRID
			 	RecLock(cAliUso, !lAchou)
			  		DbDelete()
			 	MsUnLock()
			Else
				RecLock(cAliUso, !lAchou)
					HS_GRVCPO(cAliUso, aColsGen, aHead, nI)
					&(cAliUso + "_FILIAL") 	:= xFilial(cAliUso)
					If !Empty(cCpoID) .AND. !Empty(xDadoID)
						&(cCpoID) 	:= xDadoID
					EndIf
				MsUnlock()
			EndIf
		Next nI
	EndIf
	If lCpoSequen
		While __lSx8
			ConfirmSx8()
		End
	EndIf
Else
	If lCpoSequen
		While __lSx8
			RollBackSxe()
		End
	EndIf
EndIf

Return(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSIdade  ºAutor  ³Rogerio Tabosa     º Data ³  15/02/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna a idade contando os dias					           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSIdade(dDataI, dDataF,lStrFull)
Local aIdade 		:= HS_DifData(dDataI, dDataF)
Default lStrFull	:= .F. // Define se o retorno sera String completa ou apenas quantos anos em numerico
If lStrFull
	Return(StrZero(aIdade[1], 2) + " ano(s) " + StrZero(aIdade[2], 2) + " mes(es) " + StrZero(aIdade[3], 2) + " dia(s) ") //" ano(s) "###" mes(es) "###" dia(s) "
Else
	Return(aIdade[1])
EndIf
Return()

//If(Inclui,0,PLSIdade(dDataBase, If(Type("M->BA1_DATNAS")=="D",M->BA1_DATNAS,BA1->BA1_DATNAS)))
//If(Inclui,0,Calc_Idade(dDataBase, If(Type("M->BA1_DATNAS")=="D",M->BA1_DATNAS,BA1->BA1_DATNAS)))


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsStatGui ºAutor  ³TOTVS              º Data ³  22/12/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna a descrição de status da guia                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsStatGui(cStatus, cCabec)
Local cDesc		:= ''	// Descrição do Status da Guia
// BEA - 1=Autorizada;2=Autorizada Parcialmente;3=Nao Autorizada;4=Aguardando finalizacao atendimento;5=Aguardando Liq. Titulo a Receber
// B0D - 1-Autorizado - 2-Não Autorizado
// B4A - 1=Autorizada;2=Autorizada Parcialmente;3=Nao Autorizada
Default cStatus	:= '1'	// Conteúdo do campo _STATUS da guia
Default cCabec	:= ''	// Cabeçalho da tabela da guia

Do Case
	Case cCabec == "BEA"
		Do Case
			Case cStatus == '1'
				cDesc	:= 'Autorizada'
			Case cStatus == '2'
				cDesc	:= 'Autorizada Parcialmente'
			Case cStatus == '3'
				cDesc	:= 'Nao Autorizada'
			Case cStatus == '4'
				cDesc	:= 'Aguardando Finalizacao Atendimento'
			Case cStatus == '5'
				cDesc	:= 'Aguardando Liq. Titulo a Receber'
			OtherWise
				cDesc	:= 'Status nao Definido'
		EndCase
	Case cCabec == "B0D"
		Do Case
			Case cStatus == '1'
				cDesc	:= 'Autorizada'
			Case cStatus == '2'
				cDesc	:= 'Nao Autorizada'
			OtherWise
				cDesc	:= 'Status nao Definido'
		EndCase

	Case cCabec == "B4A"
		Do Case
			Case cStatus == '1'
				cDesc	:= 'Autorizada'
			Case cStatus == '2'
				cDesc	:= 'Autorizada Parcialmente'
			Case cStatus == '3'
				cDesc	:= 'Nao Autorizada'
			OtherWise
				cDesc	:= 'Status nao Definido'
		EndCase

	OtherWise
		cDesc	:= 'Cabeçalho Não Informado'
EndCase

Return(cDesc)

//-------------------------------------------------------------------
/*/{Protheus.doc} P090MTVCAN

Motivo de cancelamento no atendimento

@author  	PLS TEAM
@version 	P11.8
@since		01/16
/*/
//-------------------------------------------------------------------

Function P090MTVCAN()
Local aArea := GetArea()
Local cMotTiss 	:= Space(15)
Local cTexto 	:= Space(TamSx3("BEA_CANEDI")[1])
Local nOk		:= 0
Private cCodTab	:= "38"

aSize := MsAdvSize(.T.)
aObjects := {}
AAdd( aObjects, { 100, 100, .T., .T. } )

aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
aPObjs := MsObjSize( aInfo, aObjects, .T. )

DbSelectArea("BTP")
BTP->(DbSetOrder(2))

DEFINE MSDIALOG oDlgMot TITLE STR0080 From 120, 000 To 250 , 550 Of oMainWnd Pixel   //"Informe o motivo do cancelamento"

@ 010, 010 Say STR0081 Of oDlgMot Pixel COLOR CLR_BLUE    // "Motivo TISS"
@ 020, 010 MsGet oProd VAR cMotTiss Size 40, 009 VALID PLVLDMOT(cMotTiss,@cTexto) F3 "BTQPLS" OF oDlgMot Pixel COLOR CLR_BLACK

@ 010, 055 Say STR0082  Of oDlgMot Pixel COLOR CLR_BLUE    // "Descrição motivo"
@ 020, 055 MsGet oDes VAR cTexto  Size 205, 009 OF oDlgMot Pixel COLOR CLR_BLACK


oBtnOk := tButton():New(@37, 115, STR0083, oDlgMot, {|| nOk := 1, Iif(!Empty(cMotTiss) .OR. !Empty(cTexto),oDlgMot:End(),Nil)}, 050, 012,,,, .T.)    //"Confirma"

ACTIVATE MSDIALOG oDlgMot CENTERED

If nOk <> 1
	cMotTiss := ""
	cTexto := ""
EndIf

RestArea(aArea)
Return({cMotTiss,cTexto})

//-------------------------------------------------------------------
/*/{Protheus.doc} PLVLDMOT

Valido o motivo digitado

@author  	PLS TEAM
@version 	P11.8
@since		02/16
/*/
//-------------------------------------------------------------------
Static Function PLVLDMOT(cMotivo, cTexto)
Local lRet := .F.

BTQ->(DbSetOrder(1))
lRet := BTQ->(MsSeek(xFilial("BTQ") + "38" + cMotivo))
cTexto := BTQ->BTQ_DESTER

Return(lRet)

/*/{Protheus.doc} PlsBypFas
Identifica se a critica em analise esta armazenada na variavel estatica __oBypFas  
alimentada na funcao PlsBypGlo. 
@author victor.silva
@since 19/10/2016
@version 1.0
@param cCodGlo, caracter, codigo da glosa em vaidacao
@return boolean, retorna verdadeiro caso a critica nao seja encontrada
@see para maiores detalhes sobre a variavel __oBypFas, consultar a funcao PlsBypGlo no PLSA720
@todo Analisar particularidade de cada critica  
/*/
function PlsBypFas(cCodGlo,lRet)
local oBypFas	:= P498RetHx(10)
local oBypPro	:= P498RetHx(12)
local cChvLib	:= ""
local cCodPad	:= ""
local cCodPro	:= ""
local aGloNoByp := {}
local aBypAux	:= {} //[1] = ORIGEM/[2][1] = CODPAD, [2][2] = CODPRO, [2][3] = CODGLO, [2][4] = QTDAUT]
local aProcAux	:= {}
local aIteAut	:= {}
local nIte		:= 0
local lFound	:= .F.

//Retorna qual o procedimento em validacao de acordo com a funcao de origem
if type("cHshLib") <> "U" .And. !Empty(cHshLib)
	cChvLib := cHshLib
else
	cChvLib := BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)
endif

//PE para informar quais glosas nao entram na regra
if len(__aNBypFas) == 0
	if ExistBlock("PLNBYGLO")
		aGloNoByp := ExecBlock("PLNBYGLO",.F.,.F.)
		if ValType(aGloNoByp) == "A"
			__aNBypFas := aClone(aGloNoByp)
		else
			ConOut("Erro no retorno do PE PLNBYGLO")
		endif
	else
		aAdd(__aNBypFas,"018")
	endif
endif

//Retorna o array armazenado no HashMap e armazena em uma variavel auxiliar para nao sofrer alteracoes
if aScan(__aNBypFas,{|x| x == cCodGlo}) > 0

	return
elseif PLSGetHash(cChvLib,@aBypAux,oBypFas)
	
	if PLSGetHash(cChvLib,@aProcAux,oBypPro)
		cCodPad	:= aProcAux[1]
		cCodPro := aProcAux[2]
		lFound	:= .T.
	else
		if empty(cCodPad) .Or. empty(cCodPro)
			//Retorna o procedimento em validacao de acordo com a origem caso o mesmo nao tenha sido informado no hashmap
			if aBypAux[1] == "AUT"
				cCodPad := AllTrim(M->BE2_CODPAD)
				cCodPro := AllTrim(M->BE2_CODPRO)
			elseif aBypAux[1] == "INT"
				cCodPad := AllTrim(M->BEJ_CODPAD)
				cCodPro := AllTrim(M->BEJ_CODPRO)
			else
				cCodPad := AllTrim(BD6->BD6_CODPAD)
				cCodPro := AllTrim(BD6->BD6_CODPRO)
			endif
		endif
	endif
	
	//Se for via portal, o sistema deve avaliar atraves do aItens 
	if !lFound .And. aBypAux[1] == "XAUTP"
		aIteAut := aClone(aBypAux[3])
		
		for nIte := 1 to len(aIteAut)
			cCodPad := PLSRETDAD(aIteAut[nIte],"CODPAD")
			cCodPro := PLSRETDAD(aIteAut[nIte],"CODPRO")
			
			//Realiza a busca e altera a variavel de retorno da funcao PLSPOSGLO
			if ProcBypSearch(aClone(aBypAux[2]),cCodGlo,cCodPad,cCodPro,@lRet)
				exit
			endif
			
		next nIte
		
		PlsFreArr(@aIteAut)
	else
		//Realiza a busca e altera a variavel de retorno da funcao PLSPOSGLO
		ProcBypSearch(aClone(aBypAux[2]),cCodGlo,cCodPad,cCodPro,@lRet)
	endif
	
endif

return

static function ProcBypSearch(aProcByp,cCodGlo,cCodPad,cCodPro,lRet)
local nPos		:= 0
local lAchou	:= .F.

default aProcByp:= {} //[1] = CODPAD, [2] = CODPRO, [3] = CODGLO, [4] = QTDAUT
default cCodGlo	:= ""
default cCodPad	:= ""
default cCodPro	:= ""
default lRet	:= .T.

//Ordena os elementos por procedimento
aSort(aProcByp,,,{|x,y| x[1] + x[2] < y[1] + y[2]})
//Posiciona no evento em validacao
nPos := aScan(aProcByp,{|x| AllTrim(x[1]) + AllTrim(x[2]) == cCodPad + cCodPro})
//Se encontrou faz a busca pela glosa
if nPos > 0
	while nPos <= Len(aProcByp) .And. AllTrim(aProcByp[nPos][1]) + AllTrim(aProcByp[nPos][2]) == AllTrim(cCodPad)+ AllTrim(cCodPro)
		//Verifica se a glosa em validacao esta contida no array ou se o procedimento foi forcado na BDS
		if AllTrim(aProcByp[nPos][3]) == AllTrim(cCodGlo)  .Or. AllTrim(aProcByp[nPos][3]) == "ALL"
			lRet  := .F.
			lAchou:= .T.
			exit
		endif
		nPos++

		// Sai da repeticao
		if aProcByp[nPos][1] + aProcByp[nPos][2] <> cCodPad + cCodPro
			exit
		endif
	enddo
else
	//Se não encontrou faz a busca por criticas de cabecalho
	nPos := aScan(aProcByp,{|x| AllTrim(x[1]) == "CRICAB"})
	if nPos > 0
		while nPos <= Len(aProcByp)
			//Verifica se a glosa em validacao esta contida no array ou se o procedimento foi forcado na BDS
			if AllTrim(aProcByp[nPos][3]) == AllTrim(cCodGlo)
				lRet  := .F.
				lAchou:= .T.
				exit
			endif
			nPos++

			// Sai da repeticao
			if aProcByp[nPos][1] <> "CRICAB"
				exit
			endif

		enddo
	endif
endif
	
return lAchou

/****************************************************************************
** Programa   * PLSRELGUI * Autor * Mario A. Cavenaghi * Data * 16-06-2016 **
*****************************************************************************
** Descrição  * Retorna Relacionamento com Guias                           **
*****************************************************************************
** Parametros * cTabela - Alias que sera pesquisado                        **
**            * nOpcao  - Posição do Alias a retornar                      **
**            *           Sendo: 1.Guia 2.Procedimento 3.Crítica           **
****************************************************************************/
FUNCTION PLSRELGUI(cTabela, nOpcao)
LOCAL __aTabGuias := {}
LOCAL nFor := 0
LOCAL cRetTab := ""

IF EMPTY(__aTabGuias)
	//                {"Guia", "Procedimento", "Crítica"}
	AADD(__aTabGuias, {"BEA", "BE2", "BEG"})	//	Atendimentos (SADT)
	AADD(__aTabGuias, {"BE4", "BEJ", "BEL"})	//	Internação
	AADD(__aTabGuias, {"BE4", "BQV", "BQZ"})	//	Prorrogação Internação (Evolução)
	AADD(__aTabGuias, {"B44", "B45", "B46"})	//	Autorização de Reembolso
	AADD(__aTabGuias, {"B4A", "B4C", "BEG"})	//	Anexos Clínicos (Quimio/Radio/OPME)
	AADD(__aTabGuias, {"BD5", "BD6", "BDX"})	//	Proc. Contas (Contas Médicas)
	AADD(__aTabGuias, {"BOW", "B1N", "B14"})	//	Protocolo de Reembolso
	AADD(__aTabGuias, {"B53", "B72", "B67"})	//	Auditoria
ENDIF
FOR nFor := 1 TO LEN(__aTabGuias)
	IF ASCAN(__aTabGuias[nFor], {|x| x == cTabela}) > 0
		cRetTab := __aTabGuias[nFor, nOpcao]
		EXIT
	ENDIF
NEXT

RETURN(cRetTab)

/*/{Protheus.doc} PLSDelTra
Busca em uma string vogais com acentuação e as substitui por pelas normais

@type function
@author victor.silva
@since 23/08/2016
@version 1.0
@param cString, caracter, String com o conteudo a ser transformado
@return cString, String formatada
/*/
Function PLSDelTra(cString)

cString := StrTran(cString,"ç","c")
cString := StrTran(cString,"á","a")
cString := StrTran(cString,"ã","a")
cString := StrTran(cString,"à","a")
cString := StrTran(cString,"â","a")
cString := StrTran(cString,"é","e")
cString := StrTran(cString,"è","e")
cString := StrTran(cString,"ê","e")
cString := StrTran(cString,"í","i")
cString := StrTran(cString,"ì","i")
cString := StrTran(cString,"ó","o")
cString := StrTran(cString,"ò","o")
cString := StrTran(cString,"õ","o")
cString := StrTran(cString,"ô","o")
cString := StrTran(cString,"ú","u")
cString := StrTran(cString,"ù","u")
cString := StrTran(cString,"Á","A")
cString := StrTran(cString,"À","A")
cString := StrTran(cString,"Â","A")
cString := StrTran(cString,"Ã","A")
cString := StrTran(cString,"É","E")
cString := StrTran(cString,"È","E")
cString := StrTran(cString,"Ê","E")
cString := StrTran(cString,"Í","I")
cString := StrTran(cString,"Ì","I")
cString := StrTran(cString,"Ó","O")
cString := StrTran(cString,"Ò","O")
cString := StrTran(cString,"Õ","O")
cString := StrTran(cString,"Ô","O")
cString := StrTran(cString,"Ú","U")
cString := StrTran(cString,"Ç","C")

return(cString)

/*/{Protheus.doc} PLSPreEsp
Retorna a especialidade principal do prestador ou as especialidades do mesmo caso o parametro de Local de atendimento não for informado

@type function
@author victor.silva
@since 26/08/2016
@version 1.0
@param cCodRda, caracter, Codigo do Prestador
@param cCodOpe, caracter, Codigo da Operadora
@param cLocEsp, caracter, Codigo do local de atendimento
@param cDatRef, caracter, Data de Referencia para bloqueio no formato "aaaammdd"
@return xRet, 	cLocEsp informado: caracter com a especialidade principal. cLocEsp nao informado: array com as especialidades principais de cada local de atendimento
/*/
Function PLSPreEsp(cCodRda,cCodOpe,cLocEsp,cDatRef)
Local cSqlEspPri 	:= GetNextAlias()
Local xRet				:= nil
Local lConLoc 		:= .F.
Local lConBlc			:= .F.

Default cLocEsp		:= ""
Default cDatRef		:= ""

lConLoc := !Empty(cLocEsp)
lConBlc	:= !Empty(cDatRef)

If ValType(cDatRef) == "D"
	cDatRef	:= DtoS(cDatRef)
EndIf

/* Inicio WHERE */
cWhere := "%"
If lConLoc
	cWhere += "BAX_ESPPRI	= 	'1' AND "
	cWhere += "BAX_CODLOC = '" + cLocEsp + "' AND "
	Iif(lConBlc,cWhere += "(BAX_DATBLO = ' ' OR (BAX_DATBLO <> ' ' AND BAX_DATBLO > '" + cDatRef + "')) AND ",nil)
Else
	Iif(lConBlc,cWhere += "(BAX_DATBLO = ' ' OR (BAX_DATBLO <> ' ' AND BAX_DATBLO > '" + cDatRef + "')) AND ",nil)
EndIf
cWhere += "%"
/* Final WHERE */


BeginSql alias cSqlEspPri
	SELECT
		BAX_CODESP,BAX_CODLOC,BAX_DATBLO
	FROM
		%table:BAX% BAX
	WHERE
		BAX_FILIAL	= 	%xFilial:BAX% AND
		BAX_CODINT	= 	%exp:cCodOpe% AND
		BAX_CODIGO	= 	%exp:cCodRda% AND
		%exp:cWhere%
		BAX.%notdel%
	ORDER BY BAX_CODLOC
EndSql

If !(cSqlEspPri)->(Eof())
	If lConLoc
		xRet := (cSqlEspPri)->BAX_CODESP
	Else
		xRet := {}
		//Alimentando o array com os dados das especialidades encontradas na consulta
		While !(cSqlEspPri)->(Eof())
			/*
			Estrutura do aEsp
				[1] - Codigo da Especialidade
				[2] - Codigo do Local de atendimento
				[3] - Flag informando se a especialidade esta bloqueada (0-Nao/1-Sim)
			*/
		    aAdd(xRet,{	(cSqlEspPri)->BAX_CODESP,;
		    					(cSqlEspPri)->BAX_CODLOC,;
		    					Iif(lConBlc,"0",Iif(((Empty((cSqlEspPri)->BAX_DATBLO)) .Or. (!Empty((cSqlEspPri)->BAX_DATBLO) .And. (cSqlEspPri)->BAX_DATBLO > cDatRef)),"0","1"))})

			//Proximo resultado
			(cSqlEspPri)->(DbSkip())
		Enddo
	EndIf
EndIf

(cSqlEspPri)->(DbCloseArea())

Return xRet

/*/{Protheus.doc} PLSProfEsp
Faz basicamente o mesmo tratamento da funcao PLSEPSAUD, porem retorna apenas as
especialidades do profissional informado no parametro cCodProf. 
Utilizada para preencher objeto ComboBox dos executantes no portal do prestador
(Tal redundancia foi criada para prevencao de erros intermitentes.) 
@author victor.silva
@since 05/01/2017
@version undefined
@param cCodProf, characters, descricao
@param cTipProf, characters, descricao
/*/
function PLSProfEsp(cCodProf,cTipProf,cCodRda,cCodLoc)
local aRet		:= {.F.}
local lFilEsp	:= Iif(cTipProf == "S",GetNewPar("MV_PLSPRFS",.T.),GetNewPar("MV_PLSPRFX",.T.))
local aEspeci	:= {}
LOCAL lEspExe  := GetNewPar("MV_PLESPEX",.F.)

// Verifica se pega as especialidades do RDA ou a do Corpo clinico
BAX->(DbSetOrder(1)) //BAX_FILIAL + BAX_CODIGO + BAX_CODINT + BAX_CODLOC + BAX_CODESP + BAX_CODSUB
BAQ->(DbSetOrder(1)) //BAQ_FILIAL + BAQ_CODINT + BAQ_CODESP

If lFilEsp
	If PlsAliasExi("BQ1")
		BQ1->(DbSetORder(1))
		If BQ1->(MsSeek(xFilial("BQ1")+cCodProf))
			While !BQ1->(Eof()) .And. alltrim(xFilial("BQ1")+cCodProf) == alltrim(BQ1->(BQ1_FILIAL+BQ1_CODIGO))
				If BAQ->(MsSeek(xFilial("BAQ")+BQ1->BQ1_CODINT+BQ1->BQ1_CODESP))
					
					nPos := AScan(aEspeci, {|x|AllTrim(x[2]) == PLSDelTra(BAQ->BAQ_DESCBO)})
					
					If nPos == 0
					
						//lEspExe define se eu vou carregar para os executantes apenas as especialidades que ele possui mas que a rda possui também
						//então verifico se é executante (cTipProf = "E")
						//se a especialidade que ele tem, a rda também tem, e se a especialidade não está bloqueada na rda
						if (cTipProf == "S") .or. (cTipProf == "E" .and. !lEspExe) .or.;
							(cTipProf == "E" .and. lEspExe .and. BAX->( MsSeek( xFilial("BAX")+ cCodRda + plsIntpad()+ cCodLoc + AllTrim(BAQ->BAQ_CODESP) ) ) .And. (Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO) )								   	     		
								   	     			
								aAdd(aEspeci,{BAQ->BAQ_CODESP,PLSDelTra(BAQ->BAQ_DESCBO)})
					
						endIf
						
					EndIf
					
				EndIf
				BQ1->(DbSkip())
			Enddo
		Endif
	Endif

	nPos := 0

	If BAX->( MsSeek( xFilial("BAX")+ cCodRda + PLSIntPad()+ cCodLoc ) )
		While !BAX->( Eof() ) .And. BAX->(BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC) == xFilial("BAX")+cCodRda + PLSIntPad()+ cCodLoc
			
			nPos := AScan(aEspeci, {|x|AllTrim(x[1]) == AllTrim(BAX->BAX_CODESP)})
			//verifica se a especialidade bloqueada está no array
			if !(Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO) .and. nPos > 0
				ADel( aEspeci, nPos )
				ASize( aEspeci, (len(aEspeci)-1) )
			elseif BAQ->( MsSeek( xFilial("BAQ")+BAX->(BAX_CODINT+BAX_CODESP) ) ) .And. (Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO)
				nPos := AScan(aEspeci, {|x|AllTrim(x[2]) == PLSDelTra(BAQ->BAQ_DESCBO)})
				If nPos == 0
					//se o lEspExe estiver true significa que eu só devo carregar as especialidades do executante que são comuns com a rda
					//como não achou essa especialidade no ascan, significa que não é uma especialidade do executante portanto não devo carregar
					if !(cTipProf == "E" .AND. lEspExe)
						aAdd( aEspeci,{BAQ->BAQ_CODESP, PLSDelTra(BAQ->BAQ_DESCBO)} )
					endif
				EndIf
			EndIf
			BAX->( DbSkip() )
		EndDo
	Endif	

Else
	If PlsAliasExi("BQ1")
		BQ1->(DbSetORder(1))
		If BQ1->(MsSeek(xFilial("BQ1")+cCodProf))
			While !BQ1->(Eof()) .And. alltrim(xFilial("BQ1")+cCodProf) == alltrim(BQ1->(BQ1_FILIAL+BQ1_CODIGO))
				
				If BAQ->(MsSeek(xFilial("BAQ")+BQ1->BQ1_CODINT+BQ1->BQ1_CODESP))
					
					nPos := AScan(aEspeci, {|x|AllTrim(x[2]) == PLSDelTra(BAQ->BAQ_DESCBO)})
					
					If nPos == 0
					
						//lEspExe define se eu vou carregar para os executantes apenas as especialidades que ele possui mas que a rda possui também
						//então verifico se é executante (cTipProf = "E")
						//se a especialidade que ele tem, a rda também tem, e se a especialidade não está bloqueada na rda
						if (cTipProf == "S") .or. (cTipProf == "E" .and. !lEspExe) .or.;
							(cTipProf == "E" .and. lEspExe .and. BAX->( MsSeek( xFilial("BAX")+ cCodRda + plsIntpad()+ cCodLoc + AllTrim(BAQ->BAQ_CODESP) ) ) .And. (Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO) )								   	     		
								   	     			
								aAdd(aEspeci,{BAQ->BAQ_CODESP,PLSDelTra(BAQ->BAQ_DESCBO)})
					
						endIf
						
					EndIf
					
				Endif
				
				BQ1->(DbSkip())
			Enddo
		Endif
	Endif

	If BAX->( MsSeek( xFilial("BAX")+ cCodRda + PLSIntPad()+ cCodLoc ) )
		nPos := AScan(aEspeci, {|x|AllTrim(x[1]) == AllTrim(BAX->BAX_CODESP)})
		//verifica se a especialidade bloqueada está no array
		if !(Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO) .and. nPos > 0
			ADel( aEspeci, nPos )
			ASize( aEspeci, (len(aEspeci)-1) )
		elseif BAQ->( MsSeek( xFilial("BAQ")+BAX->BAX_CODINT) ) .And. (Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO)
			While !BAQ->( Eof() )
				If !Empty(BAQ->BAQ_CBOS)
					nPos := AScan( aEspeci, {|x|AllTrim(x[2]) == PLSDelTra(BAQ->BAQ_DESCBO)})
					If nPos == 0
						//se o lEspExe estiver true significa que eu só devo carregar as especialidades do executante que são comuns com a rda
						//como não achou essa especialidade no ascan, significa que não é uma especialidade do executante portanto não devo carregar
						if !(cTipProf == "E" .AND. lEspExe)
							aAdd(aEspeci,{BAQ->BAQ_CODESP,PLSDelTra(BAQ->BAQ_DESCBO)})
						endIf
					EndIf
				EndIf
				BAQ->( DbSkip() )
			EndDo
		EndIf
	EndIf
Endif

//Se encontrou especialidade altera o retorno para verdadeiro e preenche o mesmo
if Len(aEspeci) > 0
	aRet[1] := .T.
	aAdd(aRet,aEspeci)
endif

return aRet

/*/{Protheus.doc} PlsFreArr
Libera espaco utilizado em memoria pelo endereco do array informado no parametro
@type function
@author victor.silva
@since 17/08/2016
@version 1.0
/*/
function PlsFreArr(aArray)

if ValType(aArray) == "A"
	aSize(aArray,0)
	aArray := Nil
	aArray := {}
endif

return

/*/{Protheus.doc} PlPreEspBl
Verifica se a especialidade enviada esta bloqueada no cadastro do Prestador
com base na data informada
@type function
@author victor.silva
@since 14/09/2016

/*/
function PlPreEspBl(cCodPre,cCodInt,cCodLoc,cCodEsp,dDatRef)
	local lRet		:= .T.
	local nIdx		:= 0
	local cChave	:= ""

	default cCodInt	:= PLSIntPad()
	default cCodLoc	:= ""
	default cCodEsp	:= ""
	default dDatRef	:= dDataBase

	//Se a especialidade chegar em branco, nao precisa fazer a validacao
	if empty(cCodEsp)
		return .F.
	endif

	//Define indice de pesquisa conforme parametros
	if empty(cCodLoc)
		nIdx		:= 3 //BAX_FILIAL+BAX_CODINT+BAX_CODESP+BAX_CODIGO
		cChave	:= cCodInt + cCodEsp + cCodPre
	else
		nIdx		:= 2 //BAX_FILIAL+BAX_CODINT+BAX_CODLOC+BAX_CODESP+BAX_CODIGO
		cChave	:= cCodInt + cCodLoc + cCodEsp + cCodPre
	endif

	//Buscando a especialidade no Prestador
	dbSelectArea("BAX")
	BAX->(dbSetOrder(nIdx))
	if BAX->(MsSeek(xFilial("BAX") + cChave))
		if (empty(BAX->BAX_DATBLO) .Or. (!empty(BAX->BAX_DATBLO) .And. BAX->BAX_DATBLO > dDatRef))
			lRet := .F.
		endif
	else
		//Se nao achou a especialidade nao precisa validar
		lRet	:= .F.
	endif

return lRet

/*/{Protheus.doc} PLSEPSAUD
Retorna array com profissionais de saude
@author totvs
@since 27/09/2016
/*/
Function PLSEPSAUD(cCodRda,cCodLoc,nTp,cProfSau)
LOCAL nII		:= 0
LOCAL aRet      := {}
LOCAL cSQL      := ""
LOCAL cOldAlias := Alias()
LOCAL nOrdBAU   := BAU->(IndexOrd())
LOCAL nRecBAU   := BAU->(Recno())
LOCAL nOrdBB0   := BB0->(IndexOrd())
LOCAL nRecBB0   := BB0->(Recno())
LOCAL bRest     := { || BAU->(DbGoTo(nRecBAU)), BAU->(DbSetOrder(nOrdBAU)) }
LOCAL bRestBB0  := { || BB0->(DbGoTo(nRecBB0)), BB0->(DbSetOrder(nOrdBB0)) }
LOCAL cCodProf  := ""
LOCAL cTipoRda  := ""
LOCAL lFiltPRF  := GetNewPar("MV_PLSPRFS",.T.)// .T. filtra - .F.  lista todos
LOCAL nQtdProf  := GetNewPar("MV_PLSQTPF",50)
LOCAL aEspeci   := {}
LOCAL nPos		 := 0
DEFAULT cCodLoc := ""
DEFAULT cCodRda := ""
DEFAULT nTp		:= 1
DEFAULT cProfSau	:= ""

AaDd( aRet,{"","","","","","","","","","","",aEspeci})

If BAU->BAU_CODIGO <> cCodRda
	BAU->(DbSetOrder(1))
	BAU->(DbSeek(xFilial("BAU")+cCodRda))
	cTipoRda := BAU->BAU_TIPPE
	cCodProf := BAU->BAU_CODBB0
	Eval(bRest)
Else
	cTipoRda := BAU->BAU_TIPPE
	cCodProf := BAU->BAU_CODBB0
Endif

If cTipoRda == "J"
	lFiltPRF := IIf((nTp == 2 .AND. GetNewPar("MV_PLSPRFX",.T.)), .T., IIf(nTp == 1 .AND. GetNewPar("MV_PLSPRFS",.T.), .T., .F.))

	cSQL := " SELECT DISTINCT BB0_FILIAL,BB0_NOME NOME,BB0_CGC CGC,BB0_CODOPE CODOPE,BB0_CODIGO CODPRF,BB0_CODSIG SIGLCR ,BB0_NUMCR NUMCR,BB0_ESTADO ESTCR "
	cSQL += " FROM "+RetSqlName("BB0")+"  "
	cSQL += " WHERE BB0_FILIAL = '"+xFilial("BB0")+"' "
	cSQL += " AND D_E_L_E_T_ = ' ' "

	IF !Empty(cProfSau)
		cSQL += " AND BB0_CODIGO = '" + cProfSau + "' "	
	EndIf

	cSQL += " ORDER BY BB0_FILIAL, BB0_NOME "

	// Verifica se tem query a ser executada
	If !Empty(cSQL)

		PLSQuery(cSQL,"TrbBC1Prof")

		While ! TrbBC1Prof->(Eof())

			// Checa se esta bloqueado
			If A090CHEBLO(TrbBC1Prof->CODPRF,dDataBase,.F.)  .And. !Empty(TrbBC1Prof->CODPRF)

				aEspeci := {}

				// Verifica se pega as especialidades do RDA ou a do Corpo clinico
				BAX->( DbSetOrder(1) ) //BAX_FILIAL + BAX_CODIGO + BAX_CODINT + BAX_CODLOC + BAX_CODESP + BAX_CODSUB
				BAQ->( DbSetOrder(1) ) //BAQ_FILIAL + BAQ_CODINT + BAQ_CODESP

				If lFiltPRF
					If PlsAliasExi("BQ1")
						BQ1->(DbSetORder(1))
						If BQ1->(MsSeek(xFilial("BQ1")+TrbBC1Prof->CODPRF))
							While !BQ1->(Eof()) .and. alltrim(xFilial("BQ1")+TrbBC1Prof->CODPRF) == alltrim(BQ1->(BQ1_FILIAL+BQ1_CODIGO))
								If BAQ->(MsSeek(xFilial("BAQ")+BQ1->BQ1_CODINT+BQ1->BQ1_CODESP))
									nPos := AScan(aEspeci, {|x|AllTrim(x[2]) == AllTrim(BAQ->BAQ_DESCBO)})
									If nPos == 0
										aadd(aEspeci,{BAQ->BAQ_CODESP,BAQ->BAQ_DESCBO})
									EndIf
								EndIf
								BQ1->(DbSkip())
							Enddo
						Endif
					Endif

					nPos := 0

					If BAX->( MsSeek( xFilial("BAX")+ cCodRda + plsIntpad()+ cCodLoc ) )
						While !BAX->( Eof() ) .And. BAX->(BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC) == xFilial("BAX")+cCodRda + plsIntpad()+ cCodLoc
							If BAQ->( MsSeek( xFilial("BAQ")+BAX->(BAX_CODINT+BAX_CODESP) ) ) .And. (Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO)
								nPos := AScan(aEspeci, {|x|AllTrim(x[2]) == AllTrim(BAQ->BAQ_DESCBO)})
								If nPos == 0
									AaDd( aEspeci,{BAQ->BAQ_CODESP, BAQ->BAQ_DESCBO} )
								EndIf
							EndIf
							BAX->( DbSkip() )
						EndDo
					Endif	

				Else
					If PlsAliasExi("BQ1")
						BQ1->(DbSetORder(1))
						If BQ1->(MsSeek(xFilial("BQ1")+TrbBC1Prof->CODPRF))
							While !BQ1->(Eof()) .and. alltrim(xFilial("BQ1")+TrbBC1Prof->CODPRF) == alltrim(BQ1->(BQ1_FILIAL+BQ1_CODIGO))
								If BAQ->(MsSeek(xFilial("BAQ")+BQ1->BQ1_CODINT+BQ1->BQ1_CODESP))
									aadd(aEspeci,{BAQ->BAQ_CODESP, BAQ->BAQ_DESCBO})
								Endif
								BQ1->(DbSkip())
							Enddo
						Endif
					Endif

					If BAX->( MsSeek( xFilial("BAX")+ cCodRda + plsIntpad()+ cCodLoc ) )
						If BAQ->( MsSeek( xFilial("BAQ")+BAX->BAX_CODINT) ) .And. (Empty(BAX->BAX_DATBLO) .Or. dDataBase < BAX->BAX_DATBLO)
							While !BAQ->( Eof() )
								If !Empty(BAQ->BAQ_CBOS)
									nPos := AScan( aEspeci, {|x|AllTrim(x[2]) == AllTrim(BAQ->BAQ_DESCBO)})
									If nPos == 0
										AaDd(aEspeci,{BAQ->BAQ_CODESP,BAQ->BAQ_DESCBO})
									EndIf
								EndIf
								BAQ->( DbSkip() )
							EndDo
						EndIf
					EndIf
				Endif

				// Monta array de retorno
				AaDd( aRet,{ 	TrbBC1Prof->CODPRF,;
								TrbBC1Prof->NOME,;
								TrbBC1Prof->SIGLCR,;
								TrbBC1Prof->NUMCR,;
								TrbBC1Prof->ESTCR,;
								TrbBC1Prof->CGC,;
								TrbBC1Prof->CODOPE,;
								BAU->BAU_CODIGO,;
								BAU->BAU_NREDUZ,;
								BAU->BAU_CPFCGC,;
								BAU->BAU_CNES,;
								aEspeci} )
			EndIf
			TrbBC1Prof->( DbSkip() )
		EndDo
		TrbBC1Prof->( DbCloseArea() )
	EndIf

	If ! Empty(cOldAlias)
		DbSelectArea(cOldAlias)
	Endif

Else
	If cCodProf <> BB0->BB0_CODIGO
		BB0->( DbSetOrder(1) )
		BB0->( DbSeek(xFilial("BB0")+cCodProf) )
		If Empty(BB0->BB0_CODIGO)
			PlsLogFil(STR0050+cCodProf+STR0051+cCodRda,"profsaude.txt") //"Prof. de Saude não encontrado ->"###" Rda -> "
		EndIf
	Endif
	aEspeci := {}
	If PlsAliasExi("BQ1")
		BQ1->(DbSetORder(1))
		If BQ1->(MsSeek(xFilial("BQ1")+BB0->BB0_CODIGO))
			While !BQ1->(Eof()) .and. alltrim(xFilial("BQ1")+BB0->BB0_CODIGO) == alltrim(BQ1->(BQ1_FILIAL+BQ1_CODIGO))
				aadd(aEspeci,{BQ1->BQ1_CODESP,BQ1->BQ1_DESCRI})
				BQ1->(DbSkip())
			Enddo
		Endif
	Endif

	AaDd( aRet,{ 	BB0->BB0_CODIGO,;
					BB0->BB0_NOME,;
					BB0->BB0_CODSIG,;
					BB0->BB0_NUMCR,;
					BB0->BB0_ESTADO,;
					BB0->BB0_CGC,;
					BB0->BB0_CODOPE,;
					BAU->BAU_CODIGO,;
					BAU->BAU_NREDUZ,;
					BAU->BAU_CPFCGC,;
					BAU->BAU_CNES,;
					aEspeci} )
	
	Eval(bRestBB0)

Endif

Return(aRet)

/*/{Protheus.doc} PlsInitHx
Inicializa variaveis tipo HashMap caso o servidor nao seja Linux
@type function
@author victor.silva
@since 18/10/2016
/*/
function PLSInitHx(xObj,lHashMap)
default lHashMap := !IsSrvUnix()

if lHashMap
	xObj := THashMap():New()
else
	xObj := {} 
endif

return

/*/{Protheus.doc} PLSSetHash
//Alimenta o objeto HashMap (ou array caso o servidor for LINUX )
@author victor.silva
@since 20/10/2016
@version 1.0
@param xKey, caracter, Chave para guardar o conteudo a ser acessado posteriormente
@param xVarRet, caracter, Variavel onde sera armazenado o retorno 
@param xObj, caracter, Objeto/Array pai
@return boolean, incluiu o objeto no Hash solicitado?
/*/

function PLSSetHash(xKey,xVarPut,xObj)
local lRet		:= .F. 
local lHashMap 	:= !IsSrvUnix()

if lHashMap
	if ValType(xVarPut) == "A"
		lRet := xObj:Set(xKey,aClone(xVarPut))
	else
		lRet := xObj:Set(xKey,xVarPut)
	endif
else
	lRet := .T.
	if ValType(xVarPut) == "A"
		aAdd(xObj,{xKey,aClone(xVarPut)})
	else
		aAdd(xObj,{xKey,xVarPut})
	endif
endif

return lRet

/*/{Protheus.doc} PLSGetHash
Retorna objeto Contido dentro de um HashMap (ou array caso o servidor for LINUX) e o transfere parauma variavel de referencia 
@author victor.silva
@since 20/10/2016
@version 1.0
@param xKey, caracter, Chave para guardar o conteudo a ser acessado posteriormente
@param xVarRet, caracter, Variavel onde sera armazenado o retorno 
@param xObj, caracter, Objeto/Array pai
@return boolean, localizou o objeto no Hash solicitado?
/*/
function PLSGetHash(xKey,xVarRet,xObj)
local nPos		:= 0
local lRet		:= .F. 
local lHashMap 	:= !IsSrvUnix()

//Retorna o objeto de dados conforme configuracao do servidor
if lHashMap
	lRet := xObj:Get(xKey,xVarRet)
else
	if (Len(xObj) > 0) .And. (lRet := (nPos := aScan(xObj,{|x| x[1] == xKey})) > 0)
		if ValType(xObj[nPos,2]) == "A"
			xVarRet := aClone(xObj[nPos,2])
		else
			xVarRet := xObj[nPos,2]
		endif
	endif
endif

return lRet

/*/{Protheus.doc} PLSFreHash
Finaliza o objeto/array com as informações de retorno das rotinas
@author victor.silva
@since 09/11/2016
@param xObj, undefined, objeto a ser finalizado
@return null
/*/
function PLSFreHash(xObj)
local lRet		:= .F. 
local lHashMap 	:= !IsSrvUnix()

//Retorna o objeto de dados conforme configuracao do servidor
if lHashMap
	lRet := xObj:Clean()
else
	lRet := .T.
	PlsFreArr(@xObj)
endif

return lRet

/*/{Protheus.doc} PLSPosRec
Retorna o conteudo de um campo conforme parametros
@author victor.silva
@since 15/05/2017
@version undefined
@param cAlias, characters, alias do arquivo a ser posicionado
@param cChave, characters, chave do registro
@param nIdx, numeric, indice do arquivo a ser posicionado
@param nRecno, numeric, recno do do registro
@param cField, characters, campo a ser retornado
/*/
function PLSPosRec(cAlias,cChave,nIdx,nRecno,cField)
local aArea 	:= (cAlias)->(GetArea())
local cRet		:= "" 

default cAlias	:= ""
default cChave	:= ""
default nIdx	:= 0
default nRecno	:= 0
default cField	:= ""

if nRecno > 0
	(cAlias)->(DbGoTo(nRecno))
	cRet := (cAlias)->(cField)
else
	if nIdx > 0
		(cAlias)->(DbSetOrder(nIdx))
		if (cAlias)->(MsSeek(xFilial(cAlias) + cChave))
			cRet := (cAlias)->(cField)
		endif
	endif
endif

RestArea(aArea)

return cRet
