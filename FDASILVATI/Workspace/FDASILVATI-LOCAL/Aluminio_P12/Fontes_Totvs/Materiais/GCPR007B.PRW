#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "GCPR007B.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GCPR007BบAutor  ณ Totvs              บ Data ณ  01/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relatorio de rela็ใod de licita็ใo por modalidade             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GCP - Gestใo de Compras Publicas                             บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GCPR007B()

Local aSay      	:= {}
Local aButton   	:= {}
Local i			 	:= 0 
Local nOpc        	:= 0     
Local cDesc1  	 	:= STR0001 // "Este programa tem como objetivo imprimir relatorio "
Local cDesc2  	 	:= STR0002//"de acordo com os parametros informados pelo usuario."
//Local   oReport		:= nil
Private oPrint		:= Nil
Private cTitulo		:= STR0003//"Relatorio de rela็ใod de licita็ใo por modalidade"
Private cPerg		:= "GCR007"   
Private cAliasQry 	:= GetNextAlias()
Private cModCli		:= SuperGetMV("MV_GCPMCLI",,"LL\")

If !GCPValTab()
	Return
EndIf                   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณConfiguracoes para impressao graficaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oPrint := TMSPrinter():New(STR0001)		//"Impressใo RPS"
oPrint:SetLandscape()					// Modo Paisagem 
oPrint:SetPaperSize(9)					// Papel A4
oPrint:StartPage()  					// Inicia uma nova pแgina


GCPR07SX1(cPerg)
Pergunte(cPerg,.F.)

aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )

aAdd( aButton, { 5, .T., {|| Pergunte(cPerg,.T.)    }} )
aAdd( aButton, { 1, .T., {|| nOpc := 1, FechaBatch() }} )
aAdd( aButton, { 2, .T., {|| FechaBatch()            }} )

FormBatch( cTitulo, aSay, aButton )

If nOpc <> 1
   Return
Endif

Processa({|lEnd| MontaRel()})

oPrint:Preview()     // Visualiza antes de imprimir

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ MontaRel บAutor  ณ Totvs              บ Data ณ  01/04/10   บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ IMPRESSAO DO RELATORIO									  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Especifico para Clientes Microsiga                         ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function MontaRel()

Private oFont8
Private oFont11
Private oFont10
Private oFont14
Private oFont16n
Private oFont15
Private oFont14n
Private oFont24
Private cGradeAnt
Private nLin
Private li
Private nCol
Private nPag := 1
Private cCondic
Private cTipo

//Parametros de TFont.New()
//1.Nome da Fonte (Windows)
//3.Tamanho em Pixels
//5.Bold (T/F)
oFont8   := TFont():New("Arial Narrow",9,8 ,.T.,.F.,5,.T.,5,.T.,.F.)        // Courier New
oFont11  := TFont():New("Arial Narrow",9,11,.T.,.T.,5,.T.,5,.T.,.F.)
oFont10  := TFont():New("Arial Narrow",9,10,.T.,.F.,5,.T.,5,.T.,.F.)
oFont14  := TFont():New("Arial Narrow",9,14,.T.,.T.,5,.T.,5,.T.,.F.)
oFont20  := TFont():New("Arial Narrow",9,20,.T.,.T.,5,.T.,5,.T.,.F.)
oFont21  := TFont():New("Arial Narrow",9,21,.T.,.T.,5,.T.,5,.T.,.F.)
oFont16  := TFont():New("Arial Narrow",9,16,.T.,.F.,5,.T.,5,.T.,.F.)
oFont15  := TFont():New("Arial Narrow",9,15,.T.,.T.,5,.T.,5,.T.,.F.)
oFont18  := TFont():New("Arial Narrow",9,18,.T.,.T.,5,.T.,5,.T.,.F.)
oFont15n := TFont():New("Arial Narrow",9,15,.T.,.F.,5,.T.,5,.T.,.F.)
oFont14n := TFont():New("Arial Narrow",9,14,.T.,.F.,5,.T.,5,.T.,.F.)
oFont12  := TFont():New("Arial Narrow",9,12,.T.,.T.,5,.T.,5,.T.,.F.)

oPrint:SetLandscape()					// Modo Paisagem 
oPrint:SetPaperSize(9)					// Papel A4
oPrint:StartPage()   // Inicia uma nova pแgina

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณO uso do Distinct foi necessario pois a liga็ใo    ณ
//ณCO2_ITEM com C7_ITEM,C5_ITEM                       ณ
//ณnใo ้ possํvel pois os campos tem tamanho diferenteณ
//ณ000001      0001                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 


BeginSql alias cAliasQry

