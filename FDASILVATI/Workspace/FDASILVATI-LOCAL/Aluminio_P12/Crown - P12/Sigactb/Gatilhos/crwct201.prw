#include "rwmake.ch" 

/*/
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| FUNÇÃO....: CRWCT201 | AUTOR.: Marcos César                |DATA.: 13/06/05   ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| DESCRIÇÃO.: Execblock para Validar Centro de Custo por Conta Contabil         ||
||             Disparado pelo gatilho no campo CT2_CCD                           ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||                            ÙLTIMAS ALTERAÇÕES                                 || 
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRIÇÃO                       ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||18/12/07||Alberto     ||Inclusao de tratamento para tabela CTJ(Criterios rateio||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||25/03/08||Cristiane   ||Tratamento pela tabela temporaria.                     ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||29/11/12||Felipe (MRC)||No Protheus 11 nao existe mais o alias TMP1 - CH 258093||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
/*/

User Function CRWCT201(_cOrigem) 

SetPrvt("_cCRWALIAS,_nCRWORDER,_nCRWRECNO")
SetPrvt("_cCTADEB,_cCCD,_CCRWMV,_CCRWMV2")

_cCRWAlias := Alias()
_nCRWOrder := IndexOrd()
_nCRWRecno := Recno()

//Alberto - 18/12/07
_cOrigem := If(_cOrigem==NIL,"CT2",_cOrigem)  
If _cOrigem =='CT2'
	_cCtaDeb   := TMP->CT2_DEBITO
	_cCCD      := TMP->CT2_CCD
Else //Felipe - No Protheus 11 nao existe mais o alias TMP1, soh o TMP
	_cCtaDeb   := TMP->CTJ_DEBITO
	_cCCD      := TMP->CTJ_CCD
Endif

If SUBSTR(_cCtaDeb,1,2) $ "51*52*91" .and. !EMPTY(_cCCD)
	_cCRWMv  := "MV_CRWCC" + SUBSTR(_cCtaDeb,1,2)
	_cCRWMv2 := GetMv(_cCRWMv)
	If SubStr(_cCCD,1,1) <> ALLTRIM(SX6->X6_CONTEUD)
		Alert("Centro de Custo invalido. Favor verificar.","ATENÇÃO",.T.,3000)
		_cCCD := "       "
	Endif
ElseIf SUBSTR(_cCtaDeb,1,5) $ "11102*11103" .and. !EMPTY(_cCCD)   
	If SubStr(_cCCD,1,1) <> "3"
		Alert("Centro de Custo invalido. Favor verificar.","ATENÇÃO",.T.,3000)
		_cCCD := "       "
	Endif  
Endif

DbSelectArea(_cCRWAlias)
DbSetOrder(_nCRWOrder)
DbGoTo(_nCRWRecno)

Return(_cCCD)