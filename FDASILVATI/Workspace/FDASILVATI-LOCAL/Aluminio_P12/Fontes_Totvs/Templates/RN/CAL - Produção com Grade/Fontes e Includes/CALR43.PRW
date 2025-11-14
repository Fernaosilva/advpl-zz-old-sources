#INCLUDE "CALR43.ch"
#INCLUDE "TOPCONN.CH"

/*/
Autor:  Fernando Roquete
Data:   11/06/2003
Funcao: Impressao Ficha Extra
/*/

TEMPLATE Function CALR43()

CHKTEMPLATE("CAL")

cPerg := "CALR43"
ValidPerg()
IF !Pergunte(cPerg,.T.)
	return
ENDIF

cTitulo		:= STR0001 //"Ficha Extra"
Wnrel		:= "CALR43"
cDesc1  	:= STR0001 //"Ficha Extra"
cDesc2  	:= ""
cDesc3  	:= ""
vCol	    := {}
NumPage     := 1 // Variavel numero de pagina
ValGrad	    := 1 // Variavel para verificacao da quantidade de itens impresso na pagina
_DescObs    :=" "
Mv_Par01    :=Strzero(Val(Mv_Par01),6)
_QtdEmb    := GetMv("MV_QTDEMB")      // Qtd maxima de embalagem dependendo do cliente
Masc_Grade  := GetMv("MV_MASCGRD")
n1          := AT(",",Masc_Grade)
TamP        := Val( Left(Masc_Grade,n1-1) )
n2          := AT(",",Substr(Masc_Grade,n1+1) )
Taml        := Val( Substr(Masc_Grade,n1+1,n2-1) )
TamC        := Val( Substr(Masc_Grade,n1+n2+1) )


oPrn:=TMSPrinter():New()

oprn:setup()


// Definicao de fontes
//                            nome            	/lar/alt/fromuser/bold/italic/underline/
oFont1 		:= TFont():New("Arial"      	  	,09,08,,.F.,,,,,.F.)
oFont2 		:= TFont():New("Arial"      	  	,09,10,,.F.,,,,,.F.)
oFont3Bold  := TFont():New("Arial Black"	  	,09,20,,.T.,,,,,.F.)
oFont4 		:= TFont():New("Arial"      	  	,09,12,,.T.,,,,,.F.)
oFont5 		:= TFont():New("Arial"      	  	,09,18,,.T.,,,,,.F.)
oFont6 		:= TFont():New("Arial"      	  	,09,14,,.T.,,,,,.F.)
oFont7 		:= TFont():New("Arial"           	,09,10,,.T.,,,,,.F.)
oFont8 		:= TFont():New("Arial"           	,09,09,,.F.,,,,,.F.)
oFont9 		:= TFont():New("Times New Roman" 	,09,10,,.T.,,,,,.F.)
oFont9b  	:= TFont():New("Times New Roman" 	,14,15,,.T.,,,,,.F.)
oFont10		:= TFont():New("Arial"      	  	,09,08,,.F.,,.T.,,,.F.)

RptStatus({|| RunProc()})
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CALR43    ºAutor  ³Microsiga           º Data ³  11/06/03   º±±
±±º							 Alterado por Avelino Santiago Data 	07/12/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Executa o processamento                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RunProc()
Local I
aGrdLin  :={}
aSD4     :={}
_lEnd    :=.F.
aLinha   :={}
aSD4     :={}
aImpres  :={}


// Selecionando os itens da ficha auxiliar

