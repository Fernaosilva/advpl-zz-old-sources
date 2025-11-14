#include "rwmake.ch"
#include "Protheus.ch"
#include "Fivewin.ch"  
#Define ENTER CHR(13)+CHR(10) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³IDI500MNU ³AUTOR: ³Allan Bonfim           ³DATA: ³ 07/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ P.E. para adicionar botões no browse da rotina Desembaraço ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ SIGAEIC - Alumínio   		                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³27/06/17³ incluido AND D_E_L_E_T_ = ' ', CH:362811     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

User Function IDI500MNU()

Local aRotina  := {}

AADD(aRotina,{"Titulos"	,"U_ALUEIC02()",0,7, ,.F.})

Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUEIC02  ³AUTOR: ³Allan Bonfim           ³DATA: ³ 07/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Mostra os títulos de Frete/Seguro/Invoice do Desembaraço	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ SIGAEIC - Alumínio   		                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

User Function ALUEIC02()

Local oFont		:= Nil
Local oFont1	:= Nil
Local _cQuery 	:= " "
Local _nLin		:= 10
Local oDlg 		:= Nil
Local oLbx 		:= Nil
Local oLbx1 	:= Nil
Local oLbx2 	:= Nil
Local _aFrete	:= {}
Local _aSeguro	:= {}
Local _aInvoice	:= {} 
Local _aDespesa	:= {}
Local _cNome	:= "Titulos / Financeiro"
Local _cProces	:= " "   
Local _nTamF	:= 0
Local _nTamS	:= 0
Local _nTamI	:= 0
Local _aArea	:= GetArea()  
Local _cMNoTit	:= "Não Existe(m) Título(s) Para Este Processo."

/*
FRETE - W6_FORNECF / W6_LOJAF / W6_PREFIXF / W6_NUMDUPF / W6_TIPOF / W6_PARCELF
SEGURO - W6_FORNECS / W6_LOJAS / W6_PREFIXS / W6_NUMDUPS / W6_TIPOS / W6_PARCELS
INVOICE - WB_INVOICE / WB_FORN / WB_LOJA / WB_PREFIXO / WB_NUMDUP / WB_TIPOTIT / WB_PARCELA
DESPESA - WD_DESPESA / WD_FORN / WD_LOJA / WD_PREFIXO / WD_CTRFIN1 / WD_TIPO / WD_PARCELA
*/

//Dados do Frete e do Seguro
_cQuery := " SELECT DISTINCT W6_HAWB,W6_FORNECF,W6_LOJAF, (SELECT A2_NREDUZ FROM "+ RETSQLNAME('SA2') +" WHERE A2_FILIAL = W6_FILIAL AND A2_COD = W6_FORNECF AND A2_LOJA = W6_LOJAF) AS FORNFRE,W6_PREFIXF,W6_NUMDUPF,W6_TIPOF,W6_PARCELF,W6_FORNECS,W6_LOJAS,(SELECT A2_NREDUZ FROM "+ RETSQLNAME('SA2') +" WHERE A2_FILIAL = W6_FILIAL AND A2_COD = W6_FORNECS AND A2_LOJA = W6_LOJAS) AS FORNSEG,W6_PREFIXS,W6_NUMDUPS,W6_TIPOS,W6_PARCELS "+ENTER
_cQuery += " FROM "+RETSQLNAME('SW6')+" SW6 "+ENTER
_cQuery += " WHERE SW6.D_E_L_E_T_ = ' ' "+ENTER
_cQuery += " AND W6_FILIAL = '" + SW6->W6_FILIAL+"'"+ENTER
_cQuery += " AND W6_HAWB = '" + SW6->W6_HAWB+"'"+ENTER

If SELECT("TRBW6") <> 0
	TRBW6->(dbCloseArea())
EndIf
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"TRBW6", .F., .T.) 

//Dados da Invoice                
_cQuery := " SELECT DISTINCT WB_INVOICE,WB_FORN,WB_LOJA,(SELECT A2_NREDUZ FROM "+ RETSQLNAME('SA2') +" WHERE A2_FILIAL = WB_FILIAL AND A2_COD = WB_FORN AND A2_LOJA = WB_LOJA)AS FORNINV,WB_PREFIXO,WB_NUMDUP,WB_TIPOTIT,WB_PARCELA "+ENTER
_cQuery += " FROM "+RETSQLNAME('SW6')+" SW6 "+ENTER
_cQuery += " INNER JOIN "+ RetSqlName('SWB')+" SWB "+ENTER
_cQuery += " ON (WB_FILIAL = W6_FILIAL AND WB_HAWB = W6_HAWB)"+ENTER
_cQuery += " WHERE SW6.D_E_L_E_T_ = ' ' "+ENTER
_cQuery += " AND SWB.D_E_L_E_T_ = ' ' "+ENTER
_cQuery += " AND W6_FILIAL = '" + SW6->W6_FILIAL+"'"+ENTER
_cQuery += " AND W6_HAWB = '" + SW6->W6_HAWB+"'"+ENTER

