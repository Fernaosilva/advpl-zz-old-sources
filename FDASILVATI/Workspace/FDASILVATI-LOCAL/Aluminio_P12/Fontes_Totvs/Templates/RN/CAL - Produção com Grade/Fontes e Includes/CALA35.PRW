#INCLUDE "CALA35.ch"
#include "rwmake.ch"

/*/
Funcao:   CALA35
Autor:    Fernando Roquete
Data:     12.06.03
Descricao:Cadastro Ficha Auxiliar
/*/

Template Function CALA35()
Local w


CHKTEMPLATE("CAL")

Do Case
	Case PARAMIXB=="I"
		nOpcx:=3
	Case PARAMIXB=="E"
		nOpcx:=5
	Case PARAMIXB=="V"
		nOpcx:=2
	Case PARAMIXB=="A"
		nOpcx:=4
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aHeader                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("Sx3")
dbSetOrder(1)
dbSeek("LAN")
nUsado :=0
aHeader:={}
While !Eof() .And. (x3_arquivo == "LAN")
	If X3USO(x3_usado) .And. Alltrim(x3_campo)#"LAN_FILIAL"  .And.;
		Alltrim(x3_campo)#"LAN_LINHA" .And. Alltrim(x3_campo)#"LAN_PAI"   .And.;
		Alltrim(x3_campo)#"LAN_CODOP" .And. Alltrim(x3_campo)#"LAN_DOCTO" .And.;
		Alltrim(x3_campo)#"LAN_ATIVO"
		nUsado:=nUsado+1
		AADD(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal,x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context } )
	Endif
	dbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If PARAMIXB=="I"
	aCols:=Array(1,nUsado+1)
	dbSelectArea("Sx3")
	dbSeek("LAN")
	nUsado:=0
	While !Eof() .And. (x3_arquivo == "LAN")
		If X3USO(x3_usado) .And. Alltrim(x3_campo)#"LAN_FILIAL" .And.;
			Alltrim(x3_campo)#"LAN_LINHA"  .And.  Alltrim(x3_campo)#"LAN_PAI"    .And.;
			Alltrim(x3_campo)#"LAN_CODOP"  .And.  Alltrim(x3_campo)#"LAN_DOCTO"  .And.;
			Alltrim(x3_campo)#"LAN_ATIVO"
			nUsado:=nUsado+1
			IF x3_tipo == "C"
				aCOLS[1][nUsado] := SPACE(x3_tamanho)
			Elseif x3_tipo == "N"
				aCOLS[1][nUsado] := 0
			Elseif x3_tipo == "D"
				aCOLS[1][nUsado] := dDataBase
			Elseif x3_tipo == "M"
				aCOLS[1][nUsado] := ""
			Else
				aCOLS[1][nUsado] := .F.
			Endif
		Endif
		dbSkip()
	End
	aCOLS[1][nUsado+1] := .F.
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do Cabecalho do Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If PARAMIXB=="I"
	_Linha   :=Space(02)
	_DescPI	 :=Space(30)
	_PAI     :=Space(15)
	_CodOP	 :=Space(06)
	_Similar :=Space(10)
	_Docto   :=GetSx8Num("LAN","LAN_DOCTO")
	_Ativo	 :=Space(01)