cQuery1 := "SELECT D4_PLANO,D4_COD,D4_OP,D4_TRT,D4_QUANT,C2_EMISSAO,C2_CC,C2_PRODUTO,C2_QUANT, "
cQuery1 := cQuery1 + " C2_NUM, C2_ITEM, C2_SEQUEN, "
cQuery1 := cQuery1 + " SUBSTRING(C.B4_DESC,1,30) AS DESCSB4,C.B4_UM AS UMSB4,B1_LINREF,B1_LINPROD, "
cQuery1 := cQuery1 + " SUBSTRING(E.B4_DESC,1,30) AS DESCPA, F.BV_DESCRI AS DESCCOR, G.BV_DESCRI AS DESCCORPA "
cQuery1 := cQuery1 + "  FROM "+RetSqlName("SD4")+" A,"+RetSqlName("SC2")+" B, "+RetSqlName("SB4")+" C, "+RetSqlName("SB1")+" D, "
cQuery1 := cQuery1 + RetSqlName("SB4")+" E, "+RetSqlName("SBV")+" F, "+RetSqlName("SBV")+" G "
cQuery1 := cQuery1 + "  WHERE A.D4_FILIAL        = '"+XFILIAL("SD4")+"'     AND  "
cQuery1 := cQuery1 + "        B.C2_FILIAL        = '"+XFILIAL("SC2")+"'     AND  "
cQuery1 := cQuery1 + "        C.B4_FILIAL        = '"+XFILIAL("SB4")+"'     AND  "
cQuery1 := cQuery1 + "        D.B1_FILIAL        = '"+XFILIAL("SB1")+"'     AND  "
cQuery1 := cQuery1 + "        E.B4_FILIAL        = '"+XFILIAL("SB4")+"'     AND  "
cQuery1 := cQuery1 + "        F.BV_FILIAL        = '"+XFILIAL("SBV")+"'     AND  "
cQuery1 := cQuery1 + "        G.BV_FILIAL        = '"+XFILIAL("SBV")+"'     AND  "
cQuery1 := cQuery1 + "        SUBSTRING(D4_COD,1,3)    <>'MOD'                   AND  "
cQuery1 := cQuery1 + "        SUBSTRING(D4_COD,1,7)    =SUBSTRING(C.B4_COD,1,7)  AND  "
cQuery1 := cQuery1 + "        SUBSTRING(D4_OP,1,11)    =C2_NUM+C2_ITEM+C2_SEQUEN AND "
cQuery1 := cQuery1 + "        C2_PRODUTO               =B1_COD AND "
cQuery1 := cQuery1 + "        SUBSTRING(C2_PRODUTO,1,7)=SUBSTRING(E.B4_COD,1,7)  AND "
cQuery1 := cQuery1 + "        F.BV_TABELA+F.BV_CHAVE='"+GETMV("MV_TABCOR")+"'+SUBSTRING(D4_COD,8,3)  AND "
cQuery1 := cQuery1 + "        G.BV_TABELA+G.BV_CHAVE='"+GETMV("MV_TABCOR")+"'+SUBSTRING(C2_PRODUTO,8,3) AND "
cQuery1 := cQuery1 + "        D4_PLANO  ='"+Mv_Par01+"' AND "
cQuery1 := cQuery1 + "  A.D_E_L_E_T_<>'*'  AND "
cQuery1 := cQuery1 + "  B.D_E_L_E_T_<>'*'  AND "
cQuery1 := cQuery1 + "  C.D_E_L_E_T_<>'*'  AND "
cQuery1 := cQuery1 + "  D.D_E_L_E_T_<>'*'  AND "
cQuery1 := cQuery1 + "  E.D_E_L_E_T_<>'*'  AND "
cQuery1 := cQuery1 + "  F.D_E_L_E_T_<>'*'  AND "
cQuery1 := cQuery1 + "  G.D_E_L_E_T_<>'*'  "

TCQuery cQuery1 NEW ALIAS "QSD4"


dbSelectArea("QSD4")
dbgotop()
While ! Eof()
	
	_Emissao  :=Ctod(SubStr(QSD4->C2_Emissao,7,2)+"/"+SubStr(QSD4->C2_Emissao,5,2)+"/"+SubStr(QSD4->C2_Emissao,1,4))
	_DescrPI  :=""
	
	nPos := Ascan(aLinha, {|aVal| aVal[1] ==QSD4->B1_LinRef})
	If nPos==0
		AADD(aLinha,{QSD4->B1_LinRef})
	Endif
	
	If SubStr(QSD4->D4_Trt,1,1)=="A" .Or.  SubStr(QSD4->D4_Trt,1,1)=="B" .Or.;
		SubStr(QSD4->D4_Trt,1,1)=="C"
		_Setor :="1"
	Else
		_Setor :=SubStr(QSD4->D4_Trt,1,1)
	Endif
	
	dbSelectArea("LF0")
	dbSetorder(1)
	dbSeek(xFilial("LF0")+_Setor,.T.)
	If Found()
		_DescrPI:=Alltrim(LF0->LF0_Descri)
	Endif                               
	
	AADD(aSD4,{QSD4->B1_LinRef,QSD4->D4_Trt,SubStr(QSD4->D4_Cod,1,7),SubStr(QSD4->D4_Cod,8,3),QSD4->D4_Quant,SubStr(QSD4->C2_Produto,1,10),QSD4->C2_CC,_Emissao,QSD4->B1_LinProd,_DescrPI,QSD4->DescSB4,QSD4->DescCor,QSD4->UMSB4,QSD4->DescCorPa+" - "+QSD4->DescPA,SubStr(QSD4->C2_Produto,11,2),QSD4->C2_Quant,QSD4->C2_Num+QSD4->C2_Item+QSD4->C2_Sequen})
	
	
	dbSelectArea("QSD4")
	dbskip()
	
