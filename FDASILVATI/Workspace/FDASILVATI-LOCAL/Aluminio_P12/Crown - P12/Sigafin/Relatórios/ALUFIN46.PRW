#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFIN46 ³AUTOR: ³ Felipe Geraldo        ³DATA: ³ 30/03/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Relatorio de Status do titulo no banco					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFIN - PROJETO A021/14 - FINNET - CHAMADO 346263 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador    ³ Data   ³Chamado³ Motivo da Alteracao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre MRC      ³21/07/16³346263 ³ Modificado query que retorna titulo  ³±±
±±³               ³        ³       ³ baseando-se na data de geracao do    ³±±
±±³               ³        ³       ³ arquivo remessa enviado ao banco     ³±±
±±³               ³        ³       ³                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFIN46()

//Variaveis Locais
Local _cPerg := "Z_ALUFIN46"   ///ajustar pergunta

//Variaveis Privadas
Private _aItens := {}

//Perguntas
ValidPerg(_cPerg)
If Pergunte(_cPerg,.T.)

	//Executa a rotina que gera a planilha
	Processa({||FIN46DAD()}, "Aguarde, Filtrando os dados..." )

	//Executa a rotina que gera a planilha
	Processa({||FIN46EXC()}, "Aguarde, Gerando planilha..." )

Endif

//Valida se o alias esta em uso
If Select("TRBFIN") > 0
	TRBFIN->(dbCloseArea())
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FIN46DAD ³ Autor ³ Felipe Geraldo        ³ Data ³ 30/03/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra os dados conforme os parametros					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FIN46DAD()

//Variaveis Locais 
Local _cQuery  := ""
Local _cStBco  := ""
Local _cEol    := CHR(13)+CHR(10)
Local _nQtdReg := 0

//Valida se o alias esta em uso
If Select("TRBFIN") > 0
	TRBFIN->(dbCloseArea())
EndIf

//Filtra os dados
_cQuery := " SELECT SE2.*, SEA.EA_PORTADO "
_cQuery += " FROM " + RetSqlName("SE2") + " SE2, " + RetSQLName("SEA") + " SEA "
_cQuery += " WHERE "
_cQuery	+= "     SE2.E2_FILIAL  >= '" + MV_PAR01 + "'"
_cQuery += " AND SE2.E2_FILIAL  <= '" + MV_PAR02 + "'"
_cQuery	+= " AND SEA.EA_FILIAL  >= '" + MV_PAR01 + "'"						//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado condição conforme definição da Adriana (processo de homologacao) 13/07/2016
_cQuery += " AND SEA.EA_FILIAL  <= '" + MV_PAR02 + "'"						//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado condição conforme definição da Adriana (processo de homologacao) 13/07/2016
_cQuery += " AND SEA.EA_PREFIXO  = SE2.E2_PREFIXO "							//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado condição conforme definição da Adriana (processo de homologacao) 13/07/2016
_cQuery += " AND SEA.EA_NUM      = SE2.E2_NUM "								//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado condição conforme definição da Adriana (processo de homologacao) 13/07/2016
_cQuery += " AND SEA.EA_PARCELA  = SE2.E2_PARCELA "							//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado condição conforme definição da Adriana (processo de homologacao) 13/07/2016
_cQuery += " AND SEA.EA_TIPO     = SE2.E2_TIPO "							//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado condição conforme definição da Adriana (processo de homologacao) 13/07/2016
_cQuery += " AND SEA.EA_FORNECE  = SE2.E2_FORNECE "							//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado condição conforme definição da Adriana (processo de homologacao) 13/07/2016
_cQuery += " AND SEA.EA_LOJA     = SE2.E2_LOJA "

//_cQuery += " AND   E2_VENCREA >= '" + DtoS(MV_PAR03) + "'" + _cEol		//André (MRC) - 13/07/2016 - Chamado: 346263 - Retirado atualizacao de campo conforme definição da Adriana (processo de homologacao) 13/07/2016
//_cQuery += " AND   E2_VENCREA <= '" + DtoS(MV_PAR04) + "'" + _cEol		//André (MRC) - 13/07/2016 - Chamado: 346263 - Retirado atualizacao de campo conforme definição da Adriana (processo de homologacao) 13/07/2016

_cQuery += " AND SE2.E2_A_DTARQ >= '" + DtoS(MV_PAR03) + "'"				//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado condição conforme definição da Adriana (processo de homologacao) 13/07/2016
_cQuery += " AND SE2.E2_A_DTARQ <= '" + DtoS(MV_PAR04) + "'"				//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado condição conforme definição da Adriana (processo de homologacao) 13/07/2016

If MV_PAR05 = 1
	_cQuery += " AND SE2.E2_A_STBCO <> ' ' "
EndIf

_cQuery += " AND SEA.D_E_L_E_T_ = ' '"
_cQuery += " AND SE2.D_E_L_E_T_ = ' '"

//_cQuery += " ORDER BY E2_FILIAL , E2_VENCREA " + _cEol					//André (MRC) - 13/07/2016 - Chamado: 346263 - Retirado atualizacao de campo conforme definição da Adriana (processo de homologacao) 13/07/2016

