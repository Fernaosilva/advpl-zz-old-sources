#INCLUDE "CALR42.ch"
#INCLUDE "TOPCONN.CH"

/*/
Autor:    Fernando Roquete
Data:     30/05/2003
Funcao:   Impressao Resumo de Produtos por Plano de Producao
/*/

Template Function CALR42()

CHKTEMPLATE("CAL")

cPerg := "CALR42"
ValidPerg()
IF !Pergunte(cPerg,.T.)
	return
ENDIF

cTitulo		:= STR0001 //"Produtos por Plano de Producao"
Wnrel		:= "CALR42"
cDesc1  	:= STR0001 //"Produtos por Plano de Producao"
cDesc2  	:= ""
cDesc3  	:= ""
vCol	    := {}
NumPage	    := 1 // Variavel numero de pagina
ValGrad		:= 1 // Variavel para verificacao da quantidade de itens impresso na pagina
_DescObs    :=" "

oPrn:=TMSPrinter():New()
oprn:setup()
aFichaOP     :={}
cTab_Cor     :=GetMv("MV_TABCOR")
Mv_Par01     :=Strzero(Val(Mv_Par01),6)
_QtdEmb     := GetMv("MV_QTDEMB")      // Qtd maxima de embalagem dependendo do cliente
Masc_Grade   := GetMv("MV_MASCGRD")
_TamGrd      := GetMv("MV_TAMGRD")
n1           := AT(",",Masc_Grade)
TamP         := Val( Left(Masc_Grade,n1-1) )
n2           := AT(",",Substr(Masc_Grade,n1+1) )
Taml         := Val( Substr(Masc_Grade,n1+1,n2-1) )
TamC         := Val( Substr(Masc_Grade,n1+n2+1) )
aTamPad      :={}
aProduto     :={}
_DescCor    :=""
_Tam         :=""

// Definicao de fontes
//                            nome            	/lar/alt/fromuser/bold/italic/underline/
oFont1 		:= TFont():New("Arial"      	  	,09,08,,.F.,,,,,.F.) //
oFont2 		:= TFont():New("Arial"      	  	,09,10,,.F.,,,,,.F.) //Conteudo dos Campos
oFont3Bold  := TFont():New("Arial Black"	  	,09,20,,.T.,,,,,.F.) //Nome do Banco
oFont4 		:= TFont():New("Arial"      	  	,09,12,,.T.,,,,,.F.) //Dados do Recibo de Entrega
oFont5 		:= TFont():New("Arial"      	  	,09,18,,.T.,,,,,.F.) //Codigo de Compensação do Banco
oFont6 		:= TFont():New("Arial"      	  	,09,14,,.T.,,,,,.F.) //Codigo de Compensação do Banco
oFont7 		:= TFont():New("Arial"           	,09,10,,.T.,,,,,.F.) //Conteudo dos Campos em Negrito
oFont8 		:= TFont():New("Arial"           	,09,09,,.F.,,,,,.F.) //Dados do Cliente
oFont9 		:= TFont():New("Times New Roman" 	,09,10,,.T.,,,,,.F.) //Linha Digitavel
oFont10		:= TFont():New("Arial"      	  	,09,08,,.F.,,.T.,,,.F.) //

RptStatus({|| RunProc()})
Return

Static Function RunProc()

Local _Grd, I


_N1 := Len(_TamGrd)

While _n1 > 0
	_N1 := At(",",_TamGrd)
	If _N1 == 0
		_Tam      := Trim(_TamGrd)
		_TamGrd := ""
	Else
		_Tam      := Left( _TamGrd,_N1-1)
		_TamGrd := Substr(_TamGrd,_n1+1)
	Endif
	AADD(aTamPad,{_Tam,0})
End

