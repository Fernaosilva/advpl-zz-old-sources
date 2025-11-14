#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUGFE01 ³AUTOR: ³ Felipe Geraldo        ³DATA: ³ 13/03/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Relatorio de Averbacoes								 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAGFE - CHAMADO 279401             					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador    ³ Data   ³Chamado³ Motivo da Alteracao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³09/12/13³284710 ³ Inclusao de novos colunas no excel	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³10/04/14³287585 ³ Inclusao da Placa do Cavalo no excel ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano Guedes ³18/09/14³305158 ³ adiciona a  Hora de emissao          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³25/09/15³330889 ³ Inclusao do tipo do frete			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³07/10/15³332602 ³ Inclusao da qtde de pallets		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³28/03/16³343980 ³ Inclusao do nro da ordem de embarque ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³07/06/16³348405 ³ Inclusao da natureza da operacao     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Eduardo Souza  ³09/11/17³368361 ³ Inclusao da origem armazem.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUGFE01()

//Variaveis Locais
Local _cPerg := "Z_ALUGFE01"

//Variaveis Privadas
Private _aItens := {}

//Perguntas
ValidPerg(_cPerg)
If Pergunte(_cPerg,.T.)

	//Executa a rotina que gera a planilha
	Processa({||GFE01DAD()}, "Aguarde, Filtrando os dados..." )

	//Executa a rotina que gera a planilha
	Processa({||GFE01EXC()}, "Aguarde, Gerando planilha..." )

Endif

//Valida se o alias esta em uso
If Select("TRBGFE") > 0
	TRBGFE->(dbCloseArea())
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ GFE01DAD ³ Autor ³ Felipe Geraldo        ³ Data ³ 13/03/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra os dados conforme os parametros					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GFE01DAD()

//Variaveis Locais 
Local _cQuery  := ""
Local _cPlcCav := ""
Local _cEol    := CHR(13)+CHR(10)
Local _nQtdReg := 0
Local _lCliExc := .T.
Local _lTraExc := .T.

//Se o cadastro de clientes eh compartilhado ou exclusivo
dbSelectArea("SX2")
dbSetOrder(1)
SX2->(dbSeek("SA1"))
If SX2->X2_MODO == "C"
	_lCliExc := .F.
EndIf

//Se o cadastro de transportadoras eh compartilhado ou exclusivo
SX2->(dbSeek("SA4"))
If SX2->X2_MODO == "C"
	_lTraExc := .F.
EndIf

//Valida se o alias esta em uso
If Select("TRBGFE") > 0
	TRBGFE->(dbCloseArea())
EndIf

//Filtra os dados
_cQuery := " SELECT SF2.*,SA1.*,SA4.*,SD2.D2_QUANT,SD2.D2_COD,SB1.B1_DESC, SD2.D2_CF, SX5.X5_DESCRI  " + _cEol
_cQuery += " FROM " + RetSqlName("SF2") + " SF2" + _cEol
_cQuery += " INNER JOIN " + RetSqlName("SD2") + " SD2" + _cEol 
_cQuery += " ON F2_FILIAL = D2_FILIAL " + _cEol 
_cQuery += " AND F2_DOC = D2_DOC " + _cEol 
_cQuery += " AND F2_SERIE = D2_SERIE " + _cEol 
_cQuery += " AND F2_CLIENTE = D2_CLIENTE " + _cEol 
_cQuery += " AND F2_LOJA = D2_LOJA " + _cEol 
_cQuery += " AND D2_COD >= '" + MV_PAR05 + "'" + _cEol 
_cQuery += " AND D2_COD <= '" + MV_PAR06 + "'" + _cEol 
_cQuery += " AND SD2.D_E_L_E_T_ = ' ' " + _cEol 
_cQuery += " INNER JOIN " + RetSqlName("SA1") + " SA1" + _cEol 
If _lCliExc
	_cQuery += " ON F2_FILIAL = A1_FILIAL " + _cEol
	_cQuery += " AND F2_CLIENTE = A1_COD " + _cEol
	_cQuery += " AND F2_LOJA = A1_LOJA " + _cEol
Else
	_cQuery += " ON F2_CLIENTE = A1_COD " + _cEol
	_cQuery += " AND F2_LOJA = A1_LOJA " + _cEol
