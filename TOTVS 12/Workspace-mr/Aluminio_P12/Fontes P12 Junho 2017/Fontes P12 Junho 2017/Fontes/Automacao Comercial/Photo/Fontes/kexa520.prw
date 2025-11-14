#include "kexa520.ch"
#include "rwmake.ch"
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXA520  |Autor  TI1469 - Paulo Felix | Data   08/10/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Rotina de backup                                           |
+----------+------------------------------------------------------------|
|Funcao    | Executar backup do sistema pelo comando especificado.      |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       :                                Data Solicit:             |
|Solicitante :                                                          |
|Alteracoes  : Fabio Fongaro - 25/04/2001                               |
|              Adicionar a funcao GETCLIENTDIR() na variavel cComando   |
|              para indicar corretamente a pasta BIN no diretorio       |
|              que estiver como padrao para o KRMS.                     |
|                                                                       |
|                                                                       |
|                                                                       |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXA520(cOper)
LOCAL nOp
Local cLinha,cTela2,cSaveMenuh,cVar,nI,nRegist,nA,cColor
Local cAlias2,cCodFil,cNomFil,lRedigita,lConfirma
Local cArqSx2,cIndSx2,oFont,oDlgTrans, oDataArq
Local _cSX2Filtro := SX2->(DbFilter())

Local nOpc		:= 0
Local aCodFil	:={}                 
Local	lCdxAxs 	:= .F.
Local nCol 		:= 19
Local dDataArq := Msdate()
Local cMensagem:=""   
Local cEnvSrv     := GetEnvServer() // Verifca o Environment em uso
Local cRootPath  := GetPvProfString( cEnvSrv, "RootPath" , "Codebase", GetADV97())
Local cStartPath := Upper(GetSrvProfString("STARTPATH",""))  //Caminho do dicionario de dados
Local cPathDados := ""                                       //Caminho da pasta de Dados  

Private cComando
Private nFile	:= 0
Private nMeter := 0
Private nOpcoes:=0
Private oMeter
Private aTrans:={},aFiles:={},aArquivos,nRegs:=0,cAlias:=Alias(),cArq
Private lFilial,nE,aNomFil:={}
Private lAbort := .T.
Private cDiret
Private lRet

If Right(cRootPath,1) == "\"
	cRootPath := SubStr(cRootPath,1,Len(cRootPath)-1)
EndIf

FormatPath(@cStartPath)

nOp := 0

@ 190,304 To 345,670 Dialog oDlg Title IIF(PCOUNT() == 0, STR001, STR007)
@ 010,010 Say IIF(PCOUNT() == 0, STR003, STR008) SIZE 165,10
@ 020,010 Say IIF(PCOUNT() == 0, STR004, STR009) SIZE 165,10
@ 030,010 Say IIF(PCOUNT() == 0, STR005, STR010) SIZE 165,10
@ 040,010 Say IIF(PCOUNT() == 0, STR006, STR011) SIZE 165,10
@ 058,110 BmpButton Type 1 Action (oDlg:End(), nOp := 1)
@ 058,148 BmpButton Type 2 Action (oDlg:End())
ACTIVATE DIALOG oDlg CENTERED

IF nOp <> 1
	MsgBox(STR012, IIF(PCOUNT() == 0, STR001, STR007))
	RETURN
ENDIF

#IFDEF CDX
	lCdxAxs := .T.
#ELSE
	#IFDEF CDXAXS
		lCdxAxs := .T.
	#ENDIF
#ENDIF

dbSelectArea("SX2")
Set Filter to

If DbSeek("SA1")
   cPathDados  := AllTrim(SX2->X2_PATH)
   FormatPath(@cPathDados)
EndIf	
If Empty(cPathDados)
   MsgAlert(STR0142)  //"Nao foi possivel determinar o caminho dos dados."		   
   Return .T.
