#INCLUDE "PROTHEUS.ch"      
#INCLUDE "MATR816.ch"    
#Include "TopConn.CH"  
 		               
 	
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATR816.PRW  ³ Autor ³ Demetrio Fontes De Los Rios ³ Data ³ 28/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio imprime pedido de vendas por familia                       ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Calzado                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.           		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ gsantacruz ³25/08/10³ Mej  ³Que muestre los diferentes prg de produccion que    ³±±
±±³            ³        ³      ³tenga un item del pedido                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ gsantacruz ³26/09/11³      ³Se agrego total general.                			³±±
±±³            ³        ³      ³                                       			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ gsantacruz ³09/12/11³      ³Cambios el status por el campo datperf, para indicar³±±
±±³            ³        ³      ³que la orden esta en produccion.                    ³±±
±±³            ³        ³      ³                                       			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ arodriguez ³13/01/12³      ³Correcciones en filtro del parametro de estado      ³±±
±±³            ³        ³      ³(items sin o con programacion, prog. parcial, etc.) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ arodriguez ³18/01/12³TEJHGC³Sin programar: Debe considerar cantidades           ³±±
±±³            ³        ³      ³parciales (remanente)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ arodriguez ³17/02/12³      ³Nueva pregunta: Facturados? identifica ítems fact.  ³±±
±±³ FNC 00000004084/2012³TENYPU³anticipadamente, combina con otro status            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Function MATR816()  
   
	Local clPar     := "MATR816" 
	Local olReport  := NIL   
	Local llAnali   := .F.
	Local llTodos   := .F.
	Local llFacts   := .F.

	Private apFam   := {}
	Private apItn   := {}    
	Private apSayR  := {}   
	Private nStatus:=0

	aAdd(apSaYR,OemToAnsi(STR0001)) // | [1]   - "Pedido de Venda por Familia"   
	aAdd(apSaYR,OemToAnsi(STR0002)) // | [2]   - "Relatório exibe pedido de vendas por familia"
	aAdd(apSaYR,OemToAnsi(STR0003)) // | [3]   - "Sintético"
	aAdd(apSaYR,OemToAnsi(STR0004)) // | [4]   - "Analítico"
	aAdd(apSaYR,OemToAnsi(STR0005)) // | [5]   - "Código" 
	aAdd(apSaYR,OemToAnsi(STR0006)) // | [6]   - "Família"
	aAdd(apSaYR,OemToAnsi(STR0007)) // | [7]   - "Quantidade"
	aAdd(apSaYR,OemToAnsi(STR0008)) // | [8]   - "Cabeçalho"
	aAdd(apSaYR,OemToAnsi(STR0009)) // | [9]   - "Itens"  
	aAdd(apSaYR,OemToAnsi(STR0010)) // | [10]  - "Sem Programar"  
	aAdd(apSaYR,OemToAnsi(STR0011)) // | [11]  - "Programado"  
	aAdd(apSaYR,OemToAnsi(STR0012)) // | [12]  - "Em Producao"  
	aAdd(apSaYR,OemToAnsi(STR0013)) // | [13]  - "Em Armazem PT"  
	aAdd(apSaYR,OemToAnsi(STR0014)) // | [14]  - "Faturado"   
	aAdd(apSaYR,OemToAnsi(STR0015)) // | [15]  - "Descrição"  
	aAdd(apSaYR,OemToAnsi(STR0016)) // | [16]  - "Programa"
	aAdd(apSaYR,OemToAnsi(STR0017)) // | [17]  - "Pedido"
	aAdd(apSaYR,OemToAnsi(STR0018)) // | [18]  - "Item"
	aAdd(apSaYR,OemToAnsi(STR0019)) // | [19]  - "Estado"
	aAdd(apSaYR,OemToAnsi(STR0020)) // | [20]  - "Emissao"
	aAdd(apSaYR,OemToAnsi(STR0021)) // | [21]  - "Entrega"
	aAdd(apSaYR,OemToAnsi(STR0022)) // | [22]  - "Cliente"
	aAdd(apSaYR,OemToAnsi(STR0023)) // | [23]  - "Nome"

	if !Pergunte(clPar,.T.) 
		Return()
	EndIf            
	
	nStatus:=val(substr(mv_par07,1,1))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01 - De Pedido?  - Numero do pedido inicial              ³
	//³ mv_par02 - Ate Pedido? - Numero do pedido final                ³
	//³ mv_par03 - De Emissao? - Data inicial de emissao do pedido     ³
	//³ mv_par04 - Ate Emissao? - Data final de emissao do pedido      ³ 
	//³ mv_par05 - De Data Entrega? - Data entrega inicial             ³
	//³ mv_par06 - Ate Data Entrega - Data entrega final               ³ 
	//³ mv_par07 - Status ? - Combo com opcoes:                        ³
	//³      						                                   ³ 
	//³      						[1] - Todos			               ³  
	//³      						[2] - Sem Programar                ³  
	//³	    						[3] - Programado                   ³
	//³	    						[4] - Programacion parcial         ³
	//³ 	   						[5] - Em Producao                  ³
	//³         					[6] - Em Armazen PT                ³
	//³         					[7] - Faturado                     ³ 
	//³      						                                   ³   
	//³ mv_par08 - Status ? - Combo com opcoes:                        ³
	//³      						                                   ³  
	//³                     		[1] - Analítico                    ³  
	//³                    			[2] - Sintético                    ³
	//³      						                                   ³										
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ CHAMA TREPORT     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If FindFunction("TRepInUse") .And. TRepInUse()    

		llAnali  := Iif(mv_par08==1,.T.,.F.)
		llTodos:=Iif(nstatus==1,.T.,.F.)
		llFacts  := Iif(mv_par09==1,.T.,.F.)

		//llTodos  := Iif(mv_par08==2,.T.,.F.) 
		olReport := FDef816(clPar,llAnali,llTodos,llFacts)
		olReport:PrintDialog()	
	EndIf   