End

dbSelectArea("QSD4")
dbCloseArea()


aSort( aSD4,,, { |x, y| (x[1]+x[2]+x[3]+x[4]+x[6] < y[1]+y[2]+y[3]+y[4]+y[6]) } )
aSort( aLinha,,, { |x, y| x[1]< y[1] } )


SetRegua(Len(aLinha))
For I:=1 to Len(aLinha)
	
	cQuery1 := "SELECT A.LAN_LINHA,A.LAN_PI,A.LAN_MP,A.LAN_COR,A.LAN_PAI,A.LAN_DOCTO,A.LAN_CODOP,B.X5_DESCRI AS _DESCPI FROM "+RetSqlName("LAN")+" A,"+RetSqlName("SX5")+" B "
	cQuery1 := cQuery1 + "  WHERE A.LAN_FILIAL     = '"+XFILIAL("LAN")+"'  AND  "
	cQuery1 := cQuery1 + "        B.X5_FILIAL      = '"+XFILIAL("SX5")+"'  AND  "
	cQuery1 := cQuery1 + "        A.LAN_LINHA      = '"+aLinha[I,1]+"'     AND  "
	cQuery1 := cQuery1 + "        A.LAN_ATIVO='S'   AND  "
	cQuery1 := cQuery1 + "        B.X5_TABELA+B.X5_CHAVE='IQ'+LAN_CODOP  AND "
	cQuery1 := cQuery1 + "  A.D_E_L_E_T_<>'*'  AND "
	cQuery1 := cQuery1 + "  B.D_E_L_E_T_<>'*' "
	
	TCQuery cQuery1 NEW ALIAS "QLAN"
	
	dbSelectArea("QLAN")
	dbgotop()
	While ! Eof()
		lEnd :=.F.
		nPos := Ascan(aSD4, {|aVal| aVal[1]+aVal[2]+aVal[3]+aVal[4] ==QLAN->LAN_Linha+QLAN->LAN_PI+SubStr(QLAN->LAN_MP,1,7)+SubStr(QLAN->LAN_COR,1,3)})
		If nPos<>0
			While aSD4[nPos,1]+aSD4[nPos,2]+aSD4[nPos,3]+aSD4[nPos,4]==QLAN->LAN_Linha+QLAN->LAN_PI+SubStr(QLAN->LAN_MP,1,7)+SubStr(QLAN->LAN_COR,1,3)  .And. ! lEnd
				_ProdPAI :=Space(10)
				If ! Empty(QLAN->LAN_PAI)
					_ProdPAI :=SubStr(QLAN->LAN_PAI+Space(10),1,10)
					
					If _ProdPAI==aSD4[nPos,6]
						nPos2 := Ascan(aImpres, {|aVal| aVal[1]+aVal[2]+aVal[3]+aVal[4]+aVal[5]+aVal[15]+aVal[17] ==QLAN->LAN_Linha+QLAN->LAN_PI+_PRODPAI+SubStr(QLAN->LAN_MP,1,7)+SubStr(QLAN->LAN_COR,1,3)+QLAN->LAN_CODOP+QLAN->LAN_Docto})
						If nPos2==0
							AADD(aImpres,{QLAN->LAN_Linha,QLAN->LAN_PI,_PRODPAI,SubStr(QLAN->LAN_MP,1,7),SubStr(QLAN->LAN_COR,1,3),aSD4[nPos,5],aSD4[nPos,7],aSD4[nPos,8],aSD4[nPos,9],QLAN->_DescPI,aSD4[nPos,11],aSD4[nPos,12],aSD4[nPos,13],aSD4[nPos,14],QLAN->LAN_CodOp,aSD4[nPos,10],QLAN->LAN_Docto})
						Else
							aImpres[nPos2,6] :=aImpres[nPos2,6]+aSD4[nPos,5]
						Endif
					Endif
				Else
					nPos2 := Ascan(aImpres, {|aVal| aVal[1]+aVal[2]+aVal[3]+aVal[4]+aVal[5]+aVal[15]+aVal[17] ==QLAN->LAN_Linha+QLAN->LAN_PI+_PRODPAI+SubStr(QLAN->LAN_MP,1,7)+SubStr(QLAN->LAN_COR,1,3)+QLAN->LAN_CODOP+QLAN->LAN_Docto})
					If nPos2==0
						AADD(aImpres,{QLAN->LAN_Linha,QLAN->LAN_PI,_PRODPAI,SubStr(QLAN->LAN_MP,1,7),SubStr(QLAN->LAN_COR,1,3),aSD4[nPos,5],aSD4[nPos,7],aSD4[nPos,8],aSD4[nPos,9],QLAN->_DescPI,aSD4[nPos,11],aSD4[nPos,12],aSD4[nPos,13],aSD4[nPos,14],QLAN->LAN_CodOp,aSD4[nPos,10],QLAN->LAN_Docto})
					Else
						aImpres[nPos2,6] :=aImpres[nPos2,6]+aSD4[nPos,5]
					Endif
				Endif
				If nPos+1 > Len(aSD4)
					lEnd :=.T.
				Else
					nPos++
				Endif
			End
		Endif
		dbSelectArea("QLAN")
		dbSkip()
	End
	dbSelectArea("QLAN")
	dbCloseArea()
	IncRegua(I)
