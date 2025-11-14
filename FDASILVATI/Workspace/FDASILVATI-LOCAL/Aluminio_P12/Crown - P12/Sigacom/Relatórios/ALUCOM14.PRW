# INCLUDE "PROTHEUS.CH"
# INCLUDE "TOPCONN.CH"
#Define ENTER CHR(13)+CHR(10)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: | ALUCOM14 ³AUTOR: ³Allan Bonfim           ³DATA: ³ 17/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Gerar relacao em excel com os dados dos pedidos de comrpas ³±±
±±³          ³ nacional                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake.                   ³±±                                        
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - Aluminio                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³CHAMADO³  DATA  ³ ALTERACAO OCORRIDA                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando Avelar|230267 |08/11/11| Removido filtro de moedas            ³±±
±±³Fernando Avelar|234339 |16/12/11| Ajustado indice funçãoGetAdvFVal SD1 ³±±
±±³Luis Alberto   |243546 |10/12/12| Considerar as AE(autorizacao de      ³±±
±±³               |       |        | entrega) na geracao do relatorio,    ³±±
±±³               |       |        | correcao do nome do fornecedor e     ³±±
±±³               |       |        | inclusao de campo novo no relatorio  ³±±
±±³               |       |        | para identificar SC e AE.            ³±±
±±³Claudio Rocha  |266741 |10/04/13| Ajustado indice funçãoGetAdvFVal SD1 ³±±
±±³               |       |        | para trazer os campos NF e Emissao   ³±±
±±³Claudio Rocha  |266741 |16/04/13| Ajustado Query para melhora de per-  ³±±
±±³               |       |        | formance                             ³±±
±±³Fernando Avelar|266741 |10/06/13| Acerto GERAL do relatorio            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo LimaR  ³303755 ³02/09/14³ Mudanca para filtrar data da emissao ³±±
±±³               ³       ³        ³ do pedido de compra e nao da         ³±±
±±³               ³       ³        ³ solicitacao                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³303755 ³06/10/14³ retirado a nota fiscal do relatorio  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³303631 ³29/01/16³ PROJETO A002/14 - UC DE CADASTRO     ³±±
±±³               ³       ³        ³ Utiliza SA2 compartilhado			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function ALUCOM14()
Local _aSays		:= {}
Local _aButtons		:= {}
Local _nOpc			:= 0
Local _nCOI			:= 0
Local _oListBox
Local _lOk			:= .F.
Local _oOk 			:= LoadBitMap( GetResources(), "LBOK")
Local _oNo 			:= LoadBitMap( GetResources(), "LBNO")
Private _cProg		:= FunName()
Private _cTitulo	:= "Pedidos de compras Nacional" + _cProg
Private _cPerg		:= "ALUCOM14X"  //Alterado em 18/06/13
Private _ALC14 		:= GetArea()

//Cria Perguntas no SX1
ValidPerg()

//Carrega Perguntas
Pergunte(_cPerg,.F.)

//Verifica se tem o Excel Instalado
If !ApOleClient("MSExcel")
	ApMsgInfo("Microsoft Excel não instalado! Tente novamente...",FunName())
	Return
EndIf

aAdd(_aSays, " Este programa tem como objetivo gerar planilha Excel, " )
aAdd(_aSays, " com base na validação do operador. " )
aAdd(_aButtons, { 5, .T., { || Pergunte(_cPerg,.T.) }})
aAdd(_aButtons, { 1, .T., { || _nOpc := 1, FechaBatch() }})
aAdd(_aButtons, { 2, .T., { || FechaBatch() }})

FormBatch( "Gerar Planilha", _aSays, _aButtons )

If _nOpc == 1
	Processa({|| ALUCOM14A() },"Processando... Aguarde")
endif
RestArea(_ALC14)
Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: |ALUCOM14A ³AUTOR: ³Alberto                ³DATA: ³ 04/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Funcao auxiliar para processamento da funcao principal     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - Plastico                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³CHAMADO³  DATA  ³ ALTERACAO OCORRIDA 			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               |        |       |                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ALUCOM14A()

//CRIA ARQUIVO ANTENTANDO PARA NOMENCLATURA...
Private _cFileName	:= ALLTRIM(MV_PAR17)
Private _cDirPad	:= "C:\"
Private _cArq		:= " "
Private _aCpos1		:= {"D1_DOC","D1_SERIE","D1_EMISSAO"}
Private _aCpos2		:= {"A2_NREDUZ","A2_TEL"}
Private _aCpoSD1	:= {}
Private _aCpoSA2	:= {}

