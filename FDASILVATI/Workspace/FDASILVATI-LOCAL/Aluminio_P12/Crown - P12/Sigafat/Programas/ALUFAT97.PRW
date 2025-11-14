#include "rwmake.ch"
#include "protheus.ch"
#include "tbiconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³  ALUFAT97³AUTOR: ³ Alex Borges           ³DATA: ³ 10/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Programa que gera arquivos xml, danfe, e laudo em uma      ³±±
±±³          ³ pasta Windows para integração com o Portal do cliente.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Faturamento                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alterado por³ Data   ³ Chamado|Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges³23/04/14³295095  ³ Desenvolvimento da rotina              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre (MRC)    ³22/05/17³ A013/17 - Laudo de Qualidade                  ±±
±±³               ³        ³ Impressao Laudo a partir das tabelaso PDF.   ³±±
±±³               ³        ³ ZB4 e ZB5                                    ³±±
±±³               ³        ³ Chamado : 363515                             ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFAT97(oDanfe)

lPrimeira := .T.
cPastaArq := GETMV("CE_ARQPORT")

// Inicio Tratamento para a DANFE
IncProc("Gerando Imagens das DANFE´S...")

// Salva a Danfe em JPG
oDanfe:SaveAllAsJpeg(cPastaArq,850,1105,128)
lPrimeira := .F.


For w:= 1 To Len(aPaginas)
	lInsere  := .T.
	lEnviado := .F.
	// Identifica o cliente
	cPosNF  := Ascan(aArquivos,{|x|Alltrim(x[1])==aPaginas[w][1]})

	If cPosNF > 0
		cCliente := aArquivos[cPosNF][4]
		cLoja    := aArquivos[cPosNF][5]
	EndIf

	nExiste := VldClient(cCliente, cLoja)

	If nExiste <> 0 .AND. !Empty(aArquivos[cPosNF][7])

		cOrigem  := cPastaArq+"_pag"+cValToChar(w)+".jpg"
		cDestino := cPastaArq+aPaginas[w][1]+"P"+cValToChar(aPaginas[w][2])+".jpg"
		// Verifica se o arquivo já foi gerado
		If File ( cDestino )
			// Deleta o arquivo existente na pasta
			If Ferase(cDestino) <> -1

				_cQuery1  := "SELECT PCC_ENVIAD "
				_cQuery1  += "  FROM " + RetSqlName("PCC")
				_cQuery1  += " WHERE PCC_FILIAL = '"+xFilial("PCC")+"' "
				_cQuery1  += "   AND PCC_SERIE  = '"+SUBSTR(aPaginas[w][1],1,2)+"' "
				_cQuery1  += "   AND PCC_NF     = '"+SUBSTR(aPaginas[w][1],4,9)+"' "
				_cQuery1  += "   AND PCC_CLIENT = '"+cCliente+"' "
				_cQuery1  += "   AND PCC_LOJA   = '"+cLoja+"' "
				_cQuery1  += "   AND PCC_TIPO   = '2'"
				_cQuery1  += "   AND PCC_ARQUIV = '"+cDestino+"' "
				_cQuery1  += "   AND D_E_L_E_T_ = ''"

				_cQuery1  := ChangeQuery(_cQuery1)
				DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery1), "TEMP1", .F., .F. )
				DbSelectArea("TEMP1")
				Do While !Eof()
			    	If TEMP1->PCC_ENVIAD = "N"
						lInsere := .F.
					Else
						// Deleta o arquivo existente
						Ferase(cOrigem)
						lInsere := .F.
						lEnviado := .T.
					EndiF
			    	TEMP1->(dbSkip())
				EndDo
				// Altera o nome do arquivo
				Frename (cOrigem  , cDestino )
				TEMP1->(dbCloseArea())
			EndIf
		Else
			// Altera o nome do arquivo
			Frename (cOrigem  , cDestino )

			lExis := 0
			_cQuery2  := "SELECT PCC_ENVIAD "
			_cQuery2  += "  FROM " + RetSqlName("PCC")
			_cQuery2  += " WHERE PCC_FILIAL = '"+xFilial("PCC")+"' "
			_cQuery2  += "   AND PCC_SERIE  = '"+SUBSTR(aPaginas[w][1],1,2)+"' "
	    	_cQuery2  += "   AND PCC_NF     = '"+SUBSTR(aPaginas[w][1],4,9)+"' "
	    	_cQuery2  += "   AND PCC_CLIENT = '"+cCliente+"' "
	    	_cQuery2  += "   AND PCC_LOJA   = '"+cLoja+"' "
	   		_cQuery2  += "   AND PCC_TIPO   = '2'"
   			_cQuery2  += "   AND PCC_ARQUIV = '"+cDestino+"' "
   			_cQuery2  += "   AND D_E_L_E_T_ = ''"

			_cQuery2  := ChangeQuery(_cQuery2)
			DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery2), "TEMP2", .F., .F. )
			DbSelectArea("TEMP2")
			Do While !Eof()
				If TEMP2->PCC_ENVIAD = 'S'
					Ferase(cDestino)
					lEnviado := .T.
				EndIf
				lInsere := .F.
				TEMP2->(dbSkip())
			EndDo
			TEMP2->(dbCloseArea())
		EndIf

   		// Insere na tabela de Interface
		If lInsere
			RecLock("PCC",.T.)
			PCC_FILIAL := xFilial("PCC")
		    PCC_ID     := GETMV("CE_SEQID")+1
		    PutMv("CE_SEQID",PCC_ID)
		    PCC_SERIE  := SUBSTR(aPaginas[w][1],1,2)
		    PCC_NF     := SUBSTR(aPaginas[w][1],4,9)
		    PCC_PRODUT := aArquivos[cPosNF][7]
		    PCC_DESC   := Alltrim(Posicione("SB1",1,xFilial("SB1")+aArquivos[cPosNF][7],"B1_DESC"))
		    PCC_QTD    := aArquivos[cPosNF][8]
		    PCC_EMISSA := aArquivos[cPosNF][6]
		    PCC_CLIENT := aArquivos[cPosNF][4]
		    PCC_LOJA   := aArquivos[cPosNF][5]
		    PCC_TIPO   := "2"
		    PCC_ARQUIV := cDestino
		    PCC_ENVIAD := "N"
			MsUnlock()

		EndIf
	EndIf
	// Deleta o arquivo Que ficaram fora da regra de DANFE
	Ferase(cPastaArq+"_pag"+cValToChar(w)+".jpg")
	IncProc("Gerando arquivos das DANFE´S...")
