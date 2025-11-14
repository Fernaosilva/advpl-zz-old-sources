#Include 'Protheus.ch'
//--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} SmImgPrd
 Retorna o conteúdo da imagem do produto
 @author Claudio Donizete
 @version 11
 @since 14/08/2015
 @return Nil
 @obs 
 @sample
 ..........
 */
 //--------------------------------------------------------------------------------------------------------
Function SmImgPrd(cIdImg)
Local cChave := xFilial("Z06") + cIdImg
Local cRet := ""

Z06->(DbSetOrder(1))
If Z06->(SMSeek(cChave))
	cRet := Z06->Z06_MEMO
EndIf

Return cRet

