#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TSM_INIT ³ Autor ³Roberto Souza          ³ Data ³01.09.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa que inicia ambiente de configuracao do TSM         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±  
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function TSM_INIT(lOn) 
Local aTables    := {}
Local aStruct    := {}
Default lOn      := GetSrvProfString("TSMADVPAR02","")=="W7"
If lOn
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tabela de cadastros Genericos                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aStruct, {'ID_ENT'    	, 'C', 06, 0,"Entidade" } )      
	Aadd(aStruct, {'TABELA'    	, 'C', 02, 0,"Tabela"   } )      
	Aadd(aStruct, {'CHAVE'    	, 'C', 03, 0,"Chave"    } )      
	Aadd(aStruct, {'CPO1'    	, 'C',250, 0,"CPO1"     } )
	Aadd(aStruct, {'CPO2'		, 'C',250, 0,"CPO2"     } )
	Aadd(aStruct, {'CPO3'   	, 'C',250, 0,"CPO3"     } )
	
	Aadd(aTables, {"TSMSX5" ,"SX5.tsm" , aStruct, {"ID_ENT+TABELA+CHAVE"}})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tabela de Parametros Genericos                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aStruct    := {}
	Aadd(aStruct, {'ID_ENT'    	, 'C', 06, 0,"Entidade" } )      
	Aadd(aStruct, {'PARAMETRO' 	, 'C', 10, 0,"Parametro"} )      
	Aadd(aStruct, {'TIPO'    	, 'C', 01, 0,"Tipo"     } )      
	Aadd(aStruct, {'DESC'    	, 'C', 40, 0,"Descricao"} )
	Aadd(aStruct, {'CONTEUDO'	, 'C',250, 0,"Conteudo" } )
	
	Aadd(aTables, {"TSMSX6" ,"SX6.tsm" , aStruct, {"ID_ENT+PARAMETRO","PARAMETRO+ID_ENT"}})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia as tabelas e disponibiliza para uso                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	NFE_CHKFILE(aTables)
EndIf
	
Return()




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GetXmlNfe³ Autor ³Roberto Souza          ³ Data ³01.07.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa que retorna apenas o xml da NFE                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±  
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GetXmlNfe(cFile) 

Local nAt1    := 0
Local nAt2    := 0
Local cXml    := ""
Local lOk     := .T.
Local cNfe    := ""
Local cNfeAss := ""
Local cSign   := ""
Local cProt   := ""                  

cXml := MemoRead(cFile)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ NF-e                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAt1:=At("<NFe xmlns=",cXml)
nAt2:=At("</infNFe>",cXml)
                          
If nAt1 > 0 .And. nAt2 > 0
	nAtNfe :=nAt2-nAt1 +9
	cNfe :=Substr(cXml,nAt1,nAtNfe)+"</NFe>"
Else
	lOk := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ NF-e Assinada                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAt1:=At("<NFe xmlns=",cXml)
nAt2:=At("</NFe>",cXml)
                          
If nAt1 > 0 .And. nAt2 > 0
	nAtNfe  :=nAt2-nAt1 +6
	cNfeAss :=Substr(cXml,nAt1,nAtNfe)
Else
	lOk := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Assinatura                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAt3:=At("<Signature xmlns=",cXml)
nAt4:=At("</Signature>",cXml)
If nAt3 > 0 .And. nAt4 > 0
	nAtSig :=nAt2-nAt3        
	cSign:=Substr(cXml,nAt3,nAtSig)
Else
	lOk := .F.
EndIf              

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Protocolo                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAt5:=At("<protNFe",cXml)
nAt6:=At("</protNFe>",cXml)
                          
If nAt5 > 0 .And. nAt6 > 0
	nAtProt :=nAt6-nAt5 +10       
	cProt:=Substr(cXml,nAt5,nAtProt)
Else
	lOk := .F.
EndIf


Return({lOk,cNfe,cNfeAss,cSign,cProt})

                                                                           

