//#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFGERTXTRetบAutor  ณRenato Nagib        บ Data ณ  26/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria arquivo temporario com registros tipo SUSS da tabela   บฑฑ
ฑฑบ          ณSFE para exportacao em txt dentro do periodo informado.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ   
ฑฑฬออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             บฑฑ
ฑฑฬออออออออออออหออออออออหอออออออหอออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบProgramador ณ Data   ณ BOPS  ณ  Motivo da Alteracao                    บฑฑ
ฑฑฬออออออออออออุออออออออุอออออออุอออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบLaura Medinaณ05/06/14ณTPCMC2 ณ Se debe agregar un nuevo registro cuandoบฑฑ
ฑฑบ            ณ        ณ       ณ existe un excedente (con este valor).   บฑฑ
ฑฑบL. Samaniegoณ25/06/15ณTSQDWD ณSuma el valor de diferentes facturas     บฑฑ
ฑฑบ            ณ        ณ       ณcuando se liquidan en una Orden de pago. บฑฑ
ฑฑศออออออออออออฯออออออออฯอออออออฯอออออออออออออออออออออออออออออออออออออออออผฑฑ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿

*/

Function fRetSUSS(dDataIni,dDataFin, aProv)
	
Local alArq:={}
Local lCCP:=.T.
Local nCpo
Local aconcept:={} 

//Insertar registro con excedente  
Local alStruct:={} 
Local cCODREG := ""
Local cCUIT   := ""  
Local nExcedt := 0
Local cFecha  := ""  
Local nRetend := 0
Local NROCERT := ""
Local clFiltro:="" 
Local nValorRet := 0
Local cProv := ""
Local cOrdP := "" 
Local cValBase := "0.00" 

