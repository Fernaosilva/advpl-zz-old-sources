#Include "Protheus.ch"
//-------------------------------------------------------------------
/*/{Protheus.doc} 

@description Declaração de Substituição Tributária, Diferencial de Alíquota e Antecipação - DESTDA 
@author Mauro A. Gonçalves
@since 21/01/2016
@version 11.80
@param	dDtIni -> Data Incial
		dDtFin -> Data Final

/*/
//-------------------------------------------------------------------
Function DESTDA(dDtIni,dDtFin)
Local	 aTMP		:= {}
 
Default dDtIni	:= CTOD("  /  /   ")
Default dDtFin	:= CTOD("  /  /   ")

If Empty(dDtIni)
	ApagaTemp(aTMP)
Else	
	aTMP := GeraTemp()
	Processa({||ProDESTDA(dDtIni,dDtFin,aTMP)})
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} 

@description Processa os registros para gerar o arquivo da DESTDA 
@author Mauro A. Gonçalves
@since 21/01/2016
@version 11.80
@param	dDtIni -> Data Incial
		dDtFin -> Data Final

/*/
//-------------------------------------------------------------------
Static Function ProDESTDA(dDtIni,dDtFin,aTMP)
Local cRessarST		:= Getnewpar("MV_RESST","")
Local cCombusST		:= Getnewpar("MV_COMBST","")	
Local cTransfST		:= Getnewpar("MV_TRANFST","")
Local cSubTrib		:= AllTrim(IIf(FindFunction("GETSUBTRIB"), GetSubTrib(), SuperGetMv("MV_SUBTRIB")))
Local nI				:= 0
Local nTot0002		:= 0
Local nTotG600		:= 0
Local nTotG605		:= 0      
Local nTotG610		:= 0
Local nTotG615		:= 0      
Local nTotG620		:= 0
Local nTotG625		:= 0      
Local cSelect			:= "%"
Local cFrom			:= "%"
Local cWhere			:= "%"
Local cFrom1			:= "%"
Local cWhere1			:= "%"
Local cAliasQry		:= "SFT"
Local lFTCODRSEF		:=	SFT->(FieldPos("FT_CODRSEF")) > 0
Local cMvCODRSEF		:= SuperGetMv("MV_CODRSEF", .F., "'','100'")

cMvCODRSEF  := IIF(Empty(cMvCODRSEF), "'','100'", cMvCODRSEF)

If TcSrvType()<>"AS/400"

	cSelect	+= "SFT.*, SF4.F4_CONSUMO, SF4.F4_ATUATF, SF4.F4_ANTICMS "
	cSelect	+= "%" 
	
	cFrom		+=	RetSQLName("SFT") + " SFT "
	cFrom		+=	"LEFT JOIN " + RetSqlName("SD1") + " SD1 ON(SD1.D1_FILIAL='" + xFilial("SD1") + "' AND SD1.D1_DOC=SFT.FT_NFISCAL AND SD1.D1_SERIE=SFT.FT_SERIE AND SD1.D1_FORNECE=SFT.FT_CLIEFOR AND SD1.D1_LOJA=SFT.FT_LOJA AND SD1.D1_COD=SFT.FT_PRODUTO AND SD1.D1_ITEM=SFT.FT_ITEM AND SD1.D_E_L_E_T_=' ') "
	cFrom		+=	"LEFT JOIN " + RetSqlName("SF4") + " SF4 ON(SF4.F4_FILIAL='" + xFilial("SF4") + "' AND SF4.F4_CODIGO=SD1.D1_TES AND SF4.D_E_L_E_T_=' ') "
	cFrom    	+= "%" 
	
	cWhere		+=	"SFT.FT_FILIAL = '" + xFilial("SFT") + "' And "
	cWhere		+=	"SFT.FT_ENTRADA Between '" + DtoS(dDtIni) + "' And '" + DtoS(dDtFin) + "' And "	
	cWhere 	+=	"SFT.FT_CFOP NOT IN('1601','1602','1605','5601','5602','5605') And "
	cWhere		+=	"SFT.D_E_L_E_T_ = ''"
	cWhere   	+= "%"

	cFrom1		+=	RetSQLName("SFT") + " SFT "
	cFrom1		+=	"LEFT JOIN " + RetSqlName("SD2") + " SD2 ON(SD2.D2_FILIAL='" + xFilial("SD2") + "' AND SD2.D2_DOC=SFT.FT_NFISCAL AND SD2.D2_SERIE=SFT.FT_SERIE AND SD2.D2_CLIENTE=SFT.FT_CLIEFOR AND SD2.D2_LOJA=SFT.FT_LOJA AND SD2.D2_COD=SFT.FT_PRODUTO AND SD2.D2_ITEM=SFT.FT_ITEM AND SD2.D_E_L_E_T_=' ') "
	cFrom1		+=	"LEFT JOIN " + RetSqlName("SF4") + " SF4 ON(SF4.F4_FILIAL='" + xFilial("SF4") + "' AND SF4.F4_CODIGO=SD2.D2_TES AND SF4.D_E_L_E_T_=' ')
	cFrom1    	+= "%" 
	
	cWhere1	+=	"SFT.FT_FILIAL = '" + xFilial("SFT") + "' And "
	cWhere1	+=	"SFT.FT_ENTRADA Between '" + DtoS(dDtIni) + "' And '" + DtoS(dDtFin) + "' And "	
	cWhere1	+=	"SFT.FT_CFOP > '5' And "
	cWhere1 	+= 	"SFT.FT_CODISS='" + Space(TamSx3('FT_CODISS')[1]) + "' And "

	If lFTCODRSEF
		cWhere1 += "((SF3.FT_ESPECIE IN ('SPED','CTE','NFCE') AND SF3.FT_CODRSEF IN(" + cMvCODRSEF + ")) OR SF3.FT_ESPECIE NOT IN ('SPED','CTE','NFCE')) And "
	EndIf

	cWhere1	+=	"SFT.D_E_L_E_T_ = ''"
	cWhere1   	+= "%"
	
	If (TcSrvType ()<>"AS/400")
	
		cAliasQry	:=	GetNextAlias()

    	BeginSql Alias cAliasQry
			
			COLUMN FT_EMISSAO AS DATE
			COLUMN FT_ENTRADA AS DATE
			COLUMN FT_DTCANC AS DATE
	    	
			SELECT 
				%Exp:cSelect%
			FROM
				%Exp:cFrom%
			WHERE 
				%Exp:cWhere%
			
			UNION

			SELECT 
				%Exp:cSelect%
			FROM 
				%Exp:cFrom1%
			WHERE 
				%Exp:cWhere1%			
			
			ORDER BY 
				1,2,3,4,5,6,7,8
				
		EndSql

	Endif	

Endif    

Gera0002(cSubTrib,@nTot0002)

Do While !((cAliasQry)->(Eof()))
		
	GeraG600(cAliasQry,@nTotG600,@nTotG605)

	GeraG610(cAliasQry,@nTotG610,@nTotG615)

	GeraG620(cAliasQry,@nTotG620,@nTotG625)
	
	(cAliasQry)->(dbSkip())
Enddo

GeraBlocoG()                      					

(cAliasQry)->(DbCloseArea())

//Posiciona as tabelas no inicio 
For nI := 1 To Len(aTMP)
	(aTMP[nI][2])->(DbGoTop())
Next	                       

Return Nil				

//-------------------------------------------------------------------
/*/{Protheus.doc} 

