//LRS - 02/06/2015 - Fonte salvo para atualização de data dentro do TFS
#INCLUDE "Average.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

//Programa...: EECINTFIS()
//Autor......: Alex Wallauer (AWR)
//Data.......: 07/07/2006
//Objetivo...: Gerar dados para integração fiscal
//Alteração..: Alessandro Rodrigues - 15/12/2008 - 15:30 - Gerar dados com tela de selecao de periodo  
*---------------------------------------------------*
User Function EECINTFIS()
*---------------------------------------------------*

Local bOk , bCancel, nOpcao, oDlg ,nSeq:=1

Private cDir
Private nEnvio     := nTipo := 1
Private cArqDBF    := ""
Private aTB_Campos := ArrayBrowse("EW2","Work")

cDir    := GetMv("MV_AVG0175",,AllTrim(GetSrvProfString("StartPath","")))
bOk     := {|| IF(E_PERIODO_OK(dDtini,dDtFim),(nOpcao := 1 , oDlg:End()),)} 
bCancel := {|| nOpcao := 0 , oDlg:End() }

dDtIni := ctod("")                  
dDtFim := ctod("")

DO WHILE .T.

   cArqTXT := Alltrim(cDir) + "\" + "INTFIS_EEC_" + Conv(Date(),"D") + "_" + AllTrim(str(nSeq)) + ".TXT" + SPACE(100)
   
   DO While File(ALLTRIM(cArqTXT))
      nSeq++
      cArqTXT := Alltrim(cDir) + "\" + "INTFIS_EEC_" + Conv(Date(),"D") + "_" + AllTrim(str(nSeq)) + ".TXT" + SPACE(100)
   Enddo   

   nOpcao:=0
   nLinha:=10
   nCol0 :=22
   nCol1 :=10
   nCol2 :=nCol0+35
   nCol3 :=nCol1+68

   DEFINE MSDIALOG oDlg TITLE "Integração Fiscal" FROM 1,1 TO 25,35
    
      //@ nLinha,nCol0-5 TO nLinha+55,nCol0+90 LABEL " Emissão da Nota " OF oDlg PIXEL 
      @ nLinha,nCol0-5 TO nLinha+55,nCol0+90 LABEL " Data de Averbação " OF oDlg PIXEL 
      nLinha+=15 

      @ nLinha,nCol0 SAY "Data Inicial" SIZE 60,7  PIXEL 
      @ nLinha,nCol2 MSGET dDtIni SIZE 50,8  PIXEL 
      nLinha+=20 

      @ nLinha,nCol0 SAY "Data Final" SIZE 60,7  PIXEL 
      @ nLinha,nCol2 MSGET dDtFim SIZE 50,8  PIXEL 
      nLinha+=25 
      nAuxLin:=nLinha

      @ nLinha,nCol1-5 TO nLinha+40,nCol1+55 LABEL " Tipo da Integração " OF oDlg PIXEL 
      nLinha+=10 

      @ nLinha,nCol1 RADIO nTipo ITEMS "Banco de Dados","Arquivo texto" 3D SIZE 52,14 OF oDlg ON CHANGE (INTMSBOX()) 
      nLinha+=35 

      nLinha:=nAuxLin
      @ nLinha,nCol3-5 TO nLinha+40,nCol3+52 LABEL " Tipo de Dados " OF oDlg PIXEL 
      nLinha+=10 

      @ nLinha,nCol3 RADIO oRadio2 var nEnvio ITEMS "Não Enviados","Enviados" 3D SIZE 45,14 OF oDlg WHEN nTipo = 1
      nLinha+=40 

      @ nLinha,nCol1-5 TO nLinha+30,nCol3+52 LABEL " Nome do arquivo texto " OF oDlg PIXEL 
      nLinha+=11 

      @ nLinha,nCol1 MSGET oGet var cArqTXT SIZE 115,8 WHEN nTipo # 1 OF oDlg PIXEL 
      nLinha+=30 

      DEFINE SBUTTON FROM nLinha,nCol1+10  TYPE 1 ACTION EVAL(bOk)     ENABLE OF oDlg
      DEFINE SBUTTON FROM nLinha,nCol3+10  TYPE 2 ACTION EVAL(bCancel) ENABLE OF oDlg
  
   ACTIVATE DIALOG oDlg CENTERED

   If nOpcao = 0
      EXIT
   Endif

   lEnviados:= (nEnvio = 2)

   lOK:=.F.
   Processa({|| LOK:=LeDados() },"Gerando arquivo de integracao fiscal")   

   IF !LOK
      Ferase(cArqTxt)
      LOOP
   ELSE
      IF !MSGYESNO("Geração de dados concluída com sucesso." + ENTER + "Deseja visualizar os dados gerados?")
         LOOP
      ENDIF
   ENDIF

   Work->(dbGoTop())
   
   nOpcao:=0  

   IF !EMPTY(dDtIni) .OR. !EMPTY(dDtFim)
      cSubTitulo:=": Período de "+dtoc(dDtIni)+" a "+dtoc(dDtFim)
   ELSE
      cSubTitulo:=""
   ENDIF

   aBotao:={}
   AADD(aBotao,{"COLGERA",{|| TR350ARQUIVO("Work") },"Gera Arquivo","Gera Arq."})

   oMainWnd:ReadClientCoors()
   
   Define MsDialog oDlg1 Title "Dados gerados para integração fiscal"+cSubTitulo From oMainWnd:nTop+125,oMainWnd:nLeft+5 To;
                                                                   oMainWnd:nBottom-60,oMainWnd:nRight-10 Of oMainWnd Pixel
         
      aPos := {18,1,(oDlg1:nClientHeight-6)/2,(oDlg1:nClientWidth-4)/2}

      oMark:= MsSelect():New("Work",,,aTB_Campos,.F.,"XX",aPos)
      oMark:oBrowse:Align:=CONTROL_ALIGN_ALLCLIENT
                                    
   Activate MsDialog oDlg1 On Init (EnchoiceBar(oDlg1,{|| nOpcao:=1,oDlg1:End() },{|| nOpcao:=0,oDlg1:End() },,aBotao),oMark:oBrowse:Refresh())

