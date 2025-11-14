# INCLUDE "REPORT.CH"
# INCLUDE "PROTHEUS.CH"
# INCLUDE "TOPCONN.CH"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPROGRAMA: | ALUCOM34 ณAUTOR: ณLuis Alberto           ณDATA: ณ 28/01/12 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDESCRI€O:ณ Relat๓rio de compras de aluminio                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSINTAXE:  ณ Chamada padro para programas em RDMake. 		          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUSADO EM: ณ Compras - Aluminio                                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlberto        ณ18/04/13ณAlteracao do posicionamento das colunas       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/  

User Function ALUCOM34()
   
Local oReport 
Private _EOL	:= chr(13)+chr(10)  

//If	FindFunction("TRepInUse") .And. TRepInUse() 
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณInterface de impressao                                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oReport := ReportDef()
	If !Empty(oReport:uParam)
		Pergunte(oReport:uParam,.F.)
	EndIf
	oReport:PrintDialog()
//EndIf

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
Local _cPerg	:= "ALUCOM34"
Local _cPicD1Qt  := PesqPict("SD1","D1_QUANT" ,18)
Local _cPicD1TOT := PesqPict("SD1","D1_TOTAL" ,18)
Local _cPicD1CUS := PesqPict("SD1","D1_CUSTO" ,18)
Local _cPicD1EMI := PesqPict("SD1","D1_EMISSAO" ,18)
oReport := TReport():New("ALUCOM34","Compras de aluminio" , _cPerg , {|oReport| PrintReport(oReport)} ,"Compras de aluminio")
oReport:SetLandscape()  
oReport:SetTotalInLine(.F.)  
                           
AjustSX1(_cPerg)
Pergunte(oReport:uParam,.F.)


oSection1 := TRSection():New(oReport,"TPCOMPRA", "QUERY")
oSection1:NCLRBACK 	:= 13092807                                       
oSection1:lAutoSize	:= .F.   
oSection1 :SetTotalInLine(.F.)
//dbSelectArea("SM0")

TRCell():New(oSection1,"C7_A_TPCP", "QUERY", "",,02,.F.)
TRCell():New(oSection1,"DESCCOMP","QUERY","",,50,.F.,{|| ALUCOM34C(QUERY->C7_A_TPCP,1)}) 
TRCell():New(oSection1,"C7_A_TPTRA", "QUERY", "",,1,.F.)
TRCell():New(oSection1,"DESCTRA","QUERY","",,50,.F.,{|| ALUCOM34C(QUERY->C7_A_TPTRA,2)}) 
oBreak := TRBreak():New(oSection1,oSection1:Cell("C7_A_TPCP"),"")

oSection2 := TRSection():New(oSection1,"PEDIDOS","QUERY")
oSection2:lAutoSize	:= .T.     
oSection2 :SetTotalInLine(.F.)
oSection2 :SetTotalText("T O T A I S  :") 

TRCell():New(oSection2,"D1_SERIE",		"QUERY",	"Serie"				,,5,.F. )
TRCell():New(oSection2,"D1_DOC",	    "QUERY",	"Numero"			,,9,.F. )
TRCell():New(oSection2,"D1_FORNECE",	"QUERY",	"Fornecedor"		,"@!",10,.F. )
TRCell():New(oSection2,"D1_EMISSAO",	"QUERY",	"Emissใo "		    ,,10,.F., {|| STOD(QUERY->D1_EMISSAO)})
TRCell():New(oSection2,"D1_DIGIT",  	"QUERY",	"Dt Entrada"      ,,14,.F., {|| STOD(QUERY->D1_DTDIGIT)})
TRCell():New(oSection2,"D1_COD",		"QUERY",	"Produto"			,,15,.F.)
TRCell():New(oSection2,"B1_DESC",   	"QUERY",	"Descricao"			,,150,.F.)
TRCell():New(oSection2,"D1_QUANT",  	"QUERY",	"Quantidade"		,_cPicD1Qt,,.F.)
TRCell():New(oSection2,"C7_A_TPCP",  	"QUERY",	"Tipo Compra"      	,,,.F.)
TRCell():New(oSection2,"C7_A_TPTRA",  	"QUERY",	"Tipo Transp."  	,,,.F.)  //Alberto -18/04/13-Alteracao do posicionamento
TRCell():New(oSection2,"D1_VUNIT",  	"QUERY",	"Unitario"  		,,,.F.)
TRCell():New(oSection2,"D1_TOTAL",  	"QUERY",	"Valor Total"		,_cPicD1TOT,,.F.)
TRCell():New(oSection2,"D1_CUSTO",  	"QUERY",	"Custo"	        	,_cPicD1CUS,,.F.)
TRCell():New(oSection2,"D1_PEDIDO",    	"QUERY",	"Pedido    "   	    ,,10,.F.)
TRCell():New(oSection2,"D1_ITEMPC",    	"QUERY",	"Item PC"    	,,,.F.)
TRCell():New(oSection2,"C1_OBS",     	"QUERY",	"Observacao"    	,,,.F.)