Return Nil  
    
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |FDef816(clPar,llAnali)                      |                     ³±±     
±±³          ³Autor       ³Demetrio Fontes De Los Rios           ³Data ³28/09/09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o | Funcao que defini as Sections e Celulas do relatorio             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ clPar    := Parametros                                           |±±     
±±³          ³ llAnali  := Se .T. = Relatorio analitico (imprime itens)         |±±  
±±³          ³ llTodos  := Se .T. = Incluye todos los status                    |±±  
±±³          ³ llFacts  := Considera peds facturados anticipados, combina status|±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ olReport                                                         ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ MATR816                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/ 
Static Function FDef816(clPar,llAnali,llTodos,llFacts)

	Local olReport    := NIL  
	Local olSecFam    := NIL
	Local olSecItn    := NIL 
	Local clNomeProg  := "MATR816"     
	Local clTitle     := apSaYR[1]+Space(1)+Iif((llAnali==.T.),apSaYR[4],apSaYR[3]) +STR0027+ DTOC(MV_PAR03) +STR0028+DTOC(MV_PAR04)//" Del "  " al "
	Local clDesc      := apSaYR[2]     
	Local nlTamCli    := ((TamSx3("C5_CLIENTE")[1]+TamSx3("C5_LOJACLI")[1])+1)  
	
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ OBJETO DO RELATORIO  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	olReport:=TReport():New(clNomeProg,clTitle,clPar,{|olReport| FPrintRep816(olReport,llAnali,llTodos,llFacts) },clDesc)
	olReport:SetLandscape()        

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ SECTION FAMILIA (1)  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	olSecFam := TRSection():New(olReport,apSaYR[8],"FAM") 
	olSecFam:SetHeaderSection():=.F.      
		TRCell():New(olSecFam,"B1_BASE"		,"FAM",apSaYR[5]  ,PesqPict("SB1","B1_BASE")     ,TamSx3("B1_BASE")[1]    ,,,,,,,,.F.,,)   
		TRCell():New(olSecFam,"BR_DESCPRD"  ,"FAM",apSaYR[6]  ,PesqPict("SBR","BR_DESCPRD")  ,TamSx3("BR_DESCPRD")[1] ,,,,,,,,.F.,,)  
		TRCell():New(olSecFam,"C6_TOTQTD"   ,"FAM",apSaYR[7]  ,"999,999,999.99"   ,14 ,,,,,,,,.F.,,)    	   
	olReport:Section(1):SetHeaderPage():=.T.  
	
	
	If llAnali
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ SECTION ITENS (2)    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ             
		olSecItn := TRSection():New(olReport,apSaYR[9],"ITN")  
		olSecItn:SetHeaderSection():=.F.      
			TRCell():New(olSecItn,"C6_PRODUTO"	  ,"ITN",apSaYR[5]     ,PesqPict("SC6","C6_PRODUTO")    ,TamSx3("C6_PRODUTO")[1]     ,,,,,,,,.F.,,)   
			TRCell():New(olSecItn,"B1_DESC"       ,"ITN",apSaYR[15]    ,PesqPict("SB1","B1_DESC")       ,TamSx3("B1_DESC")[1]     ,,,,,,,,.F.,,)  
			TRCell():New(olSecItn,"C6_QTDVEN"     ,"ITN",apSaYR[7]     ,PesqPict("SC6","C6_QTDVEN")     ,TamSx3("C6_QTDVEN")[1]      ,,{||iif(C6_QTDVEN==0,space(TamSx3("C6_QTDVEN")[1]),C6_QTDVEN)},,,,,,.F.,,)
			TRCell():New(olSecItn,"C6_NUM"        ,"ITN",apSaYR[17]    ,PesqPict("SC6","C6_NUM")        ,TamSx3("C6_NUM")[1]         ,,,,,,,,.F.,,)      
			TRCell():New(olSecItn,"C6_ITEM"       ,"ITN",apSaYR[18]    ,PesqPict("SC6","C6_ITEM")       ,TamSx3("C6_ITEM")[1]        ,,,,,,,,.F.,,)      
			TRCell():New(olSecItn,"ESTADO"        ,"ITN",apSaYR[19]    ,"@!"                            ,30                          ,,,,,,,,.F.,,)            
			TRCell():New(olSecItn,"C5_EMISSAO"    ,"ITN",apSaYR[20]    ,PesqPict("SC5","C5_EMISSAO")    ,TamSx3("C5_EMISSAO")[1]     ,,{||iif(empty(c5_emissao),space(12),c5_emissao)},,,,,,.F.,,   ) 
			TRCell():New(olSecItn,"C5_FECENT"     ,"ITN",apSaYR[21]    ,PesqPict("SC5","C5_FECENT")     ,TamSx3("C5_FECENT")[1]      ,,{||iif(empty(C5_FECENT),space(12),C5_FECENT)},,,,,,.F.,,)     	            
			TRCell():New(olSecItn,"C5_CLIENTE"    ,"ITN",apSaYR[22]    ,PesqPict("SC5","C5_CLIENTE")    ,(nlTamCli)                  ,,,,,,,,.F.,,) 
			TRCell():New(olSecItn,"A1_NOME"       ,"ITN",apSaYR[23]    ,PesqPict("SA1","A1_NOME")       ,TamSx3("A1_NOME")[1]        ,,,,,,,,.F.,,)
			TRCell():New(olSecItn,"HN_PROGRAM"    ,"ITN",apSaYR[16]    ,PesqPict("SC6","C6_PROGRAM")    ,TamSx3("C6_PROGRAM")[1]     ,,,,,,,,.F.,,)      
		olReport:Section(2):SetHeaderPage():=.T. 
	EndIf
                          
