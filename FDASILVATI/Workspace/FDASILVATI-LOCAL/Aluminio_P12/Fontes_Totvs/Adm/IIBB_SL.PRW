#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IIBBSL_CONºAutor  ³Microsiga           ºFecha ³ 29/10/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria arquivo temporario com os dados sobre os fornecedores º±±
±±º          ³ para geracao do arquivo para importacao pelo aplicativo    º±±
±±º          ³ "Agentes de retencion de ingresos brutos"                  º±±
±±º          ³ San Luis - Argentina                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function IIBBSL_CON(lGerar)
Local cArqIBC	:= ""
Local cQuery	:= ""
Local cAliasSA2	:= ""
Local cClasseIB	:= ""
Local cFilSFH	:= ""
Local cFilSA2	:= ""
Local aEstru	:= {}
Local aArea		:= {}
Local aAreaSFH	:= {}
Local aAreaSA2	:= {}

Default lGerar	:= .T.

aArea := GetArea()

If Select("IBC") > 1
	IBC->(DbCLoseArea())
Endif
Aadd(aEstru, {"CUIT"		,"C",TamSX3("A2_CGC")[1],0})		//cuit
Aadd(aEstru, {"RSOCIAL" 	,"C",TamSX3("A2_NOME")[1],0})		//razao social
Aadd(aEstru, {"TIPOIIBB"	,"C",TamSX3("FH_TIPO")[1],0})		//classe de iibb
Aadd(aEstru, {"IIBB"		,"C",TamSX3("A2_NROIB")[1],0})		//codigo de registro ib
Aadd(aEstru, {"DOMICILIO"	,"C",TamSX3("A2_END")[1],0})		//endereco
Aadd(aEstru, {"LOCALIDAD"	,"C",TamSX3("A2_BAIRRO")[1],0})		//bairro
Aadd(aEstru, {"CODPOSTAL"	,"C",TamSX3("A2_CEP")[1],0})		//CEP
Aadd(aEstru, {"PROVINCIA"	,"C",TamSX3("X5_DESCSPA")[1],0})	//estado
cArqIBC := CriaTrab(aEstru)
DbUseArea(.T.,,cArqIBC,"IBC",.F.,.F.)
/**/
If lGerar
	cQuery := ""
	DbSelectArea("SA2")
	cFilSA2 := xFilial("SA2")
	aAreaSA2 := GetArea()
	DbSetOrder(2)		//ordenado por razao social, para que o temporario ja sai ordenado
	DbSelectArea("SFH")
	cFilSFH := xFilial("SFH")
	aAreaSFH := GetArea()
	SFH->(DbSetOrder(1)) 
	#IFDEF TOP
		cQuery := "select A2_FILIAL,A2_COD,A2_LOJA,A2_CGC,A2_NOME,A2_NROIB,A2_END,A2_BAIRRO,A2_CEP,A2_EST"
		cQuery += " from " + RetSqlName("SA2") + " SA2"
		cQuery += " where A2_FILIAL = '" + xFilial("SA2") + "'"
		cQuery += " and SA2.D_E_L_E_T_ = ''"
		cQuery += " order by A2_NOME
		cAliasSA2 := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSA2,.T.,.T.)
		DbSelectArea(cAliasSA2)
		(cAliasSA2)->(DbGoTop())
	#ELSE
		cAliasSA2 := "SA2"
		SA2->(DbSeek(cFilSA2))
	#ENDIF
	While !((cAliasSA2)->(Eof())) .And. (cAliasSA2)->A2_FILIAL == cFIlSA2
		cClasseIB := " "
		If SFH->(DbSeek(cFilSFH + (cAliasSA2)->A2_COD + (cAliasSA2)->A2_LOJA + "IBR" + "SL"))
			cClasseIB := SFH->FH_TIPO
		Endif
		SX5->(DbSeek(xFilial("SX5") + PaDr("12",TamSX3("X5_TABELA")[1]) + (cAliasSA2)->A2_EST))
		RecLock("IBC",.T.)
		Replace IBC->CUIT		With (cAliasSA2)->A2_CGC
		Replace IBC->RSOCIAL	With (cAliasSA2)->A2_NOME
		Replace IBC->TIPOIIBB	With cClasseIB
		Replace IBC->IIBB		With (cAliasSA2)->A2_NROIB
		Replace IBC->DOMICILIO	With (cAliasSA2)->A2_END
		Replace IBC->LOCALIDAD	With (cAliasSA2)->A2_BAIRRO
		Replace IBC->CODPOSTAL	With (cAliasSA2)->A2_CEP
		Replace IBC->PROVINCIA	With AllTrim(X5Descri())
		IBC->(MsUnLock())
		(cAliasSA2)->(DbSkip())
	Enddo
	IBC->(DbCommit())
	#IFDEF TOP
		DbSelectArea(cAliasSA2)
		DbCloseArea()
	#ENDIF
	IBC->(dbGoTop())
	RestArea(aAreaSFH)
	RestArea(aAreaSA2)