Next

aSort( aImpres,,, { |x, y| x[17]< y[17] } )
lEnd     := .F.
_Imp     :=1
I        :=1
_linGrid :=100

SetRegua(Len(aImpres))
While I <= Len(aImpres) .And. !lEnd
	_Docto   :=aImpres[I,17]
	_ContReg :=8
	lChk     :=.F.
	
	dbSelectArea("LAN")
	dbSetorder(2)
	dbSeek(xFilial("LAN")+aImpres[I,17],.F.)
	If Found()
		_cLinha := LAN->LAN_Linha
		_cPI    := LAN->LAN_PI
		_cMp    := SubStr(LAN->LAN_MP,1,7)
		_cCor   := SubStr(LAN->LAN_COR,1,3)
		_cPAI   := SubStr(LAN->LAN_PAI+Space(10),1,10)
		
		If Empty(_cPAI)
			nPos := Ascan(aSD4, {|aVal| aVal[1]+aVal[2]+aVal[3]+aVal[4]==_cLinha+_cPI+_cMp+_cCor})
		Else
			nPos := Ascan(aSD4, {|aVal| aVal[1]+aVal[2]+aVal[3]+aVal[4]+aVal[6] ==_cLinha+_cPI+_cMp+_cCor+_cPAI})
		Endif
		If nPos<>0
			lChk :=.T.
		Endif
	Endif
	
	While aImpres[I,17]==_Docto .And. ! lEnd
		If lChk
			If  _ContReg >7
				Do Case
					Case _Imp==1
						_LinGrid :=100
						oprn:Line(90,20,90,2300)
						oprn:Line(800,20,800,2300)
						oprn:Line(90,20,800,20)
						oprn:Line(90,2300,800,2300)
						
					Case _Imp==2
						_LinGrid :=900
						oprn:Line(890,20,890,2300)
						oprn:Line(1600,20,1600,2300)
						oprn:Line(890,20,1600,20)
						oprn:Line(890,2300,1600,2300)
						
					Case _Imp==3
						_LinGrid :=1700
						oprn:Line(1690,20,1690,2300)
						oprn:Line(2400,20,2400,2300)
						oprn:Line(1690,20,2400,20)
						oprn:Line(1690,2300,2400,2300)
						
					Case _Imp==4
						_LinGrid :=2500
						oprn:Line(2490,20,2490,2300)
						oprn:Line(3200,20,3200,2300)
						oprn:Line(2490,20,3200,20)
						oprn:Line(2490,2300,3200,2300)
						
					Otherwise
						oprn:endpage()
						oprn:StartPage()
						_LinGrid  :=100
						_Imp       :=1
						oprn:Line(90,20,90,2300)
						oprn:Line(800,20,800,2300)
						oprn:Line(90,20,800,20)
						oprn:Line(90,2300,800,2300)
				EndCase
				Cabped()
				_ContReg := 0
			Endif
			
			oprn:say(_linGrid,40,aImpres[I,4],oFont8,100)
			oprn:say(_linGrid,280,aImpres[I,11],oFont8,100)
			oprn:say(_linGrid,830,aImpres[I,12],oFont8,100)
			oprn:say(_linGrid,1760,aImpres[I,13],oFont8,100)
			oprn:say(_linGrid,1860,transform(aImpres[I,6],"9999999.9999"),oFont8,100)
			_linGrid  := _linGrid +40
			_ContReg++
			
			If I+1 > Len(aImpres)
				lEnd :=.T.
			Else
				I++
			Endif
		Else
			If I+1 > Len(aImpres)
				lEnd :=.T.
			Else
				I++
			Endif
		Endif
	End
	IncRegua(I)
