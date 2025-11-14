#include 'totvs.ch'
#include 'protheus.ch'
#include 'parmtype.ch'  
#include 'Topconn.ch'

user function BRYATTP()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BRYATTP   ºAutor  ³FERNNADO SILVA      º Data ³  04/05/19   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ATUALIZAÇÃO DE TABELA DE PREÇO COM BASE NA ULTIMA ENTRADA   º±±
±±º          ³DE COMPRA DEFINIDA PELO PARAMETRO BR_TESCOMP, USANDO UM MARKº±± 
±±º          ³UP E UMA TAXA PADRÃO TAMBÉM É ATUALIZADA TABELA USADA PARA  º±±
±±º          ³MOEDA EXTRANGEIRA DOLLAR E EURO.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Local aAlias 	:= GetArea()                            // Alias posicionado
Local cTabela 	:= FieldGet( fieldpos("DA0_CODTAB"))     // Código da Tabela de Preços
Local cDescr	:= FieldGet( FieldPos("DA0_DESCRI"))		// Descrição Tabela de Preços
Local nCstM1	:= 0 									// Custo da entrada em moeda corrente
Local nCstMe	:= 0 									// Custo da entrada em moeda extrangeira
Local nMkp		:= 0 									// Mark up gravado no parametro customizado, será gravado conforme a moeda da tabela de preços
Local nPrice	:= 0 									// Novo valor tabela de preço
Local nAPrice	:= 0 									// Preço Atual da Tabela
Local dData		:= dDatabase							// Data da Atualização
Local cHora		:= SUBSTR(TIME(), 1, 2)+ SUBSTR(TIME(), 4, 2)+ SUBSTR(TIME(), 7, 2)									
Local cFilial	:= xFilial("DA0")
Local cMnenc	:="Não Encontrada compra para o item preço não será atualizado!"
Local cMDel		:="Data da ultima compra com mais de um ano item DELETADO!"
Local cMrej		:="Atualização rejeitada pelo usuario!"
Local cFile		:= dtos(dDatabase)+cHora+"-"+cTabela+"-"+ ALLTRIM(cDescr)+".txt"
Public nHandle 	:= FCreate(cFile)
Public dEmissao := ''
Public cProd 	:= ""                                   // Código do Produto
Public cMAtu	:="Preço atualizado!"


If nHandle < 0
	MsgAlert("Erro durante criação do arquivo." + CRLF + "É necessario um local para salva o log.")
	MsgAlert("Atualização cancelada.")
Else
	//Abre a Tabela de Itens da Tabela de Preço - DA1
	dBSelectArea("DA1")
	dBsetOrder(3) //Indice de DA1_FILIAL+DA1_CODPRO+DA1_CODTAB+DA1_ITEM
	dBGoTop()
	dBSeek(cFilial+cTabela)
	
