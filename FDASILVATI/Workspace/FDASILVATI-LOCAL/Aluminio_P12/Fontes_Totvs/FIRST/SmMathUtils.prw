#Include 'Protheus.ch'


/*/{Protheus.doc} SmTeto
Arredonda para cima um certo número, de acordo com o múltiplo solicitado
	
@author thiago.santos
@since 02/06/2014
@version 1.0
		
@param nValue, numeric, Valor a tratar
@param nMult, numeric, Múltiplo a considerar

@return numeric, menor múltplo de nMult maior do que nValue
/*/
Function SmTeto(nValue, nMult)
Local nRet := nValue

//Por questões de otimização, se é para arredondar em múltiplos de 1 apenas a Ceiling é executada
If !Empty(nMult)
	If nMult != 1
		nRet /= nMult
	EndIf
	nRet := Ceiling(nRet)
	//Por questões de otimização, se é para arredondar em múltiplos de 1 apenas a Ceiling é executada
	If nMult != 1
		nRet *= nMult
	EndIf
EndIf

Return nRet

/*/{Protheus.doc} Conv3DigsTo2
Converte Numeral para seu correspondente em String, limitado em nDigitos caracteres
(por exemplo, 100 retorna A0, 101 retorna A1, etc...)
@author mateus.boiani
@since 03/07/2017
@version 1.0
/*/
Function Conv3DigsTo2(nNum, nDigitos)
Static cCarac36 := "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"
Local cRet := ""
Local nQuociente
Local nMod

If nNum <= 99
	cRet := STRZERO(nNum, nDigitos)
Else
	nQuociente := 10 * (36^(nDigitos - 1)) + (nNum - (10^nDigitos))
	While nQuociente > 0
        nMod       := nQuociente % 36
        nQuociente := INT(nQuociente / 36)
        cRet     := SUBSTR(cCarac36, nMod + 1, 1) + cRet
        If Len(cRet) >= nDigitos
        	Exit
        EndIf
	EndDo
EndIf

Return cRet