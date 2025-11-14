#INCLUDE "CALR45.ch"
#INCLUDE "TOPCONN.CH"

/*/
Autor:    Fernando Roquete
Data:     29/04/2003
Funcao:   Impressao Ordem Producao
/*/

TEMPLATE Function CALR45()

CHKTEMPLATE("CAL")

cPerg := "CALR37"
ValidPerg()
IF !Pergunte(cPerg,.T.)
	return
ENDIF

cTitulo	   := STR0001 //"Ordem Producao"
Wnrel	   := "CALR45"
cDesc1     := STR0002 //"Ordem de Producao"
cDesc2     := ""
cDesc3     := ""
vCol	   := {}
NumPage	   := 1 // Variavel numero de pagina
ValGrad	   := 1 // Variavel para verificacao da quantidade de itens impresso na pagina
_DescObs   :=" "
aPedido    := {}
aPedido2   := {}
_cTab      := GetMv("MV_TABCOR")
Mv_Par01   := Strzero(Val(Mv_Par01),6)
Mv_Par02   := Strzero(Val(Mv_Par02),6)
_QtdEmb    := GetMv("MV_QTDEMB")      // Qtd maxima de embalagem padrao da fabrica
Masc_Grade := GetMv("MV_MASCGRD")
n1         := AT(",",Masc_Grade)
TamP       := Val( Left(Masc_Grade,n1-1) )
n2         := AT(",",Substr(Masc_Grade,n1+1) )
Taml       := Val( Substr(Masc_Grade,n1+1,n2-1) )
TamC       := Val( Substr(Masc_Grade,n1+n2+1) )
_TamGrd    := GetMv("MV_TAMGRD")
_N1        := Len(_TamGrd)
aTamPad    := {}


// Definicao de fontes
// nome            	/lar/alt/fromuser/bold/italic/underline/
oFont1 		:= TFont():New("Mono AS"    	,08,08,,.F.,,,,,.F.) //
oFont2 		:= TFont():New("Arial"      	  	,09,10,,.F.,,,,,.F.)
oFont3Bold  := TFont():New("Arial Black"	  	,09,20,,.T.,,,,,.F.)
oFont4 		:= TFont():New("Arial"      	  	,09,12,,.T.,,,,,.F.)
oFont5 		:= TFont():New("Arial"      	  	,09,18,,.T.,,,,,.F.)
oFont6 		:= TFont():New("Arial"      	  	,09,14,,.T.,,,,,.F.)
oFont7 		:= TFont():New("Arial"           	,09,10,,.T.,,,,,.F.)
oFont8 		:= TFont():New("Arial"           	,09,09,,.F.,,,,,.F.)
oFont9 		:= TFont():New("Times New Roman" 	,09,10,,.T.,,,,,.F.)
oFont9b  	:= TFont():New("Times New Roman" 	,14,15,,.T.,,,,,.F.)
oFont10		:= TFont():New("Arial"      	  	,09,08,,.F.,,.T.,,,.F.) //

If Mv_Par05==1
	_DescObs:=Alltrim(Mv_Par07)+Alltrim(Mv_Par17)+Alltrim(Mv_Par18)
Endif

While _n1 > 0
	_N1 := At(",",_TamGrd)
	If _N1 == 0
		_Tam    := Trim(_TamGrd)
		_TamGrd := ""
	Else
		_Tam    := Left( _TamGrd,_N1-1)
		_TamGrd := Substr(_TamGrd,_n1+1)
	Endif
	AADD(aTamPad,{_Tam,0})
End

RptStatus({|| RunProc()})
Return

Static Function RunProc()
Local J, I, _nImp, _SG2, _Grd, nI, K
dbSelectArea("SC2")
dbOrderNickname("SC2_PLANO")
dbSeek(xFilial("SC2")+Mv_Par01,.T.)
While ! Eof() .And. SC2->C2_Filial  ==xFilial("SC2") .And.;
	SC2->C2_Plano>=Mv_Par01      .And.;
	SC2->C2_Plano<=Mv_Par02
	dbSelectArea("SB1")
	dbSetorder(1)
	dbSeek(xFilial("SB1")+SC2->C2_Produto,.F.)
	If Found() .And. SB1->B1_Tipo=="PA"
		dbSelectArea("SC6")
		dbSetorder(1)
		dbSeek(xFilial("SC6")+SC2->C2_Pedido+SC2->C2_ItemPV,.F.)
		If  Found()
			nPos := Ascan(aPedido2, {|aVal| aVal[1]+aVal[2] ==SC6->C6_Num+SC6->C6_Lingrd })
			If nPos==0
				dbSelectArea("LAC")
				dbSetorder(1)
				dbSeek(xFilial("LAC")+SC6->C6_Num+SC6->C6_Lingrd,.F.)
				If Found()
					dbSelectArea("SB1")
					dbSetorder(1)
					dbSeek(xFilial("SB1")+SC2->C2_Produto,.F.)
					If Found()
						_DescSB4 :=  SubStr(SB1->B1_Desc,1,30)
						
						dbSelectArea("SB4")
						dbSetorder(1)
						dbSeek(xFilial("SB4")+SubStr(SubStr(SC2->C2_Produto,1,Tamp)+Space(10),1,10),.F.)
						If Found()
							_DescSB4 :=  SubStr(SB4->B4_Desc,1,30)
						Endif
						
						dbSelectArea("SBV")
						dbSetorder(1)
						dbSeek(xFilial("SBV")+_cTab+SubStr(SubStr(SC2->C2_Produto,Tamp+1,TamL)+Space(06),1,6),.F.)
						If Found()
							_TCod    :=LAC->LAC_TCod
							_Tam     :=""
							_Tqtd    :=LAC->LAC_Tqtd
							_QtdTam  :=""
							_aTam    :={}
							aTamanho :=aClone(aTamPad)
							
							While .T.
								If (n1:=AT("/",_TCod))==0
									Exit
								Else
									_Tam :=_Tam+Right(Space(08)+Alltrim(Left(_TCod,n1-1)),8)
									_cCod:=Alltrim(Left(_TCod,n1-1))
									_TCod:=SubStr(_TCod,n1+1)
									
									If ( n1:=AT("/",_Tqtd))<>0
										_QtdTam:=_QtdTam+ Right(Space(08)+StrZero(Val(Left(_TQtd,n1-1)),3),8)  // ALTERADO
										
										AADD(_aTam,{_cCod,StrZero(Val(Left(_TQtd,n1-1)),3),0,0})    // ALTERADO
										nPos := Ascan(aTamanho, {|aVal| aVal[1] ==_cCod})
										If nPos<>0
											aTamanho[nPos,2] :=Val(Left(_TQtd,n1-1))
										Endif
										_TQtd:=SubStr(_TQtd,n1+1)
									Endif
								Endif
							End
							AADD(aPedido2,{SC6->C6_Num,SC6->C6_Lingrd,LAC->LAC_Qtegra,_QtdTam,_Tam,SC2->C2_Plano,SC2->C2_Produto,SC2->C2_Emissao,SC6->C6_Cli,SC6->C6_Loja,_DescSB4,SB1->B1_LinProd,SC2->C2_CC,SC2->C2_Emissao,Alltrim(SBV->BV_Chave)+"   "+SubStr(SBV->BV_Descri,1,20),LAC->LAC_Quant,LAC->LAC_PedCli,LAC->LAC_Entreg,aTamanho,LAC->LAC_ResGrd})
						Else
							MsgStop(STR0003+_cTab+"/"+SubStr(SC2->C2_Produto,Tamp+1,TamL)) //"Erro. Tabela/cor inexistente:"
						Endif
					Else
						MsgStop(STR0004+SC2->C2_Produto) //"Erro. Produto nao cadastrado:"
					Endif
				Else
					MsgStop(STR0005+SC6->C6_Num+"/"+SC6->C6_Lingrd) //"Erro. Pedido/Item grade nao encontrado:"
				Endif
			Endif
		Else
			MsgStop(STR0006+SC2->C2_Pedido+"/"+SC2->C2_ItemPV) //"Erro. Pedido/Item nao encontrado:"
		Endif
	Endif
	dbSelectArea("SC2")
	dbSkip()
