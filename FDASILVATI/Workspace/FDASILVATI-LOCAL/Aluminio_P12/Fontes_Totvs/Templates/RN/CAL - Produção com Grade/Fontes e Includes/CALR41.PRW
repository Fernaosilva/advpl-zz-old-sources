#INCLUDE "CALR41.ch"
#include "rwmake.ch"
#IFNDEF WINDOWS
	#DEFINE PSAY SAY
#ENDIF
#INCLUDE "TOPCONN.CH"

/*/
Autor:  Fernando Roquete
Data:   29/05/2003
Funcao: Relacao de Expedicao por Plano Producao
/*/

Template Function CALR41()

CbTxt      :=""
CbCont     :=0
nOrdem     :=0
Alfa       :=0
Z          :=0
M          :=0
tamanho    :="P"
limite     :=220
titulo     :=STR0001 //"EXPEDICAO POR PLANO DE PRODUCAO"
cDesc1     :=PADC("",74)
cDesc2     :=""
cDesc3     :=PADC(" ",74)
cCabec     :=PADC(STR0002,27) //"Expedicao por Plano Producao"
cCabPro    :=""
cNatureza  :=""
aReturn    := { STR0003, 1,STR0004, 1, 2, 1,"",1 } //"Especial"###"Administracao"
nomeprog   :="CALR41"
cPerg      :="CALR41"
nLastKey   := 0
lContinua  :=.T.
_nLin      := 90
nCol       := 60
wnrel      := "CALR41"
nTipo      := 15
m_pag      := 01
cCabec1    :=STR0005 //" PLANO:                          DATA  ENTRADA PRODUCAO:"
cCabec2    :=STR0006 //"   PEDIDO TRANSPORTADORA                   VOLUMES      QTDE   FATURAM      OBS"
//         123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
vCol	    := {}
NumPage     := 1 // Variavel numero de pagina
ValGrad	    := 1 // Variavel para verificacao da quantidade de itens impresso na pagina
_DescObs    :=" "
aPedido     :={}
Masc_Grade  := GetMv("MV_MASCGRD")
n1          := AT(",",Masc_Grade)
TamP        := Val( Left(Masc_Grade,n1-1) )
n2          := AT(",",Substr(Masc_Grade,n1+1) )
Taml        := Val( Substr(Masc_Grade,n1+1,n2-1) )
TamC        := Val( Substr(Masc_Grade,n1+n2+1) )
_QtdEmb     := GetMv("MV_QTDEMB")      // Qtd maxima de embalagem dependendo do cliente

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tamanho do Formulario  (em Linhas)                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nTamNf:=83     // Apenas Informativo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas, busca o padrao                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString:="SC2"

CHKTEMPLATE("CAL")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ValidPerg()
Pergunte(cPerg,.F.)               // Pergunta no SX1

wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.T.)

If nLastKey == 27
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Posicao do Formulario na Impressora                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

#IFDEF WINDOWS
	RptStatus({|| RptDetail()})
	Return
	Static Function RptDetail()
#ENDIF

Mv_Par01 :=Strzero(Val(Mv_Par01),6)
Mv_Par02 :=Strzero(Val(Mv_Par02),6)
aPedido  :={}

dbSelectArea("SC2")
dbOrderNickname("SC2_PLANO")
dbSeek(xFilial("SC2")+Mv_Par01,.T.)

SetRegua(Reccount())
While ! Eof() .And. SC2->C2_Filial==xFilial("SC2") .And.;
	SC2->C2_Plano ==Mv_Par01
	
	dbSelectArea("SB1")
	dbSetorder(1)
	dbSeek(xFilial("SB1")+SC2->C2_Produto,.F.)
	If Found() .And.  SB1->B1_Tipo=="PA"
		dbSelectArea("SC6")
		dbSetorder(1)
		dbSeek(xFilial("SC6")+SC2->C2_Pedido+SC2->C2_ItemPV,.F.)
		If  Found()
			If SC6->C6_Cli  >= Mv_Par02 .And. SC6->C6_Cli <= Mv_Par03 .And.;
				SC6->C6_Loja >= Mv_Par04 .And. SC6->C6_Loja<= Mv_Par05
				
				nPos := Ascan(aPedido, {|aVal| aVal[1] ==SC2->C2_Pedido})
				If nPos==0
					dbSelectArea("SC5")
					dbSetorder(1)
					dbSeek(xFilial("SC5")+SC6->C6_Num,.F.)
					If Found()
						_Volume:=SC5->C5_Volume1+SC5->C5_Volume2+SC5->C5_Volume3+SC5->C5_Volume4
						dbSelectArea("SA1")
						dbSetorder(1)
						dbSeek(xFilial("SA1")+SC6->C6_CLI+SC6->C6_LOJA,.F.)
						If Found()
							_Transp:=""
							dbSelectArea("SA4")
							dbSetorder(1)
							dbSeek(xFilial("SA4")+SC5->C5_Transp,.F.)
							If Found()
								_Transp := SA4->A4_Nome
							Endif
							AADD(aPedido,{SC6->C6_Num,SC6->C6_CLI,SC6->C6_LOJA,SA1->A1_Nome, SC5->C5_Transp, _Volume,SC2->C2_Quant,_Transp,SC2->C2_Emissao,SC6->C6_Entreg})
						Endif
					Endif
				Else
					aPedido[nPos,7]:=aPedido[nPos,7]+SC2->C2_Quant
				Endif
			Endif
		Endif
	Endif
	dbSelectArea("SC2")
	dbSkip()
	IncRegua()