ENDDO


IF SELECT("Work") # 0
   Work->(E_EraseArq(cArqDBF))
ENDIF

Return .T.


*---------------------------------------*
Static Function LeDados(lOnLineL,cPREEMB)
*---------------------------------------*

LOCAL S
LOCAL cFilEEM := xFilial("EEM")
LOCAL cFilEEC := xFilial("EEC")
LOCAL cFilEE9 := xFilial("EE9")
LOCAL cFilEES := xFilial("EES")
LOCAL cFilEEX := xFilial("EEX")

PRIVATE lOnLine   := IF(lOnLineL=Nil,.F.,lOnLineL)

IF nTipo = 1

   DbSelectArea("EW2")
   If Select("EW2") = 0
      MsgStop("Não foi possível abrir a tabela EW2! A integração nao poderá ser realizada!","Aviso")
      Return .F.
   EndIf
  
ELSEIF nTipo = 2
   cArqTXT:=ALLTRIM(cArqTXT)

   IF (nArq := FCREATE(cArqTXT)) == -1
      MsgInfo("Nao foi possível criar o arquivo: "+cArqTXT)
      Return .F.
   Endif

Endif

IF SELECT("Work") = 0
   aHeader:={}
   aCampos:=Array(EW2->(FCount()))
   cArqDBF:=E_CRIATRAB("EW2",,"Work",,.F.)
   If !Used()
      MsgInfo("Nao foi possível criar o arquivo: "+cArqDBF)
      RETURN .F.
   EndIf
ELSE
   Work->(__DBZAP())
EndIf

ProcRegua(2)

IncProc("Lendo Dados...")

