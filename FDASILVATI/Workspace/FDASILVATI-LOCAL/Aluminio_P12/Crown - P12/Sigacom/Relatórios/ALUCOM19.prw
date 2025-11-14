# INCLUDE "REPORT.CH"
# INCLUDE "PROTHEUS.CH"
# INCLUDE "TOPCONN.CH"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPROGRAMA: | ALUCOM19 ณAUTOR: ณAllan Bonfim           ณDATA: ณ 27/07/10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDESCRI€O:ณ Relat๓rio para anแlise de performance do compras - KPI's   ณฑฑ
ฑฑณ          ณ Suprimentos		                                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSINTAXE:  ณ Chamada padro para programas em RDMake. 		          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUSADO EM: ณ Compras - Aluminio                                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑณAllan Bonfim   ณ13/08/10ณConsiderar dados do PC ao inv้s da SC	      ณฑฑ 
ฑฑณAllan Bonfim   ณ29/09/10ณPuxar comprador dos Pedidos de Importa็ใo     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑณGilberto Franco   ณ11/06/2015ณInclusใo do nome do comprador	      ณฑฑ 
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/  

User Function ALUCOM19()
   
Local oReport 
Private _EOL	:= chr(13)+chr(10)  

If	FindFunction("TRepInUse") .And. TRepInUse() 
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณInterface de impressao                                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oReport := ReportDef()
	If !Empty(oReport:uParam)
		Pergunte(oReport:uParam,.F.)
	EndIf
	oReport:PrintDialog()
Else
    Aviso("KPI's Suprimentos","Esse relat๓rio estแ disponivel somente para as vers๕es R4 em diante.",{"Ok"})
   	oReport := ReportDef()
	If !Empty(oReport:uParam)
		Pergunte(oReport:uParam,.F.)
	EndIf
	oReport:PrintDialog()
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออปฑฑ
ฑฑบ MONTA ESTRUTURA DO RELATORIO                                          บฑฑ
ฑฑศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Static Function ReportDef()

Local oReport
Local oSection1
Local oSection2
Local _cPerg	:= "ALUCOM19"
                                 
oReport := TReport():New("ALUCOM19","KPI's Suprimentos" , _cPerg , {|oReport| PrintReport(oReport)} ,"KPI's Suprimentos - Nacionais e Importados")
oReport:SetLandscape()  
oReport:SetTotalInLine(.F.)  
                           
AjustSX1(_cPerg)
Pergunte(oReport:uParam,.F.)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFILIAL - SETOR 1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

oSection1 := TRSection():New(oReport,"FILIAL", "QUERY")
oSection1:NCLRBACK 	:= 13092807                                       
oSection1:lAutoSize	:= .F.   
dbSelectArea("SM0")

TRCell():New(oSection1,"C7_FILIAL", "QUERY", "",,02,.F.)
TRCell():New(oSection1,"NOMFILIAL","QUERY","",,50,.F.,{|| ALUCOM19A(QUERY->C7_FILIAL)}) 
oBreak := TRBreak():New(oSection1,oSection1:Cell("NOMFILIAL"),"")


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDADOS PEDIDO / SOLICITACAO - SETOR 2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     

oSection2 := TRSection():New(oSection1,"PEDIDOS","QUERY")
oSection2:lAutoSize	:= .F.     

