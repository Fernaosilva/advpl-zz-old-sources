#include "protheus.ch"

Static cDomain := "|Z11|Z12|Z13|Z16|CC2|Z27|Z09|SXY|Z32|AMBIENTE|"

/*/{Protheus.doc} FWISDOMTABLE
Define quais tabelas são de domínio. Função usada pela lib, no chkfile.
Tabelas de domínio podem ser obtidas a partir de outra base de dados definida na sessão DOMAINDB
do appserver.ini. Exemplo:

[DOMAINDB]
;Porta não é obrigatório
Port=7890
Server=localhost
DataBase=MSSQL7
Alias=Banco

@param cTable, character, Tabela a checar

@author thiago.santos
@since 25/05/2016
@version 1.0
		
@return boolean, se a tabela é ou não de domínio
/*/
Function FWISDOMTABLE(cTable)

Return ("|" + cTable + "|" $ cDomain)

/*/{Protheus.doc} FWAppIgnore
Define se a tabela atual será ignorada para o controle de registro
das mudanças desencadeadas por apps

@author thiago.santos
@since 25/05/2016
@version 1.0
		
@return boolean, se a tabela é ou não de domínio
/*/
Function FWAppIgnore()
Local cTab := Alias()

//Se por qlqr motivo não houver alias atual
//Se o alias tiver mais que 3 caracteres (não é tabela de dicionário
//Se for Z16 (tabela de batch)
//Se for TMP ou TRB (alias usado para tabelas temporárias)
Return Empty(cTab) .Or. Len(cTab) > 3 .Or. cTab $ "Z16|TMP|TRB"