FWrite(nHandle,"Atualização de Tabela de Preço Data:" + dToc(dDatabase) + " Tabela: " + cTabela + cDescr + CRLF)
FWrite(nHandle,"|PRODUTO________|INFORMAÇÃO_______________________________________________________|USUARIO_____________|")	
	
			//	|123456789012345 12345678901234567890123456789012345678901234567890123456789012345 12345678901234567890
	While	cTabela = DA1->DA1_CODTAB
	
			cProd 	:= DA1->DA1_CODPRO		
			nAPrice	:= DA1->DA1_PRCVEN
			nCstM1 	:= PEGACST(cProd)
	
		If Empty(dEmissao)
			FWrite(nHandle,"|" + cProd + "|" + cMNenc + space(65-len(cMNenc)) +"|" + cUsername + space(20-LEN(cUsername)) + "|" + CRLF)
		
		Else
			If DateDiffYear( dDatabase , dEmissao )>=1
				RecLock("DA1",.F.)
				DA1->(DbDelete())
				DA1->(MsUnlock())		
				FWrite(nHandle,"|" + cProd + "|" + cMDel + space(65-len(cMDel)) +"|" + cUsername + space(20-LEN(cUsername)) + "|" + CRLF)
			Else	
				IF DA0->DA0_XMOEDA == 0
					nPrice:= nCstM1 * nMkp
				    If nPrice>nAPrice 
				      	GRVPRECO(nPrice,)
				    ElseIF COMPPRC(nPrice,nAPrice) == 6
				    	GRVPRECO(nPrice)
				    EndIF
				    FWrite(nHandle,"|" + cProd + "|" + cMrej + space(65-len(cMrej)) +"|" + cUsername + space(20-LEN(cUsername)) + "|" + CRLF)
				ElseIF DA0->DA0_XMOEDA == 1
					nMkp := BSKMRKP(cProd,DA0->DA0_XMOEDA)				//nMkp := getmv('BR_MKPM01',.F.,0)
					nPrice:= nCstM1 * nMkp
				    If nPrice>nAPrice 
				      	GRVPRECO(nPrice)
				    ElseIF COMPPRC(nPrice,nAPrice) == 6
				    	GRVPRECO(nPrice)
				    EndIF
				    FWrite(nHandle,"|" + cProd + "|" + cMrej + space(65-len(cMrej)) +"|" + cUsername + space(20-LEN(cUsername)) + "|" + CRLF)
				ElseIF DA0->DA0_XMOEDA == 2
					nMkp := BSKMRKP(cProd,DA0->DA0_XMOEDA)				//nMkp := getmv('BR_MKPM02',.F.,0)
					nCstMe := nCstM1 / GetMv('BR_TAXM02',.F.,0)
					nPrice:= nCstMe * nMkp
					If nPrice>nAPrice 
				      	GRVPRECO(nPrice)
				    ElseIF COMPPRC(nPrice,nAPrice) == 6
				    	GRVPRECO(nPrice)
				    EndIF
					FWrite(nHandle,"|" + cProd + "|" + cMrej + space(65-len(cMrej)) +"|" + cUsername + space(20-LEN(cUsername)) + "|" + CRLF)
				ElseIF DA0->DA0_XMOEDA == 3
					nMkp := BSKMRKP(cProd,DA0->DA0_XMOEDA)				//nMkp := getmv('BR_MKPM03',.F.,0)
					nCstMe := nCstM1 / GetMv('BR_TAXM03',.F.,0)
					nPrice:= nCstMe * nMkp
					If nPrice>nAPrice 
				      	GRVPRECO(nPrice)
				    ElseIF COMPPRC(nPrice,nAPrice) == 6
				    	GRVPRECO(nPrice)
				    EndIF
				    FWrite(nHandle,"|" + cProd + "|" + cMrej + space(65-len(cMrej)) +"|" + cUsername + space(20-LEN(cUsername)) + "|" + CRLF)
				ElseIF DA0->DA0_XMOEDA == 4
					nMkp := BSKMRKP(cProd,DA0->DA0_XMOEDA)				//nMkp := getmv('BR_MKPM04',.F.,0)
					nCstMe := nCstM1 / GetMv('BR_TAXM04',.F.,0)
					nPrice:= nCstM1 * nMkp
				    If nPrice>nAPrice 
				      	GRVPRECO(nPrice)
				    ElseIF COMPPRC(nPrice,nAPrice) == 6
				    	GRVPRECO(nPrice)
				    EndIF
				    FWrite(nHandle,"|" + cProd + "|" + cMrej + space(65-len(cMrej)) +"|" + cUsername + space(20-LEN(cUsername)) + "|" + CRLF)
				Else
					MsgAlert("Moeda não cadastrada! Cadastrar os parametros para calculo da tabela.")
				EndIF
					//DBsELECTAREA("DA1")
					//DBSKIP()	
				                     	
			EndIf
				//DBsELECTAREA("DA1")
				//DBSKIP()	
		EndIf
			DBsELECTAREA("DA1")
			DBSKIP()	
	
	End Do
	
	MsgAlert("Tabela de Preços Atualizada!")

Endif
FClose(nHandle)
Return