Next w

// Fim tratamento da DANFE

// Inicio tratamento do XML

For i:= 1 to Len(aArquivos)
	IncProc("Gerando arquivos XML´S...")
	nExiste := VldClient(aArquivos[i][4], aArquivos[i][5])

	If nExiste <> 0 .AND. !Empty(aArquivos[i][7])

		lInsere := .T.
		cArqXml := cPastaArq+aArquivos[i][1]+".xml"
		// Verifica se o arquivo já foi gerado
		If File ( cArqXml )
			// Deleta o arquivo existente na pasta
			Ferase(cArqXml)
		EndIf

		// Grava o XML
		Memowrite(cArqXml,aArquivos[i][2])

		_cQuery2  := "SELECT PCC_ENVIAD "
		_cQuery2  += "  FROM " + RetSqlName("PCC")
		_cQuery2  += " WHERE PCC_FILIAL = '"+xFilial("PCC")+"' "
		_cQuery2  += "   AND PCC_SERIE  = '"+SUBSTR(aArquivos[i][1],1,2)+"' "
    	_cQuery2  += "   AND PCC_NF     = '"+SUBSTR(aArquivos[i][1],4,9)+"' "
    	_cQuery2  += "   AND PCC_CLIENT = '"+aArquivos[i][4]+"' "
    	_cQuery2  += "   AND PCC_LOJA   = '"+aArquivos[i][5]+"' "
   		_cQuery2  += "   AND PCC_TIPO   = '1'"
		_cQuery2  += "   AND PCC_ARQUIV = '"+cArqXml+"' "
   		_cQuery2  += "   AND D_E_L_E_T_ = ''"

		_cQuery2  := ChangeQuery(_cQuery2)
		DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery2), "TEMP2", .F., .F. )
		DbSelectArea("TEMP2")
		Do While !Eof()
			If TEMP2->PCC_ENVIAD = "S"
				// Deleta o arquivo existente na pasta
				Ferase(cArqXml)
			EndIf
			lInsere := .F.
			TEMP2->(dbSkip())
		EndDo
		TEMP2->(dbCloseArea())

		// Insere na tabela de Interface
		If lInsere
			Memowrite(cArqXml,aArquivos[i][2])
			dbSelectArea("PCC")
			RecLock("PCC",.T.)
		    PCC_FILIAL := xFilial("PCC")
		    PCC_ID     := GETMV("CE_SEQID")+1
		    PutMv("CE_SEQID",PCC_ID)
		    PCC_SERIE  := SUBSTR(aArquivos[i][1],1,2)
		    PCC_NF     := SUBSTR(aArquivos[i][1],4,9)
		    PCC_PRODUT := aArquivos[i][7]
		    PCC_DESC   := Alltrim(Posicione("SB1",1,xFilial("SB1")+aArquivos[i][7],"B1_DESC"))
		    PCC_QTD    := aArquivos[I][8]
		    PCC_EMISSA := aArquivos[i][6]
		    PCC_CLIENT := aArquivos[i][4]
		    PCC_LOJA   := aArquivos[i][5]
		    PCC_TIPO   := "1"
		    PCC_ARQUIV := cArqXml
		    PCC_ENVIAD := "N"
			MsUnlock()
		EndIF
	EndIf
