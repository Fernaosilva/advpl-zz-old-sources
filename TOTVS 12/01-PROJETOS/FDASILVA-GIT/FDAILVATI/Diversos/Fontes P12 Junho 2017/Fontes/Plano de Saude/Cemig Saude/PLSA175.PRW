#include "PLSMGER2.CH"
#include "PROTHEUS.CH"    
#include "PLSA175.CH"

#define K_RevCP    4
#define K_Fase     5
#define K_RetFas   6
#define K_RevPag   7
#define K_RevCob   8    
#define K_RetCP    9  // Essas numerações e de acordo com chamada no menudef se alterar lá tem que alterar aqui tambem

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA175 ³ Autor ³ Tulio Cesar          ³ Data ³ 04.09.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ PEGS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA175
LOCAL bAjustBrw  := {|| oBrw := GetObjBrow()}
LOCAL nOrdPeg    := GETNEWPAR("MV_PLORPEG",3)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Define variaveis PRIVATE...                                              
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PRIVATE aRotina   := MenuDef()

PRIVATE cCadastro := STR0012 //"PEGS - Protocolo de Entrega de Guias"
PRIVATE cAlias    := "BCI"
PRIVATE cFiltro
PRIVATE aCdCores  := {}
PRIVATE aCores    := {}

AjustaSXB()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Monta dados do aCores...                                            
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PLSMCorCM(aCores,aCdCores,"BCI")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Monta filtro padrao...                                              
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cFiltro := "@BCI_FILIAL = '"+xFilial("BCI")+"' AND D_E_L_E_T_ = ' '"
BCI->(DbSetOrder(nOrdPeg))
DbSelectArea("BCI")

If ExistBlock( "PL175FIL" )
	cFiltro := ExecBlock( "PL175FIL", .F., .F., {cFiltro} )
EndIf 

SET FILTER TO &cFiltro
BCI->(MsSeek(xFilial("BCI")))
BCI->(mBrowse(006,001,022,075,cAlias, , , , , nil, aCores, ,,.T. ,bAjustBrw))
BCI->(DbClearFilter())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina Principal...                                               
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA175MOV ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Movimentacao                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA175MOV(cAlias,nReg,nOpc)
LOCAL nOpcA         := 0
LOCAL nH            := 0
PRIVATE oDlg		:= nil
PRIVATE aTELA[0][0]
PRIVATE aGETS[0]
PRIVATE aChave      := {}   
PRIVATE oEnchoice   := nil
PRIVATE bOK         := {|| nOpca := 1,iIf(Obrigatorio(oEnchoice:aGets,oEnchoice:aTela),oDlg:End(),nOpca:=2),IIF(nOpca==1,oDlg:End(),.F.) }
PRIVATE bCancel  	:= {|| rollBackSX8(),oDlg:End()}
PRIVATE _cAno    	:= ""
PRIVATE _cMes    	:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se e o operador de gerenciamento
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ 
if (nOpc == K_Excluir .or. nOpc == K_Alterar) .and. !PLSVEROPE()
	return
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ sx3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ 
ajustaSX3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Valida o calendario de pagamento...                                      
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If nOpc == K_Incluir

	aRetAux 	:= PLSXVLDCAL(dDataBase,PLSINTPAD())

   	If ! aRetAux[1]            
		Aviso( "U.S Mensais", ;
		       "Nao existem U.S Mensais cadastrada para o Ano/Mes do calendario de pagamento atual",;
		  	   { "Ok" }, 2 ) 	                                                                    
      	Return
   	Else
      	_cAno := aRetAux[4]
      	_cMes := aRetAux[5]
   	Endif
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Testa se a PEG esta cancelada...                                         
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if BCI->( fieldPos("BCI_PROCES") ) > 0 .and. nOpc == K_Excluir .and. !empty(BCI->BCI_PROCES)
	aviso( "Atenção",;
	       "Impossível excluir PEG vinculada a um PROCESSO",;
	  	   { "Ok" }, 2 ) 	                                                                    
	return
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Testa se a PEG esta cancelada...                                         
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If ( nOpc == K_Alterar .Or. nOpc == K_Excluir ) .And. BCI->BCI_SITUAC == "2" 
   Help("",1,"PLSA175CAN")
   Return
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Testa se a PEG esta BLOQUEADA...                                         
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If ( nOpc == K_Alterar .Or. nOpc == K_Excluir ) .And. BCI->BCI_SITUAC == "3" 
   Help("",1,"PLSA175BLO")
   Return
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ No caso de alteracao de pegs fechadas alertar usuario sobre logs...      
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If ( nOpc == K_Alterar .Or. nOpc == K_Excluir ) .And. BCI->BCI_FASE == "4"
   Help("",1,"PLSA175FEC")
   Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ No caso de alteracao de pegs fechadas alertar usuario sobre logs...      
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If ( nOpc == K_Alterar .Or. nOpc == K_Excluir ) .And. BCI->BCI_FASE == "3"
  PutHelp("PPLSA175PRO", {"PEG com status diferente de EM DIGITAÇÃO!"},,,.T.)
  PutHelp("SPLSA175PRO", {"A guia selecionada pelo usuário não ", "está no status correto para alteração."},,,.T.)
  Help("",1,"PLSA175PRO")
  Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Nao permite excluir PEG caso haja GUIAS digitadas                        
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If nOpc == K_Excluir       
   cAliasCab := IIf(BCI->BCI_TIPGUI $ "  ,01,02","BD5","BE4")
   &(cAliasCab+"->(DbSetOrder(1))")
   If &(cAliasCab+"->(MsSeek(xFilial(cAliasCab)+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)))")
      Aviso("",STR0013,{"Ok"} )  //"PEG não poderá ser excluída pois já possui GUIAS digitadas"
      Return
   EndIf
EndIf

aSize := MsAdvSize()

aObjects := {}       
AAdd( aObjects, { 100, 200, .T., .T., .F. } )

aInfo 	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inicia a construcao do Dialogo com usuario...                            
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Monta M->????                                                            
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
regToMemory(cAlias,nOpc==K_Incluir)  