@description Gera 0002 
@author Mauro A. Gonçalves
@since 21/01/2016
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function Gera0002(cSubTrib,nTot0002)
Local nPos		:= 0
Local cUf		:= ""
Local cIE_ST	:= ""

cSubTrib += "/" //Barra colocada para pegar a última inscrição quando não houver a barra final
While Len(cSubTrib)>0
	nPos := At("/",cSubTrib)
	If nPos==1
		cSubTrib := AllTrim(SubStr(cSubTrib,nPos+1,Len(cSubTrib)))
		Loop
	Endif			
	cUf			:= Left(cSubTrib,2)
	cIE_ST		:= SubStr(cSubTrib,3,nPos-3)
	cSubTrib	:= AllTrim(SubStr(cSubTrib,nPos+1,Len(cSubTrib)))
	L02->(DbSetOrder(1))
	dbSelectArea("L02")   
	RecLock("L02",.T.)		
	L02->UF	:= cUf
	L02->IE_ST	:= cIE_ST
	MsUnlock()
	nTot0002++
Enddo 
L02->(DbGoTop())

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} 

@description Gera G600 e G605 
@author Mauro A. Gonçalves
@since 21/01/2016
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function GeraG600(cAliasQry,nTotG600,nTotG605)
Local cRef			:= ""
Local nIND_SIT	:= "0"
Local nVlrNF		:= 0