TRFunction():New(oSection2:Cell("D1_QUANT")	,NIL,"SUM"		,/*oBreak*/,"",_cPicD1Qt		,{|| oSection2:Cell("D1_QUANT"):GetValue(.T.) },.T.,.F.)
TRFunction():New(oSection2:Cell("D1_TOTAL")	,NIL,"SUM"		,/*oBreak*/,"",_cPicD1TOT		,{|| oSection2:Cell("D1_TOTAL"):GetValue(.T.) },.T.,.F.)
TRFunction():New(oSection2:Cell("D1_CUSTO")	,NIL,"SUM"		,/*oBreak*/,"",_cPicD1CUS		,{|| oSection2:Cell("D1_CUSTO"):GetValue(.T.) },.T.,.F.)
*--------------------------------------------------------------*
                          
Return oReport
                                                             
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPrintReporบAutor  ณAlberto             บ Data ณ  28/01/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a impressao do relatorio de acordo com os parametros    บฑฑ
ฑฑบ          ณdefinos.                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/ 

Static Function PrintReport(oReport)

Local oSection1 	:= 	oReport:Section(1)
Local oSection2 	:= 	oReport:Section(1):Section(1)   
//Local oSection3 	:= 	oReport:Section(1):Section(1)   
Local _nCount		:= 	0        
Local _cFil			:=	""
Local _cTpCp		:=	""
    

#IFDEF TOP
	//Transforma parametros do tipo Range em expressao SQL para ser utilizada na query
	MakeSqlExpr("ALUCOM34")
	
	MsgRun("Verificando ...",, {|| qNPedidos() } )
	
	DBSelectArea("QUERY")
	QUERY->(DBGoTop())
	QUERY->( dbEval( {|| _nCount++ } ) )	 
	QUERY->(DBGoTop())
  	oReport:SetMeter(_nCount) 
	
	oReport:SetTitle("Compras de aluminio - Perํodo "+DTOC(MV_PAR01)+" a "+DTOC(MV_PAR02))   
	oReport:SkipLine()	                                      
		
	_cTpCp	:= QUERY->C7_A_TPCP+QUERY->C7_A_TPTRA
	While QUERY->(!Eof())        
		If oReport:Cancel()
			Exit
		EndIf		
		oSection1:Init()
		oSection1:PrintLine()  
		
 		While QUERY->(!Eof()) .AND. QUERY->C7_A_TPCP+QUERY->C7_A_TPTRA = _cTpCp	 	   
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
//		QUERY->(DBSkip()) 
		_cTpCp	:= QUERY->C7_A_TPCP+QUERY->C7_A_TPTRA
	EndDo
	oSection1:TotalInLine ( ) 
    oSection1:Finish()   	  	
    oSection1:Finish()   	  	
	
#ENDIF
Return                

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออปฑฑ
ฑฑบ VERIFICA NOTAS DE ENTRADA CONFORME PARAMETROS                      	  บฑฑ
ฑฑศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/    

Static Function qNPedidos()

Local _cQuery	:= ""