End

oprn:PREVIEW()
oprn:end()
Ms_Flush()

RETURN


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CABPED    ºAutor  ³Microsiga           º Data ³  12/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cabecalho do Relatorio                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Cabped()
Local _J
_Imp++
lEnd2     :=.F.
aTamanho  :={}
aTamanho2 :={}
_cLinha   := ""
_cPI      := ""
_cMp      := ""
_cCor     := ""
_cPAI     := ""
_cDescrPI := ""

dbSelectArea("LAN")
dbSetorder(2)
dbSeek(xFilial("LAN")+aImpres[I,17],.F.)
If Found()
	_cLinha := LAN->LAN_Linha
	_cPI    := LAN->LAN_PI
	_cMp    := SubStr(LAN->LAN_MP,1,7)
	_cCor   := SubStr(LAN->LAN_COR,1,3)
	_cPAI   := SubStr(LAN->LAN_PAI+Space(10),1,10)
	
	If SubStr(LAN->LAN_PI,1,1)=="A" .Or.  SubStr(LAN->LAN_PI,1,1)=="B" .Or.;
		SubStr(LAN->LAN_PI,1,1)=="C"
		_Setor :="1"
	Else
		_Setor :=SubStr(LAN->LAN_PI,1,1)
	Endif
	
	dbSelectArea("LF0")
	dbSetorder(1)
	dbSeek(xFilial("LF0")+_Setor,.T.)
	If Found()
		_cDescrPI:=Alltrim(LF0->LF0_Descri)
	Endif
Endif

If Empty(_cPAI)
	nPos := Ascan(aSD4, {|aVal| aVal[1]+aVal[2]+aVal[3]+aVal[4]==_cLinha+_cPI+_cMp+_cCor})
Else
	nPos := Ascan(aSD4, {|aVal| aVal[1]+aVal[2]+aVal[3]+aVal[4]+aVal[6] ==_cLinha+_cPI+_cMp+_cCor+_cPAI})
Endif

If nPos<>0
	While aSD4[nPos,1]+aSD4[nPos,2]+aSD4[nPos,3]+aSD4[nPos,4]==_cLinha+_cPI+_cMp+_cCor  .And. ! lEnd2
		lOk :=.T.
		If ! Empty(_cPAI)
			If aSD4[nPos,6]<>_cPAI
				lOk :=.F.
			Endif
		Endif
		If lOk
			nPos2 := Ascan(aTamanho, {|aVal| aVal[1] ==aSD4[nPos,17]})
			If nPos2==0           //     op                    tam                   qtd
				AADD(aTamanho,{aSD4[nPos,17],aSD4[nPos,15],aSD4[nPos,16]})
			Endif
		Endif
		If nPos+1 > Len(aSD4)
			lEnd2 :=.T.
		Else
			nPos++
		Endif
	End
