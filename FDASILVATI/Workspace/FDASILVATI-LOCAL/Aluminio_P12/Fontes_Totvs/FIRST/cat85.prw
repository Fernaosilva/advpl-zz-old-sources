#Include "Protheus.Ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCAT85TMP  บAutor  ณDaniel A.M.Moreira  บ Data ณ 20/08/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta a estrutura das notas fiscais a serem apresentadas    บฑฑ
ฑฑบ          ณcabecalho - itens                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณCAT85                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CAT85TMP(dDataIni,dDataFin)

Local aTemp 	:= GeraTmp85(dDataIni,dDataFin)

Local cAliasSF3	:= "SF3"
Local cMvSerie	:= ""
Local cSerie	:= ""
Local cCNPJ		:= ""
Local cNome 	:= ""
Local cEnd		:= ""
Local cBairro	:= ""
Local cMun		:= ""
Local cUF		:= ""
Local cCep		:= ""
Local cFone		:= ""           
Local cTipo		:= ""
Local cData		:= ""

Local lQuery	:= .F.
Local lImpItens	:= .T.

Local nDesc		:= 0
Local nId		:= 0
Local nItem		:= 0

#IFDEF TOP

	Local aCamposSF3	:= {}
	Local aStruSF3		:= {}
	
	Local cQuery		:= ""
	Local cCmpQry		:= ""
	
	Local nX			:= 0

#ELSE

	Local cArqInd		:= ""
	Local cChave		:= ""
	Local cFiltro		:= ""
	
#ENDIF

//Buscando conteudo do parametro MV_SERIE, onde devera ser verificado varias vezes porque podem  existir varios 
//parametros MV_SERIE Exemplo MV_SERIE0, MV_SERIE1, MV_SERIE2, MV_SERIE3.
/*
DbSelectArea("SX6")
SX6->(DbSetOrder(1))

SX6->(DbGoTop())
SX6->(DbSeek(xFilial("SX6")+"MV_SERIE"))

While !SX6->(Eof()) .And. xFilial ("SX6")==SX6->X6_FIL .And. "MV_SERIE"$SX6->X6_VAR
	cMvSerie += Iif(Right(Alltrim(cMvSerie),1) == "/",Alltrim(SX6->X6_CONTEUD),Alltrim(SX6->X6_CONTEUD)+"/")
	DbSkip()
Enddo
*/

DbSelectArea("SX6")
cMvSerie := GetMv("Mv_Serie")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcessamento dos documentos Fiscais                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SF3")
SF3->(dbSetOrder(1))

cArqInd	:=	CriaTrab(NIL,.F.)
cChave	:=	"DTOS(F3_ENTRADA)+F3_SERIE+F3_NFISCAL+F3_TIPO+F3_CLIEFOR"
cFiltro :=  "F3_FILIAL == '" + xFilial("SF3") + "' .AND. "
cFiltro	+=	"DtoS(F3_ENTRADA) >= '" + DtoS(dDataIni) + "' .And. DtoS(F3_ENTRADA) <= '" + DtoS(dDataFin) + "' .And. "
cFiltro	+= 	"SUBSTR(F3_CFO,1,1) >= '5' .And. "
   	cFiltro	+=	"F3_TIPO$'NDB ' .And. "
cFiltro	+=	"Empty(F3_CODISS) "
	
IndRegua(cAliasSF3,cArqInd,cChave,,cFiltro,"Selecionando Registros")
#IFNDEF TOP
	DbSetIndex(cArqInd+OrdBagExt())
#ENDIF                
(cAliasSF3)->(dbGotop())

DbSelectArea(cAliasSF3)
ProcRegua(LastRec())
(cAliasSF3)->(DbGoTop())

