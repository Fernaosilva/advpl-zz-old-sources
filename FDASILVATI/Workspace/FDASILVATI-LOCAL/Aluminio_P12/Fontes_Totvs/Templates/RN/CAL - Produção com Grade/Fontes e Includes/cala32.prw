#INCLUDE "cala32.ch"

/*/
NOME:      FERNANDO ROQUETE
PROGRAMA:  CALA32
Data:      15.05.03
Descricao: Ajuste de empenho
/*/

Template  function CALA32()

Local I, w

CHKTEMPLATE("CAL")

Do Case
	Case PARAMIXB=="I"
		nOpcx:=6
	Case PARAMIXB=="E"
		nOpcx:=2
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aHeader                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nUsado     :=0
aHeader    :={}
Masc_Grade := GetMv("MV_MASCGRD")
n1         := AT(",",Masc_Grade)
TamP       := Val( Left(Masc_Grade,n1-1) )


dbSelectArea("Sx3")
dbSetOrder(1)
dbSeek("SD4"+"D4_COD")

AADD(aHeader,{ STR0001,"D4_COD1","@!",; //"PRODUTO"
15, 0,"ExistCpo('SB1')",;
x3_usado, "C", "SB1", Space(01) } )

AADD(aHeader,{ STR0002,"D4_DESCR1","@!",; //"DESCRICAO"
20, 0,"",;
x3_usado, "C", "SB1", Space(01) } )

AADD(aHeader,{ "QTD","D4_QUANT1","@E 99999.999999",;
13, 6,"",;
x3_usado, "N", "", Space(01) } )

AADD(aHeader,{ STR0003,"D4_COD","@!",; //"NOVO PRODUTO"
15, 0,"T_VldProd()",;
x3_usado, "C", "SD4", Space(01),"SB1"  } )

AADD(aHeader,{ "NOVA QTD","D4_QUANT2","@E 99999.999999",;
13, 6,"",;
x3_usado, "N", "", Space(01) } )

AADD(aHeader,{ STR0002,"D4_DESCR2","@!",; //"DESCRICAO"
20, 0,"",;
x3_usado, "C", "SB1", Space(01) } )

nUsado :=6


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If PARAMIXB=="I"
	aCols :=Array(1,nUsado+1)
	nUsado:=0
	For I:= 1 to Len(aHeader)
		nUsado:=nUsado+1
		Do Case
			Case aHeader[I,8] == "C"
				aCOLS[1][nUsado] := Space(aHeader[I,4])
			Case aHeader[I,8] == "N"
				aCOLS[1][nUsado] := 0
			Case aHeader[I,8] == "D"
				aCOLS[1][nUsado] := Ctod("  /  /  ")
			Case aHeader[I,8] == "M"
				aCOLS[1][nUsado] := ""
			Otherwise
				aCOLS[1][nUsado] := .F.
		Endcase
	Next
	aCOLS[1][nUsado+1] := .F.
Else
	_Plano :=SC2->C2_Plano
	aCols   :=Array(1,nUsado+1)
	aCOLS[1][nUsado+1] := .F.
	ExecTemplate('CALA33',.F.,.F.,'ALT')
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do Cabecalho do Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If PARAMIXB=="I"
	_Plano   :=Space(06)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do Rodape do Modelo 2                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLinGetD:=0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Titulo da Janela                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo:=STR0004 //"AJUSTE DE EMPENHO"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com descricao dos campos do Cabecalho do Modelo 2      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aC       := {}

// aC[n,1] = Nome da Variavel Ex.:"cCliente"
// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aC[n,3] = Titulo do Campo
// aC[n,4] = Picture
// aC[n,5] = Validacao
// aC[n,6] = F3
// aC[n,7] = Se campo e' editavel .t. se nao .f.
#IFDEF WINDOWS
	If (PARAMIXB=="I" .Or. PARAMIXB=="E")
		AADD(aC,{"_Plano"   ,{15,010},STR0005     ,"!!!!!!"           ,"EXECTEMPLATE('CALA33',.F.,.F.,'INC')","",.t.}) //"No. Plano"
	Endif
#ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com descricao dos campos do Rodape do Modelo 2         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aR:={}
// aR[n,1] = Nome da Variavel Ex.:"cCliente"
// aR[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aR[n,3] = Titulo do Campo
// aR[n,4] = Picture
// aR[n,5] = Validacao
// aR[n,6] = F3
// aR[n,7] = Se campo e' editavel .t. se nao .f.
#IFDEF WINDOWS
	//      AADD(aR,{"nLinGetD"     ,{125,10},"Linha na GetDados"   ,"@E 999",,,.F.})