Return olReport    

         
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |FPrintRep816(olReport,llAnali)                     |              ³±±     
±±³          ³Autor       ³Demetrio Fontes De Los Rios           ³Data ³28/09/09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o | Funcao que imprime as informacoes dentro do laco                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ olReport := Objeto com as Sections e Celulas                     |±±     
±±³          ³ llAnali  := Se .T. = Relatorio analitico (imprime itens)         |±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ olReport                                                         ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ MATR816                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/ 
Static Function FPrintRep816(olReport,llAnali,llTodos,llFacts)     
                                                                 
	Local olSec1    := olReport:Section(1)
	Local olSec2    := NIL         
	Local clWhere   := ""  
	Local clStatus  := "" 
	Local clCond    := ""
	Local clCond2   := "" 
	Local clTabFam  := ""
	Local clTabItn  := ""     
	Local alEsFam   := {}
	Local alEsItn   := {}     
	Local nlCont    := 0  
	Local nTotGral  :=0           
CURSORWAIT()    
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ VARIAVEIS DE CONDICOES          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
/*if !llTodos 
		If nStatus==2   //sin programar
			clWhere:= " AND C6_PROGRAM = ' ' "
			clStatus:= Upper(AllTrim(apSayR[10])) 
			clCond := "Empty(SC6->C6_PROGRAM)"
		ElseIf nStatus==3 .OR.  nStatus==4    //programado o programado parcialmente
	   		clWhere:= " AND C6_PROGRAM <> ' ' "
	   		clStatus:= Upper(AllTrim(apSayR[11])) 
	   		clCond := "!Empty(SC6->C6_PROGRAM)"
		ElseIf nStatus==5 .or. nStatus==6  //en produccion o almacen de pt
	   		clWhere:= " AND C6_NUMOP <> ' ' "   
	   		clCond := "!Empty(SC6->C6_NUMOP)"
	   		If nStatus==5 
	   			clWhere+= " AND C2_STATUS = 'N' " 
	   			clStatus:= Upper(AllTrim(apSayR[12])) 
	   			clCond2 := "SC2->C2_STATUS == 'N'" 
	   		ElseIf nStatus==6
	   			clWhere+= " AND C2_STATUS = 'S' " 
	   			clStatus:= Upper(AllTrim(apSayR[13])) 
	   			clCond2 := "SC2->C2_STATUS == 'S'" 
	   		EndIf  			
		Else                                                              
			clWhere:= " AND C6_NOTA <> ' ' "	
			clStatus:= Upper(AllTrim(apSayR[14]))  
			clCond := "!Empty(SC6->C6_NOTA)"
		EndIf       
    EndIf   
	                                       
	*/
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ CRIA TABELAS TEMPORARIA         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
 	aadd(alEsFam,{"B1_BASE"     ,"C", TamSx3("B1_BASE")[1]     ,0                      })                           
	aadd(alEsFam,{"BR_DESCPRD"  ,"C", TamSx3("BR_DESCPRD")[1]  ,0                      })                        
	aadd(alEsFam,{"C6_TOTQTD"   ,"N", TamSx3("C6_QTDVEN")[1]   ,TamSx3("C6_QTDVEN")[2] })   
	
	clTabFam := ""
	clTabFam := CriaTrab(alEsFam,.T.)
	dbUseArea(.T.,,clTabFam,"FAM",.F.,.F.)
	Index on B1_BASE TAG IND1 TO &clTabFam

	
             
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ SE ANALITICO - CRIA TABELA DE ITENS               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If llAnali    
	
		aadd(alEsItn,{"ITN_BASE"    ,"C", TamSx3("B1_BASE")[1]      ,0                      })     //  |     
		aadd(alEsItn,{"B1_DESC"     ,"C", TamSx3("B1_DESC")[1]      ,0                      })     //  | 
		aadd(alEsItn,{"C6_NUM"      ,"C", TamSx3("C6_NUM")[1]       ,0                      })     //  | 
		aadd(alEsItn,{"C6_ITEM"     ,"C", TamSx3("C6_ITEM")[1]      ,0                      })     //  | 
		aadd(alEsItn,{"C6_PRODUTO"  ,"C", TamSx3("C6_PRODUTO")[1]   ,0                      })     //  |     ESTRUTURA    
		aadd(alEsItn,{"C6_QTDVEN"   ,"N", TamSx3("C6_QTDVEN")[1]    ,TamSx3("C6_QTDVEN")[2] })     //  |     TABELA
		aadd(alEsItn,{"C5_CLIENTE"  ,"C", TamSx3("C5_CLIENTE")[1]   ,0                      })     //  |     DE
		aadd(alEsItn,{"C5_LOJACLI"  ,"C", TamSx3("C5_LOJACLI")[1]   ,0                      })     //  |     ITENS
		aadd(alEsItn,{"A1_NOME"     ,"C", TamSx3("A1_NOME")[1]      ,0                      })     //  | 
		aadd(alEsItn,{"C5_EMISSAO"  ,"D", TamSx3("C5_EMISSAO")[1]   ,0                      })     //  |  
		aadd(alEsItn,{"C5_FECENT"   ,"D", TamSx3("C5_FECENT")[1]    ,0                      })     //  |
		aadd(alEsItn,{"HN_PROGRAM"  ,"C", TamSx3("HN_PROGRAM")[1]   ,0                      })     //  |      
		aadd(alEsItn,{"ESTADO"      ,"C", 30                        ,0                      })     //  | 
		
		clTabItn := ""
		clTabItn := CriaTrab(alEsItn,.T.)
		dbUseArea(.T.,,clTabItn,"ITN",.F.,.F.)
		Index on ITN_BASE TAG IND1 TO &clTabItn

		olSec2 := olReport:Section(2)
    	dbSelectArea("ITN") 
    	ITN->(dbsetorder(1))
		ITN->(dbGoTop())	 

	EndIf 
	//
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ SELECAO DOS REGISTROS           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	#IFDEF TOP 
		FMTOP816(clWhere,clStatus,llAnali,llTodos,llFacts)  	
	#ELSE 
		FMDBF816(clCond,clCond2,clStatus,llAnali,llTodos)          			            
	#ENDIF	 