Main Function TSM_REDPRT(cIdEnt, oMainWnd)
Local oDlg
Local cCadastro := "Redirecionamento de Impressao"
Local lEdit     := .T.
Local aCnpjs    := {}
Local aAux      := {}
Local Nx        := 0
aAux:= TSMGetSx5(cIdEnt, "11", "PRT")
    
For Nx := 1 to len(aAux)
	AaDd(aCnpjs,{AllTrim(aAux[nx][3]),AllTrim(aAux[nx][4])})
Next

If lEdit .And. !Empty(aCnpjs)
	
	DEFINE MSDIALOG oDlg TITLE CCADASTRO FROM 0,0 TO 264,400 OF oMainWnd	PIXEL 

	DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD
	
	@ 14, 05 TO 16 ,400 LABEL '' OF oDlg PIXEL
	@ 03, 05 SAY "Configuracao" FONT oBold PIXEL
	
	@ 023,05 LISTBOX oQual VAR cVarQ ;
		FIELDS HEADER OemToAnsi("CNPJ"),OemToAnsi("IMPRESSORA") ;
		SIZE 145,080 ;
		ON DBLCLICK (Myaviso("","CNPJ: "+aCnpjs[oQual:nAT,1]+CRLF+"IMPRESSORA: "+aCnpjs[oQual:nAT,2],{"ok"})) NOSCROLL PIXEL
		
	oQual:SetArray(aCnpjs)
	oQual:bLine := { || {aCnpjs[oQual:nAT,1],aCnpjs[oQual:nAT,2]}}

	oButOk  := TButton():New( 02  , 39, "OK"     , oDlg,{|| nOpcA := oQual:nAt,oDlg:End()},40,15,,,,,,,,,,)
	oButAlt := TButton():New( 04  , 39, "Alterar", oDlg,{|| Myaviso("",aCnpjs[oQual:nAT,1],{"ok"})},40,15,,,,,,,,,,)

	
	ACTIVATE MSDIALOG oDlg CENTERED

Else
	MyAviso("NFe","Nenhum direcionamento configurado.",{"Ok"},3)
EndIf
Return()




Function TSM_EDITMENU(cIdEnt, oMainWnd)
Local oDlg
Local cCadastro  := "Configuracao do Menu"
Local lEdit      := .T.
Local aPainel    :={}
Local nOpca      := 0    
Local aMenu      := {}
Local aCnpjs     := {}
Local oCheck1,oCheck2,oCheck3,oCheck4,oCheck5,oCheck6,oCheckDEF
Local lCheck1,lCheck2,lCheck3,lCheck4,lCheck5,lCheck6,lCheckDEF

aMenu := TsmMontaMenu()
If !Empty(aMenu)
	lCheck1 := aMenu[1][2] //"Habilita Entidade"
	lCheck2 := aMenu[2][2] //"Habilita Configuracao"
	lCheck3 := aMenu[3][2] //"Habilita Parametros"
	lCheck4 := aMenu[4][2] //"Habilita Transmissao"
	lCheck5 := aMenu[5][2] //"Habilita Monitor"
	lCheck6 := aMenu[6][2] //"Habilita Digitacao"              
	lCheckDEF:= aMenu[7][2] //"Habilita Digitacao"              
Else 
	lCheck1 := .T.
	lCheck2 := .T.
	lCheck3 := .T.
	lCheck4 := .T.
	lCheck5 := .T.
	lCheck6 := .T.    
	lCheckDEF:= .T.    