EndIf
#IFNDEF TOP
	*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	*³ Aguarda Liberacao de Arquivos por outras estacoes para abrir SX2 Exclusivo  ³
	*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dBSelectArea("SX2")
	dBCloseArea()

	cArqSx2 := "SX2" + SM0->M0_CODIGO + "0"
	cIndSx2 := cArqSx2
	IF !lCdxAxs
		cIndSx2 += "1"
	ENDIF	
	dbUseArea( .T.,,cArqSX2, "SX2", If(.F. .OR. .T., !.T., NIL), .F. )
	While !Used()
		   dbUseArea( .T.,,cArqSx2, "SX2", If(.F. .OR. .T., !.T., NIL), .F. )
	   	If Used()
		   	Exit
		   Endif
		   dbUseArea( .T.,,("SX2"+SM0->M0_CODIGO+"0"), "SX2", If(.F. .OR. .T., !.F., NIL), .F. )

   		// A  T  E  N  C  A  O "
	   	// Para Atualizar a  Base de Dados , o
		   //	sistema n„o poder  estar em uso por
		   //	outras esta‡”es. Neste momento est 
		   //	sendo aguardada a libera‡†o dos ar-
		   //	quivos. Tecle <Enter>  qdo todas as
		   //	esta‡”es j  estiverem fora do  sis-
		   //	tema p/ prosseguir c/ a atualiza‡†o.

         //		MsgInfo( STR0001 + STR0002 + STR0003 +	STR0004 +;
         //					STR0005 + STR0006 + STR0007 +	STR0008 )
		   
		   lRet := MsgYesNo( STR0111 + STR0112 + STR0113 +	STR0114 +;
			          			 STR0115 + STR0116 + STR0117 +	STR0118,STR0137 )
								 
           If !lRet 
         
		      DbSelectArea("SX2")
		      Set Filter to &(_cSX2Filtro)         
		   
      	      Return
           EndIf

		   dBSelectArea("SX2")
		   dBCloseArea()
	EndDo
	dbSetIndex( cIndSx2 )
#ENDIF

/*
   Estou adicionando a funcao GETCLIENTDIR() antes do GETMV() pois
   o diretorio padrao do AP5 pode ser mudado na instalacao. Desta
   forma, sempre executara os arquivos .BAT criados da pasta
   \BIN.  (Fabio Fongaro - 25/04/2001)
*/

IF PCOUNT() == 0
   cComando := GETCLIENTDIR() + Alltrim(GETMV("MV_ARQCOM")) + " " +cRootPath + " " +cStartPath + " " +cPathDados
   cMensagem := STR0138+CHR(13)+STR0139  //"Aguarde... Executando Rotina de Backup do Sistema..." +CHR(13)+"Quando Concluido click no 'X' para fechar a janela do Dos"  
   dbCloseAll()	
ELSE
   cComando := GETCLIENTDIR() + Alltrim(GETMV("MV_RESCOM")) + " " +cRootPath + " " +cStartPath + " " +cPathDados
   cMensagem := STR0140+CHR(13)+STR0141	//"Aguarde... Restaurando Arquivos do Sistema..."+CHR(13)+"Quando Concluido click no 'X' para fechar a janela do Dos"  
   dbCloseAll()   
ENDIF


LjMsgRun(OemToAnsi(cMensagem),,{ || lRet := ExBackup()})

DbCloseAll()
OpenFile(SubStr(cNumEmp,1,2))

DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

RETURN 


Function ExBackup()                       
// Tentamos utilizar WinExec mas o mesmo abandona a operacao sem 
// sem terminar o backup , os batchs devem estar no patch definido 
// no autoexec para serem executados.

// Colocar na Proxima Rotina nova funcao que esta sendo desenvolvida
// por Tecnologia para tratar Backup.   26/12/00

WAITRUN(cComando)
RETURN (.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FormatPath³ Autor ³ Fernando Machima      ³ Data ³ 08.03.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Formata o path tirando as barras                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ExpC1 - Path a formatar                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³KEXA520													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FormatPath(cPath)

If Right(cPath,1) == "\"
	cPath := SubStr(cPath,1,Len(cPath)-1)
EndIf

If Left(cPath,1) == "\"
	cPath := SubStr(cPath,2,Len(cPath))
EndIf

Return .T.