//entradas interestaduais
If Substr((cAliasQry)->FT_CFOP,1,1) == "2" .And. ((cAliasQry)->FT_ICMSCOM>0 .Or. (cAliasQry)->FT_VALANTI > 0)  
	If (cAliasQry)->FT_ICMSCOM > 0  //Diferencial alíquota
		nVlrNF := (cAliasQry)->FT_ICMSCOM
		If (cAliasQry)->F4_ATUATF == "S" //Ativo
			nIND_SIT := "0"
		Endif
		If	(cAliasQry)->F4_CONSUMO == "S" //Uso e consumo
			nIND_SIT := "1"
		EndIf
	Endif
	If (cAliasQry)->F4_ANTICMS = "1" .And. (cAliasQry)->FT_VALANTI > 0
		nVlrNF		:= (cAliasQry)->FT_VALANTI //Antecipação
		nIND_SIT	:= "2"
	Endif
	//LINHA G600: TOTALIZADORES ICMS ANTECIPAÇÃO E DIFERENCIAL DE ALÍQUOTAS ENTRADAS			
	dbSelectArea("G01")
	G01->(DbSetOrder(1))
	If !G01->(dbSeek("G600"))
		RecLock("G01",.T.)
		REF			:= StrZero(Recno(),4)
		LINHA		:= "G600"
		TOTNFANT	:= nVlrNF
		TOTAJANT	:= 0
		TOTDCANT	:= nVlrNF
	Else			
		RecLock("G01",.F.)
		TOTNFANT	+= nVlrNF
		TOTDCANT	+= nVlrNF
		nTotG600++
	Endif	
	cRef := REF
	MsUnlock()
	//LINHA G605: ANTECIPAÇÃO OU DIFERENCIAL POR UF
	If !G01->(dbSeek("G605"+nIND_SIT))
		RecLock("G01",.T.)		
		REF			:= cRef
		LINHA		:= "G605"
		INDSIT		:= nIND_SIT
		TOTNFANT	:= nVlrNF
		TOTAJANT	:= 0
		TOTDCANT	:= nVlrNF
   		nTotG605++
	Else
		RecLock("G01",.F.)
		TOTNFANT	+= nVlrNF
		TOTDCANT	+= nVlrNF
	Endif
	MsUnlock()
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} 

@description Gera G610 e G615 
@author Mauro A. Gonçalves
@since 21/01/2016
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function GeraG610(cAliasQry,nTotG610,nTotG615)
Local	cRef	:= ""

//Saídas/Valor partilha
If SFT->(FieldPos("FT_DIFAL"))>0 .And. Substr((cAliasQry)->FT_CFOP,1,1)=="6" .And. (cAliasQry)->FT_DIFAL>0 
	//LINHA G610: TOTALIZADOR ICMS DE PARTILHA NA VENDA INTERESTADUAL PARA CONSUMIDOR FINAL
	G02->(DbSetOrder(1))
	dbSelectArea("G02")   
	If !G02->(dbSeek("G610"))
		RecLock("G02",.T.)		
		REF			:= StrZero(Recno(),4)
		LINHA		:= "G610"
		TOTNFPAR	:= (cAliasQry)->FT_DIFAL
		TOTAJPAR	:= 0
		TOTDCPAR	:= (cAliasQry)->FT_DIFAL
		nTotG610++
	Else			
		RecLock("G02",.F.)
		TOTNFPAR	+= (cAliasQry)->FT_DIFAL
		TOTDCPAR	+= (cAliasQry)->FT_DIFAL
	Endif	
	cRef := REF
	MsUnlock()
	//LINHA G615: ICMS DE PARTILHA POR UF NA VENDA INTERESTADUAL PARA CONSUMIDOR FINAL			
	cUf	:= (cAliasQry)->FT_ESTADO
	If !G02->(dbSeek("G615"+cUF))
		RecLock("G02",.T.)		
		REF			:= cRef
		LINHA		:= "G615"
		UF 			:= cUF
		TOTNFPAR	:= (cAliasQry)->FT_DIFAL
		TOTAJPAR	:= 0
		TOTDCPAR	:= (cAliasQry)->FT_DIFAL
   		nTotG615++
	Else
		RecLock("G02",.F.)
		TOTNFPAR	+= (cAliasQry)->FT_DIFAL
		TOTDCPAR	+= (cAliasQry)->FT_DIFAL
	Endif
	MsUnlock()