//Local lEstor:=.T.
//Local alStruct:={}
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
			aAdd(aconcept,{'1','Servicios de Seguridad'     ,'754'})
	        aAdd(aconcept,{'2',' R้gimen General '          ,'755'})
	        aAdd(aconcept,{'3','Servicios de Construcciones','740'})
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
		cQuery+=" A2_CGC CUIT," 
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
			cQuery+="          ELSE"
			cQuery+="               ''"
			cQuery+="          END"						 
		EndIf
		cQuery+=" FROM "+RetSqlName('SFE')+" SFE"
		cQuery+=" INNER JOIN "+RetSqlName('SA2')+" SA2"
		cQuery+=" ON A2_COD=FE_FORNECE AND A2_LOJA=FE_LOJA AND SFE.D_E_L_E_T_='' AND SA2.D_E_L_E_T_ <> '*' "
		cQuery+=" INNER JOIN (SELECT DISTINCT EK_FILIAL, EK_ORDPAGO, EK_TIPODOC, EK_PREFIXO, EK_FORNECE, EK_LOJA, D_E_L_E_T_, EK_EMISSAO, EK_TIPO FROM "+RetSqlName('SEK')+" ) SEK"
		cQuery+=" ON EK_FORNECE = FE_FORNECE AND EK_LOJA = FE_LOJA AND EK_ORDPAGO = FE_ORDPAGO AND EK_TIPODOC = 'TB' AND SFE.D_E_L_E_T_ = ' ' AND SEK.D_E_L_E_T_ <> '*' AND EK_TIPO IN ('NF')"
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
		/*If lCCP
			cQuery+=" GROUP BY CCP_VDESTI,A2_CGC,FE_EMISSAO,FE_NROCERT, A2_NOME, FE_ORDPAGO, EK_EMISSAO, FE_NRETORI, FE_DTRETOR, FE_VALBASE, FE_RETENC"
		Else
			cQuery+=" GROUP BY FE_CONCEPT,A2_CGC,FE_EMISSAO,FE_NROCERT, A2_NOME, FE_ORDPAGO, EK_EMISSAO, FE_NRETORI, FE_DTRETOR, FE_VALBASE"			
		EndIf*/
		cQuery+=" ORDER BY FE_EMISSAO" 

		cQuery:=ChangeQuery(cQuery)	
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMP",.T.,.F.)  //TRB
		//TCSetField("TMP","EXCEDENTE","N",09,02)
		//TCSetField("TMP","RETENIDO" ,"N",09,02)		
		aAdd(alArq,{'','TMP'})
		
		
		//Crear la tabla temporal "TRB"	
		Aadd(alStruct,{"FORMULARIO" ,"C",04,0})
		Aadd(alStruct,{"VERSION"    ,"C",04,0})
		Aadd(alStruct,{"CODTRAZA"   ,"C",10,0})
		Aadd(alStruct,{"CUIT"       ,"C",11,0})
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
		cArq:=CriaTrab(alStruct)
		dbUseArea(.T.,__LocalDriver,cArq,'TRB')                          

		IndRegua("TRB",cArq,"REGIMEN+CUIT+NROCOMPRO")  
		dbClearIndex()
		
		DbSelectArea("TRB")
		DbSetIndex(cArq+OrdBagExt())
		DbSetOrder(1) 
		aAdd(alArq,{'','TRB'})
		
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
					TRB->IMPCOMP      := cValBase //Transform(TMP->VALBASE, "@E 99999999999.99") //PADL(TMP->VALCOMP, 14, "0")
					TRB->IMPRETE      := Transform(IIf(TMP->RETENIDO > 0, TMP->RETENIDO, TMP->RETENIDO * (-1)), "@E 99999999999.99") //PADL(TMP->RETENIDO, 14, "0")
					TRB->NROCERTORI   := PADL(TMP->NUMCERTORI, 25, " ")
					TRB->IMPCERTORI   := Iif(TRB->TIPCOMP=="06","",cValBase) //PADL(TMP->VALCOMP, 14, "0")
					If !Empty(TMP->FCHCERTORI)
						TRB->FCHCERTORI   := Substr(TMP->FCHCERTORI,7,2)+"/"+Substr(TMP->FCHCERTORI,5,2)+"/"+Substr(TMP->FCHCERTORI,1,4)
					Else
						TRB->FCHCERTORI   := PADR("", 10, " ")
					EndIf
					TRB->OTROS        := PADR("", 30, " ")
				TRB->(MsunLock())
			("TMP")->(dbSkip())
			Enddo
		Endif 
		
	#ELSE
        
		//lEstor:=.T.
		alStruct:={} 		 
		clFiltro:="SFE->FE_NROCERT <> Padr('NORET',14) .AND. SFE->FE_TIPO == 'S'"// .AND. ((Empty(FE_DTESTOR) .Or. FE_DTESTOR > sTOd('"+dTOs(dDataFin)+"')) .Or. (FE_DTRETOR < sTOd('"+dTOs(dDataIni)+"') .And. FE_VALBASE < 0) )"

		Aadd(alStruct,{"FORMULARIO" ,"C",04,0})
		Aadd(alStruct,{"VERSION"    ,"C",04,0})
		Aadd(alStruct,{"CODTRAZA"   ,"C",10,0})
		Aadd(alStruct,{"CUIT"       ,"C",11,0})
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
		cArq:=CriaTrab(alStruct,.T.,"dbf")
	
		dbSelectArea("SFE")
		dbSetOrder(7)
		dbSetFilter({||&clFiltro},clFiltro)
		SFE->(dbSeek(xFilial("SFE")+dTOs(dDataIni),.T.))
	    dbUseArea(.T.,"DBFCDX",cArq,'TRB')
		aAdd(alArq,{cArq,'TRB'})
		While SFE->(!Eof() .And. dTOs(SFE->FE_EMISSAO) >= dTOs(dDataIni) .And. dTOs(SFE->FE_EMISSAO) <= dTOs(dDataFin) )
		    RecLock('TRB',.T.)
		    	TRB->FORMULARIO   := "2004"
				TRB->VERSION      := "0100"
				TRB->IMPUESTO     := "353"
				TRB->CUIT         := Alltrim(SM0->M0_CGC)				  
			If !lCCP
				TRB->REGIMEN:=If(AllTrim(SFE->FE_CONCEPT)=='1','754',If(AllTrim(SFE->FE_CONCEPT)=='2','755',If(AllTrim(SFE->FE_CONCEPT)=='2','756',''))) 
			Else
				dbSelectArea('CCP')
				dbSetOrder(1)
				dbSeek(xFilial('CCP')+'SUSS'+AllTrim(SFE->FE_CONCEPT))
				TRB->REGIMEN:=CCP->CCP_VDESTI
			EndIf
			TRB->CUITRET:=POSICIONE("SA2",1,xfilial("SA2")+SFE->FE_FORNECE+SFE->FE_LOJA,"A2_CGC")
			TRB->CODTRAZA     := PADR(POSICIONE("SA2",1,xfilial("SA2")+SFE->FE_FORNECE+SFE->FE_LOJA,"A2_NOME"), 10, " ")
			TRB->FCHRET:= DTOC(SFE->FE_EMISSAO)
			TRB->TIPCOMP := IIF(Empty(SFE->FE_NRETORI), "06", "03")
			TRB->NROCOMPRO   := PADR(SFE->FE_ORDPAGO, 16, " ")
			nValorRet := If(SFE->FE_RETENC > 0,SFE->FE_RETENC,SFE->FE_RETENC * (-1))
			TRB->IMPRETE:= Transform(nValorRet, "@E 99999999999.99")
			TRB->NROCERTORI := PADL(SFE->FE_NRETORI, 25, " ")
			If !Empty(SFE->FE_DTRETOR)
				TRB->FCHCERTORI := DTOC(SFE->FE_DTRETOR)
			Else
				TRB->FCHCERTORI := PADR("", 10, " ")
			EndIf
			
			DBSelectArea("SEK")
			SEK->(DBSetOrder(RETORDEM("SEK","EK_FILIAL+EK_ORDPAGO+EK_TIPODOC")))
			If SEK->(DbSeek( xFilial("SEK")+SFE->FE_ORDPAGO+"TB"))
				TRB->FCHCOMP := DTOC(SEK->EK_EMISSAO) 
				TRB->IMPCOMP := Transform(Iif(FE_VALBASE > 0, FE_VALBASE, FE_VALBASE * (-1)), "@E 99999999999.99")
				TRB->IMPCERTORI := Transform(Iif(FE_VALBASE > 0, FE_VALBASE, FE_VALBASE * (-1)), "@E 99999999999.99")
			EndIf
			
			TRB->(MsunLock())
			SFE->(dbSkip())	
		End
	
	#ENDIF		
	  
	If MsgYesNo("ฟVerificar los para la exportaci๓n?")
		TRelSFE()
	EndIf
