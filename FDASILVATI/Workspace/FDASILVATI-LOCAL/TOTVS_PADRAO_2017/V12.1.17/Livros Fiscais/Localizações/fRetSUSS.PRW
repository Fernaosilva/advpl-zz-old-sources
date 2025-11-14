//#Include "Protheus.ch"
#Include "fRetSUSS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFGERTXTRetบAutor  ณRenato Nagib        บ Data ณ  26/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria arquivo temporario com registros tipo SUSS da tabela   บฑฑ
ฑฑบ          ณSFE para exportacao em txt dentro do periodo informado.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑฬออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ            ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ PROGRAMADOR ณ DATA   ณ BOPS    ณ          MOTIVO DA ALTERACAO         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณJonathan Glezณ03/01/17ณSERINN001ณSe modifica la funcion FDelSUSS, para ณฑฑ
ฑฑณ             ณ        ณ     -548ณhacer el correcto borrado y cierre de ณฑฑ
ฑฑณ             ณ        ณ         ณlas tablas temp. por limpieza de CTREEณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function fRetSUSS(dDataIni,dDataFin, aProv)
Local alArq     := {}
Local lCCP      := .T.
Local nCpo
Local aconcept  := {}
Local alStruct  := {}
Local cCODREG   := ""
Local cCUIT     := ""
Local nExcedt   := 0
Local cFecha    := ""
Local nRetend   := 0
Local NROCERT   := ""
Local clFiltro  := ""
Local nValorRet := 0
Local cProv     := ""
Local cOrdP     := ""
Local cValBase  := "0.00"
Local aOrder    := {}
Local oTmpTable

	If Len(aProv) <> 0
		cProv := ObtProv(aProv[1][1])
		cOrdP := ObtProv(aProv[1][2])
	EndIf

   	//Verifica se existe a tabela CCP(equivalenvias) caso exista insere valores defaut.
	dbSelectArea("SX3")
	dbSetorder(1)	
	If !AliasIndic('CCP')
		lCCP:=.F.
	Else
		dbSelectArea('CCP')
		dbSetorder(1)
		If !dbSeek(xFilial('CCP')+'SUSS')
			aAdd(aconcept,{'1', STR0001 ,'754'}) //"Servicios de Seguridad"
			aAdd(aconcept,{'2', STR0002 ,'755'}) //" R้gimen General "
			aAdd(aconcept,{'3', STR0003 ,'740'}) //"Servicios de Construcciones"
			For nCpo:=1 To 3
				RecLock('CCP',.T.)
				CCP_FILIAL:=xFilial('CCP')
				CCP_COD   :='SUSS'
				CCP_VORIGE:=aConcept[nCpo,1]
				CCP_DESCR :=aConcept[nCpo,2]
				CCP_VDESTI:=aConcept[nCpo,3]
				CCP_ARQUIV:=''
				CCP_CAMPO :=''
				MsUnlock()
			Next
		EndIf	
	EndIf

	#IFDEF TOP
		cQuery:=" SELECT DISTINCT (FE_NROCERT) NROCERT,
		cQuery+=" A2_COD COD,"
		cQuery+="		A2_CGC CUIT,"
		cQuery+=" A2_NOME NOM,"
		cQuery+=" FE_EMISSAO FCHRET,"
		cQuery+=" SUM(FE_RETENC) RETENIDO,"
		cQuery+=" FE_ORDPAGO ORDPAG,"
		cQuery+=" FE_NRETORI NUMCERTORI,"
		cQuery+=" FE_DTRETOR FCHCERTORI,"
		cQuery+=" EK_EMISSAO FCHCOMP,"
		If lCCP
			cQuery+=" CCP_VDESTI AS CODREG"
        Else
			cQuery+=" CODREG = CASE WHEN FE_CONCEPT='1' THEN '754'"
			cQuery+="               WHEN FE_CONCEPT='2' THEN '755'"
			cQuery+="               WHEN FE_CONCEPT='3' THEN '756'"
			cQuery+="				ELSE"
			cQuery+="               ''"
		cQuery+="				END"
		EndIf
		cQuery+=" FROM "+RetSqlName('SFE')+" SFE"
		cQuery+=" INNER JOIN "+RetSqlName('SA2')+" SA2"
		cQuery+="       ON A2_COD=FE_FORNECE AND A2_LOJA=FE_LOJA AND SFE.D_E_L_E_T_='' AND SA2.D_E_L_E_T_ <> '*' "
		cQuery+=" INNER JOIN (SELECT DISTINCT EK_FILIAL, EK_ORDPAGO, EK_TIPODOC, EK_PREFIXO, EK_FORNECE, EK_LOJA, "
		cQuery+="                    D_E_L_E_T_, EK_EMISSAO, EK_TIPO FROM "+RetSqlName('SEK')+" ) SEK"
		cQuery+=" ON EK_FORNECE = FE_FORNECE AND EK_LOJA = FE_LOJA AND EK_ORDPAGO = FE_ORDPAGO AND EK_TIPODOC = 'TB' "
		cQuery+="    AND SFE.D_E_L_E_T_ = ' ' AND SEK.D_E_L_E_T_ <> '*' AND EK_TIPO IN ('NF')"
		If lCCP
		   cQuery+=" INNER JOIN (SELECT DISTINCT CCP_FILIAL, CCP_COD, CCP_VORIGE, CCP_DESCR, CCP_VDESTI, CCP_ARQUIV, CCP_CAMPO, D_E_L_E_T_"
		   cQuery+=" FROM " +RetSqlName('CCP')+") CCP"
		   cQuery+=" ON CCP_FILIAL='"+xFilial('CCP')+"' AND SFE.D_E_L_E_T_='' AND CCP_COD='SUSS' AND CCP_VORIGE=FE_CONCEPT AND CCP.D_E_L_E_T_ <> '*' "
		EndIf
		cQuery+=" WHERE FE_TIPO='S'"
		cQuery+=" AND FE_EMISSAO BETWEEN '"+dTOs(dDataIni)+"' AND '"+dTOs(dDataFin)+"'"   
		cQuery+=" AND FE_NROCERT <> 'NORET'"
		cQuery+=" AND FE_NRETORI <> 'NORET'"
		If !Empty(cProv)
			cQuery+=" AND FE_FORNECE IN (" + cProv + ")"
		EndIf
		If !Empty(cOrdP)
			cQuery+=" AND FE_ORDPAGO IN (" + cOrdP + ")"
		EndIf
		cQuery+=" GROUP BY FE_NROCERT, A2_COD, A2_CGC, A2_NOME, FE_EMISSAO, FE_ORDPAGO, FE_NRETORI, FE_DTRETOR, EK_EMISSAO, CCP_VDESTI "
		cQuery+=" ORDER BY FE_EMISSAO" 

		cQuery:=ChangeQuery(cQuery)	
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMP",.T.,.T.)  //TRB
		aAdd(alArq,{'','TMP'})
		

		//Crear la tabla temporal "TRB"
		Aadd(alStruct,{"FORMULARIO" ,"C",04,0})
		Aadd(alStruct,{"VERSION"    ,"C",04,0})
		Aadd(alStruct,{"CODTRAZA"   ,"C",10,0})
		Aadd(alStruct,{"CUIT"      ,"C",11,0})				
		Aadd(alStruct,{"IMPUESTO"   ,"C",03,0})
		Aadd(alStruct,{"REGIMEN"    ,"C",03,0})
		Aadd(alStruct,{"CUITRET"    ,"C",11,0})
		Aadd(alStruct,{"FCHRET"     ,"C",10,0})
		Aadd(alStruct,{"TIPCOMP"    ,"C",02,0})
		Aadd(alStruct,{"FCHCOMP"    ,"C",10,0})
		Aadd(alStruct,{"NROCOMPRO"  ,"C",16,0})
		Aadd(alStruct,{"IMPCOMP"    ,"C",14,0})
		Aadd(alStruct,{"IMPRETE"    ,"C",14,0})
		Aadd(alStruct,{"NROCERTORI" ,"C",25,0})
		Aadd(alStruct,{"FCHCERTORI" ,"C",10,0})
		Aadd(alStruct,{"IMPCERTORI" ,"C",14,0})
		Aadd(alStruct,{"OTROS"      ,"C",30,0})

		//Efetua a criacao do arquivo temporario
		aOrder	:=	{"REGIMEN","CUIT","NROCOMPRO"} //JGR
		oTmpTable := FWTemporaryTable():New('TRB')
		oTmpTable:SetFields( alStruct )
		oTmpTable:AddIndex("I01", aOrder)
		oTmpTable:Create()

		DbSelectArea("TRB")
		TRB->(DbSetOrder(1))
		aAdd(alArq,{'',oTmpTable})

		//Insertar los registros en la tabla "TRB"
		IF  !("TMP")->(Eof())
			While ("TMP")->( !Eof())
				RecLock('TRB',.T.)				  
					cValBase := ObtValBase(dDataIni, dDataFin, TMP->COD, TMP->ORDPAG, TMP->NUMCERTORI)
					TRB->FORMULARIO   := "2004"
					TRB->VERSION      := "0100"
					TRB->CODTRAZA     := PADR(TMP->NOM, 10, " ")
					TRB->CUIT         := Alltrim(SM0->M0_CGC)
					TRB->IMPUESTO     := "353"
					TRB->REGIMEN      := TMP->CODREG
					TRB->CUITRET      := Alltrim(TMP->CUIT)
					TRB->FCHRET       := Substr(TMP->FCHRET,7,2)+"/"+Substr(TMP->FCHRET,5,2)+"/"+Substr(TMP->FCHRET,1,4)
					TRB->TIPCOMP      := IIF(Empty(TMP->NUMCERTORI), "06", "03")
					TRB->FCHCOMP      := Substr(TMP->FCHCOMP,7,2)+"/"+Substr(TMP->FCHCOMP,5,2)+"/"+Substr(TMP->FCHCOMP,1,4)
					TRB->NROCOMPRO    := PADR(TMP->ORDPAG, 16, " ")
					TRB->IMPCOMP      := cValBase
					TRB->IMPRETE      := Transform(IIf(TMP->RETENIDO > 0, TMP->RETENIDO, TMP->RETENIDO * (-1)), "@E 99999999999.99")
					TRB->NROCERTORI   := PADL(TMP->NUMCERTORI, 25, " ")
					TRB->IMPCERTORI   := Iif(TRB->TIPCOMP=="06","",cValBase)
					If !Empty(TMP->FCHCERTORI)
						TRB->FCHCERTORI := Substr(TMP->FCHCERTORI,7,2)+"/"+Substr(TMP->FCHCERTORI,5,2)+"/"+Substr(TMP->FCHCERTORI,1,4)
					Else
						TRB->FCHCERTORI := PADR("", 10, " ")
					EndIf
					TRB->OTROS := PADR("", 30, " ")
				TRB->(MsunLock())
			("TMP")->(dbSkip())
			Enddo
		Endif
	#ENDIF		
	  
	If MsgYesNo(STR0004) // "ฟVerificar los para la exportaci๓n?"
		TRelSFE()
	EndIf
