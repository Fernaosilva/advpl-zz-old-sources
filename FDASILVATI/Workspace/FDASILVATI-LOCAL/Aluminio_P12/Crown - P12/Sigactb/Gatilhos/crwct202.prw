#include "rwmake.ch" 

/*/
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| FUNÇÃO....: CRWCT202 | AUTOR.: Marcos César                |DATA.: 20/06/05   ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| DESCRIÇÃO.: Execblock para Validar Centro de Custo por Conta Contabil         ||
||             Disparado pelo gatilho no campo CT2_CCC                           ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||                            ÙLTIMAS ALTERAÇÕES                                 || 
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRIÇÃO                       ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||18/12/07||Alberto     ||Inclusao de tratamento para tabela CTJ(Criterios rateio||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||11/12/08||Luiz Cesar  ||Correcao tabela temporaria                             ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||29/11/12||Felipe (MRC)||No Protheus 11 nao existe mais o alias TMP1 - CH 258093||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
/*/

User Function CRWCT202(_cOrigem) 

SetPrvt("_cCRWALIAS,_nCRWORDER,_nCRWRECNO")
SetPrvt("_cCTACRED,_cCCC,_CCRWMV,_CCRWMV2")

_cCRWAlias := Alias()
_nCRWOrder := IndexOrd()
_nCRWRecno := Recno()

//Alberto - 18/12/07
_cOrigem := If(_cOrigem==NIL,"CT2",_cOrigem)
If _cOrigem =='CT2'
	_cCtaCred  := TMP->CT2_CREDIT
	_cCCC      := TMP->CT2_CCC
Else //Felipe - No Protheus 11 nao existe mais o alias TMP1, soh o TMP
	_cCtaCred  := TMP->CTJ_CREDIT
	_cCCC      := TMP->CTJ_CCC	
Endif

If SUBSTR(_cCtaCred,1,2) $ "51*52*91" .and. !EMPTY(_cCCC)
	_cCRWMv  := "MV_CRWCC" + SUBSTR(_cCtaCred,1,2)
	_cCRWMv2 := GetMv(_cCRWMv)
	If SubStr(_cCCC,1,1) <> ALLTRIM(SX6->X6_CONTEUD)
		Alert("Centro de Custo invalido. Favor verificar.","ATENÇÃO",.T.,3000)
		_cCCC := "       "
	Endif
ElseIf SUBSTR(_cCtaCred,1,5) $ "11102*11103" .and. !EMPTY(_cCCC)   
	If SubStr(_cCCC,1,1) <> "3"
		Alert("Centro de Custo invalido. Favor verificar.","ATENÇÃO",.T.,3000)
		_cCCC := "       "
	Endif
Endif

DbSelectArea(_cCRWAlias)
DbSetOrder(_nCRWOrder)
DbGoTo(_nCRWRecno)

Return(_cCCC)