cQuery1 := " SELECT COUNT(*) TOTAL FROM " + RetSqlName("EES") + " EES, " + RetSqlName("EE9") + " EE9 WHERE "
cQuery2 := " SELECT EES.R_E_C_N_O_ REGISTRO FROM " + RetSqlName("EES") + " EES, " + RetSqlName("EE9") + " EE9 WHERE "
cQuery  := " EES.EES_FILIAL  = '" + cFilEES + "' AND " + ENTER
cQuery  += " EE9.EE9_FILIAL = '" + cFilEE9 + "' AND " + ENTER
cQuery  += " EE9.EE9_PREEMB+EE9.EE9_PEDIDO+EE9.EE9_SEQUEN = EES.EES_PREEMB+EES.EES_PEDIDO+EES.EES_SEQUEN AND " + ENTER
cQuery  += " EE9.EE9_DTAVRB >= '" + DToS(dDtIni) + "' AND EE9.EE9_DTAVRB <= '" + DToS(dDtFim) + "' AND " + ENTER
cQuery  += " LTRIM(EE9.EE9_RE) <> '' AND " + ENTER //NCF - 14/09/2010
cQuery  += " EES.D_E_L_E_T_ <> '*'   AND " + ENTER
cQuery  += " EE9.D_E_L_E_T_ <> '*'   AND " + ENTER

If "ORACLE" $ Upper(TcGetDb())
   cQuery  += " CAST(EES.EES_NRNF AS NUMBER) > 0 " + ENTER //JPM - não ler qdo não tem nota fiscal
ElseIf "MSSQL" $ Upper(TcGetDb())
   cQuery  += " CONVERT(INT,EES.EES_NRNF) > 0 " + ENTER //JPM - não ler qdo não tem nota fiscal
EndIf

IF lOnLine

   cQuery += " AND EES.EES_PREEMB = '" + cPREEMB + "' " + ENTER

ELSEIF nTipo =1

   IF lEnviados
      cQuery += " AND EES.EES_PREEMB     IN (SELECT EW2_CMEXP FROM " + RetSqlName("EW2") + ") "
   ELSE
      cQuery += " AND EES.EES_PREEMB NOT IN (SELECT EW2_CMEXP FROM " + RetSqlName("EW2") + ") "
   ENDIF

ENDIF

If "ORACLE" $ Upper(TcGetDb())
   // AST - 06/01/08 - Verificação do campo EES_FATURA existe na base
   If EES->(FieldPos("EES_FATURA") <> 0)   
      cQuery += " AND EES.EES_PREEMB||EES.EES_FATURA IN " + ENTER
   Else
      cQuery += " AND EES.EES_PREEMB IN " + ENTER   
   EndIf   
                                        
   If EEM->(FieldPos("EEM_FATURA") <> 0) // AST - 07/01/08 - Verificação do campo EEM_FATURA existe na base
      cQuery += "(SELECT EEM.EEM_PREEMB||EEM.EEM_FATURA FROM " + RetSqlName("EEM") + " EEM WHERE" + ENTER
   Else
      cQuery += "(SELECT EEM.EEM_PREEMB FROM " + RetSqlName("EEM") + " EEM WHERE" + ENTER                                     
   EndIf
   
   If EEM->(FieldPos("EEM_TIPSAP") <> 0)// AST - 07/01/08 - Verificação do campo EEM_TIPSAP existe na base
      cQuery += " EEM.EEM_TIPSAP = '2' OR EEM.EEM_TIPSAP = '4' AND " + ENTER //Notas de Saida
   EndIf
      
   cQuery += " EEM.EEM_FILIAL = '"+cFilEEM+"' AND " + ENTER