CURSORARROW()    	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IMPRESSAO            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	DbSelectArea("FAM")
	DbSetOrder(1)
	FAM->(dbGoTop())

	olReport:SetMeter(RecCount())

	While FAM->(!Eof()) 
		If olReport:Cancel()
			Exit
		EndIf
		                 
		olSec1:Init()
		olSec1:PrintLine()
		nTotGral+=FAM->C6_TOTQTD
	    
		If llAnali
			dbSelectArea("ITN")

			ITN->(dbGoTop())
			If dbSeek(FAM->B1_BASE)
				olSec2:Init()
				While ITN->(!Eof()) .And. ITN->ITN_BASE == FAM->B1_BASE
					olSec2:PrintLine()
					ITN->(dbSkip())
				EndDo      
				olSec2:Finish()  
			EndIf 
		EndIf
		
		DbSelectArea("FAM")
		FAM->(DbSkip())  
		
		olSec1:Finish()
		olReport:IncMeter()  
	EndDo  
	
	olSec1:Init()               
	olSec1:Cell("B1_BASE"):SetValue("") 
	olSec1:Cell("BR_DESCPRD"):SetValue(STR0029)  //"Total-->"
	olSec1:Cell("C6_TOTQTD"):SetValue( NTOTGRAL) 
	olSec1:PrintLine()
	olSec1:Finish()   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ EXCLUI TABELAS TEMPORARIAS       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	  
	FAM->(dbCloseArea())	
	If File( AllTrim(clTabFam)+GetDBExtension())       
		Ferase(AllTrim(clTabFam)+GetDBExtension())       
	EndIf    
	
	If llAnali
		ITN->(dbCloseArea())	
		If File( AllTrim(clTabItn)+GetDBExtension())         
			Ferase(AllTrim(clTabItn)+GetDBExtension())       
		EndIf  
	EndIf  

Return olReport	       

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |FMTOP816(clWhere,clStatus,llAnali)                 |              ³±±     
±±³          ³Autor       ³Demetrio Fontes De Los Rios           ³Data ³29/09/09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o | Funcao chamada no caso da consulta ser TOP. Atualiza os          ³±± 
±±Ã          | arrays que alimentam o relatorio                                 ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ clWhere   := Condicoes da Query                                  |±±          
±±³          ³ clStatus  := Status do registro                                  |±± 
±±³          ³ llAnali   := Se .T. = Relatorio analitico (imprime itens)        |±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ NIL                                                              ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ MATR816                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/ 

