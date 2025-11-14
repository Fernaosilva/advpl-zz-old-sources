#INCLUDE "testa06.ch"
#INCLUDE "rwmake.ch" 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TESTA06   º Autor ³ Ewerton C Tomaz    º Data ³  26/11/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa de liberacao de itens nao aptos no estoque        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function TESTA06()

CHKTEMPLATE("DCM")

Private aCampos1 := {}
Private aTam1    := {}
Private aEstru1  := {}
Private aEstru2  := {}
Private TMP    := ""
Private cIndTrb1 := ""
Private cMark    := GETMARK()

cPerg := Padr("TEST03",Len(SX1->X1_GRUPO))
IniPerg()
If !Pergunte(cPerg)
	Return
Endif

DBSelectArea("SC9")
DBSetOrder(1)
If !(DBSeek(xFilial("SC9")+AllTrim(MV_PAR01)))
	MsgAlert(STR0001) //"Pedido nao Localizado !"
	Return
EndIF

Processa({|| CriaTmp() },STR0002) //"Gerando Arquivos Temporarios...."

Processa({|| GrvPV() } ,STR0003) //"Gerando dados do Pedido de Venda..."

// colunas do MarkBrow
AADD(aCampos1,{"TMP_EMITE"  ,"",""               })
AADD(aCampos1,{"TMP_PEDIDO" ,"",STR0004         }) //"Pedido"
AADD(aCampos1,{"TMP_ITEM"   ,"",STR0005           }) //"Item"
AADD(aCampos1,{"TMP_SEQUEN" ,"",STR0006         }) //"Sequen"
AADD(aCampos1,{"TMP_CLIE"   ,"",STR0007        }) //"Cliente"
AADD(aCampos1,{"TMP_LOJA"   ,"",STR0008           }) //"Loja"
AADD(aCampos1,{"TMP_PROD"   ,"",STR0009        }) //"Produto"
AADD(aCampos1,{"TMP_LOCAL"  ,"",STR0010          }) //"Local"
AADD(aCampos1,{"TMP_QTDLIB" ,"",STR0011,"@E 999999.99"}) //"Quant.Liberada"

DBSelectArea("TMP")
DBGoTop()
DBSetOrder(1)

// Declaracao das Variaveis
cCadastro  := STR0012 //"Liberacao de Pedidos Bloqueados por Estoque"
aRotina    := MenuDef()

Markbrow("TMP","TMP_EMITE",,aCampos1,,@cMark,,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finalize e deleta os arquivos temporarios criados.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DBSelectArea("TMP")
use
DBCloseArea()
If File(TMP+OrdBagExt())
	FErase(TMP+OrdBagExt())
End
If File(Left(cIndTrb1,7)+"1"+ORDBAGEXT())
	FErase(Left(cIndTrb1,7)+"1"+ORDBAGEXT())
End
Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ MenuDef  ³ Autor ³ Conrado Q. Gomes      ³ Data ³ 11.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definição do aRotina (Menu funcional)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TESTA06                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
	Local aRotina := {	{ STR0013	,"T_libSC9()"	,0	,1	,0	,.T.	}	}	//"Confirma"
Return(aRotina)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaTmp   ºAutor  ³Microsiga           º Data ³  08/18/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaTmp()

aTam1 := TamSX3("C9_PEDIDO")
AADD(aEstru1, {"TMP_PEDIDO"  ,"C",aTam1[1],aTam1[2]})
aTam1 := TamSX3("C9_ITEM")
AADD(aEstru1, {"TMP_ITEM"    ,"C",aTam1[1],aTam1[2]})
aTam1 := TamSX3("C9_SEQUEN")
AADD(aEstru1, {"TMP_SEQUEN"  ,"C",aTam1[1],aTam1[2]})
aTam1 := TamSX3("C9_CLIENTE")
AADD(aEstru1, {"TMP_CLIE"    ,"C",aTam1[1],aTam1[2]})
aTam1 := TamSX3("C9_LOJA")
AADD(aEstru1, {"TMP_LOJA"    ,"C",aTam1[1],aTam1[2]})
aTam1 := TamSX3("C9_PRODUTO")
AADD(aEstru1, {"TMP_PROD"    ,"C",aTam1[1],aTam1[2]})
aTam1 := TamSX3("C9_LOCAL")
AADD(aEstru1, {"TMP_LOCAL"   ,"C",aTam1[1],aTam1[2]})
aTam1 := TamSX3("C9_QTDLIB")
AADD(aEstru1, {"TMP_QTDLIB"  ,"N",aTam1[1],aTam1[2]})
AADD(aEstru1, {"TMP_EMITE"   ,"C",2 ,0 })
AADD(aEstru1, {"TMP_TM"   ,"C",3 ,0 })

TMP   := CriaTrab(aEstru1,.T.)
DBUseArea(.T.,,TMP,"TMP",.F.,.F.)
cIndTrb1 := CriaTrab(,.F.)
cChave1 := "TMP_PEDIDO+TMP_ITEM+TMP_SEQUEN"

IndRegua("TMP",Left(cIndTrb1,7)+"1",cChave1,,,STR0014 ) //"Criando Arquivo Temporario de Pedidos..."

DBClearIndex()
DBSetIndex(Left(cIndTrb1,7)+"1"+OrDBagExt())
DBSetOrder(1)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Grvpv     ºAutor  ³Microsiga           º Data ³  08/18/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Grvpv()

DBSelectArea("SC9")
DBSetOrder(1)
DBSeek(xFilial("SC9")+mv_par01)
lMens := .T.

While !Eof() .AND. xFilial("SC9") == SC9->C9_FILIAL .AND. SC9->C9_PEDIDO == MV_PAR01
	
	If SC9->C9_BLEST <> '10' .AND. SC9->C9_BLEST <> '' .AND. Empty(SC9->C9_NFISCAL)
		DBSelectArea("TMP")
		RecLock("TMP", .T.)
		REPLACE TMP_PEDIDO  with SC9->C9_PEDIDO
		REPLACE TMP_ITEM    with SC9->C9_ITEM
		REPLACE TMP_SEQUEN  with SC9->C9_SEQUEN
		REPLACE TMP_CLIE    with SC9->C9_CLIENTE
		REPLACE TMP_LOJA    with SC9->C9_LOJA
		REPLACE TMP_PROD    with SC9->C9_PRODUTO
		REPLACE TMP_LOCAL   with SC9->C9_LOCAL
		REPLACE TMP_QTDLIB  with SC9->C9_QTDLIB
		REPLACE TMP_EMITE   with " "            //cMark
		REPLACE TMP_TM   	  with MV_PAR02        //tipo de movimentacao
		
		MsUnlock()
	ENDIF
	
	DBSelectArea("SC9")
	DBSkip()
	
End

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ INIPERG  ³ Autor ³ Ewerton C Tomaz       ³ Data ³ 24,08,99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Inicializa as perguntas inclu¡ndo-as caso n„o existam      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static Function IniPerg
Local i
Local j

_cSavAlias := Alias()

DBSelectArea("SX1")
DBSetOrder(1)

cPerg := PADR(cPerg, Len(SX1->X1_GRUPO))

aRegs:={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01",STR0015,"","","mv_ch1","C",06,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","SC5","","","","",""}) //"Numero do Pedido ?"
For i:=1 to Len(aRegs)
	If !DBSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])  
				FieldPut(j,aRegs[i,j])
			EndIf
		Next
		MsUnlock()
	Endif