IF EMPTY(ALLTRIM(_cFileName))
	_cFileName := "ALUCOM14.CSV"
ELSE
	_cFileName := _cFileName + ".CSV"
ENDIF

_cArq := cGetFile(_cDirPad, "Selecione o diretório para salvar o arquivo...",,,,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE)
_cArq += _cFileName
_nArq  	:= FCreate( _cArq )

//Verifica se conseguiu criar arquivo
If _nArq == -1
	ApMsgInfo("Nao conseguiu criar o arquivo! " + _cArq, FunName())
	Return
EndIf

//CRIANDO ARQUIVO TEMPORARIO
//ALTERADO POR - FERNANDO AVELAR CHAMADO 266741 - 10/06/2013 - ACERTO DA QUERY

_cQuery := " SELECT																																															"+ENTER
_cQuery += "  A2_FILIAL, C7_NUMSC, C1_PRODUTO, C1_DESCRI, C1_SOLICIT, C1_CRWUSUL, C1_EMISSAO, C1_DATALIB, C7_NUM, C1_QUANT, C1_QUJE, C1_RESIDUO,															"+ENTER
_cQuery += "  C7_FORNECE, A2_NOME, A2_TEL, C7_EMISSAO, C7_TIPO, C1_QUANT, C1_OBS, C7_QUANT, C7_PRECO, 																								"+ENTER
_cQuery += "  C7_QUJE, C7_RESIDUO, C7_COMPRAD, C7_MOEDA, C7_DATPRF, C7_ITEM, C1_FILIAL, C1_NUM, C7_FILIAL, C7_ENCER, C7_COND												"+ENTER
_cQuery += " FROM "  		+RETSQLNAME("SC1")+ " SC1																																						"+ENTER
_cQuery += " INNER JOIN " 	+RETSQLNAME("SC7")+ " SC7 ON (C7_FILIAL = C1_FILIAL	AND C7_NUMSC = C1_NUM AND C7_ITEMSC = C1_ITEM AND SC7.D_E_L_E_T_ = ' ')	"+ENTER
//_cQuery += " LEFT JOIN " 	+RETSQLNAME("SD1")+ " SD1 ON (C7_FILIAL = D1_FILIAL AND C7_FORNECE = D1_FORNECE AND C7_NUM = D1_PEDIDO AND C7_ITEM = D1_ITEM AND C7_PRODUTO = D1_COD AND SD1.D_E_L_E_T_ = ' ')	"+ENTER   // ricardo lima - 06/10/14
_cQuery += " lEFT JOIN " 	+RETSQLNAME("SA2")+ " SA2 ON (C7_FORNECE = A2_COD AND SA2.D_E_L_E_T_ = ' ')																										"+ENTER
_cQuery += " WHERE C1_FILIAL BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"'																																		"+ENTER
_cQuery += "	AND SC1.D_E_L_E_T_ = ' '																																									"+ENTER
// RICARDO LIMA - 02/09/14
//_cQuery += " 	AND C1_EMISSAO BETWEEN '"+DTOS(MV_PAR01)	+"' AND '"+DTOS(MV_PAR02)	+"'	"+ENTER
_cQuery += "	AND C7_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'
_cQuery += " 	AND C1_NUM     BETWEEN '"+MV_PAR03			+"' AND '"+MV_PAR04			+"'																													"+ENTER
_cQuery += " 	AND C1_FORNECE BETWEEN '"+MV_PAR05			+"' AND '"+MV_PAR06			+"'																													"+ENTER
_cQuery += " 	AND C1_LOJA    BETWEEN '"+MV_PAR07			+"' AND '"+MV_PAR08			+"'																													"+ENTER
_cQuery += " 	AND C1_PRODUTO BETWEEN '"+MV_PAR09			+"' AND '"+MV_PAR10			+"'																													"+ENTER
_cQuery += " 	AND C1_CC      BETWEEN '"+MV_PAR11			+"' AND '"+MV_PAR12			+"'																													"+ENTER
_cQuery += "	AND C1_IMPORT  <>'S'																																										"+ENTER
_cQuery += " ORDER BY C1_FILIAL,C1_NUM,C1_ITEM																																								"+ENTER

MEMOWRITE("ALUCOM14SC1.SQL",_cQuery)

//VERIFICA SE JA EXISTE ALIAS ABERTO OU NAO...
If Select('QUERY') > 0
	QUERY->(DbCloseArea())
EndIf

dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"QUERY", .F., .T.)
DBSELECTAREA("QUERY")

//CABECALHO
_cCOItens := "Pedidos de Compras Nacionais - Período "+DTOC(MV_PAR01)+" a "+DTOC(MV_PAR02)+";"
FWrite(_nArq, _cCOItens + ENTER )
// ricardo lima - 06/10/14
_cCOItens := "Filial;SC;Produto;Descrição;Solicitante;Aprovador;Data Emissão SC;Liberação SC;Pedido;Cód. Fornecedor;Razão Social;Fone Fornecedor;Emissão Pedido;Cond Pgto;Data Lib. Nivl 1;Liberador Niv1;Data Lib Niv2;Liberador Niv2;Qtde Solicitação;Qtde Pedido;Qtde Entregue;Valor Unitário;Moeda;Previsão de Entrega;Comprador;Eliminado Resíduo;Observação da SC;Tipo"
FWrite(_nArq, _cCOItens + ENTER )

DbSelectArea("QUERY")

//Gravando Itens no Arquivo CSV
While QUERY->(!Eof())

	If MV_PAR18 = 2 //Somente pedidos em aberto
		//IF QUERY->C7_ENCER == 'E' .OR. !Empty(QUERY->C7_RESIDUO) .OR. (QUERY->C1_QUANT <= QUERY->C1_QUJE) .OR. !Empty(QUERY->C1_RESIDUO)  //Fernando Avelar 18/06/2013
		IF QUERY->C7_ENCER == 'E' .OR. !Empty(QUERY->C7_RESIDUO) .OR. !Empty(QUERY->C1_RESIDUO)  //Fernando Avelar 18/06/2013
			dbsKip()
			loop
		EndIf
	ElseIf MV_PAR18 = 3 //Pedidos encerrados
		IF QUERY->C7_ENCER <> 'E' .AND. Empty(QUERY->C7_RESIDUO) .AND. (QUERY->C1_QUANT > QUERY->C1_QUJE) .AND. Empty(QUERY->C1_RESIDUO)
			dbsKip()
			loop
		EndIf
	EndIf
	
	IF QUERY->C7_NUM >= ALLTRIM(MV_PAR16) .AND. QUERY->C7_NUM <= ALLTRIM(MV_PAR17)
		IF QUERY->C7_FORNECE >= ALLTRIM(MV_PAR05) .AND. QUERY->C7_FORNECE <= ALLTRIM(MV_PAR06)
			
			_dDtPCNv1:=CTOD("  /  /  ")
			_cLbPCNv1:=" "
			_dDtPCNv2:=CTOD("  /  /  ")
			_cLbPCNv2:=" "
			
			If !EMPTY(QUERY->C7_NUM)
				// Localiza liberacoes
				DbSelectArea("SCR")
				Dbsetorder(4) //CR_NUM+CR_NIVEL
				Dbseek(QUERY->C7_FILIAL+QUERY->C7_NUM)
				While !eof() .and. CR_NUM = QUERY->C7_NUM
					If CR_NIVEL =='01' .and. !EMPTY(CR_LIBAPRO)  //Liberacao nivel 1
						_dDtPCNv1:=CR_DATALIB
						IF PswSeek(CR_USER)
							_aUser:= PswRet(1)
							_cLbPCNv1 := _aUser[1][2]
						ENDIF
					Elseif  CR_NIVEL =='02' .and. !EMPTY(CR_LIBAPRO) //Liberacao nivel 2
						_dDtPCNv2:=CR_DATALIB
						IF PswSeek(CR_USER)
							_aUser:= PswRet(1)
							_cLbPCNv2 := _aUser[1][2]
						ENDIF
					Endif
					dbskip()
				Enddo
			Endif
			
			DbSelectArea("QUERY")
			// ricardo lima - 06/10/14
			_cCOItens := QUERY->("'"+C1_FILIAL+";"+"'"+C1_NUM+";"+"'"+C1_PRODUTO+";"+ALLTRIM(STRTRAN(C1_DESCRI,";"," "))+";"+C1_SOLICIT+";"+C1_CRWUSUL+";")
			_cCOItens += QUERY->(DTOC(STOD(C1_EMISSAO))+";"+DTOC(STOD(C1_DATALIB))+";"+"'"+C7_NUM+";"+"'"+C7_FORNECE+";")
			_cCOItens += QUERY->(ALLTRIM(A2_NOME)+";"+"'"+A2_TEL+";"+DTOC(STOD(C7_EMISSAO))+";"+"'"+C7_COND+";")
			_cCOItens += DTOC(_dDtPCNv1)+";"+_cLbPCNv1+";"+DTOC(_dDtPCNv2)+";"+_cLbPCNv2+";"
			_cCOItens += QUERY->(Transform(C1_QUANT,"@E 999,999,999.99")+";"+Transform(C7_QUANT,"@E 999,999,999.99")+";"+Transform(C7_QUJE,"@E 999,999,999.99")+";")
			_cCOItens += QUERY->(Transform(C7_PRECO,"@E 999,999,999.99")+";"+Transform(C7_MOEDA,"@E 99")+";")	//Fernando Avelar
			_cCOItens += QUERY->(DTOC(STOD(C7_DATPRF))+";")
			_cCOItens += QUERY->(C7_COMPRAD+";"+C7_RESIDUO+";"+ALLTRIM(STRTRAN(C1_OBS,";"," "))+";")
			If C7_TIPO = 1
				_cCOItens += QUERY->("SC"+";")
			Elseif C7_TIPO = 2
				_cCOItens += QUERY->("AE"+";")
			Else
				_cCOItens += QUERY->("  "+";") //ALTERADO POR - FERNANDO AVELAR CHAMADO 266741 - 10/06/2013 - ACERTO DA QUERY
			Endif
			
			FWrite(_nArq, _cCOItens + ENTER )
		EndIf
	EndIF
	dbskip()