*--------------------------------------------------------------*
* Allan Bonfim - 29/09/2010									   *
*--------------------------------------------------------------*
TRCell():New(oSection2,"C1_NUM",		"QUERY",	"S.C."				,,,.F. )
TRCell():New(oSection2,"C7_PRODUTO",	"QUERY",	"Produto"			,,,.F. )
TRCell():New(oSection2,"C1_SOLICIT",	"QUERY",	"Solicitante"		,"@!",,.F. )
TRCell():New(oSection2,"C1_EMISSAO",	"QUERY",	"Emissใo S.C."		,,,.F., {|| STOD(QUERY->C1_EMISSAO)})
TRCell():New(oSection2,"C1_DATALIB",	"QUERY",	"Libera. S.C."		,,,.F., {|| STOD(QUERY->C1_DATALIB)})
TRCell():New(oSection2,"C7_NUM",		"QUERY",	"Pedido"			,,,.F.)
TRCell():New(oSection2,"C7_EMISSAO",	"QUERY",	"Emis. Pedido"		,,,.F., {|| STOD(QUERY->C7_EMISSAO)})        
TRCell():New(oSection2,"CR_DTALIB1",	"QUERY",	"Dt. Lib. N1"		,,,.F.,{||STOD(QUERY->CR_DTALIB1)})    
TRCell():New(oSection2,"CR_DTALIB2",  	"QUERY",	"Dt. Lib. N2"		,,,.F.,{||STOD(QUERY->CR_DTALIB2)})
TRCell():New(oSection2,"CR_USRLIB1",  	"QUERY",	"Liber. N1"			,"@!",13,.F., {|| ALUCOM19B(QUERY->CR_USRLIB1,1)})
TRCell():New(oSection2,"CR_USRLIB2",  	"QUERY",	"Liber. N2"			,"@!",13,.F., {|| ALUCOM19B(QUERY->CR_USRLIB2,1)})
TRCell():New(oSection2,"C7_USER",  		"QUERY",	"Comprador"			,"@!",,.F., {|| ALUCOM19B(QUERY->C7_USER,1)})
TRCell():New(oSection2,"C7_USER",  		,	"Nome comp"			,"@!",,.F., {|| ALUCOM19B(QUERY->C7_USER,6)}) //Gilberto Franco - 11/06/2015 - Inclusใo nome do comprador                                                               
TRCell():New(oSection2,"DIFPCLIB",	  	"QUERY",	"P.C. - S.C."		,,,.F., {|| ALUCOM19B(QUERY->C7_EMISSAO,2)})
TRCell():New(oSection2,"DIFN1PC",	  	"QUERY",	"N1 - P.C."			,,,.F., {|| ALUCOM19B(QUERY->C7_EMISSAO,3)})
TRCell():New(oSection2,"DIFN2PC",	  	"QUERY",	"N2 - P.C."			,,,.F., {|| ALUCOM19B(QUERY->C7_EMISSAO,4)})
TRCell():New(oSection2,"DIFN2N1",	  	"QUERY",	"N2 - N1"	  		,,,.F., {|| ALUCOM19B(QUERY->C7_EMISSAO,5)})
*--------------------------------------------------------------*
                          
Return oReport
                                                             
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNOVO4     บAutor  ณMicrosiga           บ Data ณ  11/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a impressao do relatorio de acordo com os parametros    บฑฑ
ฑฑบ          ณdefinos.                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/ 

Static Function PrintReport(oReport)

Local oSection1 	:= 	oReport:Section(1)
Local oSection2 	:= 	oReport:Section(1):Section(1)   
Local _nCount		:= 	0        
Local _cFil			:=	""
    
oSection2:Cell("DIFPCLIB"):SetAlign("CENTER") //Alinhar a coluna DIFPCLIB no centro
oSection2:Cell("DIFN1PC"):SetAlign("CENTER")
oSection2:Cell("DIFN2PC"):SetAlign("CENTER")
oSection2:Cell("DIFN2N1"):SetAlign("CENTER") 