Else
	aCols    :={}
	_Linha   :=LAN->LAN_Linha
	_DescPI	 :=""
	_Pai     :=LAN->LAN_Pai
	_CodOP	 :=LAN->LAN_CodOP
	_Docto   :=LAN->LAN_Docto
	_Ativo	 :=LAN->LAN_Ativo
	
	dbSelectArea("SX5")
	dbSeek(xFilial("SX5")+"IQ"+_CodOP,.F.)
	If Found()
		_DescPI  :=Alltrim(SX5->X5_Descri)
	Endif
	
	
	dbSelectArea("LAN")
	dbSetorder(2)
	dbSeek(xFilial("LAN")+_Docto,.F.)
	While ! EoF() .And. LAN->LAN_Filial ==xFilial("LAN")  .And.;
		LAN->LAN_Docto  ==_Docto
		
		AADD(aCols,{LAN->LAN_PI,LAN->LAN_MP,LAN->LAN_COR,LAN->LAN_UM,LAN->LAN_DESCR,.F.})
		dbSkip()
	End
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do Rodape do Modelo 2                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLinGetD:=0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Titulo da Janela                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo:=STR0001 //"FICHA AUXILIAR"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com descricao dos campos do Cabecalho do Modelo 2      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aC:={}
If PARAMIXB=="I"
	AADD(aC,{"_Docto"     ,{15,010} ,"Docto"                ,"@!"    ,,,.f.})
	AADD(aC,{"_Similar"   ,{15,090} ,"Similar"               ,"@!"      ,"ExecTemplate('CALA35h',.f.,.f.)",,.t.})
	AADD(aC,{"_Ativo"     ,{15,220} ,STR0006		         ,"@!"      ,"Pertence('SN')" ,"",})
	AADD(aC,{"_Linha"     ,{30,010} ,STR0003			,"@!"     ,"ExecTemplate('CALA35B',.f.,.f.)" ,"IR",})
	AADD(aC,{"_PAI"       ,{30,090} ,STR0004				 ,"@!"      ,"ExecTemplate('CALA35f',.f.,.f.)" ,"SB1",})
	AADD(aC,{"_CodOp"     ,{45,010} ,STR0002          ,"@!"       ,"ExecTemplate('CALA35g',.f.,.f.)" ,"IQ",}) //"Operacao"
	AADD(aC,{"_DescPI"    ,{45,090} ,STR0005		  ,"@!",,,.f.})
