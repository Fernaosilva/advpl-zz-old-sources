# INCLUDE "REPORT.CH"
# INCLUDE "PROTHEUS.CH"
# INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPROGRAMA: ณ  ALUEST16ณAUTOR: ณ Allan Bonfim		    ณDATA: ณ 12/11/10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDESCRI€O:ณ Relat๓rio Idade Estoques 							      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSINTAXE:  ณ Chamada padro para programas em RDMake. 		          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUSADO EM: ณ Estoque/Custos                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณJ.FRANCISCO    ณ16/02/11ณCORRECAO NA QUERY DEIXANDO SOMENTE QUANDO     ณฑฑ
ฑฑณ               ณ        ณEXISTIR ETIQUETA NO ENDERECO                  ณฑฑ
ฑฑณ               ณ        ณCHAMADO 213286                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณCristiane      ณ03/01/13ณExcluir o grupo deletado - chamado 259102     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ALUEST16()   
   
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
    Aviso("Relat๓rio de Idade do Estoque","Esse relat๓rio estแ disponivel somente para as vers๕es R4 em diante.",{"Ok"})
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
Local _cPerg := "ALUEST16"
                                 
oReport := TReport():New("ALUEST16","Idade do Estoque" , _cPerg , {|oReport| PrintReport(oReport)} ,"Idade do Estoque")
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

TRCell():New(oSection1,"CB0_FILIAL", "QUERY", "",,02,.F.)
TRCell():New(oSection1,"NOMFILIAL","QUERY","",,50,.F.,{|| ALUEST16A(QUERY->CB0_FILIAL)}) 
oBreak := TRBreak():New(oSection1,oSection1:Cell("NOMFILIAL"),"")


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDADOS ETIQUETA / SOLICITACAO - SETOR 2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     

oSection2 := TRSection():New(oSection1,NIL,"QUERY")
oSection2:lAutoSize	:= .F.     
If MV_PAR11 = 1 
	TRCell():New(oSection2,"CB0_CODPRO",	"QUERY",	"Produto"			,,15,.F. )
	TRCell():New(oSection2,"B1_DESC",		"QUERY",	"Descri็ใo"			,,70,.F. )
	TRCell():New(oSection2,"CB0_DTNASC",	"QUERY",	"Data Nascimento"	,,15,.F., {|| STOD(QUERY->CB0_DTNASC)})
	TRCell():New(oSection2,"CB0_CODETI",	"QUERY",	"Etiqueta"			,,10,.F. )
	TRCell():New(oSection2,"QTDE",			"QUERY",	"Quantidade"		,,10,.F. )
	oBreak := TRBreak():New(oSection2,oSection2:Cell("CB0_CODPRO"),"Sub Total...")  
	TRFunction():New(oSection2:Cell("QTDE"),NIL,"SUM",oBreak,"Total...")
Else
	TRCell():New(oSection2,"CB0_CODPRO",	"QUERY",	"Produto"			,,15,.F. )
	TRCell():New(oSection2,"B1_DESC",		"QUERY",	"Descri็ใo"			,,70,.F. )
	TRCell():New(oSection2,"CB0_DTNASC",	"QUERY",	"Data Nascimento"	,,15,.F., {|| STOD(QUERY->CB0_DTNASC)})
	TRCell():New(oSection2,"QTDE",			"QUERY",	"Quantidade"		,,10,.F. )                       
	oBreak := TRBreak():New(oSection2,oSection2:Cell("CB0_CODPRO"),"Sub Total...") 
	TRFunction():New(oSection2:Cell("QTDE"),NIL,"SUM",oBreak,"Total...")
EndIf 
                         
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

/*    
oSection2:Cell("DIFPCLIB"):SetAlign("CENTER") //Alinhar a coluna DIFPCLIB no centro
oSection2:Cell("DIFN1PC"):SetAlign("CENTER")
oSection2:Cell("DIFN2PC"):SetAlign("CENTER")
oSection2:Cell("DIFN2N1"):SetAlign("CENTER") 
*/
oSection2:Cell("QTDE"):SetAlign("RIGHT")                             

