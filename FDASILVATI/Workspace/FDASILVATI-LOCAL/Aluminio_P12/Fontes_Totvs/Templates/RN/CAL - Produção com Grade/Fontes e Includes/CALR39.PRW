#INCLUDE "CALR39.ch"
#INCLUDE "TOPCONN.CH"

/*/
Autor:  Fernando Roquete
Data:   27/05/2003
Funcao: Impressao Ficha Corte
/*/

TEMPLATE  Function CALR39()

CHKTEMPLATE("CAL")

cPerg := "CALR39"
ValidPerg()
IF !Pergunte(cPerg,.T.)
	return
ENDIF

cTitulo		:= STR0001 //"Ficha Corte"
Wnrel		:= "CALR39"
cDesc1  	:= STR0001 //"Ficha Corte"
cDesc2  	:= ""
cDesc3  	:= ""
vCol   		:= {}
NumPage  	:= 1 // Variavel numero de pagina
ValGrad		:= 1 // Variavel para verificacao da quantidade de itens impresso na pagina
_DescObs 	:=" "

oPrn:=TMSPrinter():New()
oPrn:SetPortrait()
oprn:setup()
aFichaOP     :={}
cTab_Cor     :=GetMv("MV_TABCOR")
Mv_Par01     :=Strzero(Val(Mv_Par01),6)
_QtdEmb      := GetMv("MV_QTDEMB")      // Qtd maxima de embalagem dependendo do cliente
Masc_Grade   := GetMv("MV_MASCGRD")
n1           := AT(",",Masc_Grade)
TamP         := Val( Left(Masc_Grade,n1-1) )
n2           := AT(",",Substr(Masc_Grade,n1+1) )
Taml         := Val( Substr(Masc_Grade,n1+1,n2-1) )
TamC         := Val( Substr(Masc_Grade,n1+n2+1) )


// Definicao de fontes
//                            nome            	/lar/alt/fromuser/bold/italic/underline/
oFont1 		:= TFont():New("Arial"      	  	,09,08,,.F.,,,,,.F.) //
oFont2 		:= TFont():New("Arial"      	  	,09,10,,.F.,,,,,.F.) //Conteudo dos Campos
oFont3Bold	:= TFont():New("Arial Black"	  	,09,20,,.T.,,,,,.F.) //Nome do Banco
oFont4 		:= TFont():New("Arial"      	  	,09,12,,.T.,,,,,.F.) //Dados do Recibo de Entrega
oFont5 		:= TFont():New("Arial"      	  	,09,18,,.T.,,,,,.F.) //Codigo de Compensação do Banco
oFont6 		:= TFont():New("Arial"      	  	,09,14,,.T.,,,,,.F.) //Codigo de Compensação do Banco
oFont7 		:= TFont():New("Arial"           	,09,10,,.T.,,,,,.F.) //Conteudo dos Campos em Negrito
oFont8 		:= TFont():New("Arial"           	,09,09,,.F.,,,,,.F.) //Dados do Cliente
oFont9 		:= TFont():New("Times New Roman" 	,09,10,,.T.,,,,,.F.) //Linha Digitavel
oFont9b  	:= TFont():New("Times New Roman" 	,14,15,,.T.,,,,,.F.)
oFont9c  	:= TFont():New("Times New Roman" 	,11,12,,.T.,,,,,.F.)
oFont10		:= TFont():New("Arial"      	  	,09,08,,.F.,,.T.,,,.F.) //

RptStatus({|| RunProc()})
Return