dbSelectArea("SC2")
dbOrderNickname("SC2_PLANO")
dbSeek(xFilial("SC2")+Mv_Par01,.T.)
While ! Eof() .And. SC2->C2_Filial==xFilial("SC2") .And.;
	SC2->C2_Plano ==Mv_Par01
	
	dbSelectArea("SB1")
	dbSetorder(1)
	dbSeek(xFilial("SB1")+SC2->C2_Produto,.F.)
	If Found()
		If SB1->B1_Tipo<>"PI"
			_Plano   :=SC2->C2_Plano
			_Produto :=SC2->C2_Produto
			_Emissao :=SC2->C2_Emissao
			_CC      :=SC2->C2_CC
			aTamanho :=aClone(aTamPad)
			_DescCor :=""
			_DescSB4 :=""
			
			While ! Eof() .And. SC2->C2_Filial                     ==xFilial("SC2")   .And.;
				SC2->C2_Plano                      ==_Plano           .And.;
				SubStr(SC2->C2_Produto,1,TamP+TamL)==SubStr(_Produto,1,TamP+TamL)
				
				nPos := Ascan(aTamanho, {|aVal| aVal[1] ==SubStr(SC2->C2_Produto,TamP+TamL+1,TamC)})
				If nPos==0
					AADD(aTamanho,{SubStr(SC2->C2_Produto,TamP+TamL+1,TamC),SC2->C2_Quant})
				Else
					aTamanho[nPos,2] := aTamanho[nPos,2]+SC2->C2_Quant
				Endif
				
				dbSelectArea("SC2")
				dbSkip()
			End
			
			_DescCor :=""
			_DescSB4 :=""
			_LinRef  :=""
			_DescLin :=""
			
			dbSelectArea("SBV") 
			dbSetorder(1)
			dbSeek(xFilial("SBV")+cTab_Cor+SubStr(SubStr(_Produto,Tamp+1,TamL)+Space(06),1,6),.F.)
			If Found()
				_DescCor :=SubStr(SBV->BV_Descri,1,20)
			Endif
			
			dbSelectArea("SB4")
			dbSetorder(1)
			dbSeek(xFilial("SB4")+SubStr(SubStr(_Produto,1,Tamp)+Space(10),1,10),.F.)
			If Found()
				_DescSB4 :=  SubStr(SB4->B4_Desc,1,30)
				_LinRef  :=  SB4->B4_LinRef
				
				dbSelectArea("SX5")
				dbSetorder(1)
				dbSeek(xFilial("SX5")+"IR"+SubStr(_LinRef+Space(06),1,6),.F.)
				If Found()
					_DescLin :=SubStr(SX5->X5_Descri,1,20)
				Endif
			Endif
			
			AADD(aProduto,{_LinRef,_DescLin,SubStr(_Produto,1,TamP),SubStr(_Produto,TamP+1,TamL),_DescCor,_DescSB4,_Emissao,_CC,aTamanho})
			
			dbSelectArea("SC2")
		Else
			dbSelectArea("SC2")
			dbSkip()
		Endif
	Else
		dbSelectArea("SC2")
		dbSkip()
	Endif
End

_Impres  :=1
_LinGrid :=100
_Lin     :=50
_Ordem   :=1
_lEnd    :=.F.
_W       :=1
_Col     :=30
_Pag     :=1