Endif

For _J:=1 to Len(aTamanho)
	nPos2 := Ascan(aTamanho2, {|aVal| aVal[1] ==aTamanho[_J,2]})
	If nPos2==0           //     op                    tam                   qtd
		AADD(aTamanho2,{aTamanho[_J,2],aTamanho[_J,3]})
	Else
		aTamanho2[nPos2,2]:=aTamanho2[nPos2,2]+aTamanho[_J,3]
	Endif
Next

aSort( aTamanho2,,, { |x, y| x[1] < y[1] } )
_Tam     :=""
_QtdTam  :=""
_TotPares:=0
W        :=1
_lEnd   :=.F.

While W <=Len(aTamanho2) .And. ! _lEnd
	_Tam       :=_Tam+Right(Space(06)+StrZero(Val(aTamanho2[W,1]),3),06)
	_QtdTam  :=_QtdTam+Right(Space(06)+StrZero(aTamanho2[W,2],3),06)
	_TotPares:=_TotPares+aTamanho2[W,2]
	
	If (W+1) > Len(aTamanho2)
		_lEnd:=.T.
	Else
		W++
	Endif
End

oprn:say(_linGrid,0050,STR0002+Mv_Par01,oFont9b,100) //"PLANO:"
oprn:say(_linGrid,0550, aImpres[i,10],oFont9,100)

_linGrid:=_linGrid+50
oprn:say(_linGrid,0550, STR0003+aImpres[i,9],oFont8,100) //"FABRICA: "
oprn:say(_linGrid,1050, STR0004+aImpres[i,7],oFont8,100) //"C.CUSTO: "
oprn:say(_linGrid,1800, STR0005+aImpres[i,17],oFont8,100) //"DOCTO: "

_linGrid:=_linGrid+50
oprn:say(_linGrid,0050, STR0006+Dtoc(aImpres[i,8]),oFont8,100) //"DATA: "

If Empty(aImpres[i,3])
	oprn:say(_linGrid,0550, STR0007,oFont8,100) //"PRODUTO: "
Else
	oprn:say(_linGrid,0550, STR0007+SubStr(aImpres[i,3],1,7)+" - "+SubStr(aImpres[i,3],8,3)+" - "+aImpres[i,14],oFont8,100) //"PRODUTO: "
Endif

_linGrid:=_linGrid+50
oprn:say(_linGrid,0050, STR0008+_cPI+"-"+_cDescrPI,oFont8,100) //"SETOR: "
_linGrid:=_linGrid+50
oprn:say(_linGrid,0050, STR0009,oFont9,100) //"F I C H A   A U X I L I A R "
_linGrid:=_linGrid+70

oprn:say(_linGrid,250,_Tam,oFont9,100)
_linGrid:=_linGrid+20
oprn:say(_linGrid,050, STR0010,oFont8,100) //"QUANTIDADE "
oprn:say(_linGrid,2000,STR0011+Alltrim(Str(_TotPares)),oFont9,100) //"TOTAL: "
_linGrid:=_linGrid+40
oprn:say(_linGrid,250,_QtdTam,oFont9,100)
_linGrid:=_linGrid+60

oprn:say(_linGrid,040, STR0012,oFont9,100) //"MATERIAL"
oprn:say(_linGrid,280, STR0013,oFont9,100) //"DESCRICAO"
oprn:say(_linGrid,830, STR0014,oFont9,100) //"COR"
oprn:say(_linGrid,1760,STR0015,oFont9,100) //"UM"
oprn:say(_linGrid,1860,STR0016,oFont9,100) //"PREVISTO"
oprn:say(_linGrid,2100,STR0017,oFont9,100) //"ENTREGUE"

_linGrid:=_linGrid+35
oprn:Line(_linGrid,20,_linGrid,2300)

_linGrid  := _linGrid +20

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ValidPerg   ³ Autor ³ MICROSIGA          ³ Data ³ 11/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas inclu¡ndo-as caso n„o existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg()
Local j, i
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

AADD(aRegs,{cPerg,"01",STR0018,STR0018,STR0018,"mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Plano            ?"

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