Static Function PEGACST(_cProd)
/*BEGINDOC                                                         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ8¿
//³ROTINA PARA PEGAR O CUSTO UNITARIO DA ULTIMA³
//³NOTA FISCAL DE ENTRADA.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ8Ù
ENDDOC*/
Local cProd
Local cQuery:= ""
	
	DbSelectArea("SD1")
	DbSetOrder(2)
	
	cQuery :="SELECT SUM(D1_CUSTO / D1_QUANT) AS D1_CSTUNIT, D1_EMISSAO  FROM " + retSqlName("SD1")+ " SD1"
	cQuery +=" WHERE D1_COD = '" + trim(_cProd) + "' AND D1_TES IN (" + trim(GETMV('BR_TESCOMP',.F.,)) + ")"
	cQuery +=" GROUP BY SD1.D1_EMISSAO"
	cQuery +=" ORDER BY"
	cQuery +=" D1_EMISSAO DESC"
	
	cQuery  := ChangeQuery(cQuery)
	DbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TSD1", .F., .F. )
	
	DbSelectArea("TSD1")
	DbGoTop()
	
	nCusto:=TSD1->D1_CSTUNIT
	dEmissao := STOD(TSD1->D1_EMISSAO)
	 
	DbCloseArea("TSD1")
	
Return(nCusto) 

Static Function COMPPRC(_nPrice,_nAPrice)
/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄO¿
//³FUNÇÃO PARA ANALISAR SE O VALOR QUE FOI CALCULADO³
//³É MAIOR OU MENOR QUE O PREÇO ATUAL NA TABELA DE  ³
//³PREÇOS E CASO SEJA MENOR SOLICITAR A INTERAÇÃO   ³
//³DO USUARIO PARA APROVAR A ALTERAÇÃO.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄOÙ
ENDDOC*/

	IF _nPrice<_nAPrice
		lRet:= MessageBox ("O Preço atualizado é menor que o preço cadastrado! Deseja fazer a alteração?","",4)// --> nRet
    End
Return(lRet)

Static Function GRVPRECO(_nPrice,_dData) //Grava o preço de venda atualizado	
/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³FUNÇÃO QUE GRAVA A LATERAÇÃO NA TABELA DE PREÇO      ³
//³COM O VALOR ATUALIZADO E TAMBÉM A DATA DA ATUALIZAÇÃO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/

 
	RecLock("DA1", .F.)		
			DA1->DA1_PRCVEN := _nPrice
			DA1->DA1_XDTATU := DDATABASE	
	MsUnLock() //Confirma e finaliza a operação
	
	FWrite(nHandle,"|" + cProd + "|" + cMatu + space(65-len(cMatu)) +"|" + cUsername + space(20-LEN(cUsername)) + "|" + CRLF)
Return

Static Function BSKMRKP(_cProd,_cXmoeda)
Local _cMrkp := ""
Local _cTipo := ""

_cTipo := Substr(_cProd,1,2)

	Do Case 
	Case _cTipo == "DA" .AND. _cXmoeda == 1
		_cMrkp := getmv('BR_MKPDA1',.F.,0)
	Case _cTipo == "DA" .AND. _cXmoeda == 2
		_cMrkp := getmv('BR_MKPDA2',.F.,0)
	Case _cTipo == "DA" .AND. _cXmoeda == 3
		_cMrkp := getmv('BR_MKPDA3',.F.,0)
	Case _cTipo == "DA" .AND. _cXmoeda == 4
		_cMrkp := getmv('BR_MKPDA4',.F.,0)
	Case _cTipo == "NA" .AND. _cXmoeda == 1
		_cMrkp := getmv('BR_MKPNA1',.F.,0)
	Case _cTipo == "NA" .AND. _cXmoeda == 2
		_cMrkp := getmv('BR_MKPNA2',.F.,0)
	Case _cTipo == "NA" .AND. _cXmoeda == 3
		_cMrkp := getmv('BR_MKPNA3',.F.,0)
	Case _cTipo == "NA" .AND. _cXmoeda == 4
		_cMrkp := getmv('BR_MKPNA4',.F.,0)
	Otherwise
		_cMrkp := 1
	EndCase

Return(_cMrkp)