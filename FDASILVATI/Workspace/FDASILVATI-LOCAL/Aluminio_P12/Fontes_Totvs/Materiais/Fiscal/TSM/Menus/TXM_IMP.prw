#INCLUDE "PROTHEUS.CH"    
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH"    
#DEFINE ENTER Chr(10)+Chr(13)


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё TSM_IMP  Ё Autor ЁRoberto Souza          Ё Data Ё01.08.2009Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁImportacao de dados a partir de XML                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     Ё╠╠
╠╠цддддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё PROGRAMADOR  Ё DATA   Ё BOPS Ё  MOTIVO DA ALTERACAO                   Ё╠╠
╠╠цддддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё              Ё        Ё      Ё                                        Ё╠╠
╠╠юддддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
//Function TXM_IMP(oPanel,oApp,cIdEnt,cURL,cCNPJEnt,cUFEnt,cIEEnt,lTSS, lTSM, cDirTSM, cDirXml)
Function TXM_IMP(oPanel,oApp,lEnd,oProcess,cIdEnt,cURL,cCNPJEnt,cUFEnt,cIEEnt,lTSS, lTSM, cDirTSM, cDirXml)
Local oButCanc
Local aFiles  := {}
Local nFiles  := 0
Local cXml    := ""
Local aXml    := {}
Local Nx      := 0            
Local Ny      := 0
Local cAviso  := ""                                  
Local cErro   := ""
Local cProc   := ""
Local aTables := {}
Local nMemmory:= 0              
Private oXml

Default cDirTSM := "C:\TSM\"
                  
AADD(aTables ,{"CLI"   , cDirTsm+"nfe\db\clientes.dbf" } )
AADD(aTables ,{"PROD"  , cDirTsm+"nfe\db\produtos.dbf" } )
AADD(aTables ,{"TRANS" , cDirTsm+"nfe\db\transpor.dbf" } )         
     
       
oProcess:IncRegua1("Lendo arquivos...")
oProcess:IncRegua2("Aguardando...")


aFiles	:=	Directory(cDirXml+"*.XML","D")
nFiles  := Len(aFiles)

oProcess:SetRegua1(nFiles)
oProcess:SetRegua2(-1)
                       
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Abre as Tabelas para gravacao.                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//TSM_OPENTABLES()


       
For Nx := 1 to nFiles                                    
	oProcess:IncRegua1("Processando "+AllTrim(Str(Nx))+" de "+AllTrim(Str(nFiles))+" arquivos...")
                                     
	aXml:=GetXmlNfe(cDirXml+aFiles[Nx][1]) 

    oXml := XmlParser(aXML[2],"_",@cAviso,@cErro)	                                     
	
	If Type("oXml:_NFE:_INFNFE")<>"U"
		TXM_TSM(oPanel,oApp,lEnd,oProcess,cIdEnt,cURL,cCNPJEnt,cUFEnt,cIEEnt,cDirTSM,oXml,aTables,@cProc)
    EndIf
	nMemmory++
	If nMemmory >= 50	
		DelClassIntF()                 
    	nMemmory:= 0
    EndIf
Next   
cFileDest := "Importa_xml_"+Dtos(Date())+"_"+Substr(Time(),1,2)+"-"+Substr(Time(),4,2)+".log"
Memowrit(cFileDest,cProc)

If MyAviso("Processamento","Processo finalizado com sucesso."+CRLF+"Salvo em "+cFileDest+CRLF+"Deseja visualiza detalhes?",{"SIM","NAO"},3) == 1
	MyAviso("Detalhes",cProc,{"OK"},3)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha as Tabelas para gravacao.                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For Nx := 1 to Len(aTables)
//	DbSelectArea(aTables[nx][1])
//	DbCloseArea()
Next


Return




DEFINE FONT oBold   NAME "TAHOMA" SIZE 0, -13 BOLD
DEFINE FONT oNormal NAME "TAHOMA" SIZE 0, -13                                                 
       
      
      
       
       
       
         