Static Function FMTOP816(clWhere,clStatus,llAnali,llTodos,llFacts)
	
	Local clSql:=""
    Local nCantP:=0
    Local aExiste:={}
    Local aExiste2:={}  
	Local nCantPend := 0
	Local lEsParcial := .F.
	Local cTipo2 := ""
	Local clStatus2 := ""

	clSql:=""     
	clSql+="SELECT C6_NUM, C6_ITEM, C6_PRODUTO, C6_QTDVEN,B1_BASE , BR_DESCPRD, C6_NOTA,	C6_PROGRAM, B1_DESC  "
		clSql+=" , C5_CLIENTE "
		clSql+=" , C5_LOJACLI "
		clSql+=" , A1_NOME "
		clSql+=" , C5_EMISSAO " 
		clSql+=" , C5_FECENT "  
		clSql+=" , C2_STATUS, C2_NUM, C2_TPOP,c2_datrf  "
		clSql+=" , HN_PROGRAM,HN_CANT "

	clSql+=" ,C6_QTDVEN FROM "
	clSql+= RetSqlName("SC5") + " SC5, " 
	clSql+= RetSqlName("SB1") + " SB1, "  
	clSql+= RetSqlName("SA1") + " SA1,  "
	clSql+= RetSqlName("SBR") + " SBR, " 
	clSql+= RetSqlName("SC6") + " SC6 "
	clSql+=" LEFT JOIN "+RetSqlName("SHN") + " SHN ON   C6_NUM=HN_PEDIDO AND C6_ITEM=HN_ITEM AND C6_PRODUTO=HN_PRODUTO   AND SHN.D_E_L_E_T_ = ' '  AND HN_FILIAL = '" + xFilial("SHN") + "' "     	
	clSql+=" LEFT JOIN "+RetSqlName("SC2") + " SC2 ON   C6_NUM=C2_PEDIDO AND C6_ITEM=C2_ITEMPV AND C6_PRODUTO=C2_PRODUTO   AND SC2.D_E_L_E_T_ = ' '  AND C2_FILIAL = '" + xFilial("SC2") + "' "     	


	clSql+=" WHERE "
	If ( TcSrvType()=="AS/400" )      
	   			clSql+="SC5.@DELETED@ = ' ' "
				clSql+=" AND SC6.@DELETED@ = ' '   "
				clSql+=" AND SB1.@DELETED@ = ' '   "    
				clSql+=" AND SBR.@DELETED@ = ' '   "
				clSql+=" AND SA1.@DELETED@ = ' '   "   


	ELSE 
				clSql+=" SC5.D_E_L_E_T_ = ' ' "
				clSql+=" AND SC6.D_E_L_E_T_ = ' '   "
				clSql+=" AND SB1.D_E_L_E_T_ = ' '   "    
				clSql+=" AND SBR.D_E_L_E_T_ = ' '   "		
				clSql+=" AND SA1.D_E_L_E_T_ = ' '   "	 


	ENDIF       
	clSql+=" AND C6_NUM=C5_NUM "             
	clSql+=" AND BR_BASE=B1_BASE "		
	clSql+=" AND B1_COD=C6_PRODUTO "      
	clSql+=" AND A1_COD=C5_CLIENTE AND A1_LOJA= C5_LOJACLI "

	clSql+=" AND A1_FILIAL = '" + xFilial("SA1") + "' "
	clSql+=" AND C5_FILIAL = '" + xFilial("SC5") + "' "
	clSql+=" AND C6_FILIAL = '" + xFilial("SC6") + "' " 
	clSql+=" AND B1_FILIAL = '" + xFilial("SB1") + "' " 
	clSql+=" AND BR_FILIAL = '" + xFilial("SBR") + "' "           
	      
	
	clSql+=" AND	C6_NUM     BETWEEN '"  + mv_par01 + "' AND '" + mv_par02 + "' "
	clSql+=" AND	C5_EMISSAO BETWEEN '"  + DtoS(mv_par03) + "' AND '" + DtoS(mv_par04) + "' "
	clSql+=" AND    C5_FECENT  BETWEEN  '" + DtoS(mv_par05) + "' AND '" + DtoS(mv_par06) + "' "
	clSql+=clWhere   
	clSql+=" ORDER BY B1_BASE,C6_NUM,C6_ITEM,C6_PRODUTO,HN_PROGRAM "
	TcQuery clSql new Alias "TMPSEL"   
	TCSETFIELD("TMPSEL","C5_EMISSAO","D",8)	 
	TCSETFIELD("TMPSEL","C5_FECENT","D",8)	 
	aExiste:={}
	aExiste2:={}
	dbSelectArea("TMPSEL")
	TMPSEL->(dbGoTop())    
	While TMPSEL->(!EOF())                           
		//lBan:= .f.                     
		cTipo := '0'
		nCantPend := 0
		cTipo2 := ""
		clStatus2 := ""
		//if !llTodos
		If llFacts
			If !Empty(TMPSEL->C6_NOTA)		// Faturado
				cTipo2 := "6"
				clStatus2 := OemToAnsi(STR0014)
			EndIf		
		Endif
		  
				If Empty(TMPSEL->C6_PROGRAM)
					cTipo	:= "1"	// Sem Programar
					clStatus:=OemToAnsi(STR0010)
				Else
					cTipo	:= "2"	// Programado
					clStatus:=OemToAnsi(STR0011)
					lEsParcial := MTC131EsParcial(TMPSEL->C6_NUM,TMPSEL->C6_ITEM,TMPSEL->C6_PRODUTO,TMPSEL->C6_QTDVEN,@nCantPend)
					If lEsParcial
						cTipo	:= "3" //Programado parcial => cantidad sin programar
	   					clStatus:=OemToAnsi(STR0025)
					else
						//If !Empty(TMPSEL->C2_NUM) .AND. Alltrim(TMPSEL->C2_STATUS) == "N" .AND. Alltrim(TMPSEL->C2_TPOP) == "F"		// Em Produção
						If !Empty(TMPSEL->C2_NUM) .AND. empty(TMPSEL->c2_datrf ) .AND. Alltrim(TMPSEL->C2_TPOP) == "F" // Em Produção						
							cTipo	:= "4"
							clStatus:=OemToAnsi(STR0012)
						Else
							//If !Empty(TMPSEL->C2_NUM) .AND. Alltrim(TMPSEL->C2_STATUS) == "S"	// No Armazem
							If !Empty(TMPSEL->C2_NUM) .AND. !empty(TMPSEL->c2_datrf ) .AND. Alltrim(TMPSEL->C2_TPOP) == "F" ;
									                   .and.  Empty(TMPSEL->C6_NOTA)//en almacen
								cTipo	:= "5"     
								clStatus:=OemToAnsi(STR0013)
							else
								If !Empty(TMPSEL->C6_NOTA)		// Faturado
									cTipo	:= "6"     
									clStatus:=OemToAnsi(STR0014)
									cTipo2 := ""
									clStatus2 := ""
								EndIf		

							endif	
						EndIf                     
					endif	
				EndIf
		  /*	else
				lBan:= .t.	
            endif*/
            if llTodos .OR. val(cTipo)+1==nstatus .Or. (nStatus == 2 .And. nCantPend > 0)
               IF (Ascan(aExiste,{|x|X[1]+X[2]+X[3]+X[4]==TMPSEL->C6_NUM+TMPSEL->C6_item+TMPSEL->C6_produto+If(nStatus == 2 .And. nCantPend > 0,"",TMPSEL->HN_PROGRAM)}))==0
					aadd(aExiste,{TMPSEL->C6_NUM,TMPSEL->C6_item,TMPSEL->C6_produto,If(nStatus == 2 .And. nCantPend > 0,"",TMPSEL->HN_PROGRAM)})

					If nStatus == 1 .And. nCantPend > 0
						If (Ascan(aExiste,{|x|X[1]+X[2]+X[3]+X[4]==TMPSEL->C6_NUM+TMPSEL->C6_item+TMPSEL->C6_produto}))==0
							aadd(aExiste,{TMPSEL->C6_NUM,TMPSEL->C6_item,TMPSEL->C6_produto,""})
						Endif
					Endif

					nCantP	:=0
					cDesc	:=''
					cCod	:=''
					cPed	:=''
					cItem	:=''
					cCte	:=''
					cNom	:=''
					cEdo    :=''
					cEmi	:=ctod( "  /  /  " )
					cFecE	:=ctod( "  /  /  " )
					cSta	:=''
	               
				  if (Ascan(aExiste2,{|x|X[1]+X[2]+X[3]==TMPSEL->C6_NUM+TMPSEL->C6_item+TMPSEL->C6_produto}))==0
					    aadd(aExiste2,{TMPSEL->C6_NUM,TMPSEL->C6_item,TMPSEL->C6_produto})
					    cDesc:=TMPSEL->B1_DESC 
		                cCod:=TMPSEL->C6_PRODUTO 
					    If nStatus == 2 .And. nCantPend > 0
							// 2-Sin programar (remanente)
							clStatus := OemToAnsi(STR0010)
							nCantP := nCantPend
					    ElseIf cTipo $ "0/1/2/6"
							// (0)1-Todos, (1)2-Sin programar, (2)3-Programados, (6)7-Facturado
							nCantP := TMPSEL->C6_QTDVEN
						Else
							// 4-Programacion parcial, 5-En produccion, 6-En almacen PT
							nCantP := TMPSEL->HN_CANT
						Endif
	   	               	cPed	:=TMPSEL->C6_NUM
						cItem	:=TMPSEL->C6_ITEM 
						cCte	:=TMPSEL->C5_CLIENTE+TMPSEL->C5_LOJACLI 
						cNom	:=TMPSEL->A1_NOME 
						cEdo    :=clStatus
						cEmi	:=TMPSEL->C5_EMISSAO 
						cFecE	:=TMPSEL->C5_FECENT 
						cSta	:= clStatus2 + If( Empty(clStatus2), "", " - ") + clStatus
				  endif	
	               
	               IF FAM->(DBSEEK(TMPSEL->B1_BASE))
		               	 RecLock("FAM",.F.)
	               ELSE
	            		 RecLock("FAM",.T.) 
						 FAM->B1_BASE		:=TMPSEL->B1_BASE
						 FAM->BR_DESCPRD	:=TMPSEL->BR_DESCPRD
					ENDIF	
					FAM->C6_TOTQTD	+=nCantP
					FAM->(MsUnLock())
					if llAnali
							RecLock("ITN",.T.)
							ITN->B1_DESC	:=cDesc //TMPSEL->B1_DESC   
							ITN->ITN_BASE	:=TMPSEL->B1_BASE 
							ITN->C6_NUM		:=cPed
							ITN->C6_ITEM	:=cItem
							ITN->C6_PRODUTO	:=cCod //TMPSEL->C6_PRODUTO 
				 			ITN->C6_QTDVEN	:=nCantP 
							ITN->C5_CLIENTE	:=cCte
							ITN->A1_NOME	:=cNom 
							ITN->ESTADO     :=cSta
							ITN->C5_EMISSAO	:=cEmi
							ITN->C5_FECENT	:=cFecE
							ITN->HN_PROGRAM	:=If(nStatus == 2 .And. nCantPend > 0,"",TMPSEL->HN_PROGRAM)
							ITN->(MsUnLock())

						If nStatus == 1 .And. nCantPend > 0
							RecLock("FAM",.F.)
							FAM->C6_TOTQTD	+=nCantPend
							FAM->(MsUnLock())

							RecLock("ITN",.T.)
							ITN->B1_DESC	:=cDesc //TMPSEL->B1_DESC   
							ITN->ITN_BASE	:=TMPSEL->B1_BASE 
							ITN->C6_NUM		:=cPed
							ITN->C6_ITEM	:=cItem
							ITN->C6_PRODUTO	:=cCod //TMPSEL->C6_PRODUTO 
				 			ITN->C6_QTDVEN	:=nCantPend
							ITN->C5_CLIENTE	:=cCte
							ITN->A1_NOME	:=cNom 
							ITN->ESTADO     :=OemToAnsi(STR0010)
							ITN->C5_EMISSAO	:=cEmi
							ITN->C5_FECENT	:=cFecE
							ITN->(MsUnLock())
						Endif
					endif
				ENDIF
			endif		
			TMPSEL->(dbSkip())
	EndDo
	TMPSEL->(dbCloseArea())     
	                 
			   			//---------------------------