Return (alArq)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTRelSFE   บAutor  ณRenato Nagib        บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEmite Reatorio para conferencia dos registros a serem       บฑฑ
ฑฑบ          ณexportados para txt                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Argentina                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function TRelSFE()
	Local olReport
	
	If TRepInUse()
		olReport:=ReportDef()
		olReport:PrintDialog()
	EndIf
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportDef บAutor  ณRenato Nagib        บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao auxiliar utilizada para definicao do relatorio TRelSFEบฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Argentina                                                  บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportDef()
	Local olReport
	Local oSection
	
	olReport:=TReport():New("SFETxt", STR0005 ,,{|olReport| PrintReport(olReport)}, STR0006) //"Datos para exportaci๓n" ## //"Conferencia dos dados para exportacao txt"
	oSection:=TRSection():new(olReport,STR0007,{"TRB"}) //"Impostos"
	TRCell():New(oSection,"FORMULARIO" ,""   ,,                  ,5 )
	TRCell():New(oSection,"VERSION"    ,""   ,,                  ,5 )
	TRCell():New(oSection,"CODTRAZA"   ,"SA2",,                  ,10)
	TRCell():New(oSection,"CUIT"       ,"SM0",,"@R 99-99999999-9",15)
	TRCell():New(oSection,"IMPUESTO"   ,""   ,,                  ,3 )
	TRCell():New(oSection,"REGIMEN"    ,"CCP",,                  ,3 )
	TRCell():New(oSection,"CUITRET"    ,"SA2",,"@R 99-99999999-9",15)
	TRCell():New(oSection,"FCHRET"     ,"SFE",,                  ,10)
	TRCell():New(oSection,"TIPCOMP"    ,""   ,,                  ,2 )
	TRCell():New(oSection,"FCHCOMP"    ,"SEK",,                  ,10)
	TRCell():New(oSection,"NROCOMPRO"  ,"SFE",,                  ,16)
	TRCell():New(oSection,"IMPCOMP"    ,"SEK",,                  ,14)
	TRCell():New(oSection,"IMPRETE"    ,"SFE",,                  ,14)