End

aSort( aPEDIDO2,,, { |x, y| (x[1]+x[7] < y[1]+y[7]) } )

lEnd  :=.F.
_I      :=1

While _I<= Len(aPedido2) .And. ! lEnd
	_Pedido    :=aPedido2[_I,1]
	_ProdPAI  :=SubStr(aPedido2[_I,7],1,10)
	_Quant     :=0
	aTamPed  :={}
	_aTam      :={}
	_Verifica   :=.T.
	
	While   _I<= Len(aPedido2) .And. ! lEnd           .And.;
		aPedido2[_I,1]             ==_Pedido   .And.;
		SubStr(aPedido2[_I,7],1,10)==_ProdPAI  .And.;
		_Verifica                   == .T.
		
		_Quant  :=_Quant+aPedido2[_I,16]    // qtd de itens na grade
		aTamPed :=aClone(aPedido2[_I,19])    // tamanhos/qtd na grade
		For J:=1 to Len(aTamPed)
			nPos := Ascan(_aTam, {|aVal| aVal[1] ==aTamPed[J,1]})
			If nPos<>0
				_aTam[nPos,2] := StrZero(Val(_aTam[nPos,2])+aTamPed[J,2],3) // ALTERADO
			Else
				AADD(_aTam,{aTamPed[J,1],StrZero(aTamPed[J,2],3),0,0})      // ALTERADO
			Endif
		Next
		If _I+1 > Len(aPedido2)
			_I++
			lEnd :=.T.
		Else
			_I++
		Endif
		If aPedido2[_I-1,20] =="S"  // Respeita Grade
			_Verifica:= .F.
		Endif
	End
	
	If  _Quant > _QtdEmb
		_QtdOp :=0
		_Resto:=(_Quant/_QtdEmb)-Int(_Quant/_QtdEmb)
		If _Resto > 0
			_QtdOP:=Int(_Quant/_QtdEmb)+1
		Else
			_QtdOP:=Int(_Quant/_QtdEmb)
		Endif
	Else
		_QtdOp  :=1
	Endif
	
	For I:=1 to len(_aTam)
		If  Val(_aTam[i,2]) > 0
			_nQtdOpProd  :=Int(Val(_aTam[i,2])/_QtdOP)
			If _nQtdOpProd < 1
				_nQtdOpProd := 1
			Endif
			_aTam[i,3] :=_nQtdOpProd
		Endif
	Next
	
	aTamGrade:={}
	aOPGrade :={}
	_TotProd := 0
	
	For I:=1 to _QtdOP
		aTamanho :=aClone(aTamPad)
		For J:=1 to Len(_aTam)
			If _aTam[j,4]<Val(_aTam[j,2])
				_aTam[j,4] :=_aTam[j,4]+_aTam[j,3]
				_nQtd       :=_aTam[j,3]
				_TotProd   := _TotProd+_aTam[j,3]
				
				nPos := Ascan(aTamGrade, {|aVal| aVal[1]+aVal[2] ==StrZero(I,6)+_aTam[j,1]})
				If nPos<>0
					aTamGrade[nPos,3] :=aTamGrade[nPos,3]+_nQtd
				Else
					AADD(aTamGrade,{StrZero(I,6), _aTam[j,1],_nQtd})
				Endif
				
				nPos := Ascan(aOPGrade, {|aVal| aVal[1] ==StrZero(I,6)})
				If nPos<>0
					aOPGrade[nPos,2] :=aOPGrade[nPos,2]+_nQtd
				Else
					AADD(aOPGrade,{StrZero(I,6),_nQtd})
				Endif
			Endif
		Next
	Next
	
	
	For I:=1 to _QtdOP
		_Tam       :=""
		_QtdTam  :=""
		_TotPares:=0
		aTamanho :=aClone(aTamPad)
		For J:=1 to Len(_aTam)
			nPos := Ascan(aOPGrade, {|aVal| aVal[1] ==StrZero(I,6)})
			If nPos<>0
				If (_aTam[j,4]<Val(_aTam[j,2])) .And. (aOPGrade[nPos,2] <= _QtdEmb)
					If (Val(_aTam[j,2])-_aTam[j,4]) > (_QtdEmb-aOPGrade[nPos,2])
						_nQtd :=_QtdEmb-aOPGrade[nPos,2]
					Else
						_nQtd :=(Val(_aTam[j,2])-_aTam[j,4])
					Endif
					
					aOPGrade[nPos,2] :=aOPGrade[nPos,2]+_nQtd
					
					nPos := Ascan(aTamGrade, {|aVal| aVal[1]+aVal[2] ==StrZero(I,6)+_aTam[j,1]})
					If nPos<>0
						aTamGrade[nPos,3] :=aTamGrade[nPos,3]+_nQtd
						_TotTam           :=aTamGrade[nPos,3]
						_aTam[j,4]        :=_aTam[j,4]+_nQtd
						_Tam              :=_Tam+Space(08)+_aTam[j,1]
						_QtdTam           :=_QtdTam+Space(08)+StrZero(aTamGrade[nPos,3],2)
						_TotPares         :=_TotPares+aTamGrade[nPos,3]
						
						nPos := Ascan(aTamanho, {|aVal| aVal[1] ==_aTam[j,1]})
						If nPos<>0
							aTamanho[nPos,2] :=_TotTam
						Endif
					Endif
				Else
					nPos := Ascan(aTamGrade, {|aVal| aVal[1]+aVal[2] ==StrZero(I,6)+_aTam[j,1]})
					If nPos<>0
						_TotTam                  :=aTamGrade[nPos,3]
						_Tam                      :=_Tam+Space(08)+_aTam[j,1]
						_QtdTam                 :=_QtdTam+Space(08)+StrZero(aTamGrade[nPos,3],2)
						_TotPares               :=_TotPares+aTamGrade[nPos,3]
						
						nPos := Ascan(aTamanho, {|aVal| aVal[1] ==_aTam[j,1]})
						If nPos<>0
							aTamanho[nPos,2] :=_TotTam
						Endif
					Endif
				Endif
			Endif
		Next
		AADD(aPedido,{aPedido2[_I-1,1],aPedido2[_I-1,2],aPedido2[_I-1,3],_QtdTam,_Tam,aPedido2[_I-1,6],aPedido2[_I-1,7],aPedido2[_I-1,8],aPedido2[_I-1,9],aPedido2[_I-1,10],aPedido2[_I-1,11],aPedido2[_I-1,12],aPedido2[_I-1,13],aPedido2[_I-1,14],aPedido2[_I-1,15],_TotPares,aPedido2[_I-1,17],aPedido2[_I-1,18],aTamanho})
	Next
End

aSort( aPEDIDO,,, { |x, y| (x[1]+x[7] < y[1]+y[7]) } )