Next

DBSelectArea(_cSavAlias)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LibSC9    ºAutor  ³Microsiga           º Data ³  08/18/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function LibSC9()

PRIVATE cCusMed := GetMv("MV_CUSMED")


CHKTEMPLATE("DCM")

TMP->(DBGoTop())
While TMP->(!eof())
	
	If TMP->TMP_EMITE <> cMark
		TMP->(DBSkip())
		Loop
	EndIf
	
	cProduto := TMP->TMP_PROD
	nQtde    := TMP->TMP_QTDLIB
  @ 176,173 To 310,380 DIALOG oDlg1 TITLE STR0016 //"Qtde a ser Liberada"
  @ 07,10 Say STR0017              SIZE 40,10  //"Produto ==>"
  @ 28,10 Say STR0018               SIZE 40,10  //"Quantidade"
	@ 07,43 Say cProduto  Picture "@!"                SIZE 40,10
	@ 25,43 Get nQtde     Picture "@E 999,999,999.99" SIZE 40,10  Valid (nQtde<=TMP->TMP_QTDLIB)
	@ 45,40 BmpButton Type 1 Action Close(oDlg1)
	Activate Dialog oDlg1 Centered
	
	lMsErroAuto := .F.
	_aArraySD3 	:= {{"D3_TM", TMP->TMP_TM, Nil},; //DE6
	{"D3_COD"    ,TMP->TMP_PROD ,Nil},;
	{"D3_QUANT"  ,nQtde         ,Nil},;
	{"D3_UM"     ,Posicione("SB1",1,xFilial("SB1")+TMP->TMP_PROD,"B1_UM"),Nil},;
	{"D3_LOCAL"  ,TMP->TMP_LOCAL,Nil},;
	{"D3_EMISSAO",ddatabase     ,Nil},;
	{"D3_CUSTO1" ,0				,Nil},;
	{"D3_NUMPDV" ,TMP->TMP_PEDIDO,Nil},;
	{"D3_ITEMPV" ,TMP->TMP_ITEM,Nil}}
	MsExecAuto({|x,y|MATA240(x,y)},_aArraySD3,3)
	If lMsErroAuto
		MostraErro()
	Endif
	
	DbSelectArea("SB2")
	_aAreaSB2:=GetArea()
	
	l240 := .F.
	A240ATU()
	
	MsUnLock()
	RestArea(_aAreaSB2)
	
	DBSelectArea("TMP")
	RecLock("TMP",.F.)
	DBDELETE()
	MsUnlock()
	
	DBSkip()
	
End

MsgBox('Pedido liberado com sucesso !','Liberao Nao Apto','INFO')

Return
