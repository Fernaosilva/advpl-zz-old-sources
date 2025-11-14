#Include 'totvs.ch'

FUNCTION PLSVALAGI()
Local aRetorno		:= {}
Local cMsg			:= 'Não existe regras de validação para este quadro!'
Help( ,, 'HELP',,  cMsg, 1, 0)
aAdd(aRetorno,{.T.,cMsg})
Return aRetorno