#IFDEF TOP
	//Transforma parametros do tipo Range em expressao SQL para ser utilizada na query
	MakeSqlExpr("ALUCOM19")
	
	MsgRun("Verificando ...",, {|| qNPedidos() } )
	
	DBSelectArea("QUERY")
	QUERY->(DBGoTop())
	QUERY->( dbEval( {|| _nCount++ } ) )	 
	QUERY->(DBGoTop())
  	oReport:SetMeter(_nCount) 
	
	oReport:SetTitle("KPI's Suprimentos - Perํodo "+DTOC(MV_PAR07)+" a "+DTOC(MV_PAR08))                                                      
	oReport:SkipLine()	                                      
		
	_cFil	:= QUERY->C7_FILIAL
	While QUERY->(!Eof())        
		If oReport:Cancel()
			Exit
		EndIf		
		oSection1:Init()
		oSection1:PrintLine()  
		
 		While QUERY->(!Eof()) .AND. QUERY->C7_FILIAL = _cFil	 	   
	 		If oReport:Cancel()
				Exit
			EndIf 			
 			oSection2:Init()
 			oSection2:PrintLine()
			oReport:IncMeter()			 			
 			QUERY->(DBSkip())    
 		EndDo 		
       				
 		oSection2:Finish()    
		oReport:SkipLine()	
		QUERY->(DBSkip()) 
		_cFil	:= QUERY->C7_FILIAL			
	EndDo
    oSection1:Finish()   	  	
	
#ENDIF
Return                

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออปฑฑ
ฑฑบ VERIFICA PEDIDOS CONFORME PARAMETROS                               	  บฑฑ
ฑฑศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/    

Static Function qNPedidos()

Local _cQuery	:= ""
*--------------------------------------------------------------*
* Allan Bonfim - 29/09/2010									   *
*--------------------------------------------------------------*
_cQuery += " SELECT DISTINCT C7_FILIAL, C7_NUM, MAX(C7_EMISSAO) AS C7_EMISSAO,MAX(C7_USER) AS C7_USER,MAX(C7_PRODUTO) AS C7_PRODUTO,MAX(C1_NUM) AS C1_NUM, MAX(C1_SOLICIT) AS C1_SOLICIT,MAX(C1_EMISSAO) AS C1_EMISSAO,MAX(C1_DATALIB) AS C1_DATALIB, "+_EOL
_cQuery += " (SELECT DISTINCT MAX(CR_DATALIB) FROM " + RETSQLNAME("SCR")+ " SCR " + " WHERE CR_FILIAL=C7_FILIAL AND CR_NUM=C7_NUM AND CR_NIVEL='01' AND CR_STATUS = '03' AND CR_LIBAPRO <> ' ' AND SCR.D_E_L_E_T_ <> '*') AS CR_DTALIB1, "+_EOL
_cQuery += " (SELECT DISTINCT MAX(CR_USERLIB) FROM " + RETSQLNAME("SCR")+ " SCR " + " WHERE CR_FILIAL=C7_FILIAL AND CR_NUM=C7_NUM AND CR_NIVEL='01' AND CR_STATUS = '03' AND CR_LIBAPRO <> ' ' AND SCR.D_E_L_E_T_ <> '*') AS CR_USRLIB1, "+_EOL
_cQuery += " (SELECT DISTINCT MAX(CR_DATALIB) FROM " + RETSQLNAME("SCR")+ " SCR " + " WHERE CR_FILIAL=C7_FILIAL AND CR_NUM=C7_NUM AND CR_NIVEL='02' AND CR_STATUS = '03' AND CR_LIBAPRO <> ' ' AND SCR.D_E_L_E_T_ <> '*') AS CR_DTALIB2, "+_EOL
_cQuery += " (SELECT DISTINCT MAX(CR_USERLIB) FROM " + RETSQLNAME("SCR")+ " SCR " + " WHERE CR_FILIAL=C7_FILIAL AND CR_NUM=C7_NUM AND CR_NIVEL='02' AND CR_STATUS = '03' AND CR_LIBAPRO <> ' ' AND SCR.D_E_L_E_T_ <> '*') AS CR_USRLIB2 "+_EOL
_cQuery += " FROM " +RETSQLNAME("SC1")+ " SC1 "+_EOL
_cQuery += " LEFT OUTER JOIN " +RETSQLNAME("SC7")+ " SC7 "+_EOL
_cQuery += " ON (C1_FILIAL = C7_FILIAL AND C1_NUM = C7_NUMSC AND C1_ITEM = C7_ITEMSC)  "+_EOL
_cQuery += " WHERE C7_FILIAL  BETWEEN '"+ALLTRIM (MV_PAR13)+"' AND '"+ALLTRIM (MV_PAR14)+"' " + _EOL
_cQuery += " AND C7_NUM 	BETWEEN '"+ALLTRIM (MV_PAR09)+"' AND '"+ALLTRIM (MV_PAR10)+"' " + _EOL   
_cQuery += " AND C7_EMISSAO BETWEEN '"+DTOS(MV_PAR07)+"' AND '"+DTOS(MV_PAR08)+"' " + _EOL
_cQuery += " AND C1_NUM     BETWEEN '"+ALLTRIM (MV_PAR11)+"' AND '"+ALLTRIM (MV_PAR12)+"' " + _EOL  
*--------------------------------------------------------------*
* Allan Bonfim - 13/08/2010									   *
*--------------------------------------------------------------*
_cQuery += " AND C7_FORNECE BETWEEN '"+ALLTRIM (MV_PAR01)+"' AND '"+ALLTRIM (MV_PAR02)+"' " + _EOL
_cQuery += " AND C7_LOJA    BETWEEN '"+ALLTRIM (MV_PAR03)+"' AND '"+ALLTRIM (MV_PAR04)+"' " + _EOL
_cQuery += " AND C7_PRODUTO BETWEEN '"+ALLTRIM (MV_PAR05)+"' AND '"+ALLTRIM (MV_PAR06)+"' " + _EOL
_cQuery += " AND C1_CC      BETWEEN '"+ALLTRIM (MV_PAR15)+"' AND '"+ALLTRIM (MV_PAR16)+"' " + _EOL
_cQuery += " AND SC7.D_E_L_E_T_ <> '*' " + _EOL
_cQuery += " AND SC7.D_E_L_E_T_ <> '*' " + _EOL

