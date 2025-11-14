#INCLUDE "PROTHEUS.CH"
#INCLUDE "SM2A220.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A220
Cadastro de Municipio.
@author David Araujo de Moraes
@since 22/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM2A220()

Private cCadastro  := STR0001 //"Cadastro de Municipio"
Private aRotina    := menudef()
						
Private cAlias := "CC2"

//Abre o Video de Treinamento da rotina
M2A220Video(.F.)

DbSelectArea(cAlias)
DbSetOrder(1)

DbSelectArea(cAlias)
MBrowse(cAlias,cCadastro,aRotina) 

Return

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{STR0002,"AxPesqui",1})
Aadd(aRotina,{STR0003,"AxVisual",2})
Aadd(aRotina,{STR0004,"AxInclui",3})
Aadd(aRotina,{STR0005,"AxAltera",4})
Aadd(aRotina,{STR0006,"AxDeleta",5})
Aadd(aRotina,{STR0007,"M2A220Video(.T.)",3})

return aRotina
//-------------------------------------------------------------------
/*/{Protheus.doc} M2A220Video(lForce)
Faz chamada ao youtube abrindo o vídeo de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Rafael Machado
@since 05/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A220Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0001, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/k7nQGH4aiRY"},;
			{"SHARE","http://www.youtube.com/watch?v=k7nQGH4aiRY"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return