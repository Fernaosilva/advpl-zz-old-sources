#INCLUDE "rwmake.ch"
#Define ENTER CHR(13)+CHR(10)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GFEA0653   º Autor ³ Luis Alberto                     º Data ³  14/03/14  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada para gravar a condicao de pagamento na                  º±±
±±º          ³ integracao fiscal do documento de frete pelo SIGAGFE                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º  ANALISTA  ³ DATA   ³CHAMADO³ DESCRICAO                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRICARDO LIMA³03/09/15³ 330395³ AJUSTE NA QUERY PARA CONSIDERAR FILIAL DA TABELA GVA  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRICARDO LIMA³12/02/16³341218 ³ AJUSTE NA QUERY PARA CONSIDERAR O EMITENTE DO FRETE   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRICARDO LIMA³12/02/17³361474 ³ AJUSTE NA QUERY PARA CONDICAO DE PAGAMENTO            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRICARDO LIMA³09/05/17³363945 ³ AJUSTE NA QUERY PARA CONDICAO DE PAGAMENTO CORRETA    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function GFEA0653


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local _aArea := GetArea()
Local _cCP := ""
If PARAMIXB[1] =3 //- Inclusão/Atualização
	
	_cDoc    := GW3->GW3_NRDF //SF1->F1_DOC
	_cSerie  := GW3->GW3_SERDF //SF1->F1_SERIE
	_cEmitDF := GW3->GW3_EMISDF // RICARDO LIMA - 12/02/16
	
	// RICARDO LIMA - 09/05/17
	_cQuery  := "SELECT GW3_FILIAL,GW3_NRDF,GW3_SERDF,GW3_EMISDF,GW4_NRDC,GW4_SERDC,GW1_NRROM,GWN_CDTPOP,GVA_A_CP,GVA_CDEMIT,GVA_NRTAB "
	_cQuery +="FROM " + RetSqlName("GW3") +" GW3, "+ RetSqlName("GW4") +" GW4, "+ RetSqlName("GW1") +" GW1, "+RetSqlName("GWN") +" GWN, "+RetSqlName("GWF") +" GWF, "+RetSqlName("GVA") +" GVA, "+RetSqlName("GWG") +" GWG "
	_cQuery  += " WHERE GW3_FILIAL = '" + xFilial("GW3") + "'"
	_cQuery  += " AND   GW3_NRDF   = '"+ _cDoc+"'"
	_cQuery  += " AND   GW3_SERDF  = '"+ _cSerie+"'"
	_cQuery  += " AND   GW3_EMISDF = '"+ _cEmitDF+"'"  // RICARDO LIMA - 12/02/16
	_cQuery  += " AND   GW3_FILIAL = GW4_FILIAL "
	_cQuery  += " AND   GW3_NRDF   = GW4_NRDF "
	_cQuery  += " AND   GW3_SERDF  = GW4_SERDF "
	_cQuery  += " AND   GW3_EMISDF = GW4_EMISDF "
	_cQuery  += " AND   GW4_FILIAL = GW1_FILIAL "
	_cQuery  += " AND   GW4_NRDC   = GW1_NRDC "
	_cQuery  += " AND   GW1_FILIAL = GWN_FILIAL "
	_cQuery  += " AND   GW1_NRROM  = GWN_NRROM "
	_cQuery  += " AND   GWN_FILIAL = GWF_FILIAL "
	_cQuery  += " AND   GWN_NRROM  = GWF_NRROM "
	_cQuery  += " AND   GWF_FILIAL = GWG_FILIAL "
	_cQuery  += " AND   GW3_FILIAL = GVA_FILIAL "  // RICARDO LIMA - 03/09/15
	_cQuery  += " AND   GWF_NRCALC = GWG_NRCALC "
	IF SM0->M0_CODIGO ='01'
		_cQuery  += " AND   GWG_FILIAL = GVA_FILIAL "
	Endif
	_cQuery  += " AND   GWG_CDEMIT = GVA_CDEMIT "
	_cQuery  += " AND   GWG_NRTAB  = GVA_NRTAB  "
	_cQuery  += " AND   GW3.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   GW1.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   GWN.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   GWF.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   GVA.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   GWG.D_E_L_E_T_ = ' '"
	
	memowrite("GFEA065CP.SQL",_cQuery)
	
	_cQuery  := ChangeQuery(_cQuery)	
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBGFE", .F., .F. )	
	
	DbSelectArea("TRBGFE")
	Dbgotop()	
	
	// RICARDO LIMA - 09/05/17
	If empty(TRBGFE->GVA_A_CP )			
	
	 If Select("TRBGFE") > 0
 		TRBGFE->(dbCloseArea())
	 EndIf	
	
	_cQuery  := "SELECT GW3_FILIAL,GW3_NRDF,GW3_SERDF,GW3_EMISDF,GW4_NRDC,GW4_SERDC,GW1_NRROM,GWN_CDTPOP,GVA_A_CP,GVA_CDEMIT,GVA_NRTAB "
	_cQuery  +="FROM " + RetSqlName("GW3") +" GW3, "+ RetSqlName("GW4") +" GW4, "+ RetSqlName("GW1") +" GW1, "+RetSqlName("GWN") +" GWN, "+RetSqlName("GWF") +" GWF, "+RetSqlName("GVA") +" GVA "
	_cQuery  += " WHERE GW3_FILIAL = '" + xFilial("GW3") + "'"
	_cQuery  += " AND   GW3_NRDF   = '"+ _cDoc+"'"
	_cQuery  += " AND   GW3_SERDF  = '"+ _cSerie+"'"
	_cQuery  += " AND   GW3_EMISDF = '"+ _cEmitDF+"'"  // RICARDO LIMA - 12/02/16
	
	_cQuery  += " AND GW3_FILIAL = GW4_FILIAL AND GW3_NRDF = GW4_NRDF AND GW3_SERDF = GW4_SERDF AND GW3_EMISDF = GW4_EMISDF "  
	_cQuery  += " AND GW4_FILIAL = GW1_FILIAL AND GW4_NRDC = GW1_NRDC "
	_cQuery  += " AND GW1_FILIAL = GWN_FILIAL AND GW1_NRROM = GWN_NRROM "
	_cQuery  += " AND GWN_FILIAL = GWF_FILIAL AND GWN_NRROM = GWF_NRROM "
	_cQuery  += " AND GWF_FILIAL = GVA_FILIAL AND GWF_TRANSP = GVA_CDEMIT "
	
	_cQuery  += " AND   GW3.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   GW1.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   GWN.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   GWF.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   GVA.D_E_L_E_T_ = ' '"
	_cQuery  += " ORDER BY GVA_NRTAB DESC "
	
	memowrite("GFEA065CP.SQL",_cQuery)
	
	_cQuery  := ChangeQuery(_cQuery)	
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBGFE", .F., .F. )	
	
	DbSelectArea("TRBGFE")
	Dbgotop()
	endif
	//
		
	_cDF   := SUBSTR(TRBGFE->GW3_NRDF,1,9)
	
	If !empty(TRBGFE->GVA_A_CP )
		_cCP := TRBGFE->GVA_A_CP
    Else 
		alert("Erro na geracao do cte " + _cDF + chr(13) +;
		"A condição de pagamento não está preenchida na tabela de frete."  +ENTER+"Entrar em contato com logistica."+ENTER)
	Endif
	DbCloseArea()

	RestArea(_aArea)
Endif
Return(_cCP)