Return olReport           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPrintReportบAutor  ณRenato Nagib       บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao auxiliar utilizada para impressao do Relatorio       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Argentina                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PrintReport(olReport)
Local olSection:=olReport:Section(1)
	
	olReport:Section(1):Cell("FORMULARIO"):SetBlock( {|| TRB->FORMULARIO} )
	olReport:Section(1):Cell("VERSION"   ):SetBlock( {|| TRB->VERSION   } )
	olReport:Section(1):Cell("CODTRAZA"  ):SetBlock( {|| TRB->CODTRAZA  } )
	olReport:Section(1):Cell("CUIT")     :SetBlock({|| TRB->CUIT})
	olReport:Section(1):Cell("IMPUESTO"  ):SetBlock( {|| TRB->IMPUESTO  } )
	olReport:Section(1):Cell("REGIMEN"   ):SetBlock( {|| TRB->REGIMEN   } )
	olReport:Section(1):Cell("CUITRET"   ):SetBlock( {|| TRB->CUITRET   } )
	olReport:Section(1):Cell("FCHRET"    ):SetBlock( {|| TRB->FCHRET    } )
	olReport:Section(1):Cell("TIPCOMP"   ):SetBlock( {|| TRB->TIPCOMP   } )
	olReport:Section(1):Cell("FCHCOMP"   ):SetBlock( {|| TRB->FCHCOMP   } )
	olReport:Section(1):Cell("NROCOMPRO" ):SetBlock( {|| TRB->NROCOMPRO } )
	olReport:Section(1):Cell("IMPCOMP"   ):SetBlock( {|| TRB->IMPCOMP   } )
	olReport:Section(1):Cell("IMPRETE"   ):SetBlock( {|| TRB->IMPRETE   } )
	olSection:Print()
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFDelSUSS    บAutor  ณRenato Cruz nagib               28/04/10 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExclui  o arquivo temporario processado                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSUSS                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/         
Function FDelSUSS(aDelArq)
Local aAreaDel := GetArea()
Local nLoop := 0
	
	For nLoop := 1 To Len(aDelArq)
		If valtype(aDelArq[nLoop,2]) == "O"
			aDelArq[nLoop,2]:Delete()  //JGR
		else
			dbSelectArea(aDelArq[nLoop,2])
			dbCloseArea()
		Endif	
	Next

		RestArea(aAreaDel)
