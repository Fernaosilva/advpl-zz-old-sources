#include "RwMake.Ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVLDLin    บAutor  ณCarlos A. Gomes Jr. บ Data ณ  11/11/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao de linhas do Acols                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function VLDLin

Local	lLinOk	:= .T.
Local	cCampo	:= ""

aEval( aHeader , { |x,y| cCampo += Iif(SubStr(BIN2STR(aHeader[y,17]),1,1) == "x"	,Iif(Empty(aCols[n,y]).And.!aCols[n,Len(aHeader)+1],aHeader[y,1]+" ",""	)	,""	)	}	)

If !Empty(cCampo)
	Aviso("Aten็ใo!","Campos "+cCampo+"obrigatorio(s) nใo preenchido",{"Ok"})
	lLinOk	:= .F.
EndIf

Return lLinOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVLDDel    บAutor  ณCarlos A. Gomes Jr. บ Data ณ  11/11/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Impede a delecao da linha 1                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VLDDel

Return	n!=1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWCARAC  บAutor  ณFabio Jadao Caires  บ Data ณ  11/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para validacao de caracteres digitados no campo.    บฑฑ
ฑฑบ          ณ Permite somente a inclusao de caracteres de a-z e 0-9      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7 - TIW                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function TIWArq(_cString)

Local	_nPosTipo	:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "LDQ_TIPO"})
Local	_nTam		:= Len(Alltrim(_cString))
Local	_lRet		:= .T.
Local	_i			:= 1
Local	nPosBar		:= 0
Local	nPosPt		:= 0

// Limpa o path
_cString := AllTrim(_cString)

// Verifica caracteres diferentes
For _i := 1 to _nTam
    If Substr(_cString,_i,1) $ "!@#$%&*ฃขงฌบชฐ()=+]}[{/?<>;|แ้ํ๓๚เ่์๒๙ใ๕โ๊๎๔๛ไ๋๏๖ü็มษอำฺภศฬาูวรียสิฤหฯึÜ"
    	MsgAlert("Este campo contem caracteres invalidos! Nao acentue, e use 0-9 e A-Z.")
       _lRet := .F.
       exit
    EndIf
Next

// Verifica se o Arquivo existe
If	!FILE(_cString)
   	MsgAlert("Arquivo nao encontrado!")
	_lRet := .F.
EndIf

// Verifica se a extensao e valida
If !ALLTRIM(substr(_cString,RAT(".", _cString)+1))$POSICIONE('LDM',1,XFILIAL('LDM')+aCols[n,_nPosTipo],"LDM_EXTENS")
   	MsgAlert("Este arquivo nao corresponde ao tipo selecionado!")
	_lRet := .F.
EndIF

// Verifica se o Nome tem espacos ou se tem mais de ooito caracteres
nPosBar	:= Rat( "\", _cString )
nPosPt	:= Rat( ".", _cString )
If " " $ Substr( _cString, nPosBar ) .Or. !(Len( Substr( _cString, nPosBar+1, nPosPt - ( nPosBar + 1 ) ) ) <= 8)
   	MsgAlert("Este campo cont้m mais de 8 caracteres ou contem espacos. Digite um nome valido!")
	_lRet := .F.
EndIf

Return(_lRet)