ElseIf "MSSQL" $ Upper(TcGetDb())
   If EES->(FieldPos("EES_FATURA") <> 0)
      cQuery += " AND EES.EES_PREEMB+EES.EES_FATURA IN " + ENTER
   Else
   	  cQuery += " AND EES.EES_PREEMB IN " + ENTER
   EndIf
   
   If EEM->(FieldPos("EEM_FATURA") <> 0)
   	  cQuery += "(SELECT EEM.EEM_PREEMB+EEM.EEM_FATURA FROM " + RetSqlName("EEM") + " EEM WHERE" + ENTER
   Else
   	  cQuery += "(SELECT EEM.EEM_PREEMB FROM " + RetSqlName("EEM") + " EEM WHERE" + ENTER
   EndIf
   
   If EEM->(FieldPos("EEM_TIPSAP") <> 0)
   	  cQuery += " EEM.EEM_TIPSAP = '2' OR EEM.EEM_TIPSAP = '4' AND " + ENTER //Notas de Saida
   EndIf
   
      cQuery += " EEM.EEM_FILIAL = '"+cFilEEM+"' AND " + ENTER
EndIf
/*
IF !EMPTY(dDtIni)
   cQuery += " EEM.EEM_DTNF >= '" + DTOS(dDtIni) + "' AND " + ENTER
ENDIF

IF !EMPTY(dDtFim)
   cQuery += " EEM.EEM_DTNF <= '" + DTOS(dDtFim) + "' AND " + ENTER
ENDIF
*/
cQuery += " EEM.D_E_L_E_T_ <> '*' )" + ENTER

IncProc("Criando Arquivo de Trabalho...")

IF !GerTCQuery(cQuery1+cQuery,"Q_EES")
   RETURN .F.
ENDIF

nTotal:=Q_EES->TOTAL

IF !GerTCQuery(cQuery2+cQuery,"Q_EES")
   RETURN .F.
ENDIF

EEC->(DBSETORDER(1))
EE9->(DBSETORDER(2))
aDelPREMB := {}
aRE_NF := {}

cMandante := GetMv("MV_AVG0176",,"")

ProcRegua(nTotal)

DO WHILE ! Q_EES->(EOF())    

   EES->(DBGOTO(Q_EES->REGISTRO))

   IncProc("Lendo Processo: "+EES->EES_PREEMB)

   EE9->(DBSEEK(cFilEE9+EES->EES_PREEMB+EES->EES_PEDIDO+EES->EES_SEQUEN))
   EEC->(DBSEEK(cFilEEC+EES->EES_PREEMB))                                // NCF - 14/09/2010 - Posicionado conforme loop retirado logo abaixo
   EEX->(DBSEEK(cFilEEX+EES->EES_PREEMB))
   
   //LGS-22/06/2015 - Reposiciona na EEX em um processo onde o lote nao esteja cancelado.
   If EWJ->(FieldPos("EWJ_SERVIC")) > 0
      If EWJ->(DbSeek(xFilial("EWJ")+EEX->EEX_ID+AvKey("DE","EWJ_SERVIC")))
         Do While EWJ->(!Eof()) .And. EWJ->EWJ_ID == EEX->EEX_ID
            If EWJ->EWJ_STATUS <> 'C'
               EEX->(DbSetOrder(4))
               EEX->(DbSeek(xFilial("EEX")+EWJ->EWJ_ID ))
               Exit
            EndIf
            EWJ->(DbSkip())
         EndDo 
      EndIf
   EndIf
   
   /* NCF - 14/09/2010 - Tratamentos Inclusos da query (cQuery)
   // Não ler qdo não tem RE
   If Empty(EE9->EE9_RE)
      Q_EES->(DBSKIP())
      Loop
   EndIf
   
   //Filtro para Data de Averbação.
   If !Empty(dDtIni) //Data Inicial
      If EE9->EE9_DTAVRB < dDtIni
         Q_EES->(DBSKIP())
         Loop      
      EndIf
   EndIf

   If !Empty(dDtFim) //Data Final
      If EE9->EE9_DTAVRB > dDtFim
         Q_EES->(DBSKIP())
         Loop      
      EndIf
   EndIf
   */
   If EES->(FieldPos("EES_FATURA") <> 0)
      cNf := EES->EES_FATURA
   Else
      cNf := EES->EES_NRNF + EES->EES_SERIE
   EndIf

   IF (nPos:=ASCAN(aRE_NF,{|R| R[1] == EE9->EE9_RE } )) = 0
      AADD(aRE_NF, { EE9->EE9_RE,{cNf} } )
   ELSE
      AADD(aRE_NF[nPos,2],cNf)
   ENDIF
   
   //NCF - 14/09/2010 		
   IF (nPos:=ASCAN(aRE_NF,{|R| R[1] == EE9->EE9_RE } )) # 0
      cCOD_RELAC := IF( LEN(aRE_NF[nPos,2]) > 1 , "1", "0" )//RE com mais de uma NF => "1" - RE com uma NF => "0"
   ELSE
      cCOD_RELAC := ""
   ENDIF 
   
   GeraDados()
   
   Q_EES->(DBSKIP())