While (cAliasSF3)->(!Eof())                  

	IncProc()

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica o cliente do movimentoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cCNPJ		:= ""
	cNome 		:= ""
	cEnd		:= ""
	cBairro		:= ""
	cMun		:= ""
	cUF			:= ""
	cCep		:= ""
	cFone		:= ""    
	cTipo		:= ""
	cData		:= ""
	nDesc		:= 0        
	lImpItens 	:= .T.
			
	If !((cAliasSF3)->F3_TIPO) $ "DB"
		
		DbSelectArea("SA1")
		SA1->(dbSetOrder(1))

		If !(SA1->(dbSeek(xFilial("SA1")+(cAliasSF3)->F3_CLIEFOR)))
			(cAliasSF3)->(dbSkip())
			Loop
		Endif 
		cCNPJ	:= Alltrim(DelChar(SA1->A1_CGC,{"-","."}))
		cNome 	:= Alltrim(SA1->A1_NOME)           
		cEnd	:= Alltrim(SA1->A1_END)
		cBairro	:= Alltrim(SA1->A1_BAIRRO)
		cMun	:= Alltrim(SA1->A1_MUN)
		cUF		:= Alltrim(SA1->A1_EST)
		cCep	:= Alltrim(SA1->A1_CEP)
		cFone	:= Alltrim(SubStr(DelChar(SA1->A1_FONE,{"-","(",")"}),1,8))
		cTipo	:= Alltrim(SA1->A1_TIPO)
	Endif
	             	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCabecalho do documentoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cData	:= StrZero(Day((cAliasSF3)->F3_ENTRADA),2)+"/"+StrZero(Month((cAliasSF3)->F3_ENTRADA),2)+"/"+StrZero(Year((cAliasSF3)->F3_ENTRADA),4)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPosiciona tabela SF2  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	DbSelectArea("SF2")
	SF2->(dbSetOrder(1))

	SF2->(MsSeek(xFilial("SF2")+AllTrim((cAliasSF3)->F3_NFISCAL)+(cAliasSF3)->F3_SERIE+(cAliasSF3)->F3_CLIEFOR))

	cSerie:=SubStr(cMvSerie,Iif(At(SubStr((cAliasSF3)->F3_SERIE,1,3),cMvSerie)>0,At(SubStr((cAliasSF3)->F3_SERIE,1,3),cMvSerie)+5,At(SubStr((cAliasSF3)->F3_SERIE,1,3),cMvSerie)+6),2)
	
	If !NF1->(dbSeek(cData+RetNf((cAliasSF3)->F3_NFISCAL,9,"N")+cSerie+cCNPJ))
		RecLock("NF1",.T.)
		
		nId += 1
		lImpItens := .T.
		cSerie:=SubStr(cMvSerie,Iif(At(SubStr((cAliasSF3)->F3_SERIE,1,3),cMvSerie)>0,At(SubStr((cAliasSF3)->F3_SERIE,1,3),cMvSerie)+5,At(SubStr((cAliasSF3)->F3_SERIE,1,3),cMvSerie)+6),2)
				
		NF1->ID_CAB		:= StrZero(nId,15)
		NF1->SERIE   	:= cSerie
		NF1->ESPECIE	:= Alltrim((cAliasSF3)->F3_ESPECIE)
		NF1->NF       	:= RetNf((cAliasSF3)->F3_NFISCAL,9,"N")
		NF1->EMISSAO  	:= StrZero(Day((cAliasSF3)->F3_ENTRADA),2)+"/"+StrZero(Month((cAliasSF3)->F3_ENTRADA),2)+"/"+StrZero(Year((cAliasSF3)->F3_ENTRADA),4)
		NF1->SAIDA    	:= StrZero(Day((cAliasSF3)->F3_ENTRADA),2)+"/"+StrZero(Month((cAliasSF3)->F3_ENTRADA),2)+"/"+StrZero(Year((cAliasSF3)->F3_ENTRADA),4)
		NF1->CNPJCPF  	:= cCNPJ
		NF1->NOME     	:= cNome
		NF1->ENDERECO 	:= Alltrim(Substr(cEnd,1,At(" ",cEnd))+Substr(cEnd,At(" ",cEnd)+1,(At(",",cEnd)-At(" ",cEnd))-1))
		NF1->NUMERO   	:= Replicate("0",5-Len(Alltrim(Substr(cEnd,At(",",cEnd)+1,Len(AllTrim(cEnd))))))+Alltrim(Substr(cEnd,At(",",cEnd)+1,Len(AllTrim(cEnd))))
		NF1->BAIRRO  	:= cBairro
		NF1->CIDADE  	:= cMun
		NF1->UF       	:= cUF
		NF1->CEP      	:= cCep
		NF1->TELEFONE 	:= cFone
		NF1->TIPO		:= cTipo
		NF1->VLPRODUT  	:= (cAliasSF3)->F3_VALCONT + (cAliasSF3)->F3_VALOBSE - (cAliasSF3)->F3_DESPESA
		NF1->VLDESC  	:= (cAliasSF3)->F3_VALOBSE
		NF1->VLFRETE  	:= SF2->F2_FRETE
		NF1->VLSEGURO 	:= 0
		NF1->VLDESPESA 	:= (cAliasSF3)->F3_DESPESA - SF2->F2_FRETE
		NF1->VLTOTAL  	:= (cAliasSF3)->F3_VALCONT 
		NF1->PRECVISTA	:= (cAliasSF3)->F3_VALCONT
		NF1->PRECFINAL	:= (cAliasSF3)->F3_VALCONT
		
		MsUnLock()
	Else
		RecLock("NF1",.F.)	
		NF1->VLPRODUT  	+= (cAliasSF3)->F3_VALCONT
		NF1->VLDESC  	+= (cAliasSF3)->F3_VALOBSE
		NF1->VLDESPESA 	+= (cAliasSF3)->F3_DESPESA
		NF1->VLTOTAL  	+= (cAliasSF3)->F3_VALCONT
		NF1->PRECVISTA	+= (cAliasSF3)->F3_VALCONT
		NF1->PRECFINAL	+= (cAliasSF3)->F3_VALCONT
		MsUnLock()
		
		lImpItens := .F.
	Endif

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPosiciona tabela SD2/SB1  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DbSelectArea("SD2")
	SD2->(dbSetOrder(1))
	If SD2->(MsSeek(xFilial("SD2")+AllTrim((cAliasSF3)->F3_NFISCAL)+(cAliasSF3)->F3_SERIE+(cAliasSF3)->F3_CLIEFOR))
	
	 	nItem := 0
	 	
	 	While lImpItens .And. !SD2->(Eof()) .And. D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA == xFilial("SF3")+AllTrim((cAliasSF3)->F3_NFISCAL)+(cAliasSF3)->F3_SERIE+(cAliasSF3)->F3_CLIEFOR
			
			If SD2->D2_BASEISS == 0 .And. SD2->D2_VALISS == 0
				
				DbSelectArea("SB1")
				SB1->(dbSetOrder(1))
				If SB1->(MsSeek(xFilial("SB1")+SD2->D2_CODPROD))	
			
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณItens do movimento        ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					RecLock("NF2",.T.)
					
					nItem ++
					NF2->ID_CAB		:= StrZero(nId,15)                                     
					NF2->ITEM 		:= StrZero(nItem,3)
					NF2->CODPROD 	:= Alltrim(SB1->B1_CODPROD)
					NF2->TIPREC  	:= Iif((cAliasSF3)->F3_ICMSRET>0,"3",Iif((cAliasSF3)->F3_VALIPI>0,"2","1"))
					NF2->DESCR   	:= Alltrim(SB1->B1_DESCRI)
					NF2->QTDE    	:= SD2->D2_QUANT
					NF2->VLUNIT   	:= SD2->D2_PRCUNI//+SD2->D2_VALDESC
					NF2->VLTOTAL  	:= SD2->D2_TOTAL//+SD2->D2_VALDESC
				
					MsUnLock()	
				Endif
			Endif
			SD2->(dbSkip())
		Enddo	
	Endif
	(cAliasSF3)->(dbSkip())