End

_Impres  :=1
_TotQtde :=0
_nLin    :=90
_TotGVol :=0
_TotGPar :=0
_TotG    :=0
I        :=1
_lEnd    :=.F.

aSort( aPedido,,, { |x, y| x[2]+x[3]+x[1] < y[2]+y[3]+y[1] } )

While  I<= Len(aPedido) .And. ! _lEnd
	If _nLin >= 55
		cCabec1  :=STR0007+Mv_Par01+STR0008 +Dtoc(aPedido[i,9]) //" PLANO: "###"       DATA  ENTRADA PRODUCAO:"
		_nLin:=Cabec(titulo,cCabec1,cCabec2,nomeprog,tamanho,nTipo)
		_nLin:= 9
	Endif
	
	_TotCli  :=0
	_TotCVol :=0
	_TotCPar :=0
	_ContPed :=0
	_Cliente :=aPedido[I,2]+aPedido[I,3]
	
	@ _nLin,001 PSAY  STR0009+aPedido[i,2]+"-"+aPedido[i,3]+" "+aPedido[i,4] //"CLIENTE: "
	_nLin++
	
	While aPedido[I,2]+aPedido[I,3] ==_Cliente .And. ! _lEnd
		
		@ _nLin,003 PSAY  aPedido[I,1]
		@ _nLin,010 PSAY  SubStr(Alltrim(aPedido[i,8]),1,25)
		@ _nLin,042 PSAY  "______"
		@ _nLin,052 PSAY  aPedido[i,7] Picture "9999999"
		@ _nLin,062 PSAY   Dtoc(aPedido[i,10])
		@ _nLin,072 PSAY   "_______"
		_nLin++
		_TotGVol :=_TotGVol+aPedido[i,6]
		_TotGPar :=_TotGPar+aPedido[i,7]
		_TotG++
		_TotCli++
		_TotCVol :=_TotCVol+aPedido[i,6]
		_TotCPar :=_TotCPar+aPedido[i,7]
		_ContPed++
		
		If (I+1) > Len(aPedido)
			_lEnd:=.T.
		Else
			I++
		Endif
	End
	_nLin++
	If _ContPed > 1
		@ _nLin,003 PSAY  STR0010 //"Sub-Total  - Cliente: "
		@ _nLin,052 PSAY  _TotCPar   Picture "9999999"
		_nLin     := _nLin+1
		@ _nLin,001 PSAY  Replicate("-",80)
		_nLin     := _nLin+1
		_ContPed  :=0
	Endif
End

If _TotGPar > 0
	_nLin     := _nLin+1
	If _nLin >= 65
		cCabec1  :=STR0007+Mv_Par01+STR0008 +Dtoc(aPedido[i,9]) //" PLANO: "###"       DATA  ENTRADA PRODUCAO:"
		_nLin:=Cabec(titulo,cCabec1,cCabec2,nomeprog,tamanho,nTipo)
		_nLin:= 9
	Endif
	@ _nLin,001 PSAY  STR0011 //"TOTAL GERAL "
	@ _nLin,052 PSAY  _TotGPar   Picture "9999999"
	_nLin     := _nLin+1
Endif

Ms_Flush()

Roda(cbcont,cbtxt,tamanho)

dbSelectArea("SC2")
Set Device To Screen
If aReturn[5] == 1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

RETURN


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ValidPerg   ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas inclu¡ndo-as caso n„o existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg()
Local j, I
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

AADD(aRegs,{cPerg,"01",STR0012,STR0012,STR0012,"mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Plano              ?"
AADD(aRegs,{cPerg,"02",STR0013,STR0013,STR0013,"mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Cliente De         ?"
AADD(aRegs,{cPerg,"03",STR0014,STR0014,STR0014,"mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Cliente Ate        ?"
AADD(aRegs,{cPerg,"04",STR0015,STR0015,STR0015,"mv_ch4","C",02,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Loja      De        ?"
AADD(aRegs,{cPerg,"05",STR0016,STR0016,STR0016,"mv_ch5","C",02,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Loja     Ate        ?"

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(_sAlias)

Return