SELECT DISTINCT  
	CO1_CODEDT	,
	CO1_NUMPRO	,
	CO1_DTABER	,
	CO1_MODALI	,
	CO2_ITEM	,
	CO2_CODPRO	,
	CO2_QUANT	,
	CO3_CODIGO	,
	CO3_LOJA	,
	CO3_VLUNIT	,
	CO3_TIPO	,
	CNC_NUMERO  ,
	C7_NUM		,
	C7_EMISSAO	,
	C5_NUM		,
	C5_EMISSAO		
FROM 
	%table:CO1% CO1 INNER JOIN %table:CO2% CO2 ON
		CO1_CODEDT		= CO2_CODEDT	AND
		CO1_NUMPRO		= CO2_NUMPRO	AND
		CO1_FILIAL		= %xfilial:CO1%	AND
		CO2_FILIAL		= %xfilial:CO2%	AND
		CO1.%NotDel%					AND
		CO2.%NotDel%
	LEFT JOIN  %table:CO3% CO3 ON
		CO2_CODEDT		= CO3_CODEDT	AND
		CO2_NUMPRO		= CO3_NUMPRO	AND
		CO2_CODPRO		= CO3_CODPRO	AND
		(CO3_CLASS		= '1'			OR
		CO3_CLAANT		= '1')          AND
		CO3_REVOGA		<> '1'			AND
		CO3_FILIAL		= %xfilial:CO3%	AND
		CO3.%NotDel%
	LEFT JOIN  %table:SC7% SC7 ON
		C7_CODED		= CO2_CODEDT	AND
		C7_NUMPR		= CO2_NUMPRO	AND
		C7_PRODUTO		= CO2_CODPRO	AND
		C7_FILIAL		= %xfilial:SC7%	AND
		C7_FORNECE		= CO3_CODIGO	AND
		C7_LOJA			= CO3_LOJA		AND
		SC7.%NotDel%
	LEFT JOIN  %table:SC5% SC5 ON
		C5_CODED		= CO2_CODEDT	AND
		C5_NUMPR		= CO2_NUMPRO	AND
		C5_FILIAL		= %xfilial:SC5%	AND
		C5_CLIENTE		= CO3_CODIGO	AND
		C5_LOJACLI		= CO3_LOJA		AND
		SC5.%NotDel%
	LEFT JOIN  %table:CNC% CNC ON
		CNC_CODIGO		= CO3_CODIGO	AND
		CNC_LOJA		= CO3_LOJA		AND
		CNC_CODED		= CO2_CODEDT	AND
		CNC_NUMPR		= CO2_NUMPRO	AND
		CNC_FILIAL		= %xfilial:CNC%	AND
		CNC.%NotDel%
WHERE
	CO1_ETAPA	IN ('PC','CO','PE','FV') AND					// Somente encerrados
	CO1_MODALI	>= %EXP:MV_PAR01%	AND
	CO1_MODALI	<= %EXP:MV_PAR02%	AND
	CO1_DTABER	>= %EXP:MV_PAR03%	AND
	CO1_DTABER	<= %EXP:MV_PAR04%	AND
	CO1_CODEDT	>= %EXP:MV_PAR05%	AND
	CO1_CODEDT	<= %EXP:MV_PAR07%	AND
	CO1_NUMPRO	>= %EXP:MV_PAR06%	AND
	CO1_NUMPRO	<= %EXP:MV_PAR08%	
ORDER BY
	CO1_MODALI	,
	CO1_DTABER	,
	CO1_CODEDT	,
	CO1_NUMPRO	

EndSql


dbselectarea(cAliasQry) 
dbGoTop()               
           
cTipo := FDESC("SX5","LF"+(cAliasQry)->CO1_MODALI,"X5DESCRI()")

/******************/
/* Cabecalho      */
/******************/
ImpCab()
     