Return

Static Function ObtProv(cBuffer)
Local cCadena := ""
Local nloop := 0

	cBuffer := Alltrim(cBuffer)

	If !Empty(cBuffer)
		If subStr(cBuffer,len(cBuffer),1) != ";"
			cBuffer += ";"
		EndIf
		For nloop=1 to len(cBuffer)
			cCadena += "'" + allTrim(substr(cBuffer,1,at(";",cBuffer)-1)) + "'"
			cBuffer := substr(cBuffer,at(";",cBuffer)+1,len(cBuffer)-at(";",cBuffer))
			If  Len(cBuffer) == 0
				Exit
			Else
				cCadena += ','
			EndIf
		Next nloop
	EndIf
Return cCadena

Static Function ObtValBase(dFchIni, dFchFin, cProv, cOrdPag, cNroCertOr)
LocaL cQuery   := ""
Local cTmp     := CriaTrab(Nil, .F.)
Local cValBase := 0

	cQuery += " SELECT Sum(FE_VALBASE) VALBASE
	cQuery += " FROM " + RetSqlName('SFE') + " SFE"
	cQuery += " WHERE  FE_TIPO = 'S'"
	cQuery += " AND FE_EMISSAO BETWEEN " + DTOS(dFchIni) + " AND " + DTOS(dFchFin)
	cQuery += " AND FE_FORNECE = '" + cProv + "'"
	cQuery += " AND FE_ORDPAGO = '" + cOrdPag + "'"
	If Empty(cNroCertOr)
		cQuery += " AND FE_NRETORI = ''"
	Else
		cQuery += " AND FE_NRETORI <> ''"
	EndIf
	cQuery += " AND FE_NROCERT <> 'NORET'"

	cQuery:=ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTmp,.T.,.F.)

	cValBase := Transform(IIf((cTmp)->VALBASE > 0, (cTmp)->VALBASE, (cTmp)->VALBASE * (-1)), "@E 99999999999.99")

	(cTmp)->(dbCloseArea())

Return cValBase