EndIf	
If lEdit
	
	DEFINE MSDIALOG oDlg TITLE CCADASTRO FROM 0,0 TO 264,400 OF oMainWnd	PIXEL 

	DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD
	
	@ 003, 005 SAY "Configuracao" FONT oBold PIXEL

	@ 014, 005 TO 130,150 LABEL 'Paineis' OF oDlg PIXEL

	@ 025, 012 SAY OemToAnsi("Entidade")     FONT oBold PIXEL
	@ 043, 012 SAY OemToAnsi("Configuracao") FONT oBold PIXEL
	@ 061, 012 SAY OemToAnsi("Parametros")   FONT oBold PIXEL
	@ 079, 012 SAY OemToAnsi("Transmissao")  FONT oBold PIXEL
	@ 097, 012 SAY OemToAnsi("Monitor")      FONT oBold PIXEL
	@ 115, 012 SAY OemToAnsi("Digitador")    FONT oBold PIXEL	                                                   
	                                                        
	@ 025, 078 CHECKBOX oCheck1 VAR lCheck1  PROMPT "" SIZE 40,020 PIXEL
	@ 043, 078 CHECKBOX oCheck2 VAR lCheck2  PROMPT "" SIZE 40,020 PIXEL
	@ 061, 078 CHECKBOX oCheck3 VAR lCheck3  PROMPT "" SIZE 40,020 PIXEL
	@ 079, 078 CHECKBOX oCheck4 VAR lCheck4  PROMPT "" SIZE 40,020 PIXEL
	@ 097, 078 CHECKBOX oCheck5 VAR lCheck5  PROMPT "" SIZE 40,020 PIXEL
	@ 115, 078 CHECKBOX oCheck6 VAR lCheck6  PROMPT "" SIZE 40,020 PIXEL
	                                           
	@ 022, 010 TO 038 ,100 LABEL '' OF oDlg PIXEL	                                                           
	@ 040, 010 TO 056 ,100 LABEL '' OF oDlg PIXEL
	@ 058, 010 TO 074 ,100 LABEL '' OF oDlg PIXEL
	@ 076, 010 TO 092 ,100 LABEL '' OF oDlg PIXEL
	@ 094, 010 TO 109 ,100 LABEL '' OF oDlg PIXEL
	@ 111, 010 TO 127 ,100 LABEL '' OF oDlg PIXEL		
	
	oButOk     := TButton():New( 02  , 39, "Confirmar" , oDlg,{|| nOpca:= 1 ,oDlg:End()},40,15,,,,,,,,,,)
	oButCalcel := TButton():New( 04  , 39, "Sair"      , oDlg,{|| oDlg:End()},40,15,,,,,,,,,,)
	
	ACTIVATE MSDIALOG oDlg CENTERED
EndIf                                                                     
If nOpca > 0                           
	If MyAviso("Menus","Confirma a nova configuracão dos menus?",{"OK","CANCELA"}) == 1
		TSMPutSx6(Space(6), "MV_MENU1"  , Iif(lCheck1,"1","0"), "")
		TSMPutSx6(Space(6), "MV_MENU2"  , Iif(lCheck2,"1","0"), "")
		TSMPutSx6(Space(6), "MV_MENU3"  , Iif(lCheck3,"1","0"), "")
		TSMPutSx6(Space(6), "MV_MENU4"  , Iif(lCheck4,"1","0"), "")
		TSMPutSx6(Space(6), "MV_MENU5"  , Iif(lCheck5,"1","0"), "")
		TSMPutSx6(Space(6), "MV_MENU6"  , Iif(lCheck6,"1","0"), "")				
		TSMPutSx6(Space(6), "MV_MENUDEF", Iif(lCheckDEF,"1","0"), "")						
		MyAviso("Menus","Alterações efetuadas com sucesso."+CRLF+;
						"As novas configurações serao consideradas nas novas conexões.",{"OK"},3)
	EndIf
EndIf

Return()




Function TSM_SERIES(cIdEnt, oMainWnd)
Local oDlg
Local cCadastro  := "Configuracao de Series de NF-e"
Local lEdit      := .T.
Local aPainel    :={}
Local nOpca      := 0    
Local aMenu      := {}
Local aCnpjs     := {}
Local oCheck1,oCheck2,oCheck3,oCheck4,oCheck5,oCheck6,oCheckDEF
Local lCheck1,lCheck2,lCheck3,lCheck4,lCheck5,lCheck6,lCheckDEF

