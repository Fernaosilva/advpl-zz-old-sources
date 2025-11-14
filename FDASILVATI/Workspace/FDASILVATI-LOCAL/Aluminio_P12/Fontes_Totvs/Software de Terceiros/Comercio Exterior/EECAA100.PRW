#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "EECAA100.ch"
/*
    Programa : EECAA100.PRW
    Autor    : Heder M Oliveira    
    Data     : 19/07/99 16:34
    Revisao  : 19/07/99 16:34
    Uso      : Relacao/Impressao via Crystal
*/

#include "EEC.CH"
                     
/*
Funcao      : EECAA100()
Parametros  : Nenhum
Retorno     : .T.
Objetivos   : executar axcadastro
Autor       : Heder M Oliveira
Data/Hora   :
Revisão     : Clayton Fernandes - 29/03/2011
Obs         : Adaptação do Codigo para o padrão MVC
*/
Function EECAA100()   
Local lRet:=.T.,cOldArea:=Select()
Private aMemos:={{"EEA_CODMEM","EEA_OBS"}}
Private oUpdAtu

// BAK - Tratamento para carga padrão da tabela EEA 19/08/2011
If FindFunction("AvUpdate01")
   oUpdAtu := AvUpdate01():New()
EndIf

If ValType(oUpdAtu) == "O" .AND. &("MethIsMemberOf(oUpdAtu,'TABLEDATA')") .AND. Type("oUpdAtu:lSimula") == "L"
   If ChkFile("EEA")
      oUpdAtu:aChamados := {{nModulo,{|o| EDadosEEA(o)}}}
      oUpdAtu:Init(,.T.)
   EndIf
EndIf

If !EasyCallMVC("MVC_EECAA100",1)//crf
 
//   Local lRet:=.T.,cOldArea:=Select()
//   Private aMemos:={{"EEA_CODMEM","EEA_OBS"}}
   Begin Sequence
      // AxCadastro("EEA",AnsitoOem(STR0001)) //"Configurar Documentos/Relatórios"
      AxCadastro("EEA",AnsitoOem(STR0038),,"AA100ValAtv()") // By JBJ 13/08/02 - 9:09 //"Atividades/Documentos"
   End Sequence
   dbselectarea(cOldArea)

EndIf
Return lRet

/*
    Funcao   : EEA_VALID(cCPO)
    Autor    : CAF    
    Data     : 
    Revisao  : 
    Uso      : 
    Recebe   :
    Retorna  :

*/
Function EEA_Valid(cCpo)
Local aArquivos := {}
Local lRet := .T.
Local cProcura 
Local nCont
Local nAchou 
   