ENDDO

If Len(aRE_NF) <= 0
   MSGSTOP("Não foram encontrados registros que correspondam aos critérios de seleção.", "Aviso")
   RETURN .F.
ENDIF
/*
Q_EES->(DBGOTOP())
ProcRegua(nTotal)

DO WHILE ! Q_EES->(EOF())    

   EES->(DBGOTO(Q_EES->REGISTRO))

   IncProc("Lendo Processo: "+EES->EES_PREEMB)

   EEC->(DBSEEK(cFilEEC+EES->EES_PREEMB))
   EEX->(DBSEEK(cFilEEX+EES->EES_PREEMB))
   EE9->(DBSEEK(cFilEE9+EES->EES_PREEMB+EES->EES_PEDIDO+EES->EES_SEQUEN)) 
*/
/* NCF - 14/09/2010 - Tratamentos Inclusos da query
   // Não ler qdo não tem RE
   If Empty(EE9->EE9_RE)
      Q_EES->(DBSKIP())
      Loop
   EndIf
   
   //Filtro para Data de Averbação.
   If !Empty(dDtIni) //Data Inicial
      If EE9->EE9_DTAVRB < dDtIni
         Q_EES->(DBSKIP())
         Loop      
      EndIf
   EndIf

   If !Empty(dDtFim) //Data Final
      If EE9->EE9_DTAVRB > dDtFim
         Q_EES->(DBSKIP())
         Loop      
      EndIf
   EndIf
*/
/*
   IF (nPos:=ASCAN(aRE_NF,{|R| R[1] == EE9->EE9_RE } )) # 0
      cCOD_RELAC := IF( LEN(aRE_NF[nPos,2]) > 1 , "1", "0" )//RE com mais de uma NF => "1" - RE com uma NF => "0"
   ELSE
      cCOD_RELAC := ""
   ENDIF

   GeraDados()

   Q_EES->(DBSKIP())

ENDDO
*/
EE9->(DBSETORDER(1))

IF nTipo = 2
   FClose(nArq)
ENDIF

Q_EES->(DBCLOSEAREA())
DBSELECTAREA("Work")

Return .T.


*----------------------------------*
Static Function GeraDados()
*----------------------------------*

LOCAL D

Work->(DBAPPEND())

cnGrvWork := NIL
aDadosMS  := {}

IntMS_AADD("EW2_FILIAL" , xFilial("EW2"))                                 // Data do RE
If EEC->(FieldPos("EEC_SAPEMP") <> 0)
   IntMS_AADD("EW2_CODEMP" , EEC->EEC_SAPEMP,cnGrvWork)                   // Informar company code do SAP vinculado ao processo
Else
   IntMS_AADD("EW2_CODEMP" , SM0->M0_CODIGO,cnGrvWork)                    // Informar código da Empresa vinculada ao processo
EndIf
IntMS_AADD("EW2_MANDAN" , cMandante)                                      // Mandante utilizado
If EES->(FieldPos("EES_DOCNUM") <> 0)
   IntMS_AADD("EW2_DOCFAT" , EES->EES_DOCNUM)                             // Enviar o Documento de faturamento do SAP
Else
   IntMS_AADD("EW2_DOCFAT" , EES->EES_NRNF + EES->EES_SERIE)              // Enviar o No da Nota Fiscal e Serie