Endif
RestArea(aArea)
Return(cArqIBC)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IIBBSL_CONºAutor  ³Microsiga           ºFecha ³ 29/10/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria arquivo temporario com os dados sobre os fornecedores º±±
±±º          ³ para geracao do arquivo para importacao pelo aplicativo    º±±
±±º          ³ "Agentes de retencion de ingresos brutos"                  º±±
±±º          ³ San Luis - Argentina                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function IIBBSL_RET(lGerar)
Local cArqIBR	:= ""
Local cQuery	:= ""
Local cAliasSFE	:= ""
Local cCGC		:= ""
Local aEstru	:= {}
Local aArea		:= {}
Local aAreaSA2	:= {}

Default lGerar	:= .T.

aArea := GetArea()

If Select("IBR") > 1
	IBR->(DbCLoseArea())
Endif

Aadd(aEstru, {"COMPROB"		,"C",TamSX3("FE_NROCERT")[1],0})						//comprovante
Aadd(aEstru, {"EMISION" 	,"C",10,0})												//emissao
Aadd(aEstru, {"CUIT"		,"C",TamSX3("A2_CGC")[1],0})							//cuit
Aadd(aEstru, {"CONCEPTO"	,"C",1,0})												//concepto
Aadd(aEstru, {"MONTOBRUTO"	,"N",TamSX3("FE_VALBASE")[1],TamSX3("FE_VALBASE")[2]})	//valor bruto
Aadd(aEstru, {"PERCSUJE"	,"N",6,2})												//percentual da base sujeita a retencao
Aadd(aEstru, {"ALICUOTA"	,"N",TamSX3("FE_ALIQ")[1],TamSX3("FE_ALIQ")[2]})		//aliquota de retencao
Aadd(aEstru, {"RETENIDO"	,"N",TamSX3("FE_RETENC")[1],TamSX3("FE_RETENC")[2]})	//valor retido
Aadd(aEstru, {"ANULADO"		,"C",1,0})												//estado
cArqIBR := CriaTrab(aEstru)
DbUseArea(.T.,,cArqIBR,"IBR",.F.,.F.)
IndRegua("IBR",cArqIBR,"EMISION + COMPROB")
/**/
If lGerar
	cQuery := ""
	DbSelectArea("SA2")
	cFilSA2 := xFilial("SA2")
	aAreaSA2 := GetArea()
	DbSelectArea("SFE")
	cFilSFE := xFilial("SFE")
	aAreaSFE := GetArea()
	SFE->(DbSetOrder(7))		//ordenado por emissao para que o temporario tambem ja saia ordenado
	#IFDEF TOP
		cQuery := "select FE_FILIAL,FE_NROCERT,FE_EMISSAO,FE_CONCEPT,FE_VALBASE,FE_ALIQ,FE_RETENC,FE_DEDUC,FE_PORCRET,FE_EST,FE_TIPO,A2_CGC"
		cQuery += " from " + RetSqlName("SA2") + " SA2, " + RetSqlName("SFE") + " SFE"
		cQuery += " where FE_FILIAL = '" + xFilial("SFE") + "'"
		cQuery += " and FE_EST = 'SL'"
		cQuery += " and FE_TIPO = 'B'"
		cQuery += " and FE_RETENC > 0"
		cQuery += " and FE_EMISSAO >= '" + Dtos(_aTotal[001]) + "'"
		cQuery += " and FE_EMISSAO <= '" + Dtos(_aTotal[002]) + "'"
		cQuery += " and SFE.D_E_L_E_T_=''"
		cQuery += " and A2_FILIAL = '" + xFilial("SA2") + "'"
		cQuery += " and A2_COD = FE_FORNECE"
		cQuery += " and A2_LOJA = FE_LOJA"
		cQuery += " and SA2.D_E_L_E_T_=''"
		cQuery += " order by FE_EMISSAO,FE_NROCERT"
		cAliasSFE := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSFE,.T.,.T.)
		TcSetField(cAliasSFE,"FE_EMISSAO","D",8,0)
	#ELSE
		cAliasSFE := "SFE"
		SFE->(DbSeeK(cFilSFE + Dtos(_aTotal[001]),.T.))
	#ENDIF
	DbSelectArea(cAliasSFE)
	(cAliasSFE)->(DbGoTop())
	While !((cAliasSFE)->(Eof())) .And. (cAliasSFE)->FE_FILIAL == cFilSFE .And. (cAliasSFE)->FE_EMISSAO <= _aTotal[002]
		cCGC := ""
		#IFDEF TOP
			cCGC := (cAliasSFE)->A2_CGC
		#ELSE
			If SA2->(DbSeek(cFilSA2 + (cAliasSFE)->FE_FORNECE + (cAliasSFE)->FE_LOJA))
				cCGC := SA2->A2_CGC
			Endif
		#ENDIF
		If (cAliasSFE)->FE_EST == "SL" .And. (cAliasSFE)->FE_TIPO == "B" .And. (cAliasSFE)->FE_RETENC > 0
			RecLock("IBR",.T.)
			Replace IBR->COMPROB	With (cAliasSFE)->FE_NROCERT
			Replace IBR->EMISION	With StrZero(Day((cAliasSFE)->FE_EMISSAO),2) + "/" + StrZero(Month((cAliasSFE)->FE_EMISSAO),2) + "/" + StrZero(Year((cAliasSFE)->FE_EMISSAO),4)
			Replace IBR->CUIT		With cCGC
			Replace IBR->CONCEPTO	With (cAliasSFE)->FE_CONCEPT
			Replace IBR->MONTOBRUTO	With (cAliasSFE)->FE_VALBASE + (cAliasSFE)->FE_DEDUC
			Replace IBR->PERCSUJE	With (cAliasSFE)->FE_PORCRET
			Replace IBR->ALICUOTA	With (cAliasSFE)->FE_ALIQ
			Replace IBR->RETENIDO	With (cAliasSFE)->FE_RETENC
			Replace IBR->ANULADO	With "N"
			IBR->(MsUnLock())
		Endif
		(cAliasSFE)->(DbSkip())
	Enddo
	IBR->(DbCommit())
	DbSelectArea(cAliasSFE)
	DbCloseArea()
	IBR->(dbGoTop())
	RestArea(aAreaSFE)
	RestArea(aAreaSA2)
Endif
RestArea(aArea)
Return(cArqIBR)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IIBBSL_ENCºAutor  ³Microsiga           ºFecha ³ 29/10/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Apaga os arquivo temporarios                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function IIBBSL_ENC(cArq,cAlias)
If Select(cAlias) > 0
	(cAlias)->(DbCloseArea())
Endif
Ferase(cArq + GetDBExtension())
Ferase(cArq + OrdBagExt())
Return(.T.)