Begin Sequence
   DO CASE
      CASE cCpo == "EEA_ARQUIV"
         IF ! FILE(DirRpt01()+"\"+ALLTRIM(M->EEA_ARQUIV))
            MsgStop(STR0002+DirRpt01()+"\"+ALLTRIM(M->EEA_ARQUIV)+STR0003,STR0004) //"Arquivo: "###" não existe !"###"Atenção"
            lRet := .F. 
         Endif
        
         //DFS - 14/11/2008
         // Criado campo para permitir inclusão de arquivos adicionais para impressão de relatório.
         If EEA->(FieldPos("EEA_ARQADI")) > 0
            If AllTrim(M->EEA_ARQUIV) == AllTrim(M->EEA_ARQADI) // Verifica se o arquivo principal é igual ao adicional
               MsgInfo(STR0054, STR0052) //"Arquivo já informado no item adicional", "Aviso".
               lRet := .F.
               Break 
            Endif
         EndIf
      CASE cCpo == "EEA_ARQADI"
         If Empty(M->EEA_ARQUIV) //Verifica se o Arquivo principal foi digitado, para deixar anexar outros arquivos
            MsgInfo(STR0051, STR0052) //"Arquivo principal ainda não informado", "Aviso".
            lRet := .F.
            Break
         EndIf
     
      If M->EEA_ARQADI # NIL
         aArquivos := AA100Split(M->EEA_ARQADI)
      Endif
      
   For nCont := 1 to (Len (aArquivos) -1)
      cProcura := aArquivos [nCont]                
      nAchou := aScan(aArquivos, cProcura, nCont+1, (Len (aArquivos))) // Verifica se não foi repetido nenhum arquivo
     If nAchou # 0                                                     // no campo Arqs Adicional
        MsgInfo ("O Arquivo "+ cProcura+", na posição " + AllTrim(Str(nAchou));
         +" já existe na posição " + AllTrim(Str(nCont))+ ".")
        lRet := .F.
        Break
     End If
   Next
     
   For nCont := 1 to Len(aArquivos)  
         If AllTrim(M->EEA_ARQUIV) == aArquivos [nCont] //Verifica se os arquivos digitados no campo Arquivo e Arqs Ad são iguais
            MsgInfo(STR0053, STR0052) //"Arquivo já existente na aba Principal. Favor inserir um arquivo novo.", "Aviso".
            lRet := .F.
            Break 
         Endif
         IF !FILE(DirRpt01()+"\"+(aArquivos [nCont]))
         	MsgStop(STR0002+DirRpt01()+"\"+(aArquivos[nCont])+STR0003,STR0004) //"Arquivo: "###" não existe !"###"Atenção"
            lRet := .F.   
            Break
         Endif      
            
   Next        
    
      ENDCASE
End Sequence

Return lRet

/*
    Funcao   : EECAA101(cIDIOMA,cTIPDOC,cFASE,cPAIS,lMENU)
    Autor    : Heder M Oliveira    
    Data     : 19/07/99 16:40
    Revisao  : 19/07/99 16:40
    Uso      : Permitir escolha de documentos p/impressao
    Recebe   : Idioma
    Retorna  : NIL
*/
Function EECAA101(cIDIOMA,cTIPDOC,cFASE,cPAIS,lMENU,cProces)
   Local lRET:=.T.,nOldArea:=Select()
   Local oDLGID,nOpcao:=0,oIDIOMA,oTIPDOC,oFASE
   Local aBOXIDIOMA:=COMBOSX5("ID"),aBOXDOCUM:=COMBOSX5("YD",.F.),aBOXFASE:=COMBOX3BOX("EEA_FASE")
   Local nLINHA:=1.5,nLINDLG:=22//AOM - 16/07/2011 - Alterado o tamanho versao M11.5
   Local oCbxTipDoc, oCbxFase, oCbxId, oGetPais
   Local lTipDoc := Empty(cTipDoc)
   
   Local bOk := {|| nOpcao := 1,oDLGID:END()} 
   Local bCancel := {|| oDlgID:End() }
   Local cPict := ""
   Local cCodId   := UPPER(AvKey(GetMV("MV_AVG0035",,"PORT."),"X5_CHAVE"))
   Local oPrc
   
   DEFAULT cTIPDOC:=aBOXDOCUM[2]  //ISS - 23/10/10 - Alterado o tipo de documento padrão, de "carta" para "documento"
   DEFAULT cPAIS  :=STR0005 //"Não Definido"
   DEFAULT lMENU  := .F. //nao foi chamado diretamente do MENU
   
   DEFAULT cPROCES:=SPACE(AVSX3("EEC_PREEMB",AV_TAMANHO))
   
   Private cPROCESSO := cPROCES //EECAAF3 acessa o dado membro cPROCESSO
   Private cProcOld := cProcesso, lDocs:=.T.
   Private cSXBID := AvKey(cCodId+"-"+Tabela("ID",cCodId),"EE4_IDIOMA") //SVG - 22/03/2011 - 
   Private cIdiRel  // GFP - 29/05/2012 - Idioma do Relatório
   
   If Select("Header_p") = 0
      AbreEEC()
   EndIf
    
   DEFAULT cIDIOMA:= CSXBID //aBOXIDIOMA[1]

   IF cFASE == NIL
      cFASE := aBOXFASE[1]
   ELSEIF cFASE = OC_EM
      aBOXFASE := {aBOXFASE[3]}
      cFase := aBoxFase[1]
   ELSEIF cFASE = OC_PE
      aBOXFASE := {aBOXFASE[2]}
      cFase := aBoxFase[1]
   ENDIF
   
   IF ( lMENU )
      nLINDLG:=25//AOM - 16/07/2011 - Alterado o tamanho versao M11.5
   ENDIF

   Private oUpdAtu
   // BAK - Tratamento para carga padrão da tabela EEA - 19/08/2011
   If FindFunction("AvUpdate01")
      oUpdAtu := AvUpdate01():New()
   EndIf

   If ValType(oUpdAtu) == "O" .AND. &("MethIsMemberOf(oUpdAtu,'TABLEDATA')") .AND. Type("oUpdAtu:lSimula") == "L"
      If ChkFile("EEA")
         oUpdAtu:aChamados := {{nModulo,{|o| EDadosEEA(o)}}}
         oUpdAtu:Init(,.T.)
      EndIf
   EndIf

   BEGIN SEQUENCE
      cPAIS += " "+POSICIONE("SYA",1,XFILIAL("SYA")+cPAIS,"YA_DESCR")
   
      nOpcao:=0
      
      DEFINE MSDIALOG oDlgID FROM 9,10 TO nLINDLG,60  TITLE STR0006 OF oMAINWND //"Seleção Para Impressão"
                      
         oPrc := TPanel():New(01,01,"",oDlgID,,,,,,oDlgID:nWidth,oDlgID:nHeight/2)
         oPrc:Align := CONTROL_ALIGN_ALLCLIENT
         		 
		 nLINHA:=0.5
         IF lMENU
            @ nLINHA,1 SAY STR0007 OF oPrc//"Processo"
            
            IF AvSx3("EE7_PEDIDO",AV_PICTURE) == AvSx3("EEC_PREEMB",AV_PICTURE)
               cPict := AvSx3("EEC_PREEMB",AV_PICTURE)
            Endif
            
            IF !Empty(cPict)
               @ nLINHA,7.2 MSGET cPROCESSO VALID AA101Val(oCbxFase,oCbxId,oGetPais,cFase,lMenu) F3 "EYC" SIZE 90,10 OF oPrc PICTURE cPict
            Else
               @ nLINHA,7.2 MSGET cPROCESSO VALID AA101Val(oCbxFase,oCbxId,oGetPais,cFase,lMenu) F3 "EYC" SIZE 90,10 OF oPrc
            Endif

            nLINHA+=1.2
         ENDIF
            
         @ nLINHA,1 SAY STR0008 OF oPrc //"Idioma"
         @ nLINHA,7.2 COMBOBOX oCbxId VAR cIDIOMA ITEMS aBOXIDIOMA SIZE 90,40 OF oPrc
         nLINHA+=1.2
            
         @ nLINHA,1 SAY STR0009  OF oPrc //"Tipo de Documento"
         @ nLINHA,7.2 COMBOBOX oCbxTipDoc VAR cTIPDOC ITEMS aBOXDOCUM SIZE 90,40 OF oPrc
         nLINHA+=1.2
            
         IF ! lTipDoc
            oCbxTipDoc:Disable()
         Endif
            
         @ nLINHA,1 SAY STR0010  OF oPrc //"Fase"
         @ nLINHA,7.2 COMBOBOX oCbxFase VAR cFASE ITEMS aBOXFASE SIZE 90,40 OF oPrc
         nLINHA+=1.2
         
         IF !Empty(cFase) .And. !lMenu
            oCbxFase:Disable()
         Endif
         
         @ nLINHA,1 SAY STR0011  OF oPrc //"País"
         @ nLINHA,7.2 MSGET oGetPais VAR cPAIS WHEN .F. SIZE 90,10 OF oPrc

      ACTIVATE MSDIALOG oDlgID CENTERED ON INIT EnchoiceBar(oDlgID,bOk,bCancel)
      
      cIdiRel := cIdioma  // GFP - 29/05/2012 - Idioma do Relatório
         
      // ** by JBJ - 23/11/2001 - 11:04
      IF nOpcao = 1
         CURSORWAIT()

         Private cChosenFase := cFase //JPM - 25/08/05 - para que a AvTelaGets possa utilizar a variável.

         Do while lDocs  
            AA101DOCS(cIDIOMA,cTIPDOC,cFASE,LEFT(cPAIS,AVSX3("YA_CODGI",AV_TAMANHO)),cPROCESSO)               
         EndDo         
         
         
         // ** by JBJ - 26/11/2001 - 17:36         
         /*
         If lMenu .Or. cTipDoc = aBOXDOCUM[3] 
            Do while lDocs  
               AA101DOCS(cIDIOMA,cTIPDOC,cFASE,LEFT(cPAIS,AVSX3("YA_CODGI",AV_TAMANHO)),cPROCESSO)               
            EndDo
         Else                          
            AA101DOCS(cIDIOMA,cTIPDOC,cFASE,LEFT(cPAIS,AVSX3("YA_CODGI",AV_TAMANHO)),cPROCESSO)
         EndIf
         */
         
         CursorArrow()
      ELSE
         BREAK
      ENDIF      
      
   END SEQUENCE
   
   CursorArrow()
   DBSELECTAREA(nOLDAREA)
   
RETURN lRET

/*
    Funcao   : AA101Val
    Autor    : Cristiano A. Ferreira
    Data     : 15/09/1999 16:39
    Uso      : Consistencias da funcao EECAA101
    Recebe   : oCbx
    Retorna  : .T./.F.
*/
Static Function AA101Val(oCbx,oCbx1,oGet,cFase,lMenu)

Local lRet := .T.
Local lAll := .F.
Local nItem := 0
Local cPais := ""

Default cFase := " "
Default lMenu := .f.

Begin Sequence
   
   IF lMenu
      IF EE7->(dbSeek(xFilial()+cProcesso)) .And. EE7->EE7_STATUS != ST_PC
         cFase := OC_PE
         IF EEC->(dbSeek(xFilial()+cProcesso)) .And. EEC->EEC_STATUS != ST_PC
            lAll := .T.
         Endif
      Else
         IF EEC->(dbSeek(xFilial()+cProcesso)) .And. EEC->EEC_STATUS != ST_PC
            cFase := OC_EM
         Else
            // Nao encontrou o processo EE7/EEC/EEL           
            Help(" ",1,"AVG0000621") // MsgStop("Processo não encontrado ou cancelado !","Aviso")
            lRet := .f.
            Break
         Endif
      Endif
   Else
      IF cFase == OC_PE
         IF ! (EE7->(dbSeek(xFilial()+cProcesso)) .And. EE7->EE7_STATUS != ST_PC)
            Help(" ",1,"AVG0000621") // MsgStop("Processo não encontrado ou cancelado !","Aviso")
            lRet := .f.
            Break
         Endif
      Elseif cFase == OC_EM
         IF ! (EEC->(dbSeek(xFilial()+cProcesso)) .And. EEC->EEC_STATUS != ST_PC)
            Help(" ",1,"AVG0000621") // MsgStop("Processo não encontrado ou cancelado !","Aviso")
            lRet := .f.
            Break
         Endif   
      Endif
   Endif
   
   IF cProcOld == cProcesso
      Break
   Endif
   
   cProcOld := cProcesso
   
   IF lMenu
      // *** ComboBox com as Fases ...
      IF lAll
         Eval(oCbx:bSetGet,Left(oCbx:aItems[1],1))
         oCbx:Refresh()
         oCbx:Enable()
      Else
         Eval(oCbx:bSetGet,Left(oCbx:aItems[IF(cFase==OC_PE,1,2)+1],1))
         oCbx:Refresh()
         oCbx:Disable()
      Endif
   Endif
   
   do Case
      Case cFase == OC_PE
         nItem := aScan(oCbx1:aItems,{|x| EE7->EE7_IDIOMA == AVKEY(x,"EE7_IDIOMA")})
         cPais := POSICIONE("SA1",1,XFILIAL("SA1")+EE7->EE7_IMPORT+EE7->EE7_IMLOJA,"A1_PAIS")
         oGet:cText(cPais+" "+BuscaPais(cPais))
         oGet:Refresh()
      Case cFase == OC_EM
         nItem := aScan(oCbx1:aItems,{|x| EEC->EEC_IDIOMA == AVKEY(x,"EEC_IDIOMA")})
         cPais := EEC->EEC_PAISET
         oGet:cText(cPais+" "+BuscaPais(cPais))
         oGet:Refresh()
   End Case

   IF nItem != 0 // ComboBox de Idiomas ...
      Eval(oCbx1:bSetGet,oCbx1:aItems[nItem])
      oCbx1:Refresh()
   Endif

End Sequence

Return lRet

/*
    Funcao   : AA101DOCS(cIDIOMA,cTIPDOC,cFASE,cPAIS)
    Autor    : Heder M Oliveira
    Data     : 20/07/99 12:30
    Revisao  : 20/07/99 12:30
    Uso      : Gerar work com documentos
    Recebe   :
    Retorna  :
*/

FUNCTION AA101DOCS(cIDIOMA,cTIPDOC,cFASE,cPAIS,cPROCES)
   LOCAL lRET:=.T.,bCONDFASE:=IF(LEFT(cFASE,1) =="1",{||.T.},{||LEFT(EEA->EEA_FASE,1) $ cSim .Or. LEFT(cFASE,1) == LEFT(EEA->EEA_FASE,1) })
   LOCAL Tb_Campos := {},lInverte := .F.,cMarca := GetMark(),cARQWORK,oDLGIM,nOLDAREA:=SELECT()
   LOCAL aSemSx3 := { { "WKFLAG" ,"C",2,0 },;
                      {"WKPAISEX","C",3,0},{"WKIDPROC","C",AVSX3("EEA_IDIOMA",AV_TAMANHO),0},;
                      {"WKIDPAIS","C",AVSX3("EEA_IDIOMA",AV_TAMANHO),0}}
   LOCAL oMARK,nINC
   LOCAL nOpcao := 0,lIMPRESSO:=.F.,bCONDDOC,aExecutar:={STR0012,STR0013,STR0014,STR0015} //"&Reimprimir"###"&Substituir"###"&Criar Novo"###"&Cancelar"
   LOCAL cINDEX2
   Local aOrdImp
   
   Local bBotao1:={||cExecutar:=aExecutar[1], nOpcao:=1, oDLGID:END()}  //reimprimir
   Local bBotao2:={||cExecutar:=aExecutar[2], nOpcao:=2, oDLGID:END()}  //substituir
   Local bBotao3:={||cExecutar:=aExecutar[3], nOpcao:=3, oDLGID:END()}  //criar novo
   Local bBotao4:={||nOpcao:=4, oDLGID:END()}                           //cancelar
   
   Local cTit:="", cFased
   Local cExecutar:=aExecutar[4]
   
   Local lVezes := .T.
 
   PRIVATE aCAMPOS:=ARRAY(EEA->(FCOUNT())),aHEADER[0]
   PRIVATE cSEQREL

   Private nIncCod := .T. // Inclusão do Código da Norma 
   Private lImpNor := .F. // Imprime norma 

   Private oUpdAtu

   // BAK - Tratamento para carga padrão da tabela EEA - 19/08/2011
   If FindFunction("AvUpdate01")
      oUpdAtu := AvUpdate01():New()
   EndIf

   If ValType(oUpdAtu) == "O" .AND. &("MethIsMemberOf(oUpdAtu,'TABLEDATA')") .AND. Type("oUpdAtu:lSimula") == "L"
      If ChkFile("EEA")
         oUpdAtu:aChamados := {{nModulo,{|o| EDadosEEA(o)}}}
         oUpdAtu:Init(,.T.)
      EndIf
   EndIf

   
   // GFP - 24/09/2012 - Ajuste no registro 89 - Packing List (Modelo 3)
   If EEA->(DbSeek(xFilial("EEA")+AvKey("89","EEA_COD"))) .AND. EEA->EEA_RDMAKE <> 'EXECBLOCK("EECPEM55",.F.,.F.)'
      If EEA->(RecLock("EEA",.F.))
         EEA->EEA_RDMAKE := ""
         EEA->EEA_RDMAKE := 'EXECBLOCK("EECPEM55",.F.,.F.)'
         EEA->(MsUnlock())
      EndIf
   EndIf
   
   // GFP - 03/10/2012
   If EEA->(DbSeek(xFilial("EEA")+AvKey("28","EEA_COD")))
      Do While EEA->(!Eof()) .AND. EEA->EEA_COD == AvKey("28","EEA_COD")
         If EEA->EEA_IDIOMA <> AvKey("INGLES-INGLES","EEA_IDIOMA") .AND. EEA->(RecLock("EEA",.F.))
            EEA->(DBDELETE())
            EEA->(MsUnlock())
         EndIf
         EEA->(DbSkip())
      EndDo
   EndIf
   
   BEGIN SEQUENCE 
      
      If Select("WorkID") <> 0    // GFP - 10/10/2012
         WorkID->(DbCloseArea())
      EndIf

      cArqWork:=E_CriaTrab("EEA",aSemSX3,"WorkID")
      IndRegua("WorkID",cARQWORK+OrdBagExt(),"EEA_COD")
      
      cINDEX2 := CriaTrab(,.f.)
      IndRegua("WorkId",cINDEX2+OrdBagExt(),"EEA_TITULO")
      
      Set Index To (cARQWORK+OrdBagExt()),(cINDEX2+OrdBagExt())
      
	  dbSelectArea("EEA")
      Tb_Campos := {}
      
      // ** by JBJ - 23/11/2001 9:18
      //AADD(Tb_Campos,{"WKFLAG"  ,""," "})       
      
      AADD(Tb_Campos,{"EEA_COD" ,"",STR0016}) //"Cód. Documento"
      AADD(Tb_Campos,{"EEA_TITULO","",STR0017}) //"Documento"
      AADD(Tb_Campos,{{||BSCXBOX("EEA_FASE",WORKID->EEA_FASE)},"",STR0010}) //"Fase"
      AADD(TB_CAMPOS,{"WKPAISEX","",STR0018}) //"País Entrega Exige?"
      AADD(TB_CAMPOS,{"WKIDPROC","",STR0019}) //"Idioma Selecionado"
      AADD(TB_CAMPOS,{"WKIDPAIS","",STR0020}) //"Idioma País Entrega"
      AADD(TB_CAMPOS,{"EEA_IDIOMA","",STR0021}) //"Idioma Documento"
      AADD(TB_CAMPOS,{{|| IF(WorkId->EEA_CNTLIM $ cSim,STR0022,STR0023)},"",STR0024}) //"Sim"###"Nao"###"Controle Impressão"

      If WorkId->(FieldPos("EEA_IMPINV")) # 0 .And. EECFlags("INVOICE") // By OMJ - 14/06/2005 - Opcao de Impressao por Invoice
         AADD(TB_CAMPOS,{{|| IF(WorkId->EEA_IMPINV $ cSim,STR0022,STR0023)},"",STR0042})  //"Sim"###"Nao"###"Impr. por Invoice"
      EndIf
            
      cIDIOMA:= AVKey(cIDIOMA,"EEA_IDIOMA")
      cTIPDOC:= AVKey(cTIPDOC,"EEA_TIPDOC")
	  
      //TRP-13/12/07- Acerto na condição para busca de documentos/cartas/relatórios/atividades em determinado idioma.
      bCONDDOC:=IF(LEFT(cTIPDOC,1)=="1",; // 1=Fax; 2=Documento; 3=Relatorio; 4=Atividade
                  {||cTIPDOC == EEA->EEA_TIPDOC .AND.; // Listará apenas os registros do tipo FAX
                                cIdioma == EEA->EEA_IDIOMA},; // Listará apenas os registros no idioma selecionado
                  {||Left(cTIPDOC,1) == Left(EEA->EEA_TIPDOC,1) .AND.; // Listará apenas os registros de mesmo tipo(1,2,3 e 4)
                                cIdioma == EEA->EEA_IDIOMA}) // Listará apenas os registros no idioma selecionado

      EEA->(DBSETORDER(1))
      IF !EEA->(DBSEEK(xFilial("EEA")))
         HELP(" ",1,"AVG0000061")
      ENDIF
      
      CursorWait()
      

     // EE1->(DBSETORDER(1)) //FILIAL+TIPORELAC+PAIS+DOCUMENTO+TIPMEN   - AOM - 16/04/2010
      //If !EE1->(DBSEEK(XFILIAL("EE1")+TR_ARQ+cPAIS))
         //carregar work com documentos
         EE1->(DBSEEK(XFILIAL("EE1")+TR_ARQ+cPAIS))
         Do WHILE !EEA->(EOF()) .AND. EEA->EEA_FILIAL == xFilial("EEA")
            // ** By JBJ - 21/08/03 - 11:51 - (Verifica se o documento está ativo...)
            If EEA->EEA_ATIVO $ cNao
               EEA->(DbSkip())
               Loop
            EndIf

            IF ( EVAL(bCONDFASE) .AND. EVAL(bCONDDOC) )
              WorkID->(DBAPPEND())                    

               /*** Inicio Alteraçao OMJ - 10/06/2005 ***/
               /*** Impressao de Doc. por Invoice     ***/         

               //WORKID->EEA_COD    := EEA->EEA_COD
               //WORKID->EEA_ARQUIV := EEA->EEA_ARQUIV
               //WORKID->EEA_CNTLIM := EEA->EEA_CNTLIM
               //WORKID->EEA_TITULO := EEA->EEA_TITULO //MSMM(EEA->EEA_CODMEM,35,1)
               //WORKID->EEA_RDMAKE := EEA->EEA_RDMAKE
               //WORKID->EEA_FASE   := EEA->EEA_FASE
               //WORKID->EEA_IDIOMA := EEA->EEA_IDIOMA
               AvReplace("EEA","WorkId")
         
               // BAK - Retirado para que este tratamento da chamada do RDMAKE seja realizada no fonte EECPEM55_RDM - 29/07/2011
               // SVG - 27/07/2011 - Ajuste no packing list modelo 3 
               //If AllTrim(EEA->EEA_COD) == "87" .And. !("EECPEM54" $ EEA->EEA_RDMAKE )
               //   RECLOCK("EEA",.F.)
               //   EEA->EEA_RDMAKE:="EXECBLOCK("+'"EECPEM54"'+",.F.,.F.)"
               //   MSUNLOCK()
               //   WORKID->EEA_RDMAKE :="EXECBLOCK("+'"EECPEM54"'+",.F.,.F.)"
               //EndIf

               /*** Fim Alteraçao OMJ - 10/06/2005    ***/
               /*** Impressao de Doc. por Invoice     ***/         
            
               WORKID->WKFLAG     := ""
               WORKID->WKPAISEX   := STR0025 //"Não"
               WORKID->WKIDPROC   := cIDIOMA
               WORKID->WKIDPAIS   := POSICIONE("SYA",1,XFILIAL("SYA")+cPAIS,"YA_IDIOMA")
            ENDIF
            EEA->(DBSKIP())
         ENDDO 
       
      //Else
      
         //carregar work com documentos exigidos pelo pais    
         WHILE (XFILIAL("EE1")==EE1->EE1_FILIAL .AND. TR_ARQ == EE1->EE1_TIPREL .AND. cPAIS == EE1->EE1_PAIS )        
            IF ( !WORKID->(DBSEEK(EE1->EE1_DOCUM)) )
               EEA->(DBSETORDER(1))  //DOCUMENTO + TIPO + IDIOMA
               IF EEA->(DBSEEK(xFilial("EEA" )+EE1->EE1_DOCUM+cTIPDOC+AVKey(POSICIONE("SYA",1,XFILIAL("SYA")+cPAIS,"YA_IDIOMA"),;
                  "EEA_IDIOMA")))

                  If EEA->EEA_ATIVO $ cNao
//                     EEA->(DbSkip())//Acb - 01/09/2010
                     EE1->(DbSkip())
                     Loop
                  EndIf
                  
                  IF ( EVAL(bCONDFASE) )
                     WorkID->(DBAPPEND())

                     /*** Inicio Alteraçao OMJ - 10/06/2005 ***/
                     /*** Impressao de Doc. por Invoice     ***/         

                     //WORKID->EEA_COD    := EEA->EEA_COD
                     //WORKID->EEA_ARQUIV := EEA->EEA_ARQUIV
                     //WORKID->EEA_CNTLIM := EEA->EEA_CNTLIM
                     //WORKID->EEA_TITULO := EEA->EEA_TITULO //MSMM(EEA->EEA_CODMEM,35,1)
                     //WORKID->EEA_RDMAKE := EEA->EEA_RDMAKE
                     //WORKID->EEA_FASE   := EEA->EEA_FASE
                     //WORKID->EEA_IDIOMA := EEA->EEA_IDIOMA
                     AvReplace("EEA","WorkId")
                     
                     // BAK - Retirado para que este tratamento da chamada do RDMAKE seja realizada no fonte EECPEM55_RDM - 29/07/2011
                     // SVG - 27/07/2011 - Ajuste no packing list modelo 3 
                     //If AllTrim(EEA->EEA_COD) == "87" .And. !("EECPEM54" $ EEA->EEA_RDMAKE )
                     //   RECLOCK("EEA",.F.)
                     //   EEA->EEA_RDMAKE:="EXECKBLOCK("+'"EECPEM54"'+",.F.,.F.)"
                     //   MSUNLOCK()
                     //   WORKID->EEA_RDMAKE :="EXECKBLOCK("+'"EECPEM54"'+",.F.,.F.)"
                     //EndIf
                     /*** Fim Alteraçao OMJ - 10/06/2005    ***/
                     /*** Impressao de Doc. por Invoice     ***/  
               
                     /*** Fim Alteraçao OMJ - 10/06/2005    ***/
                     /*** Impressao de Doc. por Invoice     ***/         
            
                     //WORKID->WKFLAG     := cMARCA          //enviar marcado
                     WORKID->WKPAISEX   := STR0022 //"Sim"
                     WORKID->WKIDPROC   := cIDIOMA
                     WORKID->WKIDPAIS   := POSICIONE("SYA",1,XFILIAL("SYA")+cPAIS,"YA_IDIOMA")
                  ENDIF
               ENDIF
            ELSE
               //WORKID->WKFLAG     := cMARCA          //enviar marcado
               WORKID->EEA_IDIOMA := cIDIOMA
               WORKID->WKPAISEX   := STR0022 //"Sim"
               WORKID->WKIDPAIS   := POSICIONE("SYA",1,XFILIAL("SYA")+cPAIS,"YA_IDIOMA")
            ENDIF
            EE1->(DBSKIP(1))
         EndDo
      //EndIf
      CursorArrow()
      
      WORKID->(DBSETORDER(2))
      WORKID->(DBGOTOP())
      
      IF WORKID->(BOF())
         HELP(" ",1,"AVG0000061")
         lRET:=.F.
         lDOCS := .F.
         BREAK
      ENDIF
      
      lDocs:=.F.           
      // DEFINE MSDIALOG oDlgIM FROM 9,10 TO 20,80  TITLE "Documentos" OF oMAINWND
      DEFINE MSDIALOG oDlgIM TITLE STR0026 FROM DLG_LIN_INI,DLG_COL_INI TO DLG_LIN_FIM,DLG_COL_FIM OF oMainWnd PIXEL //"Documentos"
          
         //CRF - 01/10/10 - 16:05
         TB_Campos := AddCpoUser(TB_Campos,"EEA","2")

         oMark := MsSelect():New("WORKID",,,TB_Campos,,,PosDlg(oDlgIM))                  
                  
         // ** by JBJ 23/11/2001 9:40
         //oMark := MsSelect():New("WORKID","WKFLAG",,TB_Campos,@lInverte,@cMarca,PosDlg(oDlgIM))
 	     
 	     oMARK:bAVAL:={||WORKID->WKFLAG:=cMARCA,EVAL(bOK)}                            
         oMark:oBrowse:Align:= CONTROL_ALIGN_ALLCLIENT //wfs
         bOk := {|| nOpcao := 1, WORKID->WKFLAG:=cMARCA, oDLGIM:END(),lDocs:=.T.}
         bCancel := {|| oDlgIM:End(), lDocs:=.f.} 

         oDlgIM:lMaximized := .T.  // By JPP - 19/10/2006 - 14:00 - Para exibir a barra de rolagem horizontal
      ACTIVATE MSDIALOG oDlgIM ON INIT EnchoiceBar(oDlgIM,bOk,bCancel)           
      
      IF (nOPCAO <> 1)
         Break
      ENDIF
      
      // alterado por Cristiane C Figueiredo em 29/05/2000 ref a reimpressao
      // alterado por Cristiane C Figueiredo em 15/06/2000 ref a Fase 
      if substr(cFase,1,1) == "1"
         cFase := WORKID->EEA_FASE
      endif
      // fim da alteracao de 15/06/2000 feita por CCF
      
      Do Case 
    	 CASE substr(cFase,1,1) == "2"
    	 	cFased := "1"
    	 CASE substr(cFase,1,1) == "3"
    	 	cFased := "2"
    	 CASE substr(cFase,1,1) == "1"
    	 	cFased := "3"
    	 CASE substr(cFase,1,1) == "4"
    	 	cFased := "4"
      End Case
      
      IF ( WORKID->EEA_CNTLIM $ cSim )
         aOrdImp := saveord("SY0")
         SY0->(DBSETORDER(4))
         IF SY0->(DBSEEK(XFILIAL("SY0")+cPROCES+cFased+WORKID->EEA_COD))
            nOpcao := 0
            cTit   := AllTrim(Workid->EEA_TITULO) + " " + AllTrim(cProces)
            DEFINE MSDIALOG oDlgID FROM 9,10 TO 15,60  TITLE cTit OF oMAINWND
          
            @ 1.5,003 BUTTON aExecutar[1] SIZE 35,15 ACTION EVAL(bBotao1)
            @ 1.5,015 BUTTON aExecutar[2] SIZE 35,15 ACTION EVAL(bBotao2)
            @ 1.5,027 BUTTON aExecutar[3] SIZE 35,15 ACTION EVAL(bBotao3)
            @ 1.5,039 BUTTON aExecutar[4] SIZE 35,15 ACTION EVAL(bBotao4)
          
            ACTIVATE MSDIALOG oDlgID CENTERED
           
            IF (nOpcao == 1)
      	      AVRPTVIEW()
      		  BREAK
            ElseIf nOpcao == 2//Msgnoyes(OemtoAnsi("Confirma Cancelar?"),Oemtoansi("Aten‡Æo"))
               RECLOCK("SY0",.F.) 
               SY0->(DBDELETE())
               SY0->(MsUnlock())
            ELSEIF nOpcao == 4
               lRET:=.F.
               BREAK
            Endif    
         Endif
      Endif   
      
      //FIM DA ALTERACAO EM 29/05/2000 por CCF     
      
      //DFS - Verificar a quantidade de impressões informada no EEA
     /* If EEA->(FieldPos("EEA_QTDE")) == 0 .Or. WorkId->EEA_QTDE == 0
         lVezes:= 1
      Else
         lVezes:= //WorkId->EEA_QTDE
      EndIf */
      nIncCod := 1
      
      While lVezes == .T. //For nCont:= 1 To nVezes
         MsAguarde({|| MsProcTxt(STR0027), AA100CRW(cProces,cFased)}) //"Gerando Relatório ..." 
         
         nIncCod++         
         lVezes := lImpNor               
      EndDo
      
      //MsAguarde({|| MsProcTxt(STR0027), AA100CRW(cProces,cFased)}) //"Gerando Relatório ..." 
      
   ENDSEQUENCE
   
   WorkID->(E_EraseArq(cArqWork,cINDEX2))
   EEA->(DBSETORDER(1))
   DBSELECTAREA(nOLDAREA)

   CursorArrow()

RETURN lRET

/*
    Funcao   : AA100CRW
    Autor    : Cristiano A. Ferreira / Cristiane C. F.
    Data     : 14/08/2000 17:01
    Revisao  : 
    Uso      : Efetuar a chamada do Crystal
    Recebe   :
    Retorna  :

*/
Function AA100CRW(cProces,cFased)

Local aOrd2 := IF(Select("WorkDoc") > 0,SaveOrd({"WorkDoc"}),{})
Local lRet :=.t., lImpresso
Local cRpt, nInc, nRecEXB := 0
Local cPedido, cPreEmb   
Local nPos   
Local lCallCrw := .T.

Private aSeqRel := {}
Private lImprPadrao := .T.
Private c__Process := cProces
Private lEmbarque := .T.
Private lShowTela := .T.

/* JPM - 17/08/2007 - Define se é o novo tratamento de impressão por invoice onde é feita uma chamada de Crystal para cada invoice.*/
Private lNewImpInv := GetMv("MV_AVG0137",,.T.)

Begin Sequence

   If Select("Header_p") = 0
      AbreEEC()
   EndIf
   
   WORKID->(DBGOTOP())
   WHILE ( WORKID->(!EOF() ))
      IF ( !EMPTY(WORKID->WKFLAG))
      
         lCallCrw := AA100InvImp()
         
         If lImprPadrao
            lCallCrw := AA100ExeFunc(cProces)
         ElseIf HEADER_P->(BoF() .And. EoF()) .And. DETAIL_P->(BoF() .And. EoF()) // JPM - 15/09/05 - para não imprimir dados em branco
            lRet := .f.
            Break
         EndIf
         
         If !lCallCrw
            lRet := .F. 
            Break         
         EndIf
         
         /* JPM - 17/08/2007 - passado para função para ser chamado de 2 lugares.
         //forcar atualizacao
         HEADER_P->(DBCOMMIT())
         DETAIL_P->(DBCOMMIT())

         IF At(".RPT",Upper(WorkID->EEA_ARQUIV)) != 0
            cRpt := WORKID->EEA_ARQUIV
            // AvgCrw32 acrescenta o path do crystal
            IF AvgCrw32(cRpt,WorkId->EEA_TITULO,cSeqRel)
               lIMPRESSO:=.T.
            Endif
         Else
            IF At(".EXE",Upper(WorkID->EEA_ARQUIV)) != 0
               WINEXEC(ALLTRIM(GETMV("MV_CRYSTAL"))+WORKID->EEA_ARQUIV)
               lIMPRESSO:=.T.
            Endif
         Endif
         */

         /* JPM - no velho tratamento, a impressão é feita de uma vez 
                  para todas as invoices. */
         If !lNewImpInv .Or. lImprPadrao
            // ** JPM - Efetua a chamada do Crystal
            lIMPRESSO := AA100CallCrw()
         EndIf
         
         If At(".RPT",Upper(WorkID->EEA_ARQUIV)) != 0
            cRpt := WORKID->EEA_ARQUIV
         EndIf
         
         //gravar historico de documentos
         For nPos := 1 To Len(aSeqRel)
                     
            cSeqRel := aSeqRel[nPos][1] // Grava Historico separado para cada Invoice, se for escolhida essa opcao. 
                                        // By OMJ - 13/06/05
            c__Process := aSeqRel[nPos][2]
            c__Fased   := cFased
            If !lEmbarque
               c__Fased   := "I"
            EndIf
            
            IF ( lIMPRESSO )
         
               If nPos > 1
                  AVDelay(1) // Pra nao gravar a mesma chave no SY0 (Data/Hora). Erro no TOP.
               EndIf

               //E_HISTDOC(,WorkId->EEA_TITULO,dDATABASE,,,cRPT,cSeqrel,cFased/*IF(cFASE=="P","1","2")*/,cPROCES,WORKID->EEA_COD)
               E_HISTDOC(,WorkId->EEA_TITULO,dDATABASE,,,cRPT,cSeqrel,c__Fased,c__Process,WORKID->EEA_COD)

               // ** By JBJ - 12/08/02 - 15:14
               // Preencher a data de emissao...
               If Select("EXB") > 0
            
                  EXB->(DbSetOrder(1))               
               
                  cPedido := IF(cFased == "2",cPROCES,AvKey("","EXB_PEDIDO"))
                  cPreEmb := IF(cFased == "2",AvKey("","EXB_PREEMB"),cPROCES)
               
                  // Procurar o registro ativo no EXB
                  EXB->(DbSeek(xFilial("EXB")+cPreEmb+cPedido+WORKID->EEA_COD+"1"))
                  
                  If !EXB->(Eof()) .And. Empty(EXB->EXB_DTREAL)                  
                     EXB->(RecLock("EXB",.f.))
                     EXB->EXB_DTREAL := dDataBase
                     EXB->EXB_USER   := cUserName
                     EXB->EXB_DATA   := dDataBase
                     WorkDoc->EXB_DTREAL := dDataBase
                     WorkDoc->EXB_USER   := cUserName
                     WorkDoc->EXB_DATA   := dDataBase
                     EXB->(MsUnlock())
                  Elseif !EXB->(Eof())
                     For nInc := 1 TO EXB->(fCount())
                         M->&(EXB->(FieldName(nInc))) := EXB->(FieldGet(nInc))
                     Next
                     EXB->(RecLock("EXB",.f.))
                     EXB->EXB_TIPO := "2" // Marcar o registro antigo como Historico
                     EXB->(MsUnlock())
                    
                     EXB->(RecLock("EXB",.T.))
                     nRecEXB := EXB->(RecNo())
                     AvReplace("M","EXB")
                     EXB->EXB_DTREAL := dDataBase
                     EXB->EXB_USER   := cUserName
                     EXB->EXB_DATA   := dDataBase
                     WorkDoc->EXB_DTREAL := dDataBase
                     WorkDoc->EXB_USER   :=cUserName
                     WorkDoc->EXB_DATA   := dDataBase
                  EndIf               
               
                  /*
                  IF Select("WorkDoc") > 0            
                     WorkDoc->(dbSetOrder(2))
                     // Procura o registro ativo ...
                     WorkDoc->(dbSeek(WorkId->EEA_COD+"1")) 
                  
                     IF !WorkDoc->(Eof()) .And. Empty(WorkDoc->EXB_DTREAL)
                        WorkDoc->EXB_DTREAL := dDataBase
                        WorkDoc->EXB_USER   := Substr(cUsuario,7,15)
                        WorkDoc->EXB_DATA   := dDataBase
                     Elseif !WorkDoc->(Eof())
                        For nInc := 1 TO WorkDoc->(fCount())
                            M->&(WorkDoc->(FieldName(nInc))) := WorkDoc->(FieldGet(nInc))
                        Next
                        WorkDoc->EXB_TIPO := "2" // Marcar o registro antigo como Historico

                        WorkDoc->(dbAppend())
                        AvReplace("M","WorkDoc")                     
                        WorkDoc->EXB_DTREAL := dDataBase
                        WorkDoc->EXB_USER   := Substr(cUsuario,7,15)
                        WorkDoc->EXB_DATA   := dDataBase
                        WorkDoc->WK_RECNO   := nRecEXB
                     Endif                  
                  Endif
                  */
               EndIf

               If nPos = Len(aSeqRel)
                  lIMPRESSO:= .F.
               Endif
               
            EndIf

         Next nPos

         Exit
      ENDIF
      WORKID->(DBSKIP(1))
   END
End Sequence
   
IF Empty(aOrd2)
   RestOrd(aOrd2)
Endif

Return lRet

/*
    Funcao   : EECPCA00(cCALLLOC,pPARAMETROS)
    Autor    : Heder M Oliveira    
    Data     : 19/08/99 17:14
    Revisao  : 19/08/99 17:14
    Uso      : Executar impressao via RPT de cadastros
    Recebe   :
    Retorna  :

*/
/*
verificar se o MV_CRYSTAL estah configurado para o mesmo diretorio 
 onde estao os RPT's

cCALLLOC := define qual cadastro estah fazendo a chamada. Este identificador
                eh definido nos programas de cadastro

cRPT:= nome do RPT que deve ser executado
pPARAMETROS:=Parametros a ser passado ao Crystal. Geralmente vem a chave
estes relatos sao dependentes de dicionario crystal EEC407.DC5
*/
FUNCTION EECPCA00(cCALLLOC,pPARAMETROS)
   DEFAULT pPARAMETROS:="X"
   DO CASE 
    CASE cCALLLOC=="EE4"
        cRPT := "EE4CAD"
    CASE cCALLLOC=="EE7"
        cRPT := "EE7CAD"
   ENDCASE
   //executar relatorio
   //CALLCRYS(cRPT,pPARAMETROS)
   AvgCrw32(cRpt,,pParametros)
RETURN NIL

/*
    Funcao   : AA100REL()
    Autor    : Heder M Oliveira    
    Data     : 08/09/99 17:00
    Revisao  : 08/09/99 17:00
    Uso      : Chamadas de Menu Para Impressoes
    Recebe   :
    Retorna  :

*/
FUNCTION AA100REL( )
   LOCAL aBOXDOCUM:=COMBOSX5("YD",.F.)
RETURN (EECAA101(,aBOXDOCUM[3],,,.f.))


/*
    Funcao   : AA100DOC()
    Autor    : Heder M Oliveira    
    Data     : 08/09/99 17:00
    Revisao  : 08/09/99 17:00
    Uso      : Chamadas de Menu Para Impressoes
    Recebe   :
    Retorna  :

*/
FUNCTION AA100DOC( )
   LOCAL aBOXDOCUM:=COMBOSX5("YD",.F.)
   Local cCodId   := UPPER(AvKey(GetMV("MV_AVG0035",,"PORT."),"X5_CHAVE"))
   Private cSXBID := AvKey(cCodId+"-"+Tabela("ID",cCodId),"EE4_IDIOMA")
RETURN (EECAA101(,aBOXDOCUM[2],,,.T.))

/*
    Funcao   : AA100DOC()
    Autor    : Heder M Oliveira    
    Data     : 08/09/99 17:00
    Revisao  : 08/09/99 17:00
    Uso      : Chamadas de Menu Para Impressoes
    Recebe   :
    Retorna  :

*/
FUNCTION AA100FAX( )
   LOCAL aBOXDOCUM:=COMBOSX5("YD",.F.)
RETURN (EECAA101(,aBOXDOCUM[1],,,.T.))

/*
Funcao      : EECAAF3()
Parametros  : Nenhum
Retorno     : nil
Objetivos   : Selecao de Processos/Embarques
Autor       : Cristiano A. Ferreira
Data/Hora   : 15/09/99 10:45
Revisao     : Jeferson Barros Jr. - 24/10/01 10:20
Obs.        :
*/
*-----------------*
Function EECAAF3()
*-----------------*                   

Local lRet     := .f.
Local btnPRO   := {|| nRADIO := 1,nCANCEL := 1,oDLG:END()}
Local btnEMB   := {|| nRADIO := 2,nCANCEL := 1,oDLG:END()}
Local bOk      := {|| oDlg:End()}
Local bCancel  := {|| oDlg:End()}
Local bProc    := {|| ConPad1(,,,"EE7","EE7->EE7_PEDIDO",,.F.),cRetorno:=EE7->EE7_PEDIDO,Eval(bVar,cRetorno)}
Local bEmb     := {|| ConPad1(,,,"EEC","EEC->EEC_PREEMB",,.F.),cRetorno:=EEC->EEC_PREEMB,Eval(bVar,cRetorno)}
Local cTitRpt  := STR0036 //"Seleção Processo/Embarque"
Local cTit     := STR0037 //"Pesquisar por "
Local cVar     := IIF(!Empty(__ReadVar),__ReadVar,"cProcesso")
Local bVar     := MemVarBlock(cVar)
Local nCancel  := 0 
Local cRetorno := ""
Local nRadio   := 1
Local oPrc

PRIVATE LALTERA := .F. 


Begin Sequence

   DEFINE MSDIALOG oDlg TITLE cTitRpt FROM 9,0 TO 19,49 OF oMainWnd 
      oPrc := TPanel():New(01,01,"",oDlg,,,,,,oDlg:nWidth,oDlg:nHeight/2)
      oPrc:Align := CONTROL_ALIGN_ALLCLIENT      
	  
      //@ 16,010 TO 47,110 LABEL cTit PIXEL                      
      @ 6,005 TO 43,175 LABEL cTit PIXEL OF oPrc                        
      @ 18,020 BUTTON STR0007 SIZE 35,12 ACTION EVAL(btnPRO) OF oPrc PIXEL //"Processo"
      @ 18,060 BUTTON STR0035 SIZE 35,12 ACTION EVAL(btnEMB) OF oPrc PIXEL //"Embarque"

   ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,bOk,bCancel) CENTERED   

   If nCancel # 0
      If nRadio = 1 
         Eval(bProc)
      Else 
         Eval(bEmb)
      EndIf
   EndIf     
   
End Sequence

Return Nil

/*
Function EECAAF3()

Local oDlg, oMark, oSeek, oOrdem, cSeek:=Space(AVSX3("EE7_PEDIDO",AV_TAMANHO)), cOrd :=""

Local cVar := __ReadVar
Local bVar := MemVarBlock(cVar)
Local bOk := {|| Eval(bVar,(cAlias)->WKPROC), oDlg:End() }
Local bCancel := {|| oDlg:End() }

Local lInverte:=.f., cMarca := GetMark()
Local TB_Campos := { { {|| (cAlias)->WKORIG},,STR0028},; //"Origem"
                     { {|| (cAlias)->WKPROC},,STR0029},; //"Processo/Embarque"
                     { {|| (cAlias)->WKSTATUS},,STR0030}} //"Status"
Local aOrdem := {STR0007,STR0031} //"Processo"###"Origem+Processo"
Local bSeek:={|nChar|RTrim(oSeek:oGet:Buffer)}

Local cAlias := CriaTrab(,.f.), cFileWork, cFileWor1
Local aEstru := { {"WKPROC",AVSX3("EE7_PEDIDO",2),AVSX3("EE7_PEDIDO",AV_TAMANHO),AVSX3("EE7_PEDIDO",4)},;
                  {"WKSTATUS",AVSX3("EE7_STTDES",2),AVSX3("EE7_STTDES",AV_TAMANHO),AVSX3("EE7_STTDES",4)},;
                  {"WKORIG","C",08,0} }
Private aCampos := {}, aHeader := {}
                         
Begin Sequence
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Cria Arquivo Temporario para apresentar no browse ...                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cFileWork := E_CriaTrab(,aEstru,cAlias)
   IndRegua(cAlias,cFileWork+OrdBagExt(),"WKPROC")
   
   cFileWor1 := CriaTrab(,.f.)
   IndRegua(cAlias,cFileWor1+OrdBagExt(),"WKORIG+WKPROC")
   
   (cAlias)->(dbClearInd())
   (cAlias)->(dbSetIndex(cFileWork+OrdBagExt()))
   (cAlias)->(dbSetIndex(cFileWor1+OrdBagExt()))
   
   (cAlias)->(dbSetOrder(1))

   Processa({|| AAF3GrvWork(cAlias)})
   
   IF (cAlias)->(LastRec()) == 0
      Help(" ",1,"AVG0000622") // MsgStop("Não há registros para a visualização !","Aviso")
      Break
   Endif
   
   IF !Empty(cProcesso)
      (cAlias)->(dbSeek(cProcesso))
   Else
      (cAlias)->(dbGoTop())
   Endif
   
   DEFINE MSDIALOG oDlg FROM  62,15 TO 310,460 TITLE STR0032 OF oMainWnd PIXEL //"Pedidos/Embarques"

   oMark:=MsSelect():New(cAlias,,,TB_Campos,@lInverte,@cMarca,{10,12,80,186})
   oMark:bAval:=bOk
   
   cOrd := aOrdem[1]

   @ 091, 14 SAY STR0033 SIZE 42,7 OF oDlg PIXEL //"Pesquisar por:"
   @ 090, 59 COMBOBOX oOrdem VAR cOrd ITEMS aOrdem SIZE 119, 42 OF oDlg PIXEL ON CHANGE (SeekF3(oMark,,oOrdem))
   
   @ 104, 23 SAY STR0034 SIZE 32, 7 OF oDlg PIXEL //"Localizar"
   @ 104, 58 MSGET oSeek VAR cSeek SIZE 120, 10 OF oDlg PIXEL
   oSeek:bChange := {|nChar|(cAlias)->(dbSeek(Eval(bSeek,nChar))), oMark:oBrowse:Refresh()}

   DEFINE SBUTTON FROM 09,187 TYPE 1 ACTION Eval(bOk)     ENABLE OF oDlg PIXEL
   DEFINE SBUTTON FROM 23,187 TYPE 2 ACTION Eval(bCancel) ENABLE OF oDlg PIXEL
   
   ACTIVATE MSDIALOG oDlg 
   
   (cAlias)->(E_EraseArq(cFileWork,cFileWor1))
End Sequence    

Return NIL
*/

/*
Funcao      : AAF3GrvWork()
Parametros  : Nenhum
Retorno     : nil
Objetivos   : Funcao Auxiliar da EECAAF3, grava Work
Autor       : Cristiano A. Ferreira
Data/Hora   : 15/09/99 11:45
Revisao     :
Obs.        :
*/
/*
Static Function AAF3GrvWork(cAlias)

Local nTot := EE7->(LastRec())+EEC->(LastRec()) //+EEL->(LastRec()))

Begin Sequence

   ProcRegua(nTot)
   
   EE7->(dbSeek(xFilial()))
   While EE7->(!Eof() .And. EE7_FILIAL == xFilial("EE7"))
      IF nTot > 0
         IncProc()
         nTot --
      Endif
      
      IF EE7->EE7_STATUS == ST_PC
         EE7->(dbSkip())
         Loop
      Endif
      
      (cAlias)->(dbAppend())
      (cAlias)->WKPROC   := EE7->EE7_PEDIDO
      (cAlias)->WKSTATUS := EE7->EE7_STTDES
      (cAlias)->WKORIG   := STR0007 //"Processo"
      
      EE7->(dbSkip())
   Enddo

   EEC->(dbSeek(xFilial()))
   While EEC->(!Eof() .And. EEC_FILIAL == xFilial("EEC"))
      IF nTot > 0
         IncProc()
         nTot --
      Endif
      
      IF EEC->EEC_STATUS == ST_PC
         EEC->(dbSkip())
         Loop
      Endif
      
      (cAlias)->(dbAppend())
      (cAlias)->WKPROC   := EEC->EEC_PREEMB
      (cAlias)->WKSTATUS := EEC->EEC_STTDES
      (cAlias)->WKORIG   := STR0035 //"Embarque"
      
      EEC->(dbSkip())
   Enddo
   
   For nTot:=nTot To 0 Step -1
      IncProc()
   Next 
   
End Sequence

Return NIL   
*/
/*
Funcao          : AA100TPDOC()
Parametros      : Nenhum
Objetivos       : Retornar descricao de tipo de documento
Autor           : Heder M Oliveira
Data/Hora       : 09/11/98 11:44
Revisao         :
Obs                     :
*/
Function AA100TPDOC()
    Local lRet:=.T.,cOldArea:=select(),cX5_DESC
    Local oModel := FWModelActive()
    Local oView := FWViewActive()

    Begin sequence
       If ! EMPTY(cX5_DESC:=Tabela('YD',Left(M->EEA_TIPDOC,1)))
          M->EEA_TIPDOC:=Left(SX5->X5_CHAVE,1) + "-" + cX5_DESC
       Else
          M->EEA_TIPDOC:=SPACE(25)
          lRet:=.F.
       EndIf

       If Valtype(oModel) == "O" .And. !Empty(cX5_DESC) .And. (oModel:GetOperation() == 3 .Or. oModel:GetOperation() == 4) .And. !Empty(oModel:GetValue('EECP018_EEA',"EEA_TIPDOC"))
          oModel:SetValue("EECP018_EEA","EEA_TIPDOC", Left(oModel:GetValue('EECP018_EEA',"EEA_TIPDOC"),1) + "-" + AllTrim(cX5_DESC))
       EndIf
   
    End Sequence
    
    lRefresh:=.T.

    If ValType(oView) == "O"
       oView:Refresh()
    EndIf

    dbselectarea(cOldArea)
Return lRet

/*
Funcao          : AA100ClaDoc()
Parametros      : Nenhum
Objetivos       : Retornar descricao da Classe do Documento.
Autor           : Jeferson Barros Jr.
Data/Hora       : 02/08/02 13:44
Revisao         :
Obs             :
*/
*---------------------*
Function AA100ClaDoc()
*---------------------*
Local lRet:=.T.,cOldArea:=select(),cX5_DESC
Local oModel := FWModelActive()
Local oView := FWViewActive()

Begin sequence
   If !Empty(M->EEA_CLADOC) .And. ! EMPTY(cX5_DESC:=Tabela('CU',Left(M->EEA_CLADOC,1)))
      M->EEA_CLADOC:=Left(SX5->X5_CHAVE,1) + "-" + cX5_DESC
   Else
      M->EEA_CLADOC:=SPACE(35)
      lRet:=.F.
   EndIf

   If Valtype(oModel) == "O" .And. !Empty(cX5_DESC) .And. (oModel:GetOperation() == 3 .Or. oModel:GetOperation() == 4) .And. !Empty(oModel:GetValue('EECP018_EEA',"EEA_CLADOC"))
       oModel:SetValue("EECP018_EEA","EEA_CLADOC", Left(oModel:GetValue('EECP018_EEA',"EEA_CLADOC"),1) + "-" + AllTrim(cX5_DESC))
   EndIf

End Sequence
    
lRefresh:=.T.

If ValType(oView) == "O"
   oView:Refresh()
EndIf
    
dbselectarea(cOldArea)

Return lRet

/*
Funcao          : AA100ValAtv()
Parametros      : Nenhum
Objetivos       : Validar a inclusao de atividades/documentos.
Autor           : Jeferson Barros Jr.
Data/Hora       : 13/08/02 10:44
Revisao         :
Obs             :
*/
*--------------------*
Function AA100ValAtv()
*--------------------*
Local lRet:=.T.,cOldArea:=select(), cCampo

Begin Sequence

   If Type("M->EEA_TIPDOC") <> "U"
      If Left(M->EEA_TIPDOC,1) == "4"

         If Empty(M->EEA_CLADOC)
            cCampo:=AvSx3("EEA_CLADOC",AV_TITULO)
         ElseIf Empty(M->EEA_IDIOMA)
            cCampo:=AvSx3("EEA_IDIOMA",AV_TITULO)
         ElseIf Empty(M->EEA_ARQUIV)
            cCampo:=AvSx3("EEA_ARQUIV",AV_TITULO)
         EndIf
      Else
         Break
      EndIf

      If !Empty(cCampo)
         MsgStop(STR0039+AllTrim(cCampo)+STR0040,STR0041) //"Na manutenção de atividades, o campo "###" é de preenchimento obrigatório."###"Atenção"
         lRet:=.f.
      EndIf
   EndIf

End Sequence

Dbselectarea(cOldArea)

Return lRet

/*
Funcao          : AA100InvImp()
Parametros      : cFased
Retorno         : lRet
Objetivos       : Impressao de Documento por Invoice
Autor           : Osman Medeiros Jr. 
Data/Hora       : 09/06/05 08:44
Revisao         :
Obs             :
*/
*--------------------*
Function AA100InvImp(cFased)
*--------------------*
Local lRet := .F.
Local aOrd := saveord({"EE9"})
Local nOldArea := Select()
Local aSemSx3
Local cArqWork
Local oDlg, oMark, oBtn, nOpcao := 0
Local lInverte:=.f., cMarca := GetMark()
Local bOk     := {|| nOpcao := 1 , oDlg:End() }
Local bCancel := {|| nOpcao := 0 , oDlg:End() }
Local lFirst, lErro, lContinua
Local cArqHead, cArqDeta
Local bSet  := {|x,o| lEmbarque := x,;
                      o:Refresh(),;
                      Eval(bActive,!lEmbarque),;
                      lEmbarque }

//Indica se o documento pode ser impresso por Invoice
Private lDocImpInv := EECFlags("INVOICE") .And.;
                    Left(WorkId->EEA_TIPDOC,1) $ "1/2" .And.;
                    Left(WorkId->EEA_FASE,1) = "3" .And.;
                    WorkId->(FieldPos("EEA_IMPINV")) # 0 .And.;
                    WorkId->EEA_IMPINV $ cSim

/* JPM - 17/08/2007 - Define se é o novo tratamento de impressão por invoice onde é feita uma chamada de Crystal para cada invoice.*/
Private lNewImpInv := GetMv("MV_AVG0137",,.T.)

Private aHeader := {}
Private aCampos := Array(EXP->(FCount()))

bActive := {|x| oBtn:lActive := x,;
                oBtn:Refresh(),;
                oMark:oBrowse:lActive := x,;
                oMark:oBrowse:Refresh() } 
                
ChkFile("EXP")
ChkFile("EXR") 

//If Select("EXP") > 0 
If lDocImpInv
   aSemSx3 := { { "WKFLAG" ,"C",2,0 } } 
   cArqWork:=E_CriaTrab("EXP",aSemSX3,"WorkEXP")
   IndRegua("WorkEXP",cArqWork+OrdBagExt(),"EXP_NRINVO")
Else
   Return lRet
EndIf

Begin Sequence

   If Left(WorkId->EEA_TIPDOC,1) $ "1/2" .And. Left(WorkId->EEA_FASE,1) = "3" //Somente Documentos e Fax na Fase de Embarque
      If WorkId->(FieldPos("EEA_IMPINV")) # 0 .And. EECFlags("INVOICE")
         If WorkId->EEA_IMPINV $ cSim   // Se tem no Doc. Cadastrado para Ser Impresso por Invoice

            bProcessa := {|| WorkEXP->(dbAppend()) ,AvReplace("EXP","WorkEXP") }

            bWhile := {|| !EXP->(Eof()) .And.;
                          EXP->EXP_FILIAL == xFilial("EXP") .And.;
                          EXP->EXP_PREEMB == EEC->EEC_PREEMB }
               
            EXP->(dbSeek(xFilial("EXP")+EEC->EEC_PREEMB))                  
            EXP->(dbEval(bProcessa,,bWhile))

            WorkEXP->(dbGoTop())                                    
                  
            TB_Campos := {{"WKFLAG"    ,,"  "},;
                          {"EXP_NRINVO",,AvSx3("EXP_NRINVO",AV_TITULO)},;
                          {"EXP_DTINVO",,AvSx3("EXP_DTINVO",AV_TITULO)},;
                          {"EXP_TOTPED",,AvSx3("EXP_TOTPED",AV_TITULO),AvSx3("EXP_TOTPED",AV_PICTURE)}}                                                 
                                                                
            bMarca    := {|| WorkEXP->WKFLAG := If(Empty(WorkEXP->WKFLAG),cMarca,"") , oMark:oBrowse:Refresh() }

            bMarcaAll := {|| nRecWrk := WorkEXP->(RecNo()),;
                             If(Empty(WorkEXP->WKFLAG),;
                             WorkEXP->(dbEval({|| WorkEXP->WKFLAG := cMarca })),;
                             WorkEXP->(dbEval({|| WorkEXP->WKFLAG := ""     })) ) ,;
                             WorkEXP->(dbGoTo(nRecWrk)),;
                             oMark:oBrowse:Refresh() }
                             
            If WorkEXP->(Eof() .And. Bof())  // ** Nao nao tiver fatura a impressao é a normal.
               Break
            EndIf                         

            lImprPadrao := .F.
                  
            If WorkEXP->(RecCount()) == 1 // FJH - 22/12/05 - não pergunta quando há uma só invoice.
               lEmbarque := .F. // //impressão por invoice
               nOpcao := 1 // Okay
               WorkEXP->(dbGoTo(1))
               WorkEXP->WKFLAG := cMarca // Marcando a nota
            Else
               Define MsDialog oDlg Title STR0044; //"Configuração de Impressão de Documentos"
                      From 1,1 To 27,60 Of oMainWnd 
                                                                                             
                  aPos    := PosDlg(oDlg)
                  aPos[1] := 50          

                  oEmb := TCheckBox():New(15,20,STR0035,{|x| If(PCount()==0, lEmbarque,Eval(bSet, x,oInv))},oDlg,50,10,,,,,,,,) //"Embarque"
                  oInv := TCheckBox():New(30,20,STR0045 ,{|x| If(PCount()==0,!lEmbarque,Eval(bSet,!x,oEmb))},oDlg,50,10,,,,,,,,) //"Invoice"
                     
                  @ 30,70 Button oBtn Prompt STR0046 Size 42,12 Action EVAL(bMarcaAll) Pixel //"Marcar Todas"
                  //CRF - 01/10/10 16:00
                  TB_Campos := AddCpoUser(TB_Campos,"EXP","2")
                  
                  oMark := MsSelect():New("WorkEXP","WKFLAG",,TB_Campos,@lInverte,@cMarca,aPos)
                  oMark:bAval := bMarca       
                     
                  Eval(bActive,!lEmbarque)
                                                    
               Activate MsDialog oDlg On Init EnchoiceBar(oDlg,bOk,bCancel) Centered
            Endif
                  
            If nOpcao = 0 
               Break
            EndIf
            
            If lEmbarque 
               lImprPadrao := .T.
               Break
            EndIf                          
            
            lRet     := .T. 
            lFirst   := .T.             
            lErro    := .F.                   
            lContinua:= .F.

            aHeader := {}
            aCampos := {}
            
            /* JPM - para o novo tratamento não é necessário armazenar os header 
                     e detail, pois o crystal será chamado por invoice. */
            If !lNewImpInv
               cArqHead:=E_CriaTrab(,HEADER_P->(dbStruct()),"COPY_HEA")
               cArqDeta:=E_CriaTrab(,DETAIL_P->(dbStruct()),"COPY_DET")
            EndIf
            
            WorkEXP->(dbGoTop())
            Do While !WorkEXP->(Eof())

               If Empty(WorkEXP->WKFLAG)
                  WorkEXP->(dbSkip()); Loop
               EndIf
               
               If !lFirst .And. lErro .And. !lContinua
                  If MsgYesNo(STR0050,STR0004) //"Deseja continuar a Impressão das outras Invoices ? "###"Atenção"
                     lContinua := .T. 
                  Else
                     lRet := .F. 
                     Exit   
                  EndIf               
               EndIf                    

               If EECFlags("INVOICE") .and. !lEmbarque
                  AA100TempEE9("ABRIR_WORK")
               EndIf   

               lErro := !AA100ExeFunc(WorkEXP->EXP_NRINVO)   

               If EECFlags("INVOICE") .and. !lEmbarque
                  AA100TempEE9("FECHAR_WORK")
               EndIf
               
               /* JPM - no novo tratamento, a impressão é feita imediatamente. */
               If lNewImpInv .And. !lErro
                  lRet := AA100CallCrw()
               EndIf
               
               HEADER_P->(dbGoTop())
               DETAIL_P->(dbGoTop())
               
               If !lNewImpInv
                  HEADER_P->(dbEval({|| COPY_HEA->(dbAppend()), AvReplace("HEADER_P","COPY_HEA") }))
                  DETAIL_P->(dbEval({|| COPY_DET->(dbAppend()), AvReplace("DETAIL_P","COPY_DET") }))
               EndIf

               HEADER_P->(dbCloseArea())
               dbUseArea(.T.,, DirRpt01()+"\"+cFileHeader + ".dbf", "HEADER_P", .F., .F.)
               HEADER_P->(__dbZap())
               DETAIL_P->(dbCloseArea())
               dbUseArea(.T.,,DirRpt01()+"\"+cFileDetail + ".dbf","DETAIL_P",.F.,.F.)
               DETAIL_P->(__dbZap())
                                           
               lFirst := .F. 
               WorkEXP->(dbSkip())

            EndDo           
            
            If !lNewImpInv
               COPY_HEA->(dbGoTop())
               COPY_DET->(dbGoTop())
   
               COPY_HEA->(dbEval({|| HEADER_P->(dbAppend()), AvReplace("COPY_HEA","HEADER_P") }))
               COPY_DET->(dbEval({|| DETAIL_P->(dbAppend()), AvReplace("COPY_DET","DETAIL_P") }))
               
               COPY_HEA->(E_EraseArq(cArqHead))
               COPY_DET->(E_EraseArq(cArqDeta))
            EndIf
               
         EndIf
      EndIf
   EndIF

End Sequence

If Select("WorkEXP") > 0 
   WorkEXP->(E_EraseArq(cArqWork))
EndIf
             
RestOrd(aOrd)
dbSelectArea(nOldArea)

Return lRet

/*
Funcao          : AA100ExeFunc()
Parametros      : cProces
Retorno         : lRet
Objetivos       : Chama a Funcao cadastrado no EEA se houver
Autor           : Osman Medeiros Jr. 
Data/Hora       : 09/06/05 08:44
Revisao         :
Obs             :
*/
*--------------------*
Function AA100ExeFunc(cProces)
*--------------------*
Local lRet := .T.
Local bFUNC,nAlias,aOrd
Local lbRet

Begin Sequence

   IF ( !EMPTY(WORKID->EEA_RDMAKE))
      bFUNC:='{||'+ALLTRIM(WORKID->EEA_RDMAKE)+'}'
      bFUNC:=&bFUNC
               
      // *** Salva Situacao dos Arquivos ...
      nAlias := Select()
               
      IF Select("WorkIP") > 0
         aOrd := SaveOrd("WorkIP")
      Elseif Select("WorkIt") > 0
         aOrd := SaveOrd("WorkIt")
      Endif
      // ***
               
      // *** Disapara Rotina do Cadastro de Documentos ...
      lbRet:=EVAL(bFUNC)

      // *** Restaura Situacao dos Arquivos ...
      IF !Empty(aOrd)
         RestOrd(aOrd)
      Endif

      Select(nAlias)
      // ***

      IF ( VALTYPE(lbRet)=="L" .AND. !lbRet)
         lRet:=.F.
         BREAK
      ENDIF
   ENDIF
         
   Aadd(aSeqRel,{cSeqRel,cProces})

End Sequence

Return lRet


/*
Funcao          : AA100TempEE9()
Parametros      : cTipo
Retorno         : 
Objetivos       : Fecha o EE9 e cria com os dados da Carta de Credito / Invoice ou Embarque. 
Autor           : Osman Medeiros Jr. 
Data/Hora       : 09/06/05 08:44
Revisao         : 17/08/2007 - João Pedro Macimiano Trabbold - Reabrir o EEC tb.
Obs             :
*/
*--------------------*
Function AA100TempEE9(cTipo)
*--------------------*
Local aStrEE9, nPos, aStrEEC
Local cField, cFieldEE9, bGetSetEE9, bGetSetEXR, bGetSetEXS
Local nLenInd := 0

/* JPM - 17/08/2007 - Define se é o novo tratamento de impressão por invoice onde é feita uma chamada de Crystal para cada invoice.*/
Private lNewImpInv := GetMv("MV_AVG0137",,.T.)

Static aArqs

// ** JPM - 17/08/2007
Static aArqs2
Static nRecnoEEC  // PLB 21/08/07

Do Case   

   Case cTipo = "ABRIR_WORK"

      aStrEE9 := EE9->(dbStruct())                     

      aArqs := {} 
      Aadd(aArqs, E_CriaTrab(,aStrEE9,"Temp_EE9")+GetDBExtension()) 

      EE9->(dbSetOrder(3))

      EXR->(dbSeek(xFilial("EXR")+EEC->EEC_PREEMB+WorkEXP->EXP_NRINVO))
      Do While !EXR->(Eof()) .And.;
               EXR->EXR_FILIAL == xFilial("EXR") .And.;
               EXR->EXR_PREEMB == EEC->EEC_PREEMB .And.;
               EXR->EXR_NRINVO == WorkEXP->EXP_NRINVO

         Temp_EE9->(dbAppend())                                       

         EE9->(dbSeek(xFilial("EE9")+EEC->EEC_PREEMB+EXR->EXR_SEQEMB))

         If EE9->(FieldPos("EE9_SEQ_LC")) > 0    // ** Se existir o controle de Carta Por Produtos

            If EXS->(dbSeek(xFilial("EXS")+EE9->EE9_LC_NUM+EE9->EE9_SEQ_LC))

               For nPos:=1 To EXS->(FCount())    // ** Busca os Dados da Carta de Credito Relacionada.
                     
                  cField     := EXS->(FieldName(nPos))
                  bGetSetEXS := FieldWBlock(cField,SELECT("EXS"))
                  cFieldEE9  := "EE9"+SubStr(AllTrim(cField),4)
                  bGetSetEE9 := FieldWBlock(cFieldEE9,SELECT("Temp_EE9"))
                  IF ( Temp_EE9->(FieldPos(cFieldEE9))#0)
                     Eval(bGetSetEE9,EVAL(bGetSetEXS))
                  Endif               

               Next 
               
               Temp_EE9->EE9_DESC := EXS->EXS_CODDES // Força a Descricao do Item da LC no Item do Embarque.

            EndIf

         EndIf
         
         For nPos:=1 To EXR->(FCount())  // ** Busca os dados dos Itens da Invoices
                     
            cField     := EXR->(FieldName(nPos))
            bGetSetEXR := FieldWBlock(cField,SELECT("EXR"))
            cFieldEE9  := "EE9"+SubStr(AllTrim(cField),4)
            bGetSetEE9 := FieldWBlock(cFieldEE9,SELECT("Temp_EE9"))
            IF ( Temp_EE9->(FieldPos(cFieldEE9))#0)
               If Empty(Eval(bGetSetEE9))
                  Eval(bGetSetEE9,EVAL(bGetSetEXR))
               EndIf   
            Endif               

         Next 
            
         For nPos:=1 To Temp_EE9->(FCount())       // ** Preenche com os Dados do EE9 o que nao for encontrado na Invoice ou LC

            cField := Temp_EE9->(FieldName(nPos))
            If Empty(Temp_EE9->(FieldGet(nPos))) .And. !(cField $ "FILIAL/DELETE") 
               Temp_EE9->(FieldPut(nPos,EE9->(FieldGet(FieldPos(cField)))))
            EndIf            

         Next
         
         //RMD - 11/02/09 - Evita que seja carregada a filial de outras tabelas (EXS ou EXR) para o EE9
         Temp_EE9->EE9_FILIAL := xFilial("EE9")

         EXR->(dbSkip())
            
      EndDo
      
      Temp_EE9->(dbCloseArea())
      EE9->(dbCloseArea())     
      
      dbUseArea(.T.,,aArqs[1],"EE9",.F.)                            
               
      SIX->(dbSeek("EE9"))
               
      Do While !SIX->(Eof()) .And. ;
               SIX->INDICE == "EE9"

         Aadd(aArqs,CriaTrab(,.f.)+OrdBagExt()) 
         IndRegua("EE9", aArqs[Len(aArqs)] , AllTrim(SIX->CHAVE) )
          	
         SIX->(dbSkip())

      EndDo          
      
      EE9->(dbClearInd())
      
      //ER - 05/03/2008 - A work suporta no máximo 16 índices.
      If Len(aArqs) > 16
         nLenInd := 16  
      Else
         nLenInd := Len(aArqs)
      EndIf
      
      For nPos := 2 To nLenInd
         EE9->(dbSetIndex(aArqs[nPos]))
      Next

      // ** JPM - 17/08/2007 - Efetua o mesmo tratamento para o EEC
      If !lNewImpInv
         Return
      EndIf
      aStrEEC := EEC->(dbStruct())                     

      aArqs2 := {} 
      Aadd(aArqs2, E_CriaTrab(,aStreec,"Temp_EEC")+GetDBExtension()) 

      EXP->(dbSeek(xFilial("EXP")+EEC->EEC_PREEMB+WorkEXP->EXP_NRINVO))

      Temp_EEC->(dbAppend())                                       

      If !Empty(EEC->EEC_LC_NUM) .And. EEL->(dbSeek(xFilial("EEL")+EEC->EEC_LC_NUM))

         For nPos:=1 To EEL->(FCount())    // ** Busca os Dados da Carta de Credito Relacionada.
                     
            cField     := EEL->(FieldName(nPos))
            bGetSetEEL := FieldWBlock(cField,SELECT("EEL"))
            cFieldEEC  := "EEC"+SubStr(AllTrim(cField),4)
            bGetSetEEC := FieldWBlock(cFieldEEC,SELECT("Temp_EEC"))
            IF ( Temp_EEC->(FieldPos(cFieldEEC))#0)
               Eval(bGetSetEEC,EVAL(bGetSetEEL))
            Endif               

         Next 
               
      EndIf

      For nPos:=1 To EXP->(FCount())  // ** Busca os dados da capa da Invoice
                     
         cField     := EXP->(FieldName(nPos))
         bGetSetEXP := FieldWBlock(cField,SELECT("EXP"))
         cFieldEEC  := "EEC"+SubStr(AllTrim(cField),4)
         bGetSetEEC := FieldWBlock(cFieldEEC,SELECT("Temp_EEC"))
         IF ( Temp_EEC->(FieldPos(cFieldEEC))#0)
            If Empty(Eval(bGetSetEEC))
               Eval(bGetSetEEC,EVAL(bGetSetEXP))
            EndIf   
         Endif               

      Next 
            
      For nPos:=1 To Temp_EEC->(FCount())       // ** Preenche com os Dados do EEC o que nao for encontrado na Invoice ou LC

         cField := Temp_EEC->(FieldName(nPos))
         If Empty(Temp_EEC->(FieldGet(nPos))) .And. !(cField $ "FILIAL/DELETE") 
            Temp_EEC->(FieldPut(nPos,EEC->(FieldGet(FieldPos(cField)))))
         EndIf            

      Next                                                    

      //RMD - 11/02/09 - Evita que seja carregada a filial de outras tabelas (EEL ou EXP) para o EEC
      Temp_EEC->EEC_FILIAL := xFilial("EEC")

      Temp_EEC->(dbCloseArea())
      nRecnoEEC := EEC->( RecNo() )  // PLB 21/08/07
      EEC->(dbCloseArea())     
      
      dbUseArea(.T.,,aArqs2[1],"EEC",.F.)                            
               
      SIX->(dbSeek("EEC"))
               
      Do While !SIX->(Eof()) .And. ;
               SIX->INDICE == "EEC"

         Aadd(aArqs2,CriaTrab(,.f.)+OrdBagExt()) 
         IndRegua("EEC", aArqs2[Len(aArqs2)] , AllTrim(SIX->CHAVE) )
          	
         SIX->(dbSkip())

      EndDo          
      
      EEC->(dbClearInd())
      
      //ER - 05/03/2008 - A work suporta no máximo 16 índices.
      If Len(aArqs2) > 16
         nLenInd := 16  
      Else
         nLenInd := Len(aArqs2)
      EndIf
      
      For nPos := 2 To nLenInd
         EEC->(dbSetIndex(aArqs2[nPos]))
      Next
      // ** JPM - Fim
      
   Case cTipo = "FECHAR_WORK"
      
      EE9->(dbCloseArea()) // Fecha a Work.

      //ER - 05/03/2008 - A work suporta no máximo 16 índices.
      If Len(aArqs) > 16
         nLenInd := 16  
      Else
         nLenInd := Len(aArqs)
      EndIf
      
      For nPos := 1 To nLenInd
         If File(aArqs[nPos])
            fErase(aArqs[nPos])
         EndIf               
      Next
            
      If !ChkFile("EE9") // Abri a Tabela do Banco.
         MsgStop(STR0047)// "Erro ao abrir arquivo EE9"
      EndIf                                                                        

      // ** JPM - 17/08/2007 - Efetua o mesmo tratamento para o EEC
      If !lNewImpInv
         Return
      EndIf
      
      EEC->(dbCloseArea()) // Fecha a Work.
       
      //ER - 05/03/2008 - A work suporta no máximo 16 índices.
      If Len(aArqs2) > 16
         nLenInd := 16  
      Else
         nLenInd := Len(aArqs2)
      EndIf
      
      For nPos := 1 To nLenInd
         If File(aArqs2[nPos])
            fErase(aArqs2[nPos])
         EndIf               
      Next
            
      If !ChkFile("EEC") // Abri a Tabela do Banco.
         MsgStop("Erro ao abrir arquivo EEC")
      EndIf
      EEC->( DBGoTo(nRecnoEEC) )  // PLB 21/08/07
      // ** JPM - Fim
      
End Case

Return 

/*
Funcao          : EECRetCab(cTipo)
Parametros      : cCampo
Retorno         : 
Objetivos       : Retorno o valor de Capa com os dados da Carta de Credito / Invoice ou Embarque. 
Autor           : Osman Medeiros Jr. 
Data/Hora       : 09/06/05 08:44
Revisao         :
Obs             :
*/
*--------------------*
Function EECRetCab(cCampo)
*--------------------*
Local _Ret := "", nPos 
Local aOrd := SaveOrd({"EEL"}) 
Local cAux := ""
Private lErro := .T.

Begin Sequence               

   EEL->(dbSetOrder(1))            

   If Type("lEmbarque") <> "L"
      lEmbarque := .T. 
   EndIf

   lSair := .F.
   If ExistBlock("EECAA100")
      ExecBlock("EECAA100",.F.,.F.,{"EECRETCAB",cCampo})
   EndIf        
   If lSair
      Break
   EndIf

   Do Case   

      Case cCampo == "IMPORTADOR"

         cTEXT1 := cTEXT2 := cTEXT3 := cTEXT4 := ""
         cIMPCLI := ""
         If EECFlags("INVOICE") .and. !lEmbarque
            If !Empty(WorkEXP->EXP_LC_NUM) .And. EEL->(dbSeek(xFilial("EEL")+WorkEXP->EXP_LC_NUM))  
               cIMPCLI := EEL->EEL_IMPORT+EEL->EEL_IMLOJA
               cTEXT1 := AllTrim(EEL->EEL_IMPODE)               
               cTEXT2 := AllTrim(EEL->EEL_IMPEND)+" "+AllTrim(EEL->EEL_IMPEN2)
            ElseIf WorkEXP->(FieldPos("EXP_IMPORT")) > 0
               cIMPCLI := WorkEXP->EXP_IMPORT+WorkEXP->EXP_IMLOJA
               cTEXT1 := AllTrim(WorkEXP->EXP_IMPODE)
               cTEXT2 := AllTrim(WorkEXP->EXP_ENDIMP)+" "+AllTrim(WorkEXP->EXP_END2IM)
            EndIf             
         EndIf
         If lEmbarque .Or. Empty(cIMPCLI) 
            cIMPCLI := EEC->EEC_IMPORT+EEC->EEC_IMLOJA
            cTEXT1 := AllTrim(EEC->EEC_IMPODE)
            cTEXT2 := AllTrim(EEC->EEC_ENDIMP)+" "+AllTrim(EEC->EEC_END2IM)
         EndIf

         SA1->(DBSETORDER(1))
         SA1->(DBSEEK(XFILIAL("SA1")+cIMPCLI))
         SYA->(DBSETORDER(1))
         SYA->(DBSEEK(XFILIAL("SYA")+SA1->A1_PAIS))
         cTEXT3 := ""
         cTEXT4 := AllTrim(SYA->YA_DESCR)

         _Ret := {cTEXT1,cTEXT2,cTEXT3,cTEXT4,"","",""}
         lErro := .F.


      Case cCampo == "CONSIGNATARIO"
         
         cTEXT1 := cTEXT2 := cTEXT3 := cTEXT4 := ""
         cCONSIG := ""
         If EECFlags("INVOICE") .and. !lEmbarque
            If !Empty(WorkEXP->EXP_LC_NUM) .And. EEL->(dbSeek(xFilial("EEL")+WorkEXP->EXP_LC_NUM))  
               cCONSIG:= EEL->EEL_CONSIG+EEL->EEL_CONLOJ
               cTEXT1 := AllTrim(EEL->EEL_CONDES)               
               cTEXT2 := AllTrim(EEL->EEL_CONEND)+" "+AllTrim(EEL->EEL_CONEN2)
            ElseIf WorkEXP->(FieldPos("EXP_CONSIG")) > 0
               cCONSIG:= WorkEXP->EXP_CONSIG+WorkEXP->EXP_COLOJA
            EndIf             
         EndIf
         If lEmbarque .Or. Empty(cCONSIG) 
            If Empty(cCONSIG) 
               cCONSIG := EEC->EEC_CONSIG+EEC->EEC_COLOJA
            EndIf         
         EndIf

         SA1->(DBSETORDER(1))
         SA1->(DBSEEK(XFILIAL("SA1")+cCONSIG))

         SYA->(DBSETORDER(1))
         SYA->(DBSEEK(XFILIAL("SYA")+SA1->A1_PAIS))

         If Empty(cTEXT1) .And. Empty(cTEXT2)
            cTEXT1 := SA1->A1_NOME
            cTEXT2 := SYA->YA_DESCR         
         EndIf

         /*
         SYA->(DBSETORDER(1))
         SYA->(DBSEEK(XFILIAL("SYA")+SA1->A1_PAIS))
         */

         cTEXT3 := ""
         cTEXT4 := AllTrim(SYA->YA_DESCR)

         _Ret := {cTEXT1,cTEXT2,cTEXT3,cTEXT4,"","",""}
         lErro := .F.

      Case cCampo == "EXPORTADOR"

         cTEXT1 := cTEXT2 := cTEXT3 := cTEXT4 := ""
         cEXPFOR := ""

         If EECFlags("INVOICE") .and. !lEmbarque
            If !Empty(WorkEXP->EXP_LC_NUM) .And. EEL->(dbSeek(xFilial("EEL")+WorkEXP->EXP_LC_NUM))  
               cEXPFOR:= EEL->EEL_EXPORT+EEL->EEL_EXLOJA
               cTEXT1 := AllTrim(EEL->EEL_EXPODE)               
               cTEXT2 := AllTrim(EEL->EEL_EXPEND)
               cTEXT3 := AllTrim(EEL->EEL_EXPEN2)
            ElseIf WorkEXP->(FieldPos("EXP_EXPORT")) > 0
               cEXPFOR:= WorkEXP->EXP_EXPORT+WorkEXP->EXP_EXLOJA
            EndIf             
         EndIf

         If lEmbarque .Or. Empty(cEXPFOR)
            If Empty(cEXPFOR) 
               cEXPFOR := EEC->EEC_FORN+EEC->EEC_FOLOJA
            EndIf         
         EndIf
         
         SA2->(DBSETORDER(1))
         SA2->(DBSEEK(XFILIAL("SA2")+cEXPFOR))

         SYA->(DBSETORDER(1))
         SYA->(DBSEEK(XFILIAL("SYA")+SA2->A2_PAIS))

         If Empty(cTEXT1) .And. Empty(cTEXT2) .And. Empty(cTEXT3)
            cTEXT1 := ALLTRIM(SA2->A2_NOME)
            cTEXT2 := SA2->(ALLTRIM(A2_END)+"-"+ALLTRIM(A2_MUN))
            cTEXT3 := ALLTRIM(SA2->A2_EST)+"-"+ALLTRIM(SYA->YA_DESCR)
         EndIf

         /*
         SYA->(DBSETORDER(1))
         SYA->(DBSEEK(XFILIAL("SYA")+SA2->A2_PAIS))
         */

         cTEXT4 := ALLTRIM(SYA->YA_DESCR)

         _Ret := {cTEXT1,cTEXT2,cTEXT3,cTEXT4,"","",""}
         lErro := .F.

      Case cCampo == "NOTIFY"

         cTEXT1 := cTEXT2 := cTEXT3 := cTEXT4 := cTEXT5 := cTEXT6 := ""
         cNOTIFY := ""
         If EECFlags("INVOICE") .and. !lEmbarque
            If !Empty(WorkEXP->EXP_LC_NUM) .And. EEL->(dbSeek(xFilial("EEL")+WorkEXP->EXP_LC_NUM))  
               cNOTIFY:= EEL->EEL_NOTIFY+EEL->EEL_NOTLOJ
               cTEXT1 := AllTrim(EEL->EEL_NOTDES)               
               cTEXT2 := AllTrim(EEL->EEL_NOTEND)
               cTEXT3 := AllTrim(EEL->EEL_NOTEN2)
            ElseIf WorkEXP->(FieldPos("EXP_NOTIFY")) > 0
               cNOTIFY:= WorkEXP->EXP_NOTIFY+WorkEXP->EXP_NOLOJA
            EndIf             
         EndIf
         If lEmbarque .Or. Empty(cNOTIFY)
            EEN->(dbSeek(xFilial("EEN")+EEC->EEC_PREEMB+OC_EM))
            cNOTIFY:= EEN->EEN_IMPORT+EEN->EEN_IMLOJA
            cTEXT1 := EEN->EEN_IMPODE
            cTEXT2 := EEN->EEN_ENDIMP
            cTEXT3 := EEN->EEN_END2IM
         EndIf
         SA2->(DBSETORDER(1))
         SA2->(DBSEEK(XFILIAL("SA2")+cNOTIFY))
         SYA->(DBSETORDER(1))
         SYA->(DBSEEK(XFILIAL("SYA")+SA2->A2_PAIS))
         cTEXT4 := ALLTRIM(SYA->YA_DESCR)
         cTEXT5 := ALLTRIM(SA1->A1_TEL)
         cTEXT6 := ALLTRIM(SA1->A1_FAX)

         _Ret := {cTEXT1,cTEXT2,cTEXT3,cTEXT4,cTEXT5,cTEXT6,""}
         lErro := .F.

      Case cCampo == "PORTO_DE_ORIGEM"

         If EECFlags("INVOICE") .and. !lEmbarque
            If !Empty(WorkEXP->EXP_LC_NUM) .And. EEL->(dbSeek(xFilial("EEL")+WorkEXP->EXP_LC_NUM))  
               _Ret := EEL->EEL_DPTORI
            EndIf 
         EndIf
         If lEmbarque .Or. Empty(_Ret) 
            // BHF - 12/08/08 - Verific. existência do Porto interm... Se preenchido, recebe o porto interm., senão, porto de origem.
     //       cAux := SYR->YR_ORIGEM
            If EEC->(FieldPos("EEC_PTINT")) > 0 .And. !Empty(EEC->EEC_PTINT)
               cAux := EEC->EEC_PTINT
            Else
               SYR->(DBSETORDER(1))
               SYR->(DBSEEK(XFILIAL("SYR")+EEC->(EEC_VIA+EEC_ORIGEM+EEC_DEST+EEC_TIPTRA)))
               cAux := SYR->YR_ORIGEM    //Acb - 04/10/2010
            Endif
            
            SY9->(DBSETORDER(2))
            SY9->(DBSEEK(XFILIAL("SY9")+cAux))
            _Ret := SY9->Y9_DESCR

         EndIf
         lErro := .F.

      Case cCampo == "PORTO_DE_DESTINO"

         If EECFlags("INVOICE") .and. !lEmbarque
            If !Empty(WorkEXP->EXP_LC_NUM) .And. EEL->(dbSeek(xFilial("EEL")+WorkEXP->EXP_LC_NUM))  
               _Ret := EEL->EEL_DPTDST
            EndIf 
         EndIf
         If lEmbarque .Or. Empty(_Ret) 
            SYR->(DBSETORDER(1))
            SYR->(DBSEEK(XFILIAL("SYR")+EEC->(EEC_VIA+EEC_ORIGEM+EEC_DEST+EEC_TIPTRA)))
            SY9->(DBSETORDER(2))
            SY9->(DBSEEK(XFILIAL("SY9")+SYR->YR_DESTINO))
            _Ret := SY9->Y9_DESCR
         EndIf
         lErro := .F.

      Case cCampo == "COND_PAGTO"

         If EECFlags("INVOICE") .and. !lEmbarque
            If !Empty(WorkEXP->EXP_LC_NUM) .And. EEL->(dbSeek(xFilial("EEL")+WorkEXP->EXP_LC_NUM))  
               _Ret := EEL->EEL_DCONDP
            EndIf 
         EndIf
         If lEmbarque .Or. Empty(_Ret) 
            _Ret := SY6Descricao(EEC->EEC_CONDPA+Str(EEC->EEC_DIASPA,AVSX3("EEC_DIASPA",3),AVSX3("EEC_DIASPA",4)),EEC->EEC_IDIOMA,1) // Terms of Payment
         EndIf
         lErro := .F.

      Case cCampo == "FUMIGACAO"

         If EECFlags("INVOICE") .and. !lEmbarque
            If !Empty(WorkEXP->EXP_LC_NUM) .And. EEL->(dbSeek(xFilial("EEL")+WorkEXP->EXP_LC_NUM))  
               _Ret := MSMM(EEL->EEL_CODFMG,AvSx3("EEL_MEMFMG",AV_PICTURE))//EEL->EEL_MSGFMG
            EndIf 
         EndIf
         lErro := .F.

   OtherWise

      If lEmbarque

         If ( nPos := EEC->(FieldPos(cCampo)) )  # 0 
            _Ret := EEC->(FieldGet(nPos))        
            lErro := .F.
         EndIf
 
      Else
        
         If !Empty(WorkEXP->EXP_LC_NUM) .And. EEL->(dbSeek(xFilial("EEL")+WorkEXP->EXP_LC_NUM))  
            cFieldEEL  := "EEL"+SubStr(AllTrim(cCampo),4)
            IF ( nPos := EEL->(FieldPos(cFieldEEL))) #0   // Carta de Credito
               _Ret := EEL->(FieldGet(nPos))      
               lErro := .F.
            EndIf
         EndIf
   
         If Empty(_Ret) 
            cFieldEXP  := "EXP"+SubStr(AllTrim(cCampo),4)
            IF ( nPos := WorkEXP->(FieldPos(cFieldEXP))) #0   // Capa da Invoice
               _Ret := WorkEXP->(FieldGet(nPos))      
               lErro := .F.
            EndIf
         EndIf

         If Empty(_Ret) 
            If ( nPos := EEC->(FieldPos(cCampo)) )  # 0   // Capa do Embarque
               _Ret := EEC->(FieldGet(nPos))      
               lErro := .F.
             Endif               
         Endif               
   
      EndIf

   End Case

End Sequence

If lErro 
   MsgStop(STR0048 + cCampo + STR0049,STR0004)//"Campo: '"###"' não encontrado nos Arquivos(LC/Invoice/Embarque)."###"Atenção"
EndIf

RestOrd(aOrd) 
            
Return _Ret  

/*
Funcao          : AA100TPDDesc(cTipDoc,cTabela)
Parametros      : cTipDoc = Código a ser pesquisado na tabela do SX5
                  cTabela = Tabela na qual será efetuado a pesquisa
Objetivos       : Retornar descricao de tipo de documento
Autor           : Julio de Paula Paz
Data/Hora       : 19/10/2006 - 11:00
Revisao         :
Obs                     :
*/       
Function AA100TPDDesc(cTipDoc,cTabela)
    Local cRet:=Space(25),cOldArea:=select(),cX5_DESC
    
    Begin sequence
       If !Empty(cTipDoc) .And. ! EMPTY(cX5_DESC:=Tabela(cTabela,Left(cTipDoc,1)))
          cRet :=Left(SX5->X5_CHAVE,1) + "-" + cX5_DESC
       Else
          cRet := cTipDoc
       EndIf
    End Sequence
    
    dbselectarea(cOldArea)
Return cRet

/*
Funcao          : MenuDef()
Parametros      : Nenhum
Objetivos       : Inserir a funcionalidade do Menu Funcional para as rotinas que utilizam AxCadastro
Autor           : Adriane Sayuri Kamiya
Data/Hora       : 17/04/2007
Revisão         : Clayton Fernandes - 29/03/2011
Obs             : Adaptação do Codigo para o padrão MVC
*/                          
*------------------------*
 Static Function MenuDef()
*------------------------*
Local aRotina := {}
If !EasyHasMVC()
  //   aRotina := StaticCall(MATXATU,MENUDEF) 
//   aRotina := StaticCall(MATXATU,MENUDEF) 
Private cAvStaticCall := "EECAT180"
Return StaticCall(EECCAD00, MenuDef)  
EndIf


//Adiciona os botões na MBROWSE
ADD OPTION aRotina TITLE "Pesquisar"  ACTION "AxPesqui"        OPERATION 1 ACCESS 0
ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.EECAA100" OPERATION 2 ACCESS 0
ADD OPTION aRotina TITLE "Incluir"    ACTION "VIEWDEF.EECAA100" OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE "Alterar"    ACTION "VIEWDEF.EECAA100" OPERATION 4 ACCESS 0
ADD OPTION aRotina TITLE "Excluir"    ACTION "VIEWDEF.EECAA100" OPERATION 5 ACCESS 0 

Return aRotina




/*
Função      : AA100CallCrw()
Parâmetros  : Nenhum
Objetivos   : Efetuar a chamada do AvgCrw32, ou do executável.
Autor       : João Pedro Macimiano Trabbold
Data/Hora   : 17/08/2007 às 16:01
*/
*=====================*
Function AA100CallCrw()
*=====================*
Local lIMPRESSO :=.F.

Begin Sequence
   HEADER_P->(DBCOMMIT())
   DETAIL_P->(DBCOMMIT())

   IF At(".RPT",Upper(WorkID->EEA_ARQUIV)) != 0
      cRpt := WORKID->EEA_ARQUIV
      // AvgCrw32 acrescenta o path do crystal
      IF AvgCrw32(cRpt,WorkId->EEA_TITULO,cSeqRel)
         lIMPRESSO:=.T.
      Endif
   Else
      IF At(".EXE",Upper(WorkID->EEA_ARQUIV)) != 0
         WINEXEC(ALLTRIM(GETMV("MV_CRYSTAL"))+WORKID->EEA_ARQUIV)
         lIMPRESSO:=.T.
      Endif
   Endif
   
End Sequence

Return lIMPRESSO

/*
    Funcao   : AA100Split(cArqs)
    Autor    : Diogo Felipe dos Santos   
    Data     : 14/11/08 14:56
    Revisao  : 14/11/08 16:40
    Uso      : Permitir a inclusão de mais arquivos para impressão de relatório no campo Arqs Adi
    Recebe   : Variável de Memória (Digitações do Usuário)
    Retorna  : Array com os nomes dos arquivos
*/

Function AA100Split(cArqs)
Local aArqs := {} 
Local Pos

cArqs := StrTran(cArqs, ",", ";")
Pos := At(";", AllTrim(cArqs))
   While Pos # 0   
      aAdd (aArqs, AllTrim(SubStr(cArqs, 1, Pos-1)))
      cArqs := AllTrim(SubStr(cArqs, Pos+1))   
      Pos := At(";", AllTrim(cArqs))
   EndDo                                    '	
   aAdd(aArqs, AllTrim(cArqs))
   
Return aArqs

//crf
Function MVC_EECAA100()
Local oBrowse                    

//CRIAÇÃO DA MBROWSE
oBrowse := FWMBrowse():New() //Instanciando a Classe
oBrowse:SetAlias("EEA") //Informando o Alias                                             `
oBrowse:SetMenuDef("EECAA100") //Nome do fonte do MenuDef
oBrowse:SetDescription(STR0001)//Atividades/Docts
oBrowse:Activate()

Return 

//crf
*-------------------------*
Static Function ModelDef()
*-------------------------*
Local oModel  
Local oStruEEA := FWFormStruct( 1, "EEA") //Monta a estrutura da tabela EEI
Local bCommit  := {|oMdl| EasyMVCGrava(oMdl,"EEA")}  

/*Criação do Modelo com o cID = "EXPP016", este nome deve conter como as tres letras inicial de acordo com o
  módulo. Exemplo: SIGAEEC (EXP), SIGAEIC (IMP) */
oModel := MPFormModel():New( 'EXPP018', /*bPreValidacao*/, /*bPosValidacao*/, bCommit, /*bCancel*/ )

//Modelo para criação da antiga Enchoice com a estrutura da tabela EEI
oModel:AddFields( 'EECP018_EEA',/*nOwner*/,oStruEEA, /*bPreValidacao*/, /*bPosValidacao*/,/*bCarga*/)    

//Adiciona a descrição do Modelo de Dados
oModel:SetDescription(STR0001)//Atividades/Docts

//Utiliza a chave primaria
//oModel:SetPrimaryKey({'EEA_FILIAL'},{'EEA_COD'},{'EEA_TIPDOC'},{'EEA_IDIOMA'})
  
  
Return oModel


//crf
*------------------------*
Static Function ViewDef()
*------------------------*

// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel := FWLoadModel("EECAA100")

// Cria a estrutura a ser usada na View
Local oStruEEI:=FWFormStruct(2,"EEA")

Local oView  
 
// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados a ser utilizado
oView:SetModel( oModel ) 

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField('EECP018_EEA', oStruEEI)

//Relaciona a quebra com os objetos
oView:SetOwnerView( 'EECP018_EEA') 

//Habilita ButtonsBar
oView:EnableControlBar(.T.)

Return oView 

Static Function EDadosEEA(o)
Local lAlteraEEA := .F.

If EEA->(DbSeek(xFilial("EEA")+AvKey("66","EEA_COD"))) //MCF - 01/04/2015 - Correção na carga padrão no relatório 66
   If Alltrim(EEA->EEA_TITULO) == "INTERNATIONAL RECYABLE ACCOUNT STATEMENT"
      lAlteraEEA := .T.
   EndIf
EndIf

Begin Sequence

   o:TableStruct("EEA",{"EEA_FILIAL"   , "EEA_COD" , "EEA_FASE" , "EEA_TIPDOC" , "EEA_TITULO"           , "EEA_CLADOC" , "EEA_IDIOMA"    , "EEA_ARQUIV" , "EEA_FILTRO" , "EEA_RDMAKE"                    , "EEA_CNTLIM" , "EEA_CODMEM" , "EEA_ATIVO" , "EEA_DOCAUT" , "EEA_DOCBAS" , "EEA_TITDB" , "EEA_PE" , "EEA_TABCAP" , "EEA_TABDET" , "EEA_INDICE" , "EEA_CHAVE" , "EEA_IMPINV" , "EEA_MARCA"},1)
   o:TableData('EEA'  ,{xFilial('EEA') , "01"      , "2"        , "1-Carta"    , "ORDER ACKNOWLEDGMENT" , "6-Outros"   , "INGLES-INGLES" , "AVGLTT.RPT" , ""           , "EXECBLOCK('EECPPE01',.F.,.F.)" , ""           , ""           , ""          , ""           , ""           , ""          , ""       , ""           , ""           , ""           , ""          , ""           , ""           },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "02" , "2" , "1-Carta" , "ORDER CONFIRMATION" , "6-Outros" , "INGLES-INGLES" , "PEDRECi.RPT" , "" , "EXECBLOCK('EECPPE02',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "03" , "2" , "1-Carta" , "COMMERCIAL PROFORM" , "1-Proforma" , "INGLES-INGLES" , "PROFING.RPT" , "" , "EXECBLOCK('EECPPE05',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "04" , "3" , "2-Documento" , "SAQUE / CAMBIAL" , "6-Outros" , "INGLES-INGLES" , "SAC00001.RPT" , "" , "EXECBLOCK('EECPEM01',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "05" , "3" , "1-Carta" , "BOOKING" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM02',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "06" , "3" , "1-Carta" , "FINAL SHIPPING DETAILS" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM03',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "07" , "3" , "1-Carta" , "SOLICITACAO DE INSPECAO" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM04',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "08" , "3" , "1-Carta" , "CONFIRMACAO DE INSPECAO" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM05',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "09" , "3" , "1-Carta" , "COURIER DETAILS" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM06',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "10" , "3" , "1-Carta" , "SOLICITACAO DE PALETIZACAO" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM07',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "11" , "3" , "1-Carta" , "DETAILS FOR INSURANCE PURPOSE" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM08',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "12" , "3" , "1-Carta" , "CARTA REMESSA DE DOCTOS" , "6-Outros" , "INGLES-INGLES" , "REM00001.RPT" , "" , "EXECBLOCK('EECPEM09',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "13" , "3" , "2-Documento" , "PACKING LIST" , "3-Packing List" , "INGLES-INGLES" , "PAC00002.RPT" , "" , "EXECBLOCK('EECPEM10',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "15" , "3" , "2-Documento" , "FORM A - CERTIFICADO" , "6-Outros" , "INGLES-INGLES" , "AVGFORMA.RPT" , "" , "EXECBLOCK('EECPEM12',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "16" , "3" , "2-Documento" , "C.O. ALADI (FIESP)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM13',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "17" , "3" , "1-Carta" , "SOLICITACAO DE LAUDO DE ANALISE" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM14',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "18" , "3" , "1-Carta" , "FORM B" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM15',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "19" , "3" , "1-Carta" , "SOLICITACAO DE 'R.E.'" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM16',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "20" , "3" , "1-Carta" , "RESERVA DE PRACA" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM17',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "21" , "3" , "1-Carta" , "REQUISICAO DE MEMORANDO" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM18',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "22" , "3" , "1-Carta" , "RETORNO DE MEMORANDO" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM19',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "23" , "3" , "2-Documento" , "C.O. NORMAL (FIESP)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM20',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "24" , "3" , "1-Carta" , "BOOKING CHANGE" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM21',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "25" , "3" , "2-Documento" , "C.O. MERCOSUL (FIESP)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM24',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "26" , "3" , "2-Documento" , "MEMORANDO DE EXPORTACAO" , "6-Outros" , "PORT. -PORTUGUES" , "MEMEXP.RPT" , "" , "EXECBLOCK('EECPEM26',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "27" , "3" , "1-Carta" , "ENVIO DO SAQUE AO CLIENTE/REPRESENTANTE" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM27',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "28" , "3" , "2-Documento" , "INSTRUCAO DE EMBARQUE" , "6-Outros" , "INGLES-INGLES" , "INS00002.RPT" , "" , "EXECBLOCK('EECPEM28',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.) // GFP - 02/10/2012
   o:TableData('EEA'  ,{xFilial('EEA') , "29" , "3" , "2-Documento" , "CERTIFICATE OF CARGO INSURANCE" , "6-Outros" , "INGLES-INGLES" , "AVGFORMA.RPT" , "" , "EXECBLOCK('EECPEM22',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "30" , "3" , "1-Carta" , "COBERTURA DE SEGURO DE EXPORTACAO" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM25',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "31" , "3" , "1-Carta" , "CARTA DE REMESSA DOCUMENTOS CLIENTE" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM30',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "32" , "3" , "1-Carta" , "CARTA DE REMESSA AO IMPORTADOR" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM31',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "33" , "3" , "2-Documento" , "SOLICITACAO PARA EMISSAO DE NOTA FISCAL PARA EXPORTACAO" , "6-Outros" , "INGLES-INGLES" , "EMNFEXP.RPT" , "" , "EXECBLOCK('EECPEM32',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "34" , "3" , "2-Documento" , "COLLECT LETTER" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM29',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "35" , "2" , "1-Carta" , "PEDIDO CLIENTE" , "6-Outros" , "ESP.  -ESPANHOL" , "PEDREC.RPT" , "" , "EXECBLOCK('EECPPE02',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "36" , "2" , "1-Carta" , "FACTURA PROFORMA" , "1-Proforma" , "ESP.  -ESPANHOL" , "PROFESP.RPT" , "" , "EXECBLOCK('EECPPE05',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "37" , "3" , "2-Documento" , "COMMERCIAL INVOICE" , "2-Fatura" , "INGLES-INGLES" , "FATING.RPT" , "" , "EXECBLOCK('EECPEM11',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "38" , "3" , "2-Documento" , "FACTURA COMERCIAL" , "2-Fatura" , "ESP.  -ESPANHOL" , "FATESP.RPT" , "" , "EXECBLOCK('EECPEM11',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "39" , "3" , "2-Documento" , "C.O. BOLIVIA (FIESP)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'B')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "40" , "3" , "2-Documento" , "C.O. CHILE (FIESP)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'C')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "41" , "3" , "2-Documento" , "AMOSTRA - INGLES" , "6-Outros" , "INGLES-INGLES" , "FATAMI.RPT" , "" , "EXECBLOCK('EECPEM11',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "42" , "3" , "2-Documento" , "AMOSTRA - ESPANHOL" , "6-Outros" , "ESP.  -ESPANHOL" , "FATAME.RPT" , "" , "EXECBLOCK('EECPEM11',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "50" , "3" , "3-Relatorio" , "MEMORANDO DE EXPORTACAO" , "6-Outros" , "PORT. -PORTUGUES" , "MEMEXP.RPT" , "" , "EXECBLOCK('EECPEM26',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "51" , "3" , "3-Relatorio" , "STATUS DO PROCESSO" , "6-Outros" , "PORT. -PORTUGUES" , "REL01.RPT" , "" , "EXECBLOCK('EECPRL01',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "52" , "2" , "3-Relatorio" , "OPEN ORDERS" , "6-Outros" , "INGLES-INGLES" , "REL02.RPT" , "" , "EXECBLOCK('EECPRL02',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "53" , "3" , "3-Relatorio" , "PROGRAMACAO DE EMBARQUES" , "6-Outros" , "PORT. -PORTUGUES" , "REL03.RPT" , "" , "EXECBLOCK('EECPRL03',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "54" , "3" , "3-Relatorio" , "PROCESSOS POR VIA DE TRANSPORTE" , "6-Outros" , "PORT. -PORTUGUES" , "REL04.RPT" , "" , "EXECBLOCK('EECPRL04',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "55" , "3" , "3-Relatorio" , "R.E.'S EMITIDOS" , "6-Outros" , "PORT. -PORTUGUES" , "REL05.RPT" , "" , "EXECBLOCK('EECPRL05',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "56" , "3" , "3-Relatorio" , "PROCESSO POR DATA DE ATRACACAO" , "6-Outros" , "PORT. -PORTUGUES" , "REL06.RPT" , "" , "EXECBLOCK('EECPRL06',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "57" , "3" , "3-Relatorio" , "COMISSOES PENDENTES" , "6-Outros" , "PORT. -PORTUGUES" , "REL07.RPT" , "" , "EXECBLOCK('EECPRL07',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "58" , "3" , "3-Relatorio" , "SHIPPED ORDERS" , "6-Outros" , "INGLES-INGLES" , "REL08.RPT" , "" , "EXECBLOCK('EECPRL08',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "59" , "3" , "3-Relatorio" , "EXPORT REPORT" , "6-Outros" , "INGLES-INGLES" , "REL09.RPT" , "" , "EXECBLOCK('EECPRL09',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "61" , "3" , "3-Relatorio" , "DEMONSTRATIVOS DE MERCADORIAS FATURADAS POREM NAO EMBARCADAS" , "6-Outros" , "PORT. -PORTUGUES" , "REL12.RPT" , "" , "EXECBLOCK('EECPRL12',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "62" , "2" , "3-Relatorio" , "CARTEIRA DE PEDIDOS" , "6-Outros" , "PORT. -PORTUGUES" , "REL13.RPT" , "" , "EXECBLOCK('EECPRL13',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "63" , "3" , "3-Relatorio" , "RELATORIO DE EMBARQUES" , "6-Outros" , "PORT. -PORTUGUES" , "REL14.RPT" , "" , "EXECBLOCK('EECPRL14',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "65" , "3" , "3-Relatorio" , "VARIACAO CAMBIAL" , "6-Outros" , "PORT. -PORTUGUES" , "REL16.RPT" , "" , "EXECBLOCK('EECPRL16',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   If lAlteraEEA //MCF - 01/04/2016
      o:DelTableData('EEA'  ,{xFilial('EEA') , "66" , "3" , "3-Relatorio" , "INTERNATIONAL RECEIVABLE ACCOUNT STATEMENT" , "6-Outros" , "PORT. -PORTUGUES" , "REL17.RPT" , "" , "EXECBLOCK('EECPRL17',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   EndIf
   o:TableData('EEA'  ,{xFilial('EEA') , "66" , "3" , "3-Relatorio" , "INTERNATIONAL RECEIVABLE ACCOUNT STATEMENT" , "6-Outros" , "PORT. -PORTUGUES" , "REL17.RPT" , "" , "EXECBLOCK('EECPRL17',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "67" , "3" , "2-Documento" , "C.O. NORMAL (CEARA)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM20',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "68" , "3" , "2-Documento" , "C.O. NORMAL (RIO GRANDE DO SUL)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM20',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "69" , "3" , "2-Documento" , "C.O. NORMAL (ASSOCIACAO COMERCIAL DE SANTOS)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM20',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "70" , "3" , "2-Documento" , "C.O. ALADI (CEARA)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM13',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "71" , "3" , "2-Documento" , "C.O. ALADI (RIO GRANDE DO SUL)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM13',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "72" , "3" , "2-Documento" , "C.O. ALADI (ASSOCIACAO COMERCIAL DE SANTOS)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM13',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "73" , "3" , "2-Documento" , "C.O. MERCOSUL (CEARA)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM24',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "74" , "3" , "2-Documento" , "C.O. MERCOSUL (RIO GRANDE DO SUL)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM24',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "75" , "3" , "2-Documento" , "C.O. MERCOSUL (ASSOCIACAO COMERCIAL DE SANTOS)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM24',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "76" , "3" , "2-Documento" , "C.O. BOLIVIA (CEARA)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'B')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "77" , "3" , "2-Documento" , "C.O. BOLIVIA (RIO GRANDE DO SUL)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'B')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "78" , "3" , "2-Documento" , "C.O. BOLIVIA (ASSOCIACAO COMERCIAL DE SANTOS)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'B')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "79" , "3" , "2-Documento" , "C.O. CHILE (CEARA)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'C')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "80" , "3" , "2-Documento" , "C.O. CHILE (RIO GRANDE DO SUL)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'C')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "81" , "3" , "2-Documento" , "C.O. CHILE (ASSOCIACAO COMERCIAL DE SANTOS)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'C')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "82" , "3" , "3-Relatorio" , "CUSTO REALIZADO" , "6-Outros" , "PORT. -PORTUGUES" , "REL18.RPT" , "" , "EXECBLOCK('EECAF155',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "83" , "3" , "1-Carta" , "CARTA REMESSA DOCUMENTOS  (MODELO 2)" , "6-Outros" , "PORT. -PORTUGUES" , "PEM56.RPT" , "" , "EXECBLOCK('EECPEM56',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "84" , "3" , "2-Documento" , "COMMERCIAL INVOICE (MODELO 4)" , "2-Fatura" , "INGLES-INGLES" , "PEM52I.RPT" , "" , "EXECBLOCK('EECPEM52',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "85" , "3" , "2-Documento" , "FACTURA COMERCIAL (MODELO 4)" , "2-Fatura" , "ESP.  -ESPANHOL" , "PEM52E.RPT" , "" , "EXECBLOCK('EECPEM52',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "86" , "3" , "2-Documento" , "COMMERCIAL INVOICE (MODELO 4)" , "2-Fatura" , "FRANCE-FRANCES" , "PEM52F.RPT" , "" , "EXECBLOCK('EECPEM52',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "87" , "3" , "2-Documento" , "PACKING LIST (MODELO 3)" , "3-Packing List" , "INGLES-INGLES" , "PEM54.RPT" , "" , "EXECBLOCK('EECPEM55',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "88" , "3" , "2-Documento" , "LISTA DE EMPAQUE (MODELO 4)" , "3-Packing List" , "ESP.  -ESPANHOL" , "PEM55E.RPT" , "" , "EXECBLOCK('EECPEM55',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "89" , "3" , "2-Documento" , "PACKING LIST (MODELO 3)" , "3-Packing List" , "FRANCE-FRANCES" , "PEM54.RPT" , "" , "EXECBLOCK('EECPEM55',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)  // GFP - 24/09/2012
   
   o:TableData('EEA'  ,{xFilial('EEA') , "90"   , "3" , "2-Documento" , "SAQUE (MODELO 2)" , "6-Outros" , "INGLES-INGLES"   , "PEM57.RPT"  , "" , "EXECBLOCK('EECPEM57',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)   
   o:TableData('EEA'  ,{xFilial('EEA') , "90-E" , "3" , "2-Documento" , "SAQUE (MODELO 2)" , "6-Outros" , "ESP.  -ESPANHOL" , "PEM57E.RPT" , "" , "EXECBLOCK('EECPEM57',.F.,.F.,{'ESP'})", "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)//LGS-31/05/2016
   
   o:TableData('EEA'  ,{xFilial('EEA') , "91" , "3" , "2-Documento" , "COMMERCIAL INVOICE (MODELO 3)" , "2-Fatura" , "INGLES-INGLES" , "PEM51.RPT" , "" , "EXECBLOCK('EECPEM51',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "92" , "3" , "2-Documento" , "PACKING LIST (MODELO 2)" , "3-Packing List" , "INGLES-INGLES" , "PEM54.RPT" , "" , "EXECBLOCK('EECPEM54',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "93" , "3" , "2-Documento" , "CERTIFICADO ORIGEM OIC" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM58',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "94" , "3" , "2-Documento" , "COMMERCIAL INVOICE (MODELO 2)" , "2-Fatura" , "INGLES-INGLES" , "PEM50.RPT" , "" , "EXECBLOCK('EECPEM50',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "95" , "2" , "2-Documento" , "PROFORMA INVOICE (MODELO 2)" , "1-Proforma" , "INGLES-INGLES" , "PEM49.RPT" , "" , "EXECBLOCK('EECPEM49',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "96" , "3" , "2-Documento" , "C.O. ARABIA" , "4-Certificado de Origem" , "INGLES-INGLES" , "COARABIA.RPT" , "" , "EXECBLOCK('EECPEM45',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "97" , "3" , "2-Documento" , "C.O. NORMAL (FIRJAN)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM20',.F.,.F.,'RJ')" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "98" , "3" , "2-Documento" , "C.O. ALADI (FIRJAN)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM13',.F.,.F.,'RJ')" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "99" , "3" , "2-Documento" , "C.O. MERCOSUL (FIRJAN)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM24',.F.,.F.,'RJ')" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-100" , "3" , "2-Documento" , "C.O. BOLIVIA (FIRJAN)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'RJ-B')" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-101" , "3" , "2-Documento" , "C.O. CHILE (FIRJAN)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'RJ-C')" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-102" , "3" , "2-Documento" , "C.O. CHILE (FIEB) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'C','FIEB'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-103" , "3" , "2-Documento" , "C.O. BOLIVIA (FIEB) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'B','FIEB'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-104" , "3" , "2-Documento" , "C.O. CHILE (FIESP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'C','FIESP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-105" , "3" , "2-Documento" , "C.O. BOLIVIA (FIESP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'B','FIESP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-106" , "3" , "2-Documento" , "C.O. CHILE (FEDERASUL) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'C','FEDERASUL'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-107" , "3" , "2-Documento" , "C.O. BOLIVIA (FEDERASUL) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM61.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'B','FEDERASUL'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-108" , "3" , "2-Documento" , "C.O. MERCOSUL - APENDICE I AO ANEXO IV (FIESP)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM61',.F.,.F.,{'FIESP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-109" , "3" , "2-Documento" , "C.O. MERCOSUL - APENDICE I AO ANEXO IV (ASSOC. COM. DE SANTOS)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM61',.F.,.F.,{'SANTOS'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-110" , "3" , "2-Documento" , "C.O. CHILE (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'C','FIEP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-111" , "3" , "2-Documento" , "C.O. BOLIVIA (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'B','FIEP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-112" , "3" , "2-Documento" , "C.O. ALADI (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM59.RPT" , "" , "EXECBLOCK('EECPEM59',.F.,.F.,{'FIEP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-113" , "3" , "2-Documento" , "C.O. ALADI (FIESP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM59.RPT" , "" , "EXECBLOCK('EECPEM59',.F.,.F.,{'FIESP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-114" , "3" , "2-Documento" , "C.O. ALADI (FIEB) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM59.RPT" , "" , "EXECBLOCK('EECPEM59',.F.,.F.,{'FIEB'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-115" , "3" , "2-Documento" , "C.O. MERCOSUL (FIESP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM60.RPT" , "" , "EXECBLOCK('EECPEM60',.F.,.F.,{'FIESP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-116" , "3" , "2-Documento" , "C.O. MERCOSUL (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM60.RPT" , "" , "EXECBLOCK('EECPEM60',.F.,.F.,{'FIEP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-117" , "3" , "2-Documento" , "C.O. MERCOSUL (FEDERASUL) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM60.RPT" , "" , "EXECBLOCK('EECPEM60',.F.,.F.,{'FEDERASUL'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-118" , "3" , "2-Documento" , "C.O. MERCOSUL (FIEB) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM60.RPT" , "" , "EXECBLOCK('EECPEM60',.F.,.F.,{'FIEB'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-119" , "3" , "2-Documento" , "C.O. NORMAL (FIESP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM20.RPT" , "" , "EXECBLOCK('EECPEM20',.F.,.F.,{'LAYOUT'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "60" , "3" , "2-Documento" , "CONTROLE DE EMBARQUE" , "6-Outros" , "PORT. -PORTUGUES" , "REL11.RPT" , "" , "EXECBLOCK('EECPRL10',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-120" , "3" , "3-Relatorio" , "CONTROLE DE CAMBIAIS" , "6-Outros" , "PORT. -PORTUGUES" , "REL20.RPT" , "" , "EXECBLOCK('EECPRL20',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-121" , "1" , "3-Relatorio" , "CONTRATOS DE C?MBIO NO PER?ODO" , "6-Outros" , "PORT. -PORTUGUES" , "REL21.RPT" , "" , "EXECBLOCK('EECPRL21',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "3-RELATORIO" , "1" , "3-Relatorio" , "TABELA DE PREÃOS" , "6-Outros" , "PORT. -PORTUGUES" , "REL24.RPT" , "" , "EXECBLOCK('EECPRL24',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "14" , "3" , "2-Documento" , "PACKING LIST" , "3-Packing List" , "ESP.  -ESPANHOL" , "PAC00003.RPT" , "" , "EXECBLOCK('EECPEM10', .F., .F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-130" , "3" , "2-Documento" , "C.O. MERCOSUL (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM70.RPT" , "" , "EXECBLOCK('EECPEM70',.F.,.F.,{'FIEP'})" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-131" , "3" , "2-Documento" , "C.O. MERCOSUL - CHILE (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM71.RPT" , "" , "EXECBLOCK('EECPEM71',.F.,.F.,{'C','FIEP'})" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-132" , "3" , "2-Documento" , "C.O. MERCOSUL - BOLIVIA (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM71.RPT" , "" , "EXECBLOCK('EECPEM71',.F.,.F.,{'B','FIEP'})" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-133" , "3" , "2-Documento" , "C.O. ALADI (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM72.RPT" , "" , "EXECBLOCK('EECPEM72',.F.,.F.,{'FIEP'})" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-134" , "3" , "2-Documento" , "C.O. ACORDO MERCOSUL- COLOMBIA, EQUADOR E VENEZUELA (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM73.RPT" , "" , "EXECBLOCK('EECPEM73',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-135" , "3" , "2-Documento" , "C.O. COMUM - FIEP (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM74.RPT" , "" , "EXECBLOCK('EECPEM74',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-136" , "3" , "2-Documento" , "C.O. GSTP (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM75.RPT" , "" , "EXECBLOCK('EECPEM75',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-137" , "3" , "3-Relatorio" , "RELATËRIO DE PR?-CALCULO" , "6-Outros" , "PORT. -PORTUGUES" , "REL22.RPT" , "" , "U_EECPRL22()" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-139" , "1" , "3-Relatorio" , "RELACAO DE DESPESAS NACIONAIS" , "6-Outros" , "PORT. -PORTUGUES" , "REL25.RPT" , "" , "EXECBLOCK('EECPRL25',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-140" , "3" , "2-Documento" , "PACKING LIST (MODELO 4)" , "3-Packing List" , "INGLES-INGLES" , "PEM76.RPT" , "" , "EXECBLOCK('EECPEM76',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "100" , "1" , "3-Relatorio" , "RELATORIO DE ADIANTAMENTO" , "6-Outros" , "INGLES-INGLES" , "REL23.RPT" , "" , "EXECBLOCK('EECPRL23',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-138" , "2" , "2-Documento" , "DOCUMENTO PRE CUSTO" , "6-Outros" , "PORT. -PORTUGUES" , "PC150.RPT" , "" , "EECPC150()" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "R-001" , "1" , "3-Relatorio" , "Embalagens Especiais" , "6-Outros" , "PORT. -PORTUGUES" , "" , "" , "EXECBLOCK('EASYADM100',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-146" , "3" , "2-Documento" , "LISTA DE EMPAQUE (MODELO 2)" , "3-Packing List" , "ESP.  -ESPANHOL" , "PEM55E.RPT" , "" , "EXECBLOCK('EECPEM55',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "0" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-147" , "3" , "2-Documento" , "FACTURA COMERCIAL (MODELO 2)" , "2-Fatura" , "ESP.  -ESPANHOL" , "PEM52E.RPT" , "" , "EXECBLOCK('EECPEM52',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "0" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-141" , "3" , "2-Documento" , "INSTRUCAO DE EMBARQUE" , "6-Outros" , "PORT. -PORTUGUES" , "INS00002.RPT" , "" , "EXECBLOCK('EECPEM83',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.) // GFP - 03/10/2012
   o:TableData('EEA'  ,{xFilial('EEA') , "A-142" , "3" , "2-Documento" , "INSTRUCAO DE EMBARQUE" , "6-Outros" , "ESP.  -ESPANHOL" , "INS00002.RPT" , "" , "EXECBLOCK('EECPEM84',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.) // GFP - 03/10/2012      
   o:TableData('EEA'  ,{xFilial('EEA') , "A-143" , "3" , "2-Documento" , "PACKING LIST (MODELO 4)" , "3-Packing List" , "ESP.  -ESPANHOL" , "PEM85.RPT" , "" , "EXECBLOCK('EECPEM85',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)

   o:TableStruct("EEA",{"EEA_FILIAL"   , "EEA_COD" , "EEA_TIPDOC" , "EEA_IDIOMA" },1)
   o:DelTableData('EEA'  ,{xFilial('EEA') , "14" , "2-Documento" , "ESP."})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "60" , "2-Documento" , "PORT."})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-130" , "2-Documento" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-131" , "2-Documento" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-132" , "2-Documento" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-133" , "2-Documento" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-134" , "2-Documento" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-135" , "2-Documento" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-136" , "2-Documento" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-137" , "3-Relatorio" , "PORT."})

   o:DelTableData('EEA'  ,{xFilial('EEA') , "100" , "3" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-138" , "2" , "PORT."})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-139" , "3" , "PORT."})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-140" , "2" , "INGLES"})


End Sequence

Return Nil

/*
Funcao          : AA100Idioma()
Parametros      : cCodI : Código do Item do Embarque
Retorno         : cDescricao : Descrição do Item no idioma
Objetivos       : Alterar a descrição do item para o idioma do relatorio.
Autor           : Guilherme Fernandes Pilan
Data/Hora       : 29/05/2012 - 12:25
*/
*------------------------------------------------*
Function AA100Idioma(cCodI)
*------------------------------------------------*
Local aOrd := SaveOrd("EE2")
Local cDescricao := ""     

//wfs
If Type("cIdiRel") == "U"
   cIdiRel:= WorkId->EEA_IDIOMA
EndIf

EE2->(DbSetOrder(1))  //EE2_FILIAL+EE2_CODCAD+EE2_TIPMEN+EE2_IDIOMA+EE2_COD    
If EE2->(DbSeek(xFilial("EE2")+"3*"+AVKey(cIdiRel,"EE2_IDIOMA")+AVKey(cCodI,"EE2_COD")))
   cDescricao := Alltrim(MSMM_DR(EE2->EE2_TEXTO,60)) 
Else
   MsgInfo(STR0056 + cIdiRel) //"Descrição do Item não cadastrada para o idioma "
   cDescricao := Alltrim(MSMM_DR(EE9->EE9_DESC,60))
EndIf

RestOrd(aOrd,.T.)
Return cDescricao

*------------------------------------------------------------------------*
* FIM DO PROGRAMA EECAA100.PRW                                           *
*------------------------------------------------------------------------*