Return (alArq)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTRelSFE   บAutor  ณRenato Nagib        บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEmite Reatorio para conferencia dos registros a serem       บฑฑ
ฑฑบ          ณexportados para txt                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Argentina                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportDef บAutor  ณRenato Nagib        บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao auxiliar utilizada para definicao do relatorio TRelSFEฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Argentina                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportDef()
	
	Local olReport
	Local oSection
	
	olReport:=TReport():New("SFETxt","Datos para exportaci๓n",,{|olReport| PrintReport(olReport)},"Conferencia dos dados para exportacao txt")
	oSection:=TRSection():new(olReport,"Impostos",{"TRB"})
	TRCell():New(oSection,"FORMULARIO"   ,"",,,5)
	TRCell():New(oSection,"VERSION"   ,"",,,5)
	TRCell():New(oSection,"CODTRAZA"   ,"SA2",,,10)
	TRCell():New(oSection,"CUIT"   ,"SM0",,"@R 99-99999999-9",15)
	TRCell():New(oSection,"IMPUESTO"   ,"",,,3)
	TRCell():New(oSection,"REGIMEN"   ,"CCP",,,3)
	TRCell():New(oSection,"CUITRET"   ,"SA2",,"@R 99-99999999-9",15)
	TRCell():New(oSection,"FCHRET"   ,"SFE",,,10)
	TRCell():New(oSection,"TIPCOMP"   ,"",,,2)
	TRCell():New(oSection,"FCHCOMP"   ,"SEK",,,10)
	TRCell():New(oSection,"NROCOMPRO"   ,"SFE",,,16)
	TRCell():New(oSection,"IMPCOMP"   ,"SEK",,,14)
	TRCell():New(oSection,"IMPRETE"   ,"SFE",,,14)
	//TRCell():New(oSection,"NROCERTORI"   ,"SFE",,,25)
	//TRCell():New(oSection,"FCHCERTORI"   ,"SFE",,,15)
	//TRCell():New(oSection,"IMPCERTORI"   ,"SEK",,,20)
	//TRCell():New(oSection,"OTROS"   ,"",,,35)
	
