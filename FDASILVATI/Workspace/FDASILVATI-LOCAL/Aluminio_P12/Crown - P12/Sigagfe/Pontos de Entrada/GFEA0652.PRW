#INCLUDE "rwmake.ch"
#Define ENTER CHR(13)+CHR(10)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma    ³GFEA0652   º Autor ³ Luis Alberto                        º Data ³  14/03/14  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao   ³ Ponto de entrada para gravar a TES na integracao fiscal                     º±±
±±º            ³ do documento de frete                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso         ³ AP6 IDE                                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³Chamado³Data    ³ Descricao                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRicardo Lima³361496 ³07/04/17³ ajuste na busca da tes para nota de entrada                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function GFEA0652


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local _aArea := GetArea()
Local _cTes := ""
Local _cEOL    := CHR(13)+CHR(10)

If PARAMIXB[1] =3 //- Inclusão/Atualização
	
	_cDoc    := GW3->GW3_NRDF //SF1->F1_DOC
	_cSerie  := GW3->GW3_SERDF //SF1->F1_SERIE
	_cEmisDF := GW3->GW3_EMISDF //SF1->F1_FORNECE
		
	_cQuery  := "SELECT GW3_FILIAL,GW3_NRDF,GW3_SERDF,GW3_EMISDF,GW4_NRDC,GW4_SERDC,GW1_NRROM,GWN_CDTPOP,GV4_A_PROD,GW4_NRDC,GW4_SERDC,GW3_CDREM,GU3_CDEMIT,GU3_NMEMIT,GU3_IDFED,GU3_CDERP,GU3_CDCERP FROM " + RetSqlName("GW3") +" GW3, "+ RetSqlName("GW4") +" GW4, "+ RetSqlName("GW1") +" GW1, "+RetSqlName("GWN") +" GWN, "+RetSqlName("GV4") +" GV4, "+RetSqlName("GU3") +" GU3 "  +_cEOL
	_cQuery  += " WHERE GW3_FILIAL = '" + xFilial("GW3") + "'" +_cEOL
	_cQuery  += " AND   GW3_NRDF = '"+ _cDoc+"'" +_cEOL
	_cQuery  += " AND   GW3_SERDF = '"+ _cSerie+"'" +_cEOL
	_cQuery  += " AND   GW3_EMISDF = '" + _cEmisDF + "' " +_cEOL
    IF SM0->M0_CODIGO ='01' 
		_cQuery  += " AND   GW3_FILIAL= GU3_FILIAL " +_cEOL
    Endif
	_cQuery  += " AND   GW3_CDREM = GU3_CDEMIT " +_cEOL
	_cQuery  += " AND   GW3_FILIAL= GW4_FILIAL " +_cEOL
	_cQuery  += " AND   GW3_NRDF  = GW4_NRDF " +_cEOL
	_cQuery  += " AND   GW3_SERDF = GW4_SERDF " +_cEOL
	_cQuery  += " AND   GW3_EMISDF= GW4_EMISDF " +_cEOL
	_cQuery  += " AND   GW4_FILIAL= GW1_FILIAL " +_cEOL
	_cQuery  += " AND   GW4_NRDC  = GW1_NRDC " +_cEOL
	_cQuery  += " AND   GW1_FILIAL= GWN_FILIAL " +_cEOL
	_cQuery  += " AND   GW1_NRROM = GWN_NRROM " +_cEOL
	_cQuery  += " AND   GWN_CDTPOP= GV4_CDTPOP " +_cEOL
	_cQuery  += " AND   GW3.D_E_L_E_T_ = ' '" +_cEOL
	_cQuery  += " AND   GW1.D_E_L_E_T_ = ' '" +_cEOL
	_cQuery  += " AND   GWN.D_E_L_E_T_ = ' '" +_cEOL
	_cQuery  += " AND   GV4.D_E_L_E_T_ = ' '" +_cEOL
	_cQuery  += " AND   GW4.D_E_L_E_T_ = ' '" +_cEOL
	_cQuery  += " AND   GU3.D_E_L_E_T_ = ' '" +_cEOL
	
	memowrite("GFEA065TES.SQL",_cQuery)
	
	_cQuery  := ChangeQuery(_cQuery)
	
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBGFE", .F., .F. )
	//	TcSetField("TRBSZR","ZR_DATADE"   ,"D",08,0)
	//	TcSetField("TRBSZR","ZR_DATAATE"  ,"D",08,0)
	
	DbSelectArea("TRBGFE")
	Dbgotop()
	
	
	_cNfOri:= SUBSTR(TRBGFE->GW4_NRDC,1,9)
	_cDF   := SUBSTR(TRBGFE->GW3_NRDF,1,9)
	_cSerOri:=SUBSTR(TRBGFE->GW4_SERDC,1,3)
	_cRemetente:=TRBGFE->GU3_IDFED
	_cFornece:=TRBGFE->GU3_CDERP
	_cLoja:=TRBGFE->GU3_CDCERP
	DbCloseArea()
	
	//Se o remetente for a Crown significa que eh um Ct-e sobre nf-e de saida
	If _cRemetente =  SM0->M0_CGC
		DbSelectArea("SD2")
		Dbsetorder(3)
		If SD2->(dbSeek(xFilial("SD2")+_cNfOri+_cSerOri))
            _cTesMens:=" "
			While !eof() .and. SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE = XFILIAL("SD2")+ _cNfOri+_cSerOri
				SF4->(dbSetOrder(1))
				If SF4->(dbSeek(xFilial("SF4")+SD2->D2_TES))
					If !empty(SF4->F4_A_TESCT)
						_cTes := SF4->F4_A_TESCT
					Endif
					_cTesMens+=SF4->F4_A_TESCT+"/"
				Endif
				SD2->(Dbskip())
			Enddo
            If empty(_cTes)  
				alert("Erro na geracao do cte " + _cDF + chr(13) +;
				"A TES "+_cTesMens +" referente a nota "+_cNfOri+" está com o campo TES Cte em branco."  +ENTER+"Entrar em contato com a área fiscal."+ENTER)
            Endif
		Endif
	Else //se o remetente nao for a Crown eh um cte sobre nota fiscal de entrada
		DbSelectArea("SD1")
		Dbsetorder(1)
		If SD1->(dbSeek(xFilial("SD1")+_cNfOri+_cSerOri+_cFornece+_cLoja))
            _cTesMens:=" "
			While !eof() .and. SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA = XFILIAL("SD1")+ _cNfOri+_cSerOri+_cFornece+_cLoja
				SF4->(dbSetOrder(1))
				If SF4->(dbSeek(xFilial("SF4")+SD1->D1_TES))
					If !empty(SF4->F4_A_TESCT)
						_cTes := SF4->F4_A_TESCT
					Endif
					_cTesMens+=SF4->F4_A_TESCT+"/"
				Endif
				SD1->(Dbskip())
			Enddo
            If empty(_cTes)  
				alert("Erro na geracao do cte " + _cDF + chr(13) +;
				"A TES "+_cTesMens +" referente a nota "+_cNfOri+" está com o campo TES Cte em branco."  +ENTER+"Entrar em contato com a área fiscal."+ENTER)
            Endif
		Endif
	Endif
	RestArea(_aArea)
Endif

Return(_cTes)