If Len(aProduto)> 0
	aSort(aProduto,,, { |x, y| (x[1]+x[3]+x[4] ) < (y[1]+y[3]+y[4]) } )
	
	CabePed()
	
	aTotGer   :=aClone(aTamPad)
	SetRegua(Len(aProduto))
	While  (_W<= Len(aProduto)) .And.  ! _lEnd
		_Linha     :=aProduto[_W,1]
		aTotLin   :=aClone(aTamPad)
		
		While  _Linha   ==aProduto[_W,1] .And.  ! _lEnd
			
			aTotProd  :=aClone(aTamPad)
			_Produto  :=aProduto[_W,3]
			
			While  _Linha    ==aProduto[_W,1] .And.;
				_Produto ==aProduto[_W,3] .And.  ! _lEnd
				
				aSC2  :=aClone(aProduto[_W,9])
				
				oprn:say(_lin,30,aProduto[_W,3],oFont8,100)
				oprn:say(_lin,220,aProduto[_W,4],oFont8,100)
				oprn:say(_lin,400,aProduto[_W,5],oFont8,100)
				oprn:say(_lin,1000,aProduto[_W,6],oFont8,100)
				_Lin := _Lin+50
				
				If _Lin >=3000
					cabeped()
				Endif
				
				nCol :=95
				
				oPrn:Box(_Lin-10,20,_Lin+60,2250)
				
				For _Grd:= 1 to 28
					oprn:Line(_lin-10,nCol,_lin+60,nCol)
					nCol :=nCol+75
				Next
				
				_nTotGrd:= 0
				_Col       :=30
				
				For I:=1 to  Len(aSC2)
					If  aSC2[I,2] > 0
						oprn:say(_lin,_Col,transform(aSC2[I,2],"999"),oFont8,100)
						
						_nTotGrd:=_nTotGrd+aSC2[I,2]
						nPos := Ascan(aTotProd, {|aVal| aVal[1] ==aSC2[I,1]})
						If nPos==0
							AADD(aTotProd,{aSC2[I,1],aSC2[I,2]})
							AADD(aTotLin,  {aSC2[I,1],aSC2[I,2]})
							AADD(aTotGer, {aSC2[I,1],aSC2[I,2]})
						Else
							aTotProd[nPos,2] := aTotProd[nPos,2]+aSC2[I,2]
							aTotLin[nPos,2]   := aTotLin[nPos,2]+aSC2[I,2]
							aTotGer[nPos,2]  := aTotGer[nPos,2]+aSC2[I,2]
						Endif
					Endif
					_Col := _Col+75
				Next
				
				oprn:say(_lin,nCol-40,transform(_nTotGrd,"99999"),oFont8,100)
				_Lin := _Lin+90
				
				If _Lin >=3000
					cabeped()
				Endif
				
				If (_W+1) > Len(aProduto)
					_lEnd:=.T.
				Else
					_W++
				Endif
			End
			
			oprn:say(_lin,30,STR0002+_Produto,oFont8,100) //"TOTAL PRODUTO: "
			_Lin := _Lin+50
			_Col :=30
			nCol :=95
			
			oPrn:Box(_Lin-10,20,_Lin+60,2250)
			
			For _Grd:= 1 to 28
				oprn:Line(_lin-10,nCol,_lin+60,nCol)
				nCol :=nCol+75
			Next
			
			_nTotGrd:=0
			For I:=1 to  Len(aTotProd)
				If  aTotProd[I,2] > 0
					oprn:say(_lin,_Col,transform(aTotProd[I,2],"999"),oFont8,100)
					_nTotGrd:=_nTotGrd+aTotProd[I,2]
				Endif
				_Col := _Col+75
			Next
			oprn:say(_lin,nCol-40,transform(_nTotGrd,"99999"),oFont8,100)
			_Lin := _Lin+90
			
			If _Lin >=3000
				cabeped()
			Endif
			
		End
		
		oprn:say(_lin,30,STR0003+_Linha,oFont8,100) //"TOTAL LINHA: "
		_Lin := _Lin+50
		_Col :=30
		nCol :=95
		
		oPrn:Box(_Lin-10,20,_Lin+60,2250)
		
		For _Grd:= 1 to 28
			oprn:Line(_lin-10,nCol,_lin+60,nCol)
			nCol :=nCol+75
		Next
		
		_nTotGrd:=0
		For I:=1 to  Len(aTotLin)
			If  aTotLin[I,2] > 0
				oprn:say(_lin,_Col,transform(aTotLin[I,2],"999"),oFont8,100)
				_nTotGrd:=_nTotGrd+aTotLin[I,2]
			Endif
			_Col := _Col+75
		Next
		oprn:say(_lin,nCol-40,transform(_nTotGrd,"99999"),oFont8,100)
		_Lin := _Lin+90
		
		If  _Lin >=3000
			cabeped()
		Endif
		IncRegua(_W)
	End
	
	oprn:say(_lin,30,STR0004,oFont8,100) //"TOTAL GERAL"
	_Lin := _Lin+50
	_Col :=30
	nCol :=95
	
	oPrn:Box(_Lin-10,20,_Lin+60,2250)
	
	For _Grd:= 1 to 28
		oprn:Line(_lin-10,nCol,_lin+60,nCol)
		nCol :=nCol+75
	Next
	
	_nTotGrd:=0
	For I:=1 to  Len(aTotGer)
		If  aTotGer[I,2] > 0
			oprn:say(_lin,_Col,transform(aTotGer[I,2],"9999"),oFont8,100)
			_nTotGrd:=_nTotGrd+aTotGer[I,2]
		Endif
		_Col := _Col+75
	Next
	oprn:say(_lin,nCol-40,transform(_nTotGrd,"99999"),oFont8,100)
	_Lin := _Lin+90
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
Local j, i
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

AADD(aRegs,{cPerg,"01",STR0005,STR0005,STR0005,"mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Plano            ?"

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
Local _Grd, I
If _Pag > 1
	oprn:endpage()
	oprn:StartPage()
Endif

oprn:startpage()
_Lin        :=50

oprn:say(_lin,0700,STR0006,oFont8,100) //"RESUMO DE PRODUTOS POR PLANO DE PRODUCAO"
oprn:say(_lin,1900,Dtoc(ddatabase),oFont8,100)
oprn:say(_lin,2100,STR0007+Str(_Pag,4),oFont8,100) //"Pag."

_Pag++
_Lin := _Lin+100
oprn:Line(_lin,20,_lin,2300)
_Lin := _Lin+30

oprn:say(_lin,0030,STR0008+Mv_Par01,oFont9,100) //"PLANO: "
oprn:say(_lin,0500,STR0009+Dtoc(aProduto[1,7]),oFont9,100) //"Dt Entrada Producao: "
oprn:say(_lin,1200,STR0010+aProduto[1,8],oFont9,100) //"Centro Resultado: "
_Lin := _Lin+70

oprn:say(_lin,30,STR0011,oFont9,100) //"PRODUTO"
oprn:say(_lin,220,STR0012,oFont9,100) //"COR"
oprn:say(_lin,1000,STR0013,oFont9,100) //"DESCRICAO"
_Lin := _Lin+40
oprn:Line(_lin,30,_lin,2300)
_Lin := _Lin+40
nCol:=95
_Col :=30

oPrn:Box(_Lin-10,20,_Lin+60,2250)

For _Grd:= 1 to 28
	oprn:Line(_lin-10,nCol,_lin+60,nCol)
	nCol :=nCol+75
Next
oprn:say(_lin,nCol-60,STR0014,oFont8,100) //"TOTAL"

For I:=1 to  Len(aTamPad)
	oprn:say(_lin,_Col,aTamPad[I,1],oFont8,100)
	_Col := _Col+75
Next

_Lin := _Lin+70

Return