#IFDEF TOP
	//Transforma parametros do tipo Range em expressao SQL para ser utilizada na query
	MakeSqlExpr("ALUEST16")
	
	MsgRun("Verificando ...",, {|| qIdade() } )
	
	DBSelectArea("QUERY")
	QUERY->(DBGoTop())
	QUERY->( dbEval( {|| _nCount++ } ) )	 
	QUERY->(DBGoTop())
  	oReport:SetMeter(_nCount) 
	
	oReport:SetTitle("Relat๓rio de Idade do Estoque - Perํodo "+DTOC(MV_PAR01)+" a "+DTOC(MV_PAR02))                                                      
	oReport:SkipLine()	                                      
		
	_cFil	:= QUERY->CB0_FILIAL
	While QUERY->(!Eof())        
		If oReport:Cancel()
			Exit
		EndIf		
		oSection1:Init()
		oSection1:PrintLine()  
		
 		While QUERY->(!Eof()) .AND. QUERY->CB0_FILIAL = _cFil	 	   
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
		_cFil	:= QUERY->CB0_FILIAL			
	EndDo
    oSection1:Finish()   	  	
	
#ENDIF
Return                

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออปฑฑ
ฑฑบ VERIFICA ETIQUETAS CONFORME PARAMETROS                                บฑฑ
ฑฑศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/    

Static Function qIdade()

Local _cQuery	:= ""

If MV_PAR11 = 1 // 1= Analitico 2= Sintetico
	_cQuery += " SELECT CB0_FILIAL, CB0_CODPRO, B1_DESC, CB0_DTNASC, CB0_CODETI,SUM(CB0_QTDE) AS QTDE "+_EOL
Else
	_cQuery += " SELECT CB0_FILIAL, CB0_CODPRO, B1_DESC, CB0_DTNASC, SUM(CB0_QTDE) AS QTDE "+_EOL
EndIf	

_cQuery += " FROM " +RETSQLNAME("CB0")+ " CB0 "+_EOL
_cQuery += " INNER JOIN " +RETSQLNAME("SB1")+ " SB1 "+_EOL
_cQuery += " ON (CB0_FILIAL = B1_FILIAL AND CB0_CODPRO = B1_COD) "+_EOL
_cQuery += " LEFT OUTER JOIN " +RETSQLNAME("SBM")+ " SBM "+_EOL
_cQuery += " ON (B1_FILIAL = BM_FILIAL AND B1_GRUPO = BM_GRUPO) "+_EOL
_cQuery += " WHERE CB0_FILIAL  BETWEEN '"+ALLTRIM (MV_PAR07)+"' AND '"+ALLTRIM (MV_PAR08)+"' " + _EOL
_cQuery += " AND CB0_CODETI	BETWEEN '"+ALLTRIM (MV_PAR09)+"' AND '"+ALLTRIM (MV_PAR10)+"' " + _EOL   
_cQuery += " AND CB0_DTNASC BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' " + _EOL
_cQuery += " AND CB0_CODPRO BETWEEN '"+ALLTRIM (MV_PAR03)+"' AND '"+ALLTRIM (MV_PAR04)+"' " + _EOL  
_cQuery += " AND BM_GRUPO BETWEEN '"+ALLTRIM (MV_PAR05)+"' AND '"+ALLTRIM (MV_PAR06)+"' " + _EOL  
_cQuery += " AND CB0_NFSAI=' ' " + _EOL
_cQuery += " AND CB0_LOCAL='01' " + _EOL

//  J.FRANCISCO    ณ16/02/11ณCORRECAO NA QUERY DEIXANDO SOMENTE QUANDO CONTEM LOCALI

//If RETSQLNAME("CB0") = "CB0010"
//	_cQuery += " AND CB0_LOCALI BETWEEN '0200' AND '0400' " + _EOL  
//EndIf	
	_cQuery += " AND CB0_LOCALI <> ' ' " + _EOL  

//-----

_cQuery += " AND CB0.D_E_L_E_T_ <> '*' " + _EOL
_cQuery += " AND SB1.D_E_L_E_T_ <> '*' " + _EOL     
// Cristiane - 03/01/13 
_cQuery += " AND SBM.D_E_L_E_T_ <> '*' " + _EOL

