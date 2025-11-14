#INCLUDE "CALR40.ch"
#INCLUDE "TOPCONN.CH"

/*/
Autor:  Fernando Roquete
Data:   21/05/2003
Funcao: Requisicao de Abastecimento de Materia Prima
/*/

Template Function CALR40()

CHKTEMPLATE("CAL")

cPerg := "CALR40"
ValidPerg()
IF !Pergunte(cPerg,.T.)
	return
ENDIF

cTitulo		:= STR0001 //"Requisicao Abastecimento"
Wnrel		:= "CALR40"
cDesc1  	:= STR0002 //"Ordem de Producao"
cDesc2  	:= ""
cDesc3  	:= ""
vCol		:= {}
NumPage		:= 1
ValGrad		:= 1
_DescObs 	:=" "
cCabec2  	:=STR0003 //"PRODUTO     DESCRICAO                                                                                                                    AL        UN             QTD PREVISTA                   QTD ENTREGUE"


// Definicao de fontes
// nome            	/lar/alt/fromuser/bold/italic/underline/
oFont1 		:= TFont():New("Arial"      	  	,09,08,,.F.,,,,,.F.) //
oFont2 		:= TFont():New("Arial"      	  	,09,10,,.F.,,,,,.F.) //Conteudo dos Cpos
oFont3Bold  := TFont():New("Arial Black"	  	,09,20,,.T.,,,,,.F.) //Nome do Banco
oFont4 		:= TFont():New("Arial"      	  	,09,12,,.T.,,,,,.F.) //Dados do Recibo de Entrega
oFont5 		:= TFont():New("Arial"      	  	,09,18,,.T.,,,,,.F.) //Codigo de Compensação do Banco
oFont6 		:= TFont():New("Arial"      	  	,09,14,,.T.,,,,,.F.) //Codigo de Compensação do Banco
oFont7 		:= TFont():New("Arial"           	,09,10,,.T.,,,,,.F.) //Conteudo dos Campos em Negrito
oFont8 		:= TFont():New("Arial"           	,09,09,,.F.,,,,,.F.) //Dados do Cliente
oFont9 		:= TFont():New("Times New Roman" 	,09,10,,.T.,,,,,.F.) //Linha Digitavel
oFont10		:= TFont():New("Arial"      	  	,09,08,,.F.,,.T.,,,.F.) //


oPrn:=TMSPrinter():New()
oPrn:SetPortrait()
oprn:setup()
cTab_Cor   :=GetMv("MV_TABCOR")
cString    :="SC2"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Processa({|| RunProc()})
Return

Static Function RunProc()
Local cTam_PA := GetMv("MV_TAMPA") 
Mv_Par01       := Strzero(Val(Mv_Par01),6)
Mv_Par02       := Strzero(Val(Mv_Par02),6)
_aMP           := {}

cQuery1 := "SELECT D4_PLANO,D4_COD,D4_OP,D4_TRT,D4_QUANT,C2_EMISSAO,C2_CC,C2_PRODUTO, "
cQuery1 := cQuery1 + " B4_DESC,B4_UM,B4_APROPRI "
cQuery1 := cQuery1 + "  FROM "+RetSqlName("SD4")+" A,"+RetSqlName("SC2")+" B, "+RetSqlName("SB4")+" C "
cQuery1 := cQuery1 + "  WHERE D4_FILIAL        = '"+XFILIAL("SD4")+"'     AND  "
cQuery1 := cQuery1 + "        C2_FILIAL        = '"+XFILIAL("SC2")+"'     AND  "
cQuery1 := cQuery1 + "        B4_FILIAL        = '"+XFILIAL("SB4")+"'     AND  "
cQuery1 := cQuery1 + "        SUBSTRING(D4_COD,1,3)<>'MOD'                AND  "
cQuery1 := cQuery1 + "        SUBSTRING(D4_COD,1,7)=SUBSTRING(B4_COD,1,7) AND  "
cQuery1 := cQuery1 + "        D4_QUANT         > 0  AND  "
cQuery1 := cQuery1 + "        SUBSTRING(D4_OP,1,11)=C2_NUM+C2_ITEM+C2_SEQUEN AND "
cQuery1 := cQuery1 + "        D4_PLANO  BETWEEN '"+Mv_Par01+"' AND '"+Mv_Par02+"' AND "
cQuery1 := cQuery1 + "  A.D_E_L_E_T_<>'*'  AND "
cQuery1 := cQuery1 + "  B.D_E_L_E_T_<>'*'  AND "
cQuery1 := cQuery1 + "  C.D_E_L_E_T_<>'*' "

