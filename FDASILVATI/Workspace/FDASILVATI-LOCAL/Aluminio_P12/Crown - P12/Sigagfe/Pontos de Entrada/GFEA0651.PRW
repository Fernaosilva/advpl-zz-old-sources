#INCLUDE "rwmake.ch"
#Define ENTER CHR(13)+CHR(10)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GFEA0651   º Autor ³ Luis Alberto       º Data ³  14/03/14  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada para gravar o produto na integracao fiscalº±±
±±º          ³ do documento de frete                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function GFEA0651()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//
// PARAMIXB[1]: 3 - Inclusão/Atualização ,5 - Exclusão/Desatualização

Local _aArea := GetArea()
Local _cProduto := ""
Local _cEOL    := CHR(13)+CHR(10)


If PARAMIXB[1] =3 //- Inclusão/Atualização
	_cDoc   := GW3->GW3_NRDF //SF1->F1_DOC
	_cSerie := GW3->GW3_SERDF //SF1->F1_SERIE
	//		_cFornece:= _cFor //SF1->F1_FORNECE
	
	
	_cQuery  := "SELECT GW3_FILIAL,GW3_NRDF,GW3_SERDF,GW3_EMISDF,GW4_NRDC,GW4_SERDC,GW1_NRROM,GWN_CDTPOP,GV4_A_PROD FROM " + RetSqlName("GW3") +" GW3, "+ RetSqlName("GW4") +" GW4, "+ RetSqlName("GW1") +" GW1, "+RetSqlName("GWN") +" GWN, "+RetSqlName("GV4") +" GV4 "+_cEOL
	_cQuery  += " WHERE GW3_FILIAL = '" + xFilial("GW3") + "'"+_cEOL
	_cQuery  += " AND   GW3_NRDF= '"+ _cDoc+"'"+_cEOL
	_cQuery  += " AND   GW3_SERDF= '"+ _cSerie+"'"+_cEOL
	_cQuery  += " AND   GW3_FILIAL= GW4_FILIAL "+_cEOL
	_cQuery  += " AND   GW3_NRDF  = GW4_NRDF "+_cEOL
	_cQuery  += " AND   GW3_SERDF = GW4_SERDF "+_cEOL
	_cQuery  += " AND   GW3_EMISDF= GW4_EMISDF "+_cEOL
	_cQuery  += " AND   GW4_FILIAL= GW1_FILIAL "+_cEOL
	_cQuery  += " AND   GW4_NRDC  = GW1_NRDC "+_cEOL
	_cQuery  += " AND   GW1_FILIAL= GWN_FILIAL "+_cEOL
	_cQuery  += " AND   GW1_NRROM = GWN_NRROM "+_cEOL
	_cQuery  += " AND   GWN_CDTPOP= GV4_CDTPOP "+_cEOL
	_cQuery  += " AND   GW3.D_E_L_E_T_ = ' '"+_cEOL
	_cQuery  += " AND   GW1.D_E_L_E_T_ = ' '"+_cEOL
	_cQuery  += " AND   GWN.D_E_L_E_T_ = ' '"+_cEOL
	_cQuery  += " AND   GV4.D_E_L_E_T_ = ' '"+_cEOL
	
	memowrite("GFEA065PRDF.SQL",_cQuery)
	
	_cQuery  := ChangeQuery(_cQuery)
	
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBGFE", .F., .F. )
	//	TcSetField("TRBSZR","ZR_DATADE"   ,"D",08,0)
	//	TcSetField("TRBSZR","ZR_DATAATE"  ,"D",08,0)
	
	DbSelectArea("TRBGFE")
	Dbgotop()
	
	_cDF   := SUBSTR(TRBGFE->GW3_NRDF,1,9)
	If !empty(TRBGFE->GV4_A_PROD )
		_cProduto := TRBGFE->GV4_A_PROD
    Else
		alert("Erro na geracao do cte " + _cDF + chr(13) +;
		" O codigo do produto não está preenchido na tabela de tipo de operação."  +ENTER+"Entrar em contato com logistica."+ENTER)
	Endif
	DbCloseArea()
	
	RestArea(_aArea)
Endif
Return(_cProduto)