If MV_PAR17 = 2 //Solicita็๕es Nacionais
	_cQuery += " AND C1_IMPORT  <>'S' " + _EOL
	_cQuery += " AND C7_PO_EIC = ' ' " + _EOL
ElseIf MV_PAR17 = 3 //Solicita็๕es de Importa็ใo
	_cQuery += " AND C1_IMPORT = 'S' " + _EOL
	_cQuery += " AND C7_PO_EIC <> ' ' " + _EOL
EndIf

If MV_PAR18 = 2 //Somente pedidos em aberto
	_cQuery += " AND (C7_QUANT-C7_QUJE <= 0 OR C7_RESIDUO <> ' ')" +_EOL 
ElseIf MV_PAR18 = 3      
	_cQuery += " AND C7_QUANT > C7_QUJE" +_EOL 
Endif   
*--------------------------------------------------------------*

_cQuery += " GROUP BY C7_FILIAL, C7_NUM " +_EOL  
_cQuery += " ORDER BY C7_FILIAL, C7_PRODUTO, C7_NUM " +_EOL                

If Select("QUERY") > 0
	dbSelectArea("QUERY")
	DbCloseArea()		
EndIf

_cQuery	:= ChangeQuery(_cQuery)
MEMOWRITE("ALUCOM19.SQL",_cQuery)
_cArqTrb := CriaTrab(NIL,.F.)
DBUseArea(.T.,"TOPCONN", TCGenQry(,,_cQuery),"QUERY", .F., .T.)    

Return                    

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณAjustSX1  บAutor  ณAllan Bonfim        บ Data ณ 05/05/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjusta as Perguntas.                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ 			                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/ 

Static Function AjustSX1(_cPerg)

Local _aArea := GetArea()
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}

aAdd( aHelpPor, "  ")
aAdd( aHelpEng, "  ")
aAdd( aHelpSpa, "  ")              