Static Function RunProc()
Local I, J
dbSelectArea("SC2")
dbOrderNickname("SC2_PLANO")
dbSeek(xFilial("SC2")+Mv_Par01,.T.)
While ! Eof() .And. SC2->C2_Filial==xFilial("SC2") .And.;
	SC2->C2_Plano==Mv_Par01
	
	_Plano   :=SC2->C2_Plano
	_Produto :=SC2->C2_Produto
	_Emissao :=SC2->C2_Emissao
	_CC      :=SC2->C2_CC
	aTamanho :={}
	_TotPares:=0
	_Tam     :=""
	_QtdTam  :=""
	_CodCor  :=""
	_DescCor :=""
	_DescSB4 :=""
	aSD4     :={}
	_CabPAI  :=.F.
	_CompPAI :=.F.
	While ! Eof() .And. SC2->C2_Filial==xFilial("SC2") .And.;
		SC2->C2_Plano  ==_Plano         .And.;
		SubStr(SC2->C2_Produto,1,TamP+TamL)==SubStr(_Produto,1,TamP+TamL)
		
		nPos := Ascan(aTamanho, {|aVal| aVal[1] ==SubStr(SC2->C2_Produto,TamP+TamL+1,TamC)})
		If nPos==0
			AADD(aTamanho,{SubStr(SC2->C2_Produto,TamP+TamL+1,TamC),SC2->C2_Quant})
		Else
			aTamanho[nPos,2] := aTamanho[nPos,2]+SC2->C2_Quant
		Endif
		
		dbSelectArea("SD4")
		dbOrderNickname("SD4_PLANO2")
		dbSeek(xFilial("SD4")+Mv_Par01+SC2->C2_Num+SC2->C2_Item+SC2->C2_Sequen+Space(02),.F.)
		While ! Eof() .And. SD4->D4_Filial==xFilial("SD4")  .And.;
			SD4->D4_Plano ==Mv_Par01        .And.;
			SD4->D4_Op    ==SC2->C2_Num+SC2->C2_Item+SC2->C2_Sequen+Space(02)
			
			_CodMp:=SubStr(SD4->D4_Cod,1,7)
			_CodCor:=SubStr(SD4->D4_Cod,8,3)
			
			While  ! Eof() .And. SD4->D4_Filial        ==xFilial("SD4") .And.;
				SD4->D4_Plano  ==Mv_Par01       .And.;
				SD4->D4_Op     ==SC2->C2_Num+SC2->C2_Item+SC2->C2_Sequen+Space(02) .And.;
				SubStr(SD4->D4_Cod,1,7) ==_CodMP       .And.;
				SubStr(SD4->D4_Cod,8,3) == _CodCor
				
				_Trt        := SD4->D4_Trt
				_QtdEmp     :=0
				_Cabedal    :=.F.
				_Componente := .F.
				
				While  ! Eof() .And. SD4->D4_Filial          ==xFilial("SD4") .And.;
					SD4->D4_Plano           ==Mv_Par01       .And.;
					SD4->D4_Op              ==SC2->C2_Num+SC2->C2_Item+SC2->C2_Sequen+Space(02) .And.;
					SubStr(SD4->D4_Cod,1,7) ==_CodMP      .And.;
					SubStr(SD4->D4_Cod,8,3) == _CodCor     .And.;
					SD4->D4_Trt              ==_Trt
					
					If SubStr(SD4->D4_Trt,1,1)=="A" .Or. SubStr(SD4->D4_Trt,1,1)=="1"  .Or. SubStr(SD4->D4_Trt,1,1)=="B"
						_DescMP := " "
						_UM     := " "
						dbSelectArea("SB4")
						dbSetorder(1)
						dbSeek(xFilial("SB4")+SubStr(SubStr(SD4->D4_Cod,1,7)+Space(15),1,15),.F.)
						If Found()
							Do Case
								Case  SB4->B4_TpProd=="1"
									_Cabedal  :=.T.
									_CabPAI   :=.T.
									
								Case  SB4->B4_TpProd=="2"
									_Componente :=.T.
									_CompPAI     :=.T.
							EndCase
							_QtdEmp := _QtdEmp+SD4->D4_Quant
							_DescMP := SubStr(SB4->B4_Desc,1,30)
							_Um     := SB4->B4_Um
						Endif
					Endif
					dbSelectArea("SD4")
					dbSkip()
				End
				
				If _QtdEmp > 0
					nPos := Ascan(aSD4, {|aVal| (aVal[1]+aVal[2]+aVal[3] ==_CodMP+_CodCor+_Trt) })
					If nPos==0
						AADD(aSD4,{_CodMP,_CodCor,_Trt ,_QtdEmp,_DescMP,_Um,_Cabedal,_Componente})
					Else
						aSD4[nPos,4] := aSD4[nPos,4]+_QtdEmp
					Endif
				Endif
				dbSelectArea("SD4")
			End
		End
		dbSelectArea("SC2")
		dbSkip()
	End
	
	For I:=1 to Len(aTamanho)
		_Tam      := _Tam+Right(Space(06)+StrZero(Val(aTamanho[I,1]),3),06)
		_QtdTam   := _QtdTam+ Right(Space(06)+StrZero(aTamanho[I,2],3),06)
		_TotPares := _TotPares+aTamanho[I,2]
	Next
	
	nPos := Ascan(aFichaOP, {|aVal| aVal[1] ==_Produto})
	If nPos==0
		dbSelectArea("SB4")
		dbSetorder(1)
		dbSeek(xFilial("SB4")+SubStr(SubStr(_Produto,1,Tamp)+Space(10),1,10),.F.)
		If Found()
			_DescSB4 :=  SubStr(SB4->B4_Desc,1,30)
		Endif
		
		dbSelectArea("SBV")
		dbSetorder(1)
		dbSeek(xFilial("SBV")+cTab_Cor+SubStr(SubStr(_Produto,Tamp+1,TamL)+Space(06),1,6),.F.)
		If Found()
			_CodCor  := Alltrim(SBV->BV_Chave)
			_DescCor := SubStr(SBV->BV_Descri,1,20)
		Endif
		aSort( aSD4,,, { |x, y| (x[1]+x[2] ) < (y[1]+y[2]) } )
		If Len(aSD4) > 0
			AADD(aFichaOP,{_Produto,_Emissao, _CodCor+"    "+_DescCor,_DescSB4,_CC,_Tam,_QtdTam,_TotPares,_Plano,aSD4,_CabPAI,_CompPAI})
		Endif
	Endif
	
	dbSelectArea("SC2")