EndIf
_cQuery += " AND SA1.D_E_L_E_T_ = ' ' " + _cEol 
_cQuery += " INNER JOIN " + RetSqlName("SA4") + " SA4" + _cEol 
If _lTraExc
	_cQuery += " ON F2_FILIAL = A4_FILIAL " + _cEol
	_cQuery += " AND F2_TRANSP = A4_COD " + _cEol
Else
	_cQuery += " ON F2_TRANSP = A4_COD " + _cEol
EndIf
_cQuery += " AND SA4.D_E_L_E_T_ = ' ' " + _cEol

//Felipe - 09/12/13 - Link SB1
_cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1" + _cEol 
_cQuery += " ON D2_FILIAL = B1_FILIAL " + _cEol
_cQuery += " AND D2_COD = B1_COD " + _cEol
_cQuery += " AND SB1.D_E_L_E_T_ = ' ' " + _cEol

// Ricardo Lima - 07/06/16
_cQuery += " INNER JOIN " + RetSqlName("SX5") + " SX5" + _cEol 
_cQuery += " ON X5_TABELA = '13' " + _cEol
_cQuery += " AND X5_CHAVE=D2_CF " + _cEol
_cQuery += " AND X5_FILIAL=D2_FILIAL " + _cEol
_cQuery += " AND SX5.D_E_L_E_T_ = ' ' " + _cEol

_cQuery += " WHERE F2_FILIAL = '" + xFilial("SF2") + "'" + _cEol
_cQuery += " AND F2_EMISSAO >= '" + DtoS(MV_PAR01) + "'" + _cEol
_cQuery += " AND F2_EMISSAO <= '" + DtoS(MV_PAR02) + "'" + _cEol
_cQuery += " AND F2_TRANSP  >= '" + MV_PAR03 + "'" + _cEol
_cQuery += " AND F2_TRANSP  <= '" + MV_PAR04 + "'" + _cEol
_cQuery += " AND F2_TIPO NOT IN ('D','B')" + _cEol
_cQuery += " AND SF2.D_E_L_E_T_ = ' '
_cQuery += " ORDER BY F2_EMISSAO , F2_TRANSP " + _cEol
_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\ALUGFE01.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TRBGFE",.T.,.T.)

//Abre o alias
dbSelectArea("TRBGFE")

//Posiciona no inicio
TRBGFE->(dbGoTop())

//Conta quantidade de registros
dbEval( {|| _nQtdReg++ }) 

//Tamanho da regua
ProcRegua(_nQtdReg)

//Posiciona no inicio
TRBGFE->(dbGoTop())

//Le cada linha
While TRBGFE->(!Eof())
	
	//Incrementa a regua
	IncProc("Aguarde a Geração da Planilha...")
	
	//Felipe - 10/04/14 - Busca placa do cavalo na Ordem de Embarque	
	_cPlcCav := ""
	If !Empty(TRBGFE->F2_A_OE)
		
		dbSelectArea("ZZC")
		dbSetOrder(1)
		If dbSeek( xFilial("ZZC") + TRBGFE->F2_A_OE )
			_cPlcCav := Alltrim(ZZC->ZZC_A_PLCV)
		EndIf
		
	EndIf

	//Felipe - 09/12/13 - Novas Colunas
	//Felipe - 10/04/14 - Adiciona a placa do cavalo
	//Adriano Guedes 18/09/14 chamado 305158 adiciona Hora
	//Felipe - 25/09/15 - Adiciona tipo de frete
	//Felipe - 07/10/15 - Chamado 332602 - Inclusao da qtde de pallets
	//Felipe - 28/03/16 - Chamado 343980 - Inclusao do nro da ordem de embarque
	//Rciardo Lima - 07/06/16
	//Eduardo Souza - 09/11/17 - Chamado 368361  - Inclusão da origem armazém
	//Adiciona no array
	Aadd(_aItens,{StoD(TRBGFE->F2_EMISSAO) ,TRBGFE->F2_HORA ,TRBGFE->F2_A_PLACA , TRBGFE->F2_A_UFP , _cPlcCav , TRBGFE->A4_COD , Alltrim(TRBGFE->A4_NOME) ,;
	Alltrim(TRBGFE->A4_VIA) , Alltrim(SM0->M0_CIDENT) , SM0->M0_ESTENT , Alltrim(TRBGFE->A1_MUN) , TRBGFE->A1_EST , TRBGFE->F2_DOC , TRBGFE->F2_SERIE ,; 
 	TRBGFE->F2_VALBRUT , TRBGFE->D2_QUANT , TRBGFE->F2_CLIENTE , TRBGFE->F2_LOJA , Alltrim(TRBGFE->A1_NREDUZ) , TRBGFE->D2_COD , Alltrim(TRBGFE->B1_DESC),;
 	TRBGFE->F2_TPFRETE , TRBGFE->F2_VOLUME1 , TRBGFE->F2_A_OE , TRBGFE->X5_DESCRI,fRetOrig(TRBGFE->F2_FILIAL,TRBGFE->F2_DOC,TRBGFE->F2_SERIE) })

	//Proximo Registro
	TRBGFE->(dbSkip())
	