Return Nil    

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |F816Stat(clNum,clItem)                                            ³±±     
±±³          ³Autor       ³Demetrio Fontes De Los Rios           ³Data ³01/10/09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o | Funcao verifica o Status do Pedido                               ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ clNum    := Numero do Pedido                                     |±±     
±±³          ³ clItem   := Item do Pedido                                       |±±        
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ clRet := Status do item                                          ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ MATR816                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/ 
#IFNDEF TOP
Static Function F816Stat(clNum,clItem)

	Local clRet  := ""   
	Local alArea := GetArea()   
              
	clNum  := PadR(AllTrim(clNum),TamSX3("C6_NUM")[1])  
	clItem := PadR(AllTrim(clItem),TamSX3("C6_ITEM")[1])
	dbSelectArea("SC6")
	dbSetOrder(1)
	SC6->(dbGoTop())
	If dbSeek(xFilial("SC6")+clNum+clItem)
		If Empty(SC6->C6_PROGRAM)  				
			clRet:= apSaYR[10]	 				// SEM PROGRAMAR
		ElseIf !Empty(SC6->C6_NOTA)  
			clRet:= apSaYR[14]	   				// FATURADO  
		ElseIf !Empty(SC6->C6_PROGRAM)  
			clRet:= apSaYR[11]	  			 	// PROGRAMADO     
		ElseIf !Empty(SC6->C6_NUMOP)
			dbSelectArea("SC2")
			dbSetOrder(1)
			SC2->(dbGoTop())  
			If dbSeek(xFilial("SC2")+PadR(AllTrim(SC6->C6_NUMOP),TamSX3("C2_NUM"))) 
				If UPPER(AllTrim(SC2->C2_STATUS)) == "N"    
					clRet:= apSaYR[12]	  		 // PRODUCAO 	
				Else 
					clRet:= apSaYR[13]	   		// ARMAZEM PT 	
				EndIf
			EndIf
		EndIf
	EndIf            

	RestArea(alArea)
