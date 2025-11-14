#INCLUDE "SPEDCTB.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine de Op็๕es de A็ใoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#DEFINE GERAR_TEXTO	  1 
#DEFINE APAGAR		  2                    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine das posi็oes do array de empresasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#DEFINE NUM_COL_EMP    6
#DEFINE EMP_SELECAO		1 
#DEFINE EMP_CODIGO 		2
#DEFINE EMP_FILIAL 		3
#DEFINE EMP_DESCRIC		4
#DEFINE EMP_ID_ENT		5
#DEFINE EMP_MODO_CT2	6

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefines das posi็๕es do Array de Livros ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#DEFINE NUM_COL_LIVROS	14

#DEFINE LIV_SELECAO			1 
#DEFINE LIV_STATUS 			2
#DEFINE LIV_ID_ENT	        3
#DEFINE LIV_ORDEM          4
#DEFINE LIV_IND_ESC        5
#DEFINE LIV_DESC_LIV       6
#DEFINE LIV_DT_INI         7
#DEFINE LIV_DT_FIM         8
#DEFINE LIV_NATUREZA       9
#DEFINE LIV_DT_ARQ         10
#DEFINE LIV_DT_ARQ_CONV    11
#DEFINE LIV_TIPO_ESC       12
#DEFINE LIV_ORDEMSUP       13
#DEFINE LIV_SITESP	        14



//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine das posi็oes do array de empresasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#DEFINE EMP_SELECAO		1 
#DEFINE EMP_CODIGO 		2
#DEFINE EMP_DESCRIC		3
#DEFINE EMP_MODO_CT2	4
#DEFINE EMP_ID_ENT		5


STATIC __cURL := PadR( GetNewPar( "MV_CTBURL" , "http://" ) ,250 )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณArray de defini็ใo de tipos de Ind de escritura็ใoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Static aTiposDeLivros  := { {"G","SPEDCTBG.XML","G - DIARIO GERAL"},;
 							{"R","SPEDCTBR.XML","R - DIARIO RESUMIDO"},;
 							{"A","SPEDCTBA.XML","A - DIARIO AUXILIAR"},;
 							{"B","SPEDCTBB.XML","B - BALANCETE DIARIO"},;
 							{"Z","SPEDCTBZ.XML","Z - RAZAO AUXILIAR"},;
					   		{"0","SPEDCTB0.XML","0 - SOFTTEAM"}}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSPEDCONLIVบAutor  ณAlvaro Camillo Neto บ Data ณ  01/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta a tela de consulta de escrituracao                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SPEDCTB                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SPEDCONLIV(aEmp)