End

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GFE01EXC ³ Autor ³ Felipe Geraldo        ³ Data ³ 13.03.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exporta dados para MSExcel								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GFE01EXC()

//Variaveis locais
Local _aCabec := {}

//Valida se MSExcel esta instalado
If !ApOleClient("MSExcel")
   	MsgAlert("Microsoft Excel não instalado!")
	Return Nil
EndIf
	
//Felipe - 09/12/13 - Novas Colunas
//Felipe - 10/04/14 - Adiciona a placa do cavalo
//Adriano Guedes 18/09/14 chamado 305158 adiciona Hora
//Felipe - 25/09/15 - Adiciona tipo de frete
//Felipe - 07/10/15 - Chamado 332602 - Inclusao da qtde de pallets
//Felipe - 28/03/16 - Chamado 343980 - Inclusao do nro da ordem de embarque
//Ricardo Lima - 07/06/16
//Eduardo Souza - 09/11/17 - chamado 368361 - Inclusão da origem armazem
//Monta o cabecalho
_aCabec := { "DATA SAÍDA" ,"HORA" , "PLACA VEÍCULO" , "UF - PLACA" , "PLACA CAVALO" , "COD. TRANSP." , "TRANSPORTADORA" , "MODAL" , "ORIGEM" , "UF - ORIGEM" ,; 
             "DESTINO" , "UF - DESTINO" , "NOTA FISCAL" , "SERIE NF" , "VALOR NF" , "QUANTIDADE" , "CODIGO CLIENTE" , "LOJA CLIENTE" , "NOME CLIENTE" ,;
             "PRODUTO" , "DESCRIÇÃO" , "TIPO FRETE" , "QTDE PALLETS" , "ORDEM EMBARQUE" , "Natureza da Operação","Armazem" }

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
aAdd(_aRegs,{_cPerg,"01","Da Data"           ,"","","MV_CH1","D",8,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"02","Ate Data"          ,"","","MV_CH2","D",8,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"03","Da Transportadora" ,"","","MV_CH3","C",6,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","SA4","","","","",""})
aAdd(_aRegs,{_cPerg,"04","Ate Transportadora","","","MV_CH4","C",6,0,0,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","SA4","","","","",""})
aAdd(_aRegs,{_cPerg,"05","Do Produto"        ,"","","MV_CH5","C",15,0,0,"G","","MV_PAR05","","","","","","","","","","","","","","","","","","","","","","","","","SB1","","","","",""})
aAdd(_aRegs,{_cPerg,"06","Ate Produto"       ,"","","MV_CH6","C",15,0,0,"G","","MV_PAR06","","","","","","","","","","","","","","","","","","","","","","","","","SB1","","","","",""})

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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ fRetOrig ³ Autor ³ Eduardo Souza     ³ Data ³ 09.11.17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o armazem de origem								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fRetOrig(cFil,cDoc,cSer)
Local cRet := ""
Local cCodArm := POSICIONE("PAH",5,cFil+cDoc+cSer,"PAH_A_ARM")

If !Empty(cCodArm)
	dbSelectArea("SX5")
	dbSetOrder(1)
	if dbSeek(cFil+"Z1"+cCodArm)
		cRet := X5DESCRI()
	EndIf
EndIf
Return(cRet)	