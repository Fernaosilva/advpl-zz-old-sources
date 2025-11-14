#INCLUDE "CALOP03.ch"
#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*
Data:     22/07/03
Funcao:   CALOP03
Autor:    Fernando Roquete
Descricao:Exclusao do plano
*/

TEMPLATE Function CALOP03()

_Plano :=Space(06)

CHKTEMPLATE("CAL")

@ 200,1 TO 350,350 DIALOG oDlg TITLE STR0001 //"Exclusao do Plano de Producao"
@ 03,10 TO 70,170
@ 20,20 SAY STR0002 //"Plano"
@ 20,50 GET _Plano
@ 52,110 BMPBUTTON TYPE 01 ACTION Continua()
@ 52,140 BMPBUTTON TYPE 02 ACTION Close(oDlg)
Activate Dialog oDlg Centered
Return


Static Function Continua()
Processa({|| RunProc()})
Return

Static Function RunProc()
Local _I

lMsErroAuto := .F.

_Plano   :=StrZero(Val(_Plano),6)

If MsgYesNo(OemtoAnsi(STR0003+_Plano)) //"Confirma Exclusao do Plano:"
	aOP :={}
	_Conti:=0
	_Erro:=.F.
	
	dbSelectArea("SC2")
	dbOrderNickname("SC2_PLANO")
	dbSeek(xFilial("SC2")+_Plano,.F.)
	
	If Found()
		While ! Eof() .And. SC2->C2_Filial==xFilial("SC2") .And.;
			SC2->C2_plano==_Plano
			
			nPos := Ascan(aOP, {|aVal| aVal[1]+aVal[2]+aVal[3] ==SC2->C2_Num+SC2->C2_Item+SC2->C2_Sequen})
			If nPos==0
				AADD(aOP,{SC2->C2_Num,SC2->C2_Item,SC2->C2_Sequen})
				_Conti++
			Endif
			dbSkip()
		End
		
		aSort( aOP,,, { |x, y| (x[1]+x[2]+x[3] ) < (y[1]+y[2]+y[3]) } )
		ProcRegua(_Conti)
		For _I:=1 to Len(aOP)
			
			dbSelectArea("SC2")
			dbSetorder(1)
			dbSeek(xFilial("SC2")+aOP[_I,1]+aOP[_I,2]+aOP[_I,3],.F.)
			If Found()
				aVetor := {}
				lMsErroAuto := .F.
				
				AADD(aVetor,{"C2_NUM"    ,aOP[_I,1], Nil} )
				AADD(aVetor,{"C2_ITEM"   ,aOP[_I,2], Nil} )
				AADD(aVetor,{"C2_SEQUEN" ,aOP[_I,3], Nil} )
				MSExecAuto({|x,y| mata650(x,y)},aVetor,5)
				
				If lMsErroAuto
					Alert(STR0004+aOP[_I,1]+"/"+aOP[_I,2]+"/"+aOP[_I,3]) //"Erro na exclusao da OP "
					_Erro:=.T.
				Endif
			Endif
			IncProc(_I)
		Next
	Else
		MsgStop(STR0005) //"Plano nao cadastrado"
	Endif
Endif

Return