Endif
Return
	
//-------------------------------------------------------------------
/*/{Protheus.doc} 

@description Gera G620 e G625 
@author Mauro A. Gonçalves
@since 21/01/2016
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function GeraG620(cAliasQry,nTotG620,nTotG625)
Local 	cUf			:= ""
Local	cIndTPST	:= ""
Local	cIndOper	:= ""
Local	cIndEmit	:= ""
Local	cEntSai	:= Substr((cAliasQry)->FT_CFOP,1,1)
Local	cRef		:= ""

//Entradas/Saidas interestaduais
If cEntSai$"26" .And. (cAliasQry)->FT_ICMSRET > 0 
	//Entradas interestaduais
	If cEntSai=="2" 
		cIndOper	:= "0"
	Endif
	//Saídas interestaduais
	If cEntSai=="6" 
		cIndOper	:= "1"
	Endif
	//Tipo de formulario
	If (cAliasQry)->FT_FORMUL=="S"	//Emissão própria 
		cIndEmit	:= "0"
	Else	
		cIndEmit	:= "1"				//Emissão por terceiros
	Endif
	cUf			:= (cAliasQry)->FT_ESTADO
	cIndTPST	:= "0"
	//LINHA G620: ICMS SUBSTITUIÇÃO TRIBUTÁRIA
	G03->(DbSetOrder(1))
	dbSelectArea("G03")   
	If !G03->(dbSeek("G620"+cIndOper+cIndEmit))
		RecLock("G03",.T.)		
		REF			:= StrZero(Recno(),4)
		LINHA		:= "G620"
		INDOPER	:= cIndOper
		INDEMIT	:= cIndEmit
		TOTNFST	:= (cAliasQry)->FT_ICMSRET
		TOTAJST	:= 0
		TOTDCST	:= (cAliasQry)->FT_ICMSRET
		TOTCBST	:= 0
   		cRef		:= G03->REF
	Else
		RecLock("G03",.F.)
		TOTNFST	+= (cAliasQry)->FT_ICMSRET
		TOTDCST	+= (cAliasQry)->FT_ICMSRET
   		cRef 		:= REF
	Endif
	MsUnlock()
	//LINHA G625: ST - SUBSTITUIÇÃO POR UF DE DESTINO		
	If !G03->(dbSeek("G625"+cIndOper+cIndEmit+cUF+cIndTPST))
		RecLock("G03",.T.)		
		REF			:= cref
		LINHA		:= "G625"
		INDOPER	:= cIndOper
		INDEMIT	:= cIndEmit
		UF			:= cUF
		INDTPST	:= cIndTPST
		TOTNFST	:= (cAliasQry)->FT_ICMSRET
		TOTAJST	:= 0
		TOTDCST	:= (cAliasQry)->FT_ICMSRET
		TOTCBST	:= 0
	Else
		RecLock("G03",.F.)
		TOTNFST	+= (cAliasQry)->FT_ICMSRET
		TOTDCST	+= (cAliasQry)->FT_ICMSRET
		MsUnlock()
	Endif
Endif		
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} 

@description Cria os arquivos temporários 
@author Mauro A. Gonçalves
@since 21/01/2016
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function GeraTemp()
Local aStru	:= {}
Local aTMP		:= {} 	 
Local cArq		:= ""   

//LINHA 0002: INSCRIÇÕES ESTADUAIS COMO CONTRIBUINTE SUBSTITUTOS EM OUTRA UF
aStru	:= {}
cArq	:= ""  
AADD(aStru,{"UF",		"C",002,0}) //Sigla da unidade da Federação do domicílio fiscal do contribuinte substituto
AADD(aStru,{"IE_ST",	"C",014,0}) //Inscrição estadual do participante emitente contribuinte-substituto na unidade da Federação do destinatário
cArq := CriaTrab(aStru)
dbUseArea(.T.,__LocalDriver,cArq,"L02")                      	
IndRegua("L02",cArq,"UF")
aAdd(aTMP, {cArq, Alias()})

//LINHA G600: TOTALIZADORES ICMS ANTECIPAÇÃO E DIFERENCIAL DE ALÍQUOTAS ENTRADAS			
//LINHA G605: ANTECIPAÇÃO OU DIFERENCIAL POR UF
aStru	:= {}
cArq	:= ""  
AADD(aStru,{"REF",		"C",004,0}) //
AADD(aStru,{"LINHA",		"C",004,0}) //
AADD(aStru,{"INDSIT",	"C",001,0}) //Indicador de situação de diferencial de aliquota e antecipação em operações interestaduais
AADD(aStru,{"TOTNFANT",	"N",015,2}) //Valor total das Antecipações ou Diferencial de Alíquotas destacados nas NFs de entradas interestaduais	
AADD(aStru,{"TOTAJANT",	"N",015,2}) //Valor total dos Ajustes das compras sujeitas a Antecipações ou Diferencial de Alíquotas nas entradas interestaduais	
AADD(aStru,{"TOTDCANT",	"N",015,2}) //Valor total a declarar de ICMS das Antecipações ou Diferencial de Alíquotas nas entradas interestaduais	
cArq := CriaTrab(aStru)
dbUseArea(.T.,__LocalDriver,cArq,"G01")                      	
cIndA	:=	Padr(cArq,7)+"A"
cIndB	:=	Padr(cArq,7)+"B"
IndRegua("G01",cIndA,"LINHA+INDSIT+REF")
IndRegua("G01",cIndB,"REF+LINHA+INDSIT")
dbClearIndex()
OrdListAdd(cIndA+OrdBagExt())
OrdListAdd(cIndB+OrdBagExt())
dbSetOrder(1)
aAdd(aTMP,{cArq,Alias()})

//LINHA G610: TOTALIZADOR ICMS DE PARTILHA NA VENDA INTERESTADUAL PARA CONSUMIDOR FINAL
//LINHA G615: ICMS DE PARTILHA POR UF NA VENDA INTERESTADUAL PARA CONSUMIDOR FINAL			
aStru	:= {}
cArq	:= ""  
AADD(aStru,{"REF",		"C",004,0}) //
AADD(aStru,{"LINHA",		"C",004,0}) //
AADD(aStru,{"UF",			"C",002,0}) //Sigla da unidade da Federação de destino das operações interestaduais
AADD(aStru,{"TOTNFPAR",	"N",015,2}) //Valor da partilha do ICMS nas vendas interestaduais para consumidor final por UF destacado nas NFs  
AADD(aStru,{"TOTAJPAR",	"N",015,2}) //Valor dos Ajustes na partilha do ICMS nas vendas interestaduais para consumidor final por UF  
AADD(aStru,{"TOTDCPAR",	"N",015,2}) //Valor a declarar  na partilha do ICMS nas vendas interestaduais para consumidor final por UF  
cArq := CriaTrab(aStru)
dbUseArea(.T.,__LocalDriver,cArq,"G02")                      	
cIndA	:=	Padr(cArq,7)+"A"
cIndB	:=	Padr(cArq,7)+"B"
IndRegua("G02",cIndA,"LINHA+UF+REF")
IndRegua("G02",cIndB,"REF+LINHA+UF")
dbClearIndex()
OrdListAdd(cIndA+OrdBagExt())
OrdListAdd(cIndB+OrdBagExt())
dbSetOrder(1)
aAdd(aTMP,{cArq,Alias()})

//LINHA G620: ICMS SUBSTITUIÇÃO TRIBUTÁRIA
//LINHA G625: ST - SUBSTITUIÇÃO POR UF DE DESTINO		
aStru	:= {}
cArq	:= ""  
AADD(aStru,{"REF",		"C",004,0}) //
AADD(aStru,{"LINHA",		"C",004,0}) //
AADD(aStru,{"INDOPER",	"C",001,0}) //Indicador de totalização da operações interestaduais
AADD(aStru,{"INDEMIT",	"C",001,0}) //Indicador do emitente do documento fiscal
AADD(aStru,{"UF",		 	"C",002,0}) //Indicador de totalização da operações interestaduais
AADD(aStru,{"INDTPST",	"C",001,0}) //Indicador do emitente do documento fiscal
AADD(aStru,{"TOTNFST",	"N",015,2}) //Valor da partilha do ICMS nas vendas interestaduais para consumidor final por UF destacado nas NFs  
AADD(aStru,{"TOTAJST",	"N",015,2}) //Valor dos Ajustes na partilha do ICMS nas vendas interestaduais para consumidor final por UF  
AADD(aStru,{"TOTDCST",	"N",015,2}) //Valor a declarar  na partilha do ICMS nas vendas interestaduais para consumidor final por UF  
AADD(aStru,{"TOTCBST",	"N",015,2}) //Valor total referente a ST de combustível  
cArq := CriaTrab(aStru)
dbUseArea(.T.,__LocalDriver,cArq,"G03")                      	
cIndA	:=	Padr(cArq,7)+"A"
cIndB	:=	Padr(cArq,7)+"B"
//IndRegua("G03",cIndA,"LINHA+INDOPER+INDEMIT+REF+UF+INDTPST")
IndRegua("G03",cIndA,"LINHA+INDOPER+INDEMIT+UF+INDTPST")
IndRegua("G03",cIndB,"REF+LINHA+INDOPER+INDEMIT+UF+INDTPST")
dbClearIndex()
OrdListAdd(cIndA+OrdBagExt())
OrdListAdd(cIndB+OrdBagExt())
dbSetOrder(1)
aAdd(aTMP,{cArq,Alias()})

//Registros do bloco G
aStru	:= {}
cArq	:= ""  
AADD(aStru,{"LINHA","C",500,0})
cArq := CriaTrab(aStru)
dbUseArea(.T.,__LocalDriver,cArq,"G99")                      	
aAdd(aTMP,{cArq,Alias()})

Return aTMP

//-------------------------------------------------------------------
/*/{Protheus.doc} 