If !Empty(aMenu)
	lCheck1 := aMenu[1][2] //"Habilita Entidade"
	lCheck2 := aMenu[2][2] //"Habilita Configuracao"
	lCheck3 := aMenu[3][2] //"Habilita Parametros"
	lCheck4 := aMenu[4][2] //"Habilita Transmissao"
	lCheck5 := aMenu[5][2] //"Habilita Monitor"
	lCheck6 := aMenu[6][2] //"Habilita Digitacao"              
	lCheckDEF:= aMenu[7][2] //"Habilita Digitacao"              
Else 
	lCheck1 := .T.
	lCheck2 := .T.
	lCheck3 := .T.
	lCheck4 := .T.
	lCheck5 := .T.
	lCheck6 := .T.    
	lCheckDEF:= .T.    
EndIf	
If lEdit
	
	DEFINE MSDIALOG oDlg TITLE CCADASTRO FROM 0,0 TO 264,400 OF oMainWnd	PIXEL 

	DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD
	
	@ 003, 005 SAY "Configuracao" FONT oBold PIXEL

	@ 014, 005 TO 130,150 LABEL 'Paineis' OF oDlg PIXEL

	@ 025, 012 SAY OemToAnsi("Entidade")     FONT oBold PIXEL
	@ 043, 012 SAY OemToAnsi("Configuracao") FONT oBold PIXEL
	@ 061, 012 SAY OemToAnsi("Parametros")   FONT oBold PIXEL
	@ 079, 012 SAY OemToAnsi("Transmissao")  FONT oBold PIXEL
	@ 097, 012 SAY OemToAnsi("Monitor")      FONT oBold PIXEL
	@ 115, 012 SAY OemToAnsi("Digitador")    FONT oBold PIXEL	                                                   
	                                                        
	@ 025, 078 CHECKBOX oCheck1 VAR lCheck1  PROMPT "" SIZE 40,020 PIXEL
	@ 043, 078 CHECKBOX oCheck2 VAR lCheck2  PROMPT "" SIZE 40,020 PIXEL
	@ 061, 078 CHECKBOX oCheck3 VAR lCheck3  PROMPT "" SIZE 40,020 PIXEL
	@ 079, 078 CHECKBOX oCheck4 VAR lCheck4  PROMPT "" SIZE 40,020 PIXEL
	@ 097, 078 CHECKBOX oCheck5 VAR lCheck5  PROMPT "" SIZE 40,020 PIXEL
	@ 115, 078 CHECKBOX oCheck6 VAR lCheck6  PROMPT "" SIZE 40,020 PIXEL
	                                           
	@ 022, 010 TO 038 ,100 LABEL '' OF oDlg PIXEL	                                                           
	@ 040, 010 TO 056 ,100 LABEL '' OF oDlg PIXEL
	@ 058, 010 TO 074 ,100 LABEL '' OF oDlg PIXEL
	@ 076, 010 TO 092 ,100 LABEL '' OF oDlg PIXEL
	@ 094, 010 TO 109 ,100 LABEL '' OF oDlg PIXEL
	@ 111, 010 TO 127 ,100 LABEL '' OF oDlg PIXEL		
	
	oButOk     := TButton():New( 02  , 39, "Confirmar" , oDlg,{|| nOpca:= 1 ,oDlg:End()},40,15,,,,,,,,,,)
	oButCalcel := TButton():New( 04  , 39, "Sair"      , oDlg,{|| oDlg:End()},40,15,,,,,,,,,,)
	
	ACTIVATE MSDIALOG oDlg CENTERED