Return olReport           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPrintReportบAutor  ณRenato Nagib       บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao auxiliar utilizada para impressao do Relatorio       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Argentina                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PrintReport(olReport)
	
	Local olSection:=olReport:Section(1) 

		olReport:Section(1):Cell("FORMULARIO")   :SetBlock({|| TRB->FORMULARIO})
		olReport:Section(1):Cell("VERSION")   :SetBlock({|| TRB->VERSION})
		olReport:Section(1):Cell("CODTRAZA")   :SetBlock({|| TRB->CODTRAZA})
		olReport:Section(1):Cell("CUIT")   :SetBlock({|| TRB->CUIT})
		olReport:Section(1):Cell("IMPUESTO")   :SetBlock({|| TRB->IMPUESTO})
		olReport:Section(1):Cell("REGIMEN")   :SetBlock({|| TRB->REGIMEN})
		olReport:Section(1):Cell("CUITRET")   :SetBlock({|| TRB->CUITRET})
		olReport:Section(1):Cell("FCHRET")   :SetBlock({|| TRB->FCHRET})
		olReport:Section(1):Cell("TIPCOMP")   :SetBlock({|| TRB->TIPCOMP})
		olReport:Section(1):Cell("FCHCOMP")   :SetBlock({|| TRB->FCHCOMP})
		olReport:Section(1):Cell("NROCOMPRO")   :SetBlock({|| TRB->NROCOMPRO})
		olReport:Section(1):Cell("IMPCOMP")   :SetBlock({|| TRB->IMPCOMP})
		olReport:Section(1):Cell("IMPRETE")   :SetBlock({|| TRB->IMPRETE})
		//olReport:Section(1):Cell("NROCERTORI")   :SetBlock({|| TRB->NROCERTORI})
		//olReport:Section(1):Cell("FCHCERTORI")   :SetBlock({|| TRB->FCHCERTORI})
		//olReport:Section(1):Cell("IMPCERTORI")   :SetBlock({|| TRB->IMPCERTORI})
		//olReport:Section(1):Cell("OTROS")   :SetBlock({|| TRB->OTROS})

	olSection:Print()

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFDelSUSS    บAutor  ณRenato Cruz nagib               28/04/10 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExclui  o arquivo temporario processado                       บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSUSS                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/         
Function FDelSUSS(aDelArq)
Local aAreaDel := GetArea()
Local nLoop := 0
	
	For nLoop := 1 To Len(aDelArq)
		If File(aDelArq[nLoop,2]+GetDBExtension())
			dbSelectArea(aDelArq[nLoop,2])
			dbCloseArea()
			Ferase(aDelArq[nLoop,2]+GetDBExtension())
			Ferase(aDelArq[nLoop,2]+OrdBagExt())
		Endif	
		RestArea(aAreaDel)
	Next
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
	FErase(cTmp + GetDBExtension())
	FErase(cTmp + OrdBagExt())

Return cValBase