If Mv_Par08==1           //  Impressao  Ordem Producao
	If MsgYesNo(OemtoAnsi(STR0007)) //"Confirma impressao da Ordem de Producao"
		oPrn:=TMSPrinter():New()
		oPrn:SetPortrait()
		oprn:setup()
		
		_Impres  :=1
		_LinGrid :=100
		_Lin     :=0
		_Ordem   :=1
		cabeped()
		
		SetRegua(Len(aPedido))
		For I:= 1 to Len(aPedido)
			For J:=1 to aPedido[i,3]
				If  StrZero(_Ordem,3) >= StrZero(Val(Mv_Par03),3) .And.;
					StrZero(_Ordem,3) <= StrZero(Val(Mv_Par04),3)
					
					oprn:say(_linGrid-40,0050,STR0008,oFont9,100) //"PLANO"
					oprn:say(_linGrid,0050, aPedido[i,6],oFont9b,100)
					oprn:say(_linGrid-40,0350,STR0009,oFont9,100) //"VENDA"
					oprn:say(_linGrid,0350, aPedido[i,1],oFont9b,100)
					oprn:say(_linGrid-30,0550, STR0010+Alltrim(SubStr(aPedido[i,7],1,Tamp))+" - "+aPedido[i,15]+" - "+aPedido[i,11],oFont9,100) //"PRODUTO: "
					oprn:say(_linGrid-30,1900,STR0011+StrZero(_Ordem,3),oFont9,100) //"ORDEM: "
					oprn:say(_linGrid+50,0550, STR0012+aPedido[i,12],oFont9,100) //"FABRICA: "
					oprn:say(_linGrid+50,1100, STR0013+aPedido[i,13]+STR0014+Alltrim(Str(aPedido[i,3])),oFont9,100) //"C.CUSTO: "###"  QTD CAIXA: "
					oprn:say(_linGrid+50,2000, STR0015+Dtoc(aPedido[i,14]),oFont9,100) //"DATA: "
					
					oprn:say(_linGrid+120,050,aPedido[i,5],oFont9,100)
					oprn:say(_linGrid+140,2000,STR0016+Alltrim(Str(aPedido[i,16])),oFont9,100) //"TOTAL: "
					oprn:say(_linGrid+160,050,aPedido[i,4],oFont9,100)
					
					oprn:Line(_linGrid-50,20,_linGrid-50,2300)
					oPrn:Line(_linGrid-50,530,_linGrid+100,530)
					oprn:Line(_linGrid-50,20,_linGrid+200,020)
					oprn:Line(_linGrid+20,530,_linGrid+20,2300)
					oprn:Line(_linGrid+100,20,_linGrid+100,2300)
					oPrn:Line(_linGrid-50,2300,_linGrid+200,2300)
					
					oprn:Line(_linGrid+200,20,_linGrid+200,2300)
					oprn:Line(_linGrid+200,20,_linGrid+940,020)
					
					oprn:Line(_linGrid+200,1170,_linGrid+800,1170)
					oprn:Line(_linGrid+200,2300,_linGrid+940,2300)
					oprn:Line(_linGrid+800,20,_linGrid+800,2300)
					oprn:Line(_linGrid+870,20,_linGrid+870,2300)
					oprn:Line(_linGrid+940,20,_linGrid+940,2300)
					
					_Ordem++
					_linGrid  :=_linGrid+205
					_Contli   :=0
					_Col      :=30
					_nImp     :=1
					_Impresso :=0
					_aCompMP  :={}
					
					dbSelectArea("LAK")
					dbSetorder(1)
					dbSeek(xFilial("LAK")+SubStr(aPedido[i,7],1,Tamp)+Space(02)+SubStr(aPedido[i,7],Tamp+1,TamL)+Space(03),.F.)
					While ! Eof() .And.(LAK->LAK_Filial ==xFilial("LAK"))                                          .And.;
						(LAK->LAK_CodRef ==SubStr(aPedido[i,7],1,Tamp)+Space(02))   .And.;
						(LAK->LAK_CorCab ==SubStr(aPedido[i,7],Tamp+1,TamL)+Space(03)) .And.;
						(_Impresso       <30)
						
						_Imp :=.F.
						
						If SubStr(Alltrim(LAK->LAK_Compon),1,2)#"PI"
							dbSelectArea("SB4")
							dbSetorder(1)
							dbSeek(xFilial("SB4")+SubStr(SubStr(LAK->LAK_Mp,1,Tamp)+Space(15),1,15),.F.)
							If Found() .And. SB4->B4_PriImp=="S"
								_Imp :=.T.
							Endif
						Endif
						
						If _Imp
							dbSelectArea("LF0")
							dbSetorder(1)
							dbSeek(xFilial("LF0")+SubStr(LAK->LAK_Compon,1,10),.F.)
							If Found()
								_LF0_Descri:=LF0->LF0_Descri
								
								dbSelectArea("SB4")
								dbSetorder(1)
								dbSeek(xFilial("SB4")+SubStr(SubStr(LAK->LAK_Mp,1,Tamp)+Space(15),1,15),.F.)
								If Found()
									dbSelectArea("SBV")
									dbSetorder(1)
									dbSeek(xFilial("SBV")+_cTab+SubStr(LAK->LAK_Ccoord+Space(06),1,6),.F.)
									If Found()
										_Impresso++
										
										If SubStr(Alltrim(LAK->LAK_Compon),1,1)=="A"  .Or.;
											SubStr(Alltrim(LAK->LAK_Compon),1,1)=="B" .Or.;
											SubStr(Alltrim(LAK->LAK_Compon),1,1)=="C"
											_Compon :="1"
										Else
											_Compon :=SubStr(Alltrim(LAK->LAK_Compon),1,1)
										Endif
										AADD(_aCompMP,{SubStr(_LF0_Descri,1,20),SubStr(SB4->B4_Desc,1,28),SubStr(SBV->BV_Descri,1,12),_Compon,LAK->LAK_MP})
									Endif
								Endif
							Endif
						Endif
						dbSelectarea("LAK")
						dbSkip()
					End
					
					
					aSort(_aCompMP,,, { |x, y| (x[4]+x[5] < y[4]+y[5]) } )
					
					For _nImp:=1 to Len(_aCompMP)
						If _Contli == 15
							_Contli  :=0
							_Col      := 1180
							If _Impres <=1
								_linGrid:=305
							Else
								_linGrid:=1885
							Endif
						Endif
						
						oprn:say(_linGrid,_Col, _aCompMP[_nImp,1],oFont1,100)
						oprn:say(_linGrid,_Col+370,_aCompMP[_nImp,2],oFont1,100)
						oprn:say(_linGrid,_Col+900,_aCompMP[_nImp,3],oFont1,100)
						_linGrid  := _linGrid +40
						_Contli++
					Next
					
					_NomeCli :=""
					
					dbSelectArea("SA1")
					dbSetorder(1)
					dbSeek(xFilial("SA1")+aPedido[i,9]+aPedido[i,10],.F.)
					If Found()
						_NomeCli:=SA1->A1_Nome
					Endif
					
					If _Impres <=1
						oprn:say(930,040,STR0017+_DescObs,oFont9,100) //"OBS.: "
						oprn:say(1000,040,STR0018+aPedido[i,9]+"-"+aPedido[i,10]+"   "+_NomeCli,oFont9,100) //"CLIENTE: "
					Else
						oprn:say(2480,040,STR0017+_DescObs,oFont9,100) //"OBS.: "
						oprn:say(2550,040,STR0018+aPedido[i,9]+"-"+aPedido[i,10]+"   "+_NomeCli,oFont9,100) //"CLIENTE: "
					Endif
					
					_Cont :=1
					_Col   :=40
					
					If _Impres<=1
						_Lin  :=0
					Else
						_Lin  :=1580
					Endif
					
					If Mv_Par06==1
						aSG2:={}
						_OrdSG2:=999
						dbSelectArea("SG2")
						dbsetorder(1)
						dbSeek(xFilial("SG2")+aPedido[i,7],.F.)
						While ! EoF() .And. SG2->G2_Filial ==xFilial("SG2") .And.;
							SG2->G2_Produto==aPedido[i,7]
							
							AADD(aSG2,{SG2->G2_Descri,_OrdSG2})
							_OrdSG2:=_OrdSG2-1
							
							dbSelectArea("SG2")
							dbskip()
						End
						
						aSort(aSG2,,, { |x, y| (x[2] < y[2]) } )
						
						For _SG2:=1 to Len(aSG2)
							oprn:Line(_Lin+1070,_Col-20,_Lin+1070,_Col+500)
							oprn:Line(_Lin+1070,_Col-20,_Lin+1260,_Col-20)
							oprn:Line(_Lin+1070,_Col+500,_Lin+1260,_Col+500)
							oprn:Line(_Lin+1260,_Col-20,_Lin+1260,_Col+500)
							
							oprn:say(_Lin+1075,_Col,Alltrim(aSG2[_SG2,1])+STR0019+aPedido[i,12] ,oFont9,100) //" - FAB "
							oprn:say(_Lin+1105,_Col,STR0020,oFont8,100) //"PLANO:"
							oprn:say(_Lin+1105,_Col+180,aPedido[i,6],oFont8,100)
							oprn:say(_Lin+1135,_Col,STR0021,oFont8,100) //"FABRICA:"
							oprn:say(_Lin+1135,_Col+180,aPedido[i,12],oFont8,100)
							oprn:say(_Lin+1165,_Col,STR0022,oFont8,100) //"PRODUTO:"
							oprn:say(_Lin+1165,_Col+180,SubStr(aPedido[i,7],1,Tamp),oFont8,100)
							oprn:say(_Lin+1195,_Col,STR0023,oFont8,100) //"ORDEM:"
							oprn:say(_Lin+1195,_Col+180,StrZero(_Ordem-1,3),oFont8,100)
							oprn:say(_Lin+1225,_Col,STR0024,oFont8,100) //"QTDE:"
							oprn:say(_Lin+1225,_Col+180,Str(aPedido[i,16]),oFont8,100)
							
							If  _Cont<4
								_Col:=_Col+550
								_Cont++
							Else
								If _Impres<=1
									_Lin  :=250
								Else
									_Lin  :=1850
								Endif
								_Col  :=40
								_Cont:=1
							Endif
						Next
					Endif
					
					If _Impres>=2
						oprn:endpage()
						If I<Len(aPedido)            //J < aPedido[i,3]   I<=Len(aPedido)	  I:= 1 to Len(aPedido)
							oprn:StartPage()
							_LinGrid  :=100
							_Lin      :=0
							cabeped()
						Else
							If J < aPedido[i,3]
								oprn:StartPage()
								_LinGrid  :=100
								_Lin      :=0
								cabeped()
							Endif
						Endif
						_Impres:=1
					Else
						_LinGrid :=1680
						_Impres++
					Endif
				Else
					_Ordem++
				Endif
			Next
			IncRegua(I)
		Next
		
		oprn:PREVIEW()
		oprn:end()
		Ms_Flush()
	Endif