_cQuery += " SELECT * "+_EOL
_cQuery += " FROM " +RETSQLNAME("SD1")+ " SD1, "+_EOL
_cQuery += RETSQLNAME("SC7")+ " SC7, "+_EOL
_cQuery += RETSQLNAME("SC1")+ " SC1, "+_EOL
_cQuery += RETSQLNAME("SB1")+ " SB1 "+_EOL
//_cQuery += " WHERE D1_FILIAL  BETWEEN '"+ALLTRIM (MV_PAR13)+"' AND '"+ALLTRIM (MV_PAR14)+"' " + _EOL
_cQuery += " WHERE D1_FILIAL  = '"+ xFilial("SD1") + "'" + _EOL
_cQuery += " AND D1_DTDIGIT BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' " + _EOL
_cQuery += " AND D1_FILIAL = C7_FILIAL " + _EOL
_cQuery += " AND D1_PEDIDO = C7_NUM " + _EOL
_cQuery += " AND D1_ITEMPC = C7_ITEM" + _EOL
_cQuery += " AND C7_FILIAL = C1_FILIAL" + _EOL
_cQuery += " AND C7_NUMSC  = C1_NUM" + _EOL
_cQuery += " AND C7_ITEMSC = C1_ITEM" + _EOL
_cQuery += " AND SUBSTR(D1_GRUPO,1,2) = 'AL'" + _EOL
_cQuery += " AND D1_FILIAL = B1_FILIAL " + _EOL
_cQuery += " AND D1_COD    = B1_COD " + _EOL
_cQuery += " AND SD1.D_E_L_E_T_ <> '*' " + _EOL
_cQuery += " AND SC7.D_E_L_E_T_ <> '*' " + _EOL
_cQuery += " AND SC1.D_E_L_E_T_ <> '*' " + _EOL
_cQuery += " AND SB1.D_E_L_E_T_ <> '*' " + _EOL
_cQuery += " ORDER BY D1_FILIAL, C7_A_TPCP, C7_A_TPTRA,D1_COD " +_EOL                


If Select("QUERY") > 0
	dbSelectArea("QUERY")
	DbCloseArea()		
EndIf

_cQuery	:= ChangeQuery(_cQuery)
MEMOWRITE("ALUCOM34.SQL",_cQuery)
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

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Perํodo Desejado")
PutSx1( _cPerg, "01","Data Entrada de","Data Entrada de","Data Entrada de","mv_ch1","D",8,0,0,"G","","","","","mv_par01","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")

aHelpPor := {} ; Aadd( aHelpPor, "Informe o Perํodo Desejado")
PutSx1( _cPerg, "02","Data Entrada at้","Data Entrada at้","Data Entrada at้","mv_ch2","D",8,0,0,"G","","","","","mv_par02","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"")


RestArea (_aArea)

Return(_cPerg)                                                                                                     

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUCOM34A บAutor  ณLuis Alberto        บData  ณ  29/01/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca a Filial dos Registros. 				              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Static Function ALUCOM34A(_cChkfil)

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
ฑฑบPrograma  ณALUCOM34B บAutor  ณLuis Alberto        บData  ณ  29/01/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca descricao tipo da compra				              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Static Function ALUCOM34C(_cTpCp,_cTipo)

Local _cDesc	:=	""
Local _aArea	:=	GetArea()
Local _cEmp		:=	""
DbSelectArea ("SX5") 

If _cTipo =1
	DbSeek( xFilial("SX5")+"ZS"+_cTpCp)
	If found()
		_cDesc += "- " + UPPER(ALLTRIM(SX5->X5_DESCRI)) 
	Endif
Elseif _cTipo = 2
	DbSeek( xFilial("SX5")+"ZT"+_cTpcP)
	If found()
		_cDesc += "- " + UPPER(ALLTRIM(SX5->X5_DESCRI)) 
	Endif
Endif


RestArea (_aArea)

Return(_cDesc)                          

				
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
	OtherWise
		_xRet:= ""		
EndCase		      
*--------------------------------------------------------------*
            		                      		                     		                                 
RestArea (_aArea)
	
Return(_xRet)