Return clRet            
#ENDIF

    

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |FMDBF816(clCond, clCond2, clStatus, llAnali)       |              ³±±     
±±³          ³Autor       ³Demetrio Fontes De Los Rios           ³Data ³29/09/09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o | Funcao chamada no caso da consulta ser em DBF. Atualiza os       ³±± 
±±Ã          | arrays que alimentam o relatorio                                 ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ clCond    := Condicao da consulta                                |±±     
±±³          ³ clCond2   := Condicao da consulta                                |±±        
±±³          ³ clStatus  := Status do registro                                  |±± 
±±³          ³ llAnali   := Se .T. = Relatorio analitico (imprime itens)        |±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ NIL                                                              ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ MATR816                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/ 
#IFNDEF TOP
Static Function FMDBF816(clCond, clCond2, clStatus, llAnali, llTodos)

	Local llFaz      := .F.
	Local nlQtdVnd   := 0
	Local nlPos      := 0
	
	Iif(llTodos==.T.,clCond:=".T.",)
	
	dbSelectArea("SC5")
	dbSetOrder(2)
	SC5->(dbGoTop())
	While SC5->(!EOF()) 
		If (SC5->C5_EMISSAO>=MV_PAR03) .AND. (SC5->C5_EMISSAO<=MV_PAR04);
			.AND. (SC5->C5_NUM>=MV_PAR01) .AND. (SC5->C5_NUM<=MV_PAR02) ; 
			.AND. (SC5->C5_FECENT>=MV_PAR05) .AND. (SC5->C5_FECENT<=MV_PAR06)
			dbSelectArea("SC6")
			dbSetOrder(1)
			SC6->(dbGoTop())  
			If dbSeek(xFilial("SC6")+PadR(AllTrim(SC5->C5_NUM),TamSX3("C6_NUM")[1]))
				While SC6->(!EOF()) .AND. (SC6->C6_NUM==SC5->C5_NUM)  
				    llFaz:=.F.
					If &(clCond) 
						If (nStatus==5 .OR. nStatus==6) .AND. !llTodos 
					   		dbSelectArea("SC2")
							dbSetOrder(1)
							SC2->(dbGoTop())
							If dbSeek(xFilial("SC2")+PadR(AllTrim(SC6->C6_NUMOP),TamSX3("C2_NUM")[1])) 
								If &(clCond2)   
									llFaz:=.T.
								EndIf	
							EndIf 
						Else
							llFaz:=.T.	  
						EndIf     
						If llFaz
							nlQtdVnd:=SC6->C6_QTDVEN
							dbSelectArea("SB1")
							dbSetOrder(1)
							SB1->(dbGoTop())
							If dbSeek(xFilial("SB1")+PadR(AllTrim(SC6->C6_PRODUTO),TamSX3("B1_COD")[1]))
								dbSelectArea("SBR")
								dbSetOrder(1)
								SBR->(dbGoTop())
								If dbSeek(xFilial("SBR")+ PadR(AllTrim(SB1->B1_BASE),TamSX3("BR_BASE")[1]))    
									nlPos := Ascan(apFam,{|x|Alltrim(X[1])==AllTrim(BR_BASE)})
									If  nlPos > 0
										apFam[nlPos,3]+=nlQtdVnd							
									Else
										aAdd(apFam,{AllTrim(SB1->B1_BASE),AllTrim(BR_DESCPRD),nlQtdVnd})
									EndIf  
								EndIf
							EndIf 
       					EndIf
					EndIf 
		   			SC6->(dbSkip())
				End Do  
			EndIf 
		EndIf
		SC5->(dbSkip())
	EndDo   
	If llAnali   
		dbSelectArea("SC5")
		dbSetOrder(2)
		SC5->(dbGoTop())
		While SC5->(!EOF()) 
			If (SC5->C5_EMISSAO>=MV_PAR03) .AND. (SC5->C5_EMISSAO<=MV_PAR04);
				.AND. (SC5->C5_NUM>=MV_PAR01) .AND. (SC5->C5_NUM<=MV_PAR02) ; 
				.AND. (SC5->C5_FECENT>=MV_PAR05) .AND. (SC5->C5_FECENT<=MV_PAR06)
				dbSelectArea("SA1")
				dbSetOrder(1)  
				SA1->(dbGoTop()) 
				If dbSeek(xFilial("SA1")+PadR(AllTrim(SC5->C5_CLIENTE),TamSX3("A1_COD")[1])+PadR(AllTrim(SC5->C5_LOJACLI),TamSX3("A1_LOJA")[1]) )
					dbSelectArea("SC6")
					dbSetOrder(1)
					SC6->(dbGoTop())  
					If dbSeek(xFilial("SC6")+PadR(AllTrim(SC5->C5_NUM),TamSX3("C6_NUM")[1]))
						While SC6->(!EOF()) .AND. (SC6->C6_NUM==SC5->C5_NUM)   
					  		llFaz:=.F.
				   			If &(clCond) 
					   			If (nStatus==5 .OR. nStatus==6) .AND. !llTodos 
							   		dbSelectArea("SC2")
									dbSetOrder(1)
									SC2->(dbGoTop())
									If dbSeek(xFilial("SC2")+PadR(AllTrim(SC6->C6_NUMOP),TamSX3("C2_NUM")[1])) 
										If &(clCond2)   
											llFaz:=.T.
										EndIf	
									EndIf 
								Else
									llFaz:=.T.	  
								EndIf  
						  		If llFaz			
									dbSelectArea("SB1")
									dbSetOrder(1)
									SB1->(dbGoTop())
									If dbSeek(xFilial("SB1")+PadR(AllTrim(SC6->C6_PRODUTO),TamSX3("B1_COD")[1]))
										aAdd(apItn,	{    SB1->B1_DESC            ,;
										                 SB1->B1_BASE            ,;
										                 SC6->C6_NUM             ,; 
										                 SC6->C6_ITEM            ,;
										                 SC6->C6_PRODUTO         ,;
										                 SC6->C6_QTDVEN          ,;
										                 SC5->C5_CLIENTE         ,;  
										                 SC5->C5_LOJACLI         ,; 
										                 SA1->A1_NOME            ,;
										                 DtoS(SC5->C5_EMISSAO)   ,;
										                 DtoS(SC5->C5_FECENT)    ,;
										                 SC6->C6_PROGRAM         ,;
	                                                     Iif ((llTodos==.T.),F816Stat(SC6->C6_NUM,SC6->C6_ITEM),clStatus) 		         })	
									EndIf  
						   		EndIF    
						   	EndIf	
							SC6->(dbSkip())
						EndDo
					EndIf
				EndIf
			EndIf 
			SC5->(dbSkip())  
		EndDo
	EndIf   
Return 
#ENDIF