Endif


If Mv_Par09==1      // Imprime Via da Expedicao
	If MsgYesNo(OemtoAnsi(STR0025)) //"Confirma impressao da Via da Expedicao"
		_Impres :=1
		_LinGrid:=100
		_Lin    :=0
		_Ordem  :=1
		_lEnd   :=.F.
		_Pag    :=1
		_I      :=1
		
		oPrn:=TMSPrinter():New()
		oPrn:SetLandscape()
		
		oprn:setup()
		SetRegua(Len(aPedido))
		
		While _I <= Len(aPedido) .And.  ! _lEnd
			_Pedido :=aPedido[_I,1]
			_TotG   :=0
			aTotGer :=aClone(aTamPad)
			_ImpOp  :=1
			_linReg :=0
			cabeped2()
			
			While _Pedido==aPedido[_I,1]  .And. ! _lEnd
				For J:=1 to aPedido[_I,3]
					If   StrZero(_Ordem,3) >= StrZero(Val(Mv_Par03),3) .And.;
						StrZero(_Ordem,3) <= StrZero(Val(Mv_Par04),3)
						
						oprn:Line(_linGrid,30,_linGrid,3200)
						oprn:Line(_linGrid,30,_linGrid+60,30)
						oprn:Line(_linGrid,3200,_linGrid+60,3200)
						nCol  :=875
						For _Grd:= 1 to 28
							oprn:Line(_linGrid,nCol,_linGrid+60,nCol)
							nCol :=nCol+75
						Next
						
						oprn:say(_linGrid+10,090, StrZero(_Ordem,3),oFont8,100)
						oprn:say(_linGrid+10,210, Alltrim(SubStr(aPedido[_I,7],1,Tamp)),oFont8,100)
						oprn:say(_linGrid+10,440, Alltrim(SubStr(aPedido[_I,15],4,30)),oFont8,100)
						
						aSC2  :=aClone(aPedido[_I,19])
						_Col   := 885
						_SubT:=0
						
						For nI:=1 to  Len(aSC2)
							If  aSC2[nI,2] > 0
								oprn:say(_linGrid+10,_Col,transform(aSC2[nI,2],"999"),oFont8,100)
								_SubT:=_SubT+aSC2[nI,2]
								_TotG:=_TotG+aSC2[nI,2]
								
								nPos := Ascan(aTotGer, {|aVal| aVal[1] ==aSC2[nI,1]})
								If nPos==0
									AADD(aTotGer, {aSC2[nI,1],aSC2[nI,2]})
								Else
									aTotGer[nPos,2]  := aTotGer[nPos,2]+aSC2[nI,2]
								Endif
							Endif
							_Col := _Col+75
						Next
						oprn:say(_linGrid+10,3000,transform(_SubT,"99999"),oFont8,100)
						_linGrid :=_linGrid+60
						_ImpOp++
						_linReg++
						If _LinReg >=32
							oprn:Line(_linGrid,30,_linGrid,3200)
							cabeped2()
							_linReg:=0
						Endif
					Endif
					_Ordem++
				Next
				
				If (_I+1) > Len(aPedido)
					_lEnd:=.T.
				Else
					_I++
				Endif
			End
			
			If _LinReg >=31   //32
				oprn:Line(_linGrid,30,_linGrid,3200)
				cabeped2()
				_linReg:=0
			Endif
			
			oprn:Line(_linGrid,30,_linGrid,3200)
			_linGrid :=_linGrid+20
			
			oprn:Line(_linGrid,30,_linGrid,3200)
			oprn:Line(_linGrid,30,_linGrid+60,30)
			oprn:Line(_linGrid,3200,_linGrid+60,3200)
			oprn:say(_linGrid+10,50,STR0026,oFont8,100) //"Total Pedido"
			nCol  :=875
			For _Grd:= 1 to 28
				oprn:Line(_linGrid,nCol,_linGrid+60,nCol)
				nCol :=nCol+75
			Next
			
			nCol  :=875
			_nTotGrd:=0
			For I:=1 to  Len(aTotGer)
				If  aTotGer[I,2] > 0
					oprn:say(_linGrid,nCol,transform(aTotGer[I,2],"9999"),oFont8,100)
					_nTotGrd:=_nTotGrd+aTotGer[I,2]
				Endif
				nCol := nCol+75
			Next
			oprn:say(_linGrid,3000,transform(_nTotGrd,"99999"),oFont8,100)
			_linGrid :=_linGrid+60
			oprn:Line(_linGrid,30,_linGrid,3200)
			_linGrid :=_linGrid+60
			oprn:say(_linGrid,040, STR0027,oFont8,100) //"EMBALADO EM:  ____/____/____"
			oprn:say(_linGrid,1000,STR0028,oFont8,100) //"EXPEDIDOR:  _________________"
			oprn:say(_linGrid,1800,STR0029+transform(_ImpOp-1,"9999"),oFont8,100) //"TOTAL ORDENS: "
			oprn:say(_linGrid,2500,STR0030+transform(_TotG,"9999"),oFont8,100) //"TOTAL PARES: "
			_linGrid :=_linGrid+60
			IncRegua(_I)
		End
		
		oprn:PREVIEW()
		oprn:end()
		Ms_Flush()
	Endif
Endif