EndIf
IntMS_AADD("EW2_DAT_RE" , Conv(EE9->EE9_DTRE,"DA"),EE9->EE9_DTRE)         // Data do RE
IntMS_AADD("EW2_NUM_RE" , EE9->EE9_RE)                                    // Número do RE
IntMS_AADD("EW2_INDFIS" , "2")                                            // 2 (sempre enviar)
IntMS_AADD("EW2_CODFIS" , EEC->EEC_IMPORT)                                // Código do cliente
IntMS_AADD("EW2_NUMNF"  , EES->EES_NRNF)                                  // Número da NF
IntMS_AADD("EW2_SERNF"  , EES->EES_SERIE)                                 // Série da NF
IntMS_AADD("EW2_CODPRO" , EES->EES_COD_I)                                 // Material
IntMS_AADD("EW2_CODNBM" , EE9->EE9_POSIPI)                                // NCM
IntMS_AADD("EW2_NUMATO" , EE9->EE9_ATOCON)                                // Número do ATO concessório
IntMS_AADD("EW2_PESBRU" , Conv(EEC->EEC_PESBRU,"N",15,3),EEC->EEC_PESBRU) // Enviar peso bruto total do processo
IntMS_AADD("EW2_PESLIQ" , Conv(EEC->EEC_PESLIQ,"N",15,3),EEC->EEC_PESLIQ) // Enviar peso líquido total do processo
IntMS_AADD("EW2_VLRUN"  , Conv(EE9->EE9_PRECOI,"N",18,8),EE9->EE9_PRECOI) // Enviar valor unitário
IntMS_AADD("EW2_NUMDDS" , If(!Empty(EEX->EEX_NUM),EEX->EEX_NUM,EE9->EE9_NRSD ))								 // N. DDE
IntMS_AADD("EW2_DTDDS"  , Conv(EEX->EEX_DATA,"DA"),If(!Empty(EEX->EEX_DATA),EEX->EEX_DATA,EE9->EE9_DTDDE))// Data do DDE
IntMS_AADD("EW2_DATEMB" , Conv(EEC->EEC_DTEMBA,"DA"),EEC->EEC_DTEMBA)     // Data do embarque
IntMS_AADD("EW2_DATAV"  , Conv(EE9->EE9_DTAVRB,"DA"),EE9->EE9_DTAVRB)     // Data da Averbação
IntMS_AADD("EW2_MOEOP"  , EEC->EEC_MOEDA)                                 // Moeda do processo
IntMS_AADD("EW2_VLLIQ"  , Conv(EES->EES_VLMERC,"N",17,4),EES->EES_VLMERC) // Valor líquido em BRL
IntMS_AADD("EW2_VLMER"  , Conv(IntFConvM(EES->EES_VLMERC,EEM->EEM_DTNF,2),"N",17,4),IntFConvM(EES->EES_VLMERC,EEM->EEM_DTNF,2) ) // Valor da mercadoria em USD
IntMS_AADD("EW2_VLMOED" , Conv(EES->EES_VLMERM,"N",17,4),EES->EES_VLMERM) // Valor na moeda do processo
IntMS_AADD("EW2_NUMFAT" , EEC->EEC_NRINVO)                                // Número da invoice
IntMS_AADD("EW2_DATFAT" , Conv(EES->EES_DTNF,"DA"),EES->EES_DTNF)         // Conv(EEC->EEC_DTINVO,"DA"),cnGrvWork) - Data da invoice
IntMS_AADD("EW2_INDTP"  , "1")                                            // 1 (fixo)
IntMS_AADD("EW2_IPRSE"  , "0")                                            // 0 (fixo)
IntMS_AADD("EW2_INTP"   , "D")                                            // D (sempre enviar)
IntMS_AADD("EW2_CMEXP"  , EES->EES_PREEMB)                                // Enviar número do embarque
IntMS_AADD("EW2_DTCOM"  , Conv(EEC->EEC_DTEMBA,"DA"),EEC->EEC_DTEMBA)     // Data do embarque
IntMS_AADD("EW2_NUCON"  , EEC->EEC_NRCONH)                                // Enviar conhecimento de embarque
IntMS_AADD("EW2_DTCON"  , Conv(EEC->EEC_DTCONH,"DA"),EEC->EEC_DTCONH)     // Data do conhecimento
IntMS_AADD("EW2_INDAVE" , IF(EMPTY(EE9->EE9_DTAVRB),"N","S"))             // Se foi averbado sim ou não
IntMS_AADD("EW2_CODREL" , cCOD_RELAC)                                     // Deduzir a quantidade de RE para várias notas (trabalhar com "0" ou "1")
IntMS_AADD("EW2_INTEG"  , "N")                                            // Indicador de integrado Sim ou Não
IntMS_AADD("EW2_CHAV"   , EES->EES_PREEMB)                                // Chave sequencial da tabela
IntMS_AADD("EW2_DTINT"  , Conv(dDataBase,"DA"),dDataBase)                 // Data da integração