If SELECT("TRBWB") <> 0
	TRBWB->(dbCloseArea())
EndIf
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"TRBWB", .F., .T.)

//Dados das Despesas
// Alex Borges - 27/06/17
_cQuery := " SELECT DISTINCT WD_DESPESA,(SELECT YB_DESCR FROM "+ RETSQLNAME('SYB') +" WHERE YB_DESP = WD_DESPESA  AND D_E_L_E_T_ = ' ' ) AS DESCDESP,WD_FORN,WD_LOJA,(SELECT A2_NREDUZ FROM "+ RETSQLNAME('SA2') +" WHERE A2_FILIAL = WD_FILIAL AND A2_COD = WD_FORN AND A2_LOJA = WD_LOJA) AS FORNDESP,WD_PREFIXO,WD_CTRFIN1,WD_TIPO,WD_PARCELA "+ENTER
_cQuery += " FROM "+RetSqlName('SW6')+" SW6 "+ENTER
_cQuery += " INNER JOIN "+ RetSqlName('SWD')+" SWD "+ENTER
_cQuery += " ON (WD_FILIAL = W6_FILIAL AND WD_HAWB = W6_HAWB)"+ENTER
_cQuery += " WHERE SW6.D_E_L_E_T_ = ' ' "+ENTER
_cQuery += " AND SWD.D_E_L_E_T_ = ' ' "+ENTER
_cQuery += " AND WD_FILIAL = '" + SW6->W6_FILIAL+"'"+ENTER
_cQuery += " AND WD_HAWB = '" + SW6->W6_HAWB+"'"+ENTER

If SELECT("TRBWD") <> 0
	TRBWD->(dbCloseArea())
EndIf
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"TRBWD", .F., .T.)

//Fonte para impressão na tela
DEFINE FONT oFont NAME "Arial" SIZE 7,17 BOLD
DEFINE FONT oFont1 NAME "Arial" SIZE 7,15  

CursorWait()

DBSELECTAREA("TRBW6")
TRBW6->(dbGoTop())  
_cProces	:= ALLTRIM(W6_HAWB)

While !TRBW6->(EOF())	 
	If !EMPTY(W6_NUMDUPF)
		AADD(_aFrete,{ALLTRIM(W6_FORNECF),ALLTRIM(W6_LOJAF),ALLTRIM(FORNFRE),ALLTRIM(W6_NUMDUPF),ALLTRIM(W6_PREFIXF),ALLTRIM(W6_TIPOF),ALLTRIM(W6_PARCELF)})
	EndIf
	If !EMPTY(W6_NUMDUPS)	
		AADD(_aSeguro,{ALLTRIM(W6_FORNECS),ALLTRIM(W6_LOJAS),ALLTRIM(FORNSEG),ALLTRIM(W6_NUMDUPS),ALLTRIM(W6_PREFIXS),ALLTRIM(W6_TIPOS),ALLTRIM(W6_PARCELS)})
	EndIf
dbSkip()
EndDo

DBSELECTAREA("TRBWB")
TRBWB->(dbGoTop())  

While !TRBWB->(EOF())	
	If !EMPTY(WB_NUMDUP) 		
		AADD(_aInvoice,{ALLTRIM(WB_INVOICE),ALLTRIM(WB_FORN),ALLTRIM(WB_LOJA),ALLTRIM(FORNINV)	,ALLTRIM(WB_NUMDUP),ALLTRIM(WB_PREFIXO),ALLTRIM(WB_TIPOTIT),ALLTRIM(WB_PARCELA)})
	EndIf
dbSkip()
EndDo

DBSELECTAREA("TRBWD")
TRBWD->(dbGoTop())  

While !TRBWD->(EOF())
	If !EMPTY(WD_CTRFIN1)	 		
		AADD(_aDespesa,{ALLTRIM(WD_DESPESA),ALLTRIM(DESCDESP),ALLTRIM(WD_FORN),ALLTRIM(WD_LOJA),ALLTRIM(FORNDESP),ALLTRIM(WD_CTRFIN1),ALLTRIM(WD_PREFIXO),ALLTRIM(WD_TIPO),ALLTRIM(WD_PARCELA)})
	EndIf	
dbSkip()
EndDo

CursorArrow()
_nTamF 	:= 35
_nTamS 	:= 35
_nTamI 	:= 50
_nTamD 	:= 80

//| Monta a tela para usuario visualizar consulta |
DEFINE MSDIALOG oDlg TITLE _cNome FROM 0,0 TO 537,671 PIXEL    
@ 005,007 TO 263,331 OF oDlg  PIXEL

@ _nLin,015 SAY "PROCESSO " SIZE 100,10 OF oDlg PIXEL FONT oFont COLOR CLR_BLUE 
@ _nLin,060 SAY _cProces SIZE 100,10 OF oDlg PIXEL FONT oFont1 COLOR CLR_BLACK 