Else
	AADD(aC,{"_Docto"    ,{15,010} ,"Docto"                ,"@!"    ,,,.f.})
	AADD(aC,{"_Linha"    ,{15,090} ,STR0003           ,"@!"     ,"ExecTemplate('CALA35B',.f.,.f.)" ,"IR",.f.}) //"Linha Ref"
	AADD(aC,{"_PAI"      ,{15,140} ,STR0004            ,"@!"      ,"ExecTemplate('CALA35f',.f.,.f.)" ,"L42",.f.}) //"Cod. PAI"
	AADD(aC,{"_CodOp"    ,{30,010} ,STR0002          ,"@!"       ,"ExecTemplate('CALA35g',.f.,.f.)" ,"IQ",.f.}) //"Operacao"
	AADD(aC,{"_DescPI"   ,{30,090} ,STR0005 ,"@!",,,.f.}) //"Descr Operacao"
	AADD(aC,{"_Ativo"    ,{45,010} ,STR0006         ,"@!"      ,"Pertence('SN')" ,"",.t.}) //"Ativo (S/N)"
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com descricao dos campos do Rodape do Modelo 2         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aR:={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com coordenadas da GetDados no modelo2                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF WINDOWS
	aCGD:={65,1,148,300}
#ELSE
	aCGD:={10,04,15,73}
#ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes na GetDados da Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTudoOk:="ExecTemplate('CALA35A',.f.,.f.)"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Modelo2                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// lRetMod2 = .t. se confirmou
// lRetMod2 = .f. se cancelou

aGetsGD := {"LAN_PI","LAN_MP","LAN_COR"}
lRetMod2:=Modelo2(cTitulo,aC,aR,aCGD,nOpcx,,cTudoOk,aGetsGD,,,,,.T.)


// No Windows existe a funcao de apoio CallMOd2Obj() que retorna o
// objeto Getdados Corrente
If lRetMod2
	IF PARAMIXB=="I"
		ConfirmSX8()
		For w:=1 to Len(aCols)
			If aCols[w][nUsado+1]#.T.
				dbSelectArea("LAN")
				Reclock("LAN",.T.)
				LAN->LAN_Filial    := xFilial("LAN")
				LAN->LAN_Linha    	:= _Linha
				LAN->LAN_Pai     	:= _Pai
				LAN->LAN_CodOp 	:= _CodOp
				LAN->LAN_Docto   	:=_Docto
				LAN->LAN_Ativo   	:=_Ativo
				LAN->LAN_PI       	:= acols[w,1]
				LAN->LAN_Mp      	:= acols[w,2]
				LAN->LAN_Cor      	:= acols[w,3]
				LAN->LAN_Um      	:= acols[w,4]
				LAN->LAN_Descr   	:= acols[w,5]
				MsUnlock()
			Endif
		Next
	ENDIF
	
	IF PARAMIXB=="E"
		dbSelectArea("LAN")
		dbSetorder(2)
		dbSeek(xFilial("LAN")+_Docto,.F.)
		While ! EoF() .And. LAN->LAN_Filial ==xFilial("LAN")  .And.;
			LAN->LAN_Docto  ==_Docto
			Reclock("LAN",.F.)
			dbDelete()
			MsUnlock()
			dbSkip()
		End
	ENDIF
	
	IF PARAMIXB=="A"
		dbSelectArea("LAN")
		dbSetorder(2)
		dbSeek(xFilial("LAN")+_Docto,.F.)
		While ! EoF() .And. LAN->LAN_Filial==xFilial("LAN")  .And.;
			LAN->LAN_Docto  ==_Docto
			
			Reclock("LAN",.F.)
			dbDelete()
			MsUnlock()
			dbSkip()
		End
		
		For w:=1 to Len(aCols)
			If aCols[w][nUsado+1]#.T.
				dbSelectArea("LAN")
				Reclock("LAN",.T.)
				LAN->LAN_Filial  := xFilial("LAN")
				LAN->LAN_Linha   := _Linha
				LAN->LAN_Pai     := _Pai
				LAN->LAN_CodOp 	:= _CodOp
				LAN->LAN_Docto  	:= _Docto
				LAN->LAN_Ativo   := _Ativo
				LAN->LAN_PI      := acols[w,1]
				LAN->LAN_Mp      := acols[w,2]
				LAN->LAN_Cor     := acols[w,3]
				LAN->LAN_Um      := acols[w,4]
				LAN->LAN_Descr   := acols[w,5]
				MsUnlock()
			Endif
		Next
	ENDIF
Else
	IF PARAMIXB=="I"
		RollBackSX8()
	Endif
Endif

Return

Template Function CALA35a()
Local i, w
lRet:= .T.
If nOpcx==3  .Or.  nOpcx==4
	For w:=1 to Len(aCols)
		If aCols[w][nUsado+1]#.T.
			For i:=1 to nUsado
				If Empty(acols[w,i])
					lRet:=.F.
				Endif
			Next
		Endif
	Next
	If Empty(_Linha) .Or. Empty(_DescPI) .Or. Empty(_CodOp)
		lRet:=.F.
	Endif
	If lRet==.F.
		MsgStop(STR0007) //"Existem Campos Nao Preenchidos."
	Endif
Endif
Return lRet

Template Function CALA35b()
lRet:=.F.
dbSelectArea("SX5")
dbSeek(xFilial("SX5")+"IR"+SubStr(_Linha+Space(06),1,6),.F.)
If Found()
	lRet :=.T.
Else
	MsgStop(STR0008) //"Linha nao cadastrada"
Endif
Return lRet

Template Function CALA35c()
lRet:=.T.
dbSelectArea("LF0") 
dbSeek(xFilial("LF0")+ M->LAN_PI,.F.)
If ! Found()
	MsgStop(STR0009) //"Estrutura PI nao cadastrado"
	lRet:=.F.
Endif
If ! Empty(_PAI)
	dbSelectArea("LAK")
	dbSetorder(1)
	dbSeek(xFilial("LAK")+SubStr(_PAI,1,7)+Space(02)+SubStr(_Pai,8,3)+Space(03)+SubStr(M->LAN_PI+Space(15),1,15),.F.)
	If Found()
		dbSelectArea("SB4")
		dbSetorder(1)
		dbSeek(xFilial("SB4")+SubStr(SubStr(LAK->LAK_Mp,1,7)+Space(15),1,15) ,.F.)
		If Found()
			aCols[n,5] :=SB4->B4_Desc
			aCols[n,4] :=SB4->B4_Um
			aCols[n,3] :=LAK->LAK_Ccoord
			aCols[n,2] :=SubStr(SubStr(LAK->LAK_Mp,1,7)+Space(15),1,15)
		Endif
	Endif
Endif
Return lRet

Template Function CALA35d()
lRet:=.F.
dbSelectArea("SB4")
dbSetorder(1)
dbSeek(xFilial("SB4")+M->LAN_Mp,.F.)
If Found()
	aCols[n,5] :=SB4->B4_Desc
	aCols[n,4] :=SB4->B4_Um
	lRet :=.T.
Else
	MsgStop(STR0010) //"Produto nao cadastrado"
Endif
Return  lRet

Template Function CALA35e()

Local cTab_Cor := GetMv("MV_TABCOR")
lRet           :=.F.

dbSelectArea("SBV") 
dbSetorder(1)
dbSeek(xFilial("SBV")+cTab_Cor+SubStr(M->LAN_Cor+Space(06),1,6),.F.)
If  Found()
	lRet :=.T.
Else
	MsgStop(STR0011) //"Cor nao cadastrada"
Endif
Return  lRet

Template Function CALA35f()
lRet :=.F.
If ! Empty(_Pai)
	_Pai:=SubStr(_Pai,1,10)
	dbSelectArea("SB1")
	dbSetorder(1)
	dbSeek(xFilial("SB1")+_Pai,.T.)
	If ! Eof() .And. SB1->B1_Filial          ==xFilial("SB1") .And.;
		SubStr(Sb1->B1_Cod,1,10)==_Pai
		lRet :=.T.
	Else
		MsgStop(STR0010) //"Produto nao cadastrado"
	Endif
Else
	lRet :=.T.
Endif
Return  lRet

Template Function CALA35g()
lRet:=.F.
dbSelectArea("SX5")
dbSeek(xFilial("SX5")+"IQ"+_CodOP,.F.)
If Found()
	_DescPI  :=Alltrim(SX5->X5_Descri)
	lRet :=.T.
Else
	MsgStop(STR0012) //"Operacao nao cadastrado"
Endif
Return  lRet


Template Function CALA35h()
Local _I
If ! Empty(_Similar)
	_Similar := StrZero(Val(_Similar),10)
	For _I:=1 to Len(aHeader)
		
		If Alltrim(AHEADER[_I][2])=="LAN_PI"
			_PI    :=_I
		Endif
		
		If Alltrim(AHEADER[_I][2])=="LAN_MP"
			_MP    :=_I
		Endif
		
		If Alltrim(AHEADER[_I][2])=="LAN_COR"
			_Cor    :=_I
		Endif
		
		If Alltrim(AHEADER[_I][2])=="LAN_UM"
			_Um    :=_I
		Endif
		
		If Alltrim(AHEADER[_I][2])=="LAN_DESCR"
			_Descr :=_I
		Endif
	Next
	
	_Ni:=1
	
	dbSelectArea("LAN")
	dbSetorder(2)
	dbSeek(xFilial("LAN")+_Similar,.F.)
	If Found()
		_Linha  :=LAN->LAN_Linha
		_PAI    :=LAN->LAN_Pai
		_CodOP	:=LAN->LAN_CodOP
		_Ativo  :=LAN->LAN_Ativo
		
		While ! Eof() .And. LAN->LAN_Filial==xFilial("LAN")  .And.;
			LAN->LAN_Docto==_Similar
			
			If _ni > Len(aCols)
				AADD(aCols,Array(Len(aHeader)+1))
				For _i:=1 to Len(aHeader)
					IF aHeader[_i,8] == "C"
						aCOLS[_ni][_i]    := SPACE(aHeader[_i,4])
					Elseif aHeader[_i,8] == "N"
						aCOLS[_ni][_i]    := 0
					Elseif aHeader[_i,8] == "D"
						aCOLS[_ni][_i]    := Ctod("  /  /  ")
					Elseif aHeader[_i,8] == "M"
						aCOLS[_ni][_i]    := ""
					Else
						aCOLS[_ni][_i]    := .F.
					Endif
				Next
				aCOLS[_ni][Len(aHeader)+1] := .F.
			Endif
			aCols[_ni,_Pi]     :=LAN->LAN_Pi
			aCols[_ni,_Mp]     :=LAN->LAN_Mp
			aCols[_ni,_Cor]    :=LAN->LAN_Cor
			aCols[_ni,_Um]     :=LAN->LAN_Um
			aCols[_ni,_Descr]  :=LAN->LAN_Descr
			_Ni := _Ni+1
			
			dbSelectArea("LAN")
			dbSkip()
		End
		n:=_Ni-1
	Else
		MsgStop(STR0013) //"Docto nao existe"
	Endif
Endif
Return(.T.)