If MV_PAR11 = 1 // 1= Analitico 2= Sintetico
	_cQuery += " GROUP BY CB0_FILIAL, CB0_CODPRO, B1_DESC, CB0_DTNASC, CB0_CODETI " +_EOL  
	_cQuery += " ORDER BY CB0_FILIAL, CB0_CODPRO,CB0_DTNASC, CB0_CODETI " +_EOL                
Else 
	_cQuery += " GROUP BY CB0_FILIAL, CB0_CODPRO, B1_DESC, CB0_DTNASC " +_EOL  
	_cQuery += " ORDER BY CB0_FILIAL, CB0_CODPRO,CB0_DTNASC " +_EOL  
EndIf

If Select("QUERY") > 0
	dbSelectArea("QUERY")
	DbCloseArea()		
EndIf

_cQuery	:= ChangeQuery(_cQuery)
MEMOWRITE("ALUEST16.SQL",_cQuery)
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

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Perํodo Desejado")
PutSx1( _cPerg, "01","Da Emissใo","Da Emissใo","Da Emissใo","mv_ch1","D",8,0,0,"G","","","","","mv_par01","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Perํodo Desejado")
PutSx1( _cPerg, "02","At้ Emissใo","At้ Emissใo","At้ Emissใo","mv_ch2","D",8,0,0,"G","","","","","mv_par02","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Produto")
PutSx1( _cPerg, "03","Do Produto","Do Produto","Do Produto","mv_ch3","C",15,0,0,"G","","SB1","","","mv_par03","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Produto")
PutSx1( _cPerg, "04","At้ Produto","At้ Produto","At้ Produto","mv_ch4","C",15,0,0,"G","","SB1","","","mv_par04","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Grupo do Produto")
PutSx1( _cPerg, "05","Do Grupo","Do Grupo","Do Grupo","mv_ch5","C",15,0,0,"G","","SBM","","","mv_par05","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Grupo do Produto")
PutSx1( _cPerg, "06","At้ Grupo","At้ Grupo","At้ Grupo","mv_ch6","C",15,0,0,"G","","SBM","","","mv_par06","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Filial")
PutSx1( _cPerg, "07","Da Filial","Da Filial","Da Filial","mv_ch7","C",2,0,0,"G","","","","","mv_par07","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Filial")
PutSx1( _cPerg, "08","At้ Filial","At้ Filial","At้ Filial","mv_ch8","C",2,0,0,"G","","","","","mv_par08","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")
     
aHelpPor := {} ; Aadd( aHelpPor, "Etiqueta")
PutSx1( _cPerg, "09","Da Etiqueta","Da Etiqueta","Da Etiqueta","mv_ch9","C",6,0,0,"G","","","","","mv_par09","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Etiqueta")
PutSx1( _cPerg, "10","At้ Etiqueta","At้ Etiqueta","At้ Etiqueta","mv_ch10","C",6,0,0,"G","","","","","mv_par10","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Tipo do Relat๓rio")
PutSx1( _cPerg, "11","Tipo ?","Tipo ?","Tipo ?","mv_ch11","N",01,0,0,"C","","","","","mv_par11","Analitico","Analitico","Analitico","","Sintetico","Sintetico","Sintetico","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

RestArea (_aArea)

Return(_cPerg)                                                                                                     

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUEST16A	บAutor  ณAllan Bonfim   	 บ Data ณ  27/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca a Filial dos Registros. 				              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Static Function ALUEST16A(_cChkfil)

Local _cFil		:=	""
Local _aArea	:=	GetArea()
Local _cEmp		:=	""
DbSelectArea ("SM0") 

_cEmp	:=	SM0->M0_CODIGO
DbSeek (_cEmp+_cChkfil,.T.)
_cFil := "- " + UPPER(ALLTRIM(SM0->M0_NOME)) + " - " + UPPER(ALLTRIM(SM0->M0_FILIAL))

RestArea (_aArea)

Return(_cFil)                          