EndIf                                                                     
If nOpca > 0                           
	If MyAviso("Menus","Confirma a nova configuracão dos menus?",{"OK","CANCELA"}) == 1
		TSMPutSx6(Space(6), "MV_MENU1"  , Iif(lCheck1,"1","0"), "")
		TSMPutSx6(Space(6), "MV_MENU2"  , Iif(lCheck2,"1","0"), "")
		TSMPutSx6(Space(6), "MV_MENU3"  , Iif(lCheck3,"1","0"), "")
		TSMPutSx6(Space(6), "MV_MENU4"  , Iif(lCheck4,"1","0"), "")
		TSMPutSx6(Space(6), "MV_MENU5"  , Iif(lCheck5,"1","0"), "")
		TSMPutSx6(Space(6), "MV_MENU6"  , Iif(lCheck6,"1","0"), "")				
		TSMPutSx6(Space(6), "MV_MENUDEF", Iif(lCheckDEF,"1","0"), "")						
		MyAviso("Menus","Alterações efetuadas com sucesso."+CRLF+;
						"As novas configurações serao consideradas nas novas conexões.",{"OK"},3)
	EndIf
EndIf

Return()

                                                                                  



Function TSM_GETSDO(oPanel,cIdEnt, cUrl)
Local oDlg
Local oWs 
Local lOk       := .F.
Local cCadastro := "Consulta de saldos"
Local lEdit     := .T.
Local aPedidos  := {}
Local aAux      := {}
Local Nx        := 0
Local nSaldo    := 0
Local nQuant    := 0       
Local oBmp1     := LoadBitmap(GetResources(),"BR_AZUL")
Local oBmp2     := LoadBitmap(GetResources(),"BR_VERDE")
Local oBmp3     := LoadBitmap(GetResources(),"BR_VERMELHO")
Local aSaldos   := {0,0,0,0,5,6,7,8,9,500,500,500,500,500,500,500,500,500,500,500}
Local aQuants   := {500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500}
Local aLegenda  := {}
Private oRet          
Private	lSetExact   :=  Iif(GetSrvProfString("TSM_SET_EXACT","0")=="1",.T.,.F.)

OMAINWND := oPanel         
Set Date British    
If lSetExact
	Set Exact on 
EndIf
                                                                          
aadd(aLegenda,{"BR_AZUL"     ,"Pedido Completo" })      
aadd(aLegenda,{"BR_VERDE"    ,"Pedido Em Uso"   })
aadd(aLegenda,{"BR_VERMELHO" ,"Pedido Esgotado" })
aadd(aLegenda,{"" ,"" })                                                  
      
oWS             := WsSPEDAdm():New()
oWS:cUSERTOKEN  := "TOTVS"
oWS:cID_ENT     := cIdEnt	
oWS:cKEYPASS    := "TOTVSAAATSMBBB1R2O3B4E5R6T7O8736476HCRRJRIOIDIOJ"
oWS:_URL		:=	AllTrim(cURL)+"/SPEDADM.apw"      
lOk := oWS:GetInfoPedNfe() 
    
