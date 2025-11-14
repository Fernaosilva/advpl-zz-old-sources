#INCLUDE "rwmake.ch"

/*/
*****************************************************************************
*****************************************************************************
** Funcao    |ValidCarac| Autor : Fabio Jadao Caires | Data :  23/05/02    **
*****************************************************************************
** Descricao | Funcao para validacao de caracteres digitados no campo.     **
**           | Permite somente a inclusao de caracteres de a-z e 0-9       **
*****************************************************************************
** Uso       | Derma Net                                                   **
*****************************************************************************
*****************************************************************************
/*/

// Use esta funcao na validacao de usuario do campo X3_VLDUSER para bloquear a digitacao de caracteres especiais,
// por exemplo => campo A1_NOME, no X3_VLDUSER digite U_ValidCarac(M->A1_NOME), se ja existir alguma validacao 
// no X3_VLDUSER deste campo, digite .AND. U_ValidCarac(M->A1_NOME)


User Function TIWCarac(_cString)
Local _nTam := Len(Alltrim(_cString))
Local _lRet := .T.
Local _i    := 1

_cString := AllTrim(_cString)

For _i := 1 to _nTam
    If Substr(_cString,_i,1) $ "!@#$%&*£¢§¬ºª°()-=+]}[{/?<>;|áéíóúàèìòùãõâêîôûäëïöüçÁÉÍÓÚÀÈÌÒÙÇÃÕÂÊÔÄËÏÖÜ"
       _lRet := .F.
       exit
    EndIf
Next

_lRet := _lRet .And. !(" " $ AllTrim( Substr( _cString,Rat( "\",_cString ) ) ) )

_lRet := _lRet .And. Len(AllTrim( Substr( _cString,Rat( "\",_cString )+1,Rat( ".",_cString )-(Rat( "\",_cString )+1) ) ) ) <= 8

If !_lRet
	msgbox("Este campo contem caracteres invalidos ou contém mais de 8 caracteres! Nao acentue, e use 0-9 e A-Z.")
EndIf

Return(_lRet)