DEFINE MSDIALOG oDlg FROM 0,0 TO 350,500 OF GetWndDefault() PIXEL TITLE "TOTVS Xml Manager" STYLE DS_MODALFRAME

    @ 003, 010 SAY "Configuracao do Ambiente" FONT oBold PIXEL

    @ 014, 005 TO 016 ,247 LABEL '' OF oDlg  PIXEL

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Entidade                                                 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 /*   @ 020, 005 TO 060 ,200 LABEL "Entidade" OF oDlg  PIXEL
    
    @ 028, 010 SAY "URL" FONT oBold   PIXEL
    @ 028, 040 SAY cURL FONT oNormal PIXEL

    @ 038, 010 SAY "ID" FONT oBold   PIXEL
    @ 038, 040 SAY cIdEnt FONT oNormal PIXEL
    
    @ 048, 010 SAY "CNPJ" FONT oBold   PIXEL
    @ 048, 040 SAY cCNPJEnt FONT oNormal PIXEL
 
 */ 
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё TSS                                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 060, 005 TO 100 ,200 LABEL "TSS - Totvs Sped Service" OF oDlg PIXEL
 //	@ 070, 010 CHECKBOX oTss VAR lTss PROMPT "TSS     " SIZE 40,020 OF oDlg PIXEL COLOR RGB(103, 103, 103) 
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё TSM                                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 	@ 100, 005 TO 140 ,200 LABEL "TSM - Totvs Sped Manager" OF oDlg  PIXEL
// 	@ 110, 010 CHECKBOX oTsm VAR lTsm PROMPT "TSM     " SIZE 40,020 OF oDlg PIXEL COLOR RGB(103, 103, 103);
//	 	ON CLICK(Iif(lTsm,(oDirTsm:Show(),oButTsm:Show(),MyAviso("TSM","Indique o diretorio de instalacao do TSM.",{"Ok"})),(oDirTsm:Hide(),oButTsm:Hide()))) 

// 	@ 120, 010 GET oDirTsm VAR cDirTsm SIZE 153,012 OF oDlg PIXEL COLOR RGB(103, 103, 103) PICTURE "@!" READONLY
//	oButTsm	:= TButton():New( 011.7, 40, "..."     , oDlg, {|| cDirTsm := cGetFile(,"Selecione",0,"",.T.,GETF_RETDIRECTORY+GETF_LOCALHARD),.T.},25,15,,,,,,,,,,)	         
    
//    oDirTsm:Hide()
//    oButTsm:Hide()                                                      
                                           
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё GERAL                                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 	@ 140, 005 TO 170 ,200 LABEL "Localizacao dos Arquivos XML" OF oDlg  PIXEL
//  	@ 150, 010 GET oDirXml VAR cDirXml SIZE 153,012 OF oDlg PIXEL COLOR RGB(103, 103, 103) PICTURE "@!" READONLY
//	oButXml	:= TButton():New( 014.7, 40, "..."     , oDlg, {|| cDirXml := cGetFile(,"Selecione",0,"",.T.,GETF_RETDIRECTORY+GETF_LOCALHARD),.T.},25,15,,,,,,,,,,)	         


//	oButOk	    := TButton():New( 002 , 051, "Confirmar" , oDlg,{|| lOk:=.T.,oDlg:End()},45,20,,,,,,,,,,)	//"Confirmar"	         
	oButCanc    := TButton():New( 004 , 051, "Cancelar"  , oDlg,{|| oDlg:End()},45,20,,,,,,,,,,)	//"Cancelar"	         
	
// 	oButOk:SETCSS( STYLE_BTN_COMFIRM )                                                   
	oButCanc:SETCSS( STYLE_BTN_COMFIRM )
//	oButTsm:SETCSS( STYLE_BTN_COMFIRM )
//	oButXml:SETCSS( STYLE_BTN_COMFIRM )   	
// 	oDirTsm:SETCSS( STYLE_FORM )                                             
// 	oDirXml:SETCSS( STYLE_FORM )                                                	
         
ACTIVATE MSDIALOG oDlg CENTERED                         


Return