If lOk
    oRet := oWS:OWSGETINFOPEDNFERESULT:OWSPEDIDOS:OWSENTPEDNFE
	For Nx := 1 to Len(oRet)       
	       
		Aadd(aPedidos,{ Iif(oRet[NX]:NSALDO==0 ,oBmp3,(Iif(oRet[NX]:NSALDO==oRet[NX]:NQTDPED,oBmp1,oBmp2))),;
						oRet[NX]:DDATAPED,;
						AllTrim(oRet[NX]:CPEDIDO),;
						oRet[NX]:NQTDPED,;
						oRet[NX]:NSALDO})
	    nSaldo += aPedidos[nx][5]
		nQuant += aPedidos[nx][4]
	Next
    
	If !Empty(aPedidos)
		aSort(aPedidos,,,{|x,y| x[2]>y[2]})	    	                                  
		    
		DEFINE MSDIALOG oDlg TITLE CCADASTRO FROM 0,0 TO 260,455 PIXEL 
		
		DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD
			
		@ 14, 05 TO 16 ,400 LABEL '' OF oDlg PIXEL
		@ 03, 05 SAY "Pedidos X Saldos" FONT oBold PIXEL
			
		@ 023,05 LISTBOX oQual VAR cVarQ ;
			FIELDS HEADER   "",;
							"Data",;
							"Pedido",;
							"Qtde",;
							"Saldo" ,"";
			SIZE 180,080 ;
			OF oDlg PIXEL
		//	ON DBLCLICK (Myaviso("","Aviso",{"ok"})) OF oDlg PIXEL
				
		oQual:SetArray(aPedidos)
		oQual:bLine := { || {aPedidos[oQual:nAT,1],aPedidos[oQual:nAT,2],aPedidos[oQual:nAT,3],AllTrim(Str(aPedidos[oQual:nAT,4])),AllTrim(Str(aPedidos[oQual:nAT,5])),""}}
		                                                
		@ 110, 05 TO 130 ,185 LABEL '' OF oDlg PIXEL	
		@ 111, 06 TO 129 ,184 LABEL '' OF oDlg PIXEL	
		@ 112, 07 TO 128 ,183 LABEL '' OF oDlg PIXEL	
		
		@ 115, 10 SAY "Saldo Atual : " + AllTrim(Str(nSaldo)) FONT oBold PIXEL                                      
		@ 115, 90 SAY "Usado " + Transform(((nSaldo/nQuant)*100),"99.99 %")+" do total." FONT oBold PIXEL                                      	                                                                                                         
		
		oButOk  := TButton():New( 02  , 47, "OK"     , oDlg,{|| oDlg:End()},40,18,,,,,,,,,,)
		oButLeg := TButton():New( 04  , 47, "Legenda", oDlg,{|| BRWLegenda("Pedidos X Saldos","Legenda",aLegenda)},40,18,,,,,,,,,,)
		
		oButOk:SETCSS( STYLE_BTN_COMFIRM ) 
		oButLeg:SETCSS( STYLE_BTN_COMFIRM )
			
		ACTIVATE MSDIALOG oDlg CENTERED
	         
	Else
		MyAviso("","Nenhum pedido encontrado.",{"ok"},3)			
	EndIf
Else
	MyAviso("",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"ok"},3)	
EndIf
		
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³TSM_EDITCONFIGºAutor  ³Marcos Taranta      º Data ³  02/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta um painel com configuracoes basicas do TSM.               º±±
±±º          ³                                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TSM_EDITCONFIG(cIdEnt, oMainWnd)
	Local lEdit     := .T.
	Local oDlg
	Local cCadastro := "Configuracoes Básicas"
	Local lCheck1   := Iif(AllTrim(TSMGetSx6(Space(6), "MV_JOBCANC", "0")) == "1", .T., .F.)
	Local nOpca     := 0
	
	If lEdit
		DEFINE MSDIALOG oDlg TITLE CCADASTRO FROM 0,0 TO 264,400 OF oMainWnd	PIXEL 
		DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD
		
		@ 003, 005 SAY "Configuração" FONT oBold PIXEL
		
		@ 014, 005 TO 130,150 LABEL 'Painéis' OF oDlg PIXEL
		
		@ 025, 012 SAY OemToAnsi("Habilita cancelamento no monitor?") FONT oBold PIXEL
		
		@ 025, 130 CHECKBOX oCheck1 VAR lCheck1 PROMPT "" SIZE 40,020 PIXEL
		
		@ 022, 010 TO 038 ,145 LABEL '' OF oDlg PIXEL
		
		oButOk     := TButton():New( 02  , 39, "Confirmar" , oDlg,{|| nOpca:= 1 ,oDlg:End()},40,15,,,,,,,,,,)
		oButCalcel := TButton():New( 04  , 39, "Sair"      , oDlg,{|| oDlg:End()},40,15,,,,,,,,,,)
		
		ACTIVATE MSDIALOG oDlg CENTERED
	EndIf
	If nOpca > 0
		If MyAviso("Menus", "Confirma as novas configurações?", {"OK","CANCELA"}) == 1
			TSMPutSx6(Space(6), "MV_JOBCANC", Iif(lCheck1, "1", "0"), "")
			MyAviso("Menus","Alterações efetuadas com sucesso.",{"OK"},3)
		EndIf
	EndIf
Return