If nOpc==K_Incluir .And. BCI->(FieldPos("BCI_CODDAT")) > 0 .And. Len(aRetAux) > 6
	M->BCI_CODDAT := IIf(Empty(aRetAux[6]),StrZero( 0, TamSx3("BDT_CODDAT")[1] ),aRetAux[6])
	M->BCI_DATPAG := aRetAux[7]
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Monta Enchoice...                                                        
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
oEnchoice := MSMGET():New(cAlias,nReg,nOpc,,,,,aPosObj[1],,,,,,oDlg,,.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Ativa o Dialogo...                                                       
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval({|| EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Tratamento para atualizacoes...                                          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If nOpcA == K_OK
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Trata a exclusao nao podendo haver modificacoes...
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If ( nOpc == K_Incluir .Or. nOpc == K_Alterar .Or. nOpc == K_Excluir )
	
		if nOpc == K_Incluir
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Abre semaforo
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			nH := PLSAbreSem("PLSPEG.SMF")
				M->BCI_CODPEG := PLSA175COD(M->BCI_CODOPE,M->BCI_CODLDP)
				M->BCI_CODCOR := BCL->(Posicione("BCL",1,xFilial("BCL")+M->BCI_CODOPE+M->BCI_TIPGUI,"BCL_CODCOR"))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Grava dados
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				PLUPTENC("BCI",nOpc)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Fecha semaforo
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			PLSFechaSem(nH,"PLSPEG.SMF")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Infor
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			msgInfo("PEG gerado com o numero: " + M->BCI_CODPEG)
		else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Grava dados
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			PLUPTENC("BCI",nOpc)
		endIf
	EndIf
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina                                                            
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA175Cod ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o proximo codigo disponivel                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA175Cod(cCodOpe,cCodLDP)
LOCAL nRet    	:= 0
LOCAL nHP	  	:= 0
LOCAL nOrdBCI 	:= 0
LOCAL nTam    	:= 0
LOCAL nReg    	:= 0
LOCAL cTabBCI 	:= ""             
LOCAL cTabB0C 	:= ""               
LOCAL cFilBCI 	:= ""
LOCAL cEmpAtu 	:= ""
LOCAL cCTB020 	:= ""
LOCAL cMSSTRZERO:= ""
LOCAL cMSSOMA1  := ""
LOCAL cPLNUMPEG := ""
LOCAL lPlNumPr	:= .f.
LOCAL aResult 	:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ se existir o alias a numeracao sera pelo SXE/SXF
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if PLSALIASEXI("BXX") .and. BXX->(FieldPos("BXX_CODPEG")) > 0
	nRet := getSX8Num("BCI","BCI_CODPEG")
	BCI->(confirmSx8())
else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ parametros iniciais
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	nOrdBCI 	:= BCI->(IndexOrd())
	nTam    	:= Len(BCI->BCI_CODPEG)
	nReg    	:= BCI->(Recno())
	cFilBCI 	:= BCI->(DbFilter())
	lPlNumPr	:= getNewPar("MV_PLNUMPR","0") == "1" .and. PLSALIASEXI("B0C") .and. B0C->(FieldPos("B0C_CODLDP")) > 0
	cEmpAtu 	:= SM0->M0_CODIGO
	cCTB020 	:= iIf(FindFunction("GetSPName"), GetSPName("CTB020","03"), "CTB020")
	cMSSTRZERO	:= iIf(Alltrim(cCTB020) = "CTB020_03", "MSSTRZERO_03"+"_"+cEmpAtu, "MSSTRZERO")
	cMSSOMA1  	:= iIf(Alltrim(cCTB020) = "CTB020_03", "MSSOMA1_03"+"_"+cEmpAtu, "MSSOMA1")
	cPLNUMPEG 	:= "PLNUMPEG" + SubStr(cMSSOMA1,Len(cMSSOMA1)-5,Len(cMSSOMA1))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ segue processo normal
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If lPlNumPr .And. !TCSPExist(cMSSOMA1) // Procedure nao encontrada
		MsgInfo(STR0032 + cMSSOMA1)
		lPlNumPr := .F.
	EndIf
	
	If !lPlNumPr
		If  PLSALIASEXI("B0C")
			B0C->(DbSetOrder(2))
			If B0C->(MsSeek(xFilial("B0C")+cCodOpe+cCodLDP))
				B0C->(Reclock("B0C",.F.))
					B0C->(DbDelete())
				B0C->(MsUnlock())
			Endif
		Endif
		
		BCI->(DbClearFilter())
		BCI->(DbSetOrder(1))
		BCI->(MsSeek(xFilial("BCI")+cCodOpe+cCodLDP+Replicate("9",nTam),.T.))
		BCI->(DbSkip(-1))
		                                                           
		If BCI->(BCI_FILIAL+BCI_CODOPE+BCI_CODLDP) <> xFilial("BCI")+cCodOpe+cCodLDP
		   nRet := StrZero(1,nTam)
		Else
		   nRet := StrZero(Val(BCI->BCI_CODPEG)+1,nTam)
		Endif
		
		If ! Empty(cFilBCI)
		   DbSelectArea("BCI")
		   SET FILTER TO &cFilBCI
		Endif   
		BCI->(DbSetOrder(nOrdBCI))
		BCI->(DbGoTo(nReg))
	Else                            
		nHP := PLSAbreSem("P090PROCEDURE.SMF")
		
		If !TcSpExist(cPLNUMPEG) .and. TcSrvType() <> "AS/400" 	                   
			B0C->(DbSetOrder(2))//crio o indice no banco
			SX2->(DbSetOrder(1))
			If SX2->(MsSeek("B0C"))
				cTabB0C := alltrim(SX2->(X2_ARQUIVO))
			EndIf
			If SX2->(MsSeek("BCI"))
				cTabBCI := alltrim(SX2->(X2_ARQUIVO))
			EndIf
			cProc   := "CREATE PROCEDURE "+cPLNUMPEG+" ( "+CRLF 
			cProc   += "@IN_FILIAL Char( "+alltrim(str(TamSx3("BCI_FILIAL")[1]))+" ) , "+CRLF 
			cProc   += "@IN_OPERADORA Char( "+alltrim(str(TamSx3("BCI_CODOPE")[1]))+" ) , "+CRLF 
			cProc   += "@IN_CODLDP Char( "+alltrim(str(TamSx3("BCI_CODLDP")[1]))+" ) , "+CRLF 
			cProc   += "@OUT_RETORNO Char( "+alltrim(str(TamSx3("BCI_CODPEG")[1]))+" ) OUTPUT ) AS "+CRLF 
		    
		    cProc   += "DECLARE @CULTIMO Char( "+alltrim(str(TamSx3("BCI_CODPEG")[1]))+" ) "+CRLF 
			cProc   += "DECLARE @CPROXIMO Char( "+alltrim(str(TamSx3("BCI_CODPEG")[1]))+" ) "+CRLF 
			cProc   += "DECLARE @CPROPROXIMO Char( "+alltrim(str(TamSx3("BCI_CODPEG")[1]))+" ) "+CRLF 
	 		cProc   += "DECLARE @NR_E_C_N_O INTEGER "+CRLF 
		  	cProc   += "DECLARE @CCODPEG CHAR("+alltrim(str(TamSx3("BCI_CODPEG")[1]))+") "+CRLF 
	
			cProc   += "BEGIN "+CRLF 
			cProc   += "	SELECT @CULTIMO = B0C_ULTIMO, @CPROXIMO = B0C_PROXIM   FROM "+cTabB0C+"  WHERE "+CRLF 
			cProc   += "		B0C_FILIAL = @IN_FILIAL AND "+CRLF 
			cProc   += "		B0C_OPEMOV = @IN_OPERADORA AND "+CRLF 
			cProc   += "		B0C_CODLDP = @IN_CODLDP AND "+CRLF 
			cProc   += "		D_E_L_E_T_ = ' ' "+CRLF 
						
			cProc   += "	IF @CULTIMO IS NULL "+CRLF 
			cProc   += "		BEGIN "+CRLF                                                                                              
			cProc   += "			SELECT @NR_E_C_N_O = ISNULL(MAX(R_E_C_N_O_),0) FROM "+cTabB0C+" "+CRLF
			cProc   += "			SELECT @NR_E_C_N_O = @NR_E_C_N_O + 1 "+CRLF
			cProc   += CRLF
			cProc   += "			INSERT INTO "+cTabB0C+" (B0C_FILIAL,B0C_OPEMOV,B0C_CODLDP,B0C_ULTIMO,B0C_PROXIM,R_E_C_N_O_) "+CRLF 
			cProc   += "				VALUES (@IN_FILIAL,@IN_OPERADORA,@IN_CODLDP,'00000001','00000002',@NR_E_C_N_O) "+CRLF 
					
			cProc   += "          	SELECT @CCODPEG = ISNULL(MAX(BCI_CODPEG),'00000000') FROM "+cTabBCI+" WHERE "+CRLF 
			cProc   += "				BCI_FILIAL = @IN_FILIAL AND "+CRLF 
			cProc   += "				BCI_CODOPE = @IN_OPERADORA AND "+CRLF 
			cProc   += "				BCI_CODLDP = @IN_CODLDP AND "+CRLF 
			cProc   += "				D_E_L_E_T_ = ' ' "+CRLF 
									
			cProc   += "			IF  (@CCODPEG = '00000000')"+CRLF 
			cProc   += "				BEGIN "+CRLF 
			cProc   += "					EXEC " +cMSSTRZERO+ " 1,"+alltrim(str(TamSx3("BCI_CODPEG")[1]))+", @OUT_RETORNO OUTPUT  " +CRLF 			
			cProc   += "				END "+CRLF 
			cProc   += "			ELSE   "+CRLF 
			cProc   += "				BEGIN "+CRLF 
			cProc   += "					EXEC " +cMSSOMA1+ " @CCODPEG,'0', @CULTIMO OUTPUT  " +CRLF 
			cProc   += "					EXEC " +cMSSOMA1+ " @CULTIMO,'0', @CPROXIMO OUTPUT  "+CRLF 
			cProc   += "					UPDATE "+cTabB0C+" SET B0C_ULTIMO = @CULTIMO , B0C_PROXIM = @CPROXIMO WHERE R_E_C_N_O_ = @NR_E_C_N_O "+CRLF 
			cProc   += "					SELECT @OUT_RETORNO = @CULTIMO"
			cProc   += "				END "+CRLF 
			cProc   += "		END "+CRLF 
			cProc   += "	ELSE "+CRLF 
			cProc   += "		BEGIN "+CRLF 
					
			cProc   += "			SELECT @CPROXIMO = B0C_PROXIM FROM "+cTabB0C+" B0C WHERE " +CRLF 
			cProc   += "				B0C_FILIAL = @IN_FILIAL AND "+CRLF 
			cProc   += "				B0C_OPEMOV = @IN_OPERADORA AND " +CRLF 
			cProc   += "				B0C_CODLDP = @IN_CODLDP AND " +CRLF 
			cProc   += "				D_E_L_E_T_ = ' ' "   +CRLF 
	
			cProc   += "			EXEC " +cMSSOMA1+ " @CPROXIMO,'0', @CPROPROXIMO OUTPUT  " +CRLF 
					
			cProc   += "			UPDATE  "+cTabB0C+" SET "+CRLF 
			cProc   += "				B0C_ULTIMO  = @CPROXIMO , "+CRLF 
			cProc   += "				B0C_PROXIM  = @CPROPROXIMO   " +CRLF 
			cProc   += "			WHERE "+CRLF 
			cProc   += "				B0C_FILIAL = @IN_FILIAL AND "+CRLF 
			cProc   += "				B0C_OPEMOV = @IN_OPERADORA AND "+CRLF 
			cProc   += "				B0C_CODLDP = @IN_CODLDP AND "+CRLF 
			cProc   += "				D_E_L_E_T_ = ' ' "+CRLF 
									
			cProc   += "			SELECT @OUT_RETORNO = @CPROXIMO "+CRLF 
			cProc   += "		END "    +CRLF 
			cProc   += "		COMMIT "    +CRLF 
			cProc   += "END " +CRLF 
				
			cProc   := MsParse(cProc,alltrim(TcGetDB()))
			TCSQLEXEC(cProc)				
		Endif
		
	 	aResult := TCSPEXEC(xProcedures(SubStr(cPLNUMPEG,1,Len(cPLNUMPEG)-3)),xFilial("B0C"),cCodOpe,cCodLDP)
		If valtype(aResult) == 'U' .or. Len(aResult) == 0
			Conout(TCSQLERROR())//se entrar aqui vai gerar autorizacoes do tipo 0176.0000.em_branco!!! 
		Else
			nRet := aResult[1]
		Endif
		
		PLSFechaSem(nHP,"P090PROCEDURE.SMF")
		  
	Endif	
endIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...                                                         
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(nRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA175PRO ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o proximo codigo disponivel                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA175PRO(cCodOpe)
LOCAL nRet    := 0
LOCAL nOrdBCJ := BCJ->(IndexOrd())
LOCAL nTam    := Len(BCJ->BCJ_TIPSER)
LOCAL nReg    := BCJ->(Recno())

BCJ->(DbSetOrder(1))
BCJ->(MsSeek(xFilial("BCJ")+cCodOpe+Replicate("9",nTam),.T.))
BCJ->(DbSkip(-1))
                                                           
If BCJ->(BCJ_FILIAL+BCJ_CODOPE) <> xFilial("BCJ")+cCodOpe
   nRet := StrZero(1,nTam)
Else
   nRet := StrZero(Val(BCJ->BCJ_TIPSER)+1,nTam)
Endif

BCJ->(DbSetOrder(nOrdBCJ))
BCJ->(DbGoTo(nReg))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...                                                         
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(nRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA175FAS ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Trata a mudanca de fase...                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSA175FAS(cAlias,nReg,nOpc,cnil,lHelp,aFiltro,lAutori,nTotEventos,aThreads,nCont,cNameUser,aPLS475)
LOCAL cFase   		:= &(cAlias+"->"+cAlias+"_FASE")
LOCAL cSituac 		:= &(cAlias+"->"+cAlias+"_SITUAC")         
LOCAL aInfRed		:= {}
Local lRcMF			:= GetNewPar("MV_PLSRCMF",.F.) //Se Redutor de Custo deve ser aplicado na MF
Local lNLocDig		:= .T.
LOCAL lGloMan	:= GetNewPar("MV_PLSCGMA",.F.)
LOCAL aDadc := {}
LOCAL aIglo := {}

DEFAULT nCont       := 0
DEFAULT nTotEventos := 0
DEFAULT cNameUser   := ""
DEFAULT lHelp   	:= .T.
DEFAULT lAutori 	:= .F.
DEFAULT aFiltro 	:= {}
DEFAULT aThreads    := {}                              
DEFAULT aPLS475     := {.F.,"",""}

If PLVLDBLQCO(dDataBase, {"PLS005"}, lHelp) //se a data do sistema esta no periodo bloqueado pela contabilidade, não pode executar a ação
	
	If (PLSBCIxBXX())
		return
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Verifica se e o operador de gerenciamento
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ 
	if !PLSVEROPE()
		return
	endIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Posiciona no tipo de guia...                                             
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BCL->(DbSetOrder(1))
	BCL->(MsSeek(xFilial("BCL")+BCI->(BCI_CODOPE+BCI_TIPGUI)))
	
	If cFase $ "3" 
		Pl175VerGui(BCL->BCL_ALIAS, &(cAlias+"->"+cAlias+"_CODOPE"),&(cAlias+"->"+cAlias+"_CODLDP"),&(cAlias+"->"+cAlias+"_CODPEG"),@cFase) // verifica se mesmo a Peg esteja pronta se há guias em digitaçõa no momento da mudançã de fase 	
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Veririfica se registro a valida para mudanca de fase...                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! ( ( cFase $ "1" ) .And. ( cSituac $ "1,3" ) )    
	   If lHelp
	      Help("",1,"PLSA175FAS")
	   Endif   
	   Return
	Endif
	
	If BCL->(FieldPos("BCL_MUDFAS")) > 0 .and. BCL->BCL_MUDFAS == '0'
		If lHelp
	 		MsgStop('Mudança de fase bloqueada para este tipo de guia.')
	    Endif   
	   Return
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Confirma a mudanca de fase...                                            
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If lHelp
	   If !MsgYesNo(STR0015) //"Confirma a Mudanca de Fase"
	      Return
	   Endif   
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Se for alteracao habilita botao mudanca de fase...                       
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	aRet := PLSXMUDFAS(BCL->BCL_ALIAS,"2",BCL->BCL_CODOPE,BCL->BCL_TIPGUI,date(),lAutori,nil,nil,nil,lHelp,nil,aFiltro,.T.,nil,nil,nil,nil,nTotEventos,aThreads,nCont,cNameUser,,aPLS475)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Mudo o status da PEG                                                     
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	IF nReg<>0
		PLSM190Pro(,,,,,,,,,,,.F.,.T.,nReg)
		If lGloMan
			aDadc := {}
			aIglo := {}
			aDadc := PLSA500CRI(&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODEMP"), &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODLDP"), &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODPEG"),'',&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_ORIMOV"), , , , aDadC, lGloMan)
			For nCont := 1 To Len(aDadc)
				BDX->(DbGoTo(aDadc[nCont,36]))
				IF BDX->(Deleted())           //se o registro está deletado
					BDX->(RecLock("BDX",.F.))
					BDX->(DbRecall())                //restaura os registro removidos
					BDX->BDX_REGREC := ""
					BDX->(MsUnLock())
				EndIf
				aadd( aIglo, {BDX->BDX_SEQUEN, BDX->BDX_VLRPAG, BDX->BDX_VLRGLO, "0", 0, 0, BDX->BDX_ACAO, "1", 0, BDX->BDX_TIPREG,BDX->BDX_NUMERO} )
			Next nCont
			PLSXMUDFAS(BCL->BCL_ALIAS,"3","",BCL->BCL_TIPGUI,ctod(""),.F.,"3",nil,nil,.T.,aIglo,nil,nil,nil,nil)
		EndIf
	Endif	
		
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...                                                         
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA175Leg ³ Autor ³ Eduardo Motta     ³ Data ³ 13.12.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Legenda                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA175Leg()
BrwLegenda(cCadastro,STR0011,aCdCores) //"Legenda"
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSQINSQL  ³ Autor ³                   ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transforma selecoes por virgula em IN para SQL/ORACLE      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSQINSQL(cAliasPri,cTipPre)
LOCAL cRet := ""                
LOCAL nFor
LOCAL cPrest := ""

For nFor := 1 To Len(cTipPre)
    cPrest += "'"+Subs(cTipPre,nFor,3)+"',"
    nFor := nFor + 3
Next                                      
If Len(cPrest) > 0
   cPrest := Subs(cPrest,1,Len(cPrest)-1)
Endif

cRet := cAliasPri+"_TIPPRE IN ("+cPrest+") AND "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...                                                         
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(cRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA175RGR ³ Autor ³ Tulio Cesar       ³ Data ³ 20.12.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Reprocessamento generico (retorno de fase ou revalorizacao)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSA175RGR(cAlias,nReg,nOpc,cNil,lMsg,aFiltro,nTotEventos,aThreads,nCont,cOriMov,cNameUsr,cTipo,nDifUs,nVlrDifUs,aPLS475)
LOCAL cAliasPri	 	:= ""            
LOCAL cCodOpe   	:= BCI->BCI_CODOPE
LOCAL cCodLDP   	:= BCI->BCI_CODLDP
LOCAL cCodPEG   	:= BCI->BCI_CODPEG
LOCAL nRecBCL   	:= BCL->(Recno())
LOCAL nOrdBCL   	:= BCL->(IndexOrd())
LOCAL nRecBQC   	:= BQC->(Recno())
LOCAL nOrdBQC   	:= BQC->(IndexOrd())
LOCAL nRecBG9   	:= BG9->(Recno())
LOCAL nOrdBG9   	:= BG9->(IndexOrd())
LOCAL nRecBA3   	:= BA3->(Recno())
LOCAL nOrdBA3   	:= BA3->(IndexOrd())
LOCAL bRest     	:= {|| BCL->(DbGoTo(nRecBCL)), BCL->(DbSetOrder(nOrdBCL)), BQC->(DbGoTo(nRecBQC)), BQC->(DbSetOrder(nOrdBQC)), BG9->(DbGoTo(nRecBG9)), BG9->(DbSetOrder(nOrdBG9)), BA3->(DbGoTo(nRecBA3)), BA3->(DbSetOrder(nOrdBA3)) }
LOCAL lReval    	:= .F.
LOCAL cCodEmp   	:= ""
LOCAL cConEmp		:= ""
LOCAL cVerCon		:= ""
LOCAL cSubCon		:= ""
LOCAL cVerSub		:= ""
LOCAL cMatric		:= ""
LOCAL lEof      	:= .F.
LOCAL cSQL      	:= ""
LOCAL lField    	:= .f.
LOCAL cNameBAU  	:= BAU->(RetSQLName("BAU"))
LOCAL cFilBAU   	:= BAU->(xFilial("BAU"))
LOCAL cChaveGui 	:= ""
LOCAL lProcOK   	:= .f.
LOCAl cChaveP		:= ""
LOCAL lExtGRC		:= .F.
LOCAL cMsg			:= ""
//PRIVATE aRotina   := MenuDef()

DEFAULT nTotEventos := 0
DEFAULT nCont       := 0                                                                  
DEFAULT nDifUs    	:= 0
DEFAULT nVlrDifUs 	:= 0
DEFAULT cOriMov 	:= BCL->BCL_CDORIT
DEFAULT cNameUsr 	:= ""
DEFAULT cTipo    	:= ""
DEFAULT lMsg    	:= .t.
DEFAULT aFiltro 	:= {}
DEFAULT aThreads    := {}                              
DEFAULT aPLS475   	:= {.F.,"",""}

If PLVLDBLQCO(dDataBase, {"PLS005"}, lMsg) //se a data do sistema esta no periodo bloqueado pela contabilidade, não pode executar a ação

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Verifica se e o operador de gerenciamento
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ 
	if !PLSVEROPE()
		return
	endIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ 1-Retorno de Fase,2-Revalorizacao Pagto,3-Revalorizacao Cobranca,4-Revalorizacao Pagto e Cobranca
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ 
	if empty(cTipo)
	   if PLSRETROT(nOpc) == K_RetFas
	          cTipo := "1"
	   elseIf PLSRETROT(nOpc) == K_RevPag
	          cTipo := "2"
	   elseIf PLSRETROT(nOpc) == K_RevCob
	          cTipo := "3"
	   elseIf PLSRETROT(nOpc) == K_RevCP .or. PLSRETROT(nOpc) == K_RetCP
	          cTipo := "4"
	   endif       
	endIf 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Guia de Reembolso nao permite retorno de fase... 			             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BCI->BCI_TIPGUI =='04' .And. BCI->BCI_FASE <>'4'
		If lMsg 
			Help( ,, 'HELP',,"Nao é permitido retorno de fase de Guia de Reembolso!", 1, 0)
			Return	   
		Endif      
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Veririfica se registro a valida para mudanca de fase...                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTipo $ "1,2,4" .And. BCI->BCI_FASE == "4" 
	   If lMsg 
	      Help("",1,"PLSA175FAS")
	   Endif   
	   Return
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Confirma a mudanca de fase...                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lMsg
	   If     cTipo == "1"
	          If ! MsgYesNo(STR0016) //"Confirma o Retorno de Fase"
	             Return
	          Endif   
	   ElseIf cTipo == "2"   
	          If ! MsgYesNo(STR0017) //"Confirma a Revalorizacao de Pagamento desta PEG?"
	             Return
	          Endif   
	   ElseIf cTipo == "3"   
	          If ! MsgYesNo(STR0025) //"Confirma a Revalorizacao de Cobranca desta PEG?"
	             Return
	          Endif   
	   ElseIf cTipo == "4"   
	          If ! MsgYesNo(STR0027) //"Confirma a Revalorizacao de Cobranca e Pagamento desta PEG?"
	             Return
	          Endif                 
	   Endif       
	Endif   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca o alias principal do tipo de guia do PEG atual...                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BCL->(DbSetOrder(1))            
	BCL->(DbGotop())
	If ! BCL->(DbSeek(xFilial("BCL")+BCI->(BCI_CODOPE+BCI_TIPGUI)))
	   If lMSg
	      Help("",1,"PLSA498BCL")
	   Endif   
	   Eval( bRest)
	   Return
	Endif    
	
	cOriMov 	:= BCL->BCL_CDORIT
	cAliasPri 	:= BCL->BCL_ALIAS
	lField    	:= &(cAliasPri)->(FieldPos(cAliasPri+"_STAFAT")) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Navega por todos os itens do PEG...                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSQL := "SELECT "+RetSqlName(cAliasPri)+".R_E_C_N_O_ AS REG, "+cAliasPri+"_QTDEVE QTDEVE FROM "+RetSqlName(cAliasPri)+","+cNameBAU+" WHERE "
	cSQL += cAliasPri+"_FILIAL = '"+xFilial(cAliasPri)+"' AND "
	cSQL += cAliasPri+"_CODOPE = '"+cCodOpe+"' AND "
	cSQL += cAliasPri+"_CODLDP = '"+cCodLDP+"' AND "
	cSQL += cAliasPri+"_CODPEG = '"+cCodPeg+"' AND "  
//	cSQL += cAliasPri+"_ORIMOV = '"+cOriMov+"' AND "    Regra retirada devido não ser mais necessária e causar erro com guias do digitação offline
	cSQL += cAliasPri+"_SITUAC = '1' AND "   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica data de/ate do evento caso a rotina seja chamada pelo PLSA475   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ValType(aPLS475) == "A" .and. aPLS475[1]
	    cSQL += cAliasPri+"_DATPRO >= '"+DtoS(aPLS475[2])+"' AND " + cAliasPri+"_DATPRO <= '"+DtoS(aPLS475[3])+"' AND "
	EndIf             
	
	If     cTipo == "1" //Retorno de Fase
	       cSQL += "( "+cAliasPri+"_FASE = '3' OR "+cAliasPri+"_FASE = '2' ) AND "  
	       If &(cAliasPri)->(FieldPos(cAliasPri+"_SEQEST")) > 0
	          cSQL += "( "+cAliasPri+"_SEQEST = '"+SPACE(LEN(&(cAliasPRI+"->"+cAliasPRI+"_SEQEST")))+"' ) AND "
	       Endif   
	ElseIf cTipo == "2" //Revalorizacao de Pagto
	       cSQL += cAliasPri+"_FASE = '3' AND "
	ElseIf cTipo == "3" //Revalorizacao de Cobranca
	       cSQL += "( "+cAliasPri+"_FASE = '3' OR "+cAliasPri+"_FASE = '4' ) AND "
	ElseIf cTipo == "4" //Revalorizacao de Pagto e Cobranca                       
	       cSQL += "( "+cAliasPri+"_FASE = '3' OR "+cAliasPri+"_FASE = '4' ) AND "
	Endif   
	
	If Len(aFiltro) >=2
	   cSQL += "( "+cAliasPri+"_CODOPE >= '"+aFiltro[1]+"' AND "+cAliasPri+"_CODOPE <= '"+aFiltro[2]+"' ) AND "
	Endif   
	
	If Len(aFiltro) >=4
	   cSQL += "( "+cAliasPri+"_CODEMP >= '"+aFiltro[3]+"' AND "+cAliasPri+"_CODEMP <= '"+aFiltro[4]+"' ) AND "
	Endif   
	
	If Len(aFiltro) >=6
	   cSQL += "( "+cAliasPri+"_CONEMP >= '"+aFiltro[5]+"' AND "+cAliasPri+"_CONEMP <= '"+aFiltro[6]+"' ) AND "
	Endif   
	
	If Len(aFiltro) >=8
	   cSQL += "( "+cAliasPri+"_SUBCON >= '"+aFiltro[7]+"' AND "+cAliasPri+"_SUBCON <= '"+aFiltro[8]+"' ) AND "
	Endif   
	
	If Len(aFiltro) >=14
	   cSQL += "( "+cAliasPri+"_LOCAL >= '"+aFiltro[13]+"' AND "+cAliasPri+"_LOCAL <= '"+aFiltro[14]+"' ) AND "
	Endif   
	
	If Len(aFiltro) >= 15 .And. ! Empty(Alltrim(aFiltro[15]))
	   cSQL += PLSQINSQL(cAliasPri,Alltrim(aFiltro[15]))
	Endif   
	
	If cTipo == "1" .And. &(cAliasPri)->(FieldPos(cAliasPri+"_PODRFS")) > 0
	   cSQL += cAliasPri+"_PODRFS <> '0' AND "  
	Endif                                                
	
	If Len(aFiltro) >= 16 .And. aFiltro[16] == 2
	   cSQL += cAliasPri+"_VLRPAG = 0 AND "
	Endif
	
	If cTipo <> "2" .and. lField  .and. &(cAliasPri+"->"+cAliasPri+"_FASE")="4"                                 
	   cSQL += cAliasPri+"_STAFAT <> '0' AND "  
	Endif
	
	If &(cAliasPri)->(FieldPos(cAliasPri+"_SEQNFS")) > 0
		If Len(aFiltro) >=20 .and. !Empty(aFiltro[20])	.and. (alltrim(aFiltro[19]+aFiltro[20]) <> Replicate("Z",10))//se for branco a ZZZ eu nem entro aqui	   
		   //primeiro caso - NFSS no cabecalho
		   cSQL += "(( "+cAliasPri+"_SEQNFS >= '"+aFiltro[19]+"' AND "+cAliasPri+"_SEQNFS <= '"+aFiltro[20]+"' ) OR "
		   //se existe alguma NFSS no BD7
		   cSQL += "( EXISTS (SELECT '*' FROM "+RetSQLName("BD7")+" WHERE "
		   cSQL += " BD7_FILIAL = "+cAliasPri+"_FILIAL AND " 
		   cSQL += " BD7_CODOPE = "+cAliasPri+"_CODOPE AND "
		   cSQL += " BD7_CODLDP = "+cAliasPri+"_CODLDP AND "
		   cSQL += " BD7_CODPEG = "+cAliasPri+"_CODPEG AND "  
		   cSQL += " BD7_ORIMOV = "+cAliasPri+"_ORIMOV AND "    
		   cSQL += " BD7_SITUAC = '1' AND "
		   cSQL += " BD7_SEQNFS >= '"+aFiltro[19]+"' AND BD7_SEQNFS <= '"+aFiltro[20]+"' AND "
		   cSQL += RetSqlName("BD7")+".D_E_L_E_T_ = ' '
		   cSQL += " ) ) ) AND "	
		Endif   
	Endif
	
	cSQL += RetSqlName(cAliasPri)+".D_E_L_E_T_ = ' ' AND "
	
	cSQL += "BAU_FILIAL = '"+cFilBAU+"' AND "
	cSQL += "BAU_CODIGO = "+cAliasPri+"_CODRDA AND "
	If Len(aFiltro) >=17 .And. BAU->(FieldPos("BAU_GRPPAG")) > 0
	   cSQL += "( BAU_GRPPAG >= '"+aFiltro[17]+"' AND BAU_GRPPAG <= '"+aFiltro[18]+"' ) AND "       
	Endif   
	
	cSQL += cNameBAU+".D_E_L_E_T_ = ' '"
	cSQL += "ORDER BY "
	DbSelectArea(cAliasPri)
	DbSetOrder(1)
	cSQL += StrTran(Eval({ || IndexKey() }),"+",",")
	
	PLSQuery(cSQL,"TrbRetFas")
	
	If TrbRetFas->(Eof())
	   lEof := .T.     
	Endif
	
		//Verifico se existe guia com Redução e aviso o usuário
		cChaveP := &(cAliasPri+"->("+cAliasPri+"_CODOPE+"+cAliasPri+"_CODLDP+"+cAliasPri+"_CODPEG+"+cAliasPri+"_NUMERO)")
	
		If (PLSVRDRPY(cChaveP,"1",IsInCallStack('PLSA175RGR')) .AND. cTipo $ '2,4')
			cMsg := STR0033 + CRLF
			cMsg += STR0034  
			cMsg += STR0035 + CRLF
			cMsg += STR0036
			IF !(MsgYesNo(cMsg))//Atenção! Nesta guia tem procedimentos que estão com Redução de Custo. Ao revalorar, voltarão aos valores padrões e será necessário reaplicar a Redução de Custos. Deseja Continuar?"))
	  			lExtGRC := .T.
	  			lProcOK := .F.
	  		ENDIF	
		ENDIF	
	
	
	
	While ! TrbRetFas->(Eof()) .AND. !lExtGRC
	
	      
	      DbSelectArea(cAliasPri)
	      (cAliasPri)->(DbGoTo(TrbRetFas->REG))
	      cChaveGui  := &(cAliasPri+"->("+cAliasPri+"_CODOPE+"+cAliasPri+"_CODLDP+"+cAliasPri+"_CODPEG+"+cAliasPri+"_NUMERO+"+cAliasPri+"_ORIMOV)")
	      
	      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	      //³ Ponto de entrada p bypassar uma nota com base em regra especifica        ³
	      //³ no processo de mudar a peg de uma PEG/Lote de Pegs                       ³
	      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	      If cTipo == "1"
	         If ExistBlock("PLS175RF")
	            If ! ExecBlock("PLS175RF",.F.,.F.,{cAliasPri,cNameUsr})
	               If Len(aThreads) > 0 .And. nCont > 0 .And. nTotEventos > 0
	                  PLSATUVGL(aThreads,nCont,nTotEventos,"2",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"PLS175RF",cAliasPri,cChaveGui)
	               Endif   
	
	               DbSelectArea("TrbRetFas")
	               TrbRetFas->(DbSkip())
	               Loop
	            Endif
	         Endif   
	      Endif
	      lReval := .T.
	
	      DbSelectArea(cAliasPri)
	      cCodEmp := &(cAliasPri+"_CODEMP")
	      cConEmp := &(cAliasPri+"_CONEMP")
	      cVerCon := &(cAliasPri+"_VERCON")
	      cSubCon := &(cAliasPri+"_SUBCON")
	      cVerSub := &(cAliasPri+"_VERSUB")
	      cMatric := &(cAliasPri+"_MATRIC")
	
	      If Len(aFiltro) >= 9
	         BG9->(DbSetOrder(1))
	         If BG9->(DbSeek(xFilial("BG9")+cCodOpe+cCodEmp))
	            If BG9->BG9_TIPO == "2"
	               BQC->(DbSetOrder(1))
	               If BQC->(DbSeek(xFilial("BQC")+cCodOpe+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub))
	                  lReval := BQC->BQC_GRPCOB >= aFiltro[9] .And. BQC->BQC_GRPCOB <= aFiltro[10]
	               Endif                             
	            Else
	               BA3->(DbSetOrder(1))
	               If BA3->(DbSeek(xFilial("BA3")+cCodOpe+cCodEmp+cMatric))
	                  lReval := BA3->BA3_GRPCOB >= aFiltro[9] .And. BA3->BA3_GRPCOB <= aFiltro[10]                       
	               Endif
	            Endif                                
	         Endif
	      Endif
	              
	      If ! lField  .And. PLSVERCCBG(&(cAliasPri+"->"+cAliasPri+"_OPEUSR")+&(cAliasPri+"->"+cAliasPri+"_CODEMP")+&(cAliasPri+"->"+cAliasPri+"_MATRIC")+;
	                         &(cAliasPri+"->"+cAliasPri+"_TIPREG"),&(cAliasPri+"->"+cAliasPri+"_ANOPAG"),&(cAliasPri+"->"+cAliasPri+"_MESPAG"),&(cAliasPri+"->"+cAliasPri+"_SEQPF"))
	         If Len(aThreads) > 0 .And. nCont > 0 .And. nTotEventos > 0
	            PLSATUVGL(aThreads,nCont,nTotEventos,"2",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"COBRANÇA",cAliasPri,cChaveGui)
	         Endif           
	         DbSelectArea("TrbRetFas")
	         TrbRetFas->(DbSkip())
	         Loop
	      Endif
	
	      If lReval 
	
	         DbSelectArea(cAliasPri)
	         (cAliasPri)->(DbGoTo(TrbRetFas->REG))
	
	         If     cTipo == "1" //Retorno de Fase
	                lProcOK := PLSA500RFS(cAliasPri,Recno(),0,nil,.T.)            
	         ElseIf cTipo == "2" //Revalorizacao de Pagto
	               lProcOK := PLSA500RPG(cAliasPri,Recno(),0,nil,.F.,nDifUs,nVlrDifUs)               
	         ElseIf cTipo == "3" .And. ! PLSVERCCBG(&(cAliasPri+"->"+cAliasPri+"_OPEUSR")+&(cAliasPri+"->"+cAliasPri+"_CODEMP")+&(cAliasPri+"->"+cAliasPri+"_MATRIC")+;
	                                     &(cAliasPri+"->"+cAliasPri+"_TIPREG"),&(cAliasPri+"->"+cAliasPri+"_ANOPAG"),&(cAliasPri+"->"+cAliasPri+"_MESPAG"),;
	                                     &(cAliasPri+"->"+cAliasPri+"_SEQPF")) //Revalorização de Cobranca
	                lProcOK := PLSA500RCB(cAliasPri,Recno(),0,nil,.F.)            
	         ElseIf cTipo == "4" .And. ! PLSVERCCBG(&(cAliasPri+"->"+cAliasPri+"_OPEUSR")+&(cAliasPri+"->"+cAliasPri+"_CODEMP")+&(cAliasPri+"->"+cAliasPri+"_MATRIC")+;
	                                     &(cAliasPri+"->"+cAliasPri+"_TIPREG"),&(cAliasPri+"->"+cAliasPri+"_ANOPAG"),&(cAliasPri+"->"+cAliasPri+"_MESPAG"),;
	                                     &(cAliasPri+"->"+cAliasPri+"_SEQPF")) //Revalorização de Cobranca
	                lProcOK := PLSA500RCP(cAliasPri,Recno(),0,NIL,.F.)            
	         Endif
	
	         DbSelectArea(cAliasPri)
	         (cAliasPri)->(DbGoTo(TrbRetFas->REG))
	
	         If     ( Type("lProcOK") == "L" .And. lProcOK ) .Or. ( Type("lProcOK") == "U" )
	                If Len(aThreads) > 0 .And. nCont > 0 .And. nTotEventos > 0
	                  PLSATUVGL(aThreads,nCont,nTotEventos,"1",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"PLS175 ["+cTipo+"]",cAliasPri,cChaveGui)
	                Endif   
	         ElseIf ( Type("lProcOK") == "L" .And. ! lProcOK )
	                If Len(aThreads) > 0 .And. nCont > 0 .And. nTotEventos > 0
	                   PLSATUVGL(aThreads,nCont,nTotEventos,"2",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"PLS500 ["+cTipo+"]",cAliasPri,cChaveGui)
	                Endif   
	         Endif
	      Else
	         If Len(aThreads) > 0 .And. nCont > 0 .And. nTotEventos > 0
	            PLSATUVGL(aThreads,nCont,nTotEventos,"2",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"COBRANÇA",cAliasPri,cChaveGui)
	         Endif           
	      Endif    
	
	DbSelectArea("TrbRetFas")
	TrbRetFas->(DbSkip())
	Enddo
	TrbRetFas->(DbCloseArea())   
	DbSelectArea("BA1")
	
	Eval(bRest)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Mudo o status da PEG                                                     
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	if nReg<>0
		PLSM190Pro(,,,,,,,,,,,.F.,.T.,nReg)
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Fim da Rotina...                                                         
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ      
	
		If (cTipo == "2" .AND. !lProcOk)  
			MsgInfo("Revalorização de Pagto Interrompida.")	
		ElseIf (cTipo == "4" .AND. !lProcOk)
			MsgInfo("Revalorização de Pagto e Cobrança Interrompida.")	
		ElseIf cTipo == "1" //Revalorizacao de Pagto
			MsgInfo("Retorno de Fase concluida.")
	ElseIf cTipo == "2" //Revalorizacao de Pagto
			MsgInfo("Revalorizacao de Pagto concluida.")
	ElseIf cTipo == "3" //Revalorizacao de Cobranca    
		    MsgInfo("Revalorizacao de Cobranca concluida.")
	ElseIf cTipo == "4" //Revalorizacao de Pagto e Cobranca
		MsgInfo("Revalorizacao de Pagto e Cobranca concluida.")                       
	Endif	
	
EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcoes   ³ PLSA175RFS,PLSA175RPG,PLSA175RCB e PLSA175RCP              ³±±
±±³Objetivo  ³ As funcoes abaixo foram substituidas por uma funcao unica  ³±±
±±³          ³ chamada PLSA175RGR com um parametro de indicacao de        ³±±
±±³          ³ processo. caso alguma customizacao em campo chame alguma   ³±±
±±³          ³ funcao abaixo sera exibido uma mensagem orientando consu   ³±±
±±³          ³ o dem da funcao PLSA175RGR                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA175RFS()
MsgStop(STR0029+"PLSA175RFS"+STR0030+"PLSA175RGR"+Chr(13)+;
        STR0031)
Return
Function PLSA175RPG()
MsgStop(STR0029+"PLSA175RPG"+STR0030+"PLSA175RGR"+Chr(13)+;
        STR0031)
Return

Function PLSA175RCB()
MsgStop(STR0029+"PLSA175RCB"+STR0030+"PLSA175RGR"+Chr(13)+;
        STR0031)
Return

Function PLSA175RCP()
MsgStop(STR0029+"PLSA175RCP"+STR0030+"PLSA175RGR"+Chr(13)+;
        STR0031)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Darcio R. Sporl       ³ Data ³27/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
PRIVATE aRotina := {	{ STR0001	,'PLSA498PES'  , 0 , K_Pesquisar  	, 0, .F.},; //'Pesquisar' //"Pesquisar"
						{ STR0002	,'PLSA175MOV'  , 0 , K_Visualizar 	, 0, Nil},; //'Visualizar' //"Visualizar"
						{ STR0003	,'PLSA175MOV'  , 0 , K_Incluir    	, 0, Nil},; //'Incluir' //"Incluir"
						{ STR0004	,'PLSA175MOV'  , 0 , K_Alterar    	, 0, Nil},; //'Alterar' //"Alterar"
						{ STR0005	,'PLSA175MOV'  , 0 , K_Excluir    	, 0, Nil},; //'Excluir' //"Excluir"
						{ STR0006	,'PLSA175FAS'  , 0 , K_Fase       	, 0, Nil},; //"Mudanca Fase"
						{ STR0007	,'PLSA175RGR'  , 0 , K_RetFas     	, 0, Nil},; //"Retorno Fase"
						{ STR0008	,'PLSA175RGR'  , 0 , K_RevPag		, 0, Nil},; //"Revalor. Pagto"
						{ STR0009	,'PLSA175RGR'  , 0 , K_RevCob		, 0, Nil},; //"Revalor. Cobr."
						{ STR0010	,'PLSA175RGR'  , 0 , K_RevCP		, 0, Nil},; //"Rev.Cobr./Pagto"
						{ "Gerenciar Peg",'PLSA498RES',0,0		 		,0,nil},;
						{ STR0011	,'PLSA175LEG'  , 0 , 0   			, 0, .F.} } //"Legenda"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...                                                         
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(aRotina)  
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSVDBCI  ³ Autor ³ Totvs			        ³ Data ³27/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida a Data de pagamento								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVDBCI()
LOCAL aArea     := GetArea()
LOCAL lRet 	 	:= .T.
LOCAL aRet      := {}

If !Empty(M->BCI_CODDAT)

	If M->BCI_CODDAT <> "000"

		aRet:= PLSXVLDCAL(M->BCI_DATREC,M->BCI_CODOPE,,,,,M->BCI_CODRDA,M->BCI_TIPGUI =="04")

		If Len(aRet) > 6 
			If Empty(aRet[6]) .And. Len(aRet[6]) == 0
				aRet[6] := StrZero( 0, TamSx3("BDT_CODDAT")[1] )
			EndIf
		 	If aRet[6] <> M->BCI_CODDAT
				MsgInfo("Codigo de Data de pagamento Invalido Ou deve selecionar Data especifica para RDA informada!")
				lRet:=.F.
			Else
				M->BCI_DATPAG := aRet[7]
			Endif

		Endif
	Endif
Endif
RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...                                                         
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return lRet 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSVDTRPEG ³ Autor ³ Microsiga          ³ Data ³ 02/02/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao Data Recebimento da PEG.				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVDTRPEG(dDatRec,cCodInt,cCodRda,cTipGuia)
LOCAL aArea        := GetArea()
LOCAL lRet         := .T.

LOCAL cCodDat      := If(BDT->(FieldPos("BDT_CODDAT")) > 0,StrZero( 0, TamSx3("BDT_CODDAT")[1] ),space(3))
LOCAL dDatPagto    := cTod("") 
LOCAL aDatPag      :={}
LOCAL lReembolso   := .F.
Default cCodInt    := PLSINTPAD()
Default dDatRec    := dDataBase
Default cCodRda    := ""
Default cTipGuia   := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica a data de recebimento aonde tem que ser menor que a database
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If ReadVar() == "M->BCI_DATREC" .And. !Empty(dDatRec) .And. dDatRec > dDataBase
	lRet:= .F.
	Help( ,, 'HELP',,"Data Recebimento maior que a data atual do sistema!", 1, 0)
	Return lRet
Endif

If !Empty(cTipGuia) .And. cTipGuia == "04"
	lReembolso := .T.
Endif

aDatPag  := PLSXVLDCAL(dDatRec,cCodInt,.T.,"","",NIL,cCodRda,lReembolso) 

If Len(aDatPag) > 6
	cCodDat   := IIf(Empty(aDatPag[6]),cCodDat,aDatPag[6])
	dDatPagto := aDatPag[7]
Endif

If readvar() $ "M->BCI_CODRDA,M->BCI_CGCRDA,M->BCI_DATREC"
	If !Empty(dDatRec)
		M->BCI_CODDAT := cCodDat
		M->BCI_DATPAG := dDatPagto
	Else
		M->BCI_CODDAT := ""
		M->BCI_DATPAG := ""
	Endif       
ElseIf readvar() == "M->B44_DATREC" 
	If !Empty(dDatRec)
		M->B44_CODDAT := cCodDat
		M->B44_DATPAG := dDatPagto
	Else
		M->B44_CODDAT := ""
		M->B44_DATPAG := ""
	Endif       	
Endif

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return lRet 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSVAlPAP  ³ Autor ³ Microsiga          ³ Data ³ 02/02/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao Campo Necessita Papel PEG - BCI_GUIPAP	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVAlPAP()
LOCAL aArea  := GetArea()
LOCAL cRda   := ""

If ReadVar() == "M->BCI_CGCRDA"
	BAU->(dBSetOrder(4))//BAU_FILIAL, BAU_CPFCGC
	If BAU->(MsSeek(xFilial("BAU")+M->BCI_CGCRDA))
		cRda:= BAU->BAU_CODIGO
	Endif	
Else
	cRda:= M->BCI_CODRDA
Endif 

If BCI->(FieldPos("BCI_GUIPAP")) > 0
	If PLSRETPAP(M->BCI_OPERDA, cRda, M->BCI_TIPGUI)
		M->BCI_GUIPAP :='1'
	Else
		M->BCI_GUIPAP :='0'
	Endif
EndIf

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...                                                         
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSVAlPAP  ³ Autor ³ Microsiga          ³ Data ³ 02/02/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao Campo Necessita Papel PEG - BCI_GUIPAP	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVCGRD(nTp)
LOCAL lRet := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Valida cgc
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Do Case
	Case nTp == 1
		If Empty(AllTrim(M->BCI_CGCRDA))                   
			M->BCI_CODRDA	:= Space(TamSx3("BCI_CODRDA")[1])
			lRet 		  	:= PLSVDTRPEG(M->BCI_DATREC,M->BCI_CODOPE,M->BCI_CODRDA,M->BCI_TIPGUI)
		Else	
			lRet 			:= ( CGC(M->BCI_CGCRDA) .And. ExistCpo("BAU",M->BCI_CGCRDA,4) ) .And. PLSVLDRDG(M->BCI_CGCRDA,.T.) .And. PLSVALPAP()
		EndIf       
	Case nTp == 2
		If Empty(AllTrim(M->BCI_CODRDA))                   
			M->BCI_CGCRDA	:= Space(TamSx3("BCI_CGCRDA")[1])
			lRet 		  	:= PLSVDTRPEG(M->BCI_DATREC,M->BCI_CODOPE,M->BCI_CODRDA,M->BCI_TIPGUI)
		Else	
			lRet 			:= ExistCpo("BAU",M->BCI_CODRDA,1) .And. PLSVLDRDG(M->BCI_CODRDA) .And. PLSVAlPAP()
		EndIf	
EndCase		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX3 ºAutor  ³PLS-Team            º Data ³ 01/08/2012  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta campos no tabela SX3.                            	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |PLSA175                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX3()
Local aArea 	:= GetArea()
Local cUsado 	:= '€€€€€€€€€€€€€€ '
Local cNaoUsado	:= '€€€€€€€€€€€€€€€'

dbSelectArea("SX3")
dbSetOrder(2)

If GetNewPar("MV_PLSDTPG",.F.)
	If SX3->(MsSeek("BCI_CODDAT")) .AND. SX3->X3_USADO <> cUsado
		SX3->(Reclock("SX3",.F.))
	   		SX3->X3_USADO 	:= cUsado
	   		SX3->X3_F3 		:= "PLSDPG"
		SX3->(MsUnlock())
	Endif
Else
	If SX3->(MsSeek("BCI_CODDAT")) .AND. SX3->X3_USADO <> cNaoUsado
		SX3->(Reclock("SX3",.F.))
	   		SX3->X3_USADO 	:= cNaoUsado
	   		SX3->X3_F3 		:= ""
		SX3->(MsUnlock())
	Endif 
	
	If SX3->(dbSeek("BCI_CODLDP")) 
			SX3->(RecLock("SX3",.F.))
			SX3->X3_VALID  := 'ExistCpo("BCG",M->BCI_CODLDP,1)'                                                             
		SX3->(MsUnlock())	
	EndIf 
EndIf

RestArea(aArea)

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSXB ºAutor  ³PLS-Team            º Data ³ 23/05/2012  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta no grupo consulta padrao.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |PLSA175                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSXB()

SXB->(dbSetORder(1))
If SXB->(MsSeek("PLSDPG"+"4"+"01"+"05")) .And. "'" $ SXB->XB_CONTEM
	SXB->(RecLock("SXB",.F.))
		SXB->XB_CONTEM := StrTran(SXB->XB_CONTEM,"'","")
	SXB->(MsUnlock())
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA175   ºAutor  ³Microsiga           º Data ³  03/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se altera o status da fatura de cobr. p/ 1-aberto  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pl175VerGui(cAlias,cCodOpe,cCodLdp,cCodPeg,cFase)
Local lret		:=.F.
Local lAlterBci	:=.F.

(cAlias)->( DbSetOrder(1) ) 
(cAlias)->( DbGotop() ) 

If (cAlias)->( DbSeek(xFilial(cAlias)+cCodOpe+cCodLdp+cCodPeg)) 
   While !(cAlias)->(Eof()) .And. (cAlias)->(&(cAlias+"_FILIAL")+&(cAlias+"_CODOPE")+&(cAlias+"_CODLDP")+&(cAlias+"_CODPEG")) == xFilial(cAlias)+cCodOpe+cCodLdp+cCodPeg
   		If &(cAlias+"->"+cAlias+"_FASE") ="1" .and. &(cAlias+"->"+cAlias+"_SITUAC")<>"2" 
	   		(cAlias)->(RecLock((cAlias),.F.))
	   		&(cAlias+"->"+cAlias+"_STAFAT"):="1"
			(cAlias)->(MsUnlock())
			lAlterBci:=.T.
   		Endif
		(cAlias)->( DbSkip() )   
   Enddo
Endif  

If lAlterBci
	BCI->(RecLock("BCI",.F.))
	BCI->BCI_FASE := "1" 
	If  BCI->( FieldPos("BCI_STTISS") ) > 0 .AND. BCI->BCI_STTISS < "2" 
	
		BCI->BCI_STTISS := "2"//Recebido
	EndIf
	cFase:="1"
	BCI->(MsUnlock())   
Endif	

Return(cFase)