For D := 1 To Len(aDadosMS)
   IntMSGrava(aDadosMS[D,1],aDadosMS[D,2],aDadosMS[D,3])
Next

If nTipo =1

   If ASCAN(aDelPREMB,EES->EES_PREEMB) = 0
      AADD (aDelPREMB,EES->EES_PREEMB)
      EW2->(DbSetOrder(2))
      If EW2->(DBSEEK(EES->EES_PREEMB))
         Do While EW2->(!Eof()) .AND. EW2->CMEXP == EES->EES_PREEMB
            EW2->(DBDELETE())
            EW2->(DbSkip())
         EndDo
      EndIf
      
   EndIf

   EW2->(RecLock("EW2",.T.))
   AvReplace("Work","EW2")
   EW2->(MsUnLock())

ElseIf nTipo = 2

   FWRITE(nArq,CHR(13)+CHR(10))//FINAL DE LINHA

EndIf

Return .T.


*----------------------------------------------------*
Static Function IntMS_AADD(cCampo,cGrvTXT,cnGrvWork)
*----------------------------------------------------*

AADD(aDadosMS,{cCampo,cGrvTXT,cnGrvWork})

RETURN .T.


*----------------------------------------------------*
Static Function IntMSGrava(cCampo,cGrvTXT,cnGrvWork)
*----------------------------------------------------*
IF cCampo # "EW2_FILIAL"
   Work->(FIELDPUT( FIELDPOS(cCampo) , IF(cnGrvWork=NIL,cGrvTXT,cnGrvWork) ))
ENDIF

IF nTipo = 2
   FWRITE(nArq,cGrvTXT+CHR(9))
ENDIF

cnGrvWork:=NIL

RETURN .T.


*--------------------------------------------*
Static Function Conv(nInf,cTipo,nInt,nDec)
*--------------------------------------------*

IF cTipo == "N"                    

   cnGrvWork:=nInf//Gravacao do Work
   cGrvTXT  :=STR(nInf,nInt+nDec+1,nDec)
   cGrvTXT  :=STRTRAN(cGrvTXT,".",",")

ELSEIF cTipo == "DA"//AAAAMMAA

   cGrvTXT  :=Str(Year(nInf),4,0)+Substr(dtoc(nInf),04,02)+Substr(dtoc(nInf),01,02)	
   cnGrvWork:=VAL(cGrvTXT) //Gravacao do Work

ELSEIF cTipo == "D"

   cGrvTXT:=Substr(dtoc(nInf),01,02)+Substr(dtoc(nInf),04,02)+Str(Year(nInf),4,0)

ENDIF
	
Return cGrvTXT//Gravacao do TXT


*------------------------------------------------------------*
STATIC FUNCTION GerTCQuery(cQuery,cAlias)
*------------------------------------------------------------*

cQuery := ChangeQuery(cQuery)
nCod := FCREATE("cQuery.TXT")

