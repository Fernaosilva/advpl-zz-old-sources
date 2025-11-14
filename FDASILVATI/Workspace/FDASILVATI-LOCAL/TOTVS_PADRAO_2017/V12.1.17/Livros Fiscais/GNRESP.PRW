#Include "PROTHEUS.CH" 
                  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGNRESP    บAutor  ณNatalia Antonucci   บ Data ณ  13/06/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPreparacao do meio magnetico GNRESP - A SEFAZ esta colocandoบฑฑ
ฑฑบ          ณa disposi็ใo do contribuinte, contabilista e popula็ใo em   บฑฑ
ฑฑบ          ณgeral o sistema de Gera็ใo de Guias de Recolhimento em lote.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                

Function GnreSP()

Local	lEnd		:=	.F.
Local	aWizard		:=	{}
Local	cFileDest	:=	"GNRESP.XML"
Local	cNomWiz		:=	"GNRESP"

If Wizard(cNomWiz)

	Processa({||PrGNRESP(@lEnd, aWizard, @cFileDest)})
	
	If !Empty(cFileDest)
		MsgInfo("Arquivo "  + cFileDest + " gerado com sucesso!") //"Arquivo "###" gerado com sucesso!"
	Else
		MsgAlert("Nใo foi possํvel gerar o arquivo!") //"Nใo foi possํvel gerar o arquivo!"
	EndIf

EndIf
	
Return()                                                                                                           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPrGNRESP  บAutor  ณNatalia Antonucci   บ Data ณ  13/06/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao principal de processamento do arq. magnetico GNRESP  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PrGNRESP(lEnd,aWizard,cFileDest)         
Local cFilDe   	:= ""
Local cFilAte  	:= "" 
Local cDir     	:= ""
Local cNomeCfp 	:= "GNRESP"
Local cMvEstado	:= ""
Local cAliasSF6	:= "SF6"                                       
Local cFiltro  	:= ""
Local cIndex   	:= ""
Local cXml     	:= ""
Local cCampos 	:= ""
Local cCorpo 	:= ""
Local cData 	:= ""
Local cDaRef 	:= ""
lOCAL cInsc 	:= ""
Local cCodR 	:= ""
Local cMVSUBTRIB:= IIf(FindFunction("GETSUBTRIB"), GetSubTrib(), SuperGetMv("MV_SUBTRIB")) 
Local cCODRECAP := GetNewPar("MV_RECEAPU","") 
Local dDataDe  	:= ctod("//")
Local dDataAte 	:= ctod("//") 
Local aFieldDt 	:= {}                                   
Local nIndex   	:= 0
Local nCount   	:= 0 
Local nLote    	:= 0
Local nX	   	:= 0 
Local lGerou 	:= .F.
Local lQuery    := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtribuo o conteudo do CFP gerado pelo wizard no array aWizardณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If (!xMagLeWiz (cNomeCfp, @aWizard, .T.))
	Return	//Se por algum motivo a leitura do CFP falhar aborto a rotina.
EndIf