@ _nLin+=15,015 SAY "FRETE" SIZE 100,10 OF oDlg PIXEL FONT oFont COLOR CLR_BLUE  
If Len(_aFrete)==0
	@ _nLin+=08,015 SAY _cMNoTit SIZE 200,10 OF oDlg PIXEL FONT oFont1 COLOR CLR_BLACK
Else                                                                             
	@ _nLin+=08,015 LISTBOX oLbx FIELDS HEADER "Fornecedor","Loja","Nome","Título","Prefixo","Tipo","Parcela" SIZE 310,_nTamF OF oDlg PIXEL FONT oFont1 COLOR CLR_BLACK      
	oLbx:SetArray (_aFrete)
	oLbx:bLine := {|| {_aFrete[oLbx:nAt,1],_aFrete[oLbx:nAt,2],_aFrete[oLbx:nAt,3],_aFrete[oLbx:nAt,4],_aFrete[oLbx:nAt,5],_aFrete[oLbx:nAt,6],_aFrete[oLbx:nAt,7]}}
EndIf

@ _nLin+=05+_nTamF,015 SAY "SEGURO" SIZE 100,10 OF oDlg PIXEL FONT oFont COLOR CLR_BLUE
If Len(_aSeguro)==0
	@ _nLin+=08,015 SAY _cMNoTit SIZE 200,10 OF oDlg PIXEL FONT oFont1 COLOR CLR_BLACK
Else                                                                             
	@ _nLin+=08,015 LISTBOX oLbx1 FIELDS HEADER "Fornecedor","Loja","Nome","Título","Prefixo","Tipo","Parcela" SIZE 310,_nTamS OF oDlg PIXEL FONT oFont1 COLOR CLR_BLACK      
	oLbx1:SetArray (_aSeguro)
	oLbx1:bLine := {|| {_aSeguro[oLbx1:nAt,1],_aSeguro[oLbx1:nAt,2],_aSeguro[oLbx1:nAt,3],_aSeguro[oLbx1:nAt,4],_aSeguro[oLbx1:nAt,5],_aSeguro[oLbx1:nAt,6],_aSeguro[oLbx1:nAt,7]}}
EndIf

@ _nLin+=05+_nTamS,015 SAY "INVOICE" SIZE 100,10 OF oDlg PIXEL FONT oFont COLOR CLR_BLUE
If Len(_aInvoice)==0
	@ _nLin+=08,015 SAY _cMNoTit SIZE 200,10 OF oDlg PIXEL FONT oFont1 COLOR CLR_BLACK
Else                                                                             
	@ _nLin+=08,015 LISTBOX oLbx2 FIELDS HEADER "Invoice","Fornecedor","Loja","Nome","Título","Prefixo","Tipo","Parcela" SIZE 310,_nTamI OF oDlg PIXEL FONT oFont1 COLOR CLR_BLACK      
	oLbx2:SetArray (_aInvoice)
	oLbx2:bLine := {|| {_aInvoice[oLbx2:nAt,1],_aInvoice[oLbx2:nAt,2],_aInvoice[oLbx2:nAt,3],_aInvoice[oLbx2:nAt,4],_aInvoice[oLbx2:nAt,5],_aInvoice[oLbx2:nAt,6],_aInvoice[oLbx2:nAt,7],_aInvoice[oLbx2:nAt,8]}}
EndIf   

@ _nLin+=05+_nTamI,015 SAY "DESPESAS" SIZE 100,10 OF oDlg PIXEL FONT oFont COLOR CLR_BLUE
If Len(_aDespesa)==0
	@ _nLin+=08,015 SAY _cMNoTit SIZE 200,10 OF oDlg PIXEL FONT oFont1 COLOR CLR_BLACK
Else                                                                             
	@ _nLin+=08,015 LISTBOX oLbx3 FIELDS HEADER "Despesa","Descrição","Fornecedor","Loja","Nome","Título","Prefixo","Tipo","Parcela" SIZE 310,_nTamI OF oDlg PIXEL FONT oFont1 COLOR CLR_BLACK      
	oLbx3:SetArray (_aDespesa)
	oLbx3:bLine := {|| {_aDespesa[oLbx3:nAt,1],_aDespesa[oLbx3:nAt,2],_aDespesa[oLbx3:nAt,3],_aDespesa[oLbx3:nAt,4],_aDespesa[oLbx3:nAt,5],_aDespesa[oLbx3:nAt,6],_aDespesa[oLbx3:nAt,7],_aDespesa[oLbx3:nAt,8],_aDespesa[oLbx3:nAt,9]}}
EndIf

DEFINE SBUTTON FROM 247,300 TYPE 1 ENABLE OF oDlg ACTION oDlg:End()
ACTIVATE MSDIALOG oDlg CENTERED  

RestArea (_aArea)
Return .T.