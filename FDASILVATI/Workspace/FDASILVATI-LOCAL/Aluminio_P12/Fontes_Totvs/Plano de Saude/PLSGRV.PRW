#include "PLSMGER.CH"
#include "PROTHEUS.CH"

#define  ___cPLSLog "BA1|BTS"
#define  ___cPLSNLg "BX4|BA0|BIM|BIA|BIF|BIJ|BJA|BJS|BCN|BMP|BMB|BMC|BH0"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLUPTENC  ³ Autor ³ Tulio Cesar          ³ Data ³04.07.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina generica para atualizar enchoice                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLUPTENC(cAlias,nOpc,lLock,lForce)
LOCAL _nH		:= 0
LOCAL nInd		:= 0
Local nPos     	:= 0
LOCAL cCodOpe   := ""
LOCAL cMemoria  := ""
LOCAL cCampo    := ""
LOCAL cVarErro 	:= ""       
LOCAL cCampoFil	:= ""
LOCAL cOldArea 	:= Alias()         
LOCAL aStruc    := {}
LOCAL bVldOpeGrv:= { || .F. }
LOCAL lLogGrv	:= .F.
Local lLogGrvVld:= .T.

DEFAULT lLock 	:= .T.
DEFAULT lForce 	:= .F.

// quando o alias for BX4, pode ser que seja o primeiro usuario que esta sendo incluindo
// neste caso nao pode chamar a PLSINTPAD porque nao vai encontrar nenhuma operadora padrao 
If  cAlias $ ___cPLSNLg
    cCodOpe  := "    " 
Else
    cCodOpe  := PLSINTPAD()
Endif    

If nOpc == K_Alterar .And. !lForce .And. !PLSAltEnc(cAlias)
   Return
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa integridade dos parametros recebidos...                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cAlias) .Or. Empty(nOpc)
   MsgStop("Nao conformidade na passagem de parametro para PLUPTENC()"+CHR(13)+" Alias "+cAlias)
   Return                           
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre a area																 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAlias)
aStruc := DbStruct()
If ( nPos := Ascan(aStruc,{ |x|  At('_FILIAL',Upper(x[1]) ) >0 } ) ) > 0
	cCampoFil := aStruc[nPos,1]
Else
	conOut("Tabela ["+cAlias+"] sem o campo FILIAL, contacte o desenvolvimento.")
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for inclusao sempre lLock                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Incluir
   lLock := .T.
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a transacao...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Bloqueio o registro...                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLock .And. nOpc <> K_Excluir
   RecLock(cAlias,nOpc==K_Incluir)
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao for exclusao atualizo dados...                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If     nOpc == K_Incluir
       bVldOpeGrv := { || BIQ->BIQ_INCLUI == "1" }
ElseIf nOpc == K_Alterar   
       bVldOpeGrv := { || BIQ->BIQ_ALTERA == "1" }   
ElseIf nOpc == K_Excluir
       bVldOpeGrv := { || BIQ->BIQ_EXCLUS == "1" }   
Endif        

BIQ->(DbSetOrder(1))
lLogGrv := ( cAlias $ ___cPLSLog ) .Or. ( BIQ->(DbSeek(xFilial("BIQ")+cCodOpe+cAlias)) .And. Eval(bVldOpeGrv) )

If lLogGrv
   _nH  := PLSAbreSem("PLUPTENC.SMF")
   cSeq := PLBX1NEW()
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Log de Inclusao ou Alteracao...                                          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   BX1->(RecLock("BX1",.T.))
   BX1->BX1_FILIAL   := xFilial("BX1")
   BX1->BX1_SEQUEN   := cSeq
   BX1->BX1_ALIAS    := cAlias
   BX1->BX1_RECNO    := StrZero(Recno(),Len(BX1->BX1_RECNO))
   If     nOpc == K_Incluir
          BX1->BX1_TIPO     := "I"
   ElseIf nOpc == K_Alterar   
          BX1->BX1_TIPO     := "A"
   ElseIf nOpc == K_Excluir
          BX1->BX1_TIPO     := "E"
   Endif                                   
   BX1->BX1_USUARI   := Upper(PLRETOPE()) 
   BX1->BX1_DATA     := Date()
   BX1->BX1_HORA     := Time()
   BX1->BX1_ESTTRB   := GetComputerName()
   If BX1->(FieldPos("BX1_ROTINA")) > 0 
   	 	BX1->BX1_ROTINA := funname()
   endif
   BX1->(MsUnLock())        

   PLSFechaSem(_nH,"PLUPTENC.SMF")