TCQuery cQuery1 NEW ALIAS "QSD4"
dbSelectArea("QSD4")
dbgotop()

ProcRegua(Reccount())
While ! Eof()
	
	_ProdPai :=SubStr(QSD4->C2_Produto,1,7)+Space(02)
	_CorPai  :=SubStr(QSD4->C2_Produto,8,3)+Space(3)
	_ProdFil :=SubStr(QSD4->D4_Cod,1,7)+"00000"+Space(3)
	_CorFil  :=SubStr(QSD4->D4_Cod,8,3)+Space(3)
	_Emissao :=Ctod(SubStr(QSD4->C2_Emissao,7,2)+"/"+SubStr(QSD4->C2_Emissao,5,2)+"/"+SubStr(QSD4->C2_Emissao,1,4))
	
	If SubStr(QSD4->D4_TRT,1,1)=="A" .Or. SubStr(QSD4->D4_TRT,1,1)=="B" .Or.;
		SubStr(QSD4->D4_TRT,1,1)=="C"
		_Setor :="1"
	Else
		_Setor :=SubStr(QSD4->D4_TRT,1,1)
	Endif
	
	_DescrPI :=""
	dbSelectArea("LF0")
	dbSetorder(1)
	dbSeek(xFilial("LF0")+_Setor,.T.)
	If Found()
		_DescrPI:=Alltrim(LF0->LF0_Descri)
	Endif
	
	nPos := Ascan(_aMP, {|aVal| aVal[1]+aVal[2] ==_Setor+QSD4->D4_Cod})
	If nPos==0
		AADD(_aMP,{_Setor,QSD4->D4_Cod,QSD4->D4_Quant,_Emissao,QSD4->C2_CC,QSD4->D4_Plano,_DescrPI,SubStr(QSD4->B4_Desc,1,30),QSD4->B4_UM,QSD4->B4_Apropri})
	Else
		_aMP[nPos,3] :=_aMP[nPos,3]+QSD4->D4_Quant
	Endif
	
	dbSelectArea("QSD4")
	dbSkip()
	IncProc()
End
QSD4->(dbCloseArea())

CabePed()

aSort( _aMP,,, { |x, y| x[1]+x[2] < y[1]+y[2] } )