#ELSE
	AADD(aR,{"nLinGetD"     ,{19,05},STR0006    ,"@E 999",,,.F.}) //"Linha na GetDados"
#ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com coordenadas da GetDados no modelo2                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF WINDOWS
	//    aCGD:={80,1,148,319}
	aCGD:={30,1,148,319}
#ELSE
	//         aCGD:={10,04,15,73}
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Modelo2                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// lRetMod2 = .t. se confirmou
// lRetMod2 = .f. se cancelou


aGetsGD := {"D4_COD","D4_QUANT2"}
ctudook:=.t.

lRetMod2:=Modelo2(cTitulo,aC,aR,aCGD,nOpcx,,,aGetsGD,,,,,.T.)

// No Windows existe a funcao de apoio CallMOd2Obj() que retorna o
// objeto Getdados Corrente

If lRetMod2
	If PARAMIXB=="I"
		For w:=1 to Len(aCols)
			_LocPad:=""
			dbSelectArea("SB1")
			dbSetorder(1)
			dbSeek(xFilial("SB1")+acols[w,1],.F.)
			If Found()
				If SB1->B1_Apropri=="I"
					_LocPad:="99"
				Else
					_LocPad:=SB1->B1_LocPad
				Endif
			Endif
			
			If aCols[w][nUsado+1]#.T.
				// Ajuste do empenho
				If ! Empty(acols[w,4]) .Or. (acols[w,5]>0)
					dbSelectArea("SB2")
					dbSetorder(1)
					dbSeek(xFilial("SB2")+acols[w,1]+_LocPad,.F.)
					If Found()
						Reclock("SB2",.F.)
						SB2->B2_Qemp := (SB2->B2_Qemp-acols[w,3])
						MsUnlock()
					Endif
					
					_NewProd:=acols[w,1]
					_NewQtd :=acols[w,3]
					If  ! Empty(acols[w,4])
						_NewProd:=acols[w,4]
					Endif
					If  acols[w,5]>0
						_NewQtd:=acols[w,5]
					Endif
					
					_NewPerc :=((_NewQtd/acols[w,3])*100)
					
					dbSelectArea("SB2")
					dbSetorder(1)
					dbSeek(xFilial("SB2")+_NewProd+_LocPad,.F.)
					If Found()
						Reclock("SB2",.F.)
						SB2->B2_Qemp := SB2->B2_Qemp+_NewQtd
						MsUnlock()
					Endif
					
					_TotQtd := 0.00
					
					dbSelectArea("SD4")
					dbOrderNickname("SD4_PLANO")
					dbSeek(xFilial("SD4")+_Plano+acols[w,1],.F.)
					While ! Eof() .And. SD4->D4_Filial==xFilial("SD4") .And.;
						SD4->D4_Plano ==_Plano         .And.;
						SD4->D4_Cod   == acols[w,1]
						dbSkip()
						_Posrec :=Recno()
						dbSkip(-1)
						
						Reclock("SD4",.F.)
						SD4->D4_CodOri  :=SD4->D4_Cod
						SD4->D4_QtdOri  :=SD4->D4_Quant
						SD4->D4_Quant   :=SD4->D4_Quant*(_NewPerc/100)
						SD4->D4_Cod     :=_NewProd
						MsUnlock()
						_TotQtd :=_TotQtd+SD4->D4_Quant
						
						dbgoto(_PosRec)
					End
					
					If _TotQtd <> acols[w,5]
						If _TotQtd > acols[w,5]
							_Dif :=  _TotQtd - acols[w,5]
							dbSelectArea("SD4")
							dbOrderNickname("SD4_PLANO")
							dbSeek(xFilial("SD4")+_Plano+acols[w,1],.F.)
							If Found()
								Reclock("SD4",.F.)
								SD4->D4_Quant   :=SD4->D4_Quant-_Dif
								MsUnlock()
							Endif
						Else
							_Dif := acols[w,5]- _TotQtd
							dbSelectArea("SD4")
							dbOrderNickname("SD4_PLANO")
							dbSeek(xFilial("SD4")+_Plano+acols[w,1],.F.)
							If Found()
								Reclock("SD4",.F.)
								SD4->D4_Quant   :=SD4->D4_Quant+_Dif
								MsUnlock()
							Endif
						Endif
					Endif
				Endif
			Else
				// Exclusao
				dbSelectArea("SB2")
				dbSetorder(1)
				dbSeek(xFilial("SB2")+acols[w,1]+_LocPad,.F.)
				If Found()
					Reclock("SB2",.F.)
					SB2->B2_Qemp := (SB2->B2_Qemp-acols[w,3])
					MsUnlock()
				Endif
				
				dbSelectArea("SD4")
				dbOrderNickname("SD4_PLANO")
				dbSeek(xFilial("SD4")+_Plano+acols[w,1],.F.)
				While ! Eof() .And. SD4->D4_Filial==xFilial("SD4") .And.;
					SD4->D4_Plano ==_Plano         .And.;
					SD4->D4_Cod   == acols[w,1]
					Reclock("SD4",.F.)
					dbdelete()
					Msunlock()
					dbSkip()
				End
			Endif
		Next
	Endif
	
	If PARAMIXB=="E"
		For w:=1 to Len(aCols)
			_LocPad:=""
			dbSelectArea("SB1")
			dbSetorder(1)
			dbSeek(xFilial("SB1")+acols[w,1],.F.)
			If Found()
				If SB1->B1_Apropri=="I"
					_LocPad:="99"
				Else
					_LocPad:=SB1->B1_LocPad
				Endif
			Endif
			
			dbSelectArea("SB2")
			dbSetorder(1)
			dbSeek(xFilial("SB2")+acols[w,1]+_LocPad,.F.)
			If Found()
				Reclock("SB2",.F.)
				SB2->B2_Qemp := (SB2->B2_Qemp-acols[w,3])
				MsUnlock()
			Endif
			
			dbSelectArea("SB2")
			dbSetorder(1)
			dbSeek(xFilial("SB2")+acols[w,4]+_LocPad,.F.)
			If Found()
				Reclock("SB2",.F.)
				SB2->B2_Qemp := (SB2->B2_Qemp+acols[w,5])
				MsUnlock()
			Endif
			
			_TotQtd := 0.00
			
			dbSelectArea("SD4")
			dbOrderNickname("SD4_PLANO")
			dbSeek(xFilial("SD4")+_Plano+acols[w,1],.F.)
			While ! Eof() .And. SD4->D4_Filial ==xFilial("SD4") .And.;
				SD4->D4_Plano==_Plano         .And.;
				SD4->D4_Cod  == acols[w,1]
				dbSkip()
				_Posrec :=Recno()
				dbSkip(-1)
				
				_QtdOri :=SD4->D4_QtdOri
				_CodOri:=SD4->D4_CodOri
				
				Reclock("SD4",.F.)
				SD4->D4_CodOri  :=SD4->D4_Cod
				SD4->D4_QtdOri  :=SD4->D4_Quant
				SD4->D4_Quant   :=_QtdOri
				SD4->D4_Cod     :=_CodOri
				MsUnlock()
				_TotQtd :=_TotQtd+SD4->D4_Quant
				
				dbgoto(_PosRec)
			End
			
			If _TotQtd <> acols[w,5]
				If _TotQtd > acols[w,5]
					_Dif :=  _TotQtd - acols[w,5]
					dbSelectArea("SD4")
					dbOrderNickname("SD4_PLANO")
					dbSeek(xFilial("SD4")+_Plano+acols[w,1],.F.)
					If Found()
						Reclock("SD4",.F.)
						SD4->D4_Quant   :=SD4->D4_Quant-_Dif
						MsUnlock()
					Endif
				Else
					_Dif := acols[w,5]- _TotQtd
					dbSelectArea("SD4")
					dbOrderNickname("SD4_PLANO")
					dbSeek(xFilial("SD4")+_Plano+acols[w,1],.F.)
					If Found()
						Reclock("SD4",.F.)
						SD4->D4_Quant   :=SD4->D4_Quant+_Dif
						MsUnlock()
					Endif
				Endif
			Endif
		Next
	Endif
Endif

RETURN


Template Function VldProd()
lRet      :=.F.
_Prod   := &(READVAR())

dbSelectArea("SB1")
dbSetorder(1)
dbSeek(xFilial("SB1")+_Prod,.F.)
If  Found()
	dbSelectArea("SB4")
	dbSetorder(1)
	dbSeek(xFilial("SB4")+SubStr(SubStr(_Prod,1,Tamp)+Space(10),1,10),.F.)
	If Found()
		aCols[n,6] :=  SubStr(SB4->B4_Desc,1,20)
	Endif
	lRet  :=.T.
Else
	MsgStop(STR0007) //"Produto nao cadastrado."
Endif
_oGetDados := CallMod2Obj()
ObjectMethod(_oGetDados:oBrowse,"Refresh()")

Return(lRet)
