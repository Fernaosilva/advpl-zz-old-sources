
#include 'protheus.ch'
#include 'parmtype.ch'

user function BRYATTP()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBRYATTP   บAutor  ณFERNNADO SILVA      บ Data ณ  04/05/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณATUALIZAวรO DE TABELA DE PREวO COM BASE NA ULTIMA ENTRADA   บฑฑ
ฑฑบ          ณDE COMPRA DEFINIDA PELO PARAMETRO BR_TESCOMP, USANDO UM MARKบฑฑ 
ฑฑบ          ณUP E UMA TAXA PADRรO TAMBษM ษ ATUALIZADA TABELA USADA PARA  บฑฑ
ฑฑบ          ณMOEDA EXTRANGEIRA DOLLAR E EURO.                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Local aAlias 	:= GetArea()                            // Alias posicionado
Local cTabela 	:=fieldGet( fieldpos("DA0_CODTAB"))     // C๓digo da Tabela de Pre็os
Local cProd 	:= ""                                   // C๓digo do Produto
Local nCstM1	:= 0 									// Custo da entrada em moeda corrente
Local nCstMe	:= 0 									// Custo da entrada em moeda extrangeira
Local nMkp		:= 0 									// Mark up gravado no parametro customizado, serแ gravado conforme a moeda da tabela de pre็os
Local nPrice	:= 0 									// Novo valor tabela de pre็o
Local nAPrice	:= 0 									// Pre็o Atual da Tabela
Local dData		:= dDatabase							// Data da Atualiza็ใo									
Public dEmissao := ''


//Abre a Tabela de Itens da Tabela de Pre็o - DA1
dBSelectArea("DA1")
dBsetOrder(3) //Indice de DA1_FILIAL+DA1_CODPRO+DA1_CODTAB+DA1_ITEM
dBGoTop()
dBSeek(cFilial+cTabela)

While	cTabela = DA1->DA1_CODTAB

		cProd 	:= DA1->DA1_CODPRO		
		nAPrice	:= DA1->DA1_PRCVEN
		nCstM1 	:= PEGACST(cProd)

	If Empty(dEmissao)
		MsgAlert("Nใo Encontrada compra para o item:" + cProd + chr(13) + "Seu pre็o nใo serแ atualizado!")
	Else
		If DateDiffYear( dDatabase , dEmissao )>=1
			RecLock("DA1",.F.)
			DA1->(DbDelete())
			DA1->(MsUnlock())		
		Else	
			IF DA0->DA0_XMOEDA == 0
				nPrice:= nCstM1 * nMkp
			    If nPrice>nAPrice 
			      	GRVPRECO(nPrice,)
			    ElseIF COMPPRC(nPrice,nAPrice) == 6
			    	GRVPRECO(nPrice)
			    EndIF
			    
			ElseIF DA0->DA0_XMOEDA == 1
				nMkp := getmv('BR_MKPM01',.F.,0)
				nPrice:= nCstM1 * nMkp
			    If nPrice>nAPrice 
			      	GRVPRECO(nPrice)
			    ElseIF COMPPRC(nPrice,nAPrice) == 6
			    	GRVPRECO(nPrice)
			    EndIF
			    
			ElseIF DA0->DA0_XMOEDA == 2
				nMkp := getmv('BR_MKPM02',.F.,0)
				nCstMe := nCstM1 / GetMv('BR_TAXM02',.F.,0)
				nPrice:= nCstMe * nMkp
				If nPrice>nAPrice 
			      	GRVPRECO(nPrice)
			    ElseIF COMPPRC(nPrice,nAPrice) == 6
			    	GRVPRECO(nPrice)
			    EndIF
			
			ElseIF DA0->DA0_XMOEDA == 3
				nMkp := getmv('BR_MKPM03',.F.,0)
				nCstMe := nCstM1 / GetMv('BR_TAXM03',.F.,0)
				nPrice:= nCstMe * nMkp
				If nPrice>nAPrice 
			      	GRVPRECO(nPrice)
			    ElseIF COMPPRC(nPrice,nAPrice) == 6
			    	GRVPRECO(nPrice)
			    EndIF
			    
			ElseIF DA0->DA0_XMOEDA == 4
				nMkp := getmv('BR_MKPM04',.F.,0)
				nPrice:= nCstM1 * nMkp
			    If nPrice>nAPrice 
			      	GRVPRECO(nPrice)
			    ElseIF COMPPRC(nPrice,nAPrice) == 6
			    	GRVPRECO(nPrice)
			    EndIF
			Else
				MsgAlert("Moeda nใo cadastrada! Cadastrar os parametros para calculo da tabela.")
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

MsgAlert("Tabela de Pre็os Atualizada!")


Return

Static Function PEGACST(_cProd)
/*BEGINDOC
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ8ฟ
//ณROTINA PARA PEGAR O CUSTO UNITARIO DA ULTIMAณ
//ณNOTA FISCAL DE ENTRADA.                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ8ู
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
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤOฟ
//ณFUNวรO PARA ANALISAR SE O VALOR QUE FOI CALCULADOณ
//ณษ MAIOR OU MENOR QUE O PREวO ATUAL NA TABELA DE  ณ
//ณPREวOS E CASO SEJA MENOR SOLICITAR A INTERAวรO   ณ
//ณDO USUARIO PARA APROVAR A ALTERAวรO.             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤOู
ENDDOC*/

	IF _nPrice<_nAPrice
		lRet:= MessageBox ("O Pre็o atualizado ้ menor que o pre็o cadastrado! Deseja fazer a altera็ใo?","",4)// --> nRet
    End
Return(lRet)

Static Function GRVPRECO(_nPrice,_dData) //Grava o pre็o de venda atualizado	
/*BEGINDOC
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFUNวรO QUE GRAVA A LATERAวรO NA TABELA DE PREวO      ณ
//ณCOM O VALOR ATUALIZADO E TAMBษM A DATA DA ATUALIZAวรOณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ENDDOC*/

 
	RecLock("DA1", .F.)		
			DA1->DA1_PRCVEN := _nPrice
			DA1->DA1_XDTATU := DDATABASE	
	MsUnLock() //Confirma e finaliza a opera็ใo

Return