EndDo

QUERY->(DbCloseArea())

// ricardo lima - 06/10/14
_cQuery := " SELECT C7_FILIAL,C7_TIPO,C7_ITEM,C3_FILIAL,C3_PRODUTO,C7_DESCRI,C3_NUM,C3_ITEM,C3_QUANT,C3_FORNECE,C3_LOJA,C3_EMISSAO, C3_QUJE, C3_RESIDUO,													"+ENTER
_cQuery += " C3_USER,C3_APROV,C3_CRWDATL,C3_OBS,C7_NUM,C7_NUMSC,C7_ITEMSC,C7_EMISSAO,C7_FORNECE,C7_LOJA,C7_QUANT,C7_PRECO,C7_QUJE, 																			"+ENTER
_cQuery += " C7_RESIDUO,C7_COMPRAD,C7_MOEDA,C7_DATPRF, A2_NOME, A2_TEL, C7_ENCER, C7_COND																			"+ENTER
_cQuery += " FROM "  		+RETSQLNAME("SC3")+ " SC3																																						"+ENTER
_cQuery += " INNER JOIN " 	+RETSQLNAME("SC7")+ " SC7 ON (C7_FILIAL = C3_FILIAL AND C7_NUMSC = C3_NUM AND C7_ITEMSC = C3_ITEM AND SC7.D_E_L_E_T_ <> '*')		"+ENTER
//_cQuery += " LEFT JOIN " 	+RETSQLNAME("SD1")+ " SD1 ON (C7_FILIAL = D1_FILIAL	AND C7_FORNECE = D1_FORNECE	AND C7_NUM = D1_PEDIDO AND C7_ITEM = D1_ITEM AND C7_PRODUTO = D1_COD AND SD1.D_E_L_E_T_ <> '*') "+ENTER  // ricardo lima - 06/10/14
_cQuery += " LEFT JOIN " 	+RETSQLNAME("SA2")+ " SA2 ON (C7_FORNECE = A2_COD AND SA2.D_E_L_E_T_ = ' ') 																									"+ENTER
_cQuery += " WHERE SC3.D_E_L_E_T_ <> '*' " + ENTER
// RICARDO LIMA - 02/09/14
//_cQuery += " AND C3_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' " + ENTER
_cQuery += " AND C7_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' " + ENTER 
_cQuery += " AND C3_NUM     BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' " + ENTER
_cQuery += " AND C3_FORNECE BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' " + ENTER
_cQuery += " AND C3_LOJA    BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' " + ENTER
_cQuery += " AND C3_PRODUTO BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' " + ENTER
_cQuery += " AND C3_CRWCC   BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"' " + ENTER
_cQuery += " AND C3_FILIAL  BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"' " + ENTER
_cQuery += " ORDER BY C3_FILIAL, C3_NUM, C3_ITEM " +ENTER

MEMOWRITE("ALUCOM14SC3.SQL",_cQuery)
//VERIFICA SE JA EXISTE ALIAS ABERTO OU NAO...

If Select('QUERY') > 0
	QUERY->(DbCloseArea())