I     := 1
_lEnd :=.F.
If  Len(_aMP)>0
	_Imp   := 1
	While I<=Len(_aMP) .And. ! _lEnd
		_Setor := SubStr(_aMP[i,1],1,1)
		_DtOp  := _aMP[I,4]
		_CC    := _aMP[I,5]
		_Plano := _aMP[I,6]
		_Cont  := 0
		
		If _Imp ==1
			oprn:say(080,500,STR0004,oFont9,100) //"  R  E  Q  U  I  S  I  C  A  O      D  E     A  B  A  S  T  E  C  I  M  E  N  T  O"
			oprn:say(150,040,STR0005+Dtoc(_DtOp)+STR0006+_Plano+STR0007+Dtoc(_DtOp)+STR0008+_CC,oFont8,100) //"DATA: "###"      PLANO: "###"      ENTR.PROD.: "###"      C.CUSTO.: "
			oprn:say(150,1750,STR0009+_aMP[i,7],oFont9,100) //"SETOR: "
			
			oPrn:Box(190,40,1600,2250)
			
			oprn:say(200,050,STR0010,oFont8,100) //"PRODUTO"
			oprn:say(200,230,STR0011,oFont8,100) //"DESCRICAO"
			oprn:say(200,1480,STR0012,oFont8,100) //"AL"
			oprn:say(200,1570,STR0013,oFont8,100) //"UM"
			oprn:say(200,1700,STR0014,oFont8,100) //"QTD PREVISTA"
			oprn:say(200,2000,STR0015,oFont8,100) //"QTD ENTREGUE"
			
			oprn:Line(240,040,240,2250)
			
			oprn:Line(190,210,1600,210)
			oprn:Line(190,1450,1600,1450)
			oprn:Line(190,1550,1600,1550)
			oprn:Line(190,1630,1600,1630)
			oprn:Line(190,1950,1600,1950)
			_nlin:=260
			_Imp++
			
		Else
			oprn:say(1700,500,STR0004,oFont9,100) //"  R  E  Q  U  I  S  I  C  A  O      D  E     A  B  A  S  T  E  C  I  M  E  N  T  O"
			oprn:say(1770,040,STR0005+Dtoc(_DtOp)+STR0006+_Plano+STR0007+Dtoc(_DtOp)+STR0008+_CC,oFont8,100) //"DATA: "###"      PLANO: "###"      ENTR.PROD.: "###"      C.CUSTO.: "
			oprn:say(1770,1750,STR0009+_aMP[i,7],oFont9,100) //"SETOR: "
			
			oPrn:Box(1810,40,3210,2250)
			
			oprn:say(1820,050,STR0010,oFont8,100) //"PRODUTO"
			oprn:say(1820,230,STR0011,oFont8,100) //"DESCRICAO"
			oprn:say(1820,1480,STR0012,oFont8,100) //"AL"
			oprn:say(1820,1570,STR0013,oFont8,100) //"UM"
			oprn:say(1820,1700,STR0014,oFont8,100) //"QTD PREVISTA"
			oprn:say(1820,2000,STR0015,oFont8,100) //"QTD ENTREGUE"
			
			oprn:Line(1860,040,1860,2250)
			
			oprn:Line(1810,210,3210,210)
			oprn:Line(1810,1450,3210,1450)
			oprn:Line(1810,1550,3210,1550)
			oprn:Line(1810,1630,3210,1630)
			oprn:Line(1810,1950,3210,1950)
			_nlin:=1880
			_Imp++
		Endif
		
		While (_Setor ==SubStr(_aMP[i,1],1,1))   .And. ( _Cont <= 25) .And.   ! _lEnd
			
			_DescBV:=Space(11)
			_DescTam:=""
			
			dbSelectArea("SBV")
			dbSetorder(1)
			dbSeek(xFilial("SBV")+cTab_Cor+SubStr(_aMP[i,2],8,3)+Space(03),.F.)
			If Found()
				_DescBV:=  SubStr(SBV->BV_Descri,1,11)
			Endif
			
			_CodTam :=SubStr(_aMP[i,2],11,2)
			
			If SubStr(_aMP[i,2],11,2)<>"00"
				dbSelectArea("SBV")
				dbSetorder(1)
				dbSeek(xFilial("SBV")+cTAM_PA+SubStr(_aMP[i,2],11,2)+Space(04),.F.)
				If Found()
					_DescTam:=  SubStr(SBV->BV_Descri,4,15)
				Endif
			Else
				_CodTam:=""
			Endif
			
			oprn:say(_nLin,050,SubStr(_aMP[i,2],1,7),oFont8,100)
			oprn:say(_nLin,230,_aMP[i,8],oFont8,100)
			oprn:say(_nLin,800,SubStr(_aMP[i,2],8,3),oFont8,100)
			oprn:say(_nLin,900,_DescBV,oFont8,100)
			oprn:say(_nLin,1165,_DescTam,oFont8,100)
			oprn:say(_nLin,1500,IIF(Empty(_aMP[i,10]),"D",_aMP[i,10]),oFont8,100)
			oprn:say(_nLin,1570,_aMP[i,9],oFont8,100)
			oprn:say(_nLin,1700,Str(_aMP[i,3],12,4),oFont8,100)
			oprn:Line(_nlin+35,040,_nlin+35,2250)
			_nlin:=_nlin+50
			
			_Cont++
			
			If (I+1) > Len(_aMP)
				_lEnd:=.T.
			Else
				I++
			Endif
		End
		If _Imp>2 .And. ! _lEnd
			oprn:endpage()
			oprn:StartPage()
			cabeped()
			_Imp:=1
		Endif
	End
Endif

oprn:PREVIEW()
oprn:end()

Ms_Flush()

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
Local i, j
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg  := PADR(cPerg,6)
aRegs :={}

AADD(aRegs,{cPerg,"01",STR0016,STR0016,STR0016,"mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Plano De           ?"
AADD(aRegs,{cPerg,"02",STR0017,STR0017,STR0017,"mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Plano Ate          ?"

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


Static Function cabeped()
oprn:startpage()    // inicia area de impressao
Return