@description Apaga os arquivos temporários 
@author Mauro A. Gonçalves
@since 21/01/2016
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function ApagaTemp(aTMP)
Local nI := 0

For nI := 1 To Len(aTMP)
	DbSelectArea(aTMP[nI][2])
	(aTMP[nI][2])->(DbCloseArea())
	Ferase(aTMP[nI][1]+GetDBExtension())
	Ferase(aTMP[nI][1]+OrdBagExt())	
Next	                       
Return

Static Function GeraBlocoG()
Local nI 		:= 0
Local cAliasG := ""
Local cLinha	:= ""           					

For nI:=1 to 3
	cAliasG := "G0"+Str(nI,1)
	(cAliasG)->(DbSetOrder(2))
	DbSelectArea(cAliasG)
	(cAliasG)->(DbGoTop())
	While !EOF()
		Do Case
			Case (cAliasG)->LINHA=="G600"
				cLinha	 := "|"+LINHA+"|"+ConvVal(TOTNFANT)+"|"+ConvVal(TOTAJANT)+"|"+ConvVal(TOTDCANT)+"|"	
			Case (cAliasG)->LINHA=="G605"
				cLinha	 := "|"+LINHA+"|"+INDSIT+"|"+ConvVal(TOTNFANT)+"|"+ConvVal(TOTAJANT)+"|"+ConvVal(TOTDCANT)+"|"
			Case (cAliasG)->LINHA=="G610"
				cLinha	 := "|"+LINHA+"|"+ConvVal(TOTNFPAR)+"|"+ConvVal(TOTAJPAR)+"|"+ConvVal(TOTDCPAR)+"|"
			Case (cAliasG)->LINHA=="G615"
				cLinha	 := "|"+LINHA+"|"+UF+"|"+ConvVal(TOTNFPAR)+"|"+ConvVal(TOTAJPAR)+"|"+ConvVal(TOTDCPAR)+"|"
			Case (cAliasG)->LINHA=="G620"
				cLinha	 := "|"+LINHA+"|"+INDOPER+"|"+INDEMIT+"|"+ConvVal(TOTNFST)+"|"+ConvVal(TOTAJST)+"|"+ConvVal(TOTDCST)+"|"
			Case (cAliasG)->LINHA=="G625"
				cLinha	 := "|"+LINHA+"|"+UF+"|"+INDTPST+"|"+ConvVal(TOTNFST)+"|"+ConvVal(TOTAJST)+"|"+ConvVal(TOTDCST)+"|"+ConvVal(TOTCBST)+"|"
		EndCase			
		DbSelectArea("G99")
		RecLock("G99",.T.)
		G99->LINHA := cLinha
		MsUnlock()
		DbSelectArea(cAliasG)
		(cAliasG)->(DbSkip())
	Enddo
Next	
	
Return	
			
Static Function ConvVal(nVal)
Return AllTrim(TRANSFORM(nVal,"@E 99999999999.99"))
			