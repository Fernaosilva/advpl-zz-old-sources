#INCLUDE "PROTHEUS.CH"
#INCLUDE "SM4A180.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM4A180
Cadastro de Campos para o CNAB
@author Felipe Leno
@since 07/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM4A180()

Private cCadastro  := STR0006 //"Campos para Configuração CNAB"
Private aRotina    := menudef()
Private cAlias := "SZ6"

DbSelectArea(cAlias)
DbSetOrder(1)

DbSelectArea(cAlias)

MBrowse(cAlias,cCadastro,aRotina) 

Return

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{STR0001,"AxPesqui",1})
Aadd(aRotina,{STR0002,"AxVisual",2})
Aadd(aRotina,{STR0003,"AxInclui",3})
Aadd(aRotina,{STR0004,"M4A180Alt",4})
Aadd(aRotina,{STR0005,"M4A180Del",5})

return aRotina		

//-------------------------------------------------------------------
/*/{Protheus.doc} M4A180Del
Valida a ativação do model

@author Felipe Leno
@since 22/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4A180Del(cAlias,cTitle)
Local lRet        := .T.
Local cCod        := SZ6->Z6_COD

If cCod == "0000" .Or. Val(cCod)>0
	//"0000" a "0999" reservados ao sistema
	If Val(cCod) < 1000
		lRet := .F.
		Help(2,"RESERVADO",STR0009,STR0010) //"O Código selecionado é reservado para o Sistema"#"A Exclusão não é permitida"	
	EndIf
EndIf

If lRet
	AxDeleta(cAlias,cTitle)
Endif

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} M4A180Alt
Valida a Alteração

@author Felipe Leno
@since 22/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4A180Alt(cAlias,cTitle)
Local lRet        := .T.
Local cCod        := SZ6->Z6_COD

If cCod == "0000" .Or. Val(cCod)>0
	//"0000" a "0999" reservados ao sistema
	If Val(cCod) < 1000
		lRet := .F.
		Help(2,"RESERVADO",STR0009,STR0011) //"O Código selecionado é reservado para o Sistema"#"A Alteração não é permitida"	
	EndIf
EndIf

If lRet
	AxAltera(cAlias,cTitle)
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4A180VldC
Valida Código do Campo para verificar se não é código reservado
(0000 a 1000)

@author Felipe Leno
@since 22/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4A180VldC(cCod)
Local lRet       := .T.

//verifica se é conteúdo numérico para validar se está dentro da numeração reservada.
If cCod == "0000" .Or. Val(cCod)>0
	//"0000" a "0999" reservados ao sistema
	If Val(cCod) < 1000
		lRet := .F.
		Help(2,"RESERVADO",STR0007,STR0008) //"O Código inserido é reservado para o Sistema"#"Insira um código igual ou superior a 1000"	
	EndIf
EndIf


Return lRet