If  (Mv_Par10==1) .Or. (Mv_Par11==1)  // Imprime Ficha de Acompanhamento(Palmilha/Sola)
	If MsgYesNo(OemtoAnsi(STR0031)) //"Confirma impressao da Ficha de Acompanhamento"
		For K:=1 to 2
			_Imprime:=.F.
			If K==1 .And. Mv_Par10==1
				_Imprime:=.T.
				_TpFch := "1"
			Endif
			If K==2 .And. Mv_Par11==1
				_Imprime:=.T.
				_TpFch := "2"
			Endif
			
			If _Imprime
				_Ordem   :=1
				aImpres   :={}
				oPrn:=TMSPrinter():New()
				oPrn:SetPortrait()
				oprn:setup()
				
				SetRegua(Len(aImpres))
				
				For I:= 1 to Len(aPedido)
					For J:=1 to aPedido[i,3]
						If  StrZero(_Ordem,3) >= StrZero(Val(Mv_Par03),3) .And.;
							StrZero(_Ordem,3) <= StrZero(Val(Mv_Par04),3)
							
							dbSelectArea("LAK")
							dbSetorder(1)
							dbSeek(xFilial("LAK")+SubStr(aPedido[i,7],1,Tamp)+Space(02)+SubStr(aPedido[i,7],Tamp+1,TamL)+Space(03),.F.)
							While ! Eof() .And. (LAK->LAK_Filial     ==xFilial("LAK"))                                          .And.;
								(LAK->LAK_CodRef ==SubStr(aPedido[i,7],1,Tamp)+Space(02))   .And.;
								(LAK->LAK_CorCab ==SubStr(aPedido[i,7],Tamp+1,TamL)+Space(03))
								
								dbSelectArea("SB4")
								dbSetorder(1)
								dbSeek(xFilial("SB4")+SubStr(SubStr(LAK->LAK_Mp,1,Tamp)+Space(15),1,15),.F.)
								If Found()
									If  SB4->B4_TpFch==_TpFch
										_DescSB4 :=  SubStr(SB4->B4_Desc,1,30)
										_CorMp      :=""
										_CorPa      :=""
										dbSelectArea("SBV")
										dbSetorder(1)
										dbSeek(xFilial("SBV")+_cTab+SubStr(LAK->LAK_Ccoord+Space(06),1,6),.F.)
										If Found()
											_CorMp :=SBV->BV_Descri
										Endif
										
										dbSelectArea("SBV")
										dbSetorder(1)
										dbSeek(xFilial("SBV")+_cTab+SubStr(LAK->LAK_CorCab+Space(06),1,6),.F.)
										If Found()
											_CorPa :=SBV->BV_Descri
										Endif
										
										dbSelectArea("LAL")
										dbSetorder(1)
										dbSeek(xFilial("LAL")+Alltrim(SubStr(aPedido[i,7],1,Tamp))+Space(02)+SubStr(LAK->LAK_Compon,1,6),.F.)
										If Found()  .And. LAL->LAL_GerTal=="S"
											//                                                  linha1                                                           produtoPA                                             mp3                                    cor mp4                              cc5                dt emissao6           linha prod7         op8                  chav p/ aglutinar9                  tam10       qtd tam11     total grd12                  Cor13   Plano14     corPA15                  DescCorPA16  UM17               MP18                     DESCPA19
											AADD(aImpres,{SubStr(Alltrim(SubStr(aPedido[i,7],1,Tamp)),1,2),Alltrim(SubStr(aPedido[i,7],1,Tamp)), SubStr(LAK->LAK_MP,1,7),SubStr(LAK->LAK_CCOORD,1,3),aPedido[i,13] ,Dtoc(aPedido[i,14]),aPedido[i,12],StrZero(_Ordem,3),StrZero(LAL->LAL_LotPad,3),aPedido[i,5],aPedido[i,4],aPedido[i,16],_CorMp,aPedido[i,6],Alltrim(LAK->LAK_CorCab),_CorPA,SB4->B4_Um,SubStr(SB4->B4_Desc,1,30),aPedido[i,11]})
										Endif
									Endif
								Endif
								dbSelectArea("LAK")
								dbSkip()
							End
							_Ordem++
						Else
							_Ordem++
						Endif
					Next
					IncRegua(I)
				Next
				
				aSort( aImpres,,, { |x, y| x[8]+x[9] < y[8]+y[9] } )
				lEnd      := .F.
				_Imp     :=1
				I           :=1
				_linGrid :=100
				
				SetRegua(Len(aImpres))
				
				While I<=Len(aImpres) .And. ! lEnd
					_Docto     :=aImpres[I,8]
					_ContReg :=5
					
					While aImpres[I,8]==_Docto .And. ! lEnd
						If  _ContReg >4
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
							Cabped3(I,k)
							_ContReg := 0
						Endif
						
						oprn:say(_linGrid,40,aImpres[I,3],oFont8,100)
						oprn:say(_linGrid,280,aImpres[I,18],oFont8,100)
						oprn:say(_linGrid,830,aImpres[I,13],oFont8,100)
						oprn:say(_linGrid,1230,aImpres[I,17],oFont8,100)
						_linGrid  := _linGrid +40
						
						If I+1 > Len(aImpres)
							lEnd :=.T.
						Else
							I++
						Endif
					End
					IncRegua(I)
				End
				
				oprn:PREVIEW()
				oprn:end()
				Ms_Flush()
			Endif
		Next
	Endif
Endif


If Mv_Par12==1           //  Impressao  Ficha Externa
	If MsgYesNo(OemtoAnsi(STR0032)) //"Confirma impressao da Ficha Externa"
		oPrn:=TMSPrinter():New()
		oPrn:SetPortrait()
		oprn:setup()
		
		_Impres   :=1
		_LinGrid  :=100
		_Ordem   :=1
		cabeped()
		
		SetRegua(Len(aPedido))
		For I:= 1 to Len(aPedido)
			For J:=1 to aPedido[i,3]
				If  StrZero(_Ordem,3) >= StrZero(Val(Mv_Par03),3) .And.;
					StrZero(_Ordem,3) <= StrZero(Val(Mv_Par04),3)
					
					oPrn:Box(_LinGrid-50,40,_LinGrid+350,2300)
					oprn:say(_linGrid-40,0050,STR0008,oFont9,100) //"PLANO"
					oprn:say(_linGrid,0050, aPedido[i,6],oFont9b,100)
					oprn:say(_linGrid-40,0350,STR0009,oFont9,100) //"VENDA"
					oprn:say(_linGrid,0350, aPedido[i,1],oFont9b,100)
					oprn:say(_linGrid-40,0550, STR0010+Alltrim(SubStr(aPedido[i,7],1,Tamp))+" - "+aPedido[i,15]+" - "+aPedido[i,11],oFont9,100) //"PRODUTO: "
					oprn:say(_linGrid-40,1900,STR0011+StrZero(_Ordem,3),oFont9,100) //"ORDEM: "
					oprn:say(_linGrid+50,0550, STR0012+aPedido[i,12],oFont9,100) //"FABRICA: "
					oprn:say(_linGrid+50,1100, STR0013+aPedido[i,13]+STR0014+Alltrim(Str(aPedido[i,3])),oFont9,100) //"C.CUSTO: "###"  QTD CAIXA: "
					oprn:say(_linGrid+50,2000, STR0015+Dtoc(aPedido[i,14]),oFont9,100) //"DATA: "
					
					oprn:say(_linGrid+120,050,aPedido[i,5],oFont9,100)
					oprn:say(_linGrid+140,2000,STR0016+Alltrim(Str(aPedido[i,16])),oFont9,100) //"TOTAL: "
					oprn:say(_linGrid+160,050,aPedido[i,4],oFont9,100)
					
					oprn:say(_linGrid+250,050,STR0033,oFont9b,100) //"EXTERNO PARA BANCA RECEBER"
					
					_Impres++
					_Ordem++
					_Contli       :=0
					_nImp        :=1
					
					
					If _Impres>6
						oprn:endpage()
						oprn:StartPage()
						_LinGrid  :=100
						cabeped()
						_Impres:=1
					Else
						Do Case
							Case _Impres==2
								_LinGrid :=600
								
							Case _Impres==3
								_LinGrid :=1100
								
							Case _Impres==4
								_LinGrid :=1600
								
							Case _Impres==5
								_LinGrid :=2100
								
							Case _Impres==6
								_LinGrid :=2600
								
						EndCase
					Endif
				Else
					_Ordem++
				Endif
			Next
			IncRegua(I)
		Next
		
		oprn:PREVIEW()
		oprn:end()
		Ms_Flush()
	Endif