Local aArea 	:= GetArea()
Local nX		:= 0
Local nOpca 	:= 0
Local oWizard	:= Nil 
Local oLiv
Local oOk 		:= LoadBitmap( GetResources(), "LBOK")
Local oNo		:= LoadBitmap( GetResources(), "LBNO")
Local oCompl	:= LoadBitmap( GetResources(), "BR_VERDE" )
Local oImcomp	:= LoadBitmap( GetResources(), "BR_VERMELHO" )
Local aHeader	:= {}
Local aLivros	:= {}
Local aTexto  	:= {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarrega os livros contแbeis gerados para ณ
//ณas empresas selecionadas                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Processa( { || aLivros := GetLivrosEsc(aEmp) }, "Consultando Livros Escriturados", "Aguarde...", .F. )
If Empty(aLivros)
	MsgAlert("Nใo hแ livros escriturados para as empresas")
	Return
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Header do ListBoxณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeader := ARRAY(NUM_COL_LIVROS)
aHeader[LIV_SELECAO] 		:= ""
aHeader[LIV_STATUS] 		:= ""	  		
aHeader[LIV_ID_ENT] 		:= "ID Ent"	   	
aHeader[LIV_ORDEM] 	   		:= "Ordem"  	
aHeader[LIV_NATUREZA]  		:= "Natureza"   	
aHeader[LIV_DT_ARQ] 		:= "Data Arq"  	
aHeader[LIV_DT_ARQ_CONV] 	:= "Data Conv"	
aHeader[LIV_IND_ESC] 		:= "Escrituracao"   	
aHeader[LIV_TIPO_ESC] 		:= "Tipo"
aHeader[LIV_ORDEMSUP] 		:= "Ordem Sup"
aHeader[LIV_DT_INI] 		:= "Data Inicial"
aHeader[LIV_DT_FIM] 		:= "Data Final"
aHeader[LIV_DESC_LIV] 		:= "Descricao"
aHeader[LIV_SITESP]			:= "Sit Esp"


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montagem da Interface                                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aadd(aTexto,{})
aTexto[1] := "Esta rotina tem como objetivo consultar as escritura็๕es feitas pelo Totvs Services SPED. " +CRLF
	
DEFINE WIZARD oWizard ;
	TITLE "Consulta da Escritura็ใo Contแbil Digital";	
	HEADER "Aten็ใo";		
	MESSAGE "";	
	TEXT aTexto[1] ;
	NEXT {|| .T.} ;
	FINISH {||.T.}

CREATE PANEL oWizard  ;
	HEADER "Consulta da Escritura็ใo Contแbil Digital";
	MESSAGE "Escolha a Escritura็ใo"	;
	BACK {|| .T.} ;
	Next {|| .T.} ;
	PANEL

	oLiv := TWBrowse():New( 0.5, 0.5 , 280, 110,Nil,aHeader, Nil, oWizard:GetPanel(2), Nil, Nil, Nil,Nil,;
      {|| oLiv:aArray[oLiv:nAt,LIV_SELECAO] := !oLiv:aArray[oLiv:nAt,LIV_SELECAO], oLiv:Refresh()})      
	oLiv:SetArray(aLivros)
	oLiv:bLine := {|| {;
	If( aLivros[oLiv:nAt,LIV_SELECAO] , oOk , oNo ),;
	If( aLivros[oLiv:nAt,LIV_STATUS] , oCompl , oImcomp ),;
	aLivros[oLiv:nAt,LIV_ID_ENT],;
	aLivros[oLiv:nAt,LIV_ORDEM],;
	aLivros[oLiv:nAt,LIV_IND_ESC],;
	aLivros[oLiv:nAt,LIV_DESC_LIV],;
	aLivros[oLiv:nAt,LIV_DT_INI],;
	aLivros[oLiv:nAt,LIV_DT_FIM],;
	aLivros[oLiv:nAt,LIV_NATUREZA],;
	aLivros[oLiv:nAt,LIV_DT_ARQ],;
	aLivros[oLiv:nAt,LIV_DT_ARQ_CONV],;
	aLivros[oLiv:nAt,LIV_TIPO_ESC],;
	aLivros[oLiv:nAt,LIV_ORDEMSUP],;
	aLivros[oLiv:nAt,LIV_SITESP];
	}}
	@ 120,0 BUTTON "Legenda" SIZE 070,010 ACTION {||SPEDLIVLEG()} PIXEL OF oWizard:GetPanel(2) 
	

CREATE PANEL oWizard;
	HEADER "Consulta da Escritura็ใo Contแbil Digital";
	MESSAGE "Selecione o tipo de acao a ser feita"	;
	BACK {|| .T. };
	NEXT {|| IIF(nOpcA == APAGAR ,ValOpcClear(aLivros),ValOpcTxt(aLivros) ) };
	FINISH {|| .F. };
	PANEL          
	oGrpOper := TGroup():New(005,005,070,100,"",oWizard:GetPanel(3),,,.T.)
	oRadOper := TRadMenu():New(012,012,{"Gerar Texto","Apagar Escritura็ใo"},bSetGet(nOpcA),oWizard:GetPanel(3),,,,,,,,070,020,,,,.T.)
	oRadOper:nOption := GERAR_TEXTO
	
CREATE PANEL oWizard  ;
	HEADER "Consulta da Escritura็ใo Contแbil Digital";
	BACK {|| .T.} ;
	FINISH {|| .T. } ;
	PANEL

	@ 010,010 SAY "Confirma Processamento?" SIZE 270,010 PIXEL OF oWizard:GetPanel(4)

ACTIVATE WIZARD oWizard CENTERED

If nOpca == APAGAR
	Processa( { || SPEDCLEARLIV(aLivros) }, "Apagando os livros selecionados", "Aguarde...", .F. )
ElseIf nOpca == GERAR_TEXTO
	Processa( { || SPEDTXTLIV(aLivros,aEmp) }, "Gerando Arquivos Textos", "Aguarde...", .F. ) 	
EndIf

RestArea(aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSPEDCLEARLIVบAutorณAlvaro Camillo Neto บ Data ณ  02/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que apaga os livros selecionados                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SPEDCTBD                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SPEDCLEARLIV(aLivros)
Local aArea := GetArea()
Local nX	:= 0
Local oWs	:= Nil
Local lRetorno := .T.

For nX := 1 To Len(aLivros)
	If  !lRetorno
		Exit
	EndIf
	
	If aLivros[nX][LIV_SELECAO] 
		oWS := WsSPEDAdm():New()
		oWS:cUSERTOKEN 	:= "TOTVS"
		oWS:_URL       	:= AllTrim( __cURL ) + "/SPEDADM.apw"
		oWS:cID_ENT 	:= aLivros[nX][LIV_ID_ENT]
		oWS:nORDEM	 	:= aLivros[nX][LIV_ORDEM]
		oWS:cIND_ESC 	:= aLivros[nX][LIV_IND_ESC]
		oWS:cCLEAR_ALL 	:= '2' // Apaga apenas o livro 
		oWS:lProcCad	:= .F.
		oWS:lProcSald	:= .T. 
		oWS:lProcMov	:= .T. 
		oWS:lProcDem	:= .T.
				
		// Aumento o tempo do timeout de 2 horas para o banco processar a limpeza das tabelas
		If FindFunction("WsCTimeOut")
			WsCTimeOut(10000)
		Else
			Conout("O ambiente atual nใo estแ com a LIB mais atualizada, por favor atualize seu ambiente")
		EndIf
		
		If !oWs:Admclear()
			Aviso("SPEDCLEARLIV", GetWscError(3),{"Ok"},3)
			lRetorno := .F.
		Endif
		//Volto o tempo normal
		If FindFunction("WsCTimeOut") 
			WsCTimeOut(120)
		EndIf
		
	EndIf
	oWs := Nil
Next nX

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSPEDTXTLIVบAutor  ณAlvaro Camillo Neto บ Data ณ  02/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que gera os livros selecionados                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SPEDCTBD                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SPEDTXTLIV(aLivros,aEmp)
Local aArea 	:= GetArea()
Local nX		:= 0
Local cFLayout  := ""
Local nPosLiv	:= 0 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para parametros                      ณ
//ณ (*) mv_par01 // Arquivo de Destino                        ณ
//ณ (*) Dados Obrigatorios                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CTBPerLIV(.F.)

For nX := 1 to Len(aLivros)
	nPosLiv := aScan(aTiposDeLivros ,{|aTipos| aTipos[1] == aLivros[nX][LIV_IND_ESC]})
	If nPosLiv > 0
		cFLayout := aTiposDeLivros[nPosLiv][2] 		
		If aLivros[nX][LIV_SELECAO]
			If CTBPerLIV(.T.)
		   		SPEDCTBTXT(cFLayout, MV_PAR01, aLivros[nX][LIV_DT_INI]	, aLivros[nX][LIV_DT_FIM],;
				  aLivros[nX][LIV_ORDEM], aLivros[nX][LIV_IND_ESC], aLivros[nX][LIV_ID_ENT],aEmp)	
			Else
				Exit
			EndIf
	    EndIf
  	Else
  		MsgAlert("Layout Invแlido")
  		Exit	
  	EndIf
Next nX

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetLivrosEscบAutorณAlvaro Camillo Neto บ Data ณ  01/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna os Livros escriturados das empresas selecionadas    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SPEDCTBD                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetLivrosEsc(aEmp)
Local aArea 		:= GetArea()
Local nEmpresa		:= 0
Local nLivro		:= 0
Local aLivros		:= {}
Local oWS			:= Nil
Local aLivrosWS 	:= {}
Local nPosTpLivro   := 0
Local cTpLivro		:= ""

For nEmpresa := 1 to Len(aEmp)
	If aEmp[nEmpresa][EMP_SELECAO]
	
		oWS:= WSSPEDCtbMovimentos():New()
		oWS:cUSERTOKEN := "TOTVS"
		oWS:_URL       := AllTrim(__cURL)+"/SPEDCTBMOVIMENTOS.apw"	
		oWS:cID_ENT := aEmp[nEmpresa][EMP_ID_ENT]
		
		// Verifica se a rotina jแ buscou os livros dessa empresa
		If aScan(aLivros,{|aItem| ALLTRIM(aItem[LIV_ID_ENT]) == ALLTRIM(aEmp[nEmpresa][EMP_ID_ENT]) }) == 0	
			If oWS:GetCtbLivroContabil()
				aLivrosWS := oWS:oWSGETCTBLIVROCONTABILRESULT:OWSSPED_LIVROCONTABIL 
		 		For nLivro := 1 to Len(aLivrosWS)	
					AADD(aLivros,ARRAY(NUM_COL_LIVROS))
					aLivros[Len(aLivros)][LIV_SELECAO] 		:= .F.
					aLivros[Len(aLivros)][LIV_STATUS] 		:= (ALLTRIM(aLivrosWS[nLivro]:cSTATUS_LIV) == '2') 		  		
					aLivros[Len(aLivros)][LIV_ID_ENT] 		:= aLivrosWS[nLivro]:cID_ENT	   	
					aLivros[Len(aLivros)][LIV_ORDEM] 		:= aLivrosWS[nLivro]:nORDEM   	
					aLivros[Len(aLivros)][LIV_NATUREZA] 	:= ALLTRIM(aLivrosWS[nLivro]:cNATUREZA)   	
					aLivros[Len(aLivros)][LIV_DT_ARQ] 		:= aLivrosWS[nLivro]:dDT_ARQ   	
					aLivros[Len(aLivros)][LIV_DT_ARQ_CONV]  := aLivrosWS[nLivro]:dDT_ARQ_CONV   	
					aLivros[Len(aLivros)][LIV_IND_ESC] 		:= aLivrosWS[nLivro]:cIND_ESC   	
					aLivros[Len(aLivros)][LIV_TIPO_ESC] 	:= aLivrosWS[nLivro]:cTIPO_ESC   	
					aLivros[Len(aLivros)][LIV_ORDEMSUP] 	:= aLivrosWS[nLivro]:nORDEMSUP  	
					aLivros[Len(aLivros)][LIV_DT_INI] 		:= aLivrosWS[nLivro]:dDT_INI  	
					aLivros[Len(aLivros)][LIV_DT_FIM] 		:= aLivrosWS[nLivro]:dDT_FIM 
					aLivros[Len(aLivros)][LIV_SITESP] 		:= aLivrosWS[nLivro]:cINDSITESP 
					
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณTratamento da descricao do tipo de escritura็ใoณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู				
					nPosTpLivro := aScan(aTiposDeLivros,{|aTipo| Alltrim(aTipo[1]) == Alltrim(aLivrosWS[nLivro]:cIND_ESC)})
					If nPosTpLivro > 0
						cTpLivro := aTiposDeLivros[nPosTpLivro][3] 
					Else
						cTpLivro := ""
					EndIf
				    aLivros[Len(aLivros)][LIV_DESC_LIV] := cTpLivro
				    	 	
		 		Next nLivro 
			EndIf
		EndIf
	   	oWS := Nil		
	EndIf
Next nEmpresa

RestArea(aArea)
Return aLivros

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValOpcClearบAutor ณAlvaro Camillo Neto บ Data ณ  02/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a valida็ใo para a limpeza dos livros de escritura  บฑฑ
ฑฑบ          ณcao                                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SPEDCTBD                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValOpcClear(aLivros)
Local lRet 			:= .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida se foi marcada alguma op็ใoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Empty(aScan(aLivros, {|aLiv| aLiv[LIV_SELECAO] } ) )
	MsgAlert("Por favor, selecione uma escritura็ใo")
	lRet := .F.
EndIf

If lRet
	lRet := MsgNoYes("Deseja apagar as escritura็๕es")
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValOpcTxt บAutor  ณAlvaro Camillo Neto บ Data ณ  02/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a valida็ใo para a gera็ใo do arquivo Texto         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SPEDCTBD                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValOpcTxt(aLivros)
Local lRet 			:= .T.
Local nX   			:= 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida se foi marcada alguma op็ใoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Empty(aScan(aLivros, {|aLiv| aLiv[LIV_SELECAO] } ) )
	MsgAlert("Por favor, selecione uma escritura็ใo")
	lRet := .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida se algum livro selecionado estแ imcompletoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lRet 
	For nX := 1 to Len(aLivros)
		If aLivros[nX][LIV_SELECAO] .And. !aLivros[nX][LIV_STATUS]
			MsgAlert("Na sele็ใo hแ escritura็๕es incompletas")
			lRet := .F.
			Exit
		EndIf 
	Next nX
EndIf

If lRet
	lRet := MsgYesNo("Confirma sele็ใo?")
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBPerLIV บAutor  ณAlvaro Camillo Neto บ Data ณ  16/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria o parambox das perguntas da rotina de Consulta de      บฑฑ
ฑฑบ          ณLivro de escritura็ใp                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SPEDCTB                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  
Static Function CTBPerLIV(lMostra)
Local aPerguntas	:= {}
Local aRespostas	:= {}  
Local nA			:= 1
Local cLoad			:= "CTBSP5"
Local lRet			:= .T.  

Default lMostra 	:= .F.

aAdd(aPerguntas,{1,"Arquivo de Destino ",Space(99),"@!","SPEDVALEXT(M->MV_PAR01)","",,100,.T.})
aRespostas := Array(Len(aPerguntas))

If !lMostra
	For nA := 1 To Len(aPerguntas)
 		&("MV_PAR"+STRZERO(nA,2)) := aRespostas[nA] := ParamLoad(__cUserID+"_"+cLoad,aPerguntas,nA,aPerguntas[nA][3])	
	Next nA
Else
	lRet := ParamBox(aPerguntas,"Parโmetros...",@aRespostas,,,.T.,,,,cLoad,.T.,.T.) 
EndIf


If !lRet
	If MsgYesNo("Deseja cancelar a opera็ใo?")
		lRet := .F.	
	EndIf
EndIf

Return lRet  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ SPEDLIVLEG   ณ Autor ณ Alvaro Camillo Neto Data ณ 07/04/09 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Exibe a legenda referente ao status                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ SPEDLIVLEG                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ SPEDCTBD                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function SPEDLIVLEG()

BrwLegenda("Legenda","Livros Escriturados",{	{ "BR_VERDE"    , "Livro Integro"},;  
												{ "BR_VERMELHO" , "Livro Incompleto"}})   
									

Return Nil

