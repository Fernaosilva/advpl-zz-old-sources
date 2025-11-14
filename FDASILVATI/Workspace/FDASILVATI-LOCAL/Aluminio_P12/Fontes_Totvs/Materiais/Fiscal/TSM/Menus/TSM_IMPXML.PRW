#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH"

Function TSM_IMPXML(oPanel,oApp,cCNPJEnt,cURL,cIdEnt,cUFEnt,cIEEnt) 

Local oDlg
Local oButOk
Local oButCanc, oButTsm, oButXml
Local oOk,oCancel,lOk:=.F.
Local oBold ,oNormal
Local oTss, oTsm , oDirTsm, oDirXml
Local cRootPath   := GetSrvProfString("ROOTPATH","")
Local cStartPath  := GetSrvProfString("STARTPATH","")
Local cDirTsm := AllTrim(cRootPath)//"C:\TSM\"//Space(50)
Local cDirXml := Space(50)//"C:\TSM\XMLIMPORT\"//Space(50)
Local lTss := lTsm := .T.

Default cidEnt:= "999999"
Default cCNPJEnt:= "66666666666666"                                
Default cUrl  := Lower("http://LOCALHOST:8080")

cDirTsm +=	Iif(Right(cDirTsm,1)=="\","","\")


DEFINE FONT oBold   NAME "TAHOMA" SIZE 0, -13 BOLD
DEFINE FONT oNormal NAME "TAHOMA" SIZE 0, -13                                                 
                          
MyAviso("","Antes de prosseguir com a importaГЦo, faГa um backup dos arquivos da pasta "+cDirTsm+"nfe .",{"OK"},3)         
         
DEFINE MSDIALOG oDlg FROM 0,0 TO 350,500 OF GetWndDefault() PIXEL TITLE "TOTVS Xml Manager" STYLE DS_MODALFRAME

    @ 003, 010 SAY "Configuracao do Ambiente" FONT oBold PIXEL

    @ 014, 005 TO 016 ,247 LABEL '' OF oDlg  PIXEL

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Entidade                                                 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    @ 020, 005 TO 060 ,200 LABEL "Entidade" OF oDlg  PIXEL
    
    @ 028, 010 SAY "URL" FONT oBold   PIXEL
    @ 028, 040 SAY cURL FONT oNormal PIXEL

    @ 038, 010 SAY "ID" FONT oBold   PIXEL
    @ 038, 040 SAY cIdEnt FONT oNormal PIXEL
    
    @ 048, 010 SAY "CNPJ" FONT oBold   PIXEL
    @ 048, 040 SAY cCNPJEnt FONT oNormal PIXEL
 
  
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё TSS                                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 060, 005 TO 100 ,200 LABEL "TSS - Totvs Sped Service" OF oDlg PIXEL
 	@ 070, 010 CHECKBOX oTss VAR lTss PROMPT "TSS     " SIZE 40,020 OF oDlg PIXEL COLOR RGB(103, 103, 103) when .F.
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё TSM                                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 	@ 100, 005 TO 140 ,200 LABEL "TSM - Totvs Sped Manager" OF oDlg  PIXEL
 	@ 110, 010 CHECKBOX oTsm VAR lTsm PROMPT "TSM     " SIZE 40,020 OF oDlg PIXEL COLOR RGB(103, 103, 103);
	 	ON CLICK(Iif(lTsm,(oDirTsm:Show(),oButTsm:Show()),(oDirTsm:Hide(),oButTsm:Hide()))) 

 	@ 120, 010 GET oDirTsm VAR cDirTsm SIZE 153,012 OF oDlg PIXEL COLOR RGB(103, 103, 103) PICTURE "@!" READONLY
	oButTsm	:= TButton():New( 011.7, 40, "..."     , oDlg, {|| cDirTsm := cGetFile(,"Selecione",0,"",.T.,GETF_RETDIRECTORY+GETF_LOCALHARD),.T.},25,15,,,,,,,,,,)	         
    
//    oDirTsm:Hide()
//    oButTsm:Hide()                                                      
                                           
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё GERAL                                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 	@ 140, 005 TO 170 ,200 LABEL "Localizacao dos Arquivos XML" OF oDlg  PIXEL
  	@ 150, 010 GET oDirXml VAR cDirXml SIZE 153,012 OF oDlg PIXEL COLOR RGB(103, 103, 103) PICTURE "@!" READONLY
	oButXml	:= TButton():New( 014.7, 40, "..."     , oDlg, {|| cDirXml := cGetFile(,"Selecione",0,"",.T.,GETF_RETDIRECTORY+GETF_LOCALHARD),.T.},25,15,,,,,,,,,,)	         


	oButOk	    := TButton():New( 002 , 051, "Confirmar" , oDlg,{|| lOk:=.T.,oDlg:End()},45,20,,,,,,,,,,)	//"Confirmar"	         
	oButCanc    := TButton():New( 004 , 051, "Cancelar"  , oDlg,{|| oDlg:End()},45,20,,,,,,,,,,)	//"Cancelar"	         
	
 	oButOk:SETCSS( STYLE_BTN_COMFIRM )                                                   
	oButCanc:SETCSS( STYLE_BTN_COMFIRM )
	oButTsm:SETCSS( STYLE_BTN_COMFIRM )
	oButXml:SETCSS( STYLE_BTN_COMFIRM )   	
   	oDirTsm:SETCSS( STYLE_FORM )                                             
 	oDirXml:SETCSS( STYLE_FORM )                                                	
         
ACTIVATE MSDIALOG oDlg CENTERED                         
                                       
If lOk                                                          
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicia a janela de processamento 2 reguas                        Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	oProcess := MsNewProcess():New( {|lEnd| TXM_IMP(oPanel,oApp,@lEnd,oProcess,cIdEnt,cURL,cCNPJEnt,cUFEnt,cIEEnt,lTSS, lTSM, cDirTSM, cDirXml)} ,"Processando...","Verificando registros...",.T.)
	oProcess:Activate()
		
EndIf

Return lOk