End

_Impres  :=1
_LinGrid :=100
_Lin     :=0
_Ordem   :=1
cabeped()
_Sequen   :=0

SetRegua(Len(aFichaOP))
For I:= 1 to Len(aFichaOP)
	For J:=1 to 2
		_Imp :=.F.
		If J==1 .And. aFichaOP[i,11]==.T.
			_Imp :=.T.
		Endif
		If J==2 .And. aFichaOP[i,12]==.T.
			_Imp :=.T.
		Endif
		If _Imp
			_Sequen++
			oprn:say(_linGrid-30,0050,STR0002,oFont9,100) //"PLANO"
			oprn:say(_linGrid-30,0250, aFichaOP[i,9],oFont9b,100)
			oprn:say(_linGrid-30,0550, STR0003,oFont9,100) //"PRODUTO:"
			oprn:say(_linGrid-30,0750, SubStr(aFichaOP[i,1],1,Tamp)+"-"+SubStr(Alltrim(aFichaOP[i,3]),1,3),oFont9c,100)
			oprn:say(_linGrid-30,1010, Alltrim(SubStr(aFichaOP[i,3],4,50))+" - "+aFichaOP[i,4],oFont9,100)
			oprn:say(_linGrid-30,2000, STR0004+StrZero(_Sequen,6),oFont9,100) //"FICHA: "
			oprn:say(_linGrid+50,0050, STR0005,oFont9,100) //"F I C H A   D O   C O R T E"
			oprn:say(_linGrid+50,0550, IIF(J==1,STR0006+Alltrim(Str(J))+STR0007,STR0006+Alltrim(Str(J))+STR0008) ,oFont9,100) //"TIPO COMPONENTE: "###"  CABEDAL"###"TIPO COMPONENTE: "###"  COMPONENTE"
			oprn:say(_linGrid+50,1500, STR0009+aFichaOP[i,5],oFont9,100) //"C.CUSTO: "
			oprn:say(_linGrid+50,2000, STR0010+Dtoc(aFichaOP[i,2]),oFont9,100) //"DATA: "
			
			oprn:say(_linGrid+120,300,aFichaOP[i,6],oFont9,100)
			oprn:say(_linGrid+140,2000,STR0011+Alltrim(Str(aFichaOP[i,8])),oFont9,100) //"TOTAL: "
			oprn:say(_linGrid+160,300,aFichaOP[i,7],oFont9,100)
			
			oprn:Line(_linGrid-50,20,_linGrid-50,2300)
			oPrn:Line(_linGrid-50,530,_linGrid+100,530)
			oprn:Line(_linGrid-50,20,_linGrid+200,020)
			oprn:Line(_linGrid+20,530,_linGrid+20,2300)
			oprn:Line(_linGrid+100,20,_linGrid+100,2300)
			oPrn:Line(_linGrid-50,2300,_linGrid+200,2300)
			
			oprn:Line(_linGrid+200,20,_linGrid+200,2300)
			oprn:Line(_linGrid+200,20,_linGrid+1450,020)
			
			oprn:Line(_linGrid+200,440,_linGrid+1450,440)      //ANTES DO MATERIAL
			oprn:Line(_linGrid+200,1100,_linGrid+1450,1100)   //ANTES DA COR
			oprn:Line(_linGrid+200,1480,_linGrid+1450,1480)   //ANTES DA UN
			oprn:Line(_linGrid+200,1560,_linGrid+1450,1560)   //ANTES DO PREVISTO
			oprn:Line(_linGrid+200,1830,_linGrid+1450,1830)   //ANTES DO ENTREGUE
			oprn:Line(_linGrid+200,2035,_linGrid+1450,2035)   //ANTES DO DEVOLVIDO
			
			oprn:Line(_linGrid+200,2300,_linGrid+1450,2300)
			oprn:Line(_linGrid+1450,20,_linGrid+1450,2300)
			
			oprn:say(_linGrid+210,050, STR0012,oFont9,100) //"PECA"
			oprn:say(_linGrid+210,450, STR0013,oFont9,100) //"MATERIAL"
			oprn:say(_linGrid+210,1120,STR0014,oFont9,100) //"COR"
			oprn:say(_linGrid+210,1500, STR0015,oFont9,100) //"UM"
			oprn:say(_linGrid+210,1580, STR0016,oFont9,100) //"PREVISTO"
			oprn:say(_linGrid+210,1835, STR0017,oFont9,100) //"ENTREGUE"
			oprn:say(_linGrid+210,2050, STR0018,oFont9,100) //"DEVOLVIDO"
			
			oprn:Line(_linGrid+250,20,_linGrid+250,2300)
			
			_Ordem++
			_linGrid   := _linGrid+255
			_Contli    := 0
			_Col       := 50
			_nImp      := 1
			_Impresso  := 0
			aSD4       := aClone(aFichaOP[I,10])
			W          := 1
			_Cont      := 0
			_Total     := 0.0000
			
			While  (W<= Len(aSD4) )  .And. _Impresso <=29
				
				_Imp :=.F.
				Do Case
					Case  J==1 .And.  aSD4[W,7]==.T.
						_Imp :=.T.
					Case  J==2 .And.  aSD4[W,8]==.T.
						_Imp :=.T.
				EndCase
				
				If _Imp
					dbSelectArea("LF0")
					dbSetorder(1)
					dbSeek(xFilial("LF0")+SubStr(aSD4[W,3]+Space(10),1,10),.F.)
					If Found()
						_LF0_Descri := LF0->LF0_Descri
						
						dbSelectArea("SBV")
						dbSetorder(1)
						dbSeek(xFilial("SBV")+cTab_Cor+SubStr(aSD4[W,2]+Space(06),1,6),.F.)
						If Found()
							
							oprn:say(_linGrid,_Col,       SubStr(_LF0_Descri,1,20),oFont8,100)
							oprn:say(_linGrid,_Col+400,SubStr(aSD4[W,5],1,30),oFont8,100)
							oprn:say(_linGrid,_Col+1070,SubStr(SBV->BV_Descri,1,15),oFont8,100)
							oprn:say(_linGrid,_Col+1450,aSD4[W,6],oFont8,100)
							oprn:say(_linGrid,_Col+1600,LTrim(Str(aSD4[W,4],10,4)),oFont8,100)
							
							_linGrid := _linGrid +40
							_Impresso++
							_Total   := _Total+Val(Str(aSD4[W,4],9,4))
							_Cont++
							
						Endif
					Endif
					
					If  W< Len(aSD4)
						If (aSD4[W,1]+aSD4[W,2]<>aSD4[W+1,1]+aSD4[W+1,2])
							If _Cont>1
								oprn:Line(_linGrid,1580,_linGrid,1830)
								_linGrid := _linGrid +15
								oprn:say(_linGrid,_Col+1600,LTrim(Str(_Total,9,4)),oFont9,100)
								_linGrid := _linGrid +40
								_Cont    :=0
								_Total   :=0
							Else
								_linGrid := _linGrid +40
								_Cont    :=0
								_Total   :=0
							Endif
						Endif
					Endif
				Endif
				W++
			End
			
			_Col   :=40
			
			If _Impres<=1
				_Lin  :=0
			Else
				_Lin  :=1580
			Endif
			
			If _Impres>=2
				oprn:endpage()
				If I+1<=Len(aFichaOP)
					oprn:StartPage()
					_LinGrid  :=100
					_Lin      :=0
					cabeped()
				Endif
				_Impres:=1
			Else
				_LinGrid :=1680
				_Impres++
			Endif
		Endif
	Next
	IncRegua(I)
Next

oprn:PREVIEW()
oprn:end()
Ms_Flush()

RETURN


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ValidPerg   ³ Autor ³ MICROSIGA          ³ Data ³   /  /   ³±±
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

AADD(aRegs,{cPerg,"01",STR0019,STR0019,STR0019,"mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Plano            ?"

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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Cabeped  ³ Autor ³ Fernando              ³ Data ³ 01/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime Cabecalho do pedido de venda                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function cabeped()

oprn:startpage()

Return