Endif   

If nOpc <> K_Excluir
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Grava filial do sistema...                                               ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   &cCampoFil := xFilial(cAlias)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Gravo todos os campos a partir da filial que ja foi gravada...           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   For nInd := 1 To Len(aStruc)                                                     
       If nInd == nPos
       	  Loop
       EndIf
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Monta os M->??? da vida e testa se eles existem. caso existam atualizo...³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       cMemoria := "M->"+AllTrim(aStruc[nInd,1])
       cCampo   := cAlias+"->"+AllTrim(aStruc[nInd,1])
       
       If ValType(&cMemoria) <> "U"
          
          cType01 := ValType(&cCampo)
          cType02 := ValType(&cMemoria)          
          
          If cType01 <> cType02
             cVarErro := "Nao conformidade PLSGRV Campo "+cCampo
          Else   
             //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
             //³ Log de Alteracao...           .                                          ³
             //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           	 lLogGrvVld:= .T.
             If lLogGrv
                 If (&cCampo <> &cMemoria) .And. nOpc == K_Alterar
		             If cType01 == "C" .And. AllTrim(&cCampo)==AllTrim(&cMemoria)
    	           		lLogGrvVld:= .F.
        	       	 EndIf                                                       
                	
            	   	 If lLogGrvVld
	            	     BX2->(RecLock("BX2",.T.))
    	           		 BX2->BX2_FILIAL   := xFilial("BX2")
		        	     BX2->BX2_SEQUEN   := BX1->BX1_SEQUEN
    	         	     BX2->BX2_CAMPO    := AllTrim(aStruc[nInd,1])
        	        	 BX2->BX2_TITULO   := Posicione("SX3",2,AllTrim(aStruc[nInd,1]),"X3_TITULO")
            	    
	            	     If     cType01 == "C"
                    	     BX2->BX2_ANTVAL   := &cCampo
	                         BX2->BX2_NOVVAL   := &cMemoria
		                 ElseIf cType01 == "N"
        	                 BX2->BX2_ANTVAL   := Str(&cCampo,17,4)
            	             BX2->BX2_NOVVAL   := Str(&cMemoria,17,4)
                		 ElseIf cType01 == "D"
                    	     BX2->BX2_ANTVAL   := dtoc(&cCampo)
	                         BX2->BX2_NOVVAL   := dtoc(&cMemoria)
    	               	 Endif
        	        
	        	         BX2->(MsUnLock())
		             EndIf
				EndIf		             
             Endif   
             //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
             //³ Gravo fisicamente...                                                     ³
             //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
             If nOpc == K_Alterar .Or. nOpc == K_Incluir
                &cCampo := &cMemoria
             Endif   
          Endif   
       Else
          cVarErro := "Nao conformidade PLSGRV Campo "+cCampo
       Endif   
   Next   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Campos atualizados. agora libero Lock do registro...                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Else
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ No caso de exclusao exluo o registro...                                  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   DbSelectArea(cAlias)
   If Reclock(cAlias,.F.)
      DbDelete()                   
      MsUnLock()
   Else
      Conout("PLSGRV - Nao foi possivel excluir o registro "+Str(Recno())+" do arquivo "+cAlias)
   Endif   
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Libera bloqueio ao registro...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLock .And. nOpc <> K_Excluir
   MsUnLock()
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ No caso de inclusao atualiza GETSX8NUM()...                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Incluir
   ConfirmSX8()
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ `Finaliza a transacao...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
End Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe a msg de erro se existir...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty(cVarErro)
   MsgStop(cVarErro)
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restauro area antiga...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty(cOldArea)
   DbSelectArea(cOldArea)
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLUPTCOLS ³ Autor ³ Tulio Cesar          ³ Data ³23.10.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina generica para atualizar GetDados                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Atualizacao de dados da GetDados                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias    -> Alias da Enchoice                             ³±±
±±³          ³ aCols     -> aCols                                         ³±±
±±³          ³ aHeader   -> aHeader                                       ³±±
±±³          ³ aVetTravb -> Matriz com os numeros dos registros           ³±±
±±³          ³ nOpc      -> (3) Inclusao                                  ³±±
±±³          ³ nOpc      -> (4) Alteracao                                 ³±±
±±³          ³ nOpc      -> (5) Exclusao                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Eduardo Mott³18/09/01³      ³Criado parametro lObrig para checar campos³±±
±±³            ³        ³      ³obrigatorios, caso um campo obrigatorio   ³±±
±±³            ³        ³      ³esteja em branco o registro nao e' gravado³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Geraldo Jr. ³15/08/02³      ³Nome do usuario em maiusculo por causa do ³±±
±±³            ³        ³      ³filtro na visualizacao do log de campo.   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLUPTCOLS(cAlias,aCols,aHeader,aVetTrab,nOpc,aChave,lObrig,lSUS,aArraySUS)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis...                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cOldArea := Alias()
LOCAL nCont    := 1    
LOCAL nChave   := 1
LOCAL nFields  := 1                        
Local nObrig	:= nOk := 0
LOCAL lFlag
Local cCampo
Local aCpoObri
Local nPosicao
Local nInd
Local aAreaSX3 := SX3->(sGetArea(,"SX3"))
LOCAL _nH
LOCAL cCodOpe
LOCAL bVldOpeGrv
LOCAL lLogGrv
LOCAL nPos     := 0 
LOCAL nRecno   := 0
DEFAULT aChave := {}
DEFAULT lObrig := .F.                             
DEFAULT aVetTrab := {}
DEFAULT lSUS := .F.
DEFAULT aArraySUS	:= {}

// quando o alias for BX4, pode ser que seja o primeiro usuario que esta sendo incluindo
// neste caso nao pode chamar a PLSINTPAD porque nao vai encontrar nenhuma operadora padrao 
If  cAlias $ ___cPLSNLg
    cCodOpe  := "    " 
Else
    cCodOpe  := PLSINTPAD()
Endif    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata nOpc...                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc <> K_Incluir .And. nOpc <> K_Alterar .And. nOpc <> K_Excluir
   Return
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia transacao...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao for exclusao atualizo dados...                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If     nOpc == K_Incluir
       bVldOpeGrv := { || BIQ->BIQ_INCLUI == "1" }
ElseIf nOpc == K_Alterar   
       bVldOpeGrv := { || BIQ->BIQ_ALTERA == "1" }   
ElseIf nOpc == K_Excluir
       bVldOpeGrv := { || BIQ->BIQ_EXCLUS == "1" }   
Endif        

BIQ->(DbSetOrder(1))
lLogGrv := ( cAlias $ ___cPLSLog ) .Or. ( BIQ->(DbSeek(xFilial("BIQ")+cCodOpe+cAlias)) .And. Eval(bVldOpeGrv) )

aCpoObri := {}
If lObrig
   SX3->(DbSetOrder(2))
   For nInd := 1 To Len(aHeader)
       If SX3->(DbSeek(AllTrim(aHeader[nInd,2]))) 
          If SX3->X3_CONTEXT <> "V" 
             If FindFunction("PlsObrig") .and. PLSObrig(SX3->X3_OBRIGAT,SX3->X3_RESERV)
                aadd(aCpoObri,AllTrim(aHeader[nInd,2]))
             Endif
          Endif   
       Endif      
   Next    
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata aVetTrab...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(aVetTrab) <> "A" .Or. Len(aVetTrab) == 0  
   aVetTrab := {0}
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata o nao preenchimento de todos os campos de cada linha...            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCont := 1 To Len(aCols)
    lBranco := .F.
    nObrig  := nOk := 0
    nFields := 0
    For nFields := 1 To Len(aHeader)
    	If lObrig 
    		If Ascan(aCpoObri, AllTrim(aHeader[nFields][2])) > 0
	    		nObrig ++
    			If ! Empty(aCols[nCont,nFields])
    				nOk ++
	    		Endif
	    	Endif
    	Else
	        lBranco := Empty(aCols[nCont,nFields])
    	                                                                 	
	        If ! lBranco
    	       nFields := Len(aHeader)+1
	        Endif   
	    Endif
    Next    
    If ( nObrig <> nOk .Or. lBranco ) .And. ( ValType(aVetTrab) == "A" .And. Len(aVetTrab) >= nCont .And. aVetTrab[nCont] == 0 )
		aCols[nCont,Len(aHeader)+1] := .T.
    Endif   
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciono area padrao...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAlias)

If     nOpc == K_Incluir
        For nCont := 1 To Len(aCols)
           lFlag := .F.  // caso tenha sido passado o parametro lObrig == .T. e tenha algum campo obrigatorio nao preenchido nao sera gravado o registro no arquivo.
           For nInd := 1 To Len(aCpoObri)
              cCampo   := AllTrim(aCpoObri[nInd])
              nPosicao := GdFieldPos(cCampo,aHeader)
              If ( Empty(aCols[nCont,nPosicao]) ) .And. ( ValType(aVetTrab) == "A" .And. Len(aVetTrab) >= nCont .And. aVetTrab[nCont] == 0 )
                 lFlag := .T.
              Endif
           Next   
           If    ! aCols[nCont,Len(aHeader)+1] .and. !lFlag

                  RecLock(cAlias,.T.)
                  //correcao na gravacao da filial - daher
                  cCpoFil  := FieldName(1)
                  If cCpoFil <> cAlias+"_FILIAL"
                  	If (nPos := &(cAlias+"->(FieldPos('"+cAlias+"_FILIAL'))")) > 0 //se a tabela tem FILIAL .. 
                  		cCpoFil  := FieldName(nPos)
						&cCpoFil := xFilial(cAlias)
					Else
					     conOut("Tabela ["+cAlias+"] sem o campo "+cAlias+"_FILIAL, contacte o desenvolvimento.")
					Endif
                  Else
                  	&cCpoFil := xFilial(cAlias)
                  Endif       
                         
                  For nChave  := 1 To Len(aChave)
                      cField  := aChave[nChave,1]
                      cValUpt := aChave[nChave,2]
                      If cField == "BD6_DATPRO" .AND. lSUS .AND. (cValUpt != BD5->BD5_DATPRO)
                      	&cField := BD5->BD5_DATPRO
                      Else
                      	&cField := cValUpt
                      EndIf
                  Next    

                  For nFields := 1 To Len(aHeader)
                      If aHeader[nFields,10] <> "V"
                         SX3->(DbSetOrder(2))
                         If SX3->(DbSeek(aHeader[nFields,2]))
                            cField  := AllTrim(aHeader[nFields,2])
                            
                            cValUpt := aCols[nCont,nFields]
                         
                            &cField := cValUpt
                            
                            If cField == "BD6_QTDPRO" .AND. lSUS //Ressarcimento SUS
                            	
                            	cField := "BD6_QTDAPR"
                            	&cField := cValUpt
                            	
                            	If aArraySUS != NIL .AND. LEN(aArraySUS) > 0
                            		
                            		If aArraySUS[nCont][50][1] == "SLVPAD"//BD6_SLVPAD
	                            		cField := "BD6_" + aArraySUS[nCont][50][1]
	                            		&cField := aArraySUS[nCont][50][2]
                            		EndIF
                            		
                            		If aArraySUS[nCont][51][1] == "SLVPRO"//BD6_SLVPRO
	                            		cField := "BD6_" + aArraySUS[nCont][51][1]
	                            		&cField := aArraySUS[nCont][51][2]
                            		EndIF
                            		
                            		If aArraySUS[nCont][52][1] == "SLVDES"//BD6_SLVDES
	                            		cField := "BD6_" + aArraySUS[nCont][52][1]
	                            		&cField := aArraySUS[nCont][52][2]
                            		EndIF
                            	EndIf
                            EndIf
                            
                         Endif   
                      Endif   
                  Next
                  MsUnLock()
                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Tem que ser aqui para pegar o Recno correto Alexander 06/04/06		   ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  If lLogGrv
                     _nH  := PLSAbreSem("PLUPTCOL.SMF")
                     cSeq := PLBX1NEW()
                     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                     //³ Log de Inclusao ou Alteracao...                                          ³
                     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                     BX1->(RecLock("BX1",.T.))
                     BX1->BX1_FILIAL   := xFilial("BX1")
                     BX1->BX1_SEQUEN   := cSeq
                     BX1->BX1_ALIAS    := cAlias
                     BX1->BX1_RECNO    := StrZero(Recno(),Len(BX1->BX1_RECNO))
                     BX1->BX1_TIPO     := "I"
				  	 BX1->BX1_USUARI   := Upper(PLRETOPE()) 
                     BX1->BX1_DATA     := Date()
                     BX1->BX1_HORA     := Time()
                     BX1->BX1_ESTTRB   := GetComputerName()
                     If BX1->(FieldPos("BX1_ROTINA")) > 0 
					   BX1->BX1_ROTINA := funname()
					 endif
                     BX1->(MsUnLock())
                    
                     PLSFechaSem(_nH,"PLUPTCOL.SMF")
                  Endif                  
                  
           Endif
       Next
ElseIf nOpc == K_Alterar
       For nCont := 1 To Len(aCols)
 
           If nCont > Len(aVetTrab)
              nRecno := 0
           Else
              nRecno := aVetTrab[nCont]
           Endif         

           lFlag := .F.  // caso tenha sido passado o parametro lObrig == .T. e tenha algum campo obrigatorio nao preenchido nao sera gravado o registro no arquivo.
           For nInd := 1 To Len(aCpoObri)
              cCampo   := AllTrim(aCpoObri[nInd])
              nPosicao := GdFieldPos(cCampo,aHeader)
              If ( Empty(aCols[nCont,nPosicao]) ) .And. ( ValType(aVetTrab) == "A" .And. Len(aVetTrab) >= nCont .And. aVetTrab[nCont] == 0 )
                 lFlag := .T.
              Endif
           Next   
           
           If    ! aCols[nCont,Len(aHeader)+1] .and. !lFlag .and. ValType(nRecno) == "N"
                 If cAlias=="BDK"   // vou verificar se existe alguma BDK para o usuário, pois se não houver devo limpar os campoas BA1_FAICOB e BA1_MUDFAI 
                    aArea:=GetArea()
                  	If !BDK->(Dbseek(xFilial("BDK")+aChave[1,2]+aChave[2,2]+aChave[3,2]+aCols[nCont,5]))
                    	   BA1->(dbSetOrder(2))
                    	   iF BA1->(Dbseek(xFilial('BA1')+aChave[1,2]+aChave[2,2]+aChave[3,2]+aCols[nCont,5]))
                    		RecLock('BA1',.F.)
							BA1->BA1_MUDFAI := '1'						
							BA1->BA1_FAICOB := ' '						
							MsUnlock() 
                           Endif
                    Endif
                 	RestArea(aArea)
                 Endif
                 If nRecno == 0
                    RecLock(cAlias,.T.)
                 Else
                    DbGoto(nRecno)
                    RecLock(cAlias,.F.)
                 Endif   
                 
                  If lLogGrv
                     _nH  := PLSAbreSem("PLUPTCOL.SMF")
                     cSeq := PLBX1NEW()
                     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                     //³ Log de Inclusao ou Alteracao...                                          ³
                     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                     BX1->(RecLock("BX1",.T.))
                     BX1->BX1_FILIAL   := xFilial("BX1")
                     BX1->BX1_SEQUEN   := cSeq
                     BX1->BX1_ALIAS    := cAlias
                     BX1->BX1_RECNO    := StrZero(Recno(),Len(BX1->BX1_RECNO))
                     BX1->BX1_TIPO     := If(nRecno==0,"I","A")
                     BX1->BX1_USUARI   := Upper(PLRETOPE())
                     BX1->BX1_DATA     := Date()
                     BX1->BX1_HORA     := Time()
                     BX1->BX1_ESTTRB   := GetComputerName()
                     If BX1->(FieldPos("BX1_ROTINA")) > 0 
				   	 	BX1->BX1_ROTINA := funname()
				     endif
                     BX1->(MsUnLock())
                     PLSFechaSem(_nH,"PLUPTCOL.SMF")
                  Endif
                  				
                  //correcao na gravacao da filial - daher
                  cCpoFil  := FieldName(1)
                  If cCpoFil <> cAlias+"_FILIAL"
                  	If (nPos := &(cAlias+"->(FieldPos('"+cAlias+"_FILIAL'))")) > 0 //se a tabela tem FILIAL .. 
                  		cCpoFil  := FieldName(nPos)
						&cCpoFil := xFilial(cAlias)
					Else
					     conOut("Tabela ["+cAlias+"] sem o campo "+cAlias+"_FILIAL, contacte o desenvolvimento.")
					Endif
                  Else
                  	&cCpoFil := xFilial(cAlias)
                  Endif       
                  
                 For nChave  := 1 To Len(aChave)
                     cField  := aChave[nChave,1]
                     cValUpt := aChave[nChave,2]
					 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					 //³ Na alteracao como a variavel ainda nao foi criada da erro se o campo nao existir  ³
					 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                  
                     If Type(cField) <> "U"
	                     If !(&cField == cValUpt)
	                        &cField := cValUpt
	                     Endif   
	                 EndIf    
                 Next    

                 For nFields := 1 To Len(aHeader)
                     If aHeader[nFields,10] <> "V"
                        cField  := AllTrim(aHeader[nFields,2])
                        
                        cValUpt := aCols[nCont,nFields]

                        cCpoFis := cAlias+"->"+AllTrim(aHeader[nFields,2])
                        
                        If lLogGrv
                           If !(&cField == cValUpt) .And. nRecno <> 0
                              BX2->(RecLock("BX2",.T.))
                              BX2 ->BX2_FILIAL  := xFilial("BX2")
                              BX2->BX2_SEQUEN   := BX1->BX1_SEQUEN
                              BX2->BX2_CAMPO    := AllTrim(aHeader[nFields,2])
                              BX2->BX2_TITULO   := Posicione("SX3",2,AllTrim(aHeader[nFields,2]),"X3_TITULO")
                              cType01            := ValType(cValUpt)
                        
                              If     cType01 == "C"
                                     BX2->BX2_ANTVAL   := &cField
                                     BX2->BX2_NOVVAL   := cValUpt
                              ElseIf cType01 == "N"
                                     BX2->BX2_ANTVAL   := Str(&cField,17,4)
                                     BX2->BX2_NOVVAL   := Str(cValUpt,17,4)
                              ElseIf cType01 == "D"
                                     BX2->BX2_ANTVAL   := dtoc(&cField)
                                     BX2->BX2_NOVVAL   := dtoc(cValUpt)
                              Endif
                           Endif   
                        Endif   

                        If !(&cField == cValUpt)
                           &cField := cValUpt                                               
                        Endif
                     Endif   
                 Next
                 MsUnLock()
          ElseIf ValType(nRecno) == "N" 
                 If nRecno <> 0
                    nRecno := aVetTrab[nCont]
                    DbGoto(nRecno)   
                    aArea:=GetArea() 
	                
                    If Alltrim(FUNNAME())=='PLSA174'.and. cAlias $'BDK/BBU' //.and. BA1->BA1_MUDFAI='0' .and. BA1->BA1_FAICOB ==&(cAlias+"->"+cAlias+"_CODFAI") 
						//se o Alias for BBU tenho que ver se não existe BBK
						//BDK_FILIAL+BDK_CODINT+BDK_CODEMP+BDK_MATRIC+BDK_TIPREG                                                                                                                                                                                                     
						//nRecBA1:=BA1->(RECNO())
						 
						If cAlias=='BBU' 
						  //	se estou deletando o BBU, tenho que ver se não existe nenhum BA1 com bdk 
							                                                                               
					   		BA1->(dbSetOrder(2))
                       		BA1->(DbSeek(xFilial('BA1')+BA3->BA3_CODINT+BA3_CODEMP+BA3_MATRIC))
							While BA1->(!EOF()) .AND. BA1->(BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC) == xFilial('BA1')+BA3->BA3_CODINT+BA3_CODEMP+BA3_MATRIC 
							
								If !BDK->(DbSeek(Xfilial("BA1")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG))) .and. BA1->BA1_MUDFAI='0' .and. BA1->BA1_FAICOB ==&(cAlias+"->"+cAlias+"_CODFAI")
							   		RecLock('BA1',.F.)
									BA1->BA1_MUDFAI := '1'						
									BA1->BA1_FAICOB := ' '						
									MsUnlock() 
								Endif
							
						   		BA1->(Dbskip())
							Enddo
							
						                                                  
						Else	                                                                             
							BA1->(dbSetOrder(2))
							If BA1->(DbSeek(xFilial('BA1')+BA3->BA3_CODINT+BA3_CODEMP+BA3_MATRIC+aCols[nCont,5])).and. BA1->BA1_MUDFAI='0' .and. BA1->BA1_FAICOB ==&(cAlias+"->"+cAlias+"_CODFAI")							
						   		RecLock('BA1',.F.)
								BA1->BA1_MUDFAI := '1'						
								BA1->BA1_FAICOB := ' '						
								MsUnlock() 
						    Endif
					    
	                    Endif                           
	                
                   Endif  
                   	RestArea(aArea)
                    RecLock(cAlias,.F.)
                    DbDelete()
                    MsUnLock()
					              

                     If lLogGrv
                        _nH  := PLSAbreSem("PLUPTCOL.SMF")
                       cSeq := PLBX1NEW()
                       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                       //³ Log de Exclusao...                                                       ³
                       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                       BX1->(RecLock("BX1",.T.))
                       BX1->BX1_FILIAL   := xFilial("BX1")
                       BX1->BX1_SEQUEN   := cSeq
                       BX1->BX1_ALIAS    := cAlias
                       BX1->BX1_RECNO    := StrZero(Recno(),Len(BX1->BX1_RECNO))
                       BX1->BX1_TIPO     := "E"
                       BX1->BX1_USUARI   := Upper(PLRETOPE())
                       BX1->BX1_DATA     := Date()
                       BX1->BX1_HORA     := Time()
                       BX1->BX1_ESTTRB   := GetComputerName()
                       If BX1->(FieldPos("BX1_ROTINA")) > 0 
					   	 	BX1->BX1_ROTINA := funname()
					   endif
                       BX1->(MsUnLock())
                       PLSFechaSem(_nH,"PLUPTCOL.SMF")
                    Endif   
                 Endif  
           Endif
       Next
ElseIf nOpc == K_Excluir
       For nCont := 1 To Len(aCols)

           If nCont > Len(aVetTrab)
              nRecno := 0
           Else
              nRecno := aVetTrab[nCont]
           Endif         

           If nRecno <> 0 
              DbGoto(nRecno)
              RecLock(cAlias,.F.)
              DbDelete()
              MsUnLock()

              If lLogGrv
                  _nH  := PLSAbreSem("PLUPTCOL.SMF")
                 cSeq := PLBX1NEW()
                 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                 //³ Log de Inclusao ou Alteracao...                                          ³
                 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                 BX1->(RecLock("BX1",.T.))
                 BX1->BX1_FILIAL   := xFilial("BX1")
                 BX1->BX1_SEQUEN   := cSeq
                 BX1->BX1_ALIAS    := cAlias
                 BX1->BX1_RECNO    := StrZero(Recno(),Len(BX1->BX1_RECNO))
                 BX1->BX1_TIPO     := "E"
                 BX1->BX1_USUARI   := Upper(PLRETOPE())
                 BX1->BX1_DATA     := Date()
                 BX1->BX1_HORA     := Time()
                 BX1->BX1_ESTTRB   := GetComputerName()
                 If BX1->(FieldPos("BX1_ROTINA")) > 0 
			   	 	BX1->BX1_ROTINA := funname()
			     endif
                 BX1->(MsUnLock())
                 PLSFechaSem(_nH,"PLUPTCOL.SMF")
              Endif   
           Endif   

       Next
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza transacao...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
End Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restauro area antiga...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
sRestArea(aAreaSX3)
If ! Empty(cOldArea)
   DbSelectArea(cOldArea)
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLBX1NEW  ³ Autor ³ Tulio Cesar          ³ Data ³23.10.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Proxima numero sequencial log de campo...                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLBX1NEW()

LOCAL nLen := Len(BX1->BX1_SEQUEN)
BX1->(DbSetOrder(2))
BX1->(DbSeek(xFilial("BX1")+Replicate("9",nLen),.T.))

BX1->(DbSkip(-1))

If ! BX1->(Eof())
   cSeq := StrZero(Val(BX1->BX1_SEQUEN)+1,nLen)
Else
   cSeq := StrZero(1,nLen)
Endif

Return(cSeq)