Next i

// Fim tratamento do XML

//Inicio tratamento dos Laudos

For y:= 1 To LEN( aArqLaudos )

	//Andre (MRC) 22/05/17
	//	Chamado..: 363515
	//	Descric..: Verificando se array aArqLaudos foi preenchido com dados da filial+nota+serie para não imprimir caso
	//             tenha originado das tabelas ZB4 e ZB5. Pesquisado atraves dos dois primeiros caracteres da matriz
	If !Substr( aArqLaudos[ y ][ 1 ] , 01, 02) $ "01|02|04|05|06"

		IncProc("Gerando arquivos dos Laudos...")
		// Identifica o cliente
	   	cPosNF  := Ascan(aArquivos,{|x|Alltrim(x[1])==aArqLaudos[y][1]})

		If cPosNF > 0
			cCliente := aArquivos[cPosNF][4]
			cLoja    := aArquivos[cPosNF][5]
		EndIf

		nExiste   := VldClient(aArqLaudos[y][2], aArqLaudos[y][3])
	    cArqLaudo := cPastaArq+aArqLaudos[y][1]+"_"+RETFILENAME(substr(aArqLaudos[y][5],16,len(aArqLaudos[y][5])))+'.pdf'
		If nExiste <> 0 .AND. !Empty(aArqLaudos[y][4])
			lInsere :=.T.
			If File ( cArqLaudo)
				// Deleta o arquivo existente na pasta
				Ferase(cArqLaudo)
			EndIf

			AvCpyFile(aArqLaudos[y][5],cArqLaudo,.T.)

			_cQuery3  := "SELECT PCC_ENVIAD "
			_cQuery3  += "  FROM " + RetSqlName("PCC")
			_cQuery3  += " WHERE PCC_FILIAL = '"+xFilial("PCC")+"' "
			_cQuery3  += "   AND PCC_SERIE  = '"+SUBSTR(aArqLaudos[y][1],1,2)+"' "
		    _cQuery3  += "   AND PCC_NF     = '"+SUBSTR(aArqLaudos[y][1],4,9)+"' "
		    _cQuery3  += "   AND PCC_CLIENT = '"+aArqLaudos[y][2]+"' "
		    _cQuery3  += "   AND PCC_LOJA   = '"+aArqLaudos[y][3]+"' "
		   	_cQuery3  += "   AND PCC_TIPO   = '3'"
		   	_cQuery3  += "   AND PCC_ARQUIV = '"+cArqLaudo+"' "
		   	_cQuery3  += "   AND D_E_L_E_T_ = ''"

			_cQuery3  := ChangeQuery(_cQuery3)
			DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery3), "TEMP3", .F., .F. )
			DbSelectArea("TEMP3")
			Do While !Eof()
				If TEMP3->PCC_ENVIAD = "S"
					// Deleta o arquivo existente na pasta
					Ferase(cArqLaudo)
				EndIf
				lInsere := .F.
				TEMP3->(dbSkip())
			EndDo
			TEMP3->(dbCloseArea())

			// Insere na tabela de Interface
			If lInsere
				dbSelectArea("PCC")
				RecLock("PCC",.T.)
			    PCC_FILIAL := xFilial("PCC")
				PCC_ID     := GETMV("CE_SEQID")+1
			    PutMv("CE_SEQID",PCC_ID)
			    PCC_SERIE  := SUBSTR(aArqLaudos[y][1],1,2)
			    PCC_NF     := SUBSTR(aArqLaudos[y][1],4,9)
			    PCC_PRODUT := aArqLaudos[y][4]
			    PCC_DESC   := Alltrim(Posicione("SB1",1,xFilial("SB1")+aArqLaudos[y][4],"B1_DESC"))
			    PCC_QTD    := aArquivos[cPosNF][8]
			    PCC_EMISSA := aArquivos[cPosNF][6]
			    PCC_CLIENT := aArqLaudos[y][2]
			    PCC_LOJA   := aArqLaudos[y][3]
			    PCC_TIPO   := "3"
			    PCC_ARQUIV := cArqLaudo
			    PCC_ENVIAD := "N"
				MsUnlock()
			EndIF
		EndIf
	Else

		lInsere		:= .T.
		Posicione("SF2", 1, aArqLaudos[ y ][1], "F2_DOC" )
		Posicione("SD2", 3, SF2->F2_FILIAL + SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_CLIENTE + SF2->F2_LOJA + ZB4->ZB4_CODPRO, "D2_COD" )
		cArqLaudo	:= GetMV("CE_ARQPORT") + SF2->F2_SERIE + SF2->F2_DOC + SD2->D2_COD + DTOS( SF2->F2_EMISSAO )

		//Atualizando tabela do portal do cliente
		_cQuery3  := "SELECT PCC_ENVIAD "
		_cQuery3  += "  FROM " + RetSqlName("PCC")
		_cQuery3  += " WHERE PCC_FILIAL = '" + xFilial("PCC") + "' "
		_cQuery3  += "   AND PCC_SERIE  = '" + SD2->D2_SERIE + "' "
	    _cQuery3  += "   AND PCC_NF     = '" + SD2->D2_DOC + "' "
	    _cQuery3  += "   AND PCC_CLIENT = '" + SD2->D2_CLIENTE + "' "
	    _cQuery3  += "   AND PCC_LOJA   = '" + SD2->D2_LOJA + "' "
	   	_cQuery3  += "   AND PCC_TIPO   = '3'"
	   	_cQuery3  += "   AND PCC_ARQUIV = '" + cArqLaudo + "' "
	   	_cQuery3  += "   AND D_E_L_E_T_ = ''"

		_cQuery3  := ChangeQuery(_cQuery3)
		DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery3), "TEMP3", .F., .F. )
		DbSelectArea("TEMP3")
		Do While !Eof()
			If TEMP3->PCC_ENVIAD = "S"
				// Deleta o arquivo existente na pasta
				Ferase(cArqLaudo)
			EndIf
			lInsere := .F.
			TEMP3->(dbSkip())
		EndDo
		TEMP3->(dbCloseArea())

		// Insere na tabela de Interface
		If lInsere
			dbSelectArea("PCC")
			RecLock("PCC",.T.)
		    PCC_FILIAL := xFilial("PCC")
			PCC_ID     := GETMV("CE_SEQID")+1
		    PutMv("CE_SEQID",PCC_ID)
		    PCC_SERIE  := SD2->D2_SERIE
		    PCC_NF     := SD2->D2_DOC
		    PCC_PRODUT := SD2->D2_COD
		    PCC_DESC   := Alltrim(Posicione("SB1",1,xFilial("SB1") + SD2->D2_COD, "B1_DESC") )
		    PCC_QTD    := SD2->D2_QUANT
		    PCC_EMISSA := SD2->D2_EMISSAO
		    PCC_CLIENT := SD2->D2_CLIENTE
		    PCC_LOJA   := SD2->D2_LOJA
		    PCC_TIPO   := "3"
		    PCC_ARQUIV := cArqLaudo
		    PCC_ENVIAD := "N"
			MsUnlock()
		EndIF
	Endif

Next y
//Fim Tratamento dos Laudos

Return



//*****************************************//
Static Function VldClient(cCliente, cLoja)

nRet := 0

_cQuery  := "SELECT DISTINCT 1 EXISTE FROM " + RetSqlName("AI4")
_cQuery  += " WHERE AI4_FILIAL = '" + xFilial("AI4") + "'"
_cQuery  += " AND   AI4_CODCLI  = '"+cCliente+"'"
_cQuery  += " AND   AI4_LOJCLI  = '"+cLoja+"'
_cQuery  += " AND   D_E_L_E_T_ = ' '"
_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "CLI", .F., .F. )
nExiste := 0
DbSelectArea("CLI")
Do While !Eof()
   	nRet := CLI->EXISTE
   	CLI->(dbSkip())
EndDo
CLI->(dbCloseArea())

Return nRet