_cQuery += " ORDER BY SE2.E2_FILIAL , SE2.E2_A_DTARQ "						//André (MRC) - 13/07/2016 - Chamado: 346263 - Retirado atualizacao de campo conforme definição da Adriana (processo de homologacao) 13/07/2016

_cQuery := ChangeQuery(_cQuery)

MemoWrite("\SYSTEM\QUERY\ALUFIN46.SQL",_cQuery)
dbUseArea(.T., "TOPCONN", TcGenQry( , , _cQuery), "TRBFIN", .T., .T.)

//Abre o alias
dbSelectArea("TRBFIN")

//Posiciona no inicio
TRBFIN->(dbGoTop())

//Conta quantidade de registros
dbEval( {|| _nQtdReg++ }) 

//Tamanho da regua
ProcRegua(_nQtdReg)

//Reposiciona no inicio
TRBFIN->(dbGoTop())

//Le cada linha
While TRBFIN->(!Eof())
	
	//Incrementa a regua
	IncProc("Aguarde a Geração da Planilha...")
	
	dbSelectArea("SEB")
	dbSetOrder(1)
	If dbSeek(TRBFIN->E2_FILIAL + TRBFIN->EA_PORTADO + TRBFIN->E2_A_STBCO )
		_cStBco := Alltrim(UPPER(SEB->EB_DESCRI))
	Else
		_cStBco := ""
		If !Empty( TRBFIN->E2_A_STBCO )
			_cStBco := "OCORRENCIA NAO CADASTRADA"
		Endif
	EndIf
	
	//Adiciona no array
	AAdd( _aItens, { TRBFIN->E2_FILIAL,				TRBFIN->E2_PREFIXO,	TRBFIN->E2_NUM,				TRBFIN->E2_FORNECE, TRBFIN->E2_LOJA, ;
					 Alltrim(TRBFIN->E2_NOMFOR),	TRBFIN->E2_TIPO, 	StoD(TRBFIN->E2_EMISSAO),	StoD(TRBFIN->E2_VENCTO), ; 
					 StoD(TRBFIN->E2_VENCREA),		TRBFIN->E2_VALOR,	TRBFIN->E2_NUMBOR,			TRBFIN->EA_PORTADO + "-" + Posicione("SA6", 1, xFilial("SA6") + TRBFIN->EA_PORTADO, "A6_NOME"), ;	
					 TRBFIN->E2_A_STBCO,			_cStBco } )

	//Proximo Registro
	TRBFIN->(dbSkip())
	
End

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FIN46EXC ³ Autor ³ Felipe Geraldo        ³ Data ³ 30.03.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exporta dados para MSExcel								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FIN46EXC()

//Variaveis locais
Local _aCabec := {}

//Valida se MSExcel esta instalado
If !ApOleClient("MSExcel")
   	MsgAlert("Microsoft Excel não instalado!")
	Return Nil
EndIf

//Monta o cabecalho
_aCabec := { "FILIAL",		"PREFIXO", 			"NRO TITULO",	"FORNECEDOR",	"LOJA",		"NOME FORNECEDOR",	"TIPO", "DATA EMISSAO", ;
             "DATA VENCTO", "DT VENCTO REAL",	"VALOR",		"NRO BORDERO",	"BANCO",	"OCORRENCIA",		"STATUS BANCO" }

//Abre MSExcel com os dados
DlgToExcel({ { "ARRAY" , , _aCabec , _aItens } }) 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VALIDPERG ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas incluindo-as caso nao existam		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg(_cPerg)

//Variaveis Locais
Local _aArea := GetArea()
Local _aRegs := {}

//Perguntas
aAdd(_aRegs,{_cPerg,"01","Da  Filial"       ,"", "", "MV_CH1", "C", 2, 0, 0, "G", "", "MV_PAR01", ""   , "", "", "", "", ""   , "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" } )
aAdd(_aRegs,{_cPerg,"02","Ate Filial"       ,"", "", "MV_CH1", "C", 2, 0, 0, "G", "", "MV_PAR02", ""   , "", "", "", "", ""   , "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" } )
aAdd(_aRegs,{_cPerg,"03","Dt. Geracao De"   ,"", "", "MV_CH3", "D", 8, 0, 0, "G", "", "MV_PAR03", ""   , "", "", "", "", ""   , "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" } )
aAdd(_aRegs,{_cPerg,"04","Dt. Geracao Ate"  ,"", "", "MV_CH4", "D", 8, 0, 0, "G", "", "MV_PAR04", ""   , "", "", "", "", ""   , "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" } )
aAdd(_aRegs,{_cPerg,"05","Só Enviados?"     ,"", "", "MV_CH5", "N", 1, 0, 0, "C", "", "MV_PAR05", "Sim", "", "", "", "", "Nao", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" } )

//Atualizacao do SX1 com os parametros criados
dbSelectArea("SX1")
dbSetorder(1)
For _i:=1 to Len(_aRegs)
	If !dbSeek(_cPerg + _aRegs[_i,2] )
		RecLock("SX1",.t.)
		For _j := 1 to FCount()
			If _j <= Len(_aRegs[_i])
				FieldPut( _j, _aRegs[_i,_j] )
			Endif
		Next
		MsUnlock()
	Endif
Next

//Retorna ambiente original
RestArea(_aArea)

Return()