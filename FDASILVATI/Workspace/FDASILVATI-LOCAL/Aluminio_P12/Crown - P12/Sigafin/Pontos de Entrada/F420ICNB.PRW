#INCLUDE "PROTHEUS.CH"
#Include "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ F420ICNB ³AUTOR: ³ Felipe Geraldo (MRC)  ³DATA: ³ 28/12/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de Entrada que retorna um IDCNAB nao existente       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financ - Arquivo Pagtos - Projeto A014/12 - Chamado: 260083³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³02/04/15³Chamado 316543 - Problema de geração do IDCNAB³±±
±±³               ³        ³quando um ultimo titulo for excluido de um    ³±±
±±³               ³        ³borderô que ja foi gerado o txt e também uma  ³±±
±±³               ³        ³melhoria no controle do IDCNAB                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando Silva ³02/03/18³Chamado 366267 - Ocorrencia de duplicidade de ³±±
±±³               ³        ³IDCNAB criado validacao para nao deixar dupli-³±±
±±³               ³        ³car o IDCNAB                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function F420ICNB()

//Variaveis Locais
Local _aArea  := GetArea()
Local _cRet   := ""
Local _cQuery := ""

Private _cIDCNAB    := GetMv("CE_IDCNAB")
Private _cNewIDCNAB := ""

dbSelectArea("SX6")
If SX6->(RecLock("SX6",.f.))
	_cNewIDCNAB := chkIdcnab(_cIDCNAB)
	SX6->X6_CONTEUDO := _cNewIDCNAB
	SX6->(MsUnlock())
endif   


/*//Valida se ja existe o alias
If Select("TRBSE2") > 0
	TRBSE2->(dbCloseArea())
EndIf

//Executa a seleção dos registros
_cQuery	:= " SELECT MAX(E2_IDCNAB) IDCNAB "
_cQuery	+= " FROM " + RetSqlName("SE2") + " SE2 "
_cQuery	+= " WHERE SE2.D_E_L_E_T_ <> '*' "
_cQuery	+= " AND E2_IDCNAB <> ' ' 
_cQuery := ChangeQuery(_cQuery)                                  
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "TRBSE2", .T., .T.)

//Busca o maior valor do campo IDCNAB na tabela independente da filial
dbSelectArea("TRBSE2")
TRBSE2->(dbGoTop())
                                                               
//Incrementa o maior IDCNAB
_cRet := Soma1(TRBSE2->IDCNAB)

//Fecha o Alias
TRBSE2->(dbCloseArea())
*/  // Alex Borges - 02/04/15 - Chamado 316543

//Restaura Areas
RestArea(_aArea)

Return (_cNewIDCNAB)  

Static Function chkIdcnab(cId)
Local nCont := 1

_cUltID := ""  
_cNewID := ""

//Valida se ja existe o alias
If Select("TRBSE2") > 0
	TRBSE2->(dbCloseArea())
EndIf

//Executa a seleção dos registros
_cQuery	:= " SELECT MAX(E2_IDCNAB) IDCNAB "
_cQuery	+= " FROM " + RetSqlName("SE2") + " SE2 "
_cQuery	+= " WHERE E2_IDCNAB <> ' ' "
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "TRBSE2", .T., .T.)

//Busca o ultimo IDCNAB gerado
dbSelectArea("TRBSE2")
TRBSE2->(dbGoTop())
Do While !Eof()
	_cUltID := TRBSE2->IDCNAB
	TRBSE2->(dbSkip())	 
EndDo

If cId >= _cUltID
	_cNewID := Soma1(cId)		
Else
	_cNewID := Soma1(_cUltID)
EndIf

//CHAMADO 366267 - VALIDACAO DO IDCNAB EXISTE NO REGISTRO SE2


	Do While nCont <> 0
		_cQuery	:= " SELECT COUNT(E2_IDCNAB) IDCNAB "
		_cQuery	+= " FROM " + RetSqlName("SE2") + " SE2 "
		_cQuery	+= " WHERE E2_IDCNAB = '" + _cNewID + "'
		_cQuery := ChangeQuery(_cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "TRCSE2", .T., .T.)
		dbSelectArea("TRCSE2")
		TRCSE2->(dbGoTop())
			If TRCSE2->IDCNAB=0 
			nCont:= TRCSE2->IDCNAB
			TRCSE2->(DbSkip())
			DbCloseArea("TRCSE2")
	        Else
	        nCont	:= 1
	        _cNewID 	:=Soma1(_cNewID)
	        EndIf
	EndDo		


Return _cNewID