EndIf

dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"QUERY", .F., .T.)

DbSelectArea("QUERY")

//Gravando Itens no Arquivo CSV
While QUERY->(!Eof())
	
	If MV_PAR18 = 2 //Somente pedidos em aberto
//		IF QUERY->C7_ENCER == 'E' .OR. !Empty(QUERY->C7_RESIDUO) .OR. (QUERY->C3_QUANT <= QUERY->C3_QUJE) .OR. !Empty(QUERY->C3_RESIDUO)  //Fernando Avelar 18/06/2013
		IF QUERY->C7_ENCER == 'E' .OR. !Empty(QUERY->C7_RESIDUO) .OR. !Empty(QUERY->C3_RESIDUO)  //Fernando Avelar 18/06/2013
			dbsKip()
			loop
		EndIf
	ElseIf MV_PAR18 = 3 //Pedidos encerrados
		IF QUERY->C7_ENCER <> 'E' .AND. Empty(QUERY->C7_RESIDUO) .AND. (QUERY->C3_QUANT > QUERY->C3_QUJE) .AND. Empty(QUERY->C3_RESIDUO)
			dbsKip()
			loop
		EndIf
	EndIf
	
	IF QUERY->C7_NUM >= ALLTRIM(MV_PAR16) .AND. QUERY->C7_NUM <= ALLTRIM(MV_PAR17)
		IF QUERY->C7_FORNECE >= ALLTRIM(MV_PAR05) .AND. QUERY->C7_FORNECE <= ALLTRIM(MV_PAR06)
			
			_dDtPCNv1:=CTOD("  /  /  ")
			_cLbPCNv1:=" "
			_dDtPCNv2:=CTOD("  /  /  ")
			_cLbPCNv2:=" "
			
			If !EMPTY(QUERY->C7_NUM)
				// Localiza liberacoes
				DbSelectArea("SCR")
				Dbsetorder(4) //CR_NUM+CR_NIVEL
				Dbseek(QUERY->C7_FILIAL+QUERY->C7_NUM)
				While !eof() .and. CR_NUM = QUERY->C7_NUM
					If CR_NIVEL =='01' .and. !EMPTY(CR_LIBAPRO)  //Liberacao nivel 1
						_dDtPCNv1:=CR_DATALIB
						IF PswSeek(CR_USER)
							_aUser:= PswRet(1)
							_cLbPCNv1 := _aUser[1][2]
						ENDIF
					Elseif  CR_NIVEL =='02' .and. !EMPTY(CR_LIBAPRO) //Liberacao nivel 2
						_dDtPCNv2:=CR_DATALIB
						IF PswSeek(CR_USER)
							_aUser:= PswRet(1)
							_cLbPCNv2 := _aUser[1][2]
						ENDIF
					Endif
					dbskip()
				Enddo
			Endif
			
			DbSelectArea("QUERY")
			// ricardo lima - 06/10/14
			_cCOItens := QUERY->("'"+C3_FILIAL+";"+"'"+C3_NUM+";"+"'"+C3_PRODUTO+";"+ALLTRIM(STRTRAN(C7_DESCRI,";"," "))+";"+Left( USRRETNAME( C3_USER ),15 )+";"+C3_APROV+";")
			_cCOItens += QUERY->(DTOC(STOD(C3_EMISSAO))+";"+DTOC(STOD(C3_CRWDATL))+";"+"'"+C7_NUM+";"+"'"+C7_FORNECE+";")
			_cCOItens += QUERY->(ALLTRIM(A2_NOME)+";"+"'"+A2_TEL+";"+DTOC(STOD(C7_EMISSAO))+";"+"'"+C7_COND+";")			
			_cCOItens += DTOC(_dDtPCNv1)+";"+_cLbPCNv1+";"+DTOC(_dDtPCNv2)+";"+_cLbPCNv2+";"
			_cCOItens += QUERY->(Transform(C3_QUANT,"@E 999,999,999.99")+";"+Transform(C7_QUANT,"@E 999,999,999.99")+";"+Transform(C7_QUJE,"@E 999,999,999.99")+";")
			_cCOItens += QUERY->(Transform(C7_PRECO,"@E 999,999,999.99")+";"+Transform(C7_MOEDA,"@E 99")+";")	//Fernando Avelar
			_cCOItens += QUERY->(DTOC(STOD(C7_DATPRF))+";")
			_cCOItens += QUERY->(C7_COMPRAD+";"+C7_RESIDUO+";"+ALLTRIM(STRTRAN(C3_OBS,";"," "))+";")
			If C7_TIPO = 1
				_cCOItens += QUERY->("SC"+";")
			Elseif C7_TIPO = 2
				_cCOItens += QUERY->("AE"+";")
			Else
				_cCOItens += QUERY->("  "+";") //ALTERADO POR - FERNANDO AVELAR CHAMADO 266741 - 10/06/2013 - ACERTO DA QUERY
			Endif
			
			FWrite(_nArq, _cCOItens + ENTER )
		EndIf
	EndIF
	dbskip()
