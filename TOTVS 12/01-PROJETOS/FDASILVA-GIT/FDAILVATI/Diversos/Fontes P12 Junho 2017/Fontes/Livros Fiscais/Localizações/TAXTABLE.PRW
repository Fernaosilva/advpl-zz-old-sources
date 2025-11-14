#Include "Protheus.Ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTaxTable บAutor  ณWilliam Palma Alves  บ Data ณ 30/05/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta a estrutura da tabela temporแria para uso da SAFT de  บฑฑ
ฑฑบ          ณPortugal.                               			          บฑฑ
ฑฑบ          ณAliquotas - Regiใo                               			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSAFT - Portugal                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function TAXTABLE()

Local aTemp 		:= TaxTableTmp() 
Local aAliq 		:= {GetNewPar("MV_CMP21","4,5"),GetNewPar("MV_CMP23","8,12"),GetNewPar("MV_CMP22","15,21"),("0,0")}
Local lQuery		:= .F.
Local aTabela		:={}
Local cDescr		:= ""  
Local nAliq  		:=0
Local nX		    :=1
Local nSFF 			:= 0

#IFDEF TOP
	Local aCamposSFF	:= {}
	Local aStruSFF		:= {}
	Local nX			:= 0
#ELSE
	Local cArqInd		:= ""
	Local cChave		:= ""
	Local cFiltro		:= ""	
#ENDIF

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcessamento dos documentos Fiscais                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SFF")
dbSetOrder(1)

#IFDEF TOP
  
    If TcSrvType()<>"AS/400"
    
	    cAliasSFF	:= "POR"
	   	lQuery    	:= .T.
		aStruSFF  	:= SFF->(dbStruct())		
		
		cQuery:= "SELECT * "
   		cQuery+= " FROM " + RetSqlName("SFF") + xFilial("SFF")		
				
		cQuery 		:= ChangeQuery(cQuery)
    	
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSFF,.T.,.T.)

		For nSFF := 1 To Len(aStruSFF)
			If aStruSFF[nSFF][2] <> "C" .and. FieldPos(aStruSFF[nSFF][1]) > 0
				TcSetField(cAliasSFF,aStruSFF[nSFF][1],aStruSFF[nSFF][2],aStruSFF[nSFF][3],aStruSFF[nSFF][4])
			EndIf
		Next nSFF
	Else

#ENDIF
		cArqInd	:=	CriaTrab(NIL,.F.)
		cChave	:=	"FF_ALIQ+FF_REGIAO"
		cFiltro :=  "FF_FILIAL == '" + xFilial("SFF") 
			
		IndRegua(cAliasSFF,cArqInd,cChave,,cFiltro,"Selecionando Registros")
		#IFNDEF TOP
			DbSetIndex(cArqInd+OrdBagExt())
		#ENDIF                
		(cAliasSFF)->(dbGotop())

#IFDEF TOP
	Endif    
#ENDIF


dbSelectArea(cAliasSFF)
ProcRegua(LastRec())
(cAliasSFF)->(DbGoTop())

While (cAliasSFF)->(!Eof())                  

	IncProc()

	aTabela		:=PtgAliq((cAliasSFF)->FF_ALIQ,(cAliasSFF)->FF_REGIAO)
	
	
	RecLock("TMP",.T.)
    
    cRegiao	:=""
	If aTabela[02]=="1"
	   cRegiao :="IVACON"
	ElseIf aTabela[02]=="2"
	   cRegiao :="IVARAM"
	ElseIf aTabela[02]=="3"
	   cRegiao :="IVARAA"
	Else
		(cAliasSFF)->(dbSkip())
		Loop
	Endif

    cDescr	:=""
	For nX :=1 TO Len(aAliq)
	    If aTabela[01]=="1" 
		   cDescr 	:="Reduzida"
		   nAliq	:=(cAliasSFF)->FF_ALIQ
		   exit
	    ElseIf aTabela[01]=="2" 
		   cDescr 	:="Intermedia"	   
		   nAliq	:=(cAliasSFF)->FF_ALIQ
		   exit
	    ElseIf aTabela[01]=="3" 
		   cDescr 	:="Normal"
		   nAliq	:=(cAliasSFF)->FF_ALIQ
		   exit
	    ElseIf aTabela[01]=="4" 
		   cDescr 	:="Outras"
		   nAliq	:=(cAliasSFF)->FF_ALIQ
		   exit
		Endif   
	Next
	   
	TMP->REGIAO		:= cRegiao
	TMP->DESCR		:= cDescr
	TMP->ALIQ		:= nAliq
    TMP->TIPO		:= aTabela[01] 

	MsUnLock()				
	(cAliasSFF)->(dbSkip())
Enddo          

If !lQuery
	RetIndex("SFF")	
	dbClearFilter()	
	Ferase(cArqInd+OrdBagExt())
Else
	dbSelectArea(cAliasSFF)
	dbCloseArea()
Endif


Return(aTemp)                       



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTaxTableTmp บAutor  ณWilliam Palma Alves บ Data ณ 30/05/2008บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria as tabelas temporarias                                 บฑฑ
ฑฑบ          ณAliquotas - Regiใo                          				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSAFT - Portugal                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TaxTableTmp()

Local aTemp 	:= {}
Local aCab		:= {}

Local cArqCab	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCabecalho do documento fiscalณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AADD(aCab,{"REGIAO"		,"C",015,0})
AADD(aCab,{"ALIQ"  		,"N",TamSX3("FF_ALIQ")[01],0})
AADD(aCab,{"DESCR"		,"C",015,0})
AADD(aCab,{"TIPO"		,"C",001,0})
cArqCab	:=	CriaTrab(aCab)
dbUseArea(.T.,__LocalDriver,cArqCab,"TMP")
IndRegua("TMP",cArqCab,"REGIAO")

aTemp	:=	{{cArqCab,"TMP"}}

Return(aTemp)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao   ณTaxTableDel บAutor ณ William Palma Alves บ Data ณ 18/10/2007 บฑฑ
ฑฑฬอออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.    ณApaga arquivos temporarios criados para gerar o arquivo XML. บฑฑ
ฑฑฬอออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso      ณSAFT - Portugal                                              บฑฑ
ฑฑศอออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC Function TaxTableDel(aDelArqs)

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