nLin    := 500 

	cCondic := (cAliasQry)->CO1_MODALI+cValtoChar(Month(STOD((cAliasQry)->CO1_DTABER)))
              
	While !EOF()
		nCol := 55
		li   := .T.
		cProdut := 	alltrim(GetAdvFVal("SB1","B1_DESC",xFilial("SB1")+(cAliasQry)->(CO2_CODPRO),1))
	  	if len(cProdut) > 20
	  		oPrint:Say  (nLin-0045,1060,substr(cProdut,1,19)+"-",oFont10)
  			nLin +=55
  			nCol +=55
	  		oPrint:Say  (nLin-0050,1060,substr(cProdut,20,len(cProdut)),oFont10)
	  		li := .F.
  		Else 
	  		oPrint:Say  (nLin-0045,1060,cProdut,oFont10)		
		endif  
		
		cVenced :=  Alltrim(GCPR07VENC())
		if len(cVenced) > 20
			if !li  
		    	nLin -= 55
		    	oPrint:Say  (nLin-0045,1860,substr(cVenced,1,19)+"-",oFont10)
		    	nLin += 55
		    else	
		    	oPrint:Say  (nLin-0045,1860,substr(cVenced,1,19)+"-",oFont10)
		    	nLin += 55	
		    endif		
		    if nCol == 55
		    	nCol +=55 	
		    endif
		    oPrint:Say  (nLin-0050,1860,substr(cVenced,20,len(cVenced)),oFont10)
		else
			oPrint:Say  (nLin-0045,1860,cVenced,oFont10)
		endif
		
		
		oPrint:Line (nLin,0050,nLin,3050)
		oPrint:Line (nLin,0050,nLin-nCol,0050)	
		oPrint:Line (nLin,0400,nLin-nCol,0400)
		oPrint:Line (nLin,0800,nLin-nCol,0800)
		oPrint:Line (nLin,1050,nLin-nCol,1050)
		oPrint:Line (nLin,1500,nLin-nCol,1500)
		oPrint:Line (nLin,1850,nLin-nCol,1850) 
		oPrint:Line (nLin,2350,nLin-nCol,2350)
		oPrint:Line (nLin,2750,nLin-nCol,2750)
		oPrint:Line (nLin,3050,nLin-nCol,3050)       //edu
		oPrint:Line (nLin,3350,nLin-nCol,3350)       //edu		

		oPrint:Line (nLin,3350,nLin,3050)
		
		oPrint:Say  (nLin-0045,0070,(cAliasQry)->CO1_CODEDT,oFont10)      
		oPrint:Say  (nLin-0045,0435,(cAliasQry)->CO1_NUMPRO,oFont10) 
		oPrint:Say  (nLin-0045,0840,DTOC(STOD((cAliasQry)->CO1_DTABER)),oFont10)
		//(cAliasQry)->CO2_QUANT * (cAliasQry)->CO3_VLUNIT
		oPrint:Say  (nLin-0045,1520,Transform(GCPR07TOT(),"@E 999,999,999.99"),oFont10)
		oPrint:Say  (nLin-0045,2370,GCPR07CON(),oFont10) 
		oPrint:Say  (nLin-0045,2810,GCPR07PED(),oFont10)	 //edu		
		oPrint:Say  (nLin-0045,3150,GCPR07DATAB(),oFont10)			
							  
		(cAliasQry)->(dbskip())
		nLin +=55 

		If (cAliasQry)->CO1_MODALI+cValtoChar(Month(STOD((cAliasQry)->CO1_DTABER))) <> cCondic .AND. !EOF() 
	   		cCondic := (cAliasQry)->CO1_MODALI+cValtoChar(Month(STOD((cAliasQry)->CO1_DTABER)))
	   		cTipo := FDESC("SX5","LF"+(cAliasQry)->CO1_MODALI,"X5DESCRI()")
		  	ImpRoda()
			oPrint:SetLandscape()					// Modo Paisagem 
			oPrint:SetPaperSize(9)					// Papel A4
			oPrint:StartPage()   // Inicia uma nova pแgina
    		ImpCab()
    		nPag++
    		nLin    := 500
    	endif	
	
				
		If nLin > 2300
    		ImpRoda()
			oPrint:SetLandscape()					// Modo Paisagem 
			oPrint:SetPaperSize(9)					// Papel A4
			oPrint:StartPage()   // Inicia uma nova pแgina
    		ImpCab()
    		nPag++
		EndIf	 
	Enddo		
		
	
	ImpRoda()
Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpCab()  บAutor  ณ Totvs              บ Data ณ  01/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega as defini็oes do cabe็แrio do relatorio            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GCP - Gestใo de Compras Publicas                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function ImpCab()  

Local cMesDe    := Right(DtoC(MV_PAR03),5)
Local cMesAte	:= Right(DtoC(MV_PAR04),5)


      
oPrint:Line (0100,0050,0100,3350) //edu 0912    aumentou 200 (3050)   	
oPrint:Line (0400,0050,0400,3350)
oPrint:Line (0100,0050,0400,0050)
oPrint:Line (0100,3350,0400,3350)

oPrint:SayBitmap(0120,0090,"logo.bmp",0455,0120)   

SM0->(DbSeek(cEmpAnt+cfilAnt))