EndDo

QUERY->(DbCloseArea())

//ABRINDO EXCEL...
IncProc("Abrindo Excel...")
FClose(_nArq)

//Abre o Excel com os dados
oExcel:= MSExcel():New()
oExcel:WorkBooks:Open(_cArq)
oExcel:SetVisible(.T.)
oExcel:Destroy()

Return()

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: | ValidPerg³AUTOR: ³Alberto                ³DATA: ³ 15/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Cria grupo de perguntas no SX1 para compatibilziar com     ³±±
±±³          ³ qualquer ambiente ou versao do sistema.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - Plastico                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               |        ³                                              ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ValidPerg()
Local _sAlias:=Alias()
Local _aRegs := {}
Local _nI,_nJ
dbSelectArea("SX1")
dbSetOrder(1)
_cPerg := PADR(_cPerg,10)

aAdd(_aRegs,{_cPerg,"01","Da Emissão?"		,"","","mv_ch1","D",8,0,0,"G","","MV_PAR01",""	,""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"02","Ate a Emissão?"	    ,"","","mv_ch2","D",8,0,0,"G","","MV_PAR02",""	,""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"03","Da Solicitacao?"   ,"","","mv_ch3","C",6,0,0,"G","","MV_PAR03","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"04","Ate a Solicitacao" ,"","","mv_ch4","C",6,0,0,"G","","MV_PAR04","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"05","Do Fornecedor?"	    ,"","","mv_ch5","C", 6,0,0,"G","","MV_PAR05","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SA2","","","","",""})
aAdd(_aRegs,{_cPerg,"06","Ate o Fornecedor?" ,"","","mv_ch6","C", 6,0,0,"G","","MV_PAR06","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SA2","","","","",""})
aAdd(_aRegs,{_cPerg,"07","Da Loja?"			,"","","mv_ch7","C", 2,0,0,"G","" ,"MV_PAR07","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"08","Ate a Loja?"	    ,"","","mv_ch8","C", 2,0,0,"G","" ,"MV_PAR08","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"09","Do Produto?"	    ,"","","mv_ch9","C", 15,0,0,"G","","MV_PAR09","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SB1","","","","",""})
aAdd(_aRegs,{_cPerg,"10","Até o Produto?"    ,"","","mv_cha","C", 15,0,0,"G","","MV_PAR10","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SB1","","","","",""})
aAdd(_aRegs,{_cPerg,"11","Do Centro de Custo?" ,"","","mv_chb","C", 20,0,0,"G","","MV_PAR11","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","CTT","","","","",""})
aAdd(_aRegs,{_cPerg,"12","Ate o Centro de Custo?","","","mv_chc","C", 20,0,0,"G","","MV_PAR12","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","CTT","","","","",""})
aAdd(_aRegs,{_cPerg,"13","Da Filial?"			,"","","mv_chd","C", 2,0,0,"G","" ,"MV_PAR13","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"14","Ate a Filial?"	    ,"","","mv_che","C", 2,0,0,"G","" ,"MV_PAR14","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"15","Nome do Arquivo?"  ,"","","mv_chf","C", 20,0,0,"G","","MV_PAR15","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"16","Pedido de?     "   ,"","","mv_chg","C",6,0,0,"G","","MV_PAR16","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"17","Pedido ate"        ,"","","mv_chh","C",6,0,0,"G","","MV_PAR17","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"18","Lista quais pedidos?","","","mv_chi","N", 01,0,0,"C","","MV_PAR18","Todos" ,"","","","","Em aberto","","","","","Encerrados","","","","","","","","","","","","","","","","","","",""})

For _nI:=1 to Len(_aRegs)
	If !dbSeek(_cPerg+_aRegs[_nI,2])
		RecLock("SX1",.T.)
		For _nJ:=1 to FCount()
			If _nJ <= Len(_aRegs[_nI])
				FieldPut(_nJ,_aRegs[_nI,_nJ])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(_sAlias)

Return()