Endif


If Mv_Par14==1           //  Impressao  Ordem Fabricacao
	If MsgYesNo(OemtoAnsi(STR0034)) //"Confirma impressao da Ordem de Fabricacao"
		CbTxt     :=""
		CbCont    :=0
		nOrdem    :=0
		Alfa      :=0
		Z         :=0
		M         :=0
		tamanho   :="P"
		limite    :=220
		titulo    :=STR0035 //"ORDENS DE FABRICACAO"
		cDesc1    :=PADC("",74)
		cDesc2    :=""
		cDesc3    :=PADC(" ",74)
		cCabec    :=PADC(STR0036,27) //"Rel. Ordens de Fabricacao"
		cCabPro   :=""
		cNatureza :=""
		aReturn   := { STR0037, 1,STR0038, 1, 2, 1,"",1 } //"Especial"###"Administracao"
		nomeprog  :="CALR45"
		cPerg     :=""
		nLastKey  := 0
		lContinua :=.T.
		_nLin     := 90
		nCol      := 60
		wnrel     := "CALR45"
		nTipo     := 18
		m_pag     := 01
		cCabec1   :=""
		cCabec2   :=""
		vCol	  := {}
		NumPage   := 1
		ValGrad	  := 1
		_DescObs  :=" "
		_cTab     :=GetMv("MV_TABCOR")
		NumPage	  := 1
		ValGrad	  := 1
		_DescObs  :=" "
		nTamNf	  :=83
		cString	  :="SC2"
		
		
		Pergunte(cPerg,.F.)
		
		wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.T.)
		
		If nLastKey == 27
			Return
		Endif
		
		SetDefault(aReturn,cString)
		
		If nLastKey == 27
			Return
		Endif
		
		
		RptStatus({|| RptDetail()})
	Endif
Endif


If Mv_Par13==1      //  Gera Codigo de barra
	If MsgYesNo(OemtoAnsi(STR0039)) //"Confirma geracao do cod. barras"
		Processa({|| RptCodBarra()})
	Endif
Endif

RETURN


Static Function RptDetail()
Local J, I
_ProdPAI:=""
If  Len(aPedido)>0
	dbSelectArea("SG2")
	dbSetorder(1)
	dbSeek(xFilial("SG2"),.T.)
	If ! Eof()
		_ProdPAI := SG2->G2_Produto
	Endif
Endif

dbSelectArea("SG2")
dbSetorder(1)
dbSeek(xFilial("SG2")+_ProdPai,.F.)
While ! Eof() .And. SG2->G2_Filial ==xFilial("SG2") .And.;
	SG2->G2_Produto==_ProdPAI
	
	If ! Empty(Mv_Par15)
		If Alltrim(Upper(SG2->G2_Descri))<>Alltrim(Upper(Mv_Par15))
			dbSkip()
			Loop
		Endif
	Endif
	
	_Impres  :=1
	_Ordem   :=1
	_TotQtde :=0
	_nLin    :=90
	
	For I:= 1 to Len(aPedido)
		For J:=1 to aPedido[i,3]
			If  StrZero(_Ordem,3) >= StrZero(Val(Mv_Par03),3) .And.;
				StrZero(_Ordem,3) <= StrZero(Val(Mv_Par04),3)
				
				If _nLin >= 65
					cCabec1  :=STR0020+Alltrim(aPedido[i,6])+STR0040+Alltrim(SubStr(SG2->G2_Descri,1,15))+STR0041+Dtoc(aPedido[i,14])+STR0042+Alltrim(aPedido[i,13])+STR0043+aPedido[i,12] //"PLANO:"###"          SETOR:"###"  DT ENTRA:"###" C.C:"###" FAB:"
					_nLin:=Cabec(titulo,cCabec1,cCabec2,nomeprog,tamanho,nTipo)
					_nLin:= 8
					@ _nLin,001 PSAY STR0044 //"OP   PEDIDO PRODUTO COR                 DESCRICAO         NUMERACAO  QTDE DATA"
					_nLin++
				Endif
				
				@ _nLin,001 PSAY  StrZero(_Ordem,3)
				@ _nLin,006 PSAY  SubStr(aPedido[i,1],1,6)
				@ _nLin,013 PSAY  SubStr(aPedido[i,7],1,Tamp)+"-"+SubStr(aPedido[i,15],1,3)+"-"+SubStr(aPedido[i,15],7,15)+" "+SubStr(aPedido[i,11],1,15)
				@ _nLin,063 PSAY  SubStr(Alltrim(aPedido[i,5]),1,2)+"/"+Right(Alltrim(aPedido[i,5]),2)
				@ _nLin,068 PSAY   aPedido[i,16] Picture "999999"
				@ _nLin,075 PSAY   "_____"
				_nLin     := _nLin+1
				_Ordem++
				_TotQtde := _TotQtde+aPedido[i,16]
			Else
				_Ordem++
			Endif
		Next
	Next
	
	If _Ordem >1
		_nLin     := _nLin+1
		If _nLin >= 65
			cCabec1  :=STR0020+Alltrim(aPedido[i-1,6])+STR0040+Alltrim(SubStr(SG2->G2_Descri,1,15))+STR0041+Dtoc(aPedido[i-1,14])+STR0042+Alltrim(aPedido[i-1,13])+STR0043+aPedido[i-1,12] //"PLANO:"###"          SETOR:"###"  DT ENTRA:"###" C.C:"###" FAB:"
			_nLin:=Cabec(titulo,cCabec1,cCabec2,nomeprog,tamanho,nTipo)
			_nLin:= 8
			@ _nLin,001 PSAY STR0044 //"OP   PEDIDO PRODUTO COR                 DESCRICAO         NUMERACAO  QTDE DATA"
			_nLin++
		Endif
		@ _nLin,001 PSAY  STR0045+StrZero(_Ordem-1,6) //"TOTAL DE OP: "
		@ _nLin,045 PSAY  STR0046 //"TOTAL QTDE: "
		@ _nLin,068 PSAY  _TotQtde  Picture "999999"
		_nLin     := _nLin+1
	Endif
	
	dbSelectArea("SG2")
	dbskip()
Enddo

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



Static Function RptCodBarra()
Local _W, J, I
cExp     := Alltrim(Upper(Mv_Par16))+"CdBar"+Right(Mv_Par01,6)+".TXT"
nHandle := fCreate(cExp,0)
_Ordem   :=1
_CodBar:=U_GeraBar2()