oPrint:Say  (0320,2660,STR0004+time(),oFont11)//"Hora: "
oPrint:Say  (0320,0090,STR0005+Alltrim(SM0->M0_NOME)+STR0006+Alltrim(SM0->M0_FILIAL),oFont11) //"Empresa: "##" / Filial: "
oPrint:Say  (0150,0650,STR0007+cMesDe+STR0008+cMesAte+STR0009+cTipo,oFont12) //"Rela็ใo de licita็๕es por modalidade: Perํodo "//" Modalidade: "
oPrint:Say  (0320,2150,STR0010+DTOC(date()),oFont11) //"Dt. Ref.: "

oPrint:Line (0450,0050,0450,3350)
oPrint:Line (0400,0050,0450,0050) 
oPrint:Line (0400,0400,0450,0400)
oPrint:Line (0400,0800,0450,0800)
oPrint:Line (0400,1050,0450,1050) 
oPrint:Line (0400,1500,0450,1500) 
oPrint:Line (0400,1850,0450,1850)
oPrint:Line (0400,2350,0450,2350)
oPrint:Line (0400,2750,0450,2750)
oPrint:Line (0400,3050,0450,3050)
oPrint:Line (0400,3350,0450,3350)

oPrint:Say  (0405,0080,STR0011,oFont11) //"Nบ PROC. LIC."
oPrint:Say  (0405,0450,STR0012,oFont11)//"Nบ PROC."
oPrint:Say  (0405,0840,STR0013,oFont11)//"PUBL. IN"
oPrint:Say  (0405,1100,STR0014,oFont11)   //"OBJETO"
oPrint:Say  (0405,1550,STR0015,oFont11)  //"VALOR"
oPrint:Say  (0405,1950,STR0016,oFont11)//"VENCEDOR"
oPrint:Say  (0405,2400,STR0017,oFont11)//"Nบ CONTRATO"   
oPrint:Say  (0405,2780,"Nบdo Pedido",oFont11)//Numero do Pedido   // edu
oPrint:Say  (0405,3100,STR0018,oFont11)//"DATA PED/C"

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpRoda() บAutor  ณ Totvs              บ Data ณ  01/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega as defini็oes do rodape do relatorio		          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GCP - Gestใo de Compras Publicas                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function ImpRoda()
      
oPrint:Line (2300,0050,2300,3320) //edu 0903
oPrint:Line (2350,0050,2350,3320)
oPrint:Line (2300,0050,2350,0050)
oPrint:Line (2300,3020,2350,3020)
                        
oPrint:Say  (2310,2725,STR0019+StrZero(nPag,3),oFont8)//"Pagina: "
oPrint:EndPage()

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGCPR07DATABบAutor  ณ Totvs              บ Data ณ  01/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a data do pedido ou do contrato                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  
Static Function GCPR07DATAB()
Local aArea := GetArea()
Local cRet	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณO campo que nใo estiver nulo irแ indicar a data       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
Do Case
    Case !Empty((cAliasQry)->CNC_NUMERO) 
    	cRet 	:= dToc(GetAdvFVal("CN9","CN9_DTINIC",xFilial("CN9")+(cAliasQry)->CNC_NUMERO,1)) 
    Case !Empty((cAliasQry)->C7_EMISSAO) 
    	cRet	:= dToc(STOD((cAliasQry)->C7_EMISSAO))	    
    Case !Empty((cAliasQry)->C5_EMISSAO) 
    	cRet	:= dToc(STOD((cAliasQry)->C5_EMISSAO))
	Otherwise
		cRet	:= "    -"
EndCase

RestArea( aArea )
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGCPR07CONบAutor  ณ  Eduardo Dias      บ Data ณ  01/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o numero do contrato                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GCP - Gestใo de Compras Publicas                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GCPR07CON()
Local aArea := GetArea()
Local cRet	:= ""
	
If !Empty((cAliasQry)->CNC_NUMERO) 
	cRet := (cAliasQry)->CNC_NUMERO
	cRet := Transform(cRet,PesqPict("CN9","CN9_NUMERO"))
Else
	cRet	:= "-"
EndIf

RestArea( aArea )
Return cRet
                   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGCPR07PED บAutor  ณ Eduardo Dias       บ Data ณ  01/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o numero do pedido de compras                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GCP - Gestใo de Compras Publicas                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GCPR07PED()
Local aArea := GetArea()
Local cRet	:= ""
	
If !Empty((cAliasQry)->C7_NUM) 
	cRet := (cAliasQry)->C7_NUM
	cRet := Transform(cRet,PesqPict("SC7","C7_NUM"))
Else
	cRet	:= "-"
EndIf

RestArea( aArea )
Return cRet