aHelpPor := {} ; Aadd( aHelpPor, "Informe o C๓digo do Fornecedor")
PutSx1( _cPerg, "01","Do Fornecedor","Do Fornecedor","Do Fornecedor","mv_ch1","C",6,0,0,"G","","SA2","","","mv_par01","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Informe o C๓digo do Fornecedor")
PutSx1( _cPerg, "02","At้ Fornecedor","At้ Fornecedor","At้ Fornecedor","mv_ch2","C",6,0,0,"G","","SA2","","","mv_par02","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "C๓digo da Loja")
PutSx1( _cPerg, "03","Da Loja" ,"Da Loja" ,"Da Loja" ,"mv_ch3","C",2,0,0,"G","","","","","mv_par03","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "C๓digo da Loja")
PutSx1( _cPerg, "04","At้ Loja" ,"At้ Loja" ,"At้ Loja" ,"mv_ch4","C",2,0,0,"G","","","","","mv_par04","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Produto")
PutSx1( _cPerg, "05","Do Produto","Do Produto","Do Produto","mv_ch5","C",15,0,0,"G","","SB1","","","mv_par05","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Produto")
PutSx1( _cPerg, "06","At้ Produto","At้ Produto","At้ Produto","mv_ch6","C",15,0,0,"G","","SB1","","","mv_par06","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Perํodo Desejado")
PutSx1( _cPerg, "07","Da Emissใo","Da Emissใo","Da Emissใo","mv_ch7","D",8,0,0,"D","","","","","mv_par07","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Perํodo Desejado")
PutSx1( _cPerg, "08","At้ Emissใo","At้ Emissใo","At้ Emissใo","mv_ch8","D",8,0,0,"D","","","","","mv_par08","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Pedido")
PutSx1( _cPerg, "09","Do Pedido","Do Pedido","Do Pedido","mv_ch9","C",8,0,0,"G","","","","","mv_par09","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Pedido")
PutSx1( _cPerg, "10","At้ Pedido","At้ Pedido","At้ Pedido","mv_chA","C",8,0,0,"G","","","","","mv_par10","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Informe a Solicita็ใo de Compras")
PutSx1( _cPerg, "11","Da Solicita็ใo","Da Solicita็ใo","Da Solicita็ใo","mv_chB","C",8,0,0,"G","","","","","mv_par11","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Informe a Solicita็ใo de Compras")
PutSx1( _cPerg, "12","At้ Solicita็ใo","At้ Solicita็ใo","At้ Solicita็ใo","mv_chC","C",8,0,0,"G","","","","","mv_par12","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Filial")
PutSx1( _cPerg, "13","Da Filial","Da Filial","Da Filial","mv_chD","C",2,0,0,"G","","","","","mv_par13","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Filial")
PutSx1( _cPerg, "14","At้ Filial","At้ Filial","At้ Filial","mv_chE","C",2,0,0,"G","","","","","mv_par14","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")
      
aHelpPor := {} ; Aadd( aHelpPor, "Centro de Custo")
PutSx1( _cPerg, "15","Do Centro de Custo","Do Centro de Custo","Do Centro de Custo","mv_chF","C",6,0,0,"G","","","","","mv_par15","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Centro de Custo")
PutSx1( _cPerg, "16","At้ Centro de Custo","At้ Centro de Custo","At้ Centro de Custo","mv_chG","C",6,0,0,"G","","","","","mv_par16","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Listar Tipos")
PutSx1( _cPerg, "17","Tipos?","Tipos?","Tipos?","mv_chH","N",01,0,0,"C","","","","","mv_par17","Todos","Todos","Todos","","Nacionais","Nacionais","Nacionais","Importados","Importados","Importados","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Listar Pedidos")
PutSx1( _cPerg, "18","Pedidos?","Pedidos?","Pedidos?","mv_chI","N",01,0,0,"C","","","","","mv_par18","Todos","Todos","Todos","","Abertos","Abertos","Abertos","Encerrados","Encerrados","Encerrados","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

RestArea (_aArea)

Return(_cPerg)                                                                                                     

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUCOM19AบAutor  ณAllan Bonfim   บ 		Data ณ  27/07/10  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca a Filial dos Registros. 				              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Static Function ALUCOM19A(_cChkfil)

Local _cFil		:=	""
Local _aArea	:=	GetArea()
Local _cEmp		:=	""
DbSelectArea ("SM0") 

_cEmp	:=	SM0->M0_CODIGO
DbSeek (_cEmp+_cChkfil,.T.)
_cFil := "- " + UPPER(ALLTRIM(SM0->M0_NOME)) + " - " + UPPER(ALLTRIM(SM0->M0_FILIAL))

RestArea (_aArea)

Return(_cFil)                          
				
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUCOM19B บAutor  ณAllan Bonfim   บ 		Data ณ  27/07/10  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica as libera็๕es de Al็ada dos Pedidos                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Static Function ALUCOM19B(_cindped,_nOpcao)

Local _aArea	:= GetArea() 
Local _xRet		:= ""

DbSelectArea("QUERY")  
*--------------------------------------------------------------*
* Allan Bonfim - 29/09/2010									   *
*--------------------------------------------------------------*
Do Case
	Case _nOpcao = 1 // Localiza Nomes Usuแrios
		If PswSeek(_cindped)  
			_aUser:= PswRet(1)
		 	_xRet := _aUser[1][2]
		EndIf
	Case _nOpcao = 2 // P.C. - S.C.
		If Empty (QUERY->C7_EMISSAO)
			_xRet:=DDATABASE-STOD(QUERY->C1_DATALIB)			
	  	ElseIf Empty (QUERY->C1_DATALIB)
			_xRet:=STOD(QUERY->C7_EMISSAO)-STOD(QUERY->C1_EMISSAO)
	  	Else
			_xRet:=STOD(QUERY->C7_EMISSAO)-STOD(QUERY->C1_DATALIB)
		EndIf  	
	Case _nOpcao = 3 // N1 - P.C.   
	 	If Empty (QUERY->C7_EMISSAO)
			_xRet:=DDATABASE-STOD(QUERY->C1_DATALIB)       	
	  	ElseIf Empty (QUERY->CR_DTALIB1)
			_xRet:=DDATABASE-STOD(QUERY->C7_EMISSAO)		       		
	  	Else
	   		_xRet:=STOD(QUERY->CR_DTALIB1)-STOD(QUERY->C7_EMISSAO)
	   	EndIf  
	Case _nOpcao = 4 // N2 - P.C.
	    If Empty (QUERY->C7_EMISSAO) 
		   	_xRet:=DDATABASE-STOD(QUERY->C1_DATALIB) 
	    ElseIf Empty (QUERY->CR_DTALIB2)	       	
   			_xRet:=DDATABASE-STOD(QUERY->C7_EMISSAO)
	    Else   	   		
   			_xRet:=STOD(QUERY->CR_DTALIB2)-STOD(QUERY->C7_EMISSAO)
	   	EndIf 
	Case _nOpcao = 5 // N2 - N1
	    If Empty (QUERY->C7_EMISSAO)
			_xRet:=DDATABASE-STOD(QUERY->C1_DATALIB) 
  		ElseIf Empty (QUERY->CR_DTALIB1) .AND. EMPTY (QUERY->CR_DTALIB2)
		  	_xRet:=DDATABASE-STOD(QUERY->C7_EMISSAO)	       						
    	ElseIf Empty (QUERY->CR_DTALIB2)	       	    	   	
			_xRet:=DDATABASE-STOD(QUERY->CR_DTALIB1)
		Else			
			_xRet:=STOD(QUERY->CR_DTALIB2)-STOD(QUERY->CR_DTALIB1)
		EndIf	
	Case _nOpcao = 6  //Gilberto Franco - 11/06/2015 - Inclusใo nome do comprador   
		If PswSeek(_cindped)  
			_aUser:= PswRet(1)
		 	_xRet := _aUser[1][4]
		EndIf
	OtherWise
		_xRet:= ""		
EndCase		      
*--------------------------------------------------------------*
            		                      		                     		                                 
RestArea (_aArea)
	
Return(_xRet)