ProcRegua(Len(aPedido))
For I:= 1 to Len(aPedido)
	For J:=1 to aPedido[i,3]
		If  StrZero(_Ordem,3) >= StrZero(Val(Mv_Par03),3) .And.;
			StrZero(_Ordem,3) <= StrZero(Val(Mv_Par04),3)
			
			aEti  :=aClone(aPedido[I,19])
			For _W := 1 To Len(aEti)
				If aEti[_W,2] > 0
					dbSelectArea("SB1")
					dbSetorder(1)
					dbSeek(xFilial("SB1")+SubStr(aPedido[i,7],1,10)+aEti[_W,1],.F.)
					If Found()
						_DescLin :=Space(01)
						If Empty(SB1->B1_CodBar)
							Reclock("SB1",.F.)
							SB1->B1_CodBar :=StrZero(_CodBar,12)
							MsUnlock()
							_CodBar:=_CodBar+1
						Endif
						
						dbSelectArea("SX5")
						dbSetorder(1)
						dbSeek(xFilial("SX5")+"IR"+SubStr(SB1->B1_LinRef+Space(06),1,6),.F.)
						If Found()
							_DescLin :=Alltrim(X5_Chave)+" - "+Alltrim(SX5->X5_Descri)
						Endif
						
						_cLinha := ""
						_cLinha := _cLinha +'"'+SubStr(Alltrim(SB1->B1_CodBar)+Space(12),1,12)+'",'   // cod. barra
						_cLinha := _cLinha +'"'+aPedido[i,6]+'",'                                                             // nro plano
						_cLinha := _cLinha +'"'+StrZero(_Ordem,11)+'",'                                                // op
						_cLinha := _cLinha +'"'+SubStr(aPedido[i,7],1,Tamp)+" -"+SubStr(aPedido[i,15],1,3)+'",'             //  produto
						_cLinha := _cLinha +'"'+SubStr(aPedido[i,15],7,20)+' ",'                                      //  desc cor
						_cLinha := _cLinha +'"'+aEti[_W,1] +'",'                                                             // tamanho
						_cLinha := _cLinha +'"'+_DescLin+'",'                                                                  // linha
						_cLinha := _cLinha +'"'+StrZero(aEti[_W,2],5)+'",'                                             // qtd
						_cLinha := _cLinha +'"'+Space(10)+'",'                                                            // nulo
						_cLinha := _cLinha +'"'+ Str(Val(aEti[_W,1])+2,2)+'",'                                        // nro europeu
						_cLinha :=  _cLinha +'"0000",'                                                                        // nro USA
						_cLinha :=  _cLinha +'"00",'                                                                            // nro nulo
						_cLinha :=  _cLinha +'"000",'                                                                           // nro nulo
						_cLinha :=  _cLinha +'"000",'                                                                           // nro nulo
						_cLinha :=  _cLinha +'"00000",'                                                                        // nro nulo
						_cLinha :=  _cLinha +'" ",'                                                                               // nro nulo
						_cLinha :=  _cLinha +'"00000"'                                                                        // nro nulo
						_cLinha := _cLinha +CHR(13) + CHR(10)
						fWrite(nHandle,_cLinha,Len(_cLinha))
					Endif
				Endif
			Next
			_Ordem++
		Else
			_Ordem++
		Endif
	Next
	
	IncProc(I)
Next
fclose(nHandle)
Return


USER Function GeraBar2()
dbSelectArea("SB1")
_OrdSB1 :=IndexOrd()
_PosSB1 :=Recno()

dbSelectArea("SB1")
dbSetorder(5)
dbSeek(xFilial("SB1")+"999999999999999999",.T.)

dbSkip(-1)
If ! Bof()
	_CodBr:= Val(SB1->B1_CodBar)+1
Else
	_CodBr:= 1
Endif

dbSetorder(_OrdSB1)
dbgoto(_PosSB1)

Return(_CodBr)


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ ValidPerg   ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Verifica as perguntas inclu°ndo-as caso nÑo existam        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Uso Generico.                                              ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function ValidPerg()
Local j, I
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

