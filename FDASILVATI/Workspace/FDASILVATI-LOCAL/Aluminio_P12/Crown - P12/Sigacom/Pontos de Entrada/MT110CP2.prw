#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ MT110CP2 ³AUTOR: ³ Felipe Geraldo (MRC)  ³DATA: ³ 23/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de entrada que adiciona as colunas Valor Unitario e  ³±±
±±³          ³ Valor Total na tela de aprovacao de SC					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ PROJETO A019/09 - CHAMADO 254830			 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - Aprovacao de Solicitacao de Compras 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto   ³18/04/13³Inclusao dos campos C1_A_TPCP e C1_A_TPTRA    ³±±
±±³               ³        ³Chamado-259985-Projeto TOTVS Colaboracao      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane      ³19/09/13³Nao validar item da SC aprovada               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³03/12/14³Chamado:310660, TRATAMENTO PARA ALTERACAO DE  ³±±
±±³               ³        ³SOLICITACAO DE COMPRA APROVADA.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³15/04/16³Chamado:345398, TRATAMENTO PARA ALTERACAO DE  ³±±
±±³               ³        ³ITEM DE SOLICITACAO DE COMPRA APROVADA.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT110CP2()

//Variaveis Locais
Local _aAreaAtu := GetArea()
Local _aAreaSC1 := SC1->(GetArea())
Local _cNumSC   := SC1->C1_NUM
Local _nQtdRegs := 1
Local aItens    :=  PARAMIXB[1]  
Local oQual     :=  PARAMIXB[2]

//Inclui um campo
aAdd(oQual:AHEADERS,"Valor Unitário")
aAdd(oQual:AHEADERS,"Valor Total")
aAdd(oQual:AHEADERS,"Moeda")
//Alberto - 18/04/13-Inclusao dos campos C1_A_TPCP e C1_A_TPTRA
aAdd(oQual:AHEADERS,"Tipo Compra")
aAdd(oQual:AHEADERS,"Tipo Transporte")

//Adiciona um registro ao campo criado referente as sc`s já confirmadas
dbSelectArea("SC1")
dbSetOrder(1)
dbGoTop()
dbSeek( xFilial("SC1") + _cNumSC )  
While SC1->(!Eof()) .AND. SC1->C1_FILIAL + SC1->C1_NUM == xFilial("SC1") + _cNumSC 
   IF SC1->C1_APROV = "B" .AND. EMPTY(SC1->C1_COTACAO) // RICARDO LIMA - 03/12/14  // RICARDO LIMA - 15/04/16
		aAdd( aItens[_nQtdRegs] , Alltrim(Transform(SC1->C1_VLUNIT , "@E 99,999,999.99")) )
		aAdd( aItens[_nQtdRegs] , Alltrim(Transform(SC1->C1_VLTOT  , "@E 99,999,999.99")) )
		aAdd( aItens[_nQtdRegs] , Iif(SC1->C1_A_MOEDA=="D","Dolar","Real") )
		//Alberto - 18/04/13-Inclusao dos campos C1_A_TPCP e C1_A_TPTRA
		aAdd( aItens[_nQtdRegs] , GetAdvFVal("SX5","X5_DESCRI",XFILIAL("SX5")+"ZS"+SC1->C1_A_TPCP,1,"")) 
		aAdd( aItens[_nQtdRegs] , GetAdvFVal("SX5","X5_DESCRI",XFILIAL("SX5")+"ZT"+SC1->C1_A_TPTRA,1,"")) 
		_nQtdRegs := _nQtdRegs + 1
   Endif	
   		SC1->(dbSkip())   
End

IF _nQtdRegs > 1 // RICARDO LIMA - 03/12/14
	//Aqui é o setarray que tem que fazer para apresentar na tela
	oQual:SetArray(aItens)
	//Alberto - 18/04/13-Inclusao dos campos C1_A_TPCP e C1_A_TPTRA
	oQual:bLine := { || {aItens[oQual:nAT][1],aItens[oQual:nAT][2],aItens[oQual:nAT][3],aItens[oQual:nAT][4],aItens[oQual:nAT][5],aItens[oQual:nAT][6],aItens[oQual:nAT][7],aItens[oQual:nAT][8],aItens[oQual:nAT][9],aItens[oQual:nAT][10],aItens[oQual:nAT][11],aItens[oQual:nAT][12]}}
Endif
//Restaura Areas
RestArea(_aAreaSC1)
RestArea(_aAreaAtu)

Return
