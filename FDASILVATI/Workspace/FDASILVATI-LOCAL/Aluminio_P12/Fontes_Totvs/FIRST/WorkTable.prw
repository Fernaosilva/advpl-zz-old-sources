#include 'totvs.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} WorkTable
Classe para gerenciar um tabela de trabalho

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
CLASS WorkTable

DATA aStructure
DATA cFile
DATA cAlias
DATA aIndexes
DATA nOrder

METHOD New(aStructure, cAlias) CONSTRUCTOR
METHOD Create()
METHOD CreateIndex(cKey, lUnique)
METHOD Filter(cFilter)
METHOD GetFilter()
METHOD ClearFilter()
METHOD Close()
METHOD ZAP()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New
Construtor. Aqui a estrutura é especificada e a tabela já é criada

@param aStructure Estrutura da tabela a criar
@param cAlias Alias da tabela que será criada

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD New(aStructure, cAlias) CLASS WorkTable

self:aStructure := aStructure
self:cAlias := cAlias
self:aIndexes := {}
self:Create()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Create
Cria a worktable

@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Create() CLASS WorkTable
self:Close()
self:cFile := CriaTrab(self:aStructure, .T.)
Default self:cAlias := self:cFile
dbUseArea(.T.,, self:cFile, self:cAlias, .F., .F.)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CreateIndex
Cria uma índice para a worktable

@param cKey Chave do Índice
@param lUnique Determina se o índice é único (padrão .F.)

@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD CreateIndex(cKey, lUnique) CLASS WorkTable
Local cIndex := CriaTrab(,.F.)
Local nRet
Default lUnique := .F.

(self:cAlias)->(DBCreateIndex(cIndex, cKey, &("{|| "+cKey+" }"), lUnique))
aAdd(self:aIndexes, { cIndex, cKey })
(self:cAlias)->(DBSetOrder(nRet := Len(self:aIndexes)))

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Filter
Filtra os registros pela condição informada

@param cFilter Filtro a aplicar

@return Se há algum registro que atenda o filtro

@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Filter(cFilter) CLASS Worktable

(self:cAlias)->(dbSetFilter(&("{|| "+cFilter+"}"), cFilter))
(self:cAlias)->(dbGoTop())

Return !(self:cAlias)->(Eof())

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFilter
Retorna o filtro aplicado atualmente

@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetFilter() CLASS Worktable

Return (self:cAlias)->(dbFilter())

//-------------------------------------------------------------------
/*/{Protheus.doc} ClearFilter
Limpa o filtro aplicado

@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD ClearFilter() CLASS Worktable

Return (self:cAlias)->(dbClearFilter())

//-------------------------------------------------------------------
/*/{Protheus.doc} Close
Fecha a área utilizada pelo worktable e apaga os arquivos temporários

@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Close() CLASS WorkTable
Local aArea := GetArea()
Local nArea := SELECT(self:cAlias)
Local nI

If nArea > 0
	dbSelectArea(nArea)
	dbCloseArea()
EndIf

If !Empty(self:cFile)
	EraseFiles(self:cFile+".*")
	For nI := 1 To Len(self:aIndexes)
		EraseFiles(self:aIndexes[nI][1]+".*")
	Next
EndIf
aSize(self:aIndexes, 0)

RestArea(aArea)
Return

/*/{Protheus.doc} Zap
Limpa a area utilizada

@author bruno.kubagawa
@since 03/02/2014
@version 1.0
/*/
METHOD ZAP() CLASS WorkTable

DbSelectArea(Self:cAlias)
__DBZap()

Return