AADD(aRegs,{cPerg,"01",STR0047,STR0047,STR0047,"mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Plano De        ?"
AADD(aRegs,{cPerg,"02",STR0048,STR0048,STR0048,"mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Plano Ate       ?"
AADD(aRegs,{cPerg,"03",STR0049,STR0049,STR0049,"mv_ch3","C",03,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Ordem De        ?"
AADD(aRegs,{cPerg,"04",STR0050,STR0050,STR0050,"mv_ch4","C",03,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Ordem Ate       ?"
AADD(aRegs,{cPerg,"05",STR0051,STR0051,STR0051,"mv_ch5","N",1,0,0,"C","","mv_par05",STR0052,STR0052,STR0052,"","",STR0053,STR0053,STR0053,"","","","","","","","","","","","","","","","","",""}) //"Obs (S/N)       ?"###"Sim"###"Nao"
AADD(aRegs,{cPerg,"06",STR0054,STR0054,STR0054,"mv_ch6","N",1,0,0,"C","","mv_par06",STR0052,STR0052,STR0052,"","",STR0053,STR0053,STR0053,"","","","","","","","","","","","","","","","","",""}) //"Canhoto (S/N)   ?"###"Sim"###"Nao"
AADD(aRegs,{cPerg,"07",STR0055,STR0055,STR0055,"mv_ch7","C",40,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Observacao      ?"
AADD(aRegs,{cPerg,"08",STR0056,STR0056,STR0056,"mv_ch8","N",1,0,0,"C","","mv_par08",STR0052,STR0052,STR0052,"","",STR0053,STR0053,STR0053,"","","","","","","","","","","","","","","","","",""}) //"Imprime OP      ?"###"Sim"###"Nao"
AADD(aRegs,{cPerg,"09",STR0057,STR0057,STR0057,"mv_ch9","N",1,0,0,"C","","mv_par09",STR0052,STR0052,STR0052,"","",STR0053,STR0053,STR0053,"","","","","","","","","","","","","","","","","",""}) //"Via Expedicao  ?"###"Sim"###"Nao"
AADD(aRegs,{cPerg,"10",STR0058,STR0058,STR0058,"mv_cha","N",1,0,0,"C","","mv_par10",STR0052,STR0052,STR0052,"","",STR0053,STR0053,STR0053,"","","","","","","","","","","","","","","","","",""}) //"Imp Fch Palmilh?"###"Sim"###"Nao"
AADD(aRegs,{cPerg,"11",STR0059,STR0059,STR0059,"mv_chb","N",1,0,0,"C","","mv_par11",STR0052,STR0052,STR0052,"","",STR0053,STR0053,STR0053,"","","","","","","","","","","","","","","","","",""}) //"Imp Fch Sola    ?"###"Sim"###"Nao"
AADD(aRegs,{cPerg,"12",STR0060,STR0060,STR0060,"mv_chc","N",1,0,0,"C","","mv_par12",STR0052,STR0052,STR0052,"","",STR0053,STR0053,STR0053,"","","","","","","","","","","","","","","","","",""}) //"Imp Fch Externa?"###"Sim"###"Nao"
AADD(aRegs,{cPerg,"13",STR0061,STR0061,STR0061,"mv_chd","N",1,0,0,"C","","mv_par13",STR0052,STR0052,STR0052,"","",STR0053,STR0053,STR0053,"","","","","","","","","","","","","","","","","",""}) //"Imp Cod Barra   ?"###"Sim"###"Nao"
AADD(aRegs,{cPerg,"14",STR0062,STR0062,STR0062,"mv_che","N",1,0,0,"C","","mv_par14",STR0052,STR0052,STR0052,"","",STR0053,STR0053,STR0053,"","","","","","","","","","","","","","","","","",""}) //"Ord Fabricacao ?"###"Sim"###"Nao"
AADD(aRegs,{cPerg,"15",STR0063,STR0063,STR0063,"mv_chf","C",15,0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Operacao O.F.  ?"
AADD(aRegs,{cPerg,"16",STR0064,STR0064,STR0064,"mv_chg","C",40,0,0,"G","","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Dir Cod Barra   ?"
AADD(aRegs,{cPerg,"17",STR0065,STR0065,STR0065,"mv_chh","C",40,0,0,"G","","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Observacao Compl?"
AADD(aRegs,{cPerg,"18",STR0065,STR0065,STR0065,"mv_chi","C",40,0,0,"G","","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Observacao Compl?"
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
oprn:startpage()
Return

/*/
Funcao: Cabeped2
/*/

Static Function cabeped2()
Local _Grd, I
If _Pag > 1
	oprn:endpage()
	oprn:StartPage()
Endif

oprn:startpage()
_LinGrid   :=50
nCol       :=875
_Col       :=885
_NomeCli   :=""
_NomeVen   :=""
_CodVen    :=""
_CodTrans  :=""
_NomeTrans :=""
_NomeR     :=""
_RedesR    :=""
_Pag++

dbSelectArea("SA1")
dbSetorder(1)
dbSeek(xFilial("SA1")+aPedido[_i,9]+aPedido[_i,10],.F.)
If Found()
	_NomeCli     := SA1->A1_Nome
	_EndEntrega  := SA1->A1_End
	_MunEntrega  := SA1->A1_Mun
	_EstEntrega  := SA1->A1_Est
	_Fone        := SA1->A1_Tel
	
	If  ! Empty(SA1->A1_EndEnt)
		_EndEntrega :=SA1->A1_EndEnt
	Endif
	If  ! Empty(SA1->A1_MunE)
		_MunEntrega :=SA1->A1_MunE
	Endif
	If  ! Empty(SA1->A1_EstE)
		_EstEntrega :=SA1->A1_EstE
	Endif
Endif

dbSelectArea("SC5")
dbSetorder(1)
dbSeek(xFilial("SC5")+aPedido[_i,1],.F.)
If Found()
	_CodVen      :=SC5->C5_Vend1
	_CodTrans    :=SC5->C5_Transp
	_RedesR      :=SC5->C5_Redesp
	
	dbSelectArea("SA3")
	dbSetorder(1)
	dbSeek(xFilial("SA3")+_CodVen,.F.)
	If Found()
		_NomeVen:=SA3->A3_Nome
	Endif
	
	dbSelectArea("SA4")
	dbSetorder(1)
	dbSeek(xFilial("SA4")+_CodTrans,.F.)
	If Found()
		_NomeTrans:=SA4->A4_Nome
	Endif
	
	dbSelectArea("SA4")
	dbSetorder(1)
	dbSeek(xFilial("SA4")+_RedesR,.F.)
	If Found()
		_NomeR:=SA4->A4_Nome
	Endif
Endif

oPrn:Box(_LinGrid-10,30,_LinGrid+250,3200)
oPrn:Line(_LinGrid-10,2800,_LinGrid+250,2800)

oprn:say(_linGrid,0040,STR0066+aPedido[_i,1],oFont9b,100) //"VENDA: "
oprn:say(_linGrid,0550,STR0067+Str(Year(aPedido[_i,14]),4),oFont8,100) //"ANO: "
oprn:say(_linGrid,0850,STR0068+aPedido[_i,6],oFont9b,100) //"PLANO: "
oprn:say(_linGrid,1400,STR0013+aPedido[_i,13],oFont8,100) //"C.CUSTO: "
oprn:say(_linGrid,1900, STR0012+aPedido[_i,12],oFont8,100) //"FABRICA: "
//    _linGrid   :=_linGrid+40
_linGrid   :=_linGrid+60

oprn:say(_linGrid,040,STR0018,oFont8,100) //"CLIENTE: "
oprn:say(_linGrid,300,aPedido[_i,9]+"-"+aPedido[_i,10]+"  "+_NomeCli,oFont8,100)
oprn:say(_linGrid,1500,STR0069,oFont8,100) //"VENDEDOR: "
oprn:say(_linGrid,1900,_CodVen+"-"+_NomeVen,oFont8,100)
oprn:say(_linGrid,2900,STR0070,oFont9,100) //"VOLUMES"
//    _linGrid   :=_linGrid+40
_linGrid   :=_linGrid+35

oprn:say(_linGrid,040,STR0071,oFont8,100) //"END. ENTREGA: "
oprn:say(_linGrid,300,_EndEntrega,oFont8,100)
oprn:say(_linGrid,1500,STR0072,oFont8,100) //"TRANSPORTADORA: "
oprn:say(_linGrid,1900,_CodTrans+"-"+SubStr(_NomeTrans,1,35),oFont8,100)
//    _linGrid   :=_linGrid+40
_linGrid   :=_linGrid+35

oprn:say(_linGrid,040,STR0073,oFont8,100) //"CIDADE: "
oprn:say(_linGrid,300,_MunEntrega,oFont8,100)
oprn:say(_linGrid,1000,STR0074+_EstEntrega,oFont8,100) //"UF: "
oprn:say(_linGrid,1500,STR0075,oFont8,100) //"REDESPACHO: "
oprn:say(_linGrid,1900,_RedesR+"-"+_NomeR,oFont8,100)
_linGrid   :=_linGrid+40

oprn:say(_linGrid,040,STR0076,oFont8,100) //"TELEFONE: "
oprn:say(_linGrid,300,_Fone,oFont8,100)
oprn:say(_linGrid,1500, STR0077,oFont8,100) //"DT. ENTR.PRODUCAO: "
oprn:say(_linGrid,1900,Dtoc(aPedido[_i,14]),oFont8,100)
_linGrid   :=_linGrid+40

oprn:say(_linGrid,040,STR0078,oFont8,100) //"PED. CLIENTE: "
oprn:say(_linGrid,300,aPedido[_i,17],oFont8,100)
oprn:say(_linGrid,1500, STR0079,oFont8,100) //"DT. PREV. FATURA: "
oprn:say(_linGrid,1900,Dtoc(aPedido[_i,18]),oFont8,100)
_linGrid   :=_linGrid+80

oPrn:Box(_LinGrid-10,30,_LinGrid+60,3200)

For _Grd:= 1 to 28
	oprn:Line(_linGrid-10,nCol,_linGrid+60,nCol)
	nCol :=nCol+75
Next

//  oprn:say(_lin,nCol-60,"TOTAL",oFont8,100)
oprn:say(_linGrid,040,STR0080,oFont8,100) //"BX"
oprn:say(_linGrid,090,STR0081,oFont8,100) //"OP"
oprn:say(_linGrid,210,STR0082,oFont8,100) //"MODELO"
oprn:say(_linGrid,440,STR0083,oFont8,100) //"COR"
oprn:say(_linGrid,3000,STR0084,oFont8,100) //"TOTAL"

For I:=1 to  Len(aTamPad)
	oprn:say(_linGrid,_Col,aTamPad[I,1],oFont8,100)
	_Col := _Col+75
Next
_linGrid   :=_linGrid+90
Return


Static Function Cabped3(nI,nK)
_Imp++

oprn:say(_linGrid,0050,STR0020+aImpres[ni,14],oFont9b,100) //"PLANO:"
If nK==1
	oprn:say(_linGrid,0650, STR0085,oFont9b,100) //"FICHA  ACOMPANHAMENTO   P A L M I L H A"
Else
	oprn:say(_linGrid,0650, STR0086,oFont9b,100) //"FICHA  ACOMPANHAMENTO   S O L A "
Endif


//    oprn:say(_linGrid,0550, aImpres[i,10],oFont9,100)

_linGrid:=_linGrid+100
oprn:say(_linGrid,0550, STR0012+aImpres[ni,7],oFont8,100) //"FABRICA: "
oprn:say(_linGrid,1050, STR0013+aImpres[ni,5],oFont8,100) //"C.CUSTO: "
oprn:say(_linGrid,2050, STR0087+aImpres[ni,8],oFont8,100) //"OP: "

_linGrid:=_linGrid+50
oprn:say(_linGrid,0050, STR0015+aImpres[ni,6],oFont8,100) //"DATA: "

oprn:say(_linGrid,0550, STR0010+SubStr(aImpres[ni,2],1,7)+" - "+aImpres[ni,15]+" - "+Alltrim(aImpres[ni,16])+"     "+Alltrim(aImpres[ni,19]),oFont8,100) //"PRODUTO: "

_linGrid:=_linGrid+50
_linGrid:=_linGrid+40

oprn:say(_linGrid,050,aImpres[ni,10],oFont9,100)
_linGrid:=_linGrid+20
oprn:say(_linGrid,2050,STR0016+Alltrim(Str(aImpres[ni,12])),oFont9,100) //"TOTAL: "
_linGrid:=_linGrid+40
oprn:say(_linGrid,050,aImpres[ni,11],oFont9,100)
_linGrid:=_linGrid+90

oprn:say(_linGrid,040, STR0088,oFont9,100) //"MATERIAL"
oprn:say(_linGrid,280, STR0089,oFont9,100) //"DESCRICAO"
oprn:say(_linGrid,830, STR0083,oFont9,100) //"COR"
oprn:say(_linGrid,1230,STR0090,oFont9,100) //"UM"

_linGrid:=_linGrid+35
oprn:Line(_linGrid,20,_linGrid,2300)

_linGrid  := _linGrid +20

Return