Enddo          

If !lQuery
	RetIndex("SF3")	
	dbClearFilter()	
	Ferase(cArqInd+OrdBagExt())
Else
	dbSelectArea(cAliasSF3)
	dbCloseArea()
Endif

Return(aTemp)                       
                          
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGeraTmp85 บAutor  ณLuciana Pires       บ Data ณ 14/01/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria as tabelas temporarias                                 บฑฑ
ฑฑบ          ณcabecalho - itens                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณaTemp: [01] Alias do temporario                             บฑฑ
ฑฑบ          ณ       [02] Nome fisico da tabela temporaria                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณCAT85                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GeraTmp85()

Local aTemp 	:= {}
Local aCab		:= {}
Local aItens 	:= {}

Local cArqCab	:= ""
Local cArqIte	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCabecalho do documento fiscalณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AADD(aCab,{"ID_CAB"		,"C",015,0})
AADD(aCab,{"SERIE"		,"C",002,0})
AADD(aCab,{"ESPECIE"	,"C",005,0})
AADD(aCab,{"NF"			,"C",009,0})
AADD(aCab,{"EMISSAO"	,"C",010,0})
AADD(aCab,{"SAIDA"		,"C",010,0})
AADD(aCab,{"CNPJCPF"	,"C",014,0})
AADD(aCab,{"NOME"		,"C",060,0})
AADD(aCab,{"ENDERECO"	,"C",060,0})
AADD(aCab,{"NUMERO"		,"C",005,0})
AADD(aCab,{"BAIRRO"		,"C",030,0})
AADD(aCab,{"CIDADE"		,"C",030,0})
AADD(aCab,{"UF"			,"C",002,0})
AADD(aCab,{"CEP"		,"C",008,0})
AADD(aCab,{"TELEFONE"	,"C",010,0})
AADD(aCab,{"TIPO"		,"C",001,0})
AADD(aCab,{"VLPRODUT"	,"N",018,2})
AADD(aCab,{"VLDESC"		,"N",018,2})
AADD(aCab,{"VLFRETE"	,"N",018,2})
AADD(aCab,{"VLSEGURO"	,"N",018,2})
AADD(aCab,{"VLDESPESA"	,"N",018,2})
AADD(aCab,{"VLTOTAL"	,"N",018,2})
AADD(aCab,{"PRECVISTA"	,"N",018,0})
AADD(aCab,{"PRECFINAL"	,"N",018,0})
cArqCab	:=	CriaTrab(aCab)
dbUseArea(.T.,__LocalDriver,cArqCab,"NF1")
IndRegua("NF1",cArqCab,"EMISSAO+NF+SERIE+CNPJCPF")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณItens do documento fiscal    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AADD(aItens,{"ID_CAB"	,"C",015,0})
AADD(aItens,{"ITEM"		,"C",003,0})
AADD(aItens,{"CODPROD"	,"C",015,0})
AADD(aItens,{"TIPREC"	,"C",001,0})
AADD(aItens,{"DESCR"	,"C",120,0})
AADD(aItens,{"QTDE"		,"N",014,3})
AADD(aItens,{"VLUNIT"	,"N",018,2})
AADD(aItens,{"VLTOTAL"	,"N",018,2})
cArqIte	:=	CriaTrab(aItens)
dbUseArea(.T.,__LocalDriver,cArqIte,"NF2")
IndRegua("NF2",cArqIte,"ID_CAB+ITEM")

aTemp	:=	{{cArqCab,"NF1"},{cArqIte,"NF2"}}

Return(aTemp)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao   ณDelArq85   บAutor  ณ Luciana Pires      บ Data ณ 14/01/2008  บฑฑ
ฑฑฬอออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.    ณApaga arquivos temporarios criados para gerar o arquivo      บฑฑ
ฑฑบ         ณMagnetico                                                    บฑฑ
ฑฑฬอออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso      ณCAT85                                                        บฑฑ
ฑฑศอออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function DelArq85(aDelArqs)

Local aAreaDel	:= GetArea()

Local nI 		:= 0

For nI := 1 To Len(aDelArqs)

	If File(aDelArqs[ni,1]+GetDBExtension())
		dbSelectArea(aDelArqs[ni,2])
		dbCloseArea()
		Ferase(aDelArqs[ni,1]+GetDBExtension())
		Ferase(aDelArqs[ni,1]+OrdBagExt())
	Endif	

Next

RestArea(aAreaDel)

Return