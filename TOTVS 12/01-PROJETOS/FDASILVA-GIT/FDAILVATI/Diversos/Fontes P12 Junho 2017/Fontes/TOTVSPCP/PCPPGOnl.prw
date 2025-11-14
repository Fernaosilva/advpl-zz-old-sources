#include "protheus.ch"
#Include "PanelOnLine.ch"
#Include "PCPPGOnl.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PCPPGOnl ³ Autor ³ Felipe Nunes de Toledo³ Data ³ 11/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Painel de Gestao On-line (PCP)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PCPPGOnl(ExpO1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = obj do proces.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                              		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAPCP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCPPGOnl(oPGOnline)

PANELONLINE oPGOnline ADDPANEL ;
	TITLE STR0001 ; //'Itens Fabricados em Ponto de Pedido'
	DESCR STR0001 ; //'Itens Fabricados em Ponto de Pedido'
	TYPE 5 ;
	PARAMETERS 'PCPP01' ;
	ONLOAD 'PCPPgOn01' ;
	REFRESH 50 ;
	NAME '1'

PANELONLINE oPGOnline ADDPANEL ;
	TITLE STR0002 ; //'Valor de Materiais em Processo'
	DESCR STR0002 ; //'Valor de Materiais em Processo'
	TYPE 1 ;
	ONLOAD 'PCPPgOn02' ;
	REFRESH 50 ;
	NAME '2'

PANELONLINE oPGOnline ADDPANEL ;
	TITLE STR0003 ; //'Ordens de Produção em abertas'
	DESCR STR0003 ; //'Ordens de Produção em abertas'
	TYPE 2 ;
	PARAMETERS 'PCPP03' ;
	ONLOAD 'PCPPgOn03' ;
	REFRESH 100 ;
	DEFAULT 2 ;
	NAME '3' ;
	TITLECOMBO STR0004 //'Tipo OP'
	
PANELONLINE oPGOnline ADDPANEL ;
	TITLE STR0005 ; //'Ordens de Produção em atraso'
	DESCR STR0005 ; //'Ordens de Produção em atraso'
	TYPE 2 ;
	PARAMETERS 'PCPP04' ;
	ONLOAD 'PCPPgOn04' ;
	REFRESH 100 ;
	DEFAULT 2 ;
	NAME '4' ;
	TITLECOMBO STR0006 //'Status'

PANELONLINE oPGOnline ADDPANEL ;
	TITLE STR0007 ; //'Alocação Carga Acumulativa'
	DESCR STR0007 ; //'Alocação Carga Acumulativa'
	TYPE 4 ;
	PARAMETERS 'PCPP05' ;
	ONLOAD 'PCPPgOn05' ;
	REFRESH 50 ;
	NAME '5'

PANELONLINE oPGOnline ADDPANEL ;
	TITLE STR0008 ; //'Data da última alocação por recurso'
	DESCR STR0008 ; //'Data da última alocação por recurso'
	TYPE 1 ;
	PARAMETERS 'PCPP06' ;
	ONLOAD 'PCPPgOn06' ;
	REFRESH 50 ;
	NAME '6'

PANELONLINE oPGOnline ADDPANEL ;
	TITLE STR0009 ; //'Alocação por Centro de Custos'
	DESCR STR0009 ; //'Alocação por Centro de Custos'
	TYPE 4 ;
	PARAMETERS 'PCPP07' ;
	ONLOAD 'PCPPgOn07' ;
	REFRESH 50 ;
	NAME '7'

AjustaHlp()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaHlp º Autor ³Bruno Schmidt	     º Data ³  03/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaHlp()
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}    
 
Aadd( aHelpPor, "Informe os produtos que deverão ser veri" )
Aadd( aHelpPor, "ficados se atingiram o Ponto de Pedido."  )
Aadd( aHelpPor, "Caso o parâmetro esteja vazio, serão con" )
Aadd( aHelpPor, "siderados todos os itens."                )   

Aadd( aHelpSpa, "Informe los productos que se verificará " )
Aadd( aHelpSpa, "si alcanzaron el Punto de Pedido.Si el "  )
Aadd( aHelpSpa, "parametro esta vacio, se consideraran "   )
Aadd( aHelpSpa, "  todos los items."                       )          
 

Aadd( aHelpEng, "Enter products to be checked whether "    ) 
Aadd( aHelpSpa, "Point of Order was achieved.If the  "     )
Aadd( aHelpSpa, "parameter  is blank, all items will "     )  
Aadd( aHelpSpa, "be considered."   	    				   )


PutHelp("P.PCPP0101.",aHelpPor,aHelpEng,aHelpSpa)  

Return  Nil