dDataDe	 :=	SToD(aWizard[1][1])
dDataAte :=	SToD(aWizard[1][2])
cDir     := Alltrim(aWizard[1][3])
cFilDe   := Alltrim(aWizard[1][5]) 
cFilAte  := Alltrim(aWizard[1][6])                                                                                             

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTrata Diretorioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If (SubStr (cDir, Len (cDir), 1)<>"\")
	cDir	+=	"\"
EndIf
cFileDest	:= AllTrim(aWizard[1][4])
                                                                        
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefinicao da ordem das tabelasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

dbSelectArea("SA1")	//Cadastro do Cliente
SA1->(dbSetOrder(1))
dbSelectArea("SF6")	//GNRE
SF6->(dbSetOrder(1))                                

DbSelectArea ("SM0")
SM0->(DbGoTop ())
SM0->(DbSeek (cEmpAnt+cFilDe, .T.))	//Pego a filial mais proxima 
Do While !SM0->(Eof()) .And. ((cEmpAnt==SM0->M0_CODIGO .And. FWGETCODFILIAL<=cFilAte) .Or. (cEmpAnt==SM0->M0_CODIGO ))
	cFilAnt := FWGETCODFILIAL
	cMvEstado := GetMv("MV_ESTADO")    
 	
 	DbSelectArea("SF6")
	SF6->(DbSetOrder(1))
	#IFDEF TOP
    	If (TcSrvType ()<>"AS/400")

			lQuery    := .T.
   	   		cAliasSF6 := GetNextAlias()
   		   	
   		   	aAdd(aFieldDt,"F6_DTVENC")
			aAdd(aFieldDt,"F6_DTPAGTO")
		  	
		  	cCampos := "%"
   			If  SF6->(FieldPos("F6_DETRECE")) > 0  .AND. SF6->(FieldPos("F6_PROCESS")) > 0
	    		cCampos += ", SF6.F6_DETRECE, SF6.F6_PROCESS"
		   	    cCampos += "%"
       		EndIf
		  		   	
	    	BeginSql Alias cAliasSF6    	
				SELECT SF6.F6_FILIAL, SF6.F6_DTARREC, SF6.F6_MESREF, SF6.F6_EST, SF6.F6_CODREC, SF6.F6_TIPOIMP, SF6.F6_VALOR, SF6.F6_ANOREF, 
				SF6.F6_DOC, SF6.F6_NUMCONV, SF6.F6_CLIFOR, SF6.F6_LOJA, SF6.F6_NUMERO, SF6.F6_DTVENC, SF6.F6_DTPAGTO, SF6.F6_OPERNF, 
				SF6.F6_SERIE, SF6.F6_MULTA, SF6.F6_JUROS, SF6.F6_ATMON, SF6.F6_INF 
				%Exp:cCampos%      
				FROM 
					%Table:SF6% SF6 
				WHERE 
					SF6.F6_FILIAL=%xFilial:SF6% AND 
					SF6.F6_DTARREC>=%Exp:dDataDe% AND 
					SF6.F6_DTARREC<=%Exp:dDataAte% AND
					(SF6.F6_TIPOIMP = '3' OR SF6.F6_TIPOIMP = 'B')  AND
					SF6.F6_OPERNF = '2' AND
					SF6.F6_EST = 'SP' AND
					SF6.%NotDel%
				ORDER BY %Order:SF6%					               			
			EndSql 
			For nX := 1 To Len(aFieldDt)
				TcSetField(cAliasSF6,aFieldDt[nX],"D",8,0)
			Next nX
		Else
	#ENDIF 
		   	cIndex	:= CriaTrab(NIL,.F.)
		    cFiltro	:= 'F6_FILIAL=="'+xFilial ("SF6")+'".And.'
		   	cFiltro += 'DToS (F6_DTARREC)>="'+DToS (dDataDe)+'".And.DToS (F6_DTARREC)<="'+DToS (dDataAte)+'" '
			cFiltro += '.And. (F6_TIPOIMP =="3" .Or. F6_TIPOIMP =="B") '
	   		cFiltro += '.And. F6_OPERNF =="2" '
	   		cFiltro += '.And. F6_EST =="SP" '			
		    IndRegua (cAliasSF6, cIndex, SF6->(IndexKey ()),, cFiltro)
		    nIndex := RetIndex(cAliasSF6)
			#IFNDEF TOP
				dbSetIndex(cIndex+OrdBagExt())
			#ENDIF			
			dbSelectArea (cAliasSF6)
		    dbSetOrder (nIndex+1)
	#IFDEF TOP
		Endif
	#ENDIF  
			
	DbSelectArea (cAliasSF6)
	(cAliasSF6)->(DbGoTop())
	ProcRegua ((cAliasSF6)->(RecCount ()))
    cNomeArq := cFileDest                            		
    nLote := 1
	While !(cAliasSF6)->(Eof ()) .AND. cMvEstado <> (cAliasSF6)->F6_EST 
		nCount := 0 
		cXml	 :=	""
		cXml:=  GravaCab(nLote,@cNomeArq)
   		While !(cAliasSF6)->(Eof ()) .and. nCount < 50 .And. cMvEstado <> (cAliasSF6)->F6_EST 		
           	SA1->(Dbseek(xFilial("SA1")+(cAliasSF6)->F6_CLIFOR+(cAliasSF6)->F6_LOJA)) 
           	cData  := StrZero (Day ((cAliasSF6)->F6_DTVENC), 2)+StrZero (Month ((cAliasSF6)->F6_DTVENC), 2)+StrZero (Year ((cAliasSF6)->F6_DTVENC), 4)
            cDaRef := StrZero (Month (dDataDe), 2)+StrZero (Year (dDataDe), 4)
          	cInsc := IESubTrib((cAliasSF6)->F6_EST)
            cCodR := IIf(!Empty(cCODRECAP), cCODRECAP,Alltrim((cAliasSF6)->F6_CODREC))             	
          	If (cAliasSF6)->(FieldPos("F6_PROCESS")) > 0 .and. !(cAliasSF6)->F6_PROCESS=="1"  
   		    lGerou:= .T.
	          	If "SP"$cMVSUBTRIB .and. cCodR=="100048" .and. !Alltrim( (cAliasSF6)->F6_CODREC ) == "100099"        
		           	cCorpo := '<dados Vias='+'"3" ' + 'CodigoReceita="' + cCodR + '" CnpjCpf="' + Alltrim(SM0->M0_CGC) + '" NomeContribuinte="'+Alltrim(SM0->M0_NOME) +;
		            '" Endereco="'+Alltrim(SM0->M0_ENDENT) + '" Municipio="'+Alltrim(SM0->M0_CODMUN) + '" Uf="'+Alltrim(SM0->M0_ESTENT) + '" Telefone="'+Alltrim(SM0->M0_TEL) + '" ValorOriginal="'+ Alltrim(StrTran(str((cAliasSF6)->F6_VALOR),".",",")) +;
		            '" Juros="'+Alltrim(StrTran(str((cAliasSF6)->F6_JUROS),".",",")) + '" Observacoes="'+Alltrim((cAliasSF6)->F6_INF) + '" DataVencimento="'+ cData + '" Nf="'+Alltrim((cAliasSF6)->F6_DOC) +;
		            '" Referencia="'+ cDaRef + '" Multa="'+ Alltrim(StrTran(str((cAliasSF6)->F6_MULTA),".",",")) + '" ConvenioProtocolo="'+Alltrim((cAliasSF6)->F6_NUMCONV) +;
		            '" InscricaoEstadual="'+ cInsc + '" Cep="'+Alltrim(SM0->M0_CEPENT) + '" DocumentoDeOrigem="'+Alltrim((cAliasSF6)->F6_DOC) +'"/>'
		        elseif Alltrim( (cAliasSF6)->F6_CODREC ) $ "100099/100080"                                                            		
		       		cCorpo := '<dados Vias='+'"3" ' + 'CodigoReceita="' + Alltrim((cAliasSF6)->F6_CODREC) + '" CnpjCpf="'+Alltrim(SA1->A1_CGC) + '" NomeContribuinte="'+Alltrim(SA1->A1_NOME) +;
		            '" Endereco="'+Alltrim(SA1->A1_END) + '" Municipio="'+Alltrim(SA1->A1_MUN) + '" Uf="'+Alltrim(SA1->A1_EST) + '" Telefone="'+Alltrim(SA1->A1_TEL) + '" ValorOriginal="'+ Alltrim(StrTran(str((cAliasSF6)->F6_VALOR),".",",")) +;
		            '" Juros="'+Alltrim(StrTran(str((cAliasSF6)->F6_JUROS),".",",")) + '" Observacoes="'+Alltrim((cAliasSF6)->F6_INF) + '" DataVencimento="'+ cData + '" Nf="'+Alltrim((cAliasSF6)->F6_DOC) +;
		            '" Referencia="'+ cDaRef + '" Multa="'+ Alltrim(StrTran(str((cAliasSF6)->F6_MULTA),".",",")) + '" ConvenioProtocolo="'+Alltrim((cAliasSF6)->F6_NUMCONV) +;
		            '" InscricaoEstadual="'+Alltrim(SA1->A1_INSCR) + '" Cep="'+Alltrim(SA1->A1_CEP) + '" DocumentoDeOrigem="'+Alltrim((cAliasSF6)->F6_DOC) +'"/>'    	
	            Endif
	          	cXml += cCorpo                        	         
	         	cXml += Chr (13)+Chr (10)		 
	       	
		       	SF6->( dbSetOrder(1))
			 	If SF6->(MsSeek(xFilial("SF6")+(cAliasSF6)->F6_EST+(cAliasSF6)->F6_NUMERO)) 
			       RecLock("SF6",.F.)
			       SF6->F6_PROCESS := "1"
			       SF6->(MsUnlock())
		       Endif    
	      	Endif 
	      (cAliasSF6)->(DbSkip())
	      nCount++ 
	    EndDo
	    If lGerou	
	       	cXml += "</Guia>"                            		
      	 	MemoWrite(cDir+cNomeArq,cXml)
      	  	nLote++ 
      	   	cNomeArq := cFileDest
      	Endif   	  	 	     	 		                    	
    EndDo

	#IFDEF TOP
		DbSelectArea(cAliasSF6)
		(cAliasSF6)->(DbCloseArea())
	#ENDIF 
	
	SM0->(DbSkip())
EndDo

If !lQuery    
	RetIndex("SF6")
	dbClearFilter()
	Ferase(cIndex+OrdBagExt()) 
EndIf

Return (.T.) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravaCab บAutor  ณNatalia Antonucci   บ Data ณ  13/06/12    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta o Cabecalho do XML                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function  GravaCab(nLote,cNomeArq)
Local cMontXml := ""

cNomeArq := cNomeArq + ALLTRIM(Str(nLote)) + ".XML"
 
	cMontXml += "<Guia>"  

Return(cMontXml)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณWizard   บAutor  ณNatalia Antonucci   บ Data ณ  13/06/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta o Wizard da rotina.                                  บฑฑ
ฑฑบ          ณ Retorna .T. se finalizado com sucesso                      บฑฑ
ฑฑบ          ณ Retorna .F. se foi cancelado                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Wizard(cNomWiz)
Local	aTxtApre	:=	{}
Local	aPaineis	:=	{}
Local	cTitObj1	:=	""
Local	cTitObj2	:=	""
Local	lRet		:=	.T.

//ฺฤฤฤฤฤฤฤฤฟ
//ณPainel 0ณ
//ภฤฤฤฤฤฤฤฤู
aAdd (aTxtApre, "Parโmetros necessแrios.")
aAdd (aTxtApre, "")
aAdd (aTxtApre, "Preencha corretamente as informa็๕es solicitadas.")
aAdd (aTxtApre, "Informa็๕es necessแrias para a gera็ใo do meio-magn้tico GNRESP.")

//ฺฤฤฤฤฤฤฤฤฟ
//ณPainel 1ณ
//ภฤฤฤฤฤฤฤฤู
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], "Preencha corretamente as informa็๕es solicitadas.")
aAdd (aPaineis[nPos], "Parโmetros para Gera็ใo")
aAdd (aPaineis[nPos], {})
//
cTitObj1	:=	"Data de";								   		cTitObj2	:=	"Data at้"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});				aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
//
aAdd (aPaineis[nPos][3], {2,,,3,,,,});						aAdd (aPaineis[nPos][3], {2,,,3,,,,}) 
//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});						aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	"Diret๓rio do Arquivo Destino";					cTitObj2	:=	"Nome do Arquivo Destino"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});				aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
//
cTitObj1	:=	Replicate ("X", 50);							cTitObj2	:=	Replicate ("X", 20)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,50});				aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,20})
//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});						aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
cTitObj1	:=	"Filial de"; 									cTitObj2	:=	"Filial ate"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});				aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
//
cTitObj1	:=	Replicate ("X", 8);								cTitObj2	:=	Replicate ("X", 8)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,8});				aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,8})
//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});						aAdd (aPaineis[nPos][3], {0,"",,,,,,})
//
aAdd (aPaineis[nPos][3], {1,"",,,,,,});						aAdd (aPaineis[nPos][3], {1,"",,,,,,})

lRet	:=	xMagWizard (aTxtApre, aPaineis, cNomWiz)
Return (lRet)
                                           