IF nCod # -1
   FWrite(nCod,cQuery)
   FClose(nCod)
ENDIF

IF SELECT(cAlias) # 0
   (cAlias)->(DBCLOSEAREA())
ENDIF

TcQuery cQuery ALIAS (cAlias) NEW

IF !USED()
   MSGSTOP("Nao foi possível executar a QUERY : "+ALLTRIM(cQuery)+", Verificar Arquivo: cQuery.TXT")
   RETURN .F.
ENDIF

IF (cAlias)->(EOF()) .AND. (cAlias)->(BOF())
   MSGSTOP("Não foram encontrados registros que correspondam aos critérios de seleção.", "Aviso")
   RETURN .F.
ENDIF

RETURN .T.


*------------------------------*
STATIC FUNCTION INTMSBOX()
*------------------------------*

IF nTipo = 1
   oRadio2:ENABLE()
   oGet:DISABLE()  
ELSEIF nTipo = 2
   oGet:ENABLE()
   oRadio2:DISABLE()  
ENDIF

RETURN .T.


//Programa...: EECINTOLMS() (Ultima funcao do programa)
//Autor......: Alex Wallauer (AWR)
//Data.......: 07/07/2006
//Parametros.: nOLTipo ==> 1 = Banco de Dados , 2 = Arquivo texto
//Objetivo...: Gerar dados para MASTERSAF na gravacao da Nota Fiscal (OnLine), sem tela, só do processo posicionado
*---------------------------------------------------*
User Function EECINTOLMS(nOLTipo)
*---------------------------------------------------*

Local nSeq:=1

Private nTipo  := nOLTipo//Tipo da integracao => 1 = Banco de Dados , 2 = Arquivo texto
Private cArqDBF:= "" , carqtxt:=""
Private dDtIni := ctod("")                  
Private dDtFim := ctod("")
Private lEnviados:= .F.//Controle de processos enviados ou nao enviados

IF nTipo = 2
   
   cDir := GetMv("MV_AVG0175",,AllTrim(GetSrvProfString("StartPath","")))
   cArqTXT := Alltrim(cDir) + "\" + "INTFIS_EEC_" + Conv(Date(),"D") + "_" + AllTrim(str(nSeq)) + ".TXT" + SPACE(100)
   DO While File(ALLTRIM(cArqTXT))
      nSeq++
      cArqTXT := Alltrim(cDir) + "\" + "INTFIS_EEC_" + Conv(Date(),"D") + "_" + AllTrim(str(nSeq)) + ".TXT" + SPACE(100)
   Enddo   

ENDIF

lOK:=.F.
Processa({|| LOK:=LeDados(.T.,EEC->EEC_PREEMB) },"Gerando arquivo de integracao fiscal")

IF !LOK
   Ferase(cArqTxt)
ENDIF

IF SELECT("Work") # 0
   Work->(E_EraseArq(cArqDBF))
ENDIF

RETURN .F.
                                                         

/*
Função: IntFCONVM(nValor,dDataNf)
Parametros: nValor = Valor em reais a ser convertidos para dolar   
            dDataNf = Data de emissão da nota fiscal
            nDecimais = Numero de casas decimais para arredondamento.
Retorno: valor da mercadoria em dolar
Objetivo: Converter o valor da mercadoria da nota fiscal que está em reais para o valor em dolar.
Autor: Julio de Paula Paz
Data/Hora: 15/12/2008 - 12:05
Observações:
*/
*---------------------------------------------------*
Static Function IntFConvM(nValor,dDataNf,nDecimais)
*---------------------------------------------------*

Local nValorConv, cMoeDolar, nTaxa  

Default nDecimais := 2

Begin Sequence
   cMoeDolar := BuscaDolar()
   If Empty(cMoeDolar) 
      cMoeDolar := "US$"
   EndIf
   nTaxa := BuscaTaxa(cMoeDolar,dDataNf,.T.,.F.,.T.)
   nValorConv := Round(nValor / nTaxa,nDecimais